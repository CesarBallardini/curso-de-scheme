# Banco de ejercicios: la familia HtDP y los cursos de Indiana

Este documento reúne el material docente que **todavía está en línea** (consultado el 30-11-2026) de
la familia *How to Design Programs* y de Indiana:

- el libro **HtDP 2.ª edición** (versión web del 28-05-2026), con sus 528 ejercicios y sus problemas
  resueltos en el texto;
- **Northeastern CS2500** *Fundamentals of Computer Science I* (era Racket/HtDP, hasta su reemplazo
  por CS 2000 en otoño de 2025);
- **Rice COMP 210** y **Brown CS 17** (CSCI 0170), cursos de la época de HtDP, y los ejercicios
  extendidos de **HtDP 1.ª edición**;
- **Indiana C211** (introducción, HtDP) e **Indiana C311/B521** (lenguajes de programación:
  intérpretes, CPS, trampolines, miniKanren; tareas a0–a12).

Para cada material se describe su enfoque, su licencia y un inventario de **cada ejemplo y ejercicio
encontrado**, con una ubicación propuesta en el curso. Las descripciones del inventario son
**redacción propia**: resumen la idea, no traducen el enunciado.

Convenciones: un dato con enlace se verificó en esa página el 30-11-2026; un dato marcado
**[sin verificar]** viene de memoria o de una fuente indirecta. Las ubicaciones siguen
[parte-1.md](../parte-1.md) (seis capítulos) y las notas de las Partes II–IV de
[README.md](../README.md) y [bibliografia.md](../bibliografia.md).

## Resumen en cifras

| Material | Parte I | Parte II | Parte III | Parte IV | Fuera de alcance | Total |
|---|---|---|---|---|---|---|
| HtDP 2e (528 ejercicios + 48 problemas resueltos) | 454 | 4 | 33 | 0 | 85 | 576 |
| HtDP 1e (ejercicios extendidos) | 15 | 2 | 1 | 0 | 1 | 19 |
| Northeastern CS2500 (primavera 2023 y exámenes 2014–2017) | 190 | 3 | 2 | 0 | 48 | 243 |
| Rice COMP 210 (primavera 2003) | 52 | 3 | 3 | 0 | 1 | 59 |
| Brown CS 17 (2007, 2015, 2017, 2018) | 72 | 4 | 6 | 0 | 12 | 94 |
| Indiana C211 (2024–2025) | 54 | 0 | 0 | 0 | 12 | 66 |
| Indiana C311/B521 (primavera 2022, otoño 2024, otoño 2015) | 66 | 1 | 18 | 69 | 8 | 162 |
| **Total** | **903** | **17** | **63** | **69** | **167** | **1219** |

Filas de la Parte I por capítulo: cap. 1, 103; cap. 2, 81; cap. 3, 254; cap. 4, 253; cap. 5, 170;
cap. 6, 42.

Lo que cae fuera de alcance es, sobre todo, lo que depende de imágenes y animaciones (`2htdp/image`,
`big-bang`), los laboratorios de configuración, los exámenes no publicados y algunos temas propios de
Racket (lazos `for`, `match`).

## 1. Enfoque de cada curso

### 1.1 HtDP 2.ª edición: el libro

**Orden.** Un prólogo y seis partes, separadas por cinco intermezzos
([índice](https://htdp.org/2026-5-28/Book/index.html)):

| Parte | Tema | Capítulos | Ejercicios | Lenguaje de enseñanza |
|---|---|---|---|---|
| I | Datos de tamaño fijo: aritmética, funciones, la receta, intervalos y enumeraciones, estructuras | 1–6 | 1–115 (115) | BSL |
| Intermezzo 1 | Gramática y significado de BSL | — | 116–128 (13) | BSL |
| II | Datos arbitrariamente grandes: listas, naturales, diseño por composición, proyectos | 8–12 | 129–230 (102) | BSL con abreviaturas de listas |
| Intermezzo 2 | `quote`, `quasiquote`, `unquote` | — | 231–234 (4) | BSL+ |
| III | Abstracción: similitudes, `local`, abstracciones existentes, `lambda` | 14–17 | 235–299 (65) | ISL, luego ISL+ |
| Intermezzo 3 | Ámbito, lazos `for`, coincidencia de patrones | — | 300–309 (10) | ISL+ |
| IV | Datos entrelazados: árboles, bosques, S-expresiones, intérpretes, XML, dos entradas | 19–23 | 310–411 (102) | ISL+ |
| Intermezzo 4 | Números de tamaño fijo, desborde | — | 412–420 (9) | ISL+ |
| V | Recursión generativa: terminación, búsqueda binaria, Newton, integración, Gauss, grafos, vuelta atrás | 25–29 | 421–483 (63) | ISL+ |
| Intermezzo 5 | Costo de cómputo, "del orden de" | — | 484–488 (5) | ISL+ |
| VI | Acumuladores: invariantes, árboles, representación con acumuladores | 31–33 | 489–528 (40) | ISL+ |
| **Total** | | | **528** | |

El conteo es exacto: se extrajeron los 528 rótulos `Exercise N` de las once páginas del libro y no
falta ningún número. Además hay **48 problemas resueltos** ("Sample Problem") en el texto: 18 en la
Parte I, 7 en la II, 4 en la III, 5 en el intermezzo 3, 4 en la IV, 5 en la V y 5 en la VI. Los
lenguajes por parte salen de las indicaciones del propio libro ("Beginning Student", "Beginning
Student with List Abbreviations", "Intermediate Student Language", ISL+ desde la Parte IV).

**Pedagogía.** El eje es la **receta de diseño**: definición de datos; firma, propósito y encabezado;
ejemplos; plantilla; definición; pruebas. Junto a ella, el **refinamiento iterativo** y la "lista de
deseos" de funciones ([prefacio](https://htdp.org/2026-5-28/Book/part_preface.html)). Las pruebas se
escriben con `check-expect` desde el primer capítulo. Los lenguajes de enseñanza crecen por capas: BSL
no tiene `lambda` ni definiciones locales, y ISL+ los agrega.

**Estado y efectos.** El prefacio dice que esta edición "drops the design of imperative programs"
([prefacio, "The Differences"](https://htdp.org/2026-5-28/Book/part_preface.html)): no hay `set!` en
todo el libro. Los programas *world* (`big-bang`) llevan el estado de forma funcional, como un valor
que cada manejador recibe y devuelve. La "memoria" sin asignación llega con los acumuladores de la
Parte VI.

**Carga.** El libro no fija una carga horaria. Los cursos que lo usan lo recorren en un cuatrimestre
de 14 semanas (ver CS2500).

### 1.2 Northeastern CS2500

**Ediciones.** La más completa que sigue en línea es **primavera de 2023**
(<https://course.khoury.northeastern.edu/cs2500sp23/>): 11 tareas, 11 laboratorios y una página de
exámenes viejos (otoño de 2014 y de 2016). El sitio de otoño de 2020 conserva el cronograma de 14
semanas y el examen de otoño de 2017 (<https://course.khoury.northeastern.edu/cs2500f20/syllabus.html>).
Las ediciones de otoño de 2023 a otoño de 2025 devuelven 404; el sitio de 2024 en GitHub Pages no
responde desde fuera de la universidad. **No se encontró ningún examen con solución**: los PDF de 2014,
2016 y 2017 traen solo enunciados (<https://course.khoury.northeastern.edu/cs2500sp23/Exams.html>).
Desde otoño de 2025 el curso de entrada es CS 2000
([Khoury](https://www.khoury.northeastern.edu/current-undergraduate-students/introductory-computing-courses-at-khoury-college)).

**Orden** (otoño de 2020, por semana, con las lecturas de HtDP 2e): introducción (prólogo, caps. 1–2);
diseño (cap. 3, 4.1–4.4); estructuras (cap. 5); hacia datos arbitrarios (4.5–4.7, 6, 9.3–9.4); listas
(caps. 8–11); abstraer funciones (12, 14, 15); usar abstracciones (16.1); `lambda` (16.2–17); ámbito y
árboles (19.1); árboles (19.2); datos mutuamente recursivos y dos entradas (19.3, 23); grafos (29);
acumuladores (31–33); recursión generativa (25, 28)
([syllabus](https://course.khoury.northeastern.edu/cs2500f20/syllabus.html)). Es el orden del libro,
con los grafos y los acumuladores **antes** de la recursión generativa.

**Pedagogía.** La receta es obligatoria en cada función: firma, propósito y `check-expect`
([hw3](https://course.khoury.northeastern.edu/cs2500sp23/hw3.html)). Cada tarea fija su lenguaje (BSL
en las tareas 1–7, ISL o ISL+ en las 8–10, ASL en la 11) y se entrega un único archivo en ese lenguaje
([hw1](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html)). Las tareas se entregan a un
servidor *handin* con un corrector automático de estilo que puede poner 0
([políticas](https://course.khoury.northeastern.edu/cs2500sp23/policies.html)). Desde unas semanas
después del inicio se trabaja en **parejas asignadas**, que cambian una vez
([información general](https://course.khoury.northeastern.edu/cs2500sp23/general.html)). Los dos
parciales son escritos y repiten formatos fijos: predecir la salida, dar tres ejemplos de una
definición de datos, escribir la plantilla, encontrar dos errores con una prueba que falle por cada
uno, y resolver la misma función con y sin abstracciones.

**Estado, efectos y carga.** No hay asignación en lo publicado. Los programas *world* aparecen desde la
primera semana, con el estado pasado de forma funcional; `random` (tarea 4, laboratorio 8) es el único
efecto real. La carga es una tarea y un laboratorio por semana más dos parciales. En otoño de 2022 la
nota se repartía así: tareas 50 %, laboratorios 10 %, cada parcial 20 %
([syllabus F22](https://course.khoury.northeastern.edu/cs2500f22/syllabus.html)). No hay una cifra
oficial de horas **[sin verificar]**.

### 1.3 Rice COMP 210 y HtDP 1.ª edición

**Qué queda.** Los sitios vivos de Rice ya no existen: `clear.rice.edu/comp210` y
`cs.rice.edu/~comp210` dan 404. El Wayback Machine conserva el sitio de Owlnet de 1992 a 2004. La
edición más completa es **primavera de 2003**
(<https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/>): 10 tareas (varias
con solución), el proyecto Connect Five, 14 laboratorios y 3 exámenes con solución.

**Orden y pedagogía.** El orden sigue HtDP 1e: notación prefija y evaluación a mano, la receta,
estructuras y variantes, listas, naturales, acumuladores, árboles genealógicos, dos entradas y
recursión mutua, `local`, `map`/`foldr`, fractales, recursión generativa (misioneros y caníbales, MCD,
Ackermann) y, al final, estado, E/S y vectores (laboratorios 11–13). Los enunciados exigen contrato,
propósito, encabezado y casos de prueba, y se trabaja en parejas con el *stepper* de DrScheme. La
edición de 2003 agrega patrones de diseño orientados a objetos sobre Scheme (*visitor*, *composite*),
que no sirven para la Parte I. La tarea 10 prohíbe expresamente los procedimientos con `!`. El estado
llega en la semana 11.

**HtDP 1e** (<https://htdp.org/2003-09-26/Book/>): 8 partes, 43 capítulos y **559 ejercicios
numerados** (I 99, II 74, III 85, IV 60, V 72, VI 36, VII 44, VIII 89). Las Partes VII–VIII tratan la
asignación y la mutación de estructuras. Tiene **19 ejercicios extendidos**, inventariados abajo como
`HtDP1e-ext-N`, y un **solucionario oficial** que enumera los 559 ejercicios y enlaza unas 297 páginas
de solución (<https://htdp.org/2003-09-26/Solutions/contents.html>; el número exacto de ejercicios
resueltos es **[sin verificar]**). Los ejercicios de la 1e no se listan uno por uno: la 2e los
reemplaza casi todos.

### 1.4 Brown CS 17 (CSCI 0170)

**Qué queda.** El sitio del curso redirige a una página de GitHub Pages que hoy da 404. El Wayback
conserva dos épocas. En **otoño de 2007** (Scheme) la página de tareas lista 11 laboratorios, 9 tareas,
4 proyectos (Bignum, Schemeleh, Eliza, Game) y 2 exámenes, pero solo están archivados los enunciados de
las tareas 1 y 4
([2007](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html)).
En **otoño de 2017–2018** quedan los PDF de las tareas 1–7, los laboratorios 1–6 y el proyecto Bignum en
Racket. La segunda mitad del curso se dicta en OCaml
([2018](https://web.archive.org/web/20181230223648/http://www.cs.brown.edu/courses/cs017/assignments.html)).
El parcial en Racket está cifrado y el final quedó truncado: no se pueden leer.

**Orden y pedagogía.** El recorrido es funciones y conjuntos en notación matemática; expresiones,
entornos y `cond`; un `if` escrito como procedimiento; recursión sobre listas y sobre naturales;
conjuntos como listas, con análisis de costo por **recurrencias** desde la tercera semana; `lambda`,
`map`, `fold` y `unfold`; y después el paso a OCaml. Usa una receta de diseño propia: definiciones de
datos, ejemplos de datos, firma, especificación, pruebas y código
([PDF de 2019](https://web.archive.org/web/2019/http://cs.brown.edu/courses/cs017/content/docs/design-recipe.pdf)).
Cada proyecto pasa por una revisión de diseño (*design check*). No hay estado en la mitad Racket; para
la mitad OCaml queda **[sin verificar]**.

### 1.5 Indiana C211

**Qué queda.** `legacy.cs.indiana.edu` no responde hoy. Las capturas de 2024–2025 (Chung-chieh Shan)
conservan los *problem sets* ps1–ps12, los laboratorios 1–8, 11, 12, 14 y 15 y los títulos de 30 clases
([índice](https://web.archive.org/web/20250525035307/https://legacy.cs.indiana.edu/classes/c211/)). Cada
página se capturó en un semestre distinto, así que el conjunto no corresponde a una sola edición. En
2014 el libro del curso era HtDP
([General F14](https://web.archive.org/web/20141009032343/http://www.cs.indiana.edu/classes/c211/General.html)).

**Orden.** El de HtDP 2e: aritmética, definiciones, receta, varios casos, `big-bang`, estructuras,
uniones, autorreferencia, listas, abstracción, definiciones locales, recursión mutua, procesamiento
simultáneo, *mergesort* y *quicksort*, curvas, acumuladores, búsqueda de rutas, redes neuronales y
costo de cómputo ([clases](https://web.archive.org/web/20240421140532/https://legacy.cs.indiana.edu/classes/c211/lectures.html)).

**Pedagogía y carga.** Hay cuatro tipos de trabajo
([syllabus](https://web.archive.org/web/20240708135036/https://legacy.cs.indiana.edu/classes/c211/syllabus.html)):
- clases en video con ejercicios que vencen antes de cada clase;
- un laboratorio semanal, corregido en la sesión;
- un *problem set* semanal, entregado por *handin*;
- dos parciales y un final.

La nota de cada *problem set* **queda acotada por la de los ejercicios previos** que lo preparan. Los
alumnos escriben **cálculos paso a paso** (ps2, lab4). Una encuesta citada en ps1 estima "at least 5
hours per week" fuera de clase
([ps1](https://web.archive.org/web/20250429150608/https://legacy.cs.indiana.edu/classes/c211/ps1.html)).
No hay mutación. Los efectos son gráficos (desde la clase 7), lectura de archivos y `random`. No hay
exámenes publicados.

### 1.6 Indiana C311/B521 (Programming Languages)

**Qué queda.** **El sitio actual `plprinciples.luddy.indiana.edu` devuelve 404 en todas sus páginas**
(comprobado el 30-11-2026). Del sitio de otoño de 2024 el Wayback guarda el cronograma, las políticas y
solo la tarea a1
([cronograma](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html)).
La edición más completa que se puede recuperar es **primavera de 2022**, del wiki
`cgi.luddy.indiana.edu/~c311`, con las 13 tareas (a0–a12)
([tareas](https://web.archive.org/web/20211027121142/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignments)).
Los identificadores de página del wiki no coinciden con el número de tarea: a4 es `assignment-4-int`,
a5 es `assignment-4-cb`, a7 es `assignment-6-f`, a10 es `lp-a2`, a11 es `lp-a1` y a12 es `monads`. El
enlace de `bibliografia.md` a la tarea de miniKanren (`a11-mk.html`) está roto y no tiene copia en el
Wayback; la copia de 2022 sirve como reemplazo:
<https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2>.
Hay una copia íntegra en Markdown en un repositorio de GitHub de un tercero, pero **no se enlaza**:
redistribuye los enunciados y enlaza descargas no autorizadas de libros.

**Orden** (cronograma de otoño de 2024): Racket y recursión; orden superior, recursión primitiva y
`letrec`; `quasiquote`, `match` y cálculo lambda; variables libres y ligadas y direcciones léxicas;
intérpretes con independencia de representación (entornos, clausuras); ámbito léxico y dinámico;
**parcial 1**; pasaje de parámetros; continuaciones y CPS (*Scheme and the Art of Programming* 16–17,
EOPL 6.1–6.3); intérpretes en CPS (EOPL 5.1); continuaciones independientes de la representación;
registración (EOPL 5.3); trampolines (EOPL 5.2); ParentheC; miniKanren; **parcial 2**; un intérprete
relacional; inferencia de tipos Hindley-Milner; implementar miniKanren; mónadas; *The Little Typer*
caps. 1–4. Las tareas de 2022 siguen ese orden:

| Tarea | Tema |
|---|---|
| a0 | Calentamiento |
| a1 | Recursión |
| a2 | Variables libres y ligadas |
| a3 | Direcciones léxicas e intérpretes |
| a4 | Entornos como datos |
| a5 | Pasaje de parámetros |
| a6 | CPS |
| a7 | `let/cc` e intérprete en CPS desfuncionalizado |
| a8 | Registración y trampolín |
| a9 | ParentheC |
| a10 | miniKanren |
| a11 | Inferencia de tipos |
| a12 | Mónadas |

**Pedagogía.** La tarea es **semanal y autocorregida**: se publica el viernes y vence el jueves a las
23:59. Se puede reentregar sin límite. La nota va de 0 a 6, entre las pruebas automáticas y una
revisión de estilo
([políticas F24](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/course-policies.html)).
Usar una primitiva que "hace el trabajo" (por ejemplo `append` en a1) se califica con 0 aunque pasen
las pruebas. Cada tarea tiene **tres niveles**: obligatorio, *brainteasers* (obligatorios para B521) y
*just dessert* (optativo). El hilo conductor es la **independencia de representación**: el mismo
intérprete se reescribe con entornos, clausuras y continuaciones como procedimientos o como listas
etiquetadas, sin tocar el núcleo. Las transformaciones grandes se piden **en pasos numerados y
guardados por separado** (a7 parte III, 12 pasos; a9 con demostración oral). Las tareas de CPS se
prueban con una continuación vacía (`empty-k`) que detecta un mal uso. Los exámenes "focus largely on
the material covered in homework assignments" (cita de `bibliografia.md`; la captura de 2024 está
recortada y no muestra esa sección).

**Estado, efectos y carga.** La mutación aparece solo dentro de los intérpretes o como desafío: cajas
en a2, `set!` en a3, llamada por referencia y por necesidad en a5, registros con `set!` en a8–a9. El
código del alumno sigue siendo funcional; a12 prohíbe `set!`. La carga es una tarea por semana: entre
13 y 17 preguntas en las primeras, menos y más largas al final. No hay horas declaradas
**[sin verificar]**.

### 1.7 Dialectos y cómo portar a R5RS puro

| En la fuente | En el curso (Parte I, R5RS) |
|---|---|
| `check-expect`, `check-within`, pruebas del autocorrector | Pruebas unitarias de la solución, que corre **Verificar**; los ejemplos como `E ⇒ v` |
| `define-struct` (BSL), `define-union`/`union-case` (C311) | Listas etiquetadas con constructor, selectores y predicado (sección 4.1) |
| `first`, `rest`, `empty`, `empty?`, `cons?`, `#true`/`#false` | `car`, `cdr`, `'()`, `null?`, `pair?`, `#t`/`#f` |
| `local` (ISL) | `define` interno, `let`, `letrec` (sección 1.7) |
| `lambda` de ISL+, `λ`, `add1`/`sub1` | `lambda`; `add1`/`sub1` como definiciones propias |
| `match` (Racket), `pmatch` (C311 de años anteriores) | `cond` con predicados de forma y selectores con nombre; un `pmatch` con `syntax-rules` recién en la Parte IV |
| `error` | R5RS no define `error`: devolver `#f` o un símbolo de error en la Parte I |
| `random` | Generador puro con semilla explícita (como L-99 P23–P25) |
| `2htdp/image`, `big-bang`, `universe` | Fuera, o una función pura "estado → estado siguiente" que devuelve datos en vez de dibujar |
| `read-words`, archivos, JSON de la web | Los datos van escritos en el código, como listas |
| Lazos `for` de ISL+ | Fuera (propios de Racket); como mucho, recuadro comparativo con comprensiones de listas de Haskell |
| `let/cc`, cajas (`box`, `set-box!`) | `call/cc` en la Parte IV; cajas como listas mutables desde la Parte II |
| ParentheC, `pc2c`, `mk.rkt` | La registración y el trampolín corren en Scheme; la traducción a C o Python queda fuera; miniKanren se escribe en R7RS con `syntax-rules` |

## 2. Licencias

| Material | Situación | Consecuencia |
|---|---|---|
| HtDP 2e | "This material is copyrighted and provided under the Creative Commons CC BY-NC-ND license"; © 1 de agosto de 2014, MIT Press; enlaza CC BY-NC-ND **2.0** ([índice](https://htdp.org/2026-5-28/Book/index.html)) | Se enlaza y se cita con URL. La cláusula ND impide redistribuir una traducción o adaptación: **no se traducen ni se adaptan enunciados**; solo ideas, con ejercicios de redacción propia ("Basado en HtDP 2e, ejercicio N", con enlace) |
| HtDP 1e y su solucionario | "Copyright © 2001 Massachusetts Institute of Technology … All rights reserved … This Web tree is the publisher-endorsed, on-line version of the book" ([1e](https://htdp.org/2003-09-26/Book/)); el solucionario no muestra licencia propia **[sin verificar]** | Se enlaza; no se copia ni se adapta |
| Northeastern CS2500 | **Sin licencia declarada** en tareas, laboratorios, exámenes ni políticas; los exámenes del curso acelerado se ofrecen "on an as-is basis" ([2019](https://course.ccs.neu.edu/cs2500accelf19/Exams.html)). Parte de los problemas "are drawn from How to Design Programs" ([F21](https://course.khoury.northeastern.edu/cs2500f21/syllabus.html)), así que heredan la CC BY-NC-ND | Solo ideas; enlace a la página y enunciado propio |
| Rice COMP 210 | **Sin licencia declarada**; solo se conserva en el Wayback | Solo ideas; enlace a la captura |
| Brown CS 17 | **Sin licencia declarada** en las páginas y los PDF leídos | Solo ideas; enlace a la captura |
| Indiana C211 y C311 | **Sin licencia declarada** en ninguna página; el pie de los dominios de IU dice "Copyright © The Trustees of Indiana University" (visto en la página 404 actual de plprinciples) | Se tratan como todos los derechos reservados: enlace a la captura y enunciado propio. El código de EOPL es público ([mwand/eopl3](https://github.com/mwand/eopl3)); el de miniKanren y ParentheC que usan las tareas no trae licencia en lo consultado **[sin verificar]** |

En todos los casos rige la regla del curso: el texto y los enunciados son siempre redacción propia, con
la fuente citada, y se cambian datos, nombres y firmas, como ya se hace con L-99.

## 3. Inventario completo

### Cómo leer las tablas

- **id**: `HtDP2e-ej-N` es el ejercicio N de HtDP 2e; `HtDP2e-mp-S` es el problema resuelto de la
  sección S; `HtDP1e-ext-N` es un ejercicio extendido de la 1e. `CS2500-S23-HW4-2` es la tarea 4,
  problema 2, de primavera de 2023 (`Lab`, `Ex` para laboratorios y exámenes; `F14`, `F16`, `F17` para
  exámenes viejos). `COMP210-S03-…` es Rice 2003; `CS017-F07/F15/F17/F18-…` es Brown; `C211-24-…` es
  Indiana C211 2024–2025; `C311-a3` es la tarea 3 de C311 y `C311-a3-7` su pregunta 7 (primavera de
  2022 salvo indicación: `C311-F24-…`, `C311-F15-…`).
- **Tipo**: ejercicio, ejemplo (resuelto en la fuente), proyecto, tarea, lab, examen, pregunta
  (predecir un valor o una traza), lectura (clase o lectura sin ejercicio propio).
- **Dif.**: de 1 a 3, como los ejercicios del curso.
- **Efectos**: `puro` (ya es puro y de solo texto); `adaptable: …` (usa imágenes, *world*, E/S o
  `random`, y la lógica se puede dejar pura y textual: dice cómo); `no` (depende de gráficos o E/S de
  forma esencial).
- **Duplicado de**: problema de L-99, sección o ejercicio de SICP, u otro ítem del inventario.
- **Ubicación**: `I-c.s` es Parte I, capítulo c, sección s; `II`, `III`, `IV uN` (unidad N de la
  Parte IV según `bibliografia.md`: u1 CPS, u2 intérprete en CPS, u3 trampolines, u4 registración, u5
  `call/cc`, u6 `amb`, u7 Prolog y miniKanren, u8 enriquecimiento); `fuera: motivo`.
- Los 528 ejercicios de HtDP 2e están todos, uno por fila, en el grupo de su ubicación. La tabla de la
  sección 1.1 da el rango de números de cada parte del libro. La tabla siguiente muestra a qué capítulo
  del curso va cada parte del libro.

| Parte de HtDP 2e | Ejercicios | Cap. 1 | Cap. 2 | Cap. 3 | Cap. 4 | Cap. 5 | Cap. 6 | II | III | Fuera |
|---|---|---|---|---|---|---|---|---|---|---|
| I (1–115) | 115 | 24 | 18 | 1 | 33 | — | — | — | — | 39 |
| Intermezzo 1 (116–128) | 13 | 6 | 3 | — | 2 | — | — | — | — | 2 |
| II (129–230) | 102 | 8 | — | 61 | 19 | — | — | 4 | — | 10 |
| Intermezzo 2 (231–234) | 4 | 3 | — | — | 1 | — | — | — | — | — |
| III (235–299) | 65 | 6 | — | 2 | — | 53 | 2 | — | — | 2 |
| Intermezzo 3 (300–309) | 10 | 4 | — | — | — | — | — | — | — | 6 |
| IV (310–411) | 102 | 1 | — | 14 | 63 | 6 | 7 | — | 7 | 4 |
| Intermezzo 4 (412–420) | 9 | 2 | — | 2 | — | — | — | — | 2 | 3 |
| V (421–483) | 63 | — | 5 | 21 | 4 | 12 | — | — | 21 | — |
| Intermezzo 5 (484–488) | 5 | — | — | 4 | 1 | — | — | — | — | — |
| VI (489–528) | 40 | — | — | 16 | 7 | 4 | 7 | — | — | 6 |
| **Total** | **528** | **54** | **26** | **121** | **130** | **75** | **16** | **4** | **30** | **72** |

### Parte I, Capítulo 1 — Arranque rápido (103)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| C211-24-lab1 | Primer contacto: calculadora, constantes, imágenes, función numérica de superficie, errores, animación | arranque | lab | 1 | adaptable: ej. 6–7, 14, 15 y 17 son puros | — | I-1.1 | [ver](https://web.archive.org/web/20241015211446/https://legacy.cs.indiana.edu/classes/c211/lab1.html) |
| HtDP2e-ej-1 | Distancia de un punto (x, y) al origen, escrita con constantes que se pueden cambiar | aritmética | ejercicio | 1 | puro | — | I-1.2 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-n%29%29) |
| HtDP2e-ej-414 | Acumular sumas de un inexacto repetido y observar el error de redondeo | números inexactos | ejercicio | 2 | puro | — | I-1.2 | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3ainex-arith-round%29%29) |
| HtDP2e-ej-418 | Potencia natural sin `expt`; comparar resultados exactos e inexactos | números exactos/inexactos | ejercicio | 1 | puro | SICP 1.2.4 | I-1.8 | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3ainex-time%29%29) |
| CS2500-S23-HW1-1 | Expresión aritmética que reparte el costo de un cuatrimestre entre las clases a las que se asiste | aritmética | tarea | 1 | puro | — | I-1.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-Lab11-3 | Comprobar que ambos órdenes dan resultados distintos con números de magnitudes dispares | inexactos | lab | 1 | puro | HtDP2e-ej-419; HtDP2e-ej-420 | I-1.2 — exactos frente a inexactos | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| C211-24-Lec1 | Clase 1: DrRacket y aritmética (video y ejercicios previos) | aritmética | lectura | 1 | puro | — | I-1.2 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture1.html) |
| HtDP2e-ej-2 | Unir dos cadenas intercalando un guion bajo | cadenas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-s0%29%29) |
| HtDP2e-ej-3 | Insertar un guion bajo en la posición i de una cadena | cadenas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-s1%29%29) |
| HtDP2e-ej-4 | Quitar el carácter de la posición i de una cadena; qué valores de i son válidos | cadenas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-s2%29%29) |
| HtDP2e-ej-181 | Reescribir listas de `cons` anidados con `list` | notación de listas | pregunta | 1 | puro | — | I-1.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist-cons3%29%29) |
| HtDP2e-ej-182 | Reescribir expresiones con `list` usando solo `cons` y '() | notación de listas | pregunta | 1 | puro | — | I-1.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist-cons2%29%29) |
| HtDP2e-ej-183 | Normalizar expresiones que mezclan `cons` y `list` | notación de listas | pregunta | 1 | puro | — | I-1.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist-cons4%29%29) |
| HtDP2e-ej-184 | Predecir el valor de listas construidas con `list` | notación de listas | pregunta | 1 | puro | — | I-1.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist-cons1%29%29) |
| HtDP2e-ej-185 | Predecir selectores de listas (primero, resto, segundo) y averiguar si hay tercero y cuarto | notación de listas | pregunta | 1 | puro | — | I-1.3 — cadr, caddr | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist-cons5%29%29) |
| HtDP2e-ej-209 | Convertir cadena ↔ lista de caracteres (representación de palabra) | cadenas y listas | ejercicio | 1 | puro | — | I-1.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3astring2word%29%29) |
| CS2500-S23-Lab1-8 | Dos formas de escribir un nombre completo unidas por "o" | cadenas | lab | 1 | puro | — | I-1.3 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab2-3 | Traductor simplificado a "jerigonza" inglesa (pig latin) de una palabra | cadenas | lab | 1 | puro | — | I-1.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab2.html) |
| C311-a1-12 | Reescribir una lista anidada con notación de pares punteados al máximo | pares y listas | pregunta | 1 | puro | — | I-1.3 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-116 | Explicar por qué ciertas frases son expresiones legales | gramática | pregunta | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3alegal-ex1%29%29) |
| HtDP2e-ej-117 | Explicar por qué ciertas frases no son expresiones legales | gramática | pregunta | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3aillegal-ex1%29%29) |
| HtDP2e-ej-118 | Explicar por qué ciertas definiciones son legales | gramática | pregunta | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3alegal-def1%29%29) |
| HtDP2e-ej-119 | Explicar por qué ciertas definiciones son ilegales | gramática | pregunta | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3alegal-def1a%29%29) |
| HtDP2e-ej-120 | Separar frases legales e ilegales y clasificarlas en expresión o definición | gramática | pregunta | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3aillegal-exp1%29%29) |
| HtDP2e-ej-231 | Reescribir datos citados con `list` y luego con `cons` | quote | pregunta | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i2-3.html#%28counter._%28exercise._ex~3aquote-list%29%29) |
| HtDP2e-ej-232 | Reescribir expresiones con cuasicita y `unquote` usando `list`; dar su valor | quasiquote | pregunta | 2 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i2-3.html#%28counter._%28exercise._ex~3aquasi-un%29%29) |
| HtDP2e-ej-233 | Reescribir expresiones con `unquote-splicing` usando solo `list` | quasiquote | pregunta | 2 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/i2-3.html#%28counter._%28exercise._ex~3aunquote-splicing%29%29) |
| HtDP2e-ej-381 | Reescribir datos citados primero con list y luego con cons | quote | ejercicio | 1 | puro | — | I-1.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axmachine-data0%29%29) |
| COMP210-S03-HW1-1 | Pasar expresiones aritméticas infijas a notación prefija y comprobarlas en el intérprete | notación prefija | pregunta | 1 | puro | — | I-1.4 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw01.htm) |
| HtDP2e-ej-11 | Función distancia al origen a partir de la expresión del ej. 1 | funciones | ejercicio | 1 | puro | HtDP2e-ej-1 | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun0%29%29) |
| HtDP2e-ej-12 | Volumen y superficie de un cubo dado su lado | funciones | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun1%29%29) |
| HtDP2e-ej-13 | Primer carácter de una cadena no vacía | cadenas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun2%29%29) |
| HtDP2e-ej-14 | Último carácter de una cadena no vacía | cadenas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun3%29%29) |
| HtDP2e-ej-18 | Función que une dos cadenas con un guion bajo | cadenas | ejercicio | 1 | puro | HtDP2e-ej-2 | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun10a%29%29) |
| HtDP2e-ej-19 | Función que inserta un guion bajo en una posición; caso de la cadena vacía | cadenas | ejercicio | 1 | puro | HtDP2e-ej-3 | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun10b%29%29) |
| HtDP2e-ej-20 | Función que borra el carácter i; qué pasa con la cadena vacía | cadenas | ejercicio | 1 | puro | HtDP2e-ej-4 | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun10c%29%29) |
| HtDP2e-ej-27 | Reemplazar los números mágicos del problema del cine por constantes con nombre | constantes | ejercicio | 1 | puro | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun6-constant%29%29) |
| HtDP2e-ej-31 | Ejecutar el generador de cartas con varias entradas y salidas | cadenas, E/S | ejercicio | 1 | adaptable: devolver la carta como cadena | — | I-1.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._letter-writing%29%29) |
| CS2500-S23-HW1-2 | Traducir un polinomio cúbico a notación prefija como función de un argumento | aritmética, funciones | tarea | 1 | puro | — | I-1.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-HW1-5 | Modelar el peso de cada tarea cuando la primera vale un porcentaje p de las demás | modelado, aritmética | tarea | 2 | puro | — | I-1.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-Lab1-5 | Función del cuadrado de una suma; probarla en el REPL | funciones | lab | 1 | puro | — | I-1.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-9 | Definir constantes de cadena en el REPL y usarlas como argumentos | definiciones | lab | 1 | puro | — | I-1.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-11 | Llamar funciones con argumentos de tipo equivocado y leer los errores | errores, tipos | pregunta | 1 | puro | — | I-1.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| COMP210-S03-HW1-3 | Transcribir tres funciones vistas en clase (deuda, área de una pizza) y probar cada una con dos argumentos | funciones simples | ejercicio | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw01.htm) |
| CS017-F18-HW2-3 | Suma de ángulos interiores de un polígono; suma de 1 a n | funciones numéricas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/02WarmUp-racket.pdf) |
| C211-24-Lec2 | Clase 2: definiciones de constantes y funciones | definiciones | lectura | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture2.html) |
| C211-24-ps3a | Ej. 3–6: componentes de la velocidad y altura y distancia de un proyectil en función del tiempo | funciones numéricas | tarea | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/20250125081939/https://legacy.cs.indiana.edu/classes/c211/ps3.html) |
| C311-a0 | Tarea de calentamiento no calificada: definiciones, funciones numéricas pequeñas, map y let | repaso | tarea | 1 | puro | — | I-1.5 — sin calificar; sirve como banco de la semana 1 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a0-2 | Ligar un nombre a una aproximación de pi | definiciones | ejercicio | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a0-3 | Área del círculo a partir del radio | funciones numéricas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a0-4 | Devolver área y perímetro de un círculo juntos en una lista | listas como resultado | ejercicio | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a0-5 | Recibir lados de un rectángulo en una lista y devolver área y perímetro | listas | ejercicio | 1 | puro | — | I-1.5 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| HtDP2e-ej-7 | Expresión booleana que decide una salida según el clima y el día | booleanos | ejercicio | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-b1%29%29) |
| HtDP2e-ej-8 | Clasificar una figura como alta o ancha con un condicional | condicionales | ejercicio | 1 | adaptable: recibir ancho y alto como números | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-b2%29%29) |
| HtDP2e-ej-9 | Llevar un valor de cualquier tipo a un número no negativo según su tipo | predicados de tipo | ejercicio | 1 | adaptable: quitar el caso imagen | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-p1%29%29) |
| HtDP2e-ej-17 | Clasificar una figura en alta, ancha o cuadrada | condicionales | ejercicio | 1 | adaptable: recibir ancho y alto como números | HtDP2e-ej-8 | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun10%29%29) |
| HtDP2e-ej-47 | Medidor de felicidad que baja con el tiempo, sube o baja con teclas y queda acotado | condicionales | ejercicio | 2 | adaptable: funciones de transición puras (tic, tecla) sobre un número | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design14%29%29) |
| HtDP2e-ej-52 | Qué enteros pertenecen a cuatro intervalos abiertos y cerrados | intervalos | pregunta | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond4%29%29) |
| HtDP2e-ej-58 | Constantes con nombre para los límites de los tramos de un impuesto | intervalos | ejercicio | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond9%29%29) |
| HtDP2e-ej-59 | Semáforo como autómata finito: función de estado siguiente | autómata | ejercicio | 2 | adaptable: transición sobre símbolos, sin dibujo | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond11%29%29) |
| HtDP2e-ej-60 | Semáforo codificado con números y modulo; comparar con la versión simbólica | representación | ejercicio | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3aalternative-data-design%29%29) |
| HtDP2e-ej-61 | Semáforo con constantes con nombre: ¿qué versión de la transición resiste un cambio de codificación? | enumeraciones | ejercicio | 2 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3aalternative-data-design2%29%29) |
| HtDP2e-ej-112 | Reescribir un predicado usando or | predicados | ejercicio | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3amissile-or-not-or%29%29) |
| HtDP2e-ej-123 | Regla para reescribir if como cond | equivalencias | ejercicio | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3aif-cond%29%29) |
| HtDP2e-mp-4.3 | Mover un punto según la tecla: una cláusula de cond por caso de la enumeración | enumeraciones | ejemplo | 1 | adaptable: devolver la posición nueva | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aenums%29) |
| HtDP2e-mp-4.4-b | Mensaje de estado según el intervalo en que está la altura | intervalos | ejemplo | 1 | adaptable: devolver la cadena del estado | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aintervals%29) |
| HtDP2e-mp-4.6 | Impuesto en tres tramos según el precio | intervalos | ejemplo | 1 | puro | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3adesign-itemization%29) |
| HtDP2e-mp-4.7 | Puerta con cierre automático como autómata de estados | autómata | ejemplo | 1 | adaptable: transición pura sobre símbolos | — | I-1.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aworlds-more%29) |
| CS2500-F14-Ex1-1 | Impuesto a la ganancia según días de tenencia (dos tasas) | condicionales | examen | 1 | puro | — | I-1.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| CS2500-S23-HW2-1 | ¿Es una cadena de la forma xx (una mitad repetida)? | cadenas | tarea | 1 | puro | — | I-1.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw2.html) |
| CS2500-S23-Lab2-1 | Puntos de fidelidad por día de uso con tope máximo | condicionales, aritmética | lab | 1 | puro | — | I-1.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab2.html) |
| CS2500-S23-Lab2-4 | ¿Empieza una cadena con vocal? | cadenas, predicados | lab | 1 | puro | — | I-1.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab2.html) |
| CS2500-S23-Lab2-5 | ¿Es consonante una letra? | predicados | lab | 1 | puro | — | I-1.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab2.html) |
| CS2500-S23-Lab2-6 | Traductor mejorado con reglas distintas según la letra inicial | cadenas, casos | lab | 2 | puro | — | I-1.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab2.html) |
| CS2500-S23-Lab10-2 | Rotar una dirección 90° a la izquierda | enumeraciones | lab | 1 | puro | — | I-1.6 — case sobre símbolos | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| COMP210-S03-HW2-1 | Precio de entrada por persona a un parque según el tamaño del grupo (tramos) | intervalos, cond | ejercicio | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw02.htm) |
| CS017-F07-HW1 | Prefija, evaluación, primeros procedimientos, cond y condicionales; tareas de práctica sin entrega | primeros pasos | tarea | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw01/hw01.html) |
| CS017-F18-HW2-4 | Traducir tres símbolos de golosinas a su equivalente en castellano | case, símbolos | ejercicio | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/02WarmUp-racket.pdf) |
| CS017-F18-HW2-5 | Reescribir un fragmento con if anidados usando cond | condicionales | ejercicio | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/02WarmUp-racket.pdf) |
| C211-24-Lec6 | Clase 6: varios casos | condicionales | lectura | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture6.html) |
| C211-24-lab3 | Condicionales y enumeraciones: palos de la baraja, colores del arco iris, puntaje, color siguiente, plantillas | enumeraciones | lab | 1 | adaptable: la animación final se omite | — | I-1.6 — también 2.8 (plantillas) | [ver](https://web.archive.org/web/20241015210709/https://legacy.cs.indiana.edu/classes/c211/lab3.html) |
| C311-a0-6 | Posición de una aguja en una lista fija de tres símbolos, -1 si falta | condicionales | ejercicio | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a0-7 | Valor absoluto con condicional | condicionales | ejercicio | 1 | puro | — | I-1.6 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| HtDP2e-ej-258 | Agrupar con definiciones locales las auxiliares de un programa | definiciones locales | ejercicio | 1 | adaptable: el programa de segmentos sin dibujo | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3adraw-poly-local%29%29) |
| HtDP2e-ej-259 | Agrupar con definiciones locales las auxiliares de los anagramas | definiciones locales | ejercicio | 1 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3apermute-local%29%29) |
| HtDP2e-ej-261 | Nombrar una subexpresión repetida; ¿cambia la velocidad? | rendimiento | pregunta | 1 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3alocal-interm1%29%29) |
| HtDP2e-ej-263 | Seguir paso a paso una evaluación con definiciones locales | traza | pregunta | 1 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3acalc-local1%29%29) |
| HtDP2e-ej-264 | Traza del máximo escrito con una definición local | traza | pregunta | 1 | puro | — | I-1.8 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3acalc-local2%29%29) |
| HtDP2e-ej-265 | Completar los pasos omitidos de una traza con definiciones locales | traza | pregunta | 1 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3acalc-local-3%29%29) |
| HtDP2e-ej-300 | Marcar apariciones ligadas de parámetros y funciones | ámbito | pregunta | 1 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3ascope1%29%29) |
| HtDP2e-ej-301 | Marcar el ámbito de nombres en dos versiones con definiciones locales | ámbito | pregunta | 1 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3ascope2%29%29) |
| HtDP2e-ej-302 | Decidir dónde se liga un nombre que se usa en su propia definición de constante | ámbito | pregunta | 2 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3ascope-meaning%29%29) |
| HtDP2e-ej-303 | Ámbitos y huecos en `lambda` anidadas que reutilizan un nombre | ámbito | pregunta | 1 | puro | — | I-1.7 | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3alambda2%29%29) |
| CS2500-S23-Lab1-7 | Evitar calcular dos veces la misma suma usando una función auxiliar | composición | lab | 1 | puro | — | I-1.7 — o con let | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| COMP210-S03-Lab07 | Ámbito léxico y definiciones locales | ámbito | lab | 1 | puro | — | I-1.7 — local → let o define interno | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab07/) |
| C211-24-Lec17 | Clase 17: definiciones locales | ámbito | lectura | 1 | puro | — | I-1.7 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture17.html) |
| C311-a0-10 | Nombrar con let el resultado de la llamada recursiva en una suma por recursión natural | let, recursión | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| HtDP2e-ej-150 | Sumar un natural a otro número usando solo sucesor (sin `+`) | recursión sobre naturales | ejercicio | 1 | puro | — | I-1.8 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._n2%29%29) |
| HtDP2e-ej-151 | `multiplicar` por recursión sobre un natural, sin `*` | recursión sobre naturales | ejercicio | 1 | puro | — | I-1.8 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._n3%29%29) |
| CS017-F07-HW4-3 | Suma armónica y armónica alternada hasta n | series | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| C311-F15-a1-10 | Factorial por recursión natural | recursión sobre naturales | ejercicio | 1 | puro | SICP 1.2.1 | I-1.8 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a0-8 | Sumar uno a cada elemento usando map predefinido | map | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a0-9 | Escribir un predicado de paridad para usarlo con map | map, predicados | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |

### Parte I, Capítulo 2 — Funciones y transparencia referencial (81)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CS2500-S23-HW1-3 | El mismo polinomio en forma de Horner; comparar con el anterior en varios valores | aritmética, funciones | tarea | 1 | puro | — | I-2.3 — dos expresiones intercambiables | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS017-F17-HW1-2 | Preguntas sobre funciones matemáticas (dominio, codominio) y describir funciones informales en esa notación | funciones matemáticas | pregunta | 1 | puro | — | I-2.4 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/01Homework-racket.pdf) |
| HtDP2e-ej-15 | Implicación lógica como función de dos booleanos | booleanos | ejercicio | 1 | puro | L-99 P46 | I-2.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun4%29%29) |
| HtDP2e-ej-28 | Buscar el precio de entrada que maximiza la ganancia del cine | composición | ejercicio | 2 | puro | — | I-2.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun6%29%29) |
| HtDP2e-ej-29 | Cambiar el modelo de costos del cine y comparar las dos versiones | composición | ejercicio | 1 | puro | — | I-2.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun7%29%29) |
| HtDP2e-ej-30 | Derivar una constante de otras (sensibilidad de la asistencia al precio) | constantes | ejercicio | 1 | puro | — | I-2.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._constant1%29%29) |
| HtDP2e-ej-457 | Meses que tarda en duplicarse un capital a interés mensual fijo | recursión numérica | ejercicio | 1 | puro | — | I-2.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3adouble-amount%29%29) |
| HtDP2e-mp-2.3 | Precio óptimo de entrada de un cine, compuesto de funciones pequeñas (asistencia, ingreso, costo, ganancia) | composición | ejemplo | 1 | puro | — | I-2.5 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3acomposing%29) |
| CS2500-S23-HW1-6 | Peso de la primera tarea reutilizando la función anterior | composición | tarea | 1 | puro | — | I-2.5 — definir por composición | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-HW2-4 | Implicación lógica sin and/or/not, con pruebas que cubren la tabla completa | booleanos | tarea | 1 | puro | HtDP2e-ej-15; L-99 P46 | I-2.5 — por enumeración | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw2.html) |
| CS2500-S23-Lab6-1 | Plantilla para naturales (cero o sucesor) | naturales, plantillas | lab | 1 | puro | — | I-2.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-3 | Paridad de un natural usando solo sub1, zero? y not | naturales, recursión | lab | 1 | puro | — | I-1.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-4 | Doble de un natural solo con add1 y sub1 | naturales, recursión | lab | 1 | puro | — | I-2.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-7 | Suma de naturales por recursión, sin + | naturales, recursión | lab | 1 | puro | — | I-1.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-8 | Producto de naturales por recursión, sin * | naturales, recursión | lab | 1 | puro | — | I-1.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-9 | Factorial con el producto recursivo anterior | naturales, recursión | lab | 1 | puro | — | I-2.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab10-mp1 | Potencia con exponente natural por multiplicación repetida (resuelto) | recursión | ejemplo | 1 | puro | SICP 1.2.4 | I-2.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| COMP210-S03-HW4-4 | ¿Es impar un natural? usando solo que n es impar si su predecesor no lo es | recursión sobre naturales | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw04.htm) |
| COMP210-S03-Lab04 | Naturales como datos inductivos (cero o sucesor) y su plantilla; ejemplos | recursión sobre naturales | lab | 1 | puro | — | I-2.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab04/) |
| CS017-F07-HW4-1 | Práctica: contar dígitos impares, juntar los dígitos pares en un número, cruzar dos listas en una posición | recursión sobre naturales | ejercicio | 2 | puro | — | I-1.8 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| CS017-F17-HW5-1 | Contar los dígitos impares de un natural | recursión sobre naturales | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/05EvenMoreRecursion-racket.pdf) |
| CS017-F17-Lab04 | Recursión sobre naturales: factorial, suma y producto con sucesor, tomar y descartar n, cruzar dos listas | recursión sobre naturales | lab | 1 | puro | L-99 P17 | I-1.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/04NatNum-racket.pdf) |
| C211-24-ps4 | Fechas con enumeraciones: mes siguiente, estación, formatos, días entre fechas y conversión inversa | enumeraciones, composición | tarea | 2 | adaptable: ej. 12 anima; el resto es puro | — | I-2.5 — composición y casos; muy buen banco | [ver](https://web.archive.org/web/20250712041555/https://legacy.cs.indiana.edu/classes/c211/ps4.html) |
| C311-F15-a1-12 | Fibonacci por recursión natural | recursión en árbol | ejercicio | 1 | puro | SICP 1.2.2 | I-1.8 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-F15-a1-15 | Resta por recursión natural | recursión sobre naturales | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a0-11 | Variante de la suma natural que recurre sobre el primer argumento | recursión sobre naturales | ejercicio | 1 | puro | — | I-2.7 | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a1-14 | División exacta por recursión natural | recursión sobre naturales | ejercicio | 1 | puro | — | I-1.8 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-21 | Trazar una aplicación anidada y una suma de aplicaciones: ¿se reutilizan resultados? | sustitución | pregunta | 1 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3astepper1%29%29) |
| HtDP2e-ej-22 | Trazar paso a paso la distancia al origen | sustitución | pregunta | 1 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._dr-step0%29%29) |
| HtDP2e-ej-23 | Seguir con una traza cómo se obtiene el primer carácter con substring | sustitución | pregunta | 1 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._dr-step2%29%29) |
| HtDP2e-ej-24 | Trazar la implicación lógica con verdadero y falso | sustitución | pregunta | 1 | puro | L-99 P46 | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._dr-step4%29%29) |
| HtDP2e-ej-25 | Encontrar con una traza el error de un cond con cláusulas solapadas | depuración | ejercicio | 2 | adaptable: ancho y alto numéricos | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._dr-step10%29%29) |
| HtDP2e-ej-26 | Predecir el valor de una inserción en cadena y confirmarlo con la traza | sustitución | pregunta | 1 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._dr-step10b%29%29) |
| HtDP2e-ej-48 | Trazar una función de premios definida con cond | sustitución | pregunta | 1 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond1%29%29) |
| HtDP2e-ej-49 | Trazar un cond dentro de otra expresión | sustitución | pregunta | 1 | adaptable: quitar el dibujo del cohete | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond1-nested%29%29) |
| HtDP2e-ej-121 | Evaluar paso a paso expresiones aritméticas y cond | sustitución | pregunta | 2 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3aeval1%29%29) |
| HtDP2e-ej-122 | Evaluar paso a paso aplicaciones de una función definida | sustitución | pregunta | 2 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3aeval%2Bdef1%29%29) |
| HtDP2e-ej-124 | Evaluar definiciones de constantes; error por usar una función antes de definirla | sustitución | pregunta | 2 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3adef-var-sem3%29%29) |
| HtDP2e-ej-438 | Explicar el MCD que prueba divisores hacia abajo y por qué empieza en el mínimo | MCD | pregunta | 2 | puro | L-99 P32 | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aexplain-structural-gcd%29%29) |
| HtDP2e-ej-439 | Medir el costo del MCD por búsqueda de divisores | MCD, costo | ejercicio | 1 | adaptable: contar pasos en vez de medir tiempo | L-99 P38 (idea) | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agcd-struct-time%29%29) |
| HtDP2e-ej-440 | Medir el costo del MCD de Euclides y comparar | MCD, costo | ejercicio | 1 | adaptable: contar pasos en vez de medir tiempo | L-99 P32 | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agcd-gen-time%29%29) |
| HtDP2e-ej-443 | Explicar por qué la plantilla estructural ingenua no sirve para el MCD | MCD | pregunta | 2 | puro | — | I-2.6 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agcd-structural1%29%29) |
| CS2500-F14-Ex1-2 | Predecir el resultado de un programa con estructura y cond | predicción | pregunta | 1 | puro | — | I-2.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| CS2500-F17-Ex1-1 | Predecir el resultado de un programa con estructuras y cond | predicción | pregunta | 1 | puro | — | I-2.6 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam1.pdf) |
| CS2500-S23-HW3-2 | Evaluar paso a paso tres programas clasificando cada paso (primitiva, definición, condicional) | modelo de sustitución | pregunta | 2 | puro | — | I-2.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw3.html) |
| CS2500-S23-Lab1-12 | Recorrer una evaluación con el Stepper | modelo de sustitución | lab | 1 | puro | — | I-2.6 — traza a mano | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab10-1 | Natural a cadena de dígitos dividiendo por 10 | recursión generativa | lab | 2 | puro | L-99 P95 (variante) | I-2.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| CS2500-S23-Lab10-mp2 | Potencia rápida por cuadrados sucesivos: recursión generativa (resuelto) | recursión generativa | ejemplo | 2 | puro | SICP 1.2.4; SICP ej. 1.16 | I-2.6 — argumento de terminación | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| COMP210-S03-HW1-2 | Evaluar a mano expresiones, incluidas una con error de tipo y una división por cero | evaluación, errores | pregunta | 1 | puro | — | I-2.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw01.htm) |
| COMP210-S03-HW4-3 | Evaluar a mano, paso por paso, el producto recursivo de una lista de dos elementos | sustitución, traza | pregunta | 1 | puro | — | I-2.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw04.htm) |
| COMP210-S03-Lab10 | Receta para recursión generativa: integración, MCD y función de Ackermann; terminación | recursión generativa | lab | 2 | puro | L-99 P32 | I-2.6 — MCD y terminación; la integración va a III | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab10/) |
| CS017-F07-HW4-6 | Máximo común divisor | recursión generativa | ejercicio | 1 | puro | L-99 P32 | I-2.6 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| CS017-F17-HW4-8 | Opcional: reglas de reescritura para or, and y cond, y qué se evalúa en cada caso | semántica, formas especiales | pregunta | 3 | puro | — | I-2.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| CS017-F18-HW2-2 | Hallar el valor de expresiones en un entorno dado de nombres y valores | entornos, evaluación | pregunta | 1 | puro | — | I-2.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/02WarmUp-racket.pdf) |
| C211-24-lab15c | Repaso final: potencia estructural frente a potencia generativa; interés compuesto | recursión generativa | lab | 2 | puro | SICP 1.2.4 | I-2.6 | [ver](https://web.archive.org/web/20241105163102/https://legacy.cs.indiana.edu/classes/c211/lab15.html) |
| C211-24-ps2a | Ej. 1–4: cubo de un número y cálculo paso a paso de su evaluación anidada | sustitución | tarea | 1 | puro | — | I-2.6 — trazas de sustitución escritas por el estudiante | [ver](https://web.archive.org/web/20241206194611/https://legacy.cs.indiana.edu/classes/c211/ps2.html) |
| C311-F15-a1-D2 | Potencia rápida por cuadrados (variante antigua) | recursión generativa | ejercicio | 2 | puro | SICP 1.2.4 | I-2.6 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-21 | Completar en una línea, sin lambda, una función tipo Collatz que siempre llega a 1 (desafío) | recursión generativa | ejercicio | 3 | puro | — | I-2.6 — terminación no demostrada: buen ejemplo de argumento de terminación | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| CS2500-S23-HW1-4 | Animar la diferencia entre ambos polinomios para "probar" su igualdad en muchos puntos | pruebas, gráficos | tarea | 2 | adaptable: devolver la lista de x donde difieren en vez de animar | — | I-2.7 — comparar con un razonamiento ecuacional | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-Lab6-10 | Cuadrado de un natural sin multiplicar, usando (n+1)² = n² + 2n + 1 | naturales, recursión | lab | 2 | puro | — | I-2.7 — justificar con álgebra | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| HtDP2e-ej-34 | Diseñar con la receta: primer carácter de una cadena | receta de diseño | ejercicio | 1 | puro | HtDP2e-ej-13 | I-2.8 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design1%29%29) |
| HtDP2e-ej-35 | Diseñar con la receta: último carácter de una cadena | receta de diseño | ejercicio | 1 | puro | HtDP2e-ej-14 | I-2.8 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design2%29%29) |
| HtDP2e-ej-37 | Diseñar con la receta: cadena sin su primer carácter | receta de diseño | ejercicio | 1 | puro | — | I-2.8 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design4%29%29) |
| HtDP2e-ej-38 | Diseñar con la receta: cadena sin su último carácter | receta de diseño | ejercicio | 1 | puro | — | I-2.8 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design5%29%29) |
| HtDP2e-ej-50 | Agregar pruebas hasta cubrir todas las cláusulas de un cond | cobertura de pruebas | ejercicio | 1 | puro | — | I-2.8 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond2%29%29) |
| HtDP2e-ej-110 | Versión verificada del área de un disco que exige números positivos | validación de entradas | ejercicio | 1 | adaptable: devolver #f en vez de error (error no es R5RS) | — | I-2.8 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3achecked2%29%29) |
| CS2500-F16-Ex1-3 | Casos de prueba y plantilla para clasificar números en tres intervalos | intervalos, plantillas | examen | 1 | puro | — | I-2.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam1.pdf) |
| CS2500-F16-Ex2-2a | Firma, propósito y ejemplos de una función sobre puntos (quitar y desplazar) | receta de diseño | examen | 1 | puro | — | I-2.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam2.pdf) |
| CS2500-F17-Ex1-4 | Encontrar dos errores en una función mal diseñada y dar pruebas que los muestren | pruebas, depuración | examen | 2 | puro | — | I-2.8 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam1.pdf) |
| CS2500-S23-HW2-3 | ¿Está un intervalo cerrado contenido en otro? Con casos degenerados y bordes | booleanos, intervalos | tarea | 2 | puro | — | I-2.8 — ejemplos de borde | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw2.html) |
| CS2500-S23-HW4-3a | Completar firma, propósito y pruebas de una suma de vectores 2D ya escrita | receta de diseño | tarea | 1 | puro | — | I-2.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| COMP210-S03-Ex1-1 | Preguntas breves: qué refleja de los datos recursivos la plantilla y si es código variante o invariante | plantillas | examen | 1 | puro | — | I-2.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam1.htm) |
| COMP210-S03-HW1-4 | Área de un rectángulo con contrato y propósito, más su evaluación paso a paso | receta, sustitución | ejercicio | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw01.htm) |
| COMP210-S03-Lab01 | Uso de DrScheme, evaluación paso a paso con el stepper y primera receta de diseño | receta de diseño | lab | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab01/) |
| CS017-F07-HW4-2 | Encontrar y corregir errores de una cuenta regresiva de dos en dos y agregarle chequeos | depuración | ejercicio | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| CS017-F17-HW4-7 | Escribir especificaciones (entrada, salida, casos) para tres procedimientos descritos informalmente | contratos | ejercicio | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| CS017-F17-HW6-6 | Encontrar casos que revelen errores (falso positivo en subsecuencia contigua; contraejemplo de subsecuencia creciente) | pruebas | pregunta | 2 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/06LambdaHOPs-racket.pdf) |
| CS017-F17-Lab02 | Procedimiento de dominio restringido, igualdad de funciones y diseño de casos de prueba (bordes, genéricos, enumerados) | pruebas, contratos | lab | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/02RacketIntro-racket.pdf) |
| C211-24-Lec4 | Clase 4: la receta de diseño | receta de diseño | lectura | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture4.html) |
| C211-24-Lec5 | Clase 5: método de la tabla para inferir una fórmula desde ejemplos | receta de diseño | lectura | 1 | puro | — | I-2.8 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture5.html) |
| C211-24-lab2 | Receta de diseño: cubo con ejemplos; composición de funciones de imágenes | receta de diseño | lab | 1 | adaptable: solo el ej. 1 es numérico | — | I-2.8 | [ver](https://web.archive.org/web/20241015222737/https://legacy.cs.indiana.edu/classes/c211/lab2.html) |

### Parte I, Capítulo 3 — Secuencias, conjuntos y funciones finitas (254)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| HtDP2e-ej-129 | Armar listas de ejemplo (planetas, platos, colores) y dibujar su diagrama de cajas | listas | ejercicio | 1 | puro | — | I-3.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist1%29%29) |
| HtDP2e-ej-130 | Dar un elemento de una lista de nombres y justificar qué valores pertenecen a esa definición de datos | definición de datos | pregunta | 1 | puro | — | I-3.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alists%29%29) |
| HtDP2e-ej-131 | Escribir la definición de datos de las listas de booleanos | definición de datos | ejercicio | 1 | puro | — | I-3.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist7%29%29) |
| HtDP2e-ej-136 | Comprobar con trazas las leyes de un `cons`, `first` y `rest` definidos a mano | leyes de car/cdr/cons | pregunta | 1 | puro | — | I-3.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3amy-cons-step%29%29) |
| HtDP2e-ej-171 | Representar un poema como lista de líneas y como lista de listas de palabras | listas de listas | ejercicio | 1 | adaptable: texto en el código, sin leer archivos | — | I-3.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._read-dd%29%29) |
| CS2500-S23-HW5-1a | Definición de datos y plantilla para listas de pelotas (posición y color) | listas de registros | tarea | 1 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-Lab5-1 | Definición de datos de lista de números con cons y vacía | listas | lab | 1 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-7 | Definición de datos de lista de pelotas | listas de registros | lab | 1 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-8 | Plantillas de pelota y de lista de pelotas, una llamando a la otra | plantillas | lab | 1 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-mp1 | Motivación: sumar puntajes de una tarea de largo variable | listas | ejemplo | 1 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-mp2 | Listas "hechas a mano" con dos estructuras (vacía y par) (resuelto) | listas, datos recursivos | ejemplo | 1 | puro | — | I-3.1 — leyes de cons | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-mp3 | Plantilla para esas listas a partir de cuatro preguntas (resuelto) | plantillas | ejemplo | 1 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab6-2 | Analogía entre operaciones de listas y de naturales; qué corresponde a first | naturales, listas | pregunta | 2 | puro | — | I-3.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| C211-24-Lec12 | Clase 12: datos de tamaño arbitrario | listas | lectura | 1 | puro | — | I-3.1 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture12.html) |
| C211-24-Lec14 | Clase 14: estructuras predefinidas (listas) | listas | lectura | 1 | puro | — | I-3.1 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture14.html) |
| HtDP2e-ej-132 | Predecir y comprobar el resultado de buscar un nombre fijo en una lista | búsqueda en listas | pregunta | 1 | puro | — | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._contains-flatt01%29%29) |
| HtDP2e-ej-133 | Comparar la versión con `or` y la versión con `cond` de la cláusula recursiva de una búsqueda | búsqueda en listas | pregunta | 1 | puro | — | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._contains-flatt02%29%29) |
| HtDP2e-ej-134 | `contiene?`: decidir si una cadena aparece en una lista, sin usar `member` | búsqueda en listas | ejercicio | 1 | puro | — | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._contains-flatt03%29%29) |
| HtDP2e-ej-135 | Traza paso a paso de una búsqueda en lista y de una variante en que el dato no está | traza de sustitución | pregunta | 1 | puro | — | I-3.2 — traza como en 2.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3acontains-step%29%29) |
| HtDP2e-ej-142 | Primer elemento que no cumple una medida, o #f si no hay (resultado "X o falso") | búsqueda en listas | ejercicio | 2 | adaptable: pares (ancho alto) en vez de imágenes | — | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3alist-image%29%29) |
| HtDP2e-ej-189 | Búsqueda en lista ordenada que se detiene apenas pasa el valor buscado | búsqueda en listas | ejercicio | 1 | puro | — | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3asort2%29%29) |
| HtDP2e-ej-192 | Justificar `ultimo` sobre listas de al menos un elemento; ejemplos y pruebas | seleccionar | ejercicio | 1 | puro | L-99 P01 | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._render-poly-last%29%29) |
| HtDP2e-ej-395 | Tomar los primeros n elementos y descartar los primeros n | dos entradas | ejercicio | 1 | puro | L-99 P17 (parcial) | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adrop-take%29%29) |
| HtDP2e-mp-8.3 | Ejemplo resuelto: ¿contiene una lista de contactos un nombre dado? | búsqueda en listas | ejemplo | 1 | puro | — | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| HtDP2e-mp-23.3 | Ejemplo resuelto: n-ésimo elemento, recorriendo a la vez el número y la lista | dos entradas | ejemplo | 1 | puro | L-99 P03 | I-3.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html) |
| CS2500-S23-HW5-1f | ¿Aparece una pelota dada en la lista? | listas, pertenencia | tarea | 1 | puro | — | I-3.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW9-6 | Dados los números de página iniciales de cada volumen, en qué volumen está una página | listas, búsqueda | tarea | 2 | puro | — | I-3.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-Lab6-mp1 | Cadenas de una lista que no son prefijo de ninguna de otra lista (resuelto) | dos listas | ejemplo | 2 | puro | — | I-3.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| COMP210-S03-HW6-2 | Elemento n-ésimo de una lista, o falso si no existe | dos entradas | ejercicio | 1 | puro | L-99 P03 | I-3.2 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw06.htm) |
| CS017-F17-HW4-2 | Pertenencia de un entero a una lista y recurrencia de su costo | pertenencia, costo | ejercicio | 1 | puro | — | I-3.2 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| C311-F24-a1 | Versión otoño 2024 de a1: reemplaza filter por quitar-si (elementos que no cumplen) y mantiene el resto | recursión | tarea | 2 | puro | C311-a1 | I-3.5 | [ver](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/a1.html) |
| C311-a1 | Recursión natural sobre listas y naturales; primeras abstracciones de orden superior | recursión | tarea | 2 | puro | L-99 P03, P05, P22 | I-3.2 — tarea completa reparte entre caps. 3 y 5 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-3 | Quitar solo la primera aparición de un símbolo | seleccionar | ejercicio | 1 | puro | — | I-3.2 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-7 | Índice (desde 0) de un elemento en una lista | seleccionar | ejercicio | 1 | puro | — | I-3.2 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a2-1 | Completar list-ref con un auxiliar que avanza n colas | seleccionar | ejercicio | 1 | puro | L-99 P03 | I-3.2 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| HtDP2e-ej-180 | Texto completo del editor sin la primitiva de unir caracteres | concatenar e invertir | ejercicio | 2 | puro | — | I-3.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._list-edit2._%28exercise._editor-implode-manually%29%29) |
| HtDP2e-ej-193 | Cerrar un polígono de dos maneras: agregando el último al frente o el primero al final | concatenar | ejercicio | 2 | adaptable: devolver la lista de segmentos | — | I-3.3 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3adraw-poly0%29%29) |
| HtDP2e-ej-391 | Rediseñar la concatenación analizando los casos de ambas listas y simplificar | dos listas | ejercicio | 2 | puro | — | I-3.3 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3areplace-eol-simp%29%29) |
| HtDP2e-ej-394 | Mezclar dos listas ordenadas en una ordenada, conservando repetidos | dos listas | ejercicio | 1 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3amerge%29%29) |
| CS2500-F14-Ex1-3c | Agregar una nota al final de una lista | listas | examen | 1 | puro | — | I-3.3 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| COMP210-S03-HW6-3 | Intercalar dos listas de cualquier longitud, con comportamiento definido cuando difieren | dos listas | ejercicio | 2 | puro | — | I-3.3 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw06.htm) |
| CS017-F07-HW4-4 | Tomar y descartar los primeros n elementos | dos entradas | ejercicio | 1 | puro | L-99 P17 | I-3.3 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| CS017-F17-HW3-5 | Desafío: partir una lista de enteros con separadores en palabras y volver a unirlas; propiedad de ida y vuelta | listas de listas | ejercicio | 3 | puro | — | I-3.3 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/03Recursion-racket.pdf) |
| CS017-F17-HW4-3 | Concatenar dos listas y recurrencia de su costo | concatenar, costo | ejercicio | 1 | puro | — | I-3.3 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| CS017-F17-HW7-1 | Sublista más larga cuyos extremos son iguales (o vacía) | sublistas | ejercicio | 2 | puro | — | I-3.3 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/07Subsets-racket.pdf) |
| C211-24-Lec21 | Clase 21: procesar dos datos a la vez | dos entradas | lectura | 2 | puro | — | I-3.3 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture21.html) |
| C311-a1-8 | Concatenar dos listas sin append predefinido | concatenar | ejercicio | 1 | puro | SICP 2.2.1 | I-3.3 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-9 | Invertir una lista | concatenar | ejercicio | 1 | puro | L-99 P05; SICP ej. 2.18 | I-3.3 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-137 | Explicar por qué las plantillas de dos funciones distintas sobre listas coinciden | plantilla de lista | pregunta | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._list0%29%29) |
| HtDP2e-ej-138 | `suma` de una lista de montos positivos, con definición de datos y traza | reducir | ejercicio | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._list-sum1%29%29) |
| HtDP2e-ej-139 | `todos-positivos?` sobre una lista de números, como chequeo de pertenencia a otra definición | reducir | ejercicio | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._list-sum2%29%29) |
| HtDP2e-ej-140 | `todos-verdaderos?` y `alguno-verdadero?` sobre listas de booleanos | reducir | ejercicio | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._list-and%29%29) |
| HtDP2e-ej-141 | Juntar una lista de cadenas en una sola completando la plantilla y eligiendo el combinador | reducir | ejercicio | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._list-string%29%29) |
| HtDP2e-ej-143 | Promedio que trata aparte la lista vacía | listas no vacías | ejercicio | 1 | adaptable: devolver #f en lugar de señalar un error | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._average-0%29%29) |
| HtDP2e-ej-144 | Argumentar si suma y cantidad sirven sin cambios para listas no vacías | listas no vacías | pregunta | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._nelist2%29%29) |
| HtDP2e-ej-146 | `cantidad` para listas no vacías y completar el promedio | listas no vacías | ejercicio | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._nelist0%29%29) |
| HtDP2e-ej-147 | Definición de datos de listas no vacías de booleanos y rehacer las funciones del 140 | listas no vacías | ejercicio | 1 | puro | HtDP2e-ej-140 | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._nelist1%29%29) |
| HtDP2e-ej-148 | Discutir si conviene una definición de lista que admita la vacía o una no vacía | definición de datos | pregunta | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._nelist3%29%29) |
| HtDP2e-ej-172 | Juntar líneas de palabras en una cadena con espacios y saltos de línea | listas de listas | ejercicio | 2 | adaptable: devolver la cadena, sin escribir archivos | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._collapse%29%29) |
| HtDP2e-ej-175 | Contar caracteres, palabras y líneas de un texto (como `wc`) | reducir | ejercicio | 2 | adaptable: texto como lista de líneas | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._wc%29%29) |
| HtDP2e-ej-195 | Contar las palabras de un diccionario que empiezan con una letra dada | reducir | ejercicio | 1 | adaptable: diccionario chico en el código | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3adictionary1%29%29) |
| HtDP2e-ej-398 | Valor de una combinación lineal dados coeficientes y valores de las variables | dos listas | ejercicio | 1 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3apolyn%29%29) |
| HtDP2e-ej-419 | Sumar una lista de inexactos de magnitudes muy distintas en distinto orden | números inexactos | ejercicio | 2 | puro | — | I-3.4 | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3ajanus%29%29) |
| CS2500-F17-Ex1-5 | Velocidad máxima de un trineo: mínimo entre el tope del trineo y los perros | datos recursivos, reducir | examen | 2 | puro | — | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam1.pdf) |
| CS2500-S23-HW5-1b | Contar las pelotas de una lista | listas | tarea | 1 | puro | L-99 P04 | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW6-2 | ¿Todas las cadenas son más largas que n? | listas, reducir | tarea | 1 | puro | — | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-HW9-1 | ¿Aparece una cadena una cantidad par de veces? Contando | listas | tarea | 1 | puro | — | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-Lab5-2 | Suma de una lista de números | listas, reducir | lab | 1 | puro | — | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-3 | Promedio de una lista de números | listas, reducir | lab | 1 | puro | — | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-mp4 | Suma sobre las listas hechas a mano (resuelto) | listas, reducir | ejemplo | 1 | puro | — | I-3.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| COMP210-S03-HW3-1 | Definición de datos de lista de números y cuatro funciones: suma, ¿algún negativo?, ¿todos no negativos?, contar múltiplos | listas, plantilla | ejercicio | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw03.htm) |
| COMP210-S03-Lab03 | Muchos ejercicios cortos sobre listas, todos con la misma plantilla | listas | lab | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab03/) |
| CS017-F07-HW3 | Recursión sobre listas y naturales [solo título] | recursión | tarea | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab03 | Recursión [solo título] | recursión | lab | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW4-5 | Contar cuántas posiciones coinciden en dos listas hasta el primer desacuerdo | dos listas | ejercicio | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| CS017-F17-Lab03 | Evaluar a mano una recursión; sumar y multiplicar listas; corregir una palabra; duplicar elementos; agenda (último, todos menos el último) | recursión sobre listas | lab | 1 | puro | L-99 P14 | I-3.4 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/03Recursion-racket.pdf) |
| C211-24-Lec13 | Clase 13: más autorreferencia | recursión estructural | lectura | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture13.html) |
| C211-24-lab6 | Trenes de vagones como dato autorreferente: largo, peso, ¿lleva pasajeros?, solo carga | recursión estructural | lab | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/20240918181615/https://legacy.cs.indiana.edu/classes/c211/lab6.html) |
| C211-24-ps7b | Gráficos de tortuga: longitud de un paso y de un recorrido, mover la tortuga, repetir recorridos | listas de registros | tarea | 2 | adaptable: se calculan posiciones, no se dibuja | — | I-3.4 | [ver](https://web.archive.org/web/20250122232204/https://legacy.cs.indiana.edu/classes/c211/ps7.html) |
| C311-F15-a1-4 | Contar apariciones de un símbolo marcador en una lista | reducir | ejercicio | 1 | puro | — | I-3.4 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-13 | Valor de un binario dado como lista de bits del menos significativo al más | reducir | ejercicio | 2 | puro | — | I-3.4 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-158 | Paso de reloj que sube los disparos y descarta los que salieron del lienzo | transformar y filtrar | ejercicio | 2 | adaptable: lista de alturas; devolver la lista siguiente | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._shots3%29%29) |
| HtDP2e-ej-161 | Nómina: pasar ejemplos a pruebas y llevar la tarifa a una constante única | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._raises%29%29) |
| HtDP2e-ej-162 | Validar que ninguna cantidad de horas supere un tope | transformar | ejercicio | 1 | adaptable: devolver #f en lugar de señalar un error | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._fraud%29%29) |
| HtDP2e-ej-163 | Convertir una lista de temperaturas de Fahrenheit a Celsius | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._convert.F.C%29%29) |
| HtDP2e-ej-164 | Convertir montos de dólares a euros y generalizar con la tasa como parámetro | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._convert.D.M%29%29) |
| HtDP2e-ej-165 | Sustituir una cadena por otra en toda una lista; generalizar | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._subst%29%29) |
| HtDP2e-ej-173 | Quitar los artículos de un texto conservando líneas y palabras | listas de listas | ejercicio | 2 | adaptable: texto como lista de líneas en el código | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._no-articles%29%29) |
| HtDP2e-ej-174 | Codificar un texto con números de tres cifras por letra | listas de listas | ejercicio | 2 | adaptable: texto en el código | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._encode%29%29) |
| HtDP2e-ej-191 | Adaptar un ejemplo de dibujar polígono a unir puntos | polígonos | ejercicio | 1 | adaptable: devolver la lista de segmentos | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._connect-dots-ex%29%29) |
| HtDP2e-ej-194 | Generalizar una función auxiliar agregándole un parámetro extra | generalizar auxiliares | ejercicio | 2 | adaptable: devolver la lista de segmentos | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3adraw-poly1%29%29) |
| HtDP2e-ej-210 | Pasar una lista de palabras a una lista de cadenas | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3awords2strings%29%29) |
| HtDP2e-ej-388 | Salarios semanales a partir de listas paralelas de empleados y de horas trabajadas | dos listas, registros | ejercicio | 2 | puro | — | I-3.5 — struct → lista | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aweekly-wage%29%29) |
| HtDP2e-ej-389 | Combinar listas paralelas de nombres y teléfonos en registros | dos listas | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3azip%29%29) |
| HtDP2e-ej-396 | Ahorcado: actualizar la palabra parcialmente descubierta con una letra arriesgada | dos listas | ejercicio | 2 | adaptable: solo la función de comparación, sin big-bang | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3ahangman-list%29%29) |
| HtDP2e-ej-421 | ¿Qué ocurre al agrupar en trozos de tamaño 0? | terminación | pregunta | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3abundle-loops%29%29) |
| HtDP2e-ej-422 | Partir una lista en trozos de tamaño n y definir el agrupamiento por composición | recursión generativa | ejercicio | 2 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3abundle-from-abstraction%29%29) |
| HtDP2e-ej-423 | Partir una cadena en trozos de n caracteres usando subcadenas | recursión generativa, cadenas | ejercicio | 2 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3astring-bundle%29%29) |
| HtDP2e-ej-433 | Versión del agrupamiento que siempre termina (error si n es 0) | terminación | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aterminate-bundle%29%29) |
| HtDP2e-ej-452 | Propósitos de las funciones que separan la primera línea de un texto | recursión generativa | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afile-lines-purpose%29%29) |
| HtDP2e-ej-453 | Tokenizar una lista de caracteres: descartar espacios y agrupar letras en palabras | análisis léxico | ejercicio | 2 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aparse-words%29%29) |
| HtDP2e-ej-454 | Armar una matriz n×n (lista de filas) desde una lista de n² números | recursión generativa | ejercicio | 1 | puro | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3amatrix-gen%29%29) |
| HtDP2e-mp-11.4 | Ejemplo resuelto: dibujar un polígono, auxiliar que generaliza | polígonos | ejemplo | 2 | adaptable: devolver la lista de segmentos | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| HtDP2e-mp-11.4-b | Ejemplo resuelto: unir una serie de puntos | polígonos | ejemplo | 2 | adaptable: devolver la lista de segmentos | — | I-3.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| HtDP2e-mp-25.1 | Ejemplo resuelto: agrupar una lista de caracteres en trozos de n (recursión generativa) | recursión generativa | ejemplo | 2 | puro | — | I-3.5 — primera recursión generativa sobre listas | [ver](https://htdp.org/2026-5-28/Book/part_five.html) |
| HtDP1e-ext-5 | Sec. 10.3: listas de figuras que se mueven juntas | listas de registros | ejercicio | 2 | adaptable: trasladar la lista de figuras | — | I-3.5 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-14.html#node_sec_10.3) |
| CS2500-F16-Ex2-2c | Resolver la misma sin abstracciones (recursión explícita) | listas | examen | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam2.pdf) |
| CS2500-S23-HW5-1c | Lista de las coordenadas x de las pelotas | listas | tarea | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW5-1e | Quedarse con las pelotas dentro de una grilla de 300×300 | listas, filtrar | tarea | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW5-2b | Pasar el siguiente texto oculto a visible en cada tic | world, listas | tarea | 2 | adaptable: el estado es (visibles pendientes) como listas de cadenas | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW6-1 | Quedarse con las cadenas más cortas que n | listas, filtrar | tarea | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-HW6-3 | Sumar n a cada número de una lista | listas, transformar | tarea | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-HW6-4 | Dividir n por cada elemento; marcar con un símbolo las divisiones por cero | listas, casos | tarea | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-HW6-7 | Ejercicios de todas las entregas que vencen antes de una fecha | listas de registros, fechas | tarea | 2 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-Lab5-13 | Quitar de la lista las pelotas que salieron de la pantalla | listas, filtrar | lab | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-14 | Mover todas las pelotas de una lista | listas, transformar | lab | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-15 | Aplicar la gravedad a todas las pelotas | listas, transformar | lab | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab6-15 | Agregar un anillo de tamaño 0 donde se hace clic | world, listas | lab | 1 | adaptable: función pura de estado y posición | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-16 | Hacer crecer todos los anillos en cada tic | listas, transformar | lab | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab10-3 | Rotar todas las direcciones de un camino | listas, transformar | lab | 1 | puro | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| CS2500-S23-Lab10-5 | Dibujar un camino de segmentos sobre una escena | imágenes | lab | 2 | adaptable: devolver la lista de puntos visitados | — | I-3.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| COMP210-S03-HW4-1 | Elevar al cuadrado cada número; sustituir un número por otro en toda la lista | transformar listas | ejercicio | 1 | puro | HtDP2e-ej-165 | I-3.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw04.htm) |
| CS017-F07-HW4-5 | Invertir pares de una lista | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| CS017-F17-HW3-1 | Quedarse solo con los impares de una lista de enteros | filtrar sin orden superior | ejercicio | 1 | puro | — | I-3.5 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/03Recursion-racket.pdf) |
| CS017-F17-HW3-2 | Sumar 1 a cada elemento de una lista de enteros | transformar | ejercicio | 1 | puro | HtDP2e-ej-236 | I-3.5 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/03Recursion-racket.pdf) |
| CS017-F17-HW4-1 | Práctica: quedarse con los positivos; tomar elementos hasta el primer cero | recursión sobre listas | ejercicio | 1 | puro | — | I-3.5 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| CS017-F17-HW5-3 | Invertir cada par de una lista de pares de cadenas; variante que alterna | transformar | ejercicio | 1 | puro | — | I-3.5 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/05EvenMoreRecursion-racket.pdf) |
| C211-24-lab7 | Mensajes secretos con ROT13 sobre listas de caracteres | transformar listas | lab | 1 | adaptable: textos en el código en vez de archivos | — | I-3.5 | [ver](https://web.archive.org/web/20240724172343/https://legacy.cs.indiana.edu/classes/c211/lab7.html) |
| C311-a1-2 | Insertar un símbolo delante de cada aparición de otro | transformar listas | ejercicio | 1 | puro | — | I-3.5 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-6 | Emparejar elemento a elemento dos listas, truncando la más larga | listas paralelas | ejercicio | 1 | puro | — | I-3.5 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-145 | `ordenada-desc?` sobre una lista no vacía, eligiendo el combinador con una tabla de ejemplos | comparar | ejercicio | 2 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._nelist4%29%29) |
| HtDP2e-ej-149 | `copiar n x` por recursión sobre naturales; qué pasa con argumentos no naturales | recursión sobre naturales | pregunta | 1 | puro | L-99 P15 (parecido) | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._n1%29%29) |
| HtDP2e-ej-152 | Fila y columna de n copias de una figura | recursión sobre naturales | ejercicio | 1 | adaptable: n copias de un símbolo en una lista | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3acol-row%29%29) |
| HtDP2e-ej-186 | Probar un ordenamiento con un predicado de propiedad y detectar una implementación tramposa | pruebas por propiedades | ejercicio | 2 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3asort0%29%29) |
| HtDP2e-ej-190 | Todos los prefijos y todos los sufijos de una lista | generar | ejercicio | 2 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aprefix-bsl%29%29) |
| HtDP2e-ej-212 | Definir listas de palabras y escribir el ejemplo de reordenamientos de dos letras | permutaciones | ejercicio | 1 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3apermutations1%29%29) |
| HtDP2e-ej-213 | Insertar una letra en todas las posiciones de cada palabra de una lista | permutaciones | ejercicio | 3 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3apermutations%29%29) |
| HtDP2e-ej-214 | Integrar los reordenamientos en el buscador de anagramas | permutaciones | ejercicio | 2 | adaptable: diccionario chico en el código | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3apermutations2%29%29) |
| HtDP2e-ej-262 | Matriz identidad n×n como lista de listas | generar | ejercicio | 2 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3alocal-for-diagonal%29%29) |
| HtDP2e-ej-387 | Producto cartesiano de una lista de símbolos y una de números | dos listas | ejercicio | 1 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3across%29%29) |
| HtDP2e-ej-400 | ¿Es una secuencia de ADN prefijo de otra? y qué elemento sigue al prefijo | dos listas | ejercicio | 1 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adna-prefix%29%29) |
| HtDP2e-ej-420 | Generar una serie oscilante y comparar sus sumas exactas e inexactas | números inexactos | ejercicio | 2 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3ajanus2%29%29) |
| HtDP2e-mp-11.3 | Ejemplo resuelto: ordenamiento por inserción con auxiliar recursiva | ordenamiento | ejemplo | 2 | puro | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| HtDP2e-mp-12.3 | Ejemplo resuelto: anagramas de una palabra que están en un diccionario | permutaciones | ejemplo | 3 | adaptable: diccionario chico en el código | — | I-3.6 | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| HtDP1e-ext-6 | Sec. 11.3: generar listas de números al azar con recursión sobre naturales para probar funciones | generar listas, azar | ejercicio | 2 | adaptable: semilla explícita en lugar de random | L-99 P23 | I-3.7 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-15.html#node_sec_11.3) |
| CS2500-S23-Lab6-5 | Lista descendente de n a 0 | naturales, generar | lab | 1 | puro | L-99 P22 (variante) | I-3.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-6 | Lista con una cadena repetida n veces | naturales, generar | lab | 1 | puro | — | I-3.6 — repetir | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-17 | Rediseñar el dibujo del anillo como círculos concéntricos por recursión sobre el radio | naturales, imágenes | lab | 2 | adaptable: lista de radios concéntricos | — | I-3.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| COMP210-S03-Ex1-3 | Lista de divisores de un natural hasta una cota dada | recursión sobre naturales | examen | 2 | puro | — | I-3.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam1.htm) |
| COMP210-S03-Ex2-3 | Curva de Koch por recursión generativa | fractales | examen | 3 | adaptable: devolver la lista de segmentos en vez de dibujar | — | I-3.6 — generar segmentos; la versión gráfica queda fuera | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam2.scm) |
| COMP210-S03-HW4-5 | A partir de un natural n, generar la lista de figuras n, n-1, ..., 0 (bandas o círculos concéntricos) | generar listas | ejercicio | 2 | adaptable: devolver la lista de figuras como datos, sin dibujar | — | I-3.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw04.htm) |
| CS017-F07-Lab04 | Números primos y análisis sintáctico [solo título] | primos | lab | 2 | puro | L-99 P31 | I-3.6 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW5-2 | Lista de k naturales consecutivos a partir de n | generar listas | ejercicio | 1 | puro | L-99 P22 | I-3.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/05EvenMoreRecursion-racket.pdf) |
| C311-F15-a1-D3 | De natural a lista de bits, inversa de a1-13 (variante antigua) | generar listas | ejercicio | 2 | puro | — | I-3.6 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-1 | Lista descendente de un natural hasta cero | generar listas | ejercicio | 1 | puro | L-99 P22 | I-3.6 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-10 | Repetir n veces la secuencia completa de una lista | generar listas | ejercicio | 1 | puro | — | I-3.6 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-260 | Medir cuánto mejora el mínimo al nombrar la llamada recursiva | rendimiento | ejercicio | 2 | adaptable: contar pasos en vez de medir tiempo | HtDP2e-ej-238 | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabs-min-max-local%29%29) |
| HtDP2e-ej-424 | Dibujar a mano el árbol de llamadas de quicksort para una lista dada | quicksort | pregunta | 1 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquicksort-hand%29%29) |
| HtDP2e-ej-425 | Propósitos de las funciones de partición de quicksort | quicksort | ejercicio | 1 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-purpose%29%29) |
| HtDP2e-ej-426 | Agregar a quicksort el caso trivial de un elemento y contar pasos ahorrados | quicksort | ejercicio | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-terminal%29%29) |
| HtDP2e-ej-427 | Quicksort híbrido que pasa a inserción bajo un umbral de longitud | quicksort | ejercicio | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-switch%29%29) |
| HtDP2e-ej-428 | Corregir el quicksort que pierde los elementos repetidos | quicksort | ejercicio | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-drop%29%29) |
| HtDP2e-ej-431 | Responder las preguntas de la receta generativa para el agrupamiento y quicksort | recursión generativa | pregunta | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agen-fun-instance1%29%29) |
| HtDP2e-ej-432 | Generar una posición al azar distinta de la dada; unificar y justificar el diseño | recursión generativa, azar | ejercicio | 2 | adaptable: azar con semilla explícita | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aworm5-explained%29%29) |
| HtDP2e-ej-434 | ¿Qué falla si la partición de quicksort incluye los iguales al pivote? | terminación | pregunta | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-non-terminate%29%29) |
| HtDP2e-ej-435 | Robustecer la terminación de quicksort sacando el pivote antes de partir | terminación | ejercicio | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-terminates%29%29) |
| HtDP2e-ej-436 | Argumento de terminación para la generación de una posición al azar | terminación | pregunta | 2 | adaptable: azar con semilla explícita | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aworm5-terminated%29%29) |
| HtDP2e-ej-441 | Evaluar quicksort a mano contando llamadas recursivas y concatenaciones; caso ordenado | quicksort, costo | ejercicio | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-time1%29%29) |
| HtDP2e-ej-442 | Comparar inserción y quicksort en listas grandes y armar un ordenamiento híbrido | ordenamiento, costo | ejercicio | 3 | adaptable: contar pasos; listas generadas con semilla | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-time2%29%29) |
| HtDP2e-ej-484 | Evaluar a mano el mínimo con definición local y argumentar su orden lineal | costo | ejercicio | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/i5-6.html#%28counter._%28exercise._ex~3aorder-of-0%29%29) |
| HtDP2e-ej-486 | Encontrar las constantes que muestran que n²+n es del orden de n² | orden de crecimiento | ejercicio | 1 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/i5-6.html#%28counter._%28exercise._ex~3abig-o1%29%29) |
| HtDP2e-ej-487 | Comparar dos funciones lineales con constantes distintas; cuál conviene en tamaños chicos | orden de crecimiento | pregunta | 1 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/i5-6.html#%28counter._%28exercise._ex~3abig-o2%29%29) |
| HtDP2e-ej-488 | Decidir cuál de dos funciones dadas está en el orden de la otra | orden de crecimiento | pregunta | 1 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/i5-6.html#%28counter._%28exercise._ex~3abig-o3%29%29) |
| HtDP2e-ej-490 | Fórmula del costo de la conversión relativa→absoluta sin acumulador | costo | ejercicio | 2 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3arel-abs-.O%29%29) |
| HtDP2e-ej-493 | Argumentar que invertir sin acumulador es cuadrático | costo | ejercicio | 1 | puro | L-99 P05 | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3ainvert-.O%29%29) |
| HtDP2e-ej-494 | ¿Necesita acumulador el ordenamiento por inserción? | acumulador | pregunta | 1 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3aneed-accu%29%29) |
| HtDP2e-ej-495 | Completar la evaluación a mano de la suma con acumulador; orden de las sumas | acumulador | ejercicio | 1 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3asum-accu-inex%29%29) |
| HtDP2e-ej-496 | Calcular el valor del acumulador en un punto dado del recorrido (invariante) | invariante | pregunta | 1 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afactorial-inv%29%29) |
| HtDP2e-ej-497 | Comparar el costo del factorial con y sin acumulador | acumulador, costo | ejercicio | 1 | adaptable: contar pasos en vez de medir tiempo | SICP 1.2.1 | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3atime-factorial%29%29) |
| HtDP2e-ej-499 | Producto de una lista con acumulador e invariante explícito | acumulador | ejercicio | 1 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3api-accu%29%29) |
| HtDP2e-ej-500 | Longitud de una lista con acumulador; cálculos pendientes | acumulador | ejercicio | 1 | puro | L-99 P04 | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3alength-accu%29%29) |
| HtDP2e-ej-501 | Sumar un natural a pi sin usar + con acumulador | acumulador | ejercicio | 1 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3aadd-pi-accu%29%29) |
| HtDP2e-ej-502 | Espejar una lista alrededor de su último elemento con acumulador | acumulador | ejercicio | 2 | puro | L-99 P06 (idea) | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3apalindrome%29%29) |
| HtDP2e-ej-503 | Rotar filas de una matriz hasta que la primera no empiece con 0, con acumulador | acumulador | ejercicio | 2 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3agauss-fast%29%29) |
| HtDP2e-ej-504 | Convertir una lista de dígitos en número con acumulador | acumulador | ejercicio | 1 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3ato10%29%29) |
| HtDP2e-ej-505 | ¿Es primo un natural? con acumulador de candidatos a divisor | acumulador | ejercicio | 2 | puro | L-99 P31 | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3ais-prime%29%29) |
| HtDP2e-ej-510 | Reacomodar palabras en líneas de ancho máximo (como fmt) | acumulador, texto | proyecto | 3 | adaptable: lista de palabras → lista de líneas, sin archivos | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._accu-edit._%28exercise._ex~3afmt%29%29) |
| HtDP2e-ej-518 | Argumentar que un cons que guarda la longitud es de tiempo constante | costo, representación | pregunta | 1 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3aconstant-time-length%29%29) |
| HtDP2e-ej-519 | ¿Conviene encarecer todo cons para tener longitud constante? | costo, representación | pregunta | 2 | puro | — | I-3.10 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3aextra-cost-cons%29%29) |
| HtDP2e-mp-31.1 | Ejemplo resuelto: convertir distancias relativas entre puntos en absolutas (motiva el acumulador) | acumulador | ejemplo | 2 | puro | — | I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html) |
| HtDP1e-ext-15 | Sec. 32.1: acumuladores sobre árboles genealógicos (ancestros con una propiedad) y sobre expresiones | acumulador en árboles | ejercicio | 3 | puro | — | I-4.4 — o I-4.2 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-40.html#node_sec_32.1) |
| CS2500-S23-HW4-3b | Vector aleatorio dentro de rangos; cómo probar una función aleatoria | azar | tarea | 2 | adaptable: semilla explícita (generador puro) | L-99 P23 (idea) | I-3.7 — estado explícito | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW9-2 | La misma pregunta alternando un booleano en cada aparición | listas, acumulador | tarea | 2 | puro | — | I-3.7 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-Lab8-8 | Elegir un elemento al azar de una lista no vacía | azar | lab | 1 | adaptable: semilla explícita | L-99 P23 (idea) | I-3.7 — estado explícito | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| COMP210-S03-Ex1-5 | Convertir una lista de dígitos en el número que representan con acumulación hacia adelante | acumulador | examen | 2 | puro | HtDP2e-ej-504 | I-3.7 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam1soln.htm) |
| COMP210-S03-HW4-6 | Máximo de una lista de dos maneras: recursión natural y estilo acumulador | acumulador | ejercicio | 2 | puro | — | I-3.7 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw04.htm) |
| COMP210-S03-HW7-1 | Reescribir un ordenamiento por mezcla ocultando sus auxiliares con definiciones locales y evitando cálculos repetidos | definiciones locales, mergesort | ejercicio | 2 | puro | HtDP2e-ej-394 | I-3.10 — local → define interno | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw07.htm) |
| COMP210-S03-Lab05 | Repaso del examen; invertir una lista con y sin acumulador | acumulador | lab | 2 | puro | L-99 P05 | I-3.7 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab05/) |
| COMP210-S03-Lab09 | Comparar empíricamente inserción, mezcla y quicksort sobre distintas entradas | complejidad | lab | 2 | adaptable: contar comparaciones en vez de medir tiempo | L-99 P38 | I-3.10 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab09/) |
| CS017-F07-HW9 | Tipos abstractos y acumuladores [solo título] | TAD, acumulador | tarea | 2 | puro | — | I-3.7 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab06 | Ordenamiento y divide y vencerás [solo título] | ordenamiento | lab | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab11 | Análisis de costo [solo título] | complejidad | lab | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW3-3 | Justificar con álgebra cuándo una función crece más rápido que otra | crecimiento, O grande | pregunta | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/03Recursion-racket.pdf) |
| CS017-F17-HW3-4 | Tabla comparando funciones salvo constantes | O grande | pregunta | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/03Recursion-racket.pdf) |
| CS017-F17-HW5-6 | Recurrencias y forma cerrada del costo de agregar al final y de invertir lentamente | costo, recurrencias | pregunta | 2 | puro | L-99 P05 | I-3.10 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/05EvenMoreRecursion-racket.pdf) |
| CS017-F17-Lab10 | Ordenamientos (OCaml) [solo título] | ordenamiento | lab | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/10Sort-ocaml.pdf) |
| CS017-F18-HW2-8 | Para pares de funciones, hallar el menor n a partir del cual una supera siempre a la otra | crecimiento de funciones | pregunta | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/02WarmUp-racket.pdf) |
| CS017-F18-HW12 | Recursión de cola y análisis de costo (OCaml) [solo título, no archivado] | recursión de cola | tarea | 2 | puro | — | I-3.7 | [ver](https://web.archive.org/web/20181230223648/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| C211-24-Lec22 | Clase 22: ordenamiento por mezcla | ordenamiento | lectura | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture22.html) |
| C211-24-Lec23 | Clase 23: ordenamiento rápido | recursión generativa | lectura | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture23.html) |
| C211-24-Lec25 | Clase 25: acumuladores | acumulador | lectura | 2 | puro | — | I-3.7 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture25.html) |
| C211-24-Lec30 | Clase 30: ¿cuánto tarda? (costo de cómputo) | complejidad | lectura | 2 | puro | — | I-3.10 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture30.html) |
| C211-24-ps12 | Acumuladores sobre naturales, listas y árboles: numerar, producto, impuestos, robot, publicidad contigua, sumas de camino, subte, rutas | acumulador | tarea | 2 | puro | HtDP2e Parte VI | I-3.7 — ej. 9–11 van a 4.2 y 4.7 | [ver](https://web.archive.org/web/20241105145948/https://legacy.cs.indiana.edu/classes/c211/ps12.html) |
| C311-F15-a1-D1 | Factorial con acumulador y recursión de cola (variante antigua) | recursión de cola | ejercicio | 1 | puro | SICP 1.2.1 | I-3.7 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a2-14 | Factorial con recursión de cola (desafío) | recursión de cola | ejercicio | 1 | puro | SICP 1.2.1 | I-3.7 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| HtDP2e-ej-160 | Agregar un elemento a un conjunto con dos representaciones (con y sin repetidos) | conjuntos | ejercicio | 1 | puro | — | I-3.8 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aset1%29%29) |
| HtDP2e-ej-201 | Títulos de álbum de una colección y `crear-conjunto` sin repetidos | conjuntos | ejercicio | 2 | adaptable: datos en el código | L-99 P08 (parecido) | I-3.8 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes3%29%29) |
| HtDP2e-ej-211 | Quedarse con las cadenas que figuran en un diccionario | conjuntos | ejercicio | 1 | adaptable: diccionario chico en el código | — | I-3.8 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3ain-dictionary%29%29) |
| HtDP2e-ej-393 | Unión e intersección de conjuntos finitos en una representación elegida | conjuntos | ejercicio | 1 | puro | SICP 2.3.3 | I-3.8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aset2%29%29) |
| HtDP2e-ej-444 | MCD por composición: listas de divisores y el mayor común | MCD, conjuntos | ejercicio | 2 | puro | L-99 P32 (otra técnica) | I-3.8 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agcd-structural2%29%29) |
| CS2500-S23-HW9-8 | Unión de dos conjuntos de números representados como listas sin repetidos | conjuntos | tarea | 1 | puro | — | I-3.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS017-F07-Lab08 | Conjuntos (OCaml) [solo título] | conjuntos | lab | 1 | puro | — | I-3.8 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW1-3 | Decidir cuáles de varios conjuntos escritos en notación por extensión y comprensión son iguales | conjuntos | pregunta | 1 | puro | — | I-3.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/01Homework-racket.pdf) |
| CS017-F17-HW4-6 | Opcional: ¿son iguales dos bases de alumnos sin importar el orden? | conjuntos | ejercicio | 2 | puro | — | I-3.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| CS017-F17-HW5-4 | ¿Representa una lista un conjunto (sin repetidos)? y conjetura de su costo | conjuntos, costo | ejercicio | 2 | puro | — | I-3.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/05EvenMoreRecursion-racket.pdf) |
| CS017-F17-HW5-5 | Igualdad de dos conjuntos representados como listas | conjuntos | ejercicio | 2 | puro | — | I-3.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/05EvenMoreRecursion-racket.pdf) |
| C311-a1-16 | Diferencia de dos conjuntos representados como listas | conjuntos | ejercicio | 1 | puro | SICP 2.3.3 | I-3.8 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a2-2 | Unión de dos conjuntos sin repetidos | conjuntos | ejercicio | 1 | puro | SICP ej. 2.59 | I-3.8 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| HtDP2e-ej-109 | Autómata que reconoce un patrón en una secuencia de teclas | autómata | ejercicio | 2 | adaptable: recorrer una lista de caracteres con la transición | L-99 P96 | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3afsm%29%29) |
| HtDP2e-ej-196 | Tabla de cantidad de palabras por letra inicial | funciones finitas | ejercicio | 2 | adaptable: diccionario chico en el código | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3adictionary2%29%29) |
| HtDP2e-ej-197 | Letra inicial más frecuente de un diccionario | funciones finitas | ejercicio | 2 | adaptable: diccionario chico en el código | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3adictionary3%29%29) |
| HtDP2e-ej-198 | Agrupar palabras por letra inicial y rehacer el 197 con esa función | funciones finitas | ejercicio | 3 | adaptable: diccionario chico en el código | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3adictionary4%29%29) |
| HtDP2e-ej-205 | Ejemplos de pistas como listas de asociación atributo-valor | funciones finitas | ejercicio | 1 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes10%29%29) |
| HtDP2e-ej-206 | Buscar una asociación por clave con valor por omisión (un `assoc` propio) | funciones finitas | ejercicio | 1 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes11%29%29) |
| HtDP2e-ej-207 | Tiempo total con pistas como listas de asociación; explicar la diferencia con el 200 | funciones finitas | ejercicio | 2 | adaptable: datos en el código | HtDP2e-ej-200 | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes12%29%29) |
| HtDP2e-ej-208 | Nombres de los atributos con valor booleano, sin repetir | funciones finitas | ejercicio | 2 | adaptable: datos en el código | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes13%29%29) |
| HtDP2e-ej-226 | Predicado de igualdad entre estados de un autómata | autómatas | ejercicio | 1 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3afsm-state~3d%29%29) |
| HtDP2e-ej-227 | Representar un autómata que alterna entre dos estados con cada tecla | autómatas | ejercicio | 1 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3afsm-design2%29%29) |
| HtDP2e-ej-228 | Buscar la transición en la tabla y simular un autómata | autómatas | ejercicio | 2 | adaptable: simular sobre una lista de entradas | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3afsm0%29%29) |
| HtDP2e-ej-229 | Transiciones con etiqueta de entrada y simulación sobre una secuencia de teclas | autómatas | ejercicio | 2 | adaptable: simular sobre una lista de entradas | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3afsm-design3%29%29) |
| HtDP2e-ej-230 | Autómata con estados inicial y final que acepta o rechaza una cadena | autómatas | ejercicio | 3 | adaptable: la cadena como lista de caracteres | L-99 P96 | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3afsm-list%29%29) |
| HtDP2e-ej-369 | Valor de un atributo en una lista de atributos, con `assq` | funciones finitas | ejercicio | 1 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3alookup-attribute%29%29) |
| HtDP2e-ej-379 | Casos de prueba para la búsqueda de la transición siguiente | autómatas | ejercicio | 1 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afsm-reacquaint2%29%29) |
| HtDP2e-ej-380 | Restringir las transiciones a ciertas entradas sin cambiar la búsqueda | autómatas | ejercicio | 2 | adaptable: entradas como símbolos, sin eventos de teclado | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afsm-reacquaint3%29%29) |
| HtDP2e-ej-397 | Salarios a partir de empleados y tarjetas de horario no alineadas, buscando por número | funciones finitas | ejercicio | 2 | puro | — | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3awage-general%29%29) |
| HtDP2e-ej-476 | ¿Lleva una cadena a un autómata finito de su estado inicial a uno final? | autómatas | ejercicio | 2 | puro | L-99 P96 (idea) | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3afsm-match%29%29) |
| HtDP2e-mp-12.8 | Ejemplo resuelto: simular un autómata finito sobre una secuencia de entradas | autómatas | ejemplo | 2 | adaptable: entradas como lista | L-99 P96 | I-3.9 | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| CS2500-F16-Ex1-5 | Buscar el precio de una propiedad en una base encadenada que termina en falso | datos recursivos, búsqueda | examen | 2 | puro | — | I-3.9 — lista de asociación | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam1.pdf) |
| CS2500-F16-Ex2-1 | Quitar de una agenda plana nombre-número todas las apariciones de un nombre | listas, de a dos | examen | 2 | puro | — | I-3.9 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam2.pdf) |
| COMP210-S03-HW3-2 | Guía telefónica como lista de asociación: buscar devuelve la entrada o falso; buscar un nombre fijo con valor por defecto | funciones finitas | ejercicio | 2 | puro | HtDP2e-ej-206 | I-3.9 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw03.htm) |
| COMP210-S03-HW4-2 | Actualizar la guía telefónica: agregar o reemplazar un número sin crear entradas repetidas | funciones finitas | ejercicio | 2 | puro | — | I-3.9 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw04.htm) |
| CS017-F17-HW4-4 | Base de alumnos como lista de pares nombre-apodo: actualizar apodo y buscar | funciones finitas | ejercicio | 2 | puro | — | I-3.9 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/04MoreRecursion-racket.pdf) |
| C211-24-ps7a | Ancestros reales que no encajan en el árbol genealógico del libro; frecuencias de palabras de un texto | árboles, funciones finitas | tarea | 2 | adaptable: el texto va como lista en el código | — | I-3.9 | [ver](https://web.archive.org/web/20250122232204/https://legacy.cs.indiana.edu/classes/c211/ps7.html) |
| C311-a2-4 | Seguir una cadena de símbolos en una lista de asociación hasta un valor final | funciones finitas | ejercicio | 2 | puro | — | I-3.9 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |

### Parte I, Capítulo 4 — Árboles y grafos (253)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| HtDP2e-ej-54 | Por qué un string=? falla en una unión de cadenas y números; condición precisa | variantes, predicados | ejercicio | 2 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._itemization._%28exercise._cond6%29%29) |
| HtDP2e-ej-63 | Evaluar a mano la distancia al origen de puntos construidos | sustitución, registros | pregunta | 1 | adaptable: punto como lista etiquetada | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct1%29%29) |
| HtDP2e-ej-64 | Distancia Manhattan de un punto al origen | registros | ejercicio | 1 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct2%29%29) |
| HtDP2e-ej-65 | Nombrar constructor, selectores y predicado de varios registros | registros | ejercicio | 1 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct3%29%29) |
| HtDP2e-ej-66 | Elegir tipos razonables y crear una instancia de cada registro | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct3b%29%29) |
| HtDP2e-ej-67 | Interpretar una representación de pelota con dirección y crear instancias | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct4%29%29) |
| HtDP2e-ej-68 | Representación plana frente a anidada de una pelota; idea con números complejos | representación | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct5%29%29) |
| HtDP2e-ej-69 | Diagramas de cajas para instancias de registros | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct3a%29%29) |
| HtDP2e-ej-70 | Leyes de selectores en registros anidados y su traza | registros anidados | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3acompute-struct1%29%29) |
| HtDP2e-ej-71 | Evaluar selectores sobre un registro anidado y explicar con la traza | registros anidados | pregunta | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3acompute-struct2%29%29) |
| HtDP2e-ej-72 | Definiciones de datos para teléfonos y números telefónicos | definición de datos | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct6%29%29) |
| HtDP2e-ej-73 | Actualizador funcional: copia de un punto con un campo cambiado | actualización funcional | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3aupdater1%29%29) |
| HtDP2e-ej-75 | Probar dos funciones que cooperan sobre un objeto con posición y velocidad | lista de deseos | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3atry-it-out%29%29) |
| HtDP2e-ej-76 | Definiciones de datos para registros dados | definición de datos | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._data-uni._%28exercise._struct7%29%29) |
| HtDP2e-ej-77 | Registro y definición de datos para una hora del día | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._data-uni._%28exercise._ex~3atime-structure%29%29) |
| HtDP2e-ej-78 | Registro para palabras de tres letras con huecos | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._data-uni._%28exercise._struct9%29%29) |
| HtDP2e-ej-79 | Ejemplos de datos para enumeraciones, intervalos y registros | definición de datos | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._data-uni._%28exercise._struct10%29%29) |
| HtDP2e-ej-80 | Plantillas de funciones que consumen registros | plantillas | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct11%29%29) |
| HtDP2e-ej-81 | Segundos transcurridos desde medianoche para una hora | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct11a%29%29) |
| HtDP2e-ej-82 | Comparar dos palabras de tres letras campo a campo | registros | ejercicio | 2 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct11b%29%29) |
| HtDP2e-ej-84 | Aplicar una tecla a un editor de texto (insertar, borrar, mover el cursor) | editor, cadenas | ejercicio | 2 | adaptable: editor como par de cadenas, tecla como cadena | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct-edit1%29%29) |
| HtDP2e-ej-87 | Otra representación del editor (cadena e índice) y rehacer las funciones | representación | ejercicio | 2 | adaptable: sin dibujo | HtDP2e-ej-84 | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct-edit4%29%29) |
| HtDP2e-ej-88 | Registro de una mascota con posición y felicidad | registros | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct12%29%29) |
| HtDP2e-ej-95 | Explicar qué variante de la definición genera cada estado del juego | variantes | pregunta | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix2%29%29) |
| HtDP2e-ej-98 | Predicado de fin del juego por aterrizaje o impacto (proximidad) | variantes, geometría | ejercicio | 2 | adaptable: predicado puro sobre el estado | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-ufo-stop%29%29) |
| HtDP2e-ej-99 | Avanzar los objetos del juego con un salto aleatorio del ovni | variantes, azar | ejercicio | 3 | adaptable: semilla explícita | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-ufo-move%29%29) |
| HtDP2e-ej-103 | Variantes para animales de un zoológico y si caben en una jaula | variantes | ejercicio | 2 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-zoo%29%29) |
| HtDP2e-ej-104 | Variantes para los vehículos de una flota y su plantilla | variantes | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-vehicle%29%29) |
| HtDP2e-ej-105 | Ejemplos de una unión de números negativos, positivos y puntos | variantes | ejercicio | 1 | adaptable: sin bosquejo | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-coordinates%29%29) |
| HtDP2e-ej-108 | Semáforo peatonal con fase de cruce y cuenta regresiva | autómata | ejercicio | 2 | adaptable: función de transición pura | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._pedestrian%29%29) |
| HtDP2e-ej-111 | Constructor verificado de un vector velocidad | validación de entradas | ejercicio | 1 | adaptable: devolver #f en vez de error | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3achecked3%29%29) |
| HtDP2e-ej-113 | Predicados para tres definiciones de datos con variantes | predicados | ejercicio | 2 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._predicate1%29%29) |
| HtDP2e-ej-115 | Igualdad de semáforos que informa cuál argumento es inválido | igualdad, errores | ejercicio | 1 | adaptable: devolver un símbolo de error | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond10%29%29) |
| HtDP2e-ej-126 | Decidir cuáles expresiones con registros son valores | valores | pregunta | 1 | adaptable: registros como listas etiquetadas | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3adefine-struct-value%29%29) |
| HtDP2e-ej-127 | Predecir resultados de selectores, incluidos los errores | registros | pregunta | 1 | adaptable: registros como listas etiquetadas | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3adefine-struct2%29%29) |
| HtDP2e-ej-154 | `colores` de una muñeca rusa (estructura anidada) como cadena separada por comas | variantes recursivas | ejercicio | 1 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._rd._%28exercise._rd1%29%29) |
| HtDP2e-ej-155 | Color de la muñeca más interna | variantes recursivas | ejercicio | 1 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._rd._%28exercise._rd2%29%29) |
| HtDP2e-ej-166 | Producir recibos de sueldo (nombre y monto) a partir de registros de trabajo | registros en listas | ejercicio | 2 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._work1%29%29) |
| HtDP2e-ej-167 | Sumar las abscisas de una lista de puntos | registros en listas | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._work1..5%29%29) |
| HtDP2e-ej-168 | Trasladar cada punto de una lista una unidad en y | registros en listas | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._work2%29%29) |
| HtDP2e-ej-169 | Quedarse con los puntos que caen dentro de un rectángulo | registros en listas | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._work3%29%29) |
| HtDP2e-ej-170 | Cambiar un código de área en una lista de teléfonos (registros) | registros en listas | ejercicio | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._work4%29%29) |
| HtDP2e-ej-177 | Construir un editor (texto a izquierda y derecha del cursor) desde dos cadenas | editor de texto | ejercicio | 1 | adaptable: editor como valor, sin dibujar | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._list-edit2._%28exercise._create-editor%29%29) |
| HtDP2e-ej-179 | Mover el cursor y borrar en un editor con la parte izquierda invertida | listas invertidas | ejercicio | 2 | adaptable: editor como valor, sin dibujar | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._list-edit2._%28exercise._editor-list-rev-aux%29%29) |
| HtDP2e-ej-187 | Ordenar jugadores por puntaje con una función de comparación auxiliar | ordenamiento | ejercicio | 2 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3asort1-b%29%29) |
| HtDP2e-ej-188 | Ordenar mensajes por fecha y por remitente | ordenamiento | ejercicio | 2 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3asort1%29%29) |
| HtDP2e-ej-199 | Inventar ejemplos de fechas, pistas y colecciones de música | registros | ejercicio | 1 | adaptable: datos en el código, sin leer XML | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes1%29%29) |
| HtDP2e-ej-200 | Tiempo total de reproducción de una colección de pistas | registros en listas | ejercicio | 1 | adaptable: datos en el código | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes2%29%29) |
| HtDP2e-ej-202 | Pistas que pertenecen a un álbum dado | registros en listas | ejercicio | 1 | adaptable: datos en el código | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes4%29%29) |
| HtDP2e-ej-203 | Pistas de un álbum escuchadas después de una fecha (comparar fechas) | registros en listas | ejercicio | 2 | adaptable: datos en el código | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes5%29%29) |
| HtDP2e-ej-204 | Agrupar una colección de pistas en una lista por álbum | agrupar | ejercicio | 3 | adaptable: datos en el código | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._itunes-data._%28exercise._ex~3aitunes6%29%29) |
| HtDP2e-ej-217 | Gusano con cola: representación y movimiento de todos los segmentos | listas de puntos | ejercicio | 2 | adaptable: función pura que da el gusano siguiente | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aworm3%29%29) |
| HtDP2e-ej-218 | Detectar choque del gusano con la pared o consigo mismo | listas de puntos | ejercicio | 2 | adaptable: predicado puro sobre el estado | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aworm4%29%29) |
| HtDP2e-mp-4.5 | Cohete en reposo o volando: unión de una cadena y un número | variantes | ejemplo | 1 | adaptable: transición pura | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._itemization._sec~3aitemization%29) |
| HtDP2e-mp-4.5-b | Cohete con cuenta regresiva antes del despegue | variantes | ejemplo | 2 | adaptable: transición pura | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._itemization._sec~3aitemization%29) |
| HtDP2e-mp-5.4 | Registro para una pelota que rebota | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3astructures%29) |
| HtDP2e-mp-5.6-b | Desplazar un punto en x: función de registro a registro | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aprogstructs%29) |
| HtDP2e-mp-5.6-d | Objeto con posición y velocidad: registros anidados y lista de deseos | registros anidados | ejemplo | 2 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aprogstructs%29) |
| HtDP2e-mp-5.8 | Distancia al origen de un punto en tres dimensiones | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3adesignstructs%29) |
| HtDP2e-mp-6.1 | Juego de invasores: definición de datos con variantes anidadas | variantes | ejemplo | 3 | adaptable: solo la lógica de estados, sin dibujo | — | I-4.1 | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._mix._sec~3aitemization-design2%29) |
| HtDP1e-ext-2 | Sec. 6.6: círculos y rectángulos que se desplazan (dibujar, borrar, trasladar) | registros, animación | ejercicio | 2 | adaptable: trasladar figuras como datos y comparar posiciones | — | I-4.1 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-9.html#node_sec_6.6) |
| HtDP1e-ext-3 | Sec. 6.7: ahorcado con palabras de tres letras: comparar la palabra secreta con la conjetura letra por letra | registros | ejercicio | 2 | adaptable: devolver el estado revelado como dato, sin interfaz | HtDP2e-ej-396 | I-4.1 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-9.html#node_sec_6.7) |
| HtDP1e-ext-4 | Sec. 7.4: figuras variantes (círculo o rectángulo) que se mueven | variantes | ejercicio | 2 | adaptable: solo la parte de datos | — | I-4.1 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-10.html#node_sec_7.4) |
| CS2500-F14-Ex1-3a | Plantilla para un alumno con lista de notas | plantillas | examen | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| CS2500-F14-Ex1-3b | Construir el dato de un alumno con sus notas | ejemplos de datos | examen | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| CS2500-F14-Ex1-4a | Tren de vagones simples y dobles: ¿todos simples? (para puentes bajos) | datos recursivos con variantes | examen | 2 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| CS2500-F14-Ex1-4b | Asientos libres totales de un tren | datos recursivos con variantes | examen | 2 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam1.pdf) |
| CS2500-F16-Ex1-1 | Tres ejemplos de datos para una unión de dos estructuras | variantes, ejemplos | examen | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam1.pdf) |
| CS2500-F16-Ex1-2 | ¿Cuáles valores pertenecen a una unión dada? Justificar | variantes | pregunta | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam1.pdf) |
| CS2500-F16-Ex1-4 | Plantilla para una unión de número y dos estructuras | plantillas, variantes | examen | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam1.pdf) |
| CS2500-F17-Ex1-2 | Tres ejemplos de datos distintos para una unión | variantes, ejemplos | examen | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam1.pdf) |
| CS2500-F17-Ex1-3 | Plantilla y casos de prueba para extraer el texto de un mensaje con variantes | plantillas, variantes | examen | 1 | adaptable: quitar la variante con imagen | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam1.pdf) |
| CS2500-S23-HW3-1 | Registro hora/minuto de un reloj: avanzar un minuto con desborde y pasar a texto 12 h | registros, cadenas | tarea | 2 | adaptable: devolver cadena en vez de imagen; sin big-bang | — | I-4.1 — struct → lista etiquetada | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw3.html) |
| CS2500-S23-HW3-3 | Representar acciones (nombre, símbolo, mínimo, máximo) y calcular el precio medio | registros | tarea | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw3.html) |
| CS2500-S23-HW4-1 | Nombrar constructores y selectores que generan cuatro definiciones de estructura; escribir sus plantillas | registros, plantillas | tarea | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW4-2 | Películas comunes (con descuento anual y piso) o clásicas: representar y calcular el precio | variantes | tarea | 2 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW4-3f | Pieza móvil un tic después: sumar velocidad a la posición | registros anidados | tarea | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW6-6 | Definición de datos para una entrega: fecha año/mes/día y lista de ejercicios | registros, listas | tarea | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-Lab3-1 | Listar constructores, selectores y predicados de varias definiciones | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-2 | Escribir dos ejemplos de datos por definición | registros, ejemplos | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-3 | Definición de datos para animales de un zoológico con horarios de comida | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-4 | Plantilla para fotos | plantillas | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-5 | Plantilla para puntos 3D | plantillas | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-6 | Plantilla para ayudantes | plantillas | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-7 | Plantilla para artículos con precio | plantillas | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-8 | Plantilla para doctorandos | plantillas | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-9 | Plantilla para animales | plantillas | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-10 | Reasignar el subsidio de un doctorando devolviendo un registro nuevo | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-11 | Distancia de un punto 3D al origen | registros, aritmética | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-12 | Cumpleaños: animal con un año más | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-13 | ¿Es hora de comer para un animal a una hora dada? | registros, booleanos | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-14 | Convertir la edad de un animal a "años de perro" | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-15 | Cría de un animal: copia algunos campos y reinicia otros | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-mp1 | Definir una estructura de empleado (resuelto) | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-mp2 | Listar las funciones que genera esa estructura (resuelto) | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-mp3 | Plantilla para empleados (resuelto) | plantillas | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-mp4 | ¿Gana más que el salario mínimo? (resuelto) | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab3-mp5 | ¿Tiene el empleado este apellido? (resuelto) | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab3.html) |
| CS2500-S23-Lab4-mp2 | Tabla de constantes frente a estado variable del juego | diseño de world | ejemplo | 1 | adaptable: análisis de estado sin animación | — | I-4.1 — qué va en el registro de estado | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab4.html) |
| CS2500-S23-Lab4-mp5 | Definición de datos del estado: posición y dirección del personaje | registros, world | ejemplo | 1 | adaptable: estado como registro y función siguiente | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab4.html) |
| CS2500-S23-Lab5-6 | Definición de datos de pelota con posición y velocidad | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-9 | ¿Está una pelota fuera de la pantalla? | registros, booleanos | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-10 | Mover una pelota según su velocidad | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-11 | Aplicar la gravedad a la velocidad vertical de una pelota | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab6-11 | Hacer crecer un anillo en una unidad | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab8-1 | Avanzar el reloj del mundo en una unidad | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp4 | Estado del mundo: tiempo y lista de pelotas | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp5 | Ejemplos de estados del mundo | registros | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp6 | Plantilla para el estado del mundo | plantillas | ejemplo | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab10-4 | Mover un punto en una dirección una distancia dada | registros | lab | 1 | puro | — | I-4.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| COMP210-S03-Ex1-2 | Criticar una función correcta que accede a campos anidados en vez de delegar en una auxiliar | plantillas, variantes | examen | 2 | puro | — | I-4.1 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam1.htm) |
| COMP210-S03-HW2-2 | Desplazar un punto (posn) en x e y devolviendo uno nuevo | registros | ejercicio | 1 | puro | HtDP2e-ej-73 | I-4.1 — struct → lista etiquetada | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw02.htm) |
| COMP210-S03-HW2-3 | Definir círculo, rectángulo y la variante figura; perímetro, ¿punto dentro?, trasladar figura | variantes, despacho | ejercicio | 2 | puro | — | I-4.1 — struct → lista etiquetada | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw02.htm) |
| COMP210-S03-Lab02 | Booleanos, símbolos, datos con casos (cond) y con campos (estructuras); receta revisada | variantes, registros | lab | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab02/) |
| CS017-F07-HW2 | Receta de diseño, estructuras y datos mixtos [solo título] | registros, variantes | tarea | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| C211-24-Lec8 | Clase 8: estructuras | registros | lectura | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture8.html) |
| C211-24-Lec9 | Clase 9: más estructuras | registros | lectura | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture9.html) |
| C211-24-Lec10 | Clase 10: uniones de estructuras | variantes | lectura | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture10.html) |
| C211-24-Lec11 | Clase 11: más puntos (posn) | registros | lectura | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture11.html) |
| C211-24-lab4 | Registros: libro, docente, vehículo; funciones de acceso, plantillas, ¿es un tomo?; juego de persecución | registros | lab | 1 | adaptable: el juego devuelve el mundo siguiente | — | I-4.1 | [ver](https://web.archive.org/web/20241015220926/https://legacy.cs.indiana.edu/classes/c211/lab4.html) |
| C211-24-lab5 | Uniones y registros anidados: vagones de pasajeros y carga, empresa, lanzadera | variantes | lab | 1 | puro | — | I-4.1 | [ver](https://web.archive.org/web/20241105171140/https://legacy.cs.indiana.edu/classes/c211/lab5.html) |
| C211-24-ps5 | Editor de texto con big-bang, registros de domicilio (¿es de Indiana?, formato, menor código postal) y ejercicios del libro | registros | tarea | 2 | adaptable: la parte de big-bang devuelve el estado siguiente | HtDP2e-ej-83, 84, 85 | I-4.1 — struct → lista etiquetada | [ver](https://web.archive.org/web/20241206200830/https://legacy.cs.indiana.edu/classes/c211/ps5.html) |
| C211-24-ps6a | Programas como unión de película y serie; historia laboral recursiva (salario, recorte, ascenso) | variantes, autorreferencia | tarea | 2 | adaptable: el gráfico de barras se omite | — | I-4.1 | [ver](https://web.archive.org/web/20241206193256/https://legacy.cs.indiana.edu/classes/c211/ps6.html) |
| HtDP2e-ej-310 | Contar las personas de un árbol genealógico de ancestros (padre y madre por nodo) | árboles binarios | ejercicio | 1 | puro | — | I-4.2 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3acount-ft%29%29) |
| HtDP2e-ej-311 | Edad promedio de los integrantes de un árbol genealógico, dado el año actual | árboles binarios | ejercicio | 2 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aage-ft%29%29) |
| HtDP2e-ej-312 | Lista con los colores de ojos de todo el árbol genealógico, con repetidos | árboles binarios | ejercicio | 1 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aec-ft%29%29) |
| HtDP2e-ej-313 | Decidir si algún ancestro propio (no la raíz) tiene ojos azules; distinguir propósitos con igual firma | árboles binarios | ejercicio | 2 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aproper-bea%29%29) |
| HtDP2e-ej-322 | Dibujar dos árboles binarios y decidir si contienen un número (sin usar orden) | árboles binarios | ejercicio | 1 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3abst1%29%29) |
| HtDP2e-ej-323 | Buscar en un árbol binario sin orden el nombre asociado a una clave, o #f | árboles binarios | ejercicio | 2 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3abst1-search%29%29) |
| HtDP2e-ej-324 | Recorrido inorden de las claves de un árbol binario; qué produce en un ABB | árboles binarios | ejercicio | 1 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3abst0%29%29) |
| HtDP2e-ej-390 | Elegir el subárbol al que lleva una lista de direcciones izquierda/derecha | árboles binarios, dos entradas | ejercicio | 2 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3atree-pick%29%29) |
| HtDP2e-ej-392 | Simplificar la función que elige un subárbol por direcciones | simplificación | ejercicio | 1 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3atree-ref-simpl%29%29) |
| HtDP2e-ej-485 | Suma de un árbol binario de números; costo, medida de tamaño y formas extremas | árboles, costo | ejercicio | 2 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/i5-6.html#%28counter._%28exercise._ex~3aorder-of-2%29%29) |
| HtDP2e-ej-498 | Completar la altura de un árbol con acumulador | acumulador, árboles | ejercicio | 2 | puro | — | I-4.2 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3aheight-accu%29%29) |
| CS2500-F14-Ex2-2 | Contar hojas de un árbol binario que cumplen un predicado | árboles, orden superior | examen | 2 | puro | L-99 P61 (variante) | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F14-Ex2-3 | Navegar un árbol binario siguiendo una lista de izquierda/derecha | árboles, dos entradas | examen | 2 | puro | — | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-S23-HW8-1 | Plantilla para árboles binarios con cadenas en las hojas | árboles binarios, plantillas | tarea | 1 | puro | — | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| CS2500-S23-HW8-2 | Definición de datos de edificios de ladrillos: un ladrillo sostiene dos subedificios | árboles binarios | tarea | 1 | puro | — | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| CS2500-S23-HW8-3 | Contar los ladrillos de un edificio | árboles binarios | tarea | 1 | puro | L-99 P61 (variante) | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| CS2500-S23-HW8-4 | Altura total de un edificio (cada ladrillo mide 10) | árboles binarios, altura | tarea | 1 | puro | — | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| CS2500-S23-HW8-5 | ¿Contiene el edificio un ladrillo de un color dado? | árboles binarios, búsqueda | tarea | 1 | puro | — | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| CS2500-S23-HW8-6 | Devolver algún ladrillo del color pedido o falso (tipo "quizás") | árboles binarios, búsqueda | tarea | 2 | puro | — | I-4.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| COMP210-S03-HW5-1 | Contar todos los nodos (conocidos y desconocidos) de un árbol genealógico de ancestros | árboles binarios | ejercicio | 1 | puro | HtDP2e-ej-310 | I-4.2 — struct → lista etiquetada | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw05.htm) |
| COMP210-S03-HW6-1 | En un árbol de ancestros, devolver el nombre y la generación del antepasado conocido más lejano | árboles binarios | ejercicio | 2 | puro | — | I-4.2 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw06.htm) |
| CS017-F17-HW11 | Árboles en OCaml [solo título] | árboles | tarea | 2 | puro | — | I-4.2 — en OCaml en el original | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/11Trees-ocaml.pdf) |
| C211-24-Lec19 | Clase 19: seguir la plantilla [sin verificar el contenido] | receta de diseño | lectura | 1 | puro | — | I-4.2 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture19.html) |
| C211-24-ps6b | Móviles de Calder: peso, promedio de hojas, desequilibrios, aligerar, agrandar, generar uno equilibrado | árboles binarios | tarea | 2 | puro | SICP ej. 2.29 | I-4.2 | [ver](https://web.archive.org/web/20241206193256/https://legacy.cs.indiana.edu/classes/c211/ps6.html) |
| C211-24-ps11a | Separar posiciones pares e impares con recursión mutua; generar el cuadro de un torneo | recursión generativa | tarea | 2 | adaptable: resultados simulados con semilla explícita | — | I-4.2 — cuadro como árbol binario | [ver](https://web.archive.org/web/20250125092457/https://legacy.cs.indiana.edu/classes/c211/ps11.html) |
| HtDP2e-ej-325 | Buscar en un ABB aprovechando el invariante de orden con la menor cantidad de comparaciones | ABB | ejercicio | 2 | puro | — | I-4.3 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3abst2%29%29) |
| HtDP2e-ej-326 | Insertar un par clave-nombre en un ABB devolviendo un árbol nuevo | ABB | ejercicio | 2 | puro | — | I-4.3 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3abst3%29%29) |
| HtDP2e-ej-327 | Construir un ABB desde una lista de pares por inserciones sucesivas | ABB | ejercicio | 2 | puro | L-99 P57 | I-4.3 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3abst4%29%29) |
| HtDP1e-ext-8 | Sec. 14.2: árboles binarios de búsqueda: buscar, insertar, construir desde una lista | ABB | ejercicio | 2 | puro | L-99 P57 | I-4.3 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-19.html#node_sec_14.2) |
| COMP210-S03-Ex2-1 | Árbol binario de búsqueda: plantilla, inserción y búsqueda como visitante | ABB | examen | 2 | puro | HtDP2e-ej-326 | I-4.3 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam2.scm) |
| C211-24-lab12a | Árbol de búsqueda generado partiendo una lista ordenada por la mitad; búsqueda en condados | árboles de búsqueda | lab | 2 | adaptable: la lista de condados va en el código | — | I-4.3 | [ver](https://web.archive.org/web/20240918193139/https://legacy.cs.indiana.edu/classes/c211/lab12.html) |
| HtDP2e-ej-315 | Edad promedio de todas las personas de un bosque genealógico | árbol/bosque | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afamily-forest2%29%29) |
| HtDP2e-ej-329 | Responder preguntas sobre un árbol de directorios dibujado: apariciones, tamaños, niveles | árboles n-arios | pregunta | 1 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adir0%29%29) |
| HtDP2e-ej-330 | Representar un árbol de directorios con el primer modelo (listas de nombres) | árboles n-arios | ejercicio | 1 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-example1%29%29) |
| HtDP2e-ej-331 | Contar archivos con el primer modelo de directorios | árboles n-arios | ejercicio | 1 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adir-how-many1%29%29) |
| HtDP2e-ej-332 | Representar el árbol de directorios con el segundo modelo (nombre y contenido) | árboles n-arios | ejercicio | 1 | puro | — | I-4.4 — struct → lista | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-example2%29%29) |
| HtDP2e-ej-333 | Contar archivos con el segundo modelo y comparar con el primero | árboles n-arios | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adir-how-many2%29%29) |
| HtDP2e-ej-334 | Agregar a los directorios atributos de tamaño y de permiso de lectura | definición de datos | ejercicio | 1 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aalt-dir1%29%29) |
| HtDP2e-ej-335 | Representar el árbol con el tercer modelo (subdirectorios y archivos por separado) | árboles n-arios | ejercicio | 1 | puro | — | I-4.4 — struct → lista | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-example3%29%29) |
| HtDP2e-ej-336 | Contar archivos con el tercer modelo y justificar la confianza en su corrección | árboles n-arios | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adir-how-many3%29%29) |
| HtDP2e-ej-338 | Convertir directorios reales del disco a datos y contar sus archivos | árboles n-arios | ejercicio | 1 | adaptable: el árbol de directorios va como dato literal | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adir-how-many4%29%29) |
| HtDP2e-ej-339 | ¿Aparece un archivo con cierto nombre en algún lugar del árbol de directorios? | árboles n-arios | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-find%29%29) |
| HtDP2e-ej-340 | Listar los nombres de archivos y subdirectorios de un directorio | árboles n-arios | ejercicio | 1 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-ls%29%29) |
| HtDP2e-ej-341 | Tamaño total de un árbol de directorios, contando 1 por directorio | árboles n-arios | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-du%29%29) |
| HtDP2e-ej-342 | Camino desde la raíz hasta un archivo con cierto nombre, o #f; desafío: todos los caminos | árboles n-arios | ejercicio | 3 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-find-path%29%29) |
| HtDP2e-ej-343 | Lista de los caminos a todos los archivos del árbol | árboles n-arios | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-ls-.R%29%29) |
| HtDP2e-ej-344 | Rehacer la búsqueda de todos los caminos componiendo con el listado recursivo | composición | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afile-find-path-compose%29%29) |
| HtDP2e-mp-19.2 | Ejemplo resuelto: ¿hay algún niño de ojos azules en un bosque genealógico? | árbol/bosque | ejemplo | 1 | puro | — | I-4.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html) |
| HtDP1e-ext-10 | Sec. 15.3: páginas web como encabezado más cuerpo de palabras y páginas anidadas (recursión mutua) | árbol/bosque | ejercicio | 2 | puro | — | I-4.4 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-20.html#node_sec_15.3) |
| CS2500-F16-Ex2-4 | Limpiar una enumeración anidada (tipo HTML) quitando una palabra prohibida | datos mutuamente recursivos | examen | 3 | puro | — | I-4.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam2.pdf) |
| CS2500-F17-Ex2-3 | Máxima ramificación de un arbusto (número o lista de arbustos) | árboles n-arios | examen | 2 | puro | — | I-4.4 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam2.pdf) |
| CS2500-S23-Lab7-mp2 | Plantilla mutuamente recursiva para JSON | plantillas mutuas | ejemplo | 2 | puro | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| COMP210-S03-HW9 | Árboles fractales: un segmento crece en rama según un prototipo; crecer n niveles; fábrica de funciones de crecimiento | árboles n-arios, fractales | tarea | 3 | adaptable: devolver la lista de segmentos en vez de dibujar | HtDP2e-ej-527 | I-4.4 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw09.htm) |
| COMP210-S03-Lab06 | Árboles genealógicos de descendientes: persona con lista de hijos, recursión mutua | árbol/bosque | lab | 2 | puro | HtDP2e-ej-315 | I-4.4 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab06/) |
| C211-24-Lec20 | Clase 20: recursión mutua | recursión mutua | lectura | 2 | puro | — | I-4.4 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture20.html) |
| C211-24-lab11 | Recorridos de tortuga con bifurcaciones: recursión mutua paso/recorrido, medir, agrandar, irradiar | recursión mutua | lab | 2 | adaptable: se calcula, no se dibuja | — | I-4.4 | [ver](https://web.archive.org/web/20240918190242/https://legacy.cs.indiana.edu/classes/c211/lab11.html) |
| C211-24-lab15b | Repaso final: árbol de cadenas con lista de hijos (recursión mutua) | árboles n-arios | lab | 2 | puro | — | I-4.4 | [ver](https://web.archive.org/web/20241105163102/https://legacy.cs.indiana.edu/classes/c211/lab15.html) |
| C211-24-ps10 | Árboles de prefijos (árbol y bosque mutuamente recursivos): tamaño, listar, buscar, insertar, construir, ordenar | árboles n-arios | tarea | 3 | puro | — | I-4.4 — excelente proyecto de árbol/bosque | [ver](https://web.archive.org/web/20250125081726/https://legacy.cs.indiana.edu/classes/c211/ps10.html) |
| HtDP2e-ej-176 | Matrices como listas de filas; trasponer una matriz | listas anidadas | ejercicio | 3 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3atranspose%29%29) |
| HtDP2e-ej-234 | Generar una tabla HTML como S-expresión a partir de una lista de canciones | S-expresiones | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/i2-3.html#%28counter._%28exercise._ex~3arankings-splicing%29%29) |
| HtDP2e-ej-316 | Predicado `atomo?` para números, cadenas y símbolos | S-expresiones | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aatom%29%29) |
| HtDP2e-ej-317 | Reunir tres funciones mutuamente recursivas en una con definiciones locales y quitar el parámetro constante | S-expresiones, ámbito | ejercicio | 2 | puro | — | I-4.5 — local → define interno | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3acount-local%29%29) |
| HtDP2e-ej-318 | Profundidad de una S-expresión | listas anidadas | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adepth%29%29) |
| HtDP2e-ej-319 | Reemplazar un símbolo por otro en toda una S-expresión | listas anidadas | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3asubstitute%29%29) |
| HtDP2e-ej-320 | Rehacer la definición de S-expresión (desplegar átomos, usar listas) y simplificar el conteo | definición de datos | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3asexpr-abstract1%29%29) |
| HtDP2e-ej-328 | Reproducir con pruebas una simplificación paso a paso de funciones sobre S-expresiones | refactorización | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3asimplify1%29%29) |
| HtDP2e-ej-363 | Reformular la definición de XML como S-expresión aislando el comienzo común | XML como S-expresión | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-no-list-of%29%29) |
| HtDP2e-ej-364 | Representar dos fragmentos XML como S-expresiones | XML como S-expresión | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-represent%29%29) |
| HtDP2e-ej-365 | Leer S-expresiones dadas como documentos XML | XML como S-expresión | pregunta | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-interpret%29%29) |
| HtDP2e-ej-366 | Selectores de nombre y contenido de un elemento XML como lista | XML como S-expresión | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-accessors%29%29) |
| HtDP2e-ej-367 | Explicar por qué la función de atributos no conserva la autorreferencia de la plantilla | plantillas | pregunta | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-odd-recursion%29%29) |
| HtDP2e-ej-368 | Definición de datos que reemplace una firma informal con "o" | definición de datos | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-dd%29%29) |
| HtDP2e-ej-370 | Ejemplos, predicado y selector para elementos "palabra" de XML | XML como S-expresión | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-words%29%29) |
| HtDP2e-ej-371 | Ampliar la definición de XML para admitir cadenas como elementos | definición de datos | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml%2Bstring%29%29) |
| HtDP2e-ej-372 | Pruebas y explicación de la función que presenta un ítem de una enumeración | enumeraciones anidadas | ejercicio | 2 | adaptable: presentar como lista de líneas de texto en vez de imagen | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axml-item1%29%29) |
| HtDP2e-ej-373 | Casos de prueba para todas las funciones de presentación de enumeraciones | enumeraciones anidadas | ejercicio | 1 | adaptable: salida textual | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aenum2-test%29%29) |
| HtDP2e-ej-374 | Reescribir las definiciones con cons y rediseñar la presentación desde cero | recursión mutua | ejercicio | 2 | adaptable: salida textual | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aenum2-design%29%29) |
| HtDP2e-ej-375 | Mover un envoltorio común dentro de cada cláusula del cond y justificar la equivalencia | refactorización | ejercicio | 1 | adaptable: salida textual | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aenum-refactor%29%29) |
| HtDP2e-ej-376 | Contar las apariciones de una palabra dada en una enumeración anidada | recursión mutua | ejercicio | 1 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aenum-count%29%29) |
| HtDP2e-ej-377 | Reemplazar una palabra por otra en toda una enumeración anidada | recursión mutua | ejercicio | 1 | puro | HtDP2e-ej-319 (idea) | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aenum-subst%29%29) |
| HtDP2e-ej-382 | Configuración XML de una máquina que alterna blanco y negro, traducida a datos | autómatas, DSL | ejercicio | 1 | adaptable: sin dibujar | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axmachine-data1%29%29) |
| HtDP2e-ej-386 | Buscar en un XML anidado el contenido de un meta con cierto atributo | XML como S-expresión | ejercicio | 2 | adaptable: el XML va como dato literal | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aweb-data2%29%29) |
| HtDP2e-ej-401 | Igualdad estructural de dos S-expresiones | listas anidadas | ejercicio | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3atest-compare%29%29) |
| HtDP2e-mp-19.3 | Ejemplo resuelto: contar las apariciones de un símbolo en una S-expresión con funciones mutuamente recursivas | S-expresiones | ejemplo | 2 | puro | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html) |
| CS2500-F16-Ex2-3 | Contar pares de alas de una "mariposa" anidada entre paréntesis | datos recursivos | examen | 1 | puro | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam2.pdf) |
| CS2500-S23-Lab5-5 | Sumar todos los números de una lista de listas | listas anidadas | lab | 1 | puro | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab7-1 | Predicados que reconocen cada clase de dato JSON | predicados, datos mutuos | lab | 2 | puro | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-2 | Igualdad estructural de dos valores JSON | igualdad, recursión mutua | lab | 2 | puro | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-3 | Buscar el primer valor asociado a un nombre en un JSON anidado | búsqueda en árbol | lab | 2 | adaptable: JSON como lista anidada en el código | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-4 | Temperatura máxima de los datos meteorológicos | búsqueda en árbol | lab | 2 | adaptable: datos en el código | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-5 | Humedad de los datos meteorológicos | búsqueda en árbol | lab | 1 | adaptable: datos en el código | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-6 | Lista de descripciones del clima actual | búsqueda en árbol | lab | 2 | adaptable: datos en el código | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-mp1 | Ejemplos de datos JSON: valores, arreglos, objetos y pares | datos mutuamente recursivos | ejemplo | 2 | puro | — | I-4.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| COMP210-S03-Ex1-4 | Lista de equipos (listas de nombres): consultas que recorren listas de listas | listas de listas | examen | 2 | puro | — | I-4.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam1.htm) |
| COMP210-S03-HW5-2 | Escuela como lista de cursos (listas de nombres): definición de datos, ¿aparece un alumno?, cuántas veces aparece | listas de listas | ejercicio | 2 | puro | — | I-4.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw05.htm) |
| COMP210-S03-HW6-4 | Listas generalizadas de símbolos: diagrama, plantilla de una y de dos entradas, igualdad estructural en tres versiones | listas anidadas, recursión mutua | ejercicio | 3 | puro | HtDP2e-ej-401 | I-4.5 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw06.htm) |
| C311-F15-a1-11 | ¿Contiene una lista anidada un símbolo marcador? | listas anidadas | ejercicio | 1 | puro | — | I-4.5 | [ver](https://web.archive.org/web/20150930063700/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-11 | Igualdad estructural de dos listas posiblemente anidadas | listas anidadas | ejercicio | 2 | puro | SICP ej. 2.54 | I-4.5 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-345 | Definición de datos para expresiones con suma y producto; pasar entre expresión y dato | expresiones | ejercicio | 1 | puro | — | I-4.6 — struct → lista | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-dd%29%29) |
| HtDP2e-ej-346 | Definir la clase de valores a los que evalúan esas expresiones | expresiones | ejercicio | 1 | puro | — | I-4.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-value%29%29) |
| HtDP2e-ej-347 | Evaluar expresiones aritméticas representadas como datos | expresiones | ejercicio | 2 | puro | — | I-4.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-eval%29%29) |
| HtDP2e-ej-348 | Representar y evaluar expresiones booleanas con y, o, no | expresiones | ejercicio | 2 | puro | L-99 P47 (parcial) | I-4.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-eval-bool%29%29) |
| HtDP2e-ej-349 | Escribir pruebas para el analizador de S-expresiones hasta cubrir todas sus ramas | análisis sintáctico | ejercicio | 2 | puro | — | I-10 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-parse%29%29) |
| HtDP2e-ej-350 | Explicar en qué se aparta el analizador de la receta de diseño | análisis sintáctico | pregunta | 1 | puro | — | I-10 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-parse2%29%29) |
| HtDP2e-ej-351 | Intérprete: analizar una S-expresión y evaluarla, o señalar error | expresiones | ejercicio | 2 | puro | — | I-10 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-parse1%29%29) |
| HtDP2e-ej-352 | Sustituir una variable por un número en una expresión con variables | expresiones, variables | ejercicio | 2 | puro | — | I-4.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-var-subst%29%29) |
| HtDP2e-ej-353 | ¿Una expresión con variables es puramente numérica? | expresiones, variables | ejercicio | 1 | puro | — | I-4.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-var-numeric%29%29) |
| HtDP2e-ej-354 | Evaluar sustituyendo antes las variables desde una lista de asociación | expresiones, entornos | ejercicio | 2 | puro | — | I-10 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-var-eval%29%29) |
| HtDP2e-ej-355 | Evaluar llevando el entorno como lista de asociación y buscando con `assq` | expresiones, entornos | ejercicio | 2 | puro | — | I-10 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-var-eval2%29%29) |
| HtDP2e-ej-402 | Justificar la pista de tratar una expresión como valor atómico al principio | expresiones | pregunta | 1 | puro | — | I-4.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-var-eval-atomic%29%29) |
| HtDP2e-mp-22.3 | Ejemplo resuelto: simular una máquina de estados finitos configurada como XML | autómatas, DSL | ejemplo | 3 | adaptable: recorrer una lista de entradas y devolver la secuencia de estados | — | I-4.5 | [ver](https://htdp.org/2026-5-28/Book/part_four.html) |
| HtDP1e-ext-9 | Sec. 14.4: representar expresiones de Scheme como datos y evaluar las aritméticas | intérpretes | ejercicio | 2 | puro | HtDP2e-ej-347 | I-4.6 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-19.html#node_sec_14.4) |
| HtDP1e-ext-11 | Sec. 17.7: evaluador con definiciones de funciones y aplicación por sustitución | intérpretes | ejercicio | 3 | puro | HtDP2e-ej-359 | I-10 — versión con entornos en III | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-22.html#node_sec_17.7) |
| CS2500-F17-Ex2-4 | Concatenar las cadenas de una expresión binaria de cadenas con + | árboles de expresión | examen | 1 | puro | — | I-4.6 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam2.pdf) |
| CS017-F07-HW4-7 | Evaluador de expresiones aritméticas (preparación del proyecto de intérprete) | árboles de expresión | ejercicio | 2 | puro | HtDP2e-ej-347 | I-4.6 | [ver](https://web.archive.org/web/2008/http://www.cs.brown.edu/courses/cs017/content/homeworks/hw04/hw04.html) |
| HtDP2e-ej-471 | Grafo como lista de adyacencia con símbolos y función de vecinos | grafos | ejercicio | 1 | puro | L-99 P80 (parcial) | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3arepresent-graph%29%29) |
| HtDP2e-ej-472 | Probar la búsqueda de caminos y decidir si hay camino entre todo par de nodos | grafos | ejercicio | 2 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3afind-path2%29%29) |
| HtDP2e-ej-473 | Probar la búsqueda en un grafo con ciclos y explicar por qué no termina | grafos, terminación | pregunta | 2 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3afind-path4%29%29) |
| HtDP2e-ej-474 | Reunir la búsqueda de caminos en una sola función con definiciones locales | grafos | ejercicio | 1 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3afind-path5%29%29) |
| HtDP2e-ej-492 | Hacer que la búsqueda en ese grafo responda #f al repetir un origen | grafos, acumulador | ejercicio | 2 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afind-path-comp%29%29) |
| HtDP2e-ej-520 | Explicar por qué la búsqueda por niveles no entra en bucle | búsqueda en anchura | pregunta | 2 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3amc-terminates%29%29) |
| HtDP2e-ej-521 | Representar los estados del acertijo de misioneros y caníbales y detectar el final | búsqueda en anchura | ejercicio | 1 | puro | — | I-4.7 — struct → lista | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3amc-state%29%29) |
| HtDP2e-ej-522 | Guardar en cada estado la lista de estados recorridos (acumulador con invariante) | acumulador | ejercicio | 2 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3amc-accu-state%29%29) |
| HtDP2e-ej-523 | Generar los estados siguientes válidos, descartando los ya visitados en el camino | búsqueda en anchura | ejercicio | 3 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3amc-next-state%29%29) |
| HtDP2e-ej-524 | Devolver la secuencia de estados de la solución del acertijo | búsqueda en anchura | ejercicio | 3 | adaptable: sin la animación final | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3amc-solve%29%29) |
| HtDP2e-mp-29.1 | Ejemplo resuelto: hallar un camino entre dos nodos de un grafo dirigido, con vuelta atrás | grafos | ejemplo | 2 | puro | L-99 P81 (parcial) | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_five.html) |
| HtDP2e-mp-31.2 | Ejemplo resuelto: ¿están conectados dos nodos en un grafo de una salida por nodo? (lista de visitados) | grafos, acumulador | ejemplo | 2 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html) |
| HtDP2e-mp-33.2 | Ejemplo resuelto: misioneros y caníbales por búsqueda en anchura | búsqueda en anchura | ejemplo | 3 | puro | — | I-4.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html) |
| CS017-F18-HW11 | Grafos (OCaml) [solo título, no archivado] | grafos | tarea | 2 | puro | — | I-4.7 | [ver](https://web.archive.org/web/20181230223648/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| C211-24-Lec26 | Clase 26: búsqueda de rutas en un grafo | grafos | lectura | 2 | puro | — | I-4.7 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture26.html) |

### Parte I, Capítulo 5 — Funciones de orden superior (170)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| HtDP2e-ej-237 | Evaluar una función que recibe un umbral y compara cuadrados | funciones como valores | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asquared%29%29) |
| HtDP2e-ej-243 | Decidir qué expresiones con funciones son valores | funciones como valores | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asem-funcs%29%29) |
| HtDP2e-ej-244 | Argumentar por qué ahora son legales ciertas definiciones que aplican parámetros | funciones como valores | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asyn-funcs%29%29) |
| HtDP2e-ej-245 | Comparar dos funciones en tres puntos; ¿se puede decidir la igualdad de funciones? | funciones como valores | ejercicio | 2 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asem2-funcs%29%29) |
| HtDP2e-ej-246 | Comprobar un paso de la traza de un filtro parametrizado por un predicado | traza | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afilter-eval1%29%29) |
| HtDP2e-ej-247 | Traza completa de un filtro parametrizado | traza | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afilter-eval2%29%29) |
| HtDP2e-ej-248 | Traza de una función que recibe un umbral | traza | pregunta | 1 | puro | HtDP2e-ej-237 | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asquared-eval%29%29) |
| HtDP2e-ej-249 | Traza de un programa que pone funciones en listas | traza | pregunta | 1 | puro | HtDP2e-ej-243 | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aeval-ho-lambda-shows-up%29%29) |
| HtDP2e-ej-253 | Dar un ejemplo de cada clase de funciones descripta por una firma | firmas | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aarrows-dd%29%29) |
| HtDP2e-ej-266 | Evaluar una expresión local que elige y devuelve una función | funciones como valores | pregunta | 2 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3acalc-local-4%29%29) |
| HtDP2e-ej-267 | Con `map`: conversión de moneda, de temperaturas y de puntos a pares | map | ejercicio | 1 | puro | HtDP2e-ej-163 | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3ause-map%29%29) |
| HtDP2e-ej-279 | Decidir qué expresiones `lambda` son legales y por qué | lambda | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3alambda1%29%29) |
| HtDP2e-ej-280 | Calcular aplicaciones de `lambda` anidadas con definiciones locales | lambda | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3alambda3%29%29) |
| HtDP2e-ej-281 | Escribir `lambda` pequeñas: comparar, multiplicar a cadena, paridad, comparar registros | lambda | ejercicio | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3alambda0%29%29) |
| HtDP2e-ej-282 | Comparar una definición con nombre y su versión `lambda` en muchas entradas | lambda | pregunta | 1 | adaptable: lista fija de entradas en vez de azar | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3alambda-technical0%29%29) |
| HtDP2e-ej-283 | Trazas de `map`, plegado y filtrado con `lambda` | traza | pregunta | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aeval-lambda1%29%29) |
| HtDP2e-ej-285 | Repetir conversiones con `map` y `lambda` | lambda | ejercicio | 1 | puro | HtDP2e-ej-267 | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2use-map%29%29) |
| HtDP2e-ej-451 | Búsqueda binaria en una tabla representada como longitud más función índice→valor | funciones como datos | ejercicio | 3 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-discrete%29%29) |
| HtDP2e-ej-489 | Reescribir "sumar a cada uno" con map y lambda | orden superior | ejercicio | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3aadd-to-each-map%29%29) |
| HtDP2e-mp-16.5 | Ejemplo resuelto: sumar 3 a la abscisa de cada punto con `map` | map | ejemplo | 1 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_three.html) |
| CS2500-F14-Ex2-1 | Deducir las firmas de dos funciones de orden superior | firmas | examen | 2 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F14-Ex2-5c | Aplicar un descuento a todos los artículos con map | map | examen | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-S23-HW9-3 | Mejorar la firma de un map escrito en clase con variables de tipo | orden superior, firmas | tarea | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-Lab8-5 | Generador de trayectoria vertical (función del tiempo) | funciones como datos | lab | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-6 | Lista constante de generadores de trayectoria | funciones en listas | lab | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-11 | Inventar trayectorias libres (zigzag, espiral) | funciones del tiempo | lab | 2 | adaptable: lista de posiciones para t = 0..n | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp1 | Pelota cuya posición es una función del tiempo (función dentro de un registro) | funciones como datos | ejemplo | 2 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp2 | Ejemplos de pelotas con lambdas de trayectoria | lambda | ejemplo | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp3 | Plantilla para pelotas con campo función | plantillas | ejemplo | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab9-2 | Firmas paramétricas para pares de tipos distintos | firmas, polimorfismo | lab | 1 | puro | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| CS017-F07-HW5 | Procedimientos de orden superior [solo título] | orden superior | tarea | 2 | puro | — | I-5.1 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW6-1 | Práctica con map: corregir una palabra mal escrita en una lista, signos de enteros, envolver cada elemento en una lista | map | ejercicio | 1 | puro | — | I-5.1 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/06LambdaHOPs-racket.pdf) |
| C311-a1-4 | Escribir map propio, sin el predefinido | orden superior | ejercicio | 1 | puro | SICP 2.2.1 | I-5.1 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-235 | Definir búsquedas específicas reutilizando una búsqueda general | abstracción | ejercicio | 1 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3acontains-general%29%29) |
| HtDP2e-ej-236 | Abstraer dos funciones casi iguales (sumar 1, sumar 5 a cada elemento) | abstracción | ejercicio | 1 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3acontains-general2%29%29) |
| HtDP2e-ej-238 | Abstraer mínimo y máximo de lista no vacía; explicar por qué son lentas | abstracción | ejercicio | 2 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabs-min-max%29%29) |
| HtDP2e-ej-239 | Instanciar una definición de datos paramétrica de pares | tipos paramétricos | ejercicio | 1 | puro | — | I-5.2 — recuadro Haskell/ML | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._sim-dd._%28exercise._ex~3adef-list%29%29) |
| HtDP2e-ej-240 | Abstraer dos definiciones de datos anidadas en capas | tipos paramétricos | ejercicio | 2 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._sim-dd._%28exercise._ex~3anested-dd%29%29) |
| HtDP2e-ej-241 | Definición abstracta de lista no vacía de X | tipos paramétricos | ejercicio | 1 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._sim-dd._%28exercise._ex~3anelist-of%29%29) |
| HtDP2e-ej-242 | Interpretar el tipo "X o falso" y diseñar la búsqueda de un sufijo | tipos paramétricos | ejercicio | 2 | puro | — | I-5.2 — Maybe en Haskell | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._sim-dd._%28exercise._ex~3amaybe%29%29) |
| HtDP2e-ej-250 | `tabular`: abstraer dos tabulaciones de una función de n a 0 | abstracción | ejercicio | 2 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabs-tabulate%29%29) |
| HtDP2e-ej-255 | Firmas de `map` para números y cadenas; abstraerlas | firmas | ejercicio | 1 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afancy-signatures2%29%29) |
| HtDP2e-ej-256 | Explicar `argmax` y redactar el propósito de `argmin` | orden superior | pregunta | 1 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aarg-min-max%29%29) |
| HtDP2e-ej-270 | Con `construir-lista`: rangos, recíprocos, pares y matriz identidad | generar | ejercicio | 2 | puro | L-99 P22 | I-5.8 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3abuild-list1%29%29) |
| HtDP2e-ej-288 | Repetir las listas generadas con `lambda` | lambda | ejercicio | 1 | puro | HtDP2e-ej-270 | I-5.8 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2build-list1%29%29) |
| HtDP2e-ej-314 | Reescribir el bosque como lista de árboles y la búsqueda con una abstracción de listas | árbol/bosque, orden superior | ejercicio | 2 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afamily-forest1%29%29) |
| HtDP2e-ej-321 | Parametrizar la definición de S-expresión por la clase de átomos | definición de datos | ejercicio | 3 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3asexpr-abstract2%29%29) |
| HtDP2e-ej-337 | Simplificar el tercer modelo con listas paramétricas y reescribir el conteo con orden superior | árboles n-arios, orden superior | ejercicio | 2 | puro | — | I-5.2 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3adir-how-many-map%29%29) |
| HtDP2e-ej-477 | Analizar una solución generativa que produce todas las permutaciones de una palabra | permutaciones | ejercicio | 2 | puro | — | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3apermutation-gen%29%29) |
| HtDP1e-ext-7 | Sec. 12.4: todas las reordenaciones de las letras de una palabra | permutaciones | ejercicio | 3 | puro | HtDP2e-ej-213 | I-5.9 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-16.html#node_sec_12.4) |
| CS2500-S23-Lab9-1 | Abstraer dos búsquedas "primero que cumple o valor por defecto" en una sola función | abstracción | lab | 2 | puro | — | I-5.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| CS2500-S23-Lab9-5 | Diferencia entre abstraer dos funciones y usar una abstracción existente | abstracción | pregunta | 1 | puro | — | I-5.2 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| COMP210-S03-HW7-2 | Plantilla general de ordenamiento por comparación (partir, ordenar, unir): inserción y mezcla como instancias, comparador como parámetro, ordenar cadenas | abstracción, ordenamiento | ejercicio | 3 | puro | — | I-5.3 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw07.htm) |
| CS017-F17-HW6-3 | map de dos listas y, con él, el máximo posición a posición | map binario | ejercicio | 1 | puro | — | I-5.1 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/06LambdaHOPs-racket.pdf) |
| CS017-F17-HW7-2 | Todos los subconjuntos de un conjunto representado como lista | conjunto potencia | ejercicio | 2 | puro | — | I-5.2 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/07Subsets-racket.pdf) |
| C211-24-Lec16 | Clase 16: abstracción | abstracción | lectura | 1 | puro | — | I-5.2 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture16.html) |
| C211-24-ps7c | Combinar menús: todas las elecciones de entrada, plato y postre (desafío) | generar combinaciones | ejercicio | 2 | puro | L-99 P26 | I-5.2 | [ver](https://web.archive.org/web/20250122232204/https://legacy.cs.indiana.edu/classes/c211/ps7.html) |
| C211-24-ps8 | Abstraer desde pares de funciones: quitar-si, tabular, listas no vacías, unir, mínimo, plegado de móviles, tabla de multiplicar | abstracción | tarea | 2 | adaptable: los ej. 1–2 abstraen imágenes | — | I-5.2 — receta de abstracción | [ver](https://web.archive.org/web/20241206203959/https://legacy.cs.indiana.edu/classes/c211/ps8.html) |
| C311-a1-15 | Aplicar una función que devuelve listas y concatenar los resultados | orden superior | ejercicio | 2 | puro | SICP 2.2.3 (flatmap) | I-5.2 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-18 | Conjunto potencia de una lista (desafío) | conjuntos, generar | ejercicio | 2 | puro | SICP ej. 2.32 | I-5.2 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-19 | Producto cartesiano de una lista de conjuntos (desafío) | conjuntos, generar | ejercicio | 2 | puro | — | I-5.2 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-254 | Firmas de ordenar con comparador para números y cadenas; abstraerlas | firmas | ejercicio | 1 | puro | — | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afancy-signatures1%29%29) |
| HtDP2e-ej-268 | Ordenar un inventario por la diferencia entre dos precios | ordenamiento | ejercicio | 2 | puro | — | I-5.3 — necesita un ordenamiento propio | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asort-abstract%29%29) |
| HtDP2e-ej-286 | Repetir el orden de inventario con `lambda` | lambda | ejercicio | 1 | puro | HtDP2e-ej-268 | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2sort-abstract%29%29) |
| HtDP2e-ej-292 | `ordenada?` según un comparador recibido | orden superior | ejercicio | 1 | puro | — | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3asorted-curried%29%29) |
| HtDP2e-ej-293 | Función que construye el predicado que especifica una búsqueda | especificaciones | ejercicio | 2 | puro | — | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aspec1%29%29) |
| HtDP2e-ej-294 | Función que construye el predicado que especifica la búsqueda de un índice | especificaciones | ejercicio | 2 | puro | — | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aspec2%29%29) |
| HtDP2e-ej-295 | Predicado generado para validar una lista de posiciones al azar | especificaciones | ejercicio | 2 | adaptable: semilla explícita o lista dada | — | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aspec0%29%29) |
| HtDP2e-ej-430 | Quicksort con una sola comparación, en una función, parametrizado por la comparación | orden superior | ejercicio | 2 | puro | — | I-5.3 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-abstract%29%29) |
| HtDP2e-ej-481 | Fábrica de predicados que decide si una colocación resuelve las n reinas | funciones que devuelven funciones | ejercicio | 2 | puro | — | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aqueen-property-testing%29%29) |
| CS2500-S23-HW9-7 | ¿Están todos los elementos en un rango? Paramétrico en el orden; aplicarlo a cadenas | orden superior | tarea | 2 | puro | — | I-5.3 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-Lab8-3 | Función que, dado un instante, devuelve un "dibujador" de pelotas | funciones que devuelven funciones | lab | 2 | adaptable: devolver posiciones en vez de dibujar | — | I-5.1 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| COMP210-S03-HW8-3 | Visitante que filtra negativos; fábrica currificada de comparadores; filtro parametrizado por la comparación | filtrar, currificación | ejercicio | 2 | puro | — | I-5.3 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw08.htm) |
| CS017-F07-HW6 | lambda, definiciones locales y ámbito [solo título] | ámbito | tarea | 2 | puro | — | I-5.3 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| HtDP2e-ej-269 | Con filtrado: productos baratos, retirar un nombre, intersección de listas de nombres | filtrar | ejercicio | 2 | puro | — | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3ause-filter%29%29) |
| HtDP2e-ej-271 | Con "alguno" y "todos": buscar un nombre por prefijo, verificar una inicial | alguno/todos | ejercicio | 1 | puro | — | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aand-or-map%29%29) |
| HtDP2e-ej-287 | Repetir los filtrados de inventario con `lambda` | lambda | ejercicio | 1 | puro | HtDP2e-ej-269 | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2use-filter%29%29) |
| HtDP2e-ej-289 | Repetir "alguno" y "todos" con `lambda` | lambda | ejercicio | 1 | puro | HtDP2e-ej-271 | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2and-or-map%29%29) |
| HtDP2e-ej-399 | Amigo invisible: permutaciones sin puntos fijos y elección al azar | permutaciones | ejercicio | 2 | adaptable: azar con semilla explícita | L-99 P25 (parcial) | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aperm-xmas%29%29) |
| HtDP2e-ej-404 | ¿Cumple un predicado binario cada par correspondiente de dos listas? | orden superior | ejercicio | 1 | puro | — | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3aandmap2%29%29) |
| HtDP2e-ej-429 | Particiones de quicksort con `filtrar` | filtrar | ejercicio | 1 | puro | — | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aquick-sort-filter%29%29) |
| HtDP2e-mp-16.5-b | Ejemplo resuelto: descartar puntos por encima de un límite con filtrado | filtrar | ejemplo | 1 | puro | — | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_three.html) |
| HtDP2e-mp-16.5-c | Ejemplo resuelto: ¿hay algún punto cerca de uno dado? | alguno/todos | ejemplo | 1 | puro | — | I-5.4 | [ver](https://htdp.org/2026-5-28/Book/part_three.html) |
| CS2500-F14-Ex2-5b | Artículos más caros que un precio, con filtrar | filtrar | examen | 1 | puro | — | I-5.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F14-Ex2-5d | ¿La lista no tiene carne? con una abstracción | andmap | examen | 1 | puro | — | I-5.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F14-Ex2-6 | Generar todos los árboles binarios "frondosos" con n hojas (crédito extra) | generar árboles | examen | 3 | puro | L-99 P55 (variante) | I-5.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F16-Ex2-2b | Resolver la anterior con abstracciones existentes | map, filtrar | examen | 1 | puro | — | I-5.4 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2016-exam2.pdf) |
| CS2500-F17-Ex2-1 | Prefijo más largo de una lista cuyos elementos cumplen un predicado, sin abstracciones | listas, orden superior | examen | 2 | puro | — | I-5.4 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam2.pdf) |
| C311-F24-a1-4 | Quitar los elementos que cumplen un predicado | filtrar | ejercicio | 1 | puro | C311-a1-5 | I-5.4 | [ver](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/a1.html) |
| C311-a1-5 | Escribir filter propio con un predicado | filtrar | ejercicio | 1 | puro | SICP 2.2.3 | I-5.4 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-296 | Verificar a mano los resultados esperados de figuras como predicados | funciones como datos | pregunta | 1 | puro | — | I-5.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3adraw-shape1%29%29) |
| HtDP2e-ej-297 | Distancia entre un punto dado por coordenadas y otro punto | funciones como datos | ejercicio | 1 | puro | — | I-5.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3ashape-distance%29%29) |
| HtDP2e-ej-299 | Conjuntos finitos e infinitos como predicados: agregar, unión, intersección | funciones como datos | ejercicio | 2 | puro | — | I-5.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3ainfinite-set%29%29) |
| HtDP2e-mp-17.5 | Ejemplo resuelto: figuras representadas como predicados de pertenencia | funciones como datos | ejemplo | 2 | puro | — | I-5.7 | [ver](https://htdp.org/2026-5-28/Book/part_three.html) |
| CS2500-F14-Ex2-4a | Componer dos funciones | composición | examen | 1 | puro | — | I-5.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-S23-Lab8-12 | Función que aplica f dos veces | orden superior, composición | lab | 1 | puro | — | I-5.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-13 | Función que aplica f tres veces | orden superior, composición | lab | 1 | puro | — | I-5.5 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| COMP210-S03-Ex2-2 | Componer una lista de funciones en una sola usando foldr | composición | examen | 2 | puro | — | I-5.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam2.scm) |
| C211-24-Lec24 | Clase 24: medir y dibujar curvas | curvas | lectura | 2 | adaptable: medir sí, dibujar no | — | I-5.5 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture24.html) |
| C211-24-lab8 | Mezclar números, puntos y curvas abstrayendo una interpolación | abstracción | lab | 2 | adaptable: listas de puntos en vez de dibujos | — | I-5.5 | [ver](https://web.archive.org/web/20240524064923/https://legacy.cs.indiana.edu/classes/c211/lab8.html) |
| C211-24-ps9 | Conversión de escalas por interpolación, listas de puntos, filtrar visibles, marcas de eje, puntos de una función | orden superior | tarea | 2 | adaptable: se devuelven listas de puntos; el graficado queda fuera | — | I-5.5 | [ver](https://web.archive.org/web/20241206195429/https://legacy.cs.indiana.edu/classes/c211/ps9.html) |
| C311-F15-a2-3 | Ampliar un predicado para aceptar un valor (versión 2015 de stretch) | construir funciones | ejercicio | 2 | puro | C311-a2-3 | I-5.7 | [ver](https://web.archive.org/web/20150930062015/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-3 | Extender un predicado para que también acepte un valor dado | construir funciones | ejercicio | 2 | puro | — | I-5.7 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| HtDP2e-ej-251 | `plegar1`: abstraer suma y producto de una lista | plegado | ejercicio | 2 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabs-sum-prod%29%29) |
| HtDP2e-ej-252 | `plegar2`: abstraer producto y una combinación de figuras | plegado | ejercicio | 2 | adaptable: combinar listas en vez de imágenes | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afold2%29%29) |
| HtDP2e-ej-257 | Escribir versiones propias de `construir-lista` y del plegado izquierdo | plegado | ejercicio | 2 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3adesigning-build-list%29%29) |
| HtDP2e-ej-272 | Concatenar, sumar y multiplicar con plegados; plegado derecho frente a izquierdo | plegado | ejercicio | 2 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afold-append%29%29) |
| HtDP2e-ej-273 | Definir `map` con un plegado | plegado | ejercicio | 2 | puro | SICP ej. 2.33 | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3afold-map%29%29) |
| HtDP2e-ej-274 | Prefijos y sufijos con abstracciones existentes | plegado | ejercicio | 2 | puro | HtDP2e-ej-190 | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aprefix-isl%29%29) |
| HtDP2e-ej-275 | Rehacer el análisis del diccionario con orden superior | orden superior | proyecto | 2 | adaptable: diccionario chico en el código | HtDP2e-ej-197 | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabstraction-in-dictionaries%29%29) |
| HtDP2e-ej-276 | Rehacer las consultas de la colección de música con orden superior | orden superior | proyecto | 2 | adaptable: datos en el código | HtDP2e-ej-204 | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabstraction-in-itunes%29%29) |
| HtDP2e-ej-290 | Repetir los plegados con `lambda` | lambda | ejercicio | 1 | puro | HtDP2e-ej-272 | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2fold-append%29%29) |
| HtDP2e-ej-291 | Repetir `map` mediante plegado | lambda | ejercicio | 1 | puro | HtDP2e-ej-273 | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3a2fold-map%29%29) |
| HtDP2e-ej-407 | Rehacer el filtrado de columnas con un plegado sobre dos listas y fusionarlo con la proyección | plegado | ejercicio | 3 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3arow-filter%2Ffold%29%29) |
| HtDP2e-ej-475 | Rehacer la búsqueda sobre la lista de vecinos con una abstracción de listas | grafos, orden superior | ejercicio | 2 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._fsm._%28exercise._ex~3afind-path6%29%29) |
| HtDP2e-ej-491 | Analizar una solución alternativa con reverse y foldr y compararla | plegado | ejercicio | 2 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3arel-abs-from-reverse%29%29) |
| HtDP2e-ej-506 | map con acumulador | acumulador, orden superior | ejercicio | 2 | puro | — | I-5.1 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3amap-accu%29%29) |
| HtDP2e-ej-507 | Plegado por la izquierda con acumulador en vez de invertir y plegar por la derecha | plegado | ejercicio | 2 | puro | — | I-5.6 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afoldl-designed%29%29) |
| HtDP1e-ext-12 | Sec. 21.4: las figuras que se mueven, ahora con funciones abstractas de listas | orden superior | ejercicio | 2 | adaptable: trasladar figuras como datos | — | I-5.6 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-27.html#node_sec_21.4) |
| CS2500-F14-Ex2-4b | Componer una lista de funciones sin recursión explícita | composición, plegar | examen | 2 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F14-Ex2-5a | Precio total de una lista de compras con plegado | plegar | examen | 1 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/2014-exam2.pdf) |
| CS2500-F17-Ex2-2 | Contar múltiplos y no múltiplos de un número en una lista, con local y abstracciones | plegar, registros | examen | 2 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500f20/2017-exam2.pdf) |
| CS2500-S23-HW9-4 | Concatenar todas las cadenas de una lista con una abstracción | plegar | tarea | 1 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-HW9-5 | Máximo de una lista de no negativos (0 si vacía) con una abstracción | plegar | tarea | 1 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw9.html) |
| CS2500-S23-Lab8-4 | Dibujar el mundo reconociendo un plegado en la firma | plegar | lab | 2 | adaptable: plegar sobre una lista de posiciones | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab9-3 | Deducir la firma de una expresión que combina filter, map, foldr y andmap | firmas | pregunta | 2 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| CS2500-S23-Lab9-4 | Elegir la abstracción de listas adecuada para cada tarea | abstracciones de listas | pregunta | 1 | puro | — | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| CS2500-S23-Lab9-6 | Duplicar cada aparición de una palabra dada en una lista | listas, plegar | lab | 1 | puro | L-99 P14 (variante) | I-5.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| CS2500-S23-Lab11-1 | Sumar una lista de inexactos de derecha a izquierda | plegar, inexactos | lab | 1 | puro | HtDP2e-ej-419 | I-5.6 — plegar-derecha | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-2 | Sumar la misma lista de izquierda a derecha | plegar, inexactos | lab | 1 | puro | HtDP2e-ej-419 | I-5.6 — plegar-izquierda | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| COMP210-S03-HW8-1 | Con map o foldr y sin recursión explícita: crear círculos, trasladar figuras, máximo de una lista con centinela | map, foldr | ejercicio | 2 | adaptable: las figuras son datos, no se dibujan | — | I-5.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw08.htm) |
| COMP210-S03-HW8-5 | map definido con foldr, con y sin visitantes | map con plegado | ejercicio | 2 | puro | HtDP2e-ej-273 | I-5.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw08.htm) |
| COMP210-S03-Lab08 | Funciones abstractas map, filter y foldr; definir funciones con ellas | orden superior | lab | 2 | puro | — | I-5.6 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab08/) |
| CS017-F07-HW7 | Bases de datos como listas de registros [solo título] | registros, orden superior | tarea | 2 | puro | HtDP2e-ej-405 | I-5.6 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW6-4 | Escribir fold y definir varios procedimientos con una sola llamada a foldr | plegado | ejercicio | 2 | puro | — | I-5.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/06LambdaHOPs-racket.pdf) |
| CS017-F17-HW6-5 | Todo con fold: varios procedimientos de lista expresados como un único plegado | plegado | ejercicio | 3 | puro | HtDP2e-ej-273 | I-5.6 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/06LambdaHOPs-racket.pdf) |
| CS017-F17-HW8 | Matrices como listas de listas (en OCaml) [solo título] | matrices | tarea | 2 | puro | HtDP2e-ej-262 | I-5.6 — en OCaml en el original | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/08Matrices-ocaml.pdf) |
| C211-24-Lec18 | Clase 18: abstracciones predefinidas (map, filter, fold) | orden superior | lectura | 1 | puro | — | I-5.6 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture18.html) |
| C211-24-lab15a | Repaso final: estructura de a dos (ByTwoN) con y sin acumulador, plegado propio y abstracción de datos | acumulador, abstracción | lab | 2 | puro | — | I-5.6 | [ver](https://web.archive.org/web/20241105163102/https://legacy.cs.indiana.edu/classes/c211/lab15.html) |
| C311-a1-17 | Escribir un plegado por la derecha con función binaria y valor inicial | plegar | ejercicio | 2 | puro | SICP 2.2.3 (accumulate) | I-5.6 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| C311-a1-20 | Rehacer nueve funciones anteriores con el plegado, sin autorreferencia (desafío) | plegar | ejercicio | 2 | puro | — | I-5.6 | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| HtDP2e-ej-437 | Instanciar el esquema generativo general para longitud, negación y mayúsculas | esquema generativo | ejercicio | 2 | puro | — | I-5.8 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agenerative-length%29%29) |
| CS2500-S23-Lab9-7 | Implementar build-list (construir lista aplicando f a 0..n-1) | orden superior, generar | lab | 1 | puro | — | I-5.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab9.html) |
| CS2500-S23-Lab10-6 | Generar la curva fractal del dragón por iteraciones sobre el camino | recursión generativa, fractales | lab | 2 | adaptable: devolver el camino como lista de direcciones | — | I-5.8 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| COMP210-S03-Ex3-1 | Plegado a izquierda sobre naturales | funcionales recursivos | examen | 2 | puro | — | I-5.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam3.scm) |
| COMP210-S03-HW8-2 | Visitantes (registro con caso base y caso inductivo) para contar elementos con acumulación hacia atrás y hacia adelante | plegado como registro | ejercicio | 3 | puro | — | I-5.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw08.htm) |
| COMP210-S03-HW8-4 | Plegado a derecha sobre naturales | funcionales recursivos | ejercicio | 2 | puro | — | I-5.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw08.htm) |
| COMP210-S03-HW8-6 | Visitante que devuelve el último elemento; plegado a izquierda y ordenamiento como visitantes (extra) | funcionales recursivos | ejercicio | 3 | puro | — | I-5.8 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw08.htm) |
| CS017-F17-HW6-2 | Escribir unfold: la lista de f aplicada a 0, 1, ..., n-1 | generadores, orden superior | ejercicio | 2 | puro | — | I-5.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/06LambdaHOPs-racket.pdf) |
| C211-24-lab12b | Terreno aleatorio por desplazamiento del punto medio | recursión generativa | lab | 2 | adaptable: azar con semilla explícita; se devuelven puntos | — | I-5.8 | [ver](https://web.archive.org/web/20240918193139/https://legacy.cs.indiana.edu/classes/c211/lab12.html) |
| C211-24-ps11b | Generar fractales (Koch, árbol) como listas de pasos de tortuga | recursión generativa | tarea | 3 | adaptable: se genera la lista de pasos, no se dibuja | — | I-5.8 | [ver](https://web.archive.org/web/20250125092457/https://legacy.cs.indiana.edu/classes/c211/ps11.html) |
| C311-a2-13 | Llevar Ackermann a una forma general parametrizada por la operación (huecos a completar) | recursión, generalización | ejercicio | 3 | puro | SICP ej. 1.10 | I-5.8 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| HtDP2e-ej-478 | Razonar a mano las colocaciones posibles de reinas en un tablero de 3×3 | n reinas | pregunta | 1 | puro | L-99 P90 | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3a3queens%29%29) |
| HtDP2e-ej-479 | ¿Se amenazan dos reinas ubicadas en dos casillas dadas? | n reinas | ejercicio | 1 | puro | L-99 P90 (parte) | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aqueens-threatened%29%29) |
| HtDP2e-ej-480 | Mostrar un tablero n×n con reinas en las posiciones dadas | n reinas | ejercicio | 1 | adaptable: tablero como lista de cadenas | — | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aqueen-render%29%29) |
| HtDP2e-ej-482 | Colocar n reinas con vuelta atrás sobre un tablero parcialmente ocupado | vuelta atrás | ejercicio | 3 | puro | L-99 P90 | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aqueens-solve%29%29) |
| HtDP2e-ej-483 | Elegir una representación del tablero y escribir sus tres funciones auxiliares | vuelta atrás | ejercicio | 2 | puro | L-99 P90 | I-5.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aqueens-board%29%29) |
| HtDP1e-ext-14 | Sec. 28.2: ubicar n reinas con vuelta atrás | vuelta atrás | ejercicio | 3 | puro | L-99 P90 | I-5.9 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-35.html#node_sec_28.2) |
| HtDP1e-ext-16 | Sec. 32.2: misioneros y caníbales con búsqueda por niveles y un acumulador de caminos | búsqueda en anchura | ejercicio | 3 | puro | HtDP2e-ej-521 | I-5.9 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-40.html#node_sec_32.2) |
| HtDP1e-ext-17 | Sec. 32.3: solitario de clavijas en un tablero triangular, búsqueda de una secuencia de saltos | vuelta atrás | ejercicio | 3 | puro | — | I-5.9 | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-40.html#node_sec_32.3) |
| COMP210-S03-Ex3-4 | Encontrar una salida y un camino en un laberinto por recursión generativa | búsqueda, grafos | examen | 3 | adaptable: laberinto dado como dato, sin azar | — | I-5.9 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam3.scm) |
| COMP210-S03-HW10 | Misioneros y caníbales por recursión generativa: estados, sucesores, filtrado de ilegales, búsqueda por niveles, sin mutación (usa HtDP 1e 32.2) | búsqueda en anchura | tarea | 3 | puro | HtDP2e-ej-521 | I-5.9 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw10.htm) |
| COMP210-S03-Lab14 | Evaluación estática de tableros, minimax y poda alfa-beta para el proyecto | búsqueda en juegos | lab | 3 | puro | — | I-5.9 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab14/) |
| CS017-F07-HW8 | Búsqueda [solo título] | búsqueda | tarea | 2 | puro | — | I-5.9 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab05 | Conjuntos, subconjuntos y suma de subconjunto [solo título] | conjuntos | lab | 2 | puro | — | I-5.9 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab09 | Nim [solo título] | juegos | lab | 2 | puro | — | I-5.9 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW7-3 | Suma de subconjunto, subconjuntos de tamaño k y suma de subconjunto de tamaño k | generar y probar | ejercicio | 3 | puro | L-99 P26 | I-5.9 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/07Subsets-racket.pdf) |
| CS017-F17-Lab05 | Subsecuencia, subsecuencia común más larga y alineamiento con huecos, con diagrama recursivo previo | búsqueda, dos listas | lab | 3 | puro | — | I-5.9 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/05Search-racket.pdf) |
| CS017-F17-Lab11 | Juego de dos jugadores para el proyecto final (OCaml) [solo título] | juegos | lab | 2 | puro | — | I-5.9 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/11Game-ocaml.pdf) |
| C211-24-Lec27 | Clase 27: el camino no tomado (vuelta atrás) [sin verificar el contenido] | búsqueda | lectura | 2 | puro | — | I-5.9 | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture27.html) |

