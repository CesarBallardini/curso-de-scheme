// Headless Chromium checks of dist/demo.html and dist/demo-iframe.html.
// Usage (inside mcr.microsoft.com/playwright): node run-demo.mjs http://host.docker.internal:8765
import { chromium } from 'playwright';
import fs from 'node:fs';

const BASE = process.argv[2] || 'http://host.docker.internal:8765';
const OUT = process.env.OUT || '/work/results';
const log = (...a) => console.log(...a);
const sleep = ms => new Promise(r => setTimeout(r, ms));

function trackBytes(page) {
  const st = { bytes: 0, requests: 0, urls: [] };
  page.on('requestfinished', async req => {
    try {
      const s = await req.sizes();
      st.bytes += s.responseBodySize + s.responseHeadersSize;
      st.requests++;
      st.urls.push([req.url().replace(BASE, ''), s.responseBodySize]);
    } catch { /* ignore */ }
  });
  return st;
}

async function loadDemo(browser, label) {
  const ctx = await browser.newContext();
  const page = await ctx.newPage();
  const st = trackBytes(page);
  page.on('pageerror', e => log('  [pageerror]', e.message));
  const t0 = Date.now();
  await page.goto(`${BASE}/demo.html`);
  await page.waitForSelector('body[data-listo="1"]', { timeout: 180000 });
  const wall = Date.now() - t0;
  const inPage = await page.evaluate(() => Math.round(window.tiempoListo));
  await sleep(1500); // let late requests settle
  log(`${label}: ready in ${wall} ms (in-page ${inPage} ms), ${st.requests} requests, ${(st.bytes / 1048576).toFixed(2)} MiB`);
  return { ctx, page, st, wall };
}

async function run(page, blockId, code, { verificar = false, timeout = 180000 } = {}) {
  await page.fill(`#${blockId} textarea`, code);
  await page.evaluate(id => { document.getElementById(id).dataset.listo = '0'; }, blockId);
  const t0 = Date.now();
  await page.click(`#${blockId} .${verificar ? 'verificar' : 'ejecutar'}`);
  await page.waitForSelector(`#${blockId}[data-listo="1"]`, { timeout });
  const ms = Date.now() - t0;
  const out = await page.textContent(`#${blockId} pre.salida`);
  return { ms, out: out.replace(/\n$/, '') };
}

const browser = await chromium.launch();
const report = [];
const say = s => { log(s); report.push(s); };

// 1. Cold load, then warm load with the same context (HTTP cache).
const cold = await loadDemo(browser, 'cold');
say(`## cold load: ${cold.wall} ms, ${cold.st.requests} requests, ${cold.st.bytes} bytes`);
fs.writeFileSync(`${OUT}/demo-requests.json`, JSON.stringify(cold.st.urls, null, 1));
{
  const p2 = await cold.ctx.newPage();
  const t0 = Date.now();
  await p2.goto(`${BASE}/demo.html`);
  await p2.waitForSelector('body[data-listo="1"]', { timeout: 180000 });
  say(`## warm load (same browser cache): ${Date.now() - t0} ms`);
  await p2.close();
}
const page = cold.page;
await page.screenshot({ path: `${OUT}/demo-loaded.png`, fullPage: true });

// 2. Raw kernel behaviour: one execute_request with several forms.
const raw = await page.evaluate(async () => {
  const res = await ejecutarCodigo(bloques[0].kernel, '(define a 1)\n(+ a 1)\n(+ a 2)');
  return JSON.stringify(res);
});
say(`## raw kernel, 3 forms in one cell: ${raw}`);

// 3. Checklist through block 1 (one form per execute_request, as the demo does).
const snippets = JSON.parse(fs.readFileSync('/work/checklist/snippets.json', 'utf8'));
for (const s of snippets) {
  if (s.id === 'j2') continue;  // kills the kernel (stale continuation): run last, below
  try {
    const r = await run(page, 'b1', s.code);
    say(`## ${s.id} ${s.label} (${r.ms} ms)\n${r.out}`);
  } catch (e) {
    say(`## ${s.id} ${s.label}: TIMEOUT/ERROR ${e.message.split('\n')[0]}`);
  }
}

// 4. Independence + reset + Verificar.
await run(page, 'b1', '(define solo-en-b1 1)\nsolo-en-b1');
const g1 = await run(page, 'b2', 'solo-en-b1');
say(`## g independence: b2 sees b1's define? -> ${g1.out}`);
await page.evaluate(() => { document.getElementById('b1').dataset.listo = '0'; });
await page.click('#b1 .reiniciar');
await page.waitForSelector('#b1[data-listo="1"]', { timeout: 60000 });
const g2 = await run(page, 'b1', 'solo-en-b1');
say(`## g reset b1 then solo-en-b1 -> ${g2.out}`);
const v1 = await run(page, 'b1',
  '(define (fact n) (if (= n 0) 1 (* n (fact (- n 1)))))', { verificar: true });
