# Spike: Guile Hoot 0.9.0 as the in-browser Scheme

Hoot compiles Scheme to WebAssembly (Wasm GC and tail calls). This spike compiles
one Scheme program, `runner.scm`. The program embeds Hoot's run-time evaluator,
`(hoot eval)`, and runs the student's code with it. A Web Worker hosts the runner
in the browser, and `worker_threads` hosts it in Node.

The tables mark each figure **[M]** (measured in this spike) or **[I]** (inferred
from documentation or source, not measured).

## How to build and run

You need only Docker. Nothing is installed on the host.

```sh
./build.sh            # builds image curso-scheme/hoot:0.9.0, writes dist/ (about 1.5 min)
docker run --rm -v "$PWD:/w" -w /w node:24 node checklist.mjs          # checklist, Node 24
docker run --rm -v "$PWD:/w" -w /w node:24 node smoke.mjs '(+ 1 2)'    # ad-hoc snippets
./browser-test.sh     # headless Debian Chromium + playwright-core (browser.Dockerfile)
PW_IMAGE=mcr ./browser-test.sh   # same test in mcr.microsoft.com/playwright:v1.65.0-noble
```

On Git Bash for Windows, prefix the `docker run` lines with `MSYS_NO_PATHCONV=1`.
`build.sh` already does this.

To try the demo by hand, run
`docker run --rm -p 8080:8080 -v "$PWD:/w" -w /w node:24 node serve.mjs`
and open <http://localhost:8080/demo.html>.

### Toolchain

- `Dockerfile` starts from `debian:sid`, pinned by digest. Debian sid already ships
  `guile-hoot` 0.10.0, so the Dockerfile installs `guile-hoot_0.9.0-4_amd64.deb`
  from snapshot.debian.org and checks its SHA-1. Guile is 3.0.11.
- The Dockerfile also patches one bug in Hoot's evaluator (next section).
- Compile command:
  `hoot compile -fruntime-modules --bundle -g0 -o dist/runner.wasm runner.scm`.
  It takes about 60–90 s [M]. `--bundle` copies `reflect.js`, `reflect.wasm` and
  `wtf8.wasm` next to the output. The manual's web-deployment page lists only the
  first two, but `wtf8.wasm` is also loaded at run time.

### Hoot 0.9.0 bugs found and worked around

1. **Any top-level `set!` inside `eval` fails.** The error is
   `value failed to match #f`. In `lib/hoot/primitive-eval.scm`,
   `compile-module-set` is defined as `(mod name val public? cenv)`, but both
   callers pass `(mod name public? val cenv)`. The Dockerfile swaps the definition's
   parameters with `sed`. This works because the Hoot standard library is compiled
   from source on every `hoot compile`. The 0.10.0 tarball has the same code, so
   the bug is not fixed there [M, source diff].
2. **`(scheme r5rs)` exports `exact->inexact` and `inexact->exact` through a
   renaming import, and these cannot be resolved at run time.** Importing them
   raises `&undefined-variable`. The runner supplies them itself.
3. **`-` and `/` misbehave under `eval`.** They are library macros. In `eval`,
   `(- x)` fails with "wrong number of arguments". A bare `-` used as a value, as in
   `(apply - …)` or `(map - …)`, refers to a hidden `%generic` binding that does not
   exist at run time. Bare `<`, `<=`, `=`, `>=` and `>` have the same hidden-binding
   problem. The runner replaces all seven with compiled `case-lambda` procedures.
   The cost is about 20% on tight arithmetic loops [M: 10^6-iteration loops went
   from about 1.3 s to about 1.6 s].
4. **An exception that escapes the program quits the instance.** JS gets a
   `SchemeQuitError`, and Hoot's internal stack is not reset. The stack grows on
   each later call. The runner catches every error inside Scheme, including errors
   raised while formatting an error. The worker also respawns itself if a JS
   exception ever comes out of `run`.
5. **A variable read before its definition has run is `#f`** (found after the
   spike). `(define lista (cons 1 lista))` gives `(1 . #f)`, and so does
   `(letrec ((x (cons 1 x))) x)`. In `lib/hoot/primitive-eval.scm`,
   `compile-toplevel-define` creates the variable, holding `#f`, before it
   evaluates the value, and `compile-letrec` fills its frame with `#f`. The course's
   `hoot/Dockerfile` patches both: the first now raises `&undefined-variable`, the
   second an "uninitialized variable" error.

## Design of `runner.scm`

`Scheme.load_main("runner.wasm", {reflect_wasm_dir})` resolves to
`[run, loadPrelude, skipped]`.

