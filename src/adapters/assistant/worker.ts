// The assistant's Web Worker, a composition root: downloads the course's
// index and answers questions with the core's search. Its counterpart on the
// page is worker-search.ts.

import { highlight } from "../../core/assistant/highlight.ts";
import { createSearch, type Search } from "../../core/assistant/ranking.ts";
import { createTokenizer, type Tokenizer } from "../../core/assistant/text.ts";
import { fetchIndex } from "./index-source.ts";
import type { FromSearchWorker, ToSearchWorker } from "./protocol.ts";
import { spanish } from "./spanish.ts";

interface Loaded {
  readonly search: Search;
  readonly tokenizer: Tokenizer;
}

let loading: Promise<Loaded> | null = null;

function reply(message: FromSearchWorker): void {
  self.postMessage(message);
}

async function load(indexUrl: string): Promise<Loaded> {
  const chunks = await fetchIndex(indexUrl, (url) => fetch(url));
  const tokenizer = createTokenizer(spanish);
  return { search: createSearch(chunks, tokenizer), tokenizer };
}

async function answer(id: number, question: string): Promise<void> {
  try {
    if (loading === null) throw new Error("the worker was asked before it was started");
    const { search, tokenizer } = await loading;
    const found = search.ask(question);
    const wanted = new Set(found.terms);
    const passages = found.passages.map((p) => ({ ...p, segments: highlight(p.text, wanted, tokenizer) }));
    reply({ type: "answer", id, answer: { ...found, passages } });
  } catch (error) {
    reply({ type: "error", id, message: String(error) });
  }
}

self.addEventListener("message", (event: MessageEvent<ToSearchWorker>) => {
  const message = event.data;
  if (message.type === "ask") {
    void answer(message.id, message.question);
    return;
  }
  loading ??= load(message.indexUrl);
  loading.then(
    () => {
      reply({ type: "ready" });
    },
    (error: unknown) => {
      reply({ type: "error", message: String(error) });
    },
  );
});
