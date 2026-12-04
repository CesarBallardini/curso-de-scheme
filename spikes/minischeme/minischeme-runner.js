// minischeme-runner.js -- framework-free wrapper around the WebRacket MiniScheme wasm.
//
// The WebRacket build (dist/runner.html + .wasm) installs `globalThis.MiniScheme`
// when its module script runs. This file lazy-loads that script once, serialises
// runs (MiniScheme has ONE global environment and ONE job slot per wasm instance),
// and drives the step-limited job API so a run can be stopped or time out without
// freezing the page.

const DIST = new URL('./dist/', import.meta.url);
let loading = null;

/** Load the wasm runtime once; resolves to the MiniScheme API object. */
export function loadMiniScheme() {
  if (loading) return loading;
  loading = (async () => {
    const startMs = performance.now();
    // build.sh extracts the generated page's inline loader into an ES module whose
    // .wasm URLs resolve against its own location. Its top-level await finishes
    // after the Racket program ran, i.e. after globalThis.MiniScheme exists.
    await import(new URL('minischeme-host.mjs', DIST).href);
    if (!globalThis.MiniSchemeReady) throw new Error('MiniScheme did not initialise');
    globalThis.MiniSchemeLoadMs = performance.now() - startMs;
    return globalThis.MiniScheme;
  })();
  return loading;
}

let queue = Promise.resolve();
const yieldToBrowser = () => new Promise((r) => setTimeout(r, 0));

/**
 * Format one raw MiniScheme answer ("<display output>=> value") REPL-style:
 * hide the echo of `define` and `#<void>` results (as Racket does), mark errors.
 */
export function formatAnswer(raw, form = '') {
  let text = raw;
  if (/^\((define|set!)\b/.test(form)) text = text.replace(/=> [^\n]*$/, '');
  text = text.replace(/=> #<void>$/, '');
  text = text.replace(/=> (eval|read) error: /g, 'Error: ');
  return text.replace(/^=> /gm, '⇒ ').replace(/\n$/, '');
}

/**
 * Run `src` in a fresh environment (optionally after `preload`).
 * Returns {results: [{form, status, out}], elapsedMs}. `control.stop()` stops it.
 */
export function runProgram(src, { preload = '', timeoutMs = 10000, slice = 20000, control = {} } = {}) {
  const job = queue.then(async () => {
    const MS = await loadMiniScheme();
    const startMs = performance.now();
    let stopRequested = false;
    control.stop = () => { stopRequested = true; MS.stop(); };
    MS.reset();
    if (preload) {
      const pre = MS.split(preload);
      if (!pre[0]) return { results: [{ form: '(preload)', status: 'error', out: pre[1] }], elapsedMs: 0 };
      for (const f of pre[1]) MS.evalForm(f);
    }
    const [ok, forms] = MS.split(src);
    if (!ok) return { results: [{ form: '', status: 'error', out: '=> read error: ' + forms }], elapsedMs: 0 };
    const results = [];
    for (const form of forms) {
      let [status, out] = MS.start(form);
      while (status === 'ready' || status === 'running') {
        [status, out] = MS.step(slice);
        if (status !== 'running') break;
        if (performance.now() - startMs > timeoutMs) { MS.stop(); [status, out] = MS.step(1); out += ' (timeout)'; }
        else if (stopRequested) { [status, out] = MS.step(1); }
        else await yieldToBrowser();
      }
      results.push({ form, status, out });
      if (status === 'error' || status === 'stopped') break;
    }
    return { results, elapsedMs: performance.now() - startMs };
  });
  queue = job.catch(() => {});
  return job;
}
