// The SchemeEvaluator of the site: runner.wasm in a Web Worker. Nothing is
// downloaded before the first evaluation.

import type { FromWorker, ToWorker } from "../hoot/worker-protocol.ts";
import { WorkerEvaluator, type WorkerChannel } from "../hoot/worker-evaluator.ts";

function webWorkerChannel(): WorkerChannel {
  // Vite bundles the worker from this literal `new URL(..., import.meta.url)`.
  const worker = new Worker(new URL("./worker.ts", import.meta.url), { type: "module" });
  return {
    post(message: ToWorker) {
      worker.postMessage(message);
    },
    onMessage(listener) {
      worker.onmessage = (event: MessageEvent<FromWorker>) => {
        listener(event.data);
      };
    },
    onError(listener) {
      worker.onerror = (event) => {
        listener(event.message || "no se pudo iniciar el worker");
      };
    },
    terminate() {
      worker.terminate();
    },
  };
}

/**
 * @param base the site's base URL (import.meta.env.BASE_URL); the runner's
 *   files are served from `${base}hoot/`.
 */
export function createHootWorkerEvaluator(base: string, timeoutMs = 5000): WorkerEvaluator {
  return new WorkerEvaluator({
    spawn: webWorkerChannel,
    location: new URL(`${base}hoot`, window.location.href).href,
    prelude: async () => (await import("../../../hoot/prelude.scm?raw")).default,
    defaultTimeoutMs: timeoutMs,
  });
}
