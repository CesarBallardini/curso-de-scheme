---
search: false
---

# Soluciones de la sección 5.2

Soluciones de los ejercicios de la sección «[5.2 Abstracción funcional](./seccion-5-2.md)» del
[capítulo 5](./index.md): el ★ del texto y los de su [práctica](./practica-5-2.md), en el orden de
la práctica.

## Ejercicio 5-2-01 — arbol-mapeo para árboles n-arios {#ejercicio-5-2-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(arbol-mapeo (lambda (x) (* 10 x)) '(1 (2) (3 (4))))` | `(10 (20) (30 (40)))` |
| `(arbol-mapeo (lambda (x) (+ x 1)) '(7))` | `(8)` |
| `(arbol-mapeo even? '(5 (3 (1) (4) (2)) (8) (6 (7))))` | `(#f (#f (#f) (#t) (#t)) (#t) (#t (#f)))` |
| `(arbol-mapeo car familia)` | el árbol de los nombres |
| `(cuadrados-nario '(5 (3 (1) (4) (2)) (8) (6 (7))))` | `(25 (9 (1) (16) (4)) (64) (36 (49)))` |

El resultado tiene siempre la forma del árbol: los mismos nodos, con los mismos hijos, en el mismo
orden. Solo cambian los valores, y pueden cambiar de clase: `even?` lleva de números a booleanos, y
`car` de pares a cadenas.

**Comparar con `cuadrados-nario`.** La receta de abstracción parte de la función concreta del
ejemplo `5-2-map-en-arboles`:

```scheme sin-ejecutar
(define (cuadrados-nario a)
  (crea-nodo (* (nodo-valor a) (nodo-valor a))
             (map cuadrados-nario (nodo-hijos a))))
```

Lo único propio de los cuadrados es `(* (nodo-valor a) (nodo-valor a))`, una cuenta que se le hace
al valor. Esa cuenta pasa a ser el parámetro `f`, y el valor nuevo es `(f (nodo-valor a))`. Los
hijos nuevos siguen siendo el resultado de hacer lo mismo con cada hijo.

**Una versión intermedia que falla.** Copiar el `map` de `cuadrados-nario` y cambiar solo el nombre:

```scheme sin-ejecutar
(define (arbol-mapeo f a)
  (crea-nodo (f (nodo-valor a))
             (map arbol-mapeo (nodo-hijos a))))
```

`(arbol-mapeo - '(1 (2)))` da un error: `map` le pasa a `arbol-mapeo` un solo argumento, el hijo,
y `arbol-mapeo` recibe dos. Es el olvido de la receta en el paso 3: el parámetro nuevo también se
pasa en la llamada recursiva. Aquí la llamada recursiva la hace `map`, así que hay que darle una
función de un argumento que ya sepa cuál es `f`:

```scheme sin-ejecutar
(lambda (hijo) (arbol-mapeo f hijo))
```

La `lambda` está escrita adentro de `arbol-mapeo`, y ve su `f`, como la `lambda` de
`multiplicados-por` veía su `k`.

**El diseño en una capa.** Con `numeros`, que es `(5 (3 (1) (4) (2)) (8) (6 (7)))`, y `f` el cuadrado:

1. El resultado esperado es `(25 (9 (1) (16) (4)) (64) (36 (49)))`.
2. El valor es 5 y los hijos son tres árboles.
3. Se supone que `arbol-mapeo` ya funciona con cada hijo: el `map` da
   `((9 (1) (16) (4)) (64) (36 (49)))`.
4. Falta armar el nodo con `(f 5)`, que es 25, y ese bosque nuevo, con `crea-nodo`.

No hace falta un caso base aparte: en una hoja, `(nodo-hijos a)` es `'()`, el `map` da `'()`, y el
resultado es una hoja con el valor nuevo.

::: solucion 5-2-01
:::

**B.** `cuadrados-nario` es `arbol-mapeo` con la cuenta del cuadrado en una `lambda` sin nombre. Las
pruebas de la parte B son las mismas llamadas del ejemplo, y dan lo mismo.

**Lo que Verificar no ve.** Las pruebas comparan árboles: no pueden ver si la solución usa `map`
sobre los hijos o una función aparte para el bosque, como en la sección 4.4. Las dos dan lo mismo, y
la segunda está entre las otras soluciones.

**Otras soluciones.** La función que se aplica a cada nodo, con nombre: un `define` interno,
`mapeado`, que ve a `f` y recibe un solo nodo, así que se le pasa a `map` directamente:

::: solucion 5-2-01 con-define-interno
:::

Y la versión de la sección 4.4, con la recursión mutua entre el árbol y el bosque. `bosque-mapeo`
es exactamente `mapeo` con `(lambda (hijo) (arbol-mapeo f hijo))` como función: escrita aparte,
repite el recorrido de lista que `map` ya sabe hacer.

::: solucion 5-2-01 con-bosque
:::

**Referencias.** `arbol-mapeo` es a los árboles n-arios lo que `mapeo` (5.1) es a las listas, y
`mapeo-profundo` (ejercicio 5-2-16) a las listas anidadas. La sección 5.6 la vuelve a usar en una
biblioteca de funciones para árboles (ejercicio 5-6-36), junto a `plegar-arbol`, que abstrae
también la manera de juntar los resultados de los hijos.

## Ejercicio 5-2-02 — Sumatorias con sumatoria {#ejercicio-5-2-02}

**Primero, una comprobación por sustitución.** Antes de escribir sumas nuevas conviene ver que
`sumatoria` hace lo que promete. Con la `suma-de-enteros` del ejemplo,
`(sumatoria (lambda (i) i) a (lambda (i) (+ i 1)) b)`, la llamada `(suma-de-enteros 1 3)` se reduce
así (la función que suma se escribe `id` y la que avanza, `suc`, para abreviar):

```scheme sin-ejecutar
(suma-de-enteros 1 3)
(sumatoria id 1 suc 3)
(+ (id 1) (sumatoria id (suc 1) suc 3))
(+ 1 (sumatoria id 2 suc 3))
(+ 1 (+ (id 2) (sumatoria id (suc 2) suc 3)))
(+ 1 (+ 2 (sumatoria id 3 suc 3)))
(+ 1 (+ 2 (+ (id 3) (sumatoria id (suc 3) suc 3))))
(+ 1 (+ 2 (+ 3 (sumatoria id 4 suc 3))))
(+ 1 (+ 2 (+ 3 0)))
6
```

Cada vuelta aplica `termino` al `a` del momento y `siguiente` para pasar al otro; cuando `a` pasa a
`b`, la suma vacía vale 0. Es la suma $1 + 2 + 3$, con las sumas pendientes de un proceso
recursivo, como el `suma-entre` del ejercicio 1-8-10.

**A. La receta, con las sumas del capítulo 1.** `suma-telescopica` de 1-8-10 y la versión con
`suma-de-valores`, una al lado de la otra:

```scheme sin-ejecutar
(define (suma-telescopica k)                    ; 1-8-10
  (if (= k 0)
      0
      (+ (/ 1 (* k (+ k 1)))                    ; ← el término
         (suma-telescopica (- k 1)))))

(define (suma-telescopica k)                    ; con suma-de-valores
  (suma-de-valores (lambda (i) (/ 1 (* i (+ i 1)))) 1 k))
```

Lo único que la versión de 1-8-10 tiene propio es el término, $\frac{1}{i(i + 1)}$; el resto (el caso
de 0, el `+`, la llamada con el número siguiente) es lo que ya hace `sumatoria`. El término pasa a
ser una `lambda`, y las cotas son 1 y `k`. La de 1-8-10 suma de `k` hacia abajo y esta de 1 hacia
arriba: con números exactos el orden no cambia el resultado.

| Llamada | Términos | Valor |
|---|---|---|
| `(suma-de-potencias 2 3)` | $1 + 4 + 9$ | 14 |
| `(suma-telescopica 3)` | $\frac{1}{2} + \frac{1}{6} + \frac{1}{12}$ | `3/4` |
| `(armonica-alternada 4)` | $1 - \frac{1}{2} + \frac{1}{3} - \frac{1}{4}$ | `7/12` |
| `(armonica-alternada 0)` | ninguno | 0 |

En `suma-de-potencias` la `lambda` usa la `p` del parámetro: `(lambda (i) (expt i p))` es una
función distinta en cada llamada, como el `k` de `multiplicados-por` en el ejemplo
5-2-lambda-sin-nombre. En `armonica-alternada` el signo es parte del término: un `if` que mira si
`i` es impar.

**B. Un paso que no es 1.** Para sumar los pares alcanza con avanzar de 2 en 2. La primera versión
empieza en `a`:

```scheme sin-ejecutar
(define (suma-de-pares a b)
  (sumatoria (lambda (i) i) a (lambda (i) (+ i 2)) b))

(suma-de-pares 2 10)   ; ⇒ 30, bien
(suma-de-pares 1 10)   ; ⇒ 25: suma 1 + 3 + 5 + 7 + 9, los impares
```

Si `a` es impar, de 2 en 2 se recorren los impares. La corrección es empezar en el primer par que no es
menor que `a`: `a` si es par, y si no, `a + 1`. Eso vale también para los negativos: el primer par
desde −3 es −2, y `(suma-de-pares -3 5)` es $-2 + 0 + 2 + 4 = 4$. Si no hay ningún par en el
intervalo (`(suma-de-pares 3 3)`), el inicio, 4, ya pasa a `b`, y la suma vacía vale 0.

**C. Dos valores, no dos funciones.** CA-5.6 pide mostrar cómo se usa la suma general: son dos
`define` de valores, sin parámetros.

- `(suma-de-valores (lambda (i) (* i i)) 5 10)` es $25 + 36 + 49 + 64 + 81 + 100 = 355$, exacto.
- `(suma-de-valores sqrt 10 100)` da un número inexacto cerca de 652,157. `sqrt` ya es una función de
  un argumento, y se pasa tal cual: `(lambda (i) (sqrt i))` sobra. Como el resultado es inexacto, la
  prueba lo compara con `probar-aprox`. (De las 91 raíces, las de 16, 25, …, 100 son exactas en
  Racket y en Hoot dan `4.0`, `5.0`, …; la suma es inexacta en los dos y da lo mismo.)

**D. La serie de e.** El término $k$ es $\frac{1}{k!}$ y la suma empieza en $k = 0$, así que las
cotas son 0 y `n`:

| `n` | Suma | Valor |
|---|---|---|
| 0 | $1$ | 1 |
| 2 | $1 + 1 + \frac{1}{2}$ | `5/2` |
| 4 | $\dots + \frac{1}{6} + \frac{1}{24}$ | `65/24` |
| 10 | | `9864101/3628800` |

Con exactos, cada suma parcial es un racional. Con `n` = 15, el racional ya difiere de $e$ en
menos de una billonésima: `(exact->inexact (e-por-la-serie 15))` es 2,71828182845899… La serie
converge mucho más rápido que la sucesión $(1 + 1/n)^n$ del ejercicio 3-7-28, que con $n = 1000$
todavía difiere de $e$ en el tercer decimal. El nombre no es `e-aproximado` porque ese nombre ya
existe, en 3-7-28 y 5-1-25, con otro argumento: una cota, no una cantidad de términos.

::: solucion 5-2-02
:::

**E. La versión iterativa.** El diseño es el de la sección 3.7: un acumulador `hecho` con la suma
de lo ya recorrido. El invariante es

$$\texttt{(sumada i hecho)} = \texttt{hecho} + \text{(los términos de } i \text{ a } b\text{)}$$

Al empezar, `hecho` es 0 y la suma pendiente es la pedida; cuando `i` pasa a `b` no quedan términos,
y la respuesta es `hecho`. Cada vuelta pasa un término de la suma pendiente al acumulador. La función
auxiliar se escribe con un `define` interno, que ve `termino`, `siguiente` y `b` sin recibirlos.

Una versión intermedia frecuente suma en el lugar equivocado:

```scheme sin-ejecutar
(define (sumada i hecho)
  (if (> i b)
      hecho
      (+ (termino i) (sumada (siguiente i) hecho))))   ; da la suma, pero no es de cola
```

Da el número correcto, así que pasa las pruebas, pero la suma queda pendiente después de la
llamada: el proceso es recursivo, y `hecho` vale 0 de principio a fin. En la iterativa, la llamada a `sumada` es lo último que se
hace.

**F. La receta, con listas.** `suma` y `pegadas`, de la sección 3.4, con las diferencias marcadas:

```scheme sin-ejecutar
(define (suma l)
  (if (null? l)
      0                                ; ← el valor de la lista vacía
      (+ (car l) (suma (cdr l)))))     ; ← la operación

(define (pegadas l)
  (if (null? l)
      ""                               ; ← el valor de la lista vacía
      (string-append (car l) (pegadas (cdr l)))))   ; ← la operación
```

Dos diferencias, dos parámetros nuevos: `inicial` y `op`. La llamada recursiva tiene que pasarlos
también; si se olvida uno, `(elementos-combinados op (cdr l))` da un error por cantidad de argumentos.
Con los dos parámetros, `suma` y `pegadas` salen como casos particulares: `(elementos-combinados + 0
l)` y `(elementos-combinados string-append "" l)`.

El orden importa cuando la operación no es asociativa: `(elementos-combinados - 0 '(10 3 1))` es
$10 - (3 - (1 - 0)) = 8$. Con `cons` y `'()` se reconstruye la lista, y con `list`, el anidamiento
se ve: `(elementos-combinados list 'fin '(a b))` es `(a (b fin))`. La firma lo dice:
`(a b -> b) b (lista-de a) -> b`. El elemento y el resultado pueden ser de tipos distintos, y el
inicial es del tipo del resultado.

`elementos-combinados` no es `acumulado` del ejemplo 5-2-sumatoria: `acumulado` combina los números
$n, n - 1, \dots, 1$, y esta, los elementos de una lista cualquiera. Es la misma idea sobre otro
dato.

**Lo que Verificar no ve.** Las pruebas comparan valores: no pueden ver si las sumas de A a D usan
`sumatoria` o tienen su propia recursión, ni si el proceso de `sumatoria-iterativa` es iterativo.
Hoot y Racket admiten recursiones de un millón de niveles, así que una versión que deja sumas
pendientes también pasa. Que la llamada recursiva quede en posición de cola lo comprueba quien lee
el código.

**Otras soluciones.** Sin `suma-de-valores`: cada suma da su paso con `sucesor`, de la sección 5.1;
la alternada escribe el signo como $(-1)^{i+1}$, y la iterativa usa un `let` con nombre.

::: solucion 5-2-02 solo-sumatoria
:::

**Referencias.** Las sumas con su propia recursión están en el ejercicio 1-8-10; `suma` y `pegadas`,
en la sección 3.4 (ejemplo 3-4-producto y ejercicio 3-4-09); los acumuladores, en la sección 3.7.
`elementos-combinados` es lo que la sección 5.6 llama `plegar-derecha`, y allí aparece también la
que combina de izquierda a derecha, `plegar-izquierda`. El ejercicio 5-2-14 usa `sumatoria` para
calcular integrales.

## Ejercicio 5-2-03 — Las cifras que cumplen un predicado {#ejercicio-5-2-03}

**Ejemplos primero.**

| Llamada | Cifras que cumplen | Valor |
|---|---|---|
| `(cantidad-de-cifras-que odd? 12345)` | 1, 3, 5 | 3 |
| `(cantidad-de-cifras-que (lambda (c) (= c 6)) 6061966)` | los cuatro 6 | 4 |
| `(cantidad-de-cifras-que (lambda (c) (> c 4)) 950172)` | 9, 5, 7 | 3 |
| `(cantidad-de-cifras-que even? 0)` | 0 | 1 |
| `(cantidad-de-cifras-que odd? -305)` | 3, 5 | 2 |

El predicado recibe una cifra, un natural de 0 a 9, y responde `#t` o `#f`. Puede ser una primitiva
(`odd?`, `even?`, `zero?`) o una `lambda`.

**La receta de abstracción.** `cuantas-veces-la-cifra` y `cuantas-impares` difieren solo en la
pregunta que se le hace a cada cifra:

| | `cuantas-veces-la-cifra` | `cuantas-impares` |
|---|---|---|
| con una sola cifra | `(if (= n c) 1 0)` | `(if (odd? n) 1 0)` |
| con la última cifra | `(= (remainder n 10) c)` | `(odd? (remainder n 10))` |

La pregunta pasa a ser un parámetro, `p`, y en los dos lugares se escribe `(p …)`. La cifra `c` de
la primera ya no es un parámetro de la función general: queda adentro de la pregunta.

**Los casos**, según el número:

1. Si `n` es negativo, se cuentan las cifras de su opuesto.
2. Si `n` tiene una sola cifra (es menor que 10), la cuenta es 1 si la cifra cumple `p`, y 0 si no.
   Aquí cae el 0: tiene una cifra, el 0, y se le pregunta a `p`.
3. Si no, la última cifra es `(remainder n 10)` y el resto del número, `(quotient n 10)`. La cuenta
   es la de la última cifra (1 o 0) más la del resto.

