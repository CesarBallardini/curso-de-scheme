---
prev:
  text: "4.6 Expresiones aritméticas"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-6
next:
  text: "Capítulo 5 — Funciones de orden superior"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/
---

# 4.7 Grafos

En un árbol, a cada nodo se llega desde la raíz por un único camino. Muchas redes no son así: las
páginas de un sitio se enlazan unas con otras, a una persona se llega por más de un amigo, y una ruta
puede volver a la ciudad de la que salió. Un **grafo** es un conjunto de nodos unidos por aristas, sin
raíz y sin la condición de que haya un solo camino. Puede tener ciclos: caminos que vuelven a su
punto de partida.

Esta sección representa los grafos con las tablas de la sección 3.9 y los recorre sin entrar en un
ciclo. La idea es una sola, y es la del acumulador de la sección 3.7: la lista de los nodos ya
visitados pasa de una llamada a otra como argumento, y vuelve como resultado. No hace falta
modificar nada: cada llamada recibe lo que se sabe hasta ese momento y devuelve lo que sabe después.
Con eso se escriben dos recorridos, en profundidad y en anchura, se buscan caminos y se encuentra el
más corto en un laberinto.

::: actividad Antes de empezar
Este grafo es **dirigido**: cada arista es una flecha, y se recorre solo en su sentido.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  a -> b
  b -> c
  b -> d
  c -> e
  d -> a
  d -> e
  e -> a
}
```

Responder mirando el dibujo:

1. ¿A qué nodos llega una flecha que sale de `b`? ¿Y de `e`?
2. Escribir un camino de `c` hasta `d`, como la lista de los nodos por los que pasa.
3. Partiendo de `a` y siguiendo siempre la primera flecha (en orden alfabético), ¿se llega alguna vez
   a `d`? ¿Qué pasa si no se anota por dónde se pasó?
4. ¿Cómo se escribiría este grafo como una lista de Scheme?

La pregunta 4 la responde el primer ejemplo, y la 3, «Recorrer en profundidad».
:::

## Un grafo como tabla

Los **nodos** de un grafo se unen con **aristas**. En un grafo dirigido, cada arista va de un nodo a
otro, como las flechas del dibujo; en uno **no dirigido**, una arista une dos nodos en los dos
sentidos, como una amistad. Los **vecinos** de un nodo son aquellos a los que llega una arista que
sale de él. Un **camino** es una lista de nodos en la que cada uno es vecino del anterior, y un
**ciclo** es un camino que vuelve a su primer nodo: en el dibujo, `a`, `b`, `d`, `a`.

Un grafo se puede escribir de dos maneras. La guía de ejercicios de la cátedra lo da como dos listas,
la de los nodos y la de las aristas, cada arista con su origen y su destino:

```scheme sin-ejecutar
((a b c d e)
 ((a b) (b c) (b d) (c e) (d a) (d e) (e a)))
