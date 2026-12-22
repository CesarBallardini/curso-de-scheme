# Catálogo del capítulo 8 — Una base de datos (borrador)

Este archivo planea el proyecto del capítulo 8 y decide, para cada ítem fuente destinado al
capítulo, en qué ítem del curso se convierte. Es la entrada de quienes escriban las secciones (una
etapa del proyecto por sección). Lleva el prefijo `borrador-` para que `make catalogo` no lo haga
cumplir hasta que el capítulo esté escrito; después se renombra a `capitulo-08.md`.

**Fuentes.** Las filas de `plan/banco-de-ejercicios/*.md` cuya ubicación empieza con `I 8` o `I-8`
(48: 26 de `concrete-abstractions.md`, 7 de `cursos-en-castellano.md`, 6 de `drawing-programs.md`,
7 de `htdp-indiana.md` y 2 de `michaelson.md`; eran 49 hasta que `DP-ej-grafo-y-o` pasó a `I 7` el
15/12/2026), las filas «Fuera» de los catálogos cerrados que
mandan aquí (una del capítulo 4, `FRSF-tp3-2C2025-C-1..9`; siete del capítulo 5, los parciales de
FRBA, `MK-CH-1..11` y `FRBA08-G5-2`/`3`; una del capítulo 6, `HtDP2e-ej-403`…`411`), y el material
de FRSF de [cursos-anteriores.md](../cursos-anteriores.md), sección 5.B (ids `FRSF-…`, que
`make catalogo` no exige). Todas las fuentes de los bancos que mandan esas filas «Fuera» ya están
entre las 49. [L-99](../l-99.md) no asigna ningún problema a este capítulo. Fuentes de 5.B ya
catalogadas en otros capítulos (`FRSF-parcial-2C2022-ej4a` en 3-4-11, `FRSF-tp3-2C2025-C-3` en
3-2-buscar-un-registro, `FRSF-tp3-2C2025-C-9` en 5-4-05, la generalización de la inserción con
comparador y clave de *Concrete Abstractions* en 5-1-29, el árbol rojinegro en 4-3-12) se citan en
las notas con «véase», sin volver a acreditarlas.

**Roles.**

- `texto`: ejemplo trabajado en `seccion-8-M.md`, explicado a fondo (qué calcula, cada forma nueva,
  una traza de la consulta, variaciones). Archivo `ejemplos/capitulo-08/8-M-<nombre>.scm`, con
  `; ⇒ v` después de cada forma.
- `★`: una etapa del proyecto, en `seccion-8-M.md`: las funciones que el proyecto necesita, con
  Verificar. Hacer los ★ de 8.1 a 8.6 es hacer el proyecto.
- `práctica`: variaciones, otros dominios y ampliaciones de la etapa, en `practica-8-M.md`, por
  dificultad. No hacen falta para seguir.
- Las etapas optativas (8.7 y 8.8) no tienen ★, como la 3.10: su línea principal es práctica.

**Ids y archivos.** Los ejemplos se llaman `8-M-<nombre>`; los ejercicios, `8-M-KK`, primero los ★
y después la práctica de dificultad (1) a (3), con archivo
`ejercicios/capitulo-08/8-M-KK-<nombre>.scm`. Páginas en
`docs/parte-1/capitulo-08-una-base-de-datos/`. Nombres en castellano, kebab-case y ASCII.

**Columnas.** `fuentes` lista todos los ids fundidos en el ítem, el principal primero; «—» marca un
ítem propio, sin fuente. Las `notas` dicen la adaptación (versión pura, datos propios, otro
dominio), lo que el ítem supone y el **formato de respuesta**: `F1` (escribir una definición, el
formato por omisión), `F15` (dos representaciones, las mismas pruebas), `F18` (una función que
devuelve una función: Verificar comprueba primero que el resultado sea un procedimiento y después lo
aplica), `F13` (contar pasos), `predecir`, `clasificar`, `escribir` (las tablas de filas, nunca
`respuesta-N`), `PP` (**prueba por propiedad**: las pruebas ocultas definen una solución de
referencia y comparan con ella, o comprueban una propiedad del resultado, en lugar de fijar el valor
exacto).

**Conteos.** 48 ids fuente de los bancos (todos los del extracto, ninguno de L-99), todos en filas
del catálogo; `DP-ej-grafo-y-o`, que el banco ubicaba aquí, queda en «Fuera» como registro (el banco
dice `I 7` desde el 15/12/2026); además, 5 ids de FRSF. 38 ítems del
curso: 8 ejemplos `texto`, 7 ★ y 23 de práctica. El núcleo es propio (la biblioteca); las fuentes
dan el álgebra relacional (HtDP), los otros dominios de la práctica (FRSF, FRBA, `MK-CH`, *Drawing
Programs*, Michaelson) y las dos etapas optativas (*Concrete Abstractions*, caps. 7 y 13).

| Sección | texto | ★ | práctica | ids fuente |
|---|---|---|---|---|
| 8.1 Los registros y la base | 1 | 1 | 3 | 3 (más 3 de FRSF) |
| 8.2 Consultas con orden superior | 1 | 1 | 2 | 4 (más 1 de FRSF) |
| 8.3 Consultas que devuelven consultas | 1 | 1 | 3 | 2 |
| 8.4 Un álgebra relacional | 1 | 2 | 4 | 13 |
| 8.5 Resúmenes y agrupamientos | 1 | 1 | 3 | 2 (más 1 de FRSF) |
| 8.6 La pregunta sobre una lista infinita | 1 | 1 | 2 | 2 |
| 8.7 Preguntas en castellano (optativa) | 1 | 0 | 4 | 17 |
| 8.8 Índices por clave (optativa) | 1 | 0 | 2 | 5 |
| **Total** | **8** | **7** | **23** | **48** (y 1 en «Fuera», ya `I 7`) |

## Plan de secciones

### El capítulo en una página

- **Qué es.** El proyecto de las consultas, el que más se parece al examen de la cátedra: el Ej. 4
  de los parciales de FRSF (35 puntos) procesa registros de un dominio (una planilla de notas, un
  torneo, una biblioteca, unos almacenes) con funciones de primer orden y de orden superior. El
  dominio del núcleo es **una biblioteca popular**: libros, socios y préstamos, tres clases de
  registro que se cruzan. Las consultas crecen en cuatro escalones: con recursión, con `filtrar`,
  `map` y plegados, armadas por funciones que devuelven funciones, y como una pequeña álgebra
  relacional (seleccionar, proyectar, unir, reunir). Al final, la pregunta que pide la 6.3: los
  pedidos de préstamo que siguen llegando, como una lista infinita.
- **Lo que prometió el capítulo 5.** La 5.9 y la portada del capítulo 5 presentan este proyecto
  así: registros de un dominio (un torneo, una biblioteca, una planilla de notas) con el formato del
  ejercicio 4 de FRSF; consultas de primer orden y de orden superior; consultas armadas por
  funciones que devuelven funciones; seleccionar, proyectar y unir; y una pregunta final sobre una
  lista infinita, que espera a la 6.3. El plan lo cumple tal cual: la biblioteca es el dominio del
  núcleo, y la planilla y el torneo son prácticas (8-2-02, 8-5-02).
- **Supone.** Las secciones 3.9 (tablas), 4.1 (registros: constructor, selectores, «cambiar un
  campo es construir otro registro») y 5.3 a 5.6 (secciones y fábricas, `filtrar`, `alguno?`,
  `todos?`, `componer`, los plegados, `sort` con un comparador), con lo que esas secciones suponen
  (capítulos 1 a 3, 5.1 y 5.2). La etapa 8.6, la última del núcleo, supone además 6.2 y 6.3
  (`delay`, `force`, `cabeza`, `cola`, `primeros`, `filtrar-flujo`) y la biblioteca del curso
  (`aleatorio`). La etapa optativa 8.8 supone 4.3 (4-3-12, el árbol rojinegro puro) y 5-1-29.
  Nada de 5.7 a 5.9.
- **Etapas.** 8.1 los registros y la base; 8.2 consultas con orden superior; 8.3 consultas que
  devuelven consultas; 8.4 un álgebra relacional; 8.5 resúmenes y agrupamientos; 8.6 la pregunta
  sobre una lista infinita; 8.7 (optativa) preguntas en castellano; 8.8 (optativa) índices por
  clave. Cada etapa usa las anteriores, y su archivo las trae hechas (ver «Etapas encadenadas»).
- **Datos.** Tres bases propias de una biblioteca (libros, socios y préstamos inventados, títulos
  y autores ficticios, sin tildes en los símbolos): `biblioteca-del-barrio` (8 libros, 4 socios, 10
  préstamos, la del texto), `biblioteca-escolar` (15 libros, 7 socios, 25 préstamos, con préstamos
  abiertos, libros nunca prestados y un socio sin préstamos, la de los ★) y `biblioteca-popular`
  (12 libros, 5 socios, 18 préstamos, con un empate en cada ranking y un libro de autor repetido),
  que solo aparece en las pruebas ocultas. Los días son números de día del año, sin fechas: el
  cálculo de fechas no es tema del proyecto.
- **Representación.** Cada registro es una lista con su barrera de 4.1: `(crea-libro codigo titulo
  autor anio genero)`, `(crea-socio numero nombre barrio)` y `(crea-prestamo codigo numero salida
  devolucion)`, con `devolucion` igual a `#f` mientras el libro no volvió; selectores `libro-…`,
  `socio-…`, `prestamo-…`. La base es un registro de tres listas, `(crea-base libros socios
  prestamos)`. Los títulos y los nombres son cadenas; los autores y los géneros, símbolos. Desde
  8.4 la misma información se ve como **tablas con esquema** (`(esquema fila …)`, una fila por
  registro), la representación de HtDP, y una función pasa de una a otra.
