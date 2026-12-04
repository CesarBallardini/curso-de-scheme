# Spike: Jupyter / JupyterLite as the Scheme runtime for the course

Question: can the course's editable Scheme blocks ("Ejecutar" / "Verificar", one `⇒ value` per
top-level form) run on Jupyter technology, on a static GitHub Pages site with no server?

Legend: **[M]** measured in this spike, **[I]** inferred (docs, source reading, not exercised).

**Verdict (short):** not as the course's main runtime. The only real-Scheme JupyterLite kernel
(Chez, variant A) is an abandoned-looking community package that crashes on its first garbage
collection, dies when a stored continuation is re-entered from a later form, freezes the whole
page on an infinite loop, and pins JupyterLite to 0.4. The maintained route (variant B: Calysto
Scheme inside the Pyodide kernel, the power-grid course's recipe) works, recovers from infinite
loops via kernel restart, and is CI-testable, but Calysto lacks basic R7RS (`syntax-rules`, `do`,
`dynamic-wind`, `exact->inexact`, `make-string`, `string->number` failure), overflows the stack
at 10^5 non-tail calls, and is 4x (simple loops) to ~300x (closure-heavy trampolines) slower.
Jupyter is a reasonable *extra* ("open this chapter as a notebook"), not the inline-block engine.

## 1. What the gallon.me article does

"Working through SICP in Jupyter notebooks" runs **Racket 8.2 with the IRacket kernel** in a
*local* Jupyter (VS Code notebooks, WSL). The author patches the installed `iracket.rkt` so the
kernel evaluates in an `r5rs` namespace (`#lang r5rs` cannot be written in a cell). It needs a
real Racket process behind a Jupyter server: nothing of it runs in a static page. [M: read]

## 2. Static (serverless) variants found

| Variant | Engine | Status | Notes |
|---|---|---|---|
| **A. JupyterLite 0.4.5 + `jupyterlite-scheme-kernel-canary` 0.4.1** | **Chez Scheme 10.2** (pb backend) compiled to Wasm with emscripten | **Built** (`dist/`); evaluator checked in Node; browser run: see §5 | Real R6RS Scheme. Community package: 1 author, 2 stars, last release 2024-12-08, no docs. Pins `jupyterlite-core<0.5` and shares `@jupyterlite/server`, which no longer exists in JupyterLite 0.6+, so it is stuck on 0.4.x. The kernel evaluates synchronously **on the page's main thread**. |
| **B. JupyterLite 0.8.6 + Pyodide kernel 0.8.6 + Calysto Scheme 2.1.9** | Calysto (Scheme compiled to Python, pure Python) in Pyodide 314.0.6 | **Built** (`dist/calysto/`); checklist in Pyodide/Node and CPython; CI runner works | The power-grid course's stack and recipe. Scheme cells through `%%scheme` or `scheme_magic.todas_scheme()` (an IPython input transformer: every cell is Scheme). Kernel runs in a Web Worker. |
| C. xeus-based Scheme kernel | — | **None exists** | No xeus-scheme/guile/racket in jupyter-xeus or emscripten-forge. Writing one = C++ xeus kernel + a C Scheme (s7, chibi) built with emscripten-forge: weeks. [I] |
| D. Own JupyterLite kernel wrapping Hoot / WebRacket MiniScheme | sibling spikes' Wasm runtimes | Feasibility only (§9) | [I] |
| E. Thebe / thebe-lite | bundles its own JupyterLite + Pyodide | Not built | thebe-lite only ships the Pyodide kernel: it would be variant B's engine behind Thebe's cell UI. A custom (Chez) kernel cannot be plugged in without rebuilding thebe-lite. [I] |
| F. jupyterlite-sphinx-style embedding | iframes of `repl/` or `notebooks/` | = `demo-iframe.html` | VitePress has no such plugin; a Vue component emitting the iframe is the equivalent. [I] |
| Server-based (Binder / JupyterHub) | any kernel | Out of scope | Needs a running server per student, contradicts GitHub Pages hosting. |

## 3. Files

| Path | What |
|---|---|
| `pyproject.toml`, `uv.lock` | venv for variant A (jupyterlite-core 0.4.5, Chez kernel, Calysto for CPython runs) |
| `build.sh`, `lite/jupyter-lite.json` | `uv sync` + `jupyter lite build` of variant A into `dist/` (32 s for both variants [M]), copies the demos, then runs `pyodide-variant/build.sh` (variant B into `dist/calysto/`). Serve with `.venv/Scripts/python.exe -m http.server 8765 --directory dist` |
| `pyodide-variant/` | own venv (jupyterlite-core 0.8.6, pyodide-kernel 0.8.6, jupyter-server); `lite/pypi/` holds the Calysto wheel so `%pip install calysto_scheme` resolves locally (piplite); `content/` has `scheme_magic.py`, `calysto_repl.py`, a sample notebook |
| `demo.html` + `formas.js` | **two inline blocks** (textarea + Ejecutar / Verificar / Reiniciar) driving Chez kernels hosted by a hidden JupyterLite REPL iframe through the Jupyter kernel protocol (`serviceManager.kernels.startNew`, `requestExecute`) |
| `demo-iframe.html` | two visible JupyterLite REPL iframes (`repl/index.html?kernel=scheme&code=...`) |
| `content/capitulo-01.ipynb` | a Chez notebook, served by the `notebooks/` and `lab/` apps |
| `calysto_repl.py` | runs a Calysto block form by form (`⇒` per form), used in CPython, Pyodide and the notebooks |
| `checklist/snippets.json`, `checklist/simply.scm` | the checklist and the ~100-line Simply-Scheme-style library + `verificar` helper |
| `tests/chez-node.mjs` | loads the Chez kernel's own webpack chunks + Wasm in Node and runs the checklist through the same `evaluate()` the kernel calls |
| `tests/run-demo.mjs`, `tests/run-calysto-lite.mjs` | Playwright: load time, bytes, checklist through the UI, independence, reset, Verificar, infinite loop / interrupt, notebooks |
| `tests/run_scheme_notebooks_in_pyodide.mjs` | `make test-lite`-style CI runner for variant B notebooks (Pyodide under Node) |
| `test.sh` | serves `dist/` with `python -m http.server` (no COOP/COEP) and runs all of the above in containers |
| `results/` | raw outputs quoted below |

## 4. Checklist

Variant A = Chez evaluator from the kernel package, run in Node (`results/chez-node.txt`), same
Wasm and same `evaluate()` call as the browser kernel, forms split like `demo.html`. Variant B =
Calysto in Pyodide under Node (`results/calysto-pyodide.txt`) and in CPython
(`results/calysto-cpython.txt`). All [M] unless marked.

| # | Test | A: Chez 10.2 (Wasm) | B: Calysto 2.1.9 (Pyodide / CPython) |
|---|---|---|---|
| a | `(fact 30)` | `265252859812191058636308480000000` ✅ | same ✅ |
| b | `(/ 1 3)`, `(sqrt 2)`, `(exact->inexact 1/3)` | `1/3`, `1.4142135623730951`, `0.3333333333333333` ✅ (also `(sqrt -4)` ⇒ `0+2i`) | `1/3`, `1.4142135623730951`, **`exact->inexact` unbound** ❌ (`inexact` too; only Calysto's `float`) |
| c | named let to 10^6 | `1000000`, 40 ms ✅ | `1000000`, 107-156 ms (Pyodide) ✅ |
| d | `(suma 100000)` / `(suma 1000000)` (non-tail) | `5000050000` 17 ms / `500000500000` 117 ms ✅ | Pyodide: **`RecursionError`** already at 10^5 (with Calysto's default limit Pyodide dies outright: *"fatal error, Maximum call stack size exceeded"*, kernel unusable; `scheme_magic` lowers the limit to 1500 to get a clean error) ❌. CPython (big thread stack): 10^5 ok, 10^6 RecursionError |
| e | unbound var | `✗ variable variable-inexistente is not bound` ✅ | `RunTimeError: unbound variable 'variable-inexistente'` + `File "bloque", line 1, col 6` ✅ |
| e | `(car '())` | `✗ car: () is not a pair` ✅ | `RunTimeError: car called on non-pair ()` ✅ |
| e | `(vector-ref (vector 1 2) 5)` | `✗ vector-ref: 5 is not a valid index for #(1 2)` ✅ | `Unhandled IndexError: list index out of range` (Python leaks) ⚠️ |
| e | wrong arity | `✗ incorrect number of arguments 2 to #<procedure f>` ✅ | `RunTimeError: incorrect number of arguments in application` ✅ |
| e | unbalanced paren | `✗ Syntax error: read: unexpected end-of-file reading list at char 0 of #<input port string>` (no line number) ⚠️ | `ReadError: unexpected end of input` at line/col ✅ |
| e | recovers after errors | yes ✅ | yes ✅ |
| f | `(let loop () (loop))` | `evaluate()` is synchronous on the page's main thread: never returns (Node: still running after 10 s). **No interrupt possible**: Jupyter's interrupt message cannot even be processed; in a browser the tab freezes (Chrome "page unresponsive"), only a reload recovers. COOP/COEP or coi-serviceworker would not help. ❌ [M Node + source; browser: §5] | Runs in the kernel's Web Worker, page stays responsive. Interrupt without cross-origin isolation: §5. Restart (terminates the worker) recovers, state lost. |
| g | blocks independent / reset | One kernel per block = separate Wasm instances ✅; "Reiniciar" = `kernel.shutdown()` + new kernel ✅ [browser: §5] | One kernel per notebook; `%%scheme reset` or `calysto_repl.reset()` resets the environment ✅ [I] |
| h | `define-syntax`/`syntax-rules`, named let, `letrec`, `case`, `do`, quasiquote | all ✅ (`(2 1)`, `7`, `#(0 1 2 3 4)`, `(x 5 a b (+ 1 2))`) | **`syntax-rules` fails** (`ParseError: no matching clause found for (swap! p q)`), **`do` broken** (`unbound variable 'i'`) ❌; named let, letrec, case, quasiquote ✅ |
| i | `set!`, `set-car!`, `set-cdr!`, `vector-set!`, `string-set!` | all ✅ (`"aba"`) | all but **`make-string` unbound** ❌ |
| j | call/cc escape | `42`, `4` ✅ | ✅ |
| j | store k, call twice | inside one form ✅ (`3`); **k captured in one top-level form and invoked from a later one kills the runtime**: `Exception: attempt to return to stale foreign context` then emscripten `exit(0)` → kernel dead ❌ | ✅ (`3`; top-level re-entry returns, no crash) |
| j | `amb` (x+y=10, x·y=21) | `(3 7)` ✅ | `(3 7)` ✅ |
| k | `dynamic-wind`, `values`, `delay`/`force` | `(antes durante despues)`, `(1 2 3)`, `99`, `99` ✅ | **`dynamic-wind` unbound** ❌ (values, delay/force not reached in that block) |
| k | `display` without newline | appears only at the next newline, i.e. in a **later** block (emscripten line-buffered stdout) ⚠️ | immediate ✅ |
| l | written forms | `(1 "a" #\b c 1.5 #t ())`, `(quote a)`, `(1 . 2)`, `#(1 2 3)`, `#<procedure car>`, `#<procedure>` ✅ (`''a` prints `(quote a)`) | same shapes (our printer), `(quote a)` ✅ |
| m | trampoline / CPS 10^6 | `1000000` / `500000500000`, 432 ms total ✅ | CPython: trampoline 10^6 **119 s**, CPS 10^5 14 s, CPS 10^6 > 20 min ❌ |
| n | preload library + `verificar` | ✅ `(ok suma)`, `(falla fact esperado 121 obtenido 120)`, `(1 de 2 chequeos correctos)` | **fails**: `(word 'pala 'bra)` → `Unhandled ValueError: invalid literal for int()` (`string->number` raises instead of `#f`) ❌ |
| — | **garbage collection** | **any GC aborts the runtime**: `(collect)` or allocating ~10^6 pairs → `illegal pb instruction` / `Aborted()`, kernel dead ❌. Workaround used in `demo.html`: `(collect-request-handler void)` (collector off; 5·10^6 conses then used 115 MB; memory only grows until reset) | n/a (Python GC) ✅ |
| — | multi-form cell (raw kernel) | one `evaluate()` per cell returns only the **last** value (`(define a 1) (+ a 1) (+ a 2)` ⇒ `3`); REPL-style output needs the splitter in `formas.js` | Calysto kernel shows only the last value too; `calysto_repl.run` gives one per form |

## 5. Browser runs, sizes and load time

**Headless-browser runs: not completed (unknown).** `tests/run-demo.mjs` and
`tests/run-calysto-lite.mjs` are written and syntax-checked, and `test.sh` runs them, but no
Chromium could be obtained in a container: the `mcr.microsoft.com/playwright:v1.65.1-noble` pull
hung for over an hour, and the fallback (`playwright install --with-deps` in `node:24`) crawled
at 2-90 KB/s from the Debian mirror. Run `./test.sh` once the image is available; it fills
`results/chez-browser.txt` (cold/warm load, bytes, checklist through the UI, independence, reset,
Verificar, GC-heavy block, j2, infinite loop) and `results/calysto-browser.txt` (notebook run-all,
bytes per host, interrupt then restart, warm reload). The checklist in §4 comes from the same
engines outside the browser.

Sizes [M] (gzip level 6, files on disk; GitHub Pages compresses text responses, Wasm/data
compression on Pages is [I]):

| What | raw | gzip |
|---|---|---|
| Variant A site (`dist/` minus `dist/calysto/`; apps lab, notebooks, tree, repl) | 20.1 MB | 7.8 MB |
| – of which JupyterLite JS (`build/`, shared by all apps) | 15.9 MB | 5.1 MB |
| – of which `jlab_core.js` (always loaded) | 2.50 MB | 0.55 MB |
| – of which Chez kernel (`extensions/jupyterlite-scheme-kernel`) | 3.73 MB | 2.52 MB |
| –– `scheme.wasm` | 0.89 MB | 0.24 MB |
| –– `scheme.data` (petite/scheme boot files) | 2.75 MB | 2.24 MB |
| Course files (`demo.html` + `formas.js` + `simply.scm`) | 11 KB | 4 KB |
| Variant B site (`dist/calysto/`, apps notebooks, tree, repl) | 19.4 MB | 6.3 MB |
| – Calysto wheel (`pypi/`) | 0.36 MB | 0.35 MB |
| Pyodide 314 core from jsDelivr (not GitHub Pages): `pyodide.asm.wasm` + `python_stdlib.zip` | 12.1 MB | [I] ~4-5 MB |

Load times [M, Node, same Wasm/Python as the browser]: Chez Wasm + boot files + kernel library
**0.41-0.84 s**; Pyodide boot **3.8-4.0 s** + Calysto import **0.41-0.45 s**. In the browser add
JupyterLite's app boot and, for B, Pyodide's IPython/kernel packages. [I]: first visit to a page
with inline blocks (variant A) ≈ 1.5-3 s on a fast connection.

**First-time visitor bytes from GitHub Pages** [I, upper/lower bounds from the measured files]:
variant A ≈ 3.5-8 MB gzip per first visit (lower bound: `jlab_core` + kernel = 3.1 MB; upper
bound: the whole site, 7.8 MB). With `max-age=600` + ETag, returning visitors mostly revalidate
(hundreds of small 304s per app boot for JupyterLite). 100 GB/month ≈ 12 000-28 000 first visits.
Variant B ≈ 2-6 MB gzip from Pages, plus Pyodide (≥ 12 MB raw) from jsDelivr, which does not
count against Pages.

### Hosting without COOP/COEP (GitHub Pages)

- Variant A needs no cross-origin isolation; nothing depends on `SharedArrayBuffer`. But the
  infinite loop is unfixable by headers: the Chez kernel runs `evaluate()` synchronously on the
  page's main thread, so neither Jupyter interrupt nor restart can run until the loop ends (never).
  The tab freezes; reload is the only way out. [M: Node + source of the kernel]
- Variant B (Pyodide kernel 0.8.6) without isolation: the page stays responsive (worker).
  JupyterLite's `interrupt` only cancels *queued* executions (`mutex.cancel()` in the kernel
  manager); the pyodide-kernel 0.8.6 bundle never calls `pyodide.setInterruptBuffer`, so the
  running cell is not interrupted **even with** COOP/COEP. Recovery = "Restart kernel", which
  terminates the worker; the setup cell must be re-run. [I: bundle source; browser check pending]
- coi-serviceworker would therefore not buy an interrupt. It would add a forced reload on the
  first visit and a second service worker competing with JupyterLite's own `service-worker.js`
  (same scope), plus COEP requirements on every cross-origin asset (Pyodide from jsDelivr). Not
  tested. [I]

## 6. Embedding in VitePress

- **Full notebook UI** (`notebooks/`, `lab/`, `repl/` apps): only in an iframe or a separate page.
  The REPL app in an iframe (`demo-iframe.html`) is a console: history above, an input prompt,
  Shift+Enter. JupyterLite 0.5+ adds `promptCellPosition=top`, `clearCellsOnExecute`,
  `execute=0`, `showBanner=0`, which make the REPL look closer to an editable block, but variant A
  cannot use them (stuck on 0.4.5). Each iframe boots a whole JupyterLite app. [M/I]
- **Inline block component** (`demo.html`, recommended shape if Jupyter were chosen): a Vue
  component renders the textarea and buttons; one hidden JupyterLite iframe per page hosts the
  kernels; the component talks Jupyter protocol to it (`iframe.contentWindow.jupyterapp.serviceManager`
  is exposed by JupyterLite, same origin). Each block = its own kernel; per-form splitting gives
  `⇒` per form; `#<void>` filtered. This looks exactly like the course's inline blocks; Jupyter is
  just the transport. The catch: the transport adds megabytes and an app boot for what is, in the
  end, a call to `evaluate(string)`. [M: built]

## 7. "Verificar" with hidden checks

The checks travel with the block (`data-verificar` in `demo.html`, a frontmatter field or a
sibling file in VitePress) and are sent to the **same kernel** after the student's code:
`(verificar 'fact-5 120 (lambda () (fact 5)))` ... `(resumen-verificar)` from the preloaded
library. The student sees only the verdicts (`(ok fact-5)`, `(falla ...)`, `(1 de 2 chequeos correctos)`).
Not secret (page source, devtools), as with any client-side checker. For notebooks, checks can be
a hidden/collapsed cell (`"jupyter": {"source_hidden": true}` metadata) or nbgrader-style tests;
JupyterLite has no grading backend. [M: library in Node; I: notebooks]

## 8. Notebooks as an extra ("open in JupyterLite" per chapter)

Yes, and this is where Jupyter earns its place. Recipe proven by the power-grid course and
reproduced here for variant B (`pyodide-variant/build.sh`):

- Build a separate static app into `<site>/lite/` (`python -m jupyterlite_core build --apps notebooks
  --apps tree --no-sourcemaps --no-unused-shared-packages --ignore-sys-prefix
  --LiteBuildConfig.federated_extensions=<pyodide kernel>`), as a step after `vitepress build`
  (copy into `.vitepress/dist/lite/`). VitePress pages link "Descargar el cuaderno" (the `.ipynb`)
  and "Abrir en el navegador" → `/lite/notebooks/index.html?path=capitulo-03.ipynb`.
- First cell of each notebook: `%pip install -q calysto_scheme` (resolved from the site's own
  `pypi/` folder: `lite/pypi/*.whl` is indexed at build time [M]), `import scheme_magic`,
  `scheme_magic.todas_scheme()`; every later cell is plain Scheme.
- CI: `tests/run_scheme_notebooks_in_pyodide.mjs` is the `make test-lite` equivalent: Pyodide
  314.0.8 under `node:24`, local wheel via `micropip` (`emfs:` URL), every non-Python cell through
  `calysto_repl.run`, a Scheme error fails the run unless the cell is tagged `raises-exception`.
  `results/test-lite-calysto.txt`: `ok capitulo-01-calysto.ipynb (6427 ms)` [M].
- Downside: the notebooks run **Calysto**, whose dialect differs from what the inline blocks would
  run (no `syntax-rules`, no `do`, ...), so chapter code must be written to the intersection, or
  the notebooks stay limited to simple chapters.

## 9. Own JupyterLite kernel around Hoot or MiniScheme (feasibility)

A JupyterLite kernel is a small federated extension: the Chez package is ~100 lines of TS
(`BaseKernel` subclass, `executeRequest` → `evaluate`, `publishExecuteResult` / `stream` /
`publishExecuteError`), registered through `IKernelSpecs`. Wrapping the sibling spikes' runtimes
(`spikes/hoot/node-worker.cjs` speaks `{src} -> [{kind, text}]`; `spikes/minischeme/minischeme-runner.js`
has step-limited jobs) would be the same shape, but should run the runtime **in a Web Worker** so
interrupt = step limit / `worker.terminate()` + restart, unlike the Chez package. Effort [I]:
1-2 days for a working 0.8.x kernel (TS, `jupyter labextension build` in a node container, a
Python package wrapping the labextension for `jupyter lite build`), plus a JupyterLite upgrade
every few months (the 0.4→0.6 API break is what stranded the Chez kernel). It would give
notebooks the *same* Scheme as the inline blocks, which is the main argument for it.

## 10. Limitations and maintenance

- Variant A: unmaintained single-author package; JupyterLite frozen at 0.4.5; GC crash and
  stale-continuation exit are runtime bugs we cannot fix without rebuilding Chez's pb backend for
  emscripten (C toolchain, Chez boot files); main-thread kernel blocks the page.
- Variant B: maintained stack (JupyterLite, Pyodide), but Calysto's dialect gaps and speed are
  structural; Pyodide is ~10-25 MB for a first visitor (served by jsDelivr, not GitHub Pages).
- Both: a JupyterLite app is ~20 MB of files on disk; JupyterLite and kernel versions must be
  bumped together; Playwright smoke tests are needed because the frontend breaks silently.
- Network note: on this machine the mcr.microsoft.com/playwright pull never completed (Docker
  registry/apt traffic crawled at 2-90 KB/s during the spike); `tests/docker/Dockerfile` is the
  node:24-based fallback.