```

La otra es la **lista de adyacencia**: una fila por cada nodo, con el nodo y sus vecinos. Es una
**función finita** de la sección 3.9, que asocia a cada nodo la lista de sus vecinos: la fila
`(b c d)` es el par `(b . (c d))`. Para saber los vecinos de un nodo, se busca su fila con `assq`.
El tipo de las firmas es `grafo`, que abrevia `(tabla-de nodo (lista-de nodo))`.

::: ejemplo 4-7-listas-de-adyacencia un grafo como función finita, y de las aristas a la adyacencia
<small>Fuentes: L99-P80, FRSF-guia2-ej41, HtDP2e-ej-471, L13-ej10, FT98-PS6-T3, CS017-F18-HW11,
DP-ej-puentes.</small>
:::

- **La barrera.** `vecinos` y `nodos` son las dos únicas funciones que saben cómo está escrito el
  grafo. `vecinos` busca la fila del nodo con `assq`, de la sección 1.6, y devuelve su `cdr`, la
  lista de los vecinos. Si el nodo no tiene fila, devuelve la lista vacía: es `(valor-de n g '())`
  de la sección 3.9, con `'()` como valor por omisión. `nodos` toma el primer elemento de cada fila.
  Todo lo que sigue en la sección usa estas dos funciones, y por eso sirve para cualquier otra
  representación que las tenga.
- **Una pregunta de pertenencia.** `arista?` pregunta si `b` está entre los vecinos de `a`. `memq`
  devuelve la cola de la lista que empieza en `b`, o `#f`; el `if` lo convierte en un booleano. En
  la red de la guía, `(arista? 'd 'a red)` es `#t`, y `(arista? 'a 'd red)`, `#f`: la flecha va en un
  solo sentido.
- **De la lista de aristas a la de adyacencia.** Es el problema 80 de L-99, con los datos de la guía.
  `destinos` recorre la lista de aristas y se queda con el segundo elemento de las que salen de `n`:
  es un filtro de la sección 3.5, que además transforma cada elemento que deja. `filas` arma una fila
  por cada nodo. El resultado es igual, con `equal?`, a la red escrita a mano.
- **Un grafo no dirigido.** Las amistades se escriben una vez cada una, pero valen en los dos
  sentidos. En la lista de adyacencia, cada arista aparece dos veces: Ana está en la fila de Bruno, y
  Bruno en la de Ana. `lista-de-adyacencia-no-dirigida` agrega las aristas invertidas, con
  `invertidas`, y arma las filas con la lista doble. El grafo tiene dos partes que no se tocan: de
  Ana no se llega a Eva por ningún camino.

  ```dot
  graph {
    node [shape=ellipse, fontsize=12]
    ana -- bruno
    ana -- carla
    bruno -- dario
    carla -- dario
    eva -- fabio
  }
  ```

- **Un sitio web.** En `paginas`, cada fila es una página y sus enlaces. El grafo es dirigido y tiene
  ciclos: `scheme` enlaza `inicio`, que lleva otra vez a `scheme` por `cursos`. La página `noticias`
  no enlaza ninguna, y aun así tiene su fila, con la lista vacía: así `nodos` la cuenta. Es la
  diferencia entre un nodo sin vecinos y un símbolo que no es un nodo, al que `vecinos` también le
  responde `'()`.
- **La representación que muestra la estructura.** El problema de los puentes de Königsberg, con el
  que Euler empezó la teoría de grafos en 1736, se puede dar como un mapa, como un grafo o como una
  lista de pares de orillas. Las tres dicen lo mismo, pero solo el grafo deja ver lo que importa:
  cuántos puentes llegan a cada orilla. A las cuatro llega una cantidad impar, y por eso no hay paseo
  que cruce cada puente una sola vez. Elegir la representación es parte de resolver el problema.

Para probar una variante: escribir `aristas`, la vuelta, que pasa de la lista de adyacencia a la de
aristas (es la otra mitad del problema 80); agregar a `paginas` un enlace de `noticias` a `inicio` y
ver qué cambia; escribir `vecinos` para la forma de L-99 y de la cátedra, `((a (b)) (b (c d)) …)`,
donde cada fila tiene los vecinos en una lista aparte: cambia una sola palabra, `cdr` por `cadr`, y
todo lo demás sigue igual.

## Recorrer en profundidad

Un árbol n-ario se recorre en preorden con dos funciones, una para el árbol y otra para el bosque de
sus hijos (sección 4.4). La primera idea es recorrer un grafo igual, con los vecinos en lugar de los
hijos:

```scheme sin-ejecutar
(define (recorrido-ingenuo n g)
  (cons n (recorrido-ingenuo-lista (vecinos n g) g)))

(define (recorrido-ingenuo-lista ns g)
  (if (null? ns)
      '()
      (append (recorrido-ingenuo (car ns) g)
              (recorrido-ingenuo-lista (cdr ns) g))))

(recorrido-ingenuo 'a red)   ; no termina
```

En un grafo con forma de árbol funciona. En la red de la guía no termina: desde `a` va a `b`, desde
`b` a `c`, desde `c` a `e`, y desde `e` otra vez a `a`, que empieza todo de nuevo. Cada llamada
recibe un nodo y un grafo, y nada más: no sabe que `a` ya se visitó. Cuatro llamadas después de
`(recorrido-ingenuo 'a red)` se evalúa otra vez `(recorrido-ingenuo 'a red)`: como una función pura
hace lo mismo cada vez que recibe los mismos argumentos (capítulo 2), la evaluación se repite sin
fin. El argumento no se achica. En un árbol, cada llamada recibe un subárbol, más chico que el
árbol; en un grafo, los vecinos de un nodo no son «más chicos» que el nodo. Es una recursión
**generativa**, como la del `mcd` de la sección 2.6: hay que dar otra razón para que termine.

La razón es la lista de los **visitados**. La recibe cada llamada, y la devuelve con los nodos que
visitó agregados. Un nodo que ya está en la lista no se vuelve a recorrer.

::: ejemplo 4-7-profundidad recorrido en profundidad con los visitados como argumento
<small>Fuentes: L99-P87, HtDP2e-mp-31.2.</small>
:::

- **La versión ingenua, en dos grafos sin ciclos.** En `arbol` da el preorden. En `diamante`, donde a
  `d` se llega por `b` y por `c`, termina, pero visita `d` dos veces: `(a b d c d)`. Sin ciclos, el
  recorrido ingenuo repite trabajo; con ciclos, no termina.
- **Los visitados entran y salen.** `visitados-desde` recibe un nodo, el grafo y los visitados hasta
  ese momento. Si el nodo ya está, devuelve los visitados tal como llegaron. Si no, lo agrega
  adelante y recorre sus vecinos. `visitados-desde-lista` recorre una lista de nodos, uno después
  del otro: los visitados que devuelve el primero son los que recibe el segundo. Nada se modifica:
  cada llamada devuelve una lista nueva, que la siguiente recibe como argumento.
- **Recursión mutua.** Son las dos funciones del árbol y el bosque de la sección 4.4, con una
  diferencia: en la 4.4, el resultado del bosque se armaba **después** de las llamadas, con
  `append`. Aquí lo que devuelve una llamada **entra** en la siguiente, y así viaja la información de
  una rama a la otra.
- **La traza.** Con `diamante`, cada llamada a `visitados-desde` recibe y devuelve:

  | Llamada | Recibe | Devuelve |
  |---|---|---|
  | desde `a` | `()` | `(c d b a)` |
  | desde `b`, primer vecino de `a` | `(a)` | `(d b a)` |
  | desde `d`, vecino de `b` | `(b a)` | `(d b a)` |
  | desde `c`, segundo vecino de `a` | `(d b a)` | `(c d b a)` |
  | desde `d`, vecino de `c` | `(c d b a)` | `(c d b a)`: ya estaba |

  La segunda llamada desde `d` devuelve sin hacer nada. La lista está al revés, con el último
  visitado adelante, porque cada nodo se agrega con `cons`; `recorrido-en-profundidad` la invierte
  al final, con `reverse`.
- **Por qué termina.** Cada llamada a `visitados-desde` termina enseguida o agrega a la lista un
  nodo que no estaba. Un grafo tiene una cantidad finita de nodos, así que las llamadas que agregan
  son a lo sumo tantas como nodos, y las que terminan enseguida son a lo sumo tantas como aristas. Lo
  que se achica es la cantidad de nodos **sin visitar**.
- **Profundidad.** El recorrido se llama así porque, antes de pasar al segundo vecino de un nodo,
  baja todo lo que puede por el primero. Es el recorrido del problema 87 de L-99.
- **¿Están conectados?** Hay un camino de `a` hasta `b` exactamente cuando `b` está en el recorrido
  desde `a`. En `paginas`, de `ejercicios` se llega a `noticias` pasando por `scheme` e `inicio`, y de
  `noticias` no se llega a ningún lado.

El recorrido desde `inicio` arma un árbol: cada nodo cuelga del nodo desde el que se lo visitó. Las
flechas punteadas son las aristas que llevan a un nodo que ya estaba en la lista, y los números, el
orden de visita:

```dot
digraph {
  node [shape=box, fontsize=12]
  forcelabels=true
  inicio [xlabel="1"]
  cursos [xlabel="2"]
  scheme [xlabel="3"]
  ejercicios [xlabel="4"]
  prolog [xlabel="5"]
  noticias [xlabel="6"]
  inicio -> cursos
  cursos -> scheme
  scheme -> ejercicios
  cursos -> prolog
  inicio -> noticias
  ejercicios -> scheme [style=dashed, constraint=false]
  scheme -> inicio [style=dashed, constraint=false]
  prolog -> inicio [style=dashed, constraint=false]
}
```

Leído en preorden, el árbol da el recorrido: `(inicio cursos scheme ejercicios prolog noticias)`.
Las aristas punteadas son las que hacían que la versión ingenua no terminara.

Para probar una variante: predecir `(recorrido-en-profundidad 'c red)` y comprobarlo; cambiar el orden
de los vecinos de `inicio` en `paginas` y ver cómo cambia el recorrido; escribir `alcanzables-desde`,
los nodos a los que se llega desde alguno de una lista de nodos, con `visitados-desde-lista`.

::: plantilla Recorrido de un grafo con los visitados
```scheme sin-ejecutar
(define (f-desde n g visitados)
  (if (memq n visitados)
      visitados
      (f-desde-lista (vecinos n g) g (... (cons n visitados) ...))))

(define (f-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (f-desde-lista (cdr ns) g (f-desde (car ns) g visitados))))
```

- Primero se pregunta si el nodo ya se visitó: es lo que asegura que termina.
- Los visitados entran como argumento y salen como resultado; lo que devuelve un vecino lo recibe
  el siguiente.
- El grafo se usa solo a través de `vecinos` (y de `nodos`, si hace falta recorrerlos todos).
:::

## Alcanzables y un camino

Los nodos **alcanzables** desde un nodo son los que visita el recorrido. Un **camino** pide más: no
solo saber que se llega, sino por dónde. Se busca probando: si por el primer vecino se llega al
destino, el camino pasa por él; si no, se **vuelve atrás** y se prueba con el siguiente. Si ningún
vecino lleva, no hay camino desde ese nodo. *How to Design Programs* llama a esta técnica
**backtracking**, vuelta atrás.

::: ejemplo 4-7-camino los nodos alcanzables y un camino con vuelta atrás
<small>Fuentes: HtDP2e-mp-29.1, HtDP2e-ej-474, C211-24-Lec26, DP-ej-busqueda-en-grafos.</small>
:::

- **Alcanzables.** Son los visitados del recorrido desde `n`, con `n` incluido. Como conjunto, el
  orden no importa, y no hace falta invertirlos.
- **Un camino o `#f`.** `camino` devuelve una lista de nodos, o `#f` si no hay ninguna. Es la
  convención de `assq` y `member`: un valor que sirve, o falso. El caso base es llegar: el camino de
  `destino` hasta `destino` es `(destino)`.
- **Los evitados.** `camino-evitando` lleva los nodos del camino que se viene armando. Un nodo que ya
  está en el camino no se vuelve a pisar: así no se da vueltas en un ciclo. No son los visitados de
  la profundidad, que crecen siempre: un nodo por el que no se llegó, en otra rama puede volver a
  probarse. Es más simple, y alcanza para que termine, porque un camino sin repetidos no puede ser
  más largo que la cantidad de nodos.
- **La vuelta atrás.** `camino-desde-alguno` prueba los vecinos en orden con `or`, de la sección
  1.6: si el primero da un camino, `or` lo devuelve sin evaluar el resto; si da `#f`, sigue con el
  siguiente. Con `(camino 'prolog 'noticias paginas)`, la búsqueda va de `prolog` a `inicio`, de
  `inicio` a `cursos`, a `scheme` y a `ejercicios`. Allí no hay salida: `scheme` ya está en el camino.
  Vuelve atrás a `scheme`, cuyo segundo vecino, `inicio`, también está en el camino, y a `cursos`,
  cuyo segundo vecino, `prolog`, también. De vuelta en `inicio`, prueba su segundo vecino,
  `noticias`, y llega. El resultado es
  `(prolog inicio noticias)`.
- **El camino que encuentra no siempre es el más corto**: es el primero en profundidad. En la red, el
  camino de `b` hasta `a` es `(b c e a)`, de tres aristas, porque `c` es el primer vecino de `b`; por
  `d` hay otro de dos, `(b d a)`. El más corto se busca en anchura, en
  la próxima parte.
- **Definiciones internas.** `destino` y `g` no cambian de una llamada a otra. La segunda versión de
  `camino` define sus dos auxiliares adentro, con `define` internos (sección 1.7): las auxiliares ven
  `destino` y `g` sin recibirlos, y no se pueden llamar desde afuera. El cuerpo de `camino` es una sola
  expresión, la llamada que empieza la búsqueda.

Para probar una variante: escribir `camino-sin-evitar`, sin los evitados, y predecir qué pasa con
`(camino-sin-evitar 'c 'd red)` (es el ejercicio 4-7-05); escribir `largo-de-camino`, la cantidad de
aristas de un camino, que es uno menos que la de nodos.

::: ejercicio 4-7-01 Todos los caminos acíclicos
★ **(2)** Escribir `caminos-entre`, que recibe dos nodos y un grafo, y devuelve la lista de **todos**
los caminos que van del primero al segundo sin pasar dos veces por el mismo nodo. Van en el orden en
que los encuentra la profundidad: primero los que siguen al primer vecino del origen, y entre ellos,
primero los que siguen a su primer vecino. Si el origen es el destino, el único camino es el de un
nodo. Una auxiliar puede recibir el camino recorrido hasta ahí, al revés, como argumento.

En el grafo `rutas`, que es `((p q r) (q r s) (r s) (s p t) (t))`, los caminos de `p` hasta `t` son
`((p q r s t) (p q s t) (p r s t))`, y de `t` hasta `p` no hay ninguno. **Verificar** repite algunas
pruebas con el grafo escrito como lista de aristas, cambiando solo `vecinos`: una solución que usa
`assq` o `car` sobre el grafo no las pasa.

<small>Fuentes: L99-P81.</small>
:::

[Solución del ejercicio 4-7-01](./soluciones-4-7.md#ejercicio-4-7-01)

Con el recorrido en profundidad y una lista de nodos ya usados, también se separa un grafo no
dirigido en sus partes. Una **componente conexa** es un grupo de nodos en el que hay camino entre
cualquier par, y ninguno con los de afuera. Las amistades tienen dos: Ana, Bruno, Carla y Darío por un
lado, y Eva y Fabio por el otro.

::: ejercicio 4-7-02 Componentes conexas
★ **(2)** El recorrido en profundidad de la sección ya está escrito. Escribir tres funciones que
reciben un grafo no dirigido:

- `componentes`, la lista de sus componentes conexas. Cada una es el recorrido en profundidad desde
  su primer nodo, y van en el orden de `(nodos g)`: la primera es la del primer nodo, la segunda es
  la del primer nodo que no quedó en la primera, y así;
- `cantidad-componentes`, cuántas son;
- `conexo?`, si hay un camino entre cada par de nodos. Un grafo sin nodos es conexo.

Con las amistades, `componentes` da `((ana bruno dario carla) (eva fabio))`, y `conexo?`, `#f`.
**Verificar** repite algunas pruebas con el grafo escrito como lista de aristas, cambiando `nodos` y
`vecinos`.

<small>Fuentes: L99-P88, USM-T4-8, FRSF-guia2-ej39.</small>
:::

[Solución del ejercicio 4-7-02](./soluciones-4-7.md#ejercicio-4-7-02)

## Recorrer en anchura

El recorrido en **anchura** visita primero el nodo de partida, después todos sus vecinos, después
los vecinos de esos, y así: los nodos salen ordenados por su distancia al primero. Es el recorrido
por niveles del ejercicio 4-2-24, que llevaba una lista de árboles pendientes, y la lectura por
bosques del ejercicio 4-4-08. En un grafo hay que agregarle una cosa: los visitados, porque a un
nodo se puede llegar por dos lados.

Los pendientes forman una **cola**: entran por atrás y salen por adelante, como en la fila de un
banco. El primero que llega es el primero que sale. En la profundidad, en cambio, los vecinos de un
nodo se visitan antes que los que ya esperaban: es una **pila**, donde el último que llega sale
primero.

::: ejemplo 4-7-anchura recorrido en anchura con una cola, y el camino más corto
<small>Fuentes: L12-ej9, 61A-LIB-maze.</small>
:::

- **Una cola pura.** La cola es una lista con el frente adelante. `frente` y `sin-frente` son `car` y
  `cdr`, y agregar es `append` con la cola adelante. Como en las demás funciones del curso, agregar
  no cambia la cola: devuelve otra. `append` copia la cola entera, así que agregar cuesta tanto como
  el largo de la cola (sección 3.10). Una cola hecha con dos listas, una para sacar y otra, al revés,
  para agregar, cuesta menos; es la alternativa `con-dos-listas` del ejercicio 4-2-24.
- **El recorrido.** `visitados-en-anchura` tiene la forma de la profundidad, con la cola en lugar de
  la recursión sobre los vecinos. Si la cola está vacía, terminó. Si el primero ya se visitó, se lo
  saca y se sigue. Si no, se lo visita, y sus vecinos se agregan **al final** de la cola.
- **La traza.** Con la red de la guía, desde `a`:

  | Pendientes | Visitados (al revés) | Qué pasa |
  |---|---|---|
  | `(a)` | `()` | se visita `a`; entra `b` |
  | `(b)` | `(a)` | se visita `b`; entran `c` y `d` |
  | `(c d)` | `(b a)` | se visita `c`; entra `e` |
  | `(d e)` | `(c b a)` | se visita `d`; entran `a` y `e` |
  | `(e a e)` | `(d c b a)` | se visita `e`; entra `a` |
  | `(a e a)` | `(e d c b a)` | `a`, `e` y `a` ya estaban: salen sin visitarse |

  El resultado es `(a b c d e)`. `d` sale antes que `e`, aunque `e` es vecino de `c`: `d` está a
  distancia 2 de `a`, igual que `c`, y `e`, a distancia 3.
- **Por niveles.** Con un árbol escrito como grafo, `mundo`, la anchura da el mundo, después los
  países, después las provincias y Montevideo, y al final Rosario, nivel por nivel. Es el orden del árbol del mundo del
  ejercicio 4-4-11, que allí no se podía escribir con la recursión sobre el árbol y el bosque.
- **Por qué termina.** Como en la profundidad: cada vuelta visita un nodo nuevo o saca uno de la
  cola sin agregar nada. Cada nodo se visita una vez, y agrega a la cola tantos nodos como vecinos
  tiene: la cola recibe, en total, el nodo de partida y a lo sumo uno por cada arista, y se vacía.

Con la cola, también se encuentra el camino **más corto**, el de menos aristas. En lugar de nodos, la
cola guarda caminos: el primero es el que tiene un solo nodo, el origen. Cada vuelta saca un camino y
agrega al final todos los que lo siguen un paso más. Los caminos salen por cantidad de pasos, así que
el primero que termina en el destino es el más corto. Es la idea del laberinto de los apuntes de
Berkeley:

```dot
graph {
  node [shape=square, fixedsize=true, width=0.5, fontsize=12]
  { rank=same; a1; a2; a3 }
  { rank=same; b1; b2; b3 }
  { rank=same; c1; c2; c3 }
  a1 -- a2 [color="#e8590c", penwidth=2.5]
  a2 -- a3 [color="#e8590c", penwidth=2.5]
  a3 -- b3 [color="#e8590c", penwidth=2.5]
  a1 -- b1
  b1 -- c1
  b3 -- c3
  b2 -- c2
  c1 -- c2
  c2 -- c3
  b1 -- b2 [style=invis]
  b2 -- b3 [style=invis]
}
```

- **Los caminos van al revés**, con el último nodo adelante, para que seguir un paso más sea un
  `cons`. `caminos-extendidos` arma los caminos que siguen a uno, con cada vecino del último nodo que
  no esté ya en el camino. Al encontrar el destino, el camino se invierte.
- **El más corto.** De `a1` a `b3`, la anchura encuentra `(a1 a2 a3 b3)`, tres pasos, el camino
  resaltado. `camino`, el de la profundidad, prueba primero el vecino `b1`, y encuentra
  `(a1 b1 c1 c2 c3 b3)`, de cinco pasos: es un camino, pero no el más corto.
- **El costo.** Cada camino de la cola evita sus propios nodos, pero no los de los otros caminos:
  dos caminos que llegan al mismo nodo se extienden los dos. En un grafo chico no se nota; en uno
  grande, la cola crece mucho. Lo evita llevar, en un argumento más, los nodos a los que ya llegó
  algún camino, y no extender ningún camino hasta ellos.

La lista de los pendientes se llama la **agenda**: la anchura saca de ella lo que toca y agrega lo
que sigue, al final. La profundidad también se puede escribir así, con una agenda que funciona como
pila: los vecinos se agregan adelante. El ejercicio 4-7-07 lo hace, y comprueba que se pasa de una
búsqueda a la otra cambiando una línea. El proyecto del capítulo
7, las rutas en un mapa, da un paso más: escribe una sola búsqueda que recibe como argumento la manera
de armar la agenda, cuando ya se sabe pasar funciones como argumentos (capítulo 5), y busca la ruta
más corta en kilómetros, que puede no ser la de menos tramos.

Para probar una variante: predecir `(recorrido-en-anchura 'e red)`; agregar una pared entre `a2` y
`a3` (quitar las dos menciones) y buscar otra vez el camino más corto de `a1` a `b3`; escribir
`distancia`, la cantidad de pasos del camino más corto, o `#f` si no hay camino.

## Aristas con datos

En muchos grafos, una arista lleva datos: la distancia de una ruta, el precio de un pasaje, o la
actividad que lleva de un estado a otro. El autómata de la sección 3.9 ya era uno: sus aristas
estaban rotuladas con la entrada que pasa de un estado al siguiente. Cuando las aristas tienen
datos, conviene escribir el grafo como la lista de sus aristas, cada una con todo lo que lleva.

::: ejercicio 4-7-03 El grafo de un proceso productivo
★ **(2)** En una panadería, un pedido pasa por varios estados hasta estar listo. Cada **transición**
es una lista `(desde (actividad costo tiempo) hasta)`: hacer la actividad, con ese costo en pesos y
ese tiempo en minutos, lleva del estado `desde` al estado `hasta`. El proceso es la lista de sus
transiciones:

```scheme sin-ejecutar
(define panaderia
  '((pedido (amasar 6 30) masa)
    (masa (leudar 1 90) leudada)
    (masa (estirar 2 10) estirada)
    (leudada (estirar 2 10) estirada)
    (leudada (hornear 9 40) horneada)
    (estirada (cortar 1 5) cortada)
    (cortada (hornear 9 25) horneada)
    (horneada (embolsar 3 5) listo)))
```

Desde cada estado, una actividad lleva a lo sumo a un lugar. Con los selectores `transicion-desde` y
`transicion-actividad`, que ya están escritos, escribir:

- a) `nodo-hasta`, el estado al que lleva una transición;
- b) `transicion`, que recibe el proceso, un estado y una actividad, y devuelve la transición que
  sale de ese estado con esa actividad, o `#f` si no hay ninguna:
  `(transicion panaderia 'masa 'estirar)` es `(masa (estirar 2 10) estirada)`;
- c) `actividades`, los nombres de las actividades del proceso, sin repetir, en el orden en que
  aparecen por primera vez: `(amasar leudar estirar hornear cortar embolsar)`;
