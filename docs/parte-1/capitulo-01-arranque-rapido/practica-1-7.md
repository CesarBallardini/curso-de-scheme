# Práctica de la sección 1.7

Ejercicios de la sección «[1.7 Variables léxicas](./seccion-1-7.md)» del [capítulo 1](./index.md). Los tres primeros,
marcados con ★, son el recorrido mínimo de la sección; los quince siguientes sirven para practicar
más, y no hace falta resolverlos todos. La dificultad va de (1), que se resuelve con lo que presenta
la sección, a (3), que pide elaboración propia; los de esta página son de dificultad (1) y (2). Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-1-7.md).

Cómo se resuelve un ejercicio, y cómo se responde una tabla de «predecir el valor», se explica en
la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). Cada fila se comprueba con su
botón o con Enter. El valor se escribe como lo escribe el intérprete; si es un procedimiento, se
responde `procedimiento`, y si la expresión da un error, `error`.

En los ejercicios de «predecir el valor» de esta sección, la pregunta es casi siempre **qué
variable ve cada aparición de un nombre**. Conviene responder primero en papel, buscando para cada
nombre la ligadura más cercana que lo encierra, y recién después ejecutar las expresiones para
comprobarlo.

Varios ejercicios piden escribir algo de una manera determinada: sin `let`, con un `let`, sin
nombres sombreados. **Verificar** compara valores, y no puede ver cómo se escribió el código: la
restricción es parte del ejercicio, y la controla quien lo resuelve.

## ★ Imprescindibles

::: ejercicio 1-7-01 Quitar el azúcar de let
★ **(1)** El bloque muestra, en comentarios, cuatro procedimientos escritos con `let`. Escribir el
cuerpo de cada uno **sin `let`**, como la aplicación de un `lambda` a los valores de las variables,
de modo que dé los mismos resultados. El tercero tiene un `let` dentro de otro, y el cuarto liga una
variable a un procedimiento.

<small>Fuente: 6090-HW4-1.</small>
:::

