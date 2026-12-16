# Banco de ejercicios: Berkeley CS61A (era Scheme) y CS3

Relevamiento del material docente de los cursos de Scheme de la Universidad de California en
Berkeley: **CS61A** en su época SICP/Scheme (Brian Harvey, lector del curso en dos volúmenes,
laboratorios, tareas, proyectos y exámenes de muestra), los **componentes Scheme del CS61A en
Python** (hasta la primavera de 2023) y **CS3**, el curso de *Simply Scheme*.

Convenciones:

- **[verificado]** con su URL: el dato se leyó en la fuente en noviembre de 2026.
- **[sin verificar]**: dato de memoria o de un resumen de buscador, sin acceso a la fuente.
- Las descripciones del inventario son **redacción propia**; ningún enunciado se copia. Los nombres
  de procedimientos se conservan solo para identificar el ítem.
- Los enlaces del inventario usan etiquetas (`[labs]`, `[hw]`, …) que se resuelven en la sección
  [Enlaces](#enlaces) al final.

**Acceso.** Las páginas de cursos archivadas en `inst.eecs.berkeley.edu/~cs61a/…` y
`inst.eecs.berkeley.edu/~cs3/…` redirigen hoy a un inicio de sesión de CalNet (comprobado con `curl`
el 30/11/2026). Ese acceso restringido se respeta: no se leyeron copias de esas páginas en archivos
web. Por eso el material de CS61A era Scheme sale de las páginas públicas de Harvey
(<https://people.eecs.berkeley.edu/~bh/61a-pages/>), el de CS3 de los exámenes públicos del archivo
de HKN (<https://hkn.eecs.berkeley.edu/exams/course/cs/3>) y el de CS61A en Python de fuentes
públicas (ver su sección). Lo que solo se conoce por páginas restringidas queda marcado.

## 1. Enfoque de cada curso

### 1.1 CS61A en la era Scheme (Harvey)

**Materiales.** El curso usaba SICP (2.ª ed.) como libro y un lector propio en dos volúmenes: el
volumen 1 con lo que cambia cada semestre (tareas, laboratorios, proyectos) y el volumen 2 con
material fijo (apuntes de clase, dos textos sobre programación orientada a objetos, exámenes de
muestra con soluciones, R5RS, el artículo de MapReduce, el de Therac-25) [verificado: [v1], [v2]].
*Simply Scheme* figuraba como texto **optativo**, "una introducción más lenta y amable a las
primeras cinco semanas" (paráfrasis) para quien se sintiera desbordado [verificado: [handout]]. Harvey
publica todo como recurso para quienes estudian con sus videos [verificado: [61a]].

**Orden de temas** (una semana por tema; tareas de [hw], laboratorios de [labs], apuntes de [notes])
[verificado]:

| Semana | Tema | SICP | Notas de enfoque |
|---|---|---|---|
| 1 | Programación funcional | 1.1 | Palabras y oraciones (`first`, `butfirst`, `word`, `sentence`) desde el primer día; Pig Latin |
| 2 | Procedimientos de orden superior | 1.3 | **Antes** de 1.2: se saltea recursivo/iterativo; `every` y `keep` se escriben y se usan |
| 3 | Recursión e iteración | 1.2–1.2.4 | Procesos, orden de crecimiento, cambio de monedas; proyecto 1 |
| 4 | Abstracción de datos, secuencias | 2.1, 2.2.1 | Racionales, intervalos; oraciones como caso particular de listas; MapReduce de juguete en apuntes |
| 5 | Datos jerárquicos | 2.2.2–2.3 | Árboles (`datum`/`children`), listas profundas, calculadora; parcial 1; proyecto 2 (lenguaje de figuras) |
| 6 | Operadores genéricos | 2.4–2.5.2 | Dirigido por datos, paso de mensajes; intérprete `scheme-1` por sustitución |
| 7 | Programación orientada a objetos | — | Lenguaje OOP propio (`define-class`, `ask`, `usual`) "por encima de la línea" |
| 8 | Asignación, estado, entornos | 3.1–3.2 | **Primer `set!`**; modelo de entornos; OOP "por debajo de la línea"; parcial 2; proyecto 3 (aventura), parte I |
| 9 | Datos mutables, vectores | 3.3.1–3 | Colas, tablas, vectores; proyecto 3, parte II |
| 10 | Cliente/servidor, concurrencia | 3.4 | Mensajería instantánea con sockets |
| 11 | Flujos | 3.5.1–3, 3.5.5 | `cons-stream` |
| 12 | Evaluador metacircular | 4.1.1–6 | Parcial 3 |
| 13 | Evaluador analizador, MapReduce | 4.1.7 | MapReduce en un clúster; proyecto 4 (intérprete de Logo), parte I |
| 14 | Evaluador perezoso y no determinista | 4.2, 4.3 | Continuaciones de éxito y fracaso; proyecto 4, parte II |
| 15 | Programación lógica | 4.4.1–3 | 4.4.4 (la implementación) queda como lectura libre |
| 16 | Repaso | — | |

**Pedagogía** [verificado: [handout], [hw], [labs]]:

- Tres clases teóricas y **dos laboratorios/discusiones por semana**; la lectura se hace antes de la
  clase. Los laboratorios no se califican: son ejercicios cortos de "escribir, predecir y explicar",
  en grupo.
- **Tarea semanal calificada por esfuerzo** (2 puntos cada una, 14 tareas): se premia el intento, no
  la respuesta exacta. Cada tarea trae un bloque **"Extra for experts"** para los que van adelante.
- **Cuatro proyectos** (15, 15, 25 y 25 puntos): los dos primeros individuales; los dos últimos en
  pareja con el trabajo **dividido en "persona A" y "persona B"**, más ejercicios comunes y un ejercicio
  final de integración que obliga a fusionar las dos mitades.
- Tres parciales y un final, con un **bono grupal**: el grupo gana puntos si su integrante con peor
  nota mejora en el examen siguiente.
- Un ítem constante en los exámenes: **"¿Qué imprime Scheme?"** con diagramas de cajas y punteros, y
  preguntas de **"respetar la abstracción de datos"** (reescribir código que usa `car`/`cdr` con
  selectores).
- Cada tarea trae también una "característica de Unix/Emacs de la semana" (fuera del alcance de este
  curso).
- El "salto de fe" (*leap of faith*) para la recursión es el capítulo 12 de *Simply Scheme*
  [verificado: [ss]]; en CS61A la recursión se da por sabida y se estudia como proceso (semana 3).

**Cuándo aparecen los efectos.** Las semanas 1 a 6 son funcionales puras, salvo detalles de entorno
(el bucle lector de la calculadora y de `scheme-1` usa `read`/`print`; el proyecto 1 usa un mazo
barajado al azar que da la biblioteca). La asignación entra en la **semana 7** (el lenguaje OOP oculta
`set!` en variables de instancia) y formalmente en la **semana 8** con el modelo de entornos: a mitad
del semestre [verificado: [hw]]. Un laboratorio de la semana 8 muestra que el modelo de sustitución
deja de funcionar con `set!` (ítem 61A-L8.4).

**Carga.** El folleto pide leer antes de clase y terminar los ejercicios en el laboratorio de la
segunda mitad de la semana; la escala es de 300 puntos (exámenes 192, proyectos 80, tareas 28)
[verificado: [handout]]. Las horas semanales no figuran; CS61A valía 4 unidades [sin verificar].

**Dialecto y portabilidad** [verificado: [lib], [v1]]:

- **STk** con las extensiones de Berkeley (`berkeley.scm`, versión 3.14 de 1998 en el directorio de
  bibliotecas): palabras y oraciones al estilo Logo, `cons-stream`, `trace`, `parallel-execute`,
  tablas `get`/`put`, gráficos de tortuga. `cons-stream` y `delay` se definen con **`define-macro`**,
  no higiénica.
- **`obj.scm`** (versión 4.0, 2000, de Matt Wright sobre un apunte del MIT) implementa el lenguaje
  OOP con `define-macro` (`define-class`, `usual`). En este curso **no se usa `define-macro`**: el
  lenguaje OOP habría que reescribirlo con `syntax-rules` o reemplazarlo por objetos como clausuras
  con despacho de mensajes (que es lo que el texto "below the line" explica).
- Portable a R5RS/R7RS sin cambios: casi todo lo de las semanas 1–6 escrito con listas; con
  `simply.scm` (GPL v2), todo lo que usa palabras y oraciones.
- No portable o fuera de alcance: los sockets de la semana 10, el clúster de MapReduce de la semana
  13, los gráficos del proyecto 2 (se vuelven puros si un "pintor" devuelve la lista de segmentos y el
  sitio la dibuja), `1+`, `nil`, `random` (se reemplaza por una semilla explícita en la Parte I).

### 1.2 CS3: el curso de *Simply Scheme*

**Qué era.** CS3 ("Introduction to Symbolic Programming", luego CS3L y la versión autoguiada CS3S)
era el curso previo a CS61A para quienes no sabían recursión; el folleto de CS61A lo recomienda como
preparación [verificado: [handout]]. Las páginas del curso están hoy detrás de CalNet, así que el
enfoque se reconstruye con las **portadas de 29 exámenes públicos** de HKN (1991–2005), que dicen qué
material se podía usar [verificado: [hkn]], y con el prefacio de *Simply Scheme*.

**Épocas** [verificado: portadas de los exámenes citados]:

| Época | Docente | Lenguaje y texto | Material que citan los exámenes |
|---|---|---|---|
| 1991–1993 | Clancy | **Common Lisp**, libro de Touretzky | Caps. 1–6 con el caso "Difference Between Dates" parte I y un apunte de división entera (parcial 1, [cs3_fa91_mt1]); caps. 7–8, Dates II, caso "Statistics" y operadores aplicativos (parcial 2, [cs3_fa91_mt2]); final con Mastermind, comparador de patrones y sistemas de reglas ([cs3_fa91_f]) |
| 1994 | sin firma | Scheme, *Simply Scheme* (1.ª ed.) | Palabras y oraciones, `every`/`keep`, `lambda` (parcial 1, [cs3_sp94_mt1]); recursión **sin** orden superior (parcial 2, [cs3_sp94_mt2]); árboles, vectores, la hoja de cálculo (final, [cs3_sp94_f]) |
| 1996–1998 | Grillmeyer | Scheme con apunte propio | Recursión de cola frente a operaciones pendientes, recursión profunda, árboles con hojas atómicas ([cs3_fa96_mt2], [cs3_su98_mt1]) |
| 2000–2003 | Garcia | Scheme, *Simply Scheme* | Parcial 1 **sin recursión** (palabras, `every`/`accumulate`/`lambda`, dominio y recorrido, Dates: [cs3_sp01_mt1]); parcial 2 de recursión con una parte en computadora sin orden superior ([cs3_fa02_mt2]); final con orden superior avanzado, fractales, E/S y un proyecto de juegos ([cs3_fa02_f]) |
| 2004–2005 | sin firma | Scheme, *Simply Scheme* | SS caps. 3–6 y 11, Dates partes 1–2 y "Roman Numerals" (parcial 1: [cs3_fa04_mt1], [cs3_sp05_mt1], [cs3_fa05_mt1]); "todo menos los caps. 16 en adelante", con el ta-te-tí del cap. 10 (parcial 2: [cs3_fa04_mt2], [cs3_sp05_mt2], [cs3_fa05_mt2]) |

**Pedagogía.**

- **Casos de estudio** (método de Michael Clancy): un programa mediano, leído y modificado por
  partes. El más constante es **"Difference Between Dates"** (días entre dos fechas de un año no
  bisiesto), que aparece en exámenes de 1991 a 2005; se lo hace primero sin recursión, después con
  recursión (`day-sum`) y en algunos semestres otra vez con orden superior. Los otros: "Roman
  Numerals", "Statistics" (CL), el comparador de patrones (afín al cap. 16 de *Simply Scheme*)
  [verificado: portadas de [cs3_fa91_mt1], [cs3_sp05_mt1]]. Un resumen de buscador menciona también
  un caso "Change Making" en el lector de 2008 y un miniproyecto "Number Spelling" [sin verificar:
  página con acceso restringido].
- **Exámenes a libro abierto** con preguntas de tipo "completar el espacio para que la expresión
  valga …", "diseñar casos de prueba de caja negra para una especificación", "encontrar el error de
  un programa de un compañero", "dominio y recorrido", y depuración en computadora (fa02).
- **El orden recursión/orden superior cambió**: *Simply Scheme* pone orden superior (cap. 8) antes
  que recursión (caps. 11–14) y su 2.ª edición permite invertirlo [verificado: [ss-inst]]; sp94 y
  Garcia 2001 siguen el libro, pero en 2004–2005 la recursión iba antes que el orden superior
  [verificado: portadas de 2004–05].
- El **"salto de fe"** es el cap. 12 de *Simply Scheme*, "The Leap of Faith" [verificado: [ss]]:
  confiar en que la llamada recursiva resuelve el subproblema más chico y razonar solo el paso.
- Laboratorios en pareja, verificados por el ayudante al final de la sesión, y un sistema de
  laboratorios en línea (UC-WISE) [sin verificar: resumen de buscador de páginas restringidas].

**Cuándo aparecen los efectos.** *Simply Scheme* evita `set!`, trabaja con el modelo de sustitución,
presenta la entrada/salida para enseñar efecto y secuencia, y deja la mutación para el final con
`vector-set!`, sin modelo formal; los proyectos grandes con estado son la hoja de cálculo y la base de
datos [verificado: [ss-inst]]. En los exámenes de CS3 los efectos aparecen solo al final (`display`
en fractales y gráficos, vectores de la hoja de cálculo) [verificado: [cs3_sp94_f], [cs3_fa00_f]].

**Carga.** No se pudo verificar (las páginas de información general están restringidas); los
parciales duraban 50 minutos a 2 horas según el semestre [verificado: portadas].

**Dialecto y portabilidad.** STk con `simply.scm` (palabras y oraciones: `first`, `butfirst`, `word`,
`sentence`, `every`, `keep`, `accumulate`). Los exámenes de 1991–93 están en **Common Lisp** (`defun`,
`mapcar`, `remove-if-not`, `setf`) y hay que reescribirlos; los de Grillmeyer usan `subseq`,
`position`, `atom?`, que no son R5RS. En la Parte I casi todo se traduce con listas de símbolos en
lugar de oraciones; lo que depende de partir palabras en letras va a la Parte II con `simply.scm`.

### 1.3 CS61A en Python: los componentes Scheme

**Fuentes.** Las páginas de cada semestre en `inst.eecs.berkeley.edu/~cs61a/<semestre>/` piden CalNet
(comprobado con `curl` el 30/11/2026), así que el relevamiento sale de: los archivos de partida
(`.scm`, `.ok` y pruebas) que estudiantes publicaron en GitHub ([py-sp15] … [py-sp23]); cada archivo
`.ok` declara su tarea y semestre (`"endpoint": "cal/cs61a/sp23/proj04"`), lo que fecha el material
[verificado]; los finales públicos de fa21 y sp23 ([py-ex-fa21], [py-ex-sp23]) y el índice de
preguntas de examen por tema del sitio oficial ([py-res]); y *Composing Programs* ([py-cp]). Los
enunciados largos no se leyeron: las descripciones se reconstruyen de las firmas, comentarios y
pruebas de los archivos de partida; donde eso no alcanza, la fila dice [sin verificar el enunciado].

**Enfoque.** El curso se enseña en Python con *Composing Programs* (DeNero), y Scheme entra en el
último tercio como **segundo lenguaje**: sirve para ver un lenguaje con pocas reglas, recursión sobre
listas sin bucles, programas como datos y, sobre todo, para escribir su intérprete en Python en el
proyecto 4. El orden por semestre, deducido de los números de tarea y laboratorio [verificado: los
`.ok` de cada espejo]:

| Época | Material Scheme | Rasgos |
|---|---|---|
| sp15 | Tareas 7–8, lab 9, quiz 3, proyecto 4 | Conjuntos con ABB, `deep-map`; proyecto con problemas A/B para parejas y concurso de dibujos [py-sp15], [py-mb] |
| fa17–sp18 | Tareas 8/9–11, labs 10 y 13 | Conjuntos ordenados, derivación simbólica, **flujos** con `cons-stream` [py-fa17], [py-sp18] |
| fa19–fa20 | Tareas 6–9, labs 10–14, discusiones 10–11 | Llegan las **macros** (`define-macro`) y la cuasicita; comprensión de listas como macro; flujos solo en fa19 [py-fa19], [py-fa20] |
| sp21–fa22 | Tareas 6–9, labs 10–14, discusiones 10–13, *exam prep* | Sin flujos en las tareas; mucho de **programas como datos** (`curry-cook`, `make-or`, `prune-expr`); se suman expresiones regulares, BNF y SQL [py-sp21], [py-sp22], [py-fa22] |
| sp23 | Tareas 8–9, labs 11–12, proyecto 4 | Núcleo mínimo: listas, orden superior, intérprete [py-sp23] |
| sp24–su26 | Tarea 9 de sp24 (`curry-cook`, `switch-to-cond`); preguntas de examen etiquetadas `SCHEME` y `MACROS` hasta 2026 | El índice oficial incluye, por ejemplo, "The Phoenician Scheme" (final de sp26) [verificado: [py-res]] |
| fa26 | **Ya no hay Scheme**: el semestre en curso tiene "Gleam Lists", "Gleam Data" y el proyecto Animator, con una versión en Gleam o TypeScript | [verificado: [py-fa26]] |

**Pedagogía.**

- El corrector `ok` trae **preguntas bloqueadas** ("What Would Scheme Display?", `wwsd-…`): el
  estudiante predice la salida antes de que se le abran las pruebas. Es el mismo gesto que la
  actividad de predicción antes de **Ejecutar**.
- Las pruebas de Scheme se escriben como `(expect expresión valor)` dentro del archivo [verificado:
  *exam prep* de sp21 en [py-sp21]], equivalente a nuestro `; ⇒ v`.
- El **proyecto 4** de sp23 tiene 16 problemas [verificado: `scheme_proj04.ok` y pruebas en
  [py-sp23]]: 1–14 en Python (marcos, primitivas, llamadas, `define`, `quote`, `begin`, `lambda`,
  marcos hijos, procedimientos de usuario, `define` abreviado, `mu`, `and`/`or`, `cond`, `let`),
  15–16 en Scheme (`enumerate`, `merge`), un opcional en Scheme (`let-to-lambda`), preguntas previas
  sobre `eval`/`apply` y, en fa21–fa22, un extra de llamadas de cola propias. La versión de sp15 y la
  de *Composing Programs* repartían problemas A y B entre los miembros de la pareja y cerraban con un
  concurso de dibujos recursivos con la tortuga [verificado en una copia de la página del proyecto
  que publicaba *Composing Programs*, hoy 404; los problemas en Scheme, en [py-mb]].
- Los exámenes mezclan Scheme con Python en la misma pregunta: el final de sp23 pide la misma función
  ("emparejar") en Python y en Scheme [verificado: [py-ex-sp23]].

**Cuándo aparecen los efectos.** En Scheme casi nunca: las tareas son funciones puras sobre listas.
Los efectos aparecen solo en los dibujos con la tortuga (`hax`, la curva del dragón, el concurso) y
en las macros que expanden a `begin`/`define` (`multi-assign`). La mutación se enseña en Python.

**Carga.** Unas 3 a 5 semanas de Scheme por semestre (de la tarea 6 o 7 a la 9 o 11), más el
proyecto 4 de unas dos semanas [verificado: números de tarea en los `.ok`; la duración del proyecto
queda sin verificar].

**Dialecto y portabilidad.** "61A Scheme" se describe como "perhaps closest to R5RS, with some
features and terminology from other versions" [verificado en una copia del código del sitio; la URL
`cs61a.org/articles/scheme-spec/` da 404 el 30/11/2026]. Diferencias que afectan al banco:

- `nil` es la lista vacía: se reescribe como `'()`.
- `cons-stream` es una forma especial: se reescribe como `(cons a (delay resto))`.
- Las macros se escriben con **`define-macro`** y cuasicita: el curso las reescribe con
  `syntax-rules`.
- `mu` crea procedimientos de alcance dinámico: solo sirve como contraste en la Parte III.
- Los nombres son insensibles a mayúsculas, y `expect` y `undefined` son propios del intérprete.

## 2. Licencias

| Material | Licencia o aviso (textual) | Fuente | Consecuencia |
|---|---|---|---|
| Páginas de CS61A de Harvey (lector vol. 1 y 2, laboratorios, tareas, proyectos, exámenes de muestra, apuntes) | **Ninguna licencia.** Solo avisos de uso: "It's here as a resource for people who find my old lecture videos online and enjoy them." y, en el volumen 1, "They are here for non-Berkeley people." | [61a], [v1] [verificado] | Derechos reservados por omisión: se enlaza, se cita el origen y se escribe todo de nuevo |
| Biblioteca del curso (`berkeley.scm`, `obj.scm`, `scheme1.scm`, `adv.scm`, `twenty-one.scm`, `maze.scm`, …) | **Ningún aviso** de copyright ni de licencia en las cabeceras revisadas. `obj.scm` dice: "By Matt Wright, based on a handout from MIT" | [lib] [verificado] | No se copia código; se reescribe |
| Documentos de terceros del volumen 2 | El artículo de Therac-25 (IEEE Computer, 1993), el de MapReduce (OSDI 2004), R5RS y los apuntes de Emacs de Hilfinger tienen sus propios autores | [v2] [verificado] | Solo se enlazan |
| *Simply Scheme*, texto | "Simply Scheme: Introducing Computer Science 2/e Copyright (C) 1999 MIT" y "This book is still in copyright, and in print. It is posted here for your personal use, not for resale or redistribution." | [ss] [verificado] | No se copia texto ni enunciados |
| *Simply Scheme*, programas | Apéndice D: "The following software license, written by the Free Software Foundation, applies to the Scheme programs in this book." Sigue la **GNU GPL versión 2** (junio de 1991) | [ss-gpl] [verificado] | `simply.scm` y los programas del libro se pueden publicar en el sitio con el aviso GPL v2. La copia de `simply.scm` del directorio de Harvey no trae cabecera de licencia: conviene tomar la del libro (apéndice A) |
| SICP (texto y ejercicios que CS61A asigna) | CC BY-SA 4.0 en la versión en línea de MIT Press | [sin verificar] (ver `plan/bibliografia.md`) | Afecta a la traducción `sicp-spanish`, no a este banco |
| Exámenes de CS3 en HKN | **Ninguna licencia ni copyright.** Algunos traen: "Posted by HKN (Electrical Engineering and Computer Science Honor Society) University of California at Berkeley …" | [hkn] [verificado] | Se tratan como L-99: enunciado propio en castellano y crédito al examen |
| Páginas de CS3 y de CS61A en `inst.eecs.berkeley.edu` | No leídas: acceso restringido con CalNet | — | No se usan |
| *Composing Programs* (texto de CS61A en Python, cap. 3.2–3.5 sobre Scheme e intérpretes) | "Composing Programs by John DeNero, based on the textbook Structure and Interpretation of Computer Programs by Harold Abelson and Gerald Jay Sussman, is licensed under a Creative Commons Attribution-ShareAlike 3.0 Unported License." | [py-cp] [verificado] | Se puede adaptar con atribución y bajo CC BY-SA; el curso igual escribe su propio texto |
| Sitio de CS61A (`cs61a.org`) | "Copyright ©2026, Regents of the University of California and respective authors." Ninguna licencia | [py-fa26] [verificado] | Derechos reservados: se enlaza y se reescribe |
| Archivos de partida de tareas, labs y proyecto 4 | **Ninguna cabecera** de licencia en los `.scm` y `.ok` revisados. Excepción: el `tests.scm` del proyecto 4, con ejemplos de SICP, dice ";;; License: Creative Commons share alike with attribution" | [py-sp23] [verificado] | No se copia código ni enunciados |
| Espejos en GitHub de estudiantes | GitHub informa "sin licencia" en casi todos; `311zzb/cs61a_fall2020` declara MIT y `MicBrain/Scheme-Interpreter` Apache-2.0, pero esas licencias no pueden cubrir el material de Berkeley que copian | API de GitHub [verificado] | Solo sirven para fechar e identificar ítems |
| Exámenes públicos (`cs61a.org/resources/…`) y repositorio `Cal-CS-61A-Staff/resources` | Ninguna licencia (GitHub: "sin licencia"); los PDF piden "Do not distribute this exam PDF even after the exam ends" a quien lo rinde | [py-res], [py-ex-sp23] [verificado] | Enunciado propio en castellano y crédito al examen |

## 3. Inventario completo

Una fila por ítem, agrupadas por **ubicación propuesta**. Prefijos de `id`:

- `61A-L<semana>.<n>`: laboratorio de CS61A ([labs]); `61A-H<semana>.<n>`: tarea ([hw]), con `X` para
  "Extra for experts"; `61A-P<n>.<parte>`: proyecto; `61A-MT<n>-<m>.P<k>` y `61A-F<m>.P<k>`: problema
  de un parcial o final de muestra; `61A-N<semana>`: ejemplo de los apuntes de clase ([notes]);
  `61A-LIB`: programa de la biblioteca del curso ([lib]).
- `CS3-…`: exámenes de CS3; `PY-…`: CS61A en Python.

Columnas: **tipo** es ejemplo, ejercicio o proyecto; **dif.** de 1 a 3; **efectos** dice si el ítem
necesita efectos, gráficos o E/S y si se puede volver puro; **duplicado de** remite a L-99 (`Pnn`),
a SICP (`SICP 1.3` es el ejercicio 1.3) o a *Simply Scheme* (`SS cap. N`).

### Parte I, capítulo 1 — Arranque rápido

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-L1a.2a | Escribir en el REPL números, sumas anidadas, `+` sin argumentos, `sqrt`, el símbolo `+` citado y sin citar, listas citadas, `define` de una constante y de `square`; explicar cada respuesta | expresiones, `quote`, `define` | ejemplo | 1 | no | Fixnum Days 1–3 | I 1.1–1.5 | [labs] |
| 61A-L1b.1 | Predecir el valor de una serie de definiciones y expresiones con `if`, `cond`, `and` y un operador elegido por un `if` | condicionales | ejercicio | 1 | no | SICP 1.1 | I 1.6 | [labs] |
| 61A-L1b.3 | Suma de los cuadrados de los dos mayores de tres números | condicionales | ejercicio | 1 | no | SICP 1.3 | I 1.6 | [labs] |
| 61A-H4.3 | Variante de "mismos que el primero en paridad" con cantidad variable de argumentos | parámetro resto | ejercicio | 2 | no | SICP 2.20 | I 1.8 | [hw] |
| 61A-L4.1 | Construir pares con `cons` y recorrerlos con `car`/`cdr`, encadenando pares dentro de pares | pares | ejemplo | 1 | no | — | I 1.3 | [labs] |
| 61A-L4.2 | Predecir `car`/`cdr` sobre los pares anteriores, incluido un `car` de un número (error) | pares | ejercicio | 1 | no | — | I 1.3 | [labs] |
| 61A-L4.7 | Explorar con `car`/`cdr` una lista que contiene una sublista | listas | ejemplo | 1 | no | — | I 1.3 | [labs] |
| 61A-L5.1 | Combinaciones de `car`/`cdr` que extraen un número de tres listas anidadas; valor de expresiones citadas | listas anidadas, `quote` | ejercicio | 1 | no | SICP 2.25, 2.53 | I 1.4 | [labs] |
| 61A-L5.2 | Explicar por qué el `car` de un símbolo doblemente citado da `quote` | `quote` | ejercicio | 2 | no | SICP 2.55 | I 1.4 | [labs] |
| 61A-MT1-2.P1b | Qué imprime y diagrama de cajas: `cons`/`list`/`append` con listas vacías y un `cdar` | pares y listas | ejercicio | 1 | no | — | I 1.3 | [mt1-2] |
| 61A-MT1-2.P1a-3 | Un `let` cuyo segundo enlace usa el primero (error) | `let` y ámbito | ejercicio | 1 | no | — | I 1.7 | [mt1-2] |
| 61A-MT1-2.P1a-2 | Un `cond` cuya primera condición es un símbolo citado | `cond` | ejercicio | 1 | no | — | I 1.6 | [mt1-2] |
| 61A-MT1-3.P1a-3 | Un `let` que intercambia los nombres `+` y `-` | sombreado | ejercicio | 1 | no | — | I 1.7 | [mt1-3] |
| CS3-fa05-mt1-P1.5 | Completar una suma de tres términos para que dé error de tipo | tipos de datos, errores | ejercicio | 1 | puro | — | I 1.2 | [cs3_fa05_mt1] |
| CS3-fa91-mt1-P1 | Completar operaciones y comillas para construir la lista de cinco meses | list/cons/append, quote | ejercicio | 1 | puro (CL) | — | I 1.3 | [cs3_fa91_mt1] |
| CS3-sp92-mt1-P1a | Poner paréntesis y comillas, con list, para obtener una lista anidada de dos meses | list, quote | ejercicio | 1 | puro (CL) | — | I 1.3 | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P1b | Lo mismo usando cons y la lista vacía | cons, quote | ejercicio | 1 | puro (CL) | — | I 1.3 | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P1c | Lo mismo usando append | append, quote | ejercicio | 1 | puro (CL) | — | I 1.3 | [cs3_sp92_mt1] |
| CS3-sp93-mt2-P1c | Dar una llamada a "agregar dos al final" que produzca una lista con sublistas | listas anidadas | ejercicio | 1 | puro (CL) | — | I 1.3 | [cs3_sp93_mt2] |
| CS3-sp93-mt2-P1d | Anidar dos llamadas a esa función para obtener una lista dada | composición, listas | ejercicio | 2 | puro (CL) | — | I 1.3 | [cs3_sp93_mt2] |
| CS3-sp97-mt1-P2a | Poner paréntesis y comillas, con cons, para obtener una lista de mes, número y sublista | cons, quote | ejercicio | 1 | puro | — | I 1.3 | [cs3_sp97_mt1] |
| CS3-sp97-mt1-P2b | Lo mismo con append | append, quote | ejercicio | 2 | puro | — | I 1.3 | [cs3_sp97_mt1] |
| CS3-su98-mt1-P1 | Predecir valor o error de unas 26 expresiones: listas, aritmética, and/or/cond, let* | primitivas, formas especiales | ejercicio | 2 | puro; usa funciones de CL que no están en R5RS (subseq, position, remove, count) | — | I 1.7 | [cs3_su98_mt1] |
| CS3-su98-mt1-P3 | Completar llamadas para extraer elementos dados de listas anidadas (5 casos) | car/cdr, selección | ejercicio | 2 | puro | — | I 1.3 | [cs3_su98_mt1] |
| CS3-fa00-f-P1a | Valor del cdr de un par formado por dos listas vacías | pares | ejercicio | 1 | puro | — | I 1.3 | [cs3_fa00_f] |
| CS3-sp01-f-P1c | Valor de caaddr sobre una lista anidada | c…r compuestos | ejercicio | 1 | puro | — | I 1.3 | [cs3_sp01_f] |
| CS3-fa02-f-P1b | Escribir una lista para la que cdadr dé la lista vacía | c…r compuestos | ejercicio | 2 | puro | — | I 1.3 | [cs3_fa02_f] |
| CS3-fa02-f-P1c | Escribir una lista para la que cdadr dé un símbolo dado | c…r compuestos | ejercicio | 2 | puro | — | I 1.3 | [cs3_fa02_f] |
| CS3-fa92-mt1-P1 | Decidir si cuatro llamadas a una función de pares dan error por falta de comillas | quote, evaluación de argumentos | ejercicio | 1 | puro (CL) | — | I 1.4 | [cs3_fa92_mt1] |
| CS3-su98-mt1-P2 | Verdadero o falso sobre formas especiales, display frente a quote, cuerpos múltiples y null? | formas especiales | ejercicio | 1 | conceptual; menciona display y cuerpos secuenciales (fuera de la Parte I) | — | I 1.4 | [cs3_su98_mt1] |
| CS3-fa00-f-P1d | Valor de comparar una lista citada con una lista construida que aplica un número | quote, error de aplicación | ejercicio | 1 | puro | — | I 1.4 | [cs3_fa00_f] |
| CS3-fa92-mt1-P2 | Proponer una llamada sin error a una función de dos parámetros y su resultado | aplicación de procedimientos | ejercicio | 1 | puro (CL) | — | I 1.5 | [cs3_fa92_mt1] |
| CS3-fa00-f-P1h | ¿Da error definir una función cuyo cuerpo llama a otra inexistente? | define, momento de evaluación | ejercicio | 1 | puro | — | I 1.5 | [cs3_fa00_f] |
| CS3-fa05-mt1-P1.6 | Completar, sin paréntesis, una llamada para que dé error (aridad) | aridad | ejercicio | 1 | puro | — | I 1.5 | [cs3_fa05_mt1] |
| CS3-sp93-mt2-P3 | Predicado: ¿el dato es un mes válido con día 13 (los idus)? | and, member, validación | ejercicio | 1 | puro (CL) | — | I 1.6 | [cs3_sp93_mt2] |
| CS3-fa96-mt2-P4 | Predecir unas 11 expresiones: atom?, number?, if/cond con 0, and/or, equal?, min | veracidad, condicionales | ejercicio | 2 | puro; atom? e intersection no son R5RS | — | I 1.6 | [cs3_fa96_mt2] |
| CS3-sp97-mt1-P1 | Clasificar un entero en tres categorías con el mínimo de comparaciones | cond | ejercicio | 1 | puro | — | I 1.6 | [cs3_sp97_mt1] |
| CS3-sp01-f-P1e | Completar un and dentro de un or para que se devuelva el segundo argumento | and/or | ejercicio | 1 | puro | — | I 1.6 | [cs3_sp01_f] |
| CS3-fa03-mt2-P1.4 | Valor de un predicado que compara con un or de símbolos (or devuelve el primero verdadero) | or | ejercicio | 1 | puro | — | I 1.6 | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P1.7 | Valor de un cond cuya condición es un símbolo citado | cond, veracidad | ejercicio | 1 | puro | — | I 1.6 | [cs3_fa03_mt2] |
| CS3-fa04-mt1-P1.6 | Completar un and dentro de un or para que el if tome la rama verdadera | and/or, if | ejercicio | 1 | puro | — | I 1.6 | [cs3_fa04_mt1] |
| CS3-fa05-mt1-P1.7 | Completar el primer argumento de or para que devuelva el segundo | or | ejercicio | 1 | puro | — | I 1.6 | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P1.8 | Lo mismo con and | and | ejercicio | 1 | puro | — | I 1.6 | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P5b | Moneda de menor valor que alcanza para pagar un monto, o un aviso si ninguna alcanza | cond | ejercicio | 1 | puro | — | I 1.6 | [cs3_fa05_mt1] |
| CS3-sp05-mt1-P2.3 | Completar una igualdad dentro de and con or anidado para que dé #t | and/or | ejercicio | 1 | puro | — | I 1.6 | [cs3_sp05_mt1] |
| CS3-sp92-mt2-P3a | Qué responde el intérprete si el predicado auxiliar se define afuera y usa una variable libre | ámbito léxico | ejercicio | 2 | puro (CL); en Scheme sería variable no ligada | — | I 1.7 | [cs3_sp92_mt2] |
| CS3-sp92-mt2-P3b | Lo mismo después de darle un valor global a esa variable | ámbito léxico, global | ejercicio | 2 | usa setf global (en Scheme, un define de nivel superior) | — | I 1.7 | [cs3_sp92_mt2] |
| CS3-su98-mt1-P4 | Completar un let* que arma una frase comparando los precios de dos artículos | let* | ejercicio | 2 | puro; arma una oración (se pasa a listas fácilmente) | — | I 1.7 | [cs3_su98_mt1] |
| CS3-fa96-mt2-P7a | Valor de una recursión que nunca achica su argumento (no termina) | terminación | ejercicio | 1 | puro | — | I 1.8 | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P7b | Valor de una recursión con or y zero? sobre una lista (enunciado truncado) | recursión simple | ejercicio | 1 | puro | — | I 1.8 | [cs3_fa96_mt2] |
| CS3-fa03-mt2-P1.5 | Valor de un "item" recursivo llamado con índice no entero (no termina) | terminación | ejercicio | 1 | puro; first/bf (se reemplazan por car/cdr) | — | I 1.8 | [cs3_fa03_mt2] |
| PY-sp23-lab11.wwsd | Predecir el valor de expresiones con `if`, `cond`, `and`, `or`, `define` y `lambda`, y decir cuáles dan error | primeras formas especiales | ejercicio | 1 | no | — | I 1.6 | [py-sp23] |
| PY-sp23-lab11.over-or-under | Devolver -1, 0 o 1 según el primer número sea menor, igual o mayor que el segundo; una versión con `if` y otra con `cond` | condicionales | ejercicio | 1 | no | — | I 1.6 | [py-sp23] |
| PY-fa22-lab10.wwsd-lists | Predecir lo que devuelven combinaciones de `cons`, `list`, `quote`, `car` y `cdr`, incluidos pares con punto | pares y listas | ejercicio | 1 | no | — | I 1.3 | [py-fa22] |
| PY-fa22-lab10.make-structure | Construir con `cons` y `list` una lista anidada dada y dibujar su diagrama de cajas y punteros | pares y listas | ejercicio | 1 | no | — | I 1.3 | [py-fa22] |
| PY-sp23-hw08.repeatedly-cube | Completar con un `let` un procedimiento que eleva al cubo `n` veces seguidas | `let` | ejercicio | 1 | no | — | I 1.8 | [py-sp23] |
| PY-sp18-hw08.sign | Signo de un número como -1, 0 o 1 con `cond` | condicionales | ejercicio | 1 | no | — | I 1.6 | [py-sp18] |
| PY-sp22-hw07.prune-expr | Dada una expresión de llamada, devolver otra que conserve solo los operandos en posición par | programas como datos | ejercicio | 2 | no | — | I 1.8 | [py-sp22] |
| PY-fa22-lab12.wwsd-quasiquote | Predecir el resultado de expresiones con cuasicita, `unquote` y `unquote-splicing` (también fa19, fa20, sp21) | cuasicita | ejercicio | 1 | no | — | I 1.4 | [py-fa22] |
| PY-fa22-disc10.build-list | Construir la misma lista anidada de tres maneras: con `list`, con `quote` y con `cons` | pares y listas | ejercicio | 1 | no | — | I 1.3 | [py-fa22] |
| PY-fa22-disc11.if-program | Devolver como dato la expresión `if` armada con tres expresiones dadas | programas como datos | ejercicio | 1 | no | — | I 1.4 | [py-fa22] |
| PY-fa22-disc11.swap | Dada una llamada, intercambiar sus dos primeros operandos si el primero vale menos que el segundo (usa `eval`) | programas como datos | ejercicio | 2 | no | — | I 1.6 | [py-fa22] |
| PY-sp21-ep09.repeater | Lista con `k` copias de una expresión y llamada que la usa como argumentos repetidos | programas como datos | ejercicio | 1 | no | — | I 1.8 | [py-sp21] |

### Parte I, capítulo 2 — Funciones y transparencia referencial

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-L8.4 | Aplicar el modelo de sustitución a un procedimiento que asigna a su parámetro y comparar con lo que devuelve Scheme | límites de la sustitución | ejemplo | 1 | sí (`set!`): es el contraejemplo no ejecutable del cap. 2 | — | I 2.6 | [labs] |
| 61A-F3.P1 | Dar dominio y recorrido, en pocas palabras, de tres procedimientos (selector de árboles, dueño de un objeto, mutador de pares) | contratos | ejercicio | 1 | el tercero es `set-cdr!`: se reemplaza por uno puro | — | I 2.8 | [f-3] |
| CS3-fa91-mt1-P3d | Proponer tres llamadas que recorran todas las ramas del cond de la diferencia de alturas | casos de prueba, cobertura | ejercicio | 1 | puro (CL) | — | I 2.8 | [cs3_fa91_mt1] |
| CS3-fa91-mt1-P3f | Describir entradas y salidas de las auxiliares inventadas para la diferencia de alturas | contratos | ejercicio | 2 | puro (CL) | — | I 2.8 | [cs3_fa91_mt1] |
| CS3-sp93-mt2-P2b | Ponerle un nombre descriptivo a una auxiliar (distancia desde la ciudad base) | nombres, contratos | ejercicio | 1 | puro | — | I 2.8 | [cs3_sp93_mt2] |
| CS3-fa00-f-P1g | Proponer un buen nombre para un predicado recursivo dado | nombres | ejercicio | 1 | puro | — | I 2.8 | [cs3_fa00_f] |
| CS3-fa02-mt2-P3c | Revisar si la precondición de "multiplicar y sumar" es más estricta de lo necesario | precondiciones | ejercicio | 2 | puro | — | I 2.8 | [cs3_fa02_mt2] |
| CS3-fa03-mt2-P1.10 | Elegir el mejor nombre para un predicado recursivo sobre oraciones | nombres | ejercicio | 1 | puro | — | I 2.8 | [cs3_fa03_mt2] |
| CS3-fa04-mt2-P5b | Proponer tres casos de prueba, con resultado, para el contador de llamadas de Pascal | casos de prueba | ejercicio | 2 | puro | — | I 2.8 | [cs3_fa04_mt2] |
| CS3-fa05-mt1-P5c | Escribir casos de prueba completos para la función de la moneda que alcanza | casos de prueba | ejercicio | 1 | puro | — | I 2.8 | [cs3_fa05_mt1] |
| CS3-sp05-mt1-P1a | Diseñar pruebas de caja negra para "empieza o termina con la letra" | casos de prueba | ejercicio | 2 | puro; letras de una palabra (con cadenas) | — | I 2.8 | [cs3_sp05_mt1] |

### Parte I, capítulo 3 — Secuencias, conjuntos y funciones finitas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-MT1-1.P1b | Qué imprime y diagrama de cajas: `cons` de lista con par impropio, `cddr` de lista corta, `cadadr` | pares y listas | ejercicio | 1 | no | — | I 3.1 | [mt1-1] |
| 61A-MT1-3.P1b | Qué imprime y diagrama: `append` con vacía, `cons` de lista, `filter` con predicado mixto, `cddadr` | pares y listas | ejercicio | 1 | no | — | I 3.1 | [mt1-3] |
| 61A-MT2-1.P1 | Qué imprime y diagrama: `map caddr` con sublista corta (error), listas impropias, `append` de `cons` | pares y listas | ejercicio | 1 | no | — | I 3.1 | [mt2-1] |
| 61A-MT2-2.P1 | Qué imprime y diagrama: `list` con par, `append` con `cons`, `cdadar` | pares y listas | ejercicio | 1 | no | — | I 3.1 | [mt2-2] |
| 61A-MT2-2.P2 | Completar una composición de selectores que extrae un elemento de una lista anidada dada | selectores | ejercicio | 1 | no | SICP 2.25 | I 3.1 | [mt2-2] |
| 61A-MT2-3.P1 | Qué imprime y diagrama: `append`, `cons` con par final, `list` de `append`, `cdar` | pares y listas | ejercicio | 1 | no | — | I 3.1 | [mt2-3] |
| 61A-H4.2 | Último par de una lista | selección | ejercicio | 1 | no | SICP 2.17; L-99 P01 | I 3.2 | [hw] |
| 61A-L4.8 | Invertir una lista con `cons`/`car`/`cdr` | concatenar e invertir | ejercicio | 2 | no | SICP 2.18; L-99 P05 | I 3.3 | [labs] |
| 61A-L5.4 | Juego en grupo: cada uno define un `misterio` de dos listas con exactamente dos usos de `cons`, `append` o `list`; los demás lo adivinan probándolo y discuten qué casos de prueba revelan más | `cons` frente a `append` frente a `list`; diseño de pruebas | ejercicio | 2 | no | — | I 3.3 (actividad) | [labs] |
| 61A-H1.4 | Predicado: ¿está ordenada en forma ascendente una lista de números? | recorrido con dos elementos | ejercicio | 1 | no | — | I 3.6 | [hw] |
| 61A-H1.2 | Lista de los cuadrados de una lista de números | transformar | ejercicio | 1 | no | `cuadrados` del plan | I 3.5 | [hw] |
| 61A-L2.2 | Reemplazar en una lista plana cada aparición de un símbolo por otro | transformar | ejercicio | 1 | no | — | I 3.5 | [labs] |
| 61A-H1.3 | Cambiar pronombres en una frase: primera persona por segunda y viceversa, con un caso especial al comienzo | transformar con casos | ejercicio | 2 | no (lista de símbolos) | — | I 3.5 | [hw] |
| 61A-MT1-2.P4 | Quedarse con cada n-ésimo elemento de una lista | transformar con contador | ejercicio | 2 | no | complemento de L-99 P16 | I 3.5 | [mt1-2] |
| 61A-H5.10 | Escribir la igualdad estructural de listas de símbolos | comparar | ejercicio | 2 | no | SICP 2.54; `iguales?` del plan | I 3.6 | [hw] |
| 61A-L3.1 | Hallar dos formas de invertir el orden en que el contador de cambio prueba las monedas | recursión en árbol | ejercicio | 2 | no | SICP 1.2.2 | I 3.10 | [labs] |
| 61A-L3.2 | Medir cuántas llamadas hace cada orden de monedas (con dos monedas, comparar los árboles) | contar pasos | ejercicio | 2 | no (contar pasos como valor) | SICP 1.2.2 | I 3.10 | [labs] |
| 61A-L3.3 | Contador de cambio que recibe la lista de denominaciones | recursión en árbol | ejercicio | 2 | no | SICP 2.19 | I 3.10 | [labs] |
| 61A-H3.1a | Potencia rápida con proceso iterativo e invariante | iteración, invariante | ejercicio | 2 | no | SICP 1.16 | I 3.10 | [hw] |
| 61A-H3.2 | Buscar el siguiente número perfecto a partir de n, con un auxiliar de suma de divisores | búsqueda lineal | ejercicio | 2 | no (en el navegador, acotar n) | — | I 3.7 | [hw] |
| 61A-H3.3 | Describir para qué argumentos cambia el contador de cambio si se invierte el orden de sus casos base | casos base | ejercicio | 2 | no | — | I 3.10 | [hw] |
| 61A-H3.4 | Dar la fórmula que relaciona los parámetros de la potencia iterativa en cada paso | invariante | ejercicio | 2 | no | SICP 1.2.4 | I 3.7 | [hw] |
| 61A-H3.X1 | Contar las particiones de un entero | recursión en árbol | ejercicio | 2 | no | — | I 3.10 | [hw] |
| 61A-H3.X2 | Completar la analogía: contar particiones es como dar cambio con ciertas monedas | analogía de problemas | ejercicio | 2 | no | — | I 3.10 | [hw] |
| 61A-H3.X3 | Contar particiones con un proceso iterativo (solo llamadas de cola) | recursión de cola | ejercicio | 3 | no | — | I 3.10 | [hw] |
| 61A-H4.4 | Explicar por qué una versión iterativa de "cuadrados" devuelve la lista al revés y por qué el arreglo obvio falla | acumuladores | ejercicio | 2 | no | SICP 2.22 | I 3.7 | [hw] |
| 61A-MT1-1.P2 | Orden de crecimiento de dos procedimientos dados (uno con llamadas constantes, otro con factorial anidado) | orden de crecimiento | ejercicio | 2 | no | — | I 3.10 | [mt1-1] |
| 61A-MT1-1.P4 | Marcar cuáles de tres procedimientos generan proceso iterativo | recursivo frente a iterativo | ejercicio | 1 | no | — | I 3.7 | [mt1-1] |
| 61A-MT1-2.P2 | Verdadero/falso con justificación sobre el orden de crecimiento de un procedimiento que llama a otro desconocido | orden de crecimiento | ejercicio | 2 | no | — | I 3.10 | [mt1-2] |
| 61A-MT1-3.P2 | Orden de crecimiento del producto de dos llamadas de órdenes conocidos | orden de crecimiento | ejercicio | 1 | no | — | I 3.10 | [mt1-3] |
| 61A-MT1-3.P3a | Logaritmo entero en base 2 con proceso recursivo | recursión | ejercicio | 1 | no | — | I 3.7 | [mt1-3] |
| 61A-MT1-3.P3b | El mismo, con proceso iterativo | iteración | ejercicio | 1 | no | — | I 3.7 | [mt1-3] |
| 61A-F1.P2 | Completar una versión iterativa de "contar pares" | acumuladores | ejercicio | 1 | no | — | I 3.7 | [f-1] |
| 61A-F2.P2 | Valor de dos procedimientos casi iguales, uno con `if` y otro con `and` | formas especiales | ejercicio | 1 | no | — | I 3.7 | [f-2] |
| 61A-F2.P3 | Decir cuál de los dos anteriores genera proceso iterativo y por qué | posición de cola | ejercicio | 2 | no | — | I 3.7 | [f-2] |
| 61A-F3.P3 | Orden de crecimiento de tres variantes de "dos a la n" (una duplica la llamada recursiva) | orden de crecimiento | ejercicio | 2 | no | — | I 3.10 | [f-3] |
| 61A-N3 | Ejemplos de clase: contar con y sin iteración; ordenamiento por inserción; triángulo de Pascal recursivo y por filas | procesos | ejemplo | 2 | no | SICP 1.12 | I 3.10 | [notes] |
| 61A-L1b.4 | Quitar repetidos de una lista conservando la última aparición de cada elemento | conjuntos | ejercicio | 2 | no | — | I 3.8 | [labs] |
| 61A-L6.2 | Unión de conjuntos representados como listas ordenadas, en tiempo lineal | conjuntos ordenados | ejercicio | 2 | no | SICP 2.62 | I 3.8 | [labs] |
| 61A-MT1-2.P6a | "Cajón de medias" como lista de colores: decidir si algún color tiene cantidad impar, usando solo los selectores dados | abstracción, funciones finitas | ejercicio | 2 | no | — | I 3.9 | [mt1-2] |
| 61A-MT1-2.P6b | Cambiar la representación del cajón a pares color–cantidad y reescribir los selectores | cambio de representación | ejercicio | 2 | no | — | I 3.9 | [mt1-2] |
| 61A-MT1-3.P7a | Reescribir `assoc` usando un TAD de asociación (constructor y dos selectores) | listas de asociación | ejercicio | 1 | no | — | I 3.9 | [mt1-3] |
| 61A-MT1-3.P7b | Invertir una lista de asociación grupo → integrantes en integrante → grupo, respetando los TAD | listas de asociación | ejercicio | 2 | no | — | I 3.9 | [mt1-3] |
| 61A-MT2-2.P6a | Autómata finito como lista de transiciones: estado siguiente para un estado y una letra (0 si no hay transición) | función finita | ejercicio | 1 | no | L-99 P96 (autómata) | I 3.9 | [mt2-2] |
| 61A-MT2-2.P6b | Procesar una palabra completa con el autómata y devolver el estado final | recorrer con estado explícito | ejercicio | 2 | no (lista de letras o cadena) | L-99 P96 | I 3.9 | [mt2-2] |
| CS3-sp92-mt1-P4a | Enumerar los resultados posibles de member sobre una lista fija de tres meses | member | ejercicio | 1 | puro (CL) | — | I 3.2 | [cs3_sp92_mt1] |
| CS3-sp92-f-P5a | Predicado: ¿a aparece antes que b en una lista sin repetidos? | member, selección | ejercicio | 1 | puro (CL) | — | I 3.2 | [cs3_sp92_f] |
| CS3-sp93-mt2-P2c | Próxima ciudad de un recorrido circular, con dos llamadas como máximo | member | ejercicio | 1 | puro (CL) | — | I 3.2 | [cs3_sp93_mt2] |
| CS3-su98-mt1-P5 | Tomar desde la primera aparición de un elemento y los k siguientes | selección de tramo | ejercicio | 2 | puro; position/subseq de CL | L-99 P18 (afín) | I 3.2 | [cs3_su98_mt1] |
| CS3-sp94-f-P3 | Palabra del medio de una oración (si hay dos, la primera) | n-ésimo, longitud | ejercicio | 1 | puro; la oración es una lista de símbolos | — | I 3.2 | [cs3_sp94_f] |
| CS3-sp93-mt2-P1a | Agregar dos elementos al final de una lista usando append | concatenar | ejercicio | 1 | puro (CL) | — | I 3.3 | [cs3_sp93_mt2] |
| CS3-sp93-mt2-P1b | Lo mismo sin append (invertir, agregar con cons, invertir) | invertir | ejercicio | 1 | puro (CL) | L-99 P05 (usa invertir) | I 3.3 | [cs3_sp93_mt2] |
| CS3-su98-mt1-P6 | Reemplazar el tramo entre dos elementos (en cualquier orden) por otra lista, completando un let* | tramos, concatenar | ejercicio | 2 | puro; position/subseq de CL | L-99 P18/P21 (afín) | I 3.3 | [cs3_su98_mt1] |
| CS3-fa04-mt1-P4a | Completar respuestas que invierten el sentido de una frase ("odio" pasa a "amás") | concatenar oraciones | ejercicio | 1 | puro; oraciones de símbolos (se pasan a listas) | — | I 3.3 | [cs3_fa04_mt1] |
| CS3-fa92-mt2-P4 | Completar un mínimo recursivo sobre una lista no vacía | reducir | ejercicio | 1 | puro (CL) | — | I 3.4 | [cs3_fa92_mt2] |
| CS3-fa05-mt1-P2 | Sumar los números de una oración hasta el primero que no sea positivo | reducir con corte | ejercicio | 2 | puro; la oración es una lista | — | I 3.4 | [cs3_fa05_mt1] |
| CS3-fa91-f-P4a | Describir para qué entradas anda bien una versión errónea de quitar duplicados adyacentes | depuración | ejercicio | 2 | puro (CL) | L-99 P08 | I 3.5 | [cs3_fa91_f] |
| CS3-fa91-f-P4b | Corregir ese error con el cambio mínimo | depuración | ejercicio | 1 | puro (CL) | L-99 P08 | I 3.5 | [cs3_fa91_f] |
| CS3-fa96-mt2-P1a | Elevar al cuadrado los números del primer nivel de una lista | transformar | ejercicio | 1 | puro | SS `exaggerate` (caps. 8/14, afín) | I 3.5 | [cs3_fa96_mt2] |
| CS3-fa02-mt2-P1c | Valores absolutos de las diferencias entre números sucesivos | transformar por pares | ejercicio | 2 | puro; oración de números | — | I 3.5 | [cs3_fa02_mt2] |
| CS3-fa04-mt2-P1a | Quitar duplicados consecutivos de una oración, con recursión | transformar | ejercicio | 2 | puro; oración = lista | L-99 P08 | I 3.5 | [cs3_fa04_mt2] |
| CS3-fa91-f-P5 | ¿La primera palabra es la segunda con una letra insertada? (listas de letras) | comparar listas | ejercicio | 2 | puro (CL) | — | I 3.6 | [cs3_fa91_f] |
| CS3-sp92-f-P1a | Envolver k en n pares de paréntesis, recursivamente | generar | ejercicio | 1 | puro (CL) | — | I 3.6 | [cs3_sp92_f] |
| CS3-sp92-f-P1b | Describir qué devuelve esa función | generar | ejercicio | 1 | puro (CL) | — | I 3.6 | [cs3_sp92_f] |
| CS3-sp92-f-P5b | Orden alfabético entre dos palabras dadas como listas de letras | comparar | ejercicio | 2 | puro (CL) | — | I 3.6 | [cs3_sp92_f] |
| CS3-sp92-f-P6a | Dar un contraejemplo de una versión errónea de "una letra extra" | depuración | ejercicio | 1 | puro (CL) | mismo problema que CS3-fa91-f-P5 | I 3.6 | [cs3_sp92_f] |
| CS3-sp92-f-P6b | Describir los falsos positivos de esa versión para una palabra fija | depuración | ejercicio | 2 | puro (CL) | — | I 3.6 | [cs3_sp92_f] |
| CS3-sp92-f-P6c | Describir sus falsos negativos | depuración | ejercicio | 2 | puro (CL) | — | I 3.6 | [cs3_sp92_f] |
| CS3-sp94-f-P5 | ¿El mismo par de elementos consecutivos aparece dos veces en la lista? | comparar | ejercicio | 2 | puro | — | I 3.6 | [cs3_sp94_f] |
| CS3-fa00-f-P1f | Valor de un predicado recursivo ("ninguna sublista") en un ejemplo | predicado recursivo | ejercicio | 1 | puro | — | I 3.6 | [cs3_fa00_f] |
| CS3-fa02-mt2-P1a | Repetir diferencias absolutas hasta que quede un número (completar) | recursión hasta un punto fijo | ejercicio | 1 | puro; oración de números | — | I 3.6 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-PCa | Depurar el armado de las parejas válidas de una persona con el resto (una línea cambiada) | generar pares, depuración | ejercicio | 2 | puro; une nombres con word (se pasa a pares) | L-99 P26 (k=2, afín) | I 3.6 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-PCb | Depurar el armado de todas las parejas válidas de un grupo | generar pares, depuración | ejercicio | 2 | puro; se pasa a pares | L-99 P26 (k=2, afín) | I 3.6 | [cs3_fa02_mt2] |
| CS3-fa03-mt2-P2a | Hallar y corregir el error que hace que combos-for no termine | generar, depuración | ejercicio | 2 | puro; arma palabras "n-i" (se pasan a pares) | L-99 P22 (afín) | I 3.6 | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P2b | Hallar el segundo error y dar un caso que lo muestre | depuración | ejercicio | 2 | puro; se pasa a pares | — | I 3.6 | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P3 | Tiradas posibles de dos dados de n caras, sin repetir simétricas (completar) | generar combinaciones | ejercicio | 2 | puro; se pasa a pares | L-99 P26 (con repetición, afín) | I 3.6 | [cs3_fa03_mt2] |
| CS3-fa04-mt1-P4b | Predicado: ¿la oración empieza con las dos palabras dadas? | comparar prefijos | ejercicio | 1 | puro; oración = lista | — | I 3.6 | [cs3_fa04_mt1] |
| CS3-sp05-mt1-P3 | Contar los pares adyacentes iguales de una oración | comparar adyacentes | ejercicio | 1 | puro; oración = lista | L-99 P08/P09 (afín) | I 3.6 | [cs3_sp05_mt1] |
| CS3-fa92-f-P1d | Acumular en una tabla los votos de todos los estados, recursivamente y sin orden superior | acumulador | ejercicio | 2 | puro (CL) | — | I 3.7 | [cs3_fa92_f] |
| CS3-fa92-f-P1e | Ganador recursivo, recorriendo la tabla con el máximo como acumulador | acumulador | ejercicio | 2 | puro (CL) | — | I 3.7 | [cs3_fa92_f] |
| CS3-fa96-mt2-P1b | ¿La función de cuadrados es recursiva de cola o deja operaciones pendientes? | procesos recursivos e iterativos | ejercicio | 1 | puro | — | I 3.7 | [cs3_fa96_mt2] |
| CS3-fa00-f-P1e | Clasificar un predicado recursivo como de cola o no | recursión de cola | ejercicio | 1 | puro | — | I 3.7 | [cs3_fa00_f] |
| CS3-sp01-mt2-P1a | Resultado de una rutina de baile doblemente recursiva para el día 1 | recursión en árbol | ejercicio | 1 | puro; arma palabras como L1 (se pasan a pares) | — | I 3.10 | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P1b | Lo mismo para el día 2 | recursión en árbol | ejercicio | 2 | puro; se pasa a pares | — | I 3.10 | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P1c | Cantidad de pasos del día 3 | contar pasos | ejercicio | 2 | puro | — | I 3.10 | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P1d | Paso 90 del día 100, buscando un patrón | razonar sobre recursión en árbol | ejercicio | 3 | puro | — | I 3.10 | [cs3_sp01_mt2] |
| CS3-sp01-f-P6c | Cantidad de llamadas a cons de una recursión doble para n=5 | contar pasos | ejercicio | 2 | puro | — | I 3.10 | [cs3_sp01_f] |
| CS3-fa02-mt2-P2a | ¿Una función con acumulador y se es de cola o no? | recursión de cola | ejercicio | 1 | puro | — | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-P2b | Su valor con n=1 | traza | ejercicio | 1 | puro | — | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-P2c | Su valor con n=2 | traza | ejercicio | 1 | puro | — | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-P2d | Valor de otra expresión con la misma función (el texto no la trae) | traza | ejercicio | 2 | puro | — | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-P2e | Dar argumentos que produzcan longitud 6 o un bucle infinito; error frente a no terminación | terminación, orden de evaluación | ejercicio | 2 | puro (toca también la sec. 6.1) | — | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-P3a | Multiplicar y sumar sin `*` ni `/`, con recursión que deja operaciones pendientes | recursión sobre naturales | ejercicio | 2 | puro | SICP 1.17 (afín) | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa02-mt2-P3b | Lo mismo con recursión de cola | acumuladores | ejercicio | 2 | puro | SICP 1.18 (afín) | I 3.7 | [cs3_fa02_mt2] |
| CS3-fa03-mt2-P2c | Tipo de recursión de la auxiliar de combos-for | recursión de cola | ejercicio | 1 | puro | — | I 3.7 | [cs3_fa03_mt2] |
| CS3-fa04-mt2-P5a | Contar las llamadas recursivas que hace el cálculo del triángulo de Pascal | contar pasos | ejercicio | 2 | puro | SICP 1.12 (Pascal) | I 3.10 | [cs3_fa04_mt2] |
| CS3-fa05-mt1-P5a | Predicado: ¿es una moneda válida? (pertenencia a un conjunto fijo) | pertenencia | ejercicio | 1 | puro; usa member? (se pasa a lista de símbolos) | — | I 3.8 | [cs3_fa05_mt1] |
| CS3-fa91-mt1-P3a | Pulgadas de una altura representada como lista de asociación, usando assoc | listas de asociación | ejercicio | 1 | puro (CL) | — | I 3.9 | [cs3_fa91_mt1] |
| CS3-sp92-mt1-P4b | Armar una tabla para que assoc devuelva lo mismo que member | listas de asociación | ejercicio | 2 | puro (CL) | — | I 3.9 | [cs3_sp92_mt1] |
| CS3-sp92-mt2-P6a | Caso base de la lluvia total recursiva (tabla de meses) | recursión con tabla | ejercicio | 1 | puro (CL) | — | I 3.9 | [cs3_sp92_mt2] |
| CS3-sp92-mt2-P6b | Argumentos de la llamada recursiva | recursión con tabla | ejercicio | 1 | puro (CL) | — | I 3.9 | [cs3_sp92_mt2] |
| CS3-sp92-mt2-P6c | Primer argumento de member en el caso recursivo | recursión con tabla | ejercicio | 1 | puro (CL) | — | I 3.9 | [cs3_sp92_mt2] |
| CS3-fa92-f-P1c | Sumar votos a un candidato en una tabla, agregándolo si no está | actualizar funciones finitas | ejercicio | 2 | puro (CL) | — | I 3.9 | [cs3_fa92_f] |
| CS3-sp93-mt2-P2a | Distancia en una ruta circular, usando una tabla de distancias desde una ciudad | listas de asociación | ejercicio | 2 | puro (CL) | — | I 3.9 | [cs3_sp93_mt2] |
| PY-sp21-lab10.remove | Quitar de una lista todas las apariciones de un elemento (también en el lab 9 de sp15 y la discusión 10 de fa22) | recorrer y construir | ejercicio | 1 | no | — | I 3.5 | [py-sp21] |
| PY-fa22-lab10.duplicate | Duplicar cada elemento de una lista | recorrer y construir | ejercicio | 1 | no | L-99 P14 | I 3.5 | [py-fa22] |
| PY-sp22-lab10.pow | Potencia por cuadrados sucesivos: elevar al cuadrado la potencia de la mitad del exponente y corregir si es impar (también tarea 8 de sp23) | recursión logarítmica | ejercicio | 2 | no | SICP 1.2.4, 1.16 | I 3.10 | [py-sp22] |
| PY-sp23-hw08.cadr-caddr | Definir `cddr`, `cadr` y `caddr` a partir de `car` y `cdr` | selectores compuestos | ejercicio | 1 | no | — | I 3.1 | [py-sp23] |
| PY-sp23-hw09.ascending | Decidir si una lista de números está en orden no decreciente | comparar elementos consecutivos | ejercicio | 1 | no | — | I 3.6 | [py-sp23] |
| PY-sp23-hw09.interleave | Intercalar dos listas tomando un elemento de cada una por turno; lo que sobra va al final | recursión sobre dos listas | ejercicio | 1 | no | — | I 3.3 | [py-sp23] |
| PY-sp23-hw09.no-repeats | Quitar todos los repetidos de una lista conservando la primera aparición de cada valor | conjuntos como listas | ejercicio | 2 | no | — | I 3.8 | [py-sp23] |
| PY-sp21-hw08.accumulate-tail | La misma acumulación como proceso iterativo (recursión de cola) | recursión de cola | ejercicio | 2 | no | SICP 1.32b | I 5.6 | [py-sp21] |
| PY-fa19-hw09.replicate | Lista con `n` copias de un valor, con recursión de cola (también `tail-replicate` en labs de sp18 y sp21) | recursión de cola | ejercicio | 1 | no | L-99 P15 | I 3.7 | [py-fa19] |
| PY-sp18-hw08.ordered | Decidir si una lista está ordenada (fa21 la llama `ordered?`) | comparar consecutivos | ejercicio | 1 | no | — | I 3.6 | [py-sp18] |
| PY-sp18-hw08.sets | Conjuntos como listas ordenadas: `contains?`, `add`, `intersect` y `union` aprovechando el orden para cortar antes | conjuntos ordenados | ejercicio | 2 | no | SICP 2.61, 2.62 | I 3.8 | [py-sp18] |
| PY-fa19-hw06.unique | Lista con los valores distintos de otra | conjuntos | ejercicio | 1 | no | — | I 3.8 | [py-fa19] |
| PY-fa17-lab13.tally | Contar cuántas veces aparece cada nombre y devolver pares `(nombre cantidad)`, con auxiliares `count` y `unique` (extra) | funciones finitas | ejercicio | 2 | no | L-99 P10 (idea) | I 3.9 | [py-fa17] |
| PY-sp18-lab13.insert | Insertar un número en una lista ordenada (extra) | listas ordenadas | ejercicio | 1 | no | — | I 3.8 | [py-sp18] |
| PY-fa20-lab14.split-at | Partir una lista en las posiciones antes y después de `n`, devueltas como un par | partir listas | ejercicio | 2 | no | L-99 P17 | I 3.3 | [py-fa20] |
| PY-fa22-disc10.vir-fib | Fibonacci (números de Virahanka-Fibonacci) en Scheme | recursión en árbol | ejemplo | 1 | no | SICP 1.2.2 | I 3.10 | [py-fa22] |
| PY-fa22-disc10.list-concat | Concatenar dos listas sin `append` | concatenar | ejercicio | 1 | no | — | I 3.3 | [py-fa22] |
| PY-fa22-disc12.tail-helpers | `sum` y `reverse` con un auxiliar con acumulador | recursión de cola | ejercicio | 1 | no | — | I 3.7 | [py-fa22] |
| PY-fa22-disc13.nondecreaselist | Partir una lista en las corridas máximas no decrecientes (también proyecto de fa20 y sp21, examprep 8 de sp21) | agrupar consecutivos | ejercicio | 2 | no | L-99 P09 (idea) | I 3.6 | [py-fa22] |
| PY-fa19-disc10.basics | `sum`, `fib`, `reverse`, `append` y `cons-all` (agregar un elemento al frente de cada lista de una lista de listas) | recursión sobre listas | ejercicio | 1 | no | — | I 3.3 | [py-fa19] |
| PY-fa19-disc11.has-even | Decidir si una lista tiene algún número par | recorrer | ejercicio | 1 | no | — | I 3.2 | [py-fa19] |
| PY-sp21-ep08.skip | Saltear los primeros `n` elementos de una lista | recorrer | ejercicio | 1 | no | — | I 3.2 | [py-sp21] |
| PY-sp21-ep09.splice | Insertar valores en posiciones dadas de una lista [sin verificar el enunciado] | listas | ejercicio | 2 | no | L-99 P21 (idea) | I 3.3 | [py-sp21] |
| PY-sp23-final.Q5b | Emparejar una lista de largo par en una lista de pares de dos elementos; predecir `map` del resultado | listas | ejercicio | 2 | no | — | I 3.5 | [py-ex-sp23] |
| PY-sp23-proj04.P15 | En Scheme: numerar los elementos de una lista como pares `(índice valor)` | recorrer con índice | ejercicio | 1 | no | — | I 3.5 | [py-sp23] |

### Parte I, capítulo 4 — Árboles y grafos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-MT1-1.P7a | TAD hora del día `(h m am/pm)`: forma imprimible tipo `3:07pm` | registros | ejercicio | 1 | no (devolver cadena) | — | I 4.1 | [mt1-1] |
| 61A-MT1-1.P7b | Convertir una hora al número de 24 horas respetando la abstracción | registros | ejercicio | 1 | no | — | I 4.1 | [mt1-1] |
| 61A-MT1-1.P7c | Cambiar la representación interna a un número de 24 horas sin cambiar la interfaz | cambio de representación | ejercicio | 2 | no | — | I 4.1 | [mt1-1] |
| 61A-F3.P2 | Reescribir un producto de racionales que usa `caar`/`cdar` para que use constructor y selectores | respetar la abstracción | ejercicio | 1 | no | — | I 4.1 | [f-3] |
| 61A-N4 | Ejemplo de clase: mano de cartas; primero con palabras sueltas, después con un TAD carta (rango, palo) | abstracción de datos | ejemplo | 1 | no | — | I 4.1 | [notes] |
| 61A-LIB-resist | Circuitos de resistencias en serie y en paralelo como datos etiquetados; calcular la resistencia total | variantes etiquetadas | ejemplo | 2 | no | — | I 4.1 | [lib] |
| 61A-H5.3 | Móvil binario: constructores y selectores, peso total, ¿está equilibrado?, cambiar la representación | registros anidados | ejercicio | 2 | no | SICP 2.29 | I 4.2 | [hw] |
| 61A-L6.3 | Construir con `adjoin-set` los árboles de búsqueda de la figura del libro | árboles de búsqueda | ejercicio | 1 | no | SICP 2.3.3 | I 4.3 | [labs] |
| 61A-MT2-1.P2a | ¿Son todos los números de un árbol binario menores que un valor dado? | árboles binarios | ejercicio | 1 | no | — | I 4.3 | [mt2-1] |
| 61A-MT2-1.P2b | ¿Es un árbol binario un árbol de búsqueda? (usando el anterior) | árboles de búsqueda | ejercicio | 2 | no | — | I 4.3 | [mt2-1] |
| 61A-N5a | Ejemplo de clase: árbol del mundo (países, provincias, ciudades) con `datum`/`children`; mapear sobre un árbol; buscar un lugar; recorridos en profundidad y en anchura | árboles n-arios | ejemplo | 2 | no | — | I 4.4 | [notes] |
| 61A-MT2-1.P3 | Mayor cantidad de hijos de un nodo en un árbol n-ario | árbol/bosque | ejercicio | 2 | no | — | I 4.4 | [mt2-1] |
| 61A-MT2-2.P4 | Mayor suma de un camino de la raíz a una hoja en un árbol n-ario de números | árbol/bosque | ejercicio | 2 | no | — | I 4.4 | [mt2-2] |
| 61A-MT2-3.P3 | Lista de los datos de un árbol n-ario que cumplen un predicado | árbol y filtro | ejercicio | 2 | no | — | I 4.4 | [mt2-3] |
| 61A-F1.P3 | Completar con los selectores correctos un programa que lista las ciudades "San …" del árbol del mundo | respetar la abstracción | ejercicio | 1 | no | — | I 4.4 | [f-1] |
| 61A-F1.P4 | Dibujar el árbol que devuelve una función que acumula los valores de los ancestros en cada nodo | trazar recursión en árboles | ejercicio | 2 | no | — | I 4.4 | [f-1] |
| 61A-F3.P5 | Dibujar el resultado de una función misteriosa que suma 100 a los nodos internos y descarta el primer hijo | trazar recursión en árboles | ejercicio | 2 | no | — | I 4.4 | [f-3] |
| 61A-F3.P14 | Convertir un árbol n-ario en binario si ningún nodo tiene más de dos hijos; si no, falso | conversión de árboles | ejercicio | 2 | no | — | I 4.4 | [f-3] |
| 61A-H4.5 | Reemplazar una palabra por otra en una lista con sublistas, a cualquier profundidad | listas anidadas | ejercicio | 2 | no | `sustituir` del plan | I 4.5 | [hw] |
| 61A-H4.6 | Igual, con una lista de palabras viejas y otra de nuevas que se corresponden | listas anidadas | ejercicio | 2 | no | — | I 4.5 | [hw] |
| 61A-L5.3 | Invertir una lista y también todas sus sublistas | listas anidadas | ejercicio | 2 | no | SICP 2.27 | I 4.5 | [labs] |
| 61A-H5.1 | Valor y diagrama de una lista anidada; resultados de `append`, `cons` y `list` sobre dos listas | listas anidadas | ejercicio | 1 | no | SICP 2.24, 2.26 | I 4.5 | [hw] |
| 61A-LIB-calc | Calculadora: evaluar expresiones aritméticas en notación prefija (el bucle lector se omite) | árboles de expresión | ejemplo | 1 | no (el evaluador; el bucle lector sí) | — | I 4.6 | [lib] |
| 61A-H5.11 | Extender la calculadora con palabras como datos y operaciones sobre palabras; las palabras se autoevalúan salvo en posición de operador | evaluador | ejercicio | 2 | no (sin el bucle lector) | — | I 10 | [hw] |
| 61A-H5.X1 | Árboles de Huffman: decodificar, codificar, construir el árbol desde frecuencias, analizar el costo | árboles, codificación | ejercicio | 3 | no | SICP 2.67–2.72; L-99 P50 | I 4.2 | [hw] |
| 61A-H6.X | Inferir el tipo de cada parámetro de una definición citada a partir de cómo se usa (procedimiento, número, lista, palabra, desconocido, conflicto) | código como dato | ejercicio | 3 | no | — | I 4.6 | [hw] |
| 61A-LIB-maze | Camino en un laberinto de casillas, extendiendo todos los caminos en anchura | búsqueda en anchura | ejemplo | 2 | no | — | I 4.7 | [lib] |
| CS3-fa91-mt1-P3b | Constructor de alturas (pies, pulgadas) que omite los componentes en cero | registros, constructores | ejercicio | 1 | puro (CL) | — | I 4.1 | [cs3_fa91_mt1] |
| CS3-fa91-mt1-P3c | Completar la rama "con préstamo" de la diferencia entre dos alturas | registros | ejercicio | 2 | puro (CL) | — | I 4.1 | [cs3_fa91_mt1] |
| CS3-fa00-f-P2a | Corregir el predicado que distingue un conjunto etiquetado de una lista | variantes etiquetadas | ejercicio | 1 | puro | SICP 2.4 (datos etiquetados, afín) | I 4.1 | [cs3_fa00_f] |
| CS3-fa00-f-P2b | Agregar un elemento a un conjunto etiquetado que guarda su cardinal | conjuntos, abstracción | ejercicio | 2 | puro | SICP 2.3.3 adjoin-set | I 4.1 | [cs3_fa00_f] |
| CS3-sp01-f-P6d | Nombrar la idea que permite usar puntos sin saber cómo están representados | abstracción de datos | ejercicio | 1 | puro | — | I 4.1 | [cs3_sp01_f] |
| CS3-fa04-mt1-P3a | Constructor del tipo escuela (nombre corto, nombre completo, matrícula) y una llamada | registros, constructores | ejercicio | 1 | puro | — | I 4.1 | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P3b | Los tres selectores del tipo escuela | selectores | ejercicio | 1 | puro | — | I 4.1 | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P3c | Nombrar el predicado de pertenencia al tipo | predicado de tipo | ejercicio | 1 | puro | — | I 4.1 | [cs3_fa04_mt1] |
| CS3-fa96-mt2-P5 | Escribir como lista anidada un árbol binario dibujado (las hojas son átomos) | representación de árboles | ejercicio | 1 | puro | L-99 P54A (afín) | I 4.2 | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P6 | Lista de hojas de un árbol binario (completar) | recorrido | ejercicio | 1 | puro | SICP 2.28 fringe; L-99 P61A | I 4.2 | [cs3_fa96_mt2] |
| CS3-fa00-f-P3a | Armar con adjoin un conjunto que también sea un árbol válido, con suma mínima | representaciones que se confunden | ejercicio | 3 | puro | — | I 4.2 | [cs3_fa00_f] |
| CS3-fa00-f-P3b | Dibujar ese árbol | árboles | ejercicio | 2 | puro | — | I 4.2 | [cs3_fa00_f] |
| CS3-fa03-mt2-P5 | ¿Hay camino a casa en un bosque de bifurcaciones? (lugar abstracto, izquierda y derecha) | búsqueda en árbol binario con un tipo abstracto | ejercicio | 2 | puro | — | I 4.2 | [cs3_fa03_mt2] |
| CS3-sp94-mt2-P4 | Menor suma de un camino de la raíz a una hoja en un árbol n-ario, sin orden superior | árboles n-arios | ejercicio | 2 | puro | SS cap. 18 (árboles) | I 4.4 | [cs3_sp94_mt2] |
| CS3-sp94-f-P6 | Mayor cantidad de hijos de un nodo en un árbol n-ario | árboles n-arios | ejercicio | 2 | puro | SS cap. 18 (world-tree) | I 4.4 | [cs3_sp94_f] |
| CS3-fa92-f-P4a | Dar una entrada no vacía con la que una versión errónea de aplanar no falle | listas anidadas, depuración | ejercicio | 2 | puro (CL) | L-99 P07 | I 4.5 | [cs3_fa92_f] |
| CS3-fa92-f-P4b | Valor o error de esa versión con una lista de dos átomos | traza | ejercicio | 1 | puro (CL) | L-99 P07 | I 4.5 | [cs3_fa92_f] |
| CS3-fa92-f-P4c | Diagnosticar la causa del error entre varias opciones | depuración | ejercicio | 2 | puro (CL) | L-99 P07 | I 4.5 | [cs3_fa92_f] |
| CS3-fa92-f-P4d | Corregir aplanar con cambios mínimos | depuración | ejercicio | 2 | puro (CL) | L-99 P07 | I 4.5 | [cs3_fa92_f] |
| CS3-sp92-f-P5d | ¿Está una palabra (lista de letras) en una estructura anidada de palabras? | recursión sobre car y cdr | ejercicio | 2 | puro (CL) | — | I 4.5 | [cs3_sp92_f] |
| CS3-fa96-mt2-P2a | Llamada de dos elementos que una versión errónea de "cuadrados en profundidad" resuelva bien | depuración | ejercicio | 2 | puro | — | I 4.5 | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P2b | Llamada con la que no eleve ningún número | depuración | ejercicio | 2 | puro | — | I 4.5 | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P2c | Llamada que provoque error (o no termine), indicando cuál | depuración | ejercicio | 2 | puro | — | I 4.5 | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P3 | Lista de los números que aparecen a cualquier profundidad (completar) | aplanar con filtro | ejercicio | 2 | puro | L-99 P07 (afín) | I 4.5 | [cs3_fa96_mt2] |
| CS3-sp01-f-P6a | Valor de una recursión doble que arma pares de vacíos, para n=1 | estructura anidada | ejercicio | 1 | puro | — | I 4.5 | [cs3_sp01_f] |
| CS3-sp01-f-P6b | Diagrama de cajas y punteros para n=2 | pares, estructura compartida | ejercicio | 2 | puro | — | I 4.5 | [cs3_sp01_f] |
| CS3-fa02-f-P5a | Depurar la función que da la secuencia de a y d de c…r hasta un elemento: caso de error | caminos en listas anidadas | ejercicio | 3 | puro; arma una palabra de a/d (se pasa a lista) | — | I 4.5 | [cs3_fa02_f] |
| CS3-fa02-f-P5b | El error lógico que queda (orden de las letras) y su corrección | depuración | ejercicio | 3 | puro; se pasa a lista | — | I 4.5 | [cs3_fa02_f] |
| CS3-sp01-mt2-P3a | Corregir una calculadora infija con suma y producto (precedencia) para el caso de solo sumas | expresiones aritméticas | ejercicio | 2 | puro; oración de números y símbolos = lista | — | I 10 | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P3b | Corregir el bucle infinito que aparece con productos | expresiones, terminación | ejercicio | 3 | puro | — | I 10 | [cs3_sp01_mt2] |
| PY-sp18-hw08.nodots | Convertir una estructura con pares con punto, posiblemente anidada, en una lista propia equivalente | pares impropios | ejercicio | 2 | no | — | I 4.5 | [py-sp18] |
| PY-sp15-hw7.bst-sets | Conjuntos como árboles binarios de búsqueda: `in?` y `as-list` sobre una abstracción `tree`/`entry`/`left`/`right` | ABB | ejercicio | 2 | no | SICP 2.3.3, 2.63 | I 4.3 | [py-sp15] |
| PY-sp18-hw09.how-many-dots | Contar cuántos pares con punto (colas que no son lista) hay en una estructura anidada | recursión sobre `car` y `cdr` | ejercicio | 2 | no | — | I 4.5 | [py-sp18] |
| PY-sp15-hw8.substitute | Reemplazar un símbolo por otro en toda una lista anidada (también lab 12 de sp23) | listas anidadas | ejercicio | 2 | no | — | I 4.5 | [py-sp15] |
| PY-sp15-hw8.sub-all | Reemplazar a la vez varios símbolos por otros, dados en dos listas paralelas | listas anidadas | ejercicio | 2 | no | — | I 4.5 | [py-sp15] |
| PY-sp18-hw09.derive | Derivación simbólica: `derive-sum`, `derive-product`, constructores que simplifican, y el caso de la potencia con `make-exp` y `derive-exp` (también fa19, fa20, sp21) | expresiones simbólicas | ejercicio | 3 | no | SICP 2.3.2, 2.56 | I 10 | [py-sp18] |
| PY-sp22-lab14.filter-odd | Sobre una abstracción de árbol n-ario, reemplazar las etiquetas impares | árboles n-arios | ejercicio | 2 | no | — | I 4.4 | [py-sp22] |
| PY-sp22-lab12.city | Abstracción de ciudad (nombre, latitud, longitud): distancia entre dos ciudades y la más cercana a un punto | abstracción de datos | ejercicio | 1 | no | — | I 4.1 | [py-sp22] |
| PY-sp22-lab12.teacher-student | Abstracciones de alumno y docente; asistir a clase y dictar clase devuelven registros nuevos | abstracción de datos, registros | ejercicio | 2 | no | — | I 4.1 | [py-sp22] |
| PY-sp22-lab12.rational | Racionales con constructor que reduce por el MCD, suma y producto | abstracción de datos | ejemplo | 1 | no | SICP 2.1.1 | I 4.1 | [py-sp22] |
| PY-sp22-hw07.kwlist | Listas de pares clave–valor con dos representaciones distintas detrás de la misma interfaz (construir, claves, valores, agregar, primer valor de una clave); el código cliente no cambia al cambiar la representación | abstracción, cambio de representación | ejercicio | 2 | no | — | I 4.1 | [py-sp22] |
| PY-fa22-disc12.replace-helper | Reemplazar un símbolo por una expresión dentro de una expresión anidada (la parte pura de la macro `replace`) | listas anidadas | ejercicio | 2 | no | — | I 4.5 | [py-fa22] |
| PY-sp21-ep07.find-in-tree | Camino de etiquetas desde la raíz hasta un objetivo en un árbol n-ario, o lista vacía | árboles n-arios, recursión mutua | ejercicio | 2 | no | — | I 4.4 | [py-sp21] |
| PY-sp21-ep08.infix | Evaluar una expresión infija con `+`, `*`, paréntesis y variables, respetando la precedencia | expresiones aritméticas | ejercicio | 3 | no (usa `eval` para variables; en el curso, un entorno) | — | I 10 | [py-sp21] |
| PY-sp21-ep08.directions | Devolver la expresión de `car` y `cdr` que extrae un número de una lista anidada con nombre | programas como datos, listas anidadas | ejercicio | 2 | no | — | I 4.5 | [py-sp21] |
| PY-mb-proj.tree-sums | Lista de las sumas de cada camino de la raíz a una hoja en un árbol n-ario | árboles n-arios | ejercicio | 2 | no | — | I 4.4 | [py-mb] |

### Parte I, capítulo 5 — Funciones de orden superior

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-L2.1 | Experimentos con `lambda`: aplicar una lambda, un fabricante de sumadores, nombrar lambdas, pasar `+` como argumento | funciones como valores | ejemplo | 1 | no | SICP 1.3.2 | I 5.1 | [labs] |
| 61A-L2.3 | Si `((g) 1)` vale 3, deducir cuántos argumentos tiene `g` y qué tipo de valor devuelve | funciones que devuelven funciones | ejercicio | 1 | no | — | I 5.1 | [labs] |
| 61A-L2.4 | Para cinco expresiones con distintos anidamientos de llamadas a `f`, definir un `f` que las haga válidas y decir el valor | funciones de orden superior | ejercicio | 2 | no | — | I 5.1 | [labs] |
| 61A-L3.4 | Aplicar una función solo si el argumento cumple un predicado; si no, falso | funciones como argumento | ejercicio | 1 | no | — | I 5.3 | [labs] |
| 61A-MT1-1.P1a-2 | Valor de una lambda aplicada que elige `+` o `*` con un `if` | funciones como valores | ejercicio | 1 | no | — | I 5.1 | [mt1-1] |
| 61A-H2.2 | Generalizar "cuadrados" y "Pig Latin de cada palabra" en un `every` que aplica cualquier función | abstraer un patrón | ejercicio | 1 | no (con listas) | `map` | I 5.2 | [hw] |
| 61A-N2 | Ejemplos de clase: área de figuras como generalización; sumas de cuadrados y de cubos que se vuelven un `sum` de orden superior; `keep` a partir de tres filtros parecidos | abstracción funcional | ejemplo | 1 | no | SICP 1.3.1 | I 5.2 | [notes] |
| 61A-MT1-2.P5 | Generalizar dos procedimientos que combinan elementos consecutivos (diferencias, palabras pegadas) y reescribirlos con la generalización | abstraer un patrón | ejercicio | 2 | no (el segundo con cadenas) | — | I 5.2 | [mt1-2] |
| 61A-H5.4 | Elevar al cuadrado todos los números de un árbol, directo y con `map` | árboles y `map` | ejercicio | 1 | no | SICP 2.30 | I 5.2 | [hw] |
| 61A-H5.5 | Abstraer el anterior en un `tree-map` | árboles y `map` | ejercicio | 2 | no | SICP 2.31 | I 5.2 | [hw] |
| 61A-N5b | Ejemplo de clase: `deep-map` sobre listas anidadas y `map` sobre árboles n-arios | árboles y `map` | ejemplo | 2 | no | — | I 5.2 | [notes] |
| 61A-H5.6 | Todos los subconjuntos de un conjunto, completando un esqueleto con `map` | generar | ejercicio | 2 | no | SICP 2.32; afín a L-99 P26 | I 5.2 | [hw] |
| 61A-L2.7 | Fabricar un predicado que compara con una palabra fija | currificación | ejercicio | 1 | no | — | I 5.3 | [labs] |
| 61A-L3.5 | Fabricar la versión "segura" de una función a partir de un predicado de tipo | funciones que devuelven funciones | ejercicio | 1 | no | — | I 5.3 | [labs] |
| 61A-F1.P1 | Fabricar el selector del n-ésimo elemento | currificación | ejercicio | 1 | no | — | I 5.3 | [f-1] |
| 61A-MT1-1.P6a | ¿Está una lista ordenada según un comparador dado? | comparador como argumento | ejercicio | 1 | no | — | I 5.3 | [mt1-1] |
| 61A-MT1-1.P6b | Fabricar el verificador de orden a partir del comparador | currificación | ejercicio | 2 | no | — | I 5.3 | [mt1-1] |
| 61A-MT1-3.P5 | Juego de completar un cuento: a partir de una plantilla con marcas de sustantivo y adjetivo, devolver la función que las rellena en orden | funciones que devuelven funciones | ejercicio | 2 | no (lista de símbolos) | — | I 5.3 | [mt1-3] |
| 61A-L2.5 | Valor de aplicar a 0 combinaciones de una función que aplica tres veces otra, con el sucesor | composición repetida | ejercicio | 2 | no | afín a SICP 1.41 | I 5.5 | [labs] |
| 61A-L2.6 | Lo mismo con un sucesor definido por el usuario | composición repetida | ejercicio | 2 | no | — | I 5.5 | [labs] |
| 61A-H2.1e | Aplicar dos veces una función, y anidar esa idea | composición | ejercicio | 2 | no | SICP 1.41 | I 5.5 | [hw] |
| 61A-H2.1f | Aplicar n veces una función | composición repetida | ejercicio | 2 | no | SICP 1.43 | I 5.8 | [hw] |
| 61A-F3.P4 | Con `compose`, "especializar" y "cambiar el orden de argumentos", elegir la definición correcta de tres funciones | composición, secciones | ejercicio | 2 | no | — | I 5.5 | [f-3] |
| 61A-H4.X1 | A partir del nombre de un `c…r` (cualquier combinación de a y d), devolver la función correspondiente | composición generada | ejercicio | 2 | no (con `symbol->string`) | — | I 5.5 | [hw] |
| 61A-F2.P10 | Hallar la posición de un valor en una lista anidada y devolver el selector que extrae esa posición de cualquier estructura de igual forma | composición generada | ejercicio | 3 | no | — | I 5.5 | [f-2] |
| 61A-H2.1a | Producto de los términos de una serie, de orden superior | acumular | ejercicio | 1 | no | SICP 1.31a | I 5.6 | [hw] |
| 61A-H2.1b | Generalizar suma y producto en un acumulador | acumular | ejercicio | 2 | no | SICP 1.32a | I 5.6 | [hw] |
| 61A-H2.1c | Acumular solo los términos que cumplen un filtro | acumular con filtro | ejercicio | 2 | no | SICP 1.33 | I 5.6 | [hw] |
| 61A-H5.7 | Acumular "columna por columna" una lista de listas | plegar | ejercicio | 2 | no | SICP 2.36 | I 5.6 | [hw] |
| 61A-H5.8 | Producto escalar, matriz por vector, transpuesta y producto de matrices con acumular | plegar | ejercicio | 2 | no | SICP 2.37 | I 5.6 | [hw] |
| 61A-H5.9 | Plegado a izquierda frente a derecha: resultados y qué propiedad hace que coincidan | plegar | ejercicio | 2 | no | SICP 2.38 | I 5.6 | [hw] |
| 61A-MT2-3.P2 | Acumular sobre una lista anidada a cualquier profundidad | plegar árboles | ejercicio | 2 | no | `plegar-arbol` del plan | I 5.6 | [mt2-3] |
| 61A-N4b | Ejemplo de clase: MapReduce de juguete sobre listas (`mapreduce`, agrupar por clave, contar palabras, buscar la más frecuente) | map + plegar | ejemplo | 2 | no (datos en listas) | — | I 5.6 | [notes] |
| 61A-L13.2a | Contar las apariciones de cada palabra en un conjunto de líneas con un mapeador y un reductor | map + plegar | ejercicio | 2 | no si el texto va como lista (el original usa un clúster) | — | I 5.6 | [labs] |
| 61A-L13.2b | Con el resultado anterior, la palabra más frecuente | plegar | ejercicio | 1 | ídem | — | I 5.6 | [labs] |
| 61A-L13.2c | Con el resultado anterior, las palabras que aparecen una sola vez | filtrar | ejercicio | 1 | ídem | — | I 5.6 | [labs] |
| 61A-L13.3a | Devolver las líneas que coinciden con un patrón con comodines, usando un `match?` dado | filtrar | ejercicio | 2 | ídem | SS cap. 16 (reconocedor de patrones) | I 5.6 | [labs] |
| 61A-H13.1a | Índice invertido: para cada palabra, los documentos donde aparece | map + agrupar | ejercicio | 2 | ídem | — | I 5.6 | [hw] |
| 61A-H13.1b | Índice invertido solo con palabras de al menos N letras | map + filtrar | ejercicio | 1 | ídem | — | I 5.6 | [hw] |
| 61A-H13.2a | Correos simulados: contar cuántas veces aparece cada asunto | map + plegar | ejercicio | 2 | ídem | — | I 5.6 | [hw] |
| 61A-H13.2b | Ordenar los asuntos por frecuencia (en el original, aprovechando el orden por clave) | ordenar | ejercicio | 2 | ídem | — | I 5.6 | [hw] |
| 61A-H13.2c | Contar por remitente los correos con los asuntos más frecuentes | map + plegar | ejercicio | 2 | ídem | — | I 5.6 | [hw] |
| 61A-F1.P10 | Predecir el resultado de dos MapReduce sobre pares clave–valor (uno con error de tipos en el reductor) | map + plegar | ejercicio | 2 | ídem | — | I 5.6 | [f-1] |
| 61A-H2.1g | Mejora iterativa: un procedimiento general que repite "mejorar" hasta "suficientemente bueno" | funcionales recursivos | ejercicio | 2 | no | SICP 1.46 | I 5.8 | [hw] |
| 61A-H5.X2 | Programación por ejemplos: a partir de un patrón como `((1 2) (3 4) ...)` construir la función que reagrupa una lista de ese modo | funciones construidas | ejercicio | 3 | no | — | I 5.8 | [hw] |
| 61A-H9.X2 | Dada una función hecha de `car` y `cdr`, devolver su nombre (`cadr`, `cddar`, …) | funciones como datos opacos | ejercicio | 3 | no (se la aplica a una estructura armada a propósito) | — | I 5.5 | [hw] |
| CS3-fa92-mt2-P1 | Decidir qué tipo de valor devuelven tres funciones de orden superior sobre transacciones | tipos de funciones de orden superior | ejercicio | 2 | puro (CL); una usa days-between | — | I 5.1 | [cs3_fa92_mt2] |
| CS3-fa92-mt2-P3 | Pasar transacciones de formato con signo a formato retiro/depósito, sin recursión | map | ejercicio | 2 | puro (CL) | — | I 5.1 | [cs3_fa92_mt2] |
| CS3-sp92-mt2-P3c | Qué pasa si el predicado auxiliar tiene dos parámetros y se le pasa a filtrar | aridad de funciones pasadas | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_sp92_mt2] |
| CS3-sp92-mt2-P4 | Lluvia total con map, buscando cada mes en la tabla | map y assoc | ejercicio | 2 | puro (CL) | — | I 5.6 | [cs3_sp92_mt2] |
| CS3-sp92-mt2-P5 | Valor de esa versión con meses repetidos y ausentes | traza | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_sp92_mt2] |
| CS3-sp94-mt2-P1 | Predecir 4 expresiones: map con lambda, append con átomo, lambda aplicada, cadr | map, lambda | ejercicio | 1 | puro; una usa first/bf | — | I 5.1 | [cs3_sp94_mt2] |
| CS3-fa00-f-P1b | Valor de map reverse sobre una lista de listas | map | ejercicio | 1 | puro | — | I 5.1 | [cs3_fa00_f] |
| CS3-fa00-f-P1c | Valor de map con un número en lugar de una lista (error) | map, errores | ejercicio | 1 | puro | — | I 5.1 | [cs3_fa00_f] |
| CS3-sp01-mt1-P2a | Dominio y recorrido de una función que recibe dos funciones y devuelve una de ellas | contratos de orden superior | ejercicio | 2 | puro | — | I 5.1 | [cs3_sp01_mt1] |
| CS3-sp01-mt1-P2b | Completar paréntesis y argumentos para que la llamada devuelva 2 | funciones como valores | ejercicio | 2 | puro | — | I 5.1 | [cs3_sp01_mt1] |
| CS3-sp01-mt1-P5a | Valor, sobre la lista vacía, de una función que antepone 1 a "sumar uno a cada elemento" | map | ejercicio | 1 | puro; se/every (cons/map) | — | I 5.1 | [cs3_sp01_mt1] |
| CS3-sp01-mt1-P5b | Valor de aplicarla dos veces | map, composición | ejercicio | 1 | puro | — | I 5.1 | [cs3_sp01_mt1] |
| CS3-sp01-f-P1f | Valor de aplicar dos veces el cuadrado mediante una lambda que recibe una función | funciones como argumentos | ejercicio | 1 | puro | SICP 1.41 (afín) | I 5.1 | [cs3_sp01_f] |
| CS3-fa91-f-P3a | Generalizar dos contadores de coincidencias posición a posición con un predicado como parámetro | abstracción funcional | ejercicio | 2 | puro (CL) | caso Mastermind | I 5.2 | [cs3_fa91_f] |
| CS3-fa91-f-P3b | Reescribir los dos contadores con la función general | abstracción funcional | ejercicio | 2 | puro (CL) | caso Mastermind | I 5.2 | [cs3_fa91_f] |
| CS3-fa92-f-P3a | Generalizar dos validadores con un predicado como parámetro | abstracción funcional | ejercicio | 1 | puro (CL) | — | I 5.2 | [cs3_fa92_f] |
| CS3-fa92-f-P3b | Escribir el validador de transacciones con la versión general | abstracción funcional | ejercicio | 1 | puro (CL) | — | I 5.2 | [cs3_fa92_f] |
| CS3-sp92-f-P3a | Qué operador de orden superior produce cada expansión que muestra el "Evaluation Modeler" | sustitución de funciones de orden superior | ejercicio | 2 | puro (CL) | — | I 5.6 | [cs3_sp92_f] |
| CS3-sp92-f-P3b | Expansión de reduce con un predicado de un solo argumento | sustitución, aridad | ejercicio | 2 | puro (CL) | — | I 5.6 | [cs3_sp92_f] |
| CS3-sp01-mt2-P2a | Clasificar el pegado de palabras según los patrones (mapeo, filtro, combinación…) | patrones de recursión | ejercicio | 1 | puro | SS cap. 14 (patrones) | I 5.2 | [cs3_sp01_mt2] |
| CS3-fa02-mt2-P1b | Clasificar "última diferencia" según esos patrones | patrones de recursión | ejercicio | 1 | puro | SS cap. 14 | I 5.2 | [cs3_fa02_mt2] |
| CS3-fa03-mt2-P1.9 | Clasificar un predicado recursivo sobre oraciones según esos patrones | patrones de recursión | ejercicio | 1 | puro | SS cap. 14 | I 5.2 | [cs3_fa03_mt2] |
| CS3-sp92-f-P2 | Definir una función sin argumentos que devuelva otra, para que la doble aplicación dé 3 | devolver funciones | ejercicio | 1 | puro (CL funcall) | — | I 5.1 | [cs3_sp92_f] |
| CS3-sp92-f-P5c | Adaptar el ordenamiento por inserción del caso Statistics para ordenar palabras | orden con comparación parametrizada | ejercicio | 2 | puro (CL) | L-99 P28 (afín); caso Statistics | I 5.3 | [cs3_sp92_f] |
| CS3-sp94-f-P4 | Devolver un predicado que verifique una relación en cada par de consecutivos | devolver funciones | ejercicio | 2 | puro | — | I 5.3 | [cs3_sp94_f] |
| CS3-sp01-f-P2c | Devolver una función que filtre una oración de nombres con un predicado dado | devolver funciones, filtrar | ejercicio | 1 | puro; keep (filtrar) | — | I 5.3 | [cs3_sp01_f] |
| CS3-fa02-f-P1g | Completar solo paréntesis para que una función currificada aplique dos veces y dé un número | currificación | ejercicio | 3 | puro | SICP 1.41 (afín) | I 5.1 | [cs3_fa02_f] |
| CS3-fa04-mt2-P4c | Devolver un predicado de pertenencia a la oración dada | devolver funciones | ejercicio | 1 | puro | — | I 5.3 | [cs3_fa04_mt2] |
| CS3-fa92-mt2-P2a | Cuerpo de un predicado interno (mes y monto) para filtrar transacciones | filtrar, clausuras | ejercicio | 2 | puro (CL, defun interno) | — | I 5.4 | [cs3_fa92_mt2] |
| CS3-fa92-mt2-P2b | Qué cambio de una función rompe un caso de prueba y deja bien otro | filtrar, pruebas | ejercicio | 2 | puro (CL) | — | I 5.4 | [cs3_fa92_mt2] |
| CS3-fa92-mt2-P2c | Filtrar dos veces: primero por mes, después por monto | composición de filtros | ejercicio | 2 | puro (CL) | — | I 5.4 | [cs3_fa92_mt2] |
| CS3-fa00-f-P5a | Llamada a "todos?" con una lambda: ¿todos los números son mayores que 3? | cuantificadores | ejercicio | 1 | puro | — | I 5.4 | [cs3_fa00_f] |
| CS3-sp01-f-P1d | Completar el predicado de keep para obtener una sublista dada | filtrar | ejercicio | 1 | puro | — | I 5.4 | [cs3_sp01_f] |
| CS3-fa02-f-P1d | Valor de filtrar con la identidad una lista con "", (), #f y procedimientos | filtrar, veracidad | ejercicio | 2 | puro (filter de STk) | — | I 5.4 | [cs3_fa02_f] |
| CS3-sp94-f-P2 | ¿Qué procedimientos tiene sentido pasar a repeated con 4? | composición repetida | ejercicio | 2 | conceptual; una opción es random | SICP 1.43 | I 5.8 | [cs3_sp94_f] |
| CS3-sp01-mt1-P5c | Oración de 1 a b sin recursión (repetir la función anterior) | composición repetida | ejercicio | 2 | puro | L-99 P22; SICP 1.43 | I 5.8 | [cs3_sp01_mt1] |
| CS3-sp01-mt1-P5d | Oración de a a b usando la de 1 a b | composición | ejercicio | 2 | puro | L-99 P22 | I 5.8 | [cs3_sp01_mt1] |
| CS3-fa02-f-P1f | Valor de every con una función que usa repeated de un sucesor | composición repetida | ejercicio | 2 | puro | SICP 1.43 | I 5.8 | [cs3_fa02_f] |
| CS3-fa04-mt2-P4a | Devolver la composición de una función consigo misma | componer | ejercicio | 1 | puro | SICP 1.41 | I 5.5 | [cs3_fa04_mt2] |
| CS3-fa91-mt2-P1 | Elegir operadores de orden superior para que dos funciones den 5 | reduce, map, filtrar | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_fa91_mt2] |
| CS3-fa91-mt2-P2 | Valor o error de reduce y filtrar con funciones de aridad equivocada | plegar, aridad | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_fa91_mt2] |
| CS3-fa91-mt2-P3a | Lista de 3 o más elementos con la que un mínimo erróneo plegado igual da bien | plegar, pruebas | ejercicio | 2 | puro (CL) | caso Statistics | I 5.6 | [cs3_fa91_mt2] |
| CS3-fa91-mt2-P3b | Describir todas las listas que no revelan ese error | pruebas | ejercicio | 2 | puro (CL) | caso Statistics | I 5.6 | [cs3_fa91_mt2] |
| CS3-fa91-f-P1 | Promedio de calificaciones ponderado por cantidad, con map y reduce | plegar | ejercicio | 1 | puro (CL) | SS ej. 8.11 gpa (afín) | I 5.6 | [cs3_fa91_f] |
| CS3-fa92-f-P1a | Para cada estado, ganador y total de votos de ese ganador, sin recursión | map, filtrar, plegar | ejercicio | 3 | puro (CL) | — | I 5.6 | [cs3_fa92_f] |
| CS3-fa92-f-P1b | Ganador de la elección con orden superior | plegar (máximo) | ejercicio | 2 | puro (CL) | — | I 5.6 | [cs3_fa92_f] |
| CS3-sp92-mt2-P1 | Completar con reduce, map y filtrar la lluvia total | composición de funciones de orden superior | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_sp92_mt2] |
| CS3-sp92-mt2-P2 | Valor de esa versión con meses repetidos | traza | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_sp92_mt2] |
| CS3-sp92-f-P7a | Máxima prioridad de una lista de reglas | map y plegar | ejercicio | 1 | puro (CL) | — | I 5.6 | [cs3_sp92_f] |
| CS3-fa00-f-P5b | Contar los elementos que cumplen un predicado usando solo accumulate (completar) | plegar | ejercicio | 3 | puro | — | I 5.6 | [cs3_fa00_f] |
| CS3-sp01-mt1-P4a | Qué cambio explica un resultado erróneo de suma de cuadrados con accumulate | plegar a derecha, orden de argumentos | ejercicio | 2 | puro | — | I 5.6 | [cs3_sp01_mt1] |
| CS3-sp01-mt1-P4b | El segundo cambio, que la deja correcta | plegar | ejercicio | 2 | puro | — | I 5.6 | [cs3_sp01_mt1] |
| CS3-fa02-f-P1e | Completar un reduce sobre una lista de procedimientos para que dé la división | plegar sobre funciones | ejercicio | 2 | puro | — | I 5.6 | [cs3_fa02_f] |
| CS3-fa04-mt2-P1b | Quitar duplicados consecutivos sin recursión explícita | plegar | ejercicio | 3 | puro | L-99 P08 | I 5.6 | [cs3_fa04_mt2] |
| CS3-sp05-mt2-P1 | Escribir un accumulate que pliega de izquierda a derecha | plegar a izquierda | ejercicio | 2 | puro | SICP 2.38 fold-left; SS cap. 19 | I 5.6 | [cs3_sp05_mt2] |
| CS3-fa02-mt2-PCc | Todas las parejas, usando la función de parejas válidas con un predicado siempre verdadero | funciones constantes | ejercicio | 1 | puro | L-99 P26 (k=2) | I 5.7 | [cs3_fa02_mt2] |
| CS3-sp94-mt2-P3 | Aplicar una función a cada cola de una lista (como map, pero sobre colas) | funcionales recursivos | ejercicio | 2 | puro | maplist de CL | I 5.8 | [cs3_sp94_mt2] |
| CS3-fa05-mt2-P5 | Montos posibles con n monedas de 1, 5 y 10 (completar una recursión en árbol) | recursión en árbol, map | ejercicio | 3 | puro | SICP 1.2.2 count-change (afín) | I 5.9 | [cs3_fa05_mt2] |
| CS3-sp94-f-P8 | ¿Es satisfacible una función booleana de n argumentos? (probar todas las asignaciones) | generar y probar | ejercicio | 3 | puro | L-99 P48 | I 5.9 | [cs3_sp94_f] |
| CS3-fa02-mt2-P1d | Encontrar dos ternas de dígitos distintos con la misma "última diferencia" igual a 1 | búsqueda | ejercicio | 2 | puro | — | I 5.9 | [cs3_fa02_mt2] |
| PY-sp23-lab11.make-adder | Procedimiento que recibe `n` y devuelve otro que suma `n` a su argumento | funciones que devuelven funciones | ejercicio | 1 | no | SICP 1.3.4 | I 5.3 | [py-sp23] |
| PY-sp23-lab11.composed | Componer dos procedimientos de un argumento | composición | ejercicio | 1 | no | SICP 1.42 | I 5.5 | [py-sp23] |
| PY-sp23-lab11.repeat | Devolver el procedimiento que aplica `f` `n` veces seguidas | funcionales recursivos | ejercicio | 2 | no | SICP 1.43 | I 5.8 | [py-sp23] |
| PY-sp23-hw09.my-filter | Escribir `filter` sin usar el predefinido | filtrar | ejercicio | 1 | no | — | I 5.4 | [py-sp23] |
| PY-fa22-hw08.accumulate | Acumulador general: combinar los términos `term(1)` … `term(n)` con un operador y un valor inicial (fa20, fa21, fa22, sp21) | plegado numérico | ejercicio | 2 | no | SICP 1.32 | I 5.6 | [py-fa22] |
| PY-sp15-hw8.deep-map | Aplicar un procedimiento a cada átomo de una lista anidada, conservando la forma (también lab 13 de fa17) | árboles como listas anidadas | ejercicio | 2 | no | SICP 2.31 | I 5.2 | [py-sp15] |
| PY-fa19-hw07.lis | Subsecuencia creciente más larga de una lista, con un auxiliar que devuelve los valores mayores que uno dado | búsqueda exhaustiva | ejercicio | 3 | no | — | I 5.9 | [py-fa19] |
| PY-fa17-lab13.compose-all | Componer una lista de procedimientos en uno solo (también lab 14 de fa19–sp22) | composición, plegado | ejercicio | 2 | no | — | I 5.6 | [py-fa17] |
| PY-sp18-lab13.permutations | Todas las permutaciones de una lista | generar y probar | ejercicio | 2 | no | — | I 5.9 | [py-sp18] |
| PY-sp22-hw07.curry-consume | Aplicar un procedimiento currificado a una lista de argumentos, uno por vez | currificación | ejercicio | 1 | no | — | I 5.3 | [py-sp22] |
| PY-fa22-lab12.list-comp-func | Procedimiento que arma, con cuasicita, la expresión `map`/`filter` equivalente a una comprensión de listas | programas como datos; recuadro de comprensiones de listas | ejercicio | 2 | no | — | I 5.4 | [py-fa22] |
| PY-fa22-disc10.map-fn | Escribir `map` para un procedimiento y una lista | `map` | ejercicio | 1 | no | — | I 5.1 | [py-fa22] |
| PY-fa19-lab11.expand | Sistema de reescritura: reemplazar cada símbolo de una lista por su expansión, `n` veces (la curva del dragón, con `flatmap`) | reescritura, `flatmap` | ejercicio | 2 | no | — | I 5.8 | [py-fa19] |
| PY-fa19-lab11.apply-many | Aplicar un procedimiento `n` veces a un valor | funcionales recursivos | ejercicio | 1 | no | SICP 1.43 | I 5.8 | [py-fa19] |
| PY-sp21-ep07.get-slicer | Devolver un procedimiento que corta una lista entre dos posiciones dadas | funciones que devuelven funciones | ejercicio | 2 | no | L-99 P18 | I 5.3 | [py-sp21] |
| PY-sp21-ep07.partition-options | Todas las particiones de un número en partes no mayores que un tope, con un auxiliar que antepone un valor a cada partición | recursión en árbol | ejercicio | 2 | no | SICP 1.2.2 (cambio, idea) | I 5.9 | [py-sp21] |
| PY-sp21-ep09.k-curry | Currificar solo los argumentos de las posiciones indicadas [sin verificar el enunciado] | currificación | ejercicio | 3 | no | — | I 5.3 | [py-sp21] |
| PY-fa21-final.Q4b | `curry` genérico: tras `n` llamadas de un argumento aplica el procedimiento a todos ellos con `apply`, mediante un auxiliar que acumula | currificación, `apply` | ejercicio | 3 | no | — | I 5.3 | [py-ex-fa21] |
| PY-sp23-final.Q8 | Agrupar una lista en sublistas de `n` elementos (la última puede ser más corta) con un auxiliar que recibe una continuación | listas, continuaciones (idea) | ejercicio | 3 | no | — (el segundo colector, que la regla de un ejercicio por tema excluye; el curso toma el primero) | IV | [py-ex-sp23] |
| PY-sp23-proj04.P16 | En Scheme: mezclar dos listas ordenadas según un predicado de orden dado | mezcla, orden superior | ejercicio | 2 | no | — | I 5.3 | [py-sp23] |
| PY-sp18-proj04.list-change | Todas las maneras de dar un cambio con una lista de denominaciones, cada una como lista ordenada | recursión en árbol, generación | ejercicio | 2 | no | SICP 1.2.2 | I 5.9 | [py-sp18] |
| PY-sp18-proj04.cons-all-zip | `cons-all` (anteponer un valor a cada lista) y `zip` (transponer una lista de pares) | listas de listas | ejercicio | 1 | no | — | I 5.1 | [py-sp18] |
| PY-sp15-proj4.list-partitions | Todas las particiones de un número sin usar números consecutivos | recursión en árbol | ejercicio | 3 | no | — | I 5.9 | [py-sp15] |
| PY-mb-proj.sort-lists | Ordenar por mezcla con `merge` y `split` | ordenamiento | ejercicio | 2 | no | — | I 5.6 | [py-mb] |
| PY-mb-proj.list-partitions | Particiones de un número con a lo sumo cierta cantidad de partes y cada parte acotada | recursión en árbol | ejercicio | 3 | no | — | I 5.9 | [py-mb] |