- **Etapas encadenadas.** Cada bloque es autocontenido, así que el `propuesto` de la etapa k trae,
  marcadas con un comentario «de la etapa j, dada», las funciones de las etapas anteriores que usa,
  en su versión de referencia: quien no terminó una etapa sigue igual, y quien prefiere la suya la
  pega encima. Las bases van en el `propuesto` (las dos visibles) y en `;;; pruebas` (las tres).
- **Cómo verifica.** Pruebas fijas sobre `biblioteca-del-barrio` y `biblioteca-escolar`, y las
  mismas preguntas sobre `biblioteca-popular`, definida solo en `;;; pruebas`. Las fábricas de
  consultas (8.3) se comprueban con `F18`. Donde el orden del resultado no es parte del enunciado
  (las filas de una reunión, los grupos), las pruebas comparan como conjuntos (`PP`); donde lo es
  (un ranking), el enunciado fija el desempate. Una base vacía y un socio sin préstamos en cada
  etapa.
- **Recuadro «La misma idea en Haskell / ML»** (uno, en 8.4): las listas por comprensión como
  consultas, `[titulo l | l <- libros, autor l == autorBuscado]`, con un registro `data Libro =
  Libro { titulo :: String, … }`; la reunión como una comprensión con dos generadores y una
  condición, que es la forma del `SELECT … FROM … WHERE` de SQL.

### Presupuesto

El proyecto se elige en la semana 5 y sigue en la 6 (decisión «Semana 6» de `plan/parte-1.md`).
**Propuesta:** el núcleo (8.1 a 8.6) lleva unas **7 h 50**, que ocupan el lugar de la práctica
sugerida de esas dos semanas (4 h cada una), así que la semana de quien hace el proyecto sigue en
11 h ± 1; cada etapa optativa suma alrededor de 1 h. La práctica de este capítulo (los otros
dominios) queda fuera del presupuesto.

| Sección | Lectura | ★ | Práctica sugerida | Total |
|---|---|---|---|---|
| 8.1 Los registros y la base | 20 min | 45 min (1) | — | 1 h 05 |
| 8.2 Consultas con orden superior | 20 min | 50 min (1) | — | 1 h 10 |
| 8.3 Consultas que devuelven consultas | 25 min | 50 min (1) | — | 1 h 15 |
| 8.4 Un álgebra relacional | 25 min | 1 h 30 (2) | — | 1 h 55 |
| 8.5 Resúmenes y agrupamientos | 20 min | 45 min (1) | — | 1 h 05 |
| 8.6 La pregunta sobre una lista infinita | 25 min | 55 min (1) | — | 1 h 20 |
| **Núcleo** | **2 h 15** | **5 h 35 (7)** | **—** | **7 h 50** |
| 8.7 Preguntas en castellano (optativa) | 25 min | — | 40 min (8-7-01) | 1 h 05 |
| 8.8 Índices por clave (optativa) | 20 min | — | 35 min (8-8-01) | 55 min |

Semana 5: 8.1 a 8.3 (unas 3 h 30). Semana 6: 8.4 a 8.6 (unas 4 h 20; 8.6 después de leer la 6.3).
La portada lo dice así.

### 8.1 Los registros y la base (1 h 05)

- **Supone.** 3.2 (buscar un registro por su clave, 3-2-buscar-un-registro), 3.9, 4.1.
- **Contenido.** Tres clases de registro con su barrera, y la «regla de oro» de la cátedra: un
  selector por campo, y nunca `car` ni `cadr` fuera de la barrera. La base como registro de tres
  listas. Las primeras consultas con recursión, en el formato del Ej. 4: cada consulta es una
  función de la base (o de una de sus listas) con su firma y su propósito. Un préstamo abierto
  tiene `#f` en la devolución. Registrar o cerrar un préstamo devuelve una base nueva (4.1).
- **Ejemplos `texto`.** `8-1-biblioteca` (las barreras, `biblioteca-del-barrio`, `libro-de-codigo`
  con recursión y `#f` si no está, los préstamos de un socio; Mermaid de las tres clases de registro
  y cómo se cruzan por el código y el número).
- **★.** 8-1-01 (consultas de primer orden: `socio-de-numero`, `prestamos-abiertos`,
  `libros-de-autor`, `prestado?`, `el-mas-antiguo`, todas con recursión, sin orden superior).
- **Verificar.** Cada consulta sobre las tres bases, con un código o un número que no está (`#f` o
  `'()`, como diga el enunciado), una base sin préstamos, un socio sin préstamos y un empate en el
  más antiguo (el primero en la lista, fijado en el enunciado).
- **Enfoque.** Diseño en cuatro pasos sobre la lista de registros (el molde «máximo» y el molde
  «filtrar» de la cátedra, 2.4 de `cursos-anteriores.md`). Las mismas consultas vuelven en 8.2 con
  orden superior: la comparación es el corazón de esa sección.
- **Diagramas.** Mermaid `erDiagram` (o un `flowchart` si el `erDiagram` no se lee bien en el sitio)
  con libros, socios y préstamos.

### 8.2 Consultas con orden superior (1 h 10)

- **Supone.** 8.1, 5.4 (`filtrar`, `alguno?`, `todos?`), 5.6 (plegados; 5-6-registros).
- **Contenido.** Las consultas de 8.1 rehechas con `filtrar`, `map` y plegados: elegir filas es
  `filtrar`, elegir columnas es `map` de un selector, resumir es un plegado. Una consulta que recibe
  el selector como argumento (los títulos, los autores o los años de los libros que cumplen algo).
  Promedio y máximo con plegados; el máximo «según» un criterio.
- **Ejemplos `texto`.** `8-2-consultas` (los libros de un año, de un autor y de un género con
  `filtrar`; los títulos de los que cumplen un predicado con `filtrar` y `map`; la misma consulta
  escrita con recursión al lado, comparando cuánto se lee cada una; véase 5-6-registros).
- **★.** 8-2-01 (`atributo-de-los-que-cumplen`, `cantidad-que-cumplen`, `promedio-de-anios`,
  `el-mayor-segun` y `socios-con-prestamos-abiertos`, sin recursión explícita).
- **Verificar.** Las mismas bases; la versión con orden superior da lo mismo que la de recursión de
  8.1 (dada en las pruebas, `PP`); `promedio-de-anios` de una lista vacía da `#f` (como
  HtDP2e-ej-143, enunciado).
- **Enfoque.** La tabla de equivalencias recursión ↔ orden superior de la cátedra (Formato 9 de
  `cursos-anteriores.md`, sin la restricción de forma, que Verificar no mira: lo dice la solución).
- **Diagramas.** Ninguno: una tabla de tres columnas (consulta, con recursión, con orden superior).

### 8.3 Consultas que devuelven consultas (1 h 15)

- **Supone.** 8.2, 5.3 (fábricas, secciones), 5.5 (`componer`).
- **Contenido.** Criterios como valores: fábricas de predicados (`con-autor`, `del-genero`,
  `publicado-antes-de`, sin `?` en el nombre, como `mayor-que` de 5.3) y combinadores de criterios
  (`y-tambien`, `o-bien`, `todos-los-criterios` de una lista). Una consulta como función: `seleccion`
  recibe un criterio y devuelve la función que filtra una lista; `proyeccion` recibe un selector y
  devuelve la función que lo aplica a cada registro; `componer` las encadena. Es el Ej. 3 de los
  parciales (`filtraPlanilla`, `los-que-cumplen`) aplicado al dominio del Ej. 4.
- **Ejemplos `texto`.** `8-3-fabricas-de-consultas` (las fábricas, una consulta armada como
  composición, y la misma consulta pedida de tres maneras; Mermaid de la tubería
  seleccionar → proyectar → resumir).
- **★.** 8-3-01 (`seleccion`, `proyeccion`, `y-tambien`, `todos-los-criterios`, `consulta`, que
  recibe un criterio, un selector y un resumen y devuelve la función de la base al resultado).
- **Verificar.** `F18` en cada fábrica: el resultado es un procedimiento, y aplicado a las tres
  bases da lo mismo que la consulta escrita a mano de 8.2 (`PP`); `todos-los-criterios` de la lista
  vacía acepta todo (enunciado).
- **Enfoque.** Del primer orden al orden superior en tres pasos, como 5.2: dos consultas parecidas,
  la parte que cambia, la función que la recibe.
- **Diagramas.** El Mermaid de la tubería.

### 8.4 Un álgebra relacional (1 h 55)

- **Supone.** 8.3, 3.8 (conjuntos: unión sin repetidos), 5.4–5.6.
- **Contenido.** La misma biblioteca vista como **tablas con esquema**: una tabla es su esquema (la
  lista de los nombres de columna) y sus filas (listas de valores en ese orden); una función pasa la
  lista de registros a la tabla. Una función definida por extensión es una relación (el modelo de
  *Drawing Programs*). Cuatro operaciones que devuelven tablas: seleccionar (las filas que cumplen
  un criterio sobre columnas nombradas), proyectar (algunas columnas), unir (dos tablas del mismo
  esquema, sin filas repetidas) y reunir (las filas de dos tablas que coinciden en una columna, una
  fila por par). Con ellas, «qué títulos tiene cada socio» es una reunión de préstamos con libros y
  con socios, y una proyección.
- **Ejemplos `texto`.** `8-4-tablas-con-esquema` (la tabla de libros con su esquema;
  `posicion-de-columna` y `valor-en-columna`; el paso de registros a tabla; la relación como función
  por extensión y la vuelta; los resultados mostrados como tablas Markdown en la página).
- **★.** 8-4-01 (`seleccion-de-filas`, `proyeccion-de-columnas` y `union-de-tablas`) y 8-4-02
  (`reunion` por una columna común, y la consulta «títulos por socio» armada con las cuatro
  operaciones).
