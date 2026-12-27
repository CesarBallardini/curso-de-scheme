# Práctica de la sección 7.1

Ejercicios de la sección «[7.1 El mapa como dato](./seccion-7-1.md)» del
[capítulo 7](./index.md). Los marcados con ★, «Tramos y vecinas» y «Un mapa bien formado», son la
primera etapa del proyecto y están en el texto de la sección. Los de esta página son variaciones y
ampliaciones de la etapa, ordenadas por dificultad: no hacen falta para seguir con el proyecto, y
quedan fuera del tiempo de la semana. Si sobra tiempo, **7-1-03** y **7-1-05** son los que más
enseñan, unos cuarenta minutos entre los dos. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-7-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un mapa es una tabla con una fila `(ciudad tramo …)` por
ciudad, cada tramo es `(destino km tierra)`, y se usan a través de las barreras del ejemplo
7-1-mapa (`crea-tramo`, `tramo-destino`, `tramo-km`, `tramo-tierra`, `tramos-desde`, `ciudades` y
`vecinas`), que cada bloque trae escritas. Los mapas son los de Rumania de Russell y Norvig
(*AIMA*, cap. 3), con las distancias de aima-python (MIT); la tierra es un dato del curso.

## Dificultad (1)

::: ejercicio 7-1-03 De vuelta a la lista de carreteras
**(1)** El ejemplo 7-1-de-carreteras-a-mapa arma el mapa a partir del registro de carreteras.
Escribir la vuelta: `carreteras-del-mapa`, que recibe un mapa y devuelve la lista de sus carreteras,
cada una **una sola vez**, como `(desde hasta km tierra)`, armada con `crea-carretera`. De las dos
puntas de cada carretera, `desde` es la ciudad cuya fila aparece antes en la tabla. Las carreteras
pueden ir en cualquier orden.

Con el mapa de una sola carretera, `((arad (zerind 75 0)) (zerind (arad 75 0)))`, la respuesta es
`((arad zerind 75 0))`. **Verificar** compara las carreteras como conjuntos, y comprueba que el mapa
que arma el ejemplo 7-1-de-carreteras-a-mapa con la respuesta tiene las mismas filas que el original.
:::

[Solución del ejercicio 7-1-03](./soluciones-7-1.md#ejercicio-7-1-03)

## Dificultad (2)

::: ejercicio 7-1-04 Abrir y cortar carreteras
**(2)** Una carretera nueva se inaugura, una crecida corta otra, y una tercera se asfalta. Escribir
tres funciones que devuelven un mapa nuevo, sin cambiar el que reciben:

- `mapa-con-carretera`, que recibe dos ciudades `a` y `b`, los kilómetros, la tierra y un mapa, y
  devuelve el mapa con la carretera entre `a` y `b` en las dos filas; si una de las dos ciudades no
  tiene fila, se le agrega. Se supone que todavía no hay una carretera entre ellas;
- `mapa-sin-carretera`, el mapa sin la carretera entre `a` y `b`, en las dos filas. Las ciudades se
  quedan en el mapa aunque se queden sin tramos, y los demás tramos no cambian de orden. Si no hay
  carretera, el mapa es el mismo;
- `mapa-asfaltado`, el mapa con la carretera entre `a` y `b` sin tierra, en las dos filas, con los
  mismos kilómetros. Si no hay carretera, el mapa es el mismo.

El bloque trae `sobrescrita`, de la sección 3.9, `con-tramo`, del ejemplo 7-1-de-carreteras-a-mapa,
`filtrar` y `tramo-entre`. **Verificar** mira el mapa nuevo con `tramo-entre` y `vecinas`, en los
dos sentidos, y comprueba que el mapa que se pasó no cambió.
:::

[Solución del ejercicio 7-1-04](./soluciones-7-1.md#ejercicio-7-1-04)

::: ejercicio 7-1-05 Otra representación del tramo
**(2)** Escribir otra barrera para el tramo: la lista etiquetada `(tramo destino km asfalto)`, que
guarda los kilómetros de **asfalto** en lugar de los de tierra. `crea-tramo` recibe lo mismo que
antes, el destino, los kilómetros y la tierra; `tramo-tierra` calcula la tierra, que ya no está
guardada; y `tramo?` reconoce un tramo por su etiqueta, como los predicados de la sección 4.1. Así,
`(crea-tramo 'sibiu 140 50)` es `(tramo sibiu 140 90)`, y su tierra sigue siendo 50.

El resto del bloque es el de la sección y la solución del ejercicio 7-1-01, **sin ningún cambio**, y
tiene que seguir funcionando: el mapa se arma con `mapa-de-carreteras`, a partir del registro de
carreteras, porque una tabla escrita a mano con la representación vieja no serviría. **Verificar**
prueba la barrera nueva, y repite las preguntas del ejercicio 7-1-01 sobre los cuatro mapas armados
con ella.
:::

[Solución del ejercicio 7-1-05](./soluciones-7-1.md#ejercicio-7-1-05)

::: ejercicio 7-1-06 Las ciudades más conectadas
**(2)** Escribir tres funciones que reciben un mapa:

- `grado`, cuántos tramos salen de una ciudad;
- `ciudades-por-grado`, las ciudades del mapa de mayor a menor grado; las de igual grado, en el
  orden de la tabla. Escribirla con `sort`, de la biblioteca del curso, y un comparador, como en la
  sección 5.3;
- `km-de-tierra-del-mapa`, los kilómetros de tierra de todas las carreteras del mapa, contando
  cada carretera una sola vez.

En el noroeste, `(grado 'sibiu rumania-noroeste)` es `3`, `(ciudades-por-grado rumania-noroeste)`
es `(arad sibiu oradea zerind rimnicu-vilcea timisoara)` y `(km-de-tierra-del-mapa
rumania-noroeste)` es `105`. El ejercicio 4-7-11 también contaba los vecinos de cada nodo.
:::

[Solución del ejercicio 7-1-06](./soluciones-7-1.md#ejercicio-7-1-06)