### Parte I, capítulo 6 — Evaluación diferida y cálculo lambda

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-H1.1 | Qué pasa si `if` se define como procedimiento común (en la raíz cuadrada o en Pig Latin) | orden de evaluación | ejercicio | 2 | no | SICP 1.6 | I 6.1 | [hw] |
| 61A-H1.6 | Idear una prueba que muestre si `and`/`or` son formas especiales; ventajas de cada opción | orden de evaluación | ejercicio | 2 | no | SICP 1.1.6 | I 6.1 | [hw] |
| 61A-MT1-1.P3 | Valor de un producto de dos llamadas a un contador bajo orden aplicativo y normal | orden de evaluación | ejercicio | 2 | sí (contador con estado): se presenta como razonamiento, no como código ejecutable | SICP 1.5 | I 6.1 | [mt1-1] |
| 61A-MT1-2.P3 | Un procedimiento que ignora su argumento, aplicado a un cómputo infinito o al procedimiento mismo, en orden normal y aplicativo | orden de evaluación | ejercicio | 1 | no | SICP 1.5 | I 6.1 | [mt1-2] |
| 61A-MT1-3.P4 | Cuáles expresiones con números al azar pueden dar distinto según el orden de evaluación | orden de evaluación | ejercicio | 2 | sí (`random`): con semilla explícita deja de tener sentido; queda como discusión | — | I 6.1 | [mt1-3] |
| 61A-L11.1 | Tipo del valor de una promesa y de forzarla | `delay`/`force` | ejercicio | 1 | no | — | I 6.2 | [labs] |
| 61A-L11.3 | Diferencia entre diferir una lista entera y construir un flujo elemento a elemento | promesas y flujos | ejercicio | 2 | no | — | I 6.2 | [labs] |
| 61A-L11.2 | Por qué falla pedir el resto del resto de un flujo cuyo resto es una lista común | flujos | ejercicio | 1 | no | — | I 6.3 | [labs] |
| 61A-L11.4a | Flujo de la sucesión de Collatz desde n | flujos | ejercicio | 1 | no | — | I 6.3 | [labs] |
| 61A-L11.4b | Largo de esa sucesión hasta el primer 1 | flujos | ejercicio | 1 | no | — | I 6.3 | [labs] |
| 61A-H11.1a | `map` sobre varios flujos a la vez | flujos | ejercicio | 2 | no | SICP 3.50 | I 6.3 | [hw] |
| 61A-H11.1d | Flujos definidos en función de sí mismos: qué genera uno dado; factoriales; sumas parciales | flujos implícitos | ejercicio | 2 | no | SICP 3.53, 3.54, 3.55 | I 6.3 | [hw] |
| 61A-H11.1e | Números de Hamming fusionando flujos | flujos | ejercicio | 3 | no | SICP 3.56 | I 6.3 | [hw] |
| 61A-H11.1f | Tolerancia sobre un flujo de aproximaciones; pares de enteros y su orden; una versión de `pairs` que no termina | flujos | ejercicio | 3 | no | SICP 3.64, 3.66, 3.68 | I 6.3 | [hw] |
| 61A-H11.2 | Flujo de los dígitos decimales de una fracción propia y lista de sus primeros n dígitos | flujos | ejercicio | 2 | no | — | I 6.3 | [hw] |
| 61A-H11.X1 | Series de potencias como flujos: integrar, exponencial, seno y coseno, producto e inversa | flujos | ejercicio | 3 | no | SICP 3.59–3.62 | I 6.3 | [hw] |
| 61A-H11.X2 | Flujo infinito cuyos prefijos son las jugadas de las torres de Hanoi | flujos | ejercicio | 3 | no | — | I 6.3 | [hw] |
| 61A-MT3-1.P7 | Flujo de todos los patrones de tejido (listas de "arriba"/"abajo" con al menos uno de cada) | flujos | ejercicio | 3 | no | — | I 6.3 | [mt3-1] |
| 61A-MT3-2.P7 | Selectores de flujo que aceptan también una lista común | flujos | ejercicio | 2 | no | — | I 6.3 | [mt3-2] |
| 61A-MT3-3.P7 | Flujo de todos los enteros, positivos, negativos y cero | flujos | ejercicio | 2 | no | — | I 6.3 | [mt3-3] |
| 61A-F1.P11 | Primeros elementos de dos flujos definidos con `map` sobre sí mismos | flujos implícitos | ejercicio | 2 | no (sin `show-stream`) | — | I 6.3 | [f-1] |
| 61A-F2.P6 | Primeros 20 elementos de un flujo que se intercala consigo mismo | flujos | ejercicio | 2 | no | — | I 6.3 | [f-2] |
| 61A-F3.P11 | Primeros 10 elementos de un flujo de símbolos con intercalado y filtro sobre sí mismo | flujos | ejercicio | 2 | no | — | I 6.3 | [f-3] |
| 61A-N11 | Ejemplo de clase: primos con flujos; rangos como flujos | flujos | ejemplo | 2 | no | SICP 3.5.1 | I 6.3 | [notes] |
| 61A-H8.X | Renombrar todas las variables de una lambda citada para que sean únicas; explicar cómo eso permitiría un solo marco global | variables ligadas, renombrado α | ejercicio | 3 | el original usa un contador con estado: se pasa el contador como argumento y se devuelve | — | I 6.4 | [hw] |
| 61A-L6.1a | Seguir paso a paso cómo `scheme-1` (evaluador por sustitución, sin `define`) evalúa la aplicación de una lambda | sustitución, reducción β | ejemplo | 2 | no (el evaluador; el bucle lector sí) | — | I 6.5 | [labs] |
| 61A-L6.1c | Explicar por qué el `map` primitivo funciona con una primitiva pero no con una lambda de `scheme-1` | evaluador | ejercicio | 2 | no | — | I 9 (etapa optativa 9.8, sobre un evaluador propio, no sobre `scheme-1`) | [labs] |
| 61A-L6.1d | Agregar `and` a `scheme-1`, deteniéndose en el primer falso | evaluador | ejercicio | 2 | no | — | I 9 (etapa optativa 9.8, sobre un evaluador propio, no sobre `scheme-1`) | [labs] |
| 61A-H6.5 | Escribir un `map` propio para `scheme-1` que funcione con cualquier procedimiento | evaluador | ejercicio | 2 | no | — | I 9 (etapa optativa 9.8, sobre un evaluador propio, no sobre `scheme-1`) | [hw] |
| 61A-H6.6 | Agregar `let` a `scheme-1` por sustitución | evaluador | ejercicio | 2 | no | — | I 9 (etapa optativa 9.8, sobre un evaluador propio, no sobre `scheme-1`) | [hw] |
| 61A-MT2-2.P5 | A partir de casos de prueba que fallan, encontrar la línea mal tipeada de `scheme-1` | evaluador, depuración | ejercicio | 2 | no | — | I 9 (etapa optativa 9.8, sobre un evaluador propio, no sobre `scheme-1`) | [mt2-2] |
| 61A-L4.6c | Pares representados como procedimientos | codificar datos | ejercicio | 2 | no | SICP 2.4 | I 6.6 | [labs] |
| 61A-F3.P8 | Par por paso de mensajes al que se le agrega el mensaje `cadr` | codificar datos | ejercicio | 2 | no | — | I 6.6 | [f-3] |
| 61A-H4.X2 | Numerales de Church: uno, dos, suma; inventar producto, potencia y, si se puede, resta | numerales de Church | ejercicio | 3 | no | SICP 2.6 | I 6.6 | [hw] |
| 61A-H2.X | Escribir factorial sin ninguna forma de nombrar globalmente (sin `define`) | combinador Y | ejercicio | 3 | no | SICP 4.21 | I 6.7 | [hw] |
| 61A-L6.1b | En `scheme-1`, sin `define`, escribir `map` pasándose a sí mismo como argumento | combinador Y | ejercicio | 3 | no | — | I 6.7 | [labs] |
| CS3-sp94-mt1-P3 | ¿Da error un argumento que divide por cero aunque la función no lo use? | orden aplicativo | ejercicio | 1 | puro | — | I 6.1 | [cs3_sp94_mt1] |
| CS3-fa00-f-P1i | Valor de un if con condición citada y una rama que divide por cero | orden de evaluación | ejercicio | 1 | puro | — | I 6.1 | [cs3_fa00_f] |
| CS3-fa03-mt2-P1.1 | if con #f y, en la rama no elegida, una llamada que no termina | if como forma especial | ejercicio | 1 | puro | — | I 6.1 | [cs3_fa03_mt2] |
| PY-sp22-hw07.curry-cook | Construir como dato la expresión `lambda` currificada que corresponde a una lista de parámetros y un cuerpo | programas como datos, currificación | ejercicio | 2 | no | — | I 6.4 | [py-sp22] |
| PY-sp24-hw09.switch-to-cond | Transformar una expresión `switch` (valor y casos) en el `cond` equivalente, como dato | transformación de programas | ejercicio | 2 | no | — | I 6.4 | [py-sp22] |
| PY-fa22-disc11.pow-expr | Generar una expresión que calcula `n` elevado a `p` con cuadrados y productos, sin calcularla | generación de código, recursión logarítmica | ejercicio | 2 | no | SICP 1.16 (idea) | I 6.4 | [py-fa22] |
| PY-fa22-disc11.make-or | Armar con `let` e `if` la expresión equivalente a un `or` de dos expresiones que evalúa la primera una sola vez | expansión de formas especiales | ejercicio | 2 | no | — | I 6.4 | [py-fa22] |
| PY-fa22-disc11.make-make-or | Escribir una expresión cuasicitada que, al evaluarse, define `make-or` | generación de código de dos niveles | ejercicio | 3 | no | — | I 6.4 | [py-fa22] |
| PY-fa22-disc13.make-long-or | Armar como dato la expresión anidada que equivale a un `or` de muchas expresiones | programas como datos | ejercicio | 2 | no | — | I 6.4 | [py-fa22] |
| PY-fa19-disc11.make-lambda | Construir como dato una expresión `lambda` a partir de parámetros y cuerpo | programas como datos | ejercicio | 1 | no | — | I 6.4 | [py-fa19] |
| PY-fa19-disc11.naturals | Flujo de los naturales desde `n` | flujos | ejemplo | 1 | no | SICP 3.5.2 | I 6.3 | [py-fa19] |
| PY-fa19-disc11.map-stream | `map` sobre un flujo | flujos | ejercicio | 1 | no | SICP 3.5.1 | I 6.3 | [py-fa19] |
| PY-fa19-disc11.slice | Lista con los elementos de un flujo entre dos posiciones | flujos | ejercicio | 1 | no | L-99 P18 (idea) | I 6.3 | [py-fa19] |
| PY-fa19-disc11.combine-with | Combinar dos flujos elemento a elemento con un operador | flujos | ejercicio | 1 | no | SICP 3.5.2 (`add-streams`) | I 6.3 | [py-fa19] |
| PY-fa19-disc11.factorials-fibs | Flujo de factoriales y flujo de Fibonacci definidos a partir de sí mismos con `combine-with` | flujos definidos implícitamente | ejercicio | 2 | no | SICP 3.54 | I 6.3 | [py-fa19] |
| PY-fa19-disc11.exp | Flujo de las sumas parciales de la serie de e^x | flujos, series | ejercicio | 3 | no | SICP 3.59 (idea) | I 6.3 | [py-fa19] |
| PY-fa19-lab12.partial-sums | Flujo de las sumas parciales de otro flujo | flujos | ejercicio | 2 | no | SICP 3.55 | I 6.3 | [py-fa19] |
| PY-fa19-hw09.multiples-of-three | Flujo de los múltiplos de 3 hecho con `map-stream` sobre los naturales | flujos | ejercicio | 1 | no | — | I 6.3 | [py-fa19] |
| PY-fa19-hw09.nondecreastream | Agrupar un flujo en el flujo de sus corridas no decrecientes | flujos | ejercicio | 3 | no | — | I 6.3 | [py-fa19] |
| PY-fa17-hw11.find | Primer elemento de un flujo que cumple un predicado, o `#f` | flujos | ejercicio | 1 | no | — | I 6.3 | [py-fa17] |
| PY-fa17-hw11.scale-stream | Multiplicar cada elemento de un flujo por una constante | flujos | ejercicio | 1 | no | SICP 3.5.2 | I 6.3 | [py-fa17] |
| PY-fa17-hw11.has-cycle | Decidir si un flujo es cíclico (un flujo definido a partir de sí mismo); luego hacerlo en espacio constante con dos punteros a distinta velocidad | flujos, igualdad de identidad | ejercicio | 3 | no (usa `eq?` sobre los pares) | — | I 6.3 | [py-fa17] |
| PY-sp18-lab13.rle | Codificación por longitud de corridas de un flujo, como flujo de pares `(valor cantidad)`; con auxiliares lista↔flujo (extra) | flujos | ejercicio | 3 | no | L-99 P10, P13 | I 6.3 | [py-sp18] |
| PY-fa21-final.Q4a | Construir como dato una llamada repetida `(((f a) b) c)` a partir de un operador y una lista de operandos | programas como datos | ejercicio | 2 | no | — | I 6.4 | [py-ex-fa21] |
| PY-fa21-final.Q4c | Transformar una expresión cuyas llamadas tienen varios operandos en otra equivalente donde toda llamada tiene uno solo | transformación de programas | ejercicio | 3 | no | — | I 6.4 | [py-ex-fa21] |
| PY-sp23-proj04.opt | En Scheme: reescribir toda expresión con `let`, anidada en cualquier lugar, como aplicación de `lambda`; con auxiliares `zip` y `check-special` | transformación de programas | proyecto | 3 | no | SICP 4.6 | I 6.4 | [py-sp23] |

