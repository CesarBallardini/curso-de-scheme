import { describe, expect, it } from "vitest";
import { Conversation } from "../../../src/core/assistant/conversation.ts";
import type { Answer, Passage } from "../../../src/core/assistant/model.ts";
import { canBeWritten, citedParts, writtenAnswerRequest } from "../../../src/core/assistant/written-answer.ts";

const passage = (title: string, text: string): Passage => ({ location: "x", title, text, code: false, score: 1 });
const answer = (passages: Passage[] = []): Answer => ({ sections: [], passages, covered: true, terms: [] });

describe("Conversation", () => {
  it("keeps the exchanges in order, with their written answers", () => {
    const conversation = new Conversation();
    const first = conversation.answered("¿uno?", answer());
    const second = conversation.answered("¿dos?", answer());
    conversation.written(first, "Texto [1].");
    expect(conversation.records).toEqual([{ question: "¿uno?", answer: answer(), written: "Texto [1]." }, second]);
  });

  it("forgets one exchange, or all of them", () => {
    const conversation = new Conversation();
    const first = conversation.answered("¿uno?", answer());
    const second = conversation.answered("¿dos?", answer());
    conversation.remove(first);
    expect(conversation.records).toEqual([second]);
    conversation.clear();
    expect(conversation.records).toEqual([]);
  });

  it("gives a copy of its records", () => {
    const conversation = new Conversation();
    conversation.records.push({ question: "", answer: answer() });
    expect(conversation.records).toEqual([]);
  });

  it("restores only what has the shape of an exchange", () => {
    const good = { question: "¿uno?", answer: answer() };
    const conversation = new Conversation([
      good,
      null,
      "texto",
      { question: 1, answer: answer() },
      { question: "¿dos?", answer: null },
      { question: "¿dos?", answer: "x" },
      { question: "¿tres?", answer: { sections: [], passages: {} } },
      { question: "¿tres?", answer: { sections: {}, passages: [] } },
    ]);
    expect(conversation.records).toEqual([good]);
  });
  it("restores an exchange only when every field the panel reads has its type", () => {
    const section = { location: "a", title: "A", score: 1, position: 0, members: ["a"] };
    const full: Answer = {
      sections: [section],
      passages: [{ ...passage("A", "a"), segments: [["a", true]] }],
      covered: true,
      terms: ["a"],
    };
    const good = { question: "¿uno?", answer: full, written: "Texto [1]." };
    const conversation = new Conversation([
      good,
      { ...good, written: 5 },
      { ...good, answer: { ...full, sections: [null] } },
      { ...good, answer: { ...full, sections: [{ ...section, members: "a" }] } },
      { ...good, answer: { ...full, passages: [{ ...passage("A", "a"), code: "no" }] } },
      { ...good, answer: { ...full, passages: [{ ...passage("A", "a"), segments: [["a"]] }] } },
      { ...good, answer: { ...full, covered: undefined } },
      { ...good, answer: { ...full, terms: [1] } },
      [good],
    ]);
    expect(conversation.records).toEqual([good]);
  });
});

describe("written answers", () => {
  it("are written only from passages", () => {
    expect(canBeWritten(answer())).toBe(false);
    expect(canBeWritten(answer([passage("A", "a")]))).toBe(true);
  });

  it("ask with the question and the passages numbered from 1", () => {
    const request = writtenAnswerRequest("¿Qué es cons?", [
      passage("1.2 Pares", "cons arma un par."),
      passage("B", "b"),
    ]);
    expect(request.prompt).toBe("Pregunta: ¿Qué es cons?\n\nFragmentos:\n[1] 1.2 Pares\ncons arma un par.\n\n[2] B\nb");
    expect(request.instructions).toContain("Spanish");
    expect(request.instructions).toContain("[1]");
  });

  it("keep the citations of passages that exist", () => {
    expect(citedParts("Se usa cons [1] y car [3][0].[2]", 2)).toEqual([
      { text: "Se usa cons " },
      { text: "[1]", citation: 1 },
      { text: " y car " },
      { text: "." },
      { text: "[2]", citation: 2 },
    ]);
    expect(citedParts("", 1)).toEqual([]);
  });
});
