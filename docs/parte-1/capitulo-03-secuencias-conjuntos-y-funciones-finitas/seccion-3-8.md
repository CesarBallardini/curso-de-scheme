---
prev:
  text: "3.7 Recursión de cola y acumuladores"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-7
next:
  text: "3.9 Funciones finitas"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-9
---

# 3.8 Conjuntos finitos

Los alumnos inscriptos en un taller, las monedas en curso de un país, las palabras de un texto: son
**conjuntos**. Importa qué elementos tienen, y nada más: ni en qué orden se anotaron, ni cuántas
veces. Una lista, en cambio, tiene un primero, un segundo, y puede repetir. Esta sección representa
conjuntos finitos con listas, y para eso hace lo que la sección 2.8 pidió para cualquier tipo:
primero dice **qué** es un conjunto, con sus operaciones y sus leyes, y después elige **cómo** se
guarda. Hay más de una manera, y cada una cambia lo que cuesta cada operación. Las funciones de las
secciones anteriores, `pertenece?`, `sin-todos` y `mezcla`, vuelven aquí con otro sentido.

## Qué es un conjunto

Un conjunto finito se describe con cuatro operaciones:

- **el conjunto vacío**, que no tiene ningún elemento;
- **agregar** un elemento `x` a un conjunto `s`, que da otro conjunto: `s` con `x`;
- **pertenecer**: si `x` es uno de los elementos de `s`;
- **el cardinal**: cuántos elementos tiene `s`.

Su **especificación** dice cómo se relacionan, sin decir todavía cómo se guarda un conjunto. Con
`agregado` para el conjunto que resulta de agregar, son estas leyes:

| Ley | Qué dice |
|---|---|
| Ningún `x` pertenece al vacío | `(pertenece? x conjunto-vacio)` es `#f` |
| Lo agregado pertenece | `(pertenece? x (agregado y s))` es `#t` si `x` es `y`, y si no, lo que diga `(pertenece? x s)` |
| El orden no importa | `(agregado x (agregado y s))` es el mismo conjunto que `(agregado y (agregado x s))` |
| Agregar dos veces es agregar una | `(agregado x (agregado x s))` es el mismo conjunto que `(agregado x s)` |
| El cardinal del vacío | 0 |
| El cardinal de un agregado | el de `s` si `x` ya pertenece a `s`, y uno más si no |

Las dos leyes del medio son las que separan un conjunto de una lista: en una lista, el orden y las
repeticiones cuentan. Hay cuatro combinaciones posibles, y cada una tiene su uso:

| | Con repeticiones | Sin repeticiones |
|---|---|---|
| **Con orden** | una lista: las tiradas de un dado, en el orden en que salieron | un orden sin empates: el podio de una carrera |
| **Sin orden** | una bolsa: el carrito del supermercado, con tres manzanas | un conjunto: los alumnos de un taller |

Por eso, dos conjuntos son iguales cuando tienen los mismos elementos: es la **extensionalidad**.
Las listas no la cumplen. `(1 2)` y `(2 1)` tienen los mismos elementos, y `equal?` dice que son
distintas.

## Dos representaciones con listas

Una lista puede representar un conjunto de dos maneras, que se diferencian en una decisión: ¿se
permiten repetidos en la lista?

::: ejemplo 3-8-conjuntos dos representaciones de un conjunto, y conjunto?
<small>Fuentes: ML-4-ej1, ML-4.1, ML-4.4, ML-4.7, ML-4-ej3, HtDP2e-ej-160, TLS-set? (*The Little
Schemer*, cap. 7), CS017-F07-Lab08, DP-ej-sin-if.</small>
:::

- **Lo que no cambia.** En las dos, el vacío es `'()`, y `pertenece?` es la de la sección 3.2: un
  repetido no le molesta, porque se detiene en la primera aparición.
