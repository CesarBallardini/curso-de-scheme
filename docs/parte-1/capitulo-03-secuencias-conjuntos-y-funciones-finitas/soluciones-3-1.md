---
search: false
---

# Soluciones de la sección 3.1

Soluciones de los ejercicios de la sección «[3.1 Listas como secuencias](./seccion-3-1.md)» del
[capítulo 3](./index.md): el ★ del texto y los de su [práctica](./practica-3-1.md), en el orden de
la práctica. Los diagramas de cajas y punteros siguen la convención de la sección 1.3; los símbolos
que no caben en una mitad se dibujan afuera, señalados con una flecha.

## Ejercicio 3-1-01 — Las leyes, puestas a prueba {#ejercicio-3-1-01}

**Cómo se responde cada fila.** Se mira primero **qué operación** es la de afuera, y después qué
recibe:

- `car` o `cdr` de un `cons` escrito a la vista: las leyes dan la respuesta sin calcular nada. `(car
  (cons 'ceibo '(tala ombu)))` es `ceibo`, y el `cdr` es `(tala ombu)`, la lista a la que se
  antepuso, sin cambios. Son las dos filas que muestran que el lado izquierdo de una ley vale lo
  mismo que el derecho.
- `cons` de algo y una lista: el resultado es la lista con un elemento más adelante. El primer
  argumento entra **entero**, aunque sea una lista: `(cons '(ceibo) '(tala))` es `((ceibo) tala)`,
  de dos elementos, y no `(ceibo tala)`. Lo mismo con la vacía: `(cons '() '(tala))` es `(() tala)`.
- `cons` de algo que no es una lista como segundo argumento: R5RS lo permite, y arma un par con punto.
  `(cons 'ceibo 'tala)` se escribe `(ceibo . tala)`. La ley del `cons` de *The Little Schemer* no
  tiene respuesta para esta fila; Scheme sí.
- Operaciones sin valor: `car` de la vacía, y `car` de algo que no es un par, como el símbolo `tala`
  que queda después de `(cdr '(ceibo . tala))`. Y `cons` con un solo argumento, que no respeta la
  cantidad de argumentos de la primitiva.

::: solucion 3-1-01
:::

**El nombre.** La función de la tabla de clasificación devuelve una lista de dos elementos, y se
nombra por eso: `lista-de-dos`. `armar-lista` es una orden; `anteponer-dos` describe el cálculo y no
el resultado. La primitiva que hace lo mismo es `list`, que con dos argumentos da exactamente esa
lista.

**Lo que agrega R5RS.** Las filas con un par con punto o con `null?` de un símbolo tienen respuesta en
Scheme, aunque estén fuera del dominio de las leyes del contrato. Para razonar sobre listas, se usan
las leyes; para predecir lo que escribe el intérprete, también lo que agrega el informe.

## Ejercicio 3-1-02 — cadr, cddr y caddr a mano {#ejercicio-3-1-02}

**Ejemplos primero.** Con `(lunes martes miercoles)`: el segundo es `martes`; sin los dos primeros
queda `(miercoles)`; el tercero es `miercoles`.

**`segundo`.** El segundo elemento es el primero del resto: `(car (cdr l))`. Se lee de adentro hacia
afuera: primero `cdr`, que quita `lunes`, después `car`. El nombre `cadr` dice lo mismo leído de
derecha a izquierda: una `d` (cdr) y después una `a` (car).

**`sin-los-dos-primeros`.** Dos `cdr`: `(cdr (cdr l))`, que es `cddr`.

**`tercero`.** Una primera idea es contar mal los `cdr`:

```scheme sin-ejecutar
(define (tercero l)
  (car (cdr l)))   ; es segundo: (tercero '(lunes martes miercoles)) ⇒ martes
```

Con el ejemplo a la vista se nota enseguida: hacen falta dos `cdr` para llegar a `(miercoles)`, y
después un `car`. Como `sin-los-dos-primeros` ya quita dos, `tercero` es su `car`:

::: solucion 3-1-02
:::

**Qué tiene que cumplir la lista.** Para que `tercero` tenga valor, la lista tiene que tener **tres
elementos o más**. Con dos, `(cdr (cdr l))` es la vacía, y su `car` es un error. Con un par con punto
como `(lunes martes . miercoles)`, el segundo `cdr` es el símbolo `miercoles`, y tampoco tiene `car`.
Es la precondición del contrato de `tercero`.

