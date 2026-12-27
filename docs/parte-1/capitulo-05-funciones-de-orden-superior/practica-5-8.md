# Práctica de la sección 5.8

Ejercicios de la sección «[5.8 Funcionales recursivos](./seccion-5-8.md)» del
[capítulo 5](./index.md). El marcado con ★, «repetida por composición», está en el texto de la
sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la semana:
si hay una hora, el recorrido sugerido es **5-8-04**, **5-8-07** y **5-8-06** (los usos de `repetida`, los iterados y la mejora iterativa). El resto es práctica optativa, con solución y
pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-5-8.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `repetida`, `mejorada-hasta` y `derivada` son las de los
ejemplos de la sección, y `componer`, `identidad`, `condicional` y los plegados, las de las secciones
5.5 a 5.7. Los ejercicios que las usan las dan ya escritas en el bloque.

## Dificultad (1)

::: ejercicio 5-8-02 Construir una lista desde los índices
**(1)** Muchas listas se describen por la posición de cada elemento: el que está en el lugar `i`
(contando desde 0) es `i²`, o `1/(i+1)`, o `2i`. Racket trae para eso `build-list`, que no es de
R5RS; recibe primero el largo y después la función, y aquí se respeta ese orden, como en la parte D
del ejercicio 5-6-03.

- **A.** Escribir `construir-lista`, que recibe un natural `n` y una función `f`, y devuelve la
  lista `(f 0)`, `(f 1)`, …, `(f (- n 1))`, por recursión. `(construir-lista 4 (lambda (i) (* i
  i)))` es `(0 1 4 9)`, y `(construir-lista 0 f)`, la lista vacía.
- **B.** Con `construir-lista` y una `lambda` sin nombre en cada una, sin recursión y sin otras
  funciones auxiliares, escribir:
  - `primeros-naturales`, los naturales menores que `n`: `(primeros-naturales 4)` es `(0 1 2 3)`;
  - `uno-hasta`, los enteros de 1 a `n`: `(uno-hasta 4)` es `(1 2 3 4)`;
  - `reciprocos`, los números 1, 1/2, …, 1/n, exactos: `(reciprocos 4)` es `(1 1/2 1/3 1/4)`;
  - `primeros-pares`, los `n` primeros naturales pares: `(primeros-pares 4)` es `(0 2 4 6)`;
  - `matriz-identidad`, la matriz identidad de `n` por `n` como lista de filas, con 1 en la diagonal
    y 0 fuera de ella: `(matriz-identidad 2)` es `((1 0) (0 1))`.

<small>Fuentes: CS2500-S23-Lab9-7, UNAM-P3-E1, CS017-F17-HW6-2, HtDP2e-ej-270, HtDP2e-ej-288.</small>
:::

