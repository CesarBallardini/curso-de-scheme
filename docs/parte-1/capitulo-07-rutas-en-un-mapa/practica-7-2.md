# Práctica de la sección 7.2

Ejercicios de la sección «[7.2 Recorridos](./seccion-7-2.md)» del [capítulo 7](./index.md). El
marcado con ★, «¿Es un recorrido del mapa?», es la segunda etapa del proyecto y está en el texto de
la sección. Los de esta página son variaciones y ampliaciones de la etapa, ordenadas por dificultad:
no hacen falta para seguir con el proyecto, y quedan fuera del tiempo de la semana. Si sobra tiempo,
**7-2-02** y **7-2-03** son los que más enseñan, unos cuarenta minutos entre los dos; el tiempo de
viaje de 7-2-03 vuelve en la práctica de la sección 7.5. Las soluciones, explicadas paso a paso,
están en la [página de soluciones](./soluciones-7-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un recorrido es una lista no vacía de ciudades, un mapa es
una tabla con una fila `(ciudad tramo …)` por ciudad, cada tramo es `(destino km tierra)`, y se
usan a través de las barreras del ejemplo 7-1-mapa, que cada bloque trae escritas junto con lo que
haga falta de las etapas anteriores. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap.
3), con las distancias de aima-python (MIT); la tierra es un dato del curso.

## Dificultad (1)

::: predecir 7-2-02 Predecir recorridos
**(1)** Predecir el valor de cada expresión. El contexto trae `rumania-noroeste` y las funciones del
ejercicio 7-2-01, en su solución de referencia: `recorrido-valido?`, `longitud-del-recorrido`,
`tierra-del-recorrido` y `sin-ciclos?`, con `pares-consecutivos` y `tramo-entre`. El mapa es este:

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

Escribir el valor como lo escribe el intérprete, o `error` si la evaluación da un error.
:::

[Solución del ejercicio 7-2-02](./soluciones-7-2.md#ejercicio-7-2-02)

## Dificultad (2)

::: ejercicio 7-2-03 Tiempo de viaje
**(2)** Por asfalto se va a 90 km por hora y por tierra a 30, y el bloque los trae como
`velocidad-en-asfalto` y `velocidad-en-tierra`. Escribir cuatro funciones:

- `horas-del-tramo`, las horas que lleva recorrer un tramo: sus kilómetros de asfalto a la
  velocidad en asfalto, más sus kilómetros de tierra a la velocidad en tierra;
- `velocidad-media` de un tramo, sus kilómetros divididos por sus horas;
- `horas-del-recorrido`, que recibe un recorrido válido y un mapa, y suma las horas de sus tramos
  con un plegado; un recorrido de una ciudad lleva 0 horas;
- `tramo-mas-lento`, que recibe un recorrido válido de dos ciudades o más y un mapa, y da el par
  cuyo tramo tiene la menor velocidad media, como `(desde hasta velocidad)`; si hay empate, el
  primero.

Las horas y las velocidades son racionales exactos, como en la sección 1.2: así se comparan sin
redondeo. El tramo de `arad` a `sibiu`, 140 km con 50 de tierra, lleva 90/90 + 50/30 = `8/3` horas,
a una velocidad media de `105/2` km por hora. El bloque trae `tramos-del-recorrido`, de la solución
del ejercicio 7-2-01, y `plegar-izquierda`, de la sección 5.6.
:::

[Solución del ejercicio 7-2-03](./soluciones-7-2.md#ejercicio-7-2-03)

::: ejercicio 7-2-04 El tramo más largo y la proporción de tierra
**(2)** Escribir dos funciones que reciben un recorrido válido y un mapa:

- `tramo-mas-largo`, el par del recorrido cuyo tramo tiene más kilómetros, como
  `(desde hasta km)`; si hay empate, el primero. Escribirla con un plegado. El recorrido tiene dos
  ciudades o más;
- `proporcion-de-tierra`, la tierra del recorrido dividida por su longitud, como racional exacto;
  la de un recorrido de una ciudad es 0.

En el noroeste, el tramo más largo de `(timisoara arad zerind oradea sibiu)` es
`(oradea sibiu 151)`, y la proporción de tierra de `(arad sibiu rimnicu-vilcea)` es 80/220, que
Scheme escribe `4/11`. El bloque trae `longitud-del-recorrido` y `tierra-del-recorrido`, del
ejercicio 7-2-01.
:::

[Solución del ejercicio 7-2-04](./soluciones-7-2.md#ejercicio-7-2-04)

::: ejercicio 7-2-05 Un reparto que pasa por todos
**(2)** Una camioneta sale de un depósito, deja paquetes en varias ciudades y vuelve. Escribir dos
funciones:

- `pasa-por-todos?`, que recibe un recorrido y la lista de las ciudades de entrega, y da `#t` si
  cada entrega aparece en el recorrido, en cualquier lugar y en cualquier orden. Escribirla con
  `todos?` y `memq`;
- `reparto-valido?`, que recibe un recorrido, el depósito, las entregas y un mapa, y da `#t` si el
  recorrido es un recorrido del mapa, empieza y termina en el depósito, y pasa por todas las
  entregas.

Con el depósito en `sibiu` y entregas en `arad` y `oradea`, `(sibiu arad zerind oradea sibiu)` es
un reparto válido, y `(sibiu arad zerind oradea)` no, porque no vuelve. La última ciudad del
recorrido se obtiene con `ultimo`, del ejercicio 3-2-10, que hay que escribir, o con `reverse`. El
bloque trae `recorrido-valido?`, del ejercicio 7-2-01.
:::

[Solución del ejercicio 7-2-05](./soluciones-7-2.md#ejercicio-7-2-05)
