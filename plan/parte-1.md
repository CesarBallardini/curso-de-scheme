# Parte I — Programación funcional pura (plan detallado)

## Próximo paso

> **PRÓXIMO PASO (27/12/2026): el cierre del capítulo 9**, en la rama
> `docs/cierre-capitulo-09`, con `.progreso/pedido-cierre.md`; notas en
> `.progreso/cierre-capitulo-09.md`. La 9.8 está escrita y verificada en `feat/seccion-9-8`
> (`make check` y `make bdd` pasan); falta su commit y su pull request. El cierre regenera
> las claves del asistente (342 secciones desactualizadas). Después: el capítulo 10.
> Pendiente del autor, sin bloquear: leer «Para el autor» en cada
> `.progreso/aplicar-revision-capitulo-NN.md` y «Revisión de los capítulos 1 a 9» en
> «Decisiones pendientes de confirmar».

**En detalle, en este orden:**

1. **Hecho, en `main` (`78a7732`): la revisión de los capítulos 1 a 9 contra la
   bibliografía** (pedido del autor, 24/12/2026), aplicada el 25/12/2026. Hallazgos: `.progreso/revision-capitulo-01.md` a
   `-09.md` (484, 18 de severidad alta). Un agente por capítulo los verificó contra el
   archivo y la fuente y los aplicó (pedido común `.progreso/brief-aplicar-revision.md`;
   notas `.progreso/aplicar-revision-capitulo-NN.md`, el 4 en `-04-a` y `-04-b`): ninguno
   rechazado, unos 15 dejados al autor, y unas 110 correcciones más al leer las soluciones
   que la revisión no había leído. El 27/12/2026 se leyeron enteras las que faltaban (3.1 a
   3.6, 3.8 a 3.10, las diecinueve de 4.5, 6.3, 6.4 y 6.6: 395 soluciones, 114 correcciones,
   ningún error de código ni de valores; pedido común
   `.progreso/brief-lectura-soluciones.md`, notas `.progreso/lectura-soluciones-<tramo>.md`). Los documentos se pusieron al día con el código
   (`.progreso/docs-al-dia.md`). Lo que no se aplicó está en «Decisiones pendientes de
   confirmar».
2. **El cierre del capítulo 9** (la 9.8, «Un evaluador por sustitución con primitivas»,
   optativa, está escrita: 1 ejemplo, 5 ejercicios de práctica, 4 alternativas; notas
   `.progreso/seccion-9-8.md`), y después el capítulo 10. **Para el cierre del 9:** decir
   en «Firmas» que en 9.8 un `termino` también puede ser una constante, una operación o un
   condicional; en «Firmas», los tipos `ficha`, `fallo`, `lectura`
   y `contexto`, el tipo `grafo` ampliado (en 4.7 sus nodos son símbolos comparados con
   `eq?`; en 9.6 son términos comparados salvo α) y `termino-sin-nombres` (un trozo puede
   tener índices libres; el desplazamiento puede ser negativo); y en `docs/notacion.md`, el
   grafo de (λx.x ((λy.y) z)) dibujado con 4 nodos, dos de ellos α-equivalentes, que con la
   convención de 9.6 son 3.
3. **Para la próxima pasada de pruebas, tipos y documentos:** las firmas de los capítulos
   cerrados que escriben uniones en prefijo (4-5-33 `(o s-expresion #f)`, 5-7-08 y 5-7-16
   `(o a simbolo)`, 5-8-08 y 5-8-09 `(par a b)` y `(o numero simbolo)`), como se corrigió en
   el capítulo 8 al cerrarlo.

**Estado al 27/12/2026.** Capítulos 1 a 6 cerrados y en `main` (el cierre del 6 en `f2131b7`),
con la herramienta de términos, los botones de las columnas en la barra de navegación y
`make pr-check` (`bf1f607`); el plan y el catálogo de los capítulos 7 a 10 en `main` (`602c091`).
La 7.1 en `main` (`6fd01e9`); la prueba de concepto del Prolog de la
Parte IV en `main` (`22e6286`); el arreglo de `hoot/Dockerfile` en `main` (`6ba5d7e`). La 7.2 en
`main` (`3bc3025`), la 7.3 (`d4a8921`), la 7.4 (`964f604`) y la 7.5 (`24b4c74`); la 7.6
(`f724bc7`); el cierre del capítulo 7 (`a7e647a`). La 8.1 (`1cbed74`); la 8.2 (`eb092d7`); pruebas, tipos y
documentos (`a3e6c2a`); `tests/` refleja a `src/` (`8df5a76`). La 8.3 (`0ed452b`); la 8.4
(`b143dd9`); pruebas, tipos y documentos, segunda pasada (`ce57c66`); la 8.5 (`0fd3e50`); tercera pasada (`ce4e708`).
La 8.6 (`4354b42`). La 8.7 (`7960cb1`). La 8.8 (`8fbb945`). El cierre del capítulo 8 (`6057d66`). La 9.1 (`38113cf`). La 9.2 (`3d49b7d`; `432252b` es un duplicado vacío). La 9.3 (`343919f`). La 9.4 (`3167135`). La 9.5 (`5afbd8b`). La 9.6 (`9688124`). La 9.7 (`7eafeda`). La revisión de los capítulos 1 a 9 (`78a7732`).

**Modo autónomo (pedido del autor, 7/12/2026: «do all part I without asking anything»).** El
coordinador escribe el resto de la Parte I sin preguntar sobre el contenido: toma el valor por
omisión que recomienda cada agente y lo anota en «Decisiones pendientes de confirmar», para que el
autor lo vete después. Cada sección va en su rama (`feat/seccion-N-M`, que crea el autor). Cuando
una sección queda verificada y ningún agente escribe, el coordinador entrega los comandos de commit
y lanza la siguiente cuando el autor hace el commit o dice «go»: un commit tomado con un agente
escribiendo se lleva archivos a medio hacer. Orden, una tarea por vez, cada una revisada antes de la
siguiente:

1. 4.4, 4.5, 4.6 y 4.7; cierre del capítulo 4 (como `.progreso/cierre-capitulo-03.md`). Hecho.
2. Capítulo 5: 5.1 a 5.9 y cierre, con la presentación de los proyectos (`capitulo-05.md`).
   Hecho.
3. Capítulo 6: 6.1 a 6.8, con sus herramientas antes de la 6.2, la 6.4 y la 6.8; cierre
   (`capitulo-06.md`). Hecho.
4. Capítulos 7 a 10, los proyectos: primero su plan y su catálogo (de «Capítulos 7 a 10» y de las
   filas «Fuera» que los catálogos mandan allí), después sus secciones, una etapa por sección.
5. Cierre de la Parte I: portada, README, estado del plan.

Para retomar tras un corte: la primera nota `.progreso/<tarea>.md` de esa lista que no termine en
`Done` dice por dónde seguir; `.progreso/parte-1.md` registra cada lanzamiento.

**Hecho (14/12/2026, `26f37fc`): los botones de las columnas en la barra de navegación** (pedido
del autor), como en
`power-grid-topology-optimization-course`. `BotonColumna.vue` (uno por lado) reemplaza a
`BotonesColumnas.vue`: el izquierdo va en la ranura `nav-bar-content-before` de
`DefaultTheme.Layout`, al principio del contenido de la barra, junto al borde de la barra lateral
(la ranura `nav-bar-title-before` lo pondría dentro del enlace del título); el derecho, en
`nav-bar-content-after`, al final. Ícono SVG propio (una ventana con la franja de su columna,
llena mientras se ve), color de la barra, sin borde; con la columna oculta, `aria-pressed` y
atenuado. Mismos anchos, misma memoria y mismo script de `config.mts`.

**Hecho (15/12/2026, `f489d12`): la 6.5** «Reducción y formas normales», en
`feat/seccion-6-5`, notas `.progreso/seccion-6-5.md` (`Done`): 3 ejemplos, 8 ejercicios (3 ★ y 5
de práctica, todos tablas), 5 diagramas Mermaid y 1 DOT. Escribe un paso como
$M \to_\beta N$ y la igualdad como $M = N$ (la cátedra usa «=» para los dos), e imita el orden
normal en Scheme con `(lambda () …)`, sin `delay`, para que se lea sin la 6.2.

**Hecho (15/12/2026, `98857c0`): la 6.6** «Codificar datos», en `feat/seccion-6-6`,
notas `.progreso/seccion-6-6.md` (`Done`): 3 ejemplos, 17 ejercicios (1 ★ y 16 de práctica, en
cinco tandas), 30 alternativas, sin diagramas; el escenario de 6-6-09 (`beta`) activo y pasando.
Fija las conversiones `como-booleano`, `como-natural`, `como-numeral`, `como-lista` y
`como-cadena`, los términos con nombre en $\mathsf{MAYÚSCULAS}$ (como la cátedra) y los naturales
de MacLennan (`cero?`, `predecesor`, `natural-codificado`).

**Hecho (15/12/2026, `13a69e1`): la 6.7** «Recursión sin nombres», en
`feat/seccion-6-7`, notas `.progreso/seccion-6-7.md` (`Done`): 4 ejemplos más
`6-7-perezoso.rkt`, 9 ejercicios (1 ★ y 8 de práctica), 10 alternativas, 1 Mermaid. Ampliada a
pedido del autor: todos los combinadores con nombre (I, K, KI, S, B, C, W, ω, Ω, Y, Θ, Z) con su
tabla, `6-7-combinadores` y 6-7-09; el orden normal en R5RS demorando argumentos
(`6-7-orden-normal`); el recuadro «Esto no es R5RS: Racket con `#lang lazy`», que muestra
`ejemplos/capitulo-06/6-7-perezoso.rkt` con `<<<`, probado en `make unit-racket`
(`tests/ejemplos/capitulo-06/6-7-perezoso.racket.test.ts`; la imagen de Racket suma el paquete `lazy`). Lectura,
unos 38 min. Para «Temas que se retoman», al cierre: la fábrica autoaplicada y Y → el reductor
del capítulo 9; el orden normal demorado y `#lang lazy` → el intérprete perezoso de la Parte III
(SICP 4.2); los combinadores → la Parte IV.

**Hecho (15/12/2026, `bf1f607`, pedido del autor): `make pr-check`** y
`make pre-commit-branch` (pre-commit sobre los archivos que cambia la rama, con commit o sin él).
El flujo Ejemplos (`ejemplos.yml`) ya no corre en los pull requests, solo en `main` después de
cada merge; `make pr-check` corre sus pasos antes del pull request (`lint`, `typecheck`,
`coverage`, `unit-hoot`, `ejemplos`, `ejercicios`, `unit-racket`, `racket`) y `docs`, en
paralelo después de `pre-commit-branch`: 7 min 25 s en la computadora del autor, contra 18 min en
serie. Texto y Sitio siguen corriendo en cada pull request.

**Hecho (15/12/2026, `070651a`): la 6.8** «Prueba por inducción», en
`feat/seccion-6-8`, notas `.progreso/seccion-6-8.md` (`Done`): 2 ejemplos, 52 ejercicios (2 ★ y
50 de práctica, en cinco tandas), todos demostraciones guiadas (`DG`) armadas con las filas que ya
existen, sin herramienta nueva; 1 Mermaid y 1 DOT. Una `DG` trae un contexto con testigos, una
tabla `clasificar` por parte de la prueba (menú: la definición de cada función, «hipótesis
inductiva», «propiedad ya probada», «aritmética», «no vale»; «no vale» marca un paso falso o uno
que usa lo que se quiere demostrar), huecos `escribir` y una fila `predecir` final que comprueba
la propiedad en muchas entradas. Lectura, unos 35 min. Nombres locales nuevos y valores por
omisión en «Decisiones pendientes de confirmar», Capítulo 6.

**Hecho (15/12/2026, `f2131b7`): el cierre del capítulo 6**, en
`feat/cierre-capitulo-06`, notas `.progreso/cierre-capitulo-06.md` (`Done`): portada con
`## Ejercicios` (15 ★ y las ocho rutas de práctica), `## Resumen` y `## Temas que se retoman`
(con lo que pidió el autor en la 6.7: Y → el reductor del capítulo 9; el orden normal demorado y
`#lang lazy` → el intérprete perezoso de la Parte III; los combinadores → la Parte IV); 13 tipos
nuevos en «Firmas» de `docs/notacion.md`; el catálogo cerrado, `capitulo-06.md` (193 filas, 625
fuentes más 31 de FRSF), que `make catalogo` ya exige; las palabras clave del asistente (0 de 630
secciones sin claves). El capítulo: 30 ejemplos y 163 ejercicios (15 ★, 148 de práctica), 111
alternativas; unas 11 h 50 en la semana (4 h 30 de lectura, 3 h 20 de ★, 4 h de práctica), contra
11 h 20 planeadas. `CBN-1-nombre-valor`, que ninguna fila acreditaba, quedó en `6-1-dos-ordenes`.

**Hecho (15/12/2026, `602c091`): el plan y el catálogo de los capítulos 7 a 10**,
en `docs/plan-capitulos-7-a-10`, notas `.progreso/plan-capitulos-7-a-10.md` y
`.progreso/reconciliar-capitulos-7-a-10.md` (las dos `Done`): `borrador-capitulo-07.md` (hoy `capitulo-07.md`) a
`borrador-capitulo-10.md`, cada uno con su plan de secciones (una etapa del proyecto por sección;
núcleo de 7 a 8 h en lugar de la práctica sugerida de las semanas 5 y 6; etapas optativas sin ★)
y una fila por fuente. Reconciliados: «Capítulos 7 a 10» con «Supone» y «Etapas» de cada
proyecto, «Decisiones» («Proyectos», «Licencia»), los bancos (9 ids del 10 a la Parte III,
`DP-ej-grafo-y-o` al 7, la fila de las máquinas de PLLC a la Parte IV) y
`cursos-anteriores.md`; los valores por omisión, en «Decisiones pendientes de confirmar»,
«Capítulos 7 a 10». **Decisión del autor:** los mapas del capítulo 7 son el de Rumania de AIMA
(Russell y Norvig, cap. 3), con los datos de aima-python (MIT), acreditados
(`AIMA-3-rumania`, banco `aima.md`); los km de tierra son datos del curso.

**Hecho (15/12/2026, `6fd01e9`): la 7.1** «El mapa como dato», la primera etapa del proyecto «Rutas en un mapa», con
`.progreso/pedido-seccion.md` (N.M = 7.1, NN = 07), en `feat/seccion-7-1`, notas
`.progreso/seccion-7-1.md`. Sus filas son las de «7.1 El mapa como dato» en
`borrador-capitulo-07.md` (2 ejemplos, 2 ★, 4 de práctica); donde el plan de secciones y las filas
no coinciden (los nombres del ★ 7-1-01), mandan las filas. Como primera sección del capítulo,
escribe también la portada (`index.md`, con la lista de secciones que el proyecto supone) y su
fila en `docs/parte-1/index.md`. Notas `.progreso/seccion-7-1.md` (`Done`): 2 ejemplos, 2 ★ y 4 de
práctica, 9 alternativas, 2 DOT con `neato` y las posiciones de aima-python. Fija la tierra de cada
carretera (330 de 2483 km; de `arad` a `bucharest`: 418 km con 100 de tierra, 450 con 75, 607 con
50, 733 con 25, ninguna por debajo de 25), las filas y los tramos en orden alfabético, y la
interfaz: `crea-tramo`, `tramo-destino`, `tramo-km`, `tramo-tierra` (la lista `(destino km
tierra)`), `tramos-desde`, `ciudades`, `vecinas`, y el registro de la carretera, `(a b km tierra)`:
`crea-carretera`, `carretera-desde`, `carretera-hasta`, `carretera-km`, `carretera-tierra`,
`con-carretera`, `mapa-de-carreteras`. **Decisión del coordinador:** «carretera» y no «camino»,
porque desde la 7.3, como en la 4.7, un camino es una lista de ciudades. Los tipos `ciudad`,
`tramo`, `mapa` y `carretera` van a «Firmas» de `docs/notacion.md` al cerrar el capítulo.

**Hecho (16/12/2026, `22e6286`): la prueba de concepto del Prolog de la Parte IV**
(pedido del autor), en `spikes/prolog/`, en `feat/spike-prolog`, notas `.progreso/spike-prolog.md`
(`Done`; resultados y preguntas en `spikes/prolog/README.md`): las dos versiones
que describe [README.md](README.md), Parte IV (el intérprete de cláusulas de Horn en Scheme estándar, y la macro
de lectura con sintaxis de Prolog que traduce a la primera), probando primero si el lector de Hoot
acepta `read-hash-extend` y, si no, un lector de Racket. Hoot no lo acepta; la propuesta es que el
runner expanda `#prolog{…}` antes de leer (ver `plan/README.md`, Parte IV). De paso encontró que
`hoot/Dockerfile` ya no construye (Debian sid trae Guile 3.0.12, y Hoot falla con `unexpected
primcall neg`); con `apt` apuntado a la instantánea de la imagen base (`20261123T000000Z`, Guile
3.0.11) reconstruye `docs/public/hoot/` idéntico.

**Hecho (16/12/2026, `6ba5d7e`): el arreglo de `hoot/Dockerfile`**, en
`fix/hoot-snapshot`. `apt` lee la instantánea de Debian de la que salió la imagen base
(`ARG DEBIAN_SNAPSHOT=20261123T000000Z`, Guile 3.0.11), con un `grep` que corta la construcción si
el `sed` no cambió el espejo. `make hoot` (4 min) reconstruyó `docs/public/hoot/` idéntico: los
cuatro archivos con el mismo sha256; en `hoot/hoot.lock.json` solo cambia el del `Dockerfile`, y
`make hoot-check` pasa.

**Hecho (16/12/2026, `3bc3025`): la 7.2** «Recorridos», la segunda etapa del
proyecto, en `feat/seccion-7-2`, notas `.progreso/seccion-7-2.md` (`Done`): 1 ejemplo
(`7-2-recorridos`), 5 ejercicios (1 ★, 7-2-01, y 4 de práctica; 7-2-02 es una tabla de 14 filas),
8 alternativas y 2 diagramas DOT; lectura, unos 16 min. Nombres que fija: `recorrido-valido?`,
`longitud-del-recorrido`, `tierra-del-recorrido`, `sin-ciclos?`, `pares-consecutivos` (un par es
la lista `(desde hasta)`), y en la práctica `horas-del-tramo`, `velocidad-media`,
`tramo-mas-lento`, `pasa-por-todos?` y `reparto-valido?`. La solución principal usa `todos?` y
plegados, como piden las filas; la recursión directa es la alternativa `con-recursion`. Desvío
nuevo, `map-largos-distintos` (`map` con listas de largos distintos: Hoot corta en la más corta,
Racket da error), explicado en la página y sin bloque que lo ejecute. `make check` y `make bdd`
pasan. Los valores por omisión, en «Decisiones pendientes de confirmar», Capítulo 7.

**Hecho (16/12/2026, `d4a8921`): la 7.3** «Todos los caminos», la tercera etapa, en
`feat/seccion-7-3`, notas `.progreso/seccion-7-3.md` (`Done`): 1 ejemplo (`7-3-caminos`), 5
ejercicios (1 ★, 7-3-01, y 4 de práctica; 7-3-02 es una tabla de 12 filas `predecir` y 4
`clasificar`), 10 alternativas y 3 diagramas DOT; lectura, unos 21 min. Desde aquí un camino es un
recorrido sin ciclos. Nombres que fija: `caminos-sin-ciclos` (con los auxiliares de 4-7-01,
`caminos-con-recorrido` y `caminos-desde-lista`), `caminos-con-tope`, `mas-corto`,
`ruta-por-fuerza-bruta` (da `#f` si no hay ruta), y en la práctica `ordenados-por-longitud` y
`comparador-por`. De `arad` a `bucharest` hay solo 10 caminos sin ciclos (la lista, con km y
tierra, en «Decisiones» de las notas, para 7.4 a 7.6), así que el crecimiento se muestra con
submapas y, en prosa, con los caminos de esquina a esquina de una cuadrícula. Sin desvíos de R5RS.
`make check` y `make bdd` pasan. Los valores por omisión, en «Decisiones pendientes de
confirmar», Capítulo 7.

**Hecho (17/12/2026, `964f604`): la 7.4** «Una búsqueda, dos agendas», la cuarta etapa, en
`feat/seccion-7-4`, notas `.progreso/seccion-7-4.md` (la memoria de la computadora cortó el
`make bdd` del agente; el autor corrió las verificaciones finales): 1 ejemplo
(`7-4-dos-busquedas`), 6 ejercicios (1 ★, 7-4-01, y 5 de práctica), 9 alternativas y 7 diagramas
DOT; lectura, unos 30 min. Nombres que fija para 7.5 y 7.6: un camino parcial se guarda al revés
y `extremo` es su `car`; `(extensiones camino mapa visitadas)`;
`(busqueda inicio objetivo? combinacion mapa)`, que da la ruta o `#f`, con `objetivo?` sobre la
ciudad; las combinaciones `en-profundidad` y `en-anchura`; `orden-de-visita`; de la práctica,
`por-estimacion`, `ruta-mejor-primero`, `extensiones-sin-ciclos`, `exploracion-con-limite`,
`ruta-por-profundizacion`, `resoluble?`, `plan-de-solucion` e `insumos-del-plan`. Sin desvíos de
R5RS. Los valores por omisión, en «Decisiones pendientes de confirmar», Capítulo 7.

**Hecho (17/12/2026, `24b4c74`): la 7.5** «La ruta más corta con tope de tierra», la
quinta etapa, en `feat/seccion-7-5`, notas `.progreso/seccion-7-5.md` (`Done`): 1 ejemplo
(`7-5-agenda-ordenada`: la combinación `por-longitud`, con la `busqueda` de la 7.4 sin cambios, da
la ruta de 418 km), 5 ejercicios (1 ★, 7-5-01, y 4 de práctica; 7-5-02 es una tabla de 14 filas
`predecir` y 7 `clasificar`), 5 alternativas y 2 diagramas DOT; lectura, unos 30 min (plan: 25).
Cumple lo que anunció la 7.4: el ★ pide `por-longitud-con-tope`, `busqueda-sin-ciclos` (la
variante de `busqueda` sin lista de visitadas, con `extensiones-sin-ciclos`), `ruta-mas-corta` e
`informe-de-ruta` (`(ruta km tierra)` o `#f`); 32 de sus 80 pruebas la comparan con la fuerza
bruta de la 7.3, con topes de 0 a 1000: en los mapas chicos la calculan, y en `rumania` y
`rumania-tras-la-lluvia` comparan con km literales calculados de antemano. Así quedó después de
que tres evaluaciones de 7-5-01 y 7-5-04 pasaran el límite de 20 s de Hoot en `make pr-check`:
ahora cada evaluación tarda menos de 2,1 s (antes, hasta 12 s). De la práctica: `costo-del-recorrido`
(con el tiempo de 7-2-03), `ruta-sin-tope`. Sin desvíos de R5RS. `make check` y `make bdd`
pasan. Los valores por omisión, en «Decisiones pendientes de confirmar», Capítulo 7.

**Hecho (17/12/2026, `f724bc7`): la 7.6** «Un flujo de caminos ordenados por
longitud» (optativa, sin ★), la sexta etapa, en `feat/seccion-7-6`, notas
`.progreso/seccion-7-6.md` (`Done`): 1 ejemplo (`7-6-flujo-de-caminos`: `caminos-por-longitud`,
el flujo de los caminos sin ciclos en orden de longitud, que calcula solo los que se le piden), 2
ejercicios de práctica (7-6-01, `rutas-en-orden`, `k-mas-cortas` y `ruta-mas-corta` sobre el
flujo, 56 pruebas; 7-6-02, el generador `recorridos-por-longitud`, 19 pruebas y una tabla de 11
filas), 4 alternativas, un DOT, un recuadro de Haskell. Cada evaluación de Verificar tarda menos de
2,8 s en Hoot (las listas completas y los `#f` se prueban en los mapas chicos). Sin desvíos de
R5RS. `make check` y `make bdd` pasan. Los valores por omisión, en «Decisiones pendientes de
confirmar», Capítulo 7, sección 7.6.

