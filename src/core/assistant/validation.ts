// The assistant's data as it comes back from outside the code that built it:
// the conversation from sessionStorage, the index from the network. Each
// guard checks every field the panel or the search reads, so that a value of
// an older version of the site, or a damaged one, is left out instead of
// breaking the panel.

import { isArrayOf, isBoolean, isFields, isNumber, isOptional, isString } from "../guards.ts";
import type { Answer, AssistantIndex, Chunk, ExchangeRecord, FoundSection, Passage, Segment } from "./model.ts";

function isSegment(value: unknown): value is Segment {
  return Array.isArray(value) && value.length === 2 && isString(value[0]) && isBoolean(value[1]);
}

export function isFoundSection(value: unknown): value is FoundSection {
  return (
    isFields(value) &&
    isString(value.location) &&
    isString(value.title) &&
    isNumber(value.score) &&
    isNumber(value.position) &&
    isArrayOf(value.members, isString)
  );
}

export function isPassage(value: unknown): value is Passage {
  return (
    isFields(value) &&
    isString(value.location) &&
    isString(value.title) &&
    isString(value.text) &&
    isBoolean(value.code) &&
    isNumber(value.score) &&
    isOptional(value.segments, (segments) => isArrayOf(segments, isSegment))
  );
}

export function isAnswer(value: unknown): value is Answer {
  return (
    isFields(value) &&
    isArrayOf(value.sections, isFoundSection) &&
    isArrayOf(value.passages, isPassage) &&
    isBoolean(value.covered) &&
    isArrayOf(value.terms, isString)
  );
}

/** What a store gives back is only trusted when it has the shape of a record. */
export function isExchangeRecord(value: unknown): value is ExchangeRecord {
  return isFields(value) && isString(value.question) && isAnswer(value.answer) && isOptional(value.written, isString);
}

function isChunk(value: unknown): value is Chunk {
  return (
    isFields(value) &&
    isString(value.location) &&
    isString(value.title) &&
    isString(value.text) &&
    isOptional(value.keywords, isString)
  );
}

/** The index's version, when it has one, so that an index of another version can be named. */
export function indexVersion(value: unknown): unknown {
  return isFields(value) ? value.version : undefined;
}

export function isAssistantIndex(value: unknown): value is AssistantIndex {
  return isFields(value) && isNumber(value.version) && isArrayOf(value.chunks, isChunk);
}
