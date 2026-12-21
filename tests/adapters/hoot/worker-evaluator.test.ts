import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { WorkerEvaluator, type WorkerChannel } from "../../../src/adapters/hoot/worker-evaluator.ts";
import type { FromWorker, ToWorker } from "../../../src/adapters/hoot/worker-protocol.ts";

/** A worker channel driven by the test. */
class FakeChannel implements WorkerChannel {
  readonly posted: ToWorker[] = [];
  terminated = false;
  private messageListener: (message: FromWorker) => void = () => undefined;
  private errorListener: (message: string) => void = () => undefined;

  post(message: ToWorker): void {
    this.posted.push(message);
  }
  onMessage(listener: (message: FromWorker) => void): void {
    this.messageListener = listener;
  }
  onError(listener: (message: string) => void): void {
    this.errorListener = listener;
  }
  terminate(): void {
    this.terminated = true;
  }
  send(message: FromWorker): void {
    this.messageListener(message);
  }
  fail(message: string): void {
    this.errorListener(message);
  }
}

describe("WorkerEvaluator", () => {
  let channels: FakeChannel[];
  let evaluator: WorkerEvaluator;

  beforeEach(() => {
    vi.useFakeTimers();
    channels = [];
    evaluator = new WorkerEvaluator({
      spawn: () => {
        const channel = new FakeChannel();
        channels.push(channel);
        return channel;
      },
      location: "/hoot",
      prelude: () => Promise.resolve("(define x 1)"),
      defaultTimeoutMs: 5000,
    });
  });

  afterEach(() => {
    vi.useRealTimers();
  });

  /** Lets the evaluator's promises run. */
  const flush = async (): Promise<void> => {
    await vi.advanceTimersByTimeAsync(0);
  };

  async function started(): Promise<FakeChannel> {
    await flush();
    const channel = channels.at(-1)!;
    channel.send({ type: "ready" });
    await flush();
    return channel;
  }

  it("starts nothing before the first evaluation", () => {
    expect(channels).toEqual([]);
  });

  it("sends init with the location and the prelude, then the run, and decodes the reply", async () => {
    const result = evaluator.evaluate("(+ 1 2)");
    const channel = await started();
    expect(channel.posted).toEqual([
      { type: "init", location: "/hoot", prelude: "(define x 1)" },
      { type: "run", id: 0, source: "(+ 1 2)" },
    ]);
    channel.send({ type: "result", id: 0, reply: "v3\u001ef" });
    expect(await result).toEqual({ status: "ok", forms: [{ values: ["3"], output: "" }] });
  });

  it("reuses the worker for later runs", async () => {
    const first = evaluator.evaluate("1");
    const channel = await started();
    channel.send({ type: "result", id: 0, reply: "" });
    await first;
    const second = evaluator.evaluate("2");
    await flush();
    channel.send({ type: "result", id: 1, reply: "" });
    await second;
    expect(channels).toHaveLength(1);
  });

  it("times out, terminates the worker and starts a new one next time", async () => {
    const result = evaluator.evaluate("(let loop () (loop))", { timeoutMs: 2000 });
    const channel = await started();
    await vi.advanceTimersByTimeAsync(2000);
    expect(await result).toEqual({ status: "interrupted", reason: "timeout", detail: "2 s" });
    expect(channel.terminated).toBe(true);
    const next = evaluator.evaluate("1");
    await started();
    expect(channels).toHaveLength(2);
    channels[1]!.send({ type: "result", id: 1, reply: "" });
    expect(await next).toEqual({ status: "ok", forms: [] });
  });

  it("uses the default time limit", async () => {
    const result = evaluator.evaluate("x");
    await started();
    await vi.advanceTimersByTimeAsync(5000);
    expect(await result).toMatchObject({ reason: "timeout", detail: "5 s" });
  });

  it("stops every pending run", async () => {
    const result = evaluator.evaluate("x");
    const channel = await started();
    evaluator.stop();
    expect(await result).toEqual({ status: "interrupted", reason: "stopped", detail: "" });
    expect(channel.terminated).toBe(true);
  });

  it("stops a run whose worker is still loading, and starts a new worker next time", async () => {
    const result = evaluator.evaluate("x");
    await flush();
    evaluator.stop();
    expect(await result).toEqual({ status: "interrupted", reason: "stopped", detail: "" });
    expect(channels[0]?.terminated).toBe(true);
    channels[0]!.send({ type: "ready" });
    await flush();
    expect(channels[0]?.posted.filter((m) => m.type === "run")).toEqual([]);
    const next = evaluator.evaluate("1");
    const channel = await started();
    expect(channels).toHaveLength(2);
    channel.send({ type: "result", id: 1, reply: "" });
    expect(await next).toEqual({ status: "ok", forms: [] });
  });

  it("does not let a stale load failure interrupt a newer worker", async () => {
    let failPrelude: (error: Error) => void = () => undefined;
    const slow = new WorkerEvaluator({
      spawn: () => {
        const channel = new FakeChannel();
        channels.push(channel);
        return channel;
      },
      location: "/hoot",
      prelude: () =>
        channels.length === 1 ? new Promise((_resolve, reject) => (failPrelude = reject)) : Promise.resolve(""),
      defaultTimeoutMs: 5000,
    });
    const first = slow.evaluate("x");
    await flush();
    slow.stop();
    expect(await first).toMatchObject({ reason: "stopped" });
    const second = slow.evaluate("y");
    const channel = await started();
    failPrelude(new Error("tarde"));
    await flush();
    expect(channel.terminated).toBe(false);
    channel.send({ type: "result", id: 1, reply: "" });
    expect(await second).toEqual({ status: "ok", forms: [] });
  });

  it("ignores results of runs it no longer waits for", async () => {
    const result = evaluator.evaluate("x");
    const channel = await started();
    channel.send({ type: "result", id: 99, reply: "v1\u001ef" });
    channel.send({ type: "result", id: 0, reply: "" });
    expect(await result).toEqual({ status: "ok", forms: [] });
  });

  it("replaces the worker after a crash", async () => {
    const result = evaluator.evaluate("x");
    const channel = await started();
    channel.send({ type: "crash", id: 0, message: "RuntimeError" });
    expect(await result).toEqual({ status: "error", forms: [], output: "", message: "error interno: RuntimeError" });
    expect(channel.terminated).toBe(true);
  });

  it("reports a load failure as unavailable and retries on the next run", async () => {
    const result = evaluator.evaluate("x");
    await flush();
    channels[0]!.send({ type: "fatal", message: "WebAssembly.instantiate(): sin exnref" });
    expect(await result).toEqual({
      status: "interrupted",
      reason: "unavailable",
      detail: "WebAssembly.instantiate(): sin exnref",
    });
    void evaluator.evaluate("y");
    await flush();
    expect(channels).toHaveLength(2);
  });

  it("reports a prelude that fails with a value that is not an Error", async () => {
    const offline = new WorkerEvaluator({
      spawn: () => new FakeChannel(),
      location: "/hoot",
      // eslint-disable-next-line @typescript-eslint/prefer-promise-reject-errors
      prelude: () => Promise.reject("sin red"),
      defaultTimeoutMs: 5000,
    });
    const result = offline.evaluate("x");
    await flush();
    expect(await result).toEqual({ status: "interrupted", reason: "unavailable", detail: "sin red" });
  });

  it("reports a worker that cannot start as unavailable", async () => {
    const result = evaluator.evaluate("x");
    await flush();
    channels[0]!.fail("script error");
    expect(await result).toMatchObject({ status: "interrupted", reason: "unavailable", detail: "script error" });
  });

  it("reports a prelude that cannot be read as unavailable", async () => {
    const broken = new WorkerEvaluator({
      spawn: () => new FakeChannel(),
      location: "/hoot",
      prelude: () => Promise.reject(new Error("sin prelude")),
      defaultTimeoutMs: 5000,
    });
    expect(await broken.evaluate("x")).toMatchObject({ reason: "unavailable", detail: "sin prelude" });
  });

  it("closes by stopping", async () => {
    const result = evaluator.evaluate("x");
    await started();
    await evaluator.close();
    expect(await result).toMatchObject({ reason: "stopped" });
  });
});
