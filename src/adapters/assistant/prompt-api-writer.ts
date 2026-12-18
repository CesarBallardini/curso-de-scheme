// Adapter for the AnswerWriter port: Chrome's Prompt API
// (window.LanguageModel), the language model the browser ships. It is used
// only when the model is already on the device: the site never starts its
// download, so in every state but "available" the writer is not available.

import type { WrittenAnswerRequest } from "../../core/assistant/model.ts";
import type { AnswerWriter } from "../../ports/assistant.ts";

const LANGUAGES = [{ type: "text", languages: ["es"] }];
const MODEL_OPTIONS = { expectedInputs: LANGUAGES, expectedOutputs: LANGUAGES };

/** The part of the Prompt API this adapter uses. */
export interface PromptSession {
  promptStreaming(prompt: string): ReadableStream<string>;
  destroy(): void;
}

export interface LanguageModelApi {
  availability(options: object): Promise<string>;
  create(options: object): Promise<PromptSession>;
}
/**
 * Whether `value` looks like the Prompt API: Chrome's window.LanguageModel is
 * a class with the static methods `availability` and `create`.
 */
export function isLanguageModelApi(value: unknown): value is LanguageModelApi {
  if ((typeof value !== "object" && typeof value !== "function") || value === null) return false;
  return (
    "availability" in value &&
    typeof value.availability === "function" &&
    "create" in value &&
    typeof value.create === "function"
  );
}

export class PromptApiWriter implements AnswerWriter {
  readonly #api: LanguageModelApi | undefined;

  /** @param api window.LanguageModel, absent in most browsers */
  constructor(api: LanguageModelApi | undefined) {
    this.#api = api;
  }

  async isAvailable(): Promise<boolean> {
    if (this.#api === undefined) return false;
    try {
      return (await this.#api.availability(MODEL_OPTIONS)) === "available";
    } catch {
      return false;
    }
  }

  /** One session per answer, closed when it ends; the text is streamed to `onText` as it grows. */
  async write({ instructions, prompt }: WrittenAnswerRequest, onText: (text: string) => void): Promise<string> {
    if (this.#api === undefined) throw new Error("no Prompt API");
    const session = await this.#api.create({
      ...MODEL_OPTIONS,
      initialPrompts: [{ role: "system", content: instructions }],
    });
    try {
      // getReader and not `for await`: not every browser iterates a ReadableStream.
      const reader = session.promptStreaming(prompt).getReader();
      let text = "";
      for (let chunk = await reader.read(); !chunk.done; chunk = await reader.read()) {
        text += chunk.value;
        onText(text);
      }
      return text;
    } finally {
      session.destroy();
    }
  }
}
