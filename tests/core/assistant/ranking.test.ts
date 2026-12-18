import { describe, expect, it } from "vitest";
import { spanish } from "../../../src/adapters/assistant/spanish.ts";
import { inCourseOrder } from "../../../src/core/assistant/course-order.ts";
import type { Answer, Chunk, FoundSection, Passage } from "../../../src/core/assistant/model.ts";
import { createPassageFinder, MAX_PASSAGES, units } from "../../../src/core/assistant/passages.ts";
import { createSearch, MAX_SECTIONS } from "../../../src/core/assistant/ranking.ts";
import { createTokenizer } from "../../../src/core/assistant/text.ts";

const tokenizer = createTokenizer(spanish);
const C1 = "parte-1/capitulo-01/";
const C2 = "parte-1/capitulo-02/";

const chunks: Chunk[] = [
  { location: "", title: "Curso de Scheme", text: "Un curso de programación funcional." },
  { location: C1, title: "Capítulo 1 — Listas y pares", text: "Este capítulo presenta los pares." },
  {
    location: `${C1}#_1-1-la-lista-vacia`,
    title: "1.1 La lista vacía",
    text: "La lista vacía se escribe '(). El predicado null? reconoce la lista vacía y nada más.",
  },
  {
    location: `${C1}#_1-2-pares`,
    title: "1.2 Pares",
    text: "Un par se construye con cons.\n\n```\n(cons 1 2)\n```\n\nEl car de un par es su primera mitad.",
  },
  { location: `${C1}practica-1-1.html#_1-1-la-lista-vacia`, title: "1.1 La lista vacía", text: "Probar null?." },
  { location: `${C1}#ejercicios`, title: "Ejercicios", text: "Ejercicios de pares, de cons y de la lista vacía." },
  {
    location: `${C2}#_2-1-recursion`,
    title: "2.1 Recursión",
    text: "Un procedimiento que se llama a sí mismo es recursivo. La recursión de cola no crece.",
    keywords: "autorreferencia · ¿qué es una función que se llama a sí misma?",
  },
];

const search = createSearch(chunks, tokenizer);

