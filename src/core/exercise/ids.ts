// Course ids and the file names that carry them.
//   exercise  ejercicios/capitulo-01/1-5-01-area-circulo.scm  id 1-5-01
//   example   ejemplos/capitulo-01/1-1-hola.scm               id 1-1-hola

const EXERCISE_FILE = /^(\d+-\d+-\d+)-[a-z0-9-]+\.scm$/;
const EXAMPLE_FILE = /^(\d+-\d+-[a-z0-9-]+)\.scm$/;
const EXERCISE_ID = /^\d+-\d+-\d+$/;
const EXAMPLE_ID = /^\d+-\d+-[a-z0-9-]+$/;

export function exerciseIdOf(fileName: string): string | null {
  return EXERCISE_FILE.exec(fileName)?.[1] ?? null;
}

export function exampleIdOf(fileName: string): string | null {
  return EXAMPLE_FILE.exec(fileName)?.[1] ?? null;
}

export function isExerciseId(id: string): boolean {
  return EXERCISE_ID.test(id);
}

export function isExampleId(id: string): boolean {
  return EXAMPLE_ID.test(id);
}

/** "1-5-01" -> "capitulo-01" */
export function chapterDirOf(id: string): string {
  const chapter = Number.parseInt(id, 10);
  return `capitulo-${String(chapter).padStart(2, "0")}`;
}