### Parte II — *Simply Scheme*: palabras, proyectos, primeros efectos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-L1a.2b | Probar `first`, `butfirst`, `last` sobre números y palabras, con y sin cita | palabras | ejemplo | 1 | no | SS cap. 5 | II | [labs] |
| 61A-L1a.3 | Pig Latin: escribir el programa en un archivo, cargarlo y probarlo | palabras, recursión | ejemplo | 1 | `load` y transcripción: en el sitio, bloque editable | SS cap. 11 (`pigl`) | II | [labs] |
| 61A-L1a.4 | Rastrear (`trace`) Pig Latin y guardar la transcripción | depuración | ejemplo | 1 | sí (`trace`, archivo) | — | II | [labs] |
| 61A-L1b.2 | Corregir un plural ingenuo para que una palabra terminada en vocal + y no cambie a "ies" | palabras, casos | ejercicio | 1 | no | SS cap. 6 | II | [labs] |
| 61A-H1.5 | Quedarse con las palabras de una frase que terminan en "e" | palabras, filtro | ejercicio | 1 | no | SS cap. 14 | II | [hw] |
| 61A-H2.3 | Explorar `every` y `keep` sobre palabras y frases (duplicar letras, filtrar vocales) | orden superior con palabras | ejemplo | 1 | no | SS cap. 8 | II | [hw] |
| 61A-N1 | Ejemplos de clase: plural, Pig Latin, "buzz" (múltiplos de 7 o con un 7), "discutir" (dar vuelta like/hate) | palabras | ejemplo | 1 | no | SS caps. 5–6, 11 | II | [notes] |
| 61A-MT1-1.P1a-1 | Qué devuelve `every` con resta sobre los números que deja `keep` | `every`/`keep` | ejercicio | 1 | no | SS cap. 8 | II | [mt1-1] |
| 61A-MT1-1.P1a-3 | `word` de un `first` de frase y un `butlast` de palabra | palabras | ejercicio | 1 | no | — | II | [mt1-1] |
| 61A-MT1-2.P1a-1 | `every` con un argumento que no es función (error) | `every` | ejercicio | 1 | no | — | II | [mt1-2] |
| 61A-MT1-3.P1a-1 | `first` de una frase de una palabra; `word` usada como operador de una llamada | palabras | ejercicio | 1 | no | — | II | [mt1-3] |
| 61A-MT1-1.P5 | Contar sílabas de una palabra como grupos de vocales consecutivas | palabras, recursión | ejercicio | 2 | no | — | II | [mt1-1] |
| 61A-MT1-3.P6 | Fabricar palabras con una plantilla con `*` (plural, pasado, prefijos) sin recursión, con orden superior | palabras, orden superior | ejercicio | 2 | no | SS cap. 9 | II | [mt1-3] |
| 61A-LIB-pronounce | Cómo pronunciar los nombres `c…r`: devolver las sílabas de un nombre | palabras, casos | ejemplo | 2 | no | — | II | [lib] |
| 61A-P1.1 | Veintiuno: mejor total de una mano, donde cada as vale 1 u 11 | palabras, recursión | proyecto | 2 | no | — | II | [p1] |
| 61A-P1.2 | Estrategia del crupier: pedir carta con menos de 17 | estrategia como función | proyecto | 1 | no | — | II | [p1] |
| 61A-P1.3 | Jugar n partidas con una estrategia y devolver ganadas menos perdidas | orden superior | proyecto | 1 | sí (mazo al azar): con semilla explícita se vuelve puro | — | II | [p1] |
| 61A-P1.4 | Estrategia que depende de la carta visible del crupier | estrategia | proyecto | 1 | no | — | II | [p1] |
| 61A-P1.5 | Fabricar la estrategia "pedir hasta llegar a n" | funciones que devuelven funciones | proyecto | 1 | no | — | II | [p1] |
| 61A-P1.6 | Estrategia "de San Valentín": más agresiva si hay un corazón en la mano | estrategia | proyecto | 1 | no | — | II | [p1] |
| 61A-P1.7 | Fabricar una estrategia según haya o no un palo dado, a partir de otras dos estrategias | combinadores de estrategias | proyecto | 2 | no | — | II | [p1] |
| 61A-P1.8 | Combinar tres estrategias por mayoría | combinadores de estrategias | proyecto | 2 | no | — | II | [p1] |
| 61A-P1.9 | Estrategia "imprudente": pide una carta más que otra estrategia dada | combinadores de estrategias | proyecto | 2 | no | — | II | [p1] |
| 61A-P1.10 | Agregar dos comodines que valen de 1 a 11 y descubrir qué hay que cambiar | modificar un programa | proyecto | 3 | no | — | II | [p1] |
| 61A-F2.P1 | Cuáles procedimientos del veintiuno son de orden superior | orden superior | ejercicio | 1 | no | — | II | [f-2] |
| 61A-LIB-rps | Piedra, papel o tijera iterado: una estrategia es una función de los dos historiales | estrategias como funciones | ejemplo | 2 | sí (bucle de 25 rondas con estado): se vuelve puro con plegado | — | II | [lib] |
| 61A-LIB-prisoner | Dilema del prisionero iterado: estrategias que miran los historiales y cálculo del puntaje | estrategias como funciones | ejemplo | 2 | ídem (cantidad de rondas al azar) | — | II | [lib] |
| 61A-H9.4 | Concatenar dos vectores sin pasar por listas | vectores | ejercicio | 1 | sí (`vector-set!`) | — | II | [hw] |
| 61A-H9.5 | Filtrar un vector en uno nuevo de tamaño exacto y comparar con la versión que convierte a lista | vectores, costo | ejercicio | 2 | sí | — | II | [hw] |
| 61A-H9.6a | Ordenamiento burbuja en el mismo vector | vectores, mutación | ejercicio | 2 | sí | SS cap. 23 | II | [hw] |
| 61A-H9.6b | Probar que el algoritmo anterior ordena | prueba de corrección | ejercicio | 3 | no (razonamiento) | — | II | [hw] |
| 61A-H9.6c | Orden de crecimiento del ordenamiento burbuja | orden de crecimiento | ejercicio | 1 | no | — | II | [hw] |
| 61A-MT3-1.P5 | Histograma de notas: vector de frecuencias a partir de un vector de puntajes | vectores | ejercicio | 2 | sí | SS cap. 23 | II | [mt3-1] |
| 61A-MT3-2.P5 | Rotar un vector una posición, en el lugar | vectores, mutación | ejercicio | 1 | sí | — | II | [mt3-2] |
| 61A-MT3-3.P5 | Ordenamiento por selección en el lugar, con un auxiliar dado que halla el mínimo de un subvector | vectores, mutación | ejercicio | 2 | sí | SS cap. 23 | II | [mt3-3] |
| 61A-LIB-animal | Juego de adivinar animales que aprende: árbol de preguntas que crece con cada partida | árboles, E/S, mutación | ejemplo | 2 | sí (`read`, `set-car!`): candidato a primer programa con efectos | — | II | [lib] |
| 61A-N9 | Ejemplos de clase: barajar un vector de tres maneras (con y sin mutación) | vectores | ejemplo | 2 | sí | — | II | [notes] |
| CS3-fa91-mt1-P2a | Seguir la diferencia entre fechas con las fechas invertidas: resultado o error | caso Fechas, traza | ejercicio | 2 | puro (CL) | caso Difference Between Dates | II | [cs3_fa91_mt1] |
| CS3-fa91-mt1-P2b | Lo mismo con una fecha incompleta | caso Fechas, errores | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_mt1] |
| CS3-fa91-mt1-P3e | Diferencia entre alturas siguiendo el segundo enfoque del caso Fechas | diseño por analogía | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_mt1] |
| CS3-fa91-mt2-P4a | Casos base de "días entre fechas" recursivo con día anterior y día siguiente | caso Fechas, recursión | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_mt2] |
| CS3-fa91-mt2-P4b | Otra versión recursiva que solo usa el día anterior | caso Fechas, recursión | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_mt2] |
| CS3-fa91-mt2-P5a | Estación de una fecha, buscando en una tabla invertida con find-if | búsqueda en tabla | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_mt2] |
| CS3-fa91-mt2-P5b | Explicar por qué assoc no sirve para esa búsqueda | assoc, igualdad | ejercicio | 1 | puro (CL) | caso Dates | II | [cs3_fa91_mt2] |
| CS3-fa91-f-P2a | Nombre del primer empleado contratado (fechas), con orden superior | plegar sobre registros | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_f] |
| CS3-fa91-f-P2b | Lo mismo con recursión | acumulador | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa91_f] |
| CS3-fa91-f-P6a | Qué estrategia de elección de reglas rompe un monitor que llama dos veces a choose | sistemas de reglas | ejercicio | 2 | depende de azar o de preguntar al usuario | sistemas de reglas (clase) | II | [cs3_fa91_f] |
| CS3-fa91-f-P6b | Elegir la regla aplicable usada más recientemente o, si no hay, la primera | búsqueda en listas | ejercicio | 2 | puro (CL) | sistemas de reglas | II (o IV) | [cs3_fa91_f] |
| CS3-fa91-f-P7 | Contar las llamadas que hace el comparador de patrones en un caso | traza | ejercicio | 2 | puro (CL) | comparador del lab 12; SS cap. 16 | II | [cs3_fa91_f] |
| CS3-fa91-f-P8a | Predicado que reconoce el nuevo elemento de patrón "opcional" | patrones | ejercicio | 1 | puro (CL) | comparador del lab 12 | II | [cs3_fa91_f] |
| CS3-fa91-f-P8b | Cláusula del comparador que maneja el elemento opcional | patrones, vuelta atrás | ejercicio | 3 | puro (CL) | comparador del lab 12 | II | [cs3_fa91_f] |
| CS3-fa91-f-P8c | Otros cambios necesarios en el comparador para el opcional | patrones | ejercicio | 3 | puro (CL) | comparador del lab 12 | II | [cs3_fa91_f] |
| CS3-fa92-mt1-P3 | Días de un mes del calendario islámico, completando un assoc | calendario islámico | ejercicio | 1 | puro (CL) | tarea 2 (calendario islámico) | II | [cs3_fa92_mt1] |
| CS3-fa92-mt1-P4 | Fecha siguiente en el calendario islámico | calendario islámico | ejercicio | 2 | puro (CL) | tarea 2 | II | [cs3_fa92_mt1] |
| CS3-fa92-mt1-P5a | Corregir la constante de una diferencia de fechas calculada por complemento | caso Fechas | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa92_mt1] |
| CS3-fa92-mt1-P5b | Pares de fechas que una versión resuelve y la otra no (programa incompleto) | dominio de funciones | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa92_mt1] |
| CS3-fa92-mt1-P5c | Comparar cuántos pares de fechas admite cada versión | dominio de funciones | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_fa92_mt1] |
| CS3-fa92-f-P2 | Completar romano a decimal: detectar prefijo y tabla de pares sustractivos | números romanos | ejercicio | 2 | puro (CL) | caso Roman Numerals (tarea 9) | II | [cs3_fa92_f] |
| CS3-fa92-f-P5a | Dar una llamada al comparador que llegue a cierta lista de asteriscos, o explicar por qué no se puede | patrones | ejercicio | 2 | puro (CL) | comparador del lab 12 | II | [cs3_fa92_f] |
| CS3-fa92-f-P5b | Lo mismo con otra lista de asteriscos | patrones | ejercicio | 2 | puro (CL) | comparador del lab 12 | II | [cs3_fa92_f] |
| CS3-fa92-f-P5c | Lo mismo con una lista que contiene sublistas | patrones | ejercicio | 3 | puro (CL) | comparador del lab 12 | II | [cs3_fa92_f] |
| CS3-sp92-mt1-P2a | Valor de "días que faltan en el mes" para una fecha | caso Fechas | ejercicio | 1 | puro (CL) | caso Dates | II | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P2b | Qué funciones del caso se llaman, con argumentos y resultados | traza | ejercicio | 1 | puro (CL) | caso Dates | II | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P3a | ¿Tres fechas están en orden? | caso Fechas | ejercicio | 1 | puro (CL) | caso Dates | II | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P3b | Días entre fechas en un año bisiesto | caso Fechas | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P3c | Llamadas que hagan verdadera y falsa la condición de bisiesto | casos de prueba | ejercicio | 1 | puro (CL) | caso Dates | II | [cs3_sp92_mt1] |
| CS3-sp92-mt1-P5 | Comprobar que pasar de día del año a fecha y volver da lo mismo | funciones inversas | ejercicio | 2 | puro (CL) | caso Dates | II | [cs3_sp92_mt1] |
| CS3-sp92-f-P4 | Contar las llamadas que hace el comparador de patrones | traza | ejercicio | 2 | puro (CL) | comparador del lab 12 | II | [cs3_sp92_f] |
| CS3-sp92-f-P6d | "Una letra extra" con el comparador: probar un `*` en cada posición | patrones, generar | ejercicio | 3 | puro (CL) | comparador del lab 12 | II | [cs3_sp92_f] |
| CS3-sp92-f-P7b | Elegir al azar entre las reglas de prioridad máxima, sin recursión | azar | ejercicio | 2 | random; se puede hacer puro con semilla explícita | sistemas de reglas | II | [cs3_sp92_f] |
| CS3-sp92-f-P7c | Lo mismo con recursión y sin orden superior | azar, recursión | ejercicio | 2 | random; puro con semilla | sistemas de reglas | II | [cs3_sp92_f] |
| CS3-sp94-mt1-P1 | Predecir 6 expresiones: item, keep, first/bf, member?, every, lambda | palabras y oraciones | ejercicio | 1 | puro; usa la biblioteca de palabras y oraciones | SS caps. 5, 8, 9 | II | [cs3_sp94_mt1] |
| CS3-sp94-mt1-P2 | Dominio y recorrido de every | contratos | ejercicio | 2 | puro; every | SS cap. 8 | II | [cs3_sp94_mt1] |
| CS3-sp94-mt1-P4 | Cantidad de letras de la palabra más larga de una oración | palabras | ejercicio | 1 | puro; count sobre palabras | — | II | [cs3_sp94_mt1] |
| CS3-sp94-mt1-P5 | Devolver un procedimiento que conserve, sin repetir, las letras propias presentes en otra palabra | devolver funciones, palabras | ejercicio | 3 | puro; keep sobre letras | SS cap. 9 | II | [cs3_sp94_mt1] |
| CS3-sp94-mt2-P2 | Juego de Geografía: cada palabra empieza con la última letra de la anterior | recursión sobre oraciones | ejercicio | 2 | puro; first/last de palabras | — | II | [cs3_sp94_mt2] |
| CS3-sp94-f-P1 | Predecir 6 expresiones: caddar, append, every sobre un número, keep, nodos de árbol, filter | biblioteca de SS | ejercicio | 2 | puro; palabras, oraciones y árboles de SS | SS caps. 8, 17, 18 | II | [cs3_sp94_f] |
| CS3-sp94-f-P7 | ¿Un valor pertenece a un vector, a un subvector, etc.? | vectores anidados | ejercicio | 2 | puro (solo vector-ref) | ejemplo de la hoja de cálculo (SS caps. 23–25) | II | [cs3_sp94_f] |
| CS3-fa96-mt2-P8a | Salida de display y newline de dos recursiones anidadas | E/S, orden de efectos | ejercicio | 2 | E/S (display, newline) | SS cap. 20 | II | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P8b | Valor que devuelve con 100 | valor frente a efecto | ejercicio | 1 | E/S | — | II | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P8c | Salida si se invierte el orden de las acciones | secuenciación | ejercicio | 2 | E/S | — | II | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P8d | Valor devuelto en ese caso | secuenciación | ejercicio | 1 | E/S | — | II | [cs3_fa96_mt2] |
| CS3-fa96-mt2-P8e | Salida y valor tras invertir las acciones de la auxiliar | secuenciación | ejercicio | 2 | E/S | — | II | [cs3_fa96_mt2] |
| CS3-sp97-mt1-P3a | Cantidad de miércoles entre dos fechas de 1997 | caso Fechas | ejercicio | 2 | puro | caso Dates | II | [cs3_sp97_mt1] |
| CS3-sp97-mt1-P3b | ¿La solución se parece al primer o al segundo enfoque del caso? | diseño | ejercicio | 1 | puro | caso Dates | II | [cs3_sp97_mt1] |
| CS3-sp97-mt1-P4a | Describir el efecto de un símbolo cambiado en el caso (octubre a noviembre da 1) | depuración | ejercicio | 2 | puro | caso Dates | II | [cs3_sp97_mt1] |
| CS3-sp97-mt1-P4b | Una sustitución que lo cause | depuración | ejercicio | 2 | puro | caso Dates | II | [cs3_sp97_mt1] |
| CS3-sp97-mt1-P4c | Otra causa posible en una función distinta | depuración | ejercicio | 2 | puro | caso Dates | II | [cs3_sp97_mt1] |
| CS3-sp97-mt1-P4d | Una expresión que permita descartar una de las dos causas | depuración | ejercicio | 2 | puro | caso Dates | II | [cs3_sp97_mt1] |
| CS3-fa00-f-P4a | Valor que devuelve un procedimiento recursivo que también muestra texto | valor frente a efecto | ejercicio | 1 | E/S (display) | — | II | [cs3_fa00_f] |
| CS3-fa00-f-P4b | Salida y valor con n=2 | traza con efectos | ejercicio | 2 | E/S | — | II | [cs3_fa00_f] |
| CS3-fa00-f-P4c | Cuántos pares se muestran con n=3 | contar | ejercicio | 2 | E/S | — | II | [cs3_fa00_f] |
| CS3-fa00-f-P6a | Fractal de flor: completar las llamadas recursivas | gráficos recursivos | ejercicio | 2 | gráficos; puro si devuelve la lista de segmentos | fractales (lab) | II | [cs3_fa00_f] |
| CS3-fa00-f-P6b | Qué n generó la figura | gráficos | ejercicio | 1 | gráficos | fractales | II | [cs3_fa00_f] |
| CS3-fa00-f-P6c | Dibujar la generación siguiente | gráficos | ejercicio | 1 | gráficos | fractales | II | [cs3_fa00_f] |
| CS3-fa00-f-P7a | Desordenar al azar una lista sin repetidos, en dos líneas | azar, permutación | ejercicio | 2 | random; puro con semilla explícita | L-99 P25 | II | [cs3_fa00_f] |
| CS3-fa00-f-P7b | Lo mismo sin let ni let* (ligar con lambda) | let como lambda | ejercicio | 3 | random; puro con semilla | L-99 P25 | II | [cs3_fa00_f] |
| CS3-sp01-mt1-P1 | Predecir 10 expresiones con word/se, cuasicita, every y accumulate | palabras y oraciones | ejercicio | 2 | puro; biblioteca de palabras y oraciones | SS caps. 5, 8 | II | [cs3_sp01_mt1] |
| CS3-sp01-mt1-P3 | Agregar la verificación que falta (mes ilegal) en un validador de fechas | validación | ejercicio | 1 | puro; member? | caso Dates | II | [cs3_sp01_mt1] |
| CS3-sp01-mt2-P2b | Pegar las palabras de una oración con un pegamento, sin recursión de cola | combinar | ejercicio | 2 | puro; word (con cadenas sería string-append) | — | II | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P2c | Lo mismo con recursión de cola | acumulador | ejercicio | 2 | puro; word | — | II | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P2d | Lo mismo con un único accumulate | plegar | ejercicio | 2 | puro; accumulate | — | II | [cs3_sp01_mt2] |
| CS3-sp01-mt2-P4 | Cuántos autos estacionan al azar en una calle (recursión en árbol) | simulación, azar | ejercicio | 3 | random; puro solo pasando la semilla por las dos ramas | problema del estacionamiento | II | [cs3_sp01_mt2] |
| CS3-sp01-f-P1a | Valor de word sin argumentos | palabras | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_sp01_f] |
| CS3-sp01-f-P1b | every que reemplaza una letra en una palabra | every sobre letras | ejercicio | 1 | puro | SS cap. 8 | II | [cs3_sp01_f] |
| CS3-sp01-f-P1h | ¿Una lista citada es oración, árbol o lista? | tipos de SS | ejercicio | 1 | puro | SS caps. 17–18 | II | [cs3_sp01_f] |
| CS3-sp01-f-P2a | Apellido de un nombre "nombre-apellido", recorriendo la palabra con recursión | recursión sobre letras | ejercicio | 2 | puro; palabras | — | II | [cs3_sp01_f] |
| CS3-sp01-f-P2b | Tipo de recursión usada | recursión de cola | ejercicio | 1 | puro | — | II | [cs3_sp01_f] |
| CS3-sp01-f-P3a | Mostrar n guiones, un salto de línea, y devolver n | E/S | ejercicio | 1 | E/S (display) | — | II | [cs3_sp01_f] |
| CS3-sp01-f-P3b | Tipo de recursión de esa función | recursión de cola | ejercicio | 1 | E/S | — | II | [cs3_sp01_f] |
| CS3-sp01-f-P3c | Marcas de una regla de longitudes recursivas, devolviendo el total de guiones | recursión en árbol con efectos | ejercicio | 3 | E/S; puro si devuelve la lista de líneas | fractales | II | [cs3_sp01_f] |
| CS3-sp01-f-P4a | Fractal del logotipo de Sybase: completar las llamadas con líneas y arcos | gráficos recursivos | ejercicio | 3 | gráficos | fractales | II | [cs3_sp01_f] |
| CS3-sp01-f-P4b | La llamada que generó el logotipo | gráficos | ejercicio | 1 | gráficos | fractales | II | [cs3_sp01_f] |
| CS3-fa02-f-P1a | Valor de butfirst y butlast sobre una oración | oraciones | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa02_f] |
| CS3-fa02-f-P2a | Esbozar el fractal "damero" para n=2 | gráficos | ejercicio | 1 | gráficos | fractales | II | [cs3_fa02_f] |
| CS3-fa02-f-P2b | Lo mismo para n=3 | gráficos | ejercicio | 1 | gráficos | fractales | II | [cs3_fa02_f] |
| CS3-fa02-f-P2c | Completar las tres llamadas recursivas | gráficos recursivos | ejercicio | 2 | gráficos | fractales | II | [cs3_fa02_f] |
| CS3-fa02-f-P2d | Esbozar el resultado si falta la llamada del noroeste | gráficos | ejercicio | 2 | gráficos | fractales (Sierpinski) | II | [cs3_fa02_f] |
| CS3-fa02-f-P4a | Escribir un iterador for (desde, hasta, incremento, acción) | iteración con efectos | ejercicio | 2 | E/S; como for-each | — | II | [cs3_fa02_f] |
| CS3-fa02-f-P4b | Salida y valor de for con una acción que muestra texto | secuenciación | ejercicio | 2 | E/S | — | II | [cs3_fa02_f] |
| CS3-fa02-f-P4c | Dibujar un triángulo de cuadraditos con for anidados | iteración anidada | ejercicio | 3 | gráficos | — | II | [cs3_fa02_f] |
| CS3-fa02-f-P6 | Valor teórico de juego (gana, empata o pierde) de una posición | búsqueda en árbol de juego | ejercicio | 3 | puro; depende de las funciones del proyecto | proyecto de juegos (tipo GAMESMAN) | II | [cs3_fa02_f] |
| CS3-fa03-mt2-P1.2 | Valor de first, bf, last y bl combinados sobre una oración | palabras y oraciones | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P1.3 | Argumento para que last devuelva una oración dada | palabras y oraciones | ejercicio | 2 | puro | SS cap. 5 | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P1.6 | Argumento para que el "item" recursivo devuelva una letra | palabras | ejercicio | 2 | puro | — | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P1.8 | count de una oración que contiene palabras vacías | palabras vacías | ejercicio | 2 | puro | SS cap. 5 | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P4a | Valor de una función que rota letras y concatena, con n=1 | recursión sobre palabras | ejercicio | 1 | puro | — | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P4b | Lo mismo con n=3 | traza | ejercicio | 2 | puro | — | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P4c | Buen nombre para la función aplicada a una sola letra | nombres | ejercicio | 1 | puro | — | II | [cs3_fa03_mt2] |
| CS3-fa03-mt2-P4d | Primeros y últimos tres dígitos del resultado con n enorme | razonar sobre patrones | ejercicio | 3 | puro | — | II | [cs3_fa03_mt2] |
| CS3-fa04-mt1-P1.1 | Completar para obtener las primeras palabras de una oración | oraciones | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P1.2 | Completar con item para obtener una oración de dos palabras | oraciones | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P1.3 | Obtener una letra a partir de una oración de una palabra | palabras | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P1.4 | Unir en una sola palabra las palabras de una oración | palabras | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P1.5 | Argumento de count que dé 0 | palabras vacías | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P1.7 | Argumento para una recursión que intercala una muletilla entre palabras | recursión sobre oraciones | ejercicio | 2 | puro | — | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P2 | Diferencia de días que antes valida ambas fechas | caso Fechas, validación | ejercicio | 2 | puro | caso Dates | II | [cs3_fa04_mt1] |
| CS3-fa04-mt1-P5 | Contar las vocales de una palabra, con recursión | recursión sobre letras | ejercicio | 1 | puro | SS cap. 11 | II | [cs3_fa04_mt1] |
| CS3-fa04-mt2-P2 | Reescribir con orden superior una recursión que filtra y antepone un prefijo a palabras | recursión a orden superior | ejercicio | 2 | puro; word, keep, every | — | II | [cs3_fa04_mt2] |
| CS3-fa04-mt2-P3a | Qué devuelven dos versiones erróneas de "montañas" de prefijos de una palabra | depuración | ejercicio | 2 | puro; bl sobre palabras | — | II | [cs3_fa04_mt2] |
| CS3-fa04-mt2-P3b | Montañas que suben por prefijos y bajan por sufijos | recursión sobre letras | ejercicio | 2 | puro | — | II | [cs3_fa04_mt2] |
| CS3-fa04-mt2-P4b | Valor de every con una lambda que devuelve números, palabras u oraciones vacías | every aplana oraciones | ejercicio | 2 | puro | SS cap. 8 | II | [cs3_fa04_mt2] |
| CS3-fa05-mt1-P1.1 | Valor de word anidados con la palabra vacía | palabras | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P1.2 | Valor de se anidados | oraciones | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P1.3 | word aplicado a una oración (error) | tipos de SS | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P1.4 | sentence aplicado a una palabra | tipos de SS | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P3 | ¿Una carta supera a otra? (rango y palo en una palabra de dos letras), con selectores | abstracción, palabras | ejercicio | 2 | puro | proyecto de póquer de SS (outranks? del lab) | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P4a | Días hasta fin de año, inclusive | caso Fechas | ejercicio | 1 | puro | caso Dates | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P4b | Horas hasta fin de año, contando desde el mediodía | caso Fechas | ejercicio | 1 | puro | caso Dates | II | [cs3_fa05_mt1] |
| CS3-fa05-mt1-P4c | Clasificar cuatro errores de la suma recursiva de meses y su efecto | depuración de recursión | ejercicio | 2 | puro | caso Dates parte 2 | II | [cs3_fa05_mt1] |
| CS3-fa05-mt2-P1a | Quitar una letra de todas las palabras de una oración, con orden superior | every sobre letras | ejercicio | 1 | puro | SS cap. 8 | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P1b | Lo mismo con recursión | recursión doble (oración y palabra) | ejercicio | 2 | puro | SS cap. 14 | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P2 | Reescribir recursivamente la búsqueda de "pivotes" del ta-te-ti | recursión, caso de estudio | ejercicio | 3 | puro | SS cap. 10 (tic-tac-toe, ttt.scm) | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P3a | Corregir un mínimo y máximo de números al azar que llama de más a random | azar | ejercicio | 2 | random; puro con semilla | — | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P3b | Corregir el valor inicial del mínimo | inicialización de acumuladores | ejercicio | 1 | random | — | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P3c | Prefijo de longitud al azar de una oración | azar | ejercicio | 1 | random; puro con semilla | — | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P4a | Valor de una función que junta letras iguales adyacentes | traza | ejercicio | 2 | puro; word | L-99 P09 (afín) | II | [cs3_fa05_mt2] |
| CS3-fa05-mt2-P4b | Escribirla sin recursión explícita | recursión a orden superior | ejercicio | 3 | puro | L-99 P09 (afín) | II | [cs3_fa05_mt2] |
| CS3-sp05-mt1-P1b | ¿Una letra está al principio o al final de una palabra? | palabras | ejercicio | 1 | puro | — | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P2.1 | Completar la segunda fecha para que la diferencia de días dé 1 | caso Fechas | ejercicio | 1 | puro | caso Dates | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P2.2 | Obtener dos letras a partir de una oración | palabras | ejercicio | 1 | puro | SS cap. 5 | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P2.4 | Valor de un predicado recursivo "sin vocales" sobre una palabra | recursión sobre letras | ejercicio | 1 | puro | — | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P2.5 | Lo mismo con la palabra vacía | caso base | ejercicio | 1 | puro | — | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P2.6 | Lo mismo aplicado a una oración | palabras frente a oraciones | ejercicio | 2 | puro | — | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P4 | Fecha que corresponde a un número de día del año (inversa de la diferencia de días) | caso Fechas | ejercicio | 2 | puro | caso Dates v2 | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P5a | Reparar títulos de canciones (prefijo basura, puntos suspensivos, caracteres prohibidos) con auxiliares | procesamiento de palabras | ejercicio | 2 | puro | — | II | [cs3_sp05_mt1] |
| CS3-sp05-mt1-P5b | Reparar todos los títulos de una oración | every | ejercicio | 1 | puro | — | II | [cs3_sp05_mt1] |
| CS3-sp05-mt2-P2 | Envolver una función para que every no falle si devuelve algo que no es palabra | devolver funciones | ejercicio | 2 | puro | SS caps. 8–9 | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P3a | Predicado "rama final" en un árbol codificado como oración de palabras | abstracción, palabras | ejercicio | 1 | puro | — | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P3b | Selector: cantidad de hojas de una rama | selectores | ejercicio | 1 | puro | — | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P3c | Selector: tronco del árbol | selectores | ejercicio | 1 | puro | — | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P3d | Total de hojas con recursión y every/accumulate, respetando la abstracción | árboles, recursión mutua | ejercicio | 3 | puro | — | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P4 | Reescribir sin recursión una función que pega palabras especiales con un separador | recursión a orden superior | ejercicio | 2 | puro | — | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P5a | Valor de un every anidado que combina vocales con consonantes | traza de orden superior | ejercicio | 2 | puro | — | II | [cs3_sp05_mt2] |
| CS3-sp05-mt2-P5b | Reescribirlo con recursión, sin keep, every, accumulate ni lambda | orden superior a recursión | ejercicio | 3 | puro | — | II | [cs3_sp05_mt2] |
| PY-sp22-proj04.hax | Dibujar con la tortuga una figura recursiva de lado y profundidad dados (0 puntos) | recursión gráfica | ejercicio | 2 | sí: gráficos de tortuga | — | II | [py-sp22] |
| PY-mb-proj.contest | Concurso de dibujos recursivos en pocas líneas de Scheme (categoría por cantidad de símbolos) | recursión gráfica | proyecto | 2 | sí: gráficos de tortuga | — | II | [py-mb] |
| PY-fa22-lab12.or-macro | Macro `or` de dos expresiones, con `define-macro`; reescribir con `syntax-rules` | macros | ejercicio | 2 | no | — | II (o IV) | [py-fa22] |
| PY-fa22-lab12.repeat-macro | Macro que repite la evaluación de una expresión `n` veces; reescribir con `syntax-rules` | macros | ejercicio | 2 | sí (repetir tiene sentido con efectos) | — | II (o IV) | [py-fa22] |
| PY-fa22-lab12.if-macro | Macro con sintaxis de `if` al estilo Python; reescribir con `syntax-rules` | macros | ejercicio | 2 | no | — | II (o IV) | [py-fa22] |
| PY-fa22-lab12.list-of | Macro de comprensión de listas `(list-of expr for x in s if cond)` (también fa19 hw08); reescribir con `syntax-rules` | macros, comprensiones de listas | ejercicio | 2 | no | — | II (o IV) | [py-fa22] |
| PY-sp21-lab12.wwsd-macros | Predecir el resultado de definir y usar macros con `define-macro` (también fa19 lab 11) | macros | ejercicio | 1 | no | — | II (o IV) | [py-sp21] |
| PY-sp21-lab12.def | Macro `def` que define procedimientos con sintaxis parecida a Python | macros | ejercicio | 2 | no | — | II (o IV) | [py-sp21] |
| PY-sp21-hw09.switch | Macro `switch` que elige una rama comparando un valor con los casos (también fa22 hw09 y fa19 lab 11) | macros | ejercicio | 2 | no | — | II (o IV) | [py-sp21] |
| PY-fa22-hw09.when | Macro `when` (que R5RS no trae) | macros | ejercicio | 1 | sí (`when` existe para los efectos) | — | II (o IV) | [py-fa22] |
| PY-fa22-disc12.multi-assign | Macro que define dos variables a la vez; una segunda versión evalúa ambas expresiones antes de ligar | macros, `define` | ejercicio | 2 | sí: `begin` y `define` | — | II (o IV) | [py-fa22] |
| PY-fa22-disc12.replace | Macro que reemplaza un símbolo en una expresión antes de evaluarla | macros | ejercicio | 2 | no | — | II (o IV) | [py-fa22] |
| PY-fa19-lab11.dragon | Dibujar la curva del dragón interpretando con la tortuga la lista expandida | gráficos | ejercicio | 2 | sí: gráficos de tortuga | — | II | [py-fa19] |

