# Spike: a Prolog in Scheme, and Prolog syntax through a read macro

Part IV of the course will teach «Un Prolog en Scheme» in two versions (`plan/README.md`,
«Parte IV»):

1. **Version 1, standard Scheme.** Clauses are data, such as
   `((abuelo ?x ?z) (padre ?x ?y) (padre ?y ?z))`, and the interpreter is portable Scheme.
2. **Version 2, Prolog syntax.** The program is written as in Prolog,
   `abuelo(X, Z) :- padre(X, Y), padre(Y, Z).`, and a read macro turns it into the data of
   version 1, which runs it unchanged.

Read macros are not standard Scheme, so this spike answers which mechanism version 2 uses,
preferably one that runs in the site's runner (Guile Hoot 0.9.0) so that Part IV's blocks run in
the browser.

The figures are marked **[M]** (measured in this spike, on the author's laptop under Docker
Desktop) or **[I]** (inferred from source or documentation, not measured).

## Answer in short

- **Version 1 works everywhere, unchanged:** the site's runner as it is today
  (`docs/public/hoot/runner.wasm`) and Racket 9.0's R5RS pass the same 24 tests [M].
- **Hoot has no reader extension.** Its reader, `(hoot read)`, has a closed `#` dispatch, and its
  Guile compatibility module lists `read-hash-extend` among the bindings it does not support
  (evidence below). Student code is read by the course's runner, though, with Hoot's `read` on a
  string port, so the runner is where `#prolog{ ... }` can be added.
- **Three ways were tried in Hoot**, all with the same shared parser:
  - **A. `read-hash-extend` added to Hoot's reader** (16 added lines in `lib/hoot/read.scm`,
    `hoot/read-hash-extend.diff`; it would be one more commit on the author's copy of Hoot) and
    registered by the runner: **works** [M]. Version 2's 8 tests and version 1's 24 pass, and a
    block can even register its own `#` syntax at run time.
  - **B. Hoot unchanged; the runner expands `#prolog{ ... }`** in the block's text before Hoot's
    `read` sees it: **works** [M], the same tests pass.
  - **C. Ahead-of-time compilation** (`hoot compile`) reads the program with the host Guile's
    reader, which has `read-hash-extend`: **works** [M] when the compiling process registers the
    parser, but it only serves programs the author compiles, never a student's block.
- **Racket works too:** a readtable with a `#p` dispatch macro, and a `#lang reader` that reads
  an R5RS file with that readtable and runs it in Racket's `r5rs` language, pass the same
  version 2 tests [M].
- **Recommendation: B**, in the site's runner, so Part IV's Prolog blocks run in the browser with
  Hoot left as it is; A if the author wants students to write read macros of their own (see
  «Recommendation for Part IV»). Racket's readtable stays useful for `make racket`.

## How to build and run

You need only Docker and the course's images; nothing is installed on the host. Run the commands
from this directory, in Git Bash or any POSIX shell.

| What | Command | Image |
|---|---|---|
| Version 1 in Racket 9.0's R5RS | `sh run-racket.sh prolog.scm ejemplos/v1/*.scm pruebas/informe.scm pruebas/v1.scm` | `node-racket` (built by `make unit-racket`) |
| Version 1 in the site's runner | `sh run-hoot.sh prolog.scm ejemplos/v1/*.scm pruebas/informe.scm pruebas/v1.scm` | `node` (built by `make unit`) |
| The parser, from strings, in the site's runner | `sh run-hoot.sh prolog.scm prolog-sintaxis.scm ejemplos/v1/*.scm pruebas/informe.scm pruebas/error-de-sintaxis.scm pruebas/sintaxis.scm` | `node` |
| The parser and the readtable in Racket | `RACKET_CMD="racket racket/pruebas-sintaxis.rkt" sh run-racket.sh` | `node-racket` |
| Version 2 in Racket (`#lang reader`) | `RACKET_CMD="sh racket/programa-v2.sh && racket /tmp/programa-v2.scm" sh run-racket.sh` | `node-racket` |
| Build the Hoot runners of mechanisms A and B, and C's program | `HOOT_IMAGE=curso-de-scheme/hoot-snapshot:course-0.9.0-1 sh build-hoot.sh preprocess extension compiled compiled-benchmark` | the Hoot image (next paragraph) |
| Version 2 in Hoot, mechanism B | `sh run-hoot.sh --wasm-dir dist/preprocess prolog.scm ejemplos/v1/*.scm ejemplos/v2/*.scm pruebas/informe.scm pruebas/v2.scm` | `node` |
| Version 2 in Hoot, mechanism A | the same with `--wasm-dir dist/extension` | `node` |
| A block that extends the reader itself (A only) | `sh run-hoot.sh --wasm-dir dist/extension pruebas/extension-en-eval.scm` | `node` |
| Edge cases (character literal, string, comments, quasiquote) | `sh run-hoot.sh --wasm-dir dist/preprocess pruebas/bordes.scm` (or `dist/extension`; with no `--wasm-dir`, the site runner fails) | `node` |
| C's compiled program | `sh run-hoot.sh --wasm-dir dist/extension --program dist/compiled/compilado.wasm` | `node` |
| The benchmark | `sh run-hoot.sh --repeat 3 prolog.scm ejemplos/v1/concatenar.scm pruebas/medida.scm` | `node` |
| The benchmark, compiled ahead of time | `sh run-hoot.sh --wasm-dir dist/extension --program dist/compiled/medida.wasm` | `node` |

