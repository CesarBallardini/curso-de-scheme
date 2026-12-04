// Worker thread that hosts runner.wasm in Node (tools, tests, benchmarks).

import { readFile } from "node:fs/promises";
import { createRequire } from "node:module";
import { join } from "node:path";
import { parentPort } from "node:worker_threads";
import { evaluateReflect, workerHandler, type FromWorker, type ToWorker } from "../hoot/worker-protocol.ts";

const port = parentPort;
if (port === null) throw new Error("hoot-node/worker.ts must run as a worker thread");

const require = createRequire(import.meta.url);
const handle = workerHandler(
  async (location) => evaluateReflect(await readFile(join(location, "reflect.js"), "utf8"), require),
  (message: FromWorker) => {
    port.postMessage(message);
  },
);
port.on("message", (message: ToWorker) => {
  handle(message);
});
