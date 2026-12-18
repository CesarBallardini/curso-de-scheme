// The assistant on the page, a composition root: the Web Worker search,
// Chrome's Prompt API, sessionStorage and the use cases, wired together for
// the panel (src/adapters/vitepress/theme/PreguntarAlCurso.vue).

import { AskQuestion, ForgetQuestions } from "../../application/ask-question.ts";
import { Conversation } from "../../core/assistant/conversation.ts";
import type { FromSearchWorker } from "./protocol.ts";
import { isLanguageModelApi, PromptApiWriter } from "./prompt-api-writer.ts";
import { SessionStore } from "./session-store.ts";
import { WorkerSearch, type SearchChannel, type SearchStatus } from "./worker-search.ts";

export interface CourseAssistant {
  readonly conversation: Conversation;
  readonly search: WorkerSearch;
  readonly askQuestion: AskQuestion;
  readonly forgetQuestions: ForgetQuestions;
}

function webWorkerChannel(): SearchChannel {
  // Vite bundles the worker from this literal `new URL(..., import.meta.url)`.
  const worker = new Worker(new URL("./worker.ts", import.meta.url), { type: "module" });
  return {
    post(message) {
      worker.postMessage(message);
    },
    onMessage(listener) {
      worker.onmessage = (event: MessageEvent<FromSearchWorker>) => {
        listener(event.data);
      };
    },
    onError(listener) {
      worker.onerror = () => {
        listener();
      };
    },
  };
}

/** @param base the site's base URL, ending in /; the index is `${base}asistente/indice.json` */
export function createCourseAssistant(base: string, status: SearchStatus): CourseAssistant {
  const indexUrl = new URL(`${base}asistente/indice.json`, window.location.href).href;
  const search = new WorkerSearch(webWorkerChannel, indexUrl, status);
  const store = new SessionStore(() => window.sessionStorage);
  const conversation = new Conversation(store.load());
  // window.LanguageModel exists only in a browser that ships the Prompt API.
  const api: unknown = "LanguageModel" in window ? window.LanguageModel : undefined;
  const writer = new PromptApiWriter(isLanguageModelApi(api) ? api : undefined);
  return {
    conversation,
    search,
    askQuestion: new AskQuestion({ conversation, search, writer, store }),
    forgetQuestions: new ForgetQuestions({ conversation, store }),
  };
}
