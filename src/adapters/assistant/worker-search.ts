// Adapter for the SearchService port: the search runs in a Web Worker
// (worker.ts), so that loading the course and ranking it never block the
// page. The worker starts when the panel first opens.

import type { Answer } from "../../core/assistant/model.ts";
import type { SearchService } from "../../ports/assistant.ts";
import type { FromSearchWorker, ToSearchWorker } from "./protocol.ts";

/** What the search needs of a worker; the site gives it a real one, the tests a double. */
export interface SearchChannel {
  post(message: ToSearchWorker): void;
  onMessage(listener: (message: FromSearchWorker) => void): void;
  /** The worker's own script failed: it could not be loaded, or threw while starting. */
  onError(listener: () => void): void;
}

export interface SearchStatus {
  onReady(): void;
  onUnavailable(): void;
}

interface Pending {
  resolve(answer: Answer): void;
  reject(error: Error): void;
}

export class WorkerSearch implements SearchService {
  readonly #spawn: () => SearchChannel;
  readonly #indexUrl: string;
  readonly #status: SearchStatus;
  #channel: SearchChannel | null = null;
  #failed = false;
  #nextId = 0;
  readonly #pending = new Map<number, Pending>();

  constructor(spawn: () => SearchChannel, indexUrl: string, status: SearchStatus) {
    this.#spawn = spawn;
    this.#indexUrl = indexUrl;
    this.#status = status;
  }

  /** Starts the worker, which downloads the course; nothing happens on a second call. */
  start(): void {
    if (this.#channel !== null) return;
    const channel = this.#spawn();
    channel.onMessage((message) => {
      this.#receive(message);
    });
    channel.onError(() => {
      this.#fail(new Error("the search worker failed"));
    });
    channel.post({ type: "init", indexUrl: this.#indexUrl });
    this.#channel = channel;
  }

  ask(question: string): Promise<Answer> {
    this.start();
    if (this.#failed) return Promise.reject(new Error("the course could not be loaded"));
    const id = this.#nextId++;
    return new Promise((resolve, reject) => {
      this.#pending.set(id, { resolve, reject });
      this.#channel?.post({ type: "ask", id, question });
    });
  }

  #receive(message: FromSearchWorker): void {
    if (message.type === "ready") {
      this.#status.onReady();
      return;
    }
    if (message.id === undefined) {
      this.#fail(new Error(message.type === "error" ? message.message : "the course could not be loaded"));
      return;
    }
    const pending = this.#pending.get(message.id);
    this.#pending.delete(message.id);
    if (message.type === "answer") pending?.resolve(message.answer);
    else pending?.reject(new Error(message.message));
  }

  #fail(error: Error): void {
    this.#failed = true;
    this.#status.onUnavailable();
    for (const pending of this.#pending.values()) pending.reject(error);
    this.#pending.clear();
  }
}
