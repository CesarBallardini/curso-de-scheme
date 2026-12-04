// Builds a Difference for the tests of src/core/deviations/.

import type { Difference, Observed } from "../../src/core/deviations/difference.ts";

export const value = (written: string): Observed => ({ kind: "value", written });

export function difference(fields: Partial<Difference> & Pick<Difference, "hoot" | "racket">): Difference {
  return {
    path: "ejemplos/capitulo-01/1-5-hipotenusa.scm",
    id: "1-5-hipotenusa",
    line: 9,
    kind: "ejemplo",
    form: "(hipotenusa 3 4)",
    program: "(define (hipotenusa a b) (sqrt (+ (* a a) (* b b))))\n(hipotenusa 3 4)",
    solution: null,
    ...fields,
  };
}
