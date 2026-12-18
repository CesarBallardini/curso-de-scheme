import { describe, expect, it } from "vitest";
import { alphaEquivalent } from "../../../src/core/predict/alpha.ts";
import { betaEquivalent, freshName, MAX_SIZE, MAX_STEPS, normalForm } from "../../../src/core/predict/beta.ts";

const OMEGA = "((λ x (x x)) (λ x (x x)))";
const I = "(λ x x)";
const K = "(λ x (λ y x))";
const SUCC = "(λ n (λ f (λ x (f ((n f) x)))))";
const ONE = "(λ f (λ x (f x)))";
const TWO = "(λ f (λ x (f (f x))))";

/** The Church numeral n. */
function church(n: number): string {
  return `(λ f (λ x ${"(f ".repeat(n)}x${")".repeat(n)}))`;
}

/** `term` inside k applications of the identity, each one β-step. */
function identities(k: number, term: string): string {
  return "((λ w w) ".repeat(k) + term + ")".repeat(k);
}

/** The normal form's text, or the kind of failure. */
function normal(text: string): string {
  const result = normalForm(text);
  return result.kind === "normal" ? result.text : result.kind;
}

describe("normalForm", () => {
  it("leaves a normal form as it is", () => {
    expect(normal("x")).toBe("x");
    expect(normal(I)).toBe("(λ x x)");
    expect(normal("(x (λ y y))")).toBe("(x (λ y y))");
  });

  it("reduces in normal order, also under an abstraction", () => {
    expect(normal("((λ x x) y)")).toBe("y");
    expect(normal("(λ z ((λ x x) z))")).toBe("(λ z z)");
    expect(normal("(f ((λ x x) y))")).toBe("(f y)");
    expect(alphaEquivalent(normal(`(${SUCC} ${ONE})`), TWO)).toBe(true);
  });

  it("renames a binder that would capture a free variable of the argument", () => {
    const result = normal("((λ x (λ y (x y))) y)");
    expect(result).toBe("(λ y1 (y y1))");
    expect(alphaEquivalent(result, "(λ z (y z))")).toBe(true);
    expect(alphaEquivalent(result, "(λ y (y y))")).toBe(false);
    // The fresh name skips a name free in the body.
    expect(normal("((λ x (λ y (x (y y1)))) y)")).toBe("(λ y2 (y (y2 y1)))");
    // A binder that does not capture keeps its name.
    expect(normal("((λ x (λ y (x y))) z)")).toBe("(λ y (z y))");
    // Nothing to replace below a binder that does not see x: no renaming either.
    expect(normal("((λ x (λ y y)) y)")).toBe("(λ y y)");
    // Nor when the binder's name is bound, not free, in the argument, or x only bound in the body.
    expect(normal("((λ x (λ y (λ x x))) (λ y y))")).toBe("(λ y (λ x x))");
    expect(normal("((λ x (λ y (λ x x))) y)")).toBe("(λ y (λ x x))");
  });

  it("renames an inner binder that would capture the fresh name of an outer one", () => {
    // y becomes y1, and the inner y1 must not capture it.
    const result = normal("((λ x (λ y (λ y1 (x y)))) y)");
    expect(result).toBe("(λ y1 (λ y2 (y y1)))");
    expect(alphaEquivalent(result, "(λ a (λ b (y a)))")).toBe(true);
  });

  it("respects shadowing, nested binders of the same name included", () => {
    expect(normal("((λ x (λ x x)) y)")).toBe("(λ x x)");
    const nested = normal("((λ x (λ y (λ y (x y)))) y)");
    expect(alphaEquivalent(nested, "(λ a (λ b (y b)))")).toBe(true);
    expect(alphaEquivalent(nested, "(λ a (λ b (y a)))")).toBe(false);
    expect(alphaEquivalent(normal("((λ x (λ y ((λ x (x y)) x))) (y x))"), "(λ b ((y x) b))")).toBe(true);
  });

  it("gives up on a term with no normal form, by steps or by size", () => {
    expect(normal(OMEGA)).toBe("limit");
    expect(normal(`(${I} ${OMEGA})`)).toBe("limit");
    expect(normal("((λ x ((x x) x)) (λ x ((x x) x)))")).toBe("limit");
    expect(MAX_STEPS).toBe(1000);
    expect(MAX_SIZE).toBe(2000);
  });

  it("allows exactly MAX_STEPS steps", () => {
    // 2^8 applications of the identity to z take 768 steps (counted), and each
    // identity around the term one more: 232 of them make 1000.
    const base = `(((${church(8)} ${church(2)}) ${I}) z)`;
    expect(normal(identities(232, base))).toBe("z");
    expect(normal(identities(233, base))).toBe("limit");
  });

  it("allows terms of exactly MAX_SIZE nodes", () => {
    // (λ y (x x … x)): one abstraction, n variables and n - 1 applications.
    const sized = (n: number): string => `(λ y (${Array.from({ length: n }, () => "x").join(" ")}))`;
    expect(normalForm(sized(1000)).kind).toBe("normal");
    expect(normalForm(sized(1001)).kind).toBe("limit");
  });

  it("reaches the normal form in normal order when an argument has none", () => {
    expect(normal(`((${K} ${I}) ${OMEGA})`)).toBe("(λ x x)");
    expect(normal(`((λ x z) ${OMEGA})`)).toBe("z");
  });

  it("calls not-a-term what is not a single well-formed term", () => {
    for (const text of ["(λ x)", "(λ (x) x)", "(λ x x x)", "(λ x . x)", "(a . b)", "()", "(x)", '"x"', "#t"]) {
      expect(normal(text), text).toBe("not-a-term");
    }
    expect(normal("#\\a")).toBe("not-a-term");
    expect(normal("λ")).toBe("not-a-term");
    expect(normal("(λ λ x)")).toBe("not-a-term");
    expect(normal("(λ 3 x)")).toBe("not-a-term");
    expect(normal("(λ x (λ y))")).toBe("not-a-term");
    expect(normal("((λ y) x)")).toBe("not-a-term");
    expect(normal("(x (λ y))")).toBe("not-a-term");
    expect(normal("(x y (λ y))")).toBe("not-a-term");
    expect(normal("#(x y)")).toBe("not-a-term");
    expect(normal("x y")).toBe("not-a-term");
    expect(normal("(x")).toBe("not-a-term");
    expect(normal("(f x . y)")).toBe("not-a-term");
  });

  it("reads an application of more than one argument curried, as ((M N1) N2)", () => {
    expect(normal("(a b c)")).toBe("((a b) c)");
    expect(normal("((λ x (λ y (y x))) a b)")).toBe("(b a)");
    expect(betaEquivalent("(f a b)", "((f a) b)")).toBe("same");
    expect(betaEquivalent("(f a b)", "(f (a b))")).toBe("different");
  });

  it("takes numbers as constants: never bound, renamed or reduced (no δ)", () => {
    expect(normal("3")).toBe("3");
    expect(normal("((λ x (+ x 5)) 3)")).toBe("((+ 3) 5)");
    expect(betaEquivalent("((λ x (+ x 5)) 3)", "(+ 3 5)")).toBe("same");
    expect(betaEquivalent("((λ x (+ x 5)) 3)", "8")).toBe("different");
    expect(betaEquivalent("((λ y (+ y 5)) 3)", "((λ x (+ x 5)) 3)")).toBe("same");
    expect(betaEquivalent("(+ 3 5)", "(+ 3 5.0)")).toBe("different");
    expect(normal("((λ x (λ y (x y 2))) y)")).toBe("(λ y1 ((y y1) 2))");
    expect(normal("((λ x x) 2.5)")).toBe("2.5");
    expect(normal("(3 x)")).toBe("(3 x)");
  });
});

