---
prev:
  text: "7.4 Una búsqueda, dos agendas"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-4
next:
  text: "7.6 Un flujo de caminos ordenados por longitud"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-6
---

# 7.5 La ruta más corta con tope de tierra

Esta etapa responde la pregunta del proyecto: cuál es la ruta más corta entre dos ciudades que no
recorre más de un máximo de kilómetros de tierra. La sección 7.3 ya la respondió por fuerza bruta,
armando todos los caminos para quedarse con uno. La sección 7.4 escribió una búsqueda que se
detiene en el primer camino que llega, y que recibe como argumento la manera de armar la agenda.
Falta elegir esa manera para que el primero que llega sea el más corto, y agregar el tope.

Las dos cosas se escriben en pocas líneas. La segunda, además, obliga a revisar una decisión de la
sección 7.4, la de visitar cada ciudad una sola vez, que con un tope deja de ser correcta.

::: actividad Antes de empezar
Con el noroeste del mapa a la vista (cada carretera dice sus kilómetros y, después de la barra,
cuántos son de tierra; las punteadas tienen tierra), y sin escribir código:

```dot
graph {
  layout=neato
  inputscale=33
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  edge [fontsize=11]
  "arad" [pos="91,492!"]
  "zerind" [pos="108,531!"]
  "oradea" [pos="131,571!"]
  "sibiu" [pos="207,457!"]
  "timisoara" [pos="94,410!"]
  "rimnicu-vilcea" [pos="233,410!"]
  "arad" -- "zerind" [label="75 / 0"]
  "arad" -- "sibiu" [label="140 / 50", style=dashed]
  "arad" -- "timisoara" [label="118 / 0"]
  "oradea" -- "zerind" [label="71 / 15", style=dashed]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed]
}
```

1. ¿Cuál es la ruta más corta de `arad` a `rimnicu-vilcea`? ¿Y la más corta con 60 km de tierra
   como máximo?
2. ¿Por qué ciudad pasan las dos? ¿Con cuánta tierra llega cada una a esa ciudad?
3. La búsqueda de la sección 7.4 visita cada ciudad una sola vez: el primer camino que llega a una
   ciudad la ocupa, y los que llegan después se descartan. Si los caminos salieran de la agenda de
   más corto a más largo, ¿cuál llegaría primero a `sibiu`? ¿Qué pasaría con la segunda ruta?
:::

## La agenda ordenada por longitud

La anchura saca los caminos parciales en el orden en que entraron, y por eso el primero que llega
es el de menos tramos. Para que el primero que llega sea el de menos **kilómetros**, la agenda
tiene que entregar los caminos por kilómetros: el más corto primero. Es la combinación que
anunció la sección 7.4: juntar los caminos nuevos con la agenda que quedaba y ordenar el
resultado por longitud.

::: ejemplo 7-5-agenda-ordenada la agenda ordenada por longitud y el contraejemplo de las visitadas
<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

- **Qué calcula.** Con la combinación `por-longitud`, la `busqueda` de la sección 7.4 da la ruta
  más corta, sin cambiar una letra de `busqueda`. De `arad` a `bucharest` da la de 418 km, por
  `sibiu`, `rimnicu-vilcea` y `pitesti`, la que la anchura no encontraba: la anchura da la de
  `fagaras`, de 450 km, porque tiene un tramo menos. Después, el bloque mide las piezas del
  problema que trae el tope.
- **Lo que trae el bloque.** Los dos mapas; las barreras y `tramo-entre`, de la sección 7.1; los
  plegados y `filtrar`, del capítulo 5; la longitud y la tierra de un recorrido, de la sección 7.2;
  y `extremo`, `extensiones` y `busqueda`, de la sección 7.4, tal como quedaron.
- **La longitud de un camino parcial.** Un camino parcial va al revés, con el extremo adelante.
  `longitud-del-recorrido` lo mide igual: el mapa es no dirigido, cada tramo mide lo mismo en las
  dos direcciones, y la suma no depende del orden. `(sibiu arad)` mide 140, como `(arad sibiu)`, y
  `(arad)`, sin tramos, mide 0.
