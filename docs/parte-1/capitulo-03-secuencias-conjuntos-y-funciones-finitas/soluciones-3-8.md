---
search: false
---

# Soluciones de la sección 3.8

Soluciones de los ejercicios de la sección «[3.8 Conjuntos finitos](./seccion-3-8.md)» del
[capítulo 3](./index.md): el ★ del texto y los de su [práctica](./practica-3-8.md), en el orden de la
práctica.

## Ejercicio 3-8-01 — Sin repetidos {#ejercicio-3-8-01}

**Ejemplos primero.** `(sin-repetidos '(b a b c a))` es `(b a c)`: la `b` y la `a` se quedan donde
aparecen por primera vez. `(sin-repetidos '(7 7 7))` es `(7)`, y una lista sin repetidos, como
`(3 1 2)`, queda igual. La vacía da la vacía.

**Los casos.** La recursión va sobre la lista, con la plantilla de siempre: la vacía, y una lista con
primero. El primero **siempre** se queda, porque es su primera aparición. La pregunta es qué hacer con
el resto.

**El diseño en cuatro pasos.**

1. **Un ejemplo.** `(b a b c a)` da `(b a c)`.
2. **Cabeza y cola.** `b` delante de `(a b c a)`.
3. **El resultado sobre la cola.** `(sin-repetidos '(a b c a))` vale `(a b c)`.
4. **Cómo combinar.** Poner `b` delante de `(a b c)` da `(b a b c)`: la `b` queda dos veces. El
   resultado sobre la cola no sirve tal como está, porque todavía tiene la `b`.

**Una versión intermedia que falla.** Con lo que ya se conoce, la idea más directa es la de
`conjunto?`: si el primero vuelve a aparecer en el resto, se descarta, porque el resto ya lo va a
poner.

```scheme
(define (pertenece? x l)
  (cond ((null? l) #f)
        ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(define (sin-repetidos l)
  (cond ((null? l) '())
        ((pertenece? (car l) (cdr l)) (sin-repetidos (cdr l)))
        (else (cons (car l) (sin-repetidos (cdr l))))))

(sin-repetidos '(b a b c a))
```

Da `(b c a)`: cada elemento queda en su **última** aparición. Es la primera versión de `makeset` en
*The Little Schemer*, y es un conjunto correcto, pero no el pedido. La primera prueba falla.

**Corregir el paso 4.** Para que el primero quede adelante, hay que sacarle al resto las **otras**
apariciones del primero, y solo entonces quitar los repetidos del resto. `sin-todos`, de la sección
3.5, hace justamente eso: `(sin-todos 'b '(a b c a))` es `(a c a)`, y `(sin-repetidos '(a c a))` es
`(a c)`. Con `b` delante, `(b a c)`.

::: solucion 3-8-01
:::

**Las dos sobre la misma lista.** Con `(b a b c a)`:

| Versión | Primer paso | Resultado |
|---|---|---|
| la intermedia (con `pertenece?`) | `b` reaparece: se descarta y queda `(sin-repetidos '(a b c a))` | `(b c a)` |
| la pedida (con `sin-todos`) | `b` se queda, y sigue `(sin-repetidos '(a c a))` | `(b a c)` |

**¿Termina?** La llamada no recibe el `cdr` sino algo más corto todavía: `sin-todos` del `cdr`, que
tiene a lo sumo los elementos del `cdr`. La lista se achica en cada paso.

**Otras soluciones.** La versión intermedia conserva la última aparición. Si se invierte la lista, la
primera aparición pasa a ser la última; se quitan los repetidos con la intermedia, y se invierte otra
vez. Es el recurso del doble `reverse`, con `invertida` de la sección 3.7:

::: solucion 3-8-01 doble-invertida
:::

La otra manera lleva un **conjunto de vistos**: al recorrer, un elemento que ya se vio se saltea, y uno
nuevo se pone en el resultado y se agrega a los vistos. `sin-repetidos-ni-vistos` dice en su nombre lo
que devuelve: los elementos de `l` que no están en `vistos`, sin repetir.

::: solucion 3-8-01 con-vistos
:::

