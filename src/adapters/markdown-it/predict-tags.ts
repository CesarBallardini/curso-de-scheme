// What a page shows for the tables of an exercise (core/predict):
// - `::: predecir <id>`: the PredecirValor component of the site's theme, with
//   the rows' code and never their values. The view travels URI-encoded, like
//   the code of EjecutorScheme (editor-tag.ts).
// - `::: solucion <id>`: static tables with the values and the notes, built here.

import type { PredictFile, PredictTable } from "../../core/predict/predict-file.ts";
import type { PredictView } from "../../core/predict/view.ts";

export type Highlight = (code: string) => string;
export type Escape = (text: string) => string;

export function predictTag(view: PredictView): string {
  return `<PredecirValor datos="${encodeURIComponent(JSON.stringify(view))}" />\n`;
}

/** Comment text as paragraphs: a blank line separates them. */
export function paragraphs(text: string, cssClass: string, escape: Escape): string {
  return text
    .split(/\n\s*\n/)
    .map((paragraph) => paragraph.replace(/\s*\n\s*/g, " ").trim())
    .filter((paragraph) => paragraph !== "")
    .map((paragraph) => `<p v-pre class="${cssClass}">${escape(paragraph)}</p>\n`)
    .join("");
}

function nota(text: string, escape: Escape): string {
  return paragraphs(text, "predecir-nota", escape);
}

function tableHtml(
  table: PredictTable,
  first: number,
  highlight: Highlight,
  escape: Escape,
): { html: string; next: number } {
  let n = first;
  const heads = {
    predecir: ["Expresión", "Valor"],
    clasificar: ["Frase", "Respuesta"],
    escribir: ["Pedido", "Una respuesta"],
  };
  const head = ["N.º", ...heads[table.kind]];
  let rows: string[];
  if (table.kind === "predecir") {
    rows = table.rows.map((row) =>
      row.expected === null
        ? `<tr class="predecir-paso"><td></td><td>${highlight(row.source)}</td><td>se evalúa, sin pregunta</td></tr>\n`
        : `<tr><td>${String(n++)}</td><td>${highlight(row.source)}</td><td><code>${escape(row.expected)}</code>${nota(row.nota, escape)}</td></tr>\n`,
    );
  } else if (table.kind === "clasificar") {
    rows = table.rows.map(
      (row) =>
        `<tr><td>${String(n++)}</td><td>${row.texto === null ? highlight(row.source) : escape(row.texto)}</td><td>${escape(row.expected)}${nota(row.nota, escape)}</td></tr>\n`,
    );
  } else {
    rows = table.rows.map(
      (row) =>
        `<tr><td>${String(n++)}</td><td>${paragraphs(row.pedido, "predecir-pedido", escape)}</td><td>${highlight(row.source)}${nota(row.nota, escape)}</td></tr>\n`,
    );
  }
  const options =
    table.kind === "clasificar"
      ? `<p v-pre class="predecir-opciones">Opciones: ${table.opciones.map(escape).join(", ")}.</p>\n`
      : "";
  return {
    html:
      `${paragraphs(table.prosa, "predecir-prosa", escape)}${options}` +
      `<table v-pre class="predecir-tabla predecir-solucion">\n<thead><tr>${head.map((h) => `<th>${h}</th>`).join("")}</tr></thead>\n` +
      `<tbody>\n${rows.join("")}</tbody>\n</table>\n`,
    next: n,
  };
}

/** The solution of an exercise's tables: the context, then every table with its values. */
export function predictSolutionHtml(file: PredictFile, highlight: Highlight, escape: Escape): string {
  const context =
    file.contexto === "" ? "" : `<div v-pre class="predecir-contexto">${highlight(file.contexto)}</div>\n`;
  let n = 1;
  const tables = file.tables.map((table) => {
    const { html, next } = tableHtml(table, n, highlight, escape);
    n = next;
    return html;
  });
  return `${context}${tables.join("")}`;
}
