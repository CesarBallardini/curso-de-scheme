# Práctica de la sección 4.4

Ejercicios de la sección «[4.4 Árboles n-arios](./seccion-4-4.md)» del [capítulo 4](./index.md). El
marcado con ★, «Longitud de camino interna», está en el texto de la sección. Los de esta página están
ordenados por dificultad, y son más de los que caben en la semana: el recorrido sugerido es
**4-4-03**, **4-4-06** y **4-4-09**, unos treinta y cinco minutos en total. El resto es práctica
optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-4-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un árbol n-ario es la lista `(valor hijo …)`, con la hoja
escrita `(a)`, y se usa a través de la barrera de la sección: `crea-nodo`, `nodo-valor`, `nodo-hijos`
y `nodo-hoja?`, que los ejercicios dan ya escritos. Un bosque es una lista de árboles, y se recorre
con `null?`, `car` y `cdr`. Verificar repite algunas pruebas con el nodo escrito como
`(valor (hijo …))`. Los ejercicios de directorios, genealogías y otros dominios usan los registros
que el enunciado da.

## Dificultad (1)

::: ejercicio 4-4-02 ¿Es un árbol n-ario?
**(1)** Un **valor simple** es un dato que no es un par ni la lista vacía: un símbolo, un número, una
cadena, un booleano. El ejercicio da escrita `valor-simple?`. Los predicados reciben un dato
cualquiera, no un árbol armado con la barrera, así que pueden usar `pair?`, `car` y `cdr`, como
`arbol?` en el ejemplo 4-2-dos-arboles-vacios.

- **A.** Escribir `arbol-nario?` y `bosque?`, que se llaman entre sí. Un árbol, en la notación del
  curso, es un par cuyo `car` es un valor simple y cuyo `cdr` es un bosque; un bosque es la lista
  vacía o un par cuyo `car` es un árbol y cuyo `cdr` es un bosque. Así, `(a (f (g)) (c) (b (d) (e)))`
  es un árbol, y `((a) (b))`, que es un bosque, no lo es.
- **B.** L-99 abrevia: una hoja es el valor solo, y un nodo con hijos es una lista con el valor y
  uno o más hijos. El árbol de la sección se escribe `(a (f g) c (b d e))`, y `(a)` no es un árbol en
  esta notación. Escribir `arbol-l99?` y `bosque-l99?` para ella.

<small>Fuentes: L99-P70B.</small>
:::

::: predecir 4-4-02 ¿Es un árbol n-ario?
Clasificar cada dato según en qué notación es un árbol. La última fila describe un dato: si no puede
existir, la respuesta es `imposible`.
:::

