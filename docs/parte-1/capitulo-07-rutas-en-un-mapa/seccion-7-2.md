---
prev:
  text: "7.1 El mapa como dato"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-1
next:
  text: "7.3 Todos los caminos"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-3
---

# 7.2 Recorridos

Una ruta, para el proyecto, se escribe como una lista de ciudades: de dónde se sale, por dónde se
pasa y adónde se llega. Pero no toda lista de ciudades es una ruta. Entre cada ciudad y la siguiente
tiene que haber una carretera, y una lista que salta de `arad` a `oradea` sin pasar por `zerind` no
se puede recorrer. Esta segunda etapa del proyecto decide si una lista de ciudades es un
**recorrido** del mapa y, si lo es, cuánto mide y cuánta tierra pisa. Las búsquedas de las etapas
siguientes devuelven recorridos, y estas funciones son las que dicen si una respuesta es correcta.

El ejercicio 4-7-03 hizo algo parecido con un proceso productivo: una lista de actividades sirve si
cada una sale del estado en que dejó la anterior. Aquí cada paso es un tramo del mapa, y lleva dos
datos que se suman.

::: actividad Antes de empezar
En el noroeste del mapa de Rumania, la línea gruesa es el recorrido
`(timisoara arad zerind oradea sibiu)`. Como en la sección 7.1, cada carretera lleva su largo y su
tierra, y las que tienen tierra van punteadas.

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
  "arad" -- "zerind" [label="75 / 0", color="#e8590c", penwidth=2.5]
  "arad" -- "sibiu" [label="140 / 50", style=dashed]
  "arad" -- "timisoara" [label="118 / 0", color="#e8590c", penwidth=2.5]
  "oradea" -- "zerind" [label="71 / 15", style=dashed, color="#e8590c", penwidth=2.5]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed, color="#e8590c", penwidth=2.5]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed]
}
```

Responder mirando el dibujo:

1. ¿Cuántos kilómetros mide el recorrido resaltado? ¿Cuántos son de tierra?
2. ¿Es `(arad oradea sibiu)` un recorrido del mapa? ¿Y `(sibiu oradea zerind arad timisoara)`?
3. ¿Qué pasa con `(arad zerind oradea sibiu arad)`: se puede recorrer? ¿En qué se distingue de los
   otros?
4. Para responder la pregunta 1, ¿qué se miró de la lista, ciudad por ciudad o de a dos?

La pregunta 4 la responde el ejemplo de esta sección, y la 1 a la 3, el ejercicio 7-2-01.
:::

## Un recorrido y sus pares

Un **recorrido** es una lista no vacía de ciudades, de la primera a la última. Sus tramos no se
ven en la lista, pero están ahí: cada ciudad con la que le sigue. Una lista de cinco ciudades tiene
cuatro de esos **pares consecutivos**, y es un recorrido del mapa si cada par está unido por un
tramo. Todo lo de esta etapa se pregunta sobre esos pares, así que lo primero es armarlos.

::: ejemplo 7-2-recorridos los pares consecutivos de un recorrido, con recursión y con map, y los tramos de cada par
<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

- **El mapa y lo que se usa de él.** El bloque trae el noroeste de Rumania y, de la etapa anterior,
  solo lo que necesita: `tramo-destino`, `tramos-desde` y `tramo-entre`, la del ejercicio 7-1-01,
  que da el tramo entre dos ciudades o `#f`. `por-sibiu` y `salteado` son dos recorridos de
  ejemplo, dos listas de símbolos.
