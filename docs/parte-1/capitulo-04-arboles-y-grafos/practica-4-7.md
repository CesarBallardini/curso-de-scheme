# Práctica de la sección 4.7

Ejercicios de la sección «[4.7 Grafos](./seccion-4-7.md)» del [capítulo 4](./index.md). Los
marcados con ★, «Todos los caminos acíclicos», «Componentes conexas» y «El grafo de un proceso
productivo», están en el texto de la sección. Los de esta página están ordenados por dificultad, y
son más de los que caben en la semana: el recorrido sugerido es **4-7-04**, **4-7-05** y **4-7-07**,
unos cuarenta y cinco minutos en total. El resto es práctica optativa, con solución y pruebas. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-4-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un grafo es una lista de adyacencia, `((nodo vecino …) …)`,
y se usa a través de `vecinos` y `nodos`, que los ejercicios dan ya escritas. Los nodos son
símbolos y se comparan con `eq?` y `memq`.

## Dificultad (1)

::: predecir 4-7-04 El orden de visita, a mano
**(1)** El bloque trae `recorrido-en-profundidad` y `recorrido-en-anchura`, de la sección, y dos
grafos dirigidos: `paginas`, el sitio web de la sección, y `dibujado`, que es este:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  s -> t
  s -> u
  t -> v
  u -> v
  u -> w
  v -> x
  w -> x
  x -> s
}
```

Los vecinos de cada nodo están en orden alfabético. Predecir, siguiendo el dibujo, la lista que
devuelve cada recorrido. Una búsqueda cuyo objetivo nunca se cumple recorre todo lo que alcanza,
y lo visita en este mismo orden: así se ve en qué orden explora cada estrategia.

<small>Fuentes: L13-ej11, P3-2d.</small>
:::

[Solución del ejercicio 4-7-04](./soluciones-4-7.md#ejercicio-4-7-04)

::: predecir 4-7-05 ¿Por qué no termina?
**(1)** `hay-camino-ingenuo?` responde si hay un camino de un nodo a otro, sin visitados ni
evitados: si el origen no es el destino, pregunta lo mismo desde cada vecino, en orden. `arbol` es
`((a b c) (b d e) (c) (d) (e))`, y `red`, la red de la guía de la sección.

- **A.** Predecir el valor de cada llamada, o `no-termina`.
- **B.** Decidir si cada afirmación es verdadera o falsa.

<small>Fuentes: P3-W2, HtDP2e-ej-473, HtDP2e-ej-520, DP-Q7.1-7.</small>
:::

::: ejercicio 4-7-05 Una salida por nodo
**C (2).** En un grafo **de una salida**, cada nodo tiene exactamente un vecino, el siguiente, y el
grafo se escribe como la tabla de los pares `(nodo . siguiente)`. En `vueltas`, que es
`((a . b) (b . c) (c . a) (d . c))`, de `d` se pasa a `c`, y de ahí se da vueltas por `a`, `b` y `c`.
El bloque trae `llega-ingenuo?`, que sigue las flechas hasta llegar al destino, y no termina si el
destino no está en el ciclo en el que entra.

Escribir `llega?`, que responde lo mismo, pero devuelve `#f` en cuanto vuelve a un nodo por el que ya
pasó. `(llega? 'd 'a vueltas)` es `#t`, y `(llega? 'a 'd vueltas)`, `#f`.

<small>Fuentes: HtDP2e-ej-492.</small>
:::

