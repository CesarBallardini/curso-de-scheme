<script setup lang="ts">
// A runnable Scheme block whose code writes lambda terms as data, '(λ x M):
// the ordinary block (EjecutorScheme.vue) plus a λ button after Ejecutar and a
// typed \ that writes λ (lambdaOnBackslash, editor.ts). The Markdown plugin
// uses it for the blocks whose code contains λ (see editor-tag.ts in
// src/adapters/markdown-it/).

import type { Extension } from "@codemirror/state";
import EjecutorScheme from "./EjecutorScheme.vue";

defineProps<{
  /** The code, URI-encoded, as for EjecutorScheme. */
  codigo: string;
  /** The hidden tests, URI-encoded; only exercises have them. */
  pruebas?: string;
}>();

async function extensiones(): Promise<readonly Extension[]> {
  const { lambdaOnBackslash } = await import("./editor.ts");
  return [lambdaOnBackslash];
}
</script>

<template>
  <EjecutorScheme class="ejecutor-terminos" :codigo="codigo" :pruebas="pruebas" :extensiones="extensiones">
    <template #botones="{ insertar, listo }">
      <button
        type="button"
        class="ejecutor-lambda"
        :disabled="!listo"
        aria-label="Escribir λ en el código"
        title="Escribir λ (también con la tecla \)"
        @mousedown.prevent
        @click="insertar('λ')"
      >
        λ
      </button>
    </template>
  </EjecutorScheme>
</template>
