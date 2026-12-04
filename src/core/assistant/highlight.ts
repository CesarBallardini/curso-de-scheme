// Highlighting: a passage in pieces, the question's terms marked.

import type { Segment, Term } from "./model.ts";
import type { Tokenizer } from "./text.ts";

/** The text in order, each piece marked when it holds one of the wanted terms. */
export function highlight(text: string, wanted: ReadonlySet<Term>, tokenizer: Tokenizer): Segment[] {
  const pieces: Segment[] = [];
  let position = 0;
  for (const { term, start, end } of tokenizer.positions(text)) {
    if (!wanted.has(term) || start < position) continue;
    if (start > position) pieces.push([text.slice(position, start), false]);
    pieces.push([text.slice(start, end), true]);
    position = end;
  }
  if (position < text.length) pieces.push([text.slice(position), false]);
  return pieces;
}
