# Spike: MiniScheme (WebRacket) as the in-browser Scheme runtime

Candidate: **MiniScheme**, the CEK interpreter shipped as an example of
[WebRacket](https://github.com/soegaard/webracket) (Jens Axel Søgaard, MIT).
Pinned commit: `495de33` (2026-10-31).

Legend: **[M]** measured in this spike, **[I]** inferred (read from source/docs, not measured).

## TL;DR

- Works as a JS-callable runtime once you add your own glue: ~2.5 MB raw / ~616 KB gzip
  (4 files), wasm init 130–380 ms, first Run 165–485 ms (local server, headless Edge / Chromium in Docker) **[M]**.
- Correct on most of the checklist (bignums, rationals, `call/cc`, `dynamic-wind`, promises,
  multiple values, deep recursion without stack overflow, Stop button), but it is
  **very slow**: ~55–75 µs per loop iteration, so a 10⁶-iteration loop takes ~60 s **[M]**.
- Missing for the course: `define-syntax`/`syntax-rules`, `set-car!`/`set-cdr!`, `error`,
  `string-upcase` & co; `call/cc` re-entry breaks inside `map`/`for-each` **[M]**.
- The toolchain is the real problem: at HEAD, the documented build of the
  example (`#lang webracket/base` + `--expander-read-provider`) **fails** in a clean
  Racket 9.0 environment, and legacy mode has no `read`. This spike only builds
  because it compiles in legacy mode and adds its own S-expression reader **[M]**.

## Build and run

Requirements: Docker. Nothing is installed on the host.

```sh
./build.sh                      # image (Racket 9.0-full + nanopass + wasm-tools 1.243.0 + Node 24) -> dist/
docker build -f Dockerfile.playwright -t minischeme-spike-pw .
./run-checklist.sh              # headless Chromium (Playwright) -> results/results.json + log
WASM_TYPE=application/octet-stream ./run-checklist.sh
```

To see the demo, serve this folder with any static server and open `demo.html`.
Fallback driver used during the spike because the Playwright image downloaded very slowly
(it drives the host's headless Edge through CDP; Python in a uv venv in `.venv/`):
`uv venv .venv && uv pip install --python .venv websockets && .venv/Scripts/python -I tools/checklist_cdp.py`.

### What build.sh does, and why it is not the upstream recipe

1. Copies the `webracket` checkout inside the container (mounted read-only).
2. Compiles `src/runner.rkt` in **legacy top-level mode** (no `#lang`, `include`s
   `web-site/src/examples/minischeme/minischeme.rkt`, `--ffi standard`), the mode the WebRacket
   website itself is built with. Compile time 71–132 s **[M]**.
3. Rewrites MiniScheme's `(read in)` to `(ms-read in)` (`src/reader.rkt`, ~150 lines),
   because legacy mode's `read` is a stub: `read: the Racket reader is not supported by WebRacket yet` **[M]**.
4. Extracts the inline `<script type="module">` loader of the generated `runner.html` into
   `dist/minischeme-host.mjs`, with the three `.wasm` URLs rewritten to
   `new URL(..., import.meta.url)`.

Upstream recipes that failed **[M]**:

- `examples/minischeme/compile.sh` (`#lang webracket/base`, `--expander-read-provider`):
  `module bridge graph extraction failed: .../pkgs/webracket/primitives.rkt: identifier already required at: racket:for-each in: webracket/list`.
  It fails with the unmodified example too, after precompiling `pkgs/` with `raco make`, and
  with `--no-provider-substitutions` (then: "external provider is not in the Goal 1 trial
  allowlist"). `MODULE_MODE=1 ./build.sh` reproduces it with `src/runner-module.rkt`.
- Legacy mode + `--expander-read-provider`: it runs `../racket/racket/bin/racket .../src/expander/bootstrap-run.rkt`,
  that is, it expects a **Racket source checkout built next to the webracket checkout**
  (the author's fork `soegaard/racket`, see `racket-src/README.md`). Not attempted.

## Files

| File | Purpose |
|---|---|
| `Dockerfile`, `build.sh` | Reproducible build of the wasm (legacy mode + reader patch) |
| `src/runner.rkt` | JS API: installs `globalThis.MiniScheme` = `{reset, split, evalForm, run, start, step, stop}` via `js-set!` + `procedure->external` |
| `src/reader.rkt` | S-expression reader replacing the stubbed `read` |
| `src/runner-module.rkt` | Same API in `#lang webracket/base` (does not build at 495de33) |
| `minischeme-runner.js` | Framework-free wrapper: lazy load, serialised runs, step-limited job loop (Stop, timeout), REPL formatting |
| `minischeme-worker.mjs` | Alternative isolation: one instance per module Worker, Stop = `terminate()` + respawn |
| `demo.html` | Two independent editors, Ejecutar/Detener, results panels, lazy load on first Run |
| `cases.mjs`, `checklist-browser.mjs` | Checklist snippets and the in-page test |
| `checklist.mjs`, `run-checklist.sh`, `Dockerfile.playwright` | Playwright driver (headless Chromium in Docker) |
| `tools/checklist_cdp.py` | Fallback driver (host headless Edge via CDP) |
| `tools/node-cases.mjs`, `tools/node-smoke.mjs` | Same cases in Node 24 (no browser) |
| `tools/dev-rebuild.sh` | Fast rebuild inside a running container |
| `preload-sample.scm` | ~110-line stand-in for the Simply Scheme words/sentences library + `verificar` |
| `results/` | Logs and JSON of every run |

Runtime payload (`dist/`, served to the browser) **[M]**:

| File | Raw bytes | gzip -9 |
|---|---:|---:|
| `minischeme-host.mjs` (JS loader + FFI glue) | 434,946 | 61,034 |
| `runner.wasm` (MiniScheme + reader + runner) | 844,290 | 184,819 |
| `webracket-runtime-<hash>.wasm` | 1,248,481 | 366,758 |
| `webracket-ffi-<hash>.wasm` | 9,050 | 3,612 |
| **Total** | **2,536,767** | **616,223** |

`runner.html` (434,978 B) is a build by-product, not needed at runtime.

## Load time [M]

Local static server, cold cache, no compression, so network time is near zero; on GitHub Pages
add the download of ~616 KB gzip.

| | Headless Chromium 141 in Docker (`results/checklist.log`) | Headless Edge 158 on the host (`results/checklist-edge.log`) |
|---|---:|---:|
| page shell (`demo.html`) | 88 ms | 76 ms |
| first «Ejecutar» click → result (lazy load included) | 484 ms | 248 ms (164 ms on another run) |
| of which wasm fetch + compile + instantiate + Racket init | 381 ms | 193 ms (131 ms) |
| second Run of the same editor | 31 ms | 14 ms |
| `reset()` | 1.1 ms | 0.6 ms |
| preload 110-line library + run `1` | 37 ms | 19 ms |

Node 24 module load: 190–360 ms.

## Hosting (GitHub Pages)

- No COOP/COEP needed; `crossOriginIsolated` was `false` in all runs; no SharedArrayBuffer used **[M]**.
- The loader uses `fetch()` + `WebAssembly.compile(arrayBuffer)` (not `instantiateStreaming`),
  so the `.wasm` Content-Type does not matter: served as `application/wasm` and as
  `application/octet-stream`, both work **[M]**. GitHub Pages serves `.wasm` as `application/wasm` anyway.
- The runtime file names carry a content hash (`webracket-runtime-<hash>.wasm`), good for
  `max-age=600`; `runner.wasm` and `minischeme-host.mjs` do not (add `?v=` in the Vue component).

## Browser requirements

The modules need Wasm **GC**, **tail calls** (`return_call`, `return_call_ref`) and
**exception handling with exnref** (`try_table`): `wasm-tools validate` fails when any of the
three is disabled **[M]**. The host checks for `WebAssembly.Tag`/`Exception` at start-up **[M]**.
Minimum versions with all three on by default **[I]**: Chrome/Edge 137, Firefox 131,
Safari 18.4. Older browsers get an exception at load; the Vue component should catch it and show
a message.

## Checklist results

Browsers: headless Chromium 141 (Playwright, Docker) and headless Edge 158 (CDP), both through
the Stop/step path of `minischeme-runner.js`; the two produced identical outputs for every case
**[M]**. Timings below are "Edge / Chromium-in-Docker". Node 24 (synchronous `evalForm`) gave
the same values. Displayed values are raw MiniScheme output
(`=> v`); the demo renders them as `⇒ v`, hides `define` echoes and `#<void>`.

| # | Test | Result | Actual output / notes |
|---|---|---|---|
| a | `(fact 30)` bignum | PASS | `265252859812191058636308480000000` |
| b | rationals / floats | PASS | `(/ 1 3)` → `1/3`; `(sqrt 2)` → `1.4142135623730951`; `(exact->inexact 1/3)` → `0.3333333333333333`; `(+ 1/2 1/3)` → `5/6`; even `(sqrt -4)` → `0+2i` |
| c | named let to 10⁶ | PASS (slow) | `listo`, no stack growth; **58.8 s / 84.9 s**, 74 s in Node |
| d | `(suma 100000)` / `(suma 1000000)` | PASS (slow) | `5000050000` in 8.0 s / 11.3 s; `500000500000` in 94.7 s / 115 s. Continuations live on the heap: no stack overflow |
| e | errors | PASS (wording so-so) | unbound: `unbound identifier x`; `(car '())`: `car expects a non-empty pair`; vector: `vector-ref: index is out of range / index: 5 / valid range: [0, 1] / vector: '#(1 2)` (Racket-style, multi-line); arity: `arity mismatch: expected 1 arguments, got 2` (no procedure name); unbalanced: `read: expected a \`)\` to close \`(\`` (from our reader). English only. The runner recovers: next run `=> 3` |
| f | infinite loop | PASS | Main thread with the step API: page stays responsive (max timer latency 73–135 ms with 20,000 steps per slice; lower the slice for smoother UI), Stop → idle in 10–11 ms, output `antes ⇒ execution stopped.`; 1 s timeout also works; next run OK. Worker variant: `terminate()` + respawn + reload = **52–56 ms / 113 ms** |
| g | two editors independent | PASS | Editor 1 `(define secreto 42) secreto` → `⇒ 42`; editor 2 `secreto` → `unbound identifier secreto`; re-run of editor 1 with only `secreto` → unbound (each run starts with `reset()`) |
| h | `define-syntax`/`syntax-rules` | **FAIL** | `unbound identifier define-syntax` (no macro system) |
| h | named let, `letrec`, `case`, `do`, quasiquote | PASS | `(0 1 2)`, `#t`, `medio`, `10`, `(a 5 1 2 b)` |
| i | `set!`, `vector-set!`, `string-set!` | PASS | `2`, `#(x 2 3)`, `"aba"`, `"Hola"` |
| i | `set-car!`, `set-cdr!` | **FAIL** | `unbound identifier set-car!` (pairs are immutable Racket pairs) |
| j | `call/cc` escape | PASS | `42`; early exit from `for-each` → `#f` (correct for the list given) |
| j | re-entry (store k, call again) | PASS within one top-level form | `(20 3)`. Across top-level forms the continuation ends at its own form (like Racket's REPL) |
| j | `amb` with `for-each` | **FAIL** | returns `retry` instead of `(3 7)`: `map`/`for-each`/`filter`/`apply` run callbacks in a nested evaluator, so continuations captured inside them are not re-entrant (also shown by test j4: `8` instead of `(11 11)`) |
| j | `amb` with explicit recursion | PASS | `(3 7)` |
| k | `dynamic-wind`, `values`, `delay`/`force` | PASS | `(in out)`; `(1 2 3)` and `(values 1 2)` → two results; `calculando 42` then `42` (memoised) |
| l | written forms | PASS (mostly) | `(1 "a" #\b c 1.5 #t ())`, `''a` → `(quote a)` (not `'a`), `(1 . 2)`, `#(1 "x" #\y)`, `car` → `#<primitive car>`, procedures → `#<closure>` (no name) |
| m | trampolining 10⁶ | **FAIL (too slow)** | constant-space trampoline 10⁶: timeout at 120 s; CPS trampoline 10⁵: `100000` in 21.5 s / 29.0 s; CPS 10⁶ in Node: out of memory (2 GB) after ~260 s |
| n | preload a library | PASS | 110 lines evaluated before user code on every run, 12–19 ms; `(first '(hola mundo))` → `hola`, `(butfirst 'hola)` → `ola`, `(verificar (+ 1 2) 3)` → `ok` |
| x | extra | info | `error`: unbound; `string-upcase`: unbound; UTF-8 strings fine (`"año canción"`, `(string-length "ñandú")` → `5`); `assoc`, `apply`, multi-list `map` fine |

Full outputs: `results/checklist.log` + `results/results.json` (Chromium in Docker), `results/checklist-edge.log` + `results/results-edge.json` (Edge; JSON uses the older key `ms`), `results/results-edge-octet-stream.json` (wasm served as `application/octet-stream`), `results/node-d2-m.log` (Node).

## How it would embed in VitePress [I]

- Copy `dist/*` and `minischeme-runner.js` to `docs/public/minischeme/`.
- A `<SchemeEditor>` Vue component (client-only, inside `<ClientOnly>`) with a textarea or
  CodeMirror, «Ejecutar»/«Verificar»/«Detener» buttons and a results list. On first click it
  does `import('/minischeme/minischeme-runner.js')` (use `withBase`), then
  `runProgram(code, { preload: library + hiddenChecks, control })`, and renders
  `formatAnswer(r.out, r.form)` per top-level form.
- One wasm instance per page is enough: `runProgram` resets the environment and serialises
  runs, so several editors share it (test g). For true parallel runs, use one Worker per running
  editor (`minischeme-worker.mjs`), which is also the simplest robust Stop.
- «Verificar»: append the hidden checks (calls to `verificar`) after the student's code in the
  same run and read their results.
- Errors are English Racket-style strings; translating them means a lookup table on the
  JS side, keyed by the message prefix.

## Limitations (summary)

- Performance: tens of µs per evaluation step. Fine for exercises that do < ~10⁵ steps,
  unusable for 10⁶-step loops. Likely causes **[I]**: an environment is a fresh `make-hasheq`
  per call frame, `apply`/`map` allocate `gensym`s and run a nested evaluator, and WebRacket's
  generated code is young.
- Language: no macros, no mutable pairs, no `error`, small string library, no `read` (beyond
  our reader), no input ports; `define` at top level echoes the name; `''a` prints as `(quote a)`.
- `call/cc`: full re-entry only for code that does not cross `map`/`for-each`/`filter`/`apply`.
  Workaround: preload Scheme definitions of `map` and `for-each`.
- Display: output of `display` is attached to the value of the same form; there is no streaming.
- One global environment per wasm instance; isolation is by `reset()` or by Workers.

## Extending the interpreter [I unless noted]

The interpreter is one 2,250-line Racket file, readable, with a primitive table
(`install 'name (λ (args) ...)`), an `expand-expr` desugaring pass and a CEK machine.

| Change | Effort | How |
|---|---|---|
| `error`, `string-upcase`, `assertion` helpers | small (minutes, ~5 lines each) | add `install` entries; rebuild (~2 min) |
| Library preload | done **[M]** | from JS before user code (19 ms); could also be baked into the wasm |
| `map`/`for-each` re-entrant | small | define them in Scheme in the preload, or move them into the CEK machine |
| `set-car!`/`set-cdr!` | **large** | Scheme pairs are Racket's immutable pairs; every list primitive, the reader, `equal?`, the printer and quasiquote would have to move to `mcons` or a custom struct |
| `syntax-rules` | medium–large | non-hygienic `syntax-rules` with ellipses as a pass in `expand-expr` plus a macro table: ~200–400 lines; hygiene is much more |
| Spanish error messages | small–medium | they are `format` strings in the source, or translate on the JS side |
| Speed | large | environment representation (vectors + lexical addressing), native `map`/`apply` frames |

## Toolchain and maintenance burden

- WebRacket is a single-author project (soegaard: 5,574 of ~5,577 commits; 127 stars, 4 forks,
  14 open issues; last push 2026-10-31) moving fast: the module system ("Goal 1") is being
  migrated and at the pinned commit the documented build path for this very example does not
  build in a clean environment **[M]**. The legacy copy of MiniScheme used here
  (`web-site/src/examples/minischeme/minischeme.rkt`) last changed 2026-02-24; the module copy in
  `examples/minischeme/` 2026-06-29 (same interpreter, ~20 lines of diff).
- Build needs Racket 9.0 (full), `nanopass`, `wasm-tools` ≥ 1.243.0, Node with exnref, and —
  for the staged reader — a Racket source checkout of the author's fork. The Docker image here
  is 1.49 GB; a compile takes 1–2 min; the first compile of the module path takes ~5 min.
- README of WebRacket itself is partly stale ("bignums are missing", "no call/cc"): bignums and
  rationals do work now; `call/cc` exists in MiniScheme (interpreted), not in WebRacket.
- Pinning a commit and vendoring `dist/` (2.5 MB) is the realistic way to use it; upgrading means
  re-running this spike.
- The published demo (`soegaard.github.io/webracket/minischeme.html`) was not probed: it is
  part of one 5.2 MB `web-site.wasm` covering the whole site (committed in
  `web-site/public/`), so it says little about a standalone build.

## Pros and cons

Pros: (1) correct numeric tower (bignums, exact rationals, complex) and proper tail calls with
heap-allocated continuations: deep recursion never overflows; (2) step-limited job API gives a
working Stop button and timeout on the main thread, and a Worker respawn costs 55–115 ms;
(3) small enough (616 KB gzip, ~0.2–0.4 s to initialise) and hosting-friendly (no COOP/COEP, any MIME type).

Cons: (1) very slow (10⁶ iterations ≈ 1 minute); (2) language gaps the course needs
(`syntax-rules`, `set-car!`, `error`) and `call/cc` breaks across `map`/`for-each`;
(3) fragile toolchain: no JS embedding API, the documented build fails at HEAD, `read` had to
be reimplemented, single maintainer.
