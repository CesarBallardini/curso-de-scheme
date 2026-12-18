import { describe, expect, it } from "vitest";
import { errorText } from "../../../src/core/results/error-text.ts";
import { allOutput, type Evaluation } from "../../../src/core/results/evaluation.ts";
import {
  evaluationLines,
  interruptionMessage,
  summaryText,
  testLine,
  verificationLines,
} from "../../../src/core/results/messages.ts";
import { parseTestRecords } from "../../../src/core/results/test-record.ts";
import { allPassed, verificationOf } from "../../../src/core/results/verification.ts";

const record = (passed: boolean, description: string, obtained: string, expected: string): string =>
  `\u001c${passed ? "+" : "-"}\u001f${description}\u001f${obtained}\u001f${expected}\u001d`;

describe("parseTestRecords", () => {
  it("takes the records out of the output", () => {
    expect(parseTestRecords(`hola${record(true, "a", "1", "1")} y ${record(false, "b", "2", "3")}`)).toEqual({
      records: [
        { passed: true, description: "a", obtained: "1", expected: "1" },
        { passed: false, description: "b", obtained: "2", expected: "3" },
      ],
      text: "hola y ",
    });
  });

  it("leaves plain output alone", () => {
    expect(parseTestRecords("solo texto")).toEqual({ records: [], text: "solo texto" });
  });
});

describe("allOutput", () => {
  it("includes the failing form's output", () => {
    expect(allOutput({ status: "error", forms: [{ values: [], output: "a" }], output: "b", message: "m" })).toEqual([
      "a",
      "b",
    ]);
    expect(allOutput({ status: "interrupted", reason: "stopped", detail: "" })).toEqual([]);
  });
});

describe("verificationOf", () => {
  const ok = (outputs: string[]): Evaluation => ({
    status: "ok",
    forms: outputs.map((output) => ({ values: [], output })),
  });

  it("counts only the records after the student's forms", () => {
    const evaluation = ok([
      record(true, "del estudiante", "1", "1"),
      record(true, "a", "1", "1"),
      record(false, "b", "1", "2"),
    ]);
    const verification = verificationOf(evaluation, 1, 2);
    expect(verification.tests.map((t) => t.description)).toEqual(["a", "b"]);
    expect(verification).toMatchObject({ notRun: 0, total: 2, problem: null });
    expect(allPassed(verification)).toBe(false);
  });

  it("passes when every test ran and passed", () => {
    expect(allPassed(verificationOf(ok(["", record(true, "a", "1", "1")]), 1, 1))).toBe(true);
  });

  it("counts the tests that never ran after an error in the student's code", () => {
    const evaluation: Evaluation = { status: "error", forms: [], output: "", message: "variable no definida: f" };
    const verification = verificationOf(evaluation, 2, 3);
    expect(verification).toMatchObject({ tests: [], notRun: 3, problem: evaluation });
    expect(allPassed(verification)).toBe(false);
  });

  it("does not pass when the run was interrupted, even with no tests left", () => {
    const evaluation: Evaluation = { status: "interrupted", reason: "timeout", detail: "5 s" };
    expect(allPassed(verificationOf(evaluation, 0, 0))).toBe(false);
  });
});

describe("messages", () => {
  it("show one ⇒ line per value and the output", () => {
    const evaluation: Evaluation = {
      status: "ok",
      forms: [
        { values: ["3"], output: "" },
        { values: [], output: "hola\n" },
        { values: ["1", "2"], output: "" },
      ],
    };
    expect(evaluationLines(evaluation)).toEqual([
      { kind: "value", text: "⇒ 3" },
      { kind: "output", text: "hola" },
      { kind: "value", text: "⇒ 1" },
      { kind: "value", text: "⇒ 2" },
    ]);
  });

  it("show an error after the forms that ran, translated", () => {
    const evaluation: Evaluation = {
      status: "error",
      forms: [{ values: ["1"], output: "" }],
      output: "",
      message: "...: bad use of '...' syntactic keyword",
    };
    expect(evaluationLines(evaluation)).toEqual([
      { kind: "value", text: "⇒ 1" },
      { kind: "error", text: "✗ falta completar: reemplazar `...` por el código que corresponde" },
    ]);
  });

  it("show test records written during Ejecutar as test lines", () => {
    const evaluation: Evaluation = { status: "ok", forms: [{ values: [], output: record(true, "a", "1", "1") }] };
    expect(evaluationLines(evaluation)).toEqual([{ kind: "pass", text: "✔ a" }]);
  });

  it.each([
    [{ reason: "stopped", detail: "" }, "Ejecución detenida."],
    [{ reason: "timeout", detail: "5 s" }, "Ejecución detenida: superó 5 s (¿un ciclo infinito?)."],
    [{ reason: "unavailable", detail: "sin GC" }, "No se pudo cargar Scheme en este navegador: sin GC"],
  ] as const)("explain an interruption (%j)", (interruption, text) => {
    const evaluation = { status: "interrupted", ...interruption } as const;
    expect(interruptionMessage(evaluation)).toBe(text);
    expect(evaluationLines(evaluation)).toEqual([{ kind: "error", text: `✗ ${text}` }]);
  });

  it("show a failed test with what was obtained and expected", () => {
    expect(testLine({ passed: false, description: "uno", obtained: "2", expected: "3" })).toEqual({
      kind: "fail",
      text: "✘ uno: se obtuvo 2, se esperaba 3",
    });
  });

  it("summarize a verification", () => {
    const passed = { passed: true, description: "a", obtained: "1", expected: "1" };
    const failed = { passed: false, description: "b", obtained: "1", expected: "2" };
    expect(summaryText({ tests: [passed], notRun: 0, total: 1, problem: null })).toBe(
      "Todas las pruebas pasaron (1 de 1).",
    );
    expect(summaryText({ tests: [passed, failed], notRun: 0, total: 2, problem: null })).toBe(
      "Pruebas correctas: 1 de 2.",
    );
  });

  it("list the problem, the tests, the ones not run and the summary", () => {
    const problem: Evaluation = { status: "error", forms: [], output: "", message: "variable no definida: f" };
    expect(verificationLines({ tests: [], notRun: 3, total: 3, problem })).toEqual([
      { kind: "error", text: "✗ error: variable no definida: f" },
      { kind: "fail", text: "✘ 3 pruebas no llegaron a ejecutarse" },
      { kind: "summary", text: "Pruebas correctas: 0 de 3." },
    ]);
    const stopped: Evaluation = { status: "interrupted", reason: "stopped", detail: "" };
    expect(verificationLines({ tests: [], notRun: 1, total: 1, problem: stopped })).toEqual([
      { kind: "error", text: "✗ Ejecución detenida." },
      { kind: "fail", text: "✘ 1 prueba no llegó a ejecutarse" },
      { kind: "summary", text: "Pruebas correctas: 0 de 1." },
    ]);
  });
});

describe("errorText", () => {
  it("translates the reader's and the expander's English messages", () => {
    expect(errorText("error de sintaxis: read: unexpected end of input while searching for: )")).toBe(
      "error de sintaxis: falta cerrar un paréntesis o unas comillas",
    );
    expect(errorText("car: argumento de tipo incorrecto")).toBe("car: argumento de tipo incorrecto");
  });
});
