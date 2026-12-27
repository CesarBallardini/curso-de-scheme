---
search: false
---

# Soluciones de la sección 1.3

Soluciones de los ejercicios de la sección «[1.3 Datos compuestos](./seccion-1-3.md)» del [capítulo 1](./index.md): los
dieciocho de la [práctica](./practica-1-3.md), primero los cuatro marcados con ★. Cada bloque de
solución con código tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio; el
de un ejercicio de «predecir el valor» muestra su tabla con el valor de cada fila.

Casi todas las respuestas salen de tres reglas de la sección:

- las dos reglas del par: `(car (cons a b)) = a` y `(cdr (cons a b)) = b`, sean `a` y `b` lo que
  sean;
- una lista de n elementos son n pares encadenados por el cdr, y el cdr del último es `()`;
- el intérprete escribe cada par como `(car . cdr)`, pero omite el punto y los paréntesis cuando el
  cdr es otro par, y omite el cdr cuando es `()`.

Cuando una estructura confunde, conviene dibujar su diagrama de cajas y punteros antes de responder.

## Ejercicio 1-3-01 — Listas anidadas con cons {#ejercicio-1-3-01}

### Parte A

**Ejemplos primero.** El enunciado da una lista ya armada: `(el mate amargo)` tiene tres elementos,
y se arma con tres `cons`, uno por elemento, con `'()` al final:

```text
(cons a (cons b (cons c '())))
⇒ (el mate amargo)
```

**El método.** Para cada lista pedida se mira primero el nivel de afuera: cuántos elementos tiene.
Con eso sale el esqueleto, un `cons` por elemento y `'()` al final. Después se reemplaza cada
elemento: si es un símbolo, por su nombre; si es una sublista, por otro esqueleto armado de la misma
manera.

**lista-1, `(el (mate amargo))`.** El nivel de afuera tiene dos elementos: `el` y la sublista
`(mate amargo)`. El esqueleto es `(cons E1 (cons E2 '()))`, con `E1` igual a `a`. La sublista tiene
dos elementos, así que `E2` es `(cons b (cons c '()))`. Un primer intento olvida la lista vacía de
la sublista:

```scheme
(define a 'el)
(define b 'mate)
(define c 'amargo)
(cons a (cons (cons b c) '()))
```

Vale `(el (mate . amargo))`: el segundo elemento es un par con punto, no una lista, porque su cdr
es `amargo` y no `()`. Con `(cons b (cons c '()))` en su lugar, el valor es el pedido.

**lista-2, `((el) mate (amargo))`.** Tres elementos: la lista `(el)`, el símbolo `mate` y la lista
`(amargo)`. Una lista de un elemento es un solo `cons` con `'()`: `(el)` es `(cons a '())`.

```text
(cons (cons a '()) (cons b (cons (cons c '()) '())))
```

**lista-3, `((el mate) (amargo))`.** Dos elementos, las listas `(el mate)` y `(amargo)`.

**lista-4, `(((el mate amargo)))`.** Un solo elemento, la lista `((el mate amargo))`, que a su vez
tiene un solo elemento, la lista `(el mate amargo)`. Son tres niveles: el `cons` de afuera envuelve
uno que envuelve la lista del enunciado.

```text
(cons (cons (cons a (cons b (cons c '()))) '()) '())
```

En cada caso, la cantidad de `cons` es la cantidad total de elementos, contando los de todas las
sublistas: lista-1 tiene 2 + 2 = 4; lista-4, 1 + 1 + 3 = 5.

### Parte B

Con `list`, cada lista se escribe como se lee: un `list` por cada par de paréntesis.
`(list (list a) b (list c))` es `((el) mate (amargo))`. Como dato citado, en cambio, no se pueden
usar los nombres. Un primer intento cita la expresión de la parte A:

```scheme
(define a 'el)
(define b 'mate)
(define c 'amargo)
'((a) b (c))
```

Vale `((a) b (c))`: la comilla no evalúa nada de lo que está adentro, así que `a` es el símbolo `a`
y no su valor. La lista citada tiene que escribir los símbolos mismos: `'((el) mate (amargo))`.

**Lo que Verificar no ve.** Las pruebas comparan cada lista con la que se arma con los `a`, `b` y `c`
que tenga el bloque. Si se cambia `(define a 'el)` por `(define a 'un)`, una lista citada en la
parte A deja de pasar, porque sigue diciendo `el`. Pero Verificar no distingue `cons` de `list`: la
restricción de usar solo `cons` la controla quien resuelve el ejercicio.

::: solucion 1-3-01
:::

## Ejercicio 1-3-02 — car y cdr de un cons {#ejercicio-1-3-02}

### Parte A

La parte A no pide calcular nada: las dos reglas del par dicen que `(car (cons x l))` es siempre
`x`, y que `(cdr (cons x l))` es siempre `l`. Cada fila se responde copiando los datos. Escritas
como dos igualdades, esas reglas son todo lo que hace falta saber de un par:

```text
(car (cons x l)) = x
(cdr (cons x l)) = l
```

Cualquier representación que cumpla las dos igualdades sirve como par. El capítulo 4 lo aprovecha:
un dato de varios campos (los montones de un juego, las partes de una fecha) se arma con `cons` y
se desarma con `car` y `cdr`, y quien lo usa solo necesita estas dos reglas.

