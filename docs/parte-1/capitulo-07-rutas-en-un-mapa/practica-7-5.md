# Práctica de la sección 7.5

Ejercicios de la sección «[7.5 La ruta más corta con tope de tierra](./seccion-7-5.md)» del
[capítulo 7](./index.md). El marcado con ★, «La ruta más corta con tope de tierra», es la quinta
etapa del proyecto y está en el texto de la sección. Los de esta página son variaciones y
ampliaciones de la etapa, ordenadas por dificultad. Uno entra en el tiempo de la semana: **7-5-02**,
unos quince minutos, que recorre la respuesta del proyecto con topes cada vez más bajos. Los demás
quedan fuera; si sobra tiempo, **7-5-03** es el que más enseña: cambia los kilómetros por otro
costo sin tocar la búsqueda. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-7-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un mapa es una tabla con una fila `(ciudad tramo …)` por
ciudad; cada tramo es `(destino km tierra)`, y se usan a través de las barreras del ejemplo
7-1-mapa. Un camino parcial es una lista de ciudades al revés, con su extremo adelante; una agenda
es una lista de caminos parciales, y una combinación recibe los caminos nuevos y la agenda que
quedaba, y devuelve la agenda que sigue. Cada bloque trae escrito lo que hace falta de las etapas
anteriores, la solución del ejercicio 7-5-01 incluida cuando se usa. Los mapas son los de Rumania
de Russell y Norvig (*AIMA*, cap. 3), con las distancias de aima-python (MIT); la tierra es un dato
del curso.

## Dificultad (1)

::: predecir 7-5-02 ¿Qué cambia con el tope?
**(1)** Predecir el valor de cada expresión y, en la segunda tabla, decidir si cada frase vale
siempre, a veces o nunca. El contexto trae `rumania-noroeste`, `rumania` y las funciones del
ejercicio 7-5-01, y además `ruta-con-visitadas`: la búsqueda de la sección 7.4, con su lista de
visitadas, y la combinación con el tope, la que pierde rutas. El mapa entero, con los kilómetros
y la tierra de cada carretera, está dibujado en la [sección 7.5](./seccion-7-5.md#las-rutas-en-el-mapa).
Escribir el valor como lo escribe el intérprete.
:::

[Solución del ejercicio 7-5-02](./soluciones-7-5.md#ejercicio-7-5-02)

## Dificultad (2)

::: ejercicio 7-5-03 La ruta más rápida
**(2)** La ruta más corta no tiene por qué ser la más rápida: un camino de tierra se anda más
despacio. Con las velocidades del ejercicio 7-2-03, 90 km/h en asfalto y 30 en tierra, la ruta de
418 km de `arad` a `bucharest` lleva unas 6 h 52 min, y la de 450 km por `fagaras`, 6 h 40 min.
La búsqueda de costo uniforme sirve para cualquier costo que no sea negativo: solo cambia qué se
suma. Escribir tres funciones:

- `costo-del-recorrido`, que recibe una función de costo, que recibe un tramo y da un número, un
  recorrido y un mapa, y da la suma del costo de cada tramo del recorrido;
- `ruta-de-menor-costo`, que recibe una función de costo y **devuelve una búsqueda**: una función
  que recibe el origen, el destino y el mapa, y da la ruta de menor costo, o `#f` si no hay
  ninguna. Usar `busqueda`, sin tocarla, con una combinación que ordene la agenda por costo;
- `ruta-mas-rapida`, que recibe el origen, el destino y el mapa, y da la ruta que lleva menos
  horas.

`(costo-del-recorrido horas-del-tramo '(arad sibiu fagaras bucharest) rumania)` es `20/3`,
`((ruta-de-menor-costo tramo-km) 'arad 'bucharest rumania)` es
`(arad sibiu rimnicu-vilcea pitesti bucharest)`, y `(ruta-mas-rapida 'arad 'bucharest rumania)`,
`(arad sibiu fagaras bucharest)`. El bloque trae `busqueda` y `por-longitud`, y del ejercicio
7-2-03 las velocidades y `horas-del-tramo`. Sin tope: la ruta de menor costo puede llevar
cualquier cantidad de tierra.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-5-03](./soluciones-7-5.md#ejercicio-7-5-03)

::: ejercicio 7-5-05 Una ruta con paradas
**(2)** Un viaje de `arad` a `bucharest` que pase por `craiova` a buscar a alguien no es la ruta
más corta de `arad` a `bucharest`: es la más corta de `arad` a `craiova` seguida de la más corta de
`craiova` a `bucharest`. Escribir dos funciones:

- `ruta-sin-tope`, que recibe el origen, el destino y el mapa, y da la ruta más corta sin mirar la
  tierra, o `#f` si no hay ninguna;
- `ruta-con-paradas`, que recibe una lista no vacía de ciudades, las paradas, y un mapa, y da el
  recorrido que va de la primera a la última pasando por todas en orden, unidas cada una con la
  siguiente por la ruta más corta entre las dos, o `#f` si alguna de esas rutas no existe. La
  ciudad en la que se juntan dos rutas aparece una sola vez.

`(ruta-con-paradas '(arad craiova bucharest) rumania)` es
`(arad sibiu rimnicu-vilcea craiova pitesti bucharest)`, de 605 km, y
`(ruta-con-paradas '(oradea sibiu oradea) rumania)`, `(oradea sibiu oradea)`. Con una sola parada,
el recorrido es esa ciudad. El bloque trae `busqueda`, `por-longitud` y lo que hace falta de las
etapas anteriores.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-5-05](./soluciones-7-5.md#ejercicio-7-5-05)

## Dificultad (3)

::: ejercicio 7-5-04 Cuánto trabajo ahorra la agenda
**(3)** **Verificar** comprueba que `ruta-mas-corta` da la ruta correcta, pero no ve cuánto trabaja
para darla. Este ejercicio lo cuenta. Un camino parcial se cuenta como **generado** cuando se arma.
La fuerza bruta de la sección 7.3 arma uno por cada llamada a `caminos-con-recorrido` con una
ciudad que no está en el recorrido: son los nodos del árbol de caminos parciales de esa sección.
La búsqueda arma el camino inicial y cada extensión que da `extensiones-sin-ciclos`, pase o no el
tope. Escribir tres funciones, que reciben el origen, el destino, el tope y el mapa, y dan el par
`(ruta . generados)`:

- `fuerza-bruta-contada`, con la ruta de `ruta-por-fuerza-bruta`;
- `ruta-mas-corta-contada`, con la búsqueda de `ruta-mas-corta`;
- `ruta-mas-corta-podada`, que busca como `ruta-mas-corta-contada` con una regla más, la **poda
  por dominancia**: un camino que sale de la agenda se descarta, sin extenderlo, si antes ya se
  extendió otro con el mismo extremo y con kilómetros y tierra menores o iguales. El otro llegó a
  la misma ciudad sin gastar más de nada, y todo lo que se puede hacer siguiendo este se puede
  hacer igual de bien siguiendo aquel.

De `arad` a `bucharest` con tope 1000, las tres dan
`(arad sibiu rimnicu-vilcea pitesti bucharest)`, y arman 62, 26 y 25 caminos. De `timisoara` a
`neamt`, 180, 136 y 52. El bloque trae `ruta-por-fuerza-bruta` y lo demás de la sección 7.3, la
solución del ejercicio 7-5-01, y `alguno?`, de la sección 5.4.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-5-04](./soluciones-7-5.md#ejercicio-7-5-04)
