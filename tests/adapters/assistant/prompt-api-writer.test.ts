import { describe, expect, it, vi } from "vitest";
import {
  isLanguageModelApi,
  PromptApiWriter,
  type LanguageModelApi,
  type PromptSession,
} from "../../../src/adapters/assistant/prompt-api-writer.ts";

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
