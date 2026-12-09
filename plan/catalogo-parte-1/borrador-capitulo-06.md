# Catálogo del capítulo 6 — Evaluación diferida y cálculo lambda (borrador)

Este archivo revisa el plan de secciones del capítulo 6 y decide, para cada ítem fuente del
capítulo, en qué ítem del curso se convierte. Es la entrada de quienes escriben los ejemplos y
ejercicios de cada sección. Lleva el prefijo `borrador-` para que `make catalogo` no lo haga cumplir
hasta que el capítulo esté escrito; después se renombra a `capitulo-06.md`.

**Fuentes.** Las filas de `plan/banco-de-ejercicios/*.md` con ubicación en el capítulo 6 (ocho
inventarios: `fixnum-days.md` y `ejercicios-resueltos.md` no tienen ninguna), y el material de FRSF
citado en [cursos-anteriores.md](../cursos-anteriores.md), secciones 4 y 9 (ids `FRSF-…`, que
`make catalogo` no exige). [L-99](../l-99.md) no asigna ningún problema a este capítulo, y la tabla
«Fuera» del capítulo 1 no manda nada aquí. Los ids son los de cada inventario: los de 6.001 van sin
el prefijo `MIT-` que usa `cursos-anteriores.md`.

Las filas que nombran el capítulo 6 solo como destino secundario (`FRBA-S2/M4a`, `FRBA-S4`,
`FRBA08-G3-1.13`, `UVA-P1-1`, `TYS-4.4-ej3`, `FT96-PS9-T1`, `L19-ej7`, `L21-ej7`, `V-7B`,
`6037-L7`, `HtDP2e-mp-28.3`, `P2-EC`, `FRBA-P2019 Thanos`, `FRBA-P2025 Perruna`, `CHI-T11-3/4`,
`FRBA-P (resto)`, `UNAM-P4/P6/P7`) se catalogan en su capítulo principal; aquí, cuando sirven, se
citan en las notas con «véase».

**Roles.**

- `texto`: ejemplo trabajado en `seccion-6-M.md`, explicado a fondo (qué calcula, cada forma nueva,
  una traza o una reducción paso a paso, variaciones). Archivo `ejemplos/capitulo-06/6-M-<nombre>.scm`,
  con `; ⇒ v` después de cada forma.
- `★`: ejercicio del recorrido mínimo de la semana, en `seccion-6-M.md` (los capítulos 2 a 6
  conservan los ★ en el texto).
- `práctica`: ejercicio de la página `practica-6-M.md`, ordenado por dificultad.

**Ids y archivos.** Los ejemplos se llaman `6-M-<nombre>`; los ejercicios, `6-M-KK` (dos dígitos),
primero los ★ y después la práctica de dificultad (1) a (3), con archivo
`ejercicios/capitulo-06/6-M-KK-<nombre>.scm`. Nombres en castellano, kebab-case y ASCII.

**Columnas.** `fuentes` lista todos los ids fundidos en el ítem, el principal primero; «—» marca un
ítem propio, sin fuente. Una fila agrupada de un inventario (`MK-ED-1..9`, `C311-a2`, `6037-rec7`…)
puede repartirse en varios ítems; las `notas` dicen qué parte toma cada uno. Las `notas` dicen
también la adaptación (versión pura, de Haskell, Python o notación matemática a R5RS, datos
propios), lo que el ítem supone de otros capítulos y el **formato de respuesta**:

- `F1`: escribir una definición; Verificar corre las pruebas ocultas. Es el formato por omisión.
- `predecir`, `clasificar`, `escribir`: las tablas de filas con corrección inmediata
  (`;;; predecir`, `;;; clasificar`, `;;; escribir`; ver `.progreso/predecir-inmediato.md` y la
  decisión «Predecir el valor con interacción inmediata» de `plan/parte-1.md`). Nunca
  `(define respuesta-N …)`. Una respuesta de `predecir` es el valor como lo escribe el intérprete o
  una de las palabras `error`, `no-termina`, `procedimiento`, `promesa` y `nada` (`promesa`, para
  el valor de un `delay`, está hecha desde el 9/12/2026; ver «Decisiones para el autor»).
- **Términos como respuesta** (Formatos 4 y 5 de `cursos-anteriores.md`, sección 3): una fila
  `escribir` cuya respuesta es la lista del término, `'(λ x (x y))`. La comparación es textual, así
  que el enunciado fija el nombre nuevo cuando un paso pide renombrar («la primera letra libre de
  `u v w`»). Las preguntas sobre un término (¿forma normal?, ¿libre o ligada?, ¿qué regla?) son filas
  `clasificar`.
- `F7` (encontrar el error), `F10` (dar un ejemplo de dato que cumpla un predicado), `F15` (dos
  representaciones, las mismas pruebas), `F16` (restricción de forma: Verificar mira el código),
  como en la sección 3 de `cursos-anteriores.md`.
- `DG`: **demostración guiada**, el formato de las pruebas por inducción de 6.8 (ver «Cómo se
  verifica una demostración» en el plan de 6.8).

**Movidos.** Dentro del capítulo, un ítem pasa a la sección donde está lo que pide: la nota lo dice.
Fuera del capítulo, lo que es una etapa de un proyecto (el reductor del capítulo 9, la base de datos
del 8, el evaluador del 10) va a la tabla «Fuera del capítulo 6».

**Conteos.** 624 ids fuente del extracto (todos de los inventarios; ninguno de L-99), todos en filas del
catálogo; además, 31 ids que llegan de otros capítulos y 31 ids FRSF. 186 ítems del curso: 24 ejemplos
`texto`, 15 ★ y 147 de práctica. La tabla «Fuera» tiene 9 filas con 28 ids: 17 van a los proyectos del
capítulo 9 (reductor), 7 al 8 (base de datos) y 1 al 10 (evaluador); 2 al capítulo 3 y 1 a la Parte III. Una
sola fila agrupada se reparte entre dos ítems a propósito: `MK-ED-1..9` (6-3-01 y 6-3-20).

**Fuentes de los bancos nuevos.** Los 241 ids de `calculo-lambda-tutoriales`, `michaelson`, `felleisen-flatt-pllc`, `articulos-enfoque` y `drawing-programs` con ubicación en el capítulo 6 (más los que otros capítulos mandan aquí) llegaron después de escribir este catálogo. Se acreditan, por afinidad temática, en la columna `fuentes` del ítem de la misma sección (la nota del ítem lo dice); los que pedían un ejercicio sin afín ocupan 8 filas nuevas de práctica (`6-1-09`, `6-3-41`, `6-5-08`, `6-6-17`, `6-7-08`, `6-8-50`, `6-8-51`, `6-8-52`). Quien escriba la sección revisa cada acreditación: si el detalle de una fuente no cabe en el ítem, se agrega al reescribir las notas. Casi todos son demostraciones (6.8) y ejercicios de cálculo lambda (6.4 a 6.7), que se funden con los ítems afines.

| Sección | texto | ★ | práctica | ids fuente |
|---|---|---|---|---|
| 6.1 Orden de evaluación | 3 | 2 | 7 | 50 |
| 6.2 Evaluación diferida | 3 | 1 | 4 | 24 |
| 6.3 Flujos y listas infinitas | 4 | 2 | 39 | 120 |
| 6.4 Cálculo lambda: sintaxis | 4 | 3 | 19 | 75 |
| 6.5 Reducción y formas normales | 3 | 3 | 5 | 48 |
| 6.6 Codificar datos | 3 | 1 | 16 | 122 |
| 6.7 Recursión sin nombres | 2 | 1 | 7 | 58 |
| 6.8 Prueba por inducción | 2 | 2 | 50 | 127 |
| **Total** | **24** | **15** | **147** | |

La columna «ids fuente» cuenta los ids distintos de las filas de cada sección, sin los FRSF. Las horas
de la semana no cambian: los ítems nuevos son práctica optativa.

## Plan de secciones

### El capítulo en una página

- **Qué cubre.** Los temas del programa de Paradigmas de UTN que el resto de la Parte I no trata
  ([utn-paradigmas-programa.md](../utn-paradigmas-programa.md)): orden de evaluación, evaluación
  diferida y listas infinitas (FRBA, FRC, FRRo), cálculo lambda con regla β, estrategias, forma
  normal, redex y grafo de reducción (Unidad 6 de FRSF, y San Francisco), y prueba por inducción
  (FRBA).
- **Dos mitades.** 6.1–6.3 siguen en Scheme y se apoyan en los capítulos 3 a 5. 6.4–6.7 se leen
  solas: su texto y sus ★ suponen solo el capítulo 1 y el modelo de sustitución de 2.6, porque FRSF
  dicta el cálculo lambda (Unidad 6) antes que Scheme (Unidad 7) y una cursada que siga ese orden
  las lee en la segunda semana. Por eso los ★ de 6.4–6.7 se resuelven con tablas de filas (términos
  escritos como listas, preguntas de clasificación) o con `lambda` aplicadas, nunca escribiendo
  funciones recursivas sobre términos. Los ejercicios de práctica que sí las escriben dicen en la
  nota qué suponen («supone 4.5»). 6.8 vuelve a Scheme y prueba propiedades de las funciones de los
  capítulos 3 a 5.
- **El proyecto del capítulo 9.** El reductor (leer la notación de la cátedra, variables libres y
  ligadas como función, lista de redex, sustitución sin captura con símbolo fresco, un paso β,
  forma normal con tope, grafo de reducción) no se escribe aquí. 6.4–6.7 enseñan el cálculo a mano
  y manipulaciones chicas de términos; las filas de los bancos que son etapas del reductor van a
  «Fuera». Verificar comprueba las tablas de términos de 6.4–6.7 con una copia de la solución del
  reductor, oculta, como dice `plan/parte-1.md`.
- **Notación.** El texto usa la de la cátedra con KaTeX: $\lambda x.M$, $(M\,N)$, $[N/x]M$,
  $\to_\beta$, y ⊥ ($\bot$) para un cálculo que no termina. En Scheme, el código escribe siempre
  `lambda`, y los términos son datos: `'(λ x M)` y `'(M N)`. La notación de MacLennan se menciona
  una vez, en 6.4.
- **Formas.** `delay` y `force` (anticipadas en 1.9), flujos como `(cons a (delay resto))`, sin
  macros ni `cons-stream`. Nada nuevo de sintaxis: el capítulo 1 ya mostró `λ` y `#\λ`.

### Presupuesto de la semana

| Sección | Lectura | ★ | Práctica sugerida | Total |
|---|---|---|---|---|
| 6.1 Orden de evaluación | 25 min | 25 min (2) | 25 min | 1 h 15 |
| 6.2 Evaluación diferida | 25 min | 15 min (1) | 20 min | 1 h |
| 6.3 Flujos y listas infinitas | 40 min | 30 min (2) | 40 min | 1 h 50 |
| 6.4 Cálculo lambda: sintaxis | 30 min | 30 min (3) | 25 min | 1 h 25 |
| 6.5 Reducción y formas normales | 35 min | 35 min (3) | 35 min | 1 h 45 |
| 6.6 Codificar datos | 25 min | 20 min (1) | 30 min | 1 h 15 |
| 6.7 Recursión sin nombres | 25 min | 15 min (1) | 20 min | 1 h |
| 6.8 Prueba por inducción | 35 min | 30 min (2) | 45 min | 1 h 50 |
| **Total** | **4 h** | **3 h 20 (15)** | **4 h** | **11 h 20** |

- Los 15 ★ son más cortos que los de los capítulos 3 a 5: ocho son tablas de filas que se
  responden en 10 a 15 minutos.
- La «práctica sugerida» es una selección de unas 4 h, que `index.md` lista en `## Ejercicios`
  bajo «Para seguir»: 6-1-04, 6-2-02, 6-3-06, 6-3-07, 6-3-13, 6-4-05, 6-4-11, 6-5-06, 6-6-02,
  6-6-07, 6-7-02, 6-8-09, 6-8-08. El resto de la práctica queda para quien quiera más, como en los
  otros capítulos.
- El proyecto integrador empieza en la semana 5 (decisión «Semana 6» de `plan/parte-1.md`): la
  semana 6 no lo carga entero.

### 6.1 Orden de evaluación (1 h 15)

- **Contenido.** La regla de los operandos del modelo de sustitución (2.6) admite dos órdenes:
  aplicativo (por valor: primero los argumentos) y normal (por nombre: primero el cuerpo). Con
  expresiones puras, si los dos terminan, dan el mismo valor (vuelve 2.2); cambian cuánto trabajo
  se hace y si se termina. ⊥ es el «valor» de un cálculo que no termina: una función es estricta si
  $f(\bot) = \bot$. Funciones parciales y totales. `if`, `cond`, `and` y `or` no son procedimientos:
  son indulgentes (no estrictas) en algunos argumentos, y por eso son formas especiales.
- **Ejemplos `texto`.** `6-1-dos-ordenes` (la misma llamada trazada en los dos órdenes, contando
  evaluaciones), `6-1-bot` (una búsqueda que a veces no termina: ⊥ y la palabra `no-termina` de las
  tablas), `6-1-formas-especiales` (estricto frente a indulgente).
- **★.** 6-1-01 (predecir en cada orden; incluye la opción múltiple de FRSF sobre la estrategia de
  Scheme) y 6-1-02 (un `si` escrito como procedimiento).
- **Enfoque.** Predecir antes de explicar (*The Little Schemer*, 4.2 de su banco): cada ejemplo
  abre con dos o tres filas para predecir. Los ejemplos que en las fuentes imprimen o usan un
  contador pasan a contar evaluaciones como valor devuelto. ⊥ se escribe solo en el texto; en las
  tablas, la respuesta es `no-termina` (5 s en el navegador).
- **Recuadro «La misma idea en Haskell / ML».** ML evalúa por valor, como Scheme: sus `if`,
  `andalso` y `orelse` son formas especiales. Haskell evalúa por necesidad: un `si` definido como
  función común funciona, y `&&` es una función de la biblioteca. Aquí va la evaluación estricta de
  ML que pide el plan.
- **Diagramas.** Un DOT del árbol de `(cuadrado (+ 3 4))` con las dos trazas al lado (o una tabla de
  dos columnas); un Mermaid de flujo: procedimiento (evaluar todo, aplicar) frente a `if` (evaluar la
  condición, elegir una rama).

### 6.2 Evaluación diferida (1 h)

- **Contenido.** `delay` arma una promesa sin evaluar; `force` la cumple y guarda el valor, así que
  se evalúa a lo sumo una vez. Un procedimiento sin argumentos, `(lambda () e)`, también demora,
  pero recalcula cada vez: la diferencia se ve en el costo, no en el valor. Datos definidos por
  recursión (los naturales como 0 seguido de los sucesores de sí mismos): con evaluación ansiosa, su
  primer elemento es ⊥.
- **Ejemplos `texto`.** `6-2-promesas`, `6-2-naturales-perezosos`, `6-2-una-sola-vez`.
- **★.** 6-2-01 (diferir la lista entera o cada elemento).
- **Enfoque.** Las formas no son nuevas (1.9): la sección explica para qué sirven. La memoria de la
  promesa necesita una asignación por dentro, que la Parte II muestra; aquí se observa por el costo
  (un Fibonacci sobre una lista infinita: exponencial con procedimientos sin argumentos, lineal con
  promesas).
- **Recuadro «La misma idea en Haskell / ML».** Haskell es perezoso por omisión: toda expresión es
  una promesa, y `head`, `take` y `sum` sobre una lista infinita constante muestran qué termina y
  qué no (de `FRBA-M4c`, con una metáfora propia). ML es estricto y demora a mano con `fn () => e`.
- **Diagramas.** `dot cajas` de un par cuya cola es una promesa (una caja con borde punteado), antes
  y después de forzarla.

### 6.3 Flujos y listas infinitas (1 h 50)

- **Contenido.** Un flujo es un par cuya cola es una promesa: `(cons a (delay resto))`, con
  selectores propios (`cabeza`, `cola`, `primeros`, `elemento`) y sin caso base. Flujos de unos y de
  naturales; `mapa-flujo` y `filtrar-flujo`; la criba de Eratóstenes; flujos definidos a partir de
  sí mismos (los naturales sumando unos). Otra representación de una secuencia infinita: una función
  de los naturales (MacLennan 7.4), sin compartir lo ya calculado.
- **Ejemplos `texto`.** `6-3-flujos`, `6-3-criba`, `6-3-implicitos`, `6-3-secuencias`.
  `6-3-flujos` incluye `mapa-flujo`; la criba usa un filtro propio, `sin-multiplos`, que el
  ejercicio 6-3-07 generaliza en `filtrar-flujo`.
- **★.** 6-3-01 (iterar y buscar en un flujo) y 6-3-02 (Fibonacci y factoriales definidos a partir
  de sí mismos): los «primeros n primos de un flujo» del plan quedan en el ejemplo de la criba.
- **Enfoque.** Cada flujo nuevo se prueba con `(primeros n f)`, que es una lista: las tablas nunca
  piden el valor de un flujo entero (se escribe con una promesa ilegible). Los ejercicios de la
  práctica usan aritmética exacta (series de potencias con racionales). Supone 3.2–3.5 y 5.1–5.6.
- **Recuadro «La misma idea en Haskell / ML».** `take 10 [1..]`, `iterate`, `cycle` y la lista de
  Fibonacci con `zipWith`; listas por comprensión (`[x*x | x <- [1..20], odd x]` y los primos de
  una comprensión infinita), con ejemplos propios inspirados en `UNAM-P5-H`.
- **Diagramas.** `dot cajas` de `unos` después de forzar la cola (el par apunta a sí mismo); un
  Mermaid de la criba como una cadena de filtros.

### 6.4 Cálculo lambda: sintaxis (1 h 25)

- **Contenido.** Gramática de la cátedra: variable, abstracción $\lambda x.M$, aplicación $(M\,N)$
  siempre entre paréntesis; qué es y qué no es un término; aplicación y abstracción funcional.
  Ligaduras: sitio de ligadura, alcance, apariciones libres y ligadas (primero en notaciones
  conocidas: $\sum$, $\int$, $\{x \mid \dots\}$). Sustitución $[N/x]M$ con las seis reglas de la
  cátedra; captura y renombre α. Varios parámetros por currificación; `let` como abstracción
  aplicada. Los términos como listas `(λ x M)` y `(M N)`, y su escritura en la notación de la
  cátedra.
- **Ejemplos `texto`.** `6-4-terminos`, `6-4-ligaduras`, `6-4-sustitucion`, `6-4-azucar`.
- **★.** 6-4-01 (¿es un término?, y su forma de lista), 6-4-02 (libres y ligadas, en tabla),
  6-4-03 (sustituciones con las seis reglas). Preparan el Ej. 2 de los parciales de FRSF.
