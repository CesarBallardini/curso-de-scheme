# Banco de ejercicios: tutoriales de cálculo lambda (Rojas; Barendregt y Barendsen; Pierce; Maraist, Odersky y Wadler)

Relevamiento conjunto de cinco PDF sobre el cálculo lambda sin tipos, pensado sobre todo para el
capítulo 6 del curso (secciones 6.4 a 6.7, con 6.1 y 6.2 para el orden de evaluación y la
evaluación por necesidad) y para el proyecto del capítulo 9 (el reductor):

| Fuente | Prefijo | Qué se leyó | Copia local en `libros/` |
|---|---|---|---|
| Raúl Rojas, *A Tutorial Introduction to the Lambda Calculus* (FU Berlin, 1997/98; 9 págs.) | `ROJ-` | Todo | `rojas-lambda-calculus-tutorial/` |
| Henk Barendregt y Erik Barendsen, *Introduction to Lambda Calculus* (ed. revisada, 1998/2000; 53 págs.) | `BB-` | Los siete capítulos con sus 38 ejercicios | `barendregt-barendsen-lambda-calculus/` |
| Benjamin C. Pierce, *Types and Programming Languages* (MIT Press, 2002) | `TAPL-` | Caps. 1 a 6 (el 5 entero, ejemplos y 15 ejercicios; de los demás, lo que toca la Parte I); caps. 9 y 22 como enfoque de los recuadros Haskell/ML | `pierce-tapl/` |
| `programming in lambda calcuius.pdf`: escaneo de TAPL §5.2 (págs. impresas 58–68) | — (sus ítems son los `TAPL-5.2…`) | Todo; da las páginas impresas de §5.2 | `pierce-tapl-5-2-scan/` |
| John Maraist, Martin Odersky y Philip Wadler, «The Call-by-Need Lambda Calculus», *JFP* 8(3), 1998 (42 págs.) | `CBN-` | Todo; es un artículo de investigación, sin ejercicios | `maraist-odersky-wadler-call-by-need/` |

Las conversiones son copias locales de consulta, ignoradas por git (ver `libros/README.md`); su
`README.md` da los defectos de cada una. Los prefijos `ROJ-`, `BB-`, `CBN-` y `TAPL-` no los usa
ningún otro banco.

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide o se muestra, sin traducir ni
  citar. Los nombres de los términos de cada fuente (`tru`, `scc`, `K∗`, `Φ`) se conservan solo para
  identificar el ítem; el curso los nombra en castellano por el valor que devuelven (`verdadero`,
  `sucesor`, `predecesor`), y lo decide quien escriba la sección.
- **Notación.** El curso escribe los términos como la cátedra de FRSF
  ([utn-paradigmas-programa.md](../utn-paradigmas-programa.md),
  [cursos-anteriores.md](../cursos-anteriores.md), 2.9): abstracción `λx.M` sin paréntesis,
  aplicación siempre entre paréntesis y de dos términos `(M N)`, sustitución `[N/x]M`. En Scheme,
  las listas `(λ x M)` y `(M N)`. La sección 1.1 compara la notación de cada fuente, y la columna
  **adaptación** de cada fila dice qué cambia al pasar el ítem a esa notación y a R5RS.
- La columna **página** da el número de archivo de la conversión y la página: impresa en Rojas,
  Barendregt y Barendsen y el artículo (coinciden con la del PDF), y del PDF en *TAPL* (`07, pdf 64`),
  que salió del libro electrónico y no tiene las impresas; para §5.2 se agrega la impresa, tomada
  del escaneo (`p. 59`).
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos son `I 7` a
  `I 10`) y las notas de las Partes II–IV de [README.md](../README.md). Lo que es el reductor en sí
  (escribir en Scheme la sustitución, el paso β por estrategia, el grafo) va a `I 9`.

## 1. Las fuentes y su enfoque

| Fuente | Contenido | Ubicación principal |
|---|---|---|
| Rojas | Un recorrido rapidísimo: gramática, libres y ligadas, sustitución con renombre, numerales, sucesor, suma y producto, booleanos y conectivos, prueba de cero, predecesor con pares, comparaciones, Y y una suma recursiva; cierra con once «proyectos para el lector» | I 6.4–I 6.7 |
| Barendregt y Barendsen | El cálculo como teoría: términos y convenciones, variables libres y sustitución, la teoría λ (β, compatibilidad), combinadores, teorema del punto fijo, numerales de Church y de Barendregt, funciones recursivas λ-definibles, reducción, Church-Rosser, formas normales, grafo de reducción, estrategia por la izquierda, Θ de Turing; después tipos simples y polimorfismo (cap. 5), constantes y δ-reglas (cap. 6) y sistemas de reescritura (cap. 7) | I 6.4–I 6.7; I 5.5 y I 2.8 (recuadros de tipos); fuera |
| Pierce, cap. 5 | El cálculo sin tipos como núcleo de un lenguaje: sintaxis abstracta, alcance, β y cuatro estrategias sobre un mismo término; programar en él (currificación, booleanos, pares, numerales, listas como plegado, `fix`); por qué la evaluación por valor no reduce bajo λ; sustitución sin captura llegando desde dos intentos fallidos; reglas por valor | I 6.4–I 6.7, I 9 |
| Pierce, caps. 1–4 y 6 | Qué es un sistema de tipos y la tabla de seguridad (cap. 1); principios de inducción (cap. 2); un lenguaje de booleanos y naturales con reglas de evaluación paso a paso, formas normales, términos atascados, gran paso (cap. 3) y su evaluador en OCaml (cap. 4); términos sin nombres de De Bruijn (cap. 6) | I 2.8, I 6.1, I 6.5, I 6.8, I 10, I 9 |
| Maraist, Odersky y Wadler | El cálculo por necesidad: la pérdida de compartir al sustituir, `let` como nodo compartido de un grafo, las reglas I, V, C, A, G, un ejemplo reducido paso a paso, la equivalencia observacional con la evaluación por nombre y una semántica natural con montículo | I 6.2, I 6.1; III; fuera |

### 1.1 Notación de cada fuente frente a la del curso

| Concepto | Curso (FRSF) | Rojas | Barendregt y Barendsen | Pierce (*TAPL*) | Maraist, Odersky y Wadler |
|---|---|---|---|---|---|
| Abstracción | `λx.M` | `λx.E`; abrevia varias: `λsz.z` | `λx.M` (oficial `(λxM)`); abrevia `λxy.M` | `λx. t`, cada λ escrita | `λx.M` |
| Aplicación | `(M N)`, siempre con paréntesis | `E1E2`, a la izquierda, paréntesis opcionales | `MN` (oficial `(MN)`), a la izquierda | `t1 t2`, con espacio, a la izquierda | `M N` |
| Alcance del cuerpo | hasta el paréntesis que cierra | — | tan a la derecha como se pueda | tan a la derecha como se pueda | ídem |
| Sustitución | `[N/x]M` | `[N/x]M` (igual) | `M[x := N]` | `[x ↦ s]t` | `M[x := N]` |
| Reducción | `→β`; varios pasos y grafo | `=` entre pasos | `→β`, `→→β`, `=β`, `λ ⊢ M = N` | `→`, `→*` (por valor) | `→`, `→→`; `↦` para la estándar |
| Nombres de términos | — | `I`, `S` (sucesor), `T`, `F`, `Z`, `P`, `Y` | `I`, `K`, `K∗`, `S` (combinador), `ω`, `Ω`, `Y`, `Θ`, `c_n`, `⌜n⌝` | `id`, `tru`, `fls`, `test`, `scc`, `plus`, `times`, `prd`, `omega`, `fix` | `let x = M in N` |

Dos choques de nombres que el curso tiene que evitar: la `S` de Rojas es el sucesor y la de
Barendregt el combinador S; el `Y` de Rojas y de Barendregt es el de orden normal, y el `fix` de
Pierce es el de orden aplicativo (el Z de Plotkin), el único que termina en Scheme.

### 1.2 Lo que estas fuentes no cubren del plan

- Flujos y listas infinitas (6.3): ninguna. El artículo de Maraist, Odersky y Wadler explica por
  qué la evaluación por necesidad comparte, pero no programa con ella.
- Prueba por inducción sobre listas (6.8): ninguna; *TAPL* (2.4 y 3.3) da los principios de
  inducción y la inducción estructural sobre términos, y Barendregt y Barendsen prueban por
  inducción las propiedades de los numerales (2.16).
- La notación de la cátedra y sus seis reglas de sustitución: ninguna; la sustitución de Rojas
  es la más cercana.

## 2. Licencia

| Material | Aviso | Fuente | Consecuencia |
|---|---|---|---|
| Rojas | Ninguno en la copia | `00-tutorial.md` | Se trata como con derechos reservados: solo ideas, nada de texto ni de sus ejemplos tal cual |
| Barendregt y Barendsen | Ninguno en la copia (apuntes de curso) | `00-front-matter.md` | Ídem |
| Pierce, *TAPL* | «© 2002 Massachusetts Institute of Technology. All rights reserved» | Página de derechos | Ídem; los términos del curso llevan otros nombres y otros datos, y se acredita la fuente (`TAPL-5.2.4`) |
| Maraist, Odersky y Wadler | Preimpresión de los autores; el artículo publicado es de Cambridge University Press | Primera página | Ídem |
| Copias en `libros/` | — | `libros/README.md` | Copias personales, ignoradas por git; nunca se publican ni se enlazan desde el sitio |

Los términos clásicos (`λx.x`, `K`, `S`, `Y`, los numerales de Church) son de dominio común en la
literatura; lo que no se copia es la redacción, la secuencia de ejemplos ni los enunciados.

## 3. Inventario completo

Una fila por ítem, en el orden de cada fuente. Prefijos de `id`:

- `ROJ-<sección>-<nombre>`: un ejemplo trabajado de Rojas; `ROJ-P<n>`: el proyecto para el lector
  número n (sección 5).
- `BB-<N.M>`: una definición, ejemplo o teorema numerado de Barendregt y Barendsen que sirve como
  ejemplo (con los que lo siguen de cerca, que se nombran en la fila); `BB-<N>-<nombre>` para lo
  que no tiene número (cap. 1); `BB-ej-<N.M>`: el ejercicio N.M, partido en `i`, `ii` cuando sus
  partes van a lugares distintos.
- `TAPL-<N.M.K>`: el ejercicio N.M.K de *TAPL*; `TAPL-<N.M>-<nombre>`: un ejemplo de la sección
  N.M.
- `CBN-<sección>-<nombre>`: un ejemplo o una idea del artículo de Maraist, Odersky y Wadler.

Columnas: **tipo** es ejemplo (la fuente lo desarrolla), ejercicio (lo pide; «el lector puede
verificar» cuenta como ejercicio), predecir (decidir un valor o si termina), pregunta (explicar,
sin programar ni reducir) o demostración; **dif.** de 1 a 3 (en *TAPL*, ★ es 1, ★★ es 2, ★★★ y
★★★★ son 3); **adaptación** dice «puro» y lo que cambia al pasarlo al curso: la notación (ver
1.1), el orden de evaluación de Scheme y cómo se comprueba; **duplicado de** remite a los otros
bancos (`ML-…` en [maclennan.md](maclennan.md), `TLS-…` en [little-schemer.md](little-schemer.md),
`CA-…` en [concrete-abstractions.md](concrete-abstractions.md), `HtDP2e-…`, `C311-…`, `CS2500-…`
en [htdp-indiana.md](htdp-indiana.md), `61A-…` en [berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md),
`L…-ej…` en [mit-6001.md](mit-6001.md), `UA…`, `FRC-…`, `CHI-…` en
[cursos-en-castellano.md](cursos-en-castellano.md)), al material de FRSF citado en
[cursos-anteriores.md](../cursos-anteriores.md) (`FRSF-…`) y a las otras fuentes de este mismo
banco; `[?]` marca una equivalencia parcial. **ubicación** es una sección de la Parte I, un
proyecto, otra parte o `fuera: razón`.

