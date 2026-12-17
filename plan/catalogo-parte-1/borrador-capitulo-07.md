# Catálogo del capítulo 7 — Rutas en un mapa (borrador)

Este archivo planea el proyecto del capítulo 7 y decide, para cada ítem fuente destinado al
capítulo, en qué ítem del curso se convierte. Es la entrada de quienes escriban las secciones (una
etapa del proyecto por sección). Lleva el prefijo `borrador-` para que `make catalogo` no lo haga
cumplir hasta que el capítulo esté escrito; después se renombra a `capitulo-07.md`.

**Fuentes.** Las filas de `plan/banco-de-ejercicios/*.md` cuya ubicación empieza con `I 7` (ocho:
seis de `mit-6001.md`, `P3-2a`–`c` y `P3-6a`–`c`; `DP-ej-grafo-y-o` de `drawing-programs.md`, que
llegó del capítulo 8; y `AIMA-3-rumania` de `aima.md`, el mapa de Rumania de *Artificial
Intelligence: A Modern Approach*, que pidió el autor), las filas «Fuera» de los catálogos cerrados que
mandan aquí (las tres del capítulo 4: esas mismas seis y `FRSF-guia2-ej33`), y el material de FRSF
de [cursos-anteriores.md](../cursos-anteriores.md), sección 5.A (ids `FRSF-…`, que `make catalogo`
no exige). [L-99](../l-99.md) no asigna ningún problema a este capítulo: P81 y P87, que la sección
5.A nombra, ya están en 4-7-01 y 4-7-profundidad. Las demás fuentes de 5.A (`MIT-P3-1`,
`TEC-EX-26`, `HtDP2e-mp-29.1`, `61A-LIB-maze`, `FRSF-parcial-1C2023-ej4`) ya están catalogadas en
la 4.7 (4-7-07, 4-7-camino, 4-7-anchura, 4-7-03): aquí se citan en las notas con «véase», sin
volver a acreditarlas.

**Roles.**

- `texto`: ejemplo trabajado en `seccion-7-M.md`, explicado a fondo (qué calcula, cada forma nueva,
  una traza de la búsqueda, variaciones). Archivo `ejemplos/capitulo-07/7-M-<nombre>.scm`, con
  `; ⇒ v` después de cada forma.
- `★`: una etapa del proyecto, en `seccion-7-M.md`: las funciones que el proyecto necesita, con
  Verificar. Hacer los ★ de 7.1 a 7.5 es hacer el proyecto.
- `práctica`: variaciones y ampliaciones de la etapa, en `practica-7-M.md`, por dificultad. No
  hacen falta para seguir.
- La etapa optativa (7.6) no tiene ★, como la 3.10: su línea principal es práctica.

**Ids y archivos.** Los ejemplos se llaman `7-M-<nombre>`; los ejercicios, `7-M-KK`, primero los ★
y después la práctica de dificultad (1) a (3), con archivo
`ejercicios/capitulo-07/7-M-KK-<nombre>.scm`. Páginas en
`docs/parte-1/capitulo-07-rutas-en-un-mapa/`. Nombres en castellano, kebab-case y ASCII.

**Columnas.** `fuentes` lista todos los ids fundidos en el ítem, el principal primero; «—» marca un
ítem propio, sin fuente (casi todos: el proyecto es del curso). Las `notas` dicen la adaptación, lo
que el ítem supone y el **formato de respuesta**: `F1` (escribir una definición, el formato por
omisión), `F18` (una función que devuelve una función: Verificar comprueba primero que el resultado
sea un procedimiento), `F13` (contar pasos), `predecir`, `clasificar`, `escribir` (las tablas de
filas, nunca `respuesta-N`), `PP` (**prueba por propiedad**: las pruebas ocultas definen una
solución de referencia y comparan con ella, o comprueban una propiedad del resultado, en lugar de
fijar el valor exacto).

**Conteos.** 8 ids fuente de los bancos (todos los del extracto, ninguno de L-99: los seis de
`mit-6001.md`, `DP-ej-grafo-y-o`, que llegó de la tabla «Fuera» del borrador del capítulo 8, y
`AIMA-3-rumania`), más `FRSF-guia2-ej33`; todos en filas del catálogo, ninguno fuera. 36 ítems del
curso: 7 ejemplos `texto`, 6 ★ y 23 de práctica. Casi todos son propios: el proyecto es del curso,
y sus fuentes (la Guía 2 de FRSF y el problema 3 de 6.001) dan la función principal y la búsqueda
genérica. Todos usan el mapa de Rumania de AIMA; su id va una sola vez, en `7-1-mapa`, que lo
presenta, y cada página que usa el mapa lo acredita en el texto.

| Sección | texto | ★ | práctica | ids fuente |
|---|---|---|---|---|
| 7.1 El mapa como dato | 2 | 2 | 4 | 1 (`AIMA-3-rumania`) |
| 7.2 Recorridos | 1 | 1 | 4 | 0 |
| 7.3 Todos los caminos | 1 | 1 | 4 | 0 |
| 7.4 Una búsqueda, dos agendas | 1 | 1 | 5 | 7 (`DP-ej-grafo-y-o` llegó del 8) |
| 7.5 La ruta más corta con tope de tierra | 1 | 1 | 4 | 0 (más `FRSF-guia2-ej33`) |
| 7.6 Un flujo de caminos (optativa) | 1 | 0 | 2 | 0 |
| **Total** | **7** | **6** | **23** | **8** |

## Plan de secciones

### El capítulo en una página

- **Qué es.** El proyecto de la búsqueda. El mapa de carreteras de Rumania de AIMA: ciudades unidas
  por rutas; cada tramo tiene su largo en kilómetros (el de AIMA) y cuántos de esos kilómetros son
  de tierra (un dato del curso). La pregunta final, la de la
  Guía 2 de FRSF (`FRSF-guia2-ej33`): la ruta más corta entre dos ciudades que no recorre más de un
  máximo de kilómetros de tierra. Para llegar, el capítulo arma una sola función de búsqueda de orden
  superior que recibe la manera de ordenar la agenda: con una pila es la profundidad, con una cola
  la anchura, y con la agenda ordenada por longitud encuentra la ruta más corta.
- **Lo que prometió el capítulo 5.** La 5.9 y la portada del capítulo 5 presentan este proyecto
  así: vecinos, caminos sin ciclos, profundidad y anchura con una misma función de orden superior
  («solo cambia la agenda»), la ruta más corta que no supera un máximo de tierra, y, como parte
  optativa, un flujo de caminos ordenados por longitud, que espera a la 6.3. El plan lo cumple
  tal cual; la 5.9 también anuncia que «el proyecto del capítulo 7 escribe búsquedas en las que solo
  cambia la agenda», y la búsqueda «el mejor primero» que nombra entra como práctica de 7.4.
- **Supone.** Las secciones 3.9 (tablas), 4.1 (registros), 4.7 (grafos: la tabla de adyacencia
  `(nodo vecino …)`, la profundidad con los visitados, la cola pura de 4-7-anchura, los caminos de
  4-7-01 y el grafo con pesos de 4-7-09) y 5.4 a 5.6 (`filtrar`, `alguno?`, `todos?`, `componer`,
  los plegados), con lo que esas secciones suponen (capítulos 1 a 3 y 5.1 a 5.3: funciones como
  argumento, secciones, `sort` con un comparador). La etapa optativa supone además 6.2 y 6.3
  (flujos: `cabeza`, `cola`, `primeros`, `filtrar-flujo`). Nada de 5.7 a 5.9 ni del resto del
  capítulo 6: la búsqueda genérica se presenta aquí desde cero, y la «lista de éxitos» de 5.9 se
  nombra como lectura complementaria.
- **Etapas.** 7.1 el mapa como dato; 7.2 recorridos; 7.3 todos los caminos y la ruta más corta
  por fuerza bruta; 7.4 una búsqueda, dos agendas; 7.5 la ruta más corta con tope de tierra; 7.6
  (optativa) un flujo de caminos ordenados por longitud. Cada etapa usa las anteriores, y su archivo
  las trae hechas (ver «Etapas encadenadas»).
