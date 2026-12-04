// Variant B in headless Chromium: Calysto Scheme in the JupyterLite 0.8.6 Pyodide kernel.
// Served WITHOUT COOP/COEP (python -m http.server), like GitHub Pages.
// Usage: node run-calysto-lite.mjs http://host.docker.internal:8765
import { chromium } from 'playwright';
import fs from 'node:fs';

const BASE = process.argv[2] || 'http://host.docker.internal:8765';
const OUT = process.env.OUT || '/work/results';
const sleep = ms => new Promise(r => setTimeout(r, ms));
const report = [];
const say = s => { console.log(s); report.push(s); };

const browser = await chromium.launch();
const ctx = await browser.newContext({ viewport: { width: 1200, height: 1000 } });
const page = await ctx.newPage();
const byHost = {};
ctx.on('requestfinished', async req => {
  try {
    const s = await req.sizes();
    const h = new URL(req.url()).host;
    byHost[h] = byHost[h] || { requests: 0, bytes: 0 };
    byHost[h].requests++;
    byHost[h].bytes += s.responseBodySize + s.responseHeadersSize;
  } catch { /* ignore */ }
});
page.on('pageerror', e => console.log('  [pageerror]', e.message));

const t0 = Date.now();
await page.goto(`${BASE}/calysto/notebooks/index.html?path=capitulo-01-calysto.ipynb`);
await page.locator('.jp-Cell.jp-CodeCell').first().waitFor({ timeout: 120000 });
const coi = await page.evaluate(() => ({ crossOriginIsolated: self.crossOriginIsolated, sab: typeof SharedArrayBuffer }));
say(`## page open ${Date.now() - t0} ms; ${JSON.stringify(coi)}`);

const nb = () => window.jupyterapp.shell.currentWidget;
await page.waitForFunction(() => {
  const w = window.jupyterapp && window.jupyterapp.shell.currentWidget;
  return w && w.sessionContext && w.sessionContext.session && w.sessionContext.session.kernel;
}, null, { timeout: 120000 });
const t1 = Date.now();
await page.evaluate(() => window.jupyterapp.commands.execute('notebook:run-all-cells'));
try {
  await page.getByText('265252859812191058636308480000000').first().waitFor({ timeout: 240000 });
  say(`## fact 30 shown ${Date.now() - t0} ms after navigation (${Date.now() - t1} ms after run-all)`);
  await page.getByText('(3 7)').first().waitFor({ timeout: 60000 });
  say('## amb (3 7) shown');
  await page.getByText('car called on non-pair').first().waitFor({ timeout: 60000 });
  say('## error cell shown');
} catch (e) { say('## run-all: ' + e.message.split('\n')[0]); }
await sleep(1500);
say(`## bytes by host after first run: ${JSON.stringify(byHost)}`);
await page.screenshot({ path: `${OUT}/calysto-notebook.png`, fullPage: true });

// Infinite loop + interrupt (no COOP/COEP => no SharedArrayBuffer).
const loopStart = Date.now();
await page.evaluate(() => {
  const k = window.jupyterapp.shell.currentWidget.sessionContext.session.kernel;
  window.__loop = k.requestExecute({ code: "__import__('scheme_magic')._ejecutar('(let loop () (loop))')" });
  window.__loopDone = false;
  window.__loop.done.then(() => { window.__loopDone = 'ok'; }, e => { window.__loopDone = 'rejected ' + e; });
});
await sleep(3000);
const responsive = await Promise.race([page.evaluate(() => 'responsive'), sleep(5000).then(() => 'FROZEN')]);
say(`## f loop running 3 s; page main thread: ${responsive}`);
await page.evaluate(() => window.jupyterapp.shell.currentWidget.sessionContext.session.kernel.interrupt().catch(e => String(e)));
await sleep(8000);
const afterInterrupt = await page.evaluate(() => window.__loopDone);
const status1 = await page.evaluate(() => window.jupyterapp.shell.currentWidget.sessionContext.session.kernel.status);
say(`## f after interrupt + 8 s: loop done=${afterInterrupt}, kernel status=${status1}`);
if (!afterInterrupt) {
  const tr = Date.now();
  await page.evaluate(() => window.jupyterapp.shell.currentWidget.sessionContext.session.kernel.restart());
  const res = await page.evaluate(async () => {
    const k = window.jupyterapp.shell.currentWidget.sessionContext.session.kernel;
    let out = '';
    const f = k.requestExecute({ code: 'print(6*7)' });
    f.onIOPub = m => { if (m.header.msg_type === 'stream') out += m.content.text; };
    await f.done;
    return out.trim();
  });
  say(`## f kernel restart -> back in ${Date.now() - tr} ms, print(6*7) -> ${res}; state lost (must re-run setup cell)`);
}
say(`## total loop test ${Date.now() - loopStart} ms`);

// Warm reload (HTTP cache, same context)
{
  const p2 = await ctx.newPage();
  const t2 = Date.now();
  await p2.goto(`${BASE}/calysto/notebooks/index.html?path=capitulo-01-calysto.ipynb`);
  await p2.waitForFunction(() => {
    const w = window.jupyterapp && window.jupyterapp.shell.currentWidget;
    return w && w.sessionContext && w.sessionContext.session && w.sessionContext.session.kernel;
  }, null, { timeout: 120000 });
  await p2.evaluate(() => window.jupyterapp.commands.execute('notebook:run-all-cells'));
  await p2.getByText('265252859812191058636308480000000').first().waitFor({ timeout: 240000 }).catch(() => {});
  say(`## warm reload to fact 30: ${Date.now() - t2} ms`);
}
fs.writeFileSync(`${OUT}/calysto-browser.txt`, report.join('\n') + '\n');
await browser.close();
