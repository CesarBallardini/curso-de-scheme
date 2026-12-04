// Adapter for the ExchangeView port: one exchange of the panel as plain
// state, which the panel's Vue component makes reactive and draws. Plain
// public fields, no #private ones: Vue observes the object through a Proxy.

import type { Answer, CitedPart, ExchangeRecord, Passage } from "../../core/assistant/model.ts";
import { citedParts } from "../../core/assistant/written-answer.ts";
import type { ExchangeView } from "../../ports/assistant.ts";

export type ExchangePhase = "buscando" | "respondida" | "fallida";

export interface Writing {
  readonly parts: readonly CitedPart[];
  readonly passages: readonly Passage[];
}

export class ExchangeState implements ExchangeView {
  readonly question: string;
  phase: ExchangePhase = "buscando";
  answer: Answer | null = null;
  /** The written answer in pieces, with the passages its citations link to; null while there is none. */
  writing: Writing | null = null;
  /** The stored exchange, once there is one: the panel forgets it when the student removes it. */
  record: ExchangeRecord | null = null;

  constructor(question: string) {
    this.question = question;
  }

  /** An exchange kept from before, as it was left. */
  static restored(record: ExchangeRecord): ExchangeState {
    const state = new ExchangeState(record.question);
    state.showAnswer(record.answer);
    if (record.written !== undefined) {
      state.showWriting(citedParts(record.written, record.answer.passages.length), record.answer.passages);
    }
    state.record = record;
    return state;
  }

  showAnswer(answer: Answer): void {
    this.answer = answer;
    this.phase = "respondida";
  }

  showWriting(parts: readonly CitedPart[], passages: readonly Passage[]): void {
    this.writing = { parts, passages };
  }

  dropWriting(): void {
    this.writing = null;
  }

  showFailure(): void {
    this.phase = "fallida";
  }
}