**Hecho (17/12/2026, `a7e647a`): el cierre del capítulo 7**, en
`docs/cierre-capitulo-07`, con `.progreso/pedido-cierre.md`, notas
`.progreso/cierre-capitulo-07.md` (`Done`): `## Ejercicios`, `## Resumen` y `## Temas que se
retoman` en `index.md`; el catálogo pasa a `capitulo-07.md` (respaldo del borrador en
`.progreso/respaldo/`), y `make catalogo` lo hace cumplir; 8 filas nuevas en «Firmas» de
`docs/notacion.md`; palabras clave del asistente para 72 secciones (4 agentes, notas
`.progreso/cierre-07-claves-{a,b,c,d}.md`; `make asistente-claves`: 699 secciones, 0 sin palabras
clave al día). El capítulo: 7 ejemplos, 29 ejercicios (6 ★, 23 de práctica), 41 alternativas;
núcleo de unas 7 h 25. `make check` y `make bdd` pasan. Los valores por omisión, en «Decisiones
pendientes de confirmar», Capítulo 7, cierre.

**Hecho (17/12/2026, `1cbed74`): la 8.1** «Los registros y la base», la primera
etapa del proyecto «Una base de datos», en `feat/seccion-8-1`, notas `.progreso/seccion-8-1.md`
(`Done`), con la portada del capítulo 8: 1 ejemplo (`8-1-biblioteca`), 4 ejercicios (1 ★, 8-1-01,
y 3 de práctica), 5 alternativas, un `erDiagram` de Mermaid. Fija, para el resto del capítulo, los
registros sin etiqueta `(crea-libro codigo titulo autor anio genero)`, `(crea-socio numero nombre
barrio)`, `(crea-prestamo codigo numero salida devolucion)` (devolución `#f` mientras está
abierto) y `(crea-base libros socios prestamos)`, con un selector por campo; las bases
`biblioteca-del-barrio`, `biblioteca-escolar` y `biblioteca-popular` (esta, oculta en las
pruebas); las consultas reciben la clave primero y la lista que recorren al final, y solo las que
cruzan dos listas reciben la base. Verificar tarda a lo sumo 1,2 s por evaluación. Sin desvíos de
R5RS. `make check` y `make bdd` pasan. Los valores por omisión, en «Decisiones pendientes de
confirmar», Capítulo 8, sección 8.1.

**Hecho (17/12/2026, `eb092d7`): la 8.2** «Consultas con orden superior», la
segunda etapa, en `feat/seccion-8-2`, notas `.progreso/seccion-8-2.md` (`Done`): 1 ejemplo
(`8-2-consultas`: las consultas de la 8.1 reescritas con orden superior, con el mismo nombre y los
mismos argumentos, y cinco nuevas), 3 ejercicios (1 ★, 8-2-01, y 2 de práctica), 7 alternativas,
sin diagramas (tablas y dos bloques `sin-ejecutar` lado a lado). Fija las consultas generales en
el orden de una tubería, criterio, selector y lista: `atributo-de-los-que-cumplen`,
`cantidad-que-cumplen`, `el-mayor-segun` (`#f` si la lista está vacía), `promedio-de-anios`
(exacto) y `socios-con-prestamos-abiertos` (registros). Cumple la promesa de 4-1-26 con un bloque
de texto. Verificar tarda a lo sumo 1,4 s por evaluación. Sin desvíos de R5RS. `make bdd` pasa;
`make check` pasó todo salvo `docs`, cortado por falta de memoria (`docs` ya había pasado dentro
de `make bdd`). Los valores por omisión, en «Decisiones pendientes de confirmar», Capítulo 8,
sección 8.2.

**Hecho (18/12/2026, `0ed452b`): la 8.3** «Consultas que devuelven consultas», la
tercera etapa, en `feat/seccion-8-3`, notas `.progreso/seccion-8-3.md` (`Done`): 1 ejemplo
(`8-3-fabricas-de-consultas`: las fábricas de criterios `del-genero`, `con-autor`,
`publicado-antes-de` (estricto) y `del-socio`, el combinador `o-bien` y una tubería armada con
`seccion-izquierda` y `componer`), 4 ejercicios (1 ★, 8-3-01, y 3 de práctica), 6 alternativas, un
Mermaid de la tubería. Fija `(seleccion criterio)`, `(proyeccion selector)`, `(y-tambien c1 c2)`,
`(todos-los-criterios criterios)` (la lista vacía acepta todo) y `(consulta registros-de criterio
selector resumen)`, que devuelve la función de la base al resultado. Cumple las promesas de 8.1,
8.2, soluciones-8-2 (`filtraPlanilla`, como `alumnos-con-condicion`, en un bloque de texto) y
soluciones-5-5. Verificar tarda a lo sumo 1,2 s por evaluación. Sin desvíos de R5RS. `make bdd`
pasa (35 escenarios); `make check` completo no se corrió (lo corre el autor). Los valores por
omisión, en «Decisiones pendientes de confirmar», Capítulo 8, sección 8.3.

**Hecho (18/12/2026), a la espera del commit: la 8.4** «Un álgebra relacional», la cuarta
etapa, en `feat/seccion-8-4`, notas `.progreso/seccion-8-4.md` (`Done`): 1 ejemplo
(`8-4-tablas-con-esquema`), 6 ejercicios (2 ★, 8-4-01 y 8-4-02, y 4 de práctica, uno de ellos una
tabla `clasificar`), 7 alternativas, 2 Mermaid (el árbol de la consulta «títulos por socio» y un
`erDiagram` en las soluciones) y el recuadro Haskell/ML del capítulo. Fija la tabla
`(esquema fila …)` (la forma de 5-6-35) con la barrera `crea-tabla`, `tabla-esquema`,
`tabla-filas`; `esquema-de-libros`, `-socios`, `-prestamos` y `tabla-de-libros`, `-socios`,
`-prestamos`; `(posicion-de-columna nombre esquema)`, `(valor-en-columna nombre esquema fila)`;
los criterios de fila reciben `(esquema fila)` (`columna-igual-a`); las operaciones
`(seleccion-de-filas criterio tabla)`, `(proyeccion-de-columnas nombres tabla)` (orden de la
tabla, repeticiones conservadas), `(union-de-tablas t1 t2)` (sin repetidas) y
`(reunion nombre t1 t2)`; los errores `columna-inexistente`, `esquemas-distintos`,
`faltan-columnas`; las consultas `prestamos-completos`, `titulos-por-socio` y
`titulos-leidos-en`. Verificar tarda a lo sumo 1,7 s por evaluación. Sin desvíos de R5RS.
`make bdd` pasa (35 escenarios); `make check` completo no se corrió (lo corre el autor). La
página lleva unos 30 min de lectura, contra 25 del plan. Los valores por omisión, en «Decisiones
pendientes de confirmar», Capítulo 8, sección 8.4.

**Siguiente, después del commit de la 8.4:** la segunda pasada de pruebas, tipos y documentos
(`chore/pruebas-tipos-y-docs-2`); luego la 8.5, «Resúmenes y agrupamientos», en
`feat/seccion-8-5`, y después el resto del capítulo 8, «Una base de datos», sección por sección
(hasta la 8.6, más las optativas 8.7 y 8.8), cada una en su rama `feat/seccion-8-M`, con
`.progreso/pedido-seccion.md` y las filas de `plan/catalogo-parte-1/capitulo-08.md`. Luego su cierre y los
capítulos 9 y 10.

## Marco

- **Público**: estudiantes de segundo año que ya programaron en algún lenguaje imperativo, pero no en
  estilo funcional.
- **Duración**: 6 semanas, un capítulo por semana (capítulos 1 a 6), **10 a 12 h de trabajo por
  semana** (lectura, actividades y ejercicios). Además hay cuatro proyectos integradores, uno por
  capítulo (capítulos 7 a 10). Se puede elegir cualquiera, y el elegido se empieza en la semana 5.
- **Dialecto**: R5RS. Sin `when`/`unless`, `do`, `for-each` ni ningún otro procedimiento que solo
  sirva por sus efectos.
- **Sin efectos laterales**: sin `begin`, `display`, `newline`, entrada/salida, `load`, ni nada cuyo
  nombre termine en `!`. Cada cuerpo (`lambda`, `define`, `let`, cláusula de `cond`/`case`) tiene una
  sola expresión después de sus `define` internos. Los resultados se muestran como valores:
  `E ⇒ v`.
- **Fuentes**: la semana 1 sigue el ritmo de *Teach Yourself Scheme in Fixnum Days* (caps. 1–6, en la
  adaptación castellana de `programacion-drracket`) sin sus efectos. Las semanas 2 a 6 siguen el
  enfoque **inductivo** de MacLennan, *Functional Programming: Practice and Theory*: lo concreto
  antes que lo abstracto, las funciones de primer orden sobre datos antes que las de orden superior.
  MacLennan usa notación matemática; aquí todo se escribe en Scheme (su apéndice C da la
  correspondencia).
- **Objetivos de la Parte I** (lo que el estudiante puede hacer al terminar):
  1. Leer y escribir expresiones Scheme y predecir su valor con el modelo de sustitución.
  2. Explicar qué es la transparencia referencial y reconocer cuándo una expresión la cumple.
  3. Definir funciones puras con contrato (firma, propósito, ejemplos) y comprobarlas con ejemplos.
  4. Diseñar funciones recursivas sobre naturales, listas y árboles, por casos, y convertir una
     recursión en iteración con acumuladores.
  5. Representar conjuntos, funciones finitas, registros, variantes, árboles binarios, árboles
     n-arios y grafos con listas, y recorrerlos sin mutación.
  6. Abstraer patrones de recursión en funciones de orden superior y usar `map`, `filtrar`,
     `plegar`, composición y currificación.
  7. Distinguir evaluación aplicativa, normal y diferida; programar con flujos (listas infinitas)
     usando `delay`/`force`.
  8. Reducir términos del cálculo lambda (variables libres y ligadas, reducción β, formas normales),
     codificar datos en él, y probar propiedades de funciones sobre listas por inducción.

## Presupuesto de tiempo por capítulo

| Actividad | Horas |
|---|---|
| Leer el capítulo, ejecutar y modificar sus ejemplos, hacer las actividades | 4 |
| Ejercicios marcados con ★ | 3 |
| Resto de los ejercicios | 4 |
| **Total** | **11** (±1) |

Cada capítulo tiene sus ejercicios propios más los **problemas L-99** que le corresponden (los 88
problemas de L-99 están en la Parte I: ver [l-99.md](l-99.md)). Los marcados con ★ son el recorrido
mínimo de la semana y entran en las 11 h; el resto es práctica del capítulo. Dificultad de (1) a (3).
Cada ejercicio se resuelve en el navegador con **Ejecutar** y **Verificar**.

**Los proyectos (capítulos 7 a 10)** no suman una semana: el proyecto elegido se empieza en la
semana 5 y sigue en la 6, y su **núcleo, de 7 a 8 h**, ocupa el lugar de la práctica sugerida de
esas dos semanas (4 h cada una), así que la semana de quien hace el proyecto sigue en 11 h ± 1.
Cada etapa optativa suma de 1 a 2 h; la práctica del capítulo del proyecto queda fuera de las 11 h.
Núcleo y optativas de cada uno: 7, 7 h 25 (al cerrarlo; 7 h 15 en el plan) y 1 h 15; 8, 7 h 55 (al cerrarlo; 7 h 50 en el plan) y unas 2 h (1 h 05 y 55 min); 9,
7 h 50 y 3 h (1 h 15 y 1 h 45); 10, 7 h 25 y 1 h 50.

**Todo ejercicio tiene solución, toda solución tiene pruebas unitarias y las pasa en la CI.** Las
pruebas son las mismas que corre Verificar. Todo ejemplo se explica a fondo: qué calcula y por qué,
cada forma nueva, una traza de la evaluación si es recursivo, y variaciones para probar.

## Semana 1 — Capítulo 1: Arranque rápido

Fuente: Fixnum Days caps. 1–6, sin efectos. Objetivo: escribir y entender programas pequeños el
primer día, sin teoría previa.

| Sección | Contenido | Fixnum Days |
|---|---|---|
| 1.1 El intérprete | Leer, evaluar, imprimir; la notación `E ⇒ v`; `"¡Hola, mundo!"` como **valor**, no como salida | 1 |
| 1.2 Datos simples | Booleanos; números exactos, racionales e inexactos; caracteres; símbolos | 2.1 |
| 1.3 Datos compuestos | Cadenas y vectores (solo lectura y construcción); pares y listas, con su diagrama de cajas y punteros (DOT o Mermaid, lo que mejor sirva); conversiones entre tipos | 2.2–2.3 |
| 1.4 Formas | S-expresiones; los programas son datos; `quote`; formas especiales y aplicación | 2.4, 3 |
| 1.5 Procedimientos | `lambda`; `define`; parámetros; cantidad variable de argumentos; `apply` | 3.1–3.2 |
| 1.6 Condicionales | `if`, `cond`, `case`, `and`, `or` | 4 (sin `when`/`unless`) |
| 1.7 Variables léxicas | `let`, `let*`; ámbito léxico; sombreado | 5.1 (sin `fluid-let`) |
| 1.8 Primera recursión | `letrec`; `let` con nombre; la iteración como recursión; `map` | 6 (sin `for-each`) |
| 1.9 Otras formas | Lo que la Parte I usa y no cabe en 1.1–1.8, como anticipo con referencia hacia adelante: `delay`/`force`; la biblioteca del curso (`sort`, `aleatorio`, `probar`); el símbolo `λ` y `#\λ`; los caracteres `#\(`, `#\)` y `#\.` | — |

Agregados de la auditoría de cobertura (`.progreso/cobertura-capitulo-01.md`, 1/12/2026), para que
ningún capítulo posterior traiga una forma nueva:

- **1.2:** `even?`, `odd?`, `zero?`, `positive?` y `negative?`, en la tabla de la calculadora. Los
  usan ya 1-1-01 y 1-2-03.
- **1.5:** `procedure?` (lo usa 1-2-03), y procedimientos guardados en listas.
- **1.6:**
  - `member`, `memv` y `memq`;
  - listas de asociación con `assq`/`assv`/`assoc`, como anticipo de la 3.9;
  - `cond` con `=>`, junto a `assv` (decisión del autor);
  - los predicados de caracteres (`char-alphabetic?`, `char-numeric?`, `char-whitespace?`,
    `char-upper-case?`, `char-lower-case?`), en una tabla.
- **1.7:** un procedimiento que devuelve un procedimiento, `((f 2) 3)`.
- **1.8:** `reverse`, y una nota: `let` con nombre reemplaza a `do`.
- **Fuera de la Parte I:** `do`, `for-each`, `eval` y las macros. `make parte-1` los rechaza.

Se deja fuera de Fixnum Days: `begin` y la secuenciación (3.3), `display`/`newline`, `set!`,
`fluid-let`, `when`/`unless`, mutadores de cadenas y vectores.

Ejercicios tipo: predecir valores; escribir `area-circulo`, `promedio`, `signo`; clasificar
caracteres con `cond`/`case`; manipular pares y listas con `car`/`cdr`/`cons`; primeras recursiones
(`factorial`, `suma-hasta`).

## Semana 2 — Capítulo 2: Funciones y transparencia referencial

Fuente: MacLennan cap. 1 (y 2.2, 2.5). Objetivo: entender **por qué** se programa sin asignación.

| Sección | Contenido | MacLennan |
|---|---|---|
| 2.1 Expresiones y sentencias | El mundo de las expresiones frente al de las sentencias; un programa es una función; qué es frente a cómo se calcula; programar sin asignación como programar sin `goto`. Primer contraejemplo con `set!` (la cuadrática) | 1.1–1.2 |
| 2.2 El orden de evaluación no importa | Independencia del orden en expresiones puras; la seudofunción que la rompe (seudo-Pascal) | 1.3 |
| 2.3 Transparencia referencial | Reemplazar iguales por iguales; el árbol que se vuelve grafo; identidad frente a igualdad; segundo contraejemplo con `set!` (el contador) | 1.4 |
| 2.4 Interfaces manifiestas | Todo entra por los argumentos y sale como resultado; el estado que entra y sale (`aleatorio`); **la firma** como forma escrita de la interfaz | 1.5–1.6 |
| 2.5 Definir funciones | Por enumeración, por composición, por casos; recursivamente: el natural como dato inductivo y su plantilla de dos preguntas. Aquí `primo?` (L-99 P31) | 1.7–1.8 |
| 2.6 El modelo de sustitución | Reglas numeradas, con variante aplicativa y normal; la traza como cadena de igualdades; recursión generativa y terminación (`mcd` P32, `mcd` iterativo y `mcm`, potencia rápida, P33); dónde deja de servir el modelo | 1.8 |
| 2.7 Razonamiento ecuacional | Definición implícita y explícita; leyes del `if` y de los pares; demostraciones guiadas | 1.8, 2.2 |
| 2.8 Contratos | Tipos y firmas; la receta (firma, propósito, ejemplos); elegir los ejemplos; errores y precondiciones; el contrato de un tipo: firmas y ecuaciones antes que la representación | 2.2, 2.5, 4.x |

Ejercicios tipo: definir `no`, `o`, `implica` por enumeración y por composición (como MacLennan);
trazas de sustitución; decidir si dos expresiones son intercambiables (Horner); ponerle nombre y
firma a una función dada; citar la regla de cada paso de una traza; extender una definición a los
enteros por casos; elegir la justificación de cada paso de una demostración; diseñar con la receta;
escribir las ecuaciones de un tipo antes de representarlo; escribir el contrato de funciones dadas.

Recuadros Haskell / ML del capítulo: sin asignación por diseño (2.3); ecuaciones, patrones y guardas
(2.5); firmas, inferencia y polimorfismo (2.8). Los contraejemplos con `set!` son los dos de arriba;
los otros (seudofunción, bandera global, función de Python, `if` de Java) se escriben en otro
lenguaje, también dentro de `::: contraejemplo`. `primo?` y `mcd` (`1-8-08` y `1-8-26` del capítulo 1)
se mudaron aquí el 2/12/2026 como `2-5-02` y `2-6-18`.

**Cerrado el 3/12/2026.** 29 ejemplos y 100 ejercicios: 13 ★, en el texto de cada sección, y 87 de
práctica, de los que 14 forman el recorrido sugerido. La semana suma 11 h: 3 h 50 de lectura,
3 h 10 de ★ y 4 h de práctica sugerida. El catálogo es `catalogo-parte-1/capitulo-02.md`, que
`make catalogo` hace cumplir.

## Semana 3 — Capítulo 3: Recursión sobre secuencias, conjuntos y funciones finitas

Fuente: MacLennan caps. 3–4 (y 2.3–2.4). Objetivo: dominar la recursión sobre listas por casos y
usarla para representar conjuntos y funciones finitas.

| Sección | Contenido | MacLennan |
|---|---|---|
| 3.1 Listas como secuencias | Primitivas: `null?`, `car`, `cdr`, `cons`; explorar sus leyes | 2.3–2.4 |
| 3.2 Seleccionar elementos | `n-esimo`, `ultimo`, `pertenece?` | 3.2 |
| 3.3 Concatenar | `concatenar`, `invertir` | 3.3 |
| 3.4 Reducir | `suma`, `producto`, `longitud`, `maximo` | 3.4 |
| 3.5 Transformar y filtrar elemento a elemento | `duplicar-todos`, `cuadrados` (todavía sin orden superior); el molde «filtrar»: quitar todas las apariciones, quedarse con los que cumplen | 3.5 |
| 3.6 Generar, comparar y ordenar | `rango`, `repetir`; escribir `iguales?`; `eq?`, `eqv?`, `equal?`; insertar en una lista ordenada, ordenamiento por inserción, mezcla de dos listas ordenadas | 3.6–3.7 |
| 3.7 Recursión de cola y acumuladores | Proceso recursivo frente a iterativo; posición de cola; el acumulador y su invariante; `let` con nombre; `invertida` lineal; el estado explícito (la semilla de `aleatorio` pasada de mano en mano) | 3.9 |
| 3.8 Conjuntos finitos | Listas sin repetidos: `pertenece?`, `agregar`, `union`, `interseccion`, `diferencia` | 4.1–4.4 |
| 3.9 Funciones finitas | Listas de asociación; `assoc`, `assq`; buscar, extender, componer | 4.9–4.11 |
| 3.10 Cuánto cuesta un proceso (optativa) | Contar pasos devolviéndolos como valor; orden de crecimiento (Θ solo mencionada); potencia rápida; recursión en árbol (dar cambio, combinaciones, triángulo de Pascal); costo de los ordenamientos, de las operaciones de conjuntos y de las tablas. Seis ejemplos y ningún ★; 38 ejercicios de práctica | 3.8, 4.5, 4.11 |

Plantilla del capítulo: "Recursión sobre una lista" (caso vacío, caso `cons`).

Ejercicios tipo: los de cada sección, más operaciones de conjuntos y un diccionario con listas de
asociación.

**Presupuesto.** 3.1–3.9: 4 h de lectura, 14 ★ (3 h 20 min) y 4 h de práctica elegida: 11 h
20 min (3.9 pasó de 25 a 30 min, 4/12/2026). **3.10 es optativa y queda fuera de las 11 h**
(40 min de lectura, decisión del autor del 6/12/2026, y sin ★). Va al final para no
renumerar 3.8 y 3.9, que citan `l-99.md`, el capítulo 1, 4.7 y los proyectos, y para medir las
operaciones que esas secciones acaban de escribir. La 3.7 se partió en dos porque traía 254 ids
fuente: la recursión de cola (que el programa de FRSF nombra) quedó en 3.7 y el costo pasó a 3.10.
Recuadros Haskell / ML: patrones y firmas (3.1, 3.4), listas por comprensión y `zipWith` (3.5), el
acumulador perezoso (3.7), tipo abstracto de conjuntos (3.8), `lookup` con `Maybe` (3.9).

**Cerrado el 6/12/2026.** 48 ejemplos y 342 ejercicios: 14 ★, en el texto de 3.1–3.9, y 328 de
práctica (290 de 3.1–3.9 y 38 de 3.10), con 171 soluciones alternativas. Cada página de práctica
abre con un recorrido sugerido de dos o tres ejercicios; la portada los reúne. La semana suma
11 h 20 min (4 h de lectura, 3 h 20 min de ★ y 4 h de práctica), más los 40 min optativos de 3.10.
El catálogo es `catalogo-parte-1/capitulo-03.md`, que `make catalogo` hace cumplir.

## Semana 4 — Capítulo 4: Árboles y grafos

Fuente: MacLennan cap. 5, ampliado con árboles n-arios y grafos. Objetivo: representar estructuras
recursivas con listas y recorrerlas sin mutación: cada operación devuelve una estructura nueva.

| Sección | Contenido | MacLennan |
|---|---|---|
| 4.1 Registros y variantes | Productos de tipos (constructor, selectores, predicado); sumas de tipos (variantes etiquetadas, despacho con `case`); interfaz antes que representación (el estado de un juego con tres representaciones intercambiables); el tipo recursivo como puente a los árboles | 5.1–5.2 |
| 4.2 Árboles binarios | Representación `(valor izq der)`. El primer ejemplo escribe el mismo árbol con `'()` y con `'nil` como árbol vacío: la representación es un detalle. Después, con constructores y selectores (`crea-arbol`, `arbol-raiz`, `arbol-vacio?`, …), el mismo código sirve para las dos. Desde ahí cada ejemplo usa la notación que más le conviene, en general la concreta con `'()`, que es más compacta. Contar nodos y hojas; altura; espejo; recorridos en preorden, inorden y postorden | 5.3 |
| 4.3 Árboles binarios de búsqueda | Buscar; insertar devolviendo un árbol nuevo (el viejo sigue intacto y comparte estructura); construir desde una lista; ordenar con un recorrido inorden | 5.3 |
| 4.4 Árboles n-arios | Nodo con lista de hijos `(valor hijo …)`; recursión mutua árbol/bosque; tamaño, altura, buscar, caminos de la raíz a cada hoja; ejemplos: árbol genealógico, árbol de directorios | — |
| 4.5 Listas anidadas como árboles | Las S-expresiones son árboles: `contar-atomos`, `aplanar`, `profundidad`, `sustituir` (recursión sobre `car` y `cdr`) | — |
| 4.6 Expresiones aritméticas | Árboles de expresión; valor de una expresión constante; variables por sustitución; tabla de verdad (L-99 P47); pasar a posfija, prefija e infija. El entorno (lista de asociación) es la primera etapa del capítulo 10 | 5.5–5.9 |
| 4.7 Grafos | Listas de adyacencia como función finita (sección 3.9); dirigidos y no dirigidos; vecinos; recorrido en profundidad con la lista de visitados **pasada como argumento**; nodos alcanzables; camino entre dos nodos; recorrido en anchura con una cola representada como lista; por qué la búsqueda ingenua no termina en un grafo con ciclos; de la lista de aristas a la lista de adyacencia (P80). La búsqueda genérica con la agenda como parámetro es del capítulo 7 | — |

