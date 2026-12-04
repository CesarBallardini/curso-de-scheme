# Enfoque de SICP y *Simply Scheme* para la Parte I

Relevamiento del **enfoque didáctico** de dos libros que la Parte I no usa como fuente de
ejercicios:

- Harold Abelson y Gerald Jay Sussman, con Julie Sussman, *Structure and Interpretation of
  Computer Programs* (2.ª ed., MIT Press, 1996), en adelante SICP;
- Brian Harvey y Matthew Wright, *Simply Scheme: Introducing Computer Science* (2.ª ed., MIT Press,
  1999), en adelante SS.

**Decisión del autor (1/12/2026).** De estos dos libros la Parte I toma solo el enfoque y algún
ejemplo trabajado, citado. Sus ejercicios van a la Parte III (SICP) y a la Parte II (SS), y **no se
inventarían uno por uno aquí**: la sección 4 da cuántos hay por capítulo. Los ejemplos citables
(sección 3) sí llevan id y ubicación, porque entran al catálogo como ejemplos acreditados.

Fuentes, ambas copias locales de trabajo, ignoradas por git y nunca publicadas (ver
`libros/README.md`):

- `libros/abelson-sussman-sicp/`: conversión del PDF `libros/scheme/SICP.pdf`, una captura de 2002
  de la edición HTML. Un archivo por capítulo (`02` a `06` son los capítulos 1 a 5). Las figuras
  y casi toda la matemática en pantalla eran imágenes y faltan.
- `libros/harvey-wright-simply-scheme/`: conversión de la edición HTML que los autores publican. Un
  archivo por capítulo (`06` es el capítulo 1, `30` el 18; el `README.md` de la carpeta da el
  índice).

Convenciones:

- Todo es **redacción propia**: se resume cómo enseña cada libro, no se traduce su prosa.
- Los nombres de procedimientos del libro (`count-change`, `sum`, `every`, `downup`) se conservan
  solo para identificar el ejemplo. En el curso llevan nombre castellano por el valor que devuelven
  (`maneras-de-dar-cambio`, `sumatoria`, `transformados`), y lo decide quien escriba la sección.
