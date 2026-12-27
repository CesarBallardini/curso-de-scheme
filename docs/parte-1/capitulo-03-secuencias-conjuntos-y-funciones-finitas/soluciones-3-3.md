---
search: false
---

# Soluciones de la sección 3.3

Soluciones de los ejercicios de la sección «[3.3 Concatenar](./seccion-3-3.md)» del
[capítulo 3](./index.md): los ★ del texto y los de su [práctica](./practica-3-3.md), en el orden de
la práctica.

## Ejercicio 3-3-01 — Aplanar un nivel {#ejercicio-3-3-01}

**Ejemplos primero.** `(aplanada-un-nivel '((a b) (c) () (d e)))` es `(a b c d e)`;
`(aplanada-un-nivel '((1 2)))` es `(1 2)`; y `(aplanada-un-nivel '((x y) (z)))` es lo mismo que
`(concatenada '(x y) '(z))`.

**El caso base.** ¿Qué es la concatenación de **ninguna** lista? Tiene que ser un valor que no
cambie nada al concatenarlo con otra cosa, como el 0 en una suma de ningún número: el neutro de
`concatenada`, `'()`. Con cualquier otra respuesta, `(aplanada-un-nivel '((1 2)))`, que es
`(concatenada '(1 2) (aplanada-un-nivel '()))`, agregaría algo al final.

**El diseño en cuatro pasos**, con `(aplanada-un-nivel '((a b) (c) () (d e)))`:

1. El resultado esperado es `(a b c d e)`.
2. La lista es `(a b)` delante de `((c) () (d e))`.
3. Con el resto, `(aplanada-un-nivel '((c) () (d e)))` es `(c d e)`, y se acepta como dado.
4. Para llegar a `(a b c d e)` falta poner los elementos de `(a b)` delante de `(c d e)`: no con
   `cons`, que pondría la lista `(a b)` como un solo elemento y daría `((a b) c d e)`, sino con
   `concatenada`.

::: solucion 3-3-01
:::

**Ambigüedad.** El nombre dice «un nivel»: `(aplanada-un-nivel '((1 (2)) ((3 4))))` es
`(1 (2) (3 4))`, y las listas que estaban dos niveles adentro quedan como elementos. Aplanar a
cualquier profundidad es el problema 7 de L-99, en la sección 4.5.

**Otras soluciones.** `append`, de R5RS, acepta cualquier cantidad de listas, y `apply`, de la
sección 1.5, le pasa los elementos de `ll` como argumentos:

::: solucion 3-3-01 con-apply
:::

## Ejercicio 3-3-02 — ¿Capicúa? {#ejercicio-3-3-02}

**Ejemplos primero.** `(n e u q u e n)` al revés es `(n e u q u e n)`: capicúa. `(s a l t a)` al
revés es `(a t l a s)`: no lo es.

**Los casos.** No hace falta recursión nueva: la definición de capicúa ya dice qué comparar. Una
lista es capicúa si es **igual** a su reversa, y las dos listas se comparan con `equal?`, que mira
elemento por elemento. `eq?` no sirve: la reversa es una lista nueva, y `eq?` respondería `#f`
aunque fueran iguales.

::: solucion 3-3-02
:::

**Ambigüedades.** La lista vacía y la de un elemento son capicúas: al revés son la misma lista.
Los elementos que son listas no se dan vuelta: `((1 2) 3 (1 2))` es capicúa y `((1 2) 3 (2 1))` no,
porque su reversa empieza con `(2 1)`, que no es igual a `(1 2)`.

**Otras soluciones.** Sin dar vuelta la lista entera: comparar el primero con el último, y si son
iguales, seguir con lo que queda entre los dos. `ultimo` y `sin-ultimo` son las del ejercicio
3-2-10, y los dos casos base son las listas de cero y de un elemento, que no tienen un primero y
un último distintos:

::: solucion 3-3-02 por-las-puntas
:::

Esta versión deja de mirar en cuanto encuentra dos puntas distintas, pero cada `ultimo` y cada
`sin-ultimo` recorre lo que queda de la lista: con una lista capicúa hace, más o menos, tantos pasos
como la primera, cuya `reversa` recorre con `con-ultimo` lo que lleva armado por cada elemento. La
primera solución es la misma idea que el `capicua?` de números del ejercicio 1-8-30, que comparaba un
número con el que tiene sus cifras al revés.

## Ejercicio 3-3-03 — ¿cons, list o concatenada? {#ejercicio-3-3-03}

**Cómo se responde.** Cada constructor recibe algo distinto, y eso decide:

- `cons` recibe **un elemento y una lista**: agrega uno adelante;
- `list` recibe **elementos**, los que sean, y devuelve una lista con uno por argumento;
- `concatenada` recibe **dos listas**, y devuelve sus elementos juntos.

Escritas como firmas, como en la sección 2.4: `cons` es `a (lista-de a) -> (lista-de a)`;
`concatenada` es `(lista-de a) (lista-de a) -> (lista-de a)`. Para agregar `sal` al final hay que
usar `concatenada` con la lista `(sal)`, no con el símbolo: el símbolo no es una lista.

::: solucion 3-3-03
:::

**Cajas y punteros.** El resultado de `(concatenada compras extras)` tiene dos pares nuevos, copias
de los de `compras`, y termina en los pares de `extras`, que no se copian:

```dot cajas
digraph {
  { rank=same; c1 c2 }
  { rank=same; r1 r2 e1 e2 }
  compras [shape=plaintext, label="compras"]
  resultado [shape=plaintext, label="resultado"]
  extras [shape=plaintext, label="extras"]
  c1 [label="<car> |<cdr> "]
  c2 [label="<car> |<cdr> ⏚"]
  r1 [label="<car> |<cdr> "]
  r2 [label="<car> |<cdr> "]
  e1 [label="<car> |<cdr> "]
  e2 [label="<car> |<cdr> ⏚"]
  yerba1 [shape=plaintext, label="yerba"]
  pan1 [shape=plaintext, label="pan"]
  yerba [shape=plaintext, label="yerba"]
  pan [shape=plaintext, label="pan"]
  queso [shape=plaintext, label="queso"]
  dulce [shape=plaintext, label="dulce"]
  compras -> c1 [dir=forward]
  resultado -> r1 [dir=forward]
  extras -> e1 [dir=forward]
  c1:cdr:c -> c2
  r1:cdr:c -> r2
  r2:cdr:c -> e1
  e1:cdr:c -> e2
  c1:car:c -> yerba1
  c2:car:c -> pan1
  r1:car:c -> yerba
  r2:car:c -> pan
  e1:car:c -> queso
  e2:car:c -> dulce
}
```

**El segundo argumento no se revisa.** `concatenada` nunca pregunta si `l2` es una lista: la deja
en el lugar de la vacía final. Por eso `(concatenada compras 'sal)` no da un error, sino un par con
punto, `(yerba pan . sal)`, que no es una lista. `append` se comporta igual: el informe R5RS dice
que su último argumento puede ser cualquier valor (sección 6.3.2). El primero, en cambio, se
desarma con `car` y `cdr`, y tiene que ser una lista: con `sal` o con `(1 . 2)`, `car` termina
recibiendo algo que no es un par.

## Ejercicio 3-3-04 — Trazas de la concatenación {#ejercicio-3-3-04}

**Cómo se responde.** Todas las filas de una misma traza valen lo mismo: cada paso reemplaza una
expresión por otra de igual valor. Hay que reconocer qué ecuación se aplica en cada paso:

- si la primera lista es vacía, `(concatenada '() l2)` se reemplaza por `l2`;
- si no, `(concatenada (cons x r) l2)` se reemplaza por `(cons x (concatenada r l2))`.

::: solucion 3-3-04
:::

**Ecuaciones como reglas.** Leídas de izquierda a derecha, las dos ecuaciones son **reglas de
reescritura**: alcanza con ellas para calcular cualquier concatenación, sin saber nada más de
Scheme. La sección 6.5 vuelve sobre esta manera de evaluar.

## Ejercicio 3-3-05 — Agregar al final, con y sin append {#ejercicio-3-3-05}

**Con `concatenada`.** Agregar dos elementos al final es concatenar la lista con la lista de esos
dos, en ese orden: `(list x y)`.

**Sin `concatenada`.** `cons` solo agrega adelante, y adelante de la lista dada vuelta está el
final de la original. El plan, con `(do re)`, `mi` y `fa`:

1. `(reverse '(do re))` es `(re do)`;
2. adelante, primero `mi` y después `fa`: `(cons 'fa (cons 'mi '(re do)))` es `(fa mi re do)`;
3. `(reverse '(fa mi re do))` es `(do re mi fa)`.

El orden del paso 2 es el punto delicado: el último en agregarse adelante es el último de la lista
final. Con `(cons x (cons y …))` el resultado terminaría en `fa mi`.

::: solucion 3-3-05
:::

