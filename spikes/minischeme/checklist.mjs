// checklist.mjs -- Playwright driver for the MiniScheme spike checklist.
// Run with ./run-checklist.sh (Docker). Serves this folder like GitHub Pages
// (no COOP/COEP, Cache-Control: max-age=600, .wasm Content-Type configurable),
// opens demo.html in headless Chromium and calls runChecklist() from
// checklist-browser.mjs inside the page. Writes results/results*.json.
import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { chromium } from 'playwright';

const ROOT = process.env.SPIKE_ROOT || '/spike';
const OUT = process.env.OUT_DIR || '/out';
const WASM_TYPE = process.env.WASM_TYPE || 'application/wasm';
const ONLY = process.env.ONLY ? process.env.ONLY.split(',') : null;
const TYPES = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript', '.mjs': 'text/javascript',
  '.wasm': WASM_TYPE, '.scm': 'text/plain; charset=utf-8', '.json': 'application/json' };

const srv = http.createServer((req, res) => {
  const p = path.join(ROOT, decodeURIComponent(new URL(req.url, 'http://x').pathname));
  fs.readFile(p, (err, data) => {
    if (err) { res.writeHead(404); return res.end('not found'); }
    res.writeHead(200, { 'Content-Type': TYPES[path.extname(p)] || 'application/octet-stream', 'Cache-Control': 'max-age=600' });
    res.end(data);
  });
});
await new Promise((r) => srv.listen(8080, '127.0.0.1', r));

const browser = await chromium.launch();
const page = await browser.newPage();
const consoleMsgs = [];
page.on('console', (m) => {
  const text = m.text();
  if (text.startsWith('--- ')) console.log(text); else consoleMsgs.push(`${m.type()}: ${text.slice(0, 300)}`);
});
page.on('pageerror', (e) => consoleMsgs.push(`pageerror: ${e.message}`));
await page.goto('http://127.0.0.1:8080/demo.html', { waitUntil: 'load' });
const report = await page.evaluate(async (only) => {
  const { runChecklist } = await import('./checklist-browser.mjs');
  return runChecklist({ only, log: (s) => console.log(s) });
}, ONLY);
report.browserVersion = browser.version();
report.wasmContentType = WASM_TYPE;
report.console = consoleMsgs.slice(0, 40);
const name = WASM_TYPE === 'application/wasm' ? 'results.json' : `results-${WASM_TYPE.replace('/', '_')}.json`;
fs.writeFileSync(path.join(OUT, name), JSON.stringify(report, null, 2));
const { cases, console: _c, ...summary } = report;
console.log(JSON.stringify(summary, null, 1));
await browser.close();
srv.close();
