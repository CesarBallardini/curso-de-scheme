# Práctica de la sección 6.5

Ejercicios de la sección «[6.5 Reducción y formas normales](./seccion-6-5.md)» del
[capítulo 6](./index.md). Los marcados con ★, «Redex y forma normal», «Forma normal paso a paso» y
«Opción múltiple: regla β, redex y forma normal», están en el texto de la sección. Los de esta
página están ordenados por dificultad: si hay treinta y cinco minutos, el recorrido sugerido es
**6-5-06** (el grafo de reducción). El resto es práctica optativa, con solución. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-6-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Los términos se escriben como en la sección: en las preguntas, con la notación de la cátedra,
$\lambda x.M$ y $(M\,N)$; en las respuestas, como lista citada, `'(λ x M)` y `'(M N)`. En esas
casillas, la letra λ se escribe con el botón λ o tecleando `\`, y la respuesta vale aunque cambie el
nombre de una variable ligada. Todos los ejercicios se resuelven a mano, con lo que da la sección.

## Dificultad (1)

::: predecir 6-5-08 Combinadores por ecuaciones
**(1)** Un **combinador** es un término cerrado, sin variables libres. Para cada ecuación, escribir
como lista un combinador que la cumpla para cualesquiera términos $a$, $b$ y $c$; $I$ es la
identidad, $\lambda y.y$. Por ejemplo, $\lambda x.\lambda y.x$ cumple $((K\,a)\,b) = a$. Vale
cualquier término que se reduzca a la respuesta.

<small>Fuentes: BB-ej-2.8, BB-ej-2.9.</small>
:::

[Solución del ejercicio 6-5-08](./soluciones-6-5.md#ejercicio-6-5-08)

## Dificultad (2)

::: predecir 6-5-04 Aplicar una abstracción a su variable
**(2)** En la primera tabla, cada término aplica una abstracción a la variable de su propio
parámetro, $(\lambda x.M\;x)$: escribir como lista el término que da un paso β, y buscar la regla
general. En la segunda, un par $(a, b)$ se escribe $\lambda s.((s\,a)\,b)$, como en la sección
6.6: escribir la forma normal de cada función de un par aplicada a uno.

<small>Fuentes: ML-6.14, ML-8.18.</small>
:::

[Solución del ejercicio 6-5-04](./soluciones-6-5.md#ejercicio-6-5-04)

::: predecir 6-5-05 ¿Son convertibles?
**(2)** Dos términos son **convertibles**, y se escribe $M = N$, si una cadena de pasos β, en
cualquier dirección, lleva de uno al otro, salvo el nombre de las variables ligadas. En la primera
tabla, decidir si los dos términos de cada fila son convertibles; $\Omega$ es
$(\lambda x.(x\,x)\;\lambda x.(x\,x))$. En la segunda, escribir como lista la forma normal a la que
llegan los dos términos de tres de los pares convertibles.

<small>Fuentes: ML-9.3, BB-2.7, PLLC-4.2.</small>
:::

[Solución del ejercicio 6-5-05](./soluciones-6-5.md#ejercicio-6-5-05)

::: predecir 6-5-06 El grafo de reducción
**(2)** El grafo de reducción del término $T_0 = ((\lambda x.x\;\lambda y.(y\,b))\;\;(\lambda z.z\;a))$.
En la primera tabla, escribir los sucesores de cada nodo, en una lista. En la segunda, decidir qué
estrategia da cada flecha del grafo. En la tercera, responder preguntas sobre el grafo de $T_0$ y
sobre el de $U = (\lambda x.a\;\Omega)$. En la cuarta, elegir la forma del grafo de cada término.
Conviene dibujar el grafo de $T_0$ en un papel antes de empezar.

<small>Fuentes: BB-ej-4.2, BB-ej-4.10, con términos propios: la Unidad 6 de la cátedra nombra el grafo
de reducción, y ninguna de sus guías lo trae.</small>
:::

[Solución del ejercicio 6-5-06](./soluciones-6-5.md#ejercicio-6-5-06)

## Dificultad (3)

::: predecir 6-5-07 El árbol que da 28
**(3)** La expresión del ejemplo de la regla β,
`((lambda (x) (+ x ((lambda (x) (* x x)) 4))) 12)`, seguida hasta el final con el modelo de
sustitución. Dibujar el árbol de cada expresión, contar sus nodos y escribir, en la primera tabla,
cada expresión intermedia, citada, y cada cantidad, como número. En la segunda, predecir el valor de
otra expresión con la misma forma, y el de su reemplazo ingenuo. Conviene hacerlo de a dos: cada uno
revisa los árboles del otro.

<small>Fuentes: CA-10.13.</small>
:::

[Solución del ejercicio 6-5-07](./soluciones-6-5.md#ejercicio-6-5-07)
