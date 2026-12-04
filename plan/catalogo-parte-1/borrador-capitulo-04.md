# Catálogo del capítulo 4 — Árboles y grafos (borrador)

Este archivo decide, para cada ítem fuente del capítulo 4, en qué ítem del curso se convierte, y
propone el plan de secciones de la semana 4. Es la entrada de quienes escriben los ejemplos y
ejercicios de cada sección. Lleva el prefijo `borrador-` para que `make catalogo` no lo haga
cumplir hasta que el capítulo esté escrito; después se renombra a `capitulo-04.md`.

**Fuentes.** Las filas de `plan/banco-de-ejercicios/*.md` con ubicación en el capítulo 4 (nueve
inventarios: Fixnum Days no tiene ninguna), los problemas de [L-99](../l-99.md) asignados al
capítulo 4 (id `L99-Pnn`), las filas de la tabla «Fuera» del
[catálogo del capítulo 1](capitulo-01.md) que mandan una parte aquí (`PF-1..7`,
empleados con sucursales, a 4.1; `UCO13-P4-E1..E7`, la conversión de vectores anidados, a 4.5; el
estado de Nim de `CA-ej-nim-pares`, a 4.1, ya acreditado en 1-3-02) y el material de FRSF citado
en [cursos-anteriores.md](../cursos-anteriores.md), sección 4 (ids `FRSF-…`, que `make catalogo`
no exige). Los ids son los de cada inventario: los de 6.001 van sin el prefijo `MIT-`.

**Lo que el estudiante ya sabe.** Del capítulo 3 ([parte-1.md](../parte-1.md)): recursión sobre
listas por casos, `concatenar`, acumuladores y `let` con nombre (3.7), conjuntos como listas sin
repetidos (3.8) y funciones finitas como listas de asociación con `assoc` y `assq` (3.9). No sabe
orden superior: `map`, `filtrar` y `plegar` llegan en el capítulo 5. Por eso aquí no se pasa una
función como argumento; donde una fuente lo hace, el ítem fija la función (un predicado o una
comparación definidos aparte) y la generalización va a «Fuera», al capítulo 5.

**Roles.**

- `texto`: ejemplo trabajado en la página de su sección (`seccion-4-M.md`), explicado a fondo (qué
  calcula, cada forma nueva, una traza de la recursión, variaciones). Archivo
  `ejemplos/capitulo-04/4-M-<nombre>.scm`, con `; ⇒ v` después de cada forma.
- `★`: ejercicio del recorrido mínimo de la semana, en la página de su sección (los capítulos 2 a 6
  conservan los ★ en el texto).
- `práctica`: ejercicio de la página `practica-4-M.md`, ordenado por dificultad.

**Ids y archivos.** Los ejemplos se llaman `4-M-<nombre>`; los ejercicios, `4-M-KK` (dos dígitos),
primero los ★ y después la práctica de dificultad (1) a (3), con archivo
`ejercicios/capitulo-04/4-M-KK-<nombre>.scm`. Nombres en castellano, kebab-case y ASCII.

**Columnas.** `fuentes` lista todos los ids fundidos en el ítem, el principal primero. Una fila
agrupada de un inventario (`NAV-13.1..13.7`, `UCO13-P5-E4..E5`…) o un ejercicio de dos partes
(`UA-P08-E7`) puede repartirse en varios ítems, y también en la tabla «Fuera»; las `notas` dicen
qué parte toma cada uno. Las `notas` también dicen la adaptación (versión pura, de Haskell, Swift,
Common Lisp, OCaml o `define-struct` a R5RS, datos propios) y el formato de respuesta:

- **Formato 1**: escribir una definición, con pruebas ocultas y Verificar. Es el formato por
  omisión y no se repite en las notas.
- **`predecir`**: tabla `;;; predecir` con corrección inmediata (decisión «Predecir el valor» con
  interacción inmediata de [parte-1.md](../parte-1.md)). Cada fila es `expresión ; ⇒ valor`; la
  respuesta puede ser `error`, `no-termina`, `procedimiento` o `nada`. Reemplaza al viejo
  `(define respuesta-N …)`, que no se usa.
- **`clasificar`**: tabla `;;; clasificar` con `; opciones:` (opción múltiple, verdadero o falso,
  «¿correcta o no?»). Reemplaza al Formato 3.
- **`escribir`**: tabla `;;; escribir`, una fila `; ? pedido` y la expresión que lo cumple; se
  compara el valor. Sirve para «escribir como dato el árbol del dibujo» y «la expresión que
  extrae…». Las restricciones de forma no se comprueban: la solución lo dice.
- Con los números de la sección 3 de `cursos-anteriores.md`: **Formato 6** (traza, como lista de
  expresiones), **Formato 7** (encontrar el error: una entrada que la versión con errores falla),
  **Formato 8** (completar el hueco), **Formato 10** (tres ejemplos de datos que cumplen un
  predicado y cubren las variantes), **Formato 11** (escribir las pruebas), **Formato 15** (la misma
  batería sobre dos representaciones) y **Formato 16** (restricción de forma).

Un archivo puede mezclar el trío de código (`propuesto`, `solucion`, `pruebas`) con tablas: el
ejercicio conserva su id.

**Movidos dentro del capítulo.** `P50` y `61A-H5.X1` (Huffman) pasan de 4.6 a 4.2: son árboles
binarios con pesos, no expresiones. `CA-8.23`–`CA-8.26` pasan de 4.1 a 4.4, con la guía telefónica
que los usa. `HtDP2e-mp-22.3` pasa de 4.6 a 4.5, con el XML. `CS2500-S23-Lab7-mp2` pasa de 4.4 a
4.5, con el JSON. `PRE-5.3` (ubicado «I-4.1 / I-4.2») va a 4.2. La nota de cada fila lo dice.

**Conteos.** 698 ids fuente del extracto (los de los inventarios y los de L-99), todos asignados:
696 en filas del catálogo y 2 solo en «Fuera»; además, 29 ids que llegan de otros
capítulos y 20 ids FRSF. 210 ítems del curso: 30 ejemplos `texto`, 13 ★ y 167 de práctica. La
tabla «Fuera» tiene 28 filas: 15 sacan ítems enteros (a los capítulos 5, 6, 7 y 10, a un recuadro
Haskell / ML, o se omiten) y 13 dejan fuera solo una parte.

**Fuentes de los bancos nuevos.** Los 87 ids de `calculo-lambda-tutoriales`, `michaelson`, `felleisen-flatt-pllc`, `articulos-enfoque` y `drawing-programs` con ubicación en el capítulo 4 (más los que otros capítulos mandan aquí) llegaron después de escribir este catálogo. Se acreditan, por afinidad temática, en la columna `fuentes` del ítem de la misma sección (la nota del ítem lo dice); los que pedían un ejercicio sin afín ocupan 6 filas nuevas de práctica (`4-1-47`, `4-1-48`, `4-1-49`, `4-1-50`, `4-2-26`, `4-6-15`). Quien escriba la sección revisa cada acreditación: si el detalle de una fuente no cabe en el ítem, se agrega al reescribir las notas.

| Sección | texto | ★ | práctica | ids fuente |
|---|---|---|---|---|
| 4.1 Registros y variantes | 6 | 2 | 48 | 282 |
| 4.2 Árboles binarios | 5 | 3 | 23 | 71 |
| 4.3 Árboles binarios de búsqueda | 3 | 1 | 11 | 50 |
| 4.4 Árboles n-arios | 4 | 1 | 29 | 75 |
| 4.5 Listas anidadas como árboles | 4 | 2 | 32 | 118 |
| 4.6 Expresiones aritméticas | 4 | 1 | 14 | 70 |
| 4.7 Grafos | 4 | 3 | 10 | 40 |
| **Total** | **30** | **13** | **167** | |

Un id fuente cuenta en cada sección donde aparece; `UA-P08-E7` está en dos filas a propósito. La
columna cuenta los ids distintos de las filas de cada sección, sin los FRSF. Las horas de la semana no
cambian: los ítems nuevos son práctica optativa.

## Plan de secciones

Revisión de la tabla 4.1–4.7 de [parte-1.md](../parte-1.md) a la luz de todas las fuentes. El
orden de las secciones no cambia. Cambian tres cosas, que se proponen al final («Cambios
propuestos al plan»): 4.1 empieza por la interfaz y deja la representación para después
(*Concrete Abstractions*); 4.6 deja al capítulo 10 el entorno, la tabla de operadores, la lectura
de notaciones y la derivada; 4.7 deja al capítulo 7 la búsqueda genérica con la agenda como
parámetro.

**Plantilla del capítulo:** «Recursión sobre un árbol» (un caso por variante; una llamada recursiva
por cada hijo). Aparece en 4.2 para árboles binarios, crece en 4.4 (árbol y bosque, recursión
mutua) y en 4.5 (tres preguntas: vacía, átomo en el `car`, lista en el `car`). Con ella crece el
recuadro «Reglas de la recursión» que empezó en 1.8: recurrir sobre las subpartes de la misma
naturaleza (4.5) y esconder la representación detrás de selectores (4.1 y 4.6), redactadas de
cero.

**Convenciones de datos.**

- **Registro:** lista etiquetada `(punto 3 4)`, con constructor `crea-punto`, selectores
  `punto-x`… y predicado `punto?`. La «regla de oro» de la cátedra: un selector por campo, y nadie
  fuera de ellos usa `car` ni `cdr` sobre el registro.
- **Árbol binario:** `(valor izq der)`, con `'()` o `'nil` como vacío (4.2) y los nombres de la
  cátedra `crea-arbol`, `crea-hoja`, `arbol-raiz`, `arbol-izq`, `arbol-der`, `arbol-vacio?`.
- **Árbol n-ario:** `(valor hijo …)`, con la hoja como `(a)`. L-99 abrevia la hoja como el símbolo
  solo: se muestra en `4-4-03` como variante.
- **Grafo:** lista de adyacencia, una función finita de 3.9: `((a b c) (b c) (c))`; también
  `(nodos aristas)` en `4-7-listas-de-adyacencia`.

### 4.1 Registros y variantes

- **Contenido.** Interfaz antes que representación: el estado de un juego se describe por lo que se
  le pregunta y lo que se le pide, y después se elige cómo guardarlo. Productos de tipos
  (constructor, selectores, predicado; la regla de oro); actualizar devolviendo un registro nuevo;
  sumas de tipos (variantes etiquetadas, despacho con `case`); un número o un error como suma; el
  tipo recursivo como puente a los árboles.
- **Texto (6).** `4-1-estado-de-un-juego` (un juego de dos pilas: actividad del guardián, interfaz,
  dos representaciones numéricas y una con pares), `4-1-registros` (punto, segmento, registro de
  personal; la regla de oro), `4-1-registro-nuevo` (actualizar sin modificar; el original sigue
  igual), `4-1-numero-o-error` (enteros aumentados con un error), `4-1-catalogo-etiquetado`
  (películas, libros y discos con etiqueta de tipo y operaciones que despachan), y
  `4-1-tipos-recursivos` (la lista como suma de vacía y par; resistencias en serie y en paralelo).
- **★ (2).** `4-1-01` figuras (círculo o rectángulo: perímetro, ¿contiene el punto?, trasladada);
  `4-1-02` la hora del día en dos representaciones (Formato 15).
- **Enfoque.** *Concrete Abstractions* 6 para el orden interfaz → representación y para el
  invariante de representación (un dato que guarda su total); MacLennan 5.1–5.2 para productos y
  sumas; HtDP para la receta (definición de datos, ejemplos, plantilla). Recuadro «La misma idea en
  Haskell / ML»: tuplas, `data` con varios constructores, registros, `Maybe`/`Either` para el
  número o error, coincidencia de patrones (la pide el programa de UTN). Los ejercicios de mundo y
  animación de HtDP se reducen a la función pura que calcula el estado siguiente.
- **Diagramas.** `dot cajas` de un registro como lista etiquetada (`(punto 3 4)`), con la
  convención de `'()` a tierra.
- **Horas.** Lectura 50 min; ★ 45 min.

### 4.2 Árboles binarios

- **Contenido.** Representación `(valor izq der)`. El primer ejemplo escribe el mismo árbol con
  `'()` y con `'nil` como vacío; después los constructores y selectores de la cátedra esconden la
  elección y el mismo código sirve para los dos. Contar nodos y hojas, altura, pertenencia, espejo,
  recorridos en preorden, inorden y posorden.
- **Texto (5).** `4-2-dos-arboles-vacios` (el mismo árbol en las dos notaciones; `arbol?` de L-99
  P54A), `4-2-constructores-y-selectores` (la barrera; `cantidad-nodos` y `pertenece-arbol?`, que
  sirven para las dos notaciones), `4-2-medir` (hoja, altura, suma), `4-2-espejo` (un árbol nuevo
  desde otro; cuadrados de las etiquetas), `4-2-recorridos` (los tres órdenes con `concatenar`;
  la versión con parámetro «sobre» como variación).
- **★ (3).** `4-2-01` contar hojas (P61), `4-2-02` nodos de un nivel (P62B), `4-2-03` ¿es
  simétrico? (P56).
- **Enfoque.** El molde «árbol» de FRSF (`FRSF-rkt01-molde6`) y la solución guiada de pertenencia
  del autor (`PDR-RES-101.a`): la guarda del árbol vacío, `and`/`or` frente a `if` anidados.
  «Pensar de a una capa» (*Concrete Abstractions*): se supone resuelto cada subárbol. Recuadro
  Haskell / ML: `data Arbol a = Vacio | Nodo a (Arbol a) (Arbol a)`, un tipo polimórfico.
- **Diagramas.** DOT del árbol dibujado (nodos y aristas) junto al `dot cajas` de la misma lista,
  con cada `'()` a tierra; un DOT por recorrido con el orden de visita numerado.
- **Horas.** Lectura 40 min; ★ 35 min.

### 4.3 Árboles binarios de búsqueda

- **Contenido.** El invariante de orden; buscar bajando por un solo subárbol; insertar devolviendo
  un árbol nuevo (el viejo sigue intacto y comparte los subárboles que no cambian); construir desde
  una lista; la forma del árbol según el orden de la lista; ordenar con un recorrido inorden.
- **Texto (3).** `4-3-buscar`, `4-3-insertar` (con el diagrama de la estructura compartida),
  `4-3-construir-y-ordenar` (L-99 P57, ordenamiento por árbol).
- **★ (1).** `4-3-01` ¿es un ABB? (con el auxiliar «¿son todos menores que v?»).
- **Enfoque.** *Concrete Abstractions* 8 (una capa, «sobre» para evitar `concatenar`, altura
  mínima). Copiar o compartir (MacLennan 3, ej. 11): sin mutación, compartir es seguro.
- **Diagramas.** DOT con el árbol viejo y el nuevo después de insertar: dos raíces, los nodos
  copiados en otro color y los compartidos una sola vez; DOT de las formas «frondosa» y «flaca».
- **Horas.** Lectura 25 min; ★ 15 min.

### 4.4 Árboles n-arios

- **Contenido.** Nodo con lista de hijos `(valor hijo …)`; recursión mutua árbol/bosque; tamaño,
  altura, buscar, caminos de la raíz a cada hoja. Dominios: árbol genealógico de descendientes y
  árbol de directorios.
- **Texto (4).** `4-4-arbol-y-bosque` (selectores, tamaño de L-99 P70C, suma y altura con dos
  funciones mutuamente recursivas; pertenencia n-aria del autor), `4-4-genealogia` (descendientes:
  cuántos, cuántas generaciones, ¿alguno de ojos claros?), `4-4-directorios` (archivos y carpetas:
  contar archivos, listar nombres), `4-4-caminos` (de la raíz a cada hoja; el camino hasta un
  objetivo o `'()`).
- **★ (1).** `4-4-01` longitud de camino interna (P71).
- **Enfoque.** HtDP 19–20 (definiciones de datos mutuamente recursivas y su plantilla doble);
  Alicante (`UA-T4-2`, la misma función con recursión mutua y, en el capítulo 5, con `map`). La
  versión con `map` se anuncia, no se escribe: es el ejemplo de 5.2. Recuadro Haskell / ML:
  `data Rosa a = Nodo a [Rosa a]`.
- **Diagramas.** DOT del árbol n-ario y del árbol de directorios (carpetas como cajas, archivos
  como elipses).
- **Horas.** Lectura 35 min; ★ 10 min.

### 4.5 Listas anidadas como árboles

- **Contenido.** Las S-expresiones son árboles: la plantilla de tres preguntas (vacía, átomo en el
  `car`, otra cosa), recursión sobre el `car` y sobre el `cdr`. `contar-atomos`, `aplanada`,
  `profundidad`, `sustituida`; igualdad de dos árboles; JSON y XML como S-expresiones en la práctica.
- **Texto (4).** `4-5-s-expresiones` (hojas frente a largo; contar átomos y apariciones con traza),
  `4-5-aplanar` (L-99 P07, con la solución guiada del autor `PDR-RES-011`), `4-5-profundidad`,
  `4-5-sustituir` (la primera de la familia «a cualquier profundidad»).
- **★ (2).** `4-5-01` invertir en todos los niveles (con `PDR-RES-007.2`), `4-5-02` ¿son iguales
  dos S-expresiones?
- **Enfoque.** *The Little Schemer* 5: cada función sale de la anterior, una serie corta de
  predicciones abre la sección (en `4-5-s-expresiones`, como actividad), y la regla «recurrir
  sobre las subpartes de la misma naturaleza». HtDP para la definición de S-expresión con átomos.
- **Diagramas.** El mismo dato como árbol (DOT) y como cajas y punteros (`dot cajas`): las hojas
  del árbol son los átomos, no los pares.
- **Horas.** Lectura 35 min; ★ 30 min.

### 4.6 Expresiones aritméticas

- **Contenido.** Árboles de expresión (constantes y operadores binarios) en notación prefija, con
  selectores que esconden la representación; valor de una expresión constante, con despacho por
  `case` sobre el operador; medidas (tamaño, altura, operadores); del árbol a la notación posfija,
  prefija e infija; variables por sustitución; expresiones lógicas y su tabla de verdad.
- **Texto (4).** `4-6-arboles-de-expresion`, `4-6-valor` (con la primera versión que recurre sobre
  el `cdr` y falla), `4-6-posfija` (posorden con parámetro «sobre»), `4-6-tabla-de-verdad` (L-99
  P47: se sustituyen las dos variables con `sustituida` de 4.5 y se evalúa).
- **★ (1).** `4-6-01` tamaño, altura y operadores de una expresión.
- **Enfoque.** MacLennan 5.5–5.9 (notaciones, árboles, a posfija, evaluar); *The Little Schemer* 6
  (cambiar de representación cambiando solo los selectores). **Proteger el capítulo 10**: el
  entorno como lista de asociación, la tabla de operadores, `if`, los errores como símbolos, la
  lectura de una notación (posfija o infija → árbol) y la derivada son etapas del evaluador; aquí
  solo se anuncian en el último párrafo. Tampoco entra nada del reductor (capítulo 9). Recuadro
  Haskell / ML: `data Expr = Num Int | Suma Expr Expr | Prod Expr Expr` y el valor por patrones.
