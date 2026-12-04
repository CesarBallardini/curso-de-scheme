// make racket: every program that `make ejemplos` and `make ejercicios` run,
// run in Hoot and in Racket 9.0 with R5RS, compared thing by thing:
//   - each form of an example with `; ⇒` (and each `; ⇒ error`);
//   - each row of a `predecir` table, steps and counterexamples included,
//     and each answer of an `escribir` table, run as the page runs them;
//   - each test of the `solucion` and of every `alternativa`: passed or not,
//     and the value obtained.
// Printing that is not a deviation is normalized (core/deviations/printing.ts);
// every other difference is classified against plan/desvios-r5rs.md.

import { classifiedText, classify, REGISTRY_PATH, rulesWithoutRow } from "../core/deviations/classify.ts";
import {
  formObserved,
  sameObserved,
  testsObserved,
  type Difference,
  type DifferenceKind,
  type Observed,
} from "../core/deviations/difference.ts";
import { parseRegistry, type Registry } from "../core/deviations/registry.ts";
import { DEVIATION_RULES, type DeviationRule } from "../core/deviations/rules.ts";
import { expectsError, parseExpectations, type FormExpectation } from "../core/example/expectations.ts";
import type { ExerciseFile } from "../core/exercise/exercise-file.ts";
import { exampleIdOf, exerciseIdOf } from "../core/exercise/ids.ts";
import { TEST_FORMS } from "../core/exercise/tests.ts";
import { parseCourseExercise } from "../core/predict/course-exercise.ts";
import type { PredictFile } from "../core/predict/predict-file.ts";
import { predictView } from "../core/predict/view.ts";
import { report, section, type CheckReport, type ReportSection } from "../core/report.ts";
import type { Evaluation } from "../core/results/evaluation.ts";
import { interruptionMessage } from "../core/results/messages.ts";
import { readScheme } from "../core/sexp/reader.ts";
import { headName } from "../core/sexp/walk.ts";
import type { EvaluateOptions, SchemeEvaluator } from "../ports/scheme-evaluator.ts";
import type { ExampleSource, ExerciseSource, PlanSource, SourceFile } from "../ports/sources.ts";
import { PREDICT_TIMEOUT_MS, runAt, runRow, type RowResult } from "./predict.ts";
import { verifyExercise } from "./verify-exercise.ts";

export interface Implementations {
  /** The course's interpreter: the reference. */
  readonly hoot: SchemeEvaluator;
  /** Racket 9.0 with R5RS. */
  readonly racket: SchemeEvaluator;
}

export interface CompareOptions {
  readonly options?: EvaluateOptions;
  readonly predictOptions?: EvaluateOptions;
  readonly rules?: readonly DeviationRule[];
}

/** What comparing one file found: differences, and failures that are not deviations. */
interface Findings {
  readonly differences: Difference[];
  readonly failures: string[];
}

type Pair<T> = readonly [hoot: T, racket: T];
/** Where a compared thing is: everything a difference holds but the file and the two observations. */
type Site = Pick<Difference, "kind" | "line" | "form" | "program" | "solution">;

const NAMES = ["Hoot", "Racket"] as const;
const OK: Evaluation = { status: "ok", forms: [] };
const NOT_RUN: Observed = { kind: "sin-correr" };

function both<T>(implementations: Implementations, run: (evaluator: SchemeEvaluator) => Promise<T>): Promise<Pair<T>> {
  return Promise.all([run(implementations.hoot), run(implementations.racket)]);
}

/** A failure for each side that was stopped or could not run Scheme (a timeout is an outcome: no-termina). */
function unavailable(where: string, evaluations: Pair<Evaluation>): string[] {
  return evaluations.flatMap((evaluation, i) =>
    evaluation.status === "interrupted" && evaluation.reason !== "timeout"
      ? [`${where}: ${NAMES[i] ?? ""}: ${interruptionMessage(evaluation)}`]
      : [],
  );
}

function fileId(path: string): string {
  const name = path.slice(path.lastIndexOf("/") + 1);
  return exerciseIdOf(name) ?? exampleIdOf(name) ?? name;
}

class Comparison {
  readonly findings: Findings = { differences: [], failures: [] };
  private readonly file: SourceFile;
  private readonly id: string;

  constructor(file: SourceFile) {
    this.file = file;
    this.id = fileId(file.path);
  }

