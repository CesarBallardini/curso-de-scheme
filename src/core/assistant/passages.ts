// Passages: the sentence or the code block of a section that best answers a
// question.

import type { FoundSection, Location, Passage, Term } from "./model.ts";

export interface PassageSource {
  readonly location: Location;
  readonly title: string;
  readonly text: string;
}

interface Unit {
  readonly text: string;
  readonly code: boolean;
}

// The first sentence of a section states its subject; long units count less;
// a short sentence is shown with the next one; a section whose best unit is
// much weaker than the first passage's gives none.
const FIRST_UNIT_BONUS = 1.15;
const UNIT_LENGTH_SCALE = 600;
const SHORT_SENTENCE = 140;
const WEAK_PASSAGE = 0.3;
export const MAX_PASSAGES = 3;
const FENCE = "```";

/** Sentences and code blocks of a text: the units a passage is made of. */
export function units(text: string): Unit[] {
  const out: Unit[] = [];
  for (const block of text.split(/\n\n(?=```|[^`])/)) {
    if (block.startsWith(FENCE)) out.push({ text: block.replace(/^```\n?|\n?```$/g, ""), code: true });
    else
      for (const sentence of block.split(/(?<=[.:;?!])\s+(?=[\p{Lu}¿¡`(])/u)) out.push({ text: sentence, code: false });
  }
  return out;
}

export type PassageFinder = (
  sections: readonly FoundSection[],
  matched: readonly PassageSource[],
  wanted: ReadonlySet<Term>,
) => Passage[];

/**
 * Picks passages for the sections of an answer.
 * @param terms the tokenizer's terms
 * @param idf how rare a term is in the course
 */
export function createPassageFinder(terms: (text: string) => Term[], idf: (term: Term) => number): PassageFinder {
  function bestUnit(chunk: PassageSource, wanted: ReadonlySet<Term>): Passage | null {
    let best: Passage | null = null;
    const all = units(chunk.text);
    all.forEach((unit, i) => {
      let score = 0;
      for (const term of new Set(terms(unit.text).filter((t) => wanted.has(t)))) score += idf(term);
      if (score === 0) return;
      score *= (i === 0 ? FIRST_UNIT_BONUS : 1) / (1 + unit.text.length / UNIT_LENGTH_SCALE);
      if (best !== null && best.score >= score) return;
      const next = all[i + 1];
      const text =
        !unit.code && unit.text.length < SHORT_SENTENCE && next !== undefined && !next.code
          ? `${unit.text} ${next.text}`
          : unit.text;
      best = { location: chunk.location, title: chunk.title, text, code: unit.code, score };
    });
    return best;
  }

  /** One passage from each of the most relevant sections, so that every passage sits next to its link. */
  return function findPassages(sections, matched, wanted) {
    const passages: Passage[] = [];
    for (const section of sections) {
      if (passages.length === MAX_PASSAGES) break;
      const best = matched
        .filter((c) => section.members.includes(c.location))
        .map((c) => bestUnit(c, wanted))
        .filter((p) => p !== null)
        .sort((a, b) => b.score - a.score)[0];
      const first = passages[0];
      if (best !== undefined && (first === undefined || best.score >= WEAK_PASSAGE * first.score)) {
        passages.push({ ...best, location: section.location, title: section.title });
      }
    }
    return passages;
  };
}