- **`pares-consecutivos`, en cuatro pasos.** Con `(arad sibiu rimnicu-vilcea)`:
  1. el resultado esperado es `((arad sibiu) (sibiu rimnicu-vilcea))`;
  2. el primer par se arma con las dos primeras ciudades, `(arad sibiu)`, y el resto de la lista es
     `(sibiu rimnicu-vilcea)`: el resto empieza en la segunda, que también es parte del par
     siguiente;
  3. se supone que la función ya da los pares del resto: `((sibiu rimnicu-vilcea))`;
  4. la respuesta es el primer par puesto adelante de esos.

  El caso base no es la lista vacía, sino la que tiene menos de dos elementos: una ciudad sola no
  forma ningún par. Por eso el `if` pregunta las dos cosas, `(null? l)` y `(null? (cdr l))`, en
  ese orden: con la lista vacía, `(cdr l)` sería un error. Cada par es una lista de dos, armada con
  `list`, y se lee con `car` y `cadr`.
- **La traza.** Los dos renglones que siguen son los pasos de la recursión: cada uno pone adelante
  el par de las dos primeras ciudades y sigue con la lista sin la primera. La última llamada,
  `(pares-consecutivos '(rimnicu-vilcea))`, da la lista vacía, y el resultado tiene dos pares.
- **Con `map` de dos listas.** La sección 1.8 mostró que `map` acepta varias listas y las recorre
  juntas. Los pares consecutivos son eso: cada elemento de la lista sin el último, junto con el
  elemento de la lista sin el primero que está en el mismo lugar. `sin-ultimo` es la del ejercicio
  3-2-10, y `cdr` da la lista sin el primero; `(map list …)` arma los pares. La lista vacía se
  pregunta aparte, porque `sin-ultimo` necesita al menos un elemento.
- **El mismo largo.** R5RS (sección 6.4 del informe) pide que todas las listas que recibe `map`
  tengan el mismo largo, y por eso se quita el último: las dos listas tienen n - 1 elementos. Con
  largos distintos, el informe no dice qué pasa, y los intérpretes no coinciden:
  `(map list '(a b c) '(b c))` da `((a b) (b c))` en el sitio, que se detiene en la lista más
  corta, como R7RS, y da un error en DrRacket con R5RS. El curso no lo usa nunca.
- **Los tramos de un recorrido.** `map` con una `lambda` que llama a `tramo-entre` con las dos
  ciudades de cada par da los tramos de `por-sibiu`, `((sibiu 140 50) (rimnicu-vilcea 80 30))`.
  Con `salteado`, el primer tramo es `#f`: entre `arad` y `oradea` no hay carretera. Una lista con un
  `#f` entre sus tramos no es un recorrido del mapa.
- **Una ciudad que no está.** `(tramo-entre 'arad 'bucharest rumania-noroeste)` da `#f`, no un
  error: `bucharest` no tiene fila en el noroeste, y `tramo-entre` busca el tramo en la fila de
  `arad`, donde no está. Un recorrido que pasa por una ciudad que no está en el mapa no es un
  recorrido del mapa, y la pregunta se responde igual que con dos ciudades que no son vecinas.
- **Al revés.** `(reverse por-sibiu)` va de `rimnicu-vilcea` a `arad` por las mismas carreteras, y
  sus tramos son los mismos vistos desde la otra punta: `(sibiu 80 30)` y `(arad 140 50)`. Como el
  mapa no es dirigido, un recorrido y su vuelta miden lo mismo y llevan la misma tierra.

Para probar una variante: pedir los pares de `(timisoara arad zerind oradea sibiu)` con las dos
versiones y compararlas; cambiar `list` por `cons` en `pares-consecutivos` y ver cómo se escriben los
pares; armar con `map` y `tramo-entre` la lista de tramos del recorrido de la actividad, y sumar sus
kilómetros a mano.

## Longitud y tierra

Con los tramos de un recorrido válido a mano, su **longitud** es la suma de los kilómetros de sus
tramos, y su **tierra**, la suma de su tierra. Las dos son plegados de la sección 5.6, como
`tierra-total-desde` del ejercicio 7-1-01: la operación recibe un tramo y la suma de los que
siguen, y suma lo que interesa del tramo. Un recorrido de una sola ciudad no tiene tramos, y su
longitud es el valor inicial del plegado, 0. El recorrido de la actividad mide 118 + 75 + 71 + 151
= 415 km, con 0 + 0 + 15 + 10 = 25 de tierra.

