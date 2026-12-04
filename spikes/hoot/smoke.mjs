const { Scheme } = await import('./dist/reflect.js');
const str = (x) => typeof x === "string" ? x : x.reflector.string_value(x);
let t0 = performance.now();
const [run, loadPrelude, skipped] = await Scheme.load_main("dist/runner.wasm", { reflect_wasm_dir: "dist" });
console.log("skipped:", str(skipped.call()[0]), 'load ms', (performance.now() - t0).toFixed(0));
const tests = process.argv.slice(2);
for (const src of tests) {
  t0 = performance.now();
  let out;
  try { out = str(run.call(src)[0]).split("\x1e"); } catch (e) { out = 'JS EXC: ' + e; }
  console.log(JSON.stringify(src.slice(0, 60)), '=>', JSON.stringify(out), (performance.now() - t0).toFixed(1) + 'ms');
}
