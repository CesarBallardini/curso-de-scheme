// The course library (hoot/prelude.scm) under the real runner.wasm.

import { afterAll, describe, expect, it } from "vitest";
import { createHootNodeEvaluator } from "../../src/adapters/hoot-node/evaluator.ts";
import { verifyExercise } from "../../src/application/verify-exercise.ts";
import type { Evaluation } from "../../src/core/results/evaluation.ts";
import { evaluationLines, verificationLines } from "../../src/core/results/messages.ts";

const scheme = createHootNodeEvaluator();
afterAll(() => scheme.close());

const values = (evaluation: Evaluation): string[] =>
  evaluation.status === "interrupted" ? [] : evaluation.forms.flatMap((f) => f.values);
const lines = async (source: string): Promise<string[]> =>
  evaluationLines(await scheme.evaluate(source)).map((l) => l.text);

describe("probar, probar-aprox and probar-error", () => {
  it("report passes and failures, with obtained and expected values", async () => {
    expect(
      await lines('(probar "lista" (list 1 "a") \'(1 "a")) (probar "mal" (+ 1 1) 3) (probar "error" (car \'()) 1)'),
    ).toEqual([
      "✔ lista",
      "✘ mal: se obtuvo 2, se esperaba 3",
      "✘ error: se obtuvo error: car: argumento de tipo incorrecto (se esperaba pair): (), se esperaba 1",
    ]);
  });

  it("compare approximately", async () => {
    expect(
      await lines(
        '(probar-aprox "raíz" (sqrt 2) 1.414 0.001) (probar-aprox "lejos" 1.5 1 0.1) (probar-aprox "no número" \'a 1 0.1)',
      ),
    ).toEqual([
      "✔ raíz",
      "✘ lejos: se obtuvo 1.5, se esperaba 1 ± 0.1",
      "✘ no número: se obtuvo a, se esperaba 1 ± 0.1",
    ]);
  });

  it("expect errors without evaluating the expression early", async () => {
    expect(
      await lines(
        '(probar-error "car" (car \'())) (probar-error "error propio" (error "no")) (probar-error "no falla" (+ 1 2))',
      ),
    ).toEqual(["✔ car", "✔ error propio", "✘ no falla: se obtuvo 3, se esperaba un error"]);
  });

  it("keep their helpers out of the student's environment", async () => {
    expect(await lines("%probar")).toEqual(["✗ variable no definida: %probar"]);
  });
});

describe("sort", () => {
  it("sorts with any order and keeps equal elements in order", async () => {
    expect(
      values(
        await scheme.evaluate(
          "(sort '(3 1 2) <) (sort '() <) (sort '(\"b\" \"a\") string<?) (sort '((1 . a) (0 . b) (1 . c)) (lambda (x y) (< (car x) (car y)))) (sort '((1 . a) (1 . b) (1 . c) (0 . d) (1 . e)) (lambda (x y) (< (car x) (car y))))",
        ),
      ),
    ).toEqual(["(1 2 3)", "()", '("a" "b")', "((0 . b) (1 . a) (1 . c))", "((0 . d) (1 . a) (1 . b) (1 . c) (1 . e))"]);
  });
});

describe("aleatorio", () => {
  it("is pure: the same seed gives the same pair, in range", async () => {
    const source =
      "(aleatorio 42 6) (aleatorio 42 6) (cdr (aleatorio 42 6)) (aleatorio 0 10) (aleatorio -5 10) (aleatorio 7.0 10)";
    const result = values(await scheme.evaluate(source));
    expect(result[0]).toBe(result[1]);
    expect(result[0]).toBe("(1 . 722701)");
    expect(result.slice(3).every((pair) => /^\(\d \. \d+\)$/.test(pair))).toBe(true);
  });

  it("threads the seed through a sequence", async () => {
    const source = `
      (define (tiradas semilla n)
        (if (= n 0)
            '()
            (let ((r (aleatorio semilla 6)))
              (cons (car r) (tiradas (cdr r) (- n 1))))))
      (tiradas 2026 5)`;
    const [list] = values(await scheme.evaluate(source));
    expect(list).toMatch(/^\([0-5]( [0-5]){4}\)$/);
  });
});

describe("Verificar", () => {
  it("passes a right answer and fails a wrong one", async () => {
    const pruebas = '(probar "a" (doble 2) 4) (probar "b" (doble 0) 0) (probar "c" (doble -1) -2)';
    const right = await verifyExercise(scheme, "(define (doble n) (* 2 n))", pruebas);
    expect(verificationLines(right).at(-1)?.text).toBe("Todas las pruebas pasaron (3 de 3).");
    const wrong = await verifyExercise(scheme, "(define (doble n) (+ n n 1))", pruebas);
    expect(verificationLines(wrong).at(-1)?.text).toBe("Pruebas correctas: 0 de 3.");
  });

  it("explains the unfinished template in Spanish", async () => {
    expect(await lines("(define (f x) ...)")).toEqual([
      "✗ falta completar: reemplazar `...` por el código que corresponde",
    ]);
  });
});
