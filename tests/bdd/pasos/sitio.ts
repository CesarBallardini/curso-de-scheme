// Steps of the site's features: the column buttons, the search box, the
// assistant, the diagrams and the course's font. Pages may have no runnable
// block, so these steps wait for the page itself, not for an editor.

import "@quickpickle/playwright/world";
import type { PlaywrightWorld } from "@quickpickle/playwright";
import type { Request } from "playwright";
import { Given, Then, When } from "quickpickle";
import { expect } from "vitest";

const BASE_PATH = "/curso-de-scheme/";
const SIDEBAR = ".VPSidebar";
const OUTLINE = ".VPDoc .aside";
/** Longer than QuickPickle's 3 s navigation default: Mermaid and the full font are large. */
const PAGE_TIMEOUT_MS = 30_000;

/** The requests of each scenario's page, from the moment a step starts recording them. */
const requests = new WeakMap<PlaywrightWorld, Request[]>();

function recorded(world: PlaywrightWorld): Request[] {
  let list = requests.get(world);
  if (list === undefined) {
    list = [];
    const target = list;
    requests.set(world, target);
    world.page.on("request", (request) => target.push(request));
  }
  return list;
}

const fileName = (request: Request): string => new URL(request.url()).pathname.split("/").at(-1) ?? "";

async function open(world: PlaywrightWorld, path: string): Promise<void> {
  // A page with diagrams loads Mermaid after the page itself: wait for the network to go quiet.
  await world.page.goto(new URL(BASE_PATH + path, world.baseUrl).toString(), { timeout: PAGE_TIMEOUT_MS });
  await world.page.waitForLoadState("networkidle", { timeout: PAGE_TIMEOUT_MS });
  await world.page.evaluate(() => document.fonts.ready.then(() => undefined));
}

Given("que se registran los pedidos del navegador", (world: PlaywrightWorld) => {
  recorded(world);
});

Given(
  "que el navegador tiene un modelo de lenguaje integrado que responde {string}",
  async (world: PlaywrightWorld, text: string) => {
    // A stand-in for Chrome's Prompt API (window.LanguageModel), with the model already on the device.
    await world.page.addInitScript((reply: string) => {
      Object.assign(window, {
        LanguageModel: {
          availability: () => Promise.resolve("available"),
          create: () =>
            Promise.resolve({
              promptStreaming: () =>
                new ReadableStream<string>({
                  start(controller) {
                    controller.enqueue(reply);
                    controller.close();
                  },
                }),
              destroy: () => undefined,
            }),
        },
      });
    }, text);
  },
);

Given("que se abre la página del sitio {string}", async (world: PlaywrightWorld, path: string) => {
  await open(world, path);
});

When("se abre la página del sitio {string}", async (world: PlaywrightWorld, path: string) => {
  await open(world, path);
});

When("se presiona el botón {string}", async (world: PlaywrightWorld, name: string) => {
  await world.page.getByRole("button", { name, exact: true }).click();
});

Then("se ve la barra lateral", async (world: PlaywrightWorld) => {
  await expect.poll(() => world.page.locator(SIDEBAR).isVisible()).toBe(true);
});

Then("no se ve la barra lateral", async (world: PlaywrightWorld) => {
  await expect.poll(() => world.page.locator(SIDEBAR).isVisible()).toBe(false);
});

Then("se ve el índice de la página", async (world: PlaywrightWorld) => {
  await expect.poll(() => world.page.locator(OUTLINE).isVisible()).toBe(true);
});

Then("no se ve el índice de la página", async (world: PlaywrightWorld) => {
  await expect.poll(() => world.page.locator(OUTLINE).isVisible()).toBe(false);
});

Then("el botón {string} está en la barra de navegación", async (world: PlaywrightWorld, name: string) => {
  await expect
    .poll(() => world.page.locator(".VPNavBar").getByRole("button", { name, exact: true }).isVisible())
    .toBe(true);
});

Then("el botón {string} está presionado", async (world: PlaywrightWorld, name: string) => {
  expect(await world.page.getByRole("button", { name, exact: true }).getAttribute("aria-pressed")).toBe("true");
});

Then("el botón {string} no está presionado", async (world: PlaywrightWorld, name: string) => {
  expect(await world.page.getByRole("button", { name, exact: true }).getAttribute("aria-pressed")).toBe("false");
});

