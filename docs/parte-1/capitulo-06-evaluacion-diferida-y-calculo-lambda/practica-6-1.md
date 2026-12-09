# Práctica de la sección 6.1

Ejercicios de la sección «[6.1 Orden de evaluación](./seccion-6-1.md)» del [capítulo 6](./index.md).
Los marcados con ★, «Predecir en cada orden» y «Un si que es procedimiento», están en el texto de la
sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la semana:
si hay media hora, el recorrido sugerido es **6-1-04** (cómo se descubre si algo es una forma
especial) y, si sobra tiempo, **6-1-05** (cuánto trabajo hace cada orden). El resto es práctica
optativa, con solución. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-6-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

En las tablas, un cálculo que no termina se responde con la palabra `no-termina`: el navegador lo
corta a los 5 segundos, así que esas filas tardan en corregirse. En el texto, el mismo cálculo se
escribe $\bot$.

## Dificultad (1)

::: predecir 6-1-03 Estrictos e indulgentes en otros lenguajes
**(1)** En la primera tabla, decidir cómo trata a sus operandos cada construcción, según la
definición de su lenguaje: si es estricta (calcula todos antes de dar el resultado), indulgente
(puede dar el resultado sin calcular alguno), o si la definición no lo dice y lo deja a cada
implementación. Para los lenguajes que no se conocen, buscar la respuesta en su documentación es
parte del ejercicio. En la segunda tabla, decidir si cada frase es una razón a favor de la semántica
estricta o de la indulgente.

<small>Fuentes: ML-12.1, ML-12.2.</small>
:::

[Solución del ejercicio 6-1-03](./soluciones-6-1.md#ejercicio-6-1-03)

## Dificultad (2)

::: predecir 6-1-04 ¿Forma especial o procedimiento?
**(2)** ¿Cómo se descubre si una construcción de Scheme es una forma especial o un procedimiento,
sin leer su definición? La primera tabla prueba dos ideas: ponerle un segundo operando que da
error, y escribir su nombre solo, sin paréntesis. Predecir cada valor (un valor, `error` o
`procedimiento`), y pensar cuáles filas sirven de prueba y cuáles no. Con eso, clasificar las
construcciones de la segunda tabla.

<small>Fuentes: 61A-H1.6.</small>
:::

[Solución del ejercicio 6-1-04](./soluciones-6-1.md#ejercicio-6-1-04)

::: predecir 6-1-05 Contar multiplicaciones en cada orden
**(2)** El bloque define `cuadrado`, `cubo`, con cuerpo `(* x (cuadrado x))`, y
`suma-de-cuadrados`. Primero, predecir el valor de dos llamadas. Después, escribir cuántas
multiplicaciones hace cada llamada en orden aplicativo y en orden normal: la respuesta es un número.
Conviene escribir la traza de cada llamada en papel, un paso por renglón, como en la sección: en
orden normal, un argumento sin calcular se copia tantas veces como aparece su parámetro en el
cuerpo.

<small>Fuentes: UA06-C1-E6, 61A-MT1-1.P3, MIC-8.1.</small>
:::

[Solución del ejercicio 6-1-05](./soluciones-6-1.md#ejercicio-6-1-05)

::: predecir 6-1-06 Una conjunción que recorre todo
**(2)** `iguales-con-y?` pregunta si dos listas tienen los mismos elementos en el mismo orden,
usando el procedimiento `y` de la sección 2.5 en lugar de `and`. Predecir lo que responde con cada
par de listas.

<small>Fuentes: ML-3.74.</small>
:::

::: ejercicio 6-1-06 Una conjunción que recorre todo
Escribir `iguales?`, que responde lo mismo que `iguales-con-y?` cuando las dos listas tienen el
mismo largo, pero que responde `#f` (y no un error) cuando tienen largos distintos, y que deja de
comparar en la primera diferencia. Sin usar el procedimiento `y`. Verificar prueba también un par
de listas cuyos primeros elementos difieren y cuyos restos harían fallar a `iguales-con-y?`.
:::

[Solución del ejercicio 6-1-06](./soluciones-6-1.md#ejercicio-6-1-06)

::: predecir 6-1-07 Azar con semilla: ¿importa el orden?
**(2)** En algunos dialectos de Lisp, `(random 10)` devuelve un número al azar entre 0 y 9, distinto
en cada llamada: guarda su semilla adentro y la cambia. La biblioteca del curso tiene, en cambio,
`(aleatorio semilla n)`, que devuelve el par `(k . siguiente-semilla)`. Predecir el valor de las
expresiones de la primera tabla. En la segunda, decidir si el valor podría cambiar en un intérprete
que calculara los operandos de derecha a izquierda en lugar de izquierda a derecha.

<small>Fuentes: 61A-MT1-3.P4.</small>
:::

[Solución del ejercicio 6-1-07](./soluciones-6-1.md#ejercicio-6-1-07)

::: predecir 6-1-08 ¿Es total?
**(2)** El bloque define tres funciones con recursiones que no son naturales: `ackermann`, sobre dos
naturales; `intercambiada`, sobre datos que son átomos o listas de dos datos; y `collatz`, sobre
naturales positivos. Predecir cada valor (un valor o `no-termina`). Después, decidir si cada función
es total (termina con todos los datos de su dominio), parcial, o si nadie lo sabe.

<small>Fuentes: TLS-A, TLS-shuffle, TLS-C, TFP-ej-ackermann, BB-ej-3.2.</small>
:::

[Solución del ejercicio 6-1-08](./soluciones-6-1.md#ejercicio-6-1-08)

::: predecir 6-1-09 Una función que no avanza
**(2)** `mayor-que-si-misma` se define con una ecuación que parece decir que su valor en `n` es uno
más que su valor en `n`. Predecir los valores de la primera tabla. En la segunda, decidir si cada
paso de un razonamiento sobre esa ecuación vale o no vale.

<small>Fuentes: TFP-ej-bucle.</small>
:::

[Solución del ejercicio 6-1-09](./soluciones-6-1.md#ejercicio-6-1-09)
