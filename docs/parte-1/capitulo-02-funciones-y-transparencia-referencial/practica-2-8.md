# Práctica de la sección 2.8

Ejercicios de la sección «[2.8 Contratos](./seccion-2-8.md)» del [capítulo 2](./index.md). Los dos
marcados con ★, «Dominio y recorrido» y «La receta con cadenas», están en el texto de la sección.
Los de esta página están ordenados por dificultad, y son más de los que caben en la semana: el
recorrido sugerido es **2-8-05** y **2-8-12**, unos treinta minutos en total. El resto es práctica
optativa, con solución y pruebas. Las soluciones están en la
[página de soluciones](./soluciones-2-8.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

**Firmas como dato.** Varias tablas piden una firma como lista citada, con la notación de la
sección 2.4: `'(numero -> numero)` con un argumento, `'((numero numero) -> booleano)` con varios,
y variables de tipo `a`, `b`, `c` en el orden en que aparecen. La comparación es letra por letra.

**Escribir las pruebas.** Algunos ejercicios piden una lista de casos de prueba en lugar de una
función. Cada caso es una lista con los argumentos y, al final, el resultado calculado a mano.
Verificar comprueba que cada resultado sea correcto y que los casos cubran lo que el ejercicio
pide: una cláusula, un borde, un resultado de cada clase.

## Dificultad (1)

::: predecir 2-8-03 ¿De qué tipo es?
**(1)** Decidir si siete valores son del tipo indicado; después, si siete expresiones están bien
tipadas, y predecir su valor.

<small>Fuentes: ML-2.11, ML-2.12.</small>
:::

[Solución del ejercicio 2-8-03](./soluciones-2-8.md#ejercicio-2-8-03)

::: predecir 2-8-04 Nombres para auxiliares
**(1)** Tres funciones tienen nombres que no dicen nada: `p?`, `q?` y `aux`. Predecir unas
llamadas, elegir para cada una el nombre que dice lo que devuelve, y escribir la firma de las dos
funciones de la diferencia de alturas.

<small>Fuentes: CS3-fa00-f-P1g, CS3-fa03-mt2-P1.10, CS3-sp93-mt2-P2b, CS3-fa91-mt1-P3f.</small>
:::

[Solución del ejercicio 2-8-04](./soluciones-2-8.md#ejercicio-2-8-04)

::: ejercicio 2-8-05 Pruebas que recorren cada rama
**(1)** Escribir una lista de casos que recorra las tres cláusulas de `diferencia-de-alturas`.
Después, escribir `sensacion`, que clasifica una temperatura en tres tramos, y una lista de casos
con uno por cláusula y uno en cada borde.

<small>Fuentes: CS3-fa91-mt1-P3d, HtDP2e-ej-50, CS2500-F16-Ex1-3.</small>
:::

[Solución del ejercicio 2-8-05](./soluciones-2-8.md#ejercicio-2-8-05)

::: ejercicio 2-8-06 El contrato de lo ya escrito
**(1)** Dos funciones escritas sin contrato: completar su propósito y sus ejemplos, y escribir la
traza de `(area-de-rectangulo (+ 2 3) 4)` como una lista de expresiones citadas, como en el
ejercicio 2-6-01.

<small>Fuentes: CS2500-S23-HW4-3a, COMP210-S03-HW1-4.</small>
:::

::: predecir 2-8-06 El contrato de lo ya escrito
Escribir la firma de las dos funciones, como dato.
:::

[Solución del ejercicio 2-8-06](./soluciones-2-8.md#ejercicio-2-8-06)

::: ejercicio 2-8-07 Especificar antes de escribir
**(1)** Cinco funciones descritas con palabras. Escribir primero la firma de cada una, en la
tabla, y después su definición.

<small>Fuentes: CS017-F17-HW4-7, CS2500-F16-Ex2-2a.</small>
:::

::: predecir 2-8-07 Especificar antes de escribir
Las firmas, como dato.
:::

[Solución del ejercicio 2-8-07](./soluciones-2-8.md#ejercicio-2-8-07)

::: predecir 2-8-08 Elegir la interfaz
**(1)** En un juego se sacan de una a tres fichas de una pila. La jugada se puede ofrecer como una
operación con un parámetro restringido, o como tres operaciones. Predecir unas llamadas y decidir
de cuál de las dos interfaces es cierta cada afirmación.

<small>Fuente: CA-6.1.</small>
:::

[Solución del ejercicio 2-8-08](./soluciones-2-8.md#ejercicio-2-8-08)

::: predecir 2-8-09 Ecuaciones de tres pilas
**(1)** El estado de un juego de tres pilas se arma con `estado` y se lee con `fichas`. Calcular con
las ecuaciones del contrato, sin ninguna representación, el valor de unas expresiones.

<small>Fuentes: CA-6.9, CA-6.10.</small>
:::

::: ejercicio 2-8-09 Ecuaciones de tres pilas
Después, elegir una representación y escribir `estado` y `fichas` de modo que cumplan las
ecuaciones. Verificar las comprueba sobre la representación propia y sobre otra, ya escrita.
:::

[Solución del ejercicio 2-8-09](./soluciones-2-8.md#ejercicio-2-8-09)

::: predecir 2-8-10 El nombre no alcanza
**(1)** `enteros-de-a` tiene un nombre claro. Predecir qué devuelve con extremos que el nombre no
prevé, y decidir qué afirmaciones son ciertas.

<small>Fuente: CA-7.2.</small>
:::

[Solución del ejercicio 2-8-10](./soluciones-2-8.md#ejercicio-2-8-10)

## Dificultad (2)

::: ejercicio 2-8-11 Pruebas de caja negra
**(2)** Tres funciones de las que solo se conoce el contrato. Escribir, para cada una, una lista de
casos de prueba con su resultado, calculado a mano, que cubra todos los casos que el contrato
distingue.

<small>Fuentes: CS3-sp05-mt1-P1a, CS3-fa05-mt1-P5c, CS3-fa04-mt2-P5b.</small>
:::

[Solución del ejercicio 2-8-11](./soluciones-2-8.md#ejercicio-2-8-11)

::: ejercicio 2-8-12 Precondiciones
**(2)** Escribir `area-de-disco-verificada`, que devuelve el área de un disco si el radio es un
número positivo, y `#f` si no lo es.

<small>Fuente: HtDP2e-ej-110.</small>
:::

::: predecir 2-8-12 Precondiciones
Después, revisar la precondición de `multiplicada-y-sumada`, clasificar tres maneras de tratar un
dato fuera del dominio y elegir un valor para el mínimo de la lista vacía.

<small>Fuentes: CS3-fa02-mt2-P3c, CA-6.6, ML-4.55.</small>
:::

[Solución del ejercicio 2-8-12](./soluciones-2-8.md#ejercicio-2-8-12)

::: ejercicio 2-8-13 Un intervalo dentro de otro
**(2)** Un intervalo cerrado [a, b] se representa con el par `(a . b)`. Escribir `contenido?`, que
responde si un intervalo está contenido en otro, con ejemplos que incluyan los bordes y los
intervalos de un solo punto.

<small>Fuente: CS2500-S23-HW2-3.</small>
:::

[Solución del ejercicio 2-8-13](./soluciones-2-8.md#ejercicio-2-8-13)

::: ejercicio 2-8-14 Dos errores
**(2)** `total-con-errores` tiene dos errores: escribir una entrada que delate cada uno, y la
función corregida. Después, corregir una cuenta regresiva de dos en dos y agregarle el control del
dominio. Cuidado: la versión con errores no termina con un número impar; si se la prueba, usar
**Detener**.

<small>Fuentes: CS2500-F17-Ex1-4, CS017-F07-HW4-2.</small>
:::

[Solución del ejercicio 2-8-14](./soluciones-2-8.md#ejercicio-2-8-14)

::: ejercicio 2-8-15 Casos que delatan
**(2)** Dos funciones sobre listas, cada una con un error. Para cada una, escribir una entrada en la
que responde `#t` cuando la respuesta correcta es `#f`.

<small>Fuente: CS017-F17-HW6-6.</small>
:::

[Solución del ejercicio 2-8-15](./soluciones-2-8.md#ejercicio-2-8-15)

::: predecir 2-8-16 Firmas simples y polimórficas
**(2)** Escribir la firma de once funciones, con variables de tipo donde la función no mira el
tipo, y la de dos composiciones. Después, predecir unos usos de `componer`, bien y mal tipados.

<small>Fuentes: MK-PTD-1..11, L6-ej24.</small>
:::

[Solución del ejercicio 2-8-16](./soluciones-2-8.md#ejercicio-2-8-16)

::: ejercicio 2-8-17 Una interfaz, dos representaciones
**(2)** Una secuencia se define por una gramática: `(vacia)` o `(nodo x s)`. Escribir las cinco
operaciones de su contrato con esa representación, y después tres predicados que usen solo esas
operaciones. Verificar los prueba con esta representación y con las listas de Scheme.

<small>Fuente: CHI-EJ-4.1.</small>
:::

[Solución del ejercicio 2-8-17](./soluciones-2-8.md#ejercicio-2-8-17)