- **Datos: el mapa de Rumania de AIMA** (decisión del autor, 15/12/2026; fuente `AIMA-3-rumania`).
  Todos los mapas del capítulo, en los ejemplos, los ★ y la práctica, son el mapa de carreteras de
  Rumania de Russell y Norvig, *Artificial Intelligence: A Modern Approach* (4.ª ed., cap. 3, fig.
  3.1: el problema de ir de Arad a Bucarest), con las 20 ciudades y las distancias en km de las 23
  rutas tal como las codifica `romania_map` en aima-python (`aima/search.py`, licencia MIT), y el
  estudiante puede compararlo con el libro. Las ciudades son símbolos en minúscula y kebab-case con
  los nombres de AIMA: `arad`, `zerind`, `oradea`, `sibiu`, `timisoara`, `lugoj`, `mehadia`,
  `drobeta`, `craiova`, `rimnicu-vilcea`, `pitesti`, `fagaras`, `bucharest`, `giurgiu`,
  `urziceni`, `hirsova`, `eforie`, `vaslui`, `iasi`, `neamt`. **AIMA no trae kilómetros de tierra:**
  la tierra de cada ruta es un dato del curso agregado sobre las distancias de AIMA, y el texto lo
  dice al presentar el mapa (y lo acredita en cada página que lo usa). La tierra se elige para que
  el tope cambie la respuesta: la ruta más corta de `arad` a `bucharest` (por `sibiu`,
  `rimnicu-vilcea` y `pitesti`, 418 km) lleva más tierra que la de `fagaras` (450 km). Es una
  excepción deliberada a la regla de los datos nuevos: el mapa es un dato fáctico, de una fuente
  MIT, y se acredita. Cuatro mapas:
  - `rumania` (las 20 ciudades, con ciclos; el de los ★);
  - `rumania-noroeste`, el submapa de `arad`, `zerind`, `oradea`, `sibiu`, `timisoara` y
    `rimnicu-vilcea` (6 ciudades, un ciclo; el del texto, dibujado);
  - solo en las pruebas ocultas, `rumania-este`, el submapa de `urziceni`, `hirsova`, `eforie`,
    `vaslui`, `iasi`, `neamt` y `giurgiu` (7 ciudades, sin ciclos, con `giurgiu` aislada porque su
    única ruta va a `bucharest`, y un par sin ruta posible por el tope de tierra), y
    `rumania-tras-la-lluvia`, el mapa entero con otra tierra en cada ruta, para que ninguna
    solución dependa de las rutas de `rumania`.

  Los grafos chicos de las primeras etapas y de la práctica son submapas de Rumania (unas pocas
  ciudades), nunca pueblos inventados. Las distancias en línea recta a Bucarest de AIMA (fig. 3.16,
  también en aima-python) pueden aparecer solo como dato de una observación optativa (la práctica
  7-4-04); el capítulo no agrega A* ni ninguna etapa nueva.
- **Representación.** El mapa es una tabla de 3.9, una fila por ciudad: `(ciudad tramo …)`; un
  tramo es un registro de 4.1 con constructor y selectores, `(crea-tramo destino km tierra)`,
  `tramo-destino`, `tramo-km`, `tramo-tierra`, representado como la lista `(destino km tierra)`. El
  mapa es no dirigido: cada carretera aparece en las dos filas, con los mismos datos. Una ruta o un
  recorrido es la lista de ciudades, del origen al destino. Es la forma de 4-7-09 con dos datos en
  lugar de un peso.
- **Etapas encadenadas.** Cada bloque es autocontenido, así que el `propuesto` de la etapa k trae,
  marcadas con un comentario «de la etapa j, dada», las funciones de las etapas anteriores que usa,
  en su versión de referencia: quien no terminó una etapa sigue igual, y quien prefiere la suya la
  pega encima. Es lo que hicieron las prácticas de 5.9 («dados en el bloque»).
- **Cómo verifica.** Pruebas fijas sobre `rumania-noroeste` y `rumania`, y las mismas preguntas sobre
  `rumania-este` y `rumania-tras-la-lluvia`, definidos solo en `;;; pruebas`. En 7.5, además, pruebas por propiedad (`PP`): la ruta
  devuelta es un camino del mapa, empieza y termina donde debe, no pasa el tope de tierra, y ninguna
  ruta válida es más corta, lo que se comprueba contra la fuerza bruta de 7.3, definida en
  `;;; pruebas` (Rumania es un mapa chico: la fuerza bruta corre en el sitio). Lo que Verificar no ve (que la búsqueda no recorre todos los
  caminos, por ejemplo) se cuenta con `F13` donde importa, o lo dice la solución bajo «Lo que
  Verificar no ve».
- **Recuadro «La misma idea en Haskell / ML»** (uno, en 7.4): la búsqueda genérica con la agenda
  como parámetro, `buscar :: ([Ruta] -> [Ruta] -> [Ruta]) -> …`, el mapa como `[(Ciudad,
  [(Ciudad, Int, Int)])]` o `Data.Map`, y en 7.6 la lista perezosa de caminos de Haskell, que no
  necesita `delay`.

### Presupuesto

El proyecto se elige en la semana 5 y sigue en la 6 (decisión «Semana 6» de `plan/parte-1.md`).
**Propuesta:** el núcleo (7.1 a 7.5) lleva unas **7 h 15**, que ocupan el lugar de la práctica
sugerida de esas dos semanas (4 h cada una), así que la semana de quien hace el proyecto sigue en
11 h ± 1; la etapa optativa suma 1 h 15. La práctica de este capítulo queda fuera del presupuesto.

| Sección | Lectura | ★ | Práctica sugerida | Total |
|---|---|---|---|---|
| 7.1 El mapa | 20 min | 1 h 05 (2) | — | 1 h 25 |
| 7.2 Recorridos | 15 min | 45 min (1) | — | 1 h |
| 7.3 Todos los caminos | 20 min | 50 min (1) | — | 1 h 10 |
| 7.4 Una búsqueda, dos agendas | 30 min | 1 h 15 (1) | — | 1 h 45 |
| 7.5 La ruta más corta con tope de tierra | 25 min | 1 h 15 (1) | 15 min (7-5-02) | 1 h 55 |
| **Núcleo** | **1 h 50** | **5 h 10 (6)** | **15 min** | **7 h 15** |
| 7.6 Un flujo de caminos (optativa) | 25 min | — | 50 min (7-6-01) | 1 h 15 |

Semana 5: 7.1 a 7.3 (unas 3 h 35). Semana 6: 7.4 y 7.5 (unas 3 h 40). La portada lo dice así.

### 7.1 El mapa como dato (1 h 25)

- **Supone.** 3.9 (tablas: `valor-de`, filas `(clave valor …)`), 4.1 (registros), 4.7
  (4-7-listas-de-adyacencia, 4-7-09), 5.6 (plegados).
- **Contenido.** El mapa como tabla de adyacencia con dos datos por tramo. La barrera del tramo
  (`crea-tramo`, `tramo-destino`, `tramo-km`, `tramo-tierra`) y la del mapa (`tramos-desde`,
  `ciudades`). Mapa no dirigido: cada carretera en las dos filas. Construir el mapa a partir de una
  lista de carreteras `(a b km tierra)` con un plegado, que pone cada carretera en las dos filas. Un tramo todo
  de asfalto tiene tierra 0; la tierra nunca supera el largo.
- **Ejemplos `texto`.** `7-1-mapa` (la tabla de `rumania-noroeste`, sus selectores, `tramos-desde`,
  `vecinas` con `map`, una traza de `valor-de`; DOT del mapa), `7-1-de-carreteras-a-mapa` (el mapa a
  partir de la lista de carreteras, con `plegar-derecha` y una fila nueva por ciudad que aparece; la
  vuelta queda para la práctica).
- **★.** 7-1-01 (tramos y vecinas: `tramo-entre`, que da el tramo o `#f`, `km-entre`,
  `vecinas-por-tierra`, las ciudades alcanzables sin tierra en un paso) y 7-1-02 (un mapa bien
  formado: `simetrico?`, `datos-validos?` y `ciudades-aisladas`).
- **Verificar.** 7-1-01: cada función sobre `rumania-noroeste`, `rumania` y los dos mapas ocultos,
  con pares que no son vecinos (`#f`) y una ciudad que no está en el mapa (`#f` o `'()`, según el enunciado).
  7-1-02: submapas de Rumania estropeados a propósito en las pruebas, con un tramo sin su vuelta, con datos distintos a la ida y a
  la vuelta, con tierra mayor que el largo y con una ciudad sin tramos.
- **Enfoque.** Esconder la representación detrás de selectores (TLS-mandamiento-8, como en 4.6): la
  práctica 7-1-05 cambia la representación del tramo y las pruebas siguen pasando (`F15`).
- **Diagramas.** DOT de `rumania-noroeste` y de `rumania` (no dirigidos, `neato` con las posiciones
  de `romania_map.locations` de aima-python, para que el dibujo se parezca al del libro), cada
  arista con la etiqueta `km / tierra` y los tramos con tierra punteados; el mismo dibujo vuelve en
  7.3 y 7.5 con la ruta resaltada.

### 7.2 Recorridos (1 h)

