import { describe, expect, it } from "vitest";
import { AskQuestion, ForgetQuestions } from "../../src/application/ask-question.ts";
import { Conversation } from "../../src/core/assistant/conversation.ts";
import type {
  Answer,
  CitedPart,
  ExchangeRecord,
  FoundSection,
  Passage,
  WrittenAnswerRequest,
} from "../../src/core/assistant/model.ts";
import type { AnswerWriter, ConversationStore, ExchangeView, SearchService } from "../../src/ports/assistant.ts";

const section = (location: string, position: number): FoundSection => ({
  location,
  title: location,
  score: 1,
  position,
  members: [location],
});
const passage = (location: string): Passage => ({ location, title: location, text: location, code: false, score: 1 });

const found: Answer = {
  sections: [section("b", 2), section("a", 1)],
  passages: [passage("b"), passage("a")],
  covered: true,
  terms: ["x"],
};
const inOrder: Answer = {
  ...found,
  sections: [section("a", 1), section("b", 2)],
  passages: [passage("a"), passage("b")],
};

class FakeSearch implements SearchService {
  readonly #result: Answer | Error;
  constructor(result: Answer | Error) {
    this.#result = result;
  }
  ask(): Promise<Answer> {
    return this.#result instanceof Error ? Promise.reject(this.#result) : Promise.resolve(this.#result);
  }
}

class FakeWriter implements AnswerWriter {
  readonly requests: WrittenAnswerRequest[] = [];
  readonly #available: boolean;
  readonly #pieces: readonly string[] | Error;
  constructor(available: boolean, pieces: readonly string[] | Error) {
    this.#available = available;
    this.#pieces = pieces;
  }
  isAvailable(): Promise<boolean> {
    return Promise.resolve(this.#available);
  }
  async write(request: WrittenAnswerRequest, onText: (text: string) => void): Promise<string> {
    this.requests.push(request);
    if (this.#pieces instanceof Error) throw this.#pieces;
    let text = "";
    for (const piece of this.#pieces) {
      text += piece;
      onText(text);
      await Promise.resolve();
    }
    return text;
  }
}

class FakeStore implements ConversationStore {
  saved: (readonly ExchangeRecord[])[] = [];
  load(): readonly unknown[] {
    return [];
  }
  save(records: readonly ExchangeRecord[]): void {
    this.saved.push(structuredClone(records));
  }
}

class FakeView implements ExchangeView {
  readonly events: string[] = [];
  readonly writings: (readonly CitedPart[])[] = [];
  showAnswer(answer: Answer): void {
    this.events.push(`answer ${answer.sections.map((s) => s.location).join("")}`);
  }
  showWriting(parts: readonly CitedPart[], passages: readonly Passage[]): void {
    this.events.push(`writing ${String(passages.length)}`);
    this.writings.push(parts);
  }
  dropWriting(): void {
    this.events.push("drop");
  }
  showFailure(): void {
    this.events.push("failure");
  }
}

function setUp(
  search: SearchService,
  writer: AnswerWriter,
): { conversation: Conversation; store: FakeStore; view: FakeView; ask: AskQuestion } {
  const conversation = new Conversation();
  const store = new FakeStore();
  const view = new FakeView();
  return { conversation, store, view, ask: new AskQuestion({ conversation, search, writer, store }) };
}

describe("AskQuestion", () => {
  it("shows what was found in the order of the course, keeps it, and writes an answer", async () => {
    const writer = new FakeWriter(true, ["Con a ", "[1]."]);
    const { conversation, store, view, ask } = setUp(new FakeSearch(found), writer);
    const record = await ask.ask("¿x?", view);
    expect(record).toEqual({ question: "¿x?", answer: inOrder, written: "Con a [1]." });
    expect(view.events).toEqual(["answer ab", "writing 2", "writing 2"]);
    expect(view.writings.at(-1)).toEqual([{ text: "Con a " }, { text: "[1]", citation: 1 }, { text: "." }]);
    expect(writer.requests[0]?.prompt).toContain("[1] a\na\n\n[2] b\nb");
    expect(store.saved).toEqual([[{ question: "¿x?", answer: inOrder }], [record]]);
    expect(conversation.records).toEqual([record]);
  });

  it("writes nothing without a writer", async () => {
    const writer = new FakeWriter(false, ["x"]);
    const { view, ask } = setUp(new FakeSearch(found), writer);
    expect(await ask.ask("¿x?", view)).toEqual({ question: "¿x?", answer: inOrder });
    expect(writer.requests).toEqual([]);
    expect(view.events).toEqual(["answer ab"]);
  });

  it("writes nothing without passages", async () => {
    const writer = new FakeWriter(true, ["x"]);
    const { view, ask } = setUp(new FakeSearch({ ...found, passages: [] }), writer);
    await ask.ask("¿x?", view);
    expect(writer.requests).toEqual([]);
  });

  it("drops a writing that fails, and keeps the answer", async () => {
    const { store, view, ask } = setUp(new FakeSearch(found), new FakeWriter(true, new Error("modelo")));
    expect(await ask.ask("¿x?", view)).toEqual({ question: "¿x?", answer: inOrder });
    expect(view.events).toEqual(["answer ab", "drop"]);
    expect(store.saved).toHaveLength(1);
  });

  it("shows a failure and keeps nothing when the search fails", async () => {
    const { conversation, store, view, ask } = setUp(new FakeSearch(new Error("red")), new FakeWriter(true, ["x"]));
    expect(await ask.ask("¿x?", view)).toBeNull();
    expect(view.events).toEqual(["failure"]);
    expect(store.saved).toEqual([]);
    expect(conversation.records).toEqual([]);
  });
});

describe("ForgetQuestions", () => {
  it("forgets one question, or all, and saves what is left", () => {
    const conversation = new Conversation();
    const store = new FakeStore();
    const first = conversation.answered("¿uno?", found);
    const second = conversation.answered("¿dos?", found);
    const forget = new ForgetQuestions({ conversation, store });
    forget.one(first);
    expect(store.saved).toEqual([[second]]);
    forget.all();
    expect(store.saved).toEqual([[second], []]);
    expect(conversation.records).toEqual([]);
  });
});
