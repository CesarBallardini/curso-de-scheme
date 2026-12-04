// The known kinds of deviation, one rule per key (the `Clave` column of
// plan/desvios-r5rs.md). A rule says whether a difference is of its kind,
// from the form, the program and the two values; it is precise, so that a
// second deviation of another kind in the same file is still reported.
// Keys of the registry without a rule (a behaviour both implementations
// share, a deviation Hoot no longer has) are documentation only.

import { readScheme, type Datum } from "../sexp/reader.ts";
import { valueText, type Difference } from "./difference.ts";

export interface DeviationRule {
  readonly clave: string;
  readonly matches: (difference: Difference) => boolean;
}

/** The tokens where Hoot's and Racket's values differ, as [hoot, racket]; null when their shapes differ. */
export function differingTokens(difference: Difference): (readonly [string, string])[] | null {
  const split = (text: string): string[] => text.split(/([\s()]+)/).filter((t) => t !== "");
  const delimiters = /^[\s()]+$/;
  const hoot = split(valueText(difference.hoot));
  const racket = split(valueText(difference.racket));
  if (hoot.length !== racket.length) return null;
  const pairs = hoot.map((h, i) => [h, racket[i] ?? ""] as const).filter(([h, r]) => h !== r);
  return pairs.some(([h, r]) => delimiters.test(h) || delimiters.test(r)) ? null : pairs;
}

/** Every differing token pair satisfies `pair`, and there is at least one. */
function everyToken(difference: Difference, pair: (hoot: string, racket: string) => boolean): boolean {
  const tokens = differingTokens(difference);
  return tokens !== null && tokens.length > 0 && tokens.every(([h, r]) => pair(h, r));
}

/** Every datum of `source`, nested ones included; none when it does not read. */
function data(source: string): Datum[] {
  let top: readonly Datum[];
  try {
    top = readScheme(source).data;
  } catch {
    return [];
  }
  const all: Datum[] = [];
  const visit = (datum: Datum): void => {
    all.push(datum);
    if (datum.kind === "list" || datum.kind === "vector") datum.items.forEach(visit);
    if (datum.kind === "list" && datum.tail !== null) visit(datum.tail);
  };
  top.forEach(visit);
  return all;
}

const EXACT_REAL = /^(-?\d+)(?:\/(\d+))?$/;
const DECIMAL = /^[+-]?(?:\d+\.?\d*|\.\d+)(?:e[+-]?\d+)?$/;
const COMPLEX = /^[+-]?[\d./]*[+-][\d./]*i$/;
const SQRT_OR_EXPT: ReadonlySet<string> = new Set(["sqrt", "expt"]);
const TRANSCENDENTAL: ReadonlySet<string> = new Set([
  "sqrt",
  "expt",
  "exp",
  "log",
  "sin",
  "cos",
  "tan",
  "asin",
  "acos",
  "atan",
]);

/** Two numbers within a few units of the last binary digit. */
const close = (a: number, b: number): boolean => Math.abs(a - b) <= 1e-12 * Math.max(Math.abs(a), Math.abs(b), 1e-300);

/** Hoot's token is an inexact number with the value of Racket's exact one: 5.0 and 5, 0.5 and 1/2. */
function inexactOfExact(hoot: string, racket: string): boolean {
  const exact = EXACT_REAL.exec(racket);
  if (exact === null || !DECIMAL.test(hoot) || !/[.e]/.test(hoot)) return false;
  return close(Number(hoot), Number(exact[1]) / Number(exact[2] ?? "1"));
}

/** Two different inexact numbers that agree but for their last digits (0.0 and -0.0 are the same number). */
function lastDigits(hoot: string, racket: string): boolean {
  if (!DECIMAL.test(hoot) || !DECIMAL.test(racket) || !/[.e]/.test(hoot + racket)) return false;
  const [h, r] = [Number(hoot), Number(racket)];
  return h !== r && close(h, r);
}

/** The source refers to one of `names`. */
const uses = (source: string, names: ReadonlySet<string>): boolean =>
  data(source).some((datum) => datum.kind === "symbol" && names.has(datum.name));

const EXACT_COMPLEX = /^(?:[+-]?\d+(?:\/\d+)?)?[+-](?:\d+(?:\/\d+)?)?i$/;
const EQV_FORMS: ReadonlySet<string> = new Set(["eq?", "eqv?", "memq", "memv", "assq", "assv", "case"]);
const NO_ELSE: ReadonlySet<string> = new Set(["cond", "case"]);

const hasExactComplex = (texts: readonly string[]): boolean =>
  texts.some((text) => text.split(/[\s()]+/).some((token) => EXACT_COMPLEX.test(token)));

export const DEVIATION_RULES: readonly DeviationRule[] = [
  {
    // R5RS 2.1: identifiers are case-insensitive; Hoot tells 'Hola from 'hola.
    clave: "mayusculas",
    matches: (d) => data(d.form).some((datum) => datum.kind === "symbol" && /[A-Z]/.test(datum.name)),
  },
  {
    // R5RS 6.2.6: sqrt (or expt) of an exact square may be exact; Racket's is, Hoot's is not:
    // 5 and 5.0, and what is computed from it, 1/2 and 0.5.
    clave: "sqrt-exacta",
    matches: (d) => uses(d.program, SQRT_OR_EXPT) && everyToken(d, inexactOfExact),
  },
  {
    // R5RS 6.2.2: a result may be exact when the inexactness of an argument cannot change it;
    // Racket's (* 0 1.5) is 0 and its (cos 0) is 1, Hoot's are 0.0 and 1.0.
    clave: "resultado-exacto",
    matches: (d) => everyToken(d, inexactOfExact),
  },
  {
    // R5RS 6.2.3 and 6.2.6: an inexact result of a transcendental function is an approximation
    // whose last digits the report does not fix: (expt 27 1/3) is 3.0 or 2.9999999999999996.
    clave: "precision-inexacta",
    matches: (d) => uses(d.program, TRANSCENDENTAL) && everyToken(d, lastDigits),
  },
  {
    // R5RS 6.2.6 and 6.2.3: sqrt of a negative number may be a complex; Hoot gives +nan.0.
    clave: "sqrt-negativa",
    matches: (d) => everyToken(d, (h, r) => h === "+nan.0" && COMPLEX.test(r)),
  },
  {
    // R5RS 4.2.1: a cond (or case) whose clauses all fail has an unspecified value.
    clave: "cond-sin-else",
    matches: (d) => uses(d.program, NO_ELSE) && everyToken(d, (h, r) => h === "#<unspecified>" && r === "#<void>"),
  },
  {
    // R5RS 6.1 and 4.1.2: literal strings with the same text may or may not be eqv?.
    clave: "cadenas-literales",
    matches: (d) => {
      return data(d.form).some((datum) => datum.kind === "string") && uses(d.form, EQV_FORMS);
    },
  },
  {
    // R5RS 6.2.3: complex numbers are optional; Racket keeps 2+3i exact, Hoot makes it 2.0+3.0i.
    clave: "complejos-exactos",
    matches: (d) =>
      hasExactComplex([valueText(d.hoot), valueText(d.racket)]) ||
      data(d.program).some((datum) => datum.kind === "atom" && EXACT_COMPLEX.test(datum.text)),
  },
  {
    // R5RS 6.2.5 says nothing of -0.0; Hoot computes (- x) as (- 0 x).
    clave: "cero-negativo",
    matches: (d) => everyToken(d, (h, r) => h === "0.0" && r === "-0.0"),
  },
];
