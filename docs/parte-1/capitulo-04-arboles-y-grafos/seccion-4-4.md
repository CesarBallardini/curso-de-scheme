---
prev:
  text: "4.3 Árboles binarios de búsqueda"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-3
next:
  text: "4.5 Listas anidadas como árboles"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-5
---

# 4.4 Árboles n-arios

Un nodo de un árbol binario tiene lugar para dos hijos, ni uno más. Muchos árboles no son así. Una
persona puede tener un hijo, cuatro o ninguno. Una carpeta de la computadora guarda tantas
subcarpetas como haga falta. El índice de un libro tiene capítulos con secciones, y secciones con
subsecciones, cada uno con las que necesita. Cuando la cantidad de hijos no está fija, el nodo los
guarda en una lista, y el árbol se llama **n-ario**.

Esta sección escribe los árboles n-arios con listas y los recorre con una idea nueva: dos funciones
que se llaman entre sí, una para un árbol y otra para la lista de sus hijos. Con ella se cuentan los
nodos, se suman los valores, se mide la altura, se busca un valor y se arman los caminos de la raíz
a cada hoja. Los mismos pasos sirven para un árbol genealógico y para un árbol de directorios.

## Un nodo y la lista de sus hijos

Un **árbol n-ario** es un nodo con un valor y una lista de árboles n-arios, sus **hijos**. Una lista
de árboles se llama **bosque**. Las dos definiciones se nombran una a la otra: un árbol tiene un
bosque, y un bosque es la lista vacía o un árbol seguido de otro bosque. Son **mutuamente
recursivas**.

No hay un árbol n-ario vacío. El árbol más chico es una **hoja**, un nodo cuyo bosque de hijos es la
lista vacía; el que puede estar vacío es el bosque. Es una diferencia con el árbol binario de la
sección 4.2, donde un nodo sin hijos tenía dos árboles vacíos.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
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

El árbol del dibujo es el de los problemas 70 a 73 de L-99. La raíz, `a`, tiene tres hijos: `f`, con
un hijo; `c`, que es una hoja; y `b`, con dos hijos. El curso escribe un nodo como la lista
`(valor hijo …)`: primero el valor, y después cada hijo, que es a su vez una lista. El árbol del
dibujo es `(a (f (g)) (c) (b (d) (e)))`, y la hoja `c` es `(c)`, una lista de un solo elemento. El
`cdr` de un nodo es justamente la lista de sus hijos: `((f (g)) (c) (b (d) (e)))` es el bosque de la
`a`. L-99 abrevia una hoja como el símbolo solo, `c` en lugar de `(c)`; el ejercicio 4-4-02 muestra
esa variante.

::: ejemplo 4-4-arbol-y-bosque un árbol, un bosque y dos funciones que se llaman entre sí
<small>Fuentes: L99-P70C, UA-T4-2, UA-P08-E1, PDR-RES-101.b, C211-24-Lec20, C211-24-lab15b,
WFM-ej-arbol-rotulado, DP-Q2.3-1.</small>
:::

- **La barrera.** `crea-nodo` arma un nodo con un valor y la lista de sus hijos; `nodo-valor` y
  `nodo-hijos` son sus dos selectores, uno por campo, como en la sección 4.1. `nodo-hoja?` pregunta si
  la lista de hijos está vacía. Los nombres no chocan con los del árbol binario (`crea-arbol`,
  `arbol-raiz`…), porque los dos árboles conviven en el capítulo. Una hoja se arma con un bosque vacío:
  `(crea-nodo 'c '())` es `(c)`.
- **El árbol, armado.** `ejemplo` se escribe con `crea-nodo` y con `list`, que arma cada bosque. Se
  lee como el dibujo: la `a` con tres hijos, el primero con un hijo, el segundo sin hijos, el tercero
  con dos.
- **Llegar a un dato.** Para llegar a la `d` se toma el bosque de la raíz, su tercer árbol (`list-ref`
  con 2, que cuenta desde 0), el bosque de ese árbol, y su primer árbol, del que se pide el valor. Los
  `car` y `list-ref` de esa expresión se aplican a bosques, que son listas, y no a nodos: sobre un nodo
  solo se usan los selectores.