**Referencias.** El ejercicio 3-5-02 quitaba solo los repetidos consecutivos, y basta en una lista
ordenada: así arma el vocabulario el ejemplo `3-8-usos`. `conjunto-ordenado`, del ejemplo
`3-8-ordenados`, quita los repetidos y además ordena. En el ejercicio 3-6-45, `anagramas-en` puede
devolver una palabra dos veces; `sin-repetidos` lo corrige.

## Ejercicio 3-8-02 — Pertenencia a un conjunto fijo {#ejercicio-3-8-02}

**Ejemplos primero.** 25 es una moneda, 3 no, y 200 tampoco: no está en el conjunto. `(10 5 100 5)`
son todas válidas; `(10 5 3)` no, por el 3. La lista vacía no tiene ninguna inválida.

**`moneda-valida?`** no necesita recursión propia: es la pertenencia al conjunto `monedas`.

**`todas-validas?`** es el molde «buscar» con un contraejemplo, como `subconjunto?`: la primera
moneda inválida responde `#f`. De hecho, `(todas-validas? l)` es `(subconjunto? l monedas)`, salvo
por los repetidos de `l`, que no molestan.

::: solucion 3-8-02
:::

**La pertenencia, paso a paso.** La tabla sigue `(pertenece? 5 '(2 5 9))` cláusula por cláusula. La
lista no es vacía; su primero, 2, no es 5, y la tercera cláusula sigue con `(5 9)`. Ahí el primero es
5, y la segunda cláusula responde `#t` sin mirar el 9. Todas las llamadas de la traza valen lo
mismo: `(pertenece? 5 '(2 5 9))` es `(pertenece? 5 '(5 9))`, que es `#t`. Con 4 no se cumple ninguna
cláusula del medio, y la recursión llega a la vacía.

**Otras soluciones.** `todas-validas?` con `and`, como `subconjunto-con-and?`:
`(or (null? l) (and (moneda-valida? (car l)) (todas-validas? (cdr l))))`.

## Ejercicio 3-8-03 — ¿Es un conjunto? {#ejercicio-3-8-03}

**Ejemplos primero.** `("Ana" "Bruno" "Ana")` repite a Ana; `(c a f e)` no repite nada. Las cifras
de 2048 son `(8 4 0 2)` al revés, todas distintas; las de 2026 repiten el 2.

**`todos-distintos?`** es `conjunto?` de la sección con otro nombre: un primero que vuelve a aparecer
en el resto responde `#f`; si no, la pregunta pasa al resto. La vacía no repite nada.

**`cifras-distintas?`** compone dos funciones: las cifras de `n` en una lista, y si son distintas. El
orden de las cifras no cambia la respuesta, y por eso alcanza `cifras-al-reves`.

::: solucion 3-8-03
:::

**La conjetura.** Con una lista sin repetidos de `n` elementos, el primero se busca en los `n - 1`
restantes sin encontrarlo, el segundo en `n - 2`, y así. La suma, `n(n - 1)/2`, crece como el
cuadrado de `n`: si la lista se alarga al doble, las comparaciones se multiplican por cuatro. Cuando
los dos primeros son iguales, la primera comparación ya responde, y la cantidad no depende de `n`.
Cuando el repetido está al final, el trabajo es casi el de una lista sin repetidos. La sección 3.10
cuenta las comparaciones con una función que las devuelve.

**Otras soluciones.** `(= (length l) (length (sin-repetidos l)))`, con el ★ 3-8-01: si quitar los
repetidos no acorta la lista, no había ninguno. Hace más trabajo, porque recorre toda la lista aunque
el repetido esté al principio.

## Ejercicio 3-8-04 — El cardinal {#ejercicio-3-8-04}

**Ejemplos primero.** `(rojo azul rojo)` representa `{rojo, azul}`: cardinal 2, aunque la lista tenga
tres elementos. `(5 5 5 5)` tiene cardinal 1; `(1 2 3)`, sin repetidos, 3.

**Las reglas son los casos.** La especificación dice dos cosas, y cada una es una cláusula. El cardinal
del vacío es 0. Una lista con primero es `x` agregado a su resto: si `x` ya pertenece al resto, el
cardinal es el del resto, porque `x` se cuenta allí; si no, es uno más.