- **Diagramas.** DOT del árbol de expresión, con los operadores en los nodos internos; el orden del
  posorden numerado.
- **Horas.** Lectura 35 min; ★ 12 min.

### 4.7 Grafos

- **Contenido.** Listas de adyacencia como función finita (3.9); dirigidos y no dirigidos;
  vecinos; pasar de la lista de aristas a la de adyacencia; recorrido en profundidad con la lista de
  visitados **pasada como argumento**; por qué la búsqueda ingenua no termina en un grafo con
  ciclos; nodos alcanzables; camino entre dos nodos con vuelta atrás; recorrido en anchura con una
  cola representada como lista.
- **Texto (4).** `4-7-listas-de-adyacencia` (L-99 P80, con los datos de la cátedra de
  `FRSF-guia2-ej41`), `4-7-profundidad` (L-99 P87; la versión ingenua se muestra `sin-ejecutar`),
  `4-7-camino` (alcanzables y un camino), `4-7-anchura` (la cola pura).
- **★ (3).** `4-7-01` todos los caminos acíclicos (P81), `4-7-02` componentes conexas (P88),
  `4-7-03` el grafo de un proceso productivo (`FRSF-parcial-1C2023-ej4`, formato del Ej. 4 de los
  parciales).
- **Enfoque.** HtDP 29 y 31 (vuelta atrás, acumulador con los visitados); 6.001 P3 (profundidad y
  anchura difieren en el orden en que se arma la agenda). **Proteger el capítulo 7**: la búsqueda
  genérica de orden superior, con la agenda como parámetro, y la ruta más corta con tope de tierra
  son del proyecto. Aquí profundidad y anchura son dos funciones de primer orden, y la observación
  de que difieren en una línea es un ejercicio de práctica.
- **Diagramas.** DOT de cada grafo (dirigido y no dirigido); DOT del árbol de búsqueda que recorre
  la profundidad, con los nodos numerados en el orden de visita.
- **Horas.** Lectura 40 min; ★ 60 min.

### Presupuesto de la semana

| Sección | texto | lectura | ★ | tiempo ★ |
|---|---|---|---|---|
| 4.1 | 6 | 50 min | 2 | 45 min |
| 4.2 | 5 | 40 min | 3 | 35 min |
| 4.3 | 3 | 25 min | 1 | 15 min |
| 4.4 | 4 | 35 min | 1 | 10 min |
| 4.5 | 4 | 35 min | 2 | 30 min |
| 4.6 | 4 | 35 min | 1 | 12 min |
| 4.7 | 4 | 40 min | 3 | 60 min |
| **Total** | **30** | **4 h 20 min** | **13** | **3 h 27 min** |

Con 4 h para el resto, la semana suma unas 11 h 45 min, dentro de 11 h ± 1. Los 13 ★ son los 6
de L-99 que [l-99.md](../l-99.md) marca para el capítulo (P61, P62B, P56, P71, P81, P88) y 7
propios: un ítem conceptual por semana (figuras y representaciones en 4.1) y problemas con la
escala del Ej. 3 de un parcial. La práctica supera las 4 h a propósito: es la reserva de la
semana, ordenada por dificultad.

