import { describe, expect, it, vi } from "vitest";
import { ExchangeState } from "../../src/adapters/assistant/exchange-state.ts";
import { fetchIndex, type Fetch } from "../../src/adapters/assistant/index-source.ts";
import {
  isLanguageModelApi,
  PromptApiWriter,
  type LanguageModelApi,
  type PromptSession,
} from "../../src/adapters/assistant/prompt-api-writer.ts";
import type { FromSearchWorker, ToSearchWorker } from "../../src/adapters/assistant/protocol.ts";
import { CONVERSATION_KEY, SessionStore } from "../../src/adapters/assistant/session-store.ts";
import { WorkerSearch, type SearchChannel, type SearchStatus } from "../../src/adapters/assistant/worker-search.ts";
import { INDEX_VERSION } from "../../src/core/assistant/keywords.ts";
import type { Answer, ExchangeRecord, Passage } from "../../src/core/assistant/model.ts";

const passage: Passage = { location: "a", title: "A", text: "a", code: false, score: 1 };
const answer: Answer = { sections: [], passages: [passage], covered: true, terms: [] };

/** A worker double: records what the page posts, and lets the test answer. */
class FakeChannel implements SearchChannel {
  readonly posted: ToSearchWorker[] = [];
  #message: (message: FromSearchWorker) => void = () => undefined;
  #error: () => void = () => undefined;
  post(message: ToSearchWorker): void {
    this.posted.push(message);
  }
  onMessage(listener: (message: FromSearchWorker) => void): void {
    this.#message = listener;
  }
  onError(listener: () => void): void {
    this.#error = listener;
  }
  send(message: FromSearchWorker): void {
    this.#message(message);
  }
  fail(): void {
    this.#error();
  }
}

function setUp(): { channel: FakeChannel; status: SearchStatus & { log: string[] }; search: WorkerSearch } {
  const channel = new FakeChannel();
  const log: string[] = [];
  const status = {
    log,
    onReady: () => log.push("ready"),
    onUnavailable: () => log.push("unavailable"),
  };
  const spawn = vi.fn(() => channel);
  return { channel, status, search: new WorkerSearch(spawn, "/indice.json", status) };
}

describe("WorkerSearch", () => {
  it("starts the worker once, with the index", () => {
    const channel = new FakeChannel();
    const spawn = vi.fn(() => channel);
    const search = new WorkerSearch(spawn, "/indice.json", { onReady: vi.fn(), onUnavailable: vi.fn() });
    search.start();
    search.start();
    expect(spawn).toHaveBeenCalledTimes(1);
    expect(channel.posted).toEqual([{ type: "init", indexUrl: "/indice.json" }]);
  });

  it("asks the worker and resolves each question with its own answer", async () => {
    const { channel, status, search } = setUp();
    const first = search.ask("¿uno?");
    const second = search.ask("¿dos?");
    expect(channel.posted.slice(1)).toEqual([
      { type: "ask", id: 0, question: "¿uno?" },
      { type: "ask", id: 1, question: "¿dos?" },
    ]);
    channel.send({ type: "ready" });
    channel.send({ type: "answer", id: 1, answer: { ...answer, covered: false } });
    channel.send({ type: "error", id: 0, message: "roto" });
    channel.send({ type: "answer", id: 7, answer });
    await expect(second).resolves.toEqual({ ...answer, covered: false });
    await expect(first).rejects.toThrow("roto");
    expect(status.log).toEqual(["ready"]);
  });

  it("fails every pending question, and every later one, when the course cannot be loaded", async () => {
    const { channel, status, search } = setUp();
    const pending = search.ask("¿uno?");
    channel.send({ type: "error", message: "404" });
    await expect(pending).rejects.toThrow("404");
    await expect(search.ask("¿dos?")).rejects.toThrow("the course could not be loaded");
    expect(status.log).toEqual(["unavailable"]);
  });

  it("fails when the worker's script fails", async () => {
    const { channel, status, search } = setUp();
    const pending = search.ask("¿uno?");
    channel.fail();
    await expect(pending).rejects.toThrow("the search worker failed");
    expect(status.log).toEqual(["unavailable"]);
  });
});