**El diseño en cuatro pasos**, con `odd?` y 12345: el resultado esperado es 3; el número es 1234
seguido de la cifra 5; se supone que `(cantidad-de-cifras-que odd? 1234)` ya responde 2; y como 5
es impar, se suma 1.

La versión intermedia que olvida pasar el predicado en la llamada recursiva,
`(cantidad-de-cifras-que (quotient n 10))`, falla en la primera llamada con un número de dos cifras:
`cantidad-de-cifras-que` recibe un argumento y espera dos.

**B. Los casos particulares**, uno por línea:

- `(cuantas-veces-la-cifra c n)` es `(cantidad-de-cifras-que (lambda (cifra) (= cifra c)) n)`. La
  `lambda` usa la `c` del parámetro: cada llamada arma su predicado. Con `c` = 6 son los seis del
  libro.
- `(cuantas-impares n)` es `(cantidad-de-cifras-que odd? n)`: `odd?` ya es un predicado de un
  argumento, y `(lambda (cifra) (odd? cifra))` sobra.
- `(cantidad-de-cifras n)` cuenta todas: el predicado responde `#t` sin mirar la cifra,
  `(lambda (cifra) #t)`. Con el 0 da 1, como en 1-8-06.

**C. La versión iterativa.** El invariante: `cuenta` es cuántas de las cifras ya quitadas cumplen
`p`, y la respuesta es `cuenta` más las que cumplen entre las cifras de `resto`. Al empezar, `resto`
es el valor absoluto de `n` y `cuenta`, 0; cuando a `resto` le queda una cifra, se suma la de esa
cifra y se termina. Se recorren las cifras de derecha a izquierda, como en la recursiva, pero sin
sumas pendientes.

::: solucion 5-2-03
:::

**El 0, otra vez.** El caso base es «una sola cifra», `(< n 10)`, y no «no quedan cifras»,
`(= n 0)`. Con `(= n 0)` como caso base y 0 como respuesta, el número 0 no tendría ninguna cifra:
`(cantidad-de-cifras 0)` daría 0, y `(cantidad-de-cifras-que zero? 0)`, también 0, en contra del
contrato.

**Lo que Verificar no ve.** Que `cuantas-veces-la-cifra`, `cuantas-impares` y `cantidad-de-cifras`
se escriban en una línea con `cantidad-de-cifras-que`, y que la versión de C deje la llamada
recursiva en posición de cola: las pruebas comparan valores, y Hoot y Racket calculan también, sin
problema, una recursión que deja sumas pendientes.

**Otras soluciones.** La forma del libro separa en dos cláusulas la última cifra que cumple y la que
no, en lugar de un `if` adentro de la suma; su versión iterativa usa una función auxiliar con nombre,
`cifras-contadas`, en lugar del `let` con nombre.

::: solucion 5-2-03 como-el-libro
:::

**Referencias.** Las cuentas de cifras con su propia recursión son los ejercicios 1-8-06 y 1-8-46;
los procesos iterativos con invariante, la sección 3.7. La sección 5.4 hace lo mismo con listas:
`filtrar` se queda con los elementos que cumplen un predicado, y su largo es la cantidad.

## Ejercicio 5-2-04 — Trazar map con lambdas {#ejercicio-5-2-04}

**Cómo se traza.** `map` con una lista aplica la función a cada elemento y arma la lista de los
resultados, en el mismo orden. Con una `lambda` sin nombre, la traza escribe la `lambda` una vez por
elemento y después reemplaza cada aplicación por el cuerpo, con el argumento en lugar del
parámetro:

```scheme
(map (lambda (x) (/ x 2)) '(6 3))
; = (list ((lambda (x) (/ x 2)) 6) ((lambda (x) (/ x 2)) 3))
; = (list (/ 6 2) (/ 3 2))
; = (3 3/2)
```

La tercera fila de la tabla pide el valor del renglón del medio: es la misma cuenta, escrita sin
`map`.

Tres preguntas ayudan con cada fila:

- **¿Qué recibe la `lambda`?** Un elemento por vez: un número, una lista (en la fila de `(cons 0
  s)`), o una función (en la de `(f -4)`). Con dos listas, un elemento de cada una.
- **¿Qué devuelve?** Lo que diga su cuerpo, aunque no use el parámetro: `(lambda (x) 'listo)` da
  `listo` para cualquier elemento. El largo del resultado es siempre el de la lista.
- **¿Se puede aplicar a cada elemento?** Si una sola aplicación da error, como `(/ 1 0)` o
  `(+ 'dos 1)`, todo el `map` da error. Lo mismo si la `lambda` pide más argumentos que las listas
  que recibe `map`.

::: solucion 5-2-04
:::

**Una lista de procedimientos no es un procedimiento.** `multiplicadores` vale una lista de tres
funciones, cada una armada por la `lambda` de afuera con su `k`. Por eso `(length
multiplicadores)` es 3, y solo `(car multiplicadores)` es un procedimiento, que se aplica con un
par de paréntesis más.

**MacLennan.** El libro escribe $x \mapsto 1/x$ y `map` sobre secuencias entre ángulos; las filas
usan otros datos y la notación de Scheme, `(lambda (x) (/ 1 x))`. La comparación con 0 del libro,
$x \mapsto (x = 0)$, es la fila de `(= x 0)`, y su lista unitaria $a \mapsto (a : \mathit{nil})$, la
de `(cons a '())`.

**Referencias.** `map` con una y dos listas está en el ejemplo 1-8-map, y la `lambda` sin nombre, en
el ejemplo 5-2-lambda-sin-nombre. Las funciones que devuelven funciones, como las de
`multiplicadores`, vuelven en la sección 5.3.

## Ejercicio 5-2-05 — map con lambda {#ejercicio-5-2-05}

**Ejemplos primero.** Antes de escribir la expresión de una fila, conviene escribir qué le pasa a un
solo elemento: «3 da 7/2», «90 da 1/2», «a da (a . a)», «la fila (1 2 4) da (1 1/2 1/4)». Esa
cuenta, con el elemento como parámetro, es la `lambda`; el `map` la aplica a todos.

| Un elemento | La `lambda` |
|---|---|
| `3` da `7/2` | `(lambda (x) (+ x 1/2))` |
| `90` da `1/2` | `(lambda (g) (/ g 180))` |
| `a` da `(a . a)` | `(lambda (x) (cons x x))` |
| `(a b c)` da `(b c)` | `(lambda (c) (sin-primero 'a c))` |
| la tabla del martes da `950` | `(lambda (t) (valor-de 'mate t 'no-hay))` |

**Cuando la función ya tiene nombre.** El conjunto unitario de `x` es `(list x)`, y
`(lambda (x) (list x))` no hace más que llamar a `list`: `(map list cosas)` da lo mismo, como
`(lambda (x) (abs x))` es `abs` en el ejemplo 5-2-lambda-sin-nombre. En las otras filas la `lambda`
hace falta, porque la cuenta tiene una constante (`1/2`, `180`, `'a`, `'mate`) o usa el elemento dos
veces (`(cons x x)`).

**Un `map` por nivel.** En la matriz, la función se aplica a cada número de cada fila. La de afuera
recibe una fila y devuelve la fila transformada, y para eso usa otro `map`:

```scheme
(map (lambda (fila) (map (lambda (x) (/ 1 x)) fila)) '((1 2) (4 -5)))
```

Con un solo `map`, la `lambda` recibiría filas enteras, y `(/ 1 '(1 2))` es un error.

::: solucion 5-2-05
:::

**La parte B: el i-ésimo de cada lista.** MacLennan pregunta qué hace mapear «el elemento `i`» sobre
una secuencia de secuencias: da la columna `i` de la tabla, si todas las listas son bastante largas.
El libro cuenta desde 1; `list-ref` cuenta desde 0, así que la posición 1 es el segundo elemento. Si
una lista es más corta, `list-ref` da error, y con él todo el `map`.

**La parte C: la `lambda` ve a `x`.** El elemento de la lista es el parámetro de la `lambda`, `y`; el
valor que se distribuye, `x`, es un parámetro de `distribuido-a-izquierda`. La `lambda` está escrita
adentro de la función, y por eso lo ve, como `k` en `multiplicados-por` del ejemplo
5-2-lambda-sin-nombre.

**Una versión que falla.** Con el orden de `list` al revés en las dos,

```scheme sin-ejecutar
(define (distribuido-a-izquierda x l)
  (map (lambda (y) (list y x)) l))
```

el resultado es `((a x) (b x))`, el de `distribuido-a-derecha`: la prueba «a izquierda» falla. El
nombre dice dónde va `x`, y el orden de los argumentos de cada función también: `x` primero en la de
izquierda, último en la de derecha (como acordó el ejercicio 3-5-16).

**Otras soluciones.** La recursión del ejercicio 3-5-16 da los mismos resultados y pasa las mismas
pruebas; la diferencia es que con `map` el recorrido de la lista no se escribe:

::: solucion 5-2-05 con-recursion
:::

Y otra en dos pasos: primero una lista con tantas copias de `x` como elementos tiene `l`, hecha con
una `lambda` que ignora su argumento, `(lambda (y) x)`; después `map` de dos listas con `list`, que
arma cada par con un elemento de cada una, sin otra `lambda`:

::: solucion 5-2-05 con-dos-listas
:::

**Lo que Verificar no ve.** En la parte A cada fila compara valores: escribir el resultado a mano,
`'(7/2 0 1/2 9/4 -3/2)`, pasa igual. En la parte C, las pruebas no ven si hay recursión: la versión
del ejercicio 3-5-16 pasa, y que la función no se llame a sí misma se revisa leyendo.

**Referencias.** `distribuido-a-izquierda` arma el producto cartesiano del ejercicio 3-6-20, y la
sección 5.2 lo rehace con `mapeo-aplanado` (ejercicio 5-2-19). La sección 5.3 escribe varias de las
`lambda` de la parte A como secciones, sin parámetro (ejercicio 5-3-17), y la 5.5 escribe
`distribuido-a-izquierda` sin `lambda`, con composición (ejercicio 5-5-14).

## Ejercicio 5-2-06 — La receta de abstracción {#ejercicio-5-2-06}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(sucesores '(0 -1 41))` | `(1 0 42)` |
| `(aumentados-en-cinco '(1 2 -5))` | `(6 7 0)` |
| `(aumentados-en 10 '(1 2 3))` | `(11 12 13)` |
| `(disminuidos-en-dos '(2 10 0))` | `(0 8 -2)` |
| `(palabras-invertidas '("sol" "luna"))` | `("los" "anul")` |
| `(contiene-perro? '("gato" "perro"))` | `#t` |

**A. Las dos funciones, una al lado de la otra.** La receta empieza por comparar:

```scheme sin-ejecutar
(define (sucesores l)
  (if (null? l)
      '()
      (cons (+ (car l) 1)                       ; ← 1
            (sucesores (cdr l)))))

(define (aumentados-en-cinco l)
  (if (null? l)
      '()
      (cons (+ (car l) 5)                       ; ← 5
            (aumentados-en-cinco (cdr l)))))
```

Fuera del nombre, difieren en un solo lugar: el número que se suma, 1 o 5. Ese número pasa a ser un
parámetro, `n`, y la función general recibe un argumento más que las dos de partida. Después se
comprueba que las dos salen como casos particulares: `(aumentados-en 1 l)` es `sucesores`, y
`(aumentados-en 5 l)`, `aumentados-en-cinco`. Las mismas pruebas que pasaban las versiones
recursivas pasan las de una línea.

**Una versión que falla.** Si la llamada recursiva conserva la forma de antes,
`(aumentados-en (cdr l))`, recibe un argumento en lugar de dos, y da error en cuanto la lista tiene
un elemento. El parámetro nuevo viaja en cada llamada: `(aumentados-en n (cdr l))`.

`disminuidos-en-dos` no necesita otra abstracción: restar 2 es sumar −2. Es la recompensa de la
receta: una función nueva de la misma familia cuesta una línea.

**B. Lo que cambia es una función.** En `cuadrados` y `palabras-invertidas` lo distinto es lo que se
le hace a cada elemento: `(* (car l) (car l))` o `(invertida (car l))`. Esta vez el parámetro nuevo
es un procedimiento, `f`, y en el cuerpo se aplica: `(f (car l))`. El cuadrado no tiene nombre, y se
pasa como `lambda`; `invertida` sí, y se pasa por su nombre. La función general es `mapeo`, la misma
del ejemplo 5-2-lambda-sin-nombre y del ★ 5-1-01: con la receta se llega otra vez a ella. La fuente
61A-H2.2 la llama `every`.

**C. La búsqueda general ya está.** `contiene?` es la abstracción de `contiene-perro?` y
`contiene-gato?`, con el valor buscado como parámetro, y cada búsqueda particular lo fija. La
comparación es `equal?`, que compara cadenas por sus caracteres: con `eq?`, dos cadenas iguales
escritas en lugares distintos pueden ser objetos distintos (sección 3.6).

::: solucion 5-2-06
:::

**La tabla.** La sección 5.1 escribió `mapeo` una vez, y R5RS trae `map`. Cuando dos funciones
devuelven una lista del mismo largo que la que reciben, y cada elemento del resultado sale solo del
elemento de la misma posición, la abstracción ya existe: alcanza con `map` y una `lambda`, sin
escribir otra recursión. La receta se usa cuando el patrón es otro: un resultado que no es una lista
(la suma, el producto, el mínimo, una búsqueda) o una lista que puede ser más corta (los pares).
Esos patrones tienen sus propias funciones generales más adelante: `filtrar` en la sección 5.4 y
`plegar-derecha` en la 5.6.

**Ambigüedades.** `palabras-invertidas` invierte cada palabra, no el orden de la lista:
`("sol" "luna")` da `("los" "anul")`, no `("luna" "sol")`.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `sucesores` que siga siendo recursiva
las pasa igual. Que cada función particular sea una línea con la general se revisa leyendo el código.

**Otras soluciones.** Con lo que dice la tabla, `aumentados-en` es `map` con una `lambda` que usa el
`n` del parámetro, y `mapeo` puede ser `map` mismo: `(define mapeo map)` le da otro nombre al mismo
procedimiento, porque un procedimiento es un valor (sección 5.1).

::: solucion 5-2-06 con-map
:::

**Referencias.** `sumado-a-cada` del ejercicio 5-1-07 es `aumentados-en` escrita con `map`;
`cuadrados` es de la sección 3.5, y `contiene?`, del ejemplo 3-1-plantilla. Fijar el primer
argumento de `+` sin escribir la `lambda`, para obtener `sucesores`, es el tema de la sección 5.3.

## Ejercicio 5-2-07 — ¿Mapeo, filtro o combinación? {#ejercicio-5-2-07}

**Cómo se reconoce el patrón.** Se mira qué hace la función con el primer elemento y con el
resultado de la llamada sobre el resto:

| Lo que se hace con `(car o)` y con la llamada sobre el resto | Patrón |
|---|---|
| `(cons (f (car o)) …)` en todas las ramas, con `'()` para la vacía | mapeo |
| en unas ramas `(cons (car o) …)`, en otras la llamada sola, sin `(car o)` | filtro |
| `(op (car o) …)` o `(op (g (car o)) …)`, con el neutro de `op` para la vacía | combinación |

El `cond` no decide el patrón. `con-dobles` tiene tres ramas, como un filtro, pero en las dos últimas
el primer elemento entra al resultado, transformado o no: es un mapeo con una cuenta que depende del
elemento. Y `sin-che` es un filtro aunque su pregunta esté al revés que la de `largas`.

**Probar con una oración.** `(duplicadas '(ja je))` da `(ja ja je je)`: cuatro elementos para una
lista de dos, así que no es el mapeo de `map`, que da uno por elemento. Pero cada palabra da sus dos
copias sin mirar a las otras, y las copias se pegan: es `mapeo-aplanado`, del ejemplo
5-2-combinaciones, con `(lambda (p) (list p p))`. El criterio que importa es que cada elemento se
procesa solo, y por eso la respuesta es mapeo.

::: solucion 5-2-07
:::

**Las que no siguen un patrón.** `ultima-diferencia` recorre la lista hasta los dos últimos, y los
demás no aportan nada al resultado. `primera-larga` es una **búsqueda**: se detiene en el primer
elemento que cumple, y los siguientes no se miran. `suma-de-numeros` sí sigue patrones, pero dos a la
vez: un filtro (los números) y una combinación (la suma), hechos en un solo recorrido.

**Lo que viene en el capítulo.** Cada patrón es una función de orden superior, y la función
recursiva se escribe en una línea cuando el patrón se vuelve parámetro, con la receta de esta
sección:

- el mapeo es `map` (o `mapeo`, de la sección 5.1): `como-cadenas` es `(map symbol->string o)`;
- el filtro es `filtrar`, de la sección 5.4: `largas` es el filtro de las palabras con más de cuatro
  letras;
- la combinación es `plegar-derecha`, de la sección 5.6, que recibe la operación y el valor para la
  vacía;
- la búsqueda es `primero-que-cumple`, del ejercicio 5-4-09;
- y una mezcla es una composición de los anteriores: `suma-de-numeros` filtra los números y después
  los suma con `apply +` (sección 1.5).

