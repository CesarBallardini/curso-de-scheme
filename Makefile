# Makefile of the Scheme course.
#
# Meant to be run from Git Bash (MINGW64) on Windows, or from any shell on
# Linux and macOS. `make` on its own lists what can be done.
#
# Nothing but Docker, uv and make is needed on the host. Node, npm, VitePress,
# Vitest, ESLint and Playwright run in the pinned images below, over the
# repository mounted at /work; Guile Hoot runs in the image hoot/Dockerfile
# builds. The Python tools (the book converters, pre-commit) run through
# `uv run --frozen`, at the versions in uv.lock. CI runs these same targets.

.DEFAULT_GOAL := help

# Pinned by digest, like the base image of hoot/Dockerfile. Node 24.22.3 runs
# the TypeScript tools directly (type stripping).
NODE_BASE        := node:24@sha256:49f7adaf9f1574bc45c20ea317139b39a59d7e758d0e93745e112fd85cb42623
RACKET_BASE      := racket/racket:9.0@sha256:0df2ce4e5ce1c11b3825d3e4de45ca9ff2f5d133f25c847c53dd725562c475fb

# node:24 bundles npm 11. tools/node/Dockerfile adds this npm on top of
# NODE_BASE; the tag names both and a checksum of the Dockerfile, so any
# change builds a new image.
# The image is built the first time make needs it.
NPM_VERSION := 12.2.3
NODE_IMAGE  := curso-de-scheme/node:24-npm$(NPM_VERSION)-$(shell printf %.12s $(lastword $(subst :, ,$(NODE_BASE))))-$(shell cksum < tools/node/Dockerfile | cut -d" " -f1)

# tools/node-racket/Dockerfile adds Racket 9.0 and its R5RS (r5rs-lib) to
# NODE_IMAGE, for make racket and make unit-racket; the tag names the Node
# image and a checksum of that Dockerfile.
NODE_RACKET_IMAGE := $(subst curso-de-scheme/node:,curso-de-scheme/node-racket:,$(NODE_IMAGE))-racket9.0-$(shell cksum < tools/node-racket/Dockerfile | cut -d" " -f1)

# tools/node-playwright/Dockerfile adds Playwright's headless Chromium to
# NODE_IMAGE, for make bdd. PLAYWRIGHT_VERSION is read from package.json, so the
# browser revision always matches the playwright package; the tag names the
# Node image, that version and a checksum of the Dockerfile.
PLAYWRIGHT_VERSION := $(shell grep -o '"playwright": "[^"]*"' package.json | cut -d'"' -f4)
NODE_PLAYWRIGHT_IMAGE := $(subst curso-de-scheme/node:,curso-de-scheme/node-playwright:,$(NODE_IMAGE))-playwright$(PLAYWRIGHT_VERSION)-$(shell cksum < tools/node-playwright/Dockerfile | cut -d" " -f1)

UV := uv run --frozen

# Git Bash: Docker needs the Windows form of the path (pwd -W), and
# MSYS_NO_PATHCONV stops the shell from rewriting /work. Elsewhere the
# container runs as the current user, so that what it writes (node_modules,
# the built site, the reports) is owned by that user.
ROOT := $(shell pwd -W 2>/dev/null || pwd)
ifeq ($(OS),Windows_NT)
DOCKER_USER :=
# The containers print UTF-8 (the ✓ and ✗ of the reports); a Windows console
# in its DOS code page shows them as Γ£ô and Γ£û. chcp sets the console's
# code page to UTF-8 for this window, from now on.
CONSOLE_UTF8 := $(shell chcp.com 65001 >/dev/null 2>&1)
else
DOCKER_USER := --user $(shell id -u):$(shell id -g)
endif
DOCKER_ENV :=
DOCKER = MSYS_NO_PATHCONV=1 docker run --rm $(DOCKER_USER) -e HOME=/tmp -e CI $(DOCKER_ENV) -v "$(ROOT):/work" -w /work
NODE_BUILD = docker image inspect $(NODE_IMAGE) >/dev/null 2>&1 \
  || docker build -q -t $(NODE_IMAGE) --build-arg NODE_BASE=$(NODE_BASE) --build-arg NPM_VERSION=$(NPM_VERSION) tools/node >/dev/null
