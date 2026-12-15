---
search: false
---

# Soluciones de la sección 6.8

Soluciones de los ejercicios de la sección «[6.8 Prueba por inducción](./seccion-6-8.md)» del
[capítulo 6](./index.md): los ★ del texto y los de su [práctica](./practica-6-8.md), en el orden de la
práctica. Cada una escribe la demostración entera, con una justificación por renglón, y después
muestra las tablas con sus respuestas.

## Ejercicio 6-8-01 — La longitud de una concatenación {#ejercicio-6-8-01}

**Casos concretos.** Con los testigos, `(cons x r)` es `(mate te cafe)` y `b` tiene cuatro
elementos. `(concatenada (cons x r) b)` es `(mate te cafe leche miel jugo agua)`, de largo 7, y
`(+ (largo (cons x r)) (largo b))` es $3 + 4 = 7$. Con la vacía en lugar de `(cons x r)`, la
concatenación es `b` misma, de largo 4, y el otro lado es $0 + 4$. Los dos lados coinciden; falta
ver que coinciden siempre.

**Sobre qué lista.** `concatenada` recorre su primera lista y deja la segunda entera: sus dos
ecuaciones dicen qué vale `(concatenada '() b)` y qué vale `(concatenada (cons x r) b)`, con `b`
cualquiera. Por eso la inducción va sobre `a`, y `b` queda fija durante toda la demostración. La
propiedad que se demuestra para cada lista `a` es: para toda lista `b`,
`(largo (concatenada a b))` es igual a `(+ (largo a) (largo b))`.

**Caso base**, `a` igual a `'()`:

```scheme sin-ejecutar
(largo (concatenada '() b))
= (largo b)                      ; definición de concatenada
= (+ 0 (largo b))                ; aritmética
= (+ (largo '()) (largo b))      ; definición de largo, de derecha a izquierda
```

**Paso inductivo**, `a` igual a `(cons x r)`. La hipótesis inductiva es la propiedad para el resto:
`(largo (concatenada r b))` es igual a `(+ (largo r) (largo b))`.

```scheme sin-ejecutar
(largo (concatenada (cons x r) b))
= (largo (cons x (concatenada r b)))     ; definición de concatenada
= (+ 1 (largo (concatenada r b)))        ; definición de largo
= (+ 1 (+ (largo r) (largo b)))          ; hipótesis inductiva
= (+ (+ 1 (largo r)) (largo b))          ; aritmética
= (+ (largo (cons x r)) (largo b))       ; definición de largo, de derecha a izquierda
```

**Conclusión.** Por inducción sobre `a`, la propiedad vale para toda lista `a` y toda lista `b`.

**Una versión que se traba.** Con la inducción sobre `b`, el caso base ya pide algo que no está en
ninguna definición, `(concatenada a '())`, y el paso pide `(concatenada a (cons y s))`: ninguna
ecuación de `concatenada` habla de la forma de su segunda lista, y la demostración no tiene por
dónde seguir. La variable de la inducción es la que recorre la función.

::: solucion 6-8-01
:::

**Dónde quedan los elementos.** La segunda parte de la fuente pregunta en qué posición queda cada
elemento. Los de `a` quedan en las mismas posiciones, de 0 a `(largo a)` menos 1, y el de la
posición $j$ de `b` queda en la posición `(+ (largo a) j)`. Se demuestra también por inducción sobre
`a`, con las dos ecuaciones de `list-ref`: `(list-ref (cons x r) 0)` es `x`, y
`(list-ref (cons x r) k)`, con $k$ mayor que 0, es `(list-ref r (- k 1))`. En el paso, la posición
`(+ (largo (cons x r)) j)` de `(cons x (concatenada r b))` es la posición `(+ (largo r) j)` de
`(concatenada r b)`, que por la hipótesis es la posición $j$ de `b`.

**Lo que Verificar no ve.** Las filas `escribir` comparan el valor sobre los testigos: `7` escrito
a mano pasa igual que la expresión pedida. La tabla de pasos comprueba que se sabe justificar cada
renglón, no que se sabría escribir la demostración entera: conviene escribirla en papel y
compararla con la de arriba.

**Referencias.** `largo` es de la sección 3.1, y `concatenada`, de la 3.3. El recuadro Haskell de la
sección escribe el mismo paso con las ecuaciones de `length` y `++`. La lista vacía como neutro, la
asociatividad y la cantidad de `cons` de `concatenada` son el ejercicio 6-8-09. Con las listas
codificadas de la sección 6.6 la demostración es la misma, renglón por renglón, porque solo usa las
ecuaciones de las funciones.

## Ejercicio 6-8-02 — La suma de las potencias de 2 {#ejercicio-6-8-02}

**Casos concretos.** `(suma-de-potencias-de-2 3)` es $1 + 2 + 4 + 8 = 15$, y $2^4 - 1$ también es
15. Con $n = 0$, la suma es 1, y $2^1 - 1$ es 1. La fórmula dice que la suma de las potencias de 2
hasta $2^n$ es una menos que la potencia siguiente: en binario, $1111$ es $10000$ menos 1.

**La demostración**, por inducción sobre $n$, porque la función baja de a uno sobre $n$.

**Caso base**, $n = 0$:

$$
\begin{aligned}
\texttt{(suma-de-potencias-de-2 0)} &= 1 && \text{definición de suma-de-potencias-de-2} \\
&= 2^{0+1} - 1 && \text{aritmética}
\end{aligned}
$$

**Paso inductivo.** Sea $n$ mayor que 0, con la hipótesis inductiva para $n - 1$:
`(suma-de-potencias-de-2 (- n 1))` vale $2^n - 1$.

$$
\begin{aligned}
\texttt{(suma-de-potencias-de-2 n)}
&= \texttt{(+ (suma-de-potencias-de-2 (- n 1)) (expt 2 n))} && \text{definición, porque } n \neq 0 \\
&= (2^n - 1) + 2^n && \text{hipótesis inductiva} \\
&= 2 \cdot 2^n - 1 && \text{aritmética} \\
&= 2^{n+1} - 1 && \text{aritmética}
\end{aligned}
$$

**Conclusión.** Por inducción, `(suma-de-potencias-de-2 n)` vale $2^{n+1} - 1$ para todo natural
$n$.

**Las dos trampas.** La fila `(+ (- (expt 2 n) 1) (expt 2 n)) = (- (expt 2 (* 2 n)) 1)` confunde
sumar dos veces una potencia con elevarla al doble: $2^n + 2^n = 2^{n+1}$, no $2^{2n}$. La fila que
iguala `(suma-de-potencias-de-2 n)` con la fórmula en un solo paso usa lo que se quiere demostrar:
la hipótesis inductiva habla de $n - 1$, y para $n$ todavía no se sabe nada. Una demostración que
usa su conclusión no demuestra nada.

::: solucion 6-8-02
:::

**Inducción ordinaria y completa.** Esta demostración usa la hipótesis solo para $n - 1$: es la
inducción ordinaria. *Types and Programming Languages*, de Benjamin Pierce, presenta también la
inducción completa, con la hipótesis para todos los menores, y la lexicográfica, sobre pares de
naturales; la sección nombra la completa, que hace falta cuando una función no baja de a uno.

**Lo que Verificar no ve.** Las filas `escribir` comparan el valor con $n = 5$: `31` escrito a mano
pasa como `(- (expt 2 n) 1)`. La fila final comprueba ciento un casos y responde `#t`; la
demostración es la que dice que vale para todos.

**Referencias.** La generalización a cualquier base $x$, $(x^{n+1} - 1)/(x - 1)$, es el ejercicio
6-8-15. La misma idea de «una menos que la potencia siguiente» cuenta los nodos de un árbol binario
completo, en el ejercicio 6-8-21.

## Ejercicio 6-8-03 — Contar lo que se construye {#ejercicio-6-8-03}

**Casos concretos.** Con `x` igual a `eco`, `(copias x 3)` es `(eco eco eco)`, de largo 3, y
`(copias-de-a-dos x 3)` es una lista de seis ecos, la misma que `(copias x 6)`. Las dos funciones
siguen la plantilla de los naturales: un caso para 0 y otro que usa $n - 1$. Por eso la inducción
va sobre `n`, y `x` queda fijo: no cambia en ninguna llamada.

**A. El largo de las copias.** La propiedad es: para todo natural $n$, `(largo (copias x n))` es
$n$.

- **Caso base,** $n = 0$:

  ```scheme sin-ejecutar
  (largo (copias x 0))
  = (largo '())                 ; definición de copias
  = 0                           ; definición de largo
  ```

- **Paso inductivo.** Sea $n$ mayor que 0, con la hipótesis inductiva
  `(largo (copias x (- n 1)))` $= n - 1$:

  ```scheme sin-ejecutar
  (largo (copias x n))
  = (largo (cons x (copias x (- n 1))))   ; definición de copias, porque n no es 0
  = (+ 1 (largo (copias x (- n 1))))      ; definición de largo
  = (+ 1 (- n 1))                         ; hipótesis inductiva
  = n                                     ; aritmética
  ```

- **Conclusión.** Por el principio de inducción, vale para todo natural $n$.

Es la demostración de «`largo` cuenta los elementos» de la sección, con una función que arma la
lista en lugar de escribirla con `list`.

**B. Dos copias por vuelta.** Probar solo que el largo es $2n$ dejaría afuera la mitad de lo que
promete la función: que todos los elementos son `x`. Comparar con `(copias x (* 2 n))` dice las
dos cosas a la vez, y A ya dice cuál es su largo.

- **Caso base,** $n = 0$: `(copias-de-a-dos x 0)` es `'()` por su definición, que es
  `(copias x 0)` por la de `copias`, y 0 es $2 \cdot 0$.
- **Paso inductivo.** Con la hipótesis `(copias-de-a-dos x (- n 1))` $=$
  `(copias x (* 2 (- n 1)))`:

  ```scheme sin-ejecutar
  (copias-de-a-dos x n)
  = (cons x (cons x (copias-de-a-dos x (- n 1))))   ; definición de copias-de-a-dos
  = (cons x (cons x (copias x (* 2 (- n 1)))))      ; hipótesis inductiva
  = (cons x (cons x (copias x (- (* 2 n) 2))))      ; aritmética
  = (cons x (copias x (- (* 2 n) 1)))               ; definición de copias, al revés: 2n − 1 no es 0
  = (copias x (* 2 n))                              ; definición de copias, al revés: 2n no es 0
  ```

Los dos últimos renglones usan la definición de `copias` de derecha a izquierda, y cada uno
necesita que el número no sea 0: $2n - 1$ y $2n$ son mayores que 0 porque $n$ es por lo menos 1.

**La versión que se traba.** Si se intenta el paso de B con la hipótesis de A, el largo, queda
`(+ 2 (largo (copias-de-a-dos x (- n 1))))`: se demuestra que el largo es $2n$, pero no qué hay
adentro. Para hablar de los elementos, el enunciado tiene que nombrarlos.

**C. Por qué se llega a la vacía.** Una lista finita se arma desde `'()` con tantos `cons` como su
largo, y cada `cdr` saca uno. Escrito como inducción sobre la lista: `'()` llega en 0 `cdr`; si `r`
llega a `'()` en $k$ `cdr`, `(cons x r)` llega en $k + 1$, porque el primer `cdr` da `r`. Lo que no
se arma así no tiene la garantía: un flujo infinito de la sección 6.3, un par impropio, que termina
en otra cosa, o una lista circular, que la Parte I no puede armar porque haría falta mutar un par.

::: solucion 6-8-03
:::

**Para qué argumentos vale.** Las dos propiedades hablan de naturales. Con $n = -1$, `copias` no
termina, como mostró el ejemplo 3-6-repetida, y la demostración no dice nada: $-1$ no se alcanza
desde 0 sumando 1. La frase «la propiedad de C vale para toda lista» habla de las listas
finitas: es lo único que el curso llama lista.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: la primera
también la pasa `(largo (copias x n))`, que no es el renglón del paso, y la segunda,
`(copias-de-a-dos x (- n 1))`, que es el lado izquierdo de la hipótesis y no el derecho. Las tablas
de pasos comprueban que se reconoce cada justificación, pero no que se sepa escribir la
demostración entera; esa es la de arriba.

**Referencias.** `copias` es la del ★ 3-5-03 y el ejemplo 3-6-repetida; `largo`, la de la sección
3.1. La demostración de A es la del ejemplo 6-8-listas, «`largo` cuenta los elementos», y la de C,
la del principio de inducción sobre listas de la sección. En *Concrete Abstractions* las funciones
arman sietes y diecisietes; aquí, ecos.

## Ejercicio 6-8-04 — Funciones que repiten un paso {#ejercicio-6-8-04}

**Casos concretos.** `(doble-por-sumas 3)` es $2 + 2 + 2 + 0 = 6$. `(cuadrado-iterado-de-2 3)` eleva
2 al cuadrado tres veces: 4, 16, 256, y $256 = 2^8 = 2^{2^3}$. `(producto-por-sumas 5 3)` suma 5 tres
veces: 15. Las tres funciones siguen la plantilla de los naturales, y la inducción va sobre el
argumento que baja: $n$ en las dos primeras, $b$ en la tercera, con $a$ fijo.

**A. El doble.** Caso base: `(doble-por-sumas 0)` es 0, que es $2 \cdot 0$. Paso, con la hipótesis
`(doble-por-sumas (- n 1))` $= 2(n-1)$:

```scheme sin-ejecutar
(doble-por-sumas n)
= (+ 2 (doble-por-sumas (- n 1)))   ; definición de doble-por-sumas, porque n no es 0
= (+ 2 (* 2 (- n 1)))               ; hipótesis inductiva
= (* 2 n)                           ; aritmética
```

**B. El cuadrado iterado.** Caso base: `(cuadrado-iterado-de-2 0)` es 2, que es $2^1 = 2^{2^0}$. Paso,
con la hipótesis de que `(cuadrado-iterado-de-2 (- n 1))` vale $2^{2^{n-1}}$:

$$
\begin{aligned}
\texttt{(cuadrado-iterado-de-2 n)}
&= \texttt{(expt (cuadrado-iterado-de-2 (- n 1)) 2)} && \text{definición, porque } n \neq 0 \\
&= \left(2^{2^{n-1}}\right)^2 && \text{hipótesis inductiva} \\
&= 2^{2^{n-1} \cdot 2} && (2^p)^2 = 2^{2p} \\
&= 2^{2^n} && 2^{n-1} \cdot 2 = 2^n
\end{aligned}
$$

El paso falso de la tabla suma los exponentes en lugar de multiplicarlos: $(2^4)^2$ no es $2^{4+2}$.
Con los testigos se ve enseguida, 256 contra 64.

**C. La suma y el producto.** La demostración del producto necesita saber qué hace
`suma-por-sucesor`, y eso se demuestra primero, con la misma forma. Caso base: `(suma-por-sucesor a 0)`
es `a`, que es $a + 0$. Paso, con la hipótesis `(suma-por-sucesor a (- b 1))` $= a + (b-1)$:

```scheme sin-ejecutar
(suma-por-sucesor a b)
= (sucesor (suma-por-sucesor a (predecesor b)))   ; definición de suma-por-sucesor
= (sucesor (suma-por-sucesor a (- b 1)))          ; definición de predecesor
= (sucesor (+ a (- b 1)))                         ; hipótesis inductiva
= (+ (+ a (- b 1)) 1)                             ; definición de sucesor
= (+ a b)                                         ; aritmética
```

Con esa propiedad demostrada para todos los naturales, el producto. Caso base:
`(producto-por-sumas a 0)` es 0, que es $a \cdot 0$. Paso, con la hipótesis
`(producto-por-sumas a (- b 1))` $= a(b-1)$:

```scheme sin-ejecutar
(producto-por-sumas a b)
= (suma-por-sucesor a (producto-por-sumas a (predecesor b)))   ; definición de producto-por-sumas
= (suma-por-sucesor a (producto-por-sumas a (- b 1)))          ; definición de predecesor
= (suma-por-sucesor a (* a (- b 1)))                           ; hipótesis inductiva
= (+ a (* a (- b 1)))                                          ; propiedad ya probada: la suma
= (* a b)                                                      ; aritmética
```

La sección 2.6 había escrito una capa de este razonamiento: «si la llamada recursiva da bien el
producto de `a` y `b - 1`, sumarle `a` da el producto de `a` y `b`». Con el caso base y el lema de la
suma, esa capa es una demostración para todos los naturales.

::: solucion 6-8-04
:::

**La versión que se traba.** Sin el lema, el cuarto renglón del producto no tiene justificación:
la definición de `suma-por-sucesor` solo dice qué pasa si el segundo argumento baja en 1, y aquí
el segundo argumento es $a(b-1)$, un número cualquiera. Hace falta saber qué hace la función con
**todo** segundo argumento, y eso es una propiedad demostrada por su cuenta.

**Para qué argumentos vale.** Para naturales. Con $b$ negativo, `zero?` no se cumple nunca y las dos
funciones de 2.6 no terminan. `a` puede ser cualquier número: la inducción va sobre `b`, y las
cuentas con `a` son aritmética.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: la primera la
pasa también `(* 2 n)`, que es el resultado y no el renglón del paso. Las tablas no ven si se sabría
escribir el lema de la suma sin que lo pidan.

**Referencias.** `producto-por-sumas` y `suma-por-sucesor` son las del ejemplo 2-6-producto-por-sumas
(y del ejercicio 1-8-05); la sección 6.8 anuncia que este ejercicio completa su demostración. Que
`suma-por-sucesor` es conmutativa lo demuestra el ejercicio 6-8-35. En *Concrete Abstractions*, las
dos primeras funciones se llaman `f` y `foo`; aquí, por lo que devuelven.

## Ejercicio 6-8-05 — Conjuntos: el vacío y agregar {#ejercicio-6-8-05}

**Casos concretos.** Con `x` igual a `luna`, `y` igual a `nube` y `s` igual a `(sol luna)`,
`(agregado x s)` es `(sol luna)`: luna ya estaba. `(agregado y s)` es `(nube sol luna)`. Con
`r` igual a `(nube sol nube)`, `(conjunto-de-elementos r)` agrega desde el último: `(nube)`,
`(sol nube)`, y la segunda nube ya está; queda `(sol nube)`. Las preguntas de pertenencia dan lo
mismo en `r` que en su conjunto: nube y sol sí, luna no.

**A. El vacío.** `(pertenece? y '())` es `#f` por la primera cláusula de `pertenece?`, y
`conjunto-vacio` es `'()`. Que agregar nunca da el vacío se ve en los dos casos de `agregado`:

- Si `x` no pertenece a `s`, `(agregado x s)` es `(cons x s)`, y `null?` de un par es `#f`.
- Si `x` pertenece a `s`, `(agregado x s)` es `s`, y `s` no puede ser `'()`: nada pertenece a la
  vacía, por la primera parte. Entonces `(null? s)` es `#f`.

La primera parte se usa para demostrar la segunda: por eso va primero.

**B. Agregar y pertenecer.** Primero, lo que dice `pertenece?` de una lista que empieza con `x`:

```scheme sin-ejecutar
(pertenece? y (cons x s))
= (or (equal? x y) (pertenece? y s))   ; definición de pertenece?: #t si el car es y; si no, el resto
```

Si `x` no pertenece a `s`, `agregado` hace ese `cons`, y no hay más que demostrar. Si pertenece,
`(agregado x s)` es `s`, y hay que ver que `(pertenece? y s)` es igual a
`(or (equal? x y) (pertenece? y s))`:

- si `x` es igual a `y`, el lado derecho es `#t`, y el izquierdo también: `y` es `x`, que pertenece a
  `s`;
- si no, `(or #f p)` es `p`, y los dos lados son `(pertenece? y s)`.

**C. La conversión.** Por inducción sobre `l`. Caso base: `(conjunto-de-elementos '())` es
`conjunto-vacio`, y por A los dos lados son `#f`. Paso, con la hipótesis
`(pertenece? y (conjunto-de-elementos r))` $=$ `(pertenece? y r)`:

```scheme sin-ejecutar
(pertenece? y (conjunto-de-elementos (cons x r)))
= (pertenece? y (agregado x (conjunto-de-elementos r)))       ; definición de conjunto-de-elementos
= (or (equal? x y) (pertenece? y (conjunto-de-elementos r)))  ; B, con s = (conjunto-de-elementos r)
= (or (equal? x y) (pertenece? y r))                          ; hipótesis inductiva
= (pertenece? y (cons x r))                                   ; definición de pertenece?, al revés
```

**La versión que se traba.** Si se intenta C sin B, el segundo renglón no avanza: la hipótesis habla
de `(conjunto-de-elementos r)`, pero adentro de un `agregado`, y la definición de `agregado` obliga a
separar casos según si `x` ya está en `(conjunto-de-elementos r)`, algo que la hipótesis no dice.
B resuelve esos casos una sola vez, para todo conjunto, y C la usa como un paso. Es la manera de
dividir una demostración: un lema por cada función que aparece.

::: solucion 6-8-05
:::

**Ambigüedades.** B vale para todo conjunto `s`, y también para cualquier lista: la demostración no
usó que `s` no tenga repetidos. En cambio, lo que hace de `agregado` una operación de conjuntos es
que su resultado no tiene repetidos si `s` no los tiene, una propiedad que el ejercicio no pide. La
lista que da `conjunto-de-elementos` depende del orden de `l`: dos listas con los mismos elementos
dan el mismo conjunto, pero no siempre la misma lista. Por eso C compara pertenencias, no listas.

**Por qué MacLennan pide inducción en B.** En el prototipo del libro, agregar es poner adelante, sin
preguntar, y la pertenencia se define aparte; la sugerencia de inducir sobre el largo viene de ahí.
Con `agregado` de la sección 3.8 la recursión está toda en `pertenece?`, y alcanza con los casos.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: `(conjunto-de-elementos r)`
escrita así, sin calcular, también pasa la segunda. La tercera la pasa también
`(cons x (conjunto-de-elementos r))`, que con estos testigos da la misma lista, pero no es la
definición. Las tablas no ven si se sabría elegir el lema B sin que lo den.

**Referencias.** `agregado` y `pertenece?` son las del ejemplo 3-8-conjuntos; las dos leyes que allí
se comprueban en un caso («nada pertenece al vacío» y «x pertenece al conjunto que se le agregó»)
son A y un caso de B. `conjunto-de-elementos` es una conversión como `sin-repetidos` del ★ 3-8-01,
escrita con `agregado` (el `finset←seqn` de MacLennan); `conjunto-de-lista`, de la sección 5.7, es
otra cosa: un predicado. El ejercicio 6-8-26 demuestra el resto del prototipo de conjuntos.

## Ejercicio 6-8-06 — Componer es asociativo {#ejercicio-6-8-06}

**Casos concretos.** Con los testigos, `f` triplica, `g` suma 5, `h` cambia el signo, y `a` es 2.
`((componer f (componer g h)) 2)` aplica `h`, `g` y `f`, en ese orden: $-2$, 3, 9. El otro
agrupamiento hace las mismas tres cuentas en el mismo orden, y también da 9. En cambio,
`((componer f g) 2)` es 21 y `((componer g f) 2)` es 11: el orden de las funciones importa, el de
los paréntesis no.

**Qué es demostrar que dos funciones son iguales.** Una función no se compara con `equal?`: dos
`lambda` que calculan lo mismo no son el mismo objeto. Dos funciones son iguales si dan lo mismo con
**cada** argumento, y eso se demuestra con un argumento cualquiera `a`, del que no se sabe nada: el
razonamiento vale para todos a la vez. No hace falta inducción, porque `componer` y `construccion`
no son recursivas.

**A. Asociatividad.**

```scheme sin-ejecutar
((componer f (componer g h)) a)
= (f ((componer g h) a))          ; definición de componer
= (f (g (h a)))                   ; definición de componer

((componer (componer f g) h) a)
= ((componer f g) (h a))          ; definición de componer
= (f (g (h a)))                   ; definición de componer
```

**B. Una construcción después de `h`.** El punto de `(construccion . fs)` junta los argumentos en la
lista `fs`, aquí `(f g)`:

```scheme sin-ejecutar
((componer (construccion f g) h) a)
= ((construccion f g) (h a))                       ; definición de componer
= (map (lambda (k) (k (h a))) (list f g))          ; definición de construccion
= (list (f (h a)) (g (h a)))                       ; definición de map

((construccion (componer f h) (componer g h)) a)
= (list ((componer f h) a) ((componer g h) a))     ; definición de construccion y de map
= (list (f (h a)) (g (h a)))                       ; definición de componer
```

La ley vale igual con cualquier cantidad de funciones en la construcción: `map` aplica la misma
lambda a cada una.

**C. Las componentes.**

```scheme sin-ejecutar
((componer car (construccion f g)) a)
= (car ((construccion f g) a))                     ; definición de componer
= (car (list (f a) (g a)))                         ; definición de construccion y de map
= (f a)                                            ; definición de car
```

y lo mismo con `cadr`, que da `(g a)`. Como vale para todo `a`, la primera función es `f` y la
segunda es `g`.

::: solucion 6-8-06
:::

**Las trampas.** Componer no es conmutativa: la tabla de A lo muestra con 21 y 11. En B, la `h` va
**antes** de cada función; la ley con `h` después, `(componer h (construccion f g))`, no tiene
sentido con funciones de números, porque la construcción devuelve una lista. En C, el `cdr` de la
lista es `((g a))`, una lista de un elemento, no `(g a)`.

**Para qué argumentos vale.** Si `f`, `g` o `h` no terminan con algún argumento, los dos lados
tampoco: son iguales también en eso, porque llegan a la misma expresión. La ley C supone que la
construcción tiene exactamente dos funciones; con tres, `cadr` sigue dando la segunda.

**Lo que Verificar no ve.** Las filas «escribir» comparan el valor con los testigos: `9`, escrito
así, pasa la primera. Las filas finales prueban cinco funciones en cuarenta números; la
demostración vale para todas las funciones y todos los argumentos.

**Referencias.** `componer` y `construccion` son las del ejemplo 5-5-a-nivel-de-funciones; el ejemplo
5-5-componer comprobó la asociatividad en un caso, con `sucesor`, `cuadrado` y `abs`. En MacLennan,
la construcción $(f; g)$ y las funciones `left` y `right`; aquí, como la construcción devuelve una
lista, son `car` y `cadr`. El ejercicio 6-8-31 sigue con la construcción y el producto directo.

## Ejercicio 6-8-07 — Leyes de la concatenación de lenguajes {#ejercicio-6-8-07}

**Casos concretos.** Con `s` igual a `("a" "ab")` y `t` igual a `("b" "")`, las combinaciones son
`"a"` con `"b"`, `"a"` con `""`, `"ab"` con `"b"` y `"ab"` con `""`: `"ab"`, `"a"`, `"abb"` y
`"ab"`. La primera y la última son la misma cadena, y el lenguaje tiene tres: `("a" "abb" "ab")`.
Por eso `lenguaje-concatenado` une con `union` y no pega las listas: un lenguaje es un conjunto, y
el tamaño de la concatenación puede ser menor que el producto de los tamaños.

**La forma del dato.** `lenguaje-concatenado` recorre `s` con la plantilla de las listas: la vacía, o
un primero `p` y un resto `r`. Las dos demostraciones van por inducción sobre `s`, con `t` y `u`
fijos.

**A. El neutro.** Caso base: `(lenguaje-concatenado '() '(""))` es `'()`. Paso, con la hipótesis
`(lenguaje-concatenado r '(""))` $=$ `r`:

```scheme sin-ejecutar
(lenguaje-concatenado (cons p r) '(""))
= (union (prefijadas p '("")) (lenguaje-concatenado r '("")))   ; definición de lenguaje-concatenado
= (union (list (string-append p "")) (lenguaje-concatenado r '("")))  ; definición de prefijadas y de mapeo
= (union (list p) (lenguaje-concatenado r '("")))               ; aritmética de cadenas
= (union (list p) r)                                            ; hipótesis inductiva
= (cons p (union '() r))                                        ; definición de union: p no pertenece a r
= (cons p r)                                                    ; definición de union
```

El quinto renglón usa que `s` es un conjunto: si `p` estuviera también en `r`, la unión no lo
repetiría, y el resultado sería `r`, el mismo conjunto que `s` pero otra lista.

**B. La distributiva.** Aquí los dos lados pueden ser listas en distinto orden, y la igualdad es de
conjuntos. Caso base: los dos lados son `'()`. Paso, con la hipótesis de que
`(lenguaje-concatenado r (union t u))` es el mismo conjunto que
`(union (lenguaje-concatenado r t) (lenguaje-concatenado r u))`. Con $P_t$ y $P_u$ para
`(prefijadas p t)` y `(prefijadas p u)`, y $R_t$ y $R_u$ para `(lenguaje-concatenado r t)` y
`(lenguaje-concatenado r u)`:

$$
\begin{aligned}
\texttt{(lenguaje-concatenado (cons p r) (union t u))}
&= \texttt{(prefijadas p (union t u))} \cup \texttt{(lenguaje-concatenado r (union t u))} && \text{definición} \\
&= \texttt{(prefijadas p (union t u))} \cup (R_t \cup R_u) && \text{hipótesis inductiva} \\
&= (P_t \cup P_u) \cup (R_t \cup R_u) && \text{lema de anteponer} \\
&= (P_t \cup R_t) \cup (P_u \cup R_u) && \text{asociativa y conmutativa} \\
&= \texttt{(lenguaje-concatenado (cons p r) t)} \cup \texttt{(lenguaje-concatenado (cons p r) u)} && \text{definición, dos veces}
\end{aligned}
$$

**El lema de anteponer.** `(prefijadas p (union t u))` es el mismo conjunto que
`(union (prefijadas p t) (prefijadas p u))`. Se demuestra por inducción sobre `t`. Con `t` vacía,
los dos lados son `(prefijadas p u)`. Con `t` igual a `(cons c q)` hay dos casos, los del `cond` de
`union`. Si `c` pertenece a `u`, la unión lo saltea, y del otro lado `(string-append p c)` pertenece a
`(prefijadas p u)`, así que la unión también lo saltea; queda la hipótesis sobre `q`. Si `c` no
pertenece a `u`, los dos lados ponen `(string-append p c)` delante, y eso necesita que
`(string-append p c)` no esté en `(prefijadas p u)`: si lo estuviera, sería `p` seguida de alguna `d`
de `u`, y $p \cdot c = p \cdot d$ obliga a que $c = d$, que no pertenece a `u`. Anteponer la misma
cadena no junta dos cadenas distintas.

**La versión que se traba.** Si se intenta B con igualdad de listas, el paso no sale: `union` pone
los elementos en un orden que depende de qué hay en el otro argumento, y la asociatividad y la
conmutatividad de la unión valen como conjuntos, no como listas. El enunciado tiene que decir qué
igualdad usa.

::: solucion 6-8-07
:::

**Ambigüedades.** «El lenguaje de la cadena vacía» es `'("")`, el conjunto que tiene una cadena, la
vacía; no es `'()`, el lenguaje vacío, que no tiene ninguna. Concatenar con `'()` da `'()`: es el
cero de la concatenación, no el neutro. A vale también por la izquierda,
`(lenguaje-concatenado '("") t)` es `t`, con otra demostración, por inducción sobre `t`. Y la
concatenación no es conmutativa: `"ba"` está en `(lenguaje-concatenado t s)` y no en
`(lenguaje-concatenado s t)`.

**Lo que Verificar no ve.** La primera fila «escribir» la pasa también el número `3`, escrito sin
cuenta; la segunda compara la lista que da la expresión, así que una escrita en otro orden de
argumentos de `union` puede dar el mismo conjunto en otro orden y no pasar. Las tablas no ven si se
sabría demostrar el lema de anteponer: está arriba.

**Referencias.** `union`, `pertenece?` y `conjuntos-iguales?` son las del ejemplo 3-8-interseccion;
`mapeo`, la de la sección 5.1. En MacLennan los lenguajes son infinitos y se reconocen con un
predicado; aquí, finitos, como listas, para poder calcularlos. La asociatividad y la conmutatividad
de la unión son del ejercicio 6-8-37.

## Ejercicio 6-8-08 — iguales? cumple su especificación {#ejercicio-6-8-08}

**Casos concretos.** `(iguales? '(mate 1 te) '(mate 1 te))` es `#t`; con `t` igual a
`(mate 1 cafe)`, los dos primeros pares coinciden y el tercero no, y da `#f`. `(iguales? '() '(a))`
es `#f` por la segunda cláusula. La especificación de `iguales?` tiene dos mitades: decir `#t` con
listas iguales, y **solo** con ellas. Cada una es una demostración.

**La forma del dato.** `iguales?` baja por las dos listas a la vez, pero cada llamada achica la
primera: la inducción va sobre `s`. La segunda lista cambia en cada llamada, y por eso, en B, la
hipótesis inductiva tiene que valer para cualquier segunda lista.

**A. Listas iguales dan `#t`.** Si `t` es la misma lista que `s`, puede ponerse en su lugar:
basta ver que `(iguales? s s)` es `#t`. Caso base: `(iguales? '() '())` es `#t` por la primera
cláusula. Paso, con la hipótesis `(iguales? r r)` $=$ `#t`:

```scheme sin-ejecutar
(iguales? (cons x r) (cons x r))
= (iguales? r r)     ; definición de iguales?: ninguna vacía, y (eqv? x x) es #t
= #t                 ; hipótesis inductiva
```

**B. `#t` solo con listas iguales.** Caso base: con `s` vacía, `(iguales? '() t)` es `(null? t)`, por
las dos primeras cláusulas; si es `#t`, `t` es `'()`, la misma lista que `s`.

Paso: `s` es `(cons x r)`, y se supone que `(iguales? s t)` es `#t`. La hipótesis inductiva dice:
para toda lista `q`, si `(iguales? r q)` es `#t`, entonces `r` y `q` son la misma lista.

1. `t` no es vacía: si lo fuera, la segunda cláusula daría `#f`. Entonces `t` es `(cons y q)`.
2. Por las dos últimas cláusulas, `(iguales? (cons x r) (cons y q))` es
   `(and (eqv? x y) (iguales? r q))`. Como es `#t`, las dos partes son `#t`.
3. `(eqv? x y)` es `#t`: `x` e `y` son el mismo átomo.
4. `(iguales? r q)` es `#t`: por la hipótesis inductiva, con este `q`, `r` y `q` son la misma lista.
5. Mismo primero y mismo resto: `s` y `t` son la misma lista.

