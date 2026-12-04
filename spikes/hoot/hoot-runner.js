// hoot-runner.js -- page-side loader for the Hoot Scheme runner.
//
//   import { createSchemeRunner } from './hoot-runner.js';
//   const scheme = createSchemeRunner({ workerUrl, preludeUrl, timeoutMs });
//   const { items, ms } = await scheme.run('(+ 1 2)');   // lazy: first call loads
//   scheme.stop();                                       // kills a running program
//
// Nothing is downloaded until the first run().  Every run() gets a fresh
// Scheme environment, so several editors can share one runner.  A run that
// exceeds timeoutMs, or one stopped with stop(), terminates the worker; the
// next run() spawns a new one (and pays the load cost again).

export function createSchemeRunner({ workerUrl, preludeUrl = null, timeoutMs = 10000, onStatus = () => {} } = {}) {
  let worker = null;      // current Worker, or null
  let ready = null;       // Promise resolved with the 'ready' message
  let nextId = 0;
  const pending = new Map();   // id -> { resolve, timer }

  function spawn() {
    const t0 = performance.now();
    onStatus({ state: 'loading' });
    worker = new Worker(workerUrl);
    const w = worker;
    ready = new Promise((resolve, reject) => {
      w.onmessage = ({ data }) => {
        if (data.type === 'ready') {
          data.spawnMs = performance.now() - t0;
          onStatus({ state: 'ready', ...data });
          resolve(data);
        } else if (data.type === 'fatal') {
          reject(new Error(data.message));
        } else if (data.type === 'result') {
          const p = pending.get(data.id);
          if (!p) return;
          clearTimeout(p.timer);
          pending.delete(data.id);
          if (data.broken) kill();
          p.resolve(data);
        }
      };
      w.onerror = (e) => reject(new Error(e.message || 'worker error'));
    });
    worker.postMessage({ type: 'init', preludeUrl });
    return ready;
  }

  function kill(reason = 'detenido') {
    if (!worker) return;
    worker.terminate();
    worker = null;
    ready = null;
    for (const [id, p] of pending) {
      clearTimeout(p.timer);
      p.resolve({ id, stopped: true, items: [{ kind: 'error', text: reason }], ms: 0 });
    }
    pending.clear();
    onStatus({ state: 'stopped' });
  }

  async function run(src) {
    let info;
    try {
      info = await (ready ?? spawn());
    } catch (e) {
      // Load failed (old browser, wrong .wasm Content-Type, network): drop
      // the worker so the next run() retries from scratch.
      kill('no se pudo cargar Scheme');
      throw e;
    }
    const id = nextId++;
    return new Promise((resolve) => {
      const timer = setTimeout(
        () => kill(`detenido: superó ${timeoutMs / 1000} s (¿un ciclo infinito?)`), timeoutMs);
      pending.set(id, { resolve: (r) => resolve({ ...r, loadInfo: info }), timer });
      worker.postMessage({ id, src });
    });
  }

  return { run, stop: () => kill(), get loaded() { return !!ready; } };
}