NODE = { $(NODE_BUILD); } && $(DOCKER) $(NODE_IMAGE)
NODE_RACKET_BUILD = $(NODE_BUILD) && { docker image inspect $(NODE_RACKET_IMAGE) >/dev/null 2>&1 \
  || docker build -q -t $(NODE_RACKET_IMAGE) --build-arg NODE_IMAGE=$(NODE_IMAGE) --build-arg RACKET_BASE=$(RACKET_BASE) tools/node-racket >/dev/null; }
NODE_RACKET = { $(NODE_RACKET_BUILD); } && $(DOCKER) $(NODE_RACKET_IMAGE)
NODE_PLAYWRIGHT_BUILD = $(NODE_BUILD) && { docker image inspect $(NODE_PLAYWRIGHT_IMAGE) >/dev/null 2>&1 \
  || docker build -q -t $(NODE_PLAYWRIGHT_IMAGE) --build-arg NODE_IMAGE=$(NODE_IMAGE) --build-arg PLAYWRIGHT_VERSION=$(PLAYWRIGHT_VERSION) tools/node-playwright >/dev/null; }
BROWSER = { $(NODE_PLAYWRIGHT_BUILD); } && $(DOCKER) --ipc=host $(NODE_PLAYWRIGHT_IMAGE)
CLI := node src/adapters/cli

PORT ?= 5173

.PHONY: help node-modules install format lint typecheck unit unit-hoot unit-racket ejemplos ejercicios test pureza parte-1 catalogo racket \
        bdd navegador hoot hoot-check docs docs-serve docs-preview libros libro-maclennan libro-simply-scheme \
        libro-tspl4 libro-htdp libro-little-schemer libro-concrete-abstractions libro-articulos libro-sicp libro-drawing-programs libro-michaelson libro-felleisen-flatt-pllc \
        libro-rojas-lambda libro-barendregt-barendsen libro-call-by-need libro-tapl libro-tapl-5-2-scan libro-plai coverage mutation mutation-incremental bench bench-baseline check pre-commit-branch pr-check clean clean-all \
        asistente asistente-claves asistente-evaluar

help: ## List the available targets
	@echo "Curso de Scheme"
	@echo ""
	@grep -hE '^[a-zA-Z0-9_-]+:.*?## ' $(MAKEFILE_LIST) \
	| awk 'BEGIN {FS = ":.*?## "}; {printf "  make %-27s %s\n", $$1, $$2}'
	@echo ""

## --- Environment -----------------------------------------------------------

node-modules: ## Install node_modules from package-lock.json (what CI runs; no git hooks)
	$(NODE) npm ci --no-audit --no-fund

install: node-modules ## Install node_modules, build .venv from uv.lock and install the git hooks
	uv sync --frozen
	$(UV) pre-commit install

## --- Code quality ----------------------------------------------------------

format: ## Rewrite the TypeScript, Vue, JSON, YAML and CSS files with Prettier, then fix what ESLint can
	$(NODE) sh -c 'npx prettier --write --log-level warn . && npx eslint --fix .'

lint: ## Check the Markdown (markdownlint), the lint rules (ESLint) and the formatting (Prettier), touching nothing
	$(NODE) sh -c 'npx markdownlint-cli2 && npx eslint . && npx prettier --check --log-level warn .'

typecheck: ## Type-check everything with tsc, and the Vue components with vue-tsc
	$(NODE) sh -c 'npx tsc -p tsconfig.json && npx vue-tsc --noEmit -p tsconfig.json'

## --- Tests -----------------------------------------------------------------

unit: ## Run the unit tests (Vitest; no runner.wasm, no browser)
	$(NODE) npx vitest run --config vitest.config.ts

unit-hoot: ## Run the tests that load runner.wasm: the evaluator contract, the course library and the Hoot checklist
	$(NODE) npx vitest run --config vitest.hoot.config.ts