**Lo que Verificar no ve.** Si la solución usa `cadr` o `caddr`. Las pruebas comparan con las
primitivas, así que `(define (segundo l) (cadr l))` pasa todas.

**Otras soluciones.** `tercero` escrito directamente, con los tres selectores en una sola expresión,
sin pasar por `sin-los-dos-primeros`:

::: solucion 3-1-02 todo-con-car-y-cdr
:::

## Ejercicio 3-1-03 — Un elemento dentro de una lista anidada {#ejercicio-3-1-03}

**Cómo se arma la expresión.** Se busca el camino desde afuera hacia `mate`, y en cada nivel se
pregunta: ¿en qué posición de esta lista está lo que contiene a `mate`? Si está primero, `car`; si
está segundo, `cdr` y después `car`. Con `l1`, `(te (cafe mate) cocido)`:

1. `mate` está dentro del segundo elemento, `(cafe mate)`: `(car (cdr l1))`.
2. En `(cafe mate)`, es el segundo: `(car (cdr …))` otra vez.

El resultado es `(car (cdr (car (cdr l1))))`. Se escribe de afuera hacia adentro, pero se evalúa de
adentro hacia afuera: el primer selector que se aplica es el más interno.

::: solucion 3-1-03
:::

**La lista anidada, dibujada.** `(list 5 (list 6 (list 7 8)))` es una lista de dos elementos: 5 y la
lista `(6 (7 8))`, que a su vez tiene dos, 6 y `(7 8)`. Cada nivel es una fila de pares:

```dot cajas
digraph {
  { rank=same; a1 a2 }
  { rank=same; b1 b2 }
  { rank=same; c1 c2 }
  a1 [label="<car> 5|<cdr> "]
  a2 [label="<car> |<cdr> ⏚"]
  b1 [label="<car> 6|<cdr> "]
  b2 [label="<car> |<cdr> ⏚"]
  c1 [label="<car> 7|<cdr> "]
  c2 [label="<car> 8|<cdr> ⏚"]
  a1:cdr:c -> a2
  a2:car:c -> b1
  b1:cdr:c -> b2
  b2:car:c -> c1
  c1:cdr:c -> c2
}
```

El intérprete la escribe `(5 (6 (7 8)))`: cada flecha que baja desde un `car` es un par de
paréntesis más.

**Lo que dice cada cadena de la grilla.** La grilla es una lista de tres filas. `(car (cdr …))` es
«el segundo», y `(car (cdr (cdr …)))`, «el tercero». Así, `(car (cdr (car (cdr grilla))))` es «el
segundo de la segunda fila», el centro.

**Lo que Verificar no ve.** Si la expresión usa solo `car` y `cdr`: escribir `'mate` también da
`mate`, y pasa.

## Ejercicio 3-1-04 — Qué escribe el intérprete, y su diagrama {#ejercicio-3-1-04}

**Las reglas que alcanzan.** Para escribir un valor como el REPL:

- una cadena de pares encadenados por el `cdr` que termina en `'()` se escribe como una lista,
  entre paréntesis y sin puntos;
- si termina en otra cosa, esa cosa va al final, después de un punto: `(1 2 . 3)`;
- `append` copia los elementos de todos sus argumentos menos el último, que tienen que ser listas
  propias, y engancha el último tal cual.

Las combinaciones de `car` y `cdr` como `cadadr` se leen de derecha a izquierda: en `cadadr`, la
última `d` es el primer `cdr` que se aplica.

::: solucion 3-1-04
:::

**Los diagramas.** Los resultados con estructura, uno por uno. `((1 2) 3 . 4)`: el primer par señala
la lista `(1 2)` con su `car`, y su `cdr` es el par `(3 . 4)`:

```dot cajas
digraph {
  { rank=same; t1 t2 }
  { rank=same; u1 u2 }
  t1 [label="<car> |<cdr> "]
  t2 [label="<car> 3|<cdr> 4"]
  u1 [label="<car> 1|<cdr> "]
  u2 [label="<car> 2|<cdr> ⏚"]
  t1:cdr:c -> t2
  t1:car:c -> u1
  u1:cdr:c -> u2
}
```

`((1 . 2))`, una lista de un elemento que es un par con punto:

```dot cajas
digraph {
  t1 [label="<car> |<cdr> ⏚"]
  u1 [label="<car> 1|<cdr> 2"]
  t1:car:c -> u1
}
```

`(1 (2 . 3))`, una lista de dos elementos, el segundo un par con punto:

```dot cajas
digraph {
  { rank=same; t1 t2 }
  t1 [label="<car> 1|<cdr> "]
  t2 [label="<car> |<cdr> ⏚"]
  u1 [label="<car> 2|<cdr> 3"]
  t1:cdr:c -> t2
  t2:car:c -> u1
}
```

`(a b . c)`, dos pares encadenados cuyo último `cdr` no es la vacía; `(1 2 . 3)` tiene la misma
forma:

```dot cajas
digraph {
  { rank=same; t1 t2 }
  t1 [label="<car> a|<cdr> "]
  t2 [label="<car> b|<cdr> c"]
  t1:cdr:c -> t2
}
```

`(())`, un solo par con la vacía en las dos mitades:

```dot cajas
digraph {
  t1 [label="<car> ⏚|<cdr> ⏚"]
}
```

## Ejercicio 3-1-05 — ¿Es una lista de números? {#ejercicio-3-1-05}

**Cómo se decide.** Se aplica la definición, cláusula por cláusula, de afuera hacia adentro. ¿Es
`'()`? Entonces es una lista de números. ¿Es un `cons`? Entonces su `car` tiene que ser un número y
su `cdr` tiene que ser, otra vez, una lista de números. Si no es ninguna de las dos cosas, no es una
lista.

Con `'(3 (1 4))`: es un `cons`; su `car`, 3, es un número; su `cdr` es `((1 4))`, otro `cons`, cuyo
`car` es `(1 4)`, que **no** es un número. La definición no se cumple, aunque el dato sí sea una
lista: es una lista de otra cosa.

::: solucion 3-1-05
:::

**Ambigüedad.** La vacía es una lista de números, y también una lista de símbolos, de cadenas o de
cualquier otra cosa: la primera cláusula de todas esas definiciones es la misma. Por eso la tabla la
clasifica como lista de números, que es lo que pregunta la definición.

## Ejercicio 3-1-06 — Tres listas de ejemplo {#ejercicio-3-1-06}

**Los ejemplos.** Cada definición tiene dos cláusulas, y los ejemplos se eligen para recorrerlas: la
vacía, que usa solo la primera; una lista de un elemento, que usa la segunda una vez; y una más larga.
Los platos son cadenas y los planetas y colores, símbolos: `"locro"` lleva comillas, `marte` no.

Los dos ejemplos de planetas que no son vacíos, dibujados. La vacía no tiene cajas: es el símbolo ⏚
solo.

```dot cajas
digraph {
  { rank=same; m1 v1 v2 v3 }
  m1 [label="<car> |<cdr> ⏚"]
  v1 [label="<car> |<cdr> "]
  v2 [label="<car> |<cdr> "]
  v3 [label="<car> |<cdr> ⏚"]
  marte [shape=plaintext, label="marte"]
  mercurio [shape=plaintext, label="mercurio"]
  venus [shape=plaintext, label="venus"]
  tierra [shape=plaintext, label="tierra"]
  m1:car:c -> marte
  v1:cdr:c -> v2
  v2:cdr:c -> v3
  v1:car:c -> mercurio
  v2:car:c -> venus
  v3:car:c -> tierra
}
```

**`lista-de-booleanos?`.** El argumento es **cualquier** valor, así que hay tres casos, no dos: la
vacía (`#t`), un par, y cualquier otra cosa (`#f`). En el caso del par, se pregunta por el `car` con
`boolean?` y por el resto con la misma función. Un primer intento con la plantilla de dos casos olvida
el tercero:

```scheme sin-ejecutar
(define (lista-de-booleanos? x)
  (cond ((null? x) #t)
        (else (and (boolean? (car x))
                   (lista-de-booleanos? (cdr x))))))

(lista-de-booleanos? #t)          ; ⇒ error: car de #t
(lista-de-booleanos? (cons #t #f)) ; ⇒ error: llega a (car #f)
```

La plantilla de dos casos sirve cuando se **sabe** que el argumento es una lista. Un predicado que
decide si algo es una lista no lo sabe, y necesita la cláusula `pair?`:

::: solucion 3-1-06
:::

**Lo que Verificar no ve.** Las pruebas miran que haya tres ejemplos distintos, uno vacío, y que
cada uno sea una lista del tipo pedido; no miran si son planetas, platos o colores de verdad.

**Otras soluciones.** Los ejemplos escritos con `cons`, como la definición, y el predicado como una
sola fórmula con `or` y `and`:

