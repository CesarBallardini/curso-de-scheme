# Práctica de la sección 2.7

Ejercicios de la sección «[2.7 Razonamiento ecuacional](./seccion-2-7.md)» del
[capítulo 2](./index.md). Los dos marcados con ★, «La ley del if, caso falso» y «Un par hecho de
procedimientos», están en el texto de la sección. Los de esta página están ordenados por
dificultad, y son más de los que caben en la semana: el recorrido sugerido es **2-7-03** y
**2-7-09**, unos treinta y cinco minutos en total. El resto es práctica optativa, con solución y
pruebas. Las soluciones, con la demostración completa de cada ejercicio, están en la
[página de soluciones](./soluciones-2-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

**Cómo se hace una demostración guiada.** Varios ejercicios dan una demostración paso a paso, en una
tabla. Cada fila es un paso, `E1 = E2`, y se elige en el menú lo que lo justifica: una definición,
una regla del `if`, una ley, el caso que se supone. Algunas filas son pasos falsos, que se marcan
con «no vale». Una tabla de «escribir» pide una expresión para un caso concreto, y una de
«predecir» comprueba la propiedad con valores. Verificar compara la expresión escrita por su valor:
no puede saber si es la forma pedida, y la solución lo dice.

## Dificultad (1)

::: predecir 2-7-03 Resto y anteponer
**(1)** Dos demostraciones con la notación de listas y las leyes de los pares: el resto de
`'(7 4 9)` es `'(4 9)`, y anteponer 5 a `'(7 4 9)` da `'(5 7 4 9)`.

<small>Fuentes: ML-2.22, ML-2.23.</small>
:::

[Solución del ejercicio 2-7-03](./soluciones-2-7.md#ejercicio-2-7-03)

::: predecir 2-7-04 Simplificar el k-ésimo
**(1)** Con la definición de `k-esimo` de la sección 1.8, simplificar `(k-esimo (cons x s) k)`
sabiendo que `k` es mayor que 1, y `(k-esimo (cons x (cons y s)) (+ n 2))` sabiendo que `n` es por
lo menos 1. La primera simplificación va paso a paso en la tabla; las dos se escriben al final.

<small>Fuentes: ML-3.4, ML-3.5.</small>
:::

[Solución del ejercicio 2-7-04](./soluciones-2-7.md#ejercicio-2-7-04)

::: ejercicio 2-7-05 Un caso base de más
**(1)** `combinaciones`, por la regla de Pascal, tiene tres casos base: `(< n k)`, `(= n k)` y
`(= k 0)`. Escribir la definición sin el caso `(= n k)`, de modo que dé los mismos valores.

<small>Fuente: CA-12.13.</small>
:::

::: predecir 2-7-05 Un caso base de más
Después, decidir qué caso base sobra, y predecir dos valores de la definición sin él.
:::

[Solución del ejercicio 2-7-05](./soluciones-2-7.md#ejercicio-2-7-05)

::: predecir 2-7-06 ¿Qué calcula?
**(1)** Un inventario es una lista de pares, la cantidad de cada producto y su nombre. Predecir qué
devuelve `misterio` con cuatro inventarios, y elegir el nombre que dice lo que calcula.

<small>Fuente: FRBA-Final-2017.</small>
:::

[Solución del ejercicio 2-7-06](./soluciones-2-7.md#ejercicio-2-7-06)

## Dificultad (2)

::: predecir 2-7-07 implica cumple sus ecuaciones
**(2)** Demostrar la segunda ecuación de la implicación,
`(y (no p) (implica p q)) = (no p)`, partiendo en dos casos según `p`.

<small>Fuente: ML-1.11.</small>
:::

[Solución del ejercicio 2-7-07](./soluciones-2-7.md#ejercicio-2-7-07)

::: predecir 2-7-08 if anidados y and
**(2)** Demostrar por casos que `(if p (if q x y) z)` es igual a
`(cond ((and p q) x) (p y) (else z))`, y comparar los dos lados cuando `q` no tiene valor. ¿Pasa lo
mismo si en lugar de `and` se usa un procedimiento?

<small>Fuente: ML-2.2.</small>
:::

[Solución del ejercicio 2-7-08](./soluciones-2-7.md#ejercicio-2-7-08)

::: predecir 2-7-09 cons no confunde
**(2)** Tres demostraciones por el absurdo: la lista vacía nunca es un `cons`, y dos `cons` con
primeros distintos, o con restos distintos, son distintos.

<small>Fuentes: ML-2.15, ML-2.16, ML-2.17.</small>
:::

[Solución del ejercicio 2-7-09](./soluciones-2-7.md#ejercicio-2-7-09)

::: predecir 2-7-10 Variantes del factorial
**(2)** Seis funciones con la forma del factorial, con la combinación en un orden o en el otro.
Predecir unos valores, decir qué calcula cada resta y si dar vuelta los operandos cambia el valor.

<small>Fuente: CA-2.6.</small>
:::

[Solución del ejercicio 2-7-10](./soluciones-2-7.md#ejercicio-2-7-10)

::: ejercicio 2-7-11 Dos sumas que coinciden
**(2)** Escribir `suma-sobre-el-primero`, la suma de dos naturales con sucesores, recurriendo sobre
el primer argumento en lugar del segundo. Las pruebas la comparan con `suma-por-sucesor`; la
solución razona por qué coinciden siempre.

<small>Fuente: C311-a0-11.</small>
:::

[Solución del ejercicio 2-7-11](./soluciones-2-7.md#ejercicio-2-7-11)

::: ejercicio 2-7-12 El cuadrado sin multiplicar
**(2)** De la identidad $(n+1)^2 = n^2 + 2n + 1$, sacar una definición recursiva del cuadrado de un
natural que no multiplique: sin `*`, sin `expt` y sin `cuadrado`.

<small>Fuente: CS2500-S23-Lab6-10.</small>
:::

[Solución del ejercicio 2-7-12](./soluciones-2-7.md#ejercicio-2-7-12)

::: ejercicio 2-7-13 Horner: muchos puntos o álgebra
**(2)** Escribir `puntos-distintos`, que recorre los enteros de un intervalo y devuelve aquellos en
los que dos funciones no valen lo mismo. Con el polinomio del ejercicio 2-3-01 y su forma de
Horner, la lista es vacía. ¿Alcanza eso para saber que las dos expresiones son iguales?

<small>Fuente: CS2500-S23-HW1-4.</small>
:::

[Solución del ejercicio 2-7-13](./soluciones-2-7.md#ejercicio-2-7-13)

::: ejercicio 2-7-14 La φ de Euler
**(2)** Escribir `phi`: la cantidad de naturales entre 1 y `m` que son coprimos con `m`. Las pruebas
miran unos valores y también unas propiedades, como que $\varphi(p) = p - 1$ si `p` es primo.

<small>Fuente: L99-P34.</small>
:::

[Solución del ejercicio 2-7-14](./soluciones-2-7.md#ejercicio-2-7-14)

## Dificultad (3)

::: ejercicio 2-7-15 La única implicación
**(3)** De las dieciséis funciones de dos booleanos, ¿cuántas cumplen las dos ecuaciones de la
implicación? Escribir las funciones que las recorren todas y devuelven las que cumplen.

<small>Fuente: ML-1.12.</small>
:::

[Solución del ejercicio 2-7-15](./soluciones-2-7.md#ejercicio-2-7-15)

::: predecir 2-7-16 Una sola manera de escribir cada lista
**(3)** Con las tres demostraciones del ejercicio 2-7-09, demostrar que cada lista se escribe de una
sola manera: como `'()` o como un `cons`, con un solo primero y un solo resto.

<small>Fuente: ML-2.18.</small>
:::

[Solución del ejercicio 2-7-16](./soluciones-2-7.md#ejercicio-2-7-16)