[Solución del ejercicio 4-7-05](./soluciones-4-7.md#ejercicio-4-7-05)

::: ejercicio 4-7-06 Los ciclos que pasan por un nodo
**(1)** El bloque trae `caminos-entre`, la solución del ejercicio 4-7-01. Escribir `ciclos`, que
recibe un nodo y un grafo, y devuelve todos los ciclos que empiezan y terminan en ese nodo sin
repetir ningún otro, primero los que salen por su primer vecino. En la red de la guía,
`(ciclos 'a red)` es `((a b c e a) (a b d a) (a b d e a))`. En un grafo no dirigido también cuentan
las idas y vueltas por una misma arista, como `(ana bruno ana)`.

<small>Fuentes: L99-P82.</small>
:::

[Solución del ejercicio 4-7-06](./soluciones-4-7.md#ejercicio-4-7-06)

## Dificultad (2)

::: ejercicio 4-7-07 Cambiar una línea
**(2)** El bloque trae la anchura de la sección, `visitados-en-anchura`, con la agenda escrita
directamente con `car`, `cdr` y `append`.

- **A.** Escribir `visitados-con-pila`, el recorrido en profundidad con una agenda que funciona como
  pila, copiando `visitados-en-anchura` y cambiando una sola línea. `recorrido-con-pila` tiene que dar
  lo mismo que `recorrido-en-profundidad`: desde `inicio`, en `paginas`,
  `(inicio cursos scheme ejercicios prolog noticias)`.
- **B.** El bloque trae `caminos-con-pila`, que arma **todos** los caminos sin repetir nodos de un
  origen a un destino, con una agenda de caminos: es la profundidad, y los da en el orden del
  ejercicio 4-7-01. Escribir `caminos-con-cola`, la misma búsqueda en anchura, cambiando una línea.
  En `rutas`, de `p` a `t`, da `((p q s t) (p r s t) (p q r s t))`: los caminos salen de menos aristas
  a más.
- **C.** `profundidad-con-error` intenta lo mismo que la parte A de otra manera: al apilar los
  vecinos de un nodo, deja afuera los ya visitados, y al sacar un nodo de la pila no pregunta nada.
  Tiene un error. Definir `grafo-que-falla` y `nodo-de-partida`, un grafo y un nodo con los que
  `profundidad-con-error` no da el recorrido en profundidad.

Recibir la manera de armar la agenda como argumento, y escribir una sola búsqueda para las dos, es
una etapa del proyecto del capítulo 7.

<small>Fuentes: P3-1, FT98-PS6-C1, TEC-EX-26, TEC-T1-2.8, FT98-PS6-T2.</small>
:::

[Solución del ejercicio 4-7-07](./soluciones-4-7.md#ejercicio-4-7-07)

::: ejercicio 4-7-08 ¿Hay camino entre todo par?
**(2)** El bloque trae `camino`, de la sección, con sus definiciones internas.

- **A.** Escribir las pruebas de `camino`: definir `casos-de-camino`, una lista de casos, cada uno una
  lista `(origen destino grafo resultado)` con el resultado que tiene que dar
  `(camino origen destino grafo)`. **Verificar** comprueba que los resultados sean los de `camino`, y
  que los casos descubran cinco versiones equivocadas: una que no pone el destino al final del
  camino, otra que no pone el origen, otra que no vuelve atrás, otra que responde `()` en lugar de
  `#f`, y otra que se equivoca cuando el origen es el destino.
- **B.** Escribir `camino-entre-todo-par?`, que dice si hay un camino de cada nodo del grafo a cada
  uno de los otros. La red de la guía lo cumple; el sitio web, no, porque de `noticias` no sale ningún
  enlace.

<small>Fuentes: HtDP2e-ej-472.</small>
:::

[Solución del ejercicio 4-7-08](./soluciones-4-7.md#ejercicio-4-7-08)

::: ejercicio 4-7-09 Un grafo con pesos
**(2)** En un grafo **con pesos**, cada arista lleva un número. Cada fila es
`(nodo (vecino . peso) …)`: en `barrios`, el peso son los minutos de viaje de un barrio al otro, y
no siempre hay arista en los dos sentidos: de `norte` se va a `alto`, y de `alto` no sale ninguna.
Escribir:

- `nodo?`, si el nodo tiene una fila en el grafo;
- `vecinos-con-peso`, la lista de pares `(vecino . peso)` de un nodo, o `()` si no tiene fila;
- `vecinos`, solo los nombres de los vecinos, en el mismo orden;
- `vecinos?`, si hay una arista de un nodo a otro;
- `peso`, el peso de la arista de un nodo a otro, o `#f` si no hay ninguna:
  `(peso 'sur 'puerto barrios)` es `7`;
- `caminos-extendidos`, que recibe un camino al revés, con el último nodo adelante, y devuelve los
  caminos que lo siguen un paso más, sin volver a un nodo del camino, como en el laberinto de la
  sección: `(caminos-extendidos '(norte centro) barrios)` es `((puerto norte centro) (alto norte
  centro))`.

La ruta más corta en minutos, que puede no ser la de menos aristas, es del proyecto del capítulo 7.

<small>Fuentes: TEC-EX-25.</small>
:::

[Solución del ejercicio 4-7-09](./soluciones-4-7.md#ejercicio-4-7-09)

::: ejercicio 4-7-10 ¿Es bipartito?
**(2)** Un grafo no dirigido es **bipartito** si sus nodos se pueden pintar de dos colores, blanco y
negro, de manera que cada arista una un nodo blanco con uno negro. Escribir:

- `coloreo-en-dos`, que devuelve una tabla que asocia a cada nodo su color, `blanco` o `negro`, con
  los dos extremos de cada arista de distinto color, o `#f` si no hay ninguna. La tabla puede venir
  en cualquier orden: **Verificar** comprueba que pinte bien.
- `bipartito?`, si el grafo se puede pintar así.

Se puede recorrer el grafo pintando cada nodo del color contrario al de quien lo visitó, con la tabla
de colores como argumento, que hace también de lista de visitados. Las amistades de la sección son
bipartitas; un triángulo no lo es.

<small>Fuentes: L99-P89.</small>
:::

[Solución del ejercicio 4-7-10](./soluciones-4-7.md#ejercicio-4-7-10)

::: ejercicio 4-7-11 Grados y coloreo
**(2)** El **grado** de un nodo de un grafo no dirigido es la cantidad de vecinos que tiene. En
`regiones`, dos regiones de un mapa son vecinas si tienen frontera.

- **A.** Escribir `grado`.
- **B.** Escribir `nodos-por-grado`, los nodos de mayor a menor grado, y, a igual grado, en el orden
  de `(nodos g)`. La inserción ordenada de la sección 3.6 sirve, con el grado como clave.
- **C.** Escribir `coloreo`, que pinta los nodos con los colores 1, 2, 3, … por el método de Welsh y
  Powell, y devuelve la tabla de cada nodo con su color. Se recorren los nodos en el orden de
  `nodos-por-grado` y se pinta con el color 1 cada nodo que no tiene color y no es vecino de ninguno
  ya pintado con 1. Después se hace lo mismo con el color 2, y así hasta que no quede ninguno sin
  pintar. En `regiones`, `centro` y `isla` quedan con el 1, `norte` y `sur` con el 2, y `oeste` y
  `este` con el 3.

<small>Fuentes: L99-P86.</small>
:::

[Solución del ejercicio 4-7-11](./soluciones-4-7.md#ejercicio-4-7-11)

## Dificultad (3)

::: ejercicio 4-7-12 Prerrequisitos de materias
**(3)** En `correlativas`, cada fila es una materia de un plan de estudios y las que hay que tener
aprobadas para cursarla. Es un grafo dirigido.

- **A.** Escribir `prerrequisitos`, todas las materias que hay que aprobar antes de una, directa o
  indirectamente, en el orden en que las visita la profundidad y sin la materia misma. Para
  `paradigmas`, son `(sintaxis discreta algoritmos)`.
- **B.** Escribir `circular?`, que dice si alguna materia, por una cadena de correlativas, termina
  pidiéndose a sí misma: si el grafo tiene un ciclo. Cuidado: llegar dos veces a la misma materia no
  es un ciclo. En `((a b c) (b d) (c d) (d))`, a `d` se llega por `b` y por `c`, y no hay ningún
  ciclo. Lo que hay que recordar aparte son las materias del camino que se está siguiendo.

<small>Fuentes: MITP-ps5adv-L3, MITP-ps5adv-L5.</small>
:::

[Solución del ejercicio 4-7-12](./soluciones-4-7.md#ejercicio-4-7-12)

::: ejercicio 4-7-13 Misioneros y caníbales
**(3)** Tres misioneros y tres caníbales tienen que cruzar un río en un bote en el que caben una o dos
personas. En ninguna orilla puede haber misioneros en minoría frente a los caníbales (una orilla sin
misioneros no cuenta), contando a los que acaban de bajar del bote. Un **estado** es `(m c bote)`: cuántos misioneros y cuántos caníbales
hay en la orilla izquierda, y dónde está el bote, `izq` o `der`. El bloque trae el constructor, los
selectores, el estado inicial, `(3 3 izq)`, y `viajes`, lo que puede llevar el bote en un viaje.

Los estados son los nodos de un grafo que no se escribe entero: los vecinos de un estado se calculan.

- **A.** Escribir `final?`, si están todos en la orilla derecha, y `valido?`, si las cantidades están
  entre 0 y 3 y ninguna orilla deja misioneros en minoría.
- **B.** Escribir `siguientes`, los estados válidos a los que se pasa con un viaje del bote, uno por
  cada viaje de `viajes` que da un estado válido, en ese orden: desde el inicial son
  `((3 2 der) (3 1 der) (2 2 der))`.
- **C.** Escribir `solucion`, la sucesión de estados desde uno dado hasta el final con la menor
  cantidad de viajes, buscando en anchura como el camino más corto del laberinto. Cada camino es la
  lista de los estados recorridos, al revés: guarda su propia historia. Desde el inicial hacen falta
  once viajes.

<small>Fuentes: HtDP2e-mp-33.2, HtDP2e-ej-521, HtDP2e-ej-522, HtDP2e-ej-523, HtDP2e-ej-524.</small>
:::

[Solución del ejercicio 4-7-13](./soluciones-4-7.md#ejercicio-4-7-13)
