---
prev:
  text: "5.3 Secciones y currificación"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-3
next:
  text: "5.5 Componer y construir"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-5
---

# 5.4 Filtrar

`map` siempre devuelve una lista del mismo largo que la que recibe: un resultado por cada elemento.
Muchas preguntas no tienen esa forma. Los números de una lista que son positivos, los clientes que
deben dinero, las palabras que se leen igual al revés: el resultado puede ser más corto, y cada
elemento que queda está igual que antes, sin transformar. La sección 3.5 lo llamó el molde
«filtrar»: `solo-numeros`, `pares`, `impares`. La sección 3.8 lo usó otra vez para la intersección
de dos conjuntos. Cada una escribió su propia recursión.

Esta sección convierte ese molde en una función, `filtrar`, que recibe la pregunta como argumento.
Después escribe dos preguntas sobre una lista entera, `alguno?` y `todos?`, y termina con una
manera de resolver problemas que se apoya en `filtrar`: **generar** todos los candidatos y
**filtrar** los que cumplen lo pedido.

::: actividad Antes de empezar
Buscar en la sección 3.5 las funciones `pares` e `impares` del ejemplo 3-5-filtrar y marcar con un
color lo que cambia de una a otra. ¿Cuántas cosas cambian? Después, predecir el valor de
`(map even? '(3 8 5 2))`. ¿Por qué `map` no alcanza para escribir `pares`?
:::

## Tres filtros y una abstracción

Un comercio guarda sus clientes, con el saldo de cada uno, y sus facturas, con el monto de cada una.
Quiere saber quiénes le deben y cuáles son las facturas grandes. Su sistema, además, tiene un juego
de palabras para la vidriera: elegir, de una lista de palabras, las capicúas. Son tres funciones de
primer orden, escritas con el molde de la sección 3.5.

::: ejemplo 5-4-filtrar tres filtros, filtrar y lo que se sabe de cualquier filtro
<small>Fuentes: ML-6-ej5, CA-ej-filter-listas, L6-ej11, FRBA-M5, HtDP2e-mp-16.5-b.</small>
:::

- **Una forma, tres preguntas.** Un cliente es un par `(nombre . saldo)` y una factura, un par
  `(numero . monto)`. Las tres funciones tienen las mismas tres cláusulas: la lista vacía da la
  vacía; si el primero cumple, va delante del resultado del resto; si no, se saltea. Solo cambia la
  pregunta que se le hace al primero:

  | Función | Pregunta sobre el elemento `e` |
  |---|---|
  | `deudores` | `(< (cdr e) 0)`: ¿el saldo es negativo? |
  | `capicuas` | `(palabra-capicua? e)`: ¿se lee igual al revés? |
  | `facturas-grandes` | `(> (cdr e) 10000)`: ¿el monto pasa de 10 000? |

  `palabra-capicua?` compara la lista de caracteres de la palabra con la misma lista dada vuelta,
  como `capicua?` del ejercicio 3-3-02 con listas.
- **La receta de abstracción** de la sección 5.2 convierte la diferencia en un parámetro. La
  pregunta es una función de un argumento que devuelve un booleano, un **predicado**, y el
  parámetro se llama `p`. Sale `filtrar`, con la firma `(a -> booleano) (lista-de a) -> (lista-de
  a)`: un predicado y una lista dan una lista del mismo tipo. El predicado va primero, como la
  función en `mapeo`. R5RS no la trae; Racket y muchas bibliotecas de Scheme la llaman `filter`.
- **Los tres casos, en una línea.** Cada función vuelve a salir pasándole a `filtrar` su pregunta:
  una `lambda` para los deudores y las facturas, y `palabra-capicua?` tal como está, sin `lambda`,
  porque ya es un predicado de un argumento. `deudores` queda definida en una sola línea, sin
  recursión.