**Una versión intermedia que falla.** `length` cuenta todos los elementos, también los repetidos:
`(length '(rojo azul rojo))` es 3. La primera prueba lo muestra.

::: solucion 3-8-04
:::

**Las reglas, a mano.** La tabla calcula el cardinal de `(a b a)`. La `a` reaparece en `(b a)`, así
que el cardinal es el de `(b a)`. La `b` no está en `(a)`: uno más que el de `(a)`. La `a` no está en
el vacío: uno más que el del vacío, que es 0. En total, `1 + (1 + 0)`, que es 2. Cada elemento se
cuenta en su **última** aparición, como en la versión intermedia de `sin-repetidos`.

**Otras soluciones.** `(length (sin-repetidos s))`, con el ★ 3-8-01. Las dos hacen el mismo tipo de
trabajo: buscar cada elemento en lo que queda.

## Ejercicio 3-8-05 — La diferencia {#ejercicio-3-8-05}

**La función sin nombre.** `misterio` recorre `a` y, como `interseccion`, pregunta si cada elemento
pertenece a `b`; pero las ramas están al revés: el que pertenece se descarta, y el que no pertenece se
queda. Con `(1 2 3 4)` y `(2 4)`, se descartan el 2 y el 4, y queda `(1 3)`. Si `b` es vacío no se
descarta nada, y si `a` es vacío no hay nada que recorrer. Con los argumentos cambiados, el resultado
cambia: como la resta, no es conmutativa. Su nombre es **diferencia**, `A − B`.

**Ejemplos primero, para la versión pedida.** `(diferencia '(1 2 3 4) '(4 2 7))` es `(1 3)`: el 4 y el
2 se quitan, y el 7, que no está en `a`, no cambia nada.

**La recursión sobre `b`.** Si `b` es vacío, no hay nada que quitar, y la diferencia es `a`. Si no,
se quita de `a` el primero de `b`, con `sin-primero`, y del resultado se quita el resto de `b`:

```text
(diferencia '(1 2 3 4) '(4 2 7))
= (diferencia '(1 2 3) '(2 7))
= (diferencia '(1 3) '(7))
= (diferencia '(1 3) '())
= (1 3)
```

`sin-primero` quita una sola aparición, y alcanza porque `a` no tiene repetidos. La llamada es la
respuesta, sin nada pendiente: el proceso es iterativo, y `a` hace de acumulador. Su invariante: el
resultado es la diferencia entre `a` y lo que queda de `b`.

::: solucion 3-8-05
:::

**Otras soluciones.** `misterio`, con su nombre: la recursión sobre `a`, con la pertenencia negada. Es
también como MacLennan escribe la diferencia, con dos reglas: el vacío menos `B` es el vacío, y
`x` agregado a `A`, menos `B`, es `A − B` si `x` pertenece a `B`, y `x` agregado a `A − B` si no. La
intersección y el subconjunto, en esa misma notación, son las funciones de la sección.

::: solucion 3-8-05 sobre-el-primero
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: la versión sobre `a` también las pasa,
aunque el enunciado pida la recursión sobre `b`.

## Ejercicio 3-8-06 — Unión sin repetidos {#ejercicio-3-8-06}

**Ejemplos primero.** La unión de `(1 2 5)` y `(2 3)` tiene 1, 2, 3 y 5, en algún orden. Con un
conjunto vacío, es el otro.

**Sin recursión.** `append` junta las dos listas, con el 2 repetido: `(1 2 5 2 3)`. Quitar los
repetidos da un conjunto con los elementos de las dos: `(1 2 5 3)`.

**Con la recursión sobre `b`.** Cada elemento de `b` se agrega a `a` con `agregado`, que no lo pone
si ya está. Cuando `b` se vacía, `a` tiene todos:

```text
(union-por-agregado '(1 2 5) '(2 3))
= (union-por-agregado '(1 2 5) '(3))      ; el 2 ya estaba
= (union-por-agregado '(3 1 2 5) '())
= (3 1 2 5)
```

Como en la diferencia del ejercicio 3-8-05, la llamada está en cola y `a` es el acumulador.

::: solucion 3-8-06
:::

