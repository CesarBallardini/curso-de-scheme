// The two buttons of the nav bar that hide and show the side columns: the course's sidebar
// on the left and the page's outline on the right, so the text can use the
// whole width of the window. The choice is kept per column and applies to
// every page; a class on <html> is what the stylesheet reads.

export type ColumnSide = "izquierda" | "derecha";

export interface Column {
  readonly side: ColumnSide;
  /** The class on <html> while the column is hidden. */
  readonly hiddenClass: string;
  /** The key the choice is stored under. */
  readonly storageKey: string;
  readonly hideLabel: string;
  readonly showLabel: string;
}

export const COLUMNS: readonly Column[] = [
  {
    side: "izquierda",
    hiddenClass: "columna-izquierda-oculta",
    storageKey: "curso-columna-izquierda",
    hideLabel: "Ocultar el índice del curso",
    showLabel: "Mostrar el índice del curso",
  },
  {
    side: "derecha",
    hiddenClass: "columna-derecha-oculta",
    storageKey: "curso-columna-derecha",
    hideLabel: "Ocultar el índice de la página",
    showLabel: "Mostrar el índice de la página",
  },
];

/** The column on a side. */
export function columnOn(side: ColumnSide): Column {
  const column = COLUMNS.find((c) => c.side === side);
  if (column === undefined) throw new Error(`No column on the side ${side}`);
  return column;
}

const HIDDEN = "oculta";
const SHOWN = "visible";

/** What is stored for a choice. */
export function stored(hidden: boolean): string {
  return hidden ? HIDDEN : SHOWN;
}

/** Whether a stored value says the column is hidden: only an explicit «oculta» does. */
export function isHidden(value: string | null): boolean {
  return value === HIDDEN;
}

/** What the button says it does: hide the column while it is shown, show it while it is hidden. */
export function buttonLabel(column: Column, hidden: boolean): string {
  return hidden ? column.showLabel : column.hideLabel;
}

/**
 * A script for the page's <head> that puts the classes on <html> before the
 * page is first painted, so that a hidden column does not flash in.
 */
export function earlyColumnsScript(): string {
  const pairs = COLUMNS.map((c) => [c.storageKey, c.hiddenClass]);
  return (
    `(function(){try{var p=${JSON.stringify(pairs)};for(var i=0;i<p.length;i++)` +
    `if(localStorage.getItem(p[i][0])===${JSON.stringify(HIDDEN)})document.documentElement.classList.add(p[i][1]);}catch(e){}})();`
  );
}
