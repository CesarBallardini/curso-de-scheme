// The static checkers and the Markdown plugin over the repository.

import { readdirSync, readFileSync } from "node:fs";
import MarkdownIt from "markdown-it";
import { test } from "vitest";
import { FileSystemRepository } from "../../src/adapters/fs/repository.ts";
import { createDotRenderer } from "../../src/adapters/graphviz/dot.ts";
import { courseMarkdown } from "../../src/adapters/markdown-it/course-plugin.ts";
import { checkCatalogue } from "../../src/application/check-catalogue.ts";
import { checkRules } from "../../src/application/check-rules.ts";
import { PURITY_RULES } from "../../src/core/checks/purity-rules.ts";
import { R5RS_RULES } from "../../src/core/checks/r5rs.ts";
import { measure } from "./measure.ts";

const root = new URL("../..", import.meta.url);
const repo = new FileSystemRepository(root.pathname);
const sources = { exercises: repo, examples: repo, pages: repo };
const options = { iterations: 20, time: 0, warmupIterations: 2, warmupTime: 0 };
const renderDot = await createDotRenderer();

test("purity", async ({ bench }) => {
  await measure(bench, "check-purity over the repository", () => checkRules("pureza", PURITY_RULES, sources), options);
});

test("r5rs", async ({ bench }) => {
  await measure(bench, "check-r5rs over the repository", () => checkRules("parte-1", R5RS_RULES, sources), options);
});

test("catalogue", async ({ bench }) => {
  await measure(
    bench,
    "check-catalogue over the plan",
    () => checkCatalogue({ plan: repo, pages: repo, files: repo }),
    options,
  );
});

test("markdown", async ({ bench }) => {
  // The chapter's text: its front page and one page per section.
  const chapter = new URL("docs/parte-1/capitulo-01-arranque-rapido/", root);
  const files = readdirSync(chapter).filter((name) => name === "index.md" || /^seccion-1-\d+\.md$/.test(name));
  const pages = files.map((name) => readFileSync(new URL(name, chapter), "utf8"));
  await measure(
    bench,
    "markdown-it plugin rendering chapter 1",
    () => {
      const md = new MarkdownIt();
      courseMarkdown(root.pathname, renderDot)(md);
      return pages.map((page) => md.render(page));
    },
    options,
  );
});