unit-racket: ## Run the tests that start Racket 9.0 (racket/runner.rkt): the evaluator contract, the course library and the #lang lazy example of 6.7
	$(NODE_RACKET) npx vitest run --config vitest.racket.config.ts

ejemplos: ## Check the ; ⇒ values of every example (one chapter or file: make ejemplos e=capitulo-01)
	$(NODE) $(CLI)/run-examples.ts $(e)

ejercicios: ## Run every exercise's solution against its tests, at least 3 each (make ejercicios e=1-5-01)
	$(NODE) $(CLI)/run-exercises.ts $(e)

test: unit unit-hoot ejemplos ejercicios ## All the tests above (e= filters the examples and exercises)

pureza: ## Check that Part I has no side effects: no set!, begin, display, ... (make pureza e=capitulo-01)
	$(NODE) $(CLI)/check-purity.ts $(e)

parte-1: ## Check that Part I uses only R5RS and the course library (make parte-1 e=capitulo-01)
	$(NODE) $(CLI)/check-r5rs.ts $(e)

catalogo: ## Check the exercise catalogue of Part I against the files, the pages and the source inventories
	$(NODE) $(CLI)/check-catalogue.ts

racket: ## Compare every example and exercise between Hoot and Racket 9.0 (R5RS) against plan/desvios-r5rs.md (make racket e=capitulo-01)
	$(NODE_RACKET) $(CLI)/compare-racket.ts $(e)

coverage: ## Measure the unit tests' coverage into coverage/ (text, html, lcov; fails under the thresholds)
	$(NODE) npx vitest run --config vitest.config.ts --coverage

# Stryker keeps what it learnt in reports/stryker-incremental.json:
# `mutation` rebuilds it from scratch, `mutation-incremental` tests only the
# mutants that code or test changes since then may have changed.
mutation: ## Mutation testing with StrykerJS over src/, from scratch (half an hour; report in reports/mutation/)
	$(NODE) npx stryker run --force

mutation-incremental: ## Mutation testing reusing reports/stryker-incremental.json (only what changed)
	$(NODE) npx stryker run

bench: ## Run the benchmarks of tests/bench/, side by side with reports/bench/baseline/ when it exists
	$(NODE) npx vitest run --config vitest.bench.config.ts

bench-baseline: DOCKER_ENV = -e BENCH_BASELINE=1
bench-baseline: ## Run the benchmarks and keep their results as the baseline (reports/bench/baseline/)
	$(NODE) npx vitest run --config vitest.bench.config.ts

## --- Browser ---------------------------------------------------------------

bdd: docs ## Build the site and run the Gherkin features of tests/bdd/ in Chromium (make bdd f=tests/bdd/detener.feature)
	$(BROWSER) sh tools/run-bdd.sh $(f)

navegador: bdd ## Same as make bdd

## --- Scheme runtime --------------------------------------------------------

hoot: ## Rebuild docs/public/hoot/ with Guile Hoot 0.9.0 (Docker) and rewrite hoot/hoot.lock.json
	sh hoot/build.sh

hoot-check: ## Check docs/public/hoot/ and the Hoot sources against hoot/hoot.lock.json
	sh hoot/lock.sh check

## --- The site --------------------------------------------------------------

# Node's default heap limit in the container (2240 MB on a 13.6 GB host) is too
# small for the build: with chapter 5's section 5.3 (2026-12-07) the heap passed
# 2000 MB and the build aborted with "JavaScript heap out of memory". Measured
# with a higher limit: 3.5 GB peak resident, heap past 2 GB. 4096 MB gives about
# twice the measured heap; measure again before raising it.
DOCS_HEAP_MB := 4096

docs: ## Build the site into docs/.vitepress/dist (a dead link or an unknown exercise id fails the build)
	$(subst docker run,docker run -e NODE_OPTIONS=--max-old-space-size=$(DOCS_HEAP_MB),$(NODE)) npx vitepress build docs

