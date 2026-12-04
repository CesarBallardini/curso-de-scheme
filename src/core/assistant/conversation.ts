// The conversation: the questions asked, and what was found and written for each.

import type { Answer, ExchangeRecord } from "./model.ts";

export class Conversation {
  #records: ExchangeRecord[];

  /** @param records a conversation kept from before; anything malformed is left out */
  constructor(records: readonly unknown[] = []) {
    this.#records = records.filter(isRecord);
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

/** What a store gives back is only trusted when it has the shape of a record. */
function isRecord(value: unknown): value is ExchangeRecord {
  if (typeof value !== "object" || value === null) return false;
  const { question, answer } = value as { question?: unknown; answer?: unknown };
  if (typeof question !== "string" || typeof answer !== "object" || answer === null) return false;
  const { sections, passages } = answer as { sections?: unknown; passages?: unknown };
  return Array.isArray(sections) && Array.isArray(passages);
}