[Solución del ejercicio 5-8-02](./soluciones-5-8.md#ejercicio-5-8-02)

## Dificultad (2)

::: predecir 5-8-03 Candidatos para el caso recursivo
**(2)** En la definición de `repetida` del ★ 5-8-01 falta el caso recursivo:

```scheme sin-ejecutar
(define (repetida f n)
  (if (= n 0)
      identidad
      <hueco>))
```

El bloque trae `componer`, `identidad` y `cuadrado`.

- **A.** Cada fila de la primera tabla es un candidato para el hueco. Clasificarlo como
  **correcto**, si `(repetida f n)` aplica `f` n veces y `f` se aplica después de las n − 1 veces;
  **orden invertido**, si también aplica `f` n veces, pero `f` se aplica antes; **valor
  equivocado**, si `((repetida cuadrado 3) 2)` no da un error pero tampoco da 256; o **error**, si
  `((repetida cuadrado 3) 2)` da un error.
- **B.** La segunda tabla define dos de los candidatos equivocados con su propio nombre. Predecir el
  valor de cada expresión.

<small>Fuentes: Q1-19, Q1-20, Q1-21, Q1-22, Q1-23.</small>
:::

[Solución del ejercicio 5-8-03](./soluciones-5-8.md#ejercicio-5-8-03)

::: ejercicio 5-8-04 Usos de repetida
**(2)** El bloque trae `repetida` como en el ejemplo [5-8-version-repetida](./seccion-5-8.md).
Ninguna de las funciones de este ejercicio se llama a sí misma: la repetición la pone `repetida`.

- **A.** Escribir `uno-hasta`, la lista de los enteros de 1 a `b`, aplicando `b` veces, a la lista
  vacía, una función que agrega al final el número que sigue. `(uno-hasta 4)` es `(1 2 3 4)`.
- **B.** Escribir `enteros-entre`, la lista de los enteros de `a` a `b`, con 1 ≤ `a` ≤ `b`, a partir
  de `(uno-hasta b)`. `(enteros-entre 3 6)` es `(3 4 5 6)`.
- **C.** Un experimento con azar, como el de Monte Carlo del ejercicio 5-1-26, se repite pasando la
  semilla de una vuelta a la siguiente. Escribir `tirada-anotada`, que recibe un par
  `(semilla . cuenta)`, tira un dado con `(aleatorio semilla 6)` (que da `(k . semilla-siguiente)`,
  con `k` entre 0 y 5, la cara `k` + 1) y devuelve el par `(semilla-siguiente . cuenta)`, con la
  cuenta aumentada en 1 si salió un seis. Con ella y `repetida`, escribir `cantidad-de-seises`, que
  recibe `n` y una semilla, y dice cuántos seis salen en `n` tiradas.
  `(tirada-anotada (cons 2026 0))` es `(34067789 . 1)`, y `(cantidad-de-seises 12 2026)`, 3.

<small>Fuentes: CS3-sp01-mt1-P5c, CS3-sp01-mt1-P5d.</small>
:::

::: predecir 5-8-04 Usos de repetida
El bloque trae `repetida` y `sucesor`.

- **D.** No cualquier función se puede repetir. Clasificar cada función `f` de la primera tabla:
  `(repetida f 4)` **tiene sentido** si hay algún dato `x` para el que `((repetida f 4) x)` no da un
  error; si no, **no tiene sentido**.
- **E.** Predecir el valor de cada expresión de la segunda tabla.

<small>Fuentes: CS3-sp94-f-P2, CS3-fa02-f-P1f.</small>
:::

[Solución del ejercicio 5-8-04](./soluciones-5-8.md#ejercicio-5-8-04)

::: ejercicio 5-8-05 Una fábrica de acumuladores
**(2)** El factorial y `suma-hasta` de la sección 1.8 tienen la misma forma: en 0
dan un valor fijo, y en `n` combinan `n` con el resultado para `n − 1`. Solo cambian la operación y
el valor de 0.

- **A.** Escribir `acumulacion-hasta`, que recibe una operación `op` de dos argumentos y el valor
  para 0, `inicial`, y devuelve la función que lleva `n` a `(op n (op (- n 1) … (op 1 inicial)))`.
  `((acumulacion-hasta cons '()) 3)` es `(3 2 1)`. Con ella, sin recursión, definir `factorial` y
  `suma-hasta`, la suma de 1 a `n`.
- **B.** Generalizar: escribir `acumulacion-de-terminos-hasta`, que recibe además una función
  `termino` y devuelve la función que acumula `(termino n)`, …, `(termino 1)`:
  `(op (termino n) (op … (op (termino 1) inicial)))`.
  `((acumulacion-de-terminos-hasta cons '() (lambda (k) (* 10 k))) 3)` es `(30 20 10)`. Con ella,
  sin recursión, definir `suma-de-cuadrados-hasta` y `suma-de-cubos-hasta`, las sumas de los
  cuadrados y de los cubos de 1 a `n`: `(suma-de-cuadrados-hasta 3)` es 14, y
  `(suma-de-cubos-hasta 3)`, 36.

<small>Fuentes: CA-5.8, CA-5.9.</small>
:::

[Solución del ejercicio 5-8-05](./soluciones-5-8.md#ejercicio-5-8-05)

::: ejercicio 5-8-06 Mejora iterativa
**(2)** El ejemplo [5-8-metodo-de-newton](./seccion-5-8.md) define `mejorada-hasta`, que recibe una
prueba, un paso **y la conjetura**, y devuelve el valor mejorado. Aquí se pide la fábrica: la que
recibe solo la prueba y el paso, y devuelve la función que espera la conjetura. En *Structure and
Interpretation of Computer Programs* se llama `iterative-improve`. El bloque trae `promedio` y
`tolerancia`.

- **A.** Escribir `mejora-iterativa`, que recibe `buena?` y `mejora`, y devuelve la función que
  toma una conjetura y le aplica `mejora` una y otra vez hasta que cumple `buena?`. El proceso tiene
  que ser iterativo: la llamada recursiva va en posición de cola, sin nada pendiente.
- **B.** Escribir `raiz`, la raíz cuadrada de la sección 1.8, como una llamada a `mejora-iterativa`:
  desde `1.0`, se cambia la conjetura `e` por el promedio de `e` y `x/e` hasta que `e²` diste de `x`
  menos de 0.001.
- **C.** Un **punto fijo** de una función `f` es un `x` con `(f x)` igual a `x`. Para muchas
  funciones, aplicar `f` una y otra vez desde un valor se acerca a uno. Escribir `punto-fijo`, que
  recibe `f` y un valor de partida, aplica `f` hasta que una conjetura y su imagen disten menos que
  `tolerancia`, y devuelve esa conjetura. `(punto-fijo (lambda (x) (+ 1 (/ 1 x))) 1.0)` se acerca al
  número de oro, 1.618…
- **D.** Escribir `mejorada-hasta` en una línea, con `mejora-iterativa`.

<small>Fuentes: 61A-H2.1g.</small>
:::

[Solución del ejercicio 5-8-06](./soluciones-5-8.md#ejercicio-5-8-06)

::: ejercicio 5-8-07 Iterados
**(2)** Aplicar una función una y otra vez, y quedarse con todos los valores del camino: los
*iterados* de `x` por `f` son `x`, `(f x)`, `(f (f x))`… MacLennan llama `gen` a la función que los
junta. El bloque trae `paso-de-collatz`, del ejemplo 5-7-construccion-condicional, y `sucesor`.

- **A.** Escribir `iterados`, que recibe `f`, `x` y un natural `n`, y devuelve la lista de los `n`
  primeros iterados de `x` por `f`: `(iterados (lambda (k) (* 3 k)) 1 5)` es `(1 3 9 27 81)`.
- **B.** Escribir `potencias-de-dos`, la lista de las `n` primeras potencias de 2, desde $2^0 = 1$.
- **C.** Escribir `sucesion-de-collatz`, que recibe un natural positivo `n` y un largo, y devuelve
  esa cantidad de términos de la sucesión de Collatz de la sección 2.6 que empieza en `n`:
  `(sucesion-de-collatz 6 9)` es `(6 3 10 5 16 8 4 2 1)`.
- **D.** Escribir `intervalo`, la lista de los enteros de `m` a `n` de la sección 3.6, vacía si
  `m > n`, como una llamada a `iterados`.

B, C y D no se llaman a sí mismas.

<small>Fuentes: ML-6.146.</small>
:::

::: predecir 5-8-07 Iterados
**E.** Escribir la firma de `iterados`, como una lista citada, con la notación de las firmas del
[ejercicio 5-1-17](./practica-5-1.md).
:::

[Solución del ejercicio 5-8-07](./soluciones-5-8.md#ejercicio-5-8-07)

::: ejercicio 5-8-08 Ecuaciones funcionales de los plegados
**(2)** El ejemplo [5-8-map-como-ecuacion](./seccion-5-8.md) define `mapeo` con una ecuación entre
funciones: el lado derecho es una `condicional` que no nombra la lista. Escribir de la misma manera,
sin `if` ni `cond`, cinco funcionales de listas. Los cuatro primeros están currificados, como el
`mapeo` del ejemplo: reciben la función (y el valor de partida) y devuelven la función de listas. El
bloque trae `condicional`, `constante`, `identidad`, `componer`, `elevada` (ejercicio 5-5-16),
`producto-directo-de-pares` (del ejemplo), `ultimo` y `sin-ultimo` (ejercicio 3-2-10), y una pieza
nueva, `aplicada-al-par`, que aplica una función de dos argumentos a las dos partes de un par:
`((aplicada-al-par -) (cons 10 4))` es `6`.

- **A.** `(plegar-derecha f inicial)`, el plegado por la derecha de la sección 5.6: una lista no vacía
  es el par `(primero . resto)`.
- **B.** `(reduccion-derecha f)`, para listas no vacías: la lista de un elemento da ese elemento.
- **C.** `(reduccion-izquierda f)`, la del ejercicio 5-6-02, ahora con `ultimo` y `sin-ultimo`: f
  junta la reducción de la lista sin el último con el último.
- **D.** `(plegar-izquierda f inicial)`, por analogía con C, como B salió de A.
- **E.** `emparejadas`, una función (no una fábrica) que recibe un **par de listas** y devuelve la
  lista de los pares de elementos de la misma posición, hasta que alguna de las dos se acaba:
  `(emparejadas (cons '(a b c) '(1 2)))` es `((a . 1) (b . 2))`. MacLennan la llama `pairs`.

<small>Fuentes: ML-6.138, ML-6.139, ML-6.140, ML-6.141, ML-6.142, ML-6.144.</small>
:::

::: predecir 5-8-08 Las ecuaciones desplegadas
**(2)** Desplegar a mano cada ecuación del ejercicio, aplicada a la lista, hasta que no quede ningún
funcional, y escribir la cuenta que queda, con `-` y los números.
:::

[Solución del ejercicio 5-8-08](./soluciones-5-8.md#ejercicio-5-8-08)

::: ejercicio 5-8-09 Evaluar expresiones posfijas
**(2)** En notación **posfija** cada operador va después de sus dos operandos, y no hacen falta
paréntesis: `(2 3 + 4 *)` es (2 + 3) · 4, y `(2 3 4 * +)` es 2 + 3 · 4. Se evalúa de izquierda a
derecha con una **pila**, una lista con la cima adelante: cada número se apila, y cada operador saca
los dos números de arriba, los opera y apila el resultado. Al final, la pila tiene un solo número, el
valor. Una expresión es una lista de números y de los símbolos `+`, `-`, `*` y `/`.

- **A.** Escribir `operacion`, que recibe un símbolo y devuelve el procedimiento de Scheme que le
  corresponde, o `#f` si no es uno de los cuatro, con `case` (sección 4.1):
  `((operacion '-) 10 4)` es `6`.
- **B.** Escribir `pila-despues`, que recibe una pila y un elemento de la expresión y devuelve la pila
  después de procesarlo. En `(3 2)`, la cima es 3, y el `-` da `(-1)`: el de abajo es el primer
  operando. Una pila que ya falló se representa con `#f`, y la función devuelve `#f` si la pila ya era
  `#f`, si el elemento es un operador y la pila no tiene dos números, o si es un símbolo que no es un
  operador.
- **C.** Escribir `valor-posfijo`, que recibe una expresión y devuelve su valor, con `plegar-izquierda`
  (en el bloque) y `pila-despues`, sin recursión propia: lo acumulado es la pila. Si la expresión está
  mal formada (al final la pila falló o no tiene exactamente un número), devuelve el símbolo
  `mal-formada`. `(valor-posfijo '(2 3 + 4 *))` es `20`, y `(valor-posfijo '(2 +))`, `mal-formada`.

<small>Fuentes: ML-6.143.</small>
:::

[Solución del ejercicio 5-8-09](./soluciones-5-8.md#ejercicio-5-8-09)

::: ejercicio 5-8-10 Funcionales para conjuntos y tablas
**(2)** Los funcionales de la sección 5.6 recorren listas. Un conjunto finito (sección 3.8, una
lista sin repetidos) y una tabla (sección 3.9, una lista de pares `(clave . valor)`, que es una
función finita) también tienen los suyos. El bloque trae `pertenece?`, `sin-todos` y
`sin-repetidos` de la 3.8, `valor-de` de la 3.9 y `filtrar` de la 5.4; `assoc`, de la sección 1.6,
devuelve el par de una clave, o `#f` si la clave no está.

- **A.** Escribir `conjunto-mapeo`, que recibe una función `f` y un conjunto `c` y devuelve la
  imagen de `c` por `f`: el conjunto de los `(f x)`, sin repetidos. `(conjunto-mapeo abs '(-2 1 2
  -1))` es un conjunto con 2 y 1, en cualquier orden.
- **B.** Escribir `conjunto-filtrado`, el conjunto de los elementos de `c` que cumplen `p`. ¿Hace
  falta quitar repetidos?
- **C.** Escribir `tabla-mapeo`, que recibe `f` y una tabla `t`, y devuelve la tabla con las mismas
  claves, en el mismo orden, y `f` aplicada a cada valor: `(tabla-mapeo (lambda (v) (* 2 v)) '((a .
  1) (b . 5)))` es `((a . 2) (b . 10))`.
- **D.** Escribir `tabla-compuesta`, que recibe dos tablas `t2` y `t1` y devuelve la tabla que lleva
  cada clave `k` de `t1` al valor que `t2` le da al valor de `k` en `t1`: la composición de dos
  funciones finitas, en el orden de `componer`. Si el valor de `k` en `t1` no es clave de `t2`, `k`
  no aparece en el resultado. Las claves quedan en el orden de `t1`:

  ```scheme sin-ejecutar
  (tabla-compuesta '((x . 10) (y . 20)) '((ana . x) (eva . z) (luz . y)))
  ⇒ ((ana . 10) (luz . 20))
  ```

<small>Fuentes: ML-6.151.</small>
:::

[Solución del ejercicio 5-8-10](./soluciones-5-8.md#ejercicio-5-8-10)

::: ejercicio 5-8-11 map sobre las colas
**(2)** `mapeo` aplica f a cada **elemento** de una lista. Una variante aplica f a cada **cola**: a la
lista entera, a su `cdr`, al `cdr` de ese, y así hasta la última cola no vacía. En Lisp se llama
`maplist`, y McCarthy la presentó en el artículo que definió el lenguaje, en 1960.

- **A.** Escribir `mapeo-de-colas`, que recibe una función f y una lista l, y devuelve la lista de
  los valores de f en cada cola no vacía de l, con recursión: `(mapeo-de-colas length '(a b c))` es
  `(3 2 1)`.

Con `mapeo-de-colas`, sin recursión propia:

- **B.** Escribir `sumas-de-sufijos`, la suma de cada cola de una lista de números:
  `(sumas-de-sufijos '(1 2 3 4))` es `(10 9 7 4)`.
- **C.** Escribir `largos-de-sufijos`, el largo de cada cola:
  `(largos-de-sufijos '(sol luna mar))` es `(3 2 1)`.
- **D.** Escribir `prefijos-de-mayor-a-menor`, los prefijos no vacíos de una lista, del más largo al
  más corto: `(prefijos-de-mayor-a-menor '(a b c))` es `((a b c) (a b) (a))`.

<small>Fuentes: CS3-sp94-mt2-P3, RFSE-ej-maplist.</small>
:::

[Solución del ejercicio 5-8-11](./soluciones-5-8.md#ejercicio-5-8-11)

::: ejercicio 5-8-12 Plegar números naturales
**(2)** Un natural es 0 o el sucesor de otro natural (sección 2.5), como una lista es vacía o un
primero con un resto. Así como `plegar-derecha` y `plegar-izquierda` de la sección 5.6 abstraen la
recursión sobre una lista, se puede abstraer la de un natural, como si `n` fuera la lista `n`,
`n − 1`, …, 1. El bloque trae `componer` e `identidad`.

- **A.** Escribir `plegar-natural`, que recibe una función `f` de dos argumentos, un valor `inicial`
  y un natural `n`: en 0 da `inicial`, y en `n` combina `n` con el plegado de `n − 1`, es decir
  `(f n (f (- n 1) … (f 1 inicial)))`. `(plegar-natural list 'fin 2)` es `(2 (1 fin))`.
- **B.** Escribir `plegar-natural-izquierda`, en la que `f` recibe lo acumulado y el natural, y da
  `(f (… (f (f inicial n) (- n 1)) …) 1)`, con un proceso iterativo.
  `(plegar-natural-izquierda list 'ini 2)` es `((ini 2) 1)`.
- **C.** Con ellas, sin recursión, escribir `factorial`, `suma-hasta` (la suma de 1 a `n`) y
  `uno-hasta`, la lista de 1 a `n`: `(uno-hasta 4)` es `(1 2 3 4)`.
- **D.** Escribir `repetida`, la función que aplica `f` `n` veces, con `plegar-natural`, `componer`
  e `identidad`, sin recursión.

<small>Fuentes: COMP210-S03-HW8-4, COMP210-S03-Ex3-1.</small>
:::

[Solución del ejercicio 5-8-12](./soluciones-5-8.md#ejercicio-5-8-12)

::: ejercicio 5-8-13 Instanciar un esquema general
**(2)** La receta de la recursión generativa de la sección 2.6 responde siempre las mismas
preguntas: cuándo un problema es trivial y cuál es entonces su solución, cómo se genera un problema
más chico y cómo se combina su solución con el problema original. Las respuestas son funciones, y
la receta entera es un funcional.

- **A.** Escribir `solucion-generativa`, que recibe cuatro funciones, `trivial?`, `resolver`,
  `generar` y `combinar`, y devuelve la función que resuelve un problema así: si es `trivial?`, su
  solución es `(resolver problema)`; si no, se resuelve `(generar problema)`, y su solución `s` se
  combina con el problema original en `(combinar problema s)`. Por ejemplo, `((solucion-generativa
  null? (lambda (l) 0) cdr (lambda (l s) (+ 1 s))) '(a b c))` es `3`.
- **B.** Con `solucion-generativa`, sin escribir ninguna recursión, definir `largo` (el largo de una
  lista), `negados` (la lista con cada número cambiado de signo: `(negados '(1 -2 3))` es
  `(-1 2 -3)`) y `en-mayusculas` (la lista de caracteres pasados a mayúscula con `char-upcase`:
  `(en-mayusculas '(#\h #\o #\y))` es `(#\H #\O #\Y)`).
- **C.** Definir también `mcd`, el máximo común divisor de Euclides del ejemplo 2-6-mcd, con
  `solucion-generativa`: el problema es el par `(a . b)`. `(mcd 48 18)` es `6`.
- **D.** Explicar por qué `largo`, `negados` y `en-mayusculas` son recursiones estructurales
  disfrazadas de generativas, y `mcd` no.

<small>Fuentes: HtDP2e-ej-437.</small>
:::

[Solución del ejercicio 5-8-13](./soluciones-5-8.md#ejercicio-5-8-13)

::: ejercicio 5-8-14 Curvas por reescritura
**(2)** Un **sistema de reescritura** cambia cada símbolo de una lista por la lista que le asignan
sus reglas, todos a la vez, y repite. Las reglas son una tabla de la sección 3.9: `'((a . (a b))
(b . (a)))` cambia cada `a` por `a b` y cada `b` por `a`; un símbolo sin regla queda como está.
Repetida varias veces, una regla corta da listas largas, y si los símbolos son pasos de una
tortuga que dibuja, las listas son curvas fractales. Aquí no se dibuja nada: se calculan los pasos.
La tortuga entiende `avanzar` (traza un segmento), `izquierda` y `derecha` (gira un ángulo fijo,
que depende de la curva), `guardar` (recuerda dónde está y hacia dónde mira) y `volver` (regresa a
lo último que guardó). El bloque trae `mapeo-aplanado` (ejemplo 5-2-combinaciones), `valor-de`
(sección 3.9) y `repetida` (ejemplo 5-8-version-repetida).

- **A.** Escribir `reescrita`, que recibe las reglas y una lista, y devuelve la lista reescrita una
  vez, con `mapeo-aplanado` y `valor-de`: `(reescrita '((a . (a b)) (b . (a))) '(a b a))` es
  `(a b a a b)`. La fuente la llama `expand`, una orden; aquí se nombra por el valor.
- **B.** Escribir `reescrita-n-veces`, que recibe las reglas, un natural `n` y una lista, con
  `repetida`. ¿Qué largos tienen las listas que salen de `(a)` con las reglas de A?
- **C.** La **curva del dragón** (giros de 90 grados) tiene dos clases de segmento, `x` e `y`, y sus
  reglas están en el bloque: `x` se cambia por `x derecha y`, e `y` por `x izquierda y`. Escribir
  `curva-del-dragon`, que da los pasos de orden `n`: `(x)` reescrita `n` veces y, al final, `x` e `y`
  cambiados por `avanzar` (con una reescritura más). `(curva-del-dragon 2)` es `(avanzar derecha
  avanzar derecha avanzar izquierda avanzar)`.
- **D.** Los giros del dragón también salen de plegar una tira de papel por la mitad, siempre hacia
  el mismo lado, y desplegarla en ángulos rectos. Escribir `giros-del-dragon`, sin reescribir: los
  de orden 0 son ninguno, y los de orden `n` son los de orden `n − 1`, `derecha`, y los de orden
  `n − 1` al revés y con cada giro cambiado por el otro. `(giros-del-dragon 2)` es `(derecha derecha
  izquierda)`: los mismos giros que la curva de C.
- **E.** El **copo de Koch** (giros de 60 grados) parte del triángulo `(avanzar derecha derecha
  avanzar derecha derecha avanzar)` y cambia cada `avanzar` por `avanzar izquierda avanzar derecha
  derecha avanzar izquierda avanzar`. Escribir sus reglas y `copo-de-koch`, el copo de orden `n`.
- **F.** Un **árbol** parte de `(rama)`, y cada `rama` se cambia por `avanzar guardar izquierda
  rama volver guardar derecha rama volver`: un tronco y dos ramas. Escribir sus reglas y
  `arbol-fractal`, el árbol de orden `n`, con cada `rama` cambiada al final por `avanzar`.

<small>Fuentes: PY-fa19-lab11.expand, CS2500-S23-Lab10-6, C211-24-ps11b.</small>
:::

[Solución del ejercicio 5-8-14](./soluciones-5-8.md#ejercicio-5-8-14)

::: ejercicio 5-8-15 Terreno por desplazamiento del punto medio
**(2)** Un perfil de montañas se puede inventar así: se parte de un segmento con dos alturas, y se
lo corta por la mitad; la altura del punto medio es el promedio de las dos, más un desplazamiento
al azar. Cada mitad se corta de la misma manera, con desplazamientos cada vez más chicos. Después
de $n$ niveles hay $2^n + 1$ alturas, y el dibujo parece un terreno.

Aquí las alturas son enteras: la del punto medio es `(quotient (+ a b) 2)` más un desplazamiento
entre `-rango` y `rango`, y en el nivel siguiente el rango es `(quotient rango 2)`. El
desplazamiento lo decide una **función** que recibe una semilla y el rango, y devuelve el par
`(desplazamiento . semilla-siguiente)`, como `aleatorio` de la sección 1.9.

- **A.** Escribir `desplazamiento-al-azar`, con `(aleatorio semilla (+ (* 2 rango) 1))`, que da un
  entero `k` de 0 a `2·rango`: el desplazamiento es `k - rango`.
- **B.** Escribir `terreno-y-semilla`, que recibe la función de desplazamiento, las alturas `a` y
  `b`, el rango, la cantidad de niveles y una semilla, y devuelve el par `(alturas . semilla)`. Con 0
  niveles, las alturas son `(a b)`. Si no, primero se desplaza el punto medio, después se arma la
  mitad izquierda y por último la derecha, y cada paso usa la semilla que dejó el anterior. Sin
  desplazamiento, `(terreno-y-semilla (lambda (s r) (cons 0 s)) 0 8 4 2 1)` es `((0 2 4 6 8) . 1)`.
- **C.** Escribir `terreno`, que da solo las alturas, con `desplazamiento-al-azar`:
  `(terreno 0 0 8 2 7)` es `(0 -1 -5 -6 0)`.

<small>Fuentes: C211-24-lab12b.</small>
:::

[Solución del ejercicio 5-8-15](./soluciones-5-8.md#ejercicio-5-8-15)

::: ejercicio 5-8-16 zipWith, máximo según y concatenar
**(2)** Cinco funciones que traen las bibliotecas de los lenguajes funcionales, escritas con
recursión explícita: sin `map`, sin `append` y sin plegados. El bloque trae `concatenada`, la de la
sección 3.3.

- **A.** `mapeo-2`, el *zipWith* de Haskell: recibe una función f de dos argumentos y dos listas, y
  devuelve la lista de los valores de f en los elementos de la misma posición, hasta que la más corta
  se acaba: `(mapeo-2 + '(1 2 3) '(10 20))` es `(11 22)`. El ejercicio 5-1-11 la pedía para listas
  del mismo largo.
- **B.** `filtrar`, la de la sección 5.4: los elementos de una lista que cumplen un predicado, en su
  orden.
- **C.** `maximo-segun`: el elemento de una lista no vacía para el que f da el mayor valor, y si hay
  empate, el primero: `(maximo-segun abs '(3 -8 5))` es `-8`. El ejercicio 5-6-12 la escribió con un
  plegado.
- **D.** `aplanada-un-nivel`, el *concat* de Haskell: la concatenación de todas las listas de una
  lista, en orden, como en el ejercicio 3-3-01: `(aplanada-un-nivel '((a) () (b c)))` es `(a b c)`.
- **E.** `intercalada`: recibe un separador s y una lista, y devuelve los elementos de la lista con s
  entre cada uno y el siguiente: `(intercalada 0 '(1 2 3))` es `(1 0 2 0 3)`. Con una cadena pasada a
  lista de caracteres, `(list->string (intercalada #\- (string->list "UTN")))` es `"U-T-N"`.

La guía de recursividad de la cátedra en Mumuki las llama `aparearCon`, `filtrar`, `maximoSegun`,
`aplanar` e `intercalar`.

<small>Fuentes: MK-R-extra.</small>
:::

[Solución del ejercicio 5-8-16](./soluciones-5-8.md#ejercicio-5-8-16)

::: ejercicio 5-8-17 Árbol de expansión mínima
**(2)** Una cooperativa quiere unir seis pueblos con fibra óptica. El grafo con pesos `red`, en el
bloque, dice qué tramos se pueden tender y cuántos kilómetros tiene cada uno; tiene la forma del
ejercicio 4-7-09, `(nodo (vecino . peso) …)`, y es no dirigido: cada tramo aparece en las filas de
sus dos extremos. Un **árbol de expansión mínima** es un conjunto de tramos que une todos los pueblos
sin formar ciclos y con la menor suma de kilómetros.

El **algoritmo de Prim** lo construye desde un pueblo de inicio: el árbol empieza con ese pueblo
solo y, en cada paso, se le agrega la arista más liviana de las que **salen** del árbol (un extremo
ya está unido y el otro todavía no). Termina cuando ninguna sale.

Una arista es la lista `(desde hasta peso)`. El bloque trae sus selectores, `aristas` (todas las
aristas del grafo, fila por fila), `filtrar` y `argumento-minimo`, del ejercicio 5-2-08.

- **A.** Escribir `sale-del-arbol?`, que recibe una arista y la lista de nodos ya unidos, y dice si
  su `desde` está entre ellos y su `hasta` no.
- **B.** Escribir `arbol-de-expansion-minima`, que recibe el grafo y el nodo de inicio, y devuelve
  las aristas del árbol, cada una escrita desde el extremo que ya estaba en el árbol. En cada paso,
  las aristas que salen se obtienen con `filtrar` aplicado a `(aristas g)`, y la más liviana, con
  `argumento-minimo`. Si varias tienen el menor peso, se elige la primera de ellas en el orden de
  `(aristas g)`, que es lo que hace `argumento-minimo`. Si el grafo no es conexo, el árbol une solo
  los nodos que se alcanzan desde el inicio.
- **C.** Escribir `peso-del-arbol`, la suma de los pesos de una lista de aristas.

`(arbol-de-expansion-minima red 'santa-fe)` tiene cinco aristas; la primera que se agrega es
`(santa-fe parana 30)`.

<small>Fuentes: L99-P84 (problema 84 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito: los
datos van en el código).</small>
:::

[Solución del ejercicio 5-8-17](./soluciones-5-8.md#ejercicio-5-8-17)

::: ejercicio 5-8-26 Buscar el primero que cumple y aplicarle una función
**(2)** Un funcional de búsqueda junta tres preguntas en una: qué se busca (un predicado `p`), qué se
hace con lo hallado (una función `f`) y qué se responde si no se halla nada (un valor por omisión).

- **A.** Escribir `aplicada-al-primero`, que recibe `p`, `f`, `por-omision` y una lista `l`, y
  devuelve `f` aplicada al primer elemento de `l` que cumple `p`, o `por-omision` si ninguno cumple.
  Con recursión, y sin mirar los elementos que siguen al que cumple:
  `(aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 4 6))` es `40`.
- **B.** Con `aplicada-al-primero`, en una línea cada una, escribir `interno-de`, el número de
  interno de una persona en una agenda de pares `(nombre . interno)`, o el símbolo `sin-interno` si
  no está; y `cuadrado-del-primer-par`, el cuadrado del primer número par de una lista, o 0 si no
  hay ninguno.
- **C.** En la fuente, el valor por omisión llega como una función sin argumentos, que se llama solo
  si ninguno cumple. Escribir `aplicada-al-primero-con-respaldo`, igual que A pero con un
  `respaldo` de firma `(-> b)` en lugar de `por-omision`.

En la fuente, la función se llama `search`, una orden; aquí se nombra por lo que devuelve.

<small>Fuentes: RFSE-ej-search (el funcional de búsqueda de McCarthy, en versión pura y con datos
nuevos).</small>
:::

::: predecir 5-8-26 Por qué no alcanza con primero-que-cumple
**(2)** El bloque trae `primero-que-cumple`, del ejercicio 5-4-09, que devuelve `#f` si ninguno
cumple, y `aplicada-tras-buscar`, una versión de A hecha con ella. Predecir el valor de cada
expresión.
:::

[Solución del ejercicio 5-8-26](./soluciones-5-8.md#ejercicio-5-8-26)

## Dificultad (3)

::: ejercicio 5-8-18 Mientras
**(3)** John Backus propuso un funcional `while` parecido al ciclo de los lenguajes imperativos:
mientras un valor cumple una condición, se le aplica un paso. Aquí se llama `mientras`. El bloque
trae `condicional` e `identidad`, de la sección 5.7.

- **A.** Escribir `mientras`, que recibe un predicado `p`, una función `f` y un valor `x`: si `x` no
  cumple `p`, devuelve `x`, y si lo cumple, sigue con `(f x)`. La función que se aplica a `x` tiene
  que ser una construcción condicional. `(mientras (lambda (n) (< n 100)) (lambda (n) (* 3 n)) 2)`
  es 162.
- **B.** Con `mientras`, y sin que ninguna se llame a sí misma, escribir `mapeo`, `filtrar`,
  `plegar-izquierda` (`f` recibe lo acumulado y el elemento, como en la sección 5.6) e `iterados`,
  la del ejercicio 5-8-07. El valor que pasa de vuelta en vuelta es un estado:
  un par `(pendientes . hechos)`, o una lista si hacen falta más datos.
- **C.** MacLennan define también `rep`, que aplica una función tantas veces como elementos tiene
  una lista. Escribir `aplicada-por-cada`, que recibe `f`, un valor `x` y una lista `l`, y aplica `f`
  a `x` una vez por cada elemento de `l`, sin usar los elementos:
  `(aplicada-por-cada (lambda (n) (* 2 n)) 1 '(a b c))` es 8. Con ella, escribir `largo`, el de la
  sección 3.1.

<small>Fuentes: ML-6.145, ML-6.146, ML-6.147, ML-6.148.</small>
:::

::: predecir 5-8-18 Mientras
**D.** El bloque escribe `mientras` currificada, como una ecuación entre funciones, igual que el
`mapeo` del ejemplo [5-8-map-como-ecuacion](./seccion-5-8.md), pero **sin** la `lambda` que demora
la llamada: `mientras-sin-demora`. Las primeras filas despliegan la ecuación a mano. Predecir cada
valor.

**E.** Clasificar cada afirmación sobre reemplazar `mapeo`, `filtrar` y los plegados por
`mientras`: ¿es una ventaja o una desventaja?
:::

[Solución del ejercicio 5-8-18](./soluciones-5-8.md#ejercicio-5-8-18)

::: ejercicio 5-8-19 Separar con un colector
**(3)** Una función devuelve un solo valor. Para separar una lista en dos, los elementos iguales a
un átomo y los demás, se puede devolver una lista con las dos, o un par, y que quien llama lo
desarme. Hay otra manera: recibir una función de dos argumentos, el **colector**, y entregarle las
dos listas. Lo que el colector devuelva es el resultado, de modo que quien llama decide qué hacer con
las dos listas sin desarmar nada. Es el receptor del ejercicio 5-1-19, ahora en una recursión.

- **A.** Escribir `separada-con`, que recibe un átomo `a`, una lista `l` y un colector, recorre `l`
  **una sola vez** y le entrega al colector dos listas: los elementos distintos de `a` y los iguales
  a `a` (comparados con `equal?`), cada una en el orden de `l`. Sin `filtrar` ni dos recorridos: en
  la lista vacía, el colector recibe dos listas vacías; para una lista no vacía, se separa el resto
  con un colector **nuevo**, que agrega el primero en la lista que le toca y le pasa las dos al
  colector de antes.

  ```scheme sin-ejecutar
  (separada-con 'mate '(pan mate queso mate) list)
  ⇒ ((pan queso) (mate mate))
  (separada-con 'mate '(pan mate queso mate) (lambda (distintos iguales) (length distintos)))
  ⇒ 2
  ```

- **B.** Con `separada-con` y un colector para cada una, sin otra recursión, escribir `separadas`
  (la lista de las dos listas), `sin-todos` (la lista sin ninguna aparición de `a`), `apariciones`
  (cuántas veces aparece `a`) y `todos-iguales-a?` (si todo elemento de la lista es igual a `a`).

<small>Fuentes: TLS-multirember-co, TLS-mandamiento-10.</small>
:::

::: predecir 5-8-19 Los colectores de una separación
**(3)** Al separar `(pan mate queso mate)` con `a` igual a `mate` y el colector `list`,
`separada-con` arma cuatro colectores, uno por elemento, cada uno sobre el anterior. El bloque los
escribe con nombre, en el orden en que se arman. Predecir el valor de cada expresión. Si una da
error, la respuesta es `error`; si su valor es un procedimiento, `procedimiento`.

<small>Fuentes: TLS-multirember-co.</small>
:::

[Solución del ejercicio 5-8-19](./soluciones-5-8.md#ejercicio-5-8-19)

::: ejercicio 5-8-20 Visitantes
**(3)** En el ejercicio 5-3-21, un visitante recibía el resultado del resto ya calculado: solo podía
juntar hacia atrás, desde el final de la lista. Aquí el visitante decide si recorre el resto y con qué
dato. Es un par `(caso-base . caso-inductivo)` de dos funciones, que recorre una lista llevando un
**parámetro** p:

- el caso base recibe p y da el resultado para la lista vacía;
- el caso inductivo recibe el primero, el resto, p y `recorrido`, una función de una lista y un
  parámetro que recorre esa lista con el mismo visitante.

Por ejemplo, este visitante suma hacia adelante: p es la suma hecha, y el resto se recorre con la
suma nueva. Con p = 100, `(1 2 3)` da 106.

```scheme sin-ejecutar
(cons (lambda (p) p)
      (lambda (x resto p recorrido) (recorrido resto (+ p x))))
```

- **A.** Escribir `visitada`, que recibe un visitante v, una lista l y un parámetro p, y devuelve el
  resultado de recorrer l con v, empezando con p.
- **B.** Escribir dos visitantes que cuentan los elementos de una lista.
  `visitante-de-conteo-hacia-atras` cuenta el resto y le suma uno; no usa p.
  `visitante-de-conteo-hacia-adelante` lleva en p la cuenta hecha:
  `(visitada visitante-de-conteo-hacia-adelante '(a b c) 0)` es `3`.
- **C.** Escribir `visitante-del-ultimo`, cuyo recorrido da el último elemento, y, para la lista
  vacía, el parámetro con el que se empezó: `(visitada visitante-del-ultimo '(a b c) 'ninguno)` es
  `c`.
- **D.** Escribir `visitante-de-plegado-izquierdo`, que recibe una función f de dos argumentos y
  devuelve el visitante que pliega por la izquierda con f, desde el parámetro:
  `(visitada (visitante-de-plegado-izquierdo -) '(1 2 3) 10)` es `4`.
- **E.** Escribir `visitante-de-insercion`: con p un número y una lista de números ordenada de menor a
  mayor, da la lista con p insertado en su lugar. Con él, escribir `visitante-de-ordenamiento`, que
  ordena una lista de números por inserción, empezando con `'()` como parámetro:
  `(visitada visitante-de-ordenamiento '(3 1 2) '())` es `(1 2 3)`.

Después, clasificar el caso inductivo de varios visitantes según cómo recorren la lista.

<small>Fuentes: COMP210-S03-HW8-2, COMP210-S03-HW8-6.</small>
:::

::: predecir 5-8-20 Hacia atrás o hacia adelante
**(3)** Cada fila es el caso inductivo de un visitante. Recorre **hacia atrás** si usa lo que da
recorrer el resto; **hacia adelante**, si recorrer el resto es lo último que hace y no queda ninguna
cuenta pendiente; **sin recorrer el resto**, si nunca llama a `recorrido`. Elegir la opción de cada
una.
:::

[Solución del ejercicio 5-8-20](./soluciones-5-8.md#ejercicio-5-8-20)

::: ejercicio 5-8-21 Ackermann generalizado
**(3)** La suma repite el sucesor, el producto repite la suma, y la potencia repite el producto:
$a \cdot b$ es $a$ sumado $b$ veces a 0, y $a^b$ es $a$ multiplicado $b$ veces por 1. Siguiendo la
escalera, el nivel 4 repite la potencia: una torre de $b$ potencias de $a$. La función de Ackermann
del ejercicio 2-5-29 sube por esta escalera.

El bloque trae la forma general a medio escribir: `operacion-de-nivel` recibe un natural `k` y
devuelve la operación de dos naturales `a` y `b` de ese nivel. El nivel 0 da el sucesor de `b`, sin
usar `a`. Para `k ≥ 1`, con `b = 0` se usa `valor-en-cero`, y si no, el nivel `k` aplica el nivel
`k − 1` a `a` y al resultado del nivel `k` con `b − 1`.

- **A.** Completar los huecos `...` de `valor-en-cero` y de `operacion-de-nivel`:
  `((operacion-de-nivel 3) 2 5)` es 32, y `((operacion-de-nivel 4) 2 3)`, $2^{2^2} = 16$.
- **B.** Definir `suma`, `producto`, `potencia` y `torre` como niveles, sin `lambda`.
- **C.** Escribir `diagonal`, que aplica el nivel `n` a `n` y `n`: `(diagonal 2)` es $2 \cdot 2 = 4$.

Los niveles altos crecen muy rápido, y estas operaciones cuentan de a uno: Verificar usa números
chicos.

<small>Fuentes: C311-a2-13.</small>
:::

[Solución del ejercicio 5-8-21](./soluciones-5-8.md#ejercicio-5-8-21)

::: ejercicio 5-8-22 Programación por ejemplos
**(3)** En algunos sistemas, en lugar de escribir el algoritmo, se da un ejemplo de lo que tiene
que hacer, y el sistema arma la función. Aquí el ejemplo es un **patrón** de posiciones:
`((1 2) (3 4) etc)` dice «el primero y el segundo juntos, el tercero y el cuarto juntos, y así
sigue», y de él sale la función que agrupa de a pares cualquier lista. La fuente escribe `...` en
lugar de `etc`; aquí `...` ya marca lo que falta completar en un bloque.

Una **plantilla** es una lista de posiciones (naturales desde 1) y de plantillas: `(3 (1 2))` pide
el tercer elemento y después la lista del primero y el segundo. Un **patrón** es una plantilla, o
dos copias de una misma plantilla, la **unidad**, seguidas del símbolo `etc`, la segunda con todas
sus posiciones corridas en un mismo `d > 0`: en `((1 2) (3 4) etc)` la unidad es `((1 2))` y `d` es
2; en `(2 1 4 3 etc)`, la unidad es `(2 1)` y `d` también es 2. El bloque trae `mapeo-aplanado`,
`primeros` (ejercicio 3-2-08) y `posiciones`, las posiciones de una plantilla, en orden.

- **A.** Escribir `plantilla-llenada`, que recibe una plantilla y una lista `l`, y cambia cada
  posición por el elemento de `l` que está en ella: `(plantilla-llenada '(3 (1 2)) '(a b c))` es
  `(c (a b))`.
- **B.** Escribir `corrida`, la plantilla con cada posición aumentada en `d`: `(corrida '(3 (1 2))
  10)` es `(13 (11 12))`.
- **C.** Escribir `reagrupacion`, que recibe un patrón y devuelve la función que reagrupa una
  lista como él. Sin `etc`, la función llena la plantilla. Con `etc`, llena la unidad, después la
  unidad corrida en `d`, en `2d`, y así mientras alcancen los elementos de la lista, y junta todo en
  una sola lista; lo que no completa una unidad se descarta:

  ```scheme sin-ejecutar
  ((reagrupacion '((1 2) (3 4) etc)) '(el sol de mayo brilla))  ⇒ ((el sol) (de mayo))
  ((reagrupacion '((1 2) (2 3) etc)) '(a b c d))               ⇒ ((a b) (b c) (c d))
  ((reagrupacion '(1 3 etc)) '(a b c d e))                     ⇒ (a c e)
  ```

  La fuente la llama `regroup`, una orden; aquí se nombra por el valor.
- **D.** Definir con `reagrupacion`, sin parámetros, `en-pares` y `pares-intercambiados`:
  `(pares-intercambiados '(1 2 3 4 5))` es `(2 1 4 3)`.

<small>Fuentes: 61A-H5.X2.</small>
:::

[Solución del ejercicio 5-8-22](./soluciones-5-8.md#ejercicio-5-8-22)

::: ejercicio 5-8-23 Rachas de lluvia
**(3)** Una estación meteorológica anota los milímetros de lluvia de cada día de un mes, en orden;
un 0 es un día sin lluvia. Una **racha** es un tramo de días seguidos en los que llovió. El bloque
trae los datos de abril, `lluvias-de-abril`, y también `plegar-derecha` y `filtrar`.

- **A.** Escribir `rachas-de-lluvia`, que recibe la lista de un mes y devuelve sus rachas, cada una
  como la lista de sus milímetros, en el orden del mes: `(rachas-de-lluvia '(0 3 4 0 0 9))` es
  `((3 4) (9))`. Agrupar los días con un solo `plegar-derecha`, y quitar después lo que sobre con
  `filtrar`.
- **B.** Escribir `racha-mas-larga`, la cantidad de días de la racha más larga, o 0 si en todo el mes
  no llovió, a partir de las rachas de A.
- **C.** Escribir `milimetros-por-racha`, la lista de los milímetros que cayeron en cada racha.

La fuente es un ejercicio de Haskell (`rachasLluvia` y `mayorRachaDeLluvias`), que sugiere
`takeWhile` y `dropWhile`; aquí se pide un plegado.

<small>Fuentes: FRBA-G4-OSL18 (de Haskell a Scheme, con datos nuevos).</small>
:::

[Solución del ejercicio 5-8-23](./soluciones-5-8.md#ejercicio-5-8-23)

::: ejercicio 5-8-24 Qué lista gana
**(3)** Dos listas se enfrentan posición por posición: el primer elemento de una contra el primero de
la otra, el segundo contra el segundo, y así. Una función `f` da un número por cada elemento, y en
cada posición gana el elemento con el mayor `(f x)`; si los dos dan lo mismo, hay empate. Si las
listas tienen distinto largo, se comparan solo las posiciones de la más corta. El bloque trae
`filtrar`, `primeros`, de la sección 3.3, y `le-gana?`, que dice quién gana en piedra, papel o
tijera.

- **A.** Escribir `resultados-por-posicion`, que recibe `f` y las dos listas, y devuelve, por cada
  posición, el símbolo `primera`, `segunda` o `empate`, con `map` de dos listas:
  `(resultados-por-posicion abs '(4 -9 2) '(-5 3 2 8))` es `(segunda primera empate)`.
- **B.** Escribir `lista-ganadora`, que devuelve la lista que gana más posiciones, con `filtrar` y
  `length`. Si las dos ganan las mismas, devuelve la primera: con los datos de A, `(4 -9 2)`.
- **C.** Escribir `lista-ganadora-segun`, igual que B pero con un predicado de dos argumentos en
  lugar de `f`: `(gana? a b)` dice si `a` le gana a `b`. Con `le-gana?`, ¿qué lista gana entre
  `(piedra papel tijera)` y `(tijera tijera piedra)`?

En A, antes de usar `map` hay que recortar las dos listas al largo de la más corta, con `primeros`.
Explicar por qué.

<small>Fuentes: FRBA08-G4-1.4 (de Haskell a Scheme, con datos nuevos).</small>
:::

[Solución del ejercicio 5-8-24](./soluciones-5-8.md#ejercicio-5-8-24)

::: ejercicio 5-8-25 Un único ordenar por criterio
**(3)** Un equipo de trabajo guarda, de cada integrante, el nombre, la edad, el año de ingreso y la
lista de sus virtudes, en el registro `(integrante nombre edad ingreso virtudes)` de la sección 4.1.
Se quiere ordenar el plantel de varias maneras con **un solo** procedimiento de ordenamiento, que
reciba el criterio como argumento: `ordenada-por-mezcla-segun`, del ejemplo
5-3-ordenar-con-comparador, que el bloque trae junto con el registro, un plantel de ejemplo y
`voltear`, del ejercicio 5-3-04. Como ese ordenamiento es estable, los empatados quedan en el orden
en que venían.

- **A.** Escribir `criterio-por`, que recibe una clave (una función que da lo que se compara de cada
  elemento) y un orden estricto `menor?` entre claves, y devuelve el comparador entre elementos que
  los compara por su clave. Completar también su firma.
- **B.** Escribir `plantel-por-ingreso`, `plantel-por-edad` y `plantel-por-virtudes`: el plantel
  ordenado por año de ingreso, por edad y por cantidad de virtudes, en ese caso **de la mayor a la
  menor**. Cada una, en una línea, con `ordenada-por-mezcla-segun` y `criterio-por`; la última, con
  `voltear`.
- **C.** Escribir `plantel-por-ingreso-y-edad`: por año de ingreso y, entre los que entraron el mismo
  año, por edad. Sin escribir un comparador nuevo: con dos ordenamientos.

<small>Fuentes: FRBA08-G4-1.7 (de Haskell a Scheme, con datos nuevos).</small>
:::

::: predecir 5-8-25 Las firmas
**(3)** La fuente pide también el tipo de la función que ordena. Escribir, como una lista citada,
la firma de `criterio-por` y la de `ordenada-por-mezcla-segun`, con la
[notación de las firmas](../../notacion.md#firmas): la de `voltear`, por ejemplo, es
`'((a b -> c) -> (b a -> c))`.
:::

[Solución del ejercicio 5-8-25](./soluciones-5-8.md#ejercicio-5-8-25)
