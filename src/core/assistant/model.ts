// The domain model of the course assistant («Preguntar al curso»): what the
// index holds, what a search finds, and what is kept of a conversation.
// Types only.

/**
 * A word as the search compares it: lower case, stemmed, accents folded; or
 * a Scheme identifier with punctuation (`string->symbol`, `null?`), whole.
 */
export type Term = string;

/**
 * A section's place in the site, relative to its base: `<page>#<anchor>`,
 * where `<page>` is the page's path as served
 * (`parte-1/capitulo-01-arranque-rapido/`,
 * `parte-1/capitulo-01-arranque-rapido/practica-1-1.html`); '' is the home
 * page.
 */
export type Location = string;

/** A piece of a section of the course, as the index holds it. */
export interface Chunk {
  readonly location: Location;
  readonly title: string;
  /** Paragraphs separated by a blank line, code between ``` fences. */
  readonly text: string;
  /** The words and questions a student would use for the section, joined by « · ». */
  readonly keywords?: string;
}

/** The assistant's index (asistente/indice.json): chunks in the order of the course. */
export interface AssistantIndex {
  readonly version: number;
  readonly chunks: readonly Chunk[];
}

/** A section found for a question. */
export interface FoundSection {
  /** The page with more of its text, when the section is on two pages. */
  readonly location: Location;
  readonly title: string;
  /** Relevance; higher is better. */
  readonly score: number;
  /** Place in the course: the order of the site's sidebar. */
  readonly position: number;
  /** Every location of the section. */
  readonly members: readonly Location[];
}

/** A piece of a passage's text, marked when it is one of the question's terms. */
export type Segment = readonly [text: string, isMatch: boolean];

/** The sentence or the code block of a section that best answers a question. */
export interface Passage {
  readonly location: Location;
  readonly title: string;
  readonly text: string;
  readonly code: boolean;
  readonly score: number;
  readonly segments?: readonly Segment[];
}

export interface Answer {
  /** At most five. */
  readonly sections: readonly FoundSection[];
  /** At most three, one per section, from the most relevant sections. */
  readonly passages: readonly Passage[];
  /** Whether the course seems to treat the question. */
  readonly covered: boolean;
  readonly terms: readonly Term[];
}

/** What a writer of answers is asked: its instructions, and the question with the numbered passages. */
export interface WrittenAnswerRequest {
  readonly instructions: string;
  readonly prompt: string;
}

/** A piece of a written answer: plain text, or a citation of the passage with that number (from 1). */
export interface CitedPart {
  readonly text: string;
  readonly citation?: number;
}

/** One question of the conversation and what was found and written for it, as it is stored. */
export interface ExchangeRecord {
  readonly question: string;
  readonly answer: Answer;
  written?: string;
}