- **Supone.** 7.1, 5.4 (`todos?`), 5.6 (plegados).
- **Contenido.** Un recorrido es una lista de ciudades. Sus tramos son los pares consecutivos; es un
  recorrido del mapa si cada par es un tramo. Su longitud y su tierra se suman con un plegado sobre
  los tramos. Un camino sin ciclos no repite ciudades. Retoma la validación de un proceso de 4-7-03
  (`FRSF-parcial-1C2023-ej4`), que aquí recorre tramos con dos datos.
- **Ejemplos `texto`.** `7-2-recorridos` (`pares-consecutivos`, que se escribe con recursión y
  después con `map` sobre la lista y su `cdr`; un recorrido de `rumania-noroeste` y uno que salta una ciudad).
- **★.** 7-2-01 (`recorrido-valido?`, `longitud-del-recorrido`, `tierra-del-recorrido`,
  `sin-ciclos?`).
- **Verificar.** Recorridos de una sola ciudad (válido, longitud 0), de dos, largos, con un par que
  no es tramo (inválido), con una ciudad repetida (válido pero con ciclos); la longitud y la tierra
  de un recorrido inválido no se piden (el enunciado lo dice). Sobre los cuatro mapas.
- **Enfoque.** Diseño en cuatro pasos sobre la lista; la versión con plegado como «Otra solución».
- **Diagramas.** Ninguno nuevo: el DOT de `rumania-noroeste` con un recorrido resaltado.

### 7.3 Todos los caminos (1 h 10)

- **Supone.** 4.7 (4-7-01, `caminos-entre`, y 4-7-09, `caminos-extendidos`), 5.4 (`filtrar`), 5.6.
- **Contenido.** Todos los caminos sin ciclos de una ciudad a otra, en el mapa con datos: la búsqueda
  de 4-7-01, con el camino recorrido como argumento. Con todos a mano, la ruta pedida sale de
  generar y filtrar: quedarse con los que no pasan el tope de tierra y elegir el de menor longitud.
  Es la **fuerza bruta**: correcta, y cara (la cantidad de caminos crece muy rápido, y se cuenta).
  Esta función es la referencia con que Verificar comprueba la etapa 7.5.
- **Ejemplos `texto`.** `7-3-caminos` (`caminos-sin-ciclos` sobre `rumania-noroeste`, con la traza de las
  primeras extensiones en una tabla, y cuántos caminos hay entre dos ciudades de cada mapa).
- **★.** 7-3-01 (`caminos-con-tope`, `mas-corto` con un plegado y un desempate fijado en el
  enunciado: el primero en el orden de `caminos-sin-ciclos`, y `ruta-por-fuerza-bruta`, que da la
  ruta o `#f`).
- **Verificar.** Las rutas de `rumania` y de los dos mapas ocultos para varios topes: 0 (solo asfalto), uno que
  obliga a dar la vuelta, uno que no deja ninguna ruta (`#f`), uno tan grande que da la más corta
  sin restricción; origen igual a destino (la ruta de una ciudad). Los caminos se comparan como
  conjuntos donde el orden no es parte del enunciado.
- **Enfoque.** Generar y filtrar (5.4) antes que buscar con inteligencia; la cuenta de caminos
  motiva 7.4 y 7.5.
- **Diagramas.** DOT del árbol de caminos desde una ciudad de `rumania-noroeste` (cada nodo, un camino
  parcial), con las hojas que llegan al destino marcadas.

### 7.4 Una búsqueda, dos agendas (1 h 45)

- **Supone.** 4.7 (4-7-profundidad, 4-7-anchura y su cola, 4-7-07), 5.1–5.3 (funciones como
  argumento, secciones), 5.4.
- **Contenido.** La **agenda** es la lista de caminos parciales que faltan explorar. Un paso saca
  el primero, lo da como respuesta si llega al objetivo, y si no lo extiende a sus vecinas no
  visitadas y mete los caminos nuevos en la agenda. Dónde se meten decide el recorrido: adelante
  (pila) es la profundidad, atrás (cola) es la anchura. 4-7-07 lo mostró con dos funciones que
  difieren en una línea (`P3-1`, `TEC-EX-26`); aquí se escribe una sola, que recibe la manera de
  combinar la agenda. Los visitados son un argumento y una salida, sin mutación (4-7-profundidad),
  así que en un grafo con ciclos cada ciudad se visita una vez. La anchura encuentra la ruta con
  menos tramos; la profundidad, una cualquiera.
- **Ejemplos `texto`.** `7-4-dos-busquedas` (la profundidad y la anchura sobre caminos, escritas
  por separado; la línea que cambia; la agenda paso a paso en una tabla para `rumania-noroeste`).
- **★.** 7-4-01 (`busqueda`, que recibe la ciudad de partida, el predicado objetivo, la
  combinación de la agenda y el mapa, y devuelve el camino o `#f`; `en-profundidad` y `en-anchura`
  como combinaciones; `orden-de-visita`, la lista de ciudades en el orden en que salen de la agenda).
- **Verificar.** `F18` para las combinaciones (son procedimientos de dos listas). El orden de visita
  de cada combinación desde varias ciudades de los cuatro mapas (el orden de las vecinas, el de la fila
  del mapa, lo fija el enunciado); la ruta de la anchura tiene la menor cantidad de tramos (`PP`
  contra `caminos-sin-ciclos` de 7.3); un objetivo inalcanzable da `#f`; en `rumania`, con ciclos,
  ninguna ciudad aparece dos veces en el orden de visita. Una tercera combinación que define el
  estudiante (la de 7.5, adelantada) debe correr sin tocar `busqueda`.
- **Enfoque.** Primero dos funciones, después la abstracción (5.2, «la misma estructura, cambia una
  parte»). El recuadro Haskell/ML va aquí.
- **Diagramas.** Mermaid o tabla de la agenda en cada paso (profundidad frente a anchura, lado a
  lado); DOT de `rumania-noroeste` con las ciudades numeradas en el orden de visita de cada una.

### 7.5 La ruta más corta con tope de tierra (1 h 55)

- **Supone.** 7.1–7.4, 5.3 (`sort` con un comparador), 5.4.
- **Contenido.** Con la agenda ordenada por longitud (el camino parcial más corto primero), el
  primer camino que llega al destino es el más corto: es la búsqueda de costo uniforme, que se
  explica sin nombrar a Dijkstra más que en una nota. El tope de tierra se respeta descartando al
  extender todo camino que lo pasa. Por qué ahora no se pueden descartar las ciudades ya visitadas
  por otro camino: uno más largo con menos tierra puede ser el único que llega (un contraejemplo en
  `rumania-noroeste`: de `arad` a `rimnicu-vilcea` por `sibiu` directo, con tierra, o dando la
  vuelta por `zerind` y `oradea`); se descartan solo los ciclos del propio camino. Es
  `FRSF-guia2-ej33` con los datos de la Guía 2 reemplazados por el mapa de Rumania.
- **Ejemplos `texto`.** `7-5-agenda-ordenada` (la combinación que inserta en orden de longitud, con
  `sort` y un comparador; la ruta más corta sin tope, con la agenda paso a paso; el contraejemplo de
  los visitados con tope).
- **★.** 7-5-01 (`ruta-mas-corta`: origen, destino, tope y mapa, la ruta o `#f`, escrita con la
  `busqueda` de 7.4 y una combinación nueva; más `informe-de-ruta`, que devuelve
  `(ruta km tierra)`).
- **Verificar.** `PP` sobre los cuatro mapas y varios topes: el resultado es un recorrido válido
  (7.2), va del origen al destino, su tierra no pasa el tope, y su longitud es la de
  `ruta-por-fuerza-bruta` (7.3, en `;;; pruebas`); si la fuerza bruta da `#f`, también la
  búsqueda. Pruebas fijas para los casos con una sola ruta posible. `F13` (en la práctica 7-5-04):
  cuántos caminos saca de la agenda, contra cuántos genera la fuerza bruta.
- **Enfoque.** El cambio es una combinación nueva de agenda; `busqueda` no se toca. Se cierra la
  idea de 5.2 y de la 5.9: el orden en que se prueban las opciones es un parámetro.
- **Diagramas.** DOT de `rumania` con la ruta más corta sin tope y la ruta con tope, en dos colores.

### 7.6 Un flujo de caminos ordenados por longitud (optativa, 1 h 15)

- **Supone.** 7.5, 6.2 y 6.3 (`cabeza`, `cola`, `primeros`, `filtrar-flujo`).
- **Contenido.** La misma agenda ordenada, pero en lugar de parar en el primer camino que sirve,
  entrega todos, uno por uno, como un flujo: los caminos sin ciclos desde una ciudad, en orden de
  longitud. La ruta de 7.5 es el primer elemento del flujo filtrado por destino y tope. Con caminos
  que pueden repetir ciudades, el flujo es infinito y sigue sirviendo para tomar los primeros: una
  pregunta sin respuesta (`filtrar-flujo` con un predicado que nada cumple) no termina.