**El orden.** Las dos uniones, y la del texto, dan los mismos elementos en distinto orden: `(1 2 5 3)`,
`(3 1 2 5)` y `(1 5 2 3)`. Por eso las pruebas ordenan el resultado antes de compararlo.

**Referencias.** La unión del texto recorre `a` y deja `b` intacta al final. Cuál de las tres hace
menos comparaciones lo cuenta la sección 3.10.

## Ejercicio 3-8-07 — Subconjunto {#ejercicio-3-8-07}

**`puede-cursar?`** es una inclusión: las correlativas tienen que ser un subconjunto de las
aprobadas. Una materia sin correlativas se puede cursar siempre, porque el vacío está incluido en
cualquier conjunto.

**`subconjunto-ordenado?`, desde las reglas.** Cada regla es una cláusula, en el mismo orden. Con
`(2 7)` y `(1 2 5 7)`: el 2 es mayor que el 1, y se avanza en `b`; los dos primeros son 2, y avanzan
los dos; el 7 es mayor que el 5, y se avanza en `b`; los dos son 7; `a` se vació: `#t`. Con `(2 6)`,
al llegar al 6 el primero de `b` es 7, mayor: el 6 no puede estar más adelante, y la respuesta es
`#f`.

**Una versión intermedia que falla.** Si se olvida la segunda regla, con `(2 9)` y `(1 2 5 7)` la
recursión llega a `b` vacío y pide `(car '())`: un error. La prueba «falta uno al final» lo muestra.

::: solucion 3-8-07
:::

**Paso a paso.** La tabla sigue `(subconjunto? '(2 4) '(4 3 2))`: el 2 pertenece, el 4 pertenece, y
el vacío está incluido. Al revés no: el 3 no está en `(2 4)`.

**Referencias.** `subconjunto-ordenado?` recorre las dos listas una sola vez, como
`interseccion-ordenada`; `subconjunto?` busca cada elemento de `a` en todo `b`. La sección 3.10
compara los dos.

## Ejercicio 3-8-08 — Iguales como conjuntos {#ejercicio-3-8-08}

**Las predicciones.** `conjuntos-iguales?` pregunta la inclusión en los dos sentidos, y no le importan
ni el orden ni los repetidos: `(1 1 2)` y `(2 1)` son el mismo conjunto. `equal?` compara listas, y
para ella cuentan los dos: `(1 2 3)` y `(3 1 2)` son distintas, y `(1 1 2)` y `(1 2)` también. Un
caso sutil: `((1 2))` y `((2 1))` son conjuntos de **un** elemento, y esos elementos son listas
distintas, que se comparan con `equal?`.

**`permutacion?`, ejemplos primero.** `(3 1 2 1)` y `(1 1 3 2)` son permutaciones: los mismos
elementos, el 1 dos veces en cada una. `(3 1 2 1)` y `(1 3 2)` no, porque a la segunda le falta un 1,
aunque como conjuntos sean iguales.

**Los casos.** La recursión va sobre `a`. Cada elemento de `a` **tacha** una aparición en `b`, con
`sin-primero`; si no la encuentra, la respuesta es `#f`. Cuando `a` se vacía, `b` también tiene que
estar vacía: si no, le sobra algo.

**Una versión intermedia que falla.** Si el caso base devuelve `#t` sin mirar `b`, `(1 2)` resulta
permutación de `(2 1 2)`: el 2 que sobra no se ve. La prueba «sobra uno» lo muestra.

::: solucion 3-8-08
:::

**Otras soluciones.** Para números, ordenar las dos listas con `sort` y compararlas con `equal?`:
ordenadas, dos permutaciones quedan iguales.

::: solucion 3-8-08 ordenando
:::

**Referencias.** Una lista leída sin orden pero con repeticiones es una **bolsa**, la cuarta casilla
de la tabla del texto; `permutacion?` es la igualdad de bolsas.

## Ejercicio 3-8-09 — Las que están en el diccionario {#ejercicio-3-8-09}

**Ejemplos primero.** De `("gato" "gatto" "perro")` quedan `"gato"` y `"perro"`: `"gatto"` está mal
escrita. De `("sol" "y" "sol" "mar")` quedan los dos `"sol"` y `"mar"`: las repeticiones se conservan.

