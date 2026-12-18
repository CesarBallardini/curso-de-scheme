import { describe, expect, it, vi } from "vitest";
import type { FromSearchWorker, ToSearchWorker } from "../../../src/adapters/assistant/protocol.ts";
import { WorkerSearch, type SearchChannel, type SearchStatus } from "../../../src/adapters/assistant/worker-search.ts";
import type { Answer, Passage } from "../../../src/core/assistant/model.ts";

const passage: Passage = { location: "a", title: "A", text: "a", code: false, score: 1 };

const answer: Answer = { sections: [], passages: [passage], covered: true, terms: [] };

/** A worker double: records what the page posts, and lets the test answer. */
class FakeChannel implements SearchChannel {
  readonly posted: ToSearchWorker[] = [];
  #message: (message: FromSearchWorker) => void = () => undefined;
  #error: () => void = () => undefined;
  post(message: ToSearchWorker): void {
    this.posted.push(message);
  }
  onMessage(listener: (message: FromSearchWorker) => void): void {
    this.#message = listener;
  }
  onError(listener: () => void): void {
    this.#error = listener;
  }
  send(message: FromSearchWorker): void {
    this.#message(message);
  }
  fail(): void {
    this.#error();
  }
}

function setUp(): { channel: FakeChannel; status: SearchStatus & { log: string[] }; search: WorkerSearch } {
  const channel = new FakeChannel();
  const log: string[] = [];
  const status = {
    log,
    onReady: () => log.push("ready"),
    onUnavailable: () => log.push("unavailable"),
  };
  const spawn = vi.fn(() => channel);
  return { channel, status, search: new WorkerSearch(spawn, "/indice.json", status) };
}

describe("WorkerSearch", () => {
  it("starts the worker once, with the index", () => {
    const channel = new FakeChannel();
    const spawn = vi.fn(() => channel);
    const search = new WorkerSearch(spawn, "/indice.json", { onReady: vi.fn(), onUnavailable: vi.fn() });
    search.start();
    search.start();
    expect(spawn).toHaveBeenCalledTimes(1);
    expect(channel.posted).toEqual([{ type: "init", indexUrl: "/indice.json" }]);
  });

  it("asks the worker and resolves each question with its own answer", async () => {
    const { channel, status, search } = setUp();
    const first = search.ask("¿uno?");
    const second = search.ask("¿dos?");
    expect(channel.posted.slice(1)).toEqual([
      { type: "ask", id: 0, question: "¿uno?" },
      { type: "ask", id: 1, question: "¿dos?" },
    ]);
    channel.send({ type: "ready" });
    channel.send({ type: "answer", id: 1, answer: { ...answer, covered: false } });
    channel.send({ type: "error", id: 0, message: "roto" });
    channel.send({ type: "answer", id: 7, answer });
    await expect(second).resolves.toEqual({ ...answer, covered: false });
    await expect(first).rejects.toThrow("roto");
    expect(status.log).toEqual(["ready"]);
  });

  it("fails every pending question, and every later one, when the course cannot be loaded", async () => {
    const { channel, status, search } = setUp();
    const pending = search.ask("¿uno?");
    channel.send({ type: "error", message: "404" });
    await expect(pending).rejects.toThrow("404");
    await expect(search.ask("¿dos?")).rejects.toThrow("the course could not be loaded");
    expect(status.log).toEqual(["unavailable"]);
  });

  it("fails when the worker's script fails", async () => {
    const { channel, status, search } = setUp();
    const pending = search.ask("¿uno?");
    channel.fail();
    await expect(pending).rejects.toThrow("the search worker failed");
    expect(status.log).toEqual(["unavailable"]);
  });
});
