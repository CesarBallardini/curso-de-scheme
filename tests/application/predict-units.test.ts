// The static checks read the rows of an exercise's tables by what they are:
// classifications as code never run, rows meant to fail without the
// undefined-name rule, and rows marked `; contraejemplo` not at all.

import { describe, expect, it } from "vitest";
import { checkRules } from "../../src/application/check-rules.ts";
import { PURITY_RULES } from "../../src/core/checks/purity-rules.ts";
import { R5RS_RULES } from "../../src/core/checks/r5rs.ts";
import { MemorySources } from "../support/memory-sources.ts";

const FILE = `; fuentes: X
;;; contexto
(define x 2)
;;; predecir
(+ x 1)        ; ⇒ 3
perimetro      ; ⇒ error
(vector-fill!
  v 0)         ; ⇒ ERROR
(sin-definir 1) ; ⇒ 1
(set-car! x 1) ; ⇒ 1
; contraejemplo
(cond (> 2 5) (+ 2 5) (* 2 5)) ; ⇒ 10
;;; clasificar
; opciones: a, b
(do ((i 0)) (#t)) ; ⇒ a
(set! x 1)     ; ⇒ b
(f y)          ; ⇒ a
;;; escribir
; ? Algo
(otra-sin-definir x)
`;

function report(files: Record<string, string>, check: "pureza" | "parte-1") {
  const memory = new MemorySources(files);
  const sources = { exercises: memory, examples: memory, pages: memory };
  return check === "pureza" ? checkRules(check, PURITY_RULES, sources) : checkRules(check, R5RS_RULES, sources);
}

const rule = (problem: string): string => problem.replace(/\] .*/, "]");

describe("partOneUnits for a file with tables", () => {
  const files = { "ejercicios/capitulo-01/1-1-01-tablas.scm": FILE };
  const path = "ejercicios/capitulo-01/1-1-01-tablas.scm";

  it("checks names in the rows that run and in the answers to write, not in classifications or rows meant to fail", () => {
    const result = report(files, "parte-1");
    expect(result.sections.map((s) => [s.label, s.problems.map(rule)])).toEqual([
      [path, ["line 9: [r5rs]", "line 20: [r5rs]"]],
      [`${path} (classifications)`, []],
      [`${path} (rows meant to fail)`, []],
    ]);
  });

  it("checks purity everywhere but in a row marked contraejemplo", () => {
    const result = report(files, "pureza");
    expect(result.sections.map((s) => [s.label, s.problems.map(rule)])).toEqual([
      [path, ["line 10: [mutation]"]],
      [`${path} (classifications)`, ["line 16: [mutation]"]],
      [`${path} (rows meant to fail)`, ["line 7: [mutation]"]],
    ]);
  });

  it("keeps the forbidden forms out of a row meant to fail", () => {
    const failing = "; fuentes: X\n;;; predecir\n(do ((i 0)) (#t) nada) ; ⇒ error\n";
    const result = report({ [path]: failing }, "parte-1");
    expect(result.sections.map((s) => [s.label, s.problems.map(rule)])).toEqual([
      [path, []],
      [`${path} (rows meant to fail)`, ["line 3: [excluded]"]],
    ]);
  });

  it("reads a file whole when it does not parse", () => {
    const broken = "; fuentes: X\n;;; predecir\n(set! y 1) ; ⇒\n";
    const result = report({ "ejercicios/capitulo-01/1-1-02-b.scm": broken }, "pureza");
    expect(result.sections.map((s) => [s.label, s.problems.map(rule)])).toEqual([
      ["ejercicios/capitulo-01/1-1-02-b.scm", ["line 3: [mutation]"]],
    ]);
  });
});