**Lo que Verificar no ve.** Si `con-dos-al-final-sin-concatenar` usa `append` o `concatenada`: las
pruebas solo miran el valor.

**Otras soluciones.** `con-ultimo`, del ejercicio 1-8-11, dos veces: primero `x`, después `y`.
Agregar al final, de una manera o de otra, recorre la lista entera:

::: solucion 3-3-05 con-con-ultimo
:::

## Ejercicio 3-3-06 — Partir en dos {#ejercicio-3-3-06}

**Ejemplos primero.** `(partida-en-dos '(a b c d e) 2)` es el par de `(a b)` y `(c d e)`. El
intérprete lo escribe `((a b) c d e)`: el `car` es la lista `(a b)`, y el `cdr`, que es una lista,
se escribe sin punto, como el resto de una lista. Con `car` y `cdr` se recupera cada parte.

**Los casos.** Dos datos, como en `primeros`: si `n` es 0 o la lista se acabó, la primera parte es
vacía y la segunda es lo que queda, `(cons '() l)`.

**El diseño en cuatro pasos**, con `(partida-en-dos '(a b c d e) 2)`:

1. El resultado esperado es el par de `(a b)` y `(c d e)`.
2. La lista es `a` delante de `(b c d e)`, y `n` es 2.
3. Con el resto y `n - 1`, `(partida-en-dos '(b c d e) 1)` es el par de `(b)` y `(c d e)`.
4. La segunda parte es la misma; a la primera le falta `a` adelante. Como el resultado del paso 3
   se usa dos veces, se nombra con `let`, y se arma un par nuevo.

::: solucion 3-3-06
:::

**Lo que Verificar no ve.** Si se usó `length` o `list-tail`, o si la lista se recorre dos veces:
las pruebas solo miran el valor.

**Otras soluciones.** Con `primeros` y `sin-los-primeros`, de los ejercicios 3-2-08 y 1-8-49. Es
más corta, pero recorre el principio de la lista dos veces, una para cada parte, que es justo lo
que el enunciado pide evitar:

::: solucion 3-3-06 dos-funciones
:::

## Ejercicio 3-3-07 — Intercalar {#ejercicio-3-3-07}

**Ejemplos primero.** `(intercalada '(1 2 3) '(a b c))` es `(1 a 2 b 3 c)`; con
`(1 2 3 4 5)` y `(a b)`, `(1 a 2 b 3 4 5)`: cuando `(a b)` se acaba, `3 4 5` van al final.

**Los casos.** Dos listas, cada una vacía o un `cons`: cuatro combinaciones.

- `a` vacía: lo que queda es `b`, sea cual sea;
- `b` vacía (y `a` no): lo que queda es `a`;
- las dos con elementos: el primero de `a`, el primero de `b`, y la intercalación de los dos restos.

Con las dos vacías, la primera cláusula responde `b`, que es `'()`: no hace falta otra. La versión
del barajado, en la sección, solo tenía la primera pregunta, y con largos distintos falla: con `a`
más larga, pide el `car` de `b` vacía.

::: solucion 3-3-07
:::

**Otras soluciones.** La de los argumentos cambiados, de la actividad de la sección: en cada llamada,
la lista que acaba de dar un elemento pasa al segundo lugar. Con una sola pregunta, por la primera,
resuelve también los largos distintos:

::: solucion 3-3-07 por-turnos
:::

## Ejercicio 3-3-08 — Anteponer a cada lista {#ejercicio-3-3-08}

**Ejemplos primero.** `(antepuesto-a-cada-una 'a '((b c) () (d)))` es `((a b c) (a) (a d))`.

**Los casos.** La recursión va sobre la lista de listas: para la vacía, ninguna lista, `'()`; para
un `cons`, la primera lista con `x` adelante, `(cons x (car ll))`, delante del resultado para el
resto. Hay dos `cons` en el caso recursivo, y hacen cosas distintas: el de adentro agrega `x` a una
lista; el de afuera agrega esa lista nueva al resultado.

::: solucion 3-3-08
:::

**Para qué sirve.** Las permutaciones de la sección 3.6 (ejercicio 3-6-45) y los prefijos y
sufijos (3-6-34) se escriben con esta función, y también las combinaciones de k elementos, que
llegan con la abstracción, en la sección 5.2: las que incluyen a un elemento son las del resto con
ese elemento antepuesto. En el capítulo 5 la función se escribe con `map`.

## Ejercicio 3-3-09 — Invertir el sentido de una frase {#ejercicio-3-3-09}