- La columna **página** da el archivo de la conversión y la sección del libro (`02, §1.2.1`), o el
  archivo y el apartado de SS (`30, «Mutual Recursion»`).
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`).

## 1. Licencia

| Material | Aviso | Consecuencia |
|---|---|---|
| SICP, la copia local | La página de derechos de la captura: «© 1996 by The Massachusetts Institute of Technology», «All rights reserved». MIT Press puso después la edición HTML bajo CC BY-SA 4.0, pero esta copia es anterior | Se trata como obra con derechos: solo se toman ideas. Ningún enunciado, dato ni párrafo se copia ni se traduce; los ejemplos del curso se escriben de cero, con otros datos, y se acreditan («Basado en SICP §1.2.2») |
| SICP, la traducción del autor | `CesarBallardini/sicp-spanish`, en curso | Es la fuente de la Parte III; esta nota no la usa |
| *Simply Scheme*, texto | Índice de la edición HTML: «This book is still in copyright, and in print. It is posted here for your personal use, not for resale or redistribution» | Solo ideas. Las palabras y oraciones del libro, sus datos (los Beatles, el cerdo latino, los helados) y sus chistes no se toman |
| *Simply Scheme*, programas | Apéndice D: los programas del libro van con la GPL | El curso es MIT y no copia código del libro: reescribe cada ejemplo en R5RS, con nombres y datos propios |

## 2. Enfoque didáctico

Cómo enseña cada libro los conceptos de la Parte I, comparado con lo que el curso ya toma de
MacLennan ([maclennan.md](maclennan.md)), Fixnum Days ([fixnum-days.md](fixnum-days.md)), *The
Little Schemer* ([little-schemer.md](little-schemer.md)) y *Concrete Abstractions*
([concrete-abstractions.md](concrete-abstractions.md)). Cada apartado termina con lo que conviene
tomar y lo que conviene evitar.

### 2.1 Los dos libros en una frase

**SICP** enseña a controlar la complejidad con abstracciones: primero procedimientos (capítulo 1),
después datos (capítulo 2), estado y flujos (capítulo 3), intérpretes (capítulo 4) y máquinas
(capítulo 5). Cada idea llega con un ejemplo matemático o de ingeniería (raíces, series, intervalos,
circuitos), y la prosa reflexiona sobre el diseño más que sobre el lenguaje. Supone un lector con
cálculo y ganas de abstracción.

**SS** está escrito como preparación para SICP, para quien todavía no programó. Empieza con
palabras y oraciones en lugar de números, presenta las funciones de orden superior **antes** que la
recursión, y dedica cuatro capítulos a la recursión (cómo se inventa, el «salto de fe», cómo
funciona, sus patrones). Su modelo de evaluación son «personitas» que reciben un pedido, lo
resuelven y devuelven el resultado.

### 2.2 El modelo de sustitución y el orden de evaluación

**SICP (§1.1.5).** Define la evaluación de una combinación como evaluar operador y operandos y
aplicar, y la aplicación de un procedimiento compuesto como reemplazar cada parámetro por su
argumento en el cuerpo. Traza un mismo ejemplo de dos maneras: «evaluar los argumentos y después
aplicar» (orden aplicativo) y «expandir del todo y después reducir» (orden normal), y observa que
dan el mismo valor cuando el procedimiento se puede modelar por sustitución y los argumentos son
legítimos. Aclara enseguida que el modelo es una herramienta para pensar, no cómo funciona un
intérprete, y que se va a reemplazar (capítulo 3) cuando haya asignación. Los ejercicios de esa
sección (un procedimiento que no termina pasado como argumento a otro que no lo usa; `if` definido
como procedimiento común) son la mejor pregunta de «¿qué pasa en cada orden?» que existe.

**SS (capítulos 3, 4 y 7).** Dos imágenes:

- **Personitas.** Cada llamada es una persona contratada que recibe sus argumentos ya calculados,
  hace su parte, quizás contrata a otras, y devuelve un valor.
- **Diagramas de plomería.** Cada función es una máquina con tolvas de entrada y un caño de salida;
  una expresión anidada es una cañería.

El capítulo 4 presenta la sustitución como el modelo, y el 7 cuenta su límite: con `let` y
variables locales las personitas «recuerdan» sus nombres, y la sustitución textual deja de ser
la explicación exacta.

- **En el curso.** 2.6 ya es el modelo de sustitución (MacLennan 1.8 y las trazas de `ML-1-ej6`).
  De SICP se toma la doble traza de un mismo ejemplo (`SICP-ej-sustitucion-dos-ordenes`) para 2.6 y
  su vuelta en 6.1, y la advertencia de que el modelo es una herramienta y no la máquina. La
  pregunta del procedimiento que no termina es una fila de «predecir» con `no-termina` en 6.1 (los
  bancos ya la tienen: `L21-ej2`, `61A-H1.1`, `UA06-C1-E6`). De SS, el diagrama de plomería
  (`SS-ej-plomeria`) es un buen `mermaid` para 2.2: dos subexpresiones que no se conectan pueden
  calcularse en cualquier orden. Las personitas sirven como imagen en una línea de 2.6, sin más.
- **Evitar.** El modelo de entornos de SICP (§3.2) en la Parte I: existe por la asignación. Llamar
  «normal» al orden de un intérprete perezoso sin decir que comparte resultados (6.2 lo distingue).

### 2.3 Recursión y procesos: lineal, iterativo, en árbol

**SICP (§1.2).** La idea central es que un **procedimiento** describe un **proceso**, y que hay que
aprender a prever la forma del proceso. El factorial recursivo crece y se achica (una cadena de
operaciones postergadas); el iterativo lleva todo su estado en unas pocas variables que se
actualizan en cada paso. El libro insiste en la diferencia entre procedimiento recursivo (la
sintaxis) y proceso recursivo (la evolución), y en que la recursión de cola convierte la iteración
en un caso de llamada común. Fibonacci y el cambio de monedas muestran la recursión en árbol: clara
de escribir, cara de ejecutar. Los órdenes de crecimiento (Θ) se presentan con esos ejemplos, la
potencia rápida (§1.2.4) muestra el crecimiento logarítmico con su invariante, y Euclides (§1.2.5)
el costo de un algoritmo clásico.

**SS (capítulos 11 a 15).** La recursión se **descubre**: el lector escribe a mano una versión
para palabras de una letra, otra para dos, otra para tres, nota que cada una usa la anterior, y
generaliza (`downup`, el cerdo latino). Después, «el salto de fe» (capítulo 12): confiar en que la
llamada sobre un problema más chico ya funciona y pensar solo cómo combinar. El capítulo 13 explica
cómo funciona por dentro (personitas, trazas). El 14 da tres patrones (cada, conservar, acumular)
y el 15 casos que no siguen patrones (ordenar, mezclar, subconjuntos).

- **En el curso.**
  - El «salto de fe» es la misma idea que «pensar en una capa» de *Concrete Abstractions* y que el
    paso 3 del diseño en cuatro pasos (el resultado sobre la cola). Basta una de las dos imágenes:
    el curso ya eligió la capa (concrete-abstractions.md, 4.2). SS aporta el **ejemplo**
    (`SS-ej-reversa-salto-de-fe`) y la lista de «adivinanzas probables» del subproblema más chico
    (quitar el primero, quitar el último, la mitad), útil para las soluciones guiadas.
  - Las versiones por largo (`SS-ej-downup`) son una actividad de 1.8 o de 3.2: muestran de dónde
    sale la recursión antes de enunciar la plantilla. Con listas, no con palabras.
  - SICP §1.2 es la fuente principal de 3.7 junto con *Concrete Abstractions* 3: la forma del
    proceso (`SICP-ej-factorial-dos-procesos`), la recursión en árbol (`SICP-ej-fibonacci-arbol`,
    `SICP-ej-contar-cambio`) y la potencia rápida con invariante (`SICP-ej-potencia-rapida`). Los
    bancos de MIT y Berkeley ya traen sus versiones de clase (`L3-ej5`, `L4-ej3`–`L4-ej10`,
    `61A-L3.1`).
- **Evitar.** Medir tiempos de verdad: se cuentan pasos devolviéndolos como valor
  (concrete-abstractions.md, 4.4). La notación Θ con constantes: 3.7 la usa como «crece como».
  Presentar la iteración con `do` (Fixnum Days lo trae; la Parte I lo excluye).

### 2.4 Orden superior

**SICP (§1.3).** Tres sumatorias que se parecen (enteros, cubos, una serie de π) se abstraen en
`sum`, con el término y el siguiente como parámetros. Luego `lambda` para no nombrar funciones de un
solo uso, `let` como azúcar de una `lambda` aplicada, procedimientos como métodos generales
(bisección, punto fijo) y procedimientos que devuelven procedimientos (amortiguar por promedio, la
derivada, Newton). Los ejemplos son numéricos y exigen análisis.

**SS (capítulos 8, 9, 14 y 19).** El orden es el inverso al de SICP y al del curso: `every`, `keep`
y `accumulate` llegan **antes** que la recursión, como herramientas sobre oraciones («elegir la
herramienta correcta»). Después, `lambda` y procedimientos que devuelven procedimientos (capítulo
9). En el 14 la recursión se escribe siguiendo los mismos tres patrones, y en el 19 los patrones
se abstraen de vuelta en `map`, `filter` y `reduce`, con su versión para listas anidadas. Es el
ciclo completo: usar, reconocer el patrón en la recursión, abstraer.

- **En el curso.** El curso sigue a MacLennan (primer orden primero; 5.2 extrae el patrón). De SICP
  se toma la sumatoria como ejemplo de 5.2 (`SICP-ej-sumatoria-general`; ya están `L6-ej6`–`L6-ej8`
  y `CA-5.6`) y la derivada que devuelve un procedimiento para 5.3 (`SICP-ej-derivada-devuelta`). De
  SS, el **reconocimiento de patrones** del capítulo 14 (`SS-ej-tres-patrones`): antes de escribir
  `map`, `filtrar` y `plegar` en 5.1–5.6, el estudiante clasifica recursiones de los capítulos 3 y
  4 según el patrón que siguen. Los parciales de CS3 ya tienen esa pregunta (`CS3-sp01-mt2-P2a`).
- **Evitar.** Punto fijo, Newton y el amortiguamiento como ejemplos centrales de la Parte I: exigen
  análisis numérico y van a la Parte III (los bancos ya los ubican allí: `L6-ej16`–`L6-ej20`). El
  orden de SS (orden superior antes que recursión) contradice el plan.

### 2.5 Abstracción de datos y barreras

**SICP (§2.1).** Los racionales se usan antes de decidir cómo se representan: se escriben `add-rat`
y compañía suponiendo un constructor y dos selectores («pensamiento ilusorio»), y recién después se
elige el par. Las **barreras de abstracción** separan capas que usan los datos de capas que los
representan. El libro pregunta qué es un dato y responde con la representación procedural de los
pares: `cons` puede devolver un procedimiento que, según el mensaje, devuelve una u otra parte.

**SS (capítulos 17 y 18).** Las oraciones son la primera abstracción: el libro las implementa
después sobre listas («la verdad sobre las oraciones»). En los árboles, `make-node`, `datum` y
`children` ocultan la lista, y el capítulo muestra qué pasa si se cambia la representación.

- **En el curso.** 4.1 (registros y variantes) y el contrato de 2.8. Los racionales
  (`SICP-ej-racionales`) son el ejemplo de 4.1 sobre la elección del constructor y la reducción por
  el MCD; el resto de §2.1 (intervalos) es Parte III. Los pares como procedimientos
  (`SICP-ej-pares-procedurales`) anticipan los pares de Church de 6.6: misma idea, escrita en
  Scheme antes que en cálculo lambda.
- **Evitar.** El paso de mensajes con estado (es de §3.1). Llamar «barrera» a algo que el curso
  llama «interfaz manifiesta» en 2.4 sin vincular los dos nombres.

### 2.6 Cierre, listas y árboles

**SICP (§2.2).** La propiedad de **cierre** (combinar pares de pares) explica listas y árboles. Los
diagramas de cajas y punteros acompañan cada estructura. Las listas se recorren con `cdr` y se
construyen con `cons` (`list-ref`, `length` recursivo e iterativo, `append`); los árboles son
listas de listas (`count-leaves` frente a `length`) y se transforman recorriendo `car` y `cdr` o
con `map` sobre los subárboles.

**SS (capítulos 17 y 18).** Distingue tres tipos de lista: oración (plana), lista común y lista de
estructura arbitraria. El árbol del capítulo 18 es **n-ario**: un lugar del mundo con sus
sublugares (países, provincias, ciudades), con `count-leaves` escrito en **recursión mutua**
árbol/bosque, búsqueda (`in-tree?`) y el camino a un lugar (`locate`). Es exactamente la sección 4.4
del curso.

- **En el curso.**
  - Cajas y punteros (`SICP-ej-cajas-y-punteros`) en 1.3. El curso ya tiene su propia convención
    (`'()` como puntero a tierra, ⏚, no la diagonal dentro de la caja que dibuja SICP): no se
    cambia.
  - `count-leaves` (`SICP-ej-contar-hojas`) en 4.5.
  - El árbol de lugares (`SS-ej-arbol-de-lugares`) en 4.4, con datos propios (provincias y ciudades
    argentinas sirven bien).
  - Escalar un árbol de dos maneras (`SICP-ej-escalar-arbol`) en 5.2, junto a `map` sobre los hijos.
  - Las apariciones a cualquier profundidad (`SS-ej-apariciones-profundas`) en 4.5, junto a
    `TLS-occur-star`.