- **Con repetidos.** `agregado-con-repetidos` es `cons`, sin preguntar nada: es la operación más
  barata posible. El precio se paga en el cardinal: `colores` representa un conjunto de dos colores
  con una lista de tres elementos, y `length` da 3. El cardinal, en esta representación, tiene que
  contar cada elemento una sola vez; el ejercicio 3-8-04 lo escribe.
- **Sin repetidos.** `agregado` pregunta antes: si `x` ya pertenece, el conjunto queda igual. Agregar
  cuesta una búsqueda, y a cambio el cardinal es el largo. Agregar el rojo por segunda vez deja
  `(azul rojo)`, con dos elementos.
- **Las leyes son las pruebas.** Como en la sección 2.8, cada ley de la especificación se puede
  comprobar sobre una representación. El archivo prueba dos: nada pertenece al vacío, y el verde
  pertenece al conjunto al que se le agregó.
- **El mismo conjunto, dos listas.** Agregar el 2 y después el 1 da `(1 2)`; al revés, da `(2 1)`.
  Es el mismo conjunto, y `equal?` responde `#f`. Para comparar conjuntos hace falta otra igualdad,
  que la sección escribe más abajo.

En las firmas, `(conjunto-de a)` es una lista que representa un conjunto de elementos de tipo `a`:
en esta sección, una lista sin repetidos, salvo que se diga otra cosa.

### ¿Es un conjunto?

La segunda representación pide algo que la lista sola no garantiza: que no tenga repetidos.
`conjunto?` lo pregunta. Antes de leer el código, conviene predecir qué responde con
`(tiza 2 lapiz 7 5 tiza 2 7)` y con `(2 lapiz 7 5 tiza)`.

- **Los casos.** La vacía no tiene repetidos. Una lista con primero es un conjunto si ese primero
  **no vuelve a aparecer** en el resto, y si el resto, a su vez, es un conjunto.
- **La traza.** Con `(tiza 2 lapiz 7 5 tiza 2 7)`, la primera pregunta ya encuentra otra
  `tiza` en el resto, y la respuesta es `#f` sin mirar más. Con `(2 lapiz 7 5 tiza)`, ningún
  elemento vuelve a aparecer, y la recursión llega a la vacía: `#t`.
- **La simplificación.** `conjunto-con-and?` dice lo mismo en una sola fórmula, como
  `pertenece-con-or?` en la sección 3.2: la vacía, **o** un primero que no reaparece **y** un resto
  sin repetidos.
- **Con números.** *The Little Schemer* compara con `eq?`, y tiene que cambiarla para que la lista
  con números funcione; `pertenece?` compara con `equal?`, como explicó la sección 3.6, y sirve
  para números, símbolos, cadenas y listas.

::: actividad ¿Por qué no la unión?
El vacío y `agregado` alcanzan para construir cualquier conjunto finito, de a un elemento. Otra
elección posible es el vacío, el **conjunto de un elemento** y la **unión**: `{1, 2, 3}` es la unión
de `{1}` con la unión de `{2}` y `{3}`. También alcanza. Pensar de cuántas maneras se puede construir
`{1, 2, 3}` con esas operaciones, y qué problema trae eso para una función que recorre un conjunto
siguiendo cómo se construyó.
:::

Con la unión, `{1, 2, 3}` también es la unión de `{1, 2}` y `{3}`, o de `{1, 3}` y `{2, 3}`: hay
muchísimas maneras, y una función que recorre la construcción no sabe cuál le tocó. Con `agregado`
el problema es más chico, porque solo cambian el orden y las repeticiones. Una lista elimina la
ambigüedad: el `car` y el `cdr` eligen una sola manera de desarmar el conjunto, y cada función de esta
sección recurre sobre ella. El precio es el que se vio: la misma lista no sale de dos órdenes
distintos.

Para probar una variante: agregar `'verde` a `colores` con las dos funciones y comparar los largos;
predecir `(conjunto? '((1 2) (2 1)))` y `(conjunto? '((1 2) (1 2)))`.

## Operaciones entre dos conjuntos