## 4.1 Registros y variantes

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-1-estado-de-un-juego | texto | El estado de un juego, antes de su representación | CA-ej-nim-estado, CA-ej-nim-guardian, CA-ej-cat-socks-model, CA-ej-nim-digitos, CA-ej-nim-potencias | ejemplos/capitulo-04/4-1-estado-de-un-juego.scm | 1 | Un juego propio de dos montones de fichas, con reglas parecidas a Nim (datos propios). Abre con la actividad del guardián que lleva el estado (`::: actividad`, CA-ej-nim-guardian) y un párrafo sobre un número de modelo que guarda dos datos (CA-ej-cat-socks-model). Primero la interfaz: `crea-estado`, `fichas-en` y `estado-sin-fichas`, que devuelve un estado nuevo; con ella se escriben el total y «¿terminó?». Después tres representaciones intercambiables: un número de dos cifras, 2^n·3^m (el mismo entero significa otra cosa en otra representación) y un par; el mismo programa corre con las tres. Toma el estado de Nim que el capítulo 1 dejó de `CA-ej-nim-pares`. |
| 4-1-registros | texto | Registros: constructor, selectores y predicado | ML-5-ej1, L5-ej6, L5-ej8, L8-ej2, L9-ej1, TLS-first, TLS-a-pair?, CS2500-S23-Lab3-mp1, CS2500-S23-Lab3-mp2, CS2500-S23-Lab3-mp3, CS2500-S23-Lab3-mp4, CS2500-S23-Lab3-mp5, HtDP2e-ej-80, C211-24-Lec8, C211-24-Lec9, C211-24-Lec11, COMP210-S03-Lab02, CS017-F07-HW2, FRSF-rkt01, DP-ej-coordenadas, MIC-ej-valores-compuestos | ejemplos/capitulo-04/4-1-registros.scm | 1 | El registro como lista etiquetada: registro de personal (nombre, tarifa, horas) y su sueldo (ML-5-ej1); punto y segmento, largo de un segmento (L5-ej6, L5-ej8, L8-ej2, L9-ej1). La regla de oro de la cátedra (FRSF-rkt01). La plantilla de una función que consume un registro (HtDP2e-ej-80) y dos funciones del empleado ya resueltas: ¿gana más que el mínimo?, ¿tiene este apellido? (CS2500-S23-Lab3-mp1 a mp5, datos propios). De TLS-first y TLS-a-pair?, el par como el registro más chico: `primero`, `segundo`, `crea-par` y `par-de-dos?`. Diagrama `dot cajas` de `(punto 3 4)`. Las clases de C211, COMP210 y CS017 (solo título) se acreditan por el tema. Se acreditan además, por afinidad, de los bancos nuevos: DP-ej-coordenadas, MIC-ej-valores-compuestos. |
| 4-1-registro-nuevo | texto | Cambiar un campo es construir otro registro | L5-ej7, HtDP2e-ej-73, COMP210-S03-HW2-2, UCO-T6-LIBRO, DP-Q4.1-10, MIC-ej-coincidencia-generalizada | ejemplos/capitulo-04/4-1-registro-nuevo.scm | 1 | Un punto escalado, un punto desplazado en x e y, un libro con otro título: cada uno devuelve un registro nuevo y el original sigue igual (se muestra con `equal?` después). La versión destructiva de UCO-T6-LIBRO (`cambiar-titulo!`) se nombra en un párrafo como tema de la Parte II, sin código. Se acreditan además, por afinidad, de los bancos nuevos: DP-Q4.1-10, MIC-ej-coincidencia-generalizada. |
| 4-1-numero-o-error | texto | Un número o un error | ML-5-ej2, ML-5.10, ML-5.11, TFP-ej-tipos-de-datos, PLLC-ej-variantes, MIC-ej-errores, MIC-ej-condicional-con-tipo, MIC-ej-numeros-con-tipo, MIC-5.1, MIC-ej-ml-listas-y-tuplas, MIC-ej-ml-tipos-nuevos | ejemplos/capitulo-04/4-1-numero-o-error.scm | 1 | La suma de tipos más chica: el cociente devuelve `(numero 4)` o `(error division-por-cero)`; un predicado por variante dice cuál vino (ML-5.11); la igualdad de dos valores de una suma compara primero la etiqueta (ML-5.10). Recuadro Haskell / ML: `Maybe` y `Either`. Los errores como símbolos vuelven en el proyecto del capítulo 10. Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-tipos-de-datos, PLLC-ej-variantes, MIC-ej-errores, MIC-ej-condicional-con-tipo, MIC-ej-numeros-con-tipo, MIC-5.1, MIC-ej-ml-listas-y-tuplas, MIC-ej-ml-tipos-nuevos. |
| 4-1-catalogo-etiquetado | texto | Un catálogo con tres clases de artículos | CA-ej-catalogo-etiquetado, L10-ej4, L10-ej5, L10-ej10, L10-ej12, ML-5.15, C211-24-Lec10, TSPL-12.1.4, DP-Q3.1-5, DP-4.1-7, MIC-ej-objetos-con-tipo, MIC-ej-booleanos-con-tipo | ejemplos/capitulo-04/4-1-catalogo-etiquetado.scm | 2 | Películas, libros y discos de un catálogo propio. Un par suelto no dice qué es (L10-ej4); la etiqueta lo dice. Constructores etiquetados, un predicado por variante, operaciones genéricas (título, precio) que despachan con `case` sobre la etiqueta; el «patrón estándar» de un tipo (L10-ej5, L10-ej10, L10-ej12). La suma como par (etiqueta, valor) de MacLennan (ML-5.15). De TSPL-12.1.4, la suma genérica con despacho por tipo, en versión pura; la forma sintáctica y la tabla de operaciones por tipo van a «Fuera». Se acreditan además, por afinidad, de los bancos nuevos: DP-Q3.1-5, DP-4.1-7, MIC-ej-objetos-con-tipo, MIC-ej-booleanos-con-tipo. |
| 4-1-tipos-recursivos | texto | Tipos que se contienen a sí mismos | ML-5-ej3, ML-5.20, 61A-LIB-resist, DP-Q3.1-3, DP-Q3.3-1, PLLC-ej-condicionales-y-pares-tipados, PLLC-ej-tipos-recursivos | ejemplos/capitulo-04/4-1-tipos-recursivos.scm | 2 | La lista como suma de vacía y par (ML-5-ej3): la plantilla sale de la declaración. Valores típicos de «un número o una caja con otro valor del tipo» (ML-5.20). Resistencias en serie y en paralelo como variantes etiquetadas que se anidan (61A-LIB-resist, datos propios): la resistencia total es la primera recursión sobre un tipo con dos variantes recursivas y prepara la plantilla de 4.2. Se acreditan además, por afinidad, de los bancos nuevos: DP-Q3.1-3, DP-Q3.3-1, PLLC-ej-condicionales-y-pares-tipados, PLLC-ej-tipos-recursivos. |
| 4-1-01 | ★ | Figuras: círculo o rectángulo | COMP210-S03-HW2-3, CA-9.19, HtDP1e-ext-2, HtDP1e-ext-4, DP-ej-choque, MIC-ej-selectores | ejercicios/capitulo-04/4-1-01-figuras.scm | 2 | `(circulo centro radio)` y `(rectangulo esquina ancho alto)`, con el punto de 4-1-registros: perímetro, área, ¿contiene un punto?, la figura trasladada (un registro nuevo). De CA-9.19, los selectores genéricos de centro y área; la justificación de la estrategia va en la solución. De HtDP1e-ext-2 y ext-4, solo trasladar: dibujar y borrar están en «Fuera». Se acreditan además, por afinidad, de los bancos nuevos: DP-ej-choque, MIC-ej-selectores. |
| 4-1-02 | ★ | La hora del día en dos representaciones | 61A-MT1-1.P7a, 61A-MT1-1.P7b, 61A-MT1-1.P7c, HtDP2e-ej-77, HtDP2e-ej-81, CS2500-S23-HW3-1, MIC-7.1.i, MIC-7.1.ii, MIC-7.1.iii, MIC-10.4 | ejercicios/capitulo-04/4-1-02-hora-del-dia.scm | 2 | Formato 15. A, con `(hora h m tarde?)`: la cadena `"3:07pm"` (P7a), los minutos desde la medianoche (P7b, HtDP2e-ej-81) y la hora un minuto después, con desborde (CS2500-S23-HW3-1). B: la misma interfaz sobre un número de minutos (P7c); las mismas pruebas pasan con las dos. HtDP2e-ej-77 da la definición de datos. Se acreditan además, por afinidad, de los bancos nuevos: MIC-7.1.i, MIC-7.1.ii, MIC-7.1.iii, MIC-10.4. |
| 4-1-03 | práctica | El juego con tres montones | CA-ej-nim-tres-pilas, CA-6.11, CA-6.12 | ejercicios/capitulo-04/4-1-03-tres-montones.scm | 1 | Sigue a 4-1-estado-de-un-juego: el tercer montón en el `car` y los otros dos en un par del `cdr`; el selector por casos con `car`, `cadr` y `cddr`. Adaptar el quitar fichas, el total y la cadena que describe el estado; la jugada fija de la computadora que falla con tres montones, y su corrección (la explicación va en la solución). |
| 4-1-04 | práctica | Qué genera cada definición | HtDP2e-ej-65, CS2500-S23-HW4-1, CS2500-S23-Lab3-1, CS3-fa04-mt1-P3a, CS3-fa04-mt1-P3b, CS3-fa04-mt1-P3c, CS3-sp01-f-P6d | ejercicios/capitulo-04/4-1-04-que-genera-cada-definicion.scm | 1 | `clasificar` (constructor, selector, predicado u otra cosa) los nombres de cuatro definiciones de registros. Después, Formato 1: el tipo escuela (nombre corto, nombre completo, matrícula) con constructor, tres selectores y predicado (CS3-fa04-mt1-P3a–c). De CS3-sp01-f-P6d, una fila de `clasificar`: el nombre de la idea que deja usar un dato sin saber cómo se guarda. |
| 4-1-05 | práctica | Tres ejemplos de cada dato | HtDP2e-ej-66, HtDP2e-ej-72, HtDP2e-ej-76, HtDP2e-ej-79, HtDP2e-ej-105, HtDP2e-ej-199, CS2500-F16-Ex1-1, CS2500-F16-Ex1-2, CS2500-F17-Ex1-2, CS2500-S23-Lab3-2, CS2500-S23-HW6-6, CS2500-S23-Lab8-mp5 | ejercicios/capitulo-04/4-1-05-tres-ejemplos.scm | 1 | Formato 10: tres ejemplos distintos por definición (teléfono, fecha, pista de música, entrega con su lista de ejercicios, estado del mundo, la unión de negativos, positivos y puntos), que cumplan el predicado y cubran las variantes; HtDP2e-ej-79 suma enumeraciones e intervalos. CS2500-F16-Ex1-2: `clasificar` (¿pertenece a la unión?), con la justificación en la solución. Datos propios. |
| 4-1-06 | práctica | Valores, selectores y errores | HtDP2e-ej-127, HtDP2e-ej-126, HtDP2e-ej-71, HtDP2e-ej-63 | ejercicios/capitulo-04/4-1-06-valores-y-selectores.scm | 1 | `predecir`: selectores sobre registros simples y anidados, con `error` para un selector aplicado al tipo equivocado (HtDP2e-ej-127, ej-71). `clasificar` (¿es un valor?) para HtDP2e-ej-126. HtDP2e-ej-63: Formato 6, la traza de la distancia al origen de un punto construido. |
| 4-1-07 | práctica | Una entrada de personal | Q1-7, Q1-8, FA02-Q1-10, Q1-6, FA02-Q1-9, HtDP2e-ej-69, HtDP2e-ej-68 | ejercicios/capitulo-04/4-1-07-entrada-de-personal.scm | 1 | Una persona (apellido y nombres; salario; puesto) como lista anidada, datos propios. `escribir`: la expresión con `car` y `cdr` que llega a cada campo; después, Formato 1, los selectores con nombre (Q1-7, Q1-8). El diagrama de cajas (Q1-6, FA02-Q1-9, HtDP2e-ej-69) va en la solución como `dot cajas`. HtDP2e-ej-68 (registro plano frente a anidado) también, como discusión. Q1-6/FA02-Q1-9 y Q1-7/Q1-8/FA02-Q1-10 son las mismas preguntas en dos años. |
| 4-1-08 | práctica | Un zoológico | CS2500-S23-Lab3-3, CS2500-S23-Lab3-9, CS2500-S23-Lab3-12, CS2500-S23-Lab3-13, CS2500-S23-Lab3-14, CS2500-S23-Lab3-15 | ejercicios/capitulo-04/4-1-08-zoologico.scm | 1 | Animal (nombre, especie, edad, horas de comida), datos propios: el animal un año después (registro nuevo), ¿es hora de comer?, la edad en «años de perro», la cría (copia unos campos y reinicia otros). La plantilla va como comentario del propuesto. |
| 4-1-09 | práctica | Registros chicos con su plantilla | CS2500-S23-Lab3-4, CS2500-S23-Lab3-5, CS2500-S23-Lab3-6, CS2500-S23-Lab3-7, CS2500-S23-Lab3-8, CS2500-S23-Lab3-10, CS2500-S23-Lab3-11, HtDP2e-mp-5.8, C211-24-lab4 | ejercicios/capitulo-04/4-1-09-registros-chicos.scm | 1 | Una función por registro, escrita desde su plantilla: foto (¿es apaisada?), punto 3D (distancia al origen: Lab3-11, HtDP2e-mp-5.8), ayudante, artículo con precio, doctorando (el subsidio reasignado, en un registro nuevo: Lab3-10), libro, docente y vehículo (¿es un tomo de una colección?: C211-24-lab4). El juego de persecución de C211-24-lab4 está en «Fuera». |
| 4-1-10 | práctica | Puntos y vectores | L8-ej7, CA-6.23, HtDP2e-ej-64, HtDP2e-mp-5.6-b, CS2500-S23-Lab10-4, L8-ej6 | ejercicios/capitulo-04/4-1-10-puntos-y-vectores.scm | 1 | Suma, escala, resta y rotación de vectores (L8-ej7); vectores 3D escritos primero contra la interfaz y después con una representación elegida (CA-6.23); distancia Manhattan (HtDP2e-ej-64); el punto desplazado en x (HtDP2e-mp-5.6-b) y movido en una dirección una distancia (CS2500-S23-Lab10-4). L8-ej6 va en la solución: si cambia la representación, solo cambian constructor y selectores. |
| 4-1-11 | práctica | Listas de registros | HtDP2e-ej-167, HtDP2e-ej-168, HtDP2e-ej-169, HtDP2e-ej-170, PY-sp22-lab12.city | ejercicios/capitulo-04/4-1-11-listas-de-registros.scm | 1 | La recursión del capítulo 3 sobre una lista de registros: suma de las abscisas, cada punto una unidad más arriba, los puntos dentro de un rectángulo, la lista de teléfonos con otro código de área. Ciudades (nombre, latitud, longitud): distancia entre dos y la más cercana a un punto, datos propios. |
| 4-1-12 | práctica | Un intervalo y un par ordenado | CA-6.22, CA-7.45 | ejercicios/capitulo-04/4-1-12-intervalo-y-par-ordenado.scm | 1 | El intervalo por su interfaz: punto medio y mitad derecha. `crea-pareja` con `menor` y `mayor` en dos versiones, ordenando al construir o al seleccionar, con las mismas pruebas (Formato 15): el invariante de representación. |
| 4-1-13 | práctica | Muñecas rusas | HtDP2e-ej-154, HtDP2e-ej-155 | ejercicios/capitulo-04/4-1-13-munecas-rusas.scm | 1 | Una muñeca maciza (un color) o una que contiene otra: un registro recursivo. Los colores de afuera hacia adentro como lista y como cadena separada por comas; el color de la más interna. |
| 4-1-14 | práctica | Pelotas en movimiento | CS2500-S23-Lab5-6, CS2500-S23-Lab5-9, CS2500-S23-Lab5-10, CS2500-S23-Lab5-11, HtDP2e-mp-5.4, HtDP2e-ej-67, HtDP2e-mp-5.6-d, HtDP2e-ej-75, CS2500-S23-HW4-3f, CS2500-S23-Lab6-11, CS2500-S23-Lab8-1, CS2500-S23-Lab8-mp4, CS2500-S23-Lab8-mp6 | ejercicios/capitulo-04/4-1-14-pelotas.scm | 1 | Una pelota con posición y velocidad (registros anidados): ¿salió de la pantalla?, un tic después, con gravedad; un anillo que crece; el mundo (tiempo y lista de pelotas) un tic después, desde su plantilla (Lab8-mp4, mp6). Solo las funciones de estado siguiente, sin animación. HtDP2e-ej-75 en Formato 11: escribir las pruebas de dos funciones que cooperan. |
| 4-1-15 | práctica | Variantes chicas | HtDP2e-ej-103, HtDP2e-ej-104, HtDP2e-ej-113, CS2500-S23-HW4-2, CS2500-F17-Ex1-3, CS2500-F16-Ex1-4, C211-24-ps6a | ejercicios/capitulo-04/4-1-15-variantes-chicas.scm | 1 | Una cláusula de `case` por variante: animales del zoológico (¿cabe en la jaula?), vehículos de una flota, los predicados de tres definiciones con variantes, el precio de una película común (descuento anual con piso) o clásica, el texto de un mensaje según su clase (Formato 11 para CS2500-F17-Ex1-3), programas que son película o serie y una historia laboral recursiva (C211-24-ps6a). CS2500-F16-Ex1-4: la plantilla de una unión de número y dos registros, como comentario. |
| 4-1-16 | práctica | Planilla de sueldos | ML-5.3, HtDP2e-ej-166, PF-1..7, ML-5.1 | ejercicios/capitulo-04/4-1-16-planilla-de-sueldos.scm | 1 | El total de las tarifas de una lista de registros de personal (ML-5.3); los recibos (nombre y monto) desde los registros de trabajo (HtDP2e-ej-166); de PF-1..7, la parte que el capítulo 1 mandó aquí: empleados con sucursal y el sueldo total de una sucursal. ML-5.1: emparejar dos listas (nombres y horas) en pares para armar los registros. Datos propios. |
| 4-1-17 | práctica | Personas | FRC-U4-e | ejercicios/capitulo-04/4-1-17-personas.scm | 1 | Registro persona: ¿son tocayos?, ¿es joven?, y la cadena que la describe (en lugar de mostrarla). |
| 4-1-18 | práctica | Etiquetar y reacomodar | CA-9.7, CA-9.8, CA-9.9 | ejercicios/capitulo-04/4-1-18-etiquetar.scm | 1 | Cada elemento de una lista etiquetado con un mismo tipo (CA-9.7, con recursión: `map` llega en el capítulo 5); un nombre (lista de símbolos) con el apellido al final, y el constructor genérico que siempre lo deja al final (CA-9.8). CA-9.9 va en la solución: devolver `'()` o una etiqueta de error cuando una operación no se aplica a un tipo. |
| 4-1-19 | práctica | Sumar números o errores | ML-5.12, ML-5.27, ML-5.26 | ejercicios/capitulo-04/4-1-19-sumar-numeros-o-errores.scm | 1 | Sigue a 4-1-numero-o-error: la suma de dos valores que propaga el error si alguno lo es (ML-5.12, ML-5.27). ML-5.26 (la suma solo de valores legales) es la parte A, más corta. |
| 4-1-20 | práctica | Otra representación y la jugada como dato | CA-6.4, CA-6.5, CA-6.13 | ejercicios/capitulo-04/4-1-20-jugada-como-dato.scm | 2 | Sigue a 4-1-estado-de-un-juego. Montones de hasta 99 fichas sin tocar el resto del programa (CA-6.4, Formato 15). `predecir` qué da quitar más fichas de las que hay, y la operación corregida para que vacíe el montón (CA-6.5). El tipo jugada (fichas y montón), sus ecuaciones como pruebas y `estado-siguiente` (CA-6.13). |
| 4-1-21 | práctica | Racionales | ML-5.9, PY-sp22-lab12.rational, TEC-EX-16, 61A-F3.P2, SICP-ej-racionales | ejercicios/capitulo-04/4-1-21-racionales.scm | 2 | Un constructor que reduce por el MCD (`gcd`); suma, resta, producto, cociente, opuesto e igualdad. Parte B (61A-F3.P2): reescribir un producto que usa `caar` y `cdar` para que use solo la interfaz; Verificar no ve la restricción y la solución lo dice. Se acreditan además, por afinidad, de los bancos nuevos: SICP-ej-racionales. |
| 4-1-22 | práctica | Pares clave–valor con dos representaciones | PY-sp22-hw07.kwlist, ST98-Q1-2 | ejercicios/capitulo-04/4-1-22-clave-valor.scm | 2 | Formato 15: construir, claves, valores, agregar y primer valor de una clave, sobre una lista de pares y sobre dos listas paralelas; el código cliente no cambia. ST98-Q1-2 (un casillero que cambia de representación sin tocar a sus usuarios) da la parte B, con datos propios. |
| 4-1-23 | práctica | Alturas en metros y centímetros | CS3-fa91-mt1-P3b, CS3-fa91-mt1-P3c | ejercicios/capitulo-04/4-1-23-metros-y-centimetros.scm | 2 | Metros y centímetros en lugar de pies y pulgadas: un constructor que omite los componentes en cero y la diferencia de dos alturas con «préstamo». De Common Lisp a R5RS. |
| 4-1-24 | práctica | Alumnos y notas | FRBA-G3-E5, CS2500-F14-Ex1-3a, CS2500-F14-Ex1-3b | ejercicios/capitulo-04/4-1-24-alumnos-y-notas.scm | 2 | Un par de pares (parciales, recuperatorios) con -1 como «no rindió»: nota final, ¿recursa?, ¿recuperó?, ¿recuperó «de gusto»?, sin desarmar el dato fuera de los selectores. La solución discute el centinela frente a una variante. CS2500-F14-Ex1-3: un alumno con su lista de notas (el dato y su plantilla). |
| 4-1-25 | práctica | Ordenar registros | HtDP2e-ej-187, HtDP2e-ej-188, NAV-13.1..13.7 | ejercicios/capitulo-04/4-1-25-ordenar-registros.scm | 2 | Ordenar por inserción con una comparación auxiliar con nombre (no pasada como argumento: eso llega en 5.3): jugadores por puntaje, mensajes por fecha y por remitente. De NAV-13.1..13.7 solo 13.3 (fechas), 13.6 (personas en orden alfabético, con las tildes resueltas por una tabla propia) y 13.7 (puntos por su distancia, en una lista en vez de un vector); el resto está en «Fuera». |
| 4-1-26 | práctica | Una colección de canciones | HtDP2e-ej-200, HtDP2e-ej-202, HtDP2e-ej-203, HtDP2e-ej-204 | ejercicios/capitulo-04/4-1-26-canciones.scm | 2 | Pistas (título, álbum, duración, última escucha), datos propios: tiempo total, las de un álbum, las de un álbum escuchadas después de una fecha (comparar fechas), y, en la parte D (dificultad 3), la colección agrupada por álbum. Consultas de primer orden: el proyecto del capítulo 8 las retoma con orden superior. |
| 4-1-27 | práctica | Trenes | CS2500-F14-Ex1-4a, CS2500-F14-Ex1-4b, CHI-EJ-4.3, C211-24-lab5 | ejercicios/capitulo-04/4-1-27-trenes.scm | 2 | Locomotoras y coches como variantes (simple o doble, de pasajeros o de carga), datos propios: ¿son todos simples?, asientos libres, capacidad, carbón, pasajeros sin cama, carga promedio. De C211-24-lab5, además, la empresa y la lanzadera como registros anidados. |
| 4-1-28 | práctica | Uniones de números y cadenas | HtDP2e-mp-4.5, HtDP2e-mp-4.5-b, HtDP2e-ej-108, HtDP2e-ej-54, HtDP2e-ej-115, HtDP2e-ej-111 | ejercicios/capitulo-04/4-1-28-uniones.scm | 2 | Un cohete en reposo (una cadena) o volando (su altura), con cuenta regresiva; un semáforo peatonal con cruce y cuenta regresiva: el estado siguiente de cada uno. Constructores que verifican (la velocidad de HtDP2e-ej-111) y una igualdad de semáforos que devuelve el símbolo del argumento inválido en vez de un error (ej-115). HtDP2e-ej-54 va en la solución: por qué `string=?` falla sobre la unión y cuál es la condición precisa. |
| 4-1-29 | práctica | Un editor de texto | HtDP2e-ej-84, HtDP2e-ej-87, HtDP2e-ej-177, HtDP2e-ej-179, C211-24-ps5 | ejercicios/capitulo-04/4-1-29-editor.scm | 2 | El texto a la izquierda y a la derecha del cursor: una tecla da el editor siguiente (insertar, borrar, mover). Formato 15 con tres representaciones: dos cadenas, cadena e índice (ej-87), la izquierda invertida como lista (ej-179). De C211-24-ps5, además, domicilios (¿es de una provincia dada?, la cadena con formato, el menor código postal), con datos propios y sin `big-bang`. |
| 4-1-30 | práctica | Palabras de tres letras | HtDP2e-ej-78, HtDP2e-ej-82, HtDP1e-ext-3 | ejercicios/capitulo-04/4-1-30-palabras-de-tres-letras.scm | 2 | Un registro de tres letras con huecos (`#f`); comparar dos palabras letra por letra; en el ahorcado, la palabra revelada después de una conjetura. |
| 4-1-31 | práctica | El estado de un juego de invasores | HtDP2e-mp-6.1, HtDP2e-ej-95, HtDP2e-ej-98, HtDP2e-ej-99, CS2500-S23-Lab4-mp2, CS2500-S23-Lab4-mp5, HtDP2e-ej-88 | ejercicios/capitulo-04/4-1-31-invasores.scm | 2 | La definición de datos con variantes anidadas; `clasificar` qué variante genera cada estado (ej-95) y qué es estado y qué es constante (Lab4-mp2); ¿terminó? por aterrizaje o impacto (ej-98); el estado siguiente, con el salto del ovni dado por `(aleatorio semilla n)`: la función recibe la semilla y devuelve el estado y la semilla nueva (ej-99). Calentamiento: la mascota con posición y felicidad (ej-88) y el personaje con posición y dirección (Lab4-mp5). Sin animación. |
| 4-1-32 | práctica | El gusano | HtDP2e-ej-217, HtDP2e-ej-218 | ejercicios/capitulo-04/4-1-32-gusano.scm | 2 | Un gusano como lista de segmentos: el gusano movido (cada segmento pasa al lugar del anterior) y ¿chocó con la pared o consigo mismo? |
| 4-1-33 | práctica | Cartas y mazos | 61A-N4, CA-7.12, CA-7.16 | ejercicios/capitulo-04/4-1-33-cartas-y-mazos.scm | 2 | Una mano de cartas: primero como palabras sueltas, después con el tipo carta (rango, palo) (61A-N4, ejemplo de clase convertido en ejercicio). Un mazo que guarda su lista de cartas y su largo, para no recalcularlo (CA-7.12). CA-7.16: dos formatos de una tabla de premios; cuál conviene, pensando en el código que los usa, va en la solución. |
| 4-1-34 | práctica | Registros que guardan un total | CA-ej-chocolate-box, CA-12.9, CA-12.22, CA-12.23, CS3-fa00-f-P2a, CS3-fa00-f-P2b, CA-12.8 | ejercicios/capitulo-04/4-1-34-registros-con-total.scm | 2 | Bombones (relleno, cobertura, peso, preferencia) y cajas que guardan peso y preferencia totales: un invariante que el constructor mantiene; la mejor de dos cajas. El tipo solución (lista de cortes y costo) y la mejor de dos. Un conjunto etiquetado que guarda su cardinal: corregir su predicado y agregar un elemento (CS3-fa00-f-P2a, P2b). CA-12.8: alto y ancho de una tabla dada como vector de filas, solo con `vector-length` y `vector-ref`. |
| 4-1-35 | práctica | Montos en pesos y centavos | CA-14.22, CS2500-S23-HW3-3 | ejercicios/capitulo-04/4-1-35-montos.scm | 2 | Un precio como registro inmutable: suma de precios y la cadena del monto; dos campos frente a solo centavos (Formato 15). CS2500-S23-HW3-3: acciones (nombre, símbolo, mínimo y máximo) y su precio medio. Datos propios. |
| 4-1-36 | práctica | Una pila pura | UNAM-P3-E6, L12-ej6, UCO13-P5-E4..E5, TSPL-2.9.2, TSPL-2.9.3, CA-13.6 | ejercicios/capitulo-04/4-1-36-pila.scm | 2 | `pila-vacia`, `apilada`, `desapilada`, `cima`, `pila-vacia?`, con el contrato LIFO como pruebas y las ecuaciones de CA-13.6 (altura, apilar, desapilar). De TSPL-2.9.2 y 2.9.3, en versión pura y sin clausuras con estado: `valor-del-mensaje`, que recibe la pila y un mensaje y despacha con `case`, con un segundo nombre para `vacia?`, `ref` (el i-ésimo desde la cima) y `reemplazada` en lugar de `set!`. De UCO13-P5-E4..E5 solo el TAD; el programa con ficheros está en «Fuera». |
| 4-1-37 | práctica | Asistir y dictar clase | PY-sp22-lab12.teacher-student, COMP210-S03-Ex1-2 | ejercicios/capitulo-04/4-1-37-asistir-y-dictar.scm | 2 | Alumno y docente como registros; asistir a clase y dictarla devuelven registros nuevos. COMP210-S03-Ex1-2: `clasificar` una función correcta que entra en campos anidados en lugar de delegar en una auxiliar; la crítica va en la solución. |
| 4-1-38 | práctica | Movimientos de una cuenta | UA-P09-E4 | ejercicios/capitulo-04/4-1-38-movimientos.scm | 2 | De Swift a R5RS: variantes con datos (depósito, extracción, pago) y una recursión que devuelve el par `(saldo . conceptos)`. Sin plegado: llega en 5.6. |
| 4-1-39 | práctica | Récords y resúmenes | 6090-Q1-8, P2-12, MITP-ps4prs-8 | ejercicios/capitulo-04/4-1-39-records.scm | 2 | El porcentaje de victorias de un récord (6090-Q1-8, preguntas 8–11). El resumen de un historial de jugadas en tres niveles, construido desde tres historiales (P2-12; MITP-ps4prs-8 es la misma tarea). Datos propios, sin el torneo del dilema del prisionero. |
| 4-1-40 | práctica | Leyes de los registros | ML-5.2, ML-5.7, ML-5.8, HtDP2e-ej-70 | ejercicios/capitulo-04/4-1-40-leyes.scm | 2 | Cada ley como un predicado que la comprueba sobre ejemplos: seleccionar después de construir, la igualdad de pares por componentes, construir con un componente reemplazado. La demostración general queda para 6.8. HtDP2e-ej-70: la traza de las leyes en un registro anidado (Formato 6). |
| 4-1-41 | práctica | De patrones a selectores | ML-5-ej4, ML-5.24, ML-5.25, ML-5.28 | ejercicios/capitulo-04/4-1-41-de-patrones-a-selectores.scm | 2 | Definiciones por ecuaciones con patrones, escritas en Haskell (bloque `sin-ejecutar`), se pasan a Scheme con predicados y selectores (ML-5.24, ML-5.25); los racionales de 4-1-21 escritos así (ML-5.28). Acompaña el recuadro Haskell / ML de la sección. |
| 4-1-42 | práctica | Naturales como listas | ML-5.21, TLS-sero?, TLS-6.92-6.96, DP-ej-cifras-de-peano | ejercicios/capitulo-04/4-1-42-naturales-como-listas.scm | 2 | Cero, sucesor, predecesor y suma sobre `(() () ())`, con las mismas pruebas que la versión numérica (Formato 15). `predecir` un predicado de lista de átomos sobre una lista de esos números: una función escrita para otra representación no respeta la abstracción. Se acreditan además, por afinidad, de los bancos nuevos: DP-ej-cifras-de-peano. |
| 4-1-43 | práctica | Otro primero, otro resto | ML-5.18, ML-5.19 | ejercicios/capitulo-04/4-1-43-otro-primero-otro-resto.scm | 2 | `con-otro-primero` y `con-otro-resto` devuelven listas nuevas; con ellas, `concatenar` (comprobarla) y la lista con el elemento de una posición reemplazado (`indsubst` de MacLennan). |
| 4-1-44 | práctica | Tipos enumerados y tipos isomorfos | ML-5.13, ML-5.14, ML-5.16, ML-5.17, DP-3.1-1, DP-3.1-2, MIC-9.5 | ejercicios/capitulo-04/4-1-44-tipos-isomorfos.scm | 3 | Colores como tipo enumerado (símbolos): predicados y un `case` que cubre todos. El tipo 1+1 frente a los booleanos; T×(U+V) frente a (T×U)+(T×V); T frente a T×1: en cada caso, `ida` y `vuelta`, y las pruebas comprueban que una deshace la otra. Se acreditan además, por afinidad, de los bancos nuevos: DP-3.1-1, DP-3.1-2, MIC-9.5. |
| 4-1-45 | práctica | Polinomios | UCO13-P5-E6..E7 | ejercicios/capitulo-04/4-1-45-polinomios.scm | 3 | TAD polinomio: crear, grado, coeficiente, evaluar, y el polinomio con otro coeficiente (en lugar de `modificar!`). Formato 15: una lista densa de coeficientes y una dispersa de pares `(grado . coeficiente)`. El programa de gestión está en «Fuera». |
| 4-1-46 | práctica | Polígonos | UCO-P5-E4 | ejercicios/capitulo-04/4-1-46-poligonos.scm | 3 | Lista de vértices: el polígono con un vértice insertado o borrado en una posición (listas nuevas), perímetro y área por la fórmula de Gauss. Los ficheros están en «Fuera». |
| 4-1-47 | práctica | Fechas con dos variantes | DP-3.1-5, DP-3.1-6, DP-3.1-7, DP-3.1-8, DP-3.1-9, DP-3.1-10, DP-3.1-11, DP-3.1-12, DP-3.1-13, DP-3.3-1 | ejercicios/capitulo-04/4-1-47-fechas-dos-variantes.scm | 1 | De un banco nuevo (ejercicio). DP-3.1-5: Un tipo fecha con constructor de día, mes y año, y una variante para la fecha desconocida. DP-3.1-6: El día de una fecha. DP-3.1-7: El mes de una fecha. DP-3.1-8: El año de una fecha. DP-3.1-9: Una segunda variante de fecha hecha de tres enteros. DP-3.1-10: Pasar una fecha numérica a la variante con nombres. DP-3.1-11: Pasar una fecha con nombres a la variante numérica. DP-3.1-12: Una función que devuelve siempre la variante con nombres, reciba la que reciba. DP-3.1-13: Una función que devuelve siempre la variante numérica. DP-3.3-1: Pasar fechas del orden mes-día-año al orden día-mes-año y viceversa, con coincidencia de patrones. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |
| 4-1-48 | práctica | Coordenadas polares y cartesianas | DP-3.3-2 | ejercicios/capitulo-04/4-1-48-coordenadas-polares-cartesianas.scm | 2 | De un banco nuevo (ejercicio). DP-3.3-2: Pasar coordenadas polares a cartesianas y viceversa. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |
| 4-1-49 | práctica | Sumar y restar romanos del 1 al 9 | DP-4.2-3 | ejercicios/capitulo-04/4-1-49-sumar-restar-romanos-1-9.scm | 2 | De un banco nuevo (ejercicio). DP-4.2-3: Sumar y restar números romanos del 1 al 9 usando solo el símbolo de la unidad y la sucesión. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |
| 4-1-50 | práctica | Números con signo | MIC-5.2.i, MIC-5.2.ii, MIC-5.2.iii | ejercicios/capitulo-04/4-1-50-numeros-signo.scm | 2 | De un banco nuevo (ejercicio). MIC-5.2.i: Números con signo como un nivel más de par (signo, valor): probadores y selectores, con versión sin tipo y con tipo; hay dos ceros. MIC-5.2.ii: Prueba de cero, sucesor y predecesor para números con signo, cubriendo positivos, negativos y los dos ceros. MIC-5.2.iii: Suma de números con signo, por casos según los signos. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 4.2 Árboles binarios

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-2-dos-arboles-vacios | texto | El mismo árbol con dos árboles vacíos | L99-P54A, FRSF-clase2411-arbol, FRSF-parcial-1C2023-ej3 | ejemplos/capitulo-04/4-2-dos-arboles-vacios.scm | 1 | El mismo árbol de cinco nodos escrito como `(valor izq der)` con `'()` y con `'nil` como vacío, como lo hacen la Guía 2 y la clase del 24/11 de FRSF. `arbol?` de L-99 P54A, una versión por notación: solo cambia la pregunta por el vacío. Diagrama DOT del árbol junto al `dot cajas` de la lista con `'()` (cada vacío a tierra). |
| 4-2-constructores-y-selectores | texto | Esconder la representación: constructores y selectores | FRSF-rkt01-molde6, FRSF-guia2-ej9, FRSF-guia2-ej16, PDR-RES-101.a, CA-8.2, UA-T4-3, ML-5.22, C211-24-Lec19, UA-P09-E5/E6, CS017-F17-HW11 | ejemplos/capitulo-04/4-2-constructores-y-selectores.scm | 1 | `crea-arbol`, `crea-hoja`, `arbol-raiz`, `arbol-izq`, `arbol-der`, `arbol-vacio?`, `arbol-vacio` (molde 6 de FRSF). `cantidad-nodos` (CA-8.2, FRSF-guia2-ej9) y `pertenece-arbol?` (FRSF-guia2-ej16), con la guía de `PDR-RES-101.a`: la guarda del árbol vacío y la versión con `and`/`or` frente a la de `if` anidados. Cambiando solo las dos definiciones del vacío, el mismo código corre con `'()` y con `'nil`. La suma y la lista de etiquetas tras la barrera (UA-T4-3). Plantilla «Recursión sobre un árbol». Recuadro Haskell / ML con la declaración del tipo (ML-5.22; UA-P09-E5/E6 lo hace en Swift y CS017-F17-HW11 en OCaml, solo título). C211-24-Lec19 (seguir la plantilla) se acredita por el tema. |
| 4-2-medir | texto | Hojas, altura y suma | CA-8.8, CA-8.9, UNAM-P3-E5, HtDP2e-ej-485 | ejemplos/capitulo-04/4-2-medir.scm | 1 | `hoja?` (CA-8.8); `altura` (CA-8.9, UNAM-P3-E5), con la convención fijada en el contrato (un nodo solo tiene altura 0; el vacío, −1); la suma de las etiquetas, con la traza de un árbol de tres nodos. De HtDP2e-ej-485, como variación: cuántas llamadas hace la suma, medida por el tamaño, y las formas extremas (el árbol que es una lista y el lleno). Los recorridos de UNAM-P3-E5 están en 4-2-recorridos; su plegado sobre las hojas, en «Fuera». |
| 4-2-espejo | texto | El espejo: un árbol nuevo desde otro | PRE-5.3 | ejemplos/capitulo-04/4-2-espejo.scm | 1 | El árbol con los hijos intercambiados en todos los niveles: un árbol nuevo, el original intacto. Después, el árbol con las etiquetas al cuadrado: la misma forma con otra etiqueta (PRE-5.3, `map-tree` con una función fija; la versión que recibe la función está en «Fuera», capítulo 5). Movido desde 4.1 (ubicado «I-4.1 / I-4.2»). |
| 4-2-recorridos | texto | Preorden, inorden y posorden | CA-ej-bst-preorder, CA-8.5, HtDP2e-ej-324, FRSF-guia2-ej11, FRSF-guia2-ej12, FRSF-guia2-ej13 | ejemplos/capitulo-04/4-2-recorridos.scm | 1 | Los tres órdenes con `concatenar`: difieren en dónde va la raíz. DOT del árbol con los nodos numerados en cada orden. Variación: el preorden con un parámetro «sobre» que antepone los nodos a una lista dada y evita las concatenaciones, como `reversa` con acumulador (CA-ej-bst-preorder). HtDP2e-ej-324: qué da el inorden de un ABB, como adelanto de 4.3. |
| 4-2-01 | ★ | Contar hojas | L99-P61, DP-Q3.1-2, DP-Q3.1-4 | ejercicios/capitulo-04/4-2-01-contar-hojas.scm | 1 | Basado en L-99 P61. Con los selectores de 4-2-constructores-y-selectores y `hoja?` de 4-2-medir; las pruebas usan la notación con `'()`. Se acreditan además, por afinidad, de los bancos nuevos: DP-Q3.1-2, DP-Q3.1-4. |
| 4-2-02 | ★ | Nodos de un nivel | L99-P62B, MIC-ej-arboles | ejercicios/capitulo-04/4-2-02-nodos-de-un-nivel.scm | 1 | Basado en L-99 P62B: las etiquetas del nivel n (la raíz está en el nivel 1), de izquierda a derecha. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-arboles. |
| 4-2-03 | ★ | ¿Es simétrico? | L99-P56 | ejercicios/capitulo-04/4-2-03-simetrico.scm | 2 | Basado en L-99 P56: simétrico en la forma, sin mirar las etiquetas. La solución guiada llega a un auxiliar de dos árboles, `espejos?`, y lo compara con `4-2-espejo`. |
| 4-2-04 | práctica | Lista de hojas y nodos internos | L99-P61A, L99-P62, FRC-U4-f, CS3-fa96-mt2-P6, DP-5.2-17 | ejercicios/capitulo-04/4-2-04-hojas-y-nodos-internos.scm | 1 | Basado en L-99 P61A y P62. CS3-fa96-mt2-P6 da una parte con Formato 8 (completar la lista de hojas). FRC-U4-f (datos solo en las hojas) es el mismo pedido sobre otra representación: una variación en la solución. Se acreditan además, por afinidad, de los bancos nuevos: DP-5.2-17. |
| 4-2-05 | práctica | Escribir el árbol del dibujo | CS3-fa96-mt2-P5, HtDP2e-ej-322 | ejercicios/capitulo-04/4-2-05-arbol-del-dibujo.scm | 1 | `escribir`: dado el DOT de un árbol, el dato que lo representa, con `'()` y con `'nil`. HtDP2e-ej-322: `predecir` `pertenece-arbol?` sobre dos árboles dibujados. Datos propios. |
| 4-2-06 | práctica | Un árbol de ancestros | HtDP2e-ej-310, COMP210-S03-HW5-1, HtDP2e-ej-312, HtDP2e-ej-311 | ejercicios/capitulo-04/4-2-06-ancestros.scm | 1 | Cada persona con nombre, año de nacimiento, color de ojos, padre y madre (`'()` si no se conoce), datos propios: cuántas personas, cuántos nodos contando los desconocidos (COMP210-S03-HW5-1), la lista de colores de ojos con repetidos, y la edad promedio dado el año actual (ej-311). |
| 4-2-07 | práctica | Edificios de ladrillos | CS2500-S23-HW8-1, CS2500-S23-HW8-2, CS2500-S23-HW8-3, CS2500-S23-HW8-4, CS2500-S23-HW8-5, CS2500-S23-HW8-6 | ejercicios/capitulo-04/4-2-07-ladrillos.scm | 1 | Un ladrillo de un color sostiene dos subedificios: cuántos ladrillos, la altura (cada uno mide 10), ¿hay uno de este color?, algún ladrillo de ese color o `#f`. HW8-1 (la plantilla de un árbol con cadenas en las hojas) va como comentario del propuesto. |
| 4-2-08 | práctica | Suma y máximo de un árbol con valores en las hojas | PRE-4.3.2 | ejercicios/capitulo-04/4-2-08-suma-y-maximo.scm | 1 | Otra representación: la hoja es el valor y el nodo una lista de tres. Pertenencia (el ejemplo de la fuente), suma y máximo. Su `map` y su plegado de árbol están en «Fuera» (capítulo 5). |
| 4-2-09 | práctica | Ancestros de ojos azules y el más lejano | HtDP2e-ej-313, COMP210-S03-HW6-1 | ejercicios/capitulo-04/4-2-09-ancestro-mas-lejano.scm | 2 | Sobre el árbol de 4-2-06: ¿algún ancestro propio (no la raíz) tiene ojos azules? La solución distingue dos propósitos con la misma firma. El antepasado conocido más lejano y su generación, como par (COMP210-S03-HW6-1). |
| 4-2-10 | práctica | Caminos de izquierda y derecha | HtDP2e-ej-390, HtDP2e-ej-392, CS2500-F14-Ex2-3, CS3-fa03-mt2-P5, UA-P08-E7 | ejercicios/capitulo-04/4-2-10-caminos-izquierda-derecha.scm | 2 | El subárbol al que lleva una lista de símbolos `izq` y `der` (HtDP2e-ej-390, CS2500-F14-Ex2-3), y su simplificación (ej-392); ¿hay camino a casa en un bosque de bifurcaciones?, con el lugar como tipo abstracto (CS3-fa03-mt2-P5). De UA-P08-E7, la primera parte: seguir un camino de símbolos (`izq`, `der`, `tomar`) juntando datos; su segunda parte está en 4-3-insertar. |
| 4-2-11 | práctica | Buscar sin orden | HtDP2e-ej-323, CHI-EJ-4.2, CS2500-F14-Ex2-2 | ejercicios/capitulo-04/4-2-11-buscar-sin-orden.scm | 2 | El nombre asociado a una clave en un árbol sin orden, o `#f` (ej-323). Un árbol numérico cuya hoja es un número, desde su BNF: la raíz, el valor más a la derecha y más a la izquierda, ¿contiene? (CHI-EJ-4.2). Las hojas pares, contadas (CS2500-F14-Ex2-2, con el predicado fijo: pasarlo como argumento llega en 5.1). |
| 4-2-12 | práctica | La altura con acumulador | HtDP2e-ej-498 | ejercicios/capitulo-04/4-2-12-altura-con-acumulador.scm | 2 | Formato 8: completar la versión que lleva la profundidad del nodo actual como acumulador; las mismas pruebas que `altura` de 4-2-medir. |
| 4-2-13 | práctica | ¿Completo, balanceado, con las hojas a la misma profundidad? | UA06-C6-E3, FRSF-guia2-ej10, FRSF-parcial-2C2024-balanceado | ejercicios/capitulo-04/4-2-13-completo-y-balanceado.scm | 2 | Tres predicados: todas las hojas a la misma profundidad (UA06-C6-E3), completo con un auxiliar de altura (FRSF-guia2-ej10) y balanceado (FRSF-parcial-2C2024-balanceado). La solución compara las tres definiciones con ejemplos que separan cada una. |
| 4-2-14 | práctica | Un árbol completo de n nodos | L99-P63 | ejercicios/capitulo-04/4-2-14-completo-de-n-nodos.scm | 2 | Basado en L-99 P63: construirlo, con los nodos numerados por la dirección de su posición, y decidir si un árbol dado lo es. |
| 4-2-15 | práctica | Móviles | 61A-H5.3, C211-24-ps6b | ejercicios/capitulo-04/4-2-15-moviles.scm | 2 | Constructores y selectores de un móvil, peso total, ¿está equilibrado?, y otra representación con las mismas pruebas (61A-H5.3, Formato 15). De C211-24-ps6b, el promedio de las hojas, los desequilibrios, el móvil aligerado o agrandado y uno equilibrado generado para un peso. |
| 4-2-16 | práctica | Reconstruir desde dos recorridos | L99-P68 | ejercicios/capitulo-04/4-2-16-reconstruir.scm | 2 | Basado en L-99 P68: el preorden y el inorden de un árbol, y el árbol reconstruido desde ellos (etiquetas distintas). |
| 4-2-17 | práctica | Inorden sin concatenar | CA-8.4 | ejercicios/capitulo-04/4-2-17-inorden-sin-concatenar.scm | 2 | El inorden con un parámetro «sobre», como la variación de 4-2-recorridos; Formato 16 (sin `append` ni `concatenar`), que Verificar no ve: la solución lo dice. |
| 4-2-18 | práctica | Listado con sangría | CA-13.16, CA-13.22 | ejercicios/capitulo-04/4-2-18-listado-con-sangria.scm | 2 | Versión pura: en vez de mostrar el árbol, la lista de líneas `(profundidad valor)` en preorden, con el vacío incluido (CA-13.16, sin el rango del árbol rojinegro). CA-13.22: la variante que lista solo un campo de cada registro (el título, con un selector fijo). |
| 4-2-19 | práctica | El cuadro de un torneo | C211-24-ps11a | ejercicios/capitulo-04/4-2-19-cuadro-de-torneo.scm | 2 | Separar las posiciones pares de las impares con dos funciones mutuamente recursivas, y con eso armar el cuadro de un torneo como árbol binario (los equipos en las hojas). |
| 4-2-20 | práctica | El árbol de menor peso | FRSF-guia2-ej40 | ejercicios/capitulo-04/4-2-20-menor-peso.scm | 2 | De una lista de árboles con pesos en las hojas, el de menor peso total. Datos propios. |
| 4-2-21 | práctica | Disposición en el plano | L99-P64, L99-P65 | ejercicios/capitulo-04/4-2-21-disposicion.scm | 2 | Basado en L-99 P64 (x por el inorden, y por la profundidad) y P65 (separación que se duplica en cada nivel hacia arriba): cada nodo con su par `(x . y)`. La solución dibuja el resultado con DOT y posiciones fijas. |
| 4-2-22 | práctica | Disposición compacta | L99-P66 | ejercicios/capitulo-04/4-2-22-disposicion-compacta.scm | 3 | Basado en L-99 P66: la separación mínima entre subárboles en cada nivel. |
| 4-2-23 | práctica | Un conjunto que también es un árbol | CS3-fa00-f-P3a, CS3-fa00-f-P3b | ejercicios/capitulo-04/4-2-23-conjunto-y-arbol.scm | 3 | Con el `agregar` de un conjunto de 3.8, armar un conjunto que también sea un árbol válido, con la menor suma posible (`escribir` la expresión); después el árbol que resulta, escrito como dato (P3b, el dibujo como dato). Muestra que dos representaciones pueden confundirse. |
| 4-2-24 | práctica | Recorrido por niveles | FRSF-guia2-ej35 | ejercicios/capitulo-04/4-2-24-por-niveles.scm | 3 | Las etiquetas nivel por nivel, con una lista de árboles pendientes usada como cola: adelanta el recorrido en anchura de 4.7. |
| 4-2-25 | práctica | Códigos de Huffman | L99-P50, 61A-H5.X1, SICP-ej-huffman | ejercicios/capitulo-04/4-2-25-huffman.scm | 3 | Basado en L-99 P50 y SICP 2.67–2.72. Movido desde 4.6: un árbol de Huffman es un árbol binario con pesos, no una expresión. Decodificar una lista de bits, codificar un mensaje, construir el árbol desde las frecuencias (con la inserción ordenada del capítulo 3); el costo se analiza en la solución. Datos propios. Se acreditan además, por afinidad, de los bancos nuevos: SICP-ej-huffman. |
| 4-2-26 | práctica | Igualdad y contención de árboles binarios | MIC-7.2.i, MIC-7.2.ii, MIC-10.5 | ejercicios/capitulo-04/4-2-26-igualdad-contencion-arboles-binarios.scm | 1 | De un banco nuevo (ejercicio). MIC-7.2.i: ¿Son iguales dos árboles binarios de enteros?. MIC-7.2.ii: ¿Contiene un árbol a otro como subárbol?. MIC-10.5: En LISP, comparar árboles, buscar un subárbol y recorrer de mayor a menor. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 4.3 Árboles binarios de búsqueda

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-3-buscar | texto | Buscar bajando por un solo lado | CA-ej-bst-in, HtDP2e-ej-325, L13-ej8, PY-sp15-hw7.bst-sets, SICP-ej-conjuntos-en-arboles, MIC-ej-buscar-en-arbol | ejemplos/capitulo-04/4-3-buscar.scm | 1 | El invariante de orden; `pertenece-abb?` compara con la raíz y baja por un solo subárbol (CA-ej-bst-in: pensar de a una capa). Cuántas comparaciones hace en un árbol bajo y en uno flaco (HtDP2e-ej-325), contadas como valor. Un conjunto representado como ABB: pertenencia y la lista ordenada de sus elementos (PY-sp15-hw7.bst-sets, SICP 2.63), que retoma el inorden de 4.2. Se acreditan además, por afinidad, de los bancos nuevos: SICP-ej-conjuntos-en-arboles, MIC-ej-buscar-en-arbol. |
| 4-3-insertar | texto | Insertar devuelve un árbol nuevo | CA-8.6, HtDP2e-ej-326, COMP210-S03-Ex2-1, UCO-T6-ABB, HtDP1e-ext-8, ML-3-ej11, UA-P08-E7, RFSE-ej-estructura-de-listas, MIC-ej-agregar-en-arbol | ejemplos/capitulo-04/4-3-insertar.scm | 2 | `insertado` (CA-8.6, HtDP2e-ej-326 con pares clave–nombre, UCO-T6-ABB sin duplicados): se reconstruye solo el camino de la raíz a la hoja nueva y el resto se comparte. Diagrama DOT con el árbol viejo y el nuevo, los nodos copiados de otro color y los compartidos una vez. Copiar o compartir (ML-3-ej11): sin mutación, compartir es seguro. De UA-P08-E7, la segunda parte (insertar devolviendo un árbol nuevo); la primera está en 4-2-10. COMP210-S03-Ex2-1 y HtDP1e-ext-8 dan la plantilla y las pruebas. Se acreditan además, por afinidad, de los bancos nuevos: RFSE-ej-estructura-de-listas, MIC-ej-agregar-en-arbol. |
| 4-3-construir-y-ordenar | texto | Construir desde una lista y ordenar | L99-P57, HtDP2e-ej-327, CA-8.7, CA-ej-bst-inorder, CA-8.14, MIC-ej-ineficiencia-de-listas, MIC-ej-recorrer-arbol, MIC-ej-eficiencia-de-arboles, MIC-7.2.iii, MIC-ej-ml-arboles, MIC-ej-lisp-arboles | ejemplos/capitulo-04/4-3-construir-y-ordenar.scm | 2 | `lista->abb` por inserciones sucesivas (L-99 P57, HtDP2e-ej-327); qué listas dan árboles bajos y frondosos y cuáles altos y flacos, con dos DOT (CA-8.7); el inorden de un ABB sale ordenado (CA-ej-bst-inorder), así que insertar y recorrer ordena una lista (CA-8.14). Variación: con una lista ya ordenada el árbol es una lista y el orden deja de ser rápido. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-ineficiencia-de-listas, MIC-ej-recorrer-arbol, MIC-ej-eficiencia-de-arboles, MIC-7.2.iii, MIC-ej-ml-arboles, MIC-ej-lisp-arboles. |
| 4-3-01 | ★ | ¿Es un árbol binario de búsqueda? | 61A-MT2-1.P2a, 61A-MT2-1.P2b, UA-P08-E6, DP-Q7.1-7 | ejercicios/capitulo-04/4-3-01-es-abb.scm | 2 | A: ¿son todas las etiquetas menores que v? B: ¿es un ABB?, usando A y su gemela «mayores que v». De UA-P08-E6, la otra solución: ¿está ordenado entre un mínimo y un máximo?, con las variantes acotadas de un solo lado; la solución compara cuánto recorre cada versión. Se acreditan además, por afinidad, de los bancos nuevos: DP-Q7.1-7. |
| 4-3-02 | práctica | El menor elemento | CA-8.1 | ejercicios/capitulo-04/4-3-02-menor.scm | 1 | El menor de un ABB no vacío, bajando siempre por la izquierda; el mayor, como parte B. El contrato nombra la precondición. |
| 4-3-03 | práctica | El mismo conjunto, otros árboles | 61A-L6.3 | ejercicios/capitulo-04/4-3-03-mismo-conjunto.scm | 1 | `escribir`: el árbol que resulta de insertar los mismos números en tres órdenes dados, con `insertado` de 4-3-insertar (como los árboles de la figura de SICP 2.3.3, con datos propios). |
| 4-3-04 | práctica | La suma del camino de búsqueda | USM-T4-3 | ejercicios/capitulo-04/4-3-04-suma-del-camino.scm | 2 | Buscar un valor sumando los nodos del camino, o `#f` si no está. |
| 4-3-05 | práctica | Un diccionario de palabras | TSPL-12.4-ej1, TSPL-12.4.1, TSPL-12.4.5 | ejercicios/capitulo-04/4-3-05-diccionario-de-palabras.scm | 2 | Versión pura del contador de palabras de TSPL 12.4: la entrada es una lista de cadenas (no un archivo); cada palabra se inserta en un ABB de pares `(palabra . cuenta)` que se devuelve nuevo, sin modificadores (TSPL-12.4.5), y el resultado es el inorden. Parte B: sin distinguir mayúsculas, con `string-ci<?` (TSPL-12.4.1). |
| 4-3-06 | práctica | Todos los registros con una clave | CA-ej-bst-list-by-key, CA-8.3, MIC-ej-arboles-de-registros | ejercicios/capitulo-04/4-3-06-registros-con-clave.scm | 2 | Un ABB de registros con claves repetidas; la comparación es una función con nombre que devuelve `<`, `=` o `>` (pasarla como argumento llega en 5.1). Al coincidir se siguen los dos subárboles; preorden con `concatenar`, y después sin concatenar, con un parámetro «sobre» (CA-8.3). Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-arboles-de-registros. |
| 4-3-07 | práctica | El sucesor | CA-8.30 | ejercicios/capitulo-04/4-3-07-sucesor.scm | 2 | Formato 8: completar el menor elemento mayor que un valor, o un valor por defecto si no hay. |
| 4-3-08 | práctica | Cuántos hay entre dos cotas | CA-8.31 | ejercicios/capitulo-04/4-3-08-entre-dos-cotas.scm | 2 | En un ABB con repetidos, sin recorrer las ramas que no pueden aportar. |
| 4-3-09 | práctica | Un árbol de altura mínima | CA-8.12, CA-8.13, C211-24-lab12a, TFP-ej-treesort | ejercicios/capitulo-04/4-3-09-altura-minima.scm | 2 | Desde una lista ordenada: el del medio es la raíz y las dos mitades, los subárboles (CA-8.12, C211-24-lab12a, con datos propios en lugar de los condados). El mismo conjunto de un ABB cualquiera, reacomodado con altura mínima: inorden y después construcción (CA-8.13). Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-treesort. |
| 4-3-10 | práctica | Los elementos entre dos cotas, ordenados | CA-8.32 | ejercicios/capitulo-04/4-3-10-rango-ordenado.scm | 3 | La lista ordenada de los elementos entre dos cotas, con un parámetro «sobre» y podando las ramas. |
| 4-3-11 | práctica | Borrar un elemento | TEC-T1-2.7 | ejercicios/capitulo-04/4-3-11-borrar.scm | 3 | El ABB sin un elemento, devuelto nuevo: hoja, un hijo, o dos hijos (se sube el menor del subárbol derecho). |
| 4-3-12 | práctica | Árboles rojinegros | CA-ej-red-black-insert, CA-13.15, CA-13.35 | ejercicios/capitulo-04/4-3-12-rojinegros.scm | 3 | Versión pura: la inserción devuelve un árbol nuevo y rebalancea por casos sobre el nieto, sin punteros al padre. Los invariantes de color como un predicado `rojinegro?`. `escribir`: el árbol después de cada una de seis inserciones (CA-13.15, CA-13.35, datos propios). La prueba de que la altura es logarítmica está en «Fuera». |

