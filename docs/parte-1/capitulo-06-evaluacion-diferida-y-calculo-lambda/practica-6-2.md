# Práctica de la sección 6.2

Ejercicios de la sección «[6.2 Evaluación diferida](./seccion-6-2.md)» del [capítulo 6](./index.md).
El marcado con ★, «Diferir la lista entera o cada elemento», está en el texto de la sección. Los de
esta página están ordenados por dificultad: si hay veinte minutos, el recorrido sugerido es
**6-2-02** (qué responde el intérprete con promesas). El resto es práctica optativa, con solución.
Las soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-6-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

En las tablas, el valor de una promesa, cumplida o no, se responde con la palabra `promesa`: el
sitio la escribe `#<<promise>>`, y Racket, `#<promise>`. Ninguna fila pide una lista que contenga
promesas, porque esa lista no tiene una escritura que se pueda responder.

## Dificultad (1)

::: predecir 6-2-02 Predecir con promesas
**(1)** El bloque define `unos`, la lista infinita de la sección: un par cuyo `cdr` es la promesa de
sí mismo. Predecir el valor de cada expresión: un valor, `error` o `promesa`. Una fila sin pregunta
es un paso de la sesión, que define un nombre para las siguientes.

<small>Fuentes: 61A-L11.1, L21-ej16, ML-7.65.</small>
:::

[Solución del ejercicio 6-2-02](./soluciones-6-2.md#ejercicio-6-2-02)

## Dificultad (2)

::: ejercicio 6-2-03 Llamada por nombre con procedimientos sin argumentos
**(2)** En la **llamada por nombre**, el paso por nombre de la sección 6.1, cada argumento llega sin calcular, y se calcula cada vez que el
cuerpo necesita su valor. Scheme no la tiene, pero se puede simular pasando cada argumento envuelto
en un procedimiento sin argumentos, `(lambda () e)`, y llamándolo donde se necesita el valor.
Escribir `si-diferido`, que hace lo que `(if c x y)` con sus tres argumentos así envueltos, y
`y-diferido`, que hace lo que `(and p q)` con sus dos argumentos envueltos. El bloque trae
`factorial-diferido`, que usa `si-diferido` y tiene que terminar, como el factorial con `if`.
Verificar prueba también ramas y segundos operandos que darían error si se calcularan.

<small>Fuentes: TSPL-12.7.5, MIC-ej-demorar.</small>
:::

[Solución del ejercicio 6-2-03](./soluciones-6-2.md#ejercicio-6-2-03)

::: predecir 6-2-04 Por qué el Fibonacci sin memoria es exponencial
**(2)** El bloque define `fibonacci-sin-memoria`, la sucesión del ejemplo 6-2-una-sola-vez con
procedimientos sin argumentos en las colas, y `elemento-sin-memoria`. Se llama **par $k$** al par
cuyo `car` es el elemento $k$, contando desde 0, y **producir el par $k$** es llamar al
procedimiento del `cdr` del par $k-1$. Primero, predecir dos valores. Después, escribir cuántas
sumas se hacen en cada caso: la respuesta es un número. Conviene leer el código de
`sumar-sin-memoria` y anotar, para cada par, qué procedimientos llama el que lo produce y qué pares
vuelven a producirse por eso. Para las dos últimas filas, compararlo con la versión de promesas del
ejemplo.

<small>Fuentes: ML-7.69.</small>
:::

[Solución del ejercicio 6-2-04](./soluciones-6-2.md#ejercicio-6-2-04)

::: predecir 6-2-05 Una secuencia que aplica tarde
**(2)** Una **secuencia** se representa con un par: su largo y la función que da el elemento de cada
posición, de 0 a largo − 1. El bloque define la secuencia `cocientes`, cuyo elemento $i$ es
$12/i$, con las operaciones de la interfaz: `secuencia`, que la construye; `largo-secuencia`;
`elemento-secuencia`, y `secuencia-como-lista`, que da todos sus elementos en una lista. Predecir
el valor de cada expresión: un valor o `error`.

<small>Fuentes: CA-9.6.</small>
:::

::: ejercicio 6-2-05 Una secuencia que aplica tarde
Escribir `mapa-secuencia`, que recibe una función `f` y una secuencia `s` y devuelve la secuencia de
los `(f x)`, para cada `x` de `s`, con el mismo largo. Como `map`, pero sin aplicar `f` al
construirla: cada elemento se calcula cuando se lo pide. Verificar prueba una `f` que da error con
uno de los elementos, que nunca se pide. Supone la sección 5.5.
:::

[Solución del ejercicio 6-2-05](./soluciones-6-2.md#ejercicio-6-2-05)
