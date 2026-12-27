# Catálogo del capítulo 9 — Un reductor del cálculo lambda (borrador)

Este archivo planea el proyecto del capítulo 9 y decide, para cada ítem fuente destinado al
capítulo, en qué ítem del curso se convierte. Es la entrada de quienes escriban las secciones (una
etapa del proyecto por sección). Lleva el prefijo `borrador-` para que `make catalogo` no lo haga
cumplir hasta que el capítulo esté escrito; después se renombra a `capitulo-09.md`.

**Fuentes.** Las filas de `plan/banco-de-ejercicios/*.md` cuya ubicación empieza con `I 9` o `I-9`
(37, de siete inventarios: `articulos-enfoque`, `berkeley-cs61a-cs3`, `calculo-lambda-tutoriales`,
`felleisen-flatt-pllc`, `htdp-indiana`, `maclennan` y `mit-6001`), las filas «Fuera» del catálogo
del capítulo 6 que mandan aquí (cinco filas, con 17 de esos mismos ids), y el material de FRSF de
[cursos-anteriores.md](../cursos-anteriores.md), sección 5.D (`FRSF-guia1-ej1`–`ej6`,
`FRSF-lambda-sust` y el Ej. 2 de los parciales, ids que `make catalogo` no exige).
[L-99](../l-99.md) no asigna ningún problema a este capítulo. Lo que el capítulo 6 ya hizo con
términos se cita con «véase» y no se vuelve a acreditar: la interfaz de los términos (6-4-06), su
escritura en la notación de la cátedra (`texto-del-termino`, 6-4-terminos), las variables de un
término (6-4-08), los índices de De Bruijn (6-4-20), la α-equivalencia (6-4-21) y el grafo de
reducción a mano (6-5-06). Las máquinas CC, SCC, CK y CEK de *Programming Languages and Lambda
Calculi* (cap. 7; la fila de resumen de `felleisen-flatt-pllc.md` las ubicaba «I 9, I 10, IV»; desde el 15/12/2026 dice `IV`) no
tienen id en el extracto y van a la Parte IV, como decide `plan/parte-1.md`.

**Roles.**

- `texto`: ejemplo trabajado en `seccion-9-M.md`, explicado a fondo (qué calcula, cada forma nueva,
  una reducción paso a paso, variaciones). Archivo `ejemplos/capitulo-09/9-M-<nombre>.scm`, con
  `; ⇒ v` después de cada forma.
- `★`: una etapa del proyecto, en `seccion-9-M.md`: las funciones que el reductor necesita, con
  Verificar. Hacer los ★ de 9.1 a 9.6 es hacer el proyecto.
- `práctica`: variaciones y ampliaciones de la etapa, en `practica-9-M.md`, por dificultad. No
  hacen falta para seguir.
- Las etapas optativas (9.7 y 9.8) no tienen ★, como la 3.10: su línea principal es práctica.

**Ids y archivos.** Los ejemplos se llaman `9-M-<nombre>`; los ejercicios, `9-M-KK`, primero los ★
y después la práctica de dificultad (1) a (3), con archivo
`ejercicios/capitulo-09/9-M-KK-<nombre>.scm`. Páginas en
`docs/parte-1/capitulo-09-un-reductor-del-calculo-lambda/`. Nombres en castellano, kebab-case y
ASCII.

**Columnas.** `fuentes` lista todos los ids fundidos en el ítem, el principal primero; «—» marca un
ítem propio, sin fuente. Las `notas` dicen la adaptación, lo que el ítem supone y el **formato de
respuesta**: `F1` (escribir una definición, el formato por omisión), `F7` (encontrar el error),
`F15` (dos representaciones, las mismas pruebas), `F18` (una función que devuelve una función),
`predecir`, `clasificar`, `escribir` (las tablas de filas, nunca `respuesta-N`; con
`; comparar: alfa` o `; comparar: beta` cuando la respuesta es un término), `PP` (**prueba por
propiedad**: las pruebas ocultas definen una solución de referencia y comparan con ella, o
comprueban una propiedad del resultado), y los formatos 4 y 5 de `cursos-anteriores.md`, sección 3
(analizar un término; sustitución con reglas), que aquí son funciones con `F1`.

**Conteos.** 37 ids fuente de los bancos (todos los del extracto, ninguno de L-99), más seis de
FRSF (`FRSF-guia1-ej1`, `ej2`, `ej4`, `ej5`, `ej6` y `FRSF-lambda-sust`); todos en filas del
catálogo, ninguno fuera. 44 ítems del curso: 9 ejemplos `texto`, 8 ★ y 27 de práctica. Las dos
etapas optativas reciben 18 de los 37 ids: las filas de TAPL sobre términos sin nombres y las del
evaluador por sustitución de CS61A y de Felleisen y Flatt.

| Sección | texto | ★ | práctica | ids fuente |
|---|---|---|---|---|
| 9.1 Leer la notación de la cátedra | 1 | 2 | 3 | 1 |
| 9.2 Libres y ligadas | 1 | 1 | 3 | 8 |
| 9.3 Sustitución sin captura | 1 | 1 | 3 | 2 |
| 9.4 Redex y un paso en cada orden | 1 | 2 | 3 | 5 |
| 9.5 La forma normal con un tope | 2 | 1 | 4 | 2 |
| 9.6 El grafo de reducción | 1 | 1 | 3 | 1 |
| 9.7 Términos sin nombres (optativa) | 1 | 0 | 3 | 8 |
| 9.8 Un evaluador con primitivas (optativa) | 1 | 0 | 5 | 10 |
| **Total** | **9** | **8** | **27** | **37** |

## Plan de secciones

### El capítulo en una página

- **Qué es.** El proyecto de los términos como datos. Un reductor del cálculo lambda en Scheme:
  lee un término escrito en la notación de la cátedra, encuentra sus variables libres y ligadas y
  sus redex, sustituye sin capturar variables, da un paso β en orden normal o en orden aplicativo,
  llega a la forma normal con un tope de pasos (o responde `sin-forma-normal`) y arma el grafo de
  reducción de un término chico. Es lo que las secciones 6.4 a 6.7 hicieron a mano, hecho por un
  programa: el Ej. 2 de los parciales de FRSF (válido, redex, tabla de libres y ligadas, forma
  normal paso a paso con la estrategia) queda resuelto por funciones.
- **Lo que prometieron los capítulos 5 y 6.** La 5.9 y la portada del capítulo 5: leer la
  notación de la cátedra, variables libres y redex, sustitución sin captura, orden normal y orden
  aplicativo con un tope de pasos, el grafo de reducción de un término chico. La portada del 6
  («Temas que se retoman») y la 6.7 («Lo que viene»): los numerales de Church como datos de
  prueba; el orden normal como estrategia principal, con la traza de cada paso; y
  $((\mathsf{Y}\;F)\;3)$ llevado hasta su valor sin imitar nada a mano. Se cumple dos veces: con
  numerales y booleanos codificados en 9.5 (núcleo), y con números y primitivas en 9.8 (optativa).
- **Supone.** La sección 4.5 (listas anidadas como árboles: recorrer un término es recorrer una
  S-expresión), el capítulo 5 (funciones como argumento para la estrategia, `filtrar`, plegados, la
  lista de éxitos de 5.9 para el lector) y las secciones 6.4 a 6.7 (la notación, las seis reglas de
  sustitución, la regla β, las estrategias, las codificaciones y Y), con lo que suponen (capítulos
  1 a 3; la 3.8 para los conjuntos de variables). No supone 6.1 a 6.3 ni 6.8: quien eligió este
  proyecto pudo leer 6.4–6.7 antes que el resto del capítulo 6, como dice la portada del 5. Los
  caracteres y las cadenas del lector son los de 1.2 y 1.9 (`string->list`, `char-alphabetic?`).
- **Etapas.** 9.1 leer la notación de la cátedra; 9.2 libres y ligadas; 9.3 sustitución sin
  captura; 9.4 redex y un paso en cada orden; 9.5 la forma normal con un tope; 9.6 el grafo de
  reducción; 9.7 (optativa) términos sin nombres; 9.8 (optativa) un evaluador por sustitución con
  primitivas. Cada etapa usa las anteriores, y su archivo las trae hechas.
- **Datos.** Tres colecciones de términos, todos con símbolos en minúscula (R5RS pliega
  mayúsculas: los términos con nombre del texto, $\mathsf{SUMA}$, $\mathsf{Y}$, se escriben en
  Scheme como `(define suma '(λ m …))`): `terminos-de-catedra` (los términos chicos del texto, al
  estilo del Ej. 2: dos o tres redex, alguno con captura), `terminos-codificados` (los booleanos,
  pares y numerales de 6.6, $\Omega$, $\mathsf{Y}$, la fábrica autoaplicada de 6.7: los de los ★) y
  `terminos-ocultos` (solo en `;;; pruebas`: nombres con cifras al final, `x1`, `y2`, que ponen a
  prueba la elección del nombre nuevo, anidamientos profundos y un término que crece en cada paso).
- **Representación.** La de 6.4 y la interfaz del ejercicio 6-4-06: una variable es un símbolo
  distinto de `λ`, una abstracción es `(λ x M)` y una aplicación es `(M N)`, con `variable?`,
  `abstraccion?`, `aplicacion?`, `parametro-de`, `cuerpo-de`, `operador-de`, `operando-de`,
  `crea-variable`, `nombre-de-variable`, `crea-abstraccion`, `crea-aplicacion` y `termino?`. El
  núcleo trabaja con aplicaciones binarias y solo variables, como 6-4-06; las constantes numéricas
  y la aplicación currificada `(M N1 N2 …)`, que también lee `beta.ts`, entran en la práctica
  9-5-05 y en la etapa 9.8.
- **El reductor y Verificar (`src/core/predict/beta.ts`).** El plan decía que el reductor de este
  capítulo sería el motor con que Verificar comprueba los ejercicios de reducción de 6.4–6.7. No fue
  así: ese motor ya existe, en TypeScript (`beta.ts` y `alpha.ts`, las tablas `; comparar: alfa` y
  `; comparar: beta`), y corre en el navegador sin Scheme. El capítulo 9 escribe en Scheme **la
  misma especificación**, para que sus resultados coincidan letra por letra con lo que esas tablas
  aceptan:
  - orden normal: el redex de más afuera a la izquierda primero;
  - sustitución sin captura: si una λ de $M$ capturaría una variable libre de $N$, se renombra
    antes, con el primero de `x1`, `x2`, … (a partir del nombre de la λ sin sus cifras finales) que
    no esté libre ni en $N$ ni en el cuerpo ni sea la variable sustituida;
  - un tope de trabajo: 1000 pasos (`MAX_STEPS`) y 2000 nodos (`MAX_SIZE`); el núcleo pide el tope
    de pasos como argumento y la práctica 9-5-05 agrega el de tamaño;
  - los números son constantes, sin regla δ (solo en 9-5-05; la regla δ es de 9.8).

  Las pruebas ocultas de cada etapa usan una copia de la solución de referencia en Scheme, y las
  tablas de términos de la práctica usan `beta.ts` con `; comparar: beta`. Una prueba de contrato
  que corra la referencia en Scheme (en Hoot) contra `beta.ts` sobre los mismos términos queda como
  propuesta de infraestructura (ver «Cambios propuestos al plan»).
