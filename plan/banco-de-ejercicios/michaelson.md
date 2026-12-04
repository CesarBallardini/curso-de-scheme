# Banco de ejercicios: Michaelson, *An Introduction to Functional Programming Through Lambda Calculus*

Relevamiento completo de Greg Michaelson, *An Introduction to Functional Programming Through Lambda
Calculus* (Addison-Wesley, 1989; reimpreso por Dover). Se leyeron el prefacio, los diez capítulos,
la bibliografía y las respuestas a los ejercicios. Hay tres clases de ítems:

- cada ejercicio del final de capítulo (`N.M. Exercises`), y por partes cuando sus partes van a
  lugares distintos del curso;
- cada ejemplo trabajado del texto: el libro avanza por ejemplos, casi siempre con una traza
  completa de su evaluación;
- las secciones de los capítulos 9 (Standard ML) y 10 (Common LISP) que muestran cómo se escribe en
  esos lenguajes lo que el libro hizo antes en su notación: son material de los recuadros «La misma
  idea en Haskell / ML».

**El libro trae la respuesta de todos sus ejercicios** (capítulo «Answers to exercises», pp.
216–241). La columna **solución** lo dice en cada fila, con la página de la respuesta.

La fuente es la conversión local a Markdown en `libros/michaelson-intro-fp-lambda-calculus/` (texto
del PDF del autor, compuesto con troff; ignorada por git, ver `libros/README.md`). Cada página empieza
con `<!-- page P (pdf N) -->` y la página impresa coincide con la del PDF. La conversión pierde los
subíndices y superíndices: `62 + 42` en el capítulo 4 es 6² + 4².

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide o se muestra, no traducen el
  texto ni citan sus respuestas. Los nombres del libro (`select_first`, `make_pair`, `TADD`) se
  conservan solo para identificar el ítem. Donde el curso ya tiene un nombre en castellano
  (`concatenar`, `largo`, `pertenece?`, `componer`, `filtrar`) se usa ese.
- La columna **página** da la página del libro (igual a la del PDF) donde está el ítem.
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos integradores
  son `I 7` a `I 10`) y las notas de las Partes II–IV de [README.md](../README.md). «Recuadro ML»
  quiere decir un recuadro `::: haskell` de esa sección.

## 1. El libro y su enfoque

**Estructura.** Diez capítulos que dependen cada uno del anterior. Los ocho primeros construyen un
lenguaje funcional entero a partir del cálculo lambda puro, agregando una capa de notación por vez;
los dos últimos muestran lo mismo en Standard ML y en Common LISP.

| Capítulo | Páginas | Ejercicios | Contenido | Ubicación principal |
|---|---|---|---|---|
| 1. *Introduction* | 3–12 | 0 | Nombres y valores en los lenguajes imperativos y en los funcionales; orden de ejecución, repetición, estructuras de datos, funciones como valores; historia (Church, Turing, LISP, ISWIM, ML) | I 2.1–2.3 |
| 2. *λ calculus* | 12–39 | 6 | Abstracción; sintaxis de las expresiones λ; identidad, autoaplicación, aplicación; `def` y las trazas `=>`; selectores y pares; variables libres y ligadas; conversión α y reducción η | I 6.4, I 6.5, I 6.6 |
| 3. *Conditions, booleans and integers* | 39–51 | 4 | El condicional como par; `true`, `false`, `not`, `and`, `or`; naturales con cero, sucesor, prueba de cero y predecesor; notaciones simplificadas | I 6.6 |
| 4. *Recursion and arithmetic* | 51–68 | 6 | La recursión no sale de una definición; pasarse la función a sí misma; orden aplicativo; la función `recursive` (Y); notación `rec`; potencia, resta, comparaciones, división | I 6.7 |
| 5. *Types* | 68–89 | 2 | Objetos con tipo como pares (tipo, valor); errores como objetos; booleanos, números y caracteres con tipo; chequeo repetido, estático y dinámico; infijos; definiciones por casos | I 4.1, I 2.8 |
| 6. *Lists and strings* | 89–120 | 3 | Listas con tipo; largo, concatenar, borrar, comparar; cadenas como listas de caracteres; cadena a número; coincidencia de estructura; inserción y orden; acceso por índice; `MAPCAR` y composición | I 3.1–3.7, I 5.1–5.5 |
| 7. *Composite values and trees* | 120–145 | 3 | Registros como listas de largo fijo; selectores; coincidencia generalizada; definiciones locales; árboles binarios ordenados; currificación y aplicación parcial | I 4.1–4.3, I 5.3, I 8 |
| 8. *Evaluation* | 145–160 | 1 | Forma normal; orden normal y aplicativo; el condicional en orden aplicativo; demorar con una λ; detención y Church-Rosser; objetos infinitos; evaluación perezosa | I 6.1, I 6.2, I 6.3, I 6.5 |
| 9. *Functional programming in Standard ML* | 160–187 | 6 | Tipos, listas, tuplas, funciones, patrones, polimorfismo, `datatype`, árboles; el cálculo λ en ML y por qué la autoaplicación no tipa | Recuadros ML de I 1–I 6; ejercicios en I 2–I 4 |
| 10. *Functional programming and LISP* | 187–209 | 5 | Átomos, formas, `lambda`, `defun`, `cond`, `quote`, listas; ámbito dinámico y léxico; `funcall`; el cálculo λ en LISP y en Scheme | I 1.x (notas), I 1.7, I 6.6 |
| *Answers to exercises* | 216–241 | — | Respuestas completas de los capítulos 2 a 10 | columna solución |

**Enfoque.** El libro va de abajo hacia arriba: primero el cálculo lambda desnudo, después cada
construcción de un lenguaje funcional definida como abreviatura de términos λ (booleanos,
naturales, recursión, tipos, listas, registros, árboles), y al final dos lenguajes reales. Cada
definición nueva se prueba con una traza completa en la que cada paso es una reducción (`=>`) o el
reemplazo de un nombre por su definición (`==`). El prefacio lo dice: el cálculo λ es el vehículo
principal, y la notación del libro no corresponde a ningún lenguaje implementado.

### 1.1 Notación y portabilidad a R5RS

**La notación del cálculo λ coincide con la de FRSF.** Abstracción `λx.M`, aplicación siempre entre
paréntesis `(M N)`, y el cuerpo de una abstracción es una sola expresión. Las diferencias, que la
columna **adaptación** recuerda en cada fila:

| Michaelson | FRSF / curso | Comentario |
|---|---|---|
| `λx.M`, `(M N)` | `λx.M`, `(M N)` | Igual |
| `=>` | `$\to_\beta$` | Un paso de reducción β; `=> ... =>` son varios |
| `==` | (expandir una definición) | Reemplazar un nombre por su definición, o una abreviatura por lo que abrevia |
| `def nombre = M` | `(define nombre M)`; en el texto, «sea M = …» | Nombrar un término; desde el cap. 3, `def f x = M` abrevia `def f = λx.M` |
| `rec f x = M` | `(define (f x) M)` | Abreviatura de `def f = recursive λf.λx.M` (cap. 4) |
| `f x y` | `((f x) y)` | Desde el cap. 3 omite los paréntesis de la aplicación, asociando a la izquierda |
| reemplazar la variable ligada por el argumento (en prosa) | `[N/x]M` | El libro no tiene notación de sustitución |
| `if c then a else b` | `(if c a b)` | Abreviatura de `cond a b c` |
| nombres en mayúscula (`ADD`, `HEAD`) | — | Versiones con chequeo de tipos (cap. 5 en adelante) |
| `[a, b, c]`, `H::T`, `"abc"` | `'(a b c)`, `(cons h t)`, `"abc"` | Listas y cadenas del cap. 6; las cadenas son listas de caracteres |

**Las codificaciones no son las de Church.** `true` y `false` son los selectores del par
(`select_first`, `select_second`), como en MacLennan y en FRSF. Los naturales, en cambio, son pares
anidados: `zero` es la identidad y el sucesor de `n` es el par (`false`, `n`), de modo que la prueba
de cero es elegir el primero y el predecesor es elegir el segundo. Los numerales de Church
(Felleisen y Flatt, MacLennan 8.9, los laboratorios de Northeastern) aplican una función `n` veces.
El curso puede mostrar las dos y comparar qué operación resulta fácil en cada una (sección 4.1).

**Pasar a Scheme.**

- Cada término λ se escribe como `lambda` de un parámetro, currificada: `(define seleccionar-primero
  (lambda (a) (lambda (b) a)))`. La prueba con Verificar aplica el término a dos símbolos.
- Los ejercicios de reducción se escriben con términos como datos, `'(λ x (x x))`, y Verificar los
  compara con el reductor del proyecto I 9, salvo renombre α (formato 4d de
  [cursos-anteriores.md](../cursos-anteriores.md)).
- Los nombres en mayúscula del cap. 5 en adelante son funciones con chequeo de tipos: en Scheme se
  escriben con predicados (`number?`, `pair?`) y devuelven un símbolo de error, sin efectos.
- Los programas de Standard ML (versión de 1989, anterior a SML'97: `explode` devuelve una lista de
  cadenas) y de Common LISP (`defun`, `funcall`, `t` y `nil`) se reescriben en R5RS; los de ML
  también sirven tal cual, como código no ejecutable, en los recuadros.

### 1.2 Lo que el libro no cubre del plan

- Conjuntos y funciones finitas (3.8, 3.9), grafos (4.7), árboles n-arios (4.4).
- Plegar (5.6), filtrar como funcional (5.4) y búsqueda con orden superior (5.9): el orden superior
  se reduce a `MAPCAR`, `COMP` y la currificación.
