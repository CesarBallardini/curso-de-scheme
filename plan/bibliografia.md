# Bibliografía comentada del curso de Scheme

Los libros más importantes de Scheme son, en este orden, *Structure and Interpretation of Computer Programs* (SICP), *How to Design Programs* (HtDP) y *The Little Schemer*. Les siguen dos grupos. Uno es de textos de referencia o de segundo curso: *The Scheme Programming Language* (TSPL), *Simply Scheme* y *Essentials of Programming Languages* (EOPL). El otro reúne los libros que alimentan una parte avanzada: *The Seasoned Schemer*, *The Reasoned Schemer*, *Teach Yourself Scheme in Fixnum Days*, PLAI y *Software Design for Flexibility*. Para el curso, la conclusión central es que la Parte I no necesita otro libro de texto, sino dos préstamos metodológicos. De HtDP se toma la **receta de diseño**: definición de datos, firma, propósito, ejemplos, plantilla, definición y pruebas. De *The Little Schemer* se toman los **ejercicios de pregunta y respuesta** y los **mandamientos** como pauta de corrección. Ambos se adaptan a R5RS y se escriben de nuevo en castellano, porque ninguno de los dos libros permite traducciones redistribuibles. *Concrete Abstractions*, gratuito y redistribuible, aporta inducción e invariantes a la recursión de las semanas 3 y 4. La Parte IV tiene un modelo probado: la secuencia del curso C311 de Indiana. Esa secuencia va de CPS a mano a un intérprete en CPS, después a trampolines y por último a miniKanren. Casi todo ese recorrido funciona **sin `call/cc` en el anfitrión**. Solo el `amb` de Fixnum Days, los generadores de *The Seasoned Schemer* y los procesos livianos de TSPL exigen continuaciones reentrantes. Ningún libro clave tiene traducción castellana publicada y vigente, así que el texto y los enunciados del curso son siempre redacción propia.

**Convención de verificación.** Un dato seguido de un enlace proviene de una fuente consultada durante la investigación. Un dato marcado **[sin verificar]** viene de memoria, y las notas de investigación lo señalan como no confirmado: conviene comprobarlo antes de publicarlo. Las recomendaciones son juicios propios a partir de esos datos. La popularidad se mide por adopción en cursos, presencia en catálogos comunitarios y reputación documentada. No se consultaron recuentos de citas ni puntajes de lectores, así que el orden es cualitativo.

## Ranking: quince libros ordenados por importancia en el mundo Scheme

El rango mide la importancia del libro en la comunidad Scheme, no su peso en este curso. MacLennan, por ejemplo, aparece abajo y aun así define el enfoque de la Parte I.

| Rango | Libro | Año / edición | Dialecto | ¿Libre en línea? | Uso principal en el curso |
|---|---|---|---|---|---|
| 1 | Abelson y Sussman, *Structure and Interpretation of Computer Programs* (SICP) | 2.ª ed., 1996 | Scheme (MIT); casi todo R5RS | Sí (MIT Press) | Parte III (texto); Parte IV (4.3 `amb`, 4.4 lógica) |
| 2 | Felleisen, Findler, Flatt y Krishnamurthi, *How to Design Programs* (HtDP) | 2.ª ed., 2018 (versión web actual: 28/5/2026) | Lenguajes de enseñanza de Racket (BSL, ISL, ASL) | Sí, CC BY-NC-ND | Parte I: receta de diseño, plantillas, recursión generativa y acumuladores |
| 3 | Friedman y Felleisen, *The Little Schemer* | 4.ª ed., 1996 | Scheme mínimo | No | Parte I: ejercicios de pregunta y respuesta, mandamientos; Parte IV: colectores |
| 4 | Dybvig, *The Scheme Programming Language* (TSPL4) | 4.ª ed., 2009 | R6RS | Sí (reproducido con permiso) | Referencia; Parte IV (3.3, 3.4, 12.10, 12.11); banco de ejercicios para la Parte I |
| 5 | Harvey y Wright, *Simply Scheme* | 2.ª ed., 1999 | R5RS + biblioteca propia | Sí | Parte II |
| 6 | Friedman y Wand, *Essentials of Programming Languages* (EOPL) | 3.ª ed., 2008 | Racket `#lang eopl` | No (el código sí) | Parte IV: CPS, intérpretes en CPS, trampolines |
| 7 | Sitaram, *Teach Yourself Scheme in Fixnum Days* | 1998–2004 | R5RS (macros con `define-macro`) | Sí | Parte I, semana 1; Parte IV, caps. 13–15 |
| 8 | Friedman y Felleisen, *The Seasoned Schemer* | 1995–1996 | Scheme + `letcc` | No | Parte IV: `call/cc` |
| 9 | Friedman, Byrd, Kiselyov y Hemann, *The Reasoned Schemer* | 2.ª ed., 2018 | miniKanren sobre Scheme | No (el código sí) | Parte IV: programación lógica |
| 10 | Hailperin, Kaiser y Knight, *Concrete Abstractions* | 1998–1999 | R4RS | Sí, PDF redistribuible | Parte I: inducción e invariantes; Partes II–III: lectura paralela |
| 11 | Springer y Friedman, *Scheme and the Art of Programming* | 1989–1990 | Scheme anterior a R4RS | No confirmado | Parte IV: lectura sobre continuaciones (como en C311) |
| 12 | Krishnamurthi, *Programming Languages: Application and Interpretation* (PLAI) | 3.ª ed., 2022; v3.2.5, 2025 | Racket, `#lang plait` | Sí, CC BY-NC-SA 4.0 | Partes III–IV: desazucarado, macros, generadores |
| 13 | Hanson y Sussman, *Software Design for Flexibility* (SDF) | 2021 | MIT/GNU Scheme | Licencia en conflicto | Parte IV opcional: `amb`, unificación, propagadores |
| 14 | MacLennan, *Functional Programming: Practice and Theory* | 1990 **[sin verificar]** | Notación matemática | No consta | Parte I: enfoque de las semanas 2–6 |
| 15 | Queinnec, *Lisp in Small Pieces* | Ed. inglesa 1996 **[sin verificar]** | Scheme | No | Estante docente: intérpretes con continuaciones |

Hay más libros, de menor importancia o fuera del núcleo Scheme: *Sketchy Scheme*, el libro de Evans, *Logic Programming in Scheme* de Holm, PAIP, *On Lisp*, *Compiling with Continuations*, la serie *Little* más reciente, SICP en JavaScript, Wikibooks y varios libros históricos. Se tratan juntos al final de los perfiles.

