# Práctica de la sección 5.6

Ejercicios de la sección «[5.6 Reducir y acumular](./seccion-5-6.md)» del
[capítulo 5](./index.md). Los dos marcados con ★, «El capítulo 3 con plegados» y
«reduccion-izquierda», están en el texto de la sección. Los de esta página
están ordenados por dificultad, y son más de los que caben en la semana: si hay una hora, el
recorrido sugerido es **5-6-11**, **5-6-15** y **5-6-16**. El resto es práctica optativa, con solución y pruebas. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-5-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `plegar-derecha` y `plegar-izquierda` son las de los
ejemplos de la sección (la operación recibe el elemento y el resultado del resto en la primera, y lo
acumulado y el elemento en la segunda); `filtrar`, `alguno?` y `todos?`, las de la sección 5.4, y
`componer`, la de la 5.5. Los ejercicios que las usan las dan ya escritas en el bloque.

## Dificultad (1)

::: ejercicio 5-6-03 Escribir los plegados
**(1)** El bloque no trae los plegados de la sección: se escriben.

- **A.** Escribir `plegar-derecha` y `plegar-izquierda` sin mirar los ejemplos
  [5-6-plegar-derecha](./seccion-5-6.md) y [5-6-plegar-izquierda](./seccion-5-6.md). En
  `plegar-derecha`, `f` recibe el elemento y el resultado del resto; en `plegar-izquierda`, lo
  acumulado y el elemento. `(plegar-derecha list 'fin '(1 2))` es `(1 (2 fin))`, y
  `(plegar-izquierda list 'ini '(1 2))`, `((ini 1) 2)`.
- **B.** La suma y el producto de una lista **no vacía** pueden terminar en la lista de un elemento,
  que es su propio resultado:

  ```scheme sin-ejecutar
  (define (suma-no-vacia l)
    (if (null? (cdr l))
        (car l)
        (+ (car l) (suma-no-vacia (cdr l)))))

  (define (producto-no-vacio l)
    (if (null? (cdr l))
        (car l)
        (* (car l) (producto-no-vacio (cdr l)))))
  ```

  Abstraer las dos en `reduccion-derecha`, que recibe `f` y devuelve la función que pliega por la
  derecha una lista no vacía, con el último elemento como valor de partida: la pareja de
  `reduccion-izquierda` del ejercicio 5-6-02. `((reduccion-derecha -) '(10 4 3))` es 9.
- **C.** `producto` y `escena-con-marcas` tienen la misma forma. La primera multiplica los números
  de una lista; la segunda pone una `x` en cada lugar de una lista de posiciones sobre la escena
  vacía, con `marcada`, que ya está escrita:

  ```scheme sin-ejecutar
  (define (producto l)
    (if (null? l)
        1
        (* (car l) (producto (cdr l)))))

  (define (escena-con-marcas posiciones)
    (if (null? posiciones)
        escena-vacia
        (marcada (car posiciones) (escena-con-marcas (cdr posiciones)))))
  ```

  Escribir las dos sin recursión propia, con un solo plegado cada una.
  `(escena-con-marcas '(1 4))` es `(- x - - x - - -)`.
- **D.** Escribir `construir-lista`, que recibe un natural `n` y una función `f`, y devuelve la
  lista `(f 0)`, `(f 1)`, …, `(f (- n 1))`. `(construir-lista 4 (lambda (i) (* i i)))` es
  `(0 1 4 9)`.

<small>Fuentes: ML-6.82, ML-6.91, C311-a1-17, HtDP2e-ej-251, HtDP2e-ej-252, CA-7.5,
CS017-F17-HW6-4, HtDP2e-ej-257, WFM-ej-suma-a-plegar.</small>
:::