- **`por-longitud`** recibe el mapa y devuelve la combinación. Hace falta el mapa para medir, y la
  combinación tiene que recibir solamente los caminos nuevos y la agenda, porque así la llama
  `busqueda`. Es una **fábrica**, como las de la sección 5.3: la `lambda` de adentro recuerda el
  mapa que recibió la de afuera.
- **La combinación** junta la agenda y los nuevos con `append` y los ordena con `sort`, la de la
  biblioteca del curso, que recibe la lista y la comparación. La comparación es una `lambda` de dos
  caminos que pregunta si el primero es más corto que el segundo. El `sort` del curso es estable:
  dos caminos de la misma longitud quedan en el orden en que estaban, los viejos antes que los
  nuevos.
- **Las dos llamadas a `(por-longitud rumania-noroeste)`** muestran la combinación sola. Con la
  agenda vacía, ordena las tres extensiones de `(arad)`: `zerind` está a 75 km, `timisoara` a 118
  y `sibiu` a 140. Con un camino esperando, `(oradea zerind arad)`, de 146 km, las dos extensiones
  de `(sibiu arad)` quedan detrás de él, en orden: la de `rimnicu-vilcea`, de 220, y la de `oradea`
  por `sibiu`, de 291.
- **La ruta más corta.** `busqueda` recibe un objetivo, `(lambda (ciudad) (eq? ciudad
  'rimnicu-vilcea))`, y la combinación. Lo demás lo hace igual que en la sección 7.4: saca el
  primer camino, descarta los que terminan en una ciudad visitada, y responde con el primero que
  termina en el destino.
- **El tope, por piezas.** El primer camino que la agenda ordenada lleva a `sibiu` es el directo,
  `(arad sibiu)`, con 50 km de tierra. El que da la vuelta por `zerind` y `oradea` es más largo y
  lleva 25. De `sibiu` a `rimnicu-vilcea` hay 30 más. Con un tope de 60, la ruta que sigue del
  camino directo, con 80, no sirve, y la que sigue del otro, con 55 y 377 km, sí.
- **`extensiones-sin-ciclos`** es nueva en el proyecto (también la pide la práctica 7-4-05, que
  es optativa). Sigue un camino hacia las vecinas de su extremo que no están en el mismo camino.
  No mira ninguna lista de visitadas. Desde
  `(sibiu arad)` da las dos extensiones, y desde `(sibiu oradea zerind arad)`, solo la de
  `rimnicu-vilcea`: las otras dos vecinas de `sibiu` ya están en el camino. En cambio,
  `extensiones`, con `oradea` entre las visitadas, pierde una extensión de `(sibiu arad)`, la que
  `extensiones-sin-ciclos` conserva.

Para probar una variante: cambiar en `por-longitud` el `<` por `>` y ver qué ruta da `busqueda` de
`arad` a `bucharest` (la agenda queda al revés: sale el camino más largo); pedir la ruta más corta
de `timisoara` a `oradea` en el noroeste y medirla; cambiar los 140 km de la carretera de `arad` a
`sibiu` por 300, en las dos filas, y predecir cuál es ahora la ruta más corta de `arad` a
`rimnicu-vilcea`.

## La agenda, paso a paso

Esta es la agenda antes de cada paso, de `arad` a `rimnicu-vilcea` en el noroeste, con la longitud
de cada camino. El primero de cada celda es el que sale:

| Paso | Agenda (km) | Visitadas antes del paso |
|---|---|---|
| 1 | `(arad)` 0 | ninguna |
| 2 | `(zerind arad)` 75<br>`(timisoara arad)` 118<br>`(sibiu arad)` 140 | `arad` |
| 3 | `(timisoara arad)` 118<br>`(sibiu arad)` 140<br>`(oradea zerind arad)` 146 | `arad`, `zerind` |
| 4 | `(sibiu arad)` 140<br>`(oradea zerind arad)` 146 | `arad`, `zerind`, `timisoara` |
| 5 | `(oradea zerind arad)` 146<br>`(rimnicu-vilcea sibiu arad)` 220<br>`(oradea sibiu arad)` 291 | las anteriores y `sibiu` |
| 6 | `(rimnicu-vilcea sibiu arad)` 220<br>`(oradea sibiu arad)` 291 | las anteriores y `oradea` |

