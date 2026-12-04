// Run the checklist through the Chez Scheme Wasm evaluator shipped in jupyterlite-scheme-kernel-canary,
// outside the browser: the kernel's own webpack chunks are loaded with a tiny webpack runtime, and the
// emscripten loader gets file-backed fetch/XMLHttpRequest shims. Same evaluator, same library, same
// `evaluate()` call the JupyterLite kernel makes; forms are split with ../formas.js as in demo.html.
//
// Usage (node:24): node chez-node.mjs /work            (SKIP=f to skip the infinite loop)
import fs from 'node:fs';
import vm from 'node:vm';
import path from 'node:path';
import { createRequire } from 'node:module';
import { Worker, isMainThread, parentPort, workerData } from 'node:worker_threads';
import { fileURLToPath } from 'node:url';

const W = (isMainThread ? process.argv[2] : workerData.W) || '/work';
const STATIC = path.join(W, 'dist/extensions/jupyterlite-scheme-kernel/static');

async function loadChez() {
  globalThis.self = globalThis;
  globalThis.webpackChunkjupyterlite_scheme_kernel = [];
  for (const f of fs.readdirSync(STATIC).filter(f => /^(509|873)\..*\.js$/.test(f))) {
    vm.runInThisContext(fs.readFileSync(path.join(STATIC, f), 'utf8'), { filename: f });
  }
  const mods = {};
  for (const [, m] of globalThis.webpackChunkjupyterlite_scheme_kernel) Object.assign(mods, m);
  const cache = {};
  const req = id => {
    if (cache[id]) return cache[id].exports;
    const module = (cache[id] = { exports: {} });
    mods[id](module, module.exports, req);
    return module.exports;
  };
  req.p = '';
  req.b = 'file://' + STATIC + '/';
  req.d = (e, defs) => { for (const k in defs) Object.defineProperty(e, k, { enumerable: true, get: defs[k] }); };
  req.r = e => Object.defineProperty(e, '__esModule', { value: true });
  req.o = (o, p) => Object.prototype.hasOwnProperty.call(o, p);
  // emscripten (web build) fetches the .wasm and XHRs the .data package
  const read = url => fs.readFileSync(fileURLToPath(url));
  globalThis.fetch = async url => new Response(read(String(url)), { headers: { 'content-type': 'application/wasm' } });
  globalThis.XMLHttpRequest = class {
    open(_m, url) { this.url = url; }
    send() {
      const buf = read(this.url);
      this.status = 200;
      this.response = buf.buffer.slice(buf.byteOffset, buf.byteOffset + buf.byteLength);
      setTimeout(() => this.onload && this.onload({}), 0);
    }
    addEventListener(ev, fn) { if (ev === 'load') this.onload = fn; }
    overrideMimeType() {}
  };
  const out = [];
  const ev = await req(873).createEvaluator({ onMessage: m => out.push(m) });
  ev.install(req(5).library);
  // The pb/Wasm build aborts ("illegal pb instruction") whenever the collector runs: NOGC=1 disables it.
  if (process.env.NOGC) ev.evaluate('(collect-request-handler void)');
  return { ev, out };
}

function runBlock({ ev, out }, code) {
  const { formasTopLevel } = createRequire(import.meta.url)(path.join(W, 'formas.js'));
  const lines = [];
  for (const forma of formasTopLevel(code)) {
    out.length = 0;
    const r = ev.evaluate(forma);
    for (const m of out) lines.push(m.message);
    if (r.success) { if (r.value !== '' && r.value !== undefined && r.value !== '#<void>') lines.push('⇒ ' + r.value); }
    else { lines.push('✗ ' + r.value); break; }
  }
  return lines.join('\n');
}

if (isMainThread) {
  const t0 = performance.now();
  const chez = await loadChez();
  console.log(`## load Chez wasm + boot files + kernel library: ${Math.round(performance.now() - t0)} ms`);
  const raw = chez.ev.evaluate('(define a 1)\n(+ a 1)\n(+ a 2)');
  console.log(`## raw evaluate() of 3 forms in one call: ${JSON.stringify(raw)}`);
  if (process.env.PROBE) {  // PROBE="expr1|||expr2": evaluate one by one, printing before each
    const { formasTopLevel } = createRequire(import.meta.url)(path.join(W, 'formas.js'));
    const first = process.env.PROBE_FILE ? formasTopLevel(fs.readFileSync(process.env.PROBE_FILE, 'utf8')) : [];
    for (const e of [...first, ...process.env.PROBE.split('|||')]) {
      console.log(`?? ${e}`);
      console.log(`   ${JSON.stringify(chez.ev.evaluate(e))} ${chez.out.map(m => m.message).join(' ')}`);
      chez.out.length = 0;
    }
    process.exit(0);
  }
  const pre = runBlock(chez, fs.readFileSync(path.join(W, 'checklist/simply.scm'), 'utf8'));
  console.log(`## preload simply.scm -> ${pre.includes('✗') ? pre : 'ok'}`);
  const file = process.env.SNIPPETS || 'snippets.json';
  const snippets = JSON.parse(fs.readFileSync(path.join(W, 'checklist', file), 'utf8'));
  const skip = new Set((process.env.SKIP || '').split(',').filter(Boolean));
  for (const s of snippets) {
    if (skip.has(s.id)) continue;
    const t = performance.now();
    const res = runBlock(chez, s.code);
    console.log(`## ${s.id} ${s.label} (${Math.round(performance.now() - t)} ms)\n${res}`);
  }
  if (!skip.has('f')) {
    // f: evaluate() is synchronous; run it in a worker and see whether it ever returns.
    const w = new Worker(fileURLToPath(import.meta.url), { workerData: { W, code: '(let loop () (loop))' } });
    const verdict = await Promise.race([
      new Promise(r => w.on('message', m => r('returned: ' + m))),
      new Promise(r => setTimeout(() => r('still running after 10 s (synchronous evaluate never yields)'), 10000)),
    ]);
    console.log(`## f (let loop () (loop)) -> ${verdict}`);
    await w.terminate();
  }
} else {
  const chez = await loadChez();
  parentPort.postMessage(runBlock(chez, workerData.code));
}
