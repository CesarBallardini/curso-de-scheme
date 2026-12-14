// «Predecir el valor» with the real runner.wasm: how Hoot writes the values
// and the answers the page compares, and the outcomes it gives.

import { afterAll, describe, expect, it } from "vitest";
import { createHootNodeEvaluator } from "../../src/adapters/hoot-node/evaluator.ts";
import { checkPredictTables, judgeAnswer, runAt, runRow } from "../../src/application/predict.ts";
import { compareValues, HINTS, readAnswer, type Outcome } from "../../src/core/predict/answer.ts";
import { parseCourseExercise } from "../../src/core/predict/course-exercise.ts";

const scheme = createHootNodeEvaluator();
afterAll(() => scheme.close());

async function outcome(source: string, contexto = ""): Promise<Outcome> {
  const result = await runRow(scheme, { contexto, rows: [{ source, definicion: false }] }, 0, { timeoutMs: 2000 });
  if (result.kind !== "outcome") throw new Error(JSON.stringify(result));
  return result.outcome;
}

async function verdict(source: string, answer: string): Promise<unknown> {
  return judgeAnswer(scheme, await outcome(source), readAnswer(answer));
}

describe("rows run by runner.wasm", () => {
  it("gives values, procedures, promises, no value, errors and runs that never end", async () => {
    expect(await outcome("(cons 1 '(2 3))")).toEqual({ kind: "value", written: "(1 2 3)" });
    expect(await outcome("car")).toEqual({ kind: "procedimiento" });
    expect(await outcome("(lambda (x) x)")).toEqual({ kind: "procedimiento" });
    expect(await outcome("(delay (car '()))")).toEqual({ kind: "promesa" });
    expect(await outcome("(let ((p (delay 1))) (force p) p)")).toEqual({ kind: "promesa" });
    // A promise inside a value is part of the value, written as Hoot writes it.
    expect(await outcome("(cons 1 (delay 2))")).toEqual({ kind: "value", written: "(1 . #<<promise>>)" });
    expect(await outcome("(define x 3)")).toEqual({ kind: "nada" });
    expect(await outcome("(car '())")).toMatchObject({ kind: "error" });
    expect(await outcome("(f 1)", "(define (f n) (f n))")).toEqual({ kind: "no-termina" });
    expect(await outcome("(f 1)", "(define (f n) (+ 1 (f n)))")).toEqual({ kind: "no-termina" });
  });

  it("compares answers as data written by Hoot", async () => {
    const right = { correct: true, exact: true };
    const wrong = { correct: false, hint: null };
    expect(await verdict("(/ 1 2)", "2/4")).toEqual(right);
    expect(await verdict("(/ 1.0 2)", ".5")).toEqual(right);
    expect(await verdict("(sqrt 49)", "7")).toEqual(wrong);
    expect(await verdict("(sqrt 49)", "7.0")).toEqual(right);
    expect(await verdict("(= 1 1)", "#T")).toEqual(right);
    expect(await verdict("'(1 . (2 3))", "(1 2 3)")).toEqual(right);
    expect(await verdict("''a", "'a")).toEqual(right);
    expect(await verdict("(string #\\a)", '"a"')).toEqual(right);
    expect(await verdict('(string-ref "ab" 0)', "#\\a")).toEqual(right);
    expect(await verdict("(/ 22.0 7)", "3.142857")).toEqual({ correct: true, exact: false });
    expect(await verdict("(+ 0.1 0.2)", "0.3")).toEqual(wrong);
    expect(await verdict("(list 1 2)", "'(1 2)")).toEqual({ correct: false, hint: HINTS.quote });
    expect(await verdict("(car '())", "'error")).toEqual({ correct: false, hint: HINTS.quotedWord });
    expect(await verdict("car", "procedimiento")).toEqual(right);
    expect(await verdict("(delay 1)", "promesa")).toEqual(right);
    expect(await verdict("(delay 1)", "procedimiento")).toEqual(wrong);
    expect(await verdict("(force (delay 1))", "promesa")).toEqual(wrong);
    expect(await verdict("(delay 1)", "#<promise>")).toEqual({ correct: false, hint: HINTS.promise });
    // A promise inside a value has no answer: Hoot cannot read one back.
    expect(await verdict("(cons 1 (delay 2))", "(1 . #<<promise>>)")).toEqual({
      correct: false,
      hint: HINTS.unreadable,
    });
  });

  it("checks a file of tables the way the page answers it", async () => {
    const { tablas } = parseCourseExercise(
      `; fuentes: X
;;; contexto
(define base 8)
;;; predecir
(define (doble n) (* 2 n))
(doble base)   ; ⇒ 16
doble          ; ⇒ procedimiento
(define roto (car '()))  ; ⇒ error
roto           ; ⇒ error
(sqrt 2)       ; ⇒ 1.4142135623730951
(sqrt 2)       ; ⇒ 1.414214
(define p (delay (doble base)))
p              ; ⇒ promesa
(force p)      ; ⇒ 16
`,
      "f.scm",
    );
    if (tablas === null) throw new Error("no tables");
    expect(await checkPredictTables(scheme, tablas)).toEqual({
      problems: ["line 11: expected ⇒ 1.414214, obtained ⇒ 1.4142135623730951"],
      questions: 8,
    });
  });

  it("compares the value of an expression the student writes with the expected one", async () => {
    const session = { contexto: "(define l1 '(a b c d))\n", rows: [] };
    const run = async (source: string): Promise<Outcome> => {
      const result = await runAt(scheme, session, 0, source, { timeoutMs: 2000 });
      if (result.kind !== "outcome") throw new Error(JSON.stringify(result));
      return result.outcome;
    };
    const expected = await run("(cadddr l1)");
    expect(compareValues(await run("(car (cdr (cdr (cdr l1))))"), expected)).toEqual({ kind: "same" });
    expect(compareValues(await run("(car (cdr (cdr l1)))"), expected)).toEqual({ kind: "different", hint: null });
    expect(compareValues(await run("(car (cdr (cdr (cdr (cdr l1)))))"), expected)).toMatchObject({
      kind: "different",
    });
  });
});

