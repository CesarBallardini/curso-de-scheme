// Verificar: the student's code followed by the exercise's hidden tests. The
// outcome lists every test that ran and says why the others did not.

import { allOutput, type Evaluation } from "./evaluation.ts";
import { parseTestRecords, type TestRecord } from "./test-record.ts";

export interface Verification {
  readonly tests: readonly TestRecord[];
  /** Tests that never ran, because the run stopped first. */
  readonly notRun: number;
  readonly total: number;
  /** Why the run stopped early, or null. */
  readonly problem: Evaluation | null;
}

/**
 * @param studentForms the number of top-level forms of the student's code;
 *   records written before them are not counted (the student may call probar).
 * @param total the number of tests in the hidden `pruebas`.
 */
export function verificationOf(evaluation: Evaluation, studentForms: number, total: number): Verification {
  const outputs = allOutput(evaluation).slice(studentForms);
  const tests = outputs.flatMap((o) => parseTestRecords(o).records);
  return {
    tests,
    notRun: Math.max(0, total - tests.length),
    total,
    problem: evaluation.status === "ok" ? null : evaluation,
  };
}

export function allPassed(verification: Verification): boolean {
  return verification.notRun === 0 && verification.problem === null && verification.tests.every((t) => t.passed);
}