`run-hoot.sh` runs `run-hoot.mjs`, which loads a runner (by default the site's,
`docs/public/hoot/`), loads the course library (`hoot/prelude.scm`) as the site does, and runs the
files given, concatenated, as **one block**, as a Part IV page would. `run-racket.sh` concatenates
the files and runs them with `racket -l- r5rs/run`, which is what the `plt-r5rs` launcher runs.

**The Hoot image.** The course's `hoot/Dockerfile` cannot be built today (see «Found on the way»).
`build-hoot.sh` needs an image with the course's Hoot; this spike builds one from a copy of
`hoot/Dockerfile` whose `apt` reads the Debian snapshot the base image was made from:

```sh
mkdir -p build
sed 's|^RUN apt-get update \\$|RUN sed -i "s\|^URIs: http://deb.debian.org/debian$\|URIs: http://snapshot.debian.org/archive/debian/20261123T000000Z\|" /etc/apt/sources.list.d/debian.sources \\\n \&\& apt-get -o Acquire::Check-Valid-Until=false update \\|' \
  ../../hoot/Dockerfile > build/hoot-snapshot.Dockerfile
docker build -t curso-de-scheme/hoot-snapshot:course-0.9.0-1 -f build/hoot-snapshot.Dockerfile ../../hoot
```

The image built in 313 s [M] (most of it downloading from snapshot.debian.org), with Guile
3.0.11, and it reproduces the site's Hoot files byte for byte [M]: compiling `hoot/runner.scm`
with it gives `runner.wasm`, `reflect.js`, `reflect.wasm` and `wtf8.wasm` with the same sha256 as
`docs/public/hoot/` (`runner.wasm`: `a2f04e4d…a3d424bc`). Each runner then compiles in 40–45 s
[M].

`build/`, `dist/` are git-ignored (`spikes/*/dist/`, `spikes/*/build/`).

## Files

| File | What it is |
|---|---|
| `prolog.scm` | Version 1: unification with the occurs check, renaming apart, depth-first resolution with success and failure continuations, answers as a stream. R5RS only. |
| `prolog-sintaxis.scm` | The parser: a hand-written tokenizer and recursive-descent parser from Prolog text to version 1's data, and `lectura-de-prolog`, the `#p` read-macro procedure every mechanism calls. R7RS-small. |
| `ejemplos/v1/*.scm` | The examples as data: `familia`, `concatenacion`, `pertenencia`, `rutas`, `p99`. |
| `ejemplos/v2/*.scm` | The same programs in Prolog syntax inside `#prolog{ ... }`, plus `consultas.scm`, a program with its `?-` queries. |
| `pruebas/` | `informe.scm` (the test report), `v1.scm` (24 cases), `sintaxis.scm` (12 parser cases), `v2.scm` (8 cases), `extension-en-eval.scm` (A only), `bordes.scm` (edge cases of reading), `medida.scm` (benchmark), `error-de-sintaxis.scm` (a helper for Hoot). |
| `racket/lector.rkt` | Racket: the readtable `tabla-prolog` and the `#lang reader` module. |
| `racket/pruebas-sintaxis.rkt`, `racket/programa-v2.sh` | Racket drivers for the parser and version 2. |
| `hoot/glue-preprocess.scm` | Mechanism B: what the runner gains. |
| `hoot/Dockerfile`, `hoot/read-hash-extend.diff`, `hoot/glue-read-hash-extend.scm` | Mechanism A: the patch to Hoot's reader (the Dockerfile applies it; the diff shows it), and what the runner gains. |
| `hoot/compilado.scm`, `hoot/compile-with-extension.scm` | Mechanism C. |
| `build-hoot.sh`, `run-hoot.sh`, `run-hoot.mjs`, `run-racket.sh` | Build and run scripts. |

