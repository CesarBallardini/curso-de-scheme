import { describe, expect, it } from "vitest";
import {
  blocksOf,
  htmlToText,
  isSolutionsPage,
  MAX_CHUNK_CHARS,
  pack,
  pageSections,
  readableHtml,
  sectionChunks,
  sectionText,
  unescapeHtml,
  withoutElements,
} from "../../../src/core/assistant/sections.ts";

describe("unescapeHtml", () => {
  it("decodes named, decimal and hexadecimal entities, and leaves unknown ones", () => {
    expect(unescapeHtml("&lt;a&gt; &amp; &quot;&apos; &#955;&#x3BB;&#X3bb;&nbsp;&foo;")).toBe(
      `<a> & "' λλλ${String.fromCharCode(0xa0)}&foo;`,
    );
  });
});

describe("htmlToText", () => {
  it("drops tags and zero-width spaces and joins the spaces", () => {
    expect(htmlToText("<p>Una <code>lista</code>\n  vacía​</p> ")).toBe("Una lista vacía");
  });
});

describe("withoutElements", () => {
  it("drops each matching element with what it nests", () => {
    const html = 'a<span class="x"><span>b</span>c</span>d<span class="x">e</span>f<span>g</span>';
    expect(withoutElements(html, /<span class="x"/g, "span")).toBe("adf<span>g</span>");
  });

  it("drops to the end an element that is never closed", () => {
    expect(withoutElements('a<span class="x">b', /<span class="x"/g, "span")).toBe("a");
  });
});

describe("readableHtml", () => {
  it("turns a formula into its TeX", () => {
    const katex =
      '<span class="katex"><span class="katex-mathml"><math><semantics><mrow><mi>λ</mi></mrow>' +
      '<annotation encoding="application/x-tex">\\lambda x</annotation></semantics></math></span>' +
      '<span class="katex-html" aria-hidden="true"><span class="base"><span>λ</span></span></span></span>';
    expect(htmlToText(readableHtml(`<p>Sea ${katex}.</p>`))).toBe("Sea \\lambda x .");
    expect(readableHtml("<math><mi>x</mi></math>")).toBe("");
  });

  it("drops the diagrams and turns a runnable block into its code", () => {
    const code = encodeURIComponent("(< 1 2)\n");
    expect(
      readableHtml(
        `<div><svg width="1"><text>⏚</text></svg></div><DiagramaMermaid codigo="x" />` +
          `<EjecutorScheme codigo="${code}" :id="1" />`,
      ),
    ).toBe("<div></div><pre><code>(&lt; 1 2)\n</code></pre>");
    expect(readableHtml(`<EjecutorTerminos codigo="${encodeURIComponent("'(λ x x)")}" />`)).toBe(
      "<pre><code>'(λ x x)</code></pre>",
    );
  });
});

describe("blocksOf", () => {
  it("gives paragraphs, items, table rows and code blocks in order", () => {
    const html =
      "<p>Uno</p><ul><li>a</li><li> </li></ul>" +
      "<table><tr><th>A</th><th>B</th></tr><tr><td>1</td><td>2</td></tr></table>" +
      '<div class="language-scheme"><pre class="shiki"><code><span>(car</span> x)\n</code></pre></div>';
    expect(blocksOf(html)).toEqual(["Uno", "a", "A | B", "1 | 2", "```\n(car x)\n```"]);
  });

  it("takes the code out of an item that holds it", () => {
    expect(blocksOf("<li>Así:<pre><code>(f)</code></pre></li>")).toEqual(["```\n(f)\n```"]);
  });

  it("takes text without blocks as one block, and gives nothing for no text", () => {
    expect(blocksOf("solo <b>texto</b>")).toEqual(["solo texto"]);
    expect(blocksOf("<div> </div>")).toEqual([]);
  });
});

describe("pageSections", () => {
  it("splits a page at its h1, h2 and h3 headings", () => {
    const html =
      "<p>Antes.</p>" +
      '<h1 id="titulo" tabindex="-1">Título <a class="header-anchor" href="#titulo">​</a></h1><p>a</p>' +
      '<h2 id="_1-1-x">1.1 X</h2><p>b</p><h3 id="y">Y</h3><h4 id="z">Z</h4><p>c</p>';
    expect(pageSections("p/", html)).toEqual([
      { location: "p/", title: "", blocks: ["Antes."] },
      { location: "p/", title: "Título", blocks: ["a"] },
      { location: "p/#_1-1-x", title: "1.1 X", blocks: ["b"] },
      { location: "p/#y", title: "Y", blocks: ["Z", "c"] },
    ]);
  });

  it("gives nothing for what precedes the first heading when it is empty", () => {
    expect(pageSections("p.html", '<h2 id="a">A</h2>')).toEqual([{ location: "p.html#a", title: "A", blocks: [] }]);
  });
});

describe("isSolutionsPage", () => {
  it.each([
    ["parte-1/capitulo-01/soluciones.md", true],
    ["parte-1/capitulo-01/soluciones-1-1.md", true],
    ["soluciones.md", true],
    ["parte-1/capitulo-01/practica-1-1.md", false],
    ["parte-1/soluciones/index.md", false],
    ["parte-1/capitulo-01/index.md", false],
  ])("%s → %s", (path, expected) => {
    expect(isSolutionsPage(path)).toBe(expected);
  });
});

describe("chunks", () => {
  it("packs items in groups up to a size, a large item alone", () => {
    expect(pack([3, 3, 3, 10, 1], (n) => n, 6)).toEqual([[3, 3], [3], [10], [1]]);
    expect(pack([], (n: number) => n, 6)).toEqual([]);
  });

  it("cuts a section in chunks with its keywords", () => {
    const block = "x".repeat(MAX_CHUNK_CHARS / 2);
    const section = { location: "p/#a", title: "A", blocks: [block, block, "y"] };
    expect(sectionText(section)).toBe(`${block}\n\n${block}\n\ny`);
    expect(sectionChunks(section, "k")).toEqual([
      { location: "p/#a", title: "A", text: `${block}\n\n${block}`, keywords: "k" },
      { location: "p/#a", title: "A", text: "y", keywords: "k" },
    ]);
  });

  it("gives a section without text one empty chunk, for its title", () => {
    expect(sectionChunks({ location: "p/#a", title: "A", blocks: [] })).toEqual([
      { location: "p/#a", title: "A", text: "" },
    ]);
  });
});