- **Etapas encadenadas.** Cada bloque es autocontenido, así que el `propuesto` de la etapa k trae,
  marcadas con un comentario «de la etapa j, dada», las funciones de las etapas anteriores que usa,
  en su versión de referencia (y la interfaz de 6-4-06): quien no terminó una etapa sigue igual, y
  quien prefiere la suya la pega encima.
- **Cómo verifica.** Pruebas fijas sobre `terminos-de-catedra` y `terminos-codificados`, y las
  mismas preguntas sobre `terminos-ocultos`, definidos solo en `;;; pruebas`. Donde la respuesta es
  un término con nombres que el enunciado no fija, las pruebas comparan con `alfa-equivalentes?`
  (6-4-21, copiada en `;;; pruebas`). Donde el resultado es una reducción entera (formato 4d), `PP`:
  cada término sale del anterior por exactamente un paso de la estrategia pedida, y el último no
  tiene redex. El lector se prueba con `PP` de ida y vuelta: `termino-de-texto` aplicado a
  `texto-del-termino` de un término devuelve el término.
- **Recuadro «La misma idea en Haskell / ML»** (uno, en 9.2): los términos como tipo de datos
  (`data Termino = Var String | Abs String Termino | Apl Termino Termino`), las libres por
  coincidencia de patrones, y el mismo reductor en pocas ecuaciones; dice que el tipo hace
  imposible un término mal formado, lo que en Scheme comprueba `termino?`.

### Presupuesto

El proyecto se elige en la semana 5 y sigue en la 6 (decisión «Semana 6» de `plan/parte-1.md`).
**Propuesta:** el núcleo (9.1 a 9.6) lleva unas **7 h 50**, que ocupan el lugar de la práctica
sugerida de esas dos semanas (4 h cada una), así que la semana de quien hace el proyecto sigue en
11 h ± 1; las etapas optativas suman 1 h 15 (9.7) y 1 h 45 (9.8). La práctica de este capítulo
queda fuera del presupuesto. Como el proyecto supone 6.4–6.7, quien lo elija en la semana 5 lee
esas secciones antes (la portada del capítulo 5 ya lo dice).

| Sección | Lectura | ★ | Práctica sugerida | Total |
|---|---|---|---|---|
| 9.1 Leer la notación de la cátedra | 20 min | 1 h 20 (2) | — | 1 h 40 |
| 9.2 Libres y ligadas | 20 min | 45 min (1) | — | 1 h 05 |
| 9.3 Sustitución sin captura | 20 min | 50 min (1) | — | 1 h 10 |
| 9.4 Redex y un paso | 25 min | 1 h 15 (2) | — | 1 h 40 |
| 9.5 La forma normal con un tope | 25 min | 50 min (1) | — | 1 h 15 |
| 9.6 El grafo de reducción | 15 min | 45 min (1) | — | 1 h |
| **Núcleo** | **2 h 05** | **5 h 45 (8)** | **—** | **7 h 50** |
| 9.7 Términos sin nombres (optativa) | 20 min | — | 55 min (9-7-01 y 9-7-02) | 1 h 15 |
| 9.8 Un evaluador con primitivas (optativa) | 25 min | — | 1 h 20 (9-8-01) | 1 h 45 |

Semana 5: 9.1 a 9.3 (unas 3 h 55). Semana 6: 9.4 a 9.6 (unas 3 h 55). La portada lo dice así.

### 9.1 Leer la notación de la cátedra (1 h 40)

- **Supone.** 1.2 y 1.9 (caracteres, `string->list`, `list->string`, `string->symbol`), 3.x
  (recorrer listas), 5.9 (un reconocedor devuelve lo que queda de la entrada), 6.4 (la gramática).
- **Contenido.** La gramática de la cátedra en tres producciones: un término es una variable, una
  abstracción `λx.M` o una aplicación `(M N)`, siempre entre paréntesis; una variable es una letra
  seguida de letras o cifras. Leer en dos pasos: de la cadena a la lista de **fichas** (`λ`, el
  punto, los paréntesis y los nombres, sin espacios), y de las fichas al término, con una función
  por producción que devuelve el término leído y las fichas que sobran, o `#f` si no puede leer.
  Así el mismo lector decide si un texto es un término (el Ej. 1 de la Guía 1 de FRSF, y el (a) del
  formato 4). El cuerpo de una λ llega hasta donde termina el término que empieza después del
  punto: `λx.λy.(x y)` es una abstracción dentro de otra. El lector es la inversa de
  `texto-del-termino` (6-4-terminos).
- **Ejemplos `texto`.** `9-1-gramatica` (la gramática en la notación de 4-6-08, `{ }` y `[ ]`, y
  cómo cada producción se vuelve una función; el lector de variables sobre una lista de caracteres,
  con la traza de `λx.(x y)`).
- **★.** 9-1-01 (`fichas`: de la cadena a la lista de fichas, con `#f` ante un carácter que no
  corresponde) y 9-1-02 (`termino-de-texto`: el término, o `#f` si el texto no es un término;
  `texto-valido?`).
- **Verificar.** 9-1-01: cadenas con espacios de más, nombres de varias letras y con cifras, un
  carácter ilegal. 9-1-02: los textos de `terminos-de-catedra`, textos inválidos (paréntesis sin
  cerrar, λ sin punto, una aplicación de tres términos dentro de un par de paréntesis, punto sin
  cuerpo, fichas que sobran), y `PP` de ida y vuelta sobre las tres colecciones:
  `(termino-de-texto (texto-del-termino t))` es `t`.
- **Enfoque.** Un reconocedor por categoría (4-6-08) que además arma el árbol: el «analizar» de
  las etapas de un intérprete (L19-ej1, 4-6-valor).
- **Diagramas.** DOT del árbol que arma el lector para `λf.λx.(f (f x))`, con las fichas debajo.

### 9.2 Libres y ligadas (1 h 05)

- **Supone.** 9.1, 3.8 (conjuntos: `agregado`, `union`), 4.5, 6.4 (sitio de ligadura, alcance).
- **Contenido.** Las variables libres de un término, por casos: una variable es libre en sí
  misma; en una abstracción, las libres del cuerpo menos el parámetro; en una aplicación, la unión.
  Las ligadas, de la misma forma. Una variable puede ser libre y ligada en el mismo término
  (6-4-09). Otra manera, con un acumulador: recorrer llevando las variables declaradas alrededor
  (las λ que se cruzaron), y cada aparición es ligada si está entre ellas.
- **Ejemplos `texto`.** `9-2-no-declaradas` (las variables no declaradas con el acumulador de las
  declaradas, sobre términos de `terminos-de-catedra`).
- **★.** 9-2-01 (`libres`, `ligadas`, `libre-en?`, `ligada-en?` y `libre-y-ligada`, que da las
  dos respuestas como lista).
- **Verificar.** Términos con una variable libre y ligada, con parámetros repetidos que se tapan
  (`λx.λx.x`), cerrados, y una variable sola. `libres` y `ligadas` se comparan como conjuntos
  (ordenados con `sort` en las pruebas); sobre las tres colecciones.
- **Enfoque.** Las definiciones de la cátedra pasadas a funciones, un caso por tipo de término. El
  recuadro Haskell/ML va aquí.
- **Diagramas.** El DOT de 6-4-ligaduras, con las flechas de cada aparición ligada a su λ, generado
  ahora a partir del recorrido (en la práctica 9-2-02 la tabla es el dato).

### 9.3 Sustitución sin captura (1 h 10)

- **Supone.** 9.2, 6.4 (las seis reglas de $[N/x]M$, la captura y el renombre α).
- **Contenido.** Las seis reglas de la cátedra, una cláusula cada una. El nombre nuevo: el primero
  de `x1`, `x2`, … (a partir del nombre de la λ sin sus cifras finales) que no esté libre en $N$ ni
  en el cuerpo ni sea la variable sustituida; es la misma elección que hace `beta.ts`, así que las
  formas normales del reductor son las que esperan las tablas `; comparar: beta`. Renombrar solo
  cuando hace falta (la λ capturaría una libre de $N$ y la variable sustituida aparece libre en el
  cuerpo). El símbolo nuevo se arma con `symbol->string`, `string-append` y `number->string`.
- **Ejemplos `texto`.** `9-3-captura` (la sustitución ingenua, que reemplaza a ciegas y captura,
  en un ejemplo propio como el de 6-4-sustitucion; después la que renombra; el nombre nuevo de
  `y`, de `y1` y de `x2`).
- **★.** 9-3-01 (`nombre-nuevo` y `sustituido`, que da $[N/x]M$).
- **Verificar.** Las sustituciones de 6-4-03 resueltas por programa (los resultados deben coincidir
  letra por letra con los de la cátedra cuando el enunciado de 6-4-03 fija el nombre del mismo modo;
  si no, con `alfa-equivalentes?`); casos de cada regla; la captura con nombres que ya terminan en
  cifras (en `terminos-ocultos`); `PP`: las libres de $[N/x]M$ son las de $M$ sin $x$, más las de
  $N$ si $x$ era libre en $M$.
- **Enfoque.** Primero la versión que falla (captura), con la prueba que la delata, como pide el
  modelo de las soluciones guiadas.
- **Diagramas.** Dos DOT del árbol de un término: después de la sustitución que captura y después
  de la que renombra (los de 6-4-sustitucion, ahora calculados).

### 9.4 Redex y un paso en cada orden (1 h 40)

- **Supone.** 9.3, 5.1–5.3 (la estrategia como argumento), 6.5 (redex, orden normal, orden
  aplicativo).
- **Contenido.** Un redex es una aplicación cuyo operador es una abstracción. La lista de los redex
  de un término, en el orden del preorden (el de más afuera a la izquierda primero), con su
  cantidad: el (b) del formato 4. Un término está en forma normal si la lista es vacía. Un paso en
  orden normal reduce el primer redex del preorden; un paso en orden aplicativo, el de más adentro a
  la izquierda (el primero cuyo operador y operando no tienen redex). Cada paso devuelve el término
  nuevo o `#f` si ya está en forma normal. El orden normal coincide con el `step` de `beta.ts`.
- **Ejemplos `texto`.** `9-4-buscar-y-reducir` (la reducción mecánica que MacLennan describe en 11.2 y
  descarta por costosa: buscar el redex, sustituir, repetir; su `reduce` usa contextos; aquí solo un paso, sobre un término con dos redex, en los dos órdenes, con la
  traza del recorrido).
