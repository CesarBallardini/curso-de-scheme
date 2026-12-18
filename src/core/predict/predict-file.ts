// The tables of a «predecir el valor», classification or «escribir» exercise,
// written in the exercise file after its code sections (if it has any):
//
//   ; fuentes: ST98-PS1-T1
//   ; Optional statement: the comments between «fuentes» and the first section.
//   ;;; contexto                    optional: definitions every row sees
//   (define base 8)
//   ;;; predecir                    one row per top-level form
//   ; Optional text of the table: the comments before the first row.
//   (+ base 4)          ; ⇒ 12      a question: the student writes its value
//   ; Comments after the ⇒ line explain the row (solutions page only).
//   (define lado 3)                 a step of the session: no ⇒, no question
//   (* lado lado)       ; ⇒ 9
//   ; contraejemplo                 the next row is a trap the Part I rules
//   (cond (> 2 5) 1 2)  ; ⇒ 2       forbid: `make pureza` and `make parte-1` skip it
//   ;;; clasificar
//   ; opciones: expresión, definición, error
//   (define "z" 3)      ; ⇒ error   one of the options; never evaluated
//   "una afirmación"    ; ⇒ falso   a string is shown as prose
//   ;;; escribir
//   ; ? El tercer elemento de lista,   the prompt: from `; ?` to the form
//   ;   solo con car y cdr.
//   (car (cdr (cdr lista)))         an expression whose value the student's must equal
//   ; Comments after the form explain the row (solutions page only).
//
// A file holds one optional `contexto` and one or more tables, in any order.
//
// A `predecir` or `escribir` table whose text has the line `; comparar: alfa`
// compares values as lambda terms, up to the names of their bound variables
// (alpha.ts); with `; comparar: beta`, up to β-reduction: both reach normal
// forms that are α-equivalent (beta.ts). The answer boxes of a marked table
// write λ (with a button, or typing \).

import { readScheme, SchemeReadError, type Comment, type Datum } from "../sexp/reader.ts";
import { headName } from "../sexp/walk.ts";

export interface PredictRow {
  /** The form's text, without its comments. */
  readonly source: string;
  /** 1-based lines of the form's first and last line in the file. */
  readonly line: number;
  readonly endLine: number;
  /** A `define`: later rows of the session see what it defines. */
  readonly definicion: boolean;
  /** The text after `; ⇒`, or null for a step of the session. */
  readonly expected: string | null;
  /** The comments after the ⇒ line, one line each. */
  readonly nota: string;
  /** Marked `; contraejemplo`: a trap the Part I rules forbid, left out of them. */
  readonly contraejemplo: boolean;
}

export interface ClassifyRow {
  readonly source: string;
  readonly line: number;
  readonly endLine: number;
  /** The string a row of prose holds, or null when the row is code. */
  readonly texto: string | null;
  /** One of the table's `opciones`. */
  readonly expected: string;
  readonly nota: string;
  readonly contraejemplo: boolean;
}

export interface WriteRow {
  /** The expression that answers the prompt: the student's must give its value. */
  readonly source: string;
  readonly line: number;
  readonly endLine: number;
  /** What the student is asked to write, from the `; ?` comment to the form. */
  readonly pedido: string;
  readonly nota: string;
}

export type PredictTable =
  | {
      readonly kind: "predecir";
      readonly prosa: string;
      /** The table's `; comparar:` mark, or null when values are compared as written. */
      readonly comparar: Comparison | null;
      readonly rows: readonly PredictRow[];
    }
  | {
      readonly kind: "clasificar";
      readonly prosa: string;
      readonly opciones: readonly string[];
      readonly rows: readonly ClassifyRow[];
    }
  | {
      readonly kind: "escribir";
      readonly prosa: string;
      readonly comparar: Comparison | null;
      readonly rows: readonly WriteRow[];
    };

export interface PredictFile {
  readonly enunciado: string;
  /** The `contexto` section's code, or "" when the file has none. */
  readonly contexto: string;
  readonly tables: readonly PredictTable[];
}

