// The pages of the site and their order: the order of the sidebar, which is
// the order of the course. The search box and the assistant both show what
// they find in that order.

/** A sidebar entry, as much of VitePress's SidebarItem as the order needs. */
export interface SidebarEntry {
  readonly link?: string;
  readonly base?: string;
  readonly items?: readonly SidebarEntry[];
}

/** A sidebar for the whole site, or one per path prefix (VitePress's SidebarMulti). */
export type SidebarConfig =
  | readonly SidebarEntry[]
  | Readonly<
      Record<string, readonly SidebarEntry[] | { readonly items: readonly SidebarEntry[]; readonly base?: string }>
    >;

/**
 * The page a link, a search result id or a location names, relative to the
 * site: no base, no leading slash, no `.html`/`.md`, no anchor, and `index`
 * dropped (`/curso-de-scheme/parte-1/index.html#x` → `parte-1/`).
 */
export function pageKey(link: string, base = "/"): string {
  let page = link.split("#")[0] ?? "";
  if (base !== "/" && page.startsWith(base)) page = page.slice(base.length);
  return page
    .replace(/^\//, "")
    .replace(/\.(html|md)$/, "")
    .replace(/(^|\/)index$/, "$1");
}

/** The page of a Markdown file as the site serves it (cleanUrls off): `x/index.md` → `x/`, `x/y.md` → `x/y.html`. */
export function servedPage(relativePath: string): string {
  return relativePath.replace(/(^|\/)index\.md$/, "$1").replace(/\.md$/, ".html");
}

/** Array.isArray narrows a readonly array to any[]; this keeps its items' type. */
function isList<T>(value: readonly T[] | object): value is readonly T[] {
  return Array.isArray(value);
}

function entries(sidebar: SidebarConfig): readonly SidebarEntry[] {
  if (isList(sidebar)) return sidebar;
  return Object.values(sidebar).flatMap((value) => (isList(value) ? value : [value]));
}

/** Every page the sidebar links to, as page keys, in the order it shows them, each once. */
export function sidebarOrder(sidebar: SidebarConfig): string[] {
  const order: string[] = [];
  const visit = (items: readonly SidebarEntry[], base: string): void => {
    for (const item of items) {
      const itemBase = item.base ?? base;
      if (item.link !== undefined) {
        const key = pageKey(itemBase + item.link);
        if (!order.includes(key)) order.push(key);
      }
      if (item.items !== undefined) visit(item.items, itemBase);
    }
  };
  visit(entries(sidebar), "");
  return order;
}

/** A sort key for pages: their place in the sidebar; pages it does not list go after it. */
export function placeOf(order: readonly string[]): (page: string) => number {
  const places = new Map(order.map((key, i) => [key, i]));
  return (page) => places.get(pageKey(page)) ?? order.length;
}