### Parte III — SICP: abstracción de datos, estado, objetos, evaluadores

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-H2.1d | Ceros de un polinomio cúbico con el método de Newton dado | procedimientos como valores de retorno | ejercicio | 2 | no | SICP 1.40 | III (cap. 1 de SICP) | [hw] |
| 61A-H3.1b | La razón áurea como punto fijo | punto fijo | ejercicio | 1 | no | SICP 1.35 | III | [hw] |
| 61A-H3.1c | Fracciones continuas finitas, recursiva e iterativa | procesos | ejercicio | 2 | no | SICP 1.37 | III | [hw] |
| 61A-H3.1d | Aproximar e con una fracción continua | procesos | ejercicio | 2 | no | SICP 1.38 | III | [hw] |
| 61A-L4.3 | Racionales: constructor, selectores, producto y una forma imprimible | abstracción de datos | ejemplo | 1 | no | SICP 2.1.1 | III (alternativa: I 4.1) | [labs] |
| 61A-L4.5 | Sumar racionales en el mismo estilo | abstracción de datos | ejercicio | 1 | no | SICP 2.1.1 | III (alternativa: I 4.1) | [labs] |
| 61A-L4.6a | Segmentos y puntos: punto medio | abstracción de datos | ejercicio | 1 | no | SICP 2.2 | III (alternativa: I 4.1) | [labs] |
| 61A-L4.6b | Rectángulos con dos representaciones, perímetro y área | abstracción de datos | ejercicio | 2 | no | SICP 2.3 | III (alternativa: I 4.1) | [labs] |
| 61A-H4.1 | Aritmética de intervalos: selectores, resta, división que detecta un divisor que cruza el cero, centro y porcentaje | abstracción de datos | ejercicio | 2 | no | SICP 2.7, 2.8, 2.10, 2.12 | III | [hw] |
| 61A-H4.7 | Un `for-each` propio | secuencias con efectos | ejercicio | 1 | sí (`display`) | SICP 2.23 | III | [hw] |
| 61A-P2.1 | Lenguaje de figuras: divisiones hacia arriba y genérica | combinadores de pintores | proyecto | 2 | gráficos: puro si un pintor devuelve la lista de segmentos y el sitio la dibuja | SICP 2.44, 2.45 | III | [p2] |
| 61A-P2.2 | Vectores y marcos: representación y operaciones | abstracción de datos | proyecto | 1 | no | SICP 2.46, 2.47 | III | [p2] |
| 61A-P2.3 | Segmentos dirigidos y pintores primitivos (contorno, cruz, rombo, figura humana) | abstracción de datos | proyecto | 2 | gráficos (ídem) | SICP 2.48, 2.49 | III | [p2] |
| 61A-P2.4 | Transformar pintores: espejo horizontal, rotaciones, "debajo de" | combinadores | proyecto | 2 | gráficos (ídem) | SICP 2.50, 2.51 | III | [p2] |
| 61A-P2.5 | Modificar el límite cuadrado en sus tres niveles | combinadores | proyecto | 2 | gráficos (ídem) | SICP 2.52 | III | [p2] |
| 61A-MT2-2.P3a | Segmentos con etiqueta de tipo en su representación | datos etiquetados | ejercicio | 1 | no | — | III | [mt2-2] |
| 61A-MT2-2.P3b | Punto medio de un segmento o de un marco, despachando por la etiqueta | despacho por tipo | ejercicio | 2 | no | — | III | [mt2-2] |
| 61A-N6 | Ejemplo de clase: área y perímetro de figuras con despacho explícito, dirigido por datos y por mensajes | operaciones genéricas | ejemplo | 2 | tabla `put`/`get` (estado global) | SICP 2.4 | III | [notes] |
| 61A-H6.1 | Archivos de personal de divisiones distintas con una interfaz genérica; buscar empleado y sueldo | dirigido por datos | ejercicio | 3 | tabla | SICP 2.74 | III | [hw] |
| 61A-H6.2 | Constructor de complejos por paso de mensajes; comparar los tres estilos ante tipos y operaciones nuevas | paso de mensajes | ejercicio | 2 | no | SICP 2.75, 2.76 | III | [hw] |
| 61A-H6.3b | Por qué hace falta instalar `magnitude` para los complejos; igualdad y cero genéricos | operaciones genéricas | ejercicio | 2 | tabla | SICP 2.77, 2.79, 2.80 | III | [hw] |
| 61A-H6.3c | Coerción de un tipo a sí mismo; `raise` en una torre de tipos | coerción | ejercicio | 3 | tabla | SICP 2.81, 2.83 | III | [hw] |
| 61A-MT2-1.P4 | Calculadora de magnitudes físicas: sumar cantidades con unidades usando una tabla de conversiones | dirigido por datos | ejercicio | 2 | tabla | — | III | [mt2-1] |
| 61A-MT2-3.P4 | Racionales por paso de mensajes: preguntar el tipo, subir de tipo y delegar mensajes desconocidos al tipo superior | paso de mensajes | ejercicio | 3 | no | SICP 2.5 | III | [mt2-3] |
| 61A-F1.P5 | Por qué 160 conversores alcanzan para pasar entre 80 formatos de imagen (en 30 palabras) | formato intermedio común | ejercicio | 1 | no | SICP 2.5 | III | [f-1] |
| 61A-L7.1 | Agregar a una clase "persona" un mensaje que repite lo último dicho | objetos | ejercicio | 1 | sí (estado; lenguaje OOP con `define-macro`) | — | III | [labs] |
| 61A-L7.2 | Tres definiciones de una clase que "dice todo dos veces": cuál funciona y cuándo difieren (`usual`) | herencia | ejercicio | 2 | ídem | — | III | [labs] |
| 61A-H7.1 | Generador de números al azar que cuenta cuántos números entregó | objetos con estado | ejercicio | 1 | sí | — | III | [hw] |
| 61A-H7.2 | Máquina expendedora: depositar, pedir, recargar, dar vuelto o error | objetos con estado | ejercicio | 2 | sí | — | III | [hw] |
| 61A-H7.3 | Mazo de cartas como objeto que reparte y sabe si está vacío | objetos con estado | ejercicio | 2 | sí | — | III | [hw] |
| 61A-H7.4 | Envoltorio "cortés" que solo reenvía mensajes pedidos por favor | delegación | ejercicio | 2 | sí | — | III | [hw] |
| 61A-H7.X | Idear una jerarquía donde convenga heredar del segundo padre antes que del primer abuelo | herencia múltiple | ejercicio | 3 | no (ensayo) | — | III | [hw] |
| 61A-MT2-1.P5 | Helados: qué cláusula `parent` corresponde, expresión faltante y forma correcta de agregar una bocha | clases e instancias | ejercicio | 1 | sí | — | III | [mt2-1] |
| 61A-MT2-2.P7 | Elegir relaciones padre–hijo correctas y clasificar variables de clase frente a instancia | diseño OO | ejercicio | 1 | no | — | III | [mt2-2] |
| 61A-MT2-3.P5 | Radio de auto: botones con memoria y una radio con seis botones, subir y bajar frecuencia | objetos con estado | ejercicio | 2 | sí | — | III | [mt2-3] |
| 61A-F1.P6 | Traducir una clase del lenguaje OOP a Scheme común con clausuras y despacho | objetos como clausuras | ejercicio | 2 | sí | — | III | [f-1] |
| 61A-F2.P5 | Lo mismo para un objeto "eco" que devuelve el mensaje anterior y cuenta | objetos como clausuras | ejercicio | 2 | sí | — | III | [f-2] |
| 61A-F3.P6 | Lo inverso: escribir en el lenguaje OOP un objeto dado como clausuras anidadas | variables de clase e instancia | ejercicio | 2 | sí | — | III | [f-3] |
| 61A-L8.1 | Completar un `let` para que una cuenta bancaria con otro nombre de parámetro se comporte igual | estado local | ejercicio | 1 | sí | SICP 3.1.1 | III | [labs] |
| 61A-L8.2 | Agregar a la cuenta los mensajes de saldo y saldo inicial | estado local | ejercicio | 1 | sí | — | III | [labs] |
| 61A-L8.3 | Agregar el historial de transacciones | estado local | ejercicio | 2 | sí | — | III | [labs] |
| 61A-L8.5 | Predecir una serie de sumadores, sumadores con estado y objetos con `let` dentro y fuera de la lambda | modelo de entornos | ejercicio | 2 | sí | — | III | [labs] |
| 61A-H8.1 | Acumulador; contador de llamadas; cuenta con contraseña; cuenta conjunta; un `f` cuyo resultado depende del orden de evaluación | asignación | ejercicio | 2 | sí | SICP 3.3, 3.4, 3.7, 3.8 | III | [hw] |
| 61A-H8.2 | Diagramas de entornos: `let` como lambda; cuenta con procedimientos internos | modelo de entornos | ejercicio | 2 | sí | SICP 3.10, 3.11 | III | [hw] |
| 61A-MT3-1.P2 | Elegir cuál de cuatro definiciones de "devolver el resultado anterior" funciona | estado local | ejercicio | 2 | sí | — | III | [mt3-1] |
| 61A-MT3-1.P3 | Diagrama de entornos con un `*` redefinido localmente | modelo de entornos | ejercicio | 2 | no | — | III | [mt3-1] |
| 61A-MT3-2.P2 | Jugador de aventura como clausura que recuerda su habitación | estado local | ejercicio | 2 | sí | — | III | [mt3-2] |
| 61A-MT3-2.P3 | Diagrama de entornos de una recursión que pasa una lambda | modelo de entornos | ejercicio | 2 | no | — | III | [mt3-2] |
| 61A-MT3-3.P2 | Memoización con la tabla compartida por todas las funciones: dónde está el defecto | estado compartido | ejercicio | 3 | sí | SICP 3.27 | III | [mt3-3] |
| 61A-MT3-3.P3 | Diagrama de entornos de un `let` cuya lambda ve la variable global | modelo de entornos | ejercicio | 1 | no | — | III | [mt3-3] |
| 61A-F1.P7 | Completar dos diagramas: alcance léxico frente a dinámico | alcance | ejercicio | 2 | no | — | III | [f-1] |
| 61A-F2.P9 | Diagrama de entornos y valor de una lambda que devuelve lambda | modelo de entornos | ejercicio | 2 | no | — | III | [f-2] |
| 61A-F3.P7 | Emparejar cuatro diagramas de entornos con cuatro fragmentos de código | modelo de entornos | ejercicio | 2 | no | — | III | [f-3] |
| 61A-N8 | Ejemplo de clase: contadores con estado local y global | estado | ejemplo | 1 | sí | SICP 3.1 | III | [notes] |
| 61A-L9.1 | `append!` frente a `append` | mutación | ejercicio | 1 | sí | SICP 3.12 | III | [labs] |
| 61A-L9.2 | Por qué `set!` no sirve para cambiar el `cdr` de un par | `set!` frente a `set-cdr!` | ejercicio | 1 | sí | — | III | [labs] |
| 61A-L9.3a | Completar dos `set-cdr!` para obtener listas dadas sin crear pares nuevos | mutación | ejercicio | 2 | sí | — | III | [labs] |
| 61A-L9.3b | Diagrama de cajas tras un `set-car!` adicional | mutación | ejercicio | 2 | sí | — | III | [labs] |
| 61A-L9.4 | Listas circulares y un "misterio" que invierte en el lugar | mutación | ejercicio | 2 | sí | SICP 3.13, 3.14 | III | [labs] |
| 61A-H9.1 | Contar pares de una estructura: la versión ingenua falla; escribir la correcta | identidad de pares | ejercicio | 2 | sí | SICP 3.16, 3.17 | III | [hw] |
| 61A-H9.2 | Colas: por qué se imprimen raro y cómo imprimirlas | colas | ejercicio | 1 | sí | SICP 3.21 | III | [hw] |
| 61A-H9.3 | Tablas con claves múltiples; memoización de Fibonacci explicada con una traza | tablas | ejercicio | 2 | sí | SICP 3.25, 3.27 | III | [hw] |
| 61A-H9.X1 | Detectar ciclos con memoria constante; cola doble con operaciones en tiempo constante | mutación | ejercicio | 3 | sí | SICP 3.19, 3.23 | III | [hw] |
| 61A-MT3-1.P1 | Cuatro secuencias con `set-car!`/`set-cdr!`/`set!`: qué imprime la última expresión y diagrama | mutación | ejercicio | 2 | sí | — | III | [mt3-1] |
| 61A-MT3-1.P4 | Convertir por mutación una lista clave, valor, clave, valor en lista de asociación, sin pares nuevos | mutación | ejercicio | 3 | sí | — | III | [mt3-1] |
| 61A-MT3-2.P1 | Cuatro secuencias de mutación (incluidas estructuras compartidas): valor y diagrama | mutación | ejercicio | 2 | sí | — | III | [mt3-2] |
| 61A-MT3-2.P4 | Fusionar dos listas ordenadas por mutación, sin pares nuevos | mutación | ejercicio | 3 | sí | — | III | [mt3-2] |
| 61A-MT3-3.P1 | Cuatro secuencias de mutación que crean ciclos y compartición: valor y diagrama | mutación | ejercicio | 2 | sí | — | III | [mt3-3] |
| 61A-MT3-3.P4 | Predecir `eq?` antes y después de mutar y reasignar | identidad | ejercicio | 2 | sí | — | III | [mt3-3] |
| 61A-F1.P8 | Intercalar dos listas por mutación, de largos posiblemente distintos | mutación | ejercicio | 3 | sí | — | III | [f-1] |
| 61A-F2.P4 | Completar una transcripción con estructuras compartidas tras dos `set-car!` | mutación | ejercicio | 2 | sí | — | III | [f-2] |
| 61A-F3.P9 | Diagrama y valor final tras cuatro mutaciones de una lista | mutación | ejercicio | 2 | sí | — | III | [f-3] |
| 61A-F3.P15 | Intercambiar por mutación los elementos de a pares | mutación | ejercicio | 2 | sí | — | III | [f-3] |
| 61A-N9b | Ejemplo de clase: Fibonacci memoizado con tabla; `map` sobre vectores | tablas, vectores | ejemplo | 2 | sí | SICP 3.27 | III | [notes] |
| 61A-H10.6 | Concurrencia: valores posibles de intercalados, serializadores, interbloqueo | concurrencia | ejercicio | 3 | sí | SICP 3.38–3.42, 3.44, 3.46, 3.48 | III (solo mención) | [hw] |
| 61A-MT3-1.P6 | Clasificar tres situaciones cotidianas como interbloqueo, ineficiencia, injusticia o paralelismo correcto | concurrencia | ejercicio | 1 | no (conceptual) | — | III (solo mención) | [mt3-1] |
| 61A-MT3-2.P6 | Valores posibles de una variable con y sin serializador | concurrencia | ejercicio | 2 | sí | — | III (solo mención) | [mt3-2] |
| 61A-MT3-3.P6 | Escribir un mutex usando serializadores | concurrencia | ejercicio | 3 | sí | — | III (solo mención) | [mt3-3] |
| 61A-F1.P9 | Resultados posibles con dos serializadores anidados | concurrencia | ejercicio | 2 | sí | — | III (solo mención) | [f-1] |
| 61A-F3.P13 | Cinco combinaciones de serializadores: ¿resultado incorrecto, interbloqueo, ambos, ninguno? | concurrencia | ejercicio | 2 | sí | — | III (solo mención) | [f-3] |
| 61A-H10.X2 | Restricciones que se propagan: promedio, cuadrado, operadores en notación de expresión | propagación de restricciones | ejercicio | 3 | sí | SICP 3.33–3.37 | III | [hw] |
| 61A-H11.1b | Flujos con `display` dentro del `map`: qué se imprime y por qué (memoización) | flujos y efectos | ejercicio | 2 | sí (`display`) | SICP 3.51, 3.52 | III | [hw] |
| 61A-L12.1 | Listar los procedimientos del evaluador metacircular que llaman a `eval` | evaluador metacircular | ejercicio | 1 | no | — | III | [labs] |
| 61A-L12.2 | Listar los que llaman a `apply` | evaluador metacircular | ejercicio | 1 | no | — | III | [labs] |
| 61A-L12.3 | Por qué construir un procedimiento no evalúa nada | evaluador metacircular | ejercicio | 1 | no | — | III | [labs] |
| 61A-L12.4 | Orden de evaluación de operandos; cláusula de aplicación antes de asignación; `and`/`or`; `=>` en `cond` | evaluador metacircular | ejercicio | 2 | no | SICP 4.1, 4.2, 4.4, 4.5 | III | [labs] |
| 61A-H12.1 | Paso de mensajes en `eval`; `let`, `let*`, `let` con nombre; otra sintaxis; otra representación de marcos; desligar variables; `map` primitivo frente a definido; el problema de la parada | evaluador metacircular | ejercicio | 3 | no | SICP 4.3, 4.6, 4.7, 4.10, 4.11, 4.13, 4.14, 4.15 | III | [hw] |
| 61A-H12.2 | Parámetros con predicado de tipo que se verifica al llamar | evaluador metacircular | ejercicio | 3 | no | — | III | [hw] |
| 61A-H12.X | Definiciones internas simultáneas, barridos, `letrec`, Y sin nombres | evaluador metacircular | ejercicio | 3 | no | SICP 4.16–4.21 | III | [hw] |
| 61A-H13.3 | Separar análisis de ejecución: `let` en el evaluador analizador; comparar dos versiones y medir | evaluador analizador | ejercicio | 3 | medir tiempos: se reemplaza por contar pasos | SICP 4.22–4.24 | III | [hw] |
| 61A-L14.1 | Evaluador perezoso: interacción con memoización de un contador | evaluación perezosa | ejercicio | 2 | sí | SICP 4.27, 4.29 | III | [labs] |
| 61A-H14.1 | Evaluador perezoso: factorial con `unless`; `unless` como forma especial; `force` en el operador; secuencias con efectos; listas perezosas | evaluación perezosa | ejercicio | 3 | parcial | SICP 4.25, 4.26, 4.28, 4.30, 4.32, 4.33 | III | [hw] |
| 61A-H14.X1 | Parámetros perezosos opcionales por declaración | evaluación perezosa | ejercicio | 3 | no | SICP 4.31 | III | [hw] |
| 61A-F1.P12 | En qué momento se ejecuta cada primitiva en una sesión del evaluador perezoso | evaluación perezosa | ejercicio | 2 | sí (`display`) | — | III | [f-1] |
| 61A-F1.P16 | Parámetros opcionales con valor por omisión en el evaluador | evaluador metacircular | ejercicio | 3 | no | — | III | [f-1] |
| 61A-F2.P7 | Aceptar operadores infijos de tres elementos en el evaluador | evaluador metacircular | ejercicio | 2 | no | — | III | [f-2] |
| 61A-F3.P10 | Qué devuelven `mc-eval` y `logo-eval` llamados desde Scheme con un marco armado a mano | evaluadores | ejercicio | 2 | no | — | III | [f-3] |
| 61A-F3.P16 | Aplicación parcial automática: llamar con menos argumentos devuelve un procedimiento | evaluador metacircular | ejercicio | 3 | no | — | III | [f-3] |
| 61A-L12.5a | Explorar Logo: palabras, listas, `print`/`show`, procedimientos, `make`, recursión, gráficos de tortuga | otro lenguaje | ejemplo | 1 | sí (requiere UCBLogo) | — | III | [labs] |
| 61A-L12.5b | Idear un ejemplo que muestre que Logo tiene alcance dinámico | alcance dinámico | ejercicio | 2 | requiere Logo; se puede razonar en papel | — | III | [labs] |
| 61A-L12.5c | Comparar comillas, corchetes y dos puntos en Logo | sintaxis de Logo | ejercicio | 1 | no | — | III | [labs] |
| 61A-P4.A1 | Intérprete de Logo: objeto "línea" con siguiente, ¿vacía? y devolver un token | lectura por tokens | proyecto | 1 | sí (estado) | — | III | [p4] |
| 61A-P4.A2 | Primitivas de impresión con y sin corchetes externos | E/S | proyecto | 1 | sí | — | III | [p4] |
| 61A-P4.B1 | Varias instrucciones en una línea; error si una expresión devuelve valor sin usarlo | evaluación de líneas | proyecto | 2 | no | — | III | [p4] |
| 61A-P4.B2 | Adaptar predicados de Scheme a las palabras TRUE/FALSE de Logo (orden superior) | orden superior | proyecto | 1 | no | — | III | [p4] |
| 61A-P4.3 | Primitivas con cantidad variable de argumentos entre paréntesis y primitivas que reciben el entorno | aridad | proyecto | 2 | no | — | III | [p4] |
| 61A-P4.4 | Variables: referencia con dos puntos y palabras citadas | entornos | proyecto | 2 | no | — | III | [p4] |
| 61A-P4.A5 | Aritmética infija (sin precedencia) | análisis sintáctico | proyecto | 2 | no | — | III | [p4] |
| 61A-P4.B5 | Definir procedimientos con TO … END en una lista global aparte | definición | proyecto | 2 | sí (lee líneas) | — | III | [p4] |
| 61A-P4.6 | Evaluar el cuerpo: STOP y OUTPUT | secuencia y retorno | proyecto | 2 | no | — | III | [p4] |
| 61A-P4.7 | Alcance dinámico al aplicar procedimientos | alcance dinámico | proyecto | 2 | no | — | III | [p4] |
| 61A-P4.A8 | Ejecución paso a paso de un procedimiento (STEP/UNSTEP) | depuración | proyecto | 2 | sí (E/S) | — | III | [p4] |
| 61A-P4.B8 | Condicional en tres instrucciones: TEST, IFTRUE, IFFALSE | condicionales | proyecto | 2 | sí (estado) | — | III | [p4] |
| 61A-P4.9 | Variables estáticas por procedimiento (estado local en un lenguaje de alcance dinámico) | estado y alcance | proyecto | 3 | sí | — | III | [p4] |
| 61A-P4.opt | Precedencia de operadores infijos | análisis sintáctico | proyecto | 3 | no | — | III | [p4] |
| 61A-H14.X2 | La misma precedencia, como extra de la tarea | análisis sintáctico | ejercicio | 3 | no | — | III | [hw] |
| 61A-LIB-apl | Esqueleto de un intérprete de APL en pasos (operaciones escalares a arreglos, primitivas, infijo a prefijo, definiciones) | otro intérprete | proyecto | 3 | no en lo esencial | — | III | [lib] |
| 61A-P3.1 | Aventura: crear un personaje propio, lugares nuevos y un objeto, moverlo y listar los mensajes que se envían | objetos y mensajes | proyecto | 1 | sí (estado, E/S) | — | III | [p3] |
| 61A-P3.2A | Qué clase de valor es un personaje | objetos como procedimientos | proyecto | 1 | no | — | III | [p3] |
| 61A-P3.2B | Listar los mensajes que entiende un lugar | interfaz | proyecto | 1 | no | — | III | [p3] |
| 61A-P3.2C | Objetos sin nombre global: qué devuelven ciertas preguntas y por qué | identidad | proyecto | 1 | sí | — | III | [p3] |
| 61A-P3.2D | Varios nombres para un objeto: comparaciones con `eq?` y qué argumento recibe un mensaje | identidad y nombres | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.2E | Reescribir la clase "cosa" en el lenguaje OOP | sintaxis OOP | proyecto | 1 | sí | — | III | [p3] |
| 61A-P3.2F | Auxiliares de depuración: dónde está una persona y quién es el dueño de una cosa | consultas | proyecto | 1 | no | — | III | [p3] |
| 61A-P3.A3 | Procedimiento de salida de un lugar que se calla después de la tercera vez | estado en clausuras | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.A4a | Al entrar alguien, los presentes reciben un aviso y hablan | mensajes en cadena | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.A4b | Lugares con llave: permiso para entrar y desbloqueo | herencia | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.A5 | Estacionamiento: estacionar con boleto numerado único y retirar con el boleto (tabla por estacionamiento) | clases, tablas | proyecto | 3 | sí | — | III | [p3] |
| 61A-P3.B3 | Tomar todo lo que no tiene dueño en el lugar | iteración sobre objetos | proyecto | 1 | sí | — | III | [p3] |
| 61A-P3.B4a | Fuerza: solo se le puede quitar algo a alguien más débil | reglas entre objetos | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.B4b | Reemplazar la lista fija de tipos de "persona" por un mensaje que cada clase responde | polimorfismo | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.B5 | Lugares con red: computadoras que se conectan con contraseña y navegan | clases | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.A6a | Cárcel sin salidas e ir directamente a un lugar | clases | proyecto | 1 | sí | — | III | [p3] |
| 61A-P3.A6b | Que un ladrón no intente salir de un lugar sin salidas | herencia | proyecto | 1 | sí | — | III | [p3] |
| 61A-P3.A7a | Dinero de las personas: cobrar y pagar | estado | proyecto | 1 | sí | — | III | [p3] |
| 61A-P3.A7b | Restaurantes con menú y precio que fabrican comida al vender | clases | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.A8 | Comprar comida pidiéndola al restaurante del lugar | mensajes | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.B6 | Clase comida con propiedad comestible; comer y ganar fuerza | herencia | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.B7 | Policía que manda a la cárcel a los ladrones que ve llegar | clases | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.B8 | Tomar algo ajeno pidiendo permiso a la cosa, que consulta la fuerza | delegación | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.9 | Integrar el trabajo de los dos; la policía no paga la comida | integración | proyecto | 2 | sí | — | III | [p3] |
| 61A-P3.opt | Laberinto subterráneo para explorar; recordar habitaciones visitadas | extensión libre | proyecto | 3 | sí | — | III | [p3] |
| PY-sp23-final.Q5b-v | Qué subexpresiones recibe el evaluador al evaluar la aplicación de una `lambda` | modelo de evaluación | ejercicio | 2 | no | — | III | [py-ex-sp23] |
| PY-sp23-proj04.P1 | Intérprete (Python): definir y buscar símbolos en marcos encadenados | entornos | proyecto | 2 | Python | SICP 4.1.3 | III | [py-sp23] |
| PY-sp23-proj04.P2 | Aplicar procedimientos primitivos | evaluador | proyecto | 1 | Python | SICP 4.1.1 | III | [py-sp23] |
| PY-sp23-proj04.P3 | Evaluar expresiones de llamada: evaluar operador y operandos y aplicar | evaluador | proyecto | 2 | Python | SICP 4.1.1 | III | [py-sp23] |
| PY-sp23-proj04.P4 | La forma especial `define` para variables | formas especiales | proyecto | 1 | Python | SICP 4.1.2 | III | [py-sp23] |
| PY-sp23-proj04.P5 | La forma especial `quote` | formas especiales | proyecto | 1 | Python | SICP 4.1.2 | III | [py-sp23] |
| PY-sp23-proj04.P6 | `begin` y la evaluación de una secuencia de expresiones | formas especiales | proyecto | 1 | Python | SICP 4.1.1 | III | [py-sp23] |
| PY-sp23-proj04.P7 | `lambda` crea procedimientos con su entorno | clausuras | proyecto | 1 | Python | SICP 4.1.3 | III | [py-sp23] |
| PY-sp23-proj04.P8 | Crear el marco hijo que liga parámetros con argumentos | entornos | proyecto | 2 | Python | SICP 4.1.3 | III | [py-sp23] |
| PY-sp23-proj04.P9 | Aplicar procedimientos definidos por el usuario | evaluador | proyecto | 2 | Python | SICP 4.1.1 | III | [py-sp23] |
| PY-sp23-proj04.P10 | `define` abreviado de procedimientos | azúcar sintáctico | proyecto | 1 | Python | SICP 4.1.2 | III | [py-sp23] |
| PY-sp23-proj04.P11 | Procedimientos `mu` de alcance dinámico: el marco nuevo cuelga del marco de la llamada, no del de la definición | alcance léxico frente a dinámico | proyecto | 2 | Python | — | III | [py-sp23] |
| PY-sp23-proj04.P12 | `and` y `or` con evaluación en cortocircuito | formas especiales | proyecto | 2 | Python | SICP 4.4 | III | [py-sp23] |
| PY-sp23-proj04.P13 | `cond`, incluida la cláusula `else` y las cláusulas sin cuerpo | formas especiales | proyecto | 2 | Python | SICP 4.1.2 | III | [py-sp23] |
| PY-sp23-proj04.P14 | `let` crea un marco con las ligaduras y evalúa el cuerpo en él | formas especiales | proyecto | 2 | Python | SICP 4.6 | III | [py-sp23] |
| PY-sp23-proj04.eval-apply | Preguntas previas de comprensión sobre qué hacen `eval` y `apply` en el intérprete | modelo de evaluación | ejercicio | 1 | Python | — | III | [py-sp23] |
| PY-mb-proj.extensions | Extensiones sugeridas del intérprete: argumentos variables con punto, y otras | evaluador | proyecto | 3 | Python | SICP 4.1 | III | [py-mb] |
| PY-fa22-hw09.wwsd-eval-apply | Contar cuántas veces se llama a `eval` y a `apply` al evaluar ciertas expresiones (también fa20, sp21) | modelo de evaluación | ejercicio | 2 | no | — | III | [py-fa22] |
| PY-fa21-lab11.reader | Lector del intérprete en Python: `Buffer`, `scheme_read` y la abreviatura `'` (también fa22, sp22) | análisis sintáctico | ejercicio | 2 | Python | — | III | [py-fa22] |
| PY-fa21-lab12.calculator | Intérprete de una calculadora en prefijo: operaciones aritméticas con números racionales y división (también sp21, sp22) | evaluador | ejercicio | 2 | Python | SICP 4.1 (idea) | III | [py-fa22] |
| PY-sp23-lab12.eval-and-define | Agregar `and` y `define` al intérprete del laboratorio; preguntas sobre la clase `Pair` y `floor_div` | evaluador | ejercicio | 2 | Python | — | III | [py-sp23] |

