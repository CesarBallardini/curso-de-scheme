// Node worker_threads host for dist/runner.wasm, used by checklist.mjs.
// Same protocol as the browser worker (web/hoot-worker.js).
const { parentPort, workerData } = require('node:worker_threads');
const path = require('node:path');
const dist = path.join(__dirname, 'dist');
const { Scheme } = require(path.join(dist, 'reflect.js'));
const str = (x) => (typeof x === 'string' ? x : x.reflector.string_value(x));
const decode = (reply) => reply === '' ? [] :
  reply.split('\x1e').map((s) => ({ kind: { v: 'value', o: 'output', e: 'error' }[s[0]], text: s.slice(1) }));

let api;
(async () => {
  const t0 = performance.now();
  const [run, loadPrelude] = await Scheme.load_main(path.join(dist, 'runner.wasm'),
                                                    { reflect_wasm_dir: dist });
  api = { run, loadPrelude };
  const loadMs = performance.now() - t0;
  let preludeMs = 0, preludeItems = [];
  if (workerData && workerData.prelude) {
    const t1 = performance.now();
    preludeItems = decode(str(loadPrelude.call(workerData.prelude)[0]));
    preludeMs = performance.now() - t1;
  }
  parentPort.postMessage({ type: 'ready', loadMs, preludeMs, preludeItems });
})();

parentPort.on('message', ({ id, src }) => {
  const t0 = performance.now();
  let items;
  try {
    items = decode(str(api.run.call(src)[0]));
  } catch (e) {
    items = [{ kind: 'error', text: 'JS: ' + e }];
  }
  parentPort.postMessage({ type: 'result', id, items, ms: performance.now() - t0 });
});
