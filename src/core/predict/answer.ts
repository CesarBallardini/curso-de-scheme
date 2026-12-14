// A row of «predecir el valor»: what the evaluator gave for the row (its
// outcome), what the student wrote (the answer), and the verdict.
//
// The answer is the value as the interpreter writes it, or one of five words:
//   error          the evaluation raises an error
//   no-termina     it runs past the time limit (or exhausts Hoot's stack)
//   procedimiento  the value is a procedure (Hoot writes #<procedure>)
//   promesa        the value is a promise, made by delay (Hoot writes #<<promise>>)
//   nada           the form gives no value (a define, (if #f #f))
// A procedure or a promise inside a list is not a word: no answer reads as
// that value, so a row never asks for it (a stream is asked as (primeros n f)).
// A value is compared as data: the evaluator writes the answer back (quoteForm)
// and that text must equal the value's, as with equal?: 3 and 3.0 differ,
// .5 and 0.5 do not. An inexact answer rounded to at least
// MIN_SIGNIFICANT_DIGITS digits is accepted too. In a table marked
// `; comparar: alfa`, so is a lambda term that differs from the value only in
// the names of its bound variables (alpha.ts); in one marked `; comparar:
// beta`, a term with the same normal form (beta.ts).

import type { Evaluation } from "../results/evaluation.ts";
import { errorText } from "../results/error-text.ts";
import { readScheme } from "../sexp/reader.ts";
import { alphaEquivalent } from "./alpha.ts";
import { betaEquivalent, MAX_STEPS } from "./beta.ts";
import type { Comparison } from "./predict-file.ts";

export const WORDS = ["error", "no-termina", "procedimiento", "promesa", "nada"] as const;
export type Word = (typeof WORDS)[number];

export type Answer =
  | { readonly kind: "empty" }
  | { readonly kind: "word"; readonly word: Word }
  | { readonly kind: "datum"; readonly text: string }
  | { readonly kind: "unreadable"; readonly hint: string };

export type Outcome =
  | { readonly kind: "value"; readonly written: string }
  | { readonly kind: "procedimiento" }
  | { readonly kind: "promesa" }
  | { readonly kind: "nada" }
  | { readonly kind: "error"; readonly message: string }
  | { readonly kind: "no-termina" };

export type Verdict =
  | {
      readonly correct: true;
      /** False when an inexact answer was accepted rounded, or a term up to alfa or beta. */
      readonly exact: boolean;
      /** A term accepted up to renaming (alfa) or up to its normal form (beta), in a marked table. */
      readonly upTo?: Comparison;
    }
  | { readonly correct: false; readonly hint: string | null };

/** How a written answer matches a written value: as written, up to alfa or beta, or not. */
export type Match =
  | { readonly kind: "same" }
  | { readonly kind: Comparison }
  | { readonly kind: "different"; readonly hint: string | null };

export const MIN_SIGNIFICANT_DIGITS = 6;

export const HINTS = {
  unreadable:
    'No se entiende la respuesta: se escribe un solo valor, como 3, #t, "hola" o (1 2), o una de las palabras error, no-termina, procedimiento, promesa o nada.',
  procedure: "Un procedimiento se responde con la palabra procedimiento.",
  promise: "Una promesa se responde con la palabra promesa.",
  quote: "Casi: el intérprete escribe el valor sin la comilla de adelante.",
  quotedWord: "Las palabras error, no-termina, procedimiento, promesa y nada se escriben sin comilla.",
  noNormalForm: `El término no llega a una forma normal en ${String(MAX_STEPS)} pasos de reducción, o crece demasiado en el camino.`,
  valueNoNormalForm: `El término pedido no llega a una forma normal en ${String(MAX_STEPS)} pasos de reducción: avisar al autor.`,
} as const;

const PROCEDURE = "#<procedure";
// Hoot writes a promise #<<promise>>, Racket #<promise>; an answer may copy either.
const PROMISE = /^#<<?promise\b/;
// Hoot traps when a recursion that is not a tail call outgrows the stack.
const STACK_TRAP = "$grow-scm-stack";

