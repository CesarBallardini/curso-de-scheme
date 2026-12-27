---
search: false
---

# Soluciones de la sección 3.2

Soluciones de los ejercicios de la sección «[3.2 Seleccionar elementos](./seccion-3-2.md)» del
[capítulo 3](./index.md): el ★ del texto y los de su [práctica](./practica-3-2.md), en el orden de la
práctica.

## Ejercicio 3-2-01 — Quitar el k-ésimo {#ejercicio-3-2-01}

**Ejemplos primero.** Con `(do re mi fa)`: sin el 2, `(do mi fa)`; sin el 1, `(re mi fa)`; sin el 4,
`(do re mi)`.

**Los casos.** Hay dos datos, la lista y `k`, como en `n-esimo`. La precondición dice que `k` está
entre 1 y el largo, así que la lista nunca llega vacía mientras queda algo por quitar, y alcanza con
preguntar por `k`:

- si `k` es 1, el que se quita es el primero: queda `(cdr l)`;
- si no, el que se quita está en el resto, en la posición `k - 1`.

**El diseño en cuatro pasos**, con `(sin-el-k-esimo '(do re mi fa) 2)`:

1. El resultado esperado es `(do mi fa)`.
2. La lista es `do` delante de `(re mi fa)`.
3. Sobre el resto, con `k - 1`, `(sin-el-k-esimo '(re mi fa) 1)` es `(mi fa)`, y se acepta como
   dado.
4. Para llegar a `(do mi fa)` falta poner `do` adelante: `(cons (car l) …)`.

**La versión que pierde los anteriores.** Si en el paso 4 se devuelve directamente lo que da el
resto, pasa lo mismo que con la primera `sin-primero` de la sección:

```scheme sin-ejecutar
(define (sin-el-k-esimo l k)
  (cond ((= k 1) (cdr l))
        (else (sin-el-k-esimo (cdr l) (- k 1)))))

(sin-el-k-esimo '(do re mi fa) 3)   ; ⇒ (fa): se perdieron do y re
```

Con el `cons` que guarda el primero a la vuelta:

::: solucion 3-2-01
:::

**Ambigüedades.** El problema 20 de L-99 cuenta desde 1, como `k-esimo` de la sección 1.8; con la
convención de `list-ref`, `(sin-el-k-esimo '(do re mi fa) 2)` quitaría `mi`. Otra: si `k` está fuera
de la lista, esta versión termina en `(cdr '())` o en `(car '())`, un error. Agregar
`((null? l) '())` como primera cláusula haría que devuelva la lista entera sin avisar; la
precondición deja claro que no es un uso previsto.

**Otras soluciones.** *The Little Schemer* escribe la misma función con un predicado `uno?`, que nombra
la pregunta del caso base:

::: solucion 3-2-01 con-uno
:::

Y por composición: los que van antes del k-ésimo son los primeros `k - 1` (ejercicio 3-2-08), y los
que van después, la lista sin sus primeros `k`, que es `list-tail`. `append` los junta:

::: solucion 3-2-01 con-append
:::

Esta versión recorre el principio de la lista dos veces, una para `primeros` y otra para
`list-tail`, y la recursiva una sola.

## Ejercicio 3-2-02 — Buscar con or y con cond {#ejercicio-3-2-02}

**Cómo se responde.** Cada fila es una búsqueda: se recorre la lista de izquierda a derecha
comparando cada elemento con el buscado, con `equal?`, hasta encontrarlo o llegar al final. Hay que
mirar **qué es** cada elemento: en `((tala) ombu)`, el primero es una lista, no el símbolo `tala`.

::: solucion 3-2-02
:::

**Las dos versiones.** Con la vacía, las dos responden `#f` en la primera cláusula. Con un `cons`,
la versión con `cond` responde `#t` si el primero es `x`, y si no, lo que responda el resto. El `or`
hace la misma cuenta: si `(equal? (car l) x)` es verdadero, vale `#t`; si no, vale lo que vale la
segunda parte, la búsqueda en el resto. Por eso las dos dan siempre lo mismo, y también hacen las
mismas llamadas. La de `or` es más corta; la de `cond` muestra un caso por línea, y por eso se
escribe primero.

**La traza.** Las dos últimas filas de la tabla son los pasos de `(pertenece? 'ombu arboles)`:

```text
(pertenece? 'ombu '(ceibo tala ombu))
= (pertenece? 'ombu '(tala ombu))
= (pertenece? 'ombu '(ombu))
= #t
```

