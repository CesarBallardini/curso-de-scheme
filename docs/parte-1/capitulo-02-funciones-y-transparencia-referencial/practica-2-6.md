# Práctica de la sección 2.6

Ejercicios de la sección «[2.6 El modelo de sustitución](./seccion-2-6.md)» del
[capítulo 2](./index.md). Los tres marcados con ★, «¿Qué regla se usa?», «La traza de 3 por 5» y
«¿Son coprimos?», están en el texto de la sección. Los de esta página están ordenados por
dificultad, y son más de los que caben en la semana: el recorrido sugerido es **2-6-04**,
**2-6-11**, **2-6-12** y **2-6-14**, unos setenta minutos en total. El resto es práctica optativa,
con solución y pruebas. Las soluciones, explicadas paso a paso, con la regla de cada paso, están en
la [página de soluciones](./soluciones-2-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

**Cómo se escribe una traza.** Muchos ejercicios piden una traza, y se escribe como en el
ejercicio 2-6-01: una lista citada de expresiones, desde la de partida hasta el valor.

- Cada expresión sale de la anterior por un paso de las reglas de la sección. El nombre de un
  procedimiento y su aplicación van en un solo paso, y los operandos se evalúan de izquierda a
  derecha.
- Un valor que es una lista, un par o un símbolo se escribe citado, `'(4 25 9)` o `'mediano`, para
  que el paso siga siendo una expresión que vale lo mismo que las otras.
- Cada paso se puede probar antes de Verificar: copiado sin la comilla de la lista, en el mismo
  bloque, tiene que dar el valor final.
- Verificar comprueba el principio y el final de la traza y los pasos por los que cualquier traza
  correcta tiene que pasar; los pasos intermedios que se agreguen no molestan. No comprueba que
  cada paso salga del anterior por una sola regla: eso lo muestra la solución.

## Dificultad (1)

::: ejercicio 2-6-04 Trazas de expresiones anidadas
**(1)** Escribir seis trazas: el doble del doble de 5; la suma de dos dobles de 5 (¿se calcula
`(doble 5)` una sola vez?); la distancia al origen del punto (3, 4); el cubo del cubo de 2; la
altura que alcanza en la pared una escalera de 5 metros con el pie a 3 metros de la pared; y un
`cond` que clasifica `(* 2 3)`.

<small>Fuentes: HtDP2e-ej-21, HtDP2e-ej-22, HtDP2e-ej-121, C211-24-ps2a, CA-1.16,
CS2500-S23-Lab1-12.</small>
:::

[Solución del ejercicio 2-6-04](./soluciones-2-6.md#ejercicio-2-6-04)

::: predecir 2-6-05 Trazas con cadenas y booleanos
**(1)** Antes de las trazas, predecir el valor de `insertada`, que pone un guion bajo en una
posición de una cadena.

<small>Fuentes: HtDP2e-ej-23, HtDP2e-ej-24, HtDP2e-ej-26.</small>
:::

::: ejercicio 2-6-05 Trazas con cadenas y booleanos
Escribir tres trazas: la primera letra de `"mate"` con `substring`; `(implica #t #f)`, con las
funciones de la sección 2.5, resolviendo cada llamada a `no` y a `o` en un solo paso; y
`(insertada "helado" 3)`.
:::

[Solución del ejercicio 2-6-05](./soluciones-2-6.md#ejercicio-2-6-05)

::: predecir 2-6-06 Evaluar a mano, con errores
**(1)** Una sesión con un precio y un promedio. Algunas expresiones no tienen valor: el intérprete
se detiene con un error. La solución dice en qué paso de la sustitución aparece cada error.

<small>Fuente: COMP210-S03-HW1-2.</small>
:::

[Solución del ejercicio 2-6-06](./soluciones-2-6.md#ejercicio-2-6-06)

::: predecir 2-6-07 Valores en un entorno dado
**(1)** Unos nombres definidos, algunos con el valor de otros, y dos procedimientos. Predecir el
valor de cada expresión. Dos filas tienen un `let` que liga un nombre que también aparece en un
procedimiento: ¿cuál de las dos ligaduras usa el cuerpo del procedimiento?

<small>Fuente: CS017-F18-HW2-2.</small>
:::

[Solución del ejercicio 2-6-07](./soluciones-2-6.md#ejercicio-2-6-07)

::: predecir 2-6-08 Predecir programas con cond
**(1)** Dos programas de examen: un pedido con descuento por cantidad, y el cuadrante de un punto
del plano. Los registros se guardan en listas, y cada campo se lee con su selector.

<small>Fuentes: CS2500-F14-Ex1-2, CS2500-F17-Ex1-1.</small>
:::

[Solución del ejercicio 2-6-08](./soluciones-2-6.md#ejercicio-2-6-08)

::: ejercicio 2-6-09 Reescribir con reglas
**(1)** Las reglas de la sección no son las únicas posibles. El bloque trae dos juegos de reglas
que reescriben datos, no expresiones de Scheme: uno para sumar naturales escritos con `suc`, y otro
para saber si un elemento pertenece a una secuencia. Aplicarlas a mano y escribir las trazas.

<small>Fuentes: ML-10.4, ML-10.11.</small>
:::

[Solución del ejercicio 2-6-09](./soluciones-2-6.md#ejercicio-2-6-09)

::: ejercicio 2-6-10 Un factorial sin caso base, paso a paso
**(1)** El bloque trae un borrador del factorial que se olvidó del caso base. Escribir los cinco
primeros pasos de su traza con 3, y después el factorial corregido.

<small>Fuente: L3-ej4.</small>
:::

::: predecir 2-6-10 Un factorial sin caso base
¿Qué devuelve el borrador?
:::

[Solución del ejercicio 2-6-10](./soluciones-2-6.md#ejercicio-2-6-10)

::: ejercicio 2-6-11 Contar pasos
**(1)** Escribir tres funciones que cuentan en lugar de calcular: cuántas multiplicaciones hace el
factorial, y cuántas llamadas hacen el mcd por búsqueda y el de Euclides. Cada una sigue la
recursión de la función que cuenta. Después, comparar las dos cuentas del mcd con 1071 y 462.

<small>Fuentes: MITP-ps4-1, HtDP2e-ej-439, HtDP2e-ej-440.</small>
:::

[Solución del ejercicio 2-6-11](./soluciones-2-6.md#ejercicio-2-6-11)

::: predecir 2-6-23 Expandir la diferencia de dos listas
**(1)** `sobrante` empareja los elementos de dos listas, uno con uno, y devuelve lo que sobra de la
más larga. Predecir sus valores.

<small>Fuentes: DP-5.1-2, DP-5.1-1.</small>
:::

::: ejercicio 2-6-23 Expandir la diferencia de dos listas
Escribir las trazas de `sobrante` con tres soles y dos lunas, y con un sol y dos lunas. ¿Crece la
expresión, como en el producto, o se queda del mismo tamaño, como en el mcd?
:::

[Solución del ejercicio 2-6-23](./soluciones-2-6.md#ejercicio-2-6-23)

## Dificultad (2)

::: ejercicio 2-6-12 Trazas con definiciones y cond
**(2)** Escribir cuatro trazas: dos con el puntaje de un examen, una con el premio de un juego,
definido con `cond`, y una con un `cond` dentro de una resta.

<small>Fuentes: HtDP2e-ej-122, HtDP2e-ej-48, HtDP2e-ej-49, HtDP2e-ej-124.</small>
:::

::: predecir 2-6-12 Definiciones en orden
Una sesión de definiciones, una por fila: una de ellas usa una función que todavía no se definió.
:::

[Solución del ejercicio 2-6-12](./soluciones-2-6.md#ejercicio-2-6-12)

::: ejercicio 2-6-13 Cláusulas solapadas
**(2)** `forma-con-error` clasifica un rectángulo, pero se equivoca con los cuadrados. Escribir la
traza del caso que falla, que muestra qué cláusula gana, y después la versión corregida.

<small>Fuente: HtDP2e-ej-25.</small>
:::

[Solución del ejercicio 2-6-13](./soluciones-2-6.md#ejercicio-2-6-13)

::: ejercicio 2-6-14 Aplicativo y normal
**(2)** Escribir la traza de la misma expresión, que arma un par, en orden aplicativo y en orden
normal, con las dos variantes de la regla 4. ¿Cuál tiene más pasos, y por qué?

<small>Fuente: UA-P02-E4a.</small>
:::

[Solución del ejercicio 2-6-14](./soluciones-2-6.md#ejercicio-2-6-14)

::: ejercicio 2-6-15 Recursivo e iterativo, paso a paso
**(2)** Escribir las trazas de dos sumas de naturales que parecen iguales, de un cociente por
restas y del producto de una lista de dos números. Comparar la forma de las trazas: ¿en cuáles
quedan operaciones pendientes?

<small>Fuentes: 6090-HW4-2, COMP210-S03-HW4-3.</small>
:::

[Solución del ejercicio 2-6-15](./soluciones-2-6.md#ejercicio-2-6-15)

::: predecir 2-6-16 Funciones que devuelven funciones
**(2)** Como en el primer ejercicio de los parciales de la cátedra: aplicaciones anidadas de
funciones que reciben y devuelven funciones. La respuesta es `procedimiento` cuando el valor es un
procedimiento.

<small>Fuentes: FRSF-parcial-1C2015-ej1.5, FRSF-mc-5, FRSF-mc-7, FRSF-mc-10.</small>
:::

[Solución del ejercicio 2-6-16](./soluciones-2-6.md#ejercicio-2-6-16)

::: ejercicio 2-6-17 Otro mcd, por búsqueda
**(2)** Escribir `mcd-por-busqueda`, que prueba los candidatos desde el menor de los dos números
hacia abajo. ¿Por qué empieza por el menor? ¿Se podría escribir el mcd con la plantilla de la
sección 2.5, bajando uno de los argumentos de a uno?

<small>Fuentes: HtDP2e-ej-438, HtDP2e-ej-443.</small>
:::

[Solución del ejercicio 2-6-17](./soluciones-2-6.md#ejercicio-2-6-17)

::: ejercicio 2-6-18 mcd iterativo y mcm
**(2)** Con el `mcd` del ejemplo, que el bloque trae, escribir el mismo mcd con un `let` con nombre
(A), y el mínimo común múltiplo, probando los múltiplos del mayor (B). ¿Por qué termina la búsqueda
del mcm?

<small>Fuentes: UCO13-P3-E7, CHI-EJ-1.4..1.10, FRBA08-G3-1.16.</small>
:::

[Solución del ejercicio 2-6-18](./soluciones-2-6.md#ejercicio-2-6-18)

::: ejercicio 2-6-19 Potencia: estructural y generativa
**(2)** El bloque trae tres potencias: la de 1-8-09, la rápida del ejemplo, y una que parte el
exponente a la mitad pero hace dos llamadas. Escribir cuántas multiplicaciones hace cada una (A), y
el capital de un interés compuesto con la potencia rápida (B).

<small>Fuentes: C211-24-lab15c, C311-F15-a1-D2.</small>
:::

[Solución del ejercicio 2-6-19](./soluciones-2-6.md#ejercicio-2-6-19)

::: ejercicio 2-6-20 Un natural como cadena
**(2)** Escribir `cadena-de-cifras`, la cadena de las cifras decimales de un natural, sin
`number->string`: la última cifra es el resto por 10, y las demás son las del cociente. ¿Por qué
termina?

<small>Fuente: CS2500-S23-Lab10-1.</small>
:::

[Solución del ejercicio 2-6-20](./soluciones-2-6.md#ejercicio-2-6-20)

## Dificultad (3)

::: predecir 2-6-21 Reglas para and, or y cond
**(3)** Escribir en papel las reglas de reescritura de `and`, `or` y `cond`, como la del `if` en
la sección: qué parte se evalúa primero, y por qué expresión se reemplaza la forma según su valor.
Comprobarlas con la tabla: en varias filas, una parte que no se evalúa daría un error.

<small>Fuente: CS017-F17-HW4-8.</small>
:::

[Solución del ejercicio 2-6-21](./soluciones-2-6.md#ejercicio-2-6-21)

::: ejercicio 2-6-22 Collatz
**(3)** Desafío. La regla de Collatz lleva un par a su mitad y un impar `n` a `3n + 1`. El bloque
trae tres casos, cada uno una función que recibe la función de respaldo y devuelve una función de
un número. Escribir `collatz` en una sola línea y sin `lambda`, combinando los casos (A), y
`pasos-hasta-uno` (B). ¿Se puede argumentar que `collatz` termina, como el mcd?

<small>Fuente: C311-a1-21.</small>
:::

[Solución del ejercicio 2-6-22](./soluciones-2-6.md#ejercicio-2-6-22)