say(`## Verificar b1 (correct fact) -> ${v1.out}`);
const v2 = await run(page, 'b1', '(define (fact n) (if (= n 0) 0 (* n (fact (- n 1)))))', { verificar: true });
say(`## Verificar b1 (buggy fact) -> ${v2.out}`);
await page.screenshot({ path: `${OUT}/demo-after.png`, fullPage: true });

// 4b. A GC-heavy block (collector switched off by demo.html) and the cross-form continuation (j2).
const firstLine = e => String(e.message).split('\n')[0];
const gc = await run(page, 'b1', "(length (let loop ((i 0) (acc '())) (if (< i 1000000) (loop (+ i 1) (cons i acc)) acc)))");
say(`## GC-heavy 10^6 conses in b1 -> ${gc.out} (${gc.ms} ms)`);
try {
  const j2 = await run(page, 'b1', snippets.find(s => s.id === 'j2').code, { timeout: 30000 });
  say(`## j2 call/cc re-entrant (k called twice) (${j2.ms} ms)\n${j2.out}`);
} catch (e) { say('## j2: TIMEOUT/ERROR ' + firstLine(e)); }
try {
  const after = await run(page, 'b1', '(+ 1 1)', { timeout: 20000 });
  say(`## b1 after j2: (+ 1 1) -> ${after.out}`);
} catch (e) { say('## b1 after j2: no answer (kernel dead) ' + firstLine(e)); }
const b2ok = await run(page, 'b2', '(+ 2 2)', { timeout: 20000 }).catch(e => ({ out: 'ERROR ' + firstLine(e) }));
say(`## b2 still alive after b1 died? (+ 2 2) -> ${b2ok.out}`);

// 5. Infinite loop: is the page still responsive? Can the kernel be interrupted?
await page.fill('#b2 textarea', '(let loop () (loop))');
await page.evaluate(() => { document.getElementById('b2').dataset.listo = '0'; });
page.click('#b2 .ejecutar').catch(() => {});
await sleep(3000);
const alive = await Promise.race([
  page.evaluate(() => 'responsive').catch(e => 'evaluate failed: ' + e.message),
  sleep(10000).then(() => 'main thread FROZEN (evaluate did not return in 10 s)'),
]);
say(`## f infinite loop in b2 -> page: ${alive}`);
if (alive === 'responsive') {
  const intr = await Promise.race([
    page.evaluate(async () => { await bloques[1].kernel.interrupt(); return 'interrupt sent'; }),
    sleep(10000).then(() => 'interrupt hung'),
  ]);
  say(`## f interrupt -> ${intr}`);
}
await Promise.race([cold.ctx.close().catch(() => {}), sleep(10000)]);

// 6. The plain iframe-REPL variant.
{
  const ctx = await browser.newContext({ viewport: { width: 1000, height: 900 } });
  const p = await ctx.newPage();
  const st = trackBytes(p);
  const t0 = Date.now();
  await p.goto(`${BASE}/demo-iframe.html`);
  const f1 = p.frameLocator('#r1');
  const f2 = p.frameLocator('#r2');
  let r1 = 'timeout', r2 = 'timeout';
  try {
    await f1.getByText('265252859812191058636308480000000').first().waitFor({ timeout: 180000 });
    r1 = 'ok';
    await f2.getByText('(42 b 1.5)').first().waitFor({ timeout: 60000 });
    r2 = 'ok';
  } catch (e) { say('  iframe wait error: ' + e.message.split('\n')[0]); }
  await sleep(1500);
  say(`## demo-iframe: r1=${r1} r2=${r2}, ${Date.now() - t0} ms, ${st.requests} requests, ${st.bytes} bytes`);
  await p.screenshot({ path: `${OUT}/demo-iframe.png`, fullPage: true });
  await ctx.close();
}

// 7. A full notebook (.ipynb) opened in the JupyterLite Notebook app ("abrir en JupyterLite").
{
  const ctx = await browser.newContext({ viewport: { width: 1200, height: 900 } });
  const p = await ctx.newPage();
  const t0 = Date.now();
  try {
    await p.goto(`${BASE}/notebooks/index.html?path=capitulo-01.ipynb`);
    await p.locator('.jp-Cell.jp-CodeCell').first().waitFor({ timeout: 120000 });
    await p.locator('.jp-Notebook .jp-Cell').first().click();
    // run all: Shift+Enter three times (markdown + two code cells)
    for (let k = 0; k < 3; k++) { await p.keyboard.press('Shift+Enter'); await sleep(800); }
    await p.getByText('265252859812191058636308480000000').first().waitFor({ timeout: 120000 });
    say(`## notebook capitulo-01.ipynb: opened and ran, ${Date.now() - t0} ms`);
  } catch (e) {
    say('## notebook: ' + e.message.split('\n')[0]);
  }
  await p.screenshot({ path: `${OUT}/notebook.png` });
  await ctx.close();
}

fs.writeFileSync(`${OUT}/chez-browser.txt`, report.join('\n') + '\n');
await browser.close();
