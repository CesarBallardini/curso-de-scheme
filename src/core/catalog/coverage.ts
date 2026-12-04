// The catalogue rule: every source item located in Part I appears in some
// catalogue row (or in a "fuera" table). A chapter is enforced once its
// catalogue file exists; before that its coverage is only reported.

import type { SourceItem } from "./inventory.ts";

export interface ChapterCoverage {
  readonly chapter: number;
  readonly located: number;
  readonly uncovered: readonly string[];
  readonly enforced: boolean;
}

// Chapters 1 to 6 teach; 7 to 10 are the integrating projects.
export const PART_ONE_CHAPTERS = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10] as const;

export function chapterCoverage(
  items: readonly SourceItem[],
  accounted: ReadonlySet<string>,
  catalogueChapters: ReadonlySet<number>,
): ChapterCoverage[] {
  return PART_ONE_CHAPTERS.map((chapter) => {
    const ids = [...new Set(items.filter((item) => item.chapter === chapter).map((item) => item.id))];
    return {
      chapter,
      located: ids.length,
      uncovered: ids.filter((id) => !accounted.has(id)),
      enforced: catalogueChapters.has(chapter),
    };
  });
}
