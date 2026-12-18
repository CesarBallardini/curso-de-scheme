// The search keywords of the assistant: for each section, the words and
// questions a student would use to look for it, written in advance by agents
// (tools/assistant/README.md) and stored with a hash of the section they were
// written for. The index carries them as one more field of each chunk.

import { isArrayOf, isFields, isRecordOf, isString } from "../guards.ts";
import type { AssistantIndex, Chunk, Location } from "./model.ts";
import { KEYWORD_SEPARATOR } from "./ranking.ts";
import { pack, sectionChunks, sectionText, type Section } from "./sections.ts";
import { sameSection } from "./section-key.ts";

export interface KeywordEntry {
  readonly hash: string;
  readonly words: readonly string[];
  readonly questions: readonly string[];
}

/** tools/assistant/keywords.json. */
export interface KeywordsFile {
  readonly sections: Readonly<Record<Location, KeywordEntry>>;
}

/** What an agent writes for one section, before it is normalized and stored. */
export interface AgentAnswer {
  readonly words: readonly string[];
  readonly questions: readonly string[];
}

/** The version of asistente/indice.json this code writes and reads. */
export const INDEX_VERSION = 1;
export const MAX_WORDS = 20;
export const MAX_QUESTIONS = 3;
const MAX_ENTRY_CHARS = 80;
export const MAX_SECTION_CHARS = 3000;
export const PART_CHARS = 40_000;
export const SECTION_MARKER = "@@@ ";
export const HOME_LABEL = "<home>";

/** A short hash of a section's title and text (53-bit cyrb53, in hex): it changes when they change. */
export function sectionHash(section: Section): string {
  const text = `${section.title}\n${sectionText(section)}`;
  let h1 = 0xdeadbeef;
  let h2 = 0x41c6ce57;
  for (let i = 0; i < text.length; i++) {
    const c = text.charCodeAt(i);
    h1 = Math.imul(h1 ^ c, 2654435761);
    h2 = Math.imul(h2 ^ c, 1597334677);
  }
  h1 = Math.imul(h1 ^ (h1 >>> 16), 2246822507) ^ Math.imul(h2 ^ (h2 >>> 13), 3266489909);
  h2 = Math.imul(h2 ^ (h2 >>> 16), 2246822507) ^ Math.imul(h1 ^ (h1 >>> 13), 3266489909);
  return (4294967296 * (2097151 & h2) + (h1 >>> 0)).toString(16).padStart(14, "0");
}

/** A section's keywords as the one field of text the search reads; none when the entry is empty. */
export function keywordsText(entry: KeywordEntry | undefined): string | undefined {
  const all = entry === undefined ? [] : [...entry.words, ...entry.questions];
  return all.length === 0 ? undefined : all.join(KEYWORD_SEPARATOR);
}

/** The assistant's index, and how many sections have keywords written for another text. */
export function assistantIndex(
  sections: readonly Section[],
  stored: KeywordsFile["sections"],
): { index: AssistantIndex; outdated: number } {
  let outdated = 0;
  const chunks: Chunk[] = [];
  for (const section of sections) {
    const entry = stored[section.location];
    if (entry !== undefined && entry.hash !== sectionHash(section)) outdated++;
    chunks.push(...sectionChunks(section, keywordsText(entry)));
  }
  return { index: { version: INDEX_VERSION, chunks }, outdated };
}

/** The indexed sections against the stored keywords. */
export interface KeywordState {
  readonly sections: ReadonlyMap<Location, Section>;
  /** Sections without keywords, or with keywords written for another text. */
  readonly outdated: readonly Location[];
  /** Stored entries whose section no longer exists. */
  readonly orphans: readonly Location[];
}

/** Sections without text have nothing to describe: they get no keywords. */
export function keywordState(sections: readonly Section[], stored: KeywordsFile["sections"]): KeywordState {
  const described = new Map(sections.filter((s) => s.blocks.length > 0).map((s) => [s.location, s]));
  const outdated = [...described.values()]
    .filter((s) => stored[s.location]?.hash !== sectionHash(s))
    .map((s) => s.location);
  const orphans = Object.keys(stored).filter((location) => !described.has(location));
  return { sections: described, outdated, orphans };
}

