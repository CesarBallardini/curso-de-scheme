import { fileURLToPath } from "node:url";
import MarkdownIt from "markdown-it";
import { describe, expect, it } from "vitest";
import { courseMarkdown } from "../../../src/adapters/markdown-it/course-plugin.ts";
import type { DotRenderer } from "../../../src/adapters/markdown-it/diagrams.ts";
import { boxDirectives, exerciseDirectives } from "../../../src/adapters/markdown-it/directives.ts";
import { editorTag } from "../../../src/adapters/markdown-it/editor-tag.ts";
import { schemeMarkdown } from "../../../src/adapters/markdown-it/plugin.ts";
import { MemorySources } from "../../support/memory-sources.ts";

const EXERCISE = `; fuentes: X-1
;;; propuesto
(define (doble n) ...)
;;; solucion
(define (doble n) (* 2 n))
;;; alternativa con-suma
(define (doble n) (+ n n))
;;; alternativa otra
(define (doble n) (- (* 3 n) n))
;;; pruebas
(probar "uno" (doble 1) 2)
`;

const sources = new MemorySources({
  "ejercicios/capitulo-01/1-5-01-doble.scm": EXERCISE,
  "ejercicios/capitulo-01/1-5-02-sola.scm": EXERCISE.replace(/;;; alternativa[^]*(?=;;; pruebas)/, ""),
  "ejemplos/capitulo-01/1-1-hola.scm": '"¡Hola!" ; ⇒ "¡Hola!"\n',
});

function renderer(): MarkdownIt {
  const md = new MarkdownIt();
  const escape = (text: string): string => md.utils.escapeHtml(text);
  schemeMarkdown(md, [...exerciseDirectives(sources, sources, escape), ...boxDirectives(escape)]);
  return md;
}

const render = (markdown: string): string => renderer().render(markdown);
const decode = (html: string, attribute: string): string[] =>
  [...html.matchAll(new RegExp(`${attribute}="([^"]*)"`, "g"))].map((m) => decodeURIComponent(m[1] ?? ""));

describe("editorTag", () => {
  it("URI-encodes the code and the tests", () => {
    expect(editorTag({ codigo: '(f "a")', pruebas: "{{x}}" })).toBe(
      '<EjecutorScheme codigo="(f%20%22a%22)" pruebas="%7B%7Bx%7D%7D" />\n',
    );
    expect(editorTag({ codigo: "1" })).toBe('<EjecutorScheme codigo="1" />\n');
  });

  it("gives a block whose code contains λ the block of lambda terms", () => {
    expect(editorTag({ codigo: "'(λ x x)" })).toBe(`<EjecutorTerminos codigo="${encodeURIComponent("'(λ x x)")}" />\n`);
    expect(editorTag({ codigo: "(lambda (x) x)" })).toBe('<EjecutorScheme codigo="(lambda%20(x)%20x)" />\n');
  });
});

describe("the scheme fence", () => {
  it("becomes a runnable block", () => {
    const html = render("```scheme\n(+ 1 2)\n```\n");
    expect(html).toContain("<EjecutorScheme");
    expect(decode(html, "codigo")).toEqual(["(+ 1 2)\n"]);
    expect(html).not.toContain("pruebas=");
  });

  it("stays static with sin-ejecutar, without the flag in its class", () => {
    const html = render("```scheme sin-ejecutar\n(set! x 1)\n```\n");
    expect(html).not.toContain("EjecutorScheme");
    expect(html).toContain('<code class="language-scheme">(set! x 1)');
  });

  it("stays static inside a contraejemplo box, nested or not", () => {
    const html = render("::: contraejemplo\n```scheme\n(set! x 1)\n```\n:::\n\n```scheme\n(+ 1 2)\n```\n");
    expect(html).toContain('<div class="custom-block curso-contraejemplo">');
    expect(html).toContain('<code class="language-scheme">(set! x 1)');
    expect(decode(html, "codigo")).toEqual(["(+ 1 2)\n"]);
  });

  it("stays static after a closed contraejemplo box nested in an open one", () => {
    const html = render(
      ":::: contraejemplo\n::: contraejemplo\nadentro\n:::\n\n```scheme\n(set! x 1)\n```\n::::\n\n```scheme\n(+ 1 2)\n```\n",
    );
    expect(html).toContain('<code class="language-scheme">(set! x 1)');
    expect(decode(html, "codigo")).toEqual(["(+ 1 2)\n"]);
  });

  it("leaves other languages alone", () => {
    const html = render("```haskell\ndoble :: Int -> Int\n```\n");
    expect(html).toContain('<code class="language-haskell">');
    expect(html).not.toContain("EjecutorScheme");
  });
});

