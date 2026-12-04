# Práctica de la sección 3.3

Ejercicios de la sección «[3.3 Concatenar](./seccion-3-3.md)» del [capítulo 3](./index.md). Los
marcados con ★, «Aplanar un nivel» y «¿Capicúa?», están en el texto de la sección. Los de esta
página están ordenados por dificultad, y son más de los que caben en la semana: el recorrido
sugerido es **3-3-03**, **3-3-06** y **3-3-07**, unos cuarenta minutos en total. El resto es
práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-3-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Muchos ejercicios dan ya escritas funciones de la sección o de ejercicios anteriores
(`concatenada`, `primeros`, `sin-los-primeros`, `ultimo`, `partida-en-dos`), para usarlas como
piezas. El orden de los argumentos sigue al de una función conocida: `primeros` y
`sin-los-primeros` reciben el número primero, como en la sección 3.2; `partida-en-dos` y `tramo`
reciben la lista primero, como `list-ref`.

## Dificultad (1)

::: predecir 3-3-03 ¿cons, list o concatenada?
**(1)** Para cada pedido, elegir cuál de los tres constructores lo resuelve en una sola llamada.
Después, predecir qué devuelve cada uno con las listas del contexto, y qué pasa cuando
`concatenada` recibe algo que no es una lista.

<small>Fuentes: ML-3.9, ML-3.13, 6037-rec2.</small>
:::