**`en-el-diccionario`** es el molde «filtrar» de la sección 3.5, con la pertenencia al diccionario
como pregunta. Es la intersección del texto, salvo que la lista de palabras puede tener repetidos.

**`albumes`** se arma con dos piezas: primero el álbum de cada canción, con el molde «transformar»
(el segundo elemento de cada lista, `(car (cdr …))`), y después `sin-repetidos`.

::: solucion 3-8-09
:::

**Otras soluciones.** `album-de-cada-una` puede agregar con `agregado` en lugar de `cons`, y entonces
no hace falta `sin-repetidos` al final; los álbumes quedan en el orden de su **última** aparición, y
las pruebas, que piden el de la primera, fallan.

## Ejercicio 3-8-10 — La imagen de un conjunto {#ejercicio-3-8-10}

**Ejemplos primero.** Los restos de `(4 7 9 12 5)` al dividir por 3 son `(1 1 0 0 2)`, y la imagen es
`{0, 1, 2}`. `(3 6 9 12)` tiene imagen `{0}`: cuatro elementos y un solo valor.

**Dos pasos.** Transformar cada elemento, con el molde de la sección 3.5, da una lista con
repeticiones; `sin-repetidos` la vuelve conjunto. La imagen puede tener menos elementos que el
conjunto, nunca más.

::: solucion 3-8-10
:::

**¿Por qué no el seno?** MacLennan pide la imagen por el seno. Sus valores son inexactos, y dos
elementos distintos casi nunca dan exactamente el mismo número, así que la imagen tendría los mismos
elementos que el conjunto. Con restos, los repetidos aparecen y se ven.

**Otras soluciones.** En una sola pasada: el valor del primero se agrega a la imagen del resto solo si
no está, como hace `agregado`. Cada valor queda en el lugar de su última aparición, y las pruebas lo
aceptan, porque ordenan el resultado.

::: solucion 3-8-10 en-una-pasada
:::

## Ejercicio 3-8-11 — Comprensiones de Haskell {#ejercicio-3-8-11}

**Leer una comprensión.** `[x | x <- l, x < n]` se lee «los `x` de `l` tales que `x < n`»: la parte
después de `<-` dice qué lista se recorre, y lo que sigue a la coma es la condición. Lo que va antes
de la barra es lo que se pone en el resultado.

**De la comprensión a la plantilla.** Una comprensión con condición es el molde «filtrar»: si el
primero cumple, va delante del resultado del resto, y si no, se saltea. Si lo de antes de la barra no
es `x` sino una expresión, como `2 * x`, el que cumple se **transforma** antes de ponerlo: es filtrar
y transformar en una sola pasada.

::: solucion 3-8-11
:::

**Las dos últimas.** `diferencia-de-listas` e `interseccion-de-listas` son `misterio` y la
`interseccion` del texto. Como trabajan sobre listas, conservan las repeticiones de `a`:
`(interseccion-de-listas '(1 2 1 3) '(1 3))` es `(1 1 3)`.

**Referencias.** El capítulo 5 escribe todas estas con `filtrar` y `map`, que reciben la condición y la
transformación como argumentos.

## Ejercicio 3-8-12 — Diferencia simétrica {#ejercicio-3-8-12}

**Ejemplos primero.** Con `(1 2 3 4)` y `(3 4 5)`, el 1 y el 2 están solo en el primero, y el 5 solo
en el segundo: `{1, 2, 5}`. Si los conjuntos son iguales, es el vacío; si no se cortan, es la unión.

**Sin recursión nueva.** Los que están solo en `a` son `A − B`, y los que están solo en `b`, `B − A`.
La diferencia simétrica es su unión.

::: solucion 3-8-12
:::

**Otras soluciones.** Todos los elementos, menos los que están en los dos: la diferencia entre la unión
y la intersección.

::: solucion 3-8-12 sin-los-comunes
:::

Las dos dan el mismo conjunto, aunque no la misma lista. La prueba «es conmutativa» compara `a` con `b`
y `b` con `a`, ordenadas.