**Lo que Verificar no ve.** Ninguna fila se ejecuta: el menú compara la opción elegida. Algunas
funciones admiten una segunda lectura (`cantidad-de-palabras` también es la suma del mapeo que da un
1 por palabra); la respuesta es la del patrón que sigue el código tal como está escrito.

**Referencias.** Los tres patrones son los del capítulo 14 de *Simply Scheme* (*every*, *keep* y
*accumulate*), con listas en lugar de las oraciones del libro. Los moldes del capítulo 3 son los
mismos patrones, escritos con recursión: «buscar» en la sección 3.2, «acumular» y «máximo» en la 3.4,
«transformar» y «filtrar» en la 3.5.

## Ejercicio 5-2-08 — El mejor según una función {#ejercicio-5-2-08}

**A. Qué hace `argumento-maximo`.** Su nombre viene de la matemática: el *argumento* del máximo de
$f$ es el $x$ donde $f$ alcanza su máximo, no el máximo mismo. Con `precios`, `(argumento-maximo
cdr precios)` es el par `("queso" . 6400)`: `cdr` da el número con el que se compara, pero la
respuesta es el elemento entero. Eso es lo que la hace útil: el valor de `f` dice **cuál** elegir, y
el resultado es **lo elegido**.

El recorrido va de izquierda a derecha con tres datos: el elemento elegido hasta ahora, su valor, y
lo que falta mirar. Cada vuelta calcula `f` del elemento siguiente una sola vez, y cambia de elegido
solo si el valor es **estrictamente** mayor. De ahí salen las respuestas de la tabla: en un empate
gana el primero, la lista vacía da un error en `(car l)`, y los valores tienen que ser números,
porque se comparan con `>`.

**B. Usarla sin recursión.** La función que se pasa decide qué se mide:

| Pedido | Función | Resultado |
|---|---|---|
| el más caro | `cdr` | `("queso" . 6400)` |
| la palabra más larga | `string-length` | `"relampago"` |
| el menor número | `-` | `-7` |
| el más barato | `(lambda (p) (- (cdr p)))` | `("pan" . 1800)` |
| el más cercano a 10 | `(lambda (x) (- (abs (- x 10))))` | `12` |
| el mayor de dos números | `(lambda (x) x)` | `31` |

Para buscar el menor con una función que busca el mayor, alcanza con medir el opuesto: el mayor de
los opuestos es el del menor. El último pedido es el de DP-6.1-1, el mayor de dos números dados en
una lista sin compararlos a mano: la comparación la hace `argumento-maximo`.

**El propósito de `argumento-minimo`**, por analogía: *el elemento de `l` para el que `f` da el
menor valor; si el menor valor aparece en más de un elemento, el primero de ellos.* El contrato pide
una lista no vacía, igual que el de `argumento-maximo`.

**Los casos**, según la lista:

1. Si tiene un solo elemento, ese es la respuesta: no hace falta aplicar `f`.
2. Si no, se compara el primero con el mejor del resto.

**El diseño en cuatro pasos**, con `abs` y `(-7 3 -2 5)`: el resultado esperado es `-2`; la lista es
`-7` seguido de `(3 -2 5)`; se supone que `(argumento-minimo abs '(3 -2 5))` ya responde `-2`; y para
combinar se comparan los **valores**: `(abs -7)` es 7, que no es menor ni igual que `(abs -2)`, 2,
así que gana el del resto.

La versión intermedia que compara los elementos en lugar de sus valores,
`(if (<= (car l) del-resto) …)`, da `-7` en el ejemplo, que es el menor número pero no el más cercano
a 0. Con cadenas, como en `(argumento-minimo string-length '("tormenta" "sol"))`, ni siquiera
llega a responder: `<=` no compara cadenas, y da un error.

**El empate.** Con `<=`, si el primero empata con el mejor del resto, gana el primero. Con `<`
ganaría el del resto, que está después: `(argumento-minimo abs '(5 -1 1))` daría `1` en lugar de
`-1`. El enunciado elige el primero, como HtDP.

::: solucion 5-2-08
:::

**Cuántas veces se aplica `f`.** La solución recursiva calcula `(f del-resto)` en cada nivel, además
de `(f (car l))`: aplica `f` dos veces por elemento, salvo el último. El `let` evita algo peor:
sin él, la llamada sobre el resto se escribiría dos veces y el costo crecería exponencialmente, como
en el ejercicio 3-10-09. La versión iterativa, como `argumento-maximo`, guarda el valor del elegido y
aplica `f` una sola vez por elemento; vale la pena cuando `f` es cara.

**Otras soluciones.** La iterativa, con el mejor elemento visto y su valor:

::: solucion 5-2-08 iterativa
:::

Y la que reusa `argumento-maximo` con el opuesto de `f`, como en las filas de B. Los empates siguen
yendo al primero, porque `argumento-maximo` también se queda con el primero.

::: solucion 5-2-08 con-argumento-maximo
:::

**Lo que Verificar no ve.** El propósito es un comentario: Verificar no lo lee. En B, cualquier
expresión con el valor pedido da ✓, también el valor escrito a mano, como `'("queso" . 6400)`; las
filas piden una llamada a `argumento-maximo`.

**Referencias.** El mínimo de una lista con `let` y sin él es el ejercicio 3-10-09; el entero de un
intervalo donde una función es mínima, el ejercicio 5-1-13, que es este mismo problema sobre un
intervalo en lugar de una lista. `argumento-maximo` vuelve en la sección 5.9, en el ejemplo
5-9-mochila, para elegir la mejor caja de bombones.

## Ejercicio 5-2-09 — Sustituir y quitar con insertado-segun {#ejercicio-5-2-09}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(sustituido-el-primero 'te 'mate '(agua mate leche mate))` | `(agua te leche mate)` |
| `(sustituido-el-primero 'te 'cafe '(agua mate))` | `(agua mate)` |
| `(sustituido-el-primero "dos" "tres" '("uno" "tres"))` | `("uno" "dos")` |

**Las tres funciones, una al lado de la otra.** `sustituido-el-primero` de la sección 3.5 tiene la
misma forma que las dos inserciones del ejemplo, y difiere en la segunda cláusula:

```scheme sin-ejecutar
((equal? (car l) viejo) (cons viejo (cons nuevo (cdr l))))   ; insertado-a-la-derecha
((equal? (car l) viejo) (cons nuevo (cons viejo (cdr l))))   ; insertado-a-la-izquierda
((equal? (car l) viejo) (cons nuevo (cdr l)))                ; sustituido-el-primero
```

`insertado-segun` ya tiene esa cláusula como parámetro: `(armado nuevo viejo (cdr l))`. Para
sustituir, la función de armar recibe `nuevo`, `viejo` y el resto, y devuelve `nuevo` delante del
resto: `viejo` no aparece en el resultado. Que una función reciba un argumento y no lo use está
bien: la forma de la función de armar la fija `insertado-segun`, que la llama siempre con tres.

**Una versión que falla.** Una función de armar de dos parámetros, `(lambda (nuevo resto) …)`, se
ve más ordenada, pero `insertado-segun` la llama con tres argumentos, y es un error en cuanto
encuentra a `viejo`. Si `viejo` no está, la función de armar nunca se llama, y el error no aparece:
por eso las pruebas tienen casos donde está.

::: solucion 5-2-09
:::

**La tabla.** La función de armar de `misterio` devuelve el resto y descarta todo lo demás: donde
estaba `x` no queda nada. `misterio` es `sin-primero`, de la sección 3.2, escrita sin recursión
propia. `nuevo` no se usa nunca, y por eso `misterio` le pasa `#f`, que podría ser cualquier valor.
Las dos últimas filas muestran que `insertado-segun` aplica la función de armar solo cuando
encuentra a `viejo`: con un símbolo en lugar de una función, no pasa nada mientras no haga falta.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `sustituido-el-primero` con su propia
recursión, como la de la sección 3.5, las pasa igual. En la primera fila de «escribir», tampoco ve
qué función se llamó: `(misterio 'pan '(yerba pan queso pan))` da el mismo valor que la respuesta.
Lo que se pide es reconocer la función.

**Otras soluciones.** La función de armar se usa una sola vez y puede ir sin nombre, en el lugar,
como en las últimas llamadas del ejemplo 5-2-insertar-generico:

::: solucion 5-2-09 con-lambda
:::

**Referencias.** `insertado-segun`, `viejo-primero` y `nuevo-primero` son del ejemplo
5-2-insertar-generico; `sustituido-el-primero`, del ejemplo 3-5-insertar; `sin-primero`, de la
sección 3.2, y `sin-todos`, de la 3.5. Con cuatro funciones de armar distintas,
`insertado-segun` escribe cuatro funciones de las secciones 3.2 y 3.5 con una sola recursión.

## Ejercicio 5-2-10 — Combinar n copias, iterativo y rápido {#ejercicio-5-2-10}

**Ejemplos primero.** `copias-juntadas` junta de izquierda a derecha; con una operación que no es
conmutativa ni asociativa, como `-` o `list`, el orden se ve:

| Llamada | Cuenta | Valor |
|---|---|---|
| `(copias-juntadas * 2 10)` | $2 \cdot 2 \cdots 2$ | 1024 |
| `(copias-juntadas - 10 4)` | $((10 - 10) - 10) - 10$ | −20 |
| `(copias-juntadas list 'a 3)` | `(list (list a a) a)` | `((a a) a)` |
| `(copias-juntadas * 9 1)` | una copia, sin operar | 9 |

**A. La versión iterativa.** Un acumulador, `hechas`, guarda la junta de las primeras `k` copias. El
invariante: `hechas` es `(copias-juntadas op x k)`. Al empezar, `k` es 1 y `hechas` es `x`, una
copia; cada vuelta junta una copia más **a la derecha**, `(op hechas x)`, y suma uno a `k`; cuando
`k` llega a `n`, `hechas` es la respuesta.

El lado importa. La versión intermedia que junta a la izquierda, `(op x hechas)`, da lo mismo con
`*` o con `+`, pero no con `-`:

```scheme sin-ejecutar
(juntar (op x hechas) (+ k 1))   ; con -, 10 y n = 4: 0, 10, 0
```

Da 0 en lugar de −20, y con `list`, `(a (a a))` en lugar de `((a a) a)`. Las pruebas usan `-` y
`list` justamente para eso: A pide el mismo valor **para cualquier operación**.

**B. La versión rápida.** La potencia rápida de la sección 3.10 y la versión pedida, lado a lado:

```scheme sin-ejecutar
(define (potencia-rapida b n)                ; 3.10
  (cond ((= n 0) 1)                          ; ← el neutro de *
        ((even? n) (cuadrado (potencia-rapida b (quotient n 2))))
        (else (* b (potencia-rapida b (- n 1))))))

(define (copias-juntadas-rapida op x n)
  (cond ((= n 1) x)                          ; ← una copia: no hace falta un neutro
        ((even? n)
         (let ((mitad (copias-juntadas-rapida op x (quotient n 2))))
           (op mitad mitad)))                ; ← el «cuadrado» según op
        (else (op (copias-juntadas-rapida op x (- n 1)) x))))
```

Tres diferencias: `*` pasa a ser `op`; `cuadrado` es «juntar un valor consigo mismo», `(op mitad
mitad)`; y el caso base es una copia en lugar de cero, como en `copias-juntadas`: así no hace falta
conocer el neutro de la operación (el 1 de `*`, la cadena vacía de `string-append`), que no llega
como argumento. Con `op` = `*`, sale la potencia rápida desde `n` = 1.

**El `let` no es un adorno.** La versión intermedia que escribe dos veces la llamada sobre la mitad
da el valor correcto, pero no es rápida:

```scheme sin-ejecutar
((even? n) (op (copias-juntadas-rapida op x (quotient n 2))
               (copias-juntadas-rapida op x (quotient n 2))))
```

Cada nivel hace dos llamadas sobre la mitad: con $n = 2^k$, la cuenta es
$1 + 2 + 4 + \dots + 2^{k-1} = n - 1$, la misma que la lineal. Calcular la mitad una sola vez es lo
que ahorra.

**Por qué hace falta que `op` sea asociativa.** La rápida agrupa las copias de otra manera: con
`n` = 4, `copias-juntadas` calcula $((x \circ x) \circ x) \circ x$ y la rápida,
$(x \circ x) \circ (x \circ x)$. Si $\circ$ es asociativa, los dos agrupamientos dan lo mismo. No
hace falta que sea conmutativa: todas las copias son el mismo `x`, así que el orden de los operandos
nunca cambia. Con `-`, que no es asociativa, la rápida da $(10 - 10) - (10 - 10) = 0$ en lugar de
−20; la tabla de clasificar lo recorre operación por operación. El promedio es un caso aparte: no es
asociativo, pero aquí solo promedia valores iguales a `x`, y siempre da `x`.

**C. Contar en lugar de medir.** Cada llamada que no es el caso base aplica `op` una vez, en las
dos versiones, y la cuenta copia la forma de la recursión:

| `n` | 1 | 2 | 3 | 4 | 8 | 1000 | 1023 | 1 000 000 |
|---|---|---|---|---|---|---|---|---|
| `aplicaciones-lineal` | 0 | 1 | 2 | 3 | 7 | 999 | 1022 | 999 999 |
| `aplicaciones-rapida` | 0 | 1 | 2 | 2 | 3 | 14 | 18 | 25 |

Las potencias de 2 son el mejor caso de la rápida: $\log_2 n$ aplicaciones, todas en números pares.
El peor es un número como 1023, con todos sus bits en 1: cada impar gasta una aplicación más para
volverse par, y la cuenta se acerca a $2 \log_2 n$. Es la cuenta de `multiplicaciones-de-potencia-rapida`
del ejemplo 3-10-potencia-rapida menos uno, porque aquí la recursión para en una copia y no en cero.

La versión iterativa de A aplica `op` las mismas $n - 1$ veces que `copias-juntadas`: ser iterativa
ahorra espacio (no deja operaciones pendientes), no aplicaciones.

::: solucion 5-2-10
:::

**CA-5.3: qué calcula `misterio`.** `(misterio a b)` suma `b` copias de `a`: es $a \cdot b$. Con
`copias-juntadas`, multiplicar por un millón cuesta 999 999 sumas; con `copias-juntadas-rapida` en
su lugar, 25. El libro propone medir el tiempo con valores de diez mil a un millón: la tabla de C
dice lo mismo sin reloj, y no depende de la máquina. El argumento que decide el costo es `b`,
la cantidad de copias, no `a`, el número que se copia.

**Lo que Verificar no ve.** Que el proceso de `copias-juntadas-iterativa` sea iterativo, y que la
rápida haga pocas aplicaciones: las pruebas comparan valores. Hoot y Racket admiten un millón de
niveles de recursión, así que una versión lineal también pasa la prueba de un millón de copias,
aunque tarde más. Las cuentas de C sí se comprueban, y son las que dicen cuánto trabaja cada
versión.

**Otras soluciones.** La iterativa con una función auxiliar que cuenta las copias que faltan; la
rápida con `cuadrado-segun`, que junta un valor consigo mismo y hace el papel del `let`; y la cuenta
lineal por fórmula, $n - 1$.

::: solucion 5-2-10 con-auxiliares
:::

**Referencias.** `copias-juntadas`, `potencia` y `potencia-modular` están en el ejemplo
5-2-juntar-copias; la potencia rápida y su cuenta, en el ejemplo 3-10-potencia-rapida; los procesos
iterativos con invariante, en la sección 3.7. La asociatividad vuelve en la sección 5.6, al
comparar el plegado a la derecha con el plegado a la izquierda.

## Ejercicio 5-2-11 — Validadores y contadores con un predicado {#ejercicio-5-2-11}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(transaccion-valida? '(transaccion 3 14 -2500))` | `#t` |
| `(transaccion-valida? '(transaccion 3 14 0))` | `#f` |
| `(movimiento-valido? '(retiro 3 14 -2500))` | `#f` |
| `(valido-segun? (lambda (x) #t) '(algo 3 14 0))` | `#t` |
| `(aciertos '(rojo azul verde rojo) '(rojo verde verde azul))` | `2` |
| `(rojos-en-comun '(rojo azul rojo rojo) '(rojo rojo verde rojo))` | `2` |
| `(parejas-de-largo '(la casa de piedra) '(2 3 2 6))` | `((la . 2) (de . 2) (piedra . 6))` |

**A. Lo común y lo propio.** Los dos validadores son un `and` de seis preguntas. Las tres primeras
son las mismas en los dos; las tres últimas cambian:

```scheme sin-ejecutar
(and (list? x)                              ; transaccion-valida?
     (= (length x) 4)
     (fecha-valida? (cadr x) (caddr x))
     (eq? (car x) 'transaccion)                 ; ←
     (number? (transaccion-monto x))            ; ←
     (not (= (transaccion-monto x) 0)))         ; ←

(and (list? x)                              ; movimiento-valido?
     (= (length x) 4)
     (fecha-valida? (cadr x) (caddr x))
     (or (retiro? x) (deposito? x))             ; ←
     (number? (movimiento-monto x))             ; ←
     (positive? (movimiento-monto x)))          ; ←
```

Lo que cambia no es un valor sino tres preguntas sobre `x`: juntas forman una función de `x` que
devuelve un booleano, y esa función es el parámetro `p`. `valido-segun?` hace las preguntas comunes
y, al final, `(p x)`. Cada validador pasa sus tres preguntas en una `lambda`.

