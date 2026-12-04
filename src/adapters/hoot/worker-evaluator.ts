// A SchemeEvaluator over runner.wasm hosted in a worker. The worker starts on
// the first evaluation (nothing is loaded before), runs are answered in
// order, and a run that exceeds its time limit, or `stop()`, terminates the
// worker: WebAssembly cannot be interrupted any other way. The next
// evaluation starts a new worker.

import type { Evaluation } from "../../core/results/evaluation.ts";
import type { Closable, EvaluateOptions, SchemeEvaluator, Stoppable } from "../../ports/scheme-evaluator.ts";
import { decodeReply } from "./protocol.ts";
import type { FromWorker, ToWorker } from "./worker-protocol.ts";

/** The host-specific side of a worker (Web Worker or worker thread). */
export interface WorkerChannel {
  post(message: ToWorker): void;
  onMessage(listener: (message: FromWorker) => void): void;
  onError(listener: (message: string) => void): void;
  terminate(): void;
}

export interface WorkerEvaluatorOptions {
  readonly spawn: () => WorkerChannel;
  /** Where runner.wasm, reflect.js, reflect.wasm and wtf8.wasm are. */
  readonly location: string;
  /** The course library's source (hoot/prelude.scm). */
  readonly prelude: () => Promise<string>;
  readonly defaultTimeoutMs: number;
}

interface Pending {
  readonly resolve: (evaluation: Evaluation) => void;
  /** Set once the run is sent to a ready worker. */
  timer: ReturnType<typeof setTimeout> | null;
}

type Interruption = Evaluation & { status: "interrupted" };

export class WorkerEvaluator implements SchemeEvaluator, Stoppable, Closable {
  private readonly options: WorkerEvaluatorOptions;
  private channel: WorkerChannel | null = null;
  private ready: Promise<WorkerChannel> | null = null;
  private readonly pending = new Map<number, Pending>();
  private nextId = 0;

  constructor(options: WorkerEvaluatorOptions) {
    this.options = options;
  }

  evaluate(source: string, options?: EvaluateOptions): Promise<Evaluation> {
    const timeoutMs = options?.timeoutMs ?? this.options.defaultTimeoutMs;
    const id = this.nextId++;
    return new Promise((resolve) => {
      // Pending from the start, so that stop() also ends a run whose worker
      // is still loading. The time limit counts from when the worker is ready.
      const pending: Pending = { resolve, timer: null };
      this.pending.set(id, pending);
      const current = (): boolean => this.pending.get(id) === pending;
      (this.ready ?? this.start()).then(
        (channel) => {
          if (!current()) return;
          pending.timer = setTimeout(() => {
            this.interrupt({ status: "interrupted", reason: "timeout", detail: `${String(timeoutMs / 1000)} s` });
          }, timeoutMs);
          channel.post({ type: "run", id, source });
        },
        (error: unknown) => {
          if (!current()) return;
          this.interrupt({
            status: "interrupted",
            reason: "unavailable",
            detail: error instanceof Error ? error.message : String(error),
          });
        },
      );
    });
  }

  stop(): void {
    this.interrupt({ status: "interrupted", reason: "stopped", detail: "" });
  }

  close(): Promise<void> {
    this.stop();
    return Promise.resolve();
  }

  private start(): Promise<WorkerChannel> {
    const channel = this.options.spawn();
    this.channel = channel;
    const ready = new Promise<WorkerChannel>((resolve, reject) => {
      channel.onMessage((message) => {
        if (message.type === "ready") resolve(channel);
        else if (message.type === "fatal") reject(new Error(message.message));
        else this.settle(message);
      });
      channel.onError((message) => {
        reject(new Error(message));
      });
      this.options
        .prelude()
        .then((prelude) => {
          channel.post({ type: "init", location: this.options.location, prelude });
        })
        .catch(reject);
    });
    this.ready = ready;
    return ready;
  }

  private settle(message: FromWorker & { type: "result" | "crash" }): void {
    const pending = this.pending.get(message.id);
    if (pending === undefined) return;
    if (pending.timer !== null) clearTimeout(pending.timer);
    this.pending.delete(message.id);
    if (message.type === "result") {
      pending.resolve(decodeReply(message.reply));
    } else {
      // The runner catches Scheme errors itself; a JS exception means the
      // instance may be broken, so it is replaced.
      pending.resolve({ status: "error", forms: [], output: "", message: `error interno: ${message.message}` });
      this.interrupt({ status: "interrupted", reason: "stopped", detail: "" });
    }
  }

  /** Terminates the worker and resolves every pending run with `evaluation`. */
  private interrupt(evaluation: Interruption): void {
    this.channel?.terminate();
    this.channel = null;
    this.ready = null;
    for (const pending of this.pending.values()) {
      if (pending.timer !== null) clearTimeout(pending.timer);
      pending.resolve(evaluation);
    }
    this.pending.clear();
  }
}