describe("createSearch", () => {
  it("finds the section a question is about, once, on the page with more of its text", () => {
    const answer = search.ask("¿Qué es la lista vacía?");
    expect(answer.covered).toBe(true);
    expect(answer.sections[0]).toMatchObject({
      location: `${C1}#_1-1-la-lista-vacia`,
      title: "1.1 La lista vacía",
      position: 2,
      members: [`${C1}#_1-1-la-lista-vacia`, `${C1}practica-1-1.html#_1-1-la-lista-vacia`],
    });
    expect(answer.sections.filter((s) => s.title === "1.1 La lista vacía")).toHaveLength(1);
    expect(answer.passages[0]?.location).toBe(`${C1}#_1-1-la-lista-vacia`);
    expect(answer.terms).toEqual(tokenizer.terms("lista vacía"));
  });

  it("drops the question mark of a question unless it ends a name the course has", () => {
    expect(search.ask("¿lista vacía?").terms).toEqual(tokenizer.terms("lista vacía"));
    expect(search.ask("¿null?").terms).toEqual(["null?", "null"]);
  });

  it("finds a Scheme identifier whole", () => {
    const answer = search.ask("null?");
    expect(answer.sections.map((s) => s.title)).toContain("1.1 La lista vacía");
    expect(answer.sections.map((s) => s.title)).not.toContain("1.2 Pares");
  });

  it("finds a section by its keywords, and not without them", () => {
    expect(search.ask("autorreferencia").sections.map((s) => s.title)).toEqual(["2.1 Recursión"]);
    const without = createSearch(chunks, tokenizer, { useKeywords: false }).ask("autorreferencia");
    expect(without).toEqual({ sections: [], passages: [], covered: false, terms: tokenizer.terms("autorreferencia") });
  });

  it("finds nothing in a question made of question words", () => {
    expect(search.ask("¿Qué hace Scheme?")).toEqual({ sections: [], passages: [], covered: false, terms: [] });
  });

  it("finds no passages when the course does not cover the question", () => {
    const answer = search.ask("cons tipos polimorfismo inferencia monadas");
    expect(answer.covered).toBe(false);
    expect(answer.passages).toEqual([]);
    expect(answer.sections.length).toBeGreaterThan(0);
  });

  it("prefers the section that explains over the list of exercises", () => {
    expect(search.ask("cons").sections[0]?.title).toBe("1.2 Pares");
  });

  it("counts double a section whose title has every word of the query", () => {
    const flat = createSearch(chunks, tokenizer, { titleMatch: 1, minShare: 0 });
    const boosted = createSearch(chunks, tokenizer, { minShare: 0 });
    const score = (s: typeof search): number =>
      s.ask("lista vacía").sections.find((x) => x.title === "1.1 La lista vacía")?.score ?? 0;
    expect(score(boosted)).toBeCloseTo(2 * score(flat));
  });

  it("leaves out incidental mentions and stops at the limit", () => {
    const all = createSearch(chunks, tokenizer, { minShare: 0 }).ask("pares lista");
    const some = search.ask("pares lista");
    expect(all.sections.length).toBeGreaterThan(some.sections.length);
    expect(search.ask("pares lista", { sections: 1 }).sections).toHaveLength(1);
    expect(MAX_SECTIONS).toBe(5);
  });

  it("stops at the limit even when more sections score well", () => {
    expect(createSearch(chunks, tokenizer, { minShare: 0 }).ask("pares lista", { sections: 1 }).sections).toHaveLength(
      1,
    );
  });

  it("drops the words of a question that carry no topic", () => {
    const question = "sirve sirven hace hacen hago hacer puedo puede pueden existe scheme pares";
    expect(search.ask(question).terms).toEqual(tokenizer.terms("pares"));
  });

  it("weighs less a section that lists or summarises, whatever its repeat suffix", () => {
    const at = (location: string): Chunk => ({ location, title: "Árboles", text: "Un árbol binario." });
    const locations = ["a/#_1-1-arboles", "b/#resumen", "c/#resumen-12", "d/#resumen-de-arboles"];
    const sections = createSearch(locations.map(at), tokenizer, { minShare: 0 }).ask("árbol binario").sections;
    const score = (location: string): number => sections.find((s) => s.location === location)?.score ?? 0;
    expect(score("a/#_1-1-arboles")).toBeGreaterThan(0);
    expect(score("b/#resumen")).toBeCloseTo(0.6 * score("a/#_1-1-arboles"));
    expect(score("c/#resumen-12")).toBeCloseTo(0.6 * score("a/#_1-1-arboles"));
    expect(score("d/#resumen-de-arboles")).toBeCloseTo(score("a/#_1-1-arboles"));
  });

  it("counts the chapter's title in each of its sections", () => {
    const leaves = (chapter: string): Chunk => ({
      location: `${chapter}#_1-1-hojas`,
      title: "Hojas",
      text: "Las hojas.",
    });
    const sections = createSearch(
      [leaves("b/"), { location: "a/", title: "Árboles", text: "Introducción." }, leaves("a/")],
      tokenizer,
      { minShare: 0 },
    ).ask("hojas de árboles").sections;
    const place = (location: string): number => sections.findIndex((s) => s.location === location);
    expect(place("a/#_1-1-hojas")).toBeGreaterThanOrEqual(0);
    expect(place("a/#_1-1-hojas")).toBeLessThan(place("b/#_1-1-hojas"));
  });

  it("places a section at its first chunk, lists each page once, and shows the page with more text", () => {
    const long = "Los pares se construyen con cons: un par tiene un car y un cdr, y nada más que eso.";
    const [found] = createSearch(
      [
        { location: "a/#_1-1-pares", title: "1.1 Pares", text: long },
        { location: "a/#_1-1-pares", title: "1.1 Pares", text: "Más sobre pares." },
        { location: "a/practica.html#_1-1-pares", title: "1.1 Pares", text: "Pares, pares." },
      ],
      tokenizer,
    ).ask("pares").sections;
    expect(found?.location).toBe("a/#_1-1-pares");
    expect(found?.position).toBe(0);
    expect(found?.members).toEqual(["a/practica.html#_1-1-pares", "a/#_1-1-pares"]);
  });

  it("does not count double a one-word query in a title, nor a title with only some of the words", () => {
    const flat = createSearch(chunks, tokenizer, { titleMatch: 1, minShare: 0 });
    const boosted = createSearch(chunks, tokenizer, { titleMatch: 10, minShare: 0 });
    for (const question of ["pares", "pares cons"]) {
      expect(boosted.ask(question).sections).toEqual(flat.ask(question).sections);
    }
  });

  it("keeps the sections that score exactly the share of the best", () => {
    const at = (location: string, title: string): Chunk => ({ location, title, text: "Se usa cons." });
    const answer = createSearch([at("a/#_1-1-x", "Equis"), at("b/#_1-1-y", "Ye")], tokenizer, { minShare: 1 }).ask(
      "cons",
    );
    expect(answer.sections).toHaveLength(2);
  });

  it("covers a question whose best section holds exactly half of its terms", () => {
    const at = (location: string, text: string): Chunk => ({ location, title: "", text });
    const course = [at("a/#_1-1-a", "Alfa."), at("b/#_1-1-b", "Beta."), at("c/#_1-1-c", "Gamma.")];
    expect(createSearch(course, tokenizer).ask("alfa beta").covered).toBe(true);
  });

  it("weighs a keyword by the keyword boost", () => {
    const strong = createSearch(chunks, tokenizer, { keywordBoost: 10 }).ask("autorreferencia").sections[0]?.score;
    const weak = createSearch(chunks, tokenizer, { keywordBoost: 1 }).ask("autorreferencia").sections[0]?.score;
    expect(strong).toBeGreaterThan(weak ?? Infinity);
  });
});