describe("the exercise directives", () => {
  it("ejercicio renders the statement and the propuesto with its hidden tests", () => {
    const html = render("::: ejercicio 1-5-01 El doble\nEscribir `doble`.\n:::\n");
    expect(html).toContain('<div class="ejercicio" id="ejercicio-1-5-01">');
    expect(html).toContain('<p class="ejercicio-titulo">Ejercicio 1-5-01: El doble</p>');
    expect(html).toContain("<p>Escribir <code>doble</code>.</p>");
    expect(decode(html, "codigo")).toEqual(["(define (doble n) ...)\n"]);
    expect(decode(html, "pruebas")).toEqual(['(probar "uno" (doble 1) 2)\n']);
    expect(html.indexOf("Escribir")).toBeLessThan(html.indexOf("<EjecutorScheme"));
  });

  it("solucion renders the solution, verifiable", () => {
    const html = render("::: solucion 1-5-01\n:::\n");
    expect(html).toContain('<p class="solucion-titulo">Solución del ejercicio 1-5-01</p>');
    expect(decode(html, "codigo")).toEqual(["(define (doble n) (* 2 n))\n"]);
    expect(decode(html, "pruebas")).toEqual(['(probar "uno" (doble 1) 2)\n']);
    expect(html).toContain('<div class="solucion" id="solucion-1-5-01">');
  });

  it("solucion with a name renders that alternative, verifiable, with an optional title", () => {
    const html = render("::: solucion 1-5-01 otra\nOtra forma.\n:::\n");
    expect(html).toContain('<div class="solucion" id="solucion-1-5-01-otra">');
    expect(html).toContain('<p class="solucion-titulo">Otra solución del ejercicio 1-5-01</p>');
    expect(html).toContain("<p>Otra forma.</p>");
    expect(decode(html, "codigo")).toEqual(["(define (doble n) (- (* 3 n) n))\n"]);
    expect(decode(html, "pruebas")).toEqual(['(probar "uno" (doble 1) 2)\n']);
    const titled = render("::: solucion  1-5-01  con-suma  Con una suma <b>\n:::\n");
    expect(titled).toContain(
      '<p class="solucion-titulo">Otra solución del ejercicio 1-5-01: Con una suma &lt;b&gt;</p>',
    );
    expect(decode(titled, "codigo")).toEqual(["(define (doble n) (+ n n))\n"]);
  });

  it("a directive nested in one of the same name closes with its own argument", () => {
    const html = render(":::: solucion 1-5-01 con-suma\n::: solucion 1-5-01 otra\n:::\n::::\n");
    expect(html.indexOf('id="solucion-1-5-01-con-suma"')).toBeLessThan(html.indexOf('id="solucion-1-5-01-otra"'));
    // The inner block closes first: its editor comes first.
    expect(decode(html, "codigo")).toEqual(["(define (doble n) (- (* 3 n) n))\n", "(define (doble n) (+ n n))\n"]);
  });

  it.each([
    [
      "::: solucion 1-5-01 nada\n:::\n",
      "::: solucion 1-5-01 nada: no ;;; alternativa nada in the exercise file (it has con-suma, otra)",
    ],
    [
      "::: solucion 1-5-02 nada\n:::\n",
      "::: solucion 1-5-02 nada: no ;;; alternativa nada in the exercise file (it has none)",
    ],
    ["::: solucion 1-5-01 Con-Suma\n:::\n", "no ;;; alternativa Con-Suma"],
  ])("an unknown alternative is a build error (%j)", (markdown, message) => {
    expect(() => render(markdown)).toThrow(message);
  });

  it("ejemplo renders the example file, runnable, with an optional title", () => {
    const html = render("::: ejemplo 1-1-hola Un saludo <b>\nTexto.\n:::\n");
    expect(html).toContain('<p class="ejemplo-titulo">Un saludo &lt;b&gt;</p>');
    expect(decode(html, "codigo")).toEqual(['"¡Hola!" ; ⇒ "¡Hola!"\n']);
    expect(render("::: ejemplo 1-1-hola\n:::\n")).not.toContain("ejemplo-titulo");
  });

  it.each([
    ["::: ejercicio 1-9-99\n:::\n", "::: ejercicio/predecir/solucion 1-9-99: no file"],
    ["::: solucion 1-9-99\n:::\n", "::: ejercicio/predecir/solucion 1-9-99: no file"],
    ["::: ejemplo 1-9-nada\n:::\n", "::: ejemplo 1-9-nada: no file"],
  ])("an unknown id is a build error (%j)", (markdown, message) => {
    expect(() => render(markdown)).toThrow(message);
  });

  it("a malformed exercise file is a build error", () => {
    const broken = new MemorySources({ "ejercicios/capitulo-01/1-1-01-x.scm": ";;; propuesto\n" });
    const md = new MarkdownIt();
    schemeMarkdown(
      md,
      exerciseDirectives(broken, broken, (t) => t),
    );
    expect(() => md.render("::: ejercicio 1-1-01\n:::\n")).toThrow("missing section");
  });
});