| x | l | `(car (cons x l))` | `(cdr (cons x l))` |
|---|---|---|---|
| `'mate` | `'(dulce)` | `mate` | `(dulce)` |
| `'(yerba mate)` | `'(con azucar)` | `(yerba mate)` | `(con azucar)` |
| `'mate` | `'()` | `mate` | `()` |
| `'()` | `'()` | `()` | `()` |
| `3` | `4` | `3` | `4` |

Las dos últimas filas parecen trampas, pero no lo son. Con `x` y `l` vacías, `(cons x l)` es
`(())`, una lista cuyo único elemento es la lista vacía; su car es ese elemento, `()`, y su cdr es el
resto, también `()`. Con 3 y 4, `(cons 3 4)` es el par `(3 . 4)`, que no es una lista, pero las
dos reglas valen igual: `cons` acepta dos valores cualesquiera.

### Parte B

| Expresión | Valor | Por qué |
|---|---|---|
| `(cons 'x 'y)` | `(x . y)` | el cdr no es una lista: queda el punto |
| `(cons 'x '(y))` | `(x y)` | el cdr es la lista `(y)`: se agrega `x` al frente |
| `(cons (cons 1 2) (cons 3 4))` | `((1 . 2) 3 . 4)` | ver abajo |
| `(car (car '((a) b)))` | `a` | el car es `(a)`, y su car es `a` |
| `(cdr '(()))` | `()` | la lista tiene un elemento; el resto es vacío |
| `(car 5)` | error | 5 no es un par |
| `(cons 'a (list 'b 'c))` | `(a b c)` | `a` al frente de `(b c)` |
| `(list 'a (list 'b 'c))` | `(a (b c))` | dos elementos: `a` y la lista `(b c)` |
| `(car '())` | error | la lista vacía no es un par: no tiene car |
| `(cdr 'ombu)` | error | un símbolo no es un par: no tiene cdr |
| `(cdr (car '((ombu tala) ceibo)))` | `(tala)` | el car es `(ombu tala)`, y su cdr es `(tala)` |
| `(car (cdr (cdr '(ceibo (ombu) tala))))` | `tala` | dos cdr dejan `(tala)`, y su car es `tala` |

**La pregunta 13.** El par de afuera tiene car `(1 . 2)` y cdr `(3 . 4)`. El cdr es un par, así que
el intérprete omite su punto y sus paréntesis: en lugar de `((1 . 2) . (3 . 4))` escribe
`((1 . 2) 3 . 4)`. Las dos escrituras son el mismo dato, y las dos sirven como respuesta.

**Las preguntas 19 y 20.** `car` y `cdr` solo están definidos para pares. La lista vacía `'()` es
una lista, pero no es un par: no tiene primer elemento ni resto, y `(car '())` da el error
`car: argumento de tipo incorrecto (se esperaba pair): ()`. Un símbolo tampoco es un par. Es fácil
equivocarse con la 19, porque `'()` se escribe con paréntesis, como las listas que sí tienen car.

**Las preguntas 21 y 22.** Se evalúan de adentro hacia afuera, y conviene escribir el valor de cada
paso: en la 21, `(car '((ombu tala) ceibo)) ⇒ (ombu tala)`, y el cdr de esa lista es `(tala)`, una
lista de un elemento, no el símbolo `tala`. En la 22, el primer cdr da `((ombu) tala)`, el segundo
da `(tala)`, y el car da el símbolo. Un error frecuente en la 22 es responder `(ombu)`: eso sería
`(car (cdr …))`, con un solo cdr.

**Las preguntas 17 y 18.** Muestran la diferencia entre `cons` y `list`: con los mismos argumentos,
`cons` agrega `a` a la lista `(b c)` y da tres elementos; `list` arma una lista nueva con sus dos
argumentos, y la lista `(b c)` queda adentro como segundo elemento.

::: solucion 1-3-02
:::

## Ejercicio 1-3-03 — Primero, resto, segundo {#ejercicio-1-3-03}

Las abreviaturas se leen de derecha a izquierda: `cadr` es el car del cdr, es decir, el primero del
resto, que es el segundo elemento. Cada `d` de más quita un elemento del frente antes de tomar el
car. Así, `caddr` es el tercer elemento y `cadddr`, el cuarto.

| Expresión | Valor | Por qué |
|---|---|---|
| `(car larga)` | `1` | el primero |
| `(cdr larga)` | `(2 3 4 5)` | el resto |
| `(cadr larga)` | `2` | el segundo |
| `(caddr larga)` | `3` | el tercero |
| `(cadddr larga)` | `4` | el cuarto |
| `(cddddr larga)` | `(5)` | lo que queda después de quitar cuatro: una lista de un elemento |
| `(caddddr larga)` | error | no existe: R5RS define abreviaturas de hasta cuatro letras |
| `(cadr corta)` | `luna` | el segundo de `(sol luna)` |
| `(cddr corta)` | `()` | se quitan los dos elementos |
| `(caddr corta)` | error | sería el car de `()` |
| `(cdr (list 7))` | `()` | el resto de una lista de un elemento |
| `(cadr (list 7))` | error | `(list 7)` no tiene segundo elemento |
| `(cadr '((a b) (c d)))` | `(c d)` | el segundo elemento es una lista |

**Dos errores distintos.** `(caddr corta)` falla al ejecutar `car`: `(cddr corta)` es `()`, y la
lista vacía no tiene car. `(caddddr larga)` falla antes, porque `caddddr` no es el nombre de ningún
procedimiento: el intérprete responde `variable no definida: caddddr`. Para el quinto elemento se
escribe `(car (cddddr larga))`.

