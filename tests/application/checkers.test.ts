// The checkers bite: every application service run over the fixture
// repository (tests/fixtures/repo) with the in-memory MiniScheme.

import { fileURLToPath } from "node:url";
import { describe, expect, it } from "vitest";
import { FileSystemRepository } from "../../src/adapters/fs/repository.ts";
import { checkCatalogue } from "../../src/application/check-catalogue.ts";
import { checkRules } from "../../src/application/check-rules.ts";
import { runExamples } from "../../src/application/run-examples.ts";
import { runExercises } from "../../src/application/run-exercises.ts";
import { PURITY_RULES } from "../../src/core/checks/purity-rules.ts";
import { R5RS_RULES } from "../../src/core/checks/r5rs.ts";
import { isPassing, type CheckReport } from "../../src/core/report.ts";
import { MiniScheme } from "../support/mini-scheme.ts";
import { MemorySources } from "../support/memory-sources.ts";

const repo = new FileSystemRepository(fileURLToPath(new URL("../fixtures/repo", import.meta.url)));

function problems(report: CheckReport): Record<string, readonly string[]> {
  return Object.fromEntries(report.sections.filter((s) => s.problems.length > 0).map((s) => [s.label, s.problems]));
}

describe("runExamples", () => {
  it("fails on a wrong ⇒, an unannounced error and an announced error that does not happen", async () => {
    const report = await runExamples(repo, new MiniScheme());
    expect(isPassing(report)).toBe(false);
    expect(problems(report)).toEqual({
      "ejemplos/capitulo-01/1-2-mal.scm": ["line 1: expected ⇒ 4, obtained ⇒ 3"],
      "ejemplos/capitulo-01/1-3-error-inesperado.scm": [
        expect.stringMatching(/^line 2: unexpected error: car: /) as unknown,
      ],
      "ejemplos/capitulo-01/1-4-no-falla.scm": ["line 1: expected ⇒ error, but it returned normally"],
    });
    expect(report.summary).toBe("ejemplos: 4 example files, 3 problems");
  });

  it("passes a file whose values and announced errors all hold", async () => {
    const report = await runExamples(repo, new MiniScheme(), "1-1-bien");
    expect(isPassing(report)).toBe(true);
    expect(report.sections[0]?.notes).toEqual(["4 expected values"]);
  });

  it("reports a value where none was produced, an earlier failure and an interruption", async () => {
    const sources = new MemorySources({
      "ejemplos/capitulo-01/1-1-a.scm": "(define x 1) ; ⇒ 1\n",
      "ejemplos/capitulo-01/1-2-b.scm": "indefinida\n(car '()) ; ⇒ error\n",
      "ejemplos/capitulo-01/1-3-c.scm": "(let loop () (loop)) ; ⇒ 1\n",
      "ejemplos/capitulo-01/1-4-d.scm": "(+ 1\n",
    });
    const report = await runExamples(sources, new MiniScheme(), undefined, { timeoutMs: 50 });
    expect(problems(report)).toEqual({
      "ejemplos/capitulo-01/1-1-a.scm": ["line 1: expected ⇒ 1, obtained ⇒ (no value)"],
      "ejemplos/capitulo-01/1-2-b.scm": [
        "line 1: unexpected error: variable no definida: indefinida",
        "line 2: expected ⇒ error, an earlier form failed: variable no definida: indefinida",
      ],
      "ejemplos/capitulo-01/1-3-c.scm": ["Ejecución detenida: superó 0.05 s (¿un ciclo infinito?)."],
      "ejemplos/capitulo-01/1-4-d.scm": ["line 1: unterminated list"],
    });
  });

  it("reports an announced error interrupted by a time limit", async () => {
    const sources = new MemorySources({ "ejemplos/capitulo-01/1-1-a.scm": "(let loop () (loop)) ; ⇒ error\n" });
    const report = await runExamples(sources, new MiniScheme(), undefined, { timeoutMs: 20 });
    expect(problems(report)).toEqual({
      "ejemplos/capitulo-01/1-1-a.scm": [
        "line 1: expected ⇒ error, Ejecución detenida: superó 0.02 s (¿un ciclo infinito?).",
      ],
    });
  });
});

