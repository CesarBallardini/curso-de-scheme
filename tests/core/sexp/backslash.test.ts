import { describe, expect, it } from "vitest";
import { backslashWritesLambda } from "../../../src/core/sexp/backslash.ts";

describe("backslashWritesLambda", () => {
  it("writes λ in code", () => {
    expect(backslashWritesLambda("")).toBe(true);
    expect(backslashWritesLambda("'(")).toBe(true);
    expect(backslashWritesLambda("'(λ x (")).toBe(true);
    expect(backslashWritesLambda("(define t '(")).toBe(true);
  });

  it("keeps the backslash of a character, and the character after #\\", () => {
    expect(backslashWritesLambda("(list #")).toBe(false);
    expect(backslashWritesLambda("(list #\\")).toBe(false);
    expect(backslashWritesLambda("#\\a ")).toBe(true);
    expect(backslashWritesLambda("#\\\\ ")).toBe(true);
    expect(backslashWritesLambda("#")).toBe(false);
  });

  it("writes λ after a # that starts something else", () => {
    expect(backslashWritesLambda("(list #t ")).toBe(true);
    expect(backslashWritesLambda("(vector-ref #(1 2) 0) '(")).toBe(true);
  });

  it("reads a character as one, even a quote, a semicolon or a bar", () => {
    expect(backslashWritesLambda('(list #\\" ')).toBe(true);
    expect(backslashWritesLambda("(list #\\; ")).toBe(true);
    expect(backslashWritesLambda("(list #\\| ")).toBe(true);
    expect(backslashWritesLambda("(list #\\#")).toBe(true);
  });

  it("keeps it inside a string, escapes included", () => {
    expect(backslashWritesLambda('"')).toBe(false);
    expect(backslashWritesLambda('"ab')).toBe(false);
    expect(backslashWritesLambda('"a\\')).toBe(false);
    expect(backslashWritesLambda('"a\\"b')).toBe(false);
    expect(backslashWritesLambda('"a\\\\" ')).toBe(true);
    expect(backslashWritesLambda('"a" ')).toBe(true);
  });

  it("keeps it in a line comment, until the line ends", () => {
    expect(backslashWritesLambda("; nota ")).toBe(false);
    expect(backslashWritesLambda('; "abierta\n')).toBe(true);
    expect(backslashWritesLambda("1 ; nota\n'(")).toBe(true);
  });

  it("keeps it in a block comment, nested ones included", () => {
    expect(backslashWritesLambda("#| nota ")).toBe(false);
    expect(backslashWritesLambda("#| a #| b |# c ")).toBe(false);
    expect(backslashWritesLambda("#| a #| b |# c |# ")).toBe(true);
    expect(backslashWritesLambda('#| "x |# ')).toBe(true);
    expect(backslashWritesLambda("#| a | b |# ")).toBe(true);
  });
});