export function readAnswer(text: string): Answer {
  const trimmed = text.trim();
  if (trimmed === "") return { kind: "empty" };
  const word = WORDS.find((w) => w === trimmed.toLowerCase());
  if (word !== undefined) return { kind: "word", word };
  if (PROMISE.test(trimmed)) return { kind: "unreadable", hint: HINTS.promise };
  if (trimmed.startsWith("#<")) return { kind: "unreadable", hint: HINTS.procedure };
  try {
    if (readScheme(trimmed).data.length === 1) return { kind: "datum", text: trimmed };
  } catch {
    // An unreadable answer gets the same hint as several values.
  }
  return { kind: "unreadable", hint: HINTS.unreadable };
}

/** The program that makes the evaluator write a datum answer back; the line breaks keep a comment inside. */
export function quoteForm(text: string): string {
  return `(quote\n${text}\n)`;
}

/** The written answer from the evaluation of quoteForm, or null when it did not read as one datum. */
export function writtenAnswer(evaluation: Evaluation): string | null {
  if (evaluation.status !== "ok" || evaluation.forms.length !== 1) return null;
  const values = evaluation.forms[0]?.values ?? [];
  return values.length === 1 ? (values[0] ?? null) : null;
}

/** What running a row gave. */
export type RowRun =
  | { readonly kind: "outcome"; readonly outcome: Outcome }
  /** A form before the row failed: the 0-based index of that form. */
  | { readonly kind: "failed-before"; readonly form: number; readonly message: string }
  /** Stopped, or Scheme could not be loaded: no outcome. */
  | { readonly kind: "interrupted"; readonly evaluation: Evaluation & { status: "interrupted" } };

/** The outcome of the form at 0-based `index`, the last of the program. */
export function rowRun(evaluation: Evaluation, index: number): RowRun {
  if (evaluation.status === "interrupted") {
    if (evaluation.reason === "timeout") return { kind: "outcome", outcome: { kind: "no-termina" } };
    return { kind: "interrupted", evaluation };
  }
  if (evaluation.status === "error") {
    if (evaluation.message.includes(STACK_TRAP)) return { kind: "outcome", outcome: { kind: "no-termina" } };
    if (evaluation.forms.length < index) {
      return { kind: "failed-before", form: evaluation.forms.length, message: evaluation.message };
    }
    return { kind: "outcome", outcome: { kind: "error", message: evaluation.message } };
  }
  const values = evaluation.forms[index]?.values ?? [];
  if (values.length === 0) return { kind: "outcome", outcome: { kind: "nada" } };
  if (values.length === 1 && values[0]?.startsWith(PROCEDURE) === true) {
    return { kind: "outcome", outcome: { kind: "procedimiento" } };
  }
  if (values.length === 1 && PROMISE.test(values[0] ?? "")) return { kind: "outcome", outcome: { kind: "promesa" } };
  return { kind: "outcome", outcome: { kind: "value", written: values.join(" ") } };
}

/**
 * @param written the answer as the evaluator writes it (writtenAnswer), for a datum answer;
 *   null when it did not read
 * @param comparar the `; comparar:` mark of the row's table, or null
 */
export function judge(
  answer: Answer,
  outcome: Outcome,
  written: string | null,
  comparar: Comparison | null = null,
): Verdict {
  if (answer.kind === "empty") return { correct: false, hint: null };
  if (answer.kind === "unreadable") return { correct: false, hint: answer.hint };
  if (answer.kind === "word") return answer.word === outcome.kind ? { correct: true, exact: true } : wrong(null);
  if (written === null) return wrong(HINTS.unreadable);
  let hint: string | null = null;
  if (outcome.kind === "value") {
    const match = matchValues(written, outcome.written, comparar);
    if (match.kind === "same") return { correct: true, exact: true };
    if (roundedMatch(answer.text, outcome.written)) return { correct: true, exact: false };
    if (match.kind !== "different") return { correct: true, exact: false, upTo: match.kind };
    hint = match.hint;
  }
  const unquoted = /^\(quote (.*)\)$/s.exec(written)?.[1];
  if (unquoted !== undefined && WORDS.some((w) => w === unquoted)) return wrong(HINTS.quotedWord);
  if (
    unquoted !== undefined &&
    outcome.kind === "value" &&
    matchValues(unquoted, outcome.written, comparar).kind !== "different"
  ) {
    return wrong(HINTS.quote);
  }
  return wrong(hint);
}

