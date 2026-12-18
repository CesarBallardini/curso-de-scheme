import { describe, expect, it } from "vitest";
import {
  asAnswer,
  asKeywordsFile,
  assistantIndex,
  blindSet,
  HOME_LABEL,
  INDEX_VERSION,
  inputFiles,
  keywordState,
  keywordsText,
  label,
  listedLocations,
  locationOf,
  MAX_QUESTIONS,
  MAX_SECTION_CHARS,
  MAX_WORDS,
  mergeAnswers,
  normalizeEntries,
  PART_CHARS,
  QUESTION_STYLES,
  scoreBlindSet,
  sectionBlock,
  sectionHash,
  seededRandom,
  type KeywordEntry,
} from "../../../src/core/assistant/keywords.ts";
import type { Section } from "../../../src/core/assistant/sections.ts";

const long = "Una explicación larga de la sección. ".repeat(20);
const home: Section = { location: "", title: "Curso", blocks: ["Presentación."] };
const pairs: Section = { location: "c/#_1-1-pares", title: "1.1 Pares", blocks: [long] };
const lists: Section = { location: "c/#_1-2-listas", title: "1.2 Listas", blocks: [long, "Más."] };
const empty: Section = { location: "c/#ejercicios", title: "Ejercicios", blocks: [] };
const sections = [home, pairs, lists, empty];

const entry = (section: Section, words: string[] = ["par"], questions: string[] = []): KeywordEntry => ({
  hash: sectionHash(section),
  words,
  questions,
});

describe("sectionHash", () => {
  it("is 14 hexadecimal digits that change with the title or the text", () => {
    expect(sectionHash(pairs)).toMatch(/^[0-9a-f]{14}$/);
    expect(sectionHash(pairs)).toBe(sectionHash({ ...pairs, location: "otra" }));
    expect(sectionHash({ ...pairs, title: "1.1 Pare" })).not.toBe(sectionHash(pairs));
    expect(sectionHash({ ...pairs, blocks: [`${long}.`] })).not.toBe(sectionHash(pairs));
  });

  it("stays the same from one version of the code to the next", () => {
    // A change would mark every stored entry outdated.
    expect(sectionHash({ location: "", title: "", blocks: [] })).toBe("142bd75fc0d80b");
  });
});

describe("the index", () => {
  it("joins the words and the questions of an entry", () => {
    expect(keywordsText({ hash: "", words: ["a", "b"], questions: ["¿c?"] })).toBe("a · b · ¿c?");
    expect(keywordsText({ hash: "", words: [], questions: [] })).toBeUndefined();
    expect(keywordsText(undefined)).toBeUndefined();
  });

  it("gives every section its chunks and counts the outdated keywords", () => {
    const { index, outdated } = assistantIndex(sections, {
      [pairs.location]: entry(pairs, ["par", "cons"]),
      [lists.location]: { hash: "viejo", words: ["lista"], questions: [] },
    });
    expect(outdated).toBe(1);
    expect(index.version).toBe(INDEX_VERSION);
    expect(index.chunks.map((c) => [c.location, c.keywords])).toEqual([
      ["", undefined],
      [pairs.location, "par · cons"],
      [lists.location, "lista"],
      [empty.location, undefined],
    ]);
  });
});

describe("keywordState", () => {
  it("finds the sections to describe again and the entries of sections that are gone", () => {
    const state = keywordState(sections, {
      [pairs.location]: entry(pairs),
      [lists.location]: { hash: "viejo", words: [], questions: [] },
      "c/#ido": { hash: "x", words: [], questions: [] },
      [empty.location]: { hash: "x", words: [], questions: [] },
    });
    expect([...state.sections.keys()]).toEqual(["", pairs.location, lists.location]);
    expect(state.outdated).toEqual(["", lists.location]);
    expect(state.orphans).toEqual(["c/#ido", empty.location]);
  });
});