Ninguna llamada deja trabajo pendiente: la respuesta de la última es la de todas.

## Ejercicio 3-2-03 — list-ref de dos maneras {#ejercicio-3-2-03}

**`n-esimo`.** Es la función de la sección, con la precondición de que `n` está dentro de la lista:
si `n` es 0, el primero; si no, el de la posición `n - 1` del resto.

**`n-esimo-o-menos-uno`.** Sin precondición, la lista puede acabarse antes. De los cuatro casos de
dos datos, los dos de la lista vacía responden lo mismo, -1, y van primero:

::: solucion 3-2-03
:::

**Ambigüedad.** -1 es una buena señal de «no hay» si la lista no puede tener a -1 como elemento. En
`(n-esimo-o-menos-uno '(3 -1 4) 1)`, el -1 es el elemento, y no se distingue de la respuesta «no
hay». Es el mismo problema que el `#f` de `n-esimo-o-falso` en la sección.

**Lo que Verificar no ve.** Si se usó `list-ref`: las pruebas comparan con ella.

**Otras soluciones.** Con un auxiliar que avanza `n` colas y después toma el `car`. El auxiliar es
`sin-los-primeros` del ejercicio 1-8-49, sin el caso de la vacía, escrito como `define` interno: solo
`n-esimo` lo usa.

::: solucion 3-2-03 con-auxiliar
:::

## Ejercicio 3-2-04 — Trazas de la selección {#ejercicio-3-2-04}

**Cómo se responde.** Para cada llamada, se baja la lista y el número a la vez, contando: con 3, se
saltean tres elementos y se toma el cuarto. Las filas 2 a 4 son exactamente esos pasos, y todas
valen lo mismo.

::: solucion 3-2-04
:::

**La cantidad de llamadas.** Cada llamada baja `n` en uno, y la última es la que tiene `n` en 0: son
`n + 1` llamadas. El largo de la lista no influye, siempre que alcance; si no alcanza, la llamada
que recibe la vacía pide su `car`, si `n` llegó a 0, o su `cdr`, si no, y da un error.

## Ejercicio 3-2-05 — Pertenencia en otros datos {#ejercicio-3-2-05}

**Un carácter en una cadena.** Una cadena no es una lista, y `pertenece?` pide una lista. `string->list`
la convierte: `(string->list "mate")` es `(#\m #\a #\t #\e)`, y la pregunta pasa a ser si el carácter
pertenece a esa lista.

**Una pelota en una lista.** `pertenece?` compara con `equal?`, que mira dos listas elemento por
elemento: una pelota armada de nuevo con los mismos datos es igual a la de la lista. No hace falta
escribir nada más que la llamada.

::: solucion 3-2-05
:::

**`member`, `memv` y `memq`.** Las tres primitivas buscan como `cola-desde` de la sección, y difieren
en la igualdad: `equal?`, `eqv?` y `eq?`. Una pelota armada de nuevo es `equal?` a la de la mesa, pero
no es **el mismo objeto**: `eq?` responde `#f`. En cambio, `(car mesa)` es la pelota de la lista
misma, y `memq` la encuentra. La sección 3.6 vuelve sobre las cuatro igualdades.

## Ejercicio 3-2-06 — Alguno, todos, el primero que cumple {#ejercicio-3-2-06}

**Ejemplos primero.** `(alguno-par? '(3 8 5))` es `#t`; `(todos-positivos? '(3 0 5))` es `#f`;
`(primer-par '(3 8 5 2))` es 8; y con un marco de 10 por 5, el primer rectángulo de
`((4 3) (12 2) (9 9))` que no entra es `(12 2)`.

**Tres respuestas distintas para la vacía.** Las cuatro funciones son el molde «buscar», y lo que
cambia más es el caso base:

- ¿algún elemento par en la vacía? No hay ninguno: `#f`;
- ¿todos positivos en la vacía? No hay ninguno que no lo sea: `#t`. Es el neutro de `and`, como 0 es
  el de la suma (sección 3.4);
- el primer par de la vacía no existe: `#f`, como en `primer-mayor`.

`todos-positivos?` busca **un contraejemplo**: en cuanto encuentra un elemento que no es positivo,
responde `#f` sin mirar el resto.

**El rectángulo.** `primero-que-no-entra` necesita una pregunta sobre un rectángulo, `entra?`, que
mira sus dos medidas. Con ella aparte, la función sobre la lista tiene la forma de `primer-mayor`:

::: solucion 3-2-06
:::

**Ambigüedad.** ¿Entra un rectángulo de exactamente 10 por 5 en un marco de 10 por 5? La solución
dice que sí (`<=`), y una prueba lo comprueba.

**Otras soluciones.** Los dos predicados como fórmulas booleanas. «Alguno» es «no es vacía, y el
primero es par **o** alguno del resto lo es»; «todos» es «es vacía, **o** el primero es positivo y
todos los del resto lo son»:

::: solucion 3-2-06 con-or-y-and
:::

## Ejercicio 3-2-07 — La posición desde 0 {#ejercicio-3-2-07}

**Ejemplos primero.** `(indice 'c '(a b c d))` es 2; `(indice 'a '(a b c))` es 0.

**El diseño en cuatro pasos**, con `(indice 'c '(a b c d))`:

1. El resultado esperado es 2.
2. La lista es `a` delante de `(b c d)`.
3. En el resto, `(indice 'c '(b c d))` es 1.
4. En la lista entera, todo está un lugar más adelante: `(+ 1 …)`.

Y el caso base: si el primero es el buscado, su posición es 0. No hay caso para la vacía, porque la
precondición asegura que el buscado aparece antes de que la lista se acabe.

::: solucion 3-2-07
:::

**Si no está, o si se repite.** Con un valor que no está, la recursión llega a la vacía y pide su
`car`: un error. `posicion`, de la sección 1.8, elige otra cosa: devuelve `#f`. En esta versión no se
puede agregar `((null? l) #f)` sin más, porque el `#f` volvería a una suma pendiente, `(+ 1 #f)`, que
también es un error: para devolver `#f` hay que preguntar antes de sumar, o llevar el índice como
argumento, como hace `posicion`. Si el valor se repite, la búsqueda se detiene en la primera
aparición, y esa es la posición que se devuelve.

**Otras soluciones.** Con `let` con nombre y el índice como argumento, como `posicion`: la suma se
hace al bajar, y la última llamada ya tiene la respuesta.

::: solucion 3-2-07 con-let-con-nombre
:::

## Ejercicio 3-2-08 — Los primeros n {#ejercicio-3-2-08}

**Ejemplos primero.** `(primeros 2 '(a b c d))` es `(a b)`; `(primeros 0 '(a b c d))` es `()`;
`(primeros 9 '(a b c d))` es `(a b c d)`.

**Los casos.** Dos datos que bajan juntos. Si `n` es 0, no se toma ninguno: `'()`. Si la lista se
acabó, no hay más que tomar: `'()`. Si no, el primero va al resultado, delante de los primeros
`n - 1` del resto. Una primera versión que olvida la vacía:

```scheme sin-ejecutar
(define (primeros n l)
  (if (= n 0)
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

(primeros 9 '(a b c d))   ; ⇒ error: car de la vacía
```

Funciona mientras la lista alcanza; el enunciado pide que con una lista corta se devuelva entera, y
para eso falta la pregunta por la vacía. Las dos condiciones que devuelven `'()` se juntan en un
`or`:

::: solucion 3-2-08
:::

**Ambigüedad.** Con `n` mayor que el largo, `take` de Haskell devuelve la lista entera, y `take` de la
biblioteca SRFI-1 de Scheme da un error. El enunciado elige la primera, que es la que hace
`sin-los-primeros` del ejercicio 1-8-49 en el caso simétrico: los dos juntos siempre rearman la
lista, y una prueba lo comprueba con `append`.

**Otras soluciones.** Con `cond`, un caso por línea:

::: solucion 3-2-08 con-cond
:::

## Ejercicio 3-2-09 — Tomar mientras {#ejercicio-3-2-09}

**Ejemplos primero.** `(pares-del-principio '(2 8 3 4))` es `(2 8)`: el 4 es par, pero ya pasó el 3.

**Los casos.** Para la vacía, `'()`. Para un `cons`, si el primero cumple, va al resultado delante del
prefijo del resto; si no cumple, **se termina**: `'()`, sin mirar lo que sigue. Esa última cláusula
es la diferencia con quedarse con todos los que cumplen, el molde «filtrar» de la sección 3.5, que
seguiría con el resto.

`divide?` nombra la pregunta «`d` divide a `n`», que usan las otras dos:

::: solucion 3-2-09
:::

