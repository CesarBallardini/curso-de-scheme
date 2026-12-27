---
prev:
  text: "4.4 Árboles n-arios"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-4
next:
  text: "4.6 Expresiones aritméticas"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-6
---

# 4.5 Listas anidadas como árboles

Los árboles de las secciones 4.2 a 4.4 tenían una forma fija, escondida detrás de constructores y
selectores. Esta sección mira un árbol que no la necesita: cualquier lista con listas adentro, a
cualquier profundidad. La lista `((a b) c (d (e f)))` es un árbol tal como está escrita, sin
`crea-nodo` ni `arbol-raiz`. Sus partes se toman con `car` y `cdr`, y una función que la recorre
se llama a sí misma dos veces: con el `car`, si es una lista, y con el `cdr`.

Con esa sola idea se cuentan los átomos de una lista anidada, se la aplana, se mide su profundidad y
se cambia un átomo por otro en todos los niveles. Cada función sale de la anterior cambiando muy
poco. Así presenta el capítulo 5 de *The Little Schemer* su propia familia de funciones sobre listas
anidadas: de ella vienen la sustitución de esta sección y buena parte de la práctica.

::: actividad Antes de empezar
Con la lista `((a b) c (d (e f)))`, responder sin ejecutar nada:

1. ¿Cuántos elementos tiene?
2. ¿Cuál es su `car`? ¿Es un átomo?
3. ¿Cuál es el `car` de su `cdr`? ¿Es un átomo?
4. ¿Cuántos átomos tiene, contando los que están adentro de las sublistas?
5. ¿Cuántos pares de paréntesis encierran a la `e`?

El primer ejemplo de la sección comprueba las cuatro primeras respuestas, y el de la profundidad, la
quinta.
:::

## Una lista con listas adentro

La sección 1.4 llamó **S-expresiones** a todos los datos que escribe Scheme. Para esta sección
alcanza con una definición más corta: una S-expresión es un **átomo** o una **lista de
S-expresiones**. Un átomo es lo que reconoce `atomo?`, de la sección 1.6: todo lo que no es un par,
como un símbolo, un número, una cadena o la lista vacía. La definición se nombra a sí misma, como la
del árbol binario: los elementos de una lista de S-expresiones pueden ser listas, y los elementos de
esas, listas otra vez.

