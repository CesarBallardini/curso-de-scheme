import { runInNewContext } from "node:vm";
import { describe, expect, it } from "vitest";
import { inCourseOrder } from "../../../src/core/search/course-order.ts";
import { isSearchable } from "../../../src/core/search/searchable.ts";
import { indexTerm, queryTerm } from "../../../src/core/search/terms.ts";
import { type SidebarConfig } from "../../../src/core/site/pages.ts";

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