- **Dos funciones para contar.** `cantidad-nodos-nario` dice cuántos nodos tiene un árbol: uno, la
  raíz, más los de su bosque. Para contar los del bosque hace falta otra función, porque un bosque no
  es un árbol: `cantidad-nodos-bosque` sigue la plantilla de una lista del capítulo 3. El bosque vacío
  no tiene nodos, y uno que no está vacío tiene los de su primer árbol, contados con
  `cantidad-nodos-nario`, más los del resto, contados con ella misma. Cada función llama a la otra: es
  la **recursión mutua** de `par?` e `impar?` en la sección 1.8, ahora pedida por la forma del dato.
- **La traza.** Para el árbol de la `b`, `(b (d) (e))`, la evaluación alterna entre las dos funciones,
  y cada `cantidad-nodos-bosque` de un bosque vacío da 0:

  ```text
  (cantidad-nodos-nario (b (d) (e)))
  = (+ 1 (cantidad-nodos-bosque ((d) (e))))
  = (+ 1 (+ (cantidad-nodos-nario (d)) (cantidad-nodos-bosque ((e)))))
  = (+ 1 (+ (+ 1 (cantidad-nodos-bosque ())) (cantidad-nodos-bosque ((e)))))
  = (+ 1 (+ (+ 1 0) (+ (cantidad-nodos-nario (e)) (cantidad-nodos-bosque ()))))
  = (+ 1 (+ 1 (+ (+ 1 (cantidad-nodos-bosque ())) 0)))
  = (+ 1 (+ 1 (+ (+ 1 0) 0)))
  = 3
  ```

- **Por qué termina.** `cantidad-nodos-nario` llama a la otra con el bosque de su raíz, que es más
  chico que el árbol, y `cantidad-nodos-bosque` llama a la primera con un árbol del bosque y a sí misma
  con el resto, los dos más chicos que el bosque. Cada llamada recibe un pedazo de lo que recibió la
  anterior, y los pedazos se acaban en bosques vacíos, el único caso que no llama a nadie.
- **La suma.** `suma-de-nario` y `suma-de-bosque` tienen la misma forma: donde el conteo pone 1, la
  suma pone el valor del nodo. En `numeros` la suma es 36: el 5 de la raíz más 31, la suma de su
  bosque.
- **La altura.** Una hoja tiene altura 0, y un nodo, uno más que el más alto de sus hijos. Para el
  bosque, «el más alto» es un máximo, como el de una lista de números del capítulo 3, con un detalle en
  el bosque vacío: su altura es −1, como la del árbol vacío de la sección 4.2, y así una hoja da
  $1 + (-1) = 0$ sin un caso aparte.
- **Pertenencia, con `and` y `or`.** `pertenece-nario?` es `pertenece-arbol?` de la sección 4.2,
  repartida entre dos funciones. Un valor está en un árbol si es el de la raíz **o** está en su bosque.
  Está en un bosque si el bosque no está vacío **y** el valor está en el primer árbol **o** en el
  resto. `or` deja de buscar en cuanto encuentra: buscar `"vientos"` en `instrumentos` no entra en
  `"percusión"`. Compara con `equal?`, así que sirve igual con símbolos y con cadenas.
- **Otra representación.** El final del archivo cambia la barrera: un nodo pasa a ser una lista de dos
  elementos, el valor y la lista de hijos, `(a ((f ((g ()))) …))`, y `nodo-hijos` pasa a ser `cadr`. Las
  funciones que recorren el árbol no se tocan, y dan lo mismo que antes.

Para probar una variante: agregar a `ejemplo` un hijo `h` a la `c` y predecir la cantidad de nodos y
la altura antes de calcularlas; escribir `cantidad-hojas-nario`, que cuenta solo las hojas, con su
función para el bosque.

::: tip La regla de oro, en un árbol n-ario
Fuera de `crea-nodo`, `nodo-valor` y `nodo-hijos`, nadie usa `car`, `cdr` ni una lista escrita a mano
sobre un **nodo**. Un **bosque**, en cambio, es una lista común, y se recorre con `null?`, `car` y
`cdr`, como en el capítulo 3. El ejercicio ★ de la sección lo comprueba: Verificar repite sus
pruebas con el nodo escrito como `(valor (hijo …))`, y una función que toma `(cdr a)` en lugar de
`(nodo-hijos a)` falla.
:::

Toda función sobre un árbol n-ario empieza igual: dos definiciones, una por cada clase de dato, y
cada una llama a la otra donde su dato contiene un dato de la otra clase.

::: plantilla Recursión sobre un árbol y su bosque
```scheme sin-ejecutar
(define (f-arbol a)
  (... (nodo-valor a)
       (f-bosque (nodo-hijos a)) ...))

(define (f-bosque b)
  (if (null? b)
      ...
      (... (f-arbol (car b))
           (f-bosque (cdr b)) ...)))
```

