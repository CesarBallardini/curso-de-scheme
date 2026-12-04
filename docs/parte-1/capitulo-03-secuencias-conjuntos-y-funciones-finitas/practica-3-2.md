# Práctica de la sección 3.2

Ejercicios de la sección «[3.2 Seleccionar elementos](./seccion-3-2.md)» del
[capítulo 3](./index.md). El marcado con ★, «Quitar el k-ésimo», está en el texto de la sección. Los
de esta página están ordenados por dificultad, y son más de los que caben en la semana: el recorrido
sugerido es **3-2-06**, **3-2-08** y **3-2-10**, unos cuarenta minutos en total. El resto es práctica
optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-3-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Varios ejercicios dan ya escrita una función de la sección o de un ejercicio anterior (`n-esimo`,
`primeros`, `pertenece?`), para usarla. El orden de los argumentos sigue a una función conocida:
`n-esimo` y `reemplazado-en` reciben la lista primero, como `list-ref`; `primeros`, el número
primero, como `sin-los-primeros` del ejercicio 1-8-49; las búsquedas, el valor buscado primero, como
`member`.

## Dificultad (1)

::: predecir 3-2-02 Buscar con or y con cond
**(1)** Predecir qué responden las dos versiones de `pertenece?` de la sección, con la lista de
árboles del contexto. Las dos últimas filas son llamadas que hace `(pertenece? 'ombu arboles)`.
Después, decidir si las dos versiones dan siempre lo mismo, y contar cuántas llamadas hace cada
búsqueda.

<small>Fuentes: HtDP2e-ej-132, HtDP2e-ej-133, HtDP2e-ej-135.</small>
:::

