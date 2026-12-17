---
prev:
  text: "6.8 Prueba por inducción"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-8
next:
  text: "7.1 El mapa como dato"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-1
---

# Capítulo 7 — Rutas en un mapa

Este capítulo es el primero de los cuatro proyectos integradores de la Parte I, y el de la
**búsqueda**. Su mapa es el de las carreteras de Rumania con que Stuart Russell y Peter Norvig, en
*Artificial Intelligence: A Modern Approach* (capítulo 3), plantean el problema de ir de Arad a
Bucarest: veinte ciudades unidas por veintitrés carreteras, cada una con su largo en kilómetros. Las
ciudades y las distancias son las del libro, tal como las escribe `romania_map` en aima-python, el
código de los autores y colaboradores del libro (licencia MIT), y se pueden comparar con su figura
3.1. El curso agrega un dato que el libro no trae: cuántos de esos kilómetros son de **tierra**.

La pregunta final es la del ejercicio 33 de la Guía 2 de la cátedra: **la ruta más corta entre dos
ciudades que no recorre más de un máximo de kilómetros de tierra**. Para llegar a ella, el capítulo
escribe una sola función de búsqueda, de orden superior, que recibe la manera de ordenar la
**agenda**, la lista de los caminos que faltan explorar. Con la agenda como pila, la búsqueda es en
profundidad; como cola, en anchura; ordenada por longitud, encuentra la ruta más corta en
kilómetros, que no es la de menos tramos. La sección 4.7 dejó escritas la profundidad y la anchura
como dos funciones que difieren en una línea, y la sección 5.9 anunció la búsqueda «el mejor
primero»: aquí las tres son la misma función con otra agenda.

Un proyecto se lee y se trabaja distinto que los capítulos anteriores:

- Cada sección es una **etapa** del proyecto, y su ejercicio marcado con ★ es la etapa misma:
  varias funciones, con las pruebas de **Verificar**. Hacer los ★ de las secciones 7.1 a 7.5 es
  hacer el proyecto.
- Cada etapa usa las anteriores. Para que nadie quede atrás, el bloque de cada etapa trae
  escritas, con el comentario «dadas», las funciones de las etapas anteriores que necesita, en su
  versión de referencia; quien prefiere las suyas las pega encima.
- Verificar prueba cada función con los mapas que muestra el texto y con otros dos, definidos solo
  en las pruebas ocultas: el este de Rumania y el mapa entero con otra tierra en cada carretera, como
  después de una lluvia. Así, ninguna solución puede depender de los datos que se ven.
- Las páginas de práctica traen variaciones y ampliaciones de cada etapa. No hacen falta para
  seguir, y quedan fuera del tiempo de la semana.

## Lo que supone

El proyecto se puede empezar apenas se terminan los plegados de la sección 5.6. Supone:

- [3.9 Funciones finitas](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-9.md):
  las tablas como listas de pares, con `valor-de` y `sobrescrita`;
- [4.1 Registros y variantes](../capitulo-04-arboles-y-grafos/seccion-4-1.md): un constructor y un
  selector por campo, y nadie más usa `car` sobre el registro;
- [4.7 Grafos](../capitulo-04-arboles-y-grafos/seccion-4-7.md): la lista de adyacencia, los
  recorridos con los visitados como argumento, la cola de la anchura, los caminos sin ciclos y el
  grafo con pesos del ejercicio 4-7-09;
- [5.1 Funciones como valores](../capitulo-05-funciones-de-orden-superior/seccion-5-1.md),
  [5.2 Abstracción funcional](../capitulo-05-funciones-de-orden-superior/seccion-5-2.md) y
  [5.3 Secciones y currificación](../capitulo-05-funciones-de-orden-superior/seccion-5-3.md): pasar
  funciones como argumento, `map` y `sort` con un comparador;
- [5.4 Filtrar](../capitulo-05-funciones-de-orden-superior/seccion-5-4.md),
  [5.5 Componer y construir](../capitulo-05-funciones-de-orden-superior/seccion-5-5.md) y
  [5.6 Reducir y acumular](../capitulo-05-funciones-de-orden-superior/seccion-5-6.md): `filtrar`,
  `alguno?`, `todos?` y los plegados.