describe("freshName", () => {
  it("numbers the name without its final digits, skipping what is taken", () => {
    expect(freshName("y", new Set(["y"]))).toBe("y1");
    expect(freshName("y", new Set(["y1", "y2"]))).toBe("y3");
    expect(freshName("x12", new Set(["x1"]))).toBe("x2");
    expect(freshName("+", new Set())).toBe("v1");
    expect(freshName("-", new Set(["v1"]))).toBe("v2");
    expect(freshName(".", new Set())).toBe("v1");
    expect(freshName("+a", new Set())).toBe("+a1");
    expect(freshName("a-", new Set())).toBe("a-1");
    expect(freshName("a1b", new Set())).toBe("a1b1");
  });
});

describe("betaEquivalent", () => {
  it("accepts a redex that reduces to the value", () => {
    expect(betaEquivalent(`(${I} ${I})`, I)).toBe("same");
    expect(betaEquivalent("((λ z z) (λ y y))", I)).toBe("same");
  });

  it("accepts Church TRUE written two ways", () => {
    expect(betaEquivalent("(λ t (λ f t))", K)).toBe("same");
    expect(betaEquivalent(`(${I} (λ a (λ b a)))`, K)).toBe("same");
    expect(betaEquivalent("(λ a (λ b b))", K)).toBe("different");
  });

  it("accepts succ applied to 1 for the numeral 2", () => {
    expect(betaEquivalent(`(${SUCC} ${ONE})`, TWO)).toBe("same");
    expect(betaEquivalent(TWO, `(${SUCC} ${ONE})`)).toBe("same");
    expect(betaEquivalent(`(${SUCC} ${TWO})`, TWO)).toBe("different");
  });

  it("does not let a substitution capture", () => {
    expect(betaEquivalent("((λ x (λ y (x y))) y)", "(λ z (y z))")).toBe("same");
    expect(betaEquivalent("((λ x (λ y (x y))) y)", "(λ y (y y))")).toBe("different");
  });

  it("tells which side does not reach a normal form, unless both are α-equivalent as written", () => {
    expect(betaEquivalent(OMEGA, I)).toBe("answer-limit");
    expect(betaEquivalent(I, OMEGA)).toBe("value-limit");
    expect(betaEquivalent(OMEGA, OMEGA)).toBe("same");
    expect(betaEquivalent("((λ a (a a)) (λ b (b b)))", OMEGA)).toBe("same");
    expect(betaEquivalent(`(${I} ${OMEGA})`, OMEGA)).toBe("value-limit");
    expect(betaEquivalent(`((${K} ${I}) ${OMEGA})`, "(λ q q)")).toBe("same");
  });

  it("compares what is not a well-formed term up to α only", () => {
    expect(betaEquivalent("(λ (x) x)", "(λ (x) x)")).toBe("same");
    expect(betaEquivalent("(λ (x) x)", "(λ (y) y)")).toBe("different");
    expect(betaEquivalent('("a" b)', '("a" b)')).toBe("same");
    expect(betaEquivalent('("a" b)', '("a" c)')).toBe("different");
    expect(betaEquivalent(`(${I} y)`, "(λ x)")).toBe("different");
    expect(betaEquivalent("(λ x)", `(${I} y)`)).toBe("different");
    expect(betaEquivalent("#t", "#f")).toBe("different");
    expect(betaEquivalent(OMEGA, "(λ x)")).toBe("different");
  });
});
