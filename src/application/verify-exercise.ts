// Verificar: the student's code, then the exercise's hidden tests.

import { countForms, countTests } from "../core/exercise/tests.ts";
import { verificationOf, type Verification } from "../core/results/verification.ts";
import type { EvaluateOptions, SchemeEvaluator } from "../ports/scheme-evaluator.ts";

export async function verifyExercise(
  evaluator: SchemeEvaluator,
  studentCode: string,
  pruebas: string,
  options?: EvaluateOptions,
): Promise<Verification> {
  const evaluation = await evaluator.evaluate(`${studentCode}\n${pruebas}`, options);
  return verificationOf(evaluation, countForms(studentCode) ?? 0, countTests(pruebas));
}