- **Verificar.** Esquemas que no coinciden en la unión (el símbolo `esquemas-distintos`, errores
  como valor), una proyección a columnas que no existen (`columna-inexistente`), una reunión sin
  coincidencias (tabla con esquema y sin filas). Las filas se comparan como conjuntos (`PP`); el
  esquema, en orden.
- **Enfoque.** Dos representaciones de la misma información (registros y tablas): la barrera de 8.1
  esconde una, el esquema hace explícita la otra. Lleva el recuadro Haskell/ML del capítulo.
- **Diagramas.** Tablas antes y después de cada operación, como tablas Markdown en el texto.

### 8.5 Resúmenes y agrupamientos (1 h 05)

- **Supone.** 8.4, 3.9 (tablas de frecuencias: `sobrescrita`), 5.3 (`sort` con un comparador), 5.6.
- **Contenido.** Agrupar es plegar la lista en una tabla de 3.9 cuya clave sale de una función
  (el socio de un préstamo, el género de un libro); contar, sumar y promediar por grupo; el ranking
  con `sort` y un desempate fijado. El informe del mes del Ej. 4: los préstamos de un período, el
  socio con más préstamos, los libros nunca prestados, los préstamos vencidos (abiertos hace más de
  un plazo).
- **Ejemplos `texto`.** `8-5-agrupar` (`agrupados-por` con un plegado, la cantidad de préstamos por
  género, el ranking de géneros).
- **★.** 8-5-01 (`conteo-por`, `ranking-de-socios`, `libros-nunca-prestados`, `vencidos` y
  `informe-del-mes`, una lista con los cuatro resultados).
- **Verificar.** El orden de los grupos no es parte del enunciado (`PP`, como conjuntos); el ranking
  sí, con el desempate por número de socio; un período sin préstamos; un plazo que deja todos
  vencidos y uno que no deja ninguno.
- **Enfoque.** El molde «acumular en una tabla» de 3.9 con un plegado (5.6).
- **Diagramas.** Ninguno.

### 8.6 La pregunta sobre una lista infinita (1 h 20)

- **Supone.** 8.5, 6.2 y 6.3 (flujos: `cabeza`, `cola`, `primeros`, `filtrar-flujo`, `mapa-flujo`),
  y `aleatorio` de la biblioteca del curso (3.7).
- **Contenido.** Los pedidos de préstamo no se terminan: un flujo de pedidos, uno por día, generado
  con `aleatorio` y una semilla, sin efectos (cada elemento lleva la semilla siguiente). Las
  consultas que terminan sobre un flujo (los primeros n que cumplen, el primer día en que pasa algo)
  y las que no (contar todos, el máximo, «¿hay alguno?» cuando no lo hay). Es la pregunta final de
  los parciales de FRBA («¿qué pasa si la lista es infinita?»), respondida en Scheme con `delay`.
- **Ejemplos `texto`.** `8-6-pedidos-sin-fin` (`pedidos-desde semilla`, `(primeros 5 …)`, el primer
  pedido de un socio dado, y una consulta que no termina, en un bloque que se corta con Detener, como
  en 1.8).
- **★.** 8-6-01 (`pedidos-que-cumplen` con `filtrar-flujo`, `primer-dia-en-que`, `primeros-pedidos
  -de`, y una tabla `clasificar` «termina» / «no termina» para consultas sobre el flujo).
- **Verificar.** Con semillas fijas, los resultados son deterministas: pruebas fijas de
  `(primeros n …)` y del primer día; filas `predecir` con `promesa` (la cola de un flujo) y
  `no-termina` (5 s, a lo sumo dos filas).
- **Enfoque.** Separar el generador infinito de la consulta (6.3): la consulta de 8.3 se aplica al
  flujo cambiando `filtrar` por `filtrar-flujo`.
- **Diagramas.** Ninguno.

### 8.7 Preguntas en castellano (optativa, 1 h 05)

- **Supone.** 8.2, 3.3 (listas de palabras), 5.1 (funciones como datos).
- **Contenido.** Un sistema de consultas que entiende preguntas escritas como listas de símbolos,
  `(quien escribio ...)`: una lista de pares patrón–acción; un patrón tiene comodines (`...` al
  final cubre el resto, `_` cubre una palabra); la coincidencia devuelve lo que cubrió cada comodín, y
  la acción, una función de esas sustituciones, consulta la base. Sin bucle lector: una sesión es
  una función de la lista de preguntas a la lista de respuestas, y «no entiendo» es un símbolo.
- **Ejemplos `texto`.** `8-7-patrones` (`coincide?` con el comodín final, `sustituciones`, dos
  pares patrón–acción sobre `biblioteca-del-barrio`, `respuesta` y `sesion`).
- **★.** Ninguno (etapa optativa).
- **Verificar** (en 8-7-01 a 8-7-04). Preguntas que coinciden con un patrón, con dos, con ninguno
  (`no-entiendo`), y con un patrón que no encuentra nada (`no-se`); una sesión entera.
- **Enfoque.** El de *Concrete Abstractions*, cap. 7: los patrones son datos, las acciones son
  funciones.
- **Diagramas.** Ninguno.

### 8.8 Índices por clave (optativa, 55 min)

- **Supone.** 8.1, 4.3 (4-3-12, el árbol rojinegro puro) y 5-1-29 (la inserción con comparador y
  extractor de clave).
- **Contenido.** Un índice es un diccionario sobre un árbol de búsqueda balanceado: un extractor de
  clave y un comparador de tres vías (`<`, `=`, `>`). Dos índices sobre los mismos libros, por título
  y por autor; recuperar todos los registros de una clave (con claves repetidas) acumulando en un
  parámetro «sobre» en lugar de concatenar. Insertar devuelve el índice nuevo; cargar la base es un
  plegado.
- **Ejemplos `texto`.** `8-8-indices` (el comparador de cadenas con `string<?` y `string=?`, el
  índice por título, una búsqueda que recorre solo un camino).
- **★.** Ninguno (etapa optativa).
- **Verificar** (en 8-8-01 y 8-8-02). Lo que da el índice coincide con `filtrar` sobre la lista
  (`PP`); `F13`: cuántas comparaciones hace cada búsqueda.
- **Enfoque.** Un índice cambia el costo, no la respuesta.
- **Diagramas.** DOT del índice por autor (árbol rojinegro con colores).

## 8.1 Los registros y la base

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-1-biblioteca | texto | Libros, socios y préstamos | CA-ej-movie-database | ejemplos/capitulo-08/8-1-biblioteca.scm | 1 | Basado en la base de películas de *Concrete Abstractions* (registro como lista con constructor y selectores, nombres como datos, la base como lista de registros), con otro dominio y datos propios: las tres barreras (`crea-libro`, `crea-socio`, `crea-prestamo` y sus selectores), `crea-base` y `biblioteca-del-barrio`; `libro-de-codigo` con recursión (`#f` si no está; véase 3-2-buscar-un-registro y `FRSF-tp3-2C2025-C-3`, catalogados allí); los préstamos de un socio. La regla de oro de la cátedra: un selector por campo. Mermaid de las tres clases de registro. Escrito (17/12/2026): registros sin etiqueta (`(codigo titulo autor anio genero)`, `(numero nombre barrio)`, `(codigo numero salida devolucion)`), `crea-base` con `base-libros`, `base-socios` y `base-prestamos`; `biblioteca-del-barrio` escrita con los constructores; `libro-de-codigo` (buscar, con traza), `prestamos-de-socio` (filtrar), `titulos-de-prestamos` (transformar) y `titulos-prestados-a`, que cruza dos listas y recibe la base; Mermaid `erDiagram` con PK y FK en la página. |
| 8-1-01 | ★ | Consultas de primer orden | FRSF-tp3-2C2025-C-1..9, FRSF-parcial-1C2026-biblioteca | ejercicios/capitulo-08/8-1-01-consultas-de-primer-orden.scm | 1 | F1. El formato del Ej. 4 de FRSF con la biblioteca: `socio-de-numero` (`#f` si no está), `prestamos-abiertos` (devolución `#f`), `libros-de-autor`, `prestado?` (un código con un préstamo abierto) y `el-mas-antiguo` (el libro de menor año; empate: el primero de la lista), todas con recursión y sin orden superior. Del TP3 de 2025 (base de animales), contar, filtrar por una clasificación y el más viejo, pasados a la biblioteca (C-9 ya está en 5-4-05: véase). Del parcial de la biblioteca de 2026, el dominio. Pruebas sobre las tres bases, con claves que no están, una base sin préstamos y un socio sin préstamos. Escrito (17/12/2026): las cinco consultas reciben la clave primero y la lista que recorren (`(socio-de-numero numero socios)`, `(prestado? codigo prestamos)`, …), con la auxiliar `prestamo-abierto?`; `el-mas-antiguo` de la lista vacía es `#f`. Bases: `biblioteca-del-barrio`, `biblioteca-escolar` (visibles) y `biblioteca-popular` (solo en las pruebas); 2 alternativas (con-acumulador, con-and-y-or). |
| 8-1-02 | práctica | Predecir sobre la base | — | ejercicios/capitulo-08/8-1-02-predecir-sobre-la-base.scm | 1 | Propio. `;;; contexto` con `biblioteca-del-barrio`, sus barreras y las consultas de 8-1-01; `;;; predecir` de unas 10 filas: selectores sobre registros anidados en la base, una consulta por un código inexistente (`#f`), un selector aplicado al registro equivocado (da otro dato, no `error`: la trampa de la regla de oro) y `(car (base-libros b))`. Escrito (17/12/2026): 15 filas; las dos trampas son `(socio-nombre (car libros))` y `(base-libros socios)`. |
| 8-1-03 | práctica | Un almacén: lo que falta y lo que llega | MIC-ej-secuencias-de-registros, MIC-9.3.vi, FRSF-recup-2C2024-almacenes | ejercicios/capitulo-08/8-1-03-almacen.scm | 2 | F1, versión pura, otro dominio con datos propios. Registros de existencias (artículo, cantidad, punto de pedido): los artículos por debajo del punto de pedido (MIC-ej-secuencias-de-registros, que también busca un dato de una persona y cambia un teléfono: aquí, `existencia-de` y `con-cantidad`), y la existencia después de una lista de entradas en cualquier orden, con artículos repetidos y faltantes (MIC-9.3.vi): devuelve la lista nueva. El dominio de almacenes del recuperatorio de FRSF de 2024. Con recursión (8.1); la solución muestra la versión con plegado. Escrito (17/12/2026): `a-reponer` (menor estricto), `existencia-de`, `con-cantidad` y `con-entradas` (la entrada de un artículo que no está se descarta); despensa visible, taller y kiosco en las pruebas; 2 alternativas (con-plegado, por-articulo). |
| 8-1-04 | práctica | Prestar y devolver | — | ejercicios/capitulo-08/8-1-04-prestar-y-devolver.scm | 2 | F1, propio. `con-prestamo` y `con-devolucion` devuelven una base nueva (4-1-registro-nuevo) sin tocar la vieja; `con-devolucion` de un préstamo que no está abierto devuelve el símbolo `no-estaba-prestado` (errores como valor, 4-1-numero-o-error). Las pruebas miran la base nueva con las consultas de 8-1-01 y que la vieja no cambió. Escrito (17/12/2026): `prestamo-devuelto`, `con-prestamo` (al final; agrega el símbolo `ya-estaba-prestado`, simétrico de `no-estaba-prestado`) y `con-devolucion`; 1 alternativa (comparando-las-listas). |