En el paso 2 la agenda ya no está en el orden de la fila del mapa sino en el de los kilómetros:
`zerind` sale primero porque está más cerca. En el paso 2 sale `(zerind arad)` y entra
`(oradea zerind arad)`, de 146 km, que se ubica al final porque es el más largo. En el paso 5,
`(oradea zerind arad)` sale antes que `(rimnicu-vilcea sibiu arad)`: los dos tienen dos tramos, y
manda la longitud, 146 contra 220. Y en el paso 6 sale el primer camino que llega a `rimnicu-vilcea`, el de
220 km. El camino `(oradea sibiu arad)` queda en la agenda sin salir: llega a una ciudad ya
visitada, y además es más largo que la respuesta.

## Por qué el primero que llega es el más corto

Cuando un camino sale de la agenda ordenada, todos los que quedan son tan largos como él o más. Y
seguir un camino nunca lo acorta: cada tramo suma kilómetros. Así que cualquier otra ruta al
destino, que tendría que empezar como alguno de los caminos de la agenda y seguir desde ahí, mide
por lo menos lo mismo que el que acaba de salir. Si ese camino termina en el destino, ninguna ruta
es más corta.

Por eso la pregunta por el destino se hace cuando el camino **sale** de la agenda, y no cuando
entra. De `arad` a `bucharest`, el camino por `fagaras`, de 450 km, entra en la agenda cuando sale
`(fagaras sibiu arad)`, de 239 km: ya llega a `bucharest`, pero todavía no es la respuesta. En la
agenda espera `(pitesti rimnicu-vilcea sibiu arad)`, de 317 km, que sale antes que él y deja entrar
el camino de 418 km. Solo cuando un camino que llega al destino es el primero de la agenda se sabe
que ningún otro lo puede mejorar. Una búsqueda que respondiera con el primer camino que entra
daría aquí la ruta de 450 km.

El mismo razonamiento dice por qué, **sin tope**, la lista de visitadas no pierde nada. La primera
vez que sale un camino a una ciudad, es el más corto hasta ella. Otro camino que llegue después a
esa ciudad es más largo, y todo lo que se puede hacer siguiéndolo se puede hacer, más corto,
siguiendo el primero. Descartarlo es un ahorro, no un riesgo.

Esta manera de buscar se llama **búsqueda de costo uniforme**: la agenda siempre entrega el camino
de menor costo, y el costo aquí son los kilómetros. Funciona con cualquier costo que no sea
negativo; con uno negativo, seguir un camino lo podría acortar, y el razonamiento de arriba deja de
valer.

::: info Una nota: Dijkstra
Edsger Dijkstra publicó en 1959 un algoritmo para la ruta más corta en un grafo con distancias, que
hace lo mismo que esta búsqueda: avanza siempre desde la ciudad más cercana al origen que todavía no
se visitó. Su versión guarda para cada ciudad solo la mejor distancia conocida, en lugar de una
agenda de caminos enteros, y es el punto de partida de los algoritmos que usan los programas de
mapas. La idea, y la razón por la
que es correcta, son las de esta sección.
:::

## El tope de tierra

El tope no puede ir en el objetivo: el objetivo recibe una ciudad, y la tierra es de un camino.
Va en la combinación. Al recibir los caminos nuevos, la combinación descarta los que ya pasaron el
tope y ordena el resto con la agenda. Descartarlos en ese momento es seguro, porque la tierra de un
camino solo puede crecer: un camino que pasó el tope no vuelve a cumplirlo por más que se lo siga.