  /** Records a difference when the two observations disagree. */
  compare(site: Site, observed: Pair<Observed>): void {
    const [hoot, racket] = observed;
    if (sameObserved(hoot, racket)) return;
    this.findings.differences.push({ path: this.file.path, id: this.id, ...site, hoot, racket });
  }

  fail(message: string): void {
    this.findings.failures.push(message);
  }

  /** 1-based line where `source` first appears in the file at or after `fromLine`. */
  lineOf(source: string, fromLine: number): number {
    const text = this.file.text.replace(/\r\n/g, "\n");
    const start = text
      .split("\n")
      .slice(0, fromLine - 1)
      .reduce((offset, line) => offset + line.length + 1, 0);
    const at = text.indexOf(source, start);
    return at === -1 ? fromLine : text.slice(0, at).split("\n").length;
  }
}

async function compareExample(
  file: SourceFile,
  implementations: Implementations,
  options: EvaluateOptions,
): Promise<Findings> {
  const comparison = new Comparison(file);
  let expectations: FormExpectation[];
  try {
    expectations = parseExpectations(file.text);
  } catch (error) {
    comparison.fail(error instanceof Error ? error.message : String(error));
    return comparison.findings;
  }
  const program = (forms: readonly FormExpectation[]): string => forms.map((f) => f.source).join("\n");
  const normal = expectations.filter((e) => !expectsError(e));
  const runs = await both(implementations, (e) => e.evaluate(program(normal), options));
  comparison.findings.failures.push(...unavailable("the example", runs));
  normal.forEach((form, index) => {
    if (form.expected === null) return;
    const observed = [formObserved(runs[0], index), formObserved(runs[1], index)] as const;
    const site = { kind: "ejemplo", line: form.line, form: form.source, solution: null } as const;
    comparison.compare({ ...site, program: program(normal.slice(0, index + 1)) }, observed);
  });
  for (const form of expectations.filter(expectsError)) {
    const forms = [...normal.filter((e) => e.index < form.index), form];
    const [hoot, racket] = await both(implementations, (e) => e.evaluate(program(forms), options));
    comparison.findings.failures.push(...unavailable(`line ${String(form.line)}`, [hoot, racket]));
    const index = forms.length - 1;
    const site = {
      kind: "ejemplo",
      line: form.line,
      form: form.source,
      program: program(forms),
      solution: null,
    } as const;
    comparison.compare(site, [formObserved(hoot, index), formObserved(racket, index)]);
  }
  return comparison.findings;
}

/** The probar forms of `pruebas`, in order: test record i comes from form i. */
function testForms(pruebas: string): string[] {
  return readScheme(pruebas)
    .data.filter((datum) => TEST_FORMS.has(headName(datum) ?? ""))
    .map((datum) => pruebas.slice(datum.start, datum.end));
}

async function compareCode(
  comparison: Comparison,
  exercise: ExerciseFile,
  implementations: Implementations,
  options: EvaluateOptions,
): Promise<void> {
  const forms = testForms(exercise.pruebas);
  const solutions = [
    { label: "solucion", code: exercise.solucion },
    ...exercise.alternativas.map((a) => ({ label: `alternativa ${a.nombre}`, code: a.codigo })),
  ];
  for (const solution of solutions) {
    const [hoot, racket] = await both(implementations, (e) =>
      verifyExercise(e, solution.code, exercise.pruebas, options),
    );
    comparison.findings.failures.push(...unavailable(solution.label, [hoot.problem ?? OK, racket.problem ?? OK]));
    const observed = [testsObserved(hoot), testsObserved(racket)] as const;
    forms.forEach((form, i) => {
      const line = comparison.lineOf(form, exercise.lines.pruebas);
      const program = `${solution.code}\n${exercise.pruebas}`;
      comparison.compare({ kind: "prueba", line, form, program, solution: solution.label }, [
        observed[0][i] ?? NOT_RUN,
        observed[1][i] ?? NOT_RUN,
      ]);
    });
  }
}

