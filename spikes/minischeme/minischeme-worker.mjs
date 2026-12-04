// minischeme-worker.mjs -- alternative isolation: one MiniScheme instance per module Worker.
// Messages in:  {id, src, preload}   Messages out: {id, results, elapsedMs} | {ready, loadMs} | {id, error}
// A runaway program is stopped by worker.terminate() and a fresh worker is spawned.
const startMs = performance.now();
await import(new URL('./dist/minischeme-host.mjs', import.meta.url).href);
const MS = globalThis.MiniScheme;
postMessage({ ready: true, loadMs: performance.now() - startMs });

onmessage = ({ data: { id, src, preload } }) => {
  try {
    const startMs = performance.now();
    MS.reset();
    if (preload) for (const f of MS.split(preload)[1]) MS.evalForm(f);
    const [ok, forms] = MS.split(src);
    const results = ok
      ? forms.map((form) => ({ form, status: 'done', out: MS.evalForm(form) }))
      : [{ form: '', status: 'error', out: '=> read error: ' + forms }];
    postMessage({ id, results, elapsedMs: performance.now() - startMs });
  } catch (e) {
    postMessage({ id, error: String(e) });
  }
};
