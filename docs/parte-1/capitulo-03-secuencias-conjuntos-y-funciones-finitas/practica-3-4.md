# Práctica de la sección 3.4

Ejercicios de la sección «[3.4 Reducir](./seccion-3-4.md)» del [capítulo 3](./index.md). El marcado
con ★, «El mínimo de una lista», está en el texto de la sección. Los de esta página están ordenados
por dificultad, y son más de los que caben en la semana: el recorrido sugerido es **3-4-02**,
**3-4-04** y **3-4-07**, unos cuarenta minutos en total. El resto es práctica optativa, con solución
y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-3-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Muchos ejercicios dan ya escritas funciones de la sección o de ejercicios anteriores (`suma`,
`largo`, `apariciones`, `pertenece?`, `ultimo`), para usarlas como piezas. Las que reciben un dato y
una lista, como `apariciones` o `cantidad-con-inicial`, reciben el dato primero, como `member`; las
que piden una lista no vacía lo dicen en su firma, con `(lista-no-vacia-de …)`.

## Dificultad (1)

::: predecir 3-4-02 La traza de una reducción
**(1)** Predecir el valor de cada paso de la traza de `(producto '(2 3 4))` y de un paso de la de
`suma`. Después, contar las llamadas y las multiplicaciones, y decidir cuál se hace primero.

<small>Fuente: CS017-F17-Lab03.</small>
:::

