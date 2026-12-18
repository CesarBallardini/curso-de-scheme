// The SchemeEvaluator over Racket 9.0's R5RS: racket/runner.rkt as a
// long-lived child process, one JSON line per request on its stdin and one
// per reply on its stdout (see the runner's header). Requests are sent one at
// a time. The runner enforces each time limit itself; a watchdog a few
// seconds later kills a runner that does not answer. stop(), the watchdog and
// a crash kill the process, and the next evaluation starts a new one.

import { spawn, type ChildProcessWithoutNullStreams } from "node:child_process";
import { join } from "node:path";
import { createInterface } from "node:readline";
import { fileURLToPath } from "node:url";
import { isArrayOf, isFields, isString } from "../../core/guards.ts";
import type { Evaluation, FormResult } from "../../core/results/evaluation.ts";
import type { Closable, EvaluateOptions, SchemeEvaluator, Stoppable } from "../../ports/scheme-evaluator.ts";

export interface RacketNodeOptions {
  /** Where racket/runner.rkt and hoot/prelude.scm are: this repository, unless a test says otherwise. */
  readonly root?: string;
  /** The racket executable: $RACKET, or `racket` on the PATH. */
  readonly executable?: string;
  readonly defaultTimeoutMs?: number;
}

/** How long past its time limit a run may go before the process is killed. */
const GRACE_MS = 5000;

type Interruption = Evaluation & { status: "interrupted" };

interface Request {
  readonly source: string;
  readonly timeoutMs: number;
  readonly resolve: (evaluation: Evaluation) => void;
}

class RacketNodeEvaluator implements SchemeEvaluator, Stoppable, Closable {
  private readonly command: string;
  private readonly args: readonly string[];
  private readonly root: string;
  private readonly defaultTimeoutMs: number;
  private child: ChildProcessWithoutNullStreams | null = null;
  private stderr = "";
  private current: { request: Request; watchdog: ReturnType<typeof setTimeout> } | null = null;
  private readonly queue: Request[] = [];

  constructor(command: string, args: readonly string[], root: string, defaultTimeoutMs: number) {
    this.command = command;
    this.args = args;
    this.root = root;
    this.defaultTimeoutMs = defaultTimeoutMs;
  }

  evaluate(source: string, options?: EvaluateOptions): Promise<Evaluation> {
    const timeoutMs = options?.timeoutMs ?? this.defaultTimeoutMs;
    return new Promise((resolve) => {
      this.queue.push({ source, timeoutMs, resolve });
      this.next();
    });
  }

  stop(): void {
    this.kill();
    this.finishAll({ status: "interrupted", reason: "stopped", detail: "" });
  }

  close(): Promise<void> {
    this.stop();
    return Promise.resolve();
  }

  private next(): void {
    if (this.current !== null) return;
    const request = this.queue.shift();
    if (request === undefined) return;
    const child = this.child ?? this.start();
    const watchdog = setTimeout(() => {
      this.kill();
      this.finish(timeout(request.timeoutMs));
    }, request.timeoutMs + GRACE_MS);
    this.current = { request, watchdog };
    child.stdin.write(`${JSON.stringify({ source: request.source, timeoutMs: request.timeoutMs })}\n`);
  }

  private start(): ChildProcessWithoutNullStreams {
    const child = spawn(this.command, [...this.args], { cwd: this.root });
    this.child = child;
    this.stderr = "";
    child.stderr.setEncoding("utf8");
    child.stderr.on("data", (chunk: string) => {
      this.stderr = (this.stderr + chunk).slice(-2000);
    });
    child.stdin.on("error", () => {
      // A dead process: its "exit" or "error" event settles the request.
    });
    createInterface({ input: child.stdout }).on("line", (line) => {
      if (this.child !== child) return;
      const evaluation = parseReply(line, this.current?.request.timeoutMs ?? 0);
      if (evaluation !== null) {
        this.finish(evaluation);
        return;
      }
      // A line that is not a reply: the runner is out of step with its requests.
      this.kill();
      this.finish({ status: "interrupted", reason: "unavailable", detail: `racket/runner.rkt replied: ${line}` });
    });
    child.on("error", (error) => {
      if (this.child !== child) return;
      this.child = null;
      this.finishAll({ status: "interrupted", reason: "unavailable", detail: error.message });
    });
    child.on("exit", (code) => {
      if (this.child !== child) return;
      this.child = null;
      const why = this.stderr.trim() === "" ? `racket exited with code ${String(code)}` : this.stderr.trim();
      this.finishAll({ status: "interrupted", reason: "unavailable", detail: why });
    });
    return child;
  }

  /** Settles the request in progress and sends the next one. */
  private finish(evaluation: Evaluation): void {
    const current = this.current;
    if (current === null) return;
    clearTimeout(current.watchdog);
    this.current = null;
    current.request.resolve(evaluation);
    this.next();
  }

  private finishAll(evaluation: Interruption): void {
    if (this.current !== null) clearTimeout(this.current.watchdog);
    const requests = [...(this.current === null ? [] : [this.current.request]), ...this.queue.splice(0)];
    this.current = null;
    for (const request of requests) request.resolve(evaluation);
  }

  private kill(): void {
    const child = this.child;
    this.child = null;
    child?.kill();
  }
}

function timeout(timeoutMs: number): Interruption {
  return { status: "interrupted", reason: "timeout", detail: `${String(timeoutMs / 1000)} s` };
}

function isFormResult(value: unknown): value is FormResult {
  return isFields(value) && isArrayOf(value.values, isString) && isString(value.output);
}

/**
 * The runner's reply line, with the detail of a timeout filled in as Hoot's
 * adapter does; null when the line is not a reply of the shape the runner's
 * header gives.
 */
export function parseReply(line: string, timeoutMs: number): Evaluation | null {
  let value: unknown;
  try {
    value = JSON.parse(line);
  } catch {
    return null;
  }
  if (!isFields(value)) return null;
  if (value.status === "interrupted") return timeout(timeoutMs);
  const { status, forms, output, message } = value;
  if (!isArrayOf(forms, isFormResult)) return null;
  if (status === "ok") return { status, forms };
  if (status === "error" && isString(output) && isString(message)) return { status, forms, output, message };
  return null;
}

export function createRacketNodeEvaluator(options: RacketNodeOptions = {}): SchemeEvaluator & Stoppable & Closable {
  const root = options.root ?? fileURLToPath(new URL("../../..", import.meta.url));
  const executable = options.executable ?? process.env.RACKET ?? "racket";
  return new RacketNodeEvaluator(
    executable,
    [join(root, "racket", "runner.rkt"), join(root, "hoot", "prelude.scm")],
    root,
    options.defaultTimeoutMs ?? 20_000,
  );
}
