# Práctica de la sección 3.1

Ejercicios de la sección «[3.1 Listas como secuencias](./seccion-3-1.md)» del
[capítulo 3](./index.md). El marcado con ★, «Las leyes, puestas a prueba», está en el texto de la
sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la semana:
el recorrido sugerido es **3-1-02** y **3-1-04**, unos treinta minutos en total. El resto es
práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-3-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Varios ejercicios piden escribir una expresión «solo con `car` y `cdr`» o «solo con `cons`».
Verificar compara el **valor** de la expresión escrita con el de la respuesta: no puede saber con
qué se escribió, y la solución lo dice en «Lo que Verificar no ve». De todos modos, la restricción es
parte del ejercicio.

## Dificultad (1)

::: ejercicio 3-1-02 cadr, cddr y caddr a mano
**(1)** Escribir `segundo`, `sin-los-dos-primeros` y `tercero`, que hacen lo mismo que `cadr`,
`cddr` y `caddr`, usando solo `car` y `cdr`.

<small>Fuentes: PY-sp23-hw08.cadr-caddr, ML-2.6.</small>
:::

::: predecir 3-1-02 cadr, cddr y caddr a mano
Después, predecir qué dan las primitivas con listas cortas: ¿qué tiene que cumplir una lista para
que su tercer elemento tenga valor?
:::

[Solución del ejercicio 3-1-02](./soluciones-3-1.md#ejercicio-3-1-02)

::: predecir 3-1-03 Un elemento dentro de una lista anidada
**(1)** Con las listas del contexto, escribir una expresión que saque el símbolo `mate` de cada
una, solo con `car` y `cdr`. Después, predecir qué saca cada cadena de selectores de la grilla, y
qué lista arman tres `list` anidados.

<small>Fuentes: 61A-MT2-2.P2, ML-2.7, FT96-PS3-T, ST98-PS3-T1.</small>
:::

[Solución del ejercicio 3-1-03](./soluciones-3-1.md#ejercicio-3-1-03)

::: predecir 3-1-04 Qué escribe el intérprete, y su diagrama
**(1)** Predecir qué escribe el intérprete para cada expresión, como lo escribe el REPL, o `error`.
Para los resultados con estructura, dibujar en papel su diagrama de cajas y punteros, y compararlo
con el de la solución.

<small>Fuentes: 61A-MT1-1.P1b, 61A-MT1-3.P1b, 61A-MT2-1.P1, 61A-MT2-2.P1, 61A-MT2-3.P1,
FT96-PS5-T.</small>
:::

[Solución del ejercicio 3-1-04](./soluciones-3-1.md#ejercicio-3-1-04)

::: predecir 3-1-05 ¿Es una lista de números?
**(1)** Con la definición «una lista de números es `'()`, o `(cons n l)` con `n` un número y `l` una
lista de números», clasificar cada dato.

<small>Fuentes: TLS-4.21-4.25, HtDP2e-ej-130.</small>
:::

[Solución del ejercicio 3-1-05](./soluciones-3-1.md#ejercicio-3-1-05)

::: ejercicio 3-1-06 Tres listas de ejemplo
**(1)** Dar tres ejemplos de cada definición de datos (listas de planetas, de platos y de colores),
distintos entre sí y uno de ellos vacío. Después, escribir `lista-de-booleanos?`, que responde si
un valor cualquiera es una lista de booleanos, siguiendo su definición de datos cláusula por
cláusula.

<small>Fuentes: HtDP2e-ej-129, HtDP2e-ej-131.</small>
:::

[Solución del ejercicio 3-1-06](./soluciones-3-1.md#ejercicio-3-1-06)

::: predecir 3-1-07 Un poema como lista
**(1)** El mismo poema está escrito como lista de cadenas y como lista de listas de palabras.
Predecir unos valores y escribir, solo con `car` y `cdr`, las expresiones que sacan una línea o una
palabra.

<small>Fuente: HtDP2e-ej-171.</small>
:::

[Solución del ejercicio 3-1-07](./soluciones-3-1.md#ejercicio-3-1-07)

::: predecir 3-1-08 De la cita a los cons
**(1)** Escribir cada lista citada usando solo `cons`, `'()` y los átomos, sin citar ninguna lista
que no sea la vacía.

<small>Fuente: ML-2.13.</small>
:::

[Solución del ejercicio 3-1-08](./soluciones-3-1.md#ejercicio-3-1-08)

::: ejercicio 3-1-13 Agregar si es del mismo tipo
**(1)** Escribir `tipo`, que devuelve el tipo de un valor como símbolo, y
`antepuesto-si-mismo-tipo`, que antepone `x` a la lista `l` solo si `x` es del mismo tipo que los
elementos de `l`, y si no devuelve el símbolo `tipo-distinto`. A una lista vacía se le puede
anteponer cualquier valor.

<small>Fuente: MIC-6.1.</small>
:::

[Solución del ejercicio 3-1-13](./soluciones-3-1.md#ejercicio-3-1-13)

## Dificultad (2)

::: predecir 3-1-09 Listas y naturales
**(2)** Una lista se construye como un natural: la vacía hace de cero y `cons`, de sucesor. Emparejar
cada operación de listas con la de naturales que hace el mismo papel. ¿Qué le corresponde a `car`?

<small>Fuente: CS2500-S23-Lab6-2.</small>
:::

[Solución del ejercicio 3-1-09](./soluciones-3-1.md#ejercicio-3-1-09)

::: predecir 3-1-10 Si cons agregara al final
**(2)** Tres preguntas sobre otros constructores posibles para las listas: uno que agrega al final,
y otro juego hecho con la lista de un elemento y la concatenación. ¿Por qué, con `'()` y `cons`,
cada lista se escribe de una sola manera?

<small>Fuentes: ML-2.3, ML-2.4, ML-2.14.</small>
:::

[Solución del ejercicio 3-1-10](./soluciones-3-1.md#ejercicio-3-1-10)

::: ejercicio 3-1-11 ¿Una lista propia?
**(2)** Escribir `lista-propia?`, que responde si un valor es una lista propia: `'()`, o un par cuyo
`cdr` es una lista propia. Sin usar `list?`.

<small>Fuente: TSPL-2.9.8.</small>
:::

[Solución del ejercicio 3-1-11](./soluciones-3-1.md#ejercicio-3-1-11)

::: ejercicio 3-1-12 Una especificación inductiva
**(2)** Las listas de símbolos y las listas de listas de símbolos están dadas por dos gramáticas.
Escribir un predicado para cada una, con una cláusula por regla de la gramática.

<small>Fuente: UVA-P1-1.</small>
:::

[Solución del ejercicio 3-1-12](./soluciones-3-1.md#ejercicio-3-1-12)