En Scheme, los términos de Rojas, Barendregt y Pierce se escriben con `lambda` de un parámetro por
vez. Como Scheme evalúa por valor, todo lo que use un condicional codificado o `Y` necesita
demorar las ramas o expandir la autoaplicación (`(lambda (v) ((x x) v))`): las filas lo marcan
con **por valor**. Los numerales y booleanos se comprueban convirtiéndolos a número o a booleano de
Scheme (`((n (lambda (k) (+ k 1))) 0)`), como hace Pierce con `realnat`; las reducciones de
términos se comprueban como datos con el reductor del capítulo 9.

### 3.1 Rojas, *A Tutorial Introduction to the Lambda Calculus*

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| ROJ-1-gramatica | La gramática de las expresiones (nombre, función, aplicación) en BNF; los paréntesis son opcionales y la aplicación asocia a la izquierda; la identidad, una aplicación de ella y su resultado por sustitución; los nombres de los parámetros no importan | sintaxis | ejemplo | 1 | puro; notación: `E1E2E3` pasa a `((E1 E2) E3)`, la gramática del curso exige los paréntesis | ML-8-ej2, BB-2.1, TAPL-5.1-sintaxis, FRSF-guia1-ej1 [?], MIC-ej-expresiones-lambda | I 6.4 | 00, p. 1–2 |
| ROJ-1.1-libres-ligadas | Definición por casos de variable libre (tres casos) y ligada (dos casos); ejemplos de una abstracción con una libre y de dos abstracciones yuxtapuestas; una misma variable libre en una parte y ligada en otra | variables libres y ligadas | ejemplo | 1 | puro; notación: aplicación con paréntesis | ML-8-ej1, BB-2.4, TAPL-5.1-alcance, HtDP2e-ej-514, C311-a2-9, C311-a2-10, FRSF-guia1-ej2, MIC-ej-libres-y-ligadas | I 6.4 | 00, p. 2–3 |
| ROJ-1.2-sustitucion | La identidad aplicada a sí misma, renombrando para ver que las dos `x` son distintas; una sustitución que captura una variable libre y su corrección renombrando la ligada; otra con una abstracción interna sobre la misma variable, que la sustitución no toca | sustitución sin captura | ejemplo | 2 | puro; notación `[N/x]M` igual a la del curso; el renombre se hace explícito como en las reglas de FRSF | ML-8-ej3, ML-9.2, BB-2.4, TAPL-5.3-sustitucion, FRSF-lambda-sust, CA-ej-sustitucion-de-libres, MIC-ej-conversion-alfa, FRSF-guia1-ej5 | I 6.4 | 00, p. 3–4 |
| ROJ-2-numerales | Cero, uno, dos y tres como funciones de dos parámetros (`s` y `z`), y la abreviatura de varios parámetros | numerales de Church | ejemplo | 1 | puro; notación: `λsz.z` pasa a `λs.λz.z`; Scheme: `(lambda (s) (lambda (z) z))` | ML-8.9, BB-2.14, TAPL-5.2-numerales, 61A-H4.X2, CS2500-S23-Lab8-14 | I 6.6 | 00, p. 4 |
| ROJ-2-sucesor | El sucesor como término de tres parámetros; el sucesor de cero reducido paso a paso hasta uno, y el de uno hasta dos | numerales de Church | ejemplo | 2 | puro; notación: abreviaturas y yuxtaposición; Scheme: se comprueba convirtiendo a número | TAPL-5.2-numerales, BB-3.14, CS2500-S23-Lab8-16 | I 6.6 | 00, p. 5 |
| ROJ-2.1-suma | Sumar 2 y 3 aplicando dos veces el sucesor a 3 (el numeral como «repetidor»); queda para el lector reducir hasta 5 | numerales de Church | ejercicio | 2 | puro; datos propios; Scheme: convertir el resultado a número | ML-8.9, ML-8.31, BB-2.14, TAPL-5.2-numerales, 61A-H4.X2 | I 6.6 | 00, p. 5 |
| ROJ-2.2-producto | El producto como composición de numerales; 2 por 2 reduce a un término intermedio y el lector sigue hasta 4 | numerales de Church | ejercicio | 2 | puro; ídem | BB-2.14, TAPL-5.2.3 [?], 61A-H4.X2 | I 6.6 | 00, p. 5 |
| ROJ-3-booleanos | Verdadero y falso como funciones que eligen el primero o el segundo de dos argumentos | booleanos de Church | ejemplo | 1 | puro; los nombres `T` y `F` del original no son los del curso | ML-8-ej7, BB-3.1, TAPL-5.2-booleanos, FRSF-lambda-extra, MIC-ej-seleccionar-primero, MIC-ej-seleccionar-segundo | I 6.6 | 00, p. 6 |
| ROJ-3.1-conectivos | Conjunción, disyunción y negación como términos (cada una en versión expandida y abreviada); la negación de verdadero reducida hasta falso | booleanos de Church | ejemplo | 1 | puro; Scheme: el resultado se convierte con `((b #t) #f)` | ML-8-ej7, ML-8.11, TAPL-5.2.1, FRSF-lambda-extra, MIC-ej-not, MIC-ej-and, MIC-ej-or | I 6.6 | 00, p. 6 |
| ROJ-3.2-es-cero | La prueba de cero: aplicar el numeral a una función que siempre da falso y a la negación de falso; por qué da verdadero con cero y falso con cualquier otro (falso aplicado a algo es la identidad) | numerales y booleanos | ejemplo | 2 | puro; usa `F` como «función constante identidad», un truco distinto del de Pierce | ML-8.30, TAPL-5.2-iszro, BB-3.3 [?] | I 6.6 | 00, p. 6–7 |
| ROJ-3.3-predecesor | Pares como términos que esperan un selector; una función que lleva el par (n, n−1) a (n+1, n); el predecesor la aplica n veces al par (0, 0) y se queda con el segundo; el predecesor de cero es cero | pares, predecesor | ejemplo | 3 | puro; el original tiene una errata en el par inicial y un paréntesis de más en el predecesor; se reescribe con datos propios | ML-8-ej8, ML-8.29, TAPL-5.2-prd, BB-3.14, BB-ej-3.4, MIC-ej-hacer-par | I 6.6 | 00, p. 7 |
| ROJ-3.4-comparar | «Mayor o igual» como «el predecesor aplicado x veces a y da cero»; la igualdad como conjunción de las dos comparaciones; se anuncian mayor, menor y distinto | comparaciones | ejemplo | 2 | puro; datos propios | ML-8.39, ML-8.46, TAPL-5.2.7 | I 6.6 | 00, p. 7–8 |
| ROJ-4-Y | El combinador Y y la ecuación YR = R(YR), obtenida reduciendo dos veces | combinador Y | ejemplo | 3 | **por valor**: en Scheme, `(Y R)` no termina; el curso muestra Y en notación λ y usa en Scheme la versión con expansión η (Z) | ML-8-ej11, TLS-Y, BB-2.12, TAPL-5.2-fix, L26-ej9, MIC-ej-funcion-recursiva | I 6.7 | 00, p. 8 |
| ROJ-4-suma-hasta-n | La suma de 0 a n definida con Y, la prueba de cero, el sucesor y el predecesor; la llamada con 3 se desenrolla hasta sumar 3, 2, 1 y 0 | recursión con Y | ejemplo | 3 | **por valor**: además del Z, las dos ramas del condicional codificado se demoran con `(lambda () …)`; se comprueba convirtiendo a número | ML-8.26, TAPL-5.2-fix, L26-ej11 [?], BB-3.11 [?], MIC-4.1 | I 6.7 | 00, p. 8 |
| ROJ-P1 | Definir «menor que» y «mayor que» entre dos numerales | comparaciones | ejercicio | 2 | puro; Scheme: el resultado se convierte a booleano | ML-8.40, ROJ-3.4-comparar, MIC-4.5 | I 6.6 | 00, p. 9 |
| ROJ-P2 | Definir los enteros positivos y negativos como pares de naturales | codificar datos | ejercicio | 3 | puro | ML-8.48 [?] | I 6.6 | 00, p. 9 |
| ROJ-P3 | Sumar y restar enteros representados así | codificar datos | ejercicio | 3 | puro | ML-8.48 [?] | I 6.6 | 00, p. 9 |
| ROJ-P4 | Definir recursivamente la división de naturales positivos | recursión con Y | ejercicio | 3 | **por valor**; puro | ML-8.38, ML-8.43, ML-8.45, MIC-ej-division | I 6.6 | 00, p. 9 |
| ROJ-P5 | Definir recursivamente el factorial | recursión con Y | ejercicio | 2 | **por valor**; puro | BB-ej-3.1ii, TAPL-5.2-fix, TAPL-5.2.9, 61A-H2.X, L26-ej8 | I 6.7 | 00, p. 9 |
| ROJ-P6 | Definir los racionales como pares de enteros | codificar datos | ejercicio | 3 | puro | — | I 6.6 | 00, p. 9 |
| ROJ-P7 | Sumar, restar, multiplicar y dividir racionales | codificar datos | ejercicio | 3 | puro | — | I 6.6 | 00, p. 9 |
| ROJ-P8 | Definir una estructura de datos que represente una lista de números | listas codificadas | ejercicio | 2 | puro | ML-8-ej9, TAPL-5.2.8 | I 6.6 | 00, p. 9 |
| ROJ-P9 | El primer elemento de esa lista | listas codificadas | ejercicio | 1 | puro | ML-8.21, TAPL-5.2.8 | I 6.6 | 00, p. 9 |
| ROJ-P10 | Contar recursivamente los elementos de una lista | recursión con Y | ejercicio | 2 | **por valor**; puro | TAPL-5.2.11 [?] | I 6.7 | 00, p. 9 |
| ROJ-P11 | ¿Se puede simular una máquina de Turing con el cálculo lambda? | computabilidad | pregunta | 3 | — | ML-9-ej2 [?] | fuera: computabilidad, más allá de la unidad | 00, p. 9 |

### 3.2 Barendregt y Barendsen, *Introduction to Lambda Calculus*

En la notación del libro, `M[x := N]` es el `[N/x]M` del curso, `MN` es `(M N)` y `λ ⊢ M = N`
dice que la igualdad se prueba en la teoría. Los combinadores (`I`, `K`, `K∗`, `S`, `B`, `Y`) y
los numerales van en negrita en el original.

#### Capítulo 1 — Introduction

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-1-reduccion | Una expresión aritmética reducida por tres caminos distintos (uno de ellos con varios pasos a la vez) que llegan a la misma forma normal; lo mismo con una expresión simbólica de listas; la propiedad de Church-Rosser presentada sin teoría | orden de evaluación, forma normal | ejemplo | 1 | puro; datos propios; en Scheme, una traza del modelo de sustitución por cada orden | ML-12-ej1 [?], FRC-U4-b [?] | I 2.2 | 01, p. 6 |
| BB-1-beta | Aplicación y abstracción; una función aritmética aplicada a 3 por β; variables libres y ligadas comparadas con la variable de una integral; los términos que difieren en el nombre de la ligada se identifican | regla β, variables ligadas | ejemplo | 1 | puro; notación: `(λx.M)N = M[x := N]` pasa a `(λx.M N) = [N/x]M` | ML-8-ej1, ML-8-ej3, ROJ-1-gramatica, TAPL-5.1-beta, FRSF-lambda-regla-beta | I 6.4 | 01, p. 7 |
| BB-1-currificacion | Funciones de varios argumentos por aplicación iterada (Schönfinkel y Curry); por qué la aplicación asocia a la izquierda y la abstracción a la derecha | currificación | ejemplo | 1 | puro; notación: el curso no abrevia `λxy.` ni omite los paréntesis de la aplicación | ML-8-ej5, TAPL-5.2-currificacion | I 6.4 | 01, p. 8 |

