// β-reduction of lambda terms written as Scheme data, for the tables marked
// `; comparar: beta`: two terms are taken as equal when both reach a β-normal
// form and the two normal forms are α-equivalent (alpha.ts).
//
// A term is the course's syntax and nothing else: a symbol other than λ (a
// variable), a number (a constant, never bound, renamed or reduced: there is
// no δ-rule, so (+ 3 5) is a normal form), (λ x M) with exactly one parameter
// (an abstraction), or (M N) (an application); (M N1 N2 …) is read curried,
// as ((M N1) N2) …, so that (λ x (+ x 5)) is a term. Reduction is in normal order,
// the leftmost outermost redex first, which reaches the normal form whenever
// there is one. Substitution [N/x]M never captures: a binder of M that would
// capture a free variable of N is renamed first, to the first of x1, x2, …
// (from the binder's name without its final digits) that is free in neither
// term. The work is bounded: MAX_STEPS reductions, and terms of at most
// MAX_SIZE nodes on the way.

import { readScheme, SchemeReadError, type Datum } from "../sexp/reader.ts";
import { alphaEquivalent, LAMBDA } from "./alpha.ts";

/** The most β-steps a term may take to reach its normal form. */
export const MAX_STEPS = 1000;
/** The most nodes (variables, constants, abstractions, applications) a term may have on the way. */
export const MAX_SIZE = 2000;

type Term =
  | { readonly kind: "var"; readonly name: string }
  | { readonly kind: "const"; readonly text: string }
  | { readonly kind: "abs"; readonly parameter: string; readonly body: Term }
  | { readonly kind: "app"; readonly operator: Term; readonly operand: Term };

/** The term a datum writes, or null when it is not a well-formed term. */
function term(datum: Datum): Term | null {
  if (datum.kind === "symbol") return datum.name === LAMBDA ? null : { kind: "var", name: datum.name };
  // The reader makes an atom of a number or of #-syntax (booleans, characters): only numbers are constants.
  if (datum.kind === "atom") return datum.text.startsWith("#") ? null : { kind: "const", text: datum.text };
  if (datum.kind !== "list" || datum.tail !== null) return null;
  const [first, second, third] = datum.items;
  if (first?.kind === "symbol" && first.name === LAMBDA) {
    if (datum.items.length !== 3 || second?.kind !== "symbol" || second.name === LAMBDA || third === undefined) {
      return null;
    }
    const body = term(third);
    return body === null ? null : { kind: "abs", parameter: second.name, body };
  }
  if (datum.items.length < 2) return null;
  let result: Term | null = null;
  for (const item of datum.items) {
    const next = term(item);
    if (next === null) return null;
    result = result === null ? next : { kind: "app", operator: result, operand: next };
  }
  return result;
}

function readTerm(text: string): Term | null {
  try {
    const { data } = readScheme(text);
    return data.length === 1 && data[0] !== undefined ? term(data[0]) : null;
  } catch (error) {
    if (error instanceof SchemeReadError) return null;
    throw error;
  }
}

function written(t: Term): string {
  switch (t.kind) {
    case "var":
      return t.name;
    case "const":
      return t.text;
    case "abs":
      return `(${LAMBDA} ${t.parameter} ${written(t.body)})`;
    case "app":
      return `(${written(t.operator)} ${written(t.operand)})`;
  }
}

function size(t: Term): number {
  switch (t.kind) {
    case "var":
    case "const":
      return 1;
    case "abs":
      return 1 + size(t.body);
    case "app":
      return 1 + size(t.operator) + size(t.operand);
  }
}

function free(t: Term, into = new Set<string>()): Set<string> {
  if (t.kind === "var") {
    into.add(t.name);
  } else if (t.kind === "app") {
    free(t.operator, into);
    free(t.operand, into);
  } else if (t.kind === "abs") {
    const inner = free(t.body);
    inner.delete(t.parameter);
    for (const name of inner) into.add(name);
  }
  return into;
}