[Solución del ejercicio 4-4-02](./soluciones-4-4.md#ejercicio-4-4-02)

::: ejercicio 4-4-03 Nodos de abajo hacia arriba
**(1)** Escribir `posorden-nario`, la lista de los valores de un árbol n-ario de abajo hacia arriba:
cada nodo aparece después de todos sus descendientes, y los hijos se recorren de izquierda a
derecha. Escribir también `posorden-bosque`, que hace lo mismo con todos los árboles de un bosque,
uno tras otro. Las dos se llaman entre sí y juntan las listas con `append`. Para el árbol de la
sección, `(a (f (g)) (c) (b (d) (e)))`, el resultado es `(g f c d e b a)`.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: L99-P72.</small>
:::

[Solución del ejercicio 4-4-03](./soluciones-4-4.md#ejercicio-4-4-03)

::: predecir 4-4-04 Los otros dos modelos de directorios
**(1)** El ejemplo 4-4-directorios escribe una carpeta con el tercer modelo de HtDP: nombre,
subcarpetas y archivos con su tamaño. Los dos modelos anteriores guardan menos:

- en el **modelo 1**, una carpeta es una lista cuyos elementos son archivos y carpetas, y un archivo
  es su nombre, una cadena; las carpetas no tienen nombre;
- en el **modelo 2**, una carpeta es el registro `(carpeta-v2 nombre contenido)`, y su contenido es
  una sola lista con archivos (cadenas) y carpetas mezclados.

Escribir el árbol `curso` del [dibujo de la sección](./seccion-4-4.md#un-arbol-de-directorios) en
cada modelo, y después decidir qué preguntas se pueden responder con cada uno.

<small>Fuentes: HtDP2e-ej-330, HtDP2e-ej-332.</small>
:::

::: ejercicio 4-4-04 Los otros dos modelos de directorios
Con las definiciones de datos de arriba, que el código repite:

- **A.** Escribir `cantidad-archivos-v1`, cuántos archivos hay en una carpeta del modelo 1 y en todas
  las que cuelgan de ella. Una carpeta del modelo 1 es la lista vacía, un archivo seguido de una
  carpeta, o una carpeta seguida de una carpeta: tres casos.
- **B.** Escribir `cantidad-archivos-v2`, lo mismo para una carpeta del modelo 2, con
  `cantidad-archivos-contenido` para una lista de contenido. El contenido mezcla dos clases de datos:
  hace falta preguntar de cuál es cada elemento.

En el árbol `curso`, las dos cuentas dan 6, como `cantidad-archivos` en el ejemplo. Verificar repite
algunas pruebas de B con la carpeta escrita como `(carpeta-v2 contenido nombre)`.

<small>Fuentes: HtDP2e-ej-331, HtDP2e-ej-333.</small>
:::

[Solución del ejercicio 4-4-04](./soluciones-4-4.md#ejercicio-4-4-04)

## Dificultad (2)

::: ejercicio 4-4-05 La mayor cantidad de hijos
**(2)** Escribir, cada una con su función para el bosque (`mayor-ramificacion-bosque`,
`total-de-hijos-bosque`, `mayor-etiqueta-bosque`):

- **A.** `mayor-ramificacion`, la mayor cantidad de hijos de un nodo del árbol; una hoja tiene 0
  hijos. En `numeros`, `(5 (3 (1) (4) (2)) (8) (6 (7)))`, es 3: el 5 y el 3 tienen tres hijos cada
  uno.
- **B.** `total-de-hijos`, la suma de las cantidades de hijos de todos los nodos. En `numeros` es 7.
- **C.** `mayor-etiqueta`, el mayor valor de un árbol de números; `mayor-etiqueta-bosque` recibe un
  bosque **no vacío**. En `numeros` es 8.
- **D.** Un **arbusto** es un número, una hoja con su tamaño, o una lista de arbustos, una horquilla
  de la que salen sus ramas: `(4 (1 2 3 5) 6)` es una horquilla con tres ramas, y la del medio es
  otra horquilla, con cuatro. Escribir `mayor-ramificacion-arbusto`, la mayor cantidad de ramas que
  salen de una horquilla (4 en ese arbusto), con `mayor-ramificacion-ramas` para una lista de
  arbustos.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: 61A-MT2-1.P3, CS3-sp94-f-P6, CS2500-F17-Ex2-3, UA06-C6-E1b/E2.</small>
:::

[Solución del ejercicio 4-4-05](./soluciones-4-4.md#ejercicio-4-4-05)

::: ejercicio 4-4-06 Preorden y apariciones
**(2)** Cada pregunta se responde con dos funciones que se llaman entre sí, una para el árbol y otra
para el bosque.

- **A.** `preorden-nario` y `preorden-bosque`: la lista de los valores en **preorden**, cada nodo
  antes que sus hijos, y los hijos de izquierda a derecha. Para el árbol de la sección,
  `(a f g c b d e)`.
- **B.** En un árbol de símbolos, `cadena-en-preorden` y `cadena-en-preorden-bosque`: la cadena que
  resulta de pegar los nombres de los símbolos en preorden; y `simbolo-en-preorden`, el símbolo de
  esa cadena. Para el árbol de la sección, `"afgcbde"` y `afgcbde`. Sirven `symbol->string`,
  `string-append` y `string->symbol`.
- **C.** `apariciones` y `apariciones-bosque`: cuántas veces aparece `x` como valor de un nodo,
  comparando con `equal?`.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: UA-P08-E2.</small>
:::

[Solución del ejercicio 4-4-06](./soluciones-4-4.md#ejercicio-4-4-06)

::: ejercicio 4-4-07 Etiquetas que cumplen
**(2)** En un árbol n-ario de enteros, la condición que se pregunta es `even?`: si el valor es par.
Escribir, cada una con su función para el bosque:

- **A.** `etiquetas-pares`, la lista de los valores pares del árbol, en preorden: cada nodo antes que
  sus hijos, de izquierda a derecha.
- **B.** `hojas-pares`, la lista de los valores pares de las hojas, de izquierda a derecha.
- **C.** `todas-las-hojas-pares?`, si todas las hojas tienen valor par, sin usar B.
- **D.** `impares-tachadas`, el árbol de la misma forma, con cada valor impar reemplazado por `#f`.

Con el árbol del dibujo, `(6 (3 (8) (5)) (4 (7) (2 (1) (10))) (9))`, A da `(6 8 4 2 10)`, B da
`(8 10)` y C da `#f`.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n6 [label="6"]
  n3 [label="3"]
  n4 [label="4"]
  n9 [label="9"]
  n8 [label="8"]
  n5 [label="5"]
  n7 [label="7"]
  n2 [label="2"]
  n1 [label="1"]
  n10 [label="10"]
  n6 -> n3
  n6 -> n4
  n6 -> n9
  n3 -> n8
  n3 -> n5
  n4 -> n7
  n4 -> n2
  n2 -> n1
  n2 -> n10
}
```

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: 61A-MT2-3.P3, UA-P08-E3, PY-sp22-lab14.filter-odd.</small>
:::

[Solución del ejercicio 4-4-07](./soluciones-4-4.md#ejercicio-4-4-07)

::: ejercicio 4-4-08 Caminos y niveles
**(2)** Cada pregunta, con dos funciones que se llaman entre sí:

- **A.** `camino-a-hoja?` responde si una lista de valores es un camino de la raíz de un árbol a una
  de sus hojas: empieza en la raíz, cada valor es el de un hijo del anterior, y el último es una hoja.
  `camino-a-hoja-bosque?` responde si la lista es un camino desde la raíz de alguno de los árboles de
  un bosque hasta una hoja. En el árbol de la sección, `(a b d)` y `(a c)` lo son, y `(a b)`, que
  termina antes de una hoja, no.
- **B.** La raíz está en el nivel 1, sus hijos en el 2 y sus nietos en el 3. `etiquetas-del-nivel-nario`
  devuelve la lista de los valores de los nodos del nivel `n`, de izquierda a derecha, y
  `etiquetas-del-nivel-bosque`, lo mismo en un bosque cuyas raíces están en el nivel 1. Si el árbol
  no llega a ese nivel, la lista es vacía. En el árbol de la sección, el nivel 3 es `(g d e)`. Es la
  versión n-aria de `etiquetas-del-nivel` del ejercicio 4-2-02.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: UA-P08-E5.</small>
:::

[Solución del ejercicio 4-4-08](./soluciones-4-4.md#ejercicio-4-4-08)

::: ejercicio 4-4-09 Las sumas de los caminos
**(2)** En un árbol n-ario de números, la **suma de un camino** es la suma de los valores del camino
que baja de la raíz a una hoja. Escribir:

- **A.** `incrementadas`, la lista de números `l` con `v` sumado a cada uno:
  `(incrementadas 5 '(4 7 -1))` es `(9 12 4)`.
- **B.** `sumas-de-caminos`, la lista de las sumas de los caminos, una por hoja, de izquierda a
  derecha, con `sumas-de-caminos-bosque`. En `numeros`, `(5 (3 (1) (4) (2)) (8) (6 (7)))`, es
  `(9 12 10 13 18)`.
- **C.** `mayor-suma-de-camino` y `menor-suma-de-camino`, la mayor y la menor de esas sumas (18 y 9 en
  `numeros`), sin armar la lista de B, cada una con su función para un bosque **no vacío**. Los
  valores pueden ser negativos.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: 61A-MT2-2.P4, CS3-sp94-mt2-P4, PY-mb-proj.tree-sums.</small>
:::

[Solución del ejercicio 4-4-09](./soluciones-4-4.md#ejercicio-4-4-09)

::: ejercicio 4-4-10 El espejo de un árbol n-ario
**(2)** El **espejo** de un árbol n-ario es el mismo árbol con los hijos de cada nodo en el orden
inverso, en todos los niveles, como si se lo mirara en un espejo puesto al costado:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="el árbol de la sección"
  labelloc=b
  na [label="a"]
  nf [label="f"]
  nc [label="c"]
  nb [label="b"]
  ng [label="g"]
  nd [label="d"]
  ne [label="e"]
  na -> nf
  na -> nc
  na -> nb
  nf -> ng
  nb -> nd
  nb -> ne
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="su espejo"
  labelloc=b
  na [label="a"]
  nb [label="b"]
  nc [label="c"]
  nf [label="f"]
  ne [label="e"]
  nd [label="d"]
  ng [label="g"]
  na -> nb
  na -> nc
  na -> nf
  nb -> ne
  nb -> nd
  nf -> ng
}
```

Escribir `espejo-nario`, que devuelve el espejo de un árbol, y `espejo-bosque`, que devuelve un bosque
con sus árboles en el orden inverso y cada uno reflejado. El resultado se arma con `crea-nodo`. Para
el árbol de la sección, `(a (f (g)) (c) (b (d) (e)))`, el espejo es `(a (b (e) (d)) (c) (f (g)))`.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: UA06-C6-E4.</small>
:::

[Solución del ejercicio 4-4-10](./soluciones-4-4.md#ejercicio-4-4-10)

::: ejercicio 4-4-11 El árbol del mundo
**(2)** En el **árbol del mundo**, la raíz es `"Mundo"`, sus hijos son países, los hijos de cada país
son provincias, y los de cada provincia, ciudades, que son las hojas. Todos los valores son cadenas.
El ejercicio da escritos el árbol `mundo`, `camino-hasta` del ejemplo 4-4-caminos y
`empieza-con-san?`, que dice si la primera palabra de un nombre es «San». Escribir:

- **A.** `ciudades`, los nombres de las ciudades de un árbol, de izquierda a derecha, con
  `ciudades-bosque` para un bosque;
- **B.** `pais-de`, el nombre del país en el que está un lugar, que es el nodo del nivel 2 en el
  camino hasta él, o `#f` si el lugar no está en el árbol o es el mundo mismo;
- **C.** `en-mayusculas`, una cadena con sus letras en mayúsculas (con `string->list`, `char-upcase` y
  `list->string`), y `arbol-en-mayusculas`, un árbol nuevo con todos los nombres en mayúsculas, con
  `bosque-en-mayusculas`;
- **D.** `ciudades-san`, las ciudades cuya primera palabra es «San», ya está escrita con su función
  para el bosque, pero cada operación sobre un nodo o un bosque quedó como `...`. Completar cada hueco
  con la que corresponde.

En `mundo`, `(ciudades-san mundo)` es `("San Juan" "San Francisco" "San Antonio" "San José de Mayo")`.
Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: 61A-N5a, 61A-F1.P3.</small>
:::

[Solución del ejercicio 4-4-11](./soluciones-4-4.md#ejercicio-4-4-11)

::: predecir 4-4-12 ¿Qué árbol devuelve?
**(2)** Dos funciones sobre árboles n-arios de números tienen nombres provisorios, `misterio` y
`enigma`. Leer su código y predecir el árbol que devuelve cada llamada, escrito como lo escribe el
intérprete, `(valor hijo …)`. Conviene dibujar el árbol que se recibe y, al lado, el que se devuelve.
Al final, elegir para cada una un nombre que diga qué devuelve.

<small>Fuentes: 61A-F1.P4, 61A-F3.P5, HtDP1e-ext-15.</small>
:::

[Solución del ejercicio 4-4-12](./soluciones-4-4.md#ejercicio-4-4-12)

::: ejercicio 4-4-13 De n-ario a binario
**(2)** Escribir `binario-equivalente`, que recibe un árbol n-ario y devuelve el árbol binario de la
sección 4.2 con los mismos valores y la misma forma, si ningún nodo tiene más de dos hijos, y `#f` si
alguno tiene más. Un hijo único va a la **izquierda**, con el derecho vacío. Se usan las dos barreras,
que están escritas: la n-aria para leer el árbol (`crea-nodo`, `nodo-valor`, `nodo-hijos`) y la
binaria para armar el resultado (`arbol-vacio`, `crea-arbol`, `crea-hoja`). Por ejemplo,
`(1 (2 (3)) (4))` da `(1 (2 (3 () ()) ()) (4 () ()))`, y el árbol de L-99 da `#f`, porque su raíz
tiene tres hijos.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`, y otras con `nil` como
árbol binario vacío.

<small>Fuentes: 61A-F3.P14.</small>
:::

[Solución del ejercicio 4-4-13](./soluciones-4-4.md#ejercicio-4-4-13)

::: ejercicio 4-4-14 Al estilo Prolog
**(2)** En Prolog, un árbol n-ario se escribe `t(X,F)`: `X` es la raíz y `F`, la lista de sus hijos,
entre corchetes y separados por comas. El árbol `(a (b) (c))` se escribe `t(a,[t(b,[]),t(c,[])])`, y
una hoja, `t(c,[])`. Ese texto se guarda como una lista de **fichas**: el símbolo `t`, cada valor (un
símbolo o un número) y las cadenas `"("`, `","`, `"["`, `"]"` y `")"`.

- **A.** Escribir `fichas-prolog`, la lista de fichas de un árbol, y `fichas-prolog-bosque`, la de
  los árboles de un bosque, separados por `","`: sin ninguna coma si el bosque tiene un solo árbol.
  Para `(a (b) (c))`, el resultado es
  `(t "(" a "," "[" t "(" b "," "[" "]" ")" "," t "(" c "," "[" "]" ")" "]" ")")`.
- **B.** La vuelta, para una lista de fichas bien formada. `arbol-y-resto` recibe una lista de fichas
  que empieza con las de un árbol, y devuelve un par: el árbol, y las fichas que siguen.
  `bosque-y-resto` recibe las fichas que siguen a un `"["` y devuelve el par del bosque y las fichas
  que siguen al `"]"` que lo cierra. `arbol-de-fichas` devuelve el árbol de una lista de fichas. Por
  ejemplo, `(arbol-y-resto '(t "(" z "," "[" "]" ")" "]" ")"))` es `((z) "]" ")")`, el par de la hoja
  `(z)` y la lista `("]" ")")`.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: L99-P73.</small>
:::

[Solución del ejercicio 4-4-14](./soluciones-4-4.md#ejercicio-4-4-14)

::: ejercicio 4-4-15 Directorios: más consultas
**(2)** Con los registros `archivo` y `carpeta` y el árbol `curso` del ejemplo 4-4-directorios, que
el código repite:

- **A.** Escribir `bytes-de-archivos`, la suma de los bytes de una lista de archivos, y
  `bytes-totales`, la de todos los archivos de una carpeta y de las que cuelgan de ella, con
  `bytes-totales-lista` para una lista de carpetas. En `curso`, 2320.
- **B.** Guardar una carpeta también ocupa lugar. Escribir `espacio-ocupado`, con
  `espacio-ocupado-lista`: lo mismo que A, más 1 byte por cada carpeta. En `curso`, que tiene cinco
  carpetas, 2325.
- **C.** Escribir `aparece-archivo?`, que dice si en una carpeta, o en alguna de las que cuelgan de
  ella, hay un archivo con un nombre dado, con `hay-archivo-llamado?` para una lista de archivos y
  `aparece-archivo-lista?` para una lista de carpetas. El nombre de una carpeta no cuenta:
  `(aparece-archivo? "figuras" curso)` es `#f`.
- **D.** Un **directorio** es una carpeta con dos datos más: su tamaño propio en bytes, lo que ocupa
  él mismo sin su contenido, y si otros usuarios lo pueden leer. Escribir el constructor
  `crea-directorio`, que recibe nombre, bytes, legibilidad, subdirectorios y archivos, los cinco
  selectores y el predicado `directorio?`. Después, `bytes-visibles`, con `bytes-visibles-lista`: los
  bytes que ve otro usuario. Un directorio que no es legible no muestra nada, ni siquiera lo que
  cuelga de él; uno legible muestra su tamaño propio, el de sus archivos y lo que se ve de cada
  subdirectorio.

Verificar repite algunas pruebas de A, B y C con la carpeta escrita como
`(carpeta nombre archivos subcarpetas)`.

<small>Fuentes: HtDP2e-ej-341, HtDP2e-ej-339, HtDP2e-ej-334.</small>
:::

[Solución del ejercicio 4-4-15](./soluciones-4-4.md#ejercicio-4-4-15)

::: ejercicio 4-4-16 Directorios: caminos
**(2)** Un **camino** a un archivo es la lista de los nombres de las carpetas por las que se baja
desde la raíz, terminada en el nombre del archivo: en `curso`, el de `arbol.scm` es
`("curso" "codigo" "arbol.scm")`. Los archivos de una carpeta se miran antes que los de sus
subcarpetas, y las subcarpetas, de izquierda a derecha. Con los registros y el árbol `curso` del
ejemplo 4-4-directorios, y con `hay-archivo-llamado?` (del ejercicio 4-4-15), `con-raiz-adelante` (del
ejemplo 4-4-caminos) y `ultimo` (del ejercicio 3-2-10), que el código da escritos:

- **A.** Escribir `camino-a-archivo`, el camino hasta el primer archivo con un nombre dado, o `#f` si
  no hay ninguno, con `camino-a-archivo-lista` para una lista de carpetas. En `curso`, el primer
  `notas.txt` es el de la raíz.
- **B.** Escribir `caminos-a-archivos`, la lista de los caminos a todos los archivos, en ese orden,
  con `caminos-a-archivos-lista` para una lista de carpetas y `caminos-de-archivos` para la lista de
  archivos de una carpeta: desde su carpeta, el camino de un archivo es solo su nombre,
  `("cap1.md")`.
- **C.** Un nombre puede aparecer más de una vez. Escribir `todos-los-caminos-a`, los caminos a
  todos los archivos con un nombre dado, **componiendo** B con `caminos-que-terminan-en`, que deja de
  una lista de caminos los que terminan en ese nombre.

Verificar repite algunas pruebas con la carpeta escrita como `(carpeta nombre archivos subcarpetas)`.

<small>Fuentes: HtDP2e-ej-342, HtDP2e-ej-343, HtDP2e-ej-344.</small>
:::

[Solución del ejercicio 4-4-16](./soluciones-4-4.md#ejercicio-4-4-16)

::: ejercicio 4-4-17 Una línea de ensamblado
**(2)** Una **línea de ensamblado** es un árbol de estaciones. Cada estación es un registro
`(estacion nombre horas ramas)`, con `crea-estacion`, `estacion-nombre`, `estacion-horas`,
`estacion-ramas` y `estacion?`, que están escritas. Sus **ramas** son las estaciones cuyos productos
recibe y une; una estación sin ramas es un **puesto**, que fabrica una pieza desde cero. La raíz
entrega el producto terminado. La línea `bicicleta` del ejercicio es esta, con las horas de cada
estación:

```dot
digraph {
  node [shape=box, fontsize=11]
  ordering=out
  armado [label="armado\n2 h"]
  cuadro [label="cuadro\n3 h"]
  ruedas [label="ruedas\n1 h"]
  manubrio [label="manubrio\n1 h"]
  canos [label="caños\n4 h"]
  horquilla [label="horquilla\n2 h"]
  llantas [label="llantas\n3 h"]
  rayos [label="rayos\n5 h"]
  cubiertas [label="cubiertas\n1 h"]
  armado -> cuadro
  armado -> ruedas
  armado -> manubrio
  cuadro -> canos
  cuadro -> horquilla
  ruedas -> llantas
  ruedas -> rayos
  ruedas -> cubiertas
}
```

Escribir, cada una con su función para una lista de estaciones, con el sufijo `-ramas`:

- **A.** `horas-en-serie`, las horas que tarda la línea si una sola persona hace todas las estaciones,
  una después de otra (en `bicicleta`, 22);
- **B.** `cantidad-estaciones`, cuántas estaciones tiene la línea (en `bicicleta`, 9);
- **C.** `horas-en-paralelo`, las horas que tarda si todas las ramas trabajan a la vez: cada estación
  empieza cuando terminó la más lenta de sus ramas (en `bicicleta`, 9).

Verificar repite algunas pruebas con los campos de la estación guardados en otro orden.

<small>Fuentes: FT98-PS2-C13, FT98-PS2-C15, FT98-PS2-C16, FT98-PS2-C17.</small>
:::

[Solución del ejercicio 4-4-17](./soluciones-4-4.md#ejercicio-4-4-17)

::: ejercicio 4-4-18 Una guía telefónica por teclado (1)
**(2)** Una guía telefónica automática se consulta tecleando el nombre de la persona: cada letra es
una tecla del 2 al 9, como en el teclado de un teléfono (`a`, `b` y `c` en la 2, `d`, `e` y `f` en
la 3, y así hasta `w`, `x`, `y` y `z` en la 9). La guía es un árbol en el que cada nodo tiene
**ocho** hijos, uno por tecla, en orden: el primero es el de la tecla 2, y `guia-hijo` lo elige con
`list-ref`. Cada tecla apretada baja un nivel, y un nodo guarda la lista de los abonados cuyo nombre
se teclea exactamente así. Una guía también puede ser **vacía**, `guia-vacia`: así se escriben los
hijos de las teclas que no llevan a nadie.

El ejercicio da escritos tres registros, `abonado` (nombre y teléfono), `etiquetado` (un valor con la
lista de teclas, sus **etiquetas**, que llevan hasta él) y `guia` (sus valores y sus ocho hijos), con
`tecla-de`, `teclas-de-nombre` y la guía de ocho abonados de este dibujo, escrita a mano con
`crea-guia-por-teclas`. Ada y Bea se teclean igual, 2-3-2; Lu, 5-8, queda en el camino de Luz, 5-8-9.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.3, fontsize=11, label=""]
  edge [fontsize=10]
  ordering=out
  r
  n2
  n23
  n232 [shape=box, fixedsize=false, label="Ada, Bea"]
  n26
  n262 [shape=box, fixedsize=false, label="Ana"]
  n3
  n36
  n362 [shape=box, fixedsize=false, label="Ema"]
  n38
  n382 [shape=box, fixedsize=false, label="Eva"]
  n5
  n58 [shape=box, fixedsize=false, label="Lu"]
  n589 [shape=box, fixedsize=false, label="Luz"]
  n8
  n83
  n836 [shape=box, fixedsize=false, label="Teo"]
  r -> n2 [label="2"]
  r -> n3 [label="3"]
  r -> n5 [label="5"]
  r -> n8 [label="8"]
  n2 -> n23 [label="3"]
  n2 -> n26 [label="6"]
  n23 -> n232 [label="2"]
  n26 -> n262 [label="2"]
  n3 -> n36 [label="6"]
  n3 -> n38 [label="8"]
  n36 -> n362 [label="2"]
  n38 -> n382 [label="2"]
  n5 -> n58 [label="8"]
  n58 -> n589 [label="9"]
  n8 -> n83 [label="3"]
  n83 -> n836 [label="6"]
}
```

El dibujo muestra solo los hijos que no están vacíos. Escribir, usando solo los selectores:

- **A.** `etiquetas-vacias?`, si la lista de etiquetas de un valor etiquetado está vacía;
- **B.** `primera-etiqueta`, la primera de sus etiquetas;
- **C.** `sin-primera-etiqueta`, el valor etiquetado con una etiqueta menos: un registro nuevo, con el
  mismo valor;
- **D.** `abonado-etiquetado`, el valor etiquetado de un abonado, con las teclas de su nombre;
- **E.** `valores-de-teclas`, la consulta: los valores del nodo al que llevan las teclas apretadas, o
  `()` si no hay tal nodo. `(valores-de-teclas '(2 3 2) guia-de-ejemplo)` da Ada y Bea.

Verificar repite algunas pruebas con los registros `etiquetado` y `guia` escritos de otra manera.

<small>Fuentes: CA-ej-trie-telefonico, CA-8.23, CA-8.24, CA-8.25, CA-8.26,
CA-ej-trie-consulta-con-menu.</small>
:::

[Solución del ejercicio 4-4-18](./soluciones-4-4.md#ejercicio-4-4-18)

::: ejercicio 4-4-19 Una guía telefónica por teclado (2)
**(2)** Con la guía del ejercicio 4-4-18, los mismos registros y los mismos ocho abonados, escribir:

- **A.** `cantidad-en-guia`, cuántos valores guarda una guía, sumando los de todos sus nodos, con
  `cantidad-en-guia-lista` para una lista de guías;
- **B.** `valores-de-guia`, la lista de todos sus valores: primero los de la raíz, después los del
  hijo de la tecla 2, los del de la 3, y así hasta la 9; con `valores-de-guia-lista` para una lista de
  guías.

Con ellas, la consulta podría responder en cuanto quede un solo abonado posible: en la guía de
ejemplo, la tecla 8 ya alcanza para Teo, porque `(cantidad-en-guia (guia-hijo guia-de-ejemplo 8))`
es 1. Verificar repite algunas pruebas con el registro `guia` escrito de otra manera.

<small>Fuentes: CA-8.18, CA-8.19.</small>
:::

[Solución del ejercicio 4-4-19](./soluciones-4-4.md#ejercicio-4-4-19)

::: ejercicio 4-4-20 Palabras binarias
**(2)** Un árbol n-ario cuyos valores son bits, 0 y 1, representa un **lenguaje**: un conjunto de
palabras sobre el alfabeto `{0, 1}`. Cada palabra del lenguaje es una **rama** del árbol, la lista de
los bits de un camino que va de la raíz hasta una hoja. El árbol `lenguaje`, que el ejercicio da
escrito, tiene cuatro palabras: 100, 1011, 10101 y 110.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  r [label="1"]
  a [label="0"]
  b [label="1"]
  c [label="1"]
  d [label="0"]
  e [label="0"]
  f [label="1"]
  g [label="0"]
  h [label="1"]
  r -> a
  r -> b
  a -> c
  a -> d
  c -> f
  c -> e
  e -> h
  b -> g
}
```

- **A.** Escribir `palabra-del-lenguaje?`, si una palabra, una lista no vacía de bits, es una rama del
  árbol, con `palabra-del-bosque?`, si es una rama de alguno de los árboles de un bosque.
  `(palabra-del-lenguaje? '(1 0 1 1) lenguaje)` es `#t`, y `(palabra-del-lenguaje? '(1 0 1) lenguaje)`
  es `#f`: ese camino termina en un nodo que no es una hoja.
- **B.** Escribir `arbol-de-bits?`, si todos los valores de un árbol son 0 o 1 y ningún nodo tiene
  dos hijos con el mismo bit, con `bosque-de-bits?` para un bosque.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: FRSF-guia2-ej37.</small>
:::

[Solución del ejercicio 4-4-20](./soluciones-4-4.md#ejercicio-4-4-20)

::: ejercicio 4-4-21 Recorridos con bifurcaciones
**(2)** Una tortuga lleva un lápiz y sigue un **recorrido**, una lista de **pasos**. Un paso es una de
tres variantes, cada una con su constructor, su selector y su predicado, que están escritos:
`(avance distancia)` la mueve hacia adelante y dibuja; `(giro grados)` la hace girar sin moverse,
hacia la izquierda si los grados son positivos; y `(bifurcacion recorrido)` hace nacer una tortuga
hija, que sale del mismo lugar con el mismo rumbo, hace ese recorrido por su cuenta y deja a la madre
donde estaba, para que siga con el resto. El recorrido `y-griega` dibuja una Y: avanza 50, una hija
gira 30 grados a la izquierda y avanza 50, y la madre gira 30 a la derecha y avanza 50. Escribir:

- **A.** `largo-de-paso` y `largo-de-recorrido`, la suma de las distancias que dibujan todas las
  tortugas (en `y-griega`, 150);
- **B.** `paso-agrandado` y `recorrido-agrandado`, que reciben un número `k` y devuelven el mismo
  dibujo `k` veces más grande: un recorrido nuevo, con las distancias multiplicadas por `k` y los
  ángulos iguales;
- **C.** `irradiado`, que recibe `n`, unos grados y un recorrido, y devuelve el recorrido de `n`
  tortugas hijas que hacen ese recorrido, cada una seguida de un giro de esos grados, para que la
  próxima salga en otra dirección;
- **D.** `segmentos-de-recorrido`, que recibe un recorrido cuyos giros son múltiplos de 90, el punto
  de partida y el rumbo inicial en grados (0 mira a la derecha y 90 hacia arriba), y devuelve la
  lista de los segmentos que se dibujan, con los registros `punto` y `segmento` de la sección 4.1, en
  el orden en que se dibujan: los de una hija antes que los de la madre que sigue. `punto-avanzado`,
  que da el punto al que se llega avanzando una distancia con un rumbo múltiplo de 90, está escrita.

En la T del ejercicio, `(segmentos-de-recorrido te (crea-punto 0 0) 90)` da el tronco de `(0, 0)` a
`(0, 4)`, el brazo de la hija hasta `(-2, 4)` y el de la madre hasta `(2, 4)`. Verificar repite
algunas pruebas con los pasos escritos como pares, `(avance . 4)`.

<small>Fuentes: C211-24-lab11.</small>
:::

[Solución del ejercicio 4-4-21](./soluciones-4-4.md#ejercicio-4-4-21)

::: ejercicio 4-4-22 Documentos anidados
**(2)** Una **página** tiene un encabezado y un cuerpo, y el cuerpo es una lista cuyos elementos son
palabras (cadenas) o páginas anidadas, en cualquier orden. Con el registro `pagina` que el código da
escrito:

- **A.** Escribir `cantidad-de-palabras`, cuántas palabras hay en el cuerpo de una página y en los de
  todas las anidadas, con `cantidad-de-palabras-cuerpo` para un cuerpo. Los encabezados no son
  palabras del cuerpo.
- **B.** Escribir `encabezados`, la lista de los encabezados de la página y de todas las anidadas,
  cada página antes que las que tiene adentro, en el orden del cuerpo, con `encabezados-cuerpo`.

Una **enumeración**, como las listas con viñetas o numeradas de una página web, es un registro
`(punteada items)` o `(numerada items)`. Un ítem es `(item palabras)`, y cada palabra es una cadena o
una enumeración anidada. Los constructores, los selectores y los predicados están escritos.

- **C.** Escribir `depurada`, la enumeración sin ninguna aparición de una palabra prohibida, a
  cualquier profundidad, con la misma forma en todo lo demás: una enumeración punteada sigue
  punteada, y un ítem que se queda sin palabras sigue en su lugar, vacío. Hace falta una función por
  cada clase de dato: `items-depurados`, `item-depurado` y `palabras-depuradas`.

Por ejemplo, en una página `"Tema"` cuyo cuerpo es `"uno"` y una página `"Sub"` con las palabras
`"dos"` y `"tres"`, hay 3 palabras, y los encabezados son `("Tema" "Sub")`. Verificar repite algunas
pruebas de A y B con la página escrita como `(pagina cuerpo encabezado)`.

<small>Fuentes: HtDP1e-ext-10, CS2500-F16-Ex2-4.</small>
:::

[Solución del ejercicio 4-4-22](./soluciones-4-4.md#ejercicio-4-4-22)

## Dificultad (3)

::: ejercicio 4-4-23 La suma de las raíces de los hijos
**(3)** En un árbol n-ario de números, un nodo **supera a sus hijos** si su valor es mayor que la suma
de los valores de sus hijos. Una hoja no tiene hijos, y la suma de ninguno es 0: una hoja supera a
sus hijos si su valor es mayor que 0. Escribir:

- **A.** `suma-de-raices`, la suma de los valores de las raíces de los árboles de un bosque, sin bajar
  dentro de ellos, y con ella `suma-de-raices-de-hijos`, la suma de los valores de los hijos de un
  nodo.
- **B.** `supera-a-sus-hijos?`, si un nodo supera a sus hijos, y `todos-superan?`, si todos los nodos
  del árbol lo hacen, con `todos-superan-bosque?`.
- **C.** `marcas-nario`, el árbol de la misma forma con un 1 en cada nodo que supera a sus hijos y un
  0 en cada uno que no, con `marcas-bosque`.

En el árbol del dibujo, `(30 (4) (12 (5) (8)) (10 (9)))`, la raíz supera a sus hijos, porque
$4 + 12 + 10 = 26$, pero el 12 no, porque $5 + 8 = 13$. `todos-superan?` da `#f`, y `marcas-nario`,
`(1 (1) (0 (1) (1)) (1 (1)))`.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n30 [label="30"]
  n4 [label="4"]
  n12 [label="12", color="#e8590c", penwidth=2.5]
  n10 [label="10"]
  n5 [label="5"]
  n8 [label="8"]
  n9 [label="9"]
  n30 -> n4
  n30 -> n12
  n30 -> n10
  n12 -> n5
  n12 -> n8
  n10 -> n9
}
```

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: UA-P08-E4.</small>
:::

[Solución del ejercicio 4-4-23](./soluciones-4-4.md#ejercicio-4-4-23)

::: ejercicio 4-4-24 Uniones en paralelo y costo de las piezas
**(3)** Sigue al ejercicio 4-4-17, con su registro `estacion`, su línea `bicicleta` y
`horas-en-paralelo`, que están escritos. Además, las piezas compradas que usa cada estación se
describen con dos árboles n-arios de la misma forma que la línea: en `cantidades-bici`, el valor de
cada nodo es la lista de cuántas piezas de cada tipo usa esa estación, y en `precios-bici`, cuánto
cuesta cada una. `suma-de-productos`, que multiplica dos listas elemento a elemento y suma, está
escrita. Escribir:

- **A.** `linea-escalada`, que recibe un factor `fp` para los puestos, uno `fu` para las uniones (las
  estaciones con ramas) y una línea, y devuelve una línea nueva con las horas de cada puesto
  multiplicadas por `fp` y las de cada unión por `fu`, con `ramas-escaladas` para una lista de
  estaciones;
- **B.** `proporcion-de-horas`, las horas en paralelo de la línea escalada divididas por las de la
  original: con los puestos al doble de rápidos, `(proporcion-de-horas 1/2 1 bicicleta)` es `7/9`;
- **C.** `costo-de-piezas`, que recorre **a la vez** la línea y los dos árboles de piezas, y devuelve
  el costo de todas las piezas, con `costo-de-piezas-ramas` (en la bicicleta, 311);
- **D.** `costos-de-subensambles`, un árbol n-ario de la misma forma que la línea cuyo valor, en cada
  estación, es el par `(nombre . costo)`, con el costo de las piezas de esa estación y de todo lo que
  cuelga de ella, con su función para las ramas, `costos-de-subensambles-ramas`.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: FT98-PS2-C18, FT98-PS2-C19.</small>
:::

[Solución del ejercicio 4-4-24](./soluciones-4-4.md#ejercicio-4-4-24)

::: ejercicio 4-4-25 Las hojas de un árbol con valores internos
**(3)** En un árbol n-ario, los nodos internos también tienen valores, pero aquí solo interesan las
hojas. Escribir, **sin `append`**:

- **A.** `hojas-nario-sobre`, que pone los valores de las hojas de un árbol, de izquierda a derecha,
  delante de una lista `resto`, y `hojas-bosque-sobre`, lo mismo para un bosque. Es la idea de
  `preorden-sobre` del ejemplo 4-2-recorridos, con un bosque en el medio.
- **B.** `hojas-nario` y `hojas-bosque`, la lista de los valores de las hojas, con A.

En el árbol de L-99, `(hojas-nario-sobre ejemplo '(fin))` es `(g c d e fin)`, y en `numeros`,
`(5 (3 (1) (4) (2)) (8) (6 (7)))`, `hojas-nario` da `(1 4 2 8 7)`: el 5, el 3 y el 6 no son hojas.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: FT98-Q1-6.</small>
:::

[Solución del ejercicio 4-4-25](./soluciones-4-4.md#ejercicio-4-4-25)

::: ejercicio 4-4-26 Copiar y mover en un sistema de archivos
**(3)** Un sistema de archivos, escrito como una gramática BNF con los registros del ejemplo
4-4-directorios:

```text
<carpeta> ::= (carpeta <nombre> (<carpeta> ...) (<archivo> ...))
<archivo> ::= (archivo <nombre> <bytes>)
```

Los nombres de las carpetas no se repiten en el árbol; los de los archivos pueden repetirse en
carpetas distintas, como `notas.txt` en `curso`. Ninguna función modifica el árbol que recibe:
devuelve uno nuevo.

- **A.** Escribir `carpeta-llamada`, la carpeta del árbol con un nombre dado, o `#f`, con
  `carpeta-llamada-lista`; y `archivo-llamado`, el archivo de una lista con un nombre dado, o `#f`.
- **B.** Escribir `con-archivo-agregado`, el árbol con un archivo agregado al final de los archivos de
  la carpeta `destino`, y `sin-archivo`, el árbol sin el archivo llamado `nombre` en la carpeta
  `origen` (los de otras carpetas se quedan), cada una con su función para una lista de carpetas, y
  `archivos-sin` para una lista de archivos.
- **C.** Escribir `con-archivo-copiado` y `con-archivo-movido`, que copian o mueven el archivo llamado
  `nombre` de la carpeta `origen` a la carpeta `destino`. En lugar de un error, devuelven el símbolo
  `no-existe` si falta alguna de las dos carpetas o el archivo en el origen, y `ya-existe` si el
  destino ya tiene un archivo con ese nombre.

Por ejemplo, `(con-archivo-copiado "notas.txt" "figuras" "curso" curso)` es `ya-existe`. Verificar
comprueba además que el árbol viejo no cambia, y repite algunas pruebas con la carpeta escrita como
`(carpeta nombre archivos subcarpetas)`.

<small>Fuentes: CHI-T11-5..7.</small>
:::

[Solución del ejercicio 4-4-26](./soluciones-4-4.md#ejercicio-4-4-26)

::: ejercicio 4-4-27 Una guía telefónica por teclado (3)
**(3)** En los ejercicios 4-4-18 y 4-4-19, la guía estaba escrita a mano. Aquí se construye a partir
de la lista de abonados, con los mismos registros y los mismos datos. La idea: cada abonado se
etiqueta con las teclas de su nombre; los que ya no tienen etiquetas van a la raíz, y el resto se
reparte por su primera etiqueta entre los ocho hijos, cada uno ya sin ella, y con cada grupo se
construye, de la misma manera, la guía de ese hijo. El ejercicio da escritas las funciones del
4-4-18 y `con-primera-etiqueta`, los etiquetados de una lista cuya primera etiqueta es una tecla dada,
sin esa etiqueta. Escribir:

- **A.** `por-primera-etiqueta`, que reparte una lista de etiquetados, todos con alguna etiqueta, en
  **ocho** listas, una por tecla de la 2 a la 9 (vacía si ninguno empieza con esa tecla), cada una
  con los de esa primera etiqueta, sin ella y en el orden en que venían;
- **B.** `valores-sin-etiquetas`, los valores de los etiquetados que ya no tienen etiquetas, y
  `con-etiquetas`, los etiquetados que todavía tienen alguna;
- **C.** `guia-de-etiquetados`, la guía de una lista de etiquetados: la vacía si la lista está vacía;
  si no, un nodo con los valores sin etiquetas y, como hijos, las guías de las ocho listas del reparto
  del resto; con `guias-de-listas`, la lista de las guías de una lista de listas;
- **D.** `etiquetados-de-abonados` y `guia-de-abonados`, la guía de una lista de abonados.

`(guia-de-abonados (list ada bea ana ema eva lu luz teo))` tiene que dar exactamente
`guia-de-ejemplo`. Verificar repite algunas pruebas con los registros `etiquetado` y `guia` escritos
de otra manera.

<small>Fuentes: CA-8.28, CA-8.29.</small>
:::

[Solución del ejercicio 4-4-27](./soluciones-4-4.md#ejercicio-4-4-27)

::: ejercicio 4-4-28 Árboles de prefijos
**(3)** Un **árbol de prefijos** guarda palabras letra por letra: cada nodo tiene un carácter, y el
camino desde una raíz hasta un nodo deletrea un prefijo. Para saber dónde termina cada palabra, el
nodo tiene un campo más, `final`, que es `#t` si alguna palabra termina en él: en el dibujo, los
nodos finales tienen doble borde. Un **diccionario** es un bosque de nodos ordenado por carácter
(con `char<?`), sin dos hermanos con el mismo carácter. Las palabras se escriben en minúsculas y sin
tildes, y se manejan como listas de caracteres: `(string->list "sol")` es `(#\s #\o #\l)`. El ejercicio
da escritos el registro `prefijo` y el diccionario `diccionario` del dibujo, que guarda mar, masa,
mesa, sal, sol y sola.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  m [label="m"]
  ma [label="a"]
  mar [label="r", shape=doublecircle]
  mas [label="s"]
  masa [label="a", shape=doublecircle]
  me [label="e"]
  mes [label="s"]
  mesa [label="a", shape=doublecircle]
  s [label="s"]
  sa [label="a"]
  sal [label="l", shape=doublecircle]
  so [label="o"]
  sol [label="l", shape=doublecircle]
  sola [label="a", shape=doublecircle]
  m -> ma
  m -> me
  ma -> mar
  ma -> mas
  mas -> masa
  me -> mes
  mes -> mesa
  s -> sa
  s -> so
  sa -> sal
  so -> sol
  sol -> sola
}
```

Escribir, cada recorrido con una función para un nodo y otra para un bosque:

- **A.** `cantidad-de-palabras` y `cantidad-de-palabras-bosque`, cuántas palabras guarda un nodo y
  un diccionario;
- **B.** `palabras` y `palabras-bosque`, las palabras como listas de caracteres, en orden alfabético,
  y `listado`, las palabras de un diccionario como cadenas, con `list->string`;
- **C.** `en-diccionario?`, si una lista de caracteres es una palabra del diccionario, con
  `en-prefijo?` para un nodo (`mas` no es una palabra: es un prefijo de `masa`);
- **D.** `con-palabra`, el diccionario nuevo con una palabra más, todavía ordenado, con
  `prefijo-con-palabra`, el nodo nuevo cuando la palabra empieza con su carácter. El diccionario que se
  recibe no cambia;
- **E.** `diccionario-de`, el diccionario de una lista de cadenas;
- **F.** `ordenadas`, una lista de cadenas en orden alfabético y sin repetidas, con E y B.

La cadena vacía no se guarda: `con-palabra` con la palabra vacía devuelve el mismo diccionario.
Verificar repite algunas pruebas con el registro `prefijo` escrito de otra manera.

<small>Fuentes: C211-24-ps10.</small>
:::

[Solución del ejercicio 4-4-28](./soluciones-4-4.md#ejercicio-4-4-28)

::: ejercicio 4-4-29 Ramas fractales
**(3)** Una **planta fractal** empieza como un segmento. En cada nivel, cada **punta**, un segmento
que todavía no tiene brotes, echa **brotes**: por cada punto de un **prototipo**, un segmento nuevo
que nace en su extremo. El prototipo se describe respecto del segmento unidad, de `(0, 0)` a
`(0, 1)`: el punto `(1/2, 1/2)` es un brote que sale hacia la derecha y hacia adelante, de la mitad
de largo en cada dirección. Para un segmento cualquiera, `segmento-desde-extremo`, que está escrita,
gira, estira y lleva el brote al extremo. Una planta es un segmento, o una **rama**, el registro
`(rama segmento brotes)` con `crea-rama`, `rama-segmento`, `rama-brotes` y `rama?`, donde `brotes`
es una lista de plantas. Los
puntos y segmentos son los de la sección 4.1. Escribir:

- **A.** `brotes`, la lista de los segmentos que echa un segmento según un prototipo;
- **B.** `crecido`, la planta con un nivel más: cada punta pasa a ser una rama con
  sus brotes, con `crecido-bosque` para una lista de plantas;
- **C.** `fractal`, la planta que resulta de hacer crecer `n` niveles un segmento solo (con 0 niveles,
  el segmento);
- **D.** `segmentos`, la lista de todos los segmentos de una planta, cada uno antes que los de sus
  brotes, con `segmentos-bosque`.

Con el `tronco` de `(0, 0)` a `(0, 8)` y el prototipo `en-v` de los puntos `(1/2, 1/2)` y
`(-1/2, 1/2)`, los brotes van de `(0, 8)` a `(4, 12)` y a `(-4, 12)`, y la planta de cuatro niveles
tiene 31 segmentos. Las coordenadas son exactas: con prototipos racionales, todos los puntos son
racionales. Verificar repite algunas pruebas con los campos de la rama en otro orden.

<small>Fuentes: COMP210-S03-HW9.</small>
:::

[Solución del ejercicio 4-4-29](./soluciones-4-4.md#ejercicio-4-4-29)

::: ejercicio 4-4-30 Lista de materiales
**(3)** La **lista de materiales** de una fábrica dice qué componentes, y cuántos de cada uno, lleva
una unidad de cada producto. Es una tabla de la sección 3.9, `fabrica`, que asigna a cada producto la
lista de sus **líneas**; cada línea es un registro `(linea componente cantidad)`, con `crea-linea`,
`linea-componente` y `linea-cantidad`, que están escritos. Los componentes llevan a su vez otros, hasta
llegar a las **materias primas**, que se compran hechas: su lista de líneas está vacía. Una mesa lleva
una tapa, cuatro patas y 8 tornillos; una tapa, 3 tablas, 6 tornillos y `1/4` de litro de barniz; una
pata, un listón, 2 tornillos y `1/20` de litro de barniz. `valor-de` y `sobrescrita` de la sección 3.9
están escritas. Escribir:

- **A.** `materias-primas`, los productos de la tabla que son materias primas, en el orden de la
  tabla;
- **B.** `explosion`, que recibe un producto, una cantidad y la tabla, y devuelve la lista de los pares
  `(materia-prima . cantidad)` que se consumen al fabricar esa cantidad del producto, uno por cada vez
  que se llega a una materia prima, de izquierda a derecha, con `explosion-lineas` para una lista de
  líneas;
- **C.** `sumada`, la tabla con una cantidad sumada a la de una clave (si la clave no está, su
  cantidad es 0), y `agrupada`, la tabla que junta los pares de una lista con la misma clave, sumando
  sus cantidades;
- **D.** `requerimientos`, la tabla de las materias primas que consume una unidad de un producto,
  cada una una sola vez, con su cantidad total, en cualquier orden.

Una mesa requiere 22 tornillos: 8 propios, 6 de la tapa y 2 por cada pata. Verificar compara las
tablas sin depender del orden, y repite algunas pruebas con la línea escrita como par,
`(pata . 4)`.

<small>Fuentes: FRSF-varios-ej4.</small>
:::

[Solución del ejercicio 4-4-30](./soluciones-4-4.md#ejercicio-4-4-30)
