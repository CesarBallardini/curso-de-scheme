// Calysto Scheme inside Pyodide (the engine JupyterLite's Python kernel uses), in Node.
// Usage (node:24 container): node pyodide-calysto.mjs /work
import { loadPyodide } from 'pyodide';
import fs from 'node:fs';

const W = process.argv[2] || '/work';
const t0 = Date.now();
const py = await loadPyodide();
const tBoot = Date.now() - t0;
py.unpackArchive(new Uint8Array(fs.readFileSync(`${W}/research/wheels/calysto_scheme-2.1.9-py3-none-any.whl`)), 'wheel');
py.FS.writeFile('/home/pyodide/calysto_repl.py', fs.readFileSync(`${W}/calysto_repl.py`));
py.FS.writeFile('/home/pyodide/simply.scm', fs.readFileSync(`${W}/checklist/simply.scm`));
const t1 = Date.now();
py.runPython('import sys; sys.path.insert(0, "/home/pyodide"); import calysto_repl');
const tImport = Date.now() - t1;
if (process.env.RECLIMIT) py.runPython(`import sys; sys.setrecursionlimit(${process.env.RECLIMIT})`);
console.log(`## pyodide ${py.version}: boot ${tBoot} ms, import calysto ${tImport} ms`);
console.log(py.runPython('import sys; f"recursionlimit={sys.getrecursionlimit()}"'));
console.log(py.runPython(
  'calysto_repl.format_results(calysto_repl.run(open("/home/pyodide/simply.scm").read(), "simply.scm")) or "(preload ok)"'));
const snippets = JSON.parse(fs.readFileSync(`${W}/checklist/snippets.json`, 'utf8'));
const skip = new Set((process.env.SKIP || '').split(',').filter(Boolean));
for (const s of snippets) {
  if (skip.has(s.id)) { console.log(`## ${s.id} ${s.label}: skipped`); continue; }
  py.globals.set('codigo', s.code);
  const t = Date.now();
  let out;
  try {
    out = py.runPython('calysto_repl.format_results(calysto_repl.run(codigo))');
  } catch (e) {
    out = 'JS/Pyodide exception: ' + String(e.message || e).split('\n').slice(-2).join(' | ');
  }
  console.log(`## ${s.id} ${s.label} (${Date.now() - t} ms)\n${out}`);
}
