// The site's search box, tuned for the course: VitePress's local search
// (MiniSearch) reading Spanish without accents, without the solutions pages,
// and listing its results in the order of the course.
//
// VitePress sorts the results by relevance and has no option for another
// order, so searchOrderPlugin patches its search box (VPLocalSearchBox.vue)
// while the site is bundled: the 16 most relevant results are passed through
// src/core/search/course-order.ts before they are shown. The patch is
// guarded: if a VitePress upgrade changes the line it rewrites, the build
// stops and says so.

import { fileURLToPath } from "node:url";
import type { VitePlugin } from "./vite-plugin.ts";
import type { DefaultTheme } from "vitepress";
import { isSearchable } from "../../core/search/searchable.ts";
import { indexTerm, queryTerm } from "../../core/search/terms.ts";

type LocalSearch = NonNullable<DefaultTheme.LocalSearchOptions>;

/** The options of the local search that tune it for the course (translations aside). */
export function courseSearchOptions(): Pick<LocalSearch, "miniSearch" | "_render"> {
  return {
    miniSearch: {
      // Functions VitePress sends to the browser as their source text: terms.ts keeps them self-contained.
      options: { processTerm: indexTerm },
      searchOptions: { processTerm: queryTerm },
    },
    _render(src, env, md) {
      const html = md.render(src, env);
      return isSearchable(env.relativePath, env.frontmatter) ? html : "";
    },
  };
}

const COURSE_ORDER_MODULE = "virtual:curso/orden-de-busqueda";
const RESULTS = /results\.value = index\s*\.search\(filterTextValue\)\s*\.slice\(0, 16\)/;
const SCRIPT = '<script lang="ts" setup>';

/** The search box's source with its results put in the order of the course; throws if VitePress changed it. */
export function patchSearchBox(source: string): string {
  if (!RESULTS.test(source) || !source.includes(SCRIPT)) {
    throw new Error(
      "VPLocalSearchBox.vue no longer has the line searchOrderPlugin rewrites: " +
        "check src/adapters/vitepress/search.ts against the new VitePress",
    );
  }
  return source
    .replace(SCRIPT, `${SCRIPT}\nimport { inCourseOrder as __enOrdenDelCurso } from "${COURSE_ORDER_MODULE}"`)
    .replace(
      RESULTS,
      "results.value = __enOrdenDelCurso(index.search(filterTextValue).slice(0, 16), " +
        "theme.value.sidebar ?? [], vitePressData.site.value.base)",
    );
}

export function searchOrderPlugin(): VitePlugin {
  const courseOrder = fileURLToPath(new URL("../../core/search/course-order.ts", import.meta.url));
  return {
    name: "curso:search-order",
    enforce: "pre",
    resolveId(id) {
      return id === COURSE_ORDER_MODULE ? courseOrder : null;
    },
    transform(code, id) {
      return id.endsWith("/VPLocalSearchBox.vue") ? patchSearchBox(code) : null;
    },
  };
}
