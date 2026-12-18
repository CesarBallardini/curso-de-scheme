import { describe, expect, it } from "vitest";
import { CONVERSATION_KEY, SessionStore } from "../../../src/adapters/assistant/session-store.ts";
import type { Answer, ExchangeRecord, Passage } from "../../../src/core/assistant/model.ts";

const passage: Passage = { location: "a", title: "A", text: "a", code: false, score: 1 };

const answer: Answer = { sections: [], passages: [passage], covered: true, terms: [] };

describe("SessionStore", () => {
  const record: ExchangeRecord = { question: "¿x?", answer };

  function storage(initial: string | null) {
    const values = new Map<string, string>();
    if (initial !== null) values.set(CONVERSATION_KEY, initial);
    return {
      values,
      getItem: (key: string) => values.get(key) ?? null,
      setItem: (key: string, value: string) => void values.set(key, value),
    };
  }

  it("saves the conversation and loads it back", () => {
    const backing = storage(null);
    const store = new SessionStore(() => backing);
    expect(store.load()).toEqual([]);
    store.save([record]);
    expect(backing.values.get("curso-asistente-conversacion")).toBe(JSON.stringify([record]));
    expect(store.load()).toEqual([record]);
  });

  it("loads nothing from a broken or foreign value", () => {
    expect(new SessionStore(() => storage("{")).load()).toEqual([]);
    expect(new SessionStore(() => storage('{"a":1}')).load()).toEqual([]);
  });

  it("works on without storage", () => {
    const blocked = (): never => {
      throw new Error("SecurityError");
    };
    const store = new SessionStore(blocked);
    expect(store.load()).toEqual([]);
    expect(() => {
      store.save([record]);
    }).not.toThrow();
  });
});
