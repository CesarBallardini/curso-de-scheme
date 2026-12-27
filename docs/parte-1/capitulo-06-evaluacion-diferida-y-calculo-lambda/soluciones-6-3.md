---
search: false
---

# Soluciones de la sección 6.3

Soluciones de los ejercicios de la sección «[6.3 Flujos y listas infinitas](./seccion-6-3.md)» del
[capítulo 6](./index.md): los dos ★ del texto y los de su [práctica](./practica-6-3.md), en el orden
de la práctica.

## Ejercicio 6-3-01 — Iterar y buscar {#ejercicio-6-3-01}

**Ejemplos primero.** Con el doble, `(lambda (n) (* 2 n))`, desde 1:

| Llamada | Valor |
|---|---|
| `(primeros 5 (iterado doble 1))` | `(1 2 4 8 16)` |
| `(primero-en-flujo (lambda (n) (> n 100)) (iterado doble 1))` | `128` |
| `(primero-en-flujo (lambda (n) (> n 0)) (iterado doble 1))` | `1` |

El último caso dice algo de los dos: si la cabeza ya cumple, la búsqueda la devuelve sin mirar la
cola, e `iterado` no aplicó `f` todavía.

**`iterado`, primero.** Un flujo se escribe con su cabeza y la promesa de su cola. La cabeza es `x`.
La cola es la sucesión que empieza en `(f x)`, que tiene la misma forma: el iterado de `f` desde
`(f x)`. La ecuación es

$$
\mathit{iterado}\ f\ x = x : \mathit{iterado}\ f\ (f\ x)
$$

y la definición la copia, con un `delay` en la cola. No hay caso base, porque no hay final.

**La versión que falla.** Calcular `(f x)` antes de armar el par, con un `let`, da los mismos
elementos:

```scheme sin-ejecutar
(define (iterado f x)
  (let ((siguiente (f x)))
    (cons x (delay (iterado f siguiente)))))
```

pero aplica `f` una vez de más: el par de la posición $k$ ya calculó el elemento $k+1$. Con una `f`
que da error en algún punto, el flujo falla un elemento antes de lo debido, y Verificar lo prueba con
`(cabeza (iterado (lambda (n) (/ n 0)) 7))`, que debe dar 7. Dentro del `delay`, `(f x)` se calcula
solo cuando alguien pide la cola.

**`primero-en-flujo`.** Dos casos, según la cabeza: si cumple, es la respuesta; si no, la respuesta
está en la cola. Es `dia-del-primer-domingo` del ejemplo 6-3-turnos sin la cuenta de los días, y con
el predicado como argumento. Como `primero-que-cumple` del ejercicio 5-2-23, pero sin el caso de la
lista vacía, que en un flujo no existe: si ningún elemento cumple, la búsqueda sigue para siempre, y
su valor es $\bot$. El enunciado lo descarta («se supone que alguno cumple»).

::: solucion 6-3-01
:::

**La raíz de 2.** El método de Newton mejora una aproximación $x$ de $\sqrt{2}$ con
$(x + 2/x)/2$. Los iterados desde 1 son, en racionales exactos, $1$, $3/2$, $17/12$, $577/408$,
$665857/470832$, … El primero cuyo cuadrado difiere de 2 en menos de una millonésima es el quinto:
$(577/408)^2 = 2 + 1/166464$ todavía se pasa por unas seis millonésimas. El generador (`iterado` de la
mejora) no sabe cuándo parar, y el selector (`primero-en-flujo` con la tolerancia) no sabe cómo se
mejora: es la separación de Hughes que cerró la sección 6.2. El ejercicio 6-3-41 cambia solo el
selector.

**Otras soluciones.** Los iterados son $x$, seguido del mapa de $f$ sobre los iterados: un flujo
definido a partir de sí mismo, como los naturales. Para nombrar el flujo dentro de su propia
definición, desde una función, se usa `letrec`, que es lo que hace un `define` interno:

::: solucion 6-3-01 implicito
:::

Cada elemento sale del anterior, guardado en la promesa, así que `f` se aplica una vez por posición,
como en la solución principal.

**Lo que Verificar no ve.** Verificar no ve cuántas veces se aplica `f`: una versión que recalculara
cada elemento desde `x` daría los mismos valores.

**Referencias.** `iterate` en Haskell (recuadro de la sección 5.8 y de esta sección); el `gen` de
MacLennan; `find` de los flujos de CS 61A. La sección 5.8 escribió `repetida`, que aplica `f` n
veces: `(elemento (iterado f x) n)` es `((repetida f n) x)`.

## Ejercicio 6-3-02 — Fibonacci y dobles factoriales a partir de sí mismos {#ejercicio-6-3-02}

**La tabla de Fibonacci.** Como la de los factoriales: una fila para la sucesión, otra para su cola,
y la suma.

| Posición $k$ | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| `fibonacci` | 0 | 1 | 1 | 2 | 3 | 5 |
| `(cola fibonacci)` | 1 | 1 | 2 | 3 | 5 | 8 |
| suma | 1 | 2 | 3 | 5 | 8 | 13 |

La fila «suma» es la sucesión desde la posición 2. Entonces la sucesión es 0, seguido de 1, seguido
de la suma de la sucesión con su cola: dos cabezas escritas, cada una con su `delay`, y después
`sumar-flujos`.

**La versión que falla.** Con una sola cabeza escrita,

```scheme sin-ejecutar
(define fibonacci
  (cons 0 (delay (sumar-flujos fibonacci (cola fibonacci)))))
```

para dar el elemento 1 hay que cumplir la promesa de la cola, que pide `(cola fibonacci)`: la misma
promesa que se está cumpliendo. El elemento 1 depende de sí mismo: forzar la promesa pide forzarla
otra vez, y así sin fin, y el valor es $\bot$ (el sitio lo corta; Racket sigue hasta que se lo
detiene). Es la regla del ejemplo
6-3-implicitos: cada elemento tiene que salir de posiciones **anteriores**, y la suma de la posición
$k$ usa las posiciones $k$ y $k+1$ de la sucesión, así que necesita dos elementos escritos antes.

**Los dobles factoriales.** La ecuación es $k!! = k \cdot (k-2)!!$: cada uno usa el de **dos**
posiciones antes, como Fibonacci usa los dos anteriores. La tabla:

| Posición $k$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| `dobles-factoriales` | 1 | 1 | 2 | 3 | 8 | 15 | 48 |
| naturales desde 2 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
| producto | 2 | 3 | 8 | 15 | 48 | 105 | 384 |

La fila «producto» es la sucesión desde la posición 2: dos cabezas escritas, 1 y 1, y después el
producto de la sucesión por los naturales desde 2.

::: solucion 6-3-02
:::

**Ambigüedad del enunciado.** $0!! = 1$ es una convención, como $0! = 1$: el producto de ningún
número. Sin ella, la sucesión empezaría en la posición 1, y la definición cambiaría de cabezas.

**Otras soluciones.** Un generador que lleva los dos últimos elementos como argumentos, sin leer el
propio flujo. Para Fibonacci, el par $(a, b)$ pasa a $(b, a + b)$; para los dobles factoriales, con
$a = (k-2)!!$ y $b = (k-1)!!$, el siguiente es $k \cdot a$:

::: solucion 6-3-02 con-generadores
:::

Las dos maneras calculan cada elemento una vez. La del generador es la del Fibonacci iterativo de la
sección 3.7, con los acumuladores convertidos en argumentos de un generador; la de la solución
principal es la ecuación de la tabla, escrita tal cual.

**Lo que Verificar no ve.** Verificar compara valores: no ve si el flujo está definido a partir de
sí mismo o con un generador. Sí ve el tiempo: `(elemento fibonacci 100)` con una versión que no
compartiera lo calculado, como `fibonacci-sin-memoria` de la sección 6.2, no terminaría.

**Referencias.** El Fibonacci con promesas y sin ellas es el ejemplo 6-2-una-sola-vez; los
factoriales, el ejemplo 6-3-factoriales; la lista de Lucas, con la misma técnica, el ejercicio
6-3-10, y Tribonacci, que suma los tres anteriores, el 6-3-19. En Haskell, `fibonacci = 0 : 1 :
zipWith (+) fibonacci (tail fibonacci)`, del recuadro de la sección.

## Ejercicio 6-3-03 — Leer flujos {#ejercicio-6-3-03}

**Cómo se lee un flujo.** Se escribe la cabeza, y después se pregunta qué promete la cola. En
`triples` la cola promete `(mapa-flujo triplicar triples)`: su cabeza es el triple de la cabeza de
`triples`, su segundo elemento el triple del segundo, y así. Cada elemento sale del anterior:

| Posición | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| `triples` | 2 | 3 · 2 = 6 | 3 · 6 = 18 | 54 | 162 |
| `impares` | 1 | 1 + 2 = 3 | 5 | 7 | 9 |
| `cuenta-atras` | 10 − 0 | 10 − 1 | 10 − 2 | 7 | 6 |
| `repartos` | 60 / −4 = −15 | 60 / −3 = −20 | −30 | −60 | 60 / 0 |

**Qué se calcula y qué no.** Un par de un flujo se arma con su cabeza ya calculada: `mapa-flujo`
hace `(cons (f (cabeza s)) (delay …))`, y `cons` calcula sus dos argumentos. Por eso un elemento que
da error no molesta mientras nadie arme su par, y molesta a todo el que tenga que pasar por él.
`elemento` arma los pares hasta la posición que pide; `primeros n` arma uno más, el par $n$, porque
pide la cola del último antes de llamarse con 0.

::: solucion 6-3-03
:::

**La versión con efectos.** El ejercicio 3.51 de SICP hace lo mismo con un mapa que imprime cada
número que transforma: se ve qué elementos se calculan, y que pedir dos veces el mismo no lo vuelve
a imprimir, porque la promesa guarda su valor. Sin efectos, el error de `repartos` hace de testigo:
si una pregunta lo alcanza, ese par se armó. Lo que una tabla no puede mostrar es que no se calcula
dos veces: ver el ejemplo 6-2-una-sola-vez.

**La cola de una lista común.** `corto` es `(cons 1 (delay '(2 3)))`: su primera cola es una lista
de las de siempre, y `cabeza` y `cola` la tratan como si fuera un flujo. `cabeza` funciona, porque
es `car`; `cola` pide `(force (cdr s))`, y el `cdr` de `(2 3)` es `(3)`, que no es una promesa. R5RS
define `force` solo para promesas: el sitio y Racket responden con un error. Otros Scheme, y R7RS,
permiten que `force` devuelva tal cual lo que no es una promesa; con ellos `(cola (cola corto))`
daría `(3)`, y el error aparecería más tarde, o nunca. Por eso un flujo se arma siempre con `delay`
en cada cola, y uno que termina, con `'()` al final, como el de 6-3-primera-solucion.

**Referencias.** Los primeros flujos para describir son los de los cursos del MIT, como el de SICP
3.53, que se suma consigo mismo (las potencias de 2 del ejemplo 6-3-implicitos); el de la cola que
es una lista común, de un laboratorio de 61A.

## Ejercicio 6-3-04 — Unos, naturales y múltiplos {#ejercicio-6-3-04}

**Ejemplos primero.** Cada flujo, con la posición $k$ arriba:

| $k$ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| `(naturales-desde 7)` | 7 | 8 | 9 | 10 | 11 |
| `pares` | 2 | 4 | 6 | 8 | 10 |
| `potencias-de-2` | 1 | 2 | 4 | 8 | 16 |
| `multiplos-de-3` | 3 | 6 | 9 | 12 | 15 |

**A. Los naturales desde $n$.** Un flujo no tiene caso base: es su primer elemento y la promesa del
resto. El resto de los naturales desde $n$ son los naturales desde $n+1$, y esa llamada va dentro
del `delay`. Sin él, `naturales-desde` se llamaría a sí misma antes de armar el primer par, y no
terminaría:

```scheme sin-ejecutar
(define (naturales-desde n)
  (cons n (naturales-desde (+ n 1))))     ; no termina: cons calcula sus dos argumentos
```

**B. Un elemento por posición.** La tabla dice qué número va en la posición $k$: $2(k+1)$, $2^k$,
$3(k+1)$. Sobre los naturales desde 1, los pares y los múltiplos son el doble y el triple de cada
natural; sobre los naturales desde 0, las potencias son $2$ elevado a cada natural. `mapa-flujo`
aplica esa función a cada natural, y solo cuando se pide el elemento:

::: solucion 6-3-04
:::

**Ambigüedad del enunciado.** «Los pares» puede empezar en 0 o en 2, y «los múltiplos de 3», en 0 o
en 3: 0 es par y es múltiplo de 3. El enunciado fija los positivos, como los `pares` del ejemplo
6-3-implicitos, que empiezan en 2. Con los naturales desde 0, el mismo `mapa-flujo` daría 0, 2, 4, …

**Otras soluciones.** Un **generador** lleva el elemento actual como argumento y promete el
siguiente, sin `mapa-flujo`: cada uno sale del anterior sumando o multiplicando.

::: solucion 6-3-04 generadores
:::

Y **a partir de sí mismos**, como `triples` en 6-3-03 o las potencias del ejemplo 6-3-implicitos: el
primer elemento, y después el mapa sobre el propio flujo. Aquí `mapa-flujo` recibe el flujo que se
está definiendo; funciona porque está dentro del `delay`, y cuando la promesa se cumple el nombre ya
tiene su valor.

::: solucion 6-3-04 a-partir-de-si-mismos
:::

Las tres dan los mismos valores. La primera calcula cada elemento desde su posición (las
potencias, con `expt`); las otras dos, desde el anterior, con una sola suma o un solo producto.

**Lo que Verificar no ve.** Las pruebas comparan los primeros elementos y algunos lejanos: no ven si
los flujos se armaron con `mapa-flujo`, como pide la parte B.

**Referencias.** `naturales-desde` es la del ejemplo 6-3-flujos; las potencias de 2 sumando el flujo
consigo mismo están en 6-3-implicitos. El ejercicio 1-8-17 daba la lista de las potencias menores
que un límite, que el procedimiento tenía que recibir; aquí el límite lo pone quien pide los
elementos, por ejemplo con `primeros-mientras` del ejemplo 6-3-criba.

## Ejercicio 6-3-05 — Desazucarar los flujos {#ejercicio-6-3-05}

**Cómo se traduce.** Quitar el «azúcar» de una forma es escribirla con las formas que abrevia.
`(cons-stream a b)` abrevia `(cons a (delay b))`: el `delay` va alrededor del **segundo** argumento,
y solo de él. Se busca en cada traducción dónde quedó el `delay`:

| | Qué demora | Valor de la llamada |
|---|---|---|
| A | el par entero | una promesa |
| B | la llamada recursiva | un par con la cabeza calculada y la cola prometida |
| C | nada | ninguno: la llamada no termina con un flujo infinito |

::: solucion 6-3-05
:::

**Por qué `cons-stream` es una forma especial.** Un procedimiento recibe sus argumentos ya
calculados. Si `cons-stream` fuera uno, calcularía `(stream-map f (stream-cdr s))` antes de armar el
par, y eso es la traducción C, que no termina. Es el mismo problema del `nuevo-si` del ejercicio
6-1-02: un `if` escrito como procedimiento calcula las dos ramas. R5RS no tiene `cons-stream`, y la
Parte I no escribe macros, así que el curso escribe el `delay` a mano en cada cola.

**Por qué no hay caso base.** El caso base de una recursión sobre listas existe porque toda lista
termina en `'()`, y ahí la recursión tiene que parar. Un flujo de esta sección no termina: después
de cada par hay otro. Y la recursión de `mapa-flujo` no necesita parar, porque no avanza sola: cada
llamada arma un par y deja la siguiente llamada prometida. La pregunta «¿termina?» se mueve de la
función a quien pide los elementos: `(primeros 5 (mapa-flujo f s))` hace seis llamadas, una por par (`primeros` arma uno de más), y
pedir todos los elementos no termina con caso base ni sin él.

**Referencias.** MacLennan pide quitar el azúcar de su `map` sobre flujos (su ecuación 7.18) y
explicar por qué no tiene caso base. Los flujos que sí terminan, en `'()`, y su mapa con ese caso,
están en el ejemplo 6-3-primera-solucion.

## Ejercicio 6-3-06 — Map, escalar y combinar {#ejercicio-6-3-06}

**Ejemplos primero.** Con los naturales $0, 1, 2, \ldots$ y los unos:

| Llamada | Primeros elementos |
|---|---|
| `(escalar-flujo 3 naturales)` | 0, 3, 6, 9, … |
| `(combinar-flujos * naturales naturales)` | 0, 1, 4, 9, … |
| `(combinar-flujos list naturales unos)` | `(0 1)`, `(1 1)`, `(2 1)`, … |
| `(emparejar-flujos naturales unos)` | `(0 . 1)`, `(1 . 1)`, `(2 . 1)`, … |
| `(mapa-flujos + unos naturales naturales)` | 1, 3, 5, 7, … |

**A. Escalar es un mapa.** Cada elemento de `(escalar-flujo k s)` depende de un solo elemento de
`s`, el de su misma posición: es `mapa-flujo` con la función que multiplica por $k$. No hace falta
escribir otra recursión.

**A. Combinar recorre dos flujos a la vez.** La ecuación de `combinar-flujos` dice qué hay en la
cabeza y qué en la cola:

- la cabeza es `f` aplicada a las dos cabezas;
- la cola es combinar, con la misma `f`, las dos colas.

Es `sumar-flujos` del ejemplo 6-3-implicitos con `f` en lugar de `+`. Como en todo flujo, la cola va
dentro de un `delay`, y no hay caso base. Una vez escrita, `sumar-flujos` es `combinar-flujos` con
`+`, y `emparejar-flujos`, con `cons`: el ejemplo 6-3-turnos la escribía con su propia recursión, y
ahora es una línea. `combinar-flujos` es al flujo lo que `map` con dos listas es a las listas.

**B. Cualquier cantidad de flujos.** Con una lista de flujos, `flujos`, las cabezas son
`(map cabeza flujos)` y las colas, `(map cola flujos)`: `map` de siempre, sobre la lista (finita)
de flujos. `f` se aplica a la lista de cabezas con `apply`, y la llamada recursiva también va con
`apply`, porque `mapa-flujos` recibe los flujos sueltos, no en una lista, igual que `suma-de` en la
sección 5.1.

::: solucion 6-3-06
:::

**Dónde va el `(map cola flujos)`.** Tiene que quedar dentro del `delay`. Fuera, calcularía las colas
de todos los flujos al armar cada par, un par de más en cada uno: el flujo seguiría siendo correcto,
pero Verificar lo nota con un flujo cuya cola da error.

```scheme sin-ejecutar
(define (mapa-flujos f . flujos)
  (let ((colas (map cola flujos)))          ; fuerza las colas antes de tiempo
    (cons (apply f (map cabeza flujos))
          (delay (apply mapa-flujos f colas)))))
```

**Otras soluciones.** Sin `mapa-flujo`, `escalar-flujo` repite la forma de `combinar-flujos` con un
solo flujo. Y en `mapa-flujos`, un `let` con nombre recibe la lista de flujos y evita el `apply` de
la llamada recursiva:

::: solucion 6-3-06 recursivas
:::

Al revés, se puede escribir primero la más general, `mapa-flujos`, y obtener todas las demás como
casos suyos: escalar es el mapa sobre un flujo; combinar, sobre dos:

::: solucion 6-3-06 desde-mapa-flujos
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `sumar-flujos` y
`emparejar-flujos` se escribieron con `combinar-flujos`, como pide el enunciado.

**Referencias.** `escalar-flujo` y `combinar-flujos` son el `scale-stream` y el `add-streams`
generalizado de SICP (sección 3.5.2); `mapa-flujos` es su ejercicio 3.50, que 61A pide en una tarea.
MacLennan arma sus pares con un mapa sobre la traspuesta de dos flujos (ejercicio 7.30); la
traspuesta de un flujo de flujos es el ejercicio 6-3-12. Los ejercicios 6-3-14, 6-3-20 y 6-3-29
reusan `combinar-flujos` o `escalar-flujo`.

## Ejercicio 6-3-07 — Filtrar un flujo {#ejercicio-6-3-07}

**Ejemplos primero.**

| Llamada | Primeros elementos |
|---|---|
| `(filtrar-flujo odd? (naturales-desde 0))` | 1, 3, 5, 7, … |
| `(filtrar-flujo (lambda (n) (> n 10)) (naturales-desde 0))` | 11, 12, 13, … |
| `(filtrar-flujo even? (cons 3 (delay (cons 8 …))))` | 8, … |

**Los casos.** Se mira la cabeza de `s`:

- si cumple `p`, es la cabeza del resultado, y el resto es el filtro de la cola, prometido;
- si no cumple, el resultado es el filtro de la cola, sin más.