Leída como árbol, una lista es un nodo, y sus elementos son sus hijos, en orden. Un hijo que es una
lista es otro nodo; un hijo que es un átomo es una hoja. A diferencia de los árboles de la sección
4.4, los nodos no tienen valor propio: los datos están solo en las hojas.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  l0 [shape=point, width=0.12, label=""]
  l1 [shape=point, width=0.12, label=""]
  l3 [shape=point, width=0.12, label=""]
  l4 [shape=point, width=0.12, label=""]
  na [label="a"]
  nb [label="b"]
  nc [label="c"]
  nd [label="d"]
  ne [label="e"]
  nf [label="f"]
  l0 -> l1
  l0 -> nc
  l0 -> l3
  l1 -> na
  l1 -> nb
  l3 -> nd
  l3 -> l4
  l4 -> ne
  l4 -> nf
}
```

Cada punto del dibujo es una lista: el de arriba es la lista entera, con tres hijos; debajo están
`(a b)` y `(d (e f))`, y más abajo `(e f)`. Los círculos son los seis átomos. Es el dibujo «por
niveles» de una lista estructurada: cada nivel de paréntesis es un nivel del árbol.

El mismo dato, en cajas y punteros, tiene otro aspecto:

```dot cajas
digraph {
  { rank=same; p1 p2 p3 }
  { rank=same; q1 q2 r1 r2 }
  { rank=same; s1 s2 }
  p1 [label="<car> |<cdr> "]
  p2 [label="<car> c|<cdr> "]
  p3 [label="<car> |<cdr> ⏚"]
  q1 [label="<car> a|<cdr> "]
  q2 [label="<car> b|<cdr> ⏚"]
  r1 [label="<car> d|<cdr> "]
  r2 [label="<car> |<cdr> ⏚"]
  s1 [label="<car> e|<cdr> "]
  s2 [label="<car> f|<cdr> ⏚"]
  p1:cdr:c -> p2
  p2:cdr:c -> p3
  p1:car:c -> q1
  q1:cdr:c -> q2
  p3:car:c -> r1
  r1:cdr:c -> r2
  r2:car:c -> s1
  s1:cdr:c -> s2
}
```

Hay nueve pares, uno por cada elemento de cada lista, y el árbol tiene solo cuatro nodos que son
listas. Una lista de tres elementos
es **un** nodo del árbol, con tres hijos, aunque ocupe tres pares: las flechas de los `cdr` encadenan
a los hermanos, y las flechas de los `car` que bajan llevan a un hijo que es una lista. Las hojas del
árbol son los átomos, no los pares.

Esta vez no hay barrera. Una S-expresión no es un tipo abstracto con una representación escondida:
la lista misma es el dato, y `null?`, `atomo?`, `car` y `cdr` son sus preguntas y sus selectores.

::: ejemplo 4-5-s-expresiones una lista anidada leída como árbol
<small>Fuentes: UA-T4-1, L13-ej2, L13-ej3, FT98-PS2-T4, HtDP2e-ej-316, HtDP2e-mp-19.3,
TLS-mandamiento-1c, TLS-mandamiento-4c, TLS-mandamiento-7, TLS-5.8-5.14, SICP-ej-contar-hojas.</small>
:::

- **Las respuestas de la actividad.** La lista tiene tres elementos; el primero, `(a b)`, no es un
  átomo, y el segundo, `c`, sí. Los átomos son seis.
- **`length` frente a `cantidad-atomos`.** `length` cuenta los hijos de la raíz: 3. No entra en las
  sublistas, porque recorre solo los `cdr`. `cantidad-atomos` cuenta las hojas, a cualquier
  profundidad: 6. En `(((a)))` las dos dan 1, por motivos distintos: la lista tiene un solo
  elemento, y adentro, al fondo, hay un solo átomo.
- **Tres preguntas.** Una lista de S-expresiones puede estar vacía, empezar con un átomo o empezar
  con una lista, y `cantidad-atomos` hace una pregunta por cada forma. La vacía no tiene átomos. Si el
  primero es un átomo, cuenta 1 más los átomos del resto. Si el primero es una lista, sus átomos se
  cuentan con la misma función, porque el `car` también es una lista de S-expresiones, y se suman a
  los del resto.
- **La traza.** Con `((a b) c)`, la primera pregunta que responde «sí» es la tercera, y la evaluación
  se abre en dos:

  ```text
  (cantidad-atomos ((a b) c))
  = (+ (cantidad-atomos (a b)) (cantidad-atomos (c)))
  = (+ (+ 1 (cantidad-atomos (b))) (cantidad-atomos (c)))
  = (+ (+ 1 (+ 1 (cantidad-atomos ()))) (cantidad-atomos (c)))
  = (+ (+ 1 (+ 1 0)) (+ 1 (cantidad-atomos ())))
  = (+ 2 (+ 1 0))
  = 3
  ```

- **Por qué termina.** El `car` y el `cdr` de una lista ocupan menos pares que la lista entera.
  Cada llamada recibe menos pares que la anterior, y se termina en listas vacías, el único caso que no
  llama a nadie.
- **Las apariciones de un átomo.** `apariciones-profundas` cuenta cuántas veces está `x`, a cualquier
  profundidad. Tiene las mismas tres preguntas, y la segunda se parte en dos: si el átomo es `x`, suma
  1; si no, no suma. Compara con `equal?`, como `apariciones` de la sección 3.4, que hacía lo mismo
  en un solo nivel. En `pedido`, `mate` aparece tres veces: dos adentro de sublistas y una afuera.
- **Una lista vacía adentro.** Para `atomo?`, `'()` es un átomo, así que en `(a () b)` la segunda
  pregunta la cuenta: hay tres átomos. *The Little Schemer* usa otro átomo, que excluye la lista vacía,
  y con él la cuenta da 2. La sección 1.6 eligió el primero, y toda esta sección lo sigue.

Para probar una variante: escribir `cantidad-listas`, que cuenta las listas que hay adentro de una
lista, a cualquier profundidad (en `((a b) c (d (e f)))` son tres); escribir las apariciones como en
*How to Design Programs*, con dos funciones que se llaman entre sí, una para una S-expresión y otra
para una lista de S-expresiones, como el árbol y el bosque de la sección 4.4.

