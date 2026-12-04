// The order an answer is shown in: the order of the course. Relevance decides
// which sections and passages an answer has; the student reads them as the
// course presents them, chapter by chapter and section by section (the order
// of the site's sidebar).

import type { Answer, Location } from "./model.ts";

/** The same answer, its sections and passages in the order of the course. */
export function inCourseOrder(answer: Answer): Answer {
  const sections = [...answer.sections].sort((a, b) => a.position - b.position);
  const place = (location: Location): number => sections.findIndex((s) => s.location === location);
  const passages = [...answer.passages].sort((a, b) => place(a.location) - place(b.location));
  return { ...answer, sections, passages };
}