[Solución del ejercicio 3-2-02](./soluciones-3-2.md#ejercicio-3-2-02)

::: ejercicio 3-2-03 list-ref de dos maneras
**(1)** Escribir `n-esimo`, que hace lo mismo que `list-ref`, sin usar `list-ref` ni `list-tail`.
Después, escribir `n-esimo-o-menos-uno`, que devuelve -1 cuando la lista no tiene esa posición.

<small>Fuentes: TSPL-2.8.4, C311-a2-1, TEC-EX-15+17, 6037-rec2, MIC-ej-acceso-indexado.</small>
:::

[Solución del ejercicio 3-2-03](./soluciones-3-2.md#ejercicio-3-2-03)

::: predecir 3-2-04 Trazas de la selección
**(1)** Predecir el valor de `n-esimo` con una lista de cadenas, una de pares con punto y una armada
con `cons`. Las filas 2 a 4 son los pasos de la traza de la primera. Después, contar cuántas
llamadas hace cada expresión.

<small>Fuentes: ML-3.1, ML-3.2, ML-3.3, ML-3.6.</small>
:::

[Solución del ejercicio 3-2-04](./soluciones-3-2.md#ejercicio-3-2-04)

::: ejercicio 3-2-05 Pertenencia en otros datos
**(1)** Con `pertenece?`, escribir `caracter-en?`, que responde si un carácter aparece en una cadena,
y `pelota-en?`, que responde si una pelota está en una lista de pelotas.

<small>Fuentes: UA-P03-E1d, FRBA08-G3-1.2/1.3, CS2500-S23-HW5-1f.</small>
:::

::: predecir 3-2-05 Pertenencia en otros datos
Después, predecir qué devuelven `member`, `memq` y `memv` con la mesa del contexto.
:::

[Solución del ejercicio 3-2-05](./soluciones-3-2.md#ejercicio-3-2-05)

::: ejercicio 3-2-06 Alguno, todos, el primero que cumple
**(1)** Escribir `alguno-par?`, `todos-positivos?`, `primer-par` y `primero-que-no-entra`: si algún
elemento es par, si todos son positivos, el primer par o `#f`, y el primer rectángulo que no entra en
un marco o `#f`.

<small>Fuentes: CA-7.8, PY-fa19-disc11.has-even, HtDP2e-ej-142.</small>
:::

[Solución del ejercicio 3-2-06](./soluciones-3-2.md#ejercicio-3-2-06)

::: ejercicio 3-2-07 La posición desde 0
**(1)** Escribir `indice`, que devuelve la posición, contando desde 0, de la primera aparición de un
valor que se sabe que está en la lista.

<small>Fuentes: C311-a1-7, CA-7.8.</small>
:::

[Solución del ejercicio 3-2-07](./soluciones-3-2.md#ejercicio-3-2-07)

::: ejercicio 3-2-08 Los primeros n
**(1)** Escribir `primeros`, que devuelve los primeros `n` elementos de una lista, o la lista entera si
tiene menos de `n`.

<small>Fuentes: HtDP2e-ej-395, CHI-EJ-2.4/2.5, PY-sp21-ep08.skip.</small>
:::

[Solución del ejercicio 3-2-08](./soluciones-3-2.md#ejercicio-3-2-08)

::: ejercicio 3-2-09 Tomar mientras
**(1)** Escribir tres funciones que devuelven el tramo del principio de una lista mientras sus
elementos cumplen una condición: ser pares, dividir a `n`, o no dividir a `n`.

<small>Fuente: FRBA-G4-OSL14/15.</small>
:::

[Solución del ejercicio 3-2-09](./soluciones-3-2.md#ejercicio-3-2-09)

::: ejercicio 3-2-10 El último y todos menos el último
**(1)** Escribir `ultimo` y `sin-ultimo` para listas no vacías, usando solo `null?`, `car`, `cdr` y
`cons`.

<small>Fuentes: HtDP2e-ej-192, ML-3.70, MITP-ps4hnd-T1, FT98-PS2-T2, 61A-H4.2, FT96-PS3-T,
DP-ej-despierta-mejorado, DP-2.1-5, DP-5.2-6.</small>
:::

[Solución del ejercicio 3-2-10](./soluciones-3-2.md#ejercicio-3-2-10)

::: ejercicio 3-2-11 Insertar en una posición
**(1)** Escribir `insertado-en`, que inserta un valor en una lista de modo que quede en la posición
`k`, contando desde 1, e `insertado-en-indice`, que cuenta desde 0.

<small>Fuentes: L99-P21 (reescrito), UA-P04-E2a, DP-5.2-15.</small>
:::

[Solución del ejercicio 3-2-11](./soluciones-3-2.md#ejercicio-3-2-11)

::: ejercicio 3-2-12 Reemplazar el n-ésimo
**(1)** Escribir `reemplazado-en`, que devuelve la lista con el elemento de una posición, contando
desde 0, cambiado por otro valor.

<small>Fuentes: ML-3.23, ML-3.24, UVA-TB-1.</small>
:::

[Solución del ejercicio 3-2-12](./soluciones-3-2.md#ejercicio-3-2-12)

::: predecir 3-2-13 ¿Qué devuelve member?
**(1)** Predecir qué devuelve `member` sobre una lista de tres meses, con distintos valores buscados.
Después, contar cuántos resultados distintos puede dar.

<small>Fuente: CS3-sp92-mt1-P4a.</small>
:::

[Solución del ejercicio 3-2-13](./soluciones-3-2.md#ejercicio-3-2-13)

::: ejercicio 3-2-14 Frecuencia cardíaca
**(1)** Con las mediciones de un monitor, tomadas cada 10 minutos, escribir `medicion-en`, la
medición de un minuto, y `mediciones-hasta`, las mediciones desde el principio hasta ese minuto.

<small>Fuente: FRBA-G4-L2.</small>
:::

[Solución del ejercicio 3-2-14](./soluciones-3-2.md#ejercicio-3-2-14)

::: ejercicio 3-2-15 La palabra del medio
**(1)** Escribir `palabra-del-medio`, que devuelve la palabra del medio de una oración, o la primera
de las dos del medio si son pares.

<small>Fuente: CS3-sp94-f-P3.</small>
:::

[Solución del ejercicio 3-2-15](./soluciones-3-2.md#ejercicio-3-2-15)

::: ejercicio 3-2-16 ¿Consecutivos? ¿Antes?
**(1)** Escribir `consecutivos?`, que responde si un valor aparece justo después de otro, y `antes?`,
que responde si un valor aparece antes que otro en una lista sin repetidos.

<small>Fuentes: FRSF-guia2-ej21, CS3-sp92-f-P5a.</small>
:::

[Solución del ejercicio 3-2-16](./soluciones-3-2.md#ejercicio-3-2-16)

::: ejercicio 3-2-17 La próxima ciudad
**(1)** Escribir `proxima-ciudad`, que devuelve la ciudad que sigue a otra en un recorrido circular,
usando `member` a lo sumo dos veces.

<small>Fuente: CS3-sp93-mt2-P2c.</small>
:::

[Solución del ejercicio 3-2-17](./soluciones-3-2.md#ejercicio-3-2-17)

::: ejercicio 3-2-18 La estrategia del rencoroso
**(1)** Escribir `jugada-del-rencoroso`, la jugada de una estrategia del dilema del prisionero que
coopera salvo que el rival haya traicionado en las dos últimas rondas.

<small>Fuente: P2-4.</small>
:::

[Solución del ejercicio 3-2-18](./soluciones-3-2.md#ejercicio-3-2-18)

::: ejercicio 3-2-19 Los primos de una lista
**(1)** Con `primo?` del ejercicio 2-5-02, escribir `primos-de`, que se queda con los primos de una
lista, y dos versiones que reciben los números como argumentos sueltos: `primos-de-los-argumentos` y
`primos-entre-cotas`.

<small>Fuentes: UCO-P4-E8, UCO-P4-E9, UCO-P4-E10.</small>
:::

[Solución del ejercicio 3-2-19](./soluciones-3-2.md#ejercicio-3-2-19)

::: ejercicio 3-2-20 Buscar en una lista ordenada
**(1)** Escribir `pertenece-ordenada?`, que busca un número en una lista creciente y se detiene apenas
pasa el valor buscado.

<small>Fuentes: HtDP2e-ej-189, L13-ej7, CS017-F17-HW4-2.</small>
:::

[Solución del ejercicio 3-2-20](./soluciones-3-2.md#ejercicio-3-2-20)

## Dificultad (2)

::: ejercicio 3-2-21 Desde una aparición, k más
**(2)** Escribir `tramo-desde`, que devuelve el tramo que empieza en la primera aparición de un valor y
sigue con los `k` elementos siguientes, combinando `member` y `primeros`.

<small>Fuentes: CS3-su98-mt1-P5, MIC-9.4.</small>
:::

[Solución del ejercicio 3-2-21](./soluciones-3-2.md#ejercicio-3-2-21)

::: ejercicio 3-2-22 Posiciones pares e impares
**(2)** Escribir `en-posiciones-impares` y `en-posiciones-pares`, cada una llamando a la otra, y
`repartidas`, que reparte una lista en dos como se reparten cartas a dos personas.

<small>Fuentes: UCO-P4-E11, UCO13-P4-E19, UNAM-P2-E7.</small>
:::

[Solución del ejercicio 3-2-22](./soluciones-3-2.md#ejercicio-3-2-22)

::: ejercicio 3-2-23 Cuántas palabras entran
**(2)** Escribir `cuantas-entran`, que cuenta cuántas palabras del principio de una lista entran en
una línea de un ancho dado, con un espacio entre palabras.

<small>Fuente: CA-12.24.</small>
:::

[Solución del ejercicio 3-2-23](./soluciones-3-2.md#ejercicio-3-2-23)

::: ejercicio 3-2-24 El volumen de una página
**(2)** Dada la lista de las páginas en que empieza cada volumen de una enciclopedia, escribir
`volumen-de`, que devuelve el volumen en que está una página.

<small>Fuente: CS2500-S23-HW9-6.</small>
:::

[Solución del ejercicio 3-2-24](./soluciones-3-2.md#ejercicio-3-2-24)

::: ejercicio 3-2-25 Cadenas que no son prefijo
**(2)** Escribir `no-prefijos`, que devuelve las cadenas de una lista que no son prefijo de ninguna
cadena de otra lista, con dos auxiliares: `prefijo?` y `prefijo-de-alguna?`.

<small>Fuente: CS2500-S23-Lab6-mp1.</small>
:::

[Solución del ejercicio 3-2-25](./soluciones-3-2.md#ejercicio-3-2-25)