**Por qué el segundo caso no lleva `delay`.** En el primer caso hay un par que armar, y su cola se
promete. En el segundo, no hay ningún elemento para poner en la cabeza: hay que seguir buscando
ahora, hasta encontrar uno que cumpla. Si se escribiera `(delay (filtrar-flujo p (cola s)))` en ese
caso, el resultado sería una promesa, no un par, y `cabeza` daría error con ella.

**La tabla.** El filtro fuerza colas en dos lugares: al armar la cola de un par que pide alguien, y
al saltar los elementos que no cumplen. La fila `(primeros 1 (sin-multiplos 2 datos))`, paso a paso:

1. `(sin-multiplos 2 datos)`: 4 es par y se salta; se fuerza la cola, y 9 queda. El resultado es el
   par de 9 con la promesa `(sin-multiplos 2 …)` de la cola de 9.
2. `primeros 1` pone 9 en la lista y pide la cola del resultado, para llamarse con 0.
3. Forzar esa promesa calcula `(sin-multiplos 2 (cola …))`: la cola de 9 es el par de 6.
4. 6 es par y se salta: se fuerza su cola, que arma el par de `(/ 1 0)`, y la división da error.

::: solucion 6-3-07
:::

**Los filtros del texto, con `filtrar-flujo`.** Cada uno es `filtrar-flujo` con su pregunta:

```scheme sin-ejecutar
(define (sin-multiplos p s)
  (filtrar-flujo (lambda (n) (not (= 0 (remainder n p)))) s))

(define (de-fin-de-semana s)
  (filtrar-flujo (lambda (turno) (memq (car turno) '(sabado domingo))) s))
```

`memq` devuelve una lista o `#f`, y para `if` una lista es verdadera: sirve como predicado. Es la
abstracción de la sección 5.2: dos procedimientos con la misma forma, que se diferencian en una
expresión, se vuelven uno solo que recibe esa diferencia como función. `filtrar-flujo` es a los
flujos lo que `filtrar` de la sección 5.4 es a las listas, sin el caso de la lista vacía.

**Cuando ningún elemento cumple.** El enunciado supone que infinitos elementos cumplen `p`. Si
ninguno cumple, el segundo caso se repite sin fin: con los `pares` del ejemplo 6-3-implicitos,
`(filtrar-flujo odd? pares)` busca un impar entre los pares, y la llamada no termina:
`(filtrar-flujo odd? pares)` $\Rightarrow \bot$. Si cumplen
solo algunos, por ejemplo los menores que 10, el filtro da esos y se queda buscando el siguiente:
`(primeros 3 …)` puede terminar, y `(primeros 20 …)` no. Ningún caso base lo arregla, porque nadie
puede saber, mirando una parte de un flujo infinito, que en el resto no hay ninguno.

**Lo que muestra.** Filtrar no construye el flujo entero, ni el filtrado ni el original: cada pedido
de un elemento avanza en `datos` hasta el siguiente que cumple, y nada más. Por eso la última fila
encuentra el segundo impar desde un millón y uno mirando tres números. SICP lo muestra pidiendo el
segundo primo de un intervalo enorme: con listas, armar el intervalo y filtrarlo cuesta todo el
intervalo; con flujos, unos pocos números.

**Otras soluciones.** En dos pasos: primero un ayudante busca el flujo que empieza en el primer
elemento que cumple, y después se arma el par. Separa la búsqueda, que es la de `primero-en-flujo`
del ★ 6-3-01, de la construcción:

::: solucion 6-3-07 desde-el-que-cumple
:::

**Lo que Verificar no ve.** Verificar no puede probar el caso en que ningún elemento cumple, porque
no termina.

**Referencias.** MacLennan pide su `fil` para flujos (ejercicio 7.71); la traza es la del segundo
primo de SICP (sección 3.5.1), que las clases del MIT recorren paso a paso.

## Ejercicio 6-3-08 — Un tramo de un flujo {#ejercicio-6-3-08}

**Ejemplos primero.** Con los naturales desde 10, que en la posición $k$ tienen $10 + k$:

| Llamada | Valor |
|---|---|
| `(tramo-de-flujo (naturales-desde 10) 2 5)` | `(12 13 14)` |
| `(tramo-de-flujo (naturales-desde 10) 0 3)` | `(10 11 12)` |
| `(tramo-de-flujo (naturales-desde 10) 4 4)` | `()` |
| `(tramo-de-flujo (naturales-desde 10) 1 2)` | `(11)` |

**Los casos.** La segunda fila es `(primeros 3 …)`: cuando `desde` es 0, el tramo son los primeros
`hasta` elementos. Cuando `desde` es mayor, el elemento de la posición `desde` de `s` es el de la
posición `desde` − 1 de su cola, y lo mismo pasa con `hasta`: el tramo de `s` es el tramo de la cola
con las dos posiciones corridas en uno. Cada llamada baja `desde`, y cuando llega a 0, `primeros`
hace el resto:

| `s` empieza en | `desde` | `hasta` |
|---|---|---|
| 10 | 2 | 5 |
| 11 | 1 | 4 |
| 12 | 0 | 3 → `(primeros 3 …)` = `(12 13 14)` |

::: solucion 6-3-08
:::

**Ambigüedades del enunciado.** La posición `hasta` no entra: así `hasta` − `desde` es el largo del
tramo, y `desde` = `hasta` da el tramo vacío. El problema 18 de L-99 cuenta desde 1 e incluye las
dos puntas; el enunciado fija otra convención, la de las posiciones de `elemento`. Si `desde` fuera mayor que `hasta`, la solución llamaría a `primeros` con un número
negativo, que nunca llega a 0, y no terminaría: el enunciado lo excluye. Una guarda
`(if (>= desde hasta) '() …)` lo resolvería, devolviendo la lista vacía.

**Qué pares se arman.** Para llegar a la posición `desde`, cualquier solución tiene que pasar por
todos los pares anteriores, y armarlos: los elementos de antes del tramo se calculan aunque no se
devuelvan. Después del tramo, la solución arma un par más, el de la posición `hasta`, porque
`primeros` pide la cola del último antes de llamarse con 0 (ver el ejemplo 6-3-flujos). Verificar
pone el error un par más allá, donde ninguna solución llega.

**Otras soluciones.** Con `elemento` sobre cada posición, y `map`: es directa, pero cada elemento
recorre el flujo desde el principio, y el tramo de 200 a 203 hace tres recorridos de unos 200
pasos en lugar de uno. Como los pares ya armados guardan su valor, el costo es de recorrer, no de
volver a calcular.

::: solucion 6-3-08 con-elemento
:::

Y con su propia recursión, que se detiene en el último elemento sin pedir su cola, y no arma el par
de la posición `hasta`:

::: solucion 6-3-08 sin-par-de-mas
:::

**Lo que Verificar no ve.** Ninguna prueba distingue la solución que arma el par `hasta` de la que
no: las tres pasan las mismas pruebas.

**Referencias.** El ejercicio 3-3-14 escribe `tramo` para listas, con la convención del problema 18
de L-99 (desde 1, las dos puntas incluidas); por eso este se llama `tramo-de-flujo`. Sobre un flujo,
un tramo es lo único que se puede pedir, porque el flujo entero no tiene fin.

## Ejercicio 6-3-09 — Collatz como flujo {#ejercicio-6-3-09}

**Ejemplos primero.** Desde 6, aplicando la regla a mano:

| Posición | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `(flujo-de-collatz 6)` | 6 | 3 | 10 | 5 | 16 | 8 | 4 | 2 | 1 | 4 | 2 |

El primer 1 está en la posición 8: la sucesión hasta él tiene 9 números, y `(largo-de-collatz 6)`
es 9. Desde 1, el primer 1 está en la posición 0, y el largo es 1.

**A. El flujo.** Es un generador como `naturales-desde`, con otra regla para el siguiente: $n$, y la
promesa del flujo desde el paso de $n$. No hay caso para 1: la regla se sigue aplicando, y da 4. La
función `collatz` del ejercicio 6-1-08 se detenía en 1, y por eso la pregunta era si llega; el flujo
no se detiene nunca, y cada llamada termina, porque solo arma un par.

**B. El largo.** Es una búsqueda en el flujo que cuenta, como `dia-del-primer-domingo` del ejemplo
6-3-turnos: si la cabeza es 1, el largo es 1; si no, es uno más que el largo desde la cola.

::: solucion 6-3-09
:::

**Dónde quedó la pregunta abierta.** El flujo existe para todo $n$, y `(primeros k …)` termina para
todo $k$: la parte A no depende de lo que nadie sabe. La parte B sí: `largo-de-collatz` busca un 1, y
si alguna sucesión no llegara nunca a 1, la búsqueda no terminaría. Es lo que pasa con
`primero-en-flujo` del ★ 6-3-01 cuando ningún elemento cumple. Separar la sucesión, que siempre se
puede generar, de la pregunta sobre ella, que puede no terminar, es lo que permiten los flujos: el
generador no tiene que saber cuándo parar, y quien pregunta decide cuánto mirar. Como la conjetura
se comprobó para todos los números hasta más de $10^{20}$, con los de las pruebas no hay riesgo.

**Otras soluciones.** El flujo es la órbita de $n$ por la regla, y eso es `iterado` del ★ 6-3-01. Y
el largo es uno más que la cantidad de números antes del primer 1, que da `primeros-mientras` del
ejemplo 6-3-criba:

::: solucion 6-3-09 con-iterado-y-primeros-mientras
:::

**Lo que Verificar no ve.** Las pruebas no distinguen si el flujo se armó con su propia recursión o
con `iterado`, ni si `largo-de-collatz` usa el flujo: una recursión directa sobre los números, como
la de `collatz`, daría los mismos largos.

**Referencias.** El ejercicio 6-1-08 pregunta si `collatz` termina con todo dato; el ejercicio
5-8-07 da la lista de los primeros términos con `iterados`, que necesita saber cuántos. Un
laboratorio de 61A pide este flujo y su largo hasta el primer 1.

## Ejercicio 6-3-10 — La lista de Lucas {#ejercicio-6-3-10}

**Ejemplos primero.** Los elementos, y la cola corrida una posición debajo:

| Posición | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| `lucas` | 2 | 1 | 3 | 4 | 7 | 11 | 18 |
| `(cola lucas)` | 1 | 3 | 4 | 7 | 11 | 18 | 29 |
| suma | 3 | 4 | 7 | 11 | 18 | 29 | 47 |

La fila de la suma es `lucas` desde la posición 2. Esa es la ecuación que cumple el flujo: `lucas`
es 2, 1, y después `(sumar-flujos lucas (cola lucas))`.

**La definición.** Es la de `fibonacci` del ★ 6-3-02 con otros dos primeros elementos: la técnica
no depende de los números con que empieza. Lo que la hace posible es el `delay`: sin promesas, la
definición pediría el valor de `lucas` para calcularlo.

```scheme sin-ejecutar
(define lucas
  (cons 2 (cons 1 (sumar-flujos lucas (cola lucas)))))   ; error: lucas no está definida
```

`define` calcula el lado derecho antes de darle el nombre, y `cons` calcula sus argumentos: la suma
pide `lucas` cuando todavía no existe. Es el `unos-sin-promesa` del ejemplo 6-3-flujos. Con las
colas demoradas, la suma se calcula solo cuando alguien pide el elemento 2, y para entonces
`lucas` ya es un par.

::: solucion 6-3-10
:::

**Otras soluciones.** Como generador, con los dos últimos elementos como argumentos, igual que en la
alternativa del ★ 6-3-02:

::: solucion 6-3-10 generador
:::

Y a partir de `fibonacci`: desde la posición 1, cada número de Lucas es la suma de los dos números
de Fibonacci vecinos de su posición, $L_k = F_{k-1} + F_{k+1}$. En el flujo, eso es sumar
`fibonacci` con la cola de su cola, que es el mismo flujo corrido dos lugares:

::: solucion 6-3-10 desde-fibonacci
:::

**Lo que Verificar no ve.** Verificar compara valores: no ve si `lucas` está definida a partir de sí
misma, como pide el enunciado, o con un generador. Tampoco ve que la versión a partir de sí misma
calcule cada elemento una sola vez, gracias a que las promesas guardan su valor (ejemplo
6-2-una-sola-vez).

**La misma idea en Haskell.** La fuente es un ejercicio de Haskell, donde las listas son perezosas y
la definición se escribe sin promesas:

```haskell
lucas :: [Integer]
lucas = 2 : 1 : zipWith (+) lucas (tail lucas)

-- take 7 lucas  ==  [2,1,3,4,7,11,18]
```

`zipWith (+)` es `sumar-flujos`, y `tail`, `cola`.

**Referencias.** `fibonacci` y los dobles factoriales del ★ 6-3-02 usan la misma técnica; la prueba
de que la posición 20 es el cuadrado de la 10 menos 2 usa una identidad de los números de Lucas,
$L_{2k} = L_k^2 - 2 \cdot (-1)^k$, con $k = 10$.

## Ejercicio 6-3-11 — Secuencias como funciones de la posición {#ejercicio-6-3-11}

**Ejemplos primero.** Las tres representaciones guardan cosas distintas y responden lo mismo:

| Posición | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| factoriales | 1 | 1 | 2 | 6 | 24 | 120 |
| potencias de 3 | 1 | 3 | 9 | 27 | 81 | 243 |
| cuadrados | 0 | 1 | 4 | 9 | 16 | 25 |
| impar que se suma para pasar a la siguiente | 1 | 3 | 5 | 7 | 9 | 11 |

**A: la función de la posición.** Una secuencia infinita representada como función no guarda
nada: es la regla que da el elemento $i$. Para los factoriales, esa regla es el factorial de la
sección 1.8, tal cual: `factoriales-como-funcion` es el factorial con otro nombre. Para las
potencias hace falta además $x$: `potencias-como-funcion` recibe $x$ y devuelve una función de $i$,
que se arma con `lambda`, como `resto-de-secuencia` en el ejemplo.

**B: el flujo a partir de sí mismo.** La ecuación de los cuadrados se lee en la tabla: el elemento
$k + 1$ es el elemento $k$ más el impar $k$, porque $(k+1)^2 = k^2 + (2k + 1)$. Es la ecuación de
los naturales del ejemplo 6-3-implicitos, con los impares en lugar de los unos:

$$c_0 = 0, \qquad c_{k+1} = c_k + (2k + 1)$$

En flujos: el primero es 0, y la cola es la suma, posición por posición, de los cuadrados con los
impares. Los impares salen de un `mapa-flujo` sobre los naturales. Las potencias son iguales, con
un producto: el primero es 1, y la cola es el mapa de «por $x$» sobre el mismo flujo. Como cada $x$
tiene su flujo, la definición está dentro de `flujo-de-potencias`, y el flujo necesita un nombre
para referirse a sí mismo: lo da `letrec`.

**La versión que falla.** Sin `letrec`, la primera idea es llamar a la función otra vez:

```scheme sin-ejecutar
(define (flujo-de-potencias x)
  (cons 1 (delay (mapa-flujo (lambda (p) (* x p)) (flujo-de-potencias x)))))
```

Da los mismos valores, pero cada cola arma un flujo **nuevo** desde el 1, y el elemento $k$ cuesta
del orden de $k^2$ multiplicaciones en lugar de $k$: el flujo ya no se comparte. Verificar no lo
ve, porque compara valores.

**C: un largo infinito.** El largo de una secuencia de 6-2-05 es un número, y R5RS no tiene un
número entero infinito: el enunciado lo escribe con el símbolo `infinito`. `secuencia-infinita`
arma el par con ese símbolo y la función recibida, y `potencias-de-3` es `secuencia-infinita` de
`(potencias-como-funcion 3)`.

::: solucion 6-3-11
:::

**Lo que deja de funcionar.** `largo-secuencia` y `elemento-secuencia` siguen sirviendo, y
`mapa-secuencia` también, porque copia el largo sin mirarlo. `secuencia-como-lista` no: empieza
calculando `(- (largo-secuencia s) 1)`, y restar 1 a un símbolo da error. No es un defecto de la
interfaz: una lista con todos los elementos de una secuencia infinita no existe. Cualquier
operación que necesite el largo como número tiene que preguntar antes si es `infinito`.

**Las tres, comparadas.** La función de la posición llega a un elemento lejano sin armar los pares
anteriores (`((potencias-como-funcion 3) 20)` no pasa por las potencias menores; el factorial, por su
recursión, sí calcula los anteriores), pero no recuerda nada: pedir dos veces
el mismo elemento hace el trabajo dos veces. El flujo recorre las posiciones anteriores, y a cambio
guarda lo que calculó, y cada elemento sale del anterior con una suma o un producto. La secuencia
de 6-2-05 es la función de la posición más un largo; con el largo infinito, tiene las mismas
ventajas y los mismos costos que la función.

**Otras soluciones.** Los factoriales con la fórmula de MacLennan, el producto de 1 a $i$, que
funciona también con $i = 0$ porque `(apply * '())` es 1; las potencias como producto de $i$
equis; y los dos flujos como generadores con argumentos, que llevan en cada llamada lo necesario
para el siguiente:

::: solucion 6-3-11 con-generadores
:::

**Lo que Verificar no ve.** Que los flujos de B estén definidos a partir de sí mismos, que los
cuadrados se obtengan sin multiplicar y que el flujo se comparta: los generadores dan los mismos
valores.

**Referencias.** La función de la posición es la del ejemplo 6-3-secuencias; los factoriales como
flujo, el ejemplo 6-3-factoriales; las secuencias de largo y función, el ejercicio 6-2-05.
*Concrete Abstractions* propone un largo infinito con un número de punto flotante, `(/ 1.0 0.0)`,
que no es de R5RS: aquí es un símbolo. *How to Design Programs* representa una sucesión de imágenes
como función de los naturales; aquí son números.

## Ejercicio 6-3-12 — Operaciones de listas, ahora infinitas {#ejercicio-6-3-12}

**Ejemplos primero.** Con `semaforo`, el flujo `verde`, `amarillo`, `rojo`, `verde`, … y la tabla
`((verde . pasar) (rojo . parar))`:

| Llamada | Valor |
|---|---|
| `(primeros 2 (distribuido-a-izquierda-flujo 'a semaforo))` | `((a verde) (a amarillo))` |
| `(primeros 4 (reemplazados-flujo 'alto 'rojo semaforo))` | `(verde amarillo alto verde)` |
| `(primeros 4 ((mapeo-de-tabla-flujo tabla 'cuidado) semaforo))` | `(pasar cuidado parar pasar)` |
| `((seleccion-de-flujo semaforo) '(2 0 3))` | `(rojo verde verde)` |
| `(primeros 4 (reemplazado-en-flujo semaforo 1 'apagado))` | `(verde apagado rojo verde)` |

**A y B: cambiar `map` por `mapa-flujo`.** Las versiones de la sección 5.2 son un `map` con una
`lambda` que dice qué hacer con cada elemento. La `lambda` no sabe si el elemento vino de una lista
o de un flujo: basta cambiar `map` por `mapa-flujo`, que es lo que pide MacLennan. En
`mapeo-de-tabla-flujo`, lo infinito son las claves, y la tabla sigue siendo una lista finita, que
`valor-de` recorre como siempre. En `seleccion-de-flujo` es al revés: lo infinito es el flujo, y la
lista de posiciones es finita, así que el resultado es una lista y el que recorre es `map`;
`elemento` hace de `list-ref`.

**C: la recursión de `reemplazado-en`, sin caso base.** Para listas había dos casos: la posición
es 0, y el resultado es `x` delante del resto; o no, y el resultado es el primero delante del resto
reemplazado en la posición anterior. Con flujos son los mismos dos casos, cada resto detrás de un
`delay`. No hace falta el caso de la lista vacía: un flujo no se acaba.

**D: las columnas.** La primera columna es el flujo de las cabezas de las filas: `(mapa-flujo
cabeza filas)`. Lo que queda, sacando esa columna, es la tabla de las colas de las filas,
`(mapa-flujo cola filas)`, y sus columnas son las que siguen:

```scheme sin-ejecutar
(cons (mapa-flujo cabeza filas)
      (delay (traspuesta-de-flujos (mapa-flujo cola filas))))
```

Es la `traspuesta` de las matrices del ejercicio 3-5-24, con `primeros-de-cada-una` y
`restos-de-cada-una` hechas con `mapa-flujo`, y sin el caso de la matriz vacía.

::: solucion 6-3-12
:::

**Una versión que fuerza de más.** En C, la primera idea para el caso de la posición 0 es
`(cons x (cola s))`: da los mismos valores, pero fuerza la cola de `s` al armar el par, y si
calcular ese elemento da error, el reemplazo da error aunque nadie lo pida. Por eso la cola va
dentro de un `delay`. Lo que no se puede evitar es calcular el elemento reemplazado: la cabeza de
un par se calcula cuando se lo arma, y para llegar a la posición $k$ se arma el par $k$ de `s`.

