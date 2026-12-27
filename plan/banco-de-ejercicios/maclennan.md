# Banco de ejercicios: MacLennan, *Functional Programming: Practice and Theory*

Relevamiento completo de los ejercicios de Bruce J. MacLennan, *Functional Programming: Practice and
Theory* (Addison-Wesley, 1990), el libro que da el enfoque de las semanas 2 a 6 de la Parte I
([parte-1.md](../parte-1.md)). Se inventarían los **747 ejercicios** de los capítulos 1 a 12 (539 de la
parte práctica, capítulos 1 a 7, y 208 de la teórica, capítulos 8 a 12), los **9 temas de ensayo** del
capítulo 13 y **104 ejemplos resueltos** del texto que vale la pena reutilizar: una fila por ítem.

La fuente es la conversión local a Markdown en `libros/maclennan-functional-programming/` (texto OCR de
un DjVu; ignorada por git, ver `libros/README.md`). Dos enunciados perdieron el formato en la
conversión (3.96 quedó pegado al 3.95 y 4.10 quedó como cita); los dos están en el inventario.

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide, no traducen el enunciado. Los
  nombres de funciones del libro (`elt`, `cat`, `indsubst`, `distl`) se conservan solo para
  identificar el ítem; donde el curso ya tiene un nombre en castellano (`pertenece?`, `invertir`,
  `intervalo`, `filtrar`) se usa ese.