- **Enfoque.** Todo se hace primero a mano, en la notación de la cátedra, y después se escribe como
  lista. El ejemplo `6-4-terminos` muestra la función que escribe una lista en la notación de la
  cátedra (recursión por casos, legible con el capítulo 1); leer la notación de la cátedra es la
  primera etapa del capítulo 9. La práctica tiene un bloque «Programas como datos» (construir
  `lambda`, `or` y `cond` como listas), que supone 1.4 y 4.5.
- **Recuadro «La misma idea en Haskell / ML».** `\x -> e` y `fn x => e`; todas las funciones de
  Haskell están currificadas; `let` y `where` (de `ML-8-ej10`).
- **Diagramas.** DOT del árbol de un término, con una flecha punteada de cada aparición ligada a su
  λ; el mismo árbol después de una sustitución que captura y de la que renombra.

### 6.5 Reducción y formas normales (1 h 45)

- **Contenido.** Regla β: $(\lambda x.M\;N) \to_\beta [N/x]M$, el «reemplazar el argumento nominal
  por el argumento efectivo» de la cátedra; es la regla de aplicación del modelo de sustitución de
  2.6. Redex; forma normal; términos sin forma normal ($\Omega$). Estrategias: orden normal (el redex
  de más afuera a la izquierda) y orden aplicativo (el de más adentro a la izquierda); un término
  que llega a forma normal en un orden y no en el otro. Existencia y unicidad de la forma normal:
  propiedad del diamante y teorema de Church-Rosser, sin demostración; el orden normal encuentra la
  forma normal si existe. Grafo de reducción.
- **Ejemplos `texto`.** `6-5-regla-beta`, `6-5-estrategias`, `6-5-church-rosser`.
- **★.** 6-5-01 (redex y forma normal), 6-5-02 (forma normal paso a paso, con la estrategia: el Ej.
  2c de los parciales), 6-5-03 (opción múltiple como el Ej. 1 de los parciales).
- **Enfoque.** Cada reducción se escribe un paso por renglón, con el redex elegido y la regla. El
  grafo de reducción, que la Unidad 6 de FRSF nombra y ninguna fuente trae, es material propio
  (6-5-06).
- **Diagramas.** Mermaid con etiquetas KaTeX: el grafo de reducción de un término chico (nodos con
  los términos, aristas $\to_\beta$), el diamante de Church-Rosser, y $\Omega$ como un nodo con un
  lazo.

### 6.6 Codificar datos (1 h 15)

- **Contenido.** En el cálculo puro no hay booleanos, pares ni números: se codifican con funciones.
  Booleanos como funciones que eligen, `si`, `no`, `y`; pares; numerales de Church como «repetir n
  veces». Cada codificación se escribe dos veces: como `lambda` de Scheme (que se ejecuta y se
  convierte a un valor de Scheme para probarla) y como término (que se reduce a mano).
- **Ejemplos `texto`.** `6-6-booleanos`, `6-6-pares`, `6-6-numerales`.
- **★.** 6-6-01 (los repetidores: cero, uno, sucesor y las conversiones).
- **Enfoque.** El `si` codificado, en Scheme, evalúa sus dos ramas (orden aplicativo, 6.1): para
  recursiones sobre números codificados, las ramas se demoran con `(lambda () …)`. Lo usan los
  ejercicios de resta, producto y cociente. El material de FRSF (`FRSF-lambda-extra`) está marcado
  por la cátedra como fuera de examen: la sección lo dice.
- **Recuadro «La misma idea en Haskell / ML».** Un numeral de Church tiene tipo
  `(a -> a) -> a -> a`; en Haskell y ML los datos se declaran (`data Bool = False | True`) en lugar
  de codificarse.
- **Diagramas.** Ninguno: una tabla con cada codificación en Scheme y como término.

### 6.7 Recursión sin nombres (1 h)

- **Contenido.** Sin `define`, una función no puede llamarse a sí misma. Se arma el largo de una
  lista para listas de hasta 0, 1 y 2 elementos, se abstrae la fábrica, se la aplica a sí misma, y se
  llega al combinador. En el cálculo lambda, Y funciona con orden normal; en Scheme (orden aplicativo)
  su expansión no termina, y la versión que corre demora la autoaplicación con una `lambda` (expansión
  η): es el combinador que suele llamarse Z.
- **Ejemplos `texto`.** `6-7-largo-sin-nombre`, `6-7-combinador-y`.
- **★.** 6-7-01 (una suma recursiva sin `define`, pasándose a sí misma).
- **Enfoque.** El de *The Little Schemer* (4.8 de su banco): cada paso es una transformación chica
  de un programa que funciona, en Scheme, y el término en notación de la cátedra recién al final. El
  paso que no termina es una fila con respuesta `no-termina`, nunca un bloque que haya que detener a
  mano.
- **Recuadro «La misma idea en Haskell / ML».** `\x -> x x` no tiene tipo en Haskell ni en ML: la
  recursión viene de `let rec` (ML) o de las definiciones recursivas (Haskell, donde `fix` se define
  recursivamente).
- **Diagramas.** Un Mermaid de la cadena de transformaciones (largo₀, largo₁, fábrica, autoaplicación,
  Z).

### 6.8 Prueba por inducción (1 h 50)

- **Contenido.** Inducción sobre los naturales (caso base, hipótesis inductiva, paso, conclusión) y
  estructural sobre listas, a partir de las ecuaciones de cada definición. La hipótesis inductiva es
  el «pensar en una capa» del diseño en cuatro pasos (1-8-suma-hasta): la prueba justifica la
  confianza en la llamada recursiva. Una prueba también exige que la función termine. Prueba frente
  a prueba de casos: probar en muchas entradas no demuestra.
- **Ejemplos `texto`.** `6-8-naturales` (el factorial, con la fila de fichas de dominó de FRBA que
  ya usa 1-8-factorial) y `6-8-listas` (`longitud` y `map`).
- **★.** 6-8-01 (la longitud de una concatenación) y 6-8-02 (la suma de las potencias de 2). La
  decisión «Semana 6» de `plan/parte-1.md` permite hasta una docena de ★ en 6.8; con 30 minutos
  para los ★ de la sección, entran dos. Las otras 47 demostraciones van a la práctica.
- **Cómo se verifica una demostración (propuesta).** Una `DG` es un archivo de tablas:
  1. `;;; contexto`: las definiciones que se usan (`concatenar`, `longitud`…) y unos testigos
     (listas o números concretos, elegidos para que los errores comunes den otro valor).
  2. `;;; clasificar`: una fila por paso de la prueba, escrito como igualdad
     (`"(longitud (concatenar (cons x r) b)) = (longitud (cons x (concatenar r b)))"`), y un menú de
     justificaciones fijo para el capítulo: «definición de f», «hipótesis inductiva», «caso base»,
     «propiedad ya probada», «aritmética», «no vale». La última sirve para las pruebas que se traban
     (CA-2.3) y para los pasos falsos sembrados.
  3. `;;; escribir`: los huecos de la prueba (el lado derecho después de aplicar la hipótesis, el
     enunciado del caso base). El navegador evalúa la expresión del estudiante sobre los testigos y
     la compara con la de la solución.
  4. Una fila `predecir` final, «¿qué da comprobar la propiedad en 200 listas al azar?», con
     `aleatorio` y una semilla fija: la respuesta es `#t`, la CI comprueba así que la propiedad es
     verdadera, y la solución explica por qué ese `#t` no es una demostración.

  La solución trae la prueba completa, escrita. **Motivo:** las tres opciones del pedido se
  combinan sin herramientas nuevas, porque las filas ya existen. Clasificar los pasos comprueba el
  razonamiento, no solo el resultado; los huecos obligan a escribir los términos; la fila final
  separa probar de demostrar y es la prueba de la CI. Probar solo en muchas entradas (la tercera
  opción sola) no mira nada de lo que el estudiante escribe, y una prueba con huecos sin las
  justificaciones se completa copiando la definición.
- **Enfoque.** El de *Concrete Abstractions* (4.2 de su banco): recursión e inducción juntas, con
  datos propios. MacLennan da las propiedades; el curso toma las que tocan funciones de los
  capítulos 3 a 5 y agrupa las series largas (las siete partes de `iguales?`) en un solo ítem.
- **Recuadro «La misma idea en Haskell / ML».** En Haskell la prueba se escribe sobre las
  ecuaciones con patrones (`length [] = 0`, `length (x:xs) = 1 + length xs`): el razonamiento
  ecuacional de los libros de Bird y de Hutton.
- **Diagramas.** Un Mermaid de la fila de fichas: caso base, paso, conclusión.

## 6.1 Orden de evaluación

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-1-dos-ordenes | texto | Aplicativo y normal, paso a paso | L21-ej1, L21-ej2, L21-ej3, TFP-ej-correcursion, CBN-2-ejemplo, PLLC-10.1, MIC-ej-listas-y-evaluacion | ejemplos/capitulo-06/6-1-dos-ordenes.scm | 1 | La definición de los dos órdenes (L21-ej1) y una llamada cuyo argumento se usa dos veces, trazada en orden aplicativo (L21-ej2) y en orden normal (L21-ej3) con las reglas numeradas de 2.6. Las fuentes imprimen al evaluar el argumento: aquí se cuenta cuántas veces se evalúa, como un valor que devuelve una versión instrumentada. Véase `FRBA-S4` (catalogado en el capítulo 2). Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-correcursion, CBN-2-ejemplo, PLLC-10.1, MIC-ej-listas-y-evaluacion. Escrito (9/12/2026): `cuadrado` y `primero`; la llamada `(cuadrado (primero (+ 2 3) (* 4 6)))` trazada en los dos órdenes, una forma por paso (en la página, una tabla de dos columnas en lugar del DOT); la cuenta, pura, con procedimientos sin argumentos que devuelven `(valor . 1)`: `cuadrado-por-valor` y `-por-nombre` dan `(25 . 1)` y `(25 . 2)`, `primero-por-valor` y `-por-nombre`, `(5 . 2)` y `(5 . 1)`. El texto nombra la evaluación por necesidad (Haskell) y la remite a 6.2. |
| 6-1-bot | texto | ⊥: un cálculo que no termina | TLS-looking, TFP-ej-mcd | ejemplos/capitulo-06/6-1-bot.scm | 2 | Una búsqueda que sigue la lista como un mapa (cada número dice la posición del próximo elemento a mirar), con datos propios: termina con unas listas y no con otras. Presenta ⊥ ($\bot$), la función parcial, la recursión «no natural» y la palabra `no-termina` de las tablas; el bloque que no termina va como fila `predecir`, no como bloque para Ejecutar. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-mcd. Escrito (9/12/2026): `buscado?` y `sigue-buscando` con `k-esimo` de 1.8; `mapa` = `(6 2 4 oro 5 7 3)`; el caso que no termina, `(3 oro 4 1)`, va en el texto como bloque ejecutable que se corta con Detener (como 1.8), no en el archivo; un error frente a ⊥ (`(9 oro)`); `mcd` (TFP-ej-mcd) como recursión no natural que termina. |
| 6-1-formas-especiales | texto | Estrictas e indulgentes | ML-12-ej1, TFP-ej-estricta, TFP-ej-conjuncion-bottom, BB-4.22, TAPL-5.1-estrategias, TAPL-5.3-semantica, CBN-4-equivalencia | ejemplos/capitulo-06/6-1-formas-especiales.scm | 1 | Paso por valor y por nombre; una función estricta cumple $f(\bot)=\bot$; `if`, `cond`, `and` y `or` son indulgentes en las ramas que no eligen, y por eso son formas especiales. Retoma el cortocircuito de 1-6-veracidad. Lleva el recuadro Haskell/ML de la sección (ML estricto, Haskell perezoso). Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-estricta, TFP-ej-conjuncion-bottom, BB-4.22, TAPL-5.1-estrategias, TAPL-5.3-semantica, CBN-4-equivalencia. Escrito (9/12/2026): errores (`(/ 1 0)`, `(car '())`) en lugar de ⊥ para poder ejecutar; `y` de 2.5 frente a `and`, `or`, `if` y `cond`; `empieza-con?` y `empieza-con-y?` (la búsqueda protegida de MacLennan). En el texto: la tabla de MacLennan de los órdenes, la tabla de `and` con ⊥ (TFP-ej-conjuncion-bottom; la conjunción paralela), un Mermaid procedimiento frente a `if`, y el recuadro Haskell/ML. |
| 6-1-01 | ★ | Predecir en cada orden | 61A-MT1-2.P3, UA-P02-E4b, CS3-sp94-mt1-P3, ML-1.3, ML-6.102, FT96-PS1-E3, FT97-PS1-T, FRSF-mc-3, PLLC-ej-llamada-por-valor, MIC-ej-orden-aplicativo-8 | ejercicios/capitulo-06/6-1-01-predecir-en-cada-orden.scm | 1 | Tabla `predecir` en Scheme (orden aplicativo: valor, `error` o `no-termina`) y tabla `clasificar` para el orden normal, con opciones por tabla (los valores posibles, `error`, `⊥`). Casos: un procedimiento que ignora su argumento aplicado a un cálculo infinito y a una división por cero (SICP 1.5), la constante 1 aplicada a 1/0 (ML-1.3 y ML-6.102 son el mismo caso). De FT96-PS1-E3 y FT97-PS1-T, la mitad de SICP 1.5; su mitad 1.6 está en 6-1-02. De FRSF-mc-3, una fila `clasificar`: ¿qué estrategia usa Scheme? Se acreditan además, por afinidad, de los bancos nuevos: PLLC-ej-llamada-por-valor, MIC-ej-orden-aplicativo-8. Escrito (9/12/2026): contexto `eterna` (1.8), `prueba` y `constante` (5.7); `predecir` de 8 filas (una `no-termina`, y la trampa `((constante 1) eterna)` ⇒ 1); `clasificar` del orden normal con opciones `0, 1, 7, error, ⊥ (no termina)` (6 filas); `clasificar` de FRSF-mc-3 como cuatro frases aplicativo/normal. |
| 6-1-02 | ★ | Un si que es procedimiento | 61A-H1.1, UA06-C1-E5, CS017-F18-HW2-6, ST98-PS1-T4, L2-ej6, CA-10.34, CS3-fa00-f-P1i, CS3-fa03-mt2-P1.1, TAPL-3.5.18, DP-ej-si-por-componentes, MIC-ej-aplicativo-consistente | ejercicios/capitulo-06/6-1-02-si-procedimiento.scm | 2 | `;;; contexto` define `nuevo-si` con `cond` (SICP 1.6) y un factorial que lo usa. Tabla `predecir`: `nuevo-si` con ramas simples (da lo mismo que `if`), con una rama que divide por cero (`error`), el factorial (`no-termina`), y dos filas con el `if` verdadero (condición citada; rama no elegida que no termina, de los dos CS3). Tabla `clasificar` de CA-10.34: un caso donde da lo mismo, uno donde cambia y si conviene. L2-ej6 deja la pregunta abierta en su clase; aquí se responde. Se acreditan además, por afinidad, de los bancos nuevos: TAPL-3.5.18, DP-ej-si-por-componentes, MIC-ej-aplicativo-consistente. Escrito (9/12/2026): `nuevo-si`, `factorial`, `factorial-con-si` y `eterna`; `predecir` de 8 filas (una `no-termina`); `clasificar` «da lo mismo que if / cambia el resultado» (4 filas). La pregunta «¿conviene?» de CA-10.34 se responde en la solución, con `si-demorado` (ramas como procedimientos sin argumentos), que anticipa 6.2. |
| 6-1-03 | práctica | Estrictos e indulgentes en otros lenguajes | ML-12.1, ML-12.2 | ejercicios/capitulo-06/6-1-03-otros-lenguajes.scm | 1 | Dos tablas `clasificar`. ML-12.1: construcciones de lenguajes conocidos (`and` de Scheme, un procedimiento de Scheme, `&&` de C y de Haskell, `andalso` de ML, `and` de Pascal) con las opciones «estricta», «indulgente», «no lo especifica»; cada respuesta se comprueba en el estándar del lenguaje [verificar al escribir]. ML-12.2: frases sobre ventajas y desventajas, con las opciones «a favor de la estricta», «a favor de la indulgente». Escrito (9/12/2026): primera tabla de 9 filas (cadenas: `and` de Scheme, un procedimiento, `&&` de C y de Haskell, `andalso`, `and` de Pascal ISO 7185 «no lo especifica», `&` y `&&` de Java, `and` de Python), comprobadas en cada definición; segunda tabla de 7 frases. |
| 6-1-04 | práctica | ¿Forma especial o procedimiento? | 61A-H1.6 | ejercicios/capitulo-06/6-1-04-forma-especial.scm | 2 | Idear una prueba: tabla `predecir` con `and` y `or` cuyo segundo operando daría error (`(and #f (car '()))`), y tabla `clasificar` (forma especial o procedimiento) para `and`, `or`, `if`, `not`, `max`. La ventaja de cada opción va en la solución. Escrito (9/12/2026): `predecir` de 9 filas (and/or con un segundo operando que da error, `max`, los nombres `not` y `max` solos, `and` solo ⇒ error, `(map not …)`, `(and)`); `clasificar` de 7 construcciones (agrega `cond` y `list`). Las ventajas de cada opción, en la solución. |
| 6-1-05 | práctica | Contar multiplicaciones en cada orden | UA06-C1-E6, 61A-MT1-1.P3, MIC-8.1 | ejercicios/capitulo-06/6-1-05-contar-multiplicaciones.scm | 2 | Tabla `escribir` con números: cuántas multiplicaciones hace cada llamada en orden aplicativo y en orden normal (dos funciones dadas, datos propios). 61A-MT1-1.P3 usa un contador con estado: versión pura, «¿cuántas veces se evalúa el argumento?»; la solución nombra que con un contador (Parte II) los dos órdenes darían valores distintos. Se acreditan además, por afinidad, de los bancos nuevos: MIC-8.1. Escrito (9/12/2026): contexto `cuadrado`, `cubo` y `suma-de-cuadrados`; 2 filas `predecir` y 10 `escribir` con números (aplicativo y normal; cuatro cuadrados anidados dan 15 = 2^4 − 1). La solución nombra el contador con estado de 61A-MT1-1.P3 (Parte II). |
| 6-1-06 | práctica | Una conjunción que recorre todo | ML-3.74 | ejercicios/capitulo-06/6-1-06-conjuncion-estricta.scm | 2 | `iguales?` sobre listas escrita con un procedimiento `y-estricto` recorre toda la lista aunque los primeros elementos difieran, y falla con listas de largos distintos: una fila `predecir` lo muestra (`error`). F1: reescribirla con `and` o `if`. Supone 3.6. Escrito (9/12/2026): `iguales-con-y?` con el procedimiento `y` en el propuesto y en el contexto; `predecir` de 4 filas (dos `error`); F1 `iguales?` con `and`, alternativas `con-if` y `con-cond`, 7 pruebas (una detecta una versión estricta). Compara con `equal?` (3-6-03 usa `eqv?`, listas planas). |
| 6-1-07 | práctica | Azar con semilla: ¿importa el orden? | 61A-MT1-3.P4 | ejercicios/capitulo-06/6-1-07-azar-con-semilla.scm | 2 | La fuente usa `random`. Versión pura, como discusión: tabla `clasificar` sobre expresiones con `aleatorio` (`puede cambiar`, `no puede cambiar`). Con la semilla explícita ninguna puede cambiar, y la solución explica por qué la fuente necesita estado. Escrito (9/12/2026): `predecir` de 4 filas con `aleatorio` (valores de Hoot y Racket); `clasificar` de 6 filas, las de `random` como cadenas (`-` y `list` pueden cambiar; `+` y `* 0` no). |
| 6-1-08 | práctica | ¿Es total? | TLS-A, TLS-shuffle, TLS-C, TFP-ej-ackermann, BB-ej-3.2 | ejercicios/capitulo-06/6-1-08-es-total.scm | 2 | Tabla `predecir`: valores chicos de Ackermann (TLS-A) y argumentos apenas mayores (`no-termina` en 5 s), un intercambio que no termina (TLS-shuffle). Tabla `clasificar` con «total», «parcial», «nadie lo sabe»: Ackermann es total, el intercambio no, Collatz no se sabe (TLS-C; su flujo está en 6-3-09). Datos propios. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-ackermann, BB-ej-3.2. Escrito (9/12/2026): `ackermann`, `intercambiada` (shuffle) y `collatz`; `predecir` de 8 filas, dos `no-termina` (`(ackermann 4 2)` y `(intercambiada '((a b) (c d)))`); `clasificar` total/parcial/nadie lo sabe (6 filas, con `mcd`, `buscado?` y `largo` como cadenas). |
| 6-1-09 | práctica | Una función que no avanza | TFP-ej-bucle | ejercicios/capitulo-06/6-1-09-funcion-no-avanza.scm | 2 | De un banco nuevo (predecir). TFP-ej-bucle: Una función que se llama a sí misma con el mismo argumento y le suma uno: si se la trata como ecuación, restando se «prueba» que 0 = 1. Su valor no es un entero sino ⊥. La adaptación (versión pura, datos propios) la decide quien escriba la sección. Escrito (9/12/2026): `mayor-que-si-misma`; `predecir` de 3 filas (una `no-termina`); `clasificar` de 5 pasos de razonamiento «vale / no vale» (el falso 0 = 1, ⊥ + 1 = ⊥, `*` estricto, orden normal). |