- `f-arbol` no tiene casos: todo árbol es un nodo. Combina el valor con el resultado del bosque.
- `f-bosque` es la plantilla de una lista: el bosque vacío, y un bosque con un primer árbol, que va a
  `f-arbol`, y un resto, que va a `f-bosque`.
- El caso del bosque vacío da el resultado para «ningún árbol»: 0 para una cuenta o una suma, −1 para
  una altura, `#f` para una búsqueda, `'()` para una lista.
- Se piensa **en una capa**, en las dos funciones a la vez: se supone que `f-bosque` ya da lo que
  promete para los hijos, y que `f-arbol` ya lo da para el primer árbol de un bosque.
:::

En la plantilla, el bosque se recorre con la recursión de una lista. El capítulo 5 retoma `map` (sección
1.8), que aplica una función a cada elemento de una lista, y con él la función del bosque desaparece: la
cantidad de nodos de un árbol se escribe en una línea, como uno más la suma de la lista que da `map`
con la misma función sobre los hijos. La sección 5.2 lo hace con este mismo ejemplo. Hasta entonces,
cada recorrido son dos funciones.

::: actividad Dos cuentas de papel
Dibujar el árbol `numeros`, `(5 (3 (1) (4) (2)) (8) (6 (7)))`. Al lado de cada nodo, escribir la suma
de su subárbol, de abajo hacia arriba. Después encerrar con un óvalo cada bosque (los hijos del 5,
del 3 y del 6) y escribir al lado la suma del bosque. ¿Qué relación hay entre el número de un nodo y
el de su bosque? ¿Cuántos bosques vacíos tiene el árbol, y qué suma les corresponde?
:::

## Un árbol genealógico

En el ejercicio 4-2-06, el árbol de una persona tenía a su padre y a su madre: un árbol binario de
**ancestros**, con «desconocido» en el lugar de quien falta. El árbol de los **descendientes** de una
persona va hacia el otro lado: cada persona tiene la lista de sus hijos, que puede tener cualquier
largo. Es un árbol n-ario con personas en los nodos.

```dot
digraph {
  node [shape=ellipse, fontsize=11]
  ordering=out
  ana [label="Ana\n1950"]
  beto [label="Beto\n1972"]
  carla [label="Carla\n1975"]
  hugo [label="Hugo\n1981"]
  dora [label="Dora\n1998"]
  eze [label="Ezequiel\n2001"]
  facu [label="Facundo\n2000"]
  gala [label="Gala\n2024"]
  ana -> beto
  ana -> carla
  ana -> hugo
  beto -> dora
  beto -> eze
  carla -> facu
  facu -> gala
}
```

::: ejemplo 4-4-genealogia un árbol genealógico de descendientes
<small>Fuentes: COMP210-S03-Lab06, HtDP2e-mp-19.2, HtDP2e-ej-315.</small>
:::

- **El registro.** Una persona es un registro de la sección 4.1, con etiqueta `persona`, cuatro
  selectores y su predicado. El último campo, `persona-hijos`, es una lista de personas: el bosque.
  Aquí el valor del nodo no es un dato suelto, sino tres campos, y la lista de hijos es un campo más.
- **De a pares.** Cada pregunta se responde con dos funciones: una para una persona y otra, con el
  sufijo `-lista`, para una lista de personas. Es la plantilla de arriba con los selectores del
  registro en lugar de `nodo-valor` y `nodo-hijos`.
- **Cuántas personas.** `cantidad-personas` es `cantidad-nodos-nario`: Ana y su descendencia son 8, y
  los descendientes, sin ella, 7.
- **Generaciones.** `generaciones` cuenta los niveles del árbol: Ana, Carla, Facundo y Gala son cuatro
  generaciones. Es la altura más uno, porque cuenta personas y no aristas, y por eso la lista vacía
  tiene 0 generaciones y no −1. Los niveles empiezan en 1 en la raíz, como en la sección 4.2.
- **¿Alguno de ojos claros?** `alguno-de-ojos-claros?` es la pertenencia, con la pregunta `claro?`
  en lugar de `equal?`: alguien del árbol de Beto, Dora, tiene ojos azules, y nadie del de Hugo los
  tiene claros. `claro?` es una función aparte, con nombre, porque todavía no se pasan funciones como
  argumento; con el capítulo 5, una sola búsqueda recibe la pregunta.