**`cddddr` frente a `cadddr`.** Las dos quitan elementos del frente, pero `cadddr` termina con un
car y devuelve un elemento, 4, mientras que `cddddr` termina con un cdr y devuelve una lista, `(5)`.

::: solucion 1-3-03
:::

## Ejercicio 1-3-04 — De cadena a lista y vuelta {#ejercicio-1-3-04}

### Parte A

**Ejemplos primero.** Las letras de `"mate"` son `(#\m #\a #\t #\e)`, y al revés, esa lista se
vuelve a escribir como `"mate"`. Los dos procedimientos de la sección que hacen esos pasos son
`string->list` y `list->string`.

**Un primer intento** arma la lista con `list`:

```scheme
(define palabra "mate")
(define letras (list palabra))
letras
```

Vale `("mate")`: una lista de un elemento, que es la cadena entera. `list` no desarma su argumento;
lo pone como elemento. La prueba «letras es una lista de caracteres» falla. El procedimiento que
desarma una cadena en sus caracteres es `string->list`, y con él `letras` vale
`(#\m #\a #\t #\e)`. Después, `(list->string letras)` vuelve a dar `"mate"`.

Las dos definiciones usan nombres, no datos escritos a mano: si se cambia `palabra` por `"yerba"`,
`letras` y `reconstruida` cambian con ella. Una lista de caracteres escrita a mano pasaría las
pruebas con `"mate"`, pero no con otra palabra.

### Parte B

| Expresión | Valor | Por qué |
|---|---|---|
| `(list->string (cdr (string->list "gato")))` | `"ato"` | se quita el primer carácter y se vuelve a armar la cadena |
| `(string->list "")` | `()` | la cadena vacía no tiene caracteres |
| `(list->string (list (string-ref "sol" 2) (string-ref "sol" 1) (string-ref "sol" 0)))` | `"los"` | las letras en las posiciones 2, 1 y 0 |

La tercera respuesta es una cadena, `"los"`, y no la lista `(#\l #\o #\s)`: el último paso es
`list->string`.

::: solucion 1-3-04
:::

## Ejercicio 1-3-05 — La cadena de selectores que llega a un elemento {#ejercicio-1-3-05}

**El método.** Se busca el elemento de afuera hacia adentro, y en cada nivel se anota su posición.
Llegar al elemento de la posición k de una lista son k `cdr` y un `car`: la posición 0 es `car`, la
1 es `cadr`, la 2 es `caddr`. Las llamadas se escriben al revés de como se buscan: la del nivel de
afuera queda más adentro en la expresión, porque se aplica primero.

**l2, `(a b (c d e))`.** La `d` está en la sublista, que es el elemento 2: `(caddr l2)`. Un primer
intento se detiene ahí:

```scheme
(define l2 '(a b (c d e)))
(caddr l2)
```

Vale `(c d e)`: llega a la sublista, pero no a la `d`, que es su elemento 1. Falta un `cadr` aplicado
a ese resultado: `(cadr (caddr l2)) ⇒ d`.

**Los demás.**

- **l1, `(lunes martes miercoles jueves)`.** `jueves` es el elemento 3: `(cadddr l1)`.
- **l3, `(((x)) y)`.** El elemento 0 es `((x))`; su elemento 0 es `(x)`; y el elemento 0 de esa
  lista es `x`. Son tres `car`: `(caaar l3)`.
- **l4, `((1) (2 (3)) 4)`.** El elemento 1 es `(2 (3))`, su elemento 1 es `(3)`, y su elemento 0
  es `3`: `(car (cadr (cadr l4)))`.
- **l5, `(1 (2 (3 (4 (5)))))`.** Cada lista tiene un número y, como segundo elemento, la lista
  siguiente. Hay que bajar cuatro veces por el segundo elemento hasta `(5)`, y tomar su car:
  `(car (cadr (cadr (cadr (cadr l5)))))`.
- **l6, `((a . b) c)`.** El elemento 0 es el par `(a . b)`, y `b` es su cdr: `(cdar l6)`.

**Lo que Verificar no ve.** **Comprobar** evalúa la expresión escrita con las listas del ejercicio y
compara su valor con el del elemento pedido; no mira cómo se llegó a él. Un dato escrito a mano,
como `'jueves`, da el mismo valor y se marca como correcto, y también `(list-ref l1 3)`. Que la
expresión use solo `car`, `cdr` y sus abreviaturas es parte del ejercicio, y lo controla quien lo
resuelve.

Las abreviaturas son solo eso: la misma expresión, escrita sin abreviar, aplica los mismos `car` y
`cdr` en el mismo orden. La tabla de la solución muestra, debajo de cada respuesta, su forma sin
abreviaturas.

::: solucion 1-3-05
:::

## Ejercicio 1-3-06 — Verdadero o falso con list?, null? y eq? {#ejercicio-1-3-06}

