// The services of «predecir el valor» over the in-memory MiniScheme.

import { describe, expect, it } from "vitest";
import { checkPredictTables, judgeAnswer, PREDICT_TIMEOUT_MS, runAt, runRow } from "../../src/application/predict.ts";
import { runExercises } from "../../src/application/run-exercises.ts";
import { HINTS, readAnswer } from "../../src/core/predict/answer.ts";
import { parseCourseExercise } from "../../src/core/predict/course-exercise.ts";
import type { PredictFile } from "../../src/core/predict/predict-file.ts";
import type { Session } from "../../src/core/predict/view.ts";
import { isPassing } from "../../src/core/report.ts";
import { MiniScheme } from "../support/mini-scheme.ts";
import { MemorySources } from "../support/memory-sources.ts";

function tables(body: string): PredictFile {
  const file = parseCourseExercise(`; fuentes: X\n${body}`, "f.scm").tablas;
  if (file === null) throw new Error("no tables");
  return file;
}

const SESSION: Session = {
  contexto: "(define base 8)\n",
  rows: [
    { source: "(define alto (+ base 4))", definicion: true },
    { source: "(define roto (car 5))", definicion: true },
    { source: "(+ base alto)", definicion: false },
    { source: "roto", definicion: false },
    { source: "(define (doble n) (* 2 n))", definicion: true },
    { source: "doble", definicion: false },
    { source: "(let loop () (loop))", definicion: false },
    { source: "(delay (+ base alto))", definicion: false },
  ],
};

describe("runRow", () => {
  it("runs the context, the definitions before the row, and the row", async () => {
    const scheme = new MiniScheme();
    expect(await runRow(scheme, SESSION, 2)).toEqual({ kind: "outcome", outcome: { kind: "value", written: "20" } });
    // The failing definition is dropped and the row runs again without it.
    expect(scheme.sources).toEqual([
      "(define base 8)\n\n(define alto (+ base 4))\n(define roto (car 5))\n(+ base alto)",
      "(define base 8)\n\n(define alto (+ base 4))\n(+ base alto)",
    ]);
  });

  it("gives the row's own error, a procedure, a promise, no value and a run that does not end", async () => {
    const scheme = new MiniScheme();
    expect(await runRow(scheme, SESSION, 3)).toEqual({
      kind: "outcome",
      outcome: { kind: "error", message: "variable no definida: roto" },
    });
    expect(await runRow(scheme, SESSION, 5)).toEqual({ kind: "outcome", outcome: { kind: "procedimiento" } });
    expect(await runRow(scheme, SESSION, 7)).toEqual({ kind: "outcome", outcome: { kind: "promesa" } });
    expect(await runRow(scheme, SESSION, 0)).toEqual({ kind: "outcome", outcome: { kind: "nada" } });
    expect(await runRow(scheme, SESSION, 6, { timeoutMs: 10 })).toEqual({
      kind: "outcome",
      outcome: { kind: "no-termina" },
    });
  });

  it("reports a context that fails or does not read, a stopped run and a row out of range", async () => {
    const scheme = new MiniScheme();
    expect(await runRow(scheme, { contexto: "(car 1)", rows: [{ source: "1", definicion: false }] }, 0)).toEqual({
      kind: "context-error",
      message: "car: argumento de tipo incorrecto (se esperaba pair): 1",
    });
    expect(await runRow(scheme, { contexto: "(car", rows: [{ source: "1", definicion: false }] }, 0)).toEqual({
      kind: "context-error",
      message: "the context does not read",
    });
    const running = runRow(scheme, { contexto: "", rows: [{ source: "(let loop () (loop))", definicion: false }] }, 0);
    scheme.stop();
    expect(await running).toEqual({ kind: "interrupted", message: "Ejecución detenida." });
    await expect(runRow(scheme, SESSION, 8)).rejects.toThrow("no row 8 in the session");
  });
});

describe("runAt", () => {
  it("runs an expression after the context and the definitions before its place", async () => {
    const scheme = new MiniScheme();
    expect(await runAt(scheme, SESSION, 2, "(* alto 2)")).toEqual({
      kind: "outcome",
      outcome: { kind: "value", written: "24" },
    });
    expect(await runAt(scheme, SESSION, 0, "alto")).toEqual({
      kind: "outcome",
      outcome: { kind: "error", message: "variable no definida: alto" },
    });
  });
});

