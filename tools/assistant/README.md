# Search keywords of the course assistant

## What this is for

The course assistant («Preguntar al curso», `docs/asistente.md`) answers a student's question by
ranking the course's sections by their words. A beginner rarely uses the course's words: they ask
"cómo junto dos listas" where the section says `append`, or "por qué mi función no para" where it says
"caso base". To close that gap each section carries, in advance, the words and questions a student
would use to look for it. They live in `tools/assistant/keywords.json`, one entry per section, and the
index builder adds them to the section as one more field of the search, with weight 2.

The keywords are written once by agents, from the briefs in this folder, and stored in the
repository. Nothing runs when the site is built or when a student asks: the build reads the stored
words (`src/adapters/vitepress/assistant-index.ts`) into `asistente/indice.json`, and the browser reads
that index.

## When to run it

- **At the close of each chapter.** An entry stores a hash of its section's title and text; when they
  change, the entry is outdated. `make asistente-claves` tells how many sections lack current
  keywords, and the build log says it too (`assistant index: … sections with outdated keywords`).
  Refresh only those sections.
- **When the assistant misses questions** about a section, after checking that the section really
  answers them.

Outdated keywords do no harm beyond a weaker search: the build never fails for them.

## The tool

`src/adapters/cli/assistant-keywords.ts` prepares the inputs, validates and stores the answers, and
scores the search. It reads the sections with the site's own Markdown renderer, in the order of the
sidebar, so it needs no build; the solutions pages are never indexed and get no keywords. It runs in
the project's Node image:

```bash
make asistente-claves                          # check
make asistente c="export"                      # new or changed sections
make asistente c="export --all --only REGEX"   # rewrite a scope (REGEX matches the location)
make asistente c="merge"
make asistente c="blind --count 40 --seed 7"   # [--only REGEX] [--exclude DIR/truth.json …]
make asistente-evaluar s=.assistant-work/blind-7 [k=FILE]
```

The work directory is `.assistant-work/` (git-ignored): `in/part-NNN.txt` (the sections to describe,
about 40 000 characters per file, each section's text cut at 3 000), `out/part-NNN.json` (the agents'
answers) and `blind-SEED/` (a blind set). `export` refuses to run while `out/` holds answers of an
earlier export: merge them first, or remove them. `merge` accepts an answer only for a section its own
input file lists and that still exists, so keywords written for an older text are never stored as
current; it stores each entry with its section's hash, keeps at most 20 words and 3 questions, and
drops the entries of sections that are gone. `merge --keywords FILE` and `evaluate --keywords FILE`
work on a copy, to try a rewrite without touching the real file.

## Procedure

1. `make asistente-claves`. If every section is current, stop.
2. `make asistente c="export"`. It prints the files and their sizes.
3. Give the files to agents, one share each (about 150 000 characters per agent), with
   [`brief.md`](brief.md). Run a pilot first: one agent, two files; check that the JSON parses, that
   every section is there, and read ten entries before fanning out. A task for an agent says: the
   working directory; read `tools/assistant/brief.md` first and follow it exactly; the input files in
   `.assistant-work/in/`, in order; write each `.json` in `.assistant-work/out/` right after finishing
   its input; keep a notes file in `.assistant-work/notes-<first file>.md` and resume after its last
   line; check at the end that each JSON parses and lists every section of its input.
4. `make asistente c="merge"`. Exit 1 lists the problems: fix the file, or ask the agent again.
5. Test on a blind set (below) when the brief or the ranking changed; a plain refresh does not need
   it.
6. `make docs` rebuilds the index with the keywords; the build log must report 0 outdated sections.
7. The author commits `tools/assistant/keywords.json`.

Estimate the cost before launching agents and tell the author: on the Prolog course this procedure
comes from, writing keywords cost about 0.8 agent tokens per character of input.

## Blind sets

A change to the keywords, the brief or the ranking is kept only if it wins on questions nobody tuned
for.

1. `make asistente c="blind --count 40 --seed N"` writes `.assistant-work/blind-N/in.txt` (random
   sections with keywords and at least 400 characters of text, each with a question style) and
   `truth.json` (question id to location).
2. Give `in.txt` to **one agent that has seen neither the keywords nor any brief but
   [`brief-questions.md`](brief-questions.md)**. It writes `out.json` (question id to query) in the same
   directory.
3. `make asistente-evaluar s=.assistant-work/blind-N` prints recall@1, @3, @5 and MRR without and with
   the keywords. A hit is the target section or the same heading on another page of its chapter
   (`practica-N-M.md` repeats the headings of the chapter's text).

Rules that keep the numbers meaningful:

- A set is used for one comparison. Reading its misses and then editing the brief for them spoils it:
  draw a new set for the next comparison (a new seed, `--exclude` the old `truth.json`).
- The brief's examples never come from a test question.
- 40 questions give about ±0.1 on a rate: smaller differences mean nothing.
- Questions written from a text cut at 3 000 characters cannot test what lies beyond the cut.

## Lessons from the Prolog course

- Agents shortcut: some read only the beginning of each section, some cut their lists at the limit by
  dropping the tail (the procedure names), some padded short entries. Compare entries across agents
  before merging.
- Agents that write helper scripts to a shared temporary directory overwrite each other's: tell them
  to use their own.
- A JSON string needs `\\` for a backslash. In Git Bash a heredoc collapses doubled backslashes: write
  scripts with an editor, not with `cat <<EOF`.
- Sections that only list or summarise (Ejercicios, Objetivos del capítulo, Resumen, Temas que se
  retoman, Referencias) stay empty on purpose: the ranking weighs them down.

## Files

| File | Role |
| --- | --- |
| `tools/assistant/keywords.json` | the stored keywords (versioned) |
| `tools/assistant/brief.md` | brief for the agents that write keywords |
| `tools/assistant/brief-questions.md` | brief for the agent that writes blind questions |
| `src/adapters/cli/assistant-keywords.ts` | `check`, `export`, `merge`, `blind`, `evaluate` |
| `src/core/assistant/keywords.ts` | the hash, the inputs, the merge, the blind sets and their score |
| `src/adapters/vitepress/assistant-index.ts` | writes `asistente/indice.json` when the site is built |