- Flujos con `delay` y `force` (6.3): las listas infinitas existen solo bajo evaluación perezosa.
- Prueba por inducción (6.8) y razonamiento ecuacional (2.7): las equivalencias se muestran
  aplicando ambos lados a un argumento cualquiera y reduciendo, nunca por inducción.
- Rendimiento y recursión de cola (3.7): solo la nota sobre la búsqueda lineal frente a los árboles.

## 2. Licencia

| Material | Licencia | Fuente | Uso en el curso |
|---|---|---|---|
| El libro completo (texto, ejemplos, ejercicios y respuestas) | Ninguna declarada. El PDF es el texto del autor, sin página de derechos; el libro lo publicó Addison-Wesley en 1989 y lo reimprimió Dover | Portada del PDF, `00-front-matter.md` | **Se trata como protegido por derecho de autor.** Solo se toman ideas: ningún enunciado, dato ni párrafo se copia ni se traduce. Los ejercicios del curso se escriben de cero, con otros datos, y se cita el origen («Basado en Michaelson, `MIC-2.4`») |

Las respuestas del libro sirven para controlar las soluciones guiadas del curso, no para copiarlas:
sus trazas son el modelo de una traza completa, pero cada traza del curso usa términos propios.

## 3. Inventario completo

Una fila por ítem, agrupadas por **capítulo del libro** y en el orden del texto, como en
[maclennan.md](maclennan.md) y [little-schemer.md](little-schemer.md): el orden importa porque cada
capítulo usa las definiciones del anterior. Prefijos de `id`:

- `MIC-N.M`: el ejercicio M del capítulo N (numeración del libro); `MIC-N.M.i-iii` cuando las partes
  de un ejercicio van a lugares distintos.
- `MIC-ej-<nombre>`: un ejemplo trabajado del texto, con un nombre en kebab-case tomado del tema o de
  la función del libro; va en el orden del texto.

Columnas: **tipo** es ejemplo, ejercicio, demostración (mostrar una equivalencia o una propiedad) o
pregunta (reducir, predecir, explicar, sin programar); **dif.** de 1 a 3; **adaptación** dice
«puro», las diferencias de notación con FRSF (sección 1.1) y lo que hay que cambiar para R5RS;
**solución** dice si el libro la da y en qué página («en el texto» para los ejemplos); **duplicado
de** remite a L-99 (`L-99 Pnn`), a los ítems de los otros bancos con sus prefijos (`ML-…` en
[maclennan.md](maclennan.md), `TLS-…` en [little-schemer.md](little-schemer.md), `TSPL-…` en
[tspl4.md](tspl4.md), `TYS-…` en [fixnum-days.md](fixnum-days.md), `CA-…` en
[concrete-abstractions.md](concrete-abstractions.md), `HtDP2e-…`, `CS2500-…`, `CS017-…`, `C311-…` en
[htdp-indiana.md](htdp-indiana.md), `61A-…`, `CS3-…`, `PY-…` en
[berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md), `L…-ej…` en [mit-6001.md](mit-6001.md), `UA…`,
`FRBA…`, `TEC-…` y otros en [cursos-en-castellano.md](cursos-en-castellano.md), `PDR-RES-…` en
[ejercicios-resueltos.md](ejercicios-resueltos.md)), a los ítems de FRSF de
[cursos-anteriores.md](../cursos-anteriores.md) (`FRSF-…`) y a otras filas de este banco; `[?]`
marca una equivalencia dudosa o parcial. Todos los ids citados se comprobaron con un script.
**ubicación** es una sección de la Parte I (`I N.M`), un proyecto (`I 7` a `I 10`), otra parte
(`II`, `III`, `IV`) o `fuera: razón`.

### Capítulo 1 — Introduction

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-nombres-y-valores | Una calculadora no generaliza un cálculo; un programa usa nombres para valores cualesquiera. En un lenguaje imperativo el nombre es una asociación que cambia con cada asignación; en uno funcional el nombre queda ligado a un valor una sola vez, al aplicar una función | nombres y valores | ejemplo | 1 | puro; los fragmentos de Pascal quedan como contraejemplo no ejecutable | en el texto | — | I 2.1 | p. 4–5 |
| MIC-ej-orden-de-ejecucion | Una secuencia de asignaciones depende del orden; una composición de llamadas puras no, salvo por la terminación: el resultado final es el mismo en cualquier orden | orden de evaluación | ejemplo | 1 | puro | en el texto | — | I 2.1 | p. 5–6 |
| MIC-ej-repeticion | La repetición con un bucle y una variable que cambia, frente a la recursión, donde cada llamada recibe valores nuevos | recursión frente a iteración | ejemplo | 1 | puro; el bucle imperativo queda como contraejemplo | en el texto | — | I 1.8 | p. 6–7 |
| MIC-ej-estructuras-y-funciones | Las estructuras de datos se construyen y se recorren sin modificarlas; las funciones son valores que se pasan y se devuelven | datos inmutables; funciones como valores | ejemplo | 1 | puro | en el texto | — | I 2.2 | p. 7–8 |
| MIC-ej-origenes | Historia breve: teoría de funciones recursivas, Church y Turing, LISP, ISWIM de Landin, ML, Miranda; el cálculo λ como base común de los lenguajes funcionales | historia | ejemplo | 1 | puro; recuadro histórico | en el texto | — | I 6.8 | p. 8–11 |

### Capítulo 2 — Lambda Calculus

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-abstraccion | Abstraer es generalizar un cálculo concreto reemplazando un valor por un nombre; los procedimientos de los lenguajes son abstracciones, y aplicar una es volver a poner un valor en el lugar del nombre | abstracción | ejemplo | 1 | puro; datos propios (el libro usa cálculos de precios) | en el texto | CA-ej-precio-con-impuesto [?] | I 6.4 | p. 13–16 |
| MIC-ej-expresiones-lambda | Gramática de las expresiones: un nombre, una función `λ<nombre>.<cuerpo>` o una aplicación `(<función> <argumento>)`; cómo se evalúa una aplicación reemplazando las apariciones de la variable ligada en el cuerpo | sintaxis del cálculo λ | ejemplo | 1 | notación igual a FRSF; términos como datos `'(λ x M)` | en el texto | ML-8-ej2, FRSF-guia1-ej1 [?] | I 6.4 | p. 16–18 |
| MIC-ej-identidad | La identidad `λx.x` aplicada a otra función y a sí misma, con la traza de cada paso | reducción β | ejemplo | 1 | `=>` es $\to_\beta$ | en el texto | — | I 6.5 | p. 18–19 |
| MIC-ej-autoaplicacion | La autoaplicación `λs.(s s)`: aplicada a la identidad termina; aplicada a sí misma reduce a sí misma para siempre | término sin forma normal | ejemplo | 1 | en Scheme, la aplicación de `(lambda (s) (s s))` a sí misma no termina: Verificar la trata como dato (`no-termina`) | en el texto | HtDP2e-ej-284, ML-8-ej4 | I 6.5 | p. 19–21 |
| MIC-ej-aplicar-funcion | `apply = λf.λa.(f a)`: una función que recibe una función y un argumento y aplica una al otro; trazas con la identidad y la autoaplicación | funciones como argumentos | ejemplo | 1 | puro | en el texto | — | I 6.5 | p. 22–23 |
| MIC-ej-def-y-trazas | La notación del libro: `def` nombra un término, `==` reemplaza el nombre por el término y `=>` es un paso de reducción; `=> ... =>` resume varios pasos | notación de trazas | ejemplo | 1 | `def` es `define`; `=>` es $\to_\beta$; el curso escribe `E ⇒ v` solo para valores del REPL | en el texto | — | I 6.4 | p. 23–24 |
| MIC-ej-funciones-de-funciones | Funciones construidas con otras (`identity2`, una autoaplicación con `apply`); dos funciones son equivalentes si dan el mismo resultado aplicadas al mismo argumento cualquiera | equivalencia extensional | ejemplo | 2 | puro | en el texto | — | I 6.5 | p. 24–26 |
| MIC-ej-seleccionar-primero | `select_first = λa.λb.a` elige el primero de dos argumentos; traza con dos argumentos concretos | selectores | ejemplo | 1 | en Scheme, `lambda` currificada | en el texto | ML-8-ej8 [?] | I 6.6 | p. 26–27 |
| MIC-ej-seleccionar-segundo | `select_second = λa.λb.b`; aplicada a un solo argumento da la identidad | selectores | ejemplo | 1 | en Scheme, `lambda` currificada | en el texto | ML-8-ej8 [?] | I 6.6 | p. 27–29 |
| MIC-ej-hacer-par | `make_pair = λa.λb.λf.((f a) b)`: el par espera un selector y se lo aplica a sus dos componentes; con `select_first` y `select_second` se recuperan | pares como funciones | ejemplo | 1 | en Scheme, `lambda` currificada | en el texto | ML-8-ej8, ML-8.14, 61A-L4.6c [?] | I 6.6 | p. 29–30 |
| MIC-ej-libres-y-ligadas | Definición de variable ligada y libre por casos sobre la forma de la expresión (nombre, función, aplicación), con ejemplos donde un mismo nombre aparece libre y ligado | variables libres y ligadas | ejemplo | 2 | notación igual a FRSF; en Scheme, `libres` sobre términos como datos | en el texto | ML-8.1, FRSF-guia1-ej2, C311-a2-11 [?] | I 6.4 | p. 30–34 |
| MIC-ej-conversion-alfa | Un choque de nombres: al reemplazar, una variable libre del argumento queda capturada; se evita renombrando la variable ligada (conversión α) | captura y renombre α | ejemplo | 2 | el libro no tiene notación de sustitución: en el curso es `[N/x]M` con sus reglas | en el texto | ML-8-ej3, FRSF-lambda-sust [?] | I 6.4 | p. 34–35 |
| MIC-ej-reduccion-eta | `λx.(f x)` se reduce a `f` cuando `x` no aparece libre en `f`: reducción η | reducción η | ejemplo | 2 | puro; en Scheme la expansión η demora una evaluación (se retoma en 6.7) | en el texto | TLS-Y [?], L26-ej8 [?] | I 6.7 | p. 35–36 |
| MIC-2.1 | Analizar la estructura de cinco expresiones: si es función, su variable ligada y su cuerpo, y luego el cuerpo, hasta llegar a los nombres | sintaxis del cálculo λ | pregunta | 1 | términos propios; la respuesta como dato (árbol del término) | sí, p. 216–218 | FRSF-guia1-ej1 [?], ML-8.3 [?] | I 6.4 | p. 38 |
| MIC-2.2 | Reducir cinco aplicaciones de abstracciones hasta que no quede nada por reducir, mostrando cada paso | reducción β | pregunta | 2 | `=>` es $\to_\beta$; términos propios; Verificar compara la forma normal salvo α | sí, p. 218–219 | FRSF-guia1-ej6, ML-8.8 [?] | I 6.5 | p. 38 |
| MIC-2.3 | Mostrar, aplicando ambos lados a un argumento cualquiera, que tres pares de funciones son equivalentes (la identidad frente a combinaciones de `apply`, `make_pair` y la autoaplicación) | equivalencia extensional | demostración | 2 | puro; combinaciones propias | sí, p. 219 | ML-8.13 [?] | I 6.6 | p. 38 |
| MIC-2.4 | Definir un constructor de ternas, análogo al par, y sus tres selectores; mostrar que cada selector devuelve su componente | codificar datos | ejercicio | 2 | en Scheme, `lambda` currificadas; Verificar aplica la terna a cada selector | sí, p. 219–220 | ML-8-ej8 [?] | I 6.6 | p. 38 |
| MIC-2.5 | Marcar las variables libres y ligadas de cinco expresiones y de cada una de sus subexpresiones | variables libres y ligadas | pregunta | 2 | términos propios; la respuesta como tabla de ocurrencias (formato 4c) | sí, p. 220–222 | FRSF-guia1-ej2, ML-8.1, C311-a2-11 [?] | I 6.4 | p. 38–39 |
| MIC-2.6 | Eliminar los choques de nombres de las cinco expresiones anteriores renombrando variables ligadas | renombre α | ejercicio | 2 | Verificar compara salvo α | sí, p. 222 | ML-8.5 [?], FRSF-guia1-ej5 [?] | I 6.4 | p. 39 |

