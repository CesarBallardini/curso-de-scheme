import { runInNewContext } from "node:vm";
import { describe, expect, it } from "vitest";
import {
  BOX_AND_POINTER_STYLE,
  boxAndPointerSource,
  dotStyle,
  fatalMessages,
  LAYOUT_FONT,
  PLAIN_STYLE,
} from "../../src/core/diagrams/dot-style.ts";
import { DIAGRAM_FONT_FAMILY, pageSvg } from "../../src/core/diagrams/svg.ts";
import { inCourseOrder } from "../../src/core/search/course-order.ts";
import { isSearchable } from "../../src/core/search/searchable.ts";
import { indexTerm, queryTerm } from "../../src/core/search/terms.ts";
import {
  buttonLabel,
  columnOn,
  COLUMNS,
  earlyColumnsScript,
  isHidden,
  stored,
  type Column,
  type ColumnSide,
} from "../../src/core/site/columns.ts";
import { pageKey, placeOf, servedPage, sidebarOrder, type SidebarConfig } from "../../src/core/site/pages.ts";

const sidebar: SidebarConfig = [
  { link: "/" },
  {
    link: "/parte-1/",
    items: [
      {
        link: "/parte-1/capitulo-01/",
        items: [{ link: "/parte-1/capitulo-01/practica-1-1" }, { link: "/parte-1/capitulo-01/soluciones" }],
      },
      { base: "/parte-1/capitulo-02/", items: [{ link: "index" }, { link: "practica-2-1.md" }] },
    ],
  },
  { link: "/notacion" },
  { link: "/" },
];

describe("pages", () => {
  it.each([
    ["/", "/", ""],
    ["/index.html", "/", ""],
    ["/curso-de-scheme/parte-1/index.html#x", "/curso-de-scheme/", "parte-1/"],
    [
      "/curso-de-scheme/parte-1/capitulo-01/practica-1-1.html#_1-1-a",
      "/curso-de-scheme/",
      "parte-1/capitulo-01/practica-1-1",
    ],
    ["/parte-1/capitulo-01/practica-1-1", "/", "parte-1/capitulo-01/practica-1-1"],
    ["parte-1/capitulo-01/practica-1-1.md", "/", "parte-1/capitulo-01/practica-1-1"],
    ["/otro/notacion.html", "/curso-de-scheme/", "otro/notacion"],
    ["notacion.html#valores", "/", "notacion"],
    ["/parte-1/indexacion.html", "/", "parte-1/indexacion"],
    ["/notas.mdx", "/", "notas.mdx"],
  ])("pageKey(%s, %s) is %s", (link, base, key) => {
    expect(pageKey(link, base)).toBe(key);
  });

  it("serves a Markdown file as its page", () => {
    expect(servedPage("index.md")).toBe("");
    expect(servedPage("parte-1/index.md")).toBe("parte-1/");
    expect(servedPage("parte-1/capitulo-01/practica-1-1.md")).toBe("parte-1/capitulo-01/practica-1-1.html");
    expect(servedPage("parte-1/reindex.md")).toBe("parte-1/reindex.html");
  });

  it("lists the pages of the sidebar in its order, each once", () => {
    expect(sidebarOrder(sidebar)).toEqual([
      "",
      "parte-1/",
      "parte-1/capitulo-01/",
      "parte-1/capitulo-01/practica-1-1",
      "parte-1/capitulo-01/soluciones",
      "parte-1/capitulo-02/",
      "parte-1/capitulo-02/practica-2-1",
      "notacion",
    ]);
  });

  it("lists the pages of a sidebar per path prefix", () => {
    expect(
      sidebarOrder({
        "/parte-1/": [{ link: "/parte-1/" }],
        "/parte-2/": { base: "/parte-2/", items: [{ link: "index" }, { link: "a" }] },
      }),
    ).toEqual(["parte-1/", "parte-2/", "parte-2/a"]);
  });

  it("places a page by the sidebar, and a page it lacks after every other", () => {
    const place = placeOf(sidebarOrder(sidebar));
    expect(place("parte-1/capitulo-01/practica-1-1.html")).toBe(3);
    expect(place("")).toBe(0);
    expect(place("perdida.html")).toBe(8);
  });
});