#### Capítulo 2 — Conversion

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-2.1 | Definición inductiva de los términos sobre un conjunto infinito de variables, en notación de conjuntos y en BNF, con cinco ejemplos en la sintaxis oficial (todo entre paréntesis) | sintaxis | ejemplo | 1 | puro; notación: la oficial del libro escribe `(λxM)` sin punto; el curso, `λx.M` | ML-8-ej2, ROJ-1-gramatica, TAPL-5.3-terminos, FRSF-guia1-ej1 [?] | I 6.4 | 02, p. 9 |
| BB-2.3 | Convenciones: variables y metavariables, `≡` como identidad salvo renombre, paréntesis externos omitidos, aplicación a la izquierda, abstracciones múltiples; los cinco ejemplos de 2.2 reescritos en la sintaxis simplificada | sintaxis, convenciones | ejemplo | 1 | puro; notación: es la conversión inversa a la que hace el curso, que conserva los paréntesis de la aplicación | ML-8-ej2, ML-8.4, TAPL-5.1-sintaxis | I 6.4 | 02, p. 9–10 |
| BB-2.4 | Variables libres por inducción; términos cerrados (combinadores); sustitución definida por casos, con la convención de variables (2.6) que evita la captura sin decirlo; un ejemplo con una libre y dos ligadas (2.5) | variables libres, sustitución | ejemplo | 2 | puro; notación: `M[x := N]` pasa a `[N/x]M`; el curso hace explícito el renombre que el libro esconde en la convención (las seis reglas de FRSF) | ML-8-ej1, ML-8-ej3, ROJ-1.1-libres-ligadas, ROJ-1.2-sustitucion, TAPL-5.3-terminos, TAPL-5.3-sustitucion, C311-a2-11, FRSF-lambda-sust | I 6.4 | 02, p. 10–11 |
| BB-2.7 | La teoría λ: el axioma β, las reglas de igualdad y de compatibilidad (incluida ξ, bajo λ); reemplazar un subtérmino por otro igual dentro de un término | regla β, conversión | ejemplo | 2 | puro; notación: `λ ⊢ M = N` | ML-9.3 [?], TAPL-5.1-beta | I 6.5 | 02, p. 11 |
| BB-2.8 | El axioma α como alternativa a identificar términos; la representación sin nombres de De Bruijn como forma de implementarlo | renombre α | ejemplo | 2 | puro | ML-8-ej3, TAPL-6-de-bruijn, C311-F15-a2-D2, HtDP2e-ej-517 | I 6.4 | 02, p. 11 |
| BB-2.10 | Los combinadores I, K, K∗ y S con sus ecuaciones (lema 2.9: abstracciones múltiples aplicadas); resolver una ecuación simple buscando un término (2.11) | combinadores | ejemplo | 1 | puro; notación: el combinador `S` no es el sucesor de Rojas | ML-8-ej7 [?] | I 6.6 | 02, p. 11–12 |
| BB-2.12 | El teorema del punto fijo con su prueba de una línea (W aplicado a sí mismo) y el combinador Y; resolver ecuaciones recursivas con Y (2.13) | punto fijo, combinador Y | ejemplo | 3 | **por valor**: el Y del libro no termina en Scheme; la prueba se muestra en notación λ | ML-8-ej11, TLS-Y, ROJ-4-Y, TAPL-5.2-fix, L26-ej9 | I 6.7 | 02, p. 12 |
| BB-2.14 | Iterar una función n veces; los numerales de Church; los términos de Rosser para la suma, el producto y la potencia (2.15) y las dos propiedades de la iteración probadas por inducción (2.16) | numerales de Church | ejemplo | 2 | puro; notación: `c_n` y `F^n(M)` | ML-8.9, ML-8-ej12, ROJ-2-numerales, TAPL-5.2-numerales, 61A-H4.X2, C311-a3-6 | I 6.6 | 02, p. 13–14 |

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-ej-2.1 | Pasar un término de la sintaxis simplificada a la oficial y otro de la oficial a la simplificada | sintaxis | ejercicio | 1 | puro; notación: en el curso, pasar de la notación con abreviaturas a la de FRSF y a listas de Scheme; términos propios | ML-8.4, BB-2.3, FRSF-guia1-ej1 [?] | I 6.4 | 02, p. 14 |
| BB-ej-2.2 | Probar el lema de sustitución (dos sustituciones sucesivas conmutan de cierta forma) | sustitución | demostración | 3 | — | — | fuera: demostración formal sobre la sustitución | 02, p. 14 |
| BB-ej-2.3 | Probar que la igualdad se conserva al sustituir en los dos lados, y al sustituir términos iguales | conversión | demostración | 3 | — | — | fuera: demostración formal sobre la teoría | 02, p. 14 |
| BB-ej-2.4 | Probar que los términos de Rosser calculan la suma y el producto de numerales de Church | numerales de Church | demostración | 3 | puro; el curso pide la prueba por inducción sobre m y Verificar la comprueba para varios n y m convirtiendo a número | ML-8.32 [?], TAPL-5.2-numerales | I 6.8 | 02, p. 14 |
| BB-ej-2.5 | Simplificar el combinador B (composición) aplicado a tres términos | reducción | ejercicio | 1 | puro; notación: aplicaciones con paréntesis | ML-8.8 [?] | I 6.5 | 02, p. 14 |
| BB-ej-2.6 | Simplificar tres términos: uno con una permutación de argumentos, otro cuyo argumento descartado no tiene forma normal, y una cadena de S y K | reducción, estrategias | ejercicio | 2 | puro; el segundo término no termina por valor (pregunta de 6.5 sobre estrategias); términos propios | ML-8.7, FRSF-guia1-ej6, BB-4.22 | I 6.5 | 02, p. 14 |
| BB-ej-2.7 | Mostrar que K aplicado a I es K∗ y que S K K es I | combinadores, reducción | ejercicio | 1 | puro; en el curso, reducir paso a paso y comparar salvo renombre | ML-8.8 [?] | I 6.5 | 02, p. 14 |
| BB-ej-2.8 | Escribir combinadores que cumplan dos ecuaciones dadas (reordenan y repiten sus argumentos) | combinadores | ejercicio | 1 | puro; ecuaciones propias; Verificar reduce la aplicación a variables nuevas | — | I 6.5 | 02, p. 14–15 |
| BB-ej-2.9 | Hallar términos cerrados que cumplan dos ecuaciones simples con I | combinadores | ejercicio | 1 | puro; ídem | — | I 6.5 | 02, p. 15 |
| BB-ej-2.10 | Hallar términos que cumplan ecuaciones recursivas: uno que «come» argumentos, otro que se pasa a sí mismo, otro con K e I | punto fijo | ejercicio | 2 | **por valor** si se ejecuta en Scheme; en notación λ, con Y o Θ | BB-2.12, ML-8.27 [?] | I 6.7 | 02, p. 15 |
| BB-ej-2.11 | Para cualquier contexto C, hallar F con F x = C[F, x] (el punto fijo general) y volver a resolver los tres ejercicios anteriores | punto fijo | ejercicio | 3 | puro | BB-2.12 | I 6.7 | 02, p. 15 |
| BB-ej-2.12 | Términos incompatibles: agregar su igualdad como axioma prueba todo; mostrarlo para I y K y para K y S | consistencia | demostración | 3 | — | — | fuera: teoría de la consistencia | 02, p. 15 |
| BB-ej-2.13 | Escribir en BNF la gramática que genera los términos exactamente como los escribe la convención 2.3 | sintaxis | ejercicio | 2 | puro; en el curso, la gramática de la notación de FRSF, base del analizador del proyecto | FRSF-guia1-ej1 [?], ROJ-1-gramatica | I 9 | 02, p. 15 |

#### Capítulo 3 — The Power of Lambda

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-3.1 | Verdadero como K, falso como K∗, el condicional como aplicación del booleano; el par como abstracción que espera un booleano (3.2) | booleanos y pares | ejemplo | 1 | **por valor**: el condicional codificado evalúa las dos ramas en Scheme | ML-8-ej7, ML-8-ej8, ROJ-3-booleanos, TAPL-5.2-booleanos, TAPL-5.2-pares, 61A-L4.6c | I 6.6 | 03, p. 17 |
| BB-3.3 | Los numerales de Barendregt hechos con pares (cero es I, el siguiente es el par de falso y el anterior) con sucesor, predecesor y prueba de cero de una línea cada uno (3.4) | numerales con pares | ejemplo | 2 | puro; una segunda codificación para comparar con la de Church | ML-8-ej12 [?], ML-8.29 [?], MIC-ej-naturales | I 6.6 | 03, p. 17–18 |
| BB-3.5 | Funciones λ-definibles; las funciones recursivas (iniciales, composición, recursión primitiva, minimización) y la prueba de que todas son λ-definibles (3.6–3.10, 3.12, 3.13) | computabilidad | ejemplo | 3 | — | ML-9-ej2 [?] | fuera: teoría de la computabilidad | 03, p. 18–21 |
| BB-3.11 | La recursión primitiva escrita como ecuación con un condicional sobre cero y resuelta con el teorema del punto fijo | recursión con punto fijo | ejemplo | 3 | **por valor**: las ramas se demoran; es el esquema que el curso usa para el factorial | ML-8-ej11, ROJ-4-suma-hasta-n [?], TAPL-5.2-fix | I 6.7 | 03, p. 20 |
| BB-3.14 | Sucesor, predecesor y prueba de cero sobre numerales de Church (el predecesor de J. Velmans, sin pares) | numerales de Church | ejemplo | 3 | puro; se comprueba convirtiendo a número | ROJ-2-sucesor, ROJ-3.3-predecesor, TAPL-5.2-prd, CS2500-S23-Lab8-16 | I 6.6 | 03, p. 21 |
| BB-3.15 | Traductores entre los numerales de Barendregt y los de Church, en los dos sentidos | numerales | ejemplo | 3 | puro | TAPL-5.2.10 [?] | I 6.6 | 03, p. 21 |
| BB-3.17 | El teorema del punto fijo múltiple, construido con un par; un ejemplo de dos ecuaciones mutuamente recursivas (3.18) | recursión mutua | ejemplo | 3 | **por valor** | ML-8.27 | I 6.7 | 03, p. 21–22 |

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-ej-3.1i | Hallar un término para el producto de numerales de Barendregt | numerales con pares | ejercicio | 2 | **por valor**; puro | ROJ-2.2-producto [?], TAPL-5.2.3 [?] | I 6.6 | 03, p. 22 |
| BB-ej-3.1ii | Hallar un término para el factorial de numerales de Barendregt | recursión con punto fijo | ejercicio | 3 | **por valor**; puro | ROJ-P5, TAPL-5.2.9, 61A-H2.X, L26-ej8 | I 6.7 | 03, p. 22 |
| BB-ej-3.2 | λ-definir la función de Ackermann | recursión con punto fijo | ejercicio | 3 | **por valor**; puro; Verificar solo con argumentos chicos | TLS-A, C311-a2-13 [?] | I 6.1 | 03, p. 22 |
| BB-ej-3.3 | Construir una sucesión de términos definida por recurrencia (cada uno aplica el anterior de dos lugares atrás) | recursión con punto fijo | ejercicio | 3 | puro | — | I 6.7 | 03, p. 22 |
| BB-ej-3.4 | Verificar que el predecesor de Church del teorema 3.14 calcula el predecesor | numerales de Church | ejercicio | 2 | puro; se reduce con un numeral chico y se convierte a número | ROJ-3.3-predecesor, TAPL-5.2-prd | I 6.6 | 03, p. 22 |

