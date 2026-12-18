import { describe, expect, it } from "vitest";
import { ExchangeState } from "../../../src/adapters/assistant/exchange-state.ts";
import type { Answer, ExchangeRecord, Passage } from "../../../src/core/assistant/model.ts";

const passage: Passage = { location: "a", title: "A", text: "a", code: false, score: 1 };

const answer: Answer = { sections: [], passages: [passage], covered: true, terms: [] };

describe("ExchangeState", () => {
  it("goes from searching to answered, with and without a written answer", () => {
    const state = new ExchangeState("¿x?");
    expect(state).toMatchObject({ question: "¿x?", phase: "buscando", answer: null, writing: null, record: null });
    state.showAnswer(answer);
    expect(state).toMatchObject({ phase: "respondida", answer });
    state.showWriting([{ text: "a" }], [passage]);
    expect(state.writing).toEqual({ parts: [{ text: "a" }], passages: [passage] });
    state.dropWriting();
    expect(state.writing).toBeNull();
    state.showFailure();
    expect(state.phase).toBe("fallida");
  });

  it("restores a stored exchange as it was left", () => {
    const written: ExchangeRecord = { question: "¿x?", answer, written: "Así [1] y [2]." };
    const state = ExchangeState.restored(written);
    expect(state).toMatchObject({ question: "¿x?", phase: "respondida", answer, record: written });
    expect(state.writing).toEqual({
      parts: [{ text: "Así " }, { text: "[1]", citation: 1 }, { text: " y " }, { text: "." }],
      passages: [passage],
    });
    expect(ExchangeState.restored({ question: "¿y?", answer }).writing).toBeNull();
  });
});