| Expresión | Valor | Por qué |
|---|---|---|
| `(list? (car l))`, con `l` = `((mate) con bizcochos)` | `#t` | el car es la lista `(mate)` |
| `(null? (cdr l))`, con `l` = `((mate))` | `#t` | la lista tiene un solo elemento |
| `(eq? (car l) (car (cdr l)))`, con `l` = `(mate mate)` | `#t` | dos símbolos con el mismo nombre son el mismo |
| `(not (list? (cons x l)))`, con `l` = `(scheme)` y `x` = `dr` | `#f` | `(cons x l)` es la lista `(dr scheme)`, y `not` lo niega |
| `(list? (cons 'a 'b))` | `#f` | `(a . b)` es un par, no una lista |
| `(null? (car '(())))` | `#t` | el único elemento es la lista vacía |
| `(pair? '())` | `#f` | la lista vacía no es un par |
| `(list? (cdr '(a . (b))))` | `#t` | `(a . (b))` es `(a b)`, y su cdr es `(b)` |
| `(null? (cddr '(a b)))` | `#t` | se quitan los dos elementos |
| `(pair? (cdr '(a b)))` | `#t` | el cdr es `(b)`, una lista de un elemento, que es un par |
| `(null? (quote ()))` | `#t` | `(quote ())` es la forma larga de `'()` |
| `(null? 'nada)` | `#f` | un símbolo no es la lista vacía |
| `(null? '(()))` | `#f` | una lista con un elemento, aunque ese elemento sea vacío |

**La pregunta 4** tiene dos pasos. `cons` de un símbolo y una lista es siempre una lista, así que
`(list? (cons x l))` vale `#t`, y `not` lo convierte en `#f`. Si `l` no fuera una lista, por
ejemplo el símbolo `scheme`, la respuesta sería `#t`.

**Las preguntas 11 a 13** son sobre `null?`. La 11 escribe la lista vacía con `quote` en lugar de
la comilla, y es la misma pregunta que `(null? '())`. La 12 aplica `null?` a algo que no es una
lista: `null?` acepta cualquier valor y responde `#f` para todo lo que no sea `'()`, sin error. La 13
se parece a la 6, pero pregunta por la lista entera y no por su car: `(())` tiene un elemento, y por
eso no está vacía.

**Las preguntas 7 y 10** muestran que «ser un par» y «ser una lista» se cruzan: una lista no vacía es
un par (su primer par), y la lista vacía es una lista pero no un par.

::: solucion 1-3-06
:::

## Ejercicio 1-3-07 — Pares con punto {#ejercicio-1-3-07}

| Expresión | Valor | Por qué |
|---|---|---|
| `(cons 1 2)` | `(1 . 2)` | un par cuyo cdr no es una lista |
| `(cons 1 (cons 2 '()))` | `(1 2)` | dos pares que terminan en `()` |
| `(cons (list 1 2) 3)` | `((1 2) . 3)` | el car es una lista; el cdr, un número |
| `(list 1 (cons 2 3))` | `(1 (2 . 3))` | una lista de dos elementos; el segundo es un par |
| `(cons '() '())` | `(())` | una lista cuyo único elemento es `()` |
| `(cdr (cons '() '()))` | `()` | la regla del cdr: es el segundo argumento |
| `(car '((1 . 2) 3))` | `(1 . 2)` | el primer elemento |
| `(cdr '(1 . (2 . 3)))` | `(2 . 3)` | el cdr del par de afuera |
| `(caaddr '(a b ((c d) e)))` | `(c d)` | ver abajo |
| `(cons 'a '(b . c))` | `(a b . c)` | se agrega `a` al frente de la lista impropia |
| `(list '(1 . 2))` | `((1 . 2))` | una lista de un elemento, el par |
| `'(1 . (2 3))` | `(1 2 3)` | el cdr es una lista: el punto desaparece |
| `(cdr '(1 . 2))` | `2` | un número, no una lista |
| `(cdr (cdr '(1 . 2)))` | error | el cdr de 2 no existe |
| `(cons 'tala 'ombu)` | `(tala . ombu)` | dos símbolos: el cdr no es una lista |
| `(cons (car '(tala ombu)) (cdr '(ceibo sauce)))` | `(tala sauce)` | `tala` al frente de la lista `(sauce)` |
| `(cons (car '(tala ombu)) (car '(ceibo sauce)))` | `(tala . ceibo)` | `tala` y el símbolo `ceibo`: un par con punto |

**`caaddr`.** Se aplica de derecha a izquierda: `d`, `d`, `a`, `a`.

```text
(cdr '(a b ((c d) e)))   ⇒ (b ((c d) e))
(cdr '(b ((c d) e)))     ⇒ (((c d) e))
(car '(((c d) e)))       ⇒ ((c d) e)
(car '((c d) e))         ⇒ (c d)
```

**Las preguntas 15 a 17.** Las dos últimas difieren en una letra, `cdr` o `car`, y por eso en el
tipo del segundo argumento de `cons`. `(cdr '(ceibo sauce))` es la lista `(sauce)`, y `cons` le
agrega `tala` al frente. `(car '(ceibo sauce))` es el símbolo `ceibo`, y `cons` arma con él un par
que no es una lista. `cons` acepta cualquier valor como segundo argumento; algunos libros, como
*The Little Schemer*, piden que sea una lista para que el resultado lo sea, y entonces dicen que
`(cons 'tala 'ombu)` no tiene respuesta. En Scheme sí la tiene, y es el par con punto.

**La pregunta 5** suele responderse `(() . ())` o `()`. `(() . ())` es una escritura correcta del
mismo dato, y sirve como respuesta, pero el intérprete la abrevia: el cdr es `()`, y se omite. El
resultado no es la lista vacía, sino una lista con un elemento.

::: solucion 1-3-07
:::