#### Capítulo 4 — Reduction

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-4.2 | Las relaciones de un paso β, de varios pasos y de convertibilidad, definidas inductivamente, con su lectura en palabras | reducción β | ejemplo | 2 | puro; notación: `→β`, `→→β`, `=β` | ML-8-ej4, TAPL-5.1-beta | I 6.5 | 04, p. 23–24 |
| BB-4.3 | ω y Ω (Ω reduce a sí mismo); K I Ω reduce a I por un camino y no termina por otro; K I Ω es convertible con I I (4.4), dibujado como dos caminos que se juntan | formas normales, no terminación | ejemplo | 2 | puro; en Scheme, `((K I) Ω)` no termina: se muestra como dato con el reductor | ML-8-ej4, TAPL-5.2-omega, L26-ej1, FRSF-lambda-estrategias, TLS-eternity [?], HtDP2e-ej-284, MIC-ej-autoaplicacion | I 6.5 | 04, p. 24 |
| BB-4.6 | Redex y contracto; forma normal; tener forma normal (4.7: una autoaplicación aplicada a una variable); una forma normal solo se reduce a sí misma (4.8) | redex, forma normal | ejemplo | 1 | puro; notación: el curso marca los redex como subtérminos, como en FRSF | ML-8-ej4, FRSF-guia1-ej4, MIC-ej-forma-normal | I 6.5 | 04, p. 24–25 |
| BB-4.9 | El teorema de Church-Rosser enunciado con su diagrama; consecuencias: términos convertibles tienen un reducto común, la forma normal es única, el cálculo es consistente y Ω no tiene forma normal (4.10–4.12) | Church-Rosser | ejemplo | 2 | puro; sin demostración, como pide el plan | ML-9-ej1, MIC-ej-church-rosser | I 6.5 | 04, p. 25–26 |
| BB-4.13 | La demostración de Church-Rosser con términos subrayados y el lema de la franja (4.13–4.19) | Church-Rosser | demostración | 3 | — | ML-9.4, ML-9.7 | fuera: demostración de Church-Rosser | 04, p. 26–29 |
| BB-4.20 | El grafo de reducción de un término (todos sus reductos, con una flecha por paso β) y el de una identidad aplicada a otra aplicada a una variable (4.21) | grafo de reducción | ejemplo | 2 | puro; en el curso, Mermaid con los términos en KaTeX; la conversión perdió el dibujo | — | I 6.5 | 04, p. 29–30 |
| BB-4.22 | El teorema de normalización: contraer siempre el redex de más a la izquierda encuentra la forma normal si existe; K Ω I no la tiene (4.23); la estrategia ansiosa de Lisp no normaliza (dos caminos de K I Ω) | estrategias | ejemplo | 2 | puro; es la comparación de órdenes que 6.1 hace con Scheme | ML-12-ej1, TAPL-5.1-estrategias, FRSF-lambda-estrategias, L26-ej1, MIC-ej-orden-normal | I 6.1 | 04, p. 30 |
| BB-4.24 | El combinador Θ de Turing, que reduce (no solo convierte) a F(ΘF); una ecuación resuelta con Θ (4.26) y el punto fijo múltiple que reduce (4.27) | punto fijo | ejemplo | 3 | **por valor**: Θ tampoco termina en Scheme sin expansión η | BB-2.12, TAPL-5.2-fix | I 6.7 | 04, p. 31 |

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-ej-4.1 | Mostrar que todo término se obtiene reduciendo una forma normal aplicada a I | formas normales | demostración | 3 | — | — | fuera: teoría de la reducción | 04, p. 31 |
| BB-ej-4.2 | Construir cuatro términos cuyos grafos de reducción tengan formas dadas | grafo de reducción | ejercicio | 2 | puro; la conversión perdió los dibujos (ver el PDF); el curso da formas propias (un ciclo, un rombo, una cadena, un lazo) | BB-4.20 | I 6.5 | 04, p. 31 |
| BB-ej-4.3 | Mostrar que ningún término extrae la función de una aplicación cualquiera | expresividad | demostración | 3 | — | — | fuera: teoría (usa Church-Rosser) | 04, p. 32 |
| BB-ej-4.4 | El grafo de un término autoaplicado contiene cubos de toda dimensión | grafo de reducción | demostración | 3 | — | — | fuera: teoría de los grafos de reducción | 04, p. 32 |
| BB-ej-4.5 | (Visser) Hay un único redex con cierto grafo, y ningún término tiene otro grafo dado | grafo de reducción | demostración | 3 | — | — | fuera: teoría de los grafos de reducción | 04, p. 32 |
| BB-ej-4.6 | (Böhm) Examinar los grafos de reducción de tres términos autoaplicados | grafo de reducción | ejercicio | 3 | puro; con el reductor: generar el grafo con un tope de pasos | BB-4.20 | I 9 | 04, p. 32 |
| BB-ej-4.7 | (Klop) Agregar dos constantes y una regla que compara argumentos rompe Church-Rosser | Church-Rosser | demostración | 3 | — | — | fuera: teoría de la reescritura | 04, p. 32 |
| BB-ej-4.8 | Mostrar que un término autoaplicado dado no tiene forma normal | no terminación | predecir | 2 | puro; respuesta `no-termina`, justificada con la reducción por la izquierda | BB-4.22, ML-8-ej4 | I 6.5 | 04, p. 32 |
| BB-ej-4.9 | Mostrar que dos pares de términos sin forma normal no son convertibles | Church-Rosser | demostración | 3 | — | — | fuera: teoría (argumento con Church-Rosser) | 04, p. 32 |
| BB-ej-4.10 | Dibujar el grafo de reducción de seis términos (autoaplicaciones con dos y tres copias, identidades intercaladas, una identidad de identidades) | grafo de reducción | ejercicio | 2 | puro; es el ejercicio de grafo que pide la Unidad 6 de FRSF; en el curso, la lista de aristas como dato, con términos propios | BB-4.20 | I 6.5 | 04, p. 32 |
| BB-ej-4.11 | Escribir un término cortísimo cuya forma normal sea astronómicamente larga | numerales de Church | ejercicio | 2 | puro; se resuelve con la potencia de Rosser; Verificar mide el largo del término escrito, no reduce | BB-2.14, TAPL-5.2.4 | I 6.6 | 04, p. 32 |

#### Capítulo 5 — Type Assignment

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-5.1 | Los tipos simples (variables de tipo y flechas, que asocian a la derecha), los enunciados `M : σ`, las bases y las reglas de derivación (eliminación e introducción de la flecha) | tipos simples | ejemplo | 2 | recuadro Haskell/ML: el tipo de una función como su firma; notación: `Γ ⊢ M : σ` | ML-8-ej6, TAPL-1.1-tipos | I 2.8 | 05, p. 33–35 |
| BB-5.5 | Derivaciones de tipos para el numeral 2 de Church y para otros dos términos | tipos simples | ejemplo | 2 | recuadro Haskell/ML: `:t` en Haskell muestra el mismo tipo | — | I 2.8 | 05, p. 36 |
| BB-5.7 | Lemas de base, de generación y de sustitución; la reducción conserva el tipo y la expansión no (5.7–5.12) | metateoría de tipos | demostración | 3 | — | — | fuera: metateoría de tipos | 05, p. 36–38 |
| BB-5.13 | Tipar es decidible y todo término tipable tiene un esquema de tipo principal (el algoritmo de Curry, Hindley y Milner, sin detalle) | inferencia de tipos | ejemplo | 2 | recuadro Haskell/ML: de dónde sale el tipo que el intérprete infiere | TAPL-1.1-tipos [?] | I 5.6 | 05, p. 38–39 |
| BB-5.15 | Polimorfismo de segundo orden (λ2): el tipo `∀α.α→α` de la identidad y el tipo de los numerales de Church (5.15–5.18) | polimorfismo | ejemplo | 3 | — | — | fuera: polimorfismo de segundo orden (System F) | 05, p. 39 |

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-ej-5.1 | Derivar los tipos de S K y de K I, mostrar que S K no tiene cierto tipo, y hallar su reducto común con su tipo más general | inferencia de tipos | ejercicio | 2 | recuadro Haskell/ML; en el curso, como pregunta: qué tipo infiere Haskell para cada término | — | I 5.5 | 05, p. 40 |
| BB-ej-5.2 | Mostrar que la autoaplicación y un término que la contiene no tienen tipo | tipos y autoaplicación | ejercicio | 2 | recuadro Haskell/ML: por qué Y no se escribe en Haskell o ML sin recursión con nombre | ML-8-ej6 [?], MIC-ej-lambda-en-ml | I 6.7 | 05, p. 40 |
| BB-ej-5.3 | Hallar el tipo más general de tres términos (uno duplica un argumento, otro es S I I) | inferencia de tipos | ejercicio | 2 | recuadro Haskell/ML; términos propios | — | I 5.5 | 05, p. 40 |
| BB-ej-5.4 | Hallar términos de dos tipos dados (el primero es el de la composición) | inferencia de tipos | ejercicio | 2 | recuadro Haskell/ML: el tipo de `componer` | — | I 5.5 | 05, p. 40 |
| BB-ej-5.5 | Dar tipos de λ2 a los términos de 5.2 y 5.3 | polimorfismo | ejercicio | 3 | — | — | fuera: polimorfismo de segundo orden | 05, p. 40 |

#### Capítulos 6 y 7 — Extensions; Reduction Systems

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| BB-6.1 | Términos con constantes y reglas δ (Church 1941): igualdad de formas normales, booleanos, enteros, listas de símbolos; δ por la izquierda (6.1–6.8) | constantes y reglas δ | ejemplo | 3 | — | TAPL-5.2-enriquecer [?] | fuera: el cálculo con constantes no está en el plan | 06, p. 41–43 |
| BB-6.10 | El cálculo λYδ (una constante Y con su regla), con Church-Rosser y normalización; tipos para las constantes; representa toda función computable (6.9–6.12) | constantes, punto fijo | ejemplo | 3 | — | — | fuera: cálculo con constantes | 06, p. 44–45 |
| BB-ej-6.1 | Representar las funciones recursivas sobre otra sucesión de numerales en el cálculo con constantes | constantes | ejercicio | 3 | — | — | fuera: cálculo con constantes | 06, p. 45 |
| BB-ej-6.2 | Un término con constantes enteras que dé n! + n | constantes | ejercicio | 2 | — | — | fuera: cálculo con constantes | 06, p. 45 |
| BB-ej-6.3 | Un término que compare dos pares de símbolos en orden lexicográfico | constantes | ejercicio | 2 | — | — | fuera: cálculo con constantes | 06, p. 45 |
| BB-ej-6.4 | Axiomas de tipo para las constantes de un ejemplo | constantes, tipos | ejercicio | 3 | — | — | fuera: cálculo con constantes | 06, p. 45 |
| BB-7.1 | Esquemas de programas recursivos, sistemas de reescritura de términos y de reducción combinatoria; su representación en el cálculo y su propiedad de Church-Rosser | reescritura | ejemplo | 3 | — | — | fuera: sistemas de reescritura | 07, p. 47–49 |
| BB-ej-7.1 | (Toyama) Dos sistemas de reescritura que terminan cada uno y no su unión | reescritura | demostración | 3 | — | — | fuera: sistemas de reescritura | 07, p. 49–50 |

### 3.3 Pierce, *Types and Programming Languages*

En la notación del libro, `t` y `s` son metavariables de términos y `v` de valores; `[x ↦ s]t` es
el `[s/x]t` del curso; la aplicación se escribe por yuxtaposición (`t1 t2`) y el cuerpo de una λ
llega tan a la derecha como se pueda. Las reglas de evaluación son por valor: no se reduce bajo λ.
La columna **página** da el archivo y la página del PDF del libro electrónico; para §5.2 se agrega
la página impresa, que solo da el escaneo `programming in lambda calcuius.pdf` (esa fuente no
tiene filas propias: es esta misma sección, págs. 58–68, con un OCR peor). Las soluciones de los
ejercicios con solución están en el apéndice A (`41-…`).

