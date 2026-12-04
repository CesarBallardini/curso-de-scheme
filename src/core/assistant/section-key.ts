// Two locations are the same section when they are on pages of the same
// directory (a chapter: its index page, its practica and soluciones pages)
// and have the same heading slug, ignoring the section number in front
// (`_1-1-`) and the `-N` the site adds to a repeated heading.

import type { Location } from "./model.ts";

/** The directory of a location's page: `parte-1/capitulo-01-arranque-rapido/`, or '' at the root. */
export function directoryOf(location: Location): string {
  const page = location.split("#")[0] ?? "";
  return page.slice(0, page.lastIndexOf("/") + 1);
}

export function sectionKey(location: Location): string {
  const fragment = location.split("#")[1] ?? "";
  const slug = fragment.replace(/^_?\d+(?:-\d+)*-/, "").replace(/-\d+$/, "");
  return slug === "" ? location : `${directoryOf(location)}#${slug}`;
}

export function sameSection(a: Location, b: Location): boolean {
  return a === b || sectionKey(a) === sectionKey(b);
}
