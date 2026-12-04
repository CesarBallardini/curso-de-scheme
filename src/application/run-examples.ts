// Every `; ⇒ v` of every example file holds, and no form raises an error it
// does not announce with `; ⇒ error`.

import { expectsError, parseExpectations, type FormExpectation } from "../core/example/expectations.ts";
import { report, section, type CheckReport, type ReportSection } from "../core/report.ts";
import type { Evaluation } from "../core/results/evaluation.ts";
import { interruptionMessage } from "../core/results/messages.ts";
import type { EvaluateOptions, SchemeEvaluator } from "../ports/scheme-evaluator.ts";
import type { ExampleSource, SourceFile } from "../ports/sources.ts";

function program(forms: readonly FormExpectation[]): string {
  return forms.map((f) => f.source).join("\n");
}

/** Problems with the forms that should evaluate normally. */
function valueProblems(forms: readonly FormExpectation[], evaluation: Evaluation): string[] {
  if (evaluation.status === "interrupted") return [interruptionMessage(evaluation)];
  const problems: string[] = [];
  forms.forEach((form, index) => {
    const result = evaluation.forms[index];
    if (result === undefined) {
      if (index === evaluation.forms.length && evaluation.status === "error") {
        problems.push(`line ${String(form.line)}: unexpected error: ${evaluation.message}`);
      }
      return;
    }
    const obtained = result.values.join(" ");
    if (form.expected !== null && obtained !== form.expected) {
      const shown = obtained === "" ? "(no value)" : obtained;
      problems.push(`line ${String(form.line)}: expected ⇒ ${form.expected}, obtained ⇒ ${shown}`);
    }
  });
  return problems;
}

/** A problem when `form` does not raise right after the forms before it. */
async function errorProblem(
  form: FormExpectation,
  before: readonly FormExpectation[],
  evaluator: SchemeEvaluator,
  options: EvaluateOptions,
): Promise<string | null> {
  const evaluation = await evaluator.evaluate(program([...before, form]), options);
  if (evaluation.status === "error" && evaluation.forms.length === before.length) return null;
  const why =
    evaluation.status === "interrupted"
      ? interruptionMessage(evaluation)
      : evaluation.status === "error"
        ? `an earlier form failed: ${evaluation.message}`
        : "but it returned normally";
  return `line ${String(form.line)}: expected ⇒ error, ${why}`;
}

async function checkExample(
  file: SourceFile,
  evaluator: SchemeEvaluator,
  options: EvaluateOptions,
): Promise<ReportSection> {
  let expectations: FormExpectation[];
  try {
    expectations = parseExpectations(file.text);
  } catch (error) {
    return section(file.path, [error instanceof Error ? error.message : String(error)]);
  }
  const normal = expectations.filter((e) => !expectsError(e));
  const problems = valueProblems(normal, await evaluator.evaluate(program(normal), options));
  for (const form of expectations.filter(expectsError)) {
    const before = normal.filter((e) => e.index < form.index);
    const problem = await errorProblem(form, before, evaluator, options);
    if (problem !== null) problems.push(problem);
  }
  const checked = expectations.filter((e) => e.expected !== null).length;
  return section(file.path, problems, [`${String(checked)} expected values`]);
}

export async function runExamples(
  examples: ExampleSource,
  evaluator: SchemeEvaluator,
  filter?: string,
  options: EvaluateOptions = { timeoutMs: 20_000 },
): Promise<CheckReport> {
  const sections: ReportSection[] = [];
  const files = examples.examples(filter);
  for (const file of files) sections.push(await checkExample(file, evaluator, options));
  return report("ejemplos", sections, `${String(files.length)} example files`);
}
