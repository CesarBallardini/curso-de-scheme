// CI check for Scheme notebooks (variant B), modelled on the power-grid course's lite/run_in_pyodide.mjs.
// Runs every code cell headlessly in Pyodide under Node, the way the JupyterLite Pyodide kernel would:
// `%pip install` -> micropip from the local wheel folder, Python cells run as Python, every other cell
// is Scheme and goes through calysto_repl.run(). A Scheme error fails the run unless the cell is tagged
// "raises-exception".
//
// Usage: node run_scheme_notebooks_in_pyodide.mjs <contents-dir> <wheel-dir> [notebook.ipynb ...]
import { readFileSync, readdirSync } from 'node:fs';
import path from 'node:path';
import { loadPyodide } from 'pyodide';

const [contents, wheels, ...requested] = process.argv.slice(2);
const root = path.resolve(contents);
const notebooks = requested.length ? requested : readdirSync(root).filter(f => f.endsWith('.ipynb'));
const isPython = text => /^\s*(%|!|import |from )/.test(text);

async function runNotebook(rel) {
  const nb = JSON.parse(readFileSync(path.join(root, rel), 'utf8'));
  let output = '';
  const py = await loadPyodide({ stdout: s => (output += s + '\n'), stderr: s => (output += s + '\n') });
  await py.loadPackage(['micropip'], { messageCallback: () => {} });
  py.FS.mkdirTree('/drive');
  py.FS.mount(py.FS.filesystems.NODEFS, { root }, '/drive');
  py.FS.mkdirTree('/wheels');
  py.FS.mount(py.FS.filesystems.NODEFS, { root: path.resolve(wheels) }, '/wheels');
  await py.runPythonAsync("import os, sys\nos.chdir('/drive')\nsys.path.insert(0, '')");
  let index = 0;
  for (const cell of nb.cells) {
    if (cell.cell_type !== 'code') continue;
    index += 1;
    const text = Array.isArray(cell.source) ? cell.source.join('') : cell.source;
    const mayFail = (cell.metadata?.tags || []).includes('raises-exception');
    let code;
    if (isPython(text)) {
      code = text.split('\n').map(line => {
        const m = /^\s*%pip\s+install\s+(.*)$/.exec(line);
        if (!m) return line;
        const pkgs = m[1].split(/\s+/).filter(w => w && !w.startsWith('-'));
        return `import micropip, glob\nawait micropip.install(['emfs:' + glob.glob('/wheels/' + p.replace('-', '_') + '-*.whl')[0] for p in ${JSON.stringify(pkgs)}], deps=False)`;
      }).join('\n').replace(/^\s*scheme_magic\.todas_scheme\(\)\s*$/m, '');  // needs IPython; the runner does it
    } else {
      py.globals.set('__celda', text);
      code = "import calysto_repl as __c\n__r = __c.run(__celda)\nprint(__c.format_results(__r))\n__errores = [t for k, t in __r if k == 'error']";
    }
    try {
      await py.runPythonAsync(code);
    } catch (error) {
      throw new Error(`cell ${index} failed (Python):\n${text}\n${output}\n${error.message ?? error}`);
    }
    if (!isPython(text)) {
      const errs = py.globals.get('__errores').toJs();
      if (errs.length && !mayFail) throw new Error(`cell ${index} raised a Scheme error:\n${text}\n${errs.join('\n')}`);
      if (!errs.length && mayFail) throw new Error(`cell ${index} is tagged raises-exception but ran clean`);
    }
  }
  return output;
}

let failed = 0;
for (const rel of notebooks) {
  const t0 = Date.now();
  try {
    const out = await runNotebook(rel);
    console.log(`ok   ${rel} (${Date.now() - t0} ms)\n${out.replace(/^/gm, '     ')}`);
  } catch (e) {
    failed += 1;
    console.log(`FAIL ${rel}\n${e.message}`);
  }
}
process.exit(failed ? 1 : 0);