- d) `proceso-valido?`, que recibe el proceso y una lista `(inicial final (actividad …))`, y dice si
  las actividades, hechas en ese orden, llevan del estado inicial al final:
  `'(pedido listo (amasar leudar hornear embolsar))` es válido, y
  `'(pedido listo (amasar hornear embolsar))` no, porque la masa no se hornea sin leudar o cortar.

**Verificar** repite algunas pruebas con las transiciones escritas sin la lista interna,
`(desde actividad costo tiempo hasta)`, cambiando solo los selectores.

<small>Fuentes: FRSF-parcial-1C2023-ej4 (el formato del ejercicio 4 de los parciales; datos
propios).</small>
:::

[Solución del ejercicio 4-7-03](./soluciones-4-7.md#ejercicio-4-7-03)

::: haskell
En Haskell, una lista de adyacencia es una lista de pares, y el tipo de las firmas se escribe con un
sinónimo:

```haskell
type Nodo  = String
type Grafo = [(Nodo, [Nodo])]

vecinos :: Nodo -> Grafo -> [Nodo]
vecinos n g = maybe [] id (lookup n g)

camino :: Nodo -> Nodo -> Grafo -> Maybe [Nodo]
```

`lookup` es `assq`: busca la clave en una lista de pares. Pero no devuelve el par o `#f`, sino un
valor de tipo `Maybe`: `Just vs` si encontró los vecinos `vs`, o `Nothing`. `maybe [] id` pasa de ahí
a una lista, con `[]` cuando no hay nada. La firma de `camino` dice lo mismo que el «lista de nodos o
`#f`» de la sección, pero el compilador lo hace cumplir: quien usa el resultado tiene que tratar el
caso `Nothing`, y no puede tomar `Nothing` por una lista. En OCaml, el tipo es `option`, con los
valores `Some vs` y `None`.
:::

## Lo que viene

La práctica empieza con el orden de visita de los dos recorridos, a mano, y con la búsqueda ingenua
que no termina. Sigue con los ciclos que pasan por un nodo, el cambio de una línea que pasa de la
profundidad a la anchura, las pruebas de la búsqueda de caminos y un grafo con pesos en las aristas.
Después vienen el coloreo con dos colores y con el método de Welsh y Powell, y los prerrequisitos de
las materias de un plan de estudios, con la pregunta de si alguna depende de sí misma. Termina con
el acertijo de los misioneros y los caníbales, un grafo que no se escribe entero, sino que se genera
mientras se lo recorre.

La lista de materiales del ejercicio 4-4-30 también es un grafo: cada producto apunta a sus partes.
En una lista real no hay ciclos, y por eso la explosión terminaba; el ejercicio 4-7-12 busca un ciclo
en un grafo dirigido, que en un plan de estudios es una materia que, por una cadena de
prerrequisitos, termina pidiéndose a sí misma.

Con esta sección termina el capítulo 4. El capítulo 5 enseña a pasar funciones como argumentos: con
eso, profundidad y anchura se escriben como una sola búsqueda, que es una etapa del proyecto del
capítulo 7.

Ejercicios de esta sección: [Práctica 4.7](./practica-4-7.md).