docs-serve: ## Serve the site at http://localhost:5173/curso-de-scheme/ (reload with F5; DOCS_HMR=1 for live reload)
	$(subst docker run,docker run -it -e DOCS_HMR -e CHOKIDAR_USEPOLLING=1 -e CHOKIDAR_INTERVAL=1000 -p $(PORT):$(PORT),$(NODE)) npx vitepress dev docs --host 0.0.0.0 --port $(PORT)

docs-preview: docs ## Build the site and serve the build at http://localhost:4173/curso-de-scheme/
	$(subst docker run,docker run -it -p 4173:4173,$(NODE)) npx vitepress preview docs --host 0.0.0.0 --port 4173

## --- The assistant's keywords (tools/assistant/README.md) -----------------

asistente-claves: ## Count the sections whose assistant keywords are missing or outdated (regenerate at each chapter close)
	$(NODE) $(CLI)/assistant-keywords.ts check

asistente: ## Run a command of the keywords tool (make asistente c="export --only capitulo-02")
	$(NODE) $(CLI)/assistant-keywords.ts $(c)

asistente-evaluar: ## Score the assistant's search on a blind set, without and with keywords (make asistente-evaluar s=DIR [k=FILE])
	$(NODE) $(CLI)/assistant-keywords.ts evaluate $(s) $(if $(k),--keywords $(k))

## --- Reference books (libros/README.md) ------------------------------------

# On one line with its ## description, so that make help lists it.
BOOKS := libro-maclennan libro-simply-scheme libro-tspl4 libro-htdp libro-little-schemer libro-concrete-abstractions libro-articulos libro-sicp libro-drawing-programs libro-michaelson libro-felleisen-flatt-pllc \
         libro-rojas-lambda libro-barendregt-barendsen libro-call-by-need libro-tapl libro-tapl-5-2-scan libro-plai
libros: $(BOOKS) ## Regenerate the Markdown versions of every reference book below

MACLENNAN_DJVU := Functional Programming/Functional programming  practice and theory (Bruce J MacLennan) (z-library.sk, 1lib.sk, z-lib.sk).djvu

libro-maclennan: ## MacLennan from its DjVu in libros/Functional Programming/ (DjVuLibre in Docker, then Python; about 50 s)
	docker build -t curso-de-scheme/djvu-extract tools/djvu-extract
	MSYS_NO_PATHCONV=1 docker run --rm -v "$(ROOT):/work" curso-de-scheme/djvu-extract \
	  sh tools/djvu-extract/extract.sh "libros/$(MACLENNAN_DJVU)" libros/maclennan-functional-programming/.crudo
	$(UV) --group libros tools/djvu2md.py libros/maclennan-functional-programming/.crudo \
	  libros/maclennan-functional-programming --source "$(MACLENNAN_DJVU)"

libro-simply-scheme: ## Simply Scheme from its web pages (downloaded once into .crudo/, then about 10 s)
	$(UV) --group libros tools/html2md_simply_scheme.py

libro-tspl4: ## The Scheme Programming Language, 4th ed., from its web pages (same method)
	$(UV) --group libros tools/html2md_tspl4.py

libro-htdp: ## How to Design Programs, 2nd ed., from its current release on htdp.org (same method)
	$(UV) --group libros tools/html2md_htdp.py

libro-little-schemer: ## The Little Schemer, 4th ed., from its PDF in libros/scheme/ (pypdf; about 6 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/little-schemer.toml

libro-concrete-abstractions: ## Concrete Abstractions, from its PDF in libros/scheme/ (same converter; about 12 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/concrete-abstractions.toml

libro-articulos: ## Hughes, Turner and McCarthy: three short papers, from their PDFs in libros/ (same converter; about 3 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/hughes-why-fp-matters.toml
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/turner-total-fp.toml
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/mccarthy-recursive-functions.toml

libro-sicp: ## SICP, 2nd ed., from its PDF (a capture of the HTML edition) in libros/scheme/ (same converter; about 6 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/sicp.toml

libro-drawing-programs: ## Addis and Addis, Drawing Programs, from its PDF in libros/Functional Programming/ (same converter; about 16 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/drawing-programs.toml