## Ejercicio 3-8-13 — Exactamente un par repetido {#ejercicio-3-8-13}

**Ejemplos primero.** `(a b c b)`: la `b` aparece dos veces y las demás una: `#t`. `(a b a b)` tiene
dos pares, `(a a a)` una terna, y `(a b c)` ningún repetido: las tres dan `#f`.

**Los casos.** La vacía no tiene ningún par. Con un primero `x`:

- si `x` no vuelve a aparecer, aparece una sola vez, y la respuesta es la del resto;
- si vuelve a aparecer, `x` es el único repetido posible: el resto tiene que ser un **conjunto**. Así
  `x` está una sola vez más, y ningún otro se repite.

**Una versión intermedia que falla.** Responder `#t` apenas el primero reaparece no mira el resto:
`(a b a b)` daría `#t`.

::: solucion 3-8-13
:::

**Otras soluciones.** Con `sin-primero`, que el enunciado da ya escrita: la lista tiene repetidos, y
quitando **una** aparición de algún elemento deja de tenerlos.

::: solucion 3-8-13 quitando-uno
:::

Y una cuenta: si hay un solo par, quitar los repetidos acorta la lista en exactamente un elemento.

::: solucion 3-8-13 contando
:::

## Ejercicio 3-8-14 — Los que aparecen una sola vez {#ejercicio-3-8-14}

**Ejemplos primero.** En `("sol" "mar" "sol" "luna")`, `"sol"` aparece dos veces: quedan `"mar"` y
`"luna"`. Con `("eco" "eco" "eco" "voz")` queda `"voz"`.

**La lista entera hace falta.** Para saber si un elemento aparece una sola vez, hay que contarlo en
**toda** la lista, no en el resto: el segundo `"sol"` aparece una sola vez en su resto. Por eso la
recursión va sobre una copia, los candidatos, y la lista entera pasa sin cambios. Es el molde
«filtrar» con la pregunta `(= (apariciones x l) 1)`.

**Una versión intermedia que falla.** Con la recursión sobre la lista y la pregunta sobre el resto,
`("sol" "mar" "sol" "luna")` da `("mar" "sol" "luna")`: el último `"sol"` parece único.

::: solucion 3-8-14
:::

**Otras soluciones.** Con dos conjuntos: los repetidos, que son los que reaparecen más adelante, y la
lista sin ellos.

::: solucion 3-8-14 quitando-los-repetidos
:::

## Ejercicio 3-8-15 — La intersección de muchos {#ejercicio-3-8-15}

**Ejemplos primero.** `(a b c d)`, `(c a e)` y `(f a c)` tienen en común la `a` y la `c`. Con un
solo conjunto, la intersección es ese conjunto.

**El caso base.** Es el molde de las listas no vacías de la sección 3.4, como el mínimo: la lista de
un conjunto. Con dos o más, el primero se interseca con lo común a los demás.

**Una versión intermedia que falla.** Con la vacía como caso base y `'()` como valor, la última
intersección es con el vacío, y el resultado es siempre `()`. Es el error de `producto-con-cero` de
la sección 3.4: un caso base que no es el neutro.

::: solucion 3-8-15
:::

**El neutro que falta.** El neutro de la intersección tendría que dejar igual a cualquier conjunto:
tener todos los elementos posibles. Ese conjunto no se puede escribir como una lista, y por eso el
contrato pide una lista no vacía. La unión de muchos sí puede partir de la vacía, que es su neutro.

## Ejercicio 3-8-16 — El prototipo completo {#ejercicio-3-8-16}

**El plan.** Las ocho operaciones dependen unas de otras: `pertenece?` primero, porque la usan casi
todas; `agregado` pregunta antes de poner; el cardinal es el largo, porque no hay repetidos.
`interseccion` y `diferencia` filtran `a` con la pertenencia a `b`, una para cada lado; `subconjunto?`
busca un elemento de `a` que no esté en `b`.

**La unión, con `agregado`.** Cada elemento de `a` se agrega a la unión del resto con `b`. Es la unión
del texto, escrita con una operación del prototipo en lugar de repetir su pregunta.

::: solucion 3-8-16
:::

