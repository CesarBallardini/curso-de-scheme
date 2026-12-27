---
prev:
  text: "3.2 Seleccionar elementos"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-2
next:
  text: "3.4 Reducir"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-4
---

# 3.3 Concatenar

Las funciones de la sección 3.2 recorrían una lista y devolvían uno de sus elementos, o la misma
lista con un elemento menos. Esta sección arma listas nuevas a partir de **dos** listas, o de una
lista y su orden: juntar la lista de compras de la semana con la de la feria, dar vuelta el orden
de los días, mezclar las dos mitades de un mazo de cartas. La primera de esas funciones,
`concatenada`, es la primitiva `append` de R5RS escrita a mano, y casi todo lo demás de la sección
se apoya en ella.

## Juntar dos listas

`concatenada` recibe dos listas y devuelve una con los elementos de la primera seguidos de los de
la segunda: `(concatenada '(mate cafe) '(te leche))` vale `(mate cafe te leche)`. La plantilla de la
sección 3.1 recorre **una** lista, y aquí hay dos. ¿Sobre cuál va la recursión?

Para decidirlo, conviene escribir todos los casos. Cada lista es vacía o un `cons`, así que hay
cuatro combinaciones, y para cada una se puede decir qué devuelve `concatenada`:

| | `l2` es vacía | `l2` es un `cons` |
|---|---|---|
| `l1` es vacía | `'()` | `l2` |
| `l1` es un `cons` | `l1` | el primero de `l1`, delante de lo demás |

La fila de arriba responde `l2` en las dos columnas: si `l1` es vacía, la respuesta es la segunda
lista, sea cual sea. La fila de abajo también responde lo mismo en las dos columnas, si se la mira
bien: con `l2` vacía, «el primero de `l1` delante de lo demás» es `l1`. Los cuatro casos son **dos**,
y los dos preguntan solo por `l1`. La segunda lista no se mira nunca: se deja pasar entera.

El caso de un `cons` se diseña con los cuatro pasos de la sección 1.8, con
`(concatenada '(mate cafe) '(te leche))`:

1. El resultado esperado es `(mate cafe te leche)`.
2. La primera lista es `mate` delante de `(cafe)`.
3. Con el resto de la primera, `(concatenada '(cafe) '(te leche))` vale `(cafe te leche)`, y se
   acepta como dado: es un problema de la misma forma, y más chico.
4. Para llegar a `(mate cafe te leche)` falta poner `mate` adelante: `(cons (car l1) …)`.

::: ejemplo 3-3-concatenada la concatenación de dos listas
<small>Fuentes: ML-3-ej2, PDR-RES-010, HtDP2e-ej-391, FRSF-guia2-ej6, C311-a1-8,
PY-fa22-disc10.list-concat, CHI-EJ-2.7, UCO13-P4-E9, L5-ej14, TSPL-2.8.2, CS017-F17-HW4-3,
C211-24-Lec21, RFSE-ej-append.</small>
:::

- **Dos ecuaciones.** La función dice dos cosas, una por caso:
  `(concatenada '() l2)` es `l2`, y `(concatenada (cons x r) l2)` es `(cons x (concatenada r l2))`.
  La primera dice que la vacía es el **neutro** de la concatenación, como el 0 de la suma: no
  agrega nada. El archivo muestra que lo es de los dos lados, aunque la función solo pregunte por el
  izquierdo. La concatenación es además **asociativa**, como la suma:
  `(concatenada a (concatenada b c))` y `(concatenada (concatenada a b) c)` valen lo mismo. No es
  conmutativa: el orden de las dos listas importa.
- **La traza.** Cada paso usa una de las dos ecuaciones:

  ```text
  (concatenada '(mate cafe) '(te leche))
  = (cons 'mate (concatenada '(cafe) '(te leche)))
  = (cons 'mate (cons 'cafe (concatenada '() '(te leche))))
  = (cons 'mate (cons 'cafe '(te leche)))
  = (mate cafe te leche)
  ```

  Es la forma en «V» de `largo`: los `cons` quedan pendientes mientras la primera lista se acaba, y
  se aplican a la vuelta. La primera lista tiene dos elementos, y hay dos `cons` pendientes.