## 6.2 Evaluación diferida

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-2-promesas | texto | delay y force | ML-7-ej9, UNAM-P5-L, TFP-ej-codata | ejemplos/capitulo-06/6-2-promesas.scm | 1 | `(delay (factorial 2000))` se arma al instante y `force` la cumple (de UNAM-P5-L, que usa el lenguaje perezoso de Racket: se nombra en un párrafo). La lista de unos como par cuya cola es una promesa de sí misma (ML-7-ej9). Las formas se vieron en 1.9. Diagrama `dot cajas` del par con su promesa. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-codata. Escrito (9/12/2026): `(delay (factorial 1000))` y sus 2568 cifras contadas con `number->string` (la forma `enorme`, que vale una promesa, va sin `; ⇒`; el texto explica `#<<promise>>` y `#<promise>`); `agenda`, una lista con una promesa de error; `unos` como `(cons 1 (delay unos))` con `(eq? (force (cdr unos)) unos)`; `unos-con-lambda` (la función de MacLennan). En el texto: dos `dot cajas` del par `(cons 1 (delay (* 6 7)))` antes y después de forzar (promesa con borde punteado) y un párrafo sobre `#lang lazy` (UNAM-P5-L). |
| 6-2-naturales-perezosos | texto | Datos definidos por recursión | ML-7-ej5, FRBA-M4c, MIC-ej-objetos-infinitos | ejemplos/capitulo-06/6-2-naturales-perezosos.scm | 2 | Los naturales como 0 seguido de los sucesores de sí mismos: con evaluación ansiosa el primer elemento es ⊥ (fila `no-termina`), con promesas es 0. FRBA-M4c (Haskell: una lista constante infinita con `head`, `take` y `sum`) da el recuadro de la sección, con una metáfora propia en lugar de la del ferretero. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-objetos-infinitos. Escrito (9/12/2026): `cola`, `mapa-flujo`, `primeros` (nombres de 6.3, definidos aquí), `naturales`, `pares`, `potencias-de-2`; la ecuación como traza KaTeX perezosa y ansiosa (MacLennan 7.6). La versión ansiosa, `(naturales-ansiosos)`, va en el texto como bloque que no termina (Hoot lo corta al agotar la pila), sin fila `no-termina`; como dato da «variable no definida». Párrafo de Hughes (generador y selector). FRBA-M4c da el recuadro (metáfora propia: el turnero). |
| 6-2-una-sola-vez | texto | Una promesa se cumple una vez | ML-7-ej11, TSPL-2.9-ej7, CBN-1-compartir, MIC-ej-evaluacion-perezosa | ejemplos/capitulo-06/6-2-una-sola-vez.scm | 2 | Fibonacci sobre una lista infinita: con procedimientos sin argumentos recalcula y es exponencial; con promesas es lineal. TSPL-2.9-ej7 (`lazy` con `set!` y un mensaje impreso) se reemplaza por `delay` y `force`, que hacen lo mismo; la versión con asignación es de la Parte II. La diferencia se ve en el costo: un `n` que con promesas responde enseguida y sin ellas pasa los 5 s (se dice en el texto, sin fila `predecir`: no es que no termine). Se acreditan además, por afinidad, de los bancos nuevos: CBN-1-compartir, MIC-ej-evaluacion-perezosa. Escrito (9/12/2026): `fibonacci-sin-memoria` con `sumar-sin-memoria` y `elemento-sin-memoria`, y `fibonacci` con `sumar-flujos`, `cola` y `elemento`; `cuadrado-por-necesidad` frente a `cuadrado-por-nombre`. El costo, en una tabla del texto (sumas: 26/5, 221/9, 28 635/19, 3 524 546/29) derivada del código ($T(k) = T(k-1) + T(k-2) + 1$), y un bloque del texto con el elemento 30 sin memoria (unos 10 s). La ecuación de `mapeo` de 5.8, con `(delay (mapeo f))`, en un bloque del texto. |
| 6-2-01 | ★ | Diferir la lista entera o cada elemento | 61A-L11.3, WFM-ej-pegar-programas, WFM-ej-pereza-y-efectos, WFM-ej-podar, DP-Q2.3-5, DP-ej-control-de-evaluacion, DP-Q7.1-6 | ejercicios/capitulo-06/6-2-01-lista-o-elemento.scm | 2 | Tabla `predecir`: una promesa de toda una lista (con un elemento que da error) frente a un flujo que demora cada cola; qué se evalúa al pedir el primer elemento (`error` o valor). Tabla `clasificar` de la diferencia. Las filas piden `car` o `(primeros n …)`, nunca el valor de un flujo entero. Se acreditan además, por afinidad, de los bancos nuevos: WFM-ej-pegar-programas, WFM-ej-pereza-y-efectos, WFM-ej-podar, DP-Q2.3-5, DP-ej-control-de-evaluacion, DP-Q7.1-6. Escrito (9/12/2026): `entera`, `por-colas` y `por-elementos` demoran `(1 2 (/ 6 0) 4)`; `predecir` de 9 filas (2 `promesa`, 3 `error`); `clasificar` de 5 frases con esas tres opciones. La relación con los efectos (WFM-ej-pereza-y-efectos) va en la solución. |
| 6-2-02 | práctica | Predecir con promesas | 61A-L11.1, L21-ej16, ML-7.65 | ejercicios/capitulo-06/6-2-02-predecir-con-promesas.scm | 1 | Tabla `predecir`. 61A-L11.1: el valor de `(delay (+ 1 2))` (respuesta `promesa`, si se adopta) y el de forzarla. L21-ej16: construir un par cuya cola divide por cero no da error; forzar la cola sí. ML-7.65: el primero y el segundo de la lista de unos. Escrito (9/12/2026): contexto `unos`; `predecir` de 11 preguntas y un paso (`a-medias`): 4 `promesa` (una es `(force (delay (delay 5)))`), 1 `error`. |
| 6-2-03 | práctica | Llamada por nombre con procedimientos sin argumentos | TSPL-12.7.5, MIC-ej-demorar | ejercicios/capitulo-06/6-2-03-llamada-por-nombre.scm | 2 | Movido desde 6.1. La fuente cambia el intérprete de TSPL 12.7 (eso es de la Parte III, junto a `C311-a5-3`); aquí se simula a mano: F1 `si-diferido` y `y-diferido` reciben `(lambda () e)` y los llaman solo si hace falta. Pruebas con una rama que daría error. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-demorar. Escrito (9/12/2026): los tres argumentos de `si-diferido` y los dos de `y-diferido` llegan como procedimientos sin argumentos (llamada por nombre, como TSPL 12.7.5); `factorial-diferido` en el propuesto; 11 pruebas; alternativa `con-cond-y-and`. |
| 6-2-04 | práctica | Por qué el Fibonacci sin memoria es exponencial | ML-7.69 | ejercicios/capitulo-06/6-2-04-fibonacci-exponencial.scm | 2 | Tabla `escribir` con números: cuántas veces se calcula cada elemento al pedir el n-ésimo sin promesas, para n de 1 a 6 (salen los números de Fibonacci). La explicación en detalle va a la solución. Escrito (9/12/2026): contexto con `fibonacci-sin-memoria`; 2 filas `predecir` y 9 `escribir` con números: sumas para producir el par k (1, 2, 4, 7, 12, 88; $T(k) = F(k+1) - 1$), el recorrido hasta el 6 (26), y con promesas (5, y 0 la segunda vez). Salen los números de Fibonacci menos uno. |
| 6-2-05 | práctica | Una secuencia que aplica tarde | CA-9.6 | ejercicios/capitulo-06/6-2-05-secuencia-que-aplica-tarde.scm | 2 | Una secuencia como par (largo, función de la posición), con la interfaz de CA cap. 9 escrita en el enunciado. F1 `mapa-secuencia`: compone la función en lugar de aplicarla al construir. Una fila `predecir` muestra que un elemento que da error no molesta hasta que se lo pide. Supone 5.5. Escrito (9/12/2026): interfaz `secuencia`, `largo-secuencia`, `elemento-secuencia`, `secuencia-como-lista` en el propuesto; F1 `mapa-secuencia` con 8 pruebas; alternativa `con-componer`; `predecir` de 5 filas con `cocientes` (dos `error`). |