describe("the agents' input", () => {
  it("labels the home page", () => {
    expect(label("")).toBe(HOME_LABEL);
    expect(label("c/#a")).toBe("c/#a");
    expect(locationOf(HOME_LABEL)).toBe("");
    expect(locationOf("c/#a")).toBe("c/#a");
  });

  it("writes a section as a marker, its title and its text, cut", () => {
    expect(sectionBlock(home)).toBe("@@@ <home>\nCurso\nPresentación.\n");
    expect(sectionBlock(lists, 5)).toBe("@@@ c/#_1-2-listas\n1.2 Listas\nUna e\n");
    expect(sectionBlock({ ...pairs, blocks: ["x".repeat(MAX_SECTION_CHARS + 10)] })).toHaveLength(
      "@@@ c/#_1-1-pares\n1.1 Pares\n".length + MAX_SECTION_CHARS + 1,
    );
  });

  it("splits the sections into numbered files and lists them back", () => {
    const many = Array.from({ length: 30 }, (_, i) => ({
      location: `c/#s${String(i)}`,
      title: "S",
      blocks: ["y".repeat(2000)],
    }));
    const files = inputFiles(many);
    expect(files.map((f) => f.name)).toEqual(["part-000.txt", "part-001.txt"]);
    expect(files.map((f) => f.sections)).toEqual([19, 11]);
    expect(files[0]?.text.length).toBeLessThanOrEqual(PART_CHARS);
    expect([...listedLocations(files[1]?.text ?? "")]).toEqual(many.slice(19).map((s) => s.location));
    expect([...listedLocations(sectionBlock(home))]).toEqual([""]);
  });
});