- **La edad promedio.** El promedio de un bosque es la suma de las edades sobre la cantidad de
  personas, y cada una de las dos es su propio recorrido. Los siete descendientes de Ana suman 231
  años en 2026, y su promedio es 33. Con Ana, el bosque `(list ana)` da `307/8`: la división de dos
  enteros exactos da un racional exacto, como en la sección 1.2. `periodo-actual`, el año para el
  que se calculan las edades, viaja sin cambios por todas las llamadas.

Para probar una variante: agregar una hija a Hugo y ver qué respuestas cambian; escribir
`nombres-de-la-generacion`, la lista de los nombres de las personas de un nivel dado, como
`etiquetas-del-nivel` del ejercicio 4-2-02.

## Un árbol de directorios

Una carpeta tiene un nombre, subcarpetas y archivos, y cada subcarpeta es otra carpeta. *How to Design
Programs* (HtDP) llega a su representación por **refinamiento iterativo**: tres modelos, cada uno
con más datos que el anterior. Esta sección usa el tercero, en el que las subcarpetas y los archivos
van en dos listas separadas. La práctica escribe el mismo árbol con las
otras dos.

```dot
digraph {
  node [fontsize=11]
  ordering=out
  curso [shape=box, label="curso"]
  caps [shape=box, label="capitulos"]
  codigo [shape=box, label="codigo"]
  notas1 [shape=ellipse, label="notas.txt\n120"]
  figuras [shape=box, label="figuras"]
  cap1 [shape=ellipse, label="cap1.md\n900"]
  cap2 [shape=ellipse, label="cap2.md\n750"]
  pruebas [shape=box, label="pruebas"]
  arbolscm [shape=ellipse, label="arbol.scm\n210"]
  arbolsvg [shape=ellipse, label="arbol.svg\n300"]
  notas2 [shape=ellipse, label="notas.txt\n40"]
  curso -> caps
  curso -> codigo
  curso -> notas1
  caps -> figuras
  caps -> cap1
  caps -> cap2
  codigo -> pruebas
  codigo -> arbolscm
  figuras -> arbolsvg
  figuras -> notas2
}
```

Las cajas son carpetas, y los óvalos, archivos con su tamaño en bytes.

::: actividad Preguntas a un árbol dibujado
Antes de leer el código, responder mirando el dibujo: ¿cuántas veces aparece un archivo llamado
`notas.txt`? ¿Cuántos bytes ocupan todos los archivos juntos? ¿Cuántos niveles de carpetas tiene el árbol,
contando el de `curso` como el primero? ¿Qué carpeta no tiene nada? Después, pensar cómo se
respondería cada pregunta si el árbol tuviera diez mil carpetas.
:::

::: ejemplo 4-4-directorios un árbol de carpetas y archivos
<small>Fuentes: HtDP2e-ej-335, HtDP2e-ej-336, HtDP2e-ej-329, HtDP2e-ej-338, HtDP2e-ej-340.</small>
:::

- **Dos registros.** Un archivo tiene nombre y tamaño; una carpeta tiene nombre, la lista de sus
  subcarpetas y la de sus archivos. El tamaño se llama `bytes`, por la unidad, porque los nombres de
  Scheme se escriben sin eñe.
- **Tres clases de datos.** Una carpeta contiene una lista de carpetas, que es un bosque, y una lista
  de archivos, que es una lista común, sin nada recursivo adentro. La plantilla doble se aplica a las
  carpetas; los archivos se recorren como cualquier lista. El árbol de `curso` se escribe a mano:
  HtDP lo lee del disco, y un programa de la Parte I no lee nada.
- **Contar los archivos.** `cantidad-archivos` suma los archivos de la carpeta, que cuenta `length`, y
  los de todas sus subcarpetas, que cuenta `cantidad-archivos-lista`. Esa a su vez cuenta los de la
  primera subcarpeta con `cantidad-archivos` y los del resto con ella misma. En `curso` hay 6; en
  `capitulos`, 4.
- **Por qué se puede confiar en la cuenta.** Cada archivo está en exactamente una carpeta, en su lista
  de archivos. La carpeta que lo tiene lo cuenta una vez, con `length`, y cada carpeta se cuenta una
  vez, porque está en la lista de subcarpetas de una sola carpeta, su madre. Pensando en una capa: si
  `cantidad-archivos-lista` cuenta bien los archivos de cada subcarpeta, la suma con los propios no
  deja ninguno afuera ni cuenta ninguno dos veces. La carpeta vacía `pruebas` aporta 0 por los dos
  lados.
