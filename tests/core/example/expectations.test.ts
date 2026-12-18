import { describe, expect, it } from "vitest";
import { expectsError, parseExpectations } from "../../../src/core/example/expectations.ts";

describe("parseExpectations", () => {
  it("takes the ⇒ comment on the form's line or on the lines before the next form", () => {
    const source = "(+ 1 2)   ; ⇒ 3\n(define x 4)\n(* x\n   x)\n; un comentario\n; ⇒ 16\n(car '())  ;⇒ error\n";
    expect(parseExpectations(source)).toEqual([
      { index: 0, line: 1, source: "(+ 1 2)", expected: "3" },
      { index: 1, line: 2, source: "(define x 4)", expected: null },
      { index: 2, line: 3, source: "(* x\n   x)", expected: "16" },
      { index: 3, line: 7, source: "(car '())", expected: "error" },
    ]);
  });

  it("does not give a form the expectation of the next one", () => {
    expect(parseExpectations("a\nb ; ⇒ 2").map((e) => e.expected)).toEqual([null, "2"]);
  });

  it("keeps written values with spaces and strings", () => {
    expect(parseExpectations('(list 1 2) ; ⇒ (1 2)\n"x" ; ⇒ "x"').map((e) => e.expected)).toEqual(["(1 2)", '"x"']);
  });

  it("knows which forms expect an error", () => {
    const [a, b, c] = parseExpectations("a ; ⇒ error\nb ; ⇒ error: car\nc ; ⇒ errores");
    expect(expectsError(a!)).toBe(true);
    expect(expectsError(b!)).toBe(true);
    expect(expectsError(c!)).toBe(false);
  });
});
