<script setup lang="ts">
// «Preguntar al curso»: a button at the bottom right of every page and the
// dialog where questions are asked. The panel draws the exchanges; the use
// cases, the search in a Web Worker and the browser's model come from
// src/adapters/assistant/browser.ts, loaded the first time the panel opens.
// The theme's Layout keeps this component across page changes, so the
// conversation outlives navigation; sessionStorage keeps it across reloads.

import { withBase } from "vitepress";
import { nextTick, reactive, ref, toRaw } from "vue";
import type { Location, Passage, Segment } from "../../../src/core/assistant/model.ts";
import type { CourseAssistant } from "../../../src/adapters/assistant/browser.ts";
import { ExchangeState } from "../../../src/adapters/assistant/exchange-state.ts";

const NAME = "Preguntar al curso";
const NOT_COVERED = "El curso no parece tratar esta pregunta. Las secciones más cercanas son:";
const NOTHING_FOUND =
  "No se encontró ninguna sección del curso para esta pregunta. Puede ayudar escribirla con otras palabras.";
const WRITTEN_NOTE = "Texto generado por el modelo del navegador; puede equivocarse. La sección enlazada es la fuente.";

const dialog = ref<HTMLDialogElement | null>(null);
const input = ref<HTMLInputElement | null>(null);
const question = ref("");
const status = ref<"cargando" | "listo" | "no-disponible">("cargando");
const exchanges = ref<ExchangeState[]>([]);
let assistant: CourseAssistant | null = null;

async function open(): Promise<void> {
  if (assistant === null) {
    const { createCourseAssistant } = await import("../../../src/adapters/assistant/browser.ts");
    assistant = createCourseAssistant(withBase("/"), {
      onReady: () => {
        status.value = "listo";
      },
      onUnavailable: () => {
        status.value = "no-disponible";
      },
    });
    assistant.search.start();
    exchanges.value = assistant.conversation.records.map((record) => reactive(ExchangeState.restored(record)));
  }
  dialog.value?.showModal();
  input.value?.focus();
}

async function ask(): Promise<void> {
  const text = question.value.trim();
  if (text === "" || assistant === null) return;
  question.value = "";
  const exchange: ExchangeState = reactive(new ExchangeState(text));
  exchanges.value.push(exchange);
  await nextTick();
  exchange.record = await assistant.askQuestion.ask(text, exchange);
}

function remove(exchange: ExchangeState): void {
  if (exchange.record !== null) assistant?.forgetQuestions.one(toRaw(exchange.record));
  exchanges.value = exchanges.value.filter((e) => e !== exchange);
  input.value?.focus();
}

function clear(): void {
  assistant?.forgetQuestions.all();
  exchanges.value = [];
  input.value?.focus();
}

/** A click on the backdrop or on a link closes the panel; the link then does its navigation. */
function clicked(event: MouseEvent): void {
  const target = event.target as Element | null;
  if (target === dialog.value || target?.closest("a") != null) dialog.value?.close();
}

function link(location: Location): string {
  return withBase(`/${location}`);
}

function segments(passage: Passage): readonly Segment[] {
  return passage.segments ?? [[passage.text, false]];
}

function citedLocation(passages: readonly Passage[], citation: number): string {
  return link(passages[citation - 1]?.location ?? "");
}
</script>

<template>
  <button type="button" class="asistente-lanzador" @click="open">{{ NAME }}</button>
  <dialog ref="dialog" class="asistente-dialogo" aria-labelledby="asistente-titulo" @click="clicked">
    <header>
      <h2 id="asistente-titulo">{{ NAME }}</h2>
      <button type="button" @click="clear">Borrar la conversación</button>
      <button type="button" @click="dialog?.close()">Cerrar</button>
    </header>
    <p v-if="status !== 'listo'" class="asistente-estado" role="status">
      {{
        status === "cargando"
          ? "Cargando el curso…"
          : "No se pudo cargar el curso. Recargar la página puede resolverlo."
      }}
    </p>
    <div class="asistente-conversacion" role="log" aria-label="Conversación" aria-live="polite">
      <article v-for="(exchange, i) in exchanges" :key="i">
        <p class="asistente-pregunta">
          {{ exchange.question }}
          <button v-if="exchange.record !== null" type="button" class="asistente-quitar" @click="remove(exchange)">
            Quitar
          </button>
        </p>
        <section v-if="exchange.writing !== null" class="asistente-escrita" aria-label="Respuesta escrita">
          <p>
            <template v-for="(part, j) in exchange.writing.parts" :key="j">
              <a v-if="part.citation !== undefined" :href="citedLocation(exchange.writing.passages, part.citation)">{{
                part.text
              }}</a>
              <template v-else>{{ part.text }}</template>
            </template>
          </p>
          <p class="asistente-nota">{{ WRITTEN_NOTE }}</p>
        </section>
        <p v-if="exchange.phase === 'buscando'" class="asistente-espera">Buscando…</p>
        <p v-else-if="exchange.phase === 'fallida'">No se pudo responder esta pregunta.</p>
        <template v-else-if="exchange.answer !== null">
          <p v-if="exchange.answer.sections.length === 0">{{ NOTHING_FOUND }}</p>
          <template v-else>
            <p v-if="!exchange.answer.covered">{{ NOT_COVERED }}</p>
            <ul aria-label="Dónde leerlo">
              <li v-for="section in exchange.answer.sections" :key="section.location">
                <a :href="link(section.location)">{{ section.title || section.location }}</a>
              </li>
            </ul>
            <blockquote v-for="passage in exchange.answer.passages" :key="passage.location">
              <pre
                v-if="passage.code"
              ><code><template v-for="(segment, k) in segments(passage)" :key="k"><mark v-if="segment[1]">{{ segment[0] }}</mark><template v-else>{{ segment[0] }}</template></template></code></pre>
              <p v-else>
                <template v-for="(segment, k) in segments(passage)" :key="k">
                  <mark v-if="segment[1]">{{ segment[0] }}</mark>
                  <template v-else>{{ segment[0] }}</template>
                </template>
              </p>
              <footer>
                <a :href="link(passage.location)">Leer «{{ passage.title }}»</a>
              </footer>
            </blockquote>
          </template>
        </template>
      </article>
    </div>
    <form @submit.prevent="ask">
      <label for="asistente-pregunta">Pregunta</label>
      <input id="asistente-pregunta" ref="input" v-model="question" type="text" autocomplete="off" />
      <button type="submit">Preguntar</button>
    </form>
  </dialog>
</template>