**Ambigüedades.** MacLennan cuenta las posiciones desde 1; aquí van desde 0, como `elemento` y
`reemplazado-en`. Una posición que se repite en la lista de `seleccion-de-flujo` da el elemento
repetido. MacLennan pregunta si hace falta que `overl` trabaje solo con secuencias infinitas: no,
porque con una secuencia como función de la posición, del ejemplo 6-3-secuencias, el reemplazo es
`(lambda (n) (if (= n k) x (s n)))`, y sirve para cualquier función de los naturales.

**Otras soluciones.** C sin recursión propia: cada elemento se empareja con su posición, con
`emparejar-flujos` del ejemplo 6-3-turnos, y un `mapa-flujo` elige `x` en la posición `k` y el
elemento en las demás. D con una columna armada de una vez: la columna $j$ es el mapa de `(lambda
(fila) (elemento fila j))` sobre las filas. Esta versión recorre cada fila desde el principio para
cada columna, y la de la solución comparte los recorridos:

::: solucion 6-3-12 con-posiciones
:::

**Lo que Verificar no ve.** Que A y B no tengan recursión propia, y que C no fuerce la cola antes
de tiempo cuando el elemento siguiente no da error. Verificar sí prueba que el reemplazo en la
posición 0 no mira la cola.

**Referencias.** Las versiones para listas son `distribuido-a-izquierda` (5-2-05), `reemplazados`
(3-5-05), `mapeo-de-tabla` y `seleccion-de` (5-2-20), `reemplazado-en` (3-2-12) y `traspuesta`
(3-5-24). El ejercicio 5-2-20 anunciaba esta vuelta a `mapeo-de-tabla` y `seleccion-de` con listas
infinitas.

## Ejercicio 6-3-13 — Sumas parciales {#ejercicio-6-3-13}

**Cómo se predice.** Un flujo definido a partir de sí mismo se lee como una ecuación entre sus
elementos: en `(cons a (delay (sumar-flujos f g)))`, el elemento 0 es `a`, y el elemento $k+1$ es
el elemento $k$ de `f` más el elemento $k$ de `g`. Si `f` es el mismo flujo, el elemento $k+1$
sale del $k$, que ya se conoce, y los elementos se calculan uno tras otro, de izquierda a derecha.

::: solucion 6-3-13
:::

**Ejemplos primero.** Con los naturales desde 1 y con los inversos de las potencias de 2:

| $k$ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| $s_k$ | 1 | 2 | 3 | 4 | 5 |
| sumas parciales | 1 | 3 | 6 | 10 | 15 |
| $s_k$ | 1/2 | 1/4 | 1/8 | 1/16 | 1/32 |
| sumas parciales | 1/2 | 3/4 | 7/8 | 15/16 | 31/32 |
| acumulados del producto desde 1, sobre $1, 2, 3, \ldots$ | 1 | 1 | 2 | 6 | 24 |

**A: la ecuación.** La suma parcial $k+1$ es la suma parcial $k$ más el elemento $k+1$ de $s$:

$$p_0 = s_0, \qquad p_{k+1} = p_k + s_{k+1}$$

Es la ecuación de `escalera` en la tabla, con la cola de $s$ en lugar de los naturales desde 1. En
flujos: las sumas son $s_0$, y después la suma, posición por posición, de las sumas con la cola de
$s$. Como `s` es un argumento, cada llamada tiene su propio flujo de sumas, y `letrec` le da un
nombre para que su cola pueda referirse a él.

**La versión que falla.** Sin `letrec`, la cola llama otra vez a la función:

```scheme sin-ejecutar
(define (sumas-parciales s)
  (cons (cabeza s)
        (delay (sumar-flujos (sumas-parciales s) (cola s)))))
```

Da los valores correctos, pero cada cola arma un flujo de sumas **nuevo**, desde el principio: el
elemento $k$ hace del orden de $k^2$ sumas en lugar de $k$. Verificar no lo ve, porque compara
valores; con un elemento lejano se nota en el tiempo.

**B: el acumulado como argumento.** Los acumulados no se leen del propio flujo: se lleva lo
acumulado hasta ahora, `inicial`, que es el primero, y el resto son los acumulados que empiezan en
`(f inicial s0)`, sobre la cola de $s$. Es la recursión de `plegar-izquierda` de la sección 5.6,
que en lugar de devolver solo el último valor deja cada uno en un par. Y no tiene caso base:
`plegar-izquierda` devolvía lo acumulado al llegar a la lista vacía, y un flujo no llega nunca.

**Otras soluciones.** Los acumulados de la suma desde 0 son $0, s_0, s_0 + s_1, \ldots$: las sumas
parciales con un 0 delante. Así, A es la cola de B:

::: solucion 6-3-13 con-acumulados
:::

Y los dos como generadores, que llevan lo sumado o lo acumulado como argumento, como `suma-desde`
de la sección 3.7:

::: solucion 6-3-13 con-generador
:::

**Cuánto se calcula.** Las tres versiones calculan la suma $k$ sin mirar el elemento $k+2$ de $s$.
La prueba que lo muestra usa un flujo cuyo elemento 5 divide por cero, y pide la suma 3. La
versión `con-acumulados` arma un par de $s$ más que la principal, porque su par $k$ es el $k+1$ de
los acumulados; con el elemento 4 roto daría error. Cuántos pares de más arma cada versión es una
diferencia de proceso, no de valor.

**Las dos convenciones.** Las `sumas-parciales` del ejercicio 5-6-20, sobre listas, empiezan en 0
y tienen un elemento más que la lista; las de este ejercicio, como las de SICP, empiezan en $s_0$.
MacLennan, en su ejercicio 7.32, empieza en 0. Con un flujo, la diferencia es solo ese primer
elemento: `(acumulados-por-la-izquierda + 0 s)` da la versión que empieza en 0.

**Lo que Verificar no ve.** Que las sumas se definan a partir de sí mismas y se compartan: la
versión que falla y las otras soluciones dan los mismos valores.

**Referencias.** `acumulados-izquierda` del ejercicio 5-6-20 es la misma función sobre listas.
Los ejercicios 6-3-14, que deshace las sumas parciales con las diferencias, y 6-3-30, que suma
series de potencias, usan `sumas-parciales`.

## Ejercicio 6-3-14 — Diferencias {#ejercicio-6-3-14}

**Cómo se predice.** La suma parcial $k$ es la $k-1$ más el elemento $k$ de `numeros`. Restar dos
sumas parciales seguidas deja ese elemento, sin importar cuántos se sumaron antes: la diferencia
entre la suma 40 y la 39 es el elemento 40, que se lee en el ciclo sin sumar nada.

::: solucion 6-3-14
:::

**La identidad.** Con $p_k = s_0 + s_1 + \cdots + s_k$, la diferencia $k$ de las sumas parciales es

$$p_{k+1} - p_k = (s_0 + \cdots + s_k + s_{k+1}) - (s_0 + \cdots + s_k) = s_{k+1}$$

para todo $k$: las primeras diferencias de las sumas parciales son la **cola** del flujo, y se
pierde $s_0$, que no tiene una suma anterior con la cual restarse. En la notación de MacLennan,
cuyas sumas parciales empiezan en 0, la identidad es más limpia: $\Delta(\mathit{psum}\ S) = S$.
Restar deshace sumar, como en el cálculo la derivada deshace la integral.

La demostración no necesita inducción: cada diferencia se calcula sola con la definición de $p_k$.
Para la otra dirección, las sumas parciales de las diferencias, sí hace falta: la suma de
$s_1 - s_0,\ s_2 - s_1, \ldots,\ s_{k+1} - s_k$ se cancela de a pares (es una suma *telescópica*)
y da $s_{k+1} - s_0$; la prueba de que vale para todo $k$ es una inducción en $k$, como las del
capítulo 2.

**Ejemplos primero.** Con los cubos $0, 1, 8, 27, 64, 125$:

| Flujo | Primeros |
|---|---|
| cubos | 0, 1, 8, 27, 64, 125 |
| primeras diferencias | 1, 7, 19, 37, 61 |
| segundas diferencias | 6, 12, 18, 24 |
| terceras diferencias | 6, 6, 6 |

**A y B.** Restar dos flujos es combinarlos con `-`, como `sumar-flujos` los combina con `+`. Para
las primeras diferencias de un solo flujo, el elemento $k$ es $s_{k+1} - s_k$: el elemento $k$ de
la cola de $s$ menos el elemento $k$ de $s$. Son dos flujos, la cola y el flujo, y se restan:

```scheme sin-ejecutar
(define (restar-flujos a b)
  (combinar-flujos - a b))

(define (primeras-diferencias s)
  (restar-flujos (cola s) s))
```

**La versión que falla.** Al revés, `(restar-flujos s (cola s))` da las diferencias con el signo
cambiado: $-1, -7, -19, \ldots$ para los cubos. El orden de los argumentos importa porque la resta
no es conmutativa.

**Otras soluciones.** Las dos con la recursión escrita a mano, como `sumar-flujos`, y con la
fórmula de MacLennan, que empareja la cola con el flujo y resta cada par, con `emparejar-flujos`
del ejemplo 6-3-turnos y `mapa-flujo`:

::: solucion 6-3-14 con-recursion
:::

::: solucion 6-3-14 con-pares
:::

**Lo que Verificar no ve.** Que la solución use `combinar-flujos` y no tenga recursión propia: las
tres versiones dan lo mismo. Verificar sí prueba que la primera diferencia mira solo los dos primeros
elementos.

**Referencias.** Las diferencias de una lista de a dos son el ejercicio 5-6-31; las sumas
parciales, 6-3-13. Que las terceras diferencias de los cubos sean constantes es la base del
método de diferencias finitas, con el que la máquina de Babbage tabulaba polinomios sumando.

## Ejercicio 6-3-15 — Un flujo que se intercala consigo mismo {#ejercicio-6-3-15}

**Cómo se predice.** Un flujo que se usa a sí mismo se calcula de izquierda a derecha: cada
elemento nuevo depende de elementos que ya están escritos. Se escriben los primeros a mano, en una
fila, y se completa la fila mirando hacia atrás.

- Con `mapa-flujo`, el elemento $k+1$ es la función aplicada al elemento $k$.
- Con `intercalar-flujos a b`, las posiciones pares del intercalado son de `a` y las impares, de
  `b`. Si el intercalado va después de uno o dos elementos fijos, las posiciones se corren.
- Con `filtrar-flujo`, se recorre lo ya escrito y se toman los que cumplen.

Para `eco`, después del 0:

| Posición | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| de dónde sale | fijo | naturales | eco 0 | naturales | eco 1 | naturales | eco 2 | naturales | eco 3 | naturales |
| valor | 0 | 10 | 0 | 11 | 10 | 12 | 0 | 13 | 11 | 14 |

Las posiciones pares desde la 2 repiten el propio `eco` desde el principio, que se va leyendo a
medida que se escribe: el elemento de la posición 4 es el de la posición 1, que ya está.

::: solucion 6-3-15
:::

**Por qué alcanza con lo ya escrito.** Que un flujo pueda usarse a sí mismo depende de que cada
elemento pida solo elementos anteriores. En `eco`, la posición $2k+2$ pide la posición $k$, que es
anterior. En `bits`, el filtro de las `x` encuentra cada `x` nueva entre los elementos que ya se
escribieron, porque al menos la mitad de los elementos que se agregan son `x`. Si un elemento pidiera uno
posterior, o el mismo, la promesa que lo calcula tendría que cumplirse a sí misma: forzarla pide
forzarla otra vez, sin fin, y el valor es $\bot$, como en la versión que falla del ★ 6-3-02 (el sitio
lo corta; Racket sigue hasta que se lo detiene). Por eso la tabla no tiene filas así.

**Lo que se repite.** En `eco`, las posiciones 0, 2, 6, 14, 30, … valen 0: cada una es la $2k+2$ de
la anterior. Es un flujo **autosemejante**: borrando el primero y las posiciones impares, queda el
mismo flujo.

**Referencias.** Los finales de 61A preguntan por los primeros elementos de flujos parecidos: uno
que intercala los enteros con sí mismo, uno de símbolos con un filtro sobre sí mismo, y uno de
listas hecho con un `map` sobre sí mismo. Aquí los flujos son otros, con los nombres del curso.
`intercalar-flujos` es la del ejercicio 6-3-17, y `filtrar-flujo`, la del 6-3-07.

## Ejercicio 6-3-16 — Selectores que aceptan listas {#ejercicio-6-3-16}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(cola-de-flujo-o-lista '(1 2 3))` | `(2 3)` |
| `(cola-de-flujo-o-lista '(1))` | `()` |
| `(cabeza (cola-de-flujo-o-lista (naturales-desde 1)))` | `2` |
| `(primeros-de-flujo-o-lista 3 (cons 1 (delay (list 2 3))))` | `(1 2 3)` |
| `(primeros-de-flujo-o-lista 4 (cons 'a (naturales-desde 1)))` | `(a 1 2 3)` |

**Los casos.** El primero está en el `car`, sea lista o flujo: `cabeza-de-flujo-o-lista` es `car`.
Para el resto hay que mirar el `cdr`, y los casos salen de la forma de los datos:

- el `cdr` es un par: `s` es una lista de dos o más elementos, y el resto es el `cdr`;
- el `cdr` es la lista vacía: `s` es una lista de un elemento, y el resto es `'()`;
- el `cdr` es otra cosa: es la promesa de un flujo, y el resto es la promesa forzada.

**La versión que falla.** La primera idea es preguntar si `s` es una lista, con `list?`:

```scheme sin-ejecutar
(define (cola-de-flujo-o-lista s)
  (if (list? s)
      (cdr s)
      (force (cdr s))))
```

Funciona con las listas y con los flujos, pero no con las mezclas: `(cons 'a (naturales-desde 1))`
no es una lista, porque su último `cdr` no es `'()`, y la versión fuerza su `cdr`, que es un par.
`force` de algo que no es una promesa es un caso que R5RS no define: un intérprete puede devolver
el par y otro dar error. Además, `list?` recorre toda la lista para responder: con una lista larga,
cada `cola` costaría lo que su largo. Mirar solo el `cdr` responde en un paso.

**La solución.** La pregunta mira un solo `cdr`, y por eso funciona también con las mezclas: en cada
paso, `primeros-de-flujo-o-lista` vuelve a preguntar si lo que queda es una lista o un flujo.

::: solucion 6-3-16
:::

**Ambigüedades.** Una lista **cuyos elementos** son promesas, como `(list 1 (delay (/ 1 0)))`,
sigue siendo una lista: su `cdr` es un par, y no se fuerza nada. Lo que se reconoce es la promesa en
el `cdr`, no en el `car`. Y un flujo que termina en `'()`, como el de `6-3-primera-solucion`, tiene
una promesa en el `cdr` hasta el final: su cola forzada es `'()`, y la de la lista de un elemento
también. La lista vacía no tiene cola, ni como lista ni como flujo, y da error.

**Otras soluciones.** Con la pregunta en un predicado con nombre, `con-resto-de-lista?`, y los
primeros con un acumulador y `reverse`, como en la sección 3.7:

::: solucion 6-3-16 con-predicado
:::

**Lo que Verificar no ve.** Que la solución decida en un paso, mirando solo el `cdr`: Verificar
compara valores, no cuánto se recorre para obtenerlos.

**Referencias.** El parcial de 61A pide cambiar `stream-car` y `stream-cdr` para que acepten listas,
sin cambiar sus nombres; aquí se escriben con otros nombres, para no redefinir `cabeza` y `cola`. El
ejercicio 6-3-03 muestra lo que pasa con la `cola` común cuando la cola de un flujo es una lista.

## Ejercicio 6-3-17 — Todos los enteros {#ejercicio-6-3-17}

**Ejemplos primero.** Con los pares desde 0 y el ciclo `a`, `b`, `c`:

| Llamada | Valor |
|---|---|
| `(primeros 6 (intercalar-flujos pares letras))` | `(0 a 2 b 4 c)` |
| `(primeros 4 (intercalar-flujos letras pares))` | `(a 0 b 2)` |
| `(primeros 4 (intercalar-flujos pares pares))` | `(0 0 2 2)` |

**A: los flujos cambian de lugar.** El primero del intercalado es el primero de `a`. Lo que sigue
empieza con el primero de `b`, después el segundo de `a`: es el intercalado de `b` con el resto de
`a`, con los papeles cambiados. Esa observación da la recursión entera, sin caso base:

$$\mathit{intercalar}(a, b) = a_0,\ \mathit{intercalar}(b, \mathit{cola}(a))$$

**B: por qué hace falta intercalar.** La primera idea es juntar los naturales y los negativos,
como se juntan dos listas con `append`. Pero el primer flujo no se termina nunca: un «`append`» de
flujos daría $0, 1, 2, 3, \ldots$ y ningún negativo aparecería en ninguna posición. Intercalar
garantiza que cada elemento de cada flujo llega a alguna posición finita: el elemento $k$ de `a`
queda en la posición $2k$, y el de `b`, en la $2k + 1$. Para los enteros, después del 0 se
intercalan los positivos con sus opuestos:

| Posición | 0 | 1 | 2 | 3 | 4 | … | $2k - 1$ | $2k$ |
|---|---|---|---|---|---|---|---|---|
| Entero | 0 | 1 | −1 | 2 | −2 | … | $k$ | $-k$ |

::: solucion 6-3-17
:::

**Otras soluciones.** A puede armar dos pares por paso, el primero de cada flujo, y seguir con los
dos restos sin cambiarlos de lugar. Es un poco más perezosa: el par del primero de `b` se arma sin
forzar la cola de `a`. B puede ser un generador que calcula cada entero a partir del anterior:
después de un positivo $n$ viene $-n$, y después de 0 o de un negativo $n$, $-n + 1$:

::: solucion 6-3-17 de-a-dos
:::

**Lo que Verificar no ve.** Que `enteros` use `intercalar-flujos`: el generador da los mismos
valores. Verificar prueba que la suma de los primeros 41 es 0, porque cada positivo aparece junto a
su opuesto, y que $-37$ está en la posición 74.

**Referencias.** Intercalar es la manera de recorrer dos infinitos «a la vez», y es la idea que
permite contar los pares de naturales o los racionales: el ejercicio 6-3-31 recorre los pares
de naturales, y 6-3-15 intercala un flujo consigo mismo.

## Ejercicio 6-3-18 — Los dígitos de una fracción {#ejercicio-6-3-18}

**Ejemplos primero.** La división de la escuela, para $1/7$:

| Paso | Lo que queda | Por 10 | Dígito | Sobra |
|---|---|---|---|---|
| 1 | $1/7$ | $10/7$ | 1 | $3/7$ |
| 2 | $3/7$ | $30/7$ | 4 | $2/7$ |
| 3 | $2/7$ | $20/7$ | 2 | $6/7$ |
| 4 | $6/7$ | $60/7$ | 8 | $4/7$ |

**A: un dígito y una fracción propia.** Multiplicar $q$ por 10 corre la coma un lugar: la parte
entera de $10q$ es el primer dígito, y lo que sobra, $10q$ menos ese dígito, es otra fracción
propia, cuyos dígitos son los que siguen. Es la forma de un flujo: el dígito, y la promesa de los
dígitos de lo que sobra. `floor` de un racional exacto es un entero exacto, así que los dígitos son
enteros y lo que sobra sigue siendo exacto. Sin caso base: si la expansión termina, lo que sobra se
vuelve 0, y los dígitos de 0 son ceros.

**B: leer los dígitos.** Los primeros $n$ dígitos, leídos como un entero de $n$ cifras, se dividen
por $10^n$. El entero se arma de izquierda a derecha, como en la regla de Horner: cada dígito
multiplica por 10 lo leído y se suma.

::: solucion 6-3-18
:::

**La versión que falla.** Con un número inexacto, como `(/ 1. 7)`, los dígitos salen inexactos (`1.0`,
`4.0`, …) y, peor, equivocados desde el decimoséptimo: $1/7$ no tiene una escritura exacta en
binario, y cada paso multiplica por 10 el error del anterior. Los primeros 16 dígitos repiten
142857, y los siguientes ya no. El enunciado pide racionales exactos para que cada dígito sea el
verdadero, en cualquier posición.

**Ambigüedades.** Con $q = 1$ o mayor, el primer «dígito» sería 10 o más: el enunciado pide una
fracción propia. Una expansión que termina, como la de $1/8$, también tiene otra escritura con
nueves al final ($0{,}124999\ldots$); el algoritmo da siempre la que termina en ceros.

**Otras soluciones.** La división larga con enteros, como se hace en papel: el flujo de los restos,
y cada dígito, el cociente de 10 veces el resto por el denominador. Y B sin los dígitos: correr la
coma $n$ lugares, quedarse con la parte entera y volver a correrla.

::: solucion 6-3-18 division-larga
:::

**Lo que se repite.** Los restos de la división larga son menores que el denominador, así que en
algún momento uno se repite, y desde ahí se repite todo: por eso la expansión de un racional es
periódica. Para $1/97$ el período tiene 96 dígitos, el máximo posible; la prueba que pide el dígito
95 pide el último del primer período.