**El orden importa.** `and` deja de evaluar en la primera pregunta falsa (sección 1.6). Las
preguntas propias usan `car` y `cadddr`, que dan error si `x` no es una lista de cuatro. Por eso
`(p x)` va **después** de las preguntas comunes: cuando se evalúa, `x` ya tiene la forma correcta.
Una versión con `(p x)` primero falla con `(transaccion-valida? 2500)`: `car` de un número es un
error, cuando la respuesta debía ser `#f`.

**B. Una pregunta de dos argumentos.** En `aciertos` y `rojos-en-comun` cambia la pregunta de la
segunda cláusula, que recibe los dos elementos de la misma posición:
`(eq? (car codigo) (car intento))` y
`(and (eq? (car codigo) 'rojo) (eq? (car intento) 'rojo))`. El parámetro nuevo, `igual?`, es una
función de dos argumentos, y la cláusula pasa a ser `(igual? (car a) (car b))`. `aciertos` le pasa
`eq?`, que ya es una función de dos argumentos, y `rojos-en-comun`, una `lambda`. El nombre
`igual?` es el que le da la fuente, pero la prueba puede ser cualquier relación: con `<`, cuenta
las posiciones en que el primero es menor.

**C. Contar o juntar.** `parejas-segun` recorre igual que `coincidencias-segun`, y donde aquella
suma 1, esta guarda el par `(x . y)`. Es un filtro de dos listas: el resultado puede ser más corto,
y se escribe con recursión porque `filtrar` llega en la sección 5.4.

**Una versión que falla.** Si la llamada recursiva olvida pasar la prueba,
`(coincidencias-segun (cdr a) (cdr b))`, recibe dos argumentos en lugar de tres: es un error en la
segunda vuelta.

::: solucion 5-2-11
:::

**Ambigüedades.** Las dos listas de **B** y **C** tienen el mismo largo, como en la fuente. Si la
primera es más corta, la recursión termina con ella y el resto de la segunda no se mira; si es más
larga, `car` de la lista vacía da error. En **A**, el mes y el día se validan con meses de 30 días,
como en el ejercicio 5-1-16; un calendario de verdad miraría el mes para saber el último día.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `transaccion-valida?` o una
`aciertos` copiadas de las dadas, con su recursión o su `and` completo, pasan igual. Que cada una se
redefina con su abstracción se revisa leyendo el código. Las funciones generales sí se prueban con
pruebas distintas de las del bloque (`<`, `equal?`, una suma), para que una versión que fije la
prueba en lugar de recibirla falle.

**Otras soluciones.** Las tres preguntas de cada validador pueden tener nombre, y probarse solas.
Y como contar las coincidencias es contar las parejas, `coincidencias-segun` puede ser el largo de
`parejas-segun`, sin otra recursión: una abstracción se escribe con otra.

::: solucion 5-2-11 contar-las-parejas
:::

**Referencias.** Las transacciones y los movimientos son del ejercicio 5-1-16; `quitado-segun`
(5-1-10) es otro ejemplo de una prueba de dos argumentos como parámetro. Con `filtrar`, de la
sección 5.4, `parejas-segun` deja de necesitar su recursión: es el filtro de los pares que arma
`map` con las dos listas.

## Ejercicio 5-2-12 — Tabular, mínimo y máximo, el primero o un valor por defecto {#ejercicio-5-2-12}