Esas sumas solo tienen sentido si el recorrido es válido. En `salteado`, el primer «tramo» es `#f`,
y pedirle sus kilómetros a `#f` es un error. Por eso el ejercicio pide la longitud y la tierra solo
para recorridos válidos: quien las use, en las etapas siguientes, pregunta antes con
`recorrido-valido?`, o sabe que la lista salió de una búsqueda sobre el mismo mapa.

## Recorridos con ciclos

`(arad zerind oradea sibiu arad)` es un recorrido del mapa: cada par es un tramo. Pero vuelve a
`arad`, de donde salió. Un recorrido que repite una ciudad tiene un **ciclo**, y para ir de un lugar
a otro nunca conviene: si se pasa dos veces por `sibiu`, lo que se hizo entre las dos visitas se
puede saltear, y el recorrido queda más corto. La sección 4.7 buscaba caminos **sin ciclos** con la
lista de los visitados; desde la sección 7.3, un camino es un recorrido sin ciclos. Aquí alcanza con
reconocerlos: ninguna ciudad aparece dos veces en la lista. Una ciudad repetida vuelve a aparecer en
lo que sigue a su primera aparición, y `memq`, de la sección 1.6, busca un símbolo en una lista.

## La segunda etapa

Las cuatro funciones de la etapa reciben un recorrido. El bloque trae las barreras de la sección
7.1, `tramo-entre`, `todos?` de la sección 5.4, `plegar-derecha` de la 5.6 y `pares-consecutivos`
del ejemplo. **Verificar** las prueba con recorridos de una y de dos ciudades, largos, con un par que
no es tramo y con una ciudad repetida, sobre `rumania-noroeste`, `rumania` y los dos mapas ocultos.

::: ejercicio 7-2-01 ¿Es un recorrido del mapa?
★ **(2)** Escribir cuatro funciones:

- `recorrido-valido?`, que recibe un recorrido y un mapa, y da `#t` si cada ciudad está unida a la
  siguiente por un tramo del mapa, y `#f` si no. Escribirla con `todos?` sobre los pares
  consecutivos. Un recorrido de una sola ciudad es válido;
- `longitud-del-recorrido`, la suma de los kilómetros de sus tramos, con un plegado;
- `tierra-del-recorrido`, la suma de la tierra de sus tramos, con un plegado;
- `sin-ciclos?`, que recibe solo el recorrido y da `#t` si ninguna ciudad aparece dos veces.

La longitud y la tierra solo se piden para recorridos válidos; las de un recorrido de una ciudad
son 0. En el noroeste, `(recorrido-valido? '(arad sibiu rimnicu-vilcea) rumania-noroeste)` es
`#t`, `(recorrido-valido? '(arad oradea sibiu) rumania-noroeste)` es `#f`, la longitud de
`(arad sibiu rimnicu-vilcea)` es `220` y su tierra `80`, y `(sin-ciclos? '(arad sibiu arad))` es
`#f`. En el mapa entero, la ruta más corta de `arad` a `bucharest`,
`(arad sibiu rimnicu-vilcea pitesti bucharest)`, mide 418 km con 100 de tierra.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-2-01](./soluciones-7-2.md#ejercicio-7-2-01)

## Lo que viene

La práctica predice la validez, la longitud y la tierra de recorridos del noroeste; calcula cuántas
horas lleva un recorrido si por tierra se va más despacio; busca el tramo más largo y la proporción
de tierra; y decide si un recorrido de reparto sale del depósito, pasa por todas las entregas y
vuelve.

La sección 7.3 genera todos los caminos sin ciclos entre dos ciudades, y con
`tierra-del-recorrido` y `longitud-del-recorrido` elige el más corto que no pasa un tope de tierra:
la primera respuesta a la pregunta del proyecto, por fuerza bruta.

Ejercicios de esta sección: [Práctica 7.2](./practica-7-2.md).

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python (MIT). Los
kilómetros de tierra son datos del curso. Fuente: AIMA-3-rumania.</small>