**Lo que Verificar no ve.** Que B use los dígitos de A: la alternativa con `floor` da lo mismo.

**Referencias.** La tarea de 61A pide los mismos dos procedimientos, con la fracción como lista de
numerador y denominador y la aproximación como lista de dígitos; aquí la fracción es un racional y
la aproximación, un número. `numerator` y `denominator` son de R5RS (sección 6.2.5 del informe).

## Ejercicio 6-3-19 — Tribonacci {#ejercicio-6-3-19}

**Ejemplos primero.** Los tres primeros están dados; desde el cuarto, cada uno se calcula sumando
los tres que tiene detrás:

| Posición $k$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| Elemento | 0 | 1 | 1 | 0 + 1 + 1 = 2 | 1 + 1 + 2 = 4 | 1 + 2 + 4 = 7 | 2 + 4 + 7 = 13 | 4 + 7 + 13 = 24 |

**La ecuación del flujo.** Se escriben debajo de `tribonacci` el mismo flujo corrido un lugar (su
cola) y corrido dos lugares (la cola de su cola):

| Posición | 0 | 1 | 2 | 3 | 4 | 5 | … |
|---|---|---|---|---|---|---|---|
| `tribonacci` | 0 | 1 | 1 | 2 | 4 | 7 | … |
| `(cola tribonacci)` | 1 | 1 | 2 | 4 | 7 | 13 | … |
| `(cola (cola tribonacci))` | 1 | 2 | 4 | 7 | 13 | 24 | … |
| la suma de las tres filas | 2 | 4 | 7 | 13 | 24 | 44 | … |

La suma de las tres filas es `tribonacci` a partir de la posición 3. Entonces `tribonacci` es 0, 1,
1, y después la suma de los tres flujos. `sumar-flujos` suma dos: con dos llamadas anidadas se suman
tres.

**La versión que falla.** Sin `delay`, los tres primeros pares se arman con `cons` común:

```scheme sin-ejecutar
(define tribonacci
  (cons 0 (cons 1 (cons 1 (sumar-flujos tribonacci
                                        (sumar-flujos (cola tribonacci)
                                                      (cola (cola tribonacci))))))))
```

`define` calcula el lado derecho antes de dar el nombre, y el lado derecho usa `tribonacci`: da
error, porque la variable todavía no está definida, como `unos-sin-promesa` en el ejemplo
6-3-flujos. Además, `(cdr tribonacci)` sería un par y no una promesa, y `cola` lo forzaría. Cada
resto tiene que ser una promesa: así, cuando alguien pide la cuarta posición, el nombre ya existe.

**La solución.** Cada `cons` lleva su resto demorado, y la suma de los tres flujos queda prometida
detrás del tercer par:

::: solucion 6-3-19
:::

Cuando se pide el elemento 3, se fuerza la promesa del tercer par: `sumar-flujos` suma las cabezas
de `tribonacci`, de su cola y de la cola de su cola, que son pares ya armados (0, 1 y 1). Cada par
nuevo se arma una sola vez, con dos sumas, porque los elementos anteriores ya están guardados en
pares cuyas promesas se cumplieron: `(elemento tribonacci 100)` hace unas doscientas sumas.

**Lo que Verificar no ve.** Verificar compara valores: no ve si el flujo está definido a partir de
sí mismo, ni si se comparten los pares. Una versión que llamara a un procedimiento
`(tribonacci-en k)` de tres llamadas recursivas daría los mismos números, pero recalcularía cada uno
muchas veces, como el Fibonacci sin memoria del ejercicio 6-2-04.

**Otras soluciones.** Un generador con argumentos: lleva los tres últimos elementos, y el que sigue
es su suma. No lee el flujo que arma, y cada par nuevo hace una suma de tres números:

::: solucion 6-3-19 con-generador
:::

Y en lugar de dos `sumar-flujos` anidados, una combinación de tres flujos a la vez:

::: solucion 6-3-19 sumar-tres-flujos
:::

`sumar-tres-flujos` es un caso de la `mapa-flujos` variádica del ejercicio 6-3-06:
`(mapa-flujos + a b c)` hace lo mismo.

**Referencias.** El curso C311 de Indiana pide este flujo con una macro que demora el segundo
argumento de `cons`; aquí la demora se escribe a mano, con `(cons a (delay resto))`. Fibonacci, con
la misma técnica y dos filas, es el ★ 6-3-02.

## Ejercicio 6-3-20 — Más listas infinitas con nombre {#ejercicio-6-3-20}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(primeros 3 (dialogo '(falta mucho) '(falta poco)))` | `((falta mucho) (falta poco) (falta mucho))` |
| `(primeros 3 (palabras-numeradas "fila"))` | `("fila 1" "fila 2" "fila 3")` |
| `(primeros 4 naturales-marcados)` | `((1 . no) (2 . no) (3 . si) (4 . no))` |
| `(primeros 4 (multiplos-de 7))` | `(7 14 21 28)` |
| `(minimo-comun-multiplo 4 6)` | `12` |

Ninguna de las cinco definiciones necesita recursión propia: cada una arma su flujo con las
herramientas del bloque, que ya tienen la promesa adentro.

**A. El diálogo.** Las dos frases forman una lista de dos elementos, y `ciclo` la repite sin fin.
Es el diálogo de un viaje largo: «¿falta mucho?», «falta poco», y otra vez.

**B. Las palabras numeradas.** Los números salen de `iterado`, que da 1, 2, 3, … a partir de 1 y
del siguiente de cada número. Cada número se convierte en su palabra con `mapa-flujo`: la función
que se aplica es `(lambda (n) (string-append palabra " " (number->string n)))`, que recuerda la
`palabra` del llamado.

**C. Los múltiplos de 3, marcados sin dividir.** Entre los naturales desde 1, cada tercero es
múltiplo de 3: las marcas son `no`, `no`, `si`, repetidas al mismo paso que los naturales. Se
emparejan los dos flujos, posición por posición:

| Naturales | 1 | 2 | 3 | 4 | 5 | 6 | 7 | … |
|---|---|---|---|---|---|---|---|---|
| `(ciclo '(no no si))` | `no` | `no` | `si` | `no` | `no` | `si` | `no` | … |

Nadie divide: que la marca coincida con el resto de dividir por 3 es una propiedad de los dos
flujos, que una de las pruebas comprueba para los primeros cuarenta.

**D. El mínimo común múltiplo.** Cada múltiplo de $k$ es el anterior más $k$, y el primero es $k$:
`(iterado (lambda (m) (+ m k)) k)`. El mínimo común múltiplo de $a$ y $b$ es el primero de los
múltiplos de $a$ que $b$ divide. Como el flujo es infinito y el producto $a \cdot b$ siempre es
múltiplo de los dos, la búsqueda termina.

::: solucion 6-3-20
:::

**Lo que Verificar no ve.** Verificar compara valores: no ve si `naturales-marcados` divide o usa
un ciclo, ni si el diálogo comparte sus pares. Tampoco ve que `minimo-comun-multiplo` recorra un
flujo: `(lcm a b)`, la primitiva de R5RS, da lo mismo.

**Otras soluciones.** Cada parte tiene otra manera, todas juntas en esta alternativa:

::: solucion 6-3-20 con-combinar-flujos
:::

- El diálogo, como un flujo que se contiene a sí mismo: dos pares, y la cola del segundo promete el
  primero. Hecho con `ciclo`, el flujo arma pares nuevos en cada vuelta, aunque los valores se
  repitan; hecho así, después de forzar dos colas se vuelve al mismo par, como en `unos`: es
  cíclico en la memoria. Los valores son los mismos, y Verificar no puede distinguirlos.
- Las palabras, combinando dos flujos: la palabra repetida sin fin, `(ciclo (list palabra))`, y
  los naturales. Es la versión de Haskell con `zipWith` y `repeat`.
- Las marcas, con `combinar-flujos` y `cons`: `emparejar-flujos` es ese caso de `combinar-flujos`,
  como se ve en el ejercicio 6-3-06.
- El mínimo común múltiplo, buscando entre los múltiplos del mayor de los dos, que llegan antes:
  para 5 y 35, el primer múltiplo de 35 ya sirve, y entre los de 5 hay que llegar al séptimo.

**Referencias.** La guía de evaluación diferida de Paradigmas de Programación de la UTN, en
Mumuki, pide estas listas en Haskell, con `iterate`,
`cycle`, `repeat` y `zipWith`; aquí cada una tiene su par en Scheme: `iterado`, `ciclo`,
`(ciclo (list x))` y `combinar-flujos`. Las otras tres partes de esa guía están en el ★ 6-3-01. El
mínimo común múltiplo con `gcd` es el ejercicio 1-5-29.

## Ejercicio 6-3-21 — Integrar y derivar series {#ejercicio-6-3-21}

**Ejemplos primero.** Término a término, la integral de $a_k x^k$ es $\frac{a_k}{k+1} x^{k+1}$, y
la derivada, $k \, a_k x^{k-1}$. Con la serie $1 + 2x + 3x^2 + 4x^3 + \cdots$:

| Posición $k$ | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Serie: $a_k$ | 1 | 2 | 3 | 4 |
| Integral sin constante: $a_k/(k+1)$, coeficiente de $x^{k+1}$ | 1/1 = 1 | 2/2 = 1 | 3/3 = 1 | 4/4 = 1 |
| Derivada: $(k+1) \, a_{k+1}$, coeficiente de $x^k$ | 1 · 2 = 2 | 2 · 3 = 6 | 3 · 4 = 12 | 4 · 5 = 20 |

La integral es $x + x^2 + x^3 + \cdots$: sin término constante, su flujo empieza en el coeficiente
de $x$, y por eso el elemento $k$ es el coeficiente de $x^{k+1}$. La derivada pierde $a_0$, que es
una constante: su flujo empieza en $a_1$.

**Los casos.** Ninguno: un flujo no termina, y cada operación arma un par y promete el resto. Lo
que cambia de un par al siguiente es el número por el que se divide o se multiplica, que crece de a
uno. Ese número no está en el flujo: se lleva como argumento de un generador.

**La versión que falla.** La primera idea es recorrer la serie con `mapa-flujo`, dividiendo cada
coeficiente:

```scheme sin-ejecutar
(define (integral-de-serie s)
  (mapa-flujo (lambda (a) (/ a ...)) s))
```

`mapa-flujo` aplica la misma función a cada elemento, y la función solo ve el coeficiente, no su
posición: no hay qué poner en el hueco. El divisor tiene que viajar junto con la serie, en un
argumento que empieza en 1.

**La solución.** Un generador con dos argumentos: lo que falta de la serie y el divisor. La
derivada es el mismo generador, que arranca en la cola de la serie y multiplica:

::: solucion 6-3-21
:::

Racionales exactos: `(/ 1 3)` es `1/3`, no un decimal, y las pruebas comparan con `equal?`.
`integral-de-serie` no fuerza nada al armar su primer par: la integral de `(cons 6 (delay (/ 1 0)))`
tiene cabeza 6. `derivada-de-serie` fuerza una sola cola, porque su primer coeficiente sale de
$a_1$.

**Integrar y derivar se deshacen.** Si se antepone una constante cualquiera $c$ a la integral, la
derivada devuelve la serie: la derivada de $c + a_0 x + \frac{a_1}{2} x^2 + \cdots$ es
$a_0 + a_1 x + \cdots$ Al revés, la integral de la derivada da la serie sin $a_0$, que la derivada
perdió. Dos de las pruebas comprueban esas dos leyes.

**Otras soluciones.** Las dos operaciones combinan la serie con los naturales desde 1, posición por
posición, con `combinar-flujos` del ejercicio 6-3-06: dividiendo en la integral, y multiplicando con
la cola en la derivada.

::: solucion 6-3-21 con-combinar-flujos
:::

**Lo que Verificar no ve.** Que los coeficientes sean exactos lo ve: un decimal como `0.5` no es
`equal?` a `1/2`. No ve, en cambio, si la solución fuerza la cola antes de tiempo en algún lugar
que las pruebas no miran.

**Referencias.** Es el problema de las series de potencias de los trabajos de 6.001 del MIT, tomado
del ejercicio 3.59 de SICP, y el de la derivada, que SICP no tiene. El ejercicio 6-3-30 usa
`integral-de-serie` para definir la exponencial, el seno y el coseno a partir de sí mismos, con la
ecuación $e^x = 1 + \int e^x$.

## Ejercicio 6-3-22 — Corregir el resto de una secuencia {#ejercicio-6-3-22}

**La tabla primero.** Una secuencia es una función, y una función de Scheme acepta cualquier
número: nada en `cuadrados` dice que la secuencia empieza en la posición 0. `resto-de-secuencia`
suma 1 a la posición sin mirarla, de modo que su resto, en la posición $-1$, devuelve el elemento 0
de la secuencia original, que el resto tenía que haber dejado afuera.

**Ejemplos primero.** Con `cuadrados`, el resto protegido es la secuencia 1, 4, 9, 16, … y no
tiene nada antes de la posición 0:

| Llamada | Valor |
|---|---|
| `((resto-protegido cuadrados) 0)` | `1` |
| `((resto-protegido cuadrados) 2)` | `9` |
| `((resto-protegido cuadrados) -1)` | error |
| `((resto-protegido (resto-protegido cuadrados)) 0)` | `4` |

**Los casos.** Los da la posición: negativa, o natural. Con una negativa, error; con una natural,
el elemento de la posición siguiente de la secuencia original.

**La solución.** La función del resto mira la posición antes de correrla:

::: solucion 6-3-22
:::

El resto de un resto protegido también está protegido: la función de afuera rechaza $-1$ antes de
llamar a la de adentro. Y construir el resto no aplica la secuencia: `resto-protegido` devuelve una
función, que espera un pedido.

**La versión con posiciones desde 1.** En el libro de MacLennan las posiciones empiezan en 1, y el
problema es el mismo con el 0: $(\textit{rest}\ S)_0$ es $S_1$. La corrección es la misma, con
otro límite: `(< i 1)`.

**Otras soluciones.** Separar los dos pasos: `protegida` convierte cualquier secuencia en una
que rechaza las posiciones negativas, y el resto protegido es la protegida del resto del ejemplo.
`protegida` sirve también para `antepuesta`, que en $-1$ devuelve el cuadrado de $-2$:

::: solucion 6-3-22 con-protegida
:::

**Las frases.** Casi todas las leyes de las listas valen para las secuencias infinitas, salvo las
que hablan del final: el largo, el último, la lista vacía, invertir y comparar con un recorrido que
termina. Al revés, tres frases valen solo para las secuencias infinitas: que haya elemento en cada posición
natural y que exista la que repite un valor sin decir cuántas veces, porque una lista se acaba; y
que toda secuencia sea su primero antepuesto a su resto, por la lista vacía.

**Lo que Verificar no ve.** El mensaje del error: `probar-error` solo comprueba que haya un error.

**Comparación con los flujos.** Un flujo no tiene este problema: su resto es otro par, que empieza
en su propia cabeza, y no hay un elemento antes de ella que se pueda pedir. Con una posición
negativa, `(elemento s -1)` no da un elemento de más: resta 1 en cada paso y nunca llega a 0, así
que recorre el flujo sin fin. Tampoco es lo que se quería, pero no muestra nada que no le
pertenezca.

## Ejercicio 6-3-23 — Lenguajes infinitos: unión, uno solo, opcional {#ejercicio-6-3-23}

**Las tablas primero.** `intercalar-flujos` no tiene caso base: supone que los dos flujos son
infinitos. Con `respuestas`, que tiene dos cadenas, la mezcla da bien las cuatro primeras, y el par 4
pide la cabeza de `'()`. El error aparece solo cuando alguien arma ese par: `elemento` hasta la
posición 3 no lo arma, y `primeros 4`, que arma uno de más, sí. La segunda tabla es la pregunta de
si la diferencia de lenguajes se puede calcular: depende de que la pregunta «¿está esta cadena en
$T$?» termine, y con $T$ infinito, cuando la cadena no está, no termina.

::: solucion 6-3-23
:::

**Ejemplos primero.** Con `si` para `(lenguaje-de-una-cadena '(s i))` y `no` para el de `(n o)`:

| Llamada | Cadenas, en orden |
|---|---|
| `(lenguaje-de-una-cadena '(s i))` | `(s i)`, y termina |
| `(lenguaje-de-una-cadena '())` | `()`, y termina |
| `(lenguaje-opcional '())` | `()`, y termina |
| `(union-de-lenguajes si no)` | `(s i)`, `(n o)`, y termina |
| `(union-de-lenguajes '() no)` | `(n o)`, y termina |
| `(union-de-lenguajes si de-aes)` | `(s i)`, `(a)`, `(a a)`, `(a a a)`, … |

La cadena vacía y el lenguaje vacío se escriben igual, `()`, y no son lo mismo: el lenguaje de la
cadena vacía es el flujo `(cons '() (delay '()))`, que tiene una cadena; el lenguaje vacío, `'()`,
no tiene ninguna. Dónde está cada uno lo dice el lugar: una cadena es siempre la cabeza de un par
del flujo.

**Los dos primeros.** El lenguaje de una cadena es un flujo de un elemento: la cadena, y la promesa
del lenguaje vacío. El opcional antepone la cadena vacía a `s`. `s` ya es un flujo calculado (el
argumento se calculó al llamar), así que `(delay s)` no demora nada costoso: solo cumple la forma
del flujo, cuya cola es una promesa.

**La unión.** Es `intercalar-flujos` con un caso base. Las ecuaciones, con $a$ vacío o
no ($x : a'$ es el lenguaje cuya primera cadena es $x$ y cuyo resto es $a'$; el orden de los
operandos de $\cup$ importa, porque dice cuál da primero):

$$
\begin{aligned}
\emptyset \cup b &= b\\
(x : a') \cup b &= x : (b \cup a')
\end{aligned}
$$

Cuando $a$ se acaba, la unión es $b$ entero, sea finito, infinito o vacío; y si los dos se acaban,
la unión es el último de ellos, `'()`. Basta mirar si `a` es vacío, porque cada llamada cambia los
papeles: en el paso siguiente, el que se pregunta es `b`.

**La versión que falla.** Sin el `delay`, la unión pide el resto antes de armar el par:

```scheme sin-ejecutar
(define (union-de-lenguajes a b)
  (if (null? a)
      b
      (cons (cabeza a) (union-de-lenguajes b (cola a)))))
```

Con dos lenguajes finitos da un flujo mal formado (el resto no es una promesa, y `cola` lo fuerza:
`force` de algo que no es promesa, que el informe R5RS deja libre), y con uno infinito no termina:
para armar el primer par recorre los dos lenguajes enteros.

**Por qué la unión es justa.** Cada cadena de `a` y cada cadena de `b` aparece en alguna posición:
la cadena $i$ de `a` está a lo sumo en la posición $2i$, y la de `b`, a lo sumo en la $2i + 1$. Si
la unión diera primero todas las de `a` y después las de `b`, como `append`, con `a` infinito las de
`b` no aparecerían nunca. Esa es la razón de intercalar.

**Ambigüedades.** El enunciado no pide quitar repetidas: la unión de un lenguaje consigo mismo da
cada cadena dos veces. Quitarlas obligaría a recordar todas las cadenas ya dadas, y el lenguaje
sigue siendo el mismo conjunto. Tampoco fija qué hacer con la cadena vacía en el opcional si `s` ya
la tiene: aparece dos veces.

**La diferencia.** La unión, la concatenación y las clausuras del ejercicio 6-3-38 solo **agregan**
cadenas, y cada una aparece después de una cantidad finita de pasos. La diferencia tiene que
**descartar**, y para descartar una cadena hay que saber que no está en $T$. Con $T$ infinito esa
pregunta no tiene respuesta: el recorrido nunca llega a `'()`. Es lo mismo que con el filtro de la
sección: si ningún elemento cumple, no termina. Si $T$ viene ordenado por largo, la pregunta sí
termina, porque se puede dejar de buscar cuando las cadenas de $T$ son más largas que la buscada.

**Lo que Verificar no ve.** Verificar no mira si el opcional comparte el flujo `s` o lo copia: los
dos dan las mismas cadenas.

**Otras soluciones.** El opcional es la unión con el lenguaje de la cadena vacía. Como ese lenguaje
tiene una sola cadena, la unión da primero la vacía y después las de `s`, en su orden:

::: solucion 6-3-23 opcional-con-union
:::

**Referencias.** La unión de conjuntos con listas es de la sección 3.8; aquí, con flujos, la unión
no puede quitar las repetidas sin recorrer, y se conforma con dar cada cadena en alguna posición.
`intercalar-flujos` es del ejercicio 6-3-17, y el flujo que termina en `'()`, del ejemplo
6-3-primera-solucion; el ejercicio 6-3-27 escribe su contrato. El ejercicio 6-3-38 sigue con la
concatenación y las clausuras.

