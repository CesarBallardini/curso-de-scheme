// make racket's service over the in-memory MiniScheme: one copy plays Hoot,
// another plays Racket with some of its values rewritten.

import { describe, expect, it } from "vitest";
import { compareImplementations, type Implementations } from "../../src/application/compare-implementations.ts";
import { valueText } from "../../src/core/deviations/difference.ts";
import type { DeviationRule } from "../../src/core/deviations/rules.ts";
import { isPassing, type CheckReport } from "../../src/core/report.ts";
import type { Evaluation } from "../../src/core/results/evaluation.ts";
import type { EvaluateOptions, SchemeEvaluator } from "../../src/ports/scheme-evaluator.ts";
import { MemorySources } from "../support/memory-sources.ts";
import { MiniScheme } from "../support/mini-scheme.ts";

/** MiniScheme with `rewrite` applied to every written value and output, unless `answer` gives the evaluation. */
function scheme(
  rewrite: (text: string) => string = (t) => t,
  answer?: (source: string) => Evaluation | null,
): SchemeEvaluator {
  const mini = new MiniScheme();
  return {
    async evaluate(source: string, options?: EvaluateOptions): Promise<Evaluation> {
      const given = answer?.(source);
      if (given !== undefined && given !== null) return given;
      const evaluation = await mini.evaluate(source, options);
      if (evaluation.status === "interrupted") return evaluation;
      const forms = evaluation.forms.map((f) => ({ values: f.values.map(rewrite), output: rewrite(f.output) }));
      return evaluation.status === "ok" ? { status: "ok", forms } : { ...evaluation, forms };
    },
  };
}

/** Racket writes 25 as 25.0 here: a deviation of the kind "cinco". */
const inexact = (text: string): string => text.replace(/\b25\b/g, "25.0");
const RULES: DeviationRule[] = [{ clave: "cinco", matches: (d) => valueText(d.racket) === "25.0" }];
const REGISTRY = (ids: string): string =>
  `| Clave | Forma | Racket R5RS | Hoot 0.9.0 | R5RS | Dónde |\n|---|---|---|---|---|---|\n| \`cinco\` | \`(* 5 5)\` | \`25.0\` | \`25\` | 6.2 | ${ids} |\n`;
const EXERCISE =
  '; fuentes: X\n;;; propuesto\n(define (cuadrado n) ...)\n;;; solucion\n(define (cuadrado n) (* n n))\n;;; alternativa otra\n(define (cuadrado n) (* n n))\n;;; pruebas\n(probar "a" (cuadrado 5) 25)\n(probar "b" (cuadrado 2) 4)\n(probar "c" (cuadrado 0) 0)\n';
const TABLES =
  "; fuentes: X\n;;; contexto\n(define x 5)\n;;; predecir\n(define y (* x x))\ny ; ⇒ 25\n(+ x 1) ; ⇒ 6\n;;; escribir\n; ? Veinticinco.\n(* x 5)\n";

function problems(report: CheckReport): Record<string, readonly string[]> {
  return Object.fromEntries(report.sections.filter((s) => s.problems.length > 0).map((s) => [s.label, s.problems]));
}

function notes(report: CheckReport): Record<string, readonly string[]> {
  return Object.fromEntries(report.sections.filter((s) => s.notes.length > 0).map((s) => [s.label, s.notes]));
}

const run = (files: Record<string, string>, implementations: Implementations, filter?: string): Promise<CheckReport> =>
  compareImplementations(new MemorySources(files), implementations, filter, {
    rules: RULES,
    options: { timeoutMs: 50 },
    predictOptions: { timeoutMs: 50 },
  });

const differing = { hoot: scheme(), racket: scheme(inexact) };