## 6.3 Flujos y listas infinitas

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-3-flujos | texto | Un par con la cola demorada | ML-7-ej10, ML-2-ej7, L21-ej19, V-6A, WFM-ej-integracion, SICP-ej-flujos-infinitos | ejemplos/capitulo-06/6-3-flujos.scm | 1 | Abre con ML-2-ej7: `(define unos (cons 1 unos))` da error (la variable no está definida todavía) y la `longitud` inductiva no podría medirla. Después el flujo `(cons a (delay resto))`: `unos` (por qué el segundo elemento es 1, de L21-ej19), `naturales-desde`, los selectores `cabeza`, `cola`, `primeros`, `elemento`, y `mapa-flujo` sin caso base (ML-7-ej10). V-6A se cita como clase complementaria. Lleva el recuadro Haskell (`take 10 [1..]`, `iterate`, `zipWith`). Diagrama `dot cajas` de `unos` forzado, que apunta a sí mismo. Se acreditan además, por afinidad, de los bancos nuevos: WFM-ej-integracion, SICP-ej-flujos-infinitos. |
| 6-3-criba | texto | La criba de Eratóstenes | L21-ej21, 61A-N11, L21-ej17, TFP-ej-criba-total, SICP-ej-flujos-primos | ejemplos/capitulo-06/6-3-criba.scm | 2 | Los primos como flujo, con un filtro propio, `sin-multiplos`, que 6-3-07 generaliza. Los primeros n primos (el «ejercicio tipo» del plan) y el centésimo primo con listas (hay que adivinar hasta dónde generar) frente a flujos (L21-ej17). De 61A-N11, los rangos como flujos. Mermaid de la criba como una cadena de filtros. Lleva la parte del recuadro Haskell sobre listas por comprensión. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-criba-total, SICP-ej-flujos-primos. |
| 6-3-implicitos | texto | Flujos definidos a partir de sí mismos | L21-ej20, TFP-ej-pares-implicitos | ejemplos/capitulo-06/6-3-implicitos.scm | 2 | `sumar-flujos` y los naturales como 0 seguido de la suma de `unos` con los naturales; las potencias de 2 sumando el flujo consigo mismo. Fibonacci queda para el ★ 6-3-02. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-pares-implicitos. |
| 6-3-secuencias | texto | Una secuencia infinita como función de los naturales | ML-7-ej4 | ejemplos/capitulo-06/6-3-secuencias.scm | 1 | Naturales, cuadrados y primos como funciones de la posición, frente a los flujos: el acceso directo a una posición contra lo ya calculado que se comparte. Retoma 6-2-05. |
| 6-3-01 | ★ | Iterar y buscar | MK-ED-1..9, PY-fa17-hw11.find, ML-7.39, ML-7.76, WFM-ej-raiz-newton | ejercicios/capitulo-06/6-3-01-iterar-y-buscar.scm | 2 | F1: `iterado` (x, f x, f (f x), … como flujo; `gen` de ML-7.39 y su versión de flujos ML-7.76), `primero-que-cumple` (PY-fa17-hw11.find; `#f` no hace falta: el flujo es infinito y el enunciado garantiza que alguno cumple) y, con ellos, los naturales hasta n y las potencias de 2. De MK-ED-1..9 (Haskell, Mumuki), solo 1..N con `iterate`, el primer elemento de la órbita que cumple un predicado y las potencias de 2; el resto va a 6-3-20. Datos propios. Se acreditan además, por afinidad, de los bancos nuevos: WFM-ej-raiz-newton. |
| 6-3-02 | ★ | Fibonacci y factoriales a partir de sí mismos | PY-fa19-disc11.factorials-fibs, FT98-Q2-3, ML-7-ej6, ML-7.70, ST98-PS8-T4 | ejercicios/capitulo-06/6-3-02-fibonacci-y-factoriales.scm | 2 | F1: `factoriales` como flujo que multiplica los naturales por sí mismo desplazado (ST98-PS8-T4, SICP 3.54) y `fibonacci` como flujo que se suma con su cola (ML-7-ej6, ML-7.70). Pruebas con `primeros` y `elemento`, también con un n grande (exactos). |
| 6-3-03 | práctica | Leer flujos | MITP-ps9-T1, FT98-PS5-T2, FT98-PS5-T1, 61A-L11.2 | ejercicios/capitulo-06/6-3-03-leer-flujos.scm | 1 | Tabla `predecir` con `(primeros 5 f)` de flujos dados (MITP-ps9-T1, FT98-PS5-T2). FT98-PS5-T1 (SICP 3.51) imprime al recorrer: versión pura, un elemento que da error muestra qué se evalúa y qué no. 61A-L11.2: el resto del resto de un flujo cuya cola es una lista común da `error`. |
| 6-3-04 | práctica | Unos, naturales y múltiplos | ST98-PS8-T2, MITP-ps9-L1, FT98-PS5-L1, PY-fa19-disc11.naturals, PY-fa19-hw09.multiples-of-three | ejercicios/capitulo-06/6-3-04-unos-y-naturales.scm | 1 | F1: los naturales desde n, los enteros pares, las potencias de 2 y los múltiplos de 3 con `mapa-flujo` sobre los naturales. Las cinco fuentes piden los mismos flujos básicos; ST98-PS8-T2 trae dos ejercicios. Véase `FRSF-varios-ej3` (catalogado en el capítulo 1): las mismas potencias, sin el límite. |
| 6-3-05 | práctica | Desazucarar los flujos | ML-7.66, ML-7.67 | ejercicios/capitulo-06/6-3-05-desazucarar.scm | 1 | ML-7.66 es el estilo del curso: dada una definición con `cons-stream` de SICP (bloque `sin-ejecutar`, porque es una macro), tabla `clasificar` con opciones A, B, C: cuál `(cons a (delay b))` es la equivalente. ML-7.67: tabla `clasificar` de frases sobre por qué `mapa-flujo` no tiene caso base. |
| 6-3-06 | práctica | map, escalar y combinar | PY-fa19-disc11.map-stream, PY-fa17-hw11.scale-stream, PY-fa19-disc11.combine-with, 61A-H11.1a, ML-7.30 | ejercicios/capitulo-06/6-3-06-map-escalar-combinar.scm | 1 | F1: `escalar-flujo`, `combinar-flujos` con un operador (y `sumar-flujos` como caso), `emparejar` (ML-7.30) y, en una parte B de dificultad 2, `mapa-flujos` sobre varios flujos a la vez (61A-H11.1a, SICP 3.50). `mapa-flujo` ya está en 6-3-flujos y se repite en el bloque. |
| 6-3-07 | práctica | Filtrar un flujo | ML-7.71, L21-ej18 | ejercicios/capitulo-06/6-3-07-filtrar-flujo.scm | 1 | F1: `filtrar-flujo`, que generaliza el `sin-multiplos` de la criba. Tabla `predecir` de L21-ej18: un filtro sobre un flujo con un elemento que da error después del primero que cumple, para ver que no se construye todo. La traza paso a paso va en la solución. |
| 6-3-08 | práctica | Un tramo de un flujo | PY-fa19-disc11.slice | ejercicios/capitulo-06/6-3-08-tramo.scm | 1 | F1: la lista de los elementos entre dos posiciones (la idea de L-99 P18, sobre un flujo). |
| 6-3-09 | práctica | Collatz como flujo | 61A-L11.4a, 61A-L11.4b | ejercicios/capitulo-06/6-3-09-collatz.scm | 1 | F1: el flujo de la sucesión desde n, que sigue en 4, 2, 1, 4, … (61A-L11.4a), y el largo hasta el primer 1 (61A-L11.4b). La pregunta de si siempre llega a 1 es la de 6-1-08 (TLS-C). |
| 6-3-10 | práctica | La lista de Lucas | UNAM-P5-H | ejercicios/capitulo-06/6-3-10-lucas.scm | 1 | F1: el flujo de Lucas (2, 1, 3, 4, 7, …), con la técnica de 6-3-02. Los otros tres ejercicios de la fuente (Haskell: `map` sobre un árbol, filtrar divisibles, cuadrados perfectos en un rango) alimentan el recuadro de listas por comprensión de 6-3-criba, con datos propios. |
| 6-3-11 | práctica | Secuencias como funciones de la posición | HtDP2e-ej-298, ML-7.25, ML-7.26, ML-7.27, ML-7.28, ML-7.56, CA-9.22 | ejercicios/capitulo-06/6-3-11-secuencias-como-funciones.scm | 2 | Parte A, F1: cuadrados, factoriales y potencias de x como funciones de la posición (ML-7.26–7.28; ML-7.25 pasa el prototipo a Scheme; HtDP2e-ej-298 con números en vez de imágenes). Parte B: los mismos como flujos definidos a partir de sí mismos (ML-7.56). Parte C, de CA-9.22: una secuencia de largo infinito con la interfaz de 6-2-05 (las potencias de 3, dato fijado para que haya pruebas). Las pruebas comparan las dos representaciones. |
| 6-3-12 | práctica | Operaciones de listas, ahora infinitas | ML-7.40, ML-7.38, ML-7.29 | ejercicios/capitulo-06/6-3-12-operaciones-infinitas.scm | 2 | F1: reemplazar el k-ésimo elemento de un flujo (ML-7.40, el `indsubst` del capítulo 3); versiones infinitas de `distl` y de los reemplazos con `mapa-flujo` (ML-7.38); trasponer un flujo de flujos (ML-7.29). Supone 3.5. |
| 6-3-13 | práctica | Sumas parciales | PY-fa19-lab12.partial-sums, ST98-PS8-T5, ML-7.32, ML-7.73, 61A-H11.1d | ejercicios/capitulo-06/6-3-13-sumas-parciales.scm | 2 | F1: el flujo de las sumas parciales de otro (SICP 3.55), y las acumulaciones parciales por la izquierda con cualquier operación (ML-7.73). De 61A-H11.1d, además, qué genera un flujo definido a partir de sí mismo (una fila `predecir`); su parte de factoriales es el ★ 6-3-02. |
| 6-3-14 | práctica | Diferencias | ML-7.31, ML-7.33, ML-7.34 | ejercicios/capitulo-06/6-3-14-diferencias.scm | 2 | F1: las diferencias elemento a elemento de dos flujos (ML-7.31) y las primeras diferencias de uno, con `combinar-flujos` y `cola` (ML-7.33). ML-7.34: tabla `predecir` con las diferencias de las sumas parciales; la identidad se demuestra en la solución. |
| 6-3-15 | práctica | Un flujo que se intercala consigo mismo | 61A-F1.P11, 61A-F2.P6, 61A-F3.P11 | ejercicios/capitulo-06/6-3-15-intercalado-consigo.scm | 2 | Tabla `predecir` con los primeros elementos de tres flujos definidos con `mapa-flujo`, intercalado y filtro sobre sí mismos (finales de 61A, sin `show-stream`). Datos propios. |
| 6-3-16 | práctica | Selectores que aceptan listas | 61A-MT3-2.P7 | ejercicios/capitulo-06/6-3-16-selectores-con-listas.scm | 2 | F1: `cola` que funciona con un flujo y con una lista común. R5RS no trae `promise?`: el flujo se reconoce porque su cola no es un par ni `'()`. |
| 6-3-17 | práctica | Todos los enteros | 61A-MT3-3.P7 | ejercicios/capitulo-06/6-3-17-todos-los-enteros.scm | 2 | F1: 0, 1, −1, 2, −2, …; con `intercalar` de dos flujos. |
| 6-3-18 | práctica | Los dígitos de una fracción | 61A-H11.2 | ejercicios/capitulo-06/6-3-18-digitos-de-una-fraccion.scm | 2 | F1: el flujo de dígitos decimales de una fracción propia y la lista de sus primeros n. Aritmética exacta. |
| 6-3-19 | práctica | Tribonacci | C311-a7-B | ejercicios/capitulo-06/6-3-19-tribonacci.scm | 2 | F1, con `(cons a (delay resto))` en lugar de la macro de la fuente. |
| 6-3-20 | práctica | Más listas infinitas con nombre | MK-ED-1..9 | ejercicios/capitulo-06/6-3-20-mas-listas-infinitas.scm | 2 | El resto de MK-ED-1..9 (el ★ 6-3-01 tomó tres partes): un diálogo que alterna dos frases, palabras numeradas (con `iterado` y con `combinar-flujos`), `ciclado` de una lista, los múltiplos de 3 marcados con un ciclo, y el mínimo común múltiplo buscando en el flujo de múltiplos. De Haskell a flujos, con datos propios (licencia CC BY-SA de la fuente: solo la idea). |
| 6-3-21 | práctica | Integrar y derivar series | MITP-ps9-L5, FT98-PS5-L5, MITP-ps9-L8, FT98-PS5-L8 | ejercicios/capitulo-06/6-3-21-integrar-y-derivar.scm | 2 | Una serie de potencias como flujo de coeficientes. F1: integrar término a término (SICP 3.59) y derivar. Racionales exactos. Las dos versiones de 6.001 (1998 y la de MITP) piden lo mismo. |
| 6-3-22 | práctica | Corregir el resto de una secuencia | ML-7.22, ML-7.23 | ejercicios/capitulo-06/6-3-22-resto-de-una-secuencia.scm | 2 | F1 sobre las secuencias de 6-3-secuencias: un `resto` que no expone la posición 0 (ML-7.22). Tabla `clasificar` de ML-7.23: qué propiedades de las listas finitas valen para las infinitas y cuáles no. |
| 6-3-23 | práctica | Lenguajes infinitos: unión, uno solo, opcional | ML-7.42, ML-7.44, ML-7.45, ML-7.48 | ejercicios/capitulo-06/6-3-23-lenguajes-union.scm | 2 | Un lenguaje como flujo de cadenas (listas de símbolos). F1: la unión intercalando (ML-7.42), el lenguaje de una sola cadena (ML-7.44), el opcional (ML-7.45). ML-7.48, tabla `clasificar`: ¿se puede la diferencia? (no siempre termina). |
| 6-3-24 | práctica | El polvo de Cantor | ML-7.57, ML-7.58, ML-7.59 | ejercicios/capitulo-06/6-3-24-polvo-de-cantor.scm | 2 | Solo con números, como pide el banco: los extremos de la aproximación n (ML-7.58), el flujo de aproximaciones (ML-7.57) y el de sus longitudes (ML-7.59), exactos. El límite, en la solución. |
| 6-3-25 | práctica | Una curva de cuadrados | ML-7.60, ML-7.61, ML-7.62, ML-7.63, ML-7.64 | ejercicios/capitulo-06/6-3-25-curva-de-cuadrados.scm | 2 | La variante de Koch con cuadrados, sin dibujar: tabla `predecir` de los primeros pasos (ML-7.60); F1 con los vértices como lista de pares (ML-7.61), el flujo de aproximaciones (ML-7.62) y los de perímetros y áreas, exactos (ML-7.63, ML-7.64). |
| 6-3-26 | práctica | Un ejecutor de órdenes | ML-7.78, ML-7.79 | ejercicios/capitulo-06/6-3-26-ejecutor-de-ordenes.scm | 2 | Versión pura del sistema de directorios de ML-7-ej12 (que es de la Parte II, con E/S): el enunciado da un ejecutor que toma un flujo de órdenes y un directorio (lista de asociación) y devuelve el flujo de respuestas. F1: el error si el nombre no está y el aviso al borrar uno inexistente (ML-7.78); una «orden de error» para las órdenes ilegales (ML-7.79). Supone 3.9. |
| 6-3-27 | práctica | Secuencias que pueden terminar | ML-7.41, ML-7.77 | ejercicios/capitulo-06/6-3-27-secuencias-que-terminan.scm | 3 | Un flujo que puede terminar en `'()`. F1: su contrato (arquetipo) y una implementación (ML-7.41), y `mapa-flujo` para ellos (ML-7.77). |
| 6-3-28 | práctica | Una lista que se contiene a sí misma | ML-2.25 | ejercicios/capitulo-06/6-3-28-lista-que-se-contiene.scm | 3 | Tabla `clasificar` de pasos de razonamiento: suponer L = `(cons 1 L)` no contradice las leyes de `car`, `cdr` y `cons`, y L no es vacía. La prueba escrita va en la solución. Retoma 6-3-flujos. |
| 6-3-29 | práctica | Los números de Hamming | 61A-H11.1e, ML-7-ej8, ML-7.68, ML-7.55 | ejercicios/capitulo-06/6-3-29-hamming.scm | 3 | F1: `mezcla` ordenada sin repetidos y el flujo de los números con factores 2, 3 y 5 (SICP 3.56; ML-7-ej8 y ML-7.68 son el mismo problema). Tabla `predecir` de ML-7.55: los primeros múltiplos de 3 que se calculan. |
| 6-3-30 | práctica | Exponencial, seno y coseno como series | 61A-H11.X1, 6037-rec7, PY-fa19-disc11.exp, ML-7.35, ML-7.36 | ejercicios/capitulo-06/6-3-30-series-de-potencias.scm | 3 | F1, con la integración de 6-3-21: la serie de la exponencial (ML-7.35, ML-7.36), seno y coseno definidos uno a partir del otro, el producto de series y la inversa (61A-H11.X1); las sumas parciales de e^x en un punto (PY-fa19-disc11.exp) comparadas con `probar-aprox`. De 6037-rec7 (recitación agrupada), sus unos, enteros, escalar y factoriales ya están en 6-3-04, 6-3-06 y 6-3-02; aquí, las series. |
| 6-3-31 | práctica | Pares de enteros y tolerancia | 61A-H11.1f | ejercicios/capitulo-06/6-3-31-pares-y-tolerancia.scm | 3 | F1: el primer elemento de un flujo de aproximaciones que difiere del anterior menos que una tolerancia (SICP 3.64) y el flujo de pares de enteros en diagonal (3.66). La versión de `pares` que no termina (3.68) es una fila `predecir` con `no-termina`. |
| 6-3-32 | práctica | Las torres de Hanoi como flujo | 61A-H11.X2 | ejercicios/capitulo-06/6-3-32-hanoi.scm | 3 | F1: un flujo infinito de jugadas cuyos prefijos resuelven las torres de 1, 2, 3, … discos. Supone 1-8 (Hanoi de 1-8-43). |
| 6-3-33 | práctica | Patrones de tejido | 61A-MT3-1.P7 | ejercicios/capitulo-06/6-3-33-patrones-de-tejido.scm | 3 | F1: el flujo de todas las listas de `arriba`/`abajo` con al menos uno de cada, ordenadas por largo. |
| 6-3-34 | práctica | Corridas no decrecientes | PY-fa19-hw09.nondecreastream | ejercicios/capitulo-06/6-3-34-corridas-no-decrecientes.scm | 3 | F1: agrupar un flujo en el flujo de sus corridas no decrecientes (cada una, una lista). |
| 6-3-35 | práctica | ¿Es un flujo cíclico? | PY-fa17-hw11.has-cycle | ejercicios/capitulo-06/6-3-35-flujo-ciclico.scm | 3 | F1 con `eq?` sobre los pares: primero recordando los pares vistos, después con dos punteros a distinta velocidad. Puro: los flujos definidos a partir de sí mismos, una vez forzados, vuelven al mismo par. Un tope de pasos evita colgar el navegador con un flujo infinito no cíclico. |
| 6-3-36 | práctica | Longitudes de corridas de un flujo | PY-sp18-lab13.rle | ejercicios/capitulo-06/6-3-36-longitudes-de-corridas.scm | 3 | F1: el flujo de pares `(valor cantidad)`; los auxiliares lista↔flujo como parte B. Es L-99 P10 y P13 sobre flujos (catalogados en el capítulo 3). |
| 6-3-37 | práctica | Reales computables | ML-7.37 | ejercicios/capitulo-06/6-3-37-reales-computables.scm | 3 | Un real como flujo de racionales que converge: F1 de suma, resta y producto, y una comparación aproximada hasta una posición dada. |
| 6-3-38 | práctica | Concatenación y clausuras de lenguajes | ML-7.43, ML-7.46, ML-7.47, ML-7.49 | ejercicios/capitulo-06/6-3-38-lenguajes-clausuras.scm | 3 | Sigue a 6-3-23. F1: la concatenación recorriendo los pares en diagonal (ML-7.43), la clausura positiva y la de Kleene (ML-7.46, ML-7.47); ML-7.49 (pasarlas a Scheme) es este mismo ejercicio. Pruebas con prefijos ordenados. |
| 6-3-39 | práctica | Un árbol infinito de cadenas binarias | ML-7-ej7, ML-7.53, WFM-ej-arbol-de-juego | ejercicios/capitulo-06/6-3-39-arbol-infinito.scm | 3 | Un árbol binario cuyos hijos son promesas. F1: el árbol de todas las cadenas binarias y su `mapa-arbol` (ML-7-ej7); el contrato de ese árbol y la firma de su `map`, en comentarios (ML-7.53). Supone 4.2. La prueba de los caminos es 6-8-44. Se acreditan además, por afinidad, de los bancos nuevos: WFM-ej-arbol-de-juego. |
| 6-3-40 | práctica | Reducciones parciales por la derecha | ML-7.72 | ejercicios/capitulo-06/6-3-40-reducciones-por-la-derecha.scm | 3 | F1 sobre listas finitas (supone 5.6). Tabla `clasificar`: ¿existe la análoga sobre flujos? (no: la primera necesita el final). |
| 6-3-41 | práctica | Aproximaciones: cambiar solo el selector | WFM-ej-relativa, WFM-ej-derivada-numerica | ejercicios/capitulo-06/6-3-41-aproximaciones-cambiar-solo-selector.scm | 2 | De un banco nuevo (ejercicio). WFM-ej-relativa: Cambiar solo el selector: detenerse cuando el cociente entre dos aproximaciones sucesivas se acerca a 1, para números muy chicos o muy grandes; el generador no se toca. WFM-ej-derivada-numerica: La pendiente de una función en un punto con un incremento que se divide a la mitad en cada paso: el flujo de los incrementos, el map de la pendiente sobre él y el mismo selector de la raíz. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 6.4 Cálculo lambda: sintaxis

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-4-terminos | texto | Variable, abstracción y aplicación | ML-8-ej2, ML-10-ej3, ROJ-1-gramatica, BB-2.1, BB-2.3, TAPL-5.1-sintaxis, PLLC-1.5, MIC-ej-expresiones-lambda, MIC-ej-def-y-trazas, MIC-ej-notaciones-simplificadas | ejemplos/capitulo-06/6-4-terminos.scm | 1 | La gramática de la cátedra (ML-8-ej2 da la gramática; las convenciones para omitir paréntesis de MacLennan se mencionan una vez, junto a su notación, y el curso no las usa). Los términos como listas `(λ x M)` y `(M N)` y como árboles (ML-10-ej3), con un DOT. El ejemplo escribe `a-catedra`, que pasa una lista a la cadena de la notación de la cátedra, por casos (legible con el capítulo 1); leer la notación es la primera etapa del capítulo 9. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-1-gramatica, BB-2.1, BB-2.3, TAPL-5.1-sintaxis, PLLC-1.5, MIC-ej-expresiones-lambda, MIC-ej-def-y-trazas, MIC-ej-notaciones-simplificadas. |
| 6-4-ligaduras | texto | Libres y ligadas | ML-8-ej1, ROJ-1.1-libres-ligadas, BB-1-beta, BB-2.4, TAPL-5.1-alcance, TAPL-5.3-terminos | ejemplos/capitulo-06/6-4-ligaduras.scm | 1 | Primero en notaciones conocidas ($\sum_{i=1}^{n}$, $\int f(x)\,dx$, $\{x \mid x > 0\}$, la derivada): sitio de ligadura, alcance, aparición ligada y libre, renombrar sin cambiar el significado. Después en términos, con el DOT del árbol y una flecha de cada aparición ligada a su λ. El bloque de Scheme muestra lo mismo con `lambda` y `let` (vuelve 1-7-ambito-lexico). Se acreditan además, por afinidad, de los bancos nuevos: ROJ-1.1-libres-ligadas, BB-1-beta, BB-2.4, TAPL-5.1-alcance, TAPL-5.3-terminos. |
| 6-4-sustitucion | texto | Sustituir sin capturar | ML-8-ej3, FRSF-lambda-sust, ROJ-1.2-sustitucion, BB-2.8, TAPL-5.3-sustitucion, PLLC-ej-gramatica-y-sustitucion, MIC-ej-conversion-alfa | ejemplos/capitulo-06/6-4-sustitucion.scm | 2 | $[N/x]M$ con las seis reglas de la cátedra, numeradas, y una sustitución resuelta citando la regla de cada paso. La captura: un ejemplo que la sufre y el renombre α que la evita (ML-8-ej3). Los términos del bloque son datos; la sustitución como función es del capítulo 9. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-1.2-sustitucion, BB-2.8, TAPL-5.3-sustitucion, PLLC-ej-gramatica-y-sustitucion, MIC-ej-conversion-alfa. |
| 6-4-azucar | texto | Varios parámetros y let | ML-8-ej5, ML-8-ej10, BB-1-currificacion, TAPL-5.2-currificacion, PLLC-1.3, PLLC-ej-funciones-lambda, MIC-ej-abstraccion | ejemplos/capitulo-06/6-4-azucar.scm | 1 | Currificación: un término de dos parámetros como dos abstracciones anidadas, y la `lambda` de Scheme de dos argumentos frente a la currificada (vuelve 1-7-sumador). `let` como abstracción aplicada (ML-8-ej10; vuelve 1-7-let-es-lambda y 1-8-41) y el `where` de la matemática y de Haskell, que lleva el recuadro. Se acreditan además, por afinidad, de los bancos nuevos: BB-1-currificacion, TAPL-5.2-currificacion, PLLC-1.3, PLLC-ej-funciones-lambda, MIC-ej-abstraccion. |
| 6-4-01 | ★ | ¿Es un término? | FRSF-guia1-ej1, FRSF-guia1-ej3, ML-8.3, ML-8.4, ML-10.15, BB-ej-2.1, PLLC-ej-conjuntos-por-gramatica, PLLC-1.1, PLLC-ej-convenciones-de-parentesis, MIC-2.1 | ejercicios/capitulo-06/6-4-01-es-un-termino.scm | 1 | Tabla `clasificar` con cadenas en la notación de la cátedra: «término», «no es un término» (FRSF-guia1-ej1, ML-8.3, ML-8.4 sin las abreviaturas de MacLennan), y una segunda tabla con «aplicación», «abstracción», «variable» (FRSF-guia1-ej3). Tabla `escribir`: la lista de cinco términos (ML-10.15). Términos propios. Se acreditan además, por afinidad, de los bancos nuevos: BB-ej-2.1, PLLC-ej-conjuntos-por-gramatica, PLLC-1.1, PLLC-ej-convenciones-de-parentesis, MIC-2.1. |
| 6-4-02 | ★ | Libres y ligadas, en tabla | FRSF-guia1-ej2, ML-8.1, TSPL-2.5.3, RFSE-ej-variables-ligadas, PLLC-ej-valores-y-beta-v, MIC-ej-libres-y-ligadas, MIC-2.5 | ejercicios/capitulo-06/6-4-02-libres-y-ligadas.scm | 2 | Como el Ej. 2b de los parciales de FRSF (acreditados en 6-5-02): tabla `clasificar` por aparición numerada («sitio de ligadura», «ligada», «libre»), y tabla `escribir` con la lista de variables libres de cada término, en orden alfabético. TSPL-2.5.3: las variables libres de seis `lambda` de Scheme, incluidos los nombres de primitivas como `+` y `car`. Se acreditan además, por afinidad, de los bancos nuevos: RFSE-ej-variables-ligadas, PLLC-ej-valores-y-beta-v, MIC-ej-libres-y-ligadas, MIC-2.5. |
| 6-4-03 | ★ | Sustituciones con las seis reglas | FRSF-guia1-ej5, ML-9.1, ML-9.2, ML-8.5, FRSF-mc-13, CBN-2-reglas, MIC-2.6 | ejercicios/capitulo-06/6-4-03-sustituciones.scm | 2 | Tabla `escribir`: el resultado de $[N/x]M$ como lista, con el nombre nuevo fijado en el enunciado cuando hay que renombrar (ML-9.2 es el caso con captura). Tabla `clasificar`: la regla de cada paso, con opciones «regla 1» a «regla 6» (FRSF-guia1-ej5, FRSF-mc-13). ML-8.5: aplicar o rechazar cinco renombres («válido», «cambia el significado»). Las pruebas ocultas usan la copia del reductor del capítulo 9. Se acreditan además, por afinidad, de los bancos nuevos: CBN-2-reglas, MIC-2.6. |
| 6-4-04 | práctica | De Scheme a término | FRSF-mc-2, FRSF-mc-12 | ejercicios/capitulo-06/6-4-04-de-scheme-a-termino.scm | 1 | Tabla `clasificar` con opciones A–D: qué término corresponde a una expresión de Scheme y al revés. Preguntas propias al estilo del Ej. 1 de los parciales. |
| 6-4-05 | práctica | A qué λ apunta cada nombre | HtDP2e-ej-511, ML-8.25 | ejercicios/capitulo-06/6-4-05-a-que-lambda-apunta.scm | 1 | Las flechas de HtDP2e-ej-511 como tabla `clasificar`: para cada aparición numerada, la λ que la liga («λ₁», «λ₂», «λ₃», «libre»). ML-8.25: lo mismo en `let` anidados de Scheme. |
| 6-4-06 | práctica | Constructores, selectores y predicados de términos | HtDP2e-ej-512, C311-a2-5 | ejercicios/capitulo-06/6-4-06-selectores-de-terminos.scm | 1 | F1: `variable?`, `abstraccion?`, `aplicacion?`, sus selectores y constructores (HtDP2e-ej-512), y `termino?`, que reconoce las listas bien formadas (C311-a2-5, con `cond` en lugar de `match`). Supone 4.1 y 4.5. |
| 6-4-07 | práctica | Otra representación de los términos | HtDP2e-ej-513 | ejercicios/capitulo-06/6-4-07-otra-representacion.scm | 1 | F15: los mismos constructores y selectores sobre listas etiquetadas (`(var x)`, `(abs x M)`, `(apl M N)`) en lugar de los registros de HtDP; las pruebas de 6-4-06 corren contra las dos. Supone 4.1. |
| 6-4-08 | práctica | ¿Aparece? Todas las variables | C311-a2-6, C311-a2-7, C311-a2-8, C311-a2 | ejercicios/capitulo-06/6-4-08-variables-que-aparecen.scm | 1 | F1: `aparece?` (C311-a2-6), la lista de todas las variables (C311-a2-7) y sin repetidos (C311-a2-8). Del grupo C311-a2, la parte de variables; las libres y ligadas como función (C311-a2-9 a 12 y 16) van al capítulo 9, y la parte de recursión tiene sus propios ids en los capítulos 3 y 5. Supone 3.8 y 4.5. |
| 6-4-09 | práctica | Un término con x libre y ligada | HtDP2e-ej-514 | ejercicios/capitulo-06/6-4-09-libre-y-ligada.scm | 1 | F10: definir tres términos distintos donde `x` aparece libre y ligada a la vez. Las pruebas usan la copia oculta de las funciones de libres y ligadas del capítulo 9. |
| 6-4-10 | práctica | La lambda currificada como dato | PY-fa19-disc11.make-lambda, PY-sp22-hw07.curry-cook | ejercicios/capitulo-06/6-4-10-lambda-currificada.scm | 1 | F1: construir como lista una `lambda` a partir de parámetros y cuerpo (PY-fa19-disc11.make-lambda) y su versión currificada, una `lambda` por parámetro (PY-sp22-hw07.curry-cook). Del Python de CS61A a Scheme. Supone 1.4 (cuasicita) y 3.x. |
| 6-4-11 | práctica | ¿Cambia el significado? | ML-8.2 | ejercicios/capitulo-06/6-4-11-cambia-el-significado.scm | 2 | Tabla `clasificar` («no cambia», «cambia») para renombres indicados en expresiones matemáticas y en términos. La razón, en la solución. |
| 6-4-12 | práctica | Una abstracción aplicada a otra | ML-10.16 | ejercicios/capitulo-06/6-4-12-abstraccion-a-abstraccion.scm | 2 | Tabla `clasificar` de frases («verdadero», «falso») sobre por qué no hace falta una regla aparte para aplicar una abstracción a otra abstracción. |
| 6-4-13 | práctica | or como let e if | PY-fa22-disc11.make-or, PY-fa22-disc13.make-long-or | ejercicios/capitulo-06/6-4-13-or-como-let-e-if.scm | 2 | F1: armar como lista el `let` con `if` equivalente a un `or` de dos expresiones, que evalúa la primera una sola vez, y el anidado para muchas. Las pruebas comparan las listas. Supone 1.4 y 3.x. |
| 6-4-14 | práctica | De un switch a cond | PY-sp24-hw09.switch-to-cond | ejercicios/capitulo-06/6-4-14-switch-a-cond.scm | 2 | F1: una lista `(switch valor (caso resultado) …)` pasada al `cond` equivalente. Supone 1.4 y 5.1 (`map`). |
| 6-4-15 | práctica | Una potencia escrita como programa | PY-fa22-disc11.pow-expr | ejercicios/capitulo-06/6-4-15-potencia-como-programa.scm | 2 | F1: generar sin calcularla la expresión que eleva `n` a `p` con cuadrados y productos (la idea de SICP 1.16). Las pruebas comparan la lista y su tamaño; sin `eval`, el valor de la expresión se comprueba con un evaluador chico de `*` dado en las pruebas. |
| 6-4-16 | práctica | Generar el generador de or | PY-fa22-disc11.make-make-or | ejercicios/capitulo-06/6-4-16-generador-de-or.scm | 3 | F1: una expresión cuasicitada cuyo valor es la definición de `armar-or` de 6-4-13, como lista. El enunciado fija los nombres de los parámetros, así que las pruebas comparan la lista exacta (sin `eval`, que la Parte I excluye). |
| 6-4-17 | práctica | Llamadas de un solo operando | PY-fa21-final.Q4a, PY-fa21-final.Q4c | ejercicios/capitulo-06/6-4-17-llamadas-de-un-operando.scm | 3 | F1: construir `(((f a) b) c)` a partir de un operador y una lista de operandos (Q4a), y transformar una expresión cuyas llamadas tienen varios operandos en una donde toda llamada tiene uno (Q4c): la currificación como transformación de programas. Supone 4.5. |
| 6-4-18 | práctica | Todo let a lambda | PY-sp23-proj04.opt | ejercicios/capitulo-06/6-4-18-todo-let-a-lambda.scm | 3 | F1: reescribir cada `let`, anidado en cualquier lugar, como aplicación de `lambda` (SICP 4.6). Es la versión recursiva de 1-8-41, que lo hace solo en el nivel de arriba. Supone 4.5 y 5.1. |
| 6-4-19 | práctica | Variables libres de un minilenguaje | CHI-C1-2 | ejercicios/capitulo-06/6-4-19-libres-de-un-minilenguaje.scm | 3 | F1: las variables libres de expresiones con `+`, `if` y `let` de una variable, y después de varias con `map`. No es la etapa del capítulo 9: el lenguaje es otro (`let` e `if`, no términos lambda). Supone 3.8, 4.5 y 5.1. |
| 6-4-20 | práctica | Direcciones léxicas e índices de De Bruijn | C311-a3-1, HtDP2e-ej-517 | ejercicios/capitulo-06/6-4-20-de-bruijn.scm | 3 | F1: reemplazar cada variable ligada por la cantidad de λ entre ella y la suya, con un acumulador de las variables ligadas (C311-a3-1); las libres quedan con su nombre. HtDP2e-ej-517 pide lo mismo. Supone 4.5. |
| 6-4-21 | práctica | ¿Alfa-equivalentes? | C311-F15-a2-D2 | ejercicios/capitulo-06/6-4-21-alfa-equivalentes.scm | 3 | F1: dos términos son α-equivalentes si tienen los mismos índices de De Bruijn (usa 6-4-20). Es la comparación con que Verificar corrige los términos; escribirla no adelanta el capítulo 9. |
| 6-4-22 | práctica | Ligadas con nombres únicos | 61A-H8.X | ejercicios/capitulo-06/6-4-22-nombres-unicos.scm | 3 | F1: renombrar las variables ligadas de una `lambda` citada para que todas sean distintas. La fuente usa un contador con estado: aquí el contador se pasa y se devuelve con el resultado. La pregunta del marco global único va a la solución. Supone 4.5. |