[Solución del ejercicio 1-7-01](./soluciones-1-7.md#ejercicio-1-7-01)

::: predecir 1-7-02 Un let que intercambia + y -
★ **(1)** Predecir el valor de siete expresiones en las que un `let` liga `+` al procedimiento de
restar y `-` al de sumar, a veces con un `let` dentro de otro.

<small>Fuente: 61A-MT1-3.P1a-3.</small>
:::

[Solución del ejercicio 1-7-02](./soluciones-1-7.md#ejercicio-1-7-02)

::: ejercicio 1-7-03 Nombrar las subexpresiones repetidas
★ **(1)** El bloque muestra, en comentarios, tres procedimientos que calculan dos o tres veces la
misma subexpresión. Reescribir cada uno con un `let`, de modo que cada subexpresión repetida
aparezca una sola vez, **sin simplificar el álgebra**: `(* 3 x)` se nombra, y no se reemplaza la
cuenta por otra equivalente.

<small>Fuentes: TSPL-2.4.1, CS2500-S23-Lab1-7, HtDP2e-ej-261.</small>
:::

[Solución del ejercicio 1-7-03](./soluciones-1-7.md#ejercicio-1-7-03)

## Dificultad (1)

::: predecir 1-7-04 let frente a let*
**(1)** Con una variable global `a` que vale 7, predecir el valor de seis expresiones con `let`,
`let*` y `let` anidados, en las que la expresión de una variable usa otra. Alguna da un error.

<small>Fuente: 61A-MT1-2.P1a-3.</small>
:::

[Solución del ejercicio 1-7-04](./soluciones-1-7.md#ejercicio-1-7-04)

::: predecir 1-7-05 ¿Qué x ve cada expresión?
**(1)** Una variable global `x`, un procedimiento cuyo parámetro también se llama `x` y otro que
usa la `x` global. Predecir el valor de siete expresiones, algunas con un `let` que liga otra `x`.

<small>Fuentes: Q1-5, TSPL-2.4.2.</small>
:::

[Solución del ejercicio 1-7-05](./soluciones-1-7.md#ejercicio-1-7-05)

::: ejercicio 1-7-06 Dónde se liga cada nombre
**(1)** En un programa con varias variables `x` e `y`, cada ligadura tiene una letra y cada
aparición un número. **Parte A:** responder, para cada aparición, a qué ligadura se refiere. Entre
las ligaduras hay un `lambda` dentro de otro que repite el nombre de su parámetro.

<small>Fuentes: HtDP2e-ej-300, HtDP2e-ej-301, HtDP2e-ej-303.</small>
:::

::: predecir 1-7-06
**Parte B:** predecir el valor de tres expresiones del mismo programa.
:::

[Solución del ejercicio 1-7-06](./soluciones-1-7.md#ejercicio-1-7-06)

::: ejercicio 1-7-07 Trazas con nombres locales
**(1)** Completar tres trazas: la evaluación de un `let`, la de un procedimiento con un `define`
interno y la de un `let*`, paso a paso, como en las trazas del texto. Las subexpresiones se
evalúan de izquierda a derecha.

<small>Fuentes: HtDP2e-ej-263, HtDP2e-ej-265.</small>
:::

[Solución del ejercicio 1-7-07](./soluciones-1-7.md#ejercicio-1-7-07)

::: ejercicio 1-7-08 El máximo de dos con let
**(1)** Escribir `mayor-ganancia`, que recibe lo que vendieron y lo que gastaron dos negocios
(cuatro números) y devuelve la mayor de las dos ganancias. Nombrar las dos ganancias con un `let`.

<small>Fuente: PRE-1.4.</small>
:::

[Solución del ejercicio 1-7-08](./soluciones-1-7.md#ejercicio-1-7-08)

::: ejercicio 1-7-09 Áreas de rombo, trapecio y triángulo
**(1)** Escribir `area-rombo`, que recibe las dos diagonales; `area-trapecio`, que recibe las dos
bases y la altura; y `area-triangulo`, que recibe los tres lados y usa la fórmula de Herón con el
semiperímetro en un `let`.

<small>Fuente: UCO-P1-E10.</small>
:::

[Solución del ejercicio 1-7-09](./soluciones-1-7.md#ejercicio-1-7-09)

::: predecir 1-7-10 Ámbito y definiciones locales
**(1)** Predecir el valor de diez expresiones: un procedimiento que lee una tasa global, llamado
dentro de un `let` que liga otra tasa; procedimientos cuyos parámetros tienen el nombre de una
variable global; y un procedimiento con dos definiciones internas.

<small>Fuente: COMP210-S03-Lab07.</small>
:::

[Solución del ejercicio 1-7-10](./soluciones-1-7.md#ejercicio-1-7-10)

## Dificultad (2)

::: predecir 1-7-11 Un nombre en su propia definición
**(2)** En cada expresión, un nombre aparece dentro de la expresión que le da su valor: en un `let`,
en un `let*`, en el cuerpo de un procedimiento, en una definición interna y en una definición
global. Predecir el valor de cada una, o si da un error.

<small>Fuente: HtDP2e-ej-302.</small>
:::

[Solución del ejercicio 1-7-11](./soluciones-1-7.md#ejercicio-1-7-11)

::: ejercicio 1-7-12 Renombrar para no sombrear
**(2)** El bloque muestra, en comentarios, tres procedimientos con un `let` dentro de otro, en los
que una variable de adentro hace sombra a una de afuera. Reescribirlos **cambiando nombres de
variables**, de modo que ninguna quede sombreada y los resultados sean los mismos.

<small>Fuente: TSPL-2.4.3.</small>
:::

[Solución del ejercicio 1-7-12](./soluciones-1-7.md#ejercicio-1-7-12)

::: predecir 1-7-13 Una variable libre en el auxiliar
**(2)** Un registro de lluvia es un par `(mes . milímetros)`. Un predicado auxiliar, definido en el
nivel superior, usa una variable `meses` que es parámetro del procedimiento que lo llama.
**Partes A y B:** predecir qué responde el intérprete, primero sin una `meses` global y después con
una.

<small>Fuentes: CS3-sp92-mt2-P3a, CS3-sp92-mt2-P3b.</small>
:::

::: ejercicio 1-7-13
**Parte C:** escribir la versión correcta, con `meses` como parámetro del auxiliar.
:::

[Solución del ejercicio 1-7-13](./soluciones-1-7.md#ejercicio-1-7-13)

::: ejercicio 1-7-14 Un rombo dado por sus vértices
**(2)** Un punto del plano es un par `(x . y)`. Escribir `area-rombo-por-vertices`, que recibe los
cuatro vértices de un rombo, en el orden en que se recorre su borde, y devuelve su área. Nombrar
con un `let` el largo de las dos diagonales.

<small>Fuente: UCO-P1-E13.</small>
:::

[Solución del ejercicio 1-7-14](./soluciones-1-7.md#ejercicio-1-7-14)

::: ejercicio 1-7-15 Distancia de un punto a una recta
**(2)** Escribir `distancia-a-recta`, que recibe los coeficientes a, b y c de la recta
a·x + b·y + c = 0 y un punto, y devuelve la distancia del punto a la recta; y
`distancia-a-recta-por-puntos`, que recibe dos puntos de la recta y el punto, nombra los
coeficientes con un `let` y usa `distancia-a-recta`.

<small>Fuente: UCO-P1-E14.</small>
:::

[Solución del ejercicio 1-7-15](./soluciones-1-7.md#ejercicio-1-7-15)

::: ejercicio 1-7-16 Comparar precios con let*
**(2)** Completar el `let*` de `comparacion`, que recibe dos artículos con sus precios y devuelve una
frase, como lista de símbolos y números, que dice cuál cuesta más y por cuánto, o que cuestan lo
mismo.

<small>Fuente: CS3-su98-mt1-P4.</small>
:::

[Solución del ejercicio 1-7-16](./soluciones-1-7.md#ejercicio-1-7-16)

::: ejercicio 1-7-17 Expandir and, or y let
**(2)** Reescribir dos procedimientos **sin `let`, `and` ni `or`**, solo con `lambda` e `if`, con
los mismos resultados: uno es un `let` cuyo cuerpo es un `and`, y el otro, un `or` de dos
expresiones.

<small>Fuentes: TSPL-3.1.1, TSPL-3.1.2.</small>
:::

[Solución del ejercicio 1-7-17](./soluciones-1-7.md#ejercicio-1-7-17)

::: predecir 1-7-18 Veintiséis expresiones de repaso
**(2)** Con una lista `frase` definida antes de la tabla, predecir el valor de veintiséis expresiones
que repasan las secciones 1.1 a 1.7: listas, aritmética, `and`, `or`, `cond`, `let` y `let*`.
Varias dan un error, y algunas tienen una trampa.

<small>Fuente: CS3-su98-mt1-P1.</small>
:::

[Solución del ejercicio 1-7-18](./soluciones-1-7.md#ejercicio-1-7-18)