- **Los positivos y los pares.** `(filtrar positive? '(4 -7 1 -2 9 -3))` da los positivos,
  `(4 1 9)`, y `(filtrar even? '(1 2 3 4 5 6))`, los pares de 1 a 6. Las fábricas de predicados de
  la sección 5.3 son argumentos naturales de `filtrar`: `(filtrar (mayor-que 5) l)` da los mayores
  que 5, y con `empieza-con`, del ejemplo 5-3-currificar, `(filtrar (empieza-con "con") palabras)`
  da las palabras que empiezan con «con».
- **Una pregunta que ve los datos de afuera.** `hasta-la-altura` descarta los puntos que están por
  encima de un límite. La pregunta depende del límite, que es un parámetro de `hasta-la-altura`: la
  `lambda` está escrita adentro y lo ve, como `quienes-hacen` veía la base en el ★ 5-3-01.
- **`map` y `filtrar` no se reemplazan.** `map` transforma cada elemento y conserva el largo;
  `filtrar` no transforma nada, decide qué elementos quedan. `aplicada-si`, de la sección 5.3, está
  en el medio: transforma algunos y los conserva a todos. Muchas consultas usan las dos, una
  después de la otra: los nombres de los deudores son `(map car (deudores clientes))`. Así se
  escribe sin recursión `quienes-hacen`, del ★ 5-3-01: los nombres (`map`) de las personas que hacen
  la actividad (`filtrar`).

Para probar una variante: escribir `impares` y `solo-numeros`, de la sección 3.5, con `filtrar`;
filtrar las palabras de más de cuatro letras de una lista de cadenas, y las facturas entre dos
montos.

### Lo que se sabe de cualquier filtro

MacLennan demuestra una propiedad que vale para todo predicado `p` y toda lista `l`: un valor está
en `(filtrar p l)` si y solo si está en `l` y cumple `p`. Escrita con $\in$ para «pertenece»:

$$x \in \mathit{filtrar}\ p\ l \iff p(x) \land x \in l$$

Sale de tres lemas, que se leen en la definición. Una sola cláusula pone elementos en el resultado,
la del medio, y pone `(car l)`, que es un elemento de `l` (lema 1: nada se agrega), y solo cuando
`(p (car l))` es verdadero (lema 2: todo lo que queda cumple `p`). Y ningún elemento que cumple `p`
se saltea, porque la cláusula que saltea es la del `else` (lema 3: nada que cumpla se pierde). De
ahí salen las consecuencias que el ejemplo comprueba: el resultado no es más largo que la lista;
filtrar dos veces con la misma pregunta da lo mismo que una; una pregunta que siempre dice que sí
deja la lista entera, y una que siempre dice que no, la vacía.

La ventaja de demostrar una propiedad de `filtrar` es que sirve para todos sus usos. La intersección
de la sección 3.8 son los elementos de `a` que pertenecen a `b`: con `filtrar` es una línea,
`(filtrar (lambda (x) (pertenece? x b)) a)`, o con la sección derecha de la 5.3,
`(filtrar (seccion-derecha pertenece? b) a)`. Que es correcta sale en tres pasos, sin otra
inducción:

$$x \in \mathit{filtrar}\ [\in b]\ a \iff x \in b \land x \in a$$

que es la definición de la intersección. El capítulo 6 demuestra por inducción propiedades como los
tres lemas; aquí basta con leerlos en las cláusulas.

## La partición, sin recursión

El ejercicio 3-5-32 partió una lista de números en los menores que un valor y los mayores o iguales,
con una recursión que arma las dos listas a la vez, y el ordenamiento rápido de la sección 3.10 la
usó para ordenar. Con `filtrar`, cada una de las dos listas es una línea. La cátedra llama `partir` a
esa función; el curso conserva el nombre de 3.5, `particion`, porque nombra lo que devuelve.