::: plantilla Recursión sobre una lista de S-expresiones
```scheme sin-ejecutar
(define (f l)
  (cond ((null? l) ...)
        ((atomo? (car l))
         (... (car l) ... (f (cdr l)) ...))
        (else
         (... (f (car l)) ... (f (cdr l)) ...))))
```

- Tres preguntas, una por cada forma de la lista: vacía, con un átomo primero, con una lista
  primero. La segunda se puede partir en dos cuando el átomo importa, como en
  `apariciones-profundas`.
- Con un átomo primero, el átomo se usa tal como está, y se recurre sobre el `cdr`.
- Con una lista primero, se recurre sobre el `car` **y** sobre el `cdr`: los dos son listas de
  S-expresiones, de la misma naturaleza que `l`.
- Se piensa en una capa: se supone que `(f (car l))` y `(f (cdr l))` ya dan lo que promete `f`, y solo
  falta combinarlos.
:::

`lista-de-atomos?`, de la sección 1.8, ya hacía estas tres preguntas, pero en la tercera respondía
`#f` sin mirar adentro. La búsqueda del ejercicio 3-3-26 sí entraba en el `car` cuando era una lista,
y por eso llegaba a cualquier profundidad. La diferencia entre una recursión plana y una sobre
árboles está en cuántas preguntas se hacen y sobre qué se recurre:

| Función | Preguntas | Recurre sobre |
|---|---|---|
| `largo` (3.1) | vacía, o un par | el `cdr` |
| `lista-de-atomos?` (1.8) | vacía, átomo primero, otra cosa | el `cdr`, con un átomo primero |
| `cantidad-atomos` | vacía, átomo primero, lista primero | el `cdr` siempre, y el `car` si es una lista |

::: tip Reglas de la recursión
Las de la sección 4.1, con las dos primeras ajustadas y una regla nueva:

1. **Una pregunta por cada forma del dato.** Una lista común es `'()` o un par; una lista de
   S-expresiones es vacía, empieza con un átomo o empieza con una lista.
2. **Una llamada recursiva por cada parte del mismo tipo**, que es más chica que el dato: con una
   lista de S-expresiones, el `cdr` siempre, y también el `car` cuando es una lista.
3. **El caso base devuelve el neutro de la combinación:** 0 para `+`, 1 para `*`, `'()` para `cons`.
4. **Para construir una lista, se describe su primer elemento típico** y se lo agrega con `cons`
   al resultado de la recursión natural.
5. **Los datos compuestos se usan a través de sus selectores**, y se construyen con su constructor.
6. **Se recurre sobre las partes de la misma naturaleza que el todo:** las sublistas de una lista,
   los subárboles de un árbol, las subexpresiones de una expresión. Una parte de otra naturaleza,
   como un átomo, se usa sin recurrir.

Las reglas 3, 4 y 6 siguen los mandamientos quinto, tercero y séptimo de *The Little Schemer*.
:::

## Aplanar

**Aplanar** una lista anidada es quedarse con sus átomos, en el orden en que aparecen escritos y sin
ningún paréntesis interior. En el dibujo del árbol, son las hojas leídas de izquierda a derecha. El
ejercicio 3-3-01 aplanaba un solo nivel: `aplanada-un-nivel` pegaba las sublistas de una lista de
listas, sin entrar en ellas. Aplanar a cualquier profundidad es el problema 7 de L-99.

::: ejemplo 4-5-aplanar los átomos de una lista anidada, en una lista plana
<small>Fuentes: L99-P07, FRSF-guia2-ej22, PDR-RES-011, FT98-PS2-T5, MIC-ej-aplanar.</small>
:::

- **Los tres casos.** El aplanado de la lista vacía es la lista vacía: si no hay átomos en la
  entrada, no hay en la salida. Si el primero es un átomo, encabeza el aplanado del resto, con
  `cons`. Si el primero es una lista, se aplanan las dos partes, el `car` y el `cdr`, y como las dos
  dan listas planas, se pegan con `append`.