## 6.5 Reducción y formas normales

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-5-regla-beta | texto | La regla β es el modelo de sustitución | FRC-U4-b, CA-ej-sustitucion-de-libres, 61A-L6.1a | ejemplos/capitulo-06/6-5-regla-beta.scm | 1 | $(\lambda x.(+\;x\;5)\;3) \to_\beta (+\;3\;5)$ en el cálculo con números (FRC-U4-b), al lado de `((lambda (x) (+ x 5)) 3)` en Scheme: es la regla de aplicación de 2.6. La sustitución solo cambia las apariciones libres: con una `lambda` interna que repite el parámetro, el resultado es el que da Scheme y no el de un reemplazo ingenuo (CA-ej-sustitucion-de-libres, datos propios). De 61A-L6.1a, la idea de seguir paso a paso la aplicación de una `lambda` por sustitución, con código propio y sin `scheme-1`, que va al capítulo 9. |
| 6-5-estrategias | texto | Orden normal y orden aplicativo | FRSF-lambda-estrategias, ML-8-ej4, HtDP2e-ej-284, L26-ej1, BB-4.2, BB-4.3, BB-4.6, BB-ej-4.8, TAPL-5.1-beta, TAPL-5.2-omega, PLLC-4.15, PLLC-5.1, MIC-ej-identidad, MIC-ej-autoaplicacion, MIC-ej-aplicar-funcion, MIC-ej-funciones-de-funciones, MIC-ej-forma-normal, MIC-ej-orden-normal, MIC-ej-lambda-en-lisp | ejemplos/capitulo-06/6-5-estrategias.scm | 2 | Forma normal y un término sin ella, $\Omega = (\lambda x.(x\,x)\;\lambda x.(x\,x))$ (ML-8-ej4; en Scheme, la autoaplicación de HtDP2e-ej-284: la identidad aplicada a sí misma da la identidad, y Ω no termina, fila `no-termina`). El redex de más afuera a la izquierda y el de más adentro a la izquierda; $(\lambda x.y\;\Omega)$ llega a $y$ en orden normal y no en orden aplicativo (FRSF-lambda-estrategias; L26-ej1 es el mismo caso en Scheme: un procedimiento constante aplicado a un cálculo que no termina). Mermaid de los dos caminos. Se acreditan además, por afinidad, de los bancos nuevos: BB-4.2, BB-4.3, BB-4.6, BB-ej-4.8, TAPL-5.1-beta, TAPL-5.2-omega, PLLC-4.15, PLLC-5.1, MIC-ej-identidad, MIC-ej-autoaplicacion, MIC-ej-aplicar-funcion, MIC-ej-funciones-de-funciones, MIC-ej-forma-normal, MIC-ej-orden-normal, MIC-ej-lambda-en-lisp. |
| 6-5-church-rosser | texto | Una sola forma normal | ML-9-ej1, TFP-ej-church-rosser, BB-4.9, BB-4.20, PLLC-ej-consistencia, PLLC-ej-formas-normales, MIC-ej-church-rosser | ejemplos/capitulo-06/6-5-church-rosser.scm | 2 | El grafo de reducción de un término con dos redex: todos los caminos llegan a la misma forma normal. Propiedad del diamante y teorema de Church-Rosser, enunciados sin demostración; el orden normal encuentra la forma normal si existe. Mermaid con etiquetas KaTeX (nodos: términos; aristas: $\to_\beta$). El bloque de Scheme evalúa el mismo término en dos órdenes, con `lambda` demoradas. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-church-rosser, BB-4.9, BB-4.20, PLLC-ej-consistencia, PLLC-ej-formas-normales, MIC-ej-church-rosser. |
| 6-5-01 | ★ | Redex y forma normal | FRSF-guia1-ej4, ML-8.7, TFP-regla-2, BB-ej-2.6, PLLC-1.4 | ejercicios/capitulo-06/6-5-01-redex-y-forma-normal.scm | 1 | Como el Ej. 2a de los parciales: tabla `clasificar` («en forma normal», «no») para varios términos (ML-8.7), y tabla `escribir` con el redex de más afuera a la izquierda y la cantidad de redex de cada uno. Términos propios. Se acreditan además, por afinidad, de los bancos nuevos: TFP-regla-2, BB-ej-2.6, PLLC-1.4. |
| 6-5-02 | ★ | Forma normal paso a paso | FRSF-guia1-ej6, FRSF-parcial-2C2022-ej2, FRSF-parcial-1C2023-ej2, FRSF-parcial-1C2015-ej2, FRSF-parcial-2C2018-ej2, FRSF-lambda-resol-2013, FRSF-lambda-resol-2014, ML-8.8, ML-8.6, BB-ej-2.5, BB-ej-2.7, PLLC-4.1, MIC-2.2 | ejercicios/capitulo-06/6-5-02-forma-normal-paso-a-paso.scm | 2 | El Ej. 2 de los parciales de FRSF (2a, 2b y 2c; la tabla de libres y ligadas es la de 6-4-02). Tabla `escribir`: el término después de cada paso, con la estrategia indicada, uno por fila, hasta la forma normal; el nombre nuevo de un renombre lo fija el enunciado. Tabla `clasificar`: la regla de cada paso. ML-8.6: un caso donde hay que renombrar antes de reducir; ML-8.8, funciones aplicadas a abstracciones. Las dos resoluciones de la cátedra son el modelo de la solución guiada, con términos propios. Se acreditan además, por afinidad, de los bancos nuevos: BB-ej-2.5, BB-ej-2.7, PLLC-4.1, MIC-2.2. |
| 6-5-03 | ★ | Opción múltiple: regla β, redex y forma normal | FRSF-mc-1, FRSF-mc-4, FRSF-mc-8, FRSF-mc-9, FRSF-mc-11, FRSF-parcial-2C2022-ej1a, FRSF-parcial-2C2022-ej1b, FRSF-parcial-2C2022-ej1c, FRSF-parcial-2C2022-ej1e, FRSF-parcial-1C2015-ej1.1, FRSF-parcial-1C2015-ej1.2, FRSF-parcial-1C2015-ej1.3 | ejercicios/capitulo-06/6-5-03-opcion-multiple.scm | 1 | Tabla `clasificar` con opciones por fila agrupadas en tablas (A–D, o «verdadero»/«falso»), como el Ej. 1 de los parciales. Preguntas propias que cubren lo que preguntan las de la cátedra. |
| 6-5-04 | práctica | Aplicar una abstracción a su variable | ML-6.14, ML-8.18 | ejercicios/capitulo-06/6-5-04-abstraccion-a-su-variable.scm | 2 | Tabla `escribir` con las reducciones: $(\lambda x.M\;x) \to_\beta M$ (ML-6.14, la regla de cancelación) y la aplicación de una abstracción sobre un par de parámetros (ML-8.18, con los pares de 6-6-pares escritos en el enunciado). La prueba general, en la solución. |
| 6-5-05 | práctica | ¿Son convertibles? | ML-9.3, BB-2.7, PLLC-4.2 | ejercicios/capitulo-06/6-5-05-convertibles.scm | 2 | Tabla `clasificar` («convertibles», «no») para pares de términos, y `escribir` con un término al que llegan los dos cuando lo son. Se acreditan además, por afinidad, de los bancos nuevos: BB-2.7, PLLC-4.2. |
| 6-5-06 | práctica | El grafo de reducción | —, BB-ej-4.2, BB-ej-4.10 | ejercicios/capitulo-06/6-5-06-grafo-de-reduccion.scm | 2 | Propio: la Unidad 6 de FRSF nombra el grafo de reducción y ninguna fuente lo trae (`cursos-anteriores.md`, sección 8). Tabla `escribir`: los sucesores de cada nodo, como lista de términos en el orden de sus redex de izquierda a derecha; tabla `clasificar`: ¿hay un camino infinito?, ¿cuántas formas normales?, ¿qué camino sigue cada estrategia? La solución dibuja el grafo en Mermaid con KaTeX. Se acreditan además, por afinidad, de los bancos nuevos: BB-ej-4.2, BB-ej-4.10. |
| 6-5-07 | práctica | El árbol que da 28 | CA-10.13 | ejercicios/capitulo-06/6-5-07-el-arbol-que-da-28.scm | 3 | El ejemplo de 6-5-regla-beta seguido hasta el final: tabla `escribir` con algunos de los árboles intermedios (como expresiones de Scheme) y con su cantidad. La fuente lo pide en pareja: la solución lo sugiere como actividad de laboratorio. |
| 6-5-08 | práctica | Combinadores por ecuaciones | BB-ej-2.8, BB-ej-2.9 | ejercicios/capitulo-06/6-5-08-combinadores-ecuaciones.scm | 1 | De un banco nuevo (ejercicio). BB-ej-2.8: Escribir combinadores que cumplan dos ecuaciones dadas (reordenan y repiten sus argumentos). BB-ej-2.9: Hallar términos cerrados que cumplan dos ecuaciones simples con I. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 6.6 Codificar datos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-6-booleanos | texto | Verdadero y falso como funciones que eligen | ML-8-ej7, FRSF-lambda-extra, ROJ-3-booleanos, ROJ-3.1-conectivos, BB-2.10, BB-3.1, TAPL-5.2-booleanos, TAPL-5.2.6, PLLC-ej-relaciones-y-clausuras, PLLC-1.2, PLLC-ej-booleanos, MIC-ej-condicional, MIC-ej-not, MIC-ej-and, MIC-ej-lambda-en-scheme | ejemplos/capitulo-06/6-6-booleanos.scm | 1 | `verdadero`, `falso`, `si`, `no` e `y` como `lambda` currificadas de Scheme, con `a-booleano` para probarlas, y como términos reducidos paso a paso (ML-8-ej7; las propiedades se prueban por reducción). En Scheme, `si` evalúa sus dos ramas (6.1): para una rama que no termina, se demoran con `(lambda () …)`. El material de la cátedra (`FRSF-lambda-extra`) está fuera de examen: la sección lo dice. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-3-booleanos, ROJ-3.1-conectivos, BB-2.10, BB-3.1, TAPL-5.2-booleanos, TAPL-5.2.6, PLLC-ej-relaciones-y-clausuras, PLLC-1.2, PLLC-ej-booleanos, MIC-ej-condicional, MIC-ej-not, MIC-ej-and, MIC-ej-lambda-en-scheme. |
| 6-6-pares | texto | Pares hechos de funciones | ML-8-ej8, 61A-L4.6c, ROJ-3.3-predecesor, TAPL-5.2-pares, SICP-ej-pares-procedurales, PLLC-ej-pares, MIC-ej-seleccionar-primero, MIC-ej-seleccionar-segundo, MIC-ej-hacer-par, MIC-2.4 | ejemplos/capitulo-06/6-6-pares.scm | 1 | `par`, `izquierda` y `derecha` como términos (ML-8-ej8) y como `lambda` de Scheme: el `cons` de SICP 2.4 que devuelve un procedimiento (61A-L4.6c). Las funciones de dos argumentos sin currificar, sobre pares. Vuelve 1-7-sumador. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-3.3-predecesor, TAPL-5.2-pares, SICP-ej-pares-procedurales, PLLC-ej-pares, MIC-ej-seleccionar-primero, MIC-ej-seleccionar-segundo, MIC-ej-hacer-par, MIC-2.4. |
| 6-6-numerales | texto | Numerales de Church: repetir n veces | —, BB-3.15, TAPL-5.2-representacion, PLLC-4.8, PLLC-14.4, MIC-ej-repeticion-y-recursion | ejemplos/capitulo-06/6-6-numerales.scm | 2 | Propio. `dos` y `tres` aplican una función dos y tres veces; aplicados a `1+` y a 0 dan un número de Scheme; la suma como composición de repeticiones; `dos` como término. No resuelve el ★ 6-6-01 (cero, uno, sucesor, conversiones). Se acreditan además, por afinidad, de los bancos nuevos: BB-3.15, TAPL-5.2-representacion, PLLC-4.8, PLLC-14.4, MIC-ej-repeticion-y-recursion. |
| 6-6-01 | ★ | Repetidores | CS2500-S23-Lab8-14, CS2500-S23-Lab8-15, CS2500-S23-Lab8-16, CS2500-S23-Lab8-17, ROJ-2-sucesor, BB-3.14, TAPL-5.2.2, TAPL-5.2-enriquecer, TAPL-5.2.10, PLLC-4.6, PLLC-4.10 | ejercicios/capitulo-06/6-6-01-repetidores.scm | 2 | F1: `cero` y `uno` (aplicar la función cero y una vez; Lab8-14), `a-natural` (cuántas veces aplica; Lab8-15), `sucesor` (Lab8-16) y `desde-natural` por recursión sobre n (Lab8-17). Las pruebas comparan con `a-natural`. Solo `lambda` y la recursión de 1.8. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-2-sucesor, BB-3.14, TAPL-5.2.2, TAPL-5.2-enriquecer, TAPL-5.2.10, PLLC-4.6, PLLC-4.10. |
| 6-6-02 | práctica | Disyunción e igualdad de booleanos | ML-8.11, ML-8.12, ML-8.13, TAPL-5.2.1, PLLC-4.4, MIC-2.3, MIC-ej-or, MIC-3.1, MIC-3.2, MIC-3.3 | ejercicios/capitulo-06/6-6-02-disyuncion-e-igualdad.scm | 1 | F1: `o` (ML-8.11) e `igual-booleano` (ML-8.12) en Scheme, probados con `a-booleano` en las cuatro combinaciones. Tabla `escribir`: la reducción de una fila de cada tabla de verdad como término; las demás propiedades (ML-8.13), en la solución. Se acreditan además, por afinidad, de los bancos nuevos: TAPL-5.2.1, PLLC-4.4, MIC-2.3, MIC-ej-or, MIC-3.1, MIC-3.2, MIC-3.3. |
| 6-6-03 | práctica | La derecha de un par | ML-8.14, ML-8.15, ML-8.19, PLLC-4.5 | ejercicios/capitulo-06/6-6-03-derecha-de-un-par.scm | 1 | Tabla `escribir`: los pasos de la reducción de la derecha de un par a su segunda componente (ML-8.14). F1: `pares-iguales?` a partir de igualdades de las componentes (ML-8.15). ML-8.19: dos definiciones de una operación sobre pares que coinciden, con una fila `predecir` por caso. Se acreditan además, por afinidad, de los bancos nuevos: PLLC-4.5. |
| 6-6-04 | práctica | Los naturales de MacLennan | ML-8-ej12, ML-8.29, ML-8.30, ML-8.31, ROJ-3.2-es-cero, BB-3.3, TAPL-5.2-iszro, TAPL-5.2-prd, PLLC-4.7, MIC-ej-naturales, MIC-3.4 | ejercicios/capitulo-06/6-6-04-naturales-de-maclennan.scm | 1 | La codificación con cero, sucesor, predecesor y prueba de cero (ML-8-ej12), distinta de la de Church. Tabla `escribir`: los términos de 0, 1 y 2 y de las operaciones (ML-8.29); la prueba de cero reducida en 0 y en 1 (ML-8.30) y la suma de 3 y 2 (ML-8.31). La suma recursiva de ML-8-ej12 se escribe con nombres; sin nombres, en 6.7. Su conmutatividad es 6-8-35. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-3.2-es-cero, BB-3.3, TAPL-5.2-iszro, TAPL-5.2-prd, PLLC-4.7, MIC-ej-naturales, MIC-3.4. |
| 6-6-05 | práctica | Comparar sin condicionales | ML-8.46 | ejercicios/capitulo-06/6-6-05-comparar-sin-condicionales.scm | 1 | F1: distinto, mayor, menor o igual y mayor o igual a partir de `menor?` e `igual?` codificados, sin `if` ni recursión (F16: Verificar mira que no aparezcan). |
| 6-6-06 | práctica | Operadores sobre tuplas | ML-8.16, ML-8.17 | ejercicios/capitulo-06/6-6-06-operadores-sobre-tuplas.scm | 2 | ML-8.16: tabla `clasificar` de las ecuaciones del contrato del par (como 2.8), cuáles cumple la codificación. ML-8.17: F1 con los operadores booleanos de varios argumentos sobre una tupla, sin currificar. |
| 6-6-07 | práctica | Un par que responde mensajes | 61A-F3.P8 | ejercicios/capitulo-06/6-6-07-par-por-mensajes.scm | 2 | El par de SICP como procedimiento que despacha por un símbolo (`primero`, `resto`); F1: agregarle el mensaje `segundo`. Supone 1.6 (`case`). |
| 6-6-08 | práctica | Listas codificadas | ML-8-ej9, ML-8.20, ML-8.21, ML-8.22, ML-8.23, ROJ-P8, ROJ-P9, TAPL-5.2.8, PLLC-4.13, MIC-ej-representacion-de-listas | ejercicios/capitulo-06/6-6-08-listas-codificadas.scm | 2 | Una suma de tipos como par (etiqueta, valor), y con ella la lista vacía, `cons`, primero, resto y ¿vacía? (ML-8-ej9). F1 en Scheme con `a-lista` para probar; tabla `escribir` con primero, resto y segundo de una lista de dos elementos reducidos (ML-8.21); el contrato de la suma (ML-8.20) y las demás propiedades (ML-8.22), en la solución. ML-8.23: tabla `clasificar`: por qué la igualdad no se puede dar todavía (pide recursión, 6-7-05). Se acreditan además, por afinidad, de los bancos nuevos: ROJ-P8, ROJ-P9, TAPL-5.2.8, PLLC-4.13, MIC-ej-representacion-de-listas. |
| 6-6-09 | práctica | Sumar numerales reduciendo | ML-8.9, ROJ-2-numerales, ROJ-2.1-suma, BB-2.14, BB-ej-3.1i, BB-ej-3.4, BB-ej-4.11, TAPL-5.2-numerales, TAPL-5.2.3 | ejercicios/capitulo-06/6-6-09-sumar-reduciendo.scm | 2 | Tabla `escribir`: la forma normal de sumas de numerales de Church dados (cero a tres) con la suma como término, paso a paso. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-2-numerales, ROJ-2.1-suma, BB-2.14, BB-ej-3.1i, BB-ej-3.4, BB-ej-4.11, TAPL-5.2-numerales, TAPL-5.2.3. |
| 6-6-10 | práctica | Resta, producto, igualdad y menor | ML-8.34, ML-8.36, ML-8.39, ML-8.40, ROJ-3.4-comparar, ROJ-P1, TAPL-5.2.5, TAPL-5.2.7, MIC-ej-potencia, MIC-ej-resta, MIC-ej-comparaciones, MIC-4.5 | ejercicios/capitulo-06/6-6-10-resta-producto-igualdad.scm | 2 | F1 sobre los naturales de 6-6-04, con recursión y nombres: la resta (ML-8.34), el producto con base en cero (ML-8.36), la igualdad por predecesores sucesivos y una versión más simple (ML-8.39), y menor que (ML-8.40). El `si` codificado necesita las ramas demoradas: el enunciado lo recuerda. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-3.4-comparar, ROJ-P1, TAPL-5.2.5, TAPL-5.2.7, MIC-ej-potencia, MIC-ej-resta, MIC-ej-comparaciones, MIC-4.5. |
| 6-6-11 | práctica | Cociente y resto | ML-8.43, ML-8.45, ML-8.38, ROJ-P4, MIC-ej-division, MIC-4.6 | ejercicios/capitulo-06/6-6-11-cociente-y-resto.scm | 2 | F1: una función que devuelve el par (cociente, resto) y, a partir de ella, cada uno por separado (ML-8.43, ML-8.45). ML-8.38: tabla `clasificar` de por qué la división es más complicada que las otras tres. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-P4, MIC-ej-division, MIC-4.6. |
| 6-6-12 | práctica | Aritmética de Church | 61A-H4.X2, C311-a3-6, ROJ-2.2-producto, TAPL-5.2.4, PLLC-ej-numerales-de-church, PLLC-4.9 | ejercicios/capitulo-06/6-6-12-aritmetica-de-church.scm | 3 | F1 sobre los repetidores de 6-6-01: suma, producto y potencia (61A-H4.X2, SICP 2.6; C311-a3-6) y, como desafío, el predecesor y la resta. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-2.2-producto, TAPL-5.2.4, PLLC-ej-numerales-de-church, PLLC-4.9. |
| 6-6-13 | práctica | Un tipo de tres variantes | ML-8.24 | ejercicios/capitulo-06/6-6-13-tres-variantes.scm | 3 | F1: constructores, discriminadores y selectores de un tipo recursivo de tres variantes (por ejemplo, un árbol con hojas, nodos unarios y binarios), codificados con pares y etiquetas. Supone 4.1. |
| 6-6-14 | práctica | Binarios como listas de booleanos | ML-8.47, PLLC-4.3 | ejercicios/capitulo-06/6-6-14-binarios.scm | 3 | F1: sucesor, suma y comparaciones de naturales escritos como listas de booleanos codificados, el bit menos significativo primero. Se acreditan además, por afinidad, de los bancos nuevos: PLLC-4.3. |
| 6-6-15 | práctica | Enteros con signo | ML-8.48, ROJ-P2, ROJ-P3, ROJ-P6 | ejercicios/capitulo-06/6-6-15-enteros-con-signo.scm | 3 | F1: un entero como par (signo, natural) con las operaciones de su contrato. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-P2, ROJ-P3, ROJ-P6. |
| 6-6-16 | práctica | Cadenas codificadas | ML-8.50, MIC-ej-caracteres | ejercicios/capitulo-06/6-6-16-cadenas-codificadas.scm | 3 | F1: una cadena como lista codificada de caracteres codificados como naturales; `a-cadena` para probar, con `integer->char`. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-caracteres. |
| 6-6-17 | práctica | Aritmética de racionales | ROJ-P7 | ejercicios/capitulo-06/6-6-17-aritmetica-racionales.scm | 3 | De un banco nuevo (ejercicio). ROJ-P7: Sumar, restar, multiplicar y dividir racionales. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 6.7 Recursión sin nombres

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-7-largo-sin-nombre | texto | El largo sin define | TLS-9.92-9.124, L26-ej7, PLLC-ej-recursion-por-macro, MIC-ej-recursion-por-definicion | ejemplos/capitulo-06/6-7-largo-sin-nombre.scm | 2 | Sin `define`, el largo no puede llamarse a sí mismo: se arma a mano para listas de hasta 0, 1 y 2 elementos con `eternidad` (una función que no termina) en el fondo; se abstrae la fábrica que arma la versión siguiente y se ve que haría falta una torre infinita (TLS-9.92-9.124). Después la fábrica se recibe a sí misma: la autoaplicación corregida y trazada (L26-ej7). Las aplicaciones a `eternidad` que no terminan son filas `predecir`, no bloques. Se acreditan además, por afinidad, de los bancos nuevos: PLLC-ej-recursion-por-macro, MIC-ej-recursion-por-definicion. |
| 6-7-combinador-y | texto | De la autoaplicación al combinador | TLS-Y, L26-ej8, L26-ej9, L26-ej10, ML-8-ej11, ML-12-ej3, ROJ-4-Y, BB-2.12, BB-3.11, BB-4.24, TAPL-5.2-fix, DP-Q4.2-3, PLLC-ej-sacar-autoaplicacion, PLLC-ej-combinador-y, PLLC-ej-yv, PLLC-ej-normalizacion, PLLC-ej-fix, MIC-ej-reduccion-eta, MIC-ej-orden-aplicativo, MIC-ej-funcion-recursiva, MIC-ej-lambda-en-ml | ejemplos/capitulo-06/6-7-combinador-y.scm | 3 | Al separar la autoaplicación para recuperar la forma del largo, el cálculo no termina en orden aplicativo; se demora con una `lambda` de un argumento (expansión η) y se saca la función que se parece al largo (TLS-Y, L26-ej8, L26-ej9). La derivación guiada con el factorial (L26-ej10). En el cálculo lambda: el factorial como punto fijo de un funcional y Y, que con orden normal funciona (ML-8-ej11, ML-12-ej3); el combinador de Scheme es el que suele llamarse Z, y la diferencia es la expansión η. Mermaid de la cadena de transformaciones. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-4-Y, BB-2.12, BB-3.11, BB-4.24, TAPL-5.2-fix, DP-Q4.2-3, PLLC-ej-sacar-autoaplicacion, PLLC-ej-combinador-y, PLLC-ej-yv, PLLC-ej-normalizacion, PLLC-ej-fix, MIC-ej-reduccion-eta, MIC-ej-orden-aplicativo, MIC-ej-funcion-recursiva, MIC-ej-lambda-en-ml. |
| 6-7-01 | ★ | Una suma recursiva sin define | TSPL-3.2-ej1, CA-ej-factorial-autoaplicado, RFSE-ej-label, PLLC-4.11 | ejercicios/capitulo-06/6-7-01-suma-sin-define.scm | 2 | Un `let` no alcanza para una suma recursiva local (TSPL-3.2-ej1): F16, la suma de una lista con un procedimiento que se recibe a sí mismo como argumento, sin `define` interno, `letrec` ni `let` con nombre. CA-ej-factorial-autoaplicado (el factorial con una fábrica dentro de un `let`) es el modelo de la solución. Solo supone 1.5–1.8. Se acreditan además, por afinidad, de los bancos nuevos: RFSE-ej-label, PLLC-4.11. |
| 6-7-02 | práctica | La autoaplicación que no termina | TLS-9.125-9.144, ML-12.13, BB-ej-5.2, TAPL-5.2.9, PLLC-ej-autoaplicacion, MIC-ej-pasarse-a-si-misma | ejercicios/capitulo-06/6-7-02-autoaplicacion-que-no-termina.scm | 2 | Tabla `predecir` sobre los pasos de 6-7-largo-sin-nombre y 6-7-combinador-y: la fábrica aplicada a sí misma da el largo (valores), y la versión que separa la autoaplicación da `no-termina` (TLS-9.125-9.144). ML-12.13: la expansión de Y en orden aplicativo, también `no-termina`; la traza del árbol, en la solución. Se acreditan además, por afinidad, de los bancos nuevos: BB-ej-5.2, TAPL-5.2.9, PLLC-ej-autoaplicacion, MIC-ej-pasarse-a-si-misma. |
| 6-7-03 | práctica | De una declaración recursiva a un término | ML-10.2, MIC-ej-notacion-rec | ejercicios/capitulo-06/6-7-03-de-let-rec-a-y.scm | 2 | Tabla `escribir`: el término después de aplicar cada regla (`let rec` a `let` con Y, `let` a abstracción aplicada) a una declaración recursiva chica. Términos como listas. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-notacion-rec. |
| 6-7-04 | práctica | El factorial de 3 con Y, paso a paso | ML-8.26, L26-ej11, ROJ-4-suma-hasta-n, PLLC-4.12, MIC-4.1, MIC-4.2 | ejercicios/capitulo-06/6-7-04-factorial-con-y.scm | 2 | Tabla `escribir`: algunos términos de la reducción del factorial de 3 definido con Y, en el cálculo con números (ML-8.26; L26-ej11 lo expande para 10, aquí 3). Tabla `clasificar`: la identidad de punto fijo, $(Y\,F) = (F\,(Y\,F))$, con «verdadero»/«falso» para variantes. Se acreditan además, por afinidad, de los bancos nuevos: ROJ-4-suma-hasta-n, PLLC-4.12, MIC-4.1, MIC-4.2. |
| 6-7-05 | práctica | Igualdad de listas codificadas | ML-8.28, PLLC-4.14 | ejercicios/capitulo-06/6-7-05-igualdad-de-listas-codificadas.scm | 2 | F1: la igualdad de las listas de 6-6-08, recursiva, sin `define` que se nombre a sí misma: con el combinador de 6-7-combinador-y (F16). Responde la pregunta de ML-8.23. Se acreditan además, por afinidad, de los bancos nuevos: PLLC-4.14. |
| 6-7-06 | práctica | Factorial y map sin ningún nombre | 61A-H2.X, 61A-L6.1b, ROJ-P5, BB-ej-3.1ii | ejercicios/capitulo-06/6-7-06-sin-ningun-nombre.scm | 3 | F16: una sola expresión, sin `define`, `letrec` ni `let` con nombre, cuyo valor es el factorial de 10 (61A-H2.X, SICP 4.21); y un `map` que se pasa a sí mismo como argumento (61A-L6.1b, fuera del evaluador `scheme-1`, que va al capítulo 9). Se acreditan además, por afinidad, de los bancos nuevos: ROJ-P5, BB-ej-3.1ii. |
| 6-7-07 | práctica | Recursión mutua sin nombres | ML-8.27, ROJ-P10, BB-ej-2.10, BB-ej-2.11, BB-3.17, BB-ej-3.3, TAPL-5.2.11 | ejercicios/capitulo-06/6-7-07-recursion-mutua.scm | 3 | F16: `par?` e `impar?` mutuamente recursivos sin nombres, con un combinador para dos funciones (un par de funciones como punto fijo). Se acreditan además, por afinidad, de los bancos nuevos: ROJ-P10, BB-ej-2.10, BB-ej-2.11, BB-3.17, BB-ej-3.3, TAPL-5.2.11. |
| 6-7-08 | práctica | Sumatorias con lambda | MIC-4.3, MIC-4.4 | ejercicios/capitulo-06/6-7-08-sumatorias-lambda.scm | 2 | De un banco nuevo (ejercicio). MIC-4.3: Escribir la suma de una función aplicada a los naturales de 0 a n, y reducirla con la función doble. MIC-4.4: Como la anterior pero bajando de a un paso dado, y reducirla con dos valores iniciales. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 6.8 Prueba por inducción