function wrong(hint: string | null): Verdict {
  return { correct: false, hint };
}

/**
 * An answer and a value, both as the evaluator writes them, under the mark of
 * their table: equal as written, or, in a marked table, as lambda terms up to
 * alfa or beta. A term that does not reach a normal form under beta is
 * different, with a hint, unless the two are α-equivalent as written.
 */
export function matchValues(answer: string, value: string, comparar: Comparison | null): Match {
  if (answer === value) return { kind: "same" };
  if (comparar === null) return { kind: "different", hint: null };
  if (alphaEquivalent(answer, value)) return { kind: "alfa" };
  if (comparar === "alfa") return { kind: "different", hint: null };
  switch (betaEquivalent(answer, value)) {
    case "same":
      return { kind: "beta" };
    case "answer-limit":
      return { kind: "different", hint: HINTS.noNormalForm };
    case "value-limit":
      return { kind: "different", hint: HINTS.valueNoNormalForm };
    case "different":
      return { kind: "different", hint: null };
  }
}

interface Decimal {
  readonly value: number;
  readonly significant: number;
  /** The unit of the last digit written. */
  readonly unit: number;
}

const DECIMAL = /^[+-]?(\d*)(?:\.(\d*))?(?:e([+-]?\d+))?$/i;

/** An inexact real written in decimal (with a point or an exponent), or null. */
export function decimal(text: string): Decimal | null {
  const match = DECIMAL.exec(text);
  if (match === null) return null;
  const whole = match[1] ?? "";
  const fraction = match[2];
  const exponent = match[3];
  if (fraction === undefined && exponent === undefined) return null;
  if (!/\d/.test(whole + (fraction ?? ""))) return null;
  const value = Number(text);
  if (!Number.isFinite(value)) return null;
  const digits = (whole + (fraction ?? "")).replace(/^0+/, "");
  return {
    value,
    significant: digits.length,
    unit: 10 ** (Number(exponent ?? "0") - (fraction ?? "").length),
  };
}

/** An inexact answer that is the inexact value rounded to enough digits. */
export function roundedMatch(answer: string, value: string): boolean {
  const a = decimal(answer);
  const v = decimal(value);
  if (a === null || v === null || a.significant < MIN_SIGNIFICANT_DIGITS) return false;
  // A relative margin absorbs the binary rounding of a.unit / 2.
  return Math.abs(v.value - a.value) <= (a.unit / 2) * (1 + 1e-9);
}

/** What «Ver el valor» shows. */
export function outcomeText(outcome: Outcome): string {
  switch (outcome.kind) {
    case "value":
      return outcome.written;
    case "procedimiento":
      return "un procedimiento (procedimiento)";
    case "promesa":
      return "una promesa (promesa)";
    case "nada":
      return "ningún valor (nada)";
    case "error":
      return `error: ${errorText(outcome.message)}`;
    case "no-termina":
      return "no termina (no-termina)";
  }
}

/** The answer a correct student writes for `outcome`. */
export function expectedAnswer(outcome: Outcome): string {
  return outcome.kind === "value" ? outcome.written : outcome.kind;
}

/**
 * An «escribir» row: whether the student's expression gives the value the
 * expected one gives (matchValues). Only values compare: a procedure, a
 * promise, an error or no value never matches.
 */
export function compareValues(student: Outcome, expected: Outcome, comparar: Comparison | null = null): Match {
  if (student.kind !== "value" || expected.kind !== "value") return { kind: "different", hint: null };
  return matchValues(student.written, expected.written, comparar);
}
