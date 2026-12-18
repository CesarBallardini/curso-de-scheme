// What the page receives for a `::: predecir` exercise: the code of every row
// and the classification options, never the values to predict (the browser
// computes them), and the right options of the classifications and the
// answers of the «escribir» rows encoded.

import { isArrayOf, isBoolean, isFields, isNumber, isString } from "../guards.ts";
import { encodeChoices, encodeText } from "./choices.ts";
import { COMPARISONS, type Comparison, type PredictFile } from "./predict-file.ts";

/** A row of the session the evaluator replays: see application/predict.ts. */
export interface SessionRow {
  readonly source: string;
  readonly definicion: boolean;
}

export interface Session {
  readonly contexto: string;
  /** Every row of every `predecir` table, in file order. */
  readonly rows: readonly SessionRow[];
}

export interface PredictRowView {
  /** The question's number in the exercise, or null for a step of the session. */
  readonly n: number | null;
  /** The row's index in the session. */
  readonly paso: number;
  /** The row's code, highlighted. */
  readonly html: string;
}

export interface ClassifyRowView {
  readonly n: number;
  /** A row of prose, or null for a row of code. */
  readonly texto: string | null;
  /** The row's code, highlighted; "" for a row of prose. */
  readonly html: string;
}

export interface WriteRowView {
  readonly n: number;
  /** What the student is asked to write. */
  readonly pedido: string;
  /** The number of session rows before this one: they run before the student's expression. */
  readonly paso: number;
  /** encodeText of the expression that answers. */
  readonly clave: readonly number[];
}

export type TableView =
  | {
      readonly tipo: "predecir";
      readonly prosa: string;
      /** The table's `; comparar:` mark: terms compared up to alfa or beta, and boxes that write λ. */
      readonly comparar: Comparison | null;
      readonly filas: readonly PredictRowView[];
    }
  | {
      readonly tipo: "clasificar";
      readonly prosa: string;
      readonly opciones: readonly string[];
      /** encodeChoices of the right options, row by row. */
      readonly clave: string;
      readonly filas: readonly ClassifyRowView[];
    }
  | {
      readonly tipo: "escribir";
      readonly prosa: string;
      readonly comparar: Comparison | null;
      readonly filas: readonly WriteRowView[];
    };

export interface PredictView {
  readonly enunciado: string;
  /** The context's code, highlighted; "" when there is none. */
  readonly contexto: string;
  readonly sesion: Session;
  readonly tablas: readonly TableView[];
  /** The number of questions, for «k de n». */
  readonly preguntas: number;
}
function isNullableNumber(value: unknown): value is number | null {
  return value === null || isNumber(value);
}

function isComparison(value: unknown): value is Comparison | null {
  return value === null || COMPARISONS.some((comparison) => comparison === value);
}

function isSessionRow(value: unknown): value is SessionRow {
  return isFields(value) && isString(value.source) && isBoolean(value.definicion);
}

function isPredictRowView(value: unknown): value is PredictRowView {
  return isFields(value) && isNullableNumber(value.n) && isNumber(value.paso) && isString(value.html);
}

function isClassifyRowView(value: unknown): value is ClassifyRowView {
  return (
    isFields(value) && isNumber(value.n) && (value.texto === null || isString(value.texto)) && isString(value.html)
  );
}

function isWriteRowView(value: unknown): value is WriteRowView {
  return (
    isFields(value) &&
    isNumber(value.n) &&
    isString(value.pedido) &&
    isNumber(value.paso) &&
    isArrayOf(value.clave, isNumber)
  );
}

function isTableView(value: unknown): value is TableView {
  if (!isFields(value) || !isString(value.prosa)) return false;
  switch (value.tipo) {
    case "predecir":
      return isComparison(value.comparar) && isArrayOf(value.filas, isPredictRowView);
    case "clasificar":
      return isArrayOf(value.opciones, isString) && isString(value.clave) && isArrayOf(value.filas, isClassifyRowView);
    case "escribir":
      return isComparison(value.comparar) && isArrayOf(value.filas, isWriteRowView);
    default:
      return false;
  }
}

/** The view as a page carries it (src/adapters/markdown-it/predict-tags.ts), checked. */
export function isPredictView(value: unknown): value is PredictView {
  return (
    isFields(value) &&
    isString(value.enunciado) &&
    isString(value.contexto) &&
    isFields(value.sesion) &&
    isString(value.sesion.contexto) &&
    isArrayOf(value.sesion.rows, isSessionRow) &&
    isArrayOf(value.tablas, isTableView) &&
    isNumber(value.preguntas)
  );
}

/** @param highlight turns Scheme code into the page's highlighted HTML */
export function predictView(file: PredictFile, highlight: (code: string) => string): PredictView {
  const rows: SessionRow[] = [];
  let n = 0;
  const tablas = file.tables.map((table): TableView => {
    if (table.kind === "clasificar") {
      return {
        tipo: "clasificar",
        prosa: table.prosa,
        opciones: table.opciones,
        clave: encodeChoices(table.rows.map((row) => table.opciones.indexOf(row.expected))),
        filas: table.rows.map((row) => ({
          n: ++n,
          texto: row.texto,
          html: row.texto === null ? highlight(row.source) : "",
        })),
      };
    }
    if (table.kind === "escribir") {
      return {
        tipo: "escribir",
        prosa: table.prosa,
        comparar: table.comparar,
        filas: table.rows.map((row) => ({
          n: ++n,
          pedido: row.pedido,
          paso: rows.length,
          clave: encodeText(row.source),
        })),
      };
    }
    return {
      tipo: "predecir",
      prosa: table.prosa,
      comparar: table.comparar,
      filas: table.rows.map((row) => {
        rows.push({ source: row.source, definicion: row.definicion });
        return { n: row.expected === null ? null : ++n, paso: rows.length - 1, html: highlight(row.source) };
      }),
    };
  });
  return {
    enunciado: file.enunciado,
    contexto: file.contexto === "" ? "" : highlight(file.contexto),
    sesion: { contexto: file.contexto, rows },
    tablas,
    preguntas: n,
  };
}
