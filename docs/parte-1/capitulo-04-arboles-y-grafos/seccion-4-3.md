---
prev:
  text: "4.2 Árboles binarios"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-2
next:
  text: "4.4 Árboles n-arios"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-4
---

# 4.3 Árboles binarios de búsqueda

Buscar un valor en una lista lo compara con sus elementos uno por uno (la sección 3.10, optativa,
cuenta esas comparaciones): aunque la lista esté ordenada, se recorre desde el principio, y un
valor que no está cuesta tantas comparaciones como elementos hay antes de su lugar. Una persona que
busca una palabra en un diccionario de papel no hace eso: abre por la mitad, mira una palabra, y
descarta de un golpe la mitad del libro que no puede contenerla. Una lista no se puede abrir por la
mitad; un árbol, en cierto modo, ya viene abierto: si está bien repartido, la raíz es la palabra
del medio, y cada subárbol, una de las dos mitades.

Esta sección ordena los valores de un árbol binario para que buscar baje por un solo subárbol. Con
la misma idea se inserta un valor, devolviendo un árbol nuevo que comparte con el viejo casi todos
sus nodos, se construye un árbol desde una lista y se ordena una lista.

## El orden como promesa

Un **árbol binario de búsqueda** (ABB) es un árbol binario en el que, en cada nodo, todos los
valores del subárbol izquierdo son menores que la raíz, y todos los del derecho, mayores. No es un
tipo nuevo: es un árbol de la sección 4.2, con los mismos constructores y selectores, que además
cumple una condición. Esa condición es un **invariante**: algo que vale en cada nodo del árbol, y
que cada función que arma un árbol de búsqueda se compromete a mantener.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n8 [label="8"]
  n3 [label="3"]
  n12 [label="12"]
  n1 [label="1"]
  n6 [label="6"]
  n10 [label="10"]
  n15 [label="15"]
  n4 [label="4"]
  v6 [style=invis]
  n8 -> n3
  n8 -> n12
  n3 -> n1
  n3 -> n6
  n12 -> n10
  n12 -> n15
  n6 -> n4
  n6 -> v6 [style=invis]
}
```

En el árbol del dibujo, la raíz es el 8: a su izquierda están el 1, el 3, el 4 y el 6, todos
menores, y a su derecha, el 10, el 12 y el 15, todos mayores. Lo mismo vale en el 3 (el 1 a la
izquierda; el 4 y el 6 a la derecha), en el 6 y en el 12. Que cada hijo esté del lado correcto de
su padre no alcanza: el 4 tiene que ser menor que el 6, que es su padre, pero también mayor que el
3 y menor que el 8, porque está a la derecha del 3 y a la izquierda del 8.

## Buscar bajando por un solo lado

Para saber si un valor está, se lo compara con la raíz. Si es la raíz, está. Si es menor, solo
puede estar en el izquierdo, porque todo el derecho es mayor que la raíz; si es mayor, solo en el
derecho. En cualquier caso, uno de los dos subárboles queda descartado sin mirarlo: es la mitad del
árbol si los dos tienen el mismo tamaño, y mucho menos si el árbol está desparejo, como se ve más
abajo.

::: ejemplo 4-3-buscar buscar en un árbol de búsqueda, y cuánto cuesta
<small>Fuentes: CA-ej-bst-in, HtDP2e-ej-325, L13-ej8, PY-sp15-hw7.bst-sets,
SICP-ej-conjuntos-en-arboles, MIC-ej-buscar-en-arbol, MIC-ej-ineficiencia-de-listas,
MIC-ej-eficiencia-de-arboles.</small>
:::

- **Cuatro casos.** `pertenece-abb?` tiene la guarda del vacío, como `pertenece-arbol?` de la
  sección 4.2, y después tres casos para un nodo, que salen de comparar `x` con la raíz: igual,
  menor o mayor. El `cond` los escribe en ese orden, y el `else` cubre el último: si `x` no es igual
  ni menor, es mayor.
- **Una sola llamada recursiva.** La plantilla del árbol hace una llamada por cada subárbol. Aquí
  cada nodo hace una sola, por el lado donde `x` puede estar, y la otra mitad nunca se mira. La
  plantilla sigue siendo la del árbol; lo que cambió es que el invariante deja elegir uno de los dos
  resultados sin calcular el otro.
- **Pensar en una capa.** Se supone que `(pertenece-abb? x (arbol-izq a))` responde bien si `x` está
  en el izquierdo. El invariante garantiza que, si `x` es menor que la raíz y está en el árbol, está
  en el izquierdo: con esas dos cosas, la respuesta para el árbol entero es la del izquierdo.
- **Las comparaciones, contadas.** `nodos-visitados` repite la recursión de `pertenece-abb?` y cuenta
  un nodo por cada raíz con que compara `x`. Buscar el 4 mira el 8, el 3, el 6 y el 4: cuatro nodos
  de ocho. Buscar el 5, que no está, mira los mismos cuatro y llega al vacío de la derecha del 4.
  `pertenece-arbol?`, que no sabe del orden, mira los ocho nodos para decir que el 5 no está.
- **Lo que mide el costo es la altura.** En `lleno` y en `cadena` están los mismos siete números, y
  los dos son árboles de búsqueda. Buscar el 7 o el 9 mira 3 nodos en el lleno, uno por nivel, y 7 en
  la cadena, que es una lista ordenada disfrazada de árbol. Una búsqueda baja a lo sumo $h + 1$
  nodos en un árbol de altura $h$, y un árbol lleno de altura $h$ tiene $2^{h+1} - 1$ nodos. Con mil
  valores, un árbol casi lleno tiene altura 9 y una búsqueda mira a lo sumo 10 nodos; una lista, o
  una cadena, hasta mil. Es el logaritmo $\log_2 n$, la cantidad de veces que $n$ se puede partir
  por la mitad (sección 3.10, optativa): en un árbol casi lleno, cada comparación divide por dos lo
  que queda por mirar.
- **Sin el invariante, la búsqueda se equivoca.** `sin-orden` es el árbol de la sección 4.2, que no
  es de búsqueda. Para el 7, `pertenece-abb?` compara con el 6, baja a la derecha porque 7 es mayor,
  no encuentra nada en el 9, y responde `#f`, aunque el 7 está a la izquierda del 2. La función no
  comprueba el orden: confía en él. El ejercicio ★ de esta sección escribe la comprobación.
