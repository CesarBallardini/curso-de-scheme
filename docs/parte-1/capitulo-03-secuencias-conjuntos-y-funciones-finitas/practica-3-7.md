# Práctica de la sección 3.7

Ejercicios de la sección «[3.7 Recursión de cola y acumuladores](./seccion-3-7.md)» del
[capítulo 3](./index.md). Los marcados con ★, «Largo e invertida con acumulador» y «Factores
primos», están en el texto de la sección. Los de esta página están ordenados por dificultad, y son
muchos más de los que caben en la semana: el recorrido sugerido es **3-7-03**, **3-7-10** y
**3-7-13**, unos cuarenta minutos en total. El resto es práctica optativa, con solución y pruebas.
Las soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-3-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Todos se resuelven con recursión, sin `map` ni `do`: un proceso iterativo se escribe con un auxiliar
o con un `let` con nombre. Cada auxiliar con acumulador lleva arriba su invariante, como comentario.
Varios ejercicios dan ya escritas funciones de la sección o de ejercicios anteriores (`invertida`,
`copias`, `primo?`, `elegidos-al-azar`), para usarlas como piezas. Las pruebas comprueban los
valores, pero no pueden ver si una llamada está en posición de cola: eso lo revisa quien lee el
código. Para clasificar un proceso, la pregunta es siempre la misma: ¿queda algo pendiente después
de la llamada recursiva? En las firmas, `(par-de a b)` es un par con punto.

## Dificultad (1)

::: predecir 3-7-03 ¿De cola o no?
**(1)** Para cada procedimiento, decidir si genera un proceso iterativo o uno recursivo. Mirar
cada llamada recursiva y preguntar si, cuando vuelve, todavía queda algo por hacer con su valor.

<small>Fuentes: 61A-MT1-1.P4, CS3-fa96-mt2-P1b, CS3-fa00-f-P1e, CS3-fa03-mt2-P2c, UA06-C3-E1,
6090-Q1-12, CA-3.13.</small>
:::