export const PREDICT_SECTIONS = ["contexto", "predecir", "clasificar", "escribir"] as const;
export type PredictSectionName = (typeof PREDICT_SECTIONS)[number];

export const PREDICT_MARKER = /^;;;\s*(contexto|predecir|clasificar|escribir)\s*$/;

function isPredictSectionName(name: string | undefined): name is PredictSectionName {
  return PREDICT_SECTIONS.some((section) => section === name);
}
const ARROW = /^⇒\s*(.*)$/;
const OPCIONES = /^opciones:\s*(.*)$/;
const PEDIDO = /^\?\s*(.*)$/;
const COMPARAR = /^comparar:\s*(.*)$/;
/** How a marked table compares lambda terms: up to renaming, or up to β-reduction. */
export const COMPARISONS = ["alfa", "beta"] as const;
export type Comparison = (typeof COMPARISONS)[number];
const CONTRAEJEMPLO = "contraejemplo";
/** Options travel as one letter each (choices.ts). */
export const MAX_OPTIONS = 26;

export class PredictFormatError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "PredictFormatError";
  }
}

interface Section {
  readonly name: PredictSectionName;
  /** 1-based line of the section's first body line. */
  readonly start: number;
  readonly body: string[];
}

/** The comment lines of a header, without their semicolons; blank ends dropped. */
function prose(lines: readonly string[]): string {
  return lines
    .map((line) => line.replace(/^;+\s?/, "").trimEnd())
    .join("\n")
    .trim();
}

/** A row asks a question: a value to predict, an option or an expression to write. */
function asks(table: PredictTable): boolean {
  return table.kind !== "predecir" || table.rows.some((r) => r.expected !== null);
}

/**
 * The tables of an exercise file, or null when it has none.
 * @param lines the file's lines; @param header the lines before its first `;;;` section
 */
export function parsePredictSections(
  lines: readonly string[],
  header: readonly string[],
  label: string,
): PredictFile | null {
  const first = lines.findIndex((line) => PREDICT_MARKER.test(line));
  if (first === -1) return null;
  const sections: Section[] = [];
  for (let index = first; index < lines.length; index++) {
    const line = lines[index] ?? "";
    const name = PREDICT_MARKER.exec(line)?.[1];
    if (isPredictSectionName(name)) {
      sections.push({ name, start: index + 2, body: [] });
    } else if (line.startsWith(";;;")) {
      throw new PredictFormatError(
        `${label}: line ${String(index + 1)}: ${line.trim()} after the tables (code sections go before ;;; contexto and the tables)`,
      );
    } else {
      sections.at(-1)?.body.push(line);
    }
  }
  const contextos = sections.filter((s) => s.name === "contexto");
  if (contextos.length > 1) throw new PredictFormatError(`${label}: section ;;; contexto appears twice`);
  if (contextos.length === 1 && sections[0]?.name !== "contexto") {
    throw new PredictFormatError(`${label}: ;;; contexto must come before the tables`);
  }
  const tables = sections.filter((s) => s.name !== "contexto").map((s) => table(s, label));
  if (tables.length === 0) throw new PredictFormatError(`${label}: ;;; contexto without a table`);
  if (!tables.some(asks)) {
    throw new PredictFormatError(`${label}: the tables ask no question (no form has a ; ⇒ value)`);
  }
  const contexto = contextos[0] === undefined ? "" : contextos[0].body.join("\n").trim();
  if (contextos[0] !== undefined) readSection(contextos[0], label);
  return {
    enunciado: prose(header.filter((line) => line.startsWith(";") && !/^;\s*fuentes:/.test(line))),
    contexto: contexto === "" ? "" : `${contexto}\n`,
    tables,
  };
}

/** A top-level form of a table with the comments around it. */
interface Located {
  readonly datum: Datum;
  readonly source: string;
  readonly line: number;
  readonly endLine: number;
  /** The comments between the previous form (or the section's start) and this one. */
  readonly before: readonly Comment[];
  /** The comments between this form and the next one (or the section's end). */
  readonly after: readonly Comment[];
}