- **★.** 9-4-01 (`redex?`, `redexes`, `cantidad-de-redex`, `forma-normal?`) y 9-4-02
  (`paso-normal` y `paso-aplicativo`).
- **Verificar.** Los términos de 6-5-01 y del Ej. 2a; un término con un redex dentro de otro (los
  dos órdenes eligen distinto); un redex bajo una λ (los dos reducen dentro: es el cálculo, no
  Scheme); $\Omega$, cuyo paso da $\Omega$. `paso-normal` contra la referencia en
  `terminos-ocultos`, letra por letra.
- **Enfoque.** Los dos pasos difieren en dónde se busca: el resto es igual. La práctica 9-4-03
  abstrae la búsqueda en una función que recibe la estrategia.
- **Diagramas.** DOT de un término con sus redex resaltados y numerados en el orden del preorden.

### 9.5 La forma normal con un tope (1 h 15)

- **Supone.** 9.4, 6.5 (forma normal, términos sin ella), 6.6 (codificaciones), 6.7 (Y).
- **Contenido.** Repetir el paso hasta la forma normal, contando los pasos: un contador que empieza
  en el tope y baja en cada llamada hace que la recursión termine siempre (es estructural sobre el
  contador). Si el contador llega a cero, la respuesta es el símbolo `sin-forma-normal`. La
  reducción entera, como lista de términos del primero a la forma normal, es la respuesta del Ej.
  2c (el (d) del formato 4). La estrategia es un argumento: `paso-normal` o `paso-aplicativo`. Los
  numerales y booleanos de 6.6 como datos de prueba: $\mathsf{SUMA}\;\mathsf{DOS}\;\mathsf{TRES}$
  llega a $\mathsf{CINCO}$, y $((\mathsf{Y}\;F)\;\mathsf{TRES})$ con el factorial codificado
  llega a $\mathsf{SEIS}$ en orden normal y no llega en orden aplicativo.
- **Ejemplos `texto`.** `9-5-tope-de-pasos` (la forma normal con contador; $\Omega$ y la respuesta
  `sin-forma-normal`; un término que tiene forma normal en un orden y no en el otro, el de 6-5) y
  `9-5-numerales` (la suma y $((\mathsf{Y}\;F)\;\mathsf{TRES})$ reducidos por el programa, con
  la cantidad de pasos; `como-natural` de 6.6 no sirve sobre un término, así que el texto lee el
  numeral contando aplicaciones [verificar al escribir: los pasos y el tamaño de la reducción del
  factorial de 3 dentro de 1000 pasos y 2000 nodos; si no entran, el de 2]).
- **★.** 9-5-01 (`forma-normal termino paso tope`, el término o `sin-forma-normal`, y `reduccion`,
  la lista de términos).
- **Verificar.** Las formas normales de las tres colecciones, en los dos órdenes, comparadas con
  la referencia; `PP` sobre `reduccion`: el primero es el término, cada uno sale del anterior por un
  paso de la estrategia pedida, el último no tiene redex, y el largo no pasa el tope más uno;
  `sin-forma-normal` para $\Omega$, para Y en orden aplicativo y para un tope chico.
- **Enfoque.** La terminación por un contador (la cota de pasos) frente a la recursión general:
  sin el tope, una función que reduce hasta la forma normal no termina para $\Omega$, y ningún
  programa puede decidir de antemano si un término la tiene (se dice, sin demostración).
- **Diagramas.** Ninguno nuevo: la reducción se muestra como tabla de términos en KaTeX.

### 9.6 El grafo de reducción (1 h)

- **Supone.** 9.5, 4.7 (grafos como tablas de adyacencia, la anchura), 6.5 (grafo de reducción,
  Church-Rosser).
- **Contenido.** Los sucesores de un término son los que salen de reducir cada uno de sus redex
  (β completa: cualquier redex, no solo el que elige una estrategia), en el orden de la lista de
  redex. El grafo de reducción se arma como en 4.7: una tabla de adyacencia de términos, recorrida
  en anchura desde el término inicial, con un tope de nodos; dos términos α-equivalentes son el
  mismo nodo (`alfa-equivalentes?`, 6-4-21). Las formas normales del grafo son los nodos sin
  sucesores: por la confluencia (Church-Rosser) hay a lo sumo una, salvo α.
- **Ejemplos `texto`.** `9-6-grafo` (los sucesores y el grafo de un término con dos redex de
  `terminos-de-catedra`; el de $\Omega$, un nodo con un lazo; el grafo que 6-5-06 dibujó a mano,
  calculado).
- **★.** 9-6-01 (`sucesores`, `grafo-de-reduccion termino tope` y `formas-normales-del-grafo`).
- **Verificar.** Sucesores de términos con cero, uno y tres redex; el grafo de términos chicos,
  comparado como tabla con nodos salvo α (la referencia en las pruebas); el de $\Omega$; `PP`: en
  todo grafo calculado sin llegar al tope, a lo sumo una forma normal salvo α.
- **Enfoque.** Reusar la anchura de 4.7 con los términos como nodos: un grafo implícito, como los
  estados de 4-7-13.
- **Diagramas.** Mermaid con etiquetas KaTeX del grafo de un término (como 6-5-church-rosser),
  ahora salido de la tabla; la práctica 9-6-03 genera el texto del diagrama.

### 9.7 Términos sin nombres (optativa, 1 h 15)

- **Supone.** 9.5, 6-4-20 (los índices de De Bruijn, ya escritos).
- **Contenido.** Con índices en lugar de nombres no hay captura ni renombre: la sustitución
  desplaza los índices libres. Las dos operaciones, desplazamiento y sustitución, y la regla β sin
  nombres (desplazar el argumento hacia arriba, sustituir, desplazar el resultado hacia abajo). El
  reductor sin nombres da la misma forma normal que el de 9.5, salvo α: se comprueba pasando a
  índices.
- **Ejemplos `texto`.** `9-7-de-bruijn` (de nombres a índices con 6-4-20, la vuelta con nombres
  nuevos, el desplazamiento y un paso β sin nombres, con un término propio).
- **★.** Ninguno (etapa optativa).
- **Verificar** (en la práctica). La ida y la vuelta salvo α (`PP`), los desplazamientos y
  sustituciones de la tabla, y la forma normal sin nombres contra la de 9.5 pasada a índices.
- **Enfoque.** Dos representaciones, una pregunta (la α-equivalencia es igualdad de índices: 6-4-21).
- **Diagramas.** Ninguno.

### 9.8 Un evaluador por sustitución con primitivas (optativa, 1 h 45)

- **Supone.** 9.5, 4.1 (variantes), 6.5 (orden aplicativo; la 6.1 ayuda, pero no hace falta).
- **Contenido.** El cálculo con números y primitivas (`+`, `-`, `*`, `=` aplicadas a constantes) y
  un condicional sobre cero, `si0`: la regla δ reemplaza `(+ 3 5)` por `8` cuando los dos
  argumentos ya son números. La evaluación de un programa: dar pasos (por valor, sin reducir dentro
  de una λ) hasta un valor, que es un número o una abstracción, o hasta un estado trabado, que se
  informa como el símbolo `error`. La versión de gran paso, que evalúa recursivamente, da el mismo
  resultado. Con esto, $((\mathsf{Y}\;F)\;3)$ con el factorial de números llega a 6. Las
  ampliaciones de los evaluadores por sustitución de CS61A (`and`, `let`, `map`) van en la práctica.
- **Ejemplos `texto`.** `9-8-iswim` (el lenguaje: términos con números y primitivas, la regla δ, el
  resultado «un número o una función», y el factorial de 3 con Z, porque el evaluador es por valor;
  con Y en orden normal en la práctica).
- **★.** Ninguno (etapa optativa).
- **Verificar** (en la práctica 9-8-01). Programas con aritmética, con `si0`, con funciones de orden
  superior y recursivos con Z; un error (sumar una abstracción) que da `error`; `PP`: el evaluador de
  pasos y el de gran paso dan lo mismo en todos los programas de prueba.
- **Enfoque.** El paso del cálculo puro a un lenguaje: es lo que hará el evaluador del capítulo 10
  con un entorno en lugar de sustituir, y el de SICP en la Parte III.
- **Diagramas.** Ninguno.

