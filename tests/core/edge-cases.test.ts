// Edges of the parsers and the rules that the mutation run (make mutation)
// found untested: anchors, multi-digit numbers, indentation, malformed lines.

import { describe, expect, it } from "vitest";
import { parseInventory, parseL99, partOneChapter } from "../../src/core/catalog/inventory.ts";
import { parseTables, splitRow } from "../../src/core/catalog/markdown-table.ts";
import { applyRules } from "../../src/core/checks/apply-rules.ts";
import { PURITY_RULES } from "../../src/core/checks/purity-rules.ts";
import { parseExerciseFile, splitSources, type ExerciseFormatError } from "../../src/core/exercise/exercise-file.ts";
import { exampleIdOf, exerciseIdOf, isExampleId, isExerciseId } from "../../src/core/exercise/ids.ts";
import { codeBlocks, directiveUses } from "../../src/core/markdown/blocks.ts";

const purity = (source: string): string[] =>
  applyRules({ label: "x", source }, PURITY_RULES).findings.map((f) => `${f.rule}: ${f.message}`);

describe("ids", () => {
  it.each([
    ["12-10-03-nombre.scm", "12-10-03"],
    ["a1-5-01-nombre.scm", null],
    ["1-5-01-nombre.scm.bak", null],
  ])("exerciseIdOf(%j) is %j", (file, id) => {
    expect(exerciseIdOf(file)).toBe(id);
  });

  it.each([
    ["12-10-hola.scm", "12-10-hola"],
    ["x1-1-hola.scm", null],
    ["1-1-hola.scm~", null],
  ])("exampleIdOf(%j) is %j", (file, id) => {
    expect(exampleIdOf(file)).toBe(id);
  });

  it.each([
    ["12-10-03", true],
    ["1-5-01a", false],
    ["x1-5-01", false],
  ])("isExerciseId(%j) is %j", (id, expected) => {
    expect(isExerciseId(id)).toBe(expected);
  });

  it.each([
    ["12-10-hola", true],
    ["x1-1-hola", false],
    ["1-1-hola!", false],
  ])("isExampleId(%j) is %j", (id, expected) => {
    expect(isExampleId(id)).toBe(expected);
  });
});

describe("inventory locations", () => {
  it.each([
    ["I - 1.3", 1],
    ["I-12.1", 12],
    ["II-1.3", null],
    ["XI-1.3", null],
  ])("place %j in chapter %j", (location, chapter) => {
    expect(partOneChapter(location)).toBe(chapter);
  });

  it("reads only id tables, and the column whose name starts with ubicación", () => {
    const text = `| id | Ubicación prevista |
|---|---|
| A-1 | I-2.1 |

| código | ubicación |
|---|---|
| B-1 | I-1.1 |
`;
    expect(parseInventory(text)).toEqual([{ id: "A-1", chapter: 2 }]);
  });

  it("reads only problem tables, the section column, and rows with a problem", () => {
    const text = `| Problema | Sección del curso |
|---|---|
| P01 | 12.1 |
| P02 | x1.8 |
| P03 | 1. |
|  | 2.1 |

| Otro | Sección |
|---|---|
| P09 | 1.1 |
`;
    expect(parseL99(text)).toEqual([{ id: "L99-P01", chapter: 12 }]);
  });
});

describe("markdown tables", () => {
  it("split a row with or without outer pipes and surrounding spaces", () => {
    expect(splitRow("  | a | b |  ")).toEqual(["a", "b"]);
    expect(splitRow("a | b")).toEqual(["a", "b"]);
    expect(splitRow("| a\\b | c |")).toEqual(["a\\b", "c"]);
  });

  it("accept indented tables, aligned separators and rows without a closing pipe", () => {
    expect(parseTables("  | a | b |\n | :--- | ---: |\n| 1 | 2\n")).toEqual([
      { header: ["a", "b"], rows: [{ cells: ["1", "2"], line: 3 }] },
    ]);
  });

  it.each([
    ["a | b\n|---|---|\n| 1 | 2 |\n", "a head without a leading pipe"],
    ["| a | b |\n| texto --- |\n| 1 | 2 |\n", "a separator with text"],
    ["| a | b |\n|---|---| más\n| 1 | 2 |\n", "a separator followed by text"],
    ["| a | b |\n|-|-|\n| 1 | 2 |\n", "a separator of single dashes"],
    ["| a | b |\n", "a head alone"],
  ])("reject %s", (text) => {
    expect(parseTables(text)).toEqual([]);
  });

  it("end a table at the first line that is not a row", () => {
    expect(parseTables("| a |\n|---|\n| 1 |\ntexto | 2 |\n| 3 |\n")[0]?.rows.map((r) => r.cells)).toEqual([["1"]]);
  });
});