::: solucion 3-1-06 con-cons
:::

## Ejercicio 3-1-07 — Un poema como lista {#ejercicio-3-1-07}

**Las dos representaciones.** En la primera, cada línea es una cadena, y una cadena no se puede
partir en palabras con `car` y `cdr`: es un solo valor. En la segunda, cada línea es una lista, y
cada palabra se alcanza con selectores. El problema decide la representación: para contar líneas
alcanza la primera; para buscar una palabra, conviene la segunda.

**El camino hasta una palabra.** La segunda palabra de la tercera línea es «el segundo del tercero»:
primero se llega a la tercera línea, `(car (cdr (cdr poema-en-palabras)))`, y después se toma su
segundo elemento, con `car` y `cdr` alrededor.

::: solucion 3-1-07
:::

**Lo que Verificar no ve.** Si las expresiones usan solo `car` y `cdr`.

## Ejercicio 3-1-08 — De la cita a los cons {#ejercicio-3-1-08}

**La regla.** Una lista citada que no es vacía es el `cons` de su primer elemento y de la lista
citada del resto (sección 2.7). Se aplica de afuera hacia adentro hasta que no queda ninguna lista
citada salvo `'()`. Con `'((1 2) (3))`:

```text
'((1 2) (3))
= (cons '(1 2) '((3)))
= (cons (cons 1 '(2)) '((3)))
= (cons (cons 1 (cons 2 '())) '((3)))
= (cons (cons 1 (cons 2 '())) (cons '(3) '()))
= (cons (cons 1 (cons 2 '())) (cons (cons 3 '()) '()))
```

Cada paso reemplaza una lista citada por un `cons`: hay tantos `cons` como pares en el diagrama.

::: solucion 3-1-08
:::

**Lo que Verificar no ve.** Si se usaron solo `cons` y `'()`: escribir la lista citada también da
el mismo valor.

## Ejercicio 3-1-13 — Agregar si es del mismo tipo {#ejercicio-3-1-13}

**Ejemplos primero.** `(antepuesto-si-mismo-tipo 3 '(4 5))` es `(3 4 5)`;
`(antepuesto-si-mismo-tipo 'tres '(4 5))` es `tipo-distinto`; y a la vacía se le antepone cualquier
cosa: `(antepuesto-si-mismo-tipo "uno" '())` es `("uno")`.

**`tipo`, por casos.** Una cláusula por predicado de R5RS: `number?`, `symbol?`, `string?`,
`boolean?`, `char?`, y para las listas, `null?` o `pair?`. El orden no importa, porque ningún valor
cumple dos de esos predicados. Lo que no es ninguno, como un procedimiento, es `otro`.

**`antepuesto-si-mismo-tipo`.** La lista tiene todos sus elementos del mismo tipo, así que alcanza
con mirar el primero. Pero la vacía no tiene primero: si se pregunta antes por el tipo,
`(car '())` es un error.

```scheme sin-ejecutar
(define (antepuesto-si-mismo-tipo x l)
  (if (eq? (tipo x) (tipo (car l)))
      (cons x l)
      'tipo-distinto))

(antepuesto-si-mismo-tipo "uno" '())   ; ⇒ error: car de la vacía
```

El caso de la vacía va primero, como en la plantilla:

::: solucion 3-1-13
:::

**Ambigüedad.** El enunciado original pide «un error» si el tipo no coincide. R5RS no tiene un
procedimiento para provocar un error, así que la función devuelve un símbolo que lo dice. Otra
ambigüedad: ¿es `'()` del mismo tipo que `'(1 2)`? Aquí sí, porque las dos son listas; con una
clasificación más fina, la vacía podría ser un tipo aparte.

**Otras soluciones.** Las dos condiciones que anteponen, juntas en un `or`. El `or` evalúa de
izquierda a derecha y se detiene en la primera verdadera, así que `(car l)` nunca se evalúa con la
vacía:

::: solucion 3-1-13 con-or
:::

## Ejercicio 3-1-09 — Listas y naturales {#ejercicio-3-1-09}

**El paralelo.** Las dos definiciones tienen la misma forma: un caso base y un constructor que agrega
uno. `'()` es el cero; `cons`, el sucesor; `cdr`, el predecesor, que deshace lo que hizo el
constructor; y `null?`, la pregunta `zero?`, que separa los dos casos.

::: solucion 3-1-09
:::

