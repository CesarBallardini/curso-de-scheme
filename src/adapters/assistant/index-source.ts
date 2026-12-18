// Downloads the assistant's index, asistente/indice.json, which the site's
// build writes (src/adapters/vitepress/assistant-index.ts).

import { INDEX_VERSION } from "../../core/assistant/keywords.ts";
import type { Chunk } from "../../core/assistant/model.ts";
import { indexVersion, isAssistantIndex } from "../../core/assistant/validation.ts";

export type Fetch = (url: string) => Promise<Pick<Response, "ok" | "status" | "json">>;

/** The chunks, in the order of the course; an index of another version, or of another shape, is refused. */
export async function fetchIndex(url: string, fetcher: Fetch): Promise<readonly Chunk[]> {
  const response = await fetcher(url);
  if (!response.ok) throw new Error(`${url}: ${String(response.status)}`);
  const index: unknown = await response.json();
  const version = indexVersion(index);
  if (version !== INDEX_VERSION) {
    throw new Error(`index version ${String(version)}, expected ${String(INDEX_VERSION)}`);
  }
  if (!isAssistantIndex(index)) throw new Error(`${url}: not an index of the course`);
  return index.chunks;
}