## 9.1 Leer la notación de la cátedra

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-1-gramatica | texto | La gramática de los términos, hecha funciones | BB-ej-2.13 | ejemplos/capitulo-09/9-1-gramatica.scm | 2 | De BB-ej-2.13 (escribir la gramática que genera los términos tal como se escriben): aquí la gramática es la de la cátedra, no la de Barendregt, en la notación de 4-6-08 (`{ }` cero o más, `[ ]` optativa); cada categoría es una función sobre una lista de caracteres que devuelve lo que leyó y lo que sobra (como los reconocedores de 5.9), con `#f` si falla. El ejemplo lee nombres (`nombre-y-resto`) y muestra la traza de `λx.(x y)` carácter por carácter. Términos propios. Escrito (22/12/2026): las dos gramáticas en la notación de 4-6-08 (la de las fichas con `{ }` y `[ ]`, y la de los términos); `letra?` (a..z con `char<=?`, no `char-alphabetic?`, que da `#t` para λ), `cifra?`, `letras-y-cifras` (la repetición), `nombre-y-resto` y `ligadura-y-resto` (λ, nombre y punto: la secuencia que falla en cada parte); traza de `λx.(x y)` en una tabla de la página; DOT del árbol de `λf.λx.(f (f x))` con sus 13 fichas. |
| 9-1-01 | ★ | Fichas | — | ejercicios/capitulo-09/9-1-01-fichas.scm | 2 | F1, propio. `fichas`: de la cadena a la lista de fichas (`λ`, `punto`, `abre`, `cierra` y los nombres como símbolos), salteando espacios; `#f` si aparece un carácter que no corresponde. `char-alphabetic?`, `char-numeric?` y `string->symbol` de 1.2. El enunciado fija los nombres de las fichas. Pruebas con espacios de más y de menos, nombres con cifras (`x1`), `\` (que no es λ en este lector) y un `+` (ilegal en el núcleo). Escrito (22/12/2026): las fichas son el símbolo `λ`, los caracteres `#\.`, `#\(` y `#\)` tal cual y los nombres como símbolos (no `punto`, `abre`, `cierra`: una variable puede llamarse así); `agregada` hace pasar el `#f`; 24 pruebas; 2 alternativas (con-case, nombre-en-acumulador). Sin mayúsculas ni tildes en las pruebas. |
| 9-1-02 | ★ | El lector | FRSF-guia1-ej1 | ejercicios/capitulo-09/9-1-02-lector.scm | 2 | F1 y `PP`. `termino-de-texto`: el término de 6.4 como lista, o `#f` si el texto no es un término (de FRSF-guia1-ej1, ¿es un término válido?, ahora por programa); `texto-valido?`. Una función por producción, que recibe fichas y devuelve `(termino . fichas-que-sobran)` o `#f`; `fichas` de 9-1-01, dada. Pruebas: los textos de `terminos-de-catedra`, inválidos (paréntesis sin cerrar, λ sin punto, `(x y z)`, fichas que sobran), y la ida y vuelta con `texto-del-termino` (véase 6-4-terminos) sobre las tres colecciones. Escrito (22/12/2026): `termino-y-resto`, `abstraccion-y-resto`, `aplicacion-y-resto` (con `variable?` y los constructores de 6-4-06), `termino-de-texto` (sin fichas de sobra) y `texto-valido?`; las pruebas usan las filas de 6-4-01 y fijan las tres colecciones (`terminos-de-catedra`, `terminos-codificados`, `terminos-ocultos`); 39 pruebas; 1 alternativa (con-or). |
| 9-1-03 | práctica | Abreviaturas | — | ejercicios/capitulo-09/9-1-03-abreviaturas.scm | 2 | F1, propio. Leer dos abreviaturas que la cátedra no usa pero se ven en libros: varios parámetros, `λx y.M` como `λx.λy.M`, y una aplicación de varios términos, `(M N P)`, como `((M N) P)` (la currificación que también lee `beta.ts`). Las pruebas comparan con la lectura sin abreviar. Escrito (22/12/2026): `termino-de-texto-abreviado`, con `nombres-y-resto`, `terminos-y-resto`, `abstracciones` y `aplicaciones`; `(f)` sigue sin ser término; 24 pruebas; 1 alternativa (con-plegados). |
| 9-1-04 | práctica | Un lector que explica el error | — | ejercicios/capitulo-09/9-1-04-lector-que-explica.scm | 2 | F1, propio. Como los reconocedores que informan de 5-9-33: ante un texto inválido, `(error posicion esperado)` en lugar de `#f`, con la posición de la primera ficha que no encaja y lo que se esperaba (`punto`, `cierra`, `termino`). Pruebas con un error por cada producción. Escrito (22/12/2026): `termino-o-error`, que da el término o `(error k esperado)` con `nombre`, `punto`, `termino`, `cierra`, `fin` (posición de ficha desde 1; al final, la cantidad más uno) o `caracter` (posición en la cadena, con espacios); fallos internos `(#f resto esperado)`; 30 pruebas; sin alternativas. |
| 9-1-05 | práctica | Los paréntesis justos | — | ejercicios/capitulo-09/9-1-05-parentesis-justos.scm | 3 | F1 y `PP`, propio. Escribir un término con la convención de la mayoría de los libros (la aplicación asocia a izquierda y sin paréntesis de más; el cuerpo de una λ llega hasta el final), y leerlo de vuelta. Como 4-6-12 para las expresiones. Ida y vuelta sobre las tres colecciones. Escrito (22/12/2026): `texto-convencional` (con `al-final?`: una λ va entre paréntesis si algo la sigue; un operando aplicación siempre; las λ no se juntan) y `termino-de-texto-convencional` (`termino = abstraccion | atomo { atomo } [ abstraccion ]`); 30 pruebas; sin alternativas. |

## 9.2 Libres y ligadas

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-2-no-declaradas | texto | Las variables no declaradas | HtDP2e-mp-33.1 | ejemplos/capitulo-09/9-2-no-declaradas.scm | 2 | De HtDP2e-mp-33.1, con la interfaz de 6-4-06 en lugar de los registros de HtDP: recorrer el término con un acumulador, la lista de las variables declaradas por las λ que rodean el punto actual; una aparición es libre si no está en el acumulador. Traza en tabla sobre un término de `terminos-de-catedra`. Lleva el recuadro Haskell/ML del capítulo. Véase 6-4-08 (todas las variables de un término). Escrito (23/12/2026): `no-declaradas-entre` y `no-declaradas` (una entrada por aparición libre, con repetidos) y `apariciones-entre`/`apariciones` (cada aparición con su lista de declaradas, de la más cercana a la más lejana); traza en tabla sobre `((λ x (λ y ((x y) z))) (λ w (w y)))`; el DOT de 6-4-ligaduras para ese término sale de `apariciones` (la flecha va a la primera λ de la lista con su nombre); el recuadro Haskell/ML va después del ★. |
| 9-2-01 | ★ | Libres y ligadas | C311-a2-9, C311-a2-10, C311-a2-11, C311-a2-12, C311-a2-16, FRSF-guia1-ej2 | ejercicios/capitulo-09/9-2-01-libres-y-ligadas.scm | 2 | F1. `libre-en?` (C311-a2-9), `ligada-en?` (C311-a2-10), `libres` (C311-a2-11) y `ligadas` (C311-a2-12) como conjuntos de 3.8, y `libre-y-ligada` (C311-a2-16, que en la fuente devuelve dos valores con `values`: aquí la lista de los dos booleanos). Lo que 6-4-02 hizo a mano (FRSF-guia1-ej2), por programa. `match` de C311 pasa a `cond` con la interfaz de 6-4-06. Pruebas sobre las tres colecciones, con `λx.λx.x`, términos cerrados y una variable sola; los conjuntos se comparan ordenados. Escrito (23/12/2026): `ligadas` son las variables con alguna aparición ligada (el parámetro no es aparición: `(ligadas '(λ x y))` es `()`); dados `pertenece?`, `agregado`, `sin-todos`, `union`; las pruebas comparan los conjuntos ordenados y sin repetidos, y normalizan los booleanos; usan las filas de libres de 6-4-02 y las tres colecciones (`terminos-ocultos` suma `λx.λx.x` y un término con sombra); 48 pruebas; 2 alternativas (desde-los-conjuntos, con-acumulador, con `libre-y-ligada` en una pasada). |
| 9-2-02 | práctica | La tabla de apariciones | HtDP2e-ej-515 | ejercicios/capitulo-09/9-2-02-tabla-de-apariciones.scm | 2 | F1. A (HtDP2e-ej-515): `marcado`, el término con cada aparición de variable reemplazada por `(libre x)` o `(ligada x)` (el resultado no es un término: lo dice el enunciado). B: la tabla del Ej. 2b de los parciales (el (c) del formato 4; véase 6-5-02, donde están acreditados), `((x libres ligadas) …)` con la cantidad de apariciones libres y ligadas de cada variable, en orden alfabético. Escrito (23/12/2026): `marcado` (con el acumulador de las declaradas) y `tabla-de-apariciones`, una fila por variable que aparece (sin fila para un parámetro sin apariciones), comparación exacta; 21 pruebas; 1 alternativa (desde-el-marcado). |
| 9-2-03 | práctica | Libres sobre otra representación | HtDP2e-ej-516 | ejercicios/capitulo-09/9-2-03-otra-representacion.scm | 2 | F15. HtDP2e-ej-516 rehace la detección sobre otra representación: aquí, sobre las listas etiquetadas de 6-4-07 (`(var x)`, `(abs x M)`, `(apl M N)`, véase). `libres` y `ligadas` de 9-2-01 no cambian; cambia la barrera, y las pruebas de 9-2-01 corren con las dos. Escrito (23/12/2026): el estudiante escribe las once funciones de la interfaz etiquetada, `etiquetado` y `sin-etiquetas`; el bloque trae 9-2-01 sin cambios y las pruebas lo corren sobre términos etiquetados; 26 pruebas; 1 alternativa (con-if-y-case). |
| 9-2-04 | práctica | Combinadores y términos cerrados | — | ejercicios/capitulo-09/9-2-04-cerrados.scm | 1 | F1, propio. `cerrado?` (sin libres) y, sobre la tabla de los combinadores de 6-7-combinadores, cuáles son cerrados; `clausura`, el término con una λ por cada variable libre, en orden alfabético, delante. Escrito (23/12/2026): `cerrado?`, `nombres-de-cerrados` sobre `tabla-de-terminos` (13 filas: combinadores de 6.7 y términos de 6.6, tres mal copiados: c, y, suma), en el orden de la tabla, y `clausura`; 20 pruebas; 1 alternativa (con-plegado). En la práctica va primero, por su dificultad (1), aunque su id es el último. |