- **Evitar.** Las figuras de SICP (faltan en la conversión). Las oraciones de SS como tipo aparte:
  en el curso todo es lista.

### 2.7 Secuencias como interfaces convencionales

**SICP (§2.2.3).** Dos programas que parecen distintos (sumar los cuadrados de las hojas impares de
un árbol; listar los Fibonacci pares) son la **misma cañería**: enumerar, filtrar, transformar,
acumular. El libro dibuja las cañerías como diagramas de flujo de señales y reescribe los dos
programas como composiciones. Sigue con los mapeos anidados (`flatmap`, pares cuya suma es primo,
permutaciones) y deja las ocho reinas como ejercicio.

- **En el curso.** Es el mejor cierre de 5.6 (`SICP-ej-interfaces-convencionales`): reescribe con
  `filtrar`, `map` y `plegar-derecha` dos recursiones de los capítulos 3 y 4. El diagrama de la
  cañería va como `mermaid` (`flowchart LR`). Los mapeos anidados (`SICP-ej-mapeos-anidados`)
  preparan 5.9 (generar y probar; las ocho reinas ya están en L-99 P90).
- **Evitar.** Usar `accumulate` como nombre: en el curso es `plegar-derecha`.

### 2.8 Datos simbólicos

**SICP (§2.3).** `quote` y la igualdad de símbolos; la derivación simbólica, primero sin simplificar
y después con constructores que simplifican sin tocar la regla; los conjuntos en tres
representaciones (lista desordenada, lista ordenada, árbol de búsqueda) con el costo de cada una;
los árboles de Huffman (decodificar con el árbol, codificar como ejercicio).