- **Ejemplos `texto`.** `7-6-flujo-de-caminos` (`caminos-por-longitud`, con la agenda como
  argumento de un auxiliar que devuelve `(cons camino (delay …))`; `(primeros 5 …)` desde una ciudad
  de `rumania-noroeste`).
- **★.** Ninguno (etapa optativa).
- **Verificar** (en la práctica 7-6-01 y 7-6-02). Las longitudes de `(primeros n …)` no decrecen;
  el primero filtrado coincide con 7.5 en los cuatro mapas; una fila `predecir` con `no-termina`.
- **Enfoque.** Separar «generar en orden» de «elegir» (6.3), como la criba.
- **Diagramas.** Ninguno.

## 7.1 El mapa como dato

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 7-1-mapa | texto | El mapa de Rumania | AIMA-3-rumania | ejemplos/capitulo-07/7-1-mapa.scm | 1 | El mapa de carreteras de Rumania de AIMA (cap. 3, fig. 3.1), con las distancias de `romania_map` de aima-python (MIT) y la tierra de cada ruta, dato del curso; el texto dice qué viene del libro y qué agrega el curso, y acredita las dos fuentes. La tabla `rumania-noroeste` de 3.9, una fila `(ciudad tramo …)` por ciudad; la barrera del tramo (`crea-tramo`, `tramo-destino`, `tramo-km`, `tramo-tierra`) como registro de 4.1; `tramos-desde` con `valor-de` de 3.9 (`'()` para una ciudad que no está); `vecinas` con `map`; `ciudades`. Compara con 4-7-listas-de-adyacencia (un dato por vecino) y 4-7-09 (un peso). DOT del mapa con `km / tierra` en cada arista y la tierra punteada. Escrito (15/12/2026): la tabla `rumania-noroeste` (filas y tramos en orden alfabético), las barreras del tramo y del mapa (`tramos-desde` con `valor-de`, `ciudades` con `map car`, `vecinas`), la traza de `valor-de` y la comparación con 4.7; DOT de `rumania-noroeste` y de `rumania` con `neato`, las posiciones de aima-python y la tierra punteada, en la página. |
| 7-1-de-carreteras-a-mapa | texto | Del registro de carreteras al mapa | — | ejemplos/capitulo-07/7-1-de-carreteras-a-mapa.scm | 2 | Propio. La lista de carreteras `(a b km tierra)`, como la daría una dirección de vialidad, pasada a la tabla con `plegar-derecha` (5.6): cada carretera agrega un tramo en la fila de `a` y otro en la de `b`, y crea la fila si falta (`sobrescrita` de 3.9). Por qué el mapa no dirigido repite cada carretera. La vuelta, de la tabla a la lista de carreteras, es la práctica 7-1-03. Escrito (15/12/2026): con la barrera de la carretera (`crea-carretera`, `carretera-desde`, `carretera-hasta`, `carretera-km`, `carretera-tierra`), `con-tramo` (con `sobrescrita`), `con-carretera` y `mapa-de-carreteras`; la tabla construida tiene otro orden de filas y es la misma función finita. |
| 7-1-01 | ★ | Tramos y vecinas | — | ejercicios/capitulo-07/7-1-01-tramos-y-vecinas.scm | 1 | F1, propio. `tramo-entre a b mapa` (el tramo o `#f`), `km-entre` (o `#f`), `vecinas-sin-tierra` (las vecinas por tramos de tierra 0) y `tierra-total-desde` (la tierra de todos los tramos de una ciudad, con un plegado). Pruebas sobre `rumania-noroeste`, `rumania` y `rumania-este` (solo en `;;; pruebas`), con pares no vecinos y una ciudad que no está. Escrito (15/12/2026): `tramo-entre`, `km-entre`, `vecinas-sin-tierra` y `tierra-total-desde`, con pruebas sobre los cuatro mapas; 2 alternativas. |
| 7-1-02 | ★ | Un mapa bien formado | — | ejercicios/capitulo-07/7-1-02-mapa-bien-formado.scm | 2 | F1, propio. `simetrico?` (cada tramo tiene su vuelta, con los mismos datos; `todos?` de 5.4), `datos-validos?` (km positivo, tierra entre 0 y km) y `ciudades-aisladas` (filas sin tramos). Las pruebas usan submapas de Rumania estropeados a propósito: un tramo sin vuelta, una vuelta con otros km, tierra mayor que el largo, una ciudad sin tramos. Escrito (15/12/2026): con `tramo-entre` dado; nueve submapas estropeados en las pruebas; 2 alternativas. |
| 7-1-03 | práctica | De vuelta a la lista de carreteras | — | ejercicios/capitulo-07/7-1-03-de-mapa-a-carreteras.scm | 1 | F1, propio. `carreteras-del-mapa`: cada carretera una sola vez, `(a b km tierra)`; el enunciado fija cuál de las dos direcciones se conserva (la de la ciudad que aparece antes en la tabla). Las pruebas comparan como conjuntos y comprueban que `7-1-de-carreteras-a-mapa` aplicada al resultado devuelve un mapa con las mismas filas. Escrito (15/12/2026): orden libre; pruebas como conjuntos y de ida y vuelta con una copia de `mapa-de-carreteras`; 2 alternativas. |
| 7-1-04 | práctica | Abrir y cortar carreteras | — | ejercicios/capitulo-07/7-1-04-abrir-y-cortar.scm | 2 | F1, propio. `mapa-con-carretera` y `mapa-sin-carretera` devuelven un mapa nuevo (una carretera que se inaugura, una que corta una creciente), sin tocar el anterior (4-1-registro-nuevo); `mapa-asfaltado`, con la tierra de una carretera en 0. Las pruebas miran el mapa nuevo con `tramo-entre` y que el viejo no cambió. Escrito (15/12/2026): `mapa-asfaltado` corta y vuelve a abrir; 1 alternativa que cambia el tramo en su lugar. |
| 7-1-05 | práctica | Otra representación del tramo | — | ejercicios/capitulo-07/7-1-05-otra-representacion.scm | 2 | F15, propio. La barrera del tramo sobre la lista etiquetada `(tramo destino km asfalto)`, que guarda el asfalto en lugar de la tierra: `tramo-tierra` lo calcula. Las pruebas de 7-1-01, cargadas con la barrera nueva, pasan sin cambiar 7-1-01. Escrito (15/12/2026): con `tramo?`; el mapa se arma desde el registro de carreteras; 1 alternativa. |
| 7-1-06 | práctica | Las ciudades más conectadas | — | ejercicios/capitulo-07/7-1-06-mas-conectados.scm | 2 | F1, propio. `grado` de una ciudad, `ciudades-por-grado` (decreciente, desempate por orden de la tabla, con `sort` y un comparador de 5.3), y `km-de-tierra-del-mapa` (cada carretera contada una vez: la mitad de la suma de las filas). Véase 4-7-11 (grados). Escrito (15/12/2026): `ciudades-por-grado` devuelve la lista de ciudades; 1 alternativa sin `sort`. |