## Ejercicio 1-3-08 — cons, list y append {#ejercicio-1-3-08}

| Expresión | Valor | Elementos |
|---|---|---|
| `(cons '() '(1))` | `(() 1)` | 2 |
| `(list '() '(1))` | `(() (1))` | 2 |
| `(append '() '(1))` | `(1)` | 1 |
| `(cons '(1) '())` | `((1))` | 1 |
| `(list '(1) '())` | `((1) ())` | 2 |
| `(append '(1) '())` | `(1)` | 1 |
| `(cdar '((1 2) 3))` | `(2)` | 1 |
| `(append '(1) '(2) '() '(3))` | `(1 2 3)` | 3 |
| `(length (list '() '()))` | `2` | |

Las tres operaciones se distinguen por lo que hacen con sus argumentos:

- `cons` pone su primer argumento como **un** elemento al frente del segundo. Si el primero es `()`,
  la lista vacía pasa a ser un elemento: `(() 1)`.
- `list` pone **cada** argumento como un elemento, sea lo que sea: dos argumentos, dos elementos.
- `append` junta los **elementos** de sus argumentos. La lista vacía no tiene elementos y no agrega
  nada: `(append '() '(1))` y `(append '(1) '())` valen `(1)`.

**`cdar`.** Primero el car, `(1 2)`, y después su cdr, `(2)`.

**Los diagramas.** `(() 1)` tiene dos pares. El car del primero es la lista vacía, que se dibuja
como una conexión a tierra desde la mitad izquierda:

```dot cajas
digraph {
  { rank=same; p1 p2 }
  p1 [label="<car> ⏚|<cdr> "]
  p2 [label="<car> 1|<cdr> ⏚"]
  p1:cdr:c -> p2
}
```

`(() (1))` también tiene dos elementos, pero el segundo es la lista `(1)`, un par más, que el car del
segundo par señala hacia abajo:

```dot cajas
digraph {
  { rank=same; p1 p2 }
  p1 [label="<car> ⏚|<cdr> "]
  p2 [label="<car> |<cdr> ⏚"]
  q1 [label="<car> 1|<cdr> ⏚"]
  p1:cdr:c -> p2
  p2:car:c -> q1
}
```

::: solucion 1-3-08
:::

## Ejercicio 1-3-09 — Entre cons y list {#ejercicio-1-3-09}

**La equivalencia.** `(list e1 e2 … en)` es lo mismo que `(cons e1 (cons e2 … (cons en '())))`: un
`cons` por argumento, y `'()` al final. Las partes A, B y C aplican esa regla en un sentido o en el
otro.

### Parte A

`(cons 'uno (cons 'dos (cons 'tres '())))` tiene tres `cons` y termina en `'()`: es una lista de
tres elementos, `(list 'uno 'dos 'tres)`. En la segunda, el `cons` de afuera y el del cdr forman una
lista de dos elementos; el primero es `(cons 1 (cons 2 '()))`, que es `(list 1 2)`, y el segundo es
`(cons 3 '())`, que es `(list 3)`. El resultado es `(list (list 1 2) (list 3))`.

### Parte B

`(list 'x 'y)` es `(cons 'x (cons 'y '()))`. En `(list 1 (list 2 3) 4)` hay que aplicar la regla dos
veces: primero la lista de afuera, con tres elementos, y después la sublista. Un primer intento
olvida reescribir la sublista:

```scheme
(cons 1 (cons (list 2 3) (cons 4 '())))
```

Da el valor correcto, `(1 (2 3) 4)`, y Verificar lo acepta, pero todavía usa `list`. Con la sublista
reescrita queda `(cons 1 (cons (cons 2 (cons 3 '())) (cons 4 '())))`.

### Parte C

`(cons 'a (list 'b 'c))` agrega `a` al frente de `(b c)`: es `(list 'a 'b 'c)`. En
`(list (cons 1 '()) (cons 2 (list 3)))`, `(cons 1 '())` es `(list 1)` y `(cons 2 (list 3))` es
`(list 2 3)`, así que la expresión es `(list (list 1) (list 2 3))`.

### Parte D

| Expresión | Valor |
|---|---|
| `(list (list 'a) 'b)` | `((a) b)` |
| `(list '() '())` | `(() ())` |
| `(list (list) (list (list)))` | `(() (()))` |
| `(list 1 '(2 3) (list 4))` | `(1 (2 3) (4))` |

En la tercera, `(list)` es la lista vacía, y `(list (list))` es una lista cuyo único elemento es la
lista vacía, `(())`.

**Lo que Verificar no ve.** Las pruebas de A, B y C comparan valores, y todas las escrituras
equivalentes dan el mismo valor; que se use solo `list` o solo `cons` lo controla quien resuelve.

::: solucion 1-3-09
:::

## Ejercicio 1-3-10 — Todos los puntos a la vista {#ejercicio-1-3-10}

**La regla.** Una lista `(e1 e2 … en)` con todos los puntos es `(e1 . (e2 . ( … (en . ()) … )))`:
un par por elemento, con el resto como cdr, y `()` al final. Se reescribe de afuera hacia adentro, y
cada elemento que es una lista se reescribe con la misma regla.

**Lista 1, `(x y z)`.** Tres pares: `"(x . (y . (z . ())))"`. Un primer intento olvida la lista
vacía:

```scheme
'(x . (y . z))
```

