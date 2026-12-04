// Counting the tests of a `pruebas` section.

import { readScheme } from "../sexp/reader.ts";
import { headName } from "../sexp/walk.ts";

export const TEST_FORMS: ReadonlySet<string> = new Set(["probar", "probar-aprox", "probar-error"]);

/** The number of top-level probar, probar-aprox and probar-error forms. */
export function countTests(source: string): number {
  return readScheme(source).data.filter((datum) => TEST_FORMS.has(headName(datum) ?? "")).length;
}

/** The number of top-level forms, or null when the text does not read. */
export function countForms(source: string): number | null {
  try {
    return readScheme(source).data.length;
  } catch {
    return null;
  }
}
