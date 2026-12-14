// «Predecir el valor»: running one row of the session and judging an answer
// to it. The page (PredecirValor.vue) and `make ejercicios` use the same two
// services, so a value the course states is the value the student is judged by.
//
// Row k runs in a fresh evaluation: the context, the definitions among the
// rows before it, and row k. A definition that fails is dropped and the row
// runs again without it, as at the interpreter's prompt, where a failed
// define defines nothing.

import {
  judge,
  quoteForm,
  readAnswer,
  rowRun,
  writtenAnswer,
  expectedAnswer,
  outcomeText,
  type Answer,
  type Outcome,
  type Verdict,
} from "../core/predict/answer.ts";
import { MAX_SIZE, MAX_STEPS, normalForm } from "../core/predict/beta.ts";
import type { Comparison, PredictFile } from "../core/predict/predict-file.ts";
import { predictView, type Session } from "../core/predict/view.ts";
import { countForms } from "../core/exercise/tests.ts";
import { interruptionMessage } from "../core/results/messages.ts";
import { errorText } from "../core/results/error-text.ts";
import type { EvaluateOptions, SchemeEvaluator } from "../ports/scheme-evaluator.ts";

/** The time limit of a row, in the browser and in `make ejercicios`: past it, the row does not terminate. */
export const PREDICT_TIMEOUT_MS = 5000;

export type RowResult =
  | { readonly kind: "outcome"; readonly outcome: Outcome }
  /** The context itself fails: a mistake of the exercise, not of the student. */
  | { readonly kind: "context-error"; readonly message: string }
  /** Stopped, or Scheme could not be loaded: try again later. */
  | { readonly kind: "interrupted"; readonly message: string };

export async function runRow(
  evaluator: SchemeEvaluator,
  session: Session,
  k: number,
  options?: EvaluateOptions,
): Promise<RowResult> {
  const row = session.rows[k];
  if (row === undefined) throw new RangeError(`no row ${String(k)} in the session`);
  const contextForms = countForms(session.contexto);
  if (contextForms === null) return { kind: "context-error", message: "the context does not read" };
  let carried = session.rows.slice(0, k).filter((r) => r.definicion);
  for (;;) {
    const program = [session.contexto, ...carried.map((r) => r.source), row.source].join("\n");
    const run = rowRun(await evaluator.evaluate(program, options), contextForms + carried.length);
    if (run.kind === "outcome") return run;
    if (run.kind === "interrupted") return { kind: "interrupted", message: interruptionMessage(run.evaluation) };
    if (run.form < contextForms) return { kind: "context-error", message: errorText(run.message) };
    const failed = run.form - contextForms;
    carried = carried.filter((_, index) => index !== failed);
  }
}

/**
 * Runs an expression at row `paso` of the session: after the context and the
 * definitions among the rows before it. An «escribir» row runs the student's
 * expression and the one that answers it this way.
 */
export function runAt(
  evaluator: SchemeEvaluator,
  session: Session,
  paso: number,
  source: string,
  options?: EvaluateOptions,
): Promise<RowResult> {
  const rows = [...session.rows.slice(0, paso), { source, definicion: false }];
  return runRow(evaluator, { contexto: session.contexto, rows }, paso, options);
}

/**
 * The verdict on an answer that is a word or a datum (readAnswer).
 * @param comparar the `; comparar:` mark of the row's table, or null
 */
export async function judgeAnswer(
  evaluator: SchemeEvaluator,
  outcome: Outcome,
  answer: Answer,
  options?: EvaluateOptions,
  comparar: Comparison | null = null,
): Promise<Verdict> {
  if (answer.kind !== "datum") return judge(answer, outcome, null);
  const written = writtenAnswer(await evaluator.evaluate(quoteForm(answer.text), options));
  return judge(answer, outcome, written, comparar);
}

/**
 * The problems of an exercise's tables for `make ejercicios`: the context
 * runs, every step runs without error, and the value every question states
 * after ⇒ is exactly the answer the page accepts. Classifications are checked
 * when the file is read. The expression of an «escribir» row gives a value.
 * In a table marked `; comparar: beta`, a value that is a lambda term reaches
 * a normal form within the limits of beta.ts.
 */
export async function checkPredictTables(
  evaluator: SchemeEvaluator,
  file: PredictFile,
  options: EvaluateOptions = { timeoutMs: PREDICT_TIMEOUT_MS },
): Promise<{ readonly problems: readonly string[]; readonly questions: number }> {
  const { sesion, preguntas, tablas } = predictView(file, (code) => code);
  const rows = file.tables.flatMap((table) =>
    table.kind === "predecir" ? table.rows.map((row) => ({ ...row, comparar: table.comparar })) : [],
  );
  const problems: string[] = [];
  for (const [k, row] of rows.entries()) {
    const where = `line ${String(row.line)}`;
    const result = await runRow(evaluator, sesion, k, options);
    if (result.kind === "context-error")
      return { problems: [`;;; contexto: error: ${result.message}`], questions: preguntas };
    if (result.kind === "interrupted") {
      problems.push(`${where}: ${result.message}`);
      continue;
    }
    const { outcome } = result;
    if (row.expected === null) {
      if (outcome.kind === "error") problems.push(`${where}: a step of the session fails: ${outcomeText(outcome)}`);
      continue;
    }
    const answer = readAnswer(row.expected);
    if (answer.kind !== "word" && answer.kind !== "datum") {
      problems.push(`${where}: ⇒ ${row.expected} is not an answer a student can write`);
      continue;
    }
    const verdict = await judgeAnswer(evaluator, outcome, answer, options);
    if (!verdict.correct || !verdict.exact) {
      const obtained = outcome.kind === "error" ? outcomeText(outcome) : expectedAnswer(outcome);
      problems.push(`${where}: expected ⇒ ${row.expected}, obtained ⇒ ${obtained}`);
    } else if (row.comparar === "beta") {
      problems.push(...withoutNormalForm(where, outcome));
    }
  }
  const writes = file.tables.flatMap((table) =>
    table.kind === "escribir" ? table.rows.map((row) => ({ ...row, comparar: table.comparar })) : [],
  );
  const views = tablas.flatMap((table) => (table.tipo === "escribir" ? table.filas : []));
  for (const [index, row] of writes.entries()) {
    const result = await runAt(evaluator, sesion, views[index]?.paso ?? 0, row.source, options);
    if (result.kind === "context-error")
      return { problems: [`;;; contexto: error: ${result.message}`], questions: preguntas };
    const where = `line ${String(row.line)}`;
    if (result.kind === "interrupted") problems.push(`${where}: ${result.message}`);
    else if (result.outcome.kind !== "value") {
      problems.push(`${where}: the answer of ;;; escribir gives no value to compare: ${outcomeText(result.outcome)}`);
    } else if (row.comparar === "beta") {
      problems.push(...withoutNormalForm(where, result.outcome));
    }
  }
  return { problems, questions: preguntas };
}

/** The problem of a value in a `; comparar: beta` table: a term with no normal form within the limits. */
function withoutNormalForm(where: string, outcome: Outcome): string[] {
  if (outcome.kind !== "value" || normalForm(outcome.written).kind !== "limit") return [];
  return [
    `${where}: ; comparar: beta: ${outcome.written} reaches no normal form within ${String(MAX_STEPS)} steps and ${String(MAX_SIZE)} nodes`,
  ];
}
