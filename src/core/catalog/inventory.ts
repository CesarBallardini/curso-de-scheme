// Source items located in Part I, read from the exercise inventories
// (plan/banco-de-ejercicios/*.md, column "ubicación": "I-1.3", "I 3.7", ...)
// and from plan/l-99.md (column "sección": "1.8"; ids become L99-P01).

import { parseTables, plainCell, type Table } from "./markdown-table.ts";

export interface SourceItem {
  readonly id: string;
  /** The Part I chapter the inventory places the item in. */
  readonly chapter: number;
}

const PART_ONE = /^I[\s-]+(\d+)/;
const SECTION = /^(\d+)\.\d+/;

function columnStarting(table: Table, prefix: string): number {
  return table.header.findIndex((h) => h.startsWith(prefix));
}

/** The Part I chapter of an inventory location, or null outside Part I. */
export function partOneChapter(location: string): number | null {
  const match = PART_ONE.exec(plainCell(location));
  return match === null ? null : Number(match[1]);
}

export function parseInventory(markdown: string): SourceItem[] {
  return parseTables(markdown)
    .filter((table) => table.header[0] === "id" && columnStarting(table, "ubicacion") >= 0)
    .flatMap((table) => {
      const column = columnStarting(table, "ubicacion");
      return table.rows.flatMap((row) => {
        const chapter = partOneChapter(row.cells[column] ?? "");
        const id = plainCell(row.cells[0] ?? "");
        return chapter === null || id === "" ? [] : [{ id, chapter }];
      });
    });
}

export function parseL99(markdown: string): SourceItem[] {
  return parseTables(markdown)
    .filter((table) => table.header[0] === "problema" && columnStarting(table, "seccion") >= 0)
    .flatMap((table) => {
      const column = columnStarting(table, "seccion");
      return table.rows.flatMap((row) => {
        const section = SECTION.exec(plainCell(row.cells[column] ?? ""));
        const problem = plainCell(row.cells[0] ?? "");
        return section === null || problem === "" ? [] : [{ id: `L99-${problem}`, chapter: Number(section[1]) }];
      });
    });
}