### Capítulo 3 — Conditions, Booleans and Integers

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-condicional | El condicional `c ? a : b` visto como un par de las dos ramas al que se aplica la condición: si la condición es `select_first` elige la primera rama; de ahí `true` y `false` como los dos selectores | booleanos como selectores | ejemplo | 1 | `if` es `cond a b c` en el libro; en Scheme, `lambda` currificadas | en el texto | ML-8-ej7, FRSF-lambda-extra | I 6.6 | p. 39–40 |
| MIC-ej-not | `not` como condicional que devuelve `false` o `true`, simplificado a aplicar la condición a `false` y `true`; trazas con los dos booleanos | negación codificada | ejemplo | 1 | puro | en el texto | ML-8-ej7 | I 6.6 | p. 40–41 |
| MIC-ej-and | `and` como condicional: si el primero es verdadero el resultado es el segundo, si no, falso; tabla completa por trazas | conjunción codificada | ejemplo | 1 | puro | en el texto | ML-8-ej7 | I 6.6 | p. 41–43 |
| MIC-ej-or | `or` como condicional: si el primero es verdadero el resultado es verdadero, si no, el segundo; tabla completa por trazas | disyunción codificada | ejemplo | 1 | puro | en el texto | ML-8.11 | I 6.6 | p. 43–44 |
| MIC-ej-naturales | Naturales como pares anidados: `zero` es la identidad, el sucesor de `n` es el par (`false`, `n`); la prueba de cero elige el primero; un predecesor que elige el segundo falla en cero y se corrige con un condicional | codificar naturales | ejemplo | 2 | no son numerales de Church: comparar con ellos en 6.6 | en el texto | ML-8-ej12 [?], ML-8.29 [?], ML-8.30 [?] | I 6.6 | p. 44–47 |
| MIC-ej-notaciones-simplificadas | Se omiten los paréntesis de la aplicación (asociando a la izquierda), `def f x = M` abrevia `def f = λx.M` y `if … then … else` abrevia el condicional; las definiciones anteriores reescritas así | convenciones de notación | ejemplo | 1 | FRSF exige `(M N)` siempre: el curso muestra la abreviatura y la deshace | en el texto | ML-8-ej2 [?], ML-8.4 [?] | I 6.4 | p. 47–49 |
| MIC-3.1 | Definir la implicación con la notación del libro y comprobar su tabla de verdad con los cuatro pares de booleanos | booleanos codificados | ejercicio | 1 | en Scheme, `lambda` currificada; Verificar prueba los cuatro casos aplicando el resultado a dos símbolos | sí, p. 222 | ML-8.11 [?], L-99 P46 [?] | I 6.6 | p. 50 |
| MIC-3.2 | Definir la equivalencia de booleanos y comprobar su tabla de verdad | booleanos codificados | ejercicio | 1 | como MIC-3.1 | sí, p. 222 | ML-8.12 | I 6.6 | p. 50 |
| MIC-3.3 | Mostrar para todos los booleanos cinco equivalencias: De Morgan, contrarrecíproca, triple negación, implicación como negación de una conjunción y equivalencia como doble implicación | equivalencias lógicas | demostración | 2 | puro; se muestra con los cuatro casos o por reducción | sí, p. 222–225 | ML-8.13 [?] | I 6.6 | p. 50 |
| MIC-3.4 | Mostrar que sucesor del predecesor y predecesor del sucesor son la identidad para naturales distintos de cero, y explicar por qué no lo son en cero | naturales codificados | demostración | 2 | puro | sí, p. 225 | — | I 6.6 | p. 51 |

### Capítulo 4 — Recursion and Arithmetic

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-repeticion-y-recursion | Repetición, iteración y recursión: un caso base y un caso que se reduce a uno más chico; la suma de naturales como ejemplo | recursión | ejemplo | 1 | puro | en el texto | — | I 6.6 | p. 51–53 |
| MIC-ej-recursion-por-definicion | Definir la suma en términos de sí misma no funciona en el cálculo puro: reemplazar el nombre por su definición (`==`) no termina nunca, porque un `def` es solo una abreviatura | recursión sin nombres | ejemplo | 2 | en Scheme `define` sí permite la recursión: el ejemplo muestra qué agrega `define` | en el texto | TLS-9.92-9.124 [?] | I 6.7 | p. 53–54 |
| MIC-ej-pasarse-a-si-misma | La suma recibe como argumento la función que tiene que llamar y se la pasa a sí misma con la autoaplicación; traza de una suma chica | autoaplicación | ejemplo | 2 | en Scheme, `lambda` que recibe la función; datos propios | en el texto | TLS-9.125-9.144, TSPL-3.2-ej1, CA-ej-factorial-autoaplicado, L26-ej7 | I 6.7 | p. 54–56 |
| MIC-ej-orden-aplicativo | Hasta aquí se reduce de afuera hacia adentro; con orden aplicativo los argumentos se evalúan antes, y la autoaplicación de la recursión se expande sin fin | estrategias de reducción | ejemplo | 2 | en Scheme (aplicativo) la versión del libro no termina: hace falta la expansión η (6.7) | en el texto | ML-12-ej3 [?], ML-12.13 [?] | I 6.7 | p. 56–57 |
| MIC-ej-funcion-recursiva | La función `recursive` (el combinador Y) saca la autoaplicación de cada definición; traza de la suma con ella y por qué no termina en orden aplicativo | combinador Y | ejemplo | 3 | en Scheme hace falta la variante aplicativa (Z, la de MIC-ej-orden-aplicativo); término como dato para el reductor | en el texto | ML-8-ej11, TLS-Y, L26-ej9, L26-ej11 [?] | I 6.7 | p. 57–60 |
| MIC-ej-notacion-rec | `rec f x = M` como abreviatura de una definición pasada por `recursive`; desde aquí las funciones recursivas se escriben así | notación de recursión | ejemplo | 1 | `rec` es el `define` recursivo de Scheme | en el texto | ML-10.2 [?] | I 6.7 | p. 60–61 |
| MIC-ej-potencia | La potencia como multiplicaciones repetidas, con `rec` | aritmética recursiva | ejemplo | 1 | puro | en el texto | ML-8.36 [?] | I 6.6 | p. 61–62 |
| MIC-ej-resta | La resta como predecesores repetidos; con naturales, una resta que daría negativo da cero | aritmética recursiva | ejemplo | 1 | puro | en el texto | ML-8.34 | I 6.6 | p. 62 |
| MIC-ej-comparaciones | La diferencia absoluta, la igualdad (diferencia cero), mayor y mayor o igual, todas con la resta | comparaciones codificadas | ejemplo | 2 | puro | en el texto | ML-8.39 [?], ML-8.46 [?] | I 6.6 | p. 62–64 |
| MIC-ej-division | El cociente por restas repetidas mientras el dividendo sea mayor o igual que el divisor | división recursiva | ejemplo | 2 | puro | en el texto | ML-8.43 [?], ML-8.38 [?] | I 6.6 | p. 64–65 |
| MIC-4.1 | Reducir paso a paso la suma de los naturales hasta un número chico, definida con `recursive` | traza de recursión | pregunta | 2 | término propio; la traza larga se pide en la versión Scheme como predicción del valor | sí, p. 225 | ML-8.26 [?], ML-8.31 [?] | I 6.7 | p. 66 |
| MIC-4.2 | Escribir el producto de los naturales de `n` a 1 con `recursive` y reducirlo para un número chico | factorial con Y | ejercicio | 2 | en Scheme, con la variante aplicativa de Y | sí, p. 225–226 | ML-8.26, L26-ej10 [?], 61A-H2.X [?] | I 6.7 | p. 66–67 |
| MIC-4.3 | Escribir la suma de una función aplicada a los naturales de 0 a `n`, y reducirla con la función doble | sumatoria de orden superior | ejercicio | 2 | en Scheme, con la variante aplicativa de Y; datos propios | sí, p. 226 | L6-ej7 [?], TEC-EX-10 [?] | I 6.7 | p. 67 |
| MIC-4.4 | Como la anterior pero bajando de a un paso dado, y reducirla con dos valores iniciales | sumatoria con paso | ejercicio | 2 | como MIC-4.3; nombrar qué pasa si el paso no divide al número (el libro baja hasta cero o menos) | sí, p. 226–227 | — | I 6.7 | p. 67–68 |
| MIC-4.5 | Definir «menor» y «menor o igual» entre naturales y evaluarlos en seis casos | comparaciones codificadas | ejercicio | 2 | puro | sí, p. 227–228 | ML-8.40 | I 6.6 | p. 68 |
| MIC-4.6 | Definir el resto de la división y evaluarlo en tres casos, uno con divisor cero | resto recursivo | ejercicio | 2 | nombrar la ambigüedad: el libro devuelve el dividendo cuando el divisor es cero | sí, p. 228 | ML-8.43 [?], ML-8.45 [?] | I 6.6 | p. 68 |