## 4.4 Árboles n-arios

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-4-arbol-y-bosque | texto | Un árbol, un bosque y dos funciones que se llaman entre sí | L99-P70C, UA-T4-2, UA-P08-E1, PDR-RES-101.b, C211-24-Lec20, C211-24-lab15b, WFM-ej-arbol-rotulado, DP-Q2.3-1 | ejemplos/capitulo-04/4-4-arbol-y-bosque.scm | 2 | `(valor hijo …)` tras los selectores `raiz` e `hijos`; un árbol armado solo con la barrera y un dato alcanzado con ella (UA-P08-E1). El tamaño (L-99 P70C), la suma y la altura, cada una como un par de funciones mutuamente recursivas: una para el árbol y otra para el bosque (UA-T4-2, C211-24-Lec20), con la traza de un árbol chico. La pertenencia de `PDR-RES-101.b`, en su versión con recursión mutua; la que usa `filtrar` y la comparación de cuántas evaluaciones hace cada una vuelven en 5.2. Datos: un árbol de cadenas (C211-24-lab15b). Plantilla doble en el recuadro; Haskell / ML: `data Rosa a = Nodo a [Rosa a]`. Se acreditan además, por afinidad, de los bancos nuevos: WFM-ej-arbol-rotulado, DP-Q2.3-1. |
| 4-4-genealogia | texto | Un árbol genealógico de descendientes | COMP210-S03-Lab06, HtDP2e-mp-19.2, HtDP2e-ej-315 | ejemplos/capitulo-04/4-4-genealogia.scm | 2 | Una persona con nombre, año, color de ojos y la lista de sus hijos, datos propios: cuántos descendientes, cuántas generaciones, ¿hay alguno de ojos claros? (HtDP2e-mp-19.2), la edad promedio de un bosque genealógico (ej-315). Contrasta con el árbol de ancestros de 4.2: allí cada nodo tiene dos padres; aquí, cualquier cantidad de hijos. |
| 4-4-directorios | texto | Un árbol de directorios | HtDP2e-ej-335, HtDP2e-ej-336, HtDP2e-ej-329, HtDP2e-ej-338, HtDP2e-ej-340 | ejemplos/capitulo-04/4-4-directorios.scm | 2 | El tercer modelo de HtDP: `(carpeta nombre subcarpetas archivos)`, con archivos `(archivo nombre tamaño)`. Cuántos archivos hay y por qué se puede confiar en la cuenta (ej-336); los nombres de una carpeta (ej-340). Abre con preguntas sobre un árbol dibujado (`::: actividad`, ej-329). El árbol se escribe a mano: HtDP2e-ej-338 lee el disco, aquí no hay entrada. Diagrama DOT con carpetas como cajas y archivos como elipses. |
| 4-4-caminos | texto | Caminos de la raíz a cada hoja | PY-sp21-ep07.find-in-tree, SS-ej-arbol-de-lugares | ejemplos/capitulo-04/4-4-caminos.scm | 2 | La lista de los caminos de la raíz a cada hoja, y el camino hasta un objetivo, o `'()` si no está (PY-sp21-ep07.find-in-tree). La recursión del bosque concatena los caminos de los hijos, con la raíz adelante. Se acreditan además, por afinidad, de los bancos nuevos: SS-ej-arbol-de-lugares. |
| 4-4-01 | ★ | Longitud de camino interna | L99-P71 | ejercicios/capitulo-04/4-4-01-camino-interno.scm | 1 | Basado en L-99 P71: la suma de las profundidades de todos los nodos. Con un parámetro que lleva la profundidad del nodo actual. |
| 4-4-02 | práctica | ¿Es un árbol n-ario? | L99-P70B | ejercicios/capitulo-04/4-4-02-es-arbol-nario.scm | 1 | Basado en L-99 P70B, con la representación del curso. Parte B: la abreviatura de L-99, en la que una hoja es el símbolo solo. |
| 4-4-03 | práctica | Nodos de abajo hacia arriba | L99-P72 | ejercicios/capitulo-04/4-4-03-de-abajo-hacia-arriba.scm | 1 | Basado en L-99 P72: las etiquetas en posorden. |
| 4-4-04 | práctica | Los otros dos modelos de directorios | HtDP2e-ej-330, HtDP2e-ej-331, HtDP2e-ej-332, HtDP2e-ej-333 | ejercicios/capitulo-04/4-4-04-otros-modelos.scm | 1 | El árbol de 4-4-directorios en el primer modelo (listas de nombres) y en el segundo (nombre y contenido), y la cuenta de archivos en cada uno; la solución compara las tres definiciones. |
| 4-4-05 | práctica | La mayor cantidad de hijos | 61A-MT2-1.P3, CS3-sp94-f-P6, CS2500-F17-Ex2-3, UA06-C6-E1b/E2 | ejercicios/capitulo-04/4-4-05-mayor-cantidad-de-hijos.scm | 2 | La mayor cantidad de hijos de un nodo (61A-MT2-1.P3, CS3-sp94-f-P6; las dos son la misma pregunta), el total de hijos de todos los nodos y el máximo de las etiquetas (UA06-C6-E1b/E2). Un arbusto (un número o una lista de arbustos) y su mayor ramificación (CS2500-F17-Ex2-3). |
| 4-4-06 | práctica | Preorden y apariciones | UA-P08-E2 | ejercicios/capitulo-04/4-4-06-preorden-y-apariciones.scm | 2 | Los símbolos en preorden, concatenados en uno solo; cuántas veces aparece un dato. Con recursión mutua; la versión con `map` está en «Fuera» (capítulo 5). |
| 4-4-07 | práctica | Etiquetas que cumplen | 61A-MT2-3.P3, UA-P08-E3, PY-sp22-lab14.filter-odd | ejercicios/capitulo-04/4-4-07-etiquetas-que-cumplen.scm | 2 | Con el predicado fijo (`par?`): las etiquetas que lo cumplen, las hojas que lo cumplen, ¿todas las hojas lo cumplen?, y el árbol con las etiquetas impares reemplazadas (PY-sp22-lab14.filter-odd). Las versiones que reciben el predicado están en «Fuera» (capítulo 5). |
| 4-4-08 | práctica | Caminos y niveles | UA-P08-E5 | ejercicios/capitulo-04/4-4-08-caminos-y-niveles.scm | 2 | ¿Es una lista un camino de la raíz a una hoja?; los nodos de un nivel dado (la versión n-aria de L-99 P62B). |
| 4-4-09 | práctica | Las sumas de los caminos | 61A-MT2-2.P4, CS3-sp94-mt2-P4, PY-mb-proj.tree-sums | ejercicios/capitulo-04/4-4-09-sumas-de-los-caminos.scm | 2 | En un árbol de números: la lista de las sumas de cada camino de la raíz a una hoja (PY-mb-proj.tree-sums), la mayor (61A-MT2-2.P4) y la menor (CS3-sp94-mt2-P4), sin orden superior. |
| 4-4-10 | práctica | El espejo de un árbol n-ario | UA06-C6-E4 | ejercicios/capitulo-04/4-4-10-espejo-nario.scm | 2 | Los hijos en orden inverso en todos los niveles: la versión n-aria de 4-2-espejo. |
| 4-4-11 | práctica | El árbol del mundo | 61A-N5a, 61A-F1.P3 | ejercicios/capitulo-04/4-4-11-arbol-del-mundo.scm | 2 | Países, provincias y ciudades, datos propios (ejemplo de clase convertido en ejercicio): ¿está un lugar?, el camino hasta él, el árbol con los nombres en mayúsculas (una transformación fija). 61A-F1.P3, Formato 8: completar con los selectores correctos la lista de las ciudades cuyo nombre empieza con «San». El orden de visita en anchura de 61A-N5a se anuncia para 4.7. |
| 4-4-12 | práctica | ¿Qué árbol devuelve? | 61A-F1.P4, 61A-F3.P5, HtDP1e-ext-15 | ejercicios/capitulo-04/4-4-12-que-arbol-devuelve.scm | 2 | `predecir`: el árbol que devuelve una función que acumula en cada nodo los valores de sus ancestros, y otra que suma 100 a los nodos internos y descarta el primer hijo. La respuesta es el árbol escrito como dato; la solución lo dibuja con DOT. Se acreditan además, por afinidad, de los bancos nuevos: HtDP1e-ext-15. |
| 4-4-13 | práctica | De n-ario a binario | 61A-F3.P14 | ejercicios/capitulo-04/4-4-13-de-nario-a-binario.scm | 2 | Si ningún nodo tiene más de dos hijos, el árbol binario equivalente de 4.2; si no, `#f`. |
| 4-4-14 | práctica | Al estilo Prolog | L99-P73 | ejercicios/capitulo-04/4-4-14-estilo-prolog.scm | 2 | Basado en L-99 P73: el árbol escrito como la lista de símbolos de la notación `t(X,F)` y de vuelta. |
| 4-4-15 | práctica | Directorios: más consultas | HtDP2e-ej-334, HtDP2e-ej-339, HtDP2e-ej-341 | ejercicios/capitulo-04/4-4-15-directorios-consultas.scm | 2 | Carpetas con tamaño y permiso de lectura (ej-334); ¿aparece un archivo con este nombre? (ej-339); el tamaño total, contando 1 por carpeta (ej-341). |
| 4-4-16 | práctica | Directorios: caminos | HtDP2e-ej-342, HtDP2e-ej-343, HtDP2e-ej-344 | ejercicios/capitulo-04/4-4-16-directorios-caminos.scm | 2 | El camino hasta un archivo con cierto nombre, o `#f` (ej-342); los caminos a todos los archivos (ej-343, y el desafío de ej-342, dificultad 3); la misma lista compuesta con el listado de 4-4-directorios (ej-344). |
| 4-4-17 | práctica | Una línea de ensamblado | FT98-PS2-C13, FT98-PS2-C15, FT98-PS2-C16, FT98-PS2-C17 | ejercicios/capitulo-04/4-4-17-linea-de-ensamblado.scm | 2 | Una línea como árbol de estaciones con horas, datos propios: horas totales y cantidad de estaciones; con ramas en paralelo, las horas son el máximo de los hijos más la suma de las uniones. |
| 4-4-18 | práctica | Una guía telefónica por teclado (1) | CA-ej-trie-telefonico, CA-8.23, CA-8.24, CA-8.25, CA-8.26, CA-ej-trie-consulta-con-menu | ejercicios/capitulo-04/4-4-18-guia-telefonica.scm | 2 | Movidos desde 4.1 CA-8.23–8.26. Una persona (nombre, teléfono) etiquetada con las teclas de su nombre: ¿etiquetas vacías?, la primera etiqueta, el valor con una etiqueta menos (un registro nuevo), el valor etiquetado de una persona (CA-8.23–8.26). El árbol de ocho hijos (teclas 2 a 9), con `list-ref` para el hijo de una tecla. La consulta de CA-ej-trie-consulta-con-menu en versión pura: la lista de teclas apretadas da las personas de ese nodo, sin menú ni lectura. Datos propios. |
| 4-4-19 | práctica | Una guía telefónica por teclado (2) | CA-8.18, CA-8.19 | ejercicios/capitulo-04/4-4-19-guia-contar-y-listar.scm | 2 | Cuántos valores guarda el árbol y la lista de todos, con la recursión del bosque sobre los ocho hijos; la fuente usa `map`, que llega en 5.2. |
| 4-4-20 | práctica | Palabras binarias | FRSF-guia2-ej37 | ejercicios/capitulo-04/4-4-20-palabras-binarias.scm | 2 | Un árbol que representa un lenguaje de palabras sobre `0` y `1`: ¿está una palabra en el lenguaje? |
| 4-4-21 | práctica | Recorridos con bifurcaciones | C211-24-lab11 | ejercicios/capitulo-04/4-4-21-bifurcaciones.scm | 2 | Un recorrido de tortuga (pasos y bifurcaciones) con dos funciones mutuamente recursivas: largo total, el recorrido agrandado, el irradiado. Devuelve la lista de segmentos, no un dibujo. |
| 4-4-22 | práctica | Documentos anidados | HtDP1e-ext-10, CS2500-F16-Ex2-4 | ejercicios/capitulo-04/4-4-22-documentos-anidados.scm | 2 | Una página con encabezado y un cuerpo de palabras y páginas anidadas: cuántas palabras, la lista de encabezados (HtDP1e-ext-10). Una enumeración anidada sin una palabra prohibida (CS2500-F16-Ex2-4, dificultad 3). |
| 4-4-23 | práctica | La suma de las raíces de los hijos | UA-P08-E4 | ejercicios/capitulo-04/4-4-23-raices-de-los-hijos.scm | 3 | La suma de las raíces de los hijos de un nodo; ¿cada nodo supera esa suma?; el árbol de 0 y 1 que marca dónde se cumple. |
| 4-4-24 | práctica | Uniones en paralelo y costo de las piezas | FT98-PS2-C18, FT98-PS2-C19 | ejercicios/capitulo-04/4-4-24-costo-de-piezas.scm | 3 | Sigue a 4-4-17: la línea con hojas y uniones escaladas (un árbol nuevo), y el costo de las piezas recorriendo tres árboles de la misma forma a la vez. |
| 4-4-25 | práctica | Las hojas de un árbol con valores internos | FT98-Q1-6 | ejercicios/capitulo-04/4-4-25-hojas-con-valores-internos.scm | 3 | Juntar las hojas cuando los nodos internos también tienen valores, en una sola pasada; la versión con un acumulador genérico está en «Fuera» (5.6). |
| 4-4-26 | práctica | Copiar y mover en un sistema de archivos | CHI-T11-5..7 | ejercicios/capitulo-04/4-4-26-copiar-y-mover.scm | 3 | Desde la BNF de archivos y carpetas anidadas: el árbol con un archivo copiado o movido por nombre, devuelto nuevo, y un símbolo (`no-existe`, `ya-existe`) en lugar de un error. |
| 4-4-27 | práctica | Una guía telefónica por teclado (3) | CA-8.28, CA-8.29 | ejercicios/capitulo-04/4-4-27-guia-construir.scm | 3 | Los valores etiquetados repartidos por su primera tecla, siempre en ocho listas (CA-8.28), y el árbol construido desde ellos: los de etiquetas vacías en la raíz y el resto, recursivamente, en los ocho hijos (CA-8.29). |
| 4-4-28 | práctica | Árboles de prefijos | C211-24-ps10 | ejercicios/capitulo-04/4-4-28-arboles-de-prefijos.scm | 3 | Palabras como listas de caracteres en un árbol de prefijos (árbol y bosque mutuamente recursivos): tamaño, listar, buscar, insertar (devolviendo un árbol nuevo), construir desde una lista y ordenar. |
| 4-4-29 | práctica | Ramas fractales | COMP210-S03-HW9 | ejercicios/capitulo-04/4-4-29-ramas-fractales.scm | 3 | Un segmento crece en ramas según un prototipo, n niveles: el resultado es la lista de segmentos, sin dibujo. La fábrica de funciones de crecimiento está en «Fuera» (capítulo 5). |
| 4-4-30 | práctica | Lista de materiales | FRSF-varios-ej4 | ejercicios/capitulo-04/4-4-30-lista-de-materiales.scm | 3 | Un producto se arma con piezas que se arman con otras: las materias primas, con su cantidad, para una unidad de producto. Datos propios. |

