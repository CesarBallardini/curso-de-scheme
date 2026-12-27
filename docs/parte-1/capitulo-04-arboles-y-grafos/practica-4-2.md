# Práctica de la sección 4.2

Ejercicios de la sección «[4.2 Árboles binarios](./seccion-4-2.md)» del [capítulo 4](./index.md).
Los tres marcados con ★, «Contar hojas», «Nodos de un nivel» y «¿Es simétrico?», están en el texto
de la sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la
semana: el recorrido sugerido es **4-2-05**, **4-2-04** y **4-2-17**, unos veinticinco minutos en
total. El resto es práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a
paso, están en la [página de soluciones](./soluciones-4-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un árbol binario es el árbol vacío o la lista
`(valor izq der)`, y se usa a través de la barrera del texto: `arbol-vacio`, `arbol-vacio?`,
`crea-arbol`, `crea-hoja`, `arbol-raiz`, `arbol-izq` y `arbol-der`, que los ejercicios dan ya
escritos. Verificar suele repetir algunas pruebas con `nil` como árbol vacío: el código que respeta
la barrera pasa con las dos notaciones. Algunos ejercicios usan otras clases de árboles (personas,
edificios, móviles, árboles cuyas hojas son números), cada una con sus propios constructores y
selectores.

## Dificultad (1)

::: ejercicio 4-2-04 Hojas y nodos internos
**(1)** Una hoja es un nodo con sus dos subárboles vacíos, y un nodo interno es cualquier otro
nodo, aunque tenga un solo hijo. Con los constructores y selectores de la barrera y `hoja?`:

- **A.** Completar los cuatro huecos de `hojas`, la lista de los valores de las hojas, de izquierda
  a derecha.
- **B.** Escribir `nodos-internos`, la lista de los valores de los nodos internos, en preorden: cada
  nodo antes que sus subárboles, y el izquierdo antes que el derecho.
- **C.** Escribir `suma-de-hojas`, la suma de los valores de las hojas de un árbol de números.

Verificar repite algunas pruebas con `nil` como árbol vacío.

<small>Fuentes: L99-P61A, L99-P62, CS3-fa96-mt2-P6, DP-5.2-17, FRC-U4-f.</small>
:::

[Solución del ejercicio 4-2-04](./soluciones-4-2.md#ejercicio-4-2-04)

::: predecir 4-2-05 Escribir el árbol del dibujo
**(1)** Un árbol se dibuja con la raíz arriba y cada hijo debajo de su padre: el izquierdo a la
izquierda y el derecho a la derecha. Un nodo con un solo hijo lo tiene de un lado, y del otro cuelga
un árbol vacío, que no se dibuja.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="A"
  labelloc=b
  n8 [label="8"]
  n3 [label="3"]
  n5 [label="5"]
  n1 [label="1"]
  v3 [style=invis]
  n4 [label="4"]
  n2 [label="2"]
  n8 -> n3
  n8 -> n5
  n3 -> n1
  n3 -> v3 [style=invis]
  n5 -> n4
  n5 -> n2
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="B"
  labelloc=b
  na [label="a"]
  va [style=invis]
  nb [label="b"]
  nc [label="c"]
  vb [style=invis]
  na -> va [style=invis]
  na -> nb
  nb -> nc
  nb -> vb [style=invis]
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="C"
  labelloc=b
  n10 [label="10"]
  n20 [label="20"]
  n30 [label="30"]
  v20 [style=invis]
  n40 [label="40"]
  n10 -> n20
  n10 -> n30
  n20 -> v20 [style=invis]
  n20 -> n40
}
```

Primero, escribir cada árbol dibujado como la lista `(valor izq der)`, citada, con el árbol vacío
que pide cada fila: `()` o `nil`. Después, con la barrera de la sección y `pertenece-arbol?`, que ya
están definidas, y los árboles `p` y `q` de estos dos dibujos, predecir el valor de cada fila.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="p"
  labelloc=b
  n6 [label="6"]
  n9 [label="9"]
  n1 [label="1"]
  n2 [label="2"]
  n7 [label="7"]
  v1 [style=invis]
  n5 [label="5"]
  n6 -> n9
  n6 -> n1
  n9 -> n2
  n9 -> n7
  n1 -> v1 [style=invis]
  n1 -> n5
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="q"
  labelloc=b
  n4 [label="4"]
  n8 [label="8"]
  v4 [style=invis]
  v8 [style=invis]
  n3 [label="3"]
  n4 -> n8
  n4 -> v4 [style=invis]
  n8 -> v8 [style=invis]
  n8 -> n3
}
```

<small>Fuentes: CS3-fa96-mt2-P5, HtDP2e-ej-322.</small>
:::

[Solución del ejercicio 4-2-05](./soluciones-4-2.md#ejercicio-4-2-05)

::: ejercicio 4-2-06 Un árbol de ancestros
**(1)** Un **árbol de ancestros** es `desconocido`, o una persona con su nombre, su año de
nacimiento, el color de sus ojos y los árboles de ancestros de su padre y de su madre. Es un árbol
binario con otros nombres: el padre hace de subárbol izquierdo y la madre, de derecho. El
constructor `crea-persona`, los selectores `persona-nombre`, `persona-nacimiento`, `persona-ojos`,
`persona-padre` y `persona-madre`, `desconocido` y `desconocido?` ya están escritos, y también
`lucia`, la familia del dibujo. Usando solo esos nombres, escribir:

- **A.** `cantidad-personas`, cuántas personas conocidas tiene el árbol;
- **B.** `cantidad-con-desconocidos`, cuántos lugares tiene, contando también cada desconocido;
- **C.** `colores-de-ojos`, la lista de los colores de ojos de todas las personas, con repetidos:
  primero el de la persona, después los del árbol del padre y al final los del árbol de la madre;
- **D.** `edad-promedio`, que recibe además el año actual y devuelve la edad promedio de las
  personas del árbol, que tiene al menos una. Una edad es el año actual menos el de nacimiento.

Con 2026 como año actual, la familia de Lucía tiene siete personas y su edad promedio es `449/7`.
Verificar repite algunas pruebas con el símbolo `nadie` como desconocido.

```dot
digraph {
  node [shape=box, fontsize=11]
  ordering=out
  lucia [label="Lucía\n2005, verde"]
  martin [label="Martín\n1975, negro"]
  sofia [label="Sofía\n1978, miel"]
  ernesto [label="Ernesto\n1948, azul"]
  raul [label="Raúl\n1950, negro"]
  elena [label="Elena\n1952, verde"]
  oculto [style=invis]
  clara [label="Clara\n1925, gris"]
  lucia -> martin
  lucia -> sofia
  martin -> ernesto
  sofia -> raul
  sofia -> elena
  elena -> oculto [style=invis]
  elena -> clara
}
```

<small>Fuentes: HtDP2e-ej-310, COMP210-S03-HW5-1, HtDP2e-ej-312, HtDP2e-ej-311.</small>
:::

[Solución del ejercicio 4-2-06](./soluciones-4-2.md#ejercicio-4-2-06)

::: ejercicio 4-2-07 Edificios de ladrillos
**(1)** Un ladrillo tiene un número y un color. Un **edificio** es el `suelo`, o un ladrillo apoyado
sobre dos edificios, uno a su izquierda y otro a su derecha. Cada ladrillo mide 10 de alto. Los
constructores, los selectores y los predicados de los dos tipos ya están escritos, y también `muro`,
el edificio del dibujo. El comentario del bloque trae la plantilla de una función sobre otro árbol,
uno con cadenas en las hojas.

- **A.** Escribir, como comentario, la plantilla de una función sobre un edificio.
- **B.** `cantidad-ladrillos`, cuántos ladrillos tiene un edificio.
- **C.** `altura-de-edificio`, su altura: la de su columna de ladrillos más alta.
- **D.** `hay-ladrillo-de-color?`, si el edificio tiene algún ladrillo del color dado.
- **E.** `ladrillo-de-color`, algún ladrillo del color dado (el ladrillo, no el edificio que se
  apoya en él), o `#f` si no hay ninguno. Sin usar `hay-ladrillo-de-color?`, sin mirar dos veces
  una parte del edificio, y sin seguir buscando después de encontrar uno.

`muro` tiene 4 ladrillos y mide 30; `(ladrillo-de-color 'azul muro)` es `(ladrillo 2 azul)`.
Verificar repite algunas pruebas con la lista vacía como suelo.

```dot
digraph {
  node [shape=box, fontsize=11]
  ordering=out
  l1 [label="1 rojo"]
  l2 [label="2 azul"]
  l4 [label="4 gris"]
  oculto [style=invis]
  l3 [label="3 rojo"]
  l1 -> l2
  l1 -> l4
  l2 -> oculto [style=invis]
  l2 -> l3
}
```

<small>Fuentes: CS2500-S23-HW8-1, CS2500-S23-HW8-2, CS2500-S23-HW8-3, CS2500-S23-HW8-4,
CS2500-S23-HW8-5, CS2500-S23-HW8-6.</small>
:::

[Solución del ejercicio 4-2-07](./soluciones-4-2.md#ejercicio-4-2-07)

::: ejercicio 4-2-08 Suma y máximo de un árbol con valores en las hojas
**(1)** Otra representación de un árbol binario, sin árbol vacío: un árbol es una **hoja**, que se
escribe como el valor mismo, o un **nodo**, la lista de tres `(valor izq der)`. El árbol del dibujo,
`ejemplo`, es `(5 (8 3 -2) 11)`: los círculos son nodos y los cuadrados, hojas. Los constructores
`crea-nodo` y `crea-hoja-valor`, los selectores `nodo-valor`, `nodo-izq`, `nodo-der` y `hoja-valor`,
y el predicado `es-hoja?` ya están escritos. Usando solo esos nombres, escribir:

- **A.** `aparece?`, que dice si un valor aparece en el árbol, en una hoja o en un nodo;
- **B.** `suma-total`, la suma de todos los valores de un árbol de números;
- **C.** `valor-maximo`, el mayor valor de un árbol de números.

Verificar repite algunas pruebas con otra representación de las hojas.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n5 [label="5"]
  n8 [label="8"]
  h11 [label="11", shape=box]
  h3 [label="3", shape=box]
  hm2 [label="-2", shape=box]
  n5 -> n8
  n5 -> h11
  n8 -> h3
  n8 -> hm2
}
```

<small>Fuentes: PRE-4.3.2.</small>
:::

[Solución del ejercicio 4-2-08](./soluciones-4-2.md#ejercicio-4-2-08)

::: ejercicio 4-2-26 Igualdad y contención de árboles binarios
**(1)** Con árboles binarios de números y la barrera de la sección:

- **A.** Escribir `arboles-iguales?`, que dice si dos árboles tienen la misma forma y los mismos
  valores en los mismos lugares, **sin usar `equal?`**: los valores se comparan con `=`. Verificar
  compara también un árbol escrito con `()` con el mismo árbol escrito con `nil`, y los da por
  iguales.
- **B.** Escribir `subarbol?`, que dice si un árbol `s` es un subárbol de `a`: el mismo `a`, o uno de
  los árboles que cuelgan de sus nodos, entero hasta las hojas. El árbol vacío es subárbol de
  cualquier árbol.
- **C.** En un árbol de búsqueda, como `de-busqueda` de la sección, el inorden da los valores de
  menor a mayor. Escribir `valores-de-mayor-a-menor`, que los da de mayor a menor.

<small>Fuentes: MIC-7.2.i, MIC-7.2.ii, MIC-10.5.</small>
:::

[Solución del ejercicio 4-2-26](./soluciones-4-2.md#ejercicio-4-2-26)

## Dificultad (2)

::: ejercicio 4-2-09 Ancestros de ojos azules y el más lejano
**(2)** Con el árbol de ancestros del ejercicio 4-2-06, los mismos nombres y la misma familia de
Lucía. `de-ojos-azules?` ya está escrita: dice si **alguien** del árbol, la persona de la raíz
incluida, tiene ojos azules. Usando solo el constructor, los selectores, `desconocido` y
`desconocido?`, escribir:

- **A.** `ancestro-de-ojos-azules?`, que dice si algún **ancestro** de la persona (su padre, su
  madre, sus abuelos…), sin contarla a ella, tiene ojos azules. Con `desconocido`, `#f`.
- **B.** `ancestro-de-mayor-generacion`, que recibe una persona y devuelve el par
  `(nombre . generacion)` de su ancestro conocido más lejano. La persona es la generación 0, sus
  padres la 1, sus abuelos la 2. Si no tiene ningún ancestro conocido, el resultado es ella misma,
  con 0. Si los dos lados llegan igual de lejos, se sigue por el lado del padre. `alejado` ya está
  escrita: suma 1 a la generación de un par.

Ernesto tiene ojos azules y ningún ancestro conocido: `(de-ojos-azules? ernesto)` es `#t` y
`(ancestro-de-ojos-azules? ernesto)`, `#f`. `(ancestro-de-mayor-generacion lucia)` es `("Clara" . 3)`.
Verificar repite algunas pruebas con el símbolo `nadie` como desconocido.

<small>Fuentes: HtDP2e-ej-313, COMP210-S03-HW6-1.</small>
:::

[Solución del ejercicio 4-2-09](./soluciones-4-2.md#ejercicio-4-2-09)

::: ejercicio 4-2-10 Caminos de izquierda y derecha
**(2)** Un camino es una lista de los símbolos `izq` y `der`: desde la raíz, cada símbolo baja al
hijo izquierdo o al derecho. En el árbol del dibujo, el camino `(izq der)` lleva al subárbol de raíz
6, y el camino `()` deja el árbol entero.

- **A.** Escribir `subarbol-en`, que recibe un árbol y un camino y devuelve el subárbol al que lleva
  el camino. Si el camino pide un hijo del árbol vacío, como `(der der izq)` en el dibujo, el
  resultado es un error.
- **B.** El camino puede tener además el símbolo `tomar`, que guarda el valor del nodo donde se está
  sin moverse de él. Escribir `valores-tomados`, la lista de los valores guardados, en el orden del
  camino: en el dibujo, `(tomar izq der tomar izq tomar)` da `(8 6 5)`.
- **C.** En un bosque, cada lugar es un cruce, del que salen dos sendas, la izquierda y la derecha,
  o un lugar sin salida, y cualquiera de ellos puede ser la casa. Ninguna senda vuelve a un lugar ya
  visitado. Usando solo el tipo abstracto lugar que ya está escrito (`crea-cruce`,
  `crea-sin-salida`, `casa?`, `sin-salida?`, `lugar-izq` y `lugar-der`), escribir
  `hay-camino-a-casa?`, si desde un lugar se puede llegar a la casa, quizás sin moverse, y
  `camino-a-casa`, la lista de `izq` y `der` que lleva a la casa, probando primero por la izquierda,
  o `#f` si no hay ningún camino. Verificar prueba la parte C con dos representaciones del lugar.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n8 [label="8"]
  n3 [label="3"]
  n12 [label="12"]
  n1 [label="1"]
  n6 [label="6"]
  n5 [label="5"]
  n10 [label="10"]
  x6 [style=invis]
  x12 [style=invis]
  n8 -> n3
  n8 -> n12
  n3 -> n1
  n3 -> n6
  n6 -> n5
  n6 -> x6 [style=invis]
  n12 -> n10
  n12 -> x12 [style=invis]
}
```

<small>Fuentes: HtDP2e-ej-390, HtDP2e-ej-392, CS2500-F14-Ex2-3, CS3-fa03-mt2-P5, UA-P08-E7.</small>
:::

[Solución del ejercicio 4-2-10](./soluciones-4-2.md#ejercicio-4-2-10)

::: ejercicio 4-2-11 Buscar sin orden
**(2)** Tres búsquedas en árboles cuyos valores no siguen ningún orden.

- **A.** Una agenda es un árbol binario cuyos valores son entradas `(entrada clave nombre)`, con
  `crea-entrada`, `entrada-clave` y `entrada-nombre`; las claves son números distintos, sin orden.
  Escribir `nombre-de`, que recibe una clave y una agenda y devuelve el nombre de la entrada con
  esa clave, o `#f` si no hay ninguna.
- **B.** Otra forma de árbol: un árbol numérico es un número, que es una hoja, o una rama con un
  número y dos árboles numéricos. No hay árbol vacío. Ya están escritos `crea-rama`, `rama?`,
  `rama-valor`, `rama-izq` y `rama-der`. Usando solo esas funciones, escribir `valor-de-la-raiz`,
  `contiene-valor?` (si algún nodo, rama u hoja, tiene ese valor) y los valores de los nodos que
  están más a la izquierda y más a la derecha, `valor-del-extremo-izquierdo` y
  `valor-del-extremo-derecho`. En el árbol del dibujo son 7, 2 y 5, y `(contiene-valor? t 3)` es
  `#t`.
- **C.** Escribir `cantidad-hojas-pares`, cuántas hojas de un árbol numérico son números pares: 3 en
  el dibujo (el 2, el 8 y el 6; el 4 y el 12 son ramas).

Verificar repite algunas pruebas con otra representación de cada árbol.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n7 [label="7"]
  n4 [label="4"]
  n12 [label="12"]
  n2 [label="2"]
  n9 [label="9"]
  n3 [label="3"]
  n5 [label="5"]
  n8 [label="8"]
  n6 [label="6"]
  n7 -> n4
  n7 -> n12
  n4 -> n2
  n4 -> n9
  n12 -> n3
  n12 -> n5
  n3 -> n8
  n3 -> n6
}
```

<small>Fuentes: HtDP2e-ej-323, CHI-EJ-4.2, CS2500-F14-Ex2-2.</small>
:::

[Solución del ejercicio 4-2-11](./soluciones-4-2.md#ejercicio-4-2-11)

::: ejercicio 4-2-12 La altura con acumulador
**(2)** La **profundidad** de un nodo es la cantidad de aristas que lo separan de la raíz: la raíz
tiene profundidad 0, sus hijos 1, sus nietos 2. La altura de un árbol es la mayor profundidad de sus
nodos, y la del árbol vacío es −1, como en la sección. En el dibujo, debajo de cada valor está su
profundidad:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.6, fontsize=11]
  ordering=out
  n6 [label="6\n0"]
  n2 [label="2\n1"]
  n9 [label="9\n1"]
  n7 [label="7\n2"]
  n4 [label="4\n2"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

`profundidad-maxima` recorre el árbol llevando un **acumulador**, la profundidad `p` del nodo en el
que está. Recibe un árbol `a` y la profundidad `p` de su raíz dentro de un árbol más grande, y
devuelve la mayor profundidad de un nodo de `a`; si `a` está vacío, devuelve la de su padre, `p - 1`.
Completar sus tres huecos, y el de `altura`, que la usa.

<small>Fuente: HtDP2e-ej-498.</small>
:::

[Solución del ejercicio 4-2-12](./soluciones-4-2.md#ejercicio-4-2-12)

::: ejercicio 4-2-13 Completo, balanceado, con las hojas a la misma profundidad
**(2)** La profundidad de un nodo es la cantidad de aristas desde la raíz hasta él: la raíz tiene
profundidad 0. Escribir tres predicados sobre árboles binarios, con `hoja?` y `altura` de la
sección, que ya están escritas:

- **A.** `hojas-al-mismo-nivel?`: todas las hojas tienen la misma profundidad.
- **B.** `completo?`: si el árbol tiene altura $h$, cada nodo de profundidad $h$ es una hoja y cada
  nodo de profundidad menor tiene sus dos hijos. Es el árbol que tiene todos los nodos que caben en
  su altura, y se lo llama también lleno.
- **C.** `balanceado?`: en cada nodo, las alturas de sus dos subárboles difieren a lo sumo en 1.

El árbol vacío cumple los tres. Un árbol con nodos de un solo hijo puede cumplir A, si todas sus
hojas están a la misma profundidad: el hijo que falta es un árbol vacío, no una hoja.

<small>Fuentes: UA06-C6-E3, FRSF-guia2-ej10, FRSF-parcial-2C2024-balanceado.</small>
:::

::: predecir 4-2-13 Completo, balanceado, con las hojas a la misma profundidad
Clasificar cada árbol según cuáles de los tres predicados cumple. Las dos últimas filas describen
un árbol: si no puede existir, la respuesta es `imposible`.
:::

[Solución del ejercicio 4-2-13](./soluciones-4-2.md#ejercicio-4-2-13)

::: ejercicio 4-2-14 Un árbol completo de n nodos
**(2)** Cada nodo de un árbol binario tiene una dirección: la raíz tiene la 1, y los hijos del nodo
de dirección $k$ tienen las direcciones $2k$, el izquierdo, y $2k + 1$, el derecho. Un árbol de $n$
nodos es *completo por direcciones* si sus nodos ocupan justo las direcciones de 1 a $n$: todos los
niveles están llenos salvo quizás el último, cuyos nodos están todos a la izquierda. El dibujo
muestra el de seis nodos, con la dirección de cada nodo como valor.

- **A.** Escribir `arbol-completo-de`, que recibe $n$ y devuelve el árbol completo por direcciones
  de $n$ nodos, con la dirección de cada nodo como valor.
- **B.** Escribir `completo-por-direcciones?`, si un árbol, con cualquier valor en sus nodos, es
  completo por direcciones. `cantidad-nodos` ya está escrita.

Este «completo» es más débil que el `completo?` del ejercicio 4-2-13, que pide también el último
nivel lleno: el árbol del dibujo es completo por direcciones, pero no `completo?`.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n1 [label="1"]
  n2 [label="2"]
  n3 [label="3"]
  n4 [label="4"]
  n5 [label="5"]
  n6 [label="6"]
  x3 [style=invis]
  n1 -> n2
  n1 -> n3
  n2 -> n4
  n2 -> n5
  n3 -> n6
  n3 -> x3 [style=invis]
}
```

<small>Fuente: L99-P63.</small>
:::

[Solución del ejercicio 4-2-14](./soluciones-4-2.md#ejercicio-4-2-14)

::: ejercicio 4-2-15 Móviles
**(2)** Un **móvil** cuelga del techo: es una varilla con dos ramas, la izquierda y la derecha. Cada
rama tiene un largo y una carga, que es una pesa (un número, su peso) u otro móvil. El peso de las
varillas no cuenta. Un móvil está **equilibrado** si el momento de su rama izquierda (el largo por el
peso que cuelga de ella) es igual al de la derecha, y además cada móvil que cuelga de él está
equilibrado. En el dibujo, el móvil `grande`: cada flecha es una rama con su largo, y cada caja, una
pesa. Está equilibrado: $4 \cdot 10 = 5 \cdot 8$ arriba, y $2 \cdot 6 = 3 \cdot 4$ en el móvil de la
izquierda.

```dot
digraph {
  node [shape=box, fontsize=12]
  ordering=out
  m1 [label="", shape=point, width=0.12]
  m2 [label="", shape=point, width=0.12]
  p6 [label="6"]
  p4 [label="4"]
  p8 [label="8"]
  m1 -> m2 [label=" 4"]
  m1 -> p8 [label=" 5"]
  m2 -> p6 [label=" 2"]
  m2 -> p4 [label=" 3"]
}
```

- **A.** Con la representación del bloque, que guarda un móvil como `(movil izq der)` y una rama como
  `(rama largo carga)`, escribir `peso-total`, `equilibrado?`, `promedio-de-pesas` (el promedio de
  los pesos de las pesas) y `aligerado` (el mismo móvil con cada pesa a la mitad de su peso), usando
  solo los constructores, los selectores y `movil?`. Conviene escribir una función para cada tipo:
  una para un móvil y otra para una carga.
- **B.** Otra representación no lleva etiquetas: un móvil es el par `(izq . der)` y una rama, el par
  `(largo . carga)`. Escribir para ella `crea-movil-b`, `movil-b-izq`, `movil-b-der`, `movil-b?`,
  `crea-rama-b`, `rama-b-largo` y `rama-b-carga`. Verificar prueba las funciones de la parte A con
  las dos representaciones.

<small>Fuentes: 61A-H5.3, C211-24-ps6b.</small>
:::

[Solución del ejercicio 4-2-15](./soluciones-4-2.md#ejercicio-4-2-15)

::: ejercicio 4-2-16 Reconstruir desde dos recorridos
**(2)** Dos árboles distintos pueden tener el mismo preorden: `(1 2 3)` es el preorden de la cadena
que baja por la izquierda y también el de la que baja por la derecha. Pero si los valores de los
nodos son todos distintos, el preorden y el inorden juntos describen un solo árbol. Escribir
`reconstruido`, que recibe el preorden y el inorden de un árbol y devuelve el árbol. `preorden` e
`inorden`, del ejemplo 4-2-recorridos, y `primeros` y `sin-los-primeros`, del capítulo 3, ya están
escritos. Verificar comprueba, para varios árboles, que `(reconstruido (preorden a) (inorden a))` es
`a`, con `'()` y con `nil` como árbol vacío.

<small>Fuente: L99-P68.</small>
:::

[Solución del ejercicio 4-2-16](./soluciones-4-2.md#ejercicio-4-2-16)

::: ejercicio 4-2-17 Inorden sin concatenar
**(2)** `preorden-sobre`, de la sección, pone el preorden de un árbol delante de una lista `resto`
sin hacer ningún `append`. Escribir `inorden-sobre` con la misma idea: el inorden de `a` (el
izquierdo, la raíz, el derecho) puesto delante de `resto`, **sin usar `append` ni `concatenada`**.
Después, escribir `inorden` con ella. Por ejemplo, con el árbol de la sección,
`(inorden-sobre ejemplo '(fin))` es `(7 2 4 6 9 fin)`.

<small>Fuente: CA-8.4.</small>
:::

[Solución del ejercicio 4-2-17](./soluciones-4-2.md#ejercicio-4-2-17)

::: ejercicio 4-2-18 Listado con sangría
**(2)** Una forma de mirar un árbol grande sin dibujarlo es listar un nodo por renglón, con más
sangría cuanto más hondo está. El listado se arma primero como dato: una *línea* es una lista
`(profundidad valor)`, con la profundidad del nodo (la raíz tiene 0) y su valor, o el símbolo
`vacio` si en ese lugar hay un árbol vacío.

- **A.** Escribir `listado`, la lista de las líneas de todos los nodos y árboles vacíos de un
  árbol, en preorden: cada nodo, seguido de las líneas de su subárbol izquierdo y después de las del
  derecho. `(listado (crea-hoja 5))` es `((0 5) (1 vacio) (1 vacio))`.
- **B.** En un árbol cuyos valores son libros, registros con `crea-libro`, `libro-titulo` y
  `libro-autor`, el listado completo muestra cada registro entero y se lee mal. Escribir
  `listado-de-titulos`, el mismo listado con solo el título de cada libro como valor.
- **C.** Escribir `renglones`, que recibe el listado de un árbol de números y devuelve una cadena
  por línea: dos espacios por cada nivel de profundidad, seguidos del valor, o de `"vacío"`.
  `(renglones (listado (crea-hoja 5)))` es `("5" "  vacío" "  vacío")`.

<small>Fuentes: CA-13.16, CA-13.22.</small>
:::

[Solución del ejercicio 4-2-18](./soluciones-4-2.md#ejercicio-4-2-18)

::: ejercicio 4-2-19 El cuadro de un torneo
**(2)** Un torneo de eliminación se juega con un **cuadro**: un árbol binario con los equipos en las
hojas y un partido en cada nodo interno, cuyo valor es el símbolo `partido`. Los equipos llegan en
una lista ordenada por ranking, el mejor primero, y el cuadro se arma así: con un solo equipo, es su
hoja; con más, es un partido entre el cuadro de los equipos de las posiciones impares y el de los de
las posiciones pares, contadas desde 1. Así, el primero y el segundo del ranking solo se pueden
cruzar en la final. Con tres equipos, el segundo pasa libre a la final:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  p1 [label="", shape=point, width=0.12]
  p2 [label="", shape=point, width=0.12]
  a [label="a"]
  b [label="b"]
  c [label="c"]
  p1 -> p2
  p1 -> b
  p2 -> a
  p2 -> c
}
```

- **A.** Escribir `en-posiciones-impares` y `en-posiciones-pares` como en el ejercicio 3-2-22, pero
  cada una llamando a la otra: lo que está en una posición impar de una lista está en una posición
  par de su `cdr`.
- **B.** Escribir `cuadro`, que recibe una lista de al menos un equipo y devuelve el cuadro.
- **C.** Escribir `primera-ronda`, la lista de los partidos que se pueden jugar ya, porque sus dos
  equipos están en el cuadro: los nodos cuyos dos hijos son hojas, cada uno como la lista de los dos
  equipos, de izquierda a derecha. Para el cuadro de `(a b c d)`, es `((a c) (b d))`.

<small>Fuente: C211-24-ps11a.</small>
:::

[Solución del ejercicio 4-2-19](./soluciones-4-2.md#ejercicio-4-2-19)

::: ejercicio 4-2-20 El árbol de menor peso
**(2)** Un **árbol con pesos** tiene un número positivo, su peso, en cada hoja; el valor de los nodos
internos no cuenta, y aquí es el símbolo `nodo`. La **profundidad** de una hoja es la cantidad de
aristas desde la raíz hasta ella, y el **peso del árbol** es la suma, sobre todas las hojas, del peso
de cada una por su profundidad. El árbol del dibujo pesa $7 \cdot 1 + 5 \cdot 2 + 2 \cdot 3 + 3 \cdot
3 = 32$:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n1 [label="", shape=point, width=0.12]
  n2 [label="", shape=point, width=0.12]
  n3 [label="", shape=point, width=0.12]
  h7 [label="7"]
  h5 [label="5"]
  h2 [label="2"]
  h3 [label="3"]
  n1 -> h7
  n1 -> n2
  n2 -> h5
  n2 -> n3
  n3 -> h2
  n3 -> h3
}
```

Escribir `peso-de-arbol` y `arbol-de-menor-peso`, que recibe una lista de al menos un árbol con pesos
y devuelve el de menor peso; si hay empate, el primero de la lista. Conviene un auxiliar que reciba
además la profundidad del nodo que mira.

<small>Fuente: FRSF-guia2-ej40.</small>
:::

[Solución del ejercicio 4-2-20](./soluciones-4-2.md#ejercicio-4-2-20)

::: ejercicio 4-2-21 Disposición en el plano
**(2)** Para dibujar un árbol, cada nodo necesita sus coordenadas: $y$ es su profundidad, con la raíz
en 1, y $x$ crece hacia la derecha. El resultado de las dos funciones es un árbol con la misma forma
que el original, cuyo valor en cada nodo es un **valor ubicado** `(valor (x . y))`; su constructor
`crea-ubicado` y sus selectores `ubicado-valor`, `ubicado-x` y `ubicado-y` ya están escritos, junto
con la barrera, `cantidad-nodos` y `altura`.

- **A.** Escribir `disposicion-por-inorden`: la $x$ de cada nodo es su posición en el inorden,
  contada desde 1. Así, dos nodos nunca caen en la misma columna. En el árbol de la sección, el 7
  queda en `(1 . 3)`, el 2 en `(2 . 2)`, el 4 en `(3 . 3)`, el 6 en `(4 . 1)` y el 9 en `(5 . 2)`,
  como en el dibujo.
- **B.** Escribir `disposicion-espaciada`: cada nodo queda a la misma distancia horizontal de sus
  dos hijos. Esa distancia es 1 cuando los hijos están en el nivel más hondo del árbol, y se
  duplica en cada nivel hacia arriba. El nodo de más a la izquierda tiene $x = 1$.
  En el árbol de la sección, la raíz está a distancia 2 de sus hijos, y el 2, a distancia 1 de los
  suyos: el 9 pasa a `(6 . 2)`, y los demás quedan donde estaban.

```dot
digraph {
  layout=neato
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  n6 [label="6", pos="2.4,-0.7!"]
  n2 [label="2", pos="1.2,-1.4!"]
  n9 [label="9", pos="3.0,-1.4!"]
  n7 [label="7", pos="0.6,-2.1!"]
  n4 [label="4", pos="1.8,-2.1!"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

Verificar repite algunas pruebas con `nil` como árbol vacío.

<small>Fuentes: L99-P64, L99-P65.</small>
:::

[Solución del ejercicio 4-2-21](./soluciones-4-2.md#ejercicio-4-2-21)

## Dificultad (3)

::: ejercicio 4-2-22 Disposición compacta
**(3)** La disposición espaciada del ejercicio 4-2-21 deja mucho lugar vacío en un árbol con huecos.
La **compacta** también pone cada nodo a la misma distancia de sus dos hijos, pero elige esa
distancia en cada nodo: es el menor entero, nunca menor que 1, que separa sus dos subárboles.
Separarlos quiere decir que, en cada nivel que tienen los dos, el nodo de más a la derecha del
subárbol izquierdo queda por lo menos 1 a la izquierda del nodo de más a la izquierda del subárbol
derecho. La raíz está en $y = 1$, el nodo de más a la izquierda en $x = 1$, y el resultado es un
árbol de valores ubicados `(valor (x . y))`, como en 4-2-21. En el árbol de la sección, los dos
subárboles de la raíz quedan a distancia 1, y el 4 cae justo debajo del 6:

```dot
digraph {
  layout=neato
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  n6 [label="6", pos="1.8,-0.7!"]
  n2 [label="2", pos="1.2,-1.4!"]
  n9 [label="9", pos="2.4,-1.4!"]
  n7 [label="7", pos="0.6,-2.1!"]
  n4 [label="4", pos="1.8,-2.1!"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

El **contorno** de un árbol es una lista con un par `(izq . der)` por nivel, desde la raíz hacia
abajo: cuánto se corren, respecto de la raíz, el nodo de más a la izquierda y el de más a la derecha
de ese nivel. El de una hoja es `((0 . 0))`; el del árbol vacío, `()`; el del árbol de la sección,
`((0 . 0) (-1 . 1) (-2 . 0))`.

- **A.** Escribir `separacion`, que recibe el contorno del subárbol izquierdo y el del derecho, y
  devuelve la distancia de la raíz a cada uno de sus hijos.
- **B.** Escribir `contorno`.
- **C.** Escribir `disposicion-compacta`.

Verificar repite algunas pruebas con `nil` como árbol vacío.

<small>Fuente: L99-P66.</small>
:::

[Solución del ejercicio 4-2-22](./soluciones-4-2.md#ejercicio-4-2-22)

::: predecir 4-2-23 Un conjunto que también es un árbol
**(3)** Un conjunto es una lista sin repetidos, armada con `agregado` desde `conjunto-vacio`, como en
la sección 3.8. Un árbol es el vacío o una lista de tres elementos cuyos dos últimos son árboles, como
dice `arbol?`. Como los dos son listas, un mismo dato puede ser las dos cosas a la vez. Con las
definiciones de abajo, predecir el valor de cada fila. Después, escribir con `agregado` un conjunto
no vacío que también sea un árbol, con valores de nodo enteros positivos y la menor suma posible, y
escribir el árbol que resulta.

<small>Fuentes: CS3-fa00-f-P3a, CS3-fa00-f-P3b.</small>
:::

[Solución del ejercicio 4-2-23](./soluciones-4-2.md#ejercicio-4-2-23)

::: ejercicio 4-2-24 Recorrido por niveles
**(3)** El **recorrido por niveles** visita la raíz, después los nodos del nivel 2 de izquierda a
derecha, después los del nivel 3, y así hasta el último. Para el árbol del dibujo es
`(k m n q r s v w x)`.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  k [label="k"]
  m [label="m"]
  n [label="n"]
  q [label="q"]
  r [label="r"]
  s [label="s"]
  v [label="v"]
  w [label="w"]
  x [label="x"]
  i1 [style=invis]
  i2 [style=invis]
  k -> m
  k -> n
  m -> q
  m -> r
  n -> i1 [style=invis]
  n -> s
  q -> v
  q -> i2 [style=invis]
  s -> w
  s -> x
}
```

Este recorrido no sigue la forma recursiva del árbol: después del `m` viene el `n`, que está en el
otro subárbol. Pero se puede escribir con una lista de **árboles pendientes**: se toma el primero,
se anota su raíz, y sus dos subárboles se agregan **al final** de la lista, detrás de los que ya
esperaban. Escribir `por-niveles` con un auxiliar que reciba la lista de árboles pendientes.

<small>Fuente: FRSF-guia2-ej35.</small>
:::

[Solución del ejercicio 4-2-24](./soluciones-4-2.md#ejercicio-4-2-24)

::: ejercicio 4-2-25 Códigos de Huffman
**(3)** Un código de Huffman comprime un mensaje dando a los símbolos frecuentes códigos cortos y a
los raros, códigos largos. Se arma con un árbol binario: una **hoja** guarda un símbolo y su peso (su
frecuencia), y un **nodo** guarda la lista de los símbolos de sus hojas y la suma de sus pesos. El
código de un símbolo es el camino desde la raíz hasta su hoja, con un 0 por cada paso a la izquierda
y un 1 por cada paso a la derecha. En este árbol, el código de `p` es `(0)` y el de `t`,
`(1 1 0 1)`:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=11]
  ordering=out
  n45 [label="45"]
  hp [label="p 20", shape=box, width=0.6]
  n25 [label="25"]
  hs [label="s 12", shape=box, width=0.6]
  n13 [label="13"]
  n6 [label="6"]
  hr [label="r 7", shape=box, width=0.6]
  hq [label="q 2", shape=box, width=0.6]
  ht [label="t 4", shape=box, width=0.6]
  n45 -> hp [label="0"]
  n45 -> n25 [label="1"]
  n25 -> hs [label="0"]
  n25 -> n13 [label="1"]
  n13 -> n6 [label="0"]
  n13 -> hr [label="1"]
  n6 -> hq [label="0"]
  n6 -> ht [label="1"]
}
```

Los registros `(hoja-huffman simbolo peso)` y `(nodo-huffman simbolos peso izq der)` ya están
escritos, con `crea-hoja-huffman`, `crea-nodo-huffman` (que calcula los símbolos y el peso del nodo),
sus selectores, `hoja-huffman?`, y `simbolos-de` y `peso-de`, que sirven para los dos.

- **A.** Escribir `decodificado`, la lista de símbolos que codifica una lista de bits. Se baja desde
  la raíz siguiendo los bits; al llegar a una hoja se anota su símbolo y se vuelve a la raíz. Los bits
  del final que no llegan a una hoja se descartan.
- **B.** Escribir `codigo-de`, la lista de bits de un símbolo, o `#f` si el símbolo no está en el
  árbol.
- **C.** Escribir `codificado`, los bits de un mensaje: una lista de símbolos que están todos en el
  árbol.
- **D.** Escribir `insertado-en-orden`, como el de la sección 3.6, pero para una lista de árboles
  ordenada por peso, de menor a mayor. Un árbol nuevo va delante de los que pesan lo mismo.
- **E.** Escribir `hojas-ordenadas`, que recibe una lista de frecuencias, pares `(simbolo . peso)`,
  y devuelve sus hojas ordenadas por peso, con `insertado-en-orden`.
- **F.** Escribir `arbol-de-huffman`, el árbol de una lista de frecuencias. Se empieza con las hojas
  ordenadas; mientras quede más de un árbol, se juntan los dos de menor peso en un nodo, con el más
  liviano a la izquierda, y el nodo se inserta en su lugar. El árbol del dibujo es el de
  `((p . 20) (q . 2) (r . 7) (s . 12) (t . 4))`.
- **G.** Escribir `tabla-de-codigos`, la lista de pares `(simbolo . bits)` de todas las hojas, de
  izquierda a derecha.

<small>Fuentes: L99-P50, 61A-H5.X1, SICP-ej-huffman.</small>
:::

[Solución del ejercicio 4-2-25](./soluciones-4-2.md#ejercicio-4-2-25)