Los siete grupos siguen la misma receta: poner las funciones una al lado de la otra, marcar lo que
cambia, volverlo parámetro y comprobar que las dadas salen como casos particulares. Lo que cambia es
cada vez de otra clase: una comparación, una función de un argumento, una prueba y un valor, una
operación, una forma de juntar dos resultados.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(extremo-segun string<? '("pera" "banana" "uva"))` | `"banana"` |
| `(tabulada (lambda (i) (* 10 i)) 3)` | `(30 20 10 0)` |
| `(primero-o-defecto even? '(1 3) -1)` | `-1` |
| `(consecutivos-combinados list '(a b c))` | `((a b) (b c))` |
| `(sin-los-que-cumplen odd? '(1 2 3 4))` | `(2 4)` |
| `(unidos list '(a b c))` | `(a (b c))` |
| `(tabla-de-multiplicar '(2 3))` | `((4 6) (6 9))` |
| `(peso (crea-varilla (crea-hoja 3) 2 3 (crea-hoja 2)))` | `5` |

**A. Mínimo y máximo.** Las dos dadas difieren en `<` y `>`: la comparación pasa a ser `mejor?`. Pero
copiarlas tal cual da una abstracción lenta. Cuando el primero no es mejor que el extremo del resto,
la versión dada calcula ese extremo **dos veces**: una para comparar y otra para devolverlo. Con la
lista que baja, `(minimo '(25 24 … 1))`, eso pasa en cada nivel, y cada llamada hace dos llamadas
sobre una lista un elemento más corta: $2^{25}$, más de treinta millones de llamadas, que pasan los 5
segundos del navegador. Con la lista que sube, la comparación da verdadero en cada nivel y la
segunda llamada no se hace: 25 llamadas. Es el `minimo-sin-let` del ejercicio 3-10-09. La solución
nombra el extremo del resto con `let`, y lo calcula una sola vez:

```scheme sin-ejecutar
(let ((r (extremo-segun mejor? (cdr l))))
  (if (mejor? r (car l)) r (car l)))
```

La pregunta está escrita al revés de la dada, `(mejor? r (car l))`, por el empate: si ninguno de
los dos es mejor, gana `(car l)`, el que aparece primero. Las pruebas lo miran con pares que empatan
en el `cdr`.

**B. Tabular.** Cambia la cuenta que se hace con cada número: `(* i i)` o `(/ i 2)`. El parámetro `f`
es una función de un argumento, y la recursión baja de `n` a 0 como la de `rango` (sección 3.6),
pero aplicando `f`. El caso base no es la lista vacía sino `(list (f 0))`: el 0 también se tabula.

**C. El primero, o un valor por defecto.** Aquí cambian **dos** cosas a la vez: la prueba (`even?`,
«más de cinco caracteres») y el valor para cuando no hay ninguno (0, `""`). Las dos se vuelven
parámetros, `p` y `defecto`. La receta no limita los parámetros a uno: se agrega uno por cada
diferencia.

**D. Consecutivos.** Cambia la operación con que se combinan `(car l)` y `(cadr l)`. Para la resta
hay un detalle: `diferencias` hace `(- (cadr l) (car l))`, el segundo menos el primero, y
`consecutivos-combinados` llama a `(op (car l) (cadr l))`. Pasar `-` daría las diferencias con el
signo cambiado; la `lambda` `(lambda (a b) (- b a))` da vuelta los argumentos.

**E. Quitar los que cumplen.** Cambia la pregunta de la segunda cláusula. `sin-multiplos-de-tres` es
una línea con una `lambda` que pregunta por el resto. Es un filtro al revés: deja los que **no**
cumplen, y por eso puede devolver una lista más corta.

**F. Unir.** Cambia cómo se juntan el primero y lo ya unido del resto: con una coma en el medio, o
renglón a renglón con `map` de dos listas y `string-append`. `unidos` trabaja con listas no vacías,
como `minimo`: el caso base es la lista de un elemento, que queda como está. Con `min` como
operación, `(unidos min l)` es el mínimo, y rápido: `min` recibe el valor ya calculado, sin volver a
llamar.

**G. Sin recursión.** La fila de `x` es `(map (lambda (y) (* x y)) l)`. La tabla es esa fila para cada
`x`: otro `map`, con la `lambda` de la fila adentro. La `lambda` de adentro usa la `x` de la de
afuera, como el `k` de `multiplicados-por` en el ejemplo 5-2-lambda-sin-nombre.

**H. Los móviles.** Las tres funciones preguntan si el móvil es una hoja y, si no, se llaman sobre
los dos lados. Cambia qué devuelven con una hoja (el peso, una hoja más liviana, la misma hoja) y
cómo arman el resultado de una varilla con los dos resultados y las dos distancias (una suma que
ignora las distancias, una varilla igual, una varilla con las distancias por `k`). Esas dos cosas
son los parámetros `en-hoja` y `en-varilla`. En `aligerado`, `en-varilla` es `crea-varilla` mismo:
recibe justo los cuatro valores en el orden de sus campos.

**Una versión que falla.** En cualquiera de los siete, olvidar el parámetro nuevo en la llamada
recursiva, `(tabulada (- n 1))`, es un error de cantidad de argumentos en la segunda vuelta. Y en
**H**, `en-varilla` recibe los **resultados** de los lados, no los móviles: en `peso`, `izq` y `der`
ya son números.

::: solucion 5-2-12
:::

**Ambigüedades.** En **C**, `primer-par-o-cero` de `'(0 3)` y de `'(1 3)` da 0 en los dos casos: el
valor por defecto no se distingue de un elemento que valga lo mismo. Si importa, el valor por
defecto tiene que ser de otro tipo, como `#f`. En **F**, las figuras de `lado-a-lado` tienen la misma
altura: R5RS pide que las listas de `map` tengan el mismo largo, y con alturas distintas el
resultado depende del intérprete.

**Lo que Verificar no ve.** Las pruebas comparan valores. Las funciones dadas, copiadas sin cambios,
pasan las pruebas de `minimo`, `tabla-de-cuadrados` y las demás; las abstracciones se prueban con
funciones distintas de las del bloque. En **G**, una versión con recursión pasa igual: que use solo
`map` se revisa leyendo el código. Lo que sí se ve es la lentitud de **A**: con la versión que
calcula dos veces el extremo, la prueba de la lista de 25 no termina a tiempo.

**Otras soluciones.** El extremo de dos valores es una operación de dos argumentos, y `unidos` la
extiende a toda la lista: `extremo-segun` sale de `unidos`, y `minimo` y `maximo`, de `min` y `max`,
como pide la segunda parte del ejercicio de *How to Design Programs*. Y `consecutivos-combinados`
es `map` de dos listas: la lista sin el último y la lista sin el primero, que tienen el mismo largo.

::: solucion 5-2-12 extremo-con-unidos
:::

**Referencias.** La lentitud de **A** se mide en el ejercicio 3-10-09, que cuenta las llamadas de
`minimo` con y sin `let`; las figuras como listas de renglones, en el ejemplo 5-2-juntar-copias.
`sin-los-que-cumplen` es el complemento de `filtrar`, de la sección 5.4; `unidos` y
`movil-procesado` son plegados, el de una lista y el de un árbol: la sección 5.6 los escribe con
`plegar-derecha` y `plegar-arbol`.

## Ejercicio 5-2-13 — Habilidades con tope {#ejercicio-5-2-13}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(habilidades-subidas 2 '(3 6 9 10 11 12))` | `(5 8 11 12 12 12)` |
| `(acotada (lambda (x) (* 2 x)) 9)` | `12` |
| `(acotada (lambda (x) (- x 4)) 3)` | `0` |
| `(acotada (lambda (x) (* 2 x)) 5)` | `10` |
| `(habilidades-cambiadas (lambda (x) (* 2 x)) '(2 4 6 8 10))` | `(4 8 12 12 12)` |
| `(elevadas-a-cuatro '(2 4 5 3 8))` | `(4 4 5 4 8)` |
| `(horario-de-mas-minutos (crea-historial '(1 1 3 5 1) '(32 20 5)))` | `reducido` |

**A. Una cuenta por habilidad.** El resultado tiene una habilidad por cada una, y cada una sale solo
de la que está en su lugar: es `map`. La cuenta de una es `(+ h n)` con un techo, y el techo es
`min`: `(min 12 (+ h n))` da la suma si no pasa de 12, y 12 si pasa.

**B. Un piso y un techo, sin preguntas.** `(min 12 x)` es el techo; `(max 0 …)` alrededor pone el
piso. Los dos juntos llevan cualquier número al intervalo, y el orden no importa mientras el piso
sea menor que el techo:

| `x` | `(min 12 x)` | `(max 0 (min 12 x))` |
|---|---|---|
| 18 | 12 | 12 |
| 10 | 10 | 10 |
| -1 | -1 | 0 |

**C. La receta.** `habilidades-subidas` y `acotada` hacen casi lo mismo: aplicar una cuenta y
acotar. En A la cuenta está fija, `(+ h n)`; si pasa a ser un parámetro, `f`, sale
`habilidades-cambiadas`. Para comprobar que `habilidades-subidas` es un caso particular, se la
redefine: la cuenta es una `lambda` que usa el `n` del parámetro. `elevadas-a-cuatro` es otro caso,
con `(lambda (h) (max h 4))`: `max` con 4 sube a 4 lo que está debajo, el mismo recurso de **B**.

**D. Registros.** Cambiar la habilidad de un jugador es armar un jugador **nuevo** con el mismo
nombre y la habilidad acotada; el equipo original no cambia. Es la cuenta de un elemento de **C**,
dentro de la barrera del registro.

**E. Sumar según una función.** Los valores de `f` son `(map f l)`, y su suma, `(apply + …)`, como en
el ejemplo 5-2-map-en-arboles. Con la lista vacía, `map` da `()` y `(apply + '())` es 0.

**F. Cuatro funciones casi iguales.** La dada compara las sumas de las dos listas. Las otras tres
compararían el largo, el máximo y la cantidad de breves: cambia solo la **medida** que se toma de cada
lista, una función de una lista en un número. Con `medida` como parámetro, `horario-segun` hace el
`if` una sola vez, y cada horario pasa su medida:

| Función | Medida |
|---|---|
| `horario-de-mas-minutos` | `(lambda (l) (apply + l))` |
| `horario-de-mas-llamadas` | `length` |
| `horario-de-la-mas-larga` | `(lambda (l) (apply max 0 l))` |
| `horario-de-mas-breves` | `(lambda (l) (suma-segun (lambda (d) (if (< d 2) 1 0)) l))` |

Dos detalles. La llamada más larga de una lista vacía no existe, y `(apply max '())` es un error:
el 0 de `(apply max 0 l)` hace que un horario sin llamadas mida 0. Y contar las breves sin
`filtrar` (sección 5.4) es sumar 1 por cada breve y 0 por las otras: `suma-segun` de **E** lo hace.

**Una versión que falla.** Si `horario-segun` recibe la lista en lugar de la medida, o aplica la
medida al historial entero, `(medida h)`, el par `(normales . reducidas)` no es una lista de
números: `length` da error, y `apply +` también.

::: solucion 5-2-13
:::

**Ambigüedades.** La fuente deja elegir la respuesta del empate; aquí es `normal`, para que las
pruebas sean deterministas. También usa cadenas, `"normal"` y `"reducido"`, y la misma guía advierte
que es fácil escribir mal una: un símbolo no lo evita, pero se compara con `eq?` y se lee como un
valor de un conjunto chico, como las etiquetas de los registros de la sección 4.1.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `acotada` con `if` o `cond` las pasa
igual, y lo mismo una `horario-de-mas-llamadas` que repita el `if`. Las restricciones («solo con
`min` y `max`», «sin repetir el `if`») se revisan leyendo el código.

**Otras soluciones.** Las cuatro medidas pueden tener nombre, y probarse solas; el intervalo también,
y cambiarlo es cambiar dos definiciones. `suma-segun` puede tener su propia recursión, como en la
guía, y `elevadas-a-cuatro` puede preguntar con un `if`, porque la restricción de **B** es solo para
`acotada`.

::: solucion 5-2-13 medidas-con-nombre
:::

::: haskell
En Haskell, `acotada` se escribe componiendo funciones, sin nombrar el argumento: primero `f`,
después el techo, después el piso. Componer es el tema de la sección 5.5.

```haskell
acotada :: (Int -> Int) -> Int -> Int
acotada f = max 0 . min 12 . f

habilidadesCambiadas :: (Int -> Int) -> [Int] -> [Int]
habilidadesCambiadas f = map (acotada f)

horarioSegun :: ([Int] -> Int) -> ([Int], [Int]) -> String
horarioSegun medida (normales, reducidas)
  | medida normales >= medida reducidas = "normal"
  | otherwise                           = "reducido"
```
:::

**Referencias.** Los registros con su barrera son de la sección 4.1; `apply +` sobre el `map`, del
ejemplo 5-2-map-en-arboles. Contar, rechazar y «contiene» de la misma guía están en el ejercicio
5-4-05, con `filtrar`; aplicar una lista de funciones a un valor, en el 5-5-03.

## Ejercicio 5-2-14 — Integrales {#ejercicio-5-2-14}

**Ejemplos primero, a mano.** Con $f(x) = x^3$ en $[0, 1]$ y $n = 4$, el ancho es $h = 1/4$ y los
valores son $y_0 = 0$, $y_1 = 1/64$, $y_2 = 8/64$, $y_3 = 27/64$, $y_4 = 1$. Los trapecios dan

$$\frac{1}{4} \left( \frac{0}{2} + \frac{1}{64} + \frac{8}{64} + \frac{27}{64} + \frac{1}{2} \right)
= \frac{1}{4} \cdot \frac{68}{64} = \frac{17}{64},$$

un poco más que el valor exacto, $\int_0^1 x^3\,dx = 1/4 = 16/64$. Simpson con $n = 2$ ($h = 1/2$,
valores $0$, $1/8$, $1$) da $\frac{1}{6}\left(0 + 4 \cdot \frac{1}{8} + 1\right) = \frac{1}{6} \cdot
\frac{3}{2} = \frac{1}{4}$, exacto.

**De la fórmula a `sumatoria`.** Las dos fórmulas son sumas sobre los índices $k$, y `sumatoria`
recibe justamente un término, un inicio, un paso y una cota. Lo que hay que decidir es qué se suma:

| | Término | Desde | Paso | Hasta |
|---|---|---|---|---|
| trapecios, los de adentro | $k \mapsto f(a + k h)$ | 1 | $k + 1$ | $n - 1$ |
| Simpson | $k \mapsto c_k \cdot f(a + k h)$ | 0 | $k + 1$ | $n$ |

En los trapecios, los dos extremos llevan peso $1/2$ y se suman aparte; en Simpson, el peso $c_k$ es
1 en los extremos, 4 en los índices impares y 2 en los pares de adentro, y una función auxiliar,
`coeficiente-de-simpson`, lo calcula. La `lambda` del término usa `f`, `a` y `h`, que son del lugar
donde se escribe: es la idea de `multiplicados-por` en el ejemplo 5-2-lambda-sin-nombre. Y `f` es
un parámetro: la misma `integral-por-trapecios` integra $x^3$, una recta, `sin` o cualquier `lambda`.

**Una versión intermedia que falla.** Si se suman todos los puntos con peso 1, de $k = 0$ a $n$:

```scheme sin-ejecutar
(* h (sumatoria (lambda (k) (f (+ a (* k h)))) 0 (lambda (k) (+ k 1)) n))
```

con $x^3$ y $n = 4$ da $\frac{1}{4} \cdot \frac{100}{64} = \frac{25}{64}$, no $\frac{17}{64}$: cada
extremo cuenta como un rectángulo entero en lugar de medio trapecio. La prueba con una recta lo
detecta: los trapecios tienen que dar el área exacta, 10, con cualquier `n`.

**Índices o puntos.** Una ambigüedad de cualquier fuente: ¿se recorren los índices $k$ o los puntos
$x$? Con argumentos exactos da lo mismo. Con inexactos, sumar `h` una y otra vez acumula errores de
redondeo, y el último punto puede quedar apenas por encima de $b - h$: la cota `(- b h)` lo
dejaría afuera, y faltaría un término. Recorrer los índices, que son enteros exactos, evita el
problema; la alternativa recorre los puntos y se protege con una cota de $b - h/2$.

::: solucion 5-2-14
:::

**Exacta o aproximada.** La tabla de clasificar resume cuándo el resultado es exacto, con
argumentos exactos:

- Los trapecios aciertan con constantes y rectas: cada trapecio coincide con el área bajo la recta.
  Con una curva convexa, como $x^2$ o $x^3$ en $[0, 1]$, quedan por encima.
- Simpson aproxima cada par de partes con una parábola, así que acierta con las parábolas, y también
  con las cúbicas: el error de una mitad se cancela con el de la otra. Con $x^4$ ya no: con $n = 2$
  en $[0, 1]$ da $5/24$ en lugar de $1/5$.

Con $f(x) = \frac{4}{1 + x^2}$ en $[0, 1]$ la integral vale $\pi$, y se ve cuánto mejor es Simpson:

| Método | $n$ | Error |
|---|---|---|
| trapecios | 10 | $1{,}7 \cdot 10^{-3}$ |
| trapecios | 100 | $1{,}7 \cdot 10^{-5}$ |
| Simpson | 10 | $4 \cdot 10^{-8}$ |

Con diez veces más partes, el error de los trapecios baja cien veces (va como $h^2$); el de Simpson
va como $h^4$. Con argumentos exactos, las integrales de esta función son racionales de cientos de
cifras: `exact->inexact` los pasa a decimales.

**Un desvío entre Racket y Hoot.** Con `exp` y argumentos exactos, el último dígito puede cambiar:
`(integral-por-trapecios exp 0 1 100)` da `1.7182961474504157` en Racket y `1.718296147450416` en
el navegador. Las pruebas usan `probar-aprox`, que tolera esa diferencia; es la clase de desvío
«precisión de los inexactos» del registro del curso.

**Otras soluciones.** Los trapecios recorriendo los puntos $x$ en lugar de los índices, y Simpson
como en SICP: los dos extremos, más cuatro veces la suma de los impares y dos veces la de los pares
de adentro, con dos `sumatoria` de 2 en 2.

::: solucion 5-2-14 sobre-x-y-dos-sumatorias
:::

**Lo que Verificar no ve.** Que las dos funciones usen `sumatoria` y no una recursión propia: las
pruebas comparan valores. Tampoco ve que `n` sea par en Simpson: con `n` impar, la fórmula da un
número, pero no es la regla de Simpson.

**Referencias.** `sumatoria` está en el ejemplo 5-2-sumatoria; otras sumas con ella, en el ejercicio
5-2-02, que también tiene una `sumatoria-iterativa`: con ella en lugar de `sumatoria`, las dos
integrales generan un proceso iterativo, como pide la versión de Simpson de UCO13-P3-E5. Los
números inexactos y `probar-aprox` están en la sección 1.2; una suma de inexactos cuyo resultado
depende del orden, en el ejercicio 3-4-28.

## Ejercicio 5-2-15 — Firmas paramétricas {#ejercicio-5-2-15}

**La receta, aplicada a las firmas.** Se comparan las dos firmas concretas una al lado de la otra y
se marcan las diferencias:

| `mapeo` con números | `mapeo` con cadenas |
|---|---|
| `(numero -> numero)` | `(cadena -> cadena)` |
| `(lista-de numero)` | `(lista-de cadena)` |
| `-> (lista-de numero)` | `-> (lista-de cadena)` |

Cambian cuatro lugares, y en todos cambia lo mismo: `numero` por `cadena`. Una sola variable de
tipo, `a`, ocupa los cuatro: `(a -> a) (lista-de a) -> (lista-de a)`. La comprobación es la de
siempre: instanciar `a` con `numero` da la primera, y con `cadena`, la segunda. La abstracción sale
tan general como las dos firmas que se compararon, no más: no sirve para `string-length`, que recibe
una cadena y devuelve un número. La firma de `mapeo` del ejercicio 5-1-17, con dos variables, sí
sirve.

**Instanciar una clase.** `(par-de t u)` tiene dos parámetros, y cada instancia elige una clase para
cada uno; pueden ser iguales (`(par-de numero numero)`) o instancias de otra clase
(`(par-de numero (lista-de cadena))`). Al clasificar un valor, el orden cuenta: `(#t . "sol")` es un
`(par-de booleano cadena)`. Y una lista de dos números también es un par, cuyo `cdr` es una lista:
`(1 2)` es `(par-de numero (lista-de numero))`.

**`o-falso`: dónde va la clase de afuera.** `(o-falso (lista-de cadena))` es una lista entera o `#f`;
`(lista-de (o-falso cadena))` es siempre una lista, con un `#f` en lugar de cada dato que falta. La
clase de afuera dice qué es el valor completo.

::: solucion 5-2-15
:::

**Parte D: la receta, en una definición de datos.** Los dos predicados concretos difieren en un solo
lugar, la pregunta sobre el primer elemento: `number?` o `boolean?`. Esa pregunta pasa a ser el
parámetro `elemento?`. La versión que olvida pasarlo en la llamada recursiva,

```scheme sin-ejecutar
(define (lista-no-vacia-de? elemento? x)
  (and (pair? x)
       (elemento? (car x))
       (or (null? (cdr x))
           (lista-no-vacia-de? (cdr x)))))
```

da error en cuanto la lista tiene dos elementos: la llamada le pasa un argumento a una función de
dos. Con las dos concretas reescritas como `(lista-no-vacia-de? number? x)` y
`(lista-no-vacia-de? boolean? x)`, la comprobación de la receta es correr sus pruebas de antes.

**Parte E: una definición anidada.** La definición tiene dos cláusulas, y el predicado, dos
preguntas: ¿es una base?, y si no, ¿es una capa cuyo contenido está en capas? Las versiones
concretas preguntan `string?` o `number?` en la primera; abstraídas, preguntan `base?`. En la
definición de datos, el parámetro es la clase de la base: un dato en capas de `t`. Una ambigüedad:
si la base pudiera ser una lista que empieza con `capa`, como `(capa 5)` con `list?` como base, la
primera pregunta ya respondería `#t`; con bases que no son listas, las dos cláusulas no se pisan.

**Parte F: la firma primero.** La firma, `a (lista-de a) -> (o-falso (lista-de a))`, dice los dos
resultados posibles, y de ella salen los casos: la vacía no tiene a `x`, así que da `#f`; si el
primero es `x`, el sufijo es la lista entera; si no, el sufijo está en el resto. El resultado nunca es
ambiguo: cuando `x` está, el sufijo empieza con `x` y no es vacío, y `(sufijo-que-empieza-con #f '(1
#f 2))` da `(#f 2)`, que es una lista y no `#f`. How to Design Programs, que llama `occurs` a esta
función, pide en su ejemplo otra cosa: el resto **después** de `x`; con la definición de aquí, ese
resto es el `cdr` del sufijo.

**Otras soluciones.** `sufijo-que-empieza-con` es `member`, de R5RS, que compara con `equal?` y
devuelve el sufijo o `#f` (sección 3.2). Y `en-capas?` se escribe también con `cond`, una cláusula
por cada caso de la definición:

::: solucion 5-2-15 con-member
:::

**Lo que Verificar no ve.** En la parte D, las pruebas de `lista-no-vacia-de-numeros?` también pasan
con la versión recursiva del bloque: que sea un caso particular de `lista-no-vacia-de?` se revisa
leyendo. En las filas de la tabla, la firma se compara como dato: con otras letras, la respuesta dice
lo mismo pero no coincide.

::: haskell
En Haskell, las clases con parámetros son tipos con parámetros, y se instancian igual. `[a]` es la
lista de `a`; `(a, b)`, el par; `Maybe a` es `o-falso`, con `Nothing` en lugar de `#f` y `Just x`
alrededor del valor encontrado, de modo que `Just []` y `Nothing` nunca se confunden. Un dato en capas
es un tipo nuevo con dos variantes:

```haskell
map :: (a -> b) -> [a] -> [b]

sufijoQueEmpiezaCon :: Eq a => a -> [a] -> Maybe [a]
sufijoQueEmpiezaCon _ [] = Nothing
sufijoQueEmpiezaCon x l@(y:resto)
  | y == x    = Just l
  | otherwise = sufijoQueEmpiezaCon x resto

data EnCapas a = Base a | Capa (EnCapas a)
```

El compilador comprueba que un `EnCapas String` tenga una cadena en la base: el predicado
`en-capas?` no hace falta. En ML los mismos tipos se escriben `'a list`, `'a * 'b` y `'a option`.
:::

**Referencias.** La notación de las firmas y sus clases con parámetros está en la página de
notación, «Firmas»; las firmas de orden superior, en el ejercicio 5-1-17; la lista no vacía, en la
sección 3.4; los registros, en la sección 4.1. Los resultados «un valor o `#f`» aparecen desde el
capítulo 2 (ejercicio 2-8-12), escritos `numero o #f`.

## Ejercicio 5-2-16 — map en listas anidadas {#ejercicio-5-2-16}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(mapeo-profundo (lambda (x) (* 10 x)) '(1 (2 (3)) 4))` | `(10 (20 (30)) 40)` |
| `(mapeo-profundo symbol->string '(sol (luna) ((mar))))` | `("sol" ("luna") (("mar")))` |
| `(mapeo-profundo abs '(-1 () (-2 ())))` | `(1 () (2 ()))` |
| `(mapeo-profundo abs '())` | `()` |

El resultado tiene la forma de `l`: los mismos paréntesis, en los mismos lugares. Cambian los átomos,
y pueden cambiar de clase, como los símbolos que pasan a cadenas.

**Una ambigüedad: la lista vacía.** Para `atomo?`, de la sección 4.5, `'()` es un átomo, y
`cantidad-atomos` la cuenta. Aquí el enunciado decide otra cosa: una sublista vacía es parte de la
forma, una lista que no tiene elementos, y queda como está. Es lo que hace la fuente, y lo que
conviene: con `abs` como `f`, aplicarla a `'()` sería un error, y ninguna función sobre números
podría recorrer `'(-1 () (-2 ()))`.

**Comparar dos funciones concretas.** `cuadrados-profundos`, del ejemplo 5-2-map-en-arboles, y
`sustituida`, del ejemplo 4-5-sustituir, escrita con `map` de la misma manera:

```scheme sin-ejecutar
(define (cuadrados-profundos l)
  (map (lambda (e)
         (cond ((number? e) (* e e))
               ((atomo? e) e)
               (else (cuadrados-profundos e))))
       l))

(define (sustituida nuevo viejo l)
  (map (lambda (e)
         (cond ((equal? e viejo) nuevo)
               ((atomo? e) e)
               (else (sustituida nuevo viejo e))))
       l))
```

Las dos recorren los elementos con `map` y bajan a cada sublista con la misma función. Difieren en
lo que le hacen a un átomo: las dos primeras ramas de cada `cond` juntas son una función del átomo,
`(lambda (x) (if (number? x) (* x x) x))` en la primera y
`(lambda (x) (if (equal? x viejo) nuevo x))` en la segunda. Esa función pasa a ser el parámetro `f`,
y las dos ramas se reducen a una: `((atomo? e) (f e))`.

**Una versión intermedia que falla.**

```scheme sin-ejecutar
(define (mapeo-profundo f l)
  (map (lambda (e)
         (if (atomo? e)
             (f e)
             (mapeo-profundo f e)))
       l))
```

Funciona con `'(1 (2 (3)) 4)`, pero `(mapeo-profundo abs '(-1 () (-2)))` es un error: el `()` del medio
es un átomo para `atomo?`, y le llega a `abs`. Falta la pregunta de la lista vacía, antes que la del
átomo. Hecha después, no serviría: `'()` ya habría entrado por la rama del átomo.

**El diseño en una capa.** Con `l` = `(-1 () (-2 ()))` y `f` = `abs`:

1. El resultado esperado es `(1 () (2 ()))`.
2. `l` tiene tres elementos: un número, una sublista vacía y una sublista con algo.
3. Se supone que `mapeo-profundo` ya funciona con la sublista `(-2 ())`: da `(2 ())`.
4. Falta decidir qué es cada elemento del resultado: `(abs -1)`, `'()` y `(2 ())`. `map` los junta
   en una lista, en el mismo orden.

No hay caso base aparte: con `l` vacía, `map` da `'()`.

::: solucion 5-2-16
:::

**B y C.** Las dos funciones concretas salen como casos particulares, con la función del átomo en
una `lambda` sin nombre. La de `sustituida` usa `nuevo` y `viejo`, que son parámetros de
`sustituida`: la `lambda` está escrita adentro y los ve. Las pruebas de B y C repiten las llamadas
de los ejemplos, y dan lo mismo.

**Lo que Verificar no ve.** Las pruebas comparan listas: no ven si `mapeo-profundo` usa `map` o la
recursión sobre el `car` y el `cdr`, ni si B y C ocupan una línea. Ven, en cambio, si `f` recibe la
lista vacía: la prueba con `abs` y la que cambia todo por `z` fallan en ese caso.

**Otras soluciones.** Las tres preguntas de la sección 4.5, con la recursión sobre el `car` y sobre
el `cdr`. La pregunta del átomo se escribe para que deje afuera a `'()`; una sublista vacía va por
la tercera rama, y `(mapeo-profundo f '())` la devuelve vacía.

::: solucion 5-2-16 car-y-cdr
:::

**Hasta dónde llega.** `mapeo-profundo` sirve cuando el resultado tiene la forma de `l`. No sirve
para `cantidad-atomos` ni para `apariciones-profundas` (4.5), que juntan los átomos en un número, ni
para `aplanada`, que cambia la forma: esas funciones necesitan, además, una manera de combinar los
resultados, que la sección 5.6 abstrae con los plegados.

**Referencias.** `cuadrados-profundos` con tres preguntas es el ejercicio 4-5-17, y `sustituida`, el
ejemplo 4-5-sustituir. `mapeo-profundo` es a las listas anidadas lo que `mapeo` (5.1) es a las listas
y `arbol-mapeo` (★ 5-2-01) a los árboles n-arios. El ejercicio 5-2-24 cuenta los átomos de una
S-expresión cuya clase de átomos llega como argumento.

## Ejercicio 5-2-17 — Árboles n-arios con orden superior {#ejercicio-5-2-17}

**Ejemplos primero.** La carpeta `musica` tiene un archivo propio, `lista.txt`, y tres subcarpetas:
`folklore` (con `zamba.ogg` y la subcarpeta `chacareras`, con `la-vieja.ogg` y `letras.txt`),
`tango` (con `milonga.ogg` y `letras.txt`) y `borradores`, vacía.

| Llamada | Valor |
|---|---|
| `(cantidad-archivos musica)` | 6 |
| `(map cantidad-archivos (carpeta-subcarpetas musica))` | `(3 2 0)` |
| `(aparece-archivo? "la-vieja.ogg" musica)` | `#t` |
| `(aparece-archivo? "tango" musica)` | `#f` |
| `(nombres-de-archivos-grandes 3000 musica)` | `("zamba.ogg" "la-vieja.ogg")` |
| `(nombres-de-archivos-grandes 0 musica)` | los seis nombres, `letras.txt` dos veces |

**Lo que había en la sección 4.4.** Cada pregunta eran dos funciones: una para la carpeta y otra para
la lista de subcarpetas, que se llamaban entre sí.

```scheme sin-ejecutar
(define (cantidad-archivos c)
  (+ (length (carpeta-archivos c))
     (cantidad-archivos-lista (carpeta-subcarpetas c))))

(define (cantidad-archivos-lista lc)
  (if (null? lc)
      0
      (+ (cantidad-archivos (car lc))
         (cantidad-archivos-lista (cdr lc)))))
```

`cantidad-archivos-lista` recorre una lista y le hace lo mismo a cada elemento: es lo que hace `map`.
`(map cantidad-archivos (carpeta-subcarpetas musica))` da `(3 2 0)`, y `(apply + …)` lo suma, como
`cantidad-nodos-nario` en el ejemplo 5-2-map-en-arboles. La función de la lista desaparece.

**A.** Los archivos propios son una lista: se cuentan con `length`. Las subcarpetas, con `map` y
`apply +`. Con una carpeta sin subcarpetas, `map` da `'()`, y `(apply + '())` es 0: no hace falta
caso base.

**B.** `aparece-archivo-lista?`, de la sección 4.4 (ejercicio 4-4-15), preguntaba si el archivo
aparecía en la primera subcarpeta **o** en alguna de las otras. Eso es `alguno?`, con un predicado
sobre una subcarpeta: `(lambda (s) (aparece-archivo? nombre s))`. Los archivos propios se miran
igual, con un predicado sobre un archivo. `alguno?` deja de buscar en cuanto encuentra, como el `or`
de la versión recursiva.

**Una versión intermedia que falla.**

```scheme sin-ejecutar
(define (aparece-archivo? nombre c)
  (or (alguno? (lambda (a) (string=? (archivo-nombre a) nombre))
               (carpeta-archivos c))
      (alguno? aparece-archivo? (carpeta-subcarpetas c))))
```

`alguno?` aplica su predicado a un solo argumento, la subcarpeta, y `aparece-archivo?` recibe dos:
falta el nombre, que es el parámetro que no cambia en toda la búsqueda. La `lambda` lo fija, como
la de `arbol-mapeo` fijaba `f` en el ★ 5-2-01.

**C.** Dos listas de nombres, pegadas con `append`: la de los archivos propios y la de las
subcarpetas.

1. Los archivos propios que pasan `n` son `(filtrar (lambda (a) (> (archivo-bytes a) n)) …)`, y sus
   nombres, el `map` de `archivo-nombre` sobre ese resultado: primero se filtra, después se
   transforma.
2. Cada subcarpeta da su propia lista de nombres: `map` con una `lambda` que fija `n` da una lista
   de listas, y `(apply append …)` las pega en el orden de las subcarpetas, como `preorden-nario`.

«Más de `n`» es `>`: con `n` = 4100, el archivo de 4100 bytes queda afuera.

**D.** La versión de 4-4-06 sumaba las apariciones de la raíz y las del bosque, con
`apariciones-bosque`. Con `map`, las apariciones de cada hijo forman una lista, y `apply +` la suma.

::: solucion 5-2-17
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: una solución con la recursión sobre la
lista de subcarpetas, la de la sección 4.4, las pasa igual. El enunciado pide que esa recursión la
hagan `map`, `filtrar` y `alguno?`.

**Otras soluciones.** Las tres preguntas sobre carpetas recorren el árbol de la misma manera. Una
función, `todos-los-archivos`, arma la lista de todos los archivos en el orden del enunciado, con el
mismo `apply append` de C; con esa lista, cada pregunta es una pregunta sobre una lista: su largo,
si alguno tiene el nombre, los nombres de los que pasan `n`. `apariciones` sale igual del preorden.
Se recorre el árbol una sola vez por pregunta, pero se arma una lista intermedia del tamaño del árbol.

::: solucion 5-2-17 con-todos-los-archivos
:::

**Referencias.** Las versiones con dos funciones están en el ejemplo 4-4-directorios
(`cantidad-archivos`), en el ejercicio 4-4-15 (`aparece-archivo?`) y en el ejercicio 4-4-06
(`apariciones` y `preorden-nario`). Los recorridos de 4-4-06 y la cantidad y los valores de la guía
de ocho hijos del ejercicio 4-4-19 se escriben con `map` de la misma manera: `map` sobre los hijos,
y `apply +` o `apply append` para juntar. La sección 5.6 abstrae esa forma, «algo con el nodo, `map`
sobre los hijos, una manera de juntar», en `plegar-arbol`.

## Ejercicio 5-2-18 — Subconjuntos {#ejercicio-5-2-18}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(subconjuntos '())` | `(())` |
| `(subconjuntos '(c))` | `(() (c))` |
| `(subconjuntos '(b c))` | `(() (c) (b) (b c))` |
| `(subconjuntos '(a b c))` | `(() (c) (b) (b c) (a) (a c) (a b) (a b c))` |

La lista vacía tiene un subconjunto, el vacío: el valor es una lista con un elemento, `(())`, y no
la lista vacía. Cada fila tiene el doble de subconjuntos que la de arriba: con $n$ elementos son
$2^n$.

**A. El diseño en cuatro pasos**, con `(subconjuntos '(a b c))`:

1. El resultado esperado son los ocho subconjuntos de la última fila.
2. La lista es `a` delante de `(b c)`.
3. Se supone que `(subconjuntos '(b c))` ya da `(() (c) (b) (b c))`: es `resto` en el esqueleto.
4. Esos cuatro son justo los subconjuntos que **no** llevan a `a`. Los que la llevan son los mismos
   con `a` adelante: `(a)`, `(a c)`, `(a b)`, `(a b c)`. El resultado es `resto` seguido de esos
   cuatro.

El paso 4 pide una función que se aplica a cada subconjunto del resto, y por eso es un `map`: lo que
falta es la función que pone el primero adelante de un subconjunto, `(lambda (s) (cons (car l) s))`.
La `lambda` usa `l`, que es un parámetro de `subconjuntos`: se escribe adentro de la función, donde
`l` tiene valor, como `multiplicados-por` del ejemplo 5-2-lambda-sin-nombre usa su `k`.

**Dos versiones que fallan.**

- Con `(lambda (s) (cons l s))` en el hueco, se antepone la lista entera y no su primer elemento:
  `(subconjuntos '(b))` da `(() ((b)))`.
- Con el caso base `'()` en lugar de `(list '())`, no hay ningún subconjunto del resto al que
  anteponer nada: `(map … '())` es `()`, y cada nivel da `()`. Es el mismo error que en
  `combinaciones` con `k` = 0: elegir nada se puede de **una** manera.

**B. Por cardinal.** Los subconjuntos de $k$ elementos son las combinaciones de $k$, del ejemplo
5-2-combinaciones, y $k$ va de 0 al largo de `l`. Para cada $k$ hay una lista de subconjuntos, y
`mapeo-aplanado` las pega en una sola, como en la última forma del ejemplo, con los postres. `map`
daría una lista de listas de subconjuntos, un nivel de más.

::: solucion 5-2-18
:::

**Las dos dan la misma familia.** A y B dan los mismos subconjuntos en otro orden, y las pruebas lo
comprueban con `familias-iguales?`, escrita en las pruebas: el mismo largo y cada subconjunto de una
está en la otra (alcanza porque ninguna repite un subconjunto). Es la idea de `conjuntos-iguales?`
de la sección 3.8, con `member`, que compara con `equal?`, porque los elementos ahora son listas. La
igualdad también dice algo de los números: $2^n$ es la suma de las combinaciones de cada cardinal,
$\binom{n}{0} + \binom{n}{1} + \cdots + \binom{n}{n}$.

**Ambigüedades.** El enunciado fija el orden de los subconjuntos en A (el del esqueleto) y en B (por
cardinal); otro orden sería tan correcto como estos, pero las pruebas comparan con `equal?`. Si la
lista de partida tuviera repetidos, `(subconjuntos '(a a))` daría `(() (a) (a) (a a))`, con un
subconjunto repetido: por eso el contrato pide una lista sin repetidos, un conjunto de la sección
3.8.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A usa `map` con una `lambda`, ni
si B evita la recursión propia.

**Otras soluciones.** La `lambda` del hueco es la de `antepuesto-a-cada-una` con `x` = `(car l)`:
la función ya escrita la reemplaza, y se lee como el paso 4.

::: solucion 5-2-18 con-antepuesto
:::

**Cuánto cuesta.** Con $n$ elementos, el resultado tiene $2^n$ subconjuntos: ninguna versión puede
ser mejor que exponencial, porque tiene que armarlos todos. Las pruebas usan a lo sumo cinco
elementos, 32 subconjuntos.

::: haskell
```haskell
subconjuntos :: [a] -> [[a]]
subconjuntos []       = [[]]
subconjuntos (x : xs) = resto ++ map (x :) resto
  where resto = subconjuntos xs
```

`(x :)` es la función que pone `x` adelante de una lista, la `lambda` del hueco (la sección 5.3
explica esta forma, una **sección** de un operador). En la biblioteca de Haskell la función se
llama `subsequences`, y da otro orden.
:::

**Referencias.** `combinaciones` y `mapeo-aplanado` son del ejemplo 5-2-combinaciones, e `intervalo`
de la sección 3.6; el ejercicio 3-10-17 cuenta las combinaciones de $k$ elementos, y el 3-10-15,
los subconjuntos de premios que suman un monto. `subconjuntos` vuelve en la sección 5.9: generar
todos los subconjuntos y quedarse con los que cumplen una condición.

## Ejercicio 5-2-19 — Producto cartesiano {#ejercicio-5-2-19}

**Ejemplos primero.** Con entradas `(empanada ensalada)`, platos `(locro milanesa ravioles)` y
postres `(flan helado)`, las comidas son $2 \cdot 3 \cdot 2 = 12$; las dos primeras son
`(empanada locro flan)` y `(empanada locro helado)`, y la última, `(ensalada ravioles helado)`. Si
alguna de las tres listas es vacía, no hay ninguna comida.

**A. Un nivel por lista.** Se empieza por adentro. Con la entrada `e` y el plato `p` fijos, las
comidas son una por postre, y eso es un `map`:

```scheme
(map (lambda (q) (list 'empanada 'locro q)) '(flan helado))
```

Con la entrada fija, hay una lista como esa por cada plato. Un `map` sobre los platos daría una
**lista de listas de comidas**, un nivel de más:

```scheme
(map (lambda (p)
       (map (lambda (q) (list 'empanada p q)) '(flan helado)))
     '(locro milanesa))
```

Esa es la versión intermedia que falla: el valor es
`(((empanada locro flan) (empanada locro helado)) ((empanada milanesa flan) (empanada milanesa helado)))`,
con las comidas agrupadas por plato. `mapeo-aplanado` hace lo mismo y pega las listas, y lo mismo
pasa con el nivel de las entradas. Solo el nivel de adentro es un `map`: cada postre da **una**
comida, mientras que cada entrada y cada plato dan una lista de comidas.

**B y C.** El producto de dos listas es el mismo armado con dos niveles. Para el producto de una
lista de listas, la recursión es la de 3-6-20, con los mismos casos: el producto de ninguna lista
tiene una sola lista, la vacía, como el 1 de la multiplicación, y si no, cada elemento de la primera
lista va adelante de cada lista del producto del resto. «Cada elemento de la primera» pide un
`mapeo-aplanado`, y «adelante de cada lista», `antepuesto-a-cada-una`. El `let` calcula el producto
del resto una sola vez, y no una vez por elemento.

::: solucion 5-2-19
:::

**La receta de abstracción, a la vista.** En 3-6-20, `producto-cartesiano` y la auxiliar
`antepuestos-uno-por-uno` tenían la misma forma:

```scheme sin-ejecutar
(if (null? l1)
    '()
    (concatenada (distribuido-a-izquierda (car l1) l2)
                 (producto-cartesiano (cdr l1) l2)))

(if (null? xs)
    '()
    (concatenada (antepuesto-a-cada-una (car xs) ll)
                 (antepuestos-uno-por-uno (cdr xs) ll)))
```

Solo cambia la función que se aplica a cada elemento de la primera lista: `distribuido-a-izquierda`
con `l2`, o `antepuesto-a-cada-una` con `ll`. Esa función pasa a ser un parámetro, y sale
`mapeo-aplanado`: las dos recursiones de 3-6-20 son dos casos particulares.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones usan
`mapeo-aplanado` o concatenan a mano.

**Otras soluciones.** Las comidas son el producto de tres listas, y el producto cartesiano, el de
dos: escrita `producto-de-listas`, las otras dos son de una línea. Es la solución más corta, y
cambiar el menú por uno de cuatro pasos (con bebida) no pide una función nueva.

::: solucion 5-2-19 con-producto-de-listas
:::

**Referencias.** El ejercicio 3-6-20 escribió `producto-cartesiano` y `producto-de-listas` con
recursión y `concatenada`, y el 3-10-32 contó sus pasos; `mapeo-aplanado` es del ejemplo
5-2-combinaciones. La sección 5.7 escribe el producto cartesiano de dos conjuntos dados como
predicados.

## Ejercicio 5-2-20 — map de tablas {#ejercicio-5-2-20}

**La tabla.** `precios` es un dato, una lista de pares. Ponerla en el lugar del operador, sola o
como primer argumento de `map`, es pedir que se aplique una lista, y eso es un error. Lo que sí se
puede aplicar es `valor-de`, que recibe tres argumentos: la clave, la tabla y el valor por omisión.
`map` con una sola lista necesita un procedimiento de **uno**, y la `lambda` lo arma: recibe la clave
y llama a `valor-de` con la tabla y el valor por omisión fijos. `map` también puede recorrer la
tabla misma, porque es una lista: `(map car precios)` da sus claves.

::: solucion 5-2-20
:::

**Ejemplos primero**, con `precios`:

| Llamada | Valor |
|---|---|
| `(valores-de '(pan fideos) precios 0)` | `(1200 1100)` |
| `(valores-de '(leche cafe) precios 0)` | `(1500 0)` |
| `((funcion-de-tabla precios 0) 'yerba)` | `4300` |
| `((mapeo-de-tabla precios 0) '(leche pan pan))` | `(1500 1200 1200)` |
| `((seleccion-de '(a b c d)) '(3 2 1 0))` | `(d c b a)` |

**A.** Es la quinta fila de la tabla de predecir, la del `map` con una `lambda`, con la tabla, el
valor por omisión y la lista de claves como parámetros: `(map (lambda (clave) (valor-de clave tabla por-omision)) claves)`.

**B. Convertir la tabla en un procedimiento.** La `lambda` de A ya es la tabla convertida en un
procedimiento de un argumento: B la devuelve en lugar de pasarla a `map`, como `de-numero-a-funcion`
del ejercicio 5-1-17 devuelve una `lambda` que usa su `x`. Esta es una versión que falla:

```scheme sin-ejecutar
(define (funcion-de-tabla tabla por-omision clave)
  (valor-de clave tabla por-omision))
```

Es `valor-de` con los argumentos en otro orden: un procedimiento de tres argumentos, que no se puede
pasar a `map` con una sola lista. `((funcion-de-tabla precios 0) 'yerba)` da un error, porque la
llamada de adentro recibe dos argumentos en lugar de tres.

**C.** Con B escrita, C es `map` con el procedimiento de B, envuelto en una `lambda` que espera la
lista de claves. Otra versión que falla es `(lambda (claves) (map funcion-de-tabla claves))`: le pasa
a `map` la fábrica, que recibe la tabla y el valor por omisión, y no el procedimiento que ella arma.

**D. Una lista también es una función finita.** La lista `(a b c d)` le hace corresponder `a` a la
posición 0, `b` a la 1, y así: es la tabla `((0 . a) (1 . b) (2 . c) (3 . d))`, y `list-ref` la
aplica. `seleccion-de` es entonces lo mismo que C, con `list-ref` en lugar de `valor-de`.

**La receta de abstracción, a la vista.** A y D son la misma frase con otra búsqueda:

```scheme sin-ejecutar
(map (lambda (clave) (valor-de clave tabla por-omision)) claves)
(map (lambda (i) (list-ref l i)) posiciones)
```

La diferencia es la función que se aplica a cada elemento, y ese parámetro ya existe: es el primer
argumento de `map`. Las dos búsquedas se pasan a `map` en cuanto la tabla y la lista se convierten en
procedimientos de un argumento. MacLennan (ejercicios 6.30 a 6.32) define `fmap` y `smap` aparte, y
anota que bastaría con **sobrecargar** `map` para que acepte una tabla o una lista en lugar de una
función; Scheme no tiene sobrecarga, y la `lambda` hace esa conversión.

::: solucion 5-2-20 por-tabla
:::

**Otras soluciones.** La alternativa escribe A como C aplicada a las claves, y D como `mapeo-de-tabla`
de la tabla de posiciones, armada con `map cons` sobre `intervalo` y la lista. Da lo mismo con
posiciones válidas; con una posición que no existe, `list-ref` da un error y la tabla da `#f`.

**Ambigüedades.** MacLennan cuenta las posiciones desde 1; el enunciado las cuenta desde 0, como
`list-ref`, para que la solución principal la use tal cual. Las posiciones pueden repetirse y estar
en cualquier orden, y el resultado tiene un elemento por posición pedida. El enunciado no dice qué
pasa con una posición que no existe: las pruebas no la usan.

**Para qué sirve `seleccion-de`.** Si cada fila de una tabla de datos es una lista, como
`(ana 20 rosario)`, `((seleccion-de fila) '(0 2))` se queda con el nombre y la ciudad: aplicada a
cada fila con `map`, elige columnas, como la última prueba. MacLennan usa `fmap` de la misma manera,
para quedarse con las filas de una base de datos.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones usan `map`.

**Referencias.** `valor-de` y las tablas como funciones finitas son de la sección 3.9; `list-ref`,
de la sección 1.3. Fijar los otros argumentos de una función para quedarse con una de uno, como B
hace con `valor-de`, es la **currificación** de la sección 5.3. La sección 6.3 vuelve a `mapeo-de-tabla`
y `seleccion-de` con listas infinitas.

## Ejercicio 5-2-21 — ¿Abstraer o no? {#ejercicio-5-2-21}

**El principio.** Lo que es igual por necesidad se escribe una vez y se comparte; lo que es igual por
casualidad se escribe dos veces, aunque se repita. *Concrete Abstractions* lo llama el principio de
igualdad, y lo enuncia al final del libro, a propósito de dos métodos que tenían que dejar el mismo
tablero. La pregunta que lo decide no es «¿hoy dan lo mismo?», sino **«si una cambia, ¿la otra tiene
que cambiar igual?»**. Si la respuesta es sí, hay una regla común, y abstraerla la escribe en un solo
lugar. Si es no, el parecido es un accidente del momento.

**Cómo se responde en cada fila.** Se busca de dónde sale cada una de las dos cosas:

- **una misma regla** (las dos son sumatorias, las dos buscan la primera aparición, el reglamento
  dice que reiniciar es empezar, la validación del documento es una sola): abstraer;
- **dos decisiones independientes** que hoy coinciden (una ley y un contrato con la tarjeta, una nota
  y una cantidad de parciales, el orden de los campos de dos registros, dos tarifas): no abstraer.

::: solucion 5-2-21
:::

**No abstraer no es escribir el número dos veces.** El IVA y el recargo no se calculan con la misma
función, pero cada uno tiene su nombre:

```scheme
(define tasa-de-iva 21/100)
(define recargo-por-cuotas 21/100)

(* 1000 (+ 1 tasa-de-iva))          ; el precio con IVA
(* 1000 (+ 1 recargo-por-cuotas))   ; el precio en cuotas
```

Dos definiciones con el mismo valor dicen, justamente, que la igualdad es casual: cada una se cambia
sin tocar la otra.

**Los riesgos de cada error.** Los dos errores pasan inadvertidos mientras nada cambia: el programa da
los valores correctos. Aparecen con el primer cambio, y de maneras distintas.

- **Compartir lo que coincide por casualidad.** Un cambio pedido para una de las dos cambia también la
  otra, en un lugar que quien hace el cambio no está mirando: el recargo sube y el IVA sube con él. El
  error es un efecto a distancia. Se corrige sin dificultad una vez encontrado (se vuelve a escribir
  la función por separado), pero el síntoma aparece lejos de la causa.
- **Duplicar lo que es igual por necesidad.** Un cambio en una copia no llega a la otra, y las dos se
  separan: el alta acepta un número de documento que el cambio de datos rechaza. El error es una
  omisión, y nada en el código señala la segunda copia: para encontrarla hay que saber que existe.
  Con muchas copias, alguna se olvida.

Cuál es peor depende del programa, pero el segundo suele ser más difícil de encontrar, porque el
código que quedó mal no se tocó. Por eso la receta de abstracción, aplicada a lo que es igual por
necesidad, también es una manera de evitar errores, y no solo de escribir menos.

**El caso de los selectores.** `pelicula-titulo` y `libro-titulo` son hoy `(cadr a)` las dos, y sería
fácil escribir una sola `titulo-de-registro`. Pero la barrera de la sección 4.1 existe para que cada
registro pueda cambiar su representación sin que cambie el resto: si se comparte el selector, un
campo nuevo en el libro rompe la película.

**Lo que Verificar no ve.** Las filas comparan la opción elegida; la explicación de los riesgos se
revisa leyendo. Algunas filas dependen de lo que el enunciado dice del problema (el reglamento del
juego, que el documento tiene una sola regla): con otro enunciado, la respuesta podría ser otra.

**Referencias.** El principio está en el capítulo 15 de *Concrete Abstractions* (ejercicios 15.6 y
15.7), con otro ejemplo. Las abstracciones de las filas que se abstraen son `sumatoria` (ejemplo
5-2-sumatoria), `insertado-segun` (ejemplo 5-2-insertar-generico) y `plegar-arbol` (sección 5.6). El
noveno mandamiento de *The Little Schemer*, «abstraer los patrones comunes con una nueva función», es
la mitad del principio: la otra mitad dice cuándo no.

## Ejercicio 5-2-22 — Grupos disjuntos {#ejercicio-5-2-22}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(agrupamientos '(3) '(a b c))` | `(((a b c)))`: un agrupamiento, de un grupo |
| `(agrupamientos '(1 2) '(a b c))` | `(((a) (b c)) ((b) (a c)) ((c) (a b)))` |
| `(agrupamientos '(1 1) '(x y))` | `(((x) (y)) ((y) (x)))`: el orden de los grupos importa |
| `(agrupamientos '() '())` | `(())`: una manera de repartir nada, sin grupos |
| `(agrupamientos '(2 2) '(a b c))` | `()`: no alcanzan los elementos |

**A. Los casos** salen de la lista de cantidades: si es vacía, hay un solo agrupamiento, el que no
tiene grupos, como `combinaciones` con `k` = 0 tiene una sola combinación, la vacía. Si no, la
primera cantidad dice cuántos elementos lleva el primer grupo.

**El diseño en cuatro pasos**, con `(agrupamientos '(1 2) '(a b c))`:

1. El resultado esperado es el de la tabla: tres agrupamientos.
2. Las cantidades son `1` delante de `(2)`. El primer grupo es una combinación de un elemento de
   `(a b c)`: `(a)`, `(b)` o `(c)`.
3. Elegido el primer grupo, por ejemplo `(b)`, se supone que la llamada sobre lo que queda ya
   responde: `(agrupamientos '(2) '(a c))` es `(((a c)))`. Lo que queda es la `diferencia` entre
   la lista y el grupo.
4. El grupo elegido va delante de cada uno de esos agrupamientos: `(((b) (a c)))`. Eso da una lista
   de agrupamientos por cada elección del primer grupo, y todas juntas son el resultado.

«Para cada elección, una lista, y todas juntas» es `mapeo-aplanado` sobre las combinaciones; «delante
de cada uno» es `antepuesto-a-cada-una`, que pone el grupo como primer elemento de cada agrupamiento.

**Dos versiones que fallan.**

- Si la llamada recursiva recibe `l` en lugar de `(diferencia l grupo)`, los grupos se pisan:
  `(agrupamientos '(1 2) '(a b c))` da nueve agrupamientos, el primero `((a) (a b))`, con `a` en los
  dos grupos.
- Con `map` en lugar de `mapeo-aplanado`, cada elección del primer grupo deja su lista aparte, y el
  resultado tiene niveles de más, uno por cada llamada que usa `map`:
  `((((a) ((b c)))) (((b) ((a c)))) (((c) ((a b)))))`.

**B. Contar sin armar.** El primer grupo de $k_1$ se elige entre los $n$ elementos de
$\binom{n}{k_1}$ maneras; para cada una, el segundo se elige entre los $n - k_1$ que quedan, y así.
Con 2, 3 y 4 personas de 9, son $\binom{9}{2} \cdot \binom{7}{3} \cdot \binom{4}{4} = 36 \cdot 35
\cdot 1 = 1260$. Al escribir cada número combinatorio con factoriales, los factoriales de lo que
queda se cancelan, y el producto es el **coeficiente multinomial**:

$$\frac{9!}{2! \, 3! \, 4!} = \frac{362\,880}{2 \cdot 6 \cdot 24} = 1260$$

En Scheme, $n$ es `(apply + cantidades)` y el denominador es el producto de los factoriales de las
cantidades: `map` los calcula y `apply *` los multiplica.

::: solucion 5-2-22
:::

**Ambigüedades.** El enunciado de L-99 deja libre el orden de los agrupamientos en el resultado; aquí
se fija, para que las pruebas puedan comparar con `equal?`. Tampoco dice qué pasa si las cantidades no
suman el largo: si suman más, `combinaciones` termina dando `()` en algún nivel y no hay ningún
agrupamiento; si suman menos, los elementos que sobran quedan fuera de todos los grupos, y eso ya no
es un reparto de todos: el contrato lo excluye.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si B evita la recursión propia, ni
si A usa `mapeo-aplanado`.

**Otras soluciones.** `mapeo-aplanado` es `append` aplicado a la lista que da `map`, y `apply append`
lo escribe sin la función del ejemplo. La alternativa cuenta además con el producto de los números
combinatorios, la cuenta de arriba antes de cancelar, con una recursión sobre las cantidades.

::: solucion 5-2-22 con-apply-append
:::

**Cuánto cuesta.** El resultado crece muy rápido: 9 personas en 2, 3 y 4 son 1260 agrupamientos, y
12 en tres grupos de 4 son $\frac{12!}{4!\,4!\,4!} = 34\,650$. Armarlos todos lleva tiempo
proporcional a esa cantidad, y por eso las pruebas usan a lo sumo nueve elementos; `B` responde al
instante con cualquier cantidad, porque no los arma.

**Referencias.** Es el problema 27 de L-99; el 26, las combinaciones, es el ejemplo
5-2-combinaciones. `diferencia` es del ejercicio 3-8-05, y el número combinatorio, del 3-10-17.

## Ejercicio 5-2-26 — Un comparador único {#ejercicio-5-2-26}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(menor? 3 7)` | `#t` |
| `(menor? #\b #\a)` | `#f` |
| `(menor? "mate" "matear")` | `#t` |
| `(menor? 'm 'xl)` | `#t` |
| `(ordenada '(xl s l m s))` | `(s s m l xl)` |
| `(ordenada-al-reves '(1 5 3))` | `(5 3 1)` |

**Cuatro comparaciones.** Las de los tres primeros tipos ya existen: `<`, `char<?` y `string<?`. La
de los talles hay que escribirla, y la lista `talles` ya dice el orden: un talle va antes que otro si
su posición en la lista es menor. Con `posicion`, `talle-menor?` compara dos índices:
`(talle-menor? 'm 'xl)` compara 1 con 3.

**Una pregunta por tipo.** Las cuatro comparaciones reciben dos valores del mismo tipo y devuelven
un booleano: tienen la misma firma, `t t -> booleano`, con un `t` distinto cada vez. `menor?` las
junta mirando el tipo del primer argumento, con un `cond` de predicados de tipo (sección 1.2):
`number?`, `char?`, `string?`, y los talles en el `else`. Mirar solo `x` alcanza, porque el contrato
dice que `x` e `y` son del mismo tipo. Es el despacho por tipo: la misma pregunta, «¿va antes?», se
responde con la comparación que corresponde a los datos.

**B y C: la comparación como argumento.** `sort` recibe la lista y la comparación (sección 1.9). Se le
pasa `menor?` sin aplicarla, como cualquier valor: `(sort l menor?)`. Una lista de talles y una de
cadenas se ordenan con la misma función. `mayor?` es `menor?` con los argumentos dados vuelta, y
ordenar con `mayor?` da el orden inverso.

**Una versión que falla.** `(sort l (menor? x y))` aplica `menor?` antes de tiempo: `x` e `y` no
existen, y aunque existieran, `sort` recibiría un booleano, no una función. Y un `menor?` que
pregunta por los talles primero, con `(symbol? x)`, funciona igual, pero uno que pregunta
`(memq x talles)` para cualquier `x` hace el trabajo de buscar en la lista también para los números.

::: solucion 5-2-26
:::

**Ambigüedades.** Los dos valores son del mismo tipo: `(menor? 3 "tres")` es un error, porque `<`
no compara un número con una cadena. Mezclar tipos pediría decidir un orden entre ellos (todos los
números antes que todos los caracteres, por ejemplo), y la fuente no lo pide. Un símbolo que no es
un talle también da error: su `posicion` es `#f`, y `<` no compara `#f`. Las cadenas se comparan
carácter a carácter, y en el código de los caracteres todas las mayúsculas van antes que todas las
minúsculas (sección 1.2): `"Zorro"` va antes que `"abeja"`. Por eso las pruebas usan solo
minúsculas; para ordenar sin distinguirlas está `string-ci<?`.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `ordenada` con su propia recursión las
pasa igual, aunque el enunciado pide `sort`.

**Otras soluciones.** Con el orden por inserción de la sección 3.6, la comparación pasa a ser un
parámetro, `antes?`, en el lugar de `<=`: un elemento va delante del primero que **no** va antes que
él. Ordenar con `menor?` o con `mayor?` es la misma función con otro argumento.

::: solucion 5-2-26 con-insercion
:::

**Referencias.** `posicion` es del ejemplo 1-8-posicion, y `sort`, de la biblioteca del curso
(sección 1.9); el orden por inserción, del ejemplo 3-6-insercion. `menor?` también sirve como
parámetro de `extremo-segun` (ejercicio 5-2-12): `(extremo-segun menor? '(xl s m))` es `s`. La
idea de ordenar con la comparación como argumento vuelve en la sección 5.3, con una función que
devuelve la función que ordena.

## Ejercicio 5-2-23 — Qué hacer al encontrar {#ejercicio-5-2-23}

**La receta de abstracción, a la vista.** Sin el atajo del orden alfabético de 3-9-14, las dos
funciones son estas:

```scheme sin-ejecutar
(define (figura? persona libreta)
  (cond ((null? libreta) #f)                                   ; ← no está
        ((equal? (car (car libreta)) persona) #t)              ; ← está
        (else (figura? persona (cdr libreta)))))

(define (telefono-de persona libreta)
  (cond ((null? libreta) #f)                                   ; ← no está
        ((equal? (car (car libreta)) persona) (cdr (car libreta))) ; ← está
        (else (telefono-de persona (cdr libreta)))))
```

Las preguntas y la recursión son iguales. Cambian dos respuestas: la que se da cuando la persona está
(`#t` o su teléfono) y la que se da cuando no está (las dos dan `#f`, pero `valor-de` da otra cosa).

- **Cuando está**, la respuesta depende del valor encontrado: es una función del valor, `si-esta`.
  `figura?` usa una que lo ignora, `(lambda (telefono) #t)`, y `telefono-de` una que lo devuelve.
- **Cuando no está**, no hay ningún valor que pasar: la respuesta es un procedimiento **sin
  argumentos**, `si-no-esta`, que se llama con `(si-no-esta)`.

**A.** Con esos dos parámetros, la función general es la búsqueda de `valor-de`, con `(si-esta …)` y
`(si-no-esta)` en lugar de las respuestas fijas. La recursión pasa los dos procedimientos en cada
llamada.

**B. Las concretas como casos particulares.**

| Función | `si-esta` | `si-no-esta` |
|---|---|---|
| `figura?` | `(lambda (telefono) #t)` | `(lambda () #f)` |
| `telefono-de` | `(lambda (telefono) telefono)` | `(lambda () #f)` |
| `valor-de` | `(lambda (valor) valor)` | `(lambda () por-omision)` |

La `lambda` de `valor-de` usa `por-omision`, un parámetro de `valor-de`: se escribe adentro, donde
tiene valor.

**¿Por qué un procedimiento y no un valor?** Si `si-no-esta` fuera el valor de la respuesta, se
calcularía antes de buscar, aunque la clave estuviera. En el libro de donde sale el ejemplo
(*Concrete Abstractions*, capítulo 9), la búsqueda elige la operación de un tipo de dato, y la
respuesta para «no está» informa un error: calcularla siempre detendría todas las búsquedas. Con
un procedimiento, se llama solo si hace falta. Una prueba lo comprueba con un `si-no-esta` que daría
un error, `(lambda () (car '()))`, en una búsqueda que encuentra la clave.

**C. Lo que se hace al cumplir.** La Tarea 1 del curso de lenguajes de programación de la Universidad
de Chile recorre este camino con listas: escribe `filtrar`, después la búsqueda del primero que
cumple una prueba con `filtrar`, y nota que esa búsqueda recorre la lista entera aunque el primero
ya cumpla. La salida es abstraer lo que se hace cuando un elemento cumple la prueba, en una función
que la tarea llama `process` y aquí es `procesado`.

Las dos funciones de partida comparten el recorrido: con la lista vacía dan una respuesta fija (`()`
o `#f`), un elemento que no cumple se saltea, y uno que cumple decide. Difieren en qué hace ese
elemento: `filtrar` lo pone delante de **lo que da el resto**; `primero-que-cumple` lo devuelve y
**no mira el resto**. `al-cumplir` recibe entonces el elemento y el resto, pero el resto todavía sin
calcular: una `lambda` sin argumentos que, llamada, lo procesa. Quien lo necesita lo llama,
`(resto)`; quien no, no lo toca. `al-terminar` es un procedimiento sin argumentos por la misma razón
que `si-no-esta`.

**Una versión que falla.** Si `procesado` pasa el **valor** del resto,

```scheme sin-ejecutar
(al-cumplir (car l) (procesado p al-cumplir al-terminar (cdr l)))
```

la recursión se hace antes de llamar a `al-cumplir`, y `primero-que-cumple` recorre la lista entera,
como la versión con `filtrar`. Casi siempre da lo mismo, solo que más lento; con
`(primero-que-cumple (lambda (x) (= 10 (/ 100 x))) '(5 10 0))` se nota: la respuesta es 10, pero
esta versión sigue hasta el 0 y la división da un error. Esa es una de las pruebas.

**D. Las concretas, otra vez como casos particulares.**

| Función | `p` | `al-cumplir` | `al-terminar` |
|---|---|---|---|
| `filtrar` | `p` | `(lambda (x resto) (cons x (resto)))` | `(lambda () '())` |
| `primero-que-cumple` | `p` | `(lambda (x resto) x)` | `(lambda () #f)` |
| `pertenece?` | `(lambda (y) (equal? y x))` | `(lambda (y resto) #t)` | `(lambda () #f)` |

`pertenece?` no recibe una prueba: la arma con una `lambda` que compara cada elemento con `x`.

::: solucion 5-2-23
:::

**Ambigüedades.** `primero-que-cumple` responde `#f` cuando ningún elemento cumple, y entonces no
distingue «no hay» de «el primero que cumple es `#f`»: es el problema de la tabla `asistio` de la
sección 3.9. `busqueda-en-tabla` no lo tiene, porque quien la llama decide qué responder en cada
caso. Una clave repetida en la tabla vale por su primer par, como en `valor-de`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si B y D evitan la recursión propia.
Sí ven si `procesado` pasa el resto sin calcular y si `busqueda-en-tabla` llama a `si-no-esta` solo
cuando hace falta, porque las versiones que no lo hacen dan un error en alguna prueba.

**Otras soluciones.** La búsqueda en una tabla también es un procesado: la prueba mira la clave de
cada par, al cumplir se aplica `si-esta` al valor del par sin tocar el resto, y al terminar se llama
`si-no-esta`, que ya es un procedimiento sin argumentos. Las dos abstracciones del ejercicio son una.

::: solucion 5-2-23 con-procesado
:::

**La tabla del libro.** *Concrete Abstractions* guarda la tabla como un par de dos listas, la de las
claves y la de los valores, como la entrada del ejercicio 3-9-26, y recorre las dos a la par. Las
dos respuestas se pasan igual:

```scheme
(define (busqueda-en-par-de-listas clave tabla si-esta si-no-esta)
  (let recorrido ((claves (car tabla))
                  (valores (cdr tabla)))
    (cond ((null? claves) (si-no-esta))
          ((equal? (car claves) clave) (si-esta (car valores)))
          (else (recorrido (cdr claves) (cdr valores))))))

(busqueda-en-par-de-listas 'postre
                           (cons '(entrada principal postre) '(sopa guiso flan))
                           (lambda (plato) plato)
                           (lambda () 'nada))
```

**La búsqueda de *The Little Schemer*.** El ejercicio 3-9-26 anunció una búsqueda que recibe la
función que se llama cuando el nombre no está, y que recibe ese nombre. Con `busqueda-en-tabla` no
hace falta pasárselo: `si-no-esta` se escribe donde la clave tiene valor, y la puede usar.

```scheme
(define (busqueda-en-tabla clave tabla si-esta si-no-esta)
  (cond ((null? tabla) (si-no-esta))
        ((equal? (car (car tabla)) clave) (si-esta (cdr (car tabla))))
        (else (busqueda-en-tabla clave (cdr tabla) si-esta si-no-esta))))

(define (precio-o-aviso producto precios)
  (busqueda-en-tabla producto precios
                     (lambda (precio) precio)
                     (lambda () (list 'falta producto))))

(precio-o-aviso 'yerba '((pan . 1200) (yerba . 4300)))
(precio-o-aviso 'cafe '((pan . 1200) (yerba . 4300)))
```

**Referencias.** `figura?` y `telefono-de` son del ejercicio 3-9-14, que anunció esta búsqueda;
`valor-de`, de la sección 3.9, y la entrada de dos listas, del 3-9-26. La sección 5.4 presenta
`filtrar` y `primero-que-cumple` (el ejercicio 5-4-09 compara la versión que recorre de más con la
que no), y la 5.3 escribe fábricas de buscadores: funciones que **devuelven** una búsqueda. Pasar
qué hacer con el resultado como argumento es el germen del **estilo de pasaje de continuaciones**
de la Parte IV, donde `si-esta` y `si-no-esta` se llaman continuaciones de éxito y de fracaso.

## Ejercicio 5-2-24 — S-expresiones de cualquier átomo {#ejercicio-5-2-24}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(cantidad-atomos-segun number? '(1 (2 3) ((4))))` | 4 |
| `(cantidad-atomos-segun symbol? '(sol (luna) ((mar estrella))))` | 4 |
| `(cantidad-atomos-segun number? '(1 () (2 (()))))` | 2 |
| `(cantidad-atomos-segun atomo? '(1 () (2 (()))))` | 4 |
| `(cantidad-atomos (list (crea-punto 1 2)))` | 3 |
| `(cantidad-puntos (list (crea-punto 1 2)))` | 1 |

Las dos filas del medio cuentan la misma lista y dan distinto: con `number?`, cada `()` es una lista
vacía, que no aporta nada; con `atomo?`, es un átomo, y cuenta. Y las dos últimas: un punto es la
lista `(punto 1 2)`, que tiene tres átomos para `atomo?`, pero es **un** punto.

**La definición de datos, abstraída.** La receta de abstracción también sirve para definiciones de
datos. Dos definiciones concretas, una al lado de la otra:

| Una `s-expresion` es | Una S-expresión de números es |
|---|---|
| un átomo (lo que reconoce `atomo?`), o | un número, o |
| una lista de `s-expresion` | una lista de S-expresiones de números |

Difieren solo en la clase de los átomos, que pasa a ser un parámetro, `t`, como el de `(lista-de t)`.
Las dos concretas salen como casos: `(s-expresion-de atomo)` y `(s-expresion-de numero)`.

**Las dos funciones concretas.** `cantidad-atomos`, de la sección 4.5, y una `cantidad-puntos`
escrita a mano de la misma manera:

```scheme sin-ejecutar
(define (cantidad-atomos l)
  (cond ((null? l) 0)
        ((atomo? (car l)) (+ 1 (cantidad-atomos (cdr l))))
        (else (+ (cantidad-atomos (car l))
                 (cantidad-atomos (cdr l))))))

(define (cantidad-puntos l)
  (cond ((null? l) 0)
        ((punto? (car l)) (+ 1 (cantidad-puntos (cdr l))))
        (else (+ (cantidad-puntos (car l))
                 (cantidad-puntos (cdr l))))))
```

La única diferencia es el predicado que reconoce un átomo: `atomo?` o `punto?`. Pasa a ser el
parámetro `de-la-clase?`, que se pasa también en las tres llamadas recursivas. Es la alternativa
de abajo. La solución hace lo mismo con `map`, como `cantidad-nodos-nario` del ejemplo
5-2-map-en-arboles.

**El diseño en una capa.** Con `l` = `(1 () (2 (())))` y `number?`:

1. El resultado esperado es 2.
2. `l` tiene tres elementos: el 1, que es de la clase, y dos que no lo son, `()` y `(2 (()))`, y
   que por eso son listas.
3. Se supone que la función ya funciona con cada lista: `()` da 0, y `(2 (()))` da 1.
4. El `map` da `(1 0 1)`, y `apply +` lo suma.

**Una versión intermedia que falla.** Preguntar primero si el elemento es una lista:

```scheme sin-ejecutar
(define (cantidad-atomos-segun de-la-clase? l)
  (apply + (map (lambda (e)
                  (if (pair? e)
                      (cantidad-atomos-segun de-la-clase? e)
                      1))
                l)))
```

Con números y símbolos funciona, pero `(cantidad-puntos (list (crea-punto 1 2)))` da 3: el punto es un
par, entra a la recursión, y se cuentan `punto`, 1 y 2. Además, el parámetro no se usa: la función
cuenta los átomos de `atomo?` para cualquier clase, y con `number?`, `(1 () 2)` da 3. La pregunta
por la clase tiene que ir primero, porque un átomo de la clase puede ser una lista; solo lo que no es
de la clase es una lista que hay que recorrer.

::: solucion 5-2-24
:::

**B y C.** `cantidad-atomos` es el caso `atomo?`, y da lo mismo que en la sección 4.5, también con
`(a () b)`, que vale 3. `cantidad-puntos` es el caso `punto?`. `cantidad-atomos` no sirve para
contar puntos, porque para ella un punto no es un átomo sino una lista de tres.

**La tabla D.** Cada valor se mira contra las dos definiciones: si es un átomo de la clase, o una
lista cuyos elementos lo son, a cualquier profundidad. Lo que hay que notar:

- un átomo solo, como `7`, ya es una S-expresión de su clase;
- los átomos de una `(s-expresion-de t)` son todos de la clase `t`: `(1 (sol))` no es de ninguna;
- `()` y `(() (()))` son de las dos: no tienen átomos que lo impidan;
- `(1 . 2)` no es una lista: su `cdr` es 2.

**E.** `(s-expresion-de atomo)` es la clase de la sección 4.5. En la firma de
`cantidad-atomos-segun`, el predicado recibe cada elemento de `l`, que puede ser un átomo de la clase
o una lista: por eso su tipo es `((s-expresion-de a) -> booleano)`, no `(a -> booleano)`. La de
`cantidad-puntos` es esa firma con `a` = `punto`, sin el primer argumento, que `cantidad-puntos` ya
fija.

**Lo que Verificar no ve.** Las pruebas comparan cuentas: no ven si B y C ocupan una línea, ni si A
usa `map` o la recursión sobre el `car` y el `cdr`. Las firmas de E se comparan como datos: con otra
letra en lugar de `a`, la respuesta dice lo mismo pero no coincide. Tampoco se prueba qué pasa con un
elemento que no es de la clase ni una lista, como `a` en `(cantidad-atomos-segun number? '(1 a))`:
está fuera del contrato, y la solución da un error, porque `map` recibe un símbolo en lugar de una
lista.

**Otras soluciones.** `cantidad-atomos` de la sección 4.5 con `de-la-clase?` en el lugar de `atomo?`:
las mismas tres preguntas, y el parámetro nuevo en las tres llamadas recursivas.

::: solucion 5-2-24 car-y-cdr
:::

::: haskell
En Haskell, una definición de datos paramétrica es un tipo con una variable, y cada caso tiene su
constructor:

```haskell
data SExpresion a = Atomo a | Lista [SExpresion a]

cantidadAtomos :: SExpresion a -> Int
cantidadAtomos (Atomo _)  = 1
cantidadAtomos (Lista es) = sum (map cantidadAtomos es)
```

El predicado `de-la-clase?` no hace falta: el constructor dice si un valor es un átomo o una lista,
y no hay ambigüedad posible con la lista vacía, que es `Lista []`. Una lista de puntos anidada es
una `SExpresion Punto`, y sus puntos se cuentan con la misma función. En ML, el tipo se escribe
`datatype 'a sexpresion = Atomo of 'a | Lista of 'a sexpresion list`.
:::

**Referencias.** `cantidad-atomos` y la definición de S-expresión son del ejemplo 4-5-s-expresiones;
los puntos, del ejemplo 4-1-registros. `mapeo-profundo` (ejercicio 5-2-16) también tiene que decidir
qué es la lista vacía adentro de una lista anidada. Las firmas con variables de tipo, como
`(lista-de a)`, están en el ejercicio 5-2-15, y la sección 5.6 abstrae, además de la clase de los
átomos, la manera de juntar los resultados.

## Ejercicio 5-2-25 — Una función por nivel {#ejercicio-5-2-25}

**Ejemplos primero.** El árbol n-ario `nario` es `(10 (4 (1) (7)) (6) (3 (2 (5))))`: el 10 en el
nivel 1; el 4, el 6 y el 3 en el 2; el 1, el 7 y el 2 en el 3; y el 5 en el 4.

| Llamada | Valor |
|---|---|
| `(mapeado-por-niveles (list - abs) '(1 (-2 (-3)) (4)))` | `(-1 (2 (-3)) (4))` |
| `(mapeado-por-niveles (list - (lambda (x) (* 10 x)) sucesor) nario)` | `(-10 (40 (2) (8)) (60) (30 (3 (5))))` |
| `(mapeado-por-niveles '() nario)` | `nario`, sin cambios |
| `(mapeado-por-niveles (list cubo -) '(3))` | `(27)` |

En la segunda fila hay tres funciones y cuatro niveles: el 5 queda como está. En la última, el árbol
tiene un solo nivel, y `-` sobra.

**Comparar con `arbol-mapeo`.** El ★ 5-2-01 aplica la misma `f` a todos los nodos:

```scheme sin-ejecutar
(define (arbol-mapeo f a)
  (crea-nodo (f (nodo-valor a))
             (map (lambda (hijo) (arbol-mapeo f hijo))
                  (nodo-hijos a))))
```

Aquí la función cambia con el nivel. La observación que resuelve el ejercicio: cada hijo es la raíz
de un árbol, y el nivel 1 de ese árbol es el nivel 2 del árbol grande. Si el árbol grande usa la
lista `fs`, cada hijo usa la lista que empieza en la segunda función: `(cdr fs)`. La lista se va
consumiendo, una función por nivel, y la raíz de cada subárbol usa siempre el `car` de la lista que
recibe. No hace falta contar niveles.

**El diseño en una capa.** Con `fs` = `(- abs)` y `a` = `(1 (-2 (-3)) (4))`:

1. El resultado esperado es `(-1 (2 (-3)) (4))`.
2. El valor es 1; los hijos son `(-2 (-3))` y `(4)`.
3. Se supone que la función ya funciona con cada hijo y la lista `(abs)`: da `(2 (-3))` y `(4)`. En el
   primero, el -3 recibe la lista vacía, y queda.
4. Falta armar el nodo con `(- 1)` y ese bosque nuevo.

El caso que no se reduce es la lista vacía de funciones: entonces el árbol queda entero como está.

**Dos versiones intermedias que fallan.**

- Pasar `fs` a los hijos, en lugar de `(cdr fs)`: todos los nodos usan la primera función, y la
  función es `arbol-mapeo` con `(car fs)`. La prueba con tres funciones da
  `(-10 (-4 (-1) (-7)) (-6) (-3 (-2 (-5))))`.
- Olvidar la pregunta de la lista vacía: funciona mientras haya tantas funciones como niveles, pero con
  menos, `(car fs)` se pide sobre `'()`, y es un error.

::: solucion 5-2-25
:::

**B.** El árbol binario puede ser vacío, y eso agrega una pregunta: el vacío no tiene valor al que
aplicar nada. El orden entre las dos preguntas no importa: con el árbol vacío, las dos devuelven
el árbol vacío. Los dos subárboles reciben `(cdr fs)`, igual que los hijos del n-ario.

**Firma y ambigüedades.** Los niveles se cuentan desde 1 en la raíz, como en la fuente y en el
ejercicio 4-4-08. Como los niveles de más abajo pueden quedar sin cambiar, en el resultado conviven
valores transformados y valores originales: para que todos sean de la misma clase, cada función va
de `a` en `a`, y la firma lo dice con `(lista-de (a -> a))`. La fuente usa árboles binarios y dice
qué pasa si faltan funciones, pero no si sobran; el enunciado lo decide: no se usan.

**Lo que Verificar no ve.** Las pruebas comparan árboles: no ven si la parte A usa `map` o una
función aparte para el bosque.

**Otras soluciones.** La versión que sigue al enunciado al pie de la letra: un `define` interno lleva
el número del nivel, y `aplicada-en-nivel` busca su función con `list-ref`, si el número no pasa el
largo de la lista. Da lo mismo, con más trabajo: cada nodo calcula `(length fs)` y recorre la lista
hasta su posición, mientras que la solución toma siempre el `car` de una lista que ya llega
recortada.

::: solucion 5-2-25 con-numero-de-nivel
:::

**Referencias.** `arbol-mapeo` es el ★ 5-2-01, y la barrera de los árboles binarios, la del ejemplo
4-2-espejo. Los niveles numerados desde 1 en la raíz están en el ejercicio 4-4-08, que lista los
valores de un nivel. El ejercicio 4-2-24 recorre un árbol binario nivel por nivel, en anchura: es
otra cosa, una lista de valores, no un árbol de la misma forma.
