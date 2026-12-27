---
search: false
---

# Soluciones de la sección 4.7

Soluciones de los ejercicios de la sección «[4.7 Grafos](./seccion-4-7.md)» del
[capítulo 4](./index.md): los ★ del texto y los de su [práctica](./practica-4-7.md), en el orden de
la práctica.

## Ejercicio 4-7-01 — Todos los caminos acíclicos {#ejercicio-4-7-01}

**Ejemplos primero.** En `rutas`, que es `((p q r) (q r s) (r s) (s p t) (t))`:

| Llamada | Caminos |
|---|---|
| `(caminos-entre 'q 'q rutas)` | `((q))` |
| `(caminos-entre 'r 't rutas)` | `((r s t))` |
| `(caminos-entre 'p 't rutas)` | `((p q r s t) (p q s t) (p r s t))` |
| `(caminos-entre 't 'p rutas)` | `()` |

De `r` hay un solo camino, porque `r` tiene un solo vecino, `s`, y desde `s` se puede ir a `t`
directamente. La arista de `s` a `p` no sirve para ir de `r` a `t`, pero en otra búsqueda puede
cerrar un ciclo: de `s` a `r` los caminos son `(s p q r)` y `(s p r)`.

**Los casos.** Una llamada recibe el nodo en el que está, el destino, el grafo y el camino recorrido
hasta ahí, sin ese nodo:

1. el nodo ya está en el camino recorrido: seguir sería repetirlo, y no hay ningún camino por aquí;
2. el nodo es el destino: hay un camino, el recorrido con el destino al final;
3. si no, los caminos son los que siguen por cada uno de sus vecinos, con el nodo agregado al
   recorrido.

**El diseño en cuatro pasos**, con `(caminos-entre 'p 't rutas)`:

1. El resultado esperado es `((p q r s t) (p q s t) (p r s t))`.
2. `p` no es el destino, y sus vecinos son `q` y `r`.
3. Se supone que la función ya da los caminos desde `q` con el recorrido `(p)`, que son
   `((p q r s t) (p q s t))`, y desde `r`, que son `((p r s t))`. Cada camino ya viene completo,
   porque lleva el recorrido adentro.
4. Falta juntarlos, en ese orden, con `append`.

Como en el árbol y el bosque de la sección 4.4, son dos funciones: `caminos-con-recorrido` para un
nodo y `caminos-desde-lista` para una lista de vecinos. El recorrido va al revés, con el último nodo
adelante, para agregar cada nodo con `cons`; al llegar al destino se lo invierte.

**Una versión intermedia que falla.** Si la pregunta por el recorrido se olvida, la búsqueda entra en
el ciclo `p`, `q`, `r`, `s`, `p`:

```scheme sin-ejecutar
(define (caminos-con-recorrido n destino g recorrido)
  (if (eq? n destino)
      (list (reverse (cons n recorrido)))
      (caminos-desde-lista (vecinos n g) destino g (cons n recorrido))))
```

`(caminos-entre 'p 't rutas)` no termina: desde `s`, el primer vecino es `p`, y desde `p` empieza
todo otra vez, con un recorrido cada vez más largo que nadie mira. Es la búsqueda ingenua de la
sección, que aquí además busca todos los caminos.

::: solucion 4-7-01
:::

**Por qué funciona.** Cada camino que se devuelve empieza en el origen, sigue aristas y termina en
el destino, porque se arma con el recorrido más el destino. Nunca repite un nodo, porque la primera
pregunta corta en cuanto uno se repetiría. Y no se pierde ninguno, porque se prueban todos los
vecinos de cada nodo. Termina porque cada llamada que sigue agrega un nodo distinto al recorrido, que
no puede tener más nodos que el grafo.

**La otra representación.** Las pruebas cambian `vecinos` por una que busca en la lista de aristas,
y `caminos-entre` sigue funcionando sin tocarla: no sabe cómo está escrito el grafo.

**Ambigüedades.** El problema 81 de L-99 no fija el orden de los caminos; el enunciado lo fija para
que las pruebas los comparen con `equal?`. Si el orden no importara, se compararían como conjuntos,
preguntando que cada camino de una lista esté en la otra, con `member`, y que tengan el mismo largo.
Si el origen es el destino, el camino de un nodo, `(q)`, es el único: la búsqueda se detiene al
llegar, y no sigue para dar una vuelta y volver, que es lo que hace el ejercicio 4-7-06.

**Otras soluciones.** Los caminos también se arman a la vuelta de la recursión, como `caminos` de la
sección 4.4: cada nodo se pone adelante de los caminos que encontraron sus vecinos, con
`con-adelante`. La lista de los nodos usados sigue haciendo falta para no repetir, pero ya no forma
parte del resultado.

::: solucion 4-7-01 armados-a-la-vuelta
:::

**Referencias.** La búsqueda de un camino y los evitados están en el ejemplo `4-7-camino`;
`con-raiz-adelante` y los caminos de un árbol, en la sección 4.4.

## Ejercicio 4-7-02 — Componentes conexas {#ejercicio-4-7-02}

**Ejemplos primero.**