**La versión que se traba.** Si la hipótesis de B se escribe para una `q` fija, «si
`(iguales? r t)` es `#t`…», con la misma `t` del enunciado, no sirve en el paso: lo que aparece es
`(iguales? r q)`, con `q` el resto de `t`, no `t`. Es lo mismo que generalizar el acumulador en la
sección: el enunciado que se demuestra por inducción tiene que ser «para toda segunda lista».

**C. Las dos juntas.** `iguales?` siempre devuelve un booleano. Si `s` y `t` son la misma lista, da
`#t` por A; si no lo son, no puede dar `#t`, por B, y da `#f`. Es exactamente lo que da
`(equal? s t)` con listas planas.

::: solucion 6-8-08
:::

**Por qué hacen falta las dos.** Una función que siempre devuelve `#t` cumple A, y una que siempre
devuelve `#f` cumple B. Ninguna de las dos compara nada: la especificación necesita las dos mitades.

**Para qué argumentos vale.** Para listas planas de átomos, como dice la firma. Con listas de listas,
A falla: dos listas `(1 2)` armadas por separado no son `eqv?`, y `iguales?` dice `#f` aunque las
listas sean iguales. MacLennan advierte esa dificultad en una nota; el curso la resuelve con
`equal?`, que compara también adentro.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: la primera la pasa también `#f`
escrito solo, y la segunda, `s`. Las tablas no ven si se sabría escribir la hipótesis de B con «toda
lista `q`» sin que la den.

**Referencias.** `iguales?` es la solución del ejercicio 3-6-03. La sección 3.6 presenta `eqv?` y
`equal?`; las leyes que se usan de ellos son las de R5RS, sección 6.1.

## Ejercicio 6-8-09 — Concatenar: neutro y asociativa {#ejercicio-6-8-09}

**Casos concretos.** Con `s` igual a `(pan queso)`, `t` igual a `(vino uva)` y `u` igual a
`(aceite)`, los dos agrupamientos dan `(pan queso vino uva aceite)`. `(concatenada s '())` copia `s`:
`(pan queso)`. Y `(concatenada s t)` es `(cons 'pan (cons 'queso t))`: los elementos de `s`
antepuestos uno por uno a `t`, el último primero, que es lo que pide MacLennan en su ejercicio 3.14.

**La forma del dato.** `concatenada` recorre la primera lista y no mira la segunda: todas las
demostraciones van por inducción sobre `s`, con `t` y `u` fijos. Por eso el neutro por la izquierda
sale en un paso, y por la derecha necesita inducción.

**A. El neutro.** `(concatenada '() s)` es `s` por la primera rama. Por la derecha: caso base,
`(concatenada '() '())` es `'()`; paso, con la hipótesis `(concatenada r '())` $=$ `r`:

```scheme sin-ejecutar
(concatenada (cons x r) '())
= (cons x (concatenada r '()))   ; definición de concatenada
= (cons x r)                     ; hipótesis inductiva
```

**B. La asociatividad.** Caso base: los dos lados son `(concatenada t u)`, por la primera rama. Paso,
con la hipótesis `(concatenada (concatenada r t) u)` $=$ `(concatenada r (concatenada t u))`:

```scheme sin-ejecutar
(concatenada (concatenada (cons x r) t) u)
= (concatenada (cons x (concatenada r t)) u)       ; definición de concatenada, la de adentro
= (cons x (concatenada (concatenada r t) u))       ; definición de concatenada, la de afuera
= (cons x (concatenada r (concatenada t u)))       ; hipótesis inductiva
= (concatenada (cons x r) (concatenada t u))       ; definición de concatenada, al revés
```

Con A y B, las listas con `concatenada` y `'()` forman lo que MacLennan llama un monoide, como los
números con `+` y 0. Por eso `(concatenada a (concatenada b c))` se puede escribir sin pensar en los
paréntesis, y por eso `append` admite cualquier cantidad de listas.

**C. Las dos concatenaciones.** Caso base: las dos dan `t`. Paso, con la hipótesis
`(concatenada-con-otro-resto r t)` $=$ `(concatenada r t)`:

```scheme sin-ejecutar
(concatenada-con-otro-resto (cons x r) t)
= (con-otro-resto (cons x r) (concatenada-con-otro-resto r t))   ; definición
= (cons x (concatenada-con-otro-resto r t))                      ; definición de con-otro-resto
= (cons x (concatenada r t))                                     ; hipótesis inductiva
= (concatenada (cons x r) t)                                     ; definición de concatenada, al revés
```

Es la demostración que la solución del ejercicio 4-1-43 dejó para esta sección: allí se argumentaba
una capa («si la llamada sobre el resto da los elementos del resto seguidos de los de `t`…»), y aquí
esa capa, con el caso base, cubre todas las listas.

**D. Los `cons`.** Caso base: `(cons-de-concatenada '() t)` es 0, que es `(largo '())`. Paso, con la
hipótesis `(cons-de-concatenada r t)` $=$ `(largo r)`:

```scheme sin-ejecutar
(cons-de-concatenada (cons x r) t)
= (+ 1 (cons-de-concatenada r t))   ; definición de cons-de-concatenada
= (+ 1 (largo r))                   ; hipótesis inductiva
= (largo (cons x r))                ; definición de largo, al revés
```

El ejercicio 3-10-29 contó los `cons` con esta función gemela y dejó la fórmula para la sección 6.8.
`t` no aparece en la cuenta: la concatenación la comparte, no la copia.

::: solucion 6-8-09
:::

**La versión que se traba.** Si se intenta B por inducción sobre `t`, el primer renglón no avanza:
`(concatenada (concatenada s t) u)` necesita saber cómo empieza `s`, y la hipótesis sobre el resto de
`t` no lo dice. La variable de inducción es la que la función recorre.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: la primera la pasa también
`(concatenada s t)`, o `'(pan queso vino uva)`, aunque no antepone nada; la tercera la pasa `2`. Las
tablas no ven si se elegiría `s` como variable de inducción sin que la den.

**Referencias.** `concatenada` y `largo` son las del ★ 6-8-01; `con-otro-resto`, la del ejercicio
4-1-43, y `cons-de-concatenada`, la del ejemplo 3-10-contar-pasos. La asociatividad se usa como
propiedad ya probada en los ejercicios 6-8-41 y 6-8-49.

## Ejercicio 6-8-10 — Pertenecer {#ejercicio-6-8-10}

**Casos concretos.** En `s`, igual a `(te mate cafe)`, `cafe` está en la posición 2:
`(list-ref s 2)` es `cafe`, y `(pertenece? 'cafe s)` es `#t`. `(pertenece? 'cacao s)` es `#f`, y
ninguna de las posiciones 0, 1 y 2 tiene `cacao`. Con `t` igual a `(cacao)`, `cacao` sí pertenece a
`(concatenada s t)`: está en `t`.

**A. Pertenecer es estar en una posición.** Por inducción sobre la lista. Caso base: `'()` no tiene
posiciones, porque su largo es 0, y `(pertenece? y '())` es `#f`: los dos lados del «si y solo si»
son falsos. Paso: la lista es `(cons x r)`, y la hipótesis dice que `(pertenece? y r)` es `#t`
exactamente cuando `y` está en alguna posición de `r`.

- `(pertenece? y (cons x r))` es `(or (equal? x y) (pertenece? y r))`, por la definición.
- Las posiciones de `(cons x r)` son la 0, donde está `x`, y las $i + 1$, donde está
  `(list-ref r i)`, para cada posición $i$ de `r`: la definición de `list-ref` corre las posiciones en
  uno, y `(largo (cons x r))` es uno más que `(largo r)`.
- Entonces `y` está en una posición de `(cons x r)` si es `x` o si está en una posición de `r`; por la
  hipótesis, lo segundo es `(pertenece? y r)`. Es el `or` del primer punto.

**B. Pertenecer a una concatenación.** Caso base: `(pertenece? y (concatenada '() t))` es
`(pertenece? y t)`, que es `(or #f (pertenece? y t))`, y `#f` es `(pertenece? y '())`. Paso, con la
hipótesis sobre `r`:

```scheme sin-ejecutar
(pertenece? y (concatenada (cons x r) t))
= (pertenece? y (cons x (concatenada r t)))                    ; definición de concatenada
= (or (equal? x y) (pertenece? y (concatenada r t)))           ; definición de pertenece?
= (or (equal? x y) (or (pertenece? y r) (pertenece? y t)))     ; hipótesis inductiva
= (or (or (equal? x y) (pertenece? y r)) (pertenece? y t))     ; aritmética: or es asociativo
= (or (pertenece? y (cons x r)) (pertenece? y t))              ; definición de pertenece?, al revés
```

**C. Cuántas hipótesis.** Una por cada parte del caso que es del mismo tipo: ninguna en los casos
base (0, una variable), una en el sucesor, en el `cons` y en la abstracción, dos en un nodo de un
árbol binario y en una aplicación. Es la cantidad de llamadas recursivas de la plantilla de cada dato.

::: solucion 6-8-10
:::

**La versión que se traba.** En A, si la posición no se corre, `(list-ref (cons x r) i)` no se puede
relacionar con `r`: la posición $i$ de la lista larga es la $i - 1$ del resto, y la hipótesis habla de
las posiciones del resto. El renglón falso de la tabla es ese error.

**Ambigüedades.** «Estar en una posición» compara con `equal?`, como `pertenece?`; con `eq?` las
listas como elementos no se reconocerían. Si `y` aparece dos veces, hay dos posiciones: A dice que hay
**alguna**, no cuál.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: la tercera la pasa `#t` escrito
solo. Las tablas no ven si se sabría escribir el «si y solo si» de A en las dos direcciones.

**Referencias.** `pertenece?` es la del ejemplo 3-2-pertenece; `list-ref` es la de R5RS, que el
ejercicio 3-2-03 escribió como `n-esimo`. Con 6-8-05, la ley de B da la pertenencia a una unión de
conjuntos. La sección «Otras estructuras» de esta página muestra cada inducción de C.

## Ejercicio 6-8-11 — Reemplazar en una posición {#ejercicio-6-8-11}

**Casos concretos.** Con `l` igual a `(rojo verde azul gris)`, `(reemplazado-en l 2 'blanco)` es
`(rojo verde blanco gris)`: la posición 2 es `blanco`, las otras siguen como estaban, y el largo es 4.
Reemplazar después en la misma posición por `negro` da `(rojo verde negro gris)`, lo mismo que
reemplazar directamente por `negro`.

**La forma del dato.** `reemplazado-en` baja por `n` y por la lista a la vez: cada llamada recibe
`n - 1` y `(cdr l)`. La inducción va sobre `n`, pero la lista cambia en cada llamada: la hipótesis
inductiva tiene que valer para toda lista `m` (con más de $n - 1$ elementos), y se usa con
`(cdr l)`. Es el mismo cuidado que en 6-8-08 con la segunda lista.

**A. La posición `n`.** Caso base: `(reemplazado-en l 0 x)` es `(cons x (cdr l))`, cuya posición 0
es `x`. Paso, con la hipótesis para `n - 1` y toda lista:

```scheme sin-ejecutar
(list-ref (reemplazado-en l n x) n)
= (list-ref (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n)   ; definición de reemplazado-en
= (list-ref (reemplazado-en (cdr l) (- n 1) x) (- n 1))            ; definición de list-ref
= x                                                                ; hipótesis inductiva, con (cdr l)
```

**A. Las otras posiciones.** Con `j` distinta de `n`, por inducción sobre `n`. Caso base, `n = 0`: `j`
es mayor que 0, y la posición `j` de `(cons x (cdr l))` es la `j - 1` de `(cdr l)`, que es la `j` de
`l`. Paso, `n` mayor que 0: si `j` es 0, las dos listas empiezan con `(car l)`; si no, la posición `j`
de `(cons (car l) (reemplazado-en (cdr l) (- n 1) x))` es la `j - 1` del reemplazo en el resto, y la
hipótesis, con `(cdr l)` y $k = j - 1$, que es distinta de $n - 1$, la cambia por
`(list-ref (cdr l) (- j 1))`, que es `(list-ref l j)`.

**B. El largo y la sobrescritura.** El largo: con `n = 0`, `(cons x (cdr l))` tiene uno más que
`(cdr l)`, como `l`; en el paso, el `cons` suma uno al largo del reemplazo en el resto, que por la
hipótesis es el de `(cdr l)`. La sobrescritura:

```scheme sin-ejecutar
(reemplazado-en (reemplazado-en l n x) n y)
= (reemplazado-en (cons (car l) (reemplazado-en (cdr l) (- n 1) x)) n y)    ; definición, la de adentro
= (cons (car l) (reemplazado-en (reemplazado-en (cdr l) (- n 1) x) (- n 1) y))  ; definición, la de afuera
= (cons (car l) (reemplazado-en (cdr l) (- n 1) y))                         ; hipótesis inductiva
= (reemplazado-en l n y)                                                    ; definición, al revés
```

con el caso base `(cons y (cdr (cons x (cdr l))))`, que es `(cons y (cdr l))` por la ley del `cdr`.

**Las otras dos de MacLennan.** En posiciones distintas, el orden no importa:
`(reemplazado-en (reemplazado-en l i x) j y)` es `(reemplazado-en (reemplazado-en l j y) i x)` si
`i` no es `j`, y se demuestra con A: las dos listas tienen el mismo largo y coinciden en cada
posición. Y con una concatenación, el reemplazo cae en la parte que tiene la posición:
`(reemplazado-en (concatenada s t) i x)` es `(concatenada (reemplazado-en s i x) t)` si `i` es menor
que `(largo s)`, y `(concatenada s (reemplazado-en t (- i (largo s)) x))` si no; por inducción sobre
`s`.

**C. Propiedades de `reemplazados`.** MacLennan pide enunciar propiedades útiles. Tres, con sus lados
derechos: el largo no cambia, `(largo s)`; reemplazar distribuye sobre la concatenación,
`(concatenada (reemplazados nuevo viejo s) (reemplazados nuevo viejo t))`; y reemplazar dos veces es
reemplazar una, `(reemplazados nuevo viejo s)`. Las tres se demuestran por inducción sobre la lista,
con los tres casos del `cond`. Otras: si `nuevo` no es `viejo`, `viejo` no pertenece al resultado; y
`(reemplazados viejo viejo s)` es `s`.

::: solucion 6-8-11
:::

**La versión que se traba.** Con la hipótesis escrita solo para `l`, «`(list-ref (reemplazado-en l
(- n 1) x) (- n 1))` es `x`», el tercer renglón de A no tiene justificación: la llamada es sobre
`(cdr l)`. Y la versión que baja la posición sin bajar la lista es el renglón falso de la tabla.

**Para qué argumentos vale.** Para posiciones de `l`: la precondición del ejercicio 3-2-12. Con `n`
mayor o igual que el largo, la recursión llega a `(cdr '())`, que es un error, y la demostración no
dice nada de ese caso.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: el lado derecho
del largo lo pasa también `3`, y el de reemplazar dos veces, `'(sol luna sol)`. Las tablas no ven si
se sabría escribir la hipótesis «para toda lista».

**Referencias.** `reemplazado-en` es la solución del ejercicio 3-2-12 (el `indsubst` de MacLennan,
que cuenta desde 1); `reemplazados`, la del 3-5-05 (su `subst`). El ejercicio 4-1-43 escribió
`reemplazado-en` con `con-otro-primero` y `con-otro-resto`. La suma después de un reemplazo es del
ejercicio 6-8-12.

## Ejercicio 6-8-12 — Sumas y productos de listas {#ejercicio-6-8-12}

**Casos concretos.** Con `s` igual a `(4 3 5)` y `t` igual a `(2 6)`, `(suma s)` es 12, `(suma t)` es
8, y la suma de `(4 3 5 2 6)` es 20. Los productos son 60, 12 y 720. Con `l` igual a `(7 2 9)`,
reemplazar la posición 1 por 10 da `(7 10 9)`, de suma 26: la suma de `l`, 18, menos el 2 que sale,
más el 10 que entra.

**A. Sin inducción.** `(suma (cons x s))` es la segunda rama de `suma`, con `car` `x` y `cdr` `s`. Si
`l` no es vacía, la misma rama dice que `(suma l)` es `(+ (car l) (suma (cdr l)))`; restando
`(car l)` de los dos lados queda la suma del resto.

**B. Las concatenaciones.** Por inducción sobre `s`. Caso base: `(suma (concatenada '() t))` es
`(suma t)`, que es 0 más `(suma t)`, y 0 es `(suma '())`. Paso, con la hipótesis sobre `r`:

```scheme sin-ejecutar
(suma (concatenada (cons x r) t))
= (suma (cons x (concatenada r t)))      ; definición de concatenada
= (+ x (suma (concatenada r t)))         ; definición de suma
= (+ x (+ (suma r) (suma t)))            ; hipótesis inductiva
= (+ (+ x (suma r)) (suma t))            ; aritmética: + es asociativa
= (+ (suma (cons x r)) (suma t))         ; definición de suma, al revés
```

El producto se demuestra con los mismos renglones, `*` en lugar de `+` y 1 en lugar de 0. El caso
base necesita que `(producto '())` sea 1: con 0, el producto de cualquier concatenación con la vacía
daría 0. Por eso el producto de ningún número es 1, como $0! = 1$.

**C. La suma después de un reemplazo.** Por inducción sobre `n`, con la hipótesis para toda lista,
como en el ejercicio 6-8-11. Caso base:

```scheme sin-ejecutar
(suma (reemplazado-en l 0 x))
= (suma (cons x (cdr l)))                ; definición de reemplazado-en
= (+ x (suma (cdr l)))                   ; definición de suma
= (+ x (- (suma l) (car l)))             ; A
= (+ (- (suma l) (list-ref l 0)) x)      ; aritmética y definición de list-ref
```

Paso, con $n$ mayor que 0:

```scheme sin-ejecutar
(suma (reemplazado-en l n x))
= (suma (cons (car l) (reemplazado-en (cdr l) (- n 1) x)))                 ; definición de reemplazado-en
= (+ (car l) (suma (reemplazado-en (cdr l) (- n 1) x)))                    ; definición de suma
= (+ (car l) (+ (- (suma (cdr l)) (list-ref (cdr l) (- n 1))) x))          ; hipótesis inductiva, con (cdr l)
= (+ (- (+ (car l) (suma (cdr l))) (list-ref (cdr l) (- n 1))) x)          ; aritmética
= (+ (- (suma l) (list-ref l n)) x)                                        ; definición de suma y de list-ref
```

**D. Las excepciones.** MacLennan pregunta si hay excepciones, y las hay. Las de la suma piden solo
que la lista no sea vacía donde se toma un `car`. Las análogas del producto dividen: «el producto del
resto es el producto dividido por el primero» falla si el primero es 0, porque entonces el producto
es 0 y no guarda nada de los demás. Lo mismo con el reemplazo: `(producto (reemplazado-en l n x))` es
`(* (/ (producto l) (list-ref l n)) x)` solo si el elemento que sale no es 0. La del producto de una
concatenación vale siempre.

::: solucion 6-8-12
:::

**La versión que se traba.** Si C se intenta por inducción sobre la lista con `n` fijo, el paso no
sale: `reemplazado-en` llama con `(- n 1)`, y la hipótesis sobre el resto tendría que hablar de la
posición $n - 1$. La variable de inducción es la que baja en la llamada, y la otra (aquí la lista)
queda libre en la hipótesis.

**Ambigüedades.** Con números inexactos las igualdades de B pueden fallar por redondeo: la suma de
decimales no siempre es asociativa, como dijo la sección. Los testigos y las listas al azar son
enteros exactos, y por eso las filas finales dan `#t` aunque los productos tengan muchas cifras.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: la primera la pasa también `20`.
Las tablas no ven si se sabría escribir la versión del producto de C; está arriba, en D.

**Referencias.** `suma` y `producto` son las del ejemplo 3-4-producto; `reemplazado-en`, la del
ejercicio 3-2-12, y sus propiedades, las del 6-8-11. B para la suma es la misma demostración que la
del largo en el ★ 6-8-01, con cada elemento en lugar de 1.

## Ejercicio 6-8-13 — Un map concreto {#ejercicio-6-8-13}

**Los casos concretos.** Con los testigos, `x` igual a 3, `r` igual a `(-2 5)` y `t` igual a
`(1/2 4 6)`, la lista `s` del paso es `(3 -2 5)`, y los dos lados de la propiedad dan lo mismo:

| Expresión | Valor |
|---|---|
| `(cuadrados (concatenada (cons x r) t))` | `(9 4 25 1/4 16 36)` |
| `(concatenada (cuadrados (cons x r)) (cuadrados t))` | `(9 4 25 1/4 16 36)` |
| `(concatenada (cuadrados t) (cuadrados (cons x r)))` | `(1/4 16 36 9 4 25)` |

La última fila muestra por qué el orden importa: la concatenación no conmuta, y los testigos son
distintos entre sí para que un paso que la conmute dé otro valor.

**Sin inducción: el primero y el resto.** La primera tabla no necesita hipótesis. Para una lista
no vacía, que siempre es `(cons x r)`, la definición de `cuadrados` dice cuánto vale, y las leyes de
los pares de la sección 2.7 sacan sus partes:

```scheme sin-ejecutar
(car (cuadrados (cons x r)))
= (car (cons (* x x) (cuadrados r)))   ; definición de cuadrados
= (* x x)                              ; car de un cons (sección 2.7)

(cdr (cuadrados (cons x r)))
= (cdr (cons (* x x) (cuadrados r)))   ; definición de cuadrados
= (cuadrados r)                        ; cdr de un cons (sección 2.7)
```

Son las identidades a y b de MacLennan: el primero de los cuadrados es el cuadrado del primero, y
el resto de los cuadrados son los cuadrados del resto. Las ecuaciones de la especificación,
`(cuadrados '())` igual a `'()` y `(cuadrados (cons x r))` igual a `(cons (* x x) (cuadrados r))`,
salen de las dos ramas del `if`, también sin inducción: es lo que pide el ejercicio 3.44 de
MacLennan, para su `map-sin`.

**La forma del dato.** La propiedad de la concatenación habla de dos listas. `concatenada` recorre
la primera y deja la segunda intacta, así que la inducción va sobre `s`, con `t` fija: es lo mismo
que en el ★ 6-8-01.

**Caso base.** Con `s` igual a `'()`:

```scheme sin-ejecutar
(cuadrados (concatenada '() t))
= (cuadrados t)                                ; definición de concatenada
= (concatenada '() (cuadrados t))              ; definición de concatenada, de derecha a izquierda
= (concatenada (cuadrados '()) (cuadrados t))  ; definición de cuadrados, de derecha a izquierda
```

**Paso inductivo.** Con `s` igual a `(cons x r)`, y la hipótesis inductiva para el resto,
`(cuadrados (concatenada r t))` igual a `(concatenada (cuadrados r) (cuadrados t))`:

```scheme sin-ejecutar
(cuadrados (concatenada (cons x r) t))
= (cuadrados (cons x (concatenada r t)))                    ; definición de concatenada
= (cons (* x x) (cuadrados (concatenada r t)))              ; definición de cuadrados
= (cons (* x x) (concatenada (cuadrados r) (cuadrados t)))  ; hipótesis inductiva
= (concatenada (cons (* x x) (cuadrados r)) (cuadrados t))  ; definición de concatenada, de derecha a izquierda
= (concatenada (cuadrados (cons x r)) (cuadrados t))        ; definición de cuadrados, de derecha a izquierda
```

**Conclusión.** Por inducción sobre `s`, la propiedad vale para todas las listas de números `s` y
`t`. MacLennan lo dice con álgebra: la lista vacía y la concatenación forman un **monoide**, y
`cuadrados` lleva la vacía a la vacía y la concatenación a la concatenación; una función así se
llama un homomorfismo de monoides.

::: solucion 6-8-13
:::

**Las otras identidades.** Las filas «escribir» toman tres más de MacLennan, comprobadas con los
testigos:

- **El largo.** `(largo (cuadrados l))` es `(largo l)`: es la demostración de «`mapeo` conserva el
  largo» del texto, con `cuadrados` en lugar de `(mapeo f …)`.
- **Una posición.** `(list-ref (cuadrados l) i)` es el cuadrado de `(list-ref l i)`, para toda
  posición `i` menor que el largo. La inducción va sobre `i`, y la lista acompaña: con `i` igual
  a 0 es la identidad del primero; con `i` mayor que 0, `list-ref` en la posición `i` es `list-ref`
  del resto en `i - 1`, el resto de los cuadrados son los cuadrados del resto, y la hipótesis
  termina. Esta identidad es también la propiedad 3.45 de MacLennan: elemento por elemento,
  `cuadrados` da los cuadrados, como «`mapeo` hace lo que promete» del texto.
- **Un reemplazo.** `(reemplazado-en (cuadrados a) i (* x x))` es
  `(cuadrados (reemplazado-en a i x))`: reemplazar y después elevar da lo mismo que elevar y
  reemplazar por el cuadrado. Se demuestra por inducción sobre `i`, como la anterior.

**Ambigüedades.** La propiedad habla de listas de números: `cuadrados` de una lista con un símbolo
da un error, de los dos lados. MacLennan usa el seno, con números inexactos; aquí los testigos son
exactos, con una fracción, para que las igualdades se comparen sin redondeo. Con el seno, la
identidad análoga del reemplazo pide `(sin x)`, y la de una raíz cuadrada (su ejercicio 3.49) falla
en los negativos.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos, no la forma:
`(list-ref (cuadrados t) 2)` también da 36, aunque no es lo que se pedía. Las tablas de pasos no
ven si se sabría escribir la demostración entera, con los renglones en orden. La fila final da `#t`
en 200 pares de listas, y eso no dice nada del par 201: lo dice la demostración.

**Referencias.** El ★ 6-8-01 tiene la misma forma, con `largo` en el lugar de `cuadrados`. El
ejercicio 6-8-29 demuestra las mismas leyes para `mapeo` con cualquier función, y el 6-8-11, las
de `reemplazado-en`. La segunda ley de transformar del ejemplo 3-5-cuadrados era esta propiedad,
comprobada en un caso.

## Ejercicio 6-8-14 — Intervalos {#ejercicio-6-8-14}

**Los casos concretos.** Con los testigos `k` igual a 2, `m` igual a 4 y `n` igual a 7:

| Expresión | Valor |
|---|---|
| `(intervalo m n)` | `(4 5 6 7)` |
| `(largo (intervalo m n))` y `(+ (- n m) 1)` | `4` y `4` |
| `(concatenada (intervalo k m) (intervalo (+ m 1) n))` | `(2 3 4 5 6 7)` |
| `(intervalo k n)` | `(2 3 4 5 6 7)` |
| `(largo (mezcla '(1 4 6) '(3 5 8 9)))` | `7` |

**La forma del dato.** `intervalo` no recorre una lista: arma una, y su argumento `m` **sube**
hasta pasar a `n`. Lo que baja en cada llamada es la cantidad de enteros que faltan, $n - m + 1$,
que es un natural mientras $m \le n + 1$. La inducción va sobre ese natural: el caso base es 0, el
intervalo vacío, con $m = n + 1$; en el paso, la hipótesis es la propiedad para el intervalo que
empieza en $m + 1$, que tiene un entero menos. Es la forma de la función: un caso por rama del
`if`, y la hipótesis en el lugar de la llamada.

**A. El largo.** Caso base, $m = n + 1$:

```scheme sin-ejecutar
(largo (intervalo m n))
= (largo '())          ; definición de intervalo, porque m > n
= 0                    ; definición de largo
= (+ (- n m) 1)        ; aritmética, porque n - m = -1
```

Paso, con $m \le n$ y la hipótesis para el intervalo de $m + 1$ a $n$:

```scheme sin-ejecutar
(largo (intervalo m n))
= (largo (cons m (intervalo (+ m 1) n)))   ; definición de intervalo, porque m <= n
= (+ 1 (largo (intervalo (+ m 1) n)))      ; definición de largo
= (+ 1 (+ (- n (+ m 1)) 1))                ; hipótesis inductiva
= (+ (- n m) 1)                            ; aritmética
```

Con $m > n + 1$ la fórmula da un número negativo, y el intervalo es vacío: por eso el enunciado
pide $m \le n + 1$. La forma que vale para todos los enteros es $\max(0, n - m + 1)$, la de la
última tabla.

**B. Dos tramos contiguos.** `concatenada` recorre el primer tramo, así que la inducción va sobre
su cantidad de enteros, $m - k + 1$, con `m` y `n` fijos. Caso base, $k = m + 1$: el primer tramo
es vacío, y

```scheme sin-ejecutar
(concatenada (intervalo k m) (intervalo (+ m 1) n))
= (concatenada '() (intervalo (+ m 1) n))  ; definición de intervalo, porque k > m
= (intervalo (+ m 1) n)                    ; definición de concatenada
= (intervalo k n)                          ; porque k = m + 1
```

Paso, con $k \le m$ y la hipótesis para el tramo que empieza en $k + 1$:

```scheme sin-ejecutar
(concatenada (intervalo k m) (intervalo (+ m 1) n))
= (concatenada (cons k (intervalo (+ k 1) m)) (intervalo (+ m 1) n))  ; definición de intervalo
= (cons k (concatenada (intervalo (+ k 1) m) (intervalo (+ m 1) n)))  ; definición de concatenada
= (cons k (intervalo (+ k 1) n))                                      ; hipótesis inductiva
= (intervalo k n)                                                     ; definición de intervalo, de derecha a izquierda
```

El último renglón necesita $k \le n$, que sale de $k \le m \le n$. Con intervalos que incluyen los
dos extremos, el segundo tramo empieza en $m + 1$; MacLennan, con intervalos que no incluyen el
último, pega $[k, m)$ con $[m, n)$, y su ley se lee más limpia. Por eso él prefiere esa
definición (su ejercicio 3.61).

**C. El largo de la mezcla.** `mezcla` a veces sigue con el resto de `a` y la `b` entera, y a veces
con la `a` entera y el resto de `b`. Una inducción sobre `a` sola se traba en la cuarta cláusula:
la llamada `(mezcla a (cdr b))` tiene la misma `a`, y la hipótesis, que habla del resto de `a`, no
se puede usar. Lo que baja en **cada** llamada es la suma de los dos largos, y la inducción va sobre
ese natural, con una hipótesis que vale para **todo** par de listas cuyos largos suman uno menos.

- **Si `a` es vacía**, `(mezcla '() b)` es `b`, y `(largo b)` es `(+ 0 (largo b))`, que es
  `(+ (largo '()) (largo b))`.
- **Si `b` es vacía y `a` no**, `(mezcla a '())` es `a`, y el razonamiento es el mismo.
- **Si ninguna es vacía**, `a` es `(cons x r)` y `b` es `(cons y s)`. Con $x \le y$:

```scheme sin-ejecutar
(largo (mezcla (cons x r) (cons y s)))
= (largo (cons x (mezcla r (cons y s))))           ; definición de mezcla, porque x <= y
= (+ 1 (largo (mezcla r (cons y s))))              ; definición de largo
= (+ 1 (+ (largo r) (largo (cons y s))))           ; hipótesis inductiva
= (+ (+ 1 (largo r)) (largo (cons y s)))           ; aritmética
= (+ (largo (cons x r)) (largo (cons y s)))        ; definición de largo, de derecha a izquierda
```

  Con $x > y$, la mezcla es `(cons y (mezcla (cons x r) s))`, y la misma cadena, con la hipótesis
  para `(cons x r)` y `s`, termina en el mismo lugar. Son dos casos simétricos.

Los dos primeros casos no llaman a `mezcla`, y se demuestran directamente, sin la hipótesis, para
cualquier suma de largos; el tercero es el paso. Con la suma igual a 0, las dos listas son vacías y
solo entra el primero: es el caso base.

::: solucion 6-8-14
:::

**El resultado está ordenado.** Es la promesa de la sección 3.6. Se demuestra con la misma
inducción sobre la suma de los largos, para dos listas ordenadas. Si una es vacía, el resultado es
la otra, que está ordenada. Si no, con $x \le y$, el resultado es `x` delante de
`(mezcla r (cons y s))`. Esa mezcla está ordenada por la hipótesis, porque `r` y `(cons y s)` son
ordenadas, y tiene los elementos de `r` y los de `(cons y s)` (con el largo de C, ni uno más ni uno
menos; que sean los mismos se demuestra igual, contando cuántas veces aparece cada uno). Todos esos
elementos son mayores o iguales que `x`: los de `r` porque `a` está ordenada, y los de `(cons y s)`
porque $x \le y$ y `b` está ordenada. Una lista ordenada con un elemento menor o igual que todos
adelante sigue ordenada.

**Las otras identidades de MacLennan.** Para $m \le n$, el primero de `(intervalo m n)` es `m`, su
resto es `(intervalo (+ m 1) n)`, y `(cons m (intervalo (+ m 1) n))` es `(intervalo m n)`: las tres
salen de la definición, sin inducción. `(null? (intervalo m n))` es `(> m n)`, por las dos ramas del
`if`. El elemento de la posición `i`, contando desde 0, es $m + i$, para $0 \le i \le n - m$: por
inducción sobre `i`, con el resto del intervalo en el paso; es la tercera fila «escribir».

**Ambigüedades.** El enunciado de MacLennan dice $m < n$ porque su intervalo excluye `n`; aquí
cambian las cotas. Las listas de C pueden no estar ordenadas: el largo de la mezcla vale igual,
pero la mezcla solo promete algo con listas ordenadas, y la última tabla las ordena con `sort`.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos:
`(largo (intervalo m n))` también da 4, aunque se pedía escribirlo sin `intervalo`. Las tablas de
pasos no ven si se sabría elegir la medida que baja, que es lo difícil de C. La última tabla prueba
441 pares de enteros, 169 pares de tramos y 200 pares de listas: muchos, y no todos.

**Referencias.** La sección 3.6 define las dos funciones y anuncia esta demostración; el texto de
la 6.8 la nombra en «Otras estructuras». La inducción sobre una medida que baja vuelve en el
ejercicio 6-8-48. El ejercicio 6-8-15 suma los intervalos de 1 a $n$.

## Ejercicio 6-8-15 — Fórmulas de sumas {#ejercicio-6-8-15}

**Los casos concretos.** Con los testigos, $n = 6$ y $x = 3/2$:

| Expresión | Valor | Fórmula |
|---|---|---|
| `(suma-hasta 6)` | `21` | $6 \cdot 7 / 2 = 21$ |
| `(suma-de-cuadrados 6)` | `91` | $6 \cdot 7 \cdot 13 / 6 = 91$ |
| `(suma-de-potencias-de 3/2 6)` | `2059/64` | $((3/2)^7 - 1)/(1/2)$ |
| `(producto-de-intervalo 3 6)` | `360` | $6!/2! = 720/2$ |