export function label(location: Location): string {
  return location === "" ? HOME_LABEL : location;
}

export function locationOf(labelText: string): Location {
  return labelText === HOME_LABEL ? "" : labelText;
}

/** The section as an agent reads it: a marker line with its location, its title, its text cut at `limit`. */
export function sectionBlock(section: Section, limit = MAX_SECTION_CHARS): string {
  return `${SECTION_MARKER}${label(section.location)}\n${section.title}\n${sectionText(section).slice(0, limit)}\n`;
}

/** The input files for the agents: the sections in course order, in files of about PART_CHARS characters. */
export function inputFiles(sections: readonly Section[]): { name: string; text: string; sections: number }[] {
  return pack(
    sections.map((s) => sectionBlock(s)),
    (b) => b.length,
    PART_CHARS,
  ).map((part, n) => ({
    name: `part-${String(n).padStart(3, "0")}.txt`,
    text: part.join("\n"),
    sections: part.length,
  }));
}

/** The locations an input file asks the agent to describe. */
export function listedLocations(inputText: string): Set<Location> {
  return new Set(
    inputText
      .split("\n")
      .filter((line) => line.startsWith(SECTION_MARKER))
      .map((line) => locationOf(line.slice(SECTION_MARKER.length))),
  );
}

/** Lower case, single-spaced, without repeats or overlong entries, at most `limit`. */
export function normalizeEntries(items: readonly string[], limit: number): string[] {
  const out: string[] = [];
  for (const item of items) {
    const entry = item.replace(/\s+/g, " ").trim().toLowerCase();
    if (entry !== "" && entry.length <= MAX_ENTRY_CHARS && !out.includes(entry)) out.push(entry);
  }
  return out.slice(0, limit);
}

/** An agent's entry if it has the expected shape: lists of strings under "words" and "questions". */
export function asAnswer(value: unknown): AgentAnswer | null {
  if (!isFields(value)) return null;
  const { words, questions } = value;
  return isArrayOf(words, isString) && isArrayOf(questions, isString) ? { words, questions } : null;
}

function isKeywordEntry(value: unknown): value is KeywordEntry {
  return (
    isFields(value) && isString(value.hash) && isArrayOf(value.words, isString) && isArrayOf(value.questions, isString)
  );
}

/** tools/assistant/keywords.json as read from disk: refused, with null, unless every entry has its fields. */
export function asKeywordsFile(value: unknown): KeywordsFile | null {
  return isFields(value) && isRecordOf(value.sections, isKeywordEntry) ? { sections: value.sections } : null;
}

export interface AnswerFile {
  readonly name: string;
  /** The text of the input file it answers, or null when there is none. */
  readonly input: string | null;
  readonly json: string;
}

/**
 * The stored keywords with the agents' answers merged: an answer counts only
 * for a section its own input file lists and that still exists; entries of
 * sections that are gone are dropped.
 */