| Grafo | `componentes` | Cuántas | ¿Conexo? |
|---|---|---|---|
| `amistades` | `((ana bruno dario carla) (eva fabio))` | 2 | `#f` |
| `((a b) (b a c) (c b) (d) (e f) (f e))` | `((a b c) (d) (e f))` | 3 | `#f` |
| `((a b c) (b a c) (c a b))` | `((a b c))` | 1 | `#t` |
| `((x))` | `((x))` | 1 | `#t` |
| `()` | `()` | 0 | `#t` |

`d` no tiene vecinos y forma una componente sola. En la primera, Darío va antes que Carla porque la
profundidad llega a él desde Bruno, antes de volver a Ana y pasar a Carla.

**Los casos.** Se recorren los nodos de `(nodos g)` en orden, con la lista de los ya ubicados en
alguna componente:

1. no quedan nodos: no hay más componentes;
2. el primero ya está en una componente: se sigue con el resto;
3. si no, empieza una componente nueva, que es el recorrido en profundidad desde él; sus nodos pasan
   a estar ubicados.

**El diseño en cuatro pasos**, con las amistades:

1. El resultado esperado es `((ana bruno dario carla) (eva fabio))`.
2. El primer nodo es `ana`, que todavía no está en ninguna componente.
3. La componente de Ana es `(recorrido-en-profundidad 'ana g)`, que da `(ana bruno dario carla)`. Se
   supone que la función ya da las componentes de los nodos que faltan, `(bruno carla dario eva
   fabio)`, sabiendo que los cuatro primeros ya están ubicados: da `((eva fabio))`.
4. Falta poner la componente de Ana adelante, con `cons`.

`cantidad-componentes` es el largo de esa lista, y un grafo es conexo cuando tiene una componente o
ninguna.

**Una versión intermedia que falla.** Sin la lista de los ya ubicados, cada nodo empieza su propia
componente:

```scheme sin-ejecutar
(define (componentes-desde ns g)
  (if (null? ns)
      '()
      (cons (recorrido-en-profundidad (car ns) g)
            (componentes-desde (cdr ns) g))))
```

Con las amistades da seis componentes, una por persona: `(bruno dario carla ana)` es la misma de Ana
en otro orden, y vuelve a aparecer desde cada uno de sus nodos.

::: solucion 4-7-02
:::

**Por qué funciona.** En un grafo no dirigido, el recorrido desde un nodo visita exactamente los
nodos que están conectados con él: su componente. Cada nodo está en una sola componente, y la primera
vez que aparece sin ubicar es el primero de la suya en `(nodos g)`.

**Ambigüedades.** «Conexo» se define para un grafo con al menos un nodo; para el vacío, el enunciado
elige `#t`, porque no hay ningún par de nodos sin camino. En un grafo dirigido, el recorrido desde un
nodo no da su componente: desde `noticias`, en el sitio web, no se llega a ningún lado. Por eso el
enunciado pide un grafo no dirigido.

**Otras soluciones.** Una sola lista de visitados alcanza para todas las componentes: al recorrer
desde un nodo nuevo con `visitados-desde`, los nodos de su componente quedan adelante de los que ya
estaban, y son los primeros de la lista que vuelve. Así no se repite el `append` de cada componente.
La pregunta de la guía de la cátedra, `conexo?`, tiene además una respuesta sin armar las
componentes: un grafo es conexo si el recorrido desde su primer nodo los visita a todos.

::: solucion 4-7-02 un-solo-recorrido
:::

**Referencias.** `visitados-desde` y `recorrido-en-profundidad` están en el ejemplo
`4-7-profundidad`; `primeros`, en el ejercicio 3-2-08.

## Ejercicio 4-7-03 — El grafo de un proceso productivo {#ejercicio-4-7-03}

**Ejemplos primero.** Con la panadería:

| Llamada | Valor |
|---|---|
| `(nodo-hasta '(masa (estirar 2 10) estirada))` | `estirada` |
| `(transicion panaderia 'masa 'estirar)` | `(masa (estirar 2 10) estirada)` |
| `(transicion panaderia 'leudada 'estirar)` | `(leudada (estirar 2 10) estirada)` |
| `(transicion panaderia 'masa 'hornear)` | `#f` |
| `(actividades panaderia)` | `(amasar leudar estirar hornear cortar embolsar)` |

`estirar` sale de dos estados distintos, y por eso `transicion` necesita el estado y la actividad. En
`actividades`, `estirar` y `hornear` aparecen una vez cada una, en el lugar de su primera aparición.

**Las cuatro partes.**

- **a)** Una transición es una lista de tres elementos, y el estado de llegada es el tercero:
  `(caddr t)`. Es el selector que faltaba en la barrera.
- **b)** `transicion` es una búsqueda en una lista, como `assq`, pero con dos condiciones: el estado
  de salida y la actividad. Si la lista se termina, la respuesta es `#f`. Es la convención de la
  sección: un valor que sirve, o falso.
- **c)** `actividades` recorre las transiciones y lleva la lista de las actividades ya vistas. Una
  actividad vista se saltea; una nueva se agrega al resultado y a las vistas. El resultado queda en el
  orden de las primeras apariciones, porque cada una se agrega adelante del resto **antes** de seguir.
- **d)** `proceso-valido?` sigue las actividades una por una desde el estado inicial, como
  `estado-final` del autómata de la sección 3.9. `estado-alcanzado` devuelve el estado al que se
  llega, o `#f` si alguna actividad no sale del estado en el que se está. El proceso es válido si se
  llega al estado final.