## 8.2 Consultas con orden superior

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-2-consultas | texto | Elegir filas, elegir columnas, resumir | CA-7.22, CA-7.23 | ejemplos/capitulo-08/8-2-consultas.scm | 1 | Las búsquedas de *Concrete Abstractions* con `filter` (los libros de un año, de un autor, los que tienen una palabra en el título, con `member`: CA-7.22) y los títulos de los que cumplen un predicado con `filtrar` y `map` (CA-7.23), sobre `biblioteca-del-barrio`. Cada consulta de 8.1 escrita al lado con orden superior, en una tabla de tres columnas. Véase 5-6-registros. Escrito (17/12/2026): `libros-del-anio`, `libros-de-autor`, `libros-del-genero`, `libros-de-autores` (CA-7.22 d con `memq`: los títulos son cadenas y los libros no tienen un campo lista), `titulos-que-cumplen` (CA-7.23), y las consultas de 8.1 con orden superior (`prestamos-abiertos`, `prestamos-de-socio`, `libro-de-codigo` con `filtrar` y el primero, `prestado?` con `alguno?`, `titulos-prestados-a` con `map`); resúmenes con `dias-afuera`, `plegar-derecha`, `length` y `plegar-izquierda` con `max`. La tabla de tres columnas va en la página, con las dos versiones de `prestamos-de-socio` lado a lado; también la promesa de 4-1-26 (sus cuatro consultas con orden superior, en un bloque sin ejecutar). |
| 8-2-01 | ★ | Consultas sin recursión | CA-7.24 | ejercicios/capitulo-08/8-2-01-consultas-sin-recursion.scm | 2 | F1 y `PP`. `atributo-de-los-que-cumplen` recibe un predicado y un selector (CA-7.24: el selector como parámetro), `cantidad-que-cumplen`, `promedio-de-anios` (`#f` con la lista vacía), `el-mayor-segun` (un plegado con un criterio numérico; empate: el primero) y `socios-con-prestamos-abiertos` (sin repetidos), sin recursión explícita. Las pruebas comparan con las versiones recursivas de 8-1-01, dadas en `;;; pruebas`, sobre las tres bases. La restricción de forma no se comprueba («Lo que Verificar no ve»). Escrito (17/12/2026): `(atributo-de-los-que-cumplen criterio selector registros)` (el orden de la tubería, como CA-7.24), `(cantidad-que-cumplen criterio registros)`, `(promedio-de-anios libros)` (exacto), `(el-mayor-segun criterio registros)` (`#f` con la vacía) y `(socios-con-prestamos-abiertos b)` (registros de socio, en el orden de la lista de socios); da `prestamo-abierto?`; 44 pruebas, las de `PP` con las consultas recursivas de 8-1-01 en `;;; pruebas` (prefijo `prueba-`); 3 alternativas (en-una-pasada, con-plegar-derecha, numeros-primero). |
| 8-2-02 | práctica | Una planilla de notas | FRSF-parcial-2C2022-ej4 | ejercicios/capitulo-08/8-2-02-planilla-de-notas.scm | 2 | F1, datos propios. El dominio del parcial de FRSF de 2022 (una planilla de alumnos con las notas de cada ejercicio de un examen): la nota de cada alumno, los aprobados, el promedio por ejercicio y el ejercicio más difícil, con `filtrar`, `map` y plegados. La nota máxima de un examen (ej4a) ya está en 3-4-11: véase. Escrito (17/12/2026): resultado `(alumno nota …)` sin los ceros, con el alumno como símbolo; `nota-maxima` dada (3-4-11 con un plegado); `nota-total`, `planilla` (filas `(alumno total condicion)`, aprobado con al menos el 60 %), `aprobados`, `promedio-del-ejercicio` (cuenta 0 a quien no tiene la nota; `#f` sin resultados) y `ejercicio-mas-dificil` (menor promedio relativo al máximo; empate, el primero); 2 alternativas (desde-la-planilla, con-assq). El `'error` del ítem b y `filtraPlanilla` (ítem d, de 8.3) no entran. |
| 8-2-03 | práctica | Viajes en avión | FRBA08-G5-2 | ejercicios/capitulo-08/8-2-03-viajes-en-avion.scm | 3 | F1, datos propios. Un itinerario como lista de vuelos (origen, destino, hora de salida y de llegada en minutos): las horas voladas con recursión y con un plegado; los tramos que se hicieron por tierra entre vuelos consecutivos (el destino de uno no es el origen del siguiente; los pares consecutivos de 7-2-recorridos, escritos aquí de nuevo); ¿pasó por una ciudad?; de una lista de pasajeros, los que cumplen una condición y los que cumplen todas las de una lista (`todos?`). La fila del banco admite modelarlo como grafo (4.7): aquí va como registros. Escrito (17/12/2026): vuelo `(origen destino salida llegada)` en minutos desde el comienzo del viaje, pasajero `(nombre itinerario)`; `minutos-volados` (recursión) y `minutos-volados-con-plegado`, `pares-consecutivos`, `tramos-por-tierra`, `paso-por?`, `nombres-que-cumplen` y `nombres-que-cumplen-todos` (con `todos?`; la lista vacía acepta a todos); 2 alternativas (sin-pares, un-solo-criterio). |

