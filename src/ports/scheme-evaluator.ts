// Ports to a Scheme implementation. Every evaluation starts from a fresh
// environment that holds the implementation's base language (R7RS-small in
// Hoot, R5RS in Racket) and the course library.

import type { Evaluation } from "../core/results/evaluation.ts";

export interface EvaluateOptions {
  /** Interrupt the run after this many milliseconds. */
  readonly timeoutMs?: number;
}

export interface SchemeEvaluator {
  evaluate(source: string, options?: EvaluateOptions): Promise<Evaluation>;
}

/** Stops the run in progress; it resolves as interrupted with reason "stopped". */
export interface Stoppable {
  stop(): void;
}

/** Releases the evaluator's resources (a Node process must close it to exit). */
export interface Closable {
  close(): Promise<void>;
}