Los testigos son racionales exactos: con `1.5` en lugar de `3/2`, la suma y la fórmula podrían
diferir en el último decimal por redondeo, y la comparación con `=` fallaría sin que la fórmula
estuviera mal.

**La forma del dato.** Las tres funciones recurren sobre $n$, de a uno, con caso base 0: la
inducción es la de los naturales, con la hipótesis para $n - 1$ en el lugar de la llamada. En C,
`x` queda fija.

**Casos base.** `(suma-hasta 0)` y `(suma-de-cuadrados 0)` valen 0 por la primera rama del `if`, y
las dos fórmulas dan 0 con $n = 0$. `(suma-de-potencias-de x 0)` vale 1, el único término $x^0$, y
la fórmula da $(x - 1)/(x - 1) = 1$, porque $x \neq 1$.

**A. Gauss.** Con la hipótesis `(suma-hasta (- n 1))` igual a $\frac{(n-1)n}{2}$:

$$
\begin{aligned}
\texttt{(suma-hasta n)}
&= \texttt{(+ n (suma-hasta (- n 1)))} && \text{definición de suma-hasta} \\
&= n + \tfrac{(n-1)n}{2} && \text{hipótesis inductiva} \\
&= \tfrac{2n + (n-1)n}{2} = \tfrac{n(n+1)}{2} && \text{aritmética}
\end{aligned}
$$

**B. Los cuadrados.** Con la hipótesis `(suma-de-cuadrados (- n 1))` igual a
$\frac{(n-1)n(2n-1)}{6}$:

$$
\begin{aligned}
\texttt{(suma-de-cuadrados n)}
&= \texttt{(+ (* n n) (suma-de-cuadrados (- n 1)))} && \text{definición de suma-de-cuadrados} \\
&= n^2 + \tfrac{(n-1)n(2n-1)}{6} && \text{hipótesis inductiva} \\
&= \tfrac{n(6n + 2n^2 - 3n + 1)}{6} = \tfrac{n(2n^2 + 3n + 1)}{6} && \text{aritmética} \\
&= \tfrac{n(n+1)(2n+1)}{6} && \text{aritmética}
\end{aligned}
$$

**C. Las potencias de x.** Con $x \neq 1$ y la hipótesis `(suma-de-potencias-de x (- n 1))` igual
a $\frac{x^n - 1}{x - 1}$:

$$
\begin{aligned}
\texttt{(suma-de-potencias-de x n)}
&= \texttt{(+ (suma-de-potencias-de x (- n 1)) (expt x n))} && \text{definición} \\
&= \tfrac{x^n - 1}{x - 1} + x^n && \text{hipótesis inductiva} \\
&= \tfrac{x^n - 1 + (x - 1)x^n}{x - 1} && \text{aritmética} \\
&= \tfrac{x^{n+1} - 1}{x - 1} && \text{aritmética}
\end{aligned}
$$

Con $x = 2$, el denominador es 1, y queda $2^{n+1} - 1$: el ★ 6-8-02 es un caso de esta
demostración. Por eso el paso «no vale» de la tabla engaña: $\frac{2x^n - 1}{x - 1}$ es lo que da
juntar los dos términos **si** $x - 1$ es 1, y con el testigo $x = 3/2$ da `697/16` en lugar de
`2059/64`. Un testigo igual a 2 no lo habría descubierto.

**Conclusión.** Por el principio de inducción, las tres fórmulas valen para todo natural $n$, y C
para todo $x \neq 1$.

::: solucion 6-8-15
:::

**Los productos.** ML-3.60 también pide los productos de los intervalos. `(factorial n)` es
$1 \cdot 2 \cdots n$: lo demuestra el texto de la sección. El producto de $m$ a $n$ es
$\frac{n!}{(m-1)!}$, para $1 \le m \le n + 1$: el factorial de $n$ sin los factores de 1 a $m - 1$.
`producto-de-intervalo`, del ejercicio 3-10-17, lo calcula con un acumulador, y su demostración
sigue el camino de `producto-por-factorial` en el texto: se generaliza el enunciado a
`(producto-por-intervalo a m n)` igual a $a \cdot \frac{n!}{(m-1)!}$ para **todo** acumulador
$a$, y se demuestra por inducción sobre $n - m + 1$, la cantidad de factores que faltan. Con $a = 1$
queda el producto. El ejercicio 6-8-19 hace demostraciones de esta forma.

**Ambigüedades.** MacLennan escribe las sumas con su `interval`, que no incluye el último entero:
sus fórmulas tienen $n - 1$ donde estas tienen $n$. Aquí las funciones son las del curso, que
suman hasta $n$ inclusive. La fórmula C no dice nada con $x = 1$: allí divide por cero, y la suma
vale $n + 1$. Con $n$ negativo, ninguna de las funciones termina.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: una respuesta
como `(suma-hasta n)` en lugar de la fórmula da el mismo 21, y Verificar no ve que se usó la
función que se quería evitar. La última tabla prueba 201 naturales y 21 valores de `x`: muchos, y
no todos.

**Referencias.** El ejercicio 3-10-03 calcula la suma de Gauss emparejando términos, y la sección
3.10 la cuenta dos veces, al derecho y al revés; esta demostración no necesita esa idea, solo la
hipótesis. El ejercicio 6-8-16 demuestra sumas de fracciones de la misma manera, y el 2-7-12
escribió `cuadrado-por-sumas`, cuya demostración está en el texto.

## Ejercicio 6-8-16 — Sumas de fracciones {#ejercicio-6-8-16}

**Los casos concretos.** La primera tabla es la parte a de CA-2.22: calcular antes de demostrar.

| $n$ | `(suma-telescopica n)` | `(suma-telescopica-de-impares n)` |
|---|---|---|
| 1 | $\frac{1}{2}$ | $\frac{1}{3}$ |
| 2 | $\frac{1}{2} + \frac{1}{6} = \frac{2}{3}$ | $\frac{1}{3} + \frac{1}{15} = \frac{2}{5}$ |
| 3 | $\frac{2}{3} + \frac{1}{12} = \frac{3}{4}$ | $\frac{2}{5} + \frac{1}{35} = \frac{3}{7}$ |

Las columnas sugieren las fórmulas, $\frac{n}{n+1}$ y $\frac{n}{2n+1}$, y la demostración dice que
el patrón sigue para todo $n$. Scheme simplifica cada fracción exacta: `(+ 1/3 1/15)` se escribe
`2/5`, no `6/15`.

**La forma del dato.** Las dos funciones recurren sobre $n$ de a uno, con caso base 0: inducción
sobre los naturales. En los dos casos base, la suma vacía vale 0, y las fórmulas dan
$\frac{0}{1} = 0$.

**A, paso.** Con la hipótesis `(suma-telescopica (- n 1))` igual a $\frac{n-1}{n}$:

$$
\begin{aligned}
\texttt{(suma-telescopica n)}
&= \tfrac{1}{n(n+1)} + \texttt{(suma-telescopica (- n 1))} && \text{definición de suma-telescopica} \\
&= \tfrac{1}{n(n+1)} + \tfrac{n-1}{n} && \text{hipótesis inductiva} \\
&= \tfrac{1 + (n-1)(n+1)}{n(n+1)} && \text{aritmética} \\
&= \tfrac{n^2}{n(n+1)} = \tfrac{n}{n+1} && \text{aritmética, porque } n \neq 0
\end{aligned}
$$

**B, paso.** Con la hipótesis `(suma-telescopica-de-impares (- n 1))` igual a
$\frac{n-1}{2(n-1)+1} = \frac{n-1}{2n-1}$:

$$
\begin{aligned}
\texttt{(suma-telescopica-de-impares n)}
&= \tfrac{1}{4n^2 - 1} + \texttt{(suma-telescopica-de-impares (- n 1))} && \text{definición} \\
&= \tfrac{1}{(2n-1)(2n+1)} + \tfrac{n-1}{2n-1} && \text{hipótesis inductiva y aritmética} \\
&= \tfrac{1 + (n-1)(2n+1)}{(2n-1)(2n+1)} = \tfrac{n(2n-1)}{(2n-1)(2n+1)} && \text{aritmética} \\
&= \tfrac{n}{2n+1} && \text{aritmética}
\end{aligned}
$$

El paso que destraba B es ver $4n^2 - 1$ como $(2n - 1)(2n + 1)$: así el denominador de la
hipótesis, $2n - 1$, ya es un factor del término nuevo. Es la segunda fila «escribir».

**Conclusión.** Las dos fórmulas valen para todo natural $n$.

::: solucion 6-8-16
:::

**El error del paso «no vale» de A.** Sumar $\frac{a}{b} + \frac{c}{d}$ como $\frac{a+c}{b+d}$ es
tentador cuando las cuentas son largas. Con el testigo $n = 4$, el paso correcto da
$\frac{1}{20} + \frac{3}{4} = \frac{4}{5}$, y el falso, $\frac{4}{24} = \frac{1}{6}$. Las tablas de
la demostración guiada se escriben con testigos para que un error así dé otro valor.

**Otra demostración, sin inducción.** La cuarta fila «escribir» da la idea:
$\frac{1}{i(i+1)} = \frac{1}{i} - \frac{1}{i+1}$. Al sumar de 1 a $n$, cada $-\frac{1}{i+1}$ se
cancela con el $\frac{1}{i+1}$ del término siguiente, como los tubos de un telescopio que se
pliegan, y queda $1 - \frac{1}{n+1} = \frac{n}{n+1}$. En B pasa lo mismo con
$\frac{1}{(2i-1)(2i+1)} = \frac{1}{2}\left(\frac{1}{2i-1} - \frac{1}{2i+1}\right)$, que deja
$\frac{1}{2}\left(1 - \frac{1}{2n+1}\right) = \frac{n}{2n+1}$. Es más corta, pero el «cada uno se
cancela con el siguiente» es, dicho con cuidado, otra inducción.

**Ambigüedades.** Las fórmulas valen para naturales; con $n$ negativo, las funciones no terminan.
CA escribe `(square n)`; aquí, `(* 4 n n)`, porque `square` no es de R5RS.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con $n = 4$:
`(suma-telescopica n)` en la primera da el mismo 4/5, aunque se pedía la expresión después de
aplicar la hipótesis. La tabla final prueba 101 naturales: no todos.

**Referencias.** El ejercicio 1-8-10 escribió `suma-telescopica` y la comprobó en dos casos; el
6-8-15 demuestra otras fórmulas de sumas de la misma manera.

## Ejercicio 6-8-17 — Una prueba que se traba {#ejercicio-6-8-17}

**Los casos concretos.** `(cuadrado-de-dos-en-dos 6)` llama con 4, 2 y 0, y suma
$0 + 4 + 12 + 20 = 36$: bien. `(cuadrado-de-dos-en-dos 3)` llama con 1, y 1 llama con $-1$, que
llama con $-3$, y la cuenta sigue bajando sin pasar nunca por 0: no termina. Con todos los pares la
función acierta, y con todos los impares no termina.

**La forma del dato.** La función no baja de a uno, sino de a dos. La hipótesis de la inducción de
a uno, para $n - 1$, no sirve: la llamada es con $n - 2$. Hace falta la **inducción completa** de
la sección: en el paso se supone la propiedad para **todos** los naturales menores que $n$.

**El paso con $n \ge 2$.** $n - 2$ es un natural menor que $n$, y la hipótesis lo cubre:

$$
\begin{aligned}
\texttt{(cuadrado-de-dos-en-dos n)}
&= \texttt{(+ (cuadrado-de-dos-en-dos (- n 2)) (- (* 4 n) 4))} && \text{definición, porque } n \neq 0 \\
&= (n-2)^2 + 4n - 4 && \text{hipótesis inductiva, porque } n - 2 \ge 0 \\
&= n^2 - 4n + 4 + 4n - 4 = n^2 && \text{aritmética}
\end{aligned}
$$

**El paso con $n = 1$.** La definición da `(+ (cuadrado-de-dos-en-dos -1) 0)`, y aquí la
demostración se traba: la hipótesis habla de los naturales menores que 1, que es solo el 0, y $-1$
no es natural. No hay nada que justifique reemplazar `(cuadrado-de-dos-en-dos -1)` por $(-1)^2$.
La tercera fila de esa tabla es aritmética correcta, $1 + 0 = 1$: el álgebra de la función está
bien, y eso es lo que hace el error difícil de ver. Lo que falla es que la recursión sale de los
naturales, donde la demostración no dice nada.

**La entrada que la hace fallar.** La menor es 1, y después todos los impares, que bajan de a dos
hasta 1. Es la fila de la parte B.

**Qué falta.** Un caso base para 1. Con las cláusulas `(= n 0)` y `(= n 1)`, la demostración tiene
dos casos base y el paso con $n \ge 2$ de la primera tabla, y cubre todos los naturales: cada uno
llega, bajando de a dos, a 0 o a 1. Es la tabla de los cambios: `(< n 2)` con valor `n` es lo
mismo escrito más corto; `(< n 1)` con valor 0 hace que termine, pero `(cuadrado-de-dos-en-dos -1)`
vale 0 y no 1, y los impares dan uno menos que su cuadrado; y un único caso base en 1 arregla los
impares y rompe los pares.

::: solucion 6-8-17
:::

**Probar antes de demostrar.** La última tabla comprueba la propiedad en los pares de 0 a 200, y da
`#t`. Si solo se probara eso, el error no aparecería: los casos elegidos importan. Un `vale-hasta?`
sobre todos los naturales de 0 a 200 no termina, porque se queda en el primer impar que prueba, 199,
y eso ya avisa que algo está mal antes de empezar la demostración, como dice el texto de la sección.

**Lo que Verificar no ve.** La fila de la parte B compara el número que se escribe con 1; no ve por
qué se eligió. Las tablas de pasos no ven si se sabría explicar que la hipótesis de la inducción
completa solo cubre naturales.

**Referencias.** El ejercicio 1-8-15 mostró funciones que no terminan con algunas entradas, entre
ellas un cuadrado como este. `cuadrado-por-sumas`, del ejemplo 6-8-naturales, baja de a uno y no
tiene el problema. `potencia-rapida`, de la sección 3.10, también baja más rápido que de a uno, y
su caso base sí alcanza: cada llamada lleva el exponente a un natural menor, y desde cualquier
natural se llega a 0.

## Ejercicio 6-8-18 — Apilar n veces {#ejercicio-6-8-18}

**Los casos concretos.** La imagen del contexto tiene 3 renglones. Apilada sobre sí misma tiene 6;
apilada así 3 veces, $2^3 \cdot 3 = 24$. La sucesión de C con $x_0 = 5$ y $c = 3$ es 5, 13, 29, 61,
y la forma cerrada con $n = 3$ da $8 \cdot 8 - 3 = 61$.

El testigo tiene 3 renglones a propósito: con 2, apilar y multiplicar las alturas darían lo mismo,
$2 + 2 = 2 \cdot 2$, y el error de la fila «no vale» de A pasaría inadvertido.

**A. Sin inducción.** `apilada-sobre-si-misma` no es recursiva: basta desplegar las definiciones y
usar la propiedad del ★ 6-8-01, porque `append` es la `concatenada` de la sección 3.3:

```scheme sin-ejecutar
(largo (apilada-sobre-si-misma imagen))
= (largo (apilada imagen imagen))          ; definición de apilada-sobre-si-misma
= (largo (append imagen imagen))           ; definición de apilada
= (+ (largo imagen) (largo imagen))        ; propiedad ya probada (★ 6-8-01)
= (* 2 (largo imagen))                     ; aritmética
```

Es la parte a de CA-2.21: la altura de la imagen apilada es el doble.

**B. La forma del dato.** `apilada-n-veces` recurre sobre $n$ de a uno: inducción sobre los
naturales, con la imagen fija. Caso base: `(apilada-n-veces imagen 0)` es `imagen`, y su altura es
$2^0$ veces la suya. Paso, con la hipótesis para $n - 1$:

```scheme sin-ejecutar
(largo (apilada-n-veces imagen n))
= (largo (apilada-sobre-si-misma (apilada-n-veces imagen (- n 1))))  ; definición de apilada-n-veces
= (* 2 (largo (apilada-n-veces imagen (- n 1))))                     ; propiedad ya probada (A)
= (* 2 (* (expt 2 (- n 1)) (largo imagen)))                          ; hipótesis inductiva
= (* (expt 2 n) (largo imagen))                                      ; aritmética
```

El segundo renglón usa A con otra imagen, `(apilada-n-veces imagen (- n 1))`: A se demostró para
**cualquier** imagen, y por eso se puede usar con esta. Es el valor de demostrar un lema por
separado.

**C. La recurrencia.** Caso base: el término 0 es $x_0$, y la fórmula da
$2^0(x_0 + c) - c = x_0$. Paso, con la hipótesis para $n - 1$:

$$
\begin{aligned}
x(n) &= 2\,x(n-1) + c && \text{definición de termino-de-recurrencia} \\
&= 2\,(2^{n-1}(x_0 + c) - c) + c && \text{hipótesis inductiva} \\
&= 2^n (x_0 + c) - 2c + c && \text{aritmética} \\
&= 2^n (x_0 + c) - c && \text{aritmética}
\end{aligned}
$$

El paso «no vale» olvida que el 2 multiplica también a $c$, y da $2^n(x_0 + c)$ exacto, sin restar
nada: con los testigos, 64 en lugar de 61.

**Conclusión.** B y C valen para todo natural $n$, toda imagen y todos los números $x_0$ y $c$.

::: solucion 6-8-18
:::

**Una sola fórmula para muchas cuentas.** C abarca varias recurrencias del curso. La altura de B es
el caso en que $x_0$ es la altura de la imagen y $c = 0$: $2^n \cdot x_0$. La cantidad de marcas de la regla
del ejercicio 3-10-21 es el caso $x_0 = 0$, $c = 1$: $2^n - 1$, que es también la suma de las
potencias de 2 hasta $2^{n-1}$, la del ★ 6-8-02 con un término menos. La `suma-de-alturas` de ese
ejercicio no entra, porque lo que suma cambia con el nivel ($c$ es $n$); su forma cerrada,
$2^{n+1} - n - 2$, se demuestra igual: con la hipótesis para $n - 1$,
$2\,(2^n - (n - 1) - 2) + n = 2^{n+1} - n - 2$.

**Ambigüedades.** CA dibuja imágenes de verdad; aquí, sin gráficos, la altura es la cantidad de
renglones. `apilada` pide dos imágenes del mismo ancho, y una imagen apilada sobre sí misma siempre
lo cumple. Con $n$ negativo, `apilada-n-veces` y `termino-de-recurrencia` no terminan.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: la primera también acepta
`(largo (apilada-n-veces imagen n))`, que da 24 sin usar `expt`. Las dos últimas aceptan un 7 o un
24 escritos a mano, aunque lo que se pedía era ver la cuenta como un caso de C.

**Referencias.** El ★ 6-8-01 da el largo de la concatenación, que A usa. La regla de 3-10-21 y los
`cons` de `pares-anidados` en la sección 3.10 son recurrencias de esta forma. El ejercicio 6-8-20
cuenta los segmentos de las curvas C con otra recurrencia que también duplica.

## Ejercicio 6-8-19 — Invariantes de procesos iterativos {#ejercicio-6-8-19}

**Los casos concretos.** Las trazas de la sección 3.7 muestran el invariante llamada por llamada.
Con `(producto-por-potencia 3 5 4)`:

| Llamada | $a \cdot b^e$ |
|---|---|
| `(producto-por-potencia 3 5 4)` | $3 \cdot 625 = 1875$ |
| `(producto-por-potencia 15 5 3)` | $15 \cdot 125 = 1875$ |
| `(producto-por-potencia 75 5 2)` | $75 \cdot 25 = 1875$ |
| `(producto-por-potencia 375 5 1)` | $375 \cdot 5 = 1875$ |
| `(producto-por-potencia 1875 5 0)` | $1875 \cdot 1 = 1875$ |

El acumulador cambia en cada llamada, y la hipótesis inductiva tiene que servir con el acumulador
**que tenga la llamada**, no con el del principio. Por eso cada enunciado dice «para todo
acumulador»: es la generalización que el texto hizo con `producto-por-factorial`, donde el
enunciado particular, con acumulador 1, se trababa en el paso.

**A. La potencia.** La inducción va sobre $e$, que baja de a uno; el acumulador queda libre en la
hipótesis. Caso base: con $e = 0$ el resultado es `a`, que es $a \cdot b^0$. Paso:

$$
\begin{aligned}
\texttt{(producto-por-potencia a b e)}
&= \texttt{(producto-por-potencia (* a b) b (- e 1))} && \text{definición, porque } e \neq 0 \\
&= (a \cdot b) \cdot b^{e-1} && \text{hipótesis inductiva, con el acumulador } a \cdot b \\
&= a \cdot b^e && \text{aritmética}
\end{aligned}
$$

Con $a = 1$, `(potencia b e)` es $b^e$: es lo que pide CA-3.4.

**B. El exponente de 2.** Aquí el argumento no baja de a uno: se divide por 2. La hipótesis de la
inducción completa supone el invariante para todos los enteros positivos menores que $n$ y todos los
contadores. Hay dos casos, según la paridad de $n$:

- **$n$ impar.** `(exponente-de-dos-desde n c)` es `c`, por la primera rama del `if`; y
  `(exponente-de-2 n)` es 0, por la suya. Queda $c = c + 0$. No hace falta la hipótesis: es el caso
  base de esta inducción, y cubre en particular a $n = 1$.
- **$n$ par.** La mitad de $n$ es un entero positivo menor que $n$, y la hipótesis lo cubre:

```scheme sin-ejecutar
(exponente-de-dos-desde n c)
= (exponente-de-dos-desde (quotient n 2) (+ c 1))    ; definición, porque n es par
= (+ (+ c 1) (exponente-de-2 (quotient n 2)))        ; hipótesis inductiva, con la mitad y c + 1
= (+ c (+ 1 (exponente-de-2 (quotient n 2))))        ; aritmética
= (+ c (exponente-de-2 n))                           ; definición de exponente-de-2, de derecha a izquierda
```

Con $c = 0$, `(exponente-de-dos n)` del ejercicio 3-7-08 da lo mismo que `(exponente-de-2 n)` de
1-8-47: las dos versiones coinciden en todo entero positivo. Es lo que pide CA-3.5, que primero hace
escribir el invariante y después lo demuestra.

**C. Duplicar.** Como en A, con el acumulador $a + a$ en la llamada. Caso base: con $k = 0$ el
resultado es `a`, que es $2^0 \cdot a$. Paso:

$$
\begin{aligned}
\texttt{(duplicado-n-veces a k)}
&= \texttt{(duplicado-n-veces (+ a a) (- k 1))} && \text{definición, porque } k \neq 0 \\
&= 2^{k-1} \cdot (a + a) && \text{hipótesis inductiva, con el acumulador } a + a \\
&= 2^k \cdot a && \text{aritmética}
\end{aligned}
$$

::: solucion 6-8-19
:::

**Los «no vale».** Los tres errores sembrados son el mismo olvido visto de tres maneras: aplicar
la hipótesis con el acumulador viejo (A pierde un factor $b$, B pierde el 1 que se sumó) o contar
dos veces lo que el acumulador ya tiene (C). Los testigos los separan: 375 frente a 1875, 4 frente a
5, 96 frente a 48.

**Ambigüedades.** B pide un entero positivo: con $n = 0$, que es par, la mitad es otra vez 0, y
ninguna de las dos funciones termina. La inducción completa de B empieza en 1, y el caso impar hace
de caso base. CA-3.5 deja que cada quien escriba su versión de CA-3.2; aquí se usa la del ejercicio
3-7-08.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: en la segunda, un 5 escrito a
mano también pasa. La tabla final comprueba cada invariante con un solo acumulador inicial; las
demostraciones valen para todos.

**Referencias.** La sección 3.7 escribió los tres invariantes como comentarios; el texto de esta
sección demostró el de `producto-por-factorial`. El ejercicio 6-8-23 demuestra el de la
concatenación con acumulador, y el 6-8-41 el de `invertida-sobre`.

## Ejercicio 6-8-20 — El largo de las curvas C {#ejercicio-6-8-20}

**Los casos concretos.** Con la curva de CA, de $(0, -\frac{1}{2})$ a $(0, \frac{1}{2})$, de largo
1:

| Nivel | Segmentos | Largo de cada uno | Largo de la curva |
|---|---|---|---|
| 0 | 1 | 1 | `1.0` |
| 1 | 2 | $\frac{1}{\sqrt{2}}$ | $\sqrt{2} \approx 1.414$ |
| 2 | 4 | $\frac{1}{2}$ | `2.0` |
| 3 | 8 | $\frac{1}{2\sqrt{2}}$ | $2\sqrt{2} \approx 2.828$ |
| 4 | 16 | $\frac{1}{4}$ | `4.0` |

El patrón: cada nivel multiplica el largo por $\sqrt{2}$. La tabla pide los niveles pares y la razón
entre los impares porque sus valores son exactos aunque se calculen con `sqrt`; los impares se
escriben con muchos decimales.

**La forma del dato.** `curva-c` recurre sobre $n$, pero hace **dos** llamadas, con otros puntos:
de `p` al punto de unión `a`, y de `a` a `q`. La inducción va sobre $n$, y la hipótesis tiene que
valer para **todos** los puntos, porque se usa con `p` y `a`, y con `a` y `q`. Es la misma
generalización que la de los acumuladores (ejercicio 6-8-19), con los puntos en el lugar del
acumulador.

**Un lema, sin inducción.** Si $(dx, dy)$ es $q - p$, el punto de unión es el punto medio más
$(-\frac{dy}{2}, \frac{dx}{2})$. Entonces
$a - p = (\frac{dx - dy}{2}, \frac{dx + dy}{2})$, y su largo al cuadrado es
$\frac{(dx - dy)^2 + (dx + dy)^2}{4} = \frac{dx^2 + dy^2}{2}$: la mitad del de $q - p$. Con
$q - a$ pasa lo mismo. Cada mitad mide $\frac{L}{\sqrt{2}}$, si $L$ es el largo de `p` a `q`, y las
dos juntas, $\frac{2L}{\sqrt{2}} = \sqrt{2}\,L$. Las tres cifras de la segunda fila «escribir»
lo comprueban con los testigos: 40, y 20 de cada lado.

**A. Los segmentos.** Caso base: la curva de nivel 0 es `(list (list p q))`, de largo $1 = 2^0$.
Paso, con la hipótesis para $n - 1$ y todos los puntos:

```scheme sin-ejecutar
(largo (curva-c n p q))
= (largo (append (curva-c (- n 1) p a) (curva-c (- n 1) a q)))       ; definición de curva-c
= (+ (largo (curva-c (- n 1) p a)) (largo (curva-c (- n 1) a q)))    ; propiedad ya probada (★ 6-8-01)
= (+ (expt 2 (- n 1)) (expt 2 (- n 1)))                              ; hipótesis inductiva, dos veces
= (expt 2 n)                                                         ; aritmética
```

**B. El largo.** Caso base: con $n = 0$, el largo es el del segmento, $(\sqrt{2})^0 \cdot L$. Paso:

$$
\begin{aligned}
\texttt{(largo-de-curva-c n p q)}
&= \texttt{(+ (largo-de-curva-c (- n 1) p a) (largo-de-curva-c (- n 1) a q))} && \text{definición} \\
&= (\sqrt{2})^{n-1} \cdot |pa| + (\sqrt{2})^{n-1} \cdot |aq| && \text{hipótesis inductiva, dos veces} \\
&= (\sqrt{2})^{n-1} \cdot (|pa| + |aq|) && \text{aritmética} \\
&= (\sqrt{2})^{n-1} \cdot \sqrt{2} \cdot |pq| && \text{el lema} \\
&= (\sqrt{2})^{n} \cdot |pq| && \text{aritmética}
\end{aligned}
$$

**Conclusión.** Para todo natural $n$ y todos los puntos, la curva tiene $2^n$ segmentos y mide
$(\sqrt{2})^n$ veces el segmento de `p` a `q`: el largo crece sin límite, aunque la curva quede
siempre cerca del segmento.

::: solucion 6-8-20
:::

**Ambigüedades.** La demostración de B es sobre números reales. `largo-de-curva-c` calcula con
números inexactos, y en general la suma de inexactos redondea; en los niveles pares de la primera
tabla el resultado sale exacto porque cada segmento mide una potencia de 2 y sumar dos inexactos
iguales no redondea. Por eso la última tabla comprueba B sin raíces, con la distancia al cuadrado y
coordenadas exactas: todos los segmentos de nivel $k$ tienen $\frac{L^2}{2^k}$. La regla de la
tercera fila «escribir», $\text{largo}^2 = 2^n L^2$, es la misma que la de B, sin raíces.

**Lo que Verificar no ve.** La primera fila «escribir» acepta `(punto-de-union p q)` además del
punto calculado a mano. Las tablas de pasos no ven si se sabe por qué la hipótesis tiene que valer
para todos los puntos. La última tabla prueba nueve niveles con un par de puntos.

**Referencias.** El ejercicio 3-10-20 escribió `curva-c`, `largo-de-curva-c` y
`segmentos-de-curva-c`, y su alternativa calculaba el largo multiplicando por $\sqrt{2}$ en cada
nivel, que es esta propiedad usada como definición. El ejercicio 6-8-18 tiene otra recurrencia que
duplica; el 6-8-21 cuenta los nodos de un árbol, que es la forma de la recursión de `curva-c`.

## Ejercicio 6-8-21 — Nodos y hojas según la altura {#ejercicio-6-8-21}

**Los casos concretos.** Los árboles completos de altura 0, 1, 2 y 3 tienen 1, 3, 7 y 15 nodos, y
1, 2, 4 y 8 hojas. Un árbol de búsqueda armado con `(5 2 8 1)` tiene altura 2 y 4 nodos, menos que
los 7 de la cota: no es completo. Con la convención de la sección 4.2, el vacío tiene altura $-1$,
y la cota da $2^0 - 1 = 0$ nodos: también vale.

**A. La forma del dato.** Un árbol binario es el vacío, o un nodo con dos hijos que son árboles.
La inducción estructural tiene un caso base, el vacío, y un paso con **dos** hipótesis, una por
hijo, como las dos llamadas recursivas de `cantidad-nodos`.

**Caso base.** `(cantidad-nodos arbol-vacio)` es 0, y $2^{-1+1} - 1 = 0$.

**Paso.** Sea `a` un árbol con hijos `i` y `d`, con las hipótesis para los dos. Por la definición
de `altura`, cada hijo tiene altura a lo sumo $h - 1$, con $h$ igual a `(altura a)`:

$$
\begin{aligned}
\texttt{(cantidad-nodos a)}
&= 1 + \texttt{(cantidad-nodos i)} + \texttt{(cantidad-nodos d)} && \text{definición de cantidad-nodos} \\
&\le 1 + (2^{h_i + 1} - 1) + (2^{h_d + 1} - 1) && \text{hipótesis inductiva, dos veces} \\
&\le 1 + (2^{h} - 1) + (2^{h} - 1) && \text{definición de altura: } h_i, h_d \le h - 1 \\
&= 2^{h+1} - 1 && \text{aritmética}
\end{aligned}
$$

Aquí $h_i$ y $h_d$ son las alturas de los hijos. El tercer renglón es el único que no es una
igualdad: la altura es uno más que la del hijo **más alto**, así que el otro puede ser más bajo, y
de ahí el «a lo sumo». El paso «no vale» de la tabla confunde el máximo con la suma.

**B. El árbol completo.** `arbol-completo-de-altura` recurre sobre $h$ hasta $-1$, así que la
inducción empieza en $-1$, como en «La inducción puede empezar en otro número». Caso base: con
$h = -1$ el árbol es vacío, con $0 = 2^0 - 1$ nodos. Paso, con la hipótesis para $h - 1$:

$$
\begin{aligned}
\texttt{(cantidad-nodos (arbol-completo-de-altura h x))}
&= 1 + 2 \cdot \texttt{(cantidad-nodos (arbol-completo-de-altura (- h 1) x))} && \text{las dos definiciones} \\
&= 1 + 2\,(2^h - 1) && \text{hipótesis inductiva} \\
&= 2^{h+1} - 1 && \text{aritmética}
\end{aligned}
$$

En B no hay dos hipótesis distintas: los dos hijos son el mismo árbol, y una sola alcanza. Es la
demostración de CA-8.10, que CA hace sobre la recurrencia
$\text{nodos}(h) = 2^h + \text{nodos}(h-1)$; con la función que arma el árbol, la recurrencia sale de su definición.

::: solucion 6-8-21
:::

**C. Las fórmulas.** El completo de altura $h$ tiene $2^h$ hojas, el máximo para esa altura: cada
nivel duplica el anterior. La recurrencia del ejemplo de CA dice que un completo es sus hojas más el
completo de una altura menos: $2^h + (2^h - 1) = 2^{h+1} - 1$. Con $m$ hijos por nodo, cada nivel
multiplica por $m$: $m^h$ hojas, y $1 + m + \cdots + m^h = \frac{m^{h+1} - 1}{m - 1}$ nodos, la
suma del ejercicio 6-8-15, que ya está demostrada. Con $m = 2$ vuelve a ser $2^{h+1} - 1$.

**Las alturas mínima y máxima.** Con $n$ nodos, la altura más grande posible es $n - 1$: cada nodo
tiene un solo hijo no vacío, y el árbol es una cadena, como el árbol de búsqueda de una lista ya
ordenada en la sección 4.3. La más chica sale de A: si el árbol tiene altura $h$, entonces
$n \le 2^{h+1} - 1$, es decir, $2^{h+1} > n$; y la altura $h$ alcanza cuando los $n$ nodos entran en
un árbol de altura $h$, pero no en uno de altura $h - 1$, que tiene a lo sumo $2^h - 1$. Así,
$2^h \le n < 2^{h+1}$, y la altura mínima es $\lfloor \log_2 n \rfloor$: con 7 nodos, 2; con 8, 3.
Por eso un árbol de búsqueda balanceado se recorre en una cantidad de pasos del orden de
$\log_2 n$, y uno armado con la lista ordenada, en $n$.

