# Práctica de la sección 3.8

Ejercicios de la sección «[3.8 Conjuntos finitos](./seccion-3-8.md)» del [capítulo 3](./index.md).
El marcado con ★, «Sin repetidos», está en el texto de la sección. Los de esta página están ordenados
por dificultad, y son más de los que caben en la semana: el recorrido sugerido es **3-8-04**,
**3-8-05** y **3-8-21**, unos cuarenta minutos en total. El resto es práctica optativa, con solución
y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-3-8.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un conjunto es una lista **sin repetidos**, y en las firmas se
escribe `(conjunto-de a)`; `(conjunto-no-vacio-de a)` es uno que tiene al menos un elemento. Varios
ejercicios dan ya escritas funciones de la sección o de ejercicios anteriores (`pertenece?`,
`sin-todos`, `sin-repetidos`, `interseccion`), para usarlas como piezas. Cuando el orden de un
resultado no importa, las pruebas lo ordenan antes de compararlo, o comparan su largo: dos listas con
los mismos elementos en otro orden son el mismo conjunto.

## Dificultad (1)

::: ejercicio 3-8-02 Pertenencia a un conjunto fijo
**(1)** Las monedas en curso de un país valen 1, 5, 10, 25, 50 y 100 centavos. Escribir
`moneda-valida?`, que dice si un número es el valor de una de esas monedas, y `todas-validas?`, que
dice si todos los números de una lista lo son.

<small>Fuentes: CS3-fa05-mt1-P5a, ML-4.3.</small>
:::

::: predecir 3-8-02 Pertenencia a un conjunto fijo
Cada fila es un paso de la evaluación de `(pertenece? 5 '(2 5 9))`: la pregunta que hace una
cláusula, o el resto con el que sigue. Predecir el valor de cada una.
:::

