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
**consultas**. Es el que más se parece al examen de la cátedra: el ejercicio 4 de los parciales
procesa los registros de un dominio, una planilla de notas, un torneo, unos almacenes o una
biblioteca, con funciones de primer orden y de orden superior. Aquí el dominio es **una biblioteca
popular**, con tres clases de registro que se cruzan entre sí: los **libros**, los **socios** y los
**préstamos**, que dicen qué libro se llevó qué socio, qué día salió y qué día volvió.

Las consultas crecen en cuatro escalones. Primero se escriben con recursión, una por una, con los
moldes de la cátedra; después con `filtrar`, `map` y los plegados de la sección 5.6, que eligen
filas, eligen columnas y resumen; después las arman funciones que devuelven funciones, como las de
la sección 5.3; y por último son operaciones de una pequeña **álgebra relacional**, la de las bases
de datos de verdad: seleccionar, proyectar, unir y reunir tablas. Al final vuelve la pregunta que los
parciales hacen sobre una lista infinita: los pedidos de préstamo que no dejan de llegar, como un
flujo de la sección 6.3, y qué consultas terminan sobre él.

Un proyecto se lee y se trabaja distinto que los capítulos 1 a 6:

- Cada sección es una **etapa** del proyecto, y su ejercicio marcado con ★ es la etapa misma:
  varias funciones, con las pruebas de **Verificar**. Hacer los ★ de las secciones 8.1 a 8.6 es
  hacer el proyecto.
- Cada etapa usa las anteriores. Para que nadie quede atrás, el bloque de cada etapa trae
  escritas, con el comentario «dadas», las funciones de las etapas anteriores que necesita, en su
  versión de referencia; quien prefiere las suyas las pega encima.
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
núcleo,
la 8.6, supone además
[6.2 Evaluación diferida](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2.md) y
[6.3 Flujos y listas infinitas](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3.md),
y `aleatorio`, de la biblioteca del curso. La etapa optativa 8.8 supone además
[4.3 Árboles binarios de búsqueda](../capitulo-04-arboles-y-grafos/seccion-4-3.md), con los árboles
rojinegros del [ejercicio 4-3-12](../capitulo-04-arboles-y-grafos/practica-4-3.md#ejercicio-4-3-12),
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

- **Semana 5**, secciones 8.1 a 8.3: unas **3 h 30 min** (1 h 05 min de lectura y 2 h 25 min
  de ★).
- **Semana 6**, secciones 8.4 a 8.6: unas **4 h 20 min** (1 h 10 min de lectura y 3 h 10 min de
  ★); la 8.6, después de leer la 6.3.
- Núcleo: unas **7 h 50 min**, con 7 ejercicios ★.
- Las etapas optativas suman alrededor de una hora cada una: la 8.7, 1 h 05 min, y la 8.8, 55 min.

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
  plegado; las dos versiones, lado a lado, y consultas que reciben el criterio y el selector.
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

<!-- Al cerrar el capítulo van aquí ## Ejercicios, ## Resumen y ## Temas que se retoman. -->

<small>La biblioteca, sus libros, sus autores y sus socios son inventados. El formato de las
consultas es el del ejercicio 4 de los parciales de Paradigmas de Programación de la UTN Santa Fe.
Fuentes: CA-ej-movie-database, FRSF-tp3-2C2025-C-1..9, FRSF-parcial-1C2026-biblioteca.</small>
