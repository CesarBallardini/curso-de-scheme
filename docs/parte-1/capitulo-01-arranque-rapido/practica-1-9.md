# Práctica de la sección 1.9

Ejercicios de la sección «[1.9 Otras formas](./seccion-1-9.md)» del [capítulo 1](./index.md). Los tres
primeros, marcados con ★, son el recorrido mínimo de la sección; los tres siguientes sirven para
practicar más, y no hace falta resolverlos todos. La dificultad va de (1), que se resuelve con lo
que presenta la sección, a (2), que pide un poco de elaboración propia. Las soluciones, explicadas
paso a paso, están en la [página de soluciones](./soluciones-1-9.md).

Cómo se resuelve un ejercicio, y cómo se escribe la respuesta de uno de «predecir el valor», se
explica en la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). El valor se escribe
como lo escribe el intérprete, sin comilla; si la expresión da un error, la respuesta es `error`.

## ★ Imprescindibles

::: predecir 1-9-01 Las formas nuevas en expresiones cortas
★ **(1)** Predecir el valor de quince expresiones que usan promesas, `sort`, `aleatorio`, el símbolo
`λ` citado y los caracteres delimitadores. Cada valor se escribe como lo escribe el intérprete:
`3`, `(3 2 1)`, `x`. Si la expresión da un error, `error`.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 1-9-01](./soluciones-1-9.md#ejercicio-1-9-01)

::: ejercicio 1-9-02 Ordenar
★ **(1)** Escribir dos procedimientos con `sort`: `de-mayor-a-menor`, que ordena una lista de
números del mayor al menor, y `por-largo`, que ordena una lista de cadenas de la más corta a la más
larga y deja en su orden original a las del mismo largo.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 1-9-02](./soluciones-1-9.md#ejercicio-1-9-02)

::: ejercicio 1-9-03 Dos dados
★ **(1)** Escribir `dos-dados`, que recibe una semilla y devuelve una lista de tres elementos: el
valor del primer dado, el del segundo y la semilla que dejó el segundo. Un dado vale de 1 a 6. El
segundo dado se tira con la semilla que dejó el primero.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 1-9-03](./soluciones-1-9.md#ejercicio-1-9-03)

## Dificultad (1)

::: predecir 1-9-04 ¿Qué es cada texto?
**(1)** Cada texto se lee como lo leería el intérprete, sin evaluarlo. Elegir de qué clase de dato es
cada uno: símbolo, carácter, cadena, lista o número.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 1-9-04](./soluciones-1-9.md#ejercicio-1-9-04)

## Dificultad (2)

::: ejercicio 1-9-05 Reconocer una abstracción
**(2)** Escribir `abstraccion?`, que responde si un dato es una lista de tres elementos cuyo primero
es el símbolo `λ`, y `parametro-de`, que devuelve el segundo elemento de una abstracción. Los datos
no se evalúan ni tienen todavía significado: es solo reconocer su forma.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 1-9-05](./soluciones-1-9.md#ejercicio-1-9-05)

::: ejercicio 1-9-06 Los dos primeros de un flujo
**(2)** Un flujo es un par cuyo `car` es el primer elemento y cuyo `cdr` es una promesa del resto.
Escribir `primeros-dos`, que recibe un flujo de al menos dos elementos y devuelve la lista de sus dos
primeros elementos.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 1-9-06](./soluciones-1-9.md#ejercicio-1-9-06)
