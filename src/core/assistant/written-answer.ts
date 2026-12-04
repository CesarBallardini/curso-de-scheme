// The written answer: what a writer is asked, and which of its citations stand.

import type { Answer, CitedPart, Passage, WrittenAnswerRequest } from "./model.ts";

const INSTRUCTIONS =
  "You answer questions about a Scheme course using only the numbered fragments given. " +
  "Write a short answer in Spanish, in an impersonal register (never address the reader directly). " +
  "After each claim, cite the fragment that supports it like [1]. " +
  "If the fragments do not answer the question, say so instead of guessing.";

/** Only an answer with passages can be written about: the writer may use nothing else. */
export function canBeWritten(answer: Answer): boolean {
  return answer.passages.length > 0;
}

/** The request for a written answer: the passages numbered from 1, in the order they are shown. */
export function writtenAnswerRequest(question: string, passages: readonly Passage[]): WrittenAnswerRequest {
  const fragments = passages.map((p, i) => `[${String(i + 1)}] ${p.title}\n${p.text}`).join("\n\n");
  return { instructions: INSTRUCTIONS, prompt: `Pregunta: ${question}\n\nFragmentos:\n${fragments}` };
}

/**
 * A written text in pieces: each citation `[n]` of a passage that exists, and
 * the text between them. A citation of no passage is dropped: the student
 * must never be sent to nothing.
 */
export function citedParts(text: string, passageCount: number): CitedPart[] {
  const parts: CitedPart[] = [];
  text.split(/(\[\d+\])/).forEach((piece, i) => {
    if (i % 2 === 0) {
      if (piece !== "") parts.push({ text: piece });
      return;
    }
    const citation = Number(piece.slice(1, -1));
    if (citation >= 1 && citation <= passageCount) parts.push({ text: piece, citation });
  });
  return parts;
}