## 4.5 Listas anidadas como árboles

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-5-s-expresiones | texto | Las S-expresiones son árboles | UA-T4-1, L13-ej2, L13-ej3, FT98-PS2-T4, HtDP2e-ej-316, HtDP2e-mp-19.3, TLS-mandamiento-1c, TLS-mandamiento-4c, TLS-mandamiento-7, TLS-5.8-5.14, SICP-ej-contar-hojas | ejemplos/capitulo-04/4-5-s-expresiones.scm | 2 | Abre con una serie corta de predicciones (`::: actividad`). Una lista anidada leída como árbol, dibujada por niveles (UA-T4-1, FT98-PS2-T4): el mismo dato como DOT y como `dot cajas`. `atomo?` (HtDP2e-ej-316). `length` frente a `contar-atomos` (L13-ej2), con traza (L13-ej3); las apariciones de un símbolo (HtDP2e-mp-19.3, que usa dos funciones mutuamente recursivas: aquí la versión sobre `car` y `cdr`, y la otra como variación). La plantilla de tres preguntas (vacía, átomo en el `car`, otra cosa) y la regla de recurrir sobre el `car` y sobre el `cdr` se agregan al recuadro «Reglas de la recursión», redactadas de cero (TLS-mandamiento-1c, 4c, 7). De TLS-5.8-5.14, la comparación con las recursiones planas del capítulo 3: cuántas preguntas hace cada una y sobre qué recurre. Se acreditan además, por afinidad, de los bancos nuevos: SICP-ej-contar-hojas. |
| 4-5-aplanar | texto | Aplanar | L99-P07, FRSF-guia2-ej22, PDR-RES-011, FT98-PS2-T5, MIC-ej-aplanar | ejemplos/capitulo-04/4-5-aplanar.scm | 2 | Basado en L-99 P07 (la Guía 2 de FRSF trae el mismo, ej. 22). Sigue la solución guiada del autor (`PDR-RES-011`): qué es un átomo y los tres casos. Las hojas de izquierda a derecha de un árbol de pares (FT98-PS2-T5) son la misma función. Se acreditan además, por afinidad, de los bancos nuevos: MIC-ej-aplanar. |
| 4-5-profundidad | texto | Profundidad | HtDP2e-ej-318, FA02-Q1-22 | ejemplos/capitulo-04/4-5-profundidad.scm | 2 | La profundidad de una S-expresión (un átomo tiene 0, `'()` tiene 1); la combinación toma el máximo entre el `car` (un nivel más) y el `cdr` (el mismo nivel). Traza sobre `(a (b (c)) d)`. |
| 4-5-sustituir | texto | Sustituir a cualquier profundidad | TLS-subst-star, 61A-H4.5, PY-sp15-hw8.substitute, HtDP2e-ej-319, UCO13-P4-E13, RFSE-ej-subst, RFSE-ej-sublis | ejemplos/capitulo-04/4-5-sustituir.scm | 2 | `sustituida`: la S-expresión con un átomo reemplazado por otro en todos los niveles, con la misma forma. Es la primera de la familia «a cualquier profundidad» de la práctica (quitar, contar, insertar, pertenecer). 4-6-tabla-de-verdad la usa para dar valores a las variables. Se acreditan además, por afinidad, de los bancos nuevos: RFSE-ej-subst, RFSE-ej-sublis. |
| 4-5-01 | ★ | Invertir en todos los niveles | 61A-L5.3, PDR-RES-007.2, FA02-Q1-23 | ejercicios/capitulo-04/4-5-01-invertir-en-profundidad.scm | 2 | SICP 2.27: la lista invertida y también cada sublista. Solución guiada desde `PDR-RES-007.2` (la cabeza que es lista también se invierte; el `if` como expresión). Parte B, `clasificar`: cinco versiones (FA02-Q1-23), ¿correcta o no? |
| 4-5-02 | ★ | ¿Son iguales dos S-expresiones? | TLS-equal?, TLS-eqlist?, HtDP2e-ej-401, C311-a1-11, COMP210-S03-HW6-4 | ejercicios/capitulo-04/4-5-02-iguales.scm | 2 | `iguales?` con `eqv?` para los átomos y sin `equal?` (Formato 16, que Verificar no ve). Parte A, `predecir`: cinco casos (TLS-eqlist?). La solución parte de los nueve casos de dos listas (tres formas por argumento), los reduce, y llega a la versión de cuatro preguntas con recursión mutua (TLS-equal?); COMP210-S03-HW6-4 da las tres versiones que se comparan. |
| 4-5-03 | práctica | Dibujar y escribir listas anidadas | 61A-H5.1, UA-P07-E1, CS3-sp01-f-P6a, CS3-sp01-f-P6b | ejercicios/capitulo-04/4-5-03-dibujar-y-escribir.scm | 1 | `predecir`: `append`, `cons` y `list` sobre dos listas (SICP 2.24, 2.26) y una recursión doble que arma pares de vacíos para n = 1 (CS3-sp01-f-P6a). `escribir`: la lista de un dibujo por niveles, y el dibujo de una lista como su lista de niveles (UA-P07-E1). El diagrama de cajas para n = 2 (P6b) va en la solución, en `dot cajas`. La traza de `map` de UA-P07-E1 está en «Fuera». |
| 4-5-04 | práctica | Contar y quitar a cualquier profundidad | TLS-occur-star, UCO13-P4-E10, TLS-rember-star, UCO13-P4-E11, SS-ej-apariciones-profundas | ejercicios/capitulo-04/4-5-04-contar-y-quitar.scm | 1 | Cuántas veces aparece un átomo y la S-expresión sin él, en todos los niveles. Parte A, `predecir` con un nombre provisorio, y después elegir un nombre mejor (TLS-occur-star). La solución muestra cómo sale cada una de `sustituida`. Se acreditan además, por afinidad, de los bancos nuevos: SS-ej-apariciones-profundas. |
| 4-5-05 | práctica | Insertar a cualquier profundidad | TLS-insertR-star, TLS-insertL-star | ejercicios/capitulo-04/4-5-05-insertar.scm | 1 | Un átomo nuevo a la derecha, y después a la izquierda, de cada aparición de otro, en todos los niveles. Datos propios. |
| 4-5-06 | práctica | ¿Está a cualquier profundidad? | TLS-member-star, CS3-sp92-f-P5d, C311-F15-a1-11 | ejercicios/capitulo-04/4-5-06-esta.scm | 1 | Pertenencia con `or`; cuál de dos apariciones encuentra primero (TLS-member-star). ¿Contiene una lista anidada un símbolo marcador? (C311-F15-a1-11). ¿Está una palabra (una lista de letras) en una estructura anidada de palabras? (CS3-sp92-f-P5d, de Common Lisp). |
| 4-5-07 | práctica | Armar y desarmar anidamientos | UNAM-P2-E6, UCO13-P4-E12, TLS-shift | ejercicios/capitulo-04/4-5-07-armar-y-desarmar.scm | 1 | Un símbolo dentro de n niveles de paréntesis; la lista sin sus sublistas (solo los átomos del primer nivel); un par cuyo primer componente es un par, reacomodado hacia la derecha. |
| 4-5-08 | práctica | Reducir una lista anidada | UA-P07-E2, UA06-C6-E1a, CS2500-S23-Lab5-5, PRE-4.3.3 | ejercicios/capitulo-04/4-5-08-reducir.scm | 1 | Recursión sobre `car` y `cdr`: los símbolos concatenados en uno, ¿son todos positivos? (UA-P07-E2), el máximo de una lista anidada de números (UA06-C6-E1a), la suma de una lista de listas (CS2500-S23-Lab5-5), la pertenencia (el ejemplo de PRE-4.3.3). Las versiones con orden superior (`map*`, `foldl*`) están en «Fuera». |
| 4-5-09 | práctica | Mariposas | CS2500-F16-Ex2-3 | ejercicios/capitulo-04/4-5-09-mariposas.scm | 1 | Cuántos pares de alas tiene una «mariposa» anidada entre paréntesis. |
| 4-5-10 | práctica | Copiar un árbol de pares | TSPL-2.8-ej6, TSPL-2.8.1 | ejercicios/capitulo-04/4-5-10-copiar-arbol.scm | 1 | `copia` recorre el `car` y el `cdr` de cualquier árbol de pares, también los impropios. `predecir` qué cambia si se invierten los argumentos de `cons` (TSPL-2.8.1). |
| 4-5-11 | práctica | XML como S-expresiones | HtDP2e-ej-364, HtDP2e-ej-365, HtDP2e-ej-366, HtDP2e-ej-370, HtDP2e-ej-371 | ejercicios/capitulo-04/4-5-11-xml.scm | 1 | `escribir` dos fragmentos XML como S-expresiones (ej-364) y `predecir` qué documento representa cada S-expresión dada (ej-365, como cadena). Los selectores de nombre y contenido de un elemento (ej-366); ejemplos, predicado y selector de los elementos «palabra» (ej-370); cadenas como elementos (ej-371). |
| 4-5-12 | práctica | Sustituir varios a la vez | 61A-H4.6, PY-sp15-hw8.sub-all, PY-fa22-disc12.replace-helper | ejercicios/capitulo-04/4-5-12-sustituir-varios.scm | 2 | Con una lista de átomos viejos y otra de nuevos, en paralelo (61A-H4.6, PY-sp15-hw8.sub-all); un símbolo reemplazado por una expresión entera (PY-fa22-disc12.replace-helper, la parte pura de la macro `replace`). |
| 4-5-13 | práctica | Solo los números, solo los pares | CS3-fa96-mt2-P3, TLS-evens-only-star, UA-P07-E3 | ejercicios/capitulo-04/4-5-13-solo-los-numeros.scm | 2 | Los números a cualquier profundidad, como lista plana (Formato 8, CS3-fa96-mt2-P3); la S-expresión sin los impares, con su forma (TLS-evens-only-star); las hojas mayores que n y las palabras que empiezan con una letra dada (UA-P07-E3, con el criterio fijo; la versión que recibe el predicado está en «Fuera»). |
| 4-5-14 | práctica | La hoja más profunda | UA-P07-E4 | ejercicios/capitulo-04/4-5-14-hoja-mas-profunda.scm | 2 | La hoja más profunda y su nivel, como par. La primera parte de la fuente (sustituir) es 4-5-sustituir. |
| 4-5-15 | práctica | El átomo más a la izquierda | TLS-leftmost, RFSE-ej-ff | ejercicios/capitulo-04/4-5-15-mas-a-la-izquierda.scm | 2 | `predecir` cuatro casos, dos con `error`. El contrato describe el dominio (listas no vacías que no contienen la vacía) y por qué alcanzan dos preguntas. Se acreditan además, por afinidad, de los bancos nuevos: RFSE-ej-ff. |
| 4-5-16 | práctica | El error de un aplanar | CS3-fa92-f-P4a, CS3-fa92-f-P4b, CS3-fa92-f-P4c, CS3-fa92-f-P4d | ejercicios/capitulo-04/4-5-16-error-de-aplanar.scm | 2 | Una versión de `aplanada` con un error (de Common Lisp, reescrita): Formato 7, una entrada no vacía con la que no falla (P4a); `predecir` su valor con una lista de dos átomos (P4b); `clasificar` la causa entre varias (P4c); y la versión corregida con cambios mínimos (P4d). |
| 4-5-17 | práctica | Cuadrados en profundidad, con errores | CS3-fa96-mt2-P2a, CS3-fa96-mt2-P2b, CS3-fa96-mt2-P2c | ejercicios/capitulo-04/4-5-17-cuadrados-con-errores.scm | 2 | Una versión errónea de «cuadrados en profundidad». Formato 7: una llamada de dos elementos que resuelve bien (P2a) y una con la que no eleva ningún número (P2b); `predecir`, con `error` o `no-termina`, una llamada que falla (P2c). |
| 4-5-18 | práctica | Pares con punto | PY-sp18-hw08.nodots, PY-sp18-hw09.how-many-dots | ejercicios/capitulo-04/4-5-18-pares-con-punto.scm | 2 | Cuántos pares con punto (colas que no son listas) hay en una estructura anidada; la estructura convertida en una lista propia equivalente. |
| 4-5-19 | práctica | Equipos y escuelas | COMP210-S03-Ex1-4, COMP210-S03-HW5-2 | ejercicios/capitulo-04/4-5-19-equipos-y-escuelas.scm | 2 | Listas de listas de nombres, datos propios: consultas sobre una lista de equipos; una escuela como lista de cursos: ¿aparece un alumno?, ¿cuántas veces? |
| 4-5-20 | práctica | Matrices como listas de filas | FRBA08-G3-1.25, HtDP2e-ej-176, UCO13-P4-E1..E7 | ejercicios/capitulo-04/4-5-20-matrices.scm | 2 | Dimensiones, ¿cuadrada?, el elemento (i, j), una fila, una columna, la diagonal, los triángulos superior e inferior, ¿identidad? (FRBA08-G3-1.25); la traspuesta (HtDP2e-ej-176, parte de dificultad 3). De UCO13-P4-E1..E7, la parte que el capítulo 1 mandó aquí: vectores anidados a listas anidadas y vuelta, a cualquier profundidad. |
| 4-5-21 | práctica | Valores JSON | CS2500-S23-Lab7-mp1, CS2500-S23-Lab7-mp2, CS2500-S23-Lab7-1, CS2500-S23-Lab7-2, CS2500-S23-Lab7-3, RFSE-ej-equal | ejercicios/capitulo-04/4-5-21-json.scm | 2 | JSON como S-expresión: números, cadenas, booleanos, `(arreglo v …)` y `(objeto (nombre . v) …)`. Ejemplos (Formato 10, Lab7-mp1); la plantilla mutuamente recursiva como comentario (Lab7-mp2, movido desde 4.4); un predicado por clase de dato; la igualdad estructural; el primer valor asociado a un nombre, a cualquier profundidad. Se acreditan además, por afinidad, de los bancos nuevos: RFSE-ej-equal. |
| 4-5-22 | práctica | Datos del clima | CS2500-S23-Lab7-4, CS2500-S23-Lab7-5, CS2500-S23-Lab7-6 | ejercicios/capitulo-04/4-5-22-clima.scm | 2 | Sobre un JSON meteorológico escrito en el código, datos propios: la temperatura máxima, la humedad, la lista de descripciones del clima actual. |
| 4-5-23 | práctica | La definición de XML | HtDP2e-ej-363, HtDP2e-ej-367, HtDP2e-ej-368 | ejercicios/capitulo-04/4-5-23-definicion-de-xml.scm | 2 | La definición de XML reformulada aislando el comienzo común (ej-363) y una definición que reemplaza una firma informal con «o» (ej-368), como predicados. `clasificar` por qué la función de atributos no sigue la autorreferencia de la plantilla (ej-367). |
| 4-5-24 | práctica | Enumeraciones anidadas | HtDP2e-ej-372, HtDP2e-ej-373, HtDP2e-ej-374, HtDP2e-ej-375, HtDP2e-ej-376, HtDP2e-ej-377 | ejercicios/capitulo-04/4-5-24-enumeraciones.scm | 2 | Una enumeración XML con ítems que pueden contener otras: la presentación como lista de cadenas con sangría (en lugar de una imagen), con sus pruebas (ej-372, 373, Formato 11); reescrita con `cons` y rediseñada (ej-374); el envoltorio común movido dentro de cada cláusula (ej-375); cuántas veces aparece una palabra y la enumeración con una palabra reemplazada (ej-376, 377). |
| 4-5-25 | práctica | Buscar en un XML | HtDP2e-ej-382, HtDP2e-ej-386 | ejercicios/capitulo-04/4-5-25-buscar-en-xml.scm | 2 | La configuración XML de una máquina que alterna blanco y negro, como dato (ej-382); el contenido de un `meta` con cierto atributo, en un XML anidado (ej-386). |
| 4-5-26 | práctica | Una tabla HTML | HtDP2e-ej-234 | ejercicios/capitulo-04/4-5-26-tabla-html.scm | 2 | Desde una lista de canciones, la tabla HTML como S-expresión, datos propios. |
| 4-5-27 | práctica | Una función en vez de tres | HtDP2e-ej-317, HtDP2e-ej-320, HtDP2e-ej-328 | ejercicios/capitulo-04/4-5-27-una-en-vez-de-tres.scm | 2 | Tres funciones mutuamente recursivas sobre S-expresiones reunidas en una, con `define` internos y sin el parámetro que no cambia (ej-317); la definición de S-expresión rehecha y el conteo simplificado (ej-320); la simplificación paso a paso, con las pruebas corridas en cada paso (ej-328). |
| 4-5-28 | práctica | Un árbol binario como cadena | L99-P67 | ejercicios/capitulo-04/4-5-28-arbol-como-cadena.scm | 2 | Basado en L-99 P67: el árbol de 4.2 como la cadena `"a(b(d,e),c(,f(g,)))"` y de vuelta, con `string->list`. |
| 4-5-29 | práctica | Un árbol binario como cadena con puntos | L99-P69 | ejercicios/capitulo-04/4-5-29-cadena-con-puntos.scm | 2 | Basado en L-99 P69: la cadena en preorden con `.` por cada vacío, y de vuelta. |
| 4-5-30 | práctica | Un árbol n-ario como cadena | L99-P70 | ejercicios/capitulo-04/4-5-30-nario-como-cadena.scm | 2 | Basado en L-99 P70: la cadena con `^` para volver al padre, y de vuelta, con los árboles de 4.4. |
| 4-5-31 | práctica | Un dato escrito como cadena | TSPL-12.5.2, TSPL-12.6.4 | ejercicios/capitulo-04/4-5-31-dato-como-cadena.scm | 2 | Versión pura de TSPL 12.5 y 12.6: `como-cadena` da la representación impresa de un dato (números, símbolos, cadenas, listas y pares con punto), y `formateada` devuelve la cadena de un formato con `~a` en lugar de escribirla. |
| 4-5-32 | práctica | Mezclar dos listas anidadas de la misma forma | UA-P07-E5 | ejercicios/capitulo-04/4-5-32-mezclar.scm | 3 | Dos listas anidadas de la misma forma: mezcladas según el nivel, y combinadas hoja a hoja con la suma. La versión que recibe la operación está en «Fuera» (capítulo 5). |
| 4-5-33 | práctica | El camino de car y cdr hasta un elemento | CS3-fa02-f-P5a, CS3-fa02-f-P5b, PY-sp21-ep08.directions | ejercicios/capitulo-04/4-5-33-camino-car-cdr.scm | 3 | La expresión de `car` y `cdr` que extrae un número de una lista anidada con nombre (PY-sp21-ep08.directions), y la secuencia de `a` y `d` como lista de símbolos (CS3-fa02-f-P5a, P5b: un caso de error y el orden de las letras, Formato 7). Retoma 1-8-40. |
| 4-5-34 | práctica | Una máquina de estados descrita en XML | HtDP2e-mp-22.3 | ejercicios/capitulo-04/4-5-34-maquina-de-estados.scm | 3 | Movido desde 4.6, junto al XML. La máquina se configura con un XML (estado inicial y transiciones); el resultado es el estado final después de una lista de entradas, sin animación. Usa las funciones finitas de 3.9. |

