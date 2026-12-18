import { describe, expect, it } from "vitest";
import { verifyExercise } from "../../src/application/verify-exercise.ts";
import { verificationLines } from "../../src/core/results/messages.ts";
import { MiniScheme } from "../support/mini-scheme.ts";

const PRUEBAS = '(probar "cero" (doble 0) 0)\n(probar "uno" (doble 1) 2)\n(probar "tres" (doble 3) 6)\n';
const texts = (lines: readonly { text: string }[]): string[] => lines.map((l) => l.text);

describe("verifyExercise", () => {
  it("runs the student's code and then the hidden tests", async () => {
    const scheme = new MiniScheme();
    const verification = await verifyExercise(scheme, "(define (doble n) (* 2 n))", PRUEBAS);
    expect(scheme.sources).toEqual([`(define (doble n) (* 2 n))\n${PRUEBAS}`]);
    expect(texts(verificationLines(verification))).toEqual([
      "✔ cero",
      "✔ uno",
      "✔ tres",
      "Todas las pruebas pasaron (3 de 3).",
    ]);
  });

  it("lists the failed tests of a wrong answer", async () => {
    const verification = await verifyExercise(new MiniScheme(), "(define (doble n) (+ n 1))", PRUEBAS);
    expect(texts(verificationLines(verification))).toEqual([
      "✘ cero: se obtuvo 1, se esperaba 0",
      "✔ uno",
      "✘ tres: se obtuvo 4, se esperaba 6",
      "Pruebas correctas: 1 de 3.",
    ]);
  });

  it("explains an unfinished template", async () => {
    const verification = await verifyExercise(new MiniScheme(), "(define (doble n) ...)", PRUEBAS);
    expect(texts(verificationLines(verification))).toEqual([
      "✗ error: falta completar: reemplazar `...` por el código que corresponde",
      "✘ 3 pruebas no llegaron a ejecutarse",
      "Pruebas correctas: 0 de 3.",
    ]);
  });

  it("does not count the student's own probar forms", async () => {
    const student = '(define (doble n) (* 2 n))\n(probar "mía" (doble 1) 2)';
    const verification = await verifyExercise(new MiniScheme(), student, PRUEBAS);
    expect(verification.tests.map((t) => t.description)).toEqual(["cero", "uno", "tres"]);
  });
  it("runs code that does not read, and counts none of its forms as the student's", async () => {
    const scheme = new MiniScheme();
    const verification = await verifyExercise(scheme, "(define (doble n)", PRUEBAS);
    expect(verification.problem?.status).toBe("error");
    expect(verification.tests).toEqual([]);
    expect(verification.notRun).toBe(3);
  });

  it("stops a student's code that never ends", async () => {
    const verification = await verifyExercise(new MiniScheme(), "(let loop () (loop))", PRUEBAS, { timeoutMs: 10 });
    expect(texts(verificationLines(verification))[0]).toBe(
      "✗ Ejecución detenida: superó 0.01 s (¿un ciclo infinito?).",
    );
  });
});
