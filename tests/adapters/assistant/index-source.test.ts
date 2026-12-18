import { describe, expect, it } from "vitest";
import { fetchIndex, type Fetch } from "../../../src/adapters/assistant/index-source.ts";
import { INDEX_VERSION } from "../../../src/core/assistant/keywords.ts";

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