**El diseño en cuatro pasos**, con `estado-alcanzado` y las actividades `(amasar leudar hornear
embolsar)` desde `pedido`:

1. El resultado esperado es `listo`.
2. La primera actividad es `amasar`, y la transición `(pedido (amasar 6 30) masa)` la permite.
3. Se supone que la función ya da el estado al que se llega desde `masa` con `(leudar hornear
   embolsar)`: es `listo`.
4. No hay nada que combinar: ese es el resultado. Es una recursión de cola, como las de la sección
   3.7, con el estado como acumulador.

**Una versión intermedia que falla.** Si `proceso-valido?` solo pregunta si cada actividad existe en
el proceso, sin mirar desde dónde sale:

```scheme sin-ejecutar
(define (todas-existen? acts gp)
  (or (null? acts)
      (and (memq (car acts) (actividades gp))
           (todas-existen? (cdr acts) gp))))
```

`(amasar hornear embolsar)` pasaría, porque las tres actividades están en la panadería; pero la masa
recién amasada no se hornea: `hornear` sale de `leudada` y de `cortada`. Un proceso es un **camino**
en el grafo, y cada paso depende del estado al que llevó el anterior.

::: solucion 4-7-03
:::

**Por qué funciona.** `estado-alcanzado` mantiene un invariante: el estado que recibe es aquel al que
llevan las actividades ya hechas. Al principio no se hizo ninguna, y el estado es el inicial; cada
paso hace una actividad y pasa al estado de su transición. Cuando no quedan actividades, el estado
es el del final del proceso.

**La otra representación.** Verificar cambia la transición por `(desde actividad costo tiempo
hasta)`: cambian `transicion-desde`, `transicion-actividad` y `nodo-hasta`. Una solución que escribe
`(car (cadr t))` en `transicion` o en `actividades`, en lugar del selector, deja de funcionar.

**Ambigüedades.** El parcial dice que no hay estados sin transición, y que desde un estado una
actividad lleva a un solo lugar; si llevara a dos, `transicion` devolvería la primera y
`proceso-valido?` podría equivocarse, y habría que probar las dos, como `camino`. Con una lista de
actividades vacía, el proceso es válido si el estado inicial es el final. El parcial llama
`lista-actividades` a la parte c; aquí se llama por lo que devuelve, `actividades`.

**Otras soluciones.** `actividades` se puede escribir en dos pasos: primero la lista de todos los
nombres, con repetidos, y después `sin-repetidos` de la sección 3.9, que conserva la primera
aparición de cada uno. Y `estado-alcanzado` puede tratar `#f` como un estado más, «trabado», del que
no se sale con ninguna actividad.

::: solucion 4-7-03 con-sin-repetidos
:::

**Referencias.** El autómata y `estado-final` están en la sección 3.9; `sin-repetidos`, en el ejemplo
`3-9-frecuencias`; la búsqueda con `assq`, en la sección 1.6.

## Ejercicio 4-7-04 — El orden de visita, a mano {#ejercicio-4-7-04}

**Cómo se hace a mano.** Para la **profundidad**, se lleva una lista de visitados y se sigue la regla:
visitar el nodo, y después, uno por uno, recorrer cada vecino que todavía no esté visitado, hasta el
fondo, antes de pasar al siguiente. Para la **anchura**, se lleva la cola en un papel: sacar el
primero, y si no estaba visitado, visitarlo y anotar sus vecinos al final de la cola.

Un dibujo del árbol de búsqueda ayuda: cada nodo cuelga del nodo desde el que se lo visitó. La
profundidad lo lee en preorden; la anchura, por niveles.

::: solucion 4-7-04
:::

**Lo que muestra la tabla.** Los dos recorridos visitan los mismos nodos, los alcanzables, en otro
orden. En la profundidad, el orden depende de los caminos largos: `prolog`, que está a un enlace de
`cursos`, sale último. En la anchura, solo de la distancia. Y el nodo de partida cambia todo: desde
`u`, `s` aparece casi al final, porque se llega a él dando la vuelta por `x`.

**Referencias.** Los dos recorridos están en los ejemplos `4-7-profundidad` y `4-7-anchura`; la cola
de la anchura, con su traza, en la sección.

## Ejercicio 4-7-05 — ¿Por qué no termina? {#ejercicio-4-7-05}

**Partes A y B.** `hay-camino-ingenuo?` es la búsqueda de la sección sin los evitados. Termina cuando
encuentra el destino antes de entrar en un ciclo, o cuando no hay ningún ciclo en el camino; si no,
da vueltas para siempre.

**Parte C, ejemplos primero.** En `vueltas`, que es `((a . b) (b . c) (c . a) (d . c))`:

| Llamada | Nodos por los que pasa | Valor |
|---|---|---|
| `(llega? 'a 'c vueltas)` | `a`, `b`, `c` | `#t` |
| `(llega? 'd 'a vueltas)` | `d`, `c`, `a` | `#t` |
| `(llega? 'a 'd vueltas)` | `a`, `b`, `c`, `a` (repetido) | `#f` |
| `(llega? 'b 'b vueltas)` | `b` | `#t` |

**Los casos.** Una llamada recibe el nodo en el que está y los nodos por los que ya pasó:

1. el nodo es el destino: `#t`;
2. el nodo ya se había visto: se entró en un ciclo que no pasa por el destino, y no se va a llegar
   nunca: `#f`;