[Solución del ejercicio 3-8-02](./soluciones-3-8.md#ejercicio-3-8-02)

::: ejercicio 3-8-03 ¿Es un conjunto?
**(1)** Escribir `todos-distintos?`, que dice si ningún elemento de una lista aparece dos veces, y
con ella `cifras-distintas?`, que dice si las cifras de un natural son todas distintas: 2048 las
tiene distintas, y 2026 no. `cifras-al-reves`, que da las cifras de un natural de la última a la
primera, ya está escrita.

<small>Fuentes: UA-P03-E2b, CS017-F17-HW5-4.</small>
:::

::: predecir 3-8-03 ¿Es un conjunto?
Una conjetura sobre el trabajo que hace `todos-distintos?`: elegir, para cada caso, cómo crece la
cantidad de comparaciones cuando la lista se alarga.
:::

[Solución del ejercicio 3-8-03](./soluciones-3-8.md#ejercicio-3-8-03)

::: ejercicio 3-8-04 El cardinal
**(1)** En la primera representación de la sección, un conjunto es una lista que puede tener
repetidos, y su cardinal no es el largo. Escribir `cardinal-con-repetidos`, que cuenta cada elemento
una sola vez: `(cardinal-con-repetidos '(rojo azul rojo))` vale 2. Las reglas de la especificación
dicen que el cardinal del vacío es 0, y que el de `x` agregado a `s` es el de `s` si `x` ya
pertenece a `s`, y uno más si no.

<small>Fuentes: ML-4.24, ML-4.5.</small>
:::

::: predecir 3-8-04 El cardinal
Las reglas, aplicadas a mano al cardinal de `(a b a)`, que es `a` agregado a `(b a)`. Predecir el
valor de cada pregunta que hacen, y el resultado final.
:::

[Solución del ejercicio 3-8-04](./soluciones-3-8.md#ejercicio-3-8-04)

::: predecir 3-8-05 La diferencia
**(1)** `misterio` es una función de dos conjuntos, escrita como en *The Little Schemer*. Predecir
qué devuelve en cada caso, y después elegir su nombre.

<small>Fuentes: TLS-xxx, ML-4.25, ML-4.28, UCO13-P4-E17, C311-a1-16.</small>
:::

::: ejercicio 3-8-05 La diferencia
Escribir `diferencia`, los elementos de `a` que no están en `b`, con otra recursión: esta vez sobre
`b`, quitando de `a`, uno por uno, los elementos de `b`. `sin-primero`, de la sección 3.2, ya está
escrita.
:::

[Solución del ejercicio 3-8-05](./soluciones-3-8.md#ejercicio-3-8-05)

::: ejercicio 3-8-06 Unión sin repetidos
**(1)** Escribir dos uniones de conjuntos sin repetidos, distintas de la del texto:
`union-sin-recursion`, sin ninguna recursión propia, con `sin-repetidos` (el ★ 3-8-01) y `append`;
y `union-por-agregado`, con la recursión sobre `b`, agregando a `a` cada elemento de `b`.

<small>Fuentes: C311-a2-2, CS2500-S23-HW9-8, ML-4.26.</small>
:::

[Solución del ejercicio 3-8-06](./soluciones-3-8.md#ejercicio-3-8-06)

::: ejercicio 3-8-07 Subconjunto
**(1)** Una materia se puede cursar si todas sus correlativas (las materias que hay que aprobar
antes) están aprobadas; las materias se identifican por su número. Escribir `puede-cursar?`, que recibe las correlativas y las aprobadas.
Después, escribir `subconjunto-ordenado?` para dos conjuntos ordenados de menor a mayor, desde estas
reglas:

- el vacío está incluido en cualquier conjunto;
- un conjunto no vacío no está incluido en el vacío;
- si los dos primeros son iguales, `a` está incluido en `b` si el resto de `a` está incluido en el
  resto de `b`;
- si el primero de `a` es menor que el de `b`, no está en `b`, y `a` no está incluido;
- si es mayor, `a` está incluido en `b` si está incluido en el resto de `b`.

<small>Fuentes: ML-4.27, ML-4.8.</small>
:::

::: predecir 3-8-07 Subconjunto
Los pasos de `(subconjunto? '(2 4) '(4 3 2))`, con la `subconjunto?` de la sección.
:::

[Solución del ejercicio 3-8-07](./soluciones-3-8.md#ejercicio-3-8-07)

::: predecir 3-8-08 Iguales como conjuntos
**(1)** Con `conjuntos-iguales?` de la sección, que lee las listas como conjuntos con repetidos, y
con `equal?`, que las lee como listas, predecir si cada par es igual.

<small>Fuentes: CS017-F17-HW1-3, CS017-F17-HW5-5, CS017-F17-HW4-6, ML-2.20, ML-2.28.</small>
:::

::: ejercicio 3-8-08 Iguales como conjuntos
Dos planillas de asistencia pueden anotar a un alumno más de una vez. Escribir `permutacion?`, que
dice si dos listas tienen los mismos elementos, cada uno repetido la misma cantidad de veces, en
cualquier orden. No es `conjuntos-iguales?`: `(a a b)` y `(a b)` son el mismo conjunto, y no son una
permutación una de otra.
:::

[Solución del ejercicio 3-8-08](./soluciones-3-8.md#ejercicio-3-8-08)

::: ejercicio 3-8-09 Las que están en el diccionario
**(1)** Escribir `en-el-diccionario`, las palabras de una lista que figuran en un diccionario chico,
en el mismo orden y con sus repeticiones, y `albumes`, los álbumes de una colección de canciones,
cada uno una sola vez. Cada canción es una lista `(titulo album)` de dos cadenas.

<small>Fuentes: HtDP2e-ej-211, HtDP2e-ej-201.</small>
:::

[Solución del ejercicio 3-8-09](./soluciones-3-8.md#ejercicio-3-8-09)

::: ejercicio 3-8-10 La imagen de un conjunto
**(1)** La **imagen** de un conjunto por una función es el conjunto de los valores que toma la
función en sus elementos. Escribir `restos-por-tres`, la imagen de un conjunto de naturales por «el
resto de dividir por 3», y `ultimas-cifras`, su imagen por «la última cifra». Dos elementos
distintos pueden dar el mismo valor, y la imagen lo tiene una sola vez.

<small>Fuente: ML-4.63.</small>
:::

[Solución del ejercicio 3-8-10](./soluciones-3-8.md#ejercicio-3-8-10)

::: ejercicio 3-8-11 Comprensiones de Haskell
**(1)** En Haskell, una **lista por comprensión** describe una lista como en matemática: «los `x` de
`l` tales que…». Escribir con recursión, en R5RS, las cinco del bloque. Cada una recorre la lista,
conserva su orden y sus repeticiones.

```haskell
multiplosDe n l          = [x | x <- l, x `mod` n == 0]
doblesDeLosPares l       = [2 * x | x <- l, even x]
menoresQue n l           = [x | x <- l, x < n]
diferenciaDeListas a b   = [x | x <- a, x `notElem` b]
interseccionDeListas a b = [x | x <- a, x `elem` b]
```

En Scheme se llaman `multiplos-de`, `dobles-de-los-pares`, `menores-que`, `diferencia-de-listas` e
`interseccion-de-listas`, con los argumentos en el mismo orden.

<small>Fuente: FRBA08-G2-4.1..4.5.</small>
:::

[Solución del ejercicio 3-8-11](./soluciones-3-8.md#ejercicio-3-8-11)

## Dificultad (2)

::: ejercicio 3-8-12 Diferencia simétrica
**(2)** La diferencia simétrica de dos conjuntos tiene los elementos que están en uno solo de los
dos. Escribir `diferencia-simetrica` con `union` y `diferencia`, y pensar otra manera de
calcularla con `interseccion`.

<small>Fuente: UCO13-P4-E18.</small>
:::

[Solución del ejercicio 3-8-12](./soluciones-3-8.md#ejercicio-3-8-12)

::: ejercicio 3-8-13 Exactamente un par repetido
**(2)** Escribir `un-solo-repetido?`, que dice si en una lista hay exactamente un elemento que
aparece dos veces, y todos los demás aparecen una sola vez. `conjunto?`, de la sección, y
`sin-primero` ya están escritas.

<small>Fuente: UA-P03-E2c.</small>
:::

[Solución del ejercicio 3-8-13](./soluciones-3-8.md#ejercicio-3-8-13)

::: ejercicio 3-8-14 Los que aparecen una sola vez
**(2)** Escribir `unicas`, las cadenas de una lista que aparecen una única vez, en el mismo orden.
`apariciones`, de la sección 3.4, ya está escrita.

<small>Fuente: NAV-9.3.</small>
:::

[Solución del ejercicio 3-8-14](./soluciones-3-8.md#ejercicio-3-8-14)

::: ejercicio 3-8-15 La intersección de muchos
**(2)** Escribir `interseccion-de-todos`, los elementos comunes a todos los conjuntos de una lista no
vacía de conjuntos.

<small>Fuente: TLS-intersectall.</small>
:::

::: predecir 3-8-15 La intersección de muchos
¿Por qué la lista de conjuntos no puede ser vacía? Elegir la respuesta de cada pregunta.
:::

[Solución del ejercicio 3-8-15](./soluciones-3-8.md#ejercicio-3-8-15)

::: ejercicio 3-8-16 El prototipo completo
**(2)** Escribir, en un solo bloque y sin mirar las páginas anteriores, las ocho operaciones de los
conjuntos como listas sin repetidos: `conjunto-vacio` (ya está), `pertenece?`, `agregado`,
`cardinal`, `union`, `interseccion`, `diferencia` y `subconjunto?`.

<small>Fuente: ML-4.29.</small>
:::

[Solución del ejercicio 3-8-16](./soluciones-3-8.md#ejercicio-3-8-16)

::: ejercicio 3-8-17 Otras definiciones de subconjunto
**(2)** `a` está incluido en `b` si y solo si la intersección de `a` y `b` es `a`, y también si y
solo si su unión es `b`. Escribir `subconjunto-por-interseccion?` y `subconjunto-por-union?` con
esas dos ideas, comparando cardinales. Después, escribir `subconjunto-propio?`: `a` incluido en `b`
y distinto de `b`, con una sola llamada a `subconjunto?`.

<small>Fuentes: ML-4.17, ML-4.18, ML-4.45.</small>
:::

::: predecir 3-8-17 Otras definiciones de subconjunto
¿Cuántas inclusiones calcula cada versión del subconjunto propio?
:::

[Solución del ejercicio 3-8-17](./soluciones-3-8.md#ejercicio-3-8-17)

::: ejercicio 3-8-18 Elegir un elemento
**(2)** Un conjunto también se puede manejar sin saber que es una lista, con cinco operaciones:
`conjunto-vacio`, `vacio?`, `agregado` y dos **funciones de elección**, `alguno`, que da un elemento
cualquiera de un conjunto no vacío, y `sin-ese`, el conjunto sin ese elemento. Escribir, sin usar
`car`, `cdr`, `cons` ni `null?` sobre un conjunto, `pertenece?`, `union`, `subconjunto?`,
`como-lista` (los elementos en una lista), y `minimo-del-conjunto` y `maximo-del-conjunto`, el menor
y el mayor de un conjunto no vacío de números.

<small>Fuentes: ML-4-ej7, ML-4.50, ML-4.51, ML-4.54, ML-4.61, DP-5.2-13.</small>
:::

[Solución del ejercicio 3-8-18](./soluciones-3-8.md#ejercicio-3-8-18)

::: ejercicio 3-8-19 MCD con listas de divisores
**(2)** Escribir `mcd-por-divisores`, el máximo común divisor de dos naturales mayores que 0, como el
mayor de sus divisores comunes: el máximo de la intersección de sus listas de divisores. `divisores`,
del ejercicio 3-6-08, `interseccion` y `maximo` ya están escritas.

<small>Fuente: HtDP2e-ej-444.</small>
:::

[Solución del ejercicio 3-8-19](./soluciones-3-8.md#ejercicio-3-8-19)

::: ejercicio 3-8-20 Intersección y múltiplos
**(2)** Escribir `multiplo-de-alguno?`, que dice si `n` es múltiplo de alguno de los números de una
lista, `multiplo-de-todos?`, si lo es de todos, y `sin-multiplos`, los números de una lista que no
son múltiplos de ninguno de otra: con `(2 3)`, de los números de 2 a 12 quedan 5, 7 y 11.

<small>Fuente: FRBA08-G4-2.1..2.4.</small>
:::

[Solución del ejercicio 3-8-20](./soluciones-3-8.md#ejercicio-3-8-20)

::: ejercicio 3-8-21 Lo que falta para una receta
**(2)** Una receta es una lista con su nombre y sus ingredientes, como
`(tortilla huevo papa cebolla)`, y una despensa es un conjunto de ingredientes. Escribir
`faltantes`, los ingredientes de una receta que no están en la despensa; `se-puede-hacer?`, si no
falta ninguno; y `recetas-posibles`, los nombres de las recetas de una lista que se pueden hacer.

<small>Fuente: ML-4.22.</small>
:::

[Solución del ejercicio 3-8-21](./soluciones-3-8.md#ejercicio-3-8-21)

::: ejercicio 3-8-22 Ordenar un conjunto
**(2)** Escribir dos funciones que dan los elementos de un conjunto de números en una lista de menor
a mayor, usando el conjunto solo con `vacio?`, `alguno` y `sin-ese`: `en-orden-por-minimos`, que pone
primero el mínimo y después los demás en orden, y `en-orden-por-insercion`, que inserta un elemento
cualquiera en su lugar entre los demás, ya ordenados.

<small>Fuentes: ML-4.58, ML-4.59, ML-4.62, DP-5.2-16.</small>
:::

[Solución del ejercicio 3-8-22](./soluciones-3-8.md#ejercicio-3-8-22)

::: ejercicio 3-8-23 Producto cartesiano de conjuntos
**(2)** Escribir `producto-de-conjuntos`, el conjunto de los pares `(x y)` con `x` de un conjunto e
`y` de otro, sin concatenar listas: con una auxiliar `pares-delante`, que pone los pares de un `x`
delante de una lista dada. Después, un restaurante ofrece menús de entrada, principal y postre, cada
plato con su precio: escribir `menus-hasta`, los menús cuyo precio total no pasa de un presupuesto.

<small>Fuentes: ML-4.64, ST98-PS8-T1.</small>
:::

[Solución del ejercicio 3-8-23](./soluciones-3-8.md#ejercicio-3-8-23)
