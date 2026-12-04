// The site's search box lists its results in the order of the course:
// relevance picks the results, the sidebar orders them, so chapter 1 comes
// before chapter 2. Results of the same page keep their order of relevance.

import { pageKey, placeOf, sidebarOrder, type SidebarConfig } from "../site/pages.ts";

/** A search result: its id is the page's URL path with the section's anchor. */
export interface SearchHit {
  readonly id: string;
}

/** The same results, sorted by the place of their page in the sidebar (a stable sort). */
export function inCourseOrder<T extends SearchHit>(results: readonly T[], sidebar: SidebarConfig, base: string): T[] {
  const place = placeOf(sidebarOrder(sidebar));
  return [...results].sort((a, b) => place(pageKey(a.id, base)) - place(pageKey(b.id, base)));
}