**Ambigüedades.** CA mide la altura de un árbol no vacío, y deja la del vacío sin definir; la
sección 4.2 le da $-1$, y con eso A vale también para el vacío y B empieza en $-1$. «Completo»
aquí es el árbol de CA: todas las hojas a la misma profundidad y cada nodo interno con dos hijos.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con $h = 3$ y $m = 3$: un 40
escrito a mano pasa la última. La tabla final prueba 200 árboles al azar, de a lo sumo 7 nodos, y
doce árboles completos.

**Referencias.** El ★ 6-8-02 suma las potencias de 2, que es la recurrencia de CA resuelta; el
6-8-15 suma las de $m$. El ejercicio 4-2-13 escribió `completo?`; el 6-8-51 demuestra una propiedad
de los árboles rojinegros con la misma inducción estructural.

## Ejercicio 6-8-22 — Invertir {#ejercicio-6-8-22}

**Los casos concretos.** Con `r` igual a `(mar rio lago arroyo)` y `t` igual a `(monte valle)`:

| Expresión | Valor |
|---|---|
| `(reversa (con-ultimo r 'sol))` | `(sol arroyo lago rio mar)` |
| `(cons 'sol (reversa r))` | `(sol arroyo lago rio mar)` |
| `(reversa (concatenada r t))` | `(valle monte arroyo lago rio mar)` |
| `(concatenada (reversa t) (reversa r))` | `(valle monte arroyo lago rio mar)` |
| `(concatenada (reversa r) (reversa t))` | `(arroyo lago rio mar valle monte)` |

La última fila es el error más común en D: las partes se dan vuelta, y además cambian de lugar.

**La forma del dato.** Las cuatro propiedades se demuestran por inducción sobre una lista: `l` en
A, B y C, y la primera, `s`, en D, porque `concatenada` recorre la primera. Todos los casos base
salen de las definiciones:

- A: `(reversa (con-ultimo '() x))` es `(reversa (list x))`, que es `(list x)`, y
  `(cons x (reversa '()))` también es `(list x)`.
- B: `(reversa (reversa '()))` es `(reversa '())`, que es `'()`.
- C: `(con-ultimo '() x)` es `(list x)`, y `(concatenada '() (list x))` también.
- D: `(reversa (concatenada '() t))` es `(reversa t)`, que es `(concatenada (reversa t) '())` por
  el neutro por derecha del ejercicio 6-8-09, y `'()` es `(reversa '())`.

**A, paso.** Con la hipótesis para `r`:

```scheme sin-ejecutar
(reversa (con-ultimo (cons y r) x))
= (reversa (cons y (con-ultimo r x)))          ; definición de con-ultimo
= (con-ultimo (reversa (con-ultimo r x)) y)    ; definición de reversa
= (con-ultimo (cons x (reversa r)) y)          ; hipótesis inductiva
= (cons x (con-ultimo (reversa r) y))          ; definición de con-ultimo
= (cons x (reversa (cons y r)))                ; definición de reversa, de derecha a izquierda
```

**B, paso.** Con la hipótesis `(reversa (reversa r))` igual a `r`:

```scheme sin-ejecutar
(reversa (reversa (cons y r)))
= (reversa (con-ultimo (reversa r) y))    ; definición de reversa
= (cons y (reversa (reversa r)))          ; A, con (reversa r) en el lugar de l
= (cons y r)                              ; hipótesis inductiva
```

Sin A, la demostración de B se traba en el segundo renglón: la hipótesis habla de
`(reversa (reversa r))`, y lo que aparece es la reversa de un `con-ultimo`. Encontrar el lema que
falta y demostrarlo antes es la manera habitual de destrabar una inducción.

**C, paso.** `(con-ultimo (cons y r) x)` es `(cons y (con-ultimo r x))` por la definición, que por
la hipótesis es `(cons y (concatenada r (list x)))`, que es `(concatenada (cons y r) (list x))` por
la definición de `concatenada`, de derecha a izquierda.

**D, paso.** Con la hipótesis para `r`, y C y la asociatividad como propiedades ya probadas:

```scheme sin-ejecutar
(reversa (concatenada (cons y r) t))
= (reversa (cons y (concatenada r t)))                           ; definición de concatenada
= (con-ultimo (reversa (concatenada r t)) y)                     ; definición de reversa
= (con-ultimo (concatenada (reversa t) (reversa r)) y)           ; hipótesis inductiva
= (concatenada (concatenada (reversa t) (reversa r)) (list y))   ; C
= (concatenada (reversa t) (concatenada (reversa r) (list y)))   ; asociatividad (6-8-09)
= (concatenada (reversa t) (con-ultimo (reversa r) y))           ; C, de derecha a izquierda
= (concatenada (reversa t) (reversa (cons y r)))                 ; definición de reversa, de derecha a izquierda
```

**Conclusión.** Las cuatro valen para todo valor `x` y todas las listas.

::: solucion 6-8-22
:::

**Las otras identidades de MacLennan.** Las filas «escribir» comprueban tres más, que se
demuestran con las mismas herramientas:

- **El largo.** `(largo (reversa l))` es `(largo l)`: con el lema
  `(largo (con-ultimo l x))` igual a `(+ (largo l) 1)`, por inducción sobre `l`.
- **El primero y el resto.** Para `l` no vacía, `(car (reversa l))` es `(ultimo l)` y
  `(cdr (reversa l))` es `(reversa (sin-ultimo l))`, con las funciones del ejercicio 3-2-10. Las
  dos salen de escribir `l` como `(con-ultimo (sin-ultimo l) (ultimo l))` y usar A.
- **Una posición.** `(list-ref (reversa l) i)` es `(list-ref l (- (largo l) 1 i))`, para toda
  posición `i` desde 0 y menor que `(largo l)`.
- **La reversa de un `cons`** es la definición misma: `(reversa (cons x l))` es
  `(con-ultimo (reversa l) x)`.
- **La suma y los cuadrados.** `(suma (reversa l))` es `(suma l)`, porque la suma no depende del
  orden (con D y la conmutatividad de `+`), y `(cuadrados (reversa l))` es
  `(reversa (cuadrados l))`, con el lema `(cuadrados (con-ultimo l x))` igual a
  `(con-ultimo (cuadrados l) (* x x))`, como en el ejercicio 6-8-13.

**Ambigüedades.** `ultimo` y `sin-ultimo` piden una lista no vacía, y la identidad de la posición
pide una posición válida. `reversa` da vuelta solo el primer nivel: las propiedades no dicen nada de
las listas que están adentro.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: `(car (reversa r))` da el mismo
`arroyo` que `(ultimo r)`. Las tablas de pasos no ven si se sabría encontrar el lema A sin que el
enunciado lo diera. La tabla final prueba 200 listas y 200 pares.

**Referencias.** La sección 3.3 escribió `reversa` con `con-ultimo` y anunció que dar vuelta dos
veces devuelve la lista. El ejercicio 6-8-41 demuestra que `invertida`, la versión con acumulador
de la sección 3.7, da lo mismo que `reversa`, y usa estas propiedades.

## Ejercicio 6-8-23 — Concatenar con acumulador {#ejercicio-6-8-23}

**Ejemplos primero.** Con los testigos `s` = `(lima)`, `t` = `(higo pomelo mango)` y
`x` = `kiwi`, las dos fases de `(concatenada-iterativa (cons x s) t)` son:

| Fase | Expresión | Valor |
|---|---|---|
| primera: dar vuelta | `(invertida (cons x s))` | `(lima kiwi)` |
| segunda: volcar | `(invertida-sobre '(lima kiwi) t)` | `(kiwi lima higo pomelo mango)` |
| la ley con `cons` | `(cons x (concatenada-iterativa s t))` | `(kiwi lima higo pomelo mango)` |

El primer intento directo se traba enseguida, como muestra MacLennan:

```scheme sin-ejecutar
(concatenada-iterativa (cons x s) t)
= (invertida-sobre (invertida (cons x s)) t)                ; definición de concatenada-iterativa
= (invertida-sobre (invertida-sobre (cons x s) '()) t)      ; definición de invertida
= (invertida-sobre (invertida-sobre s (cons x '())) t)      ; definición de invertida-sobre
```

Ninguna definición avanza: la invertida-sobre de adentro tiene `s`, que no se sabe si es vacía, y
el acumulador ya no es `'()`, así que tampoco sirve una hipótesis sobre `concatenada-iterativa`. Hace
falta un lema sobre las dos fases con un acumulador **cualquiera**, como `producto-por-factorial`
en el texto de la sección.

**A. El lema de las dos fases.** Para todas las listas `s`, `a` y `t`,
`(invertida-sobre (invertida-sobre s a) t)` es `(invertida-sobre a (concatenada s t))`: la primera
fase pone `s` dada vuelta sobre `a`, y la segunda lo endereza otra vez, y deja `a` dada vuelta
adelante. La inducción va sobre `s`, la lista que las dos funciones recorren, y la hipótesis vale
para `r` con **todo** acumulador `a`.

Caso base, `s = '()`:

```scheme sin-ejecutar
(invertida-sobre (invertida-sobre '() a) t)
= (invertida-sobre a t)                          ; definición de invertida-sobre
= (invertida-sobre a (concatenada '() t))        ; definición de concatenada, de derecha a izquierda
```

Paso, `s = (cons y r)`, con la hipótesis inductiva para `r` y cualquier acumulador:

```scheme sin-ejecutar
(invertida-sobre (invertida-sobre (cons y r) a) t)
= (invertida-sobre (invertida-sobre r (cons y a)) t)   ; definición de invertida-sobre
= (invertida-sobre (cons y a) (concatenada r t))       ; hipótesis inductiva, con (cons y a)
= (invertida-sobre a (cons y (concatenada r t)))       ; definición de invertida-sobre
= (invertida-sobre a (concatenada (cons y r) t))       ; definición de concatenada, de derecha a izquierda
```

Por el principio de inducción sobre listas, el lema vale para toda `s`. Si la hipótesis se hubiera
supuesto solo para el `a` fijo del enunciado, el segundo renglón no se podría justificar: la llamada
tiene `(cons y a)`. La fila «no vale» de la tabla es ese error, que pierde `y`.

**B. La ley con `cons`, directamente.** Los dos lados llegan a `(cons x (concatenada s t))`, sin
inducción nueva:

```scheme sin-ejecutar
(concatenada-iterativa (cons x s) t)
= (invertida-sobre (invertida (cons x s)) t)                ; definición de concatenada-iterativa
= (invertida-sobre (invertida-sobre (cons x s) '()) t)      ; definición de invertida
= (invertida-sobre (invertida-sobre s (cons x '())) t)      ; definición de invertida-sobre
= (invertida-sobre (cons x '()) (concatenada s t))          ; el lema A, con a = (cons x '())
= (invertida-sobre '() (cons x (concatenada s t)))          ; definición de invertida-sobre
= (cons x (concatenada s t))                                ; definición de invertida-sobre

(cons x (concatenada-iterativa s t))
= (cons x (invertida-sobre (invertida s) t))                ; definición de concatenada-iterativa
= (cons x (invertida-sobre (invertida-sobre s '()) t))      ; definición de invertida
= (cons x (invertida-sobre '() (concatenada s t)))          ; el lema A, con a = '()
= (cons x (concatenada s t))                                ; definición de invertida-sobre
```

La prueba «directa» pasa por `concatenada`: el lema que la destraba ya habla de ella. Es una pista
de la parte D.

**C. El largo, directamente.** Aquí sí alcanza un lema que no nombra a `concatenada`: para todas
las listas `p` y `t`, `(largo (invertida-sobre p t))` es `(+ (largo p) (largo t))`, por inducción
sobre `p` para todo `t`. Caso base:

```scheme sin-ejecutar
(largo (invertida-sobre '() t))
= (largo t)                                ; definición de invertida-sobre
= (+ 0 (largo t))                          ; aritmética
= (+ (largo '()) (largo t))                ; definición de largo, de derecha a izquierda
```

Paso, `p = (cons y r)`:

```scheme sin-ejecutar
(largo (invertida-sobre (cons y r) t))
= (largo (invertida-sobre r (cons y t)))   ; definición de invertida-sobre
= (+ (largo r) (largo (cons y t)))         ; hipótesis inductiva, con (cons y t)
= (+ (largo r) (+ 1 (largo t)))            ; definición de largo
= (+ (+ 1 (largo r)) (largo t))            ; aritmética
= (+ (largo (cons y r)) (largo t))         ; definición de largo, de derecha a izquierda
```

Y la ley de ML-3.102, usando el lema dos veces:

```scheme sin-ejecutar
(largo (concatenada-iterativa s t))
= (largo (invertida-sobre (invertida s) t))           ; definición de concatenada-iterativa
= (+ (largo (invertida s)) (largo t))                 ; lema del largo, con p = (invertida s)
= (+ (largo (invertida-sobre s '())) (largo t))       ; definición de invertida
= (+ (+ (largo s) (largo '())) (largo t))             ; lema del largo, con t = '()
= (+ (+ (largo s) 0) (largo t))                       ; definición de largo
= (+ (largo s) (largo t))                             ; aritmética
```

**D. La otra estrategia.** El lema A con `a = '()` ya dice todo:

```scheme sin-ejecutar
(concatenada-iterativa s t)
= (invertida-sobre (invertida s) t)                   ; definición de concatenada-iterativa
= (invertida-sobre (invertida-sobre s '()) t)         ; definición de invertida
= (invertida-sobre '() (concatenada s t))             ; el lema A, con a = '()
= (concatenada s t)                                   ; definición de invertida-sobre
```

Como las dos funciones dan el mismo valor con los mismos argumentos, una se puede cambiar por la
otra en cualquier expresión (la transparencia referencial de la sección 2.7). Toda igualdad entre
valores demostrada para `concatenada` vale para `concatenada-iterativa`: la ley con `cons` es la
definición de `concatenada`, el largo es el ★ 6-8-01, y la asociatividad y el neutro son el
ejercicio 6-8-09. Lo que **no** se hereda es lo que habla del proceso: la posición de cola, la
cantidad de `cons` (la iterativa hace el doble, ejercicio 3-10-29) y la memoria que ocupa. Es
justamente en lo que la iterativa quería ser distinta, y es la pista de MacLennan: una prueba de
igualdad de valores no ve cuánto cuesta llegar al valor.

::: solucion 6-8-23
:::

**Ambigüedades del enunciado.** «Directamente» no puede querer decir «sin lemas»: la definición
iterativa no tiene una ecuación para `(cons x s)` que se pueda usar sin inducción. Se entiende como
«sin pasar por el resultado de la parte D». Las propiedades valen para listas propias; con un `l1`
que no es una lista, las dos concatenaciones fallan de maneras distintas.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos: una
respuesta con otra forma y el mismo valor pasa. Las tablas tampoco ven si se sabría encontrar el
lema A, que es la parte difícil.

**Referencias.** `invertida-sobre` e `invertida` son del ejercicio 3-7-01, y
`concatenada-iterativa` y su cuenta de `cons`, del 3-10-29. El ejercicio 6-8-41 demuestra que
`invertida` y `reversa` dan lo mismo, con un lema del mismo estilo: un enunciado para todo
acumulador.

## Ejercicio 6-8-24 — Tuplas iguales {#ejercicio-6-8-24}

**Ejemplos primero.** Con tuplas de tres componentes, los dos lados de la propiedad:

| `u` | `v` | `(iguales? u v)` | `(and (eqv? u1 v1) (eqv? u2 v2) (eqv? u3 v3))` |
|---|---|---|---|
| `(3 mate 7)` | `(3 mate 7)` | `#t` | `(and #t #t #t)`, `#t` |
| `(3 mate 7)` | `(3 mate 8)` | `#f` | `(and #t #t #f)`, `#f` |
| `(4 mate 7)` | `(3 mate 7)` | `#f` | `(and #f #t #t)`, `#f` |

Los dos lados son booleanos: decir que son iguales es decir que uno es verdadero si y solo si lo
es el otro, la frase de MacLennan.

**La forma del dato.** El lado derecho tiene una comparación por componente, así que la
propiedad habla de $n$, la cantidad de componentes. Una tupla de $n$ componentes, con $n$ mayor que
0, es el `cons` de su primera componente y de una tupla de $n - 1$: la inducción sobre $n$ es,
otra vez, la de las listas, como en «`largo` cuenta los elementos» del texto. La recursión de
`iguales?` baja por las dos listas a la vez, y por eso el paso pide las dos tuplas con un `cons`.

**Caso base, $n = 0$.** Hay una sola tupla de cero componentes, la lista vacía, y la conjunción
de ninguna comparación es `(and)`, que vale `#t`:

```scheme sin-ejecutar
(iguales? '() '())
= #t                 ; definición de iguales?, primera cláusula
= (and)              ; definición de and, de derecha a izquierda
```

**Paso.** Sea $n$ mayor que 0, y las tuplas `(cons x1 r)` y `(cons y1 q)`, con
`r = (list x2 … xn)` y `q = (list y2 … yn)`. La hipótesis inductiva es
`(iguales? r q) = (and (eqv? x2 y2) … (eqv? xn yn))`:

```scheme sin-ejecutar
(iguales? (cons x1 r) (cons y1 q))
= (if (eqv? x1 y1) (iguales? r q) #f)                    ; definición de iguales?
= (and (eqv? x1 y1) (iguales? r q))                      ; definición de and
= (and (eqv? x1 y1) (and (eqv? x2 y2) … (eqv? xn yn)))   ; hipótesis inductiva
= (and (eqv? x1 y1) (eqv? x2 y2) … (eqv? xn yn))         ; definición de and
```

**Conclusión.** Por inducción sobre $n$, la propiedad vale para todas las tuplas de cualquier
cantidad de componentes.

El primer renglón usa las cuatro cláusulas del `cond`: las dos primeras fallan porque ninguna
lista está vacía, y las dos últimas son ese `if`. La equivalencia entre `(if a b #f)` y
`(and a b)` es la que R5RS usa para definir `and` en su sección 7.3.

::: solucion 6-8-24
:::

**La versión que se traba.** Una tentación es comparar los restos con `eqv?`, como la primera
componente. `(eqv? r q)` no pregunta si las dos listas tienen los mismos elementos, sino si son el
mismo par en la memoria (sección 3.6): dos tuplas armadas por separado darían `#f` aunque sean
iguales. Con esa fila, la demostración «probaría» algo falso.

**Ambigüedades del enunciado.** La propiedad solo habla de tuplas del mismo largo: con largos
distintos, `iguales?` da `#f`, y el lado derecho ni siquiera se puede escribir, porque no hay una
comparación por cada componente. Las componentes son átomos, que se comparan con `eqv?`, como en
el ejercicio 3-6-03; con componentes que son listas, la igualdad de MacLennan pide comparar cada
componente con su propia igualdad, y la propiedad vale con `equal?` en el lugar de `eqv?`.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos, y aquí dos de
los valores son booleanos o un número chico: un `#f` escrito directamente pasa la primera. Lo que
cuenta es escribir la conjunción.

**Referencias.** `iguales?` es la del ejercicio 3-6-03; el ejercicio 6-8-08 demuestra con más
detalle que cumple su especificación, en las dos direcciones. Las tuplas como listas de largo fijo
son los registros de la sección 4.1.

## Ejercicio 6-8-25 — Agregar, quitar y diferencia {#ejercicio-6-8-25}

**Ejemplos primero.** Con los testigos `s` = `(2 5 8)`, `t` = `(5 9)` y `u` = `(8 9 4)`:

| Expresión | Valor |
|---|---|
| `(interseccion t u)` | `(9)` |
| `(diferencia s (interseccion t u))` | `(2 5 8)` |
| `(union (diferencia s t) (diferencia s u))` | `(8 2 5)` |
| `(interseccion (diferencia s t) (diferencia s u))` | `(2)` |

Las dos primeras uniones de la ley de De Morgan son listas distintas y el mismo conjunto: por eso
las igualdades se comparan con `conjuntos-iguales?`, y la tercera, la que cambia la unión por una
intersección, ya muestra que esa variante es falsa.

**La idea: comparar elementos.** Dos conjuntos son iguales si tienen los mismos elementos. Para
demostrar que dos expresiones dan el mismo conjunto, alcanza con tomar un `y` cualquiera y ver que
`(pertenece? y …)` da lo mismo en los dos lados. Cada operación tiene una ley que dice cuándo `y`
pertenece a su resultado, y que los ejercicios 6-8-05 (la de `agregado`) y 6-8-26 (las demás) demuestran
por inducción para el prototipo:

```scheme sin-ejecutar
(pertenece? y '())               = #f
(pertenece? y (agregado x a))    = (or (equal? x y) (pertenece? y a))
(pertenece? y (union a b))       = (or (pertenece? y a) (pertenece? y b))
(pertenece? y (interseccion a b)) = (and (pertenece? y a) (pertenece? y b))
(pertenece? y (diferencia a b))  = (and (pertenece? y a) (not (pertenece? y b)))
```

Con estas leyes, cada ley de los conjuntos se vuelve una ley de los booleanos, que se justifica
con la «aritmética» de `and`, `or` y `not`. Es el camino de MacLennan: las leyes salen de las
ecuaciones de la especificación, sin mirar cómo están hechas las listas.

**A. Agregar nunca da el vacío.** Aquí sí se mira la definición, con un caso por rama del `if`:

```scheme sin-ejecutar
; si x pertenece a s:
(null? (agregado x s))
= (null? s)                ; definición de agregado
= #f                       ; definición de pertenece?: (pertenece? x '()) es #f, y x pertenece a s

; si x no pertenece a s:
(null? (agregado x s))
= (null? (cons x s))       ; definición de agregado
= #f                       ; definición de null?
```

Por eso `(conjuntos-iguales? '() (agregado x s))` es siempre `#f`: `x` pertenece al agregado y no
al vacío.

**B. Las leyes de la diferencia.** Las ocho de MacLennan valen; cada una sale de las leyes de la
pertenencia en dos o tres renglones:

- $s \setminus s$: `(and (pertenece? y s) (not (pertenece? y s)))` es `#f`, como en `'()`.
- `'()` con intersección y diferencia, y `'()` con unión: por la primera cláusula de cada
  definición; `(diferencia s '())` es `s` porque `(not (pertenece? y '()))` es `#t`.
- $s \setminus (t \cup u) = (s \setminus t) \setminus u$: los dos lados son
  `(and (pertenece? y s) (not (pertenece? y t)) (not (pertenece? y u)))`, por De Morgan.
- $s \cap (t \setminus u) = (s \cap t) \setminus u$, $(s \cup t) \setminus u$ y
  $(s \cap t) \setminus u$: asociativa, distributiva y conmutativa del `and` y del `or`.

Las tres que no valen confunden la unión con la intersección o conmutan la diferencia; los
testigos dan un contraejemplo de cada una.

**C. De Morgan.** Para todo `y`:

```scheme sin-ejecutar
(pertenece? y (diferencia s (interseccion t u)))
= (and (pertenece? y s) (not (pertenece? y (interseccion t u))))                 ; pertenencia a una diferencia
= (and (pertenece? y s) (not (and (pertenece? y t) (pertenece? y u))))          ; pertenencia a una intersección
= (and (pertenece? y s) (or (not (pertenece? y t)) (not (pertenece? y u))))     ; De Morgan de los booleanos
= (or (and (pertenece? y s) (not (pertenece? y t)))
      (and (pertenece? y s) (not (pertenece? y u))))                            ; distributiva
= (or (pertenece? y (diferencia s t)) (pertenece? y (diferencia s u)))          ; pertenencia a una diferencia
= (pertenece? y (union (diferencia s t) (diferencia s u)))                      ; pertenencia a una unión
```

**D. Agregar y unir.** Para todo `y`, con la asociativa del `or`:

```scheme sin-ejecutar
(pertenece? y (union (agregado x s) t))
= (or (pertenece? y (agregado x s)) (pertenece? y t))          ; pertenencia a una unión
= (or (or (equal? x y) (pertenece? y s)) (pertenece? y t))     ; pertenencia a un agregado
= (or (equal? x y) (or (pertenece? y s) (pertenece? y t)))     ; asociativa del or
= (or (equal? x y) (pertenece? y (union s t)))                 ; pertenencia a una unión
= (pertenece? y (agregado x (union s t)))                      ; pertenencia a un agregado
```

Como listas, los dos lados pueden diferir en el orden: `union` del prototipo agrega los elementos
de su primer argumento de a uno, y cada `agregado` pone el nuevo adelante.

**E. Agregar y cortar.** Los dos casos comparten el comienzo:

```scheme sin-ejecutar
(pertenece? y (interseccion (agregado x s) t))
= (and (pertenece? y (agregado x s)) (pertenece? y t))                       ; intersección
= (and (or (equal? x y) (pertenece? y s)) (pertenece? y t))                  ; agregado
= (or (and (equal? x y) (pertenece? y t)) (and (pertenece? y s) (pertenece? y t))) ; distributiva
= (or (and (equal? x y) (pertenece? y t)) (pertenece? y (interseccion s t)))      ; intersección
```

Si `x` no pertenece a `t`, el primer `and` es `#f` (si `y` es `x`, falla la segunda condición; si
no, la primera), y queda la pertenencia a `(interseccion s t)`. Si `x` pertenece a `t`, el primer
`and` es `(equal? x y)`, y queda la pertenencia a `(agregado x (interseccion s t))`.

**ML-4.13, en la solución.** Agregar `x` después de quitarlo da lo mismo que agregarlo:

```scheme sin-ejecutar
(pertenece? y (agregado x (diferencia s (agregado x '()))))
= (or (equal? x y) (and (pertenece? y s) (not (pertenece? y (agregado x '())))))  ; agregado y diferencia
= (or (equal? x y) (and (pertenece? y s) (not (or (equal? x y) #f))))            ; agregado y vacío
= (or (equal? x y) (and (pertenece? y s) (not (equal? x y))))                    ; aritmética
= (or (equal? x y) (pertenece? y s))                                             ; aritmética: a o (b y no a) es a o b
= (pertenece? y (agregado x s))                                                  ; agregado
```

La última fila de la tabla final lo comprueba en 100 casos.

::: solucion 6-8-25
:::

**Ambigüedades del enunciado.** MacLennan escribe $S = T$ como igualdad de conjuntos; aquí,
`(conjuntos-iguales? S T)`. Con `equal?` muchas de las leyes serían falsas, solo por el orden. Las
leyes valen para conjuntos, listas sin repetidos: con repetidos, `cardinal` deja de ser el largo,
pero las leyes de la pertenencia siguen valiendo. En E, «si x pertenece a t» se decide con
`pertenece?`, que compara con `equal?`.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos, y la tabla B
solo pide decir qué vale: no ve si se sabría demostrarlo. La «aritmética» de los booleanos se da por
buena, como la de los números en el texto de la sección.

**Referencias.** El prototipo es el del ejercicio 3-8-16; `conjuntos-iguales?` es la del ejemplo
3-8-interseccion. Las leyes de la pertenencia son el contrato que demuestran el 6-8-05 y el 6-8-26; el 6-8-37,
el 6-8-38 y el 6-8-39 siguen con más leyes de conjuntos.

## Ejercicio 6-8-26 — El prototipo de conjuntos cumple su contrato {#ejercicio-6-8-26}

**Ejemplos primero.** Con `a` = `(3 6 1)` y `b` = `(6 2 3)`, para cada `y` los dos lados de los
contratos coinciden:

| `y` | `(pertenece? y (interseccion a b))` | `(and (pertenece? y a) (pertenece? y b))` | `(pertenece? y (diferencia a b))` |
|---|---|---|---|
| 3 | `#t` | `#t` | `#f` |
| 1 | `#f` | `#f` | `#t` |
| 2 | `#f` | `#f` | `#f` |

**La forma del dato.** «La inducción recapitula la recursión», dice MacLennan: `interseccion` y
`diferencia` recorren `a`, y su demostración es por inducción sobre `a`, con un caso por cada
cláusula del `cond`. El cardinal y el subconjunto no necesitan inducción nueva: alcanza con las
ramas del `if` de `agregado`, porque el contrato está escrito con `agregado`.

**A. El cardinal.** Un caso por ecuación:

```scheme sin-ejecutar
(cardinal '())
= (length '())               ; definición de cardinal
= 0                          ; definición de length

; si x pertenece a s:
(cardinal (agregado x s))
= (cardinal s)               ; definición de agregado

; si x no pertenece a s:
(cardinal (agregado x s))
= (cardinal (cons x s))      ; definición de agregado
= (length (cons x s))        ; definición de cardinal
= (+ 1 (length s))           ; definición de length
= (+ 1 (cardinal s))         ; definición de cardinal
```

El cardinal es el largo **porque** agregado no repite: con `agregado-con-repetidos`, de la sección
3.8, la segunda ecuación fallaría, como mostró la lista `(rojo azul rojo)`.

**B. La intersección.** El caso base y el caso que hace MacLennan, cuando el primero de `a` no
pertenece a `b`:

```scheme sin-ejecutar
(pertenece? y (interseccion '() b))
= (pertenece? y '())                                                ; definición de interseccion
= (and (pertenece? y '()) (pertenece? y b))                         ; los dos son #f

; a = (cons z r), z no pertenece a b:
(pertenece? y (interseccion (cons z r) b))
= (pertenece? y (interseccion r b))                                 ; definición de interseccion
= (and (pertenece? y r) (pertenece? y b))                           ; hipótesis inductiva

(and (pertenece? y (cons z r)) (pertenece? y b))
= (and (or (equal? z y) (pertenece? y r)) (pertenece? y b))         ; definición de pertenece?
= (or (and (equal? z y) (pertenece? y b)) (and (pertenece? y r) (pertenece? y b))) ; distributiva
= (and (pertenece? y r) (pertenece? y b))                           ; z no está en b: el primer and es #f
```

El caso que falta, cuando `z` pertenece a `b` (ML-4.34):

```scheme sin-ejecutar
(pertenece? y (interseccion (cons z r) b))
= (pertenece? y (cons z (interseccion r b)))                        ; definición de interseccion
= (or (equal? z y) (pertenece? y (interseccion r b)))               ; definición de pertenece?
= (or (equal? z y) (and (pertenece? y r) (pertenece? y b)))         ; hipótesis inductiva

(and (pertenece? y (cons z r)) (pertenece? y b))
= (or (and (equal? z y) (pertenece? y b)) (and (pertenece? y r) (pertenece? y b))) ; como arriba
= (or (equal? z y) (and (pertenece? y r) (pertenece? y b)))         ; z está en b: si y es z, también
```

**C. La diferencia** es la intersección con la condición sobre `b` negada, y su demostración
tiene la misma forma: en el caso base los dos lados son `#f`; si `z` pertenece a `b`, `z` se
descarta y `(and (equal? z y) (not (pertenece? y b)))` es `#f`; si no pertenece, `z` se queda y ese
`and` es `(equal? z y)`. La tabla tiene cada renglón.

**D. El subconjunto.** Con `x` fuera de `s`, `(agregado x s)` es `(cons x s)`, y la definición de
`subconjunto?` sobre un `cons` es justo el contrato. Con `x` en `s`, `(agregado x s)` es `s`, y hace
falta un lema: **si `x` pertenece a `s` y `(subconjunto? s t)` es `#t`, entonces `x` pertenece a
`t`.** Se demuestra por inducción sobre `s`. Si `s` es `'()`, `x` no pertenece a `s` y no hay nada
que demostrar. Si `s` es `(cons w q)`, `(subconjunto? s t)` dice que `w` pertenece a `t` y que `q`
está incluido en `t`; `x` pertenece a `s`, así que es `w`, y entonces está en `t`, o pertenece a
`q`, y entonces está en `t` por la hipótesis inductiva. Con el lema,
`(and (pertenece? x t) (subconjunto? s t))` es `(subconjunto? s t)`: si el segundo es `#t`, el
primero también.

::: solucion 6-8-26
:::

**La versión que se traba.** En la diferencia, si se aplica la hipótesis y se olvida la
condición `(not (pertenece? y b))`, el paso «demuestra» que la diferencia tiene todos los elementos
de `a`. Los testigos lo descubren: 6 está en `r` y en `b`, y no está en la diferencia.

**Ambigüedades del enunciado.** MacLennan escribe la unión con su concatenación, que deja
repetidos, y demuestra el contrato remitiendo al ejercicio 3.19; aquí la unión es la del
prototipo, con `agregado`, y el modelo usa la ley de `agregado` del ejercicio 6-8-05. Los contratos
hablan de conjuntos: con listas con repetidos, los de pertenencia siguen valiendo, pero el del
cardinal no.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos; la tabla del
subconjunto acepta el lema como «propiedad ya probada», y su demostración está solo en esta página.

**Referencias.** El prototipo es el del ejercicio 3-8-16. Estos contratos son lo que usa el
ejercicio 6-8-25 para demostrar leyes de los conjuntos sin mirar las listas, y el 6-8-38 compara
tres definiciones de subconjunto.

## Ejercicio 6-8-27 — Leyes de las tablas {#ejercicio-6-8-27}

**Ejemplos primero.** Con `f` = `((ana . 3) (beto . 7) (ceci . 5))`:

| Expresión | Valor |
|---|---|
| `(sobrescrita 'beto 9 f)` | `((ana . 3) (beto . 9) (ceci . 5))` |
| `(sobrescrita 'dora 1 f)` | `((ana . 3) (beto . 7) (ceci . 5) (dora . 1))` |
| `(valor-de 'ceci (sobrescrita 'beto 9 f) 0)` | `5` |
| `(extendida 'ana 1 (extendida 'beto 2 f))` | `((ana . 1) (beto . 2) (ana . 3) (beto . 7) (ceci . 5))` |

La última tabla tiene pares tapados, pero como función es la misma que `f` con ana en 1 y beto en
2, y la misma que se obtiene extendiendo en el otro orden. Por eso las leyes de tablas se enuncian
con `valor-de`, clave por clave, salvo cuando dicen «como listas».

**La forma del dato.** `sobrescrita` y `valor-de` recorren la tabla par por par, como una lista:
la inducción es sobre `f`, con el caso `'()` y el caso `(cons (cons k v) r)`. La definición de
`sobrescrita` tiene dos cláusulas para el `cons`, según `k` sea `x` o no, y la demostración tiene
los mismos dos casos.

**A. El valor después de sobrescribir.** El caso base:

```scheme sin-ejecutar
(valor-de z (sobrescrita x y '()) d)
= (valor-de z (list (cons x y)) d)               ; definición de sobrescrita
= (if (equal? x z) y (valor-de z '() d))         ; definición de valor-de
```

Si `k` es `x`, sin hipótesis inductiva:

```scheme sin-ejecutar
(valor-de z (sobrescrita x y (cons (cons x v) r)) d)
= (valor-de z (cons (cons x y) r) d)                        ; definición de sobrescrita
= (if (equal? x z) y (valor-de z r d))                      ; definición de valor-de

(if (equal? x z) y (valor-de z (cons (cons x v) r) d))
= (if (equal? x z) y (if (equal? x z) v (valor-de z r d)))  ; definición de valor-de
= (if (equal? x z) y (valor-de z r d))                      ; el if de adentro ya sabe que x no es z
```

Si `k` no es `x`:

```scheme sin-ejecutar
(valor-de z (sobrescrita x y (cons (cons k v) r)) d)
= (valor-de z (cons (cons k v) (sobrescrita x y r)) d)      ; definición de sobrescrita
= (if (equal? k z) v (valor-de z (sobrescrita x y r) d))    ; definición de valor-de
= (if (equal? k z) v (if (equal? x z) y (valor-de z r d)))  ; hipótesis inductiva
= (if (equal? x z) y (if (equal? k z) v (valor-de z r d)))  ; k no es x: el orden no importa
= (if (equal? x z) y (valor-de z (cons (cons k v) r) d))    ; definición de valor-de
```

Las dos leyes de MacLennan, ML-4.70 a y b, son los dos casos del `if`: con `z` igual a `x`, el
valor es `y`; con otra clave, el de antes.

**B. Sobrescribir dos veces.** La demostración es la misma recorrida, pero la igualdad es entre
listas:

```scheme sin-ejecutar
(sobrescrita x u (sobrescrita x y '()))
= (sobrescrita x u (list (cons x y)))            ; definición de sobrescrita
= (list (cons x u))                              ; definición de sobrescrita
= (sobrescrita x u '())                          ; definición de sobrescrita

; k es x:
(sobrescrita x u (sobrescrita x y (cons (cons x v) r)))
= (sobrescrita x u (cons (cons x y) r))          ; definición de sobrescrita
= (cons (cons x u) r)                            ; definición de sobrescrita
= (sobrescrita x u (cons (cons x v) r))          ; definición de sobrescrita

; k no es x:
(sobrescrita x u (sobrescrita x y (cons (cons k v) r)))
= (sobrescrita x u (cons (cons k v) (sobrescrita x y r)))   ; definición de sobrescrita
= (cons (cons k v) (sobrescrita x u (sobrescrita x y r)))   ; definición de sobrescrita
= (cons (cons k v) (sobrescrita x u r))                     ; hipótesis inductiva
= (sobrescrita x u (cons (cons k v) r))                     ; definición de sobrescrita
```

**C. Extender en otro orden.** Con la definición de `extendida` y la de `valor-de`, para cualquier
tabla `g`, `(valor-de z (extendida x y g) d)` es `(if (equal? x z) y (valor-de z g d))`. Dos veces:

```scheme sin-ejecutar
(valor-de z (extendida x y (extendida w u f)) d)
= (if (equal? x z) y (if (equal? w z) u (valor-de z f d)))
= (if (equal? w z) u (if (equal? x z) y (valor-de z f d)))   ; x no es w
= (valor-de z (extendida w u (extendida x y f)) d)
```

Como listas, las dos tablas son distintas: el orden de los pares cambia. Si `x` es `w`, gana el
par de adelante, y la ley no vale.

**D. Las demás leyes.** Cada una sale de las definiciones con la misma clase de razonamiento. Las
que no valen confunden «como listas» con «como funciones», o se olvidan de los pares tapados: con
`((beto . 1) (beto . 2))`, quitar beto deja ver el 2, y una tabla escrita con claves repetidas da el
valor del primer par.

::: solucion 6-8-27
:::

**Ambigüedades del enunciado.** MacLennan especifica las tablas como funciones finitas, donde
aplicar a una clave que no está es un error; el curso devuelve un valor por omisión, `d`, y las
leyes lo llevan como un argumento más. Su `overl` quita y extiende adelante, como
`sobrescrita-adelante` del ejemplo 3-9-actualizar; `sobrescrita` reemplaza en el lugar, y las
leyes valen igual como funciones. «Sin pares tapados» es la condición de MacLennan de que cada clave
aparezca una vez (sus tablas se arman con `exten` solo para claves nuevas).

**Lo que Verificar no ve.** La tabla D solo pide decir qué vale, sin la demostración; las filas
«escribir» comparan valores sobre los testigos.

**Referencias.** Las operaciones son las del ejemplo 3-9-actualizar, y `restringida-a`, del
ejercicio 3-9-28. El 6-8-28 sigue con el recorrido y la inversa; el 6-8-40 demuestra leyes de
`assoc` y de la cremallera.

## Ejercicio 6-8-28 — Recorrido e inversa de una tabla {#ejercicio-6-8-28}

**Ejemplos primero.** Con `t` = `((a . 1) (b . 2) (c . 1))`, `g` = `((ana . 7) (beto . 3))` y
`f` = `((3 . 13) (7 . 17))`:

| Expresión | Valor |
|---|---|
| `(valores t)` | `(1 2 1)` |
| `(recorrido t)` | `(1 2)` |
| `(invertidos (invertidos t))` | `((a . 1) (b . 2) (c . 1))` |
| `(compuesta f g)` | `((ana . 17) (beto . 13))` |
| `(invertidos (compuesta f g))` | `((17 . ana) (13 . beto))` |
| `(compuesta (invertidos g) (invertidos f))` | `((13 . beto) (17 . ana))` |

Las dos últimas tienen los mismos pares en otro orden: la ley de la composición se demuestra como
igualdad de conjuntos de pares, no de listas.

**A. El recorrido.** La inducción es sobre la cantidad de pares, como en «`largo` cuenta los
elementos», del texto. Con `(list)`, la tabla vacía, `(valores (list))` es `'()`. En el paso:

```scheme sin-ejecutar
(valores (list (cons x1 y1) (cons x2 y2) … (cons xn yn)))
= (cons y1 (valores (list (cons x2 y2) … (cons xn yn))))   ; definición de valores
= (cons y1 (list y2 … yn))                                 ; hipótesis inductiva
= (list y1 y2 … yn)                                        ; notación de listas
```

Entonces `(recorrido (list (cons x1 y1) … (cons xn yn)))` es `(sin-repetidos (list y1 … yn))`, por
la definición de `recorrido`, y `sin-repetidos` da el conjunto de los elementos de su lista: el
$\{y_1, \ldots, y_n\}$ de MacLennan. No es `(list y1 … yn)`: si dos claves tienen el mismo valor,
el recorrido lo tiene una vez.

**B. Dar vuelta dos veces.**

```scheme sin-ejecutar
(invertidos (invertidos '()))
= (invertidos '())                                   ; definición de invertidos
= '()                                                ; definición de invertidos

(invertidos (invertidos (cons (cons k v) r)))
= (invertidos (cons (cons v k) (invertidos r)))      ; definición de invertidos
= (cons (cons k v) (invertidos (invertidos r)))      ; definición de invertidos
= (cons (cons k v) r)                                ; hipótesis inductiva
```

La demostración no usó que la tabla fuera inyectiva: vale para cualquier lista de pares. MacLennan
pide inyectividad porque su `inv` tiene que dar una tabla; `invertidos` siempre da una lista de
pares, aunque tenga claves repetidas.

**C. Un par dado vuelta.** En el paso, con la hipótesis para `r`:

```scheme sin-ejecutar
(pertenece? (cons c a) (invertidos (cons (cons k v) r)))
= (pertenece? (cons c a) (cons (cons v k) (invertidos r)))                     ; definición de invertidos
= (or (equal? (cons v k) (cons c a)) (pertenece? (cons c a) (invertidos r)))   ; definición de pertenece?
= (or (equal? (cons v k) (cons c a)) (pertenece? (cons a c) r))                ; hipótesis inductiva
= (or (equal? (cons k v) (cons a c)) (pertenece? (cons a c) r))                ; definición de equal?
= (pertenece? (cons a c) (cons (cons k v) r))                                  ; definición de pertenece?
```

**D. La inversa de una composición.** Con `f` y `g` inyectivas y sin pares tapados, un par
`(a . c)` está en `(compuesta f g)` si y solo si hay un `b` con `(a . b)` en `g` y `(b . c)` en `f`:
`compuesta` recorre `g`, y para cada `(a . b)` cuyo `b` es clave de `f` pone `(a . (valor-de b f #f))`.
Por C, `(c . a)` está en `(invertidos (compuesta f g))` si y solo si `(a . c)` está en la compuesta,
es decir, si hay un `b` con `(a . b)` en `g` y `(b . c)` en `f`; y por C otra vez, si y solo si hay un
`b` con `(c . b)` en `(invertidos f)` y `(b . a)` en `(invertidos g)`, que es estar en
`(compuesta (invertidos g) (invertidos f))`. La inyectividad hace falta para que `(invertidos f)` y
`(invertidos g)` sean tablas sin pares tapados, y así `compuesta` las pueda recorrer con `valor-de`.
Las claves de `g` cuyo valor no es clave de `f` quedan afuera de los dos lados por igual: la
respuesta a la pregunta de MacLennan es que la ley sigue valiendo, con la composición como la define
`compuesta`.

::: solucion 6-8-28
:::

**Ambigüedades del enunciado.** El rango de MacLennan es un conjunto; `recorrido` lo representa
como una lista sin repetidos, en el orden de la primera aparición. `inv` de MacLennan solo está
definida para tablas inyectivas; el curso tiene `tabla-inversa`, que da `#f` si no lo es, e
`invertidos`, que da vuelta los pares sin preguntar: las demostraciones usan `invertidos`, y para
una tabla inyectiva las dos dan lo mismo.

**Lo que Verificar no ve.** La tabla D no ve la demostración de la composición, que está solo en
esta página; las filas «escribir» comparan valores sobre los testigos.

**Referencias.** `valores` y `recorrido` son del ejercicio 3-9-28; `compuesta`, `invertidos` y
`tabla-inversa`, del 3-9-29. La inversa como relación está en el ejemplo 3-9-relaciones.

## Ejercicio 6-8-29 — Leyes de map {#ejercicio-6-8-29}

**Ejemplos primero.** Con `doble` y `sucesor`, `s` = `(5 2)` y `t` = `(7)`:

| Expresión | Valor |
|---|---|
| `(mapeo doble (concatenada s t))` | `(10 4 14)` |
| `(concatenada (mapeo doble s) (mapeo doble t))` | `(10 4 14)` |
| `(mapeo doble (mapeo sucesor s))` | `(12 6)` |
| `(mapeo (componer doble sucesor) s)` | `(12 6)` |
| `(mapeo (componer sucesor doble) s)` | `(11 5)` |

**La forma del dato.** `mapeo` y `concatenada` recorren la primera lista, así que las inducciones
van sobre la lista que recorren: `s` en B, `l` en C. `f` y `g` quedan fijas, como en «`mapeo`
conserva el largo», del texto.

**A. Mapear la vacía.** Con `l = '()`, los dos lados son `(null? '())`, por la definición de
`mapeo`. Con `l = (cons x r)`, `(mapeo f l)` es `(cons (f x) (mapeo f r))`, un par: los dos lados
son `#f`. No hace falta la hipótesis: `null?` solo mira la primera capa.

**B. Mapear una concatenación.**

```scheme sin-ejecutar
(mapeo f (concatenada '() t))
= (mapeo f t)                                            ; definición de concatenada
= (concatenada '() (mapeo f t))                          ; definición de concatenada
= (concatenada (mapeo f '()) (mapeo f t))                ; definición de mapeo

(mapeo f (concatenada (cons x r) t))
= (mapeo f (cons x (concatenada r t)))                   ; definición de concatenada
= (cons (f x) (mapeo f (concatenada r t)))               ; definición de mapeo
= (cons (f x) (concatenada (mapeo f r) (mapeo f t)))     ; hipótesis inductiva
= (concatenada (cons (f x) (mapeo f r)) (mapeo f t))     ; definición de concatenada
= (concatenada (mapeo f (cons x r)) (mapeo f t))         ; definición de mapeo
```

**C. Mapear dos veces.**

```scheme sin-ejecutar
(mapeo f (mapeo g '()))
= (mapeo f '())                                          ; definición de mapeo
= '()                                                    ; definición de mapeo
= (mapeo (componer f g) '())                             ; definición de mapeo

(mapeo f (mapeo g (cons x r)))
= (mapeo f (cons (g x) (mapeo g r)))                     ; definición de mapeo
= (cons (f (g x)) (mapeo f (mapeo g r)))                 ; definición de mapeo
= (cons (f (g x)) (mapeo (componer f g) r))              ; hipótesis inductiva
= (cons ((componer f g) x) (mapeo (componer f g) r))     ; definición de componer
= (mapeo (componer f g) (cons x r))                      ; definición de mapeo
```

**Para qué sirve.** El lado izquierdo recorre la lista dos veces y arma una lista intermedia, la
de las imágenes de `g`, que después se tira; el derecho la recorre una vez. Un compilador que conoce
la ley puede cambiar uno por el otro sin cambiar el valor: es una optimización que solo se puede
hacer porque `f` y `g` no tienen efectos (sección 2.7). Es lo que hizo la solución del ejercicio
5-5-14 con `(map (componer reverse g) l)`.

**Los límites.** Los dos lados aplican `g` a cada elemento y `f` a cada resultado, pero en otro
orden: el izquierdo, todas las `g` primero; el derecho, `f` y `g` alternadas. Si alguna no
termina o da error en algún elemento, los dos lados fallan; el error que se ve puede ser otro.

**D. Dónde está definido cada lado.** MacLennan pide comparar los dominios de las identidades de
`map` con `first`, `rest` y la posición. En Scheme, `(car (mapeo f l))` necesita que `f` termine en
**todos** los elementos, porque `mapeo` arma la lista entera antes de que `car` elija; `(f (car l))`
solo en el primero. La tabla de `doce-sobre` lo muestra con un 0 al final. Cuando los dos lados
están definidos, valen lo mismo: con `l = (cons x r)`, `(car (mapeo f l))` es
`(car (cons (f x) (mapeo f r)))`, que es `(f x)`, por la definición de `mapeo` y la ley del `car`. Es
la ley «primero después de `map f` es `f` después de primero» del ejercicio 5-5-19. Con evaluación
perezosa, como en Haskell (sección 6.2), los dominios coinciden: `head (map f l)` solo calcula
`f` en el primero.

La cuarta identidad de MacLennan, con su `indsubst`, dice que mapear y después reemplazar en una
posición por `(f x)` es reemplazar `x` y después mapear; se demuestra como B, por inducción sobre la
lista, con el reemplazo en una posición del ejercicio 6-8-11.

::: solucion 6-8-29
:::

**Ambigüedades del enunciado.** «Para toda `f`» quiere decir para toda `f` que termina en los
elementos de la lista; con una `f` que no termina, los dos lados son $\bot$ y la igualdad pierde
sentido, como dice el texto de la sección. `mapeo` es la de un argumento; para `map` de R5RS con
varias listas valen leyes parecidas, con listas del mismo largo.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos: una respuesta
que escribe la lista `(12 6)` a mano pasa la segunda.

**Referencias.** `mapeo` es la del ejemplo 6-8-listas, de la sección 5.1, y `componer`, la de la
5.5. Cumple la promesa de los ejercicios 5-5-14 y 5-5-19. El ejercicio 6-8-49 usa la ley de C para
`mapeo-aplanado`.

## Ejercicio 6-8-30 — Un lema de filtrar {#ejercicio-6-8-30}

**Ejemplos primero.** Con `even?` como pregunta, `l` = `(4 6 3 8)` y `t` = `(2 5)`:

| Expresión | Valor |
|---|---|
| `(filtrar even? (concatenada l t))` | `(4 6 8 2)` |
| `(concatenada (filtrar even? l) (filtrar even? t))` | `(4 6 8 2)` |
| `(tomar-mientras even? l)` | `(4 6)` |
| `(descartar-mientras even? l)` | `(3 8)` |
| `(pertenece? 3 (filtrar even? l))` | `#f` |

**La forma del dato.** Las tres funciones recorren la lista con un `cond` de tres cláusulas: la
vacía, el primero cumple, el primero no cumple. La demostración tiene los mismos casos: un caso
base y un paso con dos casos, según `(p x)`.

**A. Filtrar una concatenación.**

```scheme sin-ejecutar
(filtrar p (concatenada '() t))
= (filtrar p t)                                          ; definición de concatenada
= (concatenada '() (filtrar p t))                        ; definición de concatenada
= (concatenada (filtrar p '()) (filtrar p t))            ; definición de filtrar

; (p x) es #t:
(filtrar p (concatenada (cons x r) t))
= (filtrar p (cons x (concatenada r t)))                 ; definición de concatenada
= (cons x (filtrar p (concatenada r t)))                 ; definición de filtrar
= (cons x (concatenada (filtrar p r) (filtrar p t)))     ; hipótesis inductiva
= (concatenada (cons x (filtrar p r)) (filtrar p t))     ; definición de concatenada
= (concatenada (filtrar p (cons x r)) (filtrar p t))     ; definición de filtrar

; (p x) es #f:
(filtrar p (concatenada (cons x r) t))
= (filtrar p (cons x (concatenada r t)))                 ; definición de concatenada
= (filtrar p (concatenada r t))                          ; definición de filtrar
= (concatenada (filtrar p r) (filtrar p t))              ; hipótesis inductiva
= (concatenada (filtrar p (cons x r)) (filtrar p t))     ; definición de filtrar
```

**B. Tomar y descartar.** Es la ley que anunció la solución del ejercicio 5-4-14:

```scheme sin-ejecutar
; (p x) es #f:
(concatenada (tomar-mientras p (cons x r)) (descartar-mientras p (cons x r)))
= (concatenada '() (descartar-mientras p (cons x r)))     ; definición de tomar-mientras
= (concatenada '() (cons x r))                            ; definición de descartar-mientras
= (cons x r)                                              ; definición de concatenada

; (p x) es #t:
(concatenada (tomar-mientras p (cons x r)) (descartar-mientras p (cons x r)))
= (concatenada (cons x (tomar-mientras p r)) (descartar-mientras p (cons x r)))  ; tomar-mientras
= (concatenada (cons x (tomar-mientras p r)) (descartar-mientras p r))           ; descartar-mientras
= (cons x (concatenada (tomar-mientras p r) (descartar-mientras p r)))           ; concatenada
= (cons x r)                                                                     ; hipótesis inductiva
```

El caso base, con la lista vacía, da `'()` de los dos lados. El caso en que el primero no cumple
no usa la hipótesis: ahí las dos funciones dejan de recorrer.

**C. Estar en el filtro.** El lado derecho, en el paso, con la distributiva:

```scheme sin-ejecutar
(and (p y) (pertenece? y (cons x r)))
= (and (p y) (or (equal? x y) (pertenece? y r)))                  ; definición de pertenece?
= (or (and (p y) (equal? x y)) (and (p y) (pertenece? y r)))     ; distributiva
= (or (and (p y) (equal? x y)) (pertenece? y (filtrar p r)))     ; hipótesis inductiva
```

Si `(p x)` es `#t`, `(and (p y) (equal? x y))` es `(equal? x y)`, porque si `y` es `x`, `(p y)` es
`(p x)`; y el lado izquierdo, `(pertenece? y (filtrar p (cons x r)))`, es
`(pertenece? y (cons x (filtrar p r)))`, que es `(or (equal? x y) (pertenece? y (filtrar p r)))`.
Si `(p x)` es `#f`, ese `and` es `#f`, y el lado izquierdo es `(pertenece? y (filtrar p r))`. En los
dos casos, los lados coinciden.

La igualdad junta los tres lemas de MacLennan del ejercicio 5-4-18: si el lado izquierdo es `#t`,
el derecho también, y eso dice que lo filtrado está en la lista y cumple la pregunta (los lemas 1 y
2); si el derecho es `#t`, el izquierdo también, y eso es el lema 3, «no se pierde ninguno», el
de ML-6.39. MacLennan lo demuestra aparte porque los dos primeros se ven en la definición; aquí
salen los tres de la misma inducción.

::: solucion 6-8-30
:::

**Ambigüedades del enunciado.** C supone que `p` da `#t` o `#f`: con una pregunta que devuelve
otro valor verdadero, como `member`, el lado derecho daría ese valor y no `#t`. Las tres leyes
suponen que `p` termina con cada elemento. En A, `filtrar` no mira el orden ni los repetidos: la
ley vale como listas.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos: escribir
`'(4 6)` en la segunda pasa, aunque no use `tomar-mientras`.

**Referencias.** `filtrar` es la del ejemplo 5-4-alguno-y-todos, y `tomar-mientras` y
`descartar-mientras`, las del ejercicio 5-4-14. Cumple las promesas de las soluciones 5-4-14 y
5-4-18. A es la ley de `mapeo` con la concatenación del ejercicio 6-8-29, para filtros.

## Ejercicio 6-8-31 — Construcción y producto directo {#ejercicio-6-8-31}

**Ejemplos primero.** Con `doble`, `sucesor` y el par `(-3 4)`:

| Expresión | Valor |
|---|---|
| `((producto-directo doble sucesor) '(-3 4))` | `(-6 5)` |
| `((componer (producto-directo doble sucesor) (producto-directo sucesor doble)) '(-3 4))` | `(-4 9)` |
| `((producto-directo (componer doble sucesor) (componer sucesor doble)) '(-3 4))` | `(-4 9)` |
| `((construccion-de-dos doble sucesor) 5)` | `(10 6)` |

**Funciones iguales.** Scheme no compara procedimientos: `equal?` entre dos `lambda` no dice si
calculan lo mismo. Dos funciones son iguales si dan lo mismo con cada argumento, y así se
demuestran estas leyes: se aplica cada lado a un argumento cualquiera, `(list u v)` o `x`, y se
llega a la misma expresión. No hace falta inducción: ninguna de estas funciones es recursiva.

**A. Selección y reconstrucción.** Cada selector deshace lo que hizo el constructor:

```scheme sin-ejecutar
(empleado-nombre (crea-empleado n a t h))
= (cadr (crea-empleado n a t h))             ; definición de empleado-nombre
= (cadr (list 'empleado n a t h))            ; definición de crea-empleado
= n                                          ; leyes de los pares
```

Y así con los otros tres, con `caddr`, `cadddr` y `(car (cddddr …))`. La reconstrucción usa la
selección cuatro veces: si `e` es `(crea-empleado n a t h)`, los cuatro selectores dan `n`, `a`, `t` y
`h`, y armar un empleado con ellos da `(crea-empleado n a t h)`, que es `e`. La condición «`e` es un
empleado», es decir, un valor armado con `crea-empleado`, es indispensable: con una lista de seis
elementos que empieza con `empleado`, la reconstrucción pierde el sexto. Es lo que el ejercicio
4-1-40 descubrió con un ejemplo, y lo que algunos ejemplos no descubren; la demostración dice para
qué datos vale. En la notación de MacLennan, la construcción de los selectores después del
constructor es la identidad sobre las listas de cuatro campos, y el constructor después de la
construcción de los selectores, la identidad sobre los empleados.

**B. Dos productos compuestos.** Primero, la ecuación del producto directo, para todas las `f`,
`g`, `u` y `v`:

```scheme sin-ejecutar
((producto-directo f g) (list u v))
= ((construccion (componer f car) (componer g cadr)) (list u v))          ; producto-directo
= (list ((componer f car) (list u v)) ((componer g cadr) (list u v)))     ; construccion
= (list (f (car (list u v))) (g (cadr (list u v))))                      ; componer
= (list (f u) (g v))                                                     ; leyes de los pares
```

Con ella:

```scheme sin-ejecutar
((componer (producto-directo f1 f2) (producto-directo g1 g2)) (list u v))
= ((producto-directo f1 f2) ((producto-directo g1 g2) (list u v)))   ; componer
= ((producto-directo f1 f2) (list (g1 u) (g2 v)))                    ; ecuación del producto
= (list (f1 (g1 u)) (f2 (g2 v)))                                     ; ecuación del producto
= (list ((componer f1 g1) u) ((componer f2 g2) v))                   ; componer
= ((producto-directo (componer f1 g1) (componer f2 g2)) (list u v))  ; ecuación del producto
```

**C. Producto después de construcción.** La ecuación de la construcción de dos sale de la del
producto: `((construccion-de-dos f g) x)` es `((producto-directo f g) (par-diagonal x))`, que es
`((producto-directo f g) (list x x))`, que es `(list (f x) (g x))`. Con ella, el lado izquierdo
aplicado a `x` es `((producto-directo f1 f2) (list (g1 x) (g2 x)))`, que es
`(list (f1 (g1 x)) (f2 (g2 x)))`, y el derecho llega a lo mismo.

**D. Izquierda y derecha.** `(car ((producto-directo f g) (list u v)))` es
`(car (list (f u) (g v)))`, que es `(f u)`, que es `(f (car (list u v)))`. Los dos lados valen lo
mismo cuando los dos terminan, pero el izquierdo necesita más: Scheme evalúa `(g v)` aunque `car`
lo descarte. Es la limitación que pide discutir MacLennan, y la misma que la de `mapeo` en el
ejercicio 6-8-29. Con evaluación perezosa (sección 6.2), los dos lados estarían definidos en los
mismos casos.

::: solucion 6-8-31
:::

**Ambigüedades del enunciado.** MacLennan escribe el constructor como una función de una tupla, y
la identidad de ML-6.64 como `C ∘ (φ1; …; φn) = I`; el constructor del curso recibe cuatro
argumentos sueltos, y la ley se enuncia aplicada. Sus otras identidades de ML-6.64 dependen de
representar las tuplas como pares anidados con `left` y `right`, y no se trasladan a una lista
etiquetada. En B y C, «un par» es una lista de dos elementos, como en el ejercicio 5-5-17: con una
lista de tres, `producto-directo` mira los dos primeros y el tercero se pierde.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos: escribir la
lista `(-4 9)` a mano pasa la tercera.

**Referencias.** El empleado es el del ejemplo 4-1-registros, y sus leyes, las del ejercicio
4-1-40, que quedaron para esta sección. `producto-directo`, `par-diagonal` y `construccion-de-dos`
son las del ejercicio 5-5-17, cuya solución anunció la ley de B. El ejercicio 6-8-42 extiende estas
identidades a un tipo con variantes.

## Ejercicio 6-8-33 — La función constante {#ejercicio-6-8-33}

**Ejemplos primero.** Con los testigos, `f` suma 1 al triple, `k` es 7 y `z` es 5. Las funciones no
se pueden mirar por dentro, pero sí sus valores:

| Expresión | Valor | Por qué |
|---|---|---|
| `((componer f (constante k)) 5)` | `22` | `f` recibe 7, no 5 |
| `((componer f (constante k)) 100)` | `22` | el argumento no importa |
| `((componer (constante k) f) 5)` | `7` | la constante, aplicada al final |
| `((construccion (constante 4) (constante 7)) 5)` | `(4 7)` | una componente por constante |
| `((seccion-izquierda - 7) 5)` | `2` | `(- 7 5)` |

**La forma de la demostración.** Aquí no hay inducción: ninguna función es recursiva. Se razona con
ecuaciones, como en la sección 2.7. Dos funciones son iguales cuando dan el mismo valor con todo
argumento; por eso cada demostración aplica los dos lados a un `z` cualquiera, del que no se sabe
nada, y los lleva al mismo valor.

**A. Una constante a la derecha.**

```scheme sin-ejecutar
((componer f (constante k)) z)
= (f ((constante k) z))          ; definición de componer
= (f k)                          ; definición de constante
= ((constante (f k)) z)          ; definición de constante, de derecha a izquierda
```

Como vale para todo `z`, `(componer f (constante k))` es `(constante (f k))`. El paso falso de la
tabla da vuelta el orden: `componer` aplica primero la función de la **derecha**.

**B. Consecuencias.** A vale para cualquier `f`: se usa como propiedad ya probada, con otra función
en su lugar. Con `(constante j)` queda `(constante ((constante j) k))`, que es `(constante j)`:
componer dos constantes da la de la izquierda. Con `identidad`, `(constante k)`: la identidad es
neutra también aquí. Con `(seccion-izquierda op j)`, `(constante (op j k))`, que es la segunda
identidad de MacLennan. Con la constante a la **izquierda**, A no sirve, y se calcula de nuevo:

```scheme sin-ejecutar
((componer (constante k) f) z)
= ((constante k) (f z))          ; definición de componer
= k                              ; definición de constante
```

Así, `(componer (constante k) f)` es `(constante k)`, y **no** `(constante (f k))`: con los testigos,
una da 7 y la otra 22.

**C. Una construcción de constantes.**

```scheme sin-ejecutar
((construccion (constante j) (constante k)) z)
= (list ((constante j) z) ((constante k) z))   ; definición de construccion
= (list j k)                                   ; definición de constante
= ((constante (list j k)) z)                   ; definición de constante, de derecha a izquierda
```

Con C y después A, `(componer f (construccion (constante j) (constante k)))` es
`(constante (f (list j k)))`: es la última identidad de MacLennan, con la función que recibe una
lista en el lugar de la que recibe un par.

**D. Una sección hecha de una construcción.** La construcción da una lista; para darle sus dos
elementos a `op`, que recibe dos argumentos, se usa `(seccion-izquierda apply op)`, como en el
ejemplo `5-5-a-nivel-de-funciones`:

```scheme sin-ejecutar
((componer (seccion-izquierda apply op) (construccion (constante k) identidad)) z)
= ((seccion-izquierda apply op) ((construccion (constante k) identidad) z))  ; definición de componer
= ((seccion-izquierda apply op) (list ((constante k) z) (identidad z)))      ; definición de construccion
= ((seccion-izquierda apply op) (list k z))     ; definiciones de constante e identidad
= (apply op (list k z))                         ; definición de seccion-izquierda
= (op k z)                                      ; definición de apply
= ((seccion-izquierda op k) z)                  ; definición de seccion-izquierda, de derecha a izquierda
```

Con la identidad primero y la constante después, la cuenta es la misma y termina en `(op z k)`, que
es `((seccion-derecha op k) z)`: la tercera fila de la tabla «escribir».

::: solucion 6-8-33
:::

**Para qué funciones vale.** Scheme evalúa el argumento antes de llamar a la función, también a una
constante que no lo mira (sección 5.7): `((componer (constante k) f) z)` es un error si `(f z)` lo es,
y no termina si `(f z)` no termina. La igualdad `(componer (constante k) f)` = `(constante k)` vale
solo en los argumentos donde `f` termina sin error; los dos lados tienen distinto dominio cuando `f`
no es total. En A no pasa: `(constante k)` siempre termina, y `f` recibe `k`, así que basta con que
`(f k)` termine. Con evaluación diferida (sección 6.2), la constante no forzaría su argumento, y la
igualdad valdría siempre.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: `(+ (* 3 k) 1)`
también da 22. La tabla de pasos no ve si se sabría escribir la cadena entera, ni la elección de
aplicar los dos lados a `z`, que es lo que convierte una igualdad de funciones en una de valores.

**Se retoma** la sección 5.7, donde `(componer sucesor (constante 3))` era `(constante 4)` con unos
ejemplos: la parte A lo demuestra para toda función. El ejercicio 6-8-06 hace lo mismo con la
asociatividad de `componer`.

## Ejercicio 6-8-34 — Listas infinitas, por inducción en la posición {#ejercicio-6-8-34}

**Ejemplos primero.** Con los testigos, `k` es 6:

| Expresión | Valor | Por qué |
|---|---|---|
| `(elemento unos 6)` | `1` | todos son 1 |
| `(elemento (sumar-flujos (naturales-desde 10) fibonacci) 6)` | `24` | 16 + 8 |
| `(elemento naturales 6)` | `6` | la posición |
| `(elemento fibonacci 6)` | `8` | 0, 1, 1, 2, 3, 5, 8 |
| `((resto-de-secuencia (antepuesta 100 s)) 4)` | `16` | `(s 4)`, el cuadrado de 4 |

**La forma de la demostración.** Un flujo no se arma con una cantidad finita de `cons`: no hay
inducción sobre el flujo. Pero `elemento` recurre sobre un natural, la posición, y una propiedad de
la forma «en toda posición $k$» se demuestra por inducción sobre $k$, como la del factorial. Dos
flujos son iguales cuando tienen el mismo elemento en cada posición: es la única igualdad que tiene
sentido, porque `equal?` sobre dos flujos compara promesas, y nunca termina de mirar.

**A. Las secuencias, sin inducción.** Una secuencia del ejemplo `6-3-secuencias` es la función
que da el elemento de cada posición, y las leyes se leen directamente de las definiciones. Para el
resto de una secuencia con `x` antepuesto, en una posición `i`:

```scheme sin-ejecutar
((resto-de-secuencia (antepuesta x s)) i)
= ((antepuesta x s) (+ i 1))       ; definición de resto-de-secuencia
= (s (- (+ i 1) 1))                ; definición de antepuesta, porque i + 1 no es 0
= (s i)                            ; aritmética
```

Para `(antepuesta (s 0) (resto-de-secuencia s))` hay dos casos, según la posición: en 0 da `(s 0)`
por la primera rama; en `i` mayor que 0 da `((resto-de-secuencia s) (- i 1))`, que es
`(s (+ (- i 1) 1))`, es decir `(s i)`. Son casos, no inducción: ninguna definición es recursiva.
Con los flujos, en cambio, las mismas leyes necesitan inducción, porque `elemento` sí lo es: eso
hacen las otras cuatro tablas.

**B. Los unos.** Caso base: `(elemento unos 0)` es `(cabeza unos)`, que es 1. Paso, con `k`
mayor que 0 y la hipótesis `(elemento unos (- k 1))` = 1:

```scheme sin-ejecutar
(elemento unos k)
= (elemento (cola unos) (- k 1))   ; definición de elemento
= (elemento unos (- k 1))          ; definición de unos: forzar su promesa da unos
= 1                                ; hipótesis inductiva
```

`unos` cumple «1 antepuesto a sí mismo» porque así está definido; lo que la inducción demuestra es
que eso alcanza para que cada posición tenga un 1. Con cualquier otro valor en lugar de 1 vale lo
mismo: es la ley de MacLennan para la lista constante.

**C. Sumar flujos.** Caso base: los dos lados son `(+ (cabeza a) (cabeza b))`. El paso, para `k`
mayor que 0:

```scheme sin-ejecutar
(elemento (sumar-flujos a b) k)
= (elemento (cola (sumar-flujos a b)) (- k 1))          ; definición de elemento
= (elemento (sumar-flujos (cola a) (cola b)) (- k 1))   ; definición de sumar-flujos
= (+ (elemento (cola a) (- k 1)) (elemento (cola b) (- k 1)))  ; hipótesis inductiva
= (+ (elemento a k) (elemento b k))                     ; definición de elemento, de derecha a izquierda
```