- **`run(source)`** reads the source one form at a time with `read` from a string
  port. It evaluates each form with `eval` and returns one string. The string holds
  one entry per item, separated by U+001E:
  - `v` + the `write` form of each value. Unspecified results are omitted, and
    multiple values each get their own entry.
  - `o` + text captured from `current-output-port`, through a `parameterize` with a
    string port.
  - `e` + an error message. The run stops at the first error.
- **Each form runs inside its own default prompt.** Hoot implements `call/cc` with
  delimited continuations, so a continuation captured in one top-level form and
  invoked from a later form behaves like a REPL: `(r 5)` re-enters `(+ 1 [])` and
  prints `6`.
- **Each run gets a fresh environment.** The runner creates a new, unregistered
  module with `make-empty-module` and imports these libraries into it: `(scheme
  r5rs) (scheme base) (scheme char) (scheme cxr) (scheme complex) (scheme inexact)
  (scheme lazy) (scheme write) (scheme case-lambda)`, plus the replacement bindings
  from the bugs section. The list of importable `(library . name)` pairs is worked
  out once, at start-up. A student `define` creates a local variable, even when the
  name shadows a library binding, so nothing leaks into later runs [M, item g].
  This costs about 2–5 ms per run [M].
- **The prelude is loaded once.** `loadPrelude(source)` evaluates the source in a
  registered module, `(course prelude-N)`, and exports the names the prelude lists
  in `(define *exports* '(…))`. Hoot 0.9.0 has no exported procedure that lists a
  module's own definitions, hence the list. Every fresh environment imports these
  names first. Macros such as `verificar` export too.
- **Error messages are built in Scheme.** The runner uses `exception-message`,
  `exception-irritants`, `exception-origin` and `failed-type-check-predicate`. It
  fills `~A`/`~S` placeholders and translates the common messages to Spanish.
  `&undefined-variable` carries no message, so the runner takes the variable name
  from the record's printed form.

### JS ↔ Scheme strings (not covered by the manual)

These are settled by reading `reflect.js` and confirmed by tests [M].

- **JS → Scheme:** a JS string argument to `proc.call(str)` becomes a Scheme string
  automatically, through `scm_from_string`. Non-ASCII text survives the round trip:
  `ñ`, `¡`, and emoji such as 😀 with a `string-length` of 1.
- **Scheme → JS:** an *immutable* Scheme string, such as a literal, comes back as a
  JS string. A *mutable* string, such as the result of `string-append` or
  `get-output-string`, comes back as a `MutableString` wrapper. Read it with
  `x.reflector.string_value(x)`. `repr()` returns the quoted form instead.
- **Getting an exception's message:** these procedures live in `(hoot exceptions)`:
  `exception-message`, `exception-irritants`, `exception-origin`,
  `failed-type-check-predicate`, `compound-exception-components`. Catch with
  `(with-exception-handler h thunk #:unwind? #t)`; `guard` also works.
- **Returning several values:** a program's final expression may return several
  values, and `load_main` resolves to an array of them. A Scheme vector would come
  back as an opaque `MutableVector`.

## Checklist results

Node 24 with `worker_threads`, through the same `runner.wasm` (`node checklist.mjs`).
All timings are [M] on this laptop under Docker Desktop.