- **Un conjunto ordenado.** La sección 3.8 guardaba un conjunto en una lista sin repetidos. Un árbol
  de búsqueda guarda uno también: `pertenece-abb?` es su pregunta «¿pertenece?», y el inorden de la
  sección 4.2 lista sus elementos de menor a mayor, porque visita primero todo lo menor que la raíz,
  después la raíz y después todo lo mayor. `lleno` y `cadena` tienen distinta forma, pero el mismo
  inorden: son dos árboles para el mismo conjunto.

Las comparaciones con `=` y `<` fijan que los valores son números. Un árbol de palabras
compararía con `string=?` y `string<?`, y uno de registros, como la agenda del ejercicio 4-2-11,
compararía sus claves: la práctica tiene los dos. El capítulo 5 escribe una sola búsqueda que
recibe la comparación como argumento.

Para probar una variante: buscar en `abb` el 0 y el 20, y contar a mano los nodos que mira cada
búsqueda antes de comprobarlo con `nodos-visitados`; escribir `pertenece-abb?` con `and` y `or`, sin
`cond`, como `pertenece-arbol?` en la sección 4.2.

El único ejercicio ★ de la sección comprueba el invariante. La trampa es mirar solo a los hijos:

::: ejercicio 4-3-01 ¿Es un árbol binario de búsqueda?
★ **(2)** Con los constructores y selectores de la barrera, escribir:

- **A.** `todos-menores?`, que dice si todos los valores de un árbol son menores que un número `v`;
- **B.** `todos-mayores?`, que dice si todos son mayores que `v`;
- **C.** `abb?`, que dice si un árbol es un árbol binario de búsqueda, usando A y B.

El árbol vacío es un árbol de búsqueda, y un valor repetido no cumple el orden. En el árbol
`(8 (3 () (9 () ())) ())`, cada hijo está del lado correcto de su padre, pero no es un árbol de
búsqueda: el 9 está a la izquierda del 8. Verificar prueba las funciones con `'()` y con `nil` como
árbol vacío.

<small>Fuentes: 61A-MT2-1.P2a, 61A-MT2-1.P2b, UA-P08-E6.</small>
:::