La hipótesis se usa con las colas, no con `a` y `b`. Por eso el enunciado que se demuestra es
«para **todos** los flujos `a` y `b`»: la hipótesis hereda ese «todos», y se puede usar con otros
flujos. Es la generalización de la sección, la de `producto-por-factorial`: si la hipótesis hablara
solo de `a` y `b`, el paso se trabaría.

**D. Los naturales.** Caso base: la cabeza de `naturales` es 0. El paso, con la hipótesis
`(elemento naturales (- k 1))` = $k - 1$:

```scheme sin-ejecutar
(elemento naturales k)
= (elemento (sumar-flujos unos naturales) (- k 1))                      ; definiciones de elemento y de naturales
= (+ (elemento unos (- k 1)) (elemento naturales (- k 1)))              ; propiedad ya probada (C)
= (+ 1 (elemento naturales (- k 1)))                                    ; propiedad ya probada (B)
= (+ 1 (- k 1))                                                         ; hipótesis inductiva
= k                                                                     ; aritmética
```

Es la ecuación de MacLennan, «los naturales son 0 antepuesto a los naturales más 1», leída al revés:
el flujo que la cumple tiene en cada posición su número, y por eso da lo mismo que
`(naturales-desde 0)` en toda posición.

**E. Fibonacci, con inducción completa.** El flujo se define con los dos elementos anteriores, y la
función también: la hipótesis tiene que hablar de $k - 1$ **y** de $k - 2$. Por eso la inducción es
completa (sección 6.8, «La inducción puede empezar en otro número»), y hay **dos** casos base:
`(elemento fibonacci 0)` es 0 y `(elemento fibonacci 1)` es 1, como `(numero-de-fibonacci 0)` y
`(numero-de-fibonacci 1)`. El paso, con $k$ mayor que 1:

```scheme sin-ejecutar
(elemento fibonacci k)
= (elemento (cola (cola fibonacci)) (- k 2))                            ; definición de elemento, dos veces
= (elemento (sumar-flujos fibonacci (cola fibonacci)) (- k 2))          ; definición de fibonacci
= (+ (elemento fibonacci (- k 2)) (elemento (cola fibonacci) (- k 2)))  ; propiedad ya probada (C)
= (+ (elemento fibonacci (- k 2)) (elemento fibonacci (- k 1)))         ; definición de elemento, de derecha a izquierda
= (+ (numero-de-fibonacci (- k 2)) (numero-de-fibonacci (- k 1)))       ; hipótesis inductiva, para k − 2 y k − 1
= (numero-de-fibonacci k)                                               ; definición de numero-de-fibonacci
```

Con un solo caso base, el paso con $k = 1$ usaría la posición $-1$, que no existe: la ficha 1 no
caería empujada por la 0.

::: solucion 6-8-34
:::

**Las promesas en las ecuaciones.** Las filas que dicen «definición de unos» o «definición de
fibonacci» usan que `(cola s)` fuerza la promesa y da el flujo que la promesa calcula. Es lo que dice
`force` (sección 6.2): da el valor de la expresión demorada, y lo da siempre igual, la primera vez y
las siguientes. Sin efectos de lado, guardar el valor o calcularlo de nuevo no cambia ninguna
ecuación; solo cambia el costo.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores en la posición 6: `(s 4)` también
da 16. La tabla de pasos no ve si se sabría elegir la variable de la inducción (la posición, no el
flujo), ni generalizar C a todos los flujos.

### Otras soluciones

**Fibonacci con acumuladores.** La alternativa `con-generadores` del ejercicio 6-3-02 arma el flujo
con dos acumuladores, `(desde a b)`, que da `a` y después `(desde b (+ a b))`. Con el generador
escrito como función, `fibonacci-desde`, el enunciado que se demuestra se generaliza como en la
sección: para todo $j$ y toda posición $k$, `(elemento (fibonacci-desde (numero-de-fibonacci j)
(numero-de-fibonacci (+ j 1))) k)` es `(numero-de-fibonacci (+ j k))`. La inducción es sobre $k$,
común, para todo $j$: el paso pasa de $j$ a $j + 1$, y la hipótesis se usa con $j + 1$. Con $j = 0$
queda lo que se quería. Es la demostración de David Turner para la versión con acumuladores.

**Se retoma** la sección 6.3, donde estos flujos se comprobaron con `primeros`, y la sección 6.8,
«Otras estructuras». El ejercicio 6-8-44 usa la misma inducción sobre la posición con un árbol
infinito.

## Ejercicio 6-8-35 — La suma de Peano {#ejercicio-6-8-35}

**Ejemplos primero.** Con los testigos, `m` es 3 y `n` es 5:

| Expresión | Valor | Por qué |
|---|---|---|
| `(suma-de-peano 3 5)` | `8` | cinco sucesores de 3 |
| `(suma-de-peano 5 3)` | `8` | tres sucesores de 5: otro cálculo, el mismo valor |
| `(suma-de-peano 0 5)` | `5` | cinco sucesores de 0 |
| `(suma-de-peano 4 5)` | `9` | el sucesor de `(suma-de-peano 3 5)` |
| `(suma-sobre-el-primero 2 6)` | `8` | dos sucesores de 6 |

**La forma de la demostración.** `suma-de-peano` recurre sobre el segundo argumento, y las
demostraciones también: la inducción va sobre la variable en la que la función recurre, porque ahí
la definición se puede aplicar. La conmutatividad parece fácil, pero el caso base ya se traba:
`(suma-de-peano m 0)` es `m` por la definición, y `(suma-de-peano 0 m)` es otra cosa, una suma que
recurre sobre `m`. Hacen falta dos lemas, uno para cada rama de la definición con los sumandos al
revés: A para el 0 y B para el sucesor.

**A. El 0 a la izquierda.** Caso base: `(suma-de-peano 0 0)` es 0. Paso, con `n` mayor que 0:

```scheme sin-ejecutar
(suma-de-peano 0 n)
= (sucesor (suma-de-peano 0 (predecesor n)))   ; definición de suma-de-peano
= (sucesor (predecesor n))                     ; hipótesis inductiva
= n                                            ; aritmética
```

**B. El sucesor a la izquierda.** Caso base: `(suma-de-peano (sucesor m) 0)` es `(sucesor m)`, que es
`(sucesor (suma-de-peano m 0))`. Paso:

```scheme sin-ejecutar
(suma-de-peano (sucesor m) n)
= (sucesor (suma-de-peano (sucesor m) (predecesor n)))     ; definición de suma-de-peano
= (sucesor (sucesor (suma-de-peano m (predecesor n))))     ; hipótesis inductiva
= (sucesor (suma-de-peano m n))                            ; definición de suma-de-peano, de derecha a izquierda
```

**C. Conmutativa.** Por inducción sobre `n`, para todo `m`. Caso base: `(suma-de-peano m 0)` es `m`
por la definición, y `m` es `(suma-de-peano 0 m)` por A. Paso:

```scheme sin-ejecutar
(suma-de-peano m n)
= (sucesor (suma-de-peano m (predecesor n)))     ; definición de suma-de-peano
= (sucesor (suma-de-peano (predecesor n) m))     ; hipótesis inductiva
= (suma-de-peano (sucesor (predecesor n)) m)     ; B, de derecha a izquierda
= (suma-de-peano n m)                            ; aritmética
```

**D. Asociativa.** Por inducción sobre `c`, el último sumando, porque las tres sumas en las que
aparece recurren sobre él. Caso base: los dos lados son `(suma-de-peano a b)`. Paso:

```scheme sin-ejecutar
(suma-de-peano (suma-de-peano a b) c)
= (sucesor (suma-de-peano (suma-de-peano a b) (predecesor c)))      ; definición de suma-de-peano
= (sucesor (suma-de-peano a (suma-de-peano b (predecesor c))))      ; hipótesis inductiva
= (suma-de-peano a (sucesor (suma-de-peano b (predecesor c))))      ; definición de suma-de-peano, de derecha a izquierda
= (suma-de-peano a (suma-de-peano b c))                             ; definición de suma-de-peano, de derecha a izquierda
```

La asociatividad no necesita los lemas: solo la definición, usada en los dos sentidos.

**E. Las dos sumas del ejercicio 2-7-11.** Por inducción sobre `a`, la variable en la que recurre
`suma-sobre-el-primero`. Caso base: `(suma-sobre-el-primero 0 b)` es `b`, y `b` es
`(suma-de-peano 0 b)` por A. Paso:

```scheme sin-ejecutar
(suma-sobre-el-primero a b)
= (sucesor (suma-sobre-el-primero (predecesor a) b))   ; definición de suma-sobre-el-primero
= (sucesor (suma-de-peano (predecesor a) b))           ; hipótesis inductiva
= (suma-de-peano (sucesor (predecesor a)) b)           ; B, de derecha a izquierda
= (suma-de-peano a b)                                  ; aritmética
```

Es la demostración que la solución del ejercicio 2-7-11 anunció: allí se razonó una capa, y aquí la
capa, con su caso base, es el paso de una inducción. La `suma-por-sucesor` de ese ejercicio tiene
la misma definición que `suma-de-peano`.

::: solucion 6-8-35
:::

**La versión que se traba.** Si la conmutatividad se intenta por inducción sobre `m`, el paso
empieza con `(suma-de-peano m n)`, y la definición no dice nada de un `m` que es un sucesor: recurre
sobre `n`. Hay que usar B para sacar el sucesor, y B se demuestra por inducción sobre `n`. Elegir la
variable en la que recurre la función ahorra ese rodeo.

**Para qué argumentos vale.** Para los naturales. Con un negativo en el segundo lugar,
`suma-de-peano` no termina: resta 1 para siempre sin llegar al 0. En el ejercicio 6-6-04 el problema
no aparece, porque los naturales codificados no tienen negativos.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: cualquier expresión que valga 9
pasa la primera. En una suma conmutativa, además, poner los sumandos al revés da el mismo valor, y
Verificar no lo puede distinguir: lo distingue la tabla de pasos.

**Se retoma** el ejercicio 6-6-04, cuya solución anunció esta conmutatividad. Con numerales de Church
la suma y el producto se demuestran correctos de la misma manera, por inducción sobre el primero
(Barendregt y Barendsen). El producto de Peano sigue en el ejercicio 6-8-45, que usa estas
propiedades.

## Ejercicio 6-8-36 — Resta, menor que, cociente y resto {#ejercicio-6-8-36}

**Ejemplos primero.** Con los testigos, `a` es 17, `b` es 5 y `c` es 3:

| Expresión | Valor | Por qué |
|---|---|---|
| `(resta-de-peano 17 8)` | `9` | 17 − (5 + 3) |
| `(resta-de-peano (resta-de-peano 17 5) 3)` | `9` | (17 − 5) − 3 |
| `(resta-de-peano 3 5)` | `0` | truncada en cero |
| `(menor-de-peano? 4 5)` | `#t` | |
| `(cociente-y-resto-de-peano 17 5)` | `(3 . 2)` | 5 · 3 + 2 = 17 |

**La forma de las demostraciones.** Las cuatro funciones recurren bajando uno o los dos argumentos,
y cada demostración elige la variable en la que recurre la función que hay que abrir. La resta y
«menor que» bajan **los dos** argumentos a la vez: por eso, en B, D y E, la hipótesis inductiva se
enuncia «para todo» el otro argumento, que también baja. La división no baja de a uno: se llama con
$a - b$, y necesita la inducción completa.

**A.** Caso base: `(resta-de-peano 0 0)` es 0. Paso: con `m` mayor que 0, ninguno de los dos
argumentos es 0, y `(resta-de-peano m m)` es `(resta-de-peano (predecesor m) (predecesor m))`, que
es 0 por la hipótesis. Además, `(resta-de-peano 0 n)` es 0 directamente por la definición: si `n`
es 0 devuelve el primero, que es 0, y si no, la segunda pregunta ve el primero en 0.

**B.** Por inducción sobre `b`, para todo `a`. Caso base: `(suma-de-peano 0 c)` es `c` (6-8-35,
lema A), y `(resta-de-peano a 0)` es `a`. En el paso, con `b` mayor que 0, hay dos casos, según
`a`. Si `a` es 0, los dos lados valen 0 por A. Si no:

```scheme sin-ejecutar
(resta-de-peano a (suma-de-peano b c))
= (resta-de-peano a (sucesor (suma-de-peano (predecesor b) c)))              ; 6-8-35, lema B
= (resta-de-peano (predecesor a) (suma-de-peano (predecesor b) c))           ; definición de resta-de-peano
= (resta-de-peano (resta-de-peano (predecesor a) (predecesor b)) c)          ; hipótesis inductiva, con (predecesor a)
= (resta-de-peano (resta-de-peano a b) c)                                    ; definición de resta-de-peano, de derecha a izquierda
```

La hipótesis se usa con `(predecesor a)` en el lugar de `a`: si se hubiera enunciado para un `a`
fijo, el paso se trabaría.

**C.** Tres cuentas con la definición. La tercera abre `(menor-de-peano? (sucesor a) (sucesor b))`:
ninguno es 0, y la tercera rama lo baja a `(menor-de-peano? a b)`. Dicho de otro modo: comparar dos
números da lo mismo que comparar sus predecesores, si ninguno es 0. D y E usan esa forma.

**D.** Por inducción sobre `a`, para todos `b` y `c`. Si `a` es 0: `c` no es 0, porque
`(menor-de-peano? b 0)` es `#f`, y `(menor-de-peano? 0 c)` es `#t`. Si `a` es mayor que 0: `b` no es
0 (si no, `(menor-de-peano? a b)` sería `#f`), y por C, `(menor-de-peano? (predecesor a) (predecesor
b))` es `#t`; del mismo modo, `c` no es 0 y `(menor-de-peano? (predecesor b) (predecesor c))` es
`#t`. Con esas dos condiciones, la hipótesis inductiva, usada con `(predecesor b)` y
`(predecesor c)`, da `(menor-de-peano? (predecesor a) (predecesor c))` = `#t`, que por C es
`(menor-de-peano? a c)`.

Aquí las filas de la tabla no encadenan una sola igualdad: las de la definición de `menor-de-peano?`
preparan las dos condiciones que la hipótesis pide.

**E.** Por inducción sobre `b`, para todo `a`. Caso base: `(suma-de-peano (resta-de-peano a 0) 0)` es
`a`. Paso: `a` no es 0 (si no, sería menor que `b`), y por C, `(predecesor a)` tampoco es menor que
`(predecesor b)`:

```scheme sin-ejecutar
(suma-de-peano (resta-de-peano a b) b)
= (sucesor (suma-de-peano (resta-de-peano a b) (predecesor b)))                          ; definición de suma-de-peano
= (sucesor (suma-de-peano (resta-de-peano (predecesor a) (predecesor b)) (predecesor b))) ; definición de resta-de-peano
= (sucesor (predecesor a))                                                               ; hipótesis inductiva, con (predecesor a)
= a                                                                                      ; aritmética
```

La condición hace falta: con la resta truncada, $(3 - 5) + 5$ es 5, no 3.

**F.** Por inducción completa sobre `a`. Si `a` es menor que `b`, el par es `(0 . a)`, y
$b \cdot 0 + a$ es $0 + a$, que es `a` por el lema A de 6-8-35. Si no, el par es
`((sucesor q) . r)`, con `(q . r)` la división de `(resta-de-peano a b)` por `b`:

```scheme sin-ejecutar
(suma-de-peano (producto-de-peano b (sucesor q)) r)
= (suma-de-peano (suma-de-peano b (producto-de-peano b q)) r)     ; definición de producto-de-peano
= (suma-de-peano b (suma-de-peano (producto-de-peano b q) r))     ; asociatividad (6-8-35)
= (suma-de-peano b (resta-de-peano a b))                          ; hipótesis inductiva
= (suma-de-peano (resta-de-peano a b) b)                          ; conmutatividad (6-8-35)
= a                                                               ; lema E
```

La hipótesis se usa con `(resta-de-peano a b)`, que es menor que `a` porque `b` no es 0 (y `a`
tampoco, porque no es menor que `b`). La inducción común, que solo da la propiedad para
`(predecesor a)`, no alcanza.

::: solucion 6-8-36
:::

**Para qué argumentos vale.** F pide `b` mayor que 0: con divisor 0, `(menor-de-peano? a 0)` es `#f`
siempre, `(resta-de-peano a 0)` es `a`, y la división se llama con los mismos argumentos sin fin.
Como en el factorial, la demostración no dice nada fuera de su dominio. La resta es truncada, y por
eso B y E se cuidan: B vale aunque las restas trunquen (la tabla final lo comprueba con muchas
restas en cero), y E necesita su condición.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con 17, 5 y 3: otra expresión que
dé `(3 . 2)` pasa la segunda. La tabla de pasos no ve si se sabría elegir la variable de cada
inducción, ni cuándo hace falta la inducción completa.

**Se retoman** los ejercicios 6-6-10 y 6-6-11, cuyas soluciones anunciaron estas demostraciones; el
6-8-35, del que salen los lemas de la suma; y el 6-8-45, que sigue con el producto. MacLennan pide
también las propiedades de la división de su ejercicio 8.43, como $a \div 1 = (a, 0)$: con lo de
esta página, cada una es un caso de F o una cuenta con la definición.

## Ejercicio 6-8-50 — Variables libres, por inducción {#ejercicio-6-8-50}

**Ejemplos primero.** Algunos términos, con sus variables libres y sus nodos:

| Término | `variables-libres` | Libres | Nodos |
|---|---|---|---|
| `x` | `(x)` | 1 | 1 |
| `(λ x y)` | `(y)` | 1 | 2 |
| `(x y)` | `(x y)` | 2 | 3 |
| `(λ x (x y))` | `(y)` | 1 | 4 |
| `((λ x (x y)) (z y))` | `(z y)` | 2 | 8 |

Solo una variable sola alcanza la cota: cada abstracción y cada aplicación agregan un nodo y ninguna
variable libre nueva.

**La forma del dato.** Un término es una variable, una abstracción `(λ x M)` o una aplicación
`(M N)` (sección 6.4): tres reglas, y en la inducción estructural, tres casos. La abstracción tiene
una parte del mismo tipo, el cuerpo, y lleva una hipótesis; la aplicación tiene dos, y lleva dos. Es
la forma de `variables-libres` y de `cantidad-de-nodos`, que tienen las mismas tres cláusulas.

**Los lemas.** El teorema mira el largo de listas armadas con `sin-todos` y con `union`, que la
definición de `largo` no sabe abrir. Los dos lemas lo resuelven, cada uno por inducción sobre la
primera lista, con un caso por cláusula:

- **Lema S.** `(largo (sin-todos x l))` es a lo sumo `(largo l)`. Si `l` es vacía, los dos son 0. Si
  su primero es `x`, se descarta, y por la hipótesis el resultado tiene a lo sumo `(largo s)`, menos
  que `(largo l)`. Si no, se conserva, y los dos lados suman 1.
- **Lema U.** `(largo (union a b))` es a lo sumo `(+ (largo a) (largo b))`. Con `a` vacía, la unión
  es `b`. Si el primero de `a` ya está en `b`, no se agrega, y sobra uno; si no, se agrega, y los dos
  lados suman 1.

**El teorema.** Se abrevian $L(t)$ por `(largo (variables-libres t))` y $T(t)$ por
`(cantidad-de-nodos t)`.

- **Variable.** `(variables-libres x)` es `(list x)`, de largo 1, y $T(x) = 1$: vale con igualdad.
- **Abstracción**, con la hipótesis $L(M) \le T(M)$:

$$
L(\lambda x.M) = \texttt{(largo (sin-todos x (variables-libres M)))} \le L(M) \le T(M) < 1 + T(M) = T(\lambda x.M),
$$

  por la definición de `variables-libres`, el lema S, la hipótesis, la aritmética y la definición de
  `cantidad-de-nodos`.
- **Aplicación**, con las hipótesis $L(M) \le T(M)$ y $L(N) \le T(N)$:

$$
L((M\;N)) \le L(M) + L(N) \le T(M) + T(N) < 1 + T(M) + T(N) = T((M\;N)),
$$

  por la definición y el lema U, las dos hipótesis, la aritmética y la definición.

Por inducción estructural sobre los términos, $L(t) \le T(t)$ para todo término.

**La versión que se traba.** Si se intenta el caso de la abstracción sin el lema S, queda el largo de
un `sin-todos`, y lo único que se sabe es la hipótesis sobre el cuerpo. Un error frecuente es
suponer que `sin-todos` quita exactamente uno: falla con `(λ x y)`, donde `x` no es libre en el
cuerpo y no se quita nada, y por eso la fila con `(- … 1)` es «no vale». En la aplicación, usar una
sola hipótesis no alcanza: las libres vienen de las dos partes.

::: solucion 6-8-50
:::

**Ambigüedades del enunciado.** «Tamaño» es el de Pierce: un nodo por variable, abstracción y
aplicación; el parámetro de la λ no cuenta como nodo. Con otra definición, que contara también el
parámetro, la cota sigue valiendo y la demostración es la misma. Las variables libres se cuentan
**sin repetidos**: con repetidos, el teorema también vale (cada aparición es una variable, un nodo),
y la demostración es más corta, porque la unión se cambia por `append`. Los términos son los de la
sección 6.4; un dato que no es término, como `(λ x)`, no está cubierto.

**Lo que Verificar no ve.** Las filas `escribir` comparan números con los testigos: la primera acepta
el 1 escrito a mano. Las tablas no ven si se sabría escribir los lemas, que son la mitad del trabajo.

**Referencias.** La interfaz de los términos es la del ejercicio 6-4-06; `sin-todos`, del 3-8-01, y
`union`, de la sección 3.8. El ejercicio 6-4-08 cuenta las apariciones de variables con y sin
repetidos; la sección 6.8, «Otras estructuras», anuncia esta inducción con tres casos, y la sección
6.5 la usó, sin escribirla, para hablar de la forma del término.

## Ejercicio 6-8-52 — Inducción sobre una gramática {#ejercicio-6-8-52}

**Ejemplos primero.** Algunos datos de cada gramática, armados regla por regla:

| Dato | Reglas | Propiedad |
|---|---|---|
| `perla` | perla | 1 perla |
| `(nudo (nudo perla))` | nudo, nudo, perla | 1 perla |
| `(cadena (nudo perla) (cadena perla perla))` | cadena, nudo, perla, cadena, perla, perla | 3 perlas |
| `semilla` | semilla | sin brotes |
| `(brote semilla (brote semilla semilla) semilla)` | brote con tres plantas | los dos brotes, al principio de su lista |

**La forma del dato.** La gramática dice cuántos casos tiene la demostración: uno por regla. Las
reglas que no nombran a la gramática (`perla`, `semilla`) son casos base; las que sí, casos
inductivos, con una hipótesis por cada parte del mismo tipo. El collar tiene un caso base y dos
inductivos, como los términos del cálculo lambda (ejercicio 6-8-50); la planta, uno y uno.

**A. Todo collar tiene al menos una perla.**

- **Caso `perla`.** `(cantidad-de-perlas 'perla)` es 1.
- **Caso `(nudo u)`**, con la hipótesis para `u`: el nudo no agrega perlas, y
  `(cantidad-de-perlas u)` es al menos 1.
- **Caso `(cadena u v)`**, con las hipótesis para `u` y para `v`: la suma de las perlas de los dos es
  al menos $1 + 1$.

Por inducción estructural, todo collar tiene al menos una perla. La propiedad sale de que la única
regla sin partes es la perla: un collar se arma desde perlas, y ninguna regla las quita.

**B. Cada brote está al principio de una lista.** Hay que mirar qué hace `brotes-al-principio?`: con
un `brote` suelto da `#f`; con una lista, perdona el primer elemento si es `brote` y mira todos los
demás con `todos-al-principio?`.

- **Caso `semilla`.** No es `brote` ni un par: `#t`.
- **Caso `(brote w1 … wn)`**, con la hipótesis para cada planta `wi`:

```scheme sin-ejecutar
(brotes-al-principio? (cons 'brote ws))
= (todos-al-principio? ws)                         ; definición: el primero es brote
= (and (brotes-al-principio? w1) (todos-al-principio? (w2 … wn)))
                                                   ; definición de todos-al-principio?
= …                                                ; lo mismo con cada planta de ws
= #t                                               ; hipótesis inductiva para cada wi
```

Los puntos suspensivos esconden una segunda inducción, sobre la lista `ws`: es la «recursión oculta»
de los puntos suspensivos de la gramática que señalan Felleisen y Flatt, y es tan corta que se suele
saltear. Su caso base es `(todos-al-principio? '())`, que es `#t`.

**La versión que se traba.** Si se intenta B para **cualquier** lista, el paso se traba: con
`(semilla brote semilla)`, el resto tiene un `brote` suelto, y la hipótesis no dice nada de él,
porque `brote` solo no es una planta. La propiedad depende de la gramática: es verdadera para las
plantas, y falsa para otras listas.

::: solucion 6-8-52
:::

**Ambigüedades del enunciado.** `cantidad-de-perlas` y `brotes-al-principio?` se definen para
cualquier dato, pero solo se demuestran para los de la gramática; con un dato que no es collar,
`cantidad-de-perlas` puede dar un error. «Al principio de una lista» es la forma de decir, con listas
de Scheme, lo que la fuente dice sobre el texto: cada β va precedido de un paréntesis que abre.

**Lo que Verificar no ve.** Las filas `escribir` comparan valores: la primera acepta el 3 escrito a
mano, y la tercera, la lista copiada del enunciado. Las tablas no ven si se sabría plantear los casos
a partir de la gramática, que es lo que enseñan las fuentes.

**Referencias.** Las gramáticas de datos son las de la sección 3.1 (listas) y 4.5 (listas anidadas);
la sección 6.8, «Otras estructuras», dice que la inducción estructural vale para cualquier dato
definido por una gramática. El ejercicio 6-8-50 hace lo mismo con los términos del cálculo lambda.

## Ejercicio 6-8-32 — Reducir y acumular, bien definidas {#ejercicio-6-8-32}

**Ejemplos primero.** Con la resta, que no es conmutativa ni asociativa, un error de orden cambia
el valor:

| Expresión | Valor |
|---|---|
| `(plegar-izquierda - 100 '(9 4 1))` | `86` |
| `(- (- (- 100 9) 4) 1)` | `86` |
| `(plegar-derecha - 100 '(9 4 1))` | `-94` |
| `(plegar-derecha (cruzada -) 100 '(1 4 9))` | `86` |

**La forma del dato.** Las cuatro leyes son por inducción sobre la lista. A, B y D tienen una
dificultad común: en el paso, `plegar-izquierda` llama sobre el resto con otro valor inicial,
`(f z x)`. La hipótesis inductiva tiene que valer **para todo `z`**, no para el `z` del enunciado;
si no, no se puede aplicar.

**A. Lo que promete.** Para `n` = 0, la primera rama da `z`, que es la especificación sin ninguna
`f`. En el paso:

```scheme sin-ejecutar
(plegar-izquierda f z (list x1 x2 … xn))
= (plegar-izquierda f (f z x1) (list x2 … xn))        ; definición de plegar-izquierda
= (f (… (f (f z x1) x2) …) xn)                         ; hipótesis, con (f z x1) por z
```

Es la definición (6.29) de MacLennan, `redlaux`, que lleva lo reducido hasta ahí como primer
argumento. Su `redl` sin valor inicial es `(plegar-izquierda f (car l) (cdr l))`, y A, con
`z` = `x1`, dice que está bien.

**B. La acumulación por la izquierda.**

```scheme sin-ejecutar
(plegar-izquierda f z (con-ultimo (cons x r) y))
= (plegar-izquierda f z (cons x (con-ultimo r y)))     ; definición de con-ultimo
= (plegar-izquierda f (f z x) (con-ultimo r y))        ; definición de plegar-izquierda
= (f (plegar-izquierda f (f z x) r) y)                 ; hipótesis, con (f z x) por z
= (f (plegar-izquierda f z (cons x r)) y)              ; definición de plegar-izquierda
```

**C. El lema.**

```scheme sin-ejecutar
(plegar-derecha g z (con-ultimo (cons x r) y))
= (plegar-derecha g z (cons x (con-ultimo r y)))       ; definición de con-ultimo
= (g x (plegar-derecha g z (con-ultimo r y)))          ; definición de plegar-derecha
= (g x (plegar-derecha g (g y z) r))                   ; hipótesis inductiva
= (plegar-derecha g (g y z) (cons x r))                ; definición de plegar-derecha
```

**D. El prototipo.** El lado izquierdo, en el paso, es `(plegar-izquierda f (f z x) r)`, que por la
hipótesis con `(f z x)` por `z` es `(plegar-derecha (cruzada f) (f z x) (reversa r))`. El lado
derecho:

```scheme sin-ejecutar
(plegar-derecha (cruzada f) z (reversa (cons x r)))
= (plegar-derecha (cruzada f) z (con-ultimo (reversa r) x))           ; definición de reversa
= (plegar-derecha (cruzada f) ((cruzada f) x z) (reversa r))          ; lema C
= (plegar-derecha (cruzada f) (f z x) (reversa r))                    ; definición de cruzada
```

Así se cumple ML-6.93: el prototipo de MacLennan, `accl (f, z) = accr (rev f, z) ∘ reverse`, cumple
su arquetipo, que es B: D da que el prototipo calcula lo mismo que `plegar-izquierda`, y B, que
`plegar-izquierda` cumple la ecuación con un elemento al final.

::: solucion 6-8-32
:::

**Ambigüedades del enunciado.** MacLennan escribe la acumulación con el elemento al final,
`postfix (X, y)`, y la reducción `redl` sin valor inicial, sobre listas no vacías. El curso usa
`con-ultimo` de la sección 3.3 para `postfix`, y el valor inicial de `plegar-izquierda` para las dos:
`redl` es el caso en que el valor inicial es el primer elemento. `cruzada` es el `rev` de MacLennan;
se define en el contexto porque ninguna sección anterior le dio nombre.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores sobre los testigos: escribir `86`
en la tercera pasa, aunque no use el prototipo.

**Referencias.** `plegar-izquierda` y `plegar-derecha` son las de la sección 5.6; `con-ultimo` y
`reversa`, las del ejemplo 3-3-reversa-ingenua. El ejercicio 6-8-23 demuestra una ley parecida para
la concatenación con acumulador: la hipótesis también vale para todo acumulador.

## Ejercicio 6-8-37 — Unión e intersección: un retículo {#ejercicio-6-8-37}

**Ejemplos primero.** Con los testigos, `s` es `(4 1 2 3)`, `t` es `(3 4 5)` y `u` es `(4 6 1)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(interseccion s t)` | `(4 3)` | en el orden de `s` |
| `(interseccion t s)` | `(3 4)` | en el orden de `t` |
| `(conjuntos-iguales? (interseccion s t) (interseccion t s))` | `#t` | los mismos elementos |
| `(union s (interseccion s t))` | `(4 1 2 3)` | la absorción deja `s` |
| `(pertenece? 6 (union s u))` | `#t` | 6 está en `u` |

**La forma de la demostración.** Demostrar cada ley por inducción, con las listas, sería largo: la
unión de una unión tiene casos dentro de casos. MacLennan sigue otro camino. Un conjunto queda
determinado por sus elementos: dos conjuntos con los mismos elementos son iguales, y eso es lo que
pregunta `conjuntos-iguales?` (ejercicio 6-8-38). Entonces basta con saber, para cada operación, qué
dice pertenecer al resultado. La unión da `or`, la intersección da `and`, y cada ley del retículo
pasa a ser una ley de los booleanos, que se comprueba con una tabla de verdad. La única inducción
es la de la parte A.

**A. Pertenecer a una unión.** Por inducción sobre `a`, para todo `b`. Caso base:
`(union '() b)` es `b`, y `(or (pertenece? y '()) (pertenece? y b))` es `(or #f (pertenece? y b))`,
lo mismo. En el paso, `a` es `(cons x r)`, y `union` tiene dos casos. Si `x` pertenece a `b`:

```scheme sin-ejecutar
(pertenece? y (union (cons x r) b))
= (pertenece? y (union r b))                                   ; definición de union
= (or (pertenece? y r) (pertenece? y b))                       ; hipótesis inductiva
= (or (equal? x y) (pertenece? y r) (pertenece? y b))          ; si y es x, y pertenece a b
= (or (pertenece? y (cons x r)) (pertenece? y b))              ; definición de pertenece?
```

Si `x` no pertenece a `b`:

```scheme sin-ejecutar
(pertenece? y (union (cons x r) b))
= (pertenece? y (cons x (union r b)))                          ; definición de union
= (or (equal? x y) (pertenece? y (union r b)))                 ; definición de pertenece?
= (or (equal? x y) (pertenece? y r) (pertenece? y b))          ; hipótesis inductiva
= (or (pertenece? y (cons x r)) (pertenece? y b))              ; definición de pertenece?
```

El tercer renglón del primer caso es el único que usa algo más que definiciones: el caso dice que
`x` pertenece a `b`, y por eso agregar «o `y` es `x`» no cambia la respuesta.

**B, C y D. Las leyes.** Cada una es la misma cadena: la pertenencia al lado izquierdo, por A y por
la de la intersección; una ley de los booleanos; la pertenencia al lado derecho, al revés. Por
ejemplo, la distributividad:

```scheme sin-ejecutar
(pertenece? y (interseccion s (union t u)))
= (and (pertenece? y s) (or (pertenece? y t) (pertenece? y u)))                         ; intersección y A
= (or (and (pertenece? y s) (pertenece? y t)) (and (pertenece? y s) (pertenece? y u)))  ; and distribuye sobre or
= (pertenece? y (union (interseccion s t) (interseccion s u)))                          ; A e intersección
```

Las diez leyes de MacLennan corresponden a diez leyes de `and` y `or`:

| Ley | De los conjuntos | De los booleanos |
|---|---|---|
| Idempotencia | $S \cup S = S$, $S \cap S = S$ | $p \lor p = p$, $p \land p = p$ |
| Conmutatividad | $S \cup T = T \cup S$, $S \cap T = T \cap S$ | $p \lor q = q \lor p$, $p \land q = q \land p$ |
| Asociatividad | $S \cup (T \cup U) = (S \cup T) \cup U$, y con $\cap$ | $p \lor (q \lor r) = (p \lor q) \lor r$, y con $\land$ |
| Absorción | $S \cup (S \cap T) = S$, $S \cap (S \cup T) = S$ | $p \lor (p \land q) = p$, $p \land (p \lor q) = p$ |
| Distributividad | $S \cap (T \cup U) = (S \cap T) \cup (S \cap U)$, y al revés | $p \land (q \lor r) = (p \land q) \lor (p \land r)$, y al revés |