[Solución del ejercicio 3-7-03](./soluciones-3-7.md#ejercicio-3-7-03)

::: predecir 3-7-04 and frente a if
**(1)** Tres versiones de la misma pregunta, si todos los números de una lista son positivos: una
con `if`, otra con `and` y otra con `and` y las preguntas en el otro orden. Predecir sus valores, y
después decidir qué proceso genera cada una.

<small>Fuentes: 61A-F2.P2, 61A-F2.P3.</small>
:::

[Solución del ejercicio 3-7-04](./soluciones-3-7.md#ejercicio-3-7-04)

::: ejercicio 3-7-05 Contar pares, iterativo
**(1)** Completar los huecos de `cantidad-de-pares-desde`, que cuenta los números pares de una
lista con un acumulador, y de `cantidad-de-pares`, que la llama. Es la `cantidad-de-pares` de la
sección 3.4, con un proceso iterativo.

<small>Fuente: 61A-F1.P2.</small>
:::

[Solución del ejercicio 3-7-05](./soluciones-3-7.md#ejercicio-3-7-05)

::: ejercicio 3-7-06 n copias, de cola
**(1)** Explicar por qué `copias`, de la sección 3.6, genera un proceso recursivo. Escribir
`copias-sobre`, que pone `n` copias de `x` delante de una lista con la llamada recursiva en
posición de cola, y `copias-de-cola`, que la usa. ¿Por qué esta vez el acumulador no da la lista
al revés?

<small>Fuentes: PY-fa19-hw09.replicate, CA-7.50.</small>
:::

::: predecir 3-7-06 n copias, de cola
Clasificar el proceso de cada versión.
:::

[Solución del ejercicio 3-7-06](./soluciones-3-7.md#ejercicio-3-7-06)

::: ejercicio 3-7-07 Sumas y productos con acumulador
**(1)** Escribir `suma-de-cuadrados`, la suma de los cuadrados de una lista, y `producto-de-cola`,
el producto de una lista, cada una con un auxiliar con acumulador y su invariante. Después,
seguir a mano la suma con acumulador y comparar el orden de sus sumas con el de la suma de la
sección 3.4.

<small>Fuentes: CA-7.41, HtDP2e-ej-495, HtDP2e-ej-499.</small>
:::

::: predecir 3-7-07 Sumas y productos con acumulador
Cada fila es un paso de la evaluación de `(suma-desde '(10 20 30) 0)`; las dos últimas muestran
el orden de las sumas de cada versión.
:::

[Solución del ejercicio 3-7-07](./soluciones-3-7.md#ejercicio-3-7-07)

::: ejercicio 3-7-08 Logaritmos y potencias de 2
**(1)** Escribir `logaritmo-entero`, la parte entera del logaritmo en base 2 de un natural
positivo, con un proceso recursivo, y `logaritmo-entero-de-cola`, con uno iterativo;
`exponente-de-dos`, cuántas veces aparece el 2 en la factorización de un natural positivo, con un
proceso iterativo; y `mayor-potencia-de-cola`, una versión iterativa de `mayor-potencia-hasta`,
que ya está escrita.

<small>Fuentes: 61A-MT1-3.P3a, 61A-MT1-3.P3b, CA-3.2, CA-3.14.</small>
:::

::: predecir 3-7-08 Logaritmos y potencias de 2
Antes de escribir la versión iterativa, clasificar el proceso de la que está dada.
:::

[Solución del ejercicio 3-7-08](./soluciones-3-7.md#ejercicio-3-7-08)

::: ejercicio 3-7-09 Potencia iterativa
**(1)** Escribir `potencia-entera`, la potencia de un número con exponente entero, también
negativo, con un proceso iterativo: el auxiliar `producto-por-potencia-entera` multiplica por la
base mientras el exponente es positivo, y divide por ella mientras es negativo.

<small>Fuentes: UA06-C3-E6, L4-ej9, CA-3.18.</small>
:::

::: predecir 3-7-09 Potencia iterativa
Cada fila es un paso de la sustitución de una versión recursiva, que divide para los exponentes
negativos. Después, clasificar el proceso de cada versión.
:::

[Solución del ejercicio 3-7-09](./soluciones-3-7.md#ejercicio-3-7-09)

::: ejercicio 3-7-10 Recorrer y dar vuelta al final
**(1)** Escribir `iniciales`, la primera letra de cada palabra de una lista de cadenas, con un
proceso recursivo, y `iniciales-de-cola`, con un acumulador y `invertida`, que ya está escrita.

<small>Fuentes: UA06-C3-E2, CA-7.48.</small>
:::

::: predecir 3-7-10 Recorrer y dar vuelta al final
Cada fila es un paso de la evaluación de `decrementados`, que resta uno a cada número con un
acumulador y da vuelta el resultado al final. Después, clasificar los procesos.
:::

[Solución del ejercicio 3-7-10](./soluciones-3-7.md#ejercicio-3-7-10)

::: ejercicio 3-7-11 Cadenas, mínimo y máximo
**(1)** Escribir `pegadas-de-cola`, que junta una lista de cadenas en una sola con un proceso
iterativo, y `extremos`, que devuelve el par del menor y el mayor de una lista no vacía de números
en una sola pasada, con dos acumuladores.

<small>Fuente: UA-P06-E1.</small>
:::

::: predecir 3-7-11 Cadenas, mínimo y máximo
¿Qué pasa si el acumulador de cadenas va detrás de la cadena nueva?
:::

[Solución del ejercicio 3-7-11](./soluciones-3-7.md#ejercicio-3-7-11)

::: ejercicio 3-7-12 ¿Número triangular?
**(1)** Los números triangulares son 1, 3, 6, 10, 15…: el k-ésimo es la suma de 1 a k. Escribir
`triangular`, el k-ésimo, con recursión simple, y `triangular-de-cola`, con un acumulador; y
`triangular?`, que dice si un natural positivo es triangular restándole 1, 2, 3… mientras se pueda.

<small>Fuente: USM-T4-2.</small>
:::

[Solución del ejercicio 3-7-12](./soluciones-3-7.md#ejercicio-3-7-12)

::: ejercicio 3-7-13 Horner
**(1)** Escribir `valor-en-base`, el número que forman las cifras de una lista en una base dada,
leídas desde la más significativa, con un acumulador que multiplica lo leído por la base y suma la
cifra; y con ella, `valor-de-bits` y `valor-decimal`.

<small>Fuentes: UA-P06-E3b, HtDP2e-ej-504, COMP210-S03-Ex1-5, DP-4.1-6.</small>
:::

[Solución del ejercicio 3-7-13](./soluciones-3-7.md#ejercicio-3-7-13)

::: ejercicio 3-7-14 ¿Es primo?, iterativo
**(1)** Escribir `primo?` con un auxiliar, `sin-divisores-desde?`, que lleva el candidato a
divisor y lo sube de a uno mientras su cuadrado no pase al número.

<small>Fuentes: UCO13-P3-E9, HtDP2e-ej-505.</small>
:::

[Solución del ejercicio 3-7-14](./soluciones-3-7.md#ejercicio-3-7-14)

::: predecir 3-7-15 Dos funciones que se llaman entre sí
**(1)** Dos pares de funciones que se llaman entre sí, como `par?` e `impar?` de la sección 1.8.
Seguir la evaluación por sustitución, predecir los valores que siguen, describir qué argumentos
dan cada valor y clasificar el proceso de cada par.

<small>Fuentes: CA-3.15, CA-3.16.</small>
:::

[Solución del ejercicio 3-7-15](./soluciones-3-7.md#ejercicio-3-7-15)

::: ejercicio 3-7-16 El producto de un intervalo
**(1)** Escribir `factorial-descendente`, el producto de `k` enteros consecutivos desde `n` hacia
abajo, con un proceso iterativo.

<small>Fuentes: CA-3.20, CA-3.17.</small>
:::

::: predecir 3-7-16 El producto de un intervalo
Antes, seguir la sustitución del factorial escrito como producto de un intervalo, predecir qué
calcula con otros extremos y clasificar los procesos.
:::

[Solución del ejercicio 3-7-16](./soluciones-3-7.md#ejercicio-3-7-16)

::: ejercicio 3-7-17 Números de Fermat
**(1)** Escribir `cuadrado-iterado`, que eleva un número al cuadrado `n` veces, pensando una capa:
¿qué hay que elevar `n - 1` veces? Con ella, `numero-de-fermat`, 2 elevado a la 2ⁿ más 1. Con
`primo?`, que ya está escrita, comprobar que el número de Fermat de `n = 5` no es primo.

<small>Fuente: CA-ej-numeros-de-fermat.</small>
:::

[Solución del ejercicio 3-7-17](./soluciones-3-7.md#ejercicio-3-7-17)

::: ejercicio 3-7-18 Sumar de a uno
**(1)** Escribir `sumado-de-a-uno`, que suma un natural `n` a un número `x` sumando 1, `n` veces,
con `n` como contador y `x` como acumulador, en posición de cola. Después, `sumadas`, las sumas
posición a posición de dos listas del mismo largo, con un auxiliar de cola, `sumadas-sobre`, y
`invertida`, que ya está escrita.

<small>Fuentes: HtDP2e-ej-501, DP-5.2-14.</small>
:::

[Solución del ejercicio 3-7-18](./soluciones-3-7.md#ejercicio-3-7-18)

::: predecir 3-7-19 El acumulador a mitad de camino
**(1)** Cada función del contexto recorre como una versión con acumulador de esta sección, pero se
detiene a mitad de camino y devuelve el acumulador en ese momento. Predecir cada valor sin
ejecutar nada: el invariante alcanza.

<small>Fuente: HtDP2e-ej-496.</small>
:::

[Solución del ejercicio 3-7-19](./soluciones-3-7.md#ejercicio-3-7-19)

::: ejercicio 3-7-20 ¿Necesita un acumulador?
**(1)** Escribir `ordenada-con-acumulador`, el ordenamiento por inserción con un acumulador: los
elementos se insertan de a uno en una lista ordenada que empieza vacía. `insertado-en-orden` y
`ordenada-por-insercion`, de la sección 3.6, ya están escritas.

<small>Fuente: HtDP2e-ej-494.</small>
:::

::: predecir 3-7-20 ¿Necesita un acumulador?
Elegir la respuesta de cada pregunta.
:::

[Solución del ejercicio 3-7-20](./soluciones-3-7.md#ejercicio-3-7-20)

::: ejercicio 3-7-21 Dados
**(1)** Con `aleatorio`, escribir `tirada`, una tirada de un dado de cualquier cantidad de caras;
`tiradas`, `n` tiradas como lista; `sumas-de-dos-dados`, la suma de dos dados de seis caras `n`
veces; `frecuencias-de-totales`, cuántas veces sale cada total del 2 al 12; y
`valores-en-rangos`, un entero al azar dentro de cada rango de una lista. Las que usan el azar
devuelven el resultado y la semilla que sigue en un par.

<small>Fuentes: TYS-5.3-ej2, TYS-5.3-ej3, CS2500-S23-HW4-3b, DP-ej-dado, DP-1.3-1, DP-1.3-6.</small>
:::

[Solución del ejercicio 3-7-21](./soluciones-3-7.md#ejercicio-3-7-21)

## Dificultad (2)

::: ejercicio 3-7-22 El máximo como acumulador
**(2)** Escribir el máximo de una lista no vacía de dos maneras: `maximo`, con la recursión
natural, y `maximo-de-cola`, con el mayor visto hasta ahora como acumulador. Después, con los
resultados de una elección por candidato y por distrito, escribir `total-de-votos` y `ganador`,
que recorre los candidatos llevando el mejor hasta ahora.

<small>Fuentes: COMP210-S03-HW4-6, CS3-fa92-f-P1d, CS3-fa92-f-P1e.</small>
:::

[Solución del ejercicio 3-7-22](./soluciones-3-7.md#ejercicio-3-7-22)

::: ejercicio 3-7-23 Multiplicar sumando
**(2)** `suma-por-sucesor` y `producto-por-sumas`, de la sección 2.6, suman y multiplican naturales
dejando operaciones pendientes. Escribir sus versiones de cola: `suma-por-sucesor-de-cola` y
`producto-por-sumas-de-cola`, con un auxiliar que acumula el producto.

<small>Fuentes: CS3-fa02-mt2-P3a, CS3-fa02-mt2-P3b.</small>
:::

::: predecir 3-7-23 Multiplicar sumando
Clasificar el proceso de cada función.
:::

[Solución del ejercicio 3-7-23](./soluciones-3-7.md#ejercicio-3-7-23)

::: predecir 3-7-24 Una función con acumulador
**(2)** `armada` es una función con acumulador. Predecir el valor de cada llamada, distinguiendo
un error de un proceso que no termina, y clasificar su proceso.
:::

::: ejercicio 3-7-24 Una función con acumulador
Después, dar argumentos para `armada`: unos con los que devuelva una lista de largo 6, y otros con
los que no termine.

<small>Fuentes: CS3-fa02-mt2-P2a, CS3-fa02-mt2-P2b, CS3-fa02-mt2-P2c, CS3-fa02-mt2-P2d,
CS3-fa02-mt2-P2e.</small>
:::

[Solución del ejercicio 3-7-24](./soluciones-3-7.md#ejercicio-3-7-24)

::: ejercicio 3-7-25 Números perfectos
**(2)** Un número es perfecto si es la suma de sus divisores propios, como 6 = 1 + 2 + 3. Escribir
`suma-de-divisores-propios`, con un auxiliar de cola que lleva la suma parcial; `perfecto?`;
`clase-de-numero`, que dice si es deficiente, perfecto o abundante; y `siguiente-perfecto`.

<small>Fuentes: CA-ej-numeros-perfectos, CA-3.6, 61A-H3.2.</small>
:::

[Solución del ejercicio 3-7-25](./soluciones-3-7.md#ejercicio-3-7-25)

::: predecir 3-7-26 El problema de Josefo
**(2)** En una ronda sale la persona de la posición 3, y las demás se renumeran desde la que estaba
en la 4. Antes de escribir código, calcular a qué posición pasan algunas personas.
:::

::: ejercicio 3-7-26 El problema de Josefo
Escribir `nueva-posicion`, `sobrevive?`, con `if` anidados, y `sobrevivientes`, las posiciones
que quedan en una ronda de `n`, de menor a mayor.

<small>Fuentes: CA-ej-josefo, CA-3.9, CA-3.10, CA-3.11, CA-3.12.</small>
:::

[Solución del ejercicio 3-7-26](./soluciones-3-7.md#ejercicio-3-7-26)

::: ejercicio 3-7-27 La razón áurea
**(2)** Aproximar la razón áurea de cuatro maneras: mejorando una fracción con x → 1 + 1/x hasta
que su error sea menor que una cota; con radicales anidados, en versión recursiva e iterativa;
con la fórmula de Binet para los números de Fibonacci; y con los cocientes de dos números de
Fibonacci seguidos.

<small>Fuentes: CA-ej-razon-aurea, CA-3.7, CA-3.8, UCO-P3-E6, UCO13-P3-E1.</small>
:::

[Solución del ejercicio 3-7-27](./soluciones-3-7.md#ejercicio-3-7-27)

::: ejercicio 3-7-28 Series
**(2)** Sumar o multiplicar términos hasta una cota: el número e como límite de (1 + 1/n)ⁿ, π por
la serie de Leibniz y por el producto de Wallis, y el coseno por su serie, en versión recursiva e
iterativa. Cada término de una serie sale del anterior.

<small>Fuentes: UCO-P3-E5, UCO13-P3-E3, USM-T4-5.</small>
:::

[Solución del ejercicio 3-7-28](./soluciones-3-7.md#ejercicio-3-7-28)

::: ejercicio 3-7-29 Rotar y expandir
**(2)** Escribir `expandida-de-pares`, que repite cada dato de una lista de pares `(dato . n)` `n`
veces, con un auxiliar de cola que pasa una copia por vez; y `rotada-de-a-uno`, que rota una
lista `k` lugares pasando el primero al final, con la misma lista como acumulador.

<small>Fuentes: UA-P06-E2, DP-5.1-3, DP-5.1-4.</small>
:::

::: predecir 3-7-29 Rotar y expandir
Antes, comparar las trazas de las dos maneras de sumar uno a cada elemento.
:::

[Solución del ejercicio 3-7-29](./soluciones-3-7.md#ejercicio-3-7-29)

::: ejercicio 3-7-30 Llevar un estado
**(2)** Escribir `cambios-de-signo`, que cuenta los cambios de signo de una lista de números
saltando los ceros, con el último signo visto como acumulador; y `aparece-par-de-veces?`, que
lleva un booleano que cambia en cada aparición, en lugar de contar.

<small>Fuentes: UA06-C3-E4, CS2500-S23-HW9-2, DP-4.1-5.</small>
:::

[Solución del ejercicio 3-7-30](./soluciones-3-7.md#ejercicio-3-7-30)

::: ejercicio 3-7-31 Números romanos
**(2)** Escribir `valor-romano`, el valor de un número romano dado como lista de símbolos, con un
auxiliar de cola que lleva el total: `(m c m x c i v)` vale 1994.

<small>Fuente: UA06-C3-E5.</small>
:::

::: predecir 3-7-31 Números romanos
Predecir los valores de la versión recursiva del contexto, y clasificar el proceso de las dos.
:::

[Solución del ejercicio 3-7-31](./soluciones-3-7.md#ejercicio-3-7-31)

::: ejercicio 3-7-32 Construir listas con acumulador
**(2)** Escribir `primeros-de-cola`, los primeros `n` elementos de una lista con un proceso
iterativo que agrega cada uno al final de los ya tomados con `con-ultimo`; `cons-de-primeros` y
`cons-de-primeros-de-cola`, cuántos `cons` hace cada versión para tomar `n` elementos; y
`primos-de-cola`, los primos de una lista en el mismo orden, juntados al revés con un acumulador
y dados vuelta al final.

<small>Fuentes: FRSF-fos-primerosN, FT98-Q1-2, UCO13-P4-E8.</small>
:::

::: predecir 3-7-32 Construir listas con acumulador
Cuatro maneras de armar un intervalo: predecir la lista que da cada una, clasificar su proceso y
elegir cuántos `cons` hace.
:::

[Solución del ejercicio 3-7-32](./soluciones-3-7.md#ejercicio-3-7-32)

::: ejercicio 3-7-33 Factores con multiplicidad
**(2)** Escribir `factores-con-multiplicidad`, la factorización de un natural como lista de pares
`(p m)`: `(factores-con-multiplicidad 315)` vale `((3 2) (5 1) (7 1))`, a partir de
`factores-primos` y `codificada`, que ya están escritas. Con ella, escribir `mcm-por-factores`, el
mínimo común múltiplo de dos naturales. Por último, escribir `factores-rapidos`, que da los mismos
factores que `factores-primos` probando solo hasta la raíz, con una división por candidato y
salteando los pares después del 2.

<small>Fuentes: L99-P36 (Ninety-Nine Lisp Problems, reescrito), FRBA08-G3-1.16,
TSPL-3.2.7.</small>
:::

[Solución del ejercicio 3-7-33](./soluciones-3-7.md#ejercicio-3-7-33)

::: ejercicio 3-7-34 De relativas a absolutas
**(2)** Los mojones de una ruta se dan por su distancia al mojón anterior. Escribir `absolutas`,
las distancias de cada mojón a la salida, primero sin acumulador (con `sumado-a-cada-uno`) y
después, como `absolutas-con-acumulador`, llevando los kilómetros ya recorridos. Elegir cuántas
sumas hace cada versión.

<small>Fuentes: HtDP2e-mp-31.1, HtDP2e-ej-490.</small>
:::

::: predecir 3-7-34 De relativas a absolutas
Elegir cuántas sumas hace cada versión.
:::

[Solución del ejercicio 3-7-34](./soluciones-3-7.md#ejercicio-3-7-34)

::: ejercicio 3-7-35 Espejo y filas rotadas
**(2)** Escribir `espejada`, que espeja una lista no vacía alrededor de su último elemento,
`(a b c)` ⇒ `(a b c b a)`, en un solo recorrido y con un acumulador de los elementos vistos.
Escribir también `filas-rotadas`, que pasa al final las filas de una matriz que empiezan con 0
hasta encontrar una que no, o devuelve `#f` si no hay ninguna.

<small>Fuentes: HtDP2e-ej-502, HtDP2e-ej-503.</small>
:::

[Solución del ejercicio 3-7-35](./soluciones-3-7.md#ejercicio-3-7-35)

::: ejercicio 3-7-36 Un producto que ve el cero
**(2)** Escribir `producto-contado`, que devuelve el producto de una lista de números y cuántas
multiplicaciones hizo, como el par `(producto . multiplicaciones)`. El producto se acumula
empezando en 1, una multiplicación por número; pero si la lista tiene un 0, el resultado es
`(0 . 0)`: ninguna multiplicación. Después, predecir qué devuelve una versión que corta el
recorrido al encontrar el 0.

<small>Fuente: TSPL-3.3.2.</small>
:::

::: predecir 3-7-36 Un producto que ve el cero
La versión que corta al encontrar un 0.
:::

[Solución del ejercicio 3-7-36](./soluciones-3-7.md#ejercicio-3-7-36)

::: ejercicio 3-7-37 Lotería
**(2)** Escribir `loteria`, que sortea `n` números distintos entre 1 y `m` con una semilla y
devuelve el par `(lista . semilla)`, a partir de `intervalo` y `elegidos-al-azar`. Escribir
también `otra-posicion`, una posición al azar entre 0 y `m - 1` distinta de una dada, que vuelve
a sortear mientras salga la misma.

<small>Fuentes: L99-P24 (Ninety-Nine Lisp Problems, reescrito), HtDP2e-ej-432,
HtDP2e-ej-436.</small>
:::

[Solución del ejercicio 3-7-37](./soluciones-3-7.md#ejercicio-3-7-37)

::: ejercicio 3-7-38 Permutación al azar
**(2)** Con semillas, escribir `dado-de-pares`, un número par al azar entre 2 y 12;
`dos-al-azar`, dos números al azar en los que el segundo sorteo usa la semilla del primero; y
`permutacion-al-azar`, los elementos de una lista en un orden al azar, con `elegidos-al-azar`.

<small>Fuentes: L99-P25 (Ninety-Nine Lisp Problems, reescrito), DP-1.3-7, DP-2.4-2,
DP-2.4-3.</small>
:::

[Solución del ejercicio 3-7-38](./soluciones-3-7.md#ejercicio-3-7-38)

::: ejercicio 3-7-39 El factorial desde el otro lado
**(2)** Rehacer el diseño del factorial iterativo multiplicando desde 1 hacia arriba: escribir
`producto-por-tramo`, que da `a` por el producto de los enteros de `k` a `n`, y con ella
`factorial-subiendo`. Después, predecir los renglones de la traza de `(factorial-subiendo 4)`.

<small>Fuente: CA-3.1.</small>
:::

::: predecir 3-7-39 El factorial desde el otro lado
:::

[Solución del ejercicio 3-7-39](./soluciones-3-7.md#ejercicio-3-7-39)

::: ejercicio 3-7-42 Adivinar en otro intervalo
**(2)** En el juego de adivinar, se pregunta siempre por el número del medio del intervalo que
queda, `(quotient (+ menor mayor) 2)`, y la respuesta dice si el secreto es mayor o menor.
Escribir `preguntas`, la lista de los números preguntados hasta acertar un secreto entre `menor` y
`mayor`, con un acumulador de las preguntas hechas, y `cantidad-de-preguntas`, con un contador.
Probarlas en otros intervalos, también con negativos.

<small>Fuente: DP-2.4-4.</small>
:::

[Solución del ejercicio 3-7-42](./soluciones-3-7.md#ejercicio-3-7-42)

::: ejercicio 3-7-44 Leer enteros negativos
**(2)** Sin `string->number`, escribir `entero-leido`, el valor de una lista de caracteres que
puede empezar con `#\-` o `#\+`: `(entero-leido '(#\- #\4 #\2))` vale −42. Las cifras se leen de
izquierda a derecha con un acumulador, `valor-desde`. Escribir también `entero-de-cadena`, que
hace lo mismo desde una cadena.

<small>Fuente: DP-4.1-3.</small>
:::

[Solución del ejercicio 3-7-44](./soluciones-3-7.md#ejercicio-3-7-44)

::: ejercicio 3-7-45 Prefijos de entero y de real
**(2)** Sin `string->number`, escribir `numero-con-prefijos`, que lee un entero escrito con los
prefijos de Scheme: `#b`, `#o`, `#d` o `#x` para la base, y `#e` o `#i` para la exactitud, en
cualquier orden, seguidos de un signo optativo y los dígitos: `"#xff"` vale 255, y `"#x#i10"`,
16.0.

<small>Fuente: DP-4.1-4.</small>
:::

[Solución del ejercicio 3-7-45](./soluciones-3-7.md#ejercicio-3-7-45)

::: ejercicio 3-7-46 Borrar caracteres al leer
**(2)** Una línea llega como la lista de las teclas apretadas, y `#\<` es la tecla de borrar, que
quita el último carácter escrito. Escribir `linea-corregida`, la línea que queda, como cadena:
`(linea-corregida (string->list "holx<a"))` vale `"hola"`. Los caracteres escritos se llevan en
un acumulador que funciona como una pila.

<small>Fuente: DP-4.1-10.</small>
:::

[Solución del ejercicio 3-7-46](./soluciones-3-7.md#ejercicio-3-7-46)

## Dificultad (3)

::: ejercicio 3-7-40 Acomodar palabras en líneas
**(3)** Como el programa `fmt`, escribir `lineas`, que reparte una lista de palabras en líneas de
ancho máximo `w`, separadas por un espacio, y devuelve la lista de las líneas como cadenas. Una
palabra más larga que `w` va sola. La línea que se está armando y las ya cerradas viajan como
acumuladores.

<small>Fuente: HtDP2e-ej-510.</small>
:::

[Solución del ejercicio 3-7-40](./soluciones-3-7.md#ejercicio-3-7-40)

::: ejercicio 3-7-41 Invertir una cadena anidada
**(3)** Una cadena anidada es `(x)` o `(x c)`, con `c` otra cadena anidada. Escribir
`cadena-invertida`, que da vuelta el orden de sus eslabones: `(a (b (c)))` ⇒ `(c (b (a)))`, con
un acumulador que un auxiliar interno «ceba» con el primer eslabón.

<small>Fuente: PDR-RES-007.3.</small>
:::

[Solución del ejercicio 3-7-41](./soluciones-3-7.md#ejercicio-3-7-41)

::: ejercicio 3-7-43 Un número real con sus cifras
**(3)** Sin `number->string`, escribir `escritura-con-decimales`, que escribe un racional exacto
con `d` decimales, cortando los que sobran: `(escritura-con-decimales 314159/100000 2)` vale
`"3.14"`. Las cifras de la parte entera se juntan con un acumulador, `cifras-sobre`, y los
decimales, con `decimales`.

<small>Fuente: DP-3.2-10.</small>
:::

[Solución del ejercicio 3-7-43](./soluciones-3-7.md#ejercicio-3-7-43)