#### Capítulo 5 — The Untyped Lambda-Calculus

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| TAPL-5.1-sintaxis | Tres formas de término (variable, abstracción, aplicación); sintaxis concreta frente a árbol de sintaxis abstracta, con un término dibujado como árbol; las dos convenciones de lectura (aplicación a la izquierda, cuerpo a la derecha) y la diferencia entre variable y metavariable | sintaxis | ejemplo | 1 | puro; notación: `t1 t2` pasa a `(t1 t2)`; el árbol es la lista de Scheme `(λ x M)` / `(M N)` | ML-8-ej2, ROJ-1-gramatica, BB-2.1, BB-2.3, FRSF-guia1-ej1 [?], HtDP2e-ej-512 | I 6.4 | 07, pdf 59–60 |
| TAPL-5.1-alcance | Ligada, libre, término cerrado y combinador; un término con una ocurrencia ligada dentro y libre fuera de la misma variable | variables libres y ligadas | ejemplo | 1 | puro; notación: aplicación con paréntesis | ML-8-ej1, ROJ-1.1-libres-ligadas, BB-2.4, C311-a2-9, HtDP2e-ej-514, FRSF-guia1-ej2 | I 6.4 | 07, pdf 61 |
| TAPL-5.1-beta | Redex y reducción β como único paso de cómputo; un término con dos redex y la identidad que «se come» su argumento | regla β, redex | ejemplo | 1 | puro; notación: `[x ↦ t2]t12` pasa a `[t2/x]t12` | ML-8-ej4, BB-2.7, BB-4.6, FRSF-lambda-regla-beta, FRSF-guia1-ej4 | I 6.5 | 07, pdf 61–62 |
| TAPL-5.1-estrategias | Un mismo término (identidades anidadas) reducido con cuatro estrategias: β completa (cualquier redex), orden normal (el de más afuera y más a la izquierda), por nombre (sin reducir bajo λ) y por valor (solo redex con argumento valor); se menciona por necesidad; por qué el libro adopta por valor | estrategias, orden de evaluación | ejemplo | 2 | puro; término propio; en 6.1, el mismo contraste con Scheme (por valor) y `delay` (por nombre o necesidad); en 6.5, como reducciones de términos | ML-12-ej1, ML-12.1, BB-4.22, FRSF-lambda-estrategias, L26-ej1, CBN-1-compartir, MIC-8.1 | I 6.1 | 07, pdf 62–63 |
| TAPL-5.2-currificacion | Funciones de dos argumentos como funciones que devuelven funciones (currificación) | currificación | ejemplo | 1 | puro; notación: el curso escribe la aplicación parcial con paréntesis | ML-8-ej5, BB-1-currificacion | I 6.4 | 07, pdf 64; p. 58 |
| TAPL-5.2-booleanos | Verdadero y falso de Church; un condicional que solo aplica el booleano; la conjunción, con una reducción paso a paso de un condicional | booleanos de Church | ejemplo | 1 | **por valor**: el condicional codificado evalúa las dos ramas; los nombres del libro (`tru`, `fls`, `test`) no se usan | ML-8-ej7, ROJ-3-booleanos, BB-3.1, FRSF-lambda-extra | I 6.6 | 07, pdf 64–65; p. 58–59 |
| TAPL-5.2.1 | Definir la disyunción y la negación con booleanos de Church | booleanos de Church | ejercicio | 1 | puro; Verificar convierte el resultado con `((b #t) #f)` | ML-8.11, ROJ-3.1-conectivos, FRSF-lambda-extra | I 6.6 | 07, pdf 65; p. 59 |
| TAPL-5.2-pares | El par, sus dos proyecciones y la reducción de la primera proyección de un par | pares de Church | ejemplo | 1 | puro | ML-8-ej8, ROJ-3.3-predecesor, BB-3.1, 61A-L4.6c | I 6.6 | 07, pdf 65; p. 60 |
| TAPL-5.2-numerales | Los numerales de Church como iteradores; sucesor; suma (aplicar m veces el sucesor a n); producto (sumar n m veces a cero); el mismo numeral 0 coincide con falso | numerales de Church | ejemplo | 2 | puro; se comprueba convirtiendo a número | ML-8.9, ML-8-ej12, ROJ-2-numerales, ROJ-2-sucesor, ROJ-2.1-suma, BB-2.14, 61A-H4.X2, CS2500-S23-Lab8-14, C311-a3-6 | I 6.6 | 07, pdf 65–66; p. 60–61 |
| TAPL-5.2.2 | Hallar otra definición del sucesor de numerales de Church | numerales de Church | ejercicio | 2 | puro; hay dos respuestas clásicas (aplicar `s` antes o después); Verificar convierte a número | BB-3.14, CS2500-S23-Lab8-16 | I 6.6 | 07, pdf 66; p. 61 |
| TAPL-5.2.3 | ¿Se puede definir el producto sin usar la suma? | numerales de Church | ejercicio | 2 | puro; la respuesta es la composición de Rojas | ROJ-2.2-producto, BB-2.14 | I 6.6 | 07, pdf 66; p. 61 |
| TAPL-5.2.4 | Definir la potencia de dos numerales | numerales de Church | ejercicio | 2 | puro; Verificar con exponentes chicos | BB-2.14, 61A-H4.X2, MIC-ej-potencia | I 6.6 | 07, pdf 66; p. 61 |
| TAPL-5.2-iszro | La prueba de cero (aplicar el numeral a una función constante falso sobre verdadero), con dos usos | numerales y booleanos | ejemplo | 1 | puro; truco distinto del de Rojas | ML-8.30, ROJ-3.2-es-cero, BB-3.3 [?] | I 6.6 | 07, pdf 66–67; p. 62 |
| TAPL-5.2-prd | El predecesor con pares: partir de (0, 0) y llevar (a, b) a (b, b+1) n veces; por qué la resta es más difícil que la suma | pares, predecesor | ejemplo | 3 | puro | ML-8.29, ROJ-3.3-predecesor, BB-3.14, BB-ej-3.4 | I 6.6 | 07, pdf 67; p. 62 |
| TAPL-5.2.5 | Definir la resta con el predecesor | numerales de Church | ejercicio | 2 | puro; resta truncada en cero; Verificar convierte a número | ML-8.34, MIC-ej-resta | I 6.6 | 07, pdf 67; p. 62 |
| TAPL-5.2.6 | ¿Cuántos pasos de evaluación lleva aproximadamente el predecesor de n? | costo de una reducción | pregunta | 2 | puro; con el reductor del cap. 9 se cuentan los pasos para varios n | — | I 6.6 | 07, pdf 67; p. 63 |
| TAPL-5.2.7 | Escribir la igualdad de dos numerales, que devuelva un booleano de Church | comparaciones | ejercicio | 2 | puro | ML-8.39, ROJ-3.4-comparar, MIC-ej-comparaciones | I 6.6 | 07, pdf 67; p. 63 |
| TAPL-5.2.8 | Representar una lista por su plegado (la lista vacía, el agregado al frente, la prueba de vacía, la cabeza y, más difícil, la cola) | listas codificadas | ejercicio | 3 | puro; enlaza con el `plegar` del cap. 5; Verificar convierte la lista a una de Scheme | ML-8-ej9, ML-8.21, ROJ-P8, ROJ-P9 | I 6.6 | 07, pdf 67; p. 63 |
| TAPL-5.2-enriquecer | Agregar booleanos y números primitivos al cálculo y convertir entre ellos y los de Church; por qué el sucesor de 1 de Church no llega a 2 bajo valor (no se reduce bajo λ) hasta que se lo convierte | representación, estrategias | ejemplo | 2 | puro; en Scheme es exactamente lo que pasa: un numeral de Church se ve con `((n add1) 0)` | BB-6.1 [?], CS2500-S23-Lab8-15 | I 6.6 | 07, pdf 68–69; p. 63–65 |
| TAPL-5.2-omega | El término divergente que reduce a sí mismo | no terminación | ejemplo | 1 | puro; en Scheme, `((lambda (x) (x x)) (lambda (x) (x x)))` no termina: respuesta `no-termina` | ML-8-ej4, BB-4.3, L26-ej1, HtDP2e-ej-284 | I 6.5 | 07, pdf 69; p. 65 |
| TAPL-5.2-fix | El combinador de punto fijo por valor (`fix`, con expansión η de la autoaplicación); el factorial como función que recibe «la versión de sí misma» y su reducción con 3; por qué Y no sirve bajo por valor | recursión con punto fijo | ejemplo | 3 | **por valor**: es la versión que funciona en Scheme (el Z); el curso lo nombra en castellano y lo deriva de Y | ML-8-ej11, ML-12.13, TLS-Y, ROJ-4-Y, BB-2.12, L26-ej9, 61A-H2.X | I 6.7 | 07, pdf 69–70; p. 65–67 |
| TAPL-5.2.9 | Por qué el factorial usa un condicional primitivo y no el booleano de Church; reescribirlo con el booleano de Church | recursión, estrategias | ejercicio | 1 | **por valor**: las ramas se demoran con `(lambda () …)`; es la pregunta central de 6.7 | ML-12.13, ROJ-P5, BB-ej-3.1ii, MIC-ej-aplicativo-consistente | I 6.7 | 07, pdf 70; p. 66 |
| TAPL-5.2.10 | Convertir un número de Scheme en numeral de Church | numerales de Church | ejercicio | 2 | puro; recursión sobre el número; inversa de la conversión a número | BB-3.15 [?], CS2500-S23-Lab8-17 | I 6.6 | 07, pdf 70; p. 66 |
| TAPL-5.2.11 | Sumar una lista codificada de numerales usando el punto fijo | recursión con punto fijo | ejercicio | 2 | **por valor**; usa TAPL-5.2.8 | ROJ-P10 [?] | I 6.7 | 07, pdf 70; p. 66 |
| TAPL-5.2-representacion | Qué significa que los numerales «representan» a los números: los dos cálculos coinciden salvo una conversión al final | representación | ejemplo | 2 | puro | — | I 6.6 | 07, pdf 70–71; p. 67–68 |
| TAPL-5.3-terminos | Definición inductiva de los términos y de sus variables libres | sintaxis, variables libres | ejemplo | 1 | puro; notación: `FV(t)` | ML-8-ej1, BB-2.1, BB-2.4, HtDP2e-ej-514, C311-a2-9 | I 6.4 | 07, pdf 72 |
| TAPL-5.3.3 | Probar con cuidado que la cantidad de variables libres de un término no supera su tamaño | inducción estructural | demostración | 2 | puro; prueba por inducción sobre términos | — | I 6.8 | 07, pdf 72 |
| TAPL-5.3-sustitucion | La sustitución construida a partir de dos intentos que fallan (reemplaza ligadas; captura una libre) hasta la definición correcta; la convención de renombrar para que la sustitución sea total | sustitución sin captura | ejemplo | 2 | puro; notación: `[x ↦ s]t` pasa a `[s/x]t`; es el mismo camino que siguen las seis reglas de FRSF | ML-8-ej3, ROJ-1.2-sustitucion, BB-2.4, FRSF-lambda-sust, C311-a2-11, CA-ej-sustitucion-de-libres, FRSF-guia1-ej5 | I 6.4 | 07, pdf 72–74 |
| TAPL-5.3-semantica | Las tres reglas de la evaluación por valor (dos de congruencia y la β con argumento valor), y qué orden fijan | estrategias | ejemplo | 2 | puro; es la estrategia de Scheme y la que el reductor programa primero | ML-12-ej1 | I 6.1 | 07, pdf 74 |
| TAPL-5.3.6 | Adaptar las reglas a β completa, orden normal y evaluación perezosa | estrategias | ejercicio | 2 | puro; en el proyecto, cada estrategia es una función `paso` distinta | FRSF-lambda-estrategias, ML-12.2 [?] | I 9 | 07, pdf 74 |
| TAPL-5.3.7 | Agregar un valor de error para los términos atascados del cálculo con booleanos y números | términos atascados | ejercicio | 3 | — | TAPL-3.5.16 | fuera: semántica formal de errores | 07, pdf 75 |
| TAPL-5.3.8 | Escribir las reglas del cálculo en estilo de gran paso | semántica de gran paso | ejercicio | 2 | puro; en el proyecto, un `evaluar` de gran paso frente al `paso` iterado | TAPL-3.5.17 | I 9 | 07, pdf 75 |