- **Lo que muestra una carpeta.** `contenido` es lo que se ve al abrir una carpeta: los nombres de sus
  subcarpetas y después los de sus archivos, sin entrar en las subcarpetas. No es recursiva sobre el
  árbol: recorre dos listas, cada una con su función, y junta los resultados con `append`.

Para probar una variante: escribir `bytes-totales`, la suma de los tamaños de todos los archivos (en
`curso`, 2320), con su función para la lista de carpetas y otra para la lista de archivos; escribir
`cantidad-carpetas`, que cuenta `curso` y todas las carpetas que cuelgan de ella.

## Caminos de la raíz a las hojas

Un **camino** es la lista de los valores por los que se pasa al bajar desde la raíz: en el árbol de
L-99, `(a b d)` baja de la `a` a la `b` y de ahí a la `d`. Un árbol tiene un camino de la raíz a cada
hoja, y entre todos pasan por cada nodo del árbol.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  na [label="a", color="#e8590c", penwidth=2.5]
  nf [label="f"]
  nc [label="c"]
  nb [label="b", color="#e8590c", penwidth=2.5]
  ng [label="g"]
  nd [label="d", color="#e8590c", penwidth=2.5]
  ne [label="e"]
  na -> nf
  na -> nc
  na -> nb [color="#e8590c", penwidth=2.5]
  nf -> ng
  nb -> nd [color="#e8590c", penwidth=2.5]
  nb -> ne
}
```

El camino `(a b d)`, con el borde grueso, es el que devuelve `(camino-hasta 'd ejemplo)`.

::: ejemplo 4-4-caminos los caminos de la raíz a cada hoja, y el camino hasta un valor
<small>Fuentes: PY-sp21-ep07.find-in-tree, SS-ej-arbol-de-lugares.</small>
:::

- **El caso de una hoja.** Aquí la función del árbol sí tiene dos casos, a diferencia de la
  plantilla. Sin el caso de la hoja, el bosque vacío da `()`, ningún camino, y `con-raiz-adelante`
  no tiene a qué ponerle el valor adelante: todo árbol daría `()`. Una hoja tiene un solo camino, el
  que la contiene solo a ella: los caminos de `(c)` son `((c))`, una lista con una lista adentro.
- **Un nodo con hijos.** Se supone que `caminos-bosque` ya dio los caminos de los hijos: para la `b`,
  `((d) (e))`. Cada uno empieza en un hijo, y para que empiece en la raíz hay que agregarle el valor
  del nodo adelante. Eso hace `con-raiz-adelante`, que recorre la lista de caminos con un `cons` por
  cada uno: `((b d) (b e))`.
- **El bosque junta.** `caminos-bosque` pega con `append` los caminos del primer árbol con los del
  resto, en orden, de izquierda a derecha. Con la `b`:

  ```text
  (caminos (b (d) (e)))
  = (con-raiz-adelante b (caminos-bosque ((d) (e))))
  = (con-raiz-adelante b (append (caminos (d)) (caminos-bosque ((e)))))
  = (con-raiz-adelante b (append ((d)) (append ((e)) ())))
  = (con-raiz-adelante b ((d) (e)))
  = ((b d) (b e))
  ```

- **Tres funciones, dos recursiones.** `con-raiz-adelante` no recorre el árbol: es una recursión sobre
  una lista de caminos, del capítulo 3. El árbol lo recorren `caminos` y `caminos-bosque`. En el
  capítulo 5, `con-raiz-adelante` se reemplaza por un `map`.
- **El camino hasta un valor.** `camino-hasta` busca `x`. Si es el valor del nodo, el camino es
  `(x)`. Si no, lo busca en el bosque, y si lo encuentra, le pone adelante el valor del nodo. La
  respuesta «no está» es la lista vacía, que no se confunde con un camino, porque un camino que llega a
  `x` tiene al menos a `x`.
- **El bosque busca de a uno.** `camino-hasta-bosque` prueba con el primer árbol. Si de ahí vuelve un
  camino, ese es el resultado, y el resto del bosque no se mira; si vuelve `()`, sigue con el resto. El
  `let` guarda el resultado del primer árbol para no calcularlo dos veces: una para preguntar si está
  vacío y otra para devolverlo.
- **Un valor repetido.** En `repetido`, el 7 aparece dos veces. `camino-hasta` devuelve el camino al
  primero que encuentra recorriendo los hijos de izquierda a derecha, que es el primero del preorden
  de la sección 4.2: `(1 2 7)`.

Para probar una variante: buscar en `ejemplo` cada una de sus siete letras y comprobar que el largo
de cada camino es el nivel del nodo, con la raíz en el nivel 1; escribir `caminos` llevando el camino recorrido
hasta ahora como un parámetro que crece al bajar, al revés, con `cons`, como el acumulador de la
sección 3.7.

El ejercicio ★ de la sección suma las profundidades de todos los nodos. La **profundidad** de un nodo
es la cantidad de aristas del camino que llega a él desde la raíz: la raíz tiene profundidad 0, sus
hijos 1, sus nietos 2. Es su nivel menos uno.

::: ejercicio 4-4-01 Longitud de camino interna
★ **(1)** La **longitud de camino interna** de un árbol es la suma de las profundidades de todos sus
nodos. En el árbol de L-99, la `a` está a profundidad 0, la `f`, la `c` y la `b` a profundidad 1, y la
`g`, la `d` y la `e` a profundidad 2: la longitud es $0 + 3 \cdot 1 + 3 \cdot 2 = 9$. Escribir:

- **A.** `suma-de-profundidades`, que recibe un árbol y la profundidad `p` de su raíz, y devuelve la
  suma de las profundidades de todos sus nodos;
- **B.** `suma-de-profundidades-bosque`, lo mismo para un bosque cuyos árboles tienen la raíz a
  profundidad `p`;
- **C.** `longitud-de-camino-interna`, con A.

Verificar repite las pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: L99-P71.</small>
:::

[Solución del ejercicio 4-4-01](./soluciones-4-4.md#ejercicio-4-4-01)

::: haskell
En Haskell, el árbol n-ario es un tipo de una sola variante, y el bosque es una lista de Haskell:

```haskell
data Rosa a = Nodo a [Rosa a]

cantidadNodos :: Rosa a -> Int
cantidadNodos (Nodo _ hijos) = 1 + cantidadNodosBosque hijos

cantidadNodosBosque :: [Rosa a] -> Int
cantidadNodosBosque []          = 0
cantidadNodosBosque (a : resto) = cantidadNodos a + cantidadNodosBosque resto
```

No hay constructor para el árbol vacío: el más chico es `Nodo x []`, una hoja. En inglés, estos
árboles se llaman *rose trees*, y de ahí el nombre del tipo. La coincidencia de patrones hace de
selectores: `Nodo _ hijos` nombra el bosque y descarta el valor. Con `map`, que el capítulo 5
retoma, y con `sum`, la suma de una lista, la segunda función sobra:

```haskell
cantidadNodos (Nodo _ hijos) = 1 + sum (map cantidadNodos hijos)
```

En OCaml, las dos funciones se definen juntas, con `let rec … and …`, que es como se declaran dos
funciones mutuamente recursivas:

```ocaml
type 'a rosa = Nodo of 'a * 'a rosa list

let rec cantidad_nodos (Nodo (_, hijos)) = 1 + cantidad_nodos_bosque hijos
and cantidad_nodos_bosque bosque = match bosque with
  | [] -> 0
  | a :: resto -> cantidad_nodos a + cantidad_nodos_bosque resto
```
:::

## Lo que viene

La práctica empieza por reconocer un árbol n-ario, con la representación del curso y con la
abreviatura de L-99, y lista sus nodos de abajo hacia arriba. Después busca el nodo con más hijos,
las etiquetas que cumplen una condición, los nodos de un nivel y las sumas de cada camino; refleja un
árbol, lo convierte en binario cuando se puede, y lo escribe al estilo de Prolog. Vuelve a los
directorios, con los otros dos modelos de HtDP, el tamaño total y los caminos a cada archivo, y
copia y mueve archivos devolviendo un árbol nuevo. Tiene además una guía telefónica que se consulta
con las teclas del teléfono, árboles de prefijos para guardar palabras, una línea de ensamblado,
documentos anidados, ramas que crecen como un fractal y la lista de materiales de un producto.

La sección 4.5 da un paso más: una lista cualquiera, con listas adentro a cualquier profundidad, ya es
un árbol, y se recorre recurriendo sobre el `car` y sobre el `cdr`, sin barrera.

Ejercicios de esta sección: [Práctica 4.4](./practica-4-4.md).