## 4.6 Expresiones aritméticas

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-6-arboles-de-expresion | texto | Una expresión es un árbol | ML-5-ej6, ML-5-ej5, ML-5.31, HtDP2e-ej-345, CA-8.15, TLS-6.1-6.16, TLS-mandamiento-8, DP-Q3.1-1, SICP-ej-derivacion-simbolica | ejemplos/capitulo-04/4-6-arboles-de-expresion.scm | 1 | Las tres notaciones de una misma cuenta (ML-5-ej5) y su árbol, con los operadores en los nodos internos y las constantes en las hojas (ML-5-ej6); la representación como lista prefija de Scheme (ML-5.31, HtDP2e-ej-345: de la expresión al dato y vuelta). Constructores y selectores (`crea-operacion`, `operador`, `primer-operando`, `segundo-operando`, `constante?`), y la expresión de ejemplo escrita con ellos (CA-8.15). La diferencia entre la expresión y su representación citada, y cuántas subexpresiones tiene (TLS-6.1-6.16). Al recuadro «Reglas de la recursión»: esconder la representación detrás de selectores (TLS-mandamiento-8). DOT del árbol. Recuadro Haskell / ML: `data Expr`. Se acreditan además, por afinidad, de los bancos nuevos: DP-Q3.1-1, SICP-ej-derivacion-simbolica. |
| 4-6-valor | texto | El valor de una expresión constante | ML-5-ej8, ML-5.41, CA-ej-arbol-expresion, HtDP2e-ej-347, HtDP2e-ej-346, HtDP1e-ext-9, 61A-LIB-calc, L19-ej1, L19-ej2, L10-ej7, PRE-5.4, UA06-C6-E5, CS017-F07-HW4-7, TLS-value-prefijo, HtDP2e-ej-402, MIC-9.6 | ejemplos/capitulo-04/4-6-valor.scm | 2 | `valor` de un árbol de constantes con `+`, `-`, `*` y `/`: un `case` sobre el símbolo del operador aplica la primitiva al valor de los operandos (ML-5-ej8 y ML-5.41, solo la parte de constantes). Primero una versión que recurre sobre el `cdr` y falla, y su corrección (TLS-value-prefijo). Qué clase de valores resulta (HtDP2e-ej-346) y por qué un número es el caso que se trata primero (ej-402). Las etapas de un intérprete, en un párrafo: leer, analizar, evaluar, escribir (L19-ej1); la suma anidada de L19-ej2 y L10-ej7 como primera traza. De CA-ej-arbol-expresion y 61A-LIB-calc, el evaluador sin bucle lector y sin la tabla de operadores (la tabla y el contexto de ML-5-ej8 son del capítulo 10: ver «Fuera»). Se acreditan además, por afinidad, de los bancos nuevos: MIC-9.6. |
| 4-6-posfija | texto | Del árbol a la notación posfija | ML-5-ej7, ML-5.34, CA-ej-posorden-expresion, ML-10.13, ML-5.32 | ejemplos/capitulo-04/4-6-posfija.scm | 2 | El posorden de 4.2 aplicado a una expresión da la notación de las calculadoras de pila: primero con `concatenar` y después con un parámetro «sobre» (CA-ej-posorden-expresion). MacLennan da dos definiciones, por ecuaciones y por condicional (ML-5-ej7, ML-5.34); su legibilidad se compara en un párrafo (ML-5.32). ML-10.13, la misma conversión como reglas, se menciona como variación. Leer una notación y armar el árbol es una etapa del capítulo 10. |
| 4-6-tabla-de-verdad | texto | Expresiones lógicas y su tabla de verdad | L99-P47, HtDP2e-ej-348, ML-5.23 | ejemplos/capitulo-04/4-6-tabla-de-verdad.scm | 2 | Basado en L-99 P47. Fórmulas con `y`, `o`, `no` y dos variables (ML-5.23 da el tipo, HtDP2e-ej-348 el valor): para cada una de las cuatro asignaciones, `sustituida` de 4.5 reemplaza las variables por `#t` o `#f` y el `valor` lógico evalúa la fórmula constante. La tabla es una lista de filas `(a b valor)`, sin imprimir. Sin entorno: el entorno como lista de asociación es del capítulo 10. La tabla de n variables es L-99 P48, en 5.5. |
| 4-6-01 | ★ | Tamaño, altura y operadores | ML-5.36, ML-5.37, CA-8.16, CA-8.17, TFP-ej-tamano-arbol | ejercicios/capitulo-04/4-6-01-tamano-altura-operadores.scm | 1 | La cantidad de nodos (constantes, identificadores y operadores, ML-5.36), la altura (una hoja tiene 0, ML-5.37), la cantidad de operaciones (CA-8.17) y la lista de los operadores que aparecen, sin repetidos (CA-8.16, con `agregar` de 3.8). Se acreditan además, por afinidad, de los bancos nuevos: TFP-ej-tamano-arbol. |
| 4-6-02 | práctica | Trazas del valor y de la posfija | ML-5.40, L19-ej3, ML-5.33 | ejercicios/capitulo-04/4-6-02-trazas.scm | 1 | `predecir`: el argumento y el resultado de cada llamada a `valor` sobre una suma anidada (L19-ej3, ML-5.40), escritos como filas de la sesión. Formato 6: la traza de la conversión a posfija de un árbol dado (ML-5.33). |
| 4-6-03 | práctica | Cadenas con más | CS2500-F17-Ex2-4 | ejercicios/capitulo-04/4-6-03-cadenas-con-mas.scm | 1 | Un árbol binario de cadenas unidas con `+`: la cadena que resulta de concatenarlas todas. |
| 4-6-04 | práctica | La misma calculadora en notación infija | TLS-value-infijo, TLS-value-selectores, MIC-7.3 | ejercicios/capitulo-04/4-6-04-calculadora-infija.scm | 2 | Formato 15: la representación infija `(1 + (2 * 3))`, con suma, producto y potencia. Parte A, `predecir` tres valores (TLS-value-infijo). Parte B: el `valor` de 4-6-valor corre sin cambios cuando se cambian solo los selectores (TLS-value-selectores); las mismas pruebas pasan con las dos. Se acreditan además, por afinidad, de los bancos nuevos: MIC-7.3. |
| 4-6-05 | práctica | ¿Es una expresión aritmética? | TLS-numbered?, L9-ej10, ML-5.29 | ejercicios/capitulo-04/4-6-05-es-expresion.scm | 2 | Un reconocedor de expresiones infijas con números, suma, producto y potencia: la versión que mira cada subexpresión y su simplificación cuando ya se sabe que el dato es una expresión (TLS-numbered?). `clasificar` expresiones legales e ilegales (L9-ej10). Una secuencia prefija sin paréntesis, `(+ 1 * 2 3)`, ¿está completa?, siguiendo su gramática (ML-5.29). |
| 4-6-06 | práctica | Variables por sustitución | HtDP2e-ej-352, HtDP2e-ej-353, FRSF-guia2-ej36 | ejercicios/capitulo-04/4-6-06-variables-por-sustitucion.scm | 2 | Una expresión con variables: la expresión con una variable reemplazada por un número (ej-352), ¿es puramente numérica? (ej-353). Un polinomio en x como árbol de expresión: su valor en un punto, sustituyendo y evaluando, y ¿es una función impar en los puntos de una lista dada? (FRSF-guia2-ej36, con los operadores como símbolos). Evaluar con un entorno es del capítulo 10. |
| 4-6-07 | práctica | De árbol a prefija y a infija | ML-5.35, ML-5.38 | ejercicios/capitulo-04/4-6-07-prefija-e-infija.scm | 2 | La secuencia prefija sin paréntesis (ML-5.35) y la infija con todos los paréntesis (ML-5.38), como listas de símbolos, con un parámetro «sobre». |
| 4-6-08 | práctica | Gramáticas como reconocedores | CA-10.2, CA-10.3, CA-10.5 | ejercicios/capitulo-04/4-6-08-gramaticas.scm | 2 | El enunciado da las producciones EBNF y se escribe un reconocedor por gramática, una función por categoría: enteros sin signo y con signo, reales con punto decimal opcional (CA-10.2, sobre listas de caracteres); expresiones binarias en prefija, infija y posfija, la posfija sin paréntesis como la da el posorden (CA-10.3, sobre listas de símbolos). CA-10.5 (por qué algunos escriben la aplicación como una expresión seguida de cero o más) va en la solución. |
| 4-6-09 | práctica | ¿Es un let bien formado? | CA-10.4 | ejercicios/capitulo-04/4-6-09-let-bien-formado.scm | 2 | Desde las producciones de `let` (con una categoría para las ligaduras) y de `cond` (con `else` opcional al final): `let-bien-formado?` y `cond-bien-formado?` sobre formas dadas como dato. |
| 4-6-10 | práctica | Las apariciones de cada identificador | ML-5.54, UVA-P1-2 | ejercicios/capitulo-04/4-6-10-identificadores.scm | 2 | En un árbol de expresión con identificadores, la lista de asociación de cada identificador con su cantidad de apariciones (ML-5.54). De UVA-P1-2 (dificultad 3): la sintaxis abstracta de un lenguaje de juguete con `si` y `para`, como variantes, y los símbolos que usa un programa, una cláusula por variante. |
| 4-6-11 | práctica | Reglas de reescritura | ML-10-ej1, ML-10-ej2, ML-10.6, ML-10.7, ML-10.8, ML-10.9, ML-10.10 | ejercicios/capitulo-04/4-6-11-reglas-de-reescritura.scm | 2 | Aritmética con sucesor sobre árboles (MacLennan 10): por qué conviene trabajar sobre árboles y no sobre cadenas (ML-10-ej1, en el enunciado); un paso de reescritura con las reglas de suma, producto y resta (ML-10-ej2, 10.6, 10.7); cinco expresiones como árboles (ML-10.8) y su forma normal (ML-10.9); numerales decimales como listas de cifras, llevados a la forma con sucesor (ML-10.10). Adelanta la forma normal de 6.5. |
| 4-6-12 | práctica | Los paréntesis justos | ML-5.39 | ejercicios/capitulo-04/4-6-12-parentesis-justos.scm | 3 | La infija con los paréntesis mínimos según la precedencia y la asociatividad. |
| 4-6-13 | práctica | Capicúas de paridad alternada | CA-10.31 | ejercicios/capitulo-04/4-6-13-capicuas-alternadas.scm | 3 | La gramática de las cadenas de cifras que alternan par e impar y además son capicúas, y su reconocedor sobre una lista de cifras. |
| 4-6-14 | práctica | El tipo de cada parámetro | 61A-H6.X | ejercicios/capitulo-04/4-6-14-tipo-de-cada-parametro.scm | 3 | Una definición citada como dato: el tipo de cada parámetro según cómo se usa en el cuerpo (`procedimiento`, `numero`, `lista`, `desconocido` o `conflicto`). Un recorrido de una S-expresión que lleva una lista de asociación. |
| 4-6-15 | práctica | Expresiones de conjuntos como árboles | UNAM-P3-E3, UNAM-P3-E4 | ejercicios/capitulo-04/4-6-15-expresiones-conjuntos-arboles.scm | 3 | De un banco nuevo (ejercicio). UNAM-P3-E3: Tipo de expresiones de conjuntos (literal, complemento con universo 0..99, ∩, ∪, \, ×): convertir de sintaxis concreta y calcular. UNAM-P3-E4: Contención e igualdad de conjuntos sobre esas expresiones. La adaptación (versión pura, datos propios) la decide quien escriba la sección. |

