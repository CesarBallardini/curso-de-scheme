// Pipe tables of the plan's Markdown files.

export interface Table {
  /** Header cells, normalized: lower case, no accents, no dots or asterisks. */
  readonly header: readonly string[];
  readonly rows: readonly Row[];
}

export interface Row {
  readonly cells: readonly string[];
  readonly line: number;
}

const SEPARATOR = /^\s*\|?\s*:?-{3,}:?\s*(\|\s*:?-{3,}:?\s*)*\|?\s*$/;

export function normalizeHeader(cell: string): string {
  return cell
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .replace(/[.*¿?]/g, "")
    .trim()
    .toLowerCase();
}

/** Splits a table line on its pipes, keeping pipes escaped or inside code spans. */
export function splitRow(line: string): string[] {
  const cells: string[] = [];
  let current = "";
  let inCode = false;
  const text = line.trim().replace(/^\|/, "").replace(/\|$/, "");
  for (let i = 0; i < text.length; i++) {
    const ch = text[i] ?? "";
    if (ch === "\\" && text[i + 1] === "|") {
      current += "|";
      i++;
    } else if (ch === "`") {
      inCode = !inCode;
      current += ch;
    } else if (ch === "|" && !inCode) {
      cells.push(current.trim());
      current = "";
    } else {
      current += ch;
    }
  }
  cells.push(current.trim());
  return cells;
}

/** A cell's plain text: no code spans, bold or link syntax. */
export function plainCell(cell: string): string {
  return cell
    .replace(/\[([^\]]*)\]\([^)]*\)/g, "$1")
    .replace(/[`*]/g, "")
    .trim();
}

export function parseTables(markdown: string): Table[] {
  const lines = markdown.split(/\r?\n/);
  const tables: Table[] = [];
  for (let i = 0; i + 1 < lines.length; i++) {
    const head = lines[i] ?? "";
    if (!head.trim().startsWith("|") || !SEPARATOR.test(lines[i + 1] ?? "")) continue;
    const rows: Row[] = [];
    let j = i + 2;
    while (j < lines.length && (lines[j] ?? "").trim().startsWith("|")) {
      rows.push({ cells: splitRow(lines[j] ?? ""), line: j + 1 });
      j++;
    }
    tables.push({ header: splitRow(head).map(normalizeHeader), rows });
    i = j - 1;
  }
  return tables;
}
