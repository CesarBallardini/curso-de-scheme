// Web Worker (module) that hosts runner.wasm in the browser. A run that never
// ends is stopped by terminating this worker (Detener).

import { evaluateReflect, workerHandler, type FromWorker, type ToWorker } from "../hoot/worker-protocol.ts";
import { installWasmMimeFallback } from "../hoot/wasm-mime.ts";

interface WorkerScope {
  window?: unknown;
  postMessage(message: FromWorker): void;
  onmessage: ((event: MessageEvent<ToWorker>) => void) | null;
}

const scope = globalThis as unknown as WorkerScope;
// reflect.js takes its browser code paths (fetch, instantiateStreaming) only
// when `window` exists; in a worker it would otherwise try Node's require.
scope.window = scope;
installWasmMimeFallback(WebAssembly);

const handle = workerHandler(
  async (location) => {
    const response = await fetch(`${location}/reflect.js`);
    if (!response.ok) throw new Error(`reflect.js: HTTP ${String(response.status)}`);
    return evaluateReflect(await response.text());
  },
  (message) => {
    scope.postMessage(message);
  },
);
scope.onmessage = (event) => {
  handle(event.data);
};
