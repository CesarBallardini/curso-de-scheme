// α-equivalence of lambda terms written as Scheme data, the course's way:
// (λ x M) is an abstraction of one parameter, (M N) an application, a symbol
// a variable. Two terms are α-equivalent when they differ only in the names
// of their bound variables: (λ x (x y)) and (λ z (z y)) are, (λ x x) and
// (λ x y) are not, and neither are (λ x (λ y x)) and (λ y (λ y y)), where
// the renaming would capture the variable.
//
// The comparison takes any datum: every abstraction inside it binds its
// parameter in its body, and the rest is compared as is. So a list of terms
// is compared term by term, and whatever is not a well-formed abstraction,
// such as (λ x), (λ (x) x) or (a b c), is compared as plain data.

import { readScheme, SchemeReadError, type Datum } from "../sexp/reader.ts";

export const LAMBDA = "λ";

interface Abstraction {
  readonly parameter: string;
  readonly body: Datum;
}

/** The parameter and the body of an abstraction (λ x M), or null. */
function abstraction(datum: Datum): Abstraction | null {
  if (datum.kind !== "list" || datum.tail !== null || datum.items.length !== 3) return null;
  const [head, parameter, body] = datum.items;
  if (head?.kind !== "symbol" || head.name !== LAMBDA || parameter?.kind !== "symbol" || body === undefined) {
    return null;
  }
  return { parameter: parameter.name, body };
}

/** The variables bound around a datum, the innermost last. */
type Bound = readonly string[];

function sameItems(a: readonly Datum[], b: readonly Datum[], boundA: Bound, boundB: Bound): boolean {
  return (
    a.length === b.length &&
    a.every((item, i) => {
      const other = b[i];
      return other !== undefined && same(item, other, boundA, boundB);
    })
  );
}

function same(a: Datum, b: Datum, boundA: Bound, boundB: Bound): boolean {
  const absA = abstraction(a);
  const absB = abstraction(b);
  if (absA !== null || absB !== null) {
    return (
      absA !== null &&
      absB !== null &&
      same(absA.body, absB.body, [...boundA, absA.parameter], [...boundB, absB.parameter])
    );
  }
  switch (a.kind) {
    case "symbol": {
      if (b.kind !== "symbol") return false;
      // Bound by the same abstraction, or free with the same name.
      const binder = boundA.lastIndexOf(a.name);
      return binder === boundB.lastIndexOf(b.name) && (binder !== -1 || a.name === b.name);
    }
    case "list":
      return (
        b.kind === "list" &&
        sameItems(a.items, b.items, boundA, boundB) &&
        (a.tail === null || b.tail === null ? a.tail === b.tail : same(a.tail, b.tail, boundA, boundB))
      );
    case "vector":
      return b.kind === "vector" && sameItems(a.items, b.items, boundA, boundB);
    case "string":
      return b.kind === "string" && a.value === b.value;
    case "atom":
      return b.kind === "atom" && a.text === b.text;
  }
}

/** The single datum `text` holds, or null when it holds none, several or does not read. */
function single(text: string): Datum | null {
  try {
    const { data } = readScheme(text);
    return data.length === 1 ? (data[0] ?? null) : null;
  } catch (error) {
    if (error instanceof SchemeReadError) return null;
    throw error;
  }
}

/**
 * Two values, as the evaluator writes them, are equal up to the names of
 * their bound variables. False when either is not a single datum.
 */
export function alphaEquivalent(a: string, b: string): boolean {
  const left = single(a);
  const right = single(b);
  return left !== null && right !== null && same(left, right, [], []);
}
