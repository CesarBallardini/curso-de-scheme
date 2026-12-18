// The conversation: the questions asked, and what was found and written for each.

import type { Answer, ExchangeRecord } from "./model.ts";
import { isExchangeRecord } from "./validation.ts";

export class Conversation {
  #records: ExchangeRecord[];

  /** @param records a conversation kept from before; anything malformed is left out */
  constructor(records: readonly unknown[] = []) {
    this.#records = records.filter(isExchangeRecord);
  }

  /** The exchanges, in the order they were asked. */
  get records(): ExchangeRecord[] {
    return [...this.#records];
  }

  answered(question: string, answer: Answer): ExchangeRecord {
    const record: ExchangeRecord = { question, answer };
    this.#records.push(record);
    return record;
  }

  written(record: ExchangeRecord, text: string): void {
    record.written = text;
  }

  /** Forget one exchange. */
  remove(record: ExchangeRecord): void {
    this.#records = this.#records.filter((r) => r !== record);
  }

  /** Forget every exchange. */
  clear(): void {
    this.#records = [];
  }
}
