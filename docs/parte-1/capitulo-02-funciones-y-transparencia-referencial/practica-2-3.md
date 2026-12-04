# Práctica de la sección 2.3

Ejercicios de la sección «[2.3 Transparencia referencial](./seccion-2-3.md)» del
[capítulo 2](./index.md). Los dos ejercicios marcados con ★, «El polinomio de Horner» e
«¿Intercambiables?», están en el texto de la sección. El de esta página es un **desafío optativo**,
tomado de un examen: la dificultad (3) indica que pide leer una recursión sobre listas anidadas, que
el curso recién enseña a escribir en la sección 4.5. La solución, explicada paso a paso, está en la
[página de soluciones](./soluciones-2-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

::: predecir 2-3-03 Una función misteriosa
**(3)** La función `misterio` recibe una lista, que puede tener listas adentro, y devuelve un
número. **Parte A:** predecir el valor de tres llamadas, siguiendo las cláusulas del `cond` a mano.
**Parte B:** escribir un símbolo citado, de una sola palabra, que diga qué calcula `misterio`.

<small>Fuente: CHI-C1-1.</small>
:::

::: ejercicio 2-3-03 Una función misteriosa: cada llamada, una vez
**Parte C:** en la tercera cláusula, `misterio` se llama dos veces sobre `(cdr l)`, y la cuarta
vuelve a calcular `(+ 1 (misterio (car l)))`, que la tercera ya calculó. Reescribir `misterio`, con
el mismo nombre y los mismos valores, de modo que cada una de esas llamadas se haga una sola vez:
con un `let` que nombre los dos valores que se comparan, y con una función auxiliar, `mayor`, que
devuelva el más grande de dos números.
:::

[Solución del ejercicio 2-3-03](./soluciones-2-3.md#ejercicio-2-3-03)