**Lo que se repite.** Las tres funciones son la misma, con otra pregunta en la segunda cláusula. El
capítulo 5 escribe una sola, `tomar-mientras`, que recibe la pregunta como argumento.

## Ejercicio 3-2-10 — El último y todos menos el último {#ejercicio-3-2-10}

**Ejemplos primero.** `(ultimo '(a b c))` es `c`, y `(sin-ultimo '(a b c))` es `(a b)`.

**El caso base no es la vacía.** El último de una lista de un elemento es ese elemento. La lista de
un elemento se reconoce porque su `cdr` es la vacía: `(null? (cdr l))`. Es la pregunta de
`ultimo-par`, de la sección 1.8, que devolvía el par en lugar del elemento.

**`sin-ultimo`** tiene el mismo caso base, que devuelve `'()`, y el caso recursivo reconstruye lo
anterior, como `sin-primero`: el primero va delante de lo que queda del resto sin su último.

::: solucion 3-2-10
:::

**Por qué no vale para la vacía.** La vacía no tiene último. Si se llama `(ultimo '())`, la primera
pregunta pide `(cdr '())`, un error. HtDP lo dice en el contrato: el argumento es una lista **no
vacía**, otra definición de datos, con caso base en la lista de un elemento (sección 3.4).

**Lo que Verificar no ve.** Si se usaron solo `null?`, `car`, `cdr` y `cons`: `(car (reverse l))` da
el mismo valor y pasa.

## Ejercicio 3-2-11 — Insertar en una posición {#ejercicio-3-2-11}

**Ejemplos primero.** `(insertado-en 'mi '(do re fa) 3)` es `(do re mi fa)`: `mi` queda en la
posición 3. Con 1, queda adelante; con 3 en una lista de dos, al final.

**Los casos.** Si `k` es 1, el nuevo va adelante de toda la lista: `(cons x l)`. Si no, el primero
queda donde está y el nuevo se inserta en el resto, en la posición `k - 1`. Es `sin-el-k-esimo` con
otro caso base: allí se quitaba el primero, aquí se pone uno delante.

::: solucion 3-2-11
:::

**Por qué no hace falta preguntar por la vacía.** Con `k` igual al largo más uno, la recursión llega
a la vacía justo cuando `k` vale 1, y `(cons x '())` pone el nuevo al final. La precondición evita el
resto de los casos.

**Otras soluciones.** Una función a partir de la otra: insertar en la posición `k` contando desde 1
es insertar en la `k - 1` contando desde 0.

::: solucion 3-2-11 una-con-la-otra
:::

## Ejercicio 3-2-12 — Reemplazar el n-ésimo {#ejercicio-3-2-12}

**Ejemplos primero.** `(reemplazado-en '(rojo verde azul) 1 'blanco)` es `(rojo blanco azul)`.

**Los casos.** Si `n` es 0, el primero se cambia: el nuevo va delante del resto, `(cons x (cdr l))`.
Si no, el primero queda, delante del resto con el reemplazo en la posición `n - 1`. Es la familia de
esta sección completa: `n-esimo` devuelve el elemento, `sin-el-k-esimo` lo quita, `insertado-en`
agrega uno y `reemplazado-en` lo cambia, y las cuatro bajan un número y una lista juntos.

::: solucion 3-2-12
:::

**Nada cambia en la lista original.** `reemplazado-en` no modifica `l`: arma una lista nueva, que
comparte con `l` todo lo que está después de la posición `n`.

## Ejercicio 3-2-13 — ¿Qué devuelve member? {#ejercicio-3-2-13}

**Cómo se responde.** `member` devuelve la cola de la lista que empieza en la primera aparición del
buscado, o `#f`. Para predecir, se busca el elemento y se copia desde él hasta el final.

::: solucion 3-2-13
:::

**Los resultados posibles.** Una lista de tres elementos tiene tres colas que empiezan en un
elemento: la lista entera, la de los dos últimos y la del último. `member` devuelve una de ellas, o
`#f`. La vacía, que también es una cola, no aparece nunca: si `member` llegó a ella, no encontró nada.

## Ejercicio 3-2-14 — Frecuencia cardíaca {#ejercicio-3-2-14}

**De minutos a posiciones.** La medición del minuto 0 está en la posición 0, la del minuto 10 en la
posición 1, la del 20 en la 2: la posición es `m / 10`. Como `m` es múltiplo de 10, `quotient` da
ese número exacto.