describe("the search box", () => {
  it("puts results in the order of the course, results of a page in their order", () => {
    const base = "/curso-de-scheme/";
    const hit = (id: string): { id: string; score: number } => ({ id: `${base}${id}`, score: 1 });
    const results = [
      hit("notacion.html#a"),
      hit("parte-1/capitulo-02/practica-2-1.html#b"),
      hit("perdida.html#c"),
      hit("parte-1/capitulo-01/#d"),
      hit("notacion.html#e"),
      hit("parte-1/capitulo-01/#f"),
    ];
    expect(inCourseOrder(results, sidebar, base).map((r) => r.id.slice(base.length))).toEqual([
      "parte-1/capitulo-01/#d",
      "parte-1/capitulo-01/#f",
      "parte-1/capitulo-02/practica-2-1.html#b",
      "notacion.html#a",
      "notacion.html#e",
      "perdida.html#c",
    ]);
  });

  it("searches every page but the solutions and those that opt out", () => {
    expect(isSearchable("parte-1/capitulo-01/index.md")).toBe(true);
    expect(isSearchable("parte-1/capitulo-01/soluciones-1-1.md")).toBe(false);
    expect(isSearchable("notacion.md", { search: false })).toBe(false);
    expect(isSearchable("notacion.md", { search: true })).toBe(true);
  });

  it("reads words without case or accents, and does not index stop words", () => {
    expect(queryTerm("Función")).toBe("funcion");
    expect(queryTerm("la")).toBe("la");
    expect(indexTerm("ÁRBOL")).toBe("arbol");
    expect(indexTerm("La")).toBeNull();
    expect(indexTerm("también")).toBeNull();
    expect(indexTerm("lambda")).toBe("lambda");
    expect(indexTerm("y")).toBeNull();
    expect(indexTerm("ya")).toBeNull();
    expect(indexTerm("yo")).toBe("yo");
  });

  it("has functions that work from their source text alone, as the browser gets them", () => {
    const revive = <T>(f: T): T => runInNewContext(`(${String(f)})`) as T;
    expect(revive(queryTerm)("Árbol")).toBe("arbol");
    expect(revive(indexTerm)("Árbol")).toBe("arbol");
    expect(revive(indexTerm)("de")).toBeNull();
  });
});

describe("the column buttons", () => {
  const [left, right] = COLUMNS as [Column, Column];

  it("store a choice and read only «oculta» as hidden", () => {
    expect(stored(true)).toBe("oculta");
    expect(stored(false)).toBe("visible");
    expect(isHidden("oculta")).toBe(true);
    expect(isHidden("visible")).toBe(false);
    expect(isHidden(null)).toBe(false);
  });

  it("say what they do", () => {
    expect(buttonLabel(left, false)).toBe("Ocultar el índice del curso");
    expect(buttonLabel(left, true)).toBe("Mostrar el índice del curso");
    expect(buttonLabel(right, false)).toBe("Ocultar el índice de la página");
    expect(buttonLabel(right, true)).toBe("Mostrar el índice de la página");
  });

  it("find the column on each side", () => {
    expect(columnOn("izquierda")).toBe(left);
    expect(columnOn("derecha")).toBe(right);
    expect(() => columnOn("arriba" as ColumnSide)).toThrow("No column on the side arriba");
  });

  it("set the classes before the first paint, and survive a storage that throws", () => {
    const run = (getItem: (key: string) => string | null): string[] => {
      const classes: string[] = [];
      const document = { documentElement: { classList: { add: (c: string) => classes.push(c) } } };
      runInNewContext(earlyColumnsScript(), { localStorage: { getItem }, document });
      return classes;
    };
    expect(run((key) => (key === "curso-columna-derecha" ? "oculta" : null))).toEqual(["columna-derecha-oculta"]);
    expect(run((key) => (key === "curso-columna-izquierda" ? "oculta" : null))).toEqual(["columna-izquierda-oculta"]);
    expect(run(() => "oculta")).toEqual(["columna-izquierda-oculta", "columna-derecha-oculta"]);
    expect(run(() => "visible")).toEqual([]);
    expect(
      run(() => {
        throw new Error("blocked");
      }),
    ).toEqual([]);
  });
});

