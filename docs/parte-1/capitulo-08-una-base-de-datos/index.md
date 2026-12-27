---
prev:
  text: "7.6 Un flujo de caminos ordenados por longitud"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-6
next:
  text: "8.1 Los registros y la base"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-1
---

# Capítulo 8 — Una base de datos

Este capítulo es el segundo de los cuatro proyectos integradores de la Parte I, y el de las
**consultas**. Es el que más se parece al examen de la cátedra: el ejercicio de registros de los
parciales, casi siempre el 4, procesa los registros de un dominio, una planilla de notas, un torneo,
unos almacenes o una biblioteca, con funciones de primer orden y de orden superior. Aquí el dominio
es **una biblioteca popular**, con tres clases de registro que se cruzan entre sí: los **libros**,
los **socios** y los **préstamos**, que dicen qué libro se llevó qué socio, qué día salió y qué día
volvió.

Las consultas crecen en cuatro escalones. Primero se escriben con recursión, una por una, con los
moldes de la cátedra; después con `filtrar`, `map` y los plegados de la sección 5.6, que eligen
filas, eligen columnas y resumen; después las arman funciones que devuelven funciones, como las de
la sección 5.3; y por último son operaciones de una pequeña **álgebra relacional**, la de las bases
de datos relacionales: seleccionar, proyectar, unir y reunir tablas. Al final vuelve la pregunta que
los parciales de la UTN Buenos Aires hacen sobre una lista infinita: los pedidos de préstamo que no
dejan de llegar, como un flujo de la sección 6.3, y qué consultas terminan sobre él.

Un proyecto se lee y se trabaja distinto que los capítulos 1 a 6:

- Cada sección es una **etapa** del proyecto, y su ejercicio marcado con ★ es la etapa misma:
  varias funciones, con las pruebas de **Verificar**. Hacer los ★ de las secciones 8.1 a 8.6 es
  hacer el proyecto.
- Cada etapa usa las anteriores. Para que una etapa se pueda hacer sin haber resuelto las
  anteriores, el bloque de cada etapa trae escritas, con el comentario «dadas», las funciones de las
  etapas anteriores que necesita, en su versión de referencia; quien prefiere las suyas las pega
  encima.
- Verificar prueba cada función con las dos bases que muestra el texto, la de una biblioteca de
  barrio y la de una biblioteca escolar, y con una tercera, definida solo en las pruebas ocultas,
  con empates en cada ranking. Así, ninguna solución puede depender de los datos que se ven.
- Las páginas de práctica traen otros dominios (un almacén, una planilla de notas, un torneo, una
  carrera por etapas) y ampliaciones de cada etapa. No hacen falta para seguir, y quedan fuera del
  tiempo de la semana.

## Lo que supone

El proyecto se puede empezar apenas se terminan los plegados de la sección 5.6. Supone:

- [3.2 Seleccionar elementos](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-2.md):
  buscar un registro por su clave en una lista de registros, y devolver `#f` si no está;
- [3.9 Funciones finitas](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-9.md):
  las tablas como listas de pares, con `valor-de` y `sobrescrita`;
- [4.1 Registros y variantes](../capitulo-04-arboles-y-grafos/seccion-4-1.md): un constructor y un
  selector por campo, la regla de oro, y «cambiar un campo es construir otro registro»;
- [5.3 Secciones y currificación](../capitulo-05-funciones-de-orden-superior/seccion-5-3.md): las
  fábricas de funciones y `sort` con un comparador;
- [5.4 Filtrar](../capitulo-05-funciones-de-orden-superior/seccion-5-4.md),
  [5.5 Componer y construir](../capitulo-05-funciones-de-orden-superior/seccion-5-5.md) y
  [5.6 Reducir y acumular](../capitulo-05-funciones-de-orden-superior/seccion-5-6.md): `filtrar`,
  `alguno?`, `todos?`, `componer` y los plegados.