## Version 1: `prolog.scm`

### Data

| Prolog | Version 1 |
|---|---|
| atom `juan`, number `75` | symbol `juan`, number `75` |
| variable `X`, `Resto` | symbol `?x`, `?resto` (a symbol that starts with `?`) |
| anonymous variable `_` | `?_` (every occurrence is a different variable) |
| `padre(juan, maria)` | `(padre juan maria)` |
| `[]`, `[a, b]`, `[X \| Xs]` | `()`, `(a b)`, `(?x . ?xs)` |
| `padre(juan, maria).` | `((padre juan maria))` |
| `abuelo(X, Z) :- padre(X, Y), padre(Y, Z).` | `((abuelo ?x ?z) (padre ?x ?y) (padre ?y ?z))` |
| `?- abuelo(juan, Q).` | `(?- (abuelo juan ?q))` in a program; `((abuelo juan ?q))` as a query |

A term is any S-expression, and unification is structural over pairs, as in SICP 4.4's query
system. So `f(a)` and `[f, a]` are the same datum, `(f a)`: a predicate is told apart by its name
and the length of its list, which is enough for the course's programs (`reversa/2` and `reversa/3`
coexist in `ejemplos/v1/p99.scm`).

### Procedures

| Procedure | Value |
|---|---|
| `(respuestas consulta programa)` | Every answer; does not end if the search is infinite. |
| `(primeras-respuestas n consulta programa)` | At most `n` answers; searches no further than the `n`-th. |
| `(resultados n programa)` | For each `(?- ...)` of the program, its first `n` answers; the clauses are all of the program's, before or after the query. |
| `(unificacion a b sustitucion)` | The extended substitution, or `#f`. |
| `(renombrada clausula n)` | The clause with fresh variables for step `n`. |

An answer is an association list with one pair per variable of the query, in order of first
appearance, with the value fully instantiated: `(respuestas '((concatenar ?x ?y (a b))) concatenacion)`
is `(((?x) (?y a b)) ((?x a) (?y b)) ((?x a b) (?y)))`. A query without variables that succeeds
answers `(())`; one that fails, `()`. Variables whose name starts with `?_` are not shown.

### How it works

- **Substitutions** are association lists of bindings, followed in chains (`valor-de`); the
  occurs check (`aparece?`) runs on every binding.
- **Renaming apart:** each use of a clause renames `?x` to `?x.n`, where `n` is the number of the
  resolution step; the `k`-th `?_` becomes `?_.n.k`. The step number is threaded through the
  success continuation, so it grows along each branch and no two uses on one branch share a
  variable, with no global counter and no `set!`. The query itself is renamed as step 0.
- **Resolution** is `demostracion`, depth first, with two continuations: `exito` receives a
  substitution, the next step number and the failure continuation to ask for more; `fracaso`
  resumes at the last choice point. Every call is a tail call, so the pending work lives in the
  continuations, not on the stack. No `call/cc`.
- **Answers are a stream:** the outermost success continuation returns
  `(cons respuesta (delay (fracaso)))`, so forcing the tail resumes the search. `primeras-respuestas`
  forces it only `n - 1` times, which keeps an infinite search usable:
  `(primeras-respuestas 2 '((miembro a ?l)) pertenencia)` is
  `(((?l a . ?_.1.0)) ((?l ?_.1.0 a . ?_.2.0)))`.
- **Built-in:** only `(= a b)`, unification. Before trying clauses, a cheap test on the predicate
  name avoids renaming clauses that cannot match.

### Left out, and why

| Left out | Why |
|---|---|
| Cut (`!`) | It needs a third continuation (the cut barrier) or a different search; it is better taught as a later step, against the clean declarative reading. |
| `\=` and negation as failure | `\=` is easy (succeed when `unificacion` fails), but it brings in negation, whose meaning depends on how far its arguments are bound; kept out of the first version. |
| Arithmetic (`is`, `<`) | Needs evaluating terms and an instantiation error when they are unbound; the road example keeps its kilometres as data and does not add them. |
| `assert`, `retract`, `findall`, `call` | Out of the subset; `findall` is in effect `respuestas` on the Scheme side. |
| Clause indexing, a faster substitution | An association list makes long derivations quadratic (see the benchmark); clarity first. |
| Separate list and compound terms | See «Data»: structural unification over S-expressions. |