- **En el curso.** La derivación simbólica es 4.6 y una etapa del proyecto 10
  (`SICP-ej-derivacion-simbolica`); los bancos de MIT y Berkeley tienen sus versiones (`L9-ej9`,
  `L9-ej13`, `L9-ej14`). Las tres representaciones de conjuntos reparten el ejemplo entre 3.8
  (`SICP-ej-conjuntos-en-listas`) y 4.3 (`SICP-ej-conjuntos-en-arboles`): la misma interfaz con
  dos implementaciones es una buena lección de abstracción. Huffman (`SICP-ej-huffman`) da un
  ejemplo de árbol binario con datos en las hojas para 4.2.
- **Evitar.** Las listas de asociación con `set-cdr!` (tablas de §3.3): en la Parte I las funciones
  finitas se extienden devolviendo otra lista (3.9).

### 2.9 Flujos y evaluación perezosa

**SICP (§3.5 y §4.2).** Los flujos aparecen como respuesta a un problema de estado: modelar el tiempo
sin asignación. Primero son listas demoradas, más eficientes que las listas para buscar el segundo
primo de un intervalo grande; después, infinitas (enteros, Fibonacci, la criba); después,
definidas implícitamente (unos, enteros por suma de flujos). La sección cierra comparando la
modularidad de los flujos con la de los objetos. En §4.2 un intérprete perezoso muestra que la
misma idea puede ser la regla del lenguaje entero, no un agregado. `cons-stream` es una forma
especial, y `delay` se implementa con memorización mediante `set!`.

- **En el curso.** 6.2 y 6.3 siguen a MacLennan (capítulo 7), con el flujo como
  `(cons a (delay resto))`, sin macros. De SICP se toman:
  - el argumento de eficiencia del segundo primo (`SICP-ej-flujos-primos`), para motivar 6.3;
  - los flujos infinitos e implícitos (`SICP-ej-flujos-infinitos`): naturales, Fibonacci, la
    criba, `sumar-flujos`.

  Los bancos de MIT y de Berkeley ya traen versiones de clase (`L21-ej17`–`L21-ej21`, `61A-N11`).
  El intérprete perezoso de §4.2 queda como mención en el recuadro de 6.1 («hay lenguajes en que
  todo se evalúa así», junto a Haskell).
- **Evitar.** `cons-stream` (es una macro o una forma especial que R5RS no trae). La memorización
  de `delay` con `set!`: R5RS ya memoriza `delay`, y el curso no muestra cómo. Los flujos como
  modelo de estado y tiempo (son de la Parte III).

