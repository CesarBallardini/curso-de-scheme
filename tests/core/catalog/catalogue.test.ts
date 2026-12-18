import { describe, expect, it } from "vitest";
import { accountedSources, parseCatalogue } from "../../../src/core/catalog/catalogue.ts";
import { chapterCoverage } from "../../../src/core/catalog/coverage.ts";
import { parseInventory, parseL99, partOneChapter } from "../../../src/core/catalog/inventory.ts";
import { normalizeHeader, parseTables, plainCell, splitRow } from "../../../src/core/catalog/markdown-table.ts";

describe("markdown tables", () => {
  it("split rows on unescaped pipes outside code spans", () => {
    expect(splitRow("| a | `b|c` | d\\|e |")).toEqual(["a", "`b|c`", "d|e"]);
  });

  it("normalize headers", () => {
    expect(normalizeHeader(" Ubicación ")).toBe("ubicacion");
    expect(normalizeHeader("**Dif.**")).toBe("dif");
    expect(normalizeHeader("¿Efectos?")).toBe("efectos");
  });

  it("strip links, code and bold from cells", () => {
    expect(plainCell("[ver](http://x) `a` **b**")).toBe("ver a b");
  });

  it("find tables with their rows and line numbers", () => {
    const text = "texto\n\n| A | B |\n|---|:---:|\n| 1 | 2 |\n| 3 | 4 |\n\nfin | no\n";
    expect(parseTables(text)).toEqual([
      {
        header: ["a", "b"],
        rows: [
          { cells: ["1", "2"], line: 5 },
          { cells: ["3", "4"], line: 6 },
        ],
      },
    ]);
  });
});

const CATALOGUE = `
| id | rol | título | fuentes | archivo | dif. |
|---|---|---|---|---|---|
| 1-5-01 | ★ | Área | C311-a0-3, \`FRBA-G1-E6\` | \`ejercicios/capitulo-01/1-5-01-area-circulo.scm\` | 1 |

| fuente | motivo | destino |
|---|---|---|
| TSPL-2.9 | asignación | Parte II |

| otra | tabla |
|---|---|
| x | y |
`;

describe("parseCatalogue", () => {
  it("reads rows and the fuera table", () => {
    const catalogue = parseCatalogue(CATALOGUE);
    expect(catalogue).toEqual({
      rows: [
        {
          id: "1-5-01",
          rol: "★",
          titulo: "Área",
          fuentes: ["C311-a0-3", "FRBA-G1-E6"],
          archivo: "ejercicios/capitulo-01/1-5-01-area-circulo.scm",
          line: 4,
        },
      ],
      fuera: ["TSPL-2.9"],
    });
    expect([...accountedSources(catalogue)].sort()).toEqual(["C311-a0-3", "FRBA-G1-E6", "TSPL-2.9"]);
  });
  it("reads a row shorter than its header as empty cells, and skips an empty fuera cell", () => {
    const text =
      "| id | rol | título | fuentes | archivo | dif. |\n|---|---|---|---|---|---|\n| 1-1-01 | ★ |\n\n" +
      "| fuente | motivo | destino |\n|---|---|---|\n|\n| `X-1` | otro tema |\n";
    expect(parseCatalogue(text)).toEqual({
      rows: [{ id: "1-1-01", rol: "★", titulo: "", fuentes: [], archivo: "", line: 3 }],
      fuera: ["X-1"],
    });
  });
});

describe("inventories", () => {
  it.each([
    ["I-1.3", 1],
    ["I 3.7", 3],
    ["**I-4.1**", 4],
    ["I-1.x / 3.4", 1],
    ["I 1.1–1.5", 1],
    ["II", null],
    ["III cap. 3", null],
    ["fuera: depende de 2htdp/image", null],
    ["", null],
  ])("place %j in chapter %j", (location, chapter) => {
    expect(partOneChapter(location)).toBe(chapter);
  });

  it("read the Part I items of an inventory table", () => {
    const text = `| id | Descripción | Ubicación | URL |
|---|---|---|---|
| A-1 | uno | I-1.5 | x |
| A-2 | dos | II | x |
|  | sin id | I-2.1 | x |

| id | Sin ubicación |
|---|---|
| B-1 | x |
`;
    expect(parseInventory(text)).toEqual([{ id: "A-1", chapter: 1 }]);
  });

  it("read L-99 problems by section", () => {
    const text =
      "| Problema | Enunciado | Sección |\n|---|---|---|\n| P01 | a | 1.8 |\n| P54A | b | 4.1 |\n| P99 | c | — |\n";
    expect(parseL99(text)).toEqual([
      { id: "L99-P01", chapter: 1 },
      { id: "L99-P54A", chapter: 4 },
    ]);
  });
  it("skips rows shorter than the column that places them", () => {
    expect(parseInventory("| id | x | Ubicación |\n|---|---|---|\n| A-1 |\n| A-2 | x | I-3.1 |\n")).toEqual([
      { id: "A-2", chapter: 3 },
    ]);
    expect(parseL99("| Problema | Sección |\n|---|---|\n| P01 |\n|\n")).toEqual([]);
  });
});

describe("chapterCoverage", () => {
  it("reports every chapter of Part I, 1 to 10, and enforces only those with a catalogue", () => {
    const items = [
      { id: "A", chapter: 1 },
      { id: "A", chapter: 1 },
      { id: "B", chapter: 1 },
      { id: "C", chapter: 2 },
    ];
    const coverage = chapterCoverage(items, new Set(["A"]), new Set([1]));
    expect(coverage[0]).toEqual({ chapter: 1, located: 2, uncovered: ["B"], enforced: true });
    expect(coverage[1]).toEqual({ chapter: 2, located: 1, uncovered: ["C"], enforced: false });
    expect(coverage.map((c) => c.chapter)).toEqual([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
    expect(
      chapterCoverage(
        [
          { id: "P", chapter: 10 },
          { id: "Q", chapter: 11 },
        ],
        new Set(),
        new Set([10]),
      ).at(-1),
    ).toEqual({
      chapter: 10,
      located: 1,
      uncovered: ["P"],
      enforced: true,
    });
  });
});