- **La traza.** Con `(1 (2 3) 4)`:

  ```text
  (aplanada (1 (2 3) 4))
  = (cons 1 (aplanada ((2 3) 4)))
  = (cons 1 (append (aplanada (2 3)) (aplanada (4))))
  = (cons 1 (append (2 3) (4)))
  = (1 2 3 4)
  ```

  La traza abrevia: `(aplanada (2 3))` es `(cons 2 (cons 3 '()))`, de un solo nivel.
- **Comparada con `cantidad-atomos`.** Tiene las mismas tres preguntas. Donde la cuenta suma 1, el
  aplanado pone el átomo con `cons`; donde suma dos cuentas, pega dos listas con `append`. Por eso
  `(length (aplanada l))` es siempre `(cantidad-atomos l)`.
- **La lista vacía interior.** `(aplanada '(sol () mar))` es `(sol () mar)`: la `()` es un átomo, y
  pasa al resultado como cualquier otro. Con el átomo de *The Little Schemer*, la tercera cláusula la
  aplanaría y desaparecería. El enunciado de L-99 no trae listas vacías adentro, así que las dos
  lecturas son válidas; el curso sigue la de `atomo?`.
- **Sin `append`.** `aplanada-sobre` recibe una lista `resto` y pone delante los átomos de `l`. Para
  un primero que es una lista, aplana primero el `cdr` sobre `resto`, y después el `car` sobre lo que
  quedó. Cada átomo se agrega con un solo `cons`, y nada se copia dos veces. Es la idea de
  `preorden-sobre`, de la sección 4.2.

Para probar una variante: predecir `(aplanada '(1 (2 (3 (4)))))` antes de ejecutarlo; escribir
`primer-atomo`, el átomo de más a la izquierda, que es el primero del aplanado, sin aplanar la lista
entera.

## Profundidad

La **profundidad** de una lista es la mayor cantidad de pares de paréntesis que encierran a uno de
sus átomos; una lista sin átomos, como `()`, tiene profundidad 1, por sus propios paréntesis.
Una lista plana tiene profundidad 1; `(a (b))`, 2, porque la `b` está adentro de dos pares de
paréntesis. En el dibujo del árbol, es la cantidad de puntos por los que se pasa para bajar hasta la
hoja más honda: hasta la `e` de `((a b) c (d (e f)))` se pasa por tres.

::: ejemplo 4-5-profundidad la profundidad de una lista anidada
<small>Fuentes: HtDP2e-ej-318, FA02-Q1-22.</small>
:::

- **Los tres casos.** La lista vacía que recibe `profundidad` tiene profundidad 1: es una lista, con
  su par de paréntesis, aunque no encierre nada. Además, ninguna profundidad es menor que 1, así que
  `(max p 1)` es `p`: el 1 hace de neutro de `max`, como pide la regla 3. Un primero que
  es un átomo no agrega ningún nivel, y la respuesta es la del resto. Un primero que es una lista está
  un nivel más adentro: su profundidad, más uno, compite con la del resto, y gana la mayor.
- **La traza.** Con `(a (b (c)) d)`:

  ```text
  (profundidad (a (b (c)) d))
  = (profundidad ((b (c)) d))
  = (max (+ 1 (profundidad (b (c)))) (profundidad (d)))
  = (max (+ 1 (profundidad ((c)))) 1)
  = (max (+ 1 (max (+ 1 (profundidad (c))) (profundidad ()))) 1)
  = (max (+ 1 (max (+ 1 1) 1)) 1)
  = (max (+ 1 2) 1)
  = 3
  ```

- **Dónde va el `+ 1`.** Se suma al bajar al `car`, que está un nivel más adentro, y no al pasar al
  `cdr`, que está en el mismo nivel. Es el mismo cuidado que en el ejercicio 4-4-01, donde la
  profundidad crece al bajar a un hijo y no al pasar al hermano siguiente.
- **La función misteriosa.** El ejercicio 2-3-03 pedía reescribir una función que calculaba dos
  veces cada llamada recursiva. Era esta, con un `>` en lugar de `max`: la profundidad.
- **Un átomo suelto.** `profundidad` recibe listas. *How to Design Programs* la define para cualquier
  S-expresión y cuenta desde otro lugar: un átomo tiene profundidad 1, y una lista, uno más que el
  más profundo de sus elementos. Con esa cuenta, una lista plana no vacía tiene 2, y no 1.
