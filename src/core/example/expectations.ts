// Expected values in example files: a `; ⇒ v` comment after a top-level form
// (on its last line or on the lines before the next form) states the written
// value of that form. `; ⇒ error` states that the form raises an error.

import { readScheme } from "../sexp/reader.ts";

export interface FormExpectation {
  /** 0-based index of the top-level form. */
  readonly index: number;
  /** 1-based line of the form's first line. */
  readonly line: number;
  /** The form's source text. */
  readonly source: string;
  /** The expected written value, "error", or null when the form states none. */
  readonly expected: string | null;
}

const ARROW = /^⇒\s*(.*)$/;

export function parseExpectations(source: string): FormExpectation[] {
  const { data, comments } = readScheme(source);
  return data.map((datum, index) => {
    const nextStart = data[index + 1]?.start ?? Number.POSITIVE_INFINITY;
    const comment = comments.find((c) => c.start > datum.end - 1 && c.start < nextStart && ARROW.test(c.text));
    const expected = comment === undefined ? null : (ARROW.exec(comment.text)?.[1] ?? "").trim();
    return { index, line: datum.line, source: source.slice(datum.start, datum.end), expected };
  });
}

export function expectsError(expectation: FormExpectation): boolean {
  return expectation.expected === "error" || (expectation.expected?.startsWith("error:") ?? false);
}
