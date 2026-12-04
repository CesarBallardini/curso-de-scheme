# Práctica de la sección 3.10

Ejercicios de la sección «[3.10 Cuánto cuesta un proceso](./seccion-3-10.md)» del
[capítulo 3](./index.md). La sección es una ampliación optativa, sin ejercicios ★, y su práctica
también es optativa. Los ejercicios están ordenados por dificultad; para empezar, el recorrido
sugerido es **3-10-03**, **3-10-04** y **3-10-09**, unos cuarenta y cinco minutos en total. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-3-10.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Como en el texto de la sección, los pasos se **cuentan**, no se cronometran: cada ejercicio dice
qué paso cuenta (`cons`, comparaciones, multiplicaciones, llamadas), y la cuenta es una función con
los mismos casos que la función medida, que devuelve un número. Varios ejercicios dan ya escritas
funciones del texto o de secciones anteriores, para medirlas. Las tablas de órdenes usan las
palabras de la sección: constante, logarítmico, lineal, cuadrático y exponencial.

## Dificultad (1)

::: predecir 3-10-01 A un paso por segundo
**(1)** Una computadora muy lenta da un paso por segundo, y así los pasos de un proceso son también
los segundos que tarda. Las funciones del bloque dan los pasos de un proceso lineal, cuadrático,
logarítmico y exponencial con un dato de tamaño `n`. Predecir cuánto tarda cada orden con `n` igual a
10, 100 y 1000, y si un proceso exponencial termina antes de que pase la edad del universo. Después,
una guía de 2600 comercios ordenados por nombre, 100 por cada letra: predecir cuántos pasos da, en el
peor caso, buscar uno de punta a punta y buscarlo con índices, y clasificar el orden de cada manera de
buscar.

<small>Fuentes: L4-ej6, L13-ej9.</small>
:::

