// Everything the student reads about a run, in Spanish: one line per value,
// output, error or test, and a summary for Verificar.

import { errorText } from "./error-text.ts";
import type { Evaluation } from "./evaluation.ts";
import { parseTestRecords, type TestRecord } from "./test-record.ts";
import { allPassed, type Verification } from "./verification.ts";

export type LineKind = "value" | "output" | "error" | "pass" | "fail" | "summary";

export interface Line {
  readonly kind: LineKind;
  readonly text: string;
}

export function interruptionMessage(evaluation: Evaluation & { status: "interrupted" }): string {
  switch (evaluation.reason) {
    case "stopped":
      return "Ejecución detenida.";
    case "timeout":
      return `Ejecución detenida: superó ${evaluation.detail} (¿un ciclo infinito?).`;
    case "unavailable":
      return `No se pudo cargar Scheme en este navegador: ${evaluation.detail}`;
  }
}

export function testLine(record: TestRecord): Line {
  if (record.passed) return { kind: "pass", text: `✔ ${record.description}` };
  return {
    kind: "fail",
    text: `✘ ${record.description}: se obtuvo ${record.obtained}, se esperaba ${record.expected}`,
  };
}

function outputLines(output: string): Line[] {
  const { records, text } = parseTestRecords(output);
  const lines: Line[] = records.map(testLine);
  if (text !== "") lines.unshift({ kind: "output", text: text.replace(/\n$/, "") });
  return lines;
}

/** Ejecutar: each form's output and `⇒ value`, then the error if any. */
export function evaluationLines(evaluation: Evaluation): Line[] {
  if (evaluation.status === "interrupted") return [{ kind: "error", text: `✗ ${interruptionMessage(evaluation)}` }];
  const lines = evaluation.forms.flatMap((form) => [
    ...outputLines(form.output),
    ...form.values.map((value): Line => ({ kind: "value", text: `⇒ ${value}` })),
  ]);
  if (evaluation.status === "error") {
    lines.push(...outputLines(evaluation.output), { kind: "error", text: `✗ ${errorText(evaluation.message)}` });
  }
  return lines;
}

export function summaryText(verification: Verification): string {
  const passed = verification.tests.filter((t) => t.passed).length;
  const of = `${String(passed)} de ${String(verification.total)}`;
  if (allPassed(verification)) return `Todas las pruebas pasaron (${of}).`;
  return `Pruebas correctas: ${of}.`;
}

/** Verificar: the reason a run stopped, one line per test, and the summary. */
export function verificationLines(verification: Verification): Line[] {
  const lines: Line[] = [];
  const problem = verification.problem;
  if (problem?.status === "interrupted") lines.push({ kind: "error", text: `✗ ${interruptionMessage(problem)}` });
  if (problem?.status === "error") lines.push({ kind: "error", text: `✗ error: ${errorText(problem.message)}` });
  lines.push(...verification.tests.map(testLine));
  if (verification.notRun > 0) {
    const n = verification.notRun;
    lines.push({
      kind: "fail",
      text: n === 1 ? "✘ 1 prueba no llegó a ejecutarse" : `✘ ${String(n)} pruebas no llegaron a ejecutarse`,
    });
  }
  lines.push({ kind: "summary", text: summaryText(verification) });
  return lines;
}