**Ejemplos primero.** `(yo odio los lunes)` da `(pero otros aman los lunes)`. La respuesta tiene tres
partes: el comienzo fijo `(pero otros)`, el verbo opuesto, y el resto de la frase después del verbo,
`(los lunes)`.

**Los huecos.** El primer argumento de `concatenada` es una lista, y el comienzo fijo lo es:
`'(pero otros)`. El segundo argumento es la lista que sigue: el verbo opuesto delante del resto. El
verbo es el segundo elemento de la frase, `(car (cdr frase))`, y el resto empieza después,
`(cdr (cdr frase))`.

::: solucion 3-3-09
:::

**Por qué `cons` y no `concatenada` para el verbo.** El verbo opuesto es un símbolo, un solo
elemento, y se agrega adelante del resto: `cons`. El comienzo `(pero otros)` es una lista de dos
elementos, y se pone delante con `concatenada`. Con `cons`, la respuesta empezaría con la lista
`(pero otros)` como un elemento: `((pero otros) aman los lunes)`.

## Ejercicio 3-3-10 — Cerrar un polígono {#ejercicio-3-3-10}

**Ejemplos primero.** El triángulo `((0 0) (4 0) (4 3))` tiene tres lados: de `(0 0)` a `(4 0)`, de
`(4 0)` a `(4 3)`, y el que lo cierra, de `(4 3)` a `(0 0)`.

**`segmentos`.** Cada segmento une un punto con el siguiente, así que la recursión mira dos
elementos a la vez. Una lista de un punto no tiene segmentos: ese es el caso base, y no la vacía.
Para dos o más puntos, el segmento de los dos primeros va delante de los segmentos del resto, que
empieza en el segundo punto: cada punto intermedio está en dos segmentos.

**Las dos maneras de cerrar.** `segmentos` no cierra el polígono; para que lo haga, el primer punto
tiene que aparecer otra vez, al final:

- `lados` agrega el primero al final con `con-ultimo`, y el lado que cierra queda último;
- `lados-desde-el-ultimo` pone el último adelante con `cons`, y el lado que cierra queda primero.

::: solucion 3-3-10
:::

**Ambigüedad.** Las dos dan los mismos lados, en otro orden; para un dibujo da igual, pero las
pruebas comparan listas, y por eso el enunciado fija el orden de cada una. Las dos recorren el
polígono una vez antes de armar los lados: `con-ultimo` para llegar al final, y `ultimo` para
encontrarlo.

## Ejercicio 3-3-11 — Cruzar prefijos {#ejercicio-3-3-11}

**Ejemplos primero.** Con `(1 2 3 4 5)`, `(a b c d)` y 2: los prefijos son `(1 2)` y `(a b)`, y
los restos, `(3 4 5)` y `(c d)`. La primera lista nueva es el prefijo de la segunda seguido del
resto de la primera, `(a b 3 4 5)`; la segunda, `(1 2 c d)`.

**Sin recursión nueva.** Las cuatro partes salen de `primeros` y `sin-los-primeros`, y se juntan de
a dos con `concatenada`. El resultado es una lista de dos listas, armada con `list`.

::: solucion 3-3-11
:::

**Ambigüedad.** Si una lista tiene menos de `n` elementos, `primeros` devuelve la lista entera y
`sin-los-primeros` la vacía, así que se intercambia lo que hay. Una prueba comprueba que cruzar dos
veces devuelve las listas originales, también en ese caso.

## Ejercicio 3-3-12 — Concatenaciones capicúas {#ejercicio-3-3-12}

**Las dos funciones.** `concatenacion-capicua?` es la composición de las dos funciones dadas:
primero se aplana, después se pregunta. `todas-capicuas?` es el molde «buscar» de la sección 3.2,
buscando un contraejemplo: en cuanto una lista no es capicúa, `#f`; si ninguna falla, `#t`. Para la
vacía, `#t`: no hay ninguna lista que no lo sea, como en `todos-positivos?` del ejercicio 3-2-06.

::: solucion 3-3-12
:::

**Las dos preguntas son distintas.** En `((a b) (c) (b a))`, ninguna parte es capicúa salvo `(c)`,
pero la concatenación `(a b c b a)` lo es; en `((o s o) (a n a))`, las dos partes lo son, y la
concatenación `(o s o a n a)` no. Una no implica la otra.

## Ejercicio 3-3-13 — Frases al revés {#ejercicio-3-3-13}

**Cómo se responde.** `reverse` invierte el orden de los **elementos** de una lista, y no entra en
ellos. La pregunta en cada fila es cuántos elementos tiene la lista y cuáles son.

