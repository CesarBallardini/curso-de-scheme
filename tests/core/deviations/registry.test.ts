import { describe, expect, it } from "vitest";
import { parseRegistry } from "../../../src/core/deviations/registry.ts";

const HEADER = "| Clave | Forma | Racket R5RS | Hoot 0.9.0 | R5RS | Dónde |\n|---|---|---|---|---|---|\n";

describe("parseRegistry", () => {
  it("reads each row's key and the course ids of its «Dónde», with its line", () => {
    const registry = parseRegistry(
      "# Desvíos\n\nTexto.\n\n" +
        HEADER +
        "| `sqrt-exacta` | `(sqrt 36)` | `6` | `6.0` | 6.2.6 | `1-5-hipotenusa`, `2-5-20` (explicado en `soluciones-2-5.md`) |\n" +
        "| `eq-procedimientos` | `(eq? f f)` | `#f` | `#f` | 4.1.4 | 2.3, explicado |\n",
      "plan/desvios-r5rs.md",
    );
    expect(registry).toEqual({
      rows: [
        { clave: "sqrt-exacta", ids: ["1-5-hipotenusa", "2-5-20"], line: 7 },
        { clave: "eq-procedimientos", ids: [], line: 8 },
      ],
      problems: [],
    });
  });

  it("skips tables without the Clave and Dónde columns", () => {
    const registry = parseRegistry(
      "| Forma | Dónde |\n|---|---|\n| x | `1-1-01` |\n\n| Clave | Dónde |\n|---|---|\n| `a` | `1-1-02` |\n",
      "r.md",
    );
    expect(registry.rows).toEqual([{ clave: "a", ids: ["1-1-02"], line: 7 }]);
  });

  it("reports a file without the table, a key that is not kebab-case and a repeated key", () => {
    expect(parseRegistry("# Nada\n", "r.md").problems).toEqual(["r.md: no table with the columns Clave and Dónde"]);
    const registry = parseRegistry(
      HEADER + "| `Mal Clave` | | | | | |\n| `a` | | | | | |\n| `a` | | | | | |\n| | | | | | |\n",
      "r.md",
    );
    expect(registry.rows.map((r) => r.clave)).toEqual(["a"]);
    expect(registry.problems).toEqual([
      'r.md: line 3: the Clave "Mal Clave" is not kebab-case',
      "r.md: line 5: the Clave a appears twice",
      'r.md: line 6: the Clave "" is not kebab-case',
    ]);
  });
});
