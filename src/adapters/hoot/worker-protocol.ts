// The messages between a worker that hosts runner.wasm (a Web Worker in the
// browser, a worker thread in Node) and the evaluator that drives it, and the
// worker side of the protocol, shared by both hosts.

import { decodeReply, hootString } from "./protocol.ts";
import type { ReflectModule, SchemeClass, SchemeProcedure } from "./reflect.js";

export type ToWorker =
  | { readonly type: "init"; readonly location: string; readonly prelude: string }
  | { readonly type: "run"; readonly id: number; readonly source: string };

export type FromWorker =
  | { readonly type: "ready" }
  | { readonly type: "fatal"; readonly message: string }
  | { readonly type: "result"; readonly id: number; readonly reply: string }
  | { readonly type: "crash"; readonly id: number; readonly message: string };

/** An object or a class (reflect.js's Scheme is one) with the method `name`. */
function hasMethod(value: unknown, name: string): boolean {
  return (
    (typeof value === "object" || typeof value === "function") &&
    value !== null &&
    typeof Reflect.get(value, name) === "function"
  );
}

function isSchemeClass(value: unknown): value is SchemeClass {
  return hasMethod(value, "load_main");
}

function isSchemeProcedure(value: unknown): value is SchemeProcedure {
  return hasMethod(value, "call");
}

/** Evaluates reflect.js's text as a CommonJS module, without touching globals. */
export function evaluateReflect(text: string, nodeRequire?: (id: string) => unknown): ReflectModule {
  const exports: { Scheme?: unknown } = {};
  // reflect.js is a classic script that fills `exports` when it exists.
  // eslint-disable-next-line @typescript-eslint/no-implied-eval, @typescript-eslint/no-unsafe-call
  new Function("exports", "require", text)(exports, nodeRequire);
  const { Scheme } = exports;
  if (!isSchemeClass(Scheme)) throw new Error("reflect.js did not define Scheme.load_main");
  return { Scheme };
}

async function startRunner(reflect: ReflectModule, location: string, prelude: string): Promise<SchemeProcedure> {
  const [run, loadPrelude] = await reflect.Scheme.load_main(`${location}/runner.wasm`, {
    reflect_wasm_dir: location,
  });
  if (!isSchemeProcedure(run) || !isSchemeProcedure(loadPrelude)) {
    throw new Error("runner.wasm did not return its two procedures, run and the prelude's loader");
  }
  const loaded = decodeReply(hootString(loadPrelude.call(prelude)[0]));
  if (loaded.status === "error") throw new Error(`course library (prelude.scm): ${loaded.message}`);
  return run;
}

/**
 * The worker side: answers `init` once runner.wasm and the course library are
 * loaded, and every `run` with the runner's reply. Runs that arrive before
 * the runner is ready wait in a queue.
 */
export function workerHandler(
  loadReflect: (location: string) => Promise<ReflectModule>,
  post: (message: FromWorker) => void,
): (message: ToWorker) => void {
  let run: SchemeProcedure | null = null;
  const queue: { id: number; source: string }[] = [];
  const answer = (procedure: SchemeProcedure, id: number, source: string): void => {
    try {
      post({ type: "result", id, reply: hootString(procedure.call(source)[0]) });
    } catch (error) {
      post({ type: "crash", id, message: String(error) });
    }
  };
  return (message) => {
    if (message.type === "run") {
      if (run === null) queue.push(message);
      else answer(run, message.id, message.source);
      return;
    }
    loadReflect(message.location)
      .then((reflect) => startRunner(reflect, message.location, message.prelude))
      .then((procedure) => {
        run = procedure;
        post({ type: "ready" });
        for (const queued of queue.splice(0)) answer(procedure, queued.id, queued.source);
      })
      .catch((error: unknown) => {
        post({ type: "fatal", message: error instanceof Error ? error.message : String(error) });
      });
  };
}