::: solucion 3-3-13
:::

**Una lista de palabras y una lista de una frase.** `(hoy es lunes)` tiene tres pares, uno por
palabra; `("hoy es lunes")` tiene un solo par, cuyo `car` es la cadena entera. Dar vuelta una lista
de un elemento la deja igual:

```dot cajas
digraph {
  { rank=same; p1 p2 p3 f1 }
  palabras [shape=plaintext, label="(hoy es lunes)"]
  frase [shape=plaintext, label="(\"hoy es lunes\")"]
  p1 [label="<car> |<cdr> "]
  p2 [label="<car> es|<cdr> "]
  p3 [label="<car> |<cdr> ⏚"]
  f1 [label="<car> |<cdr> ⏚"]
  hoy [shape=plaintext, label="hoy"]
  lunes [shape=plaintext, label="lunes"]
  cadena [shape=plaintext, label="\"hoy es lunes\""]
  palabras -> p1 [dir=forward]
  frase -> f1 [dir=forward]
  p1:cdr:c -> p2
  p2:cdr:c -> p3
  p1:car:c -> hoy
  p3:car:c -> lunes
  f1:car:c -> cadena
}
```

Para dar vuelta las letras hay que convertir la cadena en una lista de caracteres, con
`string->list`, y volver con `list->string`.

## Ejercicio 3-3-14 — Un tramo {#ejercicio-3-3-14}

**Ejemplos primero.** De `(a b c d e f g)`, de la 3 a la 5: `(c d e)`. De la 4 a la 4: `(d)`.

**Con las dos funciones dadas.** Antes de la posición `i` hay `i - 1` elementos: sin ellos, la lista
empieza en el de la posición `i`. De ahí, el tramo son los primeros `k - i + 1`. Con 3 y 5:
`(sin-los-primeros 2 notas)` es `(c d e f g)`, y sus primeros 3, `(c d e)`.

**La versión que falla.** Sin la pregunta por `i > k`:

```scheme sin-ejecutar
(define (tramo l i k)
  (primeros (+ (- k i) 1) (sin-los-primeros (- i 1) l)))

(tramo '(a b c d e f g) 5 3)   ; ⇒ (e f g)
```

Con `i` igual a 5 y `k` igual a 3, la cantidad es -1, y `primeros`, que solo se detiene en 0 o en la
vacía, nunca llega a 0: sigue hasta el final de la lista. El enunciado pide la vacía.

::: solucion 3-3-14
:::

**Ambigüedades.** El problema 18 de L-99 cuenta desde 1 y no dice qué hacer fuera de rango; el
enunciado elige la vacía si `i > k` y cortar en el final si `k` pasa el largo, las dos
respuestas a las preguntas que deja MacLennan.

**Otras soluciones.** En una sola recursión: mientras `i` es mayor que 1, se saltea el primero
bajando `i` y `k`; desde ahí se toman elementos bajando solo `k`, hasta que `i > k`:

::: solucion 3-3-14 una-recursion
:::

## Ejercicio 3-3-15 — Rotar {#ejercicio-3-3-15}

**Un lugar.** A la izquierda, el primero pasa al final: el resto concatenado con la lista del
primero. A la derecha, el último pasa adelante: `cons` del último y la lista sin el último.

**`n` lugares.** Rotar `n` lugares a la izquierda es partir la lista después de los primeros `n` y
juntar las partes al revés: con `(a b c d e f g h)` y 3, las partes son `(a b c)` y `(d e f g h)`, y
el resultado, `(d e f g h a b c)`.

**`n` negativo o grande.** Rotar tantos lugares como elementos deja la lista igual, así que solo
importa el resto de dividir `n` por el largo. `modulo`, de la sección 1.2, tiene el signo del
divisor: `(modulo -2 8)` es 6, y rotar 6 a la izquierda en una lista de 8 es rotar 2 a la derecha.
Una sola cuenta resuelve los dos casos.

::: solucion 3-3-15
:::

**Ambigüedad.** Con la lista vacía, el largo es 0 y `modulo` dividiría por cero: la vacía se
responde aparte. Con `remainder` en lugar de `modulo`, `(remainder -2 8)` es -2, y `partida-en-dos`
con -2 no llega nunca a 0: devolvería la lista entera como primera parte.

## Ejercicio 3-3-16 — Llevar al frente {#ejercicio-3-3-16}

**Ejemplos primero.** `(llevado-al-frente 'c '(a b c d c))` es `(c a b d c)`: la primera `c` pasa
adelante, y la segunda queda en su lugar.