3. si no, se sigue con el siguiente, agregando el nodo a los vistos.

El orden de las dos primeras preguntas importa poco aquí: si el destino estuviera entre los vistos,
ya se habría respondido `#t` al pasar por él. Como cada nodo tiene una sola salida, no hay vuelta
atrás: es una recursión de cola, sin ninguna lista de vecinos que recorrer.

::: solucion 4-7-05
:::

**Por qué funciona.** Cada paso agrega un nodo nuevo a los vistos, o termina. Un grafo de n nodos
admite a lo sumo n pasos sin repetir. Y si se repite un nodo sin haber pasado por el destino, el
camino desde ahí es el mismo que la vez anterior, para siempre: no tiene sentido seguir.

**Otras soluciones.** Sin la lista de vistos: en un grafo de n nodos, un recorrido de n pasos ya
repitió algún nodo. Si el destino no apareció en los primeros n pasos, no aparece nunca. Contar los
pasos alcanza, y no hace falta preguntar `memq` en cada uno.

::: solucion 4-7-05 contando-pasos
:::

**Referencias.** La versión general, con vuelta atrás, es `camino`, del ejemplo `4-7-camino`; el
grafo de una salida es el de la sección 31.2 de *How to Design Programs*.

## Ejercicio 4-7-06 — Los ciclos que pasan por un nodo {#ejercicio-4-7-06}

**Ejemplos primero.** En la red de la guía, `a` tiene un solo vecino, `b`, y los caminos de `b` de
vuelta a `a` son `(b c e a)`, `(b d a)` y `(b d e a)`. Con `a` adelante, son los tres ciclos:

| Llamada | Ciclos |
|---|---|
| `(ciclos 'a red)` | `((a b c e a) (a b d a) (a b d e a))` |
| `(ciclos 'c red)` | `((c e a b c))` |
| `(ciclos 'x '((x x y) (y)))` | `((x x))` |
| `(ciclos 'y '((x x y) (y)))` | `()` |

**La idea.** Un ciclo que pasa por `n` sale de `n` por algún vecino `v`, y vuelve a `n` por un camino
desde `v` que no repite nodos. Esos caminos los da `caminos-entre`, de `v` hasta `n`. Hay que hacerlo
para cada vecino, y poner `n` adelante de cada camino.

**El diseño en cuatro pasos**, con `(ciclos 'e red)`:

1. El resultado esperado es `((e a b c e) (e a b d e))`.
2. `e` tiene un solo vecino, `a`.
3. `(caminos-entre 'a 'e red)` da `((a b c e) (a b d e))`.
4. Falta poner `e` adelante de cada uno, con `con-adelante`, y juntar lo de todos los vecinos con
   `append`.

**Una versión intermedia que falla.** `(caminos-entre 'a 'a red)` parece la respuesta, pero es
`((a))`: la búsqueda llega al destino en el primer paso y se detiene. Por eso hay que salir primero
a un vecino.

::: solucion 4-7-06
:::

**Por qué funciona.** `caminos-entre` no repite nodos, y se detiene en `n` en cuanto llega: un ciclo
pasa una sola vez por `n` además del principio. Un nodo con una arista a sí mismo, como `x`, tiene a
`x` entre sus vecinos, y el camino de `x` hasta `x` es `(x)`: el ciclo es `(x x)`.

**Ambigüedades.** En un grafo no dirigido, ir de Ana a Bruno y volver por la misma amistad es, según
esta definición, un ciclo, `(ana bruno ana)`. Si no se quieren, se piden ciclos de al menos tres
nodos distintos: listas de largo 4 o más. Además, cada ciclo de un grafo no dirigido aparece dos
veces, una en cada sentido: `(ana bruno dario carla ana)` y `(ana carla dario bruno ana)`. L-99 no
dice qué hacer con esto, y el enunciado los deja todos.

**Otras soluciones.** Sin `caminos-entre`: se recorre desde los vecinos de `n` con un recorrido que ya
empieza con `n` adentro. Llegar otra vez a `n` cierra el ciclo, y por eso esa pregunta va **antes**
que la de los repetidos.

::: solucion 4-7-06 sin-caminos-entre
:::

**Referencias.** `caminos-entre` es la solución del ejercicio 4-7-01; `con-adelante`, su alternativa.

## Ejercicio 4-7-07 — Cambiar una línea {#ejercicio-4-7-07}

**Parte A.** En la anchura, los vecinos del nodo visitado van **al final** de la agenda:
`(append (cdr pendientes) (vecinos …))`. En la profundidad tienen que ir **adelante**, para que el
próximo nodo que se saque sea el primer vecino del último visitado: `(append (vecinos …) (cdr
pendientes))`. Es la única línea que cambia; las preguntas por la agenda vacía y por el nodo ya
visitado quedan iguales.

La traza con la red, desde `a`, muestra la pila:

| Pendientes | Visitados (al revés) |
|---|---|
| `(a)` | `()` |
| `(b)` | `(a)` |
| `(c d)` | `(b a)` |
| `(e d)` | `(c b a)` |
| `(a d)` | `(e c b a)` |
| `(d)` | `(e c b a)`: `a` ya estaba |
| `(a e)` | `(d e c b a)` |