### 2.10 Palabras y oraciones como arranque

**SS (capítulos 1 a 7).** El primer dato no es el número sino la palabra y la oración, con
`first`, `butfirst`, `last`, `butlast`, `word` y `sentence` (`se`), que el libro provee en
`simply.scm`. La idea es que el primer programa interesante (plurales, el cerdo latino, «buzz»)
no requiera aritmética. El libro explica en «To the Instructor» por qué evita `car` y `cdr` al
principio: los nombres son opacos y obligan a hablar de pares antes de tiempo.

- **En el curso.** No se adopta: el capítulo 1 sigue a Fixnum Days, con listas y `car`/`cdr` desde
  1.3, y la Parte I usa solo R5RS y la biblioteca del curso (`simply.scm` no está). Lo que sí sirve
  es el **criterio**: los primeros ejemplos de 1.8 y 3.x pueden ser sobre símbolos y listas de
  símbolos (palabras de una frase) además de números. La Parte II retoma el libro entero.
- **Evitar.** Introducir `first`/`butfirst` como sinónimos de `car`/`cdr` en la Parte I.

### 2.11 Resumen: rasgo, libro y lugar

| rasgo | libro | lugar en el curso |
|---|---|---|
| Un ejemplo trazado en orden aplicativo y en orden normal | SICP §1.1.5 | I 2.6 y I 6.1 |
| Un procedimiento que no termina, pasado a otro que no lo usa | SICP §1.1.5 (idea de un ejercicio) | I 6.1, fila de «predecir» con `no-termina` |
| Diagramas de plomería (cada función es una máquina) | SS cap. 3 | I 2.2 (`mermaid`) |
| Personitas como imagen de la llamada | SS caps. 3 y 13 | I 2.6, una línea |
| Procedimiento frente a proceso; forma del proceso | SICP §1.2.1 | I 3.7 |
| Recursión en árbol y su costo | SICP §1.2.2 | I 3.7 |
| Invariante de la potencia rápida | SICP §1.2.4 | I 3.7 |
| Recursión descubierta escribiendo una versión por largo | SS cap. 11 | I 1.8 o I 3.2, actividad |
| El salto de fe y las «adivinanzas probables» | SS cap. 12 | I 1.8 y soluciones guiadas (junto a la «capa» de *Concrete Abstractions*) |
| Tres patrones de recursión reconocidos antes de abstraerlos | SS cap. 14 | I 5.2 |
| Sumatoria abstraída de tres series | SICP §1.3.1 | I 5.2 |
| `let` como `lambda` aplicada | SICP §1.3.2 | I 1.7 |
| Procedimientos que devuelven procedimientos | SICP §1.3.4 | I 5.3 |
| Usar el dato antes de representarlo; barreras | SICP §2.1.1 | I 4.1 y I 2.4 |
| Pares como procedimientos | SICP §2.1.3 | I 6.6 |
| Cajas y punteros (con la convención propia del curso) | SICP §2.2.1 | I 1.3 |
| Árbol n-ario con recursión mutua árbol/bosque | SS cap. 18 | I 4.4 |
| Cañería enumerar–filtrar–transformar–acumular | SICP §2.2.3 | I 5.6 (`mermaid`) |
| Mapeos anidados | SICP §2.2.3 | I 5.9 |
| Derivación simbólica con constructores que simplifican | SICP §2.3.2 | I 4.6 y proyecto I 10 |
| Una interfaz de conjuntos con tres representaciones | SICP §2.3.3 | I 3.8 y I 4.3 |
| Flujos más eficientes que listas; flujos infinitos e implícitos | SICP §3.5.1–3.5.2 | I 6.3 |
| Un lenguaje entero perezoso | SICP §4.2 | I 6.1, recuadro |
| Palabras antes que números | SS caps. 1–7 | Solo el criterio (I 1.8, I 3.x); el libro, Parte II |

## 3. Ejemplos trabajados para citar en la Parte I