#### Capítulos 1 a 4 y 6 — lo que toca la Parte I

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| TAPL-1.1-tipos | Qué es un sistema de tipos (un método sintáctico que clasifica frases para descartar comportamientos), para qué sirve y la tabla de lenguajes seguros e inseguros, tipados estática y dinámicamente (Scheme es seguro y dinámico) | tipos | ejemplo | 1 | recuadro Haskell/ML: el contrato de Scheme frente a la firma comprobada por el compilador | ML-8-ej6 [?], MIC-ej-estatico-dinamico | I 2.8 | 02, pdf 17–21 |
| TAPL-2.4-induccion | Los principios de inducción ordinaria, completa y lexicográfica sobre los naturales | inducción | ejemplo | 2 | puro | BB-2.14 | I 6.8 | 03, pdf 31 |
| TAPL-2.2.6 | Clausura reflexiva de una relación: construirla y probar que es la menor | relaciones | demostración | 3 | — | — | fuera: preliminares matemáticos | 03, pdf 28 |
| TAPL-2.2.7 | Clausura transitiva como unión de una cadena de relaciones | relaciones | demostración | 2 | — | — | fuera: preliminares matemáticos | 03, pdf 29 |
| TAPL-2.2.8 | Si una relación conserva un predicado, su clausura también | relaciones | demostración | 2 | — | — | fuera: preliminares matemáticos | 03, pdf 29 |
| TAPL-3.2-terminos | Un lenguaje de booleanos y naturales (`if`, `succ`, `pred`, `iszero`); sus términos definidos tres veces (inductivamente, con reglas de inferencia y por niveles) | sintaxis, datos | ejemplo | 2 | puro; en Scheme, términos como listas y un predicado `termino?` | — | I 10 | 05, pdf 36–37 |
| TAPL-3.2.4 | ¿Cuántos términos tiene el nivel 3 de la construcción por niveles? | sintaxis | ejercicio | 2 | puro; Verificar compara con la cantidad generada en Scheme | — | I 10 | 05, pdf 37 |
| TAPL-3.2.5 | Probar que los niveles son acumulativos (cada uno contiene al anterior) | inducción | demostración | 2 | — | — | fuera: demostración formal | 05, pdf 37 |
| TAPL-3.3-induccion | Tamaño, profundidad y constantes de un término; inducción estructural sobre términos y una prueba de que no hay más constantes que nodos | inducción estructural | ejemplo | 2 | puro; el curso hace la misma prueba sobre árboles y listas | TAPL-5.3.3 | I 6.8 | 05, pdf 39–41 |
| TAPL-3.5-evaluacion | Reglas de evaluación de un paso para el condicional; derivación de un paso; determinismo; valores, formas normales, evaluación de varios pasos, unicidad de la forma normal y terminación | evaluación de un paso | ejemplo | 2 | puro; es el modelo del `paso` del evaluador | ML-9-ej1 [?]; afín a 61A-L6.1a | I 10 | 05, pdf 44–47 |
| TAPL-3.5.5 | Decir qué principio de inducción usa la prueba del determinismo | inducción | pregunta | 2 | — | — | fuera: demostración formal | 05, pdf 46 |
| TAPL-3.5.10 | Escribir la evaluación de varios pasos como reglas de inferencia | evaluación de varios pasos | ejercicio | 1 | puro; en Scheme, `evaluar` como `paso` repetido hasta la forma normal | — | I 10 | 05, pdf 47 |
| TAPL-3.5.13 | Agregar una regla nueva (dos variantes) y decidir qué teoremas siguen valiendo | evaluación | pregunta | 2 | — | — | fuera: metateoría | 05, pdf 47–48 |
| TAPL-3.5.14 | Probar el determinismo con los números | evaluación | demostración | 2 | — | — | fuera: metateoría | 05, pdf 48 |
| TAPL-3.5-atascado | Términos atascados: forma normal que no es valor, como error de ejecución (sucesor de falso) | términos atascados | ejemplo | 1 | puro; en Scheme, el evaluador devuelve el término atascado o un error | — | I 10 | 05, pdf 49 |
| TAPL-3.5.16 | Agregar un valor de error explícito y probar que las dos formas de tratar los errores coinciden | términos atascados | demostración | 3 | — | TAPL-5.3.7 | fuera: metateoría | 05, pdf 49 |
| TAPL-3.5.17 | La semántica de gran paso y su equivalencia con la de un paso | semántica de gran paso | ejercicio | 3 | puro; en el curso, solo la parte programable: escribir los dos evaluadores y comparar resultados (la prueba queda fuera) | TAPL-5.3.8, TAPL-4.2.2 | I 10 | 05, pdf 49–50 |
| TAPL-3.5.18 | Cambiar las reglas para que el condicional evalúe sus ramas antes que la guarda | orden de evaluación | ejercicio | 3 | puro; enlaza con por qué `if` es forma especial en Scheme (6.1) | 61A-H1.1, CA-10.34, UA06-C1-E5 | I 6.1 | 05, pdf 50 |
| TAPL-4.2-eval | El evaluador en OCaml: `eval1` (un paso, por casos con coincidencia de patrones) y `eval` (repetir hasta que no haya regla) | evaluador | ejemplo | 2 | puro; OCaml → R5RS: los patrones pasan a `cond` sobre la forma de la lista; la excepción, a devolver `#f` cuando no hay paso | afín a 61A-L6.1a | I 10 | 06, pdf 55–56 |
| TAPL-4.2.1 | Por qué `eval` con un manejador de excepciones dentro del bucle es mal estilo, y cómo escribirlo mejor | evaluador | pregunta | 2 | puro; en Scheme no hay excepciones en la Parte I: el `paso` devuelve `#f` y `evaluar` es recursivo de cola | — | I 10 | 06, pdf 56 |
| TAPL-4.2.2 | Reescribir el evaluador en estilo de gran paso | evaluador | ejercicio | 3 | puro; OCaml → R5RS | TAPL-3.5.17 | I 10 | 06, pdf 56 |
| TAPL-6-de-bruijn | Términos sin nombres: cada variable es la cantidad de λ que hay entre ella y la suya; contextos de nombres para las libres | índices de De Bruijn | ejemplo | 2 | puro; notación: `λ.λ.1 0` | BB-2.8, C311-F15-a2-D2, HtDP2e-ej-517 | I 9 | 08, pdf 77–79 |
| TAPL-6.1.1 | Pasar a índices cinco términos (cero y dos de Church, la suma, el punto fijo y una abstracción que se sombrea) | índices de De Bruijn | ejercicio | 1 | puro; términos propios; en Scheme, `(λ (λ (1 0)))` como dato | C311-F15-a2-D2, HtDP2e-ej-517; véase 6-4-20 | I 9 | 08, pdf 78 |
| TAPL-6.1.4 | Construir por niveles los términos sin nombres y probar que coincide con la definición inductiva | índices de De Bruijn | demostración | 3 | — | — | fuera: demostración formal | 08, pdf 79 |
| TAPL-6.1.5 | Escribir las conversiones de términos con nombres a sin nombres y de vuelta, y decir qué propiedades las relacionan | índices de De Bruijn | ejercicio | 3 | puro; en el proyecto, `sin-nombres` y `con-nombres`; Verificar prueba la ida y vuelta salvo renombre | C311-F15-a2-D2, HtDP2e-ej-517; véase 6-4-20 | I 9 | 08, pdf 79 |
| TAPL-6.2.2 | Calcular dos desplazamientos de índices | desplazamiento | ejercicio | 1 | puro | — | I 9 | 08, pdf 80 |
| TAPL-6.2.3 | Probar que desplazar un n-término da un (n+d)-término | desplazamiento | demostración | 3 | — | — | fuera: demostración formal | 08, pdf 80 |
| TAPL-6.2.5 | Pasar a índices cuatro sustituciones, calcularlas y comparar con la sustitución con nombres | sustitución sin nombres | ejercicio | 1 | puro; términos propios | TAPL-5.3-sustitucion | I 9 | 08, pdf 81 |
| TAPL-6.2.6 | Probar que la sustitución conserva los n-términos | sustitución sin nombres | demostración | 3 | — | — | fuera: demostración formal | 08, pdf 81 |
| TAPL-6.2.7 | Reconstruir de memoria las definiciones de desplazamiento y sustitución | sustitución sin nombres | ejercicio | 2 | puro; en el proyecto, escribirlas y que Verificar las pruebe | — | I 9 | 08, pdf 81 |
| TAPL-6.2.8 | Qué teorema justifica que la sustitución sin nombres coincide con la con nombres, y probarlo | sustitución sin nombres | demostración | 3 | — | — | fuera: demostración formal | 08, pdf 81 |
| TAPL-6.3-beta | La regla β sin nombres: desplazar el argumento hacia arriba, sustituir y desplazar el resultado hacia abajo | regla β sin nombres | ejemplo | 2 | puro | — | I 9 | 08, pdf 82 |
| TAPL-6.3.1 | ¿Puede el desplazamiento negativo de la regla β dejar índices negativos? | regla β sin nombres | pregunta | 1 | — | — | I 9 | 08, pdf 82 |
| TAPL-6.3.2 | Los niveles de De Bruijn (contar desde afuera): reescribir el desplazamiento y la sustitución para ellos | índices de De Bruijn | ejercicio | 3 | — | — | fuera: variante de representación, sin uso en el curso | 08, pdf 82 |

### 3.4 Maraist, Odersky y Wadler, «The Call-by-Need Lambda Calculus»

Un artículo de investigación: no tiene ejercicios, y casi todo su contenido son teoremas sobre el
cálculo. Las filas recogen los ejemplos y las ideas que sirven para explicar la evaluación por
necesidad en 6.1 y 6.2; lo demás se lista como fuera. En su notación, `M[x := N]` es el `[N/x]M`
del curso, la aplicación va por yuxtaposición y el `let` es parte de la sintaxis (en el curso, un
`let` de Scheme o, en términos λ, el redex `(λx.N M)`).