### Parte IV — Control avanzado, `amb`, programación lógica

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| 61A-L14.2a | Un cuadrado que recibe a quién pasarle el resultado: experimentos encadenando continuaciones | CPS | ejemplo | 1 | algunos casos usan `display`/`set!` (se omiten) | — | IV | [labs] |
| 61A-L14.2b | Recíproco con dos continuaciones, una de éxito y otra de fracaso | continuaciones de éxito y fracaso | ejemplo | 1 | no | SICP 4.3.3 | IV | [labs] |
| 61A-H14.2 | Evaluador no determinista: pitagóricas sin fin; mentirosas; análisis de oraciones ambiguas y generación; `ramb`; `if-fail` | `amb` | ejercicio | 3 | `amb` | SICP 4.36, 4.42, 4.45, 4.47, 4.48, 4.49, 4.50, 4.52 | IV | [hw] |
| 61A-F1.P13 | Valores sucesivos de una búsqueda con `amb` que además asigna una variable global | `amb` y efectos | ejercicio | 2 | sí (`set!`) | — | IV | [f-1] |
| 61A-F1.P14 | Qué pasa al buscar cuadrados con dos generadores infinitos anidados | `amb`, completitud | ejercicio | 2 | no | SICP 4.36 | IV | [f-1] |
| 61A-L15.1 | Consultas simples sobre la base de empleados | programación lógica | ejercicio | 1 | no | SICP 4.55 | IV | [labs] |
| 61A-L15.2 | Reglas para el último par de una lista; probarlas en ambos sentidos | programación lógica | ejercicio | 2 | no | SICP 4.62; L-99 P01 | IV | [labs] |
| 61A-H15.1 | Consultas compuestas; "puede reemplazar a"; "pez gordo"; un jefe que aparece repetido | programación lógica | ejercicio | 2 | no | SICP 4.56, 4.57, 4.58, 4.65 | IV | [hw] |
| 61A-H15.X | Reglas de "invertir" que funcionen en las dos direcciones | programación lógica | ejercicio | 3 | no | L-99 P05 | IV | [hw] |
| 61A-F1.P15 | Profundidad de una lista como programa lógico, con naturales unarios | programación lógica | ejercicio | 3 | no | — | IV | [f-1] |
| 61A-F2.P8a | Relación "menor que" entre naturales unarios | programación lógica | ejercicio | 2 | no | — | IV | [f-2] |
| 61A-F2.P8b | División con cociente y resto a partir de suma y producto dados | programación lógica | ejercicio | 3 | no | — | IV | [f-2] |
| 61A-F3.P12 | Relación `assoc` que solo considera la primera clave que coincide | programación lógica | ejercicio | 3 | no | — | IV | [f-3] |
| PY-fa22-proj04.EC | Evaluador con llamadas de cola propias: un número ilimitado de llamadas de cola activas en espacio constante | recursión de cola, trampolines | proyecto | 3 | Python | — | IV | [py-fa22] |
| PY-fa21-proj04.opt2 | Agregar `define-macro` al intérprete | macros no higiénicas | proyecto | 3 | Python | — | IV | [py-fa21] |

