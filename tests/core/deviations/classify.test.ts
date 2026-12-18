import { describe, expect, it } from "vitest";
import {
  classifiedText,
  classify,
  differenceText,
  registryRow,
  rulesWithoutRow,
  shortForm,
} from "../../../src/core/deviations/classify.ts";
import {
  formObserved,
  observedText,
  sameObserved,
  testsObserved,
  valueText,
  type Observed,
} from "../../../src/core/deviations/difference.ts";
import type { Registry } from "../../../src/core/deviations/registry.ts";
import type { DeviationRule } from "../../../src/core/deviations/rules.ts";
import { difference, value } from "../../support/differences.ts";

const rules: DeviationRule[] = [
  { clave: "uno", matches: (d) => valueText(d.racket) === "5" },
  { clave: "dos", matches: (d) => valueText(d.hoot) === "5.0" },
];
const registry = (rows: Registry["rows"]): Registry => ({ rows, problems: [] });
const hipotenusa = difference({ hoot: value("5.0"), racket: value("5") });

describe("classify", () => {
  it("knows a deviation whose rule matches and whose row lists the file", () => {
    const listed = registry([
      { clave: "uno", ids: ["2-5-20"], line: 3 },
      { clave: "dos", ids: ["1-5-hipotenusa"], line: 4 },
    ]);
    expect(classify(hipotenusa, listed, rules)).toEqual({ kind: "known", clave: "dos" });
  });

  it("tells a known kind in a file no row of it lists", () => {
    const unlisted = registry([{ clave: "uno", ids: ["2-5-20"], line: 3 }]);
    expect(classify(hipotenusa, unlisted, rules)).toEqual({ kind: "unlisted", claves: ["uno", "dos"] });
  });

  it("calls new what no rule matches", () => {
    const other = difference({ hoot: value("1"), racket: value("2") });
    expect(classify(other, registry([{ clave: "uno", ids: ["1-5-hipotenusa"], line: 3 }]), rules)).toEqual({
      kind: "new",
    });
  });
});

describe("rulesWithoutRow", () => {
  it("names each rule whose key has no row", () => {
    expect(rulesWithoutRow(registry([{ clave: "dos", ids: [], line: 3 }]), rules)).toEqual([
      "the rule uno has no row in plan/desvios-r5rs.md",
    ]);
  });
});

describe("the report's text", () => {
  it("shows the form on one line, cut short", () => {
    expect(shortForm("(define (f x)\n    (* x\n  x))")).toBe("(define (f x) (* x x))");
    expect(shortForm("(abcdefghij)", 6)).toBe("(abcd…");
    expect(shortForm("(abcd)", 6)).toBe("(abcd)");
  });

  it("shows both observations, and the solution a test ran against", () => {
    expect(differenceText(hipotenusa)).toBe("line 9: (hipotenusa 3 4): Hoot ⇒ 5.0, Racket ⇒ 5");
    const test = difference({
      kind: "prueba",
      solution: "alternativa corta",
      form: '(probar "a" (f) 5)',
      hoot: { kind: "prueba", passed: false, obtained: "5.0" },
      racket: { kind: "prueba", passed: true, obtained: "5" },
    });
    expect(differenceText(test)).toBe(
      'line 9 (alternativa corta): (probar "a" (f) 5): Hoot ⇒ fails with 5.0, Racket ⇒ passes with 5',
    );
  });

  it("gives a row of the registry ready to paste, with its pipes escaped", () => {
    const d = difference({ form: "(f '|a|)", hoot: value("1"), racket: value("2") });
    expect(registryRow(d)).toBe(
      "| `?` | `(f '\\|a\\|)` | `2` | `1` | ?: completar la sección del informe | `1-5-hipotenusa` |",
    );
  });

  it("says what to do for each classification", () => {
    expect(classifiedText(hipotenusa, { kind: "known", clave: "dos" })).toBe(
      "line 9: (hipotenusa 3 4): Hoot ⇒ 5.0, Racket ⇒ 5 [dos]",
    );
    expect(classifiedText(hipotenusa, { kind: "unlisted", claves: ["uno", "dos"] })).toBe(
      "line 9: (hipotenusa 3 4): Hoot ⇒ 5.0, Racket ⇒ 5: a known kind (uno, dos) in a file its row does not list: " +
        "add `1-5-hipotenusa` to «Dónde» of the row uno of plan/desvios-r5rs.md",
    );
    expect(classifiedText(hipotenusa, { kind: "new" })).toBe(
      "line 9: (hipotenusa 3 4): Hoot ⇒ 5.0, Racket ⇒ 5: a new deviation; add a row to plan/desvios-r5rs.md " +
        "and a rule to src/core/deviations/rules.ts: " +
        "| `?` | `(hipotenusa 3 4)` | `5` | `5.0` | ?: completar la sección del informe | `1-5-hipotenusa` |",
    );
  });
});