describe("compareImplementations", () => {
  it("passes when both implementations agree everywhere", async () => {
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY(""),
        "ejemplos/capitulo-01/1-1-a.scm": "(* 5 5) ; ⇒ 25\n(define (f) 1)\nf ; ⇒ #<procedure>\n(car 1) ; ⇒ error\n",
        "ejercicios/capitulo-01/1-1-01-cuadrado.scm": EXERCISE,
        "ejercicios/capitulo-01/1-1-02-tablas.scm": TABLES,
      },
      { hoot: scheme(), racket: scheme() },
    );
    expect(problems(report)).toEqual({});
    expect(report.summary).toBe("racket: 1 example files, 2 exercise files, 0 known deviations, 0 problems");
  });

  it("reports what Racket gives differently: example forms, tests of each solution, predecir and escribir rows", async () => {
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY(""),
        "ejemplos/capitulo-01/1-1-a.scm": "(* 5 5) ; ⇒ 25\n(+ 1 1) ; ⇒ 2\n(* 5 5)\n",
        "ejercicios/capitulo-01/1-1-01-cuadrado.scm": EXERCISE,
        "ejercicios/capitulo-01/1-1-02-tablas.scm": TABLES,
      },
      differing,
    );
    const unlisted = (id: string): string =>
      `: a known kind (cinco) in a file its row does not list: add \`${id}\` to «Dónde» of the row cinco of plan/desvios-r5rs.md`;
    expect(problems(report)).toEqual({
      "ejemplos/capitulo-01/1-1-a.scm": [`line 1: (* 5 5): Hoot ⇒ 25, Racket ⇒ 25.0${unlisted("1-1-a")}`],
      "ejercicios/capitulo-01/1-1-01-cuadrado.scm": [
        `line 9 (solucion): (probar "a" (cuadrado 5) 25): Hoot ⇒ passes with 25, Racket ⇒ passes with 25.0${unlisted("1-1-01")}`,
        `line 9 (alternativa otra): (probar "a" (cuadrado 5) 25): Hoot ⇒ passes with 25, Racket ⇒ passes with 25.0${unlisted("1-1-01")}`,
      ],
      "ejercicios/capitulo-01/1-1-02-tablas.scm": [
        `line 6: y: Hoot ⇒ 25, Racket ⇒ 25.0${unlisted("1-1-02")}`,
        `line 10: (* x 5): Hoot ⇒ 25, Racket ⇒ 25.0${unlisted("1-1-02")}`,
      ],
    });
    expect(isPassing(report)).toBe(false);
  });

  it("keeps the known deviations as notes, and counts them", async () => {
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY("`1-1-a`"),
        "ejemplos/capitulo-01/1-1-a.scm": "(* 5 5) ; ⇒ 25\n",
      },
      differing,
    );
    expect(problems(report)).toEqual({});
    expect(notes(report)).toEqual({
      "ejemplos/capitulo-01/1-1-a.scm": ["line 1: (* 5 5): Hoot ⇒ 25, Racket ⇒ 25.0 [cinco]"],
    });
    expect(report.summary).toBe("racket: 1 example files, 0 exercise files, 1 known deviations, 0 problems");
  });

  it("gives the row to add for a new deviation, an error in one only included", async () => {
    const racket = scheme(undefined, (source) =>
      source.endsWith("(car 1)") ? { status: "ok", forms: [{ values: ["1"], output: "" }] } : null,
    );
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY(""),
        "ejemplos/capitulo-01/1-1-a.scm": "(car 1) ; ⇒ error\n",
      },
      { hoot: scheme(), racket },
    );
    expect(problems(report)).toEqual({
      "ejemplos/capitulo-01/1-1-a.scm": [
        "line 1: (car 1): Hoot ⇒ error, Racket ⇒ 1: a new deviation; add a row to plan/desvios-r5rs.md and a rule to " +
          "src/core/deviations/rules.ts: | `?` | `(car 1)` | `1` | `error` | ?: completar la sección del informe | `1-1-a` |",
      ],
    });
  });

  it("compares a run that does not end as no-termina, and tells a stopped or missing implementation", async () => {
    const unavailable = scheme(undefined, () => ({
      status: "interrupted",
      reason: "unavailable",
      detail: "no racket",
    }));
    const files = {
      "plan/desvios-r5rs.md": REGISTRY(""),
      "ejemplos/capitulo-01/1-1-a.scm": "(car 1) ; ⇒ error\n(let loop () (loop)) ; ⇒ 1\n",
      "ejercicios/capitulo-01/1-1-01-cuadrado.scm": EXERCISE,
      "ejercicios/capitulo-01/1-1-02-tablas.scm": TABLES,
    };
    expect(problems(await run(files, { hoot: scheme(), racket: scheme() }))).toEqual({});
    const report = await run(files, { hoot: scheme(), racket: unavailable });
    const missing = "No se pudo cargar Scheme en este navegador: no racket";
    const row = (form: string, hoot: string): string =>
      `: a new deviation; add a row to plan/desvios-r5rs.md and a rule to src/core/deviations/rules.ts: ` +
      `| \`?\` | \`${form}\` | \`(not run)\` | \`${hoot}\` | ?: completar la sección del informe | \`1-1-a\` |`;
    const found = problems(report);
    expect(found["ejemplos/capitulo-01/1-1-a.scm"]).toEqual([
      `the example: Racket: ${missing}`,
      `line 1: Racket: ${missing}`,
      `line 2: (let loop () (loop)): Hoot ⇒ no-termina, Racket ⇒ (not run)${row("(let loop () (loop))", "no-termina")}`,
      `line 1: (car 1): Hoot ⇒ error, Racket ⇒ (not run)${row("(car 1)", "error")}`,
    ]);
    expect(found["ejercicios/capitulo-01/1-1-01-cuadrado.scm"]?.slice(0, 1)).toEqual([`solucion: Racket: ${missing}`]);
    expect(found["ejercicios/capitulo-01/1-1-01-cuadrado.scm"]).toContain(`alternativa otra: Racket: ${missing}`);
    expect(found["ejercicios/capitulo-01/1-1-01-cuadrado.scm"]).toHaveLength(2 + 6);
    expect(found["ejercicios/capitulo-01/1-1-02-tablas.scm"]).toEqual(
      [5, 6, 7, 10].map((line) => `line ${String(line)}: Racket: ${missing}`),
    );
  });

  it("stops at a context that fails in one implementation only, and leaves one that fails in both to make ejercicios", async () => {
    const racket = scheme(undefined, (source) =>
      source.startsWith("(define x 5)") ? { status: "error", forms: [], output: "", message: "malo" } : null,
    );
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY(""),
        "ejercicios/capitulo-01/1-1-02-tablas.scm": TABLES,
        "ejercicios/capitulo-01/1-1-03-roto.scm": "; fuentes: X\n;;; contexto\n(car 1)\n;;; predecir\n1 ; ⇒ 1\n",
      },
      { hoot: scheme(), racket },
    );
    expect(problems(report)).toEqual({
      "ejercicios/capitulo-01/1-1-02-tablas.scm": ["line 5: Racket: ;;; contexto: error: malo"],
    });
  });
  it("stops the escribir rows at a context that fails in one implementation only", async () => {
    const racket = scheme(undefined, (source) =>
      source.startsWith("(define x 5)") ? { status: "error", forms: [], output: "", message: "malo" } : null,
    );
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY(""),
        "ejercicios/capitulo-01/1-1-02-escribir.scm":
          "; fuentes: X\n;;; contexto\n(define x 5)\n;;; escribir\n; ? Seis.\n(+ x 1)\n; ? Siete.\n(+ x 2)\n",
      },
      { hoot: scheme(), racket },
    );
    expect(problems(report)).toEqual({
      "ejercicios/capitulo-01/1-1-02-escribir.scm": ["line 6: Racket: ;;; contexto: error: malo"],
    });
  });

  it("reports a file that does not read", async () => {
    const report = await run(
      {
        "plan/desvios-r5rs.md": REGISTRY(""),
        "ejemplos/capitulo-01/1-1-a.scm": "(+ 1\n",
        "ejercicios/capitulo-01/1-1-01-x.scm": "sin secciones\n",
      },
      { hoot: scheme(), racket: scheme() },
    );
    expect(Object.keys(problems(report))).toEqual([
      "ejemplos/capitulo-01/1-1-a.scm",
      "ejercicios/capitulo-01/1-1-01-x.scm",
    ]);
  });

  it("checks the registry: missing, malformed, or without the row of a rule", async () => {
    const missing = await run({}, { hoot: scheme(), racket: scheme() });
    expect(problems(missing)).toEqual({ "plan/desvios-r5rs.md": ["plan/desvios-r5rs.md is missing"] });
    const empty = await run({ "plan/desvios-r5rs.md": "# Nada\n" }, { hoot: scheme(), racket: scheme() });
    expect(problems(empty)).toEqual({
      "plan/desvios-r5rs.md": [
        "plan/desvios-r5rs.md: no table with the columns Clave and Dónde",
        "the rule cinco has no row in plan/desvios-r5rs.md",
      ],
    });
  });

  it("compares only the files whose path contains the filter, with the real rules by default", async () => {
    const files = new MemorySources({
      "plan/desvios-r5rs.md": "# Nada\n",
      "ejemplos/capitulo-01/1-1-a.scm": "1 ; ⇒ 1\n",
      "ejemplos/capitulo-02/2-1-a.scm": "1 ; ⇒ 1\n",
    });
    const report = await compareImplementations(files, { hoot: scheme(), racket: scheme() }, "capitulo-02");
    expect(report.sections.map((s) => s.label)).toEqual(["plan/desvios-r5rs.md", "ejemplos/capitulo-02/2-1-a.scm"]);
    expect(report.sections[0]?.problems).toContain("the rule sqrt-exacta has no row in plan/desvios-r5rs.md");
  });
});