### Capítulo 5 — Types

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-tipos-y-programacion | Un tipo es un conjunto de objetos con sus operaciones; en el cálculo λ sin tipos se puede aplicar el sucesor a un booleano y obtener cualquier cosa | tipos | ejemplo | 1 | puro | en el texto | L6-ej1 [?] | I 2.8 | p. 68–69 |
| MIC-ej-objetos-con-tipo | Un objeto con tipo es un par (tipo, valor); los tipos se representan con naturales y una función prueba si un objeto es de un tipo | variantes etiquetadas | ejemplo | 2 | en Scheme, lista etiquetada `(tipo valor)` | en el texto | ML-5.15 [?], ML-8-ej9 [?], CA-8.24 [?] | I 4.1 | p. 69–72 |
| MIC-ej-errores | Los errores son objetos de un tipo propio, que guardan el tipo que se esperaba; una operación que recibe un error lo devuelve | errores como valores | ejemplo | 2 | puro; el error es un símbolo o una lista etiquetada, nunca una excepción | en el texto | ML-5-ej2 [?] | I 4.1 | p. 72–74 |
| MIC-ej-booleanos-con-tipo | Booleanos con tipo (`TRUE`, `FALSE`) y sus operaciones (`NOT`, `AND`), que devuelven un error si un argumento no es booleano | operaciones con chequeo | ejemplo | 2 | puro | en el texto | — | I 4.1 | p. 74–76 |
| MIC-ej-condicional-con-tipo | Un condicional que devuelve un error si la condición no es un booleano con tipo | chequeo de tipos | ejemplo | 1 | puro | en el texto | — | I 4.1 | p. 76–77 |
| MIC-ej-numeros-con-tipo | Números con tipo: sucesor, predecesor, prueba de cero, suma, producto, división (error si el divisor es cero) e igualdad, todas chequeando que ambos argumentos sean números | operaciones con chequeo | ejemplo | 2 | puro | en el texto | — | I 4.1 | p. 77–79 |
| MIC-ej-caracteres | Caracteres con tipo representados por su código: comparación, `ORD`, `CHAR` e igualdad | codificar caracteres | ejemplo | 2 | en Scheme, `char->integer` y `integer->char` | en el texto | ML-8.50 [?] | I 6.6 | p. 79–82 |
| MIC-ej-chequeo-repetido | Una suma recursiva con tipos chequea en cada llamada; conviene chequear una vez y llamar a una versión sin chequeo | contratos en la frontera | ejemplo | 2 | puro | en el texto | — | I 2.8 | p. 82–84 |
| MIC-ej-estatico-dinamico | Chequeo estático (antes de ejecutar, como ML) frente a dinámico (al ejecutar, como LISP) | tipado estático y dinámico | ejemplo | 1 | recuadro ML; Scheme chequea en tiempo de ejecución | en el texto | — | I 2.7 | p. 84 |
| MIC-ej-operadores-infijos | Operadores infijos como abreviatura de la aplicación prefija: `X + Y` abrevia `+ X Y` | notación infija y prefija | ejemplo | 1 | puro; Scheme es siempre prefijo | en el texto | — | I 1.4 | p. 84–85 |
| MIC-ej-definiciones-por-casos | Definiciones por casos con coincidencia de estructura: una ecuación por forma del argumento (`POWER X 0 = 1`, …), traducidas a condicionales; la implicación por casos | definir por casos | ejemplo | 2 | recuadro ML (coincidencia de patrones); en Scheme, `cond` | en el texto | ML-1-ej4 [?] | I 2.5 | p. 85–87 |
| MIC-5.1 | Evaluar cinco expresiones con tipos que mezclan booleanos y números (prueba de tipo, negación de un número, conjunción con un número, suma con un booleano) y decir qué error da cada una | errores de tipo | pregunta | 1 | en Scheme, predecir el valor con el chequeo escrito en el ejemplo; respuestas como dato | sí, p. 228–229 | L6-ej1 [?] | I 4.1 | p. 88 |
| MIC-5.2.i | Números con signo como un nivel más de par (signo, valor): probadores y selectores, con versión sin tipo y con tipo; hay dos ceros | variantes etiquetadas | ejercicio | 2 | en Scheme, `(con-signo + 4)`; nombrar la ambigüedad de los dos ceros | sí, p. 230 | ML-8.48 [?] | I 4.1 | p. 88–89 |
| MIC-5.2.ii | Prueba de cero, sucesor y predecesor para números con signo, cubriendo positivos, negativos y los dos ceros | operaciones por casos | ejercicio | 2 | como MIC-5.2.i | sí, p. 230–231 | — | I 4.1 | p. 89 |
| MIC-5.2.iii | Suma de números con signo, por casos según los signos | operaciones por casos | ejercicio | 3 | como MIC-5.2.i | sí, p. 231 | — | I 4.1 | p. 89 |