describe("observations", () => {
  it("of a form: its value, a procedure, a promise, nothing, an error, no end, or not run", () => {
    const ok = {
      status: "ok",
      forms: [
        { values: ["1"], output: "" },
        { values: ["#<procedure:f>"], output: "" },
        { values: [], output: "" },
        { values: ["#<<promise>>"], output: "" },
        { values: ["#<promise>"], output: "" },
      ],
    } as const;
    expect([0, 1, 2, 3, 4].map((i) => formObserved(ok, i))).toEqual([
      { kind: "value", written: "1" },
      { kind: "procedimiento" },
      { kind: "nada" },
      { kind: "promesa" },
      { kind: "promesa" },
    ]);
    const failed = { status: "error", forms: [{ values: ["1"], output: "" }], output: "", message: "car" } as const;
    expect([0, 1, 2].map((i) => formObserved(failed, i))).toEqual([
      { kind: "value", written: "1" },
      { kind: "error", message: "car" },
      { kind: "sin-correr" },
    ]);
    expect(formObserved({ status: "interrupted", reason: "timeout", detail: "5 s" }, 0)).toEqual({
      kind: "no-termina",
    });
    expect(formObserved({ status: "interrupted", reason: "stopped", detail: "" }, 0)).toEqual({ kind: "sin-correr" });
  });

  it("of the tests of a run: one per test, those not run included", () => {
    const tests = testsObserved({
      tests: [{ passed: true, description: "a", obtained: "1", expected: "1" }],
      notRun: 2,
      total: 3,
      problem: null,
    });
    expect(tests).toEqual([
      { kind: "prueba", passed: true, obtained: "1" },
      { kind: "sin-correr" },
      { kind: "sin-correr" },
    ]);
  });

  it("are the same once printing is normalized, without comparing error messages", () => {
    const test = (passed: boolean, obtained: string): Observed => ({ kind: "prueba", passed, obtained });
    expect(sameObserved(value("#<procedure:f>"), value("#<procedure>"))).toBe(true);
    expect(sameObserved(value("5"), value("5.0"))).toBe(false);
    expect(sameObserved(value("(1 . #<<promise>>)"), value("(1 . #<promise>)"))).toBe(true);
    expect(sameObserved({ kind: "promesa" }, { kind: "promesa" })).toBe(true);
    expect(sameObserved({ kind: "promesa" }, { kind: "procedimiento" })).toBe(false);
    expect(sameObserved({ kind: "error", message: "a" }, { kind: "error", message: "b" })).toBe(true);
    expect(sameObserved({ kind: "error", message: "a" }, { kind: "nada" })).toBe(false);
    expect(sameObserved(test(false, "error: a"), test(false, "error: b"))).toBe(true);
    expect(sameObserved(test(false, "error: a"), test(true, "error: a"))).toBe(false);
    expect(sameObserved(test(true, "|ABC|"), test(true, "ABC"))).toBe(true);
    expect(sameObserved(test(true, "5"), test(true, "5.0"))).toBe(false);
    expect(sameObserved(test(true, "error: a"), test(true, "5"))).toBe(false);
    expect(sameObserved(test(true, "5"), value("5"))).toBe(false);
  });

  it("are shown in the report, and read by the rules", () => {
    const all: Observed[] = [
      value("1"),
      { kind: "procedimiento" },
      { kind: "promesa" },
      { kind: "nada" },
      { kind: "error", message: "m" },
      { kind: "no-termina" },
      { kind: "prueba", passed: true, obtained: "2" },
      { kind: "prueba", passed: false, obtained: "3" },
      { kind: "sin-correr" },
    ];
    expect(all.map(observedText)).toEqual([
      "1",
      "#<procedure>",
      "#<promise>",
      "(no value)",
      "error",
      "no-termina",
      "passes with 2",
      "fails with 3",
      "(not run)",
    ]);
    expect(all.map(valueText)).toEqual([
      "1",
      "procedimiento",
      "promesa",
      "nada",
      "error",
      "no-termina",
      "2",
      "3",
      "sin-correr",
    ]);
  });
});
