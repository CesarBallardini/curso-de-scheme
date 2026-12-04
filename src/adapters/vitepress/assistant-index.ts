// The assistant's index, asistente/indice.json: written into the built site
// (VitePress's buildEnd) and served by the development server, from the
// course's sections and the stored keywords (tools/assistant/keywords.json).

import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { dirname, join } from "node:path";
import type { VitePlugin } from "./vite-plugin.ts";
import type { SiteConfig } from "vitepress";
import { assistantIndex, type KeywordsFile } from "../../core/assistant/keywords.ts";
import { courseSections } from "./course-sections.ts";

export const INDEX_PATH = "asistente/indice.json";
export const KEYWORDS_PATH = "tools/assistant/keywords.json";

export function readKeywords(root: string): KeywordsFile {
  const path = join(root, KEYWORDS_PATH);
  return existsSync(path) ? (JSON.parse(readFileSync(path, "utf8")) as KeywordsFile) : { sections: {} };
}

async function indexJson(site: SiteConfig, root: string): Promise<{ json: string; chunks: number; outdated: number }> {
  const { index, outdated } = assistantIndex(await courseSections(site), readKeywords(root).sections);
  return { json: JSON.stringify(index), chunks: index.chunks.length, outdated };
}

/** VitePress's buildEnd: writes the index into the built site. */
export async function writeAssistantIndex(site: SiteConfig, root: string): Promise<void> {
  const { json, chunks, outdated } = await indexJson(site, root);
  const target = join(site.outDir, INDEX_PATH);
  mkdirSync(dirname(target), { recursive: true });
  writeFileSync(target, json);
  site.logger.info(
    `assistant index: ${String(chunks)} chunks, ${String(Math.round(json.length / 1024))} KB, ` +
      `${String(outdated)} sections with outdated keywords (make asistente-claves)`,
  );
}

/** Serves the index in `vitepress dev`, built afresh on each request. */
export function assistantIndexPlugin(root: string): VitePlugin {
  let site: SiteConfig | undefined;
  return {
    name: "curso:assistant-index",
    apply: "serve",
    configResolved(config) {
      site = (config as unknown as { vitepress?: SiteConfig }).vitepress;
    },
    configureServer(server) {
      server.middlewares.use((request, response, next) => {
        if (site === undefined || request.url?.split("?")[0] !== `${site.site.base}${INDEX_PATH}`) {
          next();
          return;
        }
        indexJson(site, root).then(
          ({ json }) => {
            response.setHeader("Content-Type", "application/json");
            response.end(json);
          },
          (error: unknown) => {
            next(error);
          },
        );
      });
    },
  };
}