**Con las funciones dadas.** Si `x` está, la respuesta es `x` delante de la lista sin su primera
aparición: `sin-primero` hace el trabajo de reconstruir lo anterior. Si no está, la lista queda
igual.

::: solucion 3-3-16
:::

**Por qué la pregunta.** Sin `pertenece?`, un valor que no está aparecería adelante igual:
`(cons 'z (sin-primero 'z '(a b)))` es `(z a b)`.

**Otras soluciones.** En una sola pasada. Si el primero es `x`, la lista ya está bien. Si no, se
resuelve el resto, y se mira si su resultado empieza con `x`: si es así, `x` vino del resto, y el
primero va detrás de él; si no, `x` no estaba, y el primero queda adelante:

::: solucion 3-3-16 una-pasada
:::

## Ejercicio 3-3-17 — Reemplazar un tramo {#ejercicio-3-3-17}

**Ejemplos primero.** En `(do re mi fa sol la)`, el tramo de `re` a `fa` es `(re mi fa)`, y
reemplazado por `(x y)` queda `(do x y sol la)`.

**Los huecos.** `pa` y `pb` son las posiciones, desde 0. Como pueden venir en cualquier orden, el
tramo empieza en la menor y termina en la mayor: `min` y `max`. Lo de antes son los primeros
`desde` elementos; lo de después, lo que queda sin los primeros `hasta + 1`, porque el de la
posición `hasta` también se quita.

::: solucion 3-3-17
:::

**Un `let*`, no un `let`.** Cada nombre usa los anteriores: `desde` usa `pa` y `pb`, y `antes` usa
`desde`. `let*` los define en orden, uno después del otro (sección 1.7).

**Ambigüedad.** «Entre dos elementos» puede incluirlos o no; el enunciado los incluye. Para dejarlos,
`antes` serían los primeros `desde + 1` y `despues`, la lista sin los primeros `hasta`.

## Ejercicio 3-3-18 — De a dos, desde las puntas {#ejercicio-3-3-18}

**Ejemplos primero.** Con `(1 5 2 8 3 4)`: 1 + 4 = 5, queda `(5 2 8 3)`; 5 + 3 = 8, queda `(2 8)`;
2 + 8 = 10, queda `()`. La respuesta es `(5 8 10)`.

**Resolver primero una variante.** Con la precondición de que el largo es par, la función es
directa: para la vacía, `'()`; si no, la suma de las puntas delante de las sumas de lo que queda
entre ellas, que es `(sin-ultimo (cdr l))`. La función pedida solo agrega la pregunta por la
paridad, una vez, antes de empezar:

::: solucion 3-3-18
:::

**Ambigüedad.** La fuente pide un error con una cantidad impar; R5RS no trae una manera de provocar
uno propio, y el enunciado elige `#f`. La combinación también está fija: la suma. Con una función
recibida como argumento, en el capítulo 5, sirve cualquier otra.

**Otras soluciones.** Sin contar antes: la recursión descubre el elemento que sobra cuando llega a
una lista de uno, y el `#f` sube sin cambios por todas las llamadas. Cada llamada tiene que mirar
qué devolvió la de abajo antes de usarlo:

::: solucion 3-3-18 sin-length
:::

## Ejercicio 3-3-19 — El texto de un editor {#ejercicio-3-3-19}

**`cadena-de-caracteres`.** Es la plantilla con cadenas en lugar de listas: la de la vacía es `""`,
el neutro de `string-append`, y para un `cons`, la cadena de un carácter, `(string (car cs))`, se
pega delante de la del resto.

**El texto.** Los caracteres anteriores al cursor están al revés: `(#\a #\l #\o #\h)` es «hola».
Dados vuelta y seguidos de los posteriores, dan el texto en orden.

::: solucion 3-3-19
:::

**Por qué al revés.** El editor guarda así los caracteres para que escribir y borrar en el cursor
sea agregar o quitar **adelante** de la primera lista, con `cons` y `cdr`, sin recorrer nada. El
precio se paga una sola vez, al mostrar el texto. El ejercicio 4-1-29 arma el editor completo.

**Otras soluciones.** Sin dar vuelta y concatenar: cada carácter de la primera lista, el más
cercano al cursor primero, se pasa adelante de la segunda, como si el cursor retrocediera de a un
lugar. `pasados` es la idea de `invertida`, la reversa con acumulador de la sección 3.7:

::: solucion 3-3-19 de-a-uno
:::

Y con las primitivas de R5RS, `list->string`, `append` y `reverse`:

::: solucion 3-3-19 con-primitivas
:::

## Ejercicio 3-3-20 — En líneas {#ejercicio-3-3-20}

**Ejemplos primero.** `(el mate esta listo y caliente)` con `(2 3 1)`: la primera línea lleva 2,
`(el mate)`; la segunda, 3 de lo que queda, `(esta listo y)`; la tercera, `(caliente)`.

**Los casos.** La recursión va sobre las cantidades, no sobre las palabras: sin cantidades, no hay
líneas. Con una cantidad, `partida-en-dos` separa la primera línea del resto de las palabras, y el
resto se reparte con las cantidades que quedan. La precondición asegura que las palabras se acaban
justo con las cantidades.

::: solucion 3-3-20
:::

**Para qué sirve.** El formateo de párrafos de la sección 5.9 decide cuántas palabras entran en cada
línea, y después las reparte con esta función.

## Ejercicio 3-3-21 — Extremos iguales {#ejercicio-3-3-21}

**Ejemplos primero.** En `(4 1 2 3 1 5 2)`: desde el 4 no hay ningún tramo, porque el 4 no se
repite; desde el 1, el más largo es `(1 2 3 1)`; desde el 2, `(2 3 1 5 2)`. El más largo de todos es
el del 2.

**Partir el problema.** La sugerencia lo divide en dos:

- el más largo **que empieza en el primero**: termina en la **última** aparición del primero en el
  resto, o no existe;
- el más largo de toda la lista: el más largo entre el del primero y la respuesta para el resto,
  que ya cubre todos los demás puntos de partida.

**La última aparición.** `cola-desde` encuentra la primera aparición. Con el resto dado vuelta, la
primera aparición es la última del resto, y la cola desde ahí, dada vuelta otra vez, es el tramo que
va del segundo elemento hasta esa aparición. Con `(1 2 3 1)` y el primero, 1: el resto al revés es
`(1 3 2)`, la cola desde el 1 es `(1 3 2)`, y al derecho, `(2 3 1)`; con el 1 adelante, `(1 2 3 1)`.

::: solucion 3-3-21
:::

**Ambigüedad.** Con dos tramos igual de largos, el enunciado elige el que empieza antes:
`el-mas-largo` prefiere su primer argumento cuando empatan, y su primer argumento es el tramo que
empieza en el primer elemento, antes que todos los del resto. Con `>` en lugar de `>=`, ganaría el
que empieza después.

## Ejercicio 3-3-22 — Sustituir un patrón {#ejercicio-3-3-22}

**Ejemplos primero.** En `(a b c a b)`, el patrón `(a b)` aparece al principio y al final:
reemplazado por `(x)`, queda `(x c x)`.

**Los casos.** Tres, como en `sin-primero` de la sección 3.2:

- la vacía: nada que reemplazar;
- la lista **empieza** con el patrón (`prefijo?`): la lista nueva va adelante, y se sigue después
  del patrón, salteando tantos elementos como tiene;
- si no: el primero se queda, y se sigue con el resto.

::: solucion 3-3-22
:::

**Ambigüedades.** Con `(a a a)` y el patrón `(a a)`, hay dos apariciones que se solapan. Recorriendo
de izquierda a derecha y salteando el patrón reemplazado, se reemplaza la primera, y con la lista
nueva `(b)` queda `(b a)`. Y lo que se acaba de poner no se vuelve a revisar: reemplazar `(a)` por
`(a a)` termina, porque la búsqueda sigue después del patrón, no adentro de lo nuevo. Un patrón
vacío, en cambio, sería prefijo de todo, y la búsqueda no avanzaría nunca: por eso la precondición.

## Ejercicio 3-3-23 — El misterio de dos listas {#ejercicio-3-3-23}

**Cómo se responde.** Cada resultado se lee de afuera hacia adentro. `(1 2 (3 4))` es una lista de
tres elementos: los dos de `a` y, como uno solo, `b`. «Los elementos de `a`» sugiere `concatenada`,
y «`b` como un elemento» sugiere envolverla con `list`.

::: solucion 3-3-23
:::

**Qué pares de listas revelan más.** Con `a` igual a `(1 2)` y `b` igual a `(3 4)`, dos respuestas
distintas pueden coincidir: `(concatenada a (list b))` y `(list 1 2 b)` dan lo mismo con ese par,
pero la segunda tiene números fijos y falla con cualquier otro `a`. Por eso `resultados` prueba
también con una lista vacía de cada lado: con `a` vacía, todo lo que se hizo con los elementos de
`a` desaparece, y lo que se hizo con `a` entera deja un `()` a la vista. Las listas vacías y las
listas de un elemento son las que más distinguen a `cons`, `list` y `concatenada`. Es la idea de
«Elegir los ejemplos», en la sección 2.8: los ejemplos que valen son los que separan una versión
correcta de una equivocada.

