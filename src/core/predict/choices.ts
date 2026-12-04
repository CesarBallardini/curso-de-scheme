// The right options of a classification table travel in the page, one
// letter per row, shifted by the row's position: not hidden from anyone who
// looks for them, only from a glance at the HTML.

const FIRST = "a".charCodeAt(0);
const LETTERS = 26;

const shift = (row: number): number => 7 * row + 11;

/** @param indices the 0-based index of each row's right option (less than 26) */
export function encodeChoices(indices: readonly number[]): string {
  return indices.map((index, row) => String.fromCharCode(FIRST + ((index + shift(row)) % LETTERS))).join("");
}

export function decodeChoices(code: string): number[] {
  return Array.from({ length: code.length }, (_, row) => {
    const n = (code.charCodeAt(row) - FIRST - shift(row)) % LETTERS;
    return (n + LETTERS) % LETTERS;
  });
}

/**
 * The answer of an «escribir» row travels the same way: each UTF-16 code unit
 * shifted by its position, as numbers.
 */
export function encodeText(text: string): number[] {
  return Array.from({ length: text.length }, (_, i) => text.charCodeAt(i) + shift(i));
}

export function decodeText(code: readonly number[]): string {
  return code.map((n, i) => String.fromCharCode(n - shift(i))).join("");
}