## 7.2 Recorridos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 7-2-recorridos | texto | Un recorrido y sus tramos | — | ejemplos/capitulo-07/7-2-recorridos.scm | 1 | Propio. Un recorrido es una lista de ciudades; `pares-consecutivos` con recursión (diseño en cuatro pasos) y con `map` de dos listas sobre la lista y su `cdr` (sin el último elemento); un recorrido de `rumania-noroeste` que vale y otro que salta una ciudad. Retoma la validación de un proceso de 4-7-03 (véase FRSF-parcial-1C2023-ej4, catalogado allí). Escrito (16/12/2026): `pares-consecutivos` (pares como listas de dos) con recursión y `pares-consecutivos-con-map` con `sin-ultimo` de 3-2-10 (R5RS pide listas del mismo largo; desvío `map-largos-distintos`, sin bloque ejecutable); los tramos de `por-sibiu`, de `salteado` y del recorrido al revés con `tramo-entre`; DOT del noroeste con un recorrido resaltado en la actividad. |
| 7-2-01 | ★ | ¿Es un recorrido del mapa? | — | ejercicios/capitulo-07/7-2-01-recorrido-del-mapa.scm | 2 | F1, propio. `recorrido-valido?` (`todos?` sobre los pares consecutivos), `longitud-del-recorrido` y `tierra-del-recorrido` (plegados sobre los tramos; el enunciado dice que solo se piden para recorridos válidos) y `sin-ciclos?` (ninguna ciudad repetida). Pruebas con recorridos de uno y dos ciudades, largos, con un par que no es tramo y con una ciudad repetida, en los cuatro mapas. `7-2-recorridos` y la barrera de 7.1, dados. Escrito (16/12/2026): con `unidas?` y `tramos-del-recorrido` en la solución; 35 pruebas sobre los cuatro mapas; 2 alternativas (con-recursion, una-suma-por-campo). |
| 7-2-02 | práctica | Predecir recorridos | — | ejercicios/capitulo-07/7-2-02-predecir-recorridos.scm | 1 | Propio. `;;; contexto` con `rumania-noroeste` y las funciones de 7-2-01; `;;; predecir` de unas 10 filas: validez, longitud y tierra de recorridos dibujados en la página, más dos trampas (un recorrido al revés vale lo mismo en un mapa no dirigido; una ciudad que no está da `#f`, no `error`). Escrito (16/12/2026): 14 filas sobre el noroeste, dibujado en la página; trampas: al revés, `(arad bucharest)` ⇒ `#f`, `(sibiu sibiu)` ⇒ `#f`, la longitud de un recorrido inválido ⇒ `error`. |
| 7-2-03 | práctica | Tiempo de viaje | — | ejercicios/capitulo-07/7-2-03-tiempo-de-viaje.scm | 2 | F1, propio. Con velocidades fijas por superficie (asfalto y tierra, dadas en el bloque), las horas de un tramo y de un recorrido como racional exacto, y `tramo-mas-lento` del recorrido. La aritmética exacta de 1.2 deja comparar sin redondeo. 7-5-03 reusa el tiempo como costo. Escrito (16/12/2026): 90 km/h en asfalto y 30 en tierra; `horas-del-tramo`, `velocidad-media`, `horas-del-recorrido` y `tramo-mas-lento` (la menor velocidad media, `(desde hasta velocidad)`); con estas velocidades la ruta más rápida de `arad` a `bucharest` es por `fagaras` (450 km, 20/3 h) y la más corta lleva 103/15 h; 2 alternativas. |
| 7-2-04 | práctica | El tramo más largo y la proporción de tierra | — | ejercicios/capitulo-07/7-2-04-proporcion-de-tierra.scm | 2 | F1, propio. `tramo-mas-largo` del recorrido (como lista `(desde hasta km)`, el primero si hay empate) y `proporcion-de-tierra` (racional exacto; 0 en un recorrido de una ciudad, dicho en el enunciado), con plegados. Escrito (16/12/2026): con `plegar-izquierda`; 2 alternativas (con-plegar-derecha, con-recursion). |
| 7-2-05 | práctica | Un reparto que pasa por todos | — | ejercicios/capitulo-07/7-2-05-reparto.scm | 2 | F1, propio. `pasa-por-todos?` (un recorrido y una lista de ciudades de entrega, con `todos?` y `memq`) y `reparto-valido?`: un recorrido válido que empieza y termina en el depósito y pasa por todas las entregas. Escrito (16/12/2026): `ultimo` de 3-2-10 a cargo del estudiante; 2 alternativas (con-filtrar, sin-orden-superior). |

## 7.3 Todos los caminos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 7-3-caminos | texto | Todos los caminos sin ciclos | — | ejemplos/capitulo-07/7-3-caminos.scm | 2 | Propio. `caminos-sin-ciclos origen destino mapa`, la búsqueda de 4-7-01 (véase L99-P81, catalogado allí) sobre el mapa con datos, con el camino recorrido al revés como argumento y `vecinas` de 7.1; la traza de las primeras extensiones en una tabla; cuántos caminos hay entre dos ciudades de `rumania-noroeste` y de `rumania` (`length`). DOT del árbol de caminos parciales desde una ciudad de `rumania-noroeste`. Escrito (16/12/2026): `caminos-sin-ciclos` con los ayudantes de 4-7-01, `caminos-con-recorrido` y `caminos-desde-lista`; la traza de las primeras llamadas en una tabla y el DOT del árbol de caminos parciales de `arad` a `rimnicu-vilcea`, en la página; de `arad` a `bucharest` hay 10 caminos en `rumania`, y el crecimiento se muestra con la cuenta de una cuadrícula, en la prosa. |
| 7-3-01 | ★ | La ruta más corta por fuerza bruta | — | ejercicios/capitulo-07/7-3-01-fuerza-bruta.scm | 2 | F1, propio. `caminos-con-tope` (`filtrar` los caminos cuya tierra no pasa el tope, con `tierra-del-recorrido` de 7-2-01, dada), `mas-corto` (un plegado; desempate: el primero en el orden de `caminos-sin-ciclos`) y `ruta-por-fuerza-bruta` (la ruta o `#f`). Pruebas con topes 0, intermedios, imposible (`#f`) y enorme, y con origen igual a destino. Esta solución es la referencia de las `PP` de 7-5-01. Escrito (16/12/2026): `mas-corto caminos mapa` recibe una lista no vacía (empate: el que está antes); `caminos-con-tope` se compara como conjunto; 48 pruebas sobre los cuatro mapas; 2 alternativas (con-falso-inicial, con-sort). |
| 7-3-02 | práctica | ¿Cuántos caminos hay? | — | ejercicios/capitulo-07/7-3-02-cuantos-caminos.scm | 1 | Propio. `;;; predecir` con `caminos-sin-ciclos` en el contexto: la cantidad de caminos entre pares de `rumania-noroeste`, de dos submapas de Rumania más grandes y de `rumania` entero (de `arad` a `bucharest`): la cuenta crece rápido con las rutas que cierran ciclos. Una fila `clasificar` sobre por qué la fuerza bruta no escala. Escrito (16/12/2026): 12 filas `predecir` y 4 `clasificar` (verdadera, falsa); los submapas son `rumania-centro` (8 ciudades, 2 ciclos) y `rumania-centro-sur` (con `craiova`, 3 ciclos), dibujados en la práctica: 2, 4, 6 y 10 caminos. |
| 7-3-03 | práctica | Caminos que pasan por una ciudad o la evitan | — | ejercicios/capitulo-07/7-3-03-pasa-por-o-evita.scm | 2 | F18, propio. `pasa-por` y `evita` reciben una ciudad y devuelven un predicado sobre caminos (fábricas de 5.3, sin `?` en el nombre, como `mayor-que`); `caminos-que-cumplen` filtra con cualquiera de ellos y con `y-tambien` (la conjunción de dos predicados). Escrito (16/12/2026): `caminos-que-cumplen predicado origen destino mapa`; los predicados dan `#t` o `#f`; 2 alternativas (con-complemento, con-plegado). |
| 7-3-04 | práctica | Las k rutas más cortas | — | ejercicios/capitulo-07/7-3-04-k-mas-cortas.scm | 2 | F1, propio. `k-mas-cortas origen destino tope k mapa`: los k primeros caminos con tope, ordenados por longitud con `sort` (estable, así que el empate conserva el orden de generación) y `primeros` de listas (3-3-barajado); menos de k si no hay tantos. 7-6-01 lo rehace con un flujo. Escrito (16/12/2026): pide también `ordenados-por-longitud`; `primeros` (3-2-08) dada; 2 alternativas (con-la-longitud-al-lado, eligiendo-de-a-uno). |
| 7-3-05 | práctica | La ruta con menos tierra que no pasa de L km | — | ejercicios/capitulo-07/7-3-05-menos-tierra.scm | 3 | F1, propio. El problema dual: entre los caminos cuya longitud no pasa de L, el de menos tierra (desempate: el más corto, después el primero). Se generaliza `mas-corto` a `mejor-segun` con un comparador (F18 en la parte B). Escrito (16/12/2026): `mejor-segun mejor? l`, `comparador-por medida desempate` (la parte F18) y `ruta-con-menos-tierra origen destino largo mapa`; el desempate se prueba de `arad` a `pitesti` con 600 km; 2 alternativas (con-sort, con-recursion). |

