// The exercise file format, one file per exercise:
//
//   ; fuentes: HtDP2e-ej-2, CHI-EJ-1.14
//   ;;; propuesto              shown in the editable block
//   (define (unir-con-guion a b) ...)
//   ;;; solucion               solutions page and CI
//   (define (unir-con-guion a b) (string-append a "_" b))
//   ;;; alternativa con-lista  zero or more: other complete solutions,
//   (define (unir-con-guion a b)   tested like the solucion
//     (apply string-append (list a "_" b)))
//   ;;; pruebas                hidden; run by Verificar and by CI
//   (probar "dos palabras" (unir-con-guion "hola" "mundo") "hola_mundo")

/** A `;;; alternativa <nombre>` section: another complete solution. */
export interface Alternative {
  /** Kebab-case, unique within the file. */
  readonly nombre: string;
  readonly codigo: string;
  /** 1-based line of the section's first line in the file. */
  readonly line: number;
}

export interface ExerciseFile {
  readonly fuentes: readonly string[];
  readonly propuesto: string;
  readonly solucion: string;
  /** In file order. */
  readonly alternativas: readonly Alternative[];
  readonly pruebas: string;
  /** 1-based line of each section's first line in the file. */
  readonly lines: { readonly propuesto: number; readonly solucion: number; readonly pruebas: number };
}

export const SECTIONS = ["propuesto", "solucion", "pruebas"] as const;
export type SectionName = (typeof SECTIONS)[number];

export class ExerciseFormatError extends Error {
  constructor(message: string) {
    super(message);
    this.name = "ExerciseFormatError";
  }
}

const SECTION_MARKER = /^;;;\s*(\S+)\s*$/;
const ALTERNATIVE_MARKER = /^;;;\s*alternativa(?:\s+(\S.*?))?\s*$/;
const ALTERNATIVE_NAME = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;
const FUENTES = /^;\s*fuentes:\s*(.*)$/;

interface Part {
  readonly section: SectionName | "alternativa";
  readonly nombre: string;
  /** 1-based line of the part's first line. */
  readonly start: number;
  readonly body: string[];
}

const body = (part: Part | undefined): string => (part?.body ?? []).join("\n").trim() + "\n";

export function parseExerciseFile(text: string, label: string): ExerciseFile {
  const lines = text.replace(/\r\n/g, "\n").split("\n");
  const parts: Part[] = [];
  const main = new Map<SectionName, Part>();
  let fuentes: string[] | null = null;
  for (const [index, line] of lines.entries()) {
    const where = `${label}: line ${String(index + 1)}`;
    const alternative = ALTERNATIVE_MARKER.exec(line);
    if (alternative !== null) {
      const nombre = alternativeName(alternative[1], parts, main, where);
      parts.push({ section: "alternativa", nombre, start: index + 2, body: [] });
      continue;
    }
    const marker = SECTION_MARKER.exec(line)?.[1];
    if (marker !== undefined) {
      const section = sectionNamed(marker, where);
      if (main.has(section)) throw new ExerciseFormatError(`${label}: section ;;; ${section} appears twice`);
      const expected = SECTIONS[main.size];
      if (section !== expected) {
        throw new ExerciseFormatError(`${where}: expected ;;; ${String(expected)}, found ;;; ${section}`);
      }
      const part: Part = { section, nombre: section, start: index + 2, body: [] };
      main.set(section, part);
      parts.push(part);
      continue;
    }
    const current = parts.at(-1);
    if (current === undefined) {
      const sources = FUENTES.exec(line)?.[1];
      if (sources !== undefined) fuentes = splitSources(sources);
      continue;
    }
    current.body.push(line);
  }
  for (const section of SECTIONS) {
    if (!main.has(section)) throw new ExerciseFormatError(`${label}: missing section ;;; ${section}`);
  }
  if (fuentes === null) throw new ExerciseFormatError(`${label}: missing "; fuentes:" line before ;;; propuesto`);
  return {
    fuentes,
    propuesto: body(main.get("propuesto")),
    solucion: body(main.get("solucion")),
    alternativas: parts
      .filter((part) => part.section === "alternativa")
      .map((part) => ({ nombre: part.nombre, codigo: body(part), line: part.start })),
    pruebas: body(main.get("pruebas")),
    lines: {
      propuesto: main.get("propuesto")?.start ?? 0,
      solucion: main.get("solucion")?.start ?? 0,
      pruebas: main.get("pruebas")?.start ?? 0,
    },
  };
}

function sectionNamed(name: string, where: string): SectionName {
  const section = SECTIONS.find((s) => s === name);
  if (section === undefined) {
    throw new ExerciseFormatError(
      `${where}: unknown section ;;; ${name} (expected propuesto, solucion, alternativa <nombre>, pruebas)`,
    );
  }
  return section;
}

/** The name of an alternative, checked against its place and the alternatives before it. */
function alternativeName(
  nombre: string | undefined,
  parts: readonly Part[],
  main: ReadonlyMap<SectionName, Part>,
  where: string,
): string {
  if (nombre === undefined) {
    throw new ExerciseFormatError(`${where}: ;;; alternativa needs a name (e.g. ;;; alternativa con-plegar)`);
  }
  if (!ALTERNATIVE_NAME.test(nombre)) {
    throw new ExerciseFormatError(`${where}: alternative name "${nombre}" is not kebab-case (e.g. con-plegar)`);
  }
  if (!main.has("solucion") || main.has("pruebas")) {
    throw new ExerciseFormatError(`${where}: ;;; alternativa ${nombre} must go between ;;; solucion and ;;; pruebas`);
  }
  if (parts.some((part) => part.section === "alternativa" && part.nombre === nombre)) {
    throw new ExerciseFormatError(`${where}: alternative ${nombre} appears twice`);
  }
  return nombre;
}

/** "HtDP2e-ej-2, CHI-EJ-1.14; L99-P01" -> ["HtDP2e-ej-2", "CHI-EJ-1.14", "L99-P01"] */
export function splitSources(text: string): string[] {
  return text
    .split(/[,;]/)
    .map((s) => s.replace(/`/g, "").trim())
    .filter((s) => s !== "" && s !== "—" && s !== "-");
}
