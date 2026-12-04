// The pages the search box indexes: all but the solutions pages, which
// students reach from an exercise once they have tried it, and any page whose
// frontmatter says `search: false`.

import { isSolutionsPage } from "../assistant/sections.ts";

export function isSearchable(relativePath: string, frontmatter: Readonly<Record<string, unknown>> = {}): boolean {
  return frontmatter.search !== false && !isSolutionsPage(relativePath);
}
