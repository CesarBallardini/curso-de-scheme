// The messages between the page and the assistant's Web Worker.

import type { Answer } from "../../core/assistant/model.ts";

export type ToSearchWorker =
  | { readonly type: "init"; readonly indexUrl: string }
  | { readonly type: "ask"; readonly id: number; readonly question: string };

export type FromSearchWorker =
  | { readonly type: "ready" }
  | { readonly type: "error"; readonly id?: number; readonly message: string }
  | { readonly type: "answer"; readonly id: number; readonly answer: Answer };