describe("runExercises", () => {
  it("fails when a solution breaks a test, has fewer than 3 tests, or lacks a section", async () => {
    const report = await runExercises(repo, new MiniScheme());
    expect(problems(report)).toEqual({
      "ejercicios/capitulo-01/1-1-02-falla.scm": [
        "solucion: ✘ uno: se obtuvo 2, se esperaba 3",
        "solucion: ✘ dos: se obtuvo 4, se esperaba 6",
      ],
      "ejercicios/capitulo-01/1-1-03-pocas.scm": ["only 2 probar forms in ;;; pruebas (at least 3)"],
      "ejercicios/capitulo-01/1-1-04-sin-pruebas.scm": [
        "ejercicios/capitulo-01/1-1-04-sin-pruebas.scm: missing section ;;; pruebas",
      ],
      "ejercicios/capitulo-01/1-1-06-alternativas.scm": [
        "alternativa rota: ✘ uno: se obtuvo 3, se esperaba 2",
        "alternativa rota: ✘ dos: se obtuvo 6, se esperaba 4",
      ],
    });
    expect(isPassing(report)).toBe(false);
    const notes = (name: string): readonly string[] | undefined =>
      report.sections.find((s) => s.label.endsWith(name))?.notes;
    expect(notes("1-1-01-doble.scm")).toEqual(["3 tests"]);
    expect(notes("1-1-06-alternativas.scm")).toEqual(["3 tests", "alternatives: con-suma, rota, con-display"]);
  });

  it("passes an exercise whose solution and alternatives all pass, each in a fresh evaluation", async () => {
    const scheme = new MiniScheme();
    const report = await runExercises(
      new MemorySources({
        "ejercicios/capitulo-01/1-1-01-x.scm":
          '; fuentes: X\n;;; propuesto\n(define (f) ...)\n;;; solucion\n(define (f) 1)\n;;; alternativa a\n(define (f) (+ 0 1))\n;;; pruebas\n(probar "a" (f) 1)\n(probar "b" (f) 1)\n(probar "c" (f) 1)\n',
      }),
      scheme,
      "1-1-01",
    );
    expect(isPassing(report)).toBe(true);
    expect(report.sections[0]?.notes).toEqual(["3 tests", "alternatives: a"]);
    expect(scheme.sources).toEqual([
      '(define (f) 1)\n\n(probar "a" (f) 1)\n(probar "b" (f) 1)\n(probar "c" (f) 1)\n',
      '(define (f) (+ 0 1))\n\n(probar "a" (f) 1)\n(probar "b" (f) 1)\n(probar "c" (f) 1)\n',
    ]);
  });

  it("reports a malformed alternative like any other format error", async () => {
    const sources = new MemorySources({
      "ejercicios/capitulo-01/1-1-01-x.scm":
        "; fuentes: X\n;;; propuesto\n(f)\n;;; solucion\n(f)\n;;; alternativa\n(f)\n;;; pruebas\n",
    });
    expect(problems(await runExercises(sources, new MiniScheme()))).toEqual({
      "ejercicios/capitulo-01/1-1-01-x.scm": [
        "ejercicios/capitulo-01/1-1-01-x.scm: line 6: ;;; alternativa needs a name (e.g. ;;; alternativa con-plegar)",
      ],
    });
  });

  it("names the alternative that raises before its tests", async () => {
    const sources = new MemorySources({
      "ejercicios/capitulo-01/1-1-01-x.scm":
        '; fuentes: X\n;;; propuesto\n(define (f) ...)\n;;; solucion\n(define (f) 1)\n;;; alternativa mala\nindefinida\n;;; pruebas\n(probar "a" (f) 1)\n(probar "b" (f) 1)\n(probar "c" (f) 1)\n',
    });
    expect(problems(await runExercises(sources, new MiniScheme()))).toEqual({
      "ejercicios/capitulo-01/1-1-01-x.scm": [
        "alternativa mala: ✗ error: variable no definida: indefinida",
        "alternativa mala: ✘ 3 pruebas no llegaron a ejecutarse",
      ],
    });
  });

  it("reports a propuesto that does not read", async () => {
    const sources = new MemorySources({
      "ejercicios/capitulo-01/1-1-01-x.scm": "; fuentes: X\n;;; propuesto\n(define (f\n;;; solucion\n1\n;;; pruebas\n",
    });
    expect(problems(await runExercises(sources, new MiniScheme()))).toEqual({
      "ejercicios/capitulo-01/1-1-01-x.scm": ["line 1: unterminated list"],
    });
  });

  it("reports a solution that raises before its tests", async () => {
    const sources = new MemorySources({
      "ejercicios/capitulo-01/1-1-01-x.scm":
        '; fuentes: X\n;;; propuesto\n(define (f) ...)\n;;; solucion\nindefinida\n;;; pruebas\n(probar "a" 1 1)\n(probar "b" 1 1)\n(probar "c" 1 1)\n',
    });
    expect(problems(await runExercises(sources, new MiniScheme()))).toEqual({
      "ejercicios/capitulo-01/1-1-01-x.scm": [
        "solucion: ✗ error: variable no definida: indefinida",
        "solucion: ✘ 3 pruebas no llegaron a ejecutarse",
      ],
    });
  });
});