### Capítulo 6 — Lists and Strings

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-listas | Una lista es vacía o un par de cabeza y cola, y la cola es una lista; la cabeza y la cola de la vacía son errores | listas | ejemplo | 1 | puro | en el texto | — | I 3.2 | p. 90–92 |
| MIC-ej-representacion-de-listas | Listas con tipo: el constructor chequea que la cola sea lista, la vacía es un objeto propio, cabeza y cola devuelven error en la vacía | codificar listas | ejemplo | 2 | puro; codificación en 6.6, primitivas en 3.1 | en el texto | ML-8-ej9, ML-8.21 [?] | I 6.6 | p. 92–95 |
| MIC-ej-largo | El largo de una lista, recursivo, con su traza | reducir una lista | ejemplo | 1 | puro | en el texto | L-99 P04 | I 3.4 | p. 95–96 |
| MIC-ej-concatenar | Concatenar dos listas recorriendo la primera, con su traza | concatenar | ejemplo | 1 | puro | en el texto | — | I 3.3 | p. 96–97 |
| MIC-ej-notacion-de-listas | Notación `[a, b, c]` para las listas, `H::T` para el constructor y comillas para las cadenas | notación de listas | ejemplo | 1 | en Scheme, `'(a b c)` y `cons`; recuadro ML | en el texto | — | I 1.3 | p. 97–99 |
| MIC-ej-listas-y-evaluacion | En orden normal los elementos de una lista no se evalúan hasta que se los selecciona | evaluación de listas | ejemplo | 1 | puro; en Scheme `list` evalúa todo: se contrasta con `delay` | en el texto | — | I 6.1 | p. 99 |
| MIC-ej-borrar | Borrar la primera aparición de un valor en una lista | quitar de una lista | ejemplo | 1 | puro | en el texto | TLS-rember | I 3.2 | p. 99–100 |
| MIC-ej-igualdad-de-listas | Comparar dos listas elemento a elemento, con la igualdad del tipo de los elementos | igualdad de listas | ejemplo | 1 | puro | en el texto | ML-3-ej6 | I 3.6 | p. 100–102 |
| MIC-ej-cadenas | Cadenas como listas de caracteres con tipo, y la prueba de que un objeto es cadena | cadenas | ejemplo | 1 | en Scheme, `string->list` | en el texto | HtDP2e-ej-209 [?] | I 3.9 | p. 102–103 |
| MIC-ej-comparar-cadenas | Igualdad y orden alfabético de cadenas, recorriendo las dos listas de caracteres | orden lexicográfico | ejemplo | 2 | puro | en el texto | — | I 3.6 | p. 103–105 |
| MIC-ej-cadena-a-numero | El valor de una cadena de cifras: el valor de cada cifra y un acumulador que multiplica por diez y suma | acumulador | ejemplo | 2 | puro; en Scheme, sobre `string->list` | en el texto | — | I 3.7 | p. 105–108 |
| MIC-ej-patrones | Coincidencia de estructura en las definiciones: una ecuación para la vacía y otra para `H::T`, que nombran la cabeza y la cola; el largo y otras funciones reescritas así | coincidencia de patrones | ejemplo | 1 | recuadro ML; en Scheme, `cond` con `car` y `cdr` | en el texto | — | I 3.1 | p. 108–109 |
| MIC-ej-aplanar | Aplanar una lista de listas con coincidencia de estructura | aplanar | ejemplo | 2 | puro | en el texto | L-99 P07, PDR-RES-011 [?] | I 4.5 | p. 109–110 |
| MIC-ej-insercion-y-orden | Insertar un valor en una lista ordenada y ordenar por inserción | ordenar por inserción | ejemplo | 2 | puro | en el texto | UA-P04-E2bc | I 3.6 | p. 110–111 |
| MIC-ej-acceso-indexado | Acceso por posición: el elemento i-ésimo, borrarlo, insertar antes de él y reemplazarlo | seleccionar por posición | ejemplo | 1 | puro; el curso cuenta desde 1 como L-99 | en el texto | L-99 P03, L-99 P20, L-99 P21, TSPL-2.8.4 [?] | I 3.2 | p. 111–114 |
| MIC-ej-mapcar | Duplicar cada número y pasar cada palabra a plural tienen la misma forma; se abstrae en `MAPCAR` | abstraer el patrón de map | ejemplo | 1 | puro; el plural con palabras propias | en el texto | — | I 5.2 | p. 114–116 |
| MIC-ej-componer | Componer dos funciones (`COMP`) | componer | ejemplo | 1 | puro | en el texto | CA-5.16, PY-sp23-lab11.composed | I 5.5 | p. 117 |
| MIC-ej-mapcars | Sumar dos listas elemento a elemento y abstraerlo en un `map` de dos listas (`MAPCARS`) | map de dos listas | ejemplo | 2 | en Scheme, `map` acepta varias listas | en el texto | — | I 5.1 | p. 117–118 |
| MIC-6.1 | Agregar un elemento a una lista solo si es del mismo tipo que sus elementos; si no, error | listas homogéneas | ejercicio | 1 | en Scheme, el tipo con predicados (`number?`, `symbol?`); el error como símbolo | sí, p. 231 | — | I 3.1 | p. 119 |
| MIC-6.2.i-iii | Con listas (y cadenas como listas): ¿empieza una con otra?, ¿la contiene?, ¿cuántas veces aparece? | prefijos y sublistas | ejercicio | 2 | en Scheme, con listas o con `string->list`; datos propios | sí, p. 231 | CS3-fa04-mt1-P4b [?] | I 3.6 | p. 119 |
| MIC-6.2.iv-vii | Quitar un prefijo conocido, borrar la primera aparición de una sublista, insertar una sublista después de otra y reemplazar una sublista por otra | sublistas | ejercicio | 2 | como MIC-6.2.i-iii | sí, p. 231–232 | — | I 3.3 | p. 119–120 |
| MIC-6.3.i | Mezclar dos listas ordenadas en una ordenada | mezclar | ejercicio | 2 | puro | sí, p. 232 | PY-sp23-proj04.P16 [?] | I 3.6 | p. 120 |
| MIC-6.3.ii | Mezclar una lista de listas ordenadas | mezclar con un plegado | ejercicio | 2 | puro; en el curso, con `plegar-derecha` | sí, p. 232 | — | I 5.6 | p. 120 |

### Capítulo 7 — Composite Values and Trees

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-valores-compuestos | Un registro es una lista de largo fijo (un nombre como nombre de pila y apellido) | registros | ejemplo | 1 | puro | en el texto | — | I 4.1 | p. 120–121 |
| MIC-ej-secuencias-de-registros | Listas de registros: buscar el apellido de un nombre de pila, listar los artículos con existencia bajo el punto de pedido y cambiar un teléfono en una guía | consultas sobre registros | ejemplo | 2 | puro; datos propios | en el texto | — | I 8 | p. 121–123 |
| MIC-ej-selectores | Selectores con nombre para cada campo, y las mismas consultas (borrar, incrementar, insertar en orden) reescritas con ellos | selectores | ejemplo | 1 | puro | en el texto | — | I 4.1 | p. 123–125 |
| MIC-ej-coincidencia-generalizada | Coincidencia de estructura sobre registros: contar, ordenar y reordenar registros nombrando sus campos en la ecuación | patrones sobre registros | ejemplo | 2 | recuadro ML; en Scheme, selectores | en el texto | — | I 4.1 | p. 125–128 |
| MIC-ej-definiciones-locales | Definiciones locales con `let` y `where` | definiciones locales | ejemplo | 1 | `let` de Scheme; `where` en el recuadro | en el texto | — | I 1.7 | p. 128 |
| MIC-ej-resultados-compuestos | Partir una lista en dos devolviendo un par, y nombrar las dos partes del resultado con una coincidencia | devolver dos valores | ejemplo | 2 | en Scheme, devolver un par y usar `car`/`cdr` | en el texto | L-99 P17 [?] | I 3.4 | p. 128–130 |
| MIC-ej-ineficiencia-de-listas | Buscar en una lista recorre en promedio la mitad: motiva los árboles ordenados | costo de buscar | ejemplo | 1 | puro | en el texto | — | I 4.3 | p. 130–131 |
| MIC-ej-arboles | Árbol binario vacío o nodo con valor, izquierdo y derecho; constructores, selectores y error | árboles binarios | ejemplo | 1 | puro; `(valor izq der)` del curso | en el texto | — | I 4.2 | p. 131–132 |
| MIC-ej-agregar-en-arbol | Agregar un valor a un árbol binario ordenado devolviendo un árbol nuevo, y construirlo desde una lista | ABB: insertar | ejemplo | 2 | puro | en el texto | L-99 P57, CA-8.6, CA-8.7 | I 4.3 | p. 132–135 |
| MIC-ej-recorrer-arbol | Recorrido en inorden: la lista de valores sale ordenada | recorrer un ABB | ejemplo | 1 | puro | en el texto | CA-ej-bst-inorder, CA-8.14 [?] | I 4.3 | p. 135–136 |
| MIC-ej-buscar-en-arbol | Buscar un valor bajando por la izquierda o la derecha | ABB: buscar | ejemplo | 1 | puro | en el texto | — | I 4.3 | p. 136–137 |
| MIC-ej-arboles-de-registros | Árboles ordenados de registros por un campo clave: agregar, construir y buscar | ABB con clave | ejemplo | 2 | puro; datos propios | en el texto | CA-ej-bst-list-by-key [?] | I 4.3 | p. 137–139 |
| MIC-ej-eficiencia-de-arboles | Un árbol equilibrado busca en unos log₂ n pasos; uno degenerado, como una lista | costo de un ABB | ejemplo | 1 | puro | en el texto | — | I 4.3 | p. 139–140 |
| MIC-ej-curry | Funciones currificadas y no currificadas, y las funciones que pasan de una forma a la otra; suma de cuadrados en las dos formas | currificación | ejemplo | 2 | puro | en el texto | — | I 5.3 | p. 140–142 |
| MIC-ej-aplicacion-parcial | Aplicación parcial: la prueba de tipo general aplicada a un tipo da cada prueba particular | aplicación parcial | ejemplo | 1 | puro | en el texto | — | I 5.3 | p. 142–143 |
| MIC-7.1.i | La hora del día como lista de horas, minutos y segundos: pasarla a segundos desde medianoche y volver | registros | ejercicio | 1 | puro | sí, p. 232 | HtDP2e-ej-81 [?] | I 4.1 | p. 144 |
| MIC-7.1.ii | Avanzar la hora un segundo, con los desbordes de minuto, hora y día | registros con desborde | ejercicio | 1 | puro | sí, p. 232–233 | CS2500-S23-HW3-1 [?] | I 4.1 | p. 144 |
| MIC-7.1.iii | Ordenar por hora una lista de transacciones (descripción y hora) | ordenar registros | ejercicio | 2 | puro; datos propios | sí, p. 233 | HtDP2e-ej-268 [?] | I 4.1 | p. 144 |
| MIC-7.2.i | ¿Son iguales dos árboles binarios de enteros? | recursión doble sobre árboles | ejercicio | 1 | puro | sí, p. 233 | — | I 4.2 | p. 144 |
| MIC-7.2.ii | ¿Contiene un árbol a otro como subárbol? | subárboles | ejercicio | 2 | puro | sí, p. 233–234 | — | I 4.2 | p. 144 |
| MIC-7.2.iii | Recorrer un árbol ordenado dando los valores de mayor a menor | recorrer un ABB | ejercicio | 1 | puro | sí, p. 234 | CA-ej-bst-inorder [?] | I 4.3 | p. 144 |
| MIC-7.3 | Evaluar expresiones aritméticas infijas totalmente parentizadas, representadas como listas anidadas | árboles de expresión | ejercicio | 2 | en Scheme, `'((3 * 4) - 5)`, con símbolos para los operadores | sí, p. 234 | TLS-value-infijo, CA-ej-arbol-expresion [?], UA06-C6-E5 [?] | I 4.6 | p. 144–145 |

