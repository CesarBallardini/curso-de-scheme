// browser-test.cjs -- drives demo.html in headless Chromium (Playwright).
// Run through browser-test.sh, which starts serve.mjs and installs
// playwright inside the mcr.microsoft.com/playwright container.
let chromium;
try { ({ chromium } = require('playwright')); } catch { ({ chromium } = require('playwright-core')); }
// CHROMIUM_PATH selects a system Chromium (browser.Dockerfile) instead of
// Playwright's bundled build.
const launchOptions = process.env.CHROMIUM_PATH ? { executablePath: process.env.CHROMIUM_PATH } : {};

const base = process.argv[2] || 'http://127.0.0.1:8080';
const label = process.argv[3] || '';

async function runEditor(page, n, code) {
  const box = page.locator(`.editor[data-editor="${n}"]`);
  if (code !== undefined) await box.locator('textarea').fill(code);
  const before = Number((await box.getAttribute('data-done')) || 0);
  const t0 = Date.now();
  await box.locator('[data-run]').click();
  await page.waitForFunction(([n, before]) =>
    Number(document.querySelector(`.editor[data-editor="${n}"]`).dataset.done || 0) > before,
    [n, before], { timeout: 60000 });
  return { ms: Date.now() - t0, text: (await box.locator('pre').innerText()).trim() };
}

(async () => {
  const browser = await chromium.launch(launchOptions);
  const context = await browser.newContext();
  const page = await context.newPage();
  const consoleErrors = [];
  page.on('console', (m) => { if (m.type() === 'error') consoleErrors.push(m.text()); });
  page.on('pageerror', (e) => consoleErrors.push(String(e)));
  const transferred = {};
  page.on('response', async (r) => {
    const url = new URL(r.url()).pathname;
    transferred[url] = { status: r.status(), type: r.headers()['content-type'] };
  });

  console.log(`--- ${label} ${base}`);
  const tNav = Date.now();
  await page.goto(base + '/demo.html');
  console.log('page load (no Scheme yet):', Date.now() - tNav, 'ms; wasm requested before Run?',
              Object.keys(transferred).some((u) => u.endsWith('.wasm')));

  // First run in editor 1: includes lazy worker spawn + wasm download/compile + prelude.
  const r1 = await runEditor(page, 1);
  console.log('editor 1, first Run (cold):', r1.ms, 'ms ->', JSON.stringify(r1.text));
  console.log('status:', await page.locator('#status').innerText());
  const r1b = await runEditor(page, 1);
  console.log('editor 1, second Run (warm):', r1b.ms, 'ms');

  // Editor 2 is independent: fact is not defined there.
  const r2 = await runEditor(page, 2, 'fact\n(+ 1 2)');
  console.log('editor 2:', r2.ms, 'ms ->', JSON.stringify(r2.text));

  // Infinite loop + Stop button.
  const box2 = page.locator('.editor[data-editor="2"]');
  await box2.locator('textarea').fill('(let loop () (loop))');
  const before = Number((await box2.getAttribute('data-done')) || 0);
  await box2.locator('[data-run]').click();
  await page.waitForTimeout(1000);
  const responsive = await page.evaluate(() => { const t = performance.now(); return performance.now() - t < 50; });
  const tStop = Date.now();
  await box2.locator('[data-stop]').click();
  await page.waitForFunction((b) => Number(document.querySelector('.editor[data-editor="2"]').dataset.done || 0) > b, before);
  console.log('infinite loop: page responsive while looping:', responsive, '; Stop ->',
              JSON.stringify((await box2.locator('pre').innerText()).trim()), 'after', Date.now() - tStop, 'ms');

  // Next run respawns the worker.
  const r3 = await runEditor(page, 1);
  console.log('editor 1 after Stop (respawn, HTTP-cached wasm):', r3.ms, 'ms ->', JSON.stringify(r3.text.split('\n')[0]));
  console.log('status:', await page.locator('#status').innerText());

  // Timeout path (5 s) without pressing Stop.
  const r4 = await runEditor(page, 2, '(let loop () (loop))');
  console.log('infinite loop, automatic timeout:', r4.ms, 'ms ->', JSON.stringify(r4.text));

  // Fresh page in the same context: HTTP cache warm.
  const page2 = await context.newPage();
  await page2.goto(base + '/demo.html');
  const r5 = await runEditor(page2, 1);
  console.log('new page, first Run with warm HTTP cache:', r5.ms, 'ms');

  console.log('responses:', JSON.stringify(Object.fromEntries(Object.entries(transferred)
    .filter(([u]) => !u.endsWith('.html')))));
  console.log('console errors:', JSON.stringify(consoleErrors));
  console.log('crossOriginIsolated:', await page.evaluate(() => self.crossOriginIsolated),
              '; UA:', await page.evaluate(() => navigator.userAgent));
  await browser.close();
})().catch((e) => { console.error('FAILED:', e.message); process.exit(1); });