- **La primera se copia, la segunda se comparte.** Los `cons` pendientes arman pares **nuevos**
  para `mate` y `cafe`; la segunda lista, en cambio, se devuelve tal cual en el último paso, y el
  resultado **termina en sus mismos pares**. Con `bebidas` igual a `(te leche)` y `todas` igual a
  `(concatenada '(mate cafe) bebidas)`, el archivo pregunta `(eq? (cdr (cdr todas)) bebidas)`, y la
  respuesta es `#t`: no es una lista igual, es la misma. Dibujadas juntas, la lista `(mate cafe)` y
  el resultado:

  ```dot cajas
  digraph {
    { rank=same; p1 p2 }
    { rank=same; r1 r2 b1 b2 }
    primera [shape=plaintext, label="(mate cafe)"]
    todas [shape=plaintext, label="todas"]
    bebidas [shape=plaintext, label="bebidas"]
    p1 [label="<car> |<cdr> "]
    p2 [label="<car> |<cdr> ⏚"]
    r1 [label="<car> |<cdr> "]
    r2 [label="<car> |<cdr> "]
    b1 [label="<car> |<cdr> "]
    b2 [label="<car> |<cdr> ⏚"]
    mate1 [shape=plaintext, label="mate"]
    cafe1 [shape=plaintext, label="cafe"]
    mate [shape=plaintext, label="mate"]
    cafe [shape=plaintext, label="cafe"]
    te [shape=plaintext, label="te"]
    leche [shape=plaintext, label="leche"]
    primera -> p1 [dir=forward]
    todas -> r1 [dir=forward]
    bebidas -> b1 [dir=forward]
    p1:cdr:c -> p2
    r1:cdr:c -> r2
    r2:cdr:c -> b1
    b1:cdr:c -> b2
    p1:car:c -> mate1
    p2:car:c -> cafe1
    r1:car:c -> mate
    r2:car:c -> cafe
    b1:car:c -> te
    b2:car:c -> leche
  }
  ```

  Los dos pares de `(mate cafe)` tienen su copia en el resultado, y el `cdr` de la segunda copia
  señala el primer par de `bebidas`. Como en la Parte I ningún par cambia después de armado,
  compartir no se nota en ningún valor, y ahorra trabajo.
- **`copia`, un caso particular.** Con la segunda lista vacía, `concatenada` copia la primera:
  es `copia`, de la sección 1.8, con `l2` en el lugar de `'()`.
- **Cuánto trabaja.** Un `cons` por cada elemento de la **primera** lista; la segunda, por larga
  que sea, no suma trabajo. Juntar una lista de tres elementos con una de mil cuesta tres `cons`, y
  juntarlas al revés, mil. La sección 3.10 cuenta estos pasos.

Para probar una variante: escribir la traza de `(concatenada '(1) '(2 3 4))` y contar sus `cons`;
predecir `(concatenada '(a b) 'c)`, en el que la segunda no es una lista, y explicar por qué no da
un error (el ejercicio 3-3-03 lo pregunta).

::: actividad Los argumentos cambiados
*The Scheme Programming Language* propone este experimento: ¿qué pasa si, en la llamada recursiva,
las dos listas cambian de lugar? Predecir el valor de las dos llamadas antes de ejecutar el bloque.

```scheme
(define (concatenada-cambiada l1 l2)
  (if (null? l1)
      l2
      (cons (car l1) (concatenada-cambiada l2 (cdr l1)))))

(concatenada-cambiada '(a b c) '(1 2 3))
(concatenada-cambiada '(a b) '(1 2 3 4))
```
:::

El resultado ya no es la concatenación: `(a 1 b 2 c 3)` y `(a 1 b 2 3 4)`. En cada llamada, la
lista que acaba de dar su primer elemento pasa al segundo lugar, y la otra da el próximo: las dos
listas se turnan. Cuando una se acaba, lo que queda de la otra va al final. Es una función útil,
pero con otro nombre: **intercalar**, la operación con la que más abajo se baraja un mazo de cartas.

El ejercicio de la sección usa `concatenada` como pieza: juntar no dos listas, sino todas las de una
lista.

::: ejercicio 3-3-01 Aplanar un nivel
★ **(1)** Escribir `aplanada-un-nivel`, que recibe una lista de listas y devuelve la concatenación de
todas, en orden. Por ejemplo, `(aplanada-un-nivel '((a b) (c) () (d e)))` vale `(a b c d e)`. ¿Qué
tiene que valer para la lista vacía?

<small>Fuentes: NAV-9.13, ML-3.36, MIC-ej-concatenar.</small>
:::