Plantilla del capítulo: "Recursión sobre un árbol" (un caso por variante; una llamada recursiva por
cada hijo).

Ejercicios tipo: medir y transformar árboles binarios; un árbol de búsqueda como diccionario;
`aplanar` y `profundidad` de listas anidadas; preguntas sobre un árbol genealógico n-ario
(descendientes, generaciones); el valor de una expresión y su tabla de verdad; en un grafo de
ciudades, ¿hay camino de A a B?, ¿cuáles son alcanzables?; ¿tiene ciclos? (`4-7-12`, de práctica,
dificultad 3).

**Presupuesto.** Lectura real de las secciones (al escribirlas): 4.1 50 min, 4.2 40, 4.3 30, 4.4 38,
4.5 35, 4.6 35 y 4.7 45, 4 h 33 min en total (el plan preveía 4 h 20: la 4.3, la 4.4 y la 4.7 salieron
más largas). 13 ★ (3 h 27 min) y 4 h de práctica: unas 12 h, en el borde superior de 11 h ± 1. Si la
semana pesa, `4-7-03` (el Ej. 4 de los parciales de FRSF, el ★ más largo) es el candidato a pasar a
práctica. Recuadros Haskell / ML (con OCaml desde 4.4): tuplas, registros y `data` con variantes, y
`Maybe` y `Either` (4.1); el árbol polimórfico (4.2); el árbol de búsqueda (4.3); el árbol rosa
(4.4); la S-expresión como tipo (4.5); la expresión y su valor por patrones (4.6); el camino como
`Maybe` (4.7).

**Cerrado el 7/12/2026.** 30 ejemplos y 180 ejercicios: 13 ★, en el texto de 4.1–4.7, y 167 de
práctica, con 186 soluciones alternativas. Cada página de práctica abre con un recorrido sugerido de
tres ejercicios (3 h 50 min entre las siete); la portada los reúne. El catálogo es
`catalogo-parte-1/capitulo-04.md`, que `make catalogo` hace cumplir.

## Semana 5 — Capítulo 5: Funciones de orden superior

Fuente: MacLennan cap. 6. Objetivo: reconocer los patrones de los capítulos 3 y 4 y abstraerlos.

| Sección | Contenido | MacLennan |
|---|---|---|
| 5.1 Funciones como valores | Pasar y devolver funciones; guardarlas en listas; `map` derivado de `cuadrados` y `duplicar-todos`; estrategias como funciones | 6.1–6.2 |
| 5.2 Abstracción funcional | `lambda` sin nombre; extraer el patrón común (sumatorias, combinar n copias, `insert-g`); `map` sobre listas anidadas y sobre los hijos de un árbol n-ario; combinaciones | 6.3–6.4 |
| 5.3 Secciones y currificación | Fijar un argumento; funciones de un argumento que devuelven funciones | 6.5–6.6 |
| 5.4 Filtrar | Escribir `filtrar` (R5RS no lo trae) | 6.7 |
| 5.5 Componer y construir | `componer`; aplicar varias funciones al mismo argumento | 6.8–6.10 |
| 5.6 Reducir y acumular | Escribir `plegar-derecha` y `plegar-izquierda`; reescribir el cap. 3 con ellos; `plegar-arbol` para árboles binarios y n-arios | 6.11–6.12 |
| 5.7 Funciones constantes, construcción condicional y datos hechos de funciones | `constante`, `identidad`, `condicional`; conjuntos como predicados, secuencias por mensajes | 6.13–6.14, 7.2 |
| 5.8 Funcionales recursivos | Funcionales definidos recursivamente | 6.16 |
| 5.9 Búsqueda | Generar y probar con `mapeo-aplanado` y `filtrar` (ocho reinas); la mejor elección (mochila); los demás acertijos de L-99 (P83, P85, P94), en la práctica | — |

Recuadros Haskell / ML del capítulo: los de cada sección; las listas por comprensión se presentan en
5.4 (un generador y un filtro) y en 5.9 (dos generadores); el recuadro del capítulo 6 conserva solo
las comprensiones infinitas. El final del capítulo presenta los proyectos 7 a 10 (último párrafo de
`seccion-5-9.md` y una sección `## Proyectos` en `index.md`). Desde el capítulo 5, una solución de los
capítulos 3 y 4 que se reescribe con orden superior cita el ítem del 5 que lo hace, en lugar de
repetir la versión.

**Presupuesto.** Lectura real de las secciones (al escribirlas): 5.1 30 min, 5.2 38, 5.3 30, 5.4 25,
5.5 27, 5.6 33, 5.7 27, 5.8 23 y 5.9 28, 4 h 21 min en total (el plan preveía 4 h 05: la 5.2, la 5.5,
la 5.6, la 5.7, la 5.8 y la 5.9 salieron un poco más largas). 13 ★ (3 h 15 min) y 4 h de
práctica: unas 11 h 35, dentro de 11 h ± 1, más el comienzo del proyecto elegido. Las lecturas de
5.1, 5.3 y 5.6, que sus notas no dan, se estimaron al cerrar el capítulo con las palabras de la página,
a la tasa de las secciones que anotaron su lectura.

**Cerrado el 8/12/2026.** 37 ejemplos y 261 ejercicios: 13 ★, en el texto de 5.1–5.9, y 248 de
práctica, con 350 soluciones alternativas. Cada página de práctica abre con un recorrido sugerido de
tres ejercicios para una hora; los nueve suman unas 9 h, más que la práctica de la semana, y la
portada sugiere empezar por los de 5.3 a 5.6. La portada presenta los proyectos 7 a 10 en
`## Proyectos`. El catálogo es `catalogo-parte-1/capitulo-05.md`, que `make catalogo` hace cumplir.

## Semana 6 — Capítulo 6: Evaluación diferida y cálculo lambda

Fuente: MacLennan caps. 7, 8 y 12 (y 1.3). Objetivo: cubrir los temas del programa de Paradigmas de
Programación de UTN que el resto de la Parte I no trata: orden de evaluación, evaluación diferida y
listas infinitas, cálculo lambda y prueba por inducción (ver
[utn-paradigmas-programa.md](utn-paradigmas-programa.md)).

| Sección | Contenido | MacLennan |
|---|---|---|
| 6.1 Orden de evaluación | El resultado de un cálculo que no termina se escribe ⊥ (en el texto; en las respuestas de Verificar es el símbolo `no-termina`). Aplicativo (por valor) y normal (por nombre); qué cambia y qué no cuando las expresiones son puras; `if` como forma especial | 1.3, 12.1–12.4 |
| 6.2 Evaluación diferida | Promesas con `delay` y `force` (R5RS); evaluar solo cuando hace falta y una sola vez | 7.6–7.7 |
| 6.3 Flujos y listas infinitas | Un flujo como `(cons a (delay resto))`, sin macros; naturales, Fibonacci, la criba de Eratóstenes; tomar los primeros n; `map` y `filtrar` sobre flujos; una secuencia infinita como función de los naturales (sin compartir lo calculado) | 7.5–7.7 |
| 6.4 Cálculo lambda: sintaxis | Términos; variables libres y ligadas; sustitución sin captura. Los términos se representan como listas y se manipulan con las técnicas del cap. 4. La función del curso escribe términos en la notación de la cátedra; el lector de esa notación es la primera etapa del capítulo 9, y Verificar usa la copia oculta | 8.2–8.4 |
| 6.5 Reducción y formas normales | Reducción β (el modelo de sustitución del cap. 2 es eso); redex; estrategias normal y aplicativa; forma normal, su existencia y su unicidad (Church-Rosser, sin demostración); términos sin forma normal; grafo de reducción (Mermaid, con los términos de los nodos y las reducciones de las aristas en KaTeX; es un ejercicio propio, `6-5-06`, que ninguna fuente trae) | 8.5, 9.3, 12.x |
| 6.6 Codificar datos | Booleanos, pares y numerales de Church, escritos como `lambda` de Scheme y como términos; los naturales de MacLennan (cero, sucesor, predecesor) | 8.8–8.13 |
| 6.7 Recursión sin nombres | Y en el cálculo (orden normal) y Z en Scheme (expansión η); el ★ es una suma que se recibe a sí misma, de dificultad 2 | 8.12, 12.9 |
| 6.8 Prueba por inducción | Inducción estructural sobre listas y sobre naturales: probar propiedades de funciones de los capítulos 3 a 5 (listas, conjuntos, tablas, orden superior) y de flujos, a partir de sus definiciones | 3.x, 4.6 |

Las secciones 6.4 a 6.7 se leen solas (solo suponen el cap. 1 y el modelo de sustitución del cap. 2):
el programa de FRSF dicta el cálculo lambda (Unidad 6) antes que Scheme (Unidad 7), y una cursada que
siga ese orden las puede leer en la segunda semana. Su texto y sus ★ se resuelven a mano o con tablas
de filas; la práctica que escribe funciones sobre términos dice qué supone (4.5, 5.x).

Recuadros "La misma idea en Haskell / ML" de este capítulo: 6.1 la evaluación estricta de ML (y el
`si` como función en Haskell); 6.2 la evaluación perezosa por omisión de Haskell; 6.3 `take 10 [1..]`,
`iterate`, `zipWith` y listas por comprensión infinitas; 6.4 `\x -> e`, currificación, `let` y
`where`; 6.6 el tipo de un numeral de Church y `data`; 6.7 por qué `\x -> x x` no tipa, y `let rec`;
6.8 razonamiento ecuacional sobre ecuaciones con patrones.

Ejercicios tipo: decidir el valor de expresiones bajo cada orden de evaluación; los primeros n primos
de un flujo infinito; reducir términos paso a paso; sumar y multiplicar numerales de Church; probar
`(longitud (concatenar a b)) = (+ (longitud a) (longitud b))` por inducción.

**Presupuesto.** Lectura real de las secciones (al escribirlas): 6.1 28 min, 6.2 30, 6.3 45 (más
unos 12 min optativos de «Para ir más lejos»), 6.4 32, 6.5 35, 6.6 27, 6.7 38 y 6.8 35: 4 h 30 en
total (el plan preveía 4 h: casi todas salieron un poco más largas, y la 6.7 creció con los
combinadores que pidió el autor). 15 ★ (3 h 20 min) y 4 h de práctica: unas 11 h 50, dentro de
11 h ± 1.

**Cerrado el 15/12/2026.** 30 ejemplos (más `ejemplos/capitulo-06/6-7-perezoso.rkt`, Racket con
`#lang lazy`, fuera de R5RS) y 163 ejercicios: 15 ★, en el texto de 6.1–6.8, y 148 de práctica,
con 111 soluciones alternativas. Cada página de práctica abre con un recorrido sugerido de uno a
tres ejercicios, de 20 a 45 minutos; los ocho suman unas 4 h, la práctica de la semana. La portada
lleva `## Ejercicios`, `## Resumen` y `## Temas que se retoman` (con los destinos que pidió el
autor: la fábrica autoaplicada y Y al reductor del capítulo 9, el orden normal demorado y
`#lang lazy` al intérprete perezoso de la Parte III, los combinadores a la Parte IV). Los tipos
nuevos de las firmas están en «Firmas» de `docs/notacion.md`. El catálogo es
`catalogo-parte-1/capitulo-06.md`, que `make catalogo` hace cumplir.

## Capítulos 7 a 10 — Proyectos integradores

Son cuatro proyectos, cada uno en su propio capítulo, que se pueden elegir en cualquier momento del
curso.

- Cada capítulo empieza con la lista de secciones que supone, así que se puede asignar apenas se
  cubrieron.
- El final del capítulo 5 los presenta, para que el proyecto elegido empiece en la semana 5 y no
  cargue entero la semana 6.
- Cada capítulo divide su proyecto en etapas, una por sección, y cada etapa tiene sus pruebas de
  **Verificar**.

El alcance y las fuentes de cada uno están en
[cursos-anteriores.md](cursos-anteriores.md), sección 5; el plan de cada capítulo (etapas,
pruebas de Verificar, horas, una fila por fuente) está en `catalogo-parte-1/borrador-capitulo-09.md`
y `borrador-capitulo-10.md` (15/12/2026); los de los capítulos 7 y 8, cerrados, en
`catalogo-parte-1/capitulo-07.md` y `capitulo-08.md`, y su plan de secciones en la portada de cada
capítulo. Cada «Supone» incluye lo que suponen
esas secciones (los capítulos 1 a 3 y, para los que suponen 5.4–5.6, también 5.1–5.3: la búsqueda
recibe procedimientos y `sort` un comparador).

| Capítulo | Contenido | Supone |
|---|---|---|
| 7 Rutas en un mapa | El mapa de carreteras de Rumania de AIMA (Russell y Norvig, cap. 3), con la distancia de cada tramo y los kilómetros de tierra que agrega el curso. Vecinos; caminos sin ciclos; búsqueda en profundidad y en anchura con una misma función de orden superior (solo cambia la agenda); la ruta más corta que no supera un máximo de tierra. Opcional: un flujo de caminos ordenados por longitud | 3.9, 4.1, 4.7, 5.1–5.6 (6.2 y 6.3 para lo opcional) |
| 8 Una base de datos | Registros de una biblioteca (libros, socios y préstamos), con el formato del ejercicio 4 de los parciales de FRSF; la planilla de notas, el torneo y los dominios de FRBA, en la práctica. Consultas de primer orden; funciones que devuelven funciones; seleccionar, proyectar, unir y reunir; agrupamientos; una pregunta final sobre una lista infinita | 3.9, 4.1, 5.3–5.6, 6.2 y 6.3, `aleatorio` de la biblioteca del curso (4.3 y 5-1-29 para la optativa 8.8) |
| 9 Un reductor del cálculo lambda | Leer la notación de la cátedra. Variables libres y ligadas; lista de redex; sustitución sin captura; un paso β en orden normal y en orden aplicativo; forma normal con un tope de pasos; el grafo de reducción de un término chico; numerales de Church como datos de prueba. Etapas finales optativas: términos sin nombres (De Bruijn) y un evaluador por sustitución con primitivas (las filas de `scheme-1`) | 4.5, cap. 5, 6.4–6.7, con lo que suponen (3.8 para los conjuntos de variables; 1.2 y 1.9 para los caracteres del lector) |
| 10 Un evaluador de expresiones | Expresiones con variables y un entorno como lista de asociación (la evaluación con entorno que 4.6 dejó para aquí). Una tabla de operadores; los errores como símbolos; `if`; derivación simbólica con simplificación; leer las notaciones posfija e infija (de la secuencia al árbol) y evaluar la posfija con una pila. Etapa final optativa: `lambda` y clausuras (`TSPL-12.7-ej1`, versión pura, con el intérprete del capítulo 10 de *The Little Schemer* y el Micro-Scheme de *Concrete Abstractions*) | 3.9, 4.1, 4.6, cap. 5; nada del capítulo 6 (1.5, 1.7 y 4.5 para lo opcional) |

**Etapas** (una por sección; una etapa optativa no tiene ★):

- **7:** 7.1 el mapa como dato; 7.2 recorridos; 7.3 todos los caminos (la fuerza bruta, referencia
  de Verificar para 7.5); 7.4 una búsqueda, dos agendas; 7.5 la ruta más corta con tope de tierra;
  7.6 (optativa) un flujo de caminos ordenados por longitud. Semana 5: 7.1–7.3; semana 6: 7.4–7.5.
- **8:** 8.1 los registros y la base; 8.2 consultas con orden superior; 8.3 consultas que
  devuelven consultas; 8.4 un álgebra relacional (tablas con esquema); 8.5 resúmenes y
  agrupamientos; 8.6 la pregunta sobre una lista infinita; 8.7 (optativa) preguntas en castellano;
  8.8 (optativa) índices por clave. Semana 5: 8.1–8.3; semana 6: 8.4–8.6 (la 8.6 después de 6.3).
- **9:** 9.1 leer la notación de la cátedra; 9.2 libres y ligadas; 9.3 sustitución sin captura; 9.4
  redex y un paso en cada orden; 9.5 la forma normal con un tope; 9.6 el grafo de reducción; 9.7
  (optativa) términos sin nombres; 9.8 (optativa) un evaluador por sustitución con primitivas.
  Semana 5: 9.1–9.3; semana 6: 9.4–9.6. Quien lo elige en la semana 5 lee antes 6.4–6.7.
- **10:** 10.1 variables, entorno y tabla de operadores; 10.2 los errores como símbolos; 10.3 el
  `si` y los booleanos (con la evaluación paso a paso como lectura); 10.4 derivación simbólica con
  simplificación; 10.5 leer las notaciones posfija e infija; 10.6 (optativa) `lambda` y clausuras.
  Semana 5: 10.1–10.3; semana 6: 10.4–10.5; como no supone nada del 6, se puede empezar al terminar
  5.6. Para «Temas que se retoman», al cerrarlo: la evaluación paso a paso de 10.3 es la reducción
  de 6.5 sobre otro lenguaje; las clausuras de 10.6 vuelven en el evaluador con entornos de la
  Parte III; la aplicación por sustitución de `10-6-por-sustitucion` es el reductor del capítulo 9.

**Capítulo 7: presupuesto.** Lectura real de las secciones (al escribirlas o, donde sus notas no
la dan, a unas 110 palabras de prosa por minuto): 7.1 22 min, 7.2 16, 7.3 23, 7.4 30, 7.5 30 y
7.6 23 (el plan preveía 20, 15, 20, 30, 25 y 25). Los ★ quedan con el tiempo del plan: 1 h 05 los
dos de la 7.1, 45 min, 50 min, 1 h 15 y 1 h 15. Semana 5, 7.1 a 7.3: unas 3 h 40 (1 h de lectura y
2 h 40 de ★). Semana 6, 7.4 y 7.5: unas 3 h 45 (1 h de lectura, 2 h 30 de ★ y 15 min de 7-5-02).
Núcleo: unas 7 h 25, en el lugar de las 8 h de práctica sugerida de las dos semanas. La 7.6,
optativa: 23 min de lectura y 50 min de 7-6-01, 1 h 15.

**Capítulo 7: cerrado el 17/12/2026.** 7 ejemplos y 29 ejercicios: 6 ★, las etapas, al final del
texto de 7.1 a 7.5, y 23 de práctica, con 41 soluciones alternativas. Cada página de práctica
nombra los que más enseñan; solo 7-5-02 entra en la semana. La portada lleva `## Ejercicios`,
`## Resumen` y `## Temas que se retoman` (los capítulos 8, 9 y 10 y las Partes III y IV: registros
y tablas, la anchura del grafo de reducción, la pila de la posfija, las colas y los flujos de
SICP, el `amb` y la vuelta atrás del Prolog). Los tipos del proyecto están en «Firmas» de
`docs/notacion.md`. El catálogo es `catalogo-parte-1/capitulo-07.md`, que `make catalogo` hace
cumplir.

**Capítulo 8: presupuesto.** Lectura de las secciones, la que anotaron sus notas al escribirlas:
8.1 21 min, 8.2 22, 8.3 22, 8.4 30 (confirmado por el autor), 8.5 20, 8.6 25, 8.7 25 y 8.8 20 (el
plan preveía 20, 20, 25, 25, 20, 25, 25 y 20). Los ★ quedan con el tiempo del plan: 45 min, 50,
50, 1 h 30 los dos de la 8.4, 45 y 55. Semana 5, 8.1 a 8.3: unas 3 h 30 (1 h 05 de lectura y 2 h
25 de ★). Semana 6, 8.4 a 8.6: unas 4 h 25 (1 h 15 de lectura y 3 h 10 de ★). Núcleo: unas 7 h
55, en el lugar de las 8 h de práctica sugerida de las dos semanas; ninguna práctica entra en la
semana. Las optativas: la 8.7, 25 min de lectura y 40 de 8-7-01, 1 h 05; la 8.8, 20 y 35 de
8-8-01, 55 min.

**Capítulo 8: cerrado el 22/12/2026.** 8 ejemplos y 30 ejercicios: 7 ★, las etapas, al final del
texto de 8.1 a 8.6, y 23 de práctica, con 44 soluciones alternativas. Cada página de práctica
nombra los que más enseñan. La portada lleva `## Ejercicios`, `## Resumen` y `## Temas que se
retoman` (los capítulos 9 y 10 y las Partes II a IV: las barreras y la interfaz de términos, el
entorno y la tabla de operadores, el proyecto de la base de datos y el reconocedor de patrones de
*Simply Scheme*, las secuencias, las tablas, los conjuntos como árboles y los flujos de SICP, la
unificación del Prolog y el sistema de consultas de SICP 4.4). Los tipos del proyecto y de su
práctica están en «Firmas» de `docs/notacion.md`. El catálogo es `catalogo-parte-1/capitulo-08.md`,
que `make catalogo` hace cumplir.

El núcleo del proyecto 8 es la biblioteca. La planilla de notas y el torneo, los parciales de FRBA,
la carrera de chocobos (`MK-CH-1..11`, reescrita con otro dominio, ciclistas por etapas, y datos
propios, porque Mumuki es CC BY-SA) y las guías `FRBA08-G5-2` y `FRBA08-G5-3` son prácticas con
otros datos (8-2-02, 8-2-03, 8-3-02, 8-3-03, 8-5-02 a 8-5-04, 8-6-02, 8-6-03). `DP-ej-grafo-y-o`
(grafos Y/O), que el banco ubicaba en el 8, es la práctica 7-4-06. Las máquinas abstractas CC, SCC,
CEK y CK (*Programming Languages and Lambda Calculi*, cap. 7) **no** entran en los proyectos: van a
la Parte IV. La salida explicativa de Mini-Scheme de *Concrete Abstractions* y TLS-10.94-10.100
pasan a la Parte III. Otras filas de los bancos que los catálogos mandan a los capítulos 7 a 10 o a
las Partes II a IV están en la tabla «Fuera» del catálogo de cada capítulo
(`catalogo-parte-1/capitulo-0N.md`, o `borrador-capitulo-0N.md` mientras el capítulo se escribe).

**El reductor y Verificar.** Verificar comprueba las tablas de términos de 6.4–6.7 con
`src/core/predict/alpha.ts` y `beta.ts` (`; comparar: alfa` y `; comparar: beta`), en TypeScript.
El reductor del capítulo 9 escribe en Scheme la misma especificación (orden normal, el nombre nuevo
`x1`, `x2`, …, los topes de 1000 pasos y 2000 nodos), así que sus resultados coinciden con los que
aceptan esas tablas; las pruebas ocultas del capítulo usan una copia de su solución. Con el
capítulo, no antes, se escribe una prueba de contrato en `make unit-hoot`: carga la solución de
9-5-01 (y la de 9-5-05, con números y aplicación currificada) en Hoot y compara su forma normal con
la de `beta.ts` sobre los mismos términos (las tablas `beta` de 6.6 y 6.7 y las colecciones del
capítulo), para que la CI avise si uno de los dos cambia.

## Infraestructura que la Parte I necesita

- Bloques editables con **Ejecutar** (resultados `⇒ v` por cada forma) y, en los ejercicios,
  **Verificar** (pruebas ocultas, los mismos casos que verifica la CI).