### Capítulo 8 — Evaluation

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-forma-normal | Una evaluación termina cuando no queda nada para reducir (forma normal); algunas expresiones no tienen | forma normal | ejemplo | 1 | puro | en el texto | ML-8-ej4 | I 6.5 | p. 145–146 |
| MIC-ej-orden-normal | Orden normal: reducir primero la aplicación de más afuera; un argumento que se usa dos veces se evalúa dos veces | orden normal | ejemplo | 2 | puro | en el texto | FRSF-lambda-estrategias [?] | I 6.5 | p. 146–147 |
| MIC-ej-orden-aplicativo-8 | Orden aplicativo: evaluar primero el argumento; se evalúa una sola vez, pero puede no terminar donde el orden normal termina | orden aplicativo | ejemplo | 2 | puro | en el texto | 61A-MT1-2.P3, UA-P02-E4b, FRSF-lambda-estrategias | I 6.1 | p. 147–148 |
| MIC-ej-aplicativo-consistente | Con orden aplicativo el condicional codificado evalúa las dos ramas y la recursión no termina: el condicional tiene que ser especial | el condicional no es una función | ejemplo | 2 | puro | en el texto | 61A-H1.1, UA06-C1-E5, CS017-F18-HW2-6, CA-10.34 | I 6.1 | p. 148–150 |
| MIC-ej-demorar | Demorar una evaluación envolviéndola en una función de un argumento ficticio y aplicarla cuando hace falta | demorar con `lambda` | ejemplo | 2 | en Scheme, `(lambda () e)`; enlaza con `delay` | en el texto | TSPL-12.7.5, ML-7-ej9 [?] | I 6.2 | p. 150–152 |
| MIC-ej-church-rosser | No se puede decidir si una evaluación termina (detención); los teoremas de Church-Rosser: la forma normal, si existe, es única, y el orden normal la encuentra | Church-Rosser | ejemplo | 2 | puro | en el texto | ML-9-ej1 | I 6.5 | p. 152–153 |
| MIC-ej-objetos-infinitos | La lista de los naturales desde `n` es infinita; en orden normal se pueden tomar sus primeros elementos | listas infinitas | ejemplo | 2 | en Scheme, flujo `(cons n (delay …))` | en el texto | ML-7-ej5 [?], FRBA-M4c [?] | I 6.2 | p. 153–154 |
| MIC-ej-evaluacion-perezosa | Evaluación perezosa: orden normal que evalúa cada argumento una sola vez y comparte el resultado, explicada con pares ligados numerados; trazas con la lista de cuadrados y el acceso por posición | evaluación perezosa | ejemplo | 3 | puro; en Scheme, `delay`/`force` (se evalúa una vez) | en el texto | ML-7-ej11 [?] | I 6.2 | p. 154–159 |
| MIC-8.1 | Reducir tres expresiones en orden normal, aplicativo y perezoso; explicar las diferencias de resultado y de cantidad de reducciones | estrategias de reducción | pregunta | 2 | términos propios; respuestas como dato (forma normal o `no-termina`, y la cantidad de pasos) | sí, p. 234–236 | UA06-C1-E6 [?], FRSF-lambda-estrategias [?] | I 6.1 | p. 160 |

### Capítulo 9 — Functional Programming in Standard ML

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-ml-tipos-basicos | La sesión de ML: cada expresión responde con su valor y su tipo; booleanos, enteros y cadenas | tipos básicos | ejemplo | 1 | recuadro ML, no ejecutable | en el texto | — | I 1.2 | p. 160–161 |
| MIC-ej-ml-listas-y-tuplas | Listas homogéneas y tuplas, con sus tipos | listas y productos | ejemplo | 1 | recuadro ML | en el texto | — | I 4.1 | p. 161–163 |
| MIC-ej-ml-funciones | Expresiones de función (`fn x => …`) y tipos de función | tipos de función | ejemplo | 1 | recuadro ML | en el texto | — | I 1.5 | p. 163–164 |
| MIC-ej-ml-funciones-estandar | Funciones estándar de booleanos, números (con sobrecarga), cadenas y listas; caracteres y comparaciones | biblioteca | ejemplo | 1 | recuadro ML (versión de 1989) | en el texto | — | I 1.2 | p. 164–168 |
| MIC-ej-ml-definiciones | Definir funciones y valores, con tipos explícitos en los parámetros, y condicionales | definiciones | ejemplo | 1 | recuadro ML | en el texto | — | I 1.5 | p. 168–171 |
| MIC-ej-ml-recursion | Funciones recursivas en ML | recursión | ejemplo | 1 | recuadro ML | en el texto | — | I 1.8 | p. 171–172 |
| MIC-ej-ml-patrones | Selección en tuplas por patrones y definiciones por casos con varias cláusulas | coincidencia de patrones | ejemplo | 1 | recuadro ML | en el texto | — | I 3.1 | p. 172–174 |
| MIC-ej-ml-locales | Definiciones locales con `let … in … end` | definiciones locales | ejemplo | 1 | recuadro ML | en el texto | — | I 1.7 | p. 174 |
| MIC-ej-ml-polimorfismo | Abreviaturas de tipos, variables de tipo y funciones polimórficas (largo, `map`) cuyo tipo infiere el sistema | polimorfismo e inferencia | ejemplo | 2 | recuadro ML | en el texto | — | I 5.7 | p. 175–178 |
| MIC-ej-ml-tipos-nuevos | Tipos nuevos con `datatype`: enumeraciones y constructores con argumentos | tipos definidos por el usuario | ejemplo | 2 | recuadro ML; en Scheme, listas etiquetadas | en el texto | — | I 4.1 | p. 178–181 |
| MIC-ej-ml-arboles | Árboles binarios polimórficos como `datatype`, con agregar y recorrer | árboles en ML | ejemplo | 2 | recuadro ML | en el texto | — | I 4.3 | p. 181–183 |
| MIC-ej-lambda-en-ml | Las funciones del cálculo λ escritas en ML: la identidad y los selectores tipan, la autoaplicación no | la autoaplicación no tipa | ejemplo | 2 | recuadro ML: por qué Y no se escribe así en un lenguaje tipado | en el texto | — | I 6.7 | p. 183–184 |
| MIC-9.1 | Funciones simples: cubo, implicación prefija, el menor de tres enteros, unir dos cadenas en orden alfabético descendente y la más corta de dos cadenas | definir por casos | ejercicio | 1 | en Scheme, con `string<?`; datos propios | sí, p. 236 | UA-P02-E3 [?], L-99 P46 [?] | I 2.5 | p. 184–185 |
| MIC-9.2 | La suma de 1 a `n`, la suma de `m` a `n` y una cadena repetida `n` veces | recursión sobre naturales | ejercicio | 1 | en Scheme, `string-append` | sí, p. 236 | CA-ej-suma-entre [?], CS2500-S23-Lab6-6 [?] | I 1.8 | p. 185 |
| MIC-9.3.i-iii | Contar los negativos de una lista, contar las apariciones de una cadena y quedarse con los mayores que un valor | reducir y filtrar sin orden superior | ejercicio | 1 | puro | sí, p. 236 | TLS-occur [?], CA-7.6 [?] | I 3.4 | p. 185 |
| MIC-9.3.iv-v | Mezclar dos listas ordenadas de cadenas, y con eso una lista de listas ordenadas | mezclar | ejercicio | 2 | puro | sí, p. 236–237 | MIC-6.3.i, MIC-6.3.ii | I 3.6 | p. 185 |
| MIC-9.3.vi | Registros de existencias (artículo, cantidad, punto de pedido): listar los que están bajo el punto de pedido y actualizar con una lista de entradas en cualquier orden, con repetidos y faltantes | consultas y actualización | ejercicio | 2 | puro: devuelve la lista nueva; datos propios | sí, p. 237 | MIC-ej-secuencias-de-registros | I 8 | p. 185 |
| MIC-9.4 | Sobre cadenas: las `n` letras de la izquierda, las de la derecha, un tramo desde una posición, y la posición de la primera aparición de una cadena en otra | cadenas como listas | ejercicio | 2 | en Scheme, sobre `string->list` (sin `substring`, para practicar la recursión) | sí, p. 237–238 | L-99 P18 [?] | I 3.2 | p. 186 |
| MIC-9.5 | Las estaciones de una línea de tren como tipo enumerado; la estación siguiente hacia el este y hacia el oeste | tipos enumerados | ejercicio | 1 | en Scheme, la línea como lista de símbolos; datos propios (otra línea) | sí, p. 238 | — | I 4.1 | p. 186 |
| MIC-9.6 | Expresiones aritméticas como `datatype` (suma, resta, producto, cociente, número) y su evaluación | árboles de expresión | ejercicio | 2 | en Scheme, listas etiquetadas `(suma e1 e2)` | sí, p. 238 | HtDP2e-ej-347, ML-5-ej8 [?], MIC-7.3 | I 4.6 | p. 186–187 |