## 9.3 Sustitución sin captura

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-3-captura | texto | Reemplazar a ciegas captura | — | ejemplos/capitulo-09/9-3-captura.scm | 2 | Propio. `reemplazado`, que cambia cada aparición de la variable sin mirar las λ, sobre el ejemplo de captura de 6-4-sustitucion (véase); dónde falla (la variable libre que queda ligada) y la prueba que lo delata; las reglas que lo corrigen. `nombre-nuevo` en acción: de `y` sale `y1`, de `y1` sale `y2` si `y1` está tomado, de `x2` sale `x1`. Escrito (23/12/2026): `reemplazado` son las reglas 1 a 5 con la 5 en toda λ que no liga x (respeta la regla 4; la versión que ni eso, el primer intento de TAPL, va en el texto, sin ejecutar); `libres-esperadas` es la prueba que delata la captura; sobre $[(f\,y)/x]\;\lambda y.(x\,y)$, propio, con los dos DOT de la página (con captura y con `y1`). `nombre-nuevo` no se muestra como código (es el ★): el ejemplo muestra sus piezas (`symbol->string`, `number->string`, `string-append`, `string->symbol`) y el renombre hecho con `y1` elegido a mano; los valores de `nombre-nuevo` van en una tabla del texto. |
| 9-3-01 | ★ | La sustitución sin captura | ML-10.17, P5-CE9, FRSF-guia1-ej5, FRSF-lambda-sust | ejercicios/capitulo-09/9-3-01-sustitucion.scm | 3 | F1 y `PP`. `nombre-nuevo` (P5-CE9: un símbolo que no aparece; aquí, el primero de `x1`, `x2`, … a partir del nombre sin sus cifras finales que no esté tomado, la regla de `beta.ts`) y `sustituido n x m`, $[N/x]M$ con las seis reglas de la cátedra (FRSF-lambda-sust, FRSF-guia1-ej5), completando el caso de la λ que capturaría (ML-10.17). `libres` de 9-2-01, dada. Pruebas: un caso por regla, las sustituciones de 6-4-03 (véase), capturas con nombres que ya tienen cifras (`terminos-ocultos`), y la propiedad de las libres. La parte de desazucarado de P5-CE9 vuelve con las macros, en la Parte III. Escrito (23/12/2026): `nombre-nuevo x tomados` (con `sin-cifras-adelante`, `raiz-del-nombre`, `nombre-numerado`, `primer-nombre-libre`; `cifra?` de 9.1, dada) y `sustituido n x m`, una cláusula por regla, con tomados = libres de n ∪ libres del cuerpo (el conjunto de `beta.ts`: x y el parámetro ya están) y el renombre hecho con `sustituido` misma; Verificar compara `nombre-nuevo`, las reglas 1 a 3 y seis casos de la regla 6 letra por letra, y el resto salvo α (índices de De Bruijn) más la propiedad de las libres sobre cada subtérmino de las tres colecciones; pasa una solución que renombra de más; 41 pruebas; 2 alternativas (con-subcadenas, con-renombre-aparte). |
| 9-3-02 | práctica | Las reglas de cada paso | — | ejercicios/capitulo-09/9-3-02-reglas-de-cada-paso.scm | 2 | F1, propio. `sustitucion-con-reglas`: `(resultado regla …)`, con el número de cada regla de la cátedra en el orden en que se aplica (el formato 5 de `cursos-anteriores.md`, por programa; 6-4-03 lo pidió a mano). Las pruebas comparan las listas de reglas de sustituciones chicas. Escrito (23/12/2026): el par `(resultado regla …)`, en preorden (la regla del término, después operador y operando o cuerpo); en la regla 6, la 6, las del renombre y las de la sustitución sobre el cuerpo renombrado; la 5 entra siempre en el cuerpo; reglas exactas, resultado salvo α; 20 pruebas; 1 alternativa (dos-recorridos). |
| 9-3-03 | práctica | Encontrar la captura | — | ejercicios/capitulo-09/9-3-03-encontrar-la-captura.scm | 2 | F7, propio. El bloque trae `reemplazado` (9-3-captura) y una sustitución que renombra siempre, aunque no haga falta; el estudiante define `caso-que-captura` y `caso-que-renombra-de-mas`, dos ternas `(n x m)` en las que cada una difiere de `sustituido` (letra por letra, o salvo α para la que renombra de más, que da un término α-equivalente: el enunciado pide notar cuál). Escrito (23/12/2026): `renombrado-siempre` renombra toda λ que no liga x, con `nombre-nuevo` sobre las libres de n, las del cuerpo y x; como `reemplazado` respeta la regla 4, toda diferencia salvo α es una captura; «notar cuál» es la parte C, una tabla `clasificar` de 6 filas (captura, renombra sin necesidad, lo mismo que sustituido); el bloque trae `alfa-equivalentes?` de 6-4-21; 6 pruebas; 1 alternativa (otros-casos). |
| 9-3-04 | práctica | Sustitución simultánea | — | ejercicios/capitulo-09/9-3-04-sustitucion-simultanea.scm | 3 | F1, propio. $[N_1/x_1, N_2/x_2]M$ a la vez, recibida como tabla de 3.9; por qué no es lo mismo que sustituir de a una (una tabla `clasificar` con casos que dan lo mismo y casos que no). Escrito (23/12/2026): `sustituido-a-la-vez tabla m`, tabla `((x1 . n1) …)` de claves distintas, con `valor-de`, `sin-clave` y `dominio` de 3.9 dados; renombra si el parámetro está libre en algún n cuyo x es libre en el cuerpo (`libres-que-entran`), y el nombre nuevo evita también las claves que quedan; comparación salvo α; la tabla `clasificar` (6 filas): de a una cambia cuando N1 tiene libre a x2; 14 pruebas; 1 alternativa (renombre-prudente). |

## 9.4 Redex y un paso en cada orden

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-4-buscar-y-reducir | texto | Buscar el redex y reducirlo | ML-11-ej1 | ejemplos/capitulo-09/9-4-buscar-y-reducir.scm | 2 | De ML-11-ej1, la reducción mecánica que MacLennan describe en 11.2 (buscar el redex, sustituir, repetir; él la descarta y su `reduce` usa contextos de ligaduras), en Scheme y con la notación de la cátedra: `redex?` y un paso de orden normal sobre un término propio con dos redex, con la traza del recorrido (qué rama se mira primero y por qué). La repetición hasta la forma normal es de 9.5. Escrito (23/12/2026): `redex?` y `reducido` (la regla β con `sustituido` de 9.3, que renombra como `beta.ts`: `((λ f (λ x (x f))) x)` da `(λ x1 (x1 x))`), y el paso normal y el aplicativo de λz.((λx.(x x)) ((λy.y) z)) hechos a mano con selectores y constructores, con la traza del recorrido; el código recursivo de los pasos es el ★ 9-4-02. La página trae el DOT de (λx.(λy.y x) (λz.z a)) con sus tres redex numerados en preorden. |
| 9-4-01 | ★ | Los redex de un término | FRSF-guia1-ej4 | ejercicios/capitulo-09/9-4-01-redex.scm | 1 | F1. `redexes` (en el orden del preorden, el de más afuera a la izquierda primero), `cantidad-de-redex` y `forma-normal?`: el (b) del formato 4 y el Ej. 2a de los parciales (véase 6-5-01, donde se hizo a mano; FRSF-guia1-ej4, ¿está en forma normal?). Pruebas sobre las tres colecciones, con redex anidados y bajo una λ. Escrito (23/12/2026): `redex?`, `redexes` (preorden; un redex repetido va dos veces), `cantidad-de-redex`, `forma-normal?`; el bloque trae solo la interfaz; `redexes` exacta, booleanos normalizados; 23 pruebas (las tres tablas de 6-5-01, el redex repetido, Ω, cada término y subtérmino de las colecciones); 2 alternativas (sin-armar-la-lista, con-acumulador). |
| 9-4-02 | ★ | Un paso en cada orden | — | ejercicios/capitulo-09/9-4-02-un-paso.scm | 2 | F1, propio. `paso-normal` (el redex de más afuera a la izquierda: el `step` de `beta.ts`) y `paso-aplicativo` (el de más adentro a la izquierda), cada uno el término nuevo o `#f`; `sustituido` de 9-3-01, dada. Véase FRSF-lambda-estrategias y 6-5-estrategias. Pruebas letra por letra contra la referencia, con un término donde los dos eligen distinto, $\Omega$ (su paso es $\Omega$) y un redex bajo una λ. Escrito (23/12/2026): `paso-normal` (el `step` de `beta.ts`: λ → cuerpo; redex → reducido; si no, operador y después operando) y `paso-aplicativo` (operador, operando y al final el redex), `#f` en una forma normal; el bloque trae 9.1–9.3 y 9-4-01; letra por letra; 27 pruebas (los dos órdenes distintos, bajo una λ, Ω, el renombre `x1`, formas normales, seis pasos de cada término de las tres colecciones); 2 alternativas (preguntando-antes, con-la-lista). |
| 9-4-03 | práctica | Otras estrategias | TAPL-5.3.6, CBN-3-estandar | ejercicios/capitulo-09/9-4-03-otras-estrategias.scm | 3 | F1 y F18. De TAPL-5.3.6 (adaptar las reglas a otras estrategias; cada estrategia es un `paso` distinto): A, `paso-segun`, que recibe dónde buscar el redex y devuelve el paso (F18); B, la llamada por valor (no reduce dentro de una λ y solo aplica cuando el argumento es una λ o una variable) y la llamada por nombre (no reduce dentro de una λ, no mira el argumento); una tabla `clasificar` de qué término llega a forma normal con cada una. C (de CBN-3-estandar, dificultad 3): la llamada por necesidad, con el argumento ligado una sola vez; [decidir al escribir: si la versión pura no cabe en un ejercicio, la parte C se reduce a una tabla `clasificar` y la reducción por necesidad queda para el intérprete perezoso de la Parte III, SICP 4.2]. Escrito (23/12/2026): A, `(paso-segun lugares listo?)`, lugares de `redex`, `operador`, `operando`, `cuerpo`; B, `valor?` (λ o variable), `paso-por-nombre` `'(redex operador)` y `paso-por-valor` `'(operador operando redex)` con `valor?`, y una tabla `clasificar` de 9 filas (a la forma normal, a un término con redex, no termina); C quedó en una tabla `clasificar` de 7 filas (cuántas veces se reduce el argumento, por nombre, por valor y por necesidad), y la reducción por necesidad va a la Parte III; 21 pruebas; 1 alternativa (otra-vez-paso-segun). |
| 9-4-04 | práctica | Contextos de evaluación | PLLC-ej-contextos-de-evaluacion, PLLC-6.1 | ejercicios/capitulo-09/9-4-04-contextos.scm | 3 | F1 y `PP`. De PLLC-ej-contextos-de-evaluacion: un paso estándar parte el término en un contexto (el término con un agujero, escrito `[]`) y un redex, de una sola forma; `particion` y `rellenado`, con la propiedad `(rellenado (car p) (cdr p))` igual al término. De PLLC-6.1: una tabla `escribir` con el contexto de cada paso de una reducción propia. El cálculo de Felleisen y Flatt reduce por valor: el enunciado lo dice. Escrito (23/12/2026): el agujero es `()`; contextos E = [] | (E M) | (V E) de PLLC; `rellenado` y `particion` (el par `(contexto . redex)` o `#f`, exacta: la partición es única); `valor?` dada; la tabla C es `escribir` con `; comparar: alfa` (los contextos se comparan como datos), contexto y redex de los cuatro pasos de ((λx.λy.(y x) (λz.z a)) λw.w); 17 pruebas; 1 alternativa (buscando-el-agujero). |
| 9-4-05 | práctica | Un paso, a mano y por programa | — | ejercicios/capitulo-09/9-4-05-un-paso-a-mano.scm | 1 | Propio. Tablas `escribir` bajo `; comparar: alfa`: el resultado de un paso normal y de uno aplicativo para ocho términos dibujados; las respuestas se comprueban con `beta.ts` en la página y la solución las compara con `paso-normal` y `paso-aplicativo`. Es el Ej. 2c de los parciales, paso por paso. Escrito (23/12/2026): dos tablas `escribir` de 8 filas con `; comparar: alfa`, un paso normal y uno aplicativo de los mismos ocho términos (6-5-01, 6-5-02, Ω, (λx.a Ω), un renombre y un redex en el cuerpo del operador), escritos en la notación de la cátedra en los pedidos, no dibujados; sin código. |