**Las pruebas son las leyes.** Las primeras pruebas son leyes de la especificación: nada pertenece al
vacío, lo agregado pertenece, agregar dos veces es agregar una. Cualquier otra representación del
mismo prototipo tiene que pasarlas.

## Ejercicio 3-8-17 — Otras definiciones de subconjunto {#ejercicio-3-8-17}

**Por la intersección.** `A ∩ B` siempre está incluida en `A`. Si además tiene tantos elementos como
`A`, es `A` entera, y entonces cada elemento de `A` está en `B`. Comparar los cardinales evita la
igualdad de conjuntos, que usaría `subconjunto?` y daría vueltas en círculo.

**Por la unión.** `B` siempre está incluido en `A ∪ B`. Si la unión no tiene más elementos que `B`,
`A` no le agregó nada.

**El subconjunto propio.** `A` incluido en `B` y distinto de `B`. Si ya se sabe que `A` está incluido
en `B`, son distintos exactamente cuando `B` tiene más elementos.

::: solucion 3-8-17
:::

**Cuántas inclusiones.** La versión ingenua calcula tres: la del `and` y las dos de
`conjuntos-iguales?`, una de las cuales repite la primera. Preguntar solo `(subconjunto? b a)` baja a
dos, y comparar largos, a una. Los tres usos del cardinal valen porque las listas no tienen
repetidos.

**Referencias.** Que las tres definiciones de subconjunto son equivalentes se demuestra en la sección
6.8.

## Ejercicio 3-8-18 — Elegir un elemento {#ejercicio-3-8-18}

**La idea.** Las funciones de elección hacen con un conjunto lo que `car` y `cdr` hacen con una lista:
dan un elemento y lo que queda. `vacio?` hace de `null?`. Con ellas, la plantilla de recursión es la
misma, y ninguna función mira cómo está guardado el conjunto.

**`pertenece?`, `union` y `subconjunto?`** son las de la sección con los nombres cambiados. La unión
usa `agregado`, para no repetir. **`como-lista`** copia los elementos a una lista: si mañana el
conjunto se guarda de otra manera, sigue dando una lista.

**El mínimo.** Es el molde «máximo» de la sección 3.4: un conjunto de un elemento, que se reconoce
porque `(sin-ese s)` es vacío, tiene ese elemento como mínimo; si no, el menor entre el elegido y el
mínimo del resto.

::: solucion 3-8-18
:::

**Lo que Verificar no ve.** Las pruebas comprueban valores, y no pueden ver si una función usa `car`
en lugar de `alguno`. La comprobación es otra: cambiar la representación (por ejemplo, `alguno` como
el último elemento) y ver que las funciones siguen dando el mismo conjunto.

**Referencias.** El ejercicio 3-8-22 ordena un conjunto con estas mismas funciones.

## Ejercicio 3-8-19 — MCD con listas de divisores {#ejercicio-3-8-19}

**Ejemplos primero.** Los divisores de 84 son `(1 2 3 4 6 7 12 14 21 28 42 84)`, y los de 36,
`(1 2 3 4 6 9 12 18 36)`. Los comunes son `(1 2 3 4 6 12)`, y el mayor, 12.

**Composición.** No hace falta recursión nueva: el resultado sale de componer tres funciones
conocidas. La intersección nunca es vacía, porque 1 divide a los dos, y por eso `maximo`, que pide
una lista no vacía, se puede aplicar.

::: solucion 3-8-19
:::

**Otras soluciones.** `divisores` da los divisores en orden creciente, y la intersección conserva el
orden de su primer argumento: el mayor común es el último.

::: solucion 3-8-19 el-ultimo
:::

**Comparado con Euclides.** El algoritmo de Euclides, del ejercicio 2-6-18, y `gcd`, de R5RS, dan el
mismo valor, como comprueba la última prueba. Euclides divide unas pocas veces; esta versión prueba
cada candidato hasta cada número y después interseca. Es la conjetura que la sección 3.10 pone a
prueba.

## Ejercicio 3-8-20 — Intersección y múltiplos {#ejercicio-3-8-20}