Then("el texto ocupa más de {int} píxeles de ancho", async (world: PlaywrightWorld, width: number) => {
  const box = await world.page.locator(".VPDoc .content-container").boundingBox();
  expect(box?.width ?? 0).toBeGreaterThan(width);
});

// The search box.

When("se busca {string}", async (world: PlaywrightWorld, query: string) => {
  await world.page.locator(".DocSearch-Button").click();
  await world.page.locator("#localsearch-input").fill(query);
  // The box searches as the text is typed, after a short pause.
  await world.page.waitForTimeout(500);
});

/** The pages of the results, in the order shown, relative to the site's base. */
async function resultPages(world: PlaywrightWorld): Promise<string[]> {
  const hrefs = await world.page
    .locator(".VPLocalSearchBox .results a.result")
    .evaluateAll((links) => links.map((a) => a.getAttribute("href") ?? ""));
  return hrefs.map((href) => (href.split("#")[0] ?? "").replace(BASE_PATH, ""));
}

Then("un resultado se titula {string}", async (world: PlaywrightWorld, title: string) => {
  await expect
    .poll(() =>
      world.page
        .locator(".VPLocalSearchBox .results a.result")
        .evaluateAll((links) => links.map((a) => a.getAttribute("aria-label") ?? "")),
    )
    .toContainEqual(expect.stringContaining(title));
});

Then("hay al menos {int} resultados", async (world: PlaywrightWorld, count: number) => {
  await expect.poll(async () => (await resultPages(world)).length).toBeGreaterThanOrEqual(count);
});

Then("ningún resultado es una página de soluciones", async (world: PlaywrightWorld) => {
  expect((await resultPages(world)).filter((page) => /(^|\/)soluciones[^/]*$/.test(page))).toEqual([]);
});

Then("los resultados están en el orden de la barra lateral", async (world: PlaywrightWorld) => {
  const order = (
    await world.page.locator(`${SIDEBAR} a.link`).evaluateAll((links) => links.map((a) => a.getAttribute("href") ?? ""))
  ).map((href) => href.replace(BASE_PATH, "").replace(/\.html$/, ""));
  const place = (page: string): number => {
    const i = order.indexOf(page.replace(/\.html$/, ""));
    return i < 0 ? order.length : i;
  };
  const places = (await resultPages(world)).map(place);
  expect(places).toEqual([...places].sort((a, b) => a - b));
});

// The assistant.

/** The chunk the panel imports on its first opening (src/adapters/assistant/browser.ts), as Vite names it. */
const ASSISTANT_CHUNK = /\/assets\/chunks\/browser\.[\w-]+\.js$/;

Given("que el navegador no puede descargar el código del asistente", async (world: PlaywrightWorld) => {
  // As when a new deploy has replaced the chunk the page asks for, or the network drops.
  await world.page.route(ASSISTANT_CHUNK, (route) => route.abort());
});

Then("el panel dice {string}", async (world: PlaywrightWorld, text: string) => {
  const panel = world.page.getByRole("dialog", { name: "Preguntar al curso" });
  await expect.poll(() => panel.isVisible()).toBe(true);
  await expect.poll(() => panel.getByRole("status").innerText()).toBe(text);
});

When("se pregunta al curso {string}", async (world: PlaywrightWorld, question: string) => {
  await world.page.getByRole("button", { name: "Preguntar al curso", exact: true }).click();
  await world.page.locator("#asistente-pregunta").fill(question);
  await world.page.getByRole("button", { name: "Preguntar", exact: true }).click();
});

const lastExchange = (world: PlaywrightWorld) => world.page.locator(".asistente-conversacion article").last();

Then("la respuesta enlaza la sección {string}", async (world: PlaywrightWorld, title: string) => {
  const links = lastExchange(world).getByRole("list", { name: "Dónde leerlo" }).getByRole("link");
  await expect.poll(() => links.allInnerTexts()).toContain(title);
});

Then("ninguna sección de la respuesta es de soluciones", async (world: PlaywrightWorld) => {
  const hrefs = await lastExchange(world)
    .locator("a")
    .evaluateAll((links) => links.map((a) => a.getAttribute("href") ?? ""));
  expect(hrefs.length).toBeGreaterThan(0);
  expect(hrefs.filter((href) => href.includes("soluciones"))).toEqual([]);
});

