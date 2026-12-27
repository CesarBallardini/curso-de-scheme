---
search: false
---

# Soluciones de la sección 3.10

Soluciones de los ejercicios de la sección «[3.10 Cuánto cuesta un proceso](./seccion-3-10.md)»
del [capítulo 3](./index.md), en el orden de su [práctica](./practica-3-10.md).

## Ejercicio 3-10-01 — A un paso por segundo {#ejercicio-3-10-01}

**Cómo se responde.** No hace falta ejecutar nada: cada función del bloque es una fórmula, y alcanza
con hacer la cuenta. Lo que importa no es cada número, sino qué le pasa cuando `n` se multiplica por
diez: el lineal se multiplica por diez, el cuadrático por cien, el logarítmico suma unos tres pasos, y
el exponencial deja de caber en una vida humana.

**Las cuentas de cada orden.**

| Orden | $n = 10$ | $n = 100$ | $n = 1000$ |
|---|---|---|---|
| logarítmico | 4 segundos | 7 segundos | 10 segundos |
| lineal | 10 segundos | casi 2 minutos | casi 17 minutos |
| cuadrático | casi 2 minutos | casi 3 horas | más de 11 días |
| exponencial, $2^n$ | 17 minutos | $2^{100}$ segundos | $2^{1000}$ segundos |

`pasos-logaritmicos` cuenta las preguntas para adivinar un número entre 1 y `n` partiendo siempre por
el medio, como el ejercicio 3-7-42: la cantidad de cifras binarias de `n`. Con un millón, 20
preguntas, las de aquel ejercicio. El exponencial ya con 60 datos supera la edad del universo, unos
$4{,}35 \cdot 10^{17}$ segundos: $2^{60}$ es más de $10^{18}$. Con 100, o con 1000, la comparación
pierde sentido.

**La guía.** De punta a punta, en el peor caso, se mira cada uno de los 2600 comercios. Con un
índice por letra, se busca primero la pestaña (a lo sumo 26) y después el nombre entre los 100 de esa
letra: 126 pasos. Parece otro orden, pero no lo es: $26 + n/26$ sigue creciendo como $n$. Con una
guía cien veces más grande, el índice por letra da 10 026 pasos, unas ochenta veces más. Dividir por
una constante no cambia el orden.

**Índices dentro de índices.** Si dentro de cada letra hay otro índice por la segunda letra, y dentro
de ese otro por la tercera, cada nivel divide lo que queda por 26. Para llegar a un solo comercio hacen
falta tantos niveles como veces se puede dividir $n$ por 26, $\log_{26} n$, con a lo sumo 26 pasos por
nivel. Esa búsqueda jerárquica es **logarítmica**, como adivinar el número del ejercicio 3-7-42, que
divide por 2 en cada pregunta: entre 1 y un millón alcanzan 20 preguntas, y entre 1 y dos millones,
21. La base del logaritmo, 26 o 2, no cambia el orden (sección 3.10, «Órdenes de crecimiento»).

::: solucion 3-10-01
:::

**Referencias.** La sección 4.3 busca en un árbol de búsqueda, que es un índice dentro de otro: cada
comparación descarta una rama entera.

## Ejercicio 3-10-02 — ¿Qué orden? {#ejercicio-3-10-02}

**Cómo se responde.** Para cada procedimiento, se elige un paso, se mira cuántas veces se repite según
el tamaño del dato, y se pregunta qué pasa con esa cantidad cuando el dato se duplica. No importa
cuánto cuesta cada vuelta, mientras sea una cantidad fija.

**Los que engañan.**

- `producto-de-impares` baja de a dos: hace unas $n/2$ multiplicaciones. Es la mitad que bajar de a
  uno, pero con el doble de $n$ sigue haciendo el doble: lineal.
- `suma-por-largo` multiplica dos llamadas lineales, y su **valor** crece como $n^2$. Su **costo**, en
  cambio, es la suma de los costos: recorre la lista una vez para `suma`, otra para `largo`, y
  multiplica una sola vez, unos $2n$ pasos. Al costo de dos llamadas se lo suma, aunque sus valores se
  multipliquen.
- `sumas-de-colas` llama a `suma`, lineal, una vez por elemento, y cada vez sobre lo que queda:
  $n + (n-1) + \cdots + 1 = \frac{n(n+1)}{2}$, cuadrático. Es la suma de la reversa ingenua.
- `cantidad-de-cifras` se mide según el **número** `n`, no según una lista: divide por 10 en cada paso,
  y da tantos pasos como cifras, $\log_{10} n$. Con un número diez veces más grande, un paso más.

**Los enteros como listas de cifras.** Es la cuenta que dejó pendiente la solución del ejercicio
3-4-32. `suma-grande` llama a `suma-con-acarreo` una vez por posición: con dos números de $n$ cifras,
$n$ llamadas, cada una con dos sumas, un `remainder` y un `quotient`, y una última que cierra la
lista, con el acarreo si quedó alguno. Sumar es lineal en la cantidad de cifras. `producto-grande` llama a sí misma una vez por
cifra de `b`, y en cada llamada multiplica `a` por una cifra, unas $n$ llamadas de
`por-cifra-con-acarreo`, y suma ese resultado con el producto por el resto, que tiene hasta $2n$
cifras. Son $n$ vueltas de a lo sumo unos $3n$ pasos: del orden de $n^2$. Con 3 cifras, por ejemplo
$999 \cdot 999$, son 3 vueltas de unos 9 pasos; con 30 cifras, 30 vueltas de unos 90: cien veces más
trabajo con diez veces más cifras. Es la multiplicación de la escuela, que escribe una fila por cada
cifra del segundo número y después las suma.

**Las constantes de $n^2 + n$.** Para que $n^2 + n$ sea del orden de $n^2$ hacen falta dos constantes,
$c_1$ y $c_2$, con $c_1 n^2 \le n^2 + n \le c_2 n^2$ desde algún $n$. El cociente lo muestra: vale
$1 + 1/n$, que nunca baja de 1 ni pasa de 2 con $n \ge 1$. Sirven $c_1 = 1$ y $c_2 = 2$.

**Dos procesos lineales.** `pasos-de-a` arranca con 500 pasos fijos y después crece de a uno;
`pasos-de-b`, de a seis. Con datos chicos conviene b, el de constante más grande: $6n < 500 + n$
mientras $n < 100$. Con datos grandes conviene a. Los dos son lineales, y el orden no los distingue:
para elegir entre ellos hace falta la cuenta, y saber qué tamaños se esperan.

**Cuál está en el orden de cuál.** $n \log_2 n$ crece a lo sumo como $n^2$, porque $\log_2 n \le n$;
al revés no, porque $n$ termina por superar a cualquier constante por $\log_2 n$. $1000\,n$ queda
debajo de $n^2$ desde $n = 1000$. Y $2^n$ supera a $c \cdot n^{10}$ por grande que sea $c$: ninguna
potencia alcanza a una exponencial.

::: solucion 3-10-02
:::

**Referencias.** La sección 3.10 tiene la tabla de los órdenes; el ejercicio 3-10-03 escribe en forma
cerrada la suma $1 + 2 + \cdots + n$ de `sumas-de-colas`.

## Ejercicio 3-10-03 — La suma de Gauss {#ejercicio-3-10-03}

**Ejemplos primero.** De 1 a 10, los pares son 1 + 10, 2 + 9, 3 + 8, 4 + 7 y 5 + 6: cinco pares de 11,
55. De 1 a 7, son 1 + 7, 2 + 6 y 3 + 5, tres pares de 8, y el 4 queda solo, en el medio: 24 + 4 = 28.

**Los dos casos.** Cada par suma $n + 1$, el primero más el último, y al pasar al par siguiente uno
sube y el otro baja. Con $n$ par, los números se agrupan todos: hay $n/2$ pares. Con $n$ impar, hay
$(n-1)/2$ pares y sobra el del medio, que vale $(n+1)/2$. `quotient` hace esas divisiones, que en cada
caso son exactas.

**La versión intermedia que falla.** Con un solo caso, `(* (quotient n 2) (+ n 1))`, la suma de 1 a 10
da bien, 55, pero la de 1 a 7 da 24: `quotient` descarta el del medio. Las pruebas de 0 a 20 lo
encuentran enseguida.

**`suma-entre`.** De `m` a `n` hay $n - m + 1$ términos, y cada par, el primero con el último, suma
$m + n$. La suma es la cantidad de términos por $m + n$, dividido 2. La división es exacta: si la
cantidad de términos es impar, $m + n$ es par. De 10 a 20: once términos, pares de 30, $11 \cdot 30 / 2 =
165$. Con negativos sigue valiendo: de −3 a 3, cada par suma 0.

**Una ambigüedad.** El enunciado pide $m \le n + 1$. Con `m` mayor, la cantidad de términos sería
negativa, y la fórmula da un número sin sentido: `(suma-entre 9 7)` da −8. Ese caso queda fuera del
contrato.

::: solucion 3-10-03
:::

**Constante frente a lineal.** `suma-hasta` hace una suma por número: lineal. `suma-de-gauss` hace unas
pocas operaciones, sea cual sea `n`: constante. Con un millón, `suma-hasta` hace un millón de sumas y
deja un millón de sumas pendientes; `suma-de-gauss`, cuatro operaciones. Es la forma cerrada de la
recurrencia de `reversa`, $R(n) = R(n-1) + n$, en la sección 3.10.

**Otras soluciones.** La fórmula de la sección, $\frac{n(n+1)}{2}$, junta los dos casos: escribe la suma
dos veces, al derecho y al revés, y cuenta $n$ columnas de $n + 1$. Con `/` el resultado sigue siendo
un entero exacto, porque $n(n+1)$ es par. `suma-entre` sale como la diferencia de dos sumas desde 1.

::: solucion 3-10-03 con-triangular
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: una `suma-de-gauss` que llama a `suma-hasta`
las pasa todas, y también una que usa `/`. Que no recorra, y que use `quotient`, se revisa leyendo el
código.

**Referencias.** La sección 6.8 demuestra la fórmula por inducción. El ejercicio 3-10-02 clasifica
`sumas-de-colas`, cuyo costo es esta misma suma.

## Ejercicio 3-10-04 — El costo de la selección {#ejercicio-3-10-04}

**Ejemplos primero.** Con `(4 1 3 1)`:

- `minimo` compara con `min` tres veces: el 1 del final con el 3, el resultado con el 1, y ese con el
  4. Con una lista de $n$ elementos, $n - 1$, en cualquier orden.
- `(sin-primero 1 '(4 1 3 1))` compara el 4 con el 1 y después el 1 con el 1, y se detiene: dos
  comparaciones. Si el elemento está en la posición $k$, hace $k$; si no está, una por elemento.
- Ordenar hace las de buscar el mínimo de `(4 1 3 1)`, 3, más las de quitarlo, 2, más las de ordenar
  `(4 3 1)`. En total, 14.

**Cada cuenta con los casos de su función.** `comparaciones-de-minimo` tiene el caso de un solo
elemento, que no compara, y el de varios, que hace un `min` más las del resto. La de `sin-primero`
tiene tres casos, como `sin-primero`: la vacía no compara; si el primero es `x`, una comparación y
nada más; si no, una más las del resto. La de `ordenada-por-seleccion` suma las de sus tres partes, y
para saber qué lista ordena después llama a `minimo` y a `sin-primero`, como la sección 3.10 llama a
`ordenada-por-mezcla` para obtener las mitades.

::: solucion 3-10-04
:::

**Las cuentas.** Buscar el mínimo entre $n$, $n - 1$, …, 1 elementos hace
$(n-1) + (n-2) + \cdots + 0 = \frac{n(n-1)}{2}$ comparaciones con cualquier orden. Quitarlo depende de
dónde está: con la lista ya ordenada, el mínimo es siempre el primero, y `sin-primero` hace una
comparación por paso, $n$ en total; con la lista al revés, es siempre el último, y hace
$n + (n-1) + \cdots + 1 = \frac{n(n+1)}{2}$. Las pruebas comparan con esas fórmulas:
$\frac{n(n-1)}{2} + n = \frac{n(n+1)}{2}$ con la lista ordenada, y
$\frac{n(n-1)}{2} + \frac{n(n+1)}{2} = n^2$ al revés.

**Selección frente a inserción.** Es la comparación que dejó pendiente la solución del ejercicio
3-6-24. `comparaciones-de-ordenada-por-insercion`, de la sección 3.10, cuenta los `<=` de la inserción:

| Elementos | inserción, ordenada | inserción, al revés | selección, ordenada | selección, al revés |
|---|---|---|---|---|
| 8 | 7 | 28 | 36 | 64 |
| 16 | 15 | 120 | 136 | 256 |
| 32 | 31 | 496 | 528 | 1 024 |

La inserción depende mucho del orden: con la lista ya ordenada es lineal, y con la lista al revés,
cuadrática. La selección busca el mínimo de **todo** lo que queda en cada paso, y esa búsqueda cuesta
lo mismo con cualquier orden: $\frac{n(n-1)}{2}$ comparaciones, siempre cuadrático. Lo único que cambia
con el orden es `sin-primero`, que suma entre $n$ y $\frac{n(n+1)}{2}$. Con la lista mezclada
`(5 2 7 1 8 3 6 4)` de la sección, la inserción hace 18 comparaciones y la selección, 49. La selección
nunca aprovecha que la lista venga casi ordenada.

**El espacio.** El espacio de un proceso es lo que queda pendiente a la vez. `minimo`, tal como está,
deja un `min` pendiente por elemento: espacio lineal. `sin-primero` deja un `cons` pendiente por cada
elemento anterior al que quita: lineal en el peor caso. `ordenada-por-seleccion` deja un `cons` por
cada mínimo ya elegido, y mientras busca el próximo mínimo, `minimo` agrega los suyos sobre lo que
falta: entre los dos, a lo sumo $n$. Lineal en espacio y cuadrático en tiempo.

**Otras soluciones.** Con un acumulador, el menor hasta ahora, `minimo` hace los mismos $n - 1$ `min`
y no deja ninguno pendiente: espacio constante. Su cuenta, `comparaciones-de-minimo-desde`, tiene los
casos de `minimo-desde`.

::: solucion 3-10-04 minimo-de-cola
:::

**Referencias.** La actividad de las cartas de la sección 3.10 cuenta la selección tocando cartas; el
ejercicio 3-10-35 ordena el histograma de 3-9-30 por selección.

## Ejercicio 3-10-05 — El árbol de C(4, 2) {#ejercicio-3-10-05}

**Ejemplos primero.** `(elemento-de-pascal 2 1)` llama a `(elemento-de-pascal 1 0)` y a
`(elemento-de-pascal 1 1)`, dos bordes: su árbol es `(1 1)`, y son tres llamadas. `(elemento-de-pascal
3 1)` llama a un borde, `(2 0)`, y a `(2 1)`: su árbol es `(1 (1 1))`. El de $\binom{4}{2}$:

```dot
digraph {
  node [shape=box, fontsize=11]
  e42 [label="(elemento-de-pascal 4 2)"]
  e31 [label="(elemento-de-pascal 3 1)"]
  e32 [label="(elemento-de-pascal 3 2)"]
  e20 [label="(elemento-de-pascal 2 0)"]
  e21a [label="(elemento-de-pascal 2 1)"]
  e21b [label="(elemento-de-pascal 2 1)"]
  e22 [label="(elemento-de-pascal 2 2)"]
  e10a [label="(elemento-de-pascal 1 0)"]
  e11a [label="(elemento-de-pascal 1 1)"]
  e10b [label="(elemento-de-pascal 1 0)"]
  e11b [label="(elemento-de-pascal 1 1)"]
  e42 -> e31
  e42 -> e32
  e31 -> e20
  e31 -> e21a
  e32 -> e21b
  e32 -> e22
  e21a -> e10a
  e21a -> e11a
  e21b -> e10b
  e21b -> e11b
}
```

Son once llamadas y seis hojas, y `(elemento-de-pascal 2 1)` se calcula dos veces. Como lista anidada,
`((1 (1 1)) ((1 1) 1))`.

**Los mismos casos.** `arbol-de-elemento` es `elemento-de-pascal` con otra combinación: donde la
función suma los valores de sus dos llamadas, el árbol arma la lista de sus dos árboles; donde la
función devuelve 1, el árbol también. La cuenta de llamadas sigue la misma forma que
`llamadas-de-fibonacci` de la sección 3.10: un borde es una llamada, y las demás son una más las de sus
dos subproblemas.

::: solucion 3-10-05
:::

**El doble de las hojas, menos 1.** Cada hoja es un 1 del borde, y el elemento es la suma de sus
hojas: el árbol de $\binom{n}{k}$ tiene $\binom{n}{k}$ hojas. Cada llamada que no es una hoja tiene dos
hijos, y en un árbol así hay una llamada interior menos que hojas: en total, $2\binom{n}{k} - 1$
llamadas. Con $\binom{4}{2} = 6$, once; con el centro de la fila 16, $\binom{16}{8} = 12\,870$, 25 739
llamadas. Las llamadas interiores son las sumas, $\binom{n}{k} - 1$, que cuenta
`sumas-de-elemento-de-pascal` en la sección 3.10.

**El orden depende de la columna.** Con $k = 1$, el árbol es una cadena con una hoja colgando de cada
nivel: $\binom{n}{1} = n$ hojas, lineal. Con $k = 2$, $\binom{n}{2} = \frac{n(n-1)}{2}$, cuadrático.
Con $k$ en el centro de la fila, el elemento crece casi como $2^n$, porque la fila $n$ suma $2^n$ y el
centro es su elemento más grande: exponencial. La versión por filas de la sección, `fila-de-pascal`,
hace $\frac{n(n-1)}{2}$ sumas para cualquier columna.

**Referencias.** La sección 3.10 compara la recursión doble con la versión por filas, y el ejercicio
3-6-33 arma las filas.

## Ejercicio 3-10-06 — Potencia por pensamiento ilusorio {#ejercicio-3-10-06}

**El pensamiento ilusorio.** Para escribir una recursión se supone resuelto un problema más chico y se
piensa solo en el último paso: si ya se tiene $b^{n-1}$, $b^n$ es una multiplicación más. Es el «salto
de fe» de *Simply Scheme*, y el «pensar en una capa» de la sección 3.4. `potencia-por-mitades`
supone resuelta otra cosa, $b^{n/2}$, y como $b^n = b^{n/2} \cdot b^{n/2}$ con $n$ par, la escribe tal
cual. Con $n$ impar la mitad no es entera, y se vuelve al paso de `potencia`.

**Ejemplos primero.** $2^{10} = 2^5 \cdot 2^5$, y $2^5 = 2 \cdot 2^4$. Los valores salen bien: la
confianza alcanza para que la función sea **correcta**. Lo que no dice es cuánto cuesta.

::: solucion 3-10-06
:::

**La cuenta, por sustitución.** La cuenta tiene los tres casos de la función: 0 con el exponente 0;
con $n$ impar, una multiplicación más las de $n - 1$; con $n$ par, una multiplicación más las de las
**dos** llamadas, que son iguales:

$$M(0) = 0 \qquad M(2m) = 1 + 2M(m) \qquad M(2m+1) = 1 + M(2m)$$

Sustituyendo: $M(1) = 1$, $M(2) = 1 + 2 \cdot 1 = 3$, $M(4) = 1 + 2 \cdot 3 = 7$, $M(8) = 15$. Con un
exponente que es potencia de 2, $M(n) = 2n - 1$: **más** multiplicaciones que las $n$ de `potencia`. El
árbol de llamadas de $b^4$ lo muestra:

```dot
digraph {
  node [shape=box, fontsize=11]
  p4 [label="(potencia-por-mitades b 4)"]
  p2a [label="(potencia-por-mitades b 2)"]
  p2b [label="(potencia-por-mitades b 2)"]
  p1a [label="(potencia-por-mitades b 1)"]
  p1b [label="(potencia-por-mitades b 1)"]
  p1c [label="(potencia-por-mitades b 1)"]
  p1d [label="(potencia-por-mitades b 1)"]
  p0a [label="(potencia-por-mitades b 0)"]
  p0b [label="(potencia-por-mitades b 0)"]
  p0c [label="(potencia-por-mitades b 0)"]
  p0d [label="(potencia-por-mitades b 0)"]
  p4 -> p2a
  p4 -> p2b
  p2a -> p1a
  p2a -> p1b
  p2b -> p1c
  p2b -> p1d
  p1a -> p0a
  p1b -> p0b
  p1c -> p0c
  p1d -> p0d
}
```

Cada llamada que no es el caso base hace una multiplicación: siete. Partir el exponente por la mitad
achica el árbol en altura, pero cada nivel tiene el doble de llamadas, y las dos mitades se calculan
por separado, de principio a fin. Con cualquier exponente, la cuenta da $n$ más la mayor potencia de 2
que no supera a $n$, menos 1: entre $n$ y $2n - 1$, lineal.

**Lo que falta: calcular la mitad una vez.** `potencia-rapida` de la sección 3.10 supone resuelto lo
mismo, $b^{n/2}$, pero llama una sola vez y eleva el resultado al cuadrado con `cuadrado`. Así el árbol
es una cadena, y las multiplicaciones son unas $2\log_2 n$. La diferencia entre las dos está en una
sola línea: el mismo valor, nombrado una vez (con `cuadrado` o con un `let`) en lugar de calculado dos
veces.

| Exponente | `potencia` | `potencia-por-mitades` | `potencia-rapida` |
|---|---|---|---|
| 16 | 16 | 31 | 5 |
| 100 | 100 | 163 | 9 |
| 1 000 | 1 000 | 1 511 | 15 |