### Fuera del curso (solo mención)

| id | descripción | motivo |
|---|---|---|
| 61A-L1a.1, L1a.5 | Tutorial de Emacs; imprimir la transcripción | entorno de Berkeley |
| 61A-H*.unix | "Característica de Unix/Emacs de la semana" en cada tarea | entorno |
| 61A-L10.1–2, H10.1–5, H10.X1 | Mensajería instantánea con sockets entre tres estaciones; difusión, rechazo de mensajes, servidor de correo; por qué el saludo de tres vías | requiere red y sockets |
| 61A-L13.1, L13.3b, H13.3–4 | Contar líneas en paralelo en un clúster; buscar frases de Shakespeare en Gutenberg; ensayos sobre cuándo conviene MapReduce y la criba distribuida | requiere clúster y corpus |
| CS3-fa00-f-P1j | Qué evalúa la prueba de Turing | pregunta de cultura de la clase, no de programación |
| CS3-sp01-f-P1g | Proponer un uso de enjambres de microinsectos robot (charla de clase) | pregunta de cultura de la clase, no de programación |
| CS3-sp01-f-P1i | Verdadero o falso: los fractales modelan el curso de un río | pregunta de cultura de la clase, no de programación |
| CS3-sp01-f-P1j | Verdadero o falso: la traducción automática inglés-ruso ya es casi perfecta | pregunta de cultura de la clase, no de programación |
| PY-pyinterp | Intérprete de un subconjunto de Python escrito en Python (`Name.eval`, `CallExpr.eval`, lector), labs 10–11 de fa17–sp21 | intérprete de Python, no de Scheme |
| PY-sql | Laboratorios y tareas de SQL (`obedience`, `smallest-int`, `matchmaker`, perros, ciudades) | SQL, no Scheme |
| PY-regex-bnf | Expresiones regulares y gramáticas BNF (números romanos, códigos de área, `wwrm`, `wwpd-bnf`) | otros lenguajes, no Scheme |
| PY-py-misc | Árboles, listas enlazadas y generadores en Python dentro de los mismos labs (`prune_min`, `num_splits`, `make_generators_generator`, `address_oneline`) | Python |