describe("judgeAnswer", () => {
  const twelve = { kind: "value", written: "12" } as const;

  it("has the evaluator write a datum answer back before comparing", async () => {
    const scheme = new MiniScheme();
    expect(await judgeAnswer(scheme, twelve, readAnswer("12"))).toEqual({ correct: true, exact: true });
    expect(scheme.sources).toEqual(["(quote\n12\n)"]);
    expect(await judgeAnswer(scheme, twelve, readAnswer("13"))).toEqual({ correct: false, hint: null });
  });

  it("judges a word without running anything", async () => {
    const scheme = new MiniScheme();
    expect(await judgeAnswer(scheme, { kind: "nada" }, readAnswer("nada"))).toEqual({ correct: true, exact: true });
    expect(await judgeAnswer(scheme, { kind: "promesa" }, readAnswer("promesa"))).toEqual({
      correct: true,
      exact: true,
    });
    expect(await judgeAnswer(scheme, { kind: "promesa" }, readAnswer("procedimiento"))).toEqual({
      correct: false,
      hint: null,
    });
    expect(await judgeAnswer(scheme, { kind: "promesa" }, readAnswer("#<promise>"))).toEqual({
      correct: false,
      hint: HINTS.promise,
    });
    expect(scheme.sources).toEqual([]);
  });

  it("accepts a renamed term only when the table is marked ; comparar: alfa", async () => {
    const scheme = new MiniScheme();
    const term = { kind: "value", written: "(λ x (x y))" } as const;
    expect(await judgeAnswer(scheme, term, readAnswer("(λ z (z y))"), undefined, "alfa")).toEqual({
      correct: true,
      exact: false,
      upTo: "alfa",
    });
    expect(await judgeAnswer(scheme, term, readAnswer("(λ z (z y))"))).toEqual({ correct: false, hint: null });
    expect(scheme.sources).toEqual(["(quote\n(λ z (z y))\n)", "(quote\n(λ z (z y))\n)"]);
  });

  it("accepts a term with the same normal form when the table is marked ; comparar: beta", async () => {
    const term = { kind: "value", written: "(λ x (x y))" } as const;
    expect(await judgeAnswer(new MiniScheme(), term, readAnswer("((λ a a) (λ z (z y)))"), undefined, "beta")).toEqual({
      correct: true,
      exact: false,
      upTo: "beta",
    });
  });

  it("calls unreadable an answer the evaluator cannot read back", async () => {
    const scheme = new MiniScheme();
    expect(await judgeAnswer(scheme, twelve, { kind: "datum", text: "(1" })).toEqual({
      correct: false,
      hint: HINTS.unreadable,
    });
  });
});

