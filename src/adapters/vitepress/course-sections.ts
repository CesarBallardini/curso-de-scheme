// The sections of the course as the assistant indexes them: every page the
// search box indexes too (no solutions page), rendered with the site's own
// Markdown renderer, in the order of the sidebar.

import { readFileSync } from "node:fs";
import { join } from "node:path";
import { createMarkdownRenderer, type SiteConfig } from "vitepress";
import { pageSections, type Section } from "../../core/assistant/sections.ts";
import { isSearchable } from "../../core/search/searchable.ts";
import { placeOf, servedPage, sidebarOrder, type SidebarConfig } from "../../core/site/pages.ts";

interface Env {
  path: string;
  relativePath: string;
  cleanUrls: boolean;
  frontmatter?: Record<string, unknown>;
}

export async function courseSections(site: SiteConfig): Promise<Section[]> {
  const md = await createMarkdownRenderer(site.srcDir, site.markdown, site.site.base, site.logger);
  // VitePress types the theme's configuration as any.
  const sidebar = (site.site.themeConfig as { sidebar?: SidebarConfig }).sidebar ?? [];
  const place = placeOf(sidebarOrder(sidebar));
  const pages = [...site.pages].sort().sort((a, b) => place(servedPage(a)) - place(servedPage(b)));
  const sections: Section[] = [];
  for (const relativePath of pages) {
    const path = join(site.srcDir, relativePath);
    const env: Env = { path, relativePath, cleanUrls: site.cleanUrls === true };
    const html = md.render(readFileSync(path, "utf8"), env);
    if (isSearchable(relativePath, env.frontmatter)) sections.push(...pageSections(servedPage(relativePath), html));
  }
  return sections;
}
