// The catalogue of Part I (plan/catalogo-parte-1/capitulo-NN.md): one table
// row per course item, and an optional "fuera" table of source items that
// leave Part I.
//
//   | id | rol | título | fuentes | archivo | dif. |
//   | fuente | motivo | destino |

import { splitSources } from "../exercise/exercise-file.ts";
import { parseTables, plainCell, type Table } from "./markdown-table.ts";

export interface CatalogueRow {
  readonly id: string;
  readonly rol: string;
  readonly titulo: string;
  readonly fuentes: readonly string[];
  readonly archivo: string;
  readonly line: number;
}

export interface Catalogue {
  readonly rows: readonly CatalogueRow[];
  /** Source ids listed as leaving Part I. */
  readonly fuera: readonly string[];
}

const ROW_HEADER = ["id", "rol", "titulo", "fuentes", "archivo", "dif"];

function isRowTable(table: Table): boolean {
  return ROW_HEADER.every((name, index) => table.header[index] === name);
}

function isOutTable(table: Table): boolean {
  return table.header[0] === "fuente";
}

export function parseCatalogue(markdown: string): Catalogue {
  const tables = parseTables(markdown);
  const rows = tables.filter(isRowTable).flatMap((table) =>
    table.rows.map((row) => {
      const cell = (index: number): string => plainCell(row.cells[index] ?? "");
      return {
        id: cell(0),
        rol: cell(1),
        titulo: cell(2),
        fuentes: splitSources(cell(3)),
        archivo: cell(4),
        line: row.line,
      };
    }),
  );
  const fuera = tables
    .filter(isOutTable)
    .flatMap((table) => table.rows.flatMap((row) => splitSources(plainCell(row.cells[0] ?? ""))));
  return { rows, fuera };
}

/** Every source id the catalogue accounts for, in rows or in "fuera". */
export function accountedSources(catalogue: Catalogue): Set<string> {
  return new Set([...catalogue.rows.flatMap((row) => row.fuentes), ...catalogue.fuera]);
}
