// A Vite plugin as VitePress's own Vite types it: VitePress bundles a Vite of
// its own, older than the one Vitest uses, so `Plugin` from "vite" would be
// the wrong one.

import type { UserConfig } from "vitepress";

type PluginOption = NonNullable<NonNullable<UserConfig["vite"]>["plugins"]>[number];

export type VitePlugin = Extract<PluginOption, { name: string }>;
