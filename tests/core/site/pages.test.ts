import { describe, expect, it } from "vitest";
import { pageKey, placeOf, servedPage, sidebarOrder, type SidebarConfig } from "../../../src/core/site/pages.ts";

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
