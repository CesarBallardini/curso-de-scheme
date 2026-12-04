// The words of the course and of a question, as the assistant compares them.

import type { Term } from "./model.ts";

/** The language of the course: a stemmer and the words that carry no topic. */
export interface Language {
  stem(word: string): string;
  readonly stopWords: readonly string[];
}

/** A term with the place of the text it comes from, for highlighting. */
export interface PositionedTerm {
  readonly term: Term;
  readonly start: number;
  readonly end: number;
}

export interface Tokenizer {
  readonly positions: (text: string) => PositionedTerm[];
  readonly terms: (text: string) => Term[];
}

// A word, or a Scheme identifier: words joined by `-`, `/` or `>`
// (`string->symbol`, `call/cc`, `list-tail`), maybe ending in `?`, `!` or `*`
// (`null?`, `set-car!`, `let*`).
const TOKEN = /[\p{L}\p{N}_]+(?:[-/>]+[\p{L}\p{N}_]+)*[?!*]?/gu;
const WORD = /[\p{L}\p{N}_]+/gu;
const PUNCTUATED = /[-/>?!*]/;
const DIGIT_OR_UNDERSCORE = /[\d_]/;
const MIN_WORD_LENGTH = 2;

/** Lower case without accents: «Función» and «funcion» are the same word. */
export function fold(text: string): string {
  return text
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

/**
 * The terms of a text: lower case, accents folded, stop words dropped, words
 * stemmed. A Scheme identifier with punctuation counts whole and as each of
 * its words, all with the identifier's place in the text.
 */
export function createTokenizer(language: Language): Tokenizer {
  const stops = new Set(language.stopWords.map(fold));
  const stems = new Map<string, Term>();
  const stemmed = (word: string): Term => {
    let term = stems.get(word);
    if (term === undefined) {
      term = DIGIT_OR_UNDERSCORE.test(word) ? word : fold(language.stem(word));
      stems.set(word, term);
    }
    return term;
  };
  const wordTerms = (text: string): Term[] =>
    [...text.matchAll(WORD)]
      .map((match) => fold(match[0]))
      .filter((word) => word.length >= MIN_WORD_LENGTH && !stops.has(word))
      .map(stemmed);

  function positions(text: string): PositionedTerm[] {
    const out: PositionedTerm[] = [];
    for (const match of text.matchAll(TOKEN)) {
      const token = match[0];
      const start = match.index;
      const end = start + token.length;
      if (PUNCTUATED.test(token)) out.push({ term: fold(token), start, end });
      for (const term of wordTerms(token)) out.push({ term, start, end });
    }
    return out;
  }

  return { positions, terms: (text) => positions(text).map((p) => p.term) };
}