- **La lista vacía interior.** En `(a ())`, la `()` interior es un átomo, una hoja como `a`: sus
  paréntesis son la escritura de ese átomo y no encierran nada, así que la profundidad es 1, no 2.
  Es la misma lectura que en `aplanada`.

Para probar una variante: escribir `profundidad-de x l`, la cantidad de pares de paréntesis que encierran a
la primera aparición del átomo `x`, o 0 si no está; comparar `profundidad` con la altura de la
sección 4.2 y decir dónde está el `max` en cada una.

## Sustituir a cualquier profundidad

La sección 3.5 escribió `sustituido-el-primero`, que cambia en una lista plana la primera aparición
de un elemento. `sustituida` cambia todas, a cualquier profundidad, y deja la lista con la misma
forma: los mismos paréntesis en los mismos lugares, con otros átomos.

::: ejemplo 4-5-sustituir cambiar un átomo por otro en todos los niveles
<small>Fuentes: TLS-subst-star, 61A-H4.5, PY-sp15-hw8.substitute, HtDP2e-ej-319, UCO13-P4-E13,
RFSE-ej-subst, RFSE-ej-sublis.</small>
:::

- **Cuatro respuestas para tres preguntas.** La pregunta del átomo se parte en dos, como en
  `apariciones-profundas`: si el átomo es `viejo`, en su lugar va `nuevo`; si no, queda el mismo.
  En los dos casos el resto se sustituye y el primero va adelante, con `cons`.
- **La misma forma.** Con una lista primero, `sustituida` la sustituye a ella y al resto, y vuelve a
  juntarlos con `cons`: la sublista sigue siendo un solo elemento. `aplanada` usaba `append` en ese
  lugar, y por eso perdía los paréntesis. Una sola palabra separa un resultado plano de uno con forma.
- **El original no cambia.** `sustituida` arma una lista nueva, y `pedido` sigue como estaba. Como en
  todo el curso, nada se modifica.
- **Un átomo por una lista.** `nuevo` puede ser cualquier S-expresión. Si es `(+ 1 2)`, cada `x` de
  `(* x (- x 3))` pasa a ser esa expresión entera. Si es un número, la expresión que queda se puede
  evaluar: la sección 4.6 da valores a las variables de una expresión de esta manera.
- **Una familia.** Contar, quitar, insertar y buscar un átomo a cualquier profundidad tienen el mismo
  esqueleto: las tres preguntas, la del átomo partida en dos, y el `car` y el `cdr` en la última. La
  práctica las escribe a partir de `sustituida`.

Para probar una variante: predecir `(sustituida 'b 'a '(a (b a)))`, y después
`(sustituida 'a 'b (sustituida 'b 'a '(a (b a))))`. ¿Vuelve la lista original? ¿Por qué?

Las cuatro funciones de la sección tienen el mismo esqueleto, y solo cambia qué se hace en cada caso:

| Función | Lista vacía | Un átomo primero | Una lista primero |
|---|---|---|---|
| `cantidad-atomos` | 0 | 1 más los del resto | los del `car` más los del `cdr` |
| `aplanada` | `'()` | `cons` del átomo y el aplanado del resto | `append` de los aplanados del `car` y del `cdr` |
| `profundidad` | 1 | la del resto | el mayor entre la del `car` más uno y la del `cdr` |
| `sustituida` | `'()` | `cons` de `nuevo` o del átomo, y el resto sustituido | `cons` del `car` y del `cdr`, los dos sustituidos |

El primer ejercicio ★ invierte una lista en todos sus niveles. La reversa de la sección 3.3 manda
el primero al final; aquí, si el primero es una lista, va al final invertido.

::: ejercicio 4-5-01 Invertir en todos los niveles
★ **(2)** Escribir `reversa-profunda`, que recibe una lista de S-expresiones y la devuelve con sus
elementos en orden inverso, y cada elemento que es una lista, invertido a su vez, a cualquier
profundidad. Por ejemplo, `(reversa-profunda '((1 2) (3 4)))` es `((4 3) (2 1))`, y
`(reversa-profunda '(a (b c) d))` es `(d (c b) a)`.

<small>Fuentes: 61A-L5.3, PDR-RES-007.2, FA02-Q1-23.</small>
:::