## 7.4 Una búsqueda, dos agendas

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 7-4-dos-busquedas | texto | Profundidad y anchura sobre caminos | — | ejemplos/capitulo-07/7-4-dos-busquedas.scm | 2 | Propio. La agenda de caminos parciales: `ruta-en-profundidad` y `ruta-en-anchura` escritas por separado, con los visitados como argumento y resultado (4-7-profundidad) y la cola pura de 4-7-anchura (véase 61A-LIB-maze, catalogado allí); la única línea que cambia (como 4-7-07: véase P3-1, TEC-EX-26 y TEC-T1-2.8, catalogados allí). La agenda paso a paso, en una tabla de dos columnas, para `rumania-noroeste`. Lleva el recuadro Haskell/ML del capítulo. Escrito (16/12/2026): con `extremo` (el `car` del camino parcial, que va al revés) y `extensiones camino mapa visitadas` (filtra las vecinas ya visitadas), `profundidad-con-agenda`/`ruta-en-profundidad` y `anchura-con-agenda`/`ruta-en-anchura`, la agenda con `car`, `cdr` y `append` como en 4-7-07; de `arad` a `zerind` en el noroeste (3 tramos y 362 km contra 1 tramo y 75 km) y de `rimnicu-vilcea` a `bucharest` en el mapa entero (9 tramos contra 2); en la página, la agenda paso a paso en una tabla de dos columnas, dos DOT del noroeste con las ciudades numeradas en el orden de visita y el recuadro Haskell. |
| 7-4-01 | ★ | La búsqueda genérica | P3-2a, P3-2b, P3-2c | ejercicios/capitulo-07/7-4-01-busqueda-generica.scm | 2 | F1 y F18. De P3-2a: `busqueda` recibe la ciudad de partida, el predicado objetivo, la combinación de la agenda (un procedimiento que recibe los caminos nuevos y la agenda vieja y devuelve la nueva) y el mapa, recuerda los visitados y devuelve el camino o `#f`. De P3-2b y P3-2c: `en-profundidad` y `en-anchura` como combinaciones, y `orden-de-visita` (las ciudades en el orden en que salen de la agenda); en `rumania`, con ciclos, cada ciudad se visita una vez. La red de páginas de MIT se reemplaza por los mapas del proyecto. `PP`: la ruta de la anchura tiene la menor cantidad de tramos (contra `caminos-sin-ciclos` de 7.3, en las pruebas). Escrito (16/12/2026): `en-profundidad`, `en-anchura`, `busqueda inicio objetivo? combinacion mapa` (el objetivo es un predicado sobre la ciudad; la combinación recibe los caminos nuevos y la agenda que quedaba) y `orden-de-visita inicio combinacion mapa`; `extremo` y `extensiones`, dadas; 72 pruebas sobre los cuatro mapas, con la `PP` de la anchura y tres combinaciones ajenas (las vecinas al revés y la agenda ordenada por kilómetros, la de 7.5, que da la ruta de 418 km); 2 alternativas (una-sola-exploracion, sin-filtrar-al-extender). |
| 7-4-02 | práctica | ¿Qué ruta da cada búsqueda? | — | ejercicios/capitulo-07/7-4-02-que-ruta-da.scm | 1 | Propio. `;;; contexto` con `busqueda` y las dos combinaciones; `;;; predecir` el orden de visita y la ruta de cada una sobre un mapa dibujado (como 4-7-04); `;;; clasificar` frases («la anchura da la de menos tramos», «la profundidad da la más corta en km»…) con «verdadera» y «falsa». Escrito (16/12/2026): 14 filas `predecir` sobre `rumania-noroeste`, `rumania-centro` (el de 7-3-02, dibujado en la práctica) y `rumania`, una con un objetivo que cumplen dos ciudades; 7 filas `clasificar` (verdadera, falsa). |
| 7-4-03 | práctica | Otra red: páginas y palabras | P3-6a, P3-6b, P3-6c | ejercicios/capitulo-07/7-4-03-paginas-y-palabras.scm | 2 | F1. La búsqueda genérica de 7-4-01 sobre otra red: páginas propias que se enlazan (una tabla de 3.9 de enlaces) y una tabla de palabras por página. P3-6a: la primera página, en anchura, que contiene una palabra; P3-6b: todas las páginas alcanzables que la contienen (recorrer toda la red con un objetivo que nunca se cumple y filtrar el orden de visita); P3-6c: comparar con el índice palabra → páginas de 5-6-22 (véase P3-5a–d, catalogados allí): una tabla `clasificar` sobre cuándo conviene cada uno. Sin índice mutable. Escrito (16/12/2026): el sitio de una biblioteca de barrio (14 páginas, dos inalcanzables desde `inicio`; enlaces con dirección) y su tabla de textos; `busqueda` y `orden-de-visita` se dan sin cambios y solo cambia la barrera `vecinas`; `menciona?`, `camino-a-la-palabra` (P3-6a, con el camino de enlaces) y `paginas-con` (P3-6b); la tabla `clasificar` de P3-6c tiene 5 filas (la búsqueda, el índice); 33 pruebas con un segundo sitio oculto; 1 alternativa (con-fabrica-de-predicados). |
| 7-4-04 | práctica | La mejor primero | — | ejercicios/capitulo-07/7-4-04-la-mejor-primero.scm | 2 | F1, propio. Lo que anuncia la 5.9: la agenda ordenada por una estimación de cuánto falta (la distancia en línea recta de cada ciudad a `bucharest`, la de AIMA, fig. 3.16, también en aima-python, dada en el bloque como dato de una observación optativa). `por-estimacion` es otra combinación para `busqueda`; una fila `predecir` muestra que desde `arad` encuentra la ruta por `fagaras` (450 km) y no la más corta (418 km), como en el libro. Sin A*: sumar lo recorrido y la estimación queda nombrado en la solución, no se pide. Escrito (16/12/2026): `estimacion camino estimaciones`, `por-estimacion estimaciones` (una fábrica de combinaciones, F18; empate: los nuevos antes) y `ruta-mejor-primero origen destino estimaciones mapa`; la tabla `linea-recta-a-bucharest`, `(ciudad . km)`, comprobada en aima-python (`f2b817e`); las pruebas ocultas usan además las distancias a `arad` calculadas con las posiciones de aima-python (dato del curso); 8 filas `predecir` (450 km por `fagaras` desde `arad`, 461 desde `oradea`, y la más corta desde `lugoj`); 1 alternativa (insertando-en-orden); A\* queda nombrado en la solución. |
| 7-4-05 | práctica | Profundidad con límite | — | ejercicios/capitulo-07/7-4-05-profundidad-con-limite.scm | 3 | F1 y F13, propio. La profundidad que no extiende caminos de más de n tramos, y la profundización iterativa (n = 0, 1, 2… hasta encontrar): encuentra la ruta de menos tramos con la agenda de la profundidad. `F13`: cuántos caminos saca de la agenda cada búsqueda en `rumania`, como lista de números. Escrito (16/12/2026): sin la lista de visitadas de `busqueda` (con ella, de `rimnicu-vilcea` a `bucharest` con límite 2 se pierde la ruta; la solución lo muestra): `extensiones-sin-ciclos`, `exploracion-con-limite` (el par `(ruta . sacados)`), `ruta-por-profundizacion` y `sacados-por-profundizacion` (la lista de caminos sacados por cada límite: `(1 4 9 4)` de `arad` a `bucharest`); 58 pruebas; 1 alternativa (todos-los-intentos). |
| 7-4-06 | práctica | Problemas que se parten: grafos Y/O | DP-ej-grafo-y-o | ejercicios/capitulo-07/7-4-06-grafos-y-o.scm | 3 | F1. Llega del capítulo 8 (su tabla «Fuera»: el banco lo ubicaba en `I 8` porque *Drawing Programs* lo trae junto a la base de datos; desde el 15/12/2026 dice `I 7`). Un problema se resuelve con todos sus subproblemas (nodo Y) o con uno cualquiera (nodo O); el grafo, una tabla de 3.9 de nodo a `(y hijo …)` u `(o hijo …)`, con hojas resueltas dadas. `resoluble?` (con `todos?` y `alguno?` de 5.4) y `plan-de-solucion` (el árbol de subproblemas elegidos, o `#f`), recorrido en profundidad: un nodo Y pone todos sus hijos en la agenda a la vez. Datos propios (armar una mesa: conseguir madera y herrajes, o comprarla hecha). Supone 4.4 para el árbol del plan. Escrito (16/12/2026): el grafo `taller`, una tabla `(problema tipo hijo …)` con la barrera `conector`, `conector-tipo` y `conector-hijos`, y la lista `a-mano`; `resoluble?`, `plan-de-solucion` (árbol n-ario de 4.4; un nodo O tiene un solo hijo, el plan del primer hijo resoluble) e `insumos-del-plan` (las hojas); la solución principal es la recursión con `todos?` y `alguno?`, y la agenda en la que un nodo Y pone todos sus hijos a la vez es la alternativa con-agenda; un segundo grafo oculto (un viaje); 38 pruebas; 2 alternativas (con-agenda, elegir-y-despues-armar). |