Then("la respuesta resalta {string}", async (world: PlaywrightWorld, word: string) => {
  await expect.poll(() => lastExchange(world).locator("blockquote mark").allInnerTexts()).toContain(word);
});

Then("la respuesta escrita dice {string}", async (world: PlaywrightWorld, text: string) => {
  const written = lastExchange(world).getByRole("region", { name: "Respuesta escrita" });
  await expect.poll(() => written.innerText()).toContain(text);
});

// Which passage ranks first depends on the course text, so the citation is
// compared with the passage it numbers, not with a fixed section.
Then(
  "la cita {string} enlaza el fragmento {int} de la respuesta",
  async (world: PlaywrightWorld, citation: string, position: number) => {
    const written = lastExchange(world).getByRole("region", { name: "Respuesta escrita" });
    const href = await written.getByRole("link", { name: citation, exact: true }).getAttribute("href");
    const passage = lastExchange(world)
      .locator("blockquote footer a")
      .nth(position - 1);
    expect(href).not.toBeNull();
    expect(href).toBe(await passage.getAttribute("href"));
  },
);

// Diagrams and fonts.

Then("los diagramas de Mermaid están dibujados", async (world: PlaywrightWorld) => {
  const figures = world.page.locator(".diagrama-mermaid");
  expect(await figures.count()).toBeGreaterThan(0);
  await expect
    .poll(() => figures.evaluateAll((all) => all.every((f) => f.getAttribute("data-estado") === "dibujado")))
    .toBe(true);
  expect(await world.page.locator(".diagrama-mermaid svg").count()).toBe(await figures.count());
  expect(await world.page.locator(".diagrama-error").count()).toBe(0);
});

Then("cada etiqueta de Mermaid cabe en su caja", async (world: PlaywrightWorld) => {
  // A label taller or wider than the box Mermaid measured for it is cut.
  const overflowing = await world.page.locator(".diagrama-mermaid svg foreignObject").evaluateAll((boxes) =>
    boxes
      .map((box) => {
        const label = box.firstElementChild?.getBoundingClientRect();
        const room = box.getBoundingClientRect();
        const fits = label === undefined || (label.height <= room.height + 1 && label.width <= room.width + 1);
        return fits ? "" : box.textContent.trim();
      })
      .filter((text) => text !== ""),
  );
  expect(overflowing).toEqual([]);
});

Then("una etiqueta de un diagrama de Mermaid es una fórmula", async (world: PlaywrightWorld) => {
  expect(await world.page.locator(".diagrama-mermaid svg .katex, .diagrama-mermaid svg math").count()).toBeGreaterThan(
    0,
  );
});

Then(
  "el diagrama de cajas {int} tiene {int} flechas y {int} tierras",
  async (world: PlaywrightWorld, index: number, arrows: number, grounds: number) => {
    const svg = world.page.locator(".diagrama-dot svg").nth(index - 1);
    expect(await svg.locator("g.edge").count()).toBe(arrows + grounds);
    expect(await svg.locator("g.node text", { hasText: "⏚" }).count()).toBe(grounds);
  },
);

Then("ningún pedido salió del sitio", (world: PlaywrightWorld) => {
  const outside = recorded(world)
    .map((r) => new URL(r.url()))
    .filter((url) => url.protocol !== "data:" && url.protocol !== "blob:" && url.hostname !== "localhost");
  expect(outside.map((url) => url.href)).toEqual([]);
});

Then("el navegador descargó la fuente {string}", (world: PlaywrightWorld, file: string) => {
  expect(recorded(world).map(fileName)).toContain(file);
});

Then("el navegador no descargó la fuente {string}", (world: PlaywrightWorld, file: string) => {
  expect(recorded(world).map(fileName)).not.toContain(file);
});

Then("la fuente JuliaMono dibuja {string}", async (world: PlaywrightWorld, text: string) => {
  const ready = await world.page.evaluate(
    (t) =>
      document.fonts
        .load('14px "JuliaMono"', t)
        .then((faces) => faces.length > 0 && document.fonts.check('14px "JuliaMono"', t)),
    text,
  );
  expect(ready).toBe(true);
});

When(
  "se guarda una captura de {string} en {string}",
  async (world: PlaywrightWorld, selector: string, name: string) => {
    const element = world.page.locator(selector);
    await element.scrollIntoViewIfNeeded();
    await element.screenshot({ path: `tests/bdd/capturas/${name}.png` });
  },
);