[Solución del ejercicio 3-10-01](./soluciones-3-10.md#ejercicio-3-10-01)

::: predecir 3-10-02 ¿Qué orden?
**(1)** Clasificar el orden de crecimiento de los pasos de cada procedimiento del bloque, y de la suma
y el producto de enteros como listas de cifras del ejercicio 3-4-32. Después, tres cuentas de pasos
dadas como fórmulas: predecir el cociente entre $n^2 + n$ y $n^2$, para qué tamaños conviene cada uno
de dos procesos lineales, y decidir cuál de dos funciones está en el orden de la otra.

<small>Fuentes: 61A-MT1-3.P2, CA-4.13, HtDP2e-ej-486, HtDP2e-ej-487, HtDP2e-ej-488.</small>
:::

[Solución del ejercicio 3-10-02](./soluciones-3-10.md#ejercicio-3-10-02)

::: ejercicio 3-10-03 La suma de Gauss
**(1)** `suma-hasta`, ya escrita, suma de 1 a `n` de a un número. Escribir `suma-de-gauss`, que da el
mismo valor sin recorrer: se junta el primero con el último, el segundo con el penúltimo, y así, y se
cuentan los pares; con `n` impar, el del medio queda sin pareja. Escribirla con un caso para `n` par y
otro para `n` impar, con `quotient` y sin `/`. Después, escribir `suma-entre`, la suma de los enteros
de `m` a `n`, con la misma idea. Clasificar el orden de las dos sumas.

<small>Fuentes: CA-4.1.</small>
:::

[Solución del ejercicio 3-10-03](./soluciones-3-10.md#ejercicio-3-10-03)

::: ejercicio 3-10-04 El costo de la selección
**(1)** El ordenamiento por selección del ejercicio 3-6-24 tiene tres partes: buscar el mínimo con
`minimo`, quitarlo con `sin-primero` y ordenar lo que queda. Contando como comparación cada llamada a
`min` o a `equal?`, escribir las tres cuentas: `comparaciones-de-minimo`,
`comparaciones-de-sin-primero` y `comparaciones-de-ordenada-por-seleccion`, cada una con los mismos
casos que la función que cuenta. Después, clasificar el orden de tiempo y de espacio de cada parte.

<small>Fuentes: Q1-13, Q1-14, Q1-15, Q1-16, Q1-17, Q1-18, FA02-Q1-17.</small>
:::

::: predecir 3-10-04 El costo de la selección
El espacio es lo que queda pendiente a la vez: los `min` o los `cons` que esperan el valor de una
llamada.
:::

[Solución del ejercicio 3-10-04](./soluciones-3-10.md#ejercicio-3-10-04)

::: ejercicio 3-10-05 El árbol de C(4, 2)
**(1)** `elemento-de-pascal`, de la sección 3.10, calcula el elemento de la fila `n` y la columna `k`
del triángulo de Pascal, que es el coeficiente binomial $\binom{n}{k}$. Escribir `arbol-de-elemento`,
el árbol de sus llamadas como lista anidada: una llamada en un borde es el número 1, y cualquier otra,
la lista con los árboles de sus dos llamadas. El de $\binom{4}{2}$ tiene seis hojas. Después, escribir
`llamadas-de-elemento-de-pascal`, que cuenta cuántas veces se llama a `elemento-de-pascal`, y
clasificar cómo crecen las llamadas según la columna.

<small>Fuentes: CA-12.4, CS3-fa04-mt2-P5a.</small>
:::

::: predecir 3-10-05 El árbol de C(4, 2)
Cuántas llamadas hay depende de la columna: pensar cuántas hojas tiene el árbol.
:::

[Solución del ejercicio 3-10-05](./soluciones-3-10.md#ejercicio-3-10-05)

::: ejercicio 3-10-06 Potencia por pensamiento ilusorio
**(1)** `potencia`, de la sección 3.10, supone resuelto $b^{n-1}$ y lo multiplica por `b`. Con la
misma confianza, escribir `potencia-por-mitades`, que supone resuelto $b^{n/2}$: con `n` par,
multiplica la potencia de la mitad por la potencia de la mitad, escribiendo la llamada dos veces; con
`n` impar, multiplica `b` por la potencia de $n - 1$. Escribir también
`multiplicaciones-de-potencia-por-mitades`, que cuenta sus multiplicaciones, y clasificar cómo
crecen. ¿Parte el exponente por la mitad, como `potencia-rapida`?

<small>Fuentes: L4-ej7, L4-ej8, SS-ej-reversa-salto-de-fe, SICP-ej-potencia-rapida.</small>
:::

::: predecir 3-10-06 Potencia por pensamiento ilusorio
Comparar con `potencia` y con `potencia-rapida` de la sección 3.10.
:::

[Solución del ejercicio 3-10-06](./soluciones-3-10.md#ejercicio-3-10-06)

::: ejercicio 3-10-07 Un cons que sabe su largo
**(1)** `largo` recorre la lista entera para contarla. Otra representación guarda el largo junto a la
lista: una **lista con largo** es el par `(largo . lista)`, y la vacía, `vacia-con-largo`, ya está
escrita. Escribir `antepuesto`, que pone un elemento adelante y lleva la cuenta; `largo-de`, que da el
largo sin recorrer; `vacia?`, `primero` y `resto`, que hacen con una lista con largo lo que `null?`,
`car` y `cdr` hacen con una lista común; y `desde-lista`, que convierte una lista común. Clasificar el
costo de cada operación. ¿Conviene que todo `cons` lleve la cuenta?

<small>Fuentes: HtDP2e-ej-518, HtDP2e-ej-519.</small>
:::

::: predecir 3-10-07 Un cons que sabe su largo
Contar los pasos de cada operación con una lista de `n` elementos.
:::

[Solución del ejercicio 3-10-07](./soluciones-3-10.md#ejercicio-3-10-07)

## Dificultad (2)

::: ejercicio 3-10-08 Contar cdr
**(2)** `ultimo-con-largo` y `suma-con-largo`, ya escritas, preguntan en cada paso el largo de lo que
queda. Contando cada `cdr` que se evalúa, también los que hace `largo` por dentro, escribir las cuentas
`cdr-de-largo`, `cdr-de-ultimo-con-largo` y `cdr-de-suma-con-largo`, cada una con los mismos casos que
la función que cuenta, y encontrar la fórmula exacta de cada una. Después, escribir `ultimo` sin
preguntar el largo, y su cuenta, `cdr-de-ultimo`. Clasificar el orden de las cuatro.

<small>Fuentes: CA-7.44, ML-3.32.</small>
:::

::: predecir 3-10-08 Contar cdr
Un `cdr` dentro de una pregunta también cuenta.
:::

[Solución del ejercicio 3-10-08](./soluciones-3-10.md#ejercicio-3-10-08)

::: ejercicio 3-10-09 El mínimo sin nombrar la llamada
**(2)** `minimo`, del ejercicio 3-4-01, nombra con `let` el mínimo del resto. `minimo-sin-let` da el
mismo valor, pero escribe la llamada sobre el resto dos veces: una en la comparación y otra para
devolverla. Las dos están escritas en el bloque. Escribir `llamadas-de-minimo` y
`llamadas-de-minimo-sin-let`, que cuentan cuántas veces se llama a cada una al calcular el mínimo de
una lista, contando la primera llamada. Con las cuentas, comparar las dos versiones con una lista de
menor a mayor y con una de mayor a menor.

<small>Fuentes: HtDP2e-ej-260, HtDP2e-ej-484.</small>
:::

::: predecir 3-10-09 El mínimo sin nombrar la llamada
Elegir cómo crece la cantidad de llamadas con el largo de la lista.
:::

[Solución del ejercicio 3-10-09](./soluciones-3-10.md#ejercicio-3-10-09)

::: ejercicio 3-10-10 Factoriales recalculados
**(2)** El ejercicio 3-6-09 armaba la lista de los factoriales de 0 a `n` de dos maneras: `factoriales`
llama a `factorial` para cada número, y `factoriales-con-el-anterior` lleva el factorial ya calculado y
lo multiplica por el número siguiente. Las dos están escritas en el bloque. Escribir
`multiplicaciones-de-factorial`, `multiplicaciones-de-factoriales` y
`multiplicaciones-de-factoriales-con-el-anterior`, que cuentan cuántas multiplicaciones hace cada una,
y comparar las cuentas con una fórmula.

<small>Fuentes: CA-4.11, CA-4.14, 61A-MT1-1.P2, 61A-MT1-2.P2.</small>
:::

::: predecir 3-10-10 Factoriales recalculados
La primera tabla pregunta el orden de las multiplicaciones de varios cálculos con factoriales. La
segunda es sobre este procedimiento, que llama a un `f` del que no se sabe nada:

```scheme sin-ejecutar
(define (suma-de-valores n)
  (if (= n 0)
      0
      (+ (f n) (suma-de-valores (- n 1)))))
```
:::

[Solución del ejercicio 3-10-10](./soluciones-3-10.md#ejercicio-3-10-10)

::: ejercicio 3-10-11 Dos a la n
**(2)** El bloque tiene tres maneras de calcular 2ⁿ: `potencia-de-dos` multiplica por 2 el
resultado de `n - 1`; `potencia-de-dos-en-arbol` lo suma consigo mismo, escribiendo dos veces la
llamada; `potencia-de-dos-rapida` eleva al cuadrado cuando el exponente es par. Escribir
`llamadas-de-potencia-de-dos-en-arbol`, que cuenta cuántas veces se llama a
`potencia-de-dos-en-arbol` para calcular 2ⁿ, contando la primera, y `potencia-de-dos-con-let`, que
suma consigo mismo el resultado de `n - 1`, como la versión en árbol, pero con una sola llamada.

<small>Fuente: 61A-F3.P3.</small>
:::

::: predecir 3-10-11 Dos a la n
Elegir cómo crece con `n` lo que dice cada fila.
:::

[Solución del ejercicio 3-10-11](./soluciones-3-10.md#ejercicio-3-10-11)

::: ejercicio 3-10-12 Sumar un intervalo por mitades
**(2)** `suma-de-intervalo` suma los enteros de `a` a `b` de a uno, y `sumas-de-suma-de-intervalo`
cuenta sus sumas. Escribir `suma-por-mitades`, que da el mismo valor partiendo el intervalo por la
mitad (lo más cerca de la mitad que se pueda, si tiene una cantidad impar de números), sumando cada
mitad de la misma manera y juntando las dos sumas; y `sumas-de-suma-por-mitades`, que cuenta sus sumas.
Solo cuentan las sumas que juntan números del intervalo, no las que calculan dónde partir. ¿Partir
ahorra sumas?

<small>Fuente: CA-4.18.</small>
:::

::: predecir 3-10-12 Sumar un intervalo por mitades
Elegir cómo crece cada cantidad con el largo del intervalo.
:::

[Solución del ejercicio 3-10-12](./soluciones-3-10.md#ejercicio-3-10-12)

::: ejercicio 3-10-13 La moneda falsa
**(2)** Entre `n` monedas iguales a la vista hay una falsa, un poco más liviana, y se tiene una balanza
de dos platillos. Una estrategia: con una moneda, esa es la falsa; con una cantidad par, se pesan dos
mitades y se sigue con la más liviana; con una cantidad impar, se aparta una y se pesan dos mitades de
las demás (si pesan igual, la falsa es la apartada; si no, se sigue con la mitad más liviana). Escribir
`pesadas-por-mitades`, la mayor cantidad de pesadas que necesita esta estrategia con `n` monedas.
Después, pensar una estrategia que arme **tres** montones en cada paso y escribir
`pesadas-por-tercios`, su mayor cantidad de pesadas. ¿Cuántas necesita cada una con un millón de
monedas?

<small>Fuente: CA-4.15.</small>
:::

::: predecir 3-10-13 La moneda falsa
Elegir cómo crece cada cantidad con `n`.
:::

[Solución del ejercicio 3-10-13](./soluciones-3-10.md#ejercicio-3-10-13)

::: ejercicio 3-10-14 Combinaciones de premios
**(2)** En el puesto de premios de una kermés, cada premio cuesta una cantidad de boletos, y de cada uno
se puede llevar más de uno. Una lista de precios tiene el precio de cada premio distinto: dos premios
distintos del mismo precio aparecen dos veces. Escribir `combinaciones`, que recibe la lista de precios
y un monto y devuelve de cuántas maneras se gasta **exactamente** ese monto. El orden en que se eligen
los premios no importa: llevar el de 3 y después el de 1 es lo mismo que al revés. Pista: o se lleva
el primer premio de la lista, o no se lleva ninguno de ese. ¿Cuándo termina la recursión, y cuánto vale
cada caso base? Después, escribir `lista-de-precios`, que arma la lista de precios a partir de una tabla
que asocia cada precio con la cantidad de premios distintos que cuestan eso, y contar las combinaciones
de 8 boletos en `premios-de-la-kermes`. Por último: ¿de cuántas maneras se da un peso con monedas de
25, 10, 5 y 1 centavos?

<small>Fuentes: CA-ej-count-combos, CA-7.15, CA-7.17, CA-7.21, 61A-L3.3.</small>
:::

::: predecir 3-10-14 Combinaciones de premios
Elegir el valor de `combinaciones` en cada caso base.
:::

[Solución del ejercicio 3-10-14](./soluciones-3-10.md#ejercicio-3-10-14)

::: ejercicio 3-10-15 Variantes de los premios
**(2)** `combinaciones`, del ejercicio 3-10-14, está escrita en el bloque. Cada una de estas variantes
cambia una o dos de sus cláusulas. Escribir `combinaciones-hasta`, que cuenta las maneras de gastar el
monto **o menos** (los boletos que sobran se guardan para otro día; no llevar nada también cuenta);
`combinaciones-sin-repetir`, que cuenta las maneras de gastar exactamente el monto llevando **a lo sumo
uno** de cada premio; y `combinaciones-hasta-sin-repetir`, con las dos condiciones.

<small>Fuentes: CA-7.18, CA-7.19, CA-7.20.</small>
:::

[Solución del ejercicio 3-10-15](./soluciones-3-10.md#ejercicio-3-10-15)

::: ejercicio 3-10-16 El orden de las monedas
**(2)** `maneras-de-cambiar` es el contador de cambio de SICP: cuenta de cuántas maneras se da un monto
con monedas de una lista, y prueba primero la **primera** moneda: o no usa ninguna de esas, o usa una y
sigue con lo que falta. Escribir `maneras-de-cambiar-desde-la-ultima`, que da el mismo valor probando
primero la **última** moneda de la lista (`ultimo` y `sin-ultimo`, del ejercicio 3-2-10, están
escritas), y `llamadas-de-maneras-de-cambiar`, que cuenta cuántas veces se llama a
`maneras-de-cambiar`, contando la primera. Con la cuenta, comparar las llamadas para dar un monto con
monedas de 5 y 1 en los dos órdenes, `(5 1)` y `(1 5)`, y las de dar un peso con monedas de 50, 25,
10, 5 y 1 centavos, de la mayor a la menor y al revés. ¿Hay otra manera de cambiar el orden en que se
prueban las monedas?

<small>Fuentes: 61A-L3.1, 61A-L3.2, 61A-H3.3, SICP-ej-contar-cambio (SICP 1.2.2).</small>
:::

::: predecir 3-10-16 El orden de las monedas
`maneras-con-casos-invertidos` es `maneras-de-cambiar` con sus dos primeras cláusulas en el otro
orden: primero pregunta si el monto es negativo o no quedan monedas, y después si el monto es 0.
Predecir el valor de cada fila. ¿Para qué argumentos cambia el resultado?
:::

[Solución del ejercicio 3-10-16](./soluciones-3-10.md#ejercicio-3-10-16)

::: ejercicio 3-10-17 Coeficientes binomiales
**(2)** `elemento-de-pascal`, `factorial` y `binomial`, del texto, ya están escritas. Escribir
`cantidad-de-combinaciones`, cuántas maneras hay de elegir `k` elementos de una lista sin importar
el orden, con una recursión en árbol: o el primero está entre los elegidos, o no está. Después,
contar multiplicaciones: escribir `multiplicaciones-de-factorial` y `multiplicaciones-de-binomial`,
las de `binomial` con sus tres factoriales. Por último, escribir `producto-por-intervalo`, el
producto de un acumulador por los enteros de `m` a `n`, iterativa, y con ella
`producto-de-intervalo` y `binomial-por-productos`, que divide el producto de los `k` números que
terminan en `n` por el de 1 a `k`, y las gemelas que cuentan sus multiplicaciones,
`multiplicaciones-de-producto-por-intervalo` y `multiplicaciones-de-binomial-por-productos`.

<small>Fuentes: CA-ej-choose-recursivo, CA-4.17, CA-12.5, L4-ej14, L4-ej15.</small>
:::

::: predecir 3-10-17 Coeficientes binomiales
Predecir el valor de cada fila, el orden de crecimiento de cada cantidad y cuántos pares
(fila, columna) distintos aparecen en el árbol de llamadas de `(elemento-de-pascal 40 20)`.
:::

[Solución del ejercicio 3-10-17](./soluciones-3-10.md#ejercicio-3-10-17)

::: ejercicio 3-10-18 Repartir en equipos
**(2)** Un taller de 4 estudiantes se reparte en 2 equipos, ninguno vacío: hay 7 maneras (no importa
el orden de los equipos). Escribir `maneras-de-repartir`, la cantidad de maneras de repartir `n`
estudiantes en `k` equipos, con una recursión en árbol: el primer estudiante forma un equipo solo, y
los demás se reparten en `k - 1` equipos, o se suma a uno de los `k` equipos en que se repartieron
los demás. Elegir los casos base. Después, escribir `llamadas-de-maneras-de-repartir`, la gemela que
cuenta sus llamadas.

<small>Fuentes: CA-12.29.</small>
:::

::: predecir 3-10-18 Repartir en equipos
`intento` tiene un caso base de menos. Predecir el valor de cada fila, y después cómo crece cada
cantidad.
:::

[Solución del ejercicio 3-10-18](./soluciones-3-10.md#ejercicio-3-10-18)

::: predecir 3-10-19 Una rutina de baile
**(2)** En un taller de baile, la rutina del día `d` es: `d` palmas, la rutina del día anterior, `d`
giros, otra vez la rutina del día anterior, y `d` saltos; el día 0 no se baila. `rutina` la arma
como una lista de pasos, y `pares-anidados` es otra recursión doble, que arma pares. Predecir el
valor de cada fila, y cómo crece cada cantidad.

<small>Fuentes: CS3-sp01-mt2-P1a, CS3-sp01-mt2-P1b, CS3-sp01-mt2-P1c, CS3-sp01-mt2-P1d,
CS3-sp01-f-P6c.</small>
:::

::: ejercicio 3-10-19 Una rutina de baile
Escribir `pasos-de-rutina`, cuántos pasos tiene la rutina del día `d`, y `paso-de-rutina`, el paso
número `i` (desde 1) de la rutina del día `d`, las dos sin armar la rutina: la del día 100 tiene más
pasos de los que se podrían bailar desde el origen del universo. ¿Cuál es el paso 90 del día
100? Por último, escribir
`cons-de-pares-anidados`, cuántos `cons` hace `(pares-anidados n)`.
:::

[Solución del ejercicio 3-10-19](./soluciones-3-10.md#ejercicio-3-10-19)

::: ejercicio 3-10-20 La curva C
**(2)** La curva C es un fractal, como la curva de Koch del ejercicio 3-6-46: la de nivel 0 de `p` a
`q` es el segmento de `p` a `q`, y la de nivel `n` es la de nivel `n - 1` de `p` a un punto `a`,
seguida de la de nivel `n - 1` de `a` a `q`. Si $m$ es el punto medio de `p` y `q`, y $(dx, dy)$ es
`q` menos `p`, el punto de unión es $a = (m_x - dy/2,\ m_y + dx/2)$. Sin dibujarla, escribir
`punto-de-union` y `curva-c`, que devuelve la lista de segmentos. Después, con la misma estructura y
sin armar la lista: `largo-de-curva-c`, el largo del camino que recorre, con `largo-de-segmento`, ya
escrita, y `menor-x-de-curva-c`, la menor coordenada x a la que llega, con `min`. Por último,
`segmentos-de-curva-c` y `segmentos-de-curva-de-koch`, cuántos segmentos tiene cada curva de nivel
`n`, como gemelas de `curva-c` y de `curva-de-koch`, ya escrita.

<small>Fuentes: CA-ej-curva-c, CA-4.6, CA-4.16.</small>
:::

::: predecir 3-10-20 La curva C
Decidir cómo crece cada cantidad, según el nivel `n`.
:::

[Solución del ejercicio 3-10-20](./soluciones-3-10.md#ejercicio-3-10-20)

::: predecir 3-10-21 Las marcas de una regla
**(2)** Una regla de nivel `n` tiene en el medio una marca de altura `n`, y a cada lado una regla de
nivel `n - 1`; la de nivel 0 no tiene marcas. `marcas-de-regla` da sus marcas, de izquierda a derecha,
como listas `(posicion altura)`. Predecir el valor de cada fila, qué proceso genera cada
procedimiento y cómo crece cada cantidad.

<small>Fuentes: CA-4.20.</small>
:::

::: ejercicio 3-10-21 Las marcas de una regla
Escribir `cantidad-de-marcas`, cuántas marcas tiene una regla de nivel `n`, y `suma-de-alturas`, la
suma de sus alturas, que es la tinta que lleva dibujarla, las dos como gemelas de `marcas-de-regla` y
sin armar la lista. ¿Cuántas marcas tiene una regla de nivel 5?
:::

[Solución del ejercicio 3-10-21](./soluciones-3-10.md#ejercicio-3-10-21)

::: ejercicio 3-10-22 Potencia modular
**(2)** $b^n \bmod m$ es el resto de dividir $b^n$ por $m$. Con exponentes grandes, $b^n$ tiene
millones de cifras, pero el resto de un producto solo depende del resto de cada factor: se puede
tomar el resto después de cada multiplicación, y los números nunca pasan de $m^2$. `cuadrado` y
`potencia-rapida`, del texto, ya están escritas, y también `potencia-modular-en-arbol`, que parte el
exponente por la mitad. Escribir `potencia-modular`, con la idea de `potencia-rapida`, y
`potencia-modular-iterativa`, con un auxiliar `producto-por-potencia-modular` que lleva un factor
aparte, como `producto-por-potencia-rapida`. Después, escribir
`multiplicaciones-de-potencia-modular-en-arbol`, la gemela que cuenta las multiplicaciones de la
versión en árbol, y decidir por qué no conviene.

Las pruebas firman un número con un exponente secreto de trece cifras y verifican la firma elevándola
al cubo: con la potencia de a una multiplicación por unidad del exponente, firmar llevaría más de un
billón de multiplicaciones.

<small>Fuentes: CA-ej-potencia-modular, CA-4.3, CA-4.4, CA-ej-firma-digital, FT98-PS1-T2,
ST98-PS2-T3.</small>
:::

::: predecir 3-10-22 Potencia modular
Predecir el valor de cada fila, y cómo crecen el tiempo y el espacio de cada versión de la potencia
modular.
:::

[Solución del ejercicio 3-10-22](./soluciones-3-10.md#ejercicio-3-10-22)

::: ejercicio 3-10-23 Crecimiento comparado
**(2)** Con datos chicos, $n^2$ es menor que $100n$, y $2^n$ es menor que $n^3$; con datos grandes,
no. Escribir `desde-cuando`, que recibe dos listas con los valores de dos funciones para
$n = 1, 2, 3, \ldots$ y devuelve la posición desde la cual cada valor de la primera es mayor que el
de la segunda, hasta el final. Con `map` y las funciones ya escritas, buscar desde cuándo $2^n$
supera a $n^2$, $n^2$ a $100n$, $2^n$ a $n^3$ y $n!$ a $2^n$, y justificar cada respuesta sin la
computadora.

<small>Fuentes: CS017-F17-HW3-3, CS017-F17-HW3-4, CS017-F18-HW2-8.</small>
:::

::: predecir 3-10-23 Crecimiento comparado
Clasificar el orden de crecimiento de cada cantidad de pasos.
:::

[Solución del ejercicio 3-10-23](./soluciones-3-10.md#ejercicio-3-10-23)

::: predecir 3-10-24 El ordenamiento rápido a mano
**(2)** `particion` y `ordenada-por-particion` son las del texto. `ordenada-que-pierde` y
`ordenada-que-no-termina` parten la lista **entera**, sin sacar el pivote: la primera, en los menores
y los mayores que él; la segunda, en los menores o iguales y los mayores. Evaluar a mano
`(ordenada-por-particion '(3 1 4 2))`, contando las llamadas y los `append`, y predecir el valor de
cada fila. Después, decidir cómo crece cada cantidad.

<small>Fuentes: HtDP2e-ej-426, HtDP2e-ej-428, HtDP2e-ej-434, HtDP2e-ej-435, HtDP2e-ej-441.</small>
:::

::: ejercicio 3-10-24 El ordenamiento rápido a mano
Escribir `llamadas-de-ordenada-por-particion`, la gemela que cuenta las llamadas del ordenamiento
rápido, y comprobar la cuenta hecha a mano. Después, escribir `ordenada-con-caso-de-uno`, que
agrega un caso trivial: una lista de un elemento ya está ordenada. Con
`llamadas-de-ordenada-con-caso-de-uno`, contar cuántas llamadas ahorra con una lista mezclada y con
una lista ordenada.
:::

[Solución del ejercicio 3-10-24](./soluciones-3-10.md#ejercicio-3-10-24)

::: ejercicio 3-10-25 Ordenamientos híbridos
**(2)** El ordenamiento rápido parte la lista hasta llegar a listas vacías, y cada llamada arma una
partición y pega con `append`, aunque la lista tenga dos elementos. La inserción, en cambio, es
buena con listas cortas. Escribir `ordenada-hibrida`, que ordena como `ordenada-por-particion` pero
pasa a `ordenada-por-insercion` cuando la lista tiene menos de `umbral` elementos, y dos cuentas
gemelas: `comparaciones-de-ordenada-hibrida` y `llamadas-de-ordenada-hibrida`, cuántas veces se
llama `ordenada-hibrida`. Con las cuentas, buscar qué umbral conviene para los 64 números de
`al-azar`, y responder: ¿qué gana el híbrido, comparaciones o llamadas?

<small>Fuentes: HtDP2e-ej-427, HtDP2e-ej-442, COMP210-S03-Lab09.</small>
:::

::: predecir 3-10-25 Ordenamientos híbridos
Las tres listas del bloque, `ordenadas`, `al-reves` y `al-azar`, tienen 64 números. Con las cuentas
ya escritas de la inserción, la mezcla y el ordenamiento rápido, responder cada pregunta; ejecutar el
bloque de arriba sirve para comprobar.
:::

[Solución del ejercicio 3-10-25](./soluciones-3-10.md#ejercicio-3-10-25)

::: ejercicio 3-10-26 Mezclar sin copiar
**(2)** `ordenada-por-mezcla`, de la sección 3.6, reparte la lista con `repartidas`, que arma dos
listas nuevas en cada llamada. Escribir `cons-de-mezcla` y `cons-de-ordenada-por-mezcla`, que cuentan
sus `cons`. Después, escribir otra versión que no copia: `primeros-ordenados` ordena los primeros `n`
elementos de `l` tomando las mitades como tramos de la misma lista, con `quotient` y `list-tail`, y
`ordenada-por-mezcla-sin-copiar` calcula el largo una sola vez y se lo pasa. Con
`cons-de-primeros-ordenados`, comparar cuántos `cons` se ahorran con 64 números.

<small>Fuentes: TSPL-12.2.1, TSPL-12.2.2, COMP210-S03-HW7-1, C211-24-Lec22.</small>
:::

::: predecir 3-10-26 Mezclar sin copiar
Qué arma un par nuevo y qué comparte una lista que ya existe. `eq?` responde `#t` cuando sus dos
argumentos son el mismo par, como en la sección 3.3.
:::

[Solución del ejercicio 3-10-26](./soluciones-3-10.md#ejercicio-3-10-26)

::: ejercicio 3-10-27 La φ de Euler mejorada
**(2)** El ejercicio 2-7-14 calculaba $\varphi(m)$ por la definición: cuántos números entre 1 y $m$
son coprimos con $m$. Si se conoce la factorización $m = p_1^{e_1} \cdots p_k^{e_k}$, hay una
fórmula:

$$\varphi(m) = (p_1 - 1)\,p_1^{e_1 - 1} \cdots (p_k - 1)\,p_k^{e_k - 1}$$

Escribir `phi-de-factorizacion`, que la calcula a partir de la lista de pares `(p e)` de
`factores-con-multiplicidad` (ejercicio 3-7-33), y `phi-mejorada`, que factoriza y aplica la
fórmula. Las pruebas la comparan con la `phi` del capítulo 2.

<small>Fuentes: L99-P37 (problema 37 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito).</small>
:::

::: predecir 3-10-27 La φ de Euler mejorada
Escribir cada valor con la fórmula, como un producto de números, sin llamar a las funciones del
ejercicio.
:::

[Solución del ejercicio 3-10-27](./soluciones-3-10.md#ejercicio-3-10-27)

::: ejercicio 3-10-28 Comparar las dos φ
**(2)** ¿Cuánto ahorra la $\varphi$ mejorada del ejercicio 3-10-27? Contar las **divisiones**: cada
`remainder` y cada `quotient`. Escribir cuatro cuentas gemelas: `divisiones-de-mcd`, de Euclides;
`divisiones-de-phi`, de la $\varphi$ por la definición, que pide un mcd por cada número entre 1 y $m$;
`divisiones-de-phi-mejorada`, que factoriza con `factores-primos`, y `divisiones-de-mcd-por-divisores`,
del ejercicio 3-8-19. Comparar las dos $\varphi$ con $m = 10\,800$ y con el primo 10 007, y el mcd por
divisores con Euclides para 1071 y 462.

<small>Fuentes: L99-P38 (problema 38 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito: se
cuentan divisiones en lugar de medir tiempos).</small>
:::

::: predecir 3-10-28 Comparar las dos φ
Clasificar cómo crece cada cuenta: qué le pasa cuando el dato se duplica.
:::

[Solución del ejercicio 3-10-28](./soluciones-3-10.md#ejercicio-3-10-28)

::: ejercicio 3-10-29 Tiempo y espacio de concatenar
**(2)** Tres funciones de los capítulos anteriores agregan al final, con `concatenada` o con
`con-ultimo`, y recorren en cada paso todo lo que ya armaron: `intervalo-al-final` (3-6-35),
`rotada-de-a-uno` (3-7-29) y `primeros-de-cola` (3-7-32). Escribir sus cuentas de `cons`, como
gemelas, y la de `concatenada-iterativa`, que concatena con dos procesos iterativos: da vuelta `l1` y
pasa cada elemento adelante de `l2`. El espacio también se cuenta: escribir
`pares-descartados-de-reversa`, cuántos de los pares que arma `reversa` no quedan en el resultado.

<small>Fuentes: ML-3.90, ML-3.91, ML-3.92, ML-3.99, ML-3.100.</small>
:::

::: predecir 3-10-29 Tiempo y espacio de concatenar
Clasificar cómo crece cada cantidad, de tiempo (`cons`) o de espacio (operaciones pendientes y pares
descartados). Las operaciones pendientes son las que esperan a que vuelva una llamada recursiva, como
el `cons` de `concatenada`; en el momento de más, son el alto de la pila de la sección 3.7.
:::

[Solución del ejercicio 3-10-29](./soluciones-3-10.md#ejercicio-3-10-29)

::: ejercicio 3-10-30 El costo de los conjuntos
**(2)** La sección 3.8 dejó una conjetura: con conjuntos ordenados, la intersección compara mucho
menos. Escribir, como gemelas, las cuentas de comparaciones de `pertenece-ordenada?` (ejercicio
3-2-20), `interseccion`, `interseccion-ordenada` y `todos-distintos?` (ejercicio 3-8-03). Una
comparación es mirar un elemento contra otro, aunque el código pregunte dos cosas. Con las cuentas,
comprobar la tabla «Conjuntos y tablas» del texto: el peor caso de cada una, y la conjetura con dos
conjuntos de cien elementos.

<small>Fuentes: ML-4-ej6, ML-4.41, ML-4.42, ML-4.43, ML-4.44, ML-4.46, ML-4.47, ML-4.48, ML-4.49.</small>
:::

::: predecir 3-10-30 El costo de los conjuntos
Con las cuentas ya escritas de las otras operaciones de la sección 3.8, predecir cuántas comparaciones
hace cada llamada; después, clasificar cómo crece cada operación con el tamaño de los conjuntos.
:::

[Solución del ejercicio 3-10-30](./soluciones-3-10.md#ejercicio-3-10-30)

::: ejercicio 3-10-31 El costo de las tablas
**(2)** Las operaciones de tablas de la sección 3.9 comparan claves con `equal?`, una vez por cada par
que miran. Escribir funciones que cuenten esas comparaciones: `comparaciones-de-valor-de`,
`comparaciones-de-sobrescrita`, `comparaciones-de-frecuencias` y
`comparaciones-de-frecuencias-por-conteo`, con los mismos argumentos que la función que miden;
`comparaciones-de-sin-clave` ya está escrita, como modelo. Para la libreta ordenada del ejercicio
3-9-14, escribir `pares-mirados-de-figura`, cuántos pares mira `figura?`, la búsqueda que corta en el
primer nombre mayor. Las pruebas comparan las cuentas con las de la tabla «Conjuntos y tablas» del
texto.

<small>Fuentes: ML-4.81, ML-4.82, ML-4.88, ML-4.90.</small>
:::

::: predecir 3-10-31 El costo de las tablas
Clasificar cómo crece el trabajo de cada operación, de esta sección y de la práctica de la 3.9,
cuando crece el dato.
:::

[Solución del ejercicio 3-10-31](./soluciones-3-10.md#ejercicio-3-10-31)

::: ejercicio 3-10-32 El costo del producto cartesiano
**(2)** El ejercicio 3-6-20 arma el producto cartesiano concatenando los pares de cada elemento con
los del resto; el 3-8-23 los pone directamente delante, con `pares-delante`. Escribir
`cons-de-producto-cartesiano` y `cons-de-producto-de-conjuntos`, cuántos `cons` hace cada una para
armar la lista de pares, sin contar los dos de cada par `(x y)`, que son los mismos en las dos.
¿Cuántos hace cada una con conjuntos de $n$ y $m$ elementos?

<small>Fuentes: ML-4.65.</small>
:::

::: predecir 3-10-32 El costo del producto cartesiano
Clasificar cómo crece cada cuenta.
:::

[Solución del ejercicio 3-10-32](./soluciones-3-10.md#ejercicio-3-10-32)

::: ejercicio 3-10-33 Una estrategia lenta
**(2)** Dos almacenes vecinos juegan cada semana: bajan el precio (`baja`) o lo mantienen
(`mantiene`). La estrategia «mayoría» responde con la jugada que el vecino hizo más veces hasta la
semana anterior, y mantiene si empatan. `jugadas-por-mayoria`, ya escrita, recorre cada semana toda
la historia. Escribir `jugadas-con-conteos`, que da las mismas jugadas llevando en acumuladores
cuántas veces bajó y cuántas mantuvo el vecino, y las funciones que cuentan las comparaciones de las
dos versiones (cada `equal?` y cada `>` entre dos cuentas): `comparaciones-de-jugadas-por-mayoria` y
`comparaciones-de-jugadas-con-conteos`.

<small>Fuentes: P2-3, MITP-ps4prs-1, DP-3.3-4.</small>
:::

::: predecir 3-10-33 Una estrategia lenta
Clasificar cómo crece cada cuenta con la cantidad de semanas.
:::

[Solución del ejercicio 3-10-33](./soluciones-3-10.md#ejercicio-3-10-33)

::: ejercicio 3-10-34 Fuerza bruta
**(2)** `cifrada`, del ejercicio 3-5-37, corre cada letra minúscula $k$ lugares en el alfabeto. Se
intercepta un mensaje cifrado y se conoce su original. Escribir `clave-por-fuerza-bruta`, la primera
clave entre 0 y 25 con la que `cifrada` da el mensaje interceptado (`#f` si ninguna sirve), y
`claves-probadas`, cuántas claves prueba. Después, escribir `clave-de-un-par`, que encuentra la clave
a partir de una sola letra original y su cifrada, sin probar ninguna. ¿Cómo crece el trabajo de cada
una con el largo del mensaje? ¿Y la cantidad de claves posibles, si la clave fuera más grande?

<small>Fuentes: FA02-P1-5.</small>
:::

::: predecir 3-10-34 Fuerza bruta
Clasificar cómo crece cada cantidad.
:::

[Solución del ejercicio 3-10-34](./soluciones-3-10.md#ejercicio-3-10-34)

::: ejercicio 3-10-35 Un histograma ordenado por selección
**(2)** El histograma del ejercicio 3-9-30 es una lista de casilleros, cada uno con una etiqueta y una
cuenta. Escribir `casillero-mayor`, el casillero de cuenta más grande (si empatan, el primero), y
`ordenado-por-cuenta`, los casilleros de la cuenta mayor a la menor con el ordenamiento por selección
del ejercicio 3-6-24; los que empatan quedan en el orden del histograma. Escribir también
`comparaciones-de-casillero-mayor` y `comparaciones-de-ordenado-por-cuenta`, cuántas comparaciones
entre dos cuentas hace cada una. ¿Cuánto más trabaja ordenar que buscar el mayor?

<small>Fuentes: FA02-P1-10.</small>
:::

::: predecir 3-10-35 Un histograma ordenado por selección
Clasificar cómo crece cada cuenta.
:::

[Solución del ejercicio 3-10-35](./soluciones-3-10.md#ejercicio-3-10-35)

::: ejercicio 3-10-36 Reemplazar en un contenedor
**(2)** Un contenedor es la lista de las cargas que lleva, y un barco, la lista de sus contenedores.
La versión dada de `reemplazado`, que cambia cada carga `viejo` de un contenedor por `nuevo`, tiene un
error: corregirla con el menor cambio posible. Después, escribir `reemplazados`, que reemplaza en
cada contenedor de un barco, con `map`, y `comparaciones-de-reemplazados`, cuántas comparaciones con
`equal?` hace. ¿Cómo crece el trabajo con la cantidad de contenedores?

<small>Fuentes: ST98-Q1-3.</small>
:::

::: predecir 3-10-36 Reemplazar en un contenedor
`con-error` es la versión dada de `reemplazado`. Predecir el valor de cada fila, y clasificar.
:::

[Solución del ejercicio 3-10-36](./soluciones-3-10.md#ejercicio-3-10-36)

## Dificultad (3)

::: ejercicio 3-10-37 Particiones de un entero
**(3)** Un entero positivo se escribe como suma de enteros positivos de varias maneras, sin importar
el orden: 4 es 4, 3 + 1, 2 + 2, 2 + 1 + 1 y 1 + 1 + 1 + 1, cinco maneras. Escribir
`maneras-de-sumar-hasta`, de cuántas maneras se escribe $n$ con sumandos no mayores que $k$, y con
ella `maneras-de-sumar`. ¿A qué problema de la práctica se parece? Después, escribir
`maneras-de-sumar-de-cola`, que calcula lo mismo con un proceso que solo hace llamadas de cola: un
auxiliar lleva la lista de las tareas pendientes, cada una un par `(n . k)`, y cuántas maneras ya
encontró.

<small>Fuentes: 61A-H3.X1, 61A-H3.X2, 61A-H3.X3.</small>
:::

[Solución del ejercicio 3-10-37](./soluciones-3-10.md#ejercicio-3-10-37)

::: ejercicio 3-10-38 Productos de factores
**(3)** 24 se escribe como producto de dos o más factores, cada uno de por lo menos 2, de seis
maneras sin importar el orden: 2 · 12, 2 · 2 · 6, 2 · 2 · 2 · 3, 2 · 3 · 4, 3 · 8 y 4 · 6. Escribir
`maneras-de-factorizar-desde`, de cuántas maneras se escribe $n$ como producto de dos o más
factores, cada uno de por lo menos $m$, y con ella `maneras-de-factorizar`, con factores de por lo
menos 2. Si hace falta una guía, la solución empieza con tres preguntas sobre los casos.

<small>Fuentes: CA-4.12.</small>
:::

[Solución del ejercicio 3-10-38](./soluciones-3-10.md#ejercicio-3-10-38)