## 4.7 Grafos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 4-7-listas-de-adyacencia | texto | Un grafo como función finita | L99-P80, FRSF-guia2-ej41, HtDP2e-ej-471, L13-ej10, FT98-PS6-T3, CS017-F18-HW11, DP-ej-puentes | ejemplos/capitulo-04/4-7-listas-de-adyacencia.scm | 2 | Basado en L-99 P80, con los datos de la cátedra (FRSF-guia2-ej41). La lista de adyacencia es una función finita de 3.9: `vecinos` con `assq` (HtDP2e-ej-471). Dirigido y no dirigido: en el no dirigido cada arista aparece dos veces. La forma `(nodos aristas)` y el paso de ella a la lista de adyacencia; la vuelta queda como variación. Un grafo de páginas que se enlazan como segundo ejemplo, dirigido y con ciclos (L13-ej10, FT98-PS6-T3). DOT de los dos grafos. CS017-F18-HW11 (OCaml, solo título) se acredita por el tema. Se acreditan además, por afinidad, de los bancos nuevos: DP-ej-puentes. |
| 4-7-profundidad | texto | Recorrido en profundidad con los visitados como argumento | L99-P87, HtDP2e-mp-31.2 | ejemplos/capitulo-04/4-7-profundidad.scm | 2 | Basado en L-99 P87. Primero la versión ingenua, que recorre un árbol bien y no termina en un grafo con ciclos: se muestra `sin-ejecutar`. Después la lista de visitados como argumento, que también es el resultado (sin mutación): cada llamada recibe los visitados y devuelve los visitados nuevos. ¿Están conectados dos nodos? con la misma técnica (HtDP2e-mp-31.2). DOT con los nodos numerados en el orden de visita. |
| 4-7-camino | texto | Alcanzables y un camino entre dos nodos | HtDP2e-mp-29.1, HtDP2e-ej-474, C211-24-Lec26, DP-ej-busqueda-en-grafos | ejemplos/capitulo-04/4-7-camino.scm | 2 | Los nodos alcanzables desde uno son los visitados del recorrido. Un camino de a hasta b con vuelta atrás: si un vecino no lleva a b, se prueba el siguiente, y `#f` si ninguno lleva (HtDP2e-mp-29.1, C211-24-Lec26). Las dos funciones auxiliares reunidas en una con `define` internos (HtDP2e-ej-474). Se acreditan además, por afinidad, de los bancos nuevos: DP-ej-busqueda-en-grafos. |
| 4-7-anchura | texto | Recorrido en anchura con una cola | L12-ej9, 61A-LIB-maze | ejemplos/capitulo-04/4-7-anchura.scm | 2 | Una cola pura representada como lista: entra al final y sale del frente; agregar al final cuesta el largo (L12-ej9), y la cola de dos listas queda como variación. El recorrido en anchura con la cola y los visitados como argumentos; los nodos salen por distancia. Un laberinto de casillas como grafo y el camino más corto en pasos, extendiendo todos los caminos de a uno (61A-LIB-maze, sin el bucle lector). |
| 4-7-01 | ★ | Todos los caminos acíclicos | L99-P81 | ejercicios/capitulo-04/4-7-01-caminos-aciclicos.scm | 2 | Basado en L-99 P81: todos los caminos de a hasta b sin repetir nodos, con el camino recorrido como argumento. El orden de la lista de caminos se fija en el enunciado para que las pruebas lo comparen; la solución muestra cómo compararlas como conjuntos. |
| 4-7-02 | ★ | Componentes conexas | L99-P88, USM-T4-8, FRSF-guia2-ej39 | ejercicios/capitulo-04/4-7-02-componentes-conexas.scm | 2 | Basado en L-99 P88: las componentes de un grafo no dirigido, con el recorrido en profundidad y los visitados. Cuántas son (USM-T4-8) y ¿es conexo? (FRSF-guia2-ej39). |
| 4-7-03 | ★ | El grafo de un proceso productivo | FRSF-parcial-1C2023-ej4 | ejercicios/capitulo-04/4-7-03-proceso-productivo.scm | 2 | Formato del Ej. 4 de los parciales de FRSF, datos propios: las transiciones de un proceso como aristas etiquetadas con su actividad. La transición entre dos estados, el estado al que lleva una actividad, las actividades sin repetir, y ¿es válido un recorrido dado? |
| 4-7-04 | práctica | El orden de visita, a mano | L13-ej11, P3-2d | ejercicios/capitulo-04/4-7-04-orden-de-visita.scm | 1 | `escribir`: la lista de nodos en el orden en que los visita la profundidad y la anchura, sobre un grafo dibujado (L13-ej11) y sobre la red de páginas de 4-7-listas-de-adyacencia, con un objetivo que nunca se cumple (P3-2d). |
| 4-7-05 | práctica | ¿Por qué no termina? | P3-W2, HtDP2e-ej-473, HtDP2e-ej-520, HtDP2e-ej-492 | ejercicios/capitulo-04/4-7-05-por-que-no-termina.scm | 1 | `predecir` la búsqueda ingenua sobre un árbol y sobre un grafo con ciclos (`no-termina`) (P3-W2, ej-473); `clasificar` por qué la búsqueda por niveles no entra en un bucle (ej-520). Parte B (dificultad 2): la búsqueda ingenua corregida para que responda `#f` si vuelve a un origen ya intentado (ej-492). |
| 4-7-06 | práctica | Los ciclos que pasan por un nodo | L99-P82 | ejercicios/capitulo-04/4-7-06-ciclos.scm | 1 | Basado en L-99 P82: con los caminos de 4-7-01, los que vuelven al nodo de partida. |
| 4-7-07 | práctica | Cambiar una línea | P3-1, FT98-PS6-C1, TEC-EX-26, TEC-T1-2.8, FT98-PS6-T2 | ejercicios/capitulo-04/4-7-07-cambiar-una-linea.scm | 2 | Un camino en profundidad, todos los caminos en profundidad y todos en anchura (TEC-EX-26, TEC-T1-2.8): la única diferencia es el orden en que se concatena la agenda (P3-1 y FT98-PS6-C1 son la misma pregunta en dos años). Formato 7 para la estrategia en profundidad con un error de FT98-PS6-T2. Pasar el orden como argumento, una sola función para las dos, es del proyecto del capítulo 7. |
| 4-7-08 | práctica | ¿Hay camino entre todo par? | HtDP2e-ej-472 | ejercicios/capitulo-04/4-7-08-camino-entre-todo-par.scm | 2 | Las pruebas de la búsqueda de un camino (Formato 11) y ¿hay camino de cada nodo a cada otro?, con `4-7-camino`. |
| 4-7-09 | práctica | Un grafo con pesos | TEC-EX-25 | ejercicios/capitulo-04/4-7-09-grafo-con-pesos.scm | 2 | `(nodo (vecino . peso) …)`: ¿son vecinos?, ¿es un nodo?, los vecinos, el peso entre dos nodos, y los caminos extendidos un paso sin ciclos. La ruta más corta con tope de tierra es del capítulo 7. |
| 4-7-10 | práctica | ¿Es bipartito? | L99-P89 | ejercicios/capitulo-04/4-7-10-bipartito.scm | 2 | Basado en L-99 P89: colorear con dos colores en un recorrido, llevando la lista de asociación de colores como argumento. |
| 4-7-11 | práctica | Grados y coloreo | L99-P86 | ejercicios/capitulo-04/4-7-11-grados-y-coloreo.scm | 2 | Basado en L-99 P86: el grado de un nodo, los nodos por grado decreciente (con la inserción ordenada del capítulo 3) y el coloreo de Welsh-Powell como lista de asociación. |
| 4-7-12 | práctica | Prerrequisitos de materias | MITP-ps5adv-L3, MITP-ps5adv-L5 | ejercicios/capitulo-04/4-7-12-prerrequisitos.scm | 3 | Un plan de estudios propio como grafo dirigido: todos los prerrequisitos de una materia, directos e indirectos (L3, dificultad 2), y ¿hay prerrequisitos circulares? (L5): un ciclo en un grafo dirigido, con los nodos del camino actual aparte de los ya terminados. |
| 4-7-13 | práctica | Misioneros y caníbales | HtDP2e-mp-33.2, HtDP2e-ej-521, HtDP2e-ej-522, HtDP2e-ej-523, HtDP2e-ej-524 | ejercicios/capitulo-04/4-7-13-misioneros-y-canibales.scm | 3 | Un grafo implícito: los estados (en cada orilla, y el bote) y el final (ej-521); cada estado guarda los estados recorridos (ej-522, el invariante del acumulador); los estados siguientes válidos que no están en el camino (ej-523); la secuencia de estados de la solución, por anchura (ej-524, HtDP2e-mp-33.2). |