describe("diagrams", () => {
  it("draw plain or box-and-pointer, in Courier metrics", () => {
    expect(dotStyle([])).toBe(PLAIN_STYLE);
    expect(dotStyle(["cajas"])).toBe(BOX_AND_POINTER_STYLE);
    expect(PLAIN_STYLE.nodeAttributes.fontname).toBe(LAYOUT_FONT);
    expect(BOX_AND_POINTER_STYLE.nodeAttributes).toMatchObject({ shape: "plain", fontname: "Courier" });
    expect(BOX_AND_POINTER_STYLE.edgeAttributes).toMatchObject({ tailclip: false, arrowtail: "dot", dir: "both" });
    expect(() => dotStyle(["cajas", "otra", "mas"])).toThrow(
      "```dot cajas otra mas: unknown flag otra, mas (only cajas)",
    );
  });

  const table = (car: string, cdr: string): string =>
    'label=<<table border="0" cellborder="1" cellspacing="0" cellpadding="0"><tr>' +
    `<td port="car" width="28" height="28" fixedsize="true">${car}</td>` +
    `<td port="cdr" width="28" height="28" fixedsize="true">${cdr}</td></tr></table>>`;
  const ground = (n: number, tail: string): string =>
    `  __tierra${String(n)} [shape=plaintext, width=0, height=0, margin=0, label="⏚"]\n` +
    `  ${tail} -> __tierra${String(n)} [arrowhead=none, weight=10]\n`;

  it("turn a pair's short label into a table of two half-boxes, its text escaped", () => {
    expect(boxAndPointerSource('digraph {\n  p [shape=plain, label = "<car> 1|<cdr> 2", color=red]\n}')).toBe(
      `digraph {\n  p [shape=plain, ${table("1", "2")}, color=red]\n}`,
    );
    expect(boxAndPointerSource('digraph { p [label="<car> \\"a<b\\" & c|<cdr> d>"] }')).toBe(
      `digraph { p [${table('"a&lt;b" &amp; c', "d&gt;")}] }`,
    );
    const others = 'digraph { p [label="uno"]; q [label="<a> 1|<b> 2"]; p -> q [label="<car> 1|<cdr> 2"] }';
    expect(boxAndPointerSource(others)).toBe(others);
  });

  it("draw the empty list as a pointer from an empty half-box to a ground symbol", () => {
    expect(
      boxAndPointerSource(
        'digraph {\n  { rank=same; p "q 2" }\n  p [label="<car>|<cdr> "]\n  "q 2" [label="<car> ⏚|<cdr> ⏚"]\n}',
      ),
    ).toBe(
      `digraph {\n  { rank=same; p "q 2" }\n  p [${table("", "")}]\n  "q 2" [${table("", "")}]\n` +
        `${ground(0, '"q 2":car:c')}${ground(1, '"q 2":cdr:c')}}`,
    );
    expect(boxAndPointerSource('p [label="<car> 1|<cdr> ⏚"]')).toBe(`p [${table("1", "")}]`);
  });

  it("fail on Graphviz's errors and on its warnings, but the harmless one", () => {
    expect(
      fatalMessages([
        { level: "warning", message: "Warning: no value for width of non-ASCII character 226. Falling back" },
        { level: "warning", message: "flat edge between adjacent nodes one of which has a record shape\n" },
        { level: "error", message: "lost p1 p2 edge" },
        { message: "  Edge p1 -> p2" },
        { level: "error", message: "no value for width of non-ASCII character, as an error" },
      ]),
    ).toEqual([
      "flat edge between adjacent nodes one of which has a record shape",
      "lost p1 p2 edge",
      "Edge p1 -> p2",
      "no value for width of non-ASCII character, as an error",
    ]);
    expect(fatalMessages([])).toEqual([]);
  });

  it("fit Graphviz's SVG for the page", () => {
    const svg =
      '<?xml version="1.0"?>\n<!DOCTYPE svg>\n<!-- Generated -->\n<svg width="8pt">\n<!-- p -->\n' +
      '<g><text font-family="Courier,monospace" fill="black">⏚</text><path stroke="black" fill="none"/></g>\n</svg>\n';
    expect(pageSvg(svg)).toBe(
      `<svg width="8pt">\n<g><text font-family="${DIAGRAM_FONT_FAMILY}" fill="currentColor">⏚</text>` +
        '<path stroke="currentColor" fill="none"/></g>\n</svg>',
    );
    expect(() => pageSvg("nada")).toThrow("Graphviz wrote no <svg> element");
  });
});
