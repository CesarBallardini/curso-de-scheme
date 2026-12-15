<script setup lang="ts">
// A button of the nav bar that hides and shows one side column: the course's
// sidebar (left) or the page's outline (right), so the text can use the whole
// width. The theme puts the left one at the start of the bar's content, by the
// sidebar's edge, and the right one at its end; the title's slot would put it
// inside the title's link. The choice is kept in localStorage and applies to
// every page; the class on <html> is what the stylesheet reads (and what
// config.mts's head script sets before the first paint).

import { useSidebar } from "vitepress/theme";
import { computed, onMounted, ref } from "vue";
import { buttonLabel, columnOn, isHidden, stored, type ColumnSide } from "../../../src/core/site/columns.ts";

const props = defineProps<{ lado: ColumnSide }>();

const column = columnOn(props.lado);
const { hasSidebar, hasAside } = useSidebar();
const hidden = ref(false);
const present = computed(() => (column.side === "izquierda" ? hasSidebar.value : hasAside.value));
const label = computed(() => buttonLabel(column, hidden.value));

function apply(): void {
  document.documentElement.classList.toggle(column.hiddenClass, hidden.value);
}

function toggle(): void {
  hidden.value = !hidden.value;
  apply();
  try {
    localStorage.setItem(column.storageKey, stored(hidden.value));
  } catch {
    // Private window or blocked storage: the choice lasts until the page is closed.
  }
}

onMounted(() => {
  try {
    hidden.value = isHidden(localStorage.getItem(column.storageKey));
  } catch {
    hidden.value = false;
  }
  apply();
});
</script>

<template>
  <button
    v-if="present"
    type="button"
    :class="['boton-columna', `boton-columna--${column.side}`]"
    :aria-pressed="hidden"
    :aria-label="label"
    :title="label"
    @click="toggle"
  >
    <!-- A window with the column's strip, filled while the column shows. -->
    <svg viewBox="0 0 24 24" width="20" height="20" aria-hidden="true" focusable="false">
      <rect x="3" y="4.5" width="18" height="15" rx="2" fill="none" stroke="currentColor" stroke-width="1.6" />
      <rect
        class="boton-columna-franja"
        :x="column.side === 'izquierda' ? 3 : 15"
        y="4.5"
        width="6"
        height="15"
        fill="currentColor"
        stroke="currentColor"
        stroke-width="1.6"
      />
    </svg>
  </button>
</template>