## 8.3 Consultas que devuelven consultas

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-3-fabricas-de-consultas | texto | Criterios y consultas como valores | — | ejemplos/capitulo-08/8-3-fabricas-de-consultas.scm | 2 | Propio. Las fábricas de criterios `con-autor`, `del-genero` y `publicado-antes-de` (sin `?`, como `mayor-que` de 5.3); `y-tambien` y `o-bien`; `seleccion` y `proyeccion` como fábricas; una consulta armada con `componer` (5.5) y la misma pedida de tres maneras. Es el Ej. 3 de los parciales (`filtraPlanilla`, `los-que-cumplen`: véase 5.3) aplicado al dominio del Ej. 4. Mermaid de la tubería. Escrito (18/12/2026): `del-genero`, `con-autor`, `publicado-antes-de` (estricto) y `del-socio` (préstamos), `o-bien`; la misma consulta (los títulos de ibarra o de molina) con una `lambda`, con las fábricas y como tubería con `seccion-izquierda` (5.3) y `componer` (5.5), que crece con `base-libros` y `length`. No define `seleccion`, `proyeccion`, `y-tambien`, `todos-los-criterios` ni `consulta`, que son el ★. Mermaid `flowchart LR` de la tubería en la página, con la tabla 8.1/8.2/8.3 y `filtraPlanilla` (ítem d de `FRSF-parcial-2C2022-ej4`, véase 8-2-02) como `alumnos-con-condicion`, en un bloque sin ejecutar. |
| 8-3-01 | ★ | Fábricas de consultas | — | ejercicios/capitulo-08/8-3-01-fabricas-de-consultas.scm | 2 | F18 y `PP`, propio, con el formato del Ej. 3 de los parciales de FRSF. `seleccion` (un criterio → la función que filtra una lista), `proyeccion` (un selector → la función que lo aplica a cada registro), `y-tambien`, `todos-los-criterios` (una lista de criterios → un criterio; la lista vacía acepta todo) y `consulta` (criterio, selector y resumen → la función de la base al resultado). Verificar comprueba que cada resultado sea un procedimiento y lo aplica a las tres bases, comparando con las consultas de 8-2-01. Escrito (18/12/2026): `(seleccion criterio)`, `(proyeccion selector)`, `(y-tambien c1 c2)`, `(todos-los-criterios criterios)` y `(consulta registros-de criterio selector resumen)`, con `registros-de` = `base-libros`, `base-socios` o `base-prestamos` (una cuarta función, para que la consulta reciba la base); da las fábricas del ejemplo, `filtrar`, `todos?`, `plegar-derecha`, `componer` y `prestamo-abierto?`; 45 pruebas (6 de F18), las de `PP` con las consultas de 8-2-01 en `;;; pruebas` (prefijo `prueba-`); 3 alternativas (sin-componer, con-plegado, con-recursion). |
| 8-3-02 | práctica | Artículos y criterios | FRBA08-G5-3 | ejercicios/capitulo-08/8-3-02-articulos-y-criterios.scm | 2 | F1 y F18, datos propios. Artículos de un diario (título, sección, texto como lista de palabras): los que cumplen un criterio y los que cumplen todos los de una lista (con `todos-los-criterios` de 8-3-01, dada); el texto sin una palabra; el texto truncado a n palabras; ¿es plagio? (al menos N palabras en común con otro, sin contar repetidas; conjuntos de 3.8). Las palabras son símbolos, no cadenas: así no hace falta recorrer caracteres. Escrito (18/12/2026): artículo `(titulo seccion texto)`; `de-la-seccion`, `con-la-palabra`, `con-mas-palabras-que`, `titulos-que-cumplen`, `titulos-que-cumplen-todos` (con `todos-los-criterios`, dada), `articulo-sin-palabra`, `articulo-truncado` y `plagio?` (palabras distintas, con `interseccion` y `sin-repetidos`, dadas); `diario-del-lunes` visible y `diario-del-martes` oculto, con un texto vacío; 51 pruebas; 1 alternativa (con-lo-dado). |
| 8-3-03 | práctica | Palos de minigolf | FRBA-P2020 Minigolfito | ejercicios/capitulo-08/8-3-03-palos-de-minigolf.scm | 3 | F18, reescrito con datos propios (el parcial de FRBA de 2020, en Haskell). Un jugador y un tiro como registros; un palo es una función de la habilidad del jugador al tiro, y los hierros son una familia de palos que da una fábrica (`hierro n`); un obstáculo decide si un tiro lo supera y, si lo supera, devuelve el tiro que sigue (o el símbolo `detenido`). Los palos útiles para un obstáculo; cuántos obstáculos consecutivos supera un tiro (`tomados-mientras`, escrito aquí); el palo que supera más. Escrito (18/12/2026): jugador `(nombre fuerza precision)` y tiro `(velocidad precision altura)`; dados `putter`, `madera`, `tunel-con-rampa`, `el-mayor-segun`; pide `hierro`, `palos`, `laguna`, `hoyo` (deja el tiro `(0 0 0)`), `palos-utiles` y `palo-mas-util` (con la bolsa como argumento), `tomados-mientras` y `obstaculos-superados` (recursiva: cada obstáculo recibe el tiro del anterior); las apuestas del parcial no entran; 104 pruebas; 2 alternativas (con-tomados-mientras, mas-util-recursivo). |
| 8-3-04 | práctica | Predecir consultas armadas | — | ejercicios/capitulo-08/8-3-04-predecir-consultas.scm | 1 | Propio. `;;; contexto` con las fábricas de 8-3-01; `;;; predecir` de unas 10 filas con `procedimiento` como respuesta (una fábrica sin aplicar), consultas compuestas y una composición en el orden equivocado (`error`: proyectar antes de seleccionar deja de tener registros). Escrito (18/12/2026): contexto con la solución de 8-3-01 y `o-bien`; 15 filas `predecir` (3 `procedimiento`, 2 `error`: el orden equivocado y la consulta aplicada a la lista en lugar de la base) y 3 `escribir`. |

## 8.4 Un álgebra relacional

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-4-tablas-con-esquema | texto | Tablas con esquema | HtDP2e-ej-403, DP-ej-funciones-como-relaciones | ejemplos/capitulo-08/8-4-tablas-con-esquema.scm | 2 | De HtDP2e-ej-403 (una base con esquema: etiquetas de columna y un predicado por columna), con listas en lugar de estructuras: una tabla es `(esquema fila …)`; `posicion-de-columna`, `valor-en-columna` y `tabla-de-libros`, que pasa los registros de 8.1 a una tabla; `filas-validas?` con el predicado de cada columna. De DP-ej-funciones-como-relaciones: una función definida por extensión (una tabla de 3.9) es una relación de dos columnas, y la tabla de equivalencias entre las dos vistas, con un ejemplo de compras propio. Los resultados se muestran como tablas Markdown en la página. Lleva el recuadro Haskell/ML del capítulo. Escrito (18/12/2026): tabla `(esquema fila …)` con la barrera `crea-tabla`, `tabla-esquema`, `tabla-filas` (la forma de 5-6-35); `esquema-de-libros`, `esquema-de-socios`, `esquema-de-prestamos`; `tabla-de-libros`, `tabla-de-socios`, `tabla-de-prestamos` (filas armadas con los selectores); `posicion-de-columna` (desde 0, `#f` si no está; traza en la página), `valor-en-columna` (`list-ref`), la fábrica `columna-igual-a` (el criterio recibe esquema y fila); `celdas-validas?` y `filas-validas?` con una lista de predicados aparte (`tipos-de-libros`); `precio-de` (tabla de 3.9), `tabla-de-funcion` y `funcion-de-tabla`; `valor-de` sobre las filas de libros (el código es clave) y de préstamos (no es función del código). En la página: tabla de equivalencias función ↔ relación, las cuatro operaciones con tablas Markdown antes y después, la tabla 8.3/8.4, Mermaid `flowchart BT` del árbol de «qué títulos se llevó cada socio» y el recuadro Haskell/ML (registros, comprensiones, SQL). |
| 8-4-01 | ★ | Seleccionar, proyectar y unir | HtDP2e-ej-408, HtDP2e-ej-405, HtDP2e-ej-410 | ejercicios/capitulo-08/8-4-01-seleccionar-proyectar-unir.scm | 2 | F1 y `PP`. `seleccion-de-filas` (las filas que cumplen un criterio que recibe la fila y el esquema; HtDP2e-ej-408 la combina con la proyección: aquí son dos funciones que se componen), `proyeccion-de-columnas` (por nombres; HtDP2e-ej-405 lo hace con una lista de booleanos, que va como parte A y se compara con la de nombres) y `union-de-tablas` (mismo esquema, sin filas repetidas; HtDP2e-ej-410). Errores como símbolos: `esquemas-distintos`, `columna-inexistente`. Las filas se comparan como conjuntos; el esquema, en orden. Escrito (18/12/2026): `(seleccion-de-filas criterio tabla)` (criterio de `(esquema fila)`), `(proyeccion-de-columnas nombres tabla)` (columnas en el orden de la tabla, una fila por fila, `columna-inexistente`) y `(union-de-tablas t1 t2)` (`esquemas-distintos`; ninguna fila repetida, ni de una misma tabla); da las tablas del ejemplo, `filtrar`, `todos?`, `plegar-derecha`, `pertenece?`; 29 pruebas, la unión comparada como conjunto; la lista de booleanos de HtDP2e-ej-405 va como alternativa (con-marcas; 5-6-35 ya la pidió), no como parte A; 2 alternativas (con-marcas, con-plegado). |
| 8-4-02 | ★ | Reunir dos tablas | HtDP2e-ej-411 | ejercicios/capitulo-08/8-4-02-reunir-dos-tablas.scm | 3 | F1 y `PP`. HtDP2e-ej-411 reúne dos bases traduciendo la última columna de la primera con la segunda; aquí se generaliza a la reunión por una columna común nombrada (una fila por cada par que coincide, sin repetir la columna). Con las cuatro operaciones, `titulos-por-socio`: préstamos ⋈ libros ⋈ socios, proyectado a nombre y título. Pruebas con una reunión sin coincidencias (esquema y ninguna fila), con claves repetidas a los dos lados (todas las combinaciones) y sobre las tres bases. Escrito (18/12/2026): `(reunion nombre t1 t2)` (esquema de t1 y el de t2 sin la columna; `columna-inexistente`), `(prestamos-completos b)` (socios ⋈ préstamos ⋈ libros, esquema `(numero nombre barrio codigo salida devolucion titulo autor anio genero)`), `(titulos-por-socio b)` (`(nombre titulo)`, una fila por préstamo) y `(titulos-leidos-en barrio b)` (`(titulo)`, sin repetidos con la unión con la tabla vacía); da la solución de 8-4-01; 27 pruebas, 19 como conjunto; 2 alternativas (con-recursion, seleccion-primero). |
| 8-4-03 | práctica | Sacar un cálculo de la recursión | HtDP2e-ej-406 | ejercicios/capitulo-08/8-4-03-sacar-un-calculo.scm | 2 | F1 y F13. La proyección de 8-4-01 calcula la posición de cada columna una vez por fila; la versión que la calcula una vez antes de recorrer las filas (con `let`) da lo mismo. `F13`: versiones contadas que devuelven `(tabla . posiciones-calculadas)`, para tablas de 10 y de 100 filas. Escrito (18/12/2026): dadas `columnas-que-quedan`, `posiciones`, `celdas-en`, `proyeccion-fila-por-fila` y `posiciones-contadas` (`(posiciones . cuantas)`); pide `proyeccion-con-posiciones`, `fila-por-fila-contada` y `con-posiciones-contada` (`(tabla . posiciones-calculadas)`); tablas de 10 y 100 filas armadas en las pruebas (20 y 200 contra 2); con una tabla vacía, 0 contra c; 21 pruebas; 1 alternativa (con-plegado). |
| 8-4-04 | práctica | Reordenar las columnas | HtDP2e-ej-409 | ejercicios/capitulo-08/8-4-04-reordenar-columnas.scm | 3 | F1. `reordenada` recibe una tabla y una lista con los nombres de sus columnas en otro orden, y devuelve la tabla con el esquema y cada fila en ese orden; `columna-inexistente` si un nombre no está, y la parte B decide qué hacer si la lista omite columnas (la proyección de 8-4-01: el enunciado lo pide como ambigüedad nombrada). Escrito (18/12/2026): `(reordenada nombres tabla)` (`columna-inexistente` antes que `faltan-columnas`) y, como parte B, `(proyeccion-en-orden nombres tabla)` (deja afuera las no nombradas, en el orden de la lista); la ambigüedad se nombra en la solución; 19 pruebas; 1 alternativa (con-valor-en-columna). |
| 8-4-05 | práctica | Talles y factura | DP-7.1-1, DP-7.1-2, DP-7.1-5 | ejercicios/capitulo-08/8-4-05-talles-y-factura.scm | 2 | F1, datos propios. El problema de los talles de *Drawing Programs* como tablas: un modelo de prendas, medidas y talles (DP-7.1-1 pide dibujarlo: aquí el modelo son las tablas, y el diagrama Mermaid va en la solución), generalizado con otras medidas y el precio (DP-7.1-2), y el talle que corresponde a unas medidas con una reunión; la factura de una compra como lista de líneas `(prenda talle precio)` más el total (DP-7.1-5, que la imprime). Escrito (18/12/2026): tablas `talles` `(medida talle desde hasta)` (pecho, cuello, cintura; s a xl; extremos incluidos), `prendas` `(prenda medida precio)`, medidas `(medida valor)` de lucia y tomas; ocultas `talles-infantiles` (talles numéricos), renata y nico; pide `talle-para` (`sin-talle`), `talles-del-cliente` (con una reunión; filas como conjunto), `factura` (`(prenda talle precio)`, en el orden de la compra; sin las prendas desconocidas o sin talle) y `total-de-factura`; el modelo como Mermaid `erDiagram` en la solución; 29 pruebas; 1 alternativa (sin-reunion). |
| 8-4-06 | práctica | Relaciones y funciones | DP-Q7.1-3, DP-Q7.1-4 | ejercicios/capitulo-08/8-4-06-relaciones-y-funciones.scm | 1 | `;;; clasificar` de unas 8 frases sobre por qué el modelo de un dominio conviene escribirlo como funciones definidas por extensión (DP-Q7.1-3) y en qué se diferencia una base relacional de una funcional (DP-Q7.1-4), con opciones «verdadera» y «falsa»; la explicación, en la solución. Escrito (18/12/2026): 10 frases (6 verdaderas, 4 falsas), cada una explicada en la solución. |

