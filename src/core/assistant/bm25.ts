// BM25: how well a document matches a set of terms, given how often each
// term occurs in it, how long it is, and how rare the term is in the whole
// collection.

import type { Term } from "./model.ts";

const K1 = 1.2;
const B = 0.75;

/** The terms of a document, each with its weighted count, and its weighted length. */
export class Bm25Document {
  readonly frequencies = new Map<Term, number>();
  length = 0;

  /** Counts terms, each with a weight: a title's term counts more than a text's. */
  add(terms: readonly Term[], weight: number): void {
    for (const term of terms) this.frequencies.set(term, (this.frequencies.get(term) ?? 0) + weight);
    this.length += terms.length * weight;
  }
}

export interface Bm25 {
  /** How rare a term is in the collection. */
  readonly idf: (term: Term) => number;
  /** How well the document at `position` matches the terms. */
  readonly score: (position: number, wanted: Iterable<Term>) => number;
}

export function createBm25(documents: readonly Bm25Document[]): Bm25 {
  const documentFrequency = new Map<Term, number>();
  for (const doc of documents) {
    for (const term of doc.frequencies.keys()) documentFrequency.set(term, (documentFrequency.get(term) ?? 0) + 1);
  }
  const total = documents.length;
  const averageLength = documents.reduce((sum, d) => sum + d.length, 0) / total || 1;

  const idf = (term: Term): number => {
    const n = documentFrequency.get(term) ?? 0;
    return Math.log(1 + (total - n + 0.5) / (n + 0.5));
  };

  const score = (position: number, wanted: Iterable<Term>): number => {
    const doc = documents[position];
    if (doc === undefined) return 0;
    let sum = 0;
    for (const term of wanted) {
      const f = doc.frequencies.get(term) ?? 0;
      if (f > 0) sum += idf(term) * ((f * (K1 + 1)) / (f + K1 * (1 - B + (B * doc.length) / averageLength)));
    }
    return sum;
  };

  return { idf, score };
}