Una fila por ejemplo del texto (no por ejercicio) que vale la pena reescribir con datos propios
en la sección indicada. **tipo** es siempre «ejemplo»; **adaptación** dice qué cambia al pasar a
R5RS puro; **duplicados** remite a filas de otros bancos con el mismo contenido (`[?]` marca una
equivalencia parcial) y a L-99.

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| SS-ej-plomeria | Una expresión aritmética anidada dibujada como máquinas conectadas por caños, primero sola y después con los valores que pasan por cada caño | composición; orden de evaluación | ejemplo | 1 | puro; el dibujo va como `mermaid` | — | I 2.2 | 09, «Plumbing Diagrams» |
| SICP-ej-sustitucion-dos-ordenes | Un procedimiento que suma los cuadrados de dos expresiones, trazado por sustitución evaluando primero los argumentos y después expandiendo primero todo; mismo valor, distinta cantidad de pasos | modelo de sustitución | ejemplo | 1 | puro | L3-ej1, L3-ej2, L4-ej1, L21-ej1 | I 2.6 | 02, §1.1.5 |
| SICP-ej-let-como-lambda | `let` mostrado como una `lambda` aplicada a sus valores, y la consecuencia: los valores se calculan fuera del cuerpo | `let`; ámbito | ejemplo | 1 | puro | L2-ej1 [?], 61A-L2.1 [?] | I 1.7 | 02, §1.3.2 |
| SICP-ej-raiz-por-aproximaciones | La raíz cuadrada por mejora de una suposición (¿alcanza?, mejorar promediando, repetir), primero con procedimientos sueltos y después con definiciones internas que usan el radicando libre | primera recursión; estructura de bloque | ejemplo | 2 | puro; números inexactos, se compara con `probar-aprox` | L2-ej5, L5-ej3, CHI-RAM-2, TEC-EX-14, CA-ej-razon-aurea [?] | I 1.8 | 02, §1.1.7–1.1.8 |
| SS-ej-downup | Una función que acorta y vuelve a alargar su argumento, escrita a mano para largos 1, 2 y 3 hasta notar que cada versión usa la anterior, y generalizada en una recursión | descubrir la recursión | ejemplo | 1 | puro; sobre listas en lugar de palabras (`'(a b c)`) | — | I 1.8 | 20, «A Separate Procedure for Each Length» |
| SS-ej-reversa-salto-de-fe | Invertir confiando en que la llamada sobre el resto ya funciona («salto de fe»), con la lista de subproblemas más chicos que conviene probar primero | diseño recursivo | ejemplo | 1 | puro; sobre listas | L4-ej7 [?] | I 3.10 | 21, «The Leap of Faith» |
| SICP-ej-factorial-dos-procesos | El factorial como proceso recursivo (operaciones postergadas que crecen) y como proceso iterativo (un producto y un contador que se actualizan), con la forma de cada traza | procesos recursivos e iterativos | ejemplo | 1 | puro; el iterativo con `let` con nombre o con un auxiliar | L3-ej5, L4-ej3, L4-ej4, UCO-T4-EJ1 | I 3.7 | 02, §1.2.1 |
| SICP-ej-fibonacci-arbol | Fibonacci recursivo y su árbol de llamadas repetidas; la versión iterativa con dos acumuladores | recursión en árbol; costo | ejemplo | 2 | puro | L4-ej5, PY-fa22-disc10.vir-fib | I 3.10 | 02, §1.2.2 |
| SICP-ej-contar-cambio | Cuántas maneras hay de pagar un monto con un juego de monedas: con la primera moneda o sin ella | recursión en árbol | ejemplo | 2 | puro; monedas propias (pesos) | 61A-L3.1, 61A-L3.3, PY-sp18-proj04.list-change [?] | I 3.10 | 02, §1.2.2 |
| SICP-ej-potencia-rapida | La potencia lineal recursiva, la iterativa y la de cuadrados sucesivos, con el invariante que mantiene la iterativa | orden de crecimiento; invariante | ejemplo | 2 | puro | L4-ej7, L4-ej9, L4-ej10, 61A-H3.4, PY-sp22-lab10.pow | I 3.10 | 02, §1.2.4 |
| SICP-ej-conjuntos-en-listas | Pertenecer, agregar, intersecar y unir con conjuntos como listas desordenadas y como listas ordenadas; cuántos pasos da cada una | conjuntos; costo | ejemplo | 2 | puro | L13-ej6, L13-ej7, 61A-L6.2, PY-sp18-hw08.sets | I 3.2 | 03, §2.3.3 |
| SICP-ej-racionales | Racionales escritos primero con un constructor y dos selectores supuestos, después representados con pares, y por último reducidos por el MCD en el constructor sin tocar el resto | abstracción de datos; barreras | ejemplo | 2 | puro; el libro imprime con `display`, el curso devuelve el par | PY-sp22-lab12.rational, 61A-L4.3 | I 4.1 | 03, §2.1.1–2.1.2 |
| SICP-ej-huffman | Un árbol de Huffman (hojas con símbolo y peso, nodos con la unión de los símbolos) y la decodificación de una lista de bits | árboles binarios | ejemplo | 2 | puro | 61A-H5.X1 | I 4.2 | 03, §2.3.4 |
| SICP-ej-conjuntos-en-arboles | La misma interfaz de conjuntos sobre árboles binarios de búsqueda; buscar y agregar sin modificar el árbol | árboles de búsqueda | ejemplo | 2 | puro | L13-ej8, 61A-L6.3, PY-sp15-hw7.bst-sets | I 4.3 | 03, §2.3.3 |
| SS-ej-arbol-de-lugares | Un árbol n-ario de lugares (región, países, ciudades) con constructor y selectores; contar hojas con recursión mutua árbol/bosque, buscar un lugar y devolver el camino hasta él | árboles n-arios; recursión mutua | ejemplo | 2 | puro; datos propios | PY-sp21-ep07.find-in-tree, FT98-Q1-6 [?] | I 4.4 | 30, «Example: The World» a «Locating a Datum in the Tree» |
| SICP-ej-contar-hojas | Un árbol como lista de listas: su largo frente a su cantidad de hojas, recorriendo `car` y `cdr` | listas anidadas | ejemplo | 1 | puro | L13-ej2, L13-ej3, UA-T4-1 [?] | I 4.5 | 03, §2.2.2 |
| SS-ej-apariciones-profundas | Cuántas veces aparece una palabra en una estructura anidada (libro, capítulos, párrafos, oraciones): primero una función por nivel, después una sola recursión sobre la estructura arbitraria | listas anidadas | ejemplo | 2 | puro; sobre listas de símbolos | TLS-occur-star | I 4.5 | 29, «Recursion on Arbitrary Structured Lists» |
| SICP-ej-derivacion-simbolica | La derivada de expresiones con sumas y productos, escrita sobre predicados, selectores y constructores; después los constructores simplifican y la regla no cambia | expresiones simbólicas | ejemplo | 2 | puro | L9-ej9, L9-ej13, L9-ej14, PY-sp18-hw09.derive | I 4.6 | 03, §2.3.2 |
| SICP-ej-sumatoria-general | Tres sumatorias parecidas (enteros, cubos, una serie) abstraídas en una con el término y el siguiente como parámetros | abstracción funcional | ejemplo | 1 | puro | L6-ej6, L6-ej7, L6-ej8, 61A-N2, TEC-EX-10, CA-5.6 | I 5.2 | 02, §1.3.1 |
| SICP-ej-escalar-arbol | Multiplicar todas las hojas de un árbol por un factor, recorriendo `car` y `cdr` y con `map` sobre los subárboles | `map` sobre árboles | ejemplo | 2 | puro | L13-ej4, PY-sp15-hw8.deep-map | I 5.2 | 03, §2.2.2 |
| SS-ej-tres-patrones | Recursiones sobre listas clasificadas según el patrón que siguen (transformar cada elemento, conservar algunos, combinar todos) y combinaciones de patrones, antes de abstraerlos | patrones de recursión | ejemplo | 1 | puro; sobre listas | CS3-sp01-mt2-P2a, CS3-fa02-mt2-P1b, CS3-fa03-mt2-P1.9 | I 5.2 | 23, «The Every Pattern» a «Combining Patterns» |
| SICP-ej-derivada-devuelta | Un procedimiento que recibe una función y devuelve (una aproximación de) su derivada, que se aplica después a un número | funciones que devuelven funciones | ejemplo | 2 | puro; números inexactos | L6-ej9 | I 5.1 | 02, §1.3.4 |
| SICP-ej-interfaces-convencionales | Dos programas distintos (sumar cuadrados de hojas impares; listar Fibonacci pares) reescritos como la misma cañería de enumerar, filtrar, transformar y acumular | composición de orden superior | ejemplo | 2 | puro; `accumulate` es `plegar-derecha` | L6-ej12, L6-ej13, FRBA-M5 [?], C311-a1-17 [?] | I 5.6 | 03, §2.2.3 |
| SICP-ej-mapeos-anidados | Generar pares de un intervalo con un mapeo anidado y un aplanado, quedarse con los de suma prima, y las permutaciones de un conjunto | generar y probar | ejemplo | 3 | puro; `flatmap` con nombre propio | — | I 5.9 | 03, §2.2.3 («Nested Mappings») |
| SS-ej-subconjuntos | Todos los subconjuntos: los del resto, y los del resto con el primero agregado a cada uno | generar | ejemplo | 2 | puro; sobre listas | 61A-H5.6, CS017-F17-HW7-2 | I 5.2 | 25, «Example: Subsets» |
| SICP-ej-pares-procedurales | `cons`, `car` y `cdr` definidos sin pares: `cons` devuelve un procedimiento que elige una parte según el argumento | datos como procedimientos | ejemplo | 2 | puro; con nombres propios para no redefinir primitivas | L5-ej5 [?] | I 6.6 | 03, §2.1.3 |
| SICP-ej-flujos-primos | Buscar el segundo primo de un intervalo enorme: con listas se construye todo; con un flujo se calcula solo lo necesario | flujos | ejemplo | 2 | puro; flujo como `(cons a (delay resto))`, sin `cons-stream` | L21-ej17, L21-ej18, 61A-N11 | I 6.3 | 04, §3.5.1 |
| SICP-ej-flujos-infinitos | Los naturales, Fibonacci y la criba de Eratóstenes como flujos infinitos; unos y naturales definidos implícitamente con una suma de flujos | flujos infinitos | ejemplo | 2 | puro; sin `cons-stream`; el `delay` de R5RS ya memoriza | L21-ej19, L21-ej20, L21-ej21, PY-fa19-disc11.naturals | I 6.3 | 04, §3.5.2 |