[Solución del ejercicio 4-3-01](./soluciones-4-3.md#ejercicio-4-3-01)

## Insertar devuelve un árbol nuevo

Insertar un valor en un árbol de búsqueda es llevarlo hasta el lugar donde la búsqueda lo
encontraría si estuviera: se baja comparando con cada raíz, como al buscar, y al llegar a un árbol
vacío se pone ahí una hoja. Nada se modifica, como en la sección 4.1: el resultado es un árbol
nuevo, y el viejo sigue disponible tal como estaba.

::: ejemplo 4-3-insertar insertar sin modificar, compartiendo lo que no cambia
<small>Fuentes: CA-8.6, HtDP2e-ej-326, COMP210-S03-Ex2-1, UCO-T6-ABB, HtDP1e-ext-8, ML-3-ej11,
UA-P08-E7, RFSE-ej-estructura-de-listas, MIC-ej-agregar-en-arbol.</small>
:::

- **Los mismos casos que buscar.** En el vacío, el valor nuevo es una hoja: `(insertado 5 arbol-vacio)`
  es `(5 () ())`. Si `x` es la raíz, ya está, y el árbol queda igual: el árbol guarda un conjunto,
  sin repetidos. Si es menor, el resultado es un nodo **nuevo** con la misma raíz, el izquierdo
  reemplazado por `(insertado x (arbol-izq a))`, y el mismo derecho; si es mayor, al revés.
- **Pensar en una capa.** Se supone que `(insertado 7 (arbol-izq abb))` ya es el izquierdo con el 7
  puesto en su lugar. Para el árbol entero, solo falta un nodo nuevo con el 8 y el derecho de
  siempre. El invariante se mantiene: el 7 bajó a la izquierda del 8 porque es menor que 8.
- **El viejo no cambia.** Después de calcular `nuevo`, `abb` se escribe igual que antes: el 6 sigue
  sin hijo derecho. `nuevo` tiene nueve nodos y `abb`, ocho.
- **Qué se copia y qué se comparte.** `insertado` arma un nodo nuevo con `crea-arbol` solo en los
  nodos del camino que baja hasta el lugar del 7: el 8, el 3 y el 6. Todo lo demás lo pasa tal como
  lo recibió: `(arbol-der a)` en el primer nodo es el subárbol del 12 de `abb`, no una copia. Los dos
  árboles **comparten** ese subárbol, la hoja del 1 y la del 4.
- **`eq?` lo muestra.** `equal?` dice si dos datos se escriben igual; `eq?`, sobre dos pares, si son
  el **mismo** par en la memoria. El derecho de `nuevo` y el de `abb` son el mismo: `eq?` responde
  `#t`. Los izquierdos no: el 3 de `nuevo` es un par nuevo, y además no se escriben igual, porque uno
  tiene el 7 y el otro no. La hoja del 1, más abajo, vuelve a ser la misma en los dos.
- **Insertar lo que ya está.** `(insertado 6 abb)` es igual a `abb`, pero no es el mismo árbol: el
  camino hasta el 6 (el 8 y el 3) se copió igual, y solo el subárbol del 6 se devolvió tal cual.

En el dibujo, los nodos copiados tienen el borde grueso, y cada nodo compartido aparece una sola
vez, con flechas desde los dos árboles:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  abb [shape=plaintext, width=0.6, label="abb"]
  nuevo [shape=plaintext, width=0.6, label="nuevo"]
  n8 [label="8"]
  n3 [label="3"]
  n6 [label="6"]
  m8 [label="8", color="#e8590c", penwidth=2.5]
  m3 [label="3", color="#e8590c", penwidth=2.5]
  m6 [label="6", color="#e8590c", penwidth=2.5]
  m7 [label="7", color="#e8590c", penwidth=2.5]
  n12 [label="12"]
  n10 [label="10"]
  n15 [label="15"]
  n1 [label="1"]
  n4 [label="4"]
  { rank=same; abb; nuevo }
  { rank=same; n8; m8 }
  { rank=same; n3; m3; n12 }
  abb -> n8
  nuevo -> m8
  n8 -> n3
  n8 -> n12
  m8 -> m3
  m8 -> n12
  n3 -> n1
  n3 -> n6
  m3 -> n1
  m3 -> m6
  n6 -> n4
  m6 -> n4
  m6 -> m7
  n12 -> n10
  n12 -> n15
}
```

Insertar en un árbol de altura $h$ copia a lo sumo $h + 1$ nodos, los mismos que mira una
búsqueda. En un árbol casi lleno de mil nodos, son diez; los otros novecientos noventa se
comparten.

**Copiar o compartir.** Compartir es seguro porque nada se modifica. Si un programa pudiera cambiar
el valor de un nodo en su lugar, cambiar la hoja del 1 de `nuevo` la cambiaría también en `abb`, y
quien todavía usara `abb` vería un árbol que nunca construyó. Sin mutación, eso no puede pasar: un
nodo compartido se lee desde los dos árboles y es el mismo dato para los dos. Copiar todo el árbol
en cada inserción daría los mismos resultados, con mil nodos copiados en lugar de diez. La Parte II
presenta la mutación, y con ella la pregunta de cuándo hace falta copiar.

Para probar una variante: insertar el 11 en `nuevo` y dibujar qué nodos se copian; escribir una
versión de `insertado` que, si el valor ya está, devuelva el mismo árbol, sin copiar el camino
(conviene preguntar primero con `pertenece-abb?`), y comprobarlo con `eq?`.

## Construir desde una lista, y ordenar

Un árbol de búsqueda se construye desde una lista insertando sus elementos uno por uno, desde un
árbol vacío. El primero queda en la raíz y cada uno de los siguientes baja hasta su lugar.

::: ejemplo 4-3-construir-y-ordenar el árbol de una lista, su forma, y el orden por árbol
<small>Fuentes: L99-P57, HtDP2e-ej-327, CA-8.7, CA-ej-bst-inorder, CA-8.14, MIC-ej-recorrer-arbol,
MIC-7.2.iii, MIC-ej-ml-arboles, MIC-ej-lisp-arboles.</small>
:::

- **Un acumulador.** `insertados` recorre la lista con el árbol construido hasta ahora como segundo
  parámetro, y le inserta cada elemento: es el acumulador de la sección 3.7, que aquí junta un árbol
  en lugar de un número o una lista. `lista->abb` lo empieza con el árbol vacío. Así el primer
  elemento se inserta primero y queda en la raíz, como pide el problema 57 de L-99:
  `(lista->abb '(3 2 5 7 1))` tiene el 3 arriba.
- **La traza.** Con `(3 2 5 7 1)`, el árbol crece así, un valor por paso:

  ```text
  (insertados (3 2 5 7 1) ())
  = (insertados (2 5 7 1) (3 () ()))
  = (insertados (5 7 1)   (3 (2 () ()) ()))
  = (insertados (7 1)     (3 (2 () ()) (5 () ())))
  = (insertados (1)       (3 (2 () ()) (5 () (7 () ()))))
  = (insertados ()        (3 (2 (1 () ()) ()) (5 () (7 () ()))))
  = (3 (2 (1 () ()) ()) (5 () (7 () ())))
  ```

- **La forma depende del orden.** Los mismos siete números dan árboles muy distintos. Con
  `(4 2 6 1 3 5 7)`, cada raíz es el del medio de lo que queda, y el árbol es lleno, de altura 2. Con
  la lista ordenada, cada valor nuevo es mayor que todos los anteriores y va siempre a la derecha:
  el árbol es una cadena de altura 6. La lista al revés da la cadena hacia la izquierda, y
  `(1 7 2 6 3 5 4)`, una que va y viene, pero igual de alta.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="(4 2 6 1 3 5 7): frondoso, altura 2"
  labelloc=b
  n4 [label="4"]
  n2 [label="2"]
  n6 [label="6"]
  n1 [label="1"]
  n3 [label="3"]
  n5 [label="5"]
  n7 [label="7"]
  n4 -> n2
  n4 -> n6
  n2 -> n1
  n2 -> n3
  n6 -> n5
  n6 -> n7
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="(1 2 3 4 5 6 7): flaco, altura 6"
  labelloc=b
  n1 [label="1"]
  n2 [label="2"]
  n3 [label="3"]
  n4 [label="4"]
  n5 [label="5"]
  n6 [label="6"]
  n7 [label="7"]
  v1 [style=invis]
  v2 [style=invis]
  v3 [style=invis]
  v4 [style=invis]
  v5 [style=invis]
  v6 [style=invis]
  n1 -> v1 [style=invis]
  n1 -> n2
  n2 -> v2 [style=invis]
  n2 -> n3
  n3 -> v3 [style=invis]
  n3 -> n4
  n4 -> v4 [style=invis]
  n4 -> n5
  n5 -> v5 [style=invis]
  n5 -> n6
  n6 -> v6 [style=invis]
  n6 -> n7
}
```

- **Ordenar con un árbol.** El inorden de un árbol de búsqueda sale ordenado. Entonces, para ordenar
  una lista, alcanza con construir su árbol y recorrerlo: es el **ordenamiento por árbol**.
  `ordenada-sin-repetidos` lo hace en una línea. El nombre avisa de un detalle: `insertado` no guarda
  repetidos, así que el segundo 1 de `(5 1 4 1 3)` se pierde. Para conservarlo, `insertado` tendría
  que mandar un valor igual a la raíz a uno de los dos lados, por ejemplo a la derecha.
- **Cuánto cuesta.** Construir el árbol hace, por cada elemento, las comparaciones de una búsqueda.
  Si el árbol queda frondoso, son unas $\log_2 n$ por elemento, unas $n \log_2 n$ en total, como el
  orden por mezcla de la sección 3.6. Con una lista ya ordenada, en cambio, el árbol es una cadena:
  el elemento $k$ baja por los $k - 1$ anteriores, y el total es $n(n-1)/2$, como el orden por
  inserción en el peor caso. El orden de la entrada decide cuál de los dos pasa.
- **El preorden alcanza.** En el preorden de un árbol, cada nodo aparece antes que sus subárboles.
  Si se insertan los valores en ese orden, cada uno llega cuando su padre ya está en el árbol, y cae
  en el mismo lugar que tenía: `(lista->abb (preorden abb))` es `abb`. Con el inorden, que está
  ordenado, sale una cadena de altura 7. Por eso, para reconstruir un árbol binario cualquiera hacen
  falta dos recorridos, como en el ejercicio 4-2-16, y para uno de búsqueda, uno solo.

Los valores de mayor a menor son el inorden del espejo, o el inorden con los dos subárboles
recorridos en el orden contrario, como en el ejercicio 4-2-26. Y en la disposición por inorden del
ejercicio 4-2-21, la coordenada $x$ de cada nodo de un árbol de búsqueda crece con su valor: el
dibujo queda ordenado de izquierda a derecha.

Para probar una variante: construir el árbol de `(5 3 18 1 4 12 21)` y el de `(3 2 5 7 4)`, y
comprobar con `simetrico?`, la solución del ejercicio 4-2-03, que el primero es simétrico y el
segundo no (es la prueba que propone L-99); buscar un orden de los números del 1 al 7 que dé altura
3.

::: haskell
En Haskell, buscar e insertar se escriben con un caso por variante, y los tres casos de un nodo,
con guardas:

```haskell
data Arbol a = Vacio | Nodo a (Arbol a) (Arbol a)

