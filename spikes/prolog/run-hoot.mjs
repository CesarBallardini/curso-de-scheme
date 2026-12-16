// Runs Scheme files, concatenated in order, as ONE block of the site's
// runner (runner.wasm, Guile Hoot 0.9.0 with the course's fixes), under
// Node, after loading the course library (hoot/prelude.scm) as the site
// does.  Prints what the program displayed, the value of each form (=>),
// any error, and timings.
//
//   node run-hoot.mjs [--wasm-dir DIR] [--repeat N] file.scm ...
//   node run-hoot.mjs --wasm-dir DIR --program FILE.wasm
//
// DIR defaults to the site's runner, ../../docs/public/hoot; the spike's
// own runner, built by build-hoot.sh, is in dist/.  Paths are relative to
// this directory.  run-hoot.sh runs this in the course's Node image.
import { readFileSync } from "node:fs";
import { createRequire } from "node:module";

const args = process.argv.slice(2);
let wasmDir = "../../docs/public/hoot";
let repeat = 1;
let program = null;
while (args[0]?.startsWith("--")) {
  const flag = args.shift();
  if (flag === "--wasm-dir") wasmDir = args.shift();
  else if (flag === "--repeat") repeat = Number(args.shift());
  else if (flag === "--program") program = args.shift();
  else throw new Error(`unknown flag ${flag}`);
}

const reflect = {};
new Function("exports", "require", readFileSync(`${wasmDir}/reflect.js`, "utf8"))(
  reflect,
  createRequire(import.meta.url),
);
const text = (x) => (typeof x === "string" ? x : x.reflector.string_value(x));

// --program FILE.wasm: a compiled program (not a runner); print what it returns.
if (program) {
  const t = performance.now();
  const values = await reflect.Scheme.load_main(program, { reflect_wasm_dir: wasmDir });
  console.log(values.map(text).join("\n"), `[${(performance.now() - t).toFixed(0)} ms]`);
  process.exit(0);
}

let t0 = performance.now();
const [run, loadPrelude] = await reflect.Scheme.load_main(`${wasmDir}/runner.wasm`, {
  reflect_wasm_dir: wasmDir,
});
const loadMs = performance.now() - t0;
t0 = performance.now();
const prelude = text(loadPrelude.call(readFileSync("../../hoot/prelude.scm", "utf8"))[0]);
const preludeMs = performance.now() - t0;
if (prelude.split("\x1e").some((item) => item.startsWith("e"))) throw new Error(prelude);

const source = args.map((file) => readFileSync(file, "utf8")).join("\n");
const times = [];
let reply = "";
for (let i = 0; i < repeat; i++) {
  t0 = performance.now();
  reply = text(run.call(source)[0]);
  times.push(performance.now() - t0);
}
for (const item of reply.split("\x1e")) {
  if (item.startsWith("o")) process.stdout.write(item.slice(1));
  else if (item.startsWith("v")) console.log(`=> ${item.slice(1)}`);
  else if (item.startsWith("e")) console.log(`ERROR: ${item.slice(1)}`);
}
const ms = (x) => `${x.toFixed(0)} ms`;
console.log(
  `[load ${ms(loadMs)}, prelude ${ms(preludeMs)}, run ${times.map(ms).join(" / ")}]`,
);
if (reply.split("\x1e").some((item) => item.startsWith("e"))) process.exitCode = 1;
