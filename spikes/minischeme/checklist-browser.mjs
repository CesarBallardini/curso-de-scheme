// checklist-browser.mjs -- the checklist itself, run INSIDE the page (demo.html).
// Drivers (checklist.mjs with Playwright, tools/checklist_cdp.py with a local
// Chrome/Edge) only navigate to demo.html and call runChecklist().
import { makeCases } from './cases.mjs';

const sleep = (delayMs) => new Promise((r) => setTimeout(r, delayMs));
const $ = (s) => document.querySelector(s);
async function waitFor(pred, timeoutMs = 120000) {
  const startMs = performance.now();
  while (!pred()) {
    if (performance.now() - startMs > timeoutMs) throw new Error('waitFor timeout');
    await sleep(10);
  }
}
async function clickRun(ed) {
  $(`${ed} .run`).click();
  await sleep(0);
  await waitFor(() => !$(`${ed} .run`).disabled);
  return $(`${ed} .out`).textContent;
}

export async function runChecklist({ only = null, log = () => {} } = {}) {
  const report = { userAgent: navigator.userAgent, crossOriginIsolated: self.crossOriginIsolated, cases: [] };
  const nav = performance.getEntriesByType('navigation')[0];
  report.pageLoadMs = nav ? nav.loadEventEnd - nav.startTime : null;

  // First Run = lazy load of the wasm runtime + first evaluation.
  let startMs = performance.now();
  report.firstRunOutput = await clickRun('#ed1');
  report.firstRunMs = performance.now() - startMs;
  report.wasmLoadMs = globalThis.MiniSchemeLoadMs;
  report.transfer = performance.getEntriesByType('resource')
    .filter((e) => /dist\//.test(e.name))
    .map((e) => ({ file: e.name.split('/').pop(), transferSize: e.transferSize, decodedBodySize: e.decodedBodySize, durationMs: Math.round(e.duration) }));
  startMs = performance.now();
  await clickRun('#ed1');
  report.secondRunMs = performance.now() - startMs;

  const { runProgram, formatAnswer } = await import('./minischeme-runner.js');
  const MS = globalThis.MiniScheme;
  startMs = performance.now();
  for (let i = 0; i < 20; i++) MS.reset();
  report.resetMs = (performance.now() - startMs) / 20;
  const lib = await (await fetch('./preload-sample.scm')).text();
  startMs = performance.now();
  await runProgram('1', { preload: lib });
  report.preloadRunMs = performance.now() - startMs;

  for (const [id, title, src, preload] of makeCases(lib)) {
    if (only && !only.includes(id)) continue;
    const startMs = performance.now();
    let res;
    try {
      res = await runProgram(src, { preload: preload || '', timeoutMs: 120000 });
    } catch (e) {
      res = { results: [{ form: '', status: 'exception', out: String(e).slice(0, 400) }] };
    }
    const elapsedMs = Math.round(performance.now() - startMs);
    const results = res.results.map((r) => ({ ...r, shown: formatAnswer(r.out, r.form) }));
    report.cases.push({ id, title, src, elapsedMs, results });
    log(`--- ${id} ${title} (${elapsedMs} ms)\n` + results.map((r) => `   [${r.status}] ${r.out.replace(/\n/g, ' | ').slice(0, 300)}`).join('\n'));
  }

  // g: editors are independent and a re-run starts clean.
  $('#ed1 textarea').value = '(define secreto 42)\nsecreto';
  $('#ed2 textarea').value = 'secreto';
  report.g = { ed1: await clickRun('#ed1'), ed2: await clickRun('#ed2') };
  $('#ed1 textarea').value = 'secreto';
  report.g.ed1Rerun = await clickRun('#ed1');
  log('--- g ' + JSON.stringify(report.g));

  // f: infinite loop + Stop button; is the page responsive meanwhile?
  $('#ed2 textarea').value = '(display "antes ")\n(let loop () (loop))';
  $('#ed2 .run').click();
  await sleep(300);
  const lat = [];
  for (let i = 0; i < 10; i++) { const beforeMs = performance.now(); await sleep(0); lat.push(performance.now() - beforeMs); }
  report.f = { maxTimerLatencyMs: Math.max(...lat), stopEnabled: !$('#ed2 .stop').disabled };
  startMs = performance.now();
  $('#ed2 .stop').click();
  await waitFor(() => !$('#ed2 .run').disabled, 10000);
  report.f.stopToIdleMs = performance.now() - startMs;
  report.f.output = $('#ed2 .out').textContent;
  startMs = performance.now();
  const r = await runProgram('(let loop () (loop))', { timeoutMs: 1000 });
  report.f.timeoutRun = { elapsedMs: performance.now() - startMs, out: r.results.map((x) => x.status + ': ' + x.out) };
  report.f.afterStop = (await runProgram('(+ 1 2)')).results[0].out;
  log('--- f ' + JSON.stringify(report.f));

  // Alternative Stop: module Worker + terminate() + respawn.
  const spawn = () => new Promise((resolve, reject) => {
    const startMs = performance.now();
    const w = new Worker('./minischeme-worker.mjs', { type: 'module' });
    w.onerror = (e) => reject(new Error('worker error: ' + (e.message || 'unknown')));
    w.onmessage = ({ data }) => { if (data.ready) resolve({ w, spawnMs: performance.now() - startMs, loadMs: data.loadMs }); };
  });
  const ask = (w, src) => new Promise((res) => { w.onmessage = ({ data }) => res(data); w.postMessage({ id: 1, src }); });
  try {
    const first = await spawn();
    const ok = await ask(first.w, '(define (f n) (* n 2))\n(f 21)');
    first.w.postMessage({ id: 2, src: '(let loop () (loop))' });
    await sleep(500);
    startMs = performance.now();
    first.w.terminate();
    const second = await spawn();
    const respawnMs = performance.now() - startMs;
    const after = await ask(second.w, 'f');
    second.w.terminate();
    report.worker = { firstSpawnMs: first.spawnMs, firstLoadMs: first.loadMs, result: ok.results.map((x) => x.out),
      respawnMs, secondLoadMs: second.loadMs, afterRespawn: after.results.map((x) => x.out) };
  } catch (e) { report.worker = { error: String(e) }; }
  log('--- worker ' + JSON.stringify(report.worker));
  return report;
}