**Hasta el minuto m.** Las mediciones de los minutos 0 a `m` son las de las posiciones 0 a `m / 10`:
`m / 10 + 1` mediciones. Contar una de menos es el error más común:

```scheme sin-ejecutar
(define (mediciones-hasta m)
  (primeros (quotient m 10) mediciones))

(mediciones-hasta 20)   ; ⇒ (72 76): falta la del minuto 20
```

::: solucion 3-2-14
:::

**Ambigüedad.** ¿Qué es «hasta el minuto m»: con la medición de `m` o sin ella? El enunciado dice
«los dos incluidos», y la última prueba lo comprueba: la última de las mediciones hasta `m` es la del
minuto `m`. El promedio de estas mediciones es el ejercicio 3-4-07.

## Ejercicio 3-2-15 — La palabra del medio {#ejercicio-3-2-15}

**Ejemplos primero.** Con cinco palabras, la del medio es la tercera, en la posición 2. Con cuatro,
hay dos del medio, las de las posiciones 1 y 2, y se pide la primera, la 1.

**La posición.** Se buscan las posiciones con los ejemplos:

| Largo | Posición | `(quotient (- largo 1) 2)` |
|---|---|---|
| 1 | 0 | 0 |
| 2 | 0 | 0 |
| 4 | 1 | 1 |
| 5 | 2 | 2 |
| 6 | 2 | 2 |

`(quotient largo 2)` acierta con los largos impares, pero con los pares da la segunda del medio: con
cuatro palabras, la posición 2. Restar 1 antes de dividir corrige los pares sin cambiar los impares.

::: solucion 3-2-15
:::

**Ambigüedad.** La oración vacía no tiene palabra del medio; el enunciado pide una lista no vacía.

## Ejercicio 3-2-16 — ¿Consecutivos? ¿Antes? {#ejercicio-3-2-16}

**`consecutivos?`.** Se mira de a **dos** elementos: el primero y el segundo. Si son `x` e `y`, la
respuesta es `#t`; si no, se sigue con el resto, que empieza en el segundo. Hace falta un caso base
más que en `pertenece?`: una lista de un elemento no tiene dos para mirar, y preguntar por
`(car (cdr l))` sería un error. Una primera versión sin esa cláusula:

```scheme sin-ejecutar
(define (consecutivos? x y l)
  (cond ((null? l) #f)
        ((and (equal? (car l) x) (equal? (car (cdr l)) y)) #t)
        (else (consecutivos? x y (cdr l)))))

(consecutivos? 'c 'a '(a b c))   ; ⇒ error: car de la vacía
```

Cuando llega a `(c)`, el primero es `c`, y el `and` pide el segundo, que no existe.

**`antes?`.** Se busca `a`; cuando aparece, la pregunta pasa a ser si `b` está **en lo que sigue**,
y eso es `pertenece?`. Si la lista se acaba sin encontrar `a`, `#f`.

::: solucion 3-2-16
:::

**Ambigüedades.** «Antes» puede querer decir «justo antes» (eso es `consecutivos?`) o «en algún lugar
antes»; `antes?` responde lo segundo. Con repetidos, la respuesta dependería de qué aparición se
mire: por eso el enunciado pide una lista sin repetidos.

**Otras soluciones.** `antes?` con `member`: la cola que empieza en `a`, y en su resto, `b`. El `if`
convierte el resultado de `member` en un booleano:

::: solucion 3-2-16 con-member
:::

## Ejercicio 3-2-17 — La próxima ciudad {#ejercicio-3-2-17}

**Lo que da `member`.** `(member 'parana '(rosario santa-fe parana cordoba))` es
`(parana cordoba)`: la próxima ciudad es el segundo elemento de esa cola. Si la cola tiene un solo
elemento, la ciudad es la última del recorrido, y la que sigue es la primera.

::: solucion 3-2-17
:::

**Una llamada.** La solución llama a `member` una vez y nombra el resultado con `let`. Con dos
llamadas también se puede, pero se repite la búsqueda.

**Lo que Verificar no ve.** Cuántas veces se llama a `member`, o si se usa: una recursión escrita a
mano da los mismos valores.

## Ejercicio 3-2-18 — La estrategia del rencoroso {#ejercicio-3-2-18}

**Ejemplos primero.** Con `(traiciona traiciona coopera)`, las dos últimas jugadas del rival fueron
traiciones: `traiciona`. Con `(traiciona coopera traiciona)`, la anterior a la última fue cooperar:
`coopera`.

