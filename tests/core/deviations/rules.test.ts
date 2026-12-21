import { describe, expect, it } from "vitest";
import type { Difference } from "../../../src/core/deviations/difference.ts";
import { DEVIATION_RULES, differingTokens } from "../../../src/core/deviations/rules.ts";
import { difference, value } from "../../support/differences.ts";

/** The keys of the rules that match. */
function claves(d: Difference): string[] {
  return DEVIATION_RULES.filter((rule) => rule.matches(d)).map((rule) => rule.clave);
}

const values = (hoot: string, racket: string, fields: Partial<Difference> = {}): Difference =>
  difference({ hoot: value(hoot), racket: value(racket), ...fields });

describe("differingTokens", () => {
  it("pairs the tokens that differ, Hoot's first", () => {
    expect(differingTokens(values("(3.0 2.0 x)", "(3 2 x)"))).toEqual([
      ["3.0", "3"],
      ["2.0", "2"],
    ]);
  });

  it("gives nothing when the shapes differ, and an empty list for equal values", () => {
    expect(differingTokens(values("(1 2)", "(1 (2))"))).toBeNull();
    expect(differingTokens(values("(1 2)", "(1 2)"))).toEqual([]);
  });

  it("reads a test's obtained value and a word for any other outcome", () => {
    const d = difference({
      hoot: { kind: "prueba", passed: true, obtained: "5.0" },
      racket: { kind: "error", message: "x" },
    });
    expect(differingTokens(d)).toEqual([["5.0", "error"]]);
  });
});

describe("the rules of the known deviations", () => {
  it("sqrt-exacta: Hoot's inexact value of Racket's exact one, in a program with sqrt or expt", () => {
    expect(claves(values("5.0", "5"))).toEqual(["sqrt-exacta", "resultado-exacto"]);
    expect(claves(values("(3.0 -1.0)", "(3 -1)"))).toContain("sqrt-exacta");
    expect(claves(values("0.5", "1/2", { program: "(expt 4 1/2)" }))).toContain("sqrt-exacta");
    expect(claves(values("5.0", "5", { program: "(* 5 1)" }))).toEqual(["resultado-exacto"]);
  });

  it("resultado-exacto: only an exact Racket value and the same number inexact in Hoot", () => {
    for (const [hoot, racket] of [
      ["5.1", "5"],
      ["5", "5"],
      ["5.0", "5.0"],
      ["0.5", "1/3"],
      ["abc", "5"],
      ["5e0x", "5"],
    ] as const) {
      expect(claves(values(hoot, racket)), `${hoot} ${racket}`).not.toContain("resultado-exacto");
    }
    expect(claves(values("1e3", "1000"))).toContain("resultado-exacto");
    expect(claves(values("0.0", "0"))).toContain("resultado-exacto");
  });

  it("precision-inexacta: inexact values that differ in their last digits, after a transcendental function", () => {
    const fibonacci = { program: "(expt 1.618 10)" };
    expect(claves(values("55.00000000000001", "55.000000000000014", fibonacci))).toEqual(["precision-inexacta"]);
    expect(claves(values("2.9999999999999996", "3.0", fibonacci))).toEqual(["precision-inexacta"]);
    expect(claves(values("55.00000000000001", "55.000000000000014", { program: "(/ 1.1 3)" }))).toEqual([]);
    expect(claves(values("55.1", "55.2", fibonacci))).toEqual([]);
    expect(claves(values("55", "56", fibonacci))).toEqual([]);
    expect(claves(values("0.0", "-0.0", { program: "(sin 0.0)" }))).not.toContain("precision-inexacta");
  });

  it("sqrt-negativa: +nan.0 in Hoot where Racket gives a complex", () => {
    expect(claves(values("(+nan.0 +nan.0)", "(0+1i 0-1i)"))).toContain("sqrt-negativa");
    expect(claves(values("+nan.0", "1.5-2.5i"))).toContain("sqrt-negativa");
    expect(claves(values("+nan.0", "2"))).not.toContain("sqrt-negativa");
    expect(claves(values("1.0", "0+1i"))).not.toContain("sqrt-negativa");
  });

  it("cond-sin-else: #<unspecified> and #<void>, in a program with cond or case", () => {
    expect(claves(values("(#<unspecified>)", "(#<void>)", { program: "(list (cond (#f 1)))" }))).toEqual([
      "cond-sin-else",
    ]);
    expect(claves(values("(#<unspecified>)", "(#<void>)", { program: "(list (if #f #f))" }))).toEqual([]);
    expect(claves(values("(#<unspecified>)", "(1)", { program: "(cond (#f 1))" }))).toEqual([]);
  });

  it("mayusculas: the form has a symbol with capitals, not a string or a character", () => {
    expect(claves(values("#f", "#t", { form: "(eq? 'Hola 'hola)" }))).toEqual(["mayusculas"]);
    expect(claves(values("#f", "#t", { form: '(string=? "Hola" "hola")' }))).toEqual([]);
    expect(claves(values("#f", "#t", { form: "(char=? #\\H #\\h)" }))).toEqual([]);
    expect(claves(values("#f", "#t", { form: "(eq? 'Hola" }))).toEqual([]);
    // Nested data are searched too: a vector, and the tail of a dotted pair.
    expect(claves(values("#f", "#t", { form: "(equal? '#(Hola) '#(hola))" }))).toEqual(["mayusculas"]);
    expect(claves(values("#f", "#t", { form: "(equal? '(a . Hola) '(a . hola))" }))).toEqual(["mayusculas"]);
  });

  it("cadenas-literales: a literal string compared with eqv?, memv, assv or case", () => {
    expect(claves(values("#f", '("mate")', { form: '(memv "mate" (list "mate"))' }))).toEqual(["cadenas-literales"]);
    expect(claves(values("x", "y", { form: '(case "si" (("si") \'x) (else \'y))' }))).toEqual(["cadenas-literales"]);
    expect(claves(values("#f", "#t", { form: '(equal? "a" "a")' }))).toEqual([]);
    expect(claves(values("#f", "#t", { form: "(eqv? 'a 'a)" }))).toEqual([]);
  });

  it("complejos-exactos: an exact complex in a value or in the program", () => {
    expect(claves(values("2.0+3.0i", "2+3i", { form: "z", program: "z" }))).toEqual(["complejos-exactos"]);
    expect(claves(values("#t", "#f", { form: "(inexact? z)", program: "(define z 1/2-3i)\n(inexact? z)" }))).toEqual([
      "complejos-exactos",
    ]);
    expect(claves(values("(1 -i)", "(2 +i)", { program: "(f)" }))).toEqual(["complejos-exactos"]);
    expect(claves(values("#t", "#f", { program: "(define z 2.0+3i)" }))).toEqual([]);
  });

  it("cero-negativo: 0.0 in Hoot where Racket writes -0.0", () => {
    expect(claves(values("0.0", "-0.0", { program: "(- 0.0)" }))).toEqual(["cero-negativo"]);
    expect(claves(values("-0.0", "0.0", { program: "(- 0.0)" }))).toEqual([]);
  });

  it("need at least one differing token", () => {
    expect(claves(values("(1 2)", "(1 (2))", { form: "x" }))).toEqual([]);
    expect(claves(difference({ hoot: { kind: "nada" }, racket: { kind: "nada" }, form: "x" }))).toEqual([]);
  });

  it("have unique kebab-case keys", () => {
    const keys = DEVIATION_RULES.map((r) => r.clave);
    expect(new Set(keys).size).toBe(keys.length);
    expect(keys.every((k) => /^[a-z0-9]+(-[a-z0-9]+)*$/.test(k))).toBe(true);
  });
});