Supone también lo que esas secciones suponen: los capítulos 1 a 3, 5.1 y 5.2. La última etapa del
núcleo, la 8.6, supone además
[6.2 Evaluación diferida](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2.md) y
[6.3 Flujos y listas infinitas](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3.md),
y `aleatorio`, de la biblioteca del curso. La etapa optativa 8.8 supone además
[4.3 Árboles binarios de búsqueda](../capitulo-04-arboles-y-grafos/seccion-4-3.md), con los árboles
rojinegros del [ejercicio 4-3-12](../capitulo-04-arboles-y-grafos/practica-4-3.md#ejercicio-4-3-12)
y los registros con clave repetida del
[ejercicio 4-3-06](../capitulo-04-arboles-y-grafos/practica-4-3.md#ejercicio-4-3-06),
y la inserción con comparador y clave del
[ejercicio 5-1-29](../capitulo-05-funciones-de-orden-superior/practica-5-1.md#ejercicio-5-1-29).
Nada de las secciones 5.7 a 5.9.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- representar los datos de un dominio con varias clases de registro, cada una detrás de su
  barrera, que se cruzan por una clave, y escribir consultas sin mirar cómo están escritos;
- escribir consultas de primer orden con los moldes de la cátedra (buscar, filtrar, transformar,
  máximo), y escribirlas otra vez con `filtrar`, `map` y plegados;
- armar consultas con funciones que reciben y devuelven criterios y consultas;
- ver la misma información como tablas con esquema, y consultarla con seleccionar, proyectar, unir
  y reunir;
- agrupar registros por una clave, contar y ordenar los grupos con un desempate fijado;
- decidir qué consultas terminan sobre un flujo infinito de pedidos y cuáles no;
- (optativo) responder preguntas escritas como listas de palabras, con patrones y acciones, y
  buscar registros con un índice sobre un árbol balanceado.

::: info Tiempo estimado

El proyecto se empieza en la semana 5 y sigue en la 6. Su núcleo, las secciones 8.1 a 8.6, ocupa
el lugar de la práctica sugerida de esas dos semanas (4 h cada una), así que la semana de quien
hace el proyecto sigue en unas 11 h:

- **Semana 5**, secciones 8.1 a 8.3: unas **3 h 30 min**. Leer las tres secciones, ejecutar sus
  ejemplos y hacer sus actividades lleva 1 h 05 min (21 min la 8.1, 22 la 8.2 y 22 la 8.3), y sus
  tres ★, 2 h 25 min (45 min el de la 8.1 y 50 cada uno los de la 8.2 y la 8.3).
- **Semana 6**, secciones 8.4 a 8.6: unas **4 h 25 min**. La lectura lleva 1 h 15 min (30 min la
  8.4, 20 la 8.5 y 25 la 8.6), y sus cuatro ★, 3 h 10 min (1 h 30 min los dos de la 8.4, 45 min el
  de la 8.5 y 55 el de la 8.6). La 8.6 se lee después de la 6.3.
- Núcleo: unas **7 h 55 min**, con 7 ejercicios ★.
- Las etapas optativas suman alrededor de una hora cada una: la 8.7, 1 h 05 min (25 min de lectura
  y 40 del ejercicio 8-7-01, su línea principal), y la 8.8, 55 min (20 min de lectura y 35 del
  ejercicio 8-8-01).

:::

Las soluciones de los ★ y de la práctica, explicadas paso a paso, están en una página aparte para
cada sección. Conviene leerlas después de intentar la etapa: la siguiente etapa trae la solución de
referencia de todos modos.

## Secciones

- [8.1 Los registros y la base](./seccion-8-1.md): libros, socios y préstamos, cada uno detrás de
  su barrera, y la base como un registro de tres listas; la regla de oro; las primeras consultas
  con recursión, con los moldes «buscar», «filtrar» y «máximo»; prestar y devolver construyen una
  base nueva.
- [8.2 Consultas con orden superior](./seccion-8-2.md): las consultas de la 8.1 otra vez, sin
  recursión: elegir filas es `filtrar`, elegir columnas es `map` con un selector y resumir es un
  plegado; las dos versiones, una junto a la otra, y consultas que reciben el criterio y el selector.
- [8.3 Consultas que devuelven consultas](./seccion-8-3.md): criterios como valores, hechos por
  fábricas y juntados con `o-bien`, `y-tambien` y `todos-los-criterios`; elegir filas, elegir la
  columna y resumir como piezas de una tubería, y la consulta entera armada con `componer`.
- [8.4 Un álgebra relacional](./seccion-8-4.md): la biblioteca como tablas con esquema, y una
  función definida por extensión como una relación; seleccionar, proyectar, unir y reunir, cuatro
  operaciones que devuelven tablas; qué títulos se llevó cada socio, con dos reuniones.
- [8.5 Resúmenes y agrupamientos](./seccion-8-5.md): agrupar con un plegado en una tabla de pares,
  contar, sumar y promediar por grupo, el ranking con un desempate fijado, y el informe del mes.
- [8.6 La pregunta sobre una lista infinita](./seccion-8-6.md): los pedidos de préstamo como un
  flujo que no se acaba, sorteados con una semilla; qué consultas terminan sobre él y por qué, y
  los resúmenes de la 8.5 sobre los pedidos hasta un día.
- [8.7 Preguntas en castellano](./seccion-8-7.md) (optativa): preguntas escritas como listas de
  palabras, respondidas por reglas que juntan un patrón con comodines y una acción que consulta la
  base; una sesión es la lista de las respuestas, con `no-se` y `no-entiendo`.
- [8.8 Índices por clave](./seccion-8-8.md) (optativa): un índice guarda una comparación de tres
  vías, una clave y un árbol rojinegro; dos índices sobre los mismos libros, por título y por autor;
  insertar devuelve un índice nuevo, y buscar sigue un camino: cambia el costo, no la respuesta.

## Ejercicios

Los ejercicios marcados con ★ son las etapas del proyecto, 7 en total, y están al final del texto
de las secciones 8.1 a 8.6: hacerlos es hacer el proyecto. Cada uno pide varias funciones, y su
bloque trae escritas, en la versión de referencia, las de las etapas anteriores que usa. La lista
siguiente los enlaza allí, con su dificultad: (1) se resuelve con lo que presenta la sección, (2)
pide combinar ideas o un razonamiento menos directo, y (3) pide elaboración propia. Las etapas
optativas, la 8.7 y la 8.8, no tienen ★. Cada sección tiene además su página de práctica, ordenada
por dificultad, y su página de soluciones, explicadas paso a paso; conviene leerlas después de
intentar la etapa.

- **8.1 Los registros y la base** ([práctica](./practica-8-1.md),
  [soluciones](./soluciones-8-1.md)):
  - [8-1-01](./seccion-8-1.md#ejercicio-8-1-01) Consultas de primer orden (1)
- **8.2 Consultas con orden superior** ([práctica](./practica-8-2.md),
  [soluciones](./soluciones-8-2.md)):
  - [8-2-01](./seccion-8-2.md#ejercicio-8-2-01) Consultas sin recursión (2)
- **8.3 Consultas que devuelven consultas** ([práctica](./practica-8-3.md),
  [soluciones](./soluciones-8-3.md)):
  - [8-3-01](./seccion-8-3.md#ejercicio-8-3-01) Fábricas de consultas (2)
- **8.4 Un álgebra relacional** ([práctica](./practica-8-4.md),
  [soluciones](./soluciones-8-4.md)):
  - [8-4-01](./seccion-8-4.md#ejercicio-8-4-01) Seleccionar, proyectar y unir (2)
  - [8-4-02](./seccion-8-4.md#ejercicio-8-4-02) Reunir dos tablas (3)
- **8.5 Resúmenes y agrupamientos** ([práctica](./practica-8-5.md),
  [soluciones](./soluciones-8-5.md)):
  - [8-5-01](./seccion-8-5.md#ejercicio-8-5-01) El informe del mes (2)
- **8.6 La pregunta sobre una lista infinita** ([práctica](./practica-8-6.md),
  [soluciones](./soluciones-8-6.md)):
  - [8-6-01](./seccion-8-6.md#ejercicio-8-6-01) Consultas sobre un flujo de pedidos (2), con su
    tabla «Qué consultas terminan»
- **8.7 Preguntas en castellano**, optativa ([práctica](./practica-8-7.md),
  [soluciones](./soluciones-8-7.md)): sin ★; su línea principal es el ejercicio 8-7-01, en la
  práctica.
- **8.8 Índices por clave**, optativa ([práctica](./practica-8-8.md),
  [soluciones](./soluciones-8-8.md)): sin ★; su línea principal es el ejercicio 8-8-01, en la
  práctica.

Las páginas de práctica tienen 23 ejercicios más: las mismas preguntas en otros dominios, muchos
con la forma de los parciales de la cátedra y de otra facultad, y ampliaciones de cada etapa. Como
el núcleo del proyecto ocupa el lugar de la práctica sugerida de las semanas 5 y 6, todos quedan
fuera del tiempo de la semana; las líneas principales de las etapas optativas, 8-7-01 y 8-8-01,
son parte de la hora de cada etapa. Cada página nombra en su introducción los que más enseñan, para
quien termina la etapa con tiempo, y se listan aquí. Todos tienen solución, y los que piden escribir
código tienen además pruebas.

- 8.1, unos cuarenta minutos: [8-1-02](./practica-8-1.md#ejercicio-8-1-02) Predecir sobre la
  base (1) y [8-1-04](./practica-8-1.md#ejercicio-8-1-04) Prestar y devolver (2)
- 8.2, unos cuarenta minutos: [8-2-02](./practica-8-2.md#ejercicio-8-2-02) Una planilla de
  notas (2), con la forma del ejercicio 4 de un parcial
- 8.3, alrededor de una hora: [8-3-04](./practica-8-3.md#ejercicio-8-3-04) Predecir consultas
  armadas (1), unos veinte minutos, y [8-3-02](./practica-8-3.md#ejercicio-8-3-02) Artículos y
  criterios (2), unos cuarenta; con más tiempo, el más largo,
  [8-3-03](./practica-8-3.md#ejercicio-8-3-03) Palos de minigolf (3)
- 8.4, alrededor de hora y media: [8-4-06](./practica-8-4.md#ejercicio-8-4-06) Relaciones y
  funciones (1), unos quince minutos, y [8-4-03](./practica-8-4.md#ejercicio-8-4-03) Sacar un
  cálculo de la recursión (2) y [8-4-05](./practica-8-4.md#ejercicio-8-4-05) Talles y factura (2),
  unos cuarenta cada uno; con más tiempo, el más largo,
  [8-4-04](./practica-8-4.md#ejercicio-8-4-04) Reordenar las columnas (3)
- 8.5, unos cuarenta minutos: [8-5-02](./practica-8-5.md#ejercicio-8-5-02) La tabla de
  posiciones (2); con más tiempo, [8-5-03](./practica-8-5.md#ejercicio-8-5-03) Una carrera por
  tramos (3) y [8-5-04](./practica-8-5.md#ejercicio-8-5-04) Un parcial integrador (3), del tamaño
  de un ejercicio de parcial, una hora o más cada uno
- 8.6, una hora o más cada uno, con la forma de dos parciales:
  [8-6-02](./practica-8-6.md#ejercicio-8-6-02) Transformaciones sin fin (3) y
  [8-6-03](./practica-8-6.md#ejercicio-8-6-03) Mascotas y juguetes (3)
- 8.7, optativa, unos cuarenta minutos: [8-7-01](./practica-8-7.md#ejercicio-8-7-01) Sustituciones
  y el sistema completo (2); con más tiempo, [8-7-02](./practica-8-7.md#ejercicio-8-7-02) Comodines
  nuevos (2), [8-7-03](./practica-8-7.md#ejercicio-8-7-03) Más preguntas (2) y
  [8-7-04](./practica-8-7.md#ejercicio-8-7-04) Comodines en cualquier lugar (3)
- 8.8, optativa, unos treinta y cinco minutos: [8-8-01](./practica-8-8.md#ejercicio-8-8-01)
  Insertar y recuperar (2), y después [8-8-02](./practica-8-8.md#ejercicio-8-8-02) Cargar la base
  en dos índices (2)

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 8.1 Los registros y la base | Tres clases de registro sin etiqueta, libros, socios y préstamos, cada una detrás de su constructor y un selector por campo, que se cruzan por el código del libro y el número del socio; la base, un registro de tres listas; la regla de oro: fuera de la barrera, nunca `car` ni `cadr` sobre un registro, así que el código se lee en el idioma del problema y la representación se puede cambiar; las consultas del examen con recursión, con los moldes «buscar», «filtrar» y «máximo»; prestar y devolver construyen una base nueva |
| 8.2 Consultas con orden superior | Las consultas de la 8.1 sin recursión explícita: elegir filas es `filtrar`, elegir columnas es `map` con un selector y resumir es un plegado; comparada con la versión recursiva, cada consulta dice lo mismo con menos piezas; las consultas generales reciben el criterio y el selector en el orden de la tubería, con la lista al final |
| 8.3 Consultas que devuelven consultas | Un criterio es un valor: lo fabrican `del-genero`, `con-autor`, `publicado-antes-de` y `del-socio`, y lo combinan `o-bien`, `y-tambien` y `todos-los-criterios`; elegir filas, elegir la columna y resumir son piezas de una tubería, y `consulta` las junta con `componer` en una función que espera la base |
| 8.4 Un álgebra relacional | Una tabla es un esquema con sus filas, y una función definida por extensión es una relación; seleccionar, proyectar, unir y reunir reciben tablas y devuelven tablas, así que se encadenan; proyectar deja las filas repetidas y unir las quita; reunir cruza dos tablas por una columna en común, como el `SELECT … FROM … WHERE` de SQL, y con dos reuniones salen los títulos que se llevó cada socio |
| 8.5 Resúmenes y agrupamientos | Agrupar es plegar la lista en una tabla de pares `(clave . registros)`, y contar, sumar o promediar por grupo es cambiar cada grupo por su resumen; el orden de los grupos no responde nada, y un ranking lo fija con `sort` y un desempate; el informe del mes junta cuatro consultas en una lista, con el formato del ejercicio 4 de los parciales |
| 8.6 La pregunta sobre una lista infinita | Los pedidos de préstamo, un flujo que no se acaba, sorteado con una semilla; una consulta termina si le alcanza con mirar un principio finito del flujo: buscar termina si hay alguno, «¿hay alguno?» solo si la respuesta es sí, y contar y resumir nunca; los resúmenes de la 8.5 sí terminan sobre los pedidos hasta un día, un principio que se corta en el primer pedido que no cumple; `primeros` sobre un flujo filtrado busca uno de más |
| 8.7 Preguntas en castellano (optativa) | Una pregunta es una lista de palabras; una regla junta un patrón, con el comodín `...`, y una acción que recibe lo que cubrió cada comodín y consulta la base; responde la primera regla cuyo patrón coincide, con `no-se` si la base no tiene la respuesta y `no-entiendo` si ningún patrón coincide; una sesión es la lista de las respuestas, un valor sin entrada ni salida; el sistema compara palabras, no las entiende |
| 8.8 Índices por clave (optativa) | Un índice guarda una comparación de tres vías (`<`, `=`, `>`), una clave y un árbol rojinegro con los registros; dos índices sobre los mismos libros, por título y por autor; insertar devuelve un índice nuevo; buscar sigue un camino, y los registros de una clave repetida se recuperan siguiendo los dos lados con `=`; el índice cambia el costo, no la respuesta: unas pocas comparaciones contra la lista entera, a cambio de armar y mantener cada índice |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Un dominio con varias clases de registro se escribe detrás de barreras, una por clase, y las
  consultas se cruzan por las claves sin mirar cómo están escritos los registros.
- Elegir filas, elegir columnas y resumir son las tres piezas de casi toda consulta, y cada una es
  una función de orden superior con su criterio, su selector o su plegado.
- Una consulta es un valor: se fabrica, se combina con otras y se aplica después a la base.
- Operaciones que reciben y devuelven tablas, como las del álgebra relacional, se encadenan como
  se encadenan las funciones.
- Un resultado cuyo orden no responde nada se compara como conjunto; un ranking fija su desempate.
- Sobre un flujo infinito, una pregunta termina solo si la decide un principio finito: buscar puede
  terminar, contar no.
- Un índice cambia cuánto cuesta una consulta, no lo que responde: la lista y el árbol dan los
  mismos registros.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| Registros sin etiqueta detrás de sus barreras, cruzados por una clave, y la regla de oro (8.1) | Capítulo 9: los términos del cálculo lambda detrás de la interfaz de la sección 6.4; capítulo 10: el entorno como lista de asociación y la tabla de operadores, tablas de la 3.9 buscadas por su clave; Parte II: el proyecto de la base de datos de *Simply Scheme* (su Parte VI), con las mismas consultas sobre una base que cambia en su lugar, el primer contacto con los efectos; Parte III: las barreras de abstracción y las representaciones múltiples del capítulo 2 de *Structure and Interpretation of Computer Programs* (SICP), donde los datos con etiqueta permiten preguntar de qué clase es un registro |
| Elegir filas, elegir columnas y resumir con `filtrar`, `map` y plegados (8.2), y consultas que devuelven consultas (8.3) | Parte II: `every`, `keep` y `accumulate`, el orden superior de *Simply Scheme* sobre palabras y oraciones; Parte III: las secuencias como interfaces convencionales del capítulo 2 de SICP, tuberías de filtrar, transformar y acumular |
| Tablas con esquema y el álgebra relacional: seleccionar, proyectar, unir y reunir (8.4) | Parte III: las tablas de SICP 3.3, que con asignación se cambian en su lugar; Parte IV: el intérprete de Prolog, donde un predicado definido por hechos es una relación y una cláusula como `abuelo(X, Z) :- padre(X, Y), padre(Y, Z).` es una reunión de `padre` consigo misma por la variable compartida, y el sistema de consultas de SICP 4.4, una base de datos que se pregunta con patrones |
| Agrupar, contar y ordenar con desempate (8.5) | Parte II: el proyecto de la base de datos de *Simply Scheme*, que ordena y cuenta los registros de una base que el programa va cambiando |
| Un flujo de pedidos y las consultas que terminan sobre él (8.6) | Parte III: los flujos de SICP 3.5, combinados con estado; Parte IV: los generadores hechos con `call/cc`, que también entregan los valores de a uno, cuando se les pide otro |
| Patrones con comodines, sustituciones y reglas (8.7) | Capítulo 10: leer las notaciones posfija e infija, otra vez una lista de símbolos que se recorre para entenderla; Parte II: el reconocedor de patrones del capítulo 16 de *Simply Scheme*; Parte IV: la unificación del intérprete de Prolog, una coincidencia de patrones con variables en los dos lados, y la del sistema de consultas de SICP 4.4 |
| Índices sobre árboles rojinegros: el costo de una búsqueda (8.8) | Parte II: los vectores mutables, que cambian un registro en su lugar; Parte III: los conjuntos como árboles binarios y la recuperación de información del capítulo 2 de SICP, y las tablas de SICP 3.3, donde insertar cambia la tabla en lugar de devolver otra |

<small>La biblioteca, sus libros, sus autores y sus socios son inventados. El formato de las
consultas es el del ejercicio 4 de los parciales de Paradigmas de Programación de la UTN Santa Fe.
Fuentes: CA-ej-movie-database, FRSF-tp3-2C2025-C-1..9, FRSF-parcial-1C2026-biblioteca.</small>