Todos los ejercicios de esta sección usan el formato `DG` (demostración guiada; ver el plan de
6.8), salvo donde la nota dice otra cosa. «Supone» nombra la sección donde se definen las funciones
de la prueba; el `;;; contexto` las repite.

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 6-8-naturales | texto | La fila de fichas: el factorial | L3-ej8, CA-2.2, CA-ej-cuadrado-por-induccion, PRE-4.2, TFP-ej-sin-bottom, PLLC-ej-induccion-estructural, MIC-ej-origenes | ejemplos/capitulo-06/6-8-naturales.scm | 2 | Los naturales como gramática (0, o el sucesor de un natural: PRE-4.2) dan a la vez la plantilla de la recursión y el esquema de la prueba. El factorial calcula n! (L3-ej8, CA-2.2: para qué argumentos vale), con caso base, hipótesis inductiva, paso y conclusión. Un cuadrado que suma 2n − 1 al anterior (CA-ej-cuadrado-por-induccion): la prueba usa que `+` y `-` funcionan y necesita que la función termine. La fila de fichas de dominó de FRBA (acreditada en 1-8-factorial) y el «pensar en una capa» de 1-8-suma-hasta. Mermaid de la fila de fichas. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-sin-bottom, PLLC-ej-induccion-estructural, MIC-ej-origenes. |
| 6-8-listas | texto | Inducción sobre listas: longitud y map | L13-ej1, ML-2.26, ML-6.17 | ejemplos/capitulo-06/6-8-listas.scm | 2 | La `longitud` recursiva cuenta los elementos (ML-2.26), y `map` es correcta (L13-ej1): la lista vacía y el `cons` como los dos casos de la prueba. ML-6.17 (el prototipo de `map` cumple su arquetipo) es la misma prueba con las ecuaciones de 5.1 como especificación. Una fila `predecir` final ilustra el formato `DG`: probar en muchas listas no es demostrar. Lleva el recuadro Haskell (ecuaciones con patrones). |
| 6-8-01 | ★ | La longitud de una concatenación | ML-3.16 | ejercicios/capitulo-06/6-8-01-longitud-de-concatenar.scm | 2 | El «ejercicio tipo» del plan: `(longitud (concatenar a b))` = `(+ (longitud a) (longitud b))`, por inducción sobre `a`. De ML-3.16, además, dónde quedan los elementos (una fila `escribir` con `list-ref` sobre testigos). Supone 3.3–3.4. |
| 6-8-02 | ★ | La suma de las potencias de 2 | L3-ej7, TAPL-2.4-induccion, TAPL-3.3-induccion | ejercicios/capitulo-06/6-8-02-potencias-de-2.scm | 2 | $\sum_{i=0}^{n} 2^i = 2^{n+1} - 1$ para la función recursiva que la suma, por inducción sobre n. Solo supone 1.8. Se acreditan además, por afinidad, de los bancos nuevos: TAPL-2.4-induccion, TAPL-3.3-induccion. |
| 6-8-03 | práctica | Contar lo que se construye | CA-7.39, CA-7.43, ML-2.27 | ejercicios/capitulo-06/6-8-03-contar-lo-construido.scm | 1 | Una función que arma una lista de n sietes tiene largo n (CA-7.39), y una que arma 2n diecisietes (CA-7.43), con datos propios. ML-2.27: tabla `clasificar` de por qué una cantidad finita de `cdr` llega a la lista vacía en una lista finita. Supone 1.8 y 3.6. |
| 6-8-04 | práctica | Dos funciones que repiten un paso | CA-2.18, CA-2.19 | ejercicios/capitulo-06/6-8-04-repetir-un-paso.scm | 1 | Una función que suma 2 en cada paso calcula 2n (CA-2.18) y una que eleva al cuadrado en cada paso calcula 2 elevado a 2ⁿ (CA-2.19, dificultad 2 dentro del ítem). Solo supone 1.8. |
| 6-8-05 | práctica | Conjuntos: el vacío y agregar | ML-4.30, ML-4.31, ML-4.32, ML-4.21 | ejercicios/capitulo-06/6-8-05-vacio-y-agregar.scm | 1 | Sobre los conjuntos como listas sin repetidos de 3.8: agregar nunca da el vacío (ML-4.30), nada pertenece al vacío (ML-4.31), la pertenencia a un conjunto con un elemento agregado (ML-4.32, por inducción) y la conversión de lista a conjunto conserva la pertenencia (ML-4.21). Supone 3.8. |
| 6-8-06 | práctica | Componer es asociativo | ML-6.45, ML-6.62, ML-6.63 | ejercicios/capitulo-06/6-8-06-componer-asociativo.scm | 1 | Razonamiento ecuacional, sin inducción: `componer` es asociativa (ML-6.45); componer una construcción con g distribuye g en cada componente (ML-6.62); izquierda y derecha recuperan las componentes de una construcción (ML-6.63). La «construcción» de MacLennan es la de 5.5. La fila `predecir` final compara funciones en muchos argumentos. Supone 5.5. |
| 6-8-07 | práctica | Leyes de la concatenación de lenguajes | ML-7.10, ML-7.11 | ejercicios/capitulo-06/6-8-07-concatenar-lenguajes.scm | 2 | Lenguajes finitos como listas de cadenas: la concatenación distribuye sobre la unión (ML-7.10) y el lenguaje de la cadena vacía es neutro (ML-7.11). Supone 3.8 y 5.1. |
| 6-8-08 | práctica | iguales? cumple su especificación | ML-3.75, ML-3.76, ML-3.77, ML-3.78, ML-3.79, ML-3.80, ML-3.81 | ejercicios/capitulo-06/6-8-08-iguales-cumple.scm | 2 | Las siete partes de MacLennan en un solo ítem, con una tabla por parte: caso base y paso de «listas iguales dan verdadero» (ML-3.75–3.77), caso base y paso de la recíproca (ML-3.78–3.80), y las dos direcciones juntas (ML-3.81). Supone 3.6. |
| 6-8-09 | práctica | Concatenar: neutro y asociativa | ML-3.15, ML-3.14 | ejercicios/capitulo-06/6-8-09-concatenar-asociativa.scm | 2 | La lista vacía es neutra por los dos lados y `concatenar` es asociativa (ML-3.15). ML-3.14: concatenar s y t es anteponer uno por uno los elementos de s a t. Supone 3.3. |
| 6-8-10 | práctica | Pertenecer | ML-3.18, ML-3.19, TFP-ej-induccion-estructural | ejercicios/capitulo-06/6-8-10-pertenecer.scm | 2 | `pertenece?` es verdadero si y solo si el elemento está en alguna posición (ML-3.18); pertenecer a una concatenación es pertenecer a una u otra parte (ML-3.19). Supone 3.2–3.3. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-induccion-estructural. |
| 6-8-11 | práctica | Reemplazar en una posición | ML-3.26, ML-3.27, ML-3.30 | ejercicios/capitulo-06/6-8-11-reemplazar-en-posicion.scm | 2 | Sobre el reemplazo en una posición de 3.5 (`indsubst` de MacLennan): cambia la posición indicada y deja las demás (ML-3.26); longitud, sobrescritura, conmutación en posiciones distintas y concatenación (ML-3.27); ML-3.30 pide enunciar propiedades útiles: una tabla `escribir` con el lado derecho de tres de ellas. Supone 3.5. |
| 6-8-12 | práctica | Sumas y productos de listas | ML-3.35 | ejercicios/capitulo-06/6-8-12-sumas-y-productos.scm | 2 | `suma` con el resto, con `cons`, con la concatenación y con el reemplazo; y las análogas de `producto`. Supone 3.4. |
| 6-8-13 | práctica | Un map concreto | ML-3.44, ML-3.45, ML-3.46, ML-3.47 | ejercicios/capitulo-06/6-8-13-un-map-concreto.scm | 2 | `cuadrados` (3.5) en lugar del `map-sin` del libro, con exactos: cumple sus ecuaciones (ML-3.44), da el cuadrado elemento por elemento (ML-3.45), distribuye sobre la concatenación (ML-3.46) y cinco identidades con primero, resto, longitud, posición y reemplazo (ML-3.47). Supone 3.5. |
| 6-8-14 | práctica | Intervalos | ML-3.57 | ejercicios/capitulo-06/6-8-14-intervalos.scm | 2 | `rango` de 3.6: longitud, primero, resto y concatenación de tramos contiguos. Supone 3.6. |
| 6-8-15 | práctica | Fórmulas de sumas | ML-3.60, CA-2.16 | ejercicios/capitulo-06/6-8-15-formulas-de-sumas.scm | 2 | La suma de 1 a n, la de sus cuadrados y el producto (factoriales) (ML-3.60); la suma de las potencias de x de 0 a n es $(x^{n+1}-1)/(x-1)$ (CA-2.16, que generaliza el ★ 6-8-02). Racionales exactos en los testigos. Solo supone 1.8. |
| 6-8-16 | práctica | Sumas de fracciones | CA-2.20, CA-2.22 | ejercicios/capitulo-06/6-8-16-sumas-de-fracciones.scm | 2 | $\sum 1/(i(i+1)) = n/(n+1)$ (CA-2.20) y $\sum 1/(4i^2-1) = n/(2n+1)$, primero calculada a mano para n = 1, 2, 3 con filas `predecir` (CA-2.22). Exactos. Véase 1-8-10. |
| 6-8-17 | práctica | Una prueba que se traba | CA-2.3 | ejercicios/capitulo-06/6-8-17-prueba-que-se-traba.scm | 2 | Un cuadrado que recurre sobre n − 2: la tabla `clasificar` marca con «no vale» el paso donde la prueba se traba; una fila `predecir` muestra el error (con un impar, `no-termina`). F7 como parte B: la entrada que lo hace fallar. Véase 1-8-15. |
| 6-8-18 | práctica | Apilar n veces | CA-2.21 | ejercicios/capitulo-06/6-8-18-apilar.scm | 2 | Sin imágenes: una «imagen» de texto es una lista de filas (como en 5.5) y apilarla sobre sí misma duplica su altura; hacerlo n veces la hace 2ⁿ veces más alta. Supone 3.3. |
| 6-8-19 | práctica | Invariantes de procesos iterativos | CA-3.4, CA-3.5, CA-3.19 | ejercicios/capitulo-06/6-8-19-invariantes.scm | 2 | Tres acumuladores de 3.7, con el invariante escrito y probado por inducción: la potencia iterativa (CA-3.4), el procedimiento de CA-3.2 escrito en el enunciado (CA-3.5) y una función que duplica un acumulador n veces y calcula 2ⁿ·a (CA-3.19). Supone 3.7. |
| 6-8-20 | práctica | El largo de las curvas C | CA-4.7 | ejercicios/capitulo-06/6-8-20-curvas-c.scm | 2 | La curva C de nivel n como lista de segmentos (sin dibujar): filas `predecir` con el largo de los niveles 0 a 4, una fila `escribir` con la regla, y la prueba. Supone 4.x (recursión en árbol). |
| 6-8-21 | práctica | Nodos y hojas según la altura | CA-ej-nodos-por-altura, CA-8.10, CA-8.11 | ejercicios/capitulo-06/6-8-21-nodos-por-altura.scm | 2 | La recurrencia nodos(h) = hojas(h) + nodos(h − 1) del ejemplo de CA, resuelta (2^(h+1) − 1) y probada por inducción (CA-8.10); generalizada a árboles m-arios (CA-8.11, una fila `escribir` por fórmula). Las alturas mínima y máxima, en la solución. Supone 4.2–4.4. |
| 6-8-22 | práctica | Invertir | ML-3.84 | ejercicios/capitulo-06/6-8-22-invertir.scm | 2 | Longitud, agregar al final, involución, primero y resto, posiciones y concatenación de `invertir`. Supone 3.3. |
| 6-8-23 | práctica | Concatenar con acumulador | ML-3.101, ML-3.102, ML-3.103 | ejercicios/capitulo-06/6-8-23-concatenar-con-acumulador.scm | 2 | La concatenación iterativa: una ley con `cons` (ML-3.101) y la longitud (ML-3.102), probadas directamente; después la otra estrategia, probar que da lo mismo que la recursiva y heredar sus propiedades (ML-3.103, dificultad 3 dentro del ítem). Supone 3.7. |
| 6-8-24 | práctica | Tuplas iguales | ML-5.6 | ejercicios/capitulo-06/6-8-24-tuplas-iguales.scm | 2 | Dos tuplas (listas del mismo largo) son iguales si y solo si lo son componente a componente. Supone 3.6. |
| 6-8-25 | práctica | Agregar, quitar y diferencia | ML-4.2, ML-4.10, ML-4.11, ML-4.12, ML-4.13 | ejercicios/capitulo-06/6-8-25-agregar-quitar-diferencia.scm | 2 | Leyes de los conjuntos de 3.8 por razonamiento ecuacional: el vacío nunca es igual a agregar (ML-4.2), ocho propiedades de la diferencia (ML-4.10), agregar y unir conmutan (ML-4.11), la intersección con un conjunto agrandado (ML-4.12), agregar después de quitar (ML-4.13). Los conjuntos se comparan como conjuntos (sin orden) en las filas. Supone 3.8. |
| 6-8-26 | práctica | El prototipo de conjuntos cumple su contrato | ML-4-ej5, ML-4.33, ML-4.34, ML-4.35, ML-4.36 | ejercicios/capitulo-06/6-8-26-prototipo-de-conjuntos.scm | 2 | ML-4-ej5 (la prueba para la unión, por inducción sobre la longitud) es el modelo, que el enunciado muestra; se prueban el cardinal (ML-4.33), el caso que falta de la intersección (ML-4.34), la diferencia (ML-4.35) y el subconjunto (ML-4.36). Supone 3.8. |
| 6-8-27 | práctica | Leyes de las tablas | ML-4.70, ML-4.72, ML-4.73, ML-4.78 | ejercicios/capitulo-06/6-8-27-leyes-de-las-tablas.scm | 2 | Sobre las funciones finitas de 3.9: cuatro leyes de sobrescribir, aplicar y restringir (ML-4.70); extender conmuta con claves distintas y sobrescribir dos veces deja la última (ML-4.72); las leyes sobre tablas literales (ML-4.73, ML-4.78). Supone 3.9. |
| 6-8-28 | práctica | Rango e inversa de una tabla | ML-4.75, ML-4.86 | ejercicios/capitulo-06/6-8-28-rango-e-inversa.scm | 2 | El rango de una tabla literal es el conjunto de sus valores (ML-4.75); invertir dos veces da la original y la inversa de una composición (ML-4.86, con tablas inyectivas). Supone 3.9. |
| 6-8-29 | práctica | Leyes de map | ML-6.12, ML-6.13, ML-6.56 | ejercicios/capitulo-06/6-8-29-leyes-de-map.scm | 2 | `map` sobre la vacía, la longitud y la concatenación (ML-6.12); dónde está definido cada lado de cuatro identidades (ML-6.13, tabla `clasificar`); mapear dos veces es mapear la composición, y para qué sirve al optimizar (ML-6.56). Supone 5.1 y 5.5. |
| 6-8-30 | práctica | Un lema de filtrar | ML-6.39 | ejercicios/capitulo-06/6-8-30-lema-de-filtrar.scm | 2 | `filtrar` distribuye sobre la concatenación. Supone 5.4. |
| 6-8-31 | práctica | Construcción y producto directo | ML-6.64, ML-6.72, ML-6.73, ML-6.74 | ejercicios/capitulo-06/6-8-31-construccion-y-producto.scm | 2 | Para un tipo producto (4.1), identidades entre constructores, selectores y construcción (ML-6.64); cómo se componen dos productos directos (ML-6.72) y un producto directo con una construcción (ML-6.73); izquierda y derecha con el producto directo y dónde un lado está definido y el otro no (ML-6.74). Supone 4.1 y 5.5. |
| 6-8-32 | práctica | Reducir y acumular, bien definidas | ML-6.83, ML-6.93 | ejercicios/capitulo-06/6-8-32-reducir-y-acumular.scm | 2 | La definición de `plegar-izquierda` es correcta (ML-6.83) y su prototipo cumple el contrato de la acumulación por la izquierda (ML-6.93). Supone 5.6. |
| 6-8-33 | práctica | La función constante | ML-6.103, ML-6.105 | ejercicios/capitulo-06/6-8-33-funcion-constante.scm | 2 | Identidades de la función constante con composición y construcción (ML-6.103); componer con la construcción de una constante y la identidad es fijar el primer argumento, una sección (ML-6.105). Supone 5.3 y 5.7. |
| 6-8-34 | práctica | Listas infinitas, por inducción en la posición | ML-7.24, ML-7.50, ML-7.51, ML-7.52, TFP-ej-fib-acumulador | ejercicios/capitulo-06/6-8-34-listas-infinitas.scm | 2 | Igualdad de flujos como igualdad elemento a elemento, por inducción sobre la posición: las secuencias de 6-3-secuencias cumplen su contrato (ML-7.24); los naturales cumplen su ecuación recursiva (ML-7.50); la lista constante k es k antepuesto a sí misma (ML-7.51); el flujo de Fibonacci de 6-3-02 es correcto (ML-7.52). Supone 6.3. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-fib-acumulador. |
| 6-8-35 | práctica | La suma de Peano | ML-8.32, ML-8.33, BB-ej-2.4 | ejercicios/capitulo-06/6-8-35-suma-de-peano.scm | 2 | La suma recursiva de los naturales de 6-6-04 es conmutativa (ML-8.32) y asociativa (ML-8.33). Para que los testigos se evalúen, el `;;; contexto` escribe la misma suma sobre los naturales de Scheme, con `zero?`, el sucesor y el predecesor. Se acreditan además, por afinidad, de los bancos nuevos: BB-ej-2.4. |
| 6-8-36 | práctica | Resta, menor que, cociente y resto | ML-8.35, ML-8.41, ML-8.42, ML-8.44 | ejercicios/capitulo-06/6-8-36-resta-menor-cociente.scm | 2 | Sobre las definiciones de 6-6-10 y 6-6-11: dos propiedades de la resta (ML-8.35), tres de «menor que» (ML-8.41) y su transitividad (ML-8.42), y dividendo = divisor × cociente + resto (ML-8.44). |
| 6-8-37 | práctica | Unión e intersección: un retículo | ML-4.9 | ejercicios/capitulo-06/6-8-37-reticulo.scm | 3 | Idempotencia, conmutatividad, asociatividad, absorción y distributividad de unión e intersección (3.8), comparando como conjuntos. Supone 3.8. |
| 6-8-38 | práctica | Cardinal y subconjunto | ML-4.16, ML-4.19 | ejercicios/capitulo-06/6-8-38-cardinal-y-subconjunto.scm | 3 | La caracterización de subconjunto, por inducción en el cardinal (ML-4.16); el cardinal de la unión más el de la intersección es la suma de los cardinales (ML-4.19). Supone 3.8. |
| 6-8-39 | práctica | El mínimo | ML-4.56 | ejercicios/capitulo-06/6-8-39-el-minimo.scm | 3 | La implementación del mínimo de un conjunto de 3.8 cumple su especificación (es un elemento y no hay otro menor). Supone 3.8. |
| 6-8-40 | práctica | assoc sobre una cremallera | ML-3.22 | ejercicios/capitulo-06/6-8-40-assoc-sobre-cremallera.scm | 3 | Si las claves son distintas, `assoc` de la i-ésima clave sobre la cremallera de dos listas da el par con el i-ésimo valor: primero una fila `escribir` con lo que da, después la prueba. Supone 3.9. |
| 6-8-41 | práctica | Las dos invertir dan lo mismo | ML-3.104, ML-3.87 | ejercicios/capitulo-06/6-8-41-dos-invertir.scm | 3 | La versión con acumulador de 3.7 y la ingenua de 3.3 dan siempre lo mismo, generalizando primero el enunciado con el acumulador (ML-3.104); las propiedades de 6-8-22 para la versión con acumulador, y la comparación de dificultad (ML-3.87, en la solución). Supone 3.7. |
| 6-8-42 | práctica | Un tipo suma de productos | ML-6.65 | ejercicios/capitulo-06/6-8-42-suma-de-productos.scm | 3 | Las identidades de 6-8-31 para un tipo suma de productos (variantes etiquetadas de 4.1). Supone 4.1 y 5.5. |
| 6-8-43 | práctica | Reducir por mitades | ML-6.86 | ejercicios/capitulo-06/6-8-43-reducir-por-mitades.scm | 3 | Si la operación es asociativa, reducir una lista partiéndola por la mitad da lo mismo que reducirla de izquierda a derecha y distribuye sobre la concatenación. La fila `predecir` final usa una operación no asociativa para mostrar que la hipótesis hace falta. Supone 5.6. |
| 6-8-44 | práctica | Un camino en el árbol infinito | ML-7.54 | ejercicios/capitulo-06/6-8-44-camino-en-el-arbol.scm | 3 | En el árbol de 6-3-39, un camino de izquierdas y derechas lleva a la cadena binaria del camino, invertida. Supone 6.3. |
| 6-8-45 | práctica | El producto de Peano | ML-8.37 | ejercicios/capitulo-06/6-8-45-producto-de-peano.scm | 3 | El producto de 6-6-10: neutro, conmutatividad, asociatividad y distributividad, usando 6-8-35. |
| 6-8-46 | práctica | Contar multiplicaciones: a veces conviene probar más | CA-4.2 | ejercicios/capitulo-06/6-8-46-probar-mas.scm | 3 | La potencia modular en árbol hace al menos e y a lo sumo 2e − 1 multiplicaciones; la cota 2e, más débil, no se puede probar: la tabla `clasificar` marca «no vale» en el paso que falla. El conteo es un valor devuelto, como en 3.7. Supone 3.7. |
| 6-8-47 | práctica | Por qué los naturales son inductivos | CS017-F17-HW1-4, CS017-F07-Lab10 | ejercicios/capitulo-06/6-8-47-naturales-inductivos.scm | 3 | Naturales construidos con cero y un sucesor (como listas: `'()` y `cons`), y por qué esa construcción justifica la inducción: tabla `clasificar` de frases y una `DG` corta. CS017-F07-Lab10 es solo un título en el banco: se acredita aquí. |
| 6-8-48 | práctica | Una medida que decrece | TLS-align | ejercicios/capitulo-06/6-8-48-medida-que-decrece.scm | 3 | Una función que reacomoda pares anidados hasta que el primer componente es un átomo: su argumento no se achica. Filas `predecir` con dos medidas: contar átomos no decrece; dar más peso al primer componente sí. La tabla `clasificar` marca qué medida prueba que termina. Datos propios. Supone 4.5. |
| 6-8-49 | práctica | Aplanar después de mapear es asociativo | C311-a12-B1 | ejercicios/capitulo-06/6-8-49-aplanar-mapeo.scm | 3 | Desafío ecuacional: `aplanar-mapeo` (aplicar a cada elemento una función que devuelve una lista y concatenar) cumple la ley de asociatividad. Es la mónada de listas de la fuente, sin nombrarla. Usa 6-8-09 y 6-8-29. Supone 5.1 y 5.6. |
| 6-8-50 | práctica | Variables libres, por inducción | TAPL-5.3.3 | ejercicios/capitulo-06/6-8-50-variables-libres-induccion.scm | 2 | De un banco nuevo (demostración). TAPL-5.3.3: Probar con cuidado que la cantidad de variables libres de un término no supera su tamaño. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |
| 6-8-51 | práctica | Nodos negros por rango | CA-13.14 | ejercicios/capitulo-06/6-8-51-nodos-negros-rango.scm | 3 | De un banco nuevo (demostración). CA-13.14: Mostrar que asignar a cada nodo la cantidad de nodos negros hasta una hoja da un árbol que cumple la definición por rangos. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |
| 6-8-52 | práctica | Inducción sobre una gramática | PLLC-2.1, PLLC-2.2 | ejercicios/capitulo-06/6-8-52-induccion-sobre-gramatica.scm | 2 | De un banco nuevo (demostración). PLLC-2.1: Probar por inducción estructural que todo elemento de una gramática chica contiene cierto símbolo. PLLC-2.2: Probar por inducción estructural una propiedad de posición (cada símbolo de cierta clase va precedido de un paréntesis) en otra gramática. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## Fuera del capítulo 6

