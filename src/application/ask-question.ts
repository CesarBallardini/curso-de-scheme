// The use cases of the course assistant: asking the course a question, and
// forgetting questions asked before. They work through the ports only.

import type { Conversation } from "../core/assistant/conversation.ts";
import { inCourseOrder } from "../core/assistant/course-order.ts";
import type { Answer, ExchangeRecord } from "../core/assistant/model.ts";
import { canBeWritten, citedParts, writtenAnswerRequest } from "../core/assistant/written-answer.ts";
import type { AnswerWriter, ConversationStore, ExchangeView, SearchService } from "../ports/assistant.ts";

export interface AskQuestionPorts {
  readonly conversation: Conversation;
  readonly search: SearchService;
  readonly writer: AnswerWriter;
  readonly store: ConversationStore;
}

/**
 * Asks the course a question: searches it, shows what was found in the order
 * of the course, keeps it, and adds a written answer when a writer is
 * available and there are passages to write from.
 */
export class AskQuestion {
  readonly #ports: AskQuestionPorts;

  constructor(ports: AskQuestionPorts) {
    this.#ports = ports;
  }

  /** The exchange kept, or null when nothing could be found. */
  async ask(question: string, view: ExchangeView): Promise<ExchangeRecord | null> {
    const { conversation, search, writer, store } = this.#ports;
    let answer: Answer;
    try {
      answer = inCourseOrder(await search.ask(question));
    } catch {
      view.showFailure();
      return null;
    }
    const record = conversation.answered(question, answer);
    store.save(conversation.records);
    view.showAnswer(answer);
    if (canBeWritten(answer) && (await writer.isAvailable())) await this.#write(record, view);
    return record;
  }

  async #write(record: ExchangeRecord, view: ExchangeView): Promise<void> {
    const { conversation, writer, store } = this.#ports;
    const { passages } = record.answer;
    try {
      const text = await writer.write(writtenAnswerRequest(record.question, passages), (partial) => {
        view.showWriting(citedParts(partial, passages.length), passages);
      });
      conversation.written(record, text);
      store.save(conversation.records);
    } catch {
      view.dropWriting();
    }
  }
}

/** Forgets questions asked before: one, or all of them. */
export class ForgetQuestions {
  readonly #conversation: Conversation;
  readonly #store: ConversationStore;

  constructor(ports: Pick<AskQuestionPorts, "conversation" | "store">) {
    this.#conversation = ports.conversation;
    this.#store = ports.store;
  }

  one(record: ExchangeRecord): void {
    this.#conversation.remove(record);
    this.#store.save(this.#conversation.records);
  }

  all(): void {
    this.#conversation.clear();
    this.#store.save(this.#conversation.records);
  }
}