Con dos conjuntos se pregunta si uno está incluido en el otro, si son iguales, si comparten algún
elemento, y se calculan su intersección y su unión. Todas tienen el mismo esqueleto: recorren el
primer conjunto y, para cada elemento, preguntan si pertenece al segundo.

::: ejemplo 3-8-interseccion inclusión, igualdad, intersección y unión
<small>Fuentes: TLS-subset?, TLS-eqset?, TLS-intersect?, TLS-intersect, TLS-union (*The Little
Schemer*, cap. 7), TEC-EX-22, HtDP2e-ej-393.</small>
:::

- **`subconjunto?`** es el molde «buscar» de la sección 3.2, buscando un **contraejemplo**: el
  primer elemento de `a` que no está en `b` responde `#f`. Si se recorre todo `a` sin encontrar
  ninguno, la respuesta es `#t`. Por eso el vacío es subconjunto de cualquier conjunto: no tiene
  ningún elemento que falle. La versión con `and` lo lee como fórmula: `a` es vacío, o su primero
  pertenece a `b` y su resto es subconjunto de `b`.
- **`conjuntos-iguales?`** es la extensionalidad hecha función: cada conjunto está incluido en el
  otro. `(1 3 5)` y `(5 1 3)` son el mismo conjunto, y `equal?` dice que no.
- **`se-cortan?`** tiene el esqueleto de `subconjunto?` con las respuestas cambiadas: el primer
  elemento **que sí está** en `b` responde `#t`, y la vacía responde `#f`. `subconjunto?` pregunta
  si **todos** los elementos cumplen; `se-cortan?`, si **alguno** cumple. La versión con `or` lo
  muestra: el primero pertenece, **o** el resto corta a `b`.
- **`interseccion`** es el molde «filtrar» de la sección 3.5: los elementos de `a` que pertenecen
  a `b`, en el orden de `a`. Por eso `(interseccion ajedrez teatro)` da `(ana carla)`, y con los
  argumentos al revés, `(carla ana)`: el mismo conjunto.
- **`union`** filtra al revés: se queda con los elementos de `a` que **no** están en `b`, y los pone
  delante de `b`, que es el caso base. Ana y Carla, que están en los dos talleres, aparecen una sola
  vez, en la parte de `b`. Si `a` y `b` no tienen repetidos, la unión tampoco.
- **El orden del resultado no importa.** Las dos uniones son listas distintas y el mismo
  conjunto. Por eso las pruebas de los ejercicios de esta sección comparan conjuntos con
  `conjuntos-iguales?` o ordenan el resultado antes de compararlo, y no usan `equal?` a secas.

Falta la **diferencia**, los elementos de `a` que no están en `b`. El ejercicio 3-8-05 la presenta
como la presenta *The Little Schemer*: da el código de una función sin nombre, y pide descubrir qué
calcula.

Para probar una variante: predecir `(union teatro teatro)` y `(interseccion teatro '())`; escribir
`disjuntos?`, que dice si dos conjuntos no tienen ningún elemento en común, con `se-cortan?`.

## Una lista hecha conjunto

Muchas veces los datos llegan como una lista con repetidos: los asistentes de una semana, anotados
día por día; las palabras de un texto. Para tratarlos como conjunto, primero hay que quitar los
repetidos. La pregunta que decide el diseño es **qué aparición se conserva**: de `(b a b c a)`, la
primera aparición de cada elemento da `(b a c)`, y la última, `(b c a)`. El ejercicio 3-5-02 quitaba
solo los repetidos consecutivos; este los quita todos.

::: ejercicio 3-8-01 Sin repetidos
★ **(1)** Escribir `sin-repetidos`, que devuelve los elementos de una lista, cada uno una sola vez,
en el orden de su primera aparición: `(sin-repetidos '(b a b c a))` vale `(b a c)`. `pertenece?`,
de la sección 3.2, y `sin-todos`, de la 3.5, ya están escritas.