## 9.5 La forma normal con un tope

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-5-tope-de-pasos | texto | Un tope que asegura el final | TFP-ej-cota-de-pasos | ejemplos/capitulo-09/9-5-tope-de-pasos.scm | 2 | De TFP-ej-cota-de-pasos: cualquier algoritmo con una cota conocida se vuelve estructural con un contador que empieza en la cota y baja en cada llamada. `forma-normal` en orden normal con el contador; $\Omega$ da `sin-forma-normal`; el término de 6-5-estrategias (véase) que llega en orden normal y no en aplicativo. Por qué ningún programa decide de antemano si hay forma normal: se dice, sin demostración. Escrito (24/12/2026): `forma-normal-en-orden-normal` con el contador (el tope cuenta los pasos permitidos: el término de tres pasos llega con 3 y no con 2; una forma normal llega con tope 0), el término de 6-5-02 con el renombre `x1`, $\Omega$ y $(\lambda x.a\;\Omega)$, y la copia `forma-normal-en-orden-aplicativo`, que motiva la estrategia como argumento del ★. La versión sin tope va en el texto, sin ejecutar, con la indecidibilidad de la forma normal dicha sin demostración. |
| 9-5-numerales | texto | Numerales de Church como datos de prueba | — | ejemplos/capitulo-09/9-5-numerales.scm | 2 | Propio. Los términos de 6.6 y 6.7 (véase 6-6-numerales, 6-7-combinador-y) como datos, en minúscula: `dos`, `tres`, `suma`, `y`, el factorial codificado. $\mathsf{SUMA}\;\mathsf{DOS}\;\mathsf{TRES}$ reducido por el programa hasta $\mathsf{CINCO}$, con la cantidad de pasos, y $((\mathsf{Y}\;F)\;\mathsf{TRES})$ hasta $\mathsf{SEIS}$ en orden normal y `sin-forma-normal` en aplicativo: la promesa de 6.7, sin imitar nada a mano. El numeral de la forma normal se lee contando aplicaciones (la práctica 9-5-04 lo escribe). [Verificar al escribir: pasos y tamaño del factorial de 3 dentro de 1000 pasos y 2000 nodos; si no entran, el factorial de 2, y el de 3 queda para 9.8.] Escrito (24/12/2026): con las funciones del primer ejemplo y `pasos-en-orden-normal` (no adelanta el ★); $\mathsf{SUMA}\;\mathsf{DOS}\;\mathsf{TRES}$ en 6 pasos en los dos órdenes, el producto, `es-cero`, y $((\mathsf{Y}\;F)\;\mathsf{TRES})$ con $F = \lambda f.\lambda n.(((\mathsf{ES\text{-}CERO?}\;n)\;\mathsf{UNO})\;((\mathsf{PRODUCTO}\;n)\;(f\,(\mathsf{PREDECESOR}\;n))))$ (el predecesor de la cátedra de 6-6-12). Medido (modelo de `beta.ts`): el factorial de 3 llega en orden normal en **646 pasos, con 1430 nodos como máximo**, dentro de 1000 y 2000; el de 2, 127 pasos y 633 nodos; el de 4, 3873 pasos y 2732 nodos (no entra). En orden aplicativo, `sin-forma-normal`. El bloque reduce el factorial de 3 una sola vez (unos 2 s en Hoot; el navegador corta a los 5 s) y cuenta los pasos del de 2. |
| 9-5-01 | ★ | La forma normal con un tope | ML-11.2, FRSF-guia1-ej6 | ejercicios/capitulo-09/9-5-01-forma-normal.scm | 2 | F1 y `PP`. De ML-11.2 (pasar a Scheme el reductor de MacLennan, que usa contextos de ligaduras; aquí se programa con sustitución la reducción de su sección 11.2): `forma-normal termino paso tope` (el término o `sin-forma-normal`) y `reduccion termino paso tope`, la lista de términos del primero a la forma normal, que es la respuesta del Ej. 2c de los parciales y de FRSF-guia1-ej6 (véase 6-5-02, donde se hizo a mano). `paso-normal` y `paso-aplicativo` de 9-4-02, dados. Pruebas: formas normales de las tres colecciones en los dos órdenes; `PP` sobre la reducción (cada término sale del anterior por un paso de la estrategia; el último no tiene redex; el largo no pasa el tope más uno); `sin-forma-normal` para $\Omega$, Y en aplicativo y un tope chico. Escrito (24/12/2026): `forma-normal` y `reduccion` con `paso` y `tope`; el tope cuenta los pasos permitidos, como `MAX_STEPS`; `reduccion` da `sin-forma-normal` (no la lista cortada) si no llega. 32 pruebas: formas normales salvo α de las tres colecciones en los dos órdenes, el borde del tope, Ω, $(\lambda x.a\;\Omega)$, Y en aplicativo, y `PP` de `reduccion` en las tres colecciones (también con tope 2). Alternativas: con-la-reduccion, con-acumulador, preguntando-antes. |
| 9-5-02 | práctica | El ejercicio 2 entero | — | ejercicios/capitulo-09/9-5-02-ej-2-entero.scm | 2 | F1, propio. `analisis`: de un texto en la notación de la cátedra, la lista `(valido redexes tabla reduccion)` que responde el Ej. 2 de los parciales completo (el formato 4 de `cursos-anteriores.md`), con las funciones de 9.1 a 9.5 y la tabla de 9-2-02, dadas. `#f` para un texto inválido. Pruebas con tres enunciados de parcial propios. Escrito (24/12/2026): `(analisis texto paso tope)` da `(termino redexes tabla reduccion)`, con el término leído en lugar de `valido` (un `#t` fijo no dice nada: el texto inválido da `#f`); parte B `reduccion-en-texto`, la reducción escrita con `texto-del-termino`. Dificultad (1): es componer funciones dadas. 14 pruebas con cuatro enunciados propios. |
| 9-5-03 | práctica | Normal frente a aplicativo | — | ejercicios/capitulo-09/9-5-03-normal-frente-a-aplicativo.scm | 1 | Propio. `;;; contexto` con `forma-normal` y los dos pasos; `;;; predecir` de unas 10 filas: la cantidad de pasos en cada orden y la respuesta `sin-forma-normal` (es un símbolo: se escribe tal cual, no `no-termina`), con términos donde el aplicativo hace menos pasos, más pasos o no termina. Escrito (24/12/2026): `;;; contexto` con el reductor compacto, sin la interfaz, y `pasos`; 13 filas. |
| 9-5-04 | práctica | Leer un numeral | — | ejercicios/capitulo-09/9-5-04-leer-un-numeral.scm | 2 | F1, propio. `numero-de-numeral` (un término en forma normal que es un numeral de Church, $\lambda f.\lambda x.(f\,(f\,\dots x))$, a un número de Scheme, o `#f`), `numeral-de-numero`, y `booleano-de-termino`; con ellos, la tabla de la suma, el producto y la potencia de 6-6-12 (véase) reducidos por el programa. Son las conversiones `como-…` de 6.6, ahora sobre términos y no sobre `lambda` de Scheme. Escrito (24/12/2026): `booleano-de-termino` da `#t`, `#f` o el símbolo `no-es-booleano`; parte D `calculado operacion m n` en lugar de una tabla (la suma, el producto y la potencia reducidos por el programa; la potencia da numerales con `x` y `x1`). 43 pruebas. Alternativas: contando-hacia-adelante, aplicandolo. |
| 9-5-05 | práctica | Como en Verificar | — | ejercicios/capitulo-09/9-5-05-como-en-verificar.scm | 2 | F1 y `PP`, propio. Ampliar el reductor a lo que lee `beta.ts`: números como constantes (sin regla δ: `(+ 3 5)` ya está en forma normal), aplicaciones currificadas `(M N1 N2 …)`, y un segundo tope, de tamaño (2000 nodos), que también da `sin-forma-normal`. Pruebas con términos cuya forma normal se conoce por `beta.ts` (las formas normales de las tablas `beta` de 6-6-09 y 6-7-09, véase); un término que crece sin fin y llega al tope de tamaño antes que al de pasos. Escrito (24/12/2026): `constante?` y el caso de las constantes en `libre-en?`, `libres`, `sustituido` y `paso-normal`, `binario`, `cantidad-de-nodos`, `forma-normal-con-topes` (mira el tamaño de cada término, el primero y el último incluidos, como `normalForm`) y `forma-normal-como-verificar`. 40 pruebas; una recorre 25 filas de las tablas `beta` de 6-6-09, 6-6-12, 6-7-09, 6-6-02 y 6-5-08 y términos con constantes, con las formas normales que da `normalForm`. El término que crece sin fin se cambió por una forma normal de 2003 nodos: sin tope de nodos, el que crece colgaba Verificar. Alternativa: con-un-plegado. |

## 9.6 El grafo de reducción

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-6-grafo | texto | El grafo, calculado | — | ejemplos/capitulo-09/9-6-grafo.scm | 2 | Propio. `sucesores` (un término por redex, en el orden de `redexes`), el grafo de un término con dos redex como tabla de adyacencia de 4.7 recorrida en anchura, con los nodos identificados salvo α (`alfa-equivalentes?`, véase 6-4-21); el de $\Omega$ (un nodo con un lazo); el grafo que 6-5-06 (véase) armó a mano, ahora calculado. Mermaid con etiquetas KaTeX del grafo. Escrito (24/12/2026): el ejemplo arma el grafo de las dos estrategias (`pasos-de-las-estrategias`, `filas-en-anchura`, `grafo-de-las-estrategias`, con `assoc` y sin tope), no el de `sucesores` salvo α, que es el ★ (como 9.4 y 9.5); muestra los tres arreglos que faltan: el nodo que ninguna estrategia elige (5 filas de las 6 de 6-5-06), dos filas α-equivalentes (el término de la cátedra, 6 filas de 5 nodos) y dos filas sin siguientes α-equivalentes (un término que renombra en un camino); $\Omega$ y $(\lambda x.a\;\Omega)$, con la traza de la cola. El grafo completo de 6-5-06 y el del término de la cátedra (con una flecha doble) van en la página, como tabla y Mermaid con KaTeX. |
| 9-6-01 | ★ | El grafo de un término chico | — | ejercicios/capitulo-09/9-6-01-grafo.scm | 2 | F1 y `PP`, propio. `sucesores`, `grafo-de-reduccion termino tope` (la tabla, o `sin-forma-normal` si pasa el tope de nodos, como en 9.5) y `formas-normales-del-grafo`. Las funciones de 9.4, `alfa-equivalentes?` y la anchura de 4-7-anchura, dadas. Pruebas: sucesores con cero, uno y tres redex; grafos de términos chicos comparados con la referencia salvo α; `PP` de Church-Rosser (a lo sumo una forma normal salvo α en todo grafo completo). Escrito (24/12/2026): `sucesores` en el orden de `redexes`, con los repetidos (un multigrafo, BB 4.20); `grafo-de-reduccion t tope` con filas `(nodo . (sucesores nodo))`, la de t primero, nodos salvo α, y el símbolo `demasiados-nodos` (no `sin-forma-normal`: un grafo infinito puede tener forma normal) si el grafo tiene más de `tope` nodos; `formas-normales-del-grafo`. La cola de 4-7-anchura y `alfa-equivalentes?`, dadas. 30 pruebas: sucesores en orden salvo α (cero, uno, dos, tres redex, repetidos, las colecciones), tablas salvo α y sin orden de filas ni de sucesores, el borde del tope con 1, 6 y 10 nodos, Ω3 e Y, y `PP` de Church-Rosser con la forma normal del orden normal. Alternativas: el-redex-numero-k, en-profundidad. |
| 9-6-02 | práctica | Grafos de términos autoaplicados | BB-ej-4.6 | ejercicios/capitulo-09/9-6-02-autoaplicados.scm | 3 | F1 y tablas. De BB-ej-4.6 (examinar los grafos de reducción de tres términos que se aplican a sí mismos): con términos propios del mismo estilo, el grafo con un tope de nodos; tabla `clasificar` de cada grafo («finito con forma normal», «finito sin forma normal», «infinito»): un término cuyo grafo es un ciclo, uno que crece en cada paso y uno que llega. Escrito (24/12/2026): A `con-ciclo? grafo`, B `clase-del-grafo t tope` (`termina-siempre`, `puede-no-terminar`, `sin-forma-normal`, `demasiados-nodos`); la tabla `clasificar` con cuatro opciones (se agrega «infinito con forma normal») y 9 términos propios: Ω, un ciclo de dos nodos, Ω3, (λx.λy.y Ω), (λx.a Ω3), Y, ((A A) λz.z) con A = λx.λy.((x x) y), ((λx.λy.y Δ) Δ) y (λx.(x x) λy.y). 19 pruebas. Alternativa: podando. Los términos de BB solo en la solución: QIQ, 13 nodos con forma normal; HIH y LLI, más de 40. |
| 9-6-03 | práctica | El grafo como diagrama | — | ejercicios/capitulo-09/9-6-03-grafo-como-diagrama.scm | 2 | F1, propio. `texto-mermaid` (o DOT): la cadena del diagrama del grafo, con un nodo por término (su texto de `texto-del-termino`) y una arista por paso; las pruebas comparan la cadena de grafos chicos. Así se dibujan los grafos de 6.5 a partir del programa. Escrito (24/12/2026): Mermaid (`flowchart TB`, `nk["texto"]`, `nk --> nj`): A `numero-de-nodo` (desde 1, salvo α), B `lineas-mermaid` (una cadena por línea), C `texto-mermaid` (con `(string #\newline)`). 13 pruebas con tablas escritas. Alternativa: con-los-numeros. |
| 9-6-04 | práctica | La reducción más corta | — | ejercicios/capitulo-09/9-6-04-reduccion-mas-corta.scm | 2 | F1 y `PP`, propio. Con el grafo, la menor cantidad de pasos hasta la forma normal (la anchura de 4.7 da el camino más corto en pasos) y comparación con la del orden normal: tabla `predecir` de términos donde el orden normal no es el más corto. Escrito (24/12/2026): sobre la tabla, A `reduccion-mas-corta` (probada por propiedades) y B `menor-cantidad-de-pasos`, o `sin-forma-normal`; 19 pruebas; alternativa por-niveles. La tabla `predecir` (13 filas) usa un contexto compacto con `pasos` y `pasos-mas-corto t tope` por niveles, y un término donde ninguna estrategia es la más corta: (λu.(u u) ((λv.w) (λy.y b))), 2 pasos contra 3 y 3. |