describe("tables of lambda terms, marked ; comparar: alfa or beta", () => {
  // Hoot writes λ as it is, so a term written back is the term the student typed.
  const TERMS = `; fuentes: X
;;; contexto
(define (aplicacion m n) (list m n))
;;; predecir
; comparar: alfa
(list 'λ 'x (list 'x 'y))                    ; ⇒ (λ x (x y))
(aplicacion '(λ x x) 'z)                     ; ⇒ ((λ x x) z)
;;; escribir
; comparar: beta
; ? El numeral 2 de Church.
'(λ f (λ x (f (f x))))
`;

  async function rows(): Promise<{ term: Outcome; app: Outcome; two: Outcome }> {
    const session = { contexto: "(define (aplicacion m n) (list m n))\n", rows: [] };
    const run = async (source: string): Promise<Outcome> => {
      const result = await runAt(scheme, session, 0, source, { timeoutMs: 2000 });
      if (result.kind !== "outcome") throw new Error(JSON.stringify(result));
      return result.outcome;
    };
    return {
      term: await run("(list 'λ 'x (list 'x 'y))"),
      app: await run("(aplicacion '(λ x x) 'z)"),
      two: await run("'(λ f (λ x (f (f x))))"),
    };
  }

  it("passes make ejercicios, with the values exactly as Hoot writes them", async () => {
    const { tablas } = parseCourseExercise(TERMS, "t.scm");
    if (tablas === null) throw new Error("no tables");
    expect(tablas.tables.map((t) => ("comparar" in t ? t.comparar : null))).toEqual(["alfa", "beta"]);
    expect(await checkPredictTables(scheme, tablas)).toEqual({ problems: [], questions: 3 });
  });

  it("accepts a renamed term in the alfa table, through Hoot's writing of the answer", async () => {
    const { term, app } = await rows();
    expect(term).toEqual({ kind: "value", written: "(λ x (x y))" });
    const renamed = await judgeAnswer(scheme, term, readAnswer("(λ z (z y))"), undefined, "alfa");
    expect(renamed).toEqual({ correct: true, exact: false, upTo: "alfa" });
    expect(await judgeAnswer(scheme, term, readAnswer("(λ y (y y))"), undefined, "alfa")).toEqual({
      correct: false,
      hint: null,
    });
    expect(await judgeAnswer(scheme, app, readAnswer("((λ w w) z)"), undefined, "alfa")).toMatchObject({
      correct: true,
    });
    expect(await judgeAnswer(scheme, app, readAnswer("z"), undefined, "alfa")).toMatchObject({ correct: false });
  });

  it("accepts in the beta table an expression whose value has the same normal form", async () => {
    const { two } = await rows();
    const session = { contexto: "", rows: [] };
    const run = async (source: string): Promise<Outcome> => {
      const result = await runAt(scheme, session, 0, source, { timeoutMs: 2000 });
      if (result.kind !== "outcome") throw new Error(JSON.stringify(result));
      return result.outcome;
    };
    const succOne = await run("'((λ n (λ f (λ x (f ((n f) x))))) (λ g (λ y (g y))))");
    expect(compareValues(succOne, two, "beta")).toEqual({ kind: "beta" });
    expect(compareValues(succOne, two, "alfa")).toEqual({ kind: "different", hint: null });
    expect(compareValues(await run("'(λ g (λ y (g (g y))))"), two, "beta")).toEqual({ kind: "alfa" });
    expect(compareValues(await run("'(λ g (λ y (g y)))"), two, "beta")).toEqual({ kind: "different", hint: null });
    expect(compareValues(await run("'((λ x (x x)) (λ x (x x)))"), two, "beta")).toEqual({
      kind: "different",
      hint: HINTS.noNormalForm,
    });
  });
});
