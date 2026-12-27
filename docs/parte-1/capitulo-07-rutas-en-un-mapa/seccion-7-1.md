---
prev:
  text: "Capítulo 7 — Rutas en un mapa"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/
next:
  text: "7.2 Recorridos"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-2
---

# 7.1 El mapa como dato

Antes de buscar una ruta hay que poder preguntarle cosas al mapa: qué carreteras salen de una ciudad,
cuántos kilómetros mide cada una, cuántos son de tierra. Esta primera etapa del proyecto escribe el
mapa como dato. Es un grafo de la sección 4.7, con una diferencia: cada arista lleva dos números en
lugar de ninguno. Con las herramientas de los capítulos 3 a 5 alcanza: una tabla de la sección 3.9,
un registro de la sección 4.1 para cada tramo, y `map`, `filtrar` y los plegados para recorrerlos.

La idea que importa en esta etapa no es nueva, pero aquí se nota más que nunca: el resto del
proyecto, de la sección 7.2 a la 7.6, no mira cómo está escrito el mapa. Usa solo unas pocas
funciones que lo saben, y por eso sigue funcionando si el mapa se escribe de otra manera.

::: actividad Antes de empezar
Este es el noroeste del mapa de Rumania. Cada línea es una carretera, con su largo en kilómetros y,
después de la barra, cuántos de esos kilómetros son de tierra; las carreteras con tierra van
punteadas.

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

Responder mirando el dibujo:

1. ¿Cuántos kilómetros hay de `arad` a `rimnicu-vilcea`, pasando por `sibiu`? ¿Cuántos son de
   tierra?
2. ¿A qué ciudades se llega desde `arad` en un paso sin pisar tierra?
3. ¿Cuál es la tierra de todas las carreteras que salen de `sibiu`, sumadas?
4. ¿Cómo se escribiría este mapa como una lista de Scheme, para que la pregunta 2 se responda
   mirando una sola parte de la lista?

La pregunta 4 la responde el primer ejemplo, y la 2 y la 3, el ejercicio 7-1-01.
:::

## El mapa de Rumania

Todos los mapas del proyecto son el mapa de carreteras de Rumania de Stuart Russell y Peter Norvig,
*Artificial Intelligence: A Modern Approach* (4.ª ed., capítulo 3, figura 3.1), con el que el libro
plantea el problema de viajar de Arad a Bucarest. El curso lo copia tal cual, como dato:

- **Del libro:** las veinte ciudades, las veintitrés carreteras que las unen y el largo de cada carretera
  en kilómetros. Los números son los de `romania_map`, en el código que acompaña al libro,
  aima-python (licencia MIT), y se pueden comparar con la figura del libro.
- **Del curso:** cuántos de esos kilómetros son de tierra. El libro no trae ese dato. La tierra se
  eligió para que la pregunta final del proyecto no sea trivial: la ruta más corta de `arad` a
  `bucharest`, por `sibiu`, `rimnicu-vilcea` y `pitesti`, mide 418 km y lleva 100 de tierra; la que
  pasa por `fagaras` mide 450 km y lleva 75. Con un tope de 80 km de tierra, la más corta ya no
  sirve.

