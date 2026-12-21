<script setup lang="ts">
// A Mermaid diagram (a ```mermaid fence): its source until Mermaid draws it,
// then the SVG, drawn again when the page switches between light and dark.

import { useData } from "vitepress";
import { onMounted, ref, useTemplateRef, watch } from "vue";

const props = defineProps<{
  /** The diagram's source, URI-encoded (src/adapters/markdown-it/diagrams.ts). */
  codigo: string;
}>();

const source = decodeURIComponent(props.codigo);
const { isDark } = useData();
const host = useTemplateRef<HTMLElement>("host");
const drawn = ref(false);
const failure = ref("");

async function draw(): Promise<void> {
  try {
    const { renderMermaid } = await import("./mermaid.ts");
    const svg = await renderMermaid(source, isDark.value);
    if (host.value !== null) host.value.innerHTML = svg;
    drawn.value = true;
    failure.value = "";
  } catch (error) {
    failure.value = `No se pudo dibujar el diagrama: ${String(error)}`;
  }
}

onMounted(() => {
  void draw();
});
watch(isDark, () => {
  void draw();
});
</script>

<template>
  <figure class="diagrama-mermaid" :data-estado="drawn ? 'dibujado' : 'pendiente'">
    <pre v-if="!drawn" class="diagrama-fuente"><code>{{ source }}</code></pre>
    <div v-show="drawn" ref="host" class="diagrama-svg" />
    <p v-if="failure !== ''" class="diagrama-error">{{ failure }}</p>
  </figure>
</template>