### Examples (all in `pruebas/v1.scm`)

- **Family** (`ejemplos/v1/familia.scm`): `abuelo` asked both ways, a conjunction with a shared
  variable, queries with no variables.
- **`concatenar/3`** forwards, `(a b c d)`, and backwards, the four splits of `(a b c)`.
- **`miembro/2`** enumerating, checking, and generating lists (an infinite search, first 2).
- **Roads** (`ejemplos/v1/rutas.scm`): five cities of the north-west of AIMA's Romania map
  (`AIMA-3-rumania`, chapter 7's map, the same kilometres), each road taken one way only so the
  graph is acyclic: `carretera/3`, `camino/2` (forwards and backwards) and `recorrido/3`, which
  gives the list of cities: `(arad sibiu)` and `(arad zerind oradea sibiu)`.
- **P-99:** `L99-P01` (`ultimo/2`) and `L99-P05` (`reversa/2` with an accumulator, `reversa/3`),
  also run backwards for its first answer.

## Version 2: `prolog-sintaxis.scm`

The parser reads characters from a port with `read-char` and `peek-char`, so it sees `X` and `x`
as different whatever the Scheme reader does with case. It is ordinary Scheme (R7RS-small: it
uses `error`, and the string entry point uses `open-input-string`), and every mechanism calls the
same procedure, `lectura-de-prolog`, with Guile's `read-hash-extend` convention: the character
after `#` and the port.

The surface is the same in every mechanism:

```scheme
(define familia-prolog
  #prolog{
    % padre(Padre, Hijo)
    padre(juan, carlos).
    abuelo(X, Z) :- padre(X, Y), padre(Y, Z).
    ?- abuelo(juan, Q).
  })
```

`#prolog{ ... }` reads as `(quote items)`: data, not a call, so the student can see the
translation (`familia-prolog` is exactly `ejemplos/v1/familia.scm`'s list) and pass it to
`respuestas` or `resultados`.

**The subset:** clauses, `?-` queries, compound terms, atoms (lowercase identifiers, or runs of
symbol characters, so that `=(X, Y)` works), integers (also negative), variables, `_`, lists with
`|`, `%` comments. Operators: only `:-` and `,`.

**Names are folded to lowercase,** so that the result is the same data as version 1's text read
by an R5RS reader, which folds case (Racket's `plt-r5rs` does): `X` becomes `?x`, `Resto` `?resto`.
The uppercase initial is what makes a variable, so `X` and `x` never meet. Two spellings of one
program that differ only in case (`Xs` and `XS`) are a syntax error, never merged silently.

**Left out:** quoted atoms (`'Arad'`), strings, floats, infix operators (`X = Y`, arithmetic),
`/* */` comments, directives (`:- ...`), and source positions in error messages.

## The mechanism question

### Hoot 0.9.0's reader has no extension point [I, source]

Read in the author's copy of Hoot, at the commit the course builds (`15649b4`, tag
`course-0.9.0-1`):

- `lib/hoot/read.scm:23`: the library `(hoot read)` exports only `read`, `read-syntax` and
  `string->number`.
- `lib/hoot/read.scm:622-651`: `read-sharp` is a closed `case` over the character after `#`
  (`\`, `(`, `v`, `*`, `f`, `t`, `:`, the radix letters, `{`, `'`, `` ` ``, `,`, `n`); anything
  else raises `Unknown # object`. No table, no hook, no readtable parameter.
- `lib/guile.scm:22-24`: the Guile compatibility module keeps a list headed
  `;; bindings not supported:`, and `read-hash-extend` is in it (`lib/guile.scm:992`), with
  `read-hash-procedure`, `read-hash-procedures`, `read-set!` and `read-enable`.
- `module/hoot/compile.scm:526-531`: `read-and-compile`, behind `hoot compile`, reads **all** the
  program's forms with `read-syntax` before it expands any. The reader there is the host Guile's,
  which does have `read-hash-extend`, but a program cannot register an extension for its own
  later forms (Guile's usual `eval-when` trick needs reading and expanding to alternate).

### Where the site reads student code [I, source]

`hoot/runner.scm:304-308`: `read-form` calls Hoot's `read` on a string port that `eval-source`
opens on the block's text (`hoot/runner.scm:312`); `(hoot eval)` then receives data, never text.
So the runner, which the course controls, is the one place where `#prolog{ ... }` can be read,
either by giving Hoot's `read` an extension (A) or by expanding the text before `read` (B).
`build-hoot.sh` makes both runners from `hoot/runner.scm`, unchanged, with `sed` and `cat`; the
generated sources are `build/runner-*.scm`.

Control [M]: the site's runner, given `pruebas/bordes.scm`, answers
`error de sintaxis: read: Unknown # object: "#p"`.

### A. `read-hash-extend` in Hoot's reader

`hoot/Dockerfile` derives an image from the course's Hoot and patches the installed
`lib/hoot/read.scm` (which `hoot compile` compiles on every build); `hoot/read-hash-extend.diff`
is the resulting diff, 16 added lines:

- `(hoot read)` exports `read-hash-extend`;
- `(read-hash-extend char proc)` adds `(char . proc)` to an association list;
- `read-sharp`'s `else` branch calls `(proc char port)` for a registered character, before
  raising `Unknown # object`. Unlike Guile, an extension cannot override a built-in `#` syntax.

The runner (`build/runner-read-hash-extend.scm`) adds `(hoot read)` to its `use-modules`, the
parser, and `hoot/glue-read-hash-extend.scm`: `(read-hash-extend #\p lectura-de-prolog)`. For the
experiment the glue also puts `read-hash-extend` in the student's environment.

Results [M]:

- Version 2's 8 tests and version 1's 24 pass; `pruebas/bordes.scm` gives
  `(#\p "#prolog{ no } es Prolog" #prolog{)` and `(antes ((p ?x (a . ?y))) despues)`: a `#\p`, a
  string, comments and `|#prolog{|` are left alone, and a Prolog block inside a quasiquote is read.
- **Under `(hoot eval)`, a block can extend the reader itself:** `pruebas/extension-en-eval.scm`
  registers `#h` in its first form, and its second form, `#h(1 2)`, reads as
  `(quote (hola (1 2)))` and gives `(hola (1 2))`. It works because the runner reads one form,
  evaluates it, and only then reads the next.
- Reading is form by form, so in `(define bien 1) (define mal #prolog{ p(X) :- q(X) })` the first
  form runs and the second reports `error de sintaxis: prolog: se esperaba: "." "}"`.
- `runner.wasm` grows from 5 606 570 to 5 640 411 bytes (+34 KB).

Costs [I]: the table of extensions lives in Hoot's reader for the life of the runner instance, so
an extension a student registers stays for every later block on the page (each run's fresh
environment does not reset it); a production version would not offer `read-hash-extend` to
students, or would clear the table at each run. And the patch is a feature, not a fix: it adds a
14th commit to the author's copy of Hoot, to carry over at every Hoot upgrade, beside the
checklist test that would guard it.

### B. Hoot unchanged: the runner expands the text

The runner (`build/runner-preprocess.scm`) is `hoot/runner.scm` with its `run` renamed
`run-without-prolog`, the parser, and `hoot/glue-preprocess.scm` (about 70 lines). The new `run`
first calls `expand-prolog-blocks`, which copies the block's text and, at each `#p` outside
strings, `|symbols|`, `;` and `#| |#` comments and character literals (`#\p`), calls the same
`lectura-de-prolog` on the same port and writes `(quote items)` in its place, followed by as many
newlines as the Prolog text held (`port-line`), so later lines keep their numbers. Hoot's `read`
then sees plain Scheme.

Results [M]:

- Version 2's 8 tests, version 1's 24 and `pruebas/bordes.scm` pass, with the same values as A.
- The whole block is expanded before any form runs, so a syntax error in the Prolog text stops it
  before its first form: `(define bien 1) (define mal #prolog{ p(X) :- q(X) })` reports only
  `error de sintaxis: prolog: se esperaba: "." "}"`. This is the one difference a student can see
  from A.
- Only the course's `#prolog{` exists; a block cannot add read macros of its own.
- `runner.wasm` grows to 5 656 949 bytes (+50 KB).

Costs [I]: `expand-prolog-blocks` knows a little of Scheme's lexical syntax (strings, comments,
characters, `|symbols|`). A `#prolog{` inside a `#;` datum comment is expanded too, which is
harmless. The data goes through `write` and back through `read`, which is exact for what the
parser produces (symbols, integers, lists).

### C. Ahead-of-time compilation

`hoot/compile-with-extension.scm` loads the parser into the host Guile, calls Guile's own
`(read-hash-extend #\p lectura-de-prolog)` and then Hoot's `compile-file` on `hoot/compilado.scm`
(version 1 plus a `#prolog{ ... }` family). Results [M]:

- Without the extension (the control), compilation fails in the host reader:
  `build/compilado.scm:247:5: Unknown # object: "#p"`.
- With it, the program compiles in 8 s and returns `(((?q . ana)))` in 31 ms.

So ahead-of-time compilation can read `#prolog{`, but only in the author's build; a student's
block is never compiled this way. C is a fact about Hoot, not a way for Part IV.

### Racket 9.0

`racket/lector.rkt` includes the shared parser and offers it two ways:

- **A readtable:** `(make-readtable (current-readtable) #\p 'dispatch-macro macro-prolog)`, where
  `macro-prolog` takes Racket's 2 or 6 arguments and calls `lectura-de-prolog` with the
  character and the port. With `(parameterize ([current-readtable tabla-prolog]) (read port))`,
  `(define f #prolog{ p(X) :- q(X, _). ?- p(A). })` reads as
  `(define f '(((p ?x) (q ?x ?_)) (?- (p ?a))))`, nested in a list, and the next datum is read
  normally [M, `racket/pruebas-sintaxis.rkt`].
- **A `#lang reader`:** a file that starts with `#lang reader "lector.rkt"` is read case folded,
  as `plt-r5rs` reads, with that readtable, and becomes
  `(module programa-prolog r5rs <forms of prolog.scm> <forms of the file>)`: version 1 runs
  unchanged in Racket's R5RS, and only the reading is Racket's. Version 2's tests pass that way
  [M, `racket/programa-v2.sh`].

Results [M]: parser 12/12 and readtable 2/2 (`racket/pruebas-sintaxis.rkt`); version 2 8/8. The
dispatch on `#p` shadows Racket's `#px"..."` and `#pr` regexp literals inside such a file, which
R5RS code does not use.

On the site, a Racket version would be shown like 6.7's `#lang lazy` example: a non-runnable
block in a «Esto no es R5RS» box, with the file tested by `make unit-racket`.

## Measurements

| What | Hoot (site runner, Node 24) | Racket 9.0 R5RS |
|---|---|---|
| Load `runner.wasm` / course library | 500–560 ms / 55–60 ms [M] | — |
| Process start, `prolog.scm` loaded | — | 210–300 ms [M] |
| Version 1's 24 tests (one block) | 110–140 ms [M] | 20–30 ms over the start [M] |
| Parser's 12 tests from strings | 106 ms [M] | — |
| Benchmark `pruebas/medida.scm`: naive reverse of 30 elements ×20 (about 10 000 resolution steps) and the 201 splits of a 200-element list | 6.3–6.5 s [M] | about 0.40 s over the start [M] |
| The same benchmark compiled ahead of time by Hoot (`dist/compiled/medida.wasm`) | 0.86–0.89 s [M] | — |
| Version 2's 8 tests (one block, six Prolog programs read) | B: 85–113 ms; A: 58–74 ms [M] | under the process start [M] |
| Version 1's 24 tests in the spike's runners | B: 134–164 ms; A: 104–135 ms [M] | — |
| Build one runner (`hoot compile`) | B: 39 s; A: 45 s [M] | — |

The classroom-sized examples run in about a tenth of a second in the browser's runtime, with
either mechanism. The benchmark shows Hoot's evaluator (an interpreter under `(hoot eval)`) about
15 times slower than Racket, and about 7 times slower than the same code compiled by Hoot; a large
Prolog program, or a slow machine, would feel it. Expanding the text (B) costs a few
milliseconds more than reading through the extension (A); the runs vary by about as much.

## Found on the way: the course's Hoot image cannot be rebuilt

`docker build hoot` fails today [M]. The base image is pinned by digest, but `apt-get` installs
what Debian sid has now: Guile **3.0.12** (the Dockerfile's comment names 3.0.11), and Hoot
0.9.0's own build fails with it while compiling `repl/repl.wasm`:

```text
hoot/backend.scm:2045:13: In procedure node-within:
unexpected primcall neg #f (10587)
make[1]: *** [Makefile:1793: repl/repl.wasm] Error 1
```

The base image records the snapshot it was made from
(`/etc/apt/sources.list.d/debian.sources`: `# http://snapshot.debian.org/archive/debian/20261123T000000Z`);
pointing `apt` there makes the build reproducible: that image builds, has Guile 3.0.11, and
reproduces `docs/public/hoot/` byte for byte [M] («How to build and run»). `docs/public/hoot/`
is unaffected (it is versioned with its hashes, and CI only runs `make hoot-check`), but
`make hoot` fails today on any machine that does not already have the image. The fix belongs in `hoot/Dockerfile` (the same
`sed` of the sources before `apt-get update`); this spike only reports it.

## Recommendation for Part IV

1. **Version 1 as it is:** `prolog.scm` runs unchanged in the site's runner and in Racket's R5RS,
   so its blocks are ordinary runnable blocks and `make racket` can compare them. Part IV writes
   it step by step (unification, renaming, the two continuations, the stream of answers).
2. **Version 2 through mechanism B, in the site's runner.** It runs in the browser, leaves Hoot as
   it is (no feature commit to carry across Hoot upgrades, in the spirit of building on a
   dependency rather than changing it), and the student sees the same thing as with A:
   `#prolog{ ... }` reads as `(quote items)`. What B cannot do, a block defining its own read
   macro, Part IV does not need: the read macro is the course's, and its parser is ordinary Scheme
   the student can read and call on a string (`programa-de-texto`), which works in today's runner
   with no change at all.
3. **Choose A instead** only if Part IV is to have students write read macros themselves (Guile's
   `read-hash-extend` API, form-by-form reading); then add the reset of the extension table per
   run, and the patch as a 14th commit on `fix/course-patches` with a checklist test.
4. **Racket:** keep `racket/lector.rkt`'s readtable for `make racket`, so the comparison tool
   reads Part IV's Prolog blocks too; the `#lang reader` is only needed if a page shows a Racket
   file, like 6.7's `#lang lazy`.

What wiring B needs in the course [I] (not done here):

- `hoot/runner.scm`: the parser (for example `hoot/prolog-sintaxis.scm`, concatenated or
  included) and `expand-prolog-blocks` before `eval-source`; `make hoot`; `hoot/hoot.lock.json`;
  a checklist test in `tests/hoot/runner-checklist.hoot.test.ts`.
- `racket/runner.rkt`: read with the readtable, so `make racket` agrees.
- `src/core/sexp/reader.ts`, which splits files into forms for the course's checks, reads
  `#prolog{` as an atom and the Prolog text as Scheme: it needs a `#prolog{ ... }` case that skips
  to the matching `}` (the TypeScript side never has to parse Prolog).
- `hoot/Dockerfile` first, so that `make hoot` builds at all («Found on the way»).

## Open questions for the author (defaults taken)

1. **Mechanism for version 2:** B (runner expands the text, Hoot unchanged), or A (Hoot patch,
   real `read-hash-extend`)? *Default: B.*
2. **Surface:** `#prolog{ ... }` reading as data, `(quote items)`, that the student passes to
   `respuestas` or `resultados`; or a form that runs the queries itself? *Default: data.*
3. **Case:** names folded to lowercase (`X` → `?x`, `fooBar` → `foobar`), with two spellings that
   differ only in case reported as an error. Prolog keeps case in atoms. *Default: fold, so that
   version 2 gives exactly what an R5RS reader makes of version 1's text.*
4. **Terms as plain S-expressions:** `f(a)` and `[f, a]` are the same datum. Keep it (simple, as
   SICP 4.4), or tag compound terms? *Default: keep.*
5. **Answers:** association lists `((?q . ana))`; an unbound variable in an answer shows a renamed
   name such as `?l.1`. Instantiated queries instead? *Default: association lists.*
6. **Built-ins:** only `=`. Add `\=` (cheap) or arithmetic (`is`, comparisons) in a later
   section? Cut? *Default: none in the first version; cut and negation as later steps.*
7. **Names** a student sees: `respuestas`, `primeras-respuestas`, `resultados`, `unificacion`,
   `renombrada`, `demostracion`, `instanciado`, `programa-de-texto`. *Default: as here.*
8. **The Hoot image:** fix `hoot/Dockerfile` with the Debian snapshot of its base image
   (20261123T000000Z)? *Default: yes, in its own `fix/` branch; this spike changes nothing
   outside `spikes/prolog/`.*