Con esa combinación y la `busqueda` de la sección 7.4, la búsqueda de `arad` a `rimnicu-vilcea`
con un tope de 60 hace esto. Cada camino lleva su longitud y, después de la barra, su tierra:

| Paso | Agenda (km / tierra) | Qué pasa con el primero |
|---|---|---|
| 1 | `(arad)` 0 / 0 | se extiende |
| 2 | `(zerind arad)` 75 / 0<br>`(timisoara arad)` 118 / 0<br>`(sibiu arad)` 140 / 50 | se extiende |
| 3 | `(timisoara arad)` 118 / 0<br>`(sibiu arad)` 140 / 50<br>`(oradea zerind arad)` 146 / 15 | se extiende, sin extensiones |
| 4 | `(sibiu arad)` 140 / 50<br>`(oradea zerind arad)` 146 / 15 | se extiende; la extensión a `rimnicu-vilcea`, con 80 de tierra, se descarta |
| 5 | `(oradea zerind arad)` 146 / 15<br>`(oradea sibiu arad)` 291 / 60 | se extiende, pero `sibiu` ya está visitada |
| 6 | `(oradea sibiu arad)` 291 / 60 | `oradea` ya está visitada: se descarta |

La agenda se vacía y la respuesta es `#f`, aunque la ruta existe. En el paso 4 el camino directo
visita `sibiu` con 50 de tierra, y desde ahí no se puede seguir a `rimnicu-vilcea`. En el paso 5,
el camino por `oradea` podría llegar a `sibiu` con solo 25, pero `sibiu` ya está visitada y
`extensiones` no la ofrece.

En el mapa entero el error es peor, porque no se nota. De `arad` a `bucharest` con un tope de 60,
esta búsqueda responde la ruta del sur, por `timisoara`, `lugoj`, `mehadia`, `drobeta`, `craiova`
y `pitesti`, de 733 km. La más corta dentro del tope mide 607: va a `sibiu` por `zerind` y
`oradea`, con 25 de tierra, y sigue por `fagaras`. Pero `sibiu` quedó visitada por el camino
directo, que llega con 50, y por `fagaras` suma 25 más: 75, demasiado.

La razón es la de la sección anterior, leída al revés. Sin tope, llegar a una ciudad por un camino
o por otro da lo mismo, salvo por los kilómetros, y el primero que llega es el mejor. Con tope, dos
caminos que llegan a la misma ciudad son distintos también por **cuánta tierra les queda**: el más
corto puede haber gastado tanta que ya no puede seguir, y el más largo, no. La ciudad sola no dice
todo lo que importa del camino. La práctica 7-4-05, que no hace falta haber hecho, encuentra lo
mismo con un límite de tramos.

La solución es recordar menos: que cada camino evite solo sus propios ciclos, con
`extensiones-sin-ciclos`, y que no haya una lista de visitadas compartida. Es otra búsqueda,
`busqueda-sin-ciclos`, que la etapa escribe al lado de `busqueda`, sin tocarla. Con la misma
combinación, hace esto:

| Paso | Agenda (km / tierra) |
|---|---|
| 1 | `(arad)` 0 / 0 |
| 2 | `(zerind arad)` 75 / 0<br>`(timisoara arad)` 118 / 0<br>`(sibiu arad)` 140 / 50 |
| 3 | `(timisoara arad)` 118 / 0<br>`(sibiu arad)` 140 / 50<br>`(oradea zerind arad)` 146 / 15 |
| 4 | `(sibiu arad)` 140 / 50<br>`(oradea zerind arad)` 146 / 15 |
| 5 | `(oradea zerind arad)` 146 / 15<br>`(oradea sibiu arad)` 291 / 60 |
| 6 | `(oradea sibiu arad)` 291 / 60<br>`(sibiu oradea zerind arad)` 297 / 25 |
| 7 | `(sibiu oradea zerind arad)` 297 / 25 |
| 8 | `(rimnicu-vilcea sibiu oradea zerind arad)` 377 / 55 |