y el resultado es `(a b c e d)`, el mismo de `recorrido-en-profundidad`. Que dé siempre lo mismo no
es casualidad: con la pila, el próximo nodo es el primer vecino del último visitado que no se
visitó, que es el que elegiría la recursión.

**Parte B.** Es el mismo cambio, en una búsqueda que guarda caminos en lugar de nodos. En la pila,
los caminos extendidos van adelante; en la cola, atrás. Con la cola, los caminos salen de menos
aristas a más: `(p q s t)` y `(p r s t)`, de tres aristas, antes que `(p q r s t)`, de cuatro.

**Parte C.** `profundidad-con-error` filtra los vecinos ya visitados al apilarlos, pero un nodo que
todavía no se visitó puede apilarse dos veces, desde dos nodos distintos, antes de que se lo visite.
Al sacarlo la segunda vez, nadie pregunta, y se visita otra vez. El grafo más chico para verlo es un
triángulo: `a` apila `b` y `c`; `b` apila `c` otra vez, porque `c` todavía no se visitó; la pila queda
`(c c)`, y `c` sale dos veces. `profundidad-con-error` da `(a b c c)`, y la profundidad, `(a b c)`.
Con el diamante de la sección, en cambio, acierta: cuando `c` apila a `d`, `d` ya se visitó.

La corrección es la pregunta que falta: al sacar un nodo, si ya está visitado, saltearlo. Con esa
pregunta, el filtro al apilar ya no hace falta, y queda `visitados-con-pila`.

::: solucion 4-7-07
:::

**Lo que viene.** Las dos funciones de la parte B, y las dos de la parte A, difieren en una línea:
en cómo se junta lo nuevo con la agenda. El proyecto del capítulo 7 escribe una sola búsqueda que
recibe esa manera de juntar como argumento, cuando ya se puede pasar una función como argumento
(capítulo 5).

**Referencias.** La anchura y la cola están en el ejemplo `4-7-anchura`; `caminos-extendidos`, en el
camino más corto del laberinto; todos los caminos en profundidad, en el ejercicio 4-7-01.

## Ejercicio 4-7-08 — ¿Hay camino entre todo par? {#ejercicio-4-7-08}

**Parte A, qué tiene que descubrir cada caso.** Cada versión equivocada se descubre con un caso en el
que da otra cosa:

| Versión equivocada | Un caso que la descubre |
|---|---|
| no pone el destino al final | cualquiera con camino: `(a b red (a b))` |
| no pone el origen | cualquiera con camino de más de un nodo |
| no vuelve atrás | uno en el que el primer vecino no lleva: `(prolog noticias paginas (prolog inicio noticias))` |
| responde `()` en lugar de `#f` | uno sin camino: `(noticias inicio paginas #f)` |
| se equivoca si origen y destino son iguales | `(a a red (a))` |

Un caso que solo prueba un vecino directo descubre las dos primeras, pero no la tercera: la vuelta
atrás solo se nota cuando el primer intento falla. Por eso conviene pensar las pruebas por lo que
puede salir mal, no solo por lo que tiene que salir bien. El resultado esperado de cada caso se
escribe a mano, siguiendo la búsqueda, no copiándolo de una ejecución: un caso copiado de la
función que se prueba no descubre nada.

**Parte B.** Hay que preguntar, para cada nodo, si hay camino a cada uno de los otros: dos
recorridos de listas, uno adentro del otro, como el producto de dos conjuntos de la sección 3.8.
`llega-a-todos?` recorre los destinos para un origen, y `todos-llegan?`, los orígenes. Que haya
camino de un nodo a sí mismo es siempre cierto, así que no hace falta saltearlo.

**Una versión intermedia que falla.** Si solo se pregunta desde el primer nodo:

```scheme sin-ejecutar
(define (camino-entre-todo-par? g)
  (llega-a-todos? (car (nodos g)) (nodos g) g))
```

con `((x y) (y))` responde `#t`: de `x` se llega a `y`, pero de `y` no se llega a `x`. En un grafo
**no dirigido** alcanzaría con un nodo, porque los caminos se recorren en los dos sentidos; en uno
dirigido, no.

::: solucion 4-7-08
:::

**Ambigüedades.** Un grafo dirigido con camino entre cada par se llama **fuertemente conexo**. Sin
nodos, no hay ningún par sin camino, y la respuesta es `#t`, como `conexo?` en el ejercicio 4-7-02.

**Otras soluciones.** Un camino por par repite mucho trabajo: con n nodos son n × n búsquedas. Un
recorrido por nodo alcanza: desde cada nodo, el recorrido tiene que visitar todos los nodos, y basta
comparar los largos.

::: solucion 4-7-08 con-recorridos
:::

**Referencias.** `camino` es el ejemplo `4-7-camino`; los casos de prueba contra versiones con un
error sembrado, el ejercicio 4-5-24.

## Ejercicio 4-7-09 — Un grafo con pesos {#ejercicio-4-7-09}

**Ejemplos primero.** Con `barrios`:

| Llamada | Valor |
|---|---|
| `(vecinos-con-peso 'sur barrios)` | `((centro . 12) (puerto . 7))` |
| `(vecinos 'norte barrios)` | `(centro puerto alto)` |
| `(vecinos? 'alto 'norte barrios)` | `#f` |
| `(peso 'sur 'puerto barrios)` | `7` |
| `(peso 'sur 'norte barrios)` | `#f` |
| `(caminos-extendidos '(norte centro) barrios)` | `((puerto norte centro) (alto norte centro))` |