**Ejemplos primero.** 21 es múltiplo de 7, y por eso de alguno de `(2 7)`. 30 es múltiplo de 2, 3 y
5; 20 no lo es de 3. De los números de 2 a 12, sin los múltiplos de 2 ni de 3, quedan 5, 7 y 11.

**Dos búsquedas.** `multiplo-de-alguno?` es el molde «buscar»: el primer divisor que divide a `n`
responde `#t`. `multiplo-de-todos?` busca un contraejemplo, como `subconjunto?`: el primero que no
divide responde `#f`. Con la lista vacía, la primera responde `#f` y la segunda `#t`, como `or` y
`and` sin argumentos.

**El filtro.** `sin-multiplos` deja pasar los que no son múltiplos de ninguno: es la diferencia entre
la lista y el conjunto de los múltiplos, sin escribir ese conjunto.

::: solucion 3-8-20
:::

**Referencias.** Con `(2 3 5 7)` como divisores, `sin-multiplos` es un paso de la criba de Eratóstenes.
La guía de origen escribía estas funciones completando una plantilla con `lambda`; el capítulo 5
vuelve a esa forma.

## Ejercicio 3-8-21 — Lo que falta para una receta {#ejercicio-3-8-21}

**Ejemplos primero.** Para la tortilla, con huevo, sal y papa, falta la cebolla. La ensalada se puede
hacer con cebolla, tomate, lechuga y aceite: no falta nada. Con huevo, papa, cebolla, lechuga y tomate
se pueden hacer la tortilla y la ensalada, y no los panqueques.

**Separar el nombre.** El `car` de una receta es su nombre, y el `cdr`, sus ingredientes: el conjunto
con el que se trabaja. Con eso, `faltantes` es una diferencia y `se-puede-hacer?` una inclusión.

**`recetas-posibles`** es el molde «filtrar», que guarda el nombre de cada receta posible y no la
receta entera.

::: solucion 3-8-21
:::

**Otra aplicación.** MacLennan pide pensar una aplicación propia. Algunas: los alumnos que cursan dos
materias a la vez, las palabras de un texto que no están en un diccionario, los permisos de un usuario
que pide una operación.

## Ejercicio 3-8-22 — Ordenar un conjunto {#ejercicio-3-8-22}

**Por mínimos.** El mínimo va primero; los demás, sin él, se ordenan con la misma función. La
recursión no va sobre `(sin-ese s)` sino sobre el conjunto sin su mínimo, que también tiene un
elemento menos. Es el ordenamiento por selección del ejercicio 3-6-24.

**Por inserción.** Se elige un elemento cualquiera, `(alguno s)`, se ordenan los demás y se lo inserta
en su lugar. Es el ordenamiento por inserción de la sección 3.6, con `alguno` y `sin-ese` en lugar de
`car` y `cdr`.

::: solucion 3-8-22
:::

**Por qué dan lo mismo.** Las dos devuelven los elementos del conjunto en orden creciente, y hay una
sola lista así, porque el conjunto no tiene repetidos.

## Ejercicio 3-8-23 — Producto cartesiano de conjuntos {#ejercicio-3-8-23}

**Ejemplos primero.** El producto de `(a b)` y `(1 2)` tiene cuatro pares: `(a 1)`, `(a 2)`, `(b 1)` y
`(b 2)`. Si los dos conjuntos tienen 3 y 4 elementos, el producto tiene 12; si uno es vacío, el
producto también.

**`pares-delante`.** Su contrato dice qué devuelve: los pares de `x` con cada elemento de `b`, delante
de `resto`. Con `b` vacío, no hay pares, y queda `resto`.

**El producto.** Los pares del primero de `a` van delante del producto del resto de `a`: ese producto
es el `resto` de `pares-delante`. Así no hace falta concatenar.

**Los menús.** Generar y filtrar: `producto-de-listas`, del ejercicio 3-6-20, da los doce menús
posibles, cada uno como una lista de tres platos; `los-que-alcanzan` se queda con los que no pasan del
presupuesto, y de cada uno guarda los nombres.

::: solucion 3-8-23
:::

**Referencias.** El producto del ejercicio 3-6-20 concatenaba los pares de cada elemento con los del
resto; este los pone directamente delante. La sección 3.10 cuenta los `cons` de los dos.