- Chequeos automáticos:
  - Solo R5RS (`make parte-1`).
  - Pureza (`make pureza`): una lista de formas prohibidas y un solo cuerpo.
  - Cobertura del catálogo (`make catalogo`).
  - Valores `; ⇒` de los ejemplos y pruebas de las soluciones (`make test`).
  - Los mismos programas en Racket 9.0 con R5RS (`make racket`): toda diferencia con Hoot es un
    desvío registrado en [desvios-r5rs.md](desvios-r5rs.md).
- **Entorno de ejecución: Guile Hoot 0.9.0, fijado**
  ([comparativa-runtimes.md](comparativa-runtimes.md)):
  - Números exactos grandes y racionales.
  - Recursión de cola en espacio constante.
  - Recursión no final profunda.
  - Errores en castellano.
  - Detener: termina el Web Worker y lo vuelve a crear.
- **Biblioteca del curso**, precargada en cada bloque:
  - Pruebas: `probar`, `probar-aprox` y `probar-error`.
  - Primitivas que Hoot no trae: `sort` (estable), y `(aleatorio semilla n)`, un generador
    pseudoaleatorio puro que devuelve el par `(k . siguiente-semilla)`.
- **Estado:** la infraestructura está construida y `make check` la verifica; el `README.md` del
  repositorio describe las directivas de Markdown, la biblioteca y los objetivos de `make`.
- **Todos los ejercicios y ejemplos disponibles** para la Parte I entran en el curso:
  - **Fuentes:** los inventarios de [banco-de-ejercicios/](banco-de-ejercicios/), [L-99](l-99.md),
    el material de la FRSF ([cursos-anteriores.md](cursos-anteriores.md)), MacLennan, TSPL4 y
    Fixnum Days.
  - **Catálogo:** `catalogo-parte-1/capitulo-NN.md` asigna cada uno a un ítem del curso.
  - **Duplicados:** se funden en un ítem que acredita todas las fuentes.
  - **Lo que no es tema de la Parte I** se lista con el motivo y la parte a la que pasa.
- **Páginas por capítulo**:
  - **La portada** (`index.md`) tiene la introducción, los objetivos, el tiempo estimado, la lista
    de secciones y, al cerrar el capítulo, los ejercicios, el resumen y los temas que se retoman.
  - **El texto**, una página por sección (`seccion-N-M.md`, encadenadas con `prev`/`next`), tiene
    los ejemplos trabajados y un camino ★ de unos 13 a 15 ejercicios (en el capítulo 1, 31, en sus
    páginas de práctica), pensado para 10–12 h por semana.
  - **Una página de práctica por sección** (`practica-N-M.md`) reúne el resto de los ejercicios,
    ordenados por dificultad.
  - **Una página de soluciones por sección** (`soluciones-N-M.md`).
- **Formato de los archivos** (ver `README.md`, «Un ejemplo» y «Un ejercicio»):
  - **Ejemplos:** `ejemplos/capitulo-NN/N-M-<nombre>.scm`, con `; ⇒ v` después de cada forma.
  - **Ejercicios:** `ejercicios/capitulo-NN/N-M-KK-<nombre>.scm`, con tres secciones (`propuesto`,
    `solucion` y `pruebas`) y una cabecera `; fuentes:`. Las preguntas de «predecir el valor», de
    clasificación y de «escribir» van en tablas al final del archivo (`;;; contexto`,
    `;;; predecir`, `;;; clasificar`, `;;; escribir`), solas o después del código; la página las
    muestra con `::: predecir <id>`. La gramática está en `src/core/predict/predict-file.ts` y en
    el README.

## Decisiones