Las de los booleanos se comprueban con una tabla de verdad: dos variables dan cuatro filas, tres dan
ocho. Ahí sí probar todos los casos es demostrar, porque los casos son finitos.

::: solucion 6-8-37
:::

**Iguales como conjuntos, no como listas.** `(interseccion s t)` es `(4 3)` y `(interseccion t s)`
es `(3 4)`: `equal?` dice que no. Las leyes valen con `conjuntos-iguales?`, que es la igualdad que
importa para un conjunto. Por eso la fila «no vale» de B, y por eso la tabla final compara con
`conjuntos-iguales?`.

**Para qué listas vale.** La parte A no usa que las listas no tengan repetidos: vale para cualquier
par de listas. Lo que la sección 3.8 garantiza, que la unión de dos conjuntos no tiene repetidos, es
otra propiedad, que aquí no hace falta.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores en los testigos: un booleano tiene
dos valores, y una respuesta equivocada puede acertar en un elemento. La tabla de pasos no ve si se
sabría elegir este camino, que evita la inducción en cada ley.

**Se retoman** la sección 3.8, que comprobó la conmutatividad de la unión con un ejemplo, y los
ejercicios 6-8-26 (la intersección) y 6-8-38 (la igualdad por los elementos), cuyas propiedades se
usan aquí.

## Ejercicio 6-8-38 — Cardinal y subconjunto {#ejercicio-6-8-38}

**Ejemplos primero.** Con los testigos, `a` es `(3 5 1)` y `b` es `(1 3 7)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(diferencia a b)` | `(5)` | el 5 no está en `b` |
| `(subconjunto? a b)` | `#f` | por el 5 |
| `(union a b)` | `(5 1 3 7)` | cuatro elementos |
| `(interseccion a b)` | `(3 1)` | dos elementos |
| `(subconjunto-por-interseccion? '(3 1) b)` | `#t` | la intersección es `(3 1)` entera |

Cuatro más dos es seis, y tres más tres también: es la propiedad C.

**La forma de la demostración.** Todas las funciones recorren el primer conjunto, y la inducción va
sobre él. MacLennan la hace sobre el cardinal, el número de elementos; con listas, inducción sobre la
lista es lo mismo, porque cada `cons` suma un elemento. En el paso, `a` es `(cons x r)`, y cada
función tiene dos casos con un `cons`: si `x` pertenece a `b` o no. La demostración los sigue.

**A. Subconjunto y diferencia.** Caso base: los dos lados son `#t`. Si `x` pertenece a `b`:

```scheme sin-ejecutar
(subconjunto? (cons x r) b)
= (subconjunto? r b)                    ; definición de subconjunto?
= (null? (diferencia r b))              ; hipótesis inductiva
= (null? (diferencia (cons x r) b))     ; definición de diferencia: descarta x
```

Si no pertenece, los dos lados son `#f`: `subconjunto?` lo dice por su tercera cláusula, y la
diferencia empieza con `x`, así que no es vacía. En este caso no se usa la hipótesis: la respuesta
no depende del resto.

**B. Iguales por sus elementos.** Si `s` y `t` tienen los mismos elementos, ningún `y` pertenece a
`(diferencia s t)`: tendría que estar en `s` y no en `t` (ejercicio 6-8-26). Una lista a la que no
pertenece nada es vacía, porque su `car` le pertenecería. Por A, `(subconjunto? s t)` es `#t`, y del
mismo modo `(subconjunto? t s)`: `conjuntos-iguales?` da `#t`. Es el axioma de extensionalidad de
MacLennan, demostrado para esta representación; el ejercicio 6-8-37 lo usa en cada ley.

**C. Los cardinales.** Se abrevia $U$ el cardinal de `(union r b)` e $I$ el de
`(interseccion r b)`. Caso base: la unión con la vacía es `b` y la intersección es vacía, así que la suma es $|b| + 0$,
que es $0 + |b|$, el cardinal de la vacía más el de `b`. En el paso, `x` se cuenta una sola vez:

| Caso | Unión | Intersección | Suma |
|---|---|---|---|
| `x` pertenece a `b` | $U$ (lo pone `b`) | $I + 1$ | $U + I + 1$ |
| `x` no pertenece a `b` | $U + 1$ | $I$ | $U + I + 1$ |

En los dos casos, por la hipótesis inductiva, $U + I + 1 = |r| + |b| + 1 = |a| + |b|$.

**D. Tres definiciones.** Primero, `subconjunto-por-interseccion?`, por inducción sobre `a`. Si `x`
pertenece a `b`, entra en la intersección, y la comparación pasa a ser `(= (+ 1 I') (+ 1 (length
r)))`, con $I'$ el largo de `(interseccion r b)`: es la del resto, que por la hipótesis es
`(subconjunto? r b)`, y eso es `(subconjunto? (cons x r) b)`. Si no pertenece, la comparación es
`(= I' (+ 1 (length r)))`, que es `#f`, porque la intersección de `r` nunca es más larga que `r`; y
`subconjunto?` también da `#f`. La desigualdad $I' \le |r|$ se demuestra por inducción, igual que
C: en cada paso, la intersección suma 1 o 0, y la lista suma 1.

Después, `subconjunto-por-union?`, sin inducción. Por C, el largo de la unión es $|a| + |b| - I$, con
$I$ el de la intersección. Es igual a $|b|$ exactamente cuando $I$ es $|a|$: la pregunta por la
unión y la pregunta por la intersección son la misma. Con eso, las tres definiciones dan lo mismo
para todo par de conjuntos, como anunció la solución del ejercicio 3-8-17.

::: solucion 6-8-38
:::

**Para qué listas vale.** Las demostraciones usan `length`, que cuenta un `cons` por elemento, y en
ningún paso usan que las listas no tengan repetidos. Las cuatro igualdades valen para cualquier par
de listas. Lo que se pierde con repetidos es el sentido: `(cardinal '(1 1))` da 2, y el conjunto
tiene un elemento. La propiedad C sigue valiendo con `length`, pero ya no habla de cardinales.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores en los testigos. La tabla de pasos
no ve si se sabría organizar los dos casos de cada paso, ni elegir A como puente: con A, B sale sin
otra inducción.

**Se retoman** el ejercicio 3-8-17, cuyas tres definiciones se usan aquí; el 3-8-05, que definió la
diferencia; el 6-8-26, de donde sale la pertenencia a una diferencia; y el 6-8-37, que usa B.

## Ejercicio 6-8-39 — El mínimo {#ejercicio-6-8-39}

**Ejemplos primero.** Con los testigos, `x` es 1 y `r` es `(7 2 9)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(minimo-del-conjunto r)` | `2` | |
| `(minimo-del-conjunto (cons x r))` | `1` | el menor entre 1 y 2 |
| `(minimo-del-conjunto (cons 5 r))` | `2` | el menor entre 5 y 2 |
| `(en-orden-por-insercion (cons x r))` | `(1 2 7 9)` | su primero es el mínimo |
| `(insertado-en-orden 5 '(2 7 9))` | `(2 5 7 9)` | su primero es `(min 5 2)` |

**La forma de la demostración.** `minimo-del-conjunto` no está definido para el vacío: el dominio son
los conjuntos no vacíos, y la inducción empieza en el conjunto de un elemento, como la de la sección
que empieza en 5. En el paso, `s` es `(cons x r)` con `r` no vacío, que es lo que la segunda rama
del `if` pide. La especificación tiene dos partes, y la hipótesis inductiva da las dos para `r`.

**A. El mínimo cumple la especificación.** Caso base: el mínimo de `(list x)` es `x`, que pertenece y
es menor o igual que el único elemento. Paso: el mínimo de `(cons x r)` es
`(min x (minimo-del-conjunto r))`. Para la parte (1) hay dos casos, según cuál gana `min`:

- si gana `x`, pertenece a `(cons x r)` por ser su `car`;
- si gana el mínimo de `r`, pertenece a `r` por la hipótesis, y entonces a `(cons x r)`.

Para la parte (2), los elementos de `(cons x r)` son `x` y los de `r`. `min` no es mayor que `x`; y,
para un `y` de `r`, no es mayor que el mínimo de `r`, que por la hipótesis no es mayor que `y`.

**B. El primero del conjunto ordenado.** El lema dice qué queda primero después de insertar `x` en
una lista no vacía `l`: si `x` ≤ `(car l)`, `x`; si no, `(car l)`. En los dos casos, el menor:
`(min x (car l))`. No hace falta que `l` esté ordenada, ni inducción: solo se mira la primera
cláusula que aplica. Con el lema, por inducción sobre `s`:

```scheme sin-ejecutar
(car (en-orden-por-insercion (cons x r)))
= (car (insertado-en-orden x (en-orden-por-insercion r)))   ; definición de en-orden-por-insercion
= (min x (car (en-orden-por-insercion r)))                  ; el lema
= (min x (minimo-del-conjunto r))                           ; hipótesis inductiva
= (minimo-del-conjunto (cons x r))                          ; definición de minimo-del-conjunto
```

El lema necesita que `(en-orden-por-insercion r)` no sea vacía: `r` no lo es, y
`insertado-en-orden` siempre devuelve al menos un elemento. Como las dos implementaciones dan lo
mismo, la de MacLennan hereda la especificación demostrada en A: es la otra manera de demostrar,
comparar con algo ya demostrado.

::: solucion 6-8-39
:::

**Ambigüedades.** El mínimo del vacío no está definido: `(minimo-del-conjunto '())` es un error,
porque llama a `cdr` de la vacía. La especificación de MacLennan tampoco dice nada de él (su
ejercicio 4.55 lo discute, y el 2-8-12 del curso lo trata como precondición). Las demostraciones no
usan que `s` no tenga repetidos: valen para cualquier lista no vacía de números.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos. La tabla de pasos
no ve si se sabría cubrir las dos partes de la especificación en el paso, ni separar el lema.

**Se retoman** los ejercicios 3-8-18 y 3-8-22, que escribieron estas funciones, y la sección 6.8,
«La inducción puede empezar en otro número».

## Ejercicio 6-8-40 — assoc sobre una cremallera {#ejercicio-6-8-40}

**Ejemplos primero.** Con los testigos, `s` es `(pera uva kiwi lima)` y `t` es `(10 20 30 40)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(cremallera s t)` | `((pera 10) (uva 20) (kiwi 30) (lima 40))` | un par por posición |
| `(assoc 'kiwi (cremallera s t))` | `(kiwi 30)` | el par entero, no el valor |
| `(assoc (list-ref s 0) (cremallera s t))` | `(pera 10)` | el primero |
| `(assoc 'b (cremallera '(a b b) '(1 2 3)))` | `(b 2)` | con claves repetidas, el primero |

**La respuesta.** La clave de la posición `i` encuentra el par de la posición `i`:
`(assoc (list-ref s i) (cremallera s t))` es `(list (list-ref s i) (list-ref t i))`, si los
elementos de `s` son distintos, `t` tiene el largo de `s` e `i` es una posición de `s`.

**La forma de la demostración.** `cremallera` recurre sobre las dos listas a la vez, `assoc` sobre la
tabla, y `list-ref` baja la posición. La inducción va sobre `s`, y la hipótesis vale para todo `t` y
toda posición: en el paso, se usa con `w`, el resto de `t`, y con `i − 1`. El caso base no tiene
nada que demostrar: la lista vacía no tiene posiciones. En el paso hay dos casos, según la posición.

**Paso.** `s` es `(cons x r)` y `t` es `(cons v w)`, y la cremallera es
`(cons (list x v) (cremallera r w))`. Con `i` = 0, la clave es `x`, y `assoc` la encuentra en el
primer par: `(list x v)`. Con `i` > 0:

```scheme sin-ejecutar
(assoc (list-ref s i) (cremallera s t))
= (assoc (list-ref r (- i 1)) (cons (list x v) (cremallera r w)))   ; definiciones de list-ref y de cremallera
= (assoc (list-ref r (- i 1)) (cremallera r w))                     ; definición de assoc: la clave no es x
= (list (list-ref r (- i 1)) (list-ref w (- i 1)))                  ; hipótesis inductiva
= (list (list-ref s i) (list-ref t i))                              ; definición de list-ref, de derecha a izquierda
```

El segundo renglón es donde se usa que los elementos son distintos: la clave pertenece a `r`, y `x`
no, así que no son iguales, y `assoc` sigue de largo el primer par. Sin esa condición, la fila
`(b 2)` muestra qué pasa: `assoc` se queda con el primer par que tiene la clave.

::: solucion 6-8-40
:::

**Ambigüedades.** Si `t` es más corta que `s`, la cremallera descarta lo que sobra de `s`, y para
una posición de `s` sin compañera `assoc` da `#f`. Si `t` es más larga, la propiedad sigue valiendo:
la demostración solo necesita que `t` tenga al menos el largo de `s`. Y `i` tiene que ser una
posición: con `i` igual al largo, `list-ref` da error.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: `'(kiwi 30)`
escrito a mano pasa la primera, pero no es una respuesta para toda `s`. La tabla de pasos no ve si se
sabría encontrar dónde se usa que los elementos son distintos.

**Se retoman** el ejercicio 3-5-04, que definió la cremallera, y la sección 3.9, donde `assoc` busca
en las tablas.

## Ejercicio 6-8-41 — Las dos invertir dan lo mismo {#ejercicio-6-8-41}

**Ejemplos primero.** Con los testigos, `x` es `sol`, `r` es `(luna mar)` y `a` es `(rio cielo)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(invertida '(sol luna mar))` | `(mar luna sol)` | |
| `(reversa '(sol luna mar))` | `(mar luna sol)` | lo mismo, por otro camino |
| `(invertida-sobre '(sol luna mar) a)` | `(mar luna sol rio cielo)` | la reversa, delante del acumulador |
| `(invertida-sobre r (list x))` | `(mar luna sol)` | el acumulador ya tiene a `sol` |
| `(invertida r)` | `(mar luna)` | sin `sol` |

**La versión que se traba.** Por inducción sobre la lista, el paso abre `(invertida (cons x r))`:
es `(invertida-sobre (cons x r) '())`, que es `(invertida-sobre r (list x))`. La hipótesis habla de
`(invertida r)`, que es `(invertida-sobre r '())`, con el acumulador vacío; la llamada tiene
`(list x)`. Las dos últimas filas de la tabla de ejemplos muestran que no son lo mismo. Es lo que
le pasó a `producto-por-factorial` en la sección: el enunciado habla de un acumulador fijo, y la
recursión lo cambia.

**La generalización.** Se demuestra algo que hable de **todo** acumulador. ¿Qué es
`(invertida-sobre l a)`? Los ejemplos lo dicen: la reversa de `l`, delante de `a`. El invariante del
ejercicio 3-7-01 lo escribía con `append` y `reverse`; con las funciones del curso,
`(invertida-sobre l a)` = `(concatenada (reversa l) a)`.

**B. El lema.** `con-ultimo` y `concatenar con (list x)` dan lo mismo, por inducción sobre la lista:
las dos ponen los elementos de la lista y después `x`. Hace falta en C para pasar de
`con-ultimo`, que usa `reversa`, a `concatenada`, que usa el enunciado.

**C. La demostración.** Caso base: `(invertida-sobre '() a)` es `a`, y `(concatenada '() a)` también.
El paso:

```scheme sin-ejecutar
(invertida-sobre (cons x r) a)
= (invertida-sobre r (cons x a))                                ; definición de invertida-sobre
= (concatenada (reversa r) (cons x a))                          ; hipótesis inductiva, con el acumulador (cons x a)
= (concatenada (reversa r) (concatenada (list x) a))            ; definición de concatenada, de derecha a izquierda
= (concatenada (concatenada (reversa r) (list x)) a)            ; asociatividad (6-8-09)
= (concatenada (con-ultimo (reversa r) x) a)                    ; lema B
= (concatenada (reversa (cons x r)) a)                          ; definición de reversa, de derecha a izquierda
```

El segundo renglón es la razón de la generalización: la hipótesis se usa con otro acumulador. Con
`a` vacío, `(invertida l)` es `(concatenada (reversa l) '())`, que es `(reversa l)` por el neutro de
la derecha (6-8-09).

**D. Una propiedad, de nuevo.** El largo se puede heredar: `(largo (invertida l))` es
`(largo (reversa l))` por C, que es `(largo l)` por una inducción corta sobre `l`, como las del
ejercicio 6-8-22, con el largo de `con-ultimo`, que es uno más que el de su lista. MacLennan pide además
demostrarlo sin pasar por `reversa`, y la comparación enseña algo. Directamente, el enunciado también
se generaliza: `(largo (invertida-sobre l a))` es `(+ (largo l) (largo a))`, y el paso usa la
hipótesis con `(cons x a)`, que tiene un elemento más:

```scheme sin-ejecutar
(largo (invertida-sobre (cons x r) a))
= (largo (invertida-sobre r (cons x a)))      ; definición de invertida-sobre
= (+ (largo r) (largo (cons x a)))            ; hipótesis inductiva
= (+ (largo r) (+ 1 (largo a)))               ; definición de largo
= (+ (largo (cons x r)) (largo a))            ; aritmética y definición de largo
```

**Cuál cuesta menos.** Con la versión con acumulador, cada propiedad necesita su generalización,
pero el paso es corto: la recursión no deja nada pendiente. Con `reversa`, el paso pasa por
`con-ultimo` y necesita lemas sobre él. Demostrar una vez que las dos dan lo mismo, como en C, y
heredar todas las propiedades de la versión más simple de razonar suele ser lo más barato: es la
estrategia del ejercicio 6-8-23 con la concatenación.

::: solucion 6-8-41
:::

**Lo que Verificar no ve.** Las filas «escribir» comparan valores con los testigos: escribir la lista
`'(mar luna sol rio cielo)` pasa las tres. La tabla de pasos no ve si se sabría encontrar la
generalización, que es la idea del ejercicio.

**Se retoman** los ejercicios 3-7-01 (el invariante de `invertida-sobre`), 6-8-09 (las propiedades de
`concatenada`), 6-8-22 (las de `reversa`) y 6-8-23 (la misma estrategia con la concatenación), y la
sección 6.8, «Cuando la demostración se traba».

## Ejercicio 6-8-42 — Un tipo suma de productos {#ejercicio-6-8-42}