### Capítulo 10 — Functional Programming and LISP

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| MIC-ej-lisp-atomos-y-formas | Átomos, números y símbolos; las formas se evalúan en notación prefija | S-expresiones | ejemplo | 1 | Common LISP; en R5RS es igual salvo detalles | en el texto | — | I 1.4 | p. 188–189 |
| MIC-ej-lisp-logica-y-aritmetica | `t` y `nil` como verdadero y falso; operadores lógicos, aritméticos y comparaciones | datos simples | ejemplo | 1 | R5RS tiene `#t`/`#f` y `'()` distinto de falso | en el texto | — | I 1.2 | p. 189–191 |
| MIC-ej-lisp-lambda-y-defun | Funciones con `lambda` y definiciones globales con `defun` | procedimientos | ejemplo | 1 | `defun` es `define` | en el texto | — | I 1.5 | p. 191–193 |
| MIC-ej-lisp-cond | Condicionales con `cond` | condicionales | ejemplo | 1 | igual en R5RS, con `else` en lugar de `t` | en el texto | — | I 1.6 | p. 193–194 |
| MIC-ej-lisp-quote-y-listas | `quote`, construcción y selección de listas (`cons`, `car`, `cdr`, `list` y las abreviaturas `c…r`) | listas | ejemplo | 1 | igual en R5RS | en el texto | — | I 1.3 | p. 194–197 |
| MIC-ej-lisp-recursion | Funciones recursivas sobre números y listas | recursión | ejemplo | 1 | `null` es `null?` | en el texto | — | I 1.8 | p. 197 |
| MIC-ej-lisp-let | Definiciones locales con `let` | variables locales | ejemplo | 1 | igual en R5RS | en el texto | — | I 1.7 | p. 197–198 |
| MIC-ej-lisp-arboles | Árboles binarios ordenados como listas de tres, con agregar y recorrer | ABB | ejemplo | 1 | puro | en el texto | MIC-ej-agregar-en-arbol, MIC-ej-recorrer-arbol | I 4.3 | p. 198–199 |
| MIC-ej-ambito-dinamico | Ámbito dinámico frente a léxico: un ejemplo en el que una variable libre de una función toma el valor que tiene en quien la llama | ámbito léxico | ejemplo | 2 | Scheme tiene ámbito léxico: el ejemplo dinámico queda como contraejemplo no ejecutable | en el texto | L20-ej16 [?] | I 1.7 | p. 199–201 |
| MIC-ej-lisp-funcall | En Common LISP una función que llega como argumento se aplica con `funcall`; `mapcar` | funciones como argumentos | ejemplo | 1 | en Scheme se aplica directamente: nota sobre los dos espacios de nombres | en el texto | — | I 5.5 | p. 201–203 |
| MIC-ej-lisp-eval | Símbolos, cita y `eval`: un programa construye una expresión y la evalúa | `eval` | ejemplo | 2 | `eval` no se usa en la Parte I | en el texto | — | III | p. 203–204 |
| MIC-ej-lambda-en-lisp | Las funciones del cálculo λ en Common LISP necesitan `funcall` en cada aplicación | el cálculo λ en LISP | ejemplo | 1 | nota en 6.6 sobre por qué Scheme es más directo | en el texto | — | I 6.5 | p. 204–205 |
| MIC-ej-lambda-en-scheme | En Scheme las mismas funciones se escriben tal cual: identidad, autoaplicación, pares, booleanos y condicional | el cálculo λ en Scheme | ejemplo | 1 | R5RS, `lambda` currificadas | en el texto | ML-8-ej7 [?], FRSF-lambda-extra [?] | I 6.6 | p. 205–206 |
| MIC-10.1 | En LISP, las cuatro sumatorias y productos del capítulo 4 (suma, producto, suma de una función, suma con paso) | recursión sobre naturales | ejercicio | 1 | en Scheme, recursión directa; `funcall` sobra | sí, p. 238–239 | MIC-4.1, MIC-4.2, MIC-4.3, MIC-4.4 | I 1.8 | p. 206–207 |
| MIC-10.2 | En LISP, las siete funciones de sublistas del capítulo 6 | sublistas | ejercicio | 2 | puro | sí, p. 239–240 | MIC-6.2.i-iii, MIC-6.2.iv-vii | I 3.5 | p. 207 |
| MIC-10.3 | En LISP, mezclar dos listas ordenadas y una lista de listas ordenadas | mezclar | ejercicio | 2 | puro | sí, p. 240 | MIC-6.3.i, MIC-6.3.ii | I 3.6 | p. 207–208 |
| MIC-10.4 | En LISP, la hora del día del capítulo 7 (a segundos y vuelta, avanzar un segundo, ordenar transacciones) | registros | ejercicio | 1 | puro | sí, p. 240–241 | MIC-7.1.i, MIC-7.1.ii, MIC-7.1.iii | I 4.1 | p. 208 |
| MIC-10.5 | En LISP, comparar árboles, buscar un subárbol y recorrer de mayor a menor | árboles binarios | ejercicio | 2 | puro | sí, p. 241 | MIC-7.2.i, MIC-7.2.ii, MIC-7.2.iii | I 4.2 | p. 208–209 |

## 4. Enfoque didáctico

Michaelson enseña programación funcional **construyendo un lenguaje desde el cálculo λ**. El curso
hace el camino inverso: Scheme primero (semanas 1 a 5) y el cálculo λ al final (semana 6), como
MacLennan y como el programa de FRSF. Por eso el libro no da el orden del curso, pero sí da el
material más completo para la semana 6 y un modelo de traza para todo el curso.

### 4.1 Todo es una abreviatura de términos λ

Cada capa nueva (booleanos, naturales, recursión, tipos, listas, registros) se define como una
abreviatura y se justifica reduciendo. El condicional es un par al que se le aplica la condición,
así que `true` y `false` son los selectores del par: la codificación sale de una pregunta («¿qué
tiene que hacer el condicional?») y no se presenta ya hecha.

- **Frente a MacLennan (cap. 8):** MacLennan presenta las codificaciones como arquetipos con
  propiedades y prueba que se cumplen. Michaelson llega a ellas desde el uso y las verifica con
  trazas. El curso puede usar el camino de Michaelson para presentar (6.6) y el de MacLennan para
  los ejercicios de propiedades.
- **Frente a FRSF:** la cátedra deja las codificaciones como material extra, fuera de examen
  (`FRSF-lambda-extra`). El orden de Michaelson (par, selectores, condicional, booleanos, naturales)
  es una secuencia corta y completa para ese material.
- **Dos codificaciones de los naturales.** La de Michaelson (pares anidados) hace trivial el
  predecesor; la de Church (Felleisen y Flatt, MacLennan) hace trivial la suma y difícil el
  predecesor. Mostrar las dos en 6.6 enseña que una codificación se elige por las operaciones.

### 4.2 Trazas completas, con dos clases de paso

Cada ejemplo y cada respuesta muestran la evaluación paso a paso, y separan dos clases de paso: el
reemplazo de un nombre por su definición (`==`) y la reducción (`=>`). Es exactamente lo que FRSF
pide en el ejercicio 2c de los parciales (forma normal paso a paso, con la regla de cada paso).

- **Frente a Fixnum Days y *Concrete Abstractions*:** el modelo de sustitución de Concrete
  Abstractions dibuja árboles; Fixnum Days no traza. Michaelson da la traza lineal, que es la que
  el curso escribe en 2.6 y la que Verificar puede comprobar como lista de términos.
- **Uso:** las respuestas del libro son una fuente de trazas correctas para controlar las
  soluciones guiadas de 6.5 y 6.7, con términos propios.

### 4.3 La recursión se gana: definición, autoaplicación, Y, orden aplicativo

El cap. 4 repite la derivación de *The Little Schemer* (cap. 9) en notación λ: una definición que
se nombra a sí misma no termina de expandirse; la función se pasa a sí misma; la autoaplicación se
saca a una función general (`recursive`); y en orden aplicativo esa función no termina, lo que
obliga a demorar. La notación `rec` aparece recién al final, como premio.

- **Frente a *The Little Schemer*:** TLS deriva Y en Scheme con el largo de una lista y diálogo;
  Michaelson lo hace con la suma de naturales y trazas λ. El curso usa TLS para la intuición en
  Scheme y Michaelson para la versión en términos que reduce el proyecto I 9.
- **Frente a MacLennan:** MacLennan presenta Y como punto fijo de un funcional (8.12) y discute el
  orden aplicativo en el cap. 12. Michaelson junta las dos cosas en un capítulo y en ese orden.

### 4.4 Tipos como etiquetas, errores como valores

El cap. 5 agrega tipos a un cálculo sin tipos: cada objeto es un par (tipo, valor), cada operación
chequea las etiquetas y devuelve un objeto de error si no coinciden. Es la variante etiquetada de
4.1 y la forma pura de tratar errores que pide el proyecto I 10 («los errores como símbolos»).
Después compara el chequeo repetido con el chequeo en la frontera (contratos, 2.8) y el estático
con el dinámico (recuadro ML).

- **Frente a MacLennan (sumas de tipos, cap. 5):** MacLennan define la suma de tipos en abstracto;
  Michaelson la implementa y la usa para todos los tipos del lenguaje.

### 4.5 La misma función en tres notaciones

Los ejercicios del cap. 10 son los de los caps. 4, 6 y 7 escritos en LISP, y los del cap. 9 repiten
temas en ML. Es justo lo que piden los recuadros «La misma idea en Haskell / ML»: la definición
Scheme del curso al lado de su versión ML, con los mismos datos. Las secciones 9.22 y 9.25 dan dos
temas que Scheme no muestra: la inferencia de tipos polimórficos y por qué la autoaplicación no
tipa.

### 4.6 Evaluación: el condicional, la demora y la pereza desde el cálculo

El cap. 8 explica las estrategias con los mismos términos de los capítulos anteriores: el orden
aplicativo rompe el condicional codificado (por eso `if` es forma especial en Scheme), una función
de un argumento ficticio demora una evaluación (un *thunk*, la base de `delay`), y la evaluación
perezosa es orden normal más compartir el valor del argumento, ilustrada con pares ligados
numerados.

- **Frente a MacLennan (caps. 7 y 12):** MacLennan presenta las listas infinitas y `delay`/`force`
  como herramientas de programación; Michaelson las deriva de la estrategia de reducción. El curso
  necesita las dos: Michaelson para 6.1 y 6.2, MacLennan para 6.3.

### 4.7 Lo que no conviene tomar

- El orden del libro (cálculo λ primero): el curso necesita Scheme desde la semana 1.
- La notación sin paréntesis (`f x y`): FRSF exige `(M N)`; se muestra como abreviatura y se deshace.
- Las listas, registros y árboles con tipos chequeados en cada operación: en Scheme se escriben con
  las primitivas; la versión con tipos sirve una sola vez, en 4.1.