**Los casos.** Hay que mirar las dos primeras jugadas de la historia, y para eso la historia tiene
que tener dos. En la primera ronda, la historia es vacía, y en la segunda tiene una jugada: en los
dos casos, `coopera`. Después, se miran las dos primeras.

::: solucion 3-2-18
:::

**Ambigüedad.** ¿Qué hace la estrategia antes de tener dos jugadas para mirar? El enunciado dice que
coopera salvo que haya dos traiciones, así que, sin dos jugadas, coopera.

**Otras soluciones.** Con `primeros` del ejercicio 3-2-08, que con una historia corta devuelve la
historia entera: se comparan las dos primeras jugadas con la lista `(traiciona traiciona)`.

::: solucion 3-2-18 con-primeros
:::

## Ejercicio 3-2-19 — Los primos de una lista {#ejercicio-3-2-19}

**`primos-de`.** Para la vacía, `'()`. Para un `cons`, si el primero es primo, va delante de los
primos del resto; si no, se saltea y quedan los primos del resto. Es el molde «filtrar», que la
sección 3.5 presenta con nombre, y la diferencia con «tomar mientras» (3-2-09) está en la última
cláusula: aquí, uno que no cumple no detiene la recursión.

**Argumentos sueltos.** Con `(define (f . numeros) …)`, de la sección 1.5, todos los argumentos llegan
juntos en la lista `numeros`. `primos-de-los-argumentos` solo tiene que pasársela a `primos-de`. En
`primos-entre-cotas`, los dos primeros argumentos son obligatorios y los demás van a la lista:

::: solucion 3-2-19
:::

**`apply`.** Si los números ya están en una lista, `apply` los pasa como argumentos sueltos: una
prueba hace `(apply primos-entre-cotas 10 20 '(11 12 13 23))`, que es
`(primos-entre-cotas 10 20 11 12 13 23)`.

## Ejercicio 3-2-20 — Buscar en una lista ordenada {#ejercicio-3-2-20}

**Ejemplos primero.** `(pertenece-ordenada? 6 '(2 5 7 11))` es `#f`, y se sabe al llegar al 7: como
la lista crece, todo lo que sigue es mayor que 7, y por lo tanto mayor que 6.

**Los casos.** Los de `pertenece?`, más uno: si el primero ya es mayor que el buscado, `#f`. El orden
de las preguntas importa: primero si es igual, después si es mayor.

::: solucion 3-2-20
:::

**Cómo comprueba una prueba que se detiene.** La última prueba usa una lista armada a propósito,
`(cons 2 (cons 9 'fin))`, que no termina en la vacía. Una búsqueda que se detiene en el 9 responde
`#f`; una que sigue llega a `fin` y pide su `car`, un error.

**Cuánto cuesta.** Sea $T(n)$ la cantidad de llamadas para una lista de $n$ elementos, en el peor
caso, cuando el buscado es mayor que todos. Cada llamada compara el primero con el buscado y llama
con una lista de $n - 1$: $T(0) = 1$ y $T(n) = 1 + T(n-1)$, de donde $T(n) = n + 1$, lo mismo que
`pertenece?`. Lo que se gana está en los casos en que el buscado no está y es menor que muchos
elementos: la búsqueda se detiene en el primero mayor, sin llegar al final. La sección 3.10 compara
las dos contando sus pasos.

## Ejercicio 3-2-21 — Desde una aparición, k más {#ejercicio-3-2-21}

**Por composición.** `member` hace la primera mitad del trabajo: `(member 'c '(a b c d e f))` es
`(c d e f)`, la lista que empieza en la aparición. De ella se toman `k + 1` elementos: el buscado y
los `k` que siguen. `primeros` ya resuelve el caso de una lista corta.

**El caso que falta.** Si el valor no está, `member` devuelve `#f`, y `(primeros 3 #f)` es un error:

```scheme sin-ejecutar
(define (tramo-desde x k l)
  (primeros (+ k 1) (member x l)))

(tramo-desde 'z 2 '(a b c))   ; ⇒ error: car de #f
```

El resultado de `member` se nombra con `let` y se pregunta por él:

::: solucion 3-2-21
:::

**Otras soluciones.** Sin `member`: la búsqueda escrita a mano, que cuando encuentra el valor devuelve
los primeros `k + 1` desde ahí.