Las ciudades se escriben como símbolos, en minúscula y con guiones, con los nombres del libro:
`arad`, `rimnicu-vilcea`, `bucharest`. El mapa entero es este; tiene ciclos, y tres ciudades,
`eforie`, `giurgiu` y `neamt`, a las que se llega por una sola carretera:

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
  "arad" -- "zerind" [label="75 / 0"]
  "arad" -- "sibiu" [label="140 / 50", style=dashed]
  "arad" -- "timisoara" [label="118 / 0"]
  "bucharest" -- "urziceni" [label="85 / 0"]
  "bucharest" -- "pitesti" [label="101 / 0"]
  "bucharest" -- "giurgiu" [label="90 / 20", style=dashed]
  "bucharest" -- "fagaras" [label="211 / 25", style=dashed]
  "craiova" -- "drobeta" [label="120 / 0"]
  "craiova" -- "rimnicu-vilcea" [label="146 / 40", style=dashed]
  "craiova" -- "pitesti" [label="138 / 10", style=dashed]
  "drobeta" -- "mehadia" [label="75 / 15", style=dashed]
  "eforie" -- "hirsova" [label="86 / 30", style=dashed]
  "fagaras" -- "sibiu" [label="99 / 0"]
  "hirsova" -- "urziceni" [label="98 / 0"]
  "iasi" -- "vaslui" [label="92 / 0"]
  "iasi" -- "neamt" [label="87 / 40", style=dashed]
  "lugoj" -- "timisoara" [label="111 / 0"]
  "lugoj" -- "mehadia" [label="70 / 0"]
  "oradea" -- "zerind" [label="71 / 15", style=dashed]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed]
  "pitesti" -- "rimnicu-vilcea" [label="97 / 20", style=dashed]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed]
  "urziceni" -- "vaslui" [label="142 / 25", style=dashed]
}
```

En el proyecto aparecen cuatro mapas, todos de Rumania. El texto usa `rumania-noroeste`, las seis
ciudades del dibujo de arriba, con un ciclo (`arad`, `zerind`, `oradea`, `sibiu` y otra vez
`arad`). Las etapas usan `rumania`, el mapa entero. Las pruebas ocultas usan además el este del
mapa, sin ciclos, y el mapa entero con otra tierra en cada carretera.

## Un mapa como tabla

Una **carretera** une dos ciudades y se puede recorrer en los dos sentidos: el mapa es un grafo **no
dirigido**. Visto desde una de sus puntas, una carretera es un **tramo**: la ciudad a la que llega, los
kilómetros y la tierra. Por cada carretera hay dos tramos, uno en cada punta, con los mismos números.

El mapa es una tabla de la sección 3.9 con una fila por ciudad: la ciudad y sus tramos,
`(ciudad tramo …)`, es decir, el par `(ciudad . tramos)`. Es la lista de adyacencia de la sección
4.7, en la que cada vecino era solo un nombre, y el grafo con pesos del ejercicio 4-7-09, en el que
cada vecino era un par `(vecino . peso)`. Aquí cada tramo lleva dos datos, así que es un registro
de la sección 4.1, con tres campos: `(destino km tierra)`. Las filas van en orden alfabético, y los
tramos de cada fila también.

::: ejemplo 7-1-mapa el noroeste de Rumania como tabla, y las barreras del tramo y del mapa
<small>Fuentes: AIMA-3-rumania. Distancias de Russell y Norvig, *AIMA*, cap. 3, fig. 3.1, tomadas
de `romania_map` de aima-python (MIT); tierra, dato del curso.</small>
:::

- **La tabla.** `rumania-noroeste` es una lista de seis filas. La fila de `arad` dice que de `arad`
  salen tres tramos: a `sibiu`, 140 km con 50 de tierra; a `timisoara`, 118 km de asfalto; a
  `zerind`, 75 km de asfalto. Un tramo de asfalto tiene tierra 0, y la tierra nunca pasa el largo.
- **La barrera del tramo.** `crea-tramo` arma el tramo, y `tramo-destino`, `tramo-km` y
  `tramo-tierra` leen cada campo. Es un registro de la sección 4.1 sin etiqueta, como `crea-par`:
  dentro del proyecto, un tramo nunca se confunde con otro dato, y la lista de tres elementos
  alcanza. Fuera de estas cuatro funciones, nadie usa `car` ni `cadr` sobre un tramo.
- **La barrera del mapa.** `tramos-desde` es `valor-de` de la sección 3.9, con la lista vacía como
  valor por omisión: una ciudad que no está en el mapa no tiene tramos, y la pregunta no da error.
  `ciudades` es el dominio de la tabla, la primera de cada fila, en el orden de la tabla: `map` con
  `car`, de la sección 5.1. `vecinas` aplica `tramo-destino` a cada tramo, con `map`: un selector
  también es una función, y se pasa como argumento.
- **La traza.** `(tramos-desde 'rimnicu-vilcea rumania-noroeste)` es
  `(valor-de 'rimnicu-vilcea rumania-noroeste '())`. La primera fila es la de `arad`, que no es la
  clave, y la búsqueda sigue con el resto; la segunda es la de `oradea`, y sigue otra vez; la
  tercera es la de `rimnicu-vilcea`, y la respuesta es su `cdr`, `((sibiu 80 30))`. Los tres
  renglones de la traza del ejemplo valen lo mismo.
- **No dirigido.** La carretera de `arad` a `sibiu` está dos veces: en la fila de `arad`, como el tramo
  `(sibiu 140 50)`, y en la de `sibiu`, como `(arad 140 50)`. Así, `tramos-desde` responde con una
  sola búsqueda, sea cual sea la punta. El precio es que el dato está escrito dos veces, y las dos
  tienen que coincidir: el ejercicio 7-1-02 lo comprueba.
- **Preguntas con los selectores.** `(map tramo-km (tramos-desde 'sibiu rumania-noroeste))` da los
  kilómetros de cada tramo que sale de `sibiu`, y la `lambda` que compara `tramo-tierra` con 0 dice
  cuáles de los tramos de `arad` son de asfalto. Ninguna de las dos sabe en qué lugar de la lista
  está cada dato.
- **La lista de adyacencia, otra vez.** Con `vecinas`, cada fila se reduce a la ciudad y los
  nombres de sus vecinas: es la lista de adyacencia de la sección 4.7, y los recorridos de esa
  sección funcionarían sobre ella sin cambios.

Para probar una variante: agregar a `rumania-noroeste` la fila de `fagaras`, con la carretera de 99 km
de asfalto que la une a `sibiu` (en las dos filas), y mirar `(vecinas 'sibiu rumania-noroeste)`;
escribir `km-de-los-tramos`, que da la lista de los kilómetros de todos los tramos de una ciudad,
y probarla con una ciudad que no está.

## Por qué esconder la representación

El octavo mandamiento de *The Little Schemer* pide usar funciones auxiliares para abstraer la
representación, y la sección 4.6 lo hizo con las expresiones aritméticas: quien suma o evalúa no
sabe si el operador va adelante o en el medio. Aquí pasa lo mismo con el mapa. Todo lo que sigue en
el proyecto pregunta por los tramos de una ciudad con `tramos-desde`, por los datos de un tramo con
los tres selectores, y por las ciudades con `ciudades`. Ninguna búsqueda sabe que un tramo es una
lista de tres elementos, ni que el mapa es una tabla.

Eso tiene dos ventajas. La primera, que el código se lee en el idioma del problema: `(tramo-km t)`
dice qué se busca, y `(cadr t)` no. La segunda, que la representación se puede cambiar tocando
cuatro funciones: el ejercicio 7-1-05 guarda en cada tramo los kilómetros de asfalto en lugar de
los de tierra, y todo lo demás sigue funcionando.

## Del registro de carreteras al mapa

La tabla de arriba se escribió a mano, con cada carretera dos veces. Un organismo de vialidad no lleva
así sus datos: lleva un registro con cada carretera una sola vez, sus dos ciudades, su largo y su
tierra. El mapa se puede armar a partir de ese registro, con un plegado.

::: ejemplo 7-1-de-carreteras-a-mapa del registro de carreteras a la tabla, con plegar-derecha
<small>Distancias de AIMA y aima-python (MIT); tierra, dato del curso.</small>
:::

- **La carretera, otro registro.** Una carretera del registro es `(desde hasta km tierra)`, con su
  constructor y sus selectores. `desde` y `hasta` son solo el orden en que la escribe el registro,
  alfabético: la carretera se recorre en los dos sentidos. `carreteras-del-noroeste` es el
  registro del noroeste, seis carreteras.
- **Un tramo más.** `con-tramo` agrega un tramo adelante en la fila de una ciudad. Lo hace con
  `sobrescrita`, de la sección 3.9: reemplaza la fila en su lugar, o la agrega al final si la
  ciudad todavía no tiene fila, porque `tramos-desde` de una ciudad que no está es la lista vacía.
  Las dos llamadas del ejemplo muestran los dos casos.
- **Una carretera son dos tramos.** `con-carretera` llama dos veces a `con-tramo`: primero pone el tramo
  de ida en la fila de `desde`, y sobre ese mapa, el de vuelta en la fila de `hasta`. Con el mapa
  vacío, da las dos filas de una carretera sola.
- **El plegado.** `mapa-de-carreteras` es `plegar-derecha` de la sección 5.6, con `con-carretera` como
  operación y el mapa vacío como valor inicial: el mapa de una lista de carreteras es el del resto
  con la primera agregada. Como en toda la sección 5.6, la recursión se escribe una sola vez, en
  `plegar-derecha`.
- **La traza.** `plegar-derecha` agrega primero la última carretera, la de `rimnicu-vilcea` a `sibiu`,
  y por último la primera. Antes del último paso, `arad` tiene dos tramos, a `timisoara` y a
  `zerind`; el último paso, la carretera de `arad` a `sibiu`, pone `(sibiu 140 50)` adelante. Como
  cada tramo nuevo va adelante y las carreteras se agregan de la última a la primera, los tramos de cada
  fila quedan en el orden del registro, que es el alfabético.
- **La misma función, otra lista.** Las filas, en cambio, quedan en el orden en que se crearon: de
  `rimnicu-vilcea`, la primera que aparece, a `timisoara`, la última. Por eso
  `(equal? construido rumania-noroeste)` es `#f`. Pero cada ciudad tiene exactamente los mismos
  tramos en las dos tablas: como funciones finitas son iguales, que es lo que la sección 3.9 vio
  con `sobrescrita` y `sobrescrita-adelante`. El orden de las filas no cambia ninguna respuesta de
  `tramos-desde`; solo cambia el orden de `ciudades`.
- **Doce tramos.** Seis carreteras dan doce tramos, uno en cada punta de cada carretera. El último
  plegado del ejemplo los cuenta fila por fila.

Para probar una variante: agregar al registro la carretera de `sibiu` a `fagaras`, 99 km de asfalto, y
mirar dónde aparece la fila nueva; cambiar `con-tramo` para que el tramo nuevo vaya al final de la
fila, con `append`, y ver en qué orden quedan los tramos. La vuelta, de la tabla al registro de
carreteras, es el ejercicio 7-1-03.

## La primera etapa

Las funciones de la etapa preguntan por los tramos de una ciudad y comprueban que un mapa esté bien
escrito. Todas usan solo las barreras del ejemplo 7-1-mapa, que el bloque trae escritas, junto con
`filtrar` y `todos?` de la sección 5.4 y `plegar-derecha` de la 5.6. **Verificar** las prueba con
`rumania-noroeste`, con `rumania` y con los dos mapas ocultos, con pares de ciudades que no son
vecinas y con ciudades que no están en el mapa.

::: ejercicio 7-1-01 Tramos y vecinas
★ **(1)** Escribir cuatro funciones que reciben un mapa:

- `tramo-entre`, que recibe dos ciudades `a` y `b`, y devuelve el tramo que va de `a` hasta `b`, o
  `#f` si no hay ninguno;
- `km-entre`, los kilómetros de ese tramo, o `#f`;
- `vecinas-sin-tierra`, las vecinas de una ciudad a las que se llega por un tramo sin tierra, en el
  orden de su fila;
- `tierra-total-desde`, la suma de la tierra de todos los tramos que salen de una ciudad, escrita
  con un plegado.

En el noroeste, `(tramo-entre 'arad 'sibiu rumania-noroeste)` es `(sibiu 140 50)`,
`(km-entre 'sibiu 'zerind rumania-noroeste)` es `#f`,
`(vecinas-sin-tierra 'arad rumania-noroeste)` es `(timisoara zerind)` y
`(tierra-total-desde 'sibiu rumania-noroeste)` es `90`. Una ciudad que no está en el mapa no tiene
tramos: no hay tramo desde ella, no tiene vecinas y su tierra total es 0.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-1-01](./soluciones-7-1.md#ejercicio-7-1-01)

Un mapa escrito a mano puede tener errores que ninguna búsqueda advierte: una carretera anotada en una
sola de sus filas, una vuelta con otros kilómetros, más tierra que largo. Una búsqueda que recorre un
mapa así da respuestas que dependen del sentido en que se lo recorre. Conviene revisarlo antes.

::: ejercicio 7-1-02 Un mapa bien formado
★ **(2)** Escribir tres funciones que reciben un mapa:

- `simetrico?`, si cada tramo de cada ciudad tiene su vuelta: un tramo desde su destino hasta esa
  ciudad, con los mismos kilómetros y la misma tierra;
- `datos-validos?`, si en cada tramo los kilómetros son positivos y la tierra está entre 0 y los
  kilómetros;
- `ciudades-aisladas`, la lista de las ciudades cuya fila no tiene tramos, en el orden de la tabla.

El bloque trae `tramo-entre`, del ejercicio 7-1-01, y `mapa-con-errores`, al que le falta una vuelta
y que tiene una ciudad sin tramos: `(simetrico? mapa-con-errores)` es `#f`, y
`(ciudades-aisladas mapa-con-errores)` es `(zerind)`. **Verificar** prueba además submapas de
Rumania estropeados a propósito: un tramo sin vuelta, una vuelta con otros kilómetros o con otra
tierra, un tramo hacia una ciudad sin fila, tierra mayor que el largo o negativa, un largo 0.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-1-02](./soluciones-7-1.md#ejercicio-7-1-02)

## Lo que viene

La práctica hace la vuelta del registro de carreteras, de la tabla a la lista de carreteras; abre,
corta y asfalta carreteras devolviendo mapas nuevos; cambia la representación del tramo sin tocar el
ejercicio 7-1-01; y ordena las ciudades por cuántas carreteras salen de ellas.

La sección 7.2 recorre el mapa: una lista de ciudades es un recorrido si cada una está unida a la
siguiente por un tramo, y su longitud y su tierra salen de sumar los de sus tramos con un plegado.

Ejercicios de esta sección: [Práctica 7.1](./practica-7-1.md).
