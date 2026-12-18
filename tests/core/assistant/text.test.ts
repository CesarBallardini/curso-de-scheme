import { describe, expect, it, vi } from "vitest";
import { spanish } from "../../../src/adapters/assistant/spanish.ts";
import { Bm25Document, createBm25 } from "../../../src/core/assistant/bm25.ts";
import { highlight } from "../../../src/core/assistant/highlight.ts";
import { directoryOf, sameSection, sectionKey } from "../../../src/core/assistant/section-key.ts";
import { createTokenizer, fold, type Language } from "../../../src/core/assistant/text.ts";

// A language whose stemmer only drops a final s, so expectations stay readable.
const plain: Language = { stem: (word) => word.replace(/s$/, ""), stopWords: ["la", "él"] };

describe("fold", () => {
  it("lowers the case and drops the accents", () => {
    expect(fold("Función ÁRBOL ñandú")).toBe("funcion arbol nandu");
  });
});

describe("createTokenizer", () => {
  const { terms, positions } = createTokenizer(plain);

  it("folds, stems and drops stop words, folded too", () => {
    expect(terms("La Función de listas; él")).toEqual(["funcion", "de", "lista"]);
  });

  it("keeps a Scheme identifier whole and adds each of its words", () => {
    expect(terms("string->symbol null? call/cc set-car! let*")).toEqual([
      "string->symbol",
      "string",
      "symbol",
      "null?",
      "null",
      "call/cc",
      "call",
      "cc",
      "set-car!",
      "set",
      "car",
      "let*",
      "let",
    ]);
  });

  it("drops one-letter words and does not stem words with digits or underscores", () => {
    expect(terms("x y2s mi_listas 1s")).toEqual(["y2s", "mi_listas", "1s"]);
  });

  it("gives every term the place of its token", () => {
    expect(positions("car de null?")).toEqual([
      { term: "car", start: 0, end: 3 },
      { term: "de", start: 4, end: 6 },
      { term: "null?", start: 7, end: 12 },
      { term: "null", start: 7, end: 12 },
    ]);
  });

  it("stems each word once", () => {
    const stem = vi.fn((word: string) => word);
    const tokenizer = createTokenizer({ stem, stopWords: [] });
    tokenizer.terms("lista lista lista");
    tokenizer.terms("lista");
    expect(stem).toHaveBeenCalledTimes(1);
  });

  it("stems Spanish with Snowball", () => {
    const { terms: spanishTerms } = createTokenizer(spanish);
    expect(spanishTerms("las listas vacías")).toEqual(spanishTerms("lista vacía"));
    expect(spanishTerms("que de la")).toEqual([]);
  });
});

describe("BM25", () => {
  const a = new Bm25Document();
  a.add(["car", "cdr"], 1);
  const b = new Bm25Document();
  b.add(["car"], 1);
  const c = new Bm25Document();
  c.add(["cons"], 3);
  const bm25 = createBm25([a, b, c]);

  it("weighs the terms a document counts", () => {
    expect([...c.frequencies]).toEqual([["cons", 3]]);
    expect(c.length).toBe(3);
  });

  it("finds a rare term more telling than a common one", () => {
    expect(bm25.idf("car")).toBeCloseTo(Math.log(1 + 1.5 / 2.5));
    expect(bm25.idf("cdr")).toBeCloseTo(Math.log(1 + 2.5 / 1.5));
    expect(bm25.idf("lambda")).toBeCloseTo(Math.log(1 + 3.5 / 0.5));
  });

  it("scores a document by the wanted terms it has", () => {
    // Average length 2; the second document has length 1.
    expect(bm25.score(1, ["car"])).toBeCloseTo((bm25.idf("car") * 2.2) / (1 + 1.2 * (0.25 + 0.75 / 2)));
    expect(bm25.score(0, ["car", "cdr"])).toBeGreaterThan(bm25.score(0, ["car"]));
    expect(bm25.score(1, ["cdr"])).toBe(0);
    expect(bm25.score(7, ["car"])).toBe(0);
  });

  it("scores nothing in an empty collection", () => {
    expect(createBm25([]).score(0, ["car"])).toBe(0);
  });
});

describe("highlight", () => {
  const tokenizer = createTokenizer(spanish);
  const wanted = new Set(tokenizer.terms("lista null?"));

  it("marks the pieces that hold a wanted term, once each", () => {
    expect(highlight("La lista vacía y null? sin más", wanted, tokenizer)).toEqual([
      ["La ", false],
      ["lista", true],
      [" vacía y ", false],
      ["null?", true],
      [" sin más", false],
    ]);
  });

  it("gives the whole text when nothing matches, and nothing for no text", () => {
    expect(highlight("cons y car", wanted, tokenizer)).toEqual([["cons y car", false]]);
    expect(highlight("listas", wanted, tokenizer)).toEqual([["listas", true]]);
    expect(highlight("", wanted, tokenizer)).toEqual([]);
  });
});

describe("section keys", () => {
  it("finds the directory of a location's page", () => {
    expect(directoryOf("parte-1/capitulo-01/#_1-1-x")).toBe("parte-1/capitulo-01/");
    expect(directoryOf("parte-1/capitulo-01/practica-1-1.html#x")).toBe("parte-1/capitulo-01/");
    expect(directoryOf("notacion.html#valores")).toBe("");
    expect(directoryOf("")).toBe("");
  });

  it("drops the section number and the repeat suffix of the heading", () => {
    expect(sectionKey("parte-1/c/#_1-2-la-lista-vacia")).toBe("parte-1/c/#la-lista-vacia");
    expect(sectionKey("parte-1/c/practica-1-1.html#_1-2-la-lista-vacia-2")).toBe("parte-1/c/#la-lista-vacia");
    expect(sectionKey("parte-1/c/#ejercicios")).toBe("parte-1/c/#ejercicios");
    expect(sectionKey("parte-1/c/")).toBe("parte-1/c/");
  });

  it("drops a section number of any depth and width, only in front, and only a final repeat suffix", () => {
    expect(sectionKey("c/#_10-12-3-arboles")).toBe("c/#arboles");
    expect(sectionKey("c/#_7-arboles")).toBe("c/#arboles");
    expect(sectionKey("c/#1-2-arboles")).toBe("c/#arboles");
    expect(sectionKey("c/#listas-de-1-2-elementos")).toBe("c/#listas-de-1-2-elementos");
    expect(sectionKey("c/#_1-1-arbol-2-3-de-busqueda")).toBe("c/#arbol-2-3-de-busqueda");
    expect(sectionKey("c/#_1-1-pares-12")).toBe("c/#pares");
  });

  it("treats the same heading in two pages of a chapter as one section", () => {
    expect(sameSection("parte-1/c/#_1-2-pares", "parte-1/c/practica-1-1.html#_1-2-pares")).toBe(true);
    expect(sameSection("parte-1/c/#_1-2-pares", "parte-1/d/#_1-2-pares")).toBe(false);
    expect(sameSection("parte-1/c/", "parte-1/c/")).toBe(true);
    expect(sameSection("parte-1/c/", "parte-1/c/practica-1-1.html")).toBe(false);
  });
});