[Solución del ejercicio 3-4-02](./soluciones-3-4.md#ejercicio-3-4-02)

::: ejercicio 3-4-03 Sumar, contar y mostrar
**(1)** Escribir tres funciones sobre los montos de una compra: `total`, que los suma; `cantidad`,
que dice cuántos son; y `mostrada`, que devuelve una cadena con los montos separados por coma y
espacio, como `"1200, 350, 80"`, sin coma al final.

<small>Fuentes: FRC-U4-d, TEC-EX-15+17, HtDP2e-ej-138, COMP210-S03-Lab03, DP-3.2-5, DP-5.2-11.</small>
:::

[Solución del ejercicio 3-4-03](./soluciones-3-4.md#ejercicio-3-4-03)

::: ejercicio 3-4-04 Todos y alguno
**(1)** Escribir `todos-verdaderos?` y `alguno-verdadero?` para listas de booleanos, y con la misma
forma `todos-positivos?`, `algun-negativo?`, `cantidad-de-multiplos-de-3` y
`todas-de-largo-mayor?`, que responde si todas las cadenas de una lista tienen más de `n`
caracteres.

<small>Fuentes: ML-3.37, ML-3.38, HtDP2e-ej-139, HtDP2e-ej-140, HtDP2e-ej-147, COMP210-S03-HW3-1,
CS2500-S23-HW6-2.</small>
:::

::: predecir 3-4-04 Todos y alguno
Después, decidir qué devuelve cada una con la lista vacía.
:::

[Solución del ejercicio 3-4-04](./soluciones-3-4.md#ejercicio-3-4-04)

::: ejercicio 3-4-05 El de mayor precio
**(1)** Escribir `de-mayor-precio`, que devuelve el artículo más caro de una lista no vacía de
artículos `(nombre precio)`, el primero si varios empatan; y `posicion-del-maximo`, que devuelve la
posición, desde 0, del mayor número de una lista no vacía.

<small>Fuentes: CA-15.19, CA-7.8, NAV-9.6, FRBA08-G3-1.5..1.7.</small>
:::

[Solución del ejercicio 3-4-05](./soluciones-3-4.md#ejercicio-3-4-05)

::: ejercicio 3-4-06 Contar con condiciones
**(1)** Escribir `cantidad-con-componentes-iguales`, que cuenta los pares con punto de una lista
cuyo `car` es igual a su `cdr`; `aparece-par-de-veces?`, que responde si una cadena aparece una
cantidad par de veces en una lista; y `cantidad-con-inicial`, que cuenta las palabras de una lista
que empiezan con un carácter dado.

<small>Fuentes: UA-P03-E4, CS2500-S23-HW9-1, HtDP2e-ej-195.</small>
:::

[Solución del ejercicio 3-4-06](./soluciones-3-4.md#ejercicio-3-4-06)

::: ejercicio 3-4-07 Promedios
**(1)** Escribir `promedio`, de una lista no vacía de números; `promedio-de-vector`, de un vector no
vacío; y `promedio-de-notas`, de una lista de notas en la que el símbolo `x` marca una nota que
falta y no cuenta, con `#f` si no queda ninguna nota.

<small>Fuentes: UCO-P4-E2, CS2500-S23-Lab5-3, TSPL-3.6.1, 6090-HW5-1, DP-3.2-7, DP-5.2-12.</small>
:::

[Solución del ejercicio 3-4-07](./soluciones-3-4.md#ejercicio-3-4-07)

::: ejercicio 3-4-08 Contar vocales
**(1)** Escribir `cantidad-de-vocales`, de una palabra; `vocales-de-la-lista`, de todas las palabras
de una lista; `predominan-las-consonantes?`, que responde si una palabra tiene más consonantes que
vocales; y `sigla`, que devuelve la cadena de las iniciales de una lista de palabras, en
mayúsculas.

<small>Fuentes: NAV-9.14, PF-1..7.</small>
:::

[Solución del ejercicio 3-4-08](./soluciones-3-4.md#ejercicio-3-4-08)

::: ejercicio 3-4-09 Juntar cadenas
**(1)** Completar los huecos de `pegadas`, que junta todas las cadenas de una lista en una, y de
`cadena-de-caracteres`, que arma una cadena con una lista de caracteres sin usar `list->string`.

<small>Fuentes: NAV-9.4, UA-P03-E1b, HtDP2e-ej-141.</small>
:::

[Solución del ejercicio 3-4-09](./soluciones-3-4.md#ejercicio-3-4-09)

::: ejercicio 3-4-10 Un tren
**(1)** Un tren es una lista de vagones `(tipo peso)`. Escribir `cantidad-de-vagones`, `peso-total`,
`lleva-pasajeros?` y `vagones-de-carga`, que devuelve la lista de los vagones de carga.

<small>Fuente: C211-24-lab6.</small>
:::

[Solución del ejercicio 3-4-10](./soluciones-3-4.md#ejercicio-3-4-10)

::: ejercicio 3-4-11 Un examen y unos triángulos
**(1)** Escribir `nota-maxima`, la nota más alta que se puede sacar en un examen dado como lista de
ejercicios con su puntaje; `promedio-general`, el promedio de todas las notas de una lista de
alumnos `(nombre nota1 nota2)`; y `area-total`, la suma de las áreas de una lista de triángulos
`(base altura)`.

<small>Fuentes: FRSF-parcial-2C2022-ej4a, FRM-examen.</small>
:::

[Solución del ejercicio 3-4-11](./soluciones-3-4.md#ejercicio-3-4-11)

::: ejercicio 3-4-12 La última versión
**(1)** Una base de «hechos» dice qué versiones existen de cada programa, como `(editor 2 7)`.
Escribir `posterior?`, que compara dos versiones `(mayor menor)`, y `ultima-version`, que devuelve la
versión más nueva de un programa, o `#f` si no hay ninguna.

<small>Fuente: FRSF-guia2-ej23.</small>
:::

[Solución del ejercicio 3-4-12](./soluciones-3-4.md#ejercicio-3-4-12)

::: ejercicio 3-4-13 Suma en posiciones pares
**(1)** Escribir `suma-en-posiciones-pares`, la suma de los elementos que están en las posiciones 0,
2, 4, y así, contando desde 0.

<small>Fuente: FRSF-tp3-2C2025-A-4.</small>
:::

[Solución del ejercicio 3-4-13](./soluciones-3-4.md#ejercicio-3-4-13)

::: ejercicio 3-4-14 Sumar los pares
**(1)** Escribir `suma-de-pares`, la suma de los números pares de una lista, en un solo recorrido y
sin armar la lista de los pares.

<small>Fuentes: NAV-9.9, DP-3.2-1, DP-5.2-7.</small>
:::

[Solución del ejercicio 3-4-14](./soluciones-3-4.md#ejercicio-3-4-14)

::: ejercicio 3-4-15 Combinación lineal
**(1)** Escribir `combinacion-lineal`, que recibe la lista de coeficientes y la de los valores de
las variables, del mismo largo, y devuelve la suma de los productos de a pares.

<small>Fuente: HtDP2e-ej-398.</small>
:::

[Solución del ejercicio 3-4-15](./soluciones-3-4.md#ejercicio-3-4-15)

::: ejercicio 3-4-16 Coincidencias hasta el desacuerdo
**(1)** Escribir `coincidencias-iniciales`, que cuenta cuántas posiciones coinciden en dos listas
desde el principio, hasta el primer desacuerdo o hasta que una de las dos se termina.

<small>Fuente: CS017-F17-HW4-5.</small>
:::

[Solución del ejercicio 3-4-16](./soluciones-3-4.md#ejercicio-3-4-16)

## Dificultad (2)

::: ejercicio 3-4-17 Restar de un lado y del otro
**(2)** Escribir `resta-sucesiva`, que resta a izquierda los números de una lista no vacía, y
`resta-desde-la-derecha`, que reduce la lista con `-` desde la derecha y 0 para la vacía.

<small>Fuentes: CHI-EJ-2.8..2.10, ML-3.39.</small>
:::

::: predecir 3-4-17 Restar de un lado y del otro
Antes de escribir `resta-desde-la-derecha`, predecir estas cuentas, y explicar por qué dos de ellas
dan lo mismo.
:::

[Solución del ejercicio 3-4-17](./soluciones-3-4.md#ejercicio-3-4-17)

::: ejercicio 3-4-18 Una serie de precios
**(2)** Con los precios de cierre de una acción, día por día, escribir `tendencia`, `promedio`,
`maximo` y `mayor-rango`, que recorre a la vez la lista de los mínimos y la de los máximos de cada
día y devuelve la mayor diferencia de un mismo día.

<small>Fuentes: FT98-PS2-C1, FT98-PS2-C2, FT98-PS2-C3, FT98-PS2-C5.</small>
:::

[Solución del ejercicio 3-4-18](./soluciones-3-4.md#ejercicio-3-4-18)

::: ejercicio 3-4-19 Las de mayor largo
**(2)** Escribir `la-de-mayor-largo`, que devuelve el par de la cadena más larga de una lista y su
largo, y `las-de-mayor-largo`, que devuelve todas las que empatan en el mayor largo.

<small>Fuentes: NAV-9.7, UA-P03-E6.</small>
:::

[Solución del ejercicio 3-4-19](./soluciones-3-4.md#ejercicio-3-4-19)

::: ejercicio 3-4-20 Póker
**(2)** Una carta es un par `(valor . palo)`. Escribir `palo`, `cantidad-del-palo`, que cuenta las
cartas de un palo en una mano, y `escalera?`, que responde si los valores de la mano son
consecutivos y crecientes.

<small>Fuente: UA-P03-E5.</small>
:::

[Solución del ejercicio 3-4-20](./soluciones-3-4.md#ejercicio-3-4-20)

::: ejercicio 3-4-21 Un texto como cadena
**(2)** Escribir `linea`, que junta las palabras de una línea con un espacio entre cada dos, y
`texto`, que junta las líneas de un poema con un salto de línea entre cada dos.

<small>Fuente: HtDP2e-ej-172.</small>
:::

[Solución del ejercicio 3-4-21](./soluciones-3-4.md#ejercicio-3-4-21)

::: ejercicio 3-4-22 Como wc
**(2)** Escribir `palabras-de`, que cuenta las palabras de una lista de caracteres, y `conteo-wc`,
que devuelve la lista `(caracteres palabras lineas)` de un texto dado como lista de líneas, como el
programa `wc`.

<small>Fuente: HtDP2e-ej-175.</small>
:::

[Solución del ejercicio 3-4-22](./soluciones-3-4.md#ejercicio-3-4-22)

::: ejercicio 3-4-23 Sumar hasta un corte
**(2)** Escribir `suma-hasta-el-corte`, la suma de los números de una lista hasta el primero que no
es positivo, sin incluirlo.

<small>Fuente: CS3-fa05-mt1-P2.</small>
:::

[Solución del ejercicio 3-4-23](./soluciones-3-4.md#ejercicio-3-4-23)

::: ejercicio 3-4-24 El centroide
**(2)** Escribir `suma-de-puntos`, que suma las coordenadas de una lista de puntos `(x y)`, y
`centroide`, el punto medio de una lista no vacía de puntos, recorriéndola una sola vez.

<small>Fuente: L5-ej16.</small>
:::

[Solución del ejercicio 3-4-24](./soluciones-3-4.md#ejercicio-3-4-24)

::: ejercicio 3-4-25 El trineo
**(2)** Escribir `velocidad-maxima`, la velocidad de un trineo tirado por perros: la menor entre el
tope del trineo y las velocidades de sus perros.

<small>Fuente: CS2500-F17-Ex1-5.</small>
:::

[Solución del ejercicio 3-4-25](./soluciones-3-4.md#ejercicio-3-4-25)

::: ejercicio 3-4-26 Espacio libre
**(2)** Una lista de contenedores `(capacidad ocupado)`. Escribir `espacio-libre`, cuánto espacio
queda en total, y `cantidad-de-llenos`, cuántos contenedores no tienen lugar.

<small>Fuente: ST98-Q1-4.</small>
:::

[Solución del ejercicio 3-4-26](./soluciones-3-4.md#ejercicio-3-4-26)

::: ejercicio 3-4-27 Un número en binario
**(2)** Escribir `valor-binario`, el número que representa una lista de bits escrita del menos
significativo al más: `(1 0 1 1)` es 13.

<small>Fuente: C311-a1-13.</small>
:::

[Solución del ejercicio 3-4-27](./soluciones-3-4.md#ejercicio-3-4-27)

::: predecir 3-4-28 El orden de una suma inexacta
**(2)** Predecir la suma de unas listas de inexactos sumadas desde la derecha y desde la izquierda, y
la de unas listas de exactos. Después, decidir cuándo el orden cambia el resultado.

<small>Fuente: HtDP2e-ej-419.</small>
:::

[Solución del ejercicio 3-4-28](./soluciones-3-4.md#ejercicio-3-4-28)

::: ejercicio 3-4-29 Recorridos de una tortuga
**(2)** Una tortuga avanza y gira sobre el plano. Escribir `largo-del-recorrido`, lo que avanza en
un recorrido, y `posicion-final`, el punto donde termina.

<small>Fuente: C211-24-ps7b.</small>
:::

[Solución del ejercicio 3-4-29](./soluciones-3-4.md#ejercicio-3-4-29)

::: ejercicio 3-4-30 Vectores y matrices
**(2)** Escribir, sin cambiar ningún vector, `producto-escalar`, `maximo-de-matriz`,
`maximo-de-los-minimos`, el mayor de los mínimos de cada columna, y `matriz?`, que reconoce un
vector de filas del mismo largo con números.

<small>Fuentes: UCO-P4-E4, UCO13-P4-E1..E7, TSPL-12.1.2, UCO-T5-EJ.</small>
:::

[Solución del ejercicio 3-4-30](./soluciones-3-4.md#ejercicio-3-4-30)

::: ejercicio 3-4-31 Piedra, papel o tijera, entre tres
**(2)** Dos personas juegan cada ronda contra la computadora. Escribir `resultado`, que compara dos
jugadas, y `puntajes`, el par de los puntajes de las dos personas en una partida.

<small>Fuente: DP-3.3-5.</small>
:::

[Solución del ejercicio 3-4-31](./soluciones-3-4.md#ejercicio-3-4-31)

## Dificultad (3)

::: ejercicio 3-4-32 Enteros grandes como listas de cifras
**(3)** Un natural se escribe como la lista de sus cifras, de la menos significativa a la más.
Escribir `suma-grande`, `por-cifra` y `producto-grande`, que suman y multiplican cifra por cifra,
con acarreo.

<small>Fuentes: CS017-F07-Proy-Bignum, CS017-F17-Proy-Bignum.</small>
:::

[Solución del ejercicio 3-4-32](./soluciones-3-4.md#ejercicio-3-4-32)
