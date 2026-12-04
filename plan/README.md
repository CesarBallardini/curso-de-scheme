# Plan del curso de Scheme

Curso en castellano para estudiantes de segundo año que se inician en la programación funcional.
Se publica como sitio VitePress donde cada ejemplo y cada ejercicio se edita y se ejecuta en el
navegador (**Ejecutar**), y los ejercicios se comprueban con pruebas ocultas (**Verificar**).

Organización: **Parte → Capítulo → Sección**.

| Parte | Tema | Dialecto | Fuentes | Estado |
|---|---|---|---|---|
| I | Programación funcional pura (6 semanas) | R5RS sin efectos | MacLennan; *Teach Yourself Scheme in Fixnum Days* | [Plan detallado](parte-1.md) |
| II | Consolidación con proyectos; primeros efectos | R5RS + biblioteca de *Simply Scheme* | Harvey y Wright, *Simply Scheme* | Pendiente: notas abajo |
| III | Abstracción con datos, estado, evaluadores | R5RS/R7RS | SICP (`CesarBallardini/sicp-spanish`) | Pendiente: notas abajo |
| IV | Scheme avanzado: control | R7RS + `call/cc` | Fixnum Days caps. 13–15; SICP 4.3–4.4 | Pendiente: notas abajo |

Otros documentos de esta carpeta:

- [Programa de Paradigmas de Programación (UTN)](utn-paradigmas-programa.md): contenidos mínimos,
  programas por facultad regional y lenguaje de la unidad funcional.
- [Bibliografía comentada](bibliografia.md): quince libros ordenados por importancia, qué tomar de
  cada uno para cada parte, licencias y recursos en castellano.
- [Los problemas L-99 en la Parte I](l-99.md): los 88 problemas, agrupados por capítulo, como ejemplo
  o como ejercicio.
- [Comparativa de generadores de sitio](comparativa-sitio.md): VitePress frente a MkDocs Material.
- [Comparativa de entornos de ejecución](comparativa-runtimes.md): MiniScheme (WebRacket), Guile Hoot y
  Jupyter, con los resultados de las pruebas de concepto de `spikes/`. **Decisión: Hoot 0.9.0,
  fijado.**
- [Cursos anteriores y material de la FRSF](cursos-anteriores.md): enfoque, formatos de ejercicio
  para Verificar, ejercicios por sección de la Parte I, equivalencias entre fuentes, huecos y
  decisiones pendientes para el autor.
- [Banco de ejercicios](banco-de-ejercicios/): inventarios por fuente con el mismo formato de nueve
  columnas (id, descripción, tema, tipo, dificultad, efectos, duplicado de, ubicación, URL). Hay
  ocho hechos: MIT 6.001, Berkeley CS61A/CS3, HtDP e Indiana, cursos en castellano, TSPL4 (205 filas),
  Fixnum Days (113 filas), MacLennan (860 filas, 630 en la Parte I) y los ejercicios resueltos paso
  a paso de `programacion-drracket` (18 filas; modelo de las páginas de soluciones).
- Catálogo de la Parte I (`catalogo-parte-1/capitulo-NN.md`, por hacer): asigna cada ítem de las
  fuentes a un ítem del curso, con su rol (ejemplo en el texto, ★ o práctica). `make catalogo`
  comprueba que no falte ninguno.

## Estado (30/11/2026)

- **Decidido:**
  - **Entorno de ejecución:** Guile Hoot 0.9.0.
  - **Alcance:** la Parte I usa **todos** los ejercicios y ejemplos disponibles para ella.
  - **Formato de ejemplos y ejercicios:** el que fija el `README.md` («Un ejemplo», «Un ejercicio»).
  - **Herramientas:** TypeScript con arquitectura de puertos y adaptadores, Vitest, QuickPickle
    (BDD), ESLint, Prettier, Stryker y un `Makefile` como punto de entrada.
- **Construido:** la infraestructura (fase A). El entorno Hoot está en `hoot/`, con cinco parches a
  Hoot 0.9.0 (`set!` bajo `eval`, la escritura de números inexactos, `round`, la escritura de
  complejos y `rational?`). Están también el sitio
  VitePress con los bloques ejecutables, la biblioteca del curso, los verificadores, las pruebas
  (unitarias, de Hoot, Gherkin en Chromium, cobertura, mutación y rendimiento) y la CI. El
  `README.md` del repositorio lo describe; `make check` lo verifica.
- **Después, un capítulo a la vez y con revisión al final de cada uno:**
  1. El catálogo.
  2. El capítulo 1.
  3. Los capítulos 2 a 6.

## Hilo conductor

1. **Parte I** enseña a pensar con valores: cada expresión denota un valor, y un nombre se puede
   reemplazar por su valor sin cambiar el significado (transparencia referencial). No hay
   asignación, ni secuencias, ni entrada/salida. El ritmo de la primera semana sigue a Fixnum Days
   (arranque rápido); el enfoque sigue a MacLennan: primero funciones de primer orden sobre datos,
   después funciones de orden superior, y al final evaluación diferida y cálculo lambda (semana 6),
   para cubrir el programa de Paradigmas de Programación de UTN
   ([utn-paradigmas-programa.md](utn-paradigmas-programa.md)).
2. **Parte II** practica lo aprendido con programas más grandes y presenta, con cuidado, los
   efectos: entrada/salida, vectores mutables, estado.
