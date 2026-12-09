// The course library (hoot/prelude.scm, unchanged) under Racket 9.0's R5RS:
// it loads, its names behave as under Hoot (tests/hoot/course-library.hoot.test.ts),
// and the student sees R5RS, not Racket.

import { afterAll, describe, expect, it } from "vitest";
import { createRacketNodeEvaluator } from "../../src/adapters/racket-node/evaluator.ts";
import { verifyExercise } from "../../src/application/verify-exercise.ts";
import { formObserved, sameObserved } from "../../src/core/deviations/difference.ts";
import type { Evaluation } from "../../src/core/results/evaluation.ts";
import { parseTestRecords } from "../../src/core/results/test-record.ts";
import { verificationLines } from "../../src/core/results/messages.ts";

const scheme = createRacketNodeEvaluator();
afterAll(() => scheme.close());

const values = (evaluation: Evaluation): string[] =>
  evaluation.status === "interrupted" ? [] : evaluation.forms.flatMap((f) => f.values);
const records = (evaluation: Evaluation): [boolean, string, string][] =>
  evaluation.status === "interrupted"
    ? []
    : evaluation.forms.flatMap((f) =>
        parseTestRecords(f.output).records.map((r): [boolean, string, string] => [r.passed, r.description, r.obtained]),
      );

describe("probar, probar-aprox and probar-error", () => {
  it("write one record per test, with the obtained value", async () => {
    const evaluation = await scheme.evaluate(
      '(probar "lista" (list 1 "a") \'(1 "a")) (probar "mal" (+ 1 1) 3) (probar-aprox "raíz" (sqrt 2) 1.414 0.001) (probar-aprox "no número" \'a 1 0.1)',
    );
    expect(records(evaluation)).toEqual([
      [true, "lista", '(1 "a")'],
      [false, "mal", "2"],
      [true, "raíz", "1.4142135623730951"],
      [false, "no número", "a"],
    ]);
  });

  it("turn an error into a failed test, and expect errors with probar-error", async () => {
    const evaluation = await scheme.evaluate(
      '(probar "error" (car \'()) 1) (probar-error "car" (car \'())) (probar-error "propio" (error "no")) (probar-error "no falla" (+ 1 2))',
    );
    expect(records(evaluation).map(([passed, description]) => [passed, description])).toEqual([
      [false, "error"],
      [true, "car"],
      [true, "propio"],
      [false, "no falla"],
    ]);
  });

  it("keep their helpers and the shims out of the student's environment", async () => {
    for (const name of ["%probar", "guard", "exact", "open-output-string", "mensaje-de-error"]) {
      expect(await scheme.evaluate(name)).toMatchObject({ message: `variable no definida: ${name}` });
    }
  });
});

describe("sort and aleatorio", () => {
  it("sort is stable and takes any order", async () => {
    expect(
      values(
        await scheme.evaluate(
          "(sort '(3 1 2) <) (sort '() <) (sort '(\"b\" \"a\") string<?) (sort '((1 . a) (0 . b) (1 . c)) (lambda (x y) (< (car x) (car y)))) (sort '((1 . a) (1 . b) (1 . c) (0 . d) (1 . e)) (lambda (x y) (< (car x) (car y))))",
        ),
      ),
    ).toEqual(["(1 2 3)", "()", '("a" "b")', "((0 . b) (1 . a) (1 . c))", "((0 . d) (1 . a) (1 . b) (1 . c) (1 . e))"]);
  });

  it("aleatorio gives the pair Hoot gives", async () => {
    expect(values(await scheme.evaluate("(aleatorio 42 6) (aleatorio 7.0 10)"))).toEqual([
      "(1 . 722701)",
      "(6 . 134456)",
    ]);
  });
});

describe("the student's Scheme", () => {
  it("reads and writes as plt-r5rs: symbols fold to lower case, pairs without braces", async () => {
    expect(values(await scheme.evaluate("'Hola (cons 1 2) (list 'a \"b\" #\\c 1.5) ''x"))).toEqual([
      "hola",
      "(1 . 2)",
      '(a "b" #\\c 1.5)',
      "(quote x)",
    ]);
  });

  it("omits the unspecified value at top level, and writes it inside a list", async () => {
    expect(await scheme.evaluate("(if #f #f) (list (if #f #f))")).toEqual({
      status: "ok",
      forms: [
        { values: [], output: "" },
        { values: ["(#<void>)"], output: "" },
      ],
    });
  });

  it("writes a promise #<promise>, forced or not, which the comparison takes as Hoot's #<<promise>>", async () => {
    const evaluation = await scheme.evaluate("(delay 1) (let ((p (delay 1))) (force p) p) (cons 1 (delay 2))");
    expect(values(evaluation)).toEqual(["#<promise>", "#<promise>", "(1 . #<promise>)"]);
    expect([0, 1].map((i) => formObserved(evaluation, i))).toEqual([{ kind: "promesa" }, { kind: "promesa" }]);
    expect(sameObserved(formObserved(evaluation, 2), { kind: "value", written: "(1 . #<<promise>>)" })).toBe(true);
  });

  it("knows no Racket beyond R5RS", async () => {
    expect(await scheme.evaluate("(first '(1 2))")).toMatchObject({ message: "variable no definida: first" });
  });

  it("interrupts a recursion that never ends as a timeout", async () => {
    expect(await scheme.evaluate("(define (f n) (+ 1 (f n))) (f 1)", { timeoutMs: 20_000 })).toMatchObject({
      status: "interrupted",
      reason: "timeout",
    });
  });

  it("runs Verificar", async () => {
    const pruebas = '(probar "a" (doble 2) 4) (probar "b" (doble 0) 0) (probar "c" (doble -1) -2)';
    const right = await verifyExercise(scheme, "(define (doble n) (* 2 n))", pruebas);
    expect(verificationLines(right).at(-1)?.text).toBe("Todas las pruebas pasaron (3 de 3).");
  });
});