describe("checkPredictTables", () => {
  it("passes when every value after ⇒ is what the page accepts", async () => {
    const file = tables(
      ";;; contexto\n(define x 2)\n;;; predecir\n(define y 3)\n(+ x y) ; ⇒ 5\ny ; ⇒ 3\nz ; ⇒ error\n(define w 1) ; ⇒ nada\n(delay z) ; ⇒ promesa\n",
    );
    expect(await checkPredictTables(new MiniScheme(), file)).toEqual({ problems: [], questions: 5 });
  });

  it("reports a wrong value, a wrong word, a failing step and an answer nobody can write", async () => {
    const file = tables(
      ";;; predecir\n(+ 1 1) ; ⇒ 3\n(car 1) ; ⇒ 1\n(define a (car 1))\n1 ; ⇒ #<procedure>\n(+ 1 1) ; ⇒ error\n(let loop () (loop)) ; ⇒ 1\n(delay 1) ; ⇒ procedimiento\n(delay 1) ; ⇒ #<promise>\n",
    );
    expect((await checkPredictTables(new MiniScheme(), file, { timeoutMs: 10 })).problems).toEqual([
      "line 3: expected ⇒ 3, obtained ⇒ 2",
      "line 4: expected ⇒ 1, obtained ⇒ error: car: argumento de tipo incorrecto (se esperaba pair): 1",
      "line 5: a step of the session fails: error: car: argumento de tipo incorrecto (se esperaba pair): 1",
      "line 6: ⇒ #<procedure> is not an answer a student can write",
      "line 7: expected ⇒ error, obtained ⇒ 2",
      "line 8: expected ⇒ 1, obtained ⇒ no-termina",
      "line 9: expected ⇒ procedimiento, obtained ⇒ promesa",
      "line 10: ⇒ #<promise> is not an answer a student can write",
    ]);
  });

  it("wants the value exactly as the interpreter writes it, also in a table marked ; comparar: alfa", async () => {
    const file = tables(";;; predecir\n; comparar: alfa\n'(λ x x) ; ⇒ (λ x x)\n'(λ x x) ; ⇒ (λ y y)\n");
    expect(await checkPredictTables(new MiniScheme(), file)).toEqual({
      problems: ["line 5: expected ⇒ (λ y y), obtained ⇒ (λ x x)"],
      questions: 2,
    });
  });

  it("reports a term with no normal form in a table marked ; comparar: beta", async () => {
    const omega = "((λ x (x x)) (λ x (x x)))";
    const file = tables(
      `;;; predecir\n; comparar: beta\n'(λ x x) ; ⇒ (λ x x)\n'${omega} ; ⇒ ${omega}\n'(a b c) ; ⇒ (a b c)\n` +
        `;;; escribir\n; comparar: beta\n; ? Omega\n'${omega}\n; ? I\n'(λ x x)\n` +
        `;;; predecir\n'${omega} ; ⇒ ${omega}\n`,
    );
    const limit = `; comparar: beta: ${omega} reaches no normal form within 1000 steps and 2000 nodes`;
    expect(await checkPredictTables(new MiniScheme(), file)).toEqual({
      problems: [`line 5: ${limit}`, `line 10: ${limit}`],
      questions: 6,
    });
  });

  it("stops at a failing context, and reports a stopped run", async () => {
    const failing = tables(";;; contexto\n(car 1)\n;;; predecir\n1 ; ⇒ 1\n2 ; ⇒ 2\n");
    expect(await checkPredictTables(new MiniScheme(), failing)).toEqual({
      problems: [";;; contexto: error: car: argumento de tipo incorrecto (se esperaba pair): 1"],
      questions: 2,
    });
    const scheme = new MiniScheme();
    const running = checkPredictTables(scheme, tables(";;; predecir\n(let loop () (loop)) ; ⇒ no-termina\n"));
    scheme.stop();
    expect((await running).problems).toEqual(["line 3: Ejecución detenida."]);
  });

  it("checks that the answer of every «escribir» row gives a value", async () => {
    const file = tables(
      ";;; contexto\n(define x 2)\n;;; predecir\n(define y 3)\ny ; ⇒ 3\n;;; escribir\n; ? a\n(+ x y)\n; ? b\nz\n; ? c\n(define w 1)\n",
    );
    expect(await checkPredictTables(new MiniScheme(), file)).toEqual({
      problems: [
        "line 11: the answer of ;;; escribir gives no value to compare: error: variable no definida: z",
        "line 13: the answer of ;;; escribir gives no value to compare: ningún valor (nada)",
      ],
      questions: 4,
    });
    const failing = tables(";;; contexto\n(car 1)\n;;; escribir\n; ? a\n1\n");
    expect((await checkPredictTables(new MiniScheme(), failing)).problems).toEqual([
      ";;; contexto: error: car: argumento de tipo incorrecto (se esperaba pair): 1",
    ]);
    const scheme = new MiniScheme();
    const running = checkPredictTables(scheme, tables(";;; escribir\n; ? a\n(let loop () (loop))\n"));
    scheme.stop();
    expect((await running).problems).toEqual(["line 4: Ejecución detenida."]);
  });

  it("gives a row the page's time limit by default", () => {
    expect(PREDICT_TIMEOUT_MS).toBe(5000);
  });
});

describe("runExercises with tables", () => {
  it("checks the code and the tables of a mixed file, and a file of tables only", async () => {
    const sources = new MemorySources({
      "ejercicios/capitulo-01/1-1-01-mixto.scm":
        '; fuentes: X\n;;; propuesto\n(define (f) ...)\n;;; solucion\n(define (f) 1)\n;;; pruebas\n(probar "a" (f) 1)\n(probar "b" (f) 1)\n(probar "c" (f) 1)\n;;; predecir\n(+ 1 1) ; ⇒ 3\n',
      "ejercicios/capitulo-01/1-1-02-tabla.scm": "; fuentes: X\n;;; predecir\n(+ 1 1) ; ⇒ 2\n",
      "ejercicios/capitulo-01/1-1-03-roto.scm": "; fuentes: X\n;;; predecir\n(+ 1 1) ; ⇒\n",
    });
    const report = await runExercises(sources, new MiniScheme());
    expect(isPassing(report)).toBe(false);
    expect(report.sections.map((s) => [s.label, s.problems, s.notes])).toEqual([
      ["ejercicios/capitulo-01/1-1-01-mixto.scm", ["line 11: expected ⇒ 3, obtained ⇒ 2"], ["3 tests", "1 questions"]],
      ["ejercicios/capitulo-01/1-1-02-tabla.scm", [], ["1 questions"]],
      [
        "ejercicios/capitulo-01/1-1-03-roto.scm",
        ["ejercicios/capitulo-01/1-1-03-roto.scm: line 3: ; ⇒ without a value"],
        [],
      ],
    ]);
  });
});
