// What the browser did during a scenario, shown only when a step fails: the
// console messages (the page's and its workers'), uncaught errors, failed
// requests and HTTP errors, plus a screenshot of the whole page in
// tests/bdd/capturas/ (CI uploads that folder as the «capturas» artifact).
// A failing poll says only what it expected; this says why it never came.

import "@quickpickle/playwright/world";
import type { PlaywrightWorld } from "@quickpickle/playwright";
import * as quickpickle from "quickpickle";

// QuickPickle's declarations re-export its hooks and its world from paths
// without an extension ("./hooks", "./world"), which this project's module
// resolution cannot follow, so the two hooks and the part of the world's
// `info` used here are typed by hand.
type StepHook = (f: (world: PlaywrightWorld) => Promise<void>) => void;
const { AfterStep, BeforeStep } = quickpickle as unknown as { AfterStep: StepHook; BeforeStep: StepHook };

interface ScenarioInfo {
  scenario: string;
  step?: string;
  errors: unknown[];
}
const infoOf = (world: PlaywrightWorld): ScenarioInfo => (world as unknown as { info: ScenarioInfo }).info;

interface Log {
  lines: string[];
  /** How many step errors the scenario had when its log was last printed. */
  reported: number;
}

const logs = new WeakMap<PlaywrightWorld, Log>();

function attach(world: PlaywrightWorld): Log {
  const known = logs.get(world);
  if (known !== undefined) return known;
  const log: Log = { lines: [], reported: 0 };
  logs.set(world, log);
  const add = (line: string): void => {
    log.lines.push(line);
  };
  const page = world.page;
  page.on("console", (message) => {
    const where = message.location().url;
    add(`console.${message.type()}: ${message.text()}${where === "" ? "" : `  (${where})`}`);
  });
  page.on("pageerror", (error) => {
    add(`uncaught error: ${error.stack ?? error.message}`);
  });
  page.on("requestfailed", (request) => {
    add(`request failed: ${request.url()} (${request.failure()?.errorText ?? "unknown"})`);
  });
  page.on("response", (response) => {
    if (response.status() >= 400) add(`HTTP ${String(response.status())}: ${response.url()}`);
  });
  page.on("worker", (worker) => {
    add(`worker started: ${worker.url()}`);
    worker.on("close", () => {
      add(`worker closed: ${worker.url()}`);
    });
  });
  return log;
}

const fileName = (text: string): string =>
  text
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-|-$/g, "")
    .slice(0, 80);

BeforeStep((world: PlaywrightWorld) => {
  attach(world);
  return Promise.resolve();
});

AfterStep(async (world: PlaywrightWorld) => {
  const log = attach(world);
  const info = infoOf(world);
  const errors = info.errors.length;
  if (errors <= log.reported) return;
  log.reported = errors;
  const screenshot = `tests/bdd/capturas/fallo-${fileName(info.scenario)}.png`;
  let saved = screenshot;
  try {
    await world.page.screenshot({ path: screenshot, fullPage: true });
  } catch (error) {
    saved = `not taken (${error instanceof Error ? error.message : String(error)})`;
  }
  const body = log.lines.length === 0 ? "  (nothing recorded)" : log.lines.map((line) => `  ${line}`).join("\n");
  console.error(
    `\n── Browser log of «${info.scenario}», failed at «${info.step ?? "?"}» ──\n` +
      `page: ${world.page.url()}\nscreenshot: ${saved}\n${body}\n`,
  );
});
