// Every exercise file is well formed. Its code part (if any): the `propuesto`
// reads, it has at least MIN_TESTS tests, and its `solucion` and each
// `alternativa` pass all of them, each in a fresh evaluation. Its tables (if
// any): every value stated after ⇒ is the one the page accepts (predict.ts).

import { parseCourseExercise, type CourseExercise } from "../core/predict/course-exercise.ts";
import type { ExerciseFile } from "../core/exercise/exercise-file.ts";
import { countTests } from "../core/exercise/tests.ts";
import { report, section, type CheckReport, type ReportSection } from "../core/report.ts";
import { verificationLines } from "../core/results/messages.ts";
import { readScheme } from "../core/sexp/reader.ts";
import type { EvaluateOptions, SchemeEvaluator } from "../ports/scheme-evaluator.ts";
import type { ExerciseSource, SourceFile } from "../ports/sources.ts";
import { checkPredictTables, PREDICT_TIMEOUT_MS } from "./predict.ts";
import { verifyExercise } from "./verify-exercise.ts";

export const MIN_TESTS = 3;

function parse(file: SourceFile): CourseExercise | string {
  try {
    const exercise = parseCourseExercise(file.text, file.path);
    if (exercise.codigo !== null) readScheme(exercise.codigo.propuesto);
    return exercise;
  } catch (error) {
    return error instanceof Error ? error.message : String(error);
  }
}

async function checkExercise(
  file: SourceFile,
  evaluator: SchemeEvaluator,
  options: EvaluateOptions,
  predictOptions: EvaluateOptions,
): Promise<ReportSection> {
  const exercise = parse(file);
  if (typeof exercise === "string") return section(file.path, [exercise]);
  const problems: string[] = [];
  const notes: string[] = [];
  if (exercise.codigo !== null) {
    const code = await checkCode(exercise.codigo, evaluator, options);
    problems.push(...code.problems);
    notes.push(...code.notes);
  }
  if (exercise.tablas !== null) {
    const tables = await checkPredictTables(evaluator, exercise.tablas, predictOptions);
    problems.push(...tables.problems);
    notes.push(`${String(tables.questions)} questions`);
  }
  return section(file.path, problems, notes);
}

async function checkCode(
  exercise: ExerciseFile,
  evaluator: SchemeEvaluator,
  options: EvaluateOptions,
): Promise<{ problems: string[]; notes: string[] }> {
  const problems: string[] = [];
  const tests = countTests(exercise.pruebas);
  if (tests < MIN_TESTS) {
    problems.push(`only ${String(tests)} probar forms in ;;; pruebas (at least ${String(MIN_TESTS)})`);
  }
  const solutions = [
    { label: "solucion", code: exercise.solucion },
    ...exercise.alternativas.map((a) => ({ label: `alternativa ${a.nombre}`, code: a.codigo })),
  ];
  for (const solution of solutions) {
    const verification = await verifyExercise(evaluator, solution.code, exercise.pruebas, options);
    // Only failures and errors: a passing verification adds no problem.
    problems.push(
      ...verificationLines(verification)
        .filter((line) => line.kind === "fail" || line.kind === "error")
        .map((line) => `${solution.label}: ${line.text}`),
    );
  }
  const notes = [`${String(tests)} tests`];
  if (exercise.alternativas.length > 0) {
    notes.push(`alternatives: ${exercise.alternativas.map((a) => a.nombre).join(", ")}`);
  }
  return { problems, notes };
}

export async function runExercises(
  exercises: ExerciseSource,
  evaluator: SchemeEvaluator,
  filter?: string,
  options: EvaluateOptions = { timeoutMs: 20_000 },
  predictOptions: EvaluateOptions = { timeoutMs: PREDICT_TIMEOUT_MS },
): Promise<CheckReport> {
  const sections: ReportSection[] = [];
  const files = exercises.exercises(filter);
  for (const file of files) sections.push(await checkExercise(file, evaluator, options, predictOptions));
  return report("ejercicios", sections, `${String(files.length)} exercise files`);
}