## 9.7 Términos sin nombres (optativa)

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-7-de-bruijn | texto | Índices en lugar de nombres | TAPL-6-de-bruijn, TAPL-6.3-beta | ejemplos/capitulo-09/9-7-de-bruijn.scm | 2 | De TAPL-6-de-bruijn (cada variable es la cantidad de λ entre ella y la suya; las libres, con un contexto de nombres) y TAPL-6.3-beta (la regla β sin nombres: desplazar el argumento, sustituir, desplazar el resultado). Con `en-indices-de-bruijn` de 6-4-20 (véase; misma escritura `(λ (λ (1 0)))`, libres con su nombre); el desplazamiento y un paso β sin nombres sobre un término propio. Escrito (24/12/2026): con la interfaz sin nombres nueva (`indice?`, `abstraccion-sin-nombres?`, `cuerpo-sin-nombres`, `crea-abstraccion-sin-nombres`; aplicaciones y libres con la de 6-4-06) y `desplazado d c t` en código; de nombres a índices con un término de la cátedra, α como igualdad, la vuelta hecha a mano (bien, con el mismo nombre dos veces y con el nombre de una libre), un trozo con un índice libre y `en-indices-con-ligadas` como contexto de nombres, y el paso β de λz.((λx.λy.(x (y z))) z) con la sustitución a mano (sin `sustituido-sin-nombres` ni `con-nombres`, que son la práctica); sin subir el argumento, la captura. 21 formas con `; ⇒`. |
| 9-7-01 | práctica | A índices y de vuelta | TAPL-6.1.1, TAPL-6.1.5 | ejercicios/capitulo-09/9-7-01-ida-y-vuelta.scm | 2 | Tabla `escribir` y F1 con `PP`. TAPL-6.1.1: cinco términos propios a índices (un numeral, la suma, Y, una abstracción que tapa a otra), como tabla. TAPL-6.1.5: `con-nombres`, la vuelta de índices a nombres, eligiendo nombres nuevos; la propiedad que las relaciona (la ida y vuelta da un término α-equivalente), comprobada sobre las tres colecciones. Línea principal de la etapa, con 9-7-02. Escrito (24/12/2026): `con-nombres` (cualquier nombre que cumpla las dos reglas; Verificar compara los índices del resultado); 16 pruebas: ida y vuelta exacta en las tres colecciones, libres con nombres de uso común, y cada término repetido con los nombres elegidos puestos como libres debajo de sus λ. Tablas `escribir` con `; comparar: alfa`: A, seis términos a índices (se agregan el cero y un término con una libre a los cinco del catálogo); B, cuatro de vuelta. Alternativa: por-niveles. |
| 9-7-02 | práctica | Desplazar y sustituir | TAPL-6.2.2, TAPL-6.2.5, TAPL-6.2.7 | ejercicios/capitulo-09/9-7-02-desplazar-y-sustituir.scm | 2 | Tablas y F1. TAPL-6.2.2: dos desplazamientos, tabla `escribir`. TAPL-6.2.5: cuatro sustituciones propias pasadas a índices y calculadas, comparadas con `sustituido` de 9-3-01 pasado a índices (`PP`). TAPL-6.2.7: `desplazado` y `sustituido-sin-nombres` escritas y probadas. Escrito (24/12/2026): A `desplazado d c t`, B `sustituido-sin-nombres s j t` ([s/j]t, el orden de `sustituido n x m`; sin bajar, como Pierce), con el enunciado «debajo de n λ de t» que admite las dos maneras de contar. 26 pruebas: a mano; subir d = d nombres al frente del contexto (también con corte 1); bajar deshace subir; la sustitución contra `sustituido` de 9-3-01 pasada a índices con un contexto con la variable y todas las libres, en cada subtérmino de las colecciones (la variable primero en dos colecciones, al final en la tercera: con las tres variantes en las tres, Verificar tardaba 3 s). Tablas `escribir`: dos desplazamientos y cuatro sustituciones con el contexto `(x a)`. Alternativa: contando-las-lambda. |
| 9-7-03 | práctica | Un reductor sin nombres | TAPL-6.3.1 | ejercicios/capitulo-09/9-7-03-reductor-sin-nombres.scm | 3 | F1, `PP` y `clasificar`. La forma normal en orden normal sobre índices; `PP`: la misma que 9-5-01 pasada a índices, sobre las tres colecciones. TAPL-6.3.1 (¿puede el desplazamiento hacia abajo dejar un índice negativo?): tabla `clasificar` de frases con la respuesta y por qué. Escrito (24/12/2026): A `reducido-sin-nombres`, B `paso-normal-sin-nombres`, C `forma-normal-sin-nombres t tope` (orden normal fijo; tope en pasos, como 9.5). 24 pruebas: β a mano, también con índices libres; seis pasos de cada término de las colecciones contra `paso-normal` pasado a índices; formas normales con tope 30 contra `forma-normal` de 9-5-01 pasada a índices; el borde con la suma de dos y tres (6 pasos). Tabla `clasificar` de siete frases, verdadera o falsa. Alternativa: en-una-pasada (`instanciado`). |