3. **Parte III** recorre SICP: abstracción con datos, el modelo de entornos, flujos y el evaluador
   metacircular.
4. **Parte IV** trata el control como objeto de estudio: continuaciones, búsqueda no determinista,
   un Prolog pequeño y trampolines.

## Parte II — *Simply Scheme* (pendiente)

Ideas generales:

- La biblioteca de palabras y oraciones (`word`, `sentence`, `first`, `butfirst`, `every`, `keep`,
  `accumulate`) se precarga en el entorno de ejecución. Es una abstracción de datos amable que repasa
  la Parte I desde otro ángulo. Su código (`simply.scm`, versión 3.13) se distribuye bajo GPL v2
  (apéndices A y D del libro), así que se puede publicar en el sitio con su aviso de licencia. El
  texto del libro, en cambio, es solo para uso personal.
- *Simply Scheme* se superpone con la Parte I en sus partes I–IV (funciones, composición, orden
  superior, recursión). Se toman sus **proyectos** como práctica integradora: puntaje de manos de
  bridge y de póker, ta-te-tí (cap. 10), números enormes en letras, el reconocedor de patrones
  (cap. 16).
- Parte V del libro (listas, árboles, implementación de funciones de orden superior) como puente hacia
  la abstracción con datos.
- Parte VI del libro (programación secuencial: entrada/salida, archivos, vectores, la planilla de
  cálculo, la base de datos): **primera aparición de los efectos**. Se explica qué se pierde (la
  transparencia referencial) y qué se gana.
- Abierto: cuántas semanas; qué capítulos de las partes I–IV del libro se saltean.

## Parte III — SICP (pendiente)

Ideas generales, por capítulo de SICP:

- **Cap. 1** (procedimientos y procesos): repaso rápido. La Parte I ya cubre casi todo; se rescatan los
  procesos recursivos frente a los iterativos, el orden de crecimiento y los procedimientos como valores
  de retorno (método de Newton, punto fijo).
- **Cap. 2** (abstracción con datos): números racionales, barreras de abstracción, datos jerárquicos,
  datos simbólicos (derivación simbólica, conjuntos), representaciones múltiples y operaciones
  genéricas (dirigidas por datos, paso de mensajes).
- **Cap. 3** (modularidad, objetos y estado): asignación y estado local, el **modelo de entornos**,
  datos mutables (colas, tablas), y **flujos** de SICP 3.5, que retoman lo visto en la semana 6 de la
  Parte I (flujos con `delay`/`force`) y lo combinan con estado. La concurrencia se menciona, no se
  desarrolla.
- **Cap. 4** (abstracción metalingüística): el evaluador metacircular y la evaluación perezosa. Las
  secciones 4.3 (`amb`) y 4.4 (programación lógica) pasan a la Parte IV.
- **Cap. 5** (máquinas de registros): abierto; probablemente fuera del curso.
- Los ejercicios de SICP que ya usa la Parte I (1.3, 1.5, 1.6, 1.16, 1.41–1.43, 2.27, 2.29, 2.32,
  2.54, 2.56) se repiten en la Parte III, en el contexto de SICP, para que la Parte III se sostenga
  sola.
- La traducción de `sicp-spanish` está en curso (cap. 1 traducido por FedeHC, cap. 2 empezado): los
  capítulos sin traducir se leen en inglés o se traducen a medida que se necesitan.

## Parte IV — Scheme avanzado (pendiente)

Ideas generales:

- **Estilo de paso de continuaciones (CPS)**: transformar a mano funciones recursivas a CPS; la
  continuación como "el resto del cálculo"; CPS y recursión de cola.
- **`call/cc`**: salidas tempranas, generadores, corrutinas (Fixnum Days cap. 13, *Jumps*), motores
  (cap. 15, *Engines*). `dynamic-wind`.
- **No determinismo**: el operador `amb` con `call/cc` (Fixnum Days cap. 14) y el evaluador `amb` de
  SICP 4.3; acertijos lógicos con vuelta atrás.
- **Un ejemplo de Prolog**: un intérprete pequeño de cláusulas de Horn en Scheme, con unificación
  (MacLennan 5.10) y vuelta atrás con continuaciones de éxito y de fracaso, o el sistema de consultas
  de SICP 4.4. Se conecta con el curso de Prolog.
- **Trampolines**: recursión de cola en un anfitrión que no la tiene; un intérprete trampolinado;
  relación con CPS.
- El entorno de ejecución del sitio tiene que soportar `call/cc` reentrante: es un criterio de la
  comparativa de entornos.
- **Macros: solo higiénicas.** Se enseñan con `syntax-rules` (R5RS/R7RS) y, si hace falta más
  poder, `syntax-case` (R6RS). **No se usa `define-macro`** ni el cap. 8 de Fixnum Days, que se basa
  en ella y no es higiénica. Fuentes: TSPL4 (Dybvig, 2009: 3.1 y cap. 8), R7RS-small §4.3 (2013) y
  PLAI 3.ª ed. (Krishnamurthi, 2022: macros como desazucarado). El `amb` del cap. 14 de Fixnum Days
  también está escrito con `define-macro`: se reescribe con `syntax-rules`.
- Abierto: dónde van las macros. La bibliografía recomienda ubicarlas al final de la Parte III,
  después del evaluador metacircular, como desazucarado.