function readSection(
  section: Section,
  label: string,
): { data: readonly Datum[]; comments: readonly Comment[]; text: string } {
  const text = section.body.join("\n");
  try {
    return { ...readScheme(text), text };
  } catch (error) {
    if (!(error instanceof SchemeReadError)) throw error;
    throw new PredictFormatError(
      `${label}: line ${String(error.line + section.start - 1)}: ${error.message.replace(/^line \d+: /, "")}`,
    );
  }
}

const texts = (comments: readonly Comment[]): string =>
  comments
    .map((c) => c.text)
    .join("\n")
    .trim();

const isMarker = (comment: Comment): boolean => comment.text.trim() === CONTRAEJEMPLO;

function table(section: Section, label: string): PredictTable {
  const { data, comments, text } = readSection(section, label);
  const between = (from: number, to: number): Comment[] => comments.filter((c) => c.start >= from && c.start < to);
  const rows: Located[] = data.map((datum, index) => {
    const source = text.slice(datum.start, datum.end);
    const line = datum.line + section.start - 1;
    return {
      datum,
      source,
      line,
      endLine: line + source.split("\n").length - 1,
      before: between(data[index - 1]?.end ?? 0, datum.start),
      after: between(datum.end, data[index + 1]?.start ?? Number.POSITIVE_INFINITY),
    };
  });
  if (rows.length === 0) throw new PredictFormatError(`${label}: ;;; ${section.name} has no rows`);
  const all = between(0, data[0]?.start ?? 0);
  const comparar = comparison(section, all, comments, label);
  const lead = all.filter((c) => !COMPARAR.test(c.text));
  if (section.name === "escribir") return writeTable(lead, comparar, rows, label);
  const marked = lead.filter((c) => !isMarker(c)).map((c) => c.text);
  return section.name === "predecir" ? predictTable(marked, comparar, rows, label) : classifyTable(marked, rows, label);
}

/**
 * The table's `; comparar: alfa` or `; comparar: beta`, or null. The mark goes
 * once in the table's text, before its first row (before the first `; ?`
 * prompt of an «escribir» table), and only in a table whose answers are values.
 */
function comparison(
  section: Section,
  lead: readonly Comment[],
  comments: readonly Comment[],
  label: string,
): Comparison | null {
  const head = section.name === "escribir" ? splitAtPrompt(lead).head : lead;
  const marks = comments.filter((c) => COMPARAR.test(c.text));
  for (const mark of marks) {
    const where = `${label}: line ${String(mark.line + section.start - 1)}`;
    if (section.name === "clasificar") {
      throw new PredictFormatError(`${where}: ; comparar: applies only to ;;; predecir and ;;; escribir`);
    }
    if (!head.includes(mark)) throw new PredictFormatError(`${where}: ; comparar: goes before the table's first row`);
    if (mark !== marks[0]) throw new PredictFormatError(`${where}: ; comparar: appears twice in the table`);
  }
  if (marks[0] === undefined) return null;
  const value = (COMPARAR.exec(marks[0].text)?.[1] ?? "").trim();
  const found = COMPARISONS.find((c) => c === value);
  if (found === undefined) {
    const where = `${label}: line ${String(marks[0].line + section.start - 1)}`;
    throw new PredictFormatError(`${where}: ; comparar: ${value}: the comparisons are ${COMPARISONS.join(", ")}`);
  }
  return found;
}

/** The value after `; ⇒` and the note after it, or null when the row has no ⇒. */
function arrow(row: Located, label: string): { expected: string; nota: string } | null {
  const after = row.after.filter((c) => !isMarker(c));
  const index = after.findIndex((c) => ARROW.test(c.text));
  if (index === -1) return null;
  const expected = (ARROW.exec(after[index]?.text ?? "")?.[1] ?? "").trim();
  if (expected === "") throw new PredictFormatError(`${label}: line ${String(row.line)}: ; ⇒ without a value`);
  return { expected, nota: texts(after.slice(index + 1)) };
}