**El espacio.** Las dos llamadas de `potencia-por-mitades` se hacen una después de la otra: mientras se
calcula la primera mitad, la segunda todavía no empezó. Lo pendiente a la vez es un camino del árbol, y
cada camino parte el exponente por la mitad al menos cada dos llamadas: logarítmico. El tiempo de una
recursión en árbol es el tamaño del árbol; el espacio, su altura.

**Otras soluciones.** La cuenta también puede viajar con el valor: `potencia-por-mitades-contada`
devuelve el par `(valor . multiplicaciones)`, como la `mezcla-contada` que propone la sección 3.10, y
suma las cuentas de las dos mitades.

::: solucion 3-10-06 contada
:::

**Referencias.** El ejercicio 3-10-09 vuelve sobre un valor calculado dos veces por no nombrarlo.

## Ejercicio 3-10-07 — Un cons que sabe su largo {#ejercicio-3-10-07}

**Ejemplos primero.** `(desde-lista '(a b c))` es el par `(3 . (a b c))`, que Scheme escribe
`(3 a b c)`. Anteponer `z` da `(4 z a b c)`; su `resto`, otra vez `(3 a b c)`. La vacía es
`(0 . ())`, que se escribe `(0)`.

**Cada operación mantiene la cuenta.** El largo guardado tiene que ser siempre el verdadero, y cada
operación que arma una lista con largo es responsable de eso: `antepuesto` suma 1, `resto` resta 1, y
la vacía empieza en 0. Las que solo leen, `largo-de`, `vacia?` y `primero`, confían en la cuenta:
`vacia?` pregunta si el largo es 0, sin mirar la lista. `desde-lista` arma la lista con largo con la
plantilla de siempre, usando `vacia-con-largo` y `antepuesto` en lugar de `'()` y `cons`.

::: solucion 3-10-07
:::

**Lo que cuesta cada una.** `largo-de` es un `car`: constante, cuando `largo` es lineal. `antepuesto`
hace una suma y dos `cons`, uno para el elemento y otro para el par del largo; `resto` hace una resta y
un `cons`, y comparte la lista común, sin copiarla. Todas son constantes, salvo `desde-lista`, que hace
un `antepuesto` por elemento.

**¿Conviene encarecer cada `cons`?** Cada `antepuesto` cuesta el doble de pares que un `cons`, más una
suma, y `resto`, que con una lista común es un `cdr` sin armar nada, ahora arma un par. Se paga en
**todas** las operaciones, aunque nunca se pregunte el largo. Conviene cuando el programa pregunta el
largo muchas veces sobre listas largas, por ejemplo, para elegir la mitad de una lista una y otra vez;
si casi nunca lo pregunta, es un costo sin beneficio. Por eso las listas de Scheme no guardan el largo,
y `length` las recorre. Un costo constante más en cada paso no cambia el orden de ningún proceso: lo
que cambia es la constante.

**Otras soluciones.** `desde-lista` también se puede escribir con `length`: un recorrido para contar y
un solo par, que comparte la lista común entera en lugar de copiarla.

::: solucion 3-10-07 con-length
:::

**Lo que Verificar no ve.** Las pruebas miran valores: una `largo-de` que recorra la lista con
`length` las pasa, y también una `vacia?` que pregunte `(null? (cdr l))`. Que no recorra se revisa
leyendo el código.

**Referencias.** La sección 4.1 arma registros con constructor y selectores, como este par; la cuenta
guardada es un primer ejemplo de una representación elegida por su costo.

## Ejercicio 3-10-08 — Contar cdr {#ejercicio-3-10-08}

**Ejemplos primero.** `(largo '(a b c))` hace tres `cdr`, uno por elemento. `(ultimo-con-largo
'(a b c))` pregunta el largo de `(a b c)`, 3 `cdr`; como no es 1, pasa al resto con otro `cdr`;
pregunta el largo de `(b c)`, 2; pasa al resto, 1; pregunta el largo de `(c)`, 1, y como es 1, devuelve
`c`. En total, $3 + 1 + 2 + 1 + 1 = 8$.

**Las cuentas, con los casos de cada función.** `cdr-de-largo` es `largo` misma: 0 con la vacía, y 1
más los del resto. `cdr-de-ultimo-con-largo` tiene los dos casos de `ultimo-con-largo`. En el último,
solo pregunta el largo: sus `cdr` son los de `largo`. En el otro, pregunta el largo, da un `cdr` para
pasar al resto, y sigue: los de `largo`, más 1, más los del resto. `cdr-de-suma-con-largo` es igual,
con el caso base en la lista vacía.

**La versión intermedia que falla.** Si la cuenta solo suma 1 por cada paso, como si preguntar el largo
fuera gratis, `cdr-de-ultimo-con-largo` de `(a b c)` da 2, y crece como $n$. Las pruebas con 10 y con
50 elementos lo descubren: preguntar el largo cuesta un recorrido entero.

::: solucion 3-10-08
:::

**Las fórmulas.** En `ultimo-con-largo`, las preguntas recorren listas de $n$, $n - 1$, …, 1
elementos, y entre una y otra hay $n - 1$ pasos al resto:

$$C(n) = \frac{n(n+1)}{2} + n - 1$$

En `suma-con-largo`, las preguntas recorren $n$, $n - 1$, …, 1, 0 elementos, y hay $n$ pasos al resto:
$\frac{n(n+1)}{2} + n = \frac{n(n+3)}{2}$. Las dos son cuadráticas. `ultimo` pregunta
`(null? (cdr l))`, que ya es un `cdr`, y da otro para pasar al resto: dos por paso y uno en el último,
$2n - 1$, lineal.

| Elementos | `largo` | `ultimo-con-largo` | `suma-con-largo` | `ultimo` |
|---|---|---|---|---|
| 10 | 10 | 64 | 65 | 19 |
| 100 | 100 | 5 149 | 5 150 | 199 |
| 1 000 | 1 000 | 501 499 | 501 500 | 1 999 |

**Más barato.** Preguntar el largo para saber si queda un elemento, o ninguno, es recorrer toda la
lista para responder algo que se ve en el primer par. `(= (largo l) 0)` es `(null? l)`, y en una lista
no vacía, `(= (largo l) 1)` es `(null? (cdr l))`. Con esas preguntas, `suma-con-largo` pasa a ser la
`suma` de siempre, que hace $n$ `cdr`, y `ultimo-con-largo`, `ultimo`. Es la misma suma
$1 + 2 + \cdots + n$ de la reversa ingenua: un recorrido entero repetido en cada paso.

**Otras soluciones.** Las cuentas también pueden distinguir sus casos con `null?`: la pregunta de la
cuenta no tiene que costar lo que la de la función, mientras elija el mismo caso. Así la cuenta no
repite el trabajo que mide, como `cons-de-reversa` en la sección 3.10.

::: solucion 3-10-08 casos-con-null
:::

**Referencias.** La sección 3.10 cuenta los `cons` de la reversa ingenua, con la misma suma. El
ejercicio 3-10-07 guarda el largo para que preguntarlo cueste un paso.

## Ejercicio 3-10-09 — El mínimo sin nombrar la llamada {#ejercicio-3-10-09}

**Ejemplos primero.** `(minimo '(3 2 1))` llama a `minimo` con `(3 2 1)`, con `(2 1)` y con `(1)`:
tres llamadas. `minimo-sin-let` con `(2 1)` calcula el mínimo de `(1)` para compararlo con 2; como 2
no es menor que 1, lo calcula otra vez para devolverlo: tres llamadas. Con `(3 2 1)` pasa lo mismo un
nivel más arriba: calcula el mínimo de `(2 1)` para comparar, tres llamadas, y otra vez para devolverlo,
tres más. En total, $1 + 3 + 3 = 7$.

**A mano, la versión con `let`.** La evaluación de `(minimo '(3 2 1))` muestra que cada llamada se hace
una sola vez:

```scheme sin-ejecutar
(minimo '(3 2 1))
= (let ((minimo-del-resto (minimo '(2 1)))) ...)
= (let ((minimo-del-resto (let ((minimo-del-resto (minimo '(1)))) ...))) ...)
= (let ((minimo-del-resto (let ((minimo-del-resto 1)) (if (< 2 1) 2 1)))) ...)
= (let ((minimo-del-resto 1)) (if (< 3 1) 3 1))
= 1
```

El `let` calcula el valor de `(minimo '(2 1))` antes del cuerpo, y el cuerpo usa el nombre dos veces
sin volver a llamar. Una llamada por elemento: con $n$ elementos, $n$ llamadas.

**Los casos de cada cuenta.** Una cuenta tiene los casos de la función que mide.

- `llamadas-de-minimo`: con un elemento, una llamada; si no, una más las del resto.
- `llamadas-de-minimo-sin-let`: con un elemento, una. Si el primero es menor que el mínimo del resto,
  la función hizo **una** llamada sobre el resto, en la comparación, y devuelve el `car`: una más las
  del resto. Si no, hizo **dos**: la de la comparación y la que devuelve. Las dos son la misma llamada
  con el mismo argumento, y cuestan lo mismo.

**Una versión intermedia que falla.** Si la cuenta sigue la forma de `minimo`, y no la de
`minimo-sin-let`, suma una sola vez las llamadas del resto:

```scheme
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))

(define (llamadas-de-minimo-sin-let l)
  (cond ((null? (cdr l)) 1)
        ((< (car l) (minimo (cdr l))) (+ 1 (llamadas-de-minimo-sin-let (cdr l))))
        (else (+ 1 (llamadas-de-minimo-sin-let (cdr l))))))

(llamadas-de-minimo-sin-let '(3 2 1))
```

Da 3, y la función hace 7 llamadas. Cuando llega a la tercera rama, `minimo-sin-let` hace dos llamadas
sobre el resto, la de la comparación y la que devuelve, y la cuenta tiene que sumar las dos.

**Para elegir la rama, el mínimo del resto.** La cuenta pregunta lo mismo que la función: si el `car`
es menor que el mínimo del resto. Ese mínimo lo puede dar `minimo-sin-let`, pero también `minimo`, que
da el mismo valor sin repetir llamadas. Y en la tercera rama, en lugar de contar dos veces lo mismo, se
cuenta una vez y se multiplica por 2:

::: solucion 3-10-09
:::

**La recurrencia.** Con la lista de mayor a menor, ningún elemento es menor que el mínimo del resto, y
todas las llamadas toman la tercera rama. Si $L(n)$ es la cantidad de llamadas con $n$ elementos,
$L(1) = 1$ y $L(n) = 1 + 2L(n-1)$. Desplegada: 1, 3, 7, 15, 31…, uno menos que las potencias de 2:

$$L(n) = 2^n - 1$$

Con veinte elementos, más de un millón de llamadas; con treinta, más de mil millones. Con la lista de
menor a mayor, cada elemento es menor que el mínimo del resto, siempre se toma la segunda rama, y
$L(n) = 1 + L(n-1)$: $n$ llamadas, como `minimo`. Una lista mezclada queda en el medio: cada elemento
que no es menor que todos los que siguen duplica las llamadas del resto.

**Las filas de la tabla.** `minimo` es lineal con cualquier lista. `minimo-sin-let` es lineal en el
mejor caso y exponencial en el peor, y los elementos iguales caen en el peor: `(< 4 4)` es falso. El
`let` no cambia el valor, solo cuántas veces se calcula: es la evaluación aplicativa de la sección 2.2,
que liga el nombre al valor ya calculado.

**Lo que cuesta la cuenta.** La solución llama a `minimo` en cada paso, que recorre todo el resto:
$n + (n - 1) + \cdots + 1$ pasos, del orden de $n^2$. Es mucho menos que los $2^n$ que cuenta, y por
eso la cuenta de una lista de treinta elementos termina enseguida, aunque la función haría más de mil
millones de llamadas.

**Otras soluciones.** La cuenta puede copiar la forma de `minimo-sin-let` tal cual, con las dos
llamadas sobre el resto y `minimo-sin-let` en la comparación. Da los mismos números, pero hace al menos
tantas llamadas como la función que mide: con veinte elementos de mayor a menor, tarda más que ella.
Por eso las pruebas no pasan de doce elementos.

::: solucion 3-10-09 con-dos-llamadas
:::

La otra manera devuelve el valor y la cuenta juntos, en un par, como `maximo-doble-contado` del ejemplo
`1-8-maximo-con-let`. El par del resto se calcula una vez, con `let`, y se usa para las dos cosas:
para comparar y para sumar. Así la cuenta hace una pasada, $n$ pasos.

::: solucion 3-10-09 con-el-par
:::