## 7.5 La ruta más corta con tope de tierra

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 7-5-agenda-ordenada | texto | La agenda ordenada por longitud | — | ejemplos/capitulo-07/7-5-agenda-ordenada.scm | 2 | Propio. `por-longitud`, la combinación que ordena la agenda con `sort` y un comparador de longitudes (5.3); con ella, `busqueda` da la ruta más corta sin tope (la agenda paso a paso en una tabla). El contraejemplo de los visitados: en `rumania-noroeste`, el camino más corto a una ciudad intermedia tiene demasiada tierra, y descartar esa ciudad cuando lo alcanza otro camino pierde la única ruta válida; por eso, con tope, solo se descartan los ciclos del propio camino. Nombra la búsqueda de costo uniforme y, en una nota, a Dijkstra. Escrito (17/12/2026): `por-longitud mapa` (fábrica; `sort` de `(append agenda nuevos)` por `longitud-del-recorrido`, que mide igual el camino al revés) con la `busqueda` de 7.4 sin tocarla: de `arad` a `rimnicu-vilcea` en el noroeste, `(arad sibiu rimnicu-vilcea)`, y de `arad` a `bucharest` la de 418 km (la anchura da la de 450); las piezas del contraejemplo (el primer camino a `sibiu` es el directo, con 50 de tierra; por `zerind` y `oradea`, 25; con tope 60 la ruta es la de 377 km y 55 de tierra) y `extensiones-sin-ciclos` (de 7-4-05). En la página: tres tablas de la agenda paso a paso (sin tope; tope 60 con visitadas, que da `#f`; tope 60 sin visitadas), la búsqueda de costo uniforme, Dijkstra en un recuadro, el error silencioso en el mapa entero (tope 60: 733 km en lugar de 607) y el DOT de `rumania` con las dos rutas (418 en naranja, 607 en azul). |
| 7-5-01 | ★ | La ruta más corta con tope de tierra | FRSF-guia2-ej33 | ejercicios/capitulo-07/7-5-01-ruta-mas-corta.scm | 3 | F1 y `PP`. La función principal de la Guía 2 de FRSF, con el mapa de Rumania en lugar de los datos de la guía: `ruta-mas-corta origen destino tope mapa` (la ruta o `#f`), con `busqueda` de 7-4-01 y una combinación nueva que descarta los caminos que pasan el tope y ordena por longitud; `informe-de-ruta`, `(ruta km tierra)` o `#f`. Pruebas por propiedad sobre los cuatro mapas con varios topes: recorrido válido (7-2-01), extremos correctos, tierra dentro del tope, longitud igual a la de `ruta-por-fuerza-bruta` (7-3-01, definida en `;;; pruebas`), y `#f` exactamente cuando la fuerza bruta da `#f`. Lo que Verificar no ve: que la búsqueda no genere todos los caminos (lo cuenta 7-5-04). Escrito (17/12/2026): cuatro funciones, `por-longitud-con-tope tope mapa` (F18: filtra los nuevos con `<=` y ordena con `por-longitud`), `busqueda-sin-ciclos inicio objetivo? combinacion mapa` (la variante de `busqueda` sin visitadas, con `extensiones-sin-ciclos`, que pide la decisión de 7.4 en `plan/parte-1.md`; `busqueda` no se toca), `ruta-mas-corta` e `informe-de-ruta`; la solución guiada muestra la versión intermedia con `busqueda` que falla; 80 pruebas, 32 `PP` contra la fuerza bruta de 7.3 en los cuatro mapas con topes de 0 a 1000 (22 en los mapas chicos, que corren la fuerza bruta en la prueba; 10 en los grandes, con su longitud calculada antes y escrita como literal; 7 de ellas fallan con la lista de visitadas); 2 alternativas (insertando-en-orden, sin-ciclos-al-sacar). |
| 7-5-02 | práctica | ¿Qué cambia con el tope? | — | ejercicios/capitulo-07/7-5-02-que-cambia-con-el-tope.scm | 1 | Propio. `;;; contexto` con `rumania` y `ruta-mas-corta`; `;;; predecir` la ruta y su informe con varios topes, de 0 a uno que no restringe, entre `arad` y `bucharest` (la ruta se alarga a medida que el tope baja, hasta `#f`); `;;; clasificar` si la longitud puede bajar cuando el tope baja («nunca», «a veces»). Es la práctica sugerida de la sección (15 min). Escrito (17/12/2026): 14 filas `predecir` (la escalera de `arad` a `bucharest`: 418/100, 450/75, 607/50, 733/25 y `#f` por debajo de 25; tope 0; el sentido inverso; el contraejemplo del noroeste; y `ruta-con-visitadas`, la versión que pierde rutas, en el contexto) y 7 `clasificar` con «siempre», «a veces» y «nunca» (la fila decía «nunca» y «a veces»). |
| 7-5-03 | práctica | La ruta más rápida | — | ejercicios/capitulo-07/7-5-03-ruta-mas-rapida.scm | 2 | F18, propio. `ruta-de-menor-costo costo`: una fábrica que recibe la función de costo de un tramo y devuelve la búsqueda; con el largo da 7-5-01 sin tope, con el tiempo de 7-2-03 da la ruta más rápida, que puede ser más larga. Pruebas sobre `rumania` con los dos costos. Escrito (17/12/2026): `costo-del-recorrido costo recorrido mapa`, `ruta-de-menor-costo costo` (F18: devuelve la búsqueda del origen, el destino y el mapa, con `busqueda` y una combinación `por-costo`) y `ruta-mas-rapida`; velocidades y `horas-del-tramo` dadas de 7-2-03; de `arad` a `bucharest` la más rápida es la de `fagaras` (20/3 h), y de `arad` a `craiova` la del sur (494 km, 262/45 h) contra la más corta de 366 km; 78 pruebas, `PP` con cuatro costos (largo, horas, tierra, tramos) en los cuatro mapas; 1 alternativa (mezclando). |
| 7-5-04 | práctica | Cuánto trabajo ahorra la agenda | — | ejercicios/capitulo-07/7-5-04-cuanto-trabajo.scm | 3 | F13 y F1, propio. Versiones contadas de `ruta-por-fuerza-bruta` y de `ruta-mas-corta` que devuelven `(ruta . caminos-generados)`; después, la poda por dominancia: se descarta un camino parcial si otro ya llegó a la misma ciudad con menos km y menos tierra a la vez. Las pruebas comparan las rutas con 7-5-01 (`PP`) y piden que la versión podada genere menos caminos en `rumania`. Escrito (17/12/2026): `fuerza-bruta-contada`, `ruta-mas-corta-contada` y `ruta-mas-corta-podada`, que dan `(ruta . generados)`; generados: los nodos del árbol de caminos parciales de 7.3, o el camino inicial más cada extensión sin ciclos (pase o no el tope); la poda descarta al sacar un camino si ya se extendió otro con el mismo extremo y km y tierra menores o iguales; de `arad` a `bucharest`, 62, 26 y 25; de `timisoara` a `neamt`, 180, 136 y 52; 50 pruebas, una llamada por función y caso, que compara la ruta (longitud de la fuerza bruta, literal) y la cuenta exacta; de `timisoara` a `neamt` solo la fuerza bruta y la podada, porque la búsqueda sin poda tarda 2 s en Hoot; 1 alternativa (en-una-sola-pasada). |
| 7-5-05 | práctica | Una ruta con paradas | — | ejercicios/capitulo-07/7-5-05-ruta-con-paradas.scm | 2 | F1, propio. `ruta-con-paradas`: pasar por una lista de ciudades en orden, uniendo las rutas más cortas de cada tramo (sin tope, `ruta-mas-corta` con un tope enorme) sin repetir las ciudades de unión; `#f` si algún tramo no tiene ruta. La solución dice por qué un tope de tierra total no se reparte así (cada tramo elegiría sin ver los otros). Escrito (17/12/2026): `ruta-sin-tope` (`busqueda` con `por-longitud`) y `ruta-con-paradas paradas mapa`; `(arad craiova bucharest)` da 605 km; la solución muestra por qué el tope total no se reparte (con 50 de tierra pasando por `sibiu`, el primer tramo directo gasta todo; por `zerind` y `oradea` quedan 25 para `fagaras`: 607 km); 27 pruebas con `PP` de paradas en orden y suma de tramos (fuerza bruta en los mapas chicos; sumas literales en los grandes); 1 alternativa (con-tope-enorme, con `tierra-del-mapa`). |