describe("the agents' answers", () => {
  it("normalizes entries: lower case, single spaces, no repeats, no overlong entries, at most the limit", () => {
    expect(normalizeEntries(["  Lista   Vacía ", "lista vacía", "", "x".repeat(81), "y".repeat(80), "b"], 2)).toEqual([
      "lista vacía",
      "y".repeat(80),
    ]);
  });

  it("accepts only lists of text under words and questions", () => {
    expect(asAnswer({ words: ["a"], questions: [] })).toEqual({ words: ["a"], questions: [] });
    expect(asAnswer({ words: ["a"] })).toBeNull();
    expect(asAnswer({ words: [1], questions: [] })).toBeNull();
    expect(asAnswer({ words: "a", questions: [] })).toBeNull();
    expect(asAnswer([])).toBeNull();
    expect(asAnswer(null)).toBeNull();
    expect(asAnswer("a")).toBeNull();
  });
  it("reads a keywords file only when every entry has its hash, words and questions", () => {
    const entry = { hash: "00ff", words: ["lista"], questions: ["¿qué es?"] };
    expect(asKeywordsFile({ sections: { "a/#b": entry } })).toEqual({ sections: { "a/#b": entry } });
    expect(asKeywordsFile({ sections: {} })).toEqual({ sections: {} });
    expect(asKeywordsFile({ sections: { "a/#b": { ...entry, hash: 1 } } })).toBeNull();
    expect(asKeywordsFile({ sections: { "a/#b": { ...entry, words: "lista" } } })).toBeNull();
    expect(asKeywordsFile({ sections: [] })).toBeNull();
    expect(asKeywordsFile({})).toBeNull();
    expect(asKeywordsFile(null)).toBeNull();
  });

  it("merges the answers for the sections each file lists, and reports the rest", () => {
    const stored = {
      "c/#ido": { hash: "x", words: ["viejo"], questions: [] },
      [lists.location]: entry(lists, ["previa"]),
    };
    const state = keywordState(sections, stored);
    const input = sectionBlock(home) + sectionBlock(pairs) + sectionBlock(lists) + "@@@ c/#ido\nIdo\n";
    const words = Array.from({ length: MAX_WORDS + 5 }, (_, i) => `w${String(i)}`);
    const result = mergeAnswers(state, stored, [
      {
        name: "part-000.json",
        input,
        json: JSON.stringify({
          [HOME_LABEL]: { words: ["Curso"], questions: ["¿qué?", "¿qué?", "a", "b", "c"] },
          [pairs.location]: { words, questions: [] },
          "c/#otra": { words: [], questions: [] },
          "c/#ido": { words: [], questions: [] },
          [lists.location]: { words: "mal" },
        }),
      },
      { name: "part-001.json", input: null, json: "{}" },
      { name: "part-002.json", input, json: "{" },
      { name: "part-003.json", input, json: "[]" },
    ]);
    expect(result.added).toBe(2);
    expect(Object.keys(result.sections)).toEqual(["", pairs.location, lists.location]);
    expect(result.sections[""]).toEqual({
      hash: sectionHash(home),
      words: ["curso"],
      questions: ["¿qué?", "a", "b"].slice(0, MAX_QUESTIONS),
    });
    expect(result.sections[pairs.location]?.words).toHaveLength(MAX_WORDS);
    expect(result.sections[lists.location]?.words).toEqual(["previa"]);
    expect(result.problems).toEqual([
      'part-000.json: "c/#otra" is not a section of its input file',
      'part-000.json: "c/#ido" is no longer a section',
      `part-000.json: "${lists.location}" needs lists of text "words" and "questions"`,
      "part-001.json: no input file for it in the work directory",
      expect.stringMatching(/^part-002\.json: not valid JSON \(SyntaxError/),
      "part-003.json: not a JSON object",
    ]);
  });
});

describe("blind sets", () => {
  it("draws the same numbers in [0, 1) from the same seed", () => {
    const a = seededRandom(7);
    const b = seededRandom(7);
    const drawn = Array.from({ length: 50 }, () => a());
    expect(drawn).toEqual(Array.from({ length: 50 }, () => b()));
    expect(drawn.every((x) => x >= 0 && x < 1)).toBe(true);
    expect(seededRandom(8)()).not.toBe(seededRandom(7)());
    expect(seededRandom(1)()).toBeCloseTo(0.6270739405881613);
  });

  const many: Section[] = Array.from({ length: 6 }, (_, i) => ({
    location: `c/#s${String(i)}`,
    title: `S${String(i)}`,
    blocks: [long],
  }));
  const stored = Object.fromEntries(many.map((s) => [s.location, entry(s)]));
  const state = keywordState([home, ...many, { ...pairs, blocks: ["corta"] }], {
    ...stored,
    [home.location]: entry(home),
  });

  it("picks sections with keywords and enough text, none excluded, each once, with a style each", () => {
    const set = blindSet(state, stored, { count: 4, seed: 3, exclude: new Set(["c/#s0"]) });
    expect(set.eligible).toBe(5);
    const truth = "truth" in set ? set.truth : {};
    expect(Object.keys(truth)).toEqual(["q00", "q01", "q02", "q03"]);
    const picked = Object.values(truth);
    expect(new Set(picked).size).toBe(4);
    expect(picked).not.toContain("c/#s0");
    expect(set.input).toContain(`@@@ q00 | style: ${QUESTION_STYLES[0]}\n`);
    expect(set.input).toContain(`@@@ q03 | style: ${QUESTION_STYLES[0]}\n`);
    expect(set.input).toContain(`@@@ q01 | style: ${QUESTION_STYLES[1]}\n`);
    expect(blindSet(state, stored, { count: 4, seed: 3, exclude: new Set(["c/#s0"]) })).toEqual(set);
  });

  it("gives no set when too few sections are eligible", () => {
    const withoutWords = { ...stored, "c/#s1": entry(many[1] ?? home, []) };
    expect(blindSet(state, withoutWords, { count: 6, seed: 1, exclude: new Set() })).toEqual({ eligible: 5 });
  });

  it("scores the ranking against the truth, a section's other page a hit", () => {
    const truth = { q0: "c/#_1-1-a", q1: "c/#b", q2: "c/#c", q3: "c/#d" };
    const queries = { q0: "uno", q1: "dos", q2: "tres" };
    const ranks: Record<string, string[]> = {
      uno: ["c/practica-1-1.html#_1-1-a"],
      dos: ["c/#x", "c/#y", "c/#b"],
      tres: ["c/#x"],
    };
    const score = scoreBlindSet(truth, queries, (q) => ranks[q] ?? []);
    expect(score).toEqual({ questions: 3, recallAt1: 1 / 3, recallAt3: 2 / 3, recallAt5: 2 / 3, mrr: (1 + 1 / 3) / 3 });
    expect(scoreBlindSet({}, {}, () => [])).toEqual({
      questions: 0,
      recallAt1: 0,
      recallAt3: 0,
      recallAt5: 0,
      mrr: 0,
    });
  });
});