[Solución del ejercicio 5-6-03](./soluciones-5-6.md#ejercicio-5-6-03)

::: predecir 5-6-04 Reducciones conocidas
**(1)** Muchas funciones conocidas son un solo plegado. El bloque trae `plegar-derecha`,
`plegar-izquierda`, `pertenece?` (sección 3.2), `lado-a-lado` (ejemplo
[5-5-colchas](./seccion-5-5.md)) y unos datos. Escribir en cada fila una expresión **con un
plegado** que dé lo que se pide, sin definir funciones nuevas; alguna `lambda` hace falta. Al final,
elegir qué hace un procedimiento escrito con un plegado.

<small>Fuentes: ML-6.87, ML-6.90, HtDP2e-ej-272, HtDP2e-ej-290, FRBA-G4-OSL19..21,
CS2500-S23-HW9-4, MITP-ps5adv-Pre1, WFM-ej-instancias-plegar, WFM-ej-concatenar-plegar.</small>
:::

[Solución del ejercicio 5-6-04](./soluciones-5-6.md#ejercicio-5-6-04)

::: ejercicio 5-6-05 Con un plegado
**(1)** El bloque trae `plegar-derecha` y `plegar-izquierda`, de la sección; `union` y `agregado`, de
la sección 3.8; y la barrera de empleado de la sección 4.1, con `crea-empleado`, `empleado-tarifa` y
`empleado-horas`. Escribir cada función con un plegado, a lo sumo con un `map` antes, y sin que se
llame a sí misma.

- **A.** `union-de-todos`, la unión de una lista de conjuntos. La de ninguno es el conjunto vacío.
  `(union-de-todos '((1 3) (3 5) ()))` es `(1 3 5)`, en algún orden.
- **B.** `ampliado`, que recibe un conjunto `s` y una lista `l`, y da el conjunto `s` con los
  elementos de `l` agregados. `(ampliado '(1 2) '(2 3 3))` es `(1 2 3)`, en algún orden.
- **C.** `invertida-sobre`, la de la sección 3.7: los elementos de `l`, en orden inverso, delante de
  la lista `hechos`. Con `plegar-izquierda`. `(invertida-sobre '(a b c) '(x y))` es `(c b a x y)`.
- **D.** `total-de-horas`, las horas trabajadas por todos los empleados de una lista, y
  `tarifa-promedio`, el promedio simple de sus tarifas (la lista no es vacía).
- **E.** `mayor-o-cero`, el mayor de una lista de números no negativos, o 0 si la lista es vacía.
- **F.** `total-de-la-compra`: cada renglón de una compra es una lista `(producto cantidad precio)`,
  con el precio por unidad. `(total-de-la-compra '((pan 4 250) (te 1 900)))` es 1900.
- **G.** `con-palabra-duplicada`, que recibe un valor `p` y una lista, y da la lista con cada
  aparición de `p` escrita dos veces. `(con-palabra-duplicada 'ja '(ja que ja))` es
  `(ja ja que ja ja)`.
- **H.** Dos funciones de una guía de la Facultad Regional Buenos Aires. Completar la `lambda` de
  `multiplo-de-alguno?`, del ejercicio 3-8-20: si `n` es múltiplo de alguno de los números de `ds`. Y
  el total de kilos de un pedido, una lista de pares `(producto . kilos)`, dos veces:
  `total-de-kilos`, con un solo plegado, y `total-de-kilos-con-map`, con `map` y un plegado.

<small>Fuentes: ML-6.88, ML-6.95, ML-6.96, ML-6.98, CS2500-S23-HW9-5, CS2500-F14-Ex2-5a,
CS2500-S23-Lab9-6 (L-99 P14, variante), FRBA08-G4-2.1..2.4.</small>
:::

[Solución del ejercicio 5-6-05](./soluciones-5-6.md#ejercicio-5-6-05)

::: predecir 5-6-06 Predecir plegados
**(1)** El bloque trae los dos plegados, `filtrar` (sección 5.4), `todos?` (ejemplo
[5-6-plegar-derecha](./seccion-5-6.md)) y algunas funciones y datos.

- **A.** Predecir el valor de cada expresión. Si da un error, la respuesta es `error`. Hay
  procedimientos que reciben más o menos argumentos de los que se les pasan.
- **B.** Completar los huecos `___` de cada expresión y escribirla entera.
- **C.** Escribir la firma de `misterio` y la de una `lambda`, como listas citadas (como en el
  ejercicio 5-1-17).
- **D.** Escribir, paso a paso, las trazas de un plegado por la derecha y otro por la izquierda que
  juntan nombres con `string-append`. Cada paso es la expresión entera, como en el ejercicio 5-1-04.

<small>Fuentes: UA-P05-E3, CS3-fa91-mt2-P2, CS3-sp92-mt2-P3c, CS2500-S23-Lab9-3,
HtDP2e-ej-283.</small>
:::

[Solución del ejercicio 5-6-06](./soluciones-5-6.md#ejercicio-5-6-06)

::: predecir 5-6-07 Qué abstracción
**(1)** `map`, `filtrar` y los plegados recorren una lista elemento por elemento, y cada uno arma un
resultado distinto.

- **A.** Para cada tarea, elegir la abstracción que la hace sola, con la función adecuada como
  argumento, o `ninguna` si no hay una lista que recorrer.
- **B.** Cada fila muestra las cuentas en que se desarma una llamada. Elegir qué abstracción las
  produce.
- **C.** Un plegado con `even?`, que recibe un solo argumento, termina en un error. Elegir en qué
  cuentas se desarma antes.
- **D.** Completar los huecos para que cada expresión dé 5. La última fila cuenta sin `length`.

<small>Fuentes: CS2500-S23-Lab9-4, CS3-fa91-mt2-P1, CS3-sp92-f-P3a, CS3-sp92-f-P3b.</small>
:::

[Solución del ejercicio 5-6-07](./soluciones-5-6.md#ejercicio-5-6-07)

::: ejercicio 5-6-08 Lluvia por mes
**(1)** `lluvias` es una tabla de la sección 3.9 que asocia a cada mes los milímetros que llovieron.
El bloque trae `plegar-derecha`, `filtrar`, `pertenece?` y `valor-de`. Ninguna de las funciones
pedidas se llama a sí misma.

- **A.** `lluvia-total`, que recibe una lista de meses y la tabla, y da la lluvia de esos meses: con
  `map`, que busca cada mes en la tabla con `valor-de` (un mes que no está suma 0), y un plegado.
  `(lluvia-total '(marzo enero) lluvias)` es 275.
- **B.** `lluvia-de-la-tabla` hace la misma cuenta recorriendo la tabla en lugar de la lista: se queda
  con los pares de los meses pedidos, saca los milímetros de cada uno y los suma. Completar los tres
  huecos.
- **C.** `talle-desde`, del ejercicio 3-9-41, sin recursión propia, con un plegado: el talle de una
  medida según una tabla de rangos contiguos `(hasta . talle)`, el primero de los cuales empieza en
  `desde`, o `sin-talle` si la medida queda afuera. `(talle-desde 97 86 rangos-de-saco)` es `m`.

<small>Fuentes: CS3-sp92-mt2-P1, CS3-sp92-mt2-P4.</small>
:::

::: predecir 5-6-08 Meses repetidos y ausentes
Las dos versiones de la lluvia total no siempre dan lo mismo. Predecir el valor de cada expresión,
escrita con las mismas piezas que las partes **A** y **B**. Si da un error, la respuesta es `error`.

<small>Fuentes: CS3-sp92-mt2-P2, CS3-sp92-mt2-P5.</small>
:::

[Solución del ejercicio 5-6-08](./soluciones-5-6.md#ejercicio-5-6-08)

::: ejercicio 5-6-09 Promedios y máximos
**(1)** El bloque trae `plegar-derecha`, `plegar-izquierda`, `acumula` (la de la cátedra, del ejemplo
[5-6-plegar-derecha](./seccion-5-6.md)) y `filtrar`. Ninguna de las funciones pedidas se llama a sí
misma: se escriben con `map`, `filtrar` y plegados.

- **A.** `promedio-ponderado`: cada materia de una lista no vacía es un par `(nota . horas)`, y cada
  nota pesa en el promedio tantas veces como horas tiene la materia.
  `(promedio-ponderado '((4 . 2) (9 . 3)))` es 7: $(4 \cdot 2 + 9 \cdot 3) / 5$.
- **B.** `prioridad-maxima`: la mayor prioridad de una lista de reglas de un sistema experto, o 0 si
  no hay reglas. Las prioridades son naturales positivos, y el bloque trae `crea-regla` y
  `regla-prioridad`.
- **C.** `precio-maximo`: el mayor precio de una lista de productos `(nombre . precio)`, o 0 si es
  vacía, con `acumula`. Y `mas-caro`: el producto entero de mayor precio de una lista no vacía; si
  hay un empate, el primero. `(mas-caro '((te . 900) (cafe . 4200)))` es `(cafe . 4200)`.
- **D.** `suma-de-cubos-de-impares`: la suma de los cubos de los impares de una lista de enteros.
  `(suma-de-cubos-de-impares '(1 2 3))` es 28.

<small>Fuentes: CS3-fa91-f-P1, CS3-sp92-f-P7a, FT98-PS2-C4, FT98-PS2-T3.</small>
:::

[Solución del ejercicio 5-6-09](./soluciones-5-6.md#ejercicio-5-6-09)

::: ejercicio 5-6-39 Una cadena repetida n veces
**(1)** Escribir `cadena-repetida`, del ejemplo 3-6-repetida, sin recursión: la cadena `s` escrita `n`
veces seguidas. Con `intervalo`, que el bloque trae, `map` y un plegado con `string-append`. Con `n`
igual a 0, da la cadena vacía. `(cadena-repetida "ja" 3)` es `"jajaja"`.

<small>Fuentes: DP-6.1-4.</small>
:::

[Solución del ejercicio 5-6-39](./soluciones-5-6.md#ejercicio-5-6-39)

## Dificultad (2)

::: ejercicio 5-6-10 Componer una lista de funciones
**(2)** La `compuesta` del ejemplo [5-6-plegar-derecha](./seccion-5-6.md) pliega una lista de
funciones con `componer`, y la última de la lista se aplica primero. La `encadenada` del ejercicio
★ 5-5-01 las aplica al revés: primero la primera. El bloque trae `plegar-derecha`,
`plegar-izquierda`, `componer` y `elevada` (del ejercicio 5-5-16). Ninguna de las tres funciones
pedidas se llama a sí misma: cada una es un solo plegado.

- **A.** `encadenada`, que recibe una lista de funciones de un argumento y devuelve la función que
  las aplica en orden: primero la primera, al resultado la segunda, y así. Con la lista vacía, la
  función que devuelve su argumento sin cambios. `((encadenada (list cdr car)) '(1 2 3))` es 2.
- **B.** `suma-de-valores-en`, la suma de los valores de las funciones de `fs` en `x`, como la del
  ejercicio 5-5-03 pero sin `apply`. `(suma-de-valores-en (list abs - (lambda (x) (* 3 x))) -5)` es
  -5.
- **C.** `suma-de-funciones`, la del ejercicio 5-5-16: la función que en `x` vale la suma de los
  valores de las funciones de `fs` en `x`. `((suma-de-funciones (list abs -)) -3)` es 6.

<small>Fuentes: COMP210-S03-Ex2-2, PY-fa17-lab13.compose-all, CS2500-F14-Ex2-4b.</small>
:::

::: predecir 5-6-10 Predecir composiciones plegadas
El bloque trae los dos plegados, `componer`, `sucesor` y `doble`. Predecir el valor de cada
expresión. Si da un error, la respuesta es `error`; si es un procedimiento, `procedimiento`.
:::

[Solución del ejercicio 5-6-10](./soluciones-5-6.md#ejercicio-5-6-10)

::: predecir 5-6-11 Cuándo coinciden los dos plegados
**(2)** Con la suma, los dos plegados dan lo mismo; con la resta, no. ¿De qué depende?

- **A.** Predecir el valor de cada expresión. Las inexactas se escriben como las escribe el
  intérprete.
- **B.** Para cada operación y valor inicial, decidir si `(plegar-derecha f inicial l)` y
  `(plegar-izquierda f inicial l)` dan lo mismo para cualquier lista `l`.
- **C.** El bloque trae tres versiones de `absolutas`, que pasa de distancias relativas (cada una
  desde el punto anterior) a distancias desde el principio: `(5 3 4)` da `(5 8 12)`. Contar el
  trabajo de cada una con una lista de 1000 distancias.

<small>Fuentes: 61A-H5.9, CS2500-S23-Lab11-1, CS2500-S23-Lab11-2, HtDP2e-ej-491.</small>
:::

[Solución del ejercicio 5-6-11](./soluciones-5-6.md#ejercicio-5-6-11)

::: ejercicio 5-6-12 map, filtrar y más con un plegado
**(2)** Muchas funciones de las secciones anteriores son plegados disfrazados. El bloque trae
`plegar-derecha`, `plegar-izquierda`, `reduccion-izquierda` (la del ejercicio ★ 5-6-02, escrita con
`plegar-izquierda`) y `mapeo-aplanado` (de la sección 5.2). Ninguna de las funciones pedidas se llama
a sí misma, y cada una usa un solo plegado, o una sola llamada a `mapeo-aplanado`. `largo` y `mapeo`
ya están en el ejercicio ★ 5-6-01.

Con `plegar-derecha`:

- **A.** `filtrar`, la de la sección 5.4. `(filtrar even? '(3 8 5 2))` es `(8 2)`.
- **B.** `cuantos-cumplen`, cuántos elementos de `l` cumplen `p` (ejercicio 5-1-17), y `suma-segun`,
  la suma de los valores de `f` en los elementos de `l` (ejercicio 5-2-13).
  `(suma-segun string-length '("sol" "" "nube"))` es 7.
- **C.** `tomar-mientras`, la del ejercicio 5-4-14: los primeros elementos de `l`, mientras cumplen
  `p`. `(tomar-mientras odd? '(3 5 4 7))` es `(3 5)`.
- **D.** `concatenada`, la de la sección 3.3: los elementos de `l1` seguidos de los de `l2`.
- **E.** `valor-del-polinomio`, el valor en `x` del polinomio de coeficientes $a_0, a_1, \ldots,
  a_n$ (en ese orden en la lista), por la regla de Horner:
  $a_0 + x\,(a_1 + x\,(a_2 + \cdots + x\,a_n))$. `(valor-del-polinomio 3 '(4 0 -1 2))` es 49, el
  valor de $4 - x^2 + 2x^3$ en 3.
- **F.** `valores-en`, la del ejercicio 5-5-03: la lista de los valores de las funciones de `fs` en
  `x`. `(valores-en (list abs - (lambda (x) (+ x 3))) -2)` es `(2 2 1)`.
- **G.** `mejores-notas`, la mejor nota de cada alumno de un curso, dado como una lista con las notas
  de cada alumno (ninguna lista vacía). `(mejores-notas '((7 5 9) (4 6 2) (10 8)))` es `(9 6 10)`.
- **H.** `unidos`, la del ejercicio 5-2-12: `(op x1 (op x2 ... (op xn-1 xn)))`, para una lista no
  vacía. `(unidos - '(10 4 3))` es 9, y `(unidos list '(1 2 3))`, `(1 (2 3))`.

Con `plegar-izquierda`:

- **I.** `rechazados`, la del ejercicio 5-4-01: los elementos de `l` que no cumplen `p`, en el orden
  de `l`. `(rechazados even? '(3 8 5 2))` es `(3 5)`.
- **J.** `multiplo-de-alguno?`, si `n` es múltiplo de alguno de los números de una lista de
  divisores (`(multiplo-de-alguno? 21 '(2 5 7))` es `#t`), y `aprobado?`, si todas las notas de una
  lista son 4 o más (`(aprobado? '(8 3 10))` es `#f`).

Con `reduccion-izquierda`, sin valor inicial:

- **K.** `cabeza`, el primer elemento de una lista no vacía.
- **L.** `maximo-segun`, el elemento de una lista no vacía con el mayor valor de `f`; en un empate,
  el primero. `(maximo-segun string-length '("ala" "nube" "sol" "dato"))` es `"nube"`.

Con `mapeo-aplanado`:

- **M.** `positivos-y-negativos`, cada número de `l` seguido de su opuesto.
  `(positivos-y-negativos '(4 -1))` es `(4 -4 -1 1)`.

**(3)** Con un solo plegado, cualquiera de los dos:

- **N.** `cremallera-con`, la lista `(f x1 y1) (f x2 y2) ...`, hasta que se acaba la más corta de
  `l1` y `l2`, como `cremallera` del ejercicio 3-5-04. Sin `map` de dos listas.
  `(cremallera-con + '(1 2 3) '(10 20 30))` es `(11 22 33)`.
- **O.** `repartida`, la lista de dos listas: los elementos de `l` en lugar impar (primero, tercero,
  …) y los de lugar par, cada una en su orden. `(repartida '(a b c d e))` es `((a c e) (b d))`.

<small>Fuentes: HtDP2e-ej-291, COMP210-S03-HW8-5, MK-F-1..11, PRE-3.1b, ST98-PS4-T1,
CS017-F17-HW6-5.</small>
:::

[Solución del ejercicio 5-6-12](./soluciones-5-6.md#ejercicio-5-6-12)

::: ejercicio 5-6-13 Acumular los términos de una serie
**(2)** La `sumatoria` de la sección 5.2 suma `(termino a)`, `(termino (siguiente a))`, … mientras
el valor no pasa de `b`. El bloque la trae, con `primo?` del ejercicio 2-5-02.

- **A.** Escribir `productoria`, la pareja de `sumatoria` para el producto; la productoria de
  ningún término es 1. `(productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) 5)` es 120.
- **B.** Escribir `factorial` con `productoria`, sin recursión.
- **C.** Escribir `acumulacion`, que generaliza las dos: recibe además la operación `op` y el valor
  de ningún término, `inicial`. Las cuentas se anidan como en `sumatoria`:
  `(op (termino a) (op … inicial))`.
  `(acumulacion + 0 (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 4)` es 30.
- **D.** Escribir `acumulacion-filtrada`, que recibe además un predicado `pasa?` y acumula solo los
  términos de los valores `i` que lo cumplen; los demás se saltean.
- **E.** Con `acumulacion-filtrada` y sin recursión, `suma-de-primos`, la suma de los primos entre
  `a` y `b`. `(suma-de-primos 10 20)` es 60.
- **F.** Con `acumulacion-filtrada` y sin recursión, `producto-de-coprimos`, el producto de los
  enteros positivos menores que `n` que no tienen divisores comunes con `n` (su `gcd` con `n` es 1).
  `(producto-de-coprimos 10)` es 1 · 3 · 7 · 9 = 189.

<small>Fuentes: 61A-H2.1a, 61A-H2.1b, 61A-H2.1c, PY-fa22-hw08.accumulate.</small>
:::

[Solución del ejercicio 5-6-13](./soluciones-5-6.md#ejercicio-5-6-13)

::: ejercicio 5-6-14 Encontrar el error
**(2)** Las dos funciones del bloque tienen errores: encontrarlos y corregirlos.

- **A.** `minimo` da el menor número de una lista no vacía con un plegado y `menor-de-dos`. Con
  `(4 9 2)` da bien, 2; con `(2 9 4)` da 4.
- **B.** `suma-de-cuadrados` da la suma de los cuadrados de una lista (la de la vacía es 0) con
  `reduccion-derecha`, la del ejercicio 5-6-03. Con `(1 2 3)` da 122, en lugar de 14.

<small>Fuentes: CS3-fa91-mt2-P3a, CS3-fa91-mt2-P3b, CS3-sp01-mt1-P4a, CS3-sp01-mt1-P4b.</small>
:::

::: predecir 5-6-14 Qué listas lo revelan
Las tablas usan la versión con error de `minimo`, que el bloque llama `minimo-con-error`.

- **C.** Predecir sus valores y decidir con qué listas da bien a pesar del error.
- **D.** Para la `suma-de-cuadrados` del bloque, sin corregir, decidir qué da con `(1 2 3)` después
  de cada cambio, hecho solo.
:::

[Solución del ejercicio 5-6-14](./soluciones-5-6.md#ejercicio-5-6-14)

::: ejercicio 5-6-15 Completar plegados
**(2)** Completar cada hueco `...` con una sola expresión. Ninguna función se llama a sí misma.

- **A.** `division-elegida` es la reducción por la derecha (con `reduccion-derecha`, del ejercicio
  5-6-03) de una lista de cuatro procedimientos, `(list + / * -)`. Completar el hueco con una función
  de dos argumentos para que el resultado sea la división: `(division-elegida 12 4)` tiene que dar 3.
- **B.** `cuantos-cumplen`: cuántos elementos de una lista cumplen un predicado, con un solo
  plegado y sin filtrar. `(cuantos-cumplen even? '(3 4 7 8))` es 2.
- **C.** `ultimo-que-cumple`: el último elemento de una lista que cumple un predicado, o `#f` si
  ninguno cumple, con un plegado por la izquierda. `(ultimo-que-cumple even? '(3 4 7 8 9))` es 8.

<small>Fuentes: CS3-fa02-f-P1e, CS3-fa00-f-P5b.</small>
:::

[Solución del ejercicio 5-6-15](./soluciones-5-6.md#ejercicio-5-6-15)

::: ejercicio 5-6-16 Consultas con plegados
**(2)** El bloque trae `plegar-derecha`, `plegar-izquierda`, `filtrar` y `todos?`, y los datos de los
ejercicios 3-9-17 y 4-1-38. Ninguna de las funciones pedidas se llama a sí misma.

- **A.** `con-izquierda-sumada`, que recibe un número `n` y una lista de pares, y da los pares con `n`
  sumado a su `car`. `(con-izquierda-sumada 10 '((1 . 3) (0 . 9)))` es `((11 . 3) (10 . 9))`.
- **B.** `el-mayor`, que recibe un predicado `mayor?` (si su primer argumento es mayor que el segundo)
  y una lista no vacía, y da su mayor elemento según `mayor?`; si dos empatan, el primero. Completar
  la `lambda` del plegado. `(el-mayor > '(3 8 5))` es 8, y `(el-mayor < '(3 8 5))`, 3. La guía de
  Alicante la llama `busca-mayor`; aquí se nombra por lo que devuelve.
- **C.** `todos-por-debajo?`, que recibe una lista de listas no vacías de números y un número `n`, y
  dice si todos los números son menores que `n`, con `todos?` y `el-mayor`. Y
  `todos-por-debajo-con-plegado?`, lo mismo, con plegados y sin `todos?`.
  `(todos-por-debajo? '((10 30) (1 50)) 40)` es `#f`.
- **D.** Un alumno es una lista `(nombre parcial-1 parcial-2)`, y un parcial se aprueba con 6.
  `cuantos-aprueban-solo-el-primero`: cuántos alumnos aprobaron el primer parcial y no el segundo,
  con un plegado y sin `filtrar`. `nombres-de-aprobados`: los nombres de los que tienen un promedio de
  6 o más, en su orden. `promedios-de-parciales`: el par con el promedio del curso en el primer
  parcial y en el segundo, con un solo plegado (el curso no es vacío).
- **E.** `multiplos-y-no-multiplos`, que recibe `k` y una lista de enteros, y da el par
  `(m . n)`: cuántos son múltiplos de `k` y cuántos no, con un solo plegado.
  `(multiplos-y-no-multiplos 3 '(3 4 6))` es `(2 . 1)`.
- **F.** El campeonato del ejercicio 3-9-17: `tablas-sumadas` y `puntos-acumulados`, con un plegado
  cada una (y un `map` en la segunda). El bloque trae lo demás, y `tabla-de-posiciones` las usa.
- **G.** `resumen`, del ejercicio 4-1-38: el par `(saldo . conceptos)` de una lista de movimientos,
  con un plegado. El bloque trae `efecto` y `concepto`.

<small>Fuentes: UA-P05-E5, UA-P10-E2/E5, CS2500-F17-Ex2-2.</small>
:::

::: predecir 5-6-16 Predecir consultas
Predecir el valor de cada expresión, con los plegados, `filtrar` e `intervalo` (de la sección 3.6).
Si da un error, la respuesta es `error`.

<small>Fuentes: UA-P10-E2/E5.</small>
:::

[Solución del ejercicio 5-6-16](./soluciones-5-6.md#ejercicio-5-6-16)

::: ejercicio 5-6-17 Matrices como listas de listas
**(2)** Un vector es una lista de números, y una matriz, una lista de filas del mismo largo, con al
menos una fila: `((1 2 3) (4 5 6))` tiene dos filas y tres columnas. El bloque trae `plegar-derecha`
de la sección. Sin recursión, salvo en **A**:

- **A.** `plegar-n`, que recibe `f`, `inicial` y una lista de listas del mismo largo (al menos una),
  y devuelve la lista de los plegados por la derecha de cada **columna**: el de los primeros de
  cada lista, el de los segundos, y así. `(plegar-n + 0 '((1 2 3) (4 5 6) (7 8 9) (10 11 12)))` es
  `(22 26 30)`.
- **B.** `producto-interno` (el producto escalar de dos vectores): la suma de los productos de los
  elementos que están en la misma posición, como un plegado del `map` de los productos.
  `(producto-interno '(1 2 3) '(4 5 6))` es 32.
- **C.** `matriz-por-vector`: el vector de los productos internos de cada fila de `m` con `v`.
- **D.** `transpuesta`: las columnas de `m` como filas, con `plegar-n`.
- **E.** `matriz-por-matriz`: el producto de `a` por `b`. El elemento de la fila $i$ y la columna
  $j$ es el producto interno de la fila $i$ de `a` con la columna $j$ de `b`.
  `(matriz-por-matriz '((1 2) (3 4)) '((5 6) (7 8)))` es `((19 22) (43 50))`.

<small>Fuentes: 61A-H5.7, 61A-H5.8, ML-6.89, TSPL-12.1.5, CS017-F17-HW8, WFM-ej-suma-matriz.</small>
:::

::: predecir 5-6-17 Matrices como listas de listas
El bloque trae `plegar-derecha` y la matriz `m`, `((3 1 4) (1 5 9) (2 6 5))`. Escribir cada
expresión pedida, sin recursión.
:::

[Solución del ejercicio 5-6-17](./soluciones-5-6.md#ejercicio-5-6-17)

::: predecir 5-6-18 Emparejar plegados de listas anidadas
**(2)** El bloque trae `plegar-profundo`, el plegado de una lista anidada a cualquier profundidad.
Tiene las tres preguntas de la sección 4.5: la lista vacía vale `inicial`; si el primero es un
átomo, `hoja` lo convierte; si es una lista, se pliega también; y `combinar` junta el resultado del
primero con el del resto. También trae una lista anidada `l`, `(a (b c) ((d)) e)`, y el árbol
`ejemplo` del ejercicio 4-2-08, `(5 (8 3 -2) 11)`, donde una hoja es el valor mismo y un nodo, la
lista `(valor izq der)`.

- **A.** Emparejar cada llamada con lo que hace. Una de las descripciones no le corresponde a
  ninguna.
- **B.** Predecir el valor de cada expresión. Si da un error, la respuesta es `error`.
- **C.** Escribir con `plegar-profundo`, sin recursión, cada expresión pedida sobre `ejemplo`.

<small>Fuentes: Q2-8, Q2-9, Q2-10, Q2-11, Q2-12.</small>
:::

[Solución del ejercicio 5-6-18](./soluciones-5-6.md#ejercicio-5-6-18)

::: ejercicio 5-6-19 Plegar listas anidadas y ensamblados
**(2)** Tres recursiones de capítulos anteriores, escritas como plegados. Sin recursión, salvo en
`plegar-linea`. El bloque trae `plegar-derecha`, `filtrar` (sección 5.4) y `plegar-profundo`, del
ejercicio 5-6-18, además de los datos de cada parte.

- **A.** Con `plegar-profundo`, en una línea cada una, las funciones de la sección 4.5:
  `cantidad-atomos`, `apariciones-profundas`, `aplanada` y `profundidad` (1 para la vacía y para
  una lista plana, y uno más por cada nivel de sublistas: `(profundidad '(a (b (c)) d))` es 3).
  Como en la sección 4.5, la lista vacía de adentro de otra es un átomo.
- **B.** La línea de ensamblado del ejercicio 4-4-17. Escribir `plegar-linea`, que recibe una
  función `valor` de una estación, una operación `combinar` y una estación `e`, y suma el valor de
  `e` a los resultados de sus ramas juntados con `combinar` desde 0; el resultado de cada rama es
  `plegar-linea` de ella. Con `map` y `plegar-derecha` para las ramas. Después, con `plegar-linea`
  y en una línea cada una, `horas-en-serie`, `cantidad-estaciones` y `horas-en-paralelo`, que en
  4-4-17 llevaban cada una su función para la lista de ramas.
- **C.** La lista de materiales del ejercicio 4-4-30: `agrupada`, la tabla que suma las cantidades
  de los pares con la misma clave, con `plegar-derecha` y `sumada`, y `materias-primas`, los
  productos cuya lista de líneas es vacía, en el orden de la tabla, con `filtrar` y `map`.

<small>Fuentes: 61A-MT2-3.P2, FT98-PS2-C14.</small>
:::

[Solución del ejercicio 5-6-19](./soluciones-5-6.md#ejercicio-5-6-19)

::: ejercicio 5-6-20 Acumulaciones parciales
**(2)** Un plegado da solo el último valor de lo acumulado. Las funciones de este ejercicio dan
todos los valores intermedios, y por eso devuelven un elemento más que la lista que reciben.

- **A.** Escribir `acumulados-izquierda`, que da la lista `inicial`, `(f inicial x1)`,
  `(f (f inicial x1) x2)`, …, hasta el valor de `(plegar-izquierda f inicial l)`. Como en
  `plegar-izquierda`, `f` recibe lo acumulado primero. `(acumulados-izquierda + 0 '(1 2 3 4))` es
  `(0 1 3 6 10)`.
- **B.** Escribir `acumulados-derecha`, que da la lista de los valores de `plegar-derecha` sobre `l`,
  sobre su `cdr`, sobre su `cddr`, …, hasta `inicial`, que va último. Como en `plegar-derecha`, `f`
  recibe el elemento primero. `(acumulados-derecha + 0 '(1 2 3))` es `(6 5 3 0)`.
- **C.** Sin recursión, con **A** o con **B**: `sumas-parciales`, la lista 0, $x_1$, $x_1 + x_2$, …;
  `productos-parciales`, la lista 1, $x_1$, $x_1 x_2$, …; y `sumas-desde-la-derecha`, la suma de
  todos, la de todos menos el primero, …, 0. `(productos-parciales '(2 3 4))` es `(1 2 6 24)`.
- **D.** Sin recursión, `puntajes-acumulados`. Cada ronda de un juego de dos personas es un par
  `(a . b)` con los puntos que hizo cada una; el resultado es la lista de los totales después de cada
  ronda, empezando por `(0 . 0)`. `(puntajes-acumulados '((3 . 1) (0 . 2)))` es
  `((0 . 0) (3 . 1) (3 . 3))`.

<small>Fuentes: ML-6.94, ML-7.74, ML-7.75, DP-3.3-6.</small>
:::

[Solución del ejercicio 5-6-20](./soluciones-5-6.md#ejercicio-5-6-20)

::: ejercicio 5-6-21 El torneo del dilema
**(2)** El dilema del prisionero de los ejercicios [5-3-24 y 5-3-25](./practica-5-3.md),
[5-4-11](./practica-5-4.md) y [5-5-12](./practica-5-5.md): las jugadas son `coopera` y
`traiciona`, y la historia de un jugador es la lista de sus jugadas, la más reciente primero. En el
torneo, todas las estrategias de dos jugadores llevan **semilla**: reciben `(mias suyas semilla)` y
devuelven `(jugada . semilla-nueva)`, y `con-semilla` se la da a una estrategia que no la usa. Una
`estrategia-3` recibe `(mias suyas-1 suyas-2)` y devuelve una jugada, sin semilla. El bloque trae
los plegados de la sección, `intervalo` (3.6), la tabla de pagos y `puntos-de`, tres estrategias de
5-3-24, `con-semilla`, `azarosa` (coopera si el sorteo de 0 a 999 da menos de 500), la tabla de
pagos de tres, `pagos-3` y `resumen-de-historias`. Nada imprime: cada partida devuelve lo que pasó.

- **A.** `partida`: recibe dos estrategias con semilla, `e1` y `e2`, una cantidad de rondas y una
  semilla, y devuelve la lista `(historia-1 historia-2 semilla-final)`. En cada ronda, `e1` juega
  con la semilla que dejó la ronda anterior, y `e2`, con la que dejó `e1`. Con un plegado sobre
  `(intervalo 1 rondas)`, en el que lo acumulado es esa misma lista.
- **B.** `puntos-totales`: los puntos que gana quien jugó la historia `mias` contra la historia
  `suyas`, con `map` y un plegado. `(puntos-totales '(coopera traiciona) '(coopera coopera))` es 8.
- **C.** `fila-de-promedios`: recibe una estrategia `e1`, una lista de rivales, las rondas y una
  semilla, y devuelve el par `(fila . semilla-final)`. `fila` tiene, para cada rival en orden, los
  puntos por ronda que gana `e1` en una partida contra él. Cada partida empieza con la semilla que
  dejó la anterior.
- **D.** `matriz-de-promedios`: el torneo de todos contra todos. Recibe una lista de estrategias,
  las rondas y una semilla, y devuelve la lista de las filas de cada estrategia contra todas, ella
  misma incluida. Cada fila empieza con la semilla que dejó la anterior. Jugar el torneo entre
  cinco estrategias y comentar quién gana más contra quién.
- **E.** De a tres. `partida-3` recibe tres estrategias-3 y las rondas, y devuelve
  `(historia-1 historia-2 historia-3)`; cada estrategia recibe su historia y después las de los
  otros dos, en el orden del juego: `e1` ve `(h1 h2 h3)`, `e2` ve `(h2 h1 h3)` y `e3` ve
  `(h3 h1 h2)`. `puntos-totales-3` recibe las tres historias y devuelve la lista de los puntos de
  cada jugador, según `tabla-de-pagos-3`.
- **F.** `resumen-de-historias`, dada, resume lo que hizo un jugador de tres en tres situaciones,
  según cuántos rivales traicionaron en la ronda anterior (ninguno, uno o los dos): para cada una,
  el par `(cooperaciones . veces)`. `probabilidades-de-cooperar` recibe un resumen y devuelve, para
  cada situación, la fracción de las veces en que el jugador cooperó, o `#f` si la situación no se
  dio nunca. `(probabilidades-de-cooperar '((3 . 4) (0 . 0) (1 . 3)))` es `(3/4 #f 1/3)`.

<small>Fuentes: P2-9, MITP-ps4prs-6, P2-13, P2-2, FT96-PS3-P1, ST97-PS3.</small>
:::

[Solución del ejercicio 5-6-21](./soluciones-5-6.md#ejercicio-5-6-21)

::: ejercicio 5-6-22 Recorrer un grafo con orden superior
**(2)** Los grafos de la sección 4.7, como listas de adyacencia. El bloque trae `vecinos`, la red y
el sitio web `paginas` de los ejemplos de 4.7, la tabla `textos` con las palabras de cada página,
`valor-de` y `sobrescrita` (3.9), el recorrido en anchura de 4-7-anchura, `plegar-izquierda` y
`alguno?` (5.4), que devuelve el primer valor de `p` que no es `#f`. Ninguna de las funciones
pedidas recorre una lista de vecinos con su propia recursión: lo hacen `alguno?` o un plegado.

- **A.** `camino`: un camino de `origen` a `destino` que no repite nodos, o `#f`, como el del
  ejemplo [4-7-camino](../capitulo-04-arboles-y-grafos/seccion-4-7.md). La búsqueda entre los
  vecinos, que allí hacía `camino-desde-alguno`, la hace `alguno?`.
  `(camino 'prolog 'noticias paginas)` es `(prolog inicio noticias)`.
- **B.** `visitados-desde`, la del ejemplo 4-7-profundidad, con un plegado por la izquierda sobre
  los vecinos en lugar de `visitados-desde-lista`.
- **C.** `plegar-grafo`: recibe `f`, un valor inicial, un nodo `n` y un grafo, y pliega por la
  izquierda los nodos que se alcanzan desde `n`, en el orden del recorrido en profundidad:
  `(f acumulado nodo)`. Sin armar la lista del recorrido: lo acumulado es el par
  `(visitados . valor)`. `(plegar-grafo (lambda (k nodo) (+ k 1)) 0 'inicio paginas)` es 6.
- **D.** `plegar-grafo-en-anchura`: lo mismo, en el orden del recorrido en anchura.
- **E.** `indice-del-sitio`: recibe una página de inicio, un sitio y la tabla de textos, y devuelve
  una **función** que recibe una palabra y da la lista de las páginas alcanzables desde el inicio
  que la contienen, en el orden del recorrido en profundidad y cada una una sola vez. El índice se
  arma con `plegar-grafo`, una sola vez, sin nada mutable; la función devuelta solo lo consulta.
  `((indice-del-sitio 'inicio paginas textos) 'funciones)` es `(scheme ejercicios)`. Probarlo con
  otras palabras y otras páginas de inicio.

<small>Fuentes: HtDP2e-ej-475, P3-5a, P3-5b, P3-5c, P3-5d.</small>
:::

[Solución del ejercicio 5-6-22](./soluciones-5-6.md#ejercicio-5-6-22)

::: ejercicio 5-6-23 MapReduce para contar palabras
**(2)** MapReduce, de juguete y sobre listas: un **mapeador** recibe un dato y devuelve una lista de
pares `(clave . valor)`; los valores de cada clave se juntan, y un **reductor** los pliega en un
resultado por clave. Las claves son todas números o todas símbolos, y `clave-anterior?`, dada, las
ordena. El bloque trae los plegados de la sección, `reduccion-izquierda` (★ 5-6-02), `filtrar`
(5.4), `valor-de` y `sobrescrita` (3.9).

- **A.** `mapeo-reduccion`: recibe un mapeador, un reductor, un valor inicial y una lista de datos.
  Aplica el mapeador a cada dato y junta todos los pares; agrupa los valores de cada clave, en el
  orden de los datos; reduce cada grupo con `plegar-derecha`, el reductor y el valor inicial, y
  devuelve la lista de los pares `(clave . resultado)`, ordenada con `clave-anterior?`. Sin
  recursión propia: plegados, `map` y `sort`. La tabla de abajo trae una versión con su propia
  recursión, en tres etapas.
  `(mapeo-reduccion (lambda (n) (list (cons (remainder n 3) n))) + 0 '(4 5 7 9))` es
  `((0 . 9) (1 . 11) (2 . 5))`.
- **B.** `cuentas-de-palabras`: recibe una lista de líneas, cada una una lista de palabras, y
  devuelve cuántas veces aparece cada palabra, en orden alfabético, con `mapeo-reduccion`.
  `(cuentas-de-palabras '((el sol) (el mar)))` es `((el . 2) (mar . 1) (sol . 1))`.
- **C.** `mas-frecuente`: el par `(palabra . veces)` de la palabra que más aparece en las líneas
  (que tienen al menos una palabra); si empatan varias, la primera en orden alfabético. Con
  `reduccion-izquierda`, del ★ 5-6-02, sobre lo que da `cuentas-de-palabras`.
- **D.** `palabras-unicas`: las palabras que aparecen una sola vez, en orden alfabético.

<small>Fuentes: 61A-N4b, 61A-L13.2a, 61A-L13.2b, 61A-L13.2c, CHI-T11-3/4.</small>
:::

::: predecir 5-6-23 Predecir unos MapReduce
El bloque trae `mapeo-reduccion` escrita con su propia recursión, y las ventas de tres vendedores,
una venta por par `(nombre . monto)`. Predecir el valor de cada expresión; si da un error, la
respuesta es `error`.

<small>Fuentes: 61A-F1.P10.</small>
:::

[Solución del ejercicio 5-6-23](./soluciones-5-6.md#ejercicio-5-6-23)

::: ejercicio 5-6-24 Índice invertido
**(2)** Con el `mapeo-reduccion` del ejercicio 5-6-23: un mapeador da pares `(clave . valor)` de
cada dato; los valores de cada clave, en el orden de los datos, se pliegan por la derecha con el
reductor y el valor inicial, y el resultado sale ordenado por clave. Un documento es
`(nombre línea …)`, y cada línea, una lista de palabras. El bloque trae `mapeo-reduccion` y lo que
usa, `filtrar`, los documentos (recetas y una nota), `palabras-del-documento` y `coincide?`, que dice
si una línea coincide con un patrón: el comodín `*` ocupa cualquier cantidad de palabras, ninguna
incluida, y `?` ocupa exactamente una. Las tres funciones usan `mapeo-reduccion`.

- **A.** `indice-invertido`: para cada palabra de los documentos, la lista de los documentos donde
  aparece, cada uno una sola vez y en el orden de la lista de documentos, como una tabla
  `((palabra documento …) …)` en orden alfabético. `tomate` aparece en
  `(receta-pizza receta-ensalada nota-compras)`.
- **B.** `indice-invertido-largas`: lo mismo, solo con las palabras de al menos `n` letras.
  `(indice-invertido-largas 8 documentos)` es `((levadura receta-pizza))`.
- **C.** `lineas-que-coinciden`: recibe un patrón y los documentos, y devuelve
  `((documento línea …) …)`: para cada documento que tiene alguna línea que coincide con el patrón,
  esas líneas, en su orden; los documentos, en orden alfabético.
  `(lineas-que-coinciden '(* tomate) documentos)` es
  `((nota-compras (comprar harina y tomate)) (receta-ensalada (cortar el tomate)))`.

<small>Fuentes: 61A-H13.1a, 61A-H13.1b, 61A-L13.3a.</small>
:::

[Solución del ejercicio 5-6-24](./soluciones-5-6.md#ejercicio-5-6-24)

::: ejercicio 5-6-25 Correos
**(2)** Con el `mapeo-reduccion` del ejercicio 5-6-23. Un correo es la lista `(remitente asunto)`,
dos símbolos, y el bloque trae doce correos simulados, además de `mapeo-reduccion` y lo que usa,
`filtrar` y `primeros` (3.3).

- **A.** `cuentas-de-asuntos`: cuántos correos hay de cada asunto, como pares
  `(asunto . cantidad)`, en orden alfabético de los asuntos.
- **B.** `asuntos-por-frecuencia`: los asuntos, del más frecuente al menos frecuente; los que
  empatan, en orden alfabético. Con `sort`. Con los correos del bloque, es
  `(oferta asado informe premio factura)`.
- **C.** `frecuentes-por-remitente`: recibe `k` y los correos, y devuelve, para cada remitente que
  mandó alguno, cuántos de sus correos tienen uno de los `k` asuntos más frecuentes (los `k`
  primeros de B), como pares `(remitente . cantidad)` en orden alfabético. Así se ve quién manda
  los correos que más se repiten. `(frecuentes-por-remitente 1 correos)` es
  `((banco . 1) (tienda . 3))`.

<small>Fuentes: 61A-H13.2a, 61A-H13.2b, 61A-H13.2c.</small>
:::

[Solución del ejercicio 5-6-25](./soluciones-5-6.md#ejercicio-5-6-25)

::: ejercicio 5-6-26 Diccionario y discoteca con orden superior
**(2)** Las funciones de los ejercicios 3-9-19 y 3-8-09, escritas otra vez sin que ninguna se llame a
sí misma: con `map`, `filtrar` y plegados. El bloque trae los plegados, `filtrar`, `valor-de`,
`sobrescrita` y `anotada`, de la sección 3.9, y los datos.

- **A.** Un diccionario es una lista de palabras: cadenas en minúscula, no vacías. Escribir `inicial`,
  la primera letra de una palabra (un carácter); `cuenta-por-letra`, la tabla `(letra . cantidad)` de
  las iniciales, en cualquier orden; `inicial-predominante`, el par de la letra con la que empiezan
  más palabras, y con un empate, el de la letra anterior (el diccionario no es vacío); y
  `palabras-por-letra`, la tabla `(letra palabra …)`, con las palabras de cada letra en el orden del
  diccionario. `(inicial-predominante frutas)` es `(#\p . 4)`.
- **B.** Un tema de una colección de música es un registro con su título, su álbum y su duración en
  segundos. Escribir `duracion-total`, los segundos de todos los temas; `titulos-de`, los títulos de
  los temas de un álbum, en su orden; `albumes`, los álbumes, cada uno una vez, en el orden de su
  primera aparición; y `duracion-por-album`, la tabla `(album . segundos)`, con los álbumes en ese
  orden. `(albumes coleccion)` es `(cielo-abierto tierra-adentro costa)`.

<small>Fuentes: HtDP2e-ej-275, HtDP2e-ej-276, CS017-F07-HW7.</small>
:::

[Solución del ejercicio 5-6-26](./soluciones-5-6.md#ejercicio-5-6-26)

::: ejercicio 5-6-27 Figuras con orden superior
**(2)** Las figuras del ejercicio 4-1-01, círculos y rectángulos, son datos: aquí no se dibujan. Una
**escena** es una lista de figuras que se dibujarían en ese orden, así que la primera queda al fondo.
El bloque trae la barrera de figuras, `trasladada`, los plegados, `filtrar` e `intervalo`. Ninguna de
las funciones pedidas se llama a sí misma.

- **A.** `circulos-de-radios`, que recibe un centro y una lista de radios, y da un círculo con ese
  centro por cada radio, en el mismo orden.
- **B.** `trasladadas`, las figuras de una lista movidas `dx` a la derecha y `dy` hacia arriba.
- **C.** `radio-maximo`, el mayor radio de los círculos de una lista de figuras, o 0 si no hay
  círculos: 0 hace de centinela.
- **D.** `con-marca`, que recibe una posición y una escena, y da la escena con un círculo de radio 1
  centrado en la posición, al fondo. Y `mundo-dibujado`, que recibe una lista de posiciones y una
  escena, y da la escena con una marca por posición, todas al fondo y en el orden de las posiciones,
  con `con-marca` y un plegado. Mirar la firma de `con-marca` antes de elegir cuál.
- **E.** `con-figura-en`, que recibe una figura, un número `n` y una escena, y da la escena con la
  figura en el lugar `n`: con 0, al fondo; con el largo de la escena, al frente. Sin recursión.
  `(con-figura-en 'b 1 '(a c))` es `(a b c)`.

<small>Fuentes: HtDP1e-ext-12, COMP210-S03-HW8-1, CS2500-S23-Lab8-4, DP-6.1-5.</small>
:::

[Solución del ejercicio 5-6-27](./soluciones-5-6.md#ejercicio-5-6-27)

::: ejercicio 5-6-28 Prefijos y sufijos
**(2)** El ejercicio 3-6-34 escribió `sufijos` y `prefijos` con recursión. Ahora sin ella: el bloque
trae `plegar-derecha`, `plegar-izquierda` y `mapeo-aplanado`, y ninguna de las tres funciones se
llama a sí misma.

- **A.** `sufijos`, todos los sufijos de `l`, del más largo (`l` misma) al más corto (la vacía), con
  un plegado. `(sufijos '(a b c))` es `((a b c) (b c) (c) ())`.
- **B.** `prefijos`, todos los prefijos de `l`, del más corto (la vacía) al más largo (`l` misma), con
  un plegado. `(prefijos '(a b c))` es `(() (a) (a b) (a b c))`.
- **C.** `tramos`, todos los tramos no vacíos de elementos consecutivos de `l`: primero los que
  empiezan en el primer elemento, del más corto al más largo; después los que empiezan en el segundo,
  y así. Con **A**, **B** y `mapeo-aplanado`. `(tramos '(a b c))` es
  `((a) (a b) (a b c) (b) (b c) (c))`.

<small>Fuentes: HtDP2e-ej-274.</small>
:::

[Solución del ejercicio 5-6-28](./soluciones-5-6.md#ejercicio-5-6-28)

::: ejercicio 5-6-29 Partir en mitades y ordenar por mezcla
**(2)** El bloque trae `plegar-derecha` y, del ejemplo
[5-3-ordenar-con-comparador](./seccion-5-3.md), `mezcla-segun`, `primeros` y `sin-los-primeros`.
Sin recursión, salvo en **C**:

- **A.** `mitades-alternadas`: el par cuyo `car` es la lista de los elementos de las posiciones
  impares de `l` (el primero, el tercero…) y cuyo `cdr`, la de las posiciones pares, cada una en el
  orden de `l`. Con un solo `plegar-derecha`. `(mitades-alternadas '(5 2 8 1 9 3))` es el par de
  `(5 8 9)` y `(2 1 3)`, que Scheme escribe `((5 8 9) 2 1 3)`.
- **B.** `partida-al-medio`: el par cuyo `car` son los primeros $\lfloor n/2 \rfloor$ elementos de
  `l` (con $n$ su largo: `(quotient n 2)`) y cuyo `cdr` es el resto, con `primeros` y
  `sin-los-primeros`. `(partida-al-medio '(2 3 1 7 3 6))` es `((2 3 1) 7 3 6)`.
- **C.** `ordenada-por-mezcla-alternada`, que recibe un orden `menor?` y una lista, y la ordena
  por mezcla: la parte con `mitades-alternadas`, ordena cada mitad y mezcla las dos con
  `mezcla-segun`. Entre elementos que empatan, el orden no se pide.
- **D.** `mezcla-de-todas`, que recibe `menor?` y una lista de listas ordenadas según `menor?`, y
  devuelve una sola lista ordenada con todos sus elementos, con un plegado.
  `(mezcla-de-todas < '((1 5 9) (2 3) () (4 8)))` es `(1 2 3 4 5 8 9)`.

<small>Fuentes: ML-6.85, PY-mb-proj.sort-lists, MIC-6.3.ii.</small>
:::

[Solución del ejercicio 5-6-29](./soluciones-5-6.md#ejercicio-5-6-29)

::: ejercicio 5-6-30 Un número en palabras
**(2)** Un número se puede dictar cifra por cifra: 175 es «uno, siete, cinco».

- **A.** Escribir `palabra-de-cifra`, que da el nombre de una cifra de 0 a 9 como cadena.
  `(palabra-de-cifra 7)` es `"siete"`.
- **B.** Escribir `numero-en-palabras`, que da un natural escrito cifra por cifra, con las palabras
  unidas por guiones: `(numero-en-palabras 175)` es `"uno-siete-cinco"`. Sin recursión propia: con
  `cifras` (del ejercicio 3-6-43, ya en el bloque), `map` y un plegado. No hay guiones en las puntas.

<small>Fuentes: L99-P95 (problema 95 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito: la
versión original imprime las palabras; esta las devuelve en una cadena).</small>
:::

[Solución del ejercicio 5-6-30](./soluciones-5-6.md#ejercicio-5-6-30)

::: ejercicio 5-6-31 De a dos
**(2)** Una lista **de a dos** guarda sus elementos de a pares: es la vacía, o dos elementos seguidos
de otra lista de a dos. Sirve, por ejemplo, para la temperatura mínima y la máxima de cada día. El
bloque trae su barrera, como las de la sección 4.1: `de-a-dos-vacia`, `de-a-dos-vacia?`,
`crea-de-a-dos a b resto`, `de-a-dos-primero`, `de-a-dos-segundo` y `de-a-dos-resto`, y una lista de
ejemplo, `temperaturas`, con los pares 8 y 17, 11 y 20, 6 y 14. Las funciones pedidas usan la
barrera, nunca `car` ni `cdr`.

- **A.** `diferencias`, la lista de la resta «segundo menos primero» de cada par, en orden, con
  recursión y sin acumulador. `(diferencias temperaturas)` es `(9 9 8)`.
- **B.** `suma-total`, la suma de todos los elementos, con un acumulador, como `suma-desde` de la
  sección 3.7: ninguna cuenta queda pendiente. `(suma-total temperaturas)` es 76.
- **C.** `plegar-de-a-dos`, el plegado propio de la estructura: `f` recibe los dos elementos del
  primer par y el resultado de plegar el resto, e `inicial` es el valor de la vacía.
  `(plegar-de-a-dos (lambda (a b r) (cons (+ a b) r)) '() temperaturas)` es `(25 31 20)`.
- **D.** Con **C** y sin recursión: `pares-de`, la lista de los pares `(a . b)`, en orden, y
  `cantidad-de-pares`. `(pares-de temperaturas)` es `((8 . 17) (11 . 20) (6 . 14))`.
- **E.** Con `plegar-derecha` (que el bloque trae) y sin recursión: `de-a-dos-desde-pares`, la lista
  de a dos que tiene los pares de una lista de pares `(a . b)`.

<small>Fuentes: C211-24-lab15a.</small>
:::

[Solución del ejercicio 5-6-31](./soluciones-5-6.md#ejercicio-5-6-31)

::: ejercicio 5-6-38 El extremo según un comparador
**(2)** El ejercicio 5-2-12 escribió `extremo-segun` con recursión, y el 5-3-18, `valor-extremo`, su
pariente. Ahora sin recursión: el bloque trae `plegar-izquierda` y `reduccion-izquierda` (la del
ejercicio ★ 5-6-02), y ninguna de las funciones pedidas se llama a sí misma. El comparador va
primero, como en todo el capítulo.

- **A.** `extremo-segun`, el elemento de una lista no vacía que es mejor que todos según `mejor?`, un
  orden estricto (`mejor?` de dos iguales da `#f`); en un empate, el primero.
  `(extremo-segun < '(3 1 2))` es 1.
- **B.** `extremos-segun`, el par `(mejor . peor)` de una lista no vacía, con un solo plegado; en un
  empate, el primero, para los dos. `(extremos-segun > '(4 9 1 7))` es `(9 . 1)`.
- **C.** Con **A**: `cerro-de-mayor-altura`, el nombre del cerro más alto de una lista de pares
  `(nombre . altura)`, y `palabra-de-menor-largo`, la cadena más corta de una lista no vacía de cadenas.
  `(palabra-de-menor-largo '("pera" "uva" "kiwi"))` es `"uva"`.

<small>Fuentes: DP-6.1-2.</small>
:::

[Solución del ejercicio 5-6-38](./soluciones-5-6.md#ejercicio-5-6-38)

## Dificultad (3)

::: ejercicio 5-6-32 Sin duplicados consecutivos, con un plegado
**(3)** El bloque trae `plegar-derecha` y `plegar-izquierda`. Ninguna de las dos funciones pedidas se
llama a sí misma: cada una es un solo plegado.

- **A.** `sin-repetidos-consecutivos`, la del ejercicio 3-5-02 (problema 8 de L-99): la lista `l` con
  cada tramo de elementos iguales consecutivos reducido a uno solo, con `plegar-derecha`.
  `(sin-repetidos-consecutivos '(a a b c c a))` es `(a b c a)`.
- **B.** `ordenada?`, la del ejercicio 3-6-04: si cada número de la lista es menor o igual que el
  siguiente. La pregunta mira dos vecinos a la vez, y el plegado ve un elemento por vez: lo acumulado
  tiene que llevar algo más que la respuesta. `(ordenada? '(3 1 2))` es `#f`.

<small>Fuentes: CS3-fa04-mt2-P1b, DP-7.1-4.</small>
:::

[Solución del ejercicio 5-6-32](./soluciones-5-6.md#ejercicio-5-6-32)

::: ejercicio 5-6-33 Elecciones
**(3)** Una elección es una lista de distritos; cada distrito es la lista
`(nombre electores (candidato . votos) …)`, con al menos un candidato. Las reglas:

- en cada distrito gana el candidato con más votos, y si empatan, el que aparece primero en la
  lista del distrito; el ganador se lleva todos los electores del distrito;
- gana la elección el que suma más electores; si empatan, el que tiene más votos en todo el país,
  y si también empatan, el primero en orden alfabético.

El bloque trae los plegados de la sección, `reduccion-izquierda` (★ 5-6-02), `valor-de` y
`sobrescrita` (3.9), `sumada` (3-9-36), `candidato-anterior?`, que ordena pares por su clave, y una
elección de cinco distritos. **Sin recursión propia**: `map`, plegados, `reduccion-izquierda` y
`sort`.

- **A.** `ganadores-por-distrito`: la lista de `(distrito candidato votos)` con el ganador de cada
  distrito y sus votos, en el orden de la elección. Con el primer distrito, `((norte rivas 1200))`.
- **B.** `electores-por-candidato`: los electores que ganó cada candidato que ganó algún distrito,
  como pares `(candidato . electores)`, en orden alfabético. Con la elección del bloque,
  `((pardo . 7) (rivas . 11) (sosa . 9))`.
- **C.** `votos-por-candidato`: los votos de cada candidato en todo el país, como pares
  `(candidato . votos)`, en orden alfabético.
- **D.** `ganador-de-la-eleccion`: el nombre del ganador. Con la elección del bloque, `rivas`.

<small>Fuentes: CS3-fa92-f-P1a, CS3-fa92-f-P1b.</small>
:::

[Solución del ejercicio 5-6-33](./soluciones-5-6.md#ejercicio-5-6-33)

::: ejercicio 5-6-34 Reducir por mitades
**(3)** `reduccion-izquierda`, del ejercicio 5-6-02, junta los elementos de a uno, de izquierda a
derecha. Otra manera de reducir una lista no vacía es partirla al medio, reducir cada mitad y juntar
los dos resultados. El bloque trae `partida-al-medio`, del ejercicio 5-6-29.

- **A.** Escribir `reduccion-por-mitades`, que recibe una función `f` de dos argumentos y una lista
  no vacía `l`. Con un solo elemento, lo devuelve; si no, parte `l` con `partida-al-medio`, reduce
  cada mitad de la misma manera y aplica `f` a los dos resultados.
  `(reduccion-por-mitades list '(1 2 3 4))` es `((1 2) (3 4))`.
- **B.** Escribir `niveles-de-reduccion`, que cuenta cuántos niveles de llamadas anidadas hace
  `reduccion-por-mitades` con una lista no vacía: 0 si tiene un solo elemento, y si no, uno más que
  el mayor de los niveles de sus dos mitades. `(niveles-de-reduccion '(a b c d e f g h))` es 3.
  ¿Cuántos son con mil elementos? ¿Y cuántas llamadas quedan pendientes, una dentro de otra, en
  `plegar-derecha` con mil elementos?

<small>Fuentes: ML-6.84, ML-6.92.</small>
:::

::: predecir 5-6-34 Reducir por mitades
**C.** Clasificar cada afirmación sobre `reduccion-por-mitades` como verdadera o falsa.
`mitades-alternadas` es la partición del ejercicio 5-6-29 que reparte los elementos alternados.
:::

[Solución del ejercicio 5-6-34](./soluciones-5-6.md#ejercicio-5-6-34)

::: ejercicio 5-6-35 Filtrar columnas con un plegado
**(3)** Una tabla es una lista de filas del mismo largo, y la primera es el **encabezado**, con el
nombre de cada columna:

```scheme sin-ejecutar
((nombre edad comision presente)
 ("ana" 19 a #t)
 ("bruno" 22 b #f)
 ("carla" 20 a #t))
```

**Proyectar** una tabla es quedarse con algunas de sus columnas. El bloque trae esa tabla,
`alumnos`, y `pertenece?` de la sección 3.2. Sin recursión, salvo en **A**:

- **A.** `plegar-derecha-dos`: el plegado por la derecha de dos listas del mismo largo, recorridas a
  la vez. `f` recibe el primero de `l1`, el primero de `l2` y el resultado de plegar los restos;
  `inicial` es el valor de dos listas vacías.
  `(plegar-derecha-dos (lambda (x y r) (+ (* x y) r)) 0 '(1 2 3) '(4 5 6))` es 32.
- **B.** `fila-filtrada`: las celdas de `fila` cuya marca, en la misma posición de la lista de
  booleanos `marcas`, es `#t`, en su orden, con `plegar-derecha-dos`.
  `(fila-filtrada '("ana" 19 a #t) '(#t #f #f #t))` es `("ana" #t)`.
- **C.** `proyeccion`: la tabla con solo las columnas cuyo nombre está en la lista `columnas`, en el
  orden de la tabla, encabezado incluido. Las marcas se calculan **una sola vez**, a partir del
  encabezado. `(proyeccion alumnos '(nombre presente))` es
  `((nombre presente) ("ana" #t) ("bruno" #f) ("carla" #t))`.

<small>Fuentes: HtDP2e-ej-407.</small>
:::

[Solución del ejercicio 5-6-35](./soluciones-5-6.md#ejercicio-5-6-35)

::: ejercicio 5-6-36 Funcionales para árboles
**(3)** Una biblioteca de funciones de orden superior para los árboles n-arios de la sección 4.4,
como las de las listas. El bloque trae `plegar-derecha`, `plegar-izquierda`, la barrera del árbol
n-ario y `numeros`, del ejemplo [5-6-plegar-arbol](./seccion-5-6.md), y las carpetas del ejemplo
4-4-directorios, convertidas en un árbol n-ario por `arbol-de-carpetas`: el valor de cada nodo es el
par `(nombre . archivos)`, y sus hijos, las subcarpetas. Ninguna función recorre la lista de hijos
con una recursión propia: la recorren `map` o un plegado.

- **A.** `arbol-mapeo`: el árbol de la misma forma, con `f` aplicada a cada valor.
- **B.** `plegar-arbol-nario`: `f` recibe el valor del nodo y la lista de los resultados de plegar
  cada hijo.
- **C.** `plegar-preorden`: el plegado por la izquierda de los valores del árbol en preorden (el
  nodo, después sus hijos de izquierda a derecha), **sin armar la lista** de los valores. `f`
  recibe lo acumulado y el valor, como en `plegar-izquierda`.
  `(plegar-preorden (lambda (acumulado x) (cons x acumulado)) '() numeros)` es
  `(7 6 8 2 4 1 3 5)`, el preorden al revés.
- **D.** `plegar-postorden`: lo mismo en postorden (los hijos, después el nodo).
- **E.** Con la biblioteca, sin recursión, para el árbol `carpetas`: `bytes-totales`, los bytes de
  todos los archivos (2320); `nombres-en-postorden`, los nombres de las carpetas en postorden; y
  `arbol-de-nombres`, el árbol de la misma forma con el nombre de cada carpeta.

<small>Fuentes: ML-6.150, WFM-ej-plegar-arbol, WFM-ej-instancias-plegar-arbol.</small>
:::

[Solución del ejercicio 5-6-36](./soluciones-5-6.md#ejercicio-5-6-36)

::: ejercicio 5-6-37 El juego para cualquier cantidad de personas
**(3)** Piedra, papel o tijera, como en el ejercicio
[3-4-31](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-4.md), pero para
cualquier cantidad de personas, que pueden sumarse o dejar de jugar en cualquier ronda. Una ronda es
la lista de los pares `(nombre . jugada)` de quienes juegan esa ronda. En una ronda, cada uno juega
contra cada uno de los demás: gana un punto por cada uno al que le gana y pierde uno por cada uno
con el que pierde. El bloque trae `le-gana?` y `resultado`, de 3-4-31, los plegados de la sección,
`reduccion-izquierda` (★ 5-6-02), `filtrar` (5.4), `valor-de`, `sobrescrita` (3.9) y `sumada`
(3-9-36), y tres rondas en las que llegan jugadores nuevos. **Sin recursión propia.**

- **A.** `puntos-de-ronda`: los pares `(nombre . puntos)` de una ronda, en el orden de la ronda.
  Con `((ana . papel) (beto . papel) (carla . tijera))`, es
  `((ana . -1) (beto . -1) (carla . 2))`.
- **B.** `tabla-de-puntajes`: recibe una lista de rondas y devuelve la tabla de los puntajes
  acumulados `(nombre . puntaje)`, con los jugadores en el orden en que jugaron por primera vez. Un
  plegado lleva la tabla de ronda en ronda: quien llega empieza con 0, y quien no juega una ronda
  conserva su puntaje. Con las rondas del bloque, `((ana . 0) (beto . -3) (carla . 2) (dario . 1))`.
- **C.** `lideres`: los nombres de los que tienen el mayor puntaje al final, en el orden de la
  tabla (hay al menos una ronda no vacía).
- **D.** `tabla-con-computadora`: recibe las rondas y una semilla. En cada ronda juega también la
  computadora, que se suma al final de la ronda con la jugada
  `(list-ref '(piedra papel tijera) k)`, donde `(aleatorio semilla 3)` da `(k . semilla-nueva)`; la
  ronda siguiente sortea con `semilla-nueva`. Devuelve la tabla de puntajes.

<small>Fuentes: DP-3.3-7.</small>
:::

[Solución del ejercicio 5-6-37](./soluciones-5-6.md#ejercicio-5-6-37)