Los cinco primeros pasos son iguales. En el paso 5, `(oradea zerind arad)` sí puede seguir a
`sibiu`, porque `sibiu` no está en ese camino. En el paso 6 sale `(oradea sibiu arad)`, que
también se extiende, pero no deja nada en la agenda: de las dos vecinas de `oradea`, `sibiu` ya
está en el camino, y la extensión a `zerind` lleva 75 km de tierra y pasa el tope. En el
paso 7, `sibiu` sale por segunda vez, ahora con 25 de tierra, y su extensión a `rimnicu-vilcea`
cabe en el tope. En el paso 8 llega la ruta de 377 km.

El razonamiento de la sección anterior sigue valiendo: todos los caminos de la agenda están dentro
del tope, y el primero que llega al destino es el más corto de ellos. Y la búsqueda termina,
porque los caminos sin ciclos de un mapa son finitos. A cambio, trabaja más que con las visitadas:
una ciudad puede salir de la agenda varias veces, una por cada camino que llega a ella dentro del
tope. Sigue trabajando menos que la fuerza bruta. De `arad` a `bucharest`, la fuerza bruta arma 62
caminos parciales para responder, y esta búsqueda, 26 sin tope y 22 con un tope de 60. La práctica
7-5-04 hace esas cuentas, y prueba una manera de descartar caminos que no pierde ninguna ruta.

## Las rutas en el mapa

En naranja, la ruta más corta de `arad` a `bucharest` sin tope, de 418 km y 100 de tierra. En azul,
la más corta con un tope de 60, de 607 km y 50 de tierra. Las dos pasan por `sibiu`, y llegan con
distinta tierra: 50 la naranja, 25 la azul.

```dot
graph {
  layout=neato
  inputscale=50
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  edge [fontsize=11]
  "arad" [pos="91,492!"]
  "bucharest" [pos="400,327!"]
  "craiova" [pos="253,288!"]
  "drobeta" [pos="165,299!"]
  "eforie" [pos="562,293!"]
  "fagaras" [pos="305,449!"]
  "giurgiu" [pos="375,270!"]
  "hirsova" [pos="534,350!"]
  "iasi" [pos="473,506!"]
  "lugoj" [pos="165,379!"]
  "mehadia" [pos="168,339!"]
  "neamt" [pos="406,537!"]
  "oradea" [pos="131,571!"]
  "pitesti" [pos="320,368!"]
  "rimnicu-vilcea" [pos="233,410!"]
  "sibiu" [pos="207,457!"]
  "timisoara" [pos="94,410!"]
  "urziceni" [pos="456,350!"]
  "vaslui" [pos="509,444!"]
  "zerind" [pos="108,531!"]
  "arad" -- "zerind" [label="75 / 0", color="#1971c2", penwidth=2.5]
  "arad" -- "sibiu" [label="140 / 50", style=dashed, color="#e8590c", penwidth=2.5]
  "arad" -- "timisoara" [label="118 / 0"]
  "bucharest" -- "urziceni" [label="85 / 0"]
  "bucharest" -- "pitesti" [label="101 / 0", color="#e8590c", penwidth=2.5]
  "bucharest" -- "giurgiu" [label="90 / 20", style=dashed]
  "bucharest" -- "fagaras" [label="211 / 25", style=dashed, color="#1971c2", penwidth=2.5]
  "craiova" -- "drobeta" [label="120 / 0"]
  "craiova" -- "rimnicu-vilcea" [label="146 / 40", style=dashed]
  "craiova" -- "pitesti" [label="138 / 10", style=dashed]
  "drobeta" -- "mehadia" [label="75 / 15", style=dashed]
  "eforie" -- "hirsova" [label="86 / 30", style=dashed]
  "fagaras" -- "sibiu" [label="99 / 0", color="#1971c2", penwidth=2.5]
  "hirsova" -- "urziceni" [label="98 / 0"]
  "iasi" -- "vaslui" [label="92 / 0"]
  "iasi" -- "neamt" [label="87 / 40", style=dashed]
  "lugoj" -- "timisoara" [label="111 / 0"]
  "lugoj" -- "mehadia" [label="70 / 0"]
  "oradea" -- "zerind" [label="71 / 15", style=dashed, color="#1971c2", penwidth=2.5]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed, color="#1971c2", penwidth=2.5]
  "pitesti" -- "rimnicu-vilcea" [label="97 / 20", style=dashed, color="#e8590c", penwidth=2.5]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed, color="#e8590c", penwidth=2.5]
  "urziceni" -- "vaslui" [label="142 / 25", style=dashed]
}
```

