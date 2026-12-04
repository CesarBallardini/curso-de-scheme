// Adapter for the ConversationStore port: the conversation lives in
// sessionStorage, so it outlives a reload of the page and is gone when the
// tab closes. Without storage (a private window that refuses it), the
// conversation lasts until the page is reloaded.

import type { ExchangeRecord } from "../../core/assistant/model.ts";
import type { ConversationStore } from "../../ports/assistant.ts";

export const CONVERSATION_KEY = "curso-asistente-conversacion";

type KeyValueStorage = Pick<Storage, "getItem" | "setItem">;

export class SessionStore implements ConversationStore {
  readonly #storage: () => KeyValueStorage;

  /** @param storage a getter, since merely reading `sessionStorage` throws when storage is blocked */
  constructor(storage: () => KeyValueStorage) {
    this.#storage = storage;
  }

  load(): readonly unknown[] {
    try {
      const stored: unknown = JSON.parse(this.#storage().getItem(CONVERSATION_KEY) ?? "[]");
      return Array.isArray(stored) ? (stored as unknown[]) : [];
    } catch {
      return [];
    }
  }

  save(records: readonly ExchangeRecord[]): void {
    try {
      this.#storage().setItem(CONVERSATION_KEY, JSON.stringify(records));
    } catch {
      // Without storage the conversation lasts until the page is reloaded.
    }
  }
}