| fuente | motivo | destino |
|---|---|---|
| C311-a2-9, C311-a2-10, C311-a2-11, C311-a2-12, C311-a2-16 | ¿Aparece libre?, ¿aparece ligada?, el conjunto de las libres y el de las ligadas de un término, y las dos preguntas a la vez: son las funciones de libres y ligadas, una etapa del reductor. En 6.4 se hacen a mano (6-4-02) | capítulo 9 (variables libres y ligadas) |
| HtDP2e-mp-33.1, HtDP2e-ej-515, HtDP2e-ej-516 | Las variables no declaradas con un acumulador de las declaradas, marcar cada aparición como libre o ligada, y lo mismo sobre otra representación: la misma etapa del reductor. HtDP2e-ej-514 (dar un término de prueba) queda en 6-4-09 | capítulo 9 (variables libres y ligadas; la otra representación, con 6-4-07) |
| ML-10.17, P5-CE9 | La sustitución sin captura programada sobre términos, y el símbolo fresco que la evita: son la sustitución del reductor. En 6.4 la sustitución se hace a mano (6-4-03) | capítulo 9 (sustitución sin captura); P5-CE9 vuelve en la Parte III con las macros |
| ML-11-ej1, ML-11.2 | El reductor mecánico (buscar el redex, sustituir, repetir) y su versión en Scheme: es el proyecto | capítulo 9 (un paso β y forma normal) |
| 61A-L6.1c, 61A-L6.1d, 61A-H6.5, 61A-H6.6, 61A-MT2-2.P5 | Ejercicios sobre el evaluador por sustitución `scheme-1` de CS61A: un `map` que sirva para sus `lambda`, agregarle `and` y `let`, y encontrar la línea mal tipeada a partir de pruebas que fallan (F7). Piden el evaluador entero, que es el reductor con primitivas. 61A-L6.1a (la traza) queda en 6-5-regla-beta y 61A-L6.1b en 6-7-06 | capítulo 9 (etapa optativa final: un evaluador por sustitución con primitivas, con código propio) |
| TSPL-12.7-ej1 | Intérprete metacircular de las formas núcleo con entorno como lista de asociación; la versión pura saca `set!` y deja cuerpos de una expresión. Es la etapa optativa del evaluador (`lambda` y clausuras), según la sección 4.9 del banco de *The Little Schemer* | capítulo 10 (etapa optativa final); el intérprete completo, Parte III |
| HtDP2e-ej-403, HtDP2e-ej-405, HtDP2e-ej-406, HtDP2e-ej-408, HtDP2e-ej-409, HtDP2e-ej-410, HtDP2e-ej-411 | Bases de datos con esquema: registros, proyectar columnas, sacar un cálculo de la recursión, seleccionar, reordenar, unión y reunión. Su ubicación «I-6.9» es la del proyecto, que ahora es el capítulo 8 | capítulo 8 (base de datos), con registros como listas |
| CS017-F07-Proy-Bignum, CS017-F17-Proy-Bignum | Enteros de tamaño arbitrario como listas de dígitos: suma, producto y costo. No es un tema del capítulo 6, y el banco ya propone la práctica larga del capítulo 3 | capítulo 3 (práctica larga de 3.4–3.7) |
| C311-a1-22 | Un quine: comprobar que el valor de un programa es su propio texto pide `eval`, que la Parte I excluye | Parte III (con el evaluador de SICP, capítulo 4) |

