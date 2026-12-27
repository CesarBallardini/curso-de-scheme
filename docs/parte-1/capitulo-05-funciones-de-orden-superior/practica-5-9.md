# Práctica de la sección 5.9

Ejercicios de la sección «[5.9 Búsqueda](./seccion-5-9.md)» del [capítulo 5](./index.md). El
marcado con ★, «Permutaciones», está en el texto de la sección. Los de esta página están ordenados
por dificultad, y son más de los que caben en la semana: si hay una hora, el recorrido sugerido es
**5-9-04**, **5-9-10** y **5-9-14**. El resto es práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a
paso, están en la [página de soluciones](./soluciones-5-9.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `mapeo-aplanado`, `filtrar`, `todos?` y `permutaciones` son
las de las secciones 5.2, 5.4 y el ejercicio 5-9-01, y las reinas y los bombones, los de los ejemplos
de la sección. Los ejercicios que las usan las dan ya escritas en el bloque. Los acertijos vienen en
tamaños chicos, para que Verificar termine en pocos segundos en el navegador: el enunciado dice el
tamaño, y la solución comenta los tamaños grandes.

## Dificultad (1)

::: ejercicio 5-9-02 Reinas que se amenazan
**(1)** Una **casilla** de un tablero de n por n es el par `(columna . fila)`, con columnas y filas
numeradas desde 1: `(3 . 1)` es la casilla de la columna 3 en la fila 1. Es otra manera de anotar
las reinas que la colocación del ejemplo 5-9-ocho-reinas, que solo guarda las filas.

- **A.** Escribir `amenaza?`, que decide si dos reinas en dos casillas distintas se amenazan: si
  están en la misma fila, en la misma columna o en la misma diagonal. `(amenaza? '(1 . 1) '(3 . 3))`
  es `#t`, y `(amenaza? '(1 . 1) '(2 . 3))`, `#f`.
- **B.** Escribir `dibujo-del-tablero`, que recibe `n` y una lista de casillas, y devuelve el tablero
  de n por n con una reina en cada una de esas casillas, como una lista de n cadenas, una por fila,
  empezando por la fila 1. En la cadena de una fila, el carácter de la columna c es `#\Q` si hay una
  reina en esa casilla, y `#\.` si no. Escribirlo con `map` sobre `intervalo` y `list->string`, sin
  recursión: `(dibujo-del-tablero 3 '((2 . 1) (3 . 3)))` es `(".Q." "..." "..Q")`.

Las pruebas usan tableros de 4 por 4 y de 5 por 5.

<small>Fuentes: HtDP2e-ej-479, HtDP2e-ej-480.</small>
:::

[Solución del ejercicio 5-9-02](./soluciones-5-9.md#ejercicio-5-9-02)

## Dificultad (2)

::: ejercicio 5-9-03 El tablero y el verificador
**(2)** Las casillas son las del ejercicio 5-9-02: el par `(columna . fila)`, numeradas desde 1.

- **A.** Otra representación del tablero de n por n: la **lista de sus casillas libres**, aquellas
  donde todavía se puede poner una reina sin que la amenace ninguna de las que ya están. Escribir:
  - `tablero-inicial`, el tablero vacío de n por n, con todas sus casillas, columna por columna, y en
    cada columna de la fila 1 a la n: `(tablero-inicial 2)` es `((1 . 1) (1 . 2) (2 . 1) (2 . 2))`;
  - `tablero-con-reina`, el tablero después de poner una reina en una de sus casillas libres: sin esa
    casilla y sin las que ella amenaza, con las demás en el mismo orden;
  - `casillas-libres`, la lista de las casillas libres de un tablero.
- **B.** Escribir `verificador-de-reinas`, que recibe `n` y **devuelve un predicado**. El predicado
  recibe una lista de casillas y decide si resuelve las n reinas: tiene n casillas, todas dentro del
  tablero de n por n, y ninguna amenaza a otra. Usar `todos?` sobre los pares de casillas, que da
  `(combinaciones 2 casillas)`: `((verificador-de-reinas 4) '((1 . 3) (2 . 1) (3 . 4) (4 . 2)))` es
  `#t`.

El bloque trae `amenaza?`, del ejercicio 5-9-02, y `combinaciones`, del ejemplo
5-2-combinaciones. Las pruebas usan tableros de hasta 5 por 5.

<small>Fuentes: HtDP2e-ej-483, HtDP2e-ej-481.</small>
:::

[Solución del ejercicio 5-9-03](./soluciones-5-9.md#ejercicio-5-9-03)

::: ejercicio 5-9-04 Suma de subconjunto
**(2)** Dada una lista de números sin repetidos y un número objetivo, ¿qué elecciones de algunos de
sus números suman exactamente el objetivo? Con `(2 8 3 5)` y 10, hay dos: `(2 8)` y `(2 3 5)`. Es el
problema de la **suma de subconjunto**. El bloque trae `subconjuntos`, del ejercicio 5-2-18 (primero
los que no llevan al primero), y `filtrar`, de la sección 5.4. En todas las partes, el orden de los
subconjuntos en el resultado no importa, y cada subconjunto conserva el orden de la lista.

- **A.** Escribir `subconjuntos-que-suman`, que recibe el objetivo y la lista, y devuelve la lista
  de los subconjuntos cuyos elementos suman el objetivo, generando todos y filtrando.
  `(subconjuntos-que-suman 10 '(2 8 3 5))` es `((2 3 5) (2 8))`, y si ninguno suma el objetivo, la
  lista vacía.
- **B.** Escribir `subconjuntos-de-cardinal`, los subconjuntos de `k` elementos:
  `(subconjuntos-de-cardinal 2 '(a b c))` es `((b c) (a c) (a b))`.
- **C.** **(3)** Escribir `subconjuntos-de-cardinal-que-suman`, que recibe `k`, el objetivo y la
  lista, y devuelve los subconjuntos de `k` elementos que suman el objetivo:
  `(subconjuntos-de-cardinal-que-suman 2 10 '(2 8 3 5 7))` es `((3 7) (2 8))`.
- **D.** Si todos los números son positivos, un subconjunto que ya se pasó del objetivo no vuelve a
  bajar, y no hace falta seguir agregándole números. Escribir `subconjuntos-de-positivos-que-suman`,
  que devuelve lo mismo que `subconjuntos-que-suman` cuando todos los números de la lista son
  positivos, pero **sin generar todos los subconjuntos**: cada llamada sabe cuánto falta sumar y
  decide si el primero va o no va.

Las pruebas usan listas de hasta 12 números.

<small>Fuentes: CS017-F17-HW7-3, CS017-F07-Lab05.</small>
:::

[Solución del ejercicio 5-9-04](./soluciones-5-9.md#ejercicio-5-9-04)

::: ejercicio 5-9-05 Dar el cambio
**(2)** El ejercicio 3-10-16 **cuenta** de cuántas maneras se da un monto con un juego de monedas.
Aquí se devuelven las maneras mismas.

- **A.** Escribir `maneras-de-dar`, que recibe un monto natural y la lista de los valores de las
  monedas, en orden decreciente y sin repetidos, y devuelve la lista de todas las maneras de dar el
  monto, si de cada valor se pueden usar cuantas monedas se quiera. Cada manera es la lista de sus
  monedas, en orden decreciente; el orden de las maneras en el resultado no importa.
  `(maneras-de-dar 7 '(5 2 1))` da seis maneras, de `(5 2)` a `(1 1 1 1 1 1 1)`; el monto 0 se da de
  una sola manera, sin ninguna moneda: `(())`. El largo del resultado es la cuenta de
  `maneras-de-cambiar`.
- **B.** `montos-posibles` recibe un natural `n` y la lista de los valores de las monedas, y
  devuelve un monto por cada manera de elegir `n` monedas de esos valores, sin importar el orden:
  `(montos-posibles 2 '(10 5 1))` es `(20 15 11 10 6 2)`. Completar los tres huecos (`...`) de la
  recursión en árbol del bloque.

Las pruebas usan montos de hasta 50 y hasta 4 monedas en la parte B.

<small>Fuentes: PY-sp18-proj04.list-change, CS3-fa05-mt2-P5.</small>
:::

[Solución del ejercicio 5-9-05](./soluciones-5-9.md#ejercicio-5-9-05)

::: ejercicio 5-9-06 Particiones de un número
**(2)** Una **partición** de un entero positivo `n` es una manera de escribirlo como suma de enteros
positivos, sin importar el orden: 4 es `4`, `3 + 1`, `2 + 2`, `2 + 1 + 1` y `1 + 1 + 1 + 1`. Se anota
como la lista decreciente de sus partes: `(4)`, `(3 1)`, `(2 2)`, `(2 1 1)`, `(1 1 1 1)`. El
ejercicio 3-10-37 las cuenta; aquí se listan. El bloque trae `antepuesto-a-cada-una`, del ejemplo
5-2-combinaciones, que pone un valor delante de cada lista de una lista de listas.

- **A.** Escribir `particiones`, que recibe un natural `n` y un tope, y devuelve todas las
  particiones de `n` cuyas partes no pasan del tope: primero las que tienen una parte igual al tope y
  después las demás, cada grupo en ese mismo orden. `(particiones 5 2)` es
  `((2 2 1) (2 1 1 1) (1 1 1 1 1))`, y 0 tiene una sola partición, la vacía: `(particiones 0 4)` es
  `(())`.
- **B.** Escribir `particiones-de`, todas las particiones de `n`: `(particiones-de 4)` es
  `((4) (3 1) (2 2) (2 1 1) (1 1 1 1))`.

Las pruebas usan números de hasta 12, que tiene 77 particiones.

<small>Fuentes: PY-sp21-ep07.partition-options.</small>
:::

[Solución del ejercicio 5-9-06](./soluciones-5-9.md#ejercicio-5-9-06)

::: predecir 5-9-07 Bombones a mano
**(2)** Antes de confiar en un programa de búsqueda conviene conocer su problema a mano. El bloque
trae los bombones del ejemplo [5-9-mochila](./seccion-5-9.md), con el `surtido`: trufa (13 gramos,
10 puntos), menta (7, 3), almendra (8, 6), licor (21, 3), coco (14, 1) y dulce de leche (10, 7).

- **A.** Para límites de peso de 0 a 60 gramos, clasificar cada bombón: si aparece en las cajas
  óptimas de muchos límites, solo en la caja óptima de 7 gramos, o en ninguna caja óptima.
  Sugerencia: un bombón que pesa más que otro y da menos puntos, o los mismos, sobra.
- **B.** Armar a mano la caja óptima de 20 gramos y la de 25 gramos, sin usar `mejor-caja`, y
  escribir los nombres de sus bombones y su puntaje.

<small>Fuentes: CA-12.10.</small>
:::

::: ejercicio 5-9-07 Bombones a mano
**C.** ¿Cuánto trabaja `mejor-caja`? Escribir `llamadas-de-mejor-caja`, que recibe la lista de
bombones y el límite, y devuelve cuántas veces se llama a `mejor-caja` para calcular
`(mejor-caja bombones limite)`, contando la primera llamada, como en la sección 3.10. El bloque trae
`mejor-caja` y todo lo que usa. `(llamadas-de-mejor-caja surtido 10)` es 20. Calcular también las
llamadas para 20, 40 y 60 gramos: ¿cómo crecen con el límite?
:::

[Solución del ejercicio 5-9-07](./soluciones-5-9.md#ejercicio-5-9-07)

::: ejercicio 5-9-08 Romper el cifrado de César
**(2)** El cifrado de César de los ejercicios 2-5-24 y 3-5-37 tiene solo 26 claves, y por eso se
rompe probándolas todas. El ejercicio 3-10-34 lo hizo conociendo el original; aquí no se lo conoce,
y la búsqueda devuelve la lista de éxitos. El bloque trae `cifrada` y `descifrada` (con `minuscula?`,
`corrido` y `corridos`) del ejercicio 3-5-37, `intervalo`, `filtrar` y `alguno?`, `prefijo?` y
`segmento?` del ejercicio 2-8-15, y la lista `palabras-frecuentes`, `("el" "la" "de" "que" "no"
"en")`.

- **A.** Escribir `candidatos`, que recibe un cifrado y devuelve los 26 pares `(k . texto)`, con el
  cifrado descifrado con la clave `k`, para `k` de 0 a 25 en ese orden. `(list-ref (candidatos
  "krod") 3)` es `(3 . "hola")`.
- **B.** Escribir `descifrador`, que recibe un predicado `parece?` sobre cadenas y **devuelve una
  función**: la que recibe un cifrado y da los candidatos cuyo texto cumple `parece?`, en el orden
  de las claves.
- **C.** Con `descifrador`, escribir `descifrador-con-original`, el de quien conoce el texto
  original: `((descifrador-con-original "hola") "krod")` es `((3 . "hola"))`.
- **D.** Escribir `parece-castellano?`, que dice si un texto contiene alguna de
  `palabras-frecuentes` como palabra entera: entre espacios, o al principio o al final del texto.
  Con listas de caracteres: `string-search` no es de R5RS. `(parece-castellano? "papel delante")`
  es `#f`, y `((descifrador parece-castellano?) "de")` es `((0 . "de") (16 . "no"))`.

Los mensajes son de unas pocas palabras, en minúsculas y sin tildes.

<small>Fuentes: FA02-P1-3, FA02-P1-4.</small>
:::

::: predecir 5-9-08 Romper el cifrado de César
**E.** El bloque trae `corrido`, `intervalo` y `filtrar`. Escribir cada pedido como una sola
expresión.
:::

[Solución del ejercicio 5-9-08](./soluciones-5-9.md#ejercicio-5-9-08)

::: ejercicio 5-9-09 Ternas de dígitos
**(2)** La **última diferencia** de una lista de números se obtiene escribiendo debajo de cada par de
vecinos el valor absoluto de su diferencia, y repitiendo con la fila nueva hasta que queda un solo
número: es `hasta-un-numero` del ejercicio 3-6-19. Para la terna `(0 1 3)` las filas son `(1 2)` y
`(1)`, y su última diferencia es 1. El bloque trae `hasta-un-numero`, con `diferencias-absolutas`, y
`intervalo`, `mapeo-aplanado`, `filtrar` y `todos?`.

- **A.** Escribir `ternas-distintas`, la lista de todas las ternas `(x y z)` de elementos distintos
  de una lista sin repetidos, con tres generadores anidados: `x` recorre la lista; `y`, los
  elementos distintos de `x`; `z`, los distintos de `x` y de `y`. El orden de las ternas no importa.
  `(ternas-distintas '(1 2 3))` tiene las 6 ternas, y `(ternas-distintas '(a b))`, ninguna.
- **B.** Escribir `ternas-con-ultima-diferencia`, las ternas de dígitos distintos (del 0 al 9: son
  720) cuya última diferencia es `k`. Con `k` = 1 son 208.
- **C.** Un examen pedía dos ternas con última diferencia 1 que usaran entre las dos seis dígitos
  distintos. Escribir `dos-ternas-disjuntas`, que devuelve la lista `(t u)` de dos ternas de B sin
  dígitos en común, o `#f` si no hay. Se busca en el orden de B: la primera terna `t` que tiene
  alguna terna disjunta después de ella, y la primera de esas `u`.

<small>Fuentes: CS3-fa02-mt2-P1d.</small>
:::

[Solución del ejercicio 5-9-09](./soluciones-5-9.md#ejercicio-5-9-09)

::: ejercicio 5-9-10 Amigo invisible
**(2)** Un grupo sortea el amigo invisible: cada persona le hace un regalo a otra, y nadie se regala
a sí mismo. Un **sorteo** es una permutación de la lista de personas: la persona del lugar `i` le
regala a la del lugar `i` de la permutación. Es válido si nadie queda en su propio lugar; a esas
permutaciones se las llama **desarreglos**. El bloque trae `permutaciones` del ★ 5-9-01, con
`mapeo-aplanado` y `sin-primero`, y `filtrar` y `todos?`. Los grupos de las pruebas tienen de 1 a 6
personas: con 6 hay 720 permutaciones.

- **A.** Escribir `sin-puntos-fijos?`, que dice si la permutación `p` de la lista `l` no deja ningún
  elemento en su lugar. `(sin-puntos-fijos? '(ana beto caro) '(beto caro ana))` es `#t`, y con
  `'(beto ana caro)` es `#f`: Caro se regala a sí misma.
- **B.** Escribir `desarreglos`, los sorteos válidos de una lista de personas, con `permutaciones` y
  `filtrar` (en *How to Design Programs* es `non-same`). El orden no importa. De `'(ana beto caro)`
  hay dos, y de cuatro personas, 9.
- **C.** Escribir `sorteo`, que elige al azar uno de los sorteos válidos con `(aleatorio semilla n)` y
  `list-ref`, y devuelve el par `(sorteo-elegido . semilla-siguiente)`, para poder encadenar otro
  sorteo; si no hay ningún sorteo válido, devuelve `#f` (en el libro es `gift-pick`).

<small>Fuentes: HtDP2e-ej-399.</small>
:::

[Solución del ejercicio 5-9-10](./soluciones-5-9.md#ejercicio-5-9-10)

::: ejercicio 5-9-11 Todos los árboles de expansión
**(2)** Un grafo no dirigido se escribe como en la guía de la cátedra de la sección 4.7: la lista
`(nodos aristas)`, con cada arista `(a b)` una sola vez. Un **árbol de expansión** de un grafo de n
nodos es una lista de n − 1 de sus aristas que une todos los nodos. El ejercicio 5-8-17 encontró el
de menor peso con el algoritmo de Prim; aquí se generan todos y se filtran. El bloque trae, de la
sección 4.7, el paso a lista de adyacencia (`lista-de-adyacencia-no-dirigida`), el recorrido en
profundidad y `conexo?` (del ejercicio 4-7-02), y además `combinaciones`, `filtrar`,
`argumento-minimo`, `arista-peso` y `peso-del-arbol`. Los grafos de las pruebas tienen de 1 a 8
nodos y hasta 11 aristas.

- **A.** Escribir `arbol-de-expansion?`, que dice si la lista de aristas `as` tiene n − 1 aristas y
  une los n nodos de la lista `ns`. `(arbol-de-expansion? '(a b c) '((a b) (b c)))` es `#t`.
- **B.** Escribir `arboles-de-expansion`, todos los árboles de expansión del grafo `g`, generando las
  combinaciones de n − 1 aristas y filtrando. El orden no importa. El cuadrado con una diagonal,
  `'((a b c d) ((a b) (b c) (c d) (d a) (a c)))`, tiene 8.
- **C.** Con `arboles-de-expansion`, escribir `grafo-arbol?`, que dice si el grafo es un árbol (tiene
  exactamente un árbol de expansión: él mismo), y `conexo-por-busqueda?`, que dice si tiene alguno
  (en L-99, `is-tree` e `is-connected`).
- **D.** En un grafo con pesos, cuyas aristas son `(a b peso)`, escribir
  `arbol-de-expansion-mas-liviano`, el árbol de expansión de menor peso, con `argumento-minimo` y
  `peso-del-arbol`. Si hay varios, cualquiera. Comparar con el resultado del ejercicio 5-8-17.

<small>Fuentes: L99-P83.</small>
:::

[Solución del ejercicio 5-9-11](./soluciones-5-9.md#ejercicio-5-9-11)

::: ejercicio 5-9-12 Grafos isomorfos
**(2)** Los grafos no dirigidos se escriben como `(nodos aristas)`, como en el ejercicio 5-9-11, con
cada arista una sola vez y en cualquiera de sus dos sentidos. Dos grafos son **isomorfos** si hay una
correspondencia uno a uno entre sus nodos que lleva las aristas del primero exactamente a las del
segundo: son el mismo grafo con otros nombres o dibujado de otra manera. Una correspondencia se
escribe como una tabla de la sección 3.9, `((a . 1) (b . 2) …)`, que da para cada nodo del primero su
nodo en el segundo. El bloque trae `permutaciones` del ★ 5-9-01, y `filtrar`, `todos?` y `alguno?`.
Los grafos de las pruebas tienen de 1 a 5 nodos: con 5 hay 120 correspondencias.

- **A.** Escribir `misma-arista?`, que dice si dos aristas unen los mismos dos nodos, en cualquier
  sentido, y `mismas-aristas?`, que dice si dos listas de aristas sin repetidas son iguales como
  conjuntos de aristas. `(mismas-aristas? '((a b) (b c)) '((c b) (a b)))` es `#t`.
- **B.** Escribir `renombradas`, las aristas `as` con cada nodo cambiado por el que le da la
  correspondencia `f`. `(renombradas '((a . 1) (b . 2) (c . 3)) '((a b) (c b)))` es
  `((1 2) (3 2))`.
- **C.** Escribir `isomorfismos`, todas las correspondencias que llevan las aristas de `g1` a las de
  `g2`, armando una por cada permutación de los nodos de `g2` (el orden no importa; la lista vacía si
  los grafos tienen distinta cantidad de nodos); `isomorfismo`, la primera de ellas o `#f`, probando
  las permutaciones de a una, en el orden de `permutaciones`; e `isomorfos?`.

<small>Fuentes: L99-P85.</small>
:::

[Solución del ejercicio 5-9-12](./soluciones-5-9.md#ejercicio-5-9-12)

::: ejercicio 5-9-13 Recorrido del caballo
**(2)** Un **recorrido del caballo** en un tablero de `ancho` columnas por `alto` filas es una lista
de todas sus casillas, cada una una sola vez, que empieza en una casilla dada y en la que cada
casilla está a un salto de caballo de la anterior. Las casillas son pares `(columna . fila)`,
numeradas desde 1, como en el ejercicio 5-9-02. Los ocho saltos del caballo, como cambios de
columna y de fila, se prueban en el orden de la lista `desplazamientos-del-caballo`, que trae el
bloque.

- **A.** Escribir `saltos-posibles`, que recibe una casilla, el ancho, el alto y la lista de
  casillas visitadas, y devuelve las casillas a las que el caballo puede saltar: dentro del tablero
  y no visitadas, en el orden de `desplazamientos-del-caballo`. Escribirla con `map` y `filtrar`:
  `(saltos-posibles '(1 . 1) 5 5 '((1 . 1)))` es `((2 . 3) (3 . 2))`.
- **B.** Escribir `recorrido-del-caballo`, que recibe el ancho, el alto y la casilla de inicio, y
  devuelve el primer recorrido que encuentra una búsqueda en profundidad: prueba los saltos posibles
  en orden y vuelve atrás cuando no puede seguir. Si no hay ningún recorrido, devuelve `#f`:
  `(recorrido-del-caballo 3 3 '(1 . 1))` es `#f`.

Las pruebas usan tableros de 5 por 5 o más chicos, y revisan las propiedades del recorrido (largo,
casillas distintas, saltos de caballo), no un recorrido en particular.

<small>Fuentes: L99-P91.</small>
:::

[Solución del ejercicio 5-9-13](./soluciones-5-9.md#ejercicio-5-9-13)

::: ejercicio 5-9-14 Sudoku
**(2)** Un **sudoku** es una grilla (una cuadrícula) de 9 por 9 dividida en nueve bloques de 3 por 3, que se completa
con números del 1 al 9 de manera que ninguno se repita en una fila, en una columna ni en un bloque.
El tablero es la lista de sus 81 números, fila por fila, con 0 en las casillas vacías. La posición
de una casilla en la lista, de 0 a 80, da su fila, `(quotient posicion 9)`, y su columna,
`(remainder posicion 9)`, las dos desde 0.

- **A.** Escribir `candidatos`, que recibe un tablero y la posición de una casilla vacía, y devuelve
  los números del 1 al 9 que se pueden poner en ella: los que no están en su fila, en su columna ni
  en su bloque, de menor a mayor. Escribirla con `filtrar`:
  `(candidatos sudoku-con-dos-soluciones 6)` es `(3 5)`.
- **B.** Escribir `primera-vacia`, la posición de la primera casilla vacía del tablero, o `#f` si no
  hay ninguna: `(primera-vacia sudoku-facil)` es `2`.
- **C.** Escribir `soluciones-del-sudoku`, la **lista de éxitos**: todos los tableros completos que
  se obtienen llenando las casillas vacías. Si no hay ninguna vacía, el tablero es la única solución;
  si no, se prueba cada candidato en la primera vacía y se buscan las soluciones del tablero que
  queda: `(length (soluciones-del-sudoku sudoku-con-dos-soluciones))` es `2`.

El bloque trae cuatro tableros (uno resuelto y tres con seis casillas vacías cada uno, para que la
búsqueda termine enseguida en el navegador) y `reemplazado-en`, del ejercicio 3-2-12.

<small>Fuentes: L99-P97.</small>
:::

[Solución del ejercicio 5-9-14](./soluciones-5-9.md#ejercicio-5-9-14)

::: ejercicio 5-9-15 Uno o más, separados
**(2)** Muchas gramáticas tienen listas de cosas separadas por algo: números separados por comas,
nombres separados por puntos, instrucciones separadas por punto y coma. MacLennan propone un
operador para eso, que escribe `D || E`: una o más secuencias de `E` separadas por secuencias de `D`.
El bloque trae los reconocedores y combinadores del ejercicio 5-9-30, con `digito` y `numeral`.

- **A.** Escribir `separados`, que recibe dos reconocedores `e` y `d` y devuelve el reconocedor de
  una o más secuencias de `e` separadas por secuencias de `d`.
  `((separados (terminal 'x) (terminal 'y)) '(x y x z))` tiene los restos `(y x z)` y `(z)`.
- **B.** Escribir `lista-de-numerales`, el reconocedor de numerales separados por comas, sobre
  listas de caracteres sin espacios: reconoce `12,7,300` y `5`, pero no `1,,2` ni `1,`.
- **C.** Escribir `lista-entre-corchetes`: un `[`, después una lista de numerales o nada, y un `]`.
  Reconoce `[]` y `[4,15]`, pero no `[,]`.

Las entradas de las pruebas tienen a lo sumo ocho elementos.

<small>Fuentes: ML-7.15.</small>
:::

[Solución del ejercicio 5-9-15](./soluciones-5-9.md#ejercicio-5-9-15)

::: ejercicio 5-9-16 Nombres de ruta
**(2)** En los sistemas tipo Unix, un archivo se nombra por su **ruta**: `/usr/local/bin` empieza
en la raíz, `/`, y baja por los directorios `usr` y `local` hasta `bin`; `docs/notas` es
**relativa**, porque empieza en el directorio actual. Aquí una ruta es una lista de símbolos, con el
símbolo `/` como barra: `/usr/local/bin` se escribe `(/ usr / local / bin)`. El bloque trae los
reconocedores y combinadores del ejercicio 5-9-30.

- **A.** Escribir `elemento-que`, que recibe un predicado `p` y devuelve el reconocedor de un solo
  elemento que cumple `p`: `((elemento-que number?) '(3 a))` es `((a))`.
- **B.** Escribir `nombre`, el reconocedor de un símbolo distinto de `/`.
- **C.** Escribir `ruta-absoluta`, que reconoce la raíz sola, `(/)`, o una o más veces una barra
  seguida de un nombre; `ruta-relativa`, uno o más nombres separados por barras; y `ruta`, una de
  las dos. Ninguna termina en barra, salvo la raíz.

Las rutas de las pruebas tienen a lo sumo seis elementos.

<small>Fuentes: ML-7.18.</small>
:::

[Solución del ejercicio 5-9-16](./soluciones-5-9.md#ejercicio-5-9-16)

::: ejercicio 5-9-17 Identificadores
**(2)** En muchos lenguajes de programación, un identificador es una letra seguida de cero o más
letras o dígitos, pero no puede ser una **palabra reservada**, como `si` o `mientras`. Aquí la
entrada es una lista de caracteres, como `(string->list "x2")`. El bloque trae los reconocedores y
combinadores del ejercicio 5-9-30, `elemento-que` del 5-9-16, `filtrar`, `primeros` y la lista
`reservadas`, con `si`, `sino`, `mientras` y `fin` como listas de caracteres.

- **A.** Escribir `nombre-alfanumerico`, que reconoce una letra seguida de cero o más letras o
  dígitos, con `char-alphabetic?` y `char-numeric?`.
- **B.** Escribir `consumido`, que recibe una entrada y uno de los restos que le dejó un reconocedor,
  y devuelve lo que el reconocedor consumió: `(consumido '(a b c d) '(c d))` es `(a b)`.
- **C.** Escribir `restringido`, que recibe un reconocedor `r` y una lista de secuencias
  prohibidas, y devuelve el reconocedor que da los restos de `r` salvo aquellos en que lo consumido
  es una de las prohibidas.
- **D.** Escribir `identificador`, un nombre alfanumérico que no es una palabra reservada: reconoce
  `sinos` y `fin2`, pero no `sino`.

Las entradas de las pruebas tienen a lo sumo ocho caracteres.

<small>Fuentes: ML-7.19.</small>
:::

[Solución del ejercicio 5-9-17](./soluciones-5-9.md#ejercicio-5-9-17)

## Dificultad (3)

::: ejercicio 5-9-18 n reinas sobre un tablero empezado
**(3)** Un tablero de n por n ya tiene algunas **reinas puestas**, que no se amenazan entre sí, y
algunas **casillas prohibidas**, donde no se puede poner ninguna. Se trata de completar las n reinas.
Las casillas y el tablero de casillas libres son los del ejercicio 5-9-03, y el bloque trae
`amenaza?`, `tablero-inicial` y `tablero-con-reina`.

- **A.** Escribir `tablero-empezado`, que recibe `n`, las reinas puestas y las casillas prohibidas, y
  devuelve el tablero de casillas libres: sin las casillas que las reinas amenazan (ni las suyas) y
  sin las prohibidas, en el orden de `tablero-inicial`.
  `(tablero-empezado 4 '((1 . 1)) '((2 . 4)))` es `((2 . 3) (3 . 2) (3 . 4) (4 . 2) (4 . 3))`.
- **B.** Escribir `todas-las-completadas`, la **lista de éxitos**: todas las maneras de completar
  las n reinas, cada una como la lista de sus n casillas, las puestas incluidas. Cada columna lleva
  una reina, así que la siguiente va en la columna de la primera casilla libre (si esa columna no
  tuviera ninguna, no habría solución), y se prueban las casillas libres de esa columna, de la fila
  1 a la n. `(length (todas-las-completadas 6 '() '()))` es `4`.
- **C.** Escribir `reinas-completadas`, que devuelve la primera solución, en el orden de B, o `#f` si
  no hay ninguna, **sin armar la lista de todas**: prueba cada candidata en orden y se detiene en la
  primera que lleva a una solución. `(reinas-completadas 4 '((1 . 1)) '())` es `#f`.

En HtDP, la búsqueda se llama `place-queens`; aquí se nombra por lo que devuelve. Las pruebas usan
tableros de 4 por 4 a 6 por 6.

<small>Fuentes: HtDP2e-ej-482, HtDP1e-ext-14.</small>
:::

[Solución del ejercicio 5-9-18](./soluciones-5-9.md#ejercicio-5-9-18)

::: ejercicio 5-9-19 Particiones acotadas
**(3)** El bloque trae `particiones` del ejercicio 5-9-06, con `antepuesto-a-cada-una`, y `filtrar`.
Los resultados van en el orden de `particiones`: de la partición con la parte más grande a la de la
más chica.

- **A.** Escribir `particiones-acotadas`, que recibe `n`, `k` y `m`, y devuelve las particiones de
  `n` con **a lo sumo `k` partes**, cada una **no mayor que `m`**. `(particiones-acotadas 6 2 4)` es
  `((4 2) (3 3))`: 6 con una sola parte no puede ser, porque 6 pasa de 4.
- **B.** Escribir `particiones-sin-consecutivos`, las particiones de `n` en las que no hay dos
  partes que difieran en 1; una misma parte puede repetirse. `(particiones-sin-consecutivos 5)` es
  `((5) (4 1) (3 1 1) (1 1 1 1 1))`: `(3 2)`, `(2 2 1)` y `(2 1 1 1)` quedan afuera.

Primero, generar y filtrar; después, si se quiere, controlar las condiciones mientras se generan. Las
pruebas usan números de hasta 12.

<small>Fuentes: PY-mb-proj.list-partitions, PY-sp15-proj4.list-partitions.</small>
:::

[Solución del ejercicio 5-9-19](./soluciones-5-9.md#ejercicio-5-9-19)

::: ejercicio 5-9-20 Subsecuencia creciente más larga
**(3)** Una **subsecuencia** de una lista se obtiene quitándole algunos elementos, ninguno o todos,
sin cambiar el orden de los que quedan: `(1 5 6)` es una subsecuencia de `(3 1 4 1 5 9 2 6)`, y
`(5 1)` no lo es. Es **creciente** si cada elemento es estrictamente mayor que el anterior. El bloque
trae `filtrar`, `seccion-izquierda` y `argumento-maximo`.

- **A.** Escribir `mayores-que`, que recibe un número `x` y una lista, y devuelve los elementos de la
  lista mayores que `x`, en su orden, con `filtrar` y una sección, sin recursión propia.
  `(mayores-que 4 '(7 2 5 4 9))` es `(7 5 9)`.
- **B.** Escribir `subsecuencia-creciente-maxima`, que devuelve una subsecuencia creciente de la
  lista del mayor largo posible; si hay varias, cualquiera. Para cada lista no vacía hay dos
  posibilidades, como en `mejor-caja` del ejemplo 5-9-mochila: la subsecuencia usa el primero, y
  entonces lo que sigue sale de los mayores que él, o lo descarta. Se elige la más larga con
  `argumento-maximo`. `(subsecuencia-creciente-maxima '(10 1 2 11 3 4))` es `(1 2 3 4)`.

Las pruebas usan listas de hasta 12 números.

<small>Fuentes: PY-fa19-hw07.lis.</small>
:::

[Solución del ejercicio 5-9-20](./soluciones-5-9.md#ejercicio-5-9-20)

::: ejercicio 5-9-21 Subsecuencia común y distancia de edición
**(3)** Una **subsecuencia** de una lista se obtiene quitándole algunos elementos sin cambiar el
orden de los que quedan, como en el ejercicio 5-9-20. Las listas de este ejercicio son de símbolos, y
el bloque trae `argumento-maximo`.

- **A.** Escribir `subsecuencia?`, que dice si `s` es una subsecuencia de `l`:
  `(subsecuencia? '(m t e) '(m a t e))` es `#t`, y `(subsecuencia? '(t m) '(m a t e))`, `#f`.
- **B.** Escribir `subsecuencia-comun-maxima`, que recibe dos listas y devuelve una lista que es
  subsecuencia de las dos, del mayor largo posible; si hay varias, cualquiera.
  `(subsecuencia-comun-maxima '(m a t e) '(t o m a t e))` es `(m a t e)`.
- **C.** Para convertir una lista en otra se puede, en cada paso, **insertar** un elemento, **borrar**
  uno o **reemplazar** uno por otro. Escribir `distancia-de-edicion`, la menor cantidad de pasos que
  convierten la primera lista en la segunda: de `(c a s a)` a `(m a s a)` hay 1 (un reemplazo), y de
  `(k i t t e n)` a `(s i t t i n g)`, 3. *Concrete Abstractions* la llama `changes`.

Antes de escribir B y C, dibujar el árbol de llamadas para dos listas de dos elementos. Las pruebas
usan listas de hasta 7 elementos: la recursión en árbol es exponencial.

<small>Fuentes: CS017-F17-Lab05, CA-ej-changes.</small>
:::

[Solución del ejercicio 5-9-21](./soluciones-5-9.md#ejercicio-5-9-21)

::: ejercicio 5-9-22 Formatear un párrafo
**(3)** Un párrafo es una lista de palabras, cada una una cadena, y se parte en líneas de un ancho
máximo: en cada línea las palabras van separadas por un espacio, y ninguna línea pasa del ancho. El
**espacio sobrante** de una línea es el ancho menos lo que ocupa, y su **costo**, el cubo del
sobrante. El costo de un formateo es la suma de los costos de sus líneas, **salvo la última**, que
puede quedar corta sin costo. El mejor formateo es el de menor costo: con ancho 6, el párrafo
`("aaa" "bb" "cc" "ddddd")` queda mejor como `aaa` / `bb cc` / `ddddd` (costo 27 + 1) que llenando la
primera línea, `aaa bb` / `cc` / `ddddd` (costo 0 + 64).

El bloque trae `en-lineas` del ejercicio 3-3-20, que reparte las palabras según cuántas lleva cada
línea; `intervalo`, `alguno?` y `argumento-minimo`; y un registro `formateo`, hecho con
`crea-formateo`, que guarda la lista de cuántas palabras lleva cada línea (`formateo-cantidades`) y
el costo (`formateo-costo`).

- **A.** Escribir `largo-de-linea`, cuánto ocupa una línea con esas palabras, y `costo-de-linea`, que
  recibe además el ancho y devuelve el cubo del sobrante. `(largo-de-linea '("el" "mate" "frio"))` es
  12.
- **B.** Escribir `cuantas-entran`, cuántas palabras, desde la primera, entran en una línea del ancho
  dado.
- **C.** Escribir `mejor-formateo`, que devuelve el formateo de menor costo. Si todas las palabras
  entran en una línea, esa es la mejor, con costo 0. Si no, se prueba poner en la primera línea `k`
  palabras, con `k` de 1 a `cuantas-entran`, seguidas del mejor formateo de las que quedan, y se elige
  el de menor costo con `argumento-minimo`; en un empate, el de menor `k`. Se supone que hay al menos
  una palabra y que ninguna es más ancha que la línea.
- **D.** Escribir `parrafo-formateado`, la lista de las líneas, cada una la lista de sus palabras,
  repartidas con `en-lineas`. Sin palabras no hay líneas; si alguna palabra es más ancha que la línea,
  devuelve el símbolo `imposible`.
- **E.** Escribir `llamadas-de-mejor-formateo`, cuántas veces se llama a `mejor-formateo` para
  formatear las palabras, contando la primera llamada, como en la sección 3.10. ¿Cómo crece la cuenta
  al agregar palabras?

Las pruebas usan párrafos de hasta 11 palabras.

<small>Fuentes: CA-ej-format-paragraph, CA-12.25.</small>
:::

[Solución del ejercicio 5-9-22](./soluciones-5-9.md#ejercicio-5-9-22)

::: ejercicio 5-9-23 Es satisfacible
**(3)** Una fórmula lógica de `n` variables es una función de `n` argumentos booleanos, como en el
ejercicio 5-5-02, y es **satisfacible** si alguna asignación de valores a sus variables la hace
verdadera. El bloque trae `no`, `y`, `o`, `asignaciones` del ejercicio 5-5-02 (todas las listas de
`n` booleanos, con `#t` antes que `#f` en cada lugar), `alguno?`, `todos?` y `filtrar`. En las
pruebas, `n` va de 0 a 5: a lo sumo 32 asignaciones.

- **A.** Escribir `satisfacible?`, que recibe `n` y `f` y dice si `f` es verdadera en alguna
  asignación, con `alguno?` y `apply`. `(satisfacible? 2 (lambda (p q) (y p (no p))))` es `#f`.
- **B.** Escribir `modelos`, la lista de éxitos: las asignaciones que hacen verdadera a `f`, en el
  orden de `asignaciones`. `(modelos 2 o)` es `((#t #t) (#t #f) (#f #t))`.
- **C.** Escribir `tautologia?`, que dice si `f` es verdadera en todas las asignaciones, sin `todos?`
  y sin recorrer `asignaciones`: con `satisfacible?` y la negación de `f`.
- **D.** Escribir `equivalentes?`, que recibe `n` y dos fórmulas `f` y `g` de `n` variables y dice si
  dan el mismo valor en cada asignación, también con `satisfacible?`.

<small>Fuentes: CS3-sp94-f-P8.</small>
:::

[Solución del ejercicio 5-9-23](./soluciones-5-9.md#ejercicio-5-9-23)

::: ejercicio 5-9-24 Descifrar con un diccionario
**(3)** En un cifrado por **sustitución** cada letra se cambia siempre por la misma otra letra, y dos
letras distintas nunca se cambian por la misma. Las claves posibles son $26!$, demasiadas para
probarlas como en el ejercicio 5-9-08; pero si se sabe que el mensaje está hecho de palabras de un
diccionario, se lo puede leer palabra por palabra. Un mensaje cifrado es una lista de palabras, cadenas
en minúsculas, y una sustitución conocida en parte es una tabla de la sección 3.9 que lleva cada letra
cifrada (un carácter) a su letra clara. El bloque trae `mapeo-aplanado`, `filtrar`, `valor-de` y
`extendida`, y un `diccionario` de 14 palabras; los mensajes de las pruebas tienen hasta 4 palabras.

- **A.** Escribir `tabla-ajustada`, que recibe una palabra cifrada, una clara del mismo largo y una
  tabla, y devuelve la tabla extendida para que cada letra de la cifrada lleve a la letra de la clara
  en el mismo lugar; o `#f` si una letra cifrada ya lleva a otra letra clara, o si una letra clara ya
  es la imagen de otra letra cifrada. `(tabla-ajustada "aba" "ela" '())` es `#f`.
- **B.** Escribir `sustituciones`, que recibe un mensaje cifrado y el diccionario y devuelve la lista
  de éxitos: las tablas con las que cada palabra del mensaje se lee como una palabra del diccionario.
  Se prueba, para la primera palabra cifrada, cada palabra del diccionario de su largo que se pueda
  ajustar a la tabla armada hasta ahí, y se sigue con la tabla ajustada; las que no se pueden ajustar
  cortan la búsqueda en el acto.
- **C.** Escribir `lecturas`, los mensajes claros, uno por cada tabla de `sustituciones`.
  `(lecturas '("sq" "dqk") diccionario)` es `(("la" "mar") ("la" "pan"))`.

<small>Fuentes: FA02-P1-15.</small>
:::

[Solución del ejercicio 5-9-24](./soluciones-5-9.md#ejercicio-5-9-24)

::: ejercicio 5-9-25 Misioneros y caníbales
**(3)** El ejercicio 4-7-13 resolvió el acertijo de tres misioneros y tres caníbales con un bote de
dos lugares, y encontró **una** solución. Aquí el acertijo tiene `n` misioneros, `n` caníbales y un
bote de `b` lugares, y se buscan **todas** las soluciones más cortas. Un estado es el del ejercicio
4-7-13: cuántos misioneros y cuántos caníbales hay en la orilla izquierda, y en qué orilla está el
bote, `izq` o `der`; el bloque trae su constructor y sus selectores, `intervalo`, `mapeo-aplanado` y
`filtrar`.

- **A.** Escribir `viajes`, los pares `(misioneros . canibales)` que puede llevar un bote de `b`
  lugares (al menos uno y a lo sumo `b`), generando con `mapeo-aplanado` e `intervalo` todos los
  pares de 0 a `b` y filtrando; con los misioneros de menor a mayor y, para cada cantidad de
  misioneros, los caníbales de menor a mayor. `(viajes 2)` es `((0 . 1) (0 . 2) (1 . 0) (1 . 1) (2 .
  0))`.
- **B.** Escribir `estados-siguientes`, que recibe `n` y `b` y **devuelve una función**: la que lleva
  un estado a los estados a los que se pasa con cada viaje del bote, en el orden de `viajes`,
  quitando con `filtrar` los que no son válidos (una cantidad fuera de 0 a `n`, o una orilla con
  misioneros en minoría frente a los caníbales).
- **C.** Escribir `soluciones-mas-cortas`, la búsqueda por niveles para cualquier acertijo: recibe el
  estado inicial, la función de los siguientes y un predicado `final?`, y devuelve todos los caminos
  (listas de estados, del inicial al final) con la menor cantidad de pasos, o la lista vacía si no hay
  ninguno. Un estado alcanzado en un nivel anterior no se vuelve a visitar.
- **D.** Escribir `travesias`, las soluciones del acertijo de `n` y `n` con un bote de `b`, que
  terminan con todos en la orilla derecha. `(length (travesias 3 2))` es 4, de 11 viajes cada una.

En las pruebas, `n` llega a 4 y `b` a 3: a lo sumo 32 soluciones.

<small>Fuentes: HtDP1e-ext-16, COMP210-S03-HW10, CS017-F07-HW8.</small>
:::

[Solución del ejercicio 5-9-25](./soluciones-5-9.md#ejercicio-5-9-25)

::: ejercicio 5-9-26 Salir de un laberinto
**(3)** Un laberinto es una lista de cadenas del mismo largo, una por fila: `#` es una pared y `.`, un
pasillo. Una casilla es un par `(fila . columna)`, contando desde 0, y se sale del laberinto llegando a
un pasillo del borde. El bloque trae `filtrar`, el constructor y los selectores de las casillas,
`en-el-borde?` y el laberinto de 5 por 5 de abajo; los de las pruebas van de 5 por 5 a 7 por 7.

```scheme sin-ejecutar
(define laberinto-chico
  '("#####"
    "#...#"
    "#.#.#"
    "#.#.."
    "#####"))
```

- **A.** Escribir `libre?`, que dice si una casilla está dentro del laberinto y es un pasillo.
- **B.** Escribir `vecinas`, las casillas libres de al lado de una casilla, con `map` o `list` y
  `filtrar`, en el orden arriba, abajo, izquierda, derecha. `(vecinas laberinto-chico '(1 . 1))` es
  `((2 . 1) (1 . 2))`.
- **C.** Escribir `camino-de-salida`, un camino de casillas libres, cada una al lado de la anterior,
  desde el inicio hasta una casilla del borde, sin pasar dos veces por la misma; `#f` si no hay
  ninguno. Las vecinas se prueban en el orden de `vecinas`, y la primera que lleva a la salida da el
  camino; si el inicio ya está en el borde, el camino es solo el inicio. `(camino-de-salida
  laberinto-chico '(1 . 1))` es `((1 . 1) (1 . 2) (1 . 3) (2 . 3) (3 . 3) (3 . 4))`.
- **D.** Escribir `hay-salida?`, que dice si hay un camino de salida.

<small>Fuentes: COMP210-S03-Ex3-4.</small>
:::

[Solución del ejercicio 5-9-26](./soluciones-5-9.md#ejercicio-5-9-26)

::: ejercicio 5-9-27 Solitario de clavijas
**(3)** El **solitario de clavijas** se juega aquí en un tablero triangular de 10 agujeros, en cuatro
filas, numerados así:

```text
      0
     1 2
    3 4 5
   6 7 8 9
```

Un **estado** es la lista de los agujeros que tienen clavija, en cualquier orden. Un **salto** es la
terna `(desde sobre hasta)`: la clavija de `desde` salta por encima de la de `sobre`, que se saca del
tablero, y cae en `hasta`, que tiene que estar vacío. Los tres agujeros están seguidos y en línea
recta: son las líneas de `lineas-del-triangulo`, que trae el bloque, en un sentido o en el otro. Se
gana cuando queda una sola clavija.

- **A.** Definir `saltos-del-tablero`, la lista de los 18 saltos del tablero: primero cada línea como
  está, después cada línea al revés, en el mismo orden. Es una lista, no una función.
- **B.** Escribir `saltos-validos`, los saltos que se pueden hacer en un estado, en el orden de
  `saltos-del-tablero`, con `filtrar`: `(saltos-validos '(1 3))` es `((1 3 6) (3 1 0))`.
- **C.** Escribir `despues-del-salto`, el estado que queda después de un salto válido:
  `(despues-del-salto '(1 3) '(1 3 6))` es `(6)`.
- **D.** Escribir `soluciones-del-solitario`, la **lista de éxitos**: todas las secuencias de saltos
  que dejan una sola clavija, con `mapeo-aplanado`:
  `(soluciones-del-solitario '(1 3))` es `(((1 3 6)) ((3 1 0)))`.

Las pruebas usan estados a mitad de partida y el tablero lleno con un agujero vacío, cuyo árbol de
partidas tiene unos cientos de estados.

<small>Fuentes: HtDP1e-ext-17.</small>
:::

[Solución del ejercicio 5-9-27](./soluciones-5-9.md#ejercicio-5-9-27)

::: ejercicio 5-9-28 Asignar aulas
**(3)** Un día de clases tiene módulos horarios fijos: `mod1`, `mod2`, … Cada cursada (el dictado de una materia para un grupo de estudiantes)
tiene sus inscriptos y su módulo, y cada aula, su capacidad. Una **distribución** da a cada cursada un
aula con lugar para todos sus inscriptos, sin que dos cursadas del mismo módulo compartan aula; se
escribe como la lista de los pares `(cursada . aula)`, con sus nombres, en el orden de las cursadas.
La guía de la cátedra pide `asignar`, que devuelve una sola distribución y supone que hay alguna; aquí
se buscan todas. El bloque trae los registros `crea-cursada` (nombre, inscriptos, módulo) y `crea-aula`
(nombre, capacidad) con sus selectores, `mapeo-aplanado`, `argumento-minimo` del ejercicio 5-2-08,
`filtrar`, y los datos de abajo; las pruebas tienen hasta 4 cursadas y 3 aulas.

| Cursada | Inscriptos | Módulo | | Aula | Capacidad |
|---|---|---|---|---|---|
| `algebra` | 35 | `mod1` | | `a101` | 40 |
| `fisica` | 20 | `mod1` | | `a102` | 25 |
| `quimica` | 12 | `mod2` | | `lab` | 15 |
| `sistemas` | 22 | `mod2` | | | |

- **A.** Escribir `aula-adecuada?`, que recibe una cursada, un aula y la lista `ocupadas` de los pares
  `(modulo . aula)` ya usados, y dice si el aula alcanza para la cursada y está libre en su módulo.
- **B.** Escribir `distribuciones`, la lista de éxitos: todas las distribuciones, probando para cada
  cursada las aulas en el orden de la lista. Con los datos de arriba son cuatro.
- **C.** Escribir `distribucion-ajustada`, la distribución con menos asientos vacíos (en un empate, la
  primera), con `argumento-minimo`; `#f` si no hay ninguna.

<small>Fuentes: FRSF-guia2-ej25.</small>
:::

[Solución del ejercicio 5-9-28](./soluciones-5-9.md#ejercicio-5-9-28)

::: ejercicio 5-9-29 Minimax
**(3)** En el juego de dos montones del ejemplo
[5-1-estrategias-de-nim](./seccion-5-1.md), cada turno saca una o más fichas de un montón, y gana
quien saca la última. Las estrategias del ejemplo eligen sin mirar adelante; esta mira todas las
partidas posibles. El **valor** de un estado, para el jugador al que le toca jugar, es 1 si puede ganar
juegue lo que juegue el otro, y −1 si no. El bloque trae la interfaz del juego (`crea-estado`,
`fichas-en`, `terminado?`, `crea-jugada`, `estado-siguiente`…), `intervalo`, `mapeo-aplanado` y
`argumento-maximo` del ejemplo 5-9-mochila. En las pruebas, los montones tienen hasta 3 y 4 fichas.

- **A.** Escribir `jugadas-posibles`, todas las jugadas de un estado: primero las del montón 1 y
  después las del 2, cada una de 1 ficha en adelante, con `mapeo-aplanado`. `(jugadas-posibles
  (crea-estado 1 2))` es `((jugada 1 1) (jugada 1 2) (jugada 2 2))`.
- **B.** Escribir `valor`. En un estado terminado, el que tiene que jugar ya perdió: el otro sacó la
  última ficha. Si no, el valor de cada jugada, con `map`, es el opuesto del valor del estado
  siguiente, que se mide para el otro jugador, y el valor del estado es el mayor de ellos.
  `(valor (crea-estado 1 1))` es −1.
- **C.** Escribir `estrategia-minimax`, una estrategia como las del ejemplo: recibe un estado no
  terminado y devuelve la jugada de mayor valor (en un empate, la primera), con `argumento-maximo`.
  `(estrategia-minimax (crea-estado 1 2))` es `(jugada 1 2)`.

<small>Fuentes: COMP210-S03-Lab14, CS017-F07-Lab09, CS017-F17-Lab11, WFM-ej-minimax.</small>
:::

[Solución del ejercicio 5-9-29](./soluciones-5-9.md#ejercicio-5-9-29)

::: ejercicio 5-9-30 Gramáticas reconocedoras
**(3)** Un **lenguaje** es un conjunto de secuencias: el de los numerales decimales tiene `(1)`,
`(4 2)`, `(9 0 7)` y muchas más. Como un lenguaje suele ser infinito, para saber si una entrada le
pertenece no se lo genera: se la **reconoce**. Un **reconocedor** recibe una lista de entrada y
devuelve la lista de los **restos** que pueden quedar después de reconocer, al principio de la
entrada, una secuencia del lenguaje. Es la lista de éxitos de esta sección: vacía si no reconoce
nada, y con varios restos si hay varias maneras de reconocer. En las firmas, `reconocedor` abrevia
`((lista-de a) -> (lista-de (lista-de a)))`.

- **A.** Escribir los reconocedores básicos y los combinadores, que arman reconocedores nuevos con
  otros:
  - `palabra-vacia`, el reconocedor de la secuencia vacía, que no consume nada:
    `(palabra-vacia '(a b))` es `((a b))`;
  - `terminal`, que recibe un elemento `s` y devuelve el reconocedor de la secuencia `(s)`:
    `((terminal 'a) '(a b))` es `((b))`, y `((terminal 'a) '(b))`, `()`;
  - `secuencia`, lo de `r1` seguido de lo de `r2`, con `mapeo-aplanado`:
    `((secuencia (terminal 'a) (terminal 'b)) '(a b c))` es `((c))`;
  - `alternativa`, lo de `r1` o lo de `r2`: primero los restos de `r1` y después los de `r2`;
  - `clausura`, cero o más veces lo de `r`, y `clausura-positiva`, una o más veces:
    `((clausura (terminal 'a)) '(a a b))` tiene los restos `(a a b)`, `(a b)` y `(b)`, en
    cualquier orden. Se supone que `r` no reconoce la secuencia vacía;
  - `reconocida?`, que decide si `r` reconoce la entrada entera.
- **B.** Con ellos, sobre listas de caracteres sin espacios, como `(string->list "2*(31+4)")`, la
  gramática de las expresiones con `+`, `*` y paréntesis: `numeral`, uno o más dígitos; `factor`, un
  numeral o una expresión entre paréntesis; `termino`, un factor seguido de cero o más «`*`
  factor»; y `expresion`, un término seguido de cero o más «`+` término». `digito` ya está escrito.
  `factor` se define antes que `expresion`, que todavía no existe: probar qué pasa si se la nombra
  directamente, y resolverlo como en el ejemplo [5-8-map-como-ecuacion](./seccion-5-8.md).

Las entradas de las pruebas tienen a lo sumo diez elementos.

<small>Fuentes: ML-7-ej3, ML-7.12, ML-7.6.</small>
:::

[Solución del ejercicio 5-9-30](./soluciones-5-9.md#ejercicio-5-9-30)

::: ejercicio 5-9-31 Recursión por izquierda y por derecha
**(3)** Las gramáticas suelen definir las cadenas de operaciones por recursión. Una resta
encadenada como `12-3-4` es otra resta encadenada, un `-` y un numeral, o un numeral solo:
`R = R - N | N`, una definición **recursiva por izquierda**, porque `R` aparece al
principio de su propia regla. Una potencia encadenada como `2^3^2` es un numeral, un `^` y otra
potencia, o un numeral solo: `P = N ^ P | N`, **recursiva por derecha**. El bloque
trae los reconocedores y combinadores del ejercicio 5-9-30, con `digito` y `numeral`.

- **A.** Escribir `recursiva-por-izquierda`, que recibe los reconocedores `base` y `sufijo` y
  devuelve el reconocedor del lenguaje $S = S\ \mathit{sufijo} \mid \mathit{base}$, sin llamarse a
  sí mismo: `((recursiva-por-izquierda (terminal 'a) (terminal 'b)) '(a b c))` tiene los restos
  `(b c)` y `(c)`.
- **B.** Escribir `recursiva-por-derecha`, que recibe `prefijo` y `base` y devuelve el reconocedor
  de $S = \mathit{prefijo}\ S \mid \mathit{base}$:
  `((recursiva-por-derecha (terminal 'a) (terminal 'b)) '(a a b))` es `(())`.
- **C.** Con ellas, escribir `resta-encadenada` y `potencia-encadenada`, sobre listas de caracteres
  sin espacios.

Las entradas de las pruebas tienen a lo sumo seis elementos. Se supone que `sufijo` y `prefijo` no
reconocen la secuencia vacía.

<small>Fuentes: ML-7.13, ML-7.14.</small>
:::

::: predecir 5-9-31 Recursión por izquierda y por derecha
**(3)** **D.** El bloque de la tabla escribe las reglas de la resta y de la potencia tal como están,
como funciones que se llaman a sí mismas: `resta-directa`, la misma con la base primero
(`resta-base-primero`) y `potencia-directa`. Predecir el valor de cada expresión. Las que no
terminan se cortan solas, a los pocos segundos.
:::

[Solución del ejercicio 5-9-31](./soluciones-5-9.md#ejercicio-5-9-31)

::: ejercicio 5-9-32 El costo de reconocer
**(3)** ¿Cuánto trabajo hace un reconocedor? Para contarlo, cada combinador del ejercicio 5-9-30
tiene un **gemelo contado**, con los mismos casos, que devuelve un par: la cantidad de **pasos** y la
lista de restos. Un paso es una aplicación de un terminal: cada vez que se mira el principio de una
entrada. El bloque trae los combinadores de 5-9-30 y dos gemelos ya escritos:
`palabra-vacia-contada`, que no da pasos, y `terminal-contado`, que da uno:
`((terminal-contado 'a) '(a b))` es `(1 (b))`. En las firmas, `contado` abrevia
`((lista-de a) -> (par-de natural (lista-de (lista-de a))))`.

- **A.** Escribir `secuencia-contada` y `alternativa-contada`: los pasos de las partes sumados, y
  los restos como en `secuencia` y `alternativa`.
  `((secuencia-contada (terminal-contado 'a) (terminal-contado 'b)) '(a b c))` es `(2 (c))`.
- **B.** Escribir `clausura-contada` y `clausura-positiva-contada`.
- **C.** Escribir `pasos-segun-largo`, que recibe un reconocedor contado `r`, un elemento `s` y una
  lista de largos, y devuelve la lista de los pasos de `r` con una entrada de `k` copias de `s`,
  para cada `k` de la lista: `(pasos-segun-largo (clausura-contada (terminal-contado 'a)) 'a '(0 1 5))`
  es `(1 2 6)`.

Las entradas de las pruebas tienen a lo sumo ocho elementos.

<small>Fuentes: ML-7.16, ML-7.17.</small>
:::

::: predecir 5-9-32 El costo de reconocer
**(3)** **D.** Con `a` = `(terminal-contado 'a)` y una entrada de `n` letras `a`, que es el peor caso
de estos reconocedores, clasificar el orden de crecimiento de los pasos de cada uno, según `n`.
Calcular algunos valores con `pasos-segun-largo` ayuda.
:::

[Solución del ejercicio 5-9-32](./soluciones-5-9.md#ejercicio-5-9-32)

::: ejercicio 5-9-33 Reconocedores que informan
**(3)** Los reconocedores del ejercicio 5-9-30 dicen que una entrada no pertenece al lenguaje, pero
no por qué: la lista vacía no dice dónde falló. MacLennan propone reconocedores que, al fallar,
informan **qué esperaban y dónde**, y para eso hace falta **cortar la vuelta atrás**: una vez
reconocido un `+`, si no sigue un entero, el error está ahí, y no tiene sentido probar otra manera.
Aquí la entrada es una lista de enteros y símbolos, como `(2 + 3 + 4)`. El bloque trae los
reconocedores y combinadores del ejercicio 5-9-30 y `elemento-que`, del 5-9-16.

- **A.** Escribir `cortado`, que recibe un reconocedor y devuelve el mismo reconocedor con la vuelta
  atrás cortada: se queda con el primer resto, si hay alguno. Su lista de éxitos tiene a lo sumo un
  elemento: `((cortado (clausura (terminal 'a))) '(a a b))` es `((a a b))`.

Un **informante** es una función de la entrada que devuelve `(reconocido resto)` cuando reconoce, o
`(esperaba nombre resto)` cuando falla: qué esperaba, y la entrada que quedaba donde lo esperaba.

- **B.** Escribir `informante`, que recibe un nombre y un reconocedor y devuelve el informante que se
  queda con el primer resto del reconocedor: `((informante 'x (terminal 'x)) '(y))` es
  `(esperaba x (y))`.
- **C.** Escribir `seguido-de`, lo de un informante y después lo de otro, sin vuelta atrás: si el
  primero falla, ese es el error.
- **D.** Escribir `clausura-informante`, cero o más veces lo de un informante: si falla sin haber
  consumido nada, la repetición termina ahí, con éxito; si falla después de consumir algo, el
  resultado es su error.
- **E.** Escribir `diagnostico`, que recibe un informante y una entrada, y devuelve `aceptada` si el
  informante reconoce la entrada entera, `(esperaba nombre en k)` si falla en la posición `k`
  (contando desde 1), y `(esperaba fin en k)` si reconoce un prefijo y sobra algo desde la posición
  `k`.
- **F.** Escribir `suma`, el informante de los enteros separados por el símbolo `+`:
  `(diagnostico suma '(2 + + 3))` es `(esperaba entero en 3)`.

Las entradas de las pruebas tienen a lo sumo cinco elementos.

<small>Fuentes: ML-7.20.</small>
:::

[Solución del ejercicio 5-9-33](./soluciones-5-9.md#ejercicio-5-9-33)

::: ejercicio 5-9-34 Conjetura de Von Koch
**(3)** La **conjetura de Von Koch** dice que los n nodos de cualquier árbol se pueden numerar del 1
al n de modo que las diferencias, en valor absoluto, entre los números de los dos extremos de sus
n − 1 aristas sean todas distintas, es decir, 1, 2, …, n − 1. Nadie lo demostró todavía, pero se
comprobó en todos los árboles que se probaron. Los árboles son n-arios, como en la sección 4.4,
`(valor hijo …)`, con símbolos distintos como valores. Una numeración es una tabla de la sección 3.9,
`((a . 3) (b . 1) …)`. El bloque trae la barrera de los árboles n-arios, `intervalo`, `permutaciones`
del ★ 5-9-01, `filtrar` y `todos-distintos?` del ejercicio 3-8-03. Los árboles de las pruebas tienen
de 1 a 6 nodos: con 6 hay 720 numeraciones posibles.

- **A.** Escribir `nodos-nario`, los valores del árbol en preorden, y `aristas-nario`, sus aristas
  `(padre hijo)`: primero las de la raíz con cada hijo, en el orden de los hijos, y después las de
  cada hijo, en orden. Las dos con `map` y `mapeo-aplanado`, sin recursión mutua.
  `(aristas-nario '(a (b (d) (e)) (c)))` es `((a b) (a c) (b d) (b e))`.
- **B.** Escribir `numeracion-elegante?`, que dice si la numeración `f` da diferencias distintas en
  las aristas `as`.
- **C.** Escribir `numeraciones-elegantes`, todas las numeraciones elegantes de un grafo con nodos
  `ns` y aristas `as`, una por cada permutación de los números del 1 al n (cada número para el nodo
  del mismo lugar de `ns`), en el orden de `permutaciones`. Un camino de cuatro nodos tiene 4; un
  triángulo, ninguna.
- **D.** Escribir `numeracion-de-von-koch`, una numeración elegante del árbol `a`: la primera de C, o
  `#f` si no tiene ninguna.

<small>Fuentes: L99-P92.</small>
:::

[Solución del ejercicio 5-9-34](./soluciones-5-9.md#ejercicio-5-9-34)

::: ejercicio 5-9-35 Acertijo aritmético
**(3)** Dados unos números en un orden, hay que poner operadores (`+ - * /`), paréntesis y un signo
igual entre ellos, sin cambiar el orden, para que la ecuación sea cierta. Con `(2 3 5 7 11)`, por
ejemplo, vale 2 − 3 + 5 + 7 = 11. Las expresiones son las de la sección 4.6, en prefija, y una
ecuación es la lista `(= e1 e2)`: `(= (+ (+ (- 2 3) 5) 7) 11)`. El bloque trae la barrera de las
expresiones, `valor-de-operacion` del ejemplo 4-6-valor, la lista `operadores`, `mapeo-aplanado`,
`filtrar` y `valor-o-falso`, el valor de una expresión, que da `#f` en lugar de un error si en algún
lugar se divide por cero. Las listas de las pruebas tienen de 1 a 5 números.

- **A.** Escribir `cortes`, todas las maneras de partir una lista en dos partes no vacías, como pares
  `(izquierda . derecha)`, en orden. `(cortes '(2 3 5))` es `(((2) 3 5) ((2 3) 5))`: el primer par es
  `((2) . (3 5))`, que Scheme escribe `((2) 3 5)`.
- **B.** Escribir `expresiones`, todas las expresiones que tienen como hojas los números de la lista,
  en su orden, con cualquier operador en cada nodo y cualquier manera de poner los paréntesis: para
  cada corte, cada expresión de la izquierda, cada expresión de la derecha y cada operador. De un solo
  número, la lista con ese número. El orden no importa. `(expresiones '(1 2 3))` tiene 32.
- **C.** Escribir `ecuaciones`, todas las ecuaciones ciertas `(= e1 e2)`, con `e1` hecha con los
  números de la izquierda de un corte y `e2` con los de la derecha. Las que dividen por cero se
  descartan. El orden no importa. Con `(2 3 5 7 11)` hay 12.

<small>Fuentes: L99-P93.</small>
:::

[Solución del ejercicio 5-9-35](./soluciones-5-9.md#ejercicio-5-9-35)

::: ejercicio 5-9-36 Grafos k-regulares
**(3)** Un grafo es **k-regular** si todos sus nodos tienen grado k: cada nodo está en exactamente k
aristas. Los grafos son simples (sin aristas de un nodo a sí mismo ni dos aristas entre los mismos
nodos) y se escriben como en el ejercicio 5-9-12, `(nodos aristas)`. Los nodos de un grafo de n nodos
son `(primeros n nodos-disponibles)`, con `nodos-disponibles` = `(a b c d e f g h)`. El bloque trae
`combinaciones` del ejemplo 5-2-combinaciones, `primeros` del ejercicio 3-2-08, `filtrar`, `todos?`,
`alguno?`, y `isomorfos?` del ejercicio 5-9-12 con lo que usa. Los grafos de las pruebas tienen de 3 a
6 nodos.

- **A.** Escribir `aristas-del-completo`, todas las aristas posibles entre los nodos de `ns`, una por
  cada par, en el orden de `ns`: `(aristas-del-completo '(a b c))` es `((a b) (a c) (b c))`. Escribir
  también `grado-en-aristas`, en cuántas aristas de `as` está el nodo `v`.
- **B.** Escribir `grafos-regulares`, todos los grafos k-regulares de n nodos. Como la suma de los
  grados es el doble de la cantidad de aristas, tienen n·k/2 aristas: generar las combinaciones de
  n·k/2 aristas del grafo completo y filtrar. Si n·k es impar, no hay ninguno. El orden no importa.
  De 5 nodos y grado 2 hay 12.
- **C.** Escribir `sin-isomorfos`, que de una lista de grafos deja uno de cada clase de grafos
  isomorfos: el primero de cada clase, en el orden de la lista. Cada grafo se compara con los ya
  guardados, con `isomorfos?`.
- **D.** Escribir `regulares-distintos`, los grafos k-regulares de n nodos sin repetir isomorfos. De
  5 nodos y grado 2 hay uno solo: el ciclo.

<small>Fuentes: L99-P94.</small>
:::

[Solución del ejercicio 5-9-36](./soluciones-5-9.md#ejercicio-5-9-36)

::: ejercicio 5-9-37 Nonogramas
**(3)** Un **nonograma** es una grilla (una cuadrícula) que se pinta a partir de pistas. Cada fila y cada columna tiene
la suya: la lista de los largos de sus tramos de casillas pintadas, en orden, separados por al menos
una casilla sin pintar. La grilla es una lista de cadenas, una por fila, con `#\#` en las casillas
pintadas y `#\.` en las otras: la pista de la fila `"##.#."` es `(2 1)`, y la de `"....."`, `()`.

- **A.** Escribir `filas-posibles`, todas las cadenas de largo `n` que tienen la pista dada, en
  cualquier orden, con `mapeo-aplanado`: el primer tramo empieza después de 0, 1, 2… casillas sin
  pintar, mientras el resto todavía entre. `(filas-posibles '(2 1) 5)` es
  `("##.#." "##..#" ".##.#")`.
- **B.** Escribir `pista-de`, la pista de una cadena: `(pista-de ".#..##")` es `(1 2)`.
- **C.** Escribir `soluciones-del-nonograma`, que recibe las pistas de las filas y las de las
  columnas, y devuelve la **lista de éxitos**: todas las grillas que cumplen las dos. Generar cada
  grilla que toma una fila posible por cada pista de fila, con `producto-de-listas` del ejercicio
  5-2-19, y quedarse con las que cumplen las pistas de columna, que se leen con `transpuesta` del
  ejercicio 5-1-15. `(soluciones-del-nonograma '((1) (3) (1)) '((1) (3) (1)))` es
  `((".#." "###" ".#."))`.

El bloque trae `producto-de-listas` y `transpuesta`. Las pruebas usan grillas de 2 por 2 a 5 por 5,
con a lo sumo 270 grillas candidatas.

<small>Fuentes: L99-P98.</small>
:::

[Solución del ejercicio 5-9-37](./soluciones-5-9.md#ejercicio-5-9-37)

::: ejercicio 5-9-38 Crucigrama
**(3)** La grilla (la cuadrícula) de un crucigrama es una lista de cadenas del mismo largo, una por fila: `.` es una
casilla para una letra y `#`, una casilla negra. Un **lugar** es una tira de dos o más casillas blancas
seguidas, en una fila o en una columna, y se escribe como la lista de sus casillas `(fila . columna)`.
Hay que ubicar una lista de palabras, cada una una vez y todas, de modo que llenen todos los lugares y
coincidan en las casillas donde dos lugares se cruzan. El problema 99 de L-99 lee la grilla y las
palabras de un archivo; aquí son datos del bloque. Las letras ubicadas hasta un momento son una tabla
de la sección 3.9 que lleva cada casilla a su letra. El bloque trae `lugares`, que da los lugares de
una grilla (primero los de las filas y después los de las columnas), `intervalo`, `mapeo-aplanado`,
`sin-primero`, `valor-de`, `extendida` y esta grilla de 6 lugares:

```scheme sin-ejecutar
(define grilla
  '("#...."
    "..#.#"
    "....."
    "#.#.#"))
```

- **A.** Escribir `letras-ajustadas`, que recibe una palabra, un lugar del mismo largo y la tabla de
  letras, y devuelve la tabla con la palabra ubicada en el lugar; o `#f` si choca con una letra ya
  ubicada en alguna de sus casillas.
- **B.** Escribir `grilla-llena`, la grilla con la letra de cada casilla de la tabla; las casillas que
  no están en la tabla quedan como estaban.
- **C.** Escribir `crucigramas`, la lista de éxitos: las grillas llenas que usan todas las palabras,
  cada una una vez. Para cada lugar, en el orden de `lugares`, se prueba cada palabra que queda, del
  mismo largo y que no choque con las letras ya ubicadas. Con las palabras `mano`, `mesa`, `nido`,
  `de`, `do` y `osado`, la única es `("#mano" "de#i#" "osado" "#a#o#")`.

Las grillas de las pruebas tienen hasta 6 lugares, y las listas, hasta 7 palabras.

<small>Fuentes: L99-P99.</small>
:::

[Solución del ejercicio 5-9-38](./soluciones-5-9.md#ejercicio-5-9-38)
