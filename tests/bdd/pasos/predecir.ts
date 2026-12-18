// Steps of the «predecir el valor» tables (PredecirValor.vue). An exercise is
// named by its id, as the page's anchor `#ejercicio-<id>`; a row by its
// question number N, whose box is labelled «Respuesta N».

import "@quickpickle/playwright/world";
import type { PlaywrightWorld } from "@quickpickle/playwright";
import type { Locator } from "playwright";
import { Given, Then, When } from "quickpickle";
import { expect } from "vitest";

const BASE_PATH = "/curso-de-scheme/";
/** Longer than QuickPickle's 3 s navigation default: a solutions page is over 300 KB. */
const PAGE_TIMEOUT_MS = 30_000;
/** Long enough for the first check of a page: it downloads and starts Hoot. */
const VERDICT_TIMEOUT_MS = 30_000;

function exercise(world: PlaywrightWorld, id: string): Locator {
  return world.page.locator(`#ejercicio-${id}`);
}

function box(world: PlaywrightWorld, id: string, n: number): Locator {
  return exercise(world, id).getByLabel(`Respuesta ${String(n)}`, { exact: true });
}

/** The table row that holds question N. */
function row(world: PlaywrightWorld, id: string, n: number): Locator {
  // `has` takes a locator relative to the row.
  return exercise(world, id).locator("tr", {
    has: world.page.getByLabel(`Respuesta ${String(n)}`, { exact: true }),
  });
}

function checkButton(world: PlaywrightWorld, id: string, n: number): Locator {
  return exercise(world, id).getByRole("button", { name: `Comprobar la respuesta ${String(n)}`, exact: true });
}

Given("que la pantalla mide {int} por {int}", async (world: PlaywrightWorld, width: number, height: number) => {
  await world.page.setViewportSize({ width, height });
});

Given("que el navegador prefiere el tema {string}", async (world: PlaywrightWorld, theme: string) => {
  await world.page.emulateMedia({ colorScheme: theme === "oscuro" ? "dark" : "light" });
});

Given("que se abre la práctica {string}", async (world: PlaywrightWorld, path: string) => {
  await world.page.goto(new URL(BASE_PATH + path, world.baseUrl).toString(), { timeout: PAGE_TIMEOUT_MS });
  await world.page.waitForLoadState("networkidle");
  // The page is interactive once Vue has hydrated it: the editors mount only then.
  if ((await world.page.locator(".ejecutor-scheme").count()) > 0) {
    await world.page.locator(".ejecutor-scheme .cm-content").first().waitFor({ state: "visible" });
  }
  await world.page.locator(".predecir-valor").first().waitFor({ state: "visible" });
});

When(
  "se escribe {string} en la respuesta {int} del ejercicio {string}",
  async (world: PlaywrightWorld, text: string, n: number, id: string) => {
    await box(world, id, n).fill(text);
  },
);

// Key by key, so that a \ arrives as a keystroke, as when the student types it.
When(
  "se teclea {string} en la respuesta {int} del ejercicio {string}",
  async (world: PlaywrightWorld, text: string, n: number, id: string) => {
    await box(world, id, n).pressSequentially(text);
  },
);

When(
  "se presiona el botón λ de la respuesta {int} del ejercicio {string}",
  async (world: PlaywrightWorld, n: number, id: string) => {
    await exercise(world, id)
      .getByRole("button", { name: `Escribir λ en la respuesta ${String(n)}`, exact: true })
      .click();
  },
);

Then(
  "la respuesta {int} del ejercicio {string} contiene {string}",
  async (world: PlaywrightWorld, n: number, id: string, text: string) => {
    await expect.poll(() => box(world, id, n).inputValue()).toBe(text);
  },
);

When(
  "se comprueba la respuesta {int} del ejercicio {string}",
  async (world: PlaywrightWorld, n: number, id: string) => {
    await checkButton(world, id, n).click();
  },
);

When(
  "se presiona Enter en la respuesta {int} del ejercicio {string}",
  async (world: PlaywrightWorld, n: number, id: string) => {
    await box(world, id, n).press("Enter");
  },
);

When(
  "se elige {string} en la respuesta {int} del ejercicio {string}",
  async (world: PlaywrightWorld, option: string, n: number, id: string) => {
    await box(world, id, n).selectOption(option);
  },
);

When(
  "se presiona {string} en la fila {int} del ejercicio {string}",
  async (world: PlaywrightWorld, button: string, n: number, id: string) => {
    await row(world, id, n).getByRole("button", { name: button }).click();
  },
);

Then(
  "la fila {int} del ejercicio {string} dice {string}",
  async (world: PlaywrightWorld, n: number, id: string, text: string) => {
    await expect
      .poll(() => row(world, id, n).locator(".predecir-veredicto").innerText(), { timeout: VERDICT_TIMEOUT_MS })
      .toContain(text);
  },
);

Then(
  "el botón para comprobar la respuesta {int} del ejercicio {string} está {string}",
  async (world: PlaywrightWorld, n: number, id: string, state: string) => {
    const button = checkButton(world, id, n);
    if (state === "deshabilitado") await expect.poll(() => button.isDisabled()).toBe(true);
    else await expect.poll(() => button.isEnabled()).toBe(true);
  },
);

Then("el ejercicio {string} cuenta {string}", async (world: PlaywrightWorld, id: string, text: string) => {
  await expect
    .poll(() => exercise(world, id).locator(".predecir-contador").innerText(), { timeout: VERDICT_TIMEOUT_MS })
    .toBe(text);
});

When(
  "se guarda una captura del ejercicio {string} en {string}",
  async (world: PlaywrightWorld, id: string, name: string) => {
    await exercise(world, id).screenshot({ path: `tests/bdd/capturas/${name}.png` });
  },
);

When("el navegador pasa al tema {string}", async (world: PlaywrightWorld, theme: string) => {
  await world.page.emulateMedia({ colorScheme: theme === "oscuro" ? "dark" : "light" });
  // VitePress follows the preference while the reader has not chosen a theme.
  await world.page.waitForFunction(
    (dark: boolean) => document.documentElement.classList.contains("dark") === dark,
    theme === "oscuro",
  );
});