Un dato del contexto pesa en todo el ranking: **los cursos insignia de Estados Unidos abandonaron Scheme.** En otoño de 2026, Berkeley CS61A usa *Composing Programs* (Python) y ya no tiene el proyecto del intérprete de Scheme. Ese proyecto existió por lo menos de 2013 a 2023, y en su lugar hay un proyecto *Animator* y tareas en Gleam y TypeScript ([CS 61A Fall 2026](https://cs61a.org/fa26/), [proyecto Scheme sp23](https://inst.eecs.berkeley.edu/~cs61a/sp23/proj/scheme/)). Northeastern, cuna de HtDP, reemplazó su primer curso en Racket por CS 2000, que usa Pyret y luego Python, **a partir del otoño de 2025** ([Khoury College](https://www.khoury.northeastern.edu/current-undergraduate-students/introductory-computing-courses-at-khoury-college)). Scheme sobrevive en cursos que se apoyan en un libro de la familia: Indiana C311 se apoya en EOPL y Springer y Friedman ([cronograma de C311](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html)), y en el ámbito hispano lo hacen Alicante y Córdoba (ver la sección de recursos en castellano). La importancia de estos libros hoy es más pedagógica que institucional.

## Perfiles de los libros, en orden de rango

### 1. SICP: la obra maestra que el curso ya adopta para la Parte III

**Importancia.** Un apunte del MIT 6.844 de 2005 lo califica de "A masterpiece" ([MIT 6.844](https://courses.csail.mit.edu/6.844/spring05-6844/handouts/scheme-refs.shtml)). MIT Press mantuvo una lista histórica de instituciones que lo adoptaron, y una página con los problemas originales de 6.001 ([lista de adopción](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/adopt-list.html), [psets](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/psets/index.html)). MIT todavía aloja un PDF completo en el espacio de 6.001/6.037 ([sicp.pdf](https://web.mit.edu/6.001/6.037/sicp.pdf)). Su descendencia es amplia: *Composing Programs* adapta SICP, y muchos de sus ejemplos vienen de los capítulos 1 y 2 ([CS61A fa21](https://inst.eecs.berkeley.edu/~cs61a/fa21/proj/scheme)). En 2022 MIT Press publicó una edición JavaScript, y existe una versión comparada en línea que muestra el texto Scheme y el JavaScript lado a lado ([SICP comparison edition](https://sicp.sourceacademy.org/)). La crítica más citada viene de los autores de HtDP: SICP carece de una metodología explícita de diseño, depende de conocimiento de dominio (matemática, ingeniería) y de "the whimsies of Scheme" ([Felleisen et al., JFP 2004](https://cs.brown.edu/people/sk/Publications/Papers/Published/fffk-htdp-vs-sicp-journal/)).

**Enfoque y orden.** El libro tiene cinco capítulos: procedimientos y procesos, abstracción con datos, estado y flujos, abstracción metalingüística (evaluadores, `amb` en 4.3, consultas lógicas en 4.4) y máquinas de registros. El plan del curso ya los distribuye entre la Parte III y la IV. La sección 4.3 construye el evaluador `amb` a partir del evaluador analizador de 4.1.7 ([SICP 4.3](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book-Z-H-28.html)). Cada procedimiento de ejecución recibe continuaciones de éxito y de fracaso **[sin verificar el detalle]**.

**Ejercicios.** Tiene unos **360 ejercicios**, y un repositorio resuelve algo más del 90 % en Guile ([zv/SICP-guile](https://github.com/zv/SICP-guile)). Hay muchas colecciones de soluciones comunitarias: el wiki de soluciones archivado, una guía en GitBook y varios repositorios ([archivo del wiki](https://gwern.net/doc/www/web.archive.org/867f2770643e8e8551467cae80958d8c2fae1ae2.html), [evarga](https://evarga.gitbooks.io/solutions-guide-for-the-sicp-book/content/chapter1.html), [deanwampler](https://github.com/deanwampler/SICPExerciseSolutions)). Como las soluciones abundan, sirven bien para practicar y mal para evaluar sin cambios. En 4.3 los ejercicios van del 4.35 al 4.54: ternas pitagóricas, el acertijo de las viviendas, los mentirosos, las ocho reinas y análisis sintáctico. Los de 4.4 van del 4.55 al 4.79 **[sin verificar la numeración]**.

**Dialecto y portabilidad.** El Scheme del libro corre en R5RS o R7RS con pocos cambios. El evaluador `amb` de 4.3 hace explícitas las continuaciones, así que **no necesita `call/cc` del anfitrión**, aunque sí `set!` y el evaluador de 4.1. Un evaluador metacircular escrito por los estudiantes tampoco necesita el `eval` del anfitrión, que fue la mayor carencia histórica de Hoot ([Hoot 0.7.0, Status](https://files.spritely.institute/docs/guile-hoot/0.7.0/Status.html)).

**Disponibilidad y licencia.** El texto completo está en el servidor de MIT Press ([SICP en MIT Press](https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book-Z-H-28.html)). La licencia CC BY-SA 4.0 del texto en línea es **[sin verificar]**; hay que confirmarla, porque condiciona la traducción `sicp-spanish`. La edición comparada JavaScript declara CC BY-SA 4.0 para el texto y GPLv3 para el código ([sicp.sourceacademy.org](https://sicp.sourceacademy.org/)). La edición castellana impresa ("Estructura e interpretación de programas de computadora", Ediciones UPC / McGraw-Hill, hacia 1996) es **[sin verificar]**.

**Qué tomar**

- **Parte I.** No se usa como texto. Los procesos recursivos e iterativos de SICP 1.2 sirven como contraste en la sección 3.7.
- **Parte III.** Es el texto. Las secciones 4.1 y 4.1.7 son obligatorias, porque 4.3 depende de 4.1.7. Para evaluar, se usan variantes propias de los ejercicios, con otros datos, nombres o firmas. Siguiendo la crítica de Felleisen, se agregan en castellano los antecedentes de dominio que el libro da por sabidos. Los docentes pueden usar la edición comparada JavaScript como referencia cruzada.
- **Parte IV.** Las secciones 4.3 y 4.4 hacen de puente: el `amb` con continuaciones explícitas funciona en cualquier entorno de ejecución, y el sistema de consultas sirve de contraste con el Prolog propio.

### 2. HtDP: la receta de diseño, sin su lenguaje

**Importancia.** Es el texto de referencia del enfoque "primero el diseño". El prefacio de la 2.ª edición menciona su origen en Rice Comp 210 y en los talleres TeachScheme!, y agradece a colegas de WPI, Brown, UBC, Waterloo y Tufts ([HtDP 2e, prefacio](https://htdp.org/2018-01-06/Book/part_preface.html)). Northeastern CS2500 lo usó como libro de texto y "some problems are drawn from How to Design Programs" ([CS2500 F21](https://course.khoury.northeastern.edu/cs2500f21/syllabus.html)), por lo menos hasta otoño de 2024 ([CS2500 2024F](https://pages.github.khoury.northeastern.edu/2500/2024F/)). Desde otoño de 2025 lo reemplaza CS 2000, que conserva "a proven design-first approach" pero no nombra HtDP ([Khoury](https://www.khoury.northeastern.edu/current-undergraduate-students/introductory-computing-courses-at-khoury-college)). Indiana C211 lo sigue de cerca ([guía C211](https://legacy.cs.indiana.edu/~dgerman/c211-for-the-impatient/evening-star.pdf)). El argumento de fondo del libro está en el artículo de Felleisen, Findler, Flatt y Krishnamurthi en *Journal of Functional Programming* 14(4), 2004 ([DOI](https://dx.doi.org/10.1017/S0956796804005076)).

**Enfoque y orden.** La receta tiene seis pasos: análisis del problema y definición de datos; firma, propósito y encabezado; ejemplos; plantilla; definición; y pruebas ([prefacio](https://htdp.org/2018-01-06/Book/part_preface.html)). La 2.ª edición recorre seis partes: datos de tamaño fijo, datos arbitrariamente grandes, abstracción, datos entrelazados, recursión generativa y acumuladores. Los intermezzos tratan la semántica de BSL, `quote` y `quasiquote`, el ámbito, los números y el costo de cómputo. **La 2.ª edición eliminó la programación imperativa**: los acumuladores de la Parte VI dan "memoria" sin asignación. La 1.ª edición, en cambio, presenta `set!` recién en el cap. 35 (Parte VII), después de unos 34 capítulos funcionales ([HtDP 1e, índice](https://htdp.org/2003-09-26/Book/curriculum-Z-H-1.html)). En los dos casos la recursión estructural va antes que el orden superior, y `lambda` llega tarde, en ISL+ ([htdp-langs](https://docs.racket-lang.org/htdp-langs/)).

**Ejercicios.** El formato del ejercicio es la receta misma, y `check-expect` es la forma recomendada de prueba. DrRacket resalta el código que las pruebas no cubren ([htdp-langs](https://docs.racket-lang.org/htdp-langs/)). La 1.ª edición tiene ejercicios extendidos ("Accumulators on Trees", "Backtracking with State") y casos de recursión generativa: fractales, búsqueda binaria, Newton y Gauss ([índice 1e](https://htdp.org/2003-09-26/Book/curriculum-Z-H-1.html)). Existe una página oficial de soluciones de la 1.ª edición ([Solutions 2003](https://htdp.org/2003-09-26//Solutions/contents.html)). Que la 2.ª edición tenga más de 500 ejercicios numerados, sin solucionario público, es **[sin verificar]**. Además, los números cambian entre versiones web, así que conviene citar los ejercicios por título de sección.

**Dialecto y portabilidad.** Usa BSL, BSL+, ISL, ISL+ y ASL. Las restricciones de BSL (sin `lambda`, sin `set!`, sin E/S) son un buen modelo de la política de pureza de la Parte I. El paso a R5RS es mecánico para funciones sobre listas: `define-struct` pasa a listas etiquetadas, `first`, `rest` y `empty` pasan a `car`, `cdr` y `'()`, y `check-expect` se reemplaza por las pruebas de Verificar. Los programas *world* y *universe*, que dependen de `2htdp/image` y `big-bang`, no se pueden portar **[sin verificar el detalle de BSL]**.

**Disponibilidad y licencia.** La 2.ª edición en línea lleva CC BY-NC-ND ([htdp.org 2018-01-06](https://htdp.org/2018-01-06/Book/)). La 1.ª edición está en línea con aval del editor, "All rights reserved" ([HtDP 1e](https://htdp.org/2003-09-26/Book/)). La cláusula ND impide redistribuir una traducción sin permiso.

**Qué tomar**

- **Parte I.** La receta de diseño en castellano se vuelve el formato de todos los enunciados, ver la sección de recomendaciones. Tres ideas más: la plantilla derivada de la definición de datos; la distinción entre recursión estructural y generativa, con un **argumento de terminación** obligatorio en la segunda; y el **invariante del acumulador**. Los datos entrelazados de la Parte IV del libro (árbol y bosque) sirven para la sección 4.4.
- **Parte II.** Los capítulos 35–36 de la 1.ª edición ("Designing Functions with Memory") dan una receta para diseñar con estado, útil cuando *Simply Scheme* presenta los efectos.
- **Parte III.** El artículo de JFP sirve como lectura docente sobre las debilidades de SICP.
- **Qué no tomar.** Ni los programas *world* ni el lenguaje: Racket con `#lang` confundiría una Parte I en R5RS.

### 3. The Little Schemer: diez mandamientos y ejercicios de pregunta y respuesta

**Importancia.** Es el libro de Scheme más conocido entre quienes aprenden por su cuenta. El apunte del MIT lo describe como "an elementary Scheme tutorial in dialog form" ([MIT 6.844](https://courses.csail.mit.edu/6.844/spring05-6844/handouts/scheme-refs.shtml)). TSPL4 manda a los recién llegados a leerlo ([prefacio de TSPL4](https://www.scheme.com/tspl4/preface.html)). Las reseñas elogian cómo enseña recursión, pero advierten que "may not be the best book for beginners" ([inventwithpython](https://inventwithpython.com/blog/book-review-the-little-schemer.html)). Que se use más como complemento que como texto principal es **[sin verificar]**.

**Enfoque y orden.** Todo el libro es un diálogo de preguntas y respuestas. Las reglas de diseño están condensadas en los **Diez Mandamientos** ([resumen de q3yi](https://q3yi.github.io/2024/The-Little-Schemer---Ten-Commandments)). El primero dice qué preguntar al recurrir: para una lista de átomos, `null?` y `else`; para un número, `zero?` y `else`; para una lista de S-expresiones, `null?`, `atom?` del `car` y `else`. El tercero dice que, al construir una lista, se describe el primer elemento típico y se lo agrega con `cons` a la recursión natural. El cuarto pide cambiar al menos un argumento hacia la terminación, y el quinto elegir el valor base según la operación: 0, 1 o `()`. A los mandamientos se suman las **Cinco Leyes** de `car`, `cdr`, `cons`, `null?` y `eq?` ([notabug](https://notabug.org/ZelphirKaltstahl/the-little-schemer/src/master/the-ten-commandments.org)). El orden de capítulos, comprobado en la copia local (`libros/friedman-felleisen-little-schemer/`, © 1996), es: listas de átomos (caps. 1–3), números (4), recursión profunda con funciones `*` (5), representaciones de expresiones aritméticas (6), conjuntos y relaciones (7), orden superior, currificación y **colectores** del tipo `multirember&co` (8), funciones parciales y combinador Y (9), y un intérprete (10). No hay `set!` ni `letcc` en todo el libro: los dos aparecen recién en *The Seasoned Schemer*. El inventario completo está en `plan/banco-de-ejercicios/little-schemer.md`.

**Ejercicios.** No hay ejercicios separados: el diálogo *es* la práctica, con 1166 micropreguntas graduadas en los diez capítulos, contadas en la copia local. Hay repositorios comunitarios con el código ([Lyruse](https://github.com/Lyruse/the-little-schemer)).

**Dialecto y portabilidad.** El núcleo es mínimo: el lector define `atom?`, `add1` y `sub1`, y el resto corre en cualquier R5RS. El `atom?` del libro excluye `'()`, a diferencia del `atomo?` del curso, y el libro usa `eq?` con números: el inventario anota cada adaptación. Es el material más portable para la Parte I.

**Disponibilidad y licencia.** Es un libro con derechos de autor de MIT Press, y no es gratuito ([books.scheme.org](https://books.scheme.org/)). La copia en PDF que circula en archive.org no está autorizada y **no se enlaza**. No hay edición castellana conocida.

**Qué tomar**

- **Parte I.** Del libro se toman el **formato** y las **reglas**, no el texto. Las secciones se abren con series de preguntas "¿Cuál es el valor de…?" escritas desde cero. Los mandamientos, reformulados en castellano con redacción propia, sirven como pauta de corrección de las semanas 3–5. Las Cinco Leyes encajan en la sección 3.1, que ya pide "explorar sus leyes". Las funciones de los capítulos 2–7 (quitar un elemento, insertar a la derecha, sustituir, contar ocurrencias y sus versiones profundas con `*`) son ejercicios ideales con nombres en castellano.
- **Parte IV.** Los colectores del cap. 8 son la entrada más suave a CPS. El combinador Y y el intérprete del cierre del libro dan profundidad.

### 4. TSPL4: referencia y banco de ejercicios con respuestas

**Importancia.** El catálogo comunitario lo describe como "comprehensive reference and learning source" ([erkin.party](https://erkin.party/scheme/bibliography/)), y la 2.ª, 3.ª y 4.ª ediciones se leen gratis en la web ([books.scheme.org](https://books.scheme.org/)). No se encontró ningún programa de curso que lo adopte como texto principal.

**Enfoque y orden.** Se presenta como introducción al lenguaje, "but not an introduction to programming in general" ([prefacio](https://www.scheme.com/tspl4/preface.html)). El cap. 2 recorre expresiones, `let`, `lambda`, condicionales, recursión simple y asignación (2.9). El cap. 3 trata extensión sintáctica, más recursión, **continuaciones (3.3)**, **CPS (3.4)**, definiciones internas y bibliotecas. El cap. 5 cubre las operaciones de control, `call/cc` incluida (5.6). El cap. 8 trata `syntax-rules` y `syntax-case`, y el cap. 12 trae ejemplos extendidos: intérprete metacircular (12.7), **unificación (12.10)** y **motores (12.11)** ([índice de TSPL4](https://www.scheme.com/tspl4/)).

**Ejercicios.** Cada sección del cap. 2 termina con ejercicios, y el cap. 3 tiene **26**. Hay "Answers to Selected Exercises" al final del libro ([prefacio](https://www.scheme.com/tspl4/preface.html), [cap. 3](https://www.scheme.com/tspl4/further.html)). Los de 3.3 piden, por ejemplo, una secuencia infinita con `call/cc`, sin recursión ni asignación, y reescribir `product` sin `call/cc` sin perder la salida temprana. Otros extienden un sistema de procesos livianos (`lwp`). Los de 3.4 piden recíprocos con continuaciones de éxito y de fracaso, y `reciprocals` en CPS sin `call/cc`. El libro afirma que todo programa con `call/cc` se puede reescribir en CPS sin usarlo ([cap. 3](https://www.scheme.com/tspl4/further.html)).

**Dialecto y portabilidad.** Usa R6RS ([prefacio](https://www.scheme.com/tspl4/preface.html)). El cap. 2 y las secciones 3.1–3.5 se portan casi sin cambios a R5RS o R7RS. Las bibliotecas R6RS, `syntax-case`, los registros R6RS y los capítulos 10–11 hay que adaptarlos o saltearlos. La 3.ª edición, anterior a R6RS, sería la alineada con R5RS **[sin verificar]**.

**Disponibilidad y licencia.** La versión en línea está "Electronically reproduced by permission", © 2009 MIT Press, sin licencia abierta ([TSPL4](https://www.scheme.com/tspl4/)). Se enlaza y no se copia.

**Qué tomar**

- **Parte I.** Las secciones 2.1–2.8 (no la 2.9, que trata la asignación) funcionan como banco de práctica opcional, enlazado, con respuestas seleccionadas en el propio libro.
- **Parte II.** La sección 5.5 (*Mapping and Folding*) sirve de referencia de orden superior.
- **Parte III.** La sección 12.7 ofrece un segundo intérprete metacircular para comparar con SICP 4.1.
- **Parte IV.** Las secciones 3.3 y 3.4, con sus 8 ejercicios, forman la lectura central sobre `call/cc` y CPS. La 5.6 es la referencia, junto con R7RS §6.10 para `dynamic-wind`. La 12.10 da la unificación para el Prolog, la 12.11 los motores, y la 3.1 y el cap. 8 sirven para las macros con `syntax-rules`.

### 5. Simply Scheme: la Parte II, con orden superior antes que recursión

**Importancia.** El apunte del MIT lo presenta como "designed as a prequel to SICP" ([MIT 6.844](https://courses.csail.mit.edu/6.844/spring05-6844/handouts/scheme-refs.shtml)). Fue el texto de Berkeley CS3, en su 2.ª edición (MIT Press, 1999) ([CS3 Su06](https://inst.eecs.berkeley.edu/~cs3/su06/geninfo.html)).

**Enfoque y orden.** Presenta las funciones de orden superior (`every`, `keep`, `accumulate`) **antes** que la recursión explícita **[sin verificar en el texto]**. Es el orden inverso al de HtDP, *The Little Schemer*, *Concrete Abstractions* y MacLennan, y en un curso que ya recorrió la recursión primero, este orden repasa la Parte I desde otro ángulo. El plan ya ubica los proyectos del libro y su Parte VI, la de los efectos.

**Ejercicios.** Hay soluciones públicas, liberadas al dominio público ([buntine/Simply-Scheme-Exercises](https://github.com/buntine/Simply-Scheme-Exercises)). Por eso, lo que se evalúa necesita variantes propias.

**Dialecto y portabilidad.** Es R5RS más la biblioteca de palabras y oraciones, que el plan prevé precargar.

**Disponibilidad y licencia.** El texto completo está gratis en el sitio de Brian Harvey ([ss.pdf](https://people.eecs.berkeley.edu/~bh/ss.pdf)). La licencia no se verificó: se enlaza y no se copia.

**Qué tomar**

- **Parte II.** Es el texto. Cuando el libro llega a la recursión explícita, los ejercicios remiten a los mandamientos y a la receta de la Parte I. Los proyectos sirven como práctica integradora.

### 6. EOPL: el camino canónico de CPS a trampolines

**Importancia.** Es el texto de la tradición de lenguajes de programación de Indiana **[sin verificar el alcance de su adopción]**. Hoy C311 asigna EOPL 3e, caps. 6.1–6.3, en su unidad "Intro to continuations and CPS" ([cronograma C311](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html)). Mitchell Wand mantiene el código en GitHub; la última modificación es de 2024 ([eopl3.com](https://www.eopl3.com/), [mwand/eopl3](https://github.com/mwand/eopl3)).

**Enfoque y orden.** Todo este párrafo es **[sin verificar]**. El libro empieza con conjuntos inductivos y abstracción de datos (`define-datatype`, `cases`, caps. 1–2) y sigue con intérpretes LET, PROC y LETREC con entornos (cap. 3) y con estado (cap. 4). El cap. 5 trata los intérpretes en CPS: continuaciones como datos (5.1), un intérprete trampolinado (5.2), un intérprete imperativo o registrado (5.3), excepciones e hilos. El cap. 6 trata la transformación CPS de programas. El trampolín aparece para evitar que la pila crezca cuando el anfitrión no tiene llamadas de cola propias.

**Ejercicios.** Son varios cientos, con estrellas de dificultad, sin solucionario oficial y con repositorios comunitarios **[sin verificar]**. Las tareas de C311 son semanales y se corrigen automáticamente, y "exams focus largely on the material covered in homework assignments" ([políticas de C311](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/course-policies.html)). No hay un repositorio público de esas tareas.

**Dialecto y portabilidad.** El código corre "right out of the box on Racket version 5.3.6" ([eopl3.com](https://www.eopl3.com/)). Para pasarlo a R7RS hay que reemplazar `define-datatype` por listas etiquetadas o `define-record-type`, y el generador de analizadores SLLGEN por análisis directo de S-expresiones. Las *ideas* del cap. 5 no piden nada al anfitrión más allá de las llamadas de cola.

**Disponibilidad y licencia.** El libro es pago y el código es público.

**Qué tomar**

- **Parte III.** El cap. 3 es opcional, como segunda mirada al modelo de entornos.
- **Parte IV.** La progresión del cap. 5 es la columna vertebral de las unidades de CPS, intérprete en CPS, trampolines y registración. Los ejercicios se escriben de nuevo sobre el evaluador de la Parte III, no sobre el código Racket.

### 7. Teach Yourself Scheme in Fixnum Days: arranque rápido y control con `call/cc`

**Importancia.** Figura en el catálogo de schemers.org ([Documents](https://conservatory.scheme.org/schemers/Documents/)) y en las listas de lectura que lo usan para implementar vuelta atrás con continuaciones ([espejo Folkwang](https://icem-www.folkwang-uni.de/~finnendahl/cm_kurse/doc/t-y-scheme/t-y-scheme.html)). El catálogo comunitario lo clasifica como "any R5RS Scheme" ([erkin.party](https://erkin.party/scheme/bibliography/)).

**Enfoque y orden.** El índice va así: 1 Enter Scheme; 2 Data types; 3 Forms; 4 Conditionals; 5 Lexical variables; 6 Recursion; 7 I/O; 8 Macros; 9 Structures; 10 Alists and tables; 11 System interface; 12 Objects and classes; **13 Jumps; 14 Nondeterminism; 15 Engines**; 16–17 guiones de shell y CGI; apéndices ([espejo de Ted Neward](https://research.tedneward.com/languages/scheme/teach-yourself-scheme-in-fixnum-days.html)). El cap. 14 describe `amb`, lo implementa con `call/cc` y lo aplica a acertijos: el de los kalotanos y el coloreo de mapas. El cap. 15 construye motores con un reloj.

**Hallazgo para el plan.** **El cap. 8 define las macros con `define-macro`, no con `syntax-rules`** ([espejo de Ted Neward](https://research.tedneward.com/languages/scheme/teach-yourself-scheme-in-fixnum-days.html)). `define-macro` no es R5RS ni R7RS y **no es higiénica**: el curso no la usa ni toma el cap. 8. Las macros se enseñan solo con mecanismos higiénicos (`syntax-rules`, y `syntax-case` si hace falta), a partir de TSPL4 3.1 y cap. 8, R7RS-small §4.3 y PLAI 3.ª ed.

**Ejercicios.** Casi no hay ejercicios formales. Los acertijos del cap. 14 se convierten en ejercicios directamente.

**Dialecto y portabilidad.** Es R5RS, salvo `define-macro`, `fluid-let` y la E/S, que el plan ya excluye de la Parte I. El `amb` del cap. 14 invoca una continuación después de que el `call/cc` original ya retornó, así que **exige `call/cc` reentrante**. Los motores del cap. 15 piden además una interrupción por reloj, que no es estándar.

**Disponibilidad y licencia.** El texto es © Dorai Sitaram, 1998–2004, y se lee gratis en espejos. Su archivo `COPYING` ([repositorio del autor](https://github.com/ds26gte/tyscheme)) permite distribuirlo y usarlo para cualquier fin siempre que se incluya el aviso de derechos de autor. Hay espejos, como el [de Ted Neward](https://research.tedneward.com/languages/scheme/teach-yourself-scheme-in-fixnum-days.html). El plan usa una adaptación castellana (`programacion-drracket`) que no trae archivo de licencia ni el aviso de Sitaram: conviene agregárselo.

**Qué tomar**

- **Parte I.** El ritmo de la semana 1, como ya decide el plan.
- **Parte IV.** El cap. 13 para las salidas tempranas y el cap. 14 para `amb` y sus acertijos, con `amb` reescrito con `syntax-rules` (el libro lo define con `define-macro`). Del cap. 15 se toma solo la idea de motor, implementada con "combustible" en un trampolín en lugar del reloj.

### 8. The Seasoned Schemer: `letcc` antes que `call/cc`

**Importancia.** Es el segundo libro de la serie *Little*, de 1995 según schemers.org ([Documents](https://conservatory.scheme.org/schemers/Documents/)), y el primer contacto habitual con `letcc` **[sin verificar]**.

**Enfoque, ejercicios y portabilidad.** Todo este párrafo es **[sin verificar]**. Usa el mismo diálogo de pregunta y respuesta y presupone *The Little Schemer*. El cap. 13 usa `letcc` para escapar de una recursión, un uso que funciona con continuaciones de solo escape. El cap. 19 usa continuaciones reentrantes en recorridos tipo generador, y para eso **necesita `call/cc` completo**. Los caps. 15–18 introducen `set!`. `letcc` se define con una macro `syntax-rules` de una línea sobre `call/cc`.

**Disponibilidad.** El libro es pago.

**Qué tomar**

- **Parte IV.** El formato de pregunta y respuesta para presentar `call/cc` en dos tiempos: primero escapes (cap. 13) y después reentrada (cap. 19). Se toma el formato y no el texto.

### 9. The Reasoned Schemer (2.ª ed.): microKanren como "Prolog en Scheme"

**Importancia.** La 2.ª edición salió en MIT Press en 2018, con 206 páginas ([MIT Press Bookstore](https://mitpressbookstore.mit.edu/book/9780262535519), [minikanren.org](https://minikanren.org/)). La comunidad sigue activa: hay una entrada de febrero de 2026 sobre pruebas de microKanren en Scheme ([Nocentini](https://massimo-nocentini.github.io/post/2026-02-05-scm-testsuite-microkanren-suite/)). C311 tiene una tarea de "Functionalized miniKanren" ([tarea de miniKanren](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2)).

**Enfoque y orden.** El libro trabaja en dos capas: microKanren, explicado en el cap. 10, y la superficie miniKanren hecha con macros en el apéndice A ([código del libro](https://github.com/webyrd/CodeFromTheReasonedSchemer2ndEd)). Los caps. 7–8 tratan relaciones aritméticas. Según el coautor Byrd, la 2.ª edición tiene un solo `==`, con verificación de ocurrencia, y un `conde` mejorado. La implementación se simplificó porque las macros de la 1.ª edición "confused most readers" ([lista miniKanren](https://groups.google.com/g/minikanren/c/fMKSBmOm_XM)).

**Ejercicios y portabilidad.** Igual que en los demás libros de la serie, el diálogo hace de ejercicio. El núcleo de microKanren solo usa `define`, `lambda`, pares, listas de asociación y *thunks*: es portable a R5RS o R7RS y **no necesita `call/cc`**. La capa miniKanren solo pide `syntax-rules` (inferencia de las notas).

**Disponibilidad.** El libro es pago y el código está en GitHub. Circula un PDF completo en un repositorio universitario que no parece autorizado: **no se enlaza**.

**Qué tomar**

- **Parte IV.** El microKanren del cap. 10 como implementación de referencia del "Prolog en Scheme": `appendo` corrido hacia atrás y relaciones sobre listas. Sirve de contraste con un intérprete de cláusulas de Horn al estilo clásico y con SICP 4.4.

### 10. Concrete Abstractions: inducción e invariantes, gratis y redistribuible

**Importancia.** El apunte del MIT lo llama "an attractive alternative to SICP" ([MIT 6.844](https://courses.csail.mit.edu/6.844/spring05-6844/handouts/scheme-refs.shtml)). UMN Duluth lo usa en CS1581 ([PDF en UMN](https://www.d.umn.edu/~tcolburn/cs1581/ConcreteAbstractions.pdf)), y books.scheme.org lo lista entre los textos más nuevos ([books.scheme.org](https://books.scheme.org/)).

**Enfoque y orden.** Tiene tres partes: abstracción procedural, abstracción de datos y abstracciones del estado ([índice anotado](https://gustavus.edu/mcs/max/concrete-abstractions-annotated-toc/part-I.html)). Los primeros capítulos son: 1 Computer Science and Programming; **2 Recursion and Induction; 3 Iteration and Invariants; 4 Orders of Growth and Tree Recursion; 5 Higher-Order Procedures** ([Eyrolles](https://www.eyrolles.com/Informatique/Livre/concrete-abstraction-9780534952112/)). Los capítulos 6–14 son **[sin verificar]**: datos compuestos, listas, árboles, operaciones genéricas, implementación de lenguajes (10), la máquina SLIM (11), programación dinámica, y objetos y POO. La mutación aparece recién en la Parte III.

**Ejercicios.** Según **[sin verificar]**, cada capítulo trae ejercicios en el texto, problemas al final y una sección "Application" con un miniproyecto. Los autores publican el código, materiales manipulativos y consejos para docentes ([código](https://Gustavus.Edu/+max/concabs/code/), [materiales](https://Gustavus.Edu/+max/concabs/)). No hay solucionario público.

**Dialecto.** Es R4RS con una biblioteca de imágenes **[sin verificar]**. El núcleo es Scheme estándar.

**Disponibilidad y licencia.** Está agotado. Los PDF "may be freely copied, printed, and redistributed", siempre sin modificar y con título, autores, copyright y enlace. Se permiten extractos ([página de PDFs](https://Gustavus.Edu/+max/concrete-abstractions-pdfs/index.html), [archive.org](https://archive.org/details/ost-computer-science-concreteabstractions)).

**Qué tomar**

- **Parte I.** El cap. 2 aporta las demostraciones por inducción, que acompañan la sección 2.7 (razonamiento ecuacional) y la 3.7. El cap. 3 aporta los invariantes de iteración, que dan forma al "invariante del acumulador" de la 3.7, y el cap. 4 el orden de crecimiento y la recursión en árbol. El cap. 5 sirve de lectura paralela para la semana 5. Es el único de estos libros que se puede **alojar** en el sitio, sin modificar.
- **Parte II.** Los caps. 6–9 como lectura paralela opcional.
- **Parte III.** Los caps. 10–11, junto a SICP cap. 4, y los caps. 13–14 junto a SICP cap. 3 **[sin verificar la numeración]**.

### 11. Scheme and the Art of Programming: la lectura de continuaciones de C311

**Importancia.** El apunte del MIT dice que tiene un nivel "comparable to SICP" y que "does cover control abstractions such as continuations" ([MIT 6.844](https://courses.csail.mit.edu/6.844/spring05-6844/handouts/scheme-refs.shtml)). C311 asigna hoy sus **caps. 16–17** en la unidad de continuaciones y CPS ([cronograma C311](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html)).

**Enfoque.** Desarrolla la programación desde "recursion, iteration, state, and control" ([York](https://www-users.york.ac.uk/~ss44/books/pages/s/GeorgeSpringer.htm)). El orden (recursión, orden superior, estado, control) y su uso como texto de Indiana antes de HtDP son **[sin verificar]**.

**Dialecto y disponibilidad.** Es anterior a R4RS. Hay un PDF en un directorio de curso de la Universidad de Nuevo México, pero no consta que esté autorizado: se cita la referencia bibliográfica y no se enlaza el PDF hasta confirmarlo.

**Qué tomar**

- **Parte IV.** Los caps. 16–17 como lectura docente para preparar la unidad de CPS, siguiendo a C311.

### 12. PLAI: dónde van las macros

**Importancia.** La 3.ª edición salió en diciembre de 2022, y la última versión es la 3.2.5, de julio de 2025 ([plai.org](https://plai.org/)). La 2.ª edición fue el libro de Brown CS173 ([CS173 2012](http://cs.brown.edu/courses/cs173/2012/book/)). Apunta a "the other 90%" de los estudiantes de lenguajes ([PLAI 3.2.5](https://plai.org/3/5/plai-v325.pdf)).

**Enfoque y orden.** Se organiza alrededor de SMoL (un modelo estándar de lenguajes) y de un plan de implementación basado en AST. Su índice pasa de la evaluación (simulación a mano, sustitución, AST, análisis de S-expresiones, ámbito estático, clausuras) al **azúcar sintáctico** (desazucarado, macros por ejemplo, captura de nombres, higiene). Después vienen objetos y tipos, y por último los "modelos no estándar": relaciones (con una visualización de la ejecución de Prolog), generadores, pereza, control en la web y reactividad ([PLAI 3.2.5](https://plai.org/3/5/plai-v325.pdf)).

**Ejercicios.** Usa un tutor automático de SMoL, "mystery languages", la máquina nocional Stacker y tareas de análisis ([prefacio](https://plai.org/3/5/plai-v325.pdf)).

**Dialecto.** `#lang plait` y `#lang racket`: se toman las ideas, no el código.

**Licencia.** CC BY-NC-SA 4.0, gratuito ([plai.org](https://plai.org/)).

**Qué tomar**

- **Parte I.** La simulación a mano y la sustitución, como apoyo a la sección 2.6.
- **Parte III.** El análisis de S-expresiones y el ámbito estático frente al dinámico.
- **Parte IV.** El argumento para ubicar las **macros como desazucarado justo después del intérprete**, es decir al cierre de la Parte III o al comienzo de la IV. También el capítulo de generadores. Al ser NC-SA, se puede adaptar en un curso sin fines de lucro, con atribución y la misma licencia.

### 13. Software Design for Flexibility: la continuación de SICP, para enriquecer

**Importancia.** Lo publicó MIT Press el 9 de marzo de 2021: 448 páginas, prólogo de Guy Steele ([Penguin Random House](https://www.penguinrandomhouse.com/books/669475/software-design-for-flexibility-by-chris-hanson-and-gerald-jay-sussman/)). Sus capítulos son: 1 Flexibility in Nature and in Design; 2 Domain-Specific Languages; 3 Variations on an Arithmetic Theme; 4 Pattern Matching; 5 Evaluation; 6 Layering; 7 Propagation ([índice TIB](https://www.gbv.de/dms/tib-ub-hannover/1737272121.pdf)). El código comunitario incluye `continuations-to-amb` en el capítulo de evaluación ([zzkt/sdf](https://repo.fo.am/zzkt/sdf)), y hay soluciones comunitarias de los ejercicios ([compclub/exercises](https://github.com/compclub/exercises)).

**Contenido para la Parte IV.** Todo esto es **[sin verificar]**: el cap. 4 trata unificación, el cap. 5 trata `amb` con `call/cc` reentrante y el cap. 7 trata propagadores como alternativa a la vuelta atrás cronológica. El modelo de propagadores tiene un informe y una implementación públicos del MIT ([propagators](https://groups.csail.mit.edu/mac/users/gjs/propagators/)).

**Dialecto.** MIT/GNU Scheme, con procedimientos genéricos propios; "many of the examples will work unchanged with other implementations" ([zzkt/sdf](https://repo.fo.am/zzkt/sdf)).

**Licencia en conflicto.** Un catálogo lo da como acceso abierto ([erkin.party](https://erkin.party/scheme/bibliography/)) y otro como no gratuito ([books.scheme.org](https://books.scheme.org/)). El PDF completo que circula en un sitio personal no se enlaza.

**Qué tomar**

- **Parte IV.** Solo como enriquecimiento opcional: unificación y propagadores, "más allá de la vuelta atrás cronológica". Se toman las ideas y no el código, por el costo de portarlo.

### 14. MacLennan, Functional Programming: Practice and Theory: el enfoque inductivo de la Parte I

**Importancia.** La investigación no encontró datos de adopción ni de catálogo. Su lugar en el curso viene del plan: lo concreto antes que lo abstracto, y las funciones de primer orden antes que las de orden superior ([plan/parte-1.md](parte-1.md)). Editorial y año (Addison-Wesley, 1990) son **[sin verificar]**.

**Enfoque y orden según el plan.** El cap. 1 trata transparencia referencial, sustitución y razonamiento ecuacional. Los caps. 2–4 tratan tipos, secuencias, conjuntos y funciones finitas. El cap. 5 trata registros, variantes, árboles y expresiones, y la 5.10 la unificación, que el plan reserva para el Prolog. El cap. 6 trata funcionales y el cap. 7 estructuras infinitas. El libro usa notación matemática, y el apéndice C da la correspondencia con Lisp ([plan/README.md](README.md)).

**Coincidencia con la investigación.** El orden de MacLennan (recursión estructural primero, orden superior después) es el mismo que siguen HtDP, *The Little Schemer* y *Concrete Abstractions*. También coincide con la literatura sobre concepciones erróneas de la recursión ("recursión como bucle", flujo hacia atrás, recursión infinita), que recomienda trazas explícitas y recursión guiada por los datos antes que la recursión "ingeniosa" ([inventario de conceptos de recursión](https://par.nsf.gov/servlets/purl/10067509), [Kurland y Pea](https://www.academia.edu/307690/Childrens_Mental_Models_of_Recursive_LOGO_Programs), [máquinas nocionales de sustitución, Brown](https://cs.brown.edu/people/sk/Publications/Papers/Published/tfk-eval-trace-rec-subst-nm/paper.pdf)).

**Qué tomar**

- **Parte I.** Se mantiene como fuente del enfoque. Le faltan dos cosas que aportan otros libros: un formato de ejercicio sistemático (HtDP) y práctica repetitiva graduada (*The Little Schemer*).

### 15. Lisp in Small Pieces: estante docente

Según **[sin verificar]**, su cap. 3 presenta un intérprete en CPS orientado a objetos, con `catch`/`throw`, `unwind-protect` y `call/cc`, y el libro sigue con compilación a bytecode y a C. Es una monografía, no un texto de grado. Sirve al docente que prepara la Parte IV, no al estudiante.

### Otros libros: complementarios, de nicho o históricos

***Sketchy Scheme*** (Holm, 4.5.ª ed., Lulu 2011, 189 páginas) es una introducción paso a paso a la programación funcional en Scheme ([t3x.org/sketchy](https://t3x.org/sketchy/)). Incluye continuaciones explicadas informalmente y una digresión sobre cálculo lambda y el combinador Y ([t3x.org](https://t3x.org)). books.scheme.org lista la 3.ª edición como libre en la web ([books.scheme.org](https://books.scheme.org/)). Sirve como lectura extra opcional en la Parte I. El mismo autor escribió ***Logic Programming in Scheme*** (2012, R5RS), con microKanren en Scheme portable ([erkin.party](https://erkin.party/scheme/bibliography/), [t3x.org](https://t3x.org)), que es candidato secundario para el Prolog; su contenido no se verificó. ***Scheme 9 from Empty Space*** explica la implementación de un intérprete R4RS en C ([t3x.org/s9fes](https://t3x.org/s9fes/)) y queda fuera del curso.

***Introduction to Computing*** (Evans, Universidad de Virginia) es un PDF gratuito con licencia CC BY-NC-SA 3.0 US y ejercicios por capítulo ([computingbook.org](https://computingbook.org/), [ejercicios cap. 3](https://computingbook.org/exercises/chapter3.pdf)). Es reutilizable con atribución en un curso sin fines de lucro.

***PAIP*** (Norvig) y ***On Lisp*** (Graham) usan Common Lisp. El cap. 22 de *On Lisp* (`choose`/`fail`) se usa en UMBC CMSC 331 ([UMBC](https://courses.cs.umbc.edu/331/resources/lisp/onLisp/22nondeterminism.pdf)). Los capítulos de Prolog de ambos (PAIP 11–12, *On Lisp* 24) son **[sin verificar]** y sirven de modelo a reescribir en Scheme. ***Compiling with Continuations*** (Appel, SML) es solo trasfondo docente **[sin verificar]**. El artículo ***"Trampolined Style"*** (Ganz, Friedman y Wand, ICFP 1999) es la referencia de los trampolines ([researchr](https://researchr.org/publication/GanzFW99/bibtex)), aunque su texto no se leyó.

***Artificial Intelligence: A Modern Approach*** (Russell y Norvig, 4.ª ed., Pearson, 2020) no es un libro de Scheme, pero su mapa de carreteras de Rumania (cap. 3, fig. 3.1, el problema de ir de Arad a Bucarest; distancias en línea recta a Bucarest en la fig. 3.16) es el mapa del proyecto del capítulo 7, por decisión del autor (15/12/2026), con el id `AIMA-3-rumania` ([banco](banco-de-ejercicios/aima.md)). Los datos se toman de `romania_map` de aima-python, el código del libro, con licencia MIT ([aima-python](https://github.com/aimacode/aima-python), [search.py](https://github.com/aimacode/aima-python/blob/master/aima/search.py)), y cada página que los usa acredita el libro y el repositorio. Es la única excepción deliberada a escribir todo con datos nuevos: un mapa es un dato fáctico, y copiarlo deja comparar con el libro. Los kilómetros de tierra de cada ruta, que AIMA no trae, son datos del curso.

La serie *Little* reciente (*The Little Prover*, *The Little Typer* y *The Little Learner*, de 2023) usa lenguajes alojados en Racket y queda como "hacia dónde seguir" ([erkin.party](https://erkin.party/scheme/bibliography/), [The Little Learner](https://www.penguinrandomhouse.com/books/727118/the-little-learner-by-daniel-p-friedman-and-anurag-mendhekar-illustrated-by-qingqing-su-foreword-by---guy-l-steele-jr-foreword-by-peter-norvig/9780262546379/)). Los libros de Racket (*Realm of Racket*, *Beautiful Racket*, *Racket Programming the Fun Way*) enseñan `#lang racket` y no entran en un curso R5RS. Wikibooks *Scheme Programming* tiene licencia CC BY-SA, pero está "Half-finished" y sin ejercicios ([Wikibooks](https://en.wikibooks.org/wiki/Scheme_Programming)). *Essential Scheme* (Leanpub, actualizado el 21 de noviembre de 2026) tiene autoría poco clara y no menciona ejercicios ([Leanpub](https://leanpub.com/essentialscheme)): no se recomienda sin revisar una muestra.

Del período 1988–1998 quedan *Exploring Computer Science with Scheme* (Grillmeyer), *Programming and Meta-Programming in Scheme* (Pearce), *Programming in Scheme* (Eisenberg), *An Introduction to Scheme* (Smith), *The Schemer's Guide* y *The Schematics of Computation*. Ninguno muestra adopción en la década de 2020 ni aporta ejercicios que HtDP y *Concrete Abstractions* no cubran mejor ([schemers.org](https://conservatory.scheme.org/schemers/Documents/)). La única excepción es el tema de metaprogramación de Pearce, que podría inspirar un ejercicio. Entre 2015 y 2026 no apareció ningún libro de texto introductorio de Scheme R7RS para adoptar ([erkin.party](https://erkin.party/scheme/bibliography/)). Eso respalda la decisión de construir un banco de ejercicios propio.

## Recomendaciones por parte del curso

### Parte I: receta de diseño, ejercicios de preguntas e inducción, sin tocar el temario

El temario de `plan/parte-1.md` no necesita cambios de fondo: su orden coincide con el de HtDP, *The Little Schemer*, *Concrete Abstractions* y la investigación sobre recursión. Los cambios recomendados están en el **formato de los ejercicios** y en **tres ideas que faltan**: plantilla derivada de los datos, argumento de terminación e invariante del acumulador.

**1. Adoptar la receta de diseño de HtDP, adaptada a R5RS, como formato de todo enunciado.** La sección 2.8 ya pide firma, propósito y ejemplos. Se propone llevarla a seis pasos con nombres castellanos: *definición de datos*, *firma*, *propósito*, *ejemplos*, *plantilla*, *definición* y *pruebas* (firma y propósito pueden ir en un paso). Hay precedente en el resumen castellano de Tanter ([PLEIAD](https://pleiad.cl/_media/teaching/como_disenar_programas.pdf)) y en una tesis de la UNAM sobre recetas de diseño ([UNAM](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000750979/3/0750979.pdf)). Los ejemplos van como comentarios `E ⇒ v` y Verificar los ejecuta: cumplen el papel de `check-expect` sin salir de R5RS. Se recomienda además que cada ejercicio ★ pida **ejemplos escritos por el estudiante**, que Verificar corre junto a las pruebas ocultas. La investigación sobre trazas indica que escribir código no basta para revelar concepciones erróneas.

**2. Agregar ejercicios "¿Cuál es el valor de…?" al estilo de *The Little Schemer*.** Cada sección de las semanas 1–4 se abre con 10 a 20 preguntas cortas, escritas desde cero en castellano, que el estudiante responde antes de pulsar Ejecutar. Es práctica de predicción barata y autocorregible. Los mandamientos, reformulados como "Reglas de la recursión" con redacción propia y sin numeración calcada, se vuelven la pauta de corrección del proyecto integrador.

**3. Cambios por sección.**

| Sección del plan | Cambio o agregado | Fuente de la idea |
|---|---|---|
| 1.1–1.8 | Preguntas de predicción al abrir cada sección; banco opcional enlazado a TSPL4 2.1–2.8 | *The Little Schemer*; TSPL4 |
| 2.6 Sustitución | Ejercicios "predecir la traza" como tipo propio, además de "predecir el valor" | PLAI (simulación a mano); máquinas nocionales de Brown |
| 2.6 / P32 (MCD) | Primer caso de **recursión generativa**: nombrarla y exigir un argumento de terminación | HtDP 2e, Parte V |
| 2.7 Razonamiento ecuacional | Una demostración por inducción sobre naturales (p. ej., suma-hasta) | *Concrete Abstractions*, cap. 2 |
| 2.8 Contratos | Receta completa de seis pasos; "definición de datos" como paso explícito | HtDP 2e, prefacio |
| 3.1 Listas | "Las leyes de `car`, `cdr`, `cons`, `null?` y `eq?`" como actividad de preguntas | *The Little Schemer*, Cinco Leyes |
| 3.2–3.5 | Plantilla de lista derivada de la definición de datos; ejercicios de quitar, insertar, sustituir y contar con nombres castellanos | HtDP 2e, Parte II; *The Little Schemer*, caps. 2–3 |
| 3.7 Rendimiento | **Invariante del acumulador** escrito como comentario obligatorio; orden de crecimiento | *Concrete Abstractions*, caps. 3–4; HtDP 2e, Parte VI |
| 3.8–3.9 Conjuntos y funciones finitas | Ejercicios de conjuntos y relaciones en formato de preguntas | *The Little Schemer*, cap. 7 **[sin verificar el número]** |
| 4.4 Árboles n-arios | Definiciones de datos mutuamente recursivas (árbol/bosque) y dos plantillas que se llaman entre sí | HtDP 2e, Parte IV ("Intertwined Data") |
| 4.5 Listas anidadas | Funciones "estrella" (recursión sobre `car` y `cdr`) con el primer mandamiento extendido | *The Little Schemer*, cap. 5 **[sin verificar]** |
| 4.6 Expresiones | Representaciones alternativas de una expresión y funciones auxiliares que las ocultan | *The Little Schemer*, cap. 6 (mandamiento 8) **[sin verificar]** |
| 4.7 Grafos | El recorrido con lista de visitados es generativo: exigir argumento de terminación; acumulador con invariante | HtDP 2e, Partes V–VI |
| 5.2 Abstracción | Abstraer *desde dos funciones ya escritas*, como receta propia: comparar, extraer la diferencia, parametrizar | HtDP 2e, Parte III; *Concrete Abstractions*, cap. 5 |
| 5.3 Currificación | Funciones que devuelven funciones especializadas (la familia `insert-g`) | *The Little Schemer*, cap. 8 **[sin verificar]** |
| 5.8 Funcionales recursivos | Un ejercicio opcional ★★★ con **colector**: una función que pasa dos resultados a una función recibida. No se lo llama CPS; se retoma en la Parte IV | *The Little Schemer*, cap. 8 |

**4. Lo que no se toma.** Quedan afuera los programas *world* y *universe* de HtDP, las Partes VII–VIII de HtDP 1e y Racket como lenguaje. Los colectores entran solo como ese único ejercicio puente; las notas discrepan sobre si conviene adelantarlos, y la decisión de compromiso es esa. La Parte I tampoco cambia de libro de texto: no hay un texto R7RS moderno mejor que la combinación del plan.

**5. Banco de ejercicios en castellano.** Las prácticas de Alicante LPP (temas 2–4 en Scheme, 12 prácticas y una guía "Buenas prácticas de programación funcional") son el banco castellano más cercano a la Parte I ([apuntes-lpp](https://domingogallardo.github.io/apuntes-lpp/)). Su licencia no consta: se usan como referencia de estilo y no se copian.

### Parte II: *Simply Scheme*, con la receta como hilo

*Simply Scheme* repasa la Parte I con orden superior primero. Hay tres recomendaciones. La primera: escribir variantes propias de los ejercicios que se evalúan, porque hay soluciones de dominio público ([buntine](https://github.com/buntine/Simply-Scheme-Exercises)). La segunda: cuando el libro llega a la recursión explícita, remitir a la receta y a las reglas de la recursión de la Parte I. La tercera: al presentar los efectos en la Parte VI del libro, tomar de HtDP 1e (caps. 35–36) la idea de *diseñar* funciones con memoria, con el efecto declarado en el contrato ([HtDP 1e](https://htdp.org/2003-09-26/Book/curriculum-Z-H-1.html)). Los caps. 6–9 de *Concrete Abstractions* quedan como lectura paralela libre. Para fijar cuántas semanas dura la Parte II (punto abierto del plan), conviene saltear los capítulos de *Simply Scheme* que repiten la recursión sobre listas ya cubierta y conservar sus proyectos.

### Parte III: SICP con apoyos, y las macros al cierre

SICP sigue siendo el texto, con la traducción `sicp-spanish` a medida que avance. Se recomienda lo siguiente:

- Mantener 4.1 y 4.1.7 como obligatorias, porque el `amb` de 4.3 se apoya en 4.1.7.
- Usar variantes propias de los ejercicios evaluados, dado el volumen de soluciones publicadas.
- Agregar en castellano el trasfondo matemático que el libro supone, siguiendo la crítica de Felleisen.
- Ofrecer TSPL4 12.7 y EOPL cap. 3 como segundas miradas al evaluador y a los entornos.
- Tomar como modelo de proyecto el intérprete de Scheme de CS61A, que estaba escrito en Python: aquí el evaluador se escribe en Scheme.

**Macros.** El plan deja abierta su ubicación. Se recomienda una unidad corta de `syntax-rules` **al cierre de la Parte III, justo después del evaluador metacircular**, con las macros presentadas como desazucarado: el evaluador ya muestra que una forma especial es una regla del evaluador, y una macro es una regla que reescribe antes de evaluar (PLAI). La unidad tiene que llegar antes del `amb`, de `letcc` y de la superficie de miniKanren, que se escriben naturalmente como macros. Las fuentes son TSPL4 3.1 y cap. 8 y R7RS, no Fixnum Days cap. 8, que usa `define-macro`.

### Parte IV: secuencia de lecturas y ejercicios

La secuencia sigue la progresión de C311: CPS, intérpretes en CPS, continuaciones como datos, trampolines y miniKanren ([C311](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html)). Se agregan `call/cc` y `amb` de Fixnum Days y SICP, y un Prolog propio. El orden pone primero todo lo que **no necesita `call/cc` del anfitrión**, así que la Parte IV entera, salvo una unidad, corre en cualquier entorno de ejecución.

| Unidad | Contenido | Lecturas (enlazadas, no copiadas) | Ejercicios tipo (redacción propia) | ¿`call/cc` reentrante? |
|---|---|---|---|---|
| 0 | Macros con `syntax-rules` (si no se dio en la Parte III) | TSPL4 3.1 y cap. 8; R7RS-small | `mi-and`, `mi-let`, `letcc` como macro, `swap` sin captura | No |
| 1 | CPS a mano: la continuación como "el resto del cálculo" | TSPL4 3.4; colectores de *The Little Schemer*; para el docente, Springer y Friedman 16–17 y EOPL 6.1–6.3 | `factorial`, `fib`, `map`, `concatenar` y recursiones en árbol en CPS; producto con salida temprana ante un 0 (TSPL4 3.3.2); retomar el colector de la sección 5.8 | No |
| 2 | Intérprete en CPS y continuaciones como datos | EOPL 5.1 **[sin verificar el número]** | Pasar el evaluador de la Parte III a CPS; luego reemplazar las continuaciones-procedimiento por registros (desfuncionalización) | No |
| 3 | Trampolines | EOPL 5.2 **[sin verificar]**; Ganz, Friedman y Wand (1999) | `par?`/`impar?` trampolinados; `fib` en CPS trampolinado; planificador por turnos de dos "hilos"; un motor con combustible en lugar del reloj de Fixnum Days cap. 15 | No |
| 4 | Registración (opcional) | EOPL 5.3 **[sin verificar]** | Llevar el intérprete trampolinado a registros y bucle: "así compila Scheme a C" | No |
| 5 | `call/cc`: primero escapes, después reentrada | TSPL4 3.3 y 5.6; Fixnum Days cap. 13; *The Seasoned Schemer* caps. 13 y 19; R7RS §6.10 (`dynamic-wind`) | Salida temprana de un recorrido; generador de hojas de un árbol; `lwp` de TSPL4 (3.3.3–3.3.5); secuencia infinita sin recursión (3.3.1) | Escapes: no. Generadores, `lwp` y 3.3.1: **sí** |
| 6 | No determinismo con `amb` | Fixnum Days cap. 14; SICP 4.3 | Kalotanos y coloreo de mapas (Fixnum Days); viviendas, mentirosos y ocho reinas (SICP 4.3); **rehacer con `amb` los L-99 P90 (ocho reinas) y P97 (sudoku)** que la Parte I resolvió como lista de éxitos | `amb` con `call/cc` (Fixnum Days): **sí**. Evaluador `amb` de SICP: no |
| 7 | Un Prolog en Scheme | MacLennan 5.10 y TSPL4 12.10 (unificación); SICP 4.4; *The Reasoned Schemer*, cap. 10 y código; *Logic Programming in Scheme* (Holm) | Unificación con prueba de ocurrencia; intérprete de cláusulas de Horn con continuaciones de éxito y fracaso; microKanren y `appendo` hacia atrás; resolver en el Prolog propio problemas P-99 ya hechos en Scheme | No |
| 8 | Enriquecimiento (opcional) | SDF caps. 4, 5 y 7; *Lisp in Small Pieces*, cap. 3 (docente) | Propagadores como alternativa a la vuelta atrás cronológica | SDF 5.4: **sí** |

Para la unidad 7 hay dos caminos. El primero, **un intérprete de cláusulas de Horn con unificación y continuaciones explícitas**, se acerca más a la sintaxis de Prolog y conecta con el curso de Prolog. El segundo, **microKanren**, es más breve, tiene comunidad activa y una tarea modelo en C311 ([tarea de miniKanren](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2)). Se recomienda el primero como proyecto y el segundo como lectura comparada, junto con SICP 4.4 (consultas sobre flujos de marcos). El intérprete de cláusulas de Horn se escribe en dos versiones (decisión del autor, 15/12/2026): primero en Scheme estándar, con las cláusulas como listas; después, una macro de lectura acepta la sintaxis de Prolog y la convierte en esas listas, que la primera versión evalúa (ver [README.md](README.md), Parte IV).

**El entorno de ejecución.** Solo las unidades 5, 6 (en su versión de Fixnum Days) y 8 exigen `call/cc` reentrante. La página de estado de Hoot declara soporte de R7RS-small, que incluye `call/cc`. También indica que Wasm 3.0 no permite capturar marcos de pila y que Hoot lo resuelve con una pila explícita propia ([Hoot, Status](https://files.spritely.institute/docs/guile-hoot/latest/Status.html)). Las pruebas de concepto de `spikes/` lo verificaron: Hoot 0.9.0 tiene `call/cc` reentrante completo y corre el `amb` (ver [comparativa-runtimes.md](comparativa-runtimes.md); la prueba `j` de `tests/hoot/runner-checklist.hoot.test.ts` lo vigila); en MiniScheme falla a través de `map`/`for-each`.

## Licencias y uso: qué se enlaza y qué se reescribe

Rigen tres reglas para todo el curso. **El texto del curso y los enunciados de los ejercicios son siempre redacción propia**, incluso cuando la fuente tiene licencia abierta. **Nunca se copia texto de un libro con derechos reservados**: ni párrafos, ni preguntas del diálogo, ni enunciados traducidos. **Nunca se enlaza un PDF no autorizado.** Cuando un ejercicio se inspira en un libro, se cita el origen ("Basado en HtDP 2e, sección …") y se cambian datos, nombres y firma, como el plan ya hace con L-99.

| Material | Licencia o situación | Enlazar | Alojar o adaptar |
|---|---|---|---|
| SICP (MIT Press, en línea) | Libre en línea; CC BY-SA 4.0 **[sin verificar]** | Sí | Según la licencia que se confirme; la traducción propia depende de ella |
| SICP, edición comparada JS | Texto CC BY-SA 4.0, código GPLv3 ([fuente](https://sicp.sourceacademy.org/)) | Sí | Adaptable con atribución y misma licencia |
| HtDP 2e | CC BY-NC-ND ([fuente](https://htdp.org/2018-01-06/Book/)) | Sí | **No** se traduce ni se adapta para redistribuir; solo ideas y ejercicios propios |
| HtDP 1e | Todos los derechos reservados, en línea con aval del editor ([fuente](https://htdp.org/2003-09-26/Book/)) | Sí | No |
| *The Little*, *Seasoned* y *Reasoned Schemer* | Derechos reservados, pagos | Ficha del editor | No; el PDF de archive.org **no se enlaza** |
| Código de *The Reasoned Schemer* | Repositorio público; licencia sin verificar ([fuente](https://github.com/webyrd/CodeFromTheReasonedSchemer2ndEd)) | Sí | Revisar la licencia antes de incluirlo |
| TSPL4 | "Reproduced by permission", sin licencia abierta ([fuente](https://www.scheme.com/tspl4/)) | Sí | No |
| Fixnum Days | © Sitaram; uso y distribución libres con el aviso de derechos de autor (`COPYING`) | Sí | Sí, con el aviso; el curso igual reescribe el texto. Agregar el aviso a la adaptación castellana |
| *Simply Scheme* | Gratis en el sitio del autor; licencia sin verificar | Sí | No |
| Soluciones de *Simply Scheme* (buntine) | Dominio público ([fuente](https://github.com/buntine/Simply-Scheme-Exercises)) | Sí | Sí, aunque conviene variantes propias para evaluar |
| *Concrete Abstractions* | Redistribuible sin modificar, con atribución; se permiten extractos ([fuente](https://Gustavus.Edu/+max/concrete-abstractions-pdfs/index.html)) | Sí | Se puede alojar el PDF íntegro; no se modifica |
| PLAI 3e | CC BY-NC-SA 4.0 ([fuente](https://plai.org/)) | Sí | Adaptable sin fines de lucro, con atribución y misma licencia |
| Evans, *Introduction to Computing* | CC BY-NC-SA 3.0 US ([fuente](https://computingbook.org/)) | Sí | Igual que PLAI |
| EOPL 3e | Libro pago; código público ([fuente](https://github.com/mwand/eopl3)) | Código, sí | Ideas, no texto |
| SDF | Licencia en conflicto | Ficha del editor | No hasta confirmar; el PDF de sitio personal **no se enlaza** |
| Springer y Friedman | Pago; PDF en UNM sin autorización constatada | Referencia bibliográfica | No |
| Wikibooks | CC BY-SA ([fuente](https://en.wikibooks.org/wiki/Scheme_Programming)) | Sí | Adaptable; el share-alike alcanza al texto que lo incorpore |
| Programming Praxis | Texto CC BY-NC-SA 3.0 US, código MIT ([fuente](https://programmingpraxis.com/about)) | Sí | Código, sí; texto, sin fines de lucro y con la misma licencia |
| L-99 | Sin licencia declarada | Sí | Enunciados propios con cita del origen (como en `l-99.md`) |
| R7RS-small | Libre en línea ([fuente](https://r7rs.org/)) | Sí | Referencia normativa |
| Apuntes de Alicante, UCO, PLEIAD, UNAM | Licencia no indicada | Sí | No hasta confirmar |

Hay una advertencia sobre la licencia del propio sitio. Si el curso incorpora texto adaptado de una fuente CC BY-SA o BY-NC-SA, el share-alike obliga a publicar ese texto con la misma licencia. Conviene elegir la licencia del sitio antes de adaptar nada. Como el texto del curso es redacción propia, la forma más simple es no incorporar texto ajeno y limitarse a enlazar.

## Recursos en castellano: una traducción en curso y apuntes universitarios

**Ningún libro clave tiene una traducción castellana publicada y accesible hoy.** La edición impresa de SICP de los años 90 es **[sin verificar]**. Hay dos traducciones comunitarias de SICP en GitHub: `jagg-ix/sicp_es` y la del autor del curso, `CesarBallardini/sicp-spanish`, que traduce `sicp.texi` en forma incremental ([jagg-ix/sicp_es](https://github.com/jagg-ix/sicp_es), [sicp-spanish](https://github.hscsec.cn/CesarBallardini/sicp-spanish)). Conviene comparar las dos y evaluar si vale la pena unificarlas. En 2010 se informó en la lista de PLT que Juan Carreón (UNAM) había traducido HtDP completo, pero no se encontró la traducción, y en 2013 alguien preguntaba todavía si existía ([lista PLT 2010](https://lists.racket-lang.org/users/archive/2010-April/039224.html), [lista Racket 2013](https://lists.racket-lang.org/users/archive/2013-May/058020.html)). No se encontraron traducciones de *The Little Schemer*, *Simply Scheme* ni Fixnum Days, salvo la adaptación de Fixnum Days que el plan ya usa.

Los apuntes universitarios aportan más:

- **Universidad de Alicante, Lenguajes y Paradigmas de Programación.** Es la referencia más cercana a la Parte I: programación funcional, procedimientos recursivos y estructuras recursivas en Scheme, 12 prácticas y una guía de buenas prácticas, publicada con MkDocs ([apuntes-lpp](https://domingogallardo.github.io/apuntes-lpp/), [GitHub](https://github.com/domingogallardo/apuntes-lpp)). Su versión de 2006 trata macros (tema 7) y el modelo de entornos (tema 9) ([tema 7](https://rua.ua.es/dspace/bitstream/10045/4038/1/tema07.pdf), [tema 9](https://rua.ua.es/dspace/bitstream/10045/4040/1/tema09.pdf)). Es un antecedente para ubicar las macros.
- **Universidad de Córdoba (España), Programación Declarativa.** Scheme primero y después Prolog, con diapositivas de 2013 a 2022 ([UCO, tema 1](https://uco.es/users/ma1fegan/2018-2019/pd/temas/Tema-1/PD-Tema-1-castellano.pdf)). Es el mismo puente que propone la Parte IV hacia el curso de Prolog.
- **Universidad de Chile (PLEIAD, Éric Tanter).** Apuntes de Scheme y el resumen "Cómo diseñar programas", con terminología castellana para la receta ([apuntes](https://pleiad.cl/_media/teaching/cc4101/apuntes_scheme.pdf), [resumen](https://pleiad.cl/_media/teaching/como_disenar_programas.pdf)).
- **UNAM.** Un manual de prácticas con DrRacket y la tesis sobre recetas de diseño ([manual](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000836897/3/0836897.pdf), [tesis](https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000750979/3/0750979.pdf)).
- **Otros.** *Programando con Racket 5* de la UCA de El Salvador ([academia.edu](https://www.academia.edu/44489383/Programando_con_Racket_5)); material del TEC de Costa Rica ([CE3104](https://github.com/ce-box/CE3104-Scheme-Language)); apuntes de la Universidad Michoacana ([tema 2](https://lc.fie.umich.mx/~moises/apuntes/Paradigmas_de_Programaci%c3%b3n/P_Funcional/tema2.pdf)); una tesis de La Laguna sobre un intérprete de Scheme en Haskell ([ULL](https://riull.ull.es/xmlui/bitstream/handle/915/1388/Construccion%20de%20un%20Compilador%20y%20un%20Interprete%20de%20Scheme%20usando%20Haskell.pdf?sequence=1)); y la entrada de EcuRed ([EcuRed](https://www.ecured.cu/Scheme)).
- **Argentina.** Hay un artículo en SEDICI (UNLP) sobre enseñanza de programación funcional, de autores de UNQ, UTN y UNSAM, que no confirma el lenguaje ([SEDICI](https://sedici.unlp.edu.ar/bitstream/handle/10915/58623/Documento_completo.pdf?sequence=1)). No se encontraron cursos actuales de Scheme en la UBA ni en la UNLP.

Para un curso argentino, el resultado tiene dos lecturas. No hay competencia directa, y el curso llena un hueco real. A la vez, todo el material de estudio en castellano tiene que salir del propio curso, con la traducción de SICP como única excepción en marcha.

## Conclusión

Comparar estos libros cambia la pregunta de partida. Ninguno es un texto que la Parte I deba sumar. Cada uno resuelve un problema puntual de diseño de ejercicios: HtDP resuelve *cómo se enuncia* un ejercicio, *The Little Schemer* resuelve *cómo se practica* en volumen, *Concrete Abstractions* resuelve *cómo se justifica* que una recursión es correcta, y C311 resuelve *en qué orden* se enseña el control. Las cuatro respuestas son compatibles con el enfoque de MacLennan, y ninguna obliga a salir de R5RS. Lo que el curso no puede tomar de ellos es el texto: las licencias de los libros mejor diseñados (ND, derechos reservados) empujan hacia la redacción propia, que el plan ya asume.

El hallazgo con consecuencias más inmediatas es técnico. La dependencia de `call/cc` reentrante se concentra en tres fuentes (Fixnum Days 14–15, *The Seasoned Schemer* 19 y TSPL4 3.3), y la ruta de Indiana y SICP 4.3 la evita por completo. Si la Parte IV se ordena así, la elección del entorno de ejecución deja de bloquear el diseño del curso: un entorno sin continuaciones reentrantes pierde una unidad, no la Parte IV. Además, el plan cita a Fixnum Days cap. 8 para `syntax-rules`, pero ese capítulo usa `define-macro`, así que la unidad de macros necesita otra fuente.

## Fuentes

Todas las direcciones se citan en el cuerpo del informe, en orden de primera aparición.

- <https://cs61a.org/fa26/>
- <https://inst.eecs.berkeley.edu/~cs61a/sp23/proj/scheme/>
- <https://www.khoury.northeastern.edu/current-undergraduate-students/introductory-computing-courses-at-khoury-college>
- <https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html>
- <https://courses.csail.mit.edu/6.844/spring05-6844/handouts/scheme-refs.shtml>
- <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/adopt-list.html>
- <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/psets/index.html>
- <https://web.mit.edu/6.001/6.037/sicp.pdf>
- <https://inst.eecs.berkeley.edu/~cs61a/fa21/proj/scheme>
- <https://sicp.sourceacademy.org/>
- <https://cs.brown.edu/people/sk/Publications/Papers/Published/fffk-htdp-vs-sicp-journal/>
- <https://mitp-content-server.mit.edu/books/content/sectbyfn/books_pres_0/6515/sicp.zip/full-text/book/book-Z-H-28.html>
- <https://github.com/zv/SICP-guile>
- <https://gwern.net/doc/www/web.archive.org/867f2770643e8e8551467cae80958d8c2fae1ae2.html>
- <https://evarga.gitbooks.io/solutions-guide-for-the-sicp-book/content/chapter1.html>
- <https://github.com/deanwampler/SICPExerciseSolutions>
- <https://files.spritely.institute/docs/guile-hoot/0.7.0/Status.html>
- <https://htdp.org/2018-01-06/Book/part_preface.html>
- <https://course.khoury.northeastern.edu/cs2500f21/syllabus.html>
- <https://pages.github.khoury.northeastern.edu/2500/2024F/>
- <https://legacy.cs.indiana.edu/~dgerman/c211-for-the-impatient/evening-star.pdf>
- <https://dx.doi.org/10.1017/S0956796804005076>
- <https://htdp.org/2003-09-26/Book/curriculum-Z-H-1.html>
- <https://docs.racket-lang.org/htdp-langs/>
- <https://htdp.org/2003-09-26//Solutions/contents.html>
- <https://htdp.org/2018-01-06/Book/>
- <https://htdp.org/2003-09-26/Book/>
- <https://www.scheme.com/tspl4/preface.html>
- <https://inventwithpython.com/blog/book-review-the-little-schemer.html>
- <https://q3yi.github.io/2024/The-Little-Schemer---Ten-Commandments>
- <https://notabug.org/ZelphirKaltstahl/the-little-schemer/src/master/the-ten-commandments.org>
- <https://github.com/Lyruse/the-little-schemer>
- <https://books.scheme.org/>
- <https://erkin.party/scheme/bibliography/>
- <https://www.scheme.com/tspl4/>
- <https://www.scheme.com/tspl4/further.html>
- <https://inst.eecs.berkeley.edu/~cs3/su06/geninfo.html>
- <https://github.com/buntine/Simply-Scheme-Exercises>
- <https://people.eecs.berkeley.edu/~bh/ss.pdf>
- <https://www.eopl3.com/>
- <https://github.com/mwand/eopl3>
- <https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/course-policies.html>
- <https://conservatory.scheme.org/schemers/Documents/>
- <https://icem-www.folkwang-uni.de/~finnendahl/cm_kurse/doc/t-y-scheme/t-y-scheme.html>
- <https://research.tedneward.com/languages/scheme/teach-yourself-scheme-in-fixnum-days.html>
- <https://mitpressbookstore.mit.edu/book/9780262535519>
- <https://minikanren.org/>
- <https://massimo-nocentini.github.io/post/2026-02-05-scm-testsuite-microkanren-suite/>
- <https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2> (captura de 2022; el sitio actual responde 404)
- <https://github.com/webyrd/CodeFromTheReasonedSchemer2ndEd>
- <https://groups.google.com/g/minikanren/c/fMKSBmOm_XM>
- <https://www.d.umn.edu/~tcolburn/cs1581/ConcreteAbstractions.pdf>
- <https://gustavus.edu/mcs/max/concrete-abstractions-annotated-toc/part-I.html>
- <https://www.eyrolles.com/Informatique/Livre/concrete-abstraction-9780534952112/>
- <https://Gustavus.Edu/+max/concabs/code/>
- <https://Gustavus.Edu/+max/concabs/>
- <https://Gustavus.Edu/+max/concrete-abstractions-pdfs/index.html>
- <https://archive.org/details/ost-computer-science-concreteabstractions>
- <https://www-users.york.ac.uk/~ss44/books/pages/s/GeorgeSpringer.htm>
- <https://plai.org/>
- <http://cs.brown.edu/courses/cs173/2012/book/>
- <https://plai.org/3/5/plai-v325.pdf>
- <https://www.penguinrandomhouse.com/books/669475/software-design-for-flexibility-by-chris-hanson-and-gerald-jay-sussman/>
- <https://www.gbv.de/dms/tib-ub-hannover/1737272121.pdf>
- <https://repo.fo.am/zzkt/sdf>
- <https://github.com/compclub/exercises>
- <https://groups.csail.mit.edu/mac/users/gjs/propagators/>
- <https://par.nsf.gov/servlets/purl/10067509>
- <https://www.academia.edu/307690/Childrens_Mental_Models_of_Recursive_LOGO_Programs>
- <https://cs.brown.edu/people/sk/Publications/Papers/Published/tfk-eval-trace-rec-subst-nm/paper.pdf>
- <https://t3x.org/sketchy/>
- <https://t3x.org>
- <https://t3x.org/s9fes/>
- <https://computingbook.org/>
- <https://computingbook.org/exercises/chapter3.pdf>
- <https://courses.cs.umbc.edu/331/resources/lisp/onLisp/22nondeterminism.pdf>
- <https://researchr.org/publication/GanzFW99/bibtex>
- <https://www.penguinrandomhouse.com/books/727118/the-little-learner-by-daniel-p-friedman-and-anurag-mendhekar-illustrated-by-qingqing-su-foreword-by---guy-l-steele-jr-foreword-by-peter-norvig/9780262546379/>
- <https://en.wikibooks.org/wiki/Scheme_Programming>
- <https://leanpub.com/essentialscheme>
- <https://pleiad.cl/_media/teaching/como_disenar_programas.pdf>
- <https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000750979/3/0750979.pdf>
- <https://domingogallardo.github.io/apuntes-lpp/>
- <https://files.spritely.institute/docs/guile-hoot/latest/Status.html>
- <https://programmingpraxis.com/about>
- <https://r7rs.org/>
- <https://github.com/jagg-ix/sicp_es>
- <https://github.hscsec.cn/CesarBallardini/sicp-spanish>
- <https://lists.racket-lang.org/users/archive/2010-April/039224.html>
- <https://lists.racket-lang.org/users/archive/2013-May/058020.html>
- <https://github.com/domingogallardo/apuntes-lpp>
- <https://rua.ua.es/dspace/bitstream/10045/4038/1/tema07.pdf>
- <https://rua.ua.es/dspace/bitstream/10045/4040/1/tema09.pdf>
- <https://uco.es/users/ma1fegan/2018-2019/pd/temas/Tema-1/PD-Tema-1-castellano.pdf>
- <https://pleiad.cl/_media/teaching/cc4101/apuntes_scheme.pdf>
- <https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000836897/3/0836897.pdf>
- <https://www.academia.edu/44489383/Programando_con_Racket_5>
- <https://github.com/ce-box/CE3104-Scheme-Language>
- <https://lc.fie.umich.mx/~moises/apuntes/Paradigmas_de_Programaci%c3%b3n/P_Funcional/tema2.pdf>
- <https://riull.ull.es/xmlui/bitstream/handle/915/1388/Construccion%20de%20un%20Compilador%20y%20un%20Interprete%20de%20Scheme%20usando%20Haskell.pdf?sequence=1>
- <https://www.ecured.cu/Scheme>
- <https://sedici.unlp.edu.ar/bitstream/handle/10915/58623/Documento_completo.pdf?sequence=1>
- <https://github.com/aimacode/aima-python>
- <https://github.com/aimacode/aima-python/blob/master/aima/search.py>