/**
 * The first of name1, name2, … (from `name` without its final digits) not in
 * `taken`; v1, v2, … for +, - and ., which would read as numbers.
 */
export function freshName(name: string, taken: ReadonlySet<string>): string {
  const stem = name.replace(/\d+$/, "");
  const base = /^[+.-]$/.test(stem) ? "v" : stem;
  for (let k = 1; ; k++) {
    const candidate = `${base}${String(k)}`;
    if (!taken.has(candidate)) return candidate;
  }
}

/** [n/x]m, renaming the binders of m that would capture a variable of `freeInN`. */
function substitute(m: Term, x: string, n: Term, freeInN: ReadonlySet<string>): Term {
  switch (m.kind) {
    case "var":
      return m.name === x ? n : m;
    case "const":
      return m;
    case "app":
      return {
        kind: "app",
        operator: substitute(m.operator, x, n, freeInN),
        operand: substitute(m.operand, x, n, freeInN),
      };
    case "abs": {
      if (m.parameter === x) return m;
      if (!freeInN.has(m.parameter)) return { ...m, body: substitute(m.body, x, n, freeInN) };
      const freeInBody = free(m.body);
      if (!freeInBody.has(x)) return m;
      const fresh = freshName(m.parameter, new Set([...freeInN, ...freeInBody, x]));
      const renamed = substitute(m.body, m.parameter, { kind: "var", name: fresh }, new Set([fresh]));
      return { kind: "abs", parameter: fresh, body: substitute(renamed, x, n, freeInN) };
    }
  }
}

/**
 * One step of normal order (the leftmost outermost redex), or null for a
 * normal form. An η-rule or a δ-rule, when a section needs one, is one more
 * case here, behind its own `; comparar:` value.
 */
function step(t: Term): Term | null {
  if (t.kind === "var" || t.kind === "const") return null;
  if (t.kind === "abs") {
    const body = step(t.body);
    return body === null ? null : { ...t, body };
  }
  if (t.operator.kind === "abs") {
    return substitute(t.operator.body, t.operator.parameter, t.operand, free(t.operand));
  }
  const operator = step(t.operator);
  if (operator !== null) return { ...t, operator };
  const operand = step(t.operand);
  return operand === null ? null : { ...t, operand };
}

export type NormalForm =
  | { readonly kind: "normal"; /** The normal form, written. */ readonly text: string }
  /** More than MAX_STEPS steps, or a term past MAX_SIZE nodes. */
  | { readonly kind: "limit" }
  /** The text is not a single well-formed term. */
  | { readonly kind: "not-a-term" };

/** The β-normal form of the term `text` writes, in normal order and within the limits. */
export function normalForm(text: string): NormalForm {
  let current = readTerm(text);
  if (current === null) return { kind: "not-a-term" };
  for (let steps = 0; steps <= MAX_STEPS; steps++) {
    if (size(current) > MAX_SIZE) return { kind: "limit" };
    const next = step(current);
    if (next === null) return { kind: "normal", text: written(current) };
    current = next;
  }
  return { kind: "limit" };
}

export type BetaComparison =
  /** α-equivalent as written, or both reach α-equivalent normal forms. */
  | "same"
  | "different"
  /** The answer does not reach a normal form within the limits. */
  | "answer-limit"
  /** The value it is compared with does not. */
  | "value-limit";

/**
 * An answer and a value, as the evaluator writes them, compared as lambda
 * terms up to β-reduction. A text that is not a well-formed term is compared
 * up to α only.
 */
export function betaEquivalent(answer: string, value: string): BetaComparison {
  if (alphaEquivalent(answer, value)) return "same";
  const expected = normalForm(value);
  const given = normalForm(answer);
  if (expected.kind === "not-a-term" || given.kind === "not-a-term") return "different";
  if (expected.kind === "limit") return "value-limit";
  if (given.kind === "limit") return "answer-limit";
  return alphaEquivalent(given.text, expected.text) ? "same" : "different";
}