**Una tabla dentro de otra.** El grafo es una tabla que asocia a cada nodo sus vecinos con peso, y
esa lista de vecinos es, a su vez, una tabla que asocia a cada vecino su peso. Por eso `peso` usa
`assq` dos veces: una para encontrar la fila del nodo, en `vecinos-con-peso`, y otra para encontrar
el vecino en esa fila.

**Las funciones.** `vecinos-con-peso` es el `vecinos` de la sección: busca la fila y devuelve su
`cdr`. `vecinos` se queda con el `car` de cada par, con una recursión de la sección 3.5. `vecinos?`
pregunta con `memq` en esa lista. `caminos-extendidos` es la del laberinto de la sección: no le
importa que haya pesos, porque usa `vecinos`.

**Una versión intermedia que falla.** Si `vecinos?` busca el nodo directamente en la fila:

```scheme sin-ejecutar
(define (vecinos? a b g)
  (if (memq b (vecinos-con-peso a g)) #t #f))
```

responde siempre `#f`: la fila tiene pares, como `(puerto . 7)`, y ninguno es el símbolo `puerto`.

::: solucion 4-7-09
:::

**Ambigüedades.** Un peso puede ser cualquier número, también inexacto, como los 2.5 minutos del
ferry de las pruebas; por eso `peso` responde `#f`, y no 0, cuando no hay arista: 0 podría ser el peso
de una arista. Un nodo sin fila y un nodo sin vecinos dan lo mismo en `vecinos`, pero no en `nodo?`.

**Otras soluciones.** Con `valor-de` de la sección 3.9, cada búsqueda lleva su valor por omisión: `()`
para los vecinos, y `#f` para el peso. `nodo?` usa un valor por omisión que no puede ser una lista de
vecinos, el símbolo `no-esta`. Y `vecinos?` puede preguntar por el peso.

::: solucion 4-7-09 con-valor-de
:::

**Lo que viene.** Con los pesos se puede sumar el peso de un camino, y buscar el de menor peso. La
anchura ya no sirve para eso, porque cuenta aristas y no minutos: de `centro` a `puerto` hay dos
caminos de dos aristas, por `sur`, de 19 minutos, y por `norte`, de 35, y para la anchura son iguales.
La ruta más corta, con un tope de kilómetros de tierra, es el proyecto del capítulo 7.

**Referencias.** Las tablas y `valor-de` están en la sección 3.9; el laberinto y `caminos-extendidos`,
en el ejemplo `4-7-anchura`.

## Ejercicio 4-7-10 — ¿Es bipartito? {#ejercicio-4-7-10}

**Ejemplos primero.** En las amistades, Ana es blanca; sus vecinos, Bruno y Carla, negros; y Darío,
vecino de los dos, blanco. Eva y Fabio son otra componente, que empieza otra vez de blanco. En un
triángulo, `a` es blanco, `b` negro, y `c` tendría que ser negro por `a` y blanco por `b`: no se
puede. Un ciclo con una cantidad impar de nodos nunca se puede pintar; uno par, siempre.

**Los casos.** Es el recorrido en profundidad, con la tabla de colores en lugar de la lista de
visitados. Pintar `n` con el color `c`:

1. si `n` ya tiene color, y es `c`, todo sigue bien y la tabla no cambia;
2. si ya tiene el otro color, hay un conflicto: `#f`;
3. si no tiene color, se lo pinta con `c`, y se pintan sus vecinos con el otro color.

El `#f` tiene que atravesar todo: `coloreado-lista` y `coloreado-todos` lo reciben como tabla y lo
devuelven sin hacer nada. Como el grafo puede tener varias componentes, cada nodo que quedó sin pintar
empieza una nueva, de blanco.

**Una versión intermedia que falla.** Si la tabla solo sirve de visitados, y un nodo con color se
saltea sin mirar cuál:

```scheme sin-ejecutar
(define (coloreado-desde n c g colores)
  (if (assq n colores)
      colores
      (coloreado-lista (vecinos n g) (otro-color c) g (cons (cons n c) colores))))
```

pinta el triángulo `a` blanco, `b` negro, `c` blanco, y al volver de `c` a `a` no ve el problema:
devuelve una tabla en la que `a` y `c`, que son vecinos, son los dos blancos. La pregunta por el color
es la que descubre el ciclo impar.

::: solucion 4-7-10
:::

**Por qué funciona.** Si el grafo se puede pintar, en cada componente hay solo dos maneras de
hacerlo, y una de ellas pinta de blanco al primer nodo. El recorrido sigue esa única manera, y no
encuentra conflictos. Si no se puede, algún par de vecinos tendría que tener el mismo color, y el
recorrido lo encuentra al pasar por la arista que los une.

**Ambigüedades.** La tabla puede tener los pares en cualquier orden, y por eso las pruebas comprueban
que el coloreo sea correcto, y no que sea una tabla en particular. Un grafo sin aristas es bipartito,
y uno sin nodos también.

**Otras soluciones.** En anchura, con una cola de pares `(nodo . color)`: los nodos a distancia par
del primero quedan blancos, y los de distancia impar, negros. Es la misma cola de la sección, con un
dato más en cada pendiente.

::: solucion 4-7-10 en-anchura
:::