### Parte I, Capítulo 6 — Evaluación diferida y cálculo lambda (42)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CS017-F18-HW2-6 | Escribir un if como procedimiento, usarlo en una función y explicar por qué falla al reemplazar la forma especial | orden de evaluación, formas especiales | ejercicio | 2 | puro | SICP ej. 1.6 | I-6.1 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/02WarmUp-racket.pdf) |
| HtDP2e-ej-298 | Representar una secuencia infinita como función de los naturales | flujos como funciones | ejercicio | 2 | adaptable: secuencia de números en vez de imágenes | — | I-6.3 — secuencia infinita como función de los naturales | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aanimate%29%29) |
| C311-a7-B | Flujo infinito de tribonacci con un cons demorado (desafío) | flujos | ejercicio | 2 | puro | SICP 3.5.2 | I-6.3 — cons demorado con delay/force, sin macro | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| HtDP2e-ej-511 | Marcar el ámbito de cada ocurrencia ligadora con flechas | ámbito | pregunta | 2 | puro | — | I-6.4 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3abinding1%29%29) |
| HtDP2e-ej-512 | Predicados y selectores para variables, lambdas y aplicaciones como listas | términos lambda | ejercicio | 1 | puro | — | I-6.4 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afree-bound-access%29%29) |
| HtDP2e-ej-513 | Representar los mismos términos con registros en vez de listas | términos lambda | ejercicio | 1 | puro | — | I-6.4 — struct → lista etiquetada | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afree-bound-dd0%29%29) |
| HtDP2e-ej-514 | Término donde una variable aparece libre y ligada; probar la detección | ámbito | ejercicio | 1 | puro | — | I-6.4 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afree-bound-both%29%29) |
| HtDP2e-ej-515 | Marcar cada ocurrencia de variable como libre o ligada en el término | ámbito, acumulador | ejercicio | 2 | puro | — | I-9 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afree-bound-undeclared%29%29) |
| HtDP2e-ej-516 | Rehacer la detección de no declaradas sobre la representación con registros | ámbito | ejercicio | 2 | puro | — | I-9 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afree-bound-dd1%29%29) |
| HtDP2e-ej-517 | Reemplazar cada variable por la distancia a su lambda (índices de De Bruijn) | ámbito, acumulador | ejercicio | 3 | puro | — | I-6.4 — índices de De Bruijn (★★★) | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3afree-bound1%29%29) |
| HtDP2e-mp-33.1 | Ejemplo resuelto: hallar variables no declaradas en términos lambda (acumulador de declaradas) | ámbito, acumulador | ejemplo | 2 | puro | — | I-9 | [ver](https://htdp.org/2026-5-28/Book/part_six.html) |
| C311-F15-a2-D2 | Decidir si dos expresiones lambda son alfa-equivalentes | alfa-equivalencia | ejercicio | 3 | puro | — | I-6.4 | [ver](https://web.archive.org/web/20150930062015/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2 | Repaso de recursión y variables libres y ligadas en el cálculo lambda | cálculo lambda | tarea | 2 | puro | — | I-6.4 — parte 1 a caps. 3 y 5 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-5 | Reconocer expresiones bien formadas del cálculo lambda | cálculo lambda | ejercicio | 2 | puro | — | I-6.4 — match → cond sobre listas | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-6 | ¿Aparece una variable en una expresión lambda? | cálculo lambda | ejercicio | 1 | puro | — | I-6.4 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-7 | Lista de todas las variables que aparecen | cálculo lambda | ejercicio | 1 | puro | — | I-6.4 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-8 | Variables que aparecen, sin repetidos | cálculo lambda | ejercicio | 1 | puro | — | I-6.4 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-9 | ¿Aparece libre una variable? | variables libres | ejercicio | 2 | puro | — | I-9 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-10 | ¿Aparece ligada una variable? | variables ligadas | ejercicio | 2 | puro | — | I-9 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-11 | Conjunto de variables libres de una expresión | variables libres | ejercicio | 2 | puro | — | I-9 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-12 | Conjunto de variables ligadas de una expresión | variables ligadas | ejercicio | 2 | puro | — | I-9 | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a2-16 | Decidir a la vez si una variable aparece libre y ligada, devolviendo dos resultados (postre) | cálculo lambda | ejercicio | 2 | puro | — | I-9 — devolver una lista en vez de values | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a3-1 | Reemplazar variables por su dirección léxica (cantidad de lambdas intermedias) | direcciones léxicas | ejercicio | 2 | puro | — | I-6.4 — acumulador con las variables ligadas | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| HtDP2e-ej-284 | Traza de autoaplicación: identidad, y el cálculo que no termina | lambda | pregunta | 2 | puro | — | I-6.5 — término sin forma normal | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aeval-lambda3%29%29) |
| CS2500-S23-Lab8-14 | Aplicar f una vez y cero veces: los "repetidores" básicos | numerales de Church | lab | 2 | puro | — | I-6.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-15 | De repetidor a natural: cuántas veces aplica su argumento | numerales de Church | lab | 2 | puro | — | I-6.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-16 | Sucesor de un repetidor | numerales de Church | lab | 2 | puro | — | I-6.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-17 | De natural a repetidor por recursión sobre n | numerales de Church | lab | 2 | puro | — | I-6.6 | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| C311-a3-6 | Numerales de Church y su aritmética (postre) | codificación de Church | ejercicio | 3 | puro | SICP ej. 2.6 | I-6.6 | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| C311-a1-22 | Escribir un quine no trivial en Scheme (postre) | quote, autorreferencia | ejercicio | 3 | puro | — | III — opcional, junto a la autoaplicación | [ver](https://web.archive.org/web/20220309041829/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-1) |
| CS017-F07-Lab10 | Inducción [solo título] | inducción | lab | 2 | puro | — | I-6.8 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW1-4 | Desafío sin nota: naturales construidos con un sucesor y por qué la construcción es inductiva | naturales de Peano, inducción | pregunta | 3 | puro | — | I-6.8 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/01Homework-racket.pdf) |
| C311-a12-B1 | Demostrar la asociatividad de la mónada de listas (desafío) | razonamiento ecuacional | ejercicio | 3 | puro | — | I-6.8 — opcional, como prueba ecuacional | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| HtDP2e-ej-403 | Representar bases de datos con esquema de etiquetas y predicados como registros | base de datos | ejercicio | 1 | puro | — | I-8 — opción de proyecto; struct → lista | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3adb-choice-of-rep%29%29) |
| HtDP2e-ej-405 | Quedarse con ciertas columnas de cada fila según una lista de booleanos | base de datos | ejercicio | 2 | puro | — | I-8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3arow-filter%29%29) |
| HtDP2e-ej-406 | Sacar de la recursión un cálculo que no cambia entre llamadas | base de datos, eficiencia | ejercicio | 1 | puro | — | I-8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3arow-project-hoist%29%29) |
| HtDP2e-ej-408 | Seleccionar filas que cumplen un predicado, proyectadas a ciertas etiquetas | base de datos | ejercicio | 2 | puro | — | I-8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3adb-select%29%29) |
| HtDP2e-ej-409 | Reordenar las columnas de una base según una lista de etiquetas | base de datos | ejercicio | 3 | puro | — | I-8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3adb-reorder%29%29) |
| HtDP2e-ej-410 | Unión de dos bases con el mismo esquema, sin filas repetidas | base de datos | ejercicio | 2 | puro | — | I-8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3adb-union%29%29) |
| HtDP2e-ej-411 | Reunión (join) de dos bases traduciendo la última columna de la primera | base de datos | ejercicio | 3 | puro | — | I-8 | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._db._%28exercise._ex~3adb-join%29%29) |
| CS017-F07-Proy-Bignum | Bignum: aritmética de enteros grandes como listas [solo título] | aritmética con listas | proyecto | 3 | puro | — | I-3 | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-Proy-Bignum | Enteros de tamaño arbitrario como listas de dígitos en base grande: suma, producto y análisis de costo | aritmética con listas | proyecto | 3 | puro | — | I-3 — o práctica larga del cap. 3 | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/projects/bignum-racket.pdf) |