## 7.6 Un flujo de caminos ordenados por longitud (optativa)

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 7-6-flujo-de-caminos | texto | Los caminos, en orden de longitud | — | ejemplos/capitulo-07/7-6-flujo-de-caminos.scm | 2 | Propio. `caminos-por-longitud origen mapa`: un auxiliar recibe la agenda ordenada y devuelve `(cons camino (delay …))` con el primer camino y la agenda que sigue (6.3, sin macros); `(primeros 5 …)` desde una ciudad de `rumania-noroeste`; la ruta de 7.5 como `(cabeza (filtrar-flujo … ))` con el destino y el tope. `cabeza`, `cola`, `primeros` y `filtrar-flujo` de 6.3. Escrito (17/12/2026): `caminos-de-la-agenda agenda mapa` (auxiliar: `'()` con la agenda vacía, o el primer camino dado vuelta y la promesa del flujo de la agenda que sigue, con `extensiones-sin-ciclos` y `por-longitud` sin cambios) y `caminos-por-longitud`; el flujo se acaba (`'()`, el flujo vacío de 6-3-27): desde `arad` en el noroeste, 10 caminos de 0 a 377 km; `primeros` de 6.3 con dos cambios (da los que hay si el flujo se acaba, y no fuerza la cola después del último pedido); con el `filtrar-flujo` de 6-3-07: la ruta de 7.5 con tope 60 en el noroeste, las tres más cortas de `arad` a `bucharest` (418, 450, 575), y el `error` de ese filtro cuando no hay ruta (`arad`→`oradea`, tope 10), que arregla 7-6-01. En la página: el DOT del noroeste en la actividad, la tabla del flujo paso a paso, lo que cuesta (la primera ruta es el par 18 de 172 y arma 26 caminos, como 7.5; las diez, hasta el par 143; la fuerza bruta, 62), el recuadro `haskell` (lista perezosa con `sortOn`, sin `delay`; en ML, `fn () =>`) y el flujo de recorridos que no se acaba. |
| 7-6-01 | práctica | Las rutas, en orden | — | ejercicios/capitulo-07/7-6-01-rutas-en-orden.scm | 2 | F1 y `PP`, propio. La línea principal de la etapa: `caminos-por-longitud` escrita por el estudiante, y `rutas-en-orden origen destino tope mapa` (el flujo filtrado); `(primeros k …)` da lo mismo que 7-3-04. Pruebas: las longitudes de `(primeros n …)` no decrecen; la primera ruta coincide con 7-5-01 en los cuatro mapas. Las filas nunca piden un flujo entero, siempre `(primeros n f)`. El `primeros` de flujos (6.3) tiene el mismo nombre que el de listas de 7-3-04: el bloque carga solo el de flujos, y las pruebas escriben las rutas esperadas. Es la práctica sugerida de la etapa (50 min). Escrito (17/12/2026): el ejemplo ya escribe `caminos-por-longitud`, así que el bloque la da y el ejercicio pide A `filtrar-flujo` que sirve con un flujo que se acaba (el de 6-3-07 da `error` al final), B `rutas-en-orden`, C `k-mas-cortas` (nombre, argumentos y respuestas de 7-3-04) y D `ruta-mas-corta` (la de 7-5-01, `#f` con el flujo vacío); 56 pruebas: A con flujos finitos, infinitos y colas que dividen por cero; B `PP` (recorrido válido, sin ciclos, extremos, tope, longitudes literales en orden); C las de 7-3-04 salvo «las diez», «50 5» y «tope 0» en `rumania`, que recorren el flujo entero (2 s en Hoot cada una), reemplazadas por casos del noroeste; D `PP` con km literal en los cuatro mapas (`#f` solo en el noroeste y el este); 2 alternativas (desde-el-que-cumple, con-el-tope-al-generar). |
| 7-6-02 | práctica | Un flujo que no se acaba | — | ejercicios/capitulo-07/7-6-02-flujo-sin-fin.scm | 2 | Propio. Los recorridos que pueden repetir ciudades (sin el control de ciclos), en orden de longitud: un flujo infinito aun en un mapa finito. F1 `recorridos-por-longitud`; `;;; predecir` con `(primeros n …)`, una fila `promesa` (la cola de un flujo) y una `no-termina` (buscar en el flujo un recorrido a una ciudad aislada de `rumania-este`). Escrito (17/12/2026): A `extensiones-con-ciclos` y B `recorridos-de-la-agenda` y `recorridos-por-longitud`; 19 pruebas `PP` (longitudes literales en orden, recorridos válidos, distintos, del origen; el flujo de `giurgiu` es `((giurgiu))`; un mapa con un largo que no es número, para ver que no mide antes de tiempo); 2 alternativas (con-la-extension-como-argumento, insertando-en-orden); 11 filas `predecir` (una `promesa`, una `error`, una `no-termina`: buscar `giurgiu` desde `urziceni` en los recorridos, contra `()` en los caminos). |

## Fuera del capítulo 7

Ninguna fuente destinada al capítulo 7 sale de él: las seis de los bancos y `FRSF-guia2-ej33` están
en las tablas de arriba, y llega una del capítulo 8 (`DP-ej-grafo-y-o`, en 7-4-06). Las fuentes de la sección 5.A de `cursos-anteriores.md` que ya cataloga el
capítulo 4 (`MIT-P3-1`, `TEC-EX-26`, `HtDP2e-mp-29.1`, `61A-LIB-maze`, `FRSF-parcial-1C2023-ej4`,
L-99 P81 y P87) y el índice de páginas `P3-5a`–`d` (5-6-22) se citan con «véase».

| fuente | motivo | destino |
|---|---|---|

## Correcciones a los bancos

Aplicadas el 15 de diciembre de 2026 (y, a pedido del autor, un banco nuevo: `aima.md`, con `AIMA-3-rumania` en `I 7`, acreditado en 7-1-mapa).

- `mit-6001.md`, `P3-2a`: el «duplicado de» dice `P87`, que es el recorrido en profundidad de L-99
  (4-7-profundidad); la búsqueda genérica con la agenda como parámetro no tiene duplicado. Proponer
  «afín a P87 (4.7)». **Aplicado (15/12/2026).**
- `mit-6001.md`, `P3-6a`–`c`: la ubicación `I 7` es correcta; agregar en la descripción que se
  hacen sobre la búsqueda genérica de `P3-2a` (hoy no lo dice) y que el índice de `P3-5` está en
  5-6-22. **Aplicado (15/12/2026).**
- `cursos-anteriores.md`, sección 4.7 (tabla): la fila «Búsqueda genérica: el orden en que se arma
  la agenda decide…» (ejemplo, `MIT-P3-1`, `P3-2a`, `P3-2b`) quedó repartida entre 4-7-07 (la línea
  que cambia) y el ★ 7-4-01 (la función genérica). Anotarlo en esa fila. **Aplicado (15/12/2026)**, en la columna «Adaptación» de esa fila.

## Cambios propuestos al plan

Aplicados el 15 de diciembre de 2026 en `plan/parte-1.md` (los valores por omisión, en «Decisiones pendientes de confirmar», Capítulos 7 a 10).

1. **Tabla «Capítulos 7 a 10», fila del 7.** Agregar «5.1–5.3» a «Supone», o decir que cada
   «Supone» incluye lo que suponen esas secciones: la búsqueda genérica recibe procedimientos y
   `sort` recibe un comparador (5.3). La parte optativa supone 6.2 y 6.3, no solo 6.3. **Aplicado (15/12/2026):** la fila dice «3.9, 4.1, 4.7, 5.1–5.6 (6.2 y 6.3 para lo opcional)», y el párrafo previo, que cada «Supone» incluye lo que suponen esas secciones.
2. **Etapas del 7:** 7.1 el mapa, 7.2 recorridos, 7.3 todos los caminos (fuerza bruta), 7.4 una
   búsqueda y dos agendas, 7.5 la ruta más corta con tope, 7.6 optativa (flujo). El «Contenido» de la
   tabla puede citarlas. **Aplicado (15/12/2026)**, en la lista «Etapas» debajo de la tabla.
3. **Presupuesto de los proyectos** (los cuatro capítulos): el núcleo, de 7 a 8 h, ocupa el lugar
   de la práctica sugerida de las semanas 5 y 6; la etapa optativa suma 1 a 2 h; la práctica del
   capítulo queda fuera de las 11 h. Agregarlo a «Presupuesto de tiempo por capítulo». **Aplicado (15/12/2026)**, en «Presupuesto de tiempo por capítulo» y en «Decisiones», «Proyectos».
4. **Roles en los capítulos de proyecto:** un ★ es una etapa del proyecto (varias funciones con
   Verificar), y una etapa optativa no tiene ★, como la 3.10. Agregarlo a «Decisiones». **Aplicado (15/12/2026)**, en «Decisiones», «Proyectos».
5. **Formato `PP` (prueba por propiedad):** las pruebas ocultas definen una solución de referencia
   (la fuerza bruta de 7.3) y comparan propiedades del resultado. No necesita herramienta: es Scheme
   en `;;; pruebas`. Nombrarlo en «Decisiones» junto a los formatos de `cursos-anteriores.md`,
   sección 3. **Aplicado (15/12/2026)**, en «Decisiones», «Proyectos».
6. **El mapa de Rumania de AIMA** (decisión del autor, 15/12/2026, en lugar del valor por omisión
   de este borrador, pueblos inventados): ver «Datos». **Aplicado (15/12/2026)** en «Decisiones»,
   «Licencia» (la excepción deliberada a los datos nuevos), en la fila del 7 de la tabla, en la
   primera viñeta de «Decisiones pendientes de confirmar», Capítulos 7 a 10, en el banco nuevo
   `aima.md` y en `plan/bibliografia.md`.
