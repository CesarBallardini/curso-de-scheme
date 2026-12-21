import { describe, expect, it, vi } from "vitest";
import { decodeReply, hootString } from "../../../src/adapters/hoot/protocol.ts";
import { evaluateReflect, workerHandler, type FromWorker } from "../../../src/adapters/hoot/worker-protocol.ts";
import type { ReflectModule } from "../../../src/adapters/hoot/reflect.js";

const RS = "\u001e";

describe("decodeReply", () => {
  it("groups values and output by form", () => {
    expect(decodeReply(["v3", "f", "f", "ohola", "v1", "v2", "f"].join(RS))).toEqual({
      status: "ok",
      forms: [
        { values: ["3"], output: "" },
        { values: [], output: "" },
        { values: ["1", "2"], output: "hola" },
      ],
    });
  });

  it("stops at an error, keeping the failing form's output", () => {
    expect(decodeReply(["v1", "f", "oa", "ob", "ecar: mal"].join(RS))).toEqual({
      status: "error",
      forms: [{ values: ["1"], output: "" }],
      output: "ab",
      message: "car: mal",
    });
  });

  it("reads an empty reply as no forms", () => {
    expect(decodeReply("")).toEqual({ status: "ok", forms: [] });
  });

  it("skips an item with a tag it does not know", () => {
    expect(decodeReply(["v1", "x?", "f"].join(RS))).toEqual({ status: "ok", forms: [{ values: ["1"], output: "" }] });
  });

  it("keeps values that contain newlines", () => {
    expect(decodeReply(`v"a\nb"${RS}f`)).toEqual({ status: "ok", forms: [{ values: ['"a\nb"'], output: "" }] });
  });
});

describe("hootString", () => {
  it("reads JS strings and Hoot's mutable strings", () => {
    expect(hootString("x")).toBe("x");
    const mutable = { reflector: { string_value: (value: unknown) => (value === mutable ? "y" : "") } };
    expect(hootString(mutable)).toBe("y");
  });

  it("refuses anything else", () => {
    expect(() => hootString(7)).toThrow("runner.wasm returned 7, not a string");
    expect(() => hootString({ reflector: {} })).toThrow(TypeError);
  });
});

describe("evaluateReflect", () => {
  it("runs the script with its own exports and require", () => {
    const require = vi.fn(() => "fs");
    const module = evaluateReflect("exports.Scheme = { kind: require('fs'), load_main() {} };", require);
    expect(module.Scheme).toMatchObject({ kind: "fs" });
    expect(require).toHaveBeenCalledWith("fs");
  });

  it("accepts a class with a static load_main, and refuses a script that defines no Scheme", () => {
    expect(typeof evaluateReflect("exports.Scheme = class { static load_main() {} };").Scheme).toBe("function");
    expect(() => evaluateReflect("exports.Otro = 1;")).toThrow("reflect.js did not define Scheme.load_main");
  });
});

function fakeReflect(run: (source: string) => unknown, preludeReply = "f", loadMain = vi.fn()): ReflectModule {
  loadMain.mockImplementation(() =>
    Promise.resolve([{ call: (source: string) => [run(source)] }, { call: () => [preludeReply] }]),
  );
  return { Scheme: { load_main: loadMain } };
}

async function settle(): Promise<void> {
  await new Promise((resolve) => setTimeout(resolve, 0));
}

describe("workerHandler", () => {
  it("loads the runner and the prelude, then answers runs, queued or not", async () => {
    const posted: FromWorker[] = [];
    const loadMain = vi.fn();
    const reflect = fakeReflect((source) => `v${source}${RS}f`, "f", loadMain);
    const handle = workerHandler(
      () => Promise.resolve(reflect),
      (m) => posted.push(m),
    );
    handle({ type: "run", id: 1, source: "antes" });
    handle({ type: "init", location: "/hoot", prelude: "(define x 1)" });
    await settle();
    handle({ type: "run", id: 2, source: "después" });
    expect(posted).toEqual([
      { type: "ready" },
      { type: "result", id: 1, reply: `vantes${RS}f` },
      { type: "result", id: 2, reply: `vdespués${RS}f` },
    ]);
    expect(loadMain).toHaveBeenCalledWith("/hoot/runner.wasm", { reflect_wasm_dir: "/hoot" });
  });

  it("reports a JS exception of a run as a crash", async () => {
    const posted: FromWorker[] = [];
    const handle = workerHandler(
      () =>
        Promise.resolve(
          fakeReflect(() => {
            throw new Error("roto");
          }),
        ),
      (m) => posted.push(m),
    );
    handle({ type: "init", location: "/hoot", prelude: "" });
    await settle();
    handle({ type: "run", id: 7, source: "x" });
    expect(posted.at(-1)).toEqual({ type: "crash", id: 7, message: "Error: roto" });
  });

  it("reports a prelude error or a load failure as fatal", async () => {
    const posted: FromWorker[] = [];
    const broken = workerHandler(
      () => Promise.resolve(fakeReflect(() => "", "eno anda")),
      (m) => posted.push(m),
    );
    broken({ type: "init", location: "/hoot", prelude: "(" });
    const missing = workerHandler(
      () => Promise.reject(new Error("reflect.js: HTTP 404")),
      (m) => posted.push(m),
    );
    missing({ type: "init", location: "/hoot", prelude: "" });
    const thrown = workerHandler(
      // eslint-disable-next-line @typescript-eslint/prefer-promise-reject-errors
      () => Promise.reject("texto"),
      (m) => posted.push(m),
    );
    thrown({ type: "init", location: "/hoot", prelude: "" });
    await settle();
    expect(posted).toHaveLength(3);
    expect(posted).toEqual(
      expect.arrayContaining([
        { type: "fatal", message: "course library (prelude.scm): no anda" },
        { type: "fatal", message: "reflect.js: HTTP 404" },
        { type: "fatal", message: "texto" },
      ]),
    );
  });
  it("reports a runner.wasm that does not return its two procedures as fatal", async () => {
    const posted: FromWorker[] = [];
    const handle = workerHandler(
      () => Promise.resolve({ Scheme: { load_main: () => Promise.resolve([1]) } }),
      (m) => posted.push(m),
    );
    handle({ type: "init", location: "/hoot", prelude: "" });
    await settle();
    expect(posted).toEqual([
      { type: "fatal", message: "runner.wasm did not return its two procedures, run and the prelude's loader" },
    ]);
  });
});