**Ejemplos primero.** Con los testigos, `p` es `(crea-pelicula "Viento sur" 95 4500)` y `d` es
`(crea-disco 9000 "Río abajo" 11)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `p` | `(pelicula "Viento sur" 95 4500)` | la etiqueta y los tres campos |
| `((construccion pelicula-titulo pelicula-minutos pelicula-precio) p)` | `("Viento sur" 95 4500)` | los campos, sin la etiqueta |
| `((seccion-izquierda apply crea-pelicula) '("Viento sur" 95 4500))` | `(pelicula "Viento sur" 95 4500)` | la película otra vez |
| `(precio d)` | `9000` | el selector del disco |
| `(pelicula-precio d)` | `11` | el de la película lee las pistas |

**La forma de la demostración.** Ninguna función es recursiva: son ecuaciones, como las del
ejercicio 6-8-33, y dos funciones son iguales si dan lo mismo con todo argumento. La novedad es el
dominio. En un tipo producto, toda tupla de campos da un dato y todo dato sale de una tupla: el
constructor y la construcción de los selectores son inversos. En un tipo suma, cada variante tiene
su constructor, y la inversa de uno vale solo en su variante.

**A. Selección.** `(pelicula-minutos (crea-pelicula t m q))` es `(caddr (list 'pelicula t m q))`,
que es `m`: el constructor pone la etiqueta adelante, y el selector la salta. Igual con los otros
dos. El predicado `pelicula?` mira la etiqueta, y con una película da `#t`.

**B. $C^{-1} \circ C$.** Aplicada a la lista `(list t m q)`:

```scheme sin-ejecutar
((componer (construccion pelicula-titulo pelicula-minutos pelicula-precio)
           (seccion-izquierda apply crea-pelicula))
 (list t m q))
= ((construccion pelicula-titulo pelicula-minutos pelicula-precio)
   (apply crea-pelicula (list t m q)))                            ; componer y seccion-izquierda
= ((construccion pelicula-titulo pelicula-minutos pelicula-precio)
   (crea-pelicula t m q))                                         ; definición de apply
= (list (pelicula-titulo (crea-pelicula t m q))
        (pelicula-minutos (crea-pelicula t m q))
        (pelicula-precio (crea-pelicula t m q)))                  ; definición de construccion
= (list t m q)                                                    ; leyes de selección (A)
```

**C. $C \circ C^{-1}$.** Toda película es `(crea-pelicula t m q)` para algunos `t`, `m` y `q`: así se
construyen. Aplicada a ella, $C^{-1}$ da `(list t m q)` por B, y $C$ la vuelve a armar. Un disco no
es de esa forma: los selectores de película leen sus campos en las posiciones de una película, y el
constructor arma una película con ellos. Por eso la igualdad es «en las películas»: es la condición
de MacLennan, «$C^{-1}$ solo está definida en la variante $C$». En Scheme, aplicada a otra variante,
no da error: da un dato equivocado, que es peor.

**D. Selectores y posiciones.** `(pelicula-minutos a)` es el segundo de la lista de campos:
`(car (cdr (C⁻¹ a)))`. Es la identidad de MacLennan
$\phi_k = \mathrm{left} \circ \mathrm{right}^{k-1} \circ C^{-1}$, con `car` por *left* y `cdr` por *right*. La operación genérica `precio` mira
la etiqueta y elige el selector de la variante: con un disco, `disco-precio`. Usar el selector de
otra variante es el error que el `case` evita.

::: solucion 6-8-42
:::

**Extender las identidades del producto.** El ejercicio 6-8-31 demuestra estas identidades para un
registro de una sola variante, con la construcción de la sección 5.5. Para el tipo suma valen las
mismas, variante por variante, con una condición más: que el dato sea de esa variante. Lo que
agrega la suma es la operación genérica, que despacha por la etiqueta.

**Lo que Verificar no ve.** Las filas «escribir» comparan valores: `'("Viento sur" 95 4500)` escrito
a mano pasa la primera. La tabla de pasos no ve si se sabría decir en qué dominio vale cada
identidad, que es lo que distingue la suma del producto.

**Se retoman** la sección 4.1 (el catálogo etiquetado), la 5.5 (`componer` y `construccion`) y los
ejercicios 6-8-31 y 6-8-33, que demuestran identidades de la misma forma.

## Ejercicio 6-8-43 — Reducir por mitades {#ejercicio-6-8-43}

**Ejemplos primero.** Con `list` en lugar de `f` se ve cómo agrupa cada reducción, y con
`string-append`, que es asociativa, que el agrupamiento no cambia el valor:

| Expresión | Valor |
|---|---|
| `(reduccion-por-mitades list '(1 2 3 4 5))` | `((1 2) (3 (4 5)))` |
| `((reduccion-derecha list) '(1 2 3 4 5))` | `(1 (2 (3 (4 5))))` |
| `(reduccion-por-mitades string-append '("lu" "na" "re" "sa" "co"))` | `"lunaresaco"` |
| `((reduccion-derecha string-append) '("lu" "na" "re" "sa" "co"))` | `"lunaresaco"` |
| `(reduccion-por-mitades - '(50 4 3 2))` | `45` |
| `((reduccion-derecha -) '(50 4 3 2))` | `47` |

Las dos reducciones hacen las mismas cuentas con los mismos elementos, en el mismo orden, y solo
cambian los paréntesis. Eso es exactamente lo que la asociatividad permite cambiar. La resta, que
no es asociativa, muestra que sin esa hipótesis el teorema es falso.

**La forma del dato.** Las dos funciones trabajan con listas **no vacías**: su caso más chico es la
lista de un elemento, no `'()`. Por eso las inducciones de este ejercicio empiezan en `(list x)`,
como la de la sección que empieza en 5. Y `reduccion-por-mitades` no se llama con el `cdr`, sino
con dos mitades que pueden ser mucho más cortas que `l`: para ella hace falta la **inducción
completa** sobre el largo, que supone el teorema para **todas** las listas más cortas.

**Por qué dos lemas.** El paso del teorema tiene `(f (reduccion-por-mitades f izq)
(reduccion-por-mitades f der))`. La hipótesis lo convierte en algo sobre `reduccion-derecha` de cada
mitad, y hay que volver a `l`: hacen falta un lema que junte las dos reducciones en una de la
concatenación (A) y otro que diga que las dos mitades concatenadas son `l` (B).

**Lema A.** Para `f` asociativa y `a`, `b` no vacías,
`((reduccion-derecha f) (concatenada a b))` es `(f ((reduccion-derecha f) a) ((reduccion-derecha f) b))`.
Por inducción sobre `a`. Se abrevia `R` por `(reduccion-derecha f)` solo para que los renglones
entren; no es código. Caso base, `a` igual a `(list x)`:

```scheme sin-ejecutar
(R (concatenada (list x) b))
= (R (cons x b))                 ; definición de concatenada, dos veces
= (f x (R b))                    ; definición de reduccion-derecha: b no es vacía
= (f (R (list x)) (R b))         ; definición de reduccion-derecha, de derecha a izquierda
```

Paso, `a` igual a `(cons x r)` con `r` no vacía; la hipótesis inductiva es
`(R (concatenada r b))` igual a `(f (R r) (R b))`:

```scheme sin-ejecutar
(R (concatenada (cons x r) b))
= (R (cons x (concatenada r b)))     ; definición de concatenada
= (f x (R (concatenada r b)))        ; definición de reduccion-derecha: (concatenada r b) no es vacía
= (f x (f (R r) (R b)))              ; hipótesis inductiva
= (f (f x (R r)) (R b))              ; f es asociativa
= (f (R (cons x r)) (R b))           ; definición de reduccion-derecha, de derecha a izquierda
```

La asociatividad entra en un solo renglón. Con la resta, ese renglón es falso: `(- 50 (- 4 1))` es
47 y `(- (- 50 4) 1)` es 45.

**Lema B.** Para todo natural `k` y toda lista `l`, `(concatenada (primeros k l) (sin-los-primeros k l))`
es `l`. Por inducción sobre `k`, para todas las listas a la vez. Si `k` es 0 o `l` es vacía, las dos
funciones toman su primera rama: los primeros son `'()` y el resto es `l`, y `(concatenada '() l)` es
`l`. Si no, `l` es `(cons y s)`:

```scheme sin-ejecutar
(concatenada (primeros k (cons y s)) (sin-los-primeros k (cons y s)))
= (concatenada (cons y (primeros (- k 1) s)) (sin-los-primeros (- k 1) s))
                                     ; definición de primeros y de sin-los-primeros
= (cons y (concatenada (primeros (- k 1) s) (sin-los-primeros (- k 1) s)))
                                     ; definición de concatenada
= (cons y s)                         ; hipótesis inductiva, para k - 1 y la lista s
```

La hipótesis se usa con otra lista, `s`, y no con `l`: por eso el enunciado dice «para toda lista»
dentro de la inducción sobre `k`. Es un caso chico de generalizar el enunciado, como en
«Cuando la demostración se traba». El ejercicio 3-2-08 lo probaba en algunas listas; aquí queda
demostrado.

**El teorema.** Para `f` asociativa y toda lista no vacía `l`, `(reduccion-por-mitades f l)` es
`((reduccion-derecha f) l)`. Por inducción completa sobre el largo $n$ de `l`.

- **Caso base**, $n = 1$, `l` igual a `(list x)`: las dos funciones toman su primera rama y dan `x`.
- **Paso**, $n \ge 2$. Sea $m$ igual a `(quotient n 2)`. Como $n \ge 2$, $1 \le m < n$: `izq`, los
  primeros $m$, tiene $m$ elementos, y `der`, el resto, tiene $n - m$, que también está entre 1 y
  $n - 1$. Las dos mitades son no vacías y más cortas que `l`, así que la hipótesis vale para las
  dos:

```scheme sin-ejecutar
(reduccion-por-mitades f l)
= (f (reduccion-por-mitades f izq) (reduccion-por-mitades f der))
                                     ; definición de reduccion-por-mitades y de partida-al-medio
= (f (R izq) (R der))                ; hipótesis inductiva, dos veces
= (R (concatenada izq der))          ; lema A, de derecha a izquierda
= (R l)                              ; lema B, con k = m
```

**El corolario.** Para `a` y `b` no vacías, `(concatenada a b)` no es vacía, y:

```scheme sin-ejecutar
(reduccion-por-mitades f (concatenada a b))
= (R (concatenada a b))                                    ; el teorema
= (f (R a) (R b))                                          ; lema A
= (f (reduccion-por-mitades f a) (reduccion-por-mitades f b)) ; el teorema, con a y con b
```

Es la propiedad de MacLennan, y no tiene inducción propia: sale de las otras tres.

**La versión que se traba.** El camino directo para el corolario sería abrir la definición de
`reduccion-por-mitades` en `(concatenada a b)` y esperar que las mitades sean `a` y `b`. No lo son:
`partida-al-medio` corta por la mitad del largo total. Con `a` de un elemento y `b` de cuatro, las
mitades tienen dos y tres. La primera fila de la última tabla de pasos es ese error. Pasar por una
reducción que no depende de dónde se corta, `reduccion-derecha`, es lo que destraba la prueba.
Tampoco alcanza la inducción común, con la hipótesis solo para la lista de un elemento menos: las
mitades son mucho más cortas que `l`.

::: solucion 6-8-43
:::

**Ambigüedades del enunciado.** Las dos funciones no tienen valor para `'()`: el teorema habla de
listas no vacías, y por eso la última tabla agrega 50 al principio de cada lista al azar. Se supone
además que `f` termina con los valores de la lista, como en toda la sección. La asociatividad se
pide solo sobre los valores que aparecen; con números exactos, `+` y `*` la cumplen, y con números
inexactos no siempre (sección 6.8, «La aritmética se da por buena»).

**Lo que Verificar no ve.** Las filas `escribir` comparan valores con los testigos, y con
`string-append`, que es asociativa, cualquier agrupamiento de los mismos textos da lo mismo: la
primera fila no distingue `(f x (f (R r) (R b)))` de `(f (f x (R r)) (R b))`. Por eso la tercera usa
`list`, que sí muestra los paréntesis. Las tablas de pasos no ven si se sabría escribir la
demostración entera, ni el cálculo de que las dos mitades tienen entre 1 y $n - 1$ elementos.

**Otras soluciones.** Con `f` asociativa, `reduccion-izquierda` del ejercicio 5-6-02 también da lo
mismo: el lema A tiene una versión por la izquierda, y el teorema se demuestra igual. Que las tres
reducciones coincidan es lo que permite elegir la que convenga: por mitades, las dos llamadas
podrían hacerse a la vez, y con una cantidad de niveles que crece como el logaritmo del largo
(`niveles-de-reduccion`, del ejercicio 5-6-34).

**Referencias.** `reduccion-por-mitades` y `partida-al-medio` son del ejercicio 5-6-34, que clasificó
estas afirmaciones sin demostrarlas; `reduccion-derecha`, del 5-6-03; `concatenada`, de la sección
3.3. La inducción completa está en la sección 6.8, «La inducción puede empezar en otro número».

## Ejercicio 6-8-44 — Un camino en el árbol infinito {#ejercicio-6-8-44}

**Ejemplos primero.** Algunos caminos y el nodo al que llevan:

| Camino `p` | `(cadena-del-camino p)` | La misma bajada, con los selectores |
|---|---|---|
| `()` | `()` | `cadenas-binarias` |
| `(izq)` | `(0)` | `(arbol-infinito-izq cadenas-binarias)` |
| `(izq der)` | `(0 1)` | `(arbol-infinito-der (arbol-infinito-izq cadenas-binarias))` |
| `(der der izq)` | `(1 1 0)` | `(arbol-infinito-izq (arbol-infinito-der (arbol-infinito-der cadenas-binarias)))` |

La última columna muestra de dónde sale la palabra «invertida» de MacLennan: con los selectores, el
primer paso es el de más adentro, y la expresión se lee al revés que el camino. MacLennan escribe
el camino como una composición de funciones, `right ∘ left ∘ left ∘ right ∘ right`, y por eso su
cadena es la del camino invertida. Aquí el camino es una lista en el orden en que se baja, y la
cadena sale derecha.

**La forma del dato.** El árbol no tiene caso base: no hay árbol vacío ni hojas, y no se puede hacer
inducción sobre él. Lo que sí es finito es el **camino**, una lista. La inducción va sobre la lista
de pasos, con los dos casos de la sección: `'()` y `(cons paso q)`. Como el paso puede ser `izq` o
`der`, el paso inductivo tiene dos casos, iguales salvo el 0 o el 1.

**Por qué un lema.** El paso del teorema baja primero un nivel, y queda
`(subarbol-del-camino q (arbol-infinito-der cadenas-binarias))`: el resto del camino, pero en otro
árbol, el mapa de `cadenas-binarias`. La hipótesis habla de `cadenas-binarias`, no de su mapa. Hace
falta un lema que saque el mapa afuera: bajar por un mapa y tomar la raíz es lo mismo que bajar por el
árbol y aplicar `f` a la raíz.

**El lema.** Para todo camino `p`, toda función `f` y todo árbol `a`,
`(arbol-infinito-raiz (subarbol-del-camino p (mapa-arbol-infinito f a)))` es
`(f (arbol-infinito-raiz (subarbol-del-camino p a)))`. Por inducción sobre `p`, **para todos los
árboles a la vez**. Se abrevian `raiz`, `izq`, `sub` y `mapa` por los nombres largos, solo para que
los renglones entren. Caso base:

```scheme sin-ejecutar
(raiz (sub '() (mapa f a)))
= (raiz (mapa f a))              ; definición de subarbol-del-camino
= (f (raiz a))                   ; definición de mapa-arbol-infinito
= (f (raiz (sub '() a)))         ; definición de subarbol-del-camino, de derecha a izquierda
```

Paso, `p` igual a `(cons 'izq q)`, con la hipótesis para `q` y cualquier árbol `t`:

```scheme sin-ejecutar
(raiz (sub (cons 'izq q) (mapa f a)))
= (raiz (sub q (izq (mapa f a))))    ; definición de subarbol-del-camino
= (raiz (sub q (mapa f (izq a))))    ; definición de mapa-arbol-infinito: el hijo forzado
= (f (raiz (sub q (izq a))))         ; hipótesis inductiva, con t igual a (izq a)
= (f (raiz (sub (cons 'izq q) a)))   ; definición de subarbol-del-camino, de derecha a izquierda
```

Con `der`, lo mismo. La hipótesis se usa con el árbol `(izq a)`, no con `a`: si el lema se
enunciara para un árbol fijo, el paso no podría usarla. Es generalizar el enunciado, como con el
acumulador de `producto-por-factorial` en la sección.

**El teorema.** Para todo camino `p`, `(raiz (sub p cadenas-binarias))` es `(cadena-del-camino p)`.
Caso base: `(sub '() cadenas-binarias)` es `cadenas-binarias`, cuya raíz es `'()`, que es
`(cadena-del-camino '())`. Paso, `p` igual a `(cons 'der q)`, con la hipótesis
`(raiz (sub q cadenas-binarias))` igual a `(cadena-del-camino q)`:

```scheme sin-ejecutar
(raiz (sub (cons 'der q) cadenas-binarias))
= (raiz (sub q (arbol-infinito-der cadenas-binarias)))       ; definición de subarbol-del-camino
= (raiz (sub q (mapa (lambda (c) (cons 1 c)) cadenas-binarias))) ; definición de cadenas-binarias
= (cons 1 (raiz (sub q cadenas-binarias)))                   ; el lema, con f la lambda
= (cons 1 (cadena-del-camino q))                             ; hipótesis inductiva
= (cadena-del-camino (cons 'der q))                          ; definición de cadena-del-camino
```

Con `izq`, el mismo razonamiento da `(cons 0 (cadena-del-camino q))`. Por el principio de
inducción sobre listas, el teorema vale para todo camino.

**La versión que se traba.** Sin el lema, el tercer renglón del paso no tiene justificación: la
hipótesis inductiva es sobre `cadenas-binarias`, y el árbol que queda es su mapa. Intentar el lema
para el árbol fijo `cadenas-binarias` tampoco sale, por la razón de arriba: su paso pide la
hipótesis en un hijo.

::: solucion 6-8-44
:::

**Ambigüedades del enunciado.** Un paso que no es `izq` se toma como `der`, por el `else` de
`subarbol-del-camino` y el `if` de `cadena-del-camino`: las dos funciones lo tratan igual, así que
el teorema vale también para listas con otros símbolos, que cuentan como `der`. El teorema dice
algo de cada camino finito; no hay «camino infinito» en una lista.

**Lo que Verificar no ve.** Las filas `escribir` comparan valores con el testigo `q`: la primera
acepta `'(1 0 0 1)` escrito a mano. La tabla de pasos no ve si se sabría escribir el lema, que es la
idea central.

**Referencias.** El árbol, su mapa y `cadenas-binarias` son del ejercicio 6-3-39, que dejó esta
demostración para la sección 6.8. La sección 6.8, «Otras estructuras», explica la inducción sobre
la posición para datos infinitos; el ejercicio 6-8-34 hace lo mismo con los flujos.

## Ejercicio 6-8-45 — El producto de Peano {#ejercicio-6-8-45}

**Ejemplos primero.** Con los testigos $m = 4$, $n = 3$ y $k = 5$:

| Ley | Lado izquierdo | Lado derecho |
|---|---|---|
| neutro | `(producto-de-peano 4 1)` ⇒ 4 | `4` |
| cero | `(producto-de-peano 0 3)` ⇒ 0 | `0` |
| distributividad | `(producto-de-peano 4 (suma-de-peano 3 5))` ⇒ 32 | `(suma-de-peano 12 20)` ⇒ 32 |
| asociatividad | `(producto-de-peano 12 5)` ⇒ 60 | `(producto-de-peano 4 15)` ⇒ 60 |
| conmutatividad | `(producto-de-peano 4 3)` ⇒ 12 | `(producto-de-peano 3 4)` ⇒ 12 |

**La forma del dato.** `producto-de-peano` recorre su **segundo** argumento, como la suma: el caso
base es $m \cdot 0$ y el paso usa $n - 1$. Por eso cada inducción va sobre el argumento que la
definición recorre, el de la derecha. Lo que la definición dice del primer argumento es nada: que
$0 \cdot n = 0$ o que el 1 es neutro por la izquierda no sale abriendo la definición, y hacen falta
lemas. En las cadenas se escribe $m \cdot n$ por `(producto-de-peano m n)` y $m + n$ por
`(suma-de-peano m n)`, solo para que entren; cada renglón es una ecuación entre expresiones de
Scheme.

**A. El neutro por la derecha.**
$m \cdot 1 = m + m \cdot 0 = m + 0 = m$: la definición del producto dos veces y la de la suma.

**B. El lema del cero**, $0 \cdot n = 0$. Caso base: $0 \cdot 0 = 0$ por la definición. Paso, con la
hipótesis $0 \cdot (n-1) = 0$: $0 \cdot n = 0 + 0 \cdot (n - 1) = 0 + 0 = 0$.

**C. La distributividad**, por inducción sobre $k$. Caso base:
$m \cdot (n + 0) = m \cdot n = m \cdot n + 0 = m \cdot n + m \cdot 0$. Paso, con la hipótesis para
$k - 1$:

$$
\begin{aligned}
m \cdot (n + k) &= m \cdot (n + (k-1) + 1) && \text{definición de la suma} \\
&= m + m \cdot (n + (k - 1)) && \text{definición del producto} \\
&= m + (m \cdot n + m \cdot (k-1)) && \text{hipótesis inductiva} \\
&= m \cdot n + (m + m \cdot (k-1)) && \text{asociatividad y conmutatividad de la suma (6-8-35)} \\
&= m \cdot n + m \cdot k && \text{definición del producto}
\end{aligned}
$$

**D. La asociatividad**, por inducción sobre $k$. Caso base: los dos lados valen 0, por la definición
del producto (tres veces). Paso:

$$
\begin{aligned}
(m \cdot n) \cdot k &= m \cdot n + (m \cdot n) \cdot (k - 1) && \text{definición del producto} \\
&= m \cdot n + m \cdot (n \cdot (k - 1)) && \text{hipótesis inductiva} \\
&= m \cdot (n + n \cdot (k - 1)) && \text{distributividad (C), de derecha a izquierda} \\
&= m \cdot (n \cdot k) && \text{definición del producto}
\end{aligned}
$$

**E. El lema del sucesor**, $(j+1) \cdot m = m + j \cdot m$, por inducción sobre $m$. Caso base: los
dos lados valen 0. Paso:

$$
\begin{aligned}
(j+1) \cdot m &= (j + 1) + (j+1) \cdot (m - 1) && \text{definición del producto} \\
&= (j + 1) + ((m - 1) + j \cdot (m - 1)) && \text{hipótesis inductiva} \\
&= ((m - 1) + 1) + (j + j \cdot (m - 1)) && \text{leyes de la suma (6-8-35)} \\
&= m + j \cdot m && \text{aritmética y definición del producto}
\end{aligned}
$$

**F. La conmutatividad**, por inducción sobre $n$. Caso base: $m \cdot 0 = 0 = 0 \cdot m$, por la
definición y el lema del cero. Paso:

$$
\begin{aligned}
m \cdot n &= m + m \cdot (n - 1) && \text{definición del producto} \\
&= m + (n - 1) \cdot m && \text{hipótesis inductiva} \\
&= ((n - 1) + 1) \cdot m && \text{lema del sucesor, de derecha a izquierda} \\
&= n \cdot m && \text{aritmética}
\end{aligned}
$$

Con la conmutatividad, el 1 también es neutro por la izquierda, $1 \cdot n = n \cdot 1 = n$, y la
distributividad vale también por la derecha: $(m + n) \cdot k = m \cdot k + n \cdot k$. Son las
cuatro leyes que pide MacLennan.

**La versión que se traba.** Si se intenta la conmutatividad directamente, el caso base pide
$m \cdot 0 = 0 \cdot m$; la definición da el lado izquierdo, y del derecho no dice nada, porque
$0 \cdot m$ recorre $m$. Eso pide el lema del cero. El paso se traba igual: después de la hipótesis
queda $m + (n - 1) \cdot m$, y hay que saber qué hace el producto cuando crece el **primer**
argumento. Las dos trabas dicen qué lemas faltan: son los dos casos de la gramática de los naturales
(0 y el sucesor) en el argumento que la definición no recorre. Es la misma situación que la
conmutatividad de la suma en el ejercicio 6-8-35.

::: solucion 6-8-45
:::

**Ambigüedades del enunciado.** `predecesor` pide que su argumento no sea 0; las definiciones lo
llaman solo en la segunda rama, y las demostraciones también, en el paso. Los testigos y las leyes
hablan de naturales: con un segundo argumento negativo, `producto-de-peano` no termina, y las leyes
no dicen nada de él. La suma de Peano de 6-8-35 se escribe con los naturales de Scheme para poder
evaluar los testigos; la demostración usa solo sus ecuaciones, que son las de la sección 6.6.

**Lo que Verificar no ve.** Las filas `escribir` comparan números: la última acepta `3`, aunque se
pedía razonar con la conmutatividad. Las tablas de pasos no ven si se sabría ordenar las
demostraciones (cuál necesita a cuál), que es lo más difícil del ejercicio: la asociatividad usa la
distributividad, y la conmutatividad, los dos lemas.

**Otras soluciones.** La conmutatividad también sale de la distributividad por la derecha, si se la
demuestra antes por inducción sobre $k$: $(j + 1) \cdot m = j \cdot m + 1 \cdot m$, y con
$1 \cdot m = m$ (otro lema, por inducción) se obtiene el lema del sucesor.

**Referencias.** La suma y el producto codificados son de los ejercicios 6-6-04 y 6-6-10, que dejaron
estas leyes para la sección 6.8; las de la suma se demuestran en el ejercicio 6-8-35, y las de la
resta y el cociente, en el 6-8-36. El razonamiento del lema del sucesor es el de
`producto-por-sumas`, en la sección 2.6 y el ejercicio 6-8-04.

## Ejercicio 6-8-46 — Contar multiplicaciones: a veces conviene probar más {#ejercicio-6-8-46}

**Ejemplos primero.** Se abrevia $M(e)$ por `(multiplicaciones-de-potencia-modular-en-arbol e)`:

| $e$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 12 | 16 |
|---|---|---|---|---|---|---|---|---|---|---|
| $M(e)$ | 0 | 1 | 3 | 4 | 7 | 8 | 9 | 15 | 19 | 31 |
| $2e - 1$ | | 1 | 3 | 5 | 7 | 9 | 11 | 15 | 23 | 31 |

$M(e)$ está siempre entre $e$ y $2e - 1$, y toca la cota de arriba en las potencias de 2: el árbol de
multiplicaciones de *Concrete Abstractions* está completo.

**La forma del dato.** $M$ se llama con la mitad o con $e - 1$, según la paridad: la hipótesis tiene
que valer para cualquier natural menor, y la inducción es **completa**. El paso tiene dos casos, uno
por cada cláusula del `cond` que llama: $e$ par y $e$ impar. Las definiciones son las ecuaciones

$$
M(0) = 0, \qquad M(e) = 1 + 2\,M(e/2) \text{ si } e \text{ es par}, \qquad M(e) = 1 + M(e - 1) \text{ si es impar.}
$$

**A. La cota inferior.** Caso base: $M(0) = 0 \ge 0$. Paso, $e \ge 1$, con la hipótesis para todo
natural menor que $e$:

- $e$ par: $M(e) = 1 + 2\,M(e/2) \ge 1 + 2 \cdot \frac{e}{2} = e + 1 \ge e$.
- $e$ impar: $M(e) = 1 + M(e - 1) \ge 1 + (e - 1) = e$.

**B. La cota superior.** Vale desde $e = 1$ (con $e = 0$, $2e - 1$ es $-1$, y $M(0) = 0$ la pasa).
Caso base: $M(1) = 1 + M(0) = 1 = 2 \cdot 1 - 1$. Paso, $e \ge 2$, con la hipótesis para todo
natural entre 1 y $e - 1$:

- $e$ par: $e/2$ está entre 1 y $e - 1$, y
  $M(e) = 1 + 2\,M(e/2) \le 1 + 2\left(2 \cdot \frac{e}{2} - 1\right) = 1 + 2e - 2 = 2e - 1$.
- $e$ impar, entonces $e \ge 3$: $e - 1$ está entre 2 y $e - 1$, y
  $M(e) = 1 + M(e - 1) \le 1 + 2(e - 1) - 1 = 2e - 2 \le 2e - 1$.

Los dos casos del paso necesitan que la hipótesis esté disponible: por eso el caso base es $e = 1$ y
no $e = 0$. Si la inducción empezara en 0, el caso par con $e = 2$ pediría la cota para 1, que está,
pero el impar con $e = 1$ pediría la cota para 0, que es falsa.

**C. La cota débil, que se traba.** Se intenta $M(e) \le 2e$ con la hipótesis $M(i) \le 2i$. El caso
impar sale: $1 + 2(e - 1) = 2e - 1 \le 2e$. El par, no:

$$
M(e) = 1 + 2\,M(e/2) \le 1 + 2 \cdot 2 \cdot \frac{e}{2} = 2e + 1,
$$

y $2e + 1$ no es menor o igual que $2e$. La multiplicación que junta las dos mitades suma 1 en cada
nivel, y la cota débil no deja lugar para él: cada mitad puede usar su cota entera, y al juntarlas
sobra uno. La fuerte deja ese lugar: cada mitad gasta a lo sumo $e - 1$, y queda 1 justo para la
multiplicación de arriba. **Una hipótesis más fuerte da más para usar en el paso**, y por eso, en una
inducción, a veces es más fácil demostrar más. La cota $2e$ es verdadera, porque se deduce de la
$2e - 1$; lo que no sale es su demostración directa.

::: solucion 6-8-46
:::

**Ambigüedades del enunciado.** La función cuenta multiplicaciones de `*`, no los `remainder`: los
dos se hacen la misma cantidad de veces, así que las cotas valen también para los restos. Se cuentan
las de las dos llamadas sobre la mitad aunque calculen lo mismo, porque `potencia-modular-en-arbol`
las hace las dos. Que `multiplicaciones-de-potencia-modular-en-arbol` cuente bien las
multiplicaciones de la otra se da por bueno: las dos tienen la misma forma, y eso también se
demostraría por inducción.

**Lo que Verificar no ve.** Las filas `escribir` comparan números: la tercera acepta 31 escrito a
mano. Las tablas no ven el cálculo de que la mitad o $e - 1$ caen en el rango de la hipótesis, que es
donde está la sutileza del caso base.

**Referencias.** Las dos funciones son del ejercicio 3-10-22; la versión que calcula la mitad una
sola vez, `potencia-modular`, hace a lo sumo $2 \log_2 e + 1$ multiplicaciones, como
`potencia-rapida` de la sección 3.10. La sección 6.8 anuncia este ejercicio en «Cuando la
demostración se traba»: la propiedad es demasiado débil.

## Ejercicio 6-8-47 — Por qué los naturales son inductivos {#ejercicio-6-8-47}

**Ejemplos primero.** Cada natural de la representación es la cantidad de listas vacías que tiene:

| Natural | Armado con la gramática | `(entero-de-natural …)` |
|---|---|---|
| `()` | `cero` | 0 |
| `(())` | `(sucesor cero)` | 1 |
| `(() () ())` | `(sucesor (sucesor (sucesor cero)))` | 3 |
| `(suma '(() () ()) '(() () () ()))` ⇒ `(() () () () () () ())` | siete sucesores | 7 |

**A. Por qué la construcción justifica la inducción.** La gramática tiene dos reglas, `cero` y
`sucesor`, y la cláusula «y solo eso». Con ella, cada natural se alcanza desde `cero` con una
cantidad finita de sucesores, y el principio de inducción sigue exactamente ese camino: el caso base
da la propiedad para `cero`, y cada uso del paso la lleva un sucesor más allá. Para un natural con
$k$ sucesores alcanzan $k$ usos del paso. Sin «y solo eso» podría haber otros valores (la lista
`(a)`, un flujo sin fin de listas vacías) a los que el caso base y el paso no llegan, y la
inducción no diría nada de ellos. La tabla de frases repasa estas ideas; la nota de cada fila dice
por qué.

Es la misma gramática que la de los números de Scheme, 0 y sumar 1, y que la de las listas, `'()` y
`cons`: aquí el `cons` lleva siempre la misma carga, una lista vacía, y por eso los naturales son
las listas que olvidaron sus elementos, como dice la sección con `largo`.

**B. La suma es correcta.** La suma recorre su segundo argumento, y la inducción va sobre él, `m`,
con `n` fijo. Caso base, `m` es `cero`:

```scheme sin-ejecutar
(entero-de-natural (suma n cero))
= (entero-de-natural n)                                    ; definición de suma
= (+ (entero-de-natural n) 0)                              ; aritmética
= (+ (entero-de-natural n) (entero-de-natural cero))       ; definición de entero-de-natural
```

Paso, `m` es `(sucesor p)`, con la hipótesis para `p`:

```scheme sin-ejecutar
(entero-de-natural (suma n (sucesor p)))
= (entero-de-natural (sucesor (suma n p)))                 ; definición de suma y de predecesor
= (+ 1 (entero-de-natural (suma n p)))                     ; definición de entero-de-natural
= (+ 1 (+ (entero-de-natural n) (entero-de-natural p)))    ; hipótesis inductiva
= (+ (entero-de-natural n) (+ 1 (entero-de-natural p)))    ; aritmética
= (+ (entero-de-natural n) (entero-de-natural (sucesor p))) ; definición de entero-de-natural
```

Por el principio de inducción de estos naturales, la suma es correcta para todo `m`.

**El paso con $n - 1$ o con el sucesor.** La sección escribe el paso con $n - 1$: se supone la
propiedad para `(predecesor m)` y se demuestra para `m`. Aquí se escribió al revés: se supone para
`p` y se demuestra para `(sucesor p)`. Son lo mismo porque, si `m` no es `cero`, `m` es
`(sucesor (predecesor m))`: el `car` de un natural que no es cero es siempre `()`. Con la lista
`(a)`, que no es un natural, esa ley falla: su sucesor del predecesor es `(())`.

::: solucion 6-8-47
:::

**Ambigüedades del enunciado.** La fuente, un desafío de un curso de matemática discreta, no fija la
representación: aquí se usa la de 4-1-42 para que los naturales sean datos que se pueden mirar. La
corrección de la suma supone que `n` y `m` son naturales de la representación; con `(a)` como `m`,
`suma` también termina, pero `entero-de-natural` cuenta igual la `a`, y el resultado sigue «bien»
por accidente.

**Lo que Verificar no ve.** Las filas `escribir` comparan valores: la primera acepta
`(sucesor p)`, y la tercera, `(natural-de-entero 2)`. La tabla de frases no ve si se sabría explicar
por qué la construcción es inductiva con palabras propias.

**Referencias.** La representación es la del ejercicio 4-1-42; la de la sección 6.6 es otra, con
pares codificados, y tiene la misma gramática. La sección 6.8, «El principio de inducción», explica
la cláusula «y solo eso» para los números; el ejercicio 6-8-45 demuestra las leyes del producto
sobre los mismos sucesores.

## Ejercicio 6-8-48 — Una medida que decrece {#ejercicio-6-8-48}

**Ejemplos primero.** Los argumentos de las llamadas de `(alineado '(((a b) c) d))`, con sus dos
medidas:

| Argumento | Cláusula que lo produjo | `cantidad-de-atomos` | `peso-ponderado` |
|---|---|---|---|
| `(((a b) c) d)` | el dato | 4 | 15 |
| `((a b) (c d))` | corrimiento | 4 | 9 |
| `(a (b (c d)))` | corrimiento | 4 | 5 |
| `(b (c d))` | segundo componente | 3 | 3 |
| `(c d)` | segundo componente | 2 | 3 |
| `d` | segundo componente | 1 | 1 |

La cantidad de átomos se queda quieta en los corrimientos; el peso baja en cada renglón. Que una
medida no baje no dice que la función no termine: solo que esa medida no lo muestra.

**Por qué hace falta una medida.** Las funciones de las secciones anteriores terminan porque cada
llamada recibe una **parte** del dato: el `cdr`, un hijo, $n - 1$. La inducción estructural las
cubre. `alineado`, en la segunda cláusula, recibe un dato nuevo, armado por `corrido-a-la-derecha`,
que tiene los mismos átomos: es el séptimo mandamiento de *The Little Schemer* (recurrir sobre las
partes) roto a propósito. La salida es encontrar un natural que baje en cada llamada. Como los
naturales no bajan para siempre, la cadena de llamadas tiene que cortarse.

**Por qué el peso.** El corrimiento achica el primer componente, de `(x y)` a `x`, y agranda el
segundo, de `z` a `(y z)`. Una medida que cuente más el primero que el segundo baja: con el doble,
el dato `((x y) z)` pesa $4x + 2y + z$ y su corrimiento $2x + 2y + z$, abreviando con la letra el peso
de cada parte. Con el mismo peso para los dos, como `cantidad-de-atomos`, los dos lados son
$x + y + z$.

**El lema.** Para todo dato `p`, `(peso-ponderado p)` es al menos 1. Por inducción estructural sobre
el dato: un átomo pesa 1; una lista `(u v)` pesa $2 \cdot u + v$, y por las dos hipótesis, una por
componente, eso es al menos $2 + 1 = 3$.

**El peso baja.** En la segunda cláusula, el dato es `((x y) z)`:

```scheme sin-ejecutar
(peso-ponderado (corrido-a-la-derecha (list (list x y) z)))
= (peso-ponderado (list x (list y z)))                    ; definición de corrido-a-la-derecha
= (+ (* 2 (peso-ponderado x)) (* 2 (peso-ponderado y)) (peso-ponderado z))
                                                          ; definición de peso-ponderado, dos veces
< (+ (* 4 (peso-ponderado x)) (* 2 (peso-ponderado y)) (peso-ponderado z))
                                                          ; el lema: (peso-ponderado x) ≥ 1
= (peso-ponderado (list (list x y) z))                    ; definición de peso-ponderado, dos veces
```

En la tercera, el dato es `(x z)` con `x` un átomo, y
`(peso-ponderado z)` es menor que $2 \cdot (\text{peso de } x) + (\text{peso de } z)$, otra vez por el
lema.

**Que termina.** Se demuestra por inducción completa sobre el peso $k$: «`alineado` termina con todo
dato de peso $k$». Con un átomo no hay llamada. Con una lista, la única llamada recibe un dato de
peso menor que $k$, que termina por la hipótesis, y después solo queda armar una lista. La
inducción no va sobre el dato sino sobre un natural que se le asigna, como en la sección 6.8,
«Otras estructuras»: una medida que decrece.

::: solucion 6-8-48
:::

**Ambigüedades del enunciado.** «Dato» es un átomo o una lista de **dos** datos, como los pares de
*The Little Schemer*: con listas de otro largo, `corrido-a-la-derecha` y las medidas miran solo los
dos primeros elementos, y `(alineado '())` devuelve `()`, porque `'()` es un átomo para `atomo?`. El
ejercicio no demuestra que el resultado tenga los mismos átomos en el mismo orden; la tercera fila
`escribir` lo muestra en un caso, y se demostraría con otra inducción sobre el peso.

**Lo que Verificar no ve.** Las filas `escribir` comparan valores: la segunda acepta el 2 sin la
cuenta, y la tercera, la lista copiada del resultado. Las tablas no ven si se sabría **encontrar**
la medida, que es lo difícil: el libro la busca preguntando qué parte del dato se simplifica (el
primer componente) y cuánto más debe pesar (al menos el doble).

**Otras soluciones.** Cualquier peso que cuente el primer componente más de una vez sirve: con el
triple, el corrimiento baja $6x + 2y$, y la tercera cláusula también. Con exactamente una vez, no.
Otra medida natural es la suma de las profundidades de los átomos de la izquierda, pero su
demostración es más larga.

**Referencias.** `corrido-a-la-derecha` es del ejercicio 4-5-07; los datos anidados, de la sección
4.5. *The Little Schemer* sigue con `shuffle`, que con `revpair` en lugar del corrimiento no termina
con algunos datos, y con la función de Collatz, de la que no se sabe si termina siempre.

## Ejercicio 6-8-49 — Aplanar después de mapear es asociativo {#ejercicio-6-8-49}

**Ejemplos primero.** Con los testigos `f`, que lleva `n` a `(n 10n)`, y `g`, que repite los impares
y descarta los pares:

| Expresión | Valor |
|---|---|
| `(mapeo-aplanado f '(3 1 2))` | `(3 30 1 10 2 20)` |
| `(mapeo-aplanado g '(3 30 1 10 2 20))` | `(3 3 1 1)` |
| `((lambda (y) (mapeo-aplanado g (f y))) 3)` | `(3 3)` |
| `(mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) '(3 1 2))` | `(3 3 1 1)` |

Las dos maneras dan la misma lista: la primera arma la lista intermedia entera y después la pasa por
`g`; la segunda pasa por `g` lo que sale de cada elemento, apenas sale.

**La forma del dato.** Las dos funciones del teorema recorren `l`, y la inducción va sobre ella. En
el paso aparece `(mapeo-aplanado g (append (f x) …))`: `mapeo-aplanado` aplicada a una
concatenación, que la definición no sabe abrir. Por eso hace falta primero el lema, que es la misma
situación que el largo de una concatenación en el ★ 6-8-01. `append` con dos listas es `concatenada`
de la sección 3.3, y sus leyes, demostradas en el ejercicio 6-8-09, son que `'()` es neutro y que es
asociativa.

**El lema.** Para todas las listas `a` y `b`, `(mapeo-aplanado g (append a b))` es
`(append (mapeo-aplanado g a) (mapeo-aplanado g b))`. Se abrevia `M` por `mapeo-aplanado`, solo
para que los renglones entren. Caso base: `(M g (append '() b))` es `(M g b)`, que es
`(append '() (M g b))` y `'()` es `(M g '())`. Paso, `a` igual a `(cons y s)`:

```scheme sin-ejecutar
(M g (append (cons y s) b))
= (M g (cons y (append s b)))                  ; definición de append
= (append (g y) (M g (append s b)))            ; definición de mapeo-aplanado
= (append (g y) (append (M g s) (M g b)))      ; hipótesis inductiva
= (append (append (g y) (M g s)) (M g b))      ; asociatividad de la concatenación (6-8-09)
= (append (M g (cons y s)) (M g b))            ; definición de mapeo-aplanado
```

**El teorema.** Sea `h` la función `(lambda (y) (M g (f y)))`. Caso base: los dos lados son `'()`,
por la primera rama de `mapeo-aplanado`. Paso, `l` igual a `(cons x r)`:

```scheme sin-ejecutar
(M g (M f (cons x r)))
= (M g (append (f x) (M f r)))                 ; definición de mapeo-aplanado
= (append (M g (f x)) (M g (M f r)))           ; el lema
= (append (M g (f x)) (M h r))                 ; hipótesis inductiva
= (append (h x) (M h r))                       ; h aplicada a x es (M g (f x))
= (M h (cons x r))                             ; definición de mapeo-aplanado
```

**La versión que se traba.** Sin el lema, el segundo renglón del paso no tiene justificación: la
hipótesis habla de `(M g (M f r))`, y lo que hay es `M g` de una concatenación cuyo segundo pedazo
es `(M f r)`. La hipótesis no se puede usar hasta que el lema separa los dos pedazos. Y el lema, en
su paso, necesita la asociatividad de la concatenación: sin ella queda
`(append (g y) (append …))` agrupado al revés.

::: solucion 6-8-49
:::

**Ambigüedades del enunciado.** `f` y `g` tienen que devolver listas y terminar con cada elemento;
con una `g` que devuelve un número, `append` da un error. La fuente lo dice con otras palabras: es la
ley de asociatividad de la «mónada de listas», un nombre que el curso no usa; en Haskell,
`mapeo-aplanado` es `concatMap` y, con los argumentos al revés, el operador `>>=` de las listas.

**Lo que Verificar no ve.** Las filas `escribir` comparan listas con los testigos; con esas `f` y
`g`, algunos errores dan la misma lista por casualidad, porque `g` trata igual a `n` y a `10n` cuando
`n` es par. Las tablas no ven si se sabría encontrar el lema.

**Otras soluciones.** `mapeo-aplanado` es concatenar después de mapear:
`(M f l)` es `(concatenadas (mapeo f l))`, con `concatenadas` la concatenación de una lista de
listas (el `apply append` del capítulo 5). Con esa forma, el teorema sale de dos leyes sin
inducción nueva: la de la composición de `mapeo` del ejercicio 6-8-29,
`(mapeo g (mapeo f l))` igual a `(mapeo (lambda (x) (g (f x))) l)`, y la de que mapear antes o
después de concatenar da lo mismo, `(mapeo g (concatenadas ls))` igual a
`(concatenadas (mapeo (lambda (u) (mapeo g u)) ls))`, que es el lema de este ejercicio escrito para
una lista de listas. La demostración de arriba es más corta porque usa solo las ecuaciones de
`mapeo-aplanado`.

**Referencias.** `mapeo-aplanado` es de la sección 5.2, y la usan las combinaciones y las ocho reinas
(5.9). Las leyes de la concatenación son del ejercicio 6-8-09; la de la composición de `mapeo`, del
6-8-29.

## Ejercicio 6-8-51 — Nodos negros por rango {#ejercicio-6-8-51}

**Ejemplos primero.** En el testigo, con los nodos de cada camino y su rango:

```dot
digraph rangos {
  node [shape=circle];
  n8 [label="8\n2", style=filled, fillcolor="#444444", fontcolor=white];
  n4 [label="4\n2", style=filled, fillcolor="#c0392b", fontcolor=white];
  n12 [label="12\n2", style=filled, fillcolor="#444444", fontcolor=white];
  n2 [label="2\n1", style=filled, fillcolor="#444444", fontcolor=white];
  n6 [label="6\n1", style=filled, fillcolor="#444444", fontcolor=white];
  n1 [label="1\n1", style=filled, fillcolor="#c0392b", fontcolor=white];
  n10 [label="10\n1", style=filled, fillcolor="#c0392b", fontcolor=white];
  n14 [label="14\n1", style=filled, fillcolor="#c0392b", fontcolor=white];
  n8 -> n4; n8 -> n12; n4 -> n2; n4 -> n6; n2 -> n1; n12 -> n10; n12 -> n14;
}
```

Cada círculo lleva el valor y, debajo, el rango; los rojos tienen el rango de su padre, y cada negro
uno menos que su padre. Los vacíos, que no se dibujan, tienen rango 0. En ningún camino el rango se
repite tres veces seguidas, porque no hay dos rojos seguidos.

**La forma del dato.** El rango de un nodo depende de lo que hay debajo, y las condiciones hablan de
un nodo con sus hijos y sus nietos. Lo local, una sola capa, se resuelve sin inducción: es el lema
P. La inducción hace falta para decir «en **todos** los nodos», y va sobre el árbol, con una
hipótesis por hijo, como la plantilla de la sección 4.2.

**A. El lema P.** Si `a` no es vacío y su altura negra es un número, para cada hijo `h`:

```scheme sin-ejecutar
(rango a)
= (+ (altura-negra h) 1)                                       ; definición de rango
= (+ (altura-negra (rn-izq h)) (if (negro? h) 1 0) 1)          ; definición de altura-negra
= (+ (rango h) (if (negro? h) 1 0))                            ; definición de rango
```

La primera línea es la definición con `h` el hijo izquierdo; para el derecho, vale porque la
definición de `altura-negra` comprobó `(= izq der)`. Si `h` es vacío, el segundo renglón cambia: la
altura negra del vacío es 0, y `(rango a)` es 1, que es `(rango '())` más 1, con el vacío negro. El
lema vale igual.

**B. Las tres condiciones.**

- **R1.** `(rango '())` es 0 por la definición, y si un hijo de `a` es vacío, `(rango a)` es
  $0 + 1 = 1$.
- **R2.** Por el lema P, `(rango a)` es `(rango h)` más 0 o 1.
- **R3.** Con `n` un hijo de `h`, el lema dos veces da que `(rango a)` es `(rango n)` más
  $[n \text{ negro}] + [h \text{ negro}]$, y esa suma es al menos 1 porque, por
  `sin-rojos-seguidos?`, `h` y `n` no son rojos los dos.

**C. El teorema.** Si `(altura-negra a)` es un número y `(sin-rojos-seguidos? a)` es verdadero,
`(rangos-correctos? a)` es verdadero. Por inducción sobre el árbol. El vacío no tiene nodos. Si `a` no
es vacío, los dos invariantes pasan a cada hijo: el `and` de `altura-negra` calculó un número para los
dos, y el de `sin-rojos-seguidos?` pidió lo mismo de los dos. Por la hipótesis, los dos hijos cumplen
las condiciones en todos sus nodos, y por B, `a` las cumple con sus hijos. Un árbol rojinegro cumple
los dos invariantes, y por eso cumple las condiciones de los rangos.

**La versión que se traba.** Si se enuncia el teorema para los árboles con `(rojinegro? a)`, la
hipótesis no se puede usar en el paso: un hijo de un árbol rojinegro puede tener la raíz roja, y no
es rojinegro. El 4 del testigo es uno. La salida es generalizar el enunciado, pidiendo solo lo que
pasa a los hijos; el teorema para los rojinegros sale como un caso particular.

::: solucion 6-8-51
:::

**Ambigüedades del enunciado.** *Concrete Abstractions* cuenta los vacíos como nodos negros, las
hojas del árbol; el ejercicio 4-3-12 también los trata como negros, pero `altura-negra` no los cuenta.
Por eso `rango` suma 1: el vacío del final. Con otra convención, todos los rangos bajan en 1 y la
condición R1 cambia; las otras dos, no. La condición de búsqueda (el orden de los valores) no
interviene: los rangos solo dependen de los colores.

**Lo que Verificar no ve.** La tercera fila `escribir` acepta la lista escrita a mano, y la tabla de
pasos no ve si se sabría elegir los invariantes del teorema, que es la idea central.

**Otras soluciones.** La recíproca, el camino que *Concrete Abstractions* hace en el texto: dado un
árbol con rangos que cumplen R1 a R3, pintar de negro cada nodo cuyo rango es distinto del de su padre
da un árbol rojinegro. También se demuestra por inducción, y es la otra mitad de que las dos
definiciones son equivalentes.

**Referencias.** Los árboles rojinegros, su interfaz y `altura-negra` son del ejercicio 4-3-12; la
sección 6.8, «Otras estructuras», anuncia esta propiedad.
