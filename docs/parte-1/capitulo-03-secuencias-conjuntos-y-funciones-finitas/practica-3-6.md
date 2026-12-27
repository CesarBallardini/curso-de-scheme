# Práctica de la sección 3.6

Ejercicios de la sección «[3.6 Generar, comparar y ordenar](./seccion-3-6.md)» del
[capítulo 3](./index.md). Los marcados con ★, «Cuatro igualdades» y «La conjetura de Goldbach»,
están en el texto de la sección. Los de esta página están ordenados por dificultad, y son muchos
más de los que caben en la semana: el recorrido sugerido es **3-6-03**, **3-6-04** y **3-6-24**,
unos cuarenta minutos en total. El resto es práctica optativa, con solución y pruebas. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-3-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Todos se resuelven con recursión, sin `map` ni `sort`: `sort` aparece solo en algunas pruebas, para
comparar. Varios dan ya escritas funciones de la sección o de ejercicios anteriores (`primo?`,
`intervalo`, `copias`, `mezcla`, `concatenada`), para usarlas como piezas. Las comparaciones usan
`equal?` salvo que el enunciado diga otra cosa. En las firmas, `(lista a b)` es una lista de dos
elementos, el primero de tipo `a` y el segundo de tipo `b`, y `(par-de a b)` es un par con punto.

## Dificultad (1)

::: ejercicio 3-6-03 iguales? a mano
**(1)** Escribir `iguales?`, que dice si dos listas planas de símbolos y números tienen los mismos
elementos en el mismo orden, sin usar `equal?`: los elementos se comparan con `eqv?`.

<small>Fuentes: ML-3-ej6, 61A-H5.10, FT96-PS5-T, MIC-ej-igualdad-de-listas.</small>
:::

