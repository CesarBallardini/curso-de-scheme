// Printing that differs between Hoot and Racket without being a deviation:
// R5RS does not say how either is written. Every rule rewrites both sides
// before they are compared, so the difference disappears.

export interface PrintingRule {
  readonly name: string;
  readonly normalize: (written: string) => string;
}

export const PRINTING_RULES: readonly PrintingRule[] = [
  {
    // Racket adds the name or the place: #<procedure:+>, #<procedure:...main.rkt:262:23>.
    // The student answers a procedure with the word procedimiento.
    name: "procedure",
    normalize: (written) => written.replace(/#<procedure[^>]*>/g, "#<procedure>"),
  },
  {
    // Hoot writes a promise #<<promise>>, Racket #<promise>, forced or not.
    // The student answers a promise with the word promesa.
    name: "promise",
    normalize: (written) => written.replace(/#<<promise>>|#<promise[^>]*>/g, "#<promise>"),
  },
  {
    // Racket reads without case and so marks a symbol with capitals: |ABC| is ABC.
    name: "symbol-bars",
    normalize: (written) => written.replace(/\|([A-Za-z0-9-]+)\|/g, "$1"),
  },
  {
    // Hoot writes a character outside ASCII by its code, #\xe1, and Racket as itself, #\á.
    // R5RS names only #\space and #\newline: both are the same character.
    name: "character-code",
    normalize: (written) =>
      written.replace(/#\\x([0-9a-f]+)/gi, (match, hex: string) => {
        const code = Number.parseInt(hex, 16);
        return code > 0x7f ? `#\\${String.fromCodePoint(code)}` : match;
      }),
  },
];

export function normalized(written: string): string {
  return PRINTING_RULES.reduce((text, rule) => rule.normalize(text), written);
}
