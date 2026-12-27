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
*Artificial Intelligence: A Modern Approach* (4.ª ed., capítulo 3), plantean el problema de ir de
Arad a Bucarest: veinte ciudades unidas por veintitrés carreteras, cada una con su largo en
kilómetros. Las ciudades y las distancias son las del libro, tal como las escribe `romania_map` en
aima-python, el código de los autores y colaboradores del libro (licencia MIT), y se pueden comparar
con su figura 3.1. El curso agrega un dato que el libro no trae: cuántos de esos kilómetros son de
**tierra**.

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
  seguir, y, salvo un cuarto de hora de la 7.5, quedan fuera del tiempo de la semana.

## Lo que supone

El proyecto se puede empezar apenas se terminan los plegados de la sección 5.6. Supone:

- [3.7 Recursión de cola y acumuladores](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-7.md):
  el argumento que acumula, que aquí es el recorrido de la sección 7.3 y la agenda y las visitadas
  de la 7.4;
- [3.9 Funciones finitas](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-9.md):
  las tablas como listas de pares, con `valor-de` y `sobrescrita`;
- [4.1 Registros y variantes](../capitulo-04-arboles-y-grafos/seccion-4-1.md): un constructor y un
  selector por campo, y nadie más usa `car` sobre el registro;
- [4.4 Árboles n-arios](../capitulo-04-arboles-y-grafos/seccion-4-4.md): las dos funciones que se
  llaman una a la otra, una para un nodo y otra para la lista de sus hijos;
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

- **Semana 5**, secciones 7.1 a 7.3: unas **3 h 40 min**. Leer las tres secciones, ejecutar sus
  ejemplos y hacer sus actividades lleva una hora (22 min la 7.1, 16 la 7.2 y 23 la 7.3), y sus
  cuatro ★, 2 h 40 min (1 h 05 los dos de la 7.1, 45 min el de la 7.2 y 50 el de la 7.3).
- **Semana 6**, secciones 7.4 y 7.5: unas **3 h 45 min**. La lectura lleva otra hora, media hora
  cada sección; sus dos ★, 2 h 30 min, 1 h 15 cada uno; y la práctica sugerida, 15 min: el
  ejercicio 7-5-02.
- Núcleo: unas **7 h 25 min**, con 6 ejercicios ★.
- La etapa optativa, la 7.6, suma 1 h 15 min: 23 min de lectura y 50 min del ejercicio 7-6-01, su
  línea principal.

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

## Ejercicios

Los ejercicios marcados con ★ son las etapas del proyecto, 6 en total, y están al final del texto
de las secciones 7.1 a 7.5: hacerlos es hacer el proyecto. Cada uno pide varias funciones, y su
bloque trae escritas, en la versión de referencia, las de las etapas anteriores que usa. La lista
siguiente los enlaza allí, con su dificultad: (1) se resuelve con lo que presenta la sección, (2)
pide combinar ideas o un razonamiento menos directo, y (3) pide elaboración propia. La etapa
optativa, la 7.6, no tiene ★. Cada sección tiene además su página de práctica, ordenada por
dificultad, y su página de soluciones, explicadas paso a paso; conviene leerlas después de intentar
la etapa.