## 4. Ejercicios: cantidad por capítulo (no se inventarían aquí)

Por decisión del autor, los ejercicios de los dos libros no entran a la Parte I. Se cuentan en las
conversiones:

- SICP: las líneas que empiezan con `**Exercise N.M.**` en los archivos `02` a `06`
  (`grep -c '^\*\*Exercise'`), asignadas a cada sección por su número.
- SS: las líneas que empiezan con `**N.M**` en cada archivo de capítulo
  (`grep -cE '^(<a id="[^"]*"></a>)?\*\*[0-9]+\.[0-9]+\*\*'`); el 8.4 lleva un ancla delante. Los
  cinco proyectos no numeran sus tareas y no se cuentan.

### SICP: 356 ejercicios, ubicación III

| Capítulo | Secciones (ejercicios) | Total | Ubicación |
|---|---|---|---|
| 1. Building Abstractions with Procedures | 1.1 (1.1–1.8), 1.2 (1.9–1.28), 1.3 (1.29–1.46) | 46 | III |
| 2. Building Abstractions with Data | 2.1 (2.1–2.16), 2.2 (2.17–2.52), 2.3 (2.53–2.72), 2.4 (2.73–2.76), 2.5 (2.77–2.97) | 97 | III |
| 3. Modularity, Objects, and State | 3.1 (3.1–3.8), 3.2 (3.9–3.11), 3.3 (3.12–3.37), 3.4 (3.38–3.49), 3.5 (3.50–3.82) | 82 | III |
| 4. Metalinguistic Abstraction | 4.1 (4.1–4.24), 4.2 (4.25–4.34), 4.3 (4.35–4.54), 4.4 (4.55–4.79) | 79 | III |
| 5. Computing with Register Machines | 5.1 (5.1–5.6), 5.2 (5.7–5.19), 5.3 (5.20–5.22), 5.4 (5.23–5.30), 5.5 (5.31–5.52) | 52 | III |
| **Total** | | **356** | |