## 8.5 Resúmenes y agrupamientos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-5-agrupar | texto | Agrupar con un plegado | — | ejemplos/capitulo-08/8-5-agrupar.scm | 2 | Propio. `agrupados-por`, que recibe la función que da la clave y pliega la lista en una tabla de 3.9 (`valor-de`, `sobrescrita`); la cantidad de préstamos por género; el ranking de géneros con `sort` y un comparador con desempate. Véase 3-9-frecuencias (la tabla de frecuencias, aquí con la clave como parámetro). Escrito (21/12/2026): `agrupados-por` (plegar-derecha, `valor-de`, `sobrescrita`; tabla `(clave . registros)`, cada grupo en el orden de la lista), la fábrica de claves `del-libro-prestado`, `resumen-por-grupo`; préstamos por género y por autor contados con `length`, días en total y en promedio por socio (`35/3`, exacto), `antes-por-cantidad?` con desempate alfabético y el mismo ranking sin desempate (lo deja `sort`, estable), y el resumen como tabla de 8.4 con `tabla-de-funcion`. En la página: la traza del plegado en una tabla, la tabla de resúmenes por socio, la comparación con `agrupadas-por-album` de 8.2 y un bloque SQL con `GROUP BY`. |
| 8-5-01 | ★ | El informe del mes | — | ejercicios/capitulo-08/8-5-01-informe-del-mes.scm | 2 | F1 y `PP`, propio, con el formato del Ej. 4. `conteo-por` (la clave como parámetro), `ranking-de-socios` (por cantidad de préstamos, desempate por número de socio), `libros-nunca-prestados`, `vencidos` (préstamos abiertos desde hace más de un plazo, dado el día de hoy) e `informe-del-mes`, la lista de los cuatro resultados para un período de días. El orden de los grupos se compara como conjunto; el del ranking, exacto. Escrito (21/12/2026): `(conteo-por clave-de registros)`, `(ranking-de-socios prestamos)` (pares `(numero . cantidad)`), `(libros-nunca-prestados libros prestamos)` (códigos), `(vencidos plazo hoy prestamos)` e `(informe-del-mes desde hasta plazo b)` (conteo por género, ranking y no prestados del período; vencidos de toda la base el día `hasta`); da `agrupados-por`, `resumen-por-grupo`, `libro-de-codigo`, `prestamo-abierto?`; 43 pruebas (conteo como conjunto); 2 alternativas (con-grupos, dos-ordenamientos). |
| 8-5-02 | práctica | La tabla de posiciones | FRSF-recup-2C2022-ej4 | ejercicios/capitulo-08/8-5-02-tabla-de-posiciones.scm | 2 | F1, datos propios. El torneo del recuperatorio de FRSF de 2022: partidos como registros (local, visitante, goles de cada uno); los puntos de un equipo, la tabla de posiciones (puntos, diferencia de goles, nombre, en ese orden de desempate) y el equipo con más partidos sin perder. Escrito (21/12/2026): `crea-partido` (numero dia local goles-local visitante goles-visitante); `torneo-apertura` visible y `torneo-clausura` oculto; pide `puntos-de`, `partidos-ganados` (por día, la parte a del recuperatorio), `tabla-de-posiciones` (`(equipo puntos diferencia)`), `mas-partidos-sin-perder` e `invictos` (la parte d, para equipos); las partes b y c (jugadores) no entran; 29 pruebas; 1 alternativa (equipo-por-equipo). |
| 8-5-03 | práctica | Una carrera por tramos | MK-CH-1..11 | ejercicios/capitulo-08/8-5-03-carrera-por-tramos.scm | 3 | F1 y F18, reescrito con otro dominio y datos propios (una carrera de ciclistas por etapas en lugar de chocobos, para no tomar el texto de la guía, que es CC BY-SA). Corredores con sus atributos; el tiempo de una etapa (largo y dificultad); el tiempo total; el podio (ordenar y tomar 3); el mejor de cada etapa; el que ganó más etapas; los que terminan dentro de un tiempo; ¿carrera pareja? (todos los tiempos consecutivos dentro del 10 %); el corredor ideal con los mejores atributos; `mejor-segun` con un comparador (F18). Escrito (21/12/2026): `crea-ciclista` (nombre potencia peso resistencia), `crea-etapa` (nombre largo desnivel), tiempo entero con `quotient`; pide `mejor-segun` (F18), `tiempo-en-etapa`, `tiempo-total`, `podio`, `ganador-de-etapa`, `mas-etapas-ganadas`, `dentro-del-tiempo`, `estadisticas`, `carrera-pareja?` y `ciclista-ideal`; 41 pruebas; 2 alternativas (con-recursion, tiempos-ordenados). |
| 8-5-04 | práctica | Un parcial integrador | FRBA-P (resto) | ejercicios/capitulo-08/8-5-04-parcial-integrador.scm | 3 | F1, F18. Los parciales integradores de FRBA tienen todos la misma forma (un dominio de registros, consultas de primer orden, de orden superior y una pregunta sobre la evaluación diferida): aquí se reescriben dos con dominios y datos propios (una liga de fútbol de fantasía y una carrera de autos), en Scheme y sin copiar sus enunciados. Su pregunta sobre listas infinitas va en la solución, como enlace a 8.6. Escrito (21/12/2026): primera parte, la liga de fantasía (`puntos-del-jugador`, `equipo-valido?`, `ranking-del-puesto`, `mejor-fecha`); segunda, la carrera de autos (`turbo` y `carga`, F18; `con-trucos`, `puede-correr?`, `llegada`, `mejor-truco`); la pregunta de la lista infinita, en la solución; 56 pruebas; 1 alternativa (fecha-por-fecha). |

