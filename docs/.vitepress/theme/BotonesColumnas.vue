<script setup lang="ts">
// The «« »» buttons that hide and show the course's sidebar (left) and the
// page's outline (right), so the text can use the whole width. The choice
// is kept in localStorage and applies to every page; the classes on <html>
// are what the stylesheet reads (and what config.mts's head script sets
// before the first paint).

import { useSidebar } from "vitepress/theme";
import { onMounted, reactive } from "vue";
import {
  buttonArrow,
  buttonLabel,
  COLUMNS,
  isHidden,
  stored,
  type Column,
  type ColumnSide,
} from "../../../src/core/site/columns.ts";

const { hasSidebar, hasAside } = useSidebar();
const hidden = reactive<Record<ColumnSide, boolean>>({ izquierda: false, derecha: false });

function apply(column: Column): void {
  document.documentElement.classList.toggle(column.hiddenClass, hidden[column.side]);
}

function toggle(column: Column): void {
  hidden[column.side] = !hidden[column.side];
  apply(column);
  try {
    localStorage.setItem(column.storageKey, stored(hidden[column.side]));
  } catch {
    // Private window or blocked storage: the choice lasts until the page is closed.
  }
}

function present(column: Column): boolean {
  return column.side === "izquierda" ? hasSidebar.value : hasAside.value;
}

onMounted(() => {
  for (const column of COLUMNS) {
    try {
      hidden[column.side] = isHidden(localStorage.getItem(column.storageKey));
    } catch {
      hidden[column.side] = false;
    }
    apply(column);
  }
});
</script>

<template>
  <template v-for="column in COLUMNS" :key="column.side">
    <button
      v-if="present(column)"
      type="button"
      :class="['boton-columna', `boton-columna--${column.side}`]"
      :aria-pressed="hidden[column.side]"
      :aria-label="buttonLabel(column, hidden[column.side])"
      :title="buttonLabel(column, hidden[column.side])"
      @click="toggle(column)"
    >
      {{ buttonArrow(column, hidden[column.side]) }}
    </button>
  </template>
</template>