**La cuenta del ejercicio 2-3-03.** La solución del ejercicio
[2-3-03](../capitulo-02-funciones-y-transparencia-referencial/soluciones-2-3.md#ejercicio-2-3-03)
dejó una conjetura: la función misteriosa, que escribe dos veces la llamada sobre el resto, duplica sus
llamadas con cada elemento. La cuenta se escribe con la misma técnica: los mismos casos que `misterio`,
la versión con `let` (la profundidad de la lista) para elegir la rama, y el doble de lo que se calcula
dos veces. En la tercera rama se repite la llamada sobre el resto; en la cuarta, la del primero.

```scheme
(define (misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (misterio (cdr l)))
        ((> (misterio (cdr l)) (+ 1 (misterio (car l))))
         (misterio (cdr l)))
        (else (+ 1 (misterio (car l))))))

(define (profundidad l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (profundidad (cdr l)))
        (else (let ((resto (profundidad (cdr l)))
                    (primero (+ 1 (profundidad (car l)))))
                (if (> resto primero) resto primero)))))

(define (llamadas-de-misterio l)
  (cond ((null? l) 1)
        ((not (pair? (car l))) (+ 1 (llamadas-de-misterio (cdr l))))
        ((> (profundidad (cdr l)) (+ 1 (profundidad (car l))))
         (+ 1 (* 2 (llamadas-de-misterio (cdr l))) (llamadas-de-misterio (car l))))
        (else (+ 1 (llamadas-de-misterio (cdr l)) (* 2 (llamadas-de-misterio (car l)))))))

(define (pares-antes-de-uno-hondo k)
  (if (= k 0)
      '(((mar)))
      (cons '(sol) (pares-antes-de-uno-hondo (- k 1)))))

(list (misterio (pares-antes-de-uno-hondo 3))
      (map (lambda (k) (llamadas-de-misterio (pares-antes-de-uno-hondo k)))
           '(0 1 2 3 10 20)))
```

`(pares-antes-de-uno-hondo 3)` es `((sol) (sol) (sol) ((mar)))`: cada `(sol)` tiene delante un resto
más profundo que él, así que `misterio` calcula ese resto dos veces. La lista vale
`(3 (14 31 65 133 17405 17825789))`: cada `(sol)` más duplica las llamadas y suma 3, porque
$L(k) = 2L(k-1) + 3$, con $L(0) = 14$. La forma cerrada es $L(k) = 17 \cdot 2^k - 3$: con veinte
`(sol)`, casi dieciocho millones de llamadas, que `misterio` no termina en los cinco segundos del
navegador. La versión con `let` hace cada llamada una vez: con veinte `(sol)`, 66 llamadas, tres por
cada `(sol)` y seis para el final.

**Referencias.** El ejemplo `1-8-maximo-con-let` contaba lo mismo para el máximo, con el par
`(valor . llamadas)`. La sección 3.10 escribe las cuentas como funciones gemelas; `llamadas-de-fibonacci`
es otra recursión con dos llamadas, pero sobre argumentos distintos.

## Ejercicio 3-10-10 — Factoriales recalculados {#ejercicio-3-10-10}

**Ejemplos primero.** `(factorial 4)` multiplica 4 · 3 · 2 · 1 · 1: cuatro multiplicaciones, una por
cada llamada que no es el caso base. `(factoriales 4)` calcula 0!, 1!, 2!, 3! y 4!, cada uno desde
cero: $0 + 1 + 2 + 3 + 4 = 10$ multiplicaciones. `(factoriales-con-el-anterior 4)` arranca con
$0! = 1$ y pasa de cada factorial al siguiente con una multiplicación: 1 · 1, 1 · 2, 2 · 3, 6 · 4 y,
en la última llamada, 24 · 5, que calcula 5! aunque la lista termina en 4!. Cinco multiplicaciones.

**Qué se cuenta.** Solo las multiplicaciones: las sumas `(+ k 1)` y las comparaciones `(> k n)` también
son pasos, pero hay una de cada una por llamada, y no cambian cómo crece la cuenta.

**Las cuentas, gemelas de las funciones.**

- `multiplicaciones-de-factorial` tiene los casos de `factorial`: 0 en el caso base, 1 más la cuenta de
  $n - 1$ en los demás.
- `multiplicaciones-de-factoriales-desde` tiene los casos de `factoriales-desde`: donde la función
  devuelve `'()`, 0; donde hace `(cons (factorial k) …)`, lo que cuesta `(factorial k)` más lo que
  cuesta el resto. El `cons` no multiplica.
- `multiplicaciones-de-factoriales-con-el-anterior-desde` suma 1 en cada llamada que no es el caso
  base, la de `(* f (+ k 1))`. La cuenta no depende del valor de `f`, así que no lo recibe, como
  `cons-de-reversa` no da vuelta el resto.

**Una versión intermedia que falla.** Si la cuenta de la segunda solución se detiene en la última
multiplicación que **se usa**, la que da $n!$:

```scheme
(define (multiplicaciones-de-factoriales-con-el-anterior-desde k n)
  (if (>= k n)
      0
      (+ 1 (multiplicaciones-de-factoriales-con-el-anterior-desde (+ k 1) n))))

(multiplicaciones-de-factoriales-con-el-anterior-desde 0 4)
```

Da 4, y la función hace 5: la llamada con $k = 4$ pone 4! en la lista y todavía calcula $4! \cdot 5$
para pasárselo a la siguiente, que devuelve `'()` sin usarlo. La cuenta copia los casos de la función,
`(> k n)`, y no los de lo que la función debería hacer.

::: solucion 3-10-10
:::

**Las fórmulas.** Si $M(n)$ son las multiplicaciones de `(factoriales n)`, la lista de 0 a $n$ cuesta
lo de la lista de 0 a $n - 1$ más las $n$ del último factorial: $M(0) = 0$ y $M(n) = M(n-1) + n$. Es la
recurrencia de `reversa`, con la misma forma cerrada:

$$M(n) = 0 + 1 + \cdots + n = \frac{n(n+1)}{2}$$

La segunda solución hace $n + 1$. Con $n = 50$, 1 275 contra 51. Es la cuenta que dejó anotada la
solución del ejercicio [3-6-09](./soluciones-3-6.md#ejercicio-3-6-09): del orden de $n^2/2$ la primera
y de $n$ la segunda; el detalle de la multiplicación de más aparece al contar. Se podría evitar
preguntando si $k = n$ antes de multiplicar, pero una multiplicación de más no cambia el orden.

**La primera tabla.** Las sumas de factoriales de *Concrete Abstractions* (ejercicio 4.11) son la misma
cuenta: sumar en lugar de juntar en una lista no cambia cuántas veces se multiplica. `(* (factorial 10)
n)` hace once multiplicaciones con cualquier `n`: constante. La última fila (ejercicio 4.14) calcula
$n! + (n!)^n$ multiplicando $n$ veces por `(factorial n)`, que se calcula de nuevo cada vez: $n$
factores de $n$ multiplicaciones cada uno, más una para juntarlos, son $n(n+1)$, y $n$ más del
primer sumando. Cuadrático. Calculando el factorial una vez, con `let`, sería lineal.

**La segunda tabla.** `suma-de-valores` hace $n$ llamadas a sí misma, cada una con una suma y una
llamada a `f`. Sus pasos son $n$ más los de todas las llamadas a `f`:

- si `f` cuesta siempre lo mismo, $c$ pasos, el total es $n + cn$: lineal;
- si `(f k)` cuesta $k$ pasos, el total es $n + (1 + 2 + \cdots + n)$: cuadrático, como `factoriales`;
- si `(f k)` es logarítmica, la suma $\log 1 + \cdots + \log n$ es del orden de $n \log n$, y el
  total también: ni logarítmico ni lineal, entre los dos;
- si `(f k)` cuesta $2^k$, la suma $2 + 4 + \cdots + 2^n = 2^{n+1} - 2$ es menos del doble del último
  término: exponencial.

Lo que vale siempre: ningún procedimiento que se llama $n$ veces puede ser menos que lineal.

**Otras soluciones.** Las cuentas pueden seguir la recurrencia en lugar de los casos de la auxiliar:
la de `factoriales` suma la cuenta de $n - 1$ y la de `(factorial n)`, y la otra empieza en 1 y suma
uno por cada $n$. Dan lo mismo, pero ya no son gemelas de las funciones: para escribirlas hay que haber
razonado la recurrencia, que es justo lo que la cuenta gemela permite comprobar.

::: solucion 3-10-10 por-la-recurrencia
:::

**Referencias.** El ejercicio 2-6-11 contaba las multiplicaciones del factorial; el factorial iterativo
de la sección 3.7 hace las mismas $n$, con espacio constante. La lista de Fibonacci del ejercicio 3-6-10
lleva los dos anteriores por la misma razón que `factoriales-con-el-anterior` lleva uno.

## Ejercicio 3-10-11 — Dos a la n {#ejercicio-3-10-11}

**Ejemplos primero.** `(potencia-de-dos-en-arbol 2)` llama dos veces a `(potencia-de-dos-en-arbol 1)`,
y cada una de ellas llama dos veces a `(potencia-de-dos-en-arbol 0)`: $1 + 2 + 4 = 7$ llamadas. Con
$n = 3$, el árbol tiene un nivel más, con ocho hojas: $1 + 2 + 4 + 8 = 15$. `(potencia-de-dos 3)` hace
cuatro llamadas, con 3, 2, 1 y 0; `(potencia-de-dos-rapida 10)`, seis, con 10, 5, 4, 2, 1 y 0.

**La cuenta.** La gemela de `potencia-de-dos-en-arbol` tiene sus dos casos: con $n = 0$, una llamada;
si no, la llamada más las de las dos llamadas sobre $n - 1$. Las dos tienen el mismo argumento y cuestan
lo mismo, así que se cuenta una y se multiplica por 2:

$$L(0) = 1 \qquad L(n) = 1 + 2L(n-1)$$

Desplegada, $L(n) = 1 + 2 + 4 + \cdots + 2^n$, la suma de los niveles del árbol, que es
$2^{n+1} - 1$: el doble del último nivel, menos uno. Es la recurrencia de `minimo-sin-let` del
ejercicio 3-10-09 en su peor caso.

**Una versión intermedia que falla.** El primer intento de la versión con una sola llamada suele
nombrar la llamada, pero dejar la otra escrita:

```scheme
(define (potencia-de-dos-con-let n)
  (if (= n 0)
      1
      (let ((anterior (potencia-de-dos-con-let (- n 1))))
        (+ anterior (potencia-de-dos-con-let (- n 1))))))

(potencia-de-dos-con-let 10)
```

Da 1024, el valor correcto, pero sigue haciendo dos llamadas por nivel: el `let` nombró la primera y
la segunda sigue ahí. El nombre tiene que reemplazar **las dos** apariciones.

::: solucion 3-10-11
:::

**La tabla.** Las llamadas de `potencia-de-dos` son $n + 1$: lineal. Las de la versión en árbol,
$2^{n+1} - 1$: exponencial. Las de `potencia-de-dos-rapida` crecen como $\log_2 n$, como las
multiplicaciones de `potencia-rapida` del texto. La versión con `let` hace las mismas $n + 1$ llamadas
que `potencia-de-dos`: suma en lugar de multiplicar, y eso no cambia nada. La última fila es una
trampa: el **valor** $2^n$ crece exponencialmente, pero calcularlo es lineal, o logarítmico. El
tamaño del resultado y el trabajo para obtenerlo son cosas distintas.

**Lo que Verificar no ve.** Las pruebas comparan valores. La versión intermedia, con dos llamadas,
da los mismos valores que la buena y pasa las pruebas, porque no pasan de $n = 16$, unas cien mil
llamadas. Con $n = 40$ se notaría: más de dos billones de llamadas, que el navegador corta a los cinco
segundos. Que haya una sola llamada lo comprueba quien lo resuelve.

**Otras soluciones.** La cuenta puede tener la forma exacta de la función, con dos llamadas: da los
mismos números, pero tarda lo mismo que la función que cuenta. Y la versión con una sola llamada no
necesita `let`: los argumentos de una aplicación se calculan una vez cada uno, así que pasar el
resultado de $n - 1$ a un `doble` lo calcula una vez, y dentro de `doble` ya es un valor con nombre.

::: solucion 3-10-11 gemela-con-dos-llamadas
:::

**Referencias.** El ejercicio 2-3-03 sacaba con `let` una llamada repetida; el 3-10-09 contaba lo que
costaba no hacerlo. `potencia-rapida`, en el texto, es la versión logarítmica de cualquier base.

## Ejercicio 3-10-12 — Sumar un intervalo por mitades {#ejercicio-3-10-12}

**Ejemplos primero.** De 1 a 5: se parte en 1 a 3 y 4 a 5; 1 a 3, en 1 a 2 y 3; 1 a 2, en 1 y 2;
4 a 5, en 4 y 5. El árbol de llamadas:

```dot
digraph {
  node [shape=box, fontsize=11]
  i15 [label="1 a 5"]
  i13 [label="1 a 3"]
  i45 [label="4 a 5"]
  i12 [label="1 a 2"]
  i33 [label="3"]
  i44 [label="4"]
  i55 [label="5"]
  i11 [label="1"]
  i22 [label="2"]
  i15 -> i13
  i15 -> i45
  i13 -> i12
  i13 -> i33
  i12 -> i11
  i12 -> i22
  i45 -> i44
  i45 -> i55
}
```

Cada intervalo partido hace una suma, la que junta sus dos mitades: cuatro sumas, una menos que los
cinco números. `suma-de-intervalo` hace cinco: $1 + (2 + (3 + (4 + (5 + 0))))$.

**Los casos.** Un intervalo vacío, con `a` mayor que `b`, suma 0. Uno de un solo número, ese número.
Uno de dos o más números se parte en dos intervalos no vacíos, cada uno más corto: la recursión
termina.

**Dónde partir.** El último número de la primera mitad es `a` más la mitad de `b - a`. Como `b - a` no
es negativo, `quotient` redondea hacia abajo, y el medio queda entre `a` y `b - 1`: las dos mitades,
de `a` al medio y del siguiente a `b`, tienen al menos un número.

**Una versión intermedia que falla.** El medio parece más fácil como la mitad de `a + b`:

```scheme
(define (suma-por-mitades a b)
  (cond ((> a b) 0)
        ((= a b) a)
        (else (+ (suma-por-mitades a (quotient (+ a b) 2))
                 (suma-por-mitades (+ (quotient (+ a b) 2) 1) b)))))

(suma-por-mitades -3 -2)
```

Con naturales funciona, pero con negativos `quotient` redondea hacia el cero: `(quotient -5 2)` es −2, y la
primera mitad del intervalo de −3 a −2 es otra vez el de −3 a −2. La llamada se repite con los mismos
argumentos y no termina: ejecutar el bloque y apretar **Detener**. Con `a + (b - a)/2` el redondeo siempre es hacia `a`.

**La cuenta.** Los mismos casos que `suma-por-mitades`: los dos casos base no suman nada, y un
intervalo partido hace una suma más las de sus dos mitades.

::: solucion 3-10-12
:::

**Cuántas sumas.** Si $S(n)$ es la cantidad de sumas con $n$ números, $S(1) = 0$ y, para $n \ge 2$,
$S(n) = 1 + S(k) + S(n - k)$, con $k$ la mitad. Por inducción, $S(n) = n - 1$: si cada mitad cumple la
fórmula, $1 + (k - 1) + (n - k - 1) = n - 1$. No depende de cómo se parta. Hay otra manera de verlo:
cada suma junta dos resultados en uno, así que para juntar $n$ números en uno hacen falta $n - 1$
sumas, se hagan en el orden que se hagan.

**Por qué no ahorra.** Partir por la mitad ahorra cuando una de las mitades se **descarta**, como al
adivinar un número (3-7-42) o en la potencia rápida, donde las dos mitades son iguales y se calculan
una vez. Aquí las dos mitades son distintas, y hay que sumarlas las dos: el trabajo es el mismo, lineal,
solo que repartido en un árbol. `suma-de-intervalo` hace una suma más, la del `0` del final.

**Lo que sí cambia: el espacio.** Mientras `suma-de-intervalo` suma el último número, quedan esperando
las sumas de todos los anteriores: $n - 1$ pendientes. `suma-por-mitades` solo tiene pendientes las
sumas del camino de la llamada en curso, una por nivel del árbol, y el árbol tiene unos $\log_2 n$
niveles. Es la quinta fila de la tabla. Y la fórmula de Gauss del ejercicio 3-10-03 hace un número fijo
de operaciones: constante.

**Otras soluciones.** La suma y su cuenta en un par `(suma . sumas)`: cada llamada pide los pares de
sus mitades, una vez cada uno, y devuelve las dos cosas juntas. El medio se nombra con `let`, y los dos
pares con otro.

::: solucion 3-10-12 con-el-par
:::

**Referencias.** `ordenada-por-mezcla`, de la sección 3.6, también parte en dos y trabaja con las dos
mitades: por eso es $n \log n$ y no logarítmica. Lo que la hace mejor que la inserción no es partir,
sino que mezclar dos listas ordenadas es lineal.

## Ejercicio 3-10-13 — La moneda falsa {#ejercicio-3-10-13}

**Ejemplos primero.** Con 8 monedas: 4 contra 4, la falsa está en el lado liviano; 2 contra 2; 1
contra 1. Tres pesadas, y queda una moneda, la falsa. Con 7: se aparta una y se pesan 3 contra 3. Si
pesan igual, la apartada es la falsa, en una pesada; si no, quedan 3, y otra vez se aparta una y se
pesa 1 contra 1. En el peor caso, dos pesadas, las mismas que con 6.

**Los casos.** Son los del enunciado, y cada uno es un caso de la función:

- con una moneda, 0 pesadas;
- con una cantidad par, una pesada más las de la mitad;
- con una cantidad impar, en el peor caso la apartada no es la falsa, y lo que queda es la mitad de
  $n - 1$: lo mismo que con $n - 1$ monedas, que es par.

**La estrategia de los tercios.** Una pesada tiene **tres** resultados posibles: baja el platillo
izquierdo, baja el derecho o quedan iguales. La estrategia de las mitades solo aprovecha dos, salvo con
la moneda apartada. Con tres montones, dos del mismo tamaño y un tercero que no es más grande, se pesan
los dos iguales: si un platillo sube, la falsa está en ese montón; si quedan iguales, está en el
tercero. Cada pesada deja un tercio. Con $n$ monedas, los montones iguales tienen
$k = \lceil n/3 \rceil$ monedas, $n$ dividido por 3 y redondeado hacia arriba, y el tercero, $n - 2k$,
que nunca pasa
de $k$. En el peor caso, la falsa está en un montón de $k$. Con 2 monedas, $k = 1$ y el tercero queda
vacío: se pesan una contra otra.

**Una versión intermedia que falla.** La primera idea para los tercios es dividir por 3 con
`quotient`:

```scheme
(define (pesadas-por-tercios n)
  (if (= n 1)
      0
      (+ 1 (pesadas-por-tercios (quotient n 3)))))

(pesadas-por-tercios 2)
```

Con 2, `(quotient 2 3)` es 0, la llamada con 0 nunca llega a 1, y no termina: ejecutar el bloque y
apretar **Detener**. Y aunque se agregara un caso para el 0, con 4 monedas daría una pesada, y con 4
hacen falta dos: tres montones de 1, 1 y 2 dejan, en el peor caso, 2 monedas. Hay que redondear hacia
arriba, porque el peor caso es el montón más grande. `(quotient (+ n 2) 3)` es $n/3$ redondeado hacia
arriba.

::: solucion 3-10-13
:::

**Cuántas pesadas.** Con las mitades, cada pesada parte por la mitad, y con un millón de monedas hacen
falta 19: el mayor $p$ con $2^p \le n$, que es $\lfloor \log_2 n \rfloor$. Con los tercios, 13: el
menor $t$ con $3^t \ge n$, $\lceil \log_3 n \rceil$, porque $3^{12} = 531\,441$ no alcanza y
$3^{13} = 1\,594\,323$ sí. Las dos son logarítmicas: $\log_3 n = \log_2 n / \log_2 3$, y $\log_2 3$ es
una constante, algo más de 1,58. Cambiar la base del logaritmo cambia la constante, no el orden: es lo
que dice el texto de la sección sobre $\Theta$.

**Junto a las preguntas del ejercicio 3-7-42.** Adivinar un número entre 1 y un millón con preguntas
de «mayor o menor» lleva 20 preguntas, como dice la solución de
[3-7-42](./soluciones-3-7.md#ejercicio-3-7-42): cada respuesta deja la mitad del intervalo, como cada
pesada deja la mitad de las monedas. La balanza ahorra una porque con una moneda no hace falta pesar, y
en el juego hay que preguntar también por el último candidato. Las dos cuentas crecen como el
logaritmo: con el doble de monedas, o el doble de números, una pesada o una pregunta más.

**La tabla.** Pesar las monedas de a dos, una contra otra, encuentra la falsa en cuanto una pareja no
pesa igual, pero en el peor caso pesa todas las parejas: unas $n/2$ pesadas, lineal. Con un millón de
monedas, medio millón de pesadas contra 13.

**Otras soluciones.** Las dos funciones como procesos iterativos, con un acumulador de las pesadas
hechas, como `logaritmo-entero` del ejercicio 3-7-08.

::: solucion 3-10-13 con-acumulador
:::

**Referencias.** El ejercicio 3-7-08 calcula el logaritmo entero dividiendo por 2; `pertenece-ordenada?`
del ejercicio 3-2-20, en cambio, no descarta la mitad de la lista en cada paso, porque una lista solo
se recorre desde el principio: la sección 4.3 lo logra con un árbol de búsqueda.

## Ejercicio 3-10-14 — Combinaciones de premios {#ejercicio-3-10-14}

**Ejemplos primero.** Con la lista `(5 3 1 1)` (un premio de 5, uno de 3 y dos distintos de 1, que se
llamarán *a* y *b*) y 5 boletos: el de 5 solo; el de 3 con dos de 1 (*aa*, *ab* o *bb*); o cinco de 1,
que pueden ser de 0 a 5 *a*, y el resto *b*: seis maneras. En total, $1 + 3 + 6 = 10$. Con `(2 1)` y 3
boletos, dos: $2 + 1$ y $1 + 1 + 1$; $1 + 2$ es la misma que $2 + 1$.

**Dividir en dos.** Toda combinación lleva al primer premio de la lista o no lo lleva, y nunca las dos
cosas: contar las que lo llevan y las que no, y sumar, cuenta cada una exactamente una vez.

- **Las que lo llevan:** gastan su precio, y el resto del monto se gasta en premios de la lista
  **entera**, porque se lo puede volver a llevar. El monto baja.
- **Las que no lo llevan:** gastan todo el monto en el resto de la lista. La lista se acorta.

Así no se cuentan dos veces las que solo difieren en el orden: cada camino decide los premios en el
orden de la lista, primero cuántos del primero, después cuántos del segundo.

**Los casos base.** Cada llamada achica el monto o la lista, y los precios son positivos: la recursión
termina cuando el monto llega a 0, cuando se pasa a negativo o cuando la lista se vacía.

- **Monto 0:** se gastó justo, y la única manera de completar es no llevar nada más. Vale 1: la
  combinación vacía.
- **Monto negativo:** el último premio costaba más de lo que quedaba. Vale 0.
- **Lista vacía, con monto positivo:** quedan boletos y no hay premios. Vale 0.

El orden de las preguntas importa en un caso: con la lista vacía y el monto 0, se gastó justo, y la
respuesta es 1. Por eso la pregunta por el 0 va primero. El árbol de `(combinaciones '(2 1) 3)`:

```dot
digraph {
  node [shape=box, fontsize=11]
  a [label="(2 1), 3"]
  b [label="(2 1), 1"]
  c [label="(1), 3"]
  d [label="(2 1), -1 : 0"]
  e [label="(1), 1"]
  f [label="(1), 0 : 1"]
  g [label="(), 1 : 0"]
  h [label="(1), 2"]
  i [label="(), 3 : 0"]
  j [label="(1), 1"]
  k [label="(), 2 : 0"]
  l [label="(1), 0 : 1"]
  m [label="(), 1 : 0"]
  a -> b
  a -> c
  b -> d
  b -> e
  e -> f
  e -> g
  c -> h
  c -> i
  h -> j
  h -> k
  j -> l
  j -> m
}
```

A la izquierda de cada nodo se lleva el primer premio; a la derecha, no. Las hojas que valen 1 son las
dos combinaciones: la de la izquierda lleva un 2 y un 1; la de la derecha, tres 1.

**La lista de precios.** Es un recorrido de la tabla: el primer precio, repetido tantas veces como
premios distintos cuestan eso, delante de la lista del resto. Las copias las pone `con-copias`, que
cuenta hacia abajo como `intervalo` cuenta hacia arriba.

::: solucion 3-10-14
:::

**La kermés.** `premios-de-la-kermes` tiene quince premios distintos, y con 8 boletos hay 758
combinaciones. El árbol de llamadas de ese cálculo tiene 3 391 nodos: cada combinación es una hoja que
vale 1, y las demás hojas, las que valen 0, son caminos que se pasaron o se quedaron sin premios.

**El cambio en monedas.** Las monedas son premios de los que se puede llevar cualquier cantidad, y dar
un peso es gastar 100 centavos: `(combinaciones '(25 10 5 1) 100)` vale 242. Es el contador de cambio
de SICP, sección 1.2.2; con la moneda de 50 centavos, 292. La lista de monedas como argumento es la
versión del ejercicio 2.19 de SICP. El ejercicio 3-10-16 cuenta sus llamadas, y muestra que el orden
de las monedas cambia cuántas hace.

**Una recursión en árbol.** Como `fibonacci`, `combinaciones` hace dos llamadas, y el árbol crece
rápido: con monedas de 50, 25, 10, 5 y 1 para un peso, 15 499 llamadas. Y como en `fibonacci`, muchas
se repiten: «mucho cómputo, poca variedad». Hay solo unos cientos de pares (lista, monto) distintos,
porque la lista siempre es un `cdr` de la original. Recordar los resultados ya calculados es de la
Parte II.

**Otras soluciones.** Si el primer premio cuesta más que el monto, no se puede llevar, y se sigue sin
él: ninguna llamada recibe un monto negativo, y el caso base de los negativos desaparece. Hace menos
llamadas, pero hay que fijarse en que el monto 0 se pregunta antes que la lista vacía. La tabla se puede
recorrer también sin auxiliar, bajando la cantidad del primer par hasta 0, aunque eso arma una tabla
nueva en cada paso.

::: solucion 3-10-14 sin-montos-negativos
:::

**Referencias.** `coberturas` y `maneras-de-cubrir`, del texto de la sección, cuentan maneras con la
misma idea: la primera baldosa es de 1 o de 2. Allí el orden importa: $1 + 2$ y $2 + 1$ son coberturas
distintas.

## Ejercicio 3-10-15 — Variantes de los premios {#ejercicio-3-10-15}

**Ejemplos primero.** Con `(5 3 1 1)`, los premios de 1 son *a* y *b*.

- Con 2 boletos o menos, repitiendo: nada; *a* o *b*; *aa*, *ab* o *bb*. Seis maneras.
- Con justo 5, sin repetir: el de 5 solo, o el de 3 con *a* y *b*. Dos maneras.
- Con 2 o menos, sin repetir: nada, *a*, *b* o *ab*. Cuatro maneras.

**Qué cambia en cada una.** `combinaciones` tiene cuatro cláusulas, y cada variante se pregunta cuál
deja de valer.

- **Hasta un máximo.** Un camino que llega a la lista vacía sin pasarse ya es una combinación que no
  supera el máximo, aunque sobren boletos. La lista vacía pasa a valer 1. Las demás cláusulas quedan:
  pasarse sigue valiendo 0, y llegar a 0 sigue valiendo 1, porque desde ahí la única manera de no
  pasarse es no llevar nada más.
- **Sin repetir.** Después de llevar el primer premio, no se lo puede volver a llevar: la llamada que lo
  lleva sigue con el **resto** de la lista, no con la lista entera. Los casos base no cambian.
- **Las dos.** Los dos cambios, cada uno en su cláusula.

**Una versión intermedia que falla.** Para «hasta un máximo», la primera idea es cambiar el caso del
monto: que un monto que no llega a 0 también valga 1.

```scheme
(define (combinaciones-hasta precios maximo)
  (cond ((< maximo 0) 0)
        ((null? precios) 0)
        (else (+ 1
                 (combinaciones-hasta precios (- maximo (car precios)))
                 (combinaciones-hasta (cdr precios) maximo)))))

(combinaciones-hasta '(5 3 1 1) 2)
```

Da 11, y son 6: cuenta una combinación por cada llamada que no se pasó, y el mismo conjunto de premios
llega a muchas llamadas, una por cada premio que todavía se puede descartar. La combinación vacía, por
ejemplo, se cuenta en `(5 3 1 1)`, en `(3 1 1)`, en `(1 1)` y en `(1)`. Una combinación se cuenta
donde **termina** su camino: en la lista vacía.

::: solucion 3-10-15
:::

**Las comprobaciones.** Gastar 8 boletos o menos es gastar justo 0, o justo 1, …, o justo 8: en la
kermés, $1 + 3 + 10 + \cdots + 758 = 1\,610$, que es `(combinaciones-hasta precios-de-la-kermes 8)`.
Sin repetir y con boletos de sobra, cada premio se lleva o no se lleva: con cuatro premios, $2^4 = 16$
maneras, todos los subconjuntos. Con los quince premios de la kermés, $2^{15} = 32\,768$.

**Las variantes sin repetir crecen menos.** Con `combinaciones-sin-repetir`, la lista se acorta en las
**dos** llamadas, así que el árbol tiene a lo sumo tantos niveles como premios, y a lo sumo $2^n$ hojas.
En `combinaciones`, la rama que lleva el premio no acorta la lista, y el árbol es tan hondo como el
monto dividido por el precio más chico.

**Otras soluciones.** `combinaciones-hasta` es la suma de `combinaciones` para cada monto de 0 al
máximo, y lo mismo con las versiones sin repetir. Es más fácil de convencerse de que está bien, pero
recorre un árbol por cada monto, y muchos de esos árboles repiten las mismas llamadas. Las pruebas
usan esta igualdad para comprobar la primera solución.

::: solucion 3-10-15 sumando-los-exactos
:::

**Referencias.** Las combinaciones sin repetir de un monto exacto son los subconjuntos de la lista
cuya suma es ese monto. Un conjunto de $n$ elementos tiene $2^n$ subconjuntos, y el ejercicio 3-10-17
cuenta los de $k$ elementos, $\binom{n}{k}$.

## Ejercicio 3-10-16 — El orden de las monedas {#ejercicio-3-10-16}

**Ejemplos primero.** Hay tres maneras de dar 10 con monedas de 5 y 1: dos de 5, una de 5 y cinco de 1,
o diez de 1. El orden de la lista no cambia ese número: una manera dice cuántas monedas de cada valor
se usan, no en qué orden se eligieron. Lo que cambia es el árbol de llamadas. Con 4 y `(5 1)`, la
llamada que usa una de 5 se pasa enseguida, a −1, y todo el trabajo queda en la rama de la moneda de
1: 11 llamadas. Con `(1 5)`, cada vez que se usa una de 1 se vuelve a probar con la de 5, que se pasa
cada vez: 17 llamadas.

**Desde la última.** La recursión es la misma con la última moneda en el lugar de la primera: o no se
usa ninguna de esas, y se sigue con `(sin-ultimo monedas)`, o se usa una, y se sigue con el monto menos
`(ultimo monedas)` y la misma lista. Los casos base no cambian: la lista se acorta igual, solo que por
el otro extremo.

**La cuenta.** `llamadas-de-maneras-de-cambiar` tiene los casos de `maneras-de-cambiar`. Donde la
función devuelve 1 o 0, sin llamar, la cuenta es 1, la llamada misma. Donde hace dos llamadas, la
cuenta es 1 más las de cada una. Las dos llamadas tienen argumentos distintos, así que no se puede
contar una y multiplicar por 2, como en el ejercicio 3-10-11: la cuenta es una recursión en árbol, y
tarda lo mismo que la función.

**Una versión intermedia que falla.** Si la cuenta copia los valores de la función en los casos base,
cuenta otra cosa:

```scheme
(define (llamadas-de-maneras-de-cambiar monto monedas)
  (cond ((= monto 0) 1)
        ((or (< monto 0) (null? monedas)) 0)
        (else (+ 1
                 (llamadas-de-maneras-de-cambiar monto (cdr monedas))
                 (llamadas-de-maneras-de-cambiar (- monto (car monedas)) monedas)))))

(llamadas-de-maneras-de-cambiar 4 '(5 1))
```

Da 6, y son 11: las llamadas que se pasan o se quedan sin monedas también son llamadas, aunque valgan
0. Esta versión cuenta las llamadas que no son caso base más las hojas que valen 1.

::: solucion 3-10-16
:::

**Los dos órdenes.** Con monedas de 5 y 1:

| Monto | Maneras | Llamadas con `(5 1)` | Llamadas con `(1 5)` |
|---|---|---|---|
| 4 | 1 | 11 | 17 |
| 10 | 3 | 35 | 51 |
| 20 | 5 | 109 | 141 |
| 50 | 11 | 571 | 651 |
| 100 | 21 | 2 141 | 2 301 |

Con la moneda grande primero, para un monto $n = 5q$, las llamadas son $5q^2 + 7q + 1$. La cuenta sale
de los casos: con solo la moneda de 1 y un monto $m$, hay una cadena de $m$ llamadas, cada una con una
hoja vacía al costado, $2m + 1$ en total; y con `(5 1)`, cada moneda de 5 que se usa abre una de esas
cadenas, con montos $n, n - 5, n - 10, \ldots$ La suma de una cadena por cada monto es cuadrática, del
orden de $n^2/5$. Con la moneda chica primero también es cuadrática, con algo más de llamadas. Para un
peso con las cinco monedas, la diferencia crece: 15 499 llamadas de la mayor a la menor, 38 901 al
revés. En los dos casos el resultado es 292.

**Por qué ayuda empezar por la grande.** La rama que usa la primera moneda baja el monto de a una
moneda, y en cada monto mayor que 0 por el que pasa arranca un subárbol con el resto de las monedas.
Si la primera es la de 50, pasa por 100, 50 y 0, y arranca dos subárboles, con las monedas de 25, 10, 5
y 1; si es la de 1, pasa por todos los montos de 100 a 0, y arranca cien subárboles, cada uno con las
monedas de 5, 10, 25 y 50.

**La otra manera.** No hace falta tocar la función: alcanza con darle la lista dada vuelta. Las dos
maneras hacen las mismas llamadas a la recursión, pero `maneras-de-cambiar-desde-la-ultima` paga en
cada llamada un `ultimo` y un `sin-ultimo`, que recorren la lista de monedas; dar vuelta la lista una
vez, al principio, es más barato.

::: solucion 3-10-16 dando-vuelta-la-lista
:::

**La tabla: los casos base al revés.** `maneras-con-casos-invertidos` solo difiere de
`maneras-de-cambiar` cuando las dos preguntas dan verdadero a la vez: monto 0 y lista vacía. Ahí la
original responde 1, porque se dio justo, y la invertida, 0. Pero ninguna llamada **dentro** del árbol
llega con esos argumentos: una llamada con monto 0 responde enseguida, en las dos versiones, sin
quitar más monedas, y una llamada con la lista vacía viene de quitar la última moneda con un monto que
todavía no era 0. El único caso que cambia es la llamada de afuera, `(maneras-con-casos-invertidos 0
'())`. En `combinaciones`, del ejercicio 3-10-14, el orden de los casos base tiene el mismo efecto.

**Lo que Verificar no ve.** El valor de `maneras-de-cambiar-desde-la-ultima` es el mismo con cualquier
orden de las monedas, así que las pruebas no ven si se prueba primero la última. Una versión que llama
a `maneras-de-cambiar` sin cambiar nada pasa las pruebas; el orden se ve en el árbol, y lo cuenta la
otra función.

**Referencias.** El ejercicio 3-10-14 cuenta las combinaciones de premios con la misma recursión. SICP,
en la sección 1.2.2, deja como problema escribir el contador de cambio de modo que no repita
subproblemas; en este curso, eso es de la Parte II, como recordar los resultados de `fibonacci`.

## Ejercicio 3-10-17 — Coeficientes binomiales {#ejercicio-3-10-17}

**Ejemplos primero.** De `(a b c d)` se eligen dos elementos de seis maneras: `(a b)`, `(a c)`,
`(a d)`, `(b c)`, `(b d)` y `(c d)`. Las tres primeras tienen la `a`, y son las maneras de elegir **un**
elemento más de `(b c d)`; las otras tres no la tienen, y son las de elegir **dos** de `(b c d)`:
3 + 3 = 6. Elegir ninguno se puede de una manera, con la lista que sea; elegir cuatro de `(a b c)`, de
ninguna.

**Los casos.** Salen de los dos datos. Si `k` es 0, ya está todo elegido: una manera. Si no, y la
lista es vacía, falta elegir y no queda nada: ninguna. Si no, se suman las dos posibilidades del
primer elemento. El orden de las dos primeras preguntas importa: `(cantidad-de-combinaciones 0 '())`
es 1, porque no elegir nada de la vacía también es una manera.

**Cuántas son.** `cantidad-de-combinaciones` es la gemela que cuenta de la función que **arma** las
combinaciones, la que se escribe en la sección 5.2: los mismos casos, y en lugar de la lista de
combinaciones, su cantidad. Las pruebas comparan con `binomial` y con `elemento-de-pascal`: con
una lista de $n$ elementos, la cantidad es $\binom{n}{k}$, y la recursión es la misma regla del
triángulo, con `(cdr l)` en lugar de $n - 1$. Es la cuenta que dejó pendiente la solución del
ejercicio 3-6-45, junto con la de las permutaciones: $n!$, la fila `(factorial 5)` de la tabla. Con
una lista de 10 elementos hay 252 maneras de elegir 5, y 3 628 800 permutaciones.

**Las multiplicaciones de `binomial`.** `multiplicaciones-de-factorial` es la gemela de `factorial`:
0 en el caso base, y 1 más que la del resto en el otro. Da $n$. `binomial` calcula tres factoriales y
multiplica dos de ellos:

$$M(n, k) = n + k + (n - k) + 1 = 2n + 1$$

No depende de `k`: el factorial de $n$ ya hace todo el trabajo, y los de abajo lo deshacen al
dividir. Con el factorial iterativo de la sección 3.7 la cuenta es la misma, porque
`factorial-iterativo` también hace una multiplicación por número; lo que cambia es el espacio, que
no queda pendiente. El costo de la división de números grandes no se cuenta aquí.

**Dos productos.** $\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$, y $n!$ dividido por $(n-k)!$ deja solo los
factores de $n - k + 1$ a $n$:

$$\binom{n}{k} = \frac{(n-k+1) \cdots n}{1 \cdots k}$$

Para $\binom{10}{4}$: $\frac{7 \cdot 8 \cdot 9 \cdot 10}{1 \cdot 2 \cdot 3 \cdot 4} = \frac{5040}{24} =
210$. `producto-por-intervalo` lleva el producto en un acumulador, como `producto` en el factorial
iterativo, con el invariante $a \cdot m \cdots n$: con `m` mayor que `n` el intervalo es vacío y el
valor es `a`; si no, `m` pasa al acumulador. La traza de `(producto-por-intervalo 1 3 6)`:

| `a` | `m` | `n` | $a \cdot m \cdots n$ |
|---|---|---|---|
| 1 | 3 | 6 | 360 |
| 3 | 4 | 6 | 360 |
| 12 | 5 | 6 | 360 |
| 60 | 6 | 6 | 360 |
| 360 | 7 | 6 | 360 |

**Sus multiplicaciones.** Una por número del intervalo: $k$ arriba y $k$ abajo, $2k$ en total, contra
$2n + 1$. Para $\binom{100}{3}$, 6 contra 201.

::: solucion 3-10-17
:::

**Las tablas.** `binomial` calcula $\binom{40}{20}$ al instante, con 81 multiplicaciones;
`elemento-de-pascal` sumaría uno por uno sus 137 846 528 820 unos. Las sumas de la recursión doble
crecen como el número mismo, y el del centro de la fila $2k$ casi se cuadruplica de $k$ a $k + 1$:
exponencial. Las permutaciones crecen todavía más rápido: de $n$ a $n + 1$ se multiplican por
$n + 1$, un factor que también crece.

**Mucho cómputo, poca variedad.** Cada llamada de `(elemento-de-pascal 40 20)` recibe un par
`(n k)`. Se llega a él después de decidir sobre los primeros objetos: si se eligieron $e$ y se
descartaron $d$, el par es $(40 - e - d,\ 20 - e)$. Elegir más de 20 no se puede, y descartar más de
20 tampoco (quedarían menos objetos que los que faltan elegir): $e$ y $d$ van de 0 a 20, y hay
$21 \cdot 21 = 441$ pares. El de $e = d = 20$ no aparece, porque los dos pares desde los que se
llegaría a él ya son bordes. Son 440 subproblemas distintos para más de cien mil millones de
llamadas: casi todas repiten un cálculo ya hecho. Es la señal que la sección 3.10 encontró en
`fibonacci`, y la Parte II la aprovecha guardando los resultados en una tabla que se actualiza.

**Otras soluciones.** Como $\binom{n}{k} = \binom{n}{n-k}$, conviene elegir el menor de `k` y
`n - k`: $\binom{100}{97}$ hace 6 multiplicaciones en lugar de 194. La cuenta usa el mismo `let`, para
seguir haciendo lo mismo que la función.

::: solucion 3-10-17 por-la-simetria
:::

**Referencias.** La regla del triángulo es la del ejemplo 3-10-pascal, y el factorial iterativo, el
de la sección 3.7. El ejercicio 2-5-13 calcula las combinaciones con tres factoriales y, en una
alternativa, multiplicando y dividiendo de a un factor.

<!-- 3-10-18 -->

## Ejercicio 3-10-18 — Repartir en equipos {#ejercicio-3-10-18}

**Ejemplos primero.** Con los estudiantes `a`, `b`, `c` y `d` en dos equipos: `a` sola y los otros
tres juntos (una manera), o `a` con alguien. En el segundo caso, `b`, `c` y `d` se reparten en dos
equipos, de 3 maneras (`b` | `c d`, `c` | `b d`, `d` | `b c`), y `a` se suma a uno de los dos: 6
maneras. En total, 1 + 6 = 7.

**La recurrencia.** Si $S(n, k)$ es la cantidad de maneras, el razonamiento del ejemplo dice

$$S(n, k) = S(n-1, k-1) + k \cdot S(n-1, k)$$

El primer término es el estudiante solo; el segundo, los $k$ equipos a los que puede sumarse.

**Los casos base.** La recursión baja `n` en uno, y `k` en uno o en nada. Hay que detenerla en los
bordes:

- **Tantos equipos como estudiantes**, `k` igual a `n`: cada uno solo, una manera. Incluye
  `(maneras-de-repartir 0 0)`: nadie en ningún equipo es una manera, la vacía, como la permutación
  de la lista vacía.
- **Ningún equipo** para algún estudiante, `k` 0 con `n` positivo: ninguna manera.
- **Más equipos que estudiantes**: algún equipo quedaría vacío, ninguna manera.

La primera pregunta tiene que ir antes que las otras, para que `(0 0)` dé 1.

**La versión intermedia que falla.** `intento`, de la tabla, no pregunta por `k` mayor que `n`. Con
`k` menor o igual que `n` funciona, porque el borde `(k k)` la detiene antes de que `k` pase a `n`. Pero
`(intento 2 3)` no termina: la llamada que conserva `k` sigue con `n` igual a 1, 0, −1…, y `k` nunca
vuelve a ser igual a `n`.

::: solucion 3-10-18
:::

**Las llamadas.** `llamadas-de-maneras-de-repartir` tiene los mismos casos: 1 en cada caso base, y 1
más las de los dos subproblemas en los demás. El factor `k` multiplica un **valor**, pero no abre
llamadas: el árbol de llamadas tiene la misma forma que el de `elemento-de-pascal`, con los mismos
bordes y los mismos pares `(n - 1, k - 1)` y `(n - 1, k)`. Por eso la última prueba compara con
Pascal: un árbol con $\binom{n}{k}$ hojas tiene $2\binom{n}{k} - 1$ llamadas, como el de la sección
3.10. Para `(4 2)`, 11 llamadas, y 7 maneras; para `(10 3)`, 239 llamadas y 9 330 maneras.

**Las tablas.** El valor y el costo crecen distinto. Las maneras de repartir en 2 equipos son
$2^{n-1} - 1$ (cada estudiante menos el primero va con él o no, y no vale que vayan todos), pero las
llamadas son $2\binom{n}{2} - 1 = n(n-1) - 1$: cuadrático. Con `k` igual a $n/2$, en cambio, las
llamadas crecen como $\binom{2k}{k}$, exponencial, aunque los pares distintos sean unos $(k + 1)^2$.

**Mucho cómputo, poca variedad.** Como en el ejercicio 3-10-17, el árbol repite casi todos sus
subproblemas. La versión que recuerda los resultados ya calculados, en una tabla que se actualiza, es
de la Parte II.

**Referencias.** Estos son los números de Stirling de segunda especie. La recursión es la de
`elemento-de-pascal` con un factor `k` y un borde distinto: con `k` igual a 0 y estudiantes, vale 0
y no 1.

<!-- 3-10-19 -->

## Ejercicio 3-10-19 — Una rutina de baile {#ejercicio-3-10-19}

**Las filas.** La rutina del día 1 son sus tres pasos propios, porque la del día 0 es vacía. La del
día 2 pone la del día 1 entre `(palmas 2)` y `(giro 2)`, y otra vez entre `(giro 2)` y `(salto 2)`:
3 + 2 · 3 = 9 pasos. La del día 3 tiene 3 + 2 · 9 = 21. `pares-anidados` es la misma idea con `cons`:
`(pares-anidados 1)` es el par de dos vacías, que se escribe `(())`, y `(pares-anidados 2)` es el par
de dos `(())`. Dibujado:

```dot cajas
digraph {
  { rank=same; r r2 }
  r [label="<car> |<cdr> "]
  r2 [label="<car> ⏚|<cdr> ⏚"]
  a [label="<car> ⏚|<cdr> ⏚"]
  r:cdr:c -> r2
  r:car:c -> a
}
```

Es una lista de dos elementos: el primero es `(())` y el segundo, `()`. Por eso se escribe
`((()) ())`.

::: solucion 3-10-19
:::

**Contar sin armar.** `pasos-de-rutina` es la gemela de `rutina`: donde `rutina` devuelve la vacía,
0; donde junta tres pasos y dos rutinas de ayer, 3 más el doble de la cuenta de ayer:

$$P(0) = 0 \qquad P(d) = 2P(d-1) + 3$$

Los primeros valores son 0, 3, 9, 21, 45: sumándoles 3 quedan 3, 6, 12, 24, 48, que se duplican.
Entonces $P(d) + 3 = 3 \cdot 2^d$, y

$$P(d) = 3\,(2^d - 1)$$

El día 100 tiene unos $3{,}8 \cdot 10^{30}$ pasos: no se puede armar la lista, ni recorrerla.

**Un paso sin armar la rutina.** La rutina del día `d` tiene cinco tramos: `(palmas d)`, la rutina de
ayer, con $P(d-1)$ pasos, `(giro d)`, la de ayer otra vez, y `(salto d)`. `paso-de-rutina` busca en
qué tramo cae `i`: si es uno de los tres pasos propios, lo devuelve; si cae en una rutina de ayer,
sigue en ella con la posición corrida, restando los pasos que quedaron antes. En el diseño en cuatro
pasos, el resultado del día anterior **es** el resultado, con otro número de paso: no hay que
combinar nada. Cada llamada baja un día, y la del día 1 responde sin llamar: a lo sumo $d$ llamadas.

**El patrón del día 100.** La rutina del día 100 empieza con `(palmas 100)`, y sigue con la del día
99, que empieza con `(palmas 99)`, y así: los primeros cien pasos son las palmas de 100 a 1, y el
paso 90 es `(palmas 11)`. Después vienen `(giro 1)` y `(salto 1)`, el resto de la rutina del día 1,
y `(giro 2)`, el paso 103. La función encuentra lo mismo: pasa por `(99 89)`, `(98 88)`, …, hasta
`(11 1)`.

**Los `cons` de `pares-anidados`.** Cada llamada que no es el caso base hace un `cons` y dos llamadas:
$C(0) = 0$, $C(n) = 2C(n-1) + 1$, y $C(n) = 2^n - 1$. Para $n = 5$, 31. Es la recurrencia de los
pasos con 1 en lugar de 3, y la de las marcas de la regla del ejercicio 3-10-21.

**Otras soluciones.** Con las formas cerradas, las dos cuentas no recorren nada: `expt` calcula
$2^d$ directamente. `paso-de-rutina` sigue igual, y las pruebas son las mismas.

::: solucion 3-10-19 con-la-formula
:::

**Las tablas.** Los pasos y los `cons` crecen como $2^d$: exponencial. Buscar un paso hace a lo sumo
$d$ llamadas, lineal en `d`, aunque la rutina sea enorme. Con la versión recursiva de
`pasos-de-rutina`, cada llamada la recorre de nuevo, y el total de pasos es cuadrático; con la
fórmula, lineal.

<!-- 3-10-20 -->

## Ejercicio 3-10-20 — La curva C {#ejercicio-3-10-20}

**Ejemplos primero.** De `(0 0)` a `(4 0)`: el punto medio es `(2 0)` y $(dx, dy)$ es $(4, 0)$, así
que el punto de unión es $(2 - 0,\ 0 + 2)$, `(2 2)`. La curva de nivel 1 es la quebrada
`(0 0)`–`(2 2)`–`(4 0)`, un triángulo rectángulo sin su base. La de nivel 2 repite la idea en cada
mitad: `(0 0)`–`(0 2)`–`(2 2)`–`(4 2)`–`(4 0)`, tres lados de un cuadrado.

**El punto de unión.** Medio $(dx, dy)$ girado un cuarto de vuelta es $(-dy/2,\ dx/2)$, y se suma al
punto medio. El `let` nombra `dx` y `dy`, que se usan dos veces cada uno. Con coordenadas exactas,
todos los puntos son exactos: `(2 2)`, no `(2.0 2.0)`.

**La curva.** Con nivel 0, la lista de un segmento. Si no, las dos curvas de un nivel menos,
concatenadas con `append`. Es una recursión en árbol natural: los dos subproblemas son **distintos**
(van de `p` a `a` y de `a` a `q`), y no repiten trabajo, a diferencia de `fibonacci`.

**Sin armarla.** `largo-de-curva-c` y `menor-x-de-curva-c` tienen el mismo esqueleto: el caso base
mide el segmento, y el caso recursivo combina las dos mitades, con `+` o con `min`. No arman la lista,
pero recorren el mismo árbol de llamadas: $2^{n+1} - 1$ llamadas, como `curva-c`.

**El largo.** El punto de unión forma con `p` y `q` un triángulo rectángulo isósceles: cada mitad
mide el segmento dividido por $\sqrt{2}$, y la curva de nivel 1 mide $\sqrt{2}$ veces el segmento.
Cada nivel multiplica por $\sqrt{2}$: de `(0 0)` a `(4 0)`, 4, 5,66, 8, 11,31, 16…, y el nivel $n$
mide $4 \cdot (\sqrt{2})^n$. `largo-de-segmento` convierte a inexacto antes de `sqrt`, para que todos
los largos sean inexactos, en Racket y en el sitio: `(sqrt 16)` daría el exacto 4.

**La menor x.** La curva crece: a la izquierda llega a 0, 0, 0, −1, −1, −3/2, −3/2, −7/4…, y se acerca
a −2 sin pasarla. Con coordenadas exactas, las pruebas comparan fracciones sin redondeo.

::: solucion 3-10-20
:::

**Cuántos segmentos.** Las gemelas cuentan sin puntos: la cantidad de segmentos no depende de dónde
están `p` y `q`, sino del nivel. La curva C de nivel 0 tiene un segmento, y la de nivel $n$, los de
dos curvas de nivel $n - 1$:

$$S(0) = 1 \qquad S(n) = 2\,S(n-1) \qquad S(n) = 2^n$$

La de Koch junta **cuatro** curvas de un nivel menos: $K(n) = 4\,K(n-1)$ y $K(n) = 4^n$. Es la cuenta
que dejó pendiente la solución del ejercicio 3-6-46. Las dos son exponenciales, con distinta base:
con nivel 10, la curva C tiene 1 024 segmentos, y la de Koch, 1 048 576, el cuadrado. Las pruebas
comparan cada gemela con el largo de la lista que arma su curva.

**Las tablas.** Las gemelas hacen una llamada por nivel, porque las dos mitades tienen la misma cuenta
y alcanza con calcularla una vez y duplicarla: lineal. `largo-de-curva-c`, en cambio, llama dos veces,
una por mitad, y es exponencial. La distancia en línea recta de `p` a `q` no cambia: las mitades
siempre se unen en los extremos.

**Otras soluciones.** Si cada nivel multiplica el largo por $\sqrt{2}$, el largo de la curva de nivel
$n$ es el de la de nivel $n - 1$ por $\sqrt{2}$, con los mismos extremos: una llamada por nivel, en
lugar de $2^{n+1} - 1$. Vale porque las dos mitades miden lo mismo; con una curva cuyas partes
midieran distinto, habría que recorrerlas.

::: solucion 3-10-20 con-el-largo-por-nivel
:::

**Referencias.** El triángulo de Sierpinski se arma igual, con tres triángulos de un nivel menos: tiene
$3^n$ triángulos. Con gráficos, que la Parte I no usa, estas listas de segmentos se dibujan.

<!-- 3-10-21 -->

## Ejercicio 3-10-21 — Las marcas de una regla {#ejercicio-3-10-21}

**Las filas.** La regla de nivel 1 de 0 a 8 tiene una sola marca, `(4 1)`. La de nivel 2 pone
`(4 2)` en el medio, y a cada lado una regla de nivel 1: `(2 1)` entre 0 y 4, y `(6 1)` entre 4 y 8.
Las posiciones se parten por la mitad en cada nivel, y con números exactos quedan fracciones:
`1/4`, `1/2`, `3/4`.

**El proceso.** Cada llamada con nivel positivo hace **dos** llamadas recursivas, una por mitad, y las
dos quedan pendientes de `append`: es una recursión en árbol, como `curva-c` del ejercicio 3-10-20.
Sus dos subproblemas son distintos, porque cubren mitades distintas de la regla.

**La tabla de las marcas.** Si $l(n)$ es la cantidad de marcas de nivel $n$:

| $n$ | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| $l(n)$ | 0 | 1 | 3 | 7 | 15 | 31 |

Cada parte de la recurrencia sale de una parte del procedimiento: el caso base no tiene marcas, y el
recursivo junta dos reglas de un nivel menos y la marca del medio.

$$l(0) = 0 \qquad l(n) = 2\,l(n-1) + 1$$

Sumando 1 a cada valor quedan 1, 2, 4, 8, 16, 32: $l(n) = 2^n - 1$. Una regla de nivel 5 tiene 31
marcas.

**La tinta.** La suma de las alturas sigue la misma recurrencia, pero la marca del medio aporta su
altura, $n$, en lugar de 1:

$$T(0) = 0 \qquad T(n) = 2\,T(n-1) + n$$

Los valores son 0, 1, 4, 11, 26, 57. Comparados con $2^{n+1}$ (2, 4, 8, 16, 32, 64), les faltan
2, 3, 4, 5, 6, 7, es decir, $n + 2$: $T(n) = 2^{n+1} - n - 2$. Se comprueba en la recurrencia:
$2\,(2^n - (n-1) - 2) + n = 2^{n+1} - n - 2$.

::: solucion 3-10-21
:::

**Un proceso lineal para una cantidad exponencial.** Las gemelas no son recursiones en árbol: las dos
mitades tienen la misma cuenta, y se calcula una vez y se multiplica por 2. Hacen una llamada por
nivel, aunque la cantidad que devuelven crezca como $2^n$: `(cantidad-de-marcas 60)` responde al
instante, y la regla tendría más de un trillón de marcas.

**Otras soluciones.** Con las formas cerradas, las dos cuentas son una cuenta con `expt`.

::: solucion 3-10-21 con-las-formulas
:::

**Referencias.** La recurrencia $2\,x(n-1) + c$ es la de los pasos de la rutina del ejercicio 3-10-19
y la de los `cons` de `pares-anidados`: siempre da $2^n$ por una constante, menos otra. La sección 6.8
demuestra estas formas cerradas por inducción.

<!-- 3-10-22 -->

## Ejercicio 3-10-22 — Potencia modular {#ejercicio-3-10-22}

**Ejemplos primero.** $2^{10} = 1024$, y su resto módulo 1000 es 24. Las tres últimas cifras de
$2^{100}$, un número de 31 cifras, son 376. Las filas de la tabla muestran la propiedad que lo hace
posible: las tres últimas cifras de $123456789 \cdot 987654321$ son las de $789 \cdot 321$, 269. En
general,

$$x \cdot y \bmod m = \big((x \bmod m) \cdot (y \bmod m)\big) \bmod m$$

**`potencia-modular`.** Es `potencia-rapida` con un `remainder` después de cada multiplicación: con
$n$ par, el cuadrado de la potencia de la mitad, módulo $m$; con $n$ impar, `b` por la potencia de
$n - 1$, módulo $m$. Cada número que se multiplica es menor que $m$, y cada producto, menor que $m^2$.

**La versión en árbol.** `potencia-modular-en-arbol` también parte el exponente, pero multiplica
**dos llamadas** iguales en lugar de elevar al cuadrado una. Su gemela tiene los mismos tres casos:

$$M(0) = 0 \qquad M(n) = 2\,M(n/2) + 1 \text{ con } n \text{ par} \qquad M(n) = M(n-1) + 1 \text{ con } n \text{ impar}$$

Con una potencia de 2, $M(1) = 1$, $M(2) = 3$, $M(4) = 7$, $M(8) = 15$: $M(n) = 2n - 1$. Con
cualquier otro exponente queda entre $n$ y $2n - 1$: para 1 000, 1 511. Partir por la mitad no sirvió
de nada, porque las dos mitades son el **mismo** problema y se calculan dos veces: el árbol tiene unos
$\log_2 n$ niveles, pero se duplica en cada uno, y $2^{\log_2 n} = n$. Es el error del ejercicio 1.26
de SICP. En la curva C del ejercicio 3-10-20, en cambio, las dos mitades son problemas distintos, y la
recursión en árbol es natural.

::: solucion 3-10-22
:::

**Cuántas multiplicaciones hace `potencia-modular`.** Las mismas que `potencia-rapida`: tomar el
resto no agrega ninguna. La gemela es `multiplicaciones-de-potencia-rapida`, del texto: la cantidad
de cifras binarias del exponente menos 1, más la cantidad de unos. Para 1 000, 15; para el exponente
secreto de las pruebas, de 41 cifras binarias y 25 unos, 65.

**La versión iterativa.** El invariante de `producto-por-potencia-modular` es que $a \cdot b^n \bmod m$
no cambia: con $n$ par, `b` pasa a $b^2 \bmod m$ y $n$ a $n/2$; con $n$ impar, el `b` que sobra pasa
a `a`. Cuando $n$ llega a 0, el resultado es `a` módulo $m$. Hace las mismas multiplicaciones que la
recursiva, sin nada pendiente.

**Las tablas.** Las cinco versiones del capítulo 4 de *Concrete Abstractions*:

| Versión | Tiempo | Espacio |
|---|---|---|
| `b` por la potencia de $n - 1$, recursiva | $\Theta(n)$ | $\Theta(n)$ |
| la misma, iterativa | $\Theta(n)$ | $\Theta(1)$ |
| `potencia-modular-en-arbol` | $\Theta(n)$ | $\Theta(\log n)$ |
| `potencia-modular` | $\Theta(\log n)$ | $\Theta(\log n)$ |
| `potencia-modular-iterativa` | $\Theta(\log n)$ | $\Theta(1)$ |

La recursiva lineal se queda sin memoria con un exponente grande; la iterativa lineal no, pero
tardaría más que la edad del universo con un exponente de cien cifras.

**Firmas digitales.** En un sistema de firmas como el de las pruebas, el módulo es el producto de dos
primos, y es público. Verificar una firma es elevarla al cubo módulo ese número, y ver si da el
mensaje: tres multiplicaciones. Firmar es elevar el mensaje a un exponente secreto, que se calcula con
los dos primos, y es enorme: en los sistemas reales tiene cientos de cifras. Solo la versión
logarítmica lo hace a tiempo. Con los números de las pruebas:

```scheme
(define (cuadrado x)
  (* x x))

(define (potencia-modular b n m)
  (cond ((= n 0) 1)
        ((even? n) (remainder (cuadrado (potencia-modular b (quotient n 2) m)) m))
        (else (remainder (* b (potencia-modular b (- n 1) m)) m))))

(define modulo-publico 2000077000111)
(define exponente-secreto 1333382666715)
(define firma (potencia-modular 4242 exponente-secreto modulo-publico))

(list firma (potencia-modular firma 3 modulo-publico))
```

Da `(625861351022 4242)`: la firma, y el mensaje que se recupera al verificarla.

**Otras soluciones.** La mitad con `let`, como en *Concrete Abstractions*: `cuadrado` hace lo mismo,
porque recibe la mitad ya calculada y la usa dos veces.

::: solucion 3-10-22 con-let
:::

**Referencias.** `potencia-rapida` y `producto-por-potencia-rapida` son las del ejemplo
3-10-potencia-rapida; el invariante, el método de la sección 3.7.

<!-- 3-10-23 -->

## Ejercicio 3-10-23 — Crecimiento comparado {#ejercicio-3-10-23}

**Ejemplos primero.** Con $2^n$ y $n^2$ para $n$ de 1 a 6, las listas son `(2 4 8 16 32 64)` y
`(1 4 9 16 25 36)`. La primera gana en la posición 1, empata en la 2, pierde en la 3, empata en la 4
y gana desde la 5: la respuesta es 5, no 1, porque desde la 1 no gana **siempre**.

**Los casos, en cuatro pasos.** Con las dos listas del ejemplo:

1. **Un ejemplo.** La respuesta es 5.
2. **Su estructura.** Las listas son un primer par de valores, 2 y 1, y los restos.
3. **El resultado en el resto.** Los restos, `(4 8 16 32 64)` y `(4 9 16 25 36)`, dan 4: contada desde
   el primer elemento del resto, que es la posición 2 de la lista entera.
4. **Cómo combinar.** Si el resto gana desde su primera posición **y** el primer valor también gana,
   la lista entera gana desde la 1. Si no, la posición del resto se corre en uno: 4 + 1 = 5.

Las listas vacías no tienen ninguna posición donde la primera pierda: la respuesta es 1, la primera
posición después de todas las que hay. Es lo que hace funcionar el caso de un elemento: con `(9)` y `(1)`,
el resto da 1, y 9 gana, así que 1; con `(1)` y `(5)`, 1 + 1 = 2, el largo más 1.

::: solucion 3-10-23
:::

**Las respuestas, y por qué.** `desde-cuando` mira una ventana de valores; un álgebra corta asegura
que la ventana no engaña.

- **$2^n$ y $n^2$, desde 5.** $2^5 = 32 > 25$. Si $2^n > n^2$ con $n \ge 5$, entonces
  $2^{n+1} = 2 \cdot 2^n > 2n^2$, y $2n^2 \ge (n+1)^2$ cuando $n^2 \ge 2n + 1$, que vale desde
  $n = 3$. Cada paso conserva la desigualdad: es una inducción, la de la sección 6.8.
- **$n^2$ y $100n$, desde 101.** $n^2 > 100n$ es $n > 100$, dividiendo por $n$.
- **$2^n$ y $n^3$, desde 10.** $2^{10} = 1024 > 1000$, y con $n \ge 10$, pasar a $n + 1$ duplica
  $2^n$ y multiplica $n^3$ por $(1 + 1/n)^3 \le 1{,}1^3 < 2$.
- **$n!$ y $2^n$, desde 4.** $4! = 24 > 16$, y de $n$ a $n + 1$ el factorial se multiplica por
  $n + 1 \ge 5$, y la potencia, por 2.

Una ventana sola no alcanza: $n \log_2 n$ y $100n$ empatan solo en $n = 2^{100}$, y ninguna lista
llega tan lejos. Con una ventana de mil valores, `desde-cuando` respondería «después del final».

**La tabla de órdenes.** Se busca el término que manda, y se olvida su constante: en
$3n^2 + 50n + 7$, desde $n = 50$, el resto no pasa de $2n^2$, y el total queda entre $3n^2$ y
$5n^2$. Una constante sola es constante, aunque sea mil. $\log_2(n^3) = 3\log_2 n$ y
$2^{n+1} = 2 \cdot 2^n$ también difieren en una constante. Y la base del logaritmo no importa, como
dice el texto de la sección.

**Otras soluciones.** De izquierda a derecha, con la posición y una candidata: cada vez que la primera
no supera a la segunda, la candidata pasa a la posición siguiente. Es iterativa, y responde lo mismo.

::: solucion 3-10-23 de-izquierda-a-derecha
:::

**Referencias.** La notación $\Theta$ y la tabla de órdenes son las del texto de la sección. El
ejercicio 3-10-01 muestra qué quieren decir estos órdenes en segundos.

<!-- 3-10-24 -->

## Ejercicio 3-10-24 — El ordenamiento rápido a mano {#ejercicio-3-10-24}

**A mano.** `(ordenada-por-particion '(3 1 4 2))` toma el 3 como pivote y parte el resto: menores
`(1 2)`, mayores o iguales `(4)`. Con `(1 2)`, el pivote es 1, y la partición de `(2)` es `(() 2)`.
El árbol de llamadas:

```dot
digraph {
  node [shape=box, fontsize=11]
  r [label="(3 1 4 2)"]
  a [label="(1 2)"]
  b [label="(4)"]
  a0 [label="()"]
  a2 [label="(2)"]
  a20 [label="()"]
  a21 [label="()"]
  b0 [label="()"]
  b1 [label="()"]
  r -> a
  r -> b
  a -> a0
  a -> a2
  a2 -> a20
  a2 -> a21
  b -> b0
  b -> b1
}
```

Son nueve llamadas: cuatro con pivote, una por elemento, y cinco con la vacía. Cada llamada con
pivote hace un `append`: cuatro. De abajo hacia arriba: `(2)` da `(2)`, `(1 2)` da
`(append '() (cons 1 '(2)))`, `(4)` da `(4)`, y la primera, `(append '(1 2) (cons 3 '(4)))`,
`(1 2 3 4)`.

**Las llamadas, en general.** Cada elemento es pivote de exactamente una llamada, porque la partición
lo saca antes de seguir, y cada llamada con pivote abre dos más. Si $n$ es el largo, hay $n$ llamadas
con pivote, y cada una aporta dos hijos: $2n$ llamadas además de la primera, $2n + 1$ en total. Con
la lista mezclada de siete elementos, 15; con la lista ordenada de diez, 21. Las llamadas y los
`append` no dependen del orden: lo que cambia es cuánto cuesta cada llamada. Con la lista ordenada,
cada partición compara todo el resto, y las comparaciones son $n(n-1)/2$, como dice el texto; los
`append`, en cambio, reciben siempre una primera lista vacía y no copian nada.

::: solucion 3-10-24
:::

**El caso de un elemento.** `ordenada-con-caso-de-uno` pregunta además si el `cdr` es vacío, y
devuelve la lista sin partirla. Ahorra las dos llamadas con la vacía que colgaban de cada hoja con un
elemento. Con la lista mezclada, el árbol tiene cuatro hojas así: 15 llamadas pasan a 7. Con la lista
ordenada, el árbol es una cadena con una sola hoja de un elemento, al final: 21 pasan a 19. Cuánto
ahorra depende de la forma del árbol, no solo del largo.

**Los repetidos.** Las dos versiones de la tabla parten la lista entera, sin sacar el pivote:

- **`ordenada-que-pierde`** reparte en los menores y los mayores que el pivote. Sin repetidos
  funciona, porque el pivote no es menor ni mayor que sí mismo y entra con `list`. Pero los otros
  elementos iguales al pivote tampoco son menores ni mayores: no van a ninguna parte, y
  `(ordenada-que-pierde '(4 4 1 4))` devuelve `(1 4)`. Se arregla poniendo los iguales en alguna de
  las partes.
- **`ordenada-que-no-termina`** los pone con los menores, con `<=`, pero el pivote también es menor o
  igual que sí mismo: la parte de los menores o iguales de `(7)` es `(7)`, la misma lista, y la
  llamada se repite sin fin. Con más elementos pasa lo mismo, en cuanto una llamada recibe una lista
  cuyo primer elemento es su máximo.

**Sacar el pivote antes de partir.** `ordenada-por-particion` parte `(cdr l)`, no `l`: los iguales al
pivote van con los mayores o iguales, y el pivote mismo no va a ninguna parte, porque entra con
`cons`. Cada parte sale del resto, así que es más corta que la lista: el largo baja en cada llamada,
y el proceso termina, con repetidos o sin ellos. Es la respuesta a la tercera pregunta de la receta
generativa del texto, «¿por qué termina?».

**Otras soluciones.** Como las llamadas son siempre $2n + 1$, la cuenta se puede escribir con el
largo. La del caso de uno, no: depende de la forma del árbol, y hay que recorrerlo.

::: solucion 3-10-24 por-el-largo
:::

**Referencias.** El ordenamiento rápido y su costo son los del ejemplo 3-10-rapido; `particion`, la
del ejercicio 3-5-32. El ejercicio 3-10-25 lo combina con la inserción para las listas cortas.

## Ejercicio 3-10-25 — Ordenamientos híbridos {#ejercicio-3-10-25}

**Las tres, con 64 números.** Las cuentas ya escritas dan esta tabla de comparaciones:

| Lista | inserción | mezcla | rápido |
|---|---|---|---|
| `ordenadas` | 63 | 321 | 2 016 |
| `al-reves` | 2 016 | 321 | 2 016 |
| `al-azar` | 919 | 302 | 351 |

La inserción va de lo mejor a lo peor según el orden; el rápido es cuadrático con las dos listas
fáciles, y con la lista al revés empata con la inserción en $\frac{63 \cdot 64}{2} = 2016$; la mezcla
casi no cambia. Es la comparación que se hacía midiendo tiempos, hecha contando.

::: solucion 3-10-25
:::

**El híbrido, desde el rápido.** `ordenada-hibrida` es `ordenada-por-particion` con otro caso base:
en lugar de la lista vacía, toda lista de menos de `umbral` elementos, que se le pasa a la inserción.
Con `umbral` igual a 1, ese caso es solo la vacía, y el híbrido es el rápido. El umbral tiene que ser
al menos 1: con 0, la lista vacía iría al caso que parte, y `(car '())` es un error.

**Las cuentas tienen los mismos casos.** `comparaciones-de-ordenada-hibrida` copia la forma de
`comparaciones-de-ordenada-por-particion`: en el caso corto, las comparaciones de la inserción; en el
largo, las de partir más las de ordenar cada parte. Llama a `particion` para obtener las partes, como
la cuenta del rápido del texto. `llamadas-de-ordenada-hibrida` cuenta 1 por esta llamada y suma las
de las partes, como `llamadas-de-fibonacci`.

**Una cuenta a mano.** Con `(5 2 8 1 9 3 7)` y umbral 4: partir los seis del resto, 6 comparaciones;
`(2 1 3)` y `(8 9 7)` tienen tres elementos, y van a la inserción, 3 comparaciones cada una. En total,
12, y tres llamadas. El rápido hace 10 comparaciones y 15 llamadas: cada uno de los siete elementos
es pivote una vez, y cada pivote abre dos llamadas, así que son $2n + 1$, con cualquier orden.

**Qué umbral conviene.** Con los 64 números de `al-azar`:

| Umbral | Comparaciones | Llamadas |
|---|---|---|
| 1 (el rápido) | 351 | 129 |
| 4 | 350 | 47 |
| 8 | 353 | 29 |
| 16 | 432 | 13 |
| 32 | 457 | 5 |
| 65 (la inserción) | 919 | 1 |

Las comparaciones casi no cambian hasta un umbral de 10, y después crecen: la inserción es cuadrática,
y con listas largas pierde. Las llamadas, en cambio, bajan de 129 a 29 con umbral 8. Lo que gana el
híbrido no se ve contando comparaciones: se ve contando las llamadas, cada una con su partición, sus
pares y su `append`, que en una lista de dos o tres elementos pesan más que sus pocas comparaciones. Un
umbral entre 8 y 10 ahorra casi todas esas llamadas sin pagar comparaciones de más. Cuando HtDP mide
tiempos y encuentra un umbral, está midiendo las dos cosas juntas; contar separa el paso que cambia.

**Lo que no arregla.** Con `ordenadas`, el híbrido con umbral 8 hace 2 001 comparaciones: la cadena
de pivotes menores sigue ahí hasta que la lista baja de 8 elementos. El umbral cambia el final del
árbol de llamadas, no su forma; el peor caso sigue siendo cuadrático.

**Una ambigüedad del enunciado.** «Menos de `umbral`» o «a lo sumo `umbral`»: se eligió «menos de»,
para que el umbral 1 sea exactamente el rápido. Las pruebas usan esa lectura.

**Otras soluciones.** Una sola recursión puede devolver la lista ordenada y la cuenta juntas, en el
par `(lista . comparaciones)`: `hibrida-contada` parte una vez, ordena y cuenta cada parte, y suma el
largo del resto, que son las comparaciones de la partición. Así la cuenta no repite la partición.

::: solucion 3-10-25 contada
:::

**Referencias.** La inserción y la mezcla son las de la sección 3.6, con sus cuentas del texto de
esta sección; el ordenamiento rápido y su cuenta, del texto, «El ordenamiento rápido». La
`hibrida-contada` es la idea de `mezcla-contada`, la variante que propone el texto.

## Ejercicio 3-10-26 — Mezclar sin copiar {#ejercicio-3-10-26}

**Qué arma pares y qué no.** Las filas lo muestran: `repartidas` arma dos listas nuevas; `list-tail`
solo hace `cdr`, y devuelve una cola que es parte de la lista original; `mezcla`, cuando una de sus
listas se acaba, devuelve la otra tal cual, compartida.

::: solucion 3-10-26
:::

**`cons-de-mezcla`.** Los mismos cuatro casos que `mezcla`. Con una lista vacía, `mezcla` devuelve la
otra sin copiarla: 0. En los otros dos, un `cons` y la mezcla del resto: 1 más. Es la misma función que
`comparaciones-de-mezcla` del texto: en `mezcla`, cada comparación pone un elemento con un `cons`.

**`cons-de-ordenada-por-mezcla`.** Con cero o un elemento, `ordenada-por-mezcla` devuelve `l`: ningún
`cons`. Si no, suma tres cosas: los de `repartidas`, $n + 2$ con $n$ elementos; los de ordenar cada
mitad, con la misma función; y los de mezclar las dos mitades ya ordenadas, que se le piden a
`ordenada-por-mezcla`, como hacía `comparaciones-de-ordenada-por-mezcla`. Con `(5 2 8 1 9 3 7)`, 42.

**`primeros-ordenados`, desde un ejemplo.** Con `(5 2 8 1 9 3 7)` y $n = 4$: la mitad es 2; los dos
primeros de `l` ordenados son `(2 5)`, y los dos que siguen, desde `(list-tail l 2)`, que es
`(8 1 9 3 7)`, son `(1 8)`. Su mezcla, `(1 2 5 8)`. Ninguna mitad se copió: las dos llamadas reciben
la misma lista o una cola suya, y un número que dice cuántos elementos mirar.

**El caso base arma un par.** Con $n = 1$, `l` representa solo su primer elemento, pero puede seguir:
en el ejemplo, `(8 1 9 3 7)` con $n = 1$ representa `(8)`. Devolver `l` metería en el resultado
elementos que no le tocan. Por eso `(list (car l))`, un `cons` por elemento: TSPL pregunta justamente
esto. Solo la última cola de la lista tiene un elemento de verdad, y devolverla ahorraría **un** `cons`
en total, como muestran las dos filas de `(list-tail cartas 5)`. `ordenada-por-mezcla`, en cambio,
puede devolver `l` en su caso base, porque `repartidas` le dio una lista que de verdad tiene un
elemento.

**El largo, una vez.** `ordenada-por-mezcla-sin-copiar` calcula `(length l)` y se lo pasa a
`primeros-ordenados`, que desde ahí solo lo parte con `quotient`. Volver a calcular el largo en cada
llamada recorrería cada tramo una vez más: es el cálculo repetido que pide evitar la tarea del curso
COMP 210 de la Universidad Rice de la que sale este ejercicio.

**Cuánto se ahorra.** Con 64 números:

| Lista de 64 | `cons` copiando | `cons` sin copiar |
|---|---|---|
| ordenada | 831 | 256 |
| al azar (`numeros-al-azar`, semilla 2026) | 812 | 369 |

Con $n = 2^k$, repartir cuesta, en cada nivel de la recursión, $n$ pares de las mitades más dos por
cada llamada: en total $n \log_2 n + 2(n - 1)$, 510 con $n = 64$. La versión sin copiar cambia todo
eso por los $n$ pares de los casos base. Las mezclas quedan: son las que arman el resultado, y su
cuenta depende de cómo quedaron las mitades. Con la lista ordenada, cada mezcla de $m$ elementos agota
la primera mitad en $m/2$ pasos, y el total es $n + \frac{n}{2}\log_2 n = 256$.

**Lo que no se ahorra.** TSPL pregunta cuánto trabajo se ahorra de verdad. Los pares, casi todos los
del reparto. Pero `list-tail` sigue caminando con `cdr` hasta la segunda mitad: la mitad de cada tramo,
en cada nivel. Los recorridos bajan a la mitad; los pares que hay que armar, de $n \log_2 n$ a $n$.

**Otras soluciones.** Si `primeros-ordenados` no la usa nadie más, puede ir adentro de
`ordenada-por-mezcla-sin-copiar`, como `define` interno: así queda escondida, como pide esa tarea.
Aquí quedó afuera porque su cuenta la llama para obtener las mitades ordenadas.

```scheme
(define (mezcla a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((<= (car a) (car b)) (cons (car a) (mezcla (cdr a) b)))
        (else (cons (car b) (mezcla a (cdr b))))))

(define (ordenada-por-mezcla-sin-copiar l)
  (define (primeros-ordenados resto n)
    (if (= n 1)
        (list (car resto))
        (let ((mitad (quotient n 2)))
          (mezcla (primeros-ordenados resto mitad)
                  (primeros-ordenados (list-tail resto mitad) (- n mitad))))))
  (if (null? l)
      '()
      (primeros-ordenados l (length l))))

(ordenada-por-mezcla-sin-copiar '(6 1 9 2 7 3))
```

**Referencias.** La mezcla y `repartidas` son de la sección 3.6; la cuenta de sus comparaciones, del
texto de esta sección. La clase 22 de C211 presenta el mismo ordenamiento. El ejercicio 3-10-25
compara la mezcla con los otros ordenamientos.

## Ejercicio 3-10-27 — La φ de Euler mejorada {#ejercicio-3-10-27}

**Ejemplos primero.** $10 = 2 \cdot 5$, y la fórmula da $(2-1)(5-1) = 4$: los coprimos con 10 son 1,
3, 7 y 9. $49 = 7^2$ da $(7-1) \cdot 7 = 42$: de los 49 números, los únicos que comparten un factor con
49 son los 7 múltiplos de 7. Así se lee cada factor: entre 1 y $p^e$ hay $p^{e-1}$ múltiplos de $p$, y
quedan $p^e - p^{e-1} = (p-1)\,p^{e-1}$ coprimos. Para varios primos, los factores se multiplican,
porque $\varphi$ de dos números coprimos es el producto de sus $\varphi$, la propiedad que ya
comprobaban las pruebas del ejercicio 2-7-14 con $\varphi(36) = \varphi(4)\,\varphi(9)$.

**Los casos, desde la factorización.** `phi-de-factorizacion` recorre una lista de pares `(p e)`:

1. **Un ejemplo:** `((2 3) (3 2) (5 1))`, la de 360, tiene que dar 96.
2. **Su estructura:** un primer par, `(2 3)`, y un resto, `((3 2) (5 1))`.
3. **El resultado del resto:** $\varphi$ de $3^2 \cdot 5$, que es $6 \cdot 4 = 24$.
4. **Cómo combinar:** el primer par aporta $(2-1) \cdot 2^{2} = 4$, y $4 \cdot 24 = 96$.

La lista vacía es la factorización de 1, y el producto de ningún factor es 1: $\varphi(1) = 1$, como en
el capítulo 2, porque 1 es coprimo consigo mismo. `expt` eleva; con $e = 1$, $p^0 = 1$, y el par aporta
$p - 1$.

::: solucion 3-10-27
:::

**Lo que miran las pruebas.** Que las dos $\varphi$ coincidan de 1 a 120, con primos, potencias y
números de cinco cifras, y dos propiedades: la de los coprimos, y que la suma de $\varphi(d)$ sobre los
divisores $d$ de un número da el número (para 36: $1 + 1 + 2 + 2 + 2 + 6 + 4 + 6 + 12 = 36$).

**Otras soluciones.** Con un acumulador, como `valor-desde` del ejercicio 3-7-33: el producto se lleva
de un par al siguiente, y el proceso es iterativo.

::: solucion 3-10-27 con-acumulador
:::

Y sin exponentes, desde la lista de factores repetidos de `factores-primos`: un factor seguido de otro
igual aporta $p$, y el último de cada tramo, $p - 1$. Para $24 = 2 \cdot 2 \cdot 2 \cdot 3$:
$2 \cdot 2 \cdot 1 \cdot 2 = 8$. Es la misma fórmula, desplegada: $(p - 1)\,p^{e-1}$ son $e - 1$ veces
$p$ y una vez $p - 1$.

::: solucion 3-10-27 sin-exponentes
:::

**Referencias.** Es el problema 37 de L-99. La factorización viene del ejercicio 3-7-33, que dejó para
esta sección la $\varphi$ a partir de ella; la $\varphi$ por la definición, del 2-7-14. Cuántos pasos
ahorra la versión mejorada lo cuenta el ejercicio 3-10-28.

## Ejercicio 3-10-28 — Comparar las dos φ {#ejercicio-3-10-28}

**Ejemplos primero.** `(mcd 12 18)` divide tres veces: el resto de 12 entre 18 es 12, y los
argumentos se dan vuelta; el de 18 entre 12 es 6; el de 12 entre 6 es 0. `(phi 10)` pide diez mcd,
uno por cada $r$ entre 1 y 10, y suma sus divisiones: 27. `(phi-mejorada 360)` factoriza: el 2 divide
tres veces (un `remainder` y un `quotient` cada vez), el 2 deja de dividir (un `remainder`), el 3 divide
dos veces, el 3 y el 4 dejan de dividir, y el 5 divide una vez: 15.

**Qué se cuenta.** Una división es un `remainder` o un `quotient`, como en la solución del ejercicio
3-7-33. Las otras partes de cada función no dividen: `coprimos?` compara con `=`, agrupar los factores
compara con `equal?`, la fórmula de $\varphi$ multiplica, y `interseccion` y `maximo` comparan. Por eso
cada cuenta mira solo la parte que divide.

**Cada cuenta, gemela de su función.**

- `divisiones-de-mcd` tiene los dos casos de `mcd`: con `b` en 0, nada; si no, una división y las de
  la llamada que sigue. Calcula el resto para saber con qué seguir, como hace `mcd`.
- `divisiones-de-phi` es la gemela de `coprimos-hasta`: sus dos casos con resto se juntan en uno,
  porque `coprimos?` divide lo mismo dé lo que dé.
- `divisiones-de-factores-desde` tiene los tres casos de `factores-desde`: con `n` en 1, nada; si `d`
  divide, dos divisiones (el `remainder` que pregunta y el `quotient` que divide) y las del cociente;
  si no, una y las del candidato siguiente.
- `divisiones-de-mcd-por-divisores` suma las de los divisores de `a` y los de `b`: un `remainder` por
  cada candidato de 1 al número.

::: solucion 3-10-28
:::

**La comparación.** Las dos $\varphi$, contando divisiones:

| $m$ | `phi` | `phi-mejorada` |
|---|---|---|
| 10 | 27 | 7 |
| 360 | 1 882 | 15 |
| 10 800 $= 2^4 \cdot 3^3 \cdot 5^2$ | 86 106 | 21 |
| 65 536 $= 2^{16}$ | 670 338 | 32 |
| 10 007, primo | 92 364 | 10 007 |

Con un número de factores chicos, la mejora es enorme: 21 divisiones contra más de ochenta y seis mil.
Con un primo, en cambio, `factores-primos` prueba todos los candidatos de 2 a $m$, y la mejora es solo
de unas nueve veces: el factor $\log m$ de cada mcd. El costo de `phi-mejorada` no depende del tamaño de
$m$ sino de su factor primo más grande. Los `factores-rapidos` del ejercicio 3-7-33, que prueban
candidatos solo hasta la raíz, resolverían el 10 007 con 50 divisiones.

**Euclides contra los divisores.** Es la conjetura que dejó el ejercicio 3-8-19: `mcd-por-divisores`
prueba cada candidato hasta cada número, $a + b$ divisiones, 1 533 para 1071 y 462; Euclides divide 3
veces. El peor caso de Euclides son dos números de Fibonacci seguidos: `(mcd 89 55)` divide 9 veces, y
cada dos pasos el resto baja a menos de la mitad, así que crece como el logaritmo.

**`phi` hace un mcd por número.** Lo anticipaba la solución del ejercicio 2-7-14: $m$ mcd, cada uno de
unas pocas divisiones, del orden de $\log m$. En total, del orden de $m \log m$: más que lineal.

**Otras soluciones.** Las cuentas como procesos iterativos, con un `let` con nombre que lleva las
divisiones hechas, como `mcd-iterativo` del ejercicio 2-6-18. Y la de los divisores, en forma cerrada:
como cada candidato cuesta un `remainder`, son $a + b$ sin recorrer nada.

::: solucion 3-10-28 de-cola-y-con-formula
:::

**Lo que Verificar no ve.** Que la cuenta recorra los mismos casos que la función: la forma cerrada
`(+ a b)` da los mismos números, y las pruebas no pueden distinguirla.

**Referencias.** Es el problema 38 de L-99, que compara las dos $\varphi$ midiendo tiempos; aquí se
cuentan divisiones. La $\varphi$ por la definición es la del ejercicio 2-7-14; la mejorada, la del
3-10-27; el mcd de Euclides, del 2-6-18, y el mcd por divisores, del 3-8-19.

## Ejercicio 3-10-29 — Tiempo y espacio de concatenar {#ejercicio-3-10-29}

**Ejemplos primero.** `(intervalo-al-final 1 4)` arma `(1)` con un `list`, después concatena `(1)` con
`(2)`, `(1 2)` con `(3)` y `(1 2 3)` con `(4)`: cada paso copia todo lo anterior y agrega un par,
$1 + 2 + 3 + 4 = 10$ `cons`. `(rotada-de-a-uno '(a b c d e) 2)` copia dos veces el resto de cuatro
elementos y agrega el primero: $5 + 5 = 10$. `(primeros-de-cola 4 l)` pasa a `con-ultimo` listas de
0, 1, 2 y 3 tomados: otra vez 10. Con una lista de 100 elementos, `intervalo` hace 100 `cons`, y
`intervalo-al-final`, 5 050.

**Las cuentas, gemelas.** Cada una tiene los casos de su función, y donde la función llama a
`concatenada` o a `con-ultimo`, la cuenta llama a `cons-de-concatenada` o a `cons-de-con-ultimo`, del
texto. Como esas cuentas solo dependen del largo, se les puede pasar otra lista del mismo largo, como
hacía `cons-de-reversa`:

- en `cons-de-intervalo-al-final`, `(intervalo m (- n 1))` en lugar de
  `(intervalo-al-final m (- n 1))`, que costaría un recorrido cuadrático en cada paso; y 1 más por el
  par de `(list n)`;
- en `cons-de-rotada-de-a-uno`, la misma `l` en lugar de la rotada, porque rotar no cambia el largo;
- en `cons-de-primeros-sobre`, `(cons (car l) tomados)`, del largo que deja `con-ultimo`.

::: solucion 3-10-29
:::

**Las recurrencias.** Con $L$ el largo del intervalo, $C(0) = 0$ y $C(L) = C(L - 1) + L$: es la de
`reversa`, y da $\frac{L(L+1)}{2}$. Rotar $k$ veces una lista de $n$ cuesta $k \cdot n$: rotarla
entera, $n^2$; el ejercicio 3-3-15 la partía en dos y la concatenaba una sola vez, del orden de $n$.
`primeros-de-cola` es la suma de siempre, $\frac{n(n+1)}{2}$: el ejercicio 3-7-32 la había escrito
como fórmula, y ahora la cuenta gemela la confirma. El proceso de `primeros-de-cola` es iterativo y
aun así cuadrático: llamar en cola no dice nada del trabajo de cada paso.

**Concatenar de dos maneras, en tiempo.** `concatenada` hace $n$ `cons` y $n + 1$ llamadas, con $n$
el largo de `l1`; `concatenada-iterativa` da vuelta `l1` y la vuelve a dar vuelta sobre `l2`: $2n$
`cons` y $2(n + 1)$ llamadas a `invertida-sobre`. MacLennan pregunta qué pasa si una llamada cuesta
más que un `cons`, o menos. Si una llamada cuesta $c$ y un `cons` $k$, la recursiva cuesta
$(n + 1)c + nk$ y la iterativa $2(n+1)c + 2nk$: el doble, sea cual sea la relación entre $c$ y $k$.

**Y en espacio.** La recursiva deja $n$ `cons` pendientes: en el momento de más, $n$ registros de
activación esperando. La iterativa no deja nada pendiente, pero arma $n$ pares que solo sirven para
recorrer `l1` al revés y después se descartan. Las dos ocupan espacio de más del orden de $n$, una en
la pila y la otra en pares; la iterativa no gana espacio, y tarda el doble.

**Las dos reversas, en espacio.** `reversa` arma $\frac{n(n+1)}{2}$ pares y deja $n$ en el
resultado: descarta $\frac{n(n-1)}{2}$, porque cada `con-ultimo` copia la reversa del resto y la copia
anterior queda sin uso. Y deja hasta $n$ operaciones pendientes. `invertida` arma $n$ pares, todos del
resultado, y no deja nada pendiente. `concatenada` arma $n$ pares, todos del resultado, y deja $n$
pendientes.

**Otras soluciones.** Cada cuenta en forma cerrada, con el largo: son las fórmulas de la solución, y
dan los mismos números.

::: solucion 3-10-29 con-formulas
:::

**Lo que Verificar no ve.** Que la cuenta recorra los casos de su función: las fórmulas pasan las
mismas pruebas. La gemela es la que muestra de dónde sale la fórmula; la fórmula es lo que se
demuestra después, por inducción, en la sección 6.8.

**Otras funciones del capítulo.** MacLennan propone analizar otras a elección. `largo` y `copia`
hacen un paso por elemento: lineales. `sin-repetidos` (3-8-01) recorre el resto con `sin-todos` por
cada elemento: cuadrática, como `todos-distintos?`, que cuenta el ejercicio 3-10-30. `empaquetada`
(3.5) hace una comparación por elemento: lineal.

**Referencias.** Las tres funciones son de los ejercicios 3-6-35, 3-7-29 y 3-7-32, que dejaron estas
cuentas para esta sección; `reversa`, `invertida` y sus cuentas, del texto, «Contar en lugar de
cronometrar».

## Ejercicio 3-10-30 — El costo de los conjuntos {#ejercicio-3-10-30}

**Qué es una comparación.** `pertenece-ordenada?` pregunta `=` y, si no son iguales, `>`; contar
cada pregunta daría hasta el doble. Aquí se cuenta una por elemento mirado, como cuando se compara una
carta con otra y se sabe si es menor, igual o mayor. Contar las dos preguntas multiplicaría algunas
cuentas por algo entre 1 y 2, y no cambiaría cómo crecen: el texto ya mostró que las constantes no
cambian el orden.

**Ejemplos primero.** Buscar el 5 en `(1 3 7 9)` mira el 1, el 3 y el 7, y se detiene: 3
comparaciones; `pertenece?` miraría los cuatro. `(interseccion '(1 2 3) '(4 5 6 7))` busca cada uno de
los tres en los cuatro, sin encontrarlos: 12. `(interseccion-ordenada '(1 3 5 7) '(3 4 5))` compara 1
con 3, 3 con 3, 5 con 4, 5 con 5, y `b` se acaba: 4.

**Cada cuenta, gemela de su función.**

- `comparaciones-de-pertenece-ordenada` tiene los cuatro casos de `pertenece-ordenada?`: la lista
  vacía no compara; encontrarlo o pasarse cuesta 1 y termina; seguir cuesta 1 más las del resto.
- `comparaciones-de-interseccion`: `interseccion` busca cada elemento de `a` en `b`, lo encuentre o
  no. Sus dos casos recursivos comparan lo mismo, y la cuenta los junta: las de buscar el primero, más
  las del resto. Llama a `comparaciones-de-pertenece`, como `interseccion` llama a `pertenece?`.
- `comparaciones-de-interseccion-ordenada` suma 1 en cada uno de sus tres casos con comparación.
- `comparaciones-de-todos-distintos`: si el primero está en el resto, la búsqueda que lo encontró es
  la última; si no, se sigue con el resto. Para saber en qué caso está, llama a `pertenece?`.

::: solucion 3-10-30
:::

**La conjetura de la sección 3.8, comprobada.** Con los cien pares y los cien impares de 1 a 200,
`interseccion` hace $100 \cdot 100 = 10\,000$ comparaciones, e `interseccion-ordenada`, 199: cada
comparación descarta el menor de los dos primeros, y en $199$ pasos se acaba una lista. En general, a
lo sumo $n + m$, porque cada paso avanza al menos una. `union-ordenada` da exactamente los mismos pasos
que `interseccion-ordenada`: solo cambia qué hace con cada elemento.

**La tabla del texto, fila por fila.** Las pruebas comparan cada cuenta con su fórmula:

| Operación | Peor caso | Cuenta |
|---|---|---|
| `pertenece?` | el buscado no está | $n$ |
| `pertenece-ordenada?` | el buscado es mayor que todos | $n$; si es menor que alguno, se detiene ahí |
| `interseccion`, `union`, `diferencia` | conjuntos disjuntos | $n \cdot m$ |
| `interseccion-ordenada`, `union-ordenada` | los elementos se alternan | hasta $n + m$ |
| `todos-distintos?` | sin repetidos | $\frac{n(n-1)}{2}$ |

**Mejor caso.** `pertenece?` encuentra el buscado en la primera posición: 1, sea cual sea $n$. En
`interseccion`, en cambio, ni el mejor caso es bueno: los elementos de `a` son distintos, así que, si
todos están en `b`, se encuentran en posiciones distintas, y la suma es al menos
$1 + 2 + \cdots + n = \frac{n(n+1)}{2}$. MacLennan deja el caso de un `a` más largo que `b`: con $m$
elementos en `a` y $n < m$ en `b`, a lo sumo $n$ se encuentran, y los otros $m - n$ recorren todo `b`.
El mejor caso es $\frac{n(n+1)}{2} + (m - n)\,n$: con `(1 2 3 4 5 6)` y `(1 2 3)`, $6 + 9 = 15$.

**`todos-distintos?`.** La conjetura del ejercicio 3-8-03 era $\frac{n(n-1)}{2}$ sin repetidos, una
comparación si los dos primeros son iguales, y casi lo mismo que sin repetidos si el repetido está al
final. La cuenta lo confirma: 45 con diez elementos distintos, 1 con dos iguales adelante, y 15 con
`(1 2 3 4 5 5)`, cuyo total sin repetidos sería 15 también.

**Las tres uniones.** Con conjuntos disjuntos de $n$ y $m$ elementos, la del texto busca cada
elemento de `a` en `b`: $n \cdot m$. `union-por-agregado` busca cada elemento de `b` en un `a` que
crece: $n + (n + 1) + \cdots + (n + m - 1)$. `union-sin-recursion` junta las dos listas y le quita los
repetidos a una lista de $n + m$: $\frac{(n+m)(n+m-1)}{2}$. Con 3 y 4 elementos: 12, 18 y 21. La del
texto hace menos, y la que parecía más corta de escribir hace más: el ejercicio 3-8-06 dejaba la
pregunta para esta sección.

**Subconjunto.** `subconjunto?` se detiene en el primer elemento que no está, pero para saber que no
está lo busca en todo `b`; y si todos están, paga $1 + 2 + \cdots$. `subconjunto-ordenado?` recorre
las dos listas una vez, juntas, y puede responder `#f` con una sola comparación, cuando el primero de
`a` es menor que el de `b`.

**La representación con repetidos.** `agregado` pregunta antes de agregar: lineal. MacLennan propone
otra representación, en la que agregar es un `cons`, sin preguntar: constante. Pero la lista crece con
cada repetido, y todas las demás operaciones recorren una lista más larga que el conjunto. Cuál
conviene depende de cuántas veces se agrega y cuántas se busca, y de cuántos repetidos llegan.

**Otras soluciones.** Una búsqueda que devuelve la respuesta y la cuenta juntas, en el par
`(respuesta . comparaciones)`: `todos-distintos?` la usa para saber si encontró el primero y cuánto le
costó, con una sola búsqueda por elemento.

::: solucion 3-10-30 con-pares
:::

**Referencias.** `pertenece-ordenada?` es del ejercicio 3-2-20, que dejó para esta sección la
comparación con `pertenece?`; `todos-distintos?`, del 3-8-03; las tres uniones, del 3-8-06; las dos
inclusiones, del 3-8-07. El ejercicio 3-10-31 hace lo mismo con las tablas de la sección 3.9.

## Ejercicio 3-10-31 — El costo de las tablas {#ejercicio-3-10-31}

**Qué se cuenta.** Cada par de la tabla que una operación mira es una comparación con `equal?`. Es el
paso que acompaña al trabajo: entre una comparación y la siguiente hay un `car`, un `cdr` y, a lo
sumo, un `cons`, que tardan siempre lo mismo.

**Ejemplos primero.** Con la tabla `((a . 1) (b . 2) (c . 3))`:

- `(valor-de 'c tabla 0)` mira los tres pares: 3 comparaciones. `(valor-de 'a tabla 0)`, una.
  `(valor-de 'z tabla 0)`, que no está, mira los tres y devuelve 0: 3.
- `(sobrescrita 'b 20 tabla)` mira `a` y `b`, y ahí se detiene: 2. Con una clave que no está, mira los
  tres antes de agregar el par al final: 3.
- `(frecuencias '(a b a))` anota desde el final: la última `a` en la tabla vacía (0 comparaciones),
  la `b` en `((a . 1))` (una para buscarla y otra para sobrescribirla: 2), y la primera `a` en
  `((a . 1) (b . 1))`, que la encuentra enseguida (1 y 1: 2). En total, 4.

**Las cuentas de una búsqueda.** `comparaciones-de-valor-de` es la gemela de `valor-de`, como
`comparaciones-de-sin-clave` del modelo: la tabla vacía no compara nada (0), el par de la clave es la
última comparación (1), y cualquier otro par es una comparación más las del resto. Recibe también
`por-omision`, aunque no lo use, para que se llame igual que la función que mide.
`comparaciones-de-sobrescrita` tiene los mismos tres casos, porque `sobrescrita` se detiene en el
mismo par que `valor-de`: lo que cambia es lo que hace ahí, no cuánto mira.

**Las cuentas de `frecuencias`.** El diseño en cuatro pasos, sobre la recursión de `frecuencias`:

1. **Un ejemplo.** `(a b a)`, que hace 4 comparaciones.
2. **El resto.** `(b a)`.
3. **La cuenta del resto.** `(comparaciones-de-frecuencias '(b a))` es 2.
4. **Cómo combinar.** Falta anotar la primera `a` en la tabla del resto, `((a . 1) (b . 1))`:
   `anotada` busca con `valor-de` y sobrescribe con `sobrescrita`, 1 + 1. Se suma 2: 4.

La tabla del resto se pide a `frecuencias`, como `comparaciones-de-ordenada-por-mezcla` pide las
mitades ordenadas a `ordenada-por-mezcla`.

**Las cuentas de `frecuencias-por-conteo`.** La función hace dos cosas, y su cuenta suma las dos:
`sin-repetidos` compara cada primero con todo su resto (las comparaciones de `sin-todos`, una por
elemento) y sigue con el resto sin esas copias; `cuentas` recorre el texto entero una vez por cada
palabra distinta (las de `apariciones`, también una por elemento).

**Las cuentas de `figura?`.** Sus cuatro casos, cada uno con su cuenta: la libreta vacía no mira
nada; si el primer nombre es el buscado, o ya es mayor, mira ese par y termina; si no, mira ese par y
sigue.

::: solucion 3-10-31
:::

**Las fórmulas.** Con un texto de $n$ palabras **todas distintas**, la palabra que se anota cuando ya
se anotaron $k$ no está en la tabla, que tiene $k$ pares: `valor-de` y `sobrescrita` miran los $k$.

$$F(n) = \sum_{k=0}^{n-1} 2k = n(n-1)$$

Con $n$ veces **la misma** palabra, la tabla tiene un solo par, y cada anotación, salvo la primera,
hace 2: $2(n-1)$, lineal. `frecuencias-por-conteo` hace, con palabras distintas,
$(n-1) + (n-2) + \cdots + 0 = \frac{n(n-1)}{2}$ para quitar repetidos y $n \cdot n$ para contar:
$\frac{n(n-1)}{2} + n^2$. Con una sola palabra repetida, $(n-1) + n = 2n - 1$. Las pruebas comparan
las cuentas con estas fórmulas para varios $n$.

**La tabla del texto se confirma.** En la sección «Conjuntos y tablas», `valor-de`, `sobrescrita` y
`sin-clave` hacen **hasta $n$** comparaciones: exactamente $n$ con una clave que no está, y $p$ con
una que está en el lugar $p$. Las dos frecuencias hacen del orden de (palabras del texto) ×
(palabras distintas): con un texto de 60 palabras de un vocabulario de 6, `frecuencias` hace 408
comparaciones, menos que $2 \cdot 60 \cdot 6 = 720$, y `frecuencias-por-conteo`, 564. Las dos son
cuadráticas cuando casi todas las palabras son distintas, y lineales con un vocabulario fijo: es la
conjetura de la sección 3.9 («¿Cuál de las dos versiones trabaja menos?»), ahora contada. Ninguna de
las dos gana siempre: con palabras distintas, `frecuencias` hace $n(n-1)$ y la otra unas
$\frac{3}{2}n^2$; con una palabra repetida, $2(n-1)$ contra $2n-1$.

**La libreta ordenada.** Con diez nombres, `b d f h j l n p r t`, y los once nombres que no están
(`a`, `c`, …, `u`), `figura?` mira 1, 2, 3, …, 10 y 10 pares: 65 en total, unos 6 por búsqueda.
La búsqueda que no aprovecha el orden, que es `valor-de`, mira siempre los 10: 110. Es la conjetura
de la solución del ejercicio 3-9-14: la búsqueda que corta recorre en promedio la mitad de la
libreta, y la otra la recorre entera. La mitad de $n$ sigue siendo lineal: con el doble de nombres,
el doble de trabajo. Y hay una trampa: por cada par, `figura?` hace **dos** comparaciones, `equal?` y
`nombre-anterior?`, y `valor-de` una sola. Contando comparaciones, y no pares, la búsqueda que corta
solo gana con un nombre que no está y cuyo lugar cae en la primera mitad; con uno que está,
nunca. Una búsqueda que de verdad descarta la mitad en cada paso necesita otra forma de guardar
la libreta: el árbol de búsqueda de la sección 4.3.

**Lo que Verificar no ve.** Las pruebas comparan números. Una cuenta escrita con `length` en lugar de
una gemela, como `(length tabla)` para una clave que no está, acierta en algunos casos y no en otros:
las pruebas con la clave en el medio la descubren. Pero una cuenta que llega al mismo número por otro
camino, como la alternativa, también pasa.

**Otras soluciones.** `comparaciones-de-frecuencias` llama a `frecuencias` para cada sufijo del texto,
y así repite el trabajo que mide. La alternativa lleva el par `(tabla . comparaciones)`, en una sola
recursión: `frecuencias-contada` recibe del resto la tabla y su cuenta, y suma las de la anotación
nueva, el doble de las de `valor-de`, porque `sobrescrita` mira los mismos pares. En las otras
cuentas, las comparaciones de `sin-todos` y `apariciones` son el largo de la lista que recorren, y se
escriben con `length`.

::: solucion 3-10-31 contadas
:::

**Las filas para clasificar.** Cada una nombra el ejercicio de la sección 3.9 que dejó la cuenta
pendiente:

- **`valor-de` con el dominio** (MacLennan 4.81). Preguntar antes si la clave está en el dominio
  agrega dos pasadas: `dominio` y `pertenece?`. El triple de trabajo, el mismo orden.
- **`sin-clave`** (MacLennan 4.88) es lineal, como `valor-de`, y además copia los pares que saltea.
- **Una sobrescritura de tiempo constante** (MacLennan 4.90): `extendida`. `valor-de` encuentra el
  par nuevo, porque se detiene en el primero, y el viejo queda tapado. Es la sobrescritura de
  `sobrescrita-adelante` del texto sin el `sin-clave`: no compara nada, pero la tabla crece con cada
  par tapado, y con ella las búsquedas de las claves que no se tocaron.
- **`frecuencias` con sobrescritura gratis** (MacLennan 4.82). Aun si sobrescribir no costara nada,
  cada palabra se **busca** en una tabla de hasta $n$ pares: $\frac{n(n-1)}{2}$, la mitad de antes,
  del mismo orden.
- **La lluvia de cada mes** (ejercicio 3-9-05). La versión que recorre la tabla pregunta `member` en
  cada uno de los doce pares, y cada `member` mira la lista de meses pedidos; la que recorre los meses
  busca cada uno en la tabla con `valor-de`. Contando las comparaciones con `equal?`:

  | Meses pedidos | Sobre la tabla | Sobre los meses |
  |---|---|---|
  | `(enero)` | 12 | 1 |
  | `(diciembre)` | 12 | 12 |
  | `(enero febrero marzo)` | 33 | 6 |
  | `(octubre noviembre diciembre)` | 33 | 33 |
  | los doce, en orden | 78 | 78 |
  | `(brumario enero)` | 24 | 13 |

  Con la tabla fija, las dos son lineales en la cantidad de meses pedidos. La que recorre los meses
  nunca hace más con meses distintos de la tabla (la otra hace siempre lo que esta hace en su peor
  caso), y hace mucho menos cuando se piden los
  primeros meses del año; empatan cuando se piden los últimos. Un mes que no está, como `brumario`,
  le cuesta doce comparaciones.
- **El cajón de medias** (ejercicio 3-9-10). Con la lista de colores, agregar una media es un `cons`,
  constante, y contar las de un color recorre todo el cajón; con la tabla, agregar es `anotada`,
  lineal en los colores distintos, y contar es una búsqueda en esa misma tabla, más corta que el
  cajón. Cuál conviene depende de qué se hace más seguido.
- **La libreta** (ejercicio 3-9-14): lineal, como se contó arriba.
- **Fusionar resúmenes** (ejercicio 3-9-15). Con los dos ordenados, `fusionados` descarta al menos un
  par por paso: a lo sumo $2n$ pasos, lineal. La alternativa `por-insercion` vuelve a recorrer el
  resumen desde el principio por cada par: cuadrática, como `anotada`.
- **Los salarios** (ejercicio 3-9-23). Cada uno de los $n$ empleados busca su tarjeta entre $n$: hasta
  $n \cdot n$, cuadrático, contra los $n$ pasos del recorrido parejo del ejercicio 3-5-39, que tenía
  las dos listas alineadas.
- **La superposición** (ejercicio 3-9-28). `superpuesta` sobrescribe cada par de `f` en una tabla que
  ya tiene los de `g`: con dos tablas de $n$ pares sin claves en común, entre $n$ y $2n$ comparaciones
  por par, cuadrático. `superpuesta-con-append` no compara nada: copia los $n$ pares de `f`, lineal, y
  deja pares tapados.

**Referencias.** Las operaciones son las del ejemplo `3-9-actualizar` y las frecuencias, del ejemplo
`3-9-frecuencias`. El ejercicio 3-10-30 cuenta las operaciones de conjuntos de la sección 3.8, y la
sección 4.3 busca en un árbol, donde cada comparación descarta una rama entera.

## Ejercicio 3-10-32 — El costo del producto cartesiano {#ejercicio-3-10-32}

**Ejemplos primero.** Con `(1 2 3)` y `(a b)`:

- `producto-de-conjuntos` llama a `pares-delante` una vez por cada número, y cada llamada hace un
  `cons` por cada letra: $3 \cdot 2 = 6$. El producto del resto, que recibe como `resto`, queda al
  final sin copiarse.
- `producto-cartesiano` también hace 2 `cons` por número para distribuirlo, `((1 a) (1 b))`, pero
  después `concatenada` **copia** esa lista para pegarla delante del producto del resto: 2 más. En
  total, $3 \cdot (2 + 2) = 12$.

**Qué se cuenta.** Los `cons` que arman la columna de la lista resultado. Cada par `(x y)` cuesta
otros dos, los de `list`, en las dos versiones por igual: contarlos sumaría $2nm$ a las dos cuentas
sin cambiar la comparación.

**Las cuentas.** Cada una es la gemela de su función:

- `cons-de-distribuido-a-izquierda` y `cons-de-pares-delante` suman 1 por cada elemento de la
  segunda lista; `pares-delante` no recorre `resto`, y su cuenta tampoco.
- `cons-de-producto-cartesiano` suma, para el primer elemento, los `cons` de distribuirlo y los de
  concatenarlo, más los del resto. `cons-de-concatenada`, del texto, solo depende de su primera
  lista: como en `cons-de-reversa`, la segunda no hace falta, y se le pasa la vacía en lugar del
  producto del resto, que la cuenta no necesita calcular.
- `cons-de-producto-de-conjuntos` suma los de `pares-delante` para el primero, más los del resto.

::: solucion 3-10-32
:::

**Las recurrencias.** Con $|a| = n$ y $|b| = m$, si $P(n)$ son los `cons` de `producto-cartesiano` y
$Q(n)$ los de `producto-de-conjuntos`:

$$P(0) = 0, \quad P(n) = P(n-1) + 2m \qquad Q(0) = 0, \quad Q(n) = Q(n-1) + m$$

Desplegadas, $P(n) = 2nm$ y $Q(n) = nm$. La versión que concatena hace **el doble**: es la conjetura
que dejó la solución del ejercicio 3-8-23 («este los pone directamente delante»), ahora contada. Pero
el doble de $nm$ crece como $nm$: con dos conjuntos de $n$ elementos, las dos son cuadráticas, y con
el doble de elementos las dos trabajan el cuádruple. Como las dos pasadas de la sección 3.7 (elevar
al cuadrado e invertir), la concatenación cambia la constante, no el orden.

**Por qué ninguna puede ser mejor que $nm$.** El producto tiene $nm$ pares, y cada uno necesita al
menos su `cons` en la lista. `producto-de-conjuntos` hace exactamente uno por par: la última prueba
lo comprueba con `length`. Es la observación de las coberturas en la sección «Recursión en árbol»:
un proceso que tiene que **producir** todos los resultados no puede ser más rápido que su cantidad.

**La fuente.** MacLennan compara otras dos implementaciones: en su libro un conjunto no tiene un
orden en que recorrerlo, y las dos lo recorren sacando cada vez el mínimo, o después de ordenarlo.
Aquí un conjunto es una lista, que ya se recorre con `car` y `cdr`. El ejercicio adapta su pregunta
a las dos versiones del curso: la que concatena y la que antepone.

**Otras soluciones.** Una vez resueltas las recurrencias, las cuentas se escriben con la forma
cerrada, a partir de los largos. Sirven para calcular, pero no explican de dónde sale la fórmula: las
gemelas sí.

::: solucion 3-10-32 forma-cerrada
:::

**Referencias.** `producto-cartesiano` es del ejercicio 3-6-20, y `producto-de-conjuntos`, del
3-8-23. `producto-de-listas`, del 3-6-20, concatena del mismo modo con `antepuestos-uno-por-uno`.

## Ejercicio 3-10-33 — Una estrategia lenta {#ejercicio-3-10-33}

**Ejemplos primero.** Si el vecino juega `(baja baja mantiene)`:

- La primera semana no hay historia: empate en 0, y la mayoría mantiene.
- La segunda, la historia es `(baja)`: baja.
- La tercera, `(baja baja)`: baja.

Las jugadas son `(mantiene baja baja)`. Para decidir, `mayoria` cuenta las `baja` de la historia con
`apariciones`, después las `mantiene`, y compara las dos cuentas: con una historia de $k$ jugadas,
$k + k + 1$ comparaciones. Las tres semanas hacen $1 + 3 + 5 = 9$.

**Dónde está el trabajo repetido.** La semana $k$ vuelve a contar las $k - 1$ jugadas que ya había
contado la semana anterior, más una. Lo único que se necesita de la historia son dos números: cuántas
veces bajó el vecino y cuántas mantuvo. Se llevan como acumuladores, como en la sección 3.7.

**`jugadas-con-conteos`.** Un auxiliar `respuestas-con-conteos` recibe las dos cuentas y las jugadas
que faltan:

- sin jugadas, no hay respuestas;
- si no, la respuesta de esta semana sale de comparar las dos cuentas, y la jugada del vecino suma
  uno a la suya para las semanas siguientes.

La función empieza con las dos cuentas en 0.

**Las cuentas.** `comparaciones-de-mayoria` suma las de los dos `apariciones`, una por jugada de la
historia, más la del `>`. `comparaciones-de-respuestas-por-mayoria` tiene la forma de
`respuestas-por-mayoria`: la mayoría de esta semana más las de las siguientes, con la historia
alargada. En la versión con conteos, cada semana hace un `>` para responder y un `equal?` para saber
qué cuenta crece: 2, en cualquiera de las dos ramas.

::: solucion 3-10-33
:::

**Las recurrencias.** Si $M(n)$ son las comparaciones de la mayoría en $n$ semanas, la semana $n$
agrega $2(n-1) + 1$:

$$M(n) = M(n-1) + 2n - 1, \quad M(0) = 0 \qquad\Rightarrow\qquad M(n) = 1 + 3 + \cdots + (2n-1) = n^2$$

La suma de los primeros $n$ impares es $n^2$: se ve apilando cuadrados, cada uno con una escuadra de
$2n - 1$ casillas más que el anterior. Con conteos, $C(n) = C(n-1) + 2$: $C(n) = 2n$. En un juego de
cien semanas, 10 000 comparaciones contra 200; con mil, un millón contra 2 000. La mayoría es lenta
porque es cuadrática, no porque cada semana sea cara.

**Una ambigüedad.** El enunciado no dice qué hacer con un empate ni en la primera semana; la mayoría
mantiene en los dos casos, y la versión con conteos tiene que hacer lo mismo para dar las mismas
jugadas: `(> bajas mantenidas)` y no `>=`. La prueba del empate lo verifica.

**Otras soluciones.** Alcanza con un solo acumulador: la ventaja, cuántas veces más bajó que mantuvo,
que sube o baja de a uno. La mayoría baja cuando la ventaja es positiva. Las cuentas de la
alternativa son las formas cerradas, $n^2$ y $2n$.

::: solucion 3-10-33 diferencia
:::

**Con más jugadas.** En un juego de cuatro jugadas que se ganan en ronda, como una versión ampliada de
piedra, papel y tijera, la mayoría tendría que contar cada una de las cuatro en toda la historia:
$4(k-1)$ comparaciones en la semana $k$, el doble que aquí, y el mismo orden cuadrático. La versión
con conteos llevaría cuatro cuentas: una tabla de frecuencias de cuatro claves, como la de la sección
3.9, que se actualiza en un paso por semana si las claves son pocas y fijas.

**Referencias.** Las pruebas sortean las jugadas del vecino con `aleatorio` y una semilla, de la
biblioteca del curso. La tabla de ganancias de dos comercios es la del ejercicio 3-9-04.

## Ejercicio 3-10-34 — Fuerza bruta {#ejercicio-3-10-34}

**Ejemplos primero.** `"hola"` cifrada con 3 es `"krod"`. La fuerza bruta prueba las claves en orden:
con 0 da `"hola"`, con 1 `"ipmb"`, con 2 `"jqnc"`, y con 3 `"krod"`, que coincide. Probó 4 claves.
Si el mensaje no es ninguna cifra del original, como `"chau"` para `"hola"`, prueba las 26 y responde
`#f`.

**Probar en orden.** Las claves van de 0 a 25, así que el recorrido es sobre los números, como el
`intervalo` de la sección 3.6, con un auxiliar que recibe la clave que toca probar:

- pasada la 25, ninguna sirvió: `#f`;
- si cifrar el original con `k` da el mensaje, la respuesta es `k`;
- si no, se prueba desde `k + 1`.

`claves-probadas` es su gemela: 0 cuando no queda nada por probar, 1 cuando la clave sirve (es la
última que se prueba), y una más que las siguientes en el otro caso.

**Sin probar.** Una letra original y su cifrada dicen la clave: la cifrada está $k$ lugares después,
dando la vuelta al llegar a la `z`. Es la resta de sus códigos, módulo 26: `(clave-de-un-par #\x #\a)`
es 3, porque de la `x` se pasa a `y`, `z` y `a`. `modulo` da siempre un resultado entre 0 y 25,
aunque la resta sea negativa.

::: solucion 3-10-34
:::

**Cuánto trabaja cada una.** La cantidad de claves que prueba la fuerza bruta no depende del
mensaje: a lo sumo 26, constante. Pero cada clave probada cifra el original entero: con un mensaje
de $L$ caracteres, hasta $26L$ caracteres corridos, lineal en el largo. `clave-de-un-par` no mira el
mensaje: dos códigos, una resta y un módulo, constante. Conocer un solo par de letras rompe el
cifrado de César sin buscar nada.

**El tamaño de la clave.** La fuerza bruta es posible porque hay solo 26 claves. Si la clave fuera una
lista de $m$ corrimientos, que se aplican por turno a las letras del mensaje (el primero a la primera
letra, el segundo a la segunda, y al terminar la lista se vuelve a empezar), habría $26^m$ claves:

| $m$ | Claves posibles |
|---|---|
| 1 | 26 |
| 2 | 676 |
| 4 | 456 976 |
| 10 | 141 167 095 653 376 |

Cada corrimiento más multiplica las claves por 26: exponencial. A un millón de pruebas por segundo,
diez corrimientos llevan más de cuatro años. La fuente pregunta lo mismo para un codificador que
suma a cada código un número entero, sin dar la vuelta: con una clave de $d$ cifras decimales, hay
$10^d$ claves.

**Lo que Verificar no ve.** Las pruebas comparan valores. Una `clave-por-fuerza-bruta` que use
`clave-de-un-par` con la primera letra acierta en muchos casos, pero no con un mensaje que no es una
cifra del original: las pruebas con `"chau"` la descubren. Que `clave-de-un-par` no recorra el mensaje
no se puede comprobar: recibe solo dos caracteres.

**Otras soluciones.** En lugar de cifrar el original con cada clave, descifrar el mensaje y compararlo
con el original. Como cifrar con $k$ es una correspondencia uno a uno, las dos preguntas tienen la
misma respuesta, y el trabajo es el mismo.

::: solucion 3-10-34 descifrando
:::

**Referencias.** `cifrada` y `descifrada` son del ejercicio 3-5-37. El ejercicio 3-9-31 rompe un
cifrado de sustitución con las frecuencias de las letras, otra manera de no probar todas las claves.

## Ejercicio 3-10-35 — Un histograma ordenado por selección {#ejercicio-3-10-35}

**Ejemplos primero.** Con las frutas `(manzana pera uva kiwi)` y los ocho votos del enunciado, el
histograma es `((manzana . 0) (pera . 3) (uva . 4) (kiwi . 1))`. El mayor es `(uva . 4)`; sin él, el
mayor es `(pera . 3)`, y así: `((uva . 4) (pera . 3) (kiwi . 1) (manzana . 0))`. Para encontrar el
primer mayor se comparan 3 veces dos cuentas; el segundo, entre tres casilleros, 2; después 1 y 0: 6
comparaciones.

**`casillero-mayor`** es el molde «máximo» de `minimo`, del ejercicio 3-4-01, sobre las cuentas: un
casillero solo es el mayor; si hay más, se compara el primero con el mayor del resto. Los empates
piden cuidado: el del resto gana solo si su cuenta es **estrictamente** mayor, y así, entre dos
iguales, queda el que está primero.

**`ordenado-por-cuenta`** es `ordenada-por-seleccion`, del ejercicio 3-6-24, con el mayor en lugar
del mínimo: el mayor va primero, y después el resto ordenado, sin ese casillero. `sin-primero` quita
la primera aparición del casillero, que es la que eligió `casillero-mayor`, porque las etiquetas no
se repiten. Como se elige siempre el primero de los empatados, el orden es **estable**: dos casilleros
con la misma cuenta quedan como estaban, igual que con el `sort` de la biblioteca, y una prueba los
compara.

**Las cuentas** son las gemelas: `comparaciones-de-casillero-mayor` es 0 con un solo casillero, y
uno más que las del resto si hay más; `comparaciones-de-ordenado-por-cuenta` suma las de buscar el
mayor y las de ordenar lo que queda sin él.

::: solucion 3-10-35
:::

**La fórmula.** Buscar el mayor entre $m$ casilleros hace $m - 1$ comparaciones. Ordenar $n$
casilleros busca el mayor entre $n$, después entre $n - 1$, y así hasta 1:

$$S(n) = (n-1) + (n-2) + \cdots + 0 = \frac{n(n-1)}{2}$$

La cuenta no depende de los datos: con los casilleros ya ordenados, la selección busca el mayor entre
todos los que quedan igual, y hace las mismas $\frac{n(n-1)}{2}$. Es lo que dice el texto de la
sección: la selección cuesta lo mismo con cualquier orden, a diferencia de la inserción. Con un
histograma de las 26 letras, 325 comparaciones, sea cual sea el largo del texto: lo que crece con el
texto es armar el histograma, no ordenarlo.

**Lo que no se contó.** `sin-primero` también compara, con `equal?`, cada casillero que saltea hasta
encontrar el elegido: entre 1 y $m$ por paso. Son otras $\frac{n(n+1)}{2}$ en el peor caso, del mismo
orden. El ejercicio 3-10-04 cuenta cada parte de la selección por separado.

**Buscar el máximo o ordenar.** La solución del ejercicio 3-9-19 elegía la inicial más frecuente de
dos maneras: buscando el máximo, o ordenando la tabla y tomando el primero. Las cuentas lo
responden. `(car (ordenado-por-cuenta h))` es `(casillero-mayor h)`, y una prueba lo comprueba, pero
para llegar a él la selección ya hizo las $n - 1$ comparaciones del máximo, y después sigue ordenando
el resto, que nadie va a mirar. Con las 26 letras: 25 comparaciones para el máximo, 325 para ordenar
por selección. El `sort` de la biblioteca mezcla por mitades, y hace menos de $26 \log_2 26$, unas
122: menos que la selección, y casi cinco veces más que el máximo. Cuando se necesita solo el primero,
buscar el máximo es lineal, y ordenar, por lo menos del orden de $n \log n$.

**Otras soluciones.** `casillero-mayor` iterativo, con un acumulador que guarda el mejor casillero
visto hasta ahora; uno nuevo lo reemplaza solo si es estrictamente mayor, y así se conserva el primero
de los empatados. Las cuentas de la alternativa son las formas cerradas, $m - 1$ y
$\frac{n(n-1)}{2}$.

::: solucion 3-10-35 con-el-mejor-hasta-ahora
:::

**Referencias.** El tipo abstracto del histograma y `histograma-de` son del ejercicio 3-9-30, que
prometía esta cuenta. La selección es la del ejercicio 3-6-24, y la comparación con la inserción y la
mezcla está en la sección «Órdenes de crecimiento».

## Ejercicio 3-10-36 — Reemplazar en un contenedor {#ejercicio-3-10-36}

**El error.** Las filas para predecir lo encuentran. Con una sola `arena`, `con-error` la cambia
bien; sin ninguna, recorre todo y no cambia nada, también bien. Con dos, `(arena cal arena)` da
`(grava cal arena)`: al encontrar la primera, pone `grava` y devuelve el resto **sin mirarlo**. Es lo
que hace `sin-primero` de la sección 3.2, que se detiene en la primera aparición; aquí se piden
todas, como `sin-todos` de la 3.5. La corrección es un solo cambio: el resto también se reemplaza.

```scheme sin-ejecutar
((equal? (car contenedor) viejo) (cons nuevo (cdr contenedor)))                         ; antes
((equal? (car contenedor) viejo) (cons nuevo (reemplazado viejo nuevo (cdr contenedor)))) ; después
```

**`reemplazados` con `map`.** Reemplazar en un barco es reemplazar en cada contenedor y juntar los
resultados: el molde «transformar», que `map` ya tiene escrito (ejemplo `1-8-map`). Lo único que
falta es el procedimiento que se aplica a cada contenedor, una `lambda` que fija `viejo` y `nuevo`:
`(lambda (contenedor) (reemplazado viejo nuevo contenedor))`.

**La cuenta.** `reemplazado` compara cada carga una vez, la reemplace o no: su gemela suma 1 por
carga. Para el barco, las del primer contenedor más las del resto. Con el barco del ejemplo, 2 + 0 +
2: 4.

::: solucion 3-10-36
:::

**Cuánto crece.** Cada carga del barco se compara una vez: el trabajo es la cantidad total de cargas.
Con $n$ contenedores de cinco cargas, $5n$, lineal en los contenedores; con $n$ contenedores de $n$
cargas, $n^2$. «Lineal» siempre es lineal **en algo**: aquí, en el total de cargas, que crece como el
producto de las dos medidas.

**`map` no cambia el costo.** La versión con `map` y la versión con recursión hacen las mismas
comparaciones: `map` es esa recursión, con el procedimiento como argumento. Lo que cambia es cuánto
se escribe.

**La versión con error trabaja menos.** Con un contenedor que empieza con la carga vieja, `con-error`
hace una comparación, sea cual sea el largo: constante. No es una mejora: trabaja menos porque hace
menos de lo pedido. Contar pasos solo compara procesos que dan el mismo resultado.

**Otras soluciones.** `reemplazados` con la recursión que `map` esconde, y la cuenta sin una gemela:
como cada carga se compara una vez, son la suma de los largos de los contenedores,
`(apply + (map length barco))`.

::: solucion 3-10-36 con-recursion
:::

**Referencias.** El ejercicio 3-4-26 representaba un contenedor por su capacidad y lo ocupado; aquí
importa qué lleva. Reemplazar en una lista anidada a cualquier profundidad es `sustituida`, de la
sección 4.5.

## Ejercicio 3-10-37 — Particiones de un entero {#ejercicio-3-10-37}

**Ejemplos primero.** Las maneras de escribir 5, ordenando los sumandos de mayor a menor para no
contar dos veces la misma: 5, 4 + 1, 3 + 2, 3 + 1 + 1, 2 + 2 + 1, 2 + 1 + 1 + 1 y 1 + 1 + 1 + 1 + 1.
Son 7. Con sumandos hasta 2, solo las tres últimas.

**Por qué un segundo argumento.** Contar las maneras de 5 «sin importar el orden» es difícil de
partir en subproblemas: si se saca un sumando cualquiera, 3 + 2 y 2 + 3 aparecen dos veces. Fijar el
sumando más grande permitido, $k$, ordena la cuenta: o se usa $k$, o no se usa.

- **Se usa $k$.** Queda escribir $n - k$, otra vez con sumandos hasta $k$ (se puede repetir).
- **No se usa.** Todos los sumandos son menores que $k$: hasta $k - 1$.

Las dos clases no se superponen y juntas cubren todas las maneras: se suman.

**Los casos base.** Cuando $n$ llega a 0, la suma está completa: es **una** manera (la suma vacía, y
por eso `(maneras-de-sumar 0)` es 1). Si $n$ quedó negativo, el último sumando se pasó: ninguna. Si
$k$ llegó a 0, no hay sumandos para seguir y $n$ no es 0: ninguna.

**La analogía.** Es el contador de cambio de los ejercicios 3-10-14 y 3-10-16: escribir $n$ como suma
de enteros hasta $k$ es pagar $n$ con monedas de 1, 2, …, $k$, de cada una las que hagan falta. Los
casos son los mismos (con la moneda más grande o sin ella), y los casos base también. Contar las
particiones de $n$ es dar cambio de $n$ con monedas de todos los valores entre 1 y $n$.

::: solucion 3-10-37
:::

**Cuánto trabaja.** Es una recursión en árbol, y repite subproblemas como `fibonacci`. Contando las
llamadas de `maneras-de-sumar-hasta`:

| $n$ | Maneras | Llamadas |
|---|---|---|
| 10 | 42 | 345 |
| 20 | 627 | 6 173 |
| 30 | 5 604 | 62 049 |
| 40 | 37 338 | 455 647 |

Cada hoja que vale 1 es una manera distinta, así que las llamadas son por lo menos tantas como las
maneras, y las maneras crecen muy rápido. De 10 a 20 las llamadas se multiplican por 18, de 20 a 30
por 10, y de 30 a 40 por 7: el factor baja. Crecen más despacio que una exponencial como $2^n$, que
multiplicaría siempre por 1 024, pero, a la larga, más rápido que cualquier potencia de $n$ (eso se
demuestra con herramientas que este curso no ve).

**La versión de cola.** La recursión en árbol deja trabajo pendiente: la segunda llamada de cada suma
espera a que termine la primera. La versión de cola guarda ese trabajo en una lista de **tareas**,
cada una un par `(n . k)` que todavía hay que contar, y lleva en `contadas` las maneras encontradas:

- sin tareas, la respuesta es `contadas`;
- una tarea con $n = 0$ es una manera: se suma 1 y se sigue con las demás;
- una tarea que no sirve ($n < 0$ o $k = 0$) se descarta;
- cualquier otra se reemplaza por sus dos subtareas, `(n - k . k)` y `(n . k - 1)`.

Las tres llamadas a `maneras-pendientes` están en posición de cola: ninguna deja una suma
pendiente. La traza de `(maneras-de-sumar-de-cola 2)`:

```scheme sin-ejecutar
(maneras-pendientes '((2 . 2)) 0)
(maneras-pendientes '((0 . 2) (2 . 1)) 0)
(maneras-pendientes '((2 . 1)) 1)
(maneras-pendientes '((1 . 1) (2 . 0)) 1)
(maneras-pendientes '((0 . 1) (1 . 0) (2 . 0)) 1)
(maneras-pendientes '((1 . 0) (2 . 0)) 2)
(maneras-pendientes '((2 . 0)) 2)
(maneras-pendientes '() 2)
2
```

El proceso hace los mismos pasos que el árbol, en el mismo orden: no es más rápido. Lo que cambia es
**dónde** queda lo pendiente: en lugar de una pila de sumas sin terminar, una lista de tareas, que
es un dato y se puede mirar.

**Lo que Verificar no ve.** Las pruebas solo comparan valores: una `maneras-de-sumar-de-cola` que
llame a `maneras-de-sumar` pasa igual. Que todas las llamadas estén en posición de cola no se puede
comprobar mirando resultados; hay que leer el código.

**Otras soluciones.** Con la analogía hecha código: `maneras-de-sumar-hasta` es `combinaciones`, del
ejercicio 3-10-14, con la lista de monedas `(k … 2 1)`. La versión de cola guarda como tareas las
llamadas de `combinaciones` que faltan hacer: pares de una lista de valores y un monto.

::: solucion 3-10-37 como-dar-cambio
:::

**Referencias.** El contador de cambio es el de los ejercicios 3-10-14 y 3-10-16 (SICP 1.2.2). Las
llamadas de cola y los acumuladores son de la sección 3.7.

## Ejercicio 3-10-38 — Productos de factores {#ejercicio-3-10-38}

**Ejemplos primero.** Con factores de por lo menos 3, 24 tiene dos maneras, 3 · 8 y 4 · 6: las cuatro
que usan un 2 quedan afuera. Con factores de por lo menos 5, ninguna: $5 \cdot 5 = 25$ ya es más
que 24. Un primo, como 97, no tiene ninguna: su única escritura es él mismo, que es un solo factor.

**Por qué el segundo argumento.** Como en las particiones del ejercicio 3-10-37, el orden no importa,
y para no contar dos veces 2 · 12 y 12 · 2 se escriben los factores de menor a
mayor: el primero es el más chico. `m` dice desde dónde puede empezar.

**Tres preguntas para los casos.**

1. **Si $m^2 > n$, ¿cuántas maneras hay?** Ninguna: dos factores de por lo menos $m$ dan por lo menos
   $m^2$, que ya pasa de $n$.
2. **Si $m$ no divide a $n$, ¿qué relación hay con las maneras desde $m + 1$?** Son las mismas: $m$
   no puede ser un factor, así que todos los factores son de por lo menos $m + 1$.
3. **Si $m^2 \le n$ y $m$ divide a $n$, ¿cuáles hay?** Las que usan $m$ y las que no. Las que no
   usan $m$ son las de $n$ desde $m + 1$. Las que usan $m$ son $m$ por algo que vale $n/m$ y cuyos
   factores son de por lo menos $m$: o ese algo es un solo factor, $n/m$ (que es por lo menos $m$,
   porque $m^2 \le n$), o es un producto de dos o más, y esas son las maneras de $n/m$ desde $m$.

$$M(n, m) = 1 + M(n/m,\, m) + M(n,\, m+1)$$

**Ejemplo de la recurrencia.** Para 12 desde 2: 2 divide a 12, y
$M(12, 2) = 1 + M(6, 2) + M(12, 3)$. El 1 es 2 · 6. $M(6, 2) = 1 + M(3, 2) + M(6, 3) = 1 + 0 + 0$:
2 · 3, que da 2 · 2 · 3. $M(12, 3) = 1 + M(4, 3) + M(12, 4) = 1 + 0 + 0$: 3 · 4. En total, 3.

**Una versión intermedia que falla.** Con $m > n$ como caso base en lugar de $m^2 > n$, la tercera
cláusula se aplica también cuando $n/m$ es menor que $m$:

```scheme
(define (maneras-con-otro-caso-base n m)
  (cond ((> m n) 0)
        ((not (= (remainder n m) 0)) (maneras-con-otro-caso-base n (+ m 1)))
        (else (+ 1
                 (maneras-con-otro-caso-base (quotient n m) m)
                 (maneras-con-otro-caso-base n (+ m 1))))))

(list (maneras-con-otro-caso-base 12 2) (maneras-con-otro-caso-base 7 2))
```

Da `(10 1)` en lugar de `(3 0)`: cuenta 7 · 1 y 12 · 1, con un factor 1, y repite 3 · 4 como 4 · 3,
porque deja de escribir los factores de menor a mayor. La condición $m^2 \le n$ es la que asegura que
$n/m$ sea un factor válido.

::: solucion 3-10-38
:::

**Una relación con las particiones.** Para una potencia de 2, como $2^6 = 64$, cada factor es una
potencia de 2, y factorizar es repartir el exponente 6 en sumandos: 64 tiene tantas maneras como 6
tiene particiones en dos o más sumandos, $p(6) - 1 = 10$. Las pruebas con 4, 8, 16, 32 y 64 dan 1, 2,
4, 6 y 10: las particiones del ejercicio 3-10-37, menos una.

**Otras soluciones.** Armar las factorizaciones mismas y contarlas, como `coberturas` en el texto
arma las maneras de cubrir un sendero. Los casos son los mismos: el 1 de la cuenta es la lista
`(m n/m)`, y las maneras que usan $m$ más de una vez son $m$ delante de cada factorización de $n/m$,
con `antepuesto-a-cada-una` del ejercicio 3-6-20. Así, las 51 maneras de 360 se pueden mirar una por
una.

::: solucion 3-10-38 listando
:::

**Referencias.** Las tres preguntas son las del ejercicio, en *Concrete Abstractions* (cap. 4). La
recursión en árbol con un segundo argumento que crece es la de las particiones (3-10-37) y la del
contador de cambio (3-10-14).