**Lo que le falta al natural.** `cons` recibe **dos** argumentos y el sucesor, uno: un natural es
una lista cuyos elementos no importan, una cadena de `cons` sin carga. Por eso `car` no tiene pareja.
Al revés, `length` lleva cada lista a su natural olvidando los elementos. La sección 3.6 aprovecha el
paralelo para generar listas desde un número, y la sección 6.8 para demostrar por inducción sobre
listas como sobre naturales.

## Ejercicio 3-1-10 — Si cons agregara al final {#ejercicio-3-1-10}

**Selectores que deshacen un constructor.** Un selector devuelve una de las partes con las que se
armó el dato. Si las listas se armaran con `(con-ultimo l x)`, las partes serían `l` y `x`: los
selectores naturales serían «todos menos el último» y «el último», y la pregunta, la misma `null?`.
Es la misma estructura que `cons`, vista desde el otro extremo.

**Tres constructores.** Con la vacía, `unitaria` y `concatenada`, la lista `(1 2 3)` se puede armar
partiéndola en cualquier lugar, y además concatenando la vacía donde se quiera. Un selector como
«la primera parte» no tendría un valor definido: dependería de cómo se armó la lista, y dos listas
iguales podrían dar respuestas distintas.

**Una sola manera.** Con `'()` y `cons`, cada lista no vacía tiene un único primer elemento y un
único resto: si `(cons x l)` fuera igual a `(cons y m)`, aplicar `car` a los dos lados daría `x = y`,
y `cdr`, `l = m`. Y la vacía no es un `cons`, porque `null?` los separa. Es el argumento del
ejercicio 2-7-09.

::: solucion 3-1-10
:::

## Ejercicio 3-1-11 — ¿Una lista propia? {#ejercicio-3-1-11}

**Ejemplos primero.** `'()` es una lista propia; `(1 2 3)` también, porque su último `cdr` es `'()`;
`(1 2 . 3)` no, porque su último `cdr` es 3; y un símbolo, un número o una cadena no son listas.

**Los casos.** El argumento es cualquier valor, así que hay tres: la vacía, un par, y lo demás. Solo
el par lleva a una llamada, con el `cdr`. El `car` no importa: una lista de listas, o una lista cuyo
elemento es un par con punto, como `((1 2) (3 . 4))`, es propia, porque lo que se mira es la cadena de
`cdr` de arriba.

::: solucion 3-1-11
:::

**Por qué termina.** Cada llamada recibe el `cdr` de un par, un dato más chico. Sin `set-cdr!`, que la
Parte I no usa, no se puede armar una cadena de pares que vuelva sobre sí misma, así que la recursión
llega a algo que no es un par. Con mutación, un par puede tener como `cdr` a sí mismo, y esta función
no terminaría. El `list?` de R5RS sí termina y responde `#f` para esas listas circulares (R5RS,
sección 6.3.2); una manera de lograrlo es el algoritmo de la liebre y la tortuga, que queda para la
Parte II.

**Otras soluciones.** Las tres cláusulas como una fórmula booleana:

::: solucion 3-1-11 con-or
:::

## Ejercicio 3-1-12 — Una especificación inductiva {#ejercicio-3-1-12}

**De la gramática al código.** Cada regla de la gramática es una cláusula del `cond`, y cada vez que
la regla nombra una categoría, el código llama al predicado de esa categoría:

| Regla | Cláusula |
|---|---|
| `<lista-de-simbolos> ::= ()` | `((null? x) #t)` |
| `<lista-de-simbolos> ::= (cons <simbolo> <lista-de-simbolos>)` | `((pair? x) (and (symbol? (car x)) (lista-de-simbolos? (cdr x))))` |
| ningún otro valor | `(else #f)` |

En la segunda gramática, el `car` de un par tiene que ser una `<lista-de-simbolos>`: la cláusula
llama a `lista-de-simbolos?` con el `car`, y a sí misma con el `cdr`. Es el mismo esquema de dos
plantillas que se llaman de la sección, con la lista de pelotas.

::: solucion 3-1-12
:::

**Ambigüedad.** `'(())` es una lista de listas de símbolos: su único elemento es la vacía, que es una
lista de símbolos. Y `'()` es a la vez una lista de símbolos y una lista de listas de símbolos.

**La especificación inductiva.** La gramática dice también que **solo** son listas de símbolos los
valores que se arman con esas dos reglas, aplicadas una cantidad finita de veces. Esa frase permite
demostrar propiedades de todas las listas por inducción, una regla por vez, como en la sección 6.8.