describe("units", () => {
  it("splits sentences and code blocks", () => {
    expect(units("Uno. Dos: tres.\n\n```\n(car x)\n```\n\n¿Cuatro? Sí.")).toEqual([
      { text: "Uno.", code: false },
      { text: "Dos: tres.", code: false },
      { text: "(car x)", code: true },
      { text: "¿Cuatro?", code: false },
      { text: "Sí.", code: false },
    ]);
  });

  it("splits sentences on any run of white space", () => {
    expect(units("Uno.  Dos.\n Tres.")).toEqual([
      { text: "Uno.", code: false },
      { text: "Dos.", code: false },
      { text: "Tres.", code: false },
    ]);
  });
});

describe("createPassageFinder", () => {
  const idf = (): number => 1;
  const find = createPassageFinder(tokenizer.terms, idf);
  const section = (location: string, position: number): FoundSection => ({
    location,
    title: location.toUpperCase(),
    score: 1,
    position,
    members: [location, `${location}-2`],
  });
  const wanted = new Set(tokenizer.terms("cons"));

  it("joins a short sentence with the next one, and takes the best unit of every member", () => {
    const passages = find(
      [section("a", 0)],
      [
        { location: "a", title: "A", text: "Nada aquí." },
        { location: "a-2", title: "A2", text: "Se usa cons. Y sigue." },
      ],
      wanted,
    );
    expect(passages).toEqual([
      { location: "a", title: "A", text: "Se usa cons. Y sigue.", code: false, score: 1.15 / (1 + 12 / 600) },
    ]);
  });

  it("prefers the earlier and the shorter unit", () => {
    const [passage] = find(
      [section("a", 0)],
      [{ location: "a", title: "A", text: `Algo. ${"cons ".repeat(100)}. Con cons.` }],
      wanted,
    );
    expect(passage?.text).toBe("Con cons.");
  });

  it("keeps a code block whole", () => {
    const [passage] = find(
      [section("a", 0)],
      [{ location: "a", title: "A", text: "Antes.\n\n```\n(cons 1 2)\n```\n\nDespués." }],
      wanted,
    );
    expect(passage).toMatchObject({ text: "(cons 1 2)", code: true });
  });

  it("gives at most three passages, none much weaker than the first", () => {
    const strong = "cons cons cons";
    const sources = ["a", "b", "c", "d"].map((location) => ({ location, title: "", text: `${strong}.` }));
    const four = ["a", "b", "c", "d"].map((l, i) => section(l, i));
    expect(find(four, sources, wanted)).toHaveLength(MAX_PASSAGES);
    const weak = { location: "w", title: "", text: `Por cons. ${"x ".repeat(3000)}` };
    const strongOne = { location: "s", title: "", text: "cons." };
    expect(find([section("s", 0), section("w", 1)], [strongOne, weak], wanted).map((p) => p.location)).toEqual(["s"]);
    expect(find([section("z", 0)], [strongOne], wanted)).toEqual([]);
  });

  it("gives no passage from a section whose text lacks every term", () => {
    expect(find([section("a", 0)], [{ location: "a", title: "A", text: "Nada aquí. Ni aquí." }], wanted)).toEqual([]);
  });

  it("prefers the first sentence, which states the subject, over a slightly shorter later one", () => {
    const text = "Primero cons con relleno de texto. Luego cons.";
    const [passage] = find([section("a", 0)], [{ location: "a", title: "A", text }], wanted);
    expect(passage?.text).toBe(text);
  });

  it("keeps the earlier of two equal sentences", () => {
    const [passage] = find(
      [section("a", 0)],
      [{ location: "a", title: "A", text: "Nada. Uno cons. Dos cons." }],
      wanted,
    );
    expect(passage?.text).toBe("Uno cons. Dos cons.");
  });

  it("does not join a sentence of 140 characters or more", () => {
    const long = `cons ${"x".repeat(134)}.`;
    expect(long).toHaveLength(140);
    const [passage] = find([section("a", 0)], [{ location: "a", title: "A", text: `${long} Otra.` }], wanted);
    expect(passage?.text).toBe(long);
  });

  it("takes a section's passage from its own pages only, the best of them", () => {
    const passages = find(
      [section("a", 0)],
      [
        { location: "b", title: "B", text: "cons." },
        { location: "a", title: "A", text: `Algo con cons ${"x".repeat(600)}.` },
        { location: "a-2", title: "A2", text: "Con cons." },
      ],
      wanted,
    );
    expect(passages.map((p) => p.text)).toEqual(["Con cons."]);
  });

  it("keeps a weaker passage while it scores 0.3 of the first, however weak the first", () => {
    const first = { location: "a", title: "", text: `cons ${"x".repeat(775)}` };
    const second = { location: "b", title: "", text: `cons ${"x".repeat(1695)}` };
    expect(find([section("a", 0), section("b", 1)], [first, second], wanted).map((p) => p.location)).toEqual([
      "a",
      "b",
    ]);
  });
});

describe("inCourseOrder", () => {
  const found = (location: string, position: number): FoundSection => ({
    location,
    title: location,
    score: 1,
    position,
    members: [location],
  });
  const passage = (location: string): Passage => ({ location, title: location, text: "", code: false, score: 1 });

  it("orders the sections and their passages as the course does", () => {
    const answer: Answer = {
      sections: [found("c", 3), found("a", 1), found("b", 2)],
      passages: [passage("c"), passage("a")],
      covered: true,
      terms: ["x"],
    };
    expect(inCourseOrder(answer)).toEqual({
      sections: [found("a", 1), found("b", 2), found("c", 3)],
      passages: [passage("a"), passage("c")],
      covered: true,
      terms: ["x"],
    });
  });
});