## Fuera del capítulo 4

Las filas cuyo motivo empieza con «Solo» dejan fuera una parte de un ítem que ya está en una tabla de
arriba; las demás sacan el ítem entero. Las de los capítulos 7 y 10 protegen los proyectos: son
etapas que el proyecto escribe, y el capítulo 4 las anuncia sin resolverlas.

| fuente | motivo | destino |
|---|---|---|
| HtDP2e-ej-354, HtDP2e-ej-355, ML-5.42, ML-5.43, ML-5.44, ML-10.18 | Evaluar una expresión con variables en un entorno (lista de asociación o contexto de MacLennan): es la primera etapa del evaluador | capítulo 10 |
| HtDP2e-ej-349, HtDP2e-ej-350, HtDP2e-ej-351, TSPL-3.5-ej6, TSPL-3.5.4, 61A-H5.11 | Analizar una S-expresión y devolver un error como símbolo si una expresión o un operador no es válido; la calculadora con más operadores (el menos unario) y con palabras | capítulo 10 |
| ML-5.45, ML-5.46, ML-5.47, ML-5.48, ML-10.14, CS3-sp01-mt2-P3a, CS3-sp01-mt2-P3b, PY-sp21-ep08.infix | Leer una notación y armar el árbol: posfija con una pila como lista, prefija, infija con precedencia (también la calculadora infija con su bucle infinito); el evaluador de posfija | capítulo 10, en lugar de «pasar a posfija» (ver «Cambios propuestos al plan») |
| L9-ej9, L9-ej11, L9-ej12, L9-ej13, L9-ej14, 6037-P1-5, 6037-P1-6, 6037-P1-7, 6037-P1-8, 6037-P1-9, V-3B, PY-sp18-hw09.derive, ML-10.50, FRSF-guia2-ej43 | Derivación simbólica con constructores que simplifican (SICP 2.3.2, 2.56, 2.57); la integral definida de una función generada por una gramática | capítulo 10 |
| HtDP1e-ext-11 | Un evaluador con definiciones de funciones y aplicación por sustitución | capítulo 10, etapa final optativa; la versión con entornos, Parte III |
| CA-ej-arbol-expresion | Solo la tabla de operadores (`look-up-value`); el árbol y su valor están en 4-6-valor | capítulo 10 |
| ML-5-ej8 | Solo la evaluación con identificadores buscados en un contexto; la de constantes está en 4-6-valor | capítulo 10 |
| P3-2a, P3-2b, P3-2c | La búsqueda genérica que recuerda los visitados, con la forma de armar la agenda como parámetro, y la profundidad y la anchura escritas sobre ella | capítulo 7 |
| P3-6a, P3-6b, P3-6c | Buscar en la red de páginas los documentos que contienen una palabra, con la búsqueda genérica y el índice de P3-5 | capítulo 7, como segunda red de datos de la búsqueda genérica |
| FRSF-guia2-ej33 | La función principal de las rutas en un mapa | capítulo 7 |
| FRSF-tp3-2C2025-C-1..9 | Las consultas sobre la base de animales del TP3 (contar, filtrar por clasificación, el más viejo): son el modelo del proyecto; 4.1 enseña la regla de oro con otros dominios | capítulo 8 |
| ML-5.4, ML-5.5 | Seleccionar la componente de una tupla con un índice calculado, y devolver la izquierda o la derecha de un par según un número: el problema es el tipado estático, que Scheme no tiene, y no hay nada que verificar | recuadro «La misma idea en Haskell / ML» de 4.1 |
| FRBA-M3 | Un alumno que guarda su criterio de estudio, una función: datos que contienen funciones | capítulo 5 (5.1) |
| CA-13.20, CA-13.21, CA-13.24 | Generalizar la inserción en un ABB, y la rojinegra, con un comparador y un extractor de clave pasados como argumentos | capítulo 5 (5.1), sobre 4-3-insertar y 4-3-12 |
| CA-ej-bst-list-by-key | Solo pasar el comparador como argumento; 4-3-06 lo fija | capítulo 5 (5.1) |
| CA-13.14 | Demostración: el rango por cantidad de nodos negros cumple la definición por rangos | capítulo 6 (6.8) |
| Q2-12 | Reconocer que un plegado de árbol con `list` en las hojas y `append` al combinar aplana: hay que leer orden superior | capítulo 5 (5.6, `plegar-arbol`) |
| UNAM-P3-E5, PRE-4.3.2, PRE-4.3.3, FT98-Q1-6 | Solo el plegado sobre las hojas, `foldl*` y el acumulador genérico de un árbol; lo de primer orden está en 4-2-medir, 4-2-08, 4-5-08 y 4-4-25 | capítulo 5 (5.6) |
| PRE-5.3, CA-8.18, CA-8.19, UA-T4-1, UA-T4-2, UA-P08-E1, UA-P08-E2, UA-P07-E1, UA-P07-E2, PDR-RES-101.b | Solo las versiones con `map` (o `filter`) de funciones que el capítulo 4 escribe con recursión: `map-tree`, `map*`, la suma del bosque con `map`, la traza de `map` sobre una lista anidada, la pertenencia con `filter` y la cuenta de evaluaciones | capítulo 5 (5.2) |
| UA-P07-E3, UA-P08-E3 | Solo las hojas que cumplen un predicado recibido como argumento; 4-5-13 y 4-4-07 lo fijan | capítulo 5 (5.4) |
| UA-P07-E5, COMP210-S03-HW9 | Solo la operación de combinar recibida como argumento, y la fábrica de funciones de crecimiento | capítulo 5 (5.3) |
| TSPL-12.1.4 | Solo el despacho por tipo como forma sintáctica (macro); la versión pura está en 4-1-catalogo-etiquetado | Parte III |
| CA-ej-catalogo-etiquetado | Solo la tabla de operaciones por tipo, llenada fila por fila | Parte III (SICP 2.4.3) |
| HtDP1e-ext-2, HtDP1e-ext-4 | Solo dibujar y borrar las figuras; trasladar está en 4-1-01 | se omite |
| C211-24-lab4 | Solo el juego de persecución (animación); los registros están en 4-1-09 | se omite |
| NAV-13.1..13.7 | Solo 13.1, 13.2, 13.4 y 13.5: leer datos en ejecución y una persona con un campo mutable, como dice el inventario; 13.3, 13.6 y 13.7 están en 4-1-25 | Parte II |
| UCO13-P5-E4..E5, UCO13-P5-E6..E7, UCO-P5-E4 | Solo los programas con ficheros y la modificación en el lugar; los TAD puros están en 4-1-36, 4-1-45 y 4-1-46 | Parte II |
| TEC-EX-24 | El archivo de árboles básicos no trae definiciones visibles: no hay nada que reescribir | se omite |

## Correcciones a los bancos

Aplicadas el 2 de diciembre de 2026: las ubicaciones de los bancos y de `l-99.md` coinciden hoy con
este catálogo (registro en `.progreso/respaldo/cambios-ubicacion-bancos.txt`). Las líneas de abajo
quedan como constancia: archivo, id, ubicación anterior y nueva.

- `l-99.md`: P50 (Huffman), «4.6» → «4.2 Árboles binarios»: es un árbol binario con pesos, no
  una expresión (4-2-25). Cambiar también el encabezado del capítulo 4 si hace falta: la tabla
  de resumen no cambia (sigue en el capítulo 4).
- `l-99.md`, encabezado del capítulo 4: el árbol n-ario del curso es siempre `(valor hijo …)`, con
  la hoja `(a)`; la abreviatura de L-99 (hoja = símbolo) queda como variante de P70B (4-4-02).
- `berkeley-cs61a-cs3.md`: 61A-H5.X1, «I 4.6» → «I 4.2». 61A-H5.11, CS3-sp01-mt2-P3a,
  CS3-sp01-mt2-P3b, PY-sp18-hw09.derive, PY-sp21-ep08.infix, «I 4.6» → «I 10».
- `htdp-indiana.md`: HtDP2e-mp-22.3, «I-4.6» → «I-4.5». CS2500-S23-Lab7-mp2, «I-4.4» →
  «I-4.5». HtDP2e-ej-349, ej-350, ej-351, ej-354, ej-355 y HtDP1e-ext-11, «I-4.6» → «I 10».
- `maclennan.md`: ML-5.42, 5.43, 5.44, 5.45, 5.46, 5.47, 5.48, ML-10.14, 10.18, 10.50, «I 4.6» →
  «I 10». ML-5-ej8: «I 4.6; el contexto, I 10». ML-5.4 y ML-5.5: «I 4.1 (recuadro Haskell / ML)».
- `mit-6001.md`: L9-ej9, L9-ej11 a L9-ej14, 6037-P1-5 a P1-9 y V-3B, «I 4.6» → «I 10». P3-2a,
  P3-2b, P3-2c, P3-6a, P3-6b, P3-6c, «I 4.7» → «I 7». Q2-12, «I 4.5» → «I 5.6».
- `tspl4.md`: TSPL-3.5-ej6 y TSPL-3.5.4, «I 4.6 (versión pura)» → «I 10 (versión pura)».
- `concrete-abstractions.md`: CA-8.23, 8.24, 8.25, 8.26, «I 4.1» → «I 4.4» (van con la guía
  telefónica, 4-4-18). CA-13.14, «I 4.3» → «I 6.8». CA-13.20, 13.21, 13.24, «I 4.3» → «I 5.1».
- `cursos-en-castellano.md`: PRE-5.3, «I-4.1 / I-4.2» → «I-4.2». FRBA-M3, «I-4.1 / 5.1» →
  «I-5.1». UCO13-P5-E6..E7, «I-4.1 / I-4.6; II» → «I-4.1; II». TEC-EX-24, «I-4.2» → «se omite
  (sin contenido)».
- `cursos-anteriores.md`, sección 4 (no es un banco, pero lo leen los capítulos): en 4.1, las
  consultas `FRSF-tp3-2C2025-C-5`–`C-8` pasan del ★ al proyecto del capítulo 8; en 4.6, «evaluar
  con un entorno» deja de ser ★ y pasa al capítulo 10, y «pasar a notación posfija» tiene fuente
  (`ML-5-ej7`, `CA-ej-posorden-expresion`), no es «propio»; en 4.7, la búsqueda genérica
  (`MIT-P3-1`, `P3-2a`, `P3-2b`) deja de ser el ejemplo: el ejemplo es la profundidad con
  visitados (P87) y la genérica va al capítulo 7. Su tabla de conteos del capítulo 4 cambia con
  este catálogo.

## Cambios propuestos al plan

Para `plan/parte-1.md`; aplicados el 2 de diciembre de 2026 (las seis propuestas, y los valores por omisión
de abajo en `plan/parte-1.md`, «Decisiones pendientes de confirmar»):

1. **4.1:** agregar al contenido «interfaz antes que representación: el estado de un juego con
   tres representaciones intercambiables» y «el tipo recursivo como puente a los árboles». Fuente:
   *Concrete Abstractions* 6, además de MacLennan 5.1–5.2.
2. **4.6:** cambiar «evaluar con un entorno (lista de asociación); pasar a posfija» por «valor de
   una expresión constante; variables por sustitución; tabla de verdad (L-99 P47); pasar a
   posfija, prefija e infija». El entorno es la primera etapa del capítulo 10.
3. **Capítulo 10:** cambiar «pasar a posfija» por «leer las notaciones posfija e infija (de la
   secuencia al árbol) y evaluar la posfija con una pila». 4.6 ya escribe el árbol en posfija; el
   proyecto hace la dirección inversa, que es la que integra (MacLennan 5.45–5.48).
4. **4.7:** agregar «por qué la búsqueda ingenua no termina en un grafo con ciclos» y «pasar de la
   lista de aristas a la lista de adyacencia (L-99 P80)». Decir que la búsqueda genérica con la
   agenda como parámetro es del capítulo 7.
5. **Ejercicios tipo del capítulo 4:** «un evaluador de expresiones con variables» pasa a «el
   valor de una expresión y su tabla de verdad»; «¿tiene ciclos?» es `4-7-12` (prerrequisitos
   circulares), de práctica.
6. **L-99:** P50 de 4.6 a 4.2 (ver «Correcciones a los bancos»).

## Decisiones para el autor

Respondidas el 2 de diciembre de 2026: el autor aceptó la frontera de los proyectos (4.6 manda «evaluar
con un entorno» al capítulo 10) y dejó el resto a sus valores por omisión, que están en
`plan/parte-1.md`, «Decisiones pendientes de confirmar», para vetarlos: la altura de un nodo solo es 0
y la del árbol vacío −1; los árboles rojinegros (`4-3-12`) quedan como práctica de dificultad 3; el
árbol n-ario es siempre `(valor hijo …)`; XML y JSON quedan en la práctica de 4.5; `NAV-13.2` queda
en la Parte II; las variables por sustitución de 4.6 se mantienen; y los 13 ★ se mantienen, con
`4-7-03` como candidato a pasar a práctica.

- **Proyectos.** La frontera de 4.6 con el capítulo 10 y de 4.7 con el capítulo 7 es la de
  «Cambios propuestos», 2 a 4. Si se prefiere que 4.6 conserve «evaluar con un entorno» como ★, el
  proyecto del capítulo 10 tiene que empezar en otra etapa.
- **Variables por sustitución en 4.6** (`4-6-tabla-de-verdad`, `4-6-06`): dan valor a las
  variables sin entorno, reutilizando `sustituida` de 4.5. ¿Es suficiente distancia del
  proyecto 10?
- **★ de la semana:** 13, unos 3 h 27 min. El de 4.7 (`4-7-03`, el Ej. 4 de FRSF) es el más largo;
  si la semana pesa, pasa a práctica y quedan 12.
- **Árbol n-ario:** `(valor hijo …)` con la hoja `(a)` en todo el curso, y la abreviatura de L-99
  solo en `4-4-02`.
- **Convención de altura:** un nodo solo tiene altura 0 (*Concrete Abstractions*, MacLennan); la
  del árbol vacío, −1. FRSF no la fija en el material relevado.
- **Árboles rojinegros (`4-3-12`):** se mantienen como práctica de dificultad 3 en versión pura; la
  alternativa es mandarlos a la Parte II.
- **XML y JSON (4.5):** 11 ítems de HtDP y CS2500 quedan en la práctica de 4.5; son la parte más
  larga de la sección y no tocan el recorrido ★.
- **NAV-13.2** (ordenar puntos por su distancia) es puro, pero el inventario lo manda a la Parte
  II; se respetó el inventario.