## Correcciones a los bancos

Aplicadas el 2 de diciembre de 2026: las ubicaciones de los bancos coinciden hoy con este catálogo
(registro en `.progreso/respaldo/cambios-ubicacion-bancos.txt`). `make catalogo` lee la ubicación desde el principio de
la celda (`I 6`, `I-6`), así que las filas «I-6.9» cuentan como capítulo 6 hasta que se corrijan.

- **`htdp-indiana.md`.**
  - `HtDP2e-ej-403`, `-405`, `-406`, `-408`, `-409`, `-410`, `-411`: «I-6.9» → «I-8» (proyecto
    de la base de datos).
  - `CS017-F07-Proy-Bignum`, `CS017-F17-Proy-Bignum`: «I-6.9» → «I-3.x» (lo decide el borrador
    del capítulo 3).
  - `C311-a2-9` a `-12`, `C311-a2-16`, `HtDP2e-mp-33.1`, `HtDP2e-ej-515`, `HtDP2e-ej-516`:
    «I-6.4» → «I-9».
  - `C311-a1-22`: «I-6.7 — opcional» → «III».
- **`maclennan.md`.**
  - `ML-11-ej1` y `ML-11.2`: «I 6.9» → «I 9»; `ML-10.17`: «I 6.4» → «I 9».
  - «Qué tomar», capítulo 6: la sustitución sin captura (`ML-10.15`, `ML-10.17`, ★★★) pasa a
    `ML-10.15` en 6.4 y `ML-10.17` en el capítulo 9; «Para 6.9» → «Para el capítulo 9».
  - «Cifras», filas por sección: «I 6.4» 17 → 16, «I 6.9» 2 → 0, y una fila «I 9» con 3.
  - `ML-7.78` y `ML-7.79`: su efecto dice «puro (órdenes como lista)», pero dependen del ejecutor
    de `ML-7-ej12`, que está en la Parte II. Conviene anotar que el ejercicio del curso trae un
    ejecutor puro en el enunciado (6-3-26).
- **`mit-6001.md`.** `P5-CE9`: «I 6.4 (y III macros)» → «I 9 (y III macros)».
- **`berkeley-cs61a-cs3.md`.** `61A-L6.1c`, `61A-L6.1d`, `61A-H6.5`, `61A-H6.6`,
  `61A-MT2-2.P5`: «I 6.5» → «I 9».
- **`tspl4.md`.** `TSPL-12.7-ej1`: «I 6.9 (versión pura)» → «I 10 (versión pura)».
  `TSPL-12.7.5`: «I 6.1» → «I 6.2» (movido: procedimientos sin argumentos, junto a las promesas).
- **`cursos-en-castellano.md`.** Ubicaciones dobles resueltas: `UNAM-P5-L` «I-6.1 / I-6.2» →
  «I-6.2»; `FRBA-M4c` «I-6.2 / 6.3» → «I-6.2»; `FRC-U4-b` «I-6.4 / 6.5» → «I-6.5».
- **`little-schemer.md`.** La sección 4.2 todavía describe los ejercicios de «predecir el valor» con
  `respuesta-N`: pasar a las filas `;;; predecir` (decisión del 1/12/2026). En «Qué tomar», capítulo
  6, `TLS-eternity` figura para 6.1, pero su ubicación es 1.8 (`1-8-sin-caso-base`): basta decir
  que 6-1-bot y 6-7-largo-sin-nombre lo retoman.
- **Duplicados anotados de más.** `TLS-C` figura como duplicado de `61A-L11.4a` y `C311-a1-21`: son
  ejercicios relacionados (la totalidad de Collatz frente a su flujo), no el mismo; el catálogo los
  separa (6-1-08 y 6-3-09).

## Cambios propuestos al plan

Para `plan/parte-1.md`, «Semana 6 — Capítulo 6»; aplicados el 2 de diciembre de 2026 (las decisiones
abiertas figuran como valores por omisión en «Decisiones pendientes de confirmar»).

1. **Tabla de secciones.**
   - 6.3: agregar «una secuencia infinita como función de los naturales (sin compartir lo
     calculado)».
   - 6.4: la función que el curso da en 6.4 escribe términos en la notación de la cátedra; leer esa
     notación es la primera etapa del capítulo 9. La decisión «Notación lambda» dice que «una
     función las traduce de ida y de vuelta»: precisar que la vuelta (el lector) es del capítulo 9
     y que Verificar usa la copia oculta.
   - 6.5: el grafo de reducción es un ejercicio propio (6-5-06), porque ninguna fuente lo trae.
   - 6.6: agregar los naturales de MacLennan (cero, sucesor, predecesor), además de los de Church.
   - 6.7: «El combinador Y (★★★)» → «Y en el cálculo (orden normal) y Z en Scheme (expansión η);
     el ★ es una suma que se recibe a sí misma, de dificultad 2».
   - 6.8: agregar que las propiedades son de funciones de los capítulos 3 a 5 (listas, conjuntos,
     tablas, orden superior) y de flujos.
2. **Lectura independiente de 6.4–6.7.** Agregar al párrafo que ya existe: su texto y sus ★ se
   resuelven a mano o con tablas de filas; la práctica que escribe funciones sobre términos dice qué
   supone (4.5, 5.x).
3. **Decisión «Semana 6».** «A lo sumo una docena son ★» → «dos son ★ (30 minutos); las otras 47
   demostraciones van a la práctica», con la cuenta de este borrador: 15 ★ en la semana, 3 h 20.
4. **Recuadros Haskell / ML, por sección:** 6.1 la evaluación estricta de ML (y el `si` como
   función en Haskell); 6.2 la evaluación perezosa por omisión de Haskell; 6.3 `take 10 [1..]`,
   `iterate`, `zipWith` y listas por comprensión; 6.4 `\x -> e`, currificación, `let` y `where`;
   6.6 el tipo de un numeral de Church y `data`; 6.7 por qué `\x -> x x` no tipa, y `let rec`;
   6.8 razonamiento ecuacional sobre ecuaciones con patrones. El plan nombra hoy solo los de 6.1–6.3
   y `let rec`.
5. **Nueva decisión: formato `DG`** para las demostraciones (plan de 6.8 de este borrador).
6. **Proyectos.** Capítulo 9: una etapa optativa final, un evaluador por sustitución con primitivas
   (las filas de `scheme-1` de «Fuera»). Capítulo 10: la etapa optativa con `lambda` y clausuras
   toma `TSPL-12.7-ej1` en versión pura.

## Decisiones para el autor

1. **Cómo se verifica una demostración.** Se propone el formato `DG` (contexto, `clasificar` de
   las justificaciones con «no vale», `escribir` de los huecos sobre testigos, y una fila `predecir`
   que prueba la propiedad en muchas entradas). No pide herramientas nuevas.
2. **Una promesa como respuesta.** `.progreso/predecir-inmediato.md` dejó la decisión para este
   capítulo. Se propone una quinta palabra, `promesa`, como `procedimiento`; las filas no piden
   nunca el valor de un flujo entero, sino `(primeros n f)`. Sin esa palabra, 61A-L11.1 (en 6-2-02)
   pierde su primera fila.
3. **Términos como respuesta.** Las filas `escribir` comparan el texto escrito, así que un término
   α-equivalente al esperado se marca ✗; hoy el enunciado fija los nombres nuevos. Dos mejoras para
   decidir: una marca por tabla (`; comparar: alfa`) que compare salvo renombre con la copia del
   reductor, y cómo se escribe `λ` en la casilla (un botón «λ», o `\` que se convierte en `λ`).
4. **Solo dos ★ en 6.8**, contra «a lo sumo una docena» del plan: la semana no tiene más tiempo.
5. **`scheme-1` al capítulo 9 o al 10.** Se propone el 9, porque evalúa por sustitución; el 10
   evalúa con entornos.
6. **Bignum** al capítulo 3 y el **quine** a la Parte III: confirmar.
7. **Fibonacci sin memoria.** 6-2-una-sola-vez muestra la diferencia de costo en el texto y no
   con una fila `no-termina`, porque el cálculo termina (después de los 5 s): ¿se acepta, o se agrega
   una palabra para «tarda demasiado»?
8. **Nombres de los flujos.** Se proponen `cabeza`, `cola`, `primeros`, `elemento`, `mapa-flujo`,
   `filtrar-flujo`, `sumar-flujos`, `iterado`: confirmar antes de escribir 6.3, porque los proyectos
   7 y 8 los usan.
