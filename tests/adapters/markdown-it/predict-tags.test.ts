import MarkdownIt from "markdown-it";
import { describe, expect, it } from "vitest";
import { exerciseDirectives } from "../../../src/adapters/markdown-it/directives.ts";
import { paragraphs } from "../../../src/adapters/markdown-it/predict-tags.ts";
import { schemeMarkdown } from "../../../src/adapters/markdown-it/plugin.ts";
import { isPredictView, type PredictView } from "../../../src/core/predict/view.ts";
import { MemorySources } from "../../support/memory-sources.ts";

const TABLES = `; fuentes: X
; Enunciado {{ no }}
;;; contexto
(define x 2)
;;; predecir
; Prosa de la tabla.
(define y 3)
(+ x y)   ; ⇒ 5
; Porque x vale 2.
;;; clasificar
; opciones: expresión, error
"una <frase>" ; ⇒ error
x ; ⇒ expresión
;;; escribir
; ? El doble de <x>.
(* 2 x)
; Cualquier forma vale.
`;

const CODE = `; fuentes: X
;;; propuesto
(define (f) ...)
;;; solucion
(define (f) 1)
;;; alternativa otra
(define (f) (+ 0 1))
;;; pruebas
(probar "f" (f) 1)
`;

const sources = new MemorySources({
  "ejercicios/capitulo-01/1-1-01-tablas.scm": TABLES,
  "ejercicios/capitulo-01/1-1-02-codigo.scm": CODE,
  "ejercicios/capitulo-01/1-1-03-mixto.scm": `${CODE};;; predecir\n(+ 1 1) ; ⇒ 2\n`,
});

function render(markdown: string, highlight?: (code: string) => string): string {
  const md = new MarkdownIt();
  const escape = (text: string): string => md.utils.escapeHtml(text);
  schemeMarkdown(md, exerciseDirectives(sources, sources, escape, highlight));
  return md.render(markdown);
}

function viewOf(html: string): PredictView {
  const encoded = /<PredecirValor datos="([^"]*)" \/>/.exec(html)?.[1];
  if (encoded === undefined) throw new Error(`no PredecirValor in ${html}`);
  // The component checks what it decodes with the same guard.
  const view: unknown = JSON.parse(decodeURIComponent(encoded));
  if (!isPredictView(view)) throw new Error(`not a PredictView: ${JSON.stringify(view)}`);
  return view;
}

describe("::: predecir", () => {
  it("renders the statement and the component, with the rows' code and no value", () => {
    const html = render("::: predecir 1-1-01 Primeras filas\nTexto del enunciado.\n:::\n", (code) => `[${code}]`);
    expect(html).toContain('<div class="ejercicio predecir" id="ejercicio-1-1-01">');
    expect(html).toContain('<p class="ejercicio-titulo">Ejercicio 1-1-01: Primeras filas</p>');
    expect(html).toContain("<p>Texto del enunciado.</p>");
    const view = viewOf(html);
    expect(view.contexto).toBe("[(define x 2)\n]");
    expect(view.sesion.rows.map((r) => r.source)).toEqual(["(define y 3)", "(+ x y)"]);
    expect(view.preguntas).toBe(4);
    expect(html).not.toContain("Porque");
    expect(decodeURIComponent(html)).not.toContain("⇒");
  });

  it("gives the tables of a mixed file an anchor apart from its code's", () => {
    const html = render("::: ejercicio 1-1-03\n:::\n\n::: predecir 1-1-03\n:::\n");
    expect(html).toContain('<div class="ejercicio" id="ejercicio-1-1-03">');
    expect(html).toContain('<div class="ejercicio predecir" id="ejercicio-1-1-03-tablas">');
  });

  it("escapes code with the plain highlighter when the page has none", () => {
    const view = viewOf(render("::: predecir 1-1-01\n:::\n"));
    expect(view.tablas[0]?.tipo === "predecir" ? view.tablas[0].filas[1]?.html : "").toBe(
      "<pre><code>(+ x y)</code></pre>",
    );
  });

  it("fails for a file without tables, and ::: ejercicio fails for a file without code", () => {
    expect(() => render("::: predecir 1-1-02\n:::\n")).toThrow(
      "::: predecir 1-1-02: the file has no ;;; predecir, ;;; clasificar or ;;; escribir table",
    );
    expect(() => render("::: ejercicio 1-1-01\n:::\n")).toThrow(
      "::: ejercicio 1-1-01: the file has no code to write (its tables go in ::: predecir)",
    );
    expect(() => render("::: predecir 9-9-99\n:::\n")).toThrow(
      "::: ejercicio/predecir/solucion 9-9-99: no file ejercicios/capitulo-NN/9-9-99-*.scm",
    );
  });
});