describe("checkRules", () => {
  const sources = { exercises: repo, examples: repo, pages: repo };

  it("checks exercise and example files and the scheme blocks of Part I pages, except contraejemplo blocks", () => {
    const report = checkRules("pureza", PURITY_RULES, sources);
    expect(report.sections.map((s) => s.label)).toEqual([
      "ejercicios/capitulo-01/1-1-01-doble.scm",
      "ejercicios/capitulo-01/1-1-02-falla.scm",
      "ejercicios/capitulo-01/1-1-03-pocas.scm",
      "ejercicios/capitulo-01/1-1-04-sin-pruebas.scm",
      "ejercicios/capitulo-01/1-1-06-alternativas.scm",
      "ejemplos/capitulo-01/1-1-bien.scm",
      "ejemplos/capitulo-01/1-2-mal.scm",
      "ejemplos/capitulo-01/1-3-error-inesperado.scm",
      "ejemplos/capitulo-01/1-4-no-falla.scm",
      "docs/parte-1/capitulo-01/index.md:10",
      "docs/parte-1/capitulo-01/index.md:21",
    ]);
    expect(problems(report)).toEqual({
      "ejercicios/capitulo-01/1-1-06-alternativas.scm": [
        expect.stringMatching(/^line 16: \[effect\] `display`/) as unknown,
      ],
      "docs/parte-1/capitulo-01/index.md:21": [expect.stringMatching(/^line 22: \[effect\] `display`/) as unknown],
    });
  });

  it("applies the R5RS rule the same way", () => {
    const report = checkRules("parte-1", R5RS_RULES, sources);
    expect(isPassing(report)).toBe(true);
    expect(report.summary).toBe("parte-1: 11 files and blocks, 0 problems");
  });

  it("restricts files and pages to a filter", () => {
    expect(checkRules("pureza", PURITY_RULES, sources, "1-2-mal").sections.map((s) => s.label)).toEqual([
      "ejemplos/capitulo-01/1-2-mal.scm",
    ]);
  });

  it("checks the files of chapters 1 to 10, the project chapters included, and ignores the rest", () => {
    const memory = new MemorySources({
      "ejemplos/capitulo-01/1-1-a.scm": "1",
      "ejemplos/capitulo-07/7-1-a.scm": "(set! x 1)",
      "ejemplos/capitulo-09/9-1-a.scm": "1",
      "ejemplos/capitulo-10/10-1-a.scm": "(display 1)",
      "ejemplos/capitulo-11/11-1-a.scm": "(set! x 1)",
      "ejemplos/capitulo-00/0-1-a.scm": "(set! x 1)",
      "ejemplos/capitulo-100/100-1-a.scm": "(set! x 1)",
      "ejemplos/otro-capitulo-01/1-1-a.scm": "(set! x 1)",
    });
    const report = checkRules("pureza", PURITY_RULES, { exercises: memory, examples: memory, pages: memory });
    expect(report.sections.map((s) => s.label)).toEqual([
      "ejemplos/capitulo-01/1-1-a.scm",
      "ejemplos/capitulo-07/7-1-a.scm",
      "ejemplos/capitulo-09/9-1-a.scm",
      "ejemplos/capitulo-10/10-1-a.scm",
    ]);
    expect(Object.keys(problems(report))).toEqual([
      "ejemplos/capitulo-07/7-1-a.scm",
      "ejemplos/capitulo-10/10-1-a.scm",
    ]);
  });

  it("checks every alternative of an exercise file, for purity and for R5RS", () => {
    const memory = new MemorySources({
      "ejercicios/capitulo-08/8-1-01-a.scm":
        '; fuentes: X\n;;; propuesto\n(define (f) ...)\n;;; solucion\n(define (f) 1)\n;;; alternativa otra\n(define (f) (vector-set! (vector 1) 0 1))\n;;; alternativa tercera\n(define (f) (string-map char-upcase "a"))\n;;; pruebas\n',
    });
    const sources = { exercises: memory, examples: memory, pages: memory };
    expect(problems(checkRules("pureza", PURITY_RULES, sources))).toEqual({
      "ejercicios/capitulo-08/8-1-01-a.scm": [expect.stringMatching(/^line 7: \[mutation\] `vector-set!`/) as unknown],
    });
    expect(problems(checkRules("parte-1", R5RS_RULES, sources))).toEqual({
      "ejercicios/capitulo-08/8-1-01-a.scm": [expect.stringMatching(/^line 9: \[r5rs\] `string-map`/) as unknown],
    });
  });

  it("rejects do, for-each, eval and macros in runnable code only, alternatives included", () => {
    const memory = new MemorySources({
      "ejercicios/capitulo-03/3-1-01-a.scm":
        "; fuentes: X\n;;; propuesto\n(define (f l) ...)\n;;; solucion\n(define (f l) (map car l))\n;;; alternativa con-do\n(define (f l) (do ((r l (cdr r))) ((null? r) l)))\n;;; pruebas\n",
      "docs/parte-1/capitulo-01/index.md": [
        "```scheme",
        "(for-each car '())",
        "```",
        "",
        "```scheme sin-ejecutar",
        "(eval '(* 6 7) (scheme-report-environment 5))",
        "```",
        "",
        "::: contraejemplo",
        "```scheme",
        "(define-syntax m (syntax-rules () ((_) 1)))",
        "```",
        ":::",
      ].join("\n"),
    });
    const report = checkRules("parte-1", R5RS_RULES, { exercises: memory, examples: memory, pages: memory });
    expect(report.sections.map((s) => s.label)).toEqual([
      "ejercicios/capitulo-03/3-1-01-a.scm",
      "docs/parte-1/capitulo-01/index.md:1",
      "docs/parte-1/capitulo-01/index.md:5",
    ]);
    expect(problems(report)).toEqual({
      "ejercicios/capitulo-03/3-1-01-a.scm": ["line 7: [excluded] `do` is not used in Part I; use a named `let`"],
      "docs/parte-1/capitulo-01/index.md:1": [
        "line 2: [excluded] `for-each` is not used in Part I; use `map`, without effects",
      ],
    });
  });

  it("still checks the purity of a block the site never runs", () => {
    const memory = new MemorySources({
      "docs/parte-1/capitulo-01/index.md": '```scheme sin-ejecutar\n(display (string-map char-upcase "a"))\n```\n',
    });
    const sources = { exercises: memory, examples: memory, pages: memory };
    expect(Object.values(problems(checkRules("pureza", PURITY_RULES, sources))).flat()).toHaveLength(1);
  });

  it("accepts undefined names in a block the site never runs, and rejects them in one it runs", () => {
    const outline = "(define (nombre parámetros) cuerpo)";
    const memory = new MemorySources({
      "docs/parte-1/capitulo-01/index.md": [
        "```scheme sin-ejecutar",
        outline,
        "```",
        "",
        "```scheme",
        outline,
        "```",
        "",
        "::: contraejemplo",
        "```scheme",
        "(set! indefinida (string-map char-upcase cuerpo))",
        "```",
        ":::",
      ].join("\n"),
    });
    const sources = { exercises: memory, examples: memory, pages: memory };
    const report = checkRules("parte-1", R5RS_RULES, sources);
    expect(report.sections.map((s) => s.label)).toEqual([
      "docs/parte-1/capitulo-01/index.md:1",
      "docs/parte-1/capitulo-01/index.md:5",
    ]);
    expect(problems(report)).toEqual({
      "docs/parte-1/capitulo-01/index.md:5": [
        "line 6: [r5rs] `cuerpo` is not R5RS, not defined here and not in the course library",
      ],
    });
    expect(problems(checkRules("pureza", PURITY_RULES, sources))).toEqual({});
  });
});