export function mergeAnswers(
  state: KeywordState,
  stored: KeywordsFile["sections"],
  answers: readonly AnswerFile[],
): { sections: Record<Location, KeywordEntry>; added: number; problems: string[] } {
  const sections: Record<Location, KeywordEntry> = Object.fromEntries(
    Object.entries(stored).filter(([location]) => !state.orphans.includes(location)),
  );
  const problems: string[] = [];
  let added = 0;
  for (const file of answers) {
    if (file.input === null) {
      problems.push(`${file.name}: no input file for it in the work directory`);
      continue;
    }
    const listed = listedLocations(file.input);
    let entries: unknown;
    try {
      entries = JSON.parse(file.json);
    } catch (error) {
      problems.push(`${file.name}: not valid JSON (${String(error)})`);
      continue;
    }
    if (!isFields(entries)) {
      problems.push(`${file.name}: not a JSON object`);
      continue;
    }
    for (const [labelText, value] of Object.entries(entries)) {
      const location = locationOf(labelText);
      const section = state.sections.get(location);
      const answer = asAnswer(value);
      if (!listed.has(location)) problems.push(`${file.name}: "${location}" is not a section of its input file`);
      else if (section === undefined) problems.push(`${file.name}: "${location}" is no longer a section`);
      else if (answer === null)
        problems.push(`${file.name}: "${location}" needs lists of text "words" and "questions"`);
      else {
        sections[location] = {
          hash: sectionHash(section),
          words: normalizeEntries(answer.words, MAX_WORDS),
          questions: normalizeEntries(answer.questions, MAX_QUESTIONS),
        };
        added++;
      }
    }
  }
  const sorted = Object.fromEntries(Object.entries(sections).sort(([a], [b]) => (a < b ? -1 : a > b ? 1 : 0)));
  return { sections: sorted, added, problems };
}

/** A reproducible stream of numbers in [0, 1) (mulberry32). */
export function seededRandom(seed: number): () => number {
  let state = seed >>> 0;
  return () => {
    state = (state + 0x6d2b79f5) >>> 0;
    let t = state;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

export const QUESTION_STYLES = ["question", "keywords", "problem"] as const;
const MIN_BLIND_CHARS = 400;

/**
 * A blind set: `count` random sections with keywords and enough text, none
 * of those already used. Returns the input for the question writer and the
 * truth (question id to location), or null when there are too few sections.
 */
export function blindSet(
  state: KeywordState,
  stored: KeywordsFile["sections"],
  options: { readonly count: number; readonly seed: number; readonly exclude: ReadonlySet<Location> },
): { input: string; truth: Record<string, Location>; eligible: number } | { eligible: number; input?: undefined } {
  const eligible = [...state.sections.values()].filter(
    (s) =>
      s.location !== "" &&
      !options.exclude.has(s.location) &&
      sectionText(s).length >= MIN_BLIND_CHARS &&
      (stored[s.location]?.words.length ?? 0) > 0,
  );
  if (eligible.length < options.count) return { eligible: eligible.length };
  const random = seededRandom(options.seed);
  const pool = [...eligible];
  const picked: Section[] = [];
  while (picked.length < options.count) picked.push(...pool.splice(Math.floor(random() * pool.length), 1));
  const truth: Record<string, Location> = {};
  const blocks = picked.map((section, n) => {
    const id = `q${String(n).padStart(2, "0")}`;
    truth[id] = section.location;
    const style = QUESTION_STYLES[n % QUESTION_STYLES.length] ?? "question";
    return `${SECTION_MARKER}${id} | style: ${style}\n${section.title}\n${sectionText(section).slice(0, MAX_SECTION_CHARS)}\n`;
  });
  return { input: blocks.join("\n"), truth, eligible: eligible.length };
}

export interface BlindScore {
  readonly questions: number;
  readonly recallAt1: number;
  readonly recallAt3: number;
  readonly recallAt5: number;
  readonly mrr: number;
}

/**
 * Scores a search on a blind set: a hit is the target section or the same
 * heading on another page of its chapter.
 * @param rank the locations a question finds, most relevant first
 */
export function scoreBlindSet(
  truth: Readonly<Record<string, Location>>,
  queries: Readonly<Record<string, string>>,
  rank: (question: string) => readonly Location[],
): BlindScore {
  const places = Object.entries(truth)
    .filter(([id]) => queries[id] !== undefined)
    .map(([id, target]) => rank(queries[id] ?? "").findIndex((found) => sameSection(found, target)));
  const n = places.length || 1;
  const within = (k: number): number => places.filter((p) => p >= 0 && p < k).length / n;
  return {
    questions: places.length,
    recallAt1: within(1),
    recallAt3: within(3),
    recallAt5: within(5),
    mrr: places.reduce((sum, p) => sum + (p >= 0 ? 1 / (p + 1) : 0), 0) / n,
  };
}