| # | Item | Result | Actual output / notes |
|---|------|--------|-----------------------|
| a | `(fact 30)` bignum | **PASS** | `⇒ 265252859812191058636308480000000` |
| b | rationals and floats | **PASS** | `1/3`, `1.4142135623730951`, `0.3333333333333333`; also `(expt 2 100)` and `(/ 6 4)` ⇒ `3/2`. `exact->inexact` needs the workaround above. |
| c | tail calls, 10^6 | **PASS** | Named let, `define` loop and mutual `par?`/`impar?` all return. No stack growth. About 1.4 s per 10^6 iterations, because the evaluator is slow. |
| d | deep non-tail recursion | **PASS** | `(suma 10000)` 27 ms, `(suma 100000)` ⇒ `5000050000` in about 0.2 s, `(suma 1000000)` ⇒ `500000500000` in about 2.4 s. Hoot's explicit stack grows on the heap, so there is no stack overflow. |
| e | errors + recovery | **PASS** | `variable no definida: indefinida` · `car: argumento de tipo incorrecto (se esperaba pair): ()` · `valor fuera de rango: 5` (vector-ref) · `cantidad incorrecta de argumentos: #<procedure>` (no procedure name) · `error de sintaxis: read: unexpected end of input while searching for: )` · `+: argumento de tipo incorrecto (se esperaba number): a` · `no es un procedimiento: 1` · `let: bad let`. The next run always works. Earlier forms of the failing run still show their values. The reader and expander messages stay in English. |
| f | infinite loop | **PASS (worker)** | Wasm cannot be interrupted, so the loop must run in a worker. `worker.terminate()` plus respawn works. Respawn cost: Node about 0.85–1.0 s, browser see below. The page stays responsive [M, browser]. |
| g | editors independent | **PASS** | `secreto` defined in run 1 is unbound in run 2. Redefining `list` in one run does not affect the next. Defining the same name twice in one run is allowed. |
| h | macros and special forms | **PASS** | `swap!` (hygienic: `(swap! tmp otro)` works), `my-if`, a `mientras` macro, named let, `letrec`, `case`, `do`, quasiquote with list and vector. **Extra:** `define-record-type` fails under `eval` with `placeholder definition: %struct-ref`. |
| i | mutation | **PASS** | `set!`, `set-car!`, `set-cdr!`, `vector-set!`, `string-set!`. Mutating *literal* strings and lists is allowed silently: no error, and the literal changes. |
| j | re-entrant `call/cc` | **PASS** | Escape from `for-each` ⇒ `-3`. Re-entry: `(r 5)` ⇒ `6` and `(r 10)` ⇒ `11` from later forms; re-entry inside one form ⇒ `(3 4)`. `amb` with backtracking ⇒ `(3 7)`. |
| k | dynamic-wind, values, delay/force | **PARTIAL** | Values, `call-with-values`, `define-values` and `delay`/`force` (memoized) work, and a `dynamic-wind` escape gives `(entra sale)`. **But** a `call/cc` *inside* a `dynamic-wind` body re-runs the winders: `(entra sale entra cuerpo sale)` instead of `(entra cuerpo sale)`. The deviation is documented in `(hoot control)`. |
| l | written forms | **PASS** (with notes) | `(1 "a" #\b c 1.5 #t ())` · `''a` ⇒ `(quote a)` · `(1 . 2)` · `#(1 "x" #\y)` · procedures ⇒ `#<procedure>` (no names, even for `car` or a `define`d procedure) · `1e21` ⇒ `1.0e21` · `+inf.0`, `+nan.0` · `'Hola` stays case-sensitive. |
| m | CPS and trampoline, 10^6 | **PASS** | CPS counter ⇒ `1000000` in about 3.0 s; trampolined even/odd ⇒ `#t` in about 2.2 s. |
| n | preloaded library | **PASS** | A Simply Scheme subset plus a `verificar` macro (`prelude.scm`, 110 lines) loads in about 50–110 ms, once. Per-run cost is unchanged (fresh environments import the names). A student redefining `first` does not leak into the next run. |

Other observations [M]:

- **Missing names.** Not in the environment, because they are not R7RS-small:
  `sort`, `random`, `1+`, `assert`, `exit`, `current-time`. The course would add
  them in the prelude. `random` would need a JS import or a Scheme PRNG.
- **Plain arithmetic is fast.** `(list)`, `(max 1)`, `(atan 1 1)`, `(log 8 2)`,
  `exact-integer-sqrt`, `string-for-each`, `vector-map`, `guard`, `raise`,
  `with-exception-handler` and `error-object-message` all behave as in R7RS. A
  fresh environment plus a trivial form costs about 2–5 ms per run.
- **No leak.** Over 2000 consecutive runs in one instance, heap and run time stay
  flat (about 4.5 ms per run).

## Browser (headless Chromium, Playwright 1.65)

`./browser-test.sh` serves the spike folder with `serve.mjs`, which sends no
COOP/COEP headers and `Cache-Control: max-age=600`, like GitHub Pages. It then
drives `demo.html` with Playwright. The test ran in two browsers:

- Debian's Chromium 156, from `browser.Dockerfile`.
- Playwright's bundled Chromium 158, from `PW_IMAGE=mcr ./browser-test.sh`.

The `mcr.microsoft.com/playwright` image (about 2 GB) took more than an hour to
pull on this network, so the Debian Chromium image is the default.

All figures are on localhost, so they exclude network transfer time [M].

