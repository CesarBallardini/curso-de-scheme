// The registry of deviations, plan/desvios-r5rs.md: a Markdown table whose
// `Clave` column names each kind of deviation and whose `Dónde` column lists
// the files where it shows, each as an id in backquotes (`1-5-hipotenusa`,
// `2-5-20`). Text around the ids is free.

import { normalizeHeader, parseTables, plainCell, type Table } from "../catalog/markdown-table.ts";

export interface RegistryRow {
  readonly clave: string;
  /** The course ids its «Dónde» lists. */
  readonly ids: readonly string[];
  /** 1-based line of the row in the file. */
  readonly line: number;
}

export interface Registry {
  readonly rows: readonly RegistryRow[];
  /** What is wrong with the file: these fail `make racket`. */
  readonly problems: readonly string[];
}

const CLAVE = normalizeHeader("Clave");
const DONDE = normalizeHeader("Dónde");
const KEBAB = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;
const ID = /`(\d+-\d+-[a-z0-9-]+)`/g;

export function parseRegistry(markdown: string, path: string): Registry {
  const table = parseTables(markdown).find((t: Table) => t.header.includes(CLAVE) && t.header.includes(DONDE));
  if (table === undefined) return { rows: [], problems: [`${path}: no table with the columns Clave and Dónde`] };
  const claveAt = table.header.indexOf(CLAVE);
  const dondeAt = table.header.indexOf(DONDE);
  const problems: string[] = [];
  const rows: RegistryRow[] = [];
  for (const row of table.rows) {
    const clave = plainCell(row.cells[claveAt] ?? "");
    const where = `${path}: line ${String(row.line)}`;
    if (!KEBAB.test(clave)) {
      problems.push(`${where}: the Clave "${clave}" is not kebab-case`);
      continue;
    }
    if (rows.some((r) => r.clave === clave)) {
      problems.push(`${where}: the Clave ${clave} appears twice`);
      continue;
    }
    const ids = [...(row.cells[dondeAt] ?? "").matchAll(ID)].map((m) => m[1] ?? "");
    rows.push({ clave, ids, line: row.line });
  }
  return { rows, problems };
}