<small>Fuentes: FRSF-guia2-ej18, TLS-makeset, PDR-RES-008, 61A-L1b.4, PY-sp23-hw09.no-repeats,
FRBA08-G3-1.10, NAV-9.2, UNAM-P3-E2, PY-fa19-hw06.unique; la parte de quitar repetidos de
6037-rec2.</small>
:::

[Solución del ejercicio 3-8-01](./soluciones-3-8.md#ejercicio-3-8-01)

## Conjuntos ordenados

Cuando los elementos se pueden comparar con `<`, como los números, hay una tercera representación:
una lista sin repetidos y **ordenada** de menor a mayor. Cuesta mantener el orden, y a cambio
varias operaciones se aceleran.

::: ejemplo 3-8-ordenados pertenencia, unión e intersección de conjuntos ordenados
<small>Fuentes: 61A-L6.2, PY-sp18-hw08.sets, ML-3.65, CA-ej-merge-sort-odd-even, TSPL-12.3.3,
PY-sp18-lab13.insert.</small>
:::

- **Buscar corta antes.** `pertenece-ordenado?` tiene una cláusula más que `pertenece?`: si `x` es
  menor que el primero, ya no puede estar, porque todos los que siguen son todavía mayores. Buscar
  el 6 en `(2 5 7 11 13)` se detiene en el 7, sin mirar el 11 ni el 13.
- **Agregar mantiene el orden.** `agregado-en-orden` es `insertado-en-orden`, de la sección 3.6,
  con una cláusula para el caso en que `x` ya está: entonces el conjunto queda igual. Con
  `insertado-en-orden`, el 7 aparece dos veces.
- **La unión es una mezcla.** `union-ordenada` compara los dos primeros, como `mezcla`: el menor va
  adelante y avanza su lista. La diferencia está en el empate. `mezcla` pone los dos, porque junta
  dos listas y conserva los repetidos; `union-ordenada` pone uno solo y avanzan **las dos** listas.
  Es la unión que prometió la sección 3.6: con `(1 3 5 8)` y `(2 3 8 9)`, la mezcla tiene dos 3 y
  dos 8, y la unión, uno de cada uno.
- **La intersección también.** `interseccion-ordenada` hace el mismo recorrido, pero solo guarda
  los empates. El menor de los dos primeros no puede estar en la otra lista, donde todo lo que
  queda es mayor, y se descarta.
- **La traza.** En `(union-ordenada '(1 3) '(3 4))`, el 1 sale de la primera lista; después los dos
  primeros son 3, y se pone uno solo; la primera lista se vació, y lo que queda de la segunda,
  `(4)`, va al final. Cada renglón del archivo vale `(1 3 4)`.
- **Una lista cualquiera, hecha conjunto ordenado.** `ordenada-por-mezcla`, de la sección 3.6,
  partía la lista con `repartidas`, que reparte los elementos como cartas entre dos jugadores con
  dos funciones que se llaman entre sí. `conjunto-ordenado` es la misma función con `union-ordenada`
  en lugar de `mezcla`: ordena y, de paso, quita los repetidos. Las últimas filas del archivo
  siguen un paso con `(5 3 9 3 1 5)`.

¿Cuánto se ahorra? `interseccion`, la de listas sin orden, pregunta `pertenece?` por cada elemento
de `a`, y cada pregunta puede recorrer `b` entero: con dos conjuntos de cien elementos, puede hacer
del orden de diez mil comparaciones. `interseccion-ordenada` avanza al menos una de las dos listas
en cada paso, así que no da más de doscientos pasos. Es una conjetura, hecha mirando el código; la
sección 3.10 cuenta las comparaciones y la comprueba.

Para probar una variante: escribir `diferencia-ordenada`, los elementos de `a` que no están en `b`,
con el mismo recorrido; predecir `(union-ordenada '(1 2) '(3 4))` y contar cuántas veces se llama a
sí misma.

## Un uso: el vocabulario de un texto

Un texto se puede escribir como una lista de símbolos. Su **vocabulario** es el conjunto de sus
palabras, y las palabras que dos textos comparten son la intersección de sus vocabularios.

::: ejemplo 3-8-usos el vocabulario de un texto y las palabras comunes
<small>Fuentes: ML-4-ej2, ML-4.60.</small>
:::

- **El orden del diccionario.** `sort`, de la biblioteca del curso (sección 1.9), recibe la
  comparación. Para símbolos, `palabra<?` pasa cada uno a cadena con `symbol->string` y compara con
  `string<?`, como en la sección 1.3: `come` va antes que `comen`, porque es un prefijo.
- **El vocabulario.** Ordenado, el cuento tiene las palabras iguales juntas: tres `el`, dos
  `gato`. En una lista ordenada, quitar los repetidos consecutivos quita todos los repetidos, como
  observó la solución del ejercicio 3-5-02. `vocabulario` junta las dos piezas: de once palabras
  quedan seis. Con `sin-repetidos`, del ★ 3-8-01, el vocabulario saldría en el orden en que las
  palabras aparecen en el texto; aquí sale en el del diccionario.
- **Las palabras comunes.** `palabras-comunes` interseca los dos vocabularios. Como `interseccion`
  conserva el orden de su primer argumento, que ya está ordenado, el resultado también sale
  ordenado, y no depende de cuál texto va primero.

Para probar una variante: escribir `solo-en-el-primero`, las palabras del cuento que la fábula no
usa; agregar un texto propio y buscar sus palabras comunes con los otros dos.

::: haskell
En Haskell, un **módulo** puede exportar un tipo sin exportar cómo está hecho. Quien usa
`Conjunto` ve las operaciones y sus firmas, y no puede hacer `head` de un conjunto, porque no sabe
que adentro hay una lista:

```haskell
module Conjunto (Conjunto, vacio, agregado, pertenece, cardinal) where

newtype Conjunto a = Conjunto [a]   -- la lista no se exporta

vacio :: Conjunto a
vacio = Conjunto []

agregado :: Eq a => a -> Conjunto a -> Conjunto a
agregado x (Conjunto xs)
  | x `elem` xs = Conjunto xs
  | otherwise   = Conjunto (x : xs)

pertenece :: Eq a => a -> Conjunto a -> Bool
pertenece x (Conjunto xs) = x `elem` xs

cardinal :: Conjunto a -> Int
cardinal (Conjunto xs) = length xs
```

`Eq a =>` dice que los elementos se tienen que poder comparar con `==`, como `pertenece?` los
compara con `equal?`. La biblioteca de Haskell trae `Data.Set`, que pide `Ord a`: los guarda
ordenados, como los conjuntos ordenados de esta sección, pero en un árbol. En OCaml, la misma idea
es una **firma de módulo**, con el tipo abstracto `'a t`:

```ocaml
module type CONJUNTO = sig
  type 'a t
  val vacio : 'a t
  val agregado : 'a -> 'a t -> 'a t
  val pertenece : 'a -> 'a t -> bool
  val cardinal : 'a t -> int
end
```

En Scheme, la separación es una disciplina: nada impide hacer `car` de un conjunto, pero un cliente
que lo hace depende de la representación, como advirtió la sección 2.8.
:::

## Lo que viene

La práctica tiene más operaciones (la diferencia, la diferencia simétrica, la intersección de
muchos conjuntos, el producto cartesiano), otras definiciones de subconjunto que pasan las mismas
pruebas, conjuntos manejados solo con funciones de elección, sin mirar la lista, y aplicaciones: las
monedas válidas, los ingredientes que faltan para una receta y el máximo común divisor como el
mayor de los divisores comunes.

La sección 3.9 representa **funciones finitas**, que son conjuntos de pares: una tabla. La 3.10
cuenta las comparaciones de las operaciones de esta sección, con listas ordenadas y sin ordenar.
El capítulo 4 guarda conjuntos ordenados en árboles binarios de búsqueda (sección 4.3), y la
sección 5.7 los representa con funciones: un conjunto es la pregunta «¿pertenece?».

Ejercicios de esta sección: [Práctica 3.8](./practica-3-8.md).