**Referencias.** El recorrido en profundidad y la plantilla «Recorrido de un grafo con los visitados»
están en la sección; las tablas, en la 3.9.

## Ejercicio 4-7-11 — Grados y coloreo {#ejercicio-4-7-11}

**Ejemplos primero.** En `regiones`:

| Región | Grado | Color |
|---|---|---|
| `centro` | 4 | 1 |
| `norte` | 3 | 2 |
| `oeste` | 3 | 3 |
| `este` | 3 | 3 |
| `sur` | 3 | 2 |
| `isla` | 0 | 1 |

`nodos-por-grado` da `(centro norte oeste este sur isla)`: `centro`, de grado 4, primero; las cuatro
de grado 3 en su orden; y `isla` al final.

**Parte A.** El grado es el largo de la lista de vecinos.

**Parte B.** Es la inserción ordenada de la sección 3.6, con el grado como clave y de mayor a menor.
La comparación tiene que ser `>=`, no `>`: el nodo que se inserta venía **antes** que los de la lista
ordenada, y con `>=` queda delante de los de su mismo grado. Con `>`, los empates se invertirían:
`(nodos-por-grado triangulo)` daría `(c b a)`.

**Parte C.** El método va por rondas, una por color. Con el color 1, se recorren los nodos en orden:
`centro` se pinta; `norte`, `oeste`, `este` y `sur` son vecinos de `centro`, y no; `isla` sí. Con el
2: `norte` se pinta; `oeste` y `este` son vecinos de `norte`; `sur` no es vecino de ningún nodo con
el 2, y se pinta. Con el 3, `oeste` y `este`, que no son vecinos entre sí. Ya no queda ninguna sin
color.

Cada ronda necesita saber dos cosas de cada nodo: si ya tiene color, y si tiene algún vecino con el
color de la ronda. Las dos salen de la tabla de colores, que va pasando de nodo en nodo como los
visitados.

**Una versión intermedia que falla.** Si la ronda pregunta solo si el nodo tiene un vecino **ya
pintado**, de cualquier color, en la segunda ronda no pinta nada: todos los nodos sin color tienen a
`centro` de vecino. La ronda tiene que mirar solo el color que está repartiendo.

::: solucion 4-7-11
:::

**Por qué funciona.** Un nodo se pinta con un color solo si ninguno de sus vecinos lo tiene, así que
dos vecinos nunca comparten color. Cada ronda pinta al menos un nodo, el primero sin color, porque al
empezar la ronda nadie tiene todavía el color nuevo: el método termina. No siempre usa la menor
cantidad de colores posible, pero suele usar pocas, porque empieza por los nodos más difíciles, los de
más vecinos.

**Ambigüedades.** Los colores son números, como en L-99, y no nombres. El orden de los nodos de igual
grado decide los colores; el enunciado lo fija para que las pruebas puedan preguntar el color de cada
nodo.

**Otras soluciones.** Ordenar por selección en lugar de inserción: sacar cada vez el de mayor grado.
Y hacer las rondas sobre los nodos que faltan, quitando los pintados después de cada una, con la
lista de los pintados en la ronda aparte: un nodo se pinta si no es vecino de ninguno de ellos.

::: solucion 4-7-11 quitando-los-pintados
:::

**Referencias.** La inserción ordenada y el ordenamiento por inserción están en la sección 3.6; el
coloreo con dos colores, en el ejercicio 4-7-10.

## Ejercicio 4-7-12 — Prerrequisitos de materias {#ejercicio-4-7-12}

**Parte A.** Los prerrequisitos de una materia son los nodos que alcanza el recorrido desde ella,
salvo ella misma, que es el primero. `(cdr (recorrido-en-profundidad materia plan))`, escrito con
`visitados-desde`. Para `datos`: el recorrido va a `paradigmas`, de ahí a `sintaxis`, a `discreta` y
a `algoritmos`; vuelve a `paradigmas`, cuyo segundo vecino, `algoritmos`, ya está. El resultado es
`(paradigmas sintaxis discreta algoritmos)`: `algoritmos` se pide dos veces y aparece una.

**Parte B, la trampa.** La primera idea es buscar un nodo visitado dos veces. Pero en
`((a b c) (b d) (c d) (d))`, a `d` se llega por `b` y por `c`, y no hay ningún ciclo: es el diamante
de la sección. En el plan de estudios pasa lo mismo con `algoritmos`. Un ciclo es volver a un nodo
**del camino que se está siguiendo**, no a uno cualquiera ya visitado.

**Los casos.** Por eso hacen falta dos listas. `en-curso` son las materias del camino actual, que crece
al bajar y no vuelve; `terminados`, las materias ya exploradas enteras, que va de una llamada a la
siguiente como los visitados. Explorar `n`:

1. si `n` está en curso, se volvió a un nodo del camino: hay un ciclo, `#f`;
2. si ya está terminado, se sabe que desde él no hay ciclos: los terminados no cambian;
3. si no, se exploran sus vecinos con `n` en curso; si ninguno encuentra un ciclo, `n` pasa a
   terminado.

Como en la tabla de colores del ejercicio 4-7-10, el `#f` atraviesa todas las llamadas. Y se explora
desde cada materia, porque el plan puede tener partes que no se tocan.