### Parte II — *Simply Scheme*: proyectos y primeros efectos (17)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| HtDP2e-ej-220 | Ejemplos de estados de un Tetris simplificado y su dibujo | world | ejercicio | 2 | adaptable: estados como datos, sin dibujo | — | II — proyecto de juego textual | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3atetris0%29%29) |
| HtDP2e-ej-221 | Bloques que caen y se apilan | simulación | proyecto | 3 | adaptable: paso de caída como función pura | — | II — proyecto de juego textual | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3atetris1%29%29) |
| HtDP2e-ej-222 | Mover el bloque que cae a izquierda y derecha si hay lugar | simulación | proyecto | 2 | adaptable: comandos como lista de símbolos | — | II — proyecto de juego textual | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3atetris2%29%29) |
| HtDP2e-ej-223 | Terminar el juego cuando una columna llega arriba | simulación | proyecto | 2 | adaptable: predicado puro de fin | — | II — proyecto de juego textual | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3atetris3%29%29) |
| HtDP1e-ext-18 | Sec. 37.5: recorrer lugares conectados (un juego de aventura en un campus) con estado | estado | ejercicio | 3 | no | — | II | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-46.html#node_sec_37.5) |
| HtDP1e-ext-19 | Sec. 41.4: las figuras que se mueven, por última vez, mutando estructuras | mutación | ejercicio | 2 | no | — | II | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-51.html#node_sec_41.4) |
| CS2500-S23-HW7-1 | Juego de encajar piezas de cuatro bloques (Tetris sin borrar filas), en parejas | proyecto world | proyecto | 3 | adaptable: lógica de grilla como listas (caer, mover, rotar, congelar) | HtDP2e-ej-220; HtDP2e-ej-221 | II — proyecto integrador | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw7.html) |
| CS2500-S23-HW10-1 | Fusionar el código de dos compañeros y reescribir el juego con map/filter/foldr y local | refactorización | proyecto | 2 | adaptable: sobre la lógica pura del juego | — | II | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw10.html) |
| CS2500-S23-HW10-2 | Agregar al juego el borrado de filas completas y el descenso de lo de arriba | listas de listas | proyecto | 2 | adaptable: grilla como lista de filas | HtDP2e-ej-221 (ampliado) | II — proyecto integrador | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw10.html) |
| COMP210-S03-Lab11 | Secuenciación, set!, mutación de campos de estructuras y un poco de E/S | estado | lab | 2 | no | — | II | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab11/) |
| COMP210-S03-Lab12 | Vectores y bucles con mutación | vectores, bucles | lab | 2 | no | — | II | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab12/) |
| COMP210-S03-Proy-Connect5 | Jugador automático de Cinco en Línea contra un árbitro; extra: búsqueda minimax con poda | juegos, búsqueda | proyecto | 3 | adaptable: función tablero → jugada; el árbitro con E/S queda fuera | — | II — proyecto integrador con E/S; el núcleo puro cabe en I-5.9 | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/Connect5/) |
| CS017-F07-Proy-Eliza | Eliza [solo título] | patrones | proyecto | 3 | adaptable: diálogo como lista de frases en lugar de E/S | — | II | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Proy-Game | Juego de dos jugadores [solo título] | juegos | proyecto | 3 | adaptable: sin interfaz interactiva | — | II | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-Proy-Eliza | Eliza: respuestas por reglas de patrones sobre frases (OCaml) [solo título] | patrones | proyecto | 3 | puro | — | II — como el reconocedor de patrones de Simply Scheme | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/projects/eliza-ocaml.pdf) |
| CS017-F17-Proy-Game | Jugador de un juego de dos personas con minimax (OCaml) [solo título] | juegos, búsqueda | proyecto | 3 | adaptable: la interfaz interactiva queda fuera | — | II | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/projects/game-ocaml.pdf) |
| C311-a2-15 | Búsqueda en cadena con compresión de caminos usando cajas mutables (desafío) | mutación | ejercicio | 3 | adaptable: cajas → set-car! o vectores | — | II — primer uso motivado de mutación | [ver](https://web.archive.org/web/20220308235705/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-2) |

### Parte III — SICP: abstracción con datos, estado, evaluadores (63)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| HtDP2e-ej-356 | Extender las expresiones con aplicación de funciones de un parámetro | intérpretes | ejercicio | 2 | puro | SICP 4.1 (parcial) | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-one-def%29%29) |
| HtDP2e-ej-357 | Evaluar con una única definición de función, sustituyendo el argumento en el cuerpo | intérpretes | ejercicio | 3 | puro | SICP 4.1 (parcial) | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-eval-def1%29%29) |
| HtDP2e-ej-358 | Representar definiciones de función (nombre, parámetro, cuerpo) y listas de ellas | intérpretes | ejercicio | 2 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-prog-dd%29%29) |
| HtDP2e-ej-359 | Evaluar aplicaciones buscando la definición en una lista de definiciones | intérpretes | ejercicio | 3 | puro | SICP 4.1 (parcial) | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-eval-def%29%29) |
| HtDP2e-ej-360 | Área de definiciones con constantes y funciones mezcladas; buscar una constante | intérpretes | ejercicio | 2 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-da-all%29%29) |
| HtDP2e-ej-361 | Evaluador completo con constantes y funciones de un parámetro | intérpretes | ejercicio | 3 | puro | SICP 4.1 | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-eval-all%29%29) |
| HtDP2e-ej-362 | Intérprete que recibe expresión y definiciones citadas, las analiza y evalúa | intérpretes | proyecto | 3 | puro | SICP 4.1 | III | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3absl-all-sexpr%29%29) |
| HtDP2e-ej-412 | Sumar números de punto flotante de tamaño fijo (mantisa y exponente) con desborde | abstracción de datos, números | ejercicio | 3 | puro | — | III — como SICP 2.1 (barreras de abstracción) | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3ainex-arith-plus%29%29) |
| HtDP2e-ej-413 | Multiplicar números de punto flotante de tamaño fijo con ajuste de exponente | abstracción de datos, números | ejercicio | 3 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3ainex-arith-times%29%29) |
| HtDP2e-ej-445 | Prueba y tabla de pasos de la bisección sobre un polinomio de raíces conocidas | bisección | ejercicio | 1 | puro | SICP 1.3.3 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-example%29%29) |
| HtDP2e-ej-446 | Experimentar la bisección con distintas tolerancias | bisección | ejercicio | 1 | puro | SICP 1.3.3 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-test%29%29) |
| HtDP2e-ej-447 | Bisección sobre un intervalo que contiene dos raíces | bisección | pregunta | 1 | puro | SICP 1.3.3 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-test2%29%29) |
| HtDP2e-ej-448 | Argumento de terminación de la bisección | terminación | ejercicio | 2 | puro | SICP 1.3.3 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-termination%29%29) |
| HtDP2e-ej-449 | Evitar recalcular f en los extremos con definiciones locales y un auxiliar | bisección, eficiencia | ejercicio | 2 | puro | SICP 1.3.3 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-locals%29%29) |
| HtDP2e-ej-450 | Simplificar la bisección para funciones monótonas crecientes | bisección | ejercicio | 1 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3afind-root-monotonic%29%29) |
| HtDP2e-ej-455 | Pendiente aproximada de una función en un punto | Newton | ejercicio | 1 | puro | SICP 1.3.4 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aslope%29%29) |
| HtDP2e-ej-456 | Raíz de la recta tangente a una función en un punto | Newton | ejercicio | 1 | puro | SICP 1.3.4 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aroot-of-tangent%29%29) |
| HtDP2e-ej-458 | Integrar con la regla de Kepler (dos trapecios) | integración numérica | ejercicio | 1 | puro | SICP 1.3.1 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aintegral-kepler%29%29) |
| HtDP2e-ej-459 | Integrar sumando rectángulos de altura en el punto medio | integración numérica | ejercicio | 2 | puro | SICP 1.3.1 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aintegral-rectangle%29%29) |
| HtDP2e-ej-460 | Integrar por divide y vencerás, con Kepler en intervalos chicos | integración numérica | ejercicio | 2 | puro | SICP ej. 1.29 (idea) | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aintegral-dc%29%29) |
| HtDP2e-ej-461 | Integración adaptativa; qué aspecto mejora garantizadamente | integración numérica | ejercicio | 3 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3aadaptive-integral%29%29) |
| HtDP2e-ej-462 | ¿Satisface una solución un sistema de ecuaciones dado como listas de coeficientes? | Gauss | ejercicio | 2 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agauss-data%29%29) |
| HtDP2e-ej-463 | Comprobar a mano y con la función que un sistema transformado tiene la misma solución | Gauss | pregunta | 1 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agauss-equiv2%29%29) |
| HtDP2e-ej-464 | Comprobar otro sistema transformado del mismo modo | Gauss | pregunta | 1 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agauss-equiv%29%29) |
| HtDP2e-ej-465 | Restar un múltiplo de una ecuación a otra para anular su primer coeficiente | Gauss | ejercicio | 2 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agauss-subtract%29%29) |
| HtDP2e-ej-466 | Triangular un sistema por recursión generativa, con las preguntas de la receta | Gauss | ejercicio | 3 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3atriangulate1%29%29) |
| HtDP2e-ej-467 | Triangular rotando ecuaciones para evitar un pivote cero; ¿termina siempre? | Gauss, terminación | ejercicio | 3 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3atriangulate2%29%29) |
| HtDP2e-ej-468 | Señalar error si todas las ecuaciones empiezan con coeficiente cero | Gauss | ejercicio | 2 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3atriangulate3%29%29) |
| HtDP2e-ej-469 | Resolver un sistema triangular por sustitución hacia atrás | Gauss | ejercicio | 3 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agauss-solve%29%29) |
| HtDP2e-ej-470 | Eliminación gaussiana completa: triangular y resolver | Gauss | proyecto | 2 | puro | — | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html#%28counter._%28exercise._ex~3agauss-complete%29%29) |
| HtDP2e-mp-27.2 | Ejemplo resuelto: raíz de una función continua por bisección (problema del cohete) | bisección | ejemplo | 2 | puro | SICP 1.3.3 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html) |
| HtDP2e-mp-28.2 | Ejemplo resuelto: distancia recorrida como área bajo la curva de velocidad | integración numérica | ejemplo | 2 | puro | SICP 1.3.1 | III | [ver](https://htdp.org/2026-5-28/Book/part_five.html) |
| HtDP2e-mp-28.3 | Ejemplo resuelto: sistema de ecuaciones lineales de un trueque y eliminación gaussiana | Gauss | ejemplo | 3 | puro | — | III — o proyecto I-6.9 | [ver](https://htdp.org/2026-5-28/Book/part_five.html) |
| HtDP1e-ext-13 | Sec. 27.5: eliminación gaussiana sobre sistemas representados como listas | recursión generativa, numérico | ejercicio | 3 | puro | HtDP2e-ej-470 | III | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-34.html#node_sec_27.5) |
| CS2500-S23-HW11-1 | Extender un intérprete de un Scheme mínimo con and/or de cortocircuito | intérpretes, entornos | tarea | 3 | puro | SICP ej. 4.4 | III — evaluador metacircular | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw11.html) |
| CS2500-S23-HW11-2 | Agregar let al intérprete (crédito extra), extendiendo el entorno | intérpretes, ámbito léxico | tarea | 3 | puro | SICP ej. 4.6 | III — evaluador metacircular | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw11.html) |
| COMP210-S03-Ex3-2 | Lista inmutable construida con fábricas y clausuras (vacía y no vacía) más visitantes | datos como procedimientos | examen | 3 | puro | SICP 2.1.3 | III | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam3.scm) |
| COMP210-S03-Ex3-3 | Contadores con estado mutable | estado | examen | 2 | no | SICP 3.1.1 | III | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Exams/exam3.scm) |
| COMP210-S03-Lab13 | Diccionario como objeto con estado local compartido por varias funciones | clausuras con estado | lab | 2 | no | SICP 3.1 | III | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Labs/Lab13/) |
| CS017-F07-Proy-Schemeleh | Schemeleh: intérprete de un subconjunto de Scheme en Scheme [solo título] | intérpretes | proyecto | 3 | puro | SICP 4.1 | III | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F17-HW9 | Rackettecita: evaluador de un subconjunto mínimo de Racket escrito en OCaml [solo título] | intérpretes | tarea | 3 | puro | SICP 4.1 | III | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/09Rackettecita-ocaml.pdf) |
| CS017-F17-HW10 | Tipos abstractos de datos en OCaml [solo título] | TAD | tarea | 2 | puro | — | III | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/10ADTs-ocaml.pdf) |
| CS017-F17-Lab08 | Entornos y ligaduras (OCaml) [solo título] | modelo de entornos | lab | 2 | puro | — | III | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/08Environments-ocaml.pdf) |
| CS017-F17-Lab09 | Tipos abstractos de datos (OCaml) [solo título] | TAD | lab | 2 | puro | — | III | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/09ADTs-ocaml.pdf) |
| CS017-F17-Proy-Rackette | Rackette: intérprete de un subconjunto de Racket escrito en OCaml [solo título] | intérpretes | proyecto | 3 | puro | SICP 4.1 | III | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/projects/rackette-ocaml.pdf) |
| C311-F15-a4 | Intérprete con alcance dinámico y comparación con el léxico | alcance dinámico | tarea | 3 | puro | SICP ej. 4.x [sin verificar] | III | [ver](https://web.archive.org/web/20150930063722/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-4) |
| C311-F15-a4-2 | Distinguir números de direcciones léxicas con una etiqueta constante | direcciones léxicas | ejercicio | 1 | puro | — | III | [ver](https://web.archive.org/web/20150930063722/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-4) |
| C311-F15-a4-3 | Agregar una lambda de alcance dinámico al intérprete | alcance dinámico | ejercicio | 3 | puro | — | III | [ver](https://web.archive.org/web/20150930063722/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-4) |
| C311-F15-a4-B | Independencia de representación aplicada a otro componente del intérprete (desafío) | independencia de representación | ejercicio | 3 | puro | — | III | [ver](https://web.archive.org/web/20150930063722/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-4) |
| C311-F15-a4-D | Analizar expresiones que divergen o fallan en el intérprete (postre) [sin verificar el detalle] | semántica | ejercicio | 3 | puro | — | III | [ver](https://web.archive.org/web/20150930063722/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-4) |
| C311-a3 | Direcciones léxicas e intérpretes con entornos independientes de la representación | intérpretes | tarea | 3 | puro | SICP 4.1 | III | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| C311-a3-2 | Intérprete de un lenguaje chico (números, lambda, if, let, *) con entornos como procedimientos | intérpretes | ejercicio | 3 | puro | SICP 4.1 | III | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| C311-a3-3 | Misma interpretación pero con auxiliares de entorno que ocultan la representación | independencia de representación | ejercicio | 3 | puro | SICP 4.1.3 | III | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| C311-a3-4 | Agregar asignación y secuencia de dos expresiones al intérprete (desafío) | estado en intérpretes | ejercicio | 3 | adaptable: cajas en el entorno; Parte III admite efectos | SICP 4.1 | III | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| C311-a3-5 | Intérprete de cálculo lambda con índices de De Bruijn (desafío) | intérpretes | ejercicio | 3 | puro | — | III | [ver](https://web.archive.org/web/20220309030441/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-3) |
| C311-a4 | Intérprete con entornos como listas de asociación y clausuras como listas etiquetadas | intérpretes | tarea | 3 | puro | SICP 4.1.3 | III | [ver](https://web.archive.org/web/20220302175130/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-int) |
| C311-a4-1 | Reescribir el intérprete de a3 con estructuras de datos para entornos y clausuras | independencia de representación | ejercicio | 3 | puro | SICP 4.1.3 | III | [ver](https://web.archive.org/web/20220302175130/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-int) |
| C311-a5 | Cuatro intérpretes que difieren en el pasaje de parámetros | pasaje de parámetros | tarea | 3 | adaptable: cajas y random; Parte III admite efectos | SICP 4.2 | III | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |
| C311-a5-1 | Intérprete con llamada por valor, asignación y secuencia | pasaje de parámetros | ejercicio | 2 | adaptable: cajas | SICP 4.1 | III | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |
| C311-a5-2 | Intérprete con llamada por referencia, donde la asignación se ve desde quien llama | pasaje de parámetros | ejercicio | 3 | adaptable: cajas | — | III | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |
| C311-a5-3 | Intérprete con llamada por nombre (argumentos como thunks) | evaluación perezosa | ejercicio | 3 | adaptable: random con semilla | SICP 4.2 | III | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |
| C311-a5-4 | Intérprete con llamada por necesidad (thunks memorizados) | evaluación perezosa | ejercicio | 3 | adaptable: memoria con cajas | SICP 4.2.2 | III | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |
| C311-a5-5 | Un cons que no evalúa sus argumentos dentro del intérprete perezoso (desafío) | datos perezosos | ejercicio | 3 | adaptable: cajas | SICP 4.2.3 | III | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |

### Parte IV — Scheme avanzado: control (69)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| C311-a6 | Pasar a estilo de paso de continuaciones (CPS) una serie de funciones | CPS | tarea | 2 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-1 | CPS de la conversión de binario (lista de bits) a decimal | CPS | ejercicio | 1 | puro | C311-a1-13 | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-2 | CPS del producto de una lista de números | CPS | ejercicio | 1 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-3 | CPS del producto que corta al encontrar un cero | CPS | ejercicio | 1 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-4 | Variante que ante un cero devuelve sin invocar la continuación (salida temprana) | CPS, escapes | ejercicio | 2 | puro | TSPL4 3.3 (producto con salida) | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-5 | CPS de quitar el primer 9 en un recorrido en preorden de una lista anidada | CPS sobre árboles | ejercicio | 2 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-6 | CPS del conteo de pares cons de una estructura | CPS sobre árboles | ejercicio | 2 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-7 | CPS de la búsqueda encadenada en una sustitución | CPS | ejercicio | 2 | puro | C311-a2-4 | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-8 | CPS de la función de Ackermann | CPS | ejercicio | 2 | puro | SICP ej. 1.10 | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-9 | CPS de Fibonacci escrito con autoaplicación | CPS | ejercicio | 2 | puro | SICP 1.2.2 | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-10 | CPS de un desplegado (unfold) cuyos argumentos funcionales también pasan a CPS | CPS, orden superior | ejercicio | 3 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-11 | CPS de la unificación sintáctica de primer orden | CPS, unificación | ejercicio | 3 | puro | SICP 4.4.4.4 | IV u1 — se retoma en u7 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-12 | CPS de un map currificado que recibe funciones ya en CPS | CPS, orden superior | ejercicio | 2 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-13 | Reescribir un uso concreto del map currificado con la versión en CPS | CPS | ejercicio | 2 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-14 | CPS de una función extraña que se devuelve a sí misma (desafío) | CPS, autoaplicación | ejercicio | 3 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-15 | Reescribir su uso con la versión en CPS (desafío) | CPS | ejercicio | 3 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-16 | CPS de un combinador de punto fijo aplicado (desafío) | CPS, combinador Y | ejercicio | 3 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a6-17 | Pasar a CPS por segunda vez el resultado anterior (desafío) | CPS | ejercicio | 3 | puro | — | IV u1 | [ver](https://web.archive.org/web/20220309070559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6) |
| C311-a7-D | Escribir un transformador automático a CPS para el cálculo lambda (postre) | transformación CPS | proyecto | 3 | puro | EOPL 6.3 | IV u1 — proyecto opcional | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7 | let/cc, lex extendido y un intérprete llevado paso a paso a CPS con continuaciones como datos | continuaciones | tarea | 3 | puro | EOPL 5.1 | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-II-1 | Ampliar lex con aplicación, cero, producto, letcc y throw | direcciones léxicas | ejercicio | 2 | puro | C311-a3-1 | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-1 | Pasar a CPS el intérprete léxico (con el truco de let) | intérprete en CPS | ejercicio | 3 | puro | EOPL 5.1 | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-2 | Introducir apply-env, apply-closure y apply-k | intérprete en CPS | ejercicio | 2 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-3 | Introducir extend-env en lugar de lambdas sueltas | independencia de representación | ejercicio | 2 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-4 | Renombrar parámetros de extend-env para preparar la desfuncionalización | desfuncionalización | ejercicio | 1 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-5 | Entornos como listas etiquetadas en vez de procedimientos | desfuncionalización | ejercicio | 2 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-6 | Quitar la cláusula de respaldo de apply-env | desfuncionalización | ejercicio | 1 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-7 | Introducir make-closure | independencia de representación | ejercicio | 1 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-8 | Clausuras como listas etiquetadas | desfuncionalización | ejercicio | 2 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-9 | Constructores para cada continuación, de adentro hacia afuera | continuaciones como datos | ejercicio | 2 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-10 | Renombrar parámetros de los constructores de continuaciones | desfuncionalización | ejercicio | 1 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-11 | Continuaciones como listas etiquetadas interpretadas por apply-k | continuaciones como datos | ejercicio | 3 | puro | EOPL 5.1 | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a7-III-12 | Quitar la cláusula de respaldo de apply-k y comprobar que no quedan procedimientos | desfuncionalización | ejercicio | 1 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a12-B2 | Ejercicios con la mónada de continuaciones e intérprete monádico en CPS (desafío) | mónada de continuaciones | ejercicio | 3 | puro | — | IV u2 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a8 | Registración y trampolines sobre programas en CPS | trampolines | tarea | 2 | adaptable: registros con set! (Parte IV admite efectos) | EOPL 5.2–5.3 | IV u3 | [ver](https://web.archive.org/web/20220808002556/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-8) |
| C311-a8-2 | Continuaciones como datos y trampolinado de un programa dado | trampolines | ejercicio | 2 | puro | EOPL 5.2 | IV u3 | [ver](https://web.archive.org/web/20220808002556/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-8) |
| C311-a9-8 | Montar y desmontar el trampolín sobre el contador de programa | trampolines | ejercicio | 2 | adaptable: set! permitido en Parte IV | — | IV u3 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a8-1 | Describir un Fibonacci en CPS, registrarlo, invocarlo y correrlo en un bi-trampolín | registración, trampolín | ejercicio | 2 | adaptable: set! permitido en Parte IV | — | IV u4 | [ver](https://web.archive.org/web/20220808002556/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-8) |
| C311-a9 | Llevar el intérprete de a7 a ParentheC y traducirlo a C o Python, con demostración oral | registración | proyecto | 3 | adaptable: set! permitido en Parte IV | EOPL 5.3 | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-1 | Reemplazar match por uniones (define-union/union-case) para expresiones | uniones etiquetadas | ejercicio | 2 | puro | — | IV u4 — listas etiquetadas y case en R7RS | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-2 | Clausuras como unión etiquetada | uniones etiquetadas | ejercicio | 1 | puro | — | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-3 | Entornos como unión etiquetada | uniones etiquetadas | ejercicio | 1 | puro | — | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-4 | Continuaciones como unión etiquetada | uniones etiquetadas | ejercicio | 1 | puro | — | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-5 | Llevar las llamadas serias a forma A-normal con let* | forma A-normal | ejercicio | 2 | puro | — | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-6 | Registrar: cada let* pasa a asignaciones de registros y llamada sin argumentos | registración | ejercicio | 3 | adaptable: set! permitido en Parte IV | EOPL 5.3 | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a9-7 | Convertir funciones en etiquetas con contador de programa | registración | ejercicio | 2 | adaptable: set! permitido en Parte IV | — | IV u4 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a7-I-1 | Con let/cc, devolver la cola de una lista posterior al último cero | call/cc, escapes | ejercicio | 2 | puro | — | IV u5 — solo escape, sin reentrada | [ver](https://web.archive.org/web/20220309035504/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-6-f) |
| C311-a9-D | Agregar una forma callcc al intérprete registrado (postre) | call/cc en intérpretes | ejercicio | 3 | puro | — | IV u5 | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-F15-a2-D1 | Recorrer en profundidad una sustitución sobre un término (walk*) | sustituciones | ejercicio | 2 | puro | — | IV u7 — base de la unificación | [ver](https://web.archive.org/web/20150930062015/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignment-2) |
| C311-a10 | Introducción a la programación relacional con miniKanren | miniKanren | tarea | 2 | puro | The Reasoned Schemer | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-1 | Predecir y explicar el resultado de una consulta run dada | miniKanren | pregunta | 2 | puro | — | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-2 | Predecir y explicar una segunda consulta más compleja | miniKanren | pregunta | 2 | puro | — | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-3 | Explicar el significado de cinco restricciones (igualdad, desigualdad, ausencia, tipo número, tipo símbolo) | miniKanren | pregunta | 1 | puro | — | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-4 | Traducir búsqueda en lista de asociación a una relación | relaciones | ejercicio | 2 | puro | — | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-5 | Traducir invertir a una relación | relaciones | ejercicio | 2 | puro | L-99 P05 | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-6 | Traducir duplicar cada elemento a una relación | relaciones | ejercicio | 2 | puro | L-99 P14 | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-B | Relación de longitud con números binarios relacionales (desafío) | aritmética relacional | ejercicio | 3 | puro | The Reasoned Schemer cap. 7 | IV u7 | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a10-D | Exponer el flujo de respuestas restantes de run (postre) | implementación de miniKanren | ejercicio | 3 | puro | — | IV u7 — opcional | [ver](https://web.archive.org/web/20220808002559/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a2) |
| C311-a11 | Inferencia de tipos como relación en miniKanren | inferencia de tipos | tarea | 3 | puro | — | IV u7 — opcional; conecta con los recuadros Haskell/ML | [ver](https://web.archive.org/web/20220808002555/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a1) |
| C311-a11-1 | Completar un inferidor relacional (números, booleanos, if, lambda, aplicación, punto fijo) ordenando metas | inferencia de tipos | ejercicio | 3 | puro | — | IV u7 | [ver](https://web.archive.org/web/20220808002555/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a1) |
| C311-a11-B | Agregar tipos de pares y sus selectores (desafío) | inferencia de tipos | ejercicio | 3 | puro | — | IV u7 | [ver](https://web.archive.org/web/20220808002555/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a1) |
| C311-a12 | Introducción a las mónadas: maybe, writer, state y continuaciones | mónadas | tarea | 3 | puro | — | IV u8 — enriquecimiento; puente a Haskell | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-1 | Buscar el primer elemento que cumple un predicado con la mónada maybe | mónada maybe | ejercicio | 2 | puro | — | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-2 | Particionar una lista registrando lo descartado con la mónada writer | mónada writer | ejercicio | 2 | puro | — | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-3 | Potencia rápida que registra los resultados parciales | mónada writer | ejercicio | 2 | puro | SICP 1.2.4 | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-4 | En un árbol de símbolos, numerar las apariciones de uno con la mónada state | mónada state | ejercicio | 2 | puro | — | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-5 | Recíprocos en un árbol, fallando ante un cero (maybe) | mónadas genéricas | ejercicio | 2 | puro | — | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-6 | Dividir por dos los pares y registrar los impares (writer) | mónadas genéricas | ejercicio | 2 | puro | — | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |
| C311-a12-7 | Sumas parciales en un árbol llevando la suma como estado | mónadas genéricas | ejercicio | 2 | puro | — | IV u8 | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |

### Fuera de alcance (167)

| id | Descripción | Tema | Tipo | Dif. | Efectos | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| HtDP2e-ej-5 | Componer el dibujo de un barco o un árbol escalable | imágenes | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-i2%29%29) |
| HtDP2e-ej-6 | Contar los píxeles de una imagen dada | imágenes | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-i1%29%29) |
| HtDP2e-ej-10 | Pausa de descanso entre capítulos (sin contenido) | — | lectura | 1 | puro | — | fuera: no es un ejercicio | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._arith-p2%29%29) |
| HtDP2e-ej-16 | Área en píxeles de una imagen como función | imágenes | ejercicio | 1 | no | HtDP2e-ej-6 | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._fun5%29%29) |
| HtDP2e-ej-32 | Imaginar diez clases de eventos para dispositivos futuros | reflexión | lectura | 1 | puro | — | fuera: sin código | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cell%29%29) |
| HtDP2e-ej-33 | Investigar el problema del año 2000 | representación de datos | lectura | 1 | puro | — | fuera: investigación sin código | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._y2k%29%29) |
| HtDP2e-ej-36 | Diseñar con la receta: área de una imagen | imágenes | ejercicio | 1 | no | HtDP2e-ej-16 | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design3%29%29) |
| HtDP2e-ej-39 | Constantes derivadas para escalar el dibujo de un auto desde un único punto de control | world | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._.D.K._%28exercise._design6%29%29) |
| HtDP2e-ej-40 | Escribir como pruebas los ejemplos de la animación del auto | pruebas | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._.D.K._%28exercise._car-test%29%29) |
| HtDP2e-ej-41 | Completar la animación del auto, agregar un árbol y una condición de fin | world | proyecto | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._.D.K._%28exercise._design8%29%29) |
| HtDP2e-ej-42 | Reinterpretar el estado como el borde derecho del auto | interpretación de datos | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._.D.K._%28exercise._design9a%29%29) |
| HtDP2e-ej-43 | Estado como cantidad de tics: rediseñar la animación | world | ejercicio | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._.D.K._%28exercise._design9%29%29) |
| HtDP2e-ej-44 | Escribir como pruebas los ejemplos del estado por tics | pruebas | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._.D.K._%28exercise._car-test-again%29%29) |
| HtDP2e-ej-45 | Gato que cruza la pantalla y reaparece por el otro lado | world | ejercicio | 2 | adaptable: posición siguiente con modulo | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design12%29%29) |
| HtDP2e-ej-46 | Alternar dos imágenes del gato según la paridad de x | world | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._design13%29%29) |
| HtDP2e-ej-51 | Semáforo animado que cambia de color con el reloj | world | ejercicio | 2 | no | HtDP2e-ej-59 | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond3%29%29) |
| HtDP2e-ej-53 | Dibujar escenarios y elegir datos de ejemplo para el cohete | definición de datos | ejercicio | 1 | no | — | fuera: depende de dibujos | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._itemization._%28exercise._cond5%29%29) |
| HtDP2e-ej-55 | Extraer una función auxiliar repetida en el dibujo del cohete | refactorización | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._itemization._%28exercise._cond-draw-rocket%29%29) |
| HtDP2e-ej-56 | Lanzar el cohete y detener la simulación al salir de la vista | world | ejercicio | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._itemization._%28exercise._cond7%29%29) |
| HtDP2e-ej-57 | Rehacer el cohete con la otra interpretación de altura y comparar | interpretación de datos | ejercicio | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._itemization._%28exercise._interpret-height%29%29) |
| HtDP2e-ej-62 | Hacer más lento el reloj de la simulación de la puerta | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._cond12%29%29) |
| HtDP2e-ej-74 | Ejecutar el programa del punto que se ubica con el mouse | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._ex~3arun-mouse-program%29%29) |
| HtDP2e-ej-83 | Dibujar un editor de una línea con su cursor | world | ejercicio | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct-edit0%29%29) |
| HtDP2e-ej-85 | Lanzar el editor interactivo | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct-edit2%29%29) |
| HtDP2e-ej-86 | Ignorar teclas cuando el texto no entra en el lienzo | world | ejercicio | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct-edit3%29%29) |
| HtDP2e-ej-89 | Programa del gato que camina y pierde felicidad | world | proyecto | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct13%29%29) |
| HtDP2e-ej-90 | Detener al gato cuando su felicidad llega a cero | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct14%29%29) |
| HtDP2e-ej-91 | Agregar dirección al gato y hacerlo rebotar en los bordes | world | ejercicio | 2 | adaptable: transición pura del registro | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct15%29%29) |
| HtDP2e-ej-92 | Camaleón que camina, tiene hambre y cambia de color con teclas | world | proyecto | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct16%29%29) |
| HtDP2e-ej-93 | Camaleón sobre un fondo tricolor | world | ejercicio | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._struct16-copy%29%29) |
| HtDP2e-ej-94 | Bocetos y constantes del juego de invasores | world | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix1%29%29) |
| HtDP2e-ej-96 | Bosquejar el dibujo de tres estados del juego | world | ejercicio | 1 | no | — | fuera: depende de dibujos | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix3%29%29) |
| HtDP2e-ej-97 | Funciones de dibujo del juego; cuándo conmutan dos composiciones | world | ejercicio | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-ufo-render%29%29) |
| HtDP2e-ej-100 | Manejador de teclas del juego y función principal | world | ejercicio | 2 | adaptable: transición pura por tecla | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-ufo-fire%29%29) |
| HtDP2e-ej-101 | Convertir en pruebas los ejemplos de dibujo de la segunda representación | pruebas | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-ufo2-test%29%29) |
| HtDP2e-ej-102 | Completar el juego con la segunda definición de datos | world | proyecto | 3 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._mix._%28exercise._mix-ufo2-finish%29%29) |
| HtDP2e-ej-106 | Programa que pasea un gato o un camaleón | world | proyecto | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._zoo3%29%29) |
| HtDP2e-ej-107 | Zoológico con gato y camaleón y foco de teclado | world | proyecto | 3 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._zoo4%29%29) |
| HtDP2e-ej-114 | Verificar los estados de tres programas world con esos predicados | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28counter._%28exercise._predicate2%29%29) |
| HtDP2e-ej-125 | Distinguir definiciones de estructura legales e ilegales | gramática | pregunta | 1 | puro | — | fuera: sintaxis de define-struct (Racket) | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3adefine-struct-syn%29%29) |
| HtDP2e-ej-128 | Explicar por qué fallan varias formas de prueba de BSL | pruebas | pregunta | 1 | puro | — | fuera: formas de prueba propias de BSL | [ver](https://htdp.org/2026-5-28/Book/i1-2.html#%28counter._%28exercise._ex~3atest-fails%29%29) |
| HtDP2e-ej-153 | Dibujar una grilla de asientos con manchas de pintura | imágenes | ejercicio | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3arandom1%29%29) |
| HtDP2e-ej-156 | Agregar pruebas al programa de disparos y explicar su función principal | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._shots1%29%29) |
| HtDP2e-ej-157 | Probar si cambiar una constante basta para modificar el programa de disparos | world | ejercicio | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._shots2%29%29) |
| HtDP2e-ej-159 | Animación que deja caer globos uno por segundo | world | ejercicio | 2 | no | — | fuera: programa world y azar | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._riot2%29%29) |
| HtDP2e-ej-178 | Explicar el orden de casos al tratar teclas especiales en el editor | eventos de teclado | pregunta | 1 | no | — | fuera: eventos de teclado de big-bang | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._list-edit2._%28exercise._editor-explain%29%29) |
| HtDP2e-ej-215 | Gusano de un segmento manejado con las flechas | world | ejercicio | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aworm1%29%29) |
| HtDP2e-ej-216 | Detener el gusano al tocar el borde y mostrar un mensaje | world | ejercicio | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aworm2%29%29) |
| HtDP2e-ej-219 | Agregar comida que aparece al azar y hace crecer al gusano | world | proyecto | 3 | no | — | fuera: world y azar | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aworm5%29%29) |
| HtDP2e-ej-224 | Juego de guerra espacial completo, agregando rasgos de a uno | world | proyecto | 3 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3aufo-complete%29%29) |
| HtDP2e-ej-225 | Juego de avión que apaga incendios | world | proyecto | 3 | no | — | fuera: programa world y azar | [ver](https://htdp.org/2026-5-28/Book/part_two.html#%28counter._%28exercise._ex~3afire-fighters%29%29) |
| HtDP2e-ej-277 | Simplificar la guerra espacial con abstracciones de listas | world | proyecto | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabstractions-in-space-war%29%29) |
| HtDP2e-ej-278 | Simplificar el gusano con abstracciones de listas | world | proyecto | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_three.html#%28counter._%28exercise._ex~3aabstractions-in-snake%29%29) |
| HtDP2e-ej-304 | Evaluar bucles `for/list` y `for*/list` | bucles for | pregunta | 1 | puro | — | fuera: bucles for de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3afor-star0%29%29) |
| HtDP2e-ej-305 | Conversión de moneda con bucles `for` | bucles for | ejercicio | 1 | puro | HtDP2e-ej-267 | fuera: bucles for de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3ause-map-for%29%29) |
| HtDP2e-ej-306 | Listas generadas con bucles `for` | bucles for | ejercicio | 1 | puro | HtDP2e-ej-270 | fuera: bucles for de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3abuild-list1-for%29%29) |
| HtDP2e-ej-307 | Buscar nombres por prefijo con bucles `for` | bucles for | ejercicio | 1 | puro | HtDP2e-ej-271 | fuera: bucles for de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3aand-or-map-loop%29%29) |
| HtDP2e-ej-308 | Cambiar un código de área usando `match` | coincidencia de patrones | ejercicio | 1 | puro | HtDP2e-ej-170 | fuera: match de Racket (idea para recuadro Haskell/ML) | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3awork4-again%29%29) |
| HtDP2e-ej-309 | Contar palabras por línea usando `match` | coincidencia de patrones | ejercicio | 1 | puro | — | fuera: match de Racket (idea para recuadro Haskell/ML) | [ver](https://htdp.org/2026-5-28/Book/i3-4.html#%28counter._%28exercise._ex~3awords-on-line-match%29%29) |
| HtDP2e-ej-378 | Superponer el nombre del estado sobre el cuadrado de color | gráficos | ejercicio | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3afsm-reacquaint1%29%29) |
| HtDP2e-ej-383 | Ejecutar el simulador con la configuración blanco/negro | autómatas | ejercicio | 1 | no | — | fuera: ejecución con big-bang | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3axmachine-data2%29%29) |
| HtDP2e-ej-384 | Completar propósitos de un programa que lee XML desde la web | E/S, XML | ejercicio | 2 | no | — | fuera: lectura de red | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aweb-data0%29%29) |
| HtDP2e-ej-385 | Guardar una página web de cotizaciones y leerla como S-expresión | E/S, XML | ejercicio | 1 | no | — | fuera: archivos y red | [ver](https://htdp.org/2026-5-28/Book/part_four.html#%28counter._%28exercise._ex~3aweb-data1%29%29) |
| HtDP2e-ej-415 | Hallar el exponente a partir del cual una potencia de 10 inexacta desborda | números inexactos | ejercicio | 1 | puro | — | fuera: depende de +inf.0 del entorno, no es R5RS | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3aflow-large%29%29) |
| HtDP2e-ej-416 | Hallar el exponente a partir del cual una potencia de 10 inexacta se anula | números inexactos | ejercicio | 1 | puro | — | fuera: depende del punto flotante del entorno | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3aflow-small%29%29) |
| HtDP2e-ej-417 | Comparar el resultado de una potencia inexacta en Racket y en ISL+ | números inexactos | pregunta | 1 | puro | — | fuera: compara dialectos de Racket | [ver](https://htdp.org/2026-5-28/Book/i4-5.html#%28counter._%28exercise._ex~3adr-number%29%29) |
| HtDP2e-ej-508 | Partir el texto de un editor en el punto de un clic, por recursión estructural | editor gráfico | ejercicio | 2 | adaptable: ancho = cantidad de caracteres | — | fuera: editor gráfico con ratón; adaptado cabría en I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._accu-edit._%28exercise._ex~3aeditor-mouse-structural%29%29) |
| HtDP2e-ej-509 | Partir el texto del editor con acumulador | editor gráfico, acumulador | ejercicio | 2 | adaptable: ancho = cantidad de caracteres | — | fuera: editor gráfico con ratón; adaptado cabría en I-3.7 | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._accu-edit._%28exercise._ex~3aeditor-mouse%29%29) |
| HtDP2e-ej-525 | Auxiliares del fractal: punto medio, triángulo demasiado chico, agregar triángulo | fractales | ejercicio | 2 | adaptable: punto medio y tamaño son puros; dibujar no | — | fuera: gráficos con 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3asierpinski-aux%29%29) |
| HtDP2e-ej-526 | Puntos de una circunferencia separados 120° para un triángulo equilátero | fractales, trigonometría | ejercicio | 1 | puro | — | fuera: auxiliar de un fractal gráfico | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3asierpinski-start%29%29) |
| HtDP2e-ej-527 | Árbol fractal de la sabana | fractales | ejercicio | 3 | no | — | fuera: gráficos con 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3atree-generation%29%29) |
| HtDP2e-ej-528 | Curva de Bézier por subdivisión recursiva | fractales | ejercicio | 3 | adaptable: devolver la lista de puntos | — | fuera: gráficos con 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_six.html#%28counter._%28exercise._ex~3abezier%29%29) |
| HtDP2e-mp-3.6 | Auto que avanza tres píxeles por tic | world | ejemplo | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._.D.K._sec~3adesign-world%29) |
| HtDP2e-mp-3.6-b | Auto que además salta a la posición de un clic | world | ejemplo | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._.D.K._sec~3adesign-world%29) |
| HtDP2e-mp-4.4 | Descenso de un ovni | world | ejemplo | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aintervals%29) |
| HtDP2e-mp-4.4-c | Ubicar el mensaje de estado en el lienzo | world | ejemplo | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aintervals%29) |
| HtDP2e-mp-5.6 | Dibujar una escena con un punto | world | ejemplo | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aprogstructs%29) |
| HtDP2e-mp-5.6-c | Reubicar el punto con un clic | world | ejemplo | 1 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_one.html#%28part._sec~3aprogstructs%29) |
| HtDP2e-mp-9.5 | Ejemplo resuelto: disparos que suben por el lienzo | world | ejemplo | 2 | no | — | fuera: programa world (big-bang) | [ver](https://htdp.org/2026-5-28/Book/part_two.html) |
| HtDP2e-mp-33.3 | Ejemplo resuelto: dibujar un triángulo de Sierpinski (recursión generativa) | fractales | ejemplo | 2 | adaptable: devolver la lista de triángulos como coordenadas | — | fuera: gráficos con 2htdp/image | [ver](https://htdp.org/2026-5-28/Book/part_six.html) |
| HtDP2e-mp-i3-4-for | Ejemplo resuelto: numerar los elementos de una lista con un bucle `for` | bucles for | ejemplo | 1 | puro | — | fuera: bucles for de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html) |
| HtDP2e-mp-i3-4-for-b | Ejemplo resuelto: producto cartesiano de dos listas con bucles `for` | bucles for | ejemplo | 1 | puro | — | fuera: bucles for de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html) |
| HtDP2e-mp-i3-4-match | Ejemplo resuelto: último elemento con `match` | coincidencia de patrones | ejemplo | 1 | puro | L-99 P01 | fuera: match de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html) |
| HtDP2e-mp-i3-4-match-b | Ejemplo resuelto: profundidad de una muñeca rusa con `match` | coincidencia de patrones | ejemplo | 1 | puro | — | fuera: match de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html) |
| HtDP2e-mp-i3-4-match-c | Ejemplo resuelto: desplazar puntos a la derecha con `match` | coincidencia de patrones | ejemplo | 1 | puro | — | fuera: match de Racket | [ver](https://htdp.org/2026-5-28/Book/i3-4.html) |
| HtDP1e-ext-1 | Sec. 6.2: dibujar figuras simples en un lienzo con la biblioteca de dibujo | gráficos | ejercicio | 1 | no | — | fuera: depende de la biblioteca de dibujo | [ver](https://htdp.org/2003-09-26/Book/curriculum-Z-H-9.html#node_sec_6.2) |
| CS2500-S23-HW1-7 | Dibujar una barra de histograma de altura proporcional a un número | imágenes | tarea | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-HW1-8 | Histograma de once barras con once parámetros (motiva las listas) | imágenes | tarea | 1 | adaptable: devolver la lista de alturas | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-HW1-9 | Interpretar el histograma: qué función matemática describe y qué p conviene | interpretación | tarea | 1 | adaptable: tabla de valores en vez de gráfico | — | fuera: depende del gráfico | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw1.html) |
| CS2500-S23-HW2-2 | Dibujar un pino con triángulos apilados parametrizados | imágenes | tarea | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw2.html) |
| CS2500-S23-HW4-3c | Dibujar una pieza de juego (nave o plato volador) según su tamaño | variantes, imágenes | tarea | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW4-3d | Agregar una pieza a una escena en una posición | imágenes | tarea | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW4-3e | Dibujar una pieza móvil sobre una escena o un fondo fijo | imágenes | tarea | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW4-3g | Manejador de teclas que crea una pieza nueva con velocidad aleatoria (crédito extra) | eventos, azar | tarea | 2 | adaptable: tecla como símbolo y semilla explícita | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw4.html) |
| CS2500-S23-HW5-1d | Dibujar todas las pelotas en una escena | listas, imágenes | tarea | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW5-2a | Diapositiva animada: mostrar la imagen visible de un mundo de textos pendientes | world, listas | tarea | 2 | no | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw5.html) |
| CS2500-S23-HW6-5 | Presentación de palabras que avanza con un clic | world, listas | tarea | 2 | adaptable: función siguiente-estado sobre la lista | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw6.html) |
| CS2500-S23-HW8-7 | Dibujar el edificio con above/beside | árboles, imágenes | tarea | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/hw8.html) |
| CS2500-S23-Lab1-1 | Crear la cuenta en el servidor de entregas | administrativo | lab | 1 | no | — | fuera: administrativo | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-2 | Leer y firmar el contrato del curso | administrativo | lab | 1 | no | — | fuera: administrativo | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-3 | Instalar DrRacket | entorno | lab | 1 | no | — | fuera: herramienta Racket | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-4 | Elegir el lenguaje de enseñanza en DrRacket | entorno | lab | 1 | no | — | fuera: herramienta Racket | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-6 | Guardar y reabrir un archivo de definiciones | entorno | lab | 1 | no | — | fuera: herramienta Racket | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-10 | Pasar constantes y pruebas a la ventana de definiciones | entorno, pruebas | lab | 1 | puro | — | fuera: herramienta Racket | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-13 | Constantes de imagen: dos cuadrados de colores | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab1-14 | Tablero de ajedrez de 3×3 con esos cuadrados | imágenes | lab | 1 | adaptable: tablero como lista de listas de símbolos | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab1.html) |
| CS2500-S23-Lab2-2 | Dibujar una casa de tamaño variable | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab2.html) |
| CS2500-S23-Lab4-mp1 | Bocetar cuadros de un juego y separar lo que cambia de lo fijo | diseño de world | ejemplo | 1 | no | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab4.html) |
| CS2500-S23-Lab4-mp3 | Cargar las imágenes del personaje como constantes | imágenes | ejemplo | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab4.html) |
| CS2500-S23-Lab4-mp4 | Constantes derivadas del tamaño de las imágenes | imágenes | ejemplo | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab4.html) |
| CS2500-S23-Lab5-4 | Superponer una lista de imágenes | listas, imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-12 | Dibujar una lista de pelotas | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab5-16 | Agregar una pelota con velocidad aleatoria donde se hace clic | eventos, azar | lab | 2 | adaptable: posición como argumento y semilla explícita | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab5.html) |
| CS2500-S23-Lab6-12 | Dibujar un círculo de radio dado | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-13 | Ubicar un anillo en una escena | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab6-14 | Dibujar todos los anillos del mundo | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab6.html) |
| CS2500-S23-Lab7-7 | Gráfico de barras de un campo a lo largo de los datos | imágenes | lab | 2 | adaptable: devolver la lista de valores | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab7-mp3 | Obtener datos meteorológicos reales en JSON desde la red | E/S, red | ejemplo | 1 | adaptable: datos en el código | — | fuera: E/S de red | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab7.html) |
| CS2500-S23-Lab8-2 | Dibujar una pelota en un punto de una imagen | imágenes | lab | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-7 | Agregar una pelota al mundo al hacer clic | eventos | lab | 1 | adaptable: posición como argumento | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-9 | Usar un generador elegido al azar al crear pelotas | azar, funciones en listas | lab | 1 | adaptable: semilla explícita | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-10 | Radio aleatorio no nulo al crear pelotas | azar | lab | 1 | adaptable: semilla explícita | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab8-mp7 | Función principal con big-bang | world | ejemplo | 1 | no | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab8.html) |
| CS2500-S23-Lab10-7 | Programa interactivo que muestra la iteración n del fractal | world | lab | 1 | no | — | fuera: world program | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab10.html) |
| CS2500-S23-Lab11-4 | Suma de inexactos de un dígito con desbordes simbólicos | representación numérica | lab | 2 | puro | — | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-5 | Representar números dados en un formato de mantisa y exponente limitado | representación numérica | pregunta | 1 | puro | HtDP2e-ej-414 | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-6 | Representar números con signo y exponente negativo | representación numérica | pregunta | 1 | puro | — | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-7 | Plantilla para inexactos con lista de dígitos | plantillas | lab | 1 | puro | — | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-8 | Plantilla para dos inexactos a la vez | plantillas, dos entradas | lab | 2 | puro | — | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-9 | Construir un inexacto desde una lista de dígitos | representación numérica | lab | 2 | puro | — | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-10 | Comparar dos inexactos | representación numérica | lab | 2 | puro | — | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-11 | Multiplicar dos inexactos | representación numérica | lab | 2 | puro | HtDP2e-ej-413 | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-12 | Sumar dos inexactos | representación numérica | lab | 3 | puro | HtDP2e-ej-412 | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| CS2500-S23-Lab11-13 | Repetir el experimento de orden de suma con la representación propia (desafío) | representación numérica | lab | 3 | puro | HtDP2e-ej-420 | fuera: punto flotante (otra materia) | [ver](https://course.khoury.northeastern.edu/cs2500sp23/lab11.html) |
| COMP210-S03-HW2-4 | Dibujar figuras y un dibujo propio hecho de varias figuras en un lienzo | gráficos | ejercicio | 1 | no | — | fuera: depende de la biblioteca de dibujo draw.ss | [ver](https://web.archive.org/web/2003/http://www.owlnet.rice.edu/~comp210/03spring/Homeworks/hw02.htm) |
| CS017-F07-Final | Final [solo título, no archivado] | examen | examen | 2 | puro | — | fuera: no disponible | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab01 | Configuración e introducción a DrScheme [solo título] | entorno | lab | 1 | no | — | fuera: configuración del entorno | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab02 | LaTeX [solo título] | herramientas | lab | 1 | no | — | fuera: LaTeX | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Lab07 | Introducción a DrOCaml [solo título] | OCaml | lab | 1 | no | — | fuera: OCaml | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F07-Midterm | Parcial [solo título, no archivado] | examen | examen | 2 | puro | — | fuera: no disponible | [ver](https://web.archive.org/web/20071222004129/http://www.cs.brown.edu/courses/cs017/assignments.html) |
| CS017-F15-Midterm | Parcial en Racket (PDF archivado con contraseña, no legible) | examen | examen | 2 | puro | — | fuera: archivo no legible | [ver](https://web.archive.org/web/2015/http://cs.brown.edu/courses/cs017/content/exams/midterm-racket.pdf) |
| CS017-F17-Final | Final (PDF archivado truncado, no legible) | examen | examen | 2 | puro | — | fuera: archivo no legible | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/exams/final.pdf) |
| CS017-F17-HW1-5 | Desafío sin nota: expresión regular que reconoce literales de punto flotante | expresiones regulares | pregunta | 3 | puro | — | fuera: expresiones regulares, ajeno al temario | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/homeworks/01Homework-racket.pdf) |
| CS017-F17-Lab01 | Bienvenida: terminal, sistema de archivos y DrRacket con niveles de lenguaje | entorno | lab | 1 | no | — | fuera: configuración del entorno local | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/01Welcome.pdf) |
| CS017-F17-Lab06 | Introducción a LaTeX | herramientas | lab | 1 | no | — | fuera: LaTeX | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/06Latex-racket.pdf) |
| CS017-F17-Lab07 | Introducción a OCaml [solo título] | OCaml | lab | 1 | puro | — | fuera: OCaml (útil para un recuadro ML) | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/07OCaml-ocaml.pdf) |
| CS017-F17-Lab12 | LaTeX opcional | herramientas | lab | 1 | no | — | fuera: LaTeX | [ver](https://web.archive.org/web/2018/http://cs.brown.edu/courses/cs017/content/labs/12Latex-ocaml.pdf) |
| C211-24-Lec7 | Clase 7: animaciones interactivas con big-bang | world | lectura | 1 | no | — | fuera: big-bang | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture7.html) |
| C211-24-Lec15 | Clase 15: juego de invasores espaciales | world | lectura | 2 | no | — | fuera: juego con big-bang | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture15.html) |
| C211-24-Lec28 | Clase 28: diseñar una neurona | aprendizaje automático | lectura | 2 | puro | — | fuera: tema ajeno al plan | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture28.html) |
| C211-24-Lec29 | Clase 29: redes neuronales | aprendizaje automático | lectura | 2 | puro | — | fuera: tema ajeno al plan | [ver](https://web.archive.org/web/2024/https://legacy.cs.indiana.edu/classes/c211/lecture29.html) |
| C211-24-exams | Dos parciales y un final; enunciados no publicados | examen | examen | 2 | puro | — | fuera: no publicados | [ver](https://web.archive.org/web/20240708135036/https://legacy.cs.indiana.edu/classes/c211/syllabus.html) |
| C211-24-lab9 | Laboratorio 9: no archivado | — | lab | 2 | no | — | fuera: no disponible | [ver](https://legacy.cs.indiana.edu/classes/c211/lab9.html) |
| C211-24-lab10 | Laboratorio 10: no archivado | — | lab | 2 | no | — | fuera: no disponible | [ver](https://legacy.cs.indiana.edu/classes/c211/lab10.html) |
| C211-24-lab13 | Laboratorio 13: no archivado | — | lab | 2 | no | — | fuera: no disponible | [ver](https://legacy.cs.indiana.edu/classes/c211/lab13.html) |
| C211-24-lab14 | Posiciones de colectivos leídas como JSON de la web y animadas | datos externos | lab | 2 | no | — | fuera: red y JSON en vivo | [ver](https://web.archive.org/web/20241015220101/https://legacy.cs.indiana.edu/classes/c211/lab14.html) |
| C211-24-ps1 | Pintar una fecha con la biblioteca de imágenes; tareas de organización del curso | imágenes | tarea | 1 | no | — | fuera: depende de 2htdp/image | [ver](https://web.archive.org/web/20250429150608/https://legacy.cs.indiana.edu/classes/c211/ps1.html) |
| C211-24-ps2b | Ej. 5–15: recrear obras de Robert Indiana y banderas con imágenes | imágenes | tarea | 2 | no | — | fuera: depende de 2htdp/image | [ver](https://web.archive.org/web/20241206194611/https://legacy.cs.indiana.edu/classes/c211/ps2.html) |
| C211-24-ps3b | Ej. 1–2, 7 y desafío: dibujar y animar el lanzamiento | animación | tarea | 2 | no | — | fuera: big-bang e imágenes | [ver](https://web.archive.org/web/20250125081939/https://legacy.cs.indiana.edu/classes/c211/ps3.html) |
| C311-F24-exam1 | Primer parcial (recursión, lambda, variables libres, intérpretes); enunciado no publicado | examen | examen | 2 | puro | — | fuera: no publicado | [ver](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html) |
| C311-F24-exam2 | Parcial de mitad de cuatrimestre (CPS, registración, trampolines); enunciado no publicado | examen | examen | 3 | puro | — | fuera: no publicado | [ver](https://web.archive.org/web/20240824164630/https://plprinciples.luddy.indiana.edu/schedule.html) |
| C311-S21-a12 | Pie y tipos dependientes según The Little Typer (cierre del semestre 2020–2021) | tipos dependientes | tarea | 3 | no | — | fuera: lenguaje Pie, ajeno a Scheme | [ver](https://web.archive.org/web/20210121015745/https://cgi.soic.indiana.edu/~c311/doku.php?id=assignments) |
| C311-a0-1 | Instalar el entorno de Racket | entorno | ejercicio | 1 | no | — | fuera: instalación de Racket; el sitio corre en el navegador | [ver](https://web.archive.org/web/20220309060620/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-0) |
| C311-a5-6 | Explorar las funciones loeb/moeb, p. ej., una planilla con el intérprete perezoso (postre) | evaluación perezosa | proyecto | 3 | puro | — | fuera: abierto y de nivel avanzado | [ver](https://web.archive.org/web/20220309001254/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-4-cb) |
| C311-a9-9 | Generar C o Python con pc2c/pc2py, compilar y correr | compilación | ejercicio | 2 | no | — | fuera: herramientas de Racket y compilador de C fuera del navegador | [ver](https://web.archive.org/web/20220808001410/https://cgi.luddy.indiana.edu/~c311/doku.php?id=assignment-9) |
| C311-a11-D | Polimorfismo de let (postre) | inferencia de tipos | ejercicio | 3 | puro | — | fuera: excede el curso | [ver](https://web.archive.org/web/20220808002555/https://cgi.luddy.indiana.edu/~c311/doku.php?id=lp-a1) |
| C311-a12-D | Experimentar con la mónada de estado inversa (postre) | mónadas | proyecto | 3 | puro | — | fuera: requiere evaluación perezosa de Racket y excede el curso | [ver](https://web.archive.org/web/20220808002554/https://cgi.luddy.indiana.edu/~c311/doku.php?id=monads) |

## 4. Qué tomar

### 4.1 Lo mejor de cada material

**Parte I**

| Sección | Qué tomar | Ítems |
|---|---|---|
| 1.4, 2.6 | Preguntas de legalidad (¿es una expresión, una definición o un error?) y **trazas de evaluación** que el estudiante escribe antes de pulsar Ejecutar | HtDP2e-ej-21 a 26, 48–49, 116–124; C211 ps2 y lab4; COMP210-S03-HW1-2 |
| 1.6, 4.1 | El mismo dato representado de tres maneras (el semáforo con símbolos, números y constantes) y uniones con predicados | HtDP2e-ej-59 a 61, 103–104, 113 |
| 2.5, 2.7 | Los naturales como dato recursivo: paridad, doble y producto solo con sucesor y predecesor, y una demostración algebraica | CS2500-S23-Lab6; Brown CS 17, tareas 3–4 |
| 2.8 y todos los capítulos | **Formatos de examen como tipos de ejercicio para Verificar**: dar tres ejemplos de una definición de datos, decidir si un valor pertenece a ella, encontrar dos errores con una prueba que falle por cada uno, y la misma función con y sin abstracciones | Exámenes CS2500 2014–2017 (`CS2500-F14/F16/F17-Ex…`) |
| 3.7 | **Invariante del acumulador** escrito como parte del diseño, y **costo por recurrencias** (contar pasos, no medir tiempo) | HtDP2e-ej-489 a 507, mp-31.1; C211-24-ps12, lab15a; CS017-F17-HW4-2, HW4-3, HW5-6 |
| 3.9 | **Autómatas finitos** como tabla de transiciones recorrida sobre una lista de entradas; se agrupa con L-99 P96 | HtDP2e-ej-226 a 230, mp-12.8 |
| 3.6, 5.3 | **Pruebas por propiedades**: escribir el predicado que debe cumplir el resultado (detecta un "ordenamiento" trucho) | HtDP2e-ej-186, 293–294 |
| 4.4 | **Árbol de directorios** en tres modelos de datos cada vez más finos (el paso "refinar la definición de datos", que el plan no tiene) y **árboles de prefijos** como árbol y bosque | HtDP2e-ej-330 a 344; C211-24-ps10 |
| 4.2 | Móviles de Calder: árbol binario con peso y equilibrio (cerca de SICP ej. 2.29) | C211-24-ps6b |
| 4.5 | Igualdad de listas anidadas con plantilla para dos entradas, en tres versiones cada vez más simples | COMP210-S03-HW6, COMP210-S03-Ex1 |
| 4.6 → III | **Escalera de intérpretes**: expresiones como datos, `eval`, variables por sustitución y por entorno; luego funciones y definiciones (Parte III, antes de SICP 4.1) | HtDP2e-ej-345 a 355 (I-4.6) y 356–362 (III); CS2500-S23-HW11-1, HW11-2 |
| 4.7, 5.9 | **Misioneros y caníbales** por búsqueda en anchura con estados como datos: complementa los grafos de L-99, que no tienen un acertijo de anchura | HtDP2e-mp-33.2, ej. 520–524; COMP210-S03-HW10 |
| 5.2 | Abstraer **desde dos funciones ya escritas** | HtDP2e-ej-236, 238, 250–251 |
| 5.5 | Conjuntos finitos e infinitos como predicados de pertenencia | HtDP2e-ej-299, mp-17.5 |
| 5.6 | El orden del plegado cambia la suma de inexactos | CS2500-S23-Lab11 |
| 6.1 | **`if` escrito como procedimiento**: por qué una función recursiva que lo usa no termina (otra cara de SICP ej. 1.6) | CS017-F18-HW2-6 |
| 6.4 | Variables libres y ligadas, ocurrencias, direcciones léxicas y de De Bruijn, sobre términos representados como listas | C311-a2-5 en adelante, a3-1; HtDP2e-mp-33.1, ej. 511–517 |
| 6.6 | **Numerales de Church como "repetidores"** (aplicar f cero, una, dos veces; sucesor; conversión con los naturales), sin vocabulario de cálculo lambda | CS2500-S23-Lab8-12 a 17 |
| 6.9 | Opciones de proyecto integrador: **Bignum** (enteros grandes como listas de dígitos), **mini base de datos relacional** (seleccionar, proyectar, unir, reunir con orden superior) | CS017-F17-Proy-Bignum; HtDP2e-ej-403 a 411 |

**Parte II.** La lógica pura del juego de piezas que caen (caer, rotar, congelar, borrar filas) sirve
como proyecto de texto (HtDP2e-ej-220 a 223, CS2500-S23-HW7 y HW10). Los capítulos 35–36 de HtDP 1e
dan una receta para diseñar con estado.

**Parte III.** Bisección, Newton, integración y Gauss de HtDP 2e Parte V (ej. 445–470) duplican SICP
1.3: sirven como banco extra, no como texto. La aritmética de punto flotante de tamaño fijo (ej.
412–413) es un buen ejemplo de barrera de abstracción. Los intérpretes de C311 a3–a5 (direcciones
léxicas, entornos y clausuras como datos o como procedimientos, cuatro modos de pasaje de parámetros)
son la mejor segunda mirada al evaluador de SICP 4.1–4.2.

**Parte IV.** C311 es la columna vertebral, y su orden coincide con la secuencia de `bibliografia.md`:

| Unidad | Tarea de C311 | Qué aporta |
|---|---|---|
| u1 | a6 | Banco de funciones para pasar a CPS, con el truco de `empty-k` que detecta una continuación mal usada |
| u2 | a7 | Intérprete llevado a CPS en 12 pasos guardados por separado; cada paso es un punto de control de Verificar |
| u3 | a8 | Trampolín, sin ParentheC ni C |
| u4 | a8–a9 | Registración; ParentheC queda como lectura |
| u7 | a10 | Relaciones en miniKanren (`assoc`, `reverse`, duplicar), comparables con el curso de Prolog |
| u8 | a11–a12 | Inferencia de tipos y mónadas, como enriquecimiento y puente a Haskell |

### 4.2 Ideas de enfoque

1. **Tres niveles por ejercicio**, como C311: obligatorio (★), desafío y "postre" optativo. Va con la
   regla de C311 de que **usar la primitiva que resuelve el ejercicio vale 0**. Las dos encajan con los
   ★ y con la política de nombres castellanos de la Parte I (`concatenar` en vez de `append`).
2. **Ejercicios previos que acotan la nota**, como C211: antes de cada sección, preguntas cortas de
   predicción, y el ejercicio grande solo cuenta en la medida en que se hicieron. En el sitio estático
   esto se traduce en orden sugerido, no en nota.
3. **Transformaciones guiadas por pasos** (C311 a7 y a9): en la Parte IV, cada paso de una
   transformación mecánica (CPS, desfuncionalización, registración) es un bloque propio con sus propias
   pruebas.
4. **La receta como formato de todo enunciado**, con los formatos de examen de CS2500 como tipos de
   ejercicio: es la recomendación 1 de `bibliografia.md`, ahora con un banco concreto de ítems.
5. **Deduplicar contra L-99 antes de redactar**: 129 filas del inventario marcan un duplicado en L-99
   o en SICP, y 212 tienen algún duplicado si se cuentan también los internos (un ejercicio de HtDP
   que repite otro anterior, una tarea que toma un ejercicio del libro). Cuando un ítem duplica un problema de L-99 asignado en `l-99.md`, se usa como
   variante (otros datos, otra firma) o se descarta.

### 4.3 Lo que no se toma

- Los programas *world* y *universe* y todo lo que dibuja: 167 filas quedan fuera de alcance, la mayoría
  por esta razón.
- Los lazos `for` y `match` de Racket, salvo como recuadro comparativo con Haskell.
- ParentheC y su traducción a C o Python, y los patrones de objetos de Rice 2003.
- Los exámenes no publicados de C211 y C311 (solo constan sus fechas).
- La copia en GitHub de las tareas de C311 2022 que redistribuye enunciados y enlaza libros no
  autorizados.