describe("the boxes", () => {
  it.each([
    ["actividad", "Actividad"],
    ["plantilla", "Plantilla"],
    ["haskell", "La misma idea en Haskell / ML"],
    ["contraejemplo", "Contraejemplo (no se ejecuta)"],
  ])("%s has its default title", (name, title) => {
    expect(render(`::: ${name}\ntexto\n:::\n`)).toBe(
      `<div class="custom-block curso-${name}">\n<p class="custom-block-title">${title}</p>\n<p>texto</p>\n</div>\n`,
    );
  });

  it("take a title from the directive, escaped", () => {
    expect(render("::: actividad Probar <script>\n:::\n")).toContain(
      '<p class="custom-block-title">Probar &lt;script&gt;</p>',
    );
  });
});

/** Graphviz stand-in: the course plugin only needs a function from DOT to SVG. */
const fakeDot: DotRenderer = (source) => `<svg><text>${source}</text></svg>`;

describe("courseMarkdown", () => {
  it("renders a page against the files under a root", () => {
    const md = new MarkdownIt();
    courseMarkdown(fileURLToPath(new URL("../../fixtures/repo", import.meta.url)), fakeDot)(md);
    const html = md.render("::: solucion 1-1-01\n:::\n\n::: haskell Tipos <a>\n:::\n");
    expect(decode(html, "codigo")).toEqual(["(define (doble n)\n  (* 2 n))\n"]);
    expect(html).toContain("Tipos &lt;a&gt;");
  });

  it("renders an alternative of a file on disk, and fails on an alternative the file lacks", () => {
    const md = new MarkdownIt();
    courseMarkdown(fileURLToPath(new URL("../../fixtures/repo", import.meta.url)), fakeDot)(md);
    expect(decode(md.render("::: solucion 1-1-06 con-suma\n:::\n"), "codigo")).toEqual([
      "(define (doble n)\n  (+ n n))\n",
    ]);
    expect(() => md.render("::: solucion 1-1-06 nada\n:::\n")).toThrow(
      "::: solucion 1-1-06 nada: no ;;; alternativa nada in the exercise file (it has con-suma, rota, con-display)",
    );
  });

  it("highlights the rows of a table with the page's highlighter, or as plain code without one", () => {
    const root = fileURLToPath(new URL("../../fixtures/tablas", import.meta.url));
    const plain = new MarkdownIt();
    courseMarkdown(root, fakeDot)(plain);
    expect(plain.render("::: solucion 1-1-01\n:::\n")).toContain("<pre><code>(+ 1 2)</code></pre>");
    const shiki = new MarkdownIt({ highlight: (code) => `<pre class="shiki">${code}</pre>` });
    courseMarkdown(root, fakeDot)(shiki);
    expect(shiki.render("::: solucion 1-1-01\n:::\n")).toContain('<pre class="shiki">(+ 1 2)</pre>');
  });
});