**El diseño, con la trampa a la vista.** En el diamante, desde `a`: en curso `(a)`, se explora `b`;
en curso `(b a)`, se explora `d`, que no tiene vecinos y termina. Terminados: `(d)`; después `b`
termina: `(b d)`. Se explora `c` con `(c a)` en curso: su vecino `d` ya está terminado, no en curso.
No hay ciclo. Si en lugar de terminados se usaran los visitados de siempre, `d` contaría como un
ciclo.

::: solucion 4-7-12
:::

**Por qué funciona.** Si hay un ciclo, la exploración entra en él por algún nodo, y al dar la vuelta
vuelve a ese nodo mientras sigue en curso: lo encuentra. Si no hay ciclo, un nodo en curso no puede
aparecer otra vez abajo de sí mismo, porque eso sería un camino de él a él: no hay falsas alarmas.

**Lo que se relaciona.** La lista de materiales del ejercicio 4-4-30 es un grafo como este: cada
producto apunta a sus partes. La explosión de ese ejercicio termina porque la lista no tiene ciclos;
`circular?` es la pregunta que habría que hacer antes de confiar en eso.

**Otras soluciones.** Más simple y más lenta: una materia está en un ciclo si se llega a ella desde sus
propios prerrequisitos, con un recorrido desde ellas. Un recorrido por materia, en lugar de uno solo.

::: solucion 4-7-12 cada-materia
:::

**Referencias.** El recorrido en profundidad está en el ejemplo `4-7-profundidad`; la lista de
materiales, en el ejercicio 4-4-30.

## Ejercicio 4-7-13 — Misioneros y caníbales {#ejercicio-4-7-13}

**Parte A.** `final?` pregunta que no quede nadie en la orilla izquierda y que el bote esté en la
derecha: con el bote del otro lado no es el final, aunque las cuentas den cero. `valido?` pregunta
las dos orillas: en la izquierda hay `m` misioneros y `c` caníbales, y en la derecha, `3 - m` y
`3 - c`. Una orilla está segura si no tiene misioneros, o si tiene tantos como caníbales o más. Las
cantidades también tienen que estar entre 0 y 3: un viaje desde una orilla con un solo misionero que
lleve dos daría −1.

**Parte B.** Un viaje lleva `(misioneros . canibales)` desde la orilla donde está el bote: si sale de
la izquierda, se restan; si vuelve, se suman. `despues-del-viaje` arma el estado nuevo para un viaje,
y `siguientes-con` se queda con los válidos, en el orden de `viajes`. Desde el inicial, `(1 . 0)` y
`(2 . 0)` dejan dos misioneros solos con tres caníbales, y `(0 . 1)`, `(0 . 2)` y `(1 . 1)` son
válidos: `((3 2 der) (3 1 der) (2 2 der))`.

**Parte C.** Es el camino más corto del laberinto, con estados en lugar de casillas y `siguientes` en
lugar de `vecinos`: el grafo no está escrito en ningún lado, se lo calcula a medida que se lo recorre.
Cada camino de la cola es la lista de los estados recorridos, al revés, y se extiende con los estados
siguientes que no están en él. Es el acumulador de *How to Design Programs*: el invariante es que el
camino lleva del estado de partida al primero de la lista. Los estados son listas, y se comparan con
`member`, que usa `equal?`; `memq` no los reconocería.

Desde el inicial, la anchura encuentra una sucesión de once viajes:

```text
(3 3 izq) (3 1 der) (3 2 izq) (3 0 der) (3 1 izq) (1 1 der)
(2 2 izq) (0 2 der) (0 3 izq) (0 1 der) (1 1 izq) (0 0 der)
```

Cruzan dos caníbales y vuelve uno; cruzan otros dos y vuelve uno; cruzan dos misioneros y vuelven un
misionero y un caníbal; cruzan dos misioneros y vuelve un caníbal; cruzan dos caníbales y vuelve un
misionero, que cruza con el último caníbal. La versión más conocida termina con un caníbal que lleva a
los otros dos de a uno; esta sale distinta porque `viajes` prueba primero llevar un misionero solo.

**Una versión intermedia que falla.** Con la profundidad, la búsqueda también termina, porque no
repite estados dentro de un camino, pero la primera solución que encuentra no tiene por qué ser la
más corta. Y sin la pregunta por los estados del camino, ni siquiera termina: de `(3 3 izq)` a
`(3 2 der)` y de vuelta a `(3 3 izq)`, para siempre. La anchura sin esa pregunta sí termina en este
problema, porque hay solución, pero la cola crece mucho más.

::: solucion 4-7-13
:::

**Ambigüedades.** Hay más de una solución de once viajes; cuál da la búsqueda depende del orden de
`viajes`. Por eso las pruebas comprueban que la sucesión sea válida y tenga doce estados, y no una
sucesión en particular. La regla de la minoría se aplica en cada orilla con el bote ya descargado.

**Otras soluciones.** Un estado al que ya llegó otro camino de la cola no se vuelve a extender: el que
llegó primero lo hizo con menos viajes o con los mismos. Es la mejora que la sección propone para el
laberinto: una lista más, la de los estados ya alcanzados.

::: solucion 4-7-13 estados-ya-vistos
:::

**Referencias.** El camino más corto, la cola y `caminos-extendidos` están en el ejemplo
`4-7-anchura`; el registro con constructor y selectores, en la sección 4.1.
