// The SchemeEvaluator for Node: runner.wasm in a worker thread, the same
// files the site serves (docs/public/hoot/) and the same course library.

import { readFile } from "node:fs/promises";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { Worker } from "node:worker_threads";
import type { FromWorker, ToWorker } from "../hoot/worker-protocol.ts";
import { WorkerEvaluator, type WorkerChannel } from "../hoot/worker-evaluator.ts";

function nodeChannel(): WorkerChannel {
  const worker = new Worker(new URL("./worker.ts", import.meta.url));
  return {
    post(message: ToWorker) {
      worker.postMessage(message);
    },
    onMessage(listener) {
      worker.on("message", (message: FromWorker) => {
        listener(message);
      });
    },
    onError(listener) {
      worker.on("error", (error: Error) => {
        listener(error.message);
      });
    },
    terminate() {
      void worker.terminate();
    },
  };
}

export interface HootNodeOptions {
  /** Where docs/public/hoot/ and hoot/prelude.scm are: this repository, unless a test says otherwise. */
  readonly root?: string;
  readonly defaultTimeoutMs?: number;
}

export function createHootNodeEvaluator(options: HootNodeOptions = {}): WorkerEvaluator {
  const root = options.root ?? fileURLToPath(new URL("../../..", import.meta.url));
  return new WorkerEvaluator({
    spawn: nodeChannel,
    location: join(root, "docs", "public", "hoot"),
    prelude: () => readFile(join(root, "hoot", "prelude.scm"), "utf8"),
    defaultTimeoutMs: options.defaultTimeoutMs ?? 20_000,
  });
}