describe("checkCatalogue", () => {
  it("fails on a missing file, a file no page uses and an uncovered source id", () => {
    const report = checkCatalogue({ plan: repo, pages: repo, files: repo });
    expect(problems(report)).toEqual({
      "plan/catalogo-parte-1/capitulo-01.md": [
        "line 6 (1-1-02): no page uses ejercicios/capitulo-01/1-1-02-falla.scm (::: ejercicio, ::: predecir or ::: ejemplo 1-1-02)",
        "line 7 (1-1-09): ejercicios/capitulo-01/1-1-09-perdido.scm does not exist",
      ],
      "capitulo-01": [
        'source X-6 is in no catalogue row nor "fuera" table',
        'source L99-P02 is in no catalogue row nor "fuera" table',
      ],
    });
    const notes = Object.fromEntries(report.sections.map((s) => [s.label, s.notes]));
    expect(notes["capitulo-01"]).toEqual(["4 of 6 Part I source items in the catalogue"]);
    expect(notes["capitulo-02"]).toEqual([
      "0 of 1 Part I source items in the catalogue (no catalogue file yet: not enforced)",
    ]);
    expect(report.summary).toBe("catalogo: 1 catalogue files, 8 source items, 4 problems");
  });

  it("reports a row without a file and a file that is not an exercise or example", () => {
    const memory = new MemorySources({
      "plan/catalogo-parte-1/capitulo-01.md":
        "| id | rol | título | fuentes | archivo | dif. |\n|---|---|---|---|---|---|\n| 1-1-01 | ★ | a | X | — | 1 |\n| 1-1-02 | ★ | b | Y | `otro/archivo.txt` | 1 |\n",
      "otro/archivo.txt": "",
    });
    expect(problems(checkCatalogue({ plan: memory, pages: memory, files: memory }))).toEqual({
      "plan/catalogo-parte-1/capitulo-01.md": [
        "line 3 (1-1-01): no file",
        "line 4 (1-1-02): no page uses otro/archivo.txt (::: ejercicio, ::: predecir or ::: ejemplo ?)",
      ],
    });
  });

  it("counts a file as used by a page that shows only one of its alternatives", () => {
    const memory = new MemorySources({
      "plan/catalogo-parte-1/capitulo-07.md":
        "| id | rol | título | fuentes | archivo | dif. |\n|---|---|---|---|---|---|\n| 7-1-01 | ★ | a | X | `ejercicios/capitulo-07/7-1-01-a.scm` | 1 |\n",
      "ejercicios/capitulo-07/7-1-01-a.scm": "",
      "docs/parte-1/capitulo-07/soluciones.md": "::: solucion 7-1-01 con-plegar Con plegar\n:::\n",
    });
    const report = checkCatalogue({ plan: memory, pages: memory, files: memory });
    expect(problems(report)).toEqual({});
    expect(report.sections.map((s) => s.label)).toContain("capitulo-10");
  });
});
