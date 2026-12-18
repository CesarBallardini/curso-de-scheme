import { describe, expect, it } from "vitest";
import { alphaEquivalent } from "../../../src/core/predict/alpha.ts";

describe("alphaEquivalent", () => {
  it("accepts identical terms", () => {
    expect(alphaEquivalent("x", "x")).toBe(true);
    expect(alphaEquivalent("(λ x x)", "(λ x x)")).toBe(true);
    expect(alphaEquivalent("((λ x (x y)) z)", "((λ x (x y)) z)")).toBe(true);
  });

  it("accepts a renaming of the bound variables", () => {
    expect(alphaEquivalent("(λ x x)", "(λ y y)")).toBe(true);
    expect(alphaEquivalent("(λ x (x y))", "(λ z (z y))")).toBe(true);
    expect(alphaEquivalent("((λ x x) (λ y y))", "((λ a a) (λ b b))")).toBe(true);
    expect(alphaEquivalent("(λ x (λ y (x y)))", "(λ y (λ x (y x)))")).toBe(true);
    expect(alphaEquivalent("(λ x (λ y (x y)))", "(λ y (λ x (x y)))")).toBe(false);
  });

  it("rejects a renaming that captures a variable", () => {
    expect(alphaEquivalent("(λ x (λ y x))", "(λ y (λ y y))")).toBe(false);
    expect(alphaEquivalent("(λ x (x y))", "(λ y (y y))")).toBe(false);
  });

  it("binds a variable to the innermost abstraction that names it", () => {
    expect(alphaEquivalent("(λ x (λ x x))", "(λ y (λ z z))")).toBe(true);
    expect(alphaEquivalent("(λ x (λ x x))", "(λ y (λ z y))")).toBe(false);
    expect(alphaEquivalent("(λ x ((λ x x) x))", "(λ a ((λ b b) a))")).toBe(true);
  });

  it("keeps the names of the free variables", () => {
    expect(alphaEquivalent("x", "y")).toBe(false);
    expect(alphaEquivalent("(λ x (x y))", "(λ x (x z))")).toBe(false);
    expect(alphaEquivalent("(x y)", "(x y)")).toBe(true);
    expect(alphaEquivalent("(x y)", "(y x)")).toBe(false);
  });

  it("tells a bound variable from a free one with the same name", () => {
    expect(alphaEquivalent("(λ x x)", "(λ y x)")).toBe(false);
    expect(alphaEquivalent("(λ y x)", "(λ x x)")).toBe(false);
    expect(alphaEquivalent("(λ y x)", "(λ z x)")).toBe(true);
  });

  it("compares the rest of a value as plain data, terms inside it up to renaming", () => {
    expect(alphaEquivalent("((λ x x) (λ y y) z)", "((λ a a) (λ b b) z)")).toBe(true);
    expect(alphaEquivalent("((λ x x) . 3)", "((λ y y) . 3)")).toBe(true);
    expect(alphaEquivalent("((λ x x) . 3)", "((λ y y) . 4)")).toBe(false);
    expect(alphaEquivalent("((λ x x) . 3)", "((λ y y))")).toBe(false);
    expect(alphaEquivalent("((λ x x))", "((λ y y) . 3)")).toBe(false);
    expect(alphaEquivalent("#((λ x x) 1)", "#((λ y y) 1)")).toBe(true);
    expect(alphaEquivalent("#((λ x x) 1)", "((λ y y) 1)")).toBe(false);
    expect(alphaEquivalent('("λ" (λ x x))', '("λ" (λ y y))')).toBe(true);
    expect(alphaEquivalent('"a"', '"b"')).toBe(false);
    expect(alphaEquivalent('"a"', "a")).toBe(false);
    expect(alphaEquivalent("(1 2)", "(1 2 3)")).toBe(false);
    expect(alphaEquivalent("()", "()")).toBe(true);
  });

  it("compares what is not a well-formed term as plain data", () => {
    expect(alphaEquivalent("(λ x)", "(λ x)")).toBe(true);
    expect(alphaEquivalent("(λ x)", "(λ y)")).toBe(false);
    expect(alphaEquivalent("(λ (x) x)", "(λ (x) x)")).toBe(true);
    expect(alphaEquivalent("(λ (x) x)", "(λ (y) y)")).toBe(false);
    expect(alphaEquivalent("(λ x x x)", "(λ y y y)")).toBe(false);
    expect(alphaEquivalent("(λ x . x)", "(λ y . y)")).toBe(false);
    // An improper list of three items and a tail binds nothing either.
    expect(alphaEquivalent("(λ x x . z)", "(λ y y . z)")).toBe(false);
    expect(alphaEquivalent("(λ x x . z)", "(λ x x . z)")).toBe(true);
    expect(alphaEquivalent("(lambda x x)", "(lambda y y)")).toBe(false);
    expect(alphaEquivalent("(a b c)", "(a b c)")).toBe(true);
    expect(alphaEquivalent("(a b c)", "(a b d)")).toBe(false);
    expect(alphaEquivalent("3", "3")).toBe(true);
    expect(alphaEquivalent("3", "3.0")).toBe(false);
    expect(alphaEquivalent("#t", "#t")).toBe(true);
  });

  it("never equates an abstraction and something else", () => {
    expect(alphaEquivalent("(λ x x)", "(λ (x) x)")).toBe(false);
    expect(alphaEquivalent("(λ (x) x)", "(λ x x)")).toBe(false);
    expect(alphaEquivalent("(λ x x)", "x")).toBe(false);
    expect(alphaEquivalent("x", "(λ x x)")).toBe(false);
    // Nor a variable and a value of another kind.
    expect(alphaEquivalent("(λ x x)", "(λ x 3)")).toBe(false);
    expect(alphaEquivalent("y", '"y"')).toBe(false);
    expect(alphaEquivalent("(λ x x)", "(μ x x)")).toBe(false);
  });

  it("is false, never an error, when a text is not a single datum", () => {
    expect(alphaEquivalent("", "")).toBe(false);
    expect(alphaEquivalent("x y", "x y")).toBe(false);
    expect(alphaEquivalent("(λ x x", "(λ x x")).toBe(false);
    expect(alphaEquivalent("(λ x x)", ")")).toBe(false);
    expect(alphaEquivalent("#<procedure>", "#<procedure>")).toBe(true);
    expect(alphaEquivalent("#<procedure f (x)>", "#<procedure f (x)>")).toBe(false);
  });
});
