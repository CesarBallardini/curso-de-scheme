// A difference between Hoot (the course's interpreter) and Racket 9.0 with
// R5RS on one compared thing: a form of an example, a row of a table, or a
// test of an exercise's solution. `make racket` finds them and classifies
// them against plan/desvios-r5rs.md (classify.ts).

import { rowRun, type Outcome } from "../predict/answer.ts";
import type { Evaluation } from "../results/evaluation.ts";
import type { Verification } from "../results/verification.ts";
import { normalized } from "./printing.ts";

/** What one implementation gave for one compared thing. */
export type Observed =
  | Outcome
  /** One test record of the course library. */
  | { readonly kind: "prueba"; readonly passed: boolean; readonly obtained: string }
  /** An earlier form failed, or the run stopped before this test. */
  | { readonly kind: "sin-correr" };

export type DifferenceKind = "ejemplo" | "predecir" | "escribir" | "prueba";

export interface Difference {
  /** The file's path, relative to the repository. */
  readonly path: string;
  /** The course id of the file (1-5-hipotenusa, 2-5-20): what «Dónde» lists. */
  readonly id: string;
  /** 1-based line of the form in the file. */
  readonly line: number;
  readonly kind: DifferenceKind;
  /** The form compared: an example's form, a row, or the probar form of a test. */
  readonly form: string;
  /** The whole program that ran up to the form, the form included. */
  readonly program: string;
  /** For a test: the code it ran against, `solucion` or `alternativa <nombre>`; null otherwise. */
  readonly solution: string | null;
  readonly hoot: Observed;
  readonly racket: Observed;
}

/** The observation of the form at 0-based `index` of a program. */
export function formObserved(evaluation: Evaluation, index: number): Observed {
  if (evaluation.status !== "interrupted" && index < evaluation.forms.length) {
    const run = rowRun({ status: "ok", forms: evaluation.forms }, index);
    if (run.kind === "outcome") return run.outcome;
  }
  const run = rowRun(evaluation, index);
  return run.kind === "outcome" ? run.outcome : { kind: "sin-correr" };
}

/** One observation per test of a Verificar run, in order, those not run included. */
export function testsObserved(verification: Verification): Observed[] {
  const ran: Observed[] = verification.tests.map((t) => ({ kind: "prueba", passed: t.passed, obtained: t.obtained }));
  const notRun: Observed[] = Array.from({ length: verification.notRun }, () => ({ kind: "sin-correr" }));
  return [...ran, ...notRun];
}

const ERROR_PREFIX = "error: ";

/** The two observations agree, once printing that is not a deviation is normalized; error messages are not compared. */
export function sameObserved(a: Observed, b: Observed): boolean {
  if (a.kind === "value" && b.kind === "value") return normalized(a.written) === normalized(b.written);
  if (a.kind === "prueba" && b.kind === "prueba") {
    if (a.passed !== b.passed) return false;
    if (a.obtained.startsWith(ERROR_PREFIX) && b.obtained.startsWith(ERROR_PREFIX)) return true;
    return normalized(a.obtained) === normalized(b.obtained);
  }
  return a.kind === b.kind;
}

/** The value an observation shows, normalized, for the rules: a written value, a test's obtained value, or a word. */
export function valueText(observed: Observed): string {
  if (observed.kind === "value") return normalized(observed.written);
  if (observed.kind === "prueba") return normalized(observed.obtained);
  return observed.kind;
}

/** How the report shows an observation. */
export function observedText(observed: Observed): string {
  switch (observed.kind) {
    case "value":
      return observed.written;
    case "procedimiento":
      return "#<procedure>";
    case "promesa":
      return "#<promise>";
    case "nada":
      return "(no value)";
    case "error":
      return "error";
    case "no-termina":
      return "no-termina";
    case "prueba":
      return `${observed.passed ? "passes" : "fails"} with ${observed.obtained}`;
    case "sin-correr":
      return "(not run)";
  }
}
