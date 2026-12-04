// The ports of the course assistant («Preguntar al curso»): what its use
// cases need from the outside, implemented by src/adapters/assistant/.

import type { Answer, CitedPart, ExchangeRecord, Passage, WrittenAnswerRequest } from "../core/assistant/model.ts";

/** Searches the course. The site runs the search in a Web Worker. */
export interface SearchService {
  ask(question: string): Promise<Answer>;
}

/** Writes a short answer from the passages: Chrome's built-in model, only when it is already on the device. */
export interface AnswerWriter {
  isAvailable(): Promise<boolean>;
  /** Streams the text to `onText` as it grows, and resolves with all of it. */
  write(request: WrittenAnswerRequest, onText: (text: string) => void): Promise<string>;
}

/** Keeps the conversation across page loads. */
export interface ConversationStore {
  load(): readonly unknown[];
  save(records: readonly ExchangeRecord[]): void;
}

/** Shows one exchange to the student. */
export interface ExchangeView {
  showAnswer(answer: Answer): void;
  showWriting(parts: readonly CitedPart[], passages: readonly Passage[]): void;
  dropWriting(): void;
  showFailure(): void;
}