## 4. Qué tomar

### Los mejores ítems

- **Veintiuno como proyecto de orden superior** (61A-P1.1–P1.10). Una estrategia es una función
  `(mano, carta-visible) → ¿pedir?`, y el proyecto construye combinadores de estrategias: "pedir
  hasta n", "según el palo", "por mayoría", "imprudente". Con cartas como pares y un mazo barajado
  con semilla explícita (como L-99 P23–P25) es puro de punta a punta. Sirve de proyecto de la sección
  5.5 o de apertura de la Parte II; P1.10 (comodines) enseña a encontrar qué partes de un programa
  dependen de una decisión de representación.
- **Respetar la abstracción y cambiar la representación** (61A-MT1-1.P7, MT1-2.P6, MT1-3.P7,
  F1.P3, F3.P2; CS3 sobre fechas). El mismo esquema en dos tiempos: escribir con selectores, después
  cambiar la representación sin tocar a los clientes. Va en 3.9 y 4.1, y Verificar lo comprueba
  corriendo las mismas pruebas con las dos representaciones.
- **`scheme-1`, un evaluador por sustitución sin `define`** (61A-L6.1, H6.5–H6.6, MT2-2.P5). Es el
  modelo de sustitución del capítulo 2 convertido en programa, puro salvo el bucle lector: encaja en
  6.5 (reducción β) y su ejercicio de `map` sin nombres es el camino natural al combinador Y (6.7).
  Prepara el evaluador metacircular de la Parte III.
