# Práctica de la sección 7.3

Ejercicios de la sección «[7.3 Todos los caminos](./seccion-7-3.md)» del [capítulo 7](./index.md).
El marcado con ★, «La ruta más corta por fuerza bruta», es la tercera etapa del proyecto y está en
el texto de la sección. Los de esta página son variaciones y ampliaciones de la etapa, ordenadas
por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del tiempo de la semana.
Si sobra tiempo, **7-3-02** y **7-3-03** son los que más enseñan, unos cuarenta minutos entre los
dos; las k rutas más cortas de 7-3-04 vuelven en la sección 7.6, como un flujo. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-7-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un camino es un recorrido sin ciclos, una lista no vacía de
ciudades que no repite ninguna; un mapa es una tabla con una fila `(ciudad tramo …)` por ciudad;
cada tramo es `(destino km tierra)`, y se usan a través de las barreras del ejemplo 7-1-mapa, que
cada bloque trae escritas junto con lo que haga falta de las etapas anteriores. Los mapas son los
de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias de aima-python (MIT); la tierra
es un dato del curso.

## Dificultad (1)

::: predecir 7-3-02 ¿Cuántos caminos hay?
**(1)** Predecir el valor de cada expresión y, en la segunda tabla, decidir si cada frase es
verdadera o falsa. El contexto trae `caminos-sin-ciclos`, del ejemplo 7-3-caminos, y cuatro mapas:
`rumania-noroeste`, `rumania-centro`, `rumania-centro-sur` y `rumania`. El noroeste es el de la
sección, con `timisoara` unida solo a `arad`. El mapa entero está dibujado en la
[sección 7.1](./seccion-7-1.md#el-mapa-de-rumania). `rumania-centro-sur` es este, y
`rumania-centro` es el mismo sin `craiova` ni sus dos carreteras:

```dot
graph {
  layout=neato
  inputscale=40
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  edge [fontsize=11]
  "arad" [pos="91,492!"]
  "zerind" [pos="108,531!"]
  "oradea" [pos="131,571!"]
  "sibiu" [pos="207,457!"]
  "rimnicu-vilcea" [pos="233,410!"]
  "fagaras" [pos="305,449!"]
  "pitesti" [pos="320,368!"]
  "bucharest" [pos="400,327!"]
  "craiova" [pos="253,288!"]
  "arad" -- "zerind" [label="75 / 0"]
  "arad" -- "sibiu" [label="140 / 50", style=dashed]
  "bucharest" -- "pitesti" [label="101 / 0"]
  "bucharest" -- "fagaras" [label="211 / 25", style=dashed]
  "craiova" -- "rimnicu-vilcea" [label="146 / 40", style=dashed]
  "craiova" -- "pitesti" [label="138 / 10", style=dashed]
  "fagaras" -- "sibiu" [label="99 / 0"]
  "oradea" -- "zerind" [label="71 / 15", style=dashed]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed]
  "pitesti" -- "rimnicu-vilcea" [label="97 / 20", style=dashed]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed]
}
```

En cada mapa, las vecinas de una ciudad se prueban en orden alfabético. Escribir el valor como lo
escribe el intérprete. Para contar sin perderse, conviene contar por partes: de cuántas maneras se
llega a una ciudad por la que hay que pasar, y de cuántas se sigue desde ella.
:::

[Solución del ejercicio 7-3-02](./soluciones-7-3.md#ejercicio-7-3-02)

## Dificultad (2)

::: ejercicio 7-3-03 Caminos que pasan por una ciudad o la evitan
**(2)** Hay que pasar a buscar a alguien por `fagaras`, o la carretera que entra a `oradea` está
cortada: condiciones sobre el camino, que no dependen de los kilómetros. Escribir cuatro funciones:

- `pasa-por`, que recibe una ciudad y devuelve un predicado: una función que recibe un camino y da
  `#t` si el camino pasa por esa ciudad, y `#f` si no. El origen y el destino cuentan;
- `evita`, que recibe una ciudad y devuelve el predicado contrario;
- `y-tambien`, que recibe dos predicados y devuelve el predicado que da `#t` cuando los dos lo dan;
- `caminos-que-cumplen`, que recibe un predicado, el origen, el destino y un mapa, y da los caminos
  de origen a destino que cumplen el predicado, en el orden de `caminos-sin-ciclos`.

`pasa-por` y `evita` son fábricas de predicados, como `mayor-que` en la sección 5.3, y por eso su
nombre no termina en `?`. En el mapa entero,
`(caminos-que-cumplen (y-tambien (pasa-por 'fagaras) (evita 'oradea)) 'arad 'bucharest rumania)`
da tres caminos, y el primero es `(arad sibiu fagaras bucharest)`. El bloque trae
`caminos-sin-ciclos` y `filtrar`.
:::

[Solución del ejercicio 7-3-03](./soluciones-7-3.md#ejercicio-7-3-03)

::: ejercicio 7-3-04 Las k rutas más cortas
**(2)** Un planificador de viajes no ofrece una sola ruta: ofrece las dos o tres mejores, para que
elija quien conduce. Escribir dos funciones:

- `ordenados-por-longitud`, que recibe una lista de caminos y un mapa, y da los mismos caminos del
  más corto al más largo. Escribirla con `sort`. Dos caminos de la misma longitud quedan en el
  orden en que estaban;
- `k-mas-cortas`, que recibe el origen, el destino, un tope de tierra, un número `k` y un mapa, y
  da los `k` caminos más cortos entre los que no pasan el tope, del más corto al más largo. Si hay
  menos de `k`, da todos los que haya.

`(k-mas-cortas 'arad 'bucharest 75 2 rumania)` es
`((arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))`: 450
y 575 km. `sort`, de la biblioteca del curso, recibe la lista y la comparación, como en la sección
5.3, y es estable: no cambia el orden de dos elementos que empatan. El bloque trae
`caminos-con-tope` y las demás funciones del ejercicio 7-3-01, y `primeros`, del ejercicio 3-2-08.
:::

[Solución del ejercicio 7-3-04](./soluciones-7-3.md#ejercicio-7-3-04)

## Dificultad (3)

::: ejercicio 7-3-05 La ruta con menos tierra que no pasa de L km
**(3)** El problema del proyecto, dado vuelta: el tope es de kilómetros, y lo que se quiere es
pisar la menor cantidad de tierra. Para no escribir otro `mas-corto` con otra cuenta adentro, la
comparación pasa a ser un argumento. Escribir tres funciones:

- `mejor-segun`, que recibe una comparación `mejor?` y una lista no vacía, y da el mejor elemento
  de la lista. `(mejor? a b)` da `#t` si `a` es estrictamente mejor que `b`. Si varios empatan,
  gana el que está antes en la lista;
- `comparador-por`, que recibe dos medidas, dos funciones que dan un número, y devuelve una
  comparación: `a` es mejor que `b` si su primera medida es menor, o si las primeras son iguales y
  su segunda medida es menor;
- `ruta-con-menos-tierra`, que recibe el origen, el destino, un largo máximo y un mapa, y da, entre
  los caminos cuya longitud no pasa del largo, el de menos tierra. Si dos empatan en tierra, el más
  corto; si siguen empatados, el primero en el orden de `caminos-sin-ciclos`. Si no hay ninguno,
  `#f`. Escribirla con las dos anteriores.

`(mejor-segun < '(5 2 8 2))` es `2`, y `(mejor-segun > '(5 2 8 2))` es `8`. En el mapa,
`(ruta-con-menos-tierra 'arad 'bucharest 500 rumania)` es `(arad sibiu fagaras bucharest)`, con 75
km de tierra, y con un largo de 400 es `#f`, porque el camino más corto mide 418. El bloque trae
las funciones de las etapas anteriores y las del ejercicio 7-3-01.
:::

[Solución del ejercicio 7-3-05](./soluciones-7-3.md#ejercicio-7-3-05)