## Ejercicio 6-3-24 — El polvo de Cantor {#ejercicio-6-3-24}

**Ejemplos primero.** Los primeros pasos, a mano:

| Aproximación | Extremos | Segmentos | Longitud |
|---|---|---|---|
| 0 | `(0 1)` | 1 | 1 |
| 1 | `(0 1/3 2/3 1)` | 2 | 2/3 |
| 2 | `(0 1/9 2/9 1/3 2/3 7/9 8/9 1)` | 4 | 4/9 |
| 3 | 16 extremos, de `0` a `1/27` y de `2/27` a `1/9`… | 8 | 8/27 |

```dot
digraph cantor {
  rankdir=TB;
  node [shape=box];
  a [label="[0, 1]"];
  b [label="[0, 1/3]"]; c [label="[2/3, 1]"];
  d [label="[0, 1/9]"]; e [label="[2/9, 1/3]"]; f [label="[2/3, 7/9]"]; g [label="[8/9, 1]"];
  a -> b; a -> c;
  b -> d; b -> e; c -> f; c -> g;
}
```

Cada segmento se parte en dos: el árbol de arriba tiene en el nivel $n$ los segmentos de la
aproximación $n$.

**A. Los casos.** Se resuelve un problema más general: los extremos de lo que queda de un segmento
cualquiera, de $x$ a $y$, después de $n$ pasos. Si no falta ningún paso, son $x$ e $y$. Si falta
alguno, el tercio del medio se va, y quedan el primer tercio, de $x$ a $x + (y-x)/3$, y el último,
de $y - (y-x)/3$ a $y$: los extremos son los de lo que queda de cada uno después de $n - 1$ pasos,
uno detrás del otro. `extremos-de-cantor` es ese procedimiento con el segmento de 0 a 1.

**B y C.** La aproximación de cada natural, con `mapa-flujo` sobre los naturales desde 0. Para las
longitudes no hace falta mirar las listas: cada paso deja dos tercios de cada segmento, así que deja
dos tercios de la longitud. Es un `iterado`, que empieza en 1:

::: solucion 6-3-24
:::

**El límite.** Las longitudes son $(2/3)^n$, que tiende a 0: en el límite no queda ningún segmento,
y sin embargo los extremos de todas las aproximaciones siguen ahí, porque ningún paso quita un
extremo. Lo que queda son infinitos puntos sueltos, separados por huecos, sin largo: polvo. Ningún
programa puede calcular el límite, pero el flujo lo describe: cada elemento es una aproximación más
fina.

**Otras soluciones.** En la solución, cada aproximación se calcula desde cero, partiendo de nuevo
del intervalo $[0, 1]$. Se puede calcular cada una a partir de la anterior, refinándola: tomar los
extremos de a dos y cambiar cada segmento por sus dos tercios de los costados. Con `iterado`, el
flujo guarda lo ya calculado, y `extremos-de-cantor` pasa a ser un elemento del flujo. Las
longitudes, en esta alternativa, se miden sumando los largos de los segmentos de cada lista:

::: solucion 6-3-24 refinando
:::

Medir en las listas da los mismos números, pero cuesta: la aproximación $n$ tiene $2^{n+1}$
extremos, y la longitud de la aproximación 30 obligaría a armar dos mil millones. Con `iterado`
sobre el número, la longitud de cualquier aproximación es inmediata. Las pruebas no piden
posiciones más allá de la 10, para que las dos maneras pasen.

**Lo que Verificar no ve.** Si las aproximaciones se calculan una a partir de la otra o cada una
desde cero: los valores son los mismos.

**Referencias.** MacLennan propone además una estructura infinita con todos los extremos del
límite, un árbol cuyos hijos son los dos tercios que quedan; el árbol infinito de cadenas binarias
del ejercicio 6-3-39 es de la misma familia.

## Ejercicio 6-3-25 — Una curva de cuadrados {#ejercicio-6-3-25}

**Los primeros pasos.** En el paso 1 se levantan cuatro cuadrados de lado 1/4, uno por lado. En el
paso 2, cada uno de esos cuatro recibe tres, uno en cada lado de afuera: doce, de lado 1/16. En el
paso 3, treinta y seis, de lado 1/64. Los tramos del lado original que quedan a los costados de cada
cuadrado, de 0 a 3/8 y de 5/8 a 1, ya no cambian.

```dot
digraph pasos {
  rankdir=LR;
  node [shape=box];
  p0 [label="paso 0\n1 cuadrado de lado 1"];
  p1 [label="paso 1\n4 cuadrados de lado 1/4"];
  p2 [label="paso 2\n12 cuadrados de lado 1/16"];
  p3 [label="paso 3\n36 cuadrados de lado 1/64"];
  p0 -> p1 [label="1 por lado"];
  p1 -> p2 [label="3 por cuadrado"];
  p2 -> p3 [label="3 por cuadrado"];
}
```

::: solucion 6-3-25
:::

**A. Los casos.** Los da $n$. Sin pasos, el lado es recto, y su único vértice, sin contar el final,
es su comienzo. Con pasos, el lado de $p$ a $q$ tiene, en orden: $p$; el punto $a$ donde empieza el
cuadrado; las dos esquinas de afuera, $a + r$ y $b + r$; el punto $b$ donde termina; y de $b$ a $q$
sigue recto. Los tres lados de afuera del cuadrado reciben a su vez sus cuadrados, con un paso
menos: en lugar de sus extremos, van sus vértices, y como cada lista empieza en el comienzo del
lado y no incluye el final, las listas se pegan sin repetir ningún punto. El cuadrado queda afuera
porque `girado` gira hacia la derecha de quien recorre el lado, y los lados se recorren en el
sentido contrario al de las agujas del reloj: la derecha es afuera.

Con el lado de abajo, de `(0 0)` a `(1 0)`, un paso:

| Punto | Cuenta | Valor |
|---|---|---|
| $p$ | | `(0 0)` |
| $a$ | $p + \frac38 (1, 0)$ | `(3/8 0)` |
| $a + r$ | $r = \frac14 \cdot$ `(girado '(1 0))` $= \frac14 (0, -1)$ | `(3/8 -1/4)` |
| $b + r$ | | `(5/8 -1/4)` |
| $b$ | $p + \frac58 (1, 0)$ | `(5/8 0)` |

**B.** La lista de cada paso, con `mapa-flujo` sobre los naturales desde 0.

**C y D. Sin mirar los vértices.** En el paso $k$ se levantan $4 \cdot 3^{k-1}$ cuadrados de lado
$1/4^k$. Cada uno tapa un tramo de su lado de largo $1/4^k$ y agrega tres lados de ese largo: suma
$2/4^k$ al perímetro, y en total $2 \cdot (3/4)^{k-1}$. Y suma su área, $1/16^k$: en total,
$\frac14 (3/16)^{k-1}$. Lo que se agrega se multiplica por $3/4$ y por $3/16$ de un paso al
siguiente: los dos flujos son generadores que llevan el valor y lo que se agrega en el paso
siguiente.

**Los límites.** El perímetro es $4 + 2 \left(1 + \frac34 + \frac9{16} + \cdots\right) = 4 + 2
\cdot 4 = 12$: la serie geométrica de razón $3/4$ suma $1/(1 - 3/4) = 4$. El área es
$1 + \frac14 \left(1 + \frac3{16} + \cdots\right) = 1 + \frac14 \cdot \frac{16}{13} = \frac{17}{13}$.
Las dos sucesiones crecen y tienen límite: a diferencia de la curva de Koch, cuyo perímetro crece sin
límite, aquí cada paso agrega tres cuartos de lo que agregó el anterior. Las pruebas usan racionales
exactos, y el límite queda en la prosa: ningún elemento del flujo lo alcanza.

**Otras soluciones.** Medir cada aproximación en su lista de vértices: el perímetro, sumando los
largos de los lados (todos horizontales o verticales, así que el largo es lo que cambia $x$ más lo
que cambia $y$), y el área, con la fórmula del cordón, la mitad de la suma de
$x_1 y_2 - x_2 y_1$ sobre cada lado:

::: solucion 6-3-25 midiendo
:::

Da los mismos números, y comprueba la cuenta de la solución: si los cuadrados se superpusieran, el
área medida sería menor que la sumada, y no lo es. Pero cuesta: el paso $k$ tiene
$4 (2 \cdot 3^k - 1)$ vértices, casi seis mil en el paso 6, mientras que el generador da el
perímetro de cualquier paso con dos cuentas. Las pruebas no pasan del paso 6, para que las dos
maneras alcancen.

**Lo que Verificar no ve.** Si los flujos de perímetros y áreas se calculan por fórmula o midiendo.
Tampoco ve un dibujo: la curva se describe solo con números.

**Referencias.** MacLennan propone esta variante de la curva de Koch, con cuadrados, junto con el
polvo de Cantor del ejercicio 6-3-24; el libro pide una estructura con todos los vértices del
límite, que aquí se reemplaza por el flujo de las aproximaciones.

## Ejercicio 6-3-26 — Un ejecutor de órdenes {#ejercicio-6-3-26}

**La idea.** Un programa que conversa, que recibe órdenes y responde, parece necesitar estado: la
agenda cambia con cada orden. Pero cada orden se puede ver como una función de la agenda vieja en
la respuesta y la agenda nueva, y la conversación entera, como una función del flujo de entradas en
el flujo de respuestas. Las entradas que todavía no llegaron son el resto prometido del flujo: la
respuesta a la primera no espera a la segunda.

**Ejemplos primero.** Con la agenda vacía y las entradas `(definir ana "4555-1234")`,
`(buscar ana)`, `(borrar ana)`, `(buscar ana)`, `hola`:

| Entrada | Orden leída | Respuesta | Agenda que queda |
|---|---|---|---|
| `(definir ana "4555-1234")` | la misma | `hecho` | `((ana . "4555-1234"))` |
| `(buscar ana)` | la misma | `"4555-1234"` | igual |
| `(borrar ana)` | la misma | `hecho` | `()` |
| `(buscar ana)` | la misma | `(error no-esta ana)` | igual |
| `hola` | `(orden-ilegal hola)` | `(error orden-ilegal hola)` | igual |

**A. Los casos.** Los da el verbo de la orden, y dentro de `buscar` y `borrar`, si el nombre está.
Como los números son cadenas, `(valor-de nombre agenda #f)` da `#f` solo si el nombre no está, y
ese `#f` decide. La orden ilegal se mira primero: su segundo elemento no es un nombre sino la
entrada entera, que la respuesta repite.

**B. Qué es una orden.** Una entrada es una orden si es una lista, de largo 2 con `buscar` o
`borrar` y un símbolo, o de largo 3 con `definir`, un símbolo y una cadena. `list?` va primero: si
la entrada es un símbolo, `length` daría error.

**C. El flujo.** La primera respuesta sale de la primera entrada y la agenda dada. El resto es la
promesa de las respuestas a las otras entradas, con la agenda que dejó la primera:

::: solucion 6-3-26
:::

`respuestas` no tiene caso base, como `mapa-flujo`: el flujo de entradas no termina. Pedir la
respuesta 1 fuerza la cola de las entradas una vez; si la entrada 2 diera error, no importa, porque
nadie la lee.

**La versión que falla.** Recorrer el flujo con `mapa-flujo`, aplicando `resultado-de-orden` a cada
orden, no sirve: cada orden recibiría la misma agenda, la del comienzo, y `(buscar ana)` después de
`(definir ana …)` respondería `(error no-esta ana)`. La agenda tiene que pasar de una orden a la
siguiente, y por eso viaja como argumento.

**Otras soluciones.** MacLennan escribe el sistema como una ecuación sin tiempo: los resultados
son la combinación de cada orden con la agenda anterior, y las agendas anteriores son la del
comienzo seguida de las que dejan los resultados. Los dos flujos se definen uno a partir del otro,
con `letrec`, y la promesa del `cons` es lo que permite que la ecuación se resuelva de a un par.
Esta alternativa también cambia `resultado-de-orden` a un `case`, y `orden-leida` a una tabla de
formas, cada una con el predicado de cada dato:

::: solucion 6-3-26 ecuacion-sin-tiempo
:::

**Otra manera de tratar las órdenes ilegales.** MacLennan propone también que el lector mande el
mensaje de error directamente al flujo de respuestas, sin pasar por el ejecutor. Con una orden de
error, en cambio, el ejecutor es el único que responde, y la agenda pasa por él sin cambios: es la
que se pide aquí.

**Lo que Verificar no ve.** Si `respuestas` lee las entradas con `orden-leida` o se salta ese paso
con entradas legales: las pruebas con entradas ilegales sí lo notan. Tampoco ve que la agenda vieja
quede intacta: ninguna operación de la sección 3.9 la cambia.

**Referencias.** El sistema de directorios de MacLennan lee el teclado y escribe en la pantalla
como flujos; esa versión, con entrada y salida, es de la Parte II. Aquí las entradas son un flujo
de datos, y el flujo de respuestas se mira con `primeros`. Las tablas son las de la sección 3.9, y
el proyecto del capítulo 8, una base de datos, puede partir de la misma idea: una función de las órdenes en
las respuestas.

## Ejercicio 6-3-41 — Aproximaciones: cambiar solo el selector {#ejercicio-6-3-41}

**La idea.** John Hughes, en «Why Functional Programming Matters», muestra que la evaluación
perezosa permite separar un cálculo numérico en dos piezas: quien genera las aproximaciones no sabe
cuántas se van a pedir, y quien elige no sabe cómo se generan. Cada pieza se cambia sin tocar la
otra. En este ejercicio se cambia primero el selector, y después el generador.

**A. Por qué otro selector.** Con números muy chicos, la diferencia entre dos aproximaciones es
chica desde el principio. Las aproximaciones a $3/10^6$ que se obtienen promediando con $3/10^6$
desde 1 (1, 0,5000015, 0,25000225, …) se acercan a la mitad de distancia en cada paso:

| Selector | Tolerancia | Resultado | Error |
|---|---|---|---|
| `limite-con-tolerancia` | 1/1000 | 1003069/1024000000 ≈ 0,00098 | más de 300 veces el valor |
| `limite-relativo` | 1/1000 | 1611612733/536870912000000 ≈ 0,0000030019 | menos de una milésima del valor |

El selector de la diferencia se detiene cuando las aproximaciones están cerca entre sí, aunque
estén lejos del valor. El del cociente se detiene cuando están cerca **en proporción** a su tamaño.
Con números muy grandes pasa lo contrario: una tolerancia fija de 1/1000 sobre un número de diez
cifras pide trece cifras exactas, y con inexactos puede no alcanzarse nunca.

**Los casos.** Los mismos de `limite-con-tolerancia`: si el siguiente está cerca, es el resultado;
si no, se sigue con la cola. Solo cambia la comparación: $|a/b - 1| < \text{tolerancia}$ en lugar
de $|b - a| < \text{tolerancia}$.

**B. El generador de pendientes.** Para $f(x) = x^2$ en $x = 3$ y $h_0 = 1$:

| $h$ | 1 | 1/2 | 1/4 | 1/8 |
|---|---|---|---|---|
| $\frac{f(3 + h) - f(3)}{h}$ | 7 | 13/2 | 25/4 | 49/8 |

Es $6 + h$: se acerca a 6, la derivada, a medida que $h$ se achica. Los incrementos son un
`iterado` que divide por 2, y las pendientes, un `mapa-flujo` sobre ellos. Nada se calcula hasta que
el selector lo pide.

**C.** El selector de siempre sobre el generador nuevo:

::: solucion 6-3-41
:::

Con tolerancia 1/100, la pendiente de $x^2$ en 3 es $6 + 1/128 = 769/128$: la diferencia entre dos
pendientes seguidas es la mitad del incremento, y la primera menor que 1/100 es la de
$h = 1/64$ a $h = 1/128$. Con una recta, todas las pendientes son iguales, y el resultado es la
segunda.

**Lo que Verificar no ve.** Que la solución reuse las piezas: un `limite-relativo` escrito desde
cero, o unas pendientes calculadas con un recorrido propio, darían lo mismo. Tampoco ve el problema
del redondeo, que es el motivo de Hughes: con racionales exactos, achicar $h$ no hace daño. Con
inexactos, $f(x + h)$ y $f(x)$ se vuelven casi iguales, la resta pierde las cifras que importan, y
las pendientes, después de acercarse a la derivada, se alejan. Por eso el selector se detiene
apenas dos seguidas están cerca, antes de que el redondeo las arruine.

**Otras soluciones.** El cociente se puede comparar sin dividir, multiplicando:
$|a - b| < \text{tolerancia} \cdot |b|$ dice lo mismo, porque $|b| > 0$. Y el generador de
pendientes puede llevar el incremento como argumento, y calcular $f(x)$ una sola vez:

::: solucion 6-3-41 con-generador
:::

**Referencias.** En el artículo de Hughes, `within` y `relative` son los dos selectores, y
`differentiate`, el generador de las pendientes; el mismo artículo mejora después la sucesión
eliminando el término de error, sin tocar ni el generador ni el selector. La raíz de 2 por Newton,
buscada con `primero-en-flujo`, está en el ★ 6-3-01, y `limite-con-tolerancia`, en el ejercicio 6-3-31.

## Ejercicio 6-3-27 — Secuencias que pueden terminar {#ejercicio-6-3-27}

**La tabla primero.** El contrato dice qué valen las operaciones, no cómo están hechas, como la
especificación de los conjuntos de la sección 3.8. Una frase es verdadera si sale de las leyes, como
las dos primeras, o si vale para todo flujo que las cumple. Es falsa si algún flujo que cumple el
contrato la contradice: los naturales cumplen el contrato y no terminan. Y el contrato no dice nada
de lo que queda fuera de las leyes: la cabeza del flujo vacío, o una `crea-flujo` que recibe algo que
no es una promesa.