perteneceAbb :: Ord a => a -> Arbol a -> Bool
perteneceAbb _ Vacio = False
perteneceAbb x (Nodo r i d)
  | x == r    = True
  | x < r     = perteneceAbb x i
  | otherwise = perteneceAbb x d

insertado :: Ord a => a -> Arbol a -> Arbol a
insertado x Vacio = Nodo x Vacio Vacio
insertado x a@(Nodo r i d)
  | x == r    = a
  | x < r     = Nodo r (insertado x i) d
  | otherwise = Nodo r i (insertado x d)

listaAAbb :: Ord a => [a] -> Arbol a
listaAAbb = foldl (flip insertado) Vacio
```

El patrón `a@(Nodo r i d)` le da el nombre `a` al nodo entero, además de nombrar sus partes: así el
caso del igual devuelve el mismo árbol. `Ord a` pide que los valores tengan un orden, con `<` y
`==`; en Scheme, el código fija `<` y `=`, y sirve solo para números. En Haskell ningún dato se modifica nunca, así que la estructura se comparte
siempre, como en `insertado` de Scheme. `listaAAbb` usa `foldl`, el plegado que el capítulo 5
presenta, en lugar del acumulador escrito a mano. En OCaml, `<` y `=` ya sirven para cualquier tipo:

```ocaml
let rec insertado x a = match a with
  | Vacio -> Nodo (x, Vacio, Vacio)
  | Nodo (r, i, d) ->
      if x = r then a
      else if x < r then Nodo (r, insertado x i, d)
      else Nodo (r, i, insertado x d)
```
:::

## Lo que viene

La práctica busca el menor y el mayor de un árbol de búsqueda, el sucesor de un valor y los valores
entre dos cotas, sin recorrer las ramas que no pueden aportar; guarda las palabras de un texto con
su cuenta y los registros de una biblioteca por año; construye el árbol de altura mínima de una
lista ordenada; borra un valor; y termina con los árboles rojinegros, que se rebalancean al
insertar para que su altura no crezca más que el logaritmo de la cantidad de nodos.

La sección 4.4 deja los dos hijos: un nodo puede tener cualquier cantidad, guardados en una lista.

Ejercicios de esta sección: [Práctica 4.3](./practica-4-3.md).