::: ejercicio 5-4-01 particion y rechazados, con filtrar
★ **(1)** **A.** Escribir `filtrar`, sin mirar el ejemplo. **B.** Escribir `rechazados`, que recibe
un predicado y una lista y devuelve los elementos que **no** lo cumplen, en su orden, sin recursión:
`rechazados` no se llama a sí misma, sino que usa `filtrar`. **C.** Escribir `particion`, del
ejercicio 3-5-32: el par `(menores . mayores-o-iguales)` de los números de una lista comparados con
`x`, cada lista en el orden en que venían. También sin recursión. Verificar prueba cada función con
varios predicados y listas, y que entre `filtrar` y `rechazados` están todos los elementos.

<small>Fuentes: FRSF-rkt03-B1, FRSF-guia2-ej20, HtDP2e-ej-429, CHI-EJ-3.2/3.3, C311-F24-a1-4,
C311-a1-5, PY-sp23-hw09.my-filter, CHI-T10-1.</small>
:::

[Solución del ejercicio 5-4-01](./soluciones-5-4.md#ejercicio-5-4-01)

## ¿Alguno? ¿Todos?

Otras preguntas sobre una lista no piden una lista sino un booleano. ¿Hay algún negativo? ¿Todas las
notas son de 4 o más? En lógica son los dos **cuantificadores**: «existe» ($\exists$) y «para todo»
($\forall$). Con el predicado como argumento, cada uno es una función.

::: ejemplo 5-4-alguno-y-todos alguno?, todos? y lo que dan con la lista vacía
<small>Fuentes: CHI-EJ-3.4, HtDP2e-mp-16.5-c, FRBA-G4-OSL8/9.</small>
:::

- **`alguno?`** recorre la lista con `or`: el primero cumple, o alguno del resto cumple. **`todos?`**,
  con `and`: el primero cumple, y todos los del resto cumplen. Las dos tienen la firma `(a ->
  booleano) (lista-de a) -> booleano`.
- **La lista vacía.** En la vacía no hay ningún elemento que cumpla, así que `(alguno? p '())` es
  `#f`. Tampoco hay ninguno que falle, así que `(todos? p '())` es `#t`, cualquiera sea `p`: no hay
  un contraejemplo. Parece extraño, pero es lo único que hace funcionar la recursión. Con una lista de un
  elemento, `todos?` da `(and (p x) (todos? p '()))`, y para que eso valga `(p x)` el segundo término
  tiene que ser `#t`. Los dos valores son los de `(or)` y `(and)` sin argumentos: `#f` es el neutro de
  `or` y `#t`, el de `and`, como 0 es el neutro de la suma en la sección 3.4.
- **Dejan de mirar.** `or` no evalúa lo que sigue en cuanto encuentra un valor verdadero, y `and` en
  cuanto encuentra `#f`: es el cortocircuito de la sección 1.6. Por eso `alguno?` termina en el primer elemento que cumple, y
  `todos?` en el primero que falla, sin recorrer el resto.
- **Con `filtrar`.** Hay alguno si el filtro no queda vacío; son todos si el filtro no deja a ninguno
  afuera. Las dos versiones dan lo mismo, pero recorren la lista entera y arman una lista que después
  se descarta: las recursivas son mejores.
- **Una de las dos alcanza.** Todos cumplen `p` si no hay alguno que no la cumpla. Por eso cada
  cuantificador se puede escribir con el otro y `not`.
- **Lo que devuelve `alguno?`** es lo que devuelve `p` en el primero que la cumple, porque `or`
  devuelve ese valor. Con un predicado es `#t`; con una función como `member`, que devuelve una
  lista o `#f`, es esa lista: `(alguno? (lambda (l) (member 'b l)) '((a) (a b c) (b)))` da `(b c)`.
- **Preguntas que ven datos.** `alguno-cerca?` pregunta si hay algún punto a menos de `d` de `q`: la
  `lambda` ve `q` y `d`. Compara los cuadrados de las distancias, sin `sqrt`, que en Hoot da un
  número inexacto. Con la sección derecha de la 5.3, `(alguno? (seccion-derecha < 0) l)` pregunta si
  hay algún negativo sin escribir una `lambda`.

Para probar una variante: escribir `ninguno?`, que responde si ningún elemento cumple el predicado,
con `alguno?`; preguntar si todas las palabras de una lista tienen una `a` en algún lugar, con
`todos?`, `alguno?` y `string->list`.

## Generar y filtrar

Hay problemas en los que es más fácil reconocer una solución que construirla. Entonces se pueden
**generar** todos los candidatos y **filtrar** los que son solución. El problema 55 de L-99 pide los
árboles binarios **completamente balanceados** de n nodos: en cada nodo, los dos subárboles tienen la
misma cantidad de nodos, o uno tiene uno más que el otro. Con cuatro nodos hay cuatro:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.4, fontsize=12, label="x"]
  ordering=out
  a1 -> b1
  a1 -> c1
  c1 -> h1 [style=invis]
  c1 -> d1
  h1 [style=invis]
  a2 -> b2
  a2 -> c2
  c2 -> d2
  c2 -> h2 [style=invis]
  h2 [style=invis]
  a3 -> c3
  a3 -> b3
  c3 -> h3 [style=invis]
  c3 -> d3
  h3 [style=invis]
  a4 -> c4
  a4 -> b4
  c4 -> d4
  c4 -> h4 [style=invis]
  h4 [style=invis]
}
```

En los cuatro, la raíz tiene un subárbol de un nodo y otro de dos, y el de dos tiene su único hijo a
la izquierda o a la derecha. El ejemplo los encuentra entre todos los árboles de cuatro nodos.

::: ejemplo 5-4-arboles-balanceados todos los árboles de n nodos, y los balanceados entre ellos
<small>Fuentes: L99-P55 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

- **Las piezas** son de otras secciones, repetidas en el bloque para que sea autónomo: la barrera de
  árboles binarios y `cantidad-nodos`, de la 4.2; `intervalo`, de la 3.6; `mapeo-aplanado`, de la
  5.2; `filtrar`, de esta. Cada nodo tiene el símbolo `x`, porque importa la forma y no los valores.
- **`arboles-con-hijos`** arma todos los árboles que tienen un izquierdo de una lista y un derecho de
  otra: para cada izquierdo (`mapeo-aplanado`), un árbol con cada derecho (`map`). Con dos
  izquierdos y un derecho salen dos árboles. Es la misma combinación de «cada uno con cada uno» que
  armó las combinaciones de la sección 5.2.
- **Generar.** `arboles-de` hace una recursión sobre `n`. Con 0 nodos hay un solo árbol, el vacío;
  la lista es `(())`, que tiene un elemento, y no `()`, que no tendría ninguno. Con `n` nodos, la
  raíz ocupa uno y quedan `n − 1` para repartir: `i` a la izquierda y `n − 1 − i` a la derecha, para
  cada `i` de 0 a `n − 1`. Las cantidades, 1, 1, 2, 5, 14, 42, 132…, son los **números de Catalan**,
  que crecen casi como $4^n$.
- **La pregunta.** `balanceado?` pide que el vacío sea balanceado y que un nodo cumpla tres cosas:
  sus subárboles difieren en a lo sumo un nodo, y cada uno es balanceado. Es una recursión de la
  sección 4.2 que no sabe nada de cómo se generaron los árboles.
- **Filtrar.** `(filtrar balanceado? (arboles-de 4))` da los cuatro árboles del dibujo, de los 14
  candidatos. Las cantidades para 0 a 7 nodos son 1, 1, 2, 1, 4, 4, 4, 1: con 3 y con 7 nodos hay
  uno solo, el árbol lleno.
- **El precio.** Generar y filtrar es fácil de escribir y de creer correcto: la generación y la
  pregunta se piensan por separado. Pero genera muchos más candidatos que soluciones: para 20 nodos
  habría 6 564 120 420 árboles, para quedarse con 1024. `balanceados` lleva la pregunta adentro de la
  generación. Los `n − 1` nodos se reparten en dos mitades: si son iguales, hay una sola manera; si
  una tiene uno más, puede ir a la izquierda o a la derecha. Genera solo los balanceados, en el mismo
  orden, como lo comprueba `equal?`, y llega a 20 nodos sin esfuerzo.

Para probar una variante: con `filtrar` y una `lambda`, contar cuántos de los 42 árboles de 5 nodos
tienen vacío el subárbol izquierdo de la raíz; con `altura`, de la sección 4.2, ¿cuántos de los 14
de 4 nodos tienen altura 3, es decir, son una sola rama?

La sección 5.9 lleva esta idea más lejos, a búsquedas en las que el generador y la prueba avanzan
juntos, como las ocho reinas.

::: haskell
En Haskell, `filter`, `any` y `all` son de la biblioteca estándar, con el predicado primero como en
el curso. `takeWhile` toma elementos mientras se cumple el predicado y se detiene en el primero que
no lo cumple, aunque más adelante haya otros que sí.

```haskell
filter :: (a -> Bool) -> [a] -> [a]
any    :: (a -> Bool) -> [a] -> Bool
all    :: (a -> Bool) -> [a] -> Bool