Vale `(x y . z)`: el último cdr es `z`, y la lista quedó impropia. El último par tiene que ser
`(z . ())`. Así se comprueba una escritura antes de responder: citada, el intérprete la escribe de la
manera corta, y tiene que dar la lista original.

**Lista 2, `((x) y)`.** El nivel de afuera tiene dos elementos, `(x)` e `y`:
`(E1 . (y . ()))`. El primer elemento es la lista `(x)`, que con todos los puntos es `(x . ())`. El
resultado es `"((x . ()) . (y . ()))"`, con tres pares.

**Lista 3, `(x (y z) . w)`.** El punto final dice que el último cdr es `w` y no `()`. El nivel de
afuera es `(x . ((y z) . w))`, y la sublista `(y z)` se reescribe como `(y . (z . ()))`. El
resultado es `"(x . ((y . (z . ())) . w))"`, con cuatro pares: dos en el nivel de afuera y dos en
la sublista.

**Por qué una cadena.** Escritas como datos citados, `'(x y z)` y `'(x . (y . (z . ())))` son la
misma lista, y ninguna prueba podría distinguirlas: el intérprete lee las dos y obtiene los mismos
pares. Como cadena, en cambio, se conserva la escritura, y Verificar la compara después de quitar
los espacios. Una de las pruebas cuenta los puntos: tiene que haber uno por cada par.

::: solucion 1-3-10
:::

## Ejercicio 1-3-11 — Del diagrama a la expresión {#ejercicio-1-3-11}

**Leer el diagrama.** Se empieza por la caja de arriba a la izquierda, el par de afuera.

- Su car señala un par con `a` y `b` en sus mitades: el par `(a . b)`.
- Su cdr señala otro par, cuyo cdr es `e` y cuyo car señala una cadena de dos pares que termina en
  ⏚: la lista `(c d)`.

El valor es `((a . b) (c d) . e)`. No es una lista, porque la cadena de afuera termina en `e`.

**Contar las llamadas.** Cada par del diagrama necesita un `cons`, salvo los que puede armar un
`list`. `list` arma siempre una cadena que termina en `()`, así que solo sirve para `(c d)`. El par
`(a . b)` y los dos pares de afuera, que terminan en `e`, necesitan un `cons` cada uno. Son 4
llamadas:

```text
(cons (cons 'a 'b) (cons (list 'c 'd) 'e))
```

Con solo `cons`, la lista `(c d)` lleva dos, y el total es 5. No se puede con menos de 4: hay tres
pares que no terminan en `()`, y cada uno es un `cons`, más al menos una llamada para la lista
`(c d)`.

**Los selectores.** Se siguen las flechas desde el par de afuera. Para llegar a `b`: el car, y
después el cdr, `(cdar estructura)`. Para llegar a `d`: el cdr, el car (la lista `(c d)`), el cdr y
el car, `(cadadr estructura)`. Un primer intento para `d` se queda en la lista:
`(cadr estructura)` vale `(c d)`, y falta tomar su segundo elemento.

**Lo que Verificar no ve.** Verificar comprueba el valor de `estructura`, el número de `llamadas` y
los dos átomos. No puede ver si la expresión cita una lista, ni cuántas llamadas tiene: `llamadas` es
la respuesta a esa pregunta.

::: solucion 1-3-11
:::

### Otras soluciones

La alternativa escribe los selectores sin abreviar.

::: solucion 1-3-11 sin-abreviaturas Sin abreviaturas
:::

## Ejercicio 1-3-12 — Un nombre completo de dos maneras {#ejercicio-1-3-12}

**Ejemplos primero.** Con `"Julio"` y `"Cortazar"`, el resultado es
`"Julio Cortazar o Cortazar, Julio"`. Se compone de siete partes: el nombre, un espacio, el
apellido, `" o "`, el apellido, `", "` y el nombre. `string-append` recibe todas juntas.

**Un primer intento** olvida el espacio entre el nombre y el apellido:

```scheme
(define nombre "Julio")
(define apellido "Cortazar")
(string-append nombre apellido " o " apellido ", " nombre)
```

Vale `"JulioCortazar o Cortazar, Julio"`. `string-append` no agrega separadores: cada espacio y cada
signo se escriben en alguna de las cadenas. Con `" "` entre `nombre` y `apellido`, el resultado es el
pedido.

Las pruebas comparan con la expresión aplicada a las constantes del bloque, así que la respuesta
tiene que usar `nombre` y `apellido`: con otro nombre, como `"Alfonsina"` y `"Storni"`, una cadena
escrita a mano deja de pasar.

::: solucion 1-3-12
:::

## Ejercicio 1-3-13 — Una lista de meses {#ejercicio-1-3-13}

### Lista A, `(enero (febrero marzo) abril)`

**Con `list`.** `list` recibe un argumento por elemento, y la lista tiene tres: `enero`, la sublista
y `abril`. Las palabras `febrero marzo` tienen que formar un solo argumento, la lista citada
`'(febrero marzo)`:

```text
(list 'enero '(febrero marzo) 'abril)
```

**Con `cons`.** Las palabras son `cons enero cons febrero marzo cons abril ()`: tres `cons`, uno por
elemento. El primero agrega `enero`; el segundo, la sublista citada `'(febrero marzo)`; el tercero,
`abril` a la lista vacía.

```text
(cons 'enero (cons '(febrero marzo) (cons 'abril '())))
```

**Con `append`.** `append` junta los elementos de listas, así que cada argumento tiene que ser una
lista. Un primer intento cita las palabras por grupos:

```scheme
(append '(enero) '(febrero marzo) '(abril))
```

Vale `(enero febrero marzo abril)`: la sublista se deshizo, porque `append` sacó sus dos elementos.
Para que `(febrero marzo)` quede como un solo elemento, el argumento tiene que ser una lista que la
contenga: `'((febrero marzo))`.

```text
(append '(enero) '((febrero marzo)) '(abril))
```

### Lista B, `((mayo) junio)`

- **Con `list`:** `(list '(mayo) 'junio)`, dos argumentos para dos elementos.
- **Con `cons`:** `(cons '(mayo) '(junio))`. El primer argumento es el elemento `(mayo)`, y el
  segundo, la lista del resto, `(junio)`.
- **Con `append`:** `(append '((mayo)) '(junio))`. Otra vez, el elemento `(mayo)` va dentro de una
  lista.

**Lo que Verificar no ve.** Las pruebas comparan valores, y no pueden ver si se agregaron palabras.

::: solucion 1-3-13
:::

### Otras soluciones

Las comillas pueden abarcar más palabras. La alternativa le da a `append` menos argumentos:
`(append '(enero (febrero marzo)) '(abril))` y `(append '((mayo) junio))`. En la segunda, `append`
recibe una sola lista y la devuelve; las palabras siguen siendo las mismas, en el mismo orden.

::: solucion 1-3-13 menos-argumentos Con menos argumentos
:::

## Ejercicio 1-3-14 — De la expresión a lo que escribe el intérprete {#ejercicio-1-3-14}

**El método.** Primero se arma la estructura, par por par, con su diagrama si hace falta. Después se
escribe cada par como `(car . cdr)` y se aplican las abreviaturas: esa es la parte A. La respuesta a
«¿es una lista?», la parte B, se lee en la cadena de afuera: es una lista si el último cdr es `()`.
Lo que escribe el intérprete ya lo dice: un par es una lista exactamente cuando su escritura no
tiene un punto en el nivel de afuera.

| Expresión | Escribe | ¿Lista? |
|---|---|---|
| `(cons 1 (cons 2 3))` | `(1 2 . 3)` | no |
| `(cons (cons 1 2) (cons 3 '()))` | `((1 . 2) 3)` | sí |
| `(list (cons 'a 'b) '())` | `((a . b) ())` | sí |
| `(cons (list 1 2) (list 3 4))` | `((1 2) 3 4)` | sí |
| `(cons '() (cons '() 'x))` | `(() () . x)` | no |
| `'((a . b) . (c . (d)))` | `((a . b) c d)` | sí |
| `(cons (cons (cons 1 2) 3) 4)` | `(((1 . 2) . 3) . 4)` | no |
| `(list (list (list 'x)))` | `(((x)))` | sí |

**Pregunta 1.** Dos pares encadenados por el cdr; el último cdr es 3, y queda el punto:

```dot cajas
digraph {
  { rank=same; p1 p2 }
  p1 [label="<car> 1|<cdr> "]
  p2 [label="<car> 2|<cdr> 3"]
  p1:cdr:c -> p2
}
```

**Pregunta 5.** Los dos car tienen la lista vacía, y la cadena termina en `x`: dos elementos `()`
y un punto antes de `x`.

```dot cajas
digraph {
  { rank=same; p1 p2 }
  p1 [label="<car> ⏚|<cdr> "]
  p2 [label="<car> ⏚|<cdr> x"]
  p1:cdr:c -> p2
}
```

**Pregunta 7.** Cada par está en el car del siguiente, y ningún cdr es un par ni `()`: no se puede
abreviar nada, y quedan los tres puntos.

```dot cajas
digraph {
  p1 [label="<car> |<cdr> 4"]
  p2 [label="<car> |<cdr> 3"]
  p3 [label="<car> 1|<cdr> 2"]
  p1:car:c -> p2
  p2:car:c -> p3
}
```

**Pregunta 6.** Es la que más se presta a error, porque está escrita con puntos. El cdr de afuera es
`(c . (d))`, que es la lista `(c d)`; el par de afuera tiene como cdr una lista, así que el punto
desaparece: `((a . b) c d)`. Es una lista de tres elementos, el primero de los cuales es un par.

::: solucion 1-3-14
:::

## Ejercicio 1-3-15 — Llamadas que arman una lista dada {#ejercicio-1-3-15}

**Ejemplos primero.** `(con-dos-al-final '(a) 'b 'c) ⇒ (a b c)`: la lista recibida, con dos
elementos más. Cada llamada agrega exactamente dos elementos, así que la cuenta de elementos dice
desde dónde se empieza.

**Llamada 1, `(sol (luna) (marte venus))`.** Tres elementos: los dos últimos, `(luna)` y
`(marte venus)`, son los que agrega la llamada, y la lista de partida es `(sol)`.

```text
(con-dos-al-final '(sol) '(luna) '(marte venus))
```

**Llamada 2, `(1 2 3 4 5)`, desde `(1)`.** Cinco elementos son 1 + 2 + 2: la llamada de adentro
agrega 2 y 3, y la de afuera, 4 y 5.

```text
(con-dos-al-final (con-dos-al-final '(1) 2 3) 4 5)
```

**Llamada 3, `((a b) c (d e) f)`.** La llamada de afuera agrega los dos últimos elementos, `(d e)` y
`f`, a una lista que tiene que valer `((a b) c)`. La de adentro la arma desde la lista vacía,
agregando `(a b)` y `c`. Un primer intento parte de `'(a b)`:

```scheme
(define con-dos-al-final
  (lambda (lista x y)
    (append lista (list x y))))
(con-dos-al-final (con-dos-al-final '(a b) 'c '(d e)) 'f 'g)
```

Vale `(a b c (d e) f g)`: la lista de partida aporta sus elementos sueltos, `a` y `b`, y no la
sublista. Para que `(a b)` sea un elemento, tiene que ser uno de los dos que se agregan:

```text
(con-dos-al-final (con-dos-al-final '() '(a b) 'c) '(d e) 'f)
```

::: solucion 1-3-15
:::

## Ejercicio 1-3-16 — Todas las composiciones de car y cdr {#ejercicio-1-3-16}

**El método.** Se prueban las composiciones por nivel: primero las de una letra, después las de dos,
y así hasta cuatro. Una composición de n + 1 letras aplica un selector más a una de n letras. Si la de
n letras falla, o si su valor no es un par, las dos que la extienden fallan también, y no hace falta
probarlas.

Con `l` = `((x y) (z w))`:

| Nivel | Composición | Valor |
|---|---|---|
| 1 | `car` | `(x y)` |
| 1 | `cdr` | `((z w))` |
| 2 | `caar` | `x` |
| 2 | `cdar` | `(y)` |
| 2 | `cadr` | `(z w)` |
| 2 | `cddr` | `()` |
| 3 | `cadar` | `y` |
| 3 | `cddar` | `()` |
| 3 | `caadr` | `z` |
| 3 | `cdadr` | `(w)` |
| 4 | `cadadr` | `w` |
| 4 | `cddadr` | `()` |

**La poda.** `caar` vale `x`, un símbolo: `caaar` y `cdaar` fallan. `cddr` vale `()`, que no es un
par: `caddr` y `cdddr` fallan. En el nivel 3 sobreviven cuatro, que valen `y`, `()`, `z` y `(w)`.
Solo `(w)`, el valor de `cdadr`, es un par, y de él salen las dos del nivel 4: `cadadr` y `cddadr`.
Son 12 de las 30.

Una ambigüedad: el enunciado pide las que no dan **error**. `cddr`, `cddar` y `cddadr` valen `()`, y
cuentan, porque la lista vacía es un valor.

::: solucion 1-3-16
:::

## Ejercicio 1-3-17 — append frente a cons {#ejercicio-1-3-17}

### Parte A

Las tres expresiones empiezan con el mismo `cadddr`: el cuarto elemento de `(a b c (d))`, que es la
lista `(d)`.

| Expresión | Valor | Por qué |
|---|---|---|
| e1, `(append '(d) '(e))` | `(d e)` | junta los elementos de las dos listas |
| e2, `(cons '(d) '(e))` | `((d) e)` | agrega la lista `(d)` como un elemento al frente de `(e)` |
| e3, `(cons '(d) 'e)` | `((d) . e)` | el cdr es un símbolo: un par que no es una lista |

### Parte B

- **1. Las tres producen el mismo resultado.** Falsa: los tres valores son distintos.
- **2. Las tres producen una lista.** Falsa: e3 termina en `e`, y `(list? '((d) . e)) ⇒ #f`.
- **3. e3 produce un par que no es una lista, y e1 y e2 producen listas.** Verdadera.
- **4. e1 y e2 producen el mismo resultado.** Falsa: `(d e)` tiene dos símbolos, y `((d) e)` tiene
  una lista y un símbolo.
- **5. Ninguna de las anteriores.** Falsa, porque la 3 es verdadera.

La respuesta es la **3**. Hay un detalle en su redacción: e1 y e2 también son pares, porque toda lista
no vacía empieza con un par. Lo que distingue a e3 es que la cadena de pares no termina en `()`.

::: solucion 1-3-17
:::

## Ejercicio 1-3-18 — Una lista para un cdadr dado {#ejercicio-1-3-18}

**Al revés.** `cdadr` se lee de derecha a izquierda: cdr, car, cdr. `(cdadr l)` es
`(cdr (car (cdr l)))`, el cdr del segundo elemento. Se construye la lista desde adentro hacia afuera.

**Para `()`.** El cdr del segundo elemento tiene que ser `()`: el segundo elemento es una lista de un
elemento, como `(b)`. El primer elemento puede ser cualquiera. Una lista que sirve es `(a (b))`:

```text
(cdr '(a (b)))     ⇒ ((b))
(car '((b)))       ⇒ (b)
(cdr '(b))         ⇒ ()
```

**Para `fin`.** El cdr del segundo elemento tiene que ser el símbolo `fin`: el segundo elemento es el
par `(b . fin)`. La lista `(a (b . fin))` sirve, y es una lista propia, porque su cadena de afuera
termina en `()`; el par con punto es solo uno de sus elementos.

Un primer intento escribe el par con punto afuera: `(a b . fin)`. Su cdr es `(b . fin)`, su car es
`b`, y `cdr` de un símbolo da un error. Además, no es una lista.

::: solucion 1-3-18
:::

### Otras soluciones

Hay infinitas listas que sirven: el primer elemento es cualquiera, y después del segundo puede haber
más. La alternativa usa `(1 (2) 3 4)` y `((1 2) (3 . fin) 4)`.

::: solucion 1-3-18 mas-elementos Con más elementos
:::