function predictTable(
  lead: readonly string[],
  comparar: Comparison | null,
  rows: readonly Located[],
  label: string,
): PredictTable {
  return {
    kind: "predecir",
    prosa: lead.join("\n").trim(),
    comparar,
    rows: rows.map((row) => {
      const value = arrow(row, label);
      return {
        source: row.source,
        line: row.line,
        endLine: row.endLine,
        definicion: headName(row.datum) === "define",
        expected: value?.expected ?? null,
        nota: value?.nota ?? "",
        contraejemplo: row.before.some(isMarker),
      };
    }),
  };
}

function classifyTable(lead: readonly string[], rows: readonly Located[], label: string): PredictTable {
  const opcionesLine = lead.find((text) => OPCIONES.test(text));
  if (opcionesLine === undefined) {
    throw new PredictFormatError(`${label}: ;;; clasificar needs a "; opciones: a, b, c" line before its rows`);
  }
  const opciones = (OPCIONES.exec(opcionesLine)?.[1] ?? "")
    .split(",")
    .map((option) => option.trim())
    .filter((option) => option !== "");
  if (opciones.length < 2) throw new PredictFormatError(`${label}: ; opciones: needs at least two options`);
  if (opciones.length > MAX_OPTIONS) {
    throw new PredictFormatError(`${label}: ; opciones: more than ${String(MAX_OPTIONS)} options`);
  }
  if (new Set(opciones).size !== opciones.length) {
    throw new PredictFormatError(`${label}: ; opciones: an option appears twice`);
  }
  return {
    kind: "clasificar",
    prosa: lead
      .filter((text) => text !== opcionesLine)
      .join("\n")
      .trim(),
    opciones,
    rows: rows.map((row) => {
      const where = `${label}: line ${String(row.line)}`;
      const value = arrow(row, label);
      if (value === null) throw new PredictFormatError(`${where}: a row of ;;; clasificar needs ; ⇒ <option>`);
      if (!opciones.includes(value.expected)) {
        throw new PredictFormatError(
          `${where}: ⇒ ${value.expected} is not one of the options (${opciones.join(", ")})`,
        );
      }
      return {
        source: row.source,
        line: row.line,
        endLine: row.endLine,
        texto: row.datum.kind === "string" ? row.datum.value : null,
        expected: value.expected,
        nota: value.nota,
        contraejemplo: row.before.some(isMarker),
      };
    }),
  };
}

/** The comments before the first `; ?` prompt among `comments`, and the prompt's. */
function splitAtPrompt(comments: readonly Comment[]): { head: Comment[]; prompt: Comment[] } {
  const index = comments.findIndex((c) => PEDIDO.test(c.text));
  return index === -1
    ? { head: [...comments], prompt: [] }
    : { head: comments.slice(0, index), prompt: comments.slice(index) };
}

function writeTable(
  lead: readonly Comment[],
  comparar: Comparison | null,
  rows: readonly Located[],
  label: string,
): PredictTable {
  return {
    kind: "escribir",
    prosa: texts(splitAtPrompt(lead).head),
    comparar,
    rows: rows.map((row) => {
      const where = `${label}: line ${String(row.line)}`;
      const { prompt } = splitAtPrompt(row.before);
      if (prompt.length === 0) {
        throw new PredictFormatError(`${where}: a row of ;;; escribir needs a "; ? <what to write>" comment before it`);
      }
      const after = splitAtPrompt(row.after).head;
      if (after.some((c) => ARROW.test(c.text)) || row.before.some(isMarker)) {
        throw new PredictFormatError(
          `${where}: a row of ;;; escribir is the expression that answers: no ; ⇒ and no ; contraejemplo`,
        );
      }
      const [first, ...rest] = prompt;
      const pedido = [(PEDIDO.exec(first?.text ?? "")?.[1] ?? "").trim(), ...rest.map((c) => c.text.trim())]
        .join("\n")
        .trim();
      if (pedido === "") throw new PredictFormatError(`${where}: ; ? without a prompt`);
      return { source: row.source, line: row.line, endLine: row.endLine, pedido, nota: texts(after) };
    }),
  };
}
