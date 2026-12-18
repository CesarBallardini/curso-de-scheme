// Steps of the course features, in Spanish like the features they serve.
// A "bloque" is a runnable Scheme block (EjecutorScheme.vue), counted from 1
// in page order. The pages come from the built site, served by
// `vitepress preview` (see vitest.bdd.config.ts).

import "@quickpickle/playwright/world";
import type { PlaywrightWorld } from "@quickpickle/playwright";
import type { Locator } from "playwright";
import { Given, Then, When } from "quickpickle";
import { expect } from "vitest";

// quickpickle 1.11.2 ships declarations with extensionless relative imports,
// which NodeNext resolution cannot follow: its DataTable, DocString and the
// world's `data` come out untyped. These are the parts the steps use.
interface Table {
  raw(): string[][];
}
type Text = Pick<string, "toString">;

/** The original code of each block of the open page, per scenario. */
const originals = new WeakMap<PlaywrightWorld, readonly string[]>();

/** Long enough for the first run of a page: it downloads and starts Hoot. */
const RESULT_TIMEOUT_MS = 30_000;
const BASE_PATH = "/curso-de-scheme/";
/** Longer than QuickPickle's 3 s navigation default: a solutions page is over 300 KB. */
const PAGE_TIMEOUT_MS = 30_000;

function block(world: PlaywrightWorld, index: number): Locator {
  return world.page.locator(".ejecutor-scheme").nth(index - 1);
}

function editorLines(world: PlaywrightWorld, index: number): Promise<string[]> {
  return block(world, index).locator(".cm-line").allInnerTexts();
}

/** The block's code as the editor shows it (CodeMirror draws a line per .cm-line). */
async function editorCode(world: PlaywrightWorld, index: number): Promise<string> {
  return (await editorLines(world, index)).join("\n");
}

async function resultLines(world: PlaywrightWorld, index: number): Promise<string[]> {
  return block(world, index).locator(".ejecutor-resultados .linea").allInnerTexts();
}

async function waitForLine(world: PlaywrightWorld, index: number, text: string): Promise<void> {
  await block(world, index)
    .locator(".ejecutor-resultados .linea", { hasText: text })
    .first()
    .waitFor({ state: "visible", timeout: RESULT_TIMEOUT_MS });
}

Given("que se abre la página {string}", async (world: PlaywrightWorld, path: string) => {
  await world.page.goto(new URL(BASE_PATH + path, world.baseUrl).toString(), { timeout: PAGE_TIMEOUT_MS });
  // The editors mount on the client; until then the block shows a plain <pre>.
  await world.page.locator(".ejecutor-scheme .cm-content").first().waitFor({ state: "visible" });
  const blocks = await world.page.locator(".ejecutor-scheme").count();
  const codes: string[] = [];
  for (let index = 1; index <= blocks; index++) codes.push(await editorCode(world, index));
  originals.set(world, codes);
});

When("se reemplaza el código del bloque {int} por:", async (world: PlaywrightWorld, index: number, code: Text) => {
  const content = block(world, index).locator(".cm-content");
  await content.click();
  await world.page.keyboard.press("ControlOrMeta+A");
  // insertText types the code as one input: no auto-closed brackets.
  await world.page.keyboard.insertText(code.toString());
});

// Key by key at the end of the code, as the student types: a \ arrives as a
// keystroke, and the editor's own key handling runs.
When("se teclea {string} al final del bloque {int}", async (world: PlaywrightWorld, text: string, index: number) => {
  await block(world, index).locator(".cm-content").click();
  await world.page.keyboard.press("ControlOrMeta+End");
  await world.page.keyboard.type(text);
});

When("se presiona {string} en el bloque {int}", async (world: PlaywrightWorld, button: string, index: number) => {
  await block(world, index).getByRole("button", { name: button, exact: true }).click();
});

Then("el bloque {int} muestra la línea {string}", async (world: PlaywrightWorld, index: number, text: string) => {
  await waitForLine(world, index, text);
  expect(await resultLines(world, index)).toContain(text);
});

Then("el bloque {int} muestra las líneas:", async (world: PlaywrightWorld, index: number, table: Table) => {
  const expected = table.raw().map((row) => (row[0] ?? "").trim());
  await waitForLine(world, index, expected.at(-1) ?? "");
  const lines = await resultLines(world, index);
  expect(lines).toEqual(expected);
});

Then("el bloque {int} no muestra resultados", async (world: PlaywrightWorld, index: number) => {
  expect(await block(world, index).locator(".ejecutor-resultados").count()).toBe(0);
});

Then("el bloque {int} está ejecutando", async (world: PlaywrightWorld, index: number) => {
  await block(world, index).and(world.page.locator('[data-estado="ejecutando"]')).waitFor();
});

Then("el bloque {int} está listo", async (world: PlaywrightWorld, index: number) => {
  await block(world, index).and(world.page.locator('[data-estado="listo"]')).waitFor();
});

Then("el bloque {int} tiene el botón {string}", async (world: PlaywrightWorld, index: number, button: string) => {
  expect(await block(world, index).getByRole("button", { name: button, exact: true }).count()).toBe(1);
});

Then("el bloque {int} no tiene el botón {string}", async (world: PlaywrightWorld, index: number, button: string) => {
  expect(await block(world, index).getByRole("button", { name: button, exact: true }).count()).toBe(0);
});

Then("el código del bloque {int} es el original", async (world: PlaywrightWorld, index: number) => {
  expect(await editorCode(world, index)).toBe(originals.get(world)?.[index - 1]);
});

Then("el código del bloque {int} contiene {string}", async (world: PlaywrightWorld, index: number, text: string) => {
  expect(await editorCode(world, index)).toContain(text);
});