::: predecir 4-5-01 Cinco versiones
Cada definición es una versión de `reversa-profunda`, con `atomo?` ya escrito. Decidir si es
correcta: una incorrecta da otro valor que la solución para alguna lista.
:::

[Solución del ejercicio 4-5-01](./soluciones-4-5.md#ejercicio-4-5-01)

El segundo ★ compara dos S-expresiones. `equal?`, de la sección 3.6, ya lo hace a cualquier
profundidad; el ejercicio lo escribe a mano, con `eqv?` para los átomos, como el ejercicio 3-6-03
hizo con dos listas planas. Primero, unas predicciones con `equal?`:

::: predecir 4-5-02 ¿Qué responde equal?
Predecir el valor de cada expresión.
:::

::: ejercicio 4-5-02 ¿Son iguales dos S-expresiones?
★ **(2)** Escribir `iguales?`, que dice si dos S-expresiones son iguales. Dos átomos son iguales si
`eqv?` lo dice; dos listas lo son si tienen elementos iguales, uno a uno y en el mismo orden; un
átomo y una lista nunca son iguales. Sin usar `equal?`. Por ejemplo,
`(iguales? '(a (b c)) '(a (b c)))` es `#t`, y `(iguales? '((a b) c) '(a (b c)))` es `#f`: tienen los
mismos átomos en el mismo orden, pero no la misma forma. Se pueden escribir funciones auxiliares.

<small>Fuentes: TLS-equal?, TLS-eqlist?, HtDP2e-ej-401, C311-a1-11, COMP210-S03-HW6-4.</small>
:::

[Solución del ejercicio 4-5-02](./soluciones-4-5.md#ejercicio-4-5-02)

::: haskell
Una lista de Haskell tiene todos sus elementos del mismo tipo: `[1, [2, 3]]` no se puede escribir,
porque `1` es un número y `[2, 3]`, una lista. Una lista anidada a cualquier profundidad necesita
un tipo definido por el programador, con una variante para los átomos y otra para las listas:

```haskell
data SExp = Atomo String | Lista [SExp]

cantidadAtomos :: SExp -> Int
cantidadAtomos (Atomo _)  = 1
cantidadAtomos (Lista xs) = cantidadAtomosLista xs

cantidadAtomosLista :: [SExp] -> Int
cantidadAtomosLista []       = 0
cantidadAtomosLista (s : ss) = cantidadAtomos s + cantidadAtomosLista ss
```

Las dos funciones son las del árbol y el bosque de la sección 4.4: una para cada tipo. La de Scheme
las junta en una sola, porque una lista de Scheme admite elementos de cualquier clase, y `atomo?`
pregunta qué es el `car`; en Haskell, un `SExp` y una lista `[SExp]` son tipos distintos, y cada
función recibe uno solo. La coincidencia de patrones también pregunta mientras el programa corre,
por el constructor: `Atomo` o `Lista`, `[]` o `:`. `concat`, de la biblioteca de Haskell, aplana un solo
nivel, con el tipo `[[a]] -> [a]`: aplanar a cualquier profundidad pide recorrer `SExp`. En OCaml, el
tipo es el mismo:

```ocaml
type sexp = Atomo of string | Lista of sexp list
```
:::

## Lo que viene

La práctica empieza por dibujar y escribir listas anidadas, y sigue con la familia de
`sustituida`: contar, quitar, insertar y buscar un átomo a cualquier profundidad, armar y desarmar
anidamientos, y reducir una lista anidada a un número o a un símbolo. Hay errores para encontrar en
un aplanado y en unos cuadrados, el átomo de más a la izquierda, la hoja más profunda, pares con
punto, matrices escritas como listas de filas y dos listas anidadas que se mezclan hoja a hoja.
También hay documentos: XML y JSON escritos como S-expresiones, una tabla HTML y una máquina de
estados descrita en XML. Y árboles escritos como cadenas, al estilo de L-99, y de vuelta.

La sección 4.6 lee una lista anidada de otra manera: `(* x (- x 3))` es una expresión aritmética,
cuyas sublistas son sus subexpresiones, y se recurre sobre ellas para calcular su valor.

Ejercicios de esta sección: [Práctica 4.5](./practica-4-5.md).