| id | descripción | tema | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| CBN-1-compartir | Un término donde una variable aparece una sola vez en el texto pero, al sustituir su definición, el cómputo de esa definición se hace dos veces (porque queda dentro de una función que se llama dos veces); y el caso real de un compilador de Haskell que perdió el compartir por una transformación de programas | evaluación por necesidad | ejemplo | 2 | puro; datos propios; en Scheme, la diferencia entre una promesa forzada dos veces (se calcula una vez) y una función sin argumentos llamada dos veces; se cuenta con un contador puro dentro del valor, sin `set!` | MIC-ej-evaluacion-perezosa, ML-7-ej11 [?], TSPL-2.9-ej7 [?], L21-ej7, DP-Q2.3-5 [?] | I 6.2 | 00, p. 1–2 |
| CBN-1-nombre-valor | Los cálculos por nombre y por valor con contextos de evaluación (dónde se puede reducir) y su única regla cada uno (β y βv); la reducción por necesidad hace lo que la por nombre con no más pasos de sustitución que la por valor | estrategias | ejemplo | 2 | puro; notación: `E ::= [ ] \| E M \| (λx.M) E`; el curso explica los contextos con palabras y con el «paso» del reductor | TAPL-5.3-semantica, TAPL-5.1-estrategias, ML-12-ej1, BB-4.22 | I 6.1 | 00, p. 1, 3 |
| CBN-1-desarrollos | Desarrollos (reducir a la vez un conjunto de redex marcados) y su finitud, con un término que tiene dos desarrollos de un paso | desarrollos | ejemplo | 3 | — | BB-4.13 | fuera: teoría de la reducción | 00, p. 3–4 |
| CBN-2-reglas | El cálculo por necesidad: un `let` en la sintaxis y cinco reglas: introducir un `let` en lugar de sustituir (I), reemplazar una variable por su valor solo cuando se la necesita (V), y tres reglas que mueven `let` hacia afuera para que el valor quede a la vista (C, A, G para borrar los que no se usan) | evaluación por necesidad | ejemplo | 3 | puro; en el curso, solo la idea de las reglas I, V y G en palabras; las C y A quedan para el reductor | — | I 6.4 | 00, p. 5–6 |
| CBN-2-ejemplo | La autoaplicación aplicada a la identidad reducida con esas reglas, paso a paso, y dibujada como un grafo donde el `let` es un nodo compartido al que apuntan las dos ocurrencias | evaluación por necesidad, grafo | ejemplo | 2 | puro; término propio; el dibujo del curso en DOT (nodos compartidos), como los diagramas de cajas | — | I 6.1 | 00, p. 6–7 |
| CBN-3-marcas | Reducción marcada, desarrollos finitos y completados únicos para el cálculo por necesidad; confluencia | teoría | demostración | 3 | — | BB-4.13 | fuera: teoría de la reducción | 00, p. 8–15 |
| CBN-3-estandar | La reducción estándar por necesidad (Fig. 8): en qué contexto se reduce y en qué orden, para que un programa llegue a su respuesta | estrategias | ejemplo | 3 | puro; parte C de 9-4-03 (la llamada por necesidad, o una tabla `clasificar` si la versión pura no cabe; destino alternativo: el intérprete perezoso de la Parte III) | TAPL-5.3.6 | I 9 | 00, p. 16–17 |
| CBN-4-equivalencia | Por necesidad y por nombre son observacionalmente equivalentes (un término converge en uno si y solo si en el otro, y dan el mismo resultado); por valor no lo es | estrategias | ejemplo | 2 | puro; solo el enunciado (sin la prueba); en 6.1, «por necesidad es por nombre sin repetir trabajo» | ML-12-ej1, BB-4.22 | I 6.1 | 00, p. 18–28 |
| CBN-5-semantica-natural | Una semántica natural con un montículo de definiciones (como la de Launchbury): al evaluar una variable se evalúa su definición y se la reemplaza por el valor | evaluación por necesidad, montículo | ejemplo | 3 | mutación implícita (el montículo se actualiza); con estado, es el evaluador perezoso del SICP 4.2 | 61A-L14.1, ML-12.14 | III | 00, p. 28–30 |
| CBN-6-sin-let | Un cálculo por necesidad sin `let` (todo con redex β), equivalente al anterior | evaluación por necesidad | ejemplo | 3 | — | — | fuera: variante técnica del cálculo | 00, p. 30–32 |
| CBN-7-extensiones | Constructores, selectores y constantes con funciones primitivas en el cálculo por necesidad | extensiones | ejemplo | 3 | — | BB-6.1 [?] | fuera: el cálculo con constantes no está en el plan | 00, p. 32–34 |
| CBN-8-variantes | Otras formulaciones (pereza completa, reducción óptima), relación con lógica clásica y lineal, recolección de basura; la falta de recursión (`letrec`) como límite del cálculo | evaluación por necesidad | pregunta | 3 | — | — | fuera: discusión de investigación | 00, p. 35–39 |

## 4. Enfoque didáctico

Las cuatro fuentes cuentan el mismo cálculo con propósitos distintos: Rojas para que se lo vea
funcionar en una tarde, Barendregt y Barendsen como teoría matemática, Pierce como núcleo de un
lenguaje de programación, y Maraist, Odersky y Wadler para explicar qué hace un lenguaje perezoso.
Lo que el curso ya toma para el capítulo 6 viene de MacLennan (caps. 8, 9 y 12: el cálculo, su
consistencia y el orden de evaluación), de *The Little Schemer* (cap. 9: Y derivado en Scheme), de
*Concrete Abstractions* (el modelo de sustitución y el factorial autoaplicado), de Michaelson (las
codificaciones como abreviaturas y las trazas completas) y de la cátedra de FRSF (su notación y sus
seis reglas de sustitución). *Teach Yourself Scheme in Fixnum Days* no trata el cálculo: aporta el
ritmo del capítulo 1, que este capítulo no cambia. Cada subsección dice qué agrega su fuente a eso.

### 4.1 Rojas: todo el cálculo en nueve páginas

- **Qué hace.** Pasa de la gramática a la recursión con Y sin una sola demostración: cada término
  nuevo se presenta y enseguida se reduce con datos chicos hasta ver el resultado. Repite tres
  trucos (el numeral como «repetidor» de una función, el booleano como selector, el par como término
  que espera un selector), y con ellos arma suma, producto, prueba de cero, predecesor, comparación e
  igualdad. Termina con once proyectos abiertos, sin solución.
- **Frente a MacLennan (cap. 8).** MacLennan llega a las mismas codificaciones desde las ecuaciones
  que deben cumplir (arquetipos) y las prueba; Rojas las muestra funcionando. Para un alumno nuevo,
  ver primero la reducción y después la ecuación es más corto.
- **Frente a Michaelson.** Los dos reducen todo a mano, pero Michaelson llega a los números con
  pares anidados y Rojas con numerales de Church; el curso necesita las dos (ver 4.2).
- **Frente a *The Little Schemer*.** TLS deriva Y en Scheme a fuerza de abstraer el largo de una
  lista; Rojas lo da hecho y comprueba su ecuación. El curso usa la derivación de TLS y la
  comprobación de Rojas.
- **En el curso.** Su orden (sintaxis, libres, sustitución, numerales, aritmética, booleanos, pares,
  predecesor, comparaciones, Y) es casi el de 6.4 a 6.7, y su extensión es la de una sección de
  lectura: sirve de modelo para la página de 6.6. Sus proyectos son la práctica de 6.6 y 6.7
  (enteros y racionales como pares, división, factorial, listas, largo).
- **Evitar.** Las abreviaturas `λsz.` y la yuxtaposición (el curso escribe `(M N)`); llamar `S` al
  sucesor (choca con el combinador S); la errata del predecesor; presentar Y sin advertir que en
  Scheme no termina.

### 4.2 Barendregt y Barendsen: la teoría, con el grafo de reducción

- **Qué hace.** Presenta el cálculo como una teoría de igualdad (axioma β y reglas de compatibilidad)
  y después como un sistema de reducción. Es la única fuente con **grafos de reducción** como
  objeto de estudio (4.20) y con ejercicios para dibujarlos (4.2 y 4.10), que es justamente lo que
  pide la Unidad 6 de FRSF. Da el teorema del punto fijo con una prueba de una línea, dos sistemas
  de numerales (los de Church, para la aritmética, y los suyos con pares, donde el predecesor es
  trivial), y el teorema de normalización (la estrategia por la izquierda encuentra la forma normal
  si existe) con el ejemplo de K I Ω, que una estrategia ansiosa no normaliza.
- **Frente a MacLennan (cap. 9).** MacLennan prueba Church-Rosser; el curso, como el plan, solo
  enuncia el teorema. Barendregt da el enunciado con su diagrama y sus cuatro consecuencias en una
  página (4.9–4.12): es la versión que conviene para 6.5.
- **Frente a FRSF.** La cátedra hace explícito el renombre con seis reglas; Barendregt lo esconde
  en la convención de variables (2.6). En el curso manda la cátedra, y la convención se menciona
  como lo que hacen los libros.
- **Tipos (cap. 5).** Asigna tipos simples al estilo de Curry (sin anotaciones), con derivaciones
  cortas y la noción de tipo principal: es la forma más breve de explicar qué responde Haskell a
  `:t`. Sirve a los recuadros de 2.8 (firmas) y 5.5 (el tipo de `componer`), y su ejercicio 5.2 (la
  autoaplicación no tiene tipo) explica en 6.7 por qué Y no se escribe en Haskell ni en ML.
- **En el curso.** Los grafos de 6.5 (BB-4.20, BB-ej-4.2, BB-ej-4.10); K I Ω como el ejemplo de
  estrategias; el punto fijo y Θ en 6.7; los numerales con pares como segunda codificación de 6.6,
  para comparar cuánto cuesta el predecesor en cada una.
- **Evitar.** Las demostraciones (más de la mitad de los ejercicios), la notación `M[x := N]` y
  `λ ⊢ M = N`, los capítulos 6 y 7.

### 4.3 Pierce, capítulo 5: el cálculo como lenguaje de programación

- **Qué hace.** Trata el cálculo como el núcleo de un lenguaje real y adopta su estrategia: por
  valor, sin reducir bajo λ. Muestra las cuatro estrategias sobre un mismo término (5.1), programa
  booleanos, pares, numerales y listas (como su plegado), y **convierte** cada codificación a un
  valor primitivo para verla (`realbool`, `realnat`). Explica por qué el sucesor de uno no «es» dos
  bajo valor hasta convertirlo, y por qué Y no termina bajo valor y hace falta `fix` (la versión con
  expansión η). Llega a la sustitución correcta a través de dos intentos que fallan (5.3).
- **Frente a *The Little Schemer* y Michaelson.** Los dos derivan Y; Pierce es el único que pone el
  problema del orden aplicativo en el centro y da la versión que funciona por valor. Es la pieza que
  falta para que 6.7 corra en Scheme.
- **Frente a las soluciones guiadas del curso.** La sustitución «primero mal, después bien» de 5.3 es
  exactamente el formato de las soluciones guiadas (mostrar la versión que falla); sirve de modelo
  para 6.4.
- **La conversión como verificación.** `realnat` es lo que Verificar necesita: un numeral de Church
  no se puede comparar con `equal?`, pero `((n (lambda (k) (+ k 1))) 0)` sí. Todos los ejercicios de
  6.6 se comprueban así.
- **Caps. 3, 4 y 6.** El lenguaje de booleanos y naturales del cap. 3, con su `paso` y su `evaluar`
  (cap. 4, en OCaml), es la estructura del evaluador del proyecto 10; sus términos atascados son los
  símbolos de error de la Parte I. Los índices de De Bruijn (cap. 6) son una etapa optativa del
  reductor del proyecto 9: sustituir sin renombrar.
- **Caps. 9 y 22: el enfoque de los recuadros Haskell/ML.** No se inventarían (fuera del alcance
  pedido), pero fijan cómo hablar de tipos en la Parte I:
  - **Cap. 9 (λ→).** Un tipo se asigna con tres reglas (variable, abstracción, aplicación) y se
    borra antes de ejecutar: los tipos no cambian lo que el programa calcula. El recuadro de 2.8
    muestra la firma de Haskell como el contrato de Scheme comprobado antes de ejecutar; la lectura
    de las flechas a la derecha es la de la currificación de 5.3. La correspondencia de
    Curry-Howard queda fuera.
  - **Cap. 22 (reconstrucción de tipos).** El tipo se infiere juntando restricciones y unificándolas;
    todo término tipable tiene un tipo principal; y el polimorfismo de `let` (una función definida
    con `let` se usa con dos tipos, una recibida como parámetro no) explica por qué en Haskell y ML
    `map` y `componer` son polimórficos. Recuadros de 5.1–5.5 (el tipo de `map`, de `plegar`, de
    `componer`) y de 1.7 (`let`).
  - Lo que el curso toma es la idea, no el formalismo: ni reglas de inferencia ni unificación, solo
    tipos de ejemplo y por qué salen.
- **Evitar.** Los nombres de los términos en inglés, la sintaxis `[x ↦ s]t`, las demostraciones y
  el OCaml del cap. 4 como texto (se reescribe en R5RS).

### 4.4 El escaneo «programming in lambda calcuius»

Es TAPL §5.2 escaneado de la edición impresa, con un OCR que confunde λ con `A` y estrellas con
asteriscos. No aporta contenido propio: sus ítems están en 3.3 con id `TAPL-5.2…`, y su único uso
es dar las páginas impresas (58–68) que el libro electrónico perdió.