| Step | Chromium 156 (3 runs) | Chromium 158 |
|------|----------------------|--------------|
| Page load, before any Run (no `.wasm` requested) | 85–200 ms | 67 ms |
| **First Ejecutar, cold** (worker spawn + fetch + compile `runner.wasm` + prelude + run) | **710–1300 ms** | **713 ms** |
| …of which `load_main` | 525–983 ms | 563 ms |
| …of which the prelude (110 lines, evaluated once) | 74–163 ms | 89 ms |
| Later runs (fact 30, display, `/`) | 47–54 ms | 50 ms |
| Editor 2 after editor 1 (`fact` unbound there) | 64–70 ms, `✗ variable no definida: fact` | 69 ms |
| Infinite loop: page responsive while it runs | yes | yes |
| **Detener** (Stop) | worker terminated, result `✗ detenido` in 34–43 ms | 35 ms |
| **Respawn after Stop**, next Ejecutar with the HTTP-cached `.wasm` | **283–438 ms** | **318 ms** |
| Automatic timeout (5 s) without pressing Detener | `✗ detenido: superó 5 s (¿un ciclo infinito?)` | same |
| New tab, first Run with warm HTTP cache | 668–940 ms | 875 ms |
| `crossOriginIsolated` | `false`: works without COOP/COEP | `false` |

What the browser runs showed [M]:

- **Over a real network, add the download.** The first Run then also waits for
  about 1.2 MB of gzip-compressed data [I]: about 1 s at 10 Mbit/s.
- **`.wasm` Content-Type.** `serve.mjs` sent `application/wasm`.
  `WebAssembly.instantiateStreaming` (`compileStreaming`), which `reflect.js` uses
  in the browser, **requires** `application/wasm`. Served as
  `application/octet-stream`, the load fails with
  `TypeError: Failed to execute 'compile' on 'WebAssembly': Incorrect response MIME
  type. Expected 'application/wasm'.` The demo shows the error in the results panel,
  and the next Run retries. GitHub Pages serves `.wasm` as `application/wasm` [I].
  If a host ever got this wrong, the fix would be to fetch the bytes and pass an
  `ArrayBuffer` to `load_main`. That works for `runner.wasm`, but `reflect.js` still
  streams `reflect.wasm` and `wtf8.wasm`, so it would need a patch.
- **Lazy loading works.** No `.wasm` is requested until the first **Ejecutar**.
- **The Web Worker needs one shim.** `reflect.js` picks its browser code paths
  only when `window` exists. In a worker it falls through to its Node.js branch
  (`require('fs')`). `hoot-worker.js` sets `self.window = self` before
  `importScripts('dist/reflect.js')`.

## Sizes

| File | Raw | gzip -9 | brotli 11 |
|------|----:|--------:|----------:|
| `dist/runner.wasm` | 5,583,895 | 1,199,106 | 724,403 |
| `dist/reflect.js` | 54,762 | 12,228 | 10,880 |
| `dist/reflect.wasm` | 5,455 | 2,763 | – |
| `dist/wtf8.wasm` | 1,071 | 495 | – |
| `hoot-worker.js` | 2,203 | 1,073 | – |
| `hoot-runner.js` | 2,945 | 1,254 | – |
| `prelude.scm` (stand-in) | 4,167 | 1,199 | – |
| **Total download on first Run** | **≈ 5.65 MB** | **≈ 1.22 MB** | **≈ 0.74 MB** |

All sizes are in bytes [M]. `-O1` makes the binary bigger (6.29 MB). The size
comes from the expander, the evaluator and the standard library that
`-fruntime-modules` keeps whole. GitHub Pages compresses responses with gzip
[I, not measured for `.wasm`].

## Browser requirements

Hoot targets Wasm 3.0: GC, tail calls (`return_call`), typed function references
and **exception handling with `exnref` (`try_table`)**.

- **`exnref` is required [M].** Compiling `runner.wasm` in Node 24 with
  `--no-experimental-wasm-exnref` fails with "Invalid opcode 0x1f".
- **JS string builtins are not required [M].** The same test with
  `--no-experimental-wasm-imported-strings` still compiles.
- **Measured:** Chromium from Playwright 1.65 works [M]; Node 24.22 (V8 13.6)
  works [M].
- **Inferred:** browsers need Wasm GC, tail calls and exnref, which puts the floor
  at about Chrome/Edge 137+, Firefox 131+ and Safari 18.4+ (2025 releases). These
  version numbers are from memory, not tested. Older browsers fail at
  `WebAssembly.instantiate` with a compile error. The page should catch this and
  show a message.
- **No cross-origin isolation, no `SharedArrayBuffer`.** The demo runs without
  COOP/COEP headers. The serving setup mimics GitHub Pages.

## Embedding in VitePress (inferred design, not built)

- Put `dist/*`, `hoot-worker.js` and the prelude under `docs/public/scheme/`. They
  are then served verbatim at `/<base>/scheme/…`.