describe("fetchIndex", () => {
  const fetcher =
    (ok: boolean, body: unknown): Fetch =>
    () =>
      Promise.resolve({ ok, status: ok ? 200 : 404, json: () => Promise.resolve(body) });

  it("gives the chunks of an index of this version", async () => {
    const chunks = [{ location: "", title: "T", text: "x" }];
    await expect(fetchIndex("/i.json", fetcher(true, { version: INDEX_VERSION, chunks }))).resolves.toEqual(chunks);
  });

  it("refuses a missing index and one of another version", async () => {
    await expect(fetchIndex("/i.json", fetcher(false, null))).rejects.toThrow("/i.json: 404");
    await expect(fetchIndex("/i.json", fetcher(true, { version: 99, chunks: [] }))).rejects.toThrow(
      `index version 99, expected ${String(INDEX_VERSION)}`,
    );
  });
  it("refuses an index of this version whose chunks lack their fields, or that is not an object", async () => {
    const bad = { version: INDEX_VERSION, chunks: [{ location: "", title: "T" }] };
    await expect(fetchIndex("/i.json", fetcher(true, bad))).rejects.toThrow("/i.json: not an index of the course");
    await expect(fetchIndex("/i.json", fetcher(true, "<html>"))).rejects.toThrow(
      `index version undefined, expected ${String(INDEX_VERSION)}`,
    );
  });
});

describe("isLanguageModelApi", () => {
  it("accepts a function with both methods, as Chrome's class is, and a plain object with them", () => {
    // Chrome's window.LanguageModel is a class: a function with static methods.
    const LanguageModel = Object.assign(() => undefined, { availability: vi.fn(), create: vi.fn() });
    expect(isLanguageModelApi(LanguageModel)).toBe(true);
    expect(isLanguageModelApi({ availability: vi.fn(), create: vi.fn() })).toBe(true);
  });

  it("refuses anything else", () => {
    expect(isLanguageModelApi(undefined)).toBe(false);
    expect(isLanguageModelApi(null)).toBe(false);
    expect(isLanguageModelApi("LanguageModel")).toBe(false);
    expect(isLanguageModelApi({ availability: vi.fn() })).toBe(false);
    expect(isLanguageModelApi({ availability: vi.fn(), create: "x" })).toBe(false);
  });
});

describe("PromptApiWriter", () => {
  const stream = (pieces: string[]): ReadableStream<string> =>
    new ReadableStream({
      start(controller) {
        for (const piece of pieces) controller.enqueue(piece);
        controller.close();
      },
    });

  function api(availability: string | Error, pieces: string[] | Error = []) {
    const promptStreaming = vi.fn<(prompt: string) => ReadableStream<string>>(() => {
      if (pieces instanceof Error) throw pieces;
      return stream(pieces);
    });
    const session: PromptSession & { destroyed: boolean } = {
      destroyed: false,
      promptStreaming,
      destroy() {
        this.destroyed = true;
      },
    };
    const checkAvailability = vi.fn<(options: object) => Promise<string>>(() =>
      availability instanceof Error ? Promise.reject(availability) : Promise.resolve(availability),
    );
    const create = vi.fn<(options: object) => Promise<PromptSession>>(() => Promise.resolve(session));
    const languageModel: LanguageModelApi = { availability: checkAvailability, create };
    return { session, languageModel, promptStreaming, checkAvailability, create };
  }

  it("is available only when the model is already on the device", async () => {
    expect(await new PromptApiWriter(undefined).isAvailable()).toBe(false);
    expect(await new PromptApiWriter(api("available").languageModel).isAvailable()).toBe(true);
    expect(await new PromptApiWriter(api("downloadable").languageModel).isAvailable()).toBe(false);
    expect(await new PromptApiWriter(api(new Error("x")).languageModel).isAvailable()).toBe(false);
  });

  it("asks for Spanish and streams the text as it grows, then closes the session", async () => {
    const { session, languageModel, promptStreaming, checkAvailability, create } = api("available", [
      "Se ",
      "usa ",
      "cons [1].",
    ]);
    const seen: string[] = [];
    const text = await new PromptApiWriter(languageModel).write({ instructions: "I", prompt: "P" }, (t) =>
      seen.push(t),
    );
    expect(text).toBe("Se usa cons [1].");
    expect(seen).toEqual(["Se ", "Se usa ", "Se usa cons [1]."]);
    expect(create).toHaveBeenCalledWith({
      expectedInputs: [{ type: "text", languages: ["es"] }],
      expectedOutputs: [{ type: "text", languages: ["es"] }],
      initialPrompts: [{ role: "system", content: "I" }],
    });
    expect(checkAvailability).not.toHaveBeenCalled();
    expect(promptStreaming).toHaveBeenCalledWith("P");
    expect(session.destroyed).toBe(true);
  });

  it("closes the session when the model fails, and refuses to write without the API", async () => {
    const { session, languageModel } = api("available", new Error("modelo"));
    await expect(new PromptApiWriter(languageModel).write({ instructions: "", prompt: "" }, vi.fn())).rejects.toThrow(
      "modelo",
    );
    expect(session.destroyed).toBe(true);
    await expect(new PromptApiWriter(undefined).write({ instructions: "", prompt: "" }, vi.fn())).rejects.toThrow(
      "no Prompt API",
    );
  });
});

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