## 8.6 La pregunta sobre una lista infinita

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-6-pedidos-sin-fin | texto | Pedidos que no se terminan | — | ejemplos/capitulo-08/8-6-pedidos-sin-fin.scm | 2 | Propio. `pedidos-desde semilla`: un flujo de pedidos de préstamo (un socio y un código elegidos con `aleatorio`, un día por pedido), `(cons pedido (delay …))` con la semilla siguiente; `(primeros 5 …)`; el primer pedido de un socio con `filtrar-flujo`; una consulta que no termina (contar todos los pedidos) en un bloque que se corta con Detener, como en 1.8. Escrito (21/12/2026): un pedido es un préstamo que sale ese día y no volvió, `(crea-prestamo codigo numero dia #f)`, así que sirven `del-socio` (8.3) y `del-libro-prestado` (8.5); `(pedidos-desde dia semilla b)` sortea el socio y después el libro con `elegido-al-azar` de 3.7 (con `list-ref`) y guarda en la promesa el día siguiente y la última semilla; `pedidos` del barrio desde el día 61 con la semilla 2026; `primeros`, `mapa-flujo` (socios y géneros) y `filtrar-flujo` (primer pedido del socio 1 y del libro 101). En la página: la traza de las semillas de los tres primeros días en una tabla, el bloque con Detener (`cantidad-de-pedidos`, con acumulador, autocontenido), la tabla de qué consultas de 8.1–8.5 terminan y «Uno de más» (`primeros` de 6.3 pide la cola del último). |
| 8-6-01 | ★ | Consultas sobre un flujo de pedidos | — | ejercicios/capitulo-08/8-6-01-consultas-sobre-un-flujo.scm | 2 | F1, propio. `pedidos-que-cumplen` (un criterio de 8.3 aplicado con `filtrar-flujo`), `primer-dia-en-que` (el día del primer pedido que cumple), `primeros-pedidos-de` (los n primeros de un socio) y una tabla `clasificar` («termina», «no termina») de consultas sobre el flujo: tomar, buscar el primero, contar, el máximo, ¿hay alguno? de algo que pasa y de algo imposible. Con semillas fijas, las pruebas son exactas; una fila `predecir` con `promesa`. Escrito (21/12/2026): `(pedidos-que-cumplen criterio pedidos)`, `(primer-dia-en-que criterio pedidos)`, `(primeros-pedidos-de n numero pedidos)`, `(pedidos-hasta dia pedidos)` (se detiene en el primer pedido de un día posterior) y `(conteo-hasta dia clave-de pedidos)` (`conteo-por` de 8.5 sobre el principio finito); flujos de prueba de las tres bases con semillas fijas y uno corto con un error en el tercer elemento (no calcular de más); 42 pruebas; 2 alternativas (con-recursion, con-primeros-mientras); `clasificar` de 12 filas y `predecir` de 8 (una `promesa`, dos `no-termina`). |
| 8-6-02 | práctica | Transformaciones sin fin | FRBA-P2019 Thanos | ejercicios/capitulo-08/8-6-02-transformaciones-sin-fin.scm | 3 | F1, reescrito con otro dominio y datos propios (el parcial de FRBA de 2019). Personajes como registros y objetos que los transforman (funciones de personaje a personaje: el cambio se simula devolviendo una copia); aplicar una lista de transformaciones es un plegado; la transformación más poderosa; un cofre con infinitos objetos (un flujo): ¿qué consultas terminan? (`;;; clasificar` y dos filas `predecir`, una `no-termina`). Escrito (21/12/2026): pociones de una alquimista en lugar de gemas; `crea-personaje` (nombre energia fuerza habilidades), `grupo-del-valle` visible y `grupo-de-la-sierra` oculto; pociones dadas (`energizante`, `fortalecedora`, `debilitadora`, `aprendizaje`, `olvido`), `sabe?` y el cofre `cofre-desde`; pide `con-pociones` (plegar-izquierda), `poder` y `aptos` (sin recursión), `pocion-mas-poderosa` (con recursión, empate la primera) y `primera-que-cumple` (búsqueda en el flujo); el «chasquido» no entra; 31 pruebas; 1 alternativa (con-plegado); `clasificar` de 8 filas y `predecir` de 2 (una `no-termina`). |
| 8-6-03 | práctica | Mascotas y juguetes | FRBA-P2025 Perruna | ejercicios/capitulo-08/8-6-03-mascotas-y-juguetes.scm | 3 | F1 y F18, reescrito con datos propios (el parcial de FRBA de 2025). Mascotas con un criterio de juego guardado en el registro (un predicado: datos que contienen funciones, 5.1); corregir un modelo dado con un error (F7: una prueba que lo falla); recibir un juguete (una función de actualización); volverse más exigente (la conjunción de dos predicados, `y-tambien` de 8.3); una rutina como plegado de tareas; los 5 primeros juguetes compatibles de un flujo infinito de juguetes. Escrito (21/12/2026): `crea-juguete` (nombre peso blando), `crea-mascota` (nombre energia juguetes criterio); `mascotas-de-la-plaza` visible y `mascotas-del-refugio` oculta; tareas `paseo`, `siesta`, `regalo`; flujo `fabrica-desde`. Pide corregir `con-juguete` (F7: energía y juguetes al revés), `mas-exigente` (con `y-tambien`), `tras-la-rutina` (plegado) y `primeros-compatibles`; la versión con `primeros` de 6.3 es correcta y pasa las pruebas, y una fila `predecir` muestra que, con justo n compatibles, no termina, mientras la solución sí (decisión del autor, 21/12/2026: no se exige no buscar uno de más); «juego mutuo», «¿rutina exigente?» y «el mejor juguete» del parcial no entran; 29 pruebas; 1 alternativa (con-primeros-justos); `predecir` de 3 filas (una `no-termina`). |

## 8.7 Preguntas en castellano (optativa)

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-7-patrones | texto | Patrones, comodines y acciones | CA-ej-pattern-action, CA-ej-matches-wildcards, CA-ej-movie-query-loop | ejemplos/capitulo-08/8-7-patrones.scm | 2 | El sistema de consultas de *Concrete Abstractions*, cap. 7, con preguntas en castellano y la biblioteca: un par patrón–acción como registro (CA-ej-pattern-action), con el patrón `(quien escribio ...)` y su acción, una `lambda` que consulta la base; `coincide?` recorre patrón y pregunta a la vez, con el comodín `...` al final (CA-ej-matches-wildcards; los comodines de lista quedan para la práctica). Versión pura del bucle de consultas (CA-ej-movie-query-loop, que lee y escribe): `respuesta` es una función de la pregunta a la respuesta, que prueba los pares en orden y devuelve `no-entiendo` o `no-se`; una sesión es `map` de `respuesta` sobre una lista de preguntas. Escrito (21/12/2026): preguntas como listas de símbolos en minúsculas y sin tildes; `texto-de-palabra`, `texto-de` y `string-ci=?` para comparar con los títulos (cadenas), y la fábrica `con-titulo`; `coincide?` (traza en la página), `sustituciones`, la barrera `crea-regla`, `regla-patron`, `regla-accion`; `reglas-de b` con `(quien escribio ...)`, `(que libros escribio ...)` (con `libros-de-autores` de 8.2) y `(cuantos libros hay)` (acción sin parámetros); `apply`; `respuesta` (`no-se`, `no-entiendo`) y `sesion`. En la página: la traza de `coincide?`, la tabla de respuestas, «Una sesión es un valor», los límites (tildes, artículos, una forma por patrón, el comodín al final, la primera regla responde) y «¿Entiende?». |
| 8-7-01 | práctica | Sustituciones y el sistema completo | CA-7.26, CA-7.27, CA-7.25, CA-7.28 | ejercicios/capitulo-08/8-7-01-sustituciones.scm | 2 | F1. La línea principal de la etapa (40 min, la práctica sugerida): `sustituciones` devuelve lo que cubre el comodín final, probada sola (CA-7.26); la sesión completa sobre una lista de preguntas, comparando la lista de respuestas (CA-7.27, sin bucle lector); un par nuevo para «¿quién prestó …?» (CA-7.25, con otro dominio); `unico-elemento` y qué devolver si la lista no tiene exactamente uno, decidido en el enunciado (CA-7.28, la ambigüedad nombrada). Escrito (21/12/2026): el ejemplo ya trae `coincide?` y `sustituciones`, así que A pide `coincidencia` (`#f` o las sustituciones, en un recorrido; CA-7.26); B `respuesta` con ella y `sesion` (CA-7.27); C `reglas-ampliadas` con `(quien se llevo ...)`, nombres uno por préstamo (CA-7.25); D `unico-elemento` (vacía → vacía, uno → el elemento, más → la lista; CA-7.28) y `reglas-de-la-biblioteca`; 53 pruebas; 2 alternativas (con-coincide, prestamo-por-prestamo). |
| 8-7-02 | práctica | Comodines nuevos | CA-7.29, CA-7.30, CA-7.37 | ejercicios/capitulo-08/8-7-02-comodines-nuevos.scm | 2 | F1. El comodín `_` de una palabra, en cualquier lugar y repetible (CA-7.29), las sustituciones con un elemento por comodín (CA-7.30) y comodines que son predicados (`number?`, para que un año que no es número no llegue a `<`: CA-7.37). Escrito (21/12/2026): elementos de patrón palabra, `_`, lista de palabras, predicado (patrón con `list`) y `...` al final; pide `coincide?`, `sustituciones` (una por comodín) y `reglas-por-anio` (`(que (libro libros) (salio salieron) en number?)` y `(cuantos libros de _ hay)`); 39 pruebas; 2 alternativas (sin-auxiliares, un-recorrido). |
| 8-7-03 | práctica | Más preguntas | CA-7.31, CA-7.32, CA-7.33, CA-7.36 | ejercicios/capitulo-08/8-7-03-mas-preguntas.scm | 2 | F1. Una acción que elige la comparación del año según la palabra recibida (`antes`, `despues`, `desde`: CA-7.31, despacho por símbolo); los libros publicados entre dos años (CA-7.32); comparar dos títulos sin los artículos `el`, `la`, `los`, `las`, `un`, `una` (CA-7.33, adaptado al castellano); patrones propios que admiten singular y plural y otras formas de preguntar (CA-7.36). Escrito (21/12/2026): da la solución de 8-7-02 y `palabras-del-titulo`; pide `comparacion-de` (`case`: en, desde, hasta, antes, despues) y `reglas-por-comparacion` (dos patrones: antes y después llevan `de`), `regla-entre` (extremos incluidos, cualquier orden), `mismo-titulo?` (sin el, la, los, las, un, una, unos, unas) y `regla-quien-escribio`, y `reglas-propias` (preguntas fijas en el enunciado; las pruebas solo prueban esas); 52 pruebas; 1 alternativa (con-tabla, con otras reglas propias). |
| 8-7-04 | práctica | Comodines en cualquier lugar | CA-7.34, CA-7.35, CA-7.38 | ejercicios/capitulo-08/8-7-04-comodines-en-cualquier-lugar.scm | 3 | F1 y `PP`. Un solo `...` en cualquier posición (cuántas palabras cubre, CA-7.34); con varios `...` hay varias coincidencias: la lista de todos los juegos de sustituciones, sin `coincide?` (CA-7.35, una lista de éxitos; la solución remite a 5.9); comodines que eligen entre listas de palabras para exigir concordancia, `((libro fue) (libros fueron))` (CA-7.38). Los juegos de sustituciones se comparan como conjuntos. Escrito (21/12/2026): A `coincide?` y `sustituciones` con un `...` en cualquier lugar (el propuesto trae las de 8-7-02) y `regla-veces` (`(cuantas veces salio ... de la biblioteca)`); B y C `juegos-de-sustituciones` con varios `...` y el comodín de frases; D `respuesta-por-juegos` (sin `coincide?`, `append` de todos los juegos) y `reglas-con-frases` (`(tienen ... de ...)`, `(que ((libro fue escrito) (libros fueron escritos)) por ...)`); 62 pruebas, juegos como conjuntos; 1 alternativa (con-juegos). |