describe("::: solucion for a file with tables", () => {
  it("shows the context and every table with its values and notes, kept away from Vue", () => {
    const html = render("::: solucion 1-1-01\n:::\n");
    expect(html).toContain('<p class="solucion-titulo">Solución del ejercicio 1-1-01</p>');
    expect(html).not.toContain("<EjecutorScheme");
    expect(html).toContain('<div v-pre class="predecir-contexto"><pre><code>(define x 2)\n</code></pre></div>');
    expect(html).toContain('<p v-pre class="predecir-prosa">Prosa de la tabla.</p>');
    expect(html).toContain('<table v-pre class="predecir-tabla predecir-solucion">');
    expect(html).toContain("<thead><tr><th>N.º</th><th>Expresión</th><th>Valor</th></tr></thead>");
    expect(html).toContain(
      '<tr class="predecir-paso"><td></td><td><pre><code>(define y 3)</code></pre></td><td>se evalúa, sin pregunta</td></tr>',
    );
    expect(html).toContain(
      '<tr><td>1</td><td><pre><code>(+ x y)</code></pre></td><td><code>5</code><p v-pre class="predecir-nota">Porque x vale 2.</p>\n</td></tr>',
    );
    expect(html).toContain('<p v-pre class="predecir-opciones">Opciones: expresión, error.</p>');
    expect(html).toContain("<thead><tr><th>N.º</th><th>Frase</th><th>Respuesta</th></tr></thead>");
    expect(html).toContain("<tr><td>2</td><td>una &lt;frase&gt;</td><td>error</td></tr>");
    expect(html).toContain("<tr><td>3</td><td><pre><code>x</code></pre></td><td>expresión</td></tr>");
    expect(html).toContain("<thead><tr><th>N.º</th><th>Pedido</th><th>Una respuesta</th></tr></thead>");
    expect(html).toContain(
      '<tr><td>4</td><td><p v-pre class="predecir-pedido">El doble de &lt;x&gt;.</p>\n</td><td><pre><code>(* 2 x)</code></pre><p v-pre class="predecir-nota">Cualquier forma vale.</p>\n</td></tr>',
    );
  });

  it("shows the code solution and then the tables of a mixed file; an alternative needs code", () => {
    const html = render("::: solucion 1-1-03\n:::\n");
    expect(html.indexOf("<EjecutorScheme")).toBeGreaterThan(-1);
    expect(html.indexOf("<EjecutorScheme")).toBeLessThan(html.indexOf("predecir-tabla"));
    expect(render("::: solucion 1-1-03 otra\n:::\n")).not.toContain("predecir-tabla");
    expect(() => render("::: solucion 1-1-01 otra\n:::\n")).toThrow(
      "::: solucion 1-1-01 otra: the exercise has no code, so no alternativa",
    );
  });
});

describe("isPredictView", () => {
  const view = viewOf(render("::: predecir 1-1-01\n:::\n"));
  const [predecir, clasificar, escribir] = view.tablas;

  it("accepts the view of every kind of table, as the page carries it", () => {
    expect(view.tablas.map((t) => t.tipo)).toEqual(["predecir", "clasificar", "escribir"]);
  });

  it.each([
    ["not an object", null],
    ["no session", { ...view, sesion: null }],
    ["a session row without definicion", { ...view, sesion: { ...view.sesion, rows: [{ source: "x" }] } }],
    ["a table that is not an object", { ...view, tablas: [null] }],
    ["a table without its prose", { ...view, tablas: [{ ...predecir, prosa: undefined }] }],
    ["an unknown kind of table", { ...view, tablas: [{ ...predecir, tipo: "adivinar" }] }],
    ["an unknown comparison", { ...view, tablas: [{ ...predecir, comparar: "gama" }] }],
    ["a classification without its key", { ...view, tablas: [{ ...clasificar, clave: undefined }] }],
    [
      "an escribir row with a key of text",
      { ...view, tablas: [{ ...escribir, filas: [{ n: 1, pedido: "", paso: 0, clave: "x" }] }] },
    ],
    ["a count of questions in text", { ...view, preguntas: "4" }],
  ])("refuses %s", (_, value) => {
    expect(isPredictView(value)).toBe(false);
  });
});

describe("paragraphs", () => {
  it("joins the lines of a paragraph and escapes them", () => {
    expect(paragraphs("uno\ndos\n\n  \n<tres>", "c", (t) => t.replace("<", "&lt;"))).toBe(
      '<p v-pre class="c">uno dos</p>\n<p v-pre class="c">&lt;tres></p>\n',
    );
    expect(paragraphs("", "c", (t) => t)).toBe("");
  });
});