La azul es la que perdía la búsqueda con visitadas. Con un tope de 75, la respuesta es otra, la de
450 km por `fagaras`; con uno de 25, la del sur. La práctica 7-5-02 recorre esa escalera.

## La quinta etapa

La etapa escribe la combinación con el tope, la búsqueda sin visitadas, y las dos funciones que
responden la pregunta del proyecto. El bloque trae todo lo de las etapas anteriores que hace falta,
`extensiones-sin-ciclos` y `por-longitud`. **Verificar** prueba las cuatro funciones sobre
`rumania-noroeste`, `rumania` y los dos mapas ocultos, con varios topes. Para `ruta-mas-corta` no
fija una ruta: comprueba que la respuesta sea un recorrido del mapa, sin ciclos, del origen al
destino, dentro del tope, y tan corta como la de la fuerza bruta de la sección 7.3, que las pruebas
traen escrita; y que sea `#f` exactamente cuando la fuerza bruta no encuentra ninguna. Entre esos
casos están los que pierde la búsqueda con visitadas.

::: ejercicio 7-5-01 La ruta más corta con tope de tierra
★ **(3)** Escribir cuatro funciones:

- `por-longitud-con-tope`, que recibe el tope y el mapa y devuelve una combinación: la que descarta
  los caminos nuevos cuya tierra pasa el tope y ordena el resto, junto con la agenda que quedaba,
  por longitud, como `por-longitud`. Un camino con tanta tierra como el tope no lo pasa;
- `busqueda-sin-ciclos`, que recibe lo mismo que `busqueda` y hace lo mismo, sin la lista de
  visitadas: cada paso saca el primer camino de la agenda; si su extremo cumple el objetivo, es la
  respuesta; si no, la agenda que sigue es la combinación de sus `extensiones-sin-ciclos` con el
  resto;
- `ruta-mas-corta`, que recibe el origen, el destino, el tope y el mapa, y da la ruta más corta
  cuya tierra no pasa el tope, o `#f` si no hay ninguna;
- `informe-de-ruta`, que recibe lo mismo y da la lista `(ruta km tierra)`, o `#f`.

`(ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste)` es
`(arad zerind oradea sibiu rimnicu-vilcea)`, e `(informe-de-ruta 'arad 'bucharest 60 rumania)` es
`((arad zerind oradea sibiu fagaras bucharest) 607 50)`.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso. Fuente: FRSF-guia2-ej33,
con el mapa de Rumania en lugar de los datos de la guía.</small>
:::

[Solución del ejercicio 7-5-01](./soluciones-7-5.md#ejercicio-7-5-01)

## Lo que viene

La práctica predice cómo cambia la ruta cuando el tope baja, de un tope que no limita a uno que
ninguna ruta cumple; cambia los kilómetros por otro costo, las horas de viaje de la sección 7.2, y
encuentra la ruta más rápida, que no es la más corta; cuenta cuántos caminos arma cada búsqueda y
descarta los caminos que otro ya supera en kilómetros y en tierra a la vez; y une varias rutas para
pasar por una lista de paradas.

Con esta etapa el proyecto está completo. La sección 7.6, optativa, usa la misma agenda ordenada de
otra manera: en lugar de detenerse en el primer camino que sirve, entrega todos, de a uno y en orden
de longitud, como un flujo del capítulo 6.

Ejercicios de esta sección: [Práctica 7.5](./practica-7-5.md).

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python (MIT). Los
kilómetros de tierra son datos del curso. Fuente: AIMA-3-rumania.</small>