## 8.8 Índices por clave (optativa)

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 8-8-indices | texto | Un índice por título y otro por autor | CA-ej-key-comparator | ejemplos/capitulo-08/8-8-indices.scm | 2 | El diccionario de *Concrete Abstractions*, cap. 13, sobre el árbol rojinegro puro de 4-3-12 y la inserción con comparador y extractor de clave de 5-1-29 (véase CA-13.20, CA-13.21 y CA-13.24, catalogados allí): un comparador de tres vías que devuelve `<`, `=` o `>` (el de cadenas con `string<?` y `string=?`), y dos índices sobre los mismos libros, por título y por autor. Sin mutación ni vectores: insertar devuelve el índice nuevo. DOT del índice por autor. Escrito (22/12/2026): `comparacion-de-cadenas` y `comparacion-de-simbolos` (`<`, `=`, `>` entre dos claves, no el menor/igual/mayor de 3-6-28), `menor-segun` (la comparación como el `menor?` de 5-1-29, cuya `insertado-rn-por-clave` se usa sin cambios), la barrera rn de 4-3-12, `arbol-con-registros comparacion clave registros a`, la barrera de los índices `crea-indice`, `indice-comparacion`, `indice-clave`, `indice-arbol`, `indice-vacio`, `por-titulo` y `por-autor` del barrio, `inorden-rn` y `registro-de-clave-en-arbol comparacion clave k a` (un camino, el más alto, `#f` si no hay). En la página: por qué tres vías, dos trazas, el DOT del índice por autor (ferreyra 101 queda a la izquierda de ferreyra 103 al rebalancear: con `=` se siguen los dos lados), una actividad de contar comparaciones en el dibujo y la tabla de cotas $2\log_2(n+1)$. |
| 8-8-01 | práctica | Insertar y recuperar | CA-13.25, CA-13.26, CA-13.23 | ejercicios/capitulo-08/8-8-01-insertar-y-recuperar.scm | 2 | F1 y `PP`. La línea principal de la etapa (35 min, la práctica sugerida): `con-registro` inserta un registro en un índice y devuelve el índice nuevo (CA-13.25, que en el libro modifica el árbol); `registro-de-clave` recupera uno (CA-13.26); `registros-de-clave` recupera todos los de una clave repetida acumulando en un parámetro «sobre» en lugar de concatenar (CA-13.23; véase 4-3-06). Comparado con `filtrar` sobre la lista. Escrito (22/12/2026): `(con-registro r ind)`, `(registro-de-clave k ind)` (con clave repetida, cualquiera de ellos), `(registros-de-clave-sobre comparacion clave k a resto)` y `(registros-de-clave k ind)` (cualquier orden); el bloque da `arbol-con-registros`, `registro-de-clave-en-arbol`, `por-titulo` y `por-autor`; 31 pruebas, propiedades (mismos registros, en orden, rojinegro) y conjuntos contra `filtrar`, con índices por autor, título y año; 2 alternativas (con-append, recorriendo-el-arbol), que pasan: «sin append» y «un camino» van en «Lo que Verificar no ve». |
| 8-8-02 | práctica | Cargar la base en dos índices | CA-13.27 | ejercicios/capitulo-08/8-8-02-cargar-la-base.scm | 2 | F1 y F13. Cargar los libros en el índice por título y en el índice por autor con un plegado (el libro usa `for-each` por su efecto); `F13`: cuántas comparaciones hace buscar un autor en el índice y en la lista, para las tres bases y para una de 200 libros generada en las pruebas. Escrito (22/12/2026): `(con-registros registros ind)` (plegado), `indice-por-titulo`, `indice-por-autor`, y la regla de conteo fijada en el enunciado (una comparación por nodo): `comparaciones-del-primero` (la de `registro-de-clave`), `comparaciones-de-todos` (la de `registros-de-clave`, los dos lados con `=`) y `(comparaciones-en-la-lista k comparacion clave lista)` (hasta el primero inclusive, o todos); 32 pruebas: cuentas exactas solo en árboles que arman las pruebas, y en los índices del estudiante iguales a una cuenta de referencia sobre su árbol, así que cualquier orden de carga pasa; 200 libros: rojinegro, ningún camino de más de 15, la lista 200; 1 alternativa (en-orden-de-la-lista). Sin tabla `predecir` (el contexto mostraría la solución): las cuentas sobre el dibujo son una actividad de la sección. |

## Fuera del capítulo 8

| fuente | motivo | destino |
|---|---|---|
| DP-ej-grafo-y-o | Los grafos Y/O descomponen un problema en subproblemas que se resuelven todos (Y) o alcanza con uno (O): es una búsqueda sobre un grafo implícito, no una consulta sobre registros. El banco lo ubicaba en `I 8` porque *Drawing Programs* lo trae en el mismo capítulo que la base de datos; desde el 15/12/2026 dice `I 7`, y esta fila queda como registro | capítulo 7 (práctica de 7.4, la búsqueda genérica: un nodo Y extiende la agenda con todos sus hijos a la vez) |

## Correcciones a los bancos

Aplicadas el 15 de diciembre de 2026.

- `drawing-programs.md`, `DP-ej-grafo-y-o`: cambiar la ubicación `I 8` por `I 7` (búsqueda sobre un
  grafo implícito), o dejarla y aceptar la fila «Fuera» de arriba. **Aplicado (15/12/2026):** la ubicación dice `I 7` (práctica 7-4-06); la fila «Fuera» de arriba queda como registro.
- `drawing-programs.md`, tabla resumen por destino (la fila `I 8`, «La base de datos: funciones
  como relaciones, el modelo de talles, la factura», 7 ids): pasa a 6 si `DP-ej-grafo-y-o` se muda. **Aplicado (15/12/2026):** `I 8` 6 y `I 7` 1.
- `cursos-en-castellano.md`, `FRBA-P (resto)`: la ubicación `I-8 / 6.9` nombra la sección 6.9, que
  ya no existe (el proyecto es el capítulo 8): dejar `I-8`. Lo mismo `FRBA-P2025 Perruna`
  (`I-8 / 6.3`: la pregunta infinita es parte del capítulo 8 desde que la 8.6 supone la 6.3) y
  `FRBA-P2019 Thanos` (`I-8 (+ pregunta para 6.3)`). **Aplicado (15/12/2026):** las tres dicen `I-8`.
- `concrete-abstractions.md`, `CA-ej-movie-database` y `CA-7.22`–`7.24`: el «duplicado de»
  `HtDP2e-ej-403 [?]` y `HtDP2e-ej-408 [?]` no son duplicados (registros como listas frente a
  tablas con esquema): proponer «afín a». `CA-ej-key-comparator` marca «mutación, vectores» en
  efectos: la versión del curso es pura (4-3-12), anotarlo. **Aplicado (15/12/2026):** «afín a» en las cuatro filas (CA-7.22 conserva `HtDP2e-ej-276 [?]`), y la columna de efectos de `CA-ej-key-comparator` dice que la versión del curso es pura (4-3-12).
- `concrete-abstractions.md`, `CA-13.25` y `CA-13.27`: «puro; mutación» es contradictorio; dejar
  «mutación en el libro; en la Parte I devuelve el diccionario nuevo». **Aplicado (15/12/2026)** (CA-13.27 agrega el `for-each` del libro).

## Cambios propuestos al plan

Aplicados el 15 de diciembre de 2026 en `plan/parte-1.md` (los valores por omisión, en «Decisiones pendientes de confirmar», Capítulos 7 a 10).

1. **Tabla «Capítulos 7 a 10», fila del 8.** «Supone» debe decir «6.2 y 6.3» para la pregunta
   final (un flujo usa `delay` y `force`), y nombrar la biblioteca del curso (`aleatorio`) para el
   flujo de pedidos. Las etapas optativas suponen 4.3 (8.8). El «Contenido» puede citar las etapas:
   8.1 registros y base, 8.2 orden superior, 8.3 consultas que devuelven consultas, 8.4 álgebra
   relacional, 8.5 agrupamientos, 8.6 lista infinita, 8.7 y 8.8 optativas. **Aplicado (15/12/2026):** «3.9, 4.1, 5.3–5.6, 6.2 y 6.3, `aleatorio` de la biblioteca del curso (4.3 y 5-1-29 para la optativa 8.8)», y las etapas en la lista «Etapas».
2. **Dominio del núcleo:** una biblioteca (libros, socios, préstamos), porque tiene tres clases de
   registro que se reúnen; la planilla de notas y el torneo, que la tabla nombra como alternativas,
   son prácticas (8-2-02, 8-5-02), y los parciales de FRBA, la carrera de `MK-CH-1..11` y las guías
   `FRBA08-G5-2` y `FRBA08-G5-3`, prácticas reescritas con otros datos (8-2-03, 8-3-02, 8-3-03,
   8-5-03, 8-5-04, 8-6-02, 8-6-03). **Aplicado (15/12/2026)**, en la fila del 8 y en el párrafo que sigue a «Etapas».
3. **`MK-CH-1..11` (Mumuki, CC BY-SA):** se reescribe con otro dominio (ciclistas por etapas) y
   datos propios, como dice la decisión «Licencia». **Aplicado (15/12/2026)**, en ese párrafo y en «Decisiones pendientes de confirmar».
4. **`DP-ej-grafo-y-o` al capítulo 7** (ver «Fuera»): quien coordine los borradores agrega una fila
   de práctica en 7.4 o lo cita allí. **Aplicado (15/12/2026):** es la fila 7-4-06 del borrador del capítulo 7, y el banco dice `I 7`.
5. Lo común a los proyectos (presupuesto, roles, `PP`) está en «Cambios propuestos al plan» del
   borrador del capítulo 7. **Aplicado (15/12/2026)**, una sola vez, en «Decisiones», «Proyectos».