::: solucion 3-2-21 recursiva
:::

## Ejercicio 3-2-22 — Posiciones pares e impares {#ejercicio-3-2-22}

**Repartir cartas.** Se reparte un mazo `(a b c d e)` a dos personas: la primera carta para Ana, la
segunda para Beto, la tercera para Ana. Ana se queda con `(a c e)`, las posiciones impares, y Beto con
`(b d)`. Después de dar la primera carta, el resto del mazo se reparte **empezando por Beto**: lo que
recibe Ana del resto son las posiciones pares del resto.

**Dos funciones que se llaman.** Eso da la definición:

- las de posiciones impares de una lista son su primero, delante de las de posiciones **pares** del
  resto;
- las de posiciones pares de una lista son las de posiciones **impares** del resto.

Cada una llama a la otra con una lista más corta, así que las dos terminan. Es la recursión mutua de
`par?` e `impar?` de la sección 1.8.

::: solucion 3-2-22
:::

**Otras soluciones.** `en-posiciones-impares` sola, saltando de a dos elementos: el primero, y
después las posiciones impares de la lista sin los dos primeros. Necesita un caso base más, la lista
de un elemento, porque `(cdr (cdr l))` pide que haya dos:

::: solucion 3-2-22 de-a-dos
:::

El ordenamiento por mezcla de la sección 3.6 usa `repartidas` para partir una lista en dos mitades.

## Ejercicio 3-2-23 — Cuántas palabras entran {#ejercicio-3-2-23}

**Ejemplos primero.** Con `("el" "sol" "sale" "tarde")`: «el sol» ocupa 6 caracteres; «el sol
sale», 11. En un ancho de 10 entran dos palabras; en uno de 11, tres.

**La primera palabra es distinta.** Cada palabra después de la primera necesita un espacio delante; la
primera, no. Por eso hay dos funciones: `cuantas-entran` pone la primera, si cabe, y le pasa a un
auxiliar lo que queda de la línea; el auxiliar, `cuantas-siguen`, cobra a cada palabra su largo más
uno. Las dos se detienen en la primera palabra que no cabe: lo que sigue no se mira, aunque sea más
corto, porque las palabras van en orden.

::: solucion 3-2-23
:::

**Otras soluciones.** Un recurso: si se imagina un espacio también delante de la primera palabra, todas
pagan lo mismo, y alcanza con dar al auxiliar un carácter más de ancho.

::: solucion 3-2-23 un-espacio-de-mas
:::

## Ejercicio 3-2-24 — El volumen de una página {#ejercicio-3-2-24}

**Ejemplos primero.** Con los inicios `(1 320 615 900)`, la página 400 está en el volumen 2, que va de
la 320 a la 614; la 615 ya es del volumen 3; y la 1200, del 4, el último, que no tiene fin.

**Los casos.** Se mira el inicio del volumen **siguiente**. Si no hay siguiente, la página está en el
primero de la lista que queda. Si la página es menor que el inicio del siguiente, también. Si no, la
página está en algún volumen del resto, y su número es uno más que el que da la lista sin el primer
volumen.

::: solucion 3-2-24
:::

**Lo que se cuenta.** El `(+ 1 …)` de la vuelta es el de `indice` (3-2-07): cada volumen que se
saltea suma uno. El primer inicio nunca se compara; la precondición dice que la página no es anterior
a él.

## Ejercicio 3-2-25 — Cadenas que no son prefijo {#ejercicio-3-2-25}

**`prefijo?`.** `a` es prefijo de `b` si `b` empieza con `a`: si se cortan de `b` tantos caracteres
como tiene `a`, se obtiene `a`. `substring` corta, pero si `a` es más larga que `b` el corte no
existe y da un error; por eso la pregunta por los largos va primero, en el `and`, que no evalúa la
segunda parte si la primera es falsa.

**Dos recorridos.** `prefijo-de-alguna?` es el molde «buscar» sobre la segunda lista. `no-prefijos`
recorre la primera, y para cada cadena hace un recorrido completo de la segunda: dos recursiones
anidadas, cada una en su función. Con las cadenas que son prefijo se hace lo de `primos-de`: se
saltean.

::: solucion 3-2-25
:::

**Ambigüedad.** ¿Es una cadena prefijo de sí misma? Con esta definición, sí: `(prefijo? "mate"
"mate")` es `#t`. Y la cadena vacía es prefijo de cualquiera.
