// The search keywords of the assistant: prepare the agents' inputs, collect
// their answers, and test them on blind questions. tools/assistant/README.md
// tells the whole procedure, which is repeated at the close of each chapter.
//
//   node src/adapters/cli/assistant-keywords.ts check
//   node src/adapters/cli/assistant-keywords.ts export [--only REGEX] [--all]
//   node src/adapters/cli/assistant-keywords.ts merge
//   node src/adapters/cli/assistant-keywords.ts blind [--count 60] [--seed 1] [--only REGEX] [--exclude truth.json ...]
//   node src/adapters/cli/assistant-keywords.ts evaluate DIR [--keywords FILE]
//
// The sections come from the site's own Markdown renderer (no build needed).
// The work directory, .assistant-work/ (git-ignored), holds in/NAME.txt
// (sections to describe), out/NAME.json (one answer per input file) and the
// blind sets, DIR/in.txt, DIR/truth.json and DIR/out.json.

import { existsSync, mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from "node:fs";
import { basename, join } from "node:path";
import { parseArgs } from "node:util";
import { format, resolveConfig as resolvePrettierConfig } from "prettier";
import { resolveConfig } from "vitepress";
import {
  blindSet,
  inputFiles,
  keywordState,
  mergeAnswers,
  scoreBlindSet,
  assistantIndex,
  type BlindScore,
} from "../../core/assistant/keywords.ts";
import type { Location } from "../../core/assistant/model.ts";
import { isRecordOf, isString } from "../../core/guards.ts";
import { createSearch } from "../../core/assistant/ranking.ts";
import type { Section } from "../../core/assistant/sections.ts";
import { createTokenizer } from "../../core/assistant/text.ts";
import { spanish } from "../assistant/spanish.ts";
import { KEYWORDS_PATH, readKeywords, readKeywordsFile } from "../vitepress/assistant-index.ts";
import { courseSections } from "../vitepress/course-sections.ts";

const root = process.cwd();
const work = join(root, ".assistant-work");

const { positionals, values } = parseArgs({
  allowPositionals: true,
  options: {
    only: { type: "string" },
    all: { type: "boolean", default: false },
    count: { type: "string", default: "60" },
    seed: { type: "string", default: "1" },
    exclude: { type: "string", multiple: true, default: [] },
    keywords: { type: "string" },
  },
});
const [command, setDirectory] = positionals;

const write = (path: string, text: string): void => {
  mkdirSync(join(path, ".."), { recursive: true });
  writeFileSync(path, text);
};
/** A JSON file the command reads, checked against the shape it must have. */
function readJson<T>(path: string, guard: (value: unknown) => value is T, what: string): T {
  const value: unknown = JSON.parse(readFileSync(path, "utf8"));
  if (!guard(value)) throw new Error(`${path}: not ${what}`);
  return value;
}

/** A blind set's truth.json (question id to location) or out.json (question id to question). */
const isStringMap = (value: unknown): value is Readonly<Record<string, string>> => isRecordOf(value, isString);

async function sections(): Promise<Section[]> {
  return courseSections(await resolveConfig(join(root, "docs"), "build", "production"));
}

function matching(list: readonly Section[]): Section[] {
  const only = values.only === undefined ? null : new RegExp(values.only);
  return list.filter((s) => only === null || only.test(s.location));
}

async function check(): Promise<number> {
  const state = keywordState(await sections(), readKeywords(root).sections);
  console.log(
    `${String(state.sections.size)} sections, ${String(state.outdated.length)} without current keywords, ` +
      `${String(state.orphans.length)} entries to drop`,
  );
  // Outdated keywords only weaken the search: a report, not a failure.
  return 0;
}

async function exportInputs(): Promise<number> {
  const answers = join(work, "out");
  if (existsSync(answers) && readdirSync(answers).some((f) => f.endsWith(".json"))) {
    console.error(`${answers} holds answers of an earlier export: merge them, or remove them, first`);
    return 1;
  }
  const stored = readKeywords(root).sections;
  const state = keywordState(await sections(), stored);
  const wanted = values.all
    ? [...state.sections.values()].filter((s) => (stored[s.location]?.words.length ?? 0) > 0)
    : state.outdated.map((location) => state.sections.get(location)).filter((s) => s !== undefined);
  const inputs = join(work, "in");
  rmSync(inputs, { recursive: true, force: true });
  mkdirSync(answers, { recursive: true });
  const files = inputFiles(matching(wanted));
  for (const file of files) write(join(inputs, file.name), file.text);
  console.log(
    `${String(files.reduce((n, f) => n + f.sections, 0))} sections in ${String(files.length)} files in ${inputs}`,
  );
  for (const file of files)
    console.log(`  ${file.name}: ${String(file.sections)} sections, ${String(file.text.length)} characters`);
  return 0;
}

async function merge(): Promise<number> {
  const keywordsPath = values.keywords ?? join(root, KEYWORDS_PATH);
  const stored = existsSync(keywordsPath) ? readKeywordsFile(keywordsPath).sections : {};
  const state = keywordState(await sections(), stored);
  const answersDir = join(work, "out");
  const answers = (existsSync(answersDir) ? readdirSync(answersDir) : [])
    .filter((name) => name.endsWith(".json"))
    .sort()
    .map((name) => {
      const input = join(work, "in", name.replace(/\.json$/, ".txt"));
      return {
        name,
        input: existsSync(input) ? readFileSync(input, "utf8") : null,
        json: readFileSync(join(answersDir, name), "utf8"),
      };
    });
  const merged = mergeAnswers(state, stored, answers);
  // Written as Prettier formats it, so that make lint accepts the file the author commits.
  const prettierOptions = (await resolvePrettierConfig(keywordsPath)) ?? {};
  // Indented, because Prettier keeps an object expanded when its source is.
  const json = JSON.stringify({ sections: merged.sections }, null, 2);
  write(keywordsPath, await format(json, { ...prettierOptions, filepath: keywordsPath }));
  for (const problem of merged.problems) console.error(problem);
  const missing = keywordState([...state.sections.values()], merged.sections).outdated.length;
  console.log(
    `${String(merged.added)} entries read, ${String(merged.problems.length)} problems; ` +
      `${String(missing)} of ${String(state.sections.size)} sections without keywords`,
  );
  return merged.problems.length > 0 ? 1 : 0;
}

async function blind(): Promise<number> {
  const stored = readKeywords(root).sections;
  const state = keywordState(matching(await sections()), stored);
  const exclude = new Set<Location>(
    values.exclude.flatMap((path) => Object.values(readJson(path, isStringMap, "a truth.json of a blind set"))),
  );
  const seed = Number(values.seed);
  const set = blindSet(state, stored, { count: Number(values.count), seed, exclude });
  if (set.input === undefined) {
    console.error(`only ${String(set.eligible)} eligible sections for ${values.count} questions`);
    return 1;
  }
  const target = join(work, `blind-${String(seed)}`);
  write(join(target, "in.txt"), set.input);
  write(join(target, "truth.json"), JSON.stringify(set.truth, null, 1) + "\n");
  console.log(`${String(set.eligible)} eligible sections, ${values.count} picked (seed ${String(seed)}) in ${target}`);
  return 0;
}

function line(name: string, score: BlindScore): string {
  const f = (x: number): string => x.toFixed(2);
  return `${name.padEnd(17)} recall@1 ${f(score.recallAt1)}  @3 ${f(score.recallAt3)}  @5 ${f(score.recallAt5)}  MRR ${f(score.mrr)}`;
}

async function evaluate(): Promise<number> {
  if (setDirectory === undefined) {
    console.error("evaluate needs the directory of a blind set");
    return 2;
  }
  const truth = readJson(join(setDirectory, "truth.json"), isStringMap, "a map of question ids to locations");
  const queries = readJson(join(setDirectory, "out.json"), isStringMap, "a map of question ids to questions");
  const keywords = values.keywords === undefined ? readKeywords(root) : readKeywordsFile(values.keywords);
  const { index } = assistantIndex(await sections(), keywords.sections);
  const tokenizer = createTokenizer(spanish);
  console.log(`${basename(setDirectory)}: ${String(Object.keys(truth).length)} questions`);
  for (const useKeywords of [false, true]) {
    const search = createSearch(index.chunks, tokenizer, { useKeywords });
    const rank = (question: string): Location[] => search.ask(question).sections.map((s) => s.location);
    console.log(line(useKeywords ? "with keywords" : "without keywords", scoreBlindSet(truth, queries, rank)));
  }
  return 0;
}

const commands: Readonly<Record<string, () => Promise<number>>> = {
  check,
  export: exportInputs,
  merge,
  blind,
  evaluate,
};
const run = command === undefined ? undefined : commands[command];
if (run === undefined) {
  console.error("usage: assistant-keywords.ts check | export | merge | blind | evaluate DIR");
  process.exitCode = 2;
} else {
  process.exitCode = await run();
}
