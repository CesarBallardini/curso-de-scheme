# Curso de Scheme

[![Ejemplos](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/ejemplos.yml/badge.svg?branch=main)](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/ejemplos.yml)
[![Texto](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/texto.yml/badge.svg?branch=main)](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/texto.yml)
[![Sitio](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/sitio.yml/badge.svg?branch=main)](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/sitio.yml)
[![Mutación](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/mutacion.yml/badge.svg?branch=main)](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/mutacion.yml)
[![Rendimiento](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/rendimiento.yml/badge.svg?branch=main)](https://github.com/CesarBallardini/curso-de-scheme/actions/workflows/rendimiento.yml)
[![Curso: katra.ballardini.com.ar/curso-de-scheme](https://img.shields.io/badge/curso-katra.ballardini.com.ar%2Fcurso--de--scheme-blue)](https://katra.ballardini.com.ar/curso-de-scheme/)
[![Guile Hoot 0.9.0](https://img.shields.io/badge/Guile%20Hoot-0.9.0-orange)](https://spritely.institute/hoot/)
[![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-green)](LICENSE)

Curso de programación funcional con Scheme, en castellano, para estudiantes de segundo año que no
conocen el paradigma. Está pensado para la unidad funcional de Paradigmas de Programación de la
Universidad Tecnológica Nacional (UTN). Se publica como sitio estático con VitePress en
<https://katra.ballardini.com.ar/curso-de-scheme/>.

Cada ejemplo y cada ejercicio es un bloque editable que se ejecuta en el navegador: Scheme está
compilado a WebAssembly con Guile Hoot y corre en la computadora del estudiante, sin servidor. El botón
**Ejecutar** muestra el valor de cada forma, como el REPL; **Verificar** ejecuta las pruebas ocultas del
ejercicio; **Detener** corta un programa que no termina; **Restaurar** devuelve el código original.
En el editor, Ctrl+Intro ejecuta y Ctrl+\ (Cmd+\ en Mac) escribe `λ`, como en DrRacket. Un bloque
cuyo código tiene `λ` (términos del cálculo lambda como datos) suma un botón `λ` junto a Ejecutar, y
en su editor la tecla `\` escribe `λ`, salvo en un carácter (`#\a`), en una cadena y en un
comentario: así se escribe con cualquier distribución de teclado, también las que piden AltGr.

El curso se distribuye bajo la licencia MIT. Los libros que se citan conservan su propia licencia: se
los cita y se sigue su enfoque, y no se los reproduce (ver `libros/README.md`).

## Estado

Está construida la infraestructura (fase A): el sitio, los bloques ejecutables, la biblioteca del curso,
los verificadores y la integración continua. El texto está en preparación: los capítulos 1 a 8 de la
Parte I están escritos y cerrados, cada uno con su catálogo (el 7 y el 8 son los dos primeros de los
cuatro proyectos). Los capítulos 9 y 10, los otros proyectos, están planificados, con su catálogo en
borrador, y sus secciones se publican a medida que se escriben: del 9 están las secciones 9.1 a 9.7.
El plan del curso está en `plan/`.

| Parte | Tema | Fuentes principales |
|---|---|---|
| I | Programación funcional pura, R5RS, sin efectos laterales | MacLennan; *Teach Yourself Scheme in Fixnum Days* |
| II | Pendiente | Harvey y Wright, *Simply Scheme* |
| III | Pendiente | SICP |
| IV | Scheme avanzado: CPS, `call/cc`, `amb`, un Prolog pequeño, trampolines | |

## Requisitos

En la computadora propia alcanza con **Docker**, **[uv](https://docs.astral.sh/uv/)** y **GNU make**.
En Windows, los comandos se ejecutan desde Git Bash. No hace falta Node ni Guile instalados:

- Node 24, npm, VitePress, Vitest, ESLint y Prettier corren en una imagen que el `Makefile` construye
  la primera vez que la necesita: `tools/node/Dockerfile` agrega npm 12 a la imagen `node:24`,
  fijada por digest. Los únicos scripts de instalación que npm ejecuta son los de esbuild, aprobados
  con su versión en `allowScripts` (`package.json`);
- Playwright y Chromium (para `make bdd`) corren en la imagen que construye
  `tools/node-playwright/Dockerfile`: la de Node más el Chromium sin interfaz de Playwright y sus
  bibliotecas, en la versión de `playwright` de `package.json`;
- Guile Hoot 0.9.0 corre en la imagen que construye `hoot/Dockerfile`;
- Racket 9.0 con R5RS (para `make racket`) corre en la imagen que construye
  `tools/node-racket/Dockerfile`: la de Node más Racket 9.0 mínimo y los paquetes `r5rs-lib` y
  `lazy` (este, para el ejemplo `#lang lazy` de la 6.7), instalados del catálogo de la versión 9.0;
- las herramientas de Python (pre-commit, commitizen y los conversores de `libros/`) se ejecutan con
  `uv run --frozen`, en las versiones de `uv.lock`.

La preparación, una sola vez después de clonar el repositorio:

```bash
make install        # node_modules (en Docker), .venv desde uv.lock y los hooks de git
make                # la lista de objetivos, con una línea cada uno
```

## Organización del repositorio

```text
docs/                       el sitio (VitePress)
  .vitepress/config.mts     configuración: idioma, base, barra lateral, búsqueda, el plugin del curso
  .vitepress/theme/index.ts la entrada del tema que lee VitePress: reexporta el de
                            src/adapters/vitepress/theme/
  public/hoot/              runner.wasm y los archivos de Hoot que sirve el sitio (make hoot)
  public/fuentes/juliamono/ la fuente del código, JuliaMono, y su licencia
  parte-1/capitulo-NN-*/    index.md (la portada del capítulo) y, por sección, seccion-N-M.md (el
                            texto, encadenado con prev/next), practica-N-M.md y soluciones-N-M.md
ejemplos/capitulo-NN/       N-M-nombre.scm: los ejemplos del texto, con su valor esperado
ejercicios/capitulo-NN/     N-M-KK-nombre.scm: enunciado, solución y pruebas de cada ejercicio
hoot/                       runner.scm, prelude.scm (la biblioteca), Dockerfile, build.sh, hoot.lock.json
racket/                     runner.rkt y shims.rkt: el mismo curso en Racket 9.0 con R5RS (make racket)
src/                        las herramientas y el tema del sitio, en TypeScript (ver «Arquitectura»)
  adapters/vitepress/theme/ el tema: EjecutorScheme.vue (el bloque ejecutable), EjecutorTerminos.vue
                            (el mismo bloque con el botón λ, para el código con λ), el editor CodeMirror,
                            PredecirValor.vue (las tablas de predecir, clasificar y escribir), los botones
                            de las columnas, el panel «Preguntar al curso», los diagramas de Mermaid
tests/                      las pruebas, en un árbol espejo de src/: la de src/X/Y.ts es tests/X/Y.test.ts
                            (Vitest); el sufijo dice quién la corre: .test.ts (make unit), .hoot.test.ts
                            (make unit-hoot) y .racket.test.ts (make unit-racket)
  ports/                    las pruebas de contrato de cada puerto (*.contract.ts)
  hoot/                     las de hoot/ (la biblioteca del curso, la lista de comprobación del runner)
  ejemplos/                 las de los ejemplos que no son R5RS (6-7-perezoso.rkt)
  support/, fixtures/       los dobles y los archivos de prueba
  bdd/                      especificaciones Gherkin en castellano y sus pasos (tests/bdd/pasos/)
  bench/                    mediciones de rendimiento (Vitest)
plan/                       el plan del curso, los inventarios de ejercicios de las fuentes y el
                            registro de desvíos respecto de R5RS (desvios-r5rs.md)
libros/                     los libros de referencia (no se versionan; ver libros/README.md)
spikes/                     las pruebas de concepto que eligieron el runtime (plan/comparativa-runtimes.md)
tools/                      conversores de libros y scripts auxiliares
tools/assistant/            las palabras clave del asistente (keywords.json) y cómo regenerarlas
```

### Un ejemplo

Un ejemplo es un archivo `ejemplos/capitulo-NN/N-M-nombre.scm`, donde `N-M` es la sección del texto que
lo presenta. Después de cada forma cuyo valor se quiere comprobar va un comentario `; ⇒ valor`, en la
misma línea o en las siguientes, con el valor tal como lo escribe el REPL. `; ⇒ error` indica que la
forma debe producir un error. `make ejemplos` compara cada valor con el que produce `runner.wasm`.

```scheme
(+ 1 2)          ; ⇒ 3
(define x 4)
(* x x)          ; ⇒ 16
(car '())        ; ⇒ error
```

### Un ejercicio

Un ejercicio es un archivo `ejercicios/capitulo-NN/N-M-KK-nombre.scm`, donde `N-M-KK` es su
identificador (sección `N.M`, ejercicio `KK`). Empieza con la línea `; fuentes:` (los identificadores
de los inventarios de `plan/`, separados por comas) y tiene tres secciones, en este orden, más cero
o más soluciones alternativas entre `solucion` y `pruebas`:

```scheme
; fuentes: C311-a0-3, C311-a0-2, C311-a0
;;; propuesto
; Una aproximación de π, con nombre.
(define pi 3.141592653589793)

; El área del círculo de radio dado.
(define (area-circulo radio)
  ...)
;;; solucion
(define pi 3.141592653589793)

(define (area-circulo radio)
  (* pi radio radio))
;;; alternativa con-cuadrado
(define pi 3.141592653589793)

(define (cuadrado x)
  (* x x))

(define (area-circulo radio)
  (* pi (cuadrado radio)))
;;; pruebas
(probar-aprox "radio cero" (area-circulo 0) 0 1e-9)
(probar-aprox "radio uno" (area-circulo 1) 3.141592653589793 1e-9)
(probar-aprox "radio dos" (area-circulo 2) 12.566370614359172 1e-9)
(probar-aprox "radio fraccionario" (area-circulo 1/2) 0.7853981633974483 1e-9)
```

- `propuesto` es el código que el estudiante ve en el bloque; `...` marca lo que tiene que completar.
- `solucion` aparece en la página de soluciones.
- `alternativa <nombre>` es otra solución completa, para «Otras soluciones». El nombre va en
  kebab-case y no se repite en el archivo. Puede haber varias, todas entre `solucion` y `pruebas`.
- `pruebas` son las pruebas ocultas que ejecuta **Verificar**, al menos tres. `make ejercicios` las
  ejecuta contra la solución y contra cada alternativa, cada una en una evaluación nueva, y nombra la
  alternativa que falla. `make pureza` y `make parte-1` leen el archivo entero, alternativas incluidas.

### La biblioteca del curso

`hoot/prelude.scm` se carga antes de cada ejecución, en el navegador y en los verificadores. Exporta
solo estos nombres; sus auxiliares (`%probar`, …) quedan fuera del alcance del estudiante:

| Forma | Qué hace |
|---|---|
| `(probar descripción expresión esperado)` | pasa si `expresión` es `equal?` a `esperado` |
| `(probar-aprox descripción expresión esperado tolerancia)` | pasa si la expresión es un número a distancia `tolerancia` o menos de `esperado` |
| `(probar-error descripción expresión)` | pasa si evaluar la expresión produce un error |
| `(sort lista menor?)` | la lista ordenada según `menor?`; es estable (los elementos equivalentes conservan su orden) |
| `(aleatorio semilla n)` | el par `(k . siguiente-semilla)`, con `0 ≤ k < n`: azar puro, que se pasa de llamada en llamada (Park–Miller) |

Las tres formas de prueba son sintaxis: no evalúan la expresión antes de tiempo, de modo que un error
cuenta como una prueba fallida (o como acierto, en `probar-error`) y no interrumpe las siguientes. Cada
prueba informa `✔ descripción` o `✘ descripción: se obtuvo X, se esperaba Y`, y **Verificar** termina con
`Todas las pruebas pasaron (n de m).` o `Pruebas correctas: n de m.`.

### Un bloque de código del texto

El plugin del curso para markdown-it (`src/adapters/markdown-it/`) convierte el Markdown de `docs/` así:

| En el Markdown | En el sitio |
|---|---|
| un bloque `` ```scheme `` | un bloque ejecutable (Ejecutar, Detener, Restaurar); si el código tiene `λ`, además el botón `λ` y `\` → `λ` en el editor |
| `` ```scheme sin-ejecutar `` | código resaltado, sin ejecutar; puede mostrar `do`, `for-each`, `eval`, macros y nombres no definidos, como el esquema `(define (nombre parámetros) cuerpo)` |
| un bloque `scheme` dentro de `::: contraejemplo` | código resaltado, sin ejecutar ni pasar por `make pureza` |
| `` ```haskell ``, `` ```ocaml ``, … | código resaltado, como en VitePress |
| `::: ejemplo N-M-nombre [título]` … `:::` | el texto del contenedor y el archivo `ejemplos/…/N-M-nombre.scm`, ejecutable |
| `::: ejercicio N-M-KK [título]` … `:::` | el enunciado (el texto del contenedor) y la sección `propuesto`, con Verificar |
| `::: predecir N-M-KK [título]` … `:::` | el enunciado y las tablas del archivo (`;;; predecir`, `;;; clasificar`, `;;; escribir`): cada fila se corrige en el momento, con su botón o con Enter; los menús, al elegir |
| `::: solucion N-M-KK` … `:::` | la explicación y la sección `solucion`, con Verificar, y las tablas con sus valores y notas |
| `::: solucion N-M-KK nombre [título]` … `:::` | la explicación y la sección `alternativa nombre`, con Verificar |
| `::: actividad [título]`, `::: plantilla`, `::: haskell`, `::: contraejemplo` | los recuadros del curso; el título por omisión es «Actividad», «Plantilla», «La misma idea en Haskell / ML» y «Contraejemplo (no se ejecuta)» |
| `$…$` en una línea, `$$…$$` en líneas propias | una fórmula compuesta con KaTeX al construir el sitio |
| `` ```mermaid `` | un diagrama de Mermaid, dibujado en el navegador; las etiquetas aceptan KaTeX (`"$$\to_\beta$$"`) |
| `` ```dot `` | un diagrama de Graphviz, dibujado en SVG al construir el sitio |
| `` ```dot cajas `` | un diagrama de cajas y punteros (ver más abajo) |

Un identificador que no corresponde a ningún archivo, o una alternativa que el archivo no tiene, hace
fallar `make docs`, igual que un enlace roto. También lo hacen una fórmula que KaTeX no puede leer y un
diagrama `dot` con un error o una advertencia de Graphviz: Graphviz entrega el dibujo aunque haya
perdido una flecha, y solo lo advierte. La única advertencia admitida es la del ancho de un carácter no
ASCII, como ⏚, que el navegador dibuja con la fuente del curso. En `::: solucion`, la segunda palabra, si la hay, siempre
nombra una alternativa; el título va después.

```markdown
::: ejercicio 1-5-01 Área del círculo
Escribir el procedimiento `area-circulo`, que recibe el radio y devuelve el área.
:::
```

Las preguntas de «predecir el valor», de clasificación y de «escribir una expresión» van en tablas,
al final del archivo del ejercicio (solas, o después de su código):

```scheme
; fuentes: ST98-PS1-T1
; Enunciado opcional.
;;; contexto
(define base 8)
;;; predecir
(+ base 4)          ; ⇒ 12
; Los comentarios que siguen al ⇒ explican la fila (solo en las soluciones).
(define lado 3)
perimetro           ; ⇒ error
; contraejemplo
(cond (> 2 5) 1 2)  ; ⇒ 2
;;; clasificar
; opciones: expresión, definición, error
(define "z" 3)      ; ⇒ error
;;; escribir
; ? El tercer elemento de l, solo con car y cdr.
(car (cdr (cdr l)))
```

- **`predecir`:** una forma con `; ⇒ v` es una pregunta; sin `⇒`, un paso de la sesión. La fila
  se evalúa después del contexto y de los `define` anteriores. El estudiante escribe el valor como
  lo escribe el intérprete, o `error`, `no-termina`, `procedimiento`, `promesa` (el valor de un
  `delay`) o `nada`. Un procedimiento o una promesa dentro de una lista no tiene respuesta: la fila
  pregunta otra cosa, como `(primeros 3 f)` en lugar del flujo `f`. «Ver el valor» muestra el
  resultado; la fila deja de contar.
- **`clasificar`:** cada fila es un menú con las `opciones`; no se evalúa. Una cadena se muestra
  como texto.
- **`escribir`:** el estudiante escribe una expresión cuyo valor tiene que ser el de la expresión
  del archivo. Las restricciones de forma («solo con car y cdr») no se comprueban: la solución lo
  dice.
- **`; contraejemplo`** antes de una fila: una trampa que las reglas de la Parte I prohíben a
  propósito; `make pureza` y `make parte-1` la saltean.
- **`; comparar: alfa`** o **`; comparar: beta`**, antes de la primera fila de una tabla
  `predecir` o `escribir` (no de `clasificar`), compara términos del cálculo lambda escritos como
  datos (capítulo 6). Un término es `(λ x M)`, con un solo parámetro, una aplicación `(M N)` (con
  más elementos se lee currificada, `((M N1) N2)`), un símbolo o un número, que es una constante
  (nunca se liga ni se reduce). Solo `λ` liga, no `lambda`.
  - `alfa`: la respuesta vale si es igual al valor salvo el nombre de las variables ligadas:
    `(λ y y)` por `(λ x x)`, nunca `(λ y (λ y y))` por `(λ x (λ y x))`. Para pedir un término
    exacto: el que queda después de un paso β, de una sustitución, de un renombre.
  - `beta`: la respuesta vale si los dos términos llegan a formas normales β α-equivalentes, en
    orden normal y con sustitución sin captura (un ligador que capturaría una variable libre se
    renombra `y1`, `y2`, …). El trabajo está acotado: 1000 pasos de reducción y 2000 nodos
    (`MAX_STEPS` y `MAX_SIZE` de `src/core/predict/beta.ts`); un término que llega al límite da ✗
    con una pista, salvo que los dos sean α-equivalentes tal como están escritos. Para «escribir un
    término que se comporte como…», donde vale cualquier término β-equivalente.
  - Lo que no es un término (`(λ x)`, `(λ (x) x)`, una cadena) se compara como dato, con los
    términos de adentro salvo α: nunca da un error. Bajo `alfa`, una lista de términos se compara
    término por término; bajo `beta`, una lista que no empieza con `λ` es una aplicación.
  - En las casillas de una tabla marcada, `\` se convierte en `λ` al teclearlo, y un botón `λ`
    junto a cada casilla lo escribe en el cursor. En las demás tablas `\` queda como está (`#\a`).
  - `make ejercicios` sigue pidiendo el `⇒` exacto, como lo escribe Hoot; en una tabla `beta`,
    también avisa si un término esperado no llega a una forma normal dentro de los límites.
  - η y δ no están: se agregan cuando una sección los necesite.
- Los valores no viajan en la página; las opciones correctas y las expresiones de `escribir`, sí,
  codificadas. `make ejercicios` comprueba cada `⇒` con Hoot.

### Diagramas de cajas y punteros

Los pares y las listas se dibujan con una sola convención, desde la sección 1.3 (listas en el
capítulo 3, árboles en el 4). Cada par es una caja de dos mitades cuadradas: la izquierda es el `car`
y la derecha el `cdr`. Un átomo se escribe dentro de su mitad; un par se señala con una flecha que
sale del centro de la mitad, marcado con un punto. La lista vacía `'()` también se señala, como la
conexión a tierra de un circuito: la mitad queda vacía, con su punto, y un trazo corto baja hasta el
símbolo ⏚, sin punta de flecha (⊥ queda para un cómputo que no termina, en el capítulo 6).

En un bloque `` ```dot cajas `` cada par se escribe con la etiqueta corta `"<car> 1|<cdr> ⏚"`: no hay
que escribir HTML. El plugin la convierte en una tabla de dos celdas con los puertos `car` y `cdr` (una
etiqueta HTML de Graphviz, con su texto escapado), y cada ⏚ de una mitad, en una mitad vacía con un
trazo hasta un símbolo ⏚ propio, debajo. Las flechas que escribe el autor salen de `nodo:car:c` o
`nodo:cdr:c`. Los pares de una misma lista van en una fila, con `{ rank=same; … }`, y lo que señala
un `car` queda debajo. Así se dibuja `((1 2) 3)`:

```dot cajas
digraph {
  { rank=same; a1 a2 }
  { rank=same; b1 b2 }
  a1 [label="<car> |<cdr> "]
  a2 [label="<car> 3|<cdr> ⏚"]
  b1 [label="<car> 1|<cdr> "]
  b2 [label="<car> 2|<cdr> ⏚"]
  a1:cdr:c -> a2
  a1:car:c -> b1
  b1:cdr:c -> b2
}
```

El estilo (`BOX_AND_POINTER_STYLE` en `src/core/diagrams/dot-style.ts`) fija el resto: el punto en la
cola de cada flecha, el tamaño de las mitades, la separación entre pares y la fuente. No se usa
`shape=record`: Graphviz pierde la flecha entre dos registros vecinos de una misma fila, justo la
flecha del `cdr` de una lista. `tests/adapters/vitepress/site-build.test.ts` construye este ejemplo y los de
`docs/notacion.md`, y comprueba que el dibujo tiene una flecha por cada `->` del código y un trazo
por cada ⏚.

Graphviz calcula el tamaño del texto con las medidas de Courier, que tiene el mismo ancho de carácter
que JuliaMono (0,6 em); el SVG nombra JuliaMono y dibuja las líneas y el texto con el color del texto
de la página, en modo claro y en modo oscuro.

## Funciones del sitio

- **Botones de las columnas**: dos botones de la barra de navegación, uno al principio de su
  contenido, junto a la barra lateral, y otro al final, ocultan y muestran la barra lateral (desde
  960 px de ancho) y el índice de la página (desde 1280 px), para que el texto use todo el ancho.
  Su ícono es una ventana con la franja de la columna, llena mientras se ve; mientras la columna está
  oculta, el botón queda presionado y más tenue. La elección se recuerda en el navegador y vale para
  todas las páginas (`BotonColumna.vue`, `src/core/site/columns.ts`).
- **Búsqueda**: la búsqueda local de VitePress lee el castellano sin tildes ni mayúsculas, no indexa
  las palabras vacías ni las páginas `soluciones*.md` (ni una página con `search: false`), y muestra
  los resultados en el orden de la barra lateral. VitePress no tiene una opción para ese orden: un
  plugin de Vite parcha `VPLocalSearchBox.vue` al construir, y la construcción falla si una versión
  nueva de VitePress cambia la línea parchada (`src/adapters/vitepress/search.ts`).
- **Preguntar al curso** (`docs/asistente.md`): un panel que responde con las secciones del curso que
  tratan una pregunta y sus fragmentos más cercanos. Busca con BM25 sobre el texto de cada sección, su
  título y palabras clave escritas de antemano, en un Web Worker y sin servidor; las páginas de
  soluciones no se indexan. En Chrome, si el modelo de lenguaje integrado del navegador ya está en el
  equipo (Prompt API), agrega una respuesta escrita con citas a los fragmentos. El índice,
  `asistente/indice.json`, se escribe al construir el sitio (`src/adapters/vitepress/`), y las palabras
  clave están en `tools/assistant/keywords.json` (ver `tools/assistant/README.md`). El panel se abre
  antes de cargar su código: si la carga falla (una página vieja que pide un archivo que una
  publicación nueva reemplazó), lo dice, y el próximo clic vuelve a intentarlo
  (`src/adapters/assistant/retrying-loader.ts`).
- **Fórmulas y diagramas, sin CDN**: KaTeX compone las fórmulas al construir y su hoja de estilos va con
  el sitio; Mermaid se carga desde el propio sitio solo en las páginas que tienen un diagrama; Graphviz
  (WebAssembly) dibuja los `dot` al construir.
- **Fuente del código: JuliaMono 0.63.2** (SIL Open Font License 1.1), servida desde
  `docs/public/fuentes/juliamono/` con su `LICENSE`, en los bloques de código, el editor y los
  diagramas. Tiene ⏚, ⊥, λ, → y ⇒. Se sirven los archivos del autor sin modificar: el subconjunto
  latino (27 KB), declarado con un `unicode-range` igual a sus caracteres, y la fuente completa (1 MB),
  que el navegador descarga solo cuando la página muestra un carácter que el latino no tiene (λ, ⊥, ⏚).
  Lo mismo para la negrita. Tras actualizar la fuente, el rango se recalcula con
  `uv run --frozen --group fuentes python -I tools/font-unicode-range.py <archivo.woff2>`.

## Arquitectura

Las herramientas siguen una arquitectura de puertos y adaptadores. El núcleo no conoce Hoot, el
sistema de archivos ni Vue. Por eso los mismos casos de uso sirven a los verificadores de línea de
comandos, al componente del sitio y a las pruebas.

```mermaid
flowchart LR
  subgraph conductores[Adaptadores conductores]
    cli[src/adapters/cli<br/>make ejemplos, pureza, …]
    vue[EjecutorScheme.vue<br/>y el tema]
    asis[PreguntarAlCurso.vue<br/>assistant/browser.ts]
    mdit[src/adapters/markdown-it<br/>make docs]
  end
  subgraph app[src/application]
    casos[verificar un ejercicio,<br/>ejecutar ejemplos y ejercicios,<br/>aplicar reglas, revisar el catálogo,<br/>comparar Hoot con Racket,<br/>preguntar al curso]
  end
  subgraph core[src/core: funciones puras]
    nucleo[lector de S-expresiones, reglas,<br/>formato de ejercicios, mensajes]
  end
  subgraph puertos[src/ports]
    p1[SchemeEvaluator, Stoppable]
    p2[ExerciseSource, ExampleSource,<br/>PageSource, PlanSource, FileExistence]
    p3[Reporter]
    p4[SearchService, AnswerWriter,<br/>ConversationStore, ExchangeView]
  end
  subgraph conducidos[Adaptadores conducidos]
    hn[hoot-node<br/>worker_threads]
    rn[racket-node<br/>proceso hijo]
    hw[hoot-worker<br/>Web Worker]
    fs[fs: archivos del repositorio]
    rep[reporters: consola, JSON]
    as[assistant: Web Worker,<br/>Prompt API, sessionStorage]
  end
  cli --> casos
  vue --> casos
  asis --> casos
  mdit --> nucleo
  casos --> nucleo
  casos --> puertos
  hn -.implementa.-> p1
  rn -.implementa.-> p1
  hw -.implementa.-> p1
  fs -.implementa.-> p2
  rep -.implementa.-> p3
  as -.implementa.-> p4
```

- `src/core`: funciones puras (el lector de S-expresiones, las reglas de pureza y de R5RS, el formato
  de los ejercicios, los mensajes en castellano). No importa nada de afuera.
- `src/ports`: las interfaces que necesitan los casos de uso.
- `src/application`: los casos de uso, que reciben sus puertos como parámetros.
- `src/adapters`: Hoot bajo Node y en el navegador, Racket como proceso hijo, el sistema de
  archivos, markdown-it, Graphviz, los ganchos de VitePress (el índice del asistente y el orden de
  la búsqueda), el asistente (su Web Worker, la Prompt API y `sessionStorage`), los reporteros y la
  línea de comandos.
- Las raíces de composición, donde se construyen los adaptadores, son los programas de
  `src/adapters/cli/`, `src/adapters/markdown-it/course-plugin.ts` (que usa
  `docs/.vitepress/config.mts`), el tema (`src/adapters/vitepress/theme/index.ts`, que
  `docs/.vitepress/theme/index.ts` reexporta) y el asistente (`src/adapters/assistant/browser.ts` en
  la página y `worker.ts` en su Web Worker).

La regla de dependencias está escrita en `eslint.boundaries.ts` (`no-restricted-imports` por directorio)
y `tests/architecture.test.ts` comprueba que rechaza una importación hacia afuera. El núcleo y los
casos de uso se prueban con dobles (`tests/support/`). Las pruebas de contrato se ejecutan contra el
doble y contra los adaptadores reales, de modo que el doble se comporta como ellos:
`tests/ports/scheme-evaluator.contract.ts` contra el doble en memoria, `runner.wasm` y Racket, y
`tests/ports/sources.contract.ts` contra `MemorySources` y los archivos de `tests/fixtures/repo`.

Los tipos son estrictos (`tsconfig.json`: `strict`, `noUncheckedIndexedAccess`,
`exactOptionalPropertyTypes`, `noImplicitReturns`, `noUnusedLocals`, `noUnusedParameters`, entre
otras) y ESLint suma a `strictTypeChecked` reglas como `switch-exhaustiveness-check`,
`strict-boolean-expressions` y `strict-void-return`. Los componentes del tema son
`<script setup lang="ts">`, con las propiedades y los eventos declarados por tipo, referencias tipadas
y `useTemplateRef` para las de la plantilla (reglas de `eslint-plugin-vue`). Lo que llega de afuera (la conversación guardada en `sessionStorage`,
el índice del asistente, los archivos JSON, la respuesta de Racket, los datos de un componente) no se
convierte con un `as`: se comprueba con una guarda de tipo (`src/core/guards.ts`,
`src/core/assistant/validation.ts`) y lo que no tiene la forma esperada se descarta o es un error.

### SOLID, en la medida justa

| Principio | Dónde se ve |
|---|---|
| Responsabilidad única | cada módulo tiene un motivo para cambiar: el lector no conoce las reglas, las reglas no conocen los archivos, los mensajes no conocen Vue |
| Abierto/cerrado | las reglas (`PURITY_RULES`, `R5RS_RULES`), los reporteros y las directivas de Markdown son listas registradas: una regla o un recuadro nuevo se agrega sin tocar el código que los recorre |
| Sustitución de Liskov | las pruebas de contrato: el doble en memoria, `runner.wasm` y Racket cumplen las mismas ocho propiedades de `SchemeEvaluator`, y `MemorySources` se comporta como los archivos del repositorio |
| Segregación de interfaces | `SchemeEvaluator` está separado de `Stoppable` y `Closable`; hay un puerto por tipo de fuente (ejercicios, ejemplos, páginas, plan) |
| Inversión de dependencias | el núcleo y los casos de uso dependen solo de los puertos; los adaptadores se construyen solo en las raíces de composición |

### El runtime de Scheme

El runtime es **Guile Hoot 0.9.0**, fijado, elegido después de las tres pruebas de concepto de
`spikes/` (`plan/comparativa-runtimes.md`). `make hoot` compila `hoot/runner.scm` con la biblioteca del
curso en `docs/public/hoot/` y `make hoot-check` compara esos archivos con `hoot/hoot.lock.json`. El
`hoot/Dockerfile` construye Hoot desde sus fuentes, tomadas de la copia del autor en GitHub
(`CesarBallardini/hoot`, etiqueta `course-0.9.0-1` de la rama `fix/course-patches`; ver
`hoot/github-copy.md`): la versión 0.9.0 más un commit por cada uno de los trece defectos que
corrige. Las fuentes de la biblioteca de Hoot se compilan junto con el programa, y los defectos
corregidos son estos:

- un `set!` de una variable global dentro de `eval` fallaba (`compile-module-set` con los parámetros
  intercambiados);
- todo número inexacto de 10 o más con parte fraccionaria se escribía mal (`12.5` aparecía como
  `12.` seguido de un byte nulo) y uno negativo detenía el runtime. Lo descubrió una de las
  especificaciones Gherkin;
- `round` redondeaba las mitades hacia arriba y volvía inexacto un racional exacto
  (`(round 2.5)` daba `3.0` y `(round 5/2)` daba `3.0`, en lugar de `2.0` y `2`): ahora redondea
  al par y conserva la exactitud;
- un número complejo se escribía con `/` entre sus partes (`1.0/2.0i`): ahora se escribe
  `1.0+2.0i`;
- `rational?` respondía `#t` para un complejo no real (`(rational? (make-rectangular 2 3))`): ahora
  responde `#f`;
- `+` y `*` con un solo argumento lo devolvían sin comprobar que fuera un número (`(+ '(7 9))` daba
  `(7 9)`): ahora dan el mismo error de tipo que `(+ 0 '(7 9))`;
- `eval` leía como `#f` una variable cuya definición todavía no había corrido
  (`(define lista (cons 1 lista))` daba `(1 . #f)`): ahora da `variable no definida: lista` en el
  nivel superior y `variable no inicializada: y` en un `letrec` o una definición interna. La
  recursión mutua y los nombres usados dentro de un `lambda` que se aplica después siguen igual;
- un racional exacto se convertía en inexacto redondeando por separado el numerador y el
  denominador, así que `1.9999999999999998` se leía como `2.0`, `5e-324` como `0.0` y
  `(exact->inexact (* 1000 (expt 101/100 69)))` erraba en la última cifra: ahora se redondea una
  sola vez, al más cercano;
- `-0.0` se leía como `0.0`, y un literal que desborda, como `1e400`, se leía como un símbolo:
  ahora dan `-0.0` y `+inf.0`;
- las potencias de dos desde 2^52 se escribían con la mitad de su valor
  (`(exact->inexact (expt 2 53))` aparecía como `4503599627370496.0`);
- `gcd` daba 0 si uno de sus argumentos era 0 (`(gcd 9 0)` daba `0`, y por eso `(lcm 0 5)` dividía
  por cero): ahora dan `9` y `0`, como pide R5RS;
- `gcd` y `lcm` con un solo argumento lo devolvían tal cual (`(gcd -7)` daba `-7`): ahora dan su
  valor absoluto, porque R5RS pide un resultado no negativo.

`runner.scm`, además, evita otros defectos de `eval` (ver `spikes/hoot/README.md`).
`tests/hoot/runner-checklist.hoot.test.ts` es la lista de comprobación de la prueba de concepto,
convertida en prueba de regresión: se ejecuta de nuevo ante cualquier cambio de versión de Hoot.

### Racket 9.0 y el informe R5RS

Cada ejemplo y cada ejercicio de la Parte I se compara también con Racket 9.0 con R5RS, el
intérprete de DrRacket, y con el informe (ver `plan/parte-1.md`, «Decisiones»). `make racket` corre
en Hoot y en Racket cada programa que corren `make ejemplos` y `make ejercicios`, y compara:

- cada forma con `; ⇒` de un ejemplo (de `; ⇒ error`, solo que haya error);
- cada fila de `;;; predecir` (pasos y contraejemplos incluidos) y cada respuesta de
  `;;; escribir`, ejecutadas como las ejecuta la página;
- cada prueba de la `solucion` y de cada `alternativa`: si pasa y el valor obtenido.

Racket corre como un proceso hijo de larga vida, `racket/runner.rkt`, que recibe un programa por
línea y responde con el resultado de cada forma, en un espacio de nombres nuevo con R5RS y la
biblioteca del curso: `hoot/prelude.scm` sin cambios, más lo que toma de R7RS (`racket/shims.rkt`).
Lee y escribe como `plt-r5rs` (sin distinguir mayúsculas, pares sin llaves).

Las diferencias de impresión que no son desvíos se normalizan (`#<procedure:f>` es
`#<procedure>`, `|ABC|` es `ABC`, `#\xe1` es `#\á`). Cada diferencia restante tiene que ser un desvío
registrado en `plan/desvios-r5rs.md`: su columna **Clave** nombra el tipo de desvío, que una regla
de `src/core/deviations/rules.ts` reconoce, y **Dónde** lista los ids de los archivos donde
aparece. `make racket` falla con una diferencia de un tipo conocido en un archivo que la fila no
lista (e indica el id a agregar) y con una diferencia que ninguna regla reconoce (e imprime la fila
lista para pegar; falta escribir la regla). Lo que el informe deja sin especificar y en lo que los
dos coinciden, como `eq?` entre procedimientos, no aparece en la comparación: lo revisa quien
escribe la sección, y su fila no tiene regla.

```bash
make racket e=capitulo-02    # un capítulo; e=2-6 una sección, e=2-6-03 un archivo
```

## Criterios de redacción

- Texto en castellano, redacción impersonal y en presente («se define», no «definís»); ejercicios en
  infinitivo («Escribir…», «Explicar…»).
- El texto y los ejemplos son redacción propia: se sigue el enfoque de las fuentes, nunca su prosa.
- Los resultados se muestran como los valores que escribe el REPL (`E ⇒ v`), nunca imprimiendo.
- Los procedimientos que escribe el estudiante tienen nombres en castellano (`filtrar`, `plegar`); las
  primitivas de R5RS conservan los suyos.
- Cada ejemplo se explica a fondo: qué calcula, cada forma nueva, cómo se evalúa y qué cambiar para
  probar una variante.
- La Parte I usa solo R5RS y no tiene efectos laterales: ni `begin`, `display` o `newline`, ni nada
  terminado en `!`, ni más de una expresión en un cuerpo. `when`/`unless` no son R5RS. Tampoco usa
  `do` (lo reemplaza el `let` con nombre), `for-each`, `eval` ni macros; un bloque sin ejecutar puede
  mostrarlos, y también nombres no definidos (el esquema de una forma).
- El código, sus comentarios y los nombres de las herramientas están en inglés; todo lo que ve el
  estudiante, en castellano.
- Los nombres de archivos y directorios no tienen espacios: se escriben en kebab-case.

## Tareas frecuentes

### Ver el curso en el navegador, en la computadora propia

```bash
make docs-serve
```

Sirve el sitio en <http://localhost:5173/curso-de-scheme/>. Cada archivo guardado se ve al recargar la
página (F5): la recarga automática está apagada, porque borra lo escrito en los editores, y
`DOCS_HMR=1 make docs-serve` la enciende. `make docs-preview` construye el sitio como se publica y lo
sirve en el puerto 4173.

### Escribir un ejercicio

```bash
# 1. crear ejercicios/capitulo-02/2-3-01-nombre.scm con sus tres secciones
make ejercicios e=2-3-01     # la solución y cada alternativa pasan las pruebas (al menos tres)
make pureza e=capitulo-02    # sin efectos laterales
make parte-1 e=capitulo-02   # solo R5RS y la biblioteca del curso, sin do, for-each, eval ni macros
# 2. agregar ::: ejercicio 2-3-01 a seccion-2-3.md y ::: solucion 2-3-01 a soluciones-2-3.md
#    (y ::: solucion 2-3-01 <nombre> por cada alternativa)
make docs                    # el identificador existe y no hay enlaces rotos
```

### Regenerar las palabras clave del asistente

Al cerrar cada capítulo se regeneran las palabras clave de las secciones nuevas o cambiadas:

```bash
make asistente-claves     # cuántas secciones no tienen palabras clave al día
```

El procedimiento completo está en `tools/assistant/README.md`.

### Revisar todo antes de un commit

```bash
make format      # Prettier y lo que ESLint corrige solo
make check       # todo lo que tiene que estar en verde
make bdd         # si se tocó el sitio: las especificaciones en Chromium
```

### Cambiar de versión de Hoot

```bash
# un arreglo nuevo: un commit en la copia y una etiqueta (hoot/github-copy.md);
# editar en hoot/Dockerfile HOOT_TAG, HOOT_COMMIT y HOOT_SHA256, y hoot/runner.scm si hace falta
make hoot        # compila docs/public/hoot/ y reescribe hoot/hoot.lock.json
make unit-hoot   # el contrato, la biblioteca y la lista de comprobación del runtime
make racket      # las diferencias con Racket siguen siendo las registradas
make bdd
```

## Objetivos de make

`make` sin argumentos los lista. `ejemplos`, `ejercicios`, `test`, `pureza`, `parte-1` y `racket`
aceptan `e=` para limitarse a un capítulo o a un archivo.

| Objetivo | Qué hace |
|---|---|
| `make install` | `node_modules` desde `package-lock.json` (en Docker), `.venv` desde `uv.lock` y los hooks de git |
| `make node-modules` | solo `node_modules`, sin `.venv` ni hooks: lo que corre CI |
| `make format` | Prettier sobre TypeScript, Vue, JSON, YAML y CSS, y `eslint --fix` |
| `make lint` | markdownlint, ESLint y `prettier --check`, sin modificar nada |
| `make typecheck` | `tsc` y `vue-tsc` en modo estricto |
| `make unit` | las pruebas unitarias (sin `runner.wasm` ni navegador) |
| `make unit-hoot` | las pruebas con `runner.wasm`: el contrato, la biblioteca del curso, la lista de comprobación |
| `make ejemplos` | cada `; ⇒` de `ejemplos/` |
| `make ejercicios` | cada solución y cada alternativa contra sus pruebas, al menos tres por ejercicio |
| `make test` | `unit`, `unit-hoot`, `ejemplos` y `ejercicios` |
| `make unit-racket` | las pruebas con Racket 9.0: el contrato del evaluador, la biblioteca del curso y el ejemplo `#lang lazy` de la 6.7 (`ejemplos/capitulo-06/6-7-perezoso.rkt`) |
| `make racket` | cada ejemplo y cada ejercicio en Hoot y en Racket 9.0 con R5RS, contra `plan/desvios-r5rs.md` |
| `make pureza` | la Parte I no tiene efectos laterales |
| `make parte-1` | el código ejecutable de la Parte I usa solo R5RS, la biblioteca del curso y los nombres que define, y no usa `do`, `for-each`, `eval` ni macros; un bloque sin ejecutar puede usar cualquier nombre |
| `make catalogo` | el catálogo de ejercicios contra los archivos, las páginas y los inventarios de fuentes |
| `make bdd` (o `make navegador`) | construye el sitio y ejecuta `tests/bdd/` en Chromium |
| `make hoot`, `make hoot-check` | compila el runtime; lo compara con `hoot/hoot.lock.json` |
| `make docs`, `make docs-serve`, `make docs-preview` | construye el sitio; lo sirve mientras se escribe (los cambios se ven con F5; `DOCS_HMR=1` enciende la recarga automática); sirve la construcción |
| `make coverage` | cobertura de las pruebas unitarias en `coverage/` |
| `make mutation`, `make mutation-incremental` | pruebas de mutación con StrykerJS, completas o solo lo que cambió |
| `make bench`, `make bench-baseline` | mediciones de rendimiento, comparadas con la línea base o guardándola |
| `make asistente c="…"` | un comando de la herramienta de palabras clave del asistente, como `c="export --only capitulo-02"` |
| `make asistente-claves` | las secciones cuyas palabras clave del asistente faltan o están desactualizadas |
| `make asistente-evaluar s=DIR` | el acierto de la búsqueda del asistente sobre un conjunto de preguntas a ciegas |
| `make libros`, `make libro-<nombre>` | regenera los libros de referencia, todos o uno (`libros/README.md`) |
| `make check` | `lint`, `typecheck`, `test`, `unit-racket`, `pureza`, `parte-1`, `catalogo`, `racket`, `hoot-check` y `docs` |
| `make pre-commit-branch` | los hooks de pre-commit sobre cada archivo que la rama cambia respecto de `main` (`PR_BASE=origin/main` compara con el remoto), con commit o sin él; ningún flujo de CI corre pre-commit |
| `make pr-check` | antes de abrir un pull request: `pre-commit-branch` y después, en paralelo, los pasos del flujo Ejemplos (`lint`, `typecheck`, `coverage`, `unit-hoot`, `ejemplos`, `ejercicios`, `unit-racket`, `racket`), que corre solo en `main`, `docs` y `asistente-claves` (informa cuántas secciones necesitan palabras clave nuevas, sin fallar nunca); cada paso muestra su salida al terminar |
| `make clean`, `make clean-all` | borra lo generado; también `node_modules`, `.venv` y `reports/` |

## Verificación

`make check` debe terminar sin errores antes de cada commit. No incluye `make bdd`, que agrega dos
minutos y corre en CI con cada pull request.

| Verificación | Qué asegura |
|---|---|
| `make lint`, `make typecheck` | estilo, reglas de ESLint (incluida la regla de dependencias) y tipos estrictos |
| `make unit` | el núcleo, los casos de uso y los adaptadores; `tests/fixtures/` prueba que cada verificador detecta lo que debe |
| `make unit-hoot` | `runner.wasm` cumple el contrato del evaluador; la biblioteca del curso y el runtime se comportan como se espera |
| `make ejemplos`, `make ejercicios` | el texto dice la verdad sobre lo que calcula cada ejemplo, y cada ejercicio tiene una solución que pasa sus pruebas |
| `make unit-racket`, `make racket` | Racket cumple el contrato del evaluador; Racket 9.0 con R5RS da lo mismo que Hoot, salvo los desvíos registrados en `plan/desvios-r5rs.md` |
| `make pureza`, `make parte-1` | las reglas de la Parte I |
| `make catalogo` | cada ejercicio del catálogo existe y está en una página; cada ítem de las fuentes está en el catálogo o en la tabla «fuera» |
| `make hoot-check` | el runtime publicado es el que se compiló de las fuentes fijadas |
| `make docs` | el sitio se construye: sin enlaces rotos ni identificadores de ejercicio desconocidos |
| `make bdd` | Ejecutar, Verificar, Detener, Restaurar, las tablas de predecir (también las de términos), el botón λ, la página de soluciones, los botones de las columnas, la búsqueda, el asistente, los diagramas y la fuente funcionan en Chromium |

Además, fuera de `make check`:

- **Cobertura** (`make coverage`): v8 sobre `src/`, salvo las interfaces, las raíces de composición y
  el tema del sitio, que prueban los programas de `make` y las especificaciones de `make bdd`.
  Los umbrales de `vitest.config.ts` están apenas por debajo de lo medido.
- **Mutación** (`make mutation`): StrykerJS 10.1.1 con el corredor de Vitest y el verificador de tipos
  de TypeScript, sobre los mismos archivos que la cobertura. El puntaje medido es 89 % (18/12/2026)
  y `break` en `stryker.config.json` es 82. Las listas de nombres de R5RS y las palabras vacías del
  asistente quedan fuera de la mutación: son datos, y `tests/core/checks/r5rs.hoot.test.ts` compara
  las primeras con `runner.wasm`; también `src/core/search/terms.ts`, cuyas funciones viajan al
  navegador como texto y no pueden llamar a Stryker. La
  corrida completa tarda unos 40 minutos; la incremental, unos 10 si su archivo
  (`reports/stryker-incremental.json`) es reciente.
- **Rendimiento** (`make bench`): el arranque en frío de Hoot, una ejecución, un ejemplo, un ejercicio,
  la recursión profunda, un ciclo de 10⁶ pasos, todo el corpus, los verificadores y el plugin de
  Markdown. `make bench-baseline` guarda cada resultado en `reports/bench/baseline/` y `make bench`
  lo muestra junto a la medición nueva.

La integración continua usa los mismos objetivos:

| Flujo | Qué verifica |
|---|---|
| **Ejemplos** | `make lint`, `make typecheck`, `make coverage` (sube el informe HTML), `make unit-hoot`, `make ejemplos`, `make ejercicios`, `make unit-racket` y `make racket` |
| **Texto** | `make pureza`, `make parte-1`, `make catalogo`, `make hoot-check` y `make docs` |
| **Sitio** | `make bdd` y, desde `main`, la publicación en GitHub Pages |
| **Mutación** | `make mutation-incremental` a mano y los domingos, con el archivo incremental en caché (a mano, con la opción «completa», `make mutation`); sube el informe |
| **Rendimiento** | `make bench-baseline` a mano y los domingos; sube los resultados en JSON |

## Flujo de trabajo con git

Los hooks que instala `make install` impiden los commits directos en `main`, exigen mensajes con formato
Conventional Commits y, al hacer push, verifican que la rama se llame `<tipo>/<descripcion>` con los
mismos tipos (`docs`, `feat`, `fix`…). ESLint, Prettier y markdownlint no son hooks, porque no hay Node
en la computadora y levantar un contenedor en cada commit costaría decenas de segundos: los ejecutan
`make lint` y `make pr-check` antes de cada pull request, y CI los exige en `main` después de cada
merge. El título del pull request debe respetar el formato de Conventional
Commits, porque en un squash merge se convierte en el mensaje del commit.