libro-michaelson: ## Michaelson, An Introduction to Functional Programming Through Lambda Calculus, from its PDF (same converter; about 3 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/michaelson.toml

libro-felleisen-flatt-pllc: ## Felleisen and Flatt, Programming Languages and Lambda Calculi, from its PDF (same converter; about 7 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/felleisen-flatt-pllc.toml

libro-plai: ## Krishnamurthi, Programming Languages: Application and Interpretation (PLAI), 3rd ed., from its PDF in libros/scheme/ (same converter; about 30 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/plai.toml

libro-rojas-lambda: ## Rojas, A Tutorial Introduction to the Lambda Calculus, from its PDF (same converter; under 1 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/rojas-lambda-calculus.toml

libro-barendregt-barendsen: ## Barendregt and Barendsen, Introduction to Lambda Calculus, from its PDF (same converter; about 2 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/barendregt-barendsen-lambda-calculus.toml

libro-call-by-need: ## Maraist, Odersky and Wadler, The Call-by-Need Lambda Calculus, from its PDF (same converter; about 2 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/maraist-odersky-wadler-call-by-need.toml

libro-tapl: ## Pierce, Types and Programming Languages, from its PDF (a capture of the e-book) in libros/types/ (same converter; about 17 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/pierce-tapl.toml

libro-tapl-5-2-scan: ## Pierce, TAPL section 5.2, from a scan with OCR (same converter; under 1 s)
	$(UV) --group libros tools/pdf2md.py tools/pdf-profiles/pierce-tapl-5-2-scan.toml

## --- Everything ------------------------------------------------------------

# Cheapest first, and in the order that explains a failure best: the static
# checks, the tests, the Part I rules, the comparison with Racket, the
# runtime's hashes and the site last. The browser features (make bdd) are
# left out: they take two minutes more, and CI runs them in the site workflow.
check: lint typecheck test unit-racket pureza parte-1 catalogo racket hoot-check docs ## Everything that has to be green before a commit

## --- Before a pull request -------------------------------------------------

# No CI workflow runs pre-commit: pre-commit-branch runs it over every file
# the branch changes against PR_BASE (committed, staged, unstaged or new;
# deleted files left out). PR_BASE=origin/main compares against the remote's
# main instead of the local one.
PR_BASE ?= main

pre-commit-branch: ## pre-commit over the files the branch changes against PR_BASE (default main)
	@files="$$( { git diff --name-only --diff-filter=d "$$(git merge-base $(PR_BASE) HEAD)"; \
	  git ls-files --others --exclude-standard; } | sort -u )"; \
	if [ -z "$$files" ]; then echo "pre-commit-branch: no file changes against $(PR_BASE)"; \
	else $(UV) pre-commit run --files $$files; fi

# The Ejemplos workflow runs on main only, so pr-check runs its steps (lint,
# typecheck, coverage in place of unit, unit-hoot, ejemplos, ejercicios,
# unit-racket, racket) before a pull request, plus pre-commit-branch, docs and
# asistente-claves (a report: how many sections need new keywords, never a
# failure).
# pre-commit-branch goes first; the rest are independent and run in parallel,
# since ejercicios, unit-racket and racket take about four minutes each, in
# one process. --output-sync prints each target's output whole, as it ends.
PR_CHECK_TARGETS := lint typecheck coverage unit-hoot ejemplos ejercicios unit-racket racket docs asistente-claves

pr-check: pre-commit-branch ## Before a pull request: pre-commit-branch, then in parallel the steps of the Ejemplos workflow (main only), docs and asistente-claves
	@$(MAKE) --no-print-directory -j --output-sync=target $(PR_CHECK_TARGETS)

## --- Cleaning --------------------------------------------------------------

clean: ## Remove the built site, the caches and the reports
	rm -rf docs/.vitepress/dist docs/.vitepress/cache coverage reports/mutation .stryker-tmp tests/bdd/capturas

clean-all: clean ## Also remove node_modules, .venv and the saved baselines (reports/)
	rm -rf node_modules .venv reports