filter even [1 .. 6]               -- [2,4,6]
any (< 0) [3, 1, -4, 1, 5]         -- True: la sección (< 0)
all even []                        -- True
takeWhile even [2, 4, 5, 6]        -- [2,4]
filter even [2, 4, 5, 6]           -- [2,4,6]
```

Haskell tiene además una notación para filtrar y transformar a la vez, las **listas por
comprensión**, tomada de la notación de conjuntos de la matemática:
$\{\, 2x \mid x \in l,\ x \text{ par} \,\}$. Una comprensión con un generador y un filtro es un `map`
de un `filter`: `[f x | x <- xs, p x]` es `map f (filter p xs)`.

```haskell
[2 * x | x <- [1 .. 6], even x]    -- [4,8,12]: los dobles de los pares
[x | x <- [7, 12, 21, 30], x `mod` 3 == 0]  -- [12,21,30]: los múltiplos de 3
[x | x <- [9, 2, 7, 4], x < 5]     -- [2,4]: los menores que 5
[x | x <- xs, x `elem` ys]         -- la intersección de xs e ys
```

La última es la intersección de esta sección, `(filtrar (lambda (x) (pertenece? x ys)) xs)`. La
sección 5.9 usa comprensiones con dos generadores, y el capítulo 6, con listas infinitas.

En ML, `List.filter`, `List.exists` y `List.all` (`List.for_all` en OCaml) hacen lo mismo:

```ocaml
List.filter (fun x -> x mod 2 = 0) [1; 2; 3; 4; 5; 6]   (* [2; 4; 6] *)
List.exists (fun x -> x < 0) [3; 1; -4]                (* true *)
```
:::

## Lo que viene

La práctica empieza con filtros de una línea, sin recursión, y con tablas para predecir lo que dan
`filtrar`, `alguno?` y `todos?`. Sigue con consultas sobre registros: inventarios, notas de alumnos,
transacciones, una agenda y la guía de teclas de la sección 4.4. Después, contar y sumar los que
cumplen, el primero que cumple, tomar y descartar mientras se cumple una condición, y `filtrar`
currificado. Hay estrategias del dilema del prisionero que reconocen la del rival, empaques que
respetan una capacidad, y los nodos de un árbol que cumplen una condición. Termina con más árboles
generados y filtrados: los simétricos, los balanceados en altura y los frondosos.

Algunos ejercicios de las secciones anteriores pedían `filtrar` y ahora se pueden hacer: el 5-2-17,
con árboles n-arios, y el 5-3-06 y el 5-3-26, con fábricas de predicados y el ordenamiento rápido.

La sección 5.5 encadena funciones: `componer` arma una función con otras dos, y `filtrar` y `map`,
uno detrás del otro, forman una tubería. Con `complemento`, que da el predicado contrario,
`rechazados` del ★ 5-4-01 sale en una línea.

Ejercicios de esta sección: [Práctica 5.4](./practica-5-4.md).