Muchos ejercicios de los capítulos 1 y 2 tratan temas de la Parte I (1.11, 1.12, 2.17–2.39); los
bancos de MIT y de Berkeley ya traen versiones de clase de varios de ellos, ubicadas en la Parte I
con su propio id. Los de SICP quedan en la Parte III, como el autor decidió.

### *Simply Scheme*: 268 ejercicios, ubicación II

| Capítulo | Ejercicios | Capítulo | Ejercicios |
|---|---|---|---|
| 1. Showing Off Scheme | 3 | 14. Common Patterns in Recursive Procedures | 16 |
| 2. Functions | 9 | 15. Advanced Recursion | 6 |
| 3. Expressions | 9 | 16. Example: Pattern Matcher | 22 |
| 4. Defining Your Own Procedures | 10 | 17. Lists | 16 |
| 5. Words and Sentences | 21 | 18. Trees | 6 |
| 6. True and False | 14 | 19. Implementing Higher-Order Functions | 13 |
| 7. Variables | 4 | 20. Input and Output | 9 |
| 8. Higher-Order Functions | 14 | 21. Example: The Functions Program | 9 |
| 9. Lambda | 17 | 22. Files | 8 |
| 10. Example: Tic-Tac-Toe | 5 | 23. Vectors | 16 |
| 11. Introduction to Recursion | 7 | 24. Example: A Spreadsheet Program | 3 |
| 12. The Leap of Faith | 13 | 25. Implementing the Spreadsheet Program | 12 |
| 13. How Recursion Works | 6 | 26. What's Next? | 0 |
| **Total** | | | **268** |

Además hay cinco proyectos (puntaje de manos de bridge y de póker, nombres de números enormes, base
de datos; el de la planilla está repartido en los capítulos 24 y 25), también para la Parte II.

## 5. Cifras

| Ubicación | Filas |
|---|---|
| I 1.7 Variables léxicas | 1 |
| I 1.8 Primera recursión | 2 |
| I 2.2 El orden de evaluación no importa | 1 |
| I 2.6 El modelo de sustitución | 1 |
| I 3.3 Concatenar | 0 |
| I 3.7 Recursión de cola y acumuladores | 1 |
| I 3.8 Conjuntos finitos | 0 |
| I 4.1 Registros y variantes | 1 |
| I 4.2 Árboles binarios | 1 |
| I 4.3 Árboles binarios de búsqueda | 1 |
| I 4.4 Árboles n-arios | 1 |
| I 4.5 Listas anidadas como árboles | 2 |
| I 4.6 Expresiones aritméticas | 1 |
| I 5.2 Abstracción funcional | 4 |
| I 5.3 Secciones y currificación | 0 |
| I 5.6 Reducir y acumular | 1 |
| I 5.9 Búsqueda | 1 |
| I 6.3 Flujos y listas infinitas | 2 |
| I 6.6 Codificar datos | 1 |
| **Total** | **28** |

Por libro: SICP, 21 filas; *Simply Scheme*, 7. Por capítulo del curso: cap. 1, 3; cap. 2, 2;
cap. 3, 6; cap. 4, 7; cap. 5, 7; cap. 6, 3.

Duplicados: 25 de las 28 filas remiten a otros bancos, sobre todo a los de MIT
([mit-6001.md](mit-6001.md), 18 filas) y Berkeley ([berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md),
16 filas), que siguen SICP en sus clases. Al catalogar, cada fila de aquí se funde con esos ítems.