::: solucion 6-3-27
:::

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(lista-de-flujo (flujo-de-lista '(r o j o)))` | `(r o j o)` |
| `(flujo-vacio? (flujo-de-lista '()))` | `#t` |
| `(lista-de-flujo (mapa-flujo (lambda (p) (list p p)) (flujo-de-lista '(ta te))))` | `((ta ta) (te te))` |
| `(cabeza (mapa-flujo car (crea-flujo '(d o s) (delay (car '())))))` | `d` |

**La parte A.** Las leyes casi dicen la implementación. El flujo vacío tiene que ser algo que
`flujo-vacio?` distinga de cualquier par: `'()`, con `null?`. `crea-flujo` arma el par del elemento
y la promesa que recibe, sin tocarla. Con esa representación, `cabeza` y `cola` son las de siempre, y
las leyes se comprueban una por una: `(car (cons x p))` es `x`, y `(force (cdr (cons x p)))` es el
valor de `(force p)`. `crea-flujo` es un procedimiento, y su segundo argumento se calcula antes de
llamarla, pero calcular `(delay e)` es armar la promesa, sin calcular `e`: por eso recibe una
promesa y no un flujo.

**Los casos.** Un flujo que puede terminar tiene la forma de una lista: vacío, o un primero y un
resto. Las funciones que lo recorren tienen los dos casos, como las de listas de la sección 3.3; la
diferencia es que el resto se pide con `cola`, y que el resto que se devuelve se arma prometido.

**La versión que falla.** `mapa-flujo` del ejemplo 6-3-flujos no tiene caso base:

```scheme sin-ejecutar
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))
```

Con un flujo que termina, arma bien los pares de los elementos, y el último promete
`(mapa-flujo f '())`. Esa promesa, cuando alguien la fuerza, pide `(cabeza '())`, que es
`(car '())`, y da error. El error no aparece al construir: `(primeros 2 …)` de un flujo de dos
elementos ya lo encuentra, porque arma el par que sigue al último, y `lista-de-flujo` también. Con
el caso del flujo vacío, el mapa de un flujo infinito sigue igual, porque nunca llega a él: la
versión nueva sirve para los dos.

**`lista-de-flujo` y los flujos infinitos.** Recorre hasta el flujo vacío, y si el flujo no
termina, no termina. Ninguna prueba lo intenta. Tampoco se puede escribir un `flujo-termina?` que
responda `#f` para un flujo infinito: tendría que recorrerlo entero, como la diferencia de lenguajes
del ejercicio 6-3-23.

**Lo que Verificar no ve.** Verificar no mira si las funciones usan la interfaz (`flujo-vacio?`,
`crea-flujo`) o la representación (`null?`, `cons`): las dos dan lo mismo mientras la representación
no cambie. Tampoco ve si `flujo-vacio` es `'()` o cualquier otro valor que `flujo-vacio?` reconozca,
salvo porque los flujos armados a mano de las pruebas terminan en `'()`.

**Otras soluciones.** Escritas con la representación, como en el ejemplo de las reinas, y
`lista-de-flujo` con un acumulador, que recorre en un proceso iterativo y da vuelta la lista al
final:

::: solucion 6-3-27 sin-la-interfaz
:::

**Referencias.** El flujo que termina es el de `por-colas` del ejercicio 6-2-01 y el de éxitos del
ejemplo 6-3-primera-solucion, que lo usa sin escribir su contrato; los lenguajes de los ejercicios
6-3-23 y 6-3-38 son flujos así. MacLennan los llama *flujos que se pueden terminar*, y los usa para
la entrada de un programa interactivo, que termina cuando quien escribe lo indica. El contrato con
leyes es el de la especificación de los conjuntos de la sección 3.8.

## Ejercicio 6-3-28 — Una lista que se contiene a sí misma {#ejercicio-6-3-28}

**La idea.** Las leyes de `car`, `cdr` y `cons` dicen qué vale cada selector **de un par armado
con `cons`**. No dicen qué valores existen: no dicen que todo valor se arme en una cantidad finita
de pasos. Suponer que hay un $L$ con $L$ = `(cons 1 L)` agrega una ecuación, y la pregunta es si esa
ecuación choca con las leyes.

::: solucion 6-3-28
:::

**La demostración escrita.** Se supone que existe $L$ con $L = $ `(cons 1 L)`.

1. **$L$ no es vacía.** Por la ecuación, `(null? L)` es `(null? (cons 1 L))`, que vale `#f` por la
   tercera ley. Si $L$ fuera `'()`, la cuarta ley daría `#t` para la misma expresión. Por eso $L$ no
   es `'()`: es un par.
2. **Los selectores dan valores coherentes.** `(car L)` es `(car (cons 1 L))`, que vale 1, y
   `(cdr L)` es `(cdr (cons 1 L))`, que es $L$. Cada expresión hecha de `car`, `cdr` y `null?`
   aplicados a $L$ se reduce, usando la ecuación y las leyes, a un único valor: una cadena de `cdr`
   vuelve siempre a $L$, un `car` da 1, y `null?`, `#f`. Ninguna expresión recibe dos valores
   distintos, que es lo que haría falta para una contradicción.
3. **Lo que no tiene.** Lo único que se pierde es lo que se define por recursión **hasta llegar a
   `'()`**: el largo cumpliría $n = 1 + n$, y un último par tendría `'()` en su `cdr`. Esas
   definiciones suponen que la lista termina; las leyes no lo suponen.

La conclusión es la de MacLennan: las leyes no excluyen las listas infinitas. Si se quieren solo
listas finitas, hay que decirlo aparte: una lista es lo que se arma con `'()` y `cons` en una
cantidad finita de pasos. Con esa definición, la frase «$L$ es una lista» es falsa; sin ella, la
definición «`'()` o un par cuyo `cdr` es una lista» se cumple tanto si $L$ es una lista como si no,
y no lo decide.

**Por qué `define` no puede armarla.** `define` calcula el valor de la expresión antes de darle el
nombre, y `(cons 1 lista-a-si-misma)` pide el valor de un nombre que todavía no tiene valor: Hoot y
Racket dan los dos un error. No es que $L$ sea contradictoria: es que el orden de evaluación de
Scheme no la puede construir sin demorar algo. La promesa demora el `cdr`: `unos` es el par
`(1 . promesa)`, y la promesa, forzada, devuelve el mismo par. La igualdad vale con `cola` en lugar
de `cdr`: `(cola unos)` es `unos`, el mismo par, como muestra `eq?`.

**`list?` y `unos`.** `list?` responde `#f`: para Scheme, una lista termina en `'()`, y el `cdr`
de `unos` es una promesa, que no es ni un par ni `'()`. Un flujo no es una lista de Scheme, aunque
cumpla las leyes de $L$ con `cabeza` y `cola`.

**Ambigüedades.** «$L$ es $L$» se lee como igualdad de valores: dos expresiones que dan el mismo
valor. En `unos`, además, es el **mismo** par de la memoria, como en el diagrama de la sección; las
leyes no hablan de eso, y `eq?` sí.

**Referencias.** MacLennan plantea la pregunta en su capítulo 2, antes de tener listas infinitas, y
la responde en el 7 con datos definidos a partir de sí mismos. La definición de las listas por
casos es la de la sección 3.3. La sección 6.8 prueba propiedades de las listas por inducción
estructural, que supone justamente lo que las leyes no dicen: que cada lista se arma en una cantidad
finita de pasos.

## Ejercicio 6-3-29 — Los números de Hamming {#ejercicio-6-3-29}

**La tabla primero.** `hamming-lento` prueba cada natural desde 1 y deja pasar los que, divididos
por 2, 3 y 5 mientras se pueda, quedan en 1. `triples` es `escalar-flujo` de 3 sobre ese flujo: su
elemento $k$ es el triple del elemento $k$ de los números de Hamming, y para darlo hace falta ese
elemento y ningún otro. Armar `triples` calcula solo su cabeza.

::: solucion 6-3-29
:::

**Ejemplos primero.** Para la parte A, con los pares y los múltiplos de 3:

| Llamada | Valor |
|---|---|
| `(primeros 9 (mezclar-flujos pares-desde-0 multiplos-de-3-desde-0))` | `(0 2 3 4 6 8 9 10 12)` |
| `(primeros 5 (mezclar-flujos impares impares))` | `(1 3 5 7 9)` |

El 0, el 6 y el 12 están en los dos flujos, y salen una sola vez.

**Los casos de la mezcla.** Como la `mezcla` del ordenamiento por mezcla de la sección 3.6, se
comparan las cabezas. Pero un flujo no se acaba, así que no hay casos para la lista vacía, y quedan
tres, según la comparación:

- la cabeza de `a` es menor: va primero, y el resto es la mezcla de la cola de `a` con `b`;
- la de `b` es menor: lo mismo, al revés;
- son iguales: va una vez, y avanzan **los dos** flujos.

**La versión que falla.** Con la `mezcla` de la sección 3.6 pasada a flujos, que usa `<=` y deja
el caso de las cabezas iguales en el primero,

```scheme sin-ejecutar
(define (mezclar-flujos a b)
  (if (<= (cabeza a) (cabeza b))
      (cons (cabeza a) (delay (mezclar-flujos (cola a) b)))
      (cons (cabeza b) (delay (mezclar-flujos a (cola b))))))
```

la mezcla de los pares con los múltiplos de 3 da `(0 0 2 3 4 6 6 8 9)`: avanza un solo flujo, y la
cabeza del otro, igual, sale en el paso siguiente. Es lo que hace falta para ordenar, donde los
repetidos se conservan; aquí la mezcla es la unión de dos conjuntos ordenados.

**La parte B.** Todo número de Hamming mayor que 1 tiene algún factor 2, 3 o 5: es el doble, el
triple o el quíntuplo de un número de Hamming más chico. Y al revés, el doble, el triple o el
quíntuplo de uno de ellos también lo es. Con $H$ para el flujo, la ecuación es

$$
H = 1 : \mathit{mezcla}(2H,\ \mathit{mezcla}(3H,\ 5H))
$$

y la definición la copia, con un `delay` delante de la mezcla. La mezcla de tres flujos es la de
dos, aplicada dos veces.

**Por qué alcanza con lo ya calculado.** Para dar un número $h$, la mezcla mira las cabezas de los
tres flujos escalados, que son el doble, el triple y el quíntuplo de números de Hamming **menores**
que $h$, ya calculados. Así avanzan las primeras mezclas:

| Sale | Cabeza de los dobles | De los triples | De los quíntuplos | Avanzan |
|---|---|---|---|---|
| 1 | | | | (escrito) |
| 2 | 2 | 3 | 5 | los dobles |
| 3 | 4 | 3 | 5 | los triples |
| 4 | 4 | 6 | 5 | los dobles |
| 5 | 6 | 6 | 5 | los quíntuplos |
| 6 | 6 | 6 | 10 | los dobles y los triples |
| 8 | 8 | 9 | 10 | los dobles |
| 9 | 10 | 9 | 10 | los triples |
| 10 | 10 | 12 | 10 | los dobles y los quíntuplos |
| 12 | 12 | 12 | 15 | los dobles y los triples |

La columna de los triples es el trazado que pide MacLennan: 3, 6, 9, 12, 15, …, el triple de cada
número de Hamming, que se calcula cuando la mezcla lo alcanza. Cuando sale el triple de $h_k$, el
flujo ya pasó por $h_k$, que es menor.

**La otra versión que falla.** Sin el 1 escrito,

```scheme sin-ejecutar
(define numeros-de-hamming
  (mezclar-flujos (escalar-flujo 2 numeros-de-hamming)
                  (mezclar-flujos (escalar-flujo 3 numeros-de-hamming)
                                  (escalar-flujo 5 numeros-de-hamming))))
```

`define` calcula el lado derecho antes de dar el nombre, y `escalar-flujo` pide la cabeza de un flujo
que todavía no existe: da error, como `unos-sin-promesa` del ejemplo 6-3-flujos. El 1 es la base de
la recursión, la que pregunta MacLennan en una nota («¿dónde están las bases?»): todo lo demás sale
de él.

**Otras soluciones.** Con los tres flujos de múltiplos con nombre, `dobles`, `triples` y
`quintuplos`, como los $H_2$, $H_3$ y $H_5$ de MacLennan. Se definen después de
`numeros-de-hamming`, cuya cola los nombra dentro de un `delay`; cuando se la fuerza, ya existen. La
mezcla compara una sola vez y decide qué flujos avanzan con `<=`:

::: solucion 6-3-29 tres-flujos-con-nombre
:::

**Lo que Verificar no ve.** Verificar compara valores: no ve si el flujo está definido a partir de sí
mismo o con el filtro de la tabla. Sí ve el tiempo: el número de Hamming de la posición 400 es
312 500, y el filtro probaría todos los naturales hasta él. Más adelante los números de Hamming se
separan cada vez más, que era lo que el problema quería mostrar, y el filtro tarda cada vez más
entre uno y el siguiente; la mezcla hace el mismo trabajo para cada uno.

**Referencias.** El problema es de Hamming, y lo popularizó Dijkstra; MacLennan lo resuelve con
secuencias definidas a partir de sí mismas y muestra que con evaluación ansiosa la mezcla no
termina; SICP lo propone con flujos. En Haskell es una línea:

```haskell
hamming = 1 : mezcla (map (2*) hamming) (mezcla (map (3*) hamming) (map (5*) hamming))
```

## Ejercicio 6-3-30 — Exponencial, seno y coseno como series {#ejercicio-6-3-30}

**Ejemplos primero.** Los coeficientes de las tres series, de los cursos de análisis:

| Posición $k$ | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---|---|---|---|---|---|
| $e^x$ | 1 | 1 | 1/2 | 1/6 | 1/24 | 1/120 |
| $\operatorname{sen} x$ | 0 | 1 | 0 | −1/6 | 0 | 1/120 |
| $\cos x$ | 1 | 0 | −1/2 | 0 | 1/24 | 0 |

**A. La exponencial a partir de sí misma.** `integral-de-serie` de $e^x$ divide el coeficiente $k$
por $k+1$ y lo corre una posición: de $1, 1, 1/2, 1/6$ da $1/1, 1/2, 1/6, 1/24$, que son los
coeficientes de $e^x$ desde la posición 1. Falta el término constante, 1, que se antepone. La
ecuación es la del enunciado:

$$
e^x = 1 + \int_0^x e^t\,dt
$$

y la definición la copia: `(cons 1 (delay (integral-de-serie serie-exponencial)))`. Para dar el
coeficiente $k+1$, la integral necesita el $k$, ya calculado: el mismo esquema que los factoriales
del ejemplo 6-3-factoriales, con la división en lugar del producto.

**B. Seno y coseno.** Las dos ecuaciones,

$$
\operatorname{sen} x = \int_0^x \cos t\,dt, \qquad \cos x = 1 - \int_0^x \operatorname{sen} t\,dt
$$

se copian igual: el seno es 0 seguido de la integral del coseno, y el coseno es 1 seguido de la
integral del seno cambiada de signo, con `escalar-flujo` de $-1$. Cada una nombra a la otra dentro
de un `delay`, así que el orden de las dos definiciones no importa: cuando se fuerza una cola, las
dos existen. Cada coeficiente sale de uno anterior de la otra serie, y nunca de sí mismo.

**C. El producto.** Con $A = a_0 + x A'$,

$$
A \cdot B = a_0 B + x (A' \cdot B)
$$

El primer coeficiente es $a_0 b_0$. Del resto, $a_0 B$ aporta $a_0$ por la cola de $B$, y $x (A'
\cdot B)$ aporta el producto de la cola de $A$ por $B$ entero, corrido una posición. Por eso la cola
es `(sumar-flujos (escalar-flujo (cabeza a) (cola b)) (producto-de-series (cola a) b))`.

**La versión que falla.** Multiplicar coeficiente por coeficiente, con `multiplicar-flujos`, da la
serie de los productos $a_k b_k$, que no es el producto de las series: con la serie de $1/(1-x)$,
todos unos, daría otra vez todos unos, y el cuadrado de $1/(1-x)$ es $1 + 2x + 3x^2 + \cdots$. En el
producto, el coeficiente de $x^n$ junta todos los $a_i b_{n-i}$.

**D. La inversa.** La ecuación del enunciado define $I$ a partir de sí misma: $I$ empieza en 1, y su
cola es menos el producto de $R$, la cola de $S$, por $I$. Desde una función, el flujo que se nombra
a sí mismo se escribe con `letrec`, como en la alternativa de 6-3-01. Para el coeficiente $k$ de la
inversa, el producto necesita los coeficientes de $I$ hasta el $k-1$: los ya calculados.

**E. Las aproximaciones.** El término $k$ de la serie en el punto $x$ es $a_k x^k$: el flujo de los
coeficientes multiplicado, posición por posición, por el de las potencias de $x$, que es 1 seguido
de las potencias multiplicadas por $x$. Sus sumas parciales son las aproximaciones. En $x = 1$:

| $k$ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| término | 1 | 1 | 1/2 | 1/6 | 1/24 |
| aproximación | 1 | 2 | 5/2 | 8/3 | 65/24 |

::: solucion 6-3-30
:::

**Lo que muestran las pruebas.** Cada prueba es una identidad: $\operatorname{sen}^2 x + \cos^2 x =
1$, $e^x \cdot e^x = e^{2x}$, la inversa de $e^x$ es $e^{-x}$ y la de $\cos x$ es la secante. Que
salgan exactas, coeficiente por coeficiente, es una buena prueba de las ecuaciones de la solución.
La aproximación de la posición 15, en $x = 1$, difiere de $e$ en menos de $10^{-13}$: un racional de
denominador grande, que Verificar compara con `probar-aprox`.

**Otras soluciones.** Con generadores: la exponencial lleva el coeficiente como argumento y lo
divide por $k+1$ en cada paso; el producto calcula cada coeficiente con la suma de los $a_i
b_{n-i}$, leídos con `elemento`, y las aproximaciones llevan el término y la suma. El seno, el
coseno y la inversa siguen definidos a partir de sí mismos:

::: solucion 6-3-30 con-generadores
:::

El producto por la suma de los $a_i b_{n-i}$ lee los coeficientes con `elemento`, no con `primeros`.
`primeros` arma un par de más, y en la inversa ese par sería el que se está calculando: la promesa
se forzaría desde adentro de su propio cálculo. La suma, además, rehace el recorrido de los dos
flujos en cada coeficiente; la versión con `sumar-flujos` comparte los flujos ya armados.

**Lo que Verificar no ve.** Verificar compara coeficientes: no ve si la exponencial está definida a
partir de sí misma o con un generador, ni si el seno se definió con el coseno.

**Referencias.** SICP propone integrar series (ejercicio 3.59), multiplicarlas (3.60) e invertirlas
(3.61); CS 61A los toma en su tarea, y MIT, en una recitación. MacLennan pide la sucesión de las
aproximaciones de $e^x$ y pasarla a Scheme; CS 61A en Python, la misma sucesión en un punto. El
ejercicio 6-3-21 escribe `integral-de-serie` y la derivada; el 6-3-37 usa sucesiones de racionales
que convergen como representación de los números reales.

## Ejercicio 6-3-31 — Pares de enteros y tolerancia {#ejercicio-6-3-31}

**A. Ejemplos primero.** Las aproximaciones de Newton a $\sqrt 2$, con la distancia de cada una a
la anterior:

| Aproximación | 1 | 3/2 | 17/12 | 577/408 | 665857/470832 |
|---|---|---|---|---|---|
| Distancia a la anterior | | 1/2 | 1/12 | 1/408 | 1/470832 |

Con tolerancia 1/100, la primera distancia menor es 1/408, y el resultado es 577/408: el segundo
de los dos que están cerca, como pide SICP.

**Los casos.** Se mira la cabeza y el siguiente. Si están cerca, el siguiente es el resultado; si
no, se busca igual en la cola, que empieza en el siguiente. No hay caso base para el flujo vacío:
el enunciado garantiza que alguno cumple, y si ninguno cumple, la búsqueda no termina, como la de
`primero-en-flujo`.

**B. El orden de los pares.** Los pares $(i, j)$ con $i \le j$ forman un triángulo: la fila $i$
empieza en $(i, i)$ y sigue hacia la derecha. Recorrer la primera fila entera antes de pasar a la
segunda no sirve, porque la primera fila no termina: `(2 . 2)` no llegaría nunca. La idea de SICP es
separar el primer par, $(s_0, t_0)$; el resto de la primera fila, $(s_0, t_1), (s_0, t_2), \dots$; y
todos los pares de las colas, que son otra vez el mismo problema. Los dos flujos del resto se
intercalan: uno de cada uno, por turno, de modo que ninguno espera para siempre.

::: solucion 6-3-31
:::

**La tabla.** `intercalar-flujos` toma uno de cada flujo, por turno. `pares-sin-demora` parece la
misma idea, sin el primer par armado a mano: la primera fila entera, con su cabeza, intercalada con
los pares de las colas. Pero `intercalar-flujos` es un procedimiento, y calcula sus dos argumentos
antes de entrar: el segundo es otra llamada a `pares-sin-demora`, que calcula los suyos, y así sin
fin. En `pares-intercalados`, en cambio, la llamada recursiva está dentro del `delay` del primer
par: se hace solo cuando se pide la cola. Es la misma lección que la del `nuevo-si` del ejercicio
6-1-02: una llamada recursiva en un argumento se calcula siempre.

```scheme sin-ejecutar
(cabeza (pares-sin-demora (naturales-desde 1) (naturales-desde 1)))   ; no termina
```

**Las posiciones.** Se llama «pares desde la fila $i$» a `pares-intercalados` de las colas número
$i - 1$. Sus pares están en este orden: $(i, i)$ en el lugar 0, la fila $i$ en los lugares impares
y los pares desde la fila $i + 1$ en los pares, desde el 2. El lugar $m$ de los pares desde la fila
$i + 1$ es entonces el lugar $2m + 2$ de los pares desde la fila $i$, y bajando hasta la fila 1, el
lugar $m$ de los pares desde la fila $i$ es el lugar $2^{i-1}(m + 2) - 2$ del flujo entero.

- $(1, j)$, con $j > 1$, está en el lugar $2(j - 1) - 1$ del flujo: $(1, 100)$ tiene 197 pares
  antes.
- $(i, i)$ está en el lugar 0 de los pares desde la fila $i$: tiene $2^i - 2$ pares antes. Para
  $(5, 5)$, 30; para $(100, 100)$, $2^{100} - 2$, un número de 31 cifras.
- $(99, 100)$ está en el lugar 1 de los pares desde la fila 99: $2^{98} \cdot 3 - 2$.

El intercalado es justo, en el sentido de que cada par aparece alguna vez, pero muy desparejo: cada
fila recibe la mitad del lugar que recibe la anterior. Para recorrer pares en un orden más parejo
se puede seguir las diagonales, $(i, j)$ con $i + j$ constante, como hace Cantor para contar los
racionales: con $i$ creciente en cada diagonal, $(100, 100)$ queda en la posición 9 999.

**Otras soluciones.** `limite-con-tolerancia` con un recorrido que lleva el anterior como argumento,
y la fila de la cabeza con un generador propio en lugar de `mapa-flujo`:

::: solucion 6-3-31 con-anterior
:::

**Lo que Verificar no ve.** Que se use `intercalar-flujos`: otro recorrido que diera el mismo orden
pasaría. Y la tolerancia se prueba con racionales exactos; con inexactos, una tolerancia más chica
que el error de redondeo puede no alcanzarse nunca.

**Referencias.** Son los ejercicios 3.64, 3.66 y 3.68 de SICP, que la tarea 11 de CS61A de Berkeley
reúne. El ejercicio 6-3-41 usa `limite-con-tolerancia` como una pieza que se cambia por otra.

## Ejercicio 6-3-32 — Las torres de Hanoi como flujo {#ejercicio-6-3-32}

**Ejemplos primero.** Los prefijos que pide el enunciado, con `hanoi` del ejercicio 1-8-43:

| Discos $n$ | Jugadas | Van a | Son las de |
|---|---|---|---|
| 1 | 1 | `c` | `(hanoi 1 'a 'c 'b)`: `((a . c))` |
| 2 | 3 | `b` | `(hanoi 2 'a 'b 'c)`: `((a . c) (a . b) (c . b))` |
| 3 | 7 | `c` | `(hanoi 3 'a 'c 'b)`: las 3 de antes, `(a . c)`, y 3 más |
| 4 | 15 | `b` | `(hanoi 4 'a 'b 'c)`: las 7 de antes, `(a . b)`, y 7 más |

Cada fila empieza con todas las jugadas de la anterior. Es la recursión de `hanoi` leída al revés:
para llevar $n$ discos, primero se llevan los $n-1$ chicos a la varilla que no es la de llegada,
después se mueve el disco $n$, y al final se llevan los $n-1$ chicos encima. Como los $n-1$ ya
fueron a parar a una varilla, el disco $n$ va a la otra, y por eso la varilla de llegada alterna.

**A. Por bloques.** Se llama **bloque $n$** a las jugadas que se agregan al pasar de $n-1$ discos a
$n$: la jugada del disco $n$, de `a` a su varilla de llegada, y las $2^{n-1} - 1$ que llevan los
$n-1$ chicos desde donde quedaron hasta allí, con `a` de auxiliar. El bloque $n$ es una lista
finita, que sale de `hanoi`:

```scheme sin-ejecutar
(cons (cons 'a destino) (hanoi (- n 1) otra destino 'a))
```

donde `destino` es la varilla de llegada de los $n$ discos y `otra`, la de los $n-1$. El flujo es el
bloque 1, seguido del bloque 2, seguido del bloque 3, … Un generador con $n$, `destino` y `otra` como
argumentos arma cada bloque, y lo pone delante de la promesa del siguiente con
`concatenado-diferido`, que fuerza esa promesa solo cuando el bloque se acaba. Del bloque $n$ al
$n+1$, `destino` y `otra` se intercambian.

**La versión que falla.** Cada prefijo es una lista que se sabe armar, y la primera idea es el flujo
de los prefijos:

```scheme sin-ejecutar
(define soluciones
  (let desde ((n 1) (destino 'c) (otra 'b))
    (cons (hanoi n 'a destino otra) (delay (desde (+ n 1) otra destino)))))
```

Es un flujo útil, pero no el pedido: sus elementos son listas de jugadas, no jugadas, y cada uno
repite todas las del anterior. El pedido es un solo flujo, en el que cada prefijo resuelve un
problema; cada jugada está una vez.

**B. El disco de cada jugada.** En el bloque $n$, la primera jugada mueve el disco $n$, y las demás
repiten, con otras varillas, las jugadas de los bloques anteriores. La sucesión de los discos es
entonces 1; 2, 1; 3, 1, 2, 1; 4, 1, 2, 1, 3, 1, 2, 1; … Numerando las jugadas desde 1, la jugada $k$
mueve el disco $d + 1$, donde $d$ es la cantidad de veces que 2 divide a $k$: las impares mueven el
disco 1, las pares que no son múltiplos de 4 mueven el 2, y la $2^{n-1}$, que abre el bloque $n$,
mueve el disco $n$. Es un mapa sobre los naturales desde 1.

::: solucion 6-3-32
:::

**Otras soluciones.** Sin `hanoi`: el bloque $n$ repite las jugadas de todos los bloques anteriores
con las varillas **rotadas**. Esas jugadas llevaron los $n-1$ discos de `a` a `otra`; las mismas,
con `a` cambiada por `otra`, `otra` por `destino` y `destino` por `a`, los llevan de `otra` a
`destino`. El generador lleva las jugadas hechas en una lista. Y los discos se definen a partir de
sí mismos: entre dos jugadas del disco 1 se mueve otro disco, y la sucesión de esos otros es la
misma con un disco más, así que es 1, seguido de intercalar la sucesión más 1 con los unos (con
`intercalar-flujos` del ejercicio 6-3-17):

::: solucion 6-3-32 rotando-las-varillas
:::

**Lo que Verificar no ve.** Verificar compara las jugadas con las de `hanoi` hasta siete discos y
mira una sola jugada más lejos, la 512; no ve si los bloques se arman con `hanoi` o rotando las
varillas.

**Referencias.** La tarea de CS 61A pide este flujo, cuyos prefijos resuelven las torres de 1, 2,
3, … discos. El `hanoi` de listas es el ejercicio 1-8-43; la sucesión 1, 2, 1, 3, 1, 2, 1, 4, …,
que en una regla marca el largo de las rayas, aparece en otros problemas que se resuelven
duplicando, como contar en binario: la jugada $k$ mueve el disco que corresponde al bit que cambia
de 0 a 1 al sumar 1 a $k-1$.

## Ejercicio 6-3-33 — Patrones de tejido {#ejercicio-6-3-33}

**Ejemplos primero.** De largo 1 no hay ninguno: `(arriba)` y `(abajo)` tienen un solo símbolo. De
largo $n$ hay $2^n$ listas, y todas menos dos son patrones:

| Largo | Patrones | Cuántos |
|---|---|---|
| 2 | `(arriba abajo)`, `(abajo arriba)` | 2 |
| 3 | `(arriba arriba abajo)`, `(arriba abajo arriba)`, `(arriba abajo abajo)`, `(abajo arriba arriba)`, `(abajo arriba abajo)`, `(abajo abajo arriba)` | 6 |
| 4 | de `(arriba arriba arriba abajo)` a `(abajo abajo abajo arriba)` | 14 |
| $n$ | | $2^n - 2$ |

Las posiciones salen de las cuentas: los de largo 3 ocupan de la 2 a la 7, los de largo 4 de la 8 a
la 21, los de largo 5 de la 22 a la 51, y el primero de largo 6 está en la 52.

**La forma del flujo.** Hay infinitos patrones, pero de cada largo hay una cantidad finita. El
flujo es la concatenación de infinitas listas finitas, una por largo, y cada una se calcula cuando
se llega a ella: la lista de los de largo $n$, y la promesa de los de largo $n + 1$. Es la forma de
`concatenado-diferido` del ejemplo de las reinas, con la promesa de la lista que sigue.

**Las listas de un largo.** Las de largo $n$ son las de largo $n - 1$ con `arriba` adelante, y
después las mismas con `abajo` adelante. Esa recursión da el orden del diccionario, y la base es la
lista que tiene solo la lista vacía, `'(())`: hay una lista de largo 0, no ninguna. Con `'()` como
base, todas las de largo 1 saldrían vacías, y todo lo demás también.

**El filtro.** Un patrón tiene `arriba` y `abajo`: `memq` dice si está cada uno. El filtro se aplica a
la lista de un largo, que es finita: `filtrar` de listas alcanza, y termina siempre.

::: solucion 6-3-33
:::

**La versión que falla.** La primera idea es dar primero todos los que empiezan con `arriba` y
después los que empiezan con `abajo`, como hace `listas-de-largo`, pero sin separar por largo:

```scheme sin-ejecutar
(define (patrones-desde prefijo)
  (concatenado-diferido (patrones-desde (cons 'arriba prefijo))
                        (delay (patrones-desde (cons 'abajo prefijo)))))
```

No termina: para dar el primer patrón, `concatenado-diferido` pide su primer argumento, que vuelve a
pedir el suyo, sin fin, por el lado de `arriba`. Y aunque se demorara, el orden del diccionario
sin límite de largo pone primero infinitos patrones que empiezan con `arriba`: los que empiezan con
`abajo` no aparecerían en ninguna posición. Ordenar por largo es lo que hace que cada patrón tenga
su lugar, como la diagonal del ejercicio 6-3-38.

**Ambigüedades.** El problema de Berkeley no fija el orden: pide el flujo de todos los patrones. El
enunciado lo fija para que se pueda comprobar. Si se pidieran los patrones como **cíclicos** (el
tejido repite el patrón a lo ancho), `(arriba abajo)` y `(abajo arriba)` serían el mismo; aquí son
distintos.

**Lo que Verificar no ve.** Verificar revisa las primeras posiciones y algunas lejanas, no que el
flujo tenga todos los patrones de todos los largos. Tampoco ve si cada lista de un largo se calcula
una sola vez: en la solución, la promesa de cada largo se fuerza una vez y queda guardada.

**Otras soluciones.** Con `arriba` como 0 y `abajo` como 1, el orden del enunciado es el de contar en
binario, largo por largo. `patron-siguiente` suma 1, y cuando no hay siguiente del mismo largo, pasa
al primero del largo siguiente. Todas las listas son los iterados desde la vacía, con `iterado` del ★
6-3-01, y los patrones, las que pasan el filtro, con `filtrar-flujo` del ejercicio 6-3-07:

::: solucion 6-3-33 contando-en-binario
:::

Aquí el filtro trabaja sobre un flujo infinito, y termina porque de cada largo hay patrones: entre
dos que cumplen, hay a lo sumo dos que no, la lista de todos `abajo` de un largo y la de todos
`arriba` del siguiente.

**Referencias.** Es el problema 7 de un examen de *CS 61A* de Berkeley. Las listas de un largo son
las palabras de un alfabeto de dos letras, como las cadenas de los lenguajes del ejercicio 6-3-23:
`patrones-de-tejido` es un lenguaje infinito, ordenado por largo.

## Ejercicio 6-3-34 — Corridas no decrecientes {#ejercicio-6-3-34}

**Ejemplos primero.** Con el ciclo de 1, 2, 2, 5, 3, 4, 1 y con el flujo 3, 1, 3, 1, …:

| El flujo | Sus corridas |
|---|---|
| 1 2 2 5 3 4 1 1 2 2 5 3 4 1 … | `(1 2 2 5)`, `(3 4)`, `(1 1 2 2 5)`, `(3 4)`, … |
| 3 1 3 1 3 1 … | `(3)`, `(1 3)`, `(1 3)`, … |
| 0 −1 −2 −3 … | `(0)`, `(-1)`, `(-2)`, … |

Dos detalles salen de la tabla. El 2 repetido no corta la corrida, porque no decrecer admite
iguales. Y en el primer ciclo, el 1 del final de una vuelta y el 1 del principio de la siguiente
quedan en la misma corrida: el flujo no sabe de vueltas.

**El paso.** Cada corrida es una lista finita, y el resto de las corridas es otra vez el problema
entero, desde el elemento que cortó la corrida. Así que el flujo se arma con la primera corrida y la
promesa de las corridas del resto:

```scheme sin-ejecutar
(cons primera-corrida (delay (corridas-no-decrecientes resto)))
```

Para la primera corrida hay que recorrer el flujo desde la cabeza mientras cada elemento no sea
menor que el anterior. Un `let` con nombre lleva la corrida juntada hasta ahora, al revés (su último
elemento adelante, que es con el que se compara el siguiente), y el resto del flujo. Cuando la
cabeza del resto es menor, la corrida está completa: se da vuelta y se arma el par.

**Una corrida se conoce tarde.** Para dar la corrida `(4 6)` del flujo 4, 6, 2, … hay que ver el 2:
hasta no verlo, no se sabe si la corrida sigue. Pero no hace falta nada más, y Verificar lo prueba
con un flujo cuyo elemento siguiente al 2 es una división por cero.

**La versión que falla.** Pensada para listas, la primera idea tiene un caso para el final:

```scheme sin-ejecutar
(define (corridas-no-decrecientes s)
  (let juntando ((corrida (list (cabeza s))) (resto (cola s)))
    (cond ((null? resto) (list (reverse corrida)))
          ((< (cabeza resto) (car corrida))
           (cons (reverse corrida) (delay (corridas-no-decrecientes resto))))
          (else (juntando (cons (cabeza resto) corrida) (cola resto))))))
```

Con flujos infinitos, el caso del `'()` no se usa nunca, y además devuelve una lista común donde se
esperaba un flujo. El flujo no tiene final: se quita.

::: solucion 6-3-34
:::

**La suposición del enunciado.** Si el flujo deja de bajar, su última corrida es infinita, y
calcularla no termina: con los naturales, `(cabeza (corridas-no-decrecientes naturales))` es $\bot$.
No hay manera de arreglarlo, porque la corrida es una lista, y una lista es finita. Por eso el
enunciado pide que el flujo baje infinitas veces, como lo hace cualquier ciclo que no sea todo
creciente.

**Otras soluciones.** Con dos funciones, una para la primera corrida y otra para el flujo que queda
después de ella. Las dos recorren la misma corrida, una vez cada una, y las dos comparan cada
elemento con el que le sigue:

::: solucion 6-3-34 corrida-y-resto
:::

Es la manera de `primeros-mientras` del ejemplo 6-3-criba, con la condición sobre dos elementos
seguidos en lugar de uno. La solución principal recorre la corrida una sola vez.

**Lo que Verificar no ve.** Verificar compara listas de corridas: no ve cuántas veces se recorre
cada una.

**Referencias.** CS 61A, en Python, pide agrupar así un flujo; en listas, juntar los repetidos
seguidos es el problema 9 de L-99 (sección 3.5), y el ejercicio 6-3-36 cuenta los repetidos de un
flujo.

## Ejercicio 6-3-35 — ¿Es un flujo cíclico? {#ejercicio-6-3-35}

**Ejemplos primero.** Tres flujos con los mismos elementos, 1, 2, 1, 2, …, y uno con un tramo antes
del ciclo:

| Flujo | ¿Cíclico en la memoria? |
|---|---|
| `(define dos (cons 1 (delay (cons 2 (delay dos)))))` | sí: la cola de la cola de `dos` es `dos` |
| `(ciclo '(1 2))` | no: cada vuelta arma pares nuevos |
| `(mapa-flujo (lambda (x) x) dos)` | no: `mapa-flujo` arma un par nuevo por elemento |
| 1, 2, y después un ciclo de tres pares | sí: el tramo de antes no importa |

**Por qué `dos` vuelve a su propio par.** La promesa de la cola del segundo par devuelve el valor de
la variable `dos`, que es el primer par, y no una copia. Y `force` guarda el valor de cada promesa,
así que pedir dos veces la misma cola da el mismo par. Las dos cosas son de R5RS: `cons` arma un par
distinto de todos los demás, y `eq?` reconoce el mismo par.

**Por qué `ciclo` no.** `ciclo` vuelve a empezar llamando a `(vuelta l)`, que arma con `cons` un par
**nuevo**. Sus elementos se repiten, pero sus pares no: es un flujo infinito de pares distintos, y la
respuesta es `#f` con cualquier tope. Lo mismo pasa con los naturales del ejemplo 6-3-implicitos,
que están definidos a partir de sí mismos: `sumar-flujos` arma un par nuevo en cada posición. Que una
definición sea «a partir de sí misma» no la hace cíclica en la memoria; lo es cuando una promesa
devuelve un par ya armado.

**A. Recordando.** Se recorre el flujo con un `let` con nombre que lleva la lista de los pares
visitados y la cuenta. Tres casos: si la cuenta llegó al tope, la respuesta es `#f`; si el par
actual está entre los visitados, `#t`; si no, se agrega y se sigue por la cola. `memq` busca con
`eq?`, que es la comparación que hace falta: pregunta si es el mismo par, no si tiene los mismos
elementos.

**B. Dos punteros.** El ejercicio pide no guardar nada. Si el flujo tiene un ciclo, los dos punteros
terminan dentro de él, y adentro el rápido se acerca al lento un par en cada paso, así que lo alcanza
en a lo sumo tantos pasos como pares tiene el ciclo. Si no lo tiene, el rápido va siempre adelante, y nunca
están en el mismo par. En cada paso se avanza y después se compara: los dos empiezan en el mismo
par, y comparar antes de avanzar respondería `#t` siempre.

::: solucion 6-3-35
:::

**La versión que falla.** Comparar elementos en lugar de pares:

```scheme sin-ejecutar
(define (ciclico? s tope)
  (let recorrido ((s s) (vistos '()) (k 0))
    (cond ((= k tope) #f)
          ((memv (cabeza s) vistos) #t)
          (else (recorrido (cola s) (cons (cabeza s) vistos) (+ k 1))))))
```

responde `#t` para `(ciclo '(1 2))` y para cualquier flujo que repita un elemento, como 1, 2, 1, 3,
1, 4, …, que no es cíclico de ninguna manera. Que un elemento se repita no dice nada de lo que
sigue; que se repita el par, sí: desde ahí, todo se repite.

**El tope.** Sin el tope, ninguna de las dos funciones termina con un flujo que no es cíclico: es la
misma situación que buscar en un flujo un elemento que no está. Con el tope, `#f` quiere decir «no
se encontró un ciclo en los primeros pares», y un ciclo más largo, o que empieza más lejos, queda
sin ver. Saber si un flujo cualquiera es cíclico mirando solo sus valores no se puede: es comparar
dos flujos infinitos.

**Otras soluciones.** La búsqueda escrita con `eq?`, sin `memq`, y el método de Brent para la parte
B: el puntero quieto espera mientras el otro avanza, y salta adonde está el otro cada vez que este
dio una cantidad de pasos que es potencia de 2. Detecta el ciclo cuando la potencia pasa su largo:

::: solucion 6-3-35 brent
:::

**Lo que Verificar no ve.** Verificar prueba las respuestas, no la memoria que se usa: una parte B
que guardara los pares visitados daría lo mismo.

**Referencias.** CS 61A, en Python, pide decidir si un flujo es cíclico, primero recordando y
después con dos punteros; el método de los dos punteros se atribuye a Floyd. El ejemplo 6-3-flujos
mostró que `(eq? (cola unos) unos)` es `#t`, y el ejercicio 6-3-28 vuelve a la lista que se contiene
a sí misma.

## Ejercicio 6-3-36 — Longitudes de corridas de un flujo {#ejercicio-6-3-36}

**Ejemplos primero.**

| El flujo | Sus corridas codificadas |
|---|---|
| el ciclo de `a a b c c c` | `(a 2)`, `(b 1)`, `(c 3)`, `(a 2)`, … |
| el ciclo de `x y x` | `(x 1)`, `(y 1)`, `(x 2)`, `(y 1)`, `(x 2)`, … |
| `(flujo-de-lista '(a a b))` | `(a 2)`, `(b 1)`, y termina |
| `'()` | termina enseguida: `'()` |

En el segundo, la `x` del final de una vuelta y la del principio de la siguiente forman una sola
corrida.

**Los casos.** Como el flujo puede terminar, hay un caso para `'()`, que da `'()`. Si no, la primera
corrida empieza en la cabeza, y se cuenta cuántos de los que siguen son iguales a ella. La cuenta
termina en dos situaciones: el resto se acabó, o empieza con otro elemento. En las dos, la corrida
está contada, y el resultado es su codificación seguida de la promesa de las corridas del resto.
Como en el ejercicio 6-3-34, una corrida se conoce solo al ver el elemento que la corta, y no hace
falta mirar más allá.

**La versión que falla.** Sin preguntar si el resto se acabó,

```scheme sin-ejecutar
(let contando ((resto (cola s)) (cantidad 1))
  (if (equal? (cabeza resto) (cabeza s))
      (contando (cola resto) (+ cantidad 1))
      (cons (list (cabeza s) cantidad)
            (delay (longitudes-de-corridas resto)))))
```

funciona con los flujos infinitos, pero con uno finito llega a `(cabeza '())`, que es `(car '())`, y
da error en la última corrida. El orden de las preguntas importa: `(and (not (null? resto)) (equal?
(cabeza resto) (cabeza s)))` solo mira la cabeza cuando el resto no es vacío.

**B.** `lista-de-flujo` es la `copia` de listas de la sección 3.3 con `cabeza` y `cola` en lugar de
`car` y `cdr`: el caso `'()` y el caso del par. Solo termina con un flujo finito; con uno infinito,
su valor es $\bot$, y por eso el contrato dice «que termina en `'()`».

::: solucion 6-3-36
:::

**Otras soluciones.** Con dos funciones, como la alternativa del ejercicio 6-3-34: cuántos iguales a
la cabeza hay al principio, y el flujo desde el primero distinto. Y `lista-de-flujo` con un
acumulador y una vuelta al final:

::: solucion 6-3-36 corrida-y-resto
:::

**Lo que Verificar no ve.** Verificar no ve si la cuenta y el salto recorren la corrida una vez o
dos; tampoco si la parte B es recursiva de cola: con mil elementos, las dos terminan.

**Referencias.** Es la codificación de los problemas 10 y 13 de L-99, que la sección 3.5 resuelve
con listas, pasada a flujos: aquí la entrada puede no terminar, y la salida se entrega de a una
corrida. CS 61A, en Python, la pide con los mismos auxiliares entre listas y flujos.

## Ejercicio 6-3-37 — Reales computables {#ejercicio-6-3-37}

**Ejemplos primero.** Los primeros elementos de los dos reales del bloque:

| $k$ | 0 | 1 | 2 | 3 | 4 | cota del error, $1/2^k$ |
|---|---|---|---|---|---|---|
| `raiz-de-2` | 1 | 1 | 5/4 | 11/8 | 11/8 | |
| `numero-e` | 2 | 5/2 | 8/3 | 65/24 | 163/60 | |
| | | | | | | 1, 1/2, 1/4, 1/8, 1/16 |

La raíz de 2 es 1,41421…, y cada elemento de `raiz-de-2` es el extremo de abajo de un intervalo de
ancho $1/2^k$ que la contiene: está a menos de $1/2^k$. `numero-e` llega antes, porque el error de
la serie después del término $1/(k+1)!$ es menor que $2/(k+2)!$, que achica mucho más rápido que
$1/2^k$. Lo que se pide es la garantía, no la mejor aproximación posible.

**A. Un racional.** Un flujo con $q$ en todas las posiciones está a distancia 0: el flujo de `q`
repetido, como `unos`.

**B. Suma y diferencia.** Si $x_k$ e $y_k$ están cada uno a $1/2^k$ o menos, $x_k + y_k$ puede estar
a $2/2^k$: la garantía se pierde. Pero los de la posición $k+1$ están a $1/2^{k+1}$, y su suma, a

$$
\frac{1}{2^{k+1}} + \frac{1}{2^{k+1}} = \frac{1}{2^k}.
$$

Así que el elemento $k$ de la suma es $x_{k+1} + y_{k+1}$: se combinan las colas de los dos flujos,
posición por posición. La diferencia, igual, con la resta.

**C. El producto.** La cuenta del error es

$$
|xy - x_m y_m| \le |x|\,|y - y_m| + |y_m|\,|x - x_m| \le \frac{|x| + |y_m|}{2^m}.
$$

Como $x_0$ está a 1 o menos de $x$, $|x| \le |x_0| + 1$; por lo mismo, $|y| \le |y_0| + 1$ e $|y_m|
\le |y_0| + 2$. Con $c = |x_0| + |y_0| + 3$, el error de $x_m y_m$ es a lo sumo $c/2^m$. Si se elige
$s$ con $2^s \ge c$ y el elemento $k$ del producto es $x_{k+s}\,y_{k+s}$, el error queda en
$c/2^{k+s} \le 1/2^k$. El corrimiento $s$ se busca una vez, con los primeros elementos de los dos
factores.

**La versión que falla.** El producto posición por posición, sin correr nada,
`(multiplicar-flujos x y)`, da un flujo que converge al producto, pero sin la garantía: con dos
reales cercanos a 10, su elemento $k$ puede estar a unos $20/2^k$ de 100. Verificar lo
detecta con el producto de $-3$ por un real cercano a 10: sin corrimiento, el elemento $k$ queda a
$3/2^k$ de $-30$.

**D. La comparación.** $x_k$ e $y_k$ están a $1/2^k$ o menos de $x$ y de $y$. Si $y_k - x_k > 2/2^k$,
entonces $y - x > 0$: con lo que se sabe, $x < y$. Al revés, `mayor`. Si la diferencia es $2/2^k$ o
menos, esos elementos no alcanzan para decidir, y la respuesta es `cerca`.

::: solucion 6-3-37
:::

**Por qué no hay igualdad.** `cerca` no es `igual`. Si $x = y$, la comparación responde `cerca` en
todas las posiciones, pero si $x$ e $y$ difieren en una millonésima, también, hasta que $k$ es
bastante grande: con 0 y $1/1000$, en la posición 3 la respuesta es `cerca`, y en la 12, `menor`.
Para decidir que dos reales son iguales habría que mirar todas las posiciones, y eso no termina.
MacLennan lo dice así: las comparaciones entre reales computables no son computables, y lo que se
puede hacer es compararlos con una precisión dada, como hace `orden-aproximado`.

**Ambigüedad de la fuente.** MacLennan pide que $|x_m - x_n| < 1/m + 1/n$, con posiciones desde 1.
Aquí la garantía es $1/2^k$, que simplifica las cuentas: la suma corre una posición, y el producto,
las que haga falta. Las dos maneras representan los mismos reales.

**Otras soluciones.** Con las funciones de la sección: el racional como un flujo que se contiene a sí
mismo, la suma con `sumar-flujos` de las dos colas, la diferencia como la suma con el opuesto, y el
producto con `multiplicar-flujos`, con un corrimiento más generoso. Cada solución da otros elementos,
y las dos cumplen la garantía:

::: solucion 6-3-37 con-sumar-flujos
:::

**Lo que Verificar no ve.** Verificar prueba la garantía hasta la posición 12 con algunos reales;
no ve si se cumple en todas, que es lo que asegura la cuenta del error.

**Referencias.** MacLennan propone esta representación en el ejercicio 7.37, después de la serie de
la exponencial; el análisis con reales computables lo desarrolla en otro trabajo. Las sumas de
`numero-e` son las aproximaciones del ejercicio 6-3-30 en $x = 1$, corridas una posición.

## Ejercicio 6-3-38 — Concatenación y clausuras de lenguajes {#ejercicio-6-3-38}

**Ejemplos primero.** Con $X = \{x, yz\}$ y $U = \{u, v\}$, la concatenación tiene cuatro cadenas,
y con un lenguaje infinito, infinitas:

| Llamada | Cadenas, en el orden de la diagonal |
|---|---|
| $X \cdot U$ | `(x u)`, `(y z u)`, `(x v)`, `(y z v)`, y termina |
| $\emptyset \cdot U$ | ninguna: `'()` |
| $\{\varepsilon\} \cdot X$ | `(x)`, `(y z)`, y termina |
| $X \cdot \{\varepsilon, a, aa, \ldots\}$ | `(x)`, `(y z)`, `(x a)`, `(y z a)`, `(x a a)`, … |
| $\{a, b\}^+$ | `(a)`, `(b)`, `(a a)`, `(b a)`, `(a b)`, `(b b)`, `(a a a)`, … |
| $\{o\}^*$ | `()`, `(o)`, `(o o)`, `(o o o)`, … |

**La versión que falla.** La primera idea es la de `append`: todas las de $s_0$, después todas las
de $s_1$, y así.

```scheme sin-ejecutar
(define (concatenacion-de-lenguajes a b)
  (if (null? a)
      '()
      (concatenado-diferido
       (mapa-flujo (lambda (t) (append (cabeza a) t)) b)
       (delay (concatenacion-de-lenguajes (cola a) b)))))
```

Con `b` finito funciona. Con `b` infinito, las cadenas de $s_0$ no se acaban nunca, y `(x a)` con $x$
distinto del primero no aparece en ninguna posición: el flujo es infinito pero le faltan cadenas.
Es el problema de la unión del ejercicio 6-3-23, ahora en dos dimensiones: los pares $(i, j)$
forman una tabla infinita hacia abajo y hacia la derecha, y recorrerla por filas no sale de la
primera.

**La diagonal.** Los pares con $i + j = k$ son $k + 1$, una cantidad finita, y cada par $(i, j)$
está en la diagonal $i + j$. Recorriendo las diagonales una tras otra, cada cadena aparece después
de una cantidad finita de pasos:

$$
s_0t_0;\quad s_1t_0,\ s_0t_1;\quad s_2t_0,\ s_1t_1,\ s_0t_2;\quad \ldots
$$

`cadenas-de-la-diagonal` arma la lista de una diagonal: para cada $i$ de $k$ a $0$, busca la
posición $i$ de `a` y la $k - i$ de `b` con `desde-posicion`, y si alguna no existe (porque el
lenguaje es finito y es más corto), saltea el par. La concatenación pega las diagonales con
`concatenado-diferido`, y la siguiente queda prometida.

**Cuándo termina.** Si `a` tiene $m$ cadenas y `b` tiene $n$, la diagonal $k$ tiene algún par
cuando $k \le (m - 1) + (n - 1)$, y ninguno después. Las diagonales con pares van seguidas, desde la
0: por eso la primera vacía marca el final. Si alguno es infinito (y el otro no es vacío), ninguna
diagonal es vacía, y el flujo no termina. Si alguno es vacío, la diagonal 0 ya es vacía, y la
concatenación es `'()`.

::: solucion 6-3-38
:::

**Las clausuras.** $S^+$ son las cadenas de una o más de $S$: una de $S$, seguida de cero o más. Y
cero o más es $S^*$, que es la cadena vacía o una o más:

$$
S^+ = S \cdot S^*, \qquad S^* = \{\varepsilon\} \cup S^+
$$

Cada una se define con la otra, y hay que cuidar que la recursión quede demorada. Con
`lenguaje-opcional` del ejercicio 6-3-23, que recibe un flujo ya calculado, no termina:

```scheme sin-ejecutar
(define (clausura-de-kleene s)
  (lenguaje-opcional (clausura-positiva s)))
```

Para llamar a `lenguaje-opcional` hay que calcular su argumento, `(clausura-positiva s)`, que
llama a `concatenacion-de-lenguajes` con el argumento `(clausura-de-kleene s)`, que se calcula
antes de llamarla, y vuelve a empezar: nadie llega a armar un par. Escrita con su `delay` adentro,
`(cons '() (delay (clausura-positiva s)))`, la de Kleene arma su primer par sin calcular la
positiva, y la positiva solo pide de la de Kleene el par que la diagonal necesita.

**Cuánto trabajo hace.** La diagonal $k$ de $S \cdot S^*$ necesita las cadenas de $S^*$ hasta la
posición $k$, que salen de las diagonales anteriores de otra $S^+$, que a su vez llama a otra $S^*$.
Cada nivel vuelve a calcular lo que el de arriba ya tenía: la solución principal no comparte nada.
Con los tamaños de las pruebas no se nota; la primera alternativa lo arregla.

**Ambigüedades.** El enunciado deja libre el orden, y la concatenación puede repetir una cadena si
se arma de varias maneras: con $S = \{a, aa\}$, la cadena `(a a a)` aparece tres veces en $S^+$
(como $a \cdot a \cdot a$, $a \cdot aa$ y $aa \cdot a$). Si la cadena vacía está en $S$, $S^+$ la
tiene, y repetida sin fin: $\varepsilon$, $\varepsilon\varepsilon$, … Las clausuras del lenguaje
vacío son $\emptyset^+ = \emptyset$ y $\emptyset^* = \{\varepsilon\}$.

**Lo que Verificar no ve.** Las pruebas buscan cada cadena entre las primeras: `(b b b)` entre las
primeras 24 de $\{a, b\}^+$. La diagonal la da en la posición 13 y el intercalado de la segunda
alternativa, en la 20. Un orden justo pero muy desparejo, que diera mucho de un lado antes de
pasar al otro, podría ser correcto y no llegar a tiempo. Verificar tampoco ve si el flujo es justo:
ve unas cadenas, no todas.

**Otras soluciones.** $S^*$ definido a partir de sí mismo, $S^* = \varepsilon : S \cdot S^*$, como
los flujos de la sección: el mismo flujo de cadenas, en el mismo orden, sin calcular nada dos veces.
La positiva es su cola:

::: solucion 6-3-38 kleene-a-partir-de-si-misma
:::

Funciona porque la diagonal $k$ de $S \cdot S^*$ pide cadenas de $S^*$ de posiciones anteriores a
las que está armando: nunca fuerza la promesa que está cumpliendo.

Otro recorrido justo, el de los pares de SICP: $s_0t_0$, y después, intercaladas, las $s_0t$ de las
$t$ que siguen y la concatenación del resto de `a` con `b`. Usa la unión del ejercicio 6-3-23 para
intercalar, y da las mismas cadenas en otro orden:

::: solucion 6-3-38 por-intercalado
:::

**Referencias.** La diagonal es la manera de enumerar los pares de naturales que la solución del
ejercicio 6-3-31 compara con el intercalado. El orden de la diagonal es el que sugiere MacLennan; el
de la segunda alternativa, el de *Structure and Interpretation of Computer Programs*, sección 3.5.3.
`flujo-de-lista` y `concatenado-diferido` son del ejemplo 6-3-primera-solucion.

## Ejercicio 6-3-39 — Un árbol infinito de cadenas binarias {#ejercicio-6-3-39}

**Ejemplos primero.** Cada camino desde la raíz es una cadena: izquierda es 0, derecha es 1, y el
nodo al que llega el camino tiene esa cadena.

| Camino | Raíz del nodo |
|---|---|
| ninguno | `()` |
| izquierda | `(0)` |
| derecha | `(1)` |
| izquierda, derecha | `(0 1)` |
| derecha, derecha, izquierda | `(1 1 0)` |

```dot
digraph {
  node [shape=box];
  r [label="()"]; i [label="(0)"]; d [label="(1)"];
  ii [label="(0 0)"]; id [label="(0 1)"]; di [label="(1 0)"]; dd [label="(1 1)"];
  m1 [label="…", shape=plaintext]; m2 [label="…", shape=plaintext];
  m3 [label="…", shape=plaintext]; m4 [label="…", shape=plaintext];
  r -> i [label="0"]; r -> d [label="1"];
  i -> ii [label="0"]; i -> id [label="1"]; d -> di [label="0"]; d -> dd [label="1"];
  ii -> m1 [style=dashed]; id -> m2 [style=dashed]; di -> m3 [style=dashed]; dd -> m4 [style=dashed];
}
```

Las flechas punteadas son promesas que nadie forzó: el árbol existe hasta donde se lo pidió.

**La interfaz.** La de la sección 4.2 guarda `(r i d)`; aquí `i` y `d` son promesas, y los
selectores de los hijos las fuerzan. Quien usa el árbol nunca ve una promesa: pide un hijo y recibe
un árbol. El constructor recibe las promesas ya armadas, porque un procedimiento calcula sus
argumentos: si recibiera árboles, para armar un nodo habría que armar antes sus hijos, y los hijos
de sus hijos, sin fin.

**El mapa.** Es `mapa-flujo` con dos colas: la raíz transformada, y la promesa de cada hijo
transformado. No tiene caso base, porque no hay árbol vacío al que llegar.

**El árbol a partir de sí mismo.** La ecuación de MacLennan es

$$
B = \big(\,(),\ \textit{mapa}\,(0{:})\,B,\ \textit{mapa}\,(1{:})\,B\,\big)
$$

y se escribe tal cual, con `delay` en los hijos. Para ver por qué el nodo de «izquierda, derecha» es
`(0 1)`: el hijo izquierdo es el mapa de «poner un 0» sobre $B$; su hijo derecho es ese mismo mapa
sobre el hijo derecho de $B$, que es el mapa de «poner un 1» sobre $B$. La raíz es poner un 0
delante de poner un 1 delante de `()`: `(0 1)`.

::: solucion 6-3-39
:::

**La versión que falla.** Sin las promesas, con la interfaz de la sección 4.2:

```scheme sin-ejecutar
(define cadenas-binarias
  (crea-arbol '()
              (mapa-arbol (lambda (c) (cons 0 c)) cadenas-binarias)
              (mapa-arbol (lambda (c) (cons 1 c)) cadenas-binarias)))
```

Es el error de `(define unos (cons 1 unos))`: para armar el nodo, `crea-arbol` pide sus
argumentos, que piden el valor de `cadenas-binarias`, que todavía no tiene valor. Y aunque lo tuviera,
el mapa de un árbol sin fin no termina.

**El tipo y la firma.** `cadenas-binarias` es un `(arbol-infinito-de (lista-de natural))`,
y la firma del mapa es

```scheme sin-ejecutar
; firma: (a -> b) (arbol-infinito-de a) -> (arbol-infinito-de b)
```

la misma de `mapeo` sobre listas, con otro tipo de dato. A diferencia de `(arbol-de t)` de la
sección 4.2, el tipo no tiene un caso vacío: es una definición sin caso base, como la de los flujos.
Por eso ninguna función sobre él puede recorrerlo entero (no hay hojas donde parar), y por eso no
hay una cantidad de nodos ni una altura. Lo que sí se puede es seguir un camino de largo finito, o
recorrer un nivel.

**Lo que Verificar no ve.** Verificar no ve si `cadenas-binarias` está definido a partir de sí
mismo o con un generador: los nodos son los mismos. Tampoco ve si el árbol comparte lo que calcula:
con la ecuación, un nodo profundo se calcula aplicando mapas sobre mapas, y con el generador, cada
nodo se calcula una vez.

**Otras soluciones.** Como generador: cada nodo guarda la cadena del camino que lleva a él, y sus
hijos le agregan un 0 o un 1 al final. Es un árbol de iterados, con las dos funciones de agregar:

::: solucion 6-3-39 como-generador
:::

**El árbol de un juego.** `arbol-de-iterados` es la idea de Hughes en *Why Functional Programming
Matters*: el árbol de un juego tiene una posición en cada nodo y, como hijos, las posiciones a las
que se llega con una jugada. Se genera aplicando las jugadas una y otra vez, sin límite, y el
programa que elige la jugada recorre solo los niveles que necesita. Aquí, con dos «jugadas», `f` y
`g`; con la numeración $2n$ y $2n + 1$, los nodos quedan numerados nivel por nivel, como en un
montículo.

**Referencias.** La interfaz de los árboles binarios es la de la sección 4.2. El ejercicio 6-8-44
prueba por inducción que el camino lleva a la cadena del camino; el ejercicio 6-3-33 recorre, en
un flujo y largo por largo, cadenas de dos símbolos como estas.

## Ejercicio 6-3-40 — Reducciones parciales por la derecha {#ejercicio-6-3-40}

**Ejemplos primero.** Con `+` y `0` sobre `(4 7 2)`, los plegados de cada cola:

| Cola | Plegado por la derecha |
|---|---|
| `(4 7 2)` | $4 + (7 + (2 + 0)) = 13$ |
| `(7 2)` | $7 + (2 + 0) = 9$ |
| `(2)` | $2 + 0 = 2$ |
| `()` | $0$ |

El resultado es `(13 9 2 0)`: un elemento más que la lista, porque la vacía también es una cola.
Con `cons` y `'()`, el plegado de cada cola es la cola misma, y los acumulados son la lista de las
colas.

**Los casos.** La lista vacía tiene una sola cola, ella misma, y su plegado es `inicial`: el
resultado es `(list inicial)`, nunca `'()`. Por eso la firma dice `lista-no-vacia-de`.

**Diseño en cuatro pasos.** Con `(4 7 2)`:

1. **Un ejemplo:** el resultado es `(13 9 2 0)`.
2. **La estructura:** `(4 7 2)` es `4` seguido de `(7 2)`.
3. **El resultado del resto:** los acumulados de `(7 2)` son `(9 2 0)`.
4. **Cómo combinar:** el que falta es el plegado de la lista entera, $4 + 9$, y el 9 es el primero
   de los acumulados del resto. Se combina el primer elemento con el primero del resultado del
   resto, y se lo pone adelante.

El paso 4 es la clave: el plegado de toda la lista ya está casi calculado dentro del resultado del
resto. No hace falta plegar de nuevo.

::: solucion 6-3-40
:::

**La versión que repite el trabajo.** La definición, al pie de la letra, pliega cada cola desde
cero. Da lo mismo, pero hace una cantidad de pasos que crece como el cuadrado del largo: la primera
cola tiene $n$ elementos, la segunda $n - 1$, y así. Está entre las alternativas, porque pasa las
mismas pruebas:

::: solucion 6-3-40 plegando-cada-cola
:::

**Otras soluciones.** La recursión de la solución es un plegado por la derecha, cuyo acumulado es
la lista de acumulados: empieza en `(inicial)`, y cada elemento agrega uno adelante, combinándose con
el primero que ya está:

::: solucion 6-3-40 con-plegar-derecha
:::

**La tabla: ¿hay una versión para flujos?** No. Los acumulados por la izquierda empiezan por
`inicial` y siguen hacia adelante: cada uno usa el anterior y un elemento más del flujo, y por eso
el elemento $k$ se calcula mirando una cantidad finita del flujo. Por la derecha, el primer elemento
del resultado es el plegado de todo el flujo, y para empezar a combinar hace falta el final, que un
flujo infinito no tiene. No alcanza con que `f` no use su segundo argumento: Scheme calcula los
argumentos antes de llamar (sección 6.1), y el segundo es el plegado del resto, que tampoco termina.
En Haskell, que es perezoso, `scanr` sí da el primer elemento de una lista infinita cuando `f` no
mira el acumulado, pero con `+` tampoco termina.

**Ambigüedades.** MacLennan pide «reducciones parciales por la derecha» sin decir si llevan
`inicial`. Con `inicial` hay un acumulado por cada cola, la vacía incluida; sin él (el `scanr1` de
Haskell), la lista tiene que tener al menos un elemento, y el último acumulado es el último
elemento. El enunciado elige la versión con `inicial`, como `plegar-derecha`.

**Lo que Verificar no ve.** Verificar no ve si la solución pliega cada cola de nuevo: la alternativa
cuadrática pasa las pruebas, que son listas cortas.

**Referencias.** `plegar-derecha` es de la sección 5.6, y los acumulados por la izquierda, del
ejercicio 6-3-13. El texto de la sección, en la criba, adelanta por qué la versión parcial por la
derecha no existe para flujos.