- Write a `SchemeEditor.vue` component that renders a code editor (a textarea or
  CodeMirror), the **Ejecutar**, **Verificar** and **Detener** buttons, and the
  results panel (`⇒ value`, output, `✗ error`).
- The component imports `createSchemeRunner` from `hoot-runner.js` and keeps one
  shared instance for the whole site, in a module-level singleton. It creates the
  instance only on the client (`onMounted` or `import.meta.env.SSR` guard), so the
  SSR build never touches `Worker`.
- **Ejecutar** calls `runner.run(code)`.
- **Verificar** calls `runner.run(code + '\n' + hiddenChecks)`, where the hidden
  checks are a `<template>` slot or a frontmatter field holding `(verificar …)`
  forms. It then shows the `✔`/`✘` output lines.
- Because each run gets a fresh environment, every editor on a page is
  independent, even with one shared worker.
- Loading is lazy: nothing is fetched until the first **Ejecutar**.
- Runs share one worker, so they are sequential. A long run in editor 1 delays
  editor 2. Each run has its own timeout timer.

## Limitations

- **Size.** The runner is about 1.2 MB gzip or 0.72 MB brotli. Once cached, a
  worker start takes about 0.2–0.35 s in Chromium and about 1 s in Node [M].
- **Slow evaluator.** It is an AST-walking interpreter running inside Wasm: about
  1.4 µs per loop iteration.
- **Every Stop pays the full load again.** There is no interrupt or fuel mechanism,
  so stopping an infinite loop means killing the worker. The next run pays the
  load again (see the browser table).
- **Procedures have no names.** Arity errors say `#<procedure>`, and procedure
  values print as `#<procedure>`.
- **Mixed-language errors.** Reader and expander errors are English text, for
  example `bad let` and `unexpected end of input`. The runner translates only the
  common runtime errors.
- **Not supported under `eval`:** `define-record-type`, `call/cc`-inside-
  `dynamic-wind` semantics, `set!` on library bindings (an immutable-binding
  error), and anything that needs `define-foreign` (REPL-limitations page).
- **Silent literal mutation.** `string-set!` and `set-car!` on literals succeed
  without an error, so they will not teach immutability.
- **No line numbers in errors.** The runner does not return source locations, and
  reader errors give none.

## Maintenance burden

- **Pre-1.0 toolchain.** Hoot is still 0.x: "the API is subject to change". In this
  spike alone, three evaluator bugs needed workarounds and one needed a source patch.
  Each Hoot upgrade means re-running the checklist and re-checking the patches.
- **No reproducible build without a pin.** Reproducible builds need a pinned
  Debian snapshot `.deb` (as here) or Guix. Distribution packages move: sid
  already has 0.10.0, and the 0.9.0 package exists only on snapshot.debian.org.
- **Build is slow and needs Docker.** A compile takes 60–90 s. Building
  `runner.wasm` needs Guile and Hoot in Docker, but the built artefacts are static
  files you can commit. CI needs Docker only when `runner.scm` changes.
- **Coupling to `reflect.js`.** The JS glue is Hoot's `reflect.js`, a CommonJS-style
  classic script with a `window` check. The worker needs the `self.window = self`
  shim. That is a small hack that a future `reflect.js` could break.
- **Scheme knowledge required.** Workarounds live in Scheme (`runner.scm`) and need
  someone comfortable with Hoot's module internals: `make-empty-module`,
  `module-import!`, `resolve-module`.

## Files

| File | Purpose |
|------|---------|
| `Dockerfile`, `build.sh` | Toolchain image and build of `dist/` |
| `runner.scm` | Evaluator program (`run`, `loadPrelude`, diagnostics) |
| `dist/` | Build output: `runner.wasm`, `reflect.js`, `reflect.wasm`, `wtf8.wasm` |
| `hoot-worker.js` | Browser Web Worker that hosts the runner |
| `hoot-runner.js` | Page-side loader: lazy spawn, timeout, Stop, respawn |
| `demo.html` | Two independent editors with Ejecutar and Detener |
| `prelude.scm` | Stand-in course library (Simply Scheme subset and `verificar`) |
| `checklist.mjs`, `node-worker.cjs` | Checklist in Node through `worker_threads` |
| `smoke.mjs` | Runs ad-hoc snippets given on the command line |
| `serve.mjs` | Static server without COOP/COEP; sets the `.wasm` Content-Type |
| `browser-test.sh`, `browser-test.cjs` | Headless Chromium run of `demo.html` |
| `browser.Dockerfile` | Node 24 + Debian Chromium + playwright-core image for the browser test |