- La columna URL da el nombre del archivo dentro de `libros/maclennan-functional-programming/`: es una
  copia local de trabajo, **no se publica**.
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`) y las notas de las Partes
  II–IV de [README.md](../README.md).

## 1. El libro y su enfoque

**Estructura.** Dos partes y trece capítulos:

| Parte | Capítulo | Contenido |
|---|---|---|
| Práctica | 1. Funciones | El mundo de las expresiones frente al de las sentencias; independencia del orden de evaluación; transparencia referencial; interfaces manifiestas; definir funciones por enumeración, composición, casos y recursión; historia y panorama de lenguajes |
| | 2. Lenguajes aplicativos | Tipos atómicos; las cinco primitivas de secuencias; especificación de tipos por **arquetipos** (sintaxis, semántica por ecuaciones, pragmática); el problema de las secuencias infinitas |
| | 3. Secuencias | Selección, concatenación, reducciones, transformaciones elemento a elemento, generación, igualdad; análisis de rendimiento; recursión de cola e iteración; copiar o compartir |
| | 4. Conjuntos | Arquetipo de conjuntos finitos y **prototipo** sobre listas; prueba de que el prototipo cumple el arquetipo; rendimiento; funciones de elección, mínimo y ordenamiento; funciones finitas (tablas) y sus aplicaciones |
| | 5. Árboles | Productos y sumas de tipos (registros y variantes), tipos recursivos, patrones formales; árboles de expresiones aritméticas: notaciones, conversión a posfija, evaluación con contexto; unificación |
| | 6. Orden superior | `map`, abstracción funcional, secciones, currificación, filtro, composición, construcción, estilo a nivel de funciones de Backus, reducción y acumulación, funciones constantes, construcción condicional, suma funcional, funcionales recursivos |
| | 7. Estructuras infinitas | Conjuntos recursivos (funciones características); gramáticas reconocedoras; secuencias recursivamente enumerables; definición recursiva de datos y orden de evaluación; evaluación diferida y flujos; entrada y salida interactiva con flujos |
| Teoría | 8. Completitud del cálculo lambda | Variables ligadas; sintaxis y semántica; forma normal; codificación de booleanos, pares, sumas, listas, `let`, recursión (Y) y naturales |
| | 9. Consistencia del cálculo lambda | Church-Rosser (unicidad de la forma normal) con prueba completa; el problema de la detención |
| | 10. Cálculos abstractos | Reglas de reescritura sobre árboles; el cálculo lambda abstracto; combinadores SKI; el algoritmo de Wang; consistencia de cálculos; un reductor genérico |
| | 11. Funciones universales | Intérpretes del cálculo lambda: reducción mecánica, `eval`/`apply` con contextos, versiones funcional (Scheme o LISP) e imperativa (Pascal) |
| | 12. Orden de evaluación y recursión | Paso por valor o por nombre; semántica estricta o indulgente; cómo implementar declaraciones recursivas en el intérprete (datos recursivos, expresiones diferidas, rasgos imperativos, clausuras Y) |
| | 13. ¿Hacia dónde? | Perspectivas; solo temas de ensayo |

**Enfoque.** MacLennan escribe en una notación matemática propia (el lenguaje Φ del apéndice A) y su
apéndice C da la correspondencia con Scheme y LISP, de modo que casi todo "escribir una fórmula" de la
parte práctica se vuelve una definición de Scheme R5RS. El método es **inductivo**: lo concreto antes
que lo abstracto (`map-sin` antes que `map`), las funciones de primer orden antes que las de orden
superior, y cada función se deriva preguntando qué casos se resuelven de inmediato y cómo reducir los
demás a ellos, con una **traza** como primera prueba. Cada tipo se presenta como un **arquetipo** (la
especificación: firmas, ecuaciones y costos) y uno o más **prototipos** (implementaciones), y muchos
ejercicios piden probar que el prototipo cumple el arquetipo. Eso explica el peso de las demostraciones
(186 filas) y de los análisis de rendimiento por conteo de pasos.

**Traducciones.** Muchos ejercicios piden "traducir a LISP, Pascal u otro lenguaje". En el curso, la
traducción a Scheme coincide con escribir la función (se ubica en la sección de la Parte I que
corresponde); las que piden Pascal u otro lenguaje imperativo quedan fuera, aunque la idea que
ilustran (la recursión de cola como bucle) se cuenta en I 3.7 con el ejemplo ML-3-ej10.

**Lo que el libro no cubre del plan.** No tiene árboles binarios de búsqueda, árboles n-arios, listas
anidadas como árboles ni grafos: las secciones I 4.2 a I 4.5 y I 4.7 reciben casi nada de este
inventario y se llenan con los otros bancos y con L-99. Tampoco cubre el arranque rápido del capítulo
1 del curso (lo da Fixnum Days).

## 2. Licencia

| Material | Aviso (textual) | Fuente | Consecuencia |
|---|---|---|---|
| El libro completo (texto, figuras, ejercicios) | "Copyright © 1990 by Addison-Wesley Publishing Company, Inc. All rights reserved. No part of this publication may be reproduced, stored in a retrieval system, or transmitted, in any form or by any means, electronic, mechanical, photocopying, recording, or otherwise, without the prior written permission …" | Página de derechos, `00-front-matter.md` | **Todos los derechos reservados.** Solo se toman ideas: ningún enunciado, ejemplo ni párrafo se copia ni se traduce; los ejercicios del curso se escriben de cero, con otros datos, y se cita el origen ("Basado en MacLennan, ejercicio 3.64") |
| Copia local en `libros/` | — | `libros/README.md` | Copia personal de referencia, ignorada por git; nunca se publica en el sitio ni se enlaza desde él |

## 3. Inventario completo

Una fila por ítem, agrupadas por **capítulo del libro** y en el orden del texto (a diferencia de los
otros bancos, que agrupan por ubicación: aquí el orden importa porque muchas demostraciones encadenan
ejercicios anteriores). Prefijos de `id`:

- `ML-c.n`: ejercicio n del capítulo c (numeración del libro).
- `ML-c-ejk`: ejemplo resuelto k del capítulo c, numerado en el orden del texto y puesto antes de los
  ejercicios de su sección.

Columnas: **tipo** es ejercicio, ejemplo, demostración (probar una propiedad) o pregunta (explicar,
discutir, decidir sin programar); **dif.** de 1 a 3; **efectos** dice "puro" o qué efecto necesita
(imperativo en Pascal, mutación, E/S); **duplicado de** remite a otro ítem de este inventario (`ML-…`),
a L-99 (`L-99 Pnn`) o a ítems de los otros bancos: `HtDP2e-…`, `CS2500-…`, `CS017-…`, `C311-…` en
[htdp-indiana.md](htdp-indiana.md); `61A-…`, `PY-…` en [berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md);
`L…-ej…`, `P5-…` en [mit-6001.md](mit-6001.md); `UA…`, `UCO…`, `CHI-…`, `FRBA…`, `TEC-…` en
[cursos-en-castellano.md](cursos-en-castellano.md); `TSPL-…` en [tspl4.md](tspl4.md); `[?]` marca una
equivalencia dudosa. **ubicación** es una sección de la Parte I (`I N.M`), otra parte (`II`, `III`,
`IV`) o `fuera: razón`.

### Capítulo 1 — Funciones

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-1-ej1 | Evaluar paso a paso una expresión aritmética con variables, sustituyendo valores y reduciendo de izquierda a derecha; el valor no cambia con el orden | orden de evaluación | ejemplo | 1 | puro | — | I 2.2 | 04-chapter-1-functions.md |
| ML-1.1 | Rehacer la evaluación del ejemplo reduciendo primero la subexpresión derecha | orden de evaluación | ejercicio | 1 | puro | — | I 2.2 | 04-chapter-1-functions.md |
| ML-1-ej2 | Una seudofunción que modifica una variable no local hace que el valor de una suma dependa del orden de evaluación | orden de evaluación | ejemplo | 1 | asignación (contraejemplo no ejecutable) | — | I 2.2 | 04-chapter-1-functions.md |
| ML-1.2 | Mostrar cómo una misma expresión da valores distintos según el orden cuando hay asignaciones intercaladas | orden de evaluación | pregunta | 2 | asignación (contraejemplo no ejecutable) | — | I 2.2 | 04-chapter-1-functions.md |
| ML-1-ej3 | La subexpresión repetida se evalúa una sola vez: el árbol se vuelve un grafo acíclico porque una expresión vale siempre lo mismo en un contexto fijo | transparencia referencial | ejemplo | 1 | puro | — | I 2.3 | 04-chapter-1-functions.md |
| ML-1.3 | ¿Cambia algo el orden de evaluación al aplicar una función constante a una división por cero? | orden de evaluación | pregunta | 2 | puro | — | I 6.1 | 04-chapter-1-functions.md |
| ML-1-ej4 | Negación y disyunción definidas por enumeración (tabla completa) e implicación por composición; aplicar es sustituir | definición de funciones | ejemplo | 1 | puro | L-99 P46 | I 2.5 | 04-chapter-1-functions.md |
| ML-1.4 | Definir la conjunción enumerando sus valores para todas las entradas | definición por enumeración | ejercicio | 1 | puro | L-99 P46 | I 2.5 | 04-chapter-1-functions.md |
| ML-1-ej5 | Signo de un número y diferencia absoluta definidos por casos | definición por casos | ejemplo | 1 | puro | PY-sp18-hw08.sign | I 2.5 | 04-chapter-1-functions.md |
| ML-1-ej6 | Multiplicación de naturales definida recursivamente por sumas y evaluada por sustitución sucesiva | recursión sobre naturales | ejemplo | 1 | puro | — | I 2.6 | 04-chapter-1-functions.md |
| ML-1.5 | Evaluar 3×5 con la definición recursiva de la multiplicación, paso a paso | modelo de sustitución | ejercicio | 1 | puro | — | I 2.6 | 04-chapter-1-functions.md |
| ML-1.6 | Definir recursivamente la potencia de exponente natural a partir de la multiplicación | recursión sobre naturales | ejercicio | 1 | puro | — | I 1.8 | 04-chapter-1-functions.md |
| ML-1.7 | Extender la potencia a exponentes enteros (negativos incluidos) con una definición por casos | definición por casos | ejercicio | 2 | puro | — | I 2.5 | 04-chapter-1-functions.md |
| ML-1.8 | Definir la suma de un natural usando solo sucesor y predecesor | aritmética de Peano | ejercicio | 1 | puro | HtDP2e-ej-150 | I 1.8 | 04-chapter-1-functions.md |
| ML-1.9 | Extender esa suma a enteros cualesquiera | aritmética de Peano | ejercicio | 2 | puro | — | I 2.5 | 04-chapter-1-functions.md |
| ML-1.10 | Definir la división entera por un positivo usando solo resta y comparación | recursión sobre naturales | ejercicio | 2 | puro | FRBA08-G3-1.14 | I 1.8 | 04-chapter-1-functions.md |
| ML-1-ej7 | Definición implícita de la implicación por dos ecuaciones que debe cumplir | definición implícita | ejemplo | 2 | puro | — | I 2.7 | 04-chapter-1-functions.md |
| ML-1.11 | Probar que la definición explícita de la implicación satisface su definición implícita | razonamiento ecuacional | demostración | 2 | puro | — | I 2.7 | 04-chapter-1-functions.md |
| ML-1.12 | Probar con tablas de verdad que esa definición explícita es la única solución de la implícita | razonamiento ecuacional | demostración | 3 | puro | — | I 2.7 | 04-chapter-1-functions.md |
| ML-1-ej8 | Factorial escrito en varios lenguajes funcionales (la misma sesión en LISP, Scheme, ML, Miranda, FP) | panorama de lenguajes | ejemplo | 1 | puro | — | I 1.8 | 04-chapter-1-functions.md |
| ML-1-ej9 | Estructura de un programa funcional: actualizar un archivo maestro como función de entrada a salida, sin estado | interfaces manifiestas | ejemplo | 2 | puro (entrada y salida como valores) | — | I 2.4 | 04-chapter-1-functions.md |

### Capítulo 2 — Lenguajes aplicativos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-2-ej1 | El condicional como función de tres argumentos; ley que distribuye una función sobre un `if` y su prueba por casos | condicional | ejemplo | 1 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.1 | Completar la prueba de esa ley para el caso en que la condición es falsa | razonamiento ecuacional | demostración | 1 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.2 | Probar que dos `if` anidados equivalen a un condicional múltiple con conjunción; comparar ambos lados cuando la condición interna no está definida | razonamiento ecuacional | demostración | 2 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2-ej2 | Tipos atómicos (booleanos, enteros, reales, caracteres, cadenas) con sus operaciones y firmas | contratos | ejemplo | 1 | puro | — | I 2.8 | 05-chapter-2-applicative-languages.md |
| ML-2-ej3 | Las cinco primitivas de secuencias (vacía, anteponer, primero, resto, ¿vacía?) y las ecuaciones que las ligan | primitivas de listas | ejemplo | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.3 | Si el constructor agregara al final en vez de al principio, ¿qué selectores y discriminador serían naturales? | primitivas de listas | pregunta | 2 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.4 | Evaluar como juego de constructores la lista vacía, la unitaria y la concatenación; selectores, discriminadores y problemas que trae | primitivas de listas | pregunta | 2 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.5 | Mostrar que las secuencias forman el monoide libre generado por el tipo de sus elementos | álgebra | demostración | 3 | puro | — | fuera: álgebra abstracta (monoide libre) | 05-chapter-2-applicative-languages.md |
| ML-2-ej4 | `second` como composición de primero y resto; leyes de anteponer frente a primero y resto | primitivas de listas | ejemplo | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.6 | Mostrar que primero del resto del resto da el tercer elemento; qué debe cumplir la lista | `car`/`cdr` | ejercicio | 1 | puro | L-99 P03 | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.7 | Evaluar una cadena de selectores sobre una lista de listas y decir con palabras qué extrae | `car`/`cdr` | ejercicio | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.8 | Evaluar nueve aplicaciones de `cons` (algunas mal tipadas o ambiguas) o explicar por qué no se puede | `cons` | ejercicio | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.9 | Valor de anteponer un elemento a la lista vacía; efecto general | `cons` | ejercicio | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.10 | Valor de anteponer dos elementos a la vacía; ponerle nombre a esa función de dos argumentos | `cons` y `list` | ejercicio | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.11 | Decidir si siete valores pertenecen a los tipos indicados (entero, lista de enteros, lista de cadenas) | tipos | pregunta | 1 | puro | — | I 2.8 | 05-chapter-2-applicative-languages.md |
| ML-2-ej5 | Especificación algebraica (arquetipo) de las secuencias: sintaxis por firmas, semántica por ecuaciones | especificación | ejemplo | 2 | puro | — | I 2.8 | 05-chapter-2-applicative-languages.md |
| ML-2.12 | Decidir si siete fórmulas con primitivas tipadas están bien formadas y evaluarlas | tipos | ejercicio | 2 | puro | — | I 2.8 | 05-chapter-2-applicative-languages.md |
| ML-2.13 | Mostrar con reglas de reescritura que una lista de listas literal es igual a su forma con `cons` | `cons` y `list` | ejercicio | 1 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.14 | Explicar por qué cada lista debe escribirse de una sola manera como vacía o como `cons`; contradicción si no | primitivas de listas | pregunta | 2 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.15 | Probar que la lista vacía nunca es igual a un `cons`; qué hace falta suponer de los booleanos | razonamiento ecuacional | demostración | 2 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.16 | Probar que primeros distintos dan `cons` distintos | razonamiento ecuacional | demostración | 2 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.17 | Probar que restos distintos dan `cons` distintos | razonamiento ecuacional | demostración | 2 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.18 | Con los tres anteriores, probar que la representación de cada lista es única | razonamiento ecuacional | demostración | 3 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.19 | Derivar de las leyes de las primitivas que la vacía pertenece al tipo lista | especificación | demostración | 2 | puro | — | I 3.1 | 05-chapter-2-applicative-languages.md |
| ML-2.20 | Probar que el orden importa: anteponer x y luego y no da lo mismo que al revés | razonamiento ecuacional | demostración | 2 | puro | — | I 3.8 | 05-chapter-2-applicative-languages.md |
| ML-2.21 | Probar desde las leyes que el primero de una lista literal es su primer elemento | razonamiento ecuacional | demostración | 1 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.22 | Lo mismo para el resto | razonamiento ecuacional | demostración | 1 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2.23 | Lo mismo para anteponer un elemento a una lista literal | razonamiento ecuacional | demostración | 1 | puro | — | I 2.7 | 05-chapter-2-applicative-languages.md |
| ML-2-ej6 | Pragmática del tipo lista: las cuatro primitivas cuestan tiempo constante y `cons` es la más cara; límites admisibles de una implementación | rendimiento | ejemplo | 1 | puro | — | I 3.10 | 05-chapter-2-applicative-languages.md |
| ML-2.24 | Definir el tipo lista de enteros con sus cuatro primitivas en Pascal u otro lenguaje imperativo | representación | ejercicio | 2 | imperativo (punteros) | — | fuera: pide un lenguaje imperativo | 05-chapter-2-applicative-languages.md |
| ML-2-ej7 | El problema de las secuencias infinitas: una lista que se contiene a sí misma y la definición inductiva de longitud | listas infinitas | ejemplo | 2 | puro | — | I 6.3 | 05-chapter-2-applicative-languages.md |
| ML-2.25 | Mostrar que suponer una lista igual a `cons` de sí misma no contradice las leyes y que sería no vacía | listas infinitas | demostración | 3 | puro | — | I 6.3 | 05-chapter-2-applicative-languages.md |
| ML-2.26 | Probar por inducción que la longitud definida recursivamente cuenta los elementos | inducción | demostración | 2 | puro | — | I 6.8 | 05-chapter-2-applicative-languages.md |
| ML-2.27 | Explicar por qué una cantidad finita de `cdr` llega siempre a la vacía en una lista finita | inducción | pregunta | 2 | puro | — | I 6.8 | 05-chapter-2-applicative-languages.md |
| ML-2.28 | Probar que la multiplicidad importa (x:S distinto de x:x:S); por qué falla con la especificación débil; contraejemplo | razonamiento ecuacional | demostración | 3 | puro | — | I 3.8 | 05-chapter-2-applicative-languages.md |

### Capítulo 3 — Procesamiento aplicativo de secuencias

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-3-ej1 | `elt`: el i-ésimo elemento de una lista, derivado preguntando qué casos se resuelven de inmediato; traza de una llamada | selección | ejemplo | 1 | puro | L-99 P03 | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.1 | Trazar el cuarto elemento de una lista de cinco cadenas | selección | ejercicio | 1 | puro | L-99 P03 | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.2 | Trazar el tercer elemento de una lista de pares | selección | ejercicio | 1 | puro | L-99 P03 | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.3 | Trazar el cuarto elemento de una lista construida con `cons` | selección | ejercicio | 1 | puro | — | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.4 | Simplificar `elt` aplicado a un `cons` sabiendo que el índice es mayor que 1 | razonamiento ecuacional | ejercicio | 1 | puro | — | I 2.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.5 | Simplificar `elt` de dos `cons` con índice n+2 | razonamiento ecuacional | ejercicio | 1 | puro | — | I 2.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.6 | Evaluar la selección de un elemento por índice en una lista de pares | selección | ejercicio | 1 | puro | — | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.7 | Escribir la longitud de una lista como definición condicional | reducción | ejercicio | 1 | puro | L-99 P04 | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.8 | Pasar esa definición de longitud a Scheme | reducción | ejercicio | 1 | puro | ML-3.7 | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej2 | `cat` (concatenar) derivado por casos sobre el primer argumento; trazas y prueba de corrección por inducción | concatenación | ejemplo | 1 | puro | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.9 | Explicar la diferencia entre `cons` y concatenar mirando sus firmas | concatenación | pregunta | 1 | puro | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.10 | Trazar la concatenación de dos listas de cadenas | concatenación | ejercicio | 1 | puro | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.11 | Trazar la concatenación con la lista vacía a la derecha | concatenación | ejercicio | 1 | puro | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.12 | Trazar la concatenación de dos listas de pares | concatenación | ejercicio | 1 | puro | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.13 | Trazar la concatenación cuando el primer argumento no es una lista (caso indefinido) | concatenación | ejercicio | 1 | puro (error esperado) | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.14 | Probar que concatenar S y T equivale a anteponer uno por uno los elementos de S a T | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.15 | Probar que la vacía es neutra para concatenar y que concatenar es asociativa | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.16 | Probar que la longitud de una concatenación es la suma de longitudes y dónde quedan los elementos | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.17 | Definir `pertenece?` y trazar dos llamadas | selección | ejercicio | 1 | puro | — | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.18 | Probar por inducción que `pertenece?` es verdadero si y solo si el elemento está en alguna posición | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.19 | Probar que pertenecer a una concatenación es pertenecer a una u otra parte | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.20 | Definir `assoc` sobre una lista de pares: el segundo del primer par cuya clave coincide | funciones finitas | ejercicio | 1 | puro | — | I 3.9 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.21 | Definir `trans2`: dos listas de igual largo a lista de pares (cremallera) | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.22 | ¿Qué da `assoc` de la i-ésima clave sobre la cremallera de dos listas, si las claves son distintas? Probarlo | inducción | demostración | 3 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.23 | Definir `indsubst`: la lista con su i-ésimo elemento reemplazado | selección | ejercicio | 1 | puro | — | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.24 | Pasar `indsubst` a Scheme | selección | ejercicio | 1 | puro | ML-3.23 | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.25 | Pasar `indsubst` a Pascal u otro lenguaje imperativo | traducción | ejercicio | 1 | imperativo (Pascal) | ML-3.23 | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.26 | Probar por inducción que `indsubst` cambia la posición indicada y deja las demás | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.27 | Probar cuatro propiedades de `indsubst`: longitud, sobrescritura, conmutación en posiciones distintas, concatenación | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.28 | Reemplazar la primera aparición de un valor por otro | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.29 | Reemplazar todas las apariciones (en el primer nivel) de un valor por otro | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.30 | Enunciar y probar propiedades útiles de ese reemplazo | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.31 | Reemplazar cada aparición de un valor por una lista que se injerta en su lugar | transformar | ejercicio | 2 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej3 | `suma` de una lista de números como reducción; caso base y por qué la suma de la vacía es 0 | reducción | ejemplo | 1 | puro | — | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.32 | Analizar el costo de una versión de `suma` que pregunta la longitud; cómo lograr lo mismo más barato | rendimiento | pregunta | 1 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.33 | Pasar `suma` a Scheme | reducción | ejercicio | 1 | puro | ML-3-ej3 | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.34 | Definir `producto` de una lista; justificar el valor para la vacía y probar que es correcto | reducción | ejercicio | 1 | puro | — | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.35 | Probar propiedades de `suma` (resto, `cons`, concatenación, `indsubst`) y las análogas de `producto` | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.36 | Definir `append` de una lista de listas (concatenarlas todas); valor para la vacía; identidades | reducción | ejercicio | 2 | puro | — | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.37 | Reducción por conjunción de una lista de booleanos; su firma | reducción | ejercicio | 1 | puro | — | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.38 | Reducción por disyunción: especificar, definir y probar | reducción | ejercicio | 1 | puro | — | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.39 | Reducción por resta desde la derecha y por qué da diferencias alternadas | reducción | ejercicio | 2 | puro | — | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.40 | Mínimo de una lista de números; ¿es una reducción?; qué hacer con la vacía | reducción | ejercicio | 1 | puro | UA-P03-E1a | I 3.4 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.41 | Aplicar a una lista una serie de reemplazos dados como lista de pares | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.42 | Reemplazar los valores de una lista por los correspondientes de otra (dos listas paralelas) | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej4 | `map-sin`: aplicar una función fija a cada elemento, derivado por casos; sus leyes | transformar | ejemplo | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.43 | Pasar `map-sin` a Scheme | transformar | ejercicio | 1 | puro | ML-3-ej4 | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.44 | Probar que la definición de `map-sin` cumple sus ecuaciones de especificación | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.45 | Probar que `map-sin` da la lista de los senos, elemento por elemento | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.46 | Probar que `map-sin` distribuye sobre la concatenación (homomorfismo de monoides) | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.47 | Probar cinco identidades de `map-sin` con primero, resto, longitud, índice e `indsubst` | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.48 | Elevar al cuadrado cada elemento de una lista | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.49 | Raíz cuadrada de cada elemento; qué identidades valen y dónde un lado está definido y el otro no | transformar | ejercicio | 2 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.50 | Producto de cada sublista de una lista de listas | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.51 | Producto elemento a elemento de dos vectores, componiendo cremallera y productos | transformar | ejercicio | 2 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.52 | Pasar el producto elemento a elemento a Scheme, con sus auxiliares | transformar | ejercicio | 1 | puro | ML-3.51 | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.53 | Mostrar que sumar el producto elemento a elemento da el producto interno | transformar | ejercicio | 1 | puro | TEC-EX-23 | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.54 | Diferencias alternadas de cada sublista de una lista de listas | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.55 | Diferencia elemento a elemento de dos vectores | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.56 | Mostrar que una composición dada calcula la suma de los cuadrados de las diferencias (mínimos cuadrados) | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej5 | `intervalo`: la lista de enteros de m a n, primero especificada y luego definida recursivamente | generar | ejemplo | 1 | puro | L-99 P22 | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.57 | Probar propiedades de `intervalo`: longitud, primero, resto, concatenación de tramos contiguos | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.58 | Pasar `intervalo` a Scheme | generar | ejercicio | 1 | puro | L-99 P22 | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.59 | Mostrar que dos intervalos opuestos conmutan al concatenarse; para qué serviría | generar | pregunta | 2 | puro | — | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.60 | Probar las fórmulas de la suma de 1..n, de sus cuadrados y del producto (factoriales) | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.61 | Definir recursivamente la otra especificación de `intervalo` y comparar identidades | generar | ejercicio | 2 | puro | — | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.62 | Variante decreciente de `intervalo` cuando m > n; ventajas de cada versión | generar | ejercicio | 1 | puro | L-99 P22 | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.63 | Sublista de la posición m a la n; qué hacer si m > n o n excede la longitud | selección | ejercicio | 2 | puro | L-99 P18 | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.64 | Mezclar dos listas ordenadas en una ordenada; probar que la definición dada es correcta | generar | ejercicio | 2 | puro | HtDP2e-ej-394, UCO-P4-E12, TSPL-12.2-ej1 | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.65 | Mezcla ordenada que elimina repetidos (unión de conjuntos ordenados) | conjuntos | ejercicio | 2 | puro | TSPL-12.3.3 [?] | I 3.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.66 | Pasar la mezcla ordenada a Scheme | generar | ejercicio | 1 | puro | ML-3.64 | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.67 | Mezclar ordenadamente todas las listas de una lista de listas; su firma | reducción | ejercicio | 2 | puro | — | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.68 | Eliminar repetidos de una lista ordenada; ¿importa si es ascendente o descendente? | transformar | ejercicio | 1 | puro | L-99 P08 | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.69 | `distl` y `distr`: emparejar un valor con cada elemento, a izquierda o a derecha; firmas y prueba | transformar | ejercicio | 1 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.70 | Último, todos menos el último y agregar al final, usando solo primero, resto y `cons` | selección | ejercicio | 1 | puro | L-99 P01 | I 3.2 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.71 | Rotar una lista un lugar a izquierda y a derecha sin recursión nueva; probar propiedades | concatenación | ejercicio | 1 | puro | L-99 P19 | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.72 | Transponer una matriz representada como lista de filas | transformar | ejercicio | 3 | puro | TEC-EX-23, 61A-H5.8 | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.73 | Diferencias hacia adelante de una lista (aproximación de la derivada) a partir de funciones ya definidas | transformar | ejercicio | 2 | puro | — | I 3.5 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej6 | `iguales?` para listas, por casos sobre ambas, y su especificación | igualdad | ejemplo | 1 | puro | — | I 3.6 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.74 | Por qué una conjunción que evalúa ambos argumentos recorre toda la lista aunque los primeros difieran; arreglarlo | orden de evaluación | pregunta | 2 | puro | — | I 6.1 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.75 | Caso base: una lista vacía es igual a sí misma según `iguales?` | inducción | demostración | 1 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.76 | Paso inductivo: si vale para listas más cortas vale para S | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.77 | Armar la prueba de que listas iguales dan verdadero | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.78 | Caso base de la recíproca: verdadero con la vacía implica igualdad | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.79 | Paso inductivo de la recíproca | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.80 | Armar la prueba de la recíproca | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.81 | Unir ambas direcciones: `iguales?` cumple su especificación | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej7 | `invertir` ingenuo con agregar al final; conteo de pasos que muestra costo cuadrático | rendimiento | ejemplo | 1 | puro | L-99 P05 | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.82 | Pasar `invertir` ingenuo a Scheme, con agregar al final | concatenación | ejercicio | 1 | puro | L-99 P05 | I 3.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.83 | Pasar `invertir` ingenuo a Pascal | traducción | ejercicio | 1 | imperativo (Pascal) | ML-3.82 | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.84 | Probar propiedades de `invertir`: longitud, agregar al final, involución, primero y resto, índices, concatenación | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej8 | `invertir` con acumulador (función auxiliar de dos argumentos): costo lineal | acumuladores | ejemplo | 1 | puro | L-99 P05 | I 3.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.85 | Pasar `invertir` con acumulador a Scheme | acumuladores | ejercicio | 1 | puro | ML-3-ej8 | I 3.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.86 | Pasar `invertir` con acumulador a Pascal | traducción | ejercicio | 1 | imperativo (Pascal) | ML-3.85 | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.87 | Probar las mismas propiedades para la versión con acumulador; comparar la dificultad de las pruebas | inducción | demostración | 3 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej9 | Análisis detallado de tiempo: costo de cada primitiva y ecuación de recurrencia de `invertir` | rendimiento | ejemplo | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.88 | Análisis detallado de tiempo del `invertir` ingenuo | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.89 | Análisis detallado de tiempo de concatenar | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.90 | Análisis de tiempo de otras funciones del capítulo o de los ejercicios | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.91 | Análisis de espacio de las dos versiones de `invertir` | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.92 | Análisis de espacio de concatenar | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej10 | Recursión de cola: `elt` no hace nada tras la llamada; concatenar reescrito con auxiliares iterativas (y su versión imperativa con `goto`) | recursión de cola | ejemplo | 2 | puro (la versión imperativa es contraejemplo) | — | I 3.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.93 | Por qué no interesa el esquema de recursión en que no se hace nada antes de la llamada | recursión de cola | pregunta | 2 | puro | — | I 3.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.94 | ¿Es recursiva de cola la longitud escrita en ML-3.7? Si no, hacerla con acumulador | recursión de cola | ejercicio | 1 | puro | L-99 P04 | I 3.7 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.95 | Explicar por qué en la versión imperativa de la auxiliar de concatenar hay que invertir el orden de dos asignaciones | traducción | pregunta | 2 | asignación | — | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.96 | Reescribir la versión Pascal de concatenar con `while` en vez de `goto` | traducción | ejercicio | 1 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.97 | Eliminar las funciones auxiliares de esa versión Pascal | traducción | ejercicio | 1 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.98 | Pasar `invertir` con acumulador a Pascal y volverlo iterativo | traducción | ejercicio | 1 | imperativo (Pascal) | ML-3.86 | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.99 | Comparar tiempos de las versiones recursiva e iterativa de concatenar con distintos costos de llamada y de `cons`; conclusiones | rendimiento | pregunta | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.100 | Comparar el espacio de las versiones recursiva e iterativa de concatenar (registros de activación frente a celdas) | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.101 | Probar una ley de concatenar con `cons` para la versión iterativa | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.102 | Probar que la longitud de la concatenación iterativa es la suma de longitudes | inducción | demostración | 2 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.103 | Estrategia alternativa: probar que la versión iterativa da lo mismo que la recursiva y heredar sus propiedades | inducción | demostración | 3 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.104 | Probar que las dos versiones de `invertir` dan siempre el mismo resultado | inducción | demostración | 3 | puro | — | I 6.8 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3-ej11 | Copiar o compartir: los datos aplicativos nunca se modifican, así que las listas pueden compartir colas; cuándo una implementación puede destruir en lugar de copiar | compartir estructura | ejemplo | 2 | puro (la versión destructiva es contraejemplo) | — | I 4.3 | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.105 | En qué orden evaluar los argumentos de una concatenación para que `indsubst` destructivo no obligue a copiar | compartir estructura | pregunta | 3 | mutación | — | II | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.106 | Escribir un `indsubst` destructivo | mutación | ejercicio | 2 | mutación | ML-3.23 | II | 06-chapter-3-applicative-sequence-processing.md |
| ML-3.107 | Escribir en Pascal esa concatenación de modo que el `indsubst` destructivo sea seguro | traducción | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 06-chapter-3-applicative-sequence-processing.md |

### Capítulo 4 — Procesamiento aplicativo de conjuntos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-4-ej1 | Arquetipo de conjuntos finitos: vacío, `agregar`, `pertenece?`, cardinal; en qué se diferencian de las listas (sin orden ni multiplicidad) | conjuntos | ejemplo | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.1 | Discutir la combinación que falta: agregados con orden pero sin multiplicidad | conjuntos | pregunta | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.2 | Probar que el vacío nunca es igual a agregar un elemento | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.3 | Calcular con las reglas de reducción si un número pertenece a un conjunto literal | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.4 | Conjunto unitario más unión como constructores alternativos: ¿alcanzan?, ¿qué problemas traen? | conjuntos | pregunta | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.5 | Pasar a reglas de reescritura la especificación del cardinal y calcular el de un conjunto de tres | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.6 | Mostrar que el axioma de extensionalidad implica las leyes de idempotencia y conmutación de `agregar` | especificación | demostración | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4.7 | Mostrar con un contraejemplo que las listas no cumplen la extensionalidad | conjuntos | pregunta | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.8 | Pasar a reglas de reescritura la especificación de subconjunto y evaluar un caso | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.9 | Mostrar que unión e intersección forman un retículo distributivo (idempotencia, conmutatividad, asociatividad, absorción, distributividad) | álgebra de conjuntos | demostración | 3 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.10 | Probar ocho propiedades de la diferencia de conjuntos con unión, intersección y vacío | álgebra de conjuntos | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.11 | Probar que agregar y luego unir es lo mismo que unir y luego agregar | álgebra de conjuntos | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.12 | Probar cómo se comporta la intersección con un conjunto al que se agregó un elemento | álgebra de conjuntos | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.13 | Probar que agregar un elemento equivale a agregarlo después de quitarlo | álgebra de conjuntos | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.14 | Probar que todo conjunto no vacío es agregar un elemento a otro que no lo contiene | especificación | demostración | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4.15 | Probar lo mismo con el cardinal uno menor (base de la inducción sobre conjuntos) | especificación | demostración | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4.16 | Probar por inducción en el cardinal la caracterización de subconjunto | inducción | demostración | 3 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.17 | Caracterizar subconjunto por la intersección y probar que equivale a las otras definiciones | conjuntos | demostración | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.18 | Lo mismo con la unión | conjuntos | demostración | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.19 | Probar que el cardinal de la unión más el de la intersección es la suma de cardinales | álgebra de conjuntos | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.20 | Desarrollar un arquetipo para multiconjuntos | especificación | ejercicio | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej2 | Usos de conjuntos: convertir una lista en conjunto; vocabulario de un texto; palabras comunes a dos textos | conjuntos | ejemplo | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.21 | Probar que la conversión de lista a conjunto conserva la pertenencia | conjuntos | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.22 | Pensar una aplicación útil de los conjuntos finitos y programarla | conjuntos | ejercicio | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.23 | Comparar estos conjuntos con los conjuntos de Pascal | conjuntos | pregunta | 1 | puro | — | fuera: pide conocer Pascal | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej3 | Prototipo de conjuntos como listas con repetidos: `agregar` es `cons`, `pertenece?`, intersección y unión | conjuntos | ejemplo | 1 | puro | HtDP2e-ej-160 | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.24 | Escribir recursivamente el cardinal (sin contar repetidos) | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.25 | Escribir recursivamente la diferencia de conjuntos | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.26 | Unión que no agrega repetidos, sin recursión nueva | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.27 | Escribir recursivamente `subconjunto?` | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.28 | Pasar intersección, diferencia y subconjunto a Scheme | conjuntos | ejercicio | 1 | puro | ML-4.25, ML-4.27 | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.29 | Prototipo completo de conjuntos sobre listas sin repetidos | conjuntos | ejercicio | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej4 | Tipado en lenguajes aplicativos: tipos abstractos, representación y por qué el cliente no debe ver la lista | contratos | ejemplo | 1 | puro | — | I 2.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej5 | Prueba de que el prototipo cumple el arquetipo, con inducción sobre la longitud de la lista (caso de la unión) | inducción | ejemplo | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.30 | Probar que el prototipo cumple que agregar nunca da vacío | conjuntos | demostración | 1 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.31 | Probar que nada pertenece al vacío en el prototipo | conjuntos | demostración | 1 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.32 | Probar por inducción la ley de pertenencia a un conjunto con un elemento agregado | inducción | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.33 | Probar que el cardinal de ML-4.24 cumple su especificación | inducción | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.34 | Completar el caso que falta de la prueba de la intersección | inducción | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.35 | Probar que la diferencia del prototipo cumple su especificación | inducción | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.36 | Probar que el subconjunto del prototipo cumple su especificación | inducción | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.37 | Probar que el cardinal no distingue listas con la misma extensión | especificación | demostración | 3 | puro | — | fuera: especificación algebraica (contextos extensionales) | 07-chapter-4-applicative-set-processing.md |
| ML-4.38 | Mostrar que subconjunto no distingue listas con la misma extensión | especificación | demostración | 3 | puro | — | fuera: especificación algebraica (contextos extensionales) | 07-chapter-4-applicative-set-processing.md |
| ML-4.39 | Probar que la igualdad de conjuntos es un contexto extensional | especificación | demostración | 3 | puro | — | fuera: especificación algebraica (contextos extensionales) | 07-chapter-4-applicative-set-processing.md |
| ML-4.40 | Probar lo mismo para subconjunto propio | especificación | demostración | 3 | puro | — | fuera: especificación algebraica (contextos extensionales) | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej6 | Análisis de mejor y peor caso de las operaciones del prototipo (pertenencia, intersección) | rendimiento | ejemplo | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.41 | Completar el análisis de mejor caso de la intersección cuando m > n | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.42 | Mejor y peor caso de la diferencia | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.43 | Mejor y peor caso de subconjunto | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.44 | Mejor y peor caso de la igualdad de conjuntos | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.45 | Por qué el subconjunto propio ingenuo hace tres pruebas de subconjunto; diseñar uno más eficiente | rendimiento | ejercicio | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.46 | Estimar el costo de la unión | rendimiento | ejercicio | 1 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.47 | Análisis detallado de tiempo de la pertenencia | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.48 | Análisis detallado de las demás operaciones de conjuntos | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.49 | Analizar el costo de la implementación sin repetidos de ML-4.29 | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej7 | Funciones de elección: `alguno` y `quitar` dan un elemento y el resto; mínimo y ordenamiento de un conjunto con orden total | conjuntos | ejemplo | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.50 | Definir pertenencia, unión y subconjunto con `alguno` | conjuntos | ejercicio | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.51 | Convertir un conjunto en lista con `alguno` y `quitar` | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.52 | Comparar dos listas en orden lexicográfico | igualdad | ejercicio | 2 | puro | — | I 3.6 | 07-chapter-4-applicative-set-processing.md |
| ML-4.53 | Probar que dos especificaciones del mínimo son equivalentes | especificación | demostración | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4.54 | Implementar el mínimo de un conjunto y probar que cumple su especificación | conjuntos | ejercicio | 2 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.55 | Escribir y justificar un axioma para el mínimo del vacío | contratos | pregunta | 2 | puro | — | I 2.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.56 | Probar que la implementación dada del mínimo cumple su especificación | inducción | demostración | 3 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.57 | Probar que dos especificaciones de ordenar son equivalentes | especificación | demostración | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4.58 | Ordenar un conjunto extrayendo el mínimo repetidamente; probar y nombrar el método (selección) | ordenamiento | ejercicio | 2 | puro | FRBA08-G3-1.27 | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.59 | Otro prototipo de ordenar y su prueba de corrección | ordenamiento | ejercicio | 3 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.60 | Vocabulario común de dos textos, ordenado | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.61 | Máximo de un conjunto | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.62 | Los elementos de un conjunto en orden ascendente | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.63 | Imagen de un conjunto de números por la función seno | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.64 | Producto cartesiano de dos conjuntos; probar y estimar el costo | conjuntos | ejercicio | 2 | puro | HtDP2e-ej-387 | I 3.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.65 | Comparar el costo de dos implementaciones del producto cartesiano (con mínimo y con ordenar) | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej8 | Arquetipo de funciones finitas (tablas): vacía, extender, sobrescribir, restringir, aplicar, dominio | funciones finitas | ejemplo | 1 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.66 | Escribir sin mirar las reglas de reescritura de las tablas literales en términos de vacía y extender | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.67 | Explicar por qué esas reglas obligan a que las claves de una tabla literal sean distintas | funciones finitas | pregunta | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.68 | Resumir con palabras cada propiedad del arquetipo de tablas | funciones finitas | pregunta | 1 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.69 | ¿Extender lo restringido devuelve la tabla original? Probar o refutar | funciones finitas | pregunta | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.70 | Probar cuatro leyes que combinan sobrescribir, aplicar y restringir | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.71 | Convertir recursivamente una lista de pares en tabla, con prioridad para los primeros | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.72 | Probar que extender conmuta con claves distintas y que sobrescribir dos veces deja la última | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.73 | Probar leyes de extender, aplicar y restringir sobre tablas literales | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.74 | Especificar e implementar el recorrido (rango) de una tabla | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.75 | Probar que el rango de una tabla literal es el conjunto de sus valores | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.76 | Restringir una tabla a las claves de un conjunto; implementar según los axiomas dados | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.77 | Implementar quitar una clave a partir de esa restricción y probarlo | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.78 | Probar la ley de la restricción sobre una tabla literal | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4.79 | Superponer una tabla sobre otra (la primera manda en las claves comunes) | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.80 | Propiedades algebraicas de la superposición: conmutativa, asociativa, neutro | funciones finitas | pregunta | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej9 | Tabla de frecuencias de las palabras de un texto por el método de diferencias; versión con valor por omisión | funciones finitas | ejemplo | 1 | puro | CHI-T11-1, UA06-C4-E4, TSPL-12.4-ej1 | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.81 | Estimar el costo de buscar con valor por omisión | rendimiento | ejercicio | 1 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.82 | Estimar el costo de la tabla de frecuencias, con sobrescritura lineal o constante | rendimiento | ejercicio | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.83 | Imagen de un conjunto por una tabla | funciones finitas | ejercicio | 1 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.84 | Composición de dos tablas; qué hacer con valores de una que no son claves de la otra | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.85 | Inversa de una tabla inyectiva; por qué solo si es inyectiva | funciones finitas | ejercicio | 2 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.86 | Probar que invertir dos veces da la original y la inversa de una composición | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 07-chapter-4-applicative-set-processing.md |
| ML-4-ej10 | Prototipo de tablas como listas de pares: extender es `cons`, aplicar busca el primer par, dominio | funciones finitas | ejemplo | 1 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.87 | Completar la definición recursiva de quitar una clave | funciones finitas | ejercicio | 1 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |
| ML-4.88 | Estimar el costo de quitar una clave en ese prototipo | rendimiento | ejercicio | 1 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.89 | Probar que el prototipo de tablas cumple el arquetipo, extensionalidad incluida | especificación | demostración | 3 | puro | — | fuera: especificación algebraica | 07-chapter-4-applicative-set-processing.md |
| ML-4.90 | Proponer una sobrescritura de tiempo constante compatible con la búsqueda dada | rendimiento | pregunta | 2 | puro | — | I 3.10 | 07-chapter-4-applicative-set-processing.md |
| ML-4.91 | Tablas con dispersión (*hashing*) sobre un acceso por índice de tiempo constante; estimar costos | representación | ejercicio | 3 | vectores (acceso constante) | — | II | 07-chapter-4-applicative-set-processing.md |
| ML-4.92 | Arquetipo y prototipo de relaciones finitas (listas de pares) | funciones finitas | ejercicio | 3 | puro | — | I 3.9 | 07-chapter-4-applicative-set-processing.md |

### Capítulo 5 — Procesamiento aplicativo de árboles

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-5-ej1 | Productos de tipos: pares y tuplas con selectores; registro de personal (nombre, tarifa, horas) y cálculo del sueldo | registros | ejemplo | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.1 | Emparejar elementos correspondientes de dos listas como pares; diferencia con `trans2` | registros | ejercicio | 1 | puro | ML-3.21 | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.2 | Probar que la igualdad de pares se deduce de la igualdad de sus componentes | razonamiento ecuacional | demostración | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.3 | Total de las tarifas horarias de una lista de registros de personal | registros | ejercicio | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.4 | Seleccionar la i-ésima componente de una tupla por índice; por qué choca con el tipado estático | tipos | pregunta | 3 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.5 | Una función que devuelve la izquierda o la derecha de un par según un número viola el tipado estático: explicar | tipos | pregunta | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.6 | Probar por inducción que dos tuplas son iguales si y solo si lo son componente a componente | inducción | demostración | 2 | puro | — | I 6.8 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.7 | Qué otras identidades cumplen los registros de personal | registros | pregunta | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.8 | Probar que construir con la componente i reemplazada y luego seleccionarla devuelve el valor nuevo | razonamiento ecuacional | demostración | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.9 | Racionales como registro: constructor que reduce con el MCD; suma, resta, producto, cociente y opuesto | registros | ejercicio | 2 | puro | PY-sp22-lab12.rational, TEC-EX-16 | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej2 | Sumas de tipos (variantes etiquetadas): enteros aumentados con un valor de error; el cociente devuelve número o mensaje | variantes | ejemplo | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.10 | Explicar el arquetipo de la igualdad para sumas de tipos | variantes | pregunta | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.11 | Cómo saber si el cociente devolvió un número o un mensaje; ejemplos | variantes | ejercicio | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.12 | Suma de enteros aumentados que propaga el error | variantes | ejercicio | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.13 | Expandir la declaración de un tipo enumerado (colores) en sus ecuaciones y simplificarlas | variantes | ejercicio | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.14 | Definir el tipo 1+1 y compararlo con los booleanos | variantes | pregunta | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.15 | Completar la implementación de sumas de tipos mediante pares (etiqueta, valor) | variantes | ejercicio | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej3 | Tipos recursivos: la lista como suma de vacía y par (elemento, lista); su arquetipo derivado de la declaración | tipos recursivos | ejemplo | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.16 | Mostrar el isomorfismo T×(U+V) ≅ (T×U)+(T×V) con dos funciones inversas | álgebra de tipos | ejercicio | 3 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.17 | Mostrar que T es isomorfo a T×1 | álgebra de tipos | ejercicio | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.18 | Verificar una definición de concatenar que usa la operación "reemplazar el resto" (sin mutación) | tipos recursivos | demostración | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.19 | Implementar `indsubst` con "reemplazar el primero" y "reemplazar el resto" | tipos recursivos | ejercicio | 2 | puro | ML-3.23 | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.20 | Valores típicos del tipo "entero o caja de otro valor del tipo"; escribir su arquetipo | tipos recursivos | ejercicio | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.21 | Arquetipo del tipo "cero o sucesor": los naturales en unario | tipos recursivos | ejercicio | 2 | puro | CS017-F17-HW1-4 | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.22 | Declarar el tipo de los árboles binarios con enteros en las hojas | árboles binarios | ejercicio | 1 | puro | — | I 4.2 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.23 | Declarar el tipo de las fórmulas del cálculo proposicional | árboles de expresión | ejercicio | 2 | puro | L-99 P47 | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej4 | Patrones formales y definiciones por ecuaciones: deconstruir un par en el parámetro; `elt` y los racionales reescritos así | coincidencia de patrones | ejemplo | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.24 | Mostrar que un parámetro con patrón de tupla equivale a deconstruir el argumento en el cuerpo | coincidencia de patrones | pregunta | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.25 | Pasar una definición por ecuaciones con patrones a un condicional explícito con discriminadores y selectores | coincidencia de patrones | ejercicio | 2 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.26 | Con patrones, sumar dos enteros aumentados que son legales (indefinida si alguno es error) | coincidencia de patrones | ejercicio | 1 | puro | — | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.27 | Extenderla para devolver error si algún argumento lo es | coincidencia de patrones | ejercicio | 1 | puro | ML-5.12 | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.28 | Rehacer los racionales de ML-5.9 con patrones | coincidencia de patrones | ejercicio | 2 | puro | ML-5.9 | I 4.1 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej5 | Notaciones de expresiones aritméticas: infija, prefija, posfija y sus gramáticas | árboles de expresión | ejemplo | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej6 | Representar expresiones como árboles (constante, identificador, monádica, diádica) y describir representaciones con tipos recursivos | árboles de expresión | ejemplo | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.29 | Escribir una gramática para las secuencias en notación prefija | árboles de expresión | ejercicio | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.30 | Pasar la declaración del árbol de expresión a un tipo de Pascal o Ada | traducción | ejercicio | 1 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 08-chapter-5-applicative-tree-processing.md |
| ML-5.31 | Explicar cómo representar esos árboles con listas de LISP | árboles de expresión | pregunta | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej7 | De árbol a notación posfija: definición por ecuaciones y por condicional | árboles de expresión | ejemplo | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.32 | Comparar la legibilidad de las dos definiciones de árbol a posfija | árboles de expresión | pregunta | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.33 | Trazar la conversión a posfija de un árbol dado | árboles de expresión | ejercicio | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.34 | Pasar la conversión a posfija a Scheme | árboles de expresión | ejercicio | 1 | puro | ML-5-ej7 | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.35 | De árbol a notación prefija | árboles de expresión | ejercicio | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.36 | Tamaño de un árbol de expresión (constantes, identificadores y operadores) | árboles de expresión | ejercicio | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.37 | Altura de un árbol de expresión (una hoja tiene altura cero) | árboles de expresión | ejercicio | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.38 | De árbol a expresión infija con todos los paréntesis | árboles de expresión | ejercicio | 2 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.39 | Lo mismo con los paréntesis mínimos según la precedencia | árboles de expresión | ejercicio | 3 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej8 | Evaluar árboles: primero solo constantes, después con identificadores buscados en un contexto (tabla) | evaluador de expresiones | ejemplo | 1 | puro | TSPL-3.5-ej6 [?] | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.40 | Trazar la evaluación de un árbol de constantes | evaluador de expresiones | ejercicio | 1 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.41 | Pasar el evaluador de árboles de constantes a Scheme | evaluador de expresiones | ejercicio | 1 | puro | ML-5-ej8 | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.42 | Reescribir como condicional el evaluador con contexto | evaluador de expresiones | ejercicio | 1 | puro | — | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.43 | Pasar el evaluador con contexto a Scheme | evaluador de expresiones | ejercicio | 2 | puro | ML-5.42 | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.44 | Trazar la evaluación de un árbol con identificadores en un contexto dado | evaluador de expresiones | ejercicio | 1 | puro | — | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.45 | De notación posfija a árbol, simulando la pila con una lista | árboles de expresión | ejercicio | 3 | puro | — | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.46 | De notación prefija a árbol | árboles de expresión | ejercicio | 2 | puro | — | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.47 | Evaluador de expresiones posfijas: convertir a árbol y evaluar | evaluador de expresiones | ejercicio | 2 | puro | — | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.48 | De infija a árbol con el algoritmo de precedencia (pilas de operadores y operandos como listas) | árboles de expresión | ejercicio | 3 | puro | — | I 10 | 08-chapter-5-applicative-tree-processing.md |
| ML-5-ej9 | Unificación de dos árboles de expresión con variables: sustituciones como tablas, derivación por casos y prueba de corrección | unificación | ejemplo | 3 | puro | TSPL-12.10-ej1, HtDP2e-ej-432 [?] | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.49 | Aplicar una sustitución (tabla de variables a árboles) a un árbol | unificación | ejercicio | 2 | puro | — | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.50 | Explicar por qué el caso de dos constantes ya está cubierto | unificación | pregunta | 2 | puro | — | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.51 | Unificar de derecha a izquierda: escribir la ecuación del caso diádico | unificación | ejercicio | 2 | puro | — | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.52 | Unificar las dos ramas por separado: qué operación sobre tablas combina los resultados | unificación | pregunta | 3 | puro | — | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.53 | Pasar el algoritmo de unificación a Scheme | unificación | ejercicio | 3 | puro | ML-5-ej9, TSPL-12.10-ej1 | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.54 | Tabla con la cantidad de apariciones de cada identificador en un árbol de expresión | árboles de expresión | ejercicio | 2 | puro | — | I 4.6 | 08-chapter-5-applicative-tree-processing.md |
| ML-5.55 | Aplicar una regla de transformación L ⇒ R a una fórmula por unificación (o informar fracaso) | unificación | ejercicio | 3 | puro | — | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.56 | Dar dos fórmulas que una sustitución cruzada dada unifica | unificación | pregunta | 2 | puro | — | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.57 | Agregar la verificación de ocurrencia al unificador | unificación | ejercicio | 3 | puro | TSPL-12.10-ej1 | IV | 08-chapter-5-applicative-tree-processing.md |
| ML-5.58 | Prueba de corrección del unificador: caso base sin sustituciones | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.59 | Prueba: caso de una variable ligada en ambas sustituciones | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.60 | Prueba: caso de una variable ligada solo en la sustitución final | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.61 | Prueba: casos de dos variables que no pueden ocurrir | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.62 | Prueba: el caso de dos constantes no puede ocurrir | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.63 | Prueba: paso inductivo del caso monádico | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.64 | Prueba: paso inductivo del caso diádico | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.65 | Armar con los siete anteriores la prueba de la primera propiedad | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |
| ML-5.66 | Probar la segunda propiedad: si el unificador falla no hay unificador más general | unificación | demostración | 3 | puro | — | fuera: prueba de corrección de la unificación | 08-chapter-5-applicative-tree-processing.md |

### Capítulo 6 — Funciones de orden superior

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-6-ej1 | De `map-sin` y `map-cuadrado` a `map`: la función que se aplica pasa a ser un argumento; arquetipo de `map` | `map` | ejemplo | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.1 | Con `map`, aplicar seno a cada elemento de una matriz | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.2 | Con `map`, elevar al cuadrado cada elemento de un arreglo de tres dimensiones | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.3 | Con `map`, los primeros elementos de una lista de listas | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.4 | Con `map`, convertir cada lista de una lista de listas en conjunto | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.5 | Con `map`, negar cada elemento de una matriz booleana | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.6 | Invertir cada lista de una lista de listas | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.7 | Factorial de cada número de una lista | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.8 | Cardinales de una lista de conjuntos | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.9 | Para una lista de árboles de expresión, cuáles son constantes | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.10 | Valores de una lista de árboles constantes | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.11 | Números de empleado de una lista de registros | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.12 | Probar desde el arquetipo leyes de `map`: vacía, longitud, concatenación | inducción | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.13 | Para cuatro identidades de `map`, dónde está definido cada lado y que coinciden cuando ambos lo están | inducción | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej2 | Abstracción funcional: la notación x ↦ E (el `lambda`), funciones anónimas como `doble` y `sucesor`; `map` definido con ella | `lambda` | ejemplo | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.14 | Probar que aplicar una abstracción a su variable devuelve el cuerpo (regla de cancelación) | reducción β | demostración | 2 | puro | — | I 6.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.15 | Fórmula explícita de `map` con abstracción funcional; cómo se lee | `lambda` | ejercicio | 2 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.16 | Trazar `map` del cuadrado sobre (1 2 3) | `map` | ejercicio | 1 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.17 | Probar que el prototipo de `map` cumple su arquetipo | inducción | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.18 | Escribir en Scheme seis expresiones con `map` (cuadrados de una matriz, primeros elementos, …) | `map` | ejercicio | 1 | puro | ML-6.1…ML-6.11 | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.19 | `map` aplicado a `map` y a una lista de funciones trigonométricas: qué valor tiene y cómo se usa | currificación | ejercicio | 3 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.20 | Funcional que intercambia los argumentos de una función binaria | currificación | ejercicio | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.21 | `map` iterativo con recursión de cola | recursión de cola | ejercicio | 2 | puro | — | I 5.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.22 | Trazar `map` con cinco abstracciones (sumar uno, uno menos, recíproco, …) | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.23 | Trazar `map` con otras cinco abstracciones (mitad, comparación, lista unitaria, …) | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.24 | Con `map` y `lambda`: sumar 0,5; grados a radianes; duplicar en par; ¿no negativo?; conjunto unitario; quitar un valor de cada conjunto | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.25 | Recíproco de cada elemento de una matriz | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.26 | Matriz booleana de blancos a partir de una matriz de caracteres | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.27 | `distl` y `distr` con `map` y `lambda` | `lambda` | ejercicio | 1 | puro | ML-3.69 | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.28 | Efecto de mapear "el i-ésimo elemento" sobre una lista de listas | `lambda` | pregunta | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.29 | Buscar una misma clave en cada tabla de una lista de tablas | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.30 | Aplicar una tabla a cada elemento de una lista (por qué `map` no sirve directamente) | `lambda` | ejercicio | 1 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.31 | `fmap`: el `map` de las tablas, que devuelve una función sobre listas | `map` | ejercicio | 2 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6.32 | `smap`: dada una lista, la función que selecciona los elementos de una lista de índices | `map` | ejercicio | 2 | puro | — | I 5.2 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej3 | Secciones de operadores binarios: sumar uno, duplicar, anteponer cero; tabla de secciones útiles | secciones | ejemplo | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.33 | Trazar `map` con cinco secciones (sumar uno, recíproco, anteponer, pertenecer, …) | secciones | ejercicio | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.34 | Trazar `map` con otras cuatro secciones, una de ellas sobre pares | secciones | ejercicio | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.35 | Justificar el significado de cada sección de la tabla | secciones | ejercicio | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.36 | Rehacer ML-6.24 a ML-6.32 con secciones, o decir cuándo no se puede | secciones | ejercicio | 2 | puro | ML-6.24…ML-6.32 | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej4 | Currificación: funciones de un argumento que devuelven funciones; ventajas y desventajas de currificar todo | currificación | ejemplo | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.37 | Funcional `currificar` de una función binaria y su firma | currificación | ejercicio | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6.38 | Funcional `descurrificar` y su firma | currificación | ejercicio | 1 | puro | — | I 5.3 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej5 | `filtrar` con un predicado: positivos de una lista; arquetipo y lemas | filtrar | ejemplo | 1 | puro | — | I 5.4 | 09-chapter-6-higher-order-functions.md |
| ML-6.39 | Probar uno de los lemas de `filtrar` | inducción | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.40 | Mostrar que la pertenencia definida con `filtrar` es correcta | filtrar | demostración | 2 | puro | — | I 5.4 | 09-chapter-6-higher-order-functions.md |
| ML-6.41 | Sin recursión, las listas no vacías de una lista de listas | filtrar | ejercicio | 1 | puro | — | I 5.4 | 09-chapter-6-higher-order-functions.md |
| ML-6.42 | Sin recursión, cuántos ceros tiene una lista | filtrar | ejercicio | 1 | puro | — | I 5.4 | 09-chapter-6-higher-order-functions.md |
| ML-6.43 | Los conjuntos no vacíos de una lista de conjuntos | filtrar | ejercicio | 1 | puro | — | I 5.4 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej6 | Composición de funciones; programas como tuberías de `map` y `filtrar` | componer | ejemplo | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.44 | Definir `componer` en Scheme | componer | ejercicio | 1 | puro | TSPL-2.6.2 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.45 | Probar que la composición es asociativa | razonamiento ecuacional | demostración | 1 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.46 | Quitar de una lista los números menores que 0 o mayores que 99 | componer | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.47 | Raíz cuadrada de los elementos no negativos | componer | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.48 | Primer carácter no blanco de una lista de caracteres | componer | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.49 | Empleados actuales con tarifa horaria mayor que 100 | componer | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.50 | Mostrar que `distl` es `map` de una composición de secciones | componer | demostración | 1 | puro | ML-3.69 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.51 | Definir `distr` con `map`, composición y secciones | componer | ejercicio | 1 | puro | ML-3.69 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.52 | Mostrar que una composición de `filtrar`, `map` y primero implementa `assoc` | componer | demostración | 2 | puro | ML-3.20 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.53 | Producto elemento a elemento con `map`, producto y emparejar | componer | ejercicio | 1 | puro | ML-3.51 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.54 | Mostrar que una composición dada calcula la distancia euclídea | componer | demostración | 1 | puro | UA-P01-E6a | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.55 | Producto interno sin recursión, con suma, producto elemento a elemento y composición | componer | ejercicio | 1 | puro | ML-3.53 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.56 | Mostrar que mapear dos veces es mapear la composición; dominios; uso para optimizar | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.57 | Extender la composición a tablas (funciones finitas) mezcladas con funciones | componer | ejercicio | 3 | puro | ML-4.84 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej7 | Construcción: aplicar varias funciones al mismo argumento (f;g); tabla de valores trigonométricos | construcción | ejemplo | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.58 | Mostrar que otra construcción da la tabla traspuesta | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.59 | Definir la construcción en Scheme | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.60 | Mostrar que dividir la construcción (suma; longitud) da el promedio | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.61 | Mostrar que una composición con construcción da las primeras diferencias | construcción | ejercicio | 2 | puro | ML-3.73 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.62 | Probar que componer una construcción con g distribuye g en cada componente | razonamiento ecuacional | demostración | 1 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.63 | Probar que izquierda y derecha recuperan las componentes de una construcción | razonamiento ecuacional | demostración | 1 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.64 | Identidades entre constructores, selectores y construcción para un tipo producto | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.65 | Identidades análogas para un tipo suma de productos | razonamiento ecuacional | demostración | 3 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.66 | Mostrar que una conjunción de dos secciones prueba si un número está entre 2 y 100 | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.67 | Con construcción, probar si un número es 28, 29, 30 o 31 | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.68 | Arquetipo y prototipo del producto directo de funciones (f×g sobre pares); diagrama de flujo de datos | construcción | ejercicio | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.69 | Definir el producto directo de funciones en Scheme | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.70 | Producto directo a partir de la construcción | construcción | ejercicio | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.71 | Construcción a partir del producto directo (con la diagonal x ↦ (x, x)) | construcción | ejercicio | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.72 | Probar cómo se componen dos productos directos | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.73 | Probar cómo se compone un producto directo con una construcción | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.74 | Identidades de izquierda y derecha con el producto directo; dónde un lado está definido y el otro no | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej8 | Definiciones a nivel de funciones: promedio y sueldo sin nombrar los datos; funciones de varios niveles | estilo sin argumentos | ejemplo | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.75 | Mostrar que dos definiciones del sueldo son equivalentes; ventajas de cada una | estilo sin argumentos | pregunta | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.76 | Aumentar 10 % la tarifa de cada registro de personal | construcción | ejercicio | 1 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.77 | Mostrar que dos definiciones a nivel de funciones equivalen a la original | estilo sin argumentos | demostración | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.78 | Lo mismo para otra definición del sueldo | estilo sin argumentos | demostración | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.79 | Mostrar que `distl` se escribe con `map` y una construcción de varios niveles | estilo sin argumentos | demostración | 2 | puro | ML-3.69 | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.80 | Mejorar con funciones de varios niveles la legibilidad de dos filtros encadenados | estilo sin argumentos | ejercicio | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6.81 | Funcional que "eleva" una función binaria al nivel de las funciones: (f g h) ↦ f∘(g;h) | estilo sin argumentos | ejercicio | 2 | puro | — | I 5.5 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej9 | El funcional de reducción: reducir por la derecha, por la izquierda y en árbol; suma, producto y `append` como reducciones | plegar | ejemplo | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.82 | Definir la reducción por la derecha en Scheme | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.83 | Mostrar que la definición de la reducción por la izquierda es correcta | inducción | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.84 | Mostrar que la reducción por mitades toma tiempo logarítmico en paralelo (si partir es constante) | plegar | ejercicio | 3 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.85 | Implementar partir una lista en dos mitades | plegar | ejercicio | 2 | puro | afín a L-99 P17 | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.86 | Probar que la reducción por mitades distribuye sobre la concatenación si la operación es asociativa | inducción | demostración | 3 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.87 | Mostrar que suma, producto, conjunción, disyunción, `append` y subconjunto son reducciones | plegar | ejercicio | 1 | puro | ML-3.34…ML-3.38 | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.88 | Unión de todos los conjuntos de una lista, también si la lista es vacía | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.89 | Mostrar que reducir por suma el `map` del producto de los pares da el producto interno | plegar | ejercicio | 1 | puro | 61A-H5.8 | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej10 | Acumulación por izquierda y por derecha (con valor inicial); actualizar un archivo maestro con un archivo de novedades | plegar | ejemplo | 2 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.90 | Mostrar que suma, diferencias alternadas, producto, conjunción, disyunción, `append` e `invertir` son acumulaciones | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.91 | Definir las dos acumulaciones en Scheme | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.92 | Por qué no hay una acumulación que corresponda a la reducción por mitades | plegar | pregunta | 2 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.93 | Probar que el prototipo de la acumulación por izquierda cumple su arquetipo | inducción | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.94 | Sumas parciales de una lista con acumulación; variante para productos parciales | plegar | ejercicio | 2 | puro | ML-7.32 | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.95 | Agregar a un conjunto todos los elementos de una lista | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.96 | Con acumulación, anteponer a T los elementos de S en orden inverso | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.97 | Definir `map` como acumulación por la derecha | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.98 | En un archivo de personal: total de horas y tarifa horaria promedio | plegar | ejercicio | 1 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej11 | Funciones constantes: `const`; la longitud como suma de unos | funciones constantes | ejemplo | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.99 | Definir la función constante en Scheme | funciones constantes | ejercicio | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.100 | Una lista de blancos del mismo largo que una palabra | funciones constantes | ejercicio | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.101 | Con `intervalo` y lo anterior, n blancos | funciones constantes | ejercicio | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.102 | ¿Tiene valor la constante 1 aplicada a 1/0? | orden de evaluación | pregunta | 2 | puro | ML-1.3 | I 6.1 | 09-chapter-6-higher-order-functions.md |
| ML-6.103 | Probar identidades de la función constante con composición y construcción | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.104 | ¿Vale en general que componer una constante con f da la constante? Dominios de cada lado | funciones constantes | pregunta | 2 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.105 | Mostrar que componer con (const k; I) es fijar el primer argumento (una sección) | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.106 | Explicar e ilustrar que `first + 1` puede leerse como uso de varios niveles o como función elevada | estilo sin argumentos | pregunta | 2 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej12 | Construcción condicional `cond(p, f, g)`; la tabla de frecuencias de un texto respecto de una lista de palabras | construcción condicional | ejemplo | 2 | puro | ML-4-ej9 | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.107 | Mostrar que una acumulación con construcción condicional completa la tabla de frecuencias | construcción condicional | demostración | 2 | puro | ML-4-ej9 | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.108 | Definir el funcional `cond(p, f, g)` en Scheme | construcción condicional | ejercicio | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.109 | Nombres de los empleados actuales y de los anteriores que siguen vivos | construcción condicional | ejercicio | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.110 | Mostrar que reemplazar todas las apariciones se escribe con `map` y construcción condicional | construcción condicional | demostración | 1 | puro | ML-3.29 | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.111 | Definir el reemplazo por una lista injertada con orden superior | construcción condicional | ejercicio | 2 | puro | ML-3.31 | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.112 | Definir los reemplazos por lista de pares con acumulación y reemplazo simple | construcción condicional | ejercicio | 2 | puro | ML-3.41 | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.113 | Definir los reemplazos por listas paralelas con lo anterior | construcción condicional | ejercicio | 1 | puro | ML-3.42 | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.114 | Definir `filtrar` como acumulación de una construcción condicional | construcción condicional | ejercicio | 2 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6-ej13 | Suma funcional f+g y alternancia (aplicar f o g según la etiqueta del valor); el condicional con prueba previa | álgebra de programas | ejemplo | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.115 | Probar una identidad de la suma funcional con inyecciones | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.116 | Definir la operación que quita la etiqueta de un valor de T+T, implementarla con un condicional y probar una identidad | variantes | ejercicio | 2 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.117 | Probar que la alternancia es quitar etiqueta después de la suma funcional | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.118 | Probar que los prototipos de suma y alternancia cumplen sus arquetipos | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.119 | Probar cómo se componen dos sumas funcionales | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.120 | Probar cómo se compone una alternancia con una suma | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.121 | Probar que componer f con una alternancia distribuye f | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.122 | Probar una identidad con la inversa de la inyección izquierda; casos con un lado indefinido | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.123 | Probar dos identidades de suma y alternancia con la inyección izquierda | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.124 | Probar que la alternancia es una alternancia de identidades después de una suma | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.125 | Probar que sumar identidades es la identidad y alternar inyecciones también | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.126 | Mostrar que toda función sobre una suma se descompone por sus dos inyecciones | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.127 | Explicar la firma del condicional con prueba previa | álgebra de programas | pregunta | 2 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.128 | Archivo de pares (nombre, tarifa) con tarifa 0 para los empleados anteriores | construcción condicional | ejercicio | 1 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.129 | Mostrar que `cond(p, f, g)` se obtiene del condicional con prueba previa y la alternancia | construcción condicional | demostración | 2 | puro | — | I 5.7 | 09-chapter-6-higher-order-functions.md |
| ML-6.130 | Probar una identidad de alternancia compuesta con un condicional con prueba previa | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.131 | Probar que componer f con un condicional con prueba previa entra en la rama | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.132 | Probar cómo se compone un condicional con prueba previa con g a la derecha | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.133 | Probar que componer con h a la derecha distribuye h en prueba y ramas | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.134 | Probar una identidad de la prueba previa con una suma de predicados | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.135 | Probar que la alternancia se expresa con prueba previa e inversas de inyecciones | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.136 | Probar lo mismo para la suma funcional | álgebra de programas | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6-ej14 | Funcionales definidos recursivamente: `map` como ecuación entre funciones y su despliegue en una alternancia infinita | funcionales recursivos | ejemplo | 3 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.137 | Mostrar con dos funciones inversas el isomorfismo de tipos que usa el despliegue | álgebra de tipos | demostración | 3 | puro | — | fuera: álgebra de programas al estilo FP de Backus | 09-chapter-6-higher-order-functions.md |
| ML-6.138 | Descripción funcional de `map` que coincida exactamente con su definición recursiva | funcionales recursivos | ejercicio | 3 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.139 | Mostrar que una ecuación funcional dada describe la acumulación por derecha | funcionales recursivos | demostración | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.140 | Mostrar que una ecuación funcional dada describe la reducción por izquierda | funcionales recursivos | demostración | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.141 | Derivar la ecuación análoga para la reducción por derecha | funcionales recursivos | ejercicio | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.142 | Derivar la ecuación análoga para la acumulación por izquierda | funcionales recursivos | ejercicio | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.143 | Evaluar expresiones posfijas con una acumulación cuyo acumulador es la pila | funcionales recursivos | ejercicio | 2 | puro | ML-5.47 | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.144 | Mostrar que una definición funcional recursiva de emparejar es correcta | funcionales recursivos | demostración | 2 | puro | ML-5.1 | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.145 | Funcional `mientras` (iterar f mientras valga p): firma, definición, despliegue, y con él `map`, `filtrar`, acumulaciones, `intervalo`, … | funcionales recursivos | ejercicio | 3 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.146 | Generador `gen(F, x) n` = lista de x, F x, F² x, …: firma, definición y usos | funcionales recursivos | ejercicio | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.147 | Funcional `rep` (aplicar f hasta agotar la lista): firma, definición, longitud con `rep`, relación con `mientras` y `gen` | funcionales recursivos | ejercicio | 3 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.148 | Ventajas y desventajas de reemplazar `map`, reducciones y acumulaciones por `mientras` | funcionales recursivos | pregunta | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.149 | Proponer un funcional útil sobre listas: arquetipo, ejemplos, prototipo y prueba | funcionales recursivos | ejercicio | 3 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |
| ML-6.150 | Diseñar una biblioteca de funcionales para árboles: `map`, reducciones y acumulaciones | plegar | ejercicio | 3 | puro | — | I 5.6 | 09-chapter-6-higher-order-functions.md |
| ML-6.151 | Funcionales para conjuntos finitos y tablas | funcionales recursivos | ejercicio | 2 | puro | — | I 5.8 | 09-chapter-6-higher-order-functions.md |

### Capítulo 7 — Estructuras de datos infinitas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-7-ej1 | Conjuntos recursivos como funciones características: pertenencia, unión, intersección, complemento y diferencia como predicados; qué operaciones dejan de ser computables | funciones como datos | ejemplo | 2 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.1 | Mostrar que cada definición del prototipo de conjuntos recursivos cumple el arquetipo | funciones como datos | demostración | 2 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.2 | Pasar a Scheme los conjuntos como funciones características | funciones como datos | ejercicio | 1 | puro | ML-7-ej1 | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.3 | `agregar` sobre conjuntos recursivos, con o sin las operaciones ya definidas | funciones como datos | ejercicio | 1 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.4 | Producto cartesiano de conjuntos recursivos | funciones como datos | ejercicio | 1 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.5 | El conjunto recursivo de los x con seno negativo | funciones como datos | ejercicio | 1 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.6 | Concatenación de dos conjuntos de secuencias: r pertenece si se parte en s de S y t de T (probar todos los cortes) | búsqueda | ejercicio | 3 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.7 | Arquetipo y prototipo de conjuntos cofinitos (complemento finito) | funciones como datos | ejercicio | 3 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej2 | Extensión e intensión: el conjunto de los conjuntos que no se contienen y la evaluación que no termina | funciones como datos | ejemplo | 2 | puro | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.8 | Definir en Scheme ese conjunto y ver qué pasa al preguntar si se contiene | no terminación | pregunta | 2 | puro (no termina) | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7.9 | El conjunto de los conjuntos que se contienen: ¿se contiene? Explicar | no terminación | pregunta | 2 | puro (no termina) | — | I 5.7 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej3 | Gramáticas reconocedoras: lenguajes como conjuntos de secuencias, concatenación, alternativa, clausura; la gramática de las expresiones aritméticas | analizadores | ejemplo | 3 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.10 | Probar que la concatenación distribuye sobre la unión | razonamiento ecuacional | demostración | 2 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.11 | Probar que la secuencia vacía es neutra para la concatenación de lenguajes | razonamiento ecuacional | demostración | 1 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.12 | Pasar a Scheme el prototipo de gramáticas y probarlo con las expresiones aritméticas | analizadores | ejercicio | 3 | puro | ML-7-ej3 | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.13 | Funcionales para definiciones recursivas por izquierda y por derecha (factor = término operador término …) | analizadores | ejercicio | 3 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.14 | Mostrar que la definición iterativa de factor equivale a la recursiva por izquierda | analizadores | demostración | 2 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.15 | Operador "uno o más E separados por D" (una reducción gramatical) | analizadores | ejercicio | 2 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.16 | Tiempo en el peor caso de reconocer una concatenación | rendimiento | ejercicio | 3 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.17 | Tiempo en el peor caso de reconocer la clausura positiva | rendimiento | ejercicio | 3 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.18 | Gramática reconocedora de nombres de ruta de un sistema operativo | analizadores | ejercicio | 2 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.19 | Gramática de identificadores (letra seguida de letras o dígitos) que no sean palabras reservadas | analizadores | ejercicio | 2 | puro | afín a L-99 P96 | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.20 | Reconocedores que informan por qué fallan, con un operador que corta la vuelta atrás | analizadores | ejercicio | 3 | puro | — | I 5.9 | 10-chapter-7-infinite-data-structures.md |
| ML-7.21 | Tipo abstracto de análisis: los operadores devuelven un árbol o la causa del fracaso | analizadores | ejercicio | 3 | puro | — | III | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej4 | Secuencias recursivamente enumerables: una lista infinita como función de los naturales; naturales, cuadrados, primos | listas infinitas | ejemplo | 1 | puro | PY-fa19-disc11.naturals | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.22 | Corregir el resto de una secuencia enumerable para que no exponga el índice 0 | listas infinitas | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.23 | Qué propiedades de las listas finitas no valen para las enumerables y viceversa | listas infinitas | pregunta | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.24 | Probar que el prototipo de secuencias enumerables cumple su arquetipo | listas infinitas | demostración | 2 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.25 | Pasar ese prototipo a Scheme | listas infinitas | ejercicio | 1 | puro | ML-7-ej4 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.26 | Fórmula finita para la lista infinita de cuadrados | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.27 | Fórmula finita para la lista infinita de factoriales | listas infinitas | ejercicio | 1 | puro | PY-fa19-disc11.factorials-fibs | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.28 | Fórmula finita para las potencias de x | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.29 | Trasponer una lista infinita de listas infinitas | listas infinitas | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.30 | Emparejar dos listas infinitas | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.31 | Diferencias elemento a elemento de dos listas infinitas de números | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.32 | Sumas parciales de una lista infinita | listas infinitas | ejercicio | 2 | puro | PY-fa19-lab12.partial-sums, 61A-H11.1d | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.33 | Mostrar que una composición dada calcula las primeras diferencias de una lista infinita | listas infinitas | demostración | 1 | puro | ML-6.61 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.34 | Qué dan las diferencias de las sumas parciales; probar la identidad | listas infinitas | demostración | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.35 | Lista infinita de los términos (o sumas parciales) de la serie de la exponencial | listas infinitas | ejercicio | 2 | puro | PY-fa19-disc11.exp, 61A-H11.X1 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.36 | Pasar la serie de la exponencial a Scheme | listas infinitas | ejercicio | 1 | puro | ML-7.35 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.37 | Reales computables como listas infinitas de racionales que convergen: suma, resta, producto; comparaciones aproximadas | listas infinitas | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.38 | Versiones infinitas de `distl`, `distr`, `fmap`, `smap`, reemplazos, etc. con `map` | listas infinitas | ejercicio | 2 | puro | ML-6.27, ML-6.31, ML-6.32 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.39 | `gen F x` = x, F x, F² x, …; ¿simplifica los ejercicios anteriores? | listas infinitas | ejercicio | 1 | puro | ML-6.146 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.40 | Reemplazar el k-ésimo elemento de una lista infinita | listas infinitas | ejercicio | 1 | puro | ML-3.23 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.41 | Secuencias enumerables que pueden terminar: arquetipo y prototipo | listas infinitas | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.42 | Gramáticas generativas: unión de dos lenguajes enumerables (intercalar) | listas infinitas | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.43 | Concatenación de dos lenguajes enumerables (recorrer los pares en diagonal) | listas infinitas | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.44 | El lenguaje enumerable de una sola secuencia | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.45 | Opcional (S?) sobre lenguajes enumerables | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.46 | Clausura positiva sobre lenguajes enumerables | listas infinitas | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.47 | Clausura de Kleene sobre lenguajes enumerables | listas infinitas | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.48 | ¿Se puede definir la diferencia de lenguajes enumerables? Explicar | listas infinitas | pregunta | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.49 | Pasar las operaciones sobre lenguajes enumerables a Scheme | listas infinitas | ejercicio | 3 | puro | ML-7.42…ML-7.47 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej5 | Definición recursiva de datos: los naturales como 0 antepuesto al `map` del sucesor sobre sí mismos; evaluación perezosa frente a ansiosa de su primer elemento | evaluación diferida | ejemplo | 2 | puro | — | I 6.2 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej6 | Fibonacci como lista infinita definida en términos de sí misma (con emparejar y sumar) | listas infinitas | ejemplo | 2 | puro | PY-fa19-disc11.factorials-fibs | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej7 | Árbol binario infinito de todas las cadenas binarias y el `map` sobre árboles infinitos | listas infinitas | ejemplo | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej8 | Problema de Hamming: los números de factores 2, 3 y 5 en orden, mezclando tres listas infinitas; con qué orden de evaluación termina | listas infinitas | ejemplo | 2 | puro | 61A-H11.1e | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.50 | Probar desde el arquetipo que los naturales cumplen su ecuación recursiva | inducción | demostración | 2 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.51 | Probar que la lista constante k cumple "k antepuesto a sí misma" | inducción | demostración | 1 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.52 | Probar por inducción que la definición recursiva de la lista de Fibonacci es correcta | inducción | demostración | 2 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.53 | Tipo del árbol binario infinito y firma de su `map`; comentarios | listas infinitas | pregunta | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.54 | Probar que un camino de izquierdas y derechas en ese árbol da la cadena binaria invertida | inducción | demostración | 3 | puro | — | I 6.8 | 10-chapter-7-infinite-data-structures.md |
| ML-7.55 | Trazar el cálculo de la lista de múltiplos de 3 del problema de Hamming | listas infinitas | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.56 | Rehacer cuadrados, factoriales, potencias y la exponencial como definiciones recursivas de listas | listas infinitas | ejercicio | 2 | puro | ML-7.26…ML-7.28, ML-7.35 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.57 | Polvo de Cantor: estructura recursiva con los extremos de los segmentos en el límite | fractales | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.58 | Los extremos de la aproximación n del polvo de Cantor (lista infinita de aproximaciones) | fractales | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.59 | Lista infinita de las longitudes de las aproximaciones; su límite | fractales | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.60 | Variante de la curva de Koch con cuadrados: describir los primeros pasos | fractales | ejercicio | 1 | puro (sin gráficos) | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.61 | Estructura recursiva con las coordenadas de todos los vértices de esa curva | fractales | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.62 | Lista infinita de las aproximaciones finitas de la curva | fractales | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.63 | Lista infinita de los perímetros de las aproximaciones; su límite | fractales | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.64 | Lista infinita de las áreas de las aproximaciones; su límite | fractales | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej9 | Expresiones diferidas: una lista de unos como par diferido de 1 y sí misma; `delay` y `force` en Scheme | evaluación diferida | ejemplo | 1 | puro | L21-ej19 | I 6.2 | 10-chapter-7-infinite-data-structures.md |
| ML-7.65 | Mostrar la evaluación de primero y segundo de la lista de unos diferida | evaluación diferida | ejercicio | 1 | puro | L21-ej19 | I 6.2 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej10 | Flujos: `cons` con cola diferida; naturales como flujo; `map` sobre flujos sin caso base | flujos | ejemplo | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.66 | Quitar el azúcar de flujos y expresiones diferidas en la definición de `map` sobre flujos | flujos | ejercicio | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.67 | Por qué `map` sobre flujos no tiene caso base | flujos | pregunta | 1 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.68 | Los múltiplos de 2, 3 y 5 del problema de Hamming como flujos | flujos | ejercicio | 2 | puro | 61A-H11.1e | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej11 | Fibonacci recursivo sobre una lista infinita: costo exponencial sin memorizar y lineal con flujos que se fuerzan una sola vez | evaluación diferida | ejemplo | 2 | puro | TSPL-3.2.4 [?] | I 6.2 | 10-chapter-7-infinite-data-structures.md |
| ML-7.69 | Explicar en detalle por qué ese Fibonacci es exponencial | evaluación diferida | pregunta | 2 | puro | — | I 6.2 | 10-chapter-7-infinite-data-structures.md |
| ML-7.70 | Fibonacci con flujos en Scheme | flujos | ejercicio | 1 | puro | PY-fa19-disc11.factorials-fibs | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.71 | `filtrar` sobre flujos | flujos | ejercicio | 1 | puro | L21-ej18 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.72 | Reducciones parciales por la derecha sobre listas; ¿existe la análoga sobre flujos? | flujos | ejercicio | 3 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.73 | Acumulaciones parciales por la izquierda sobre flujos | flujos | ejercicio | 2 | puro | ML-7.32 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.74 | Acumulaciones parciales por la izquierda sobre listas | plegar | ejercicio | 2 | puro | ML-6.94 | I 5.6 | 10-chapter-7-infinite-data-structures.md |
| ML-7.75 | Acumulaciones parciales por la derecha sobre listas | plegar | ejercicio | 2 | puro | — | I 5.6 | 10-chapter-7-infinite-data-structures.md |
| ML-7.76 | Generador de flujos análogo a `gen` | flujos | ejercicio | 1 | puro | ML-7.39 | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7-ej12 | Programa interactivo como transformador de flujos: un sistema de directorios que lee órdenes y produce respuestas | flujos | ejemplo | 3 | E/S (teclado y pantalla como flujos) | — | II | 10-chapter-7-infinite-data-structures.md |
| ML-7.77 | `map` sobre flujos que pueden terminar | flujos | ejercicio | 2 | puro | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.78 | Que el ejecutor de órdenes devuelva un error si el nombre no está y un aviso al borrar uno inexistente | flujos | ejercicio | 2 | puro (órdenes como lista) | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.79 | Tratar órdenes ilegales con una "orden de error" | flujos | ejercicio | 2 | puro (órdenes como lista) | — | I 6.3 | 10-chapter-7-infinite-data-structures.md |
| ML-7.80 | Sistema de directorios que toma el directorio inicial de un archivo y lo guarda al terminar | E/S | ejercicio | 3 | E/S (archivos y teclado) | — | II | 10-chapter-7-infinite-data-structures.md |
| ML-7.81 | Procedimiento de salida que acepte un flujo que termina | E/S | ejercicio | 2 | E/S (pantalla) | — | II | 10-chapter-7-infinite-data-structures.md |
| ML-7.82 | Flujo del teclado que termina al escribir una cadena de fin | E/S | ejercicio | 2 | E/S (teclado) | — | II | 10-chapter-7-infinite-data-structures.md |
| ML-7.83 | Discutir la legibilidad del programa interactivo completo | E/S | pregunta | 1 | E/S | — | II | 10-chapter-7-infinite-data-structures.md |

### Capítulo 8 — Completitud del cálculo lambda

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-8-ej1 | Identificadores ligados y libres en notaciones conocidas (conjuntos, sumatorias, integrales, derivadas): sitio de ligadura, alcance, renombrar sin cambiar el significado | variables libres y ligadas | ejemplo | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.1 | En varias expresiones, marcar cada aparición como sitio de ligadura, ligada o libre, y dibujar los alcances | variables libres y ligadas | ejercicio | 1 | puro | C311-a2-11 [?] | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.2 | Decidir si un renombre indicado cambia el significado de cada expresión | variables libres y ligadas | ejercicio | 2 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej2 | Gramática del cálculo lambda (variable, abstracción, aplicación) y convenciones para omitir paréntesis | sintaxis lambda | ejemplo | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.3 | ¿Cuáles de estas expresiones genera la gramática sin azúcar? | sintaxis lambda | ejercicio | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.4 | ¿Cuáles son legales con las abreviaturas? Reescribirlas sin azúcar | sintaxis lambda | ejercicio | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej3 | Reglas de renombre (α) y de sustitución (β); la captura de variables y cómo se evita | reducción β | ejemplo | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.5 | Aplicar o rechazar renombres indicados en cinco abstracciones | sustitución | ejercicio | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.6 | Decidir si se puede aplicar la regla de sustitución y reducir, renombrando antes si hace falta | reducción β | ejercicio | 2 | puro | — | I 6.5 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej4 | Forma normal: reducir hasta que no quede redex; un término sin forma normal (autoaplicación) | forma normal | ejemplo | 1 | puro | — | I 6.5 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.7 | Decidir si tres expresiones están en forma normal y reducirlas si no | forma normal | ejercicio | 1 | puro | — | I 6.5 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.8 | Reducir a forma normal una expresión con funciones aplicadas a abstracciones | forma normal | ejercicio | 2 | puro | — | I 6.5 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.9 | Con numerales de Church dados (cero a tres) y la suma, reducir sumas a forma normal | numerales de Church | ejercicio | 2 | puro | 61A-H4.X2, C311-a3-6 | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej5 | Varios parámetros por currificación y abreviaturas (`let`, operadores infijos) que se traducen al cálculo puro | currificación | ejemplo | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej6 | Cálculo lambda tipado: tipos en los parámetros y reglas de formación | lambda tipado | ejemplo | 3 | puro | — | fuera: cálculo lambda tipado (solo en el recuadro Haskell/ML) | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.10 | Escribir los esquemas de renombre y sustitución para el cálculo tipado | lambda tipado | ejercicio | 3 | puro | — | fuera: cálculo lambda tipado | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej7 | Booleanos como funciones de selección: verdadero, falso, `if`, `no`, `y`; prueba de sus propiedades por reducción | booleanos de Church | ejemplo | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.11 | Definir la disyunción y verificar su tabla de verdad | booleanos de Church | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.12 | Definir la igualdad de booleanos, su tabla y su prueba | booleanos de Church | ejercicio | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.13 | Probar las demás propiedades de los booleanos codificados | booleanos de Church | demostración | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej8 | Pares codificados: `par`, `izquierda`, `derecha`; funciones no currificadas sobre tuplas | pares de Church | ejemplo | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.14 | Mostrar que `derecha` de un par reduce a su segunda componente | pares de Church | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.15 | Igualdad de pares a partir de igualdades de sus componentes | pares de Church | ejercicio | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.16 | Probar que los pares codificados cumplen el arquetipo del producto | pares de Church | demostración | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.17 | Redefinir los operadores booleanos de varios argumentos sin currificar | pares de Church | ejercicio | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.18 | Probar la regla de aplicación de una abstracción sobre un par de parámetros | reducción β | demostración | 2 | puro | — | I 6.5 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.19 | Probar que dos definiciones de una operación sobre pares coinciden | pares de Church | demostración | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej9 | Sumas de tipos (etiqueta + valor) y listas codificadas: vacía, `cons`, primero, resto, ¿vacía? | listas de Church | ejemplo | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.20 | Mostrar que la codificación de sumas cumple su arquetipo | listas de Church | demostración | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.21 | Probar primero, resto y segundo de una lista codificada de dos elementos | listas de Church | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.22 | Probar las demás propiedades de las listas codificadas | listas de Church | demostración | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.23 | Explicar por qué no se dio la igualdad de listas codificadas | listas de Church | pregunta | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.24 | Reducir a términos lambda los constructores, discriminadores y selectores de un tipo recursivo de tres variantes | codificación de datos | ejercicio | 3 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej10 | Declaraciones auxiliares: `let` como abstracción aplicada y `where` | `let` como `lambda` | ejemplo | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.25 | Dibujar el alcance de los identificadores en `let` anidados | `let` como `lambda` | ejercicio | 1 | puro | — | I 6.4 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej11 | Declaraciones recursivas: el factorial como punto fijo de un funcional y el combinador Y que lo produce | combinador Y | ejemplo | 3 | puro | L26-ej10 | I 6.7 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.26 | Completar la reducción del factorial definido con Y | combinador Y | ejercicio | 2 | puro | L26-ej11 | I 6.7 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.27 | Reducir al cálculo puro definiciones mutuamente recursivas | combinador Y | pregunta | 3 | puro | — | I 6.7 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.28 | Definir la igualdad de listas codificadas (con recursión) | combinador Y | ejercicio | 2 | puro | ML-8.23 | I 6.7 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8-ej12 | Naturales codificados con cero, sucesor, predecesor y prueba de cero; suma recursiva y prueba de su conmutatividad | numerales | ejemplo | 2 | puro | C311-a3-6 | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.29 | Escribir los términos de 0, 1 y 2 y de prueba de cero, sucesor y predecesor | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.30 | Mostrar que la prueba de cero da verdadero en 0 y falso en 1 | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.31 | Reducir la suma de 3 y 2 | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.32 | Probar por inducción la conmutatividad de la suma con rigor | inducción | demostración | 2 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.33 | Probar que la suma es asociativa | inducción | demostración | 2 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.34 | Definir recursivamente la resta de naturales | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.35 | Probar dos propiedades de esa resta | inducción | demostración | 2 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.36 | Definir recursivamente la multiplicación con base en cero | numerales | ejercicio | 1 | puro | ML-1-ej6 | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.37 | Probar neutro, conmutatividad, asociatividad y distributividad de esa multiplicación | inducción | demostración | 3 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.38 | Por qué la división recursiva es más complicada que las otras tres operaciones | numerales | pregunta | 2 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.39 | Igualdad de naturales por predecesores sucesivos; una versión más simple | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.40 | Definir recursivamente "menor que" | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.41 | Probar tres propiedades de "menor que" | inducción | demostración | 2 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.42 | Probar que "menor que" es transitiva | inducción | demostración | 2 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.43 | Verificar una función que da cociente y resto | numerales | ejercicio | 2 | puro | FRBA08-G3-1.14 | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.44 | Probar que dividendo = divisor × cociente + resto | inducción | demostración | 2 | puro | — | I 6.8 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.45 | Cociente y resto por separado a partir de esa función | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.46 | Sin condicionales ni recursión: distinto, mayor, menor o igual, mayor o igual | numerales | ejercicio | 1 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.47 | Aritmética binaria con listas de booleanos: sucesor, suma, comparaciones | codificación de datos | ejercicio | 3 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.48 | Enteros con signo en el cálculo lambda con las operaciones de su arquetipo | codificación de datos | ejercicio | 3 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.49 | Cómo se podría definir aritmética de punto flotante en el cálculo lambda | codificación de datos | pregunta | 3 | puro | — | fuera: aritmética de punto flotante | 12-chapter-8-completeness-of-the-lambda-calculus.md |
| ML-8.50 | Cadenas como listas de caracteres codificados como naturales | codificación de datos | ejercicio | 3 | puro | — | I 6.6 | 12-chapter-8-completeness-of-the-lambda-calculus.md |

### Capítulo 9 — Consistencia del cálculo lambda

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-9.1 | Interpretar una sustitución sobre el cuerpo de una abstracción | sustitución | ejercicio | 1 | puro | — | I 6.4 | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.2 | Calcular una sustitución sobre una aplicación de dos abstracciones (cuidado con la captura) | sustitución | ejercicio | 2 | puro | — | I 6.4 | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.3 | ¿Son convertibles dos términos dados? Justificar | conversión | ejercicio | 2 | puro | — | I 6.5 | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9-ej1 | Alcanzabilidad y unicidad de la forma normal: la propiedad del diamante y el teorema de Church-Rosser, con el grafo de reducción | Church-Rosser | ejemplo | 2 | puro | — | I 6.5 | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.4 | Probar por inducción en la longitud de la conversión el corolario de unicidad | Church-Rosser | demostración | 3 | puro | — | fuera: demostración de Church-Rosser | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.5 | Identificar las propiedades abstractas de la reducción de las que depende esa prueba | Church-Rosser | pregunta | 3 | puro | — | fuera: demostración de Church-Rosser | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.6 | Mostrar que una reducción es un "paseo" y que concatenarla con otro no lo es | Church-Rosser | ejercicio | 3 | puro | — | fuera: demostración de Church-Rosser | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.7 | Hacer rigurosa por inducción la prueba de que la reducción tiene la propiedad del diamante | Church-Rosser | demostración | 3 | puro | — | fuera: demostración de Church-Rosser | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9-ej2 | El problema de la detención: representar términos como datos, la función diagonal y la contradicción | detención | ejemplo | 3 | puro | L23-ej10, L26-ej6 | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.8 | Escribir la representación como dato de cinco términos lambda | detención | ejercicio | 2 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.9 | Reducir fórmulas con azúcar al cálculo puro y dar su representación | detención | ejercicio | 2 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.10 | Funciones que construyen la representación de pares, selectores, `cons` y sucesor codificados | detención | ejercicio | 3 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.11 | Funciones que construyen la representación de la representación (abstracción, aplicación, variable) | detención | ejercicio | 3 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.12 | Funciones que convierten pares, sumas, listas y términos en su representación lambda | detención | ejercicio | 3 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.13 | Mostrar en detalle que no hay procedimiento de decisión para "reduce a 0" | detención | demostración | 3 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.14 | Mostrar que la versión "termina en 10 pasos" no produce contradicción | detención | demostración | 3 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.15 | ¿Hay procedimiento de decisión para "termina en 10 minutos"? | detención | pregunta | 2 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |
| ML-9.16 | Tres propiedades indecidibles de algoritmos y tres que podrían ser decidibles | detención | pregunta | 2 | puro | — | III | 13-chapter-9-consistency-of-the-lambda-calculus.md |

### Capítulo 10 — Cálculos abstractos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-10.1 | Nombrar tres cálculos conocidos (no necesariamente llamados así) e identificar sus reglas de formación y de transformación | cálculos | pregunta | 2 | puro | — | fuera: teoría general de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.2 | Mostrar cómo las reglas de `let rec`, `let` e Y transforman una declaración recursiva en un término puro | combinador Y | ejercicio | 2 | puro | ML-8-ej11 | I 6.7 | 14-chapter-10-abstract-calculi.md |
| ML-10.3 | Gramática y reglas de inferencia del cálculo proposicional o de predicados como cálculo | lógica | ejercicio | 3 | puro | — | fuera: lógica (cálculo proposicional) | 14-chapter-10-abstract-calculi.md |
| ML-10-ej1 | Un cálculo concreto de aritmética sobre cadenas (sucesor y suma) y sus problemas: por qué conviene trabajar sobre árboles | reescritura | ejemplo | 2 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.4 | Aplicar dos reglas concretas de aritmética en sucesión a una cadena dada | reescritura | ejercicio | 1 | puro | — | I 2.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.5 | Evaluar expresiones totalmente parentizadas por transformación de cadenas en SNOBOL 4 | reescritura | ejercicio | 3 | puro | — | fuera: pide SNOBOL 4 | 14-chapter-10-abstract-calculi.md |
| ML-10-ej2 | Reglas de transformación abstractas sobre árboles de expresión aritmética (sucesor, suma, producto) | reescritura | ejemplo | 2 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.6 | Escribir las reglas abstractas que corresponden a siete reglas concretas | reescritura | ejercicio | 2 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.7 | Reglas abstractas para multiplicación y resta | reescritura | ejercicio | 2 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.8 | Pasar cinco expresiones aritméticas a forma abstracta (árbol) | árboles de expresión | ejercicio | 1 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.9 | Reducir esos árboles a forma normal con las reglas aritméticas | reescritura | ejercicio | 2 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.10 | Agregar numerales decimales (listas de dígitos) a la gramática y reglas que los reducen a la forma con sucesor | reescritura | ejercicio | 2 | puro | — | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.11 | Reducir paso a paso la pertenencia de un elemento a una lista con las reglas del cálculo de secuencias | reescritura | ejercicio | 1 | puro | ML-3.17 | I 2.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.12 | Reglas que reducen la concatenación de dos listas | reescritura | ejercicio | 1 | puro | ML-3-ej2 | I 3.3 | 14-chapter-10-abstract-calculi.md |
| ML-10.13 | Cálculo abstracto que pasa árboles de expresión a posfija | reescritura | ejercicio | 2 | puro | ML-5-ej7 | I 4.6 | 14-chapter-10-abstract-calculi.md |
| ML-10.14 | Cálculo abstracto que pasa posfija a árbol | reescritura | ejercicio | 3 | puro | ML-5.45 | I 10 | 14-chapter-10-abstract-calculi.md |
| ML-10-ej3 | El cálculo lambda abstracto: términos como árboles y la sustitución como función sobre ellos | sintaxis lambda | ejemplo | 2 | puro | P5-CE9 [?] | I 6.4 | 14-chapter-10-abstract-calculi.md |
| ML-10.15 | Pasar cinco términos lambda concretos a forma abstracta (árbol) | sintaxis lambda | ejercicio | 1 | puro | — | I 6.4 | 14-chapter-10-abstract-calculi.md |
| ML-10.16 | Por qué no hace falta una regla para aplicar una abstracción a otra abstracción | sintaxis lambda | pregunta | 2 | puro | — | I 6.4 | 14-chapter-10-abstract-calculi.md |
| ML-10.17 | Completar la sustitución de una variable libre en un término abstracto, evitando la captura | sustitución | ejercicio | 3 | puro | afín a P5-CE9; 6-4-03 la hace a mano, 9-3-01 la programa | I 9 | 14-chapter-10-abstract-calculi.md |
| ML-10.18 | Cálculo abstracto que evalúa expresiones aritméticas en un contexto | reescritura | ejercicio | 2 | puro | ML-5-ej8 | I 10 | 14-chapter-10-abstract-calculi.md |
| ML-10.19 | Cálculo abstracto para unificar expresiones aritméticas | unificación | ejercicio | 3 | puro | ML-5-ej9 | IV | 14-chapter-10-abstract-calculi.md |
| ML-10-ej4 | El cálculo SKI: tres combinadores, sus reglas y la abstracción de corchetes que elimina variables | combinadores SKI | ejemplo | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.20 | Mostrar que S es la aplicación "elevada" | combinadores SKI | demostración | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.21 | Reglas de formación de las fórmulas hechas solo de S, K e I | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.22 | Reglas de transformación del cálculo SKI y una reducción de ejemplo | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.23 | Aplicar esas reglas a S I I X | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.24 | Reducir una fórmula de autoaplicación con F arbitraria | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.25 | Aplicar esa fórmula a sí misma: aparece un punto fijo de F | combinadores SKI | ejercicio | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.26 | Intérprete eficiente del cálculo SKI en un lenguaje imperativo, con una pila | combinadores SKI | ejercicio | 3 | imperativo | — | fuera: combinadores SKI y lenguaje imperativo | 14-chapter-10-abstract-calculi.md |
| ML-10.27 | Por qué la abstracción de corchetes no tiene reglas para un `lambda` dentro de otro | combinadores SKI | pregunta | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.28 | Abstracción de corchetes a mano sobre un término con una variable libre | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.29 | Eliminar la variable del cuerpo del factorial con la abstracción de corchetes | combinadores SKI | ejercicio | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.30 | Eliminar la variable de λx.F(x x); reconocer el resultado | combinadores SKI | ejercicio | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.31 | Reglas de formación de un lenguaje que abarque lambda, SKI y la abstracción de corchetes | combinadores SKI | ejercicio | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.32 | Mostrar que la abstracción de corchetes preserva el significado (equivalencia extensional) | combinadores SKI | demostración | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.33 | Abstracción de corchetes de λx.λy.x y; verificar aplicando ambos a a y b | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.34 | Combinadores adicionales de Turner para frenar el crecimiento cuadrático; reglas optimizadas | combinadores SKI | ejercicio | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.35 | Aplicar el algoritmo mejorado al factorial y comparar | combinadores SKI | ejercicio | 3 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.36 | Aplicar el algoritmo mejorado a λx.λy.x y y comparar | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10.37 | Comparar ambos algoritmos sobre dos términos con dos variables | combinadores SKI | ejercicio | 2 | puro | — | fuera: combinadores SKI (no están en el programa) | 14-chapter-10-abstract-calculi.md |
| ML-10-ej5 | El algoritmo de Wang para decidir fórmulas proposicionales: secuentes, eliminación de conectivos y su cálculo abstracto | lógica | ejemplo | 3 | puro | — | IV | 14-chapter-10-abstract-calculi.md |
| ML-10.38 | Regla para eliminar una negación del lado derecho de un secuente | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.39 | Regla para eliminar una conjunción del lado izquierdo | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.40 | Mostrar que una transformación elimina bien una implicación del lado derecho | lógica | demostración | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.41 | Regla para eliminar una implicación del lado izquierdo | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.42 | Mostrar que una transformación elimina bien una equivalencia del lado derecho | lógica | demostración | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.43 | Regla para eliminar una equivalencia del lado izquierdo | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.44 | Decidir con el algoritmo de Wang la validez de cuatro fórmulas | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.45 | Probar el algoritmo de Wang con rigor por inducción en el grado de los secuentes | lógica | demostración | 3 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.46 | Reglas abstractas para eliminar disyunción, implicación y equivalencia a la izquierda | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.47 | Regla abstracta para proposiciones atómicas a la derecha | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.48 | Reglas abstractas para eliminar negación, disyunción, implicación y equivalencia a la derecha | lógica | ejercicio | 2 | puro | — | fuera: lógica (cálculo de secuentes) | 14-chapter-10-abstract-calculi.md |
| ML-10.49 | Programar el algoritmo de Wang en un lenguaje funcional | lógica | ejercicio | 3 | puro | — | IV | 14-chapter-10-abstract-calculi.md |
| ML-10.50 | Cálculo abstracto de derivación simbólica con simplificaciones obvias | derivación simbólica | ejercicio | 3 | puro | L9-ej11 | I 10 | 14-chapter-10-abstract-calculi.md |
| ML-10-ej6 | Consistencia computacional: reglas en conflicto y el teorema de Church-Rosser para cálculos abstractos | Church-Rosser | ejemplo | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.51 | Mostrar que tres reglas dadas están en conflicto | Church-Rosser | ejercicio | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.52 | Mostrar que una regla está en conflicto consigo misma y exhibir una inconsistencia | Church-Rosser | ejercicio | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.53 | Completar un subcaso de la prueba de que los paseos tienen la propiedad del diamante | Church-Rosser | demostración | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.54 | Mostrar que el cálculo aritmético es Church-Rosser | Church-Rosser | demostración | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.55 | Mostrar que el cálculo SKI es Church-Rosser | Church-Rosser | demostración | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.56 | Probar un teorema de Church-Rosser para cálculos con reglas ordenadas | Church-Rosser | demostración | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.57 | Mostrar que el cálculo de secuencias es Church-Rosser | Church-Rosser | demostración | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.58 | Mostrar que las reglas de eliminación de variables son Church-Rosser | Church-Rosser | demostración | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10.59 | Por qué el teorema anterior no prueba que el cálculo de Wang es Church-Rosser y qué cambio lo permitiría | Church-Rosser | pregunta | 3 | puro | — | fuera: consistencia de cálculos | 14-chapter-10-abstract-calculi.md |
| ML-10-ej7 | Implementación de un reductor de cálculos abstractos: análisis (coincidencia de patrones con variables), síntesis y transformación | reescritura | ejemplo | 3 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.60 | Definir la coincidencia de patrones sobre listas de subárboles | reescritura | ejercicio | 3 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.61 | Pasar el reductor a Scheme y probarlo con los ejemplos del capítulo (Wang incluido) | reescritura | ejercicio | 3 | puro | ML-10-ej7 | III | 14-chapter-10-abstract-calculi.md |
| ML-10.62 | ¿En qué orden reduce ese programa: internas o externas primero, de izquierda o de derecha? | orden de evaluación | pregunta | 2 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.63 | Cambiar el orden de reducción del programa | orden de evaluación | ejercicio | 3 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.64 | Discutir la eficiencia del reductor y cómo mejorarla | rendimiento | pregunta | 2 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.65 | Cómo la mutación de listas permitiría una implementación más eficiente | rendimiento | pregunta | 2 | mutación | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.66 | Heurísticas para probar solo las reglas que pueden coincidir (por la etiqueta de la variante) | rendimiento | pregunta | 2 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.67 | Restricciones a las gramáticas abstractas que permitirían ejecutar más rápido | rendimiento | pregunta | 3 | puro | — | III | 14-chapter-10-abstract-calculi.md |
| ML-10.68 | Programa que decide si las reglas de un cálculo están en conflicto (con unificación; Knuth-Bendix) | Church-Rosser | ejercicio | 3 | puro | — | fuera: consistencia de cálculos (Knuth-Bendix) | 14-chapter-10-abstract-calculi.md |

### Capítulo 11 — Funciones universales

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-11-ej1 | Reducción mecánica del cálculo lambda (11.2): buscar el redex, sustituir con renombre, repetir; el libro la descarta por costosa y pasa a los contextos de ligaduras y las fórmulas cerradas (11.3) | reductor lambda | ejemplo | 3 | puro | — | I 9 | 15-chapter-11-universal-functions.md |
| ML-11-ej2 | Un reductor funcional con clausuras (`reduce`) y un evaluador `eval`/`apply` con contextos como tablas | evaluador | ejemplo | 3 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.1 | Trazar los pasos de una llamada a `eval` | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.2 | Pasar a Scheme el reductor `reduce` | reductor lambda | ejercicio | 3 | puro | ML-11-ej1 | I 9 | 15-chapter-11-universal-functions.md |
| ML-11.3 | Pasar a Scheme el evaluador `eval` | evaluador | ejercicio | 3 | puro | ML-11-ej2 | III | 15-chapter-11-universal-functions.md |
| ML-11-ej3 | Versión imperativa del reductor en Pascal, con registros variantes y punteros | evaluador | ejemplo | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.4 | Procedimientos para leer estructuras abstractas en forma concreta y para imprimirlas | evaluador | ejercicio | 3 | E/S (lectura e impresión) | — | III | 15-chapter-11-universal-functions.md |
| ML-11.5 | Usar listas de asociación como contextos en el intérprete de Scheme | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.6 | Usar tablas de dispersión de LISP como contextos | evaluador | ejercicio | 2 | mutación (tablas de dispersión) | — | II | 15-chapter-11-universal-functions.md |
| ML-11.7 | Búsqueda eficiente de un identificador en un contexto, en Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.8 | Agregar un par al contexto, compatible con esa búsqueda, en Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.9 | Discutir contextos con dispersión en Pascal | evaluador | pregunta | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11-ej4 | Funciones de varios argumentos en el intérprete: tuplas y ligadura de parámetros (`bindargs`) | evaluador | ejemplo | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.10 | Trazar una llamada a `eval` con una función de dos parámetros | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.11 | Parámetros con patrones anidados en el intérprete | evaluador | ejercicio | 3 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.12 | Agregar tuplas y abstracciones de varios argumentos al intérprete de Scheme | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.13 | Lo mismo en las declaraciones de tipos de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.14 | Lo mismo en `eval` y `apply` de Pascal | evaluador | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11-ej5 | Constantes e identificadores intrínsecos (primitivas) en el intérprete; la estructura `Meaning` que guarda código | evaluador | ejemplo | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.15 | Trazar una llamada a `eval` con constantes | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.16 | Devolver un valor de error al evaluar un identificador no ligado | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.17 | Agregar constantes al intérprete de Scheme | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.18 | Agregar constantes al `eval` de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.19 | Explicar cada etiqueta de la aplicación de intrínsecos | evaluador | pregunta | 1 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.20 | Pasar a forma abstracta una expresión con intrínsecos y trazar su evaluación | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.21 | Lo mismo con `let` anidados que sombrean un nombre (convertirlos antes en aplicaciones) | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.22 | Agregar intrínsecos al intérprete de Scheme | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.23 | Agregar intrínsecos a la declaración de tipos de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.24 | Aplicación de intrínsecos en el `eval` de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.25 | Ventajas y desventajas de estructuras de datos que contienen código | evaluador | pregunta | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.26 | Rehacer las trazas con intrínsecos usando el intérprete con `Meaning` | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.27 | Usar `Meaning` en el intérprete de Scheme | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11-ej6 | Declaraciones auxiliares (`let`, `where`) en el intérprete | evaluador | ejemplo | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.28 | Agregar declaraciones auxiliares al intérprete de Scheme | evaluador | ejercicio | 2 | puro | — | III | 15-chapter-11-universal-functions.md |
| ML-11.29 | Lo mismo en los tipos de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.30 | Lo mismo en el `eval` de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 15-chapter-11-universal-functions.md |
| ML-11.31 | Declaraciones auxiliares que deconstruyen una tupla anidada | evaluador | ejercicio | 3 | puro | ML-11.11 | III | 15-chapter-11-universal-functions.md |

### Capítulo 12 — Orden de evaluación y recursión

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-12-ej1 | Paso por valor o por nombre; semántica estricta o indulgente; el condicional y los conectivos lógicos como casos no estrictos | orden de evaluación | ejemplo | 2 | puro | L21-ej1 | I 6.1 | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.1 | ¿Cómo definen los conectivos lógicos los lenguajes que se usan? ¿Estrictos, indulgentes o sin especificar? | orden de evaluación | pregunta | 1 | puro | — | I 6.1 | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.2 | Ventajas y desventajas de la semántica estricta y de la indulgente para programar funcionalmente | orden de evaluación | pregunta | 2 | puro | — | I 6.1 | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12-ej2 | Herencia del orden de evaluación: el lenguaje interpretado hereda el orden del intérprete | orden de evaluación | ejemplo | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.3 | ¿Qué orden de evaluación implementa el `eval` escrito en Scheme? | orden de evaluación | pregunta | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.4 | ¿Y el escrito en Pascal? | orden de evaluación | pregunta | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.5 | Correr en el intérprete un `if` definido como función con booleanos codificados y explicar el resultado | orden de evaluación | ejercicio | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.6 | Agregar expresiones condicionales a la sintaxis abstracta | evaluador | ejercicio | 1 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.7 | Escribir el `eval` completo con la cláusula del condicional | evaluador | ejercicio | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.8 | Agregar el condicional a los tipos de Pascal | evaluador | ejercicio | 1 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.9 | Agregar el condicional al `eval` de Pascal | evaluador | ejercicio | 2 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.10 | Agregar el condicional al `eval` de Scheme | evaluador | ejercicio | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.11 | Probar el `eval` con un condicional cuya rama no elegida divide por cero | orden de evaluación | ejercicio | 1 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12-ej3 | Declaraciones recursivas: con orden normal Y funciona; con orden aplicativo su expansión no termina | combinador Y | ejemplo | 2 | puro | — | I 6.7 | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.12 | Escribir el árbol de una declaración que define Y y la usa | evaluador | ejercicio | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.13 | Trazar ese árbol en `eval` y mostrar que con orden aplicativo no termina | combinador Y | ejercicio | 2 | puro (no termina) | — | I 6.7 | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12-ej4 | Recursión mediante estructuras de datos recursivas, expresiones diferidas, rasgos imperativos o clausuras Y | evaluador | ejemplo | 3 | puro (salvo la variante imperativa) | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.14 | ¿Qué falla si se fuerza el valor cada vez que se busca un identificador? | evaluación diferida | pregunta | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.15 | ¿Es correcta una implementación de `letrec` simple con expresiones diferidas? Justificar | evaluación diferida | pregunta | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.16 | Implementar `letrec` simple con expresiones diferidas en el `eval` de Scheme | evaluación diferida | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.17 | Implementar la recursión con rasgos imperativos en el `eval` de Pascal | evaluador | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.18 | Probar el intérprete Pascal con el factorial | evaluador | ejercicio | 1 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.19 | Agregar clausuras Y al `eval` de Scheme | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.20 | Agregar clausuras Y al `eval` de Pascal | evaluador | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.21 | `eval` con declaraciones recursivas compuestas mediante estructuras de datos recursivas | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.22 | Lo mismo mediante expresiones diferidas | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.23 | Lo mismo mediante rasgos imperativos | evaluador | ejercicio | 3 | mutación | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.24 | Recursión mutua en el `eval` de Scheme | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.25 | Recursión mutua en el `eval` de Pascal | evaluador | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.26 | Definir la función que superpone al contexto los elementos de una clausura Y compuesta | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.27 | Sintaxis abstracta con declaraciones recursivas compuestas | evaluador | ejercicio | 2 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.28 | `eval` y `apply` completos con declaraciones compuestas por clausuras Y | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.29 | Implementarlo en el intérprete de Scheme | evaluador | ejercicio | 3 | puro | ML-12.28 | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.30 | Implementarlo en el intérprete de Pascal | evaluador | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12-ej5 | Estructuras de datos recursivas en el intérprete: valores potenciales y actuales; cuándo desenrollar | evaluación diferida | ejemplo | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.31 | Mostrar en detalle cómo una declaración recursiva de datos se reduce a una expresión dada | evaluador | demostración | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.32 | Mostrar los pasos de reducción de otra ecuación del intérprete | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.33 | Mostrar en detalle una reducción de un elemento recursivo | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.34 | Por qué se pasa la clausura completa a la selección si solo se quiere un elemento | evaluador | pregunta | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.35 | Declaraciones recursivas completas (funciones y datos) en el intérprete de Scheme | evaluador | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.36 | Lo mismo en el intérprete de Pascal | evaluador | ejercicio | 3 | imperativo (Pascal) | — | fuera: pide un lenguaje imperativo | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.37 | Trazar la evaluación de una lista infinita de unos y del segundo elemento | evaluación diferida | ejercicio | 2 | puro | L21-ej19 | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.38 | Implementar un lenguaje de orden normal en uno de orden aplicativo con expresiones diferidas | evaluación diferida | ejercicio | 3 | puro | L21-ej4…L21-ej7 | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.39 | Lo mismo sin expresiones diferidas, con una estructura parecida a la clausura Y | evaluación diferida | ejercicio | 3 | puro | — | III | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.40 | Implementar un lenguaje de orden aplicativo en uno de orden normal con una identidad estricta | orden de evaluación | ejercicio | 3 | puro | — | fuera: teoría de la semántica de lenguajes | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.41 | Probar o refutar que se puede implementar orden aplicativo con un lenguaje solo de orden normal | orden de evaluación | demostración | 3 | puro | — | fuera: teoría de la semántica de lenguajes | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.42 | Cómo usar valores potenciales y actuales para entrada y salida práctica con flujos | E/S | pregunta | 3 | E/S | — | II | 16-chapter-12-evaluation-order-and-recursion.md |
| ML-12.43 | Agregar asignación al lenguaje que interpreta `eval`, cuidando el orden de evaluación | evaluador | ejercicio | 3 | mutación (en el lenguaje interpretado) | — | III | 16-chapter-12-evaluation-order-and-recursion.md |

### Capítulo 13 — ¿Hacia dónde va la programación funcional?

Capítulo de cierre sin código: sus nueve ejercicios son temas de ensayo. Se inventarían para que el
relevamiento quede completo.

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| ML-13.1 | Ensayo: ¿debe la matemática tener un papel creciente en la programación? | ensayo | pregunta | 2 | — | — | fuera: ensayo de opinión | 17-chapter-13-whither-functional-programming.md |
| ML-13.2 | Ensayo: cómo trataron el tiempo las ciencias y qué sirve para la programación funcional | ensayo | pregunta | 3 | — | — | fuera: ensayo de opinión | 17-chapter-13-whither-functional-programming.md |
| ML-13.3 | Ensayo: relación entre programación temporal y funcional | ensayo | pregunta | 3 | — | — | fuera: ensayo de opinión | 17-chapter-13-whither-functional-programming.md |
| ML-13.4 | Ensayo: practicidad de la lógica temporal para razonar sobre el tiempo | ensayo | pregunta | 3 | — | — | fuera: lógica temporal | 17-chapter-13-whither-functional-programming.md |
| ML-13.5 | Ensayo: programación funcional frente a programación lógica y otros estilos relacionales | ensayo | pregunta | 2 | — | — | IV | 17-chapter-13-whither-functional-programming.md |
| ML-13.6 | Discutir qué clases de funciones de orden superior hacen falta | ensayo | pregunta | 2 | — | — | I 5.8 | 17-chapter-13-whither-functional-programming.md |
| ML-13.7 | Evaluar los funcionales propuestos por Wile (1973) y sugerir otros | ensayo | pregunta | 3 | — | — | fuera: pide una fuente externa | 17-chapter-13-whither-functional-programming.md |
| ML-13.8 | Ensayo: el futuro de la programación funcional, separando metodología y lenguajes | ensayo | pregunta | 2 | — | — | fuera: ensayo de opinión | 17-chapter-13-whither-functional-programming.md |
| ML-13.9 | Ensayo: arquitecturas de computadoras especiales para programación funcional | ensayo | pregunta | 3 | — | — | fuera: arquitectura de computadoras | 17-chapter-13-whither-functional-programming.md |

## 4. Qué tomar

### Los mejores ítems, por capítulo del curso

- **Capítulo 2 (funciones y transparencia referencial).** La evaluación paso a paso con dos órdenes
  (ML-1-ej1, ML-1.1) y la seudofunción que rompe la independencia del orden (ML-1-ej2, ML-1.2) son el
  par ejemplo/contraejemplo de 2.2 y 2.3; el contraejemplo va como bloque no ejecutable. Para 2.5,
  las definiciones por enumeración, composición y casos (ML-1-ej4, ML-1.4, ML-1-ej5) y la aritmética
  de Peano: potencia (ML-1.6, ML-1.7), suma con sucesor y predecesor (ML-1.8, ML-1.9) y división por
  restas (ML-1.10), buenos candidatos a ★. Para 2.6, la traza de 3×5 (ML-1.5). Para 2.7, las leyes del
  condicional (ML-2-ej1, ML-2.1, ML-2.2) y la definición implícita de la implicación (ML-1-ej7,
  ML-1.11). Para 2.8, decidir tipos y fórmulas bien formadas (ML-2.11, ML-2.12).
- **Capítulo 3 (secuencias, conjuntos, funciones finitas).** `elt` con traza (ML-3-ej1, ML-3.1–3.3)
  abre 3.2 junto a `pertenece?` (ML-3.17), `indsubst` (ML-3.23) y último/todos menos el último
  (ML-3.70). Para 3.4, las reducciones (ML-3.34, ML-3.36–3.40), que el capítulo 5 reescribe con
  `plegar` (ML-6.87, ML-6.90). Para 3.5, los reemplazos (ML-3.28, ML-3.29, ML-3.31), los vectores
  hasta el producto interno y los mínimos cuadrados (ML-3.51–3.56), `distl` (ML-3.69), quitar
  repetidos de una lista ordenada (ML-3.68, el P08 de L-99) y la traspuesta (ML-3.72, ★★★). Para 3.6,
  `intervalo` creciente y decreciente (ML-3-ej5, ML-3.62), la mezcla ordenada (ML-3.64, ★) y el orden
  lexicográfico (ML-4.52). Para 3.7, el `invertir` cuadrático frente al lineal con conteo de pasos
  (ML-3-ej7, ML-3-ej8, ML-3.88) y la longitud con acumulador (ML-3.94). Para 3.8, el prototipo de
  conjuntos (ML-4-ej3, ML-4.24–4.29), el ordenamiento por selección vía mínimo (ML-4.58), el
  vocabulario común de dos textos (ML-4.60) y el producto cartesiano (ML-4.64). Para 3.9, las tablas
  (ML-4-ej8, ML-4-ej10), la tabla de frecuencias con valor por omisión (ML-4-ej9), `assoc` y los
  reemplazos por pares (ML-3.20, ML-3.41, ML-3.42), y superponer, imagen, composición e inversa de
  tablas (ML-4.79, ML-4.83–4.85).
- **Capítulo 4 (árboles y grafos).** Para 4.1, registros y variantes con un caso de error que se
  propaga (ML-5-ej1, ML-5-ej2, ML-5.12, ML-5.27), un tipo enumerado (ML-5.13) y los racionales
  (ML-5.9); los patrones formales (ML-5-ej4) dan el recuadro de coincidencia de patrones de
  Haskell/ML. Para 4.6, la línea completa de expresiones aritméticas: representación (ML-5-ej6), a
  posfija y prefija (ML-5-ej7, ML-5.35), tamaño y altura (ML-5.36, ML-5.37), infija con paréntesis
  mínimos (ML-5.39, ★★★), evaluación con contexto (ML-5-ej8, ML-5.44), de posfija o prefija a árbol
  (ML-5.45, ML-5.46), evaluador posfijo (ML-5.47), apariciones de cada identificador como tabla
  (ML-5.54), y la derivación simbólica (ML-10.50). Árboles binarios de búsqueda, n-arios, listas
  anidadas y grafos salen de otros bancos.
- **Capítulo 5 (orden superior).** Precalentamiento con `map` (ML-6.1–6.11) y `map` aplicado a `map`
  (ML-6.19). Para 5.1, conjuntos como predicados (ML-7-ej1, ML-7.2–7.5): son funciones como datos sin
  salir de la Parte I. Para 5.2, `lambda` con `map` (ML-6.24, ML-6.27) y `fmap`/`smap` (ML-6.31,
  ML-6.32). Para 5.3, secciones (ML-6.33), intercambiar argumentos (ML-6.20), `currificar` y
  `descurrificar` (ML-6.37, ML-6.38). Para 5.4, contar ceros y quitar vacíos sin recursión (ML-6.41,
  ML-6.42). Para 5.5, componer (ML-6.44–6.49), distancia euclídea (ML-6.54), construcción y promedio
  (ML-6.59, ML-6.60, ML-6.67). Para 5.6, reducciones y acumulaciones (ML-6.82, ML-6.88, ML-6.91),
  sumas parciales (ML-6.94), `map` como acumulación (ML-6.97) y la biblioteca de funcionales para
  árboles (ML-6.150), que es el `plegar-arbol` del plan. Para 5.7, `cond(p, f, g)` (ML-6.108) y los
  reemplazos reescritos con orden superior (ML-6.110–6.114). Para 5.8, el evaluador posfijo con una
  acumulación cuyo acumulador es la pila (ML-6.143), `mientras` (ML-6.145, ★★★) y `gen` (ML-6.146).
  Para 5.9, las gramáticas reconocedoras (ML-7-ej3, ML-7.12, ML-7.13, ML-7.18) y los identificadores
  que no son palabras reservadas (ML-7.19, emparentado con el P96 de L-99).
- **Capítulo 6 (evaluación diferida y cálculo lambda).** Para 6.1, estricto frente a indulgente
  (ML-12-ej1, ML-12.1, ML-12.2) y las funciones constantes aplicadas a una división por cero (ML-1.3,
  ML-6.102). Para 6.2, la lista de unos con `delay`/`force` (ML-7-ej9, ML-7.65) y el Fibonacci
  exponencial frente al que se fuerza una sola vez (ML-7-ej11, ML-7.69). Para 6.3, quitar el azúcar de
  `cons-stream` (ML-7.66) es exactamente el estilo `(cons a (delay resto))` del curso; luego
  cuadrados, factoriales y potencias (ML-7.26–7.28), sumas parciales (ML-7.32), la serie de la
  exponencial (ML-7.35), Hamming (ML-7-ej8, ML-7.68), Fibonacci (ML-7.70), filtrar flujos (ML-7.71) y
  el polvo de Cantor solo con números (ML-7.57–7.59). Para 6.4, ligadas y libres (ML-8-ej1,
  ML-8.1–8.5, ML-8.25, ML-9.1, ML-9.2) y la sustitución sin captura programada sobre términos como
  listas (ML-10.15, ML-10.17, ★★★). Para 6.5, reducir a forma normal (ML-8.6–8.8, ML-9.3) y Church-Rosser
  sin demostración (ML-9-ej1). Para 6.6, booleanos, pares y naturales codificados (ML-8-ej7, ML-8.11,
  ML-8.12, ML-8.14, ML-8.9, ML-8.29–8.31, ML-8.34, ML-8.36, ML-8.39, ML-8.40, ML-8.46). Para 6.7, el
  factorial con Y (ML-8-ej11, ML-8.26, ML-10.2) y por qué Y no termina con orden aplicativo
  (ML-12-ej3, ML-12.13), que motiva la variante con un `lambda` extra que sí corre en Scheme. Para 6.8,
  una selección corta de las 88 demostraciones: longitud por inducción (ML-2.26), neutro y asociatividad
  de concatenar (ML-3.15), longitud de la concatenación (ML-3.16), las sumas de Gauss (ML-3.60),
  `invertir` involutiva (ML-3.84) y las dos versiones de `invertir` equivalentes (ML-3.104), leyes de
  `map` (ML-6.12) y su fusión (ML-6.56), conmutatividad y asociatividad de la suma (ML-8.32, ML-8.33).
  Para 6.9, el reductor del cálculo lambda (ML-11-ej1, ML-11.2) es una de las tres opciones del
  proyecto integrador; el evaluador de expresiones con contexto (ML-5-ej8) sirve de base para otra.
- **Otras partes.** Parte II: el `indsubst` destructivo (ML-3.106) y el sistema de directorios
  interactivo con flujos de E/S (ML-7-ej12, ML-7.80–7.82). Parte III: la línea de intérpretes de los
  capítulos 11 y 12 (ML-11.3, ML-11.5, ML-11.12, ML-11.17, ML-11.22, ML-11.28, ML-12.10, ML-12.16,
  ML-12.19, ML-12.24, ML-12.38), que acompaña al capítulo 4 de SICP, y el problema de la detención
  (ML-9-ej2, ML-9.13). Parte IV: la unificación (ML-5-ej9, ML-5.49–5.57), que es la pieza central del
  Prolog en Scheme, el algoritmo de Wang como demostrador (ML-10-ej5, ML-10.49) y el ensayo sobre
  programación funcional y lógica (ML-13.5).

### Ideas de enfoque

1. **Arquetipo y prototipo como contrato y pruebas.** Las ecuaciones de un arquetipo
   (`(car (cons x s))` ⇒ `x`, "nada pertenece al vacío") son exactamente las pruebas que corre
   Verificar; el contrato de 2.8 puede presentarse así, y la prueba de que el prototipo las cumple es
   el puente hacia 6.8.
2. **Derivar la recursión por casos.** "¿Qué casos se resuelven de inmediato?" (`elt`, `cat`) y el
   **método de diferencias** (la tabla de frecuencias: cómo pasar del resultado para el resto al
   resultado para toda la lista) son dos recetas concretas para 3.2–3.9, con una traza como primera
   prueba.
3. **Contar pasos, no medir tiempo.** El análisis de `invertir` por conteo de operaciones (ML-3-ej9)
   encaja con la regla del curso para P38 y con el modelo de sustitución.
4. **Concreto antes que abstracto, también en orden superior.** `map-sin` y `map-cuadrado` antes que
   `map` (ML-3-ej4, ML-6-ej1) es la misma progresión que el plan pide para 5.2.
5. **Elegir entre las demostraciones.** El libro prueba casi todo; el curso solo puede tomar una docena
   por semana. Las que no entran sirven como ejercicios opcionales de 6.8 con solución escrita, sin
   Verificar.

## 5. Cifras

### Filas por capítulo del libro

| Capítulo | Ejercicios | Ejemplos | Filas | Parte I | II | III | IV | Fuera |
|---|---|---|---|---|---|---|---|---|
| 1. Funciones | 12 | 9 | 21 | 21 | 0 | 0 | 0 | 0 |
| 2. Lenguajes aplicativos | 28 | 7 | 35 | 33 | 0 | 0 | 0 | 2 |
| 3. Secuencias | 107 | 11 | 118 | 108 | 2 | 0 | 0 | 8 |
| 4. Conjuntos | 92 | 10 | 102 | 89 | 1 | 0 | 0 | 12 |
| 5. Árboles | 66 | 9 | 75 | 56 | 0 | 0 | 9 | 10 |
| 6. Orden superior | 151 | 14 | 165 | 144 | 0 | 0 | 0 | 21 |
| 7. Estructuras infinitas | 83 | 12 | 95 | 89 | 5 | 1 | 0 | 0 |
| 8. Completitud del cálculo lambda | 50 | 12 | 62 | 59 | 0 | 0 | 0 | 3 |
| 9. Consistencia del cálculo lambda | 16 | 2 | 18 | 4 | 0 | 10 | 0 | 4 |
| 10. Cálculos abstractos | 68 | 7 | 75 | 19 | 0 | 9 | 3 | 44 |
| 11. Funciones universales | 31 | 6 | 37 | 2 | 1 | 23 | 0 | 11 |
| 12. Orden de evaluación y recursión | 43 | 5 | 48 | 5 | 1 | 31 | 0 | 11 |
| 13. ¿Hacia dónde? | 9 | 0 | 9 | 1 | 0 | 0 | 1 | 7 |
| **Total** | **756** | **104** | **860** | **630** | **10** | **74** | **13** | **133** |

### Filas por sección del curso

| Ubicación | Filas |
|---|---|
| I 1.1 El intérprete | 0 |
| I 1.2 Datos simples | 0 |
| I 1.3 Datos compuestos | 0 |
| I 1.4 Formas | 0 |
| I 1.5 Procedimientos | 0 |
| I 1.6 Condicionales | 0 |
| I 1.7 Variables léxicas | 0 |
| I 1.8 Primera recursión | 4 |
| I 2.1 Expresiones y sentencias | 0 |
| I 2.2 El orden de evaluación no importa | 4 |
| I 2.3 Transparencia referencial | 1 |
| I 2.4 Interfaces manifiestas | 1 |
| I 2.5 Definir funciones | 5 |
| I 2.6 El modelo de sustitución | 4 |
| I 2.7 Razonamiento ecuacional | 15 |
| I 2.8 Contratos | 6 |
| I 3.1 Listas como secuencias | 12 |
| I 3.2 Seleccionar elementos | 9 |
| I 3.3 Concatenar | 11 |
| I 3.4 Reducir | 9 |
| I 3.5 Transformar y filtrar elemento a elemento | 19 |
| I 3.6 Generar, comparar y ordenar | 10 |
| I 3.7 Recursión de cola y acumuladores | 5 |
| I 3.8 Conjuntos finitos | 33 |
| I 3.9 Funciones finitas | 21 |
| I 3.10 Cuánto cuesta un proceso | 25 |
| I 4.1 Registros y variantes | 29 |
| I 4.2 Árboles binarios | 1 |
| I 4.3 Árboles binarios de búsqueda | 1 |
| I 4.4 Árboles n-arios | 0 |
| I 4.5 Listas anidadas como árboles | 0 |
| I 4.6 Expresiones aritméticas | 26 |
| I 4.7 Grafos | 0 |
| I 5.1 Funciones como valores | 15 |
| I 5.2 Abstracción funcional | 13 |
| I 5.3 Secciones y currificación | 10 |
| I 5.4 Filtrar | 5 |
| I 5.5 Componer y construir | 32 |
| I 5.6 Reducir y acumular | 19 |
| I 5.7 Funciones constantes y construcción condicional | 28 |
| I 5.8 Funcionales recursivos | 15 |
| I 5.9 Búsqueda | 11 |
| I 6.1 Orden de evaluación | 6 |
| I 6.2 Evaluación diferida | 5 |
| I 6.3 Flujos y listas infinitas | 56 |
| I 6.4 Cálculo lambda: sintaxis | 16 |
| I 6.5 Reducción y formas normales | 8 |
| I 6.6 Codificar datos | 32 |
| I 6.7 Recursión sin nombres | 7 |
| I 6.8 Prueba por inducción | 88 |
| I 6.9 Proyecto integrador | 0 |
| **Parte I** | **630** |
| II | 10 |
| III | 74 |
| IV | 13 |
| Fuera | 133 |
| **Total** | **860** |

Parte I por capítulo del curso: cap. 1, 1; cap. 2, 42; cap. 3, 151; cap. 4, 67; cap. 5, 148; cap. 6, 221.

### Motivos de "fuera"

| Motivo | Filas |
|---|---|
| pide un lenguaje imperativo | 30 |
| álgebra de programas al estilo FP de Backus | 21 |
| combinadores SKI (no están en el programa) | 18 |
| lógica (cálculo de secuentes) | 11 |
| consistencia de cálculos | 10 |
| prueba de corrección de la unificación | 9 |
| especificación algebraica | 7 |
| especificación algebraica (contextos extensionales) | 4 |
| demostración de Church-Rosser | 4 |
| ensayo de opinión | 4 |
| teoría de la semántica de lenguajes | 2 |
| álgebra abstracta (monoide libre) | 1 |
| pide conocer Pascal | 1 |
| cálculo lambda tipado (solo en el recuadro Haskell/ML) | 1 |
| cálculo lambda tipado | 1 |
| aritmética de punto flotante | 1 |
| teoría general de cálculos | 1 |
| lógica (cálculo proposicional) | 1 |
| pide SNOBOL 4 | 1 |
| combinadores SKI y lenguaje imperativo | 1 |
| consistencia de cálculos (Knuth-Bendix) | 1 |
| lógica temporal | 1 |
| pide una fuente externa | 1 |
| arquitectura de computadoras | 1 |