- **7.1 El mapa como dato** ([práctica](./practica-7-1.md), [soluciones](./soluciones-7-1.md)):
  - [7-1-01](./seccion-7-1.md#ejercicio-7-1-01) Tramos y vecinas (1)
  - [7-1-02](./seccion-7-1.md#ejercicio-7-1-02) Un mapa bien formado (2)
- **7.2 Recorridos** ([práctica](./practica-7-2.md), [soluciones](./soluciones-7-2.md)):
  - [7-2-01](./seccion-7-2.md#ejercicio-7-2-01) ¿Es un recorrido del mapa? (2)
- **7.3 Todos los caminos** ([práctica](./practica-7-3.md), [soluciones](./soluciones-7-3.md)):
  - [7-3-01](./seccion-7-3.md#ejercicio-7-3-01) La ruta más corta por fuerza bruta (2)
- **7.4 Una búsqueda, dos agendas** ([práctica](./practica-7-4.md),
  [soluciones](./soluciones-7-4.md)):
  - [7-4-01](./seccion-7-4.md#ejercicio-7-4-01) La búsqueda genérica (2)
- **7.5 La ruta más corta con tope de tierra** ([práctica](./practica-7-5.md),
  [soluciones](./soluciones-7-5.md)):
  - [7-5-01](./seccion-7-5.md#ejercicio-7-5-01) La ruta más corta con tope de tierra (3)
- **7.6 Un flujo de caminos ordenados por longitud**, optativa ([práctica](./practica-7-6.md),
  [soluciones](./soluciones-7-6.md)): sin ★; su línea principal es el ejercicio 7-6-01, en la
  práctica.

Las páginas de práctica tienen 23 ejercicios más, variaciones y ampliaciones de cada etapa. A
diferencia de los capítulos 1 a 6, casi todos quedan fuera del tiempo de la semana, porque el
núcleo del proyecto ocupa el lugar de la práctica sugerida de las semanas 5 y 6: solo entra
7-5-02, un cuarto de hora. Cada página nombra en su introducción los que más enseñan, para quien
termina la etapa con tiempo, y se listan aquí. Todos tienen solución, y los que piden escribir
código tienen además pruebas.

- 7.1, unos cuarenta minutos: [7-1-03](./practica-7-1.md#ejercicio-7-1-03) De vuelta a la lista
  de carreteras (1) y [7-1-05](./practica-7-1.md#ejercicio-7-1-05) Otra representación del
  tramo (2)
- 7.2, unos cuarenta minutos: [7-2-02](./practica-7-2.md#ejercicio-7-2-02) Predecir
  recorridos (1) y [7-2-03](./practica-7-2.md#ejercicio-7-2-03) Tiempo de viaje (2)
- 7.3, unos cuarenta minutos: [7-3-02](./practica-7-3.md#ejercicio-7-3-02) ¿Cuántos caminos
  hay? (1) y [7-3-03](./practica-7-3.md#ejercicio-7-3-03) Caminos que pasan por una ciudad o la
  evitan (2)
- 7.4, unos cuarenta y cinco minutos: [7-4-02](./practica-7-4.md#ejercicio-7-4-02) ¿Qué ruta da
  cada búsqueda? (1) y [7-4-04](./practica-7-4.md#ejercicio-7-4-04) El mejor primero (2)
- 7.5, un cuarto de hora, dentro de la semana: [7-5-02](./practica-7-5.md#ejercicio-7-5-02) ¿Qué
  cambia con el tope? (1); con más tiempo, [7-5-03](./practica-7-5.md#ejercicio-7-5-03) La ruta
  más rápida (2)
- 7.6, optativa, unos cincuenta minutos: [7-6-01](./practica-7-6.md#ejercicio-7-6-01) Las rutas,
  en orden (2), y después [7-6-02](./practica-7-6.md#ejercicio-7-6-02) Un flujo que no se
  acaba (2)

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 7.1 El mapa como dato | El mapa de Rumania de AIMA, con la tierra que agrega el curso, como tabla de 3.9: una fila por ciudad con sus tramos; el tramo `(destino km tierra)` detrás de su constructor y sus selectores, y el mapa detrás de `tramos-desde`, `ciudades` y `vecinas`; cada carretera en las filas de sus dos puntas; el mapa armado con un plegado a partir del registro de carreteras; un mapa bien formado es simétrico y ninguna tierra supera su largo |
| 7.2 Recorridos | Un recorrido es una lista de ciudades, y sus tramos son sus pares consecutivos; es un recorrido del mapa si cada par está unido por un tramo (`todos?`); su longitud y su tierra son plegados sobre sus tramos; un camino es un recorrido que no repite ciudades |
| 7.3 Todos los caminos | Todos los caminos sin ciclos entre dos ciudades, con el recorrido como argumento; el árbol de caminos parciales; la primera respuesta a la pregunta del proyecto, por fuerza bruta: generar, quedarse con los que no pasan el tope y elegir el más corto con un plegado; cada ciclo del mapa multiplica los caminos, y la fuerza bruta no escala |
| 7.4 Una búsqueda, dos agendas | La agenda guarda los caminos parciales que faltan explorar, al revés, con el extremo adelante; cada paso saca el primero, lo devuelve si llegó y si no mete sus extensiones; ponerlas adelante es la profundidad, y atrás, la anchura; con las visitadas, cada ciudad se explora una vez; una sola `busqueda` recibe el objetivo y la manera de combinar la agenda; la anchura da la ruta de menos tramos, que no es la de menos kilómetros |
| 7.5 La ruta más corta con tope de tierra | Con la agenda ordenada por longitud, el primer camino que llega es el más corto, y `busqueda` no cambia; el tope se respeta al extender; con un tope, una ciudad ya visitada puede servir otra vez por un camino con menos tierra, así que solo se descartan los ciclos de cada camino; la respuesta es la de la fuerza bruta, con mucho menos trabajo |
| 7.6 Un flujo de caminos ordenados por longitud (optativa) | La misma agenda ordenada, sin detenerse, entrega los caminos sin ciclos de a uno, en orden de longitud, como un flujo que se acaba; elegir es filtrar el flujo, y la ruta de la 7.5 es el primero del flujo filtrado; con recorridos que repiten ciudades el flujo no se acaba, y una pregunta sin respuesta no termina |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Un problema grande se resuelve por etapas, cada una con sus pruebas, y cada etapa usa las
  anteriores a través de sus funciones, sin mirar cómo están escritos los datos.
- Esconder la representación detrás de un constructor y sus selectores permite cambiarla sin tocar
  el resto del programa.
- La fuerza bruta, generar todo, filtrar y elegir, es correcta aunque no escale, y sirve de
  referencia para comprobar una solución más rápida.
- En una búsqueda, el orden en que se exploran las opciones es un argumento: la misma función, con
  otra agenda, hace otra búsqueda.
- Descartar trabajo, como las ciudades ya visitadas, es correcto solo si lo descartado no puede
  llevar a una respuesta mejor; con un tope deja de serlo.
- Generar las respuestas en orden y elegir entre ellas son dos tareas separables: un flujo genera
  solo las que alguien pide.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| El mapa como tabla de registros, detrás de sus barreras, y otra representación del tramo con las mismas pruebas (7.1) | Capítulo 8: la base de datos de una biblioteca, con un registro por libro, socio o préstamo detrás de su barrera, y la misma información como tabla con esquema; capítulo 10: el entorno como lista de asociación y la tabla de operadores; Parte III: las barreras de abstracción y las representaciones múltiples del capítulo 2 de *Structure and Interpretation of Computer Programs* (SICP) |
| Plegados sobre una lista de registros, como la longitud y la tierra de un recorrido (7.2) | Capítulo 8: los resúmenes y agrupamientos, que pliegan la lista de registros en un número o en una tabla |
| Generar, filtrar y elegir, y la fuerza bruta como referencia (7.3) | Capítulo 8: las consultas, que filtran registros y ordenan con un comparador y un desempate fijado; Parte IV: el no determinismo con `amb` (SICP 4.3 y el capítulo 14 de *Teach Yourself Scheme in Fixnum Days*), que escribe generar y filtrar como elecciones con vuelta atrás, en los acertijos lógicos |
| La agenda, la profundidad y la anchura con una sola búsqueda (7.4) | Capítulo 9: el grafo de reducción de un término, que se arma recorriendo en anchura desde el término inicial, con un tope de nodos; capítulo 10: la pila con que se evalúa la notación posfija; Parte III: la cola de SICP 3.3, que con asignación agrega al final sin recorrer la lista; Parte IV: la vuelta atrás del `amb` y del intérprete de Prolog, búsquedas en profundidad cuya agenda son las continuaciones de éxito y de fracaso |
| Los grafos Y/O de la práctica 7-4-06 | Parte IV: el intérprete de Prolog, donde los objetivos de una cláusula se cumplen todos, como en un nodo Y, y de las cláusulas de un predicado alcanza una, como en un nodo O |
| Funciones como argumento que cambian la búsqueda: el objetivo, la combinación, la longitud o el costo (7.4 y 7.5) | Capítulo 8: las consultas que reciben y devuelven consultas, y `sort` con el comparador que arma cada pregunta |
| Un flujo de caminos que se acaba y uno que no (7.6) | Capítulo 8: la pregunta final, sobre un flujo de pedidos que no se acaba, donde solo terminan las consultas que miran una parte; Parte III: los flujos de SICP 3.5, combinados con estado; Parte IV: el evaluador `amb` de SICP 4.3, que también entrega sus respuestas de a una, cuando se le pide otra, y los generadores hechos con `call/cc` |

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python
(<https://github.com/aimacode/aima-python>, licencia MIT, © 2016 aima-python contributors). Los
kilómetros de tierra son datos del curso. Fuentes: AIMA-3-rumania, FRSF-guia2-ej33.</small>