[Solución del ejercicio 3-3-01](./soluciones-3-3.md#ejercicio-3-3-01)

::: haskell
En Haskell, `concatenada` es el operador `++`, y sus dos ecuaciones son las de esta sección, con la
coincidencia de patrones de la sección 3.1. `aplanada-un-nivel` es `concat`. En ML, el operador se
escribe `@`.

```haskell
(++) :: [a] -> [a] -> [a]
[]     ++ ys = ys
(x:xs) ++ ys = x : (xs ++ ys)

concat :: [[a]] -> [a]
concat []       = []
concat (xs:xss) = xs ++ concat xss
```

La firma de `++` muestra la diferencia con `:`, el `cons` de Haskell, que es `a -> [a] -> [a]`:
`:` recibe un elemento y una lista, y `++` recibe dos listas.
:::

## Dar vuelta una lista

`reversa` devuelve los elementos de una lista en el orden contrario: `(reversa '(lunes martes
miercoles))` vale `(miercoles martes lunes)`. La sección 1.8 usó la primitiva `reverse`; aquí se
escribe con la plantilla, siguiendo otra vez los cuatro pasos:

1. El resultado esperado es `(miercoles martes lunes)`.
2. La lista es `lunes` delante de `(martes miercoles)`.
3. La reversa del resto es `(miercoles martes)`, y se acepta como dada.
4. Para llegar a `(miercoles martes lunes)`, `lunes` tiene que ir **al final** de esa lista. Poner
   adelante es `cons`; poner al final es `con-ultimo`, del ejercicio 1-8-11.

Falta una pregunta antes de escribir el caso base: ¿qué es la reversa de la lista vacía? Podría
pensarse que no tiene sentido dar vuelta algo que no tiene nada, y que es un error. Pero la vacía,
leída al revés, sigue siendo la vacía, y con esa respuesta el paso 4 funciona también para una lista
de un elemento: `(con-ultimo '() 'x)` es `(x)`. La reversa de `'()` es `'()`.

::: ejemplo 3-3-reversa-ingenua la reversa, con con-ultimo
<small>Fuentes: L99-P05 (problema 5 de *Ninety-Nine Lisp Problems*, de Werner Hett, primera parte,
reescrito), ML-3.82, 61A-L4.8, CHI-EJ-2.3, C311-a1-9, PDR-RES-007.1, UA-T2-4.3, ST98-PS3-T1.</small>
:::

- **La traza.** La reversa del resto se calcula primero, y el primero espera para ir al final:

  ```text
  (reversa '(lunes martes miercoles))
  = (con-ultimo (reversa '(martes miercoles)) 'lunes)
  = (con-ultimo (con-ultimo (reversa '(miercoles)) 'martes) 'lunes)
  = (con-ultimo (con-ultimo (con-ultimo (reversa '()) 'miercoles) 'martes) 'lunes)
  = (con-ultimo (con-ultimo (con-ultimo '() 'miercoles) 'martes) 'lunes)
  = (con-ultimo (con-ultimo '(miercoles) 'martes) 'lunes)
  = (con-ultimo '(miercoles martes) 'lunes)
  = (miercoles martes lunes)
  ```

- **Solo el primer nivel.** `(reversa '((1 2) 3 (4 5)))` vale `((4 5) 3 (1 2))`: los elementos
  cambian de lugar, pero un elemento que es una lista no se da vuelta por dentro. Dar vuelta
  también las sublistas es una recursión sobre árboles, el ejercicio 4-5-01.
- **Con `concatenada`.** Poner `x` al final de una lista es concatenarle la lista de un elemento
  `(list x)`, y `reversa-con-concatenada` lo escribe así. Es la versión de las ecuaciones de
  Haskell del recuadro de la sección 3.1: `reverse (x:xs) = reverse xs ++ [x]`.
- **Una versión ingenua.** Cada `con-ultimo` recorre **toda** la lista que recibe para llegar al
  final: para dar vuelta una lista de cuatro elementos, recorre una de cero, después una de uno,
  una de dos y una de tres. Con mil elementos, son casi medio millón de pasos. La sección 3.7
  escribe `invertida`, que da vuelta la lista en un solo recorrido, y la sección 3.10 cuenta los
  pasos de cada una. `reverse` hace lo mismo que `invertida`.

Para probar una variante: escribir la traza de `(reversa-con-concatenada '(a b c))`; predecir
`(reversa (list (reversa '(1 2)) 3))`.

Una lista que se lee igual en los dos sentidos es **capicúa**, como un número capicúa (el ejercicio
1-8-30 lo preguntaba con cifras).

::: ejercicio 3-3-02 ¿Capicúa?
★ **(1)** Escribir `capicua?`, que responde si una lista se lee igual de izquierda a derecha que de
derecha a izquierda. Por ejemplo, `(capicua? '(n e u q u e n))` vale `#t`, y
`(capicua? '(s a l t a))`, `#f`.

<small>Fuentes: L99-P06 (problema 6 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito),
CA-ej-palindrome-listas, 6090-HW5-1.</small>
:::

[Solución del ejercicio 3-3-02](./soluciones-3-3.md#ejercicio-3-3-02)

## Dos listas a la vez: el barajado perfecto

Un **barajado perfecto** separa un mazo en dos mitades iguales y lo vuelve a armar tomando una carta
de cada mitad, por turno, sin que ninguna quede fuera de lugar. Con un mazo de ocho cartas
numeradas, las mitades son `(1 2 3 4)` y `(5 6 7 8)`, y el mazo barajado es `(1 5 2 6 3 7 4 8)`.
Las piezas ya están casi todas escritas: `primeros`, del ejercicio 3-2-08, da la mitad de arriba, y
`sin-los-primeros`, del 1-8-49, la de abajo. Falta juntarlas.

::: ejemplo 3-3-barajado el barajado perfecto
<small>Fuente: CA-ej-perfect-shuffle.</small>
:::

- **Recorrer dos listas a la vez.** `intercalada` toma la primera carta de cada mitad, las pone en
  ese orden, y sigue con **los dos restos**: la llamada recursiva recibe `(cdr a)` y `(cdr b)`. Es
  como `n-esimo`, de la sección 3.2, donde la lista y el número bajaban juntos; aquí bajan dos
  listas.
- **Rojas y negras.** Si una mitad tiene solo cartas rojas y la otra solo negras, el mazo
  barajado alterna los colores: `(intercalada '(roja roja roja) '(negra negra negra))` vale
  `(roja negra roja negra roja negra)`. Es una manera de ver qué hace la función sin seguir los
  números.
- **Una precondición.** `intercalada` pregunta solo si `a` es vacía: supone que las dos listas
  tienen el mismo largo, y en el barajado lo tienen, porque el mazo tiene una cantidad par de
  cartas. El ejercicio 3-3-07 escribe una `intercalada` para listas de cualquier largo.
- **`barajada`.** Nombra la mitad del largo con `let`, una vez, y con ella parte el mazo y lo
  intercala. La carta de arriba no se mueve nunca, porque es la primera de la primera mitad, y la de
  abajo tampoco.
- **¿Vuelve al orden?** Barajar el mazo de ocho tres veces lo devuelve al orden de partida. Con 52
  cartas, el archivo muestra las primeras y las últimas del primer barajado, y el ejercicio 3-6-21
  cuenta cuántos barajados hacen falta para que vuelva al orden: una cuenta que necesita comparar
  dos listas, el tema de la sección 3.6.

Para probar una variante: barajar el mazo de ocho con `(intercalada (sin-los-primeros 4 mazo-de-8)
(primeros 4 mazo-de-8))`, con la mitad de abajo primero, y contar cuántos barajados así hacen falta
para volver al orden; predecir qué pasa con un mazo de siete cartas.

## cons, list y concatenada

Hay tres maneras de armar una lista con otras, y cada una recibe algo distinto. La sección 3.1 las
comparó con dos listas; esta actividad las repasa antes de la práctica.

::: actividad Tres constructores
Predecir qué devuelve cada llamada, y cuántos elementos tiene el resultado. Después, ejecutar el
bloque y dibujar con cajas y punteros el resultado de la primera.

```scheme
(define a '(1 2))
(define b '(3 4))

(cons a b)
(list a b)
(append a b)
```
:::

Las tres respuestas son `((1 2) 3 4)`, `((1 2) (3 4))` y `(1 2 3 4)`, de tres, dos y cuatro
elementos. La diferencia se ve en lo que recibe cada una:

| Constructor | Recibe | Devuelve |
|---|---|---|
| `cons` | un elemento y una lista | la lista con un elemento más, adelante |
| `list` | cualquier cantidad de elementos | una lista con esos elementos, uno por argumento |
| `concatenada` (`append`) | dos listas | una lista con los elementos de las dos |

Una lista pasada a `cons` como primer argumento, o a `list` como cualquiera, es **un elemento** del
resultado, aunque tenga muchos. Solo `concatenada` mira dentro de las dos listas que recibe.

## Lo que viene

La sección 3.4 vuelve a recorrer una sola lista para reducirla a un valor. `aplanada-un-nivel`, del
ejercicio 3-3-01, ya tiene esa forma: `concatenada` es la operación, y `'()`, su neutro. La
reversa vuelve dos veces: en la sección 3.7, que la escribe en un solo recorrido, y en la 3.10,
que cuenta cuánto cuesta cada versión. El barajado perfecto termina en la sección 3.6, que cuenta
cuántos barajados devuelven un mazo al orden de partida. Aplanar una lista con sublistas a
cualquier profundidad, y no solo un nivel, es un problema de árboles, de la sección 4.5.

Ejercicios de esta sección: [Práctica 3.3](./practica-3-3.md).