[Solución del ejercicio 3-3-03](./soluciones-3-3.md#ejercicio-3-3-03)

::: predecir 3-3-04 Trazas de la concatenación
**(1)** Predecir el valor de `concatenada` con dos listas de cadenas, con la vacía a la derecha y con
dos listas de pares con punto. Algunas filas son los pasos de una traza. Después, decidir qué
ecuación de `concatenada` se usa en cada paso, y contar las llamadas.

<small>Fuentes: ML-3.10, ML-3.11, ML-3.12, ML-10.12.</small>
:::

[Solución del ejercicio 3-3-04](./soluciones-3-3.md#ejercicio-3-3-04)

::: ejercicio 3-3-05 Agregar al final, con y sin append
**(1)** Escribir `con-dos-al-final`, que agrega dos elementos al final de una lista, con
`concatenada`. Después, escribir `con-dos-al-final-sin-concatenar`, que hace lo mismo con
`reverse` y `cons`, sin `concatenada`, `append` ni `con-ultimo`.

<small>Fuentes: CS3-sp93-mt2-P1a, CS3-sp93-mt2-P1b, CS2500-F14-Ex1-3c.</small>
:::

[Solución del ejercicio 3-3-05](./soluciones-3-3.md#ejercicio-3-3-05)

::: ejercicio 3-3-06 Partir en dos
**(1)** Escribir `partida-en-dos`, que devuelve el par formado por los primeros `n` elementos de una
lista y el resto, en un solo recorrido y sin `length`.

<small>Fuentes: L99-P17 (problema 17 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito),
PY-fa20-lab14.split-at, CS017-F07-HW4-4.</small>
:::

[Solución del ejercicio 3-3-06](./soluciones-3-3.md#ejercicio-3-3-06)

::: ejercicio 3-3-07 Intercalar
**(1)** Escribir `intercalada`, que toma un elemento de cada lista por turno, para listas de
cualquier largo: lo que sobra de la más larga va al final.

<small>Fuentes: PY-sp23-hw09.interleave, COMP210-S03-HW6-3, FRSF-tp3-2C2025-A-2.</small>
:::

[Solución del ejercicio 3-3-07](./soluciones-3-3.md#ejercicio-3-3-07)

::: ejercicio 3-3-08 Anteponer a cada lista
**(1)** Escribir `antepuesto-a-cada-una`, que pone un elemento delante de cada una de las listas de
una lista de listas.

<small>Fuente: PY-fa19-disc10.basics.</small>
:::

[Solución del ejercicio 3-3-08](./soluciones-3-3.md#ejercicio-3-3-08)

::: ejercicio 3-3-09 Invertir el sentido de una frase
**(1)** Completar los huecos de `replica`, que contesta una frase con el sentido contrario:
`(replica '(yo odio los lunes))` vale `(pero otros aman los lunes)`.

<small>Fuente: CS3-fa04-mt1-P4a.</small>
:::

[Solución del ejercicio 3-3-09](./soluciones-3-3.md#ejercicio-3-3-09)

::: ejercicio 3-3-10 Cerrar un polígono
**(1)** Escribir `segmentos`, que une cada punto de una lista con el siguiente, y con ella `lados` y
`lados-desde-el-ultimo`, que devuelven los lados de un polígono cerrado de dos maneras.

<small>Fuente: HtDP2e-ej-193.</small>
:::

[Solución del ejercicio 3-3-10](./soluciones-3-3.md#ejercicio-3-3-10)

::: ejercicio 3-3-11 Cruzar prefijos
**(1)** Escribir `prefijos-cruzados`, que intercambia los primeros `n` elementos de dos listas.

<small>Fuente: USM-T4-6.</small>
:::

[Solución del ejercicio 3-3-11](./soluciones-3-3.md#ejercicio-3-3-11)

::: ejercicio 3-3-12 Concatenaciones capicúas
**(1)** Escribir `concatenacion-capicua?`, que responde si la concatenación de las listas de una
lista es capicúa, y `todas-capicuas?`, que responde si lo es cada una.

<small>Fuente: FRBA-G4-L3.</small>
:::

::: predecir 3-3-12 Concatenaciones capicúas
Después, decidir qué relación hay entre las dos preguntas.
:::

[Solución del ejercicio 3-3-12](./soluciones-3-3.md#ejercicio-3-3-12)

::: predecir 3-3-13 Frases al revés
**(1)** Predecir qué devuelve `reverse` con una lista de palabras, con una lista de una sola frase y
con los caracteres de una cadena.

<small>Fuente: FRBA08-G3-1.11.</small>
:::

[Solución del ejercicio 3-3-13](./soluciones-3-3.md#ejercicio-3-3-13)

## Dificultad (2)

::: ejercicio 3-3-14 Un tramo
**(2)** Escribir `tramo`, que devuelve los elementos de una lista de la posición `i` a la `k`,
contando desde 1.

<small>Fuentes: L99-P18 (problema 18 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito),
ML-3.63, CHI-EJ-2.6.</small>
:::

[Solución del ejercicio 3-3-14](./soluciones-3-3.md#ejercicio-3-3-14)

::: ejercicio 3-3-15 Rotar
**(2)** Escribir `rotada-a-la-izquierda` y `rotada-a-la-derecha`, que rotan una lista un lugar sin
recursión nueva. Después, escribir `rotada`, que la rota `n` lugares a la izquierda, o a la
derecha si `n` es negativo.

<small>Fuentes: L99-P19 (problema 19 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito),
ML-3.71, FRSF-tp3-2C2025-A-1, FRSF-guia2-ej28.</small>
:::

[Solución del ejercicio 3-3-15](./soluciones-3-3.md#ejercicio-3-3-15)

::: ejercicio 3-3-16 Llevar al frente
**(2)** Escribir `llevado-al-frente`, que lleva al principio de una lista la primera aparición de
un valor, sin cambiar el orden de los demás.

<small>Fuente: UA-P04-E3a.</small>
:::

[Solución del ejercicio 3-3-16](./soluciones-3-3.md#ejercicio-3-3-16)

::: ejercicio 3-3-17 Reemplazar un tramo
**(2)** Completar los huecos de `tramo-reemplazado`, que reemplaza el tramo entre dos elementos,
dados en cualquier orden, por otra lista.

<small>Fuente: CS3-su98-mt1-P6.</small>
:::

[Solución del ejercicio 3-3-17](./soluciones-3-3.md#ejercicio-3-3-17)

::: ejercicio 3-3-18 De a dos, desde las puntas
**(2)** Escribir `sumas-desde-las-puntas`, que suma el primero y el último de una lista, los quita
y repite, y devuelve la lista de esas sumas, o `#f` si la cantidad de elementos es impar.

<small>Fuente: UNAM-P2-E4.</small>
:::

[Solución del ejercicio 3-3-18](./soluciones-3-3.md#ejercicio-3-3-18)

::: ejercicio 3-3-19 El texto de un editor
**(2)** Escribir `cadena-de-caracteres`, sin `list->string`, y `texto-del-editor`, que arma el texto
de un editor que guarda al revés los caracteres anteriores al cursor.

<small>Fuente: HtDP2e-ej-180.</small>
:::

[Solución del ejercicio 3-3-19](./soluciones-3-3.md#ejercicio-3-3-19)

::: ejercicio 3-3-20 En líneas
**(2)** Escribir `en-lineas`, que reparte una lista de palabras en líneas según una lista de
cantidades.

<small>Fuente: CA-12.21.</small>
:::

[Solución del ejercicio 3-3-20](./soluciones-3-3.md#ejercicio-3-3-20)

::: ejercicio 3-3-21 Extremos iguales
**(2)** Escribir `tramo-de-extremos-iguales`, que devuelve el tramo más largo de una lista cuyo
primer elemento es igual al último.

<small>Fuente: CS017-F17-HW7-1.</small>
:::

[Solución del ejercicio 3-3-21](./soluciones-3-3.md#ejercicio-3-3-21)

::: ejercicio 3-3-22 Sustituir un patrón
**(2)** Escribir `patron-sustituido`, que reemplaza en una lista cada aparición de una sublista
contigua por otra lista.

<small>Fuentes: FRSF-guia2-ej29, MIC-6.2.iv-vii.</small>
:::

[Solución del ejercicio 3-3-22](./soluciones-3-3.md#ejercicio-3-3-22)

::: predecir 3-3-23 El misterio de dos listas
**(2)** Descubrir tres funciones de dos listas a partir de lo que devuelven, y escribir un cuerpo
que haga lo mismo con `cons`, `list` y `concatenada`.

<small>Fuente: 61A-L5.4.</small>
:::

[Solución del ejercicio 3-3-23](./soluciones-3-3.md#ejercicio-3-3-23)

::: actividad El misterio en grupo
En clase, el ejercicio 3-3-23 se juega en grupos. Cada integrante escribe en secreto una función
`misterio` de dos listas con exactamente dos usos de `cons`, `list` o `concatenada`. Los demás la
prueban con las listas que quieran, sin ver el código, hasta adivinarla. Al final, el grupo discute
qué pares de listas revelaron más.
:::

::: ejercicio 3-3-24 Insertar en varias posiciones
**(2)** Escribir `insertados-en`, que inserta una lista de valores en una lista de posiciones de
otra lista.

<small>Fuente: PY-sp21-ep09.splice.</small>
:::

[Solución del ejercicio 3-3-24](./soluciones-3-3.md#ejercicio-3-3-24)

## Dificultad (3)

::: ejercicio 3-3-25 Partir en palabras y volver
**(3)** Escribir `palabras`, que parte una lista de enteros en los tramos separados por ceros, y
`unidas`, que los vuelve a juntar, de modo que juntar las palabras de una lista devuelva siempre
esa lista.

<small>Fuente: CS017-F17-HW3-5.</small>
:::

[Solución del ejercicio 3-3-25](./soluciones-3-3.md#ejercicio-3-3-25)

::: ejercicio 3-3-26 ¿Una sublista, también adentro?
**(3)** Escribir `sublista?`, que responde si una lista aparece como tramo contiguo de otra, o de
alguna de sus sublistas, a cualquier profundidad.

<small>Fuente: FRSF-guia2-ej8.</small>
:::

[Solución del ejercicio 3-3-26](./soluciones-3-3.md#ejercicio-3-3-26)