async function compareTables(
  comparison: Comparison,
  file: PredictFile,
  implementations: Implementations,
  options: EvaluateOptions,
): Promise<void> {
  const { sesion, tablas } = predictView(file, (code) => code);
  const rows = file.tables.flatMap((table) => (table.kind === "predecir" ? table.rows : []));
  const sessionUpTo = (k: number, source: string): string =>
    [sesion.contexto, ...sesion.rows.slice(0, k).map((r) => r.source), source].join("\n");
  const compareRow = async (
    kind: DifferenceKind,
    line: number,
    source: string,
    k: number,
    run: (evaluator: SchemeEvaluator) => Promise<RowResult>,
  ): Promise<boolean> => {
    const results = await both(implementations, run);
    const [hoot, racket] = results;
    if (hoot.kind === "outcome" && racket.kind === "outcome") {
      const site = { kind, line, form: source, program: sessionUpTo(k, source), solution: null };
      comparison.compare(site, [hoot.outcome, racket.outcome]);
      return true;
    }
    // A context that fails in both is the exercise's mistake: make ejercicios reports it.
    if (hoot.kind === "context-error" && racket.kind === "context-error") return false;
    results.forEach((result, i) => {
      if (result.kind === "outcome") return;
      const why = result.kind === "context-error" ? `;;; contexto: error: ${result.message}` : result.message;
      comparison.fail(`line ${String(line)}: ${NAMES[i] ?? ""}: ${why}`);
    });
    return results.every((result) => result.kind !== "context-error");
  };
  for (const [k, row] of rows.entries()) {
    const go = await compareRow("predecir", row.line, row.source, k, (e) => runRow(e, sesion, k, options));
    if (!go) return;
  }
  const writes = file.tables.flatMap((table) => (table.kind === "escribir" ? table.rows : []));
  const views = tablas.flatMap((table) => (table.tipo === "escribir" ? table.filas : []));
  for (const [index, row] of writes.entries()) {
    const paso = views[index]?.paso ?? 0;
    const go = await compareRow("escribir", row.line, row.source, paso, (e) =>
      runAt(e, sesion, paso, row.source, options),
    );
    if (!go) return;
  }
}

async function compareExercise(
  file: SourceFile,
  implementations: Implementations,
  options: EvaluateOptions,
  predictOptions: EvaluateOptions,
): Promise<Findings> {
  const comparison = new Comparison(file);
  try {
    const exercise = parseCourseExercise(file.text, file.path);
    if (exercise.codigo !== null) await compareCode(comparison, exercise.codigo, implementations, options);
    if (exercise.tablas !== null) await compareTables(comparison, exercise.tablas, implementations, predictOptions);
  } catch (error) {
    comparison.fail(error instanceof Error ? error.message : String(error));
  }
  return comparison.findings;
}

function registryOf(sources: Pick<PlanSource, "deviations">, rules: readonly DeviationRule[]): Registry {
  const file = sources.deviations();
  if (file === null) return { rows: [], problems: [`${REGISTRY_PATH} is missing`] };
  const registry = parseRegistry(file.text, file.path);
  return { rows: registry.rows, problems: [...registry.problems, ...rulesWithoutRow(registry, rules)] };
}

export async function compareImplementations(
  sources: ExampleSource & ExerciseSource & Pick<PlanSource, "deviations">,
  implementations: Implementations,
  filter?: string,
  compareOptions: CompareOptions = {},
): Promise<CheckReport> {
  const options = compareOptions.options ?? { timeoutMs: 20_000 };
  const predictOptions = compareOptions.predictOptions ?? { timeoutMs: PREDICT_TIMEOUT_MS };
  const rules = compareOptions.rules ?? DEVIATION_RULES;
  const registry = registryOf(sources, rules);
  const sections: ReportSection[] = [section(REGISTRY_PATH, registry.problems)];
  let known = 0;
  const add = (file: SourceFile, findings: Findings): void => {
    const problems = [...findings.failures];
    const notes: string[] = [];
    for (const difference of findings.differences) {
      const classification = classify(difference, registry, rules);
      const text = classifiedText(difference, classification);
      if (classification.kind === "known") {
        known++;
        notes.push(text);
      } else {
        problems.push(text);
      }
    }
    sections.push(section(file.path, problems, notes));
  };
  const examples = sources.examples(filter);
  for (const file of examples) add(file, await compareExample(file, implementations, options));
  const exercises = sources.exercises(filter);
  for (const file of exercises) add(file, await compareExercise(file, implementations, options, predictOptions));
  const what = `${String(examples.length)} example files, ${String(exercises.length)} exercise files, ${String(known)} known deviations`;
  return report("racket", sections, what);
}
