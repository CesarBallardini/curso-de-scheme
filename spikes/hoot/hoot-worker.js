// hoot-worker.js -- classic Web Worker that hosts dist/runner.wasm.
//
// Hoot 0.9.0's reflect.js picks its browser code paths (fetch +
// WebAssembly.instantiateStreaming, console I/O) only when `window` exists;
// in a worker it would otherwise fall through to its Node.js branch and call
// require().  Aliasing window to the worker global makes it work unchanged.
self.window = self;
importScripts('dist/reflect.js');   // defines the global `Scheme` class

const dist = new URL('dist/', self.location.href).href.replace(/\/$/, '');
const str = (x) => (typeof x === 'string' ? x : x.reflector.string_value(x));
const decode = (reply) => reply === '' ? [] :
  reply.split('\x1e').map((s) => ({ kind: { v: 'value', o: 'output', e: 'error' }[s[0]], text: s.slice(1) }));

let api = null;
const queue = [];

async function init(preludeUrl) {
  const t0 = performance.now();
  const [run, loadPrelude] = await Scheme.load_main(dist + '/runner.wasm', { reflect_wasm_dir: dist });
  const loadMs = performance.now() - t0;
  let preludeMs = 0, preludeItems = [];
  if (preludeUrl) {
    const t1 = performance.now();
    const source = await (await fetch(preludeUrl)).text();
    preludeItems = decode(str(loadPrelude.call(source)[0]));
    preludeMs = performance.now() - t1;
  }
  api = { run };
  self.postMessage({ type: 'ready', loadMs, preludeMs, preludeItems });
  while (queue.length) handle(queue.shift());
}

function handle({ id, src }) {
  const t0 = performance.now();
  let items;
  try {
    items = decode(str(api.run.call(src)[0]));
  } catch (e) {
    // Should not happen (the runner catches Scheme errors); if it does, the
    // instance may be in a bad state, so ask the page to respawn us.
    items = [{ kind: 'error', text: 'error interno: ' + e }];
    self.postMessage({ type: 'result', id, items, ms: performance.now() - t0, broken: true });
    return;
  }
  self.postMessage({ type: 'result', id, items, ms: performance.now() - t0 });
}

self.onmessage = ({ data }) => {
  if (data.type === 'init') {
    init(data.preludeUrl).catch((e) => self.postMessage({ type: 'fatal', message: String(e) }));
  } else if (api) {
    handle(data);
  } else {
    queue.push(data);
  }
};