La etapa optativa, la 7.6, supone además
[6.2 Evaluación diferida](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2.md) y
[6.3 Flujos y listas infinitas](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3.md).
Nada más de los capítulos 5 y 6: la búsqueda genérica se presenta aquí desde el principio. La «lista
de éxitos» de la sección 5.9 es una lectura complementaria.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- representar un mapa con datos: una tabla de ciudades cuyos tramos son registros, detrás de
  funciones que esconden cómo están escritos;
- decidir si una lista de ciudades es un recorrido del mapa, y calcular su longitud y su tierra con
  plegados;
- generar todos los caminos sin ciclos entre dos ciudades, quedarse con los que cumplen una
  condición y elegir el mejor, y explicar por qué esa fuerza bruta no escala;
- escribir una búsqueda que recibe como argumento la manera de armar su agenda, y obtener de ella
  la búsqueda en profundidad y la búsqueda en anchura;
- encontrar la ruta más corta con la agenda ordenada por longitud, respetando un tope de tierra, y
  explicar por qué con un tope ya no se pueden descartar las ciudades visitadas;
- (optativo) entregar los caminos de a uno, en orden de longitud, como un flujo.

::: info Tiempo estimado

El proyecto se empieza en la semana 5 y sigue en la 6. Su núcleo, las secciones 7.1 a 7.5, ocupa
el lugar de la práctica sugerida de esas dos semanas (4 h cada una), así que la semana de quien
hace el proyecto sigue en unas 11 h:

- **Semana 5**, secciones 7.1 a 7.3: unas **3 h 35 min** (55 min de lectura y 2 h 40 min de ★).
- **Semana 6**, secciones 7.4 y 7.5: unas **3 h 40 min** (55 min de lectura, 2 h 30 min de ★ y
  15 min de práctica sugerida, el ejercicio 7-5-02).
- Núcleo: unas **7 h 15 min**, con 6 ejercicios ★.
- La etapa optativa, la 7.6, suma 1 h 15 min.

:::

Las soluciones de los ★ y de la práctica, explicadas paso a paso, están en una página aparte para
cada sección. Conviene leerlas después de intentar la etapa: la siguiente etapa trae la solución de
referencia de todos modos.

## Secciones

- [7.1 El mapa como dato](./seccion-7-1.md): el mapa de Rumania como tabla de 3.9, una fila por
  ciudad; el tramo, `(destino km tierra)`, detrás de su constructor y sus selectores; `tramos-desde`,
  `ciudades` y `vecinas`; cada carretera en las dos filas; el mapa armado con un plegado a partir
  del registro de carreteras.
- [7.2 Recorridos](./seccion-7-2.md): un recorrido es una lista de ciudades; sus pares
  consecutivos, con recursión y con `map`; si es un recorrido del mapa (`todos?`), su longitud y su
  tierra (plegados sobre sus tramos), y si repite ciudades.
- [7.3 Todos los caminos](./seccion-7-3.md): todos los caminos sin ciclos entre dos ciudades, con
  el recorrido como argumento; el árbol de caminos parciales; la ruta más corta que no pasa el tope
  de tierra, por fuerza bruta: generar, filtrar y elegir; cuántos caminos hay, y por qué no escala.
- [7.4 Una búsqueda, dos agendas](./seccion-7-4.md): la agenda de caminos parciales y la lista de
  ciudades visitadas; la profundidad y la anchura, que difieren en una línea; qué ruta encuentra
  cada una; una sola búsqueda de orden superior que recibe el objetivo y cómo combinar la agenda.
- [7.5 La ruta más corta con tope de tierra](./seccion-7-5.md): la agenda ordenada por longitud,
  con la misma búsqueda; por qué el primer camino que llega es el más corto; el tope de tierra, y
  por qué con él no se descartan las ciudades ya visitadas, sino solo los ciclos de cada camino.
- [7.6 Un flujo de caminos ordenados por longitud](./seccion-7-6.md) (optativa): la misma agenda
  ordenada, sin detenerse, entrega todos los caminos sin ciclos de a uno, en orden de longitud,
  como un flujo que se acaba; elegir es filtrar, y la ruta de la 7.5 es el primero del flujo
  filtrado; los recorridos que repiten ciudades, un flujo que no se acaba.

<!-- Al cerrar el capítulo van aquí ## Ejercicios, ## Resumen y ## Temas que se retoman. -->

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python
(<https://github.com/aimacode/aima-python>, licencia MIT, © 2016 aima-python contributors). Los
kilómetros de tierra son datos del curso. Fuentes: AIMA-3-rumania, FRSF-guia2-ej33.</small>
