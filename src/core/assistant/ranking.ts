// The search: ranks the course's sections for a question and picks the
// passages that answer it.
//
// A chunk is scored with BM25 over its text, its title, its chapter's title
// and the keywords generated for it, each with its weight. A section whose
// title holds every word of a short query («lista vacía» in «3.2 La lista
// vacía») is about it, and counts double. The same heading on a chapter's
// index page and on its practica page is one section. The answer lists the
// sections in order of relevance; course-order.ts puts them in the order of
// the course for the student.

import { Bm25Document, createBm25 } from "./bm25.ts";
import type { Answer, Chunk, FoundSection, Location, Term } from "./model.ts";
import { createPassageFinder } from "./passages.ts";
import { directoryOf, sectionKey } from "./section-key.ts";
import type { Tokenizer } from "./text.ts";

export interface SearchOptions {
  readonly useKeywords?: boolean;
  readonly keywordBoost?: number;
  readonly titleMatch?: number;
  readonly minShare?: number;
}

export interface Search {
  ask(question: string, limits?: { readonly sections?: number }): Answer;
}

const TITLE_BOOST = 3;
const CHAPTER_BOOST = 2;
// The words a student would use for the section, generated in advance.
const KEYWORD_BOOST = 2;
// A section whose title holds every word of the query, two words at least.
const TITLE_MATCH = 2;
// Sections scoring less than this share of the best are incidental mentions.
const MIN_SHARE = 0.5;
// Sections that list or summarise rather than explain: poor places to send a student.
const META = /#(ejercicios|objetivos-del-capitulo|resumen|temas-que-se-retoman|referencias)(-\d+)?$/;
const META_WEIGHT = 0.6;
// Words that carry no topic in a question. Scheme is the topic of every page.
const QUESTION_WORDS = [
  "sirve",
  "sirven",
  "hace",
  "hacen",
  "hago",
  "hacer",
  "puedo",
  "puede",
  "pueden",
  "existe",
  "scheme",
];
const PUNCTUATED = /[-/>?!*]/;
// The question is covered when the best chunk holds this share of its terms, weighted by rarity.
const COVERED_SHARE = 0.5;
export const KEYWORD_SEPARATOR = " · ";
export const MAX_SECTIONS = 5;

interface Ranked {
  readonly chunk: Chunk;
  readonly position: number;
  readonly score: number;
}

interface Group {
  readonly score: number;
  readonly members: Location[];
  readonly titles: Map<Location, string>;
}

/**
 * @param chunks the index, in the order of the course
 * @param options the production settings when left out
 */
export function createSearch(chunks: readonly Chunk[], tokenizer: Tokenizer, options: SearchOptions = {}): Search {
  const { useKeywords = true, keywordBoost = KEYWORD_BOOST, titleMatch = TITLE_MATCH, minShare = MIN_SHARE } = options;
  const { terms } = tokenizer;
  // The chapter's title counts in every one of its sections.
  const chapterTitles = new Map<string, Term[]>();
  for (const chunk of chunks) {
    if (chunk.location === directoryOf(chunk.location)) chapterTitles.set(chunk.location, terms(chunk.title));
  }

  const words = chunks.map((chunk) => {
    const doc = new Bm25Document();
    doc.add(terms(chunk.text), 1);
    doc.add(terms(chunk.title), TITLE_BOOST);
    doc.add(chapterTitles.get(directoryOf(chunk.location)) ?? [], CHAPTER_BOOST);
    const keywords = useKeywords && chunk.keywords !== undefined ? terms(chunk.keywords) : [];
    // A keyword counts once, however many entries repeat it.
    doc.add([...new Set(keywords)], keywordBoost);
    return doc;
  });
  const byWord = createBm25(words);
  const weights = chunks.map((chunk) => (META.test(chunk.location) ? META_WEIGHT : 1));
  const titleTerms = chunks.map((chunk) => new Set(terms(chunk.title)));

  const textLength = new Map<Location, number>();
  const firstPosition = new Map<Location, number>();
  chunks.forEach((chunk, position) => {
    textLength.set(chunk.location, (textLength.get(chunk.location) ?? 0) + chunk.text.length);
    if (!firstPosition.has(chunk.location)) firstPosition.set(chunk.location, position);
  });
  const questionWords = new Set(QUESTION_WORDS.flatMap((w) => terms(w)));
  const known = new Set(words.flatMap((doc) => [...doc.frequencies.keys()]));
  // «¿Qué es la lista vacía?» ends in «vacía?», read as a predicate's name:
  // a name with punctuation counts only when the course has it (`null?`).
  const meant = (term: Term): boolean => !questionWords.has(term) && (known.has(term) || !PUNCTUATED.test(term));
  const findPassages = createPassageFinder(terms, byWord.idf);

  /** One entry per section, in order of relevance, shown with the page that has more text. */
  function sectionsOf(ranked: readonly Ranked[], limit: number): FoundSection[] {
    const byKey = new Map<string, Group>();
    for (const { chunk, score } of ranked) {
      const key = sectionKey(chunk.location);
      const group = byKey.get(key);
      if (group === undefined) {
        byKey.set(key, { score, members: [chunk.location], titles: new Map([[chunk.location, chunk.title]]) });
      } else if (!group.members.includes(chunk.location)) {
        group.members.push(chunk.location);
        group.titles.set(chunk.location, chunk.title);
      }
    }
    return [...byKey.values()].slice(0, limit).map((group) => {
      const location = group.members.reduce((a, b) => ((textLength.get(b) ?? 0) > (textLength.get(a) ?? 0) ? b : a));
      const position = Math.min(...group.members.map((m) => firstPosition.get(m) ?? Infinity));
      return {
        location,
        title: group.titles.get(location) ?? "",
        score: group.score,
        position,
        members: group.members,
      };
    });
  }

  function ask(question: string, limits: { readonly sections?: number } = {}): Answer {
    const limit = limits.sections ?? MAX_SECTIONS;
    const wanted = new Set(terms(question).filter(meant));
    const inTitle = (position: number): boolean =>
      wanted.size >= 2 && [...wanted].every((t) => titleTerms[position]?.has(t) === true);
    const ranked = chunks
      .map((chunk, position) => ({
        chunk,
        position,
        score: byWord.score(position, wanted) * (weights[position] ?? 1) * (inTitle(position) ? titleMatch : 1),
      }))
      .filter((r) => r.score > 0)
      .sort((a, b) => b.score - a.score);
    const top = ranked[0];
    const best = top?.score ?? 0;
    const sections = sectionsOf(
      ranked.filter((r) => r.score >= minShare * best),
      limit,
    );
    const mass = [...wanted].reduce((sum, t) => sum + byWord.idf(t), 0);
    const found =
      top === undefined
        ? 0
        : [...wanted]
            .filter((t) => words[top.position]?.frequencies.has(t) === true)
            .reduce((sum, t) => sum + byWord.idf(t), 0);
    const covered = mass > 0 && found / mass >= COVERED_SHARE;
    const passages = covered
      ? findPassages(
          sections,
          ranked.map((r) => r.chunk),
          wanted,
        )
      : [];
    return { sections, passages, covered, terms: [...wanted] };
  }

  return { ask };
}