[Solución del ejercicio 3-6-03](./soluciones-3-6.md#ejercicio-3-6-03)

::: ejercicio 3-6-04 ¿Está ordenada?
**(1)** Escribir `ordenada?`, que dice si cada número de una lista es menor o igual que el
siguiente, y `decreciente?`, que dice si cada número de una lista no vacía es estrictamente mayor
que el siguiente.

<small>Fuentes: 61A-H1.4, PY-sp23-hw09.ascending, PY-sp18-hw08.ordered, HtDP2e-ej-145,
EF-ordenada, FRBA08-G3-1.22, CA-7.11.</small>
:::

::: predecir 3-6-04 ¿Está ordenada?
Antes de escribir `decreciente?`, predecir qué responde la versión con `and` en tres casos.
:::

[Solución del ejercicio 3-6-04](./soluciones-3-6.md#ejercicio-3-6-04)

::: ejercicio 3-6-05 Primos en un rango
**(1)** Escribir `primos-entre`, los primos entre dos cotas; `primos-hasta`, los primos de 2 a `n`;
`primalidades`, que etiqueta cada número entre dos cotas dadas en cualquier orden con `primo` o
`no-primo`; y `siguiente-primo`, el primer primo mayor que `n`.

<small>Fuentes: L99-P39 (Ninety-Nine Lisp Problems, reescrito), UCO-P4-E6, NAV-12.9,
FRBA08-G3-1.15, CS017-F07-Lab04.</small>
:::

[Solución del ejercicio 3-6-05](./soluciones-3-6.md#ejercicio-3-6-05)

::: ejercicio 3-6-06 Prefijo y sufijo
**(1)** Escribir `prefijo?` y `sufijo?`; `uno-prefijo-del-otro?`; `siguiente-al-prefijo`, el
elemento de una secuencia de ADN que sigue a un prefijo dado, o `#f`; y `empieza-con?`, que dice
si una oración empieza con dos palabras dadas.

<small>Fuentes: PDR-RES-013, PDR-RES-014, FRSF-guia2-ej14, FRSF-guia2-ej15, HtDP2e-ej-400,
CS3-fa04-mt1-P4b, MIC-6.2.i-iii.</small>
:::

[Solución del ejercicio 3-6-06](./soluciones-3-6.md#ejercicio-3-6-06)

::: ejercicio 3-6-07 Generar con una cuenta
**(1)** Escribir `pares-entre`, los pares entre dos naturales; `tabla-de-multiplicar`, los
productos de `n` por 1 a 10; y `cuadrados-hasta`, los cuadrados de 1 a `n`.

<small>Fuentes: CA-7.3, UCO13-P4-E14.</small>
:::

[Solución del ejercicio 3-6-07](./soluciones-3-6.md#ejercicio-3-6-07)

::: ejercicio 3-6-08 Divisores
**(1)** Escribir `divisores`, los divisores de `n` de menor a mayor, y `divisores-hasta`, los
divisores de `n` que no pasan de una cota.

<small>Fuentes: FRBA-G4-OSL7, COMP210-S03-Ex1-3.</small>
:::

[Solución del ejercicio 3-6-08](./soluciones-3-6.md#ejercicio-3-6-08)

::: ejercicio 3-6-09 Factoriales en lista
**(1)** Escribir `factoriales`, la lista de los factoriales de 0 a `n`, y `factoriales-de-pares`,
los factoriales de los pares menores que `n`.

<small>Fuentes: UVA-TB-4, PF-1..7.</small>
:::

[Solución del ejercicio 3-6-09](./soluciones-3-6.md#ejercicio-3-6-09)

::: ejercicio 3-6-10 Fibonacci en lista
**(1)** Escribir `primeros-fibonacci`, los primeros `k` números de Fibonacci, sin llamar a
`fibonacci` para cada uno.

<small>Fuente: CHI-EJ-2.2.</small>
:::

[Solución del ejercicio 3-6-10](./soluciones-3-6.md#ejercicio-3-6-10)

::: ejercicio 3-6-11 Rangos con datos
**(1)** Escribir `hasta-el-anterior`, los enteros de 1 a `n - 1`; `progresion`, `k` números que
suben de a un paso; `saldos`, lo cobrado menos lo gastado, mes a mes; y `algun-saldo-mayor?`.

<small>Fuentes: FRM-examen, FRBA-G4-OSL16.</small>
:::

[Solución del ejercicio 3-6-11](./soluciones-3-6.md#ejercicio-3-6-11)

::: ejercicio 3-6-12 Replicar según otra lista
**(1)** Escribir `replicada-segun`, que repite cada elemento de una lista tantas veces como dice el
número de la misma posición en otra.

<small>Fuente: USM-T4-4.</small>
:::

[Solución del ejercicio 3-6-12](./soluciones-3-6.md#ejercicio-3-6-12)

::: ejercicio 3-6-13 ¿Todos iguales?
**(1)** Escribir `todos-iguales?`, que compara cada elemento con el siguiente.

<small>Fuentes: UA-P03-E2a, CS3-fa00-f-P1f.</small>
:::

::: predecir 3-6-13 ¿Todos iguales?
Predecir qué responde un predicado recursivo sin nombre, y elegir el nombre que le conviene.
:::

[Solución del ejercicio 3-6-13](./soluciones-3-6.md#ejercicio-3-6-13)

::: ejercicio 3-6-14 Pares adyacentes iguales
**(1)** Escribir `adyacentes-iguales`, que cuenta cuántas veces un elemento es igual al siguiente:
`(a a a b)` da 2.

<small>Fuente: CS3-sp05-mt1-P3.</small>
:::

[Solución del ejercicio 3-6-14](./soluciones-3-6.md#ejercicio-3-6-14)

::: ejercicio 3-6-15 Repetir una lista k veces
**(1)** Escribir `lista-repetida`, la lista entera repetida `k` veces seguidas.

<small>Fuente: C311-a1-10.</small>
:::

[Solución del ejercicio 3-6-15](./soluciones-3-6.md#ejercicio-3-6-15)

::: ejercicio 3-6-16 Envuelto n veces
**(1)** Escribir `envuelto`, que pone un dato dentro de `n` pares de paréntesis.

<small>Fuentes: CS3-sp92-f-P1a, CS3-sp92-f-P1b.</small>
:::

::: predecir 3-6-16 Envuelto n veces
Predecir qué devuelve otra función que genera desde un número, y cuántas `k` tiene su resultado.
:::

[Solución del ejercicio 3-6-16](./soluciones-3-6.md#ejercicio-3-6-16)

::: ejercicio 3-6-17 Radios concéntricos
**(1)** Escribir `radios`, los radios de los círculos de un anillo bajando de a un paso, y
`circulos`, las figuras `(circulo n)` a `(circulo 0)`.

<small>Fuentes: CS2500-S23-Lab6-17, COMP210-S03-HW4-5.</small>
:::

[Solución del ejercicio 3-6-17](./soluciones-3-6.md#ejercicio-3-6-17)

::: ejercicio 3-6-18 Mezcla con muchos argumentos
**(1)** Escribir `ordenados`, que recibe cualquier cantidad de números y los devuelve ordenados, y
`mediana`, el del medio de una cantidad impar de números.

<small>Fuente: UCO-P4-E14.</small>
:::

[Solución del ejercicio 3-6-18](./soluciones-3-6.md#ejercicio-3-6-18)

::: ejercicio 3-6-19 Diferencias hasta un número
**(1)** Completar `hasta-un-numero`, que aplica las diferencias absolutas del ejercicio 3-5-31
hasta que queda un solo número.

<small>Fuente: CS3-fa02-mt2-P1a.</small>
:::

[Solución del ejercicio 3-6-19](./soluciones-3-6.md#ejercicio-3-6-19)

::: ejercicio 3-6-47 Pertenencia para cualquier tipo de dato
**(1)** A partir de `pertenece-simbolo?`, que compara con `eq?`, escribir `pertenece?`, que sirve
para listas de números, cadenas o listas.

<small>Fuente: DP-3.2-4.</small>
:::

::: predecir 3-6-47 Pertenencia para cualquier tipo de dato
Predecir qué responde `pertenece-simbolo?` con un símbolo y con una lista.
:::

[Solución del ejercicio 3-6-47](./soluciones-3-6.md#ejercicio-3-6-47)

## Dificultad (2)

::: ejercicio 3-6-20 Producto cartesiano
**(2)** Escribir `producto-cartesiano`, todas las listas `(s n)` de dos listas, y
`producto-de-listas`, el producto de varias listas como lista de listas.

<small>Fuentes: HtDP2e-ej-387, FRSF-guia2-ej26.</small>
:::

[Solución del ejercicio 3-6-20](./soluciones-3-6.md#ejercicio-3-6-20)

::: ejercicio 3-6-21 Barajados hasta volver
**(2)** Escribir `barajados-hasta-volver`, cuántos barajados perfectos devuelven a su orden un
mazo de `n` cartas.

<small>Fuente: CA-7.11.</small>
:::

[Solución del ejercicio 3-6-21](./soluciones-3-6.md#ejercicio-3-6-21)

::: ejercicio 3-6-22 Comparar dos listas
**(2)** Escribir `menores-uno-a-uno?`; `la-de-menor-largo`, sin `length`; y
`comparacion-de-largos`, que devuelve `menor`, `igual` o `mayor`, también sin `length`.

<small>Fuentes: CA-7.9, TSPL-2.8.5, UNAM-P2-E5.</small>
:::

[Solución del ejercicio 3-6-22](./soluciones-3-6.md#ejercicio-3-6-22)

::: ejercicio 3-6-23 De número a bits
**(2)** Escribir `bits`, un natural como lista de bits del menos significativo al más: la
conversión inversa del ejercicio 3-4-27.

<small>Fuente: C311-F15-a1-D3.</small>
:::

[Solución del ejercicio 3-6-23](./soluciones-3-6.md#ejercicio-3-6-23)

::: ejercicio 3-6-24 Ordenar por selección
**(2)** Escribir `ordenada-por-seleccion`: el mínimo primero, y después el resto ordenado.

<small>Fuentes: TEC-EX-18..21, FRBA08-G3-1.27.</small>
:::

[Solución del ejercicio 3-6-24](./soluciones-3-6.md#ejercicio-3-6-24)

::: ejercicio 3-6-25 Ordenar con otro criterio
**(2)** Copiar el ordenamiento por inserción y cambiarlo para escribir `de-mayor-a-menor`,
`cadenas-por-largo`, `listas-por-largo` y `en-orden-alfabetico`, sin `sort`.

<small>Fuentes: NAV-9.1, NAV-9.17, UNAM-P2-E9, UA06-C3-E3.</small>
:::

[Solución del ejercicio 3-6-25](./soluciones-3-6.md#ejercicio-3-6-25)

::: ejercicio 3-6-26 Ordenada o partida
**(2)** Escribir `no-creciente?` y `ordenada-o-partida`: si la lista viene de mayor a menor, el par
de sus pares y sus impares; si no, la lista ordenada.

<small>Fuente: NAV-9.18.</small>
:::

[Solución del ejercicio 3-6-26](./soluciones-3-6.md#ejercicio-3-6-26)

::: ejercicio 3-6-27 Probar un ordenamiento
**(2)** Escribir `ordenamiento-correcto?`, una prueba por propiedades que acepta un ordenamiento
correcto y rechaza uno incorrecto que devuelve la vacía o inventa números.

<small>Fuente: HtDP2e-ej-186.</small>
:::

[Solución del ejercicio 3-6-27](./soluciones-3-6.md#ejercicio-3-6-27)

::: ejercicio 3-6-28 Orden lexicográfico
**(2)** Escribir `antes-en-el-diccionario?` para palabras como listas de letras,
`lexicograficamente-menor?` para listas de números, y los comparadores de tres vías
`comparacion-de-simbolos` y `comparacion-de-listas`.

<small>Fuentes: CS3-sp92-f-P5b, ML-4.52, CA-13.18, CA-13.19.</small>
:::

[Solución del ejercicio 3-6-28](./soluciones-3-6.md#ejercicio-3-6-28)

::: ejercicio 3-6-29 Una letra de más
**(2)** Escribir `con-una-letra-insertada?`, que dice si una palabra es otra con una letra
insertada en algún lugar.

<small>Fuentes: CS3-fa91-f-P5, CS3-sp92-f-P6a, CS3-sp92-f-P6b, CS3-sp92-f-P6c.</small>
:::

::: predecir 3-6-29 Una letra de más
Predecir qué responde una versión con un error, y clasificar cada respuesta como acierto, falso
positivo o falso negativo.
:::

[Solución del ejercicio 3-6-29](./soluciones-3-6.md#ejercicio-3-6-29)

::: ejercicio 3-6-30 El mismo par dos veces
**(2)** Escribir `seguidos?` y `par-repetido?`, que dice si algún par de elementos consecutivos
aparece dos veces.

<small>Fuente: CS3-sp94-f-P5.</small>
:::

[Solución del ejercicio 3-6-30](./soluciones-3-6.md#ejercicio-3-6-30)

::: ejercicio 3-6-31 Corridas no decrecientes
**(2)** Escribir `corridas-no-decrecientes`, que parte una lista en sus tramos más largos sin
bajadas: `(1 3 2 5 4)` da `((1 3) (2 5) (4))`.

<small>Fuente: PY-fa22-disc13.nondecreaselist.</small>
:::

[Solución del ejercicio 3-6-31](./soluciones-3-6.md#ejercicio-3-6-31)

::: ejercicio 3-6-32 Las puntas
**(2)** Escribir `sin-extremos`, la lista sin su máximo ni su mínimo; `recortada`, sin `k`
elementos de cada punta; y `todos-iguales?`, comparando el máximo con el mínimo.

<small>Fuente: FRBA08-G3-1.12.</small>
:::

[Solución del ejercicio 3-6-32](./soluciones-3-6.md#ejercicio-3-6-32)

::: ejercicio 3-6-33 Pascal por filas
**(2)** Escribir `fila-siguiente`, `fila-de-pascal` y `triangulo-de-pascal`, sin `map`.

<small>Fuentes: FRBA08-G3-1.26, UA-T3-2.6.</small>
:::

[Solución del ejercicio 3-6-33](./soluciones-3-6.md#ejercicio-3-6-33)

::: ejercicio 3-6-34 Todos los prefijos y sufijos
**(2)** Escribir `sufijos` y `prefijos`, la lista de todos los sufijos y la de todos los prefijos
de una lista, con la vacía.

<small>Fuentes: UVA-TB-2, HtDP2e-ej-190.</small>
:::

[Solución del ejercicio 3-6-34](./soluciones-3-6.md#ejercicio-3-6-34)

::: ejercicio 3-6-35 Dos especificaciones del intervalo
**(2)** Escribir `intervalo-al-final`, que agrega cada entero al final en lugar de al principio.

<small>Fuentes: ML-3.59, ML-3.61.</small>
:::

::: predecir 3-6-35 Dos especificaciones del intervalo
Predecir qué da concatenar dos intervalos.
:::

[Solución del ejercicio 3-6-35](./soluciones-3-6.md#ejercicio-3-6-35)

::: ejercicio 3-6-36 Mezclar muchas
**(2)** Escribir `mezcla-de-todas`, una lista ordenada con todos los elementos de una lista de
listas ordenadas.

<small>Fuentes: ML-3.67, MIC-6.3.i, MIC-9.3.iv-v, MIC-10.3.</small>
:::

[Solución del ejercicio 3-6-36](./soluciones-3-6.md#ejercicio-3-6-36)

::: ejercicio 3-6-37 Goldbach en un rango
**(2)** Escribir `composiciones-de-goldbach`, la composición de cada par de un rango, y
`con-primos-mayores`, solo las que tienen los dos primos mayores que un límite.

<small>Fuente: L99-P41 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-6-37](./soluciones-3-6.md#ejercicio-3-6-37)

::: ejercicio 3-6-38 Código Gray
**(2)** Escribir `antepuesto-a-cada-cadena` y `codigo-gray`, el código Gray de `n` bits como lista
de cadenas.

<small>Fuente: L99-P49 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-6-38](./soluciones-3-6.md#ejercicio-3-6-38)

::: ejercicio 3-6-39 Parejas válidas
**(2)** Corregir `parejas-con` y `todas-las-parejas`, que tienen una línea con un error cada una.

<small>Fuentes: CS3-fa02-mt2-PCa, CS3-fa02-mt2-PCb.</small>
:::

::: predecir 3-6-39 Parejas válidas
Antes de corregirlas, predecir qué devuelven las versiones con error.
:::

[Solución del ejercicio 3-6-39](./soluciones-3-6.md#ejercicio-3-6-39)

::: ejercicio 3-6-40 Combinaciones que no terminan
**(2)** Corregir `combinaciones-con`, que no termina y, corregido eso, todavía pierde una lista.

<small>Fuentes: CS3-fa03-mt2-P2a, CS3-fa03-mt2-P2b.</small>
:::

::: predecir 3-6-40 Combinaciones que no terminan
Predecir qué hacen la versión del enunciado y la que tiene corregido el primer error. Algunas
respuestas son `no-termina`.
:::

[Solución del ejercicio 3-6-40](./soluciones-3-6.md#ejercicio-3-6-40)

::: ejercicio 3-6-41 Tiradas de dos dados
**(2)** Completar `tiradas-desde`, que genera las tiradas posibles de dos dados de `n` caras sin
repetir las simétricas.

<small>Fuente: CS3-fa03-mt2-P3.</small>
:::

[Solución del ejercicio 3-6-41](./soluciones-3-6.md#ejercicio-3-6-41)

::: ejercicio 3-6-42 Una serie oscilante
**(2)** Escribir `serie-oscilante` y `serie-inexacta`, la misma serie en exactos y en inexactos.

<small>Fuente: HtDP2e-ej-420.</small>
:::

::: predecir 3-6-42 Una serie oscilante
Predecir los términos y las sumas de las dos series.
:::

[Solución del ejercicio 3-6-42](./soluciones-3-6.md#ejercicio-3-6-42)

::: ejercicio 3-6-43 Un número como cadena
**(2)** Sin `number->string`, escribir `cifras`, `escritura-de-entero` y `escritura-de-racional`.

<small>Fuentes: TSPL-12.5.1, DP-3.2-9, DP-3.3-3.</small>
:::

[Solución del ejercicio 3-6-43](./soluciones-3-6.md#ejercicio-3-6-43)

::: ejercicio 3-6-44 La matriz identidad
**(2)** Escribir `fila-unitaria` y `matriz-identidad`, la matriz identidad de `n` por `n` como
lista de filas.

<small>Fuente: HtDP2e-ej-262.</small>
:::

[Solución del ejercicio 3-6-44](./soluciones-3-6.md#ejercicio-3-6-44)

## Dificultad (3)

::: ejercicio 3-6-45 Permutaciones y anagramas
**(3)** Escribir `insertado-en-todas-las-posiciones`, `insertado-en-cada-palabra`,
`permutaciones` y `anagramas-en`.

<small>Fuentes: USM-T4-9, HtDP2e-ej-212, HtDP2e-ej-213, HtDP2e-ej-214, HtDP2e-mp-12.3,
HtDP2e-ej-259.</small>
:::

[Solución del ejercicio 3-6-45](./soluciones-3-6.md#ejercicio-3-6-45)

::: ejercicio 3-6-46 La curva de Koch
**(3)** Escribir `curva-de-koch`, la lista de segmentos de la curva de Koch de nivel `n` entre dos
puntos.

<small>Fuente: COMP210-S03-Ex2-3.</small>
:::

[Solución del ejercicio 3-6-46](./soluciones-3-6.md#ejercicio-3-6-46)