**Lo que Verificar no ve.** Si el cuerpo usa exactamente dos constructores: solo compara los
valores.

## Ejercicio 3-3-24 — Insertar en varias posiciones {#ejercicio-3-3-24}

**Ejemplos primero.** `(insertados-en '(x y) '(a b c d) '(1 3))`: `x` va antes de `b`, que está en
la posición 1, y `y` antes de `d`, en la 3. El resultado es `(a x b c y d)`.

**El problema de las posiciones.** Si se inserta primero `x`, la lista queda `(a x b c d)`, y la
posición 3 ya no es la de `d` sino la de `c`. Las posiciones se refieren a la lista original, y
cada inserción corre las que vienen después.

**Insertar primero los de atrás.** Una inserción solo corre lo que está a su derecha. Si se insertan
primero los valores de las posiciones mayores, las menores quedan en su lugar. La recursión lo hace
sola: `(insertados-en (cdr valores) l (cdr posiciones))` inserta todos menos el primero, y después
se inserta el primero, cuya posición es la menor.

::: solucion 3-3-24
:::

**Otras soluciones.** En una sola pasada, con un contador de la posición en la lista original, con
`let` con nombre (sección 1.8). Si el próximo valor va en la posición actual, se lo pone y la lista
no avanza; si no, pasa un elemento de la lista y el contador sube:

::: solucion 3-3-24 una-pasada
:::

## Ejercicio 3-3-25 — Partir en palabras y volver {#ejercicio-3-3-25}

**Ejemplos primero.** `(3 1 0 4 0 0 5)` tiene tres ceros, y da cuatro palabras:
`((3 1) (4) () (5))`. `(7 8 9)`, sin ceros, da una sola, `((7 8 9))`.

**La vacía es una palabra vacía.** Para que la ida y vuelta valga **siempre**, cada lista tiene que
dar al menos una palabra, porque `unidas` no puede devolver `'()` a partir de ninguna palabra sin un
caso especial. `(palabras '())` es `(())`: una palabra vacía. Así, `(palabras '(0))` es `(() ())`,
y n ceros dan n + 1 palabras.

**`palabras`, en cuatro pasos**, con `(palabras '(3 1 0 4))`:

1. El resultado esperado es `((3 1) (4))`.
2. La lista es `3` delante de `(1 0 4)`.
3. `(palabras '(1 0 4))` es `((1) (4))`, aceptada como dada.
4. El 3 no es un separador: se agrega **a la primera palabra** del resultado, no como palabra nueva.
   Con un 0, en cambio, empieza una palabra nueva y vacía adelante.

**`unidas`.** La inversa: una sola palabra se devuelve como está; con más, la primera, un 0 y la
unión del resto.

::: solucion 3-3-25
:::

**La otra vuelta.** `(palabras (unidas ws))` es `ws` solo si ninguna palabra de `ws` tiene un 0 y
`ws` no es vacía: `(unidas '((1 0 2)))` es `(1 0 2)`, y sus palabras son `((1) (2))`.

## Ejercicio 3-3-26 — ¿Una sublista, también adentro? {#ejercicio-3-3-26}

**Ejemplos primero.** `(b c)` está en `(a b c d)`, en el primer nivel, y en `(a (x b c) d)`, dentro
del segundo elemento. No está en `(a b x c)`: sus elementos aparecen, pero no seguidos.

**Los casos.** En cada lugar de la lista hay tres posibilidades:

- el patrón empieza aquí (`prefijo?`): `#t`;
- la lista se acabó: `#f`;
- si no, se busca **adentro** del primer elemento, si es una lista, y si ahí no está, en el resto.

La búsqueda adentro es la novedad: la función se llama con `(car l)` además de con `(cdr l)`, y por
eso llega a cualquier profundidad. Es la recursión sobre árboles de la sección 4.5.

::: solucion 3-3-26
:::

**Ambigüedad.** `((a) b)` no contiene `(a b)`: `a` está un nivel más adentro que `b`, y un tramo
tiene que estar todo en una misma lista.

**Otras soluciones.** Las tres cláusulas como una fórmula con `or` y `and`:

::: solucion 3-3-26 con-or
:::