- Los datos del libro (nombres escoceses, comida, estaciones de Glasgow): se reemplazan.

### 4.8 Resumen: rasgo y lugar

| rasgo | lugar en el curso | se combina con |
|---|---|---|
| El condicional como par: `true` y `false` son selectores | Presentación de 6.6 | Arquetipos y propiedades de MacLennan 8 |
| Naturales como pares anidados frente a numerales de Church | Ejemplo comparativo de 6.6 | Felleisen y Flatt 4.5; `CS2500-S23-Lab8-14`–`17` |
| Trazas con `==` (expandir) y `=>` (reducir) | Notación de trazas en 2.6 y 6.5; formato 4d de Verificar | Ejercicio 2c de los parciales de FRSF |
| Recursión: definición, autoaplicación, Y, orden aplicativo | Secuencia de 6.7 | TLS cap. 9 en Scheme; Yv de Felleisen y Flatt |
| Tipos como etiquetas y errores como objetos | 4.1 (variantes); errores del proyecto I 10 | Sumas de tipos de MacLennan 5 |
| Chequeo en la frontera frente a chequeo repetido | 2.8 (contratos) | — |
| La misma función en λ, ML y LISP | Recuadros ML de 1.x–5.x | Capítulos 9 y 10 del libro |
| La autoaplicación no tipa | Recuadro ML de 6.7 | Felleisen y Flatt 17.1 (Ω con tipos recursivos) |
| El orden aplicativo rompe el condicional; demorar con una λ | 6.1 y 6.2 | MacLennan 12; SICP 1.5 en la Parte III |
| Pereza = orden normal + compartir | 6.2 | Flujos de MacLennan 7 en 6.3 |
| Respuestas completas de todos los ejercicios | Control de las soluciones guiadas de 6.4–6.7 | — |

## 5. Qué tomar

### Los mejores ítems, por capítulo del curso

- **Capítulo 2:** `MIC-ej-nombres-y-valores` y `MIC-ej-orden-de-ejecucion` como segunda voz de
  MacLennan en 2.1 y 2.2; `MIC-ej-definiciones-por-casos` y `MIC-9.1` en 2.5;
  `MIC-ej-chequeo-repetido` en 2.8.
- **Capítulo 3:** las funciones de sublistas (`MIC-6.2.i-iii`, `MIC-6.2.iv-vii`), mezclar
  (`MIC-6.3.i`), la cadena a número (`MIC-ej-cadena-a-numero`, acumulador en 3.7) y el acceso por
  posición (`MIC-ej-acceso-indexado`, que agrupa L-99 P03, P20 y P21).
- **Capítulo 4:** la hora del día (`MIC-7.1.i`, `MIC-7.1.ii`), los números con signo (`MIC-5.2.i`
  a `MIC-5.2.iii`) como variante etiquetada con una ambigüedad para nombrar, los árboles
  (`MIC-7.2.i`, `MIC-7.2.ii`) y la expresión infija (`MIC-7.3`).
- **Capítulo 5:** `MIC-ej-mapcar` (abstraer desde dos ejemplos), `MIC-ej-curry` y
  `MIC-ej-aplicacion-parcial`, `MIC-6.3.ii` con plegado.
- **Capítulo 6:** casi todo el material de los caps. 2 a 4 y 8: `MIC-2.2`, `MIC-2.5`, `MIC-2.6`
  (6.4–6.5), `MIC-ej-condicional` a `MIC-ej-naturales` y `MIC-3.1`–`MIC-3.4` (6.6), la secuencia de
  recursión `MIC-ej-recursion-por-definicion` a `MIC-ej-funcion-recursiva` y `MIC-4.2`, `MIC-4.5`,
  `MIC-4.6` (6.7), `MIC-ej-aplicativo-consistente`, `MIC-ej-demorar` y `MIC-8.1` (6.1–6.5).
- **Proyectos:** `MIC-ej-secuencias-de-registros` y `MIC-9.3.vi` para I 8; los términos de
  `MIC-2.2` y `MIC-8.1` como casos de prueba del reductor de I 9; `MIC-9.6` y los errores como
  objetos (`MIC-ej-errores`) para I 10.

### Cambios que este relevamiento sugiere en otros archivos

- [cursos-anteriores.md](../cursos-anteriores.md), tabla de 6.6: los ejemplos de booleanos de
  Michaelson cubren el hueco «solo los ejemplos de `FRSF-lambda-extra`».
- [parte-1.md](../parte-1.md), 6.6: mencionar las dos codificaciones de los naturales.

## 6. Cifras

### Filas por capítulo del libro

El libro tiene 36 ejercicios; 46 filas de ejercicio, porque siete se parten (`MIC-5.2`, `MIC-6.2`,
`MIC-6.3`, `MIC-7.1`, `MIC-7.2` y dos de `MIC-9.3`).

| Capítulo | Ejercicios del libro | Filas de ejercicio | Ejemplos | Filas | Parte I (1–6) | Proyectos | III | Fuera |
|---|---|---|---|---|---|---|---|---|
| 1. Introduction | 0 | 0 | 5 | 5 | 5 | 0 | 0 | 0 |
| 2. Lambda Calculus | 6 | 6 | 13 | 19 | 19 | 0 | 0 | 0 |
| 3. Conditions, Booleans and Integers | 4 | 4 | 6 | 10 | 10 | 0 | 0 | 0 |
| 4. Recursion and Arithmetic | 6 | 6 | 10 | 16 | 16 | 0 | 0 | 0 |
| 5. Types | 2 | 4 | 11 | 15 | 15 | 0 | 0 | 0 |
| 6. Lists and Strings | 3 | 5 | 18 | 23 | 23 | 0 | 0 | 0 |
| 7. Composite Values and Trees | 3 | 7 | 15 | 22 | 21 | 1 | 0 | 0 |
| 8. Evaluation | 1 | 1 | 8 | 9 | 9 | 0 | 0 | 0 |
| 9. Functional Programming in Standard ML | 6 | 8 | 12 | 20 | 19 | 1 | 0 | 0 |
| 10. Functional Programming and LISP | 5 | 5 | 13 | 18 | 17 | 0 | 1 | 0 |
| **Total** | **36** | **46** | **111** | **157** | **154** | **2** | **1** | **0** |

### Filas por sección del curso

| Capítulo del curso | Filas | Secciones |
|---|---|---|
| 1. Arranque rápido | 20 | 1.2: 3, 1.3: 2, 1.4: 2, 1.5: 3, 1.6: 1, 1.7: 4, 1.8: 5 |
| 2. Funciones y transparencia referencial | 8 | 2.1: 1, 2.2: 1, 2.3: 1, 2.5: 2, 2.8: 3 |
| 3. Secuencias, conjuntos y funciones finitas | 22 | 3.1: 5, 3.2: 3, 3.3: 3, 3.4: 2, 3.6: 8, 3.7: 1 |
| 4. Árboles y grafos | 35 | 4.1: 19, 4.2: 4, 4.3: 9, 4.5: 1, 4.6: 2 |
| 5. Funciones de orden superior | 8 | 5.1: 2, 5.2: 2, 5.3: 2, 5.5: 1, 5.6: 1 |
| 6. Evaluación diferida y cálculo lambda | 61 | 6.1: 1, 6.2: 3, 6.3: 1, 6.4: 9, 6.5: 13, 6.6: 17, 6.7: 17 |
| Proyecto I 8 (base de datos) | 2 | — |
| Parte III | 1 | `eval` (`MIC-ej-lisp-eval`) |
| **Total** | **157** | |

Las 12 filas de recuadro ML (`MIC-ej-ml-…`, `MIC-ej-lambda-en-ml`) cuentan en la sección donde va el
recuadro.

### Duplicados

89 de las 157 filas remiten a otro banco, a L-99, a FRSF o a otra fila de este banco; 42 tienen al
menos una equivalencia sin la marca `[?]`. Por fuente (una fila puede contar en varias): MacLennan,
47; *Concrete Abstractions*, 12; FRSF, 12; este mismo banco (los ejercicios repetidos de los caps. 9
y 10), 9; L-99, 8; *The Little Schemer*, 7; HtDP e Indiana, 10; MIT, 8; Berkeley, 7; cursos en
castellano, 8; TSPL4, 3; ejercicios resueltos, 1. Las fusiones más claras:

- todo el cálculo λ con MacLennan cap. 8 (`ML-8.1`, `ML-8-ej3`, `ML-8-ej7`, `ML-8-ej8`, `ML-8.11`,
  `ML-8.12`, `ML-8-ej11`, `ML-8.34`, `ML-8.40`) y con la guía 1 de FRSF (`FRSF-guia1-ej2`,
  `FRSF-guia1-ej6`);
- la autoaplicación como recursión con `TLS-9.125-9.144`, `TSPL-3.2-ej1`,
  `CA-ej-factorial-autoaplicado` y `L26-ej7`; Y con `TLS-Y` y `L26-ej9`;
- el condicional en orden aplicativo con `61A-H1.1`, `UA06-C1-E5`, `CS017-F18-HW2-6` y `CA-10.34`;
  las estrategias con `61A-MT1-2.P3`, `UA-P02-E4b` y `FRSF-lambda-estrategias`;
- el acceso por posición con L-99 P03, P20 y P21; el ABB con L-99 P57, `CA-8.6` y `CA-8.7`; la
  expresión infija con `TLS-value-infijo`.

### Motivos de "fuera"

Ninguna fila queda fuera. La única que sale de la Parte I es `MIC-ej-lisp-eval` (a la Parte III,
porque la Parte I no usa `eval`).
