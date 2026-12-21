<script setup lang="ts">
// A runnable Scheme block: an editor, the Ejecutar / Verificar / Detener /
// Restaurar buttons and the results. It talks to Scheme only through the
// evaluator port the theme provides; what the student reads comes from the
// core's Spanish messages. A block built on it (EjecutorTerminos.vue) adds
// buttons after Ejecutar through the `botones` slot, which can write into the
// editor, and editor extensions through `extensiones`.

import type { Extension } from "@codemirror/state";
import { inject, onBeforeUnmount, onMounted, ref, shallowRef, useTemplateRef } from "vue";
import { verifyExercise } from "../../../application/verify-exercise.ts";
import { evaluationLines, verificationLines, type Line } from "../../../core/results/messages.ts";
import type { EditorHandle } from "./editor.ts";
import { evaluatorKey, type PageEvaluator } from "./evaluator-key.ts";

const props = defineProps<{
  /** The code, URI-encoded (see src/adapters/markdown-it/editor-tag.ts). */
  codigo: string;
  /** The hidden tests, URI-encoded; only exercises have them (EjecutorTerminos passes its own, maybe undefined). */
  pruebas?: string | undefined;
  /** Loads extensions for the editor, on the client only, as the editor mounts. */
  extensiones?: () => Promise<readonly Extension[]>;
}>();

defineSlots<{
  /** Buttons after Ejecutar; `insertar` writes text over the editor's selection. */
  botones?(props: { insertar: (text: string) => void; listo: boolean }): unknown;
}>();

const original = decodeURIComponent(props.codigo);
const tests = props.pruebas === undefined ? null : decodeURIComponent(props.pruebas);
const evaluator = inject(evaluatorKey, null);
const host = useTemplateRef<HTMLElement>("host");
const editor = shallowRef<EditorHandle | null>(null);
const lines = ref<readonly Line[]>([]);
const running = ref(false);
const status = ref("");

let firstRun = true;

async function perform(action: (scheme: PageEvaluator, code: string) => Promise<readonly Line[]>): Promise<void> {
  if (evaluator === null || running.value) return;
  running.value = true;
  status.value = firstRun ? "Cargando Scheme y ejecutando…" : "Ejecutando…";
  lines.value = [];
  try {
    lines.value = await action(evaluator, editor.value?.code() ?? original);
    firstRun = false;
  } finally {
    running.value = false;
    status.value = "";
  }
}

function ejecutar(): void {
  void perform(async (scheme, code) => {
    const result = evaluationLines(await scheme.evaluate(code));
    return result.length > 0 ? result : [{ kind: "summary", text: "Listo: no hay valores para mostrar." }];
  });
}

function verificar(): void {
  void perform(async (scheme, code) => verificationLines(await verifyExercise(scheme, code, tests ?? "")));
}

function detener(): void {
  evaluator?.stop();
}

function insertar(text: string): void {
  editor.value?.insert(text);
}

function restaurar(): void {
  editor.value?.setCode(original);
  lines.value = [];
}

onMounted(async () => {
  const [{ createEditor }, extensions] = await Promise.all([import("./editor.ts"), props.extensiones?.() ?? []]);
  if (host.value !== null) editor.value = createEditor(host.value, original, ejecutar, extensions);
});

onBeforeUnmount(() => {
  editor.value?.destroy();
});
</script>

<template>
  <div class="ejecutor-scheme" :data-estado="running ? 'ejecutando' : 'listo'">
    <pre v-if="editor === null" class="ejecutor-respaldo"><code>{{ original }}</code></pre>
    <div v-show="editor !== null" ref="host" class="ejecutor-editor" />
    <div class="ejecutor-botones">
      <button type="button" class="ejecutor-ejecutar" :disabled="running" @click="ejecutar">Ejecutar</button>
      <slot name="botones" :insertar="insertar" :listo="editor !== null" />
      <button v-if="tests !== null" type="button" class="ejecutor-verificar" :disabled="running" @click="verificar">
        Verificar
      </button>
      <button type="button" class="ejecutor-detener" :disabled="!running" @click="detener">Detener</button>
      <button type="button" class="ejecutor-restaurar" :disabled="running" @click="restaurar">Restaurar</button>
      <span class="ejecutor-estado" aria-live="polite">{{ status }}</span>
    </div>
    <output v-if="lines.length > 0" class="ejecutor-resultados" aria-live="polite">
      <div v-for="(line, index) in lines" :key="index" :class="`linea linea-${line.kind}`">{{ line.text }}</div>
    </output>
  </div>
</template>