- **Tres referencias para cada ejemplo y cada ejercicio** (pedido del autor, 3/12/2026). Todo
  el código de la Parte I se compara entre Racket 9.0 con R5RS (`#lang r5rs` o `plt-r5rs`),
  Hoot 0.9.0 y el informe R5RS, para ver si obedece al informe.
  - **Qué se compara:** cada forma con `; ⇒` de un ejemplo, cada fila de una tabla (`predecir`,
    `escribir`), y la solución, las alternativas y las pruebas de cada ejercicio.
  - **Desvío:** un valor o un error distinto entre Racket y Hoot; un comportamiento que el
    informe deja sin especificar (como `eq?` entre procedimientos) o que depende de la
    implementación (complejos, exactitud de `sqrt`); o algo que contradice el informe.
  - **Todo desvío se informa:**
    - en el registro [desvios-r5rs.md](desvios-r5rs.md), con la forma, los dos valores y lo
      que dice el informe (sección);
    - en el texto de la página, cuando el estudiante lo puede ver, con los dos valores;
    - en el informe del agente que escribe la sección.
  - **Hecho (3/12/2026): `make racket`.** Corre en Hoot y en Racket 9.0 con R5RS cada programa
    de `make ejemplos` y `make ejercicios` y compara cada `; ⇒`, cada fila de las tablas y cada
    prueba de cada solución. Racket corre en Docker (`tools/node-racket/Dockerfile`), igual en
    la laptop y en la CI; entra en `make check` y en el flujo «Ejemplos».
  - **Cómo se registra:** la columna `Clave` de [desvios-r5rs.md](desvios-r5rs.md) nombra el
    tipo de desvío, con una regla en `src/core/deviations/rules.ts`, y «Dónde» lista los ids de
    los archivos. Una diferencia de un tipo conocido en un archivo no listado, o una que ninguna
    regla reconoce, hace fallar `make racket`, que imprime el id a agregar o la fila nueva. Cada
    sección corre `make racket e=N-M` (ver `.progreso/brief-seccion.md`).
  - **Sigue a mano:** lo que el informe deja sin especificar y en lo que los dos coinciden (`eq?`
    entre procedimientos), que no aparece como diferencia; su fila no tiene regla.
  - Racket 9.0 también está en esta laptop (Chocolatey), en `C:\Program Files\Racket\`
    (`Racket.exe`, `plt-r5rs.exe`), fuera del `PATH` de Git Bash, para probar una forma suelta.

- **«Predecir el valor» con interacción inmediata** (pedido del autor, 1/12/2026). El formato
  `(define respuesta-N ...)` con Verificar era confuso y poco legible.
  - **En la página:** cada pregunta es una fila con la expresión, una casilla y el resultado.
  - **Momento de la comprobación:** cada fila tiene un botón con un ícono, «Comprobar»; al
    hacer clic (o al apretar Enter en la casilla) el navegador evalúa la expresión en Hoot y la
    compara con la respuesta. Muestra ✓ o ✗ enseguida, sin el Verificar de todo el ejercicio.
  - **Tras un ✗:** se puede reintentar, y un botón «Ver el valor» por fila muestra el valor y deja
    la fila marcada como vista.
  - **Comparación:** la respuesta se escribe como la imprime el intérprete, más cinco palabras:
    `error`, `no-termina`, `procedimiento`, `promesa` (desde el capítulo 6) y `nada`.
  - **`sin-forma-normal` no es una palabra de respuesta** (capítulo 9, 15/12/2026): es el símbolo
    que devuelve el reductor del proyecto cuando el tope de pasos se agota. Una fila `predecir` cuyo
    valor es ese símbolo se responde `sin-forma-normal`, como cualquier símbolo que imprime el
    intérprete, y `no-termina` queda para un cálculo de Scheme que no termina.
  - **Respuestas fuera de la página:** el navegador las calcula, así que no viajan en el HTML.
  - **Clasificaciones** (¿expresión, definición o error?, ¿forma especial o procedimiento?): un
    menú por fila que se corrige al elegir. La respuesta viaja en la página, codificada.
  - **En el archivo:** se usa la notación de los ejemplos, `expresión ; ⇒ valor`. La integración
    continua comprueba cada valor contra Hoot.
  - **Una cuarta palabra, `nada`,** para una forma que no devuelve ningún valor (un `define`,
    `(if #f #f)`): 1-5-11 pregunta si un `define` da error.
  - **Filas «escribir»** (elección del autor, fase 2): para las preguntas que piden escribir una
    expresión (1-3-05, 1-4-11, 1-6-19). Cada fila tiene un pedido en prosa, una casilla y el botón
    Comprobar (o Enter). El navegador evalúa la expresión del estudiante después del contexto y
    compara su valor con el de la expresión de la solución, que viaja codificada, como las
    clasificaciones, porque el valor esperado se calcula en el navegador. Las restricciones de
    forma (solo `car` y `cdr`; solo `list`, `cons` y `append`) no se comprueban: la solución lo
    dice en un párrafo «Lo que Verificar no ve».
  - **Reglas de la Parte I en las filas** (decisión del autor):
    - una fila de clasificación no se ejecuta, así que se lee como un bloque `sin-ejecutar`;
    - una fila que espera `error` saltea solo la regla de nombres no definidos; las formas
      excluidas y la pureza se siguen aplicando;
    - una trampa que las reglas prohíben a propósito (1-7-18, `(cond (> 2 5) (+ 2 5) (* 2 5))`,
      un `begin` implícito) sigue siendo pregunta: una línea `; contraejemplo` antes de la fila la
      deja fuera de `make pureza` y `make parte-1`, como un `::: contraejemplo`, y su solución
      explica la trampa. Las filas que se ejecutan no quedan eximidas de la regla del cuerpo en
      general.
  - **Migración:** las preguntas en prosa pasan a menús de clasificación o a filas «escribir»;
    los pares (tipo valor) se separan en una fila de clasificación y una de predecir; los
    ejercicios mixtos conservan su parte de código con Verificar, con nombres descriptivos en
    lugar de `respuesta-N`, que no queda en ningún lugar del curso.

- **El capítulo 1 es una clase que se lee de una vez** (pedido del autor, 1/12/2026).
  - **Objetivo:** que el estudiante arranque conociendo todas las clases de S-expresiones que usa la
    Parte I, para que ningún capítulo posterior traiga sintaxis nueva.
  - **Páginas de sección (`seccion-1-M.md`):** solo texto, muchos ejemplos ejecutables (cada uno
    explicado), actividades y recuadros. No llevan `::: ejercicio`.
  - **Ejercicios:** todo ejercicio que pide escribir, cambiar o agregar código va a
    `practica-1-M.md`, también los de «predecir el valor». Primero los ★, bajo «★ Imprescindibles»,
    y después el resto por dificultad. Así se pueden saltear en la primera lectura.
  - **Enlaces:** cada sección del texto termina con un enlace a su página de práctica, y
    `## Ejercicios`, en `index.md`, lista los ★ de cada sección. Las soluciones siguen en `soluciones-1-M.md`.
  - **Alcance:** los capítulos 2 a 6 conservan los ★ en el texto.

- **Una página por sección** (pedido del autor, 1/12/2026). Cada sección del texto va en su propia
  página, `seccion-N-M.md`, e `index.md` queda como portada del capítulo. «Anterior» y «Siguiente»
  recorren el texto en orden (`prev`/`next` en el front matter), sin pasar por las páginas de
  práctica y de soluciones, que la barra lateral anida bajo cada sección.

- **Contraejemplos**: el capítulo 2 muestra dos bloques con `set!` (la cuadrática de 2.1 y un contador
  que cambia entre llamadas, en 2.3) para ver qué rompe la transparencia referencial. Son bloques **no ejecutables**, marcados
  como contraejemplo, y el chequeo de pureza los excluye por esa marca explícita.
- **Evaluación**: cuatro **proyectos integradores** (capítulos 7 a 10), publicados en el sitio con
  pruebas de Verificar. Se elige cualquiera de ellos, y el elegido se empieza en la semana 5.
- **Proyectos (capítulos 7 a 10)** (al planearlos, 15/12/2026):
  - **Presupuesto:** el núcleo, de 7 a 8 h, ocupa el lugar de la práctica sugerida de las semanas 5
    y 6; cada etapa optativa suma de 1 a 2 h; la práctica del capítulo queda fuera de las 11 h (ver
    «Presupuesto de tiempo por capítulo»).
  - **Roles:** un ★ es una etapa del proyecto (varias funciones, con Verificar), y hacer los ★ del
    núcleo es hacer el proyecto; la práctica son variaciones, otros dominios y ampliaciones; una
    etapa optativa no tiene ★, como la 3.10.
  - **Etapas encadenadas:** cada bloque es autocontenido, así que el `propuesto` de la etapa k trae,
    marcadas «de la etapa j, dada», las funciones anteriores que usa, en su versión de referencia:
    quien no terminó una etapa sigue igual, y quien prefiere la suya la pega encima.
  - **Datos:** tres o cuatro conjuntos por capítulo (mapas, bases, colecciones de términos,
    entornos); los ejemplos y los ★ usan los visibles, y uno o dos se definen solo en
    `;;; pruebas`, para que ninguna solución dependa de los datos que ve.
  - **Prueba por propiedad (`PP`):** donde el resultado no es único o el valor exacto no es lo que
    se pide, las pruebas ocultas definen una solución de referencia (la fuerza bruta de 7.3, la
    consulta escrita a mano de 8.2, la α-equivalencia de 6-4-21) y comparan con ella, o comprueban
    una propiedad del resultado (un camino del mapa, filas como conjunto, ida y vuelta de un lector,
    una derivada evaluada en varios puntos). No necesita herramienta: es Scheme en `;;; pruebas`.
    Se suma a los formatos de `cursos-anteriores.md`, sección 3.
  - **Errores como símbolos** (capítulo 10, y las bases del 8: `esquemas-distintos`,
    `columna-inexistente`): un error del lenguaje del proyecto es un valor, un símbolo que nombra el
    error (`variable-no-definida`, `operador-desconocido`, `division-por-cero`,
    `expresion-mal-formada`, `no-es-booleano`, `no-es-numero`, `sintaxis`, `no-es-procedimiento`,
    `cantidad-de-argumentos`), que cada caso propaga. Como los valores son números, booleanos y (en
    10.6) clausuras etiquetadas, `error?` es `symbol?`, y por eso las palabras de 61A-H5.11 son
    cadenas. Se prueban con `probar` contra el símbolo, nunca con `probar-error`.
  - **Fuentes ya catalogadas** en los capítulos 1 a 6 se citan con «véase» en las notas, sin
    volver a acreditarlas.
- **Semana 6**: tiene una sobrecarga, porque solo la sección 6.8 trae 88 demostraciones de MacLennan.
  - **Proyecto:** empieza en la semana 5.
  - **Demostraciones de la 6.8:** a lo sumo una docena son ★ y el resto va a la página de práctica.
- **Sexta semana**: el programa de UTN incluye evaluación diferida y listas infinitas, cálculo lambda
  y prueba por inducción. Se agregan como capítulo 6 en lugar de comprimirlos en las cinco semanas
  previas o dejarlos para la Parte III.
- **Nombres**: las funciones que escriben los estudiantes van en castellano, y las primitivas de
  R5RS conservan su nombre. Así no chocan con `filter` u otras que el entorno de ejecución traiga de
  R7RS o SRFI-1.
  - **Por el resultado:** cada función se nombra por lo que devuelve, con un sustantivo o un
    participio, y no con una orden. Por ejemplo, `(- x)` se llama `negado`; también `largo`,
    `reversa`, `sin-duplicados`, `aplanada`. Los predicados terminan en `?`: `pertenece?`,
    `prefijo?`.
  - **Funciones conocidas o estándar** (y formas especiales): llevan la traducción de su nombre en
    inglés, como `filtrar` (*filter*), `plegar` (*fold*) y `componer` (*compose*).
- **Árbol vacío**: la sección 4.2 muestra primero `'()` y `'nil`, después la abstracción con
  constructores y selectores, y desde ahí cada ejemplo usa la notación que mejor le cuadra.
- **Notación lambda**: el texto usa la de la cátedra:
  - la abstracción va sin paréntesis, `λx.M`;
  - la aplicación siempre va entre paréntesis, `(M N)`;
  - la sustitución se escribe `[N/x]M`.

  En Scheme, los términos son listas, `(λ x M)` y `(M N)`, y una función las traduce de ida y de
  vuelta a la notación de la cátedra. La notación de MacLennan se menciona una vez. En el texto,
  los términos y las reducciones se escriben con KaTeX: `$\lambda x.M$`, `$(M\,N)$`, `$[N/x]M$`,
  `$\to_\beta$`.
- **Licencia**: todos los enunciados se escriben de nuevo, con otros datos, y se acredita la fuente
  por su identificador. Así el sitio entero queda bajo la licencia MIT.
  - **Excepción deliberada, el mapa de Rumania** (decisión del autor, 15/12/2026): todos los mapas
    del capítulo 7 son el de carreteras de Rumania de Russell y Norvig, *Artificial Intelligence: A
    Modern Approach* (cap. 3), con las 20 ciudades y las distancias de `romania_map` de aima-python
    (licencia MIT), tal cual, para que el estudiante lo compare con el libro; las ciudades van en
    minúscula y kebab-case (`arad`, `rimnicu-vilcea`, `bucharest`). El mapa es un dato fáctico, no
    un enunciado: se copia y se acredita (id `AIMA-3-rumania`, banco
    [aima.md](banco-de-ejercicios/aima.md)) en cada página que lo usa. Los kilómetros de tierra de
    cada ruta, que AIMA no trae, son datos del curso, y el texto lo dice. Los grafos chicos son
    submapas de Rumania; las distancias en línea recta a Bucarest solo aparecen como dato de una
    práctica optativa (7-4-04), sin A* ni etapa nueva.
- **Soluciones guiadas**: las páginas de soluciones siguen el modelo de los ejercicios resueltos de
  `programacion-drracket` ([inventario](banco-de-ejercicios/ejercicios-resueltos.md)).
  - **Ejemplos primero:** se parte de llamadas concretas con su valor.
  - **Casos según los datos:** los casos salen de la forma de los datos y se enuncian en prosa
    antes del código.
  - **Diseño recursivo en cuatro pasos:**
    1. un ejemplo concreto y su resultado;
    2. la estructura recursiva (cabeza y cola);
    3. el resultado sobre la cola, calculado a mano y aceptado como dado;
    4. cómo combinar la cabeza con ese resultado.
  - **El código crece de a poco:** primero el caso recursivo, que se ejecuta y falla (`car` de
    `'()`); después la guarda o el caso base. Los ejemplos se vuelven a probar en cada paso.
  - **Ambigüedades del enunciado:** se señalan y se resuelven sus variantes (¿la lista vacía se
    invierte, o es un error?).
  - **Otras soluciones:** al final, alternativas más avanzadas, cada una con las mismas pruebas.
    - Una fórmula booleana con `and`/`or`.
    - Un acumulador con recursión de cola y un auxiliar que lo «ceba».
    - Auxiliares ocultos con `define` interno o `letrec`, como el «donde» de la matemática.
    - Resolver primero una variante y derivar el original de ella.
    - Desde el capítulo 5, orden superior, comparando cuánto evalúa cada versión.
    - La diferencia entre programa y proceso.
    - La primitiva de R5RS que hace lo mismo.
  - **Referencias cruzadas:** se compara con ejercicios relacionados.
- **Macros**: se decide más adelante (no entran en la Parte I).
- **Destino**: la unidad de programación funcional de **Paradigmas de Programación** (UTN). Esa
  materia usa Scheme casi siempre, pero algunas facultades o años usan Haskell, Miranda o ML. La
  Parte I sigue en Scheme y agrega **recuadros "La misma idea en Haskell / ML"** (código no
  ejecutable), más los temas que esos lenguajes destacan: orden de evaluación y evaluación perezosa
  con `delay`/`force`, firmas de tipos en los contratos, análisis por casos al estilo de la
  coincidencia de patrones. Dónde va cada tema se ajusta contra el programa de la materia
  ([utn-paradigmas-programa.md](utn-paradigmas-programa.md)).

## Formatos pendientes de construir

Aprobados el 2/12/2026 para el capítulo 2. Salvo la demostración guiada, que la 6.8 armó con las
filas que ya existen, siguen **sin herramienta**; mientras tanto, los ítems correspondientes se
escriben como ejercicios de código corrientes o en prosa.

- **`;;; trazar`:** una tabla de pasos de una traza de sustitución que el estudiante completa y
  Verificar comprueba paso a paso (11 ítems de traza, 2.6).
- **Demostración guiada (`DG`):** hecha en la 6.8 (15/12/2026, `070651a`) sin herramienta nueva,
  con las filas que ya existen: contexto con testigos, `clasificar` de las justificaciones con «no
  vale», `escribir` de los huecos y una fila `predecir` que prueba la propiedad en muchas entradas
  (el formato, en «Decisiones pendientes de confirmar», Capítulo 6). Los 7 ítems de 2.7, escritos
  antes, quedan como estaban.
- **Herramienta de mutantes** («encontrar la mutación»): no se construye; `2-8-05` y `2-8-11` son
  ejercicios corrientes.
- **Formato 17, la posición de cola** (sección 3.7, 4/12/2026): Verificar comprueba los valores,
  pero no si la llamada recursiva está en posición de cola. Una prueba con una lista grande no la
  distingue, porque el intérprete del sitio y Racket corren sin error una recursión que no es de cola
  de un millón de niveles. Mientras no haya una regla `;;; forma` (la propuesta del formato 16), las
  soluciones lo dicen en «Lo que Verificar no ve».

## Decisiones pendientes de confirmar

Todas son **valores por omisión** adoptados el 2/12/2026 al conciliar los catálogos de los capítulos
2 a 6; el autor las puede vetar. Los detalles están en cada borrador; los de los capítulos 2, 3 y 4,
cuyos catálogos ya se cerraron, están solo aquí.

- **Capítulo 2:**
  - las firmas se escriben como datos, en filas `;;; escribir` con la notación fija
    `'((numero numero) -> booleano)`, comparación literal. **Confirmado por el autor
    (3/12/2026):** un argumento va solo y varios van entre paréntesis (`'(numero -> numero)`,
    `'((numero numero) -> booleano)`, `'(((a b) -> c) -> ((b a) -> c))`); un tipo compuesto
    como `(lista-de numero)` o `(par-de t u)` se lee como un solo argumento;
  - **decisión del autor (3/12/2026):** el nombre de una función misteriosa se elige de un menú
    `;;; clasificar`, no se escribe, para no adivinar la palabra exacta; las firmas siguen en
    `;;; escribir`;
  - **decisión del autor (3/12/2026):** DP-Q6.1-4 (orden de las cláusulas) pasa de 2-3-01 a
    2-5-15;
  - solo dos bloques con `set!` (la cuadrática de 2.1 y el contador de 2.3);
  - `2-4-estado-explicito`, sin fuente, adelanta `aleatorio` de 3.7 a 2.4;
  - `CHI-C1-1` queda en 2.3 (dificultad 3);
  - el orden 2.1–2.8 se mantiene (firma en 2.4, resto del contrato en 2.8);
  - los trece duplicados de 1.8 vuelven a 1.8 y suman fuentes allí.
- **Capítulo 3:** 3.7 y 3.10 como arriba; `TEC-EX-15,17` se renombró `TEC-EX-15+17`; el proyecto
  Bignum (`CS017-F07-Proy-Bignum`, `CS017-F17-Proy-Bignum`, que el capítulo 6 mandaba aquí) es el ítem
  `3-4-32`. Al escribir la 3.7 (4/12/2026):
  - `3-7-23` se titula «Multiplicar sumando» en la página (un `*` en el título de una directiva se
    lee como Markdown); el catálogo conserva «Multiplicar sin `*`»;
  - `3-7-42` a `3-7-46` (banco DP) tienen una versión pura propia: las preguntas de una búsqueda
    binaria, un racional escrito con d decimales, un entero con signo leído de una lista de
    caracteres, los prefijos `#b #o #d #x #e #i`, y una línea con una tecla de borrar;
  - `3-7-28` prueba la serie de Leibniz con cota 1e-5 (1e-6 tarda demasiado en el sitio);
  - DP-5.1-3 y DP-5.1-4 quedan en `3-7-29` (traza de `sucesores`); también cabrían en `3-7-10`.
- **Capítulo 4:**
  - la altura de un nodo solo es 0 y la del árbol vacío −1;
  - los árboles rojinegros (`4-3-12`) quedan como práctica de dificultad 3;
  - el árbol n-ario es siempre `(valor hijo …)`, con la hoja `(a)`;
  - XML y JSON quedan en la práctica de 4.5;
  - `NAV-13.2` queda en la Parte II;
  - las variables de 4.6 se evalúan por sustitución (el entorno es del capítulo 10);
  - los 13 ★ se mantienen, con `4-7-03` como candidato a pasar a práctica.
  - **Al escribir las secciones** (6 y 7/12/2026; desde la 4.4, modo autónomo, sin consulta):
    - 4.1: los ids 4-1-01 y 4-1-02 siguen el catálogo aunque el texto presenta antes el 02;
      `periodo` (4-1-47) y `anio` (4-1-05) quedan como nombres distintos del año;
    - 4.2: `neato` con posiciones fijas en 4-2-21 y 4-2-22; «balanceado» (4-2-13) es que las
      alturas de los hijos difieren a lo sumo en 1 en cada nodo (el escaneo de la fuente no se
      leía); la parte C211 de 4-2-15 y todo 4-2-19 salen de la descripción del banco (las páginas
      no cargaban); 4-2-04, 4-2-10 y 4-2-18 con partes agregadas; 4-2-26 compara con `=`; el
      archivo de 4-2-09 conserva `mas` en el nombre;
    - 4.3: lectura de unos 30 min contra 25; `insertado` no guarda repetidos y el ordenamiento se
      llama `ordenada-sin-repetidos`; los repetidos van a la derecha en 4-3-08 y a cualquier lado
      en 4-3-06; pruebas con el símbolo `no-mirar` en ramas que no deben recorrerse (4-3-08,
      4-3-10); 4-3-12 con balanceo puro al estilo Okasaki; 4-3-06 con libros latinoamericanos
      reales; DP-Q7.1-7 pasó de 4-3-01 a 4-7-05 (banco corregido);
    - 4.4: lectura de unos 38 min contra 35; cada función n-aria es un par con sufijos `-nario` y
      `-bosque`; el campo de tamaño se llama `bytes`; 4-4-13 pone al hijo único a la izquierda
      (como 61A); en 4-4-23 una hoja «supera a sus hijos» si su valor es mayor que 0; en 4-4-20 un
      prefijo de una palabra del lenguaje no es palabra; la persona de la guía es `abonado`;
      4-4-28 sale de la descripción del banco (la fuente no se leía).
    - 4.5: `atomo?` de 1.6 cuenta `'()` como átomo, así que `(aplanada '(sol () mar))` ⇒
      `(sol () mar)` (TLS y PDR-RES-011 lo descartan; el texto lo dice); 4-5-15 da
      `primer-atomo` y pide `primera-hoja`; `iguales?` reusa el nombre de 3-6-03; sufijos
      `-profunda` donde chocaría con una función plana del capítulo 3; `profundidad` solo recibe
      listas; XML como `(nombre ((atributo "valor") …) contenido …)` y JSON como `(arreglo …)` y
      `(objeto (nombre . valor) …)`, sin `null`.
    - 4.6: dar valores a las variables sustituyendo en la fórmula con `sustituida` (de 4.5) queda
      lejos del proyecto del capítulo 10; la infija con paréntesis usa los caracteres `#\(` y
      `#\)`; los paréntesis «mínimos» de 4-6-12 conservan la forma del árbol (`1 + (2 + 3)`); la
      potencia es `^`; 4-6-10 se llama `frecuencias-de-identificadores`; 4-6-14 deja afuera el
      tipo «palabra» de Logo; 4-6-15 usa el literal `(conjunto …)` y el universo 0..99. El
      coordinador corrigió dos referencias viejas: `seccion-1-9.md` (`sort` se usa primero en
      3.6, no en 4.6) y `soluciones-3-9.md` (solo el capítulo 10 guarda variables en un
      entorno).
    - 4.7: la lista de adyacencia es una tabla de 3.9, `(nodo vecino …)`; la forma de L-99 y de
      la guía, `(nodo (vecinos))`, se muestra como variación (`cadr`); lectura de unos 45 min
      contra 40; en 4-7-06 los ciclos de un grafo no dirigido incluyen ir y volver por la misma
      arista y cada ciclo aparece en los dos sentidos (como L-99); en 4-7-02 un grafo sin nodos
      es conexo; 4-7-04 es una tabla `predecir`; la falla del Formato 7 de 4-7-07 es propia (no
      se tuvo el texto de FT98-PS6-T2); 4-7-03 llama `actividades` a la `lista-actividades` del
      parcial.
    - Cierre (7/12/2026): la semana 4 queda en unas 12 h, en el borde de 11 h ± 1, con los 13 ★
      (4-7-03, el ★ más largo, sigue como ★); se aceptan las lecturas más largas de 4.3 y 4.4; en
      la portada los ★ de 4.1 van en el orden de la página (4-1-02 primero).
- **Capítulo 5:** los nombres de las funciones tal como los traen los ítems del borrador
  (`mapeo-aplanado`, `insert-g` y los demás); P58 y P84 pasan de ★ a práctica; P83, P85 y P94 pasan
  de 5.8 a 5.9 (la tabla de `l-99.md` queda con 2 ★: P28 y P48).
  - **Al escribir las secciones** (desde el 7/12/2026, modo autónomo, sin consulta):
    - 5.1: `antepuesto-a-cada-una` (el nombre de 3-6-20) en lugar de `antepuesto-a-cada`; la
      notación de firma `(-> a)` para un procedimiento sin argumentos (5-1-19), a agregar en
      «Firmas» al cerrar el capítulo; la fila `(lambda x)` mal formada de una tabla
      `;;; clasificar` va marcada `; contraejemplo`, porque `make pureza` la rechaza; DP-2.2-3
      repite ML-6.3 y queda acreditada en 5-1-11; 5-1-26 (Monte Carlo) corre 1000–1500 pruebas
      (unos 7 s en Hoot con el arranque de Docker), a revisar a mano si Verificar se siente lento;
      `5-1-de-cuadrados-a-map` usa `cuadrados`, `mitades` y `sucesores` de 3.5 (no existe
      `duplicar-todos`) y `length` en lugar del seno de MacLennan, para que los valores sean
      exactos.
    - 5.2: `copias-juntadas` (por `juntar-copias`) y `acumulado` (por el `combina` de la
      cátedra); tipos nuevos `natural-positivo` y `(o-falso t)` en «Firmas»; 5-2-23 escribe
      `filtrar` y `primero-que-cumple` antes de la 5.4, que la cita; lectura de 35–40 min contra
      35; nombres que evitan choques: `mapeado-por-niveles`, `agrupamientos`, `e-por-la-serie`,
      `primero-o-defecto`, `tabulada`; 5-2-14 muestra el desvío conocido `precision-inexacta`
      (`exp`), fuera de las pruebas.
    - 5.3: las fábricas de predicados van sin `?` (`mayor-que`, `igual-a`, como `al-menos-temas`
      de 5-1-08); `currificar`, `descurrificar` y `voltear` en infinitivo, como `filtrar`; el
      ordenamiento del ejemplo es `ordenada-por-mezcla-segun` (no `ordenada-segun`, demasiado
      cerca de `ordenada-segun?` de 5-3-11), y la fila 5-8-25 del borrador pasa a ese nombre; el
      `selecciona` de FRSF es `quienes-hacen`; el dilema del prisionero usa `coopera`/`traiciona`
      (como 3-2-18) y la historia con la jugada más reciente primero, a seguir en 5-4-11, 5-5-12 y
      5-6-21; FT98-PS2-C9 es `merge2` (recorrido paralelo), no una fusión ordenada, y su fila del
      banco `mit-6001.md` se corrigió; `k-curry` (una macro) es `parcialmente-aplicada`, sin macro;
      5-3-13 suma dos filas `clasificar`.
    - 5.4: el `partir` de la cátedra es `particion` (el nombre de 3-5-32), y conserva los valores
      iguales al pivote, a diferencia de la cátedra; ST98-Q1-7 (5-4-16) cubre las dos lecturas
      (si un empaque respeta la capacidad, y por qué la prueba recibe el objeto); 5-4-13 usa un
      rango de salarios en lugar de edades, para reusar el registro de 4-1-07; la estrategia de
      tres jugadores para 5-5-12 es `(mias suyas-1 suyas-2) -> jugada`, y con semilla
      `(mias suyas-1 suyas-2 semilla) -> (jugada . semilla)`; la práctica tiene 22 ítems (5-4-23
      incluido), no 21; `nodos-que-cumplen` y `balanceado-en-altura?` evitan choques de nombres;
      las preguntas grandes de L-99 (15 y 57 nodos) se responden en las soluciones, sin prueba,
      porque pasan de 5 s en Hoot.
    - 5.5: los nombres de la FRSF que son órdenes pasan a nombrar el valor (`mapeo-encadenado`,
      `filtro-de-todos`, `aplicada-en`, `mapeos-sucesivos`), y el enunciado cita el original; la
      construcción devuelve una lista, no un par, y el producto directo trabaja sobre listas de
      dos elementos (la diagonal es `(x x)`); lectura de unos 27 min contra 25; 5-5-32 (tipos de
      combinadores) queda en 5.5, con tablas y derivaciones en KaTeX; nombres que evitan choques:
      `valores-en`, `par-diagonal`, `en-negativo`, `a-escala`, `aplicacion-a`,
      `selector-del-valor`; el empleado de 4.1 no tiene algunos campos: 5-5-06 usa una lista de
      `bajas`, 5-5-18 horas > 160, 5-5-19 el `valor-de` de 3.9; 5-5-30 corrige la regla de la
      fuente (el producto de las pilas debe ser 48, no la suma 11).
    - 5.6: el `acumular` de la cátedra (el *accumulate* de SICP; `plegar-derecha` currificado) se
      llama `acumula`, por pedido del autor (8/12/2026), y el texto cita el nombre de la cátedra;
      `componer-funciones` es `compuesta` y `reduceIz` es `reduccion-izquierda` (el archivo conserva
      `5-6-02-reduce-iz.scm`); el bloque de Standard ML del recuadro usa la cerca `ocaml`, porque
      Shiki no tiene gramática de SML; el ejemplo de registros usa `area` en lugar de `puesto`, para no poner cargos con género en los
      datos; Q2 (6.001 sp05, el PDF no da texto) y C211-24-lab15a (las páginas no responden) se
      escribieron desde las filas del banco (5-6-18, 5-6-19 y 5-6-31), a revisar si las fuentes
      vuelven; los nombres del curso reemplazan a los del catálogo (`largo`, `reversa`,
      `intervalo`, `suma`, `producto`).
    - 5.7: `map-condicional` es `mapeo-condicional` (el archivo conserva su nombre); los conjuntos
      como predicados reusan la interfaz de 3.8 (`pertenece?`, `agregado`, `union`,
      `interseccion`, `diferencia`) más `complemento` de 5-5-08, con otra representación, como en
      4.1; las figuras usan los puntos de 4.1 y predicados de un argumento (HtDP usa x e y); un
      mensaje desconocido o un índice fuera de rango devuelven un símbolo, no un error; nombres
      que evitan choques: `predicado-ampliado`, `conteo-*`, `conjunto-de-pares`; el conjunto de
      Russell no aparece en ninguna prueba (bloque `sin-ejecutar` y filas `no-termina` de 5-7-15,
      que tarda unos 70 s en verificarse sola); la solución de 5-7-17 muestra a propósito un
      `probar` que falla, y 5-7-16 una prueba con un largo falso, las dos explicadas.
    - 5.8: `construir-lista n f` conserva el orden de 5-6-03 (5-8-02), aunque el capítulo suele
      poner la función primero; `mapeo` se currifica solo en el ejemplo `5-8-map-como-ecuacion`
      (sin el `lambda` que lo envuelve no termina en orden aplicativo; esa versión va en un bloque
      `sin-ejecutar`); 5-8-22 (programar por ejemplos, sin la consigna original) toma un patrón
      como plantilla de posiciones, o dos copias de una unidad, terminado en el símbolo `etc`;
      lectura de unos 23 min contra 20; el colector de 5-8-19 va último, como en *The Little
      Schemer* y 5-1-19; Newton solo con polinomios, para que Hoot y Racket den los mismos
      dígitos; nombres que difieren del catálogo: `valor-posfijo`, `reescrita`,
      `reescrita-n-veces`, `sin-repetidos`, `peso-del-arbol`, `integrante`; COMP210, C311 y C211
      (archive.org no responde) se escribieron desde las filas del banco.
    - 5.9: la mochila reusa `argumento-maximo` (de la tabla de 5-2-08) en lugar del `mejor-de` del
      catálogo, y muestra primero la lista de éxitos (`cajas-posibles`) y después `mejor-caja`; una
      colocación de reinas pone adelante la última columna (como SICP); la cuenta de colocaciones
      por columna del ejemplo usa 6×6, para que corra en un segundo en Hoot; las pruebas del ★
      5-9-01 comparan como conjuntos (largo y `member`), y la versión por inserción de 3-6-45 queda
      como alternativa; la programación dinámica de *Concrete Abstractions* se nombra como fuera de
      la Parte I (necesita una tabla que se modifica); la clase C211-24-Lec27 se cita sin enlace
      (su contenido no se verificó); lectura de unos 28 min contra 25. De la práctica: una casilla
      es `(columna . fila)` desde 1 (5-9-02, 03, 13, 18); en 5-9-07, con el surtido propio aparecen
      cuatro bombones en cajas óptimas (la menta, solo a 7 g), no tres como en CA-12.10, y la tabla
      clasifica en tres grupos; `cardinal` por «tamaño» (5-9-04); un reconocedor es
      `(lista-de a) -> (lista-de (lista-de a))` y el de un símbolo se llama `terminal` (5-9-30,
      copiado en 5-9-15 a 5-9-33); la barra de una ruta es el símbolo `/` (5-9-16); 5-9-31 lleva
      tres filas `no-termina` (unos 5 s cada una al verificarse); el acertijo aritmético usa la
      prefija de 4.6 (5-9-35); nombres que evitan choques: `grafo-arbol?`, `grado-en-aristas`,
      `crea-cursada`,
      `estados-siguientes`, `lugares`, `numeral`; los árboles de L-99 P92 (imágenes) se reemplazan
      por datos propios; 5-9-25 generaliza 4-7-13 a n y bote b; los tamaños grandes (8×8, sudoku con
      muchas vacías, nonograma de 10×10, triángulo de 15) van en las soluciones, sin prueba; la
      prueba más lenta tarda 259 ms en Hoot; FA02 (5-9-08) se escribió desde la fila del banco.
    - Cierre (8/12/2026): la lectura de 5.1, 5.3 y 5.6, que sus notas no dan, se estima por las
      palabras de la página (30, 30 y 33 min), y la 5.2 toma 38 min de su rango de 35–40: la semana
      queda en 4 h 21 de lectura y unas 11 h 35, más el comienzo del proyecto; los nueve recorridos
      sugeridos de la práctica (una hora cada uno) suman unas 9 h, y la portada sugiere empezar por
      los de 5.3 a 5.6, en las que se apoyan los proyectos; `## Proyectos` va entre `## Secciones` y
      `## Ejercicios`, sin enlaces a los capítulos 7 a 10; las subsecciones «Lo que viene» de las
      secciones quedan sin palabras clave del asistente, como los resúmenes; «Firmas» gana
      `(t o u)` (con `(corrida o atomo)` y la firma de 5-9-22) y `(-> t)`, que la 5.1 había dejado
      para el cierre; UCO13-P3-E12 (devolver |f(x) − g(x)|), que ninguna fila del borrador tenía,
      se acredita en 5-5-16 (funciones elevadas), sin una parte propia; dos títulos de
      `practica-5-5.md` recuperan la tilde («posición», 5-5-26 y 5-5-31).
- **Capítulo 6:**
  - `promesa` es una quinta palabra de respuesta, como `procedimiento`; las filas piden
    `(primeros n f)`, nunca un flujo entero. **Hecha (9/12/2026, rama `feat/predecir-promesa`,
    notas `.progreso/herramienta-promesa.md`):** una fila cuyo valor entero es una promesa se
    responde `promesa`, forzada o no (Hoot escribe `#<<promise>>` y Racket `#<promise>`, y ninguno
    distingue una forzada); responder `#<promise>` da la pista «Una promesa se responde con la
    palabra promesa.»; una promesa dentro de una lista, como `(1 . #<<promise>>)`, es parte del
    valor y no tiene respuesta escribible, igual que un procedimiento dentro de una lista, así que
    `make ejercicios` rechaza esa fila; `make racket` escribe toda promesa `#<promise>` antes de
    comparar;
  - un término se compara con el esperado hasta el renombre de variables (α-equivalencia), con una
    marca por tabla; la casilla escribe `λ` con un botón o convirtiendo `\`. **Hecha (10/12/2026,
    ampliada con β por el autor, rama `feat/predecir-terminos`, notas
    `.progreso/herramienta-terminos.md`):** `; comparar: alfa` (salvo renombre) y
    `; comparar: beta` (formas normales β α-equivalentes, orden normal, sustitución sin captura con
    nombres nuevos `y1`, `y2`, …), antes de la primera fila de una tabla `predecir` o `escribir`
    (en `clasificar` es un error); límites de 1000 pasos y 2000 nodos (`MAX_STEPS`, `MAX_SIZE` de
    `src/core/predict/beta.ts`), y un término que llega al límite da ✗ con pista, salvo que los dos
    sean α-equivalentes tal como están escritos; los números son constantes; una lista de tres o
    más elementos que no empieza con `λ` es una aplicación currificada; solo `λ` liga, no `lambda`;
    lo que no es un término se compara como dato, nunca da error; `make ejercicios` sigue pidiendo
    el `⇒` exacto y, en una tabla `beta`, avisa si un término esperado no llega a una forma normal;
    `\` se convierte en las casillas de una tabla marcada, y el editor escribe `λ` con
    Ctrl+\ (Cmd+\ en Mac), la tecla de DrRacket. **Ampliada (14/12/2026, pedido del autor):**
    Ctrl+\ no llega con una distribución que pide AltGr para `\` (la latinoamericana en
    Windows: CodeMirror ve Ctrl+Alt+`\`), así que un bloque cuyo código tiene `λ` es un
    `EjecutorTerminos.vue`, construido sobre `EjecutorScheme.vue` (una ranura `botones` y una
    prop `extensiones`): suma un botón `λ` junto a Ejecutar, y en su editor `\` escribe `λ`,
    salvo en un carácter, en una cadena o en un comentario (`src/core/sexp/backslash.ts`); lo
    pegado conserva sus barras; los demás bloques no cambian; η y δ quedan para cuando una sección los
    necesite; los escenarios BDD de las tablas de términos, escritos con `@todo` contra la ★
    6-4-03 y la 6-6-09 en `tests/bdd/predecir.feature`, quedaron activos al escribir esas secciones
    (`673402f`, `98857c0`);
  - solo 2 ★ en 6.8 (30 min; la semana suma 15 ★ y 3 h 20), contra «a lo sumo una docena»; las otras
    47 demostraciones van a la práctica;
  - el evaluador `scheme-1` va al capítulo 9, no al 10 (evalúa por sustitución);
  - Bignum al capítulo 3 y el quine a la Parte III;
  - Fibonacci sin memoria se muestra en el texto, no con una fila `no-termina`;
  - nombres de los flujos: `cabeza`, `cola`, `primeros`, `elemento`, `mapa-flujo`, `filtrar-flujo`,
    `sumar-flujos`, `iterado` (los proyectos 7 y 8 los usan).
  - **Al escribir las secciones** (desde el 9/12/2026, modo autónomo, sin consulta):
    - 6.1: la cuenta de evaluaciones de `6-1-dos-ordenes` es pura (el orden normal se simula con
      procedimientos sin argumentos que devuelven `(valor . 1)`), y la llamada del texto,
      `(cuadrado (primero (+ 2 3) (* 4 6)))`, muestra a la vez el trabajo repetido y el ahorrado; las
      trazas van en una tabla de dos columnas en lugar del DOT del árbol (el catálogo admite las
      dos); la evaluación por necesidad se nombra en 6.1 (la sección 2.6 la prometía allí) y se
      remite a 6.2; el caso de `6-1-bot` que no termina va en el texto como bloque que se corta con
      Detener, como en 1.8, no como fila; los errores hacen el papel de ⊥ en
      `6-1-formas-especiales`, para que se pueda ejecutar; el menú de orden normal de 6-1-01 tiene
      la opción `⊥ (no termina)`; la pregunta «¿conviene?» de CA-10.34 se responde en la solución de
      6-1-02, con un `si-demorado` que anticipa 6.2; en 6-1-03, el `and` de Pascal es «no lo
      especifica» (la norma ISO 7185 deja a la implementación si se calculan los dos operandos),
      aunque MacLennan lo trata como estricto; en 6-1-07 las filas con `random` son cadenas;
      6-1-08 usa `(ackermann 4 2)` para `no-termina` (A(4,1) termina en Racket en decenas de
      segundos); cinco filas `no-termina` en la sección; `nuevo-si`, `empieza-con?`,
      `intercambiada` y `mayor-que-si-misma` son nombres nuevos; lectura de unos 28 min contra 25.
    - 6.2: la memoria de una promesa no se puede contar como valor en un programa puro (un
      contador dentro del valor da lo mismo con promesas que sin ellas), así que el costo de
      Fibonacci se muestra con cuentas derivadas del código ($T(k) = T(k-1) + T(k-2) + 1$ sumas
      para producir el par k sin memoria; filas `escribir` de 6-2-04 y una tabla del texto) y con un
      bloque del texto que tarda unos 10 s (el elemento 30 sin memoria), sin filas `no-termina`;
      6-2-04 da los números de Fibonacci menos uno, no los números mismos, por cómo recorre el
      código; `cola`, `elemento`, `primeros`, `mapa-flujo` y `sumar-flujos` se definen en los
      ejemplos con los nombres de 6.3, y `car` hace de `cabeza`; las versiones sin memoria llevan el
      sufijo `-sin-memoria`; las formas cuyo valor es una promesa van sin `; ⇒`; la versión ansiosa
      de los naturales es un bloque del texto (Hoot la corta al agotar la pila, con un error interno),
      no una fila; la ecuación de `mapeo` de 5.8 corre con `(delay (mapeo f))`, en un bloque del
      texto; `si-diferido` (6-2-03) recibe también la condición envuelta, como la llamada por nombre
      de TSPL 12.7.5, a diferencia del `si-demorado` de la solución de 6-1-02; la metáfora del
      recuadro Haskell es un turnero; lectura de unos 30 min contra 25.
    - 6.3: por pedido del autor, tres ejemplos más: `6-3-factoriales` (el flujo que se multiplica
      por los naturales desde 1, con las fuentes de factoriales del ★ 6-3-02), `6-3-turnos` (un
      turnero de guardias, sin números: `ciclo` y `emparejar-flujos`) y `6-3-ackermann` (un flujo de
      filas); el ★ 6-3-02 cambia los factoriales por los dobles factoriales. Se agrega
      `6-3-primera-solucion` (las reinas de 5.9 con un flujo de éxitos que termina en `'()`), para
      cumplir la promesa de 5.9; con Ackermann va en «Para ir más lejos», fuera del tiempo de
      lectura. `filtrar-flujo` no está en el texto: lo escribe 6-3-07, y el texto usa filtros
      concretos (`de-fin-de-semana`, `sin-multiplos`) y una búsqueda concreta
      (`dia-del-primer-domingo`), que 6-3-07 y el ★ 6-3-01 generalizan; la búsqueda general es
      `primero-en-flujo` (no `primero-que-cumple`, que es de listas en 5-2-23); `primeros-mientras`
      es el `takeWhile` prometido. Las combinaciones de flujos van en infinitivo con sufijo, como
      `sumar-flujos`: `multiplicar-flujos`, `emparejar-flujos`, `filtrar-flujo`, `escalar-flujo`,
      `combinar-flujos`, `intercalar-flujos`, `mezclar-flujos`. `primeros` (la de 6.2) calcula
      `(cola s)` antes de llamarse con 0, y arma un par de más: `(primeros 2 s)` da error si la
      posición 2 falla; el texto lo muestra. Las secuencias como funciones cuentan desde 0
      (MacLennan, desde 1). El recuadro Haskell va al final de la página, uno solo. Las cuentas de
      las reinas (904 llamadas a `segura?` contra 15 720) se contaron fuera del curso. Lectura de
      unos 45 min contra 40, más unos 12 min optativos. Las firmas usan `(flujo-de t)` y
      `(promesa-de t)`, a agregar en «Firmas» de `docs/notacion.md` al cerrar el capítulo.
    - 6.4: la función que escribe un término en la notación de la cátedra se llama
      `texto-del-termino` (el catálogo decía `a-catedra`, con «catedra» sin tilde y en forma de
      orden); la interfaz de los términos, que fija 6-4-06, sigue a `abstraccion?` y `parametro-de`
      de 1-9-05: `variable?`, `aplicacion?`, `cuerpo-de`, `operador-de`, `operando-de`,
      `crea-abstraccion`, `crea-aplicacion`, `termino?`; ningún símbolo de un término lleva
      mayúsculas (R5RS no las distingue, y Racket lee `N` como `n`), así que los términos genéricos
      del texto van solo en KaTeX; en el árbol de un término la aplicación es un nodo `@`; la tabla de
      notaciones conocidas usa ∀ en lugar de la derivada; el ejemplo `6-4-sustitucion` comprueba la
      sustitución y la captura con `lambda` de Scheme, cuyos valores difieren (`(afuera 1)` frente a
      `(1 1)`), y muestra los términos como datos; las tablas de términos de los ★ van bajo
      `; comparar: alfa`; las variables libres se piden en orden alfabético, con los signos (`+`,
      `*`) primero; la promesa de la sección 3.7 («la sección 6.4 lo explica», el acumulador
      perezoso de Haskell) apunta a un tema de 6.2, y se cumple en el recuadro Haskell de 6.4, que
      remite a 6.2; las firmas usan el tipo `termino`, a agregar en «Firmas» de `docs/notacion.md`
      al cerrar el capítulo; la práctica se escribe en cinco tandas paralelas; lectura de unos 32
      min contra 30. De las tandas: la interfaz de 6-4-06 suma `crea-variable` y
      `nombre-de-variable`, para que 6-4-07 (listas etiquetadas `(var x)`, `(abs x m)`, `(apl m n)`)
      pase las mismas 20 pruebas; en 6-4-08 el sitio de ligadura no cuenta como aparición (como la
      fuente C311); 6-4-04 tiene menú A–D sin «Ninguna»; en 6-4-11 la derivada se responde
      «cambia»; 6-4-12 agrega la pregunta original de ML-10.16 (una sustitución dentro de otra);
      la or expandida usa la variable `v` (`expansion-de-or`, en lugar de `armar-or`), y su
      versión larga sigue R5RS 7.3; `lambda-currificada` sin parámetros da el cuerpo solo;
      `cond-de-switch` supone al menos un caso; 6-4-16 es mixto (tabla de cuasicitas anidadas y
      código); `expresion-de-potencia` nombra el cuadrado con un `let` de variable `m`;
      `sin-let` no toca `quote` ni admite el `let` con nombre; `libres-de-expresion` da el orden de
      primera aparición libre; los índices de De Bruijn cuentan desde 0 y la λ pierde su parámetro
      (tipo de firma `termino-sin-nombres`); `con-nombres-unicos` renombra con `v1`, `v2`, … y
      supone 3.9.
    - 6.5: el texto escribe un paso como $M \to_\beta N$ y la igualdad como $M = N$ (la cátedra usa
      «=» para los dos); los números son constantes y `(+ x 5)` abrevia `((+ x) 5)`, como en las
      tablas; el redex de más afuera a la izquierda es el de la λ más a la izquierda, como dice la
      cátedra, y el aplicativo reduce el de más adentro a la izquierda; Ω y la función constante
      aplicada a Ω van como bloques del texto, con Detener, y no como filas `no-termina`; el orden
      normal se imita en Scheme con una `lambda` sin parámetros, no con `delay`, para que la sección
      se lea sin 6.2; el ejemplo de *Concrete Abstractions* que da 28 usa 12 y 4 (también dan 28) y
      conserva el nombre del archivo 6-5-07; en 6-5-07 la «cantidad» son los nodos del árbol de
      cada expresión (13, 10, 7), no los 19 árboles del intérprete de CA, que quedan como actividad;
      6-5-06 lleva `; fuentes: BB-ej-4.2, BB-ej-4.10` sin el «—» de la fila, y sus términos se
      eligieron para que ningún par de nodos sea α-equivalente; 6-5-08 va bajo `; comparar: beta`
      (una respuesta que cumple la ecuación solo por η daría ✗, y la solución lo dice); 6-5-04 y
      6-5-05 piden formas normales bajo `alfa` (con `beta`, copiar el término dado valdría); 6-5-04
      escribe el par de 6.6 en el enunciado, λs.((s a) b); se agrega un recuadro Haskell (orden
      normal sin reducir bajo λ, evaluación por necesidad; ML aplicativo), que el plan no pedía; sin
      tandas (cinco de práctica); ruta sugerida, 6-5-06; lectura de unos 35 min.
    - 6.6: las conversiones a Scheme se llaman `como-booleano`, `como-natural`, `como-numeral`,
      `como-lista`, `como-cadena`… (el catálogo decía `a-booleano`, `a-natural`, `desde-natural`,
      `a-lista`, que se leen como órdenes, y `lista-de` chocaría con la firma); las codificaciones
      son `lambda` de un solo parámetro, currificadas como los términos, y la de dos parámetros de
      SICP va aparte (`crea-par`, `primera-componente`, `segunda-componente`); nombres `verdadero`,
      `falso`, `si`, `no`, `y`, `o`, `par`, `izquierda`, `derecha` (los de MacLennan; la cátedra dice
      CONS, PRIMERO y RESTO, y el texto lo cita), `cero`, `uno`, `dos`, `tres`, `sucesor`, `suma`; en
      el texto, los términos con nombre van en mayúsculas sin serifa (`\mathsf{SUMA}`), como en la
      cátedra; los naturales de MacLennan (6-6-04 y siguientes) usan los mismos nombres que los de
      Church, con `cero?`, `predecesor` y `natural-codificado`, y el texto los presenta solo en
      prosa, para no resolver 6-6-04; las listas codificadas son `lista-vacia`, `vacia?`,
      `con-primero`, `primero`, `resto`; tipos de firma nuevos, a agregar en «Firmas» de
      `docs/notacion.md` al cerrar el capítulo: `booleano-codificado`, `(par-codificado-de a b)`,
      `numeral`, `natural-codificado`, `(lista-codificada-de a)`, `binario-codificado`,
      `cadena-codificada`, `entero-codificado`, `racional-codificado`, `arbol-de-tres-variantes`,
      `(par-por-mensajes-de a b)`, `(lista-por-mensajes-de a)`; 6-6-09 tiene la tabla `beta` primero
      (su fila 1, el DOS como SUCESOR del UNO, es la del escenario de `tests/bdd/predecir.feature`,
      sin `@todo`) y los pasos y las formas normales bajo `alfa`; 6-6-12 no pide la suma (ya está en
      el ejemplo 6-6-numerales); 6-6-10 trunca la resta en cero; 6-6-11 llama `resto-de-division`
      al resto (por `resto` de las listas); 6-6-14 pide las dos comparaciones y deja fuera la resta,
      el producto y la división binarios; 6-6-15 usa `verdadero` como signo negativo y normaliza el
      cero; 6-6-17 (ROJ-P7, adaptación libre) no simplifica las fracciones; ROJ-P6 queda acreditado
      en 6-6-15 aunque su idea se discute en 6-6-17; 6-6-07 agrega una parte B
      (`lista-por-mensajes`); 6-6-16 codifica los caracteres con naturales de MacLennan; la
      conmutatividad de la suma se cita como 6-8-35; sin diagramas (una tabla con cada codificación);
      la práctica en cinco tandas; ruta sugerida 6-6-02 y 6-6-07; lectura de unos 27 min contra 25.
    - 6.7, **ampliada (15/12/2026, pedido del autor**, «try to explain all combinators»): después de
      Y y Z, un `##` con los combinadores con nombre (I, K, KI, S, B, C, W, ω, Ω, Y, Θ, Z): término,
      qué hace, una reducción y dónde apareció en el curso; K es `verdadero`, KI es `falso` y UNO es
      I salvo η; cuáles corren en Scheme y cuáles no (Y, Θ, Ω); una tabla resumen; el ejemplo
      `6-7-combinadores` y un ejercicio de práctica propio con tablas bajo `; comparar: beta`.
      Segundo pedido del mismo día: el texto sigue en R5RS y ejecutable, e imita el orden normal
      para Y, Θ y Ω demorando cada argumento con `(lambda () …)` (Z es Y con la autoaplicación
      demorada; un Θ demorado que corre; K aplicado a un Ω demorado da `a`), con `delay` de la 6.2
      solo como aparte; un recuadro `::: warning` «Esto no es R5RS: Racket con `#lang lazy`», con
      un bloque `racket` estático y el archivo probado `ejemplos/capitulo-06/6-7-perezoso.rkt`
      (prueba de `make unit-racket`); «Lo que viene» apunta al reductor del capítulo 9 y al
      intérprete perezoso de la Parte III (SICP 4.2).
    - 6.8: el código usa los nombres del curso (`largo`, `concatenada`, `mapeo`), no los del
      catálogo (`longitud`, `concatenar`, `map`); los archivos conservan el nombre del catálogo. El
      formato de demostración guiada (`DG`) queda así: el contexto trae las definiciones copiadas y
      unos testigos, más `vale-hasta?` o `listas-al-azar` solo definidas; una tabla `clasificar`
      opcional de las partes (caso base, hipótesis inductiva, lo que prueba el paso, conclusión);
      una tabla `clasificar` por parte con una igualdad `"A = B"` por fila y el menú fijo
      «definición de f» (una opción por función), «hipótesis inductiva», «propiedad ya probada»,
      «aritmética», «no vale», con al menos un paso falso o circular sembrado; «caso base», que el
      plan ponía en el menú, va en la tabla de partes, porque ningún paso se justifica con él;
      filas `escribir` de huecos sobre los testigos, y una fila `predecir` final que compara los dos
      lados en muchos casos (las listas al azar se generan en filas `define` de esa tabla, no en el
      contexto, que se evalúa antes de cada fila). En el texto, las demostraciones con código y
      matemática van en KaTeX con `\texttt`, y las que son solo código, en bloques
      `scheme sin-ejecutar` con `= … ; justificación`, como en la 2.7. Las promesas que la 6.8 no
      cumple en el texto se reparten en la práctica (6-8-04 `producto-por-sumas`, 6-8-09 4-1-43 y
      3-10-29, 6-8-14 `mezcla`, 6-8-18 3-10-21, 6-8-30 5-4-14 y 5-4-18, 6-8-31 4-1-40, 6-8-35
      2-7-11, 6-8-38 las tres definiciones de subconjunto de 3.8).
    - Cierre (15/12/2026): la lectura de la semana es la que anotó cada sección (4 h 30, más 12 min
      optativos en la 6.3), y la semana queda en unas 11 h 50; los ocho recorridos sugeridos de la
      práctica suman unas 4 h y la portada los lista todos; las subsecciones «Lo que viene» y las
      que solo listan o resumen de la portada quedan sin palabras clave del asistente, como en el
      capítulo 5; «Firmas» gana los tipos que dejaron las secciones para el cierre
      (`(promesa-de t)`, `(flujo-de t)`, `termino`, `booleano-codificado`,
      `(par-codificado-de a b)`, `numeral` y los demás codificados) y dos que usaron sin anotarlos
      (`(secuencia-de t)`, de 6-2-05 y 6-3-11, y `(arbol-infinito-de t)`, de 6-3-39);
      CBN-1-nombre-valor (los cálculos por nombre, por valor y por necesidad), que ninguna fila del
      borrador tenía, se acredita en el ejemplo 6-1-dos-ordenes; «Temas que se retoman» solo nombra
      destinos con respaldo en el plan o en los bancos, y las macros higiénicas sin ubicarlas, porque
      su lugar sigue abierto.
- **Capítulos 7 a 10** (plan y catálogo, 15/12/2026, modo autónomo; detalles en
  `catalogo-parte-1/borrador-capitulo-09.md` y `borrador-capitulo-10.md`, y
  `catalogo-parte-1/capitulo-07.md` y `capitulo-08.md` desde el cierre de cada capítulo):
  - **Decisión del autor (15/12/2026), no un valor por omisión:** los mapas del capítulo 7 son el
    de Rumania de AIMA con los datos de aima-python (ver «Licencia» en «Decisiones»): `rumania` (las
    20 ciudades, el de los ★), `rumania-noroeste` (6 ciudades, el del texto) y, solo en las
    pruebas, `rumania-este` (7 ciudades, con `giurgiu` aislada) y `rumania-tras-la-lluvia` (otra
    tierra); la tierra de cada ruta es del curso, elegida para que la ruta más corta de `arad` a
    `bucharest` (418 km) lleve más tierra que la de `fagaras` (450 km). Reemplaza el valor por
    omisión del borrador (pueblos inventados, mapas `llanura`, `sierras` y `delta`).
  - **Comunes:** páginas como los capítulos 2 a 6, una etapa por sección; carpetas
    `capitulo-07-rutas-en-un-mapa`, `capitulo-08-una-base-de-datos`,
    `capitulo-09-un-reductor-del-calculo-lambda`, `capitulo-10-un-evaluador-de-expresiones`; los
    presupuestos, los roles, las etapas encadenadas, los datos ocultos y `PP` de «Decisiones»,
    «Proyectos»; un recuadro Haskell/ML por capítulo (en 7.4, 8.4, 9.2 y 10.2).
  - **Capítulo 7:** el tramo es `(destino km tierra)` detrás de su barrera, el mapa una tabla de
    3.9 no dirigida; 6 ★ (7-1-01, 7-1-02, 7-2-01, 7-3-01, 7-4-01, 7-5-01) y 7.6 optativa sin ★;
    el desempate de `mas-corto` es el primero en el orden de `caminos-sin-ciclos`; con tope solo se
    descartan los ciclos del propio camino (no los visitados), con un contraejemplo; la búsqueda «la
    mejor primero» que anunció la 5.9 es la práctica 7-4-04, sin A*; `DP-ej-grafo-y-o` (grafos
    Y/O) pasa del 8 al 7, como práctica 7-4-06.
  - **Capítulo 8:** el dominio del núcleo es una biblioteca (libros, socios, préstamos: tres
    registros que se reúnen); los días son números de día del año, sin fechas; bases
    `biblioteca-del-barrio`, `biblioteca-escolar` y, oculta, `biblioteca-popular`; desde 8.4 la
    misma información como tablas con esquema (la de HtDP); la 8.6 (el flujo de pedidos con
    `aleatorio`) es del núcleo y supone 6.2–6.3; dos etapas optativas, 8.7 preguntas en castellano
    (patrones y acciones de *Concrete Abstractions*, cap. 7) y 8.8 índices sobre el árbol rojinegro
    de 4-3-12; `MK-CH-1..11` reescrito como ciclistas por etapas; el diagrama de 8.1 es un Mermaid
    `erDiagram` (o un `flowchart` si no se lee bien).
  - **Capítulo 9:** el núcleo trabaja con aplicaciones binarias y solo variables, como 6-4-06; las
    constantes y la aplicación currificada van a 9-5-05 y a 9.8; el reductor sigue la
    especificación de `beta.ts` (orden normal, nombre nuevo `x1`, `x2`…, 1000 pasos y 2000 nodos) y
    responde `sin-forma-normal`; $((\mathsf{Y}\;F)\;3)$ con numerales de Church en 9.5 (si la
    reducción del factorial de 3 no entra en los topes, el de 2) y con números y Z en 9.8; la parte
    C de 9-4-03 (`CBN-3-estandar`, por necesidad) puede quedar en una tabla `clasificar` si la
    versión pura no cabe, y la reducción por necesidad pasa al intérprete perezoso de la Parte III;
    optativas 9.7 (De Bruijn) y 9.8 (evaluador con primitivas); la prueba de contrato contra
    `beta.ts` se escribe con el capítulo; las máquinas CC, SCC, CK y CEK, a la Parte IV, nombradas
    en la introducción.
  - **Capítulo 10:** entornos `cocina`, `viaje` y, oculto, `obra`; los errores como símbolos de
    «Decisiones», «Proyectos»; nada del capítulo 6; `apply` sí, `eval` no; la derivada se prueba
    evaluándola en varios puntos (`PP`) y por su forma; 10.6 optativa, con clausuras como lista
    etiquetada `(clausura parametros cuerpo entorno)`; la salida explicativa de Mini-Scheme
    (`CA-ej-mini-scheme-traza`, `CA-10.23`, `CA-10.24`, `CA-10.26`–`10.30`) y `TLS-10.94-10.100`
    pasan a la Parte III (bancos corregidos a `III`).
- **Conflictos entre borradores:** un id que dos capítulos reclaman queda en el de número menor
  (la ubicación de los bancos lo refleja; registro en `.progreso/respaldo/cambios-ubicacion-bancos.txt`);
  los de `Proy-Bignum` del capítulo 6 se fundieron en `3-4-32`.
- **Capítulo 7, sección 7.2** (16/12/2026):
  - `tramo-mas-lento` (7-2-03) es la carretera de menor velocidad media (km sobre horas), devuelta
    como `(desde hasta velocidad)`; en un empate, la primera;
  - velocidades de 7-2-03: 90 km/h en asfalto y 30 en tierra; con ellas la ruta más rápida de
    `arad` a `bucharest` (por `fagaras`, 450 km) no es la más corta (418 km), que es el contraste
    que necesita 7-5-03;
  - un par de ciudades consecutivas es la lista `(desde hasta)`, leída con `car` y `cadr`, sin
    constructor;
  - un recorrido de una sola ciudad es válido aunque la ciudad no esté en el mapa (la solución
    nombra la ambigüedad; Verificar no la prueba);
  - `recorrido` (lista no vacía de ciudades) entra a «Firmas» de `docs/notacion.md` al cerrar el
    capítulo, con los cuatro tipos de la 7.1;
  - 7-2-03 suma una cuarta función, `velocidad-media`, y 7-2-02 tiene 14 filas en lugar de unas
    10.
- **Capítulo 7, sección 7.3** (16/12/2026):
  - `mas-corto` recibe una lista no vacía, y `ruta-por-fuerza-bruta` devuelve `#f` cuando no hay
    ruta (la alternativa `con-falso-inicial` muestra el otro diseño);
  - la tabla de caminos en una cuadrícula de calles (2, 12, 184, 8512, 1 262 816, 575 780 564) va
    en prosa: con los 10 caminos de Rumania no se ve el crecimiento;
  - «camino» no es un tipo nuevo: las firmas siguen con `recorrido`;
  - los submapas `rumania-centro` y `rumania-centro-sur` existen solo en 7-3-02, que tiene 4 filas
    `clasificar` en lugar de una;
  - la parte F18 de 7-3-05 se llama `comparador-por`; 7-3-04 pide además
    `ordenados-por-longitud`;
  - Verificar compara `caminos-con-tope` como conjunto, sin fijar el orden.
- **Capítulo 7, sección 7.4** (16/12/2026):
  - la 7.5 da una variante de `busqueda` que descarta solo los ciclos del propio camino
    (`extensiones-sin-ciclos`, de 7-4-05): `busqueda` visita cada ciudad una vez, y con tope de
    tierra hay que conservar la ciudad a la que se llega por un camino más largo con menos tierra;
  - el objetivo es un predicado sobre la ciudad, no sobre el camino;
  - `agenda`, `(lista-de (lista-de ciudad))`, entra a «Firmas» al cerrar el capítulo;
  - 7-4-05 (profundidad con límite) no usa `busqueda`: con la lista de visitadas compartida
    pierde rutas, y la solución lo muestra;
  - los grafos Y/O de 7-4-06 no consumen recursos (un insumo usado en dos ramas se lista dos
    veces; la solución nombra la ambigüedad); la solución principal es la recursión con `todos?`
    y `alguno?`, y la agenda, la alternativa `con-agenda`;
  - el ejemplo arma la agenda con `car`, `cdr` y `append`, como 4-7-07, sin la barrera de cola;
  - `por-estimacion` (7-4-04) es una fábrica que recibe la tabla de estimaciones; las distancias
    en línea recta a `bucharest` son las de aima-python, y las de `arad`, dato del curso.
- **Capítulo 7, sección 7.5** (17/12/2026):
  - `busqueda-sin-ciclos` es parte del ★ (parte B), no se da hecha en el bloque; el nombre sigue a
    `extensiones-sin-ciclos` y `caminos-sin-ciclos`; `busqueda` queda sin cambios (la fila pedía
    «la `busqueda` de la 7.4 y una combinación nueva»; manda la decisión de la 7.4);
  - la lectura pasa unos 5 min de los 25 del plan: quedan las tres tablas de la agenda paso a paso
    y el recuadro «Tiempo estimado» del capítulo no cambia;
  - 7-5-04 cuenta «generados» como los caminos parciales construidos (el camino inicial y cada
    extensión sin ciclos, pase o no el tope), y la poda por dominancia se mira al sacar un camino
    de la agenda, con `<=` en km y en tierra: los números dependen del algoritmo que fija el
    enunciado, como en 7-4-05;
  - 7-5-02 clasifica con «siempre / a veces / nunca» y su contexto define `ruta-con-visitadas`,
    la versión que pierde rutas, para dos filas de contraste;
  - 7-5-03 suma `costo-del-recorrido`; 7-5-05 resuelve `ruta-sin-tope` con `busqueda` y
    `por-longitud` (la alternativa usa `ruta-mas-corta` con un tope enorme);
  - sin recuadro de Haskell (el plan pone uno solo, en la 7.4).
- **Capítulo 7, sección 7.6** (17/12/2026):
  - el ejemplo escribe `caminos-por-longitud` (las dos filas del catálogo la tenían), así que
    7-6-01 la da hecha y pide el `filtrar-flujo` que sirve con un flujo que se acaba,
    `rutas-en-orden`, `k-mas-cortas` (la de 7-3-04) y `ruta-mas-corta` (la de 7-5-01); el
    generador que escribe el estudiante es el de 7-6-02, `recorridos-por-longitud`;
  - el flujo de caminos sin ciclos se acaba en `'()`, y el `primeros` de la 7.6 cambia el de la
    6.3 en dos cosas: da los que hay si el flujo se acaba, y no fuerza la cola después del último
    pedido (cada par es un paso de la búsqueda, y el par de más podía recorrer el flujo entero);
  - los caminos del flujo van del origen al extremo, y el destino se pregunta con `ultimo` (3-2-10);
  - Verificar no recorre el flujo entero en los mapas grandes (unos 2 s en Hoot): las listas
    completas y los `#f` se prueban en el noroeste y el este;
  - un recuadro de Haskell: la lista perezosa de caminos, con `sortOn`, sin `delay`.
- **Capítulo 7, cierre** (17/12/2026):
  - la lectura de 7.1, 7.2, 7.3 y 7.6 se estima a unas 110 palabras de prosa por minuto, como en el
    cierre del capítulo 5, porque sus notas no la dan (22, 16, 23 y 23 min); la de 7.4 y 7.5 es la
    que anotaron (30 y 30); los ★ conservan el tiempo del plan. El núcleo queda en 7 h 25;
  - `## Ejercicios` lista los 6 ★ y, de cada página de práctica, los que su introducción nombra
    como los que más enseñan; dice que solo 7-5-02 entra en la semana;
  - «Temas que se retoman» solo nombra destinos con respaldo en este plan, en `plan/README.md` y en
    los borradores de los capítulos 8 a 10; los grafos Y/O de 7-4-06 se relacionan con el Prolog
    de la Parte IV (los objetivos de una cláusula, un nodo Y; las cláusulas de un predicado, un
    nodo O), una lectura propia;
  - «Firmas» suma, además de los tipos del proyecto, los de dos prácticas (`pagina`, `palabra`,
    `sitio` de 7-4-03; `problema`, `conector` de 7-4-06), como el capítulo 6 sumó los de la suya.
- **Capítulo 8, sección 8.1** (17/12/2026):
  - los registros no llevan etiqueta (como el tramo de la 7.1 y el TP3 de la cátedra): un libro es
    `(codigo titulo autor anio genero)`, un socio `(numero nombre barrio)`, un préstamo
    `(codigo numero salida devolucion)`, y un registro es una fila de las tablas de la 8.4 tal cual;
    el precio, que un selector de otro registro no da error, es la trampa de 8-1-02;
  - los códigos de libro y los números de socio son naturales (101…, 201…, 301… y 1…, 11…, 51…,
    distintos en cada base); los autores, los géneros (`novela`, `cuentos`, `poemas`, `ensayo`,
    `teatro`, `historieta`) y los barrios, símbolos sin tilde; los días, del 1 al 365;
  - las bases se escriben con los constructores, no como listas citadas;
  - las consultas reciben la clave primero y la lista que recorren al final
    (`(libros-de-autor autor libros)`), y solo las que cruzan dos listas reciben la base
    (`titulos-prestados-a`, del ejemplo);
  - `el-mas-antiguo` de la lista vacía es `#f`; el empate se lo lleva el primero (`<=`);
  - la auxiliar `prestamo-abierto?` va en la solución de 8-1-01 y se da en 8-1-04;
  - 8-1-03: «por debajo del punto de pedido» es menor estricto (como Michaelson), y la entrada de un
    artículo que no está se descarta;
  - 8-1-04: el préstamo nuevo va al final de la lista, y `con-prestamo` de un libro prestado
    devuelve `ya-estaba-prestado`, simétrico del `no-estaba-prestado` del catálogo;
  - los tipos `libro`, `socio`, `prestamo`, `base` y `dia` van a «Firmas» de `docs/notacion.md` al
    cierre del capítulo.
- **Capítulo 8, sección 8.2** (17/12/2026):
  - cada bloque trae `filtrar`, `alguno?`, `todos?` y los plegados del capítulo 5, marcados
    «dadas», y usa el `map` de R5RS (como 5-6-registros), no `mapeo`;
  - las consultas generales reciben sus funciones en el orden de la tubería, criterio y después
    selector, con la lista al final: `(atributo-de-los-que-cumplen criterio selector registros)`,
    como CA-7.24 y como la `consulta` que planea la 8.3;
  - `promedio-de-anios` es exacto (puede ser una fracción, `7963/4`), y `el-mayor-segun` de la
    lista vacía es `#f`, como `el-mas-antiguo`;
  - `socios-con-prestamos-abiertos` devuelve registros de socio, en el orden de la lista de socios;
  - CA-7.22 d (`movies-with-actor`, con `member`) se adapta como `libros-de-autores`, con `memq`,
    porque los títulos son cadenas y los libros no tienen un campo que sea una lista;
  - las referencias recursivas de las pruebas ocultas llevan el prefijo `prueba-`, como en el
    capítulo 7, para no pisar los nombres del estudiante;
  - la promesa de 4-1-26 se cumple en el texto, con un bloque sin ejecutar de sus cuatro consultas
    (`agrupadas-por-album` con `map` y `sin-repetidos`), sin ejercicio nuevo;
  - 8-2-02: el alumno es un símbolo (el apellido) en lugar de la lista de nombres de la cátedra;
    aprobado con al menos el 60 %; el promedio de un ejercicio cuenta 0 a quien no lo tiene; el
    más difícil es el de menor promedio relativo al máximo; se omiten el `'error` del ítem b
    (total mayor que el máximo) y `filtraPlanilla` (ítem d, que es de la 8.3);
  - 8-2-03: las horas son minutos desde el comienzo del viaje; `paso-por?` mira solo orígenes y
    destinos de vuelos; `nombres-que-cumplen-todos` con la lista vacía de criterios da todos.
- **Capítulo 8, sección 8.3** (18/12/2026):
  - `consulta` recibe cuatro funciones en el orden de la tubería, `(consulta registros-de criterio
    selector resumen)`, con `registros-de` igual a `base-libros`, `base-socios` o `base-prestamos`:
    el catálogo nombraba tres (criterio, selector y resumen), y la cuarta hace falta para que la
    función que devuelve reciba la base, como dice la fila; para no resumir, el resumen es
    `(lambda (valores) valores)` (la identidad es de la 5.7, que el capítulo no supone);
  - el ejemplo define las fábricas `del-genero`, `con-autor`, `publicado-antes-de` (estricto) y
    `del-socio`, y el combinador `o-bien`, y arma la tubería con `seccion-izquierda` y `componer`;
    no define `seleccion`, `proyeccion`, `y-tambien`, `todos-los-criterios` ni `consulta`, que son
    el ★ (la fila del catálogo ponía `y-tambien`, `seleccion` y `proyeccion` en el ejemplo);
  - la promesa de `filtraPlanilla` (ítem d del parcial de 2022) se cumple en el texto, con un bloque
    sin ejecutar, `alumnos-con-condicion`, nombrada por su valor;
  - 8-3-02: el texto de un artículo es una lista de símbolos; «palabras en común» cuenta palabras
    distintas; `con-la-palabra` usa `memq` (un valor verdadero que no es `#t`);
  - 8-3-03: un obstáculo devuelve el tiro que sigue o el símbolo `detenido`, y el hoyo superado deja
    el tiro `(0 0 0)`; un palo recibe al jugador entero; los números son propios; `palos-utiles` y
    `palo-mas-util` reciben la bolsa de palos (el parcial usa una lista global); las apuestas del
    parcial no entran (son un ranking, de la 8.5).
- **Capítulo 8, sección 8.4** (18/12/2026):
  - una tabla es `(esquema fila …)`, la forma de 5-6-35, detrás de la barrera `crea-tabla`,
    `tabla-esquema` y `tabla-filas`; el esquema tiene solo los nombres de las columnas, y los
    predicados de cada columna de HtDP van en una lista aparte (`filas-validas?`);
  - las tablas de la biblioteca se arman con los selectores (`tabla-de-libros`, `tabla-de-socios`,
    `tabla-de-prestamos`), aunque hoy la fila sea igual al registro, para respetar la barrera de
    la 8.1; los esquemas usan los nombres de los campos de los constructores, así que préstamos
    comparte `codigo` con libros y `numero` con socios;
  - un criterio de fila recibe `(esquema fila)`, en el orden de `(valor-en-columna nombre esquema
    fila)`; la fábrica `columna-igual-a` (con `equal?`) es del ejemplo;
  - `proyeccion-de-columnas` deja las columnas en el orden de la tabla (como 5-6-35 y HtDP) y una
    fila por fila, sin quitar las repetidas (como el `SELECT` de SQL); `union-de-tablas` no deja
    ninguna fila repetida, ni siquiera de una misma tabla; quitar repetidas es unir con la tabla
    vacía del mismo esquema. **Confirmado por el autor (18/12/2026).**
  - `reunion` recibe el nombre de la columna primero, y su esquema es el de la primera tabla seguido
    del de la segunda sin la columna; se supone que no comparten otro nombre;
  - la «parte A» con lista de booleanos de HtDP2e-ej-405 que pedía la fila de 8-4-01 va como
    alternativa `con-marcas`: 5-6-35 ya la pidió como ejercicio. **Confirmado por el autor
    (18/12/2026).**
  - 8-4-02 agrega `prestamos-completos` (la tabla de las dos reuniones, con su esquema fijo) y
    `titulos-leidos-en`, para usar las cuatro operaciones; `titulos-por-socio` da una fila por
    préstamo, abierto o no, y un socio sin préstamos no aparece (la reunión externa no entra).
    **Confirmado por el autor (18/12/2026)**, con un aviso: un recuadro `::: warning` en la
    sección, una línea en la lista de consultas, el enunciado del ejercicio y la solución;
  - 8-4-03 cuenta las posiciones calculadas con `posiciones-contadas`, dada; la versión con las
    posiciones afuera las calcula aunque la tabla no tenga filas;
  - 8-4-04: si un nombre no es una columna, `columna-inexistente`, aunque también falten columnas;
    la ambigüedad de HtDP (la lista nombra menos columnas) se resuelve con dos funciones,
    `reordenada` (`faltan-columnas`) y `proyeccion-en-orden` (deja afuera las otras);
  - 8-4-05: los talles abarcan los dos extremos; una prenda desconocida o sin talle para el cliente
    no va en la factura; los precios son por prenda, no por talle;
  - la página lleva unas 4000 palabras con sus tablas, unos 30 min de lectura contra los 25 del
    plan. **Confirmado por el autor (18/12/2026).**
- **Capítulo 8, sección 8.5** (21/12/2026):
  - agrupar es `(agrupados-por clave-de registros)`: un plegado a derecha que llena una tabla de
    pares de la 3.9, `(clave . registros)`, con `valor-de` y `sobrescrita`; cada grupo queda en el
    orden de la lista, y el orden de los grupos es el que deja el plegado, que la página dice que
    no responde nada; `(resumen-por-grupo resumen grupos)` cambia cada grupo por su resumen;
  - la clave de un préstamo por un dato de su libro sale de la fábrica `(del-libro-prestado
    selector b)`, del ejemplo; los promedios por grupo son racionales exactos (`35/3`);
  - el ★ 8-5-01 pide `(conteo-por clave-de registros)` (orden de los pares libre: Verificar lo
    compara como conjunto), `(ranking-de-socios prestamos)` (pares `(numero . cantidad)` de los
    socios que aparecen, desempate por número menor; los socios sin préstamos no aparecen),
    `(libros-nunca-prestados libros prestamos)` (los códigos, en el orden de los libros),
    `(vencidos plazo hoy prestamos)` (abiertos con `(- hoy salida)` mayor que el plazo, estricto) e
    `(informe-del-mes desde hasta plazo b)`: la lista de cuatro resultados, los tres primeros
    sobre los préstamos que salieron en el período (los dos días incluidos) y los vencidos sobre
    toda la base el día `hasta`;
  - 8-5-02 (FRSF-recup-2C2022-ej4): fútbol en lugar de rugby, como dice el catálogo; quedan la
    parte a (ganados por fecha) y la d como `invictos` de equipos (un equipo que solo empató es
    invicto); las partes b y c (los jugadores de un partido, los partidos ganados por un jugador)
    son cruces de listas de la 8.1 a la 8.4, no resúmenes, y no entran; la tabla desempata por
    puntos, diferencia y nombre;
  - 8-5-03 (MK-CH-1..11): ciclistas y etapas con una fórmula propia de tiempo entera (`quotient`);
    `mejor-segun` con empate para el primero; «carrera pareja» como `(<= (* 10 b) (* 11 a))`, sin
    dividir; el podio desempata por nombre y `mas-etapas-ganadas` también;
  - 8-5-04 (FRBA-P resto): los dos parciales del catálogo con dominios propios, una liga de
    fantasía (a lo sumo tres jugadores por club) y una carrera de autos con trucos como funciones
    (`turbo` y `carga`, F18; `turbo` sin nafta suficiente deja el auto igual); la pregunta de la
    lista infinita va en la solución, con un enlace a la 8.6;
  - la página lleva unas 2800 palabras, unos 20 min de lectura, como el plan; sin diagramas.
- **Capítulo 8, sección 8.6** (21/12/2026):
  - un pedido es un préstamo que sale ese día y no volvió, `(crea-prestamo codigo numero dia #f)`,
    sin una clase de registro nueva: así sirven sin cambios `del-socio` (8.3) y
    `del-libro-prestado` y `conteo-por` (8.5);
  - el flujo es `(pedidos-desde dia semilla b)`, no `(pedidos-desde semilla)` como decía el
    catálogo: el día es el del primer pedido y la base da los socios y los libros; sortea el socio
    y después el libro con `elegido-al-azar` de la 3.7 (con `list-ref`, que da lo mismo que su
    `k-esimo`), un pedido por día; los días siguen contando pasado el 365 (sin calendario, como
    la 8.1);
  - los flujos son los de la 6.3 con sus nombres (`cabeza`, `cola`, `primeros`, `mapa-flujo`) y
    `filtrar-flujo` del ejercicio 6-3-07, sin caso `'()`; `primeros` pide la cola del último
    antes de parar, y la página lo explica en «Uno de más»;
  - el ★ 8-6-01 pide `pedidos-que-cumplen`, `primer-dia-en-que`, `primeros-pedidos-de`,
    `pedidos-hasta` (se detiene en el primer pedido de un día posterior: el filtro no sabe que
    los días crecen) y `conteo-hasta` (el conteo de la 8.5 sobre ese principio finito), más una
    tabla `clasificar` (termina / no-termina) y una `predecir` con una fila `promesa` y dos
    `no-termina`, con el flujo armado en la fila para que la memoria no crezca;
  - 8-6-02 (FRBA-P2019 Thanos): pociones de una alquimista en lugar de gemas, y un cofre que es un
    flujo; el «chasquido» del parcial no entra;
  - 8-6-03 (FRBA-P2025 Perruna): mascotas con su criterio en el registro; «juego mutuo»,
    «¿rutina exigente?» y «el mejor juguete» no entran; `primeros-compatibles` con `primeros` de
    la 6.3 es correcta y pasa Verificar (decisión del autor, 21/12/2026: no se exige no buscar uno
    de más, porque castigaba la herramienta del curso); la solución no busca uno de más, y una
    fila `predecir` muestra que con justo n compatibles la versión con `primeros` no termina;
  - sin recuadro Haskell (el catálogo pone el único del capítulo en la 8.4) y sin diagramas; la
    página lleva unas 2600 palabras, unos 25 min de lectura con el ejemplo, como el plan.
- **Capítulo 8, sección 8.7** (21/12/2026, optativa):
  - una pregunta es una lista de símbolos en minúsculas y sin tildes, con números para los años; los
    títulos de la base son cadenas, y la acción las compara juntando las palabras con `texto-de` y
    `string-ci=?` (forma nueva del ejemplo, R5RS 6.3.5); un título con tilde no se puede nombrar
    en una pregunta y responde `no-se`, y la página lo dice como límite;
  - una regla (el par patrón–acción) es un registro sin etiqueta, `(crea-regla patron accion)`,
    `regla-patron`, `regla-accion`; las reglas se arman por base, `(reglas-de b)`, para probar con
    las tres bases; `(respuesta pregunta reglas)` y `(sesion preguntas reglas)`;
  - el `...` cubre una palabra o más; responde la primera regla que coincide, aunque dé `no-se`
    (como *Concrete Abstractions*); un resultado `'()` es `no-se`, cualquier otro valor (lista o
    número) es la respuesta; una regla sin comodín tiene una acción sin parámetros;
  - el ejemplo trae `coincide?` y `sustituciones` (el bloque del catálogo los pone ahí y `respuesta`
    los necesita), así que 8-7-01 pide `coincidencia`, que hace las dos cosas en un recorrido
    (`#f` o las sustituciones), y reescribe `respuesta` con ella; `(quien se llevo ...)` da los
    nombres uno por préstamo; `unico-elemento` de la lista vacía es la lista vacía (para `no-se`) y
    de dos o más, la lista entera;
  - los comodines de lista entran en 8-7-02, con `_` y los predicados (patrones con predicado
    armados con `list`); 8-7-03 compara años con `en`, `desde`, `hasta`, `antes de` y `despues de`
    (dos patrones, porque «antes» y «después» llevan `de`), quita los artículos el, la, los, las,
    un, una, unos y unas en cualquier lugar, y en «reglas propias» las pruebas solo hacen las
    preguntas del enunciado, para no castigar reglas más generales;
  - 8-7-04: un `...` en cualquier lugar (el propuesto trae las versiones de 8-7-02 para cambiar),
    los juegos de sustituciones y el comodín de frases en una misma función, y una respuesta sin
    `coincide?` que junta con `append` las respuestas de todos los juegos; juegos y respuestas de
    varios juegos se comparan como conjuntos;
  - sin bucle lector, sin recuadro Haskell y sin diagramas; un párrafo propio, «¿Entiende?», sobre
    la prueba de Turing y la habitación china (el recuadro del libro, con otras palabras); la página
    lleva unas 2300 palabras, unos 25 min de lectura con el ejemplo, como el plan.
- **Capítulo 8, sección 8.8** (22/12/2026, optativa):
  - la comparación de un índice es de tres vías entre dos claves y responde con los símbolos `<`,
    `=` y `>` (como *Concrete Abstractions* y `comparacion-de-anios` de 4-3-06), no con las
    palabras `menor`, `igual` y `mayor` de 3-6-28; `comparacion-de-cadenas` usa `string<?` y
    `string=?` (orden de los códigos de caracteres: mayúsculas antes, letras con tilde después de la
    `z`, y la página lo dice), y `comparacion-de-simbolos` compara los nombres;
  - `menor-segun` convierte la comparación en el `menor?` de 5-1-29, cuya `insertado-rn-por-clave`
    se usa sin cambios: una clave igual va a la derecha, y al rebalancear puede quedar a la
    izquierda (ferreyra 101 en el índice por autor del barrio), así que recuperar todos los
    registros de una clave sigue los dos lados con `=`;
  - un índice es un registro sin etiqueta `(comparacion clave arbol)`, con `crea-indice`,
    `indice-comparacion`, `indice-clave`, `indice-arbol` e `indice-vacio`; no se llama `indice-de`,
    que 5-1 usa para la posición en una tabla;
  - el reparto entre ejemplo y práctica es el de *Concrete Abstractions*: el ejemplo trae las
    operaciones del árbol, que reciben la comparación y la clave (`arbol-con-registros`,
    `registro-de-clave-en-arbol`), y arma los dos índices con `crea-indice`; 8-8-01 escribe las del
    índice (`con-registro`, `registro-de-clave`, `registros-de-clave-sobre`, `registros-de-clave`);
    8-8-02, la carga con un plegado y las cuentas;
  - `registro-de-clave` con una clave repetida devuelve el más alto del camino, y las pruebas
    aceptan cualquiera de esos registros; `registros-de-clave`, en cualquier orden, comparado como
    conjunto con `filtrar`; «sin `append`» y «un solo camino» no se prueban (las alternativas
    con-append y recorriendo-el-arbol pasan) y van en «Lo que Verificar no ve»;
  - las cuentas de 8-8-02 siguen una regla fijada en el enunciado, una comparación por nodo, y en
    la lista, la búsqueda del primero inclusive; las pruebas fijan valores solo en árboles que arman
    ellas, y en los índices del estudiante comparan con una cuenta de referencia sobre su mismo
    árbol, porque el árbol depende del orden de carga (`plegar-derecha` o `plegar-izquierda`); con
    200 libros piden que ningún camino pase de 15, la cota $2 \log_2 (n + 1)$, que vale para
    cualquier árbol rojinegro;
  - sin tabla `predecir`: el contexto de una tabla se muestra en la página y revelaría la solución;
    las cuentas sobre el dibujo DOT del índice por autor son una actividad de la sección; los nodos
    rojos del dibujo llevan el borde rojo y punteado, como en 4-3-12; sin recuadro Haskell;
  - los tipos `(indice-de a)` y `(arbol-rn-de a)` (este, de 4-3-12) no están en `docs/notacion.md`.
- **Capítulo 8, cierre** (22/12/2026):
  - la lectura de cada sección es la que anotaron sus notas (8.3, unas 2400 palabras, 22 min); a
    110 palabras de prosa por minuto, como en el cierre del capítulo 7, saldrían 22, 21, 20, 35,
    24, 22, 20 y 22; los ★ conservan el tiempo del plan. El núcleo queda en 7 h 55;
  - las firmas del capítulo escribían la unión en prefijo, `(o tabla simbolo)`, y `docs/notacion.md`
    la escribe `(tabla o simbolo)`: se pasaron a la forma de la notación (96 líneas de 9 archivos),
    `(o valor falso)` a `(o-falso valor)` y `(lista-de par)` de 8-7-04 a `(lista-de manera)`; las
    firmas de capítulos cerrados con la misma forma (4-5-33, 5-7-08, 5-7-16, 5-8-08, 5-8-09) quedan
    para la próxima pasada de pruebas, tipos y documentación;
  - «Firmas» suma `(lista t u …)`, que el curso usa desde el capítulo 3, los tipos del proyecto
    (`libro`, `socio`, `dia`, `prestamo`, `base`, `tabla`, `fila`, los de 8.7 y 8.8, entre ellos
    `(arbol-rn-de a)` e `(indice-de a)`) y, en una fila, los registros de la práctica;
  - «Temas que se retoman» solo nombra destinos con respaldo en este plan, en `plan/README.md` y en
    los borradores de los capítulos 9 y 10; la reunión como cláusula de Prolog con una variable
    compartida y el parecido de 8.7 con la lectura de notaciones de 10.5 son lecturas propias;
  - la portada suma a lo que supone la 8.8 el ejercicio 4-3-06, que su sección nombra.
- **Capítulo 9, sección 9.1** (22/12/2026), con la portada del capítulo:
  - las fichas son el símbolo `λ` (el mismo que encabeza una abstracción), los caracteres `#\.`,
    `#\(` y `#\)` tal cual, y cada nombre como símbolo. El catálogo decía `punto`, `abre` y
    `cierra` como símbolos: una variable puede llamarse así, y `λabre.abre` sería ambiguo. La λ no
    es un carácter porque Hoot escribe un carácter que no es ASCII por su código (`#\x3bb`);
  - una variable es una letra de la `a` a la `z` seguida de letras y cifras (`letra?` con
    `char<=?`, dada en cada bloque): `char-alphabetic?` da `#t` para λ, las mayúsculas y las letras
    con tilde. Las pruebas no usan mayúsculas, tildes ni otros espacios que `#\space`, para no
    rechazar una solución con `char-alphabetic?` o `char-whitespace?` (lo dice «Lo que Verificar no
    ve» de 9-1-01);
  - cada función de una regla devuelve `(leido . resto)` o `#f`; los nombres `nombre-y-resto`,
    `termino-y-resto`, `abstraccion-y-resto` y `aplicacion-y-resto`. En los ★, Verificar prueba
    solo `fichas`, `termino-de-texto` y `texto-valido?`, que es `#t` o `#f`;
  - las tres colecciones del capítulo quedan fijadas en las pruebas de 9-1-01 a 9-1-05, definidas
    solo en `;;; pruebas` y sin nombres por término: `terminos-de-catedra` (10 términos chicos, con
    redex y una captura), `terminos-codificados` (14: los booleanos, `no`, la conjunción, el par,
    `izquierda`, cero, uno, tres, el sucesor, la suma, la suma de dos y tres, Ω y Y) y
    `terminos-ocultos` (8: nombres con cifras, una captura con `y1`, el término que crece, ocho λ
    anidadas, una aplicación de cinco a izquierda y las variables `punto` y `abre`). Las etapas
    siguientes las copian y pueden agregar términos;
  - 9-1-03 no acepta `(f)` (una aplicación abreviada tiene al menos dos términos); 9-1-04 cuenta la
    posición en fichas desde 1 (la cantidad más uno si el texto se acaba) y en caracteres, con los
    espacios, para un carácter que no va, y usa las palabras `nombre`, `punto`, `termino`,
    `cierra`, `fin` y `caracter`; 9-1-05 no junta los parámetros de las λ y pone entre paréntesis
    una λ solo si algo la sigue;
  - la portada no supone 6.1–6.3 ni 6.8; los caracteres se citan en 1.3 y 1.6 (el catálogo decía
    1.2 y 1.9: `string->list` y `string->symbol` están en 1.3, `char-alphabetic?` en 1.6);
  - los tipos `ficha` (el símbolo `λ`, un carácter de puntuación o un nombre) y los de 9-1-04
    (`fallo`, `lectura`) no están en `docs/notacion.md`; van a «Firmas» al cierre del capítulo.
- **Capítulo 9, sección 9.2** (23/12/2026):
  - `ligadas` son las variables con al menos una aparición ligada, y `ligada-en?` pregunta por una
    aparición: el parámetro de una λ es el sitio de ligadura y no una aparición (6.4, 6-4-08, y
    `unique-bound-vars` de C311). `(ligadas '(λ x y))` es `()`, y una tabla del parcial que
    pusiera `x` con `0` y `0` no coincide con 9-2-02;
  - Verificar compara `libres` y `ligadas` como conjuntos: los ordena y les quita los repetidos, así
    que pasa una solución con `append` en lugar de `union`; y normaliza los booleanos de
    `libre-en?`, `ligada-en?`, `libre-y-ligada` y `cerrado?`, así que pasa uno hecho con `memq`.
    Lo dice «Lo que Verificar no ve» de 9-2-01. Las tablas de 9-2-02 y la clausura de 9-2-04 se
    comparan exactas, porque el enunciado fija su orden (alfabético, con `string<?`);
  - los bloques de 9.2 no traen el lector de 9.1: ninguna función de la etapa lo usa, y las pruebas
    escriben los términos como listas. Traen los conjuntos de 3.8 (`pertenece?`, `agregado`,
    `sin-todos`, `union` de 3-8-interseccion) y, donde se ordena, `nombre-anterior?` de 3-9-14;
  - `terminos-ocultos` crece a 10 términos: `λx.λx.x` y
    `(x (λ x (λ y ((x y) (λ x (z x))))))`, con `x` libre, ligada y tapada. Las etapas siguientes
    copian las colecciones de 9-2-01;
  - el ejemplo agrega `apariciones` (cada aparición con su lista de declaradas), y el DOT de la
    página se dibuja con sus filas: la flecha va a la primera λ de la lista con su nombre. El
    recuadro Haskell/ML va después del ★, para no dar la solución antes del enunciado;
  - 9-2-03: el estudiante escribe las once funciones de la interfaz etiquetada de 6-4-07,
    `etiquetado` y `sin-etiquetas`; el bloque trae 9-2-01 sin cambios;
  - 9-2-04: `nombres-de-cerrados` (el nombre es del valor) recibe una tabla de filas
    `(nombre termino)`, y el bloque trae `tabla-de-terminos`, con tres términos mal copiados
    (C, Y y SUMA) para que la pregunta tenga respuesta; `clausura` pone afuera la λ de la primera
    variable en orden alfabético;
  - el catálogo numeró 9-2-04, de dificultad (1), después de 9-2-02 y 9-2-03, de dificultad (2):
    se conservan los ids (9-5-02 cita a 9-2-02) y la práctica los ordena por dificultad.
- **Capítulo 9, sección 9.3** (23/12/2026):
  - `reemplazado`, la sustitución ingenua del ejemplo y de 9-3-03, son las reglas 1 a 5 con la 5 en
    toda λ que no liga `x`: respeta la regla 4 y no mira la 6, como «sin la regla 6» de la 6.4. La
    versión que tampoco para en λx (el primer intento de *Types and Programming Languages*) va en
    el texto, sin ejecutar. Así, en 9-3-03, toda diferencia salvo α con `sustituido` es una captura;
  - el ejemplo no muestra el código de `nombre-nuevo`, que es el ★: muestra sus piezas y el
    renombre hecho con un nombre elegido a mano, y el texto da una tabla de sus valores;
  - `nombre-nuevo x tomados` es el `freshName` de `beta.ts`: el primero de `r1`, `r2`, … que no
    está tomado, con `r` el nombre sin sus cifras finales. En la regla 6, los tomados son las libres
    de N y las del cuerpo: `beta.ts` agrega `x`, que ya está entre las del cuerpo. La regla `v` de
    `beta.ts` para `+`, `-` y `.` no hace falta: las variables de la cátedra empiezan con letra;
  - Verificar compara `nombre-nuevo` letra por letra; `sustituido`, letra por letra en las reglas 1
    a 3 y en seis casos de la regla 6 sin otras ligadas que el parámetro (donde también pasa una
    solución que toma como ocupados todos los nombres que aparecen, como P5-CE9), y salvo α en los
    demás, con la propiedad de las libres sobre cada subtérmino de las tres colecciones. Una
    solución que renombra de más pasa, y «Lo que Verificar no ve» lo dice; la etapa 9.4 trae la
    referencia, que es la que coincide con `beta.ts`;
  - 9-3-02 devuelve el par `(resultado regla …)`, con las reglas en preorden, la regla 6 seguida de
    las del renombre y después las de la sustitución, y la regla 5 entrando siempre en el cuerpo;
    las reglas se comparan exactas y el resultado salvo α;
  - 9-3-03 agrega la parte C, una tabla `clasificar` («notar cuál» del catálogo), y el bloque trae
    `alfa-equivalentes?` de 6-4-21 y `renombrado-siempre`, que renombra toda λ que no liga `x`;
  - 9-3-04 recibe la tabla de 3.9 `((x1 . n1) …)` con claves distintas; el nombre nuevo evita
    también las claves que quedan, que de otro modo lo sustituirían; la tabla `clasificar` compara
    con sustituir de a una, primero x1 y después x2.
- **Capítulo 9, sección 9.4** (23/12/2026):
  - el ejemplo trae `redex?` y `reducido` (la regla β, con `sustituido`) y hace a mano, con
    selectores y constructores, el paso de cada orden sobre λz.((λx.(x x)) ((λy.y) z)), con la
    traza; no muestra el código recursivo de `paso-normal`, que es el ★, como la 9.3 no mostró
    `nombre-nuevo`;
  - `redexes` da la lista en preorden (cada redex antes que los que tiene adentro; de dos que no
    se contienen, el de la izquierda), y un redex que aparece en dos lugares va dos veces; Verificar
    la compara exacta porque el enunciado fija el orden, y normaliza los booleanos de `redex?` y
    `forma-normal?`;
  - `paso-aplicativo` reduce el primer redex del preorden sin otro adentro: en una aplicación,
    primero el operador, después el operando y al final el redex mismo, como 6.5 y 6-5-01; los dos
    órdenes entran en las λ. Los dos pasos devuelven `#f` en una forma normal (no el mismo
    término), para distinguir el paso de Ω;
  - 9-4-02 compara los pasos letra por letra: el bloque trae `sustituido` de 9-3-01 y el enunciado
    dice reducir con ella; las pruebas siguen los seis primeros pasos de cada término de las tres
    colecciones en los dos órdenes;
  - 9-4-03: `(paso-segun lugares listo?)`, con `lugares` una lista de `redex`, `operador`,
    `operando` y `cuerpo` (en una aplicación gana el primero que da un paso; `cuerpo` deja entrar
    en las λ) y `listo?` el predicado del argumento. Normal, aplicativo, por nombre
    `'(redex operador)` y por valor `'(operador operando redex)` con `valor?` (λ o variable). Con
    variables libres, por valor reduce el operando de ((x y) N) aunque (x y) no sea un valor, y los
    contextos de 9-4-04 no: coinciden en los términos cerrados, y la solución lo dice;
  - 9-4-03, parte C: la llamada por necesidad queda en una tabla `clasificar` (cuántas veces se
    reduce el argumento con cada estrategia), y su reducción va al intérprete perezoso de la Parte
    III, la opción que el catálogo dejaba; la parte B es otra tabla `clasificar` (a dónde llega cada
    estrategia si se repite su paso);
  - 9-4-04: el agujero se escribe `()`, la lista vacía (R5RS reserva los corchetes, y `()` no es un
    término); los contextos son los de PLLC, E = [] | (E M) | (V E) con V una λ o una variable;
    `particion` da el par `(contexto . redex)` o `#f`, y se compara exacta (la partición es única);
    el bloque trae `valor?`. El tipo `contexto` no está en `docs/notacion.md`; va a «Firmas» al
    cierre del capítulo;
  - 9-4-05: los ocho términos van en la notación de la cátedra en los pedidos de las filas, no
    dibujados como decía el catálogo; dos tablas `escribir` con `; comparar: alfa`.
- **Capítulo 9, sección 9.5** (24/12/2026):
  - el tope cuenta los pasos permitidos, como `MAX_STEPS` de `beta.ts`: un término que necesita
    exactamente `tope` pasos llega, y uno que necesita uno más da `sin-forma-normal`; una forma
    normal llega aun con tope 0 (el paso se mira antes que el tope). `reduccion` tiene a lo sumo
    tope + 1 términos;
  - `reduccion` de un término que no llega es el símbolo `sin-forma-normal`, no la lista cortada en
    el tope: el último de la lista es siempre una forma normal;
  - el primer ejemplo escribe `forma-normal-en-orden-normal` y su copia `-aplicativo`, que motiva la
    estrategia como argumento; el segundo usa solo esas y `pasos-en-orden-normal`, para no adelantar
    el ★. El factorial de 3 vía Y cabe en los topes de Verificar (646 pasos, 1430 nodos como
    máximo) y se usa en el texto; el ejemplo lo reduce una sola vez (unos 2 s en Hoot, y el
    navegador corta Ejecutar y Verificar a los 5 s), y cuenta los pasos del de 2;
  - Verificar de 9-5-01 usa solo `paso-normal` y `paso-aplicativo`: una solución que pregunta
    `forma-normal?` en lugar de mirar el `#f` del paso pasa, y la solución lo dice. Formas normales
    salvo α; `reduccion` por propiedades, salvo α;
  - 9-5-02: el análisis da `(termino redexes tabla reduccion)`, con el término leído en lugar del
    `valido` del catálogo (un `#t` fijo no dice nada, porque un texto inválido da `#f`); se agrega
    la parte B, `reduccion-en-texto`; dificultad (1), no (2), porque compone funciones dadas;
  - 9-5-03: el `;;; contexto` es el reductor compacto, sin la interfaz (el de las etapas ocupaba
    250 líneas en la página), y las filas responden números o `sin-forma-normal`, nunca términos;
  - 9-5-04: `booleano-de-termino` da `#t`, `#f` o el símbolo `no-es-booleano`; la tabla de la suma,
    el producto y la potencia es la parte D, `calculado`, con pruebas, no una tabla `predecir`;
    `numero-de-numeral` lee cualquier nombre, y si los dos parámetros se llaman igual, las
    apariciones son de la λ de adentro (λx.λx.x es el cero);
  - 9-5-05: las constantes son los números; el bloque trae `libre-en?`, `libres`, `sustituido` y
    `paso-normal` con la cláusula `((constante? t) ...)` para completar, y no trae
    `paso-aplicativo`; `forma-normal-con-topes` mira el tamaño de cada término, el primero y el
    último incluidos, como `normalForm`. El término que crece sin fin no se usa en las pruebas con
    el tope de 2000 nodos (sin ese tope, colgaba Verificar); en su lugar, una forma normal de 2003
    nodos.
- **Capítulo 9, sección 9.6** (24/12/2026):
  - el ejemplo no trae `sucesores` ni el grafo salvo α con tope, que son el ★ (como en 9.4 y 9.5):
    arma el grafo de las dos estrategias, con `assoc` y sin tope, y muestra lo que le falta (el nodo
    que ninguna estrategia elige en 6-5-06, dos filas α-equivalentes, dos «formas normales» que son
    la misma salvo α). El grafo completo de 6-5-06 va en la página, como tabla y en Mermaid;
  - `sucesores` da un término por redex, en el orden de `redexes`, con los repetidos: el grafo es un
    multigrafo, como lo definen Barendregt y Barendsen (4.20). Verificar compara en orden, salvo α;
  - `grafo-de-reduccion t tope`: filas `(nodo . (sucesores nodo))`, la del término primero, nodos
    salvo α; el tope es la mayor cantidad de nodos, y si el grafo tiene más, la respuesta es el
    símbolo `demasiados-nodos`, no `sin-forma-normal` como decía el catálogo (un grafo infinito
    puede tener forma normal: $(\lambda x.a\;\Omega_3)$). Verificar compara las tablas salvo α, sin
    mirar el orden de las filas ni el de los sucesores, y comprueba Church-Rosser en cada grafo
    completo (a lo sumo una forma normal, la del orden normal);
  - el tipo `grafo` de las firmas, que la sección 4.7 define con nodos símbolos comparados con
    `eq?`, se usa con nodos que son términos, comparados salvo α: queda para «Firmas» al cerrar el
    capítulo;
  - 9-6-02: `con-ciclo?` y `clase-del-grafo` (`termina-siempre`, `puede-no-terminar`,
    `sin-forma-normal`, `demasiados-nodos`); la tabla `clasificar` tiene cuatro opciones, no tres
    (se agrega «infinito con forma normal»), y términos propios; los tres de Barendregt y Barendsen
    quedan en la solución, sin afirmar qué forma tienen los de más de 40 nodos;
  - 9-6-03: Mermaid y no DOT, con `lineas-mermaid` (una cadena por línea) además de `texto-mermaid`
    (R5RS no tiene `\n` en las cadenas: el salto es `(string #\newline)`); las pruebas usan tablas
    escritas, no las de `grafo-de-reduccion`, cuyo orden de filas no está fijado;
  - 9-6-04: las funciones reciben la tabla, no el término (así el tope no se mezcla con la
    distancia); `reduccion-mas-corta` se prueba por propiedades; la tabla `predecir` usa un contexto
    compacto con `pasos-mas-corto` por niveles, que no es la solución pedida (sobre la tabla).
- **Revisión de los capítulos 1 a 9** (25/12/2026). Se tomó por defecto, y el autor puede
  vetar:
  - las trazas del capítulo 1 escriben `=` entre pasos, como el capítulo 2, y `⇒` solo para el
    valor (165 renglones); `docs/notacion.md` lo dice;
  - «recién» (por «solo», «apenas») y «andar» (por «funcionar») toman la forma neutra en todos
    los capítulos; en el 6 las notas de la revisión pedían dejar «recién»;
  - 6.4 y 9.2: la convención de no contar el sitio de ligadura queda como del curso, con una
    nota de cómo cuenta la cátedra;
  - datos nuevos en ejemplos que copiaban los de una fuente y que nadie más usaba:
    `3-5-insertar`, `3-8-conjuntos`, `5-4-filtrar`, `5-7-secuencias-por-mensajes` (del 7 al
    250, antes del 3 al 100 de *Concrete Abstractions*);
  - 5-7-13: la fila «(constante k) e identidad…» pasa a «nunca», sin tocar el enunciado;
  - títulos cambiados sin cambiar archivos ni anclas: 1-8-01, 1-6-38, 7-4-04 («El mejor
    primero»), 9-5-02; el encabezado de 8.2 «Recursión y orden superior, comparados» sí cambia
    su ancla;
  - los seis ejemplos de 1.9 llevan `; fuentes: —`;
  - el recuadro de Haskell de 4.7 usa `type Nodo = String`;
  - 8.2 ya no atribuye el modelo de grafos a la guía de FRBA (no está en el repositorio).

  Sin aplicar, a decidir por el autor:
  - el vocabulario de todo el curso: «chico», «saltear», «de a uno» (en el 1 se cambiaron
    solo las variantes «de a dos», «de a pares»), «turnero», «dar vuelta» (unas 245
    apariciones; en 4.5–4.7 se cambiaron unas pocas por «invertir»), «achicar», «se traba»;
  - la notación de firmas «t o #f» de los capítulos 2 a 4 frente a `(o-falso t)`;
  - los datos de las fuentes que usan las pruebas ocultas: Fixnum Days en 1.2–1.7; L-99 en
    3-3-15, 3-7-02, 3-7-33 y 3-6-02; MacLennan 10.8 en 4-6-11; *Concrete Abstractions* en
    4-6-08;
  - lo que depende de fuentes que no están en el repositorio: AIMA (F-07-007, F-07-009), las
    citas de L-99 en 4-2-14, la afirmación sobre el examen en 4-4-30, y unas trece
    afirmaciones sobre las fuentes en la práctica de 5.1–5.3;
  - comentarios y nombres dentro de las pruebas ocultas («andando», «bisabuela» en 4-2-09,
    cadenas sin tilde en el capítulo 1);
  - 4-1-47 (el título dice dos variantes y el enunciado tres), 4-2-10 (la alternativa
    `cuatro-casos` usa `error`), el arreglo en código de `tabla-de-verdad` sobre una hoja
    sola;
  - de la lectura completa de las soluciones (27/12/2026):
    - 6-3-37: la prueba «el producto de dos reales cercanos a 10» usa errores de signo
      opuesto y deja pasar el producto sin corrimiento; solo la del producto negativo lo
      rechaza (cambiarla es cambiar una prueba oculta);
    - 6-4-11: la fila «renombrar x como y ⇒ cambia» vale para la estructura de ligaduras, pero
      los dos términos reducen a la misma forma normal; λx.λy.(y x) cambiaría también el
      valor;
    - 4-5-25: con un `meta` que tiene la propiedad y no tiene `content`, la solución da `#f` y
      sigue buscando; ninguna prueba lo fija;
    - `ROJ-P6` (racionales como pares de enteros) está acreditado a 6-6-15 y parece de
      6-6-17;
    - el molde «máximo» se atribuye a 3.1 en la página de 3-9-31 y 3-9-33 y a 3.4 en el
      comentario de 3-9-31;
    - el título de 3-2-06 dice «tres respuestas distintas» y los valores son dos; 3-5-45
      nombra `big-bang`, que el curso no presenta;
    - unas treinta afirmaciones sobre las fuentes que no se pueden confirmar en el
      repositorio, listadas en «Para el autor» de cada nota;
    - sin medir en Hoot: `mí` como símbolo (3-5-34), los tiempos de 6-3-13 y 3-10-09;
  - sin medir: «altura 10» y «unas siete comparaciones» en 8.8, y que Hoot lea `jardín` como
    símbolo (8.7, visto solo en Racket);
  - para el cierre del 9: en `plan/cursos-anteriores.md`, el «formato 4» atribuye la validez
    al ejercicio 2 del parcial; en el borrador del catálogo quedan dos menciones de
    «Church-Rosser» por la unicidad de la forma normal.
- **Capítulo 9, sección 9.7** (24/12/2026):
  - la escritura sin nombres es la del ejercicio 6-4-20, sin cambios: `(λ M)`, índices desde 0 y las
    libres con su nombre, sin el contexto de nombres de Pierce. Ese contexto lo hace la lista
    `ligadas` de `en-indices-con-ligadas` cuando hace falta: para los trozos de un término, que
    pueden tener índices libres, y para comparar una sustitución con nombres con la sin nombres;
  - interfaz sin nombres nueva: `indice?`, `abstraccion-sin-nombres?`, `cuerpo-sin-nombres` y
    `crea-abstraccion-sin-nombres`; las aplicaciones y las libres usan la de 6-4-06, que tiene la
    misma forma;
  - el ejemplo trae `desplazado` en código y hace a mano la sustitución del paso β; no trae
    `sustituido-sin-nombres` ni `con-nombres`, que son la práctica (como en 9.4 a 9.6). Por eso
    9-7-02 A pide `desplazado` otra vez, sin mirar el ejemplo, como el ejercicio 6.2.7 de Pierce;
  - `(desplazado d c t)` y `(sustituido-sin-nombres s j t)`, [s/j]t, en el orden de
    `sustituido n x m`; la sustitución no baja índices (la bajada es de la regla β, como en Pierce),
    y el enunciado la define «debajo de n λ de t», para que pasen las dos maneras de contar;
  - 9-7-01: `con-nombres` elige cualquier nombre que cumpla las dos reglas, y Verificar compara los
    índices del resultado; la tabla A tiene seis términos, no cinco (se agregan el cero y uno con
    una libre), y se agrega una tabla B de vuelta, comparada salvo α;
  - 9-7-02: la tabla de sustituciones usa el contexto `(x a)`; la comparación con `sustituido`
    recorre la variable primero en dos colecciones y al final en la tercera (las tres variantes en
    las tres colecciones llevaban Verificar a 3 s);
  - 9-7-03: `forma-normal-sin-nombres t tope` con el orden normal fijo (el catálogo no lo fijaba) y
    el tope en pasos, como 9.5; las frases de TAPL-6.3.1 son una tabla `clasificar` de siete filas,
    verdadera o falsa. Bajar el resultado con corte 1 en lugar de 0 también es correcto, y la
    solución lo dice;
  - ningún tipo nuevo para «Firmas»: `termino-sin-nombres` ya está; al cerrar el capítulo conviene
    decir que un trozo puede tener índices libres.
- **Capítulo 9, sección 9.8** (27/12/2026):
  - el lenguaje: a los términos de 6.4 se agregan las constantes (números), las operaciones
    `(+ M N)`, `(- M N)`, `(* M N)` y `(= M N)`, y el condicional `(si0 M N P)`; las clases se
    distinguen por el largo y la primera palabra. `=` da 1 o 0, y el 0 hace de falso (lo pide
    9-8-02). Interfaz nueva: `constante?`; `operacion?`, `signo-de`, `primer-argumento`,
    `segundo-argumento`, `crea-operacion`; `condicional?`, `condicion-de`, `rama-cero-de`,
    `rama-otro-de`, `crea-condicional`; `valor-de-operacion` (la regla δ) y `valor?`;
  - un valor es un número o una abstracción, y una variable suelta está trabada (da `error`), como
    una variable sin definir en Scheme. En 9-4-03 una variable contaba como valor, al modo de
    Felleisen y Flatt; la solución de 9-8-01 señala la diferencia;
  - cuando se acaba el tope, el resultado es el símbolo `demasiados-pasos` (el catálogo solo
    nombraba `error`): `no-termina` es la palabra de las tablas, y `sin-forma-normal` no
    corresponde a un evaluador;
  - el ejemplo trae `valor-de`, un evaluador de gran paso que no detecta errores, y `resultado`
    (el número o el símbolo `funcion`): sin un evaluador no se puede mostrar el factorial. Por eso
    9-8-01 C, `evaluado-gran-paso`, es completar `valor-de` con los errores;
  - 9-8-01 no pide escribir el reductor de 9.5 con la regla δ: lo trae el contexto de una tabla
    `predecir`, `paso-normal-con-delta`, y las filas comparan Z por valor, Y por valor
    (`demasiados-pasos`) e Y en orden normal con el factorial de 4, el que no entraba en los topes
    de 9.5. Con cuatro partes de código la línea principal pasaba de 1 h 20;
  - `evaluado-gran-paso` no lleva tope, y Verificar la llama solo con programas que terminan;
  - 9-8-02: una sola función, `evaluado-ampliado t tope`. `(y M N)` vale lo que `(si0 M 0 N)`,
    así que una abstracción a la izquierda es un error (el `and` de Scheme la tomaría por
    verdadera); `(sea x M N)` vale lo que `((λ x N) M)` y no es recursiva. La solución traduce
    (`en-el-nucleo`) y la alternativa da reglas propias; Verificar compara solo números, `error` y
    `demasiados-pasos`, para no distinguir los dos caminos;
  - 9-8-03: listas como primitivas, que es lo que elegía el catálogo: `vacia`, `(par M N)`, los
    nombres conocidos `primero` y `resto`, que se aplican como funciones, y `(si-vacia M N P)`. El
    estudiante define un término, `mapeo-del-lenguaje`. El evaluador dado es compacto y no tiene
    la regla 6: al evaluar programas cerrados no se usa. Verificar corta en 100 pasos un mapeo que
    no termina con la lista vacía (el armado con Y);
  - 9-8-04: el error es la regla 4 de `sustituido` con `n` en lugar de `x`; el programa delator
    puede tener hasta 6 nodos (el mínimo es 5), y además se corrige la línea en el bloque;
  - 9-8-05: solo tablas; en los dos evaluadores del contexto, una variable sin valor es un error
    de Scheme, para que la fila se responda con la palabra `error` y no con un símbolo `error`;
  - la práctica va por dificultad, con 9-8-01, de dificultad (3), después de los de (2); la página
    dice que conviene empezar por él;
  - ningún diagrama, y ningún tipo nuevo para «Firmas»; al cerrar el capítulo conviene decir que
    en 9.8 un `termino` puede ser también una constante, una operación o un condicional.