- **MapReduce de juguete sobre listas** (61A-N4b, L13.2, H13.1–H13.2). Contar palabras, índice
  invertido, filtro de spam: `map` + agrupar por clave + plegar, con los datos escritos como listas.
  Da una aplicación actual a la sección 5.6.
- **Árboles n-arios con `datum`/`children`** (61A-N5a, MT2-1.P3, MT2-2.P4, MT2-3.P3, F3.P14):
  ejercicios cortos y bien graduados para 4.4, con el "árbol del mundo" como ejemplo recurrente.
- **Flujos** (61A-L11.4, H11.2, MT3-1.P7, MT3-3.P7, F2.P6): Collatz, dígitos decimales de una
  fracción, patrones de tejido, todos los enteros; buenos ejercicios para 6.3 con
  `(cons a (delay resto))`.
- **El contraejemplo del modelo de sustitución** (61A-L8.4): un procedimiento que asigna a su
  parámetro da un resultado distinto del que predice la sustitución. Es exactamente el bloque no
  ejecutable que el capítulo 2 necesita.
- **Programación lógica con naturales unarios** (61A-F1.P15, F2.P8, F3.P12, H15.X): "menor",
  "dividir", "profundidad", "assoc", "invertir en ambos sentidos". Enlazan la Parte IV con el curso
  de Prolog.
- **Ítems de CS3 para la Parte I**: los de diseño de pruebas de caja negra (CS3-sp05-mt1-P1a y
  similares) y los de "encontrar el error en el programa de un compañero" (fa91-f-P4, sp92-f-P6,
  fa03-mt2-P2) enseñan a especificar, y encajan con Verificar.
- **Programas como datos, de CS61A en Python** (PY-sp22-hw07.curry-cook, PY-fa22-disc11.make-or,
  PY-sp24-hw09.switch-to-cond, PY-sp23-proj04.opt, PY-fa21-final.Q4a–c): construir y transformar
  expresiones representadas como listas. Es la práctica que la sección 6.4 necesita antes de
  manipular términos del cálculo lambda, y `let-to-lambda` muestra que `let` es una aplicación de
  `lambda` (6.5).
- **Dos representaciones detrás de una interfaz** (PY-sp22-hw07.kwlist): la misma lista clave–valor
  con dos representaciones y clientes que no cambian. Complementa el ítem de Harvey para 3.9 y 4.1.
- **Flujos cíclicos y la detección de ciclos** (PY-fa17-hw11.has-cycle): un flujo definido a partir
  de sí mismo es cíclico sin mutación; detectarlo en espacio constante con dos punteros es un buen ★★★
  para 6.3.
- **Expresiones infijas con precedencia** (PY-sp21-ep08.infix) y **direcciones `car`/`cdr`**
  (PY-sp21-ep08.directions): dos ejercicios cortos y exigentes para 4.5–4.6.

### Ideas de enfoque

- **Exámenes de "¿qué devuelve Scheme?" con diagrama de cajas y punteros** en cada parcial de
  CS61A: en el sitio se vuelven actividades de predicción antes de **Ejecutar**.
- **"Completar para que valga …"** (CS3): dada la expresión con huecos y el valor, llenar los huecos
  o declarar que es imposible. Ejercita el modelo de sustitución al revés.
- **Dominio y recorrido en cinco palabras** (61A-F3.P1, CS3 2.8): la versión de examen de los
  contratos del capítulo 2.
- **Dos niveles de tarea**: la tarea normal más un bloque "Extra for experts". Coincide con la marca ★
  del curso: los no marcados pueden llevar la etiqueta de extra.
- **Proyectos en pareja con trabajo dividido A/B y un ejercicio final de integración** (aventura,
  Logo): para la Parte III, donde el código es más largo. Obliga a leer el código ajeno.
- **Un caso de estudio que se rehace**: "Difference Between Dates" se resuelve primero por casos,
  después con recursión y después con orden superior. En la Parte I se puede repetir con un problema
  propio (por ejemplo, días entre fechas o números romanos) en los capítulos 3 y 5.
- **Un segundo lenguaje interpretado** (Logo en CS61A) para contrastar alcance dinámico y léxico en la
  Parte III; la versión pura del lenguaje de figuras de SICP (un pintor devuelve segmentos y el sitio
  los dibuja en SVG) para combinar funciones sin efectos.
- **El juego de los misterios** (61A-L5.4): cada estudiante define un procedimiento con dos usos de
  `cons`/`append`/`list` y otro lo adivina probándolo. Funciona como actividad del capítulo 3.
- **Preguntas bloqueadas antes del código** (`ok` de CS61A en Python): predecir el resultado de
  varias expresiones desbloquea las pruebas del ejercicio. En el sitio puede ser un paso previo a
  **Verificar**.
- **El mismo problema en dos lenguajes** (PY-sp23-final.Q5b): resolver "emparejar" en Python y en
  Scheme. En la UTN puede ser Scheme y Haskell, en los recuadros "La misma idea en Haskell / ML".
- **`mu` frente a `lambda`** (PY-sp23-proj04.P11): agregar alcance dinámico a un evaluador en una
  línea muestra qué significa el alcance léxico. Sirve para la Parte III.
- **Orden de Harvey en CS61A**: orden superior en la semana 2, antes de procesos recursivos e
  iterativos; palabras y oraciones desde el primer día. En CS3 el orden cambió de un semestre a otro:
  el curso puede elegir sin perder nada esencial.

## Enlaces

[61a]: https://people.eecs.berkeley.edu/~bh/61a-pages/
[v1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume1/CS%2061A%20Course%20Reader,%20Volume%201.html
[v2]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/CS%2061A%20Course%20Reader,%20Volume%202.html
[labs]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume1/labs.pdf
[hw]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume1/hw.pdf
[p1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume1/Project1/nodate-21.pdf
[p2]: https://mitpress.mit.edu/sites/default/files/sicp/full-text/book/book-Z-H-15.html#%_sec_2.2.4
[p3]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume1/Project3/adv.txt
[p4]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume1/Project4/logo.txt
[notes]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/notes.pdf
[oop1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/OOP/aboveline.pdf
[oop2]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/OOP/belowline.pdf
[handout]: https://people.eecs.berkeley.edu/~bh/61a-pages/first-day-handout.pdf
[lib]: https://people.eecs.berkeley.edu/~bh/61a-pages/Lib/
[mt1-1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm1/mt1-1.pdf
[mt1-2]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm1/mt1-2.pdf
[mt1-3]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm1/mt1-3.pdf
[mt2-1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm2/mt2-1.pdf
[mt2-2]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm2/mt2-2.pdf
[mt2-3]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm2/mt2-3.pdf
[mt3-1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm3/mt3-1.pdf
[mt3-2]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm3/mt3-2.pdf
[mt3-3]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Midterm3/mt3-3.pdf
[f-1]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Final/f-1.pdf
[f-2]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Final/f-2.pdf
[f-3]: https://people.eecs.berkeley.edu/~bh/61a-pages/Volume2/Final/f-3.pdf
[ss]: https://people.eecs.berkeley.edu/~bh/ss-toc2.html
[ss-gpl]: https://people.eecs.berkeley.edu/~bh/ssch27/appendix-gpl.html
[ss-inst]: https://people.eecs.berkeley.edu/~bh/ssch0/instructor.html
[hkn]: https://hkn.eecs.berkeley.edu/exams/course/cs/3
[cs3_fa00_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa00_f.pdf
[cs3_fa02_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa02_f.pdf
[cs3_fa02_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa02_mt1.pdf
[cs3_fa02_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa02_mt2.pdf
[cs3_fa02_mt3]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa02_mt3.pdf
[cs3_fa03_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa03_mt1.pdf
[cs3_fa03_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa03_mt2.pdf
[cs3_fa04_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa04_mt1.pdf
[cs3_fa04_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa04_mt2.pdf
[cs3_fa05_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa05_mt1.pdf
[cs3_fa05_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa05_mt2.pdf
[cs3_fa91_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa91_f.txt
[cs3_fa91_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa91_mt1.txt
[cs3_fa91_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa91_mt2.txt
[cs3_fa92_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa92_f.txt
[cs3_fa92_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa92_mt1.txt
[cs3_fa92_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa92_mt2.txt
[cs3_fa96_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_fa96_mt2.pdf
[cs3_sp01_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp01_f.pdf
[cs3_sp01_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp01_mt1.pdf
[cs3_sp01_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp01_mt2.pdf
[cs3_sp05_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp05_mt1.pdf
[cs3_sp05_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp05_mt2.pdf
[cs3_sp92_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp92_f.txt
[cs3_sp92_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp92_mt1.txt
[cs3_sp92_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp92_mt2.txt
[cs3_sp93_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp93_mt2.pdf
[cs3_sp94_f]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp94_f.pdf
[cs3_sp94_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp94_mt1.pdf
[cs3_sp94_mt2]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp94_mt2.pdf
[cs3_sp97_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_sp97_mt1.pdf
[cs3_su98_mt1]: https://hkn.eecs.berkeley.edu/examfiles/cs3_su98_mt1.pdf
[py-sp15]: https://github.com/chocoluffy/Berkeley-CS61A
[py-fa17]: https://github.com/gabywang/cs61a
[py-sp18]: https://github.com/Gnomeek/CS61Asp18
[py-fa19]: https://github.com/lovelyfrog/cs61A
[py-fa20]: https://github.com/311zzb/cs61a_fall2020
[py-fa21]: https://github.com/search?q=cs61a+fa21&type=repositories "Espejo de fa21 no registrado: el .ok declara cal/cs61a/fa21 [sin verificar el repositorio]"
[py-sp21]: https://github.com/Rina8475/UCB-CS61A
[py-sp22]: https://github.com/freewind114514/cs61a
[py-fa22]: https://github.com/Remoder/CS61A-FA22-Solutions
[py-sp23]: https://github.com/silver-ymz/cs61a-sp23
[py-mb]: https://github.com/MicBrain/Scheme-Interpreter
[py-cp]: https://www.composingprograms.com/pages/32-functional-programming.html
[py-fa26]: https://cs61a.org/fa26/
[py-res]: https://cs61a.org/fa26/resources/
[py-ex-fa21]: https://cs61a.org/resources/fa21/final/61a-fa21-final.pdf
[py-ex-sp23]: https://cs61a.org/resources/sp23/final/61a-sp23-final.pdf