### 4.5 Maraist, Odersky y Wadler: qué es compartir

- **Qué hace.** Muestra con un término de una línea por qué evaluar por nombre repite trabajo y por
  qué sustituir pierde el compartir, aunque la variable aparezca una sola vez; cuenta que un
  compilador real cometió ese error. Después define un cálculo donde el `let` es un nodo compartido
  y una variable se reemplaza por su valor solo cuando se la necesita, y lo dibuja como un grafo.
- **Frente a MacLennan (cap. 7) y Michaelson (cap. 8).** Los dos presentan la evaluación perezosa
  como orden normal más «no repetir»; este artículo da el porqué (el ejemplo) y el cómo (el `let`
  como nodo). En Scheme, `delay` hace eso para una sola expresión: la promesa es el nodo compartido.
- **En el curso.** El ejemplo de la pérdida de compartir abre 6.2 (con datos propios, en Scheme:
  una promesa forzada dos veces frente a una función sin argumentos llamada dos veces); el dibujo de
  la reducción con un nodo compartido va en DOT, como las cajas y punteros; la equivalencia con la
  evaluación por nombre, solo enunciada, cierra 6.1. La semántica con montículo es el evaluador
  perezoso del SICP (Parte III).
- **Evitar.** Las reglas C y A, la reducción marcada y todas las pruebas.

### 4.6 Resumen: rasgo y lugar

| rasgo | lugar en el curso |
|---|---|
| Cada codificación reducida enseguida con datos chicos (Rojas) | 6.6, texto de la sección; proyectos de Rojas como práctica de 6.6 y 6.7 |
| Grafo de reducción como objeto de estudio (Barendregt) | 6.5, ejemplos y práctica (Mermaid o DOT); generarlo, en el proyecto 9 |
| Church-Rosser con su diagrama y sus consecuencias, sin prueba (Barendregt) | 6.5 |
| K I Ω: un término con forma normal que una estrategia no encuentra (Barendregt) | 6.5 y 6.1 |
| Dos sistemas de numerales (Church y pares) | 6.6, comparando el costo del predecesor |
| Teorema del punto fijo en una línea; Θ (Barendregt) | 6.7 |
| Las cuatro estrategias sobre un mismo término (Pierce) | 6.5; en Scheme, 6.1 |
| Convertir cada codificación a un valor de Scheme (Pierce) | Verificar de todos los ejercicios de 6.6 y 6.7 |
| Y no termina por valor; la versión con expansión η (Pierce) | 6.7, después de derivar Y con *The Little Schemer* |
| Sustitución desde dos intentos fallidos (Pierce) | 6.4, como solución guiada; las seis reglas de FRSF como versión final |
| `paso` y `evaluar` de un lenguaje chico; términos atascados (Pierce, caps. 3–4) | Proyecto 10 |
| Índices de De Bruijn (Pierce, cap. 6) | Proyecto 9, etapa optativa |
| Tipos simples, tipo principal, polimorfismo de `let` (Barendregt cap. 5; Pierce caps. 9 y 22) | Recuadros Haskell/ML de 1.7, 2.8, 5.1–5.5 y 6.7 |
| La pérdida de compartir; el `let` como nodo compartido (Maraist y otros) | 6.2, apertura y dibujo; 6.1, enunciado de la equivalencia |

## 5. Qué tomar

### Los mejores ítems, por sección del curso

- **6.1 Orden de evaluación.** TAPL-5.3-semantica (las reglas por valor son las de Scheme),
  TAPL-3.5.18 (un `if` que evalúa sus ramas antes de la guarda), CBN-1-nombre-valor y
  CBN-4-equivalencia (por necesidad es por nombre sin repetir).
- **6.2 Evaluación diferida.** CBN-1-compartir como ejemplo de apertura; CBN-2-ejemplo como dibujo.
- **6.4 Sintaxis.** ROJ-1.2-sustitucion y TAPL-5.3-sustitucion (la captura y su corrección),
  BB-ej-2.1 (pasar entre notaciones: en el curso, a la de FRSF y a listas de Scheme).
- **6.5 Reducción y formas normales.** TAPL-5.1-estrategias, BB-4.3 y BB-4.22 (K I Ω), BB-4.9
  (Church-Rosser), BB-4.20, BB-ej-4.2 y BB-ej-4.10 (grafos), BB-ej-2.6, BB-ej-2.7.
- **6.6 Codificar datos.** ROJ-2-numerales a ROJ-3.4-comparar como recorrido; TAPL-5.2.1, 5.2.4,
  5.2.5, 5.2.7, 5.2.8 y 5.2.10 como práctica; BB-3.3 (numerales con pares) para comparar.
- **6.7 Recursión sin nombres.** TAPL-5.2-fix y TAPL-5.2.9 (★: por qué el condicional primitivo),
  BB-2.12, ROJ-4-suma-hasta-n, ROJ-P5, TAPL-5.2.11.
- **6.8 Inducción.** TAPL-3.3-induccion y TAPL-5.3.3 como inducción estructural sobre términos.
- **Proyecto 9.** TAPL-5.3.6 (una estrategia por función), TAPL-6-de-bruijn y TAPL-6.1.5,
  BB-ej-2.13 (la gramática de la notación de FRSF), BB-ej-4.6 (generar grafos).
- **Proyecto 10.** TAPL-3.5-evaluacion, TAPL-4.2-eval, TAPL-3.5-atascado, TAPL-3.5.17.
- **Recuadros Haskell/ML.** BB-5.1, BB-5.13, BB-ej-5.2, BB-ej-5.4.

### Cambios que este relevamiento sugiere en otros archivos

- [parte-1.md](../parte-1.md), 6.5: nombrar K I Ω como el ejemplo de estrategias y los ejercicios
  de grafo de Barendregt (4.2 y 4.10), que cubren lo que la Unidad 6 de FRSF pide del grafo.
- 6.7: después de derivar Y, la versión con expansión η (Pierce), que es la que corre en Scheme;
  advertir el choque de nombres (`S`, `Y` frente a `fix`) al citar las fuentes.
- 6.6: comprobar cada codificación convirtiéndola a un valor de Scheme (ver 4.3).
- Proyecto 9: índices de De Bruijn como etapa optativa.
- [cursos-anteriores.md](../cursos-anteriores.md) registra el grafo de reducción como un hueco
  («ninguna fuente lo trae»): Barendregt y Barendsen lo traen (BB-4.20, BB-ej-4.2, BB-ej-4.10).
- Ningún problema de L-99 corresponde a estas fuentes, así que [l-99.md](../l-99.md) no cambia.
- `plan/catalogo-parte-1/capitulo-06.md` (antes `borrador-capitulo-06.md`) asigna las filas de este
  banco ubicadas en el capítulo 6, y los de los capítulos 2 y 5, las suyas; `make catalogo` lo
  comprueba.

## 6. Cifras

### Filas por fuente y capítulo

| fuente | filas | por capítulo de la fuente | con duplicado en otro banco o en esta misma fuente |
|---|---|---|---|
| Rojas | 25 | §1: 3, §2: 4, §3: 5, §4: 2, proyectos: 11 | 23 |
| Barendregt y Barendsen | 73 | cap. 1: 3, cap. 2: 21, cap. 3: 12, cap. 4: 19, cap. 5: 10, cap. 6: 6, cap. 7: 2 | 46 |
| Pierce, *TAPL* (con el escaneo de §5.2) | 66 | cap. 1: 1, cap. 2: 4, cap. 3: 13, cap. 4: 3, cap. 5: 32, cap. 6: 13 | 42 |
| Maraist, Odersky y Wadler | 12 | §1: 3, §2: 2, §3: 2, §4 a §8: 1 cada una | 8 |
| **total** | **176** | | **119** |

### Filas por sección del curso

| ubicación | Rojas | Barendregt | Pierce | Maraist | total |
|---|---|---|---|---|---|
| I 2.2 | 0 | 1 | 0 | 0 | 1 |
| I 2.8 | 0 | 2 | 1 | 0 | 3 |
| I 5.5 | 0 | 4 | 0 | 0 | 4 |
| I 6.1 | 0 | 0 | 2 | 2 | 4 |
| I 6.2 | 0 | 0 | 0 | 3 | 3 |
| I 6.4 | 3 | 7 | 5 | 0 | 15 |
| I 6.5 | 0 | 16 | 3 | 0 | 19 |
| I 6.6 | 16 | 8 | 16 | 0 | 40 |
| I 6.7 | 5 | 10 | 3 | 0 | 18 |
| I 6.8 | 0 | 1 | 3 | 0 | 4 |
| I 9 (reductor) | 0 | 2 | 10 | 1 | 13 |
| I 10 (evaluador) | 0 | 0 | 9 | 0 | 9 |
| III | 0 | 0 | 0 | 1 | 1 |
| fuera | 1 | 22 | 14 | 5 | 42 |
| **total** | **25** | **73** | **66** | **12** | **176** |

Por capítulo de la Parte I: capítulo 2, 4 filas; capítulo 5, 4; capítulo 6, 103; proyecto 9, 13;
proyecto 10, 9. En total, 133 filas en la Parte I, 1 en la Parte III y 42 fuera.

### Duplicados

- **Con MacLennan, cap. 8** (`ML-8-…`): casi todas las codificaciones de Rojas, de Barendregt
  (cap. 3) y de Pierce (§5.2): booleanos, pares, numerales, sucesor, prueba de cero, predecesor,
  resta, igualdad, listas, Y y factorial. MacLennan queda como fuente principal de 6.6; estas
  fuentes aportan otra forma de presentar cada término y ejercicios con datos nuevos.
- **Con Michaelson** (`MIC-…`): la sintaxis, libres y ligadas, el renombre, los booleanos como
  selectores, la recursión con Y y las tres estrategias (MIC-8.1 y TAPL-5.1-estrategias).
- **Con MIT 6.001, cap. 26** (`L26-ej…`) y *The Little Schemer* (`TLS-Y`): Y, su expansión η y el
  factorial sin nombre (ROJ-4-Y, BB-2.12, TAPL-5.2-fix, TAPL-5.2.9).
- **Con Northeastern e Indiana** (`CS2500-S23-Lab8-14`–`17`, `C311-a2-9`–`11`, `C311-a3-6`,
  `C311-F15-a2-D2`, `HtDP2e-ej-512`–`517`): numerales como repetidores y su conversión a número,
  variables libres, α-equivalencia y De Bruijn.
- **Con FRSF**: la sustitución (`FRSF-lambda-sust`, `FRSF-guia1-ej5`), las estrategias
  (`FRSF-lambda-estrategias`), la forma normal (`FRSF-guia1-ej4`) y las codificaciones
  (`FRSF-lambda-extra`).
- **Entre las fuentes de este banco**: la sintaxis, la sustitución, los numerales, el predecesor y Y
  aparecen en Rojas, Barendregt y Pierce; las filas se citan entre sí.
- Sin duplicado: los grafos de reducción de Barendregt (BB-4.20, BB-ej-4.2, BB-ej-4.10), los
  numerales con pares (BB-3.3) y la pérdida de compartir del artículo (CBN-2-reglas,
  CBN-2-ejemplo).

### Motivos de "fuera"

| motivo | filas |
|---|---|
| Demostraciones formales y metateoría (sustitución, consistencia, Church-Rosser, desarrollos, grafos, determinismo, tipos, n-términos) | 21 |
| Cálculo con constantes y reglas δ | 7 |
| Preliminares matemáticos (clausuras de relaciones) | 3 |
| Sistemas de reescritura (incluido el contraejemplo de Klop) | 3 |
| Computabilidad (máquina de Turing, funciones recursivas) | 2 |
| Polimorfismo de segundo orden (System F) | 2 |
| Variantes técnicas (niveles de De Bruijn, cálculo sin `let`) | 2 |
| Discusión de investigación | 1 |
| Semántica formal de errores | 1 |
| **total** | **42** |