describe("exercise files", () => {
  const file = (lines: string[]): string => lines.join("\n");
  const GOOD = ["; fuentes: X-1", ";;; propuesto", "(f)", ";;; solucion", "(g)", ";;; pruebas", "(h)"];

  it("accept markers and sources without spaces or with trailing spaces", () => {
    const parsed = parseExerciseFile(
      file([";fuentes:X-1", ";;;propuesto  ", "(f)", ";;; solucion", "(g)", ";;; pruebas", "(h)"]),
      "f",
    );
    expect(parsed.fuentes).toEqual(["X-1"]);
    expect(parsed.propuesto).toBe("(f)\n");
  });

  it("take neither a marker nor the sources from the middle of a line", () => {
    const text = file([...GOOD.slice(0, 6), "(h) ;;; pruebas", "(i) ; fuentes: Y"]);
    expect(parseExerciseFile(text, "f").pruebas).toBe("(h) ;;; pruebas\n(i) ; fuentes: Y\n");
    expect(() => parseExerciseFile(file(["x ; fuentes: X", ...GOOD.slice(1)]), "f")).toThrow("missing");
  });

  it("do not take a marker with more words for a section", () => {
    expect(() => parseExerciseFile(file([...GOOD.slice(0, 5), ";;; pruebas finales", "(h)"]), "f")).toThrow(
      "missing section ;;; pruebas",
    );
  });

  it("give the line of a misplaced or unknown section", () => {
    expect(() => parseExerciseFile(file([GOOD[0]!, ";;; solucion"]), "f")).toThrow(
      "f: line 2: expected ;;; propuesto, found ;;; solucion",
    );
    expect(() => parseExerciseFile(file([GOOD[0]!, "", ";;; enunciado"]), "f")).toThrow(
      "f: line 3: unknown section ;;; enunciado (expected propuesto, solucion, alternativa <nombre>, pruebas)",
    );
  });

  it("raise errors named ExerciseFormatError", () => {
    try {
      parseExerciseFile("", "f");
      expect.unreachable();
    } catch (error) {
      expect((error as ExerciseFormatError).name).toBe("ExerciseFormatError");
    }
  });

  it("split sources dropping the empty ones", () => {
    expect(splitSources("A,,B;")).toEqual(["A", "B"]);
  });
});

describe("markdown blocks", () => {
  it("find fences and containers only at the start of a line, indentation allowed", () => {
    const page =
      "texto ```scheme (no)\n\n  ::: actividad Título\n  ```scheme  sin-ejecutar   otra\n  (a)\n  ```  \n  :::\n:::ejercicio 1-1-01\n:::\ntexto ::: nada\n";
    expect(codeBlocks(page)).toEqual([
      { lang: "scheme", flags: ["sin-ejecutar", "otra"], code: "  (a)", line: 4, containers: ["actividad"] },
    ]);
    expect(directiveUses(page)).toEqual([
      { name: "actividad", argument: "Título", line: 3 },
      { name: "ejercicio", argument: "1-1-01", line: 8 },
    ]);
  });

  it("close a fence only with a line of fence characters", () => {
    const page = "```scheme\n(a)\nx```\n``` no\n```\n";
    expect(codeBlocks(page).map((b) => b.code)).toEqual(["(a)\nx```\n``` no"]);
  });

  it("drop a {highlight} suffix from the language", () => {
    expect(codeBlocks("```scheme{1,3}\n(a)\n```\n")[0]?.lang).toBe("scheme");
  });
});

describe("purity rules", () => {
  it.each([
    "peek-char",
    "char-ready?",
    "eof-object",
    "eof-object?",
    "call-with-input-file",
    "call-with-output-file",
    "with-input-from-file",
    "with-output-to-file",
    "open-input-file",
    "open-output-file",
    "open-input-string",
    "open-output-string",
    "get-output-string",
    "close-port",
    "close-input-port",
    "close-output-port",
    "current-input-port",
    "current-output-port",
    "current-error-port",
    "input-port?",
    "output-port?",
    "flush-output-port",
    "transcript-on",
    "transcript-off",
    "write-char",
    "read-char",
  ])("reject %s", (name) => {
    expect(purity(`(${name} p)`)).toEqual([
      `effect: \`${name}\` is not allowed in Part I (side effect or non-R5RS form)`,
    ]);
  });

  it("accept names that only contain write or read", () => {
    expect(purity("(define (rewrite-all x) x) (define (spread x) x) (rewrite-all (spread 1))")).toEqual([]);
  });

  it("explain a mutation and a body with more than one expression", () => {
    expect(purity("(set-car! p 1)")).toEqual(["mutation: `set-car!` mutates: not allowed in Part I"]);
    expect(purity("(lambda (x) 1 2)")).toEqual([
      "body: the body of `lambda` has 2 expressions after its definitions; Part I allows exactly one (an implicit begin is still a begin)",
    ]);
  });

  it("do not treat a variable definition as a body", () => {
    expect(purity("(define x)")).toEqual([]);
  });

  it("do not take the key of a case for a clause", () => {
    expect(purity("(case (+ a b) ((1) 'uno) (else 'otro))")).toEqual([]);
  });
});