## 9.8 Un evaluador por sustitución con primitivas (optativa)

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 9-8-iswim | texto | Un lenguaje con números | PLLC-ej-iswim, PLLC-ej-eval-iswim | ejemplos/capitulo-09/9-8-iswim.scm | 2 | De PLLC-ej-iswim (el cálculo más constantes y primitivas; variables libres y sustitución extendidas; un condicional sobre cero, aquí `si0`, escrito como forma del lenguaje y no como macro) y PLLC-ej-eval-iswim (el resultado es un número o «una función»). Los términos admiten números y `(+ M N)`, `(- M N)`, `(* M N)`, `(= M N)`, `(si0 M N P)`; la regla δ; el factorial de 3 con Z (el evaluador es por valor) llega a 6. Programas propios. Escrito (27/12/2026): la interfaz de las clases nuevas (`constante?`, `operacion?` con `signo-de`, `primer-argumento`, `segundo-argumento`, `crea-operacion`; `condicional?` con `condicion-de`, `rama-cero-de`, `rama-otro-de`, `crea-condicional`), `libre-en?`, `libres` y `sustituido` ampliados, `valor-de-operacion` (la regla δ; `=` da 1 o 0) y `valor?`; tres pasos a mano; `valor-de`, de gran paso y sin detectar errores, y `resultado` (el número o el símbolo `funcion`); el factorial con Z de 0, 3, 4 y 10. Trae `valor-de` porque sin un evaluador no hay factorial: 9-8-01 C lo completa con los errores. |
| 9-8-01 | práctica | El evaluador | PLLC-ej-evaluacion-uniforme, TAPL-5.3.8 | ejercicios/capitulo-09/9-8-01-evaluador.scm | 3 | F1 y `PP`. La línea principal de la etapa. PLLC-ej-evaluacion-uniforme: `evaluado`, que da pasos por valor (sin reducir dentro de una λ) hasta un valor o un estado trabado, informado como el símbolo `error` (por ejemplo, sumar una abstracción), con un tope de pasos. TAPL-5.3.8: `evaluado-gran-paso`, recursivo sobre la forma del término. `PP`: los dos dan lo mismo en todos los programas de prueba; pruebas fijas con aritmética, `si0`, orden superior, recursión con Z y Y en orden normal (con el reductor de 9.5 ampliado con δ). Escrito (27/12/2026): A `paso-de-evaluacion` (por valor, de izquierda a derecha, `#f` si es un valor o está trabado), B `evaluado t tope` (un valor, `error` o `demasiados-pasos`; el tope cuenta pasos, como en 9.5), C `evaluado-gran-paso t` (sin tope). Una variable suelta está trabada. La recursión con Y en orden normal va en una tabla `predecir` de siete filas, con un contexto compacto que trae el evaluador y el reductor de 9.5 con la regla δ (`paso-normal-con-delta`): Z por valor, Y por valor (`demasiados-pasos`), Y y Z en orden normal, con el factorial de 4. Una alternativa, `con-auxiliares`. |
| 9-8-02 | práctica | and y let por sustitución | 61A-L6.1d, 61A-H6.6 | ejercicios/capitulo-09/9-8-02-y-y-sea.scm | 2 | F1. Del evaluador `scheme-1` de CS61A, con el lenguaje de 9-8-iswim: 61A-L6.1d, una forma `(y M N)` que no evalúa N si M da 0 (el falso del lenguaje), deteniéndose en el primer falso; 61A-H6.6, `(sea x M N)`, un `let` de una variable evaluado por sustitución. El enunciado fija la sintaxis y el falso. Escrito (27/12/2026): una sola función, `evaluado-ampliado t tope`; `(y M N)` vale lo que `(si0 M 0 N)` y `(sea x M N)` lo que `((λ x N) M)`. Solución por traducción (`en-el-nucleo`) y alternativa `con-reglas-propias` (paso, libres y sustitución con las dos formas). Verificar compara solo números, `error` y `demasiados-pasos`. |
| 9-8-03 | práctica | Un map para el evaluador | 61A-L6.1c, 61A-H6.5 | ejercicios/capitulo-09/9-8-03-map-del-evaluador.scm | 2 | Tabla `clasificar` y F1. 61A-L6.1c: por qué el `map` de Scheme del evaluador sirve para aplicar una primitiva a una lista de valores y no una λ del lenguaje (una λ del lenguaje es un dato, no un procedimiento de Scheme), en frases verdaderas o falsas. 61A-H6.5: un `mapeo` escrito en el propio lenguaje, con listas codificadas (6-6-08, véase) o con una primitiva de pares agregada; el enunciado elige la segunda. Escrito (27/12/2026): la tabla `clasificar` tiene siete frases; el ejercicio define el término `mapeo-del-lenguaje`, con Z, sobre un evaluador compacto dado que agrega `vacia`, `(par M N)`, los nombres conocidos `primero` y `resto`, y `(si-vacia M N P)`. Alternativa `por-autoaplicacion`. |
| 9-8-04 | práctica | La línea mal escrita | 61A-MT2-2.P5 | ejercicios/capitulo-09/9-8-04-linea-mal-escrita.scm | 2 | F7. De 61A-MT2-2.P5: el bloque trae el evaluador de 9-8-01 con un error sembrado en una línea (la sustitución que no se detiene en una λ que repite el parámetro) y casos de prueba que fallan; el estudiante define el caso más chico que delata el error y, en una tabla `clasificar`, cuál de cinco líneas está mal. Evaluador y error propios. Escrito (27/12/2026): el error está en la regla 4 de `sustituido`, que compara el parámetro con `n` en lugar de `x`. A `programa-delator`, de a lo sumo 6 nodos (el mínimo tiene 5); B corregir la línea en el bloque; tabla `clasificar` de cinco líneas, `bien` o `mal`. Alternativa `otra-correccion`. |
| 9-8-05 | práctica | Un entorno en lugar de sustituir | RFSE-ej-entorno-sin-captura | ejercicios/capitulo-09/9-8-05-entorno-en-lugar-de-sustituir.scm | 3 | Tabla `clasificar`. De RFSE-ej-entorno-sin-captura: un evaluador que guarda los argumentos en una lista de asociación en lugar de sustituirlos no necesita renombrar; pero si la función no guarda el entorno donde se creó, una variable libre del cuerpo se busca en el de la llamada (el error que señala la nota de 1995 al `eval` original). Frases verdaderas o falsas y dos programas chicos con `predecir` del resultado de cada evaluador (dados en el contexto). Anticipa el entorno del capítulo 10 y las clausuras de su etapa optativa, y el modelo de entornos de la Parte III. Escrito (27/12/2026): solo tablas. El contexto trae `valor-con-clausuras` y `valor-sin-clausuras`; seis filas `predecir` (tres programas con cada evaluador; una variable sin valor es un error de Scheme, y la fila se responde `error`) y ocho frases `clasificar`. |

## Fuera del capítulo 9

Ninguna fuente destinada al capítulo 9 sale de él: los 37 ids del extracto están en las tablas de
arriba (las dos etapas optativas reciben las filas de TAPL sobre De Bruijn y las del evaluador
`scheme-1`, que el catálogo del capítulo 6 mandaba aquí). Lo que sigue no tiene id en el extracto y
se registra para que nadie lo busque aquí: las máquinas CC, SCC, CK y CEK de *Programming Languages
and Lambda Calculi*, cap. 7 (fila de resumen de `felleisen-flatt-pllc.md`, «I 9, I 10, IV», hoy `IV`), van a
la Parte IV, como decide `plan/parte-1.md`; la reducción estándar y su teorema (cap. 6 del mismo
libro, «I 9, fuera») quedan fuera del curso, salvo los contextos de 9-4-04.

| fuente | motivo | destino |
|---|---|---|

## Correcciones a los bancos

Aplicadas el 15 de diciembre de 2026.

- `maclennan.md`, `ML-10.17`: la columna «duplicado de» dice «el capítulo 6 lo toma en 6.4 y el
  capítulo 9 lo reutiliza»; el catálogo del capítulo 6 lo mandó entero aquí (en 6.4 la sustitución
  se hace a mano, 6-4-03). Proponer «afín a P5-CE9; 6-4-03 la hace a mano, 9-3-01 la programa». **Aplicado (15/12/2026).**
- `mit-6001.md`, nota de la línea 1238 («fresco (P5-CE9) para 6.4»): el símbolo nuevo se programa en
  9-3-01; 6.4 solo lo usa a mano. Actualizar la nota. **Aplicado (15/12/2026):** la nota dice que el símbolo fresco es del capítulo 9, que lo programa en 9-3-01, y que 6.4 lo usa a mano.
- `calculo-lambda-tutoriales.md`, `TAPL-6.1.1` y `TAPL-6.1.5`: el «duplicado de» cita
  `C311-F15-a2-D2` y `HtDP2e-ej-517`; el ítem del curso que ya pasa a índices es 6-4-20 (con
  `C311-a3-1` y `HtDP2e-ej-517`). Agregar «véase 6-4-20». **Aplicado (15/12/2026).**
- `calculo-lambda-tutoriales.md`, `CBN-3-estandar`: la adaptación dice «base de un paso por
  necesidad en el reductor»; aquí es la parte C, de dificultad 3, de 9-4-03, que puede quedar en una
  tabla si la versión pura no cabe (ver la nota del ítem). Anotar el destino alternativo: el
  intérprete perezoso de la Parte III. **Aplicado (15/12/2026)**, en la columna de adaptación.
- `berkeley-cs61a-cs3.md`, `61A-L6.1c`, `61A-L6.1d`, `61A-H6.5`, `61A-H6.6`, `61A-MT2-2.P5`: la
  ubicación `I 9` es correcta; agregar «etapa optativa 9.8, sobre un evaluador propio, no sobre
  `scheme-1`». **Aplicado (15/12/2026)**, en la celda de ubicación, que sigue empezando con `I 9`.
- `felleisen-flatt-pllc.md`, fila de resumen del cap. 7 (*Machines*): la ubicación «I 9, I 10, IV»
  contradice `plan/parte-1.md` («las máquinas … van a la Parte IV»). Proponer «IV». **Aplicado (15/12/2026):** la fila de resumen dice `IV`; también se corrigieron las adaptaciones de `PLLC-7.2` y `PLLC-7.8` («etapa opcional del reductor/evaluador») y las cifras del banco (proyectos 17 → 7, Parte IV 17 → 27).

## Cambios propuestos al plan

Aplicados el 15 de diciembre de 2026 en `plan/parte-1.md` (los valores por omisión, en «Decisiones pendientes de confirmar», Capítulos 7 a 10).

1. **El reductor y Verificar.** En «Capítulos 7 a 10», reemplazar «El reductor del capítulo 9
   también es el motor con que Verificar comprueba los ejercicios de reducción de 6.4–6.7. Las
   pruebas ocultas de esos ejercicios usan una copia de la solución.» por: «Verificar comprueba las
   tablas de términos de 6.4–6.7 con `src/core/predict/alpha.ts` y `beta.ts`
   (`; comparar: alfa` y `; comparar: beta`), en TypeScript. El reductor del capítulo 9 escribe en
   Scheme la misma especificación (orden normal, el nombre nuevo `x1`, `x2`, …, los topes de 1000
   pasos y 2000 nodos), así que sus resultados coinciden con los que aceptan esas tablas; las pruebas
   ocultas del capítulo usan una copia de su solución.» Lo mismo en `cursos-anteriores.md`: la
   «Ventaja» del proyecto D (sección 5) y el punto 4 de «Para Verificar» (sección 10), que preveían
   las herramientas de los formatos 4 y 5 escritas en Scheme y corriendo en Hoot. **Aplicado (15/12/2026)**, en «Capítulos 7 a 10» («El reductor y Verificar») y en `cursos-anteriores.md`, sección 5.D («Verificar») y sección 10, punto 4.
2. **Prueba de contrato (infraestructura, optativa).** Un test de `make unit-hoot` que cargue la
   solución de 9-5-01 (y la de 9-5-05, con números y aplicación currificada) en Hoot y compare su
   forma normal con `normalForm` de `beta.ts` sobre los mismos términos: las tablas `beta` de 6.6 y
   6.7 y las tres colecciones del capítulo. Si alguno cambia, los dos dejan de coincidir y la CI lo
   dice. Se escribe con el capítulo, no antes. **Aplicado (15/12/2026)**, en el mismo párrafo: se escribe con el capítulo, no antes.
3. **Tabla «Capítulos 7 a 10», fila del 9.** «Supone» puede decir «4.5, cap. 5 y 6.4–6.7, con lo
   que suponen (3.8 para los conjuntos de variables; 1.2 y 1.9 para los caracteres del lector)».
   Las etapas: 9.1 leer la notación, 9.2 libres y ligadas, 9.3 sustitución sin captura, 9.4 redex y
   un paso, 9.5 forma normal con tope, 9.6 grafo de reducción, 9.7 (optativa) términos sin nombres,
   9.8 (optativa) evaluador por sustitución con primitivas. **Aplicado (15/12/2026)**, en la fila del 9 (con las dos optativas) y en la lista «Etapas».
4. **La respuesta `sin-forma-normal`.** Es un símbolo que devuelve el reductor, no una palabra de
   las tablas: una fila `predecir` cuyo valor es ese símbolo se responde `sin-forma-normal`, y
   `no-termina` queda para un cálculo de Scheme que no termina. Anotarlo en «Decisiones», junto a
   las palabras de respuesta. **Aplicado (15/12/2026)**, en «Decisiones», bajo «Comparación».
5. **Presupuesto y roles de los proyectos:** los del borrador del capítulo 7 (núcleo de 7 a 8 h en
   lugar de la práctica sugerida de las semanas 5 y 6; un ★ es una etapa; las etapas optativas sin
   ★). El núcleo del 9 son 7 h 50, contando que quien lo elige ya leyó 6.4–6.7. **Aplicado (15/12/2026)**, una sola vez, en «Decisiones», «Proyectos», y en «Etapas» (quien lo elige en la semana 5 lee antes 6.4–6.7).
