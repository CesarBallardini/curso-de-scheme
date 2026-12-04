# Banco de ejercicios: cursos de Scheme y de programación funcional en castellano

Este documento reúne el material docente en castellano que **está en línea** (consultado el
30-11-2026) sobre Scheme, Racket y el paradigma funcional en universidades de España y de América
Latina:

- **Universidad de Alicante**, *Lenguajes y Paradigmas de Programación* (LPP): la edición actual
  (2025-26, Racket) y la edición OCW de 2006-07 (DrScheme con la biblioteca de *Simply Scheme*);
- **Universidad de Córdoba** (España), *Programación Declarativa*, parte de Scheme;
- **Universidad de Chile** (Éric Tanter, PLEIAD): *PrePLAI*, apuntes, ejercicios, tareas y un
  control de CC4101, y *Cómo diseñar programas: un breve resumen*;
- **UCA El Salvador**: el libro *Programando con Racket 5* (Eduardo Navas);
- **UNAM**: un manual de prácticas de *Lenguajes de Programación* con DrRacket;
- **TEC Costa Rica**: el repositorio de ejemplos y el taller de CE3104;
- **UTN (Argentina)**, *Paradigmas de Programación*, unidad funcional: guías, módulos, guías
  interactivas Mumuki y parciales de FRBA (Haskell), el apunte de FRC y lo poco que publican otras
  facultades regionales;
- otros hallazgos: UTFSM (Chile), Univalle y EAFIT (Colombia).

Para cada material se describe su enfoque, su licencia y un inventario de **cada ejemplo y ejercicio
encontrado**, con una ubicación propuesta en el curso. Aunque los originales ya están en castellano,
las descripciones del inventario son **redacción propia**: resumen la idea, no copian el enunciado.

Convenciones: un dato con enlace se verificó en esa página o en ese archivo el 30-11-2026; un dato
marcado **[sin verificar]** viene de memoria o de una fuente indirecta. La columna «Duplicado de»
(L-99, SICP, HtDP, EOPL, Fixnum Days, MacLennan) se completó de memoria: tómese como **[sin
verificar]** en bloque. Las ubicaciones siguen [parte-1.md](../parte-1.md) (seis capítulos; el 6 es
*Evaluación diferida y cálculo lambda*, con el proyecto integrador en 6.9) y las notas de las Partes
II–IV de [README.md](../README.md). El programa oficial de la UTN está en
[utn-paradigmas-programa.md](../utn-paradigmas-programa.md); aquí solo interesan los ejercicios.

## Resumen en cifras

Filas del inventario (una fila por ejemplo o ejercicio; los ejercicios de práctica mecánica casi
idénticos se agrupan en una fila que lo dice, por ejemplo «MK-INF-1..18»):

| Fuente | Filas |
|---|---|
| Alicante, edición actual (teoría, seminario y prácticas 1–12) | 100 |
| Alicante, edición OCW 2006-07 (prácticas 1–10) | 43 |
| Córdoba (prácticas 2013-14 y 2022-23, ejemplos de los temas) | 98 |
| U. de Chile (PrePLAI y material de CC4101) | 67 |
| UCA, *Programando con Racket 5* | 31 |
| TEC Costa Rica | 22 |
| UNAM | 18 |
| UTN FRBA (guías, guías 2008, Mumuki, módulos, parciales) | 99 |
| UTN, otras facultades (FRC, FRM, FRT, una práctica sin facultad identificada) | 10 |
| Otros (UTFSM, Univalle, EAFIT) | 19 |
| **Total** | **507** |

| Ubicación propuesta | Filas |
|---|---|
| Parte I, cap. 1 — Arranque rápido | 101 |
| Parte I, cap. 2 — Funciones y transparencia referencial | 46 |
| Parte I, cap. 3 — Secuencias, conjuntos y funciones finitas | 148 |
| Parte I, cap. 4 — Árboles y grafos | 56 |
| Parte I, cap. 5 — Funciones de orden superior | 98 |
| Parte I, cap. 6 — Evaluación diferida y cálculo lambda | 10 |
| Parte I, recuadros Haskell / ML | 3 |
| Parte II | 24 |
| Parte III | 17 |
| Parte IV | 1 |
| Fuera de alcance | 3 |

Lectura rápida: el material en castellano es abundante para los capítulos 1, 3 y 5, razonable para
el 2 y el 4 (pero **casi nada de grafos**), y muy pobre para el capítulo 6 y para las Partes III–IV.
Ninguna facultad de la UTN publica ejercicios del paradigma funcional en Scheme: lo público y
abundante es FRBA, en Haskell.

## 1. Enfoque de cada curso

### 1.1 Universidad de Alicante — *Lenguajes y Paradigmas de Programación* (LPP)

Dos ediciones públicas, muy distintas entre sí.

**Edición actual (curso 2025-26)**: sitio MkDocs <https://domingogallardo.github.io/apuntes-lpp/>, fuente en
<https://github.com/domingogallardo/apuntes-lpp> (rama `master`, último cambio 2026-05-18). Autores al pie de cada
página: Domingo Gallardo, Cristina Pomares, Antonio Botía, Francisco Martínez. Segundo curso de Ingeniería
Informática. La materia dedica la primera mitad a Scheme (Racket) y la segunda a Swift (funcional y orientado a
objetos). [verificado en el repositorio]

- **Orden de temas** (`mkdocs.yml`): Tema 0 presentación; Tema 1 historia de los lenguajes; **Tema 2 Programación
  funcional** (definición, funciones puras, composición, declarativo frente a imperativo, modelo de sustitución,
  formas especiales, `quote` y símbolos, `eval`, listas, recursión, pares, diagramas caja y puntero, listas
  construidas con pares, número variable de argumentos, `lambda`, `apply`, generalización, funciones que devuelven
  funciones, funciones en estructuras de datos, funciones de orden superior `map`/`filter`/`exists?`/`for-all?`/
  `foldr`/`foldl`); **Tema 3 Procedimientos recursivos** (pila y coste, procesos iterativos, Fibonacci y Pascal,
  memoización, figuras recursivas con `2htdp/image`); **Tema 4 Estructuras de datos recursivas** (listas
  estructuradas, árboles n-arios con barrera de abstracción y recursión mutua, árboles binarios); Temas 5–6 Swift.
  Hay además un Tema 5 *bis* de programación imperativa en Scheme y un apunte "Ámbitos de variables, let y closures"
  que están en el repositorio pero **fuera del menú** actual. [verificado]
- **Prácticas**: P1 seminario de Scheme (predicción de valores), P2 funciones y sustitución, P3 recursión y pares,
  P4 funciones recursivas que devuelven listas, P5 funciones como datos y orden superior, P6 procesos recursivos e
  iterativos (y figuras), P7 listas estructuradas, P8 árboles; P9–P12 Swift. Cada práctica empieza por "Antes de la
  clase", y cada ejercicio trae ejemplos `; ⇒` que el estudiante convierte en pruebas `check-equal?` de `rackunit`.
  [verificado]
- **Pedagogía**: (1) predecir antes de ejecutar ("¡¡Piensa en los resultados!!"), en tablas de expresiones
  ordenadas por dificultad; (2) descomposición obligatoria en auxiliares con nombre dado por el enunciado; (3) la
  misma función en dos versiones —recursión pura y orden superior; recursión mutua árbol/bosque y `map`—, y en la
  P6 la versión con recursión de cola de funciones ya escritas; (4) hilo conductor lúdico que se arrastra entre
  prácticas: cifrado de César (P2→P3), cartas de póker (P2→P3→P5), un truco de magia con cartas (P4→P5); (5) "confía
  en la recursión": preguntas guiadas sobre qué devuelve la llamada recursiva antes de escribir el caso general;
  (6) el modelo de sustitución con **cuatro reglas numeradas**, la cuarta en variante aplicativa y normal.
- **Guía de estilo** ("Buenas prácticas de programación funcional"): nombres con guiones y `?` en predicados;
  paréntesis de cierre juntos; `cond` siempre con `else`; **solo** `define`, `if`, `cond`, `quote`, `and`, `or`,
  `not`, `eval`; **sin variables ni funciones locales** (ni `define` interno ni `let`): todas las auxiliares van al
  ámbito global; sin "números mágicos"; `cons` y no `append` para agregar en cabeza; `(null? (rest l))` y no
  `length` para "un solo elemento"; pruebas con `rackunit` y no con `display`; preferir composición booleana a un
  `if` que devuelve `#t`/`#f`; auxiliares genéricas con nombres que digan qué hacen. Es más estricta que nuestra
  Parte I (que admite `let` y `define` internos). [verificado]
- **Cuándo aparecen los efectos**: nunca en las prácticas de Scheme salvo la memoización de la P6 (diccionario
  mutable que da la cátedra). La mutación (`set!`, datos mutables, clausuras con estado, paso de mensajes) vive en el
  Tema 5 *bis*, hoy fuera del temario de Scheme. [verificado]
- **Dialecto**: `#lang racket`. Usa `first`/`rest`/`second`/`third`, `filter`, `foldl`/`foldr` con el orden de
  argumentos de Racket (`(foldl cons '() l)` invierte), `string-append`, `check-equal?`, `2htdp/image`, y un archivo
  propio `src/lpp.rkt` (con `caja-puntero` para dibujar diagramas, `pinta-lista`, diccionarios). **Portabilidad a
  R5RS**: casi todo se traduce con `car`/`cdr`/`cadr` y escribiendo `filtrar`/`plegar`; no se portan las figuras con
  imágenes ni los palos de cartas en Unicode como símbolos (usar letras).

**Edición OCW 2006-2007**: <http://ocw.ua.es/es/ingenieria-y-arquitectura/lenguajes-y-paradigmas-de-programacion-2006.html>,
con los PDF en el repositorio RUA (<https://hdl.handle.net/10045/4030> … `4042`, prácticas en
<https://hdl.handle.net/10045/4051>). Autores en RUA: Gallardo López y Pomares Puig. Doce temas (lenguajes;
características de la programación funcional; recursión; programación funcional avanzada —aridad variable,
`quote`/`quasiquote`, macros—; abstracción; listas y árboles; tipos de datos; macros; modelo de entornos; datos
mutables; POO en Scheme) y **diez hojas de prácticas** "con abundantes ejercicios cortos", unas 4 h cada una.
[verificado en la página OCW y en los metadatos de RUA]

- Usaba **DrScheme con la biblioteca de *Simply Scheme*** (`simply.scm`: `first`, `bf`, `word`, `before?`) en las
  primeras prácticas, el simulador de **veintiuno** de *Simply Scheme* para practicar estrategias como funciones, y
  SICP para entornos y datos mutables. Distingue ejercicios básicos y "de ampliación" (estos valen el segundo medio
  punto). Recorre todo el arco de nuestro curso: Parte I (prácticas 1–4, 6), Parte II (palabras, veintiuno),
  Parte III (macros con `syntax-rules`, datos etiquetados y paso de mensajes, entornos, mutación). [verificado]
- Los efectos aparecen en la práctica 9 (asignación, estado local) y la 10 (mutadores sobre listas con cabecera y
  árboles). [verificado]

**Exámenes**: no se encontraron exámenes de LPP publicados (ni en el repositorio, ni en el sitio, ni en la búsqueda
web; los de cada curso están en el Moodle, que es privado). [verificado: búsqueda sin resultados]

**Terminología** (frecuencia en el repositorio): *pareja* (no "par"), *forma especial*, *función de orden superior*
(abreviada **FOS**: `contar-datos-iguales-fos`), *clausura* (y *closure* en un título), *ámbito*, *entorno*,
*efecto lateral*, *primera clase*, *lista estructurada* y *pseudo árbol* (lista anidada), *hoja*, *nivel*,
*barrera de abstracción*, *recursión mutua*, *recursión por la cola* y *proceso iterativo* / *recursivo*, *orden
aplicativo* / *orden normal*, *modelo de sustitución*, *azúcar sintáctico*, *memoization* (sin traducir),
*diagrama caja y puntero* (*box-and-pointer*), *predicado*, *lenguaje débilmente tipado* (dicen así por "tipado
dinámico"), *confía en la recursión*. No usan "currificación". [verificado con búsqueda en los fuentes]

### 1.2 Universidad de Córdoba (España) — *Programación Declarativa*

Nicolás Luis Fernández García, Escuela Politécnica Superior de Córdoba, 4.º curso de Ingeniería
Informática; la primera mitad es Scheme y la segunda Prolog. Página del curso:
<https://www.uco.es/users/ma1fegan/2025-2026/pd/programacion-declarativa.html> (los PDF y `.rkt` se
descargan aunque el listado de la carpeta da 403). Hay material publicado de 2013-14 a 2025-26; las
prácticas de 2022-23 son las mismas que las de 2025-26, y las de 2013-14 (3 a 5) eran distintas y
más ricas en listas.

- **Orden**: (1) declarativo frente a imperativo, historia de LISP, ámbito léxico frente a dinámico;
  (2) expresiones, `lambda`, `let`; (3) predicados e igualdades, `if`/`cond`/`case`; (4) iteración y
  recursión: `do`, recursión simple, múltiple y de cola, `let` con nombre, funciones como parámetro
  y como resultado; (5) vectores, pares, listas, parámetros opcionales; (6) tipos abstractos de datos
  con vectores, listas y listas de asociación; (7) entrada y salida.
- **Pedagogía**: muy matemática y numérica (geometría analítica, sucesiones y series, integrales,
  matrices); cada función lleva una cabecera fija (nombre, objetivo, parámetros, resultado,
  auxiliares, ejemplos); se piden versiones iterativas (con `do`) y recursivas de lo mismo; solo se
  entregan los ejercicios marcados.
- **Efectos**: muy temprano. `set!` en la práctica 1, `do` en el tema 4, mutación de vectores en el 5,
  TAD con procedimientos `!` y ficheros en el 6; la práctica 5 es un «programa de gestión» con menú.
- **Dialecto**: DrRacket con un Scheme de estilo R5RS; muy portable (salvo `square`, que no es R5RS,
  y algunos `eq?` sobre números que dependen de la implementación).
- **Terminología**: *forma especial*, *procedimiento anónimo*, *ámbito léxico (o estático)*,
  *efectos colaterales*, *recursión simple / múltiple / de cola*, *proceso recursivo lineal* frente a
  *proceso recursivo de cola* con *operaciones diferidas*, *funciones pasadas como parámetros /
  devueltas como resultados*, *lista de asociación*, *tipo abstracto de datos*. No aparecen
  «clausura» ni «currificación».
- El `scheme-en-castellano.pdf` que publica la UCO es el mismo archivo que el `apuntes_scheme.pdf` de
  PLEIAD (una tarjeta de referencia de R5RS en castellano, sin ejercicios; ver 1.3).

### 1.3 Universidad de Chile — Éric Tanter y PLEIAD

- ***PrePLAI: Scheme y Programación Funcional*** (<https://users.dcc.uchile.cl/~etanter/preplai/>,
  © 2011-2013, última actualización 25-09-2014): tutorial breve en cinco capítulos (elementos
  básicos; pares, listas y vectores; programar con funciones; definir funciones; el lenguaje PLAY con
  `deftype` y `match`). Su metodología es contrato, descripción, pruebas y recién entonces la
  implementación; deriva la recursión del principio de inducción (naturales → plantilla recursiva →
  inducción estructural → coincidencia de patrones), con plantillas para listas, árboles binarios y
  listas anidadas. Usa `printf`, `random` y `vector-set!` desde el principio. Dialecto: Racket y luego
  PLAY; los ejercicios se traducen fácil a `cond`/`car`/`cdr`.
- ***Cómo Diseñar Programas: Un Breve Resumen*** (Tanter, 29-07-2008, dos páginas:
  <https://pleiad.cl/_media/teaching/como_disenar_programas.pdf>): resume la receta de HtDP en cuatro
  pasos (diseñar los datos; diseñar las operaciones con propósito, contrato, esqueleto y pruebas;
  implementar; probar: «primero correcto, luego rápido»). **No tiene ejemplos ni ejercicios.**
- **CC4101 *Lenguajes de Programación***: diapositivas *Introducción a Scheme* (Víctor Ramiro, 2010),
  hoja *Ejercicios Scheme* (sin autor ni fecha), dos Tarea 1, el Control 1 (19-04-2010) y el archivo de
  clase «CDP aplicado». La planificación 2010-1
  (<https://pleiad.cl/_export/raw/teaching/cc4101/schedule/2010-1>) dedica una semana a Scheme y una a
  «CDP aplicado, abstracción», y luego sigue PLAI (sustitución, ámbito dinámico, clausuras,
  evaluación perezosa, recursión, llamadas de cola, estado, macros, objetos). El patrón didáctico
  estrella de la hoja de ejercicios es **varias funciones concretas → la abstracción → reimplementar
  las concretas con ella**; cada función pide contrato, descripción, ejemplos y pruebas.
- **Terminología**: *función anónima*, *forma sintáctica lambda*, *azúcar sintáctico*, *funciones
  que producen funciones*, *currificación (currying)*, *memoization*, *inducción estructural*,
  *reconocimiento de patrones (pattern matching)*, *contrato*, *plantilla*; *closures* sin traducir;
  la tarjeta de referencia aporta *par punteado*, *valor no específico*, *aridad variable*.

### 1.4 UCA El Salvador — *Programando con Racket 5* (Eduardo Navas)

Versión 1.0 del 21-07-2010, ISBN 978-99923-73-61-3, unas 200 páginas, nacido de la materia
*Programación Funcional* de la Licenciatura en Ciencias de la Computación
(<https://aliamondano-eo.wdfiles.com/local--files/racket-5/racket.pdf>, enlazado desde
<http://aliamondano-eo.wikidot.com/racket-5>).

- **Orden**: programación funcional y notación prefija; elementos básicos y «bloques lambda»;
  asignación local; listas e iteración con `map`/`andmap`/`ormap`/`filter`/`for-each`; recursión
  «por posposición de trabajo» frente a «de cola», con trazas; tipos integrados; `apply`, aridad
  múltiple y opcional, `values`; estructuras, módulos, entrada y salida, excepciones, `eval`, objetos e
  interfaz gráfica.
- **Efectos**: `display` y `printf` aparecen pronto; varios ejercicios piden explícitamente «retornar,
  no mostrar».
- **Dialecto**: Racket 5 (`empty?`, `first`/`rest`, `define-struct`); el núcleo de los ejercicios de
  listas es portable a R5RS.
- **Terminología**: define *transparencia referencial*; *efectos colaterales*; *lenguajes funcionales
  puros / híbridos*; *recursión por posposición de trabajo* (la no final) y *recursión de cola*;
  *iteración automática / manual*. No usa «clausura» ni «currificación».

### 1.5 UNAM — manual de prácticas de *Lenguajes de Programación*

Rodrigo Ruiz Murguía, *Manual de prácticas para la asignatura de Lenguajes de Programación*, reporte
de actividad docente, Facultad de Ciencias, 2016, 117 páginas
(<https://ru.dgb.unam.mx/handle/20.500.14330/TES01000836897>). No existe en el repositorio un
documento titulado exactamente «Manual de prácticas de DrRacket»; este es el más cercano. Diez
prácticas basadas en PLAI: primeros pasos en DrRacket; tipos de datos con `define-type`; intérpretes
AE/WAE; evaluación perezosa (Haskell y `#lang lazy`); estado (cajas, paso del almacén); recursión;
verificador de tipos; objetos; subtipos. Solo las prácticas 2 y 3 tienen el nivel de la Parte I.
Terminología: *cerradura (closure)*, *orden superior*, *primera clase*, *evaluación perezosa*,
*técnica de paso de repositorio de valores (store-passing style)*. También apareció una tesina de
FI-UNAM 2016 sobre recetas de diseño con WeScheme, expositiva y sin batería de ejercicios útil.

### 1.6 TEC Costa Rica — CE3104 *Lenguajes, Compiladores e Intérpretes*

Repositorio de un estudiante (<https://github.com/ce-box/CE3104-Scheme-Language>, último cambio
22-08-2020): 26 archivos `.rkt` de ejemplo, de lo numérico a grafos con búsqueda en profundidad y en
anchura, más el enunciado del *Taller #1* de 2019 del Área de Ingeniería en Computadores. El README
dice que el material sale del libro de **José Helo Guzmán, *Introducción a la programación con
Scheme*** (Editorial Tecnológica de Costa Rica; el mismo libro figura en la bibliografía de UTN FRRo)
y de los apuntes de LPP de Alicante. Racket con núcleo R5RS; muy portable.

### 1.7 UTN — *Paradigmas de Programación*, unidad funcional

**Ninguna facultad regional publica ejercicios del paradigma funcional en Scheme o Racket.** FR San
Francisco, la única con Scheme/Racket verificado en su programa, no tiene guías públicas; las
búsquedas para FRSF (Santa Fe), FRLP, FRRe, FRVM, Haedo, Pacheco y San Nicolás no dieron nada.

- **FRBA** (cátedra PdeP, <https://www.pdep.com.ar>, Haskell con GHCi y hoy `stack` con un Prelude
  propio de un solo tipo numérico):
  - *Guías Funcional 1–4* (Google Docs): ejercicios básicos; aplicación parcial y composición;
    tuplas; listas y orden superior. Son la reedición de las guías de 2008, cuya **guía 3,
    *Recursividad*** (27 grupos de ejercicios), es la más útil para nuestro capítulo 3.
  - *Guías Mumuki* (repositorios `pdep-utn/mumuki-guia-funcional-*`): lecciones interactivas con
    corrección automática, en voz de tuteo rioplatense; se explora en la consola antes de definir;
    «funciones misteriosas» a las que hay que inferirles el tipo; insisten en no usar guardas para
    devolver booleanos.
  - *Paradigma Funcional – Módulos 1–7* (2017–2025): orden de la cursada: funciones → composición y
    aplicación parcial → modelado con tuplas y `data` → recursividad, inducción y evaluación diferida →
    orden superior y *fold* → lambdas y currificación → tipos y clases de tipos.
  - Material viejo (apunte de 2008 de Lucas Spigariol, módulos de 2010): el contraejemplo con una
    variable global que hace que `f(1)` dé distinto en dos llamadas; las metáforas de la inducción
    (dominó, fila del cine); las tres reducciones de `cuadrado (3+4)`.
  - **Parciales** (29 de 2011–2025 enlazados en <https://www.pdep.com.ar/material/parciales>): formato
    fijo con dominio narrativo, registros, funciones guardadas dentro de los datos, transformaciones
    `T -> T` que simulan efecto devolviendo una copia, un punto «sin recursividad» y otro «con», y una
    pregunta sobre listas infinitas.
  - **Pedagogía**: rehacer el mismo ejercicio con otra técnica (definición directa → aplicación
    parcial y composición → `any` → *fold*); restricciones explícitas («sin condicionales», «sin
    desestructurar», «en una sola línea»); calcular el tipo a mano y luego verificarlo.
  - **Efectos**: nunca hay entrada y salida en la cursada (el módulo de E/S es material extra); el
    efecto aparece como contraste conceptual en la primera clase y se **modela de forma pura** en los
    parciales. La wiki de Uqbar define el efecto como «sacarle una foto al sistema antes y después» y
    la transparencia referencial por cuatro propiedades (independiente, sin estado, determinística,
    sin efecto).
- **FRC**: apunte *Unidad N° 4: Paradigma Funcional* (Castillo, Guzmán, Ligorria, Marciszack, 2021,
  <https://ria.utn.edu.ar/handle/20.500.12272/5217>): historia, función matemática, abstracción y
  aplicación funcional, orden superior, cálculo lambda, evaluación perezosa frente a ansiosa (dice que
  Scheme es estricto), y Haskell con Hugs. Su anexo justifica por qué eligieron Haskell y no Scheme.
  Tiene ejemplos, **no ejercicios**.
- **FRRo**: solo el programa (plan 2023, Haskell con Hugs; el libro de Helo Guzmán en la
  bibliografía); la guía anual de ejercicios no es pública.
- **FRM**: un sitio de estudio hecho por un alumno (<https://jbarrancogit.github.io/paradigmas-dashboard/>)
  que reconstruye un TP y ejercicios de examen en Haskell [fidelidad sin verificar].
- **FRT**: repositorios de alumnos; una clase de 2021 contrasta funciones puras e impuras en Python.
- **Portabilidad a R5RS**: alta para aritmética, recursión sobre listas, orden superior y *fold*
  (`map` de R5RS acepta varias listas, así que `zipWith` es directo; los pliegues hay que escribirlos);
  media para tuplas y `data` (listas etiquetadas), secciones (lambdas o un `currificar` propio) y
  listas por comprensión (`filtrar` + `map`); nula para inferencia de tipos y clases de tipos, que se
  convierten en «escribir el contrato» (2.8) y en recuadros Haskell; la evaluación diferida pasa a
  `delay`/`force` (cap. 6).
- **Terminología**: *recursividad* (nunca «recursión»), *funciones de orden superior*, *aplicación
  parcial*, *currificación* / *currificar* / *función currificada*, *pattern matching* (en inglés;
  «matchear»; «encaje de patrones» en 2008 y en FRC), *guardas* y *funciones partidas*, *variable
  anónima* (el `_`), *evaluación diferida* o *perezosa* frente a *ansiosa*, *efecto colateral* (y *de
  lado*), *asignación destructiva*, *transparencia referencial*, *expresiones lambda*, *point free*,
  *conversión eta*, *restricciones de tipos* / *clase de tipos*. **No aparecen «clausura» ni «recursión
  de cola» ni «acumulador» como tema** en ninguna fuente de la UTN.

### 1.8 Otros materiales

- **UTFSM** (Chile), INF-253 *Lenguajes de Programación*, *Tarea 4: Scheme* (2018): diez problemas,
  cada uno etiquetado con la «característica funcional» que ejercita (copia en un repositorio de
  estudiante).
- **Univalle** (Colombia), *Fundamentos de Lenguajes de Programación* (Carlos Andrés Delgado, enfoque
  EOPL): un taller base de Racket y un primer parcial de 2016; habla de *especificación inductiva* y
  *especificación gramatical*.
- **EAFIT** (Colombia), ST0244 (Andrés Sicard-Ramírez, 2024-2): diapositivas que pasan de Scheme (MIT)
  a Haskell y al cálculo lambda; presentan `map`, `filter` y `foldr` primero como **leyes
  ecuacionales** y después como código.
- **U. Veracruzana** (México): usa Common Lisp, no Scheme; no se inventaría.

### 1.9 Comparación de enfoques

| Curso | Primer tema fuerte | Estado y efectos | Dialecto | ¿Portable a R5RS puro? |
|---|---|---|---|---|
| Alicante 2025-26 | Predicción de valores, sustitución, recursión sobre listas | Casi nunca en Scheme (solo memoización); la mutación quedó fuera del temario | Racket | Sí, con `car`/`cdr` y pliegues propios |
| Alicante 2006-07 | Biblioteca de *Simply Scheme*, órdenes de evaluación | Prácticas 9–10 (asignación, mutadores) | DrScheme + `simply.scm` | Prácticas 2–4 y 6 sí |
| Córdoba | Numérico y geométrico | Desde la práctica 1 (`set!`, `do`, ficheros) | Estilo R5RS | Sí, cambiando `do` por `let` con nombre |
| U. de Chile | Receta de diseño, abstracción | `printf`, `random`, `vector-set!` al pasar | Racket, PLAY | Sí, traduciendo `match` |
| UCA (Navas) | Listas y recursión con trazas | Pronto (`display`, estructuras mutables) | Racket 5 | El núcleo de listas sí |
| UNAM | Intérpretes (PLAI) | Práctica 5 (cajas) | `plai`, `#lang lazy` | Solo las prácticas 2–3 |
| TEC | Numérico, listas, ordenamientos, grafos | No | Racket con núcleo R5RS | Sí |
| UTN FRBA | Funciones, aplicación parcial, composición | Nunca reales; simulados con copias | Haskell | Sí, salvo tipos |

## 2. Licencias

| Material | Licencia (texto exacto) | Dónde consta |
|---|---|---|
| Alicante, edición actual (sitio y repositorio `apuntes-lpp`) | **Sin licencia de uso.** El repositorio no tiene archivo de licencia (GitHub: `license: null`) y cada página termina con «© Departamento Ciencia de la Computación e Inteligencia Artificial, Universidad de Alicante» y los autores. Todos los derechos reservados en la práctica | <https://github.com/domingogallardo/apuntes-lpp>, pie de cada página de <https://domingogallardo.github.io/apuntes-lpp/> |
| Alicante, edición OCW 2006-07 | Tres declaraciones distintas: la página OCW dice «Esta obra se publica con una licencia BY-NC-SA Creative Commons License», con enlaces a <http://creativecommons.org/licenses/by-nc-sa/3.0/es/> y a `by-nc-sa/2.0`; los registros de RUA de los temas traen `license_url` <http://creativecommons.org/licenses/by/3.0/> (el de las prácticas, 10045/4051, solo la licencia de depósito); el texto de las prácticas dice «Copyright © 2006 Depto. CCIA, Universidad de Alicante All rights reserved.» Lo prudente: tratarlo como CC BY-NC-SA 3.0 ES y no copiar texto | <http://ocw.ua.es/es/ingenieria-y-arquitectura/lenguajes-y-paradigmas-de-programacion-2006.html>, <https://hdl.handle.net/10045/4034>, [UA-2006] |
| Córdoba, *Programación Declarativa* | **Sin licencia declarada** (página del curso, prácticas y temas) | <https://www.uco.es/users/ma1fegan/2025-2026/pd/programacion-declarativa.html> |
| *PrePLAI* | «Copyright © 2011-2013 by Éric Tanter» y «The electronic version of this work is licensed under the Creative Commons Attribution Non-Commercial No Derivatives License» (enlace a `by-nc-nd/3.0`). **ND: no se puede adaptar** | <https://users.dcc.uchile.cl/~etanter/preplai/> |
| PLEIAD: *Cómo diseñar programas*, *Introducción a Scheme*, *Ejercicios Scheme*, tareas, control, archivo de clase, tarjeta de referencia | **Sin licencia declarada** | [CHI-PE], [CHI-PT10], [CHI-PC] y demás |
| Navas, *Programando con Racket 5* | «Este es un libro libre con la licencia Creative Commons Attribution-Noncommercial-Share Alike 3.0. Los detalles pueden ser consultados en: http://creativecommons.org/licenses/by-nc-sa/3.0/deed.es» (página de créditos) | [Navas], <http://aliamondano-eo.wikidot.com/racket-5> |
| UNAM, manual de Ruiz Murguía | **Sin licencia declarada** en el texto; el repositorio muestra «© 2019-2026 www.dgb.unam.mx Todos los derechos reservados.» | <https://ru.dgb.unam.mx/handle/20.500.14330/TES01000836897> |
| TEC, repositorio CE3104 | GitHub detecta **GPL-3.0** (archivo LICENSE del estudiante); el enunciado del taller es obra del profesor y esa licencia no lo cubre con claridad | <https://github.com/ce-box/CE3104-Scheme-Language> |
| UTN FRBA, guías Mumuki (`mumuki-guia-*`) | «This content is distributed under Creative Commons License Share-Alike, 4.0. [https://creativecommons.org/licenses/by-sa/4.0/]»; COPYRIGHT: «Copyright Franco Bulgarelli, Mumuki Project and contributors»; GitHub: CC-BY-SA-4.0. **Lo único reutilizable con atribución** | p. ej. [UTN-MK-R] |
| UTN FRBA, módulos 1–7 | «Distribuido bajo licencia Creative Commons Share-a-like» (sin versión ni BY: ambiguo, conviene consultar a la cátedra) | <https://www.pdep.com.ar/material/apuntes> |
| UTN FRBA, guías 1–4, guías 2008, apunte 2008, módulos 2010, parciales | **Sin licencia declarada** (el repositorio `viejogooglesite` tampoco tiene) | [UTN-G1], [UTN-G08-3], [UTN-P] |
| UTN FRBA, repositorios de soluciones (`escuelitaDeThanos` y otros) | Plantilla BSD-3 de `stack` sin completar («Copyright Author name here (c) 2019 / All rights reserved. / Redistribution and use … are permitted provided that…») | <https://github.com/pdep-utn/escuelitaDeThanos> |
| Wiki de Uqbar | El repositorio declara «GNU LESSER GENERAL PUBLIC LICENSE Version 2.1, February 1999» | <https://github.com/uqbar-project/wiki> |
| UTN FRC, apunte de la Unidad 4 | `dc.rights.uri` <http://creativecommons.org/licenses/by-nc-nd/4.0/> («Attribution-NonCommercial-NoDerivatives 4.0 Internacional»); «No comercial solo de uso académico.» **ND: citar, no adaptar** | [UTN-FRC] |
| UTN FRM (sitio de alumno), FRT (repositorios de alumnos), práctica sin facultad identificada | **Sin licencia declarada** | [UTN-FRM], [UTN-FRT], [UTN-PF] |
| UTFSM, Tarea 4 | **Sin licencia declarada** (repositorio de estudiante) | [USM-T4] |
| Univalle, taller base | **Sin licencia declarada**; el repositorio de estudiante que guarda el parcial es MIT («Copyright (c) 2017 Sebastian Rios Sabogal»), pero el parcial es del profesor | [UVA-TB], [UVA-P1] |
| EAFIT, diapositivas | **Sin licencia declarada** | [EAFIT] |

**Consecuencia**: ningún enunciado se copia. Los materiales ND (PrePLAI, FRC) y los que no tienen
licencia solo aportan ideas; los NC-SA (Navas, Alicante 2006) no se pueden mezclar con la licencia del
curso sin revisarla; solo Mumuki (CC BY-SA 4.0) admitiría una adaptación con atribución y la misma
licencia. El inventario de abajo ya está parafraseado.

## 3. Inventario completo

### Cómo leer las tablas

- **id**: prefijo de la fuente y número. `UA-Pnn-En` (Alicante, práctica nn, ejercicio n),
  `UA-Tn-…` (tema n), `UA-S-…` (seminario), `UA06-Cn-En` (Alicante 2006, clase n); `UCO-Pn-En` y
  `UCO13-…` (Córdoba 2022-23 y 2013-14), `UCO-Tn-…` (temas); `CHI-…` (CC4101), `PRE-…` (PrePLAI);
  `NAV-…` (Navas); `UNAM-…`; `TEC-…`; `FRBA-Gn-…` (guías actuales), `FRBA08-…` (guías 2008), `MK-…`
  (Mumuki), `FRBA-Mn`/`FRBA-Sn` (módulos), `FRBA-P…` (parciales), `EF-…`, `TC-…`; `FRC-…`, `FRM-…`,
  `FRT-…`, `PF-…`; `USM-…`, `UVA-…`, `EAF-…`. Un rango `..` o una barra `/` agrupan ejercicios casi
  idénticos.
- **Tipo**: ejemplo (resuelto en el material), ejercicio, examen, lección (guía interactiva), drill
  (práctica mecánica agrupada).
- **Dif.**: dificultad de 1 a 3 para nuestro público.
- **¿Efectos?**: `P` puro tal cual; `P*` puro si se quita la entrada y salida o la mutación; `E` con
  efectos. Entre paréntesis, cómo hacerlo puro o qué lo aleja de R5RS.
- **Duplicado de**: L-99 (`P07`), SICP (sección o ejercicio), HtDP, EOPL, Fixnum Days, MacLennan,
  *Simply Scheme*, o un ítem de otra fuente (`= TEC-T1-2.6`). **[sin verificar]** en bloque.
- **Ubicación**: la propuesta, tal como la escribió quien la analizó; cuando trae varias, la fila se
  agrupa por la primera. Los ejercicios en Haskell se ubican donde iría su equivalente en Scheme.
- **URL**: enlace a la fuente (las claves están definidas al final del documento).

### Parte I, capítulo 1 — Arranque rápido (101)

#### 1.0

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRC-U4-d | cuadrado, menor de un par, máximo de 2 y de 3, paridad como texto, comparar cuadrados, factorial, anterior y posterior como tupla, sumar/contar/mostrar lista | primeras funciones | ejemplo | 1 | P | – | I-1.x / 3.4 | [UTN-FRC] |

#### 1.1 El intérprete

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| UA-P01-E1 | Predecir el valor de veinte expresiones aritméticas y lógicas anidadas, de menor a mayor dificultad, incluidos `+` sin argumentos, un procedimiento como valor y un carácter | evaluación, notación prefija | ejercicio | 1 | P | Fixnum 1 | I-1.1 | [UA-P01] |

#### 1.2 Datos simples

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| MK-TD-1..15 | aplicar "siguiente" a números, caracteres y booleanos y leer el error; tipo = valores + operaciones; tipar valores y funciones; nombre completo; inferir a mano; inferencia y composición; Num/Eq/Ord/Show; id; varias restricciones; enteros contra fraccionarios | tipos | lección | 1–2 | P | – | I-1.2 (predicados de tipo, errores) + recuadros Haskell; I-2.8 | [UTN-MK-TD] |
| TEC-EX-01..04 | Operaciones numéricas, comparadores y lógicos (drill, agrupado) | primitivas | ejemplo | 1 | P | — | I-1.2 | [TEC-R] |
| UA-S-ej | Seminario: expresiones de arranque, tipado dinámico ("débilmente tipado" en su texto), booleanos, números exactos y racionales, caracteres, cadenas, pares, listas | arranque | ejemplo | 1 | P | Fixnum 2 | I-1.2 | [UA-Sem] |
| UCO-P1-E1 | Escribir unas 20 constantes y literales, con y sin `quote`, y observar qué devuelve el intérprete (agrupado) | literales, quote | ejercicio-drill | 1 | P | — | I-1.2/1.4 | [UCO-P1] |
| UCO-P1-E2 | Probar unas 30 expresiones aritméticas: aridad variable de + − * /, exacto frente a inexacto, aproximaciones de π (agrupado) | aritmética | drill | 1 | P | — | I-1.2 | [UCO-P1] |
| UCO-P1-E6 | Tabla de unas 30 funciones matemáticas predefinidas para evaluar con valores dados (abs, sqrt, exp, log, expt, trig, gcd/lcm, floor/round, modulo/remainder) (agrupado) | primitivas numéricas | drill | 1 | P | — | I-1.2 | [UCO-P1] |
| UCO-P2-E1 | Evaluar unos 35 predicados de tipo (boolean?, number?, char?, string?, procedure?, complex?…) (agrupado) | predicados | drill | 1 | P | — | I-1.2/1.6 | [UCO-P2] |

#### 1.3 Datos compuestos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-G3-E1 | proyecciones de una terna | datos compuestos | ejercicio | 1 | P | – | I-1.5 | [UTN-G3] [UTN-MK-PFP] |
| NAV-9.16 | Cadena → lista de letras, cada una como cadena | cadenas | ejercicio | 1 | P | — | I-1.8 | [Navas] |
| PRE-2.1 | Incrementar ambas componentes de un par | pares | ejercicio | 1 | P | — | I-1.5 | [PrePLAI] cap. 2 |
| UA-P01-E2 | Predecir resultados de `cons`, `car` y `cdr` sobre pares simples y pares de pares | pares | ejercicio | 1 | P | SICP 2.2 | I-1.3 | [UA-P01] |
| UA-P01-E3 | Predecir resultados de construir y desarmar listas con `list`, `cons`, `first`/`rest` (en R5RS: `car`/`cdr`) | listas | ejercicio | 1 | P | — | I-1.3 | [UA-P01] |
| UA-P01-E4 | Escribir la combinación de selectores que extrae un elemento dado de una lista plana y de una lista con sublistas | listas | ejercicio | 1 | P | — | I-1.3 | [UA-P01] |
| UA-P02-E1b | Convertir cuatro bits al dígito hexadecimal como carácter, componiendo con la anterior y con `integer->char`/`char->integer` | caracteres, composición | ejercicio | 2 | P | — | I-1.6 | [UA-P02] |
| UA-P02-E5 | Dadas dos listas de tres cadenas, elegir posición a posición la más larga | listas, cadenas | ejercicio | 1 | P | — | I-1.6 | [UA-P02] |
| UA-P03-E3 | A partir de un diagrama de cajas y punteros, escribir la expresión que lo construye con el mínimo de `cons`/`list` y los selectores que llegan a ciertos átomos | diagramas de cajas y punteros | ejercicio | 2 | P | SICP 2.2 | I-1.3 | [UA-P03] |
| UA-T2-3 | Tema 2: pares, `cons` con `quote`, pares como objetos de primera clase e inmutables, diagramas de cajas y punteros, `c…r` | pares | ejemplo | 1 | P | SICP 2.1.1 | I-1.3 | [UA-T2] |
| UA06-C4-E1/E2 | Predecir estructuras hechas con pares, decir si son listas y dibujar cajas y punteros; `caddr` y compañía | pares y listas | ejercicio | 2 | P | SICP 2.2 | I-1.3 | [UA-2006] |
| UCO-P4-E1 | Módulo de un vector de longitud arbitraria | vectores | ejercicio | 1 | P (solo lectura) | — | I-1.8 / I-3.4 | [UCO-P4] |
| UCO13-P4-E1..E7 | Vectores y matrices (agrupado, 7 ítems): producto escalar, vector por matriz, máximo de vector y de matriz, imprimir matriz (E), traspuesta, concatenar vectores sin `vector-append`, convertir vectores anidados en listas anidadas y viceversa | vectores | ejercicio | 1–2 | P* (E4 es E) | — | I-3.4 / I-3.5 | [UCO13-P4] |

#### 1.4 Formas

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.1 | Traducir una fracción aritmética infija a prefija | prefija | ejercicio | 1 | P | SICP Ex 1.2 | I-1.4 | [CHI-PE] |
| UA-T2-2.3/2.5 | Tema 2: `quote`, símbolos, `quote` de expresiones y `eval` | programas como datos | ejemplo | 1 | P (`eval` en R5RS pide un entorno) | — | I-1.4 | [UA-T2] |
| UA06-C4-E3 | Dada una expresión de `car`/`cdr` anidados (como dato), devolver la abreviatura `c…r` equivalente | programas como datos | ejercicio | 2 | P | — | I-1.8 | [UA-2006] |
| UA06-C4-E5 | Transformar una expresión `let` (como dato) en la aplicación de `lambda` equivalente | programas como datos, desazucarado | ejercicio | 2 | P | — | I-1.8 | [UA-2006] |
| UCO-P1-E3 | Pasar a notación prefija tres fórmulas infijas (una es la fórmula cuadrática) | notación prefija | ejercicio | 1 | P | SICP Ex 1.2 | I-1.4 | [UCO-P1] |

#### 1.5 Procedimientos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.14..1.16 | Conversores °C→°F, dólar→peso y euro→peso (agrupado, 3) | funciones | ejercicio | 1 | P | HtDP | I-1.5 | [CHI-PE] |
| FRBA-G1-E3/E4 | cubo; área de un rectángulo | definir funciones | ejercicio | 1 | P | HtDP cap. 2 | I-1.5 | [UTN-G1] |
| FRBA-G1-E6/E7 | conversión °C→°F y su inversa | funciones inversas | ejercicio | 1 | P | HtDP | I-1.5; I-2.7 (probar que la composición es la identidad) | [UTN-G1] |
| FRBA-G1-E9 | mcm usando el mcd primitivo | aritmética | ejercicio | 1 | P | SICP 1.2.5 | I-1.5 | [UTN-G1] |
| FRBA-M1 | ¿aprobó?, conversiones de unidades, doble, max con guardas, guardas innecesarias | primeras funciones | ejemplo | 1 | P | – | I-1.6 / 1.6 | [UTN-M1] |
| FRBA08-G4-2.1..2.4 | intersección, diferencia y "múltiplo de alguno" completando una plantilla con lambda; total de kilos con fold+lambda y con map+lambda | lambdas | ejercicio | 1 | P | – | I-3.8 / 5.6 | [UTN-G08-4] |
| NAV-12.1 | Raíz cuadrada o raíz de grado X según la cantidad de argumentos | aridad opcional | ejercicio | 1 | P | — | I-1.6 | [Navas] |
| NAV-12.2 | Variádica: con 1 argumento lo devuelve, con 2 da el máximo, con 3 da las raíces de la cuadrática | aridad | ejercicio | 2 | P | — | I-1.6 / I-1.6 | [Navas] |
| NAV-12.7 | Variádica que despacha según la cantidad de argumentos (0 a 5 o más) | aridad | ejercicio | 2 | P | — | I-1.6 | [Navas] |
| NAV-12.8 | 0 a 3 puntos: vacío, el punto, la distancia o el área | aridad, geometría | ejercicio | 2 | P | — | I-1.6 | [Navas] |
| PRE-1.5a | Función de suma de dos parámetros | define | ejercicio | 1 | P | — | I-1.5 | [PrePLAI] cap. 1 |
| TEC-EX-06..09 | define, let/let* (diferencias), previo/siguiente, cuadrado y potencia | básicos | ejemplo | 1 | P | — | I-1.5 / I-1.7 | [TEC-R] |
| UA-P01-E6a | Distancia euclídea entre dos puntos representados como pares, con casos de prueba | procedimientos, pares | ejercicio | 1 | P | — | I-1.5 | [UA-P01] |
| UA-P02-E1a | Convertir cuatro bits sueltos a su valor decimal con potencias de dos | aritmética | ejercicio | 1 | P | — | I-1.5 | [UA-P02] |
| UA-P04-E4b | Expandir una cantidad variable de pares: versión con auxiliar sobre lista y versión directamente recursiva con `apply` | argumentos variables, `apply` | ejercicio | 2 | P | — | I-1.8 | [UA-P04] |
| UA-T2-4.4 | Tema 2: funciones con número variable de argumentos (punto en la lista de parámetros) | aridad variable | ejemplo | 1 | P | Fixnum 3.2 | I-1.5 | [UA-T2] |
| UCO-P1-E11 | Distancias euclídea, Manhattan y de Chebyshev entre dos puntos | funciones | ejercicio | 1 | P | — | I-1.5 | [UCO-P1] |
| UCO-P1-E4 | Definir unas 14 variables con `define`, algunas calculadas a partir de otras (temperaturas, porcentajes de votos) | define | ejercicio | 1 | P | — | I-1.5 | [UCO-P1] |
| UCO-P1-E7 | Término general de sucesiones: capital con interés compuesto, Fibonacci por fórmula cerrada y cociente de Fibonacci consecutivos que tiende a φ | funciones numéricas | ejercicio | 2 | P | SICP Ex 1.13 (relacionado) | I-1.5 | [UCO-P1] |
| UCO-P1-E8 | Conversiones entre millas y km y entre °C y °F | funciones simples | ejercicio | 1 | P | HtDP (Fahrenheit) | I-1.5 | [UCO-P1] |
| UCO-P4-E10 | Filtrar primos entre dos cotas obligatorias, más argumentos variables | argumentos variádicos | ejercicio | 2 | P | — | I-3.2 | [UCO-P4] |
| UCO-P4-E9 | Igual que E8 pero con número variable de argumentos | argumentos variádicos | ejercicio | 1 | P | — | I-3.2 | [UCO-P4] |
| UCO-T2-EJ | Cuadrado, hipotenusa, cuatro variantes de Herón (con y sin `let`/`let*`) | funciones, let | ejemplo (6 archivos) | 1 | P | — | I-1.5/1.7 | [UCO-temas] `Tema-2/` |
| UCO13-P4-E20 | Predicado "ordenada en forma creciente" sobre una lista, con argumentos variables y con al menos dos argumentos | variádicos | ejercicio | 2 | P | — | I-1.8 / I-3.6 | [UCO13-P4] |
| UCO13-P4-E21 | Contar las apariciones de x entre los argumentos opcionales | variádicos | ejercicio | 1 | P | — | I-1.8 | [UCO13-P4] |
| UCO13-P4-E22 | Comprobar que todos los argumentos variables están entre dos cotas | variádicos | ejercicio | 1 | P | — | I-1.8 | [UCO13-P4] |

#### 1.6 Condicionales

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.2 | Suma de los cuadrados de los dos mayores de tres números | condicionales | ejercicio | 1 | P | SICP Ex 1.3 | I-1.6 | [CHI-PE] |
| FRBA-G1-E1 | predicado: ¿n es múltiplo de 3? | predicados | ejercicio | 1 | P | – | I-1.6 | [UTN-G1] [UTN-MK-VF] |
| FRBA-G1-E2 | predicado de dos argumentos: ¿uno es múltiplo del otro? (el orden cambia entre versiones: buen tema de contrato) | predicados | ejercicio | 1 | P | – | I-1.6 / 2.8 | [UTN-G1] |
| FRBA-G3-E3 | operación sobre un par elegida por tres casos de comparación | condicionales | ejercicio | 1 | P | – | I-1.6 | [UTN-G3] |
| MK-GP-1..14 | valor absoluto por guardas; horas de sueño con "otherwise"; antipatrón "guarda que devuelve True/False"; patrones literales (vocal cerrada); variable anónima; desestructurar tuplas (poder de un soldado); cuándo no desestructurar; orden de las guardas; caso por defecto; puntaje de cartas del "setenta" sin guardas; distancia al origen con fst/snd | casos, patrones | lección | 1–2 | P | – | I-1.6 / 2.5 + recuadro "pattern matching" | [UTN-MK-GP] |
| NAV-12.3 | Reemplazar un carácter por espacio, con los argumentos en cualquier orden | despacho por tipo | ejercicio | 2 | P | — | I-1.6 | [Navas] |
| PF-1..7 | factorial; raíces de una cuadrática como par; signo como carácter; factoriales hasta n y de pares menores; vocales, "más consonantes que vocales", sigla; mover un punto a N/S/E/O y diagonales por composición, distancia; empleados con sucursales (primera, ¿actual es casa matriz?, años para jubilarse según sexo, sucursal compartida, combinación de condiciones) | variados | ejercicio | 1–2 | P | – | I-1.6 / 3.2 / 5.5 / 4.1 | [UTN-PF] |
| TEC-EX-05 | if/cond; juego que reemplaza múltiplos por una palabra; abs | condicionales | ejemplo | 1 | P | — | I-1.6 | [TEC-R] |
| UA-P01-E5 | Predecir valores con cadenas, caracteres, `define`, `if`, `cond` y un `if` que elige el operador a aplicar | cadenas, condicionales | ejercicio | 1 | P (`make-string` es puro) | — | I-1.6 | [UA-P01] |
| UA-S-5 | Seminario: raíz de una ecuación de segundo grado y conversión de Celsius a Fahrenheit, con sus pruebas unitarias | ejemplos completos, pruebas | ejemplo | 1 | P | HtDP | I-1.6 | [UA-Sem] |
| UA06-C1-E2 | Predecir `define`, `if`, `cond` y el operador elegido por un `if` | condicionales | ejercicio | 1 | P | — | I-1.6 | [UA-2006] |
| UCO-P2-E4 | Ángulo entre dos vectores dados por cuatro puntos, con caso de vector nulo y tolerancia | condicionales, flotantes | ejercicio | 2 | P | — | I-1.6 | [UCO-P2] |
| UCO-P2-E9 | Predicados para saber si dos rectas dadas por puntos son paralelas o perpendiculares | predicados | ejercicio | 1 | P | — | I-1.6 | [UCO-P2] |
| UCO-T3-EJ | Ejemplos de if, cond (calificación numérica a nota, cuadrante de un punto), case, distinto?, equivalencias | condicionales | ejemplo (7) | 1 | P | — | I-1.6 | [UCO-temas] `Tema-3/` |

#### 1.7 Variables léxicas

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-RAM-2 | sqrt de Newton con auxiliares y luego con estructura de bloque | bloque | ejemplo | 2 | P | SICP 1.1.7–1.1.8 | I-1.8 / I-1.8 | [CHI-PR] |
| FRBA-M6 | definición local; lambdas en filter, map y fold; currificación (suma, "empieza con") | lambdas, currificación | ejemplo | 1 | P | – | I-1.7 / 5.3 | [UTN-M6] |
| FRBA08-G3-1.13 | paridad solo con sumas y restas: con auxiliar acumulador y sin; extender a negativos | acumulador, inducción | ejercicio | 2 | P | ejemplo even?/odd? del R5RS | I-1.8 (letrec) / 3.7 / 6.8 | [UTN-G08-3] |
| PRE-1.4 | Dos identificadores locales y devolver el máximo | let | ejercicio | 1 | P | — | I-1.7 | [PrePLAI] cap. 1 |
| PRE-3.2b | ¿Qué falla si se usa `let` en lugar de `letrec` para una función local recursiva? | ámbito | ejercicio | 2 | P | — | I-1.8 | [PrePLAI] cap. 3 |
| PRE-5.1 | Distancia entre dos puntos con desestructuración local | def / let | ejemplo | 1 | P | — | I-1.5 | [PrePLAI] PLAY |
| UA-T5b-6 | Apunte "Ámbitos de variables, let y closures": ámbito global y local, `let`, captura de variables en clausuras (sin mutación) | ámbito léxico, clausuras | ejemplo | 1 | P | Fixnum 5 | I-1.7 | [UA-T5b] |
| UCO-P1-E10 | Áreas de triángulo (Herón, con semiperímetro), rombo y trapecio | funciones, let | ejercicio | 1 | P | — | I-1.7 | [UCO-P1] |
| UCO-P1-E13 | Área de un rombo dado por sus vértices, usando `let` para las diagonales | let | ejercicio | 2 | P | — | I-1.7 | [UCO-P1] |
| UCO-P1-E14 | Distancia de un punto a una recta dada por coeficientes, y a una recta dada por dos puntos (con `let`) | let, composición | ejercicio | 2 | P | — | I-1.7 | [UCO-P1] |
| UCO-T1-EJ | Programa que contrasta ámbito léxico y dinámico | ámbito | ejemplo | 2 | P | — | I-1.7 | [UCO-temas] `Tema-1/programa-ambito-lexico.rkt` |

#### 1.8 Primera recursión

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.4..1.10 | Factorial, Fibonacci, potencia, MCD de Euclides, primo?, suma de cuadrados de 1..k, suma de cosenos de 1..k (agrupado, 7) | recursión numérica | ejercicio | 1 | P | SICP 1.2.x | I-1.8 | [CHI-PE] |
| FRBA-G1-E12 | cuadrado perfecto sin flotantes, sumando impares sucesivos con auxiliar de 2 parámetros | recursión con acumulador | ejercicio | 2 | P | – | I-1.8 / 3.7 | [UTN-G1] |
| FRBA-S2/M4a | factorial con guardas y con patrones; inducción con las metáforas del dominó y la fila del cine | recursión, inducción | ejemplo | 1 | P | SICP 1.2.1 | I-1.8 / 6.8 | [UTN-S2] [UTN-M4] |
| FRBA08-G3-1.1 | Fibonacci con guardas y con patrones | recursión | ejercicio | 1 | P | SICP 1.2.2 | I-1.8 | [UTN-G08-3] [UTN-MK-R] |
| FRBA08-G3-1.14 | cociente y resto por restas sucesivas; devolver el par | recursión numérica | ejercicio | 2 | P | – | I-1.8 | [UTN-G08-3] |
| FRBA08-G3-1.16 | mcd de Euclides; mcm probando múltiplos del mayor (¿por qué termina?); mcm por factores primos | recursión numérica | ejercicio | 2–3 | P | L-99 P32, SICP 1.2.5 | I-2.6 / 3.6 | [UTN-G08-3] |
| FRBA08-G3-1.18 | cantidad de cifras en base 2 y en base b; convertir a base b; volver a decimal | recursión numérica | ejercicio | 2 | P | – | I-1.8 | [UTN-G08-3] |
| FRBA08-G3-1.19 | número capicúa | dígitos | ejercicio | 2 | P | – | I-1.8 | [UTN-G08-3] |
| FRBA08-G3-1.23 | ficha que salta de a s desde i hasta caer en múltiplo de m, con tope | iteración (let con nombre) | ejercicio | 2 | P | – | I-1.8 | [UTN-G08-3] |
| FRBA08-G3-1.24 | primera cifra y número sin su primera cifra, sin cadenas | dígitos | ejercicio | 2 | P | – | I-1.8 | [UTN-G08-3] |
| TEC-EX-10 | Sumatorias (0..n, cuadrados, 1/i(i+1), intervalo, Σf con f como parámetro) | series → orden superior | ejemplo | 1 | P | SICP 1.3.1 | I-1.8 / I-5.2 | [TEC-R] |
| TEC-EX-11..12 | Factorial y Fibonacci | recursión | ejemplo | 1 | P | — | I-1.8 | [TEC-R] |
| TEC-EX-13 | Raíz por bisección con cota de error | aproximación | ejemplo | 2 | P | SICP 1.3.3 | I-1.8 | [TEC-R] |
| TEC-EX-14 | Raíz por Newton-Raphson | aproximación | ejemplo | 2 | P | SICP 1.1.7 | I-1.8 | [TEC-R] |
| TEC-T1-2.1..2.2 | Factorial y Fibonacci | recursión | ejercicio | 1 | P | — | I-1.8 | [TEC-TT] |
| UA-T2-2.7 | Tema 2: `suma-hasta` y cómo diseñar la recursión confiando en la llamada recursiva; `alfabeto-hasta` construye una cadena con las letras hasta una dada | primera recursión | ejemplo | 1 | P | — | I-1.8 | [UA-T2] |
| UCO-P3-E1 | Contar las cifras de un entero, en versión iterativa y en versión recursiva | recursión numérica | ejercicio | 1 | P (con `let` con nombre en vez de `do`) | — | I-1.8 / I-3.7 | [UCO-P3] |
| UCO-P3-E2 | Cifra de un entero en una posición dada, con −1 si la posición no existe | recursión numérica | ejercicio | 1 | P | — | I-1.8 | [UCO-P3] |
| UCO-P3-E3 | Predicado de número capicúa | recursión | ejercicio | 1 | P | ~L-99 P06 | I-1.8 | [UCO-P3] |
| UCO-P3-E4 | Primalidad por divisores hasta √n, en versión iterativa y recursiva | recursión | ejercicio | 1 | P | SICP 1.2.6; L-99 P31 | I-2.5 | [UCO-P3] |
| UCO-T4-EJ1 | Factorial, Fibonacci doble (árbol de activación), Hanoi, versiones de cola (suma de recíprocos de cuadrados, π/8, serie del seno) | recursión | ejemplo | 2 | P | SICP 1.2.1–1.2.2 | I-1.8 / I-3.7 | [UCO-temas] `Tema-4/recursion-*.rkt` |
| UCO-T4-EJ3 | Raíz por Newton, bisección, método general de Newton, `let` con nombre, `do` | aproximación | ejemplo | 2 | P* (`do`) | SICP 1.1.7, 1.3.3 | I-1.8 / I-5.8 | [UCO-temas] `Tema-4/` |
| UCO13-P3-E7 | MCD de Euclides, en versión iterativa y recursiva | recursión | ejercicio | 1 | P | SICP 1.2.5; L-99 P32 | I-2.6 | [UCO13-P3] |

### Parte I, capítulo 2 — Funciones y transparencia referencial (46)

#### 2.1 Expresiones y sentencias

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| UA-T2-1.2.5 | Tema 2: un "pipeline" de vehículo autónomo escrito como composición de cuatro funciones | composición | ejemplo | 1 | P | — | I-2.1 | [UA-T2] |
| UA-T2-1.3 | Tema 2: pasos de ejecución, mutación, efectos laterales y estado local mutable en C/Swift/Scheme, como lo que falta en programación funcional | declarativo frente a imperativo | ejemplo | 1 | E (contraejemplos) | MacLennan 1.1 | I-2.1 | [UA-T2] |

#### 2.2 El orden de evaluación no importa

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-S4 | `cuadrado (3+4)` reducido de tres maneras distintas | orden de evaluación | ejemplo | 1 | P | SICP 1.1.5 | I-2.2 / 2.6 / 6.1 | [UTN-S4] |

#### 2.3 Transparencia referencial

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-S1 | función en pseudo-Pascal que alterna un flag global: f(1) da dos resultados distintos y la suma no conmuta | transparencia referencial | ejemplo | 1 | E (es el contraejemplo; en Parte I solo se lee) | – | I-2.2 | [UTN-S1] |
| FRT-py | función impura con variable global frente a una pura, en Python | transparencia referencial | ejemplo | 1 | E  | – | I-2.3 (solo contraste) | [UTN-FRT] |
| UA06-C1-E9 | Una función "mágica" que devuelve 1, 2, 3… en cada llamada: evaluar una expresión con ella en ambos órdenes y ver que el resultado cambia | contraejemplo de transparencia referencial | ejercicio | 2 | E (es el contraejemplo; bloque no ejecutable) | Simply Scheme / SICP 3.1 | I-2.2 | [UA-2006] |

#### 2.4 Interfaces manifiestas

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-4.1 | Interfaz de lista desde BNF (vacía, construir, primero, resto, ¿todos números?, ¿todos símbolos?, ¿todos cumplen p?) en dos representaciones | interfaces, BNF | ejercicio | 2 | P | — | I-2.8 / I-4.1 | [CHI-PE] |
| EF-inferencia | definiciones anónimas del Prelude (fst, snd, curry, uncurry, id, const, compose, flip, $, last, init, null, ++, map y filter por comprensión): inferir el tipo y ponerles el nombre real | interfaces, contratos | ejercicio | 2 | P | – | I-2.4 / 2.8 / 5.7 | [UTN-EF] |

#### 2.5 Definir funciones

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-G1-E10 | dispersión de tres lecturas del nivel de un río sin condicionales (extender max/min a 3); clasificar días parejos/locos/normales, el tercero definido con los otros dos | composición, casos | ejercicio | 1 | P | – | I-2.5 | [UTN-G1] |
| FRBA-G1-E11 | peso de un pino según altura en dos tramos; ¿le sirve a la fábrica? por rango; componerlas | casos + composición | ejercicio | 2 | P | – | I-2.5 | [UTN-G1] [UTN-MK-VF] |
| FRBA-G1-E5 | año bisiesto reutilizando el predicado de múltiplo | definir por composición/casos | ejercicio | 1 | P | HtDP | I-2.5 | [UTN-G1] |
| FRBA-G1-E8 | "hace frío" sobre °F reutilizando la conversión | composición | ejercicio | 1 | P | – | I-2.5 | [UTN-G1] |
| FRBA-G3-E4 | notas de dos parciales: "bochazo" sin condicional, aprobó, promocionó, consulta compuesta | predicados, composición | ejercicio | 1–2 | P | – | I-2.5 | [UTN-G3] |
| FRBA-G4-OSL17 | crecimiento anual por edad (tabla por tramos); crecimiento entre edades; alturas en un año; altura en varias edades | casos + map/suma | ejercicio | 2 | P | – | I-2.5 + 5.1 | [UTN-G4] |
| NAV-9.12 | ¿Tres puntos forman un triángulo equilátero? (cuidado con la igualdad de flotantes) | geometría | ejercicio | 1 | P | — | I-2.5 | [Navas] |
| UA-P01-E6b | Decidir si un triángulo (tres puntos) es isósceles sin usar `if`, solo combinando `and`/`or`/`not` y la distancia anterior | composición booleana | ejercicio | 2 | P | — | I-2.5 | [UA-P01] |
| UA-P02-E2 | Cifrado de César de un carácter (y su inverso) con desplazamiento positivo o negativo, mayúsculas conservadas, construido con cuatro auxiliares pequeñas y `modulo` | descomposición en auxiliares | ejercicio | 2 | P | — | I-2.5 | [UA-P02] |
| UA-P02-E3 | El menor de tres números en dos versiones: con `if` anidados y como composición de una auxiliar `menor` | por casos frente a composición | ejercicio | 1 | P | — | I-2.5 | [UA-P02] |
| UA-P02-E6a | Una carta como símbolo de dos caracteres (valor y palo): obtener el par (valor . palo) con auxiliares por casos | símbolos, `symbol->string`, por casos | ejercicio | 2 | P (los palos en Unicode no son portables a R5RS: usar letras) | — | I-2.5 | [UA-P02] |
| UA-P02-E6b | Clasificar una mano de tres cartas en trío, pareja o nada, informando el valor repetido | por casos | ejercicio | 2 | P | Simply Scheme (póker) | I-2.5 | [UA-P02] |
| UA-T2-1.2 | Tema 2: `cuadrado`, `suma-cuadrados`, tiempo de impacto de un objeto que cae construido con auxiliares pequeñas | funciones auxiliares | ejemplo | 1 | P | SICP 1.1.4 | I-2.5 | [UA-T2] |
| UCO-P1-E12 | Área de un triángulo dado por sus vértices, reutilizando E10 y E11 | composición | ejercicio | 1 | P | — | I-2.5 | [UCO-P1] |
| UCO-P1-E15 | Área de un trapecio dado por sus vértices, combinando distancia, distancia a recta y área | composición | ejercicio | 2 | P | — | I-2.5 | [UCO-P1] |
| UCO-P1-E9 | Polígono regular de n lados: perímetro, ángulo central, apotema y área encadenados | composición | ejercicio | 1 | P | — | I-2.5 | [UCO-P1] |
| UCO-P2-E10 | Área de un trapecio con los vértices en orden desconocido (hay que deducir las bases) | casos | ejercicio | 3 | P | — | I-2.5 | [UCO-P2] |
| UCO-P2-E11 | Área de un rombo con los vértices desordenados (hay que deducir las diagonales) | casos | ejercicio | 3 | P | — | I-2.5 | [UCO-P2] |
| UCO-P2-E12 | Clasificar el cuadrilátero convexo que forman cuatro puntos (10 tipos) | casos, integrador | ejercicio | 3 | P | — | I-2.5 (cierre del cap. 2) | [UCO-P2] |
| UCO-P2-E3 | Con `case`, devolver el código postal provincial de cada provincia andaluza | case / enumeración | ejercicio | 1 | P | — | I-2.5 (por enumeración); I-3.9 (versión con lista de asociación) | [UCO-P2] |
| UCO-P2-E5 | Posición relativa de dos rectas en forma general (coinciden, paralelas, secantes, perpendiculares) | análisis por casos | ejercicio | 2 | P | — | I-2.5 | [UCO-P2] |
| UCO-P2-E6 | Posición relativa de dos circunferencias, con 8 casos codificados | análisis por casos | ejercicio | 2 | P | — | I-2.5 | [UCO-P2] |
| UCO-P2-E7 | Clasificar un punto según la región que forman la circunferencia, el cuadrado y el rombo unitarios (las tres "bolas" L2, L∞ y L1) | casos, reutilización | ejercicio | 2 | P | — | I-2.5 | [UCO-P2] |
| UCO-P2-E8 | Clasificar un triángulo por sus ángulos (recto, acutángulo, obtusángulo, degenerado) | casos | ejercicio | 2 | P | — | I-2.5 | [UCO-P2] |
| UCO-P4-E5 | Determinante 3×3 y área de triángulo por determinante | aritmética | ejercicio | 1 | P | — | I-2.5 | [UCO-P4] |
| UCO13-P3-E10 | Variante de la función de Ackermann con casos base particulares | recursión múltiple | ejercicio | 2 | P | ~SICP Ex 1.10 | I-2.5 | [UCO13-P3] |
| UCO13-P3-E8 | Suma de divisores propios, números amigos y números perfectos (perfecto = amigo de sí mismo) | composición | ejercicio | 2 | P | — | I-2.5 | [UCO13-P3] |

#### 2.6 El modelo de sustitución

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-C1-1 | Función de nombre misterioso sobre listas anidadas: evaluarla, deducir qué hace y nombrarla, eliminar el cálculo repetido con `let`, discutir el régimen de sustitución de `let`, extraer un auxiliar | lectura de código | examen | 3 | P | — | I-2.3 / I-4.5 | [CHI-PC] |
| PRE-3.1a | Desarrollar paso a paso foldl y foldr con cons y explicar por qué uno invierte la lista | modelo de sustitución, plegar | ejercicio | 2 | P | — | I-5.6 / I-5.6 | [PrePLAI] cap. 3 |
| UA-P02-E4a | Traza de sustitución de una expresión que construye pares, en orden aplicativo y en orden normal | modelo de sustitución | ejercicio | 2 | P | SICP 1.1.5 | I-2.6 | [UA-P02] |
| UA-T2-1.4 | Tema 2: las cuatro reglas del modelo de sustitución, con la regla 4 en dos variantes (aplicativo/normal), y dos trazas completas | modelo de sustitución | ejemplo | 2 | P | SICP 1.1.5 | I-2.6 | [UA-T2] |

#### 2.7 Razonamiento ecuacional

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| EAF-2 | append propio; comp; map, filter y foldr presentados por sus leyes ecuacionales y luego implementados | leyes / orden superior | ejemplo | 2 | P | — | I-3.1 / I-5.x | [EAFIT] |
| FRBA-Final-2017 | analizar una función recursiva sobre lista de pares (todos los primeros > 3) | razonamiento | examen | 1 | P | – | I-2.7 | <https://docs.google.com/document/d/1v4DUkazDN38KaujUNmKBZCf3WjJCTCASi9MHq_l6cNM> [solo el fragmento de la búsqueda, NV] |

#### 2.8 Contratos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA08-G4-1.1/1.3 | calcular tipos de funciones misteriosas; tipo de un "rechazar dos veces" y ejemplo de uso | tipos | ejercicio | 2 | P | – | I-2.4 (como contrato) + recuadro Haskell | [UTN-G08-4] |
| MK-INF-1..18 | 18 funciones misteriosas para inferir el tipo: aplicar; dos predicados con or; combinar resultados de m; triple composición; flip; mapear par; primero que cumple; constante; sumar mapeo filtrado; condicional; desafío `(.)(.)(.)` | inferencia | ejercicio | 2–3 | P | – | I-2.4 (escribir contrato) / 5.x | [UTN-MK-INF] |
| MK-PTD-1..11 | dar tipos a: sumar dos, mitad, multiplicar, largo de show, longitud par, fuera de rango (sirve para números y caracteres), devolver el primero ignorando el segundo, suma par, "no tan distintos", máximo/mínimo de tres | contratos, polimorfismo | ejercicio | 1–2 | P | – | I-2.8; "devolver el primero" en I-5.7 (const) | [UTN-MK-PTD] |
| PRE-4.1 | Duplicar los elementos de una lista, con contrato y tests (y versión que valida el argumento con un error) | metodología | ejemplo | 1 | P | — | I-2.8 | [PrePLAI] defun |
| UNAM-P2-E1 | Ackermann con error si los argumentos no son naturales | recursión, contratos | ejercicio | 2 | P | SICP Ex 1.10 | I-2.5 | [UNAM-M] p. 13 |

### Parte I, capítulo 3 — Secuencias, conjuntos y funciones finitas (148)

#### 3.0 Varias secciones

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-M4b | primo (con "no hay divisores"); length, sum, last, take, drop, nth, elem, append, reverse y maximum recursivos | recursión sobre listas | ejemplo | 1 | P | L-99 P01–P05 | I-3.x | [UTN-M4] |
| FRM-TP5 | potencia por patrones; valor absoluto; sumatoria; divisor por restas; mcd; cantidad; eliminar todas las ocurrencias; inserción ordenada; intersección; inversa; ¿ordenada?; suma; último; árbol binario (altura, cantidad, recorrido) | recursión, árboles | ejercicio | 1–2 | P | L-99 P01/P04/P05; SICP 1.2.5 | I-3.x; árbol en I-4.2 | [UTN-FRM] [NV fidelidad] |
| UCO-T5-EJ | Listas: aplanar (`elementos`) y contar átomos, profundidad, invertir, filtrar, extremos, pertenencia profunda, list-ref; vectores: máximo, maximin, producto de matrices, `vector-map`, `build-vector` | listas anidadas, vectores | ejemplo (unos 25) | 1–2 | P* (`vector-fill!` es E) | L-99 P07 | I-3.x / I-4.5 | [UCO-temas] `Tema-5/listas/ y vectores/` |

#### 3.1 Listas como secuencias

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-RAM-1 | Plantilla de recursión sobre listas a partir de la BNF y los axiomas de listas; suma de una lista; invertir como ejercicio | recursión de listas | ejemplo + ejercicio | 1 | P | — | I-3.1 | [CHI-PR] |
| MK-L-1..14 | "Tuiter": ¿cuántos hay? (por qué la tupla no sirve); listas; cadenas como listas; primeros 3; textos; explorar y tipar map; truncar textos; armar csv con intercalado; "tuit corto"; contar cortos con filter; tipo de filter; resumir (pipeline) | listas, map/filter | lección/proyecto | 1–2 | P | – | I-3.1 / 5.1 / 5.4 / 5.5 | [UTN-MK-L] |
| PRE-4.3.1 | Ejemplos length y contains?; ejercicios sum, reverse, map y foldl sobre listas | plantilla de listas | ejemplo + ejercicio (4) | 1 | P | L-99 P05 | I-3.1–3.5 | [PrePLAI] defun |
| TEC-EX-15+17 | Primitivas de listas; pertenencia, longitud, n-ésimo (con −1), último, pares, unir, invertir | listas | ejemplo | 1 | P | L-99 P01, P03–P05 | I-3.1–3.3 | [TEC-R] |
| UVA-P1-1 | Especificación inductiva de listas de símbolos y gramática de listas de listas de símbolos | especificación inductiva | examen | 2 | P | EOPL 1.1 | I-3.1 / I-6.8 | [UVA-P1] |

#### 3.2 Seleccionar elementos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-2.1 | k-ésimo elemento; discutir qué hacer si k está fuera de rango | seleccionar | ejercicio | 1 | P | L-99 P03 | I-3.2 / I-2.8 | [CHI-PE] |
| CHI-EJ-2.4/2.5 | Tomar y descartar los n primeros | seleccionar | ejercicio | 1 | P | L-99 P17 | I-3.2 | [CHI-PE] |
| CHI-EJ-2.6 | Sublista por rango de índices, usando 2.4 y 2.5 | composición | ejercicio | 1 | P | L-99 P18 | I-3.3 | [CHI-PE] |
| FRBA-G4-L2 | muestras de frecuencia cardíaca cada 10 min (dato constante): promedio, valor en el minuto m, prefijo hasta m | índice, prefijo | ejercicio | 1–2 | P | L-99 P03 | I-3.2 | [UTN-G4] |
| FRBA-G4-OSL14/15 | descubrir take-while; prefijos de pares, de divisores y de no-divisores | take-while | ejercicio | 1 | P | – | I-3.2 / 5.4 | [UTN-G4] |
| FRBA08-G3-1.17 | de una lista de cadenas: las de una palabra, las largas, longitudes de las que empiezan en mayúscula, "vocalosa" | cadenas como listas | ejercicio | 2 | P | – | I-3.5 | [UTN-G08-3] |
| FRBA08-G3-1.2/1.3 | pertenencia; intersección | recursión sobre listas | ejercicio | 1–2 | P | SICP memq | I-3.2 / 3.8 | [UTN-G08-3] [UTN-MK-R] |
| FRM-examen | 1..n−1; promedio por (nombre, nota1, nota2); área total de triángulos; distancia entre puntos; k-ésimo; combinar listas; transformar (map); constante; componer | variados | examen (reconstruido) | 1–2 | P | L-99 P03 | I-3.2 / 5.5 / 5.7 | [UTN-FRM] [NV] |
| NAV-9.10 | Pertenencia sin member | buscar | ejercicio | 1 | P | — | I-3.2 | [Navas] |
| NAV-9.11 | Eliminar un número de una lista | filtrar | ejercicio | 1 | P | — | I-3.2 | [Navas] |
| TEC-T1-2.3 | Pertenencia | listas | ejercicio | 1 | P | — | I-3.2 | [TEC-TT] |
| TEC-T1-2.4 | Eliminar un elemento de una lista | listas | ejercicio | 1 | P | — | I-3.2 | [TEC-TT] |
| UA-P03-E1d | Pertenencia de un elemento a una lista y, con ella, de un carácter a una cadena | pertenencia | ejercicio | 1 | P | MacLennan 3.2 | I-3.2 | [UA-P03] |
| UA-P04-E2a | Insertar un dato en una posición (0 = cabeza) | seleccionar/insertar | ejercicio | 1 | P | L-99 P21 | I-3.2 | [UA-P04] |
| UCO-P4-E11 | Repartir los elementos de una lista en dos listas según posición par o impar | recursión sobre listas | ejercicio | 2 | P | — | I-3.2 | [UCO-P4] |
| UCO-P4-E8 | Filtrar los primos de una lista | filtrar | ejercicio | 1 | P | — | I-3.2 / I-5.4 | [UCO-P4] |
| UCO13-P4-E19 | Separar posiciones impares y pares (variante de UCO-P4-E11) | listas | ejercicio | 2 | P | — | I-3.2 | [UCO13-P4] |
| UNAM-P2-E7 | Conservar los elementos en posiciones impares | seleccionar | ejercicio | 1 | P | ~L-99 P16 | I-3.2 | [UNAM-M] |

#### 3.3 Concatenar

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-2.3 | Invertir una lista | invertir | ejercicio | 1 | P | L-99 P05 | I-3.3 | [CHI-PE] |
| CHI-EJ-2.7 | Concatenar dos listas | concatenar | ejercicio | 1 | P | — | I-3.3 | [CHI-PE] |
| FRBA-G4-L3 | ¿la concatenación de sublistas es capicúa? | concatenar/invertir | ejercicio | 1 | P | L-99 P06 | I-3.3 | [UTN-G4] [UTN-MK-PL] |
| FRBA08-G3-1.11 | invertir; predecir qué pasa con una lista de palabras contra una lista de una sola frase | invertir | ejercicio | 1 | P | L-99 P05, SICP ej. 2.18 | I-3.3 | [UTN-G08-3] [UTN-MK-R] |
| NAV-9.13 | Aplanar un nivel una lista de listas | concatenar | ejercicio | 1 | P | ~L-99 P07 (un nivel) | I-3.3 | [Navas] |
| UA-P04-E3a | Llevar al frente la primera aparición de un dato, sin alterar el resto | reconstruir listas | ejercicio | 2 | P | — | I-3.3 | [UA-P04] |
| UA-T2-4.3 | Tema 2: reimplementar `list-ref`, `list-tail`, `append`, `reverse` (con añadir-al-final), `cuadrados-hasta`, `filtra-pares`, `primo?` por divisores | recursión que construye listas | ejemplo | 2 | P | MacLennan 3.2–3.6 | I-3.3 | [UA-T2] |
| UCO-P4-E12 | Mezclar dos listas ordenadas | recursión doble | ejercicio | 2 | P | — | I-3.6 | [UCO-P4] |
| UCO13-P4-E9 | Concatenar dos listas solo con cons, car y cdr | concatenar | ejercicio | 1 | P | — | I-3.3 | [UCO13-P4] |
| UNAM-P2-E4 | Aplicar f a primero y último, quitarlos y repetir (error si la longitud es impar) | listas | ejercicio | 2 | P | — | I-3.3 | [UNAM-M] |
| UNAM-P2-E8 | Mezclar dos listas ordenadas | merge | ejercicio | 1 | P | — | I-3.6 | [UNAM-M] |
| USM-T4-6 | Cruzar dos listas intercambiando sus prefijos de longitud n | listas | ejercicio | 1 | P | ~L-99 P17 | I-3.3 | [USM-T4] |

#### 3.4 Reducir

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-2.8..2.10 | Resta sucesiva (asociando a izquierda), suma y producto de una lista | reducir | ejercicio | 1 | P | — | I-3.4 | [CHI-PE] |
| FRBA-G4-L1 | sumar una lista | reducir | ejercicio | 1 | P | SICP 2.2 | I-3.4 | [UTN-G4] |
| FRBA08-G3-1.5..1.7 | productoria; máximo; sublista de menores a n | reducir, seleccionar | ejercicio | 1 | P | – | I-3.4 / 3.2 | [UTN-G08-3] [UTN-MK-R] |
| NAV-9.14 | Contar vocales en una lista de cadenas | cadenas | ejercicio | 1 | P | — | I-3.4 | [Navas] |
| NAV-9.4 | Concatenar todas las cadenas de una lista | reducir | ejercicio | 1 | P | — | I-3.4 | [Navas] |
| NAV-9.6 | Máximo de una lista de 5 números (devolverlo, no imprimirlo) | reducir | ejercicio | 1 | P | — | I-3.4 | [Navas] |
| NAV-9.7 | Cadena o cadenas más largas, con empates | reducir con empates | ejercicio | 2 | P | — | I-3.4 | [Navas] |
| NAV-9.8 | Contar pares e impares (devolverlos como par en vez de imprimirlos) | reducir | ejercicio | 1 | P* | — | I-3.4 | [Navas] |
| NAV-9.9 | Sumar los pares de una lista | filtrar + reducir | ejercicio | 1 | P | — | I-3.4 / I-5.5 | [Navas] |
| UA-P03-E1a | Mínimo de una lista no vacía usando una auxiliar de dos argumentos; preguntas guiadas sobre qué recibe y qué devuelve la llamada recursiva | reducir, confiar en la recursión | ejercicio | 1 | P | — | I-3.4 | [UA-P03] |
| UA-P03-E1b | Concatenar una lista de caracteres en una cadena, recursivamente | reducir | ejercicio | 1 | P | — | I-3.4 | [UA-P03] |
| UA-P03-E4 | Contar en una lista de pares cuántos tienen sus dos componentes iguales | reducir | ejercicio | 1 | P | — | I-3.4 | [UA-P03] |
| UA-P03-E5 | Manos de póker de cinco cartas: palo de una carta, cuántas cartas de un palo, ¿es escalera? (valores consecutivos crecientes) | reducir, comparar consecutivos | ejercicio | 2 | P | Simply Scheme (póker) | I-3.4 | [UA-P03] |
| UA-P03-E6 | Sumar por separado pares e impares devolviendo un par como acumulador (con auxiliares que incrementan un lado del par); la cadena más larga y su longitud | reducir a un par | ejercicio | 2 | P | — | I-3.4 | [UA-P03] |
| UA-T2-2.8 | Tema 2: `suma-lista`, `longitud`, cómo comprobar un único elemento sin `length`, `veces` (apariciones) | recursión sobre listas | ejemplo | 1 | P | MacLennan 3.4 | I-3.4 | [UA-T2] |
| UCO-P4-E2 | Media aritmética de un vector, en versión iterativa | vectores, reducción | ejercicio | 1 | P | — | I-3.4 | [UCO-P4] |
| UCO-P4-E4 | Máximo de los mínimos de cada columna de una matriz | vectores, reducción | ejercicio | 2 | P | — | I-3.4 | [UCO-P4] |

#### 3.5 Transformar elemento a elemento

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-2.12/2.13 | Cuadrados y mitades de una lista; explicar el resultado racional exacto | transformar, exactitud | ejercicio | 1 | P | — | I-3.5 | [CHI-PE] |
| FRBA08-G2-4.6/4.7 | saldo mes a mes y de un mes; días lluviosos/secos y suma de lluvias significativas | map 2 listas, filtrar/sumar | ejercicio | 1 | P | – | I-3.5 / 5.4 | [UTN-G08-2] |
| FRBA08-G3-1.20 | índices de días con lluvia (aparear con 1..n) | enumerar | ejercicio | 2 | P | – | I-3.5 | [UTN-G08-3] |
| FRBA08-G3-1.4 | descartar mayores a un umbral y ajustar pares e impares | transformar | ejercicio | 1 | P | – | I-3.5 | [UTN-G08-3] [UTN-MK-R] |
| FRBA08-G3-1.8/1.9 | promedios recursivos; diferencias absolutas entre consecutivos | recorrer de a pares | ejercicio | 2 | P | – | I-3.5 | [UTN-G08-3] [UTN-MK-R] |
| NAV-9.15 | Quitar las vocales de cada cadena | transformar | ejercicio | 1 | P | — | I-3.5 | [Navas] |
| TEC-EX-23 | Vectores y matrices como listas: igualdad, suma, producto escalar, traspuesta, vector×matriz, matriz×matriz | listas de listas | ejemplo | 2 | P | SICP Ex 2.37 | I-3.5 / I-5.1 | [TEC-R] |
| UA-P03-E1c | Cifrar y descifrar una cadena completa con el cifrado de César de un carácter (pasar por lista de caracteres) | transformar | ejercicio | 2 | P | — | I-3.5 | [UA-P03] |
| UA-P04-E1a | Para un prefijo y una lista de palabras, la lista de booleanos que indica de cuáles es prefijo | transformar | ejercicio | 1 | P | — | I-3.5 | [UA-P04] |
| UA-P04-E1b | Elegir la cadena más larga posición a posición en dos listas de largo arbitrario, agregando el sobrante de la más larga | recorrer dos listas | ejercicio | 2 | P | — | I-3.5 | [UA-P04] |
| UA-P04-E3b | Emparejar posición a posición una lista de símbolos con una de números, con una condición de filtrado | recorrer dos listas (zip) | ejercicio | 2 | P | — | I-3.5 | [UA-P04] |
| UA-P04-E4a | Repetir un dato n veces a partir de un par (dato . n) | generar | ejercicio | 1 | P | L-99 P15 (parcial) | I-3.5 | [UA-P04] |
| UA-P04-E4c | Expandir una lista donde cada número indica cuántas veces repetir el elemento siguiente | decodificar | ejercicio | 2 | P | L-99 P12 (variante) | I-3.5 | [UA-P04] |
| UA-P04-E6 | Truco de cartas de 21 cartas: repartir en tres montones, tomar el elemento central, recomponer la baraja según el montón elegido; todo puro | proyecto chico con listas | ejercicio | 3 | P | — | I-3.5 | [UA-P04] |
| UCO-P4-E3 | Extraer una columna de una matriz representada como vector de vectores | vectores | ejercicio | 2 | P* (con `list->vector`) | — | I-3.5 | [UCO-P4] |
| UCO13-P4-E15 | Lista de pares (n, n²) | transformar | ejercicio | 1 | P | — | I-3.5 | [UCO13-P4] |
| UNAM-P2-E3 | Polinomios como lista de coeficientes: derivar dos, sumarlos y evaluar en x | listas numéricas | ejercicio | 2 | P | — | I-3.5 / I-4.6 | [UNAM-M] |
| UVA-TB-1 | Reemplazar el elemento n de una lista por x | listas | ejercicio | 1 | P | EOPL Ex 1.19 | I-3.2 | [UVA-TB] |
| UVA-TB-3 | Convertir cada elemento en una sublista de n copias | generar | ejercicio | 1 | P | ~L-99 P15 | I-3.5 | [UVA-TB] |

#### 3.6 Generar y comparar

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-2.2 | Lista de los primeros k números de Fibonacci | generar | ejercicio | 1 | P | — | I-3.6 | [CHI-PE] |
| EF-ordenada | ¿lista ordenada? en 5 pasos: recursiva; con foldl; caso vacío; con criterio ascendente o descendente; tipo | funcional recursivo | ejercicio | 2 | P | – | I-3.6 → 5.2 | [UTN-EF] |
| FRBA-G4-OSL16 | ingresos/egresos de 12 meses con rangos aritméticos: ¿algún mes con saldo > x? | rangos, map de 2 listas | ejercicio | 2 | P | L-99 P22 | I-3.6 | [UTN-G4] |
| FRBA-G4-OSL7 | divisores de n | generar | ejercicio | 1 | P | – | I-3.6 | [UTN-G4] |
| FRBA08-G3-1.12 | quitar máximo y mínimo; quitar k de cada punta; "todos iguales" de tres maneras | seleccionar, comparar | ejercicio | 2 | P | – | I-3.6 | [UTN-G08-3] |
| FRBA08-G3-1.15 | ¿es primo?; siguiente primo; factores primos con multiplicidad | recursión numérica | ejercicio | 2–3 | P | L-99 P31/P35, SICP 1.2.6 | I-3.6 | [UTN-G08-3] |
| FRBA08-G3-1.22 | ¿lista ordenada? (recursiva; con fold, más difícil) | comparar | ejercicio | 2 | P | – | I-3.6 / 5.6 | [UTN-G08-3] [UTN-EF] |
| FRBA08-G3-1.26 | fila n del triángulo de Pascal (recursiva); triángulo completo con map | generar | ejercicio | 2 | P | SICP ej. 1.12 | I-3.6 / 5.1 | [UTN-G08-3] |
| FRBA08-G3-1.27 | ordenar por selección (con "sacar uno"); quicksort; quicksort según criterio | ordenamiento | ejercicio | 2–3 | P | HtDP sort | I-3.6 / 5.8 | [UTN-G08-3] |
| NAV-12.9 | Etiquetar con "sí"/"no" la primalidad de cada número en [A,B], con cotas en cualquier orden | generar | ejercicio | 2 | P | — | I-3.6 | [Navas] |
| NAV-9.1 | Ordenar enteros de mayor a menor con repetidos, sin usar sort | ordenar | ejercicio | 2 | P | — | I-3.6 | [Navas] |
| NAV-9.17 | Ordenar cadenas por longitud sin sort | ordenar | ejercicio | 2 | P | — | I-3.6 | [Navas] |
| NAV-9.18 | Si la lista viene en orden descendente, devolver dos valores (pares e impares); si no, ordenarla | values, casos | ejercicio | 2 | P | — | I-3.6 | [Navas] |
| TEC-EX-18..21 | Selección, inserción y quicksort (dos variantes) | ordenar | ejemplo | 2 | P | — | I-3.6 | [TEC-R] |
| TEC-T1-2.5 | Quicksort | ordenar | ejercicio | 2 | P | — | I-3.10 | [TEC-TT] |
| UA-P03-E2a | ¿Son todos los elementos iguales? | comparar | ejercicio | 1 | P | — | I-3.6 | [UA-P03] |
| UA-P04-E2bc | Insertar en una lista ordenada y, con eso, ordenar por inserción | ordenamiento | ejercicio | 2 | P | HtDP (sort) | I-3.6 | [UA-P04] |
| UA-T3-2.6 | Tema 3: triángulo de Pascal: elemento por recursión doble y fila siguiente a partir de la anterior sumando de a pares | generar | ejemplo | 2 | P | SICP ej. 1.12 | I-3.6 | [UA-T3] |
| UA06-C3-E3 | Ordenar palabras alfabéticamente por inserción y decir qué proceso genera | ordenamiento | ejercicio | 2 | P | — | I-3.6 | [UA-2006] |
| UCO-P2-E2 | Comparar eq?, eqv?, equal? y = sobre racionales, enteros, flotantes, cadenas, pares y lambdas (unos 40 casos) (agrupado) | igualdad | drill | 2 | P | — | I-3.6 | [UCO-P2] |
| UCO-P4-E13 | Mergesort usando E11 y E12 (incluye una traza de la división) | ordenación | ejercicio | 2 | P | — | I-3.6 | [UCO-P4] |
| UCO-P4-E14 | Mergesort con número variable de argumentos | variádicos | ejercicio | 1 | P | — | I-3.6 | [UCO-P4] |
| UCO-P4-E6 | Lista de los primos ≤ n | generar listas | ejercicio | 1 | P | L-99 P39 | I-3.6 | [UCO-P4] |
| UCO-P4-E7 | Descomposición en factores primos como lista | generar listas | ejercicio | 2 | P | L-99 P35 | I-3.7 | [UCO-P4] |
| UCO13-P4-E14 | Tabla de multiplicar de n como lista | generar | ejercicio | 1 | P | — | I-3.6 / I-5.1 | [UCO13-P4] |
| UNAM-P2-E5 | Comparar longitudes sin length, devolviendo un símbolo | recursión doble | ejercicio | 1 | P | — | I-3.6 | [UNAM-M] |
| UNAM-P2-E9 | Ordenar listas de listas por longitud | ordenar | ejercicio | 2 | P | ~L-99 P28 | I-3.6 | [UNAM-M] |
| USM-T4-4 | Replicar cada elemento según una lista paralela de repeticiones | generar | ejercicio | 1 | P | ~L-99 P15 | I-3.6 | [USM-T4] |
| USM-T4-9 | Todas las permutaciones | generar | ejercicio | 2 | P | SICP 2.2.3 | I-3.6 / I-5.6 | [USM-T4] |
| UVA-TB-2 | Lista de todos los sufijos de una lista | generar | ejercicio | 1 | P | (`tails` de Haskell) | I-3.6 | [UVA-TB] |
| UVA-TB-4 | Lista de los factoriales de 0 a n | generar | ejercicio | 1 | P | — | I-3.6 | [UVA-TB] |

#### 3.7 Rendimiento y recursión de cola

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| EAF-1 | Factorial no de cola frente a factorial de cola (con acumulador) | cola | ejemplo | 1 | P | — | I-3.7 | [EAFIT] |
| NAV-10 | Longitud con "posposición de trabajo" frente a longitud con recursión de cola, con trazas paso a paso | cola, acumulador | ejemplo | 1 | P | SICP 1.2.1 | I-3.7 | [Navas] p. 67 |
| UA-P06-E1 | Concatenar una lista de cadenas con proceso iterativo; mínimo y máximo a la vez con recursión de cola | recursión de cola, acumuladores | ejercicio | 1 | P | — | I-3.7 | [UA-P06] |
| UA-P06-E2 | Expandir pares con recursión de cola; rotar k lugares usando la misma lista como acumulador | recursión de cola | ejercicio | 2 | P | L-99 P19 | I-3.7 | [UA-P06] |
| UA-P06-E3b | Valor decimal de una lista de bits por el método de Horner (multiplicar por 2 y sumar), iterativo | acumulador | ejercicio | 1 | P | — | I-3.7 | [UA-P06] |
| UA-T3-1/2 | Tema 3: la pila de la recursión, coste espacial, Fibonacci exponencial; factorial, longitud, suma de lista y Fibonacci iterativos | recursión de cola | ejemplo | 2 | P | SICP 1.2 | I-3.7 | [UA-T3] |
| UA06-C3-E1 | Clasificar cinco procedimientos según generen procesos recursivos o iterativos, según dónde quede la llamada auxiliar | procesos | ejercicio | 2 | P | SICP 1.2.1 | I-3.7 | [UA-2006] |
| UA06-C3-E2 | Primera letra de cada palabra de una lista, en versión recursiva e iterativa | procesos | ejercicio | 1 | P | — | I-3.7 | [UA-2006] |
| UA06-C3-E4 | Contar cambios de signo en una lista de números saltando los ceros, con proceso iterativo | acumuladores | ejercicio | 2 | P | — | I-3.7 | [UA-2006] |
| UA06-C3-E5 | Número romano a arábigo, explicando el tipo de proceso | acumuladores | ejercicio | 2 | P | — | I-3.7 | [UA-2006] |
| UA06-C3-E6 | Potencia por multiplicaciones sucesivas: pasar la versión recursiva a iterativa | procesos | ejercicio | 1 | P | SICP 1.2.4 | I-3.7 | [UA-2006] |
| UCO-P3-E5 | Término de (1+1/n)^n y su límite por diferencia entre términos consecutivos menor que una cota | iteración con cota | ejercicio | 2 | P | — | I-3.7 | [UCO-P3] |
| UCO-P3-E6 | Aproximar φ con radicales anidados de n términos, en versión recursiva e iterativa | recursión / cola | ejercicio | 2 | P | — | I-3.7 | [UCO-P3] |
| UCO13-P3-E1 | Fibonacci por la fórmula de Binet y aproximación de φ hasta una cota | numérico | ejercicio | 2 | P | — | I-3.7 | [UCO13-P3] |
| UCO13-P3-E3 | Aproximar π con la serie de Leibniz (término, n términos, cota) y con el producto de Wallis (factor, iterativo, recursión de cola con cota) | series, cola | ejercicio | 2 | P | — | I-3.7 | [UCO13-P3] |
| UCO13-P3-E9 | Primalidad con `do` y con recursión | iteración | ejercicio | 1 | P* | L-99 P31 | I-3.7 | [UCO13-P3] |
| UCO13-P4-E8 | Filtrar primos con recursión de cola | cola / acumulador | ejercicio | 2 | P | — | I-3.7 | [UCO13-P4] |
| USM-T4-2 | ¿Es número triangular?, con recursión simple y de cola | cola | ejercicio | 1 | P | — | I-3.7 | [USM-T4] |
| USM-T4-5 | Coseno por serie de Maclaurin, en versión recursiva e iterativa | series | ejercicio | 2 | P | — | I-3.7 | [USM-T4] |

#### 3.8 Conjuntos finitos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA08-G2-4.1..4.5 | múltiplos de n en una lista; dobles de los pares; menores a n; diferencia e intersección de listas (pide comprensión) | filtrar, conjuntos | ejercicio | 1 | P | – | I-3.8 / 5.4 (sin comprensión en R5RS) | [UTN-G08-2] |
| FRBA08-G3-1.10 | eliminar repetidos (no solo consecutivos) | conjuntos | ejercicio | 2 | P | ≈ L-99 P08 | I-3.8 | [UTN-G08-3] [UTN-MK-R] |
| NAV-9.2 | Quitar repetidos de una lista de enteros | conjuntos | ejercicio | 1 | P | — | I-3.8 | [Navas] |
| NAV-9.3 | Dejar solo las cadenas que aparecen una única vez | conjuntos / conteo | ejercicio | 2 | P | — | I-3.8 | [Navas] |
| TEC-EX-22 | Conjuntos: ¿es conjunto?, igualdad, unión, intersección | conjuntos | ejemplo | 1 | P | SICP 2.3.3 | I-3.8 | [TEC-R] |
| UA-P03-E2b | ¿Son todos distintos? (usando la pertenencia) | conjuntos | ejercicio | 1 | P | — | I-3.8 | [UA-P03] |
| UA-P03-E2c | ¿Hay exactamente un par de elementos repetidos? (combinar los dos anteriores) | conjuntos | ejercicio | 2 | P | — | I-3.8 | [UA-P03] |
| UCO13-P4-E17 | Diferencia de listas vistas como conjuntos | conjuntos | ejercicio | 1 | P | SICP 2.3.3 | I-3.8 | [UCO13-P4] |
| UCO13-P4-E18 | Diferencia simétrica de listas | conjuntos | ejercicio | 2 | P | — | I-3.8 | [UCO13-P4] |
| UNAM-P3-E2 | Eliminar repetidos dejando una copia de cada uno | conjuntos | ejercicio | 1 | P | — | I-3.8 | [UNAM-M] |
| UNAM-P3-E3 | Tipo de expresiones de conjuntos (literal, complemento con universo 0..99, ∩, ∪, \, ×): convertir de sintaxis concreta y calcular | conjuntos + mini-intérprete | ejercicio | 3 | P | — | I-4.6 / I-4.6 | [UNAM-M] |
| UNAM-P3-E4 | Contención e igualdad de conjuntos sobre esas expresiones | conjuntos | ejercicio | 2 | P | SICP 2.3.3 | I-4.6 | [UNAM-M] |

#### 3.9 Funciones finitas

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-CDP | Libreta telefónica (persona, libreta, ¿está?, teléfono) y abstracción `lookup` parametrizada por la acción de éxito, devuelta currificada | TAD, orden superior | ejemplo | 2 | P | — | I-3.9 / I-5.2 (anticipo de CPS, IV) | [CHI-PCDP] |
| CHI-T11-1 | Frecuencia de palabras de un documento (lista de cadenas) como lista de pares ordenada | funciones finitas | ejercicio | 2 | P | ~L-99 P10 | I-3.9 | [CHI-PT11] |
| CHI-T11-2 | Fusionar dos resúmenes ordenados sumando frecuencias | merge, lista de asociación | ejercicio | 2 | P | — | I-3.9 | [CHI-PT11] |
| FRBA-G4-L4 | llamadas por franja horaria (pares etiqueta–lista): en qué franja habló más minutos / hizo más llamadas | lista de asociación | ejercicio | 2 | P | – | I-3.9 | [UTN-G4] [UTN-MK-PL] |
| FRBA08-G5-1 | ventas de PCs: precio de una máquina por tabla de precios; veces vendido un componente; vendedor del mes por importe; total según predicado → del mes, del vendedor, ¿hubo ventas? | listas de asociación + orden superior | ejercicio (integrador) | 3 | P | – | I-3.9 + 5.9 | [UTN-G08-5] |
| NAV-12.4 | Emparejar atributos con valores de un automóvil en una lista de pares | zip, lista de asociación | ejercicio | 1 | P | = TEC-T1-2.6 | I-3.9 | [Navas] |
| NAV-12.6 | Atributos y valores de una persona con validación del tipo de la edad | lista de asociación | ejercicio | 2 | P | — | I-3.9 / I-2.8 | [Navas] |
| TC-2026 | tabla de posiciones del TC: sumar puntos por corredor sobre carreras (registros con lista de posiciones) y ordenar; resolución top-down con alternativas | listas de asociación, ordenar | ejercicio | 2 | P | – | I-3.9 / 5.9 | [UTN-TC] |
| TEC-T1-2.6 | Emparejar atributos con valores (automóvil) | lista de asociación | ejercicio | 1 | P | = NAV-12.4 | I-3.9 | [TEC-TT] |
| UA06-C4-E4 | Tabla de frecuencias: lista de pares (elemento . veces) | funciones finitas | ejercicio | 2 | P | L-99 P10 (parecido) | I-3.9 | [UA-2006] |
| UCO-P5-E1 | TAD "senador" con lista de asociación (crear, acceder, consultar, modificar) | TAD, lista de asociación | ejercicio | 2 | P* (modificación funcional) | — | I-3.9 / I-4.1 | [UCO-P5] |
| USM-T4-10 | Costo de una expresión sumando costos por símbolo desde una lista de asociación (0 si falta) | función finita | ejercicio | 1 | P | — | I-3.9 | [USM-T4] |

### Parte I, capítulo 4 — Árboles y grafos (56)

#### 4.1 Registros y variantes

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-4.3 | Trenes: locomotoras en ambos extremos, coches de distintas variantes; capacidad, carbón, pasajeros sin cama, carga promedio | variantes | ejercicio | 3 | P | ~HtDP (variantes) | I-4.1 | [CHI-PE] |
| FRBA-G3-E5 | par de pares (parciales, recuperatorios) con -1 como "no rindió": notas finales, recursa, recuperó, "recuperó de gusto" sin desestructurar | registros, valor centinela | ejercicio | 2 | P | – | I-4.1 (discutir centinela contra variante) | [UTN-G3] |
| FRBA-M3 | integrador de alumnos con *criterio de estudio* (una función guardada en el registro); cambiar el criterio devuelve otro alumno | registros + funciones en datos | ejemplo | 2 | P (simula el cambio devolviendo una copia) | – | I-5.9 / 5.1 | [UTN-M3] |
| FRC-U4-e | registro Persona: tocayos, joven, mostrar | registros | ejemplo | 1 | P | – | I-4.1 | [UTN-FRC] |
| NAV-13.1..13.7 | Registros (`define-struct`), agrupado: leer una fecha en ejecución, ordenar puntos por distancia al origen, ordenar fechas, persona con documento vacío si es menor de edad (mutable), empleado derivado leyendo datos, ordenar personas alfabéticamente con acentos, puntos con distancia en un vector | registros | ejercicio (7) | 2 | P* (13.1, 13.2 y 13.5 leen de teclado; 13.4 muta) | — | I-4.1 (13.3, 13.6, 13.7); II (resto) | [Navas] |
| PRE-5.3 | BinTree con variantes hoja y nodo; ejercicios map-tree y sum-tree | variantes | ejercicio (2) | 2 | P | — | I-4.2 / I-4.2 | [PrePLAI] PLAY |
| TEC-EX-16 | Aritmética de racionales con MCD (crear, numerador, denominador, =, +, −, ×, ÷) | abstracción de datos | ejemplo | 2 | P | SICP 2.1.1 | I-4.1 o III | [TEC-R] |
| UA-P09-E4 | (Swift) Variantes con datos asociados (movimientos bancarios) y plegado que devuelve saldo y lista de conceptos | sumas de tipos | ejercicio | 2 | P | — | I-4.1 | [UA-P09] |
| UCO-P5-E4 | TAD polígono (vector o lista): vértices, insertar y borrar en posición, perímetro, área por la fórmula de Gauss, ficheros | TAD, geometría | ejercicio | 3 | P* (salvo ficheros) | — | I-4.1 (núcleo); II (E/S) | [UCO-P5] |
| UCO-T6-LIBRO | TAD libro con modificación funcional (`cambiar-titulo-1` devuelve un libro nuevo) frente a destructiva (`cambiar-titulo!`); biblioteca, búsqueda por tema | TAD, puro vs. mutación | ejemplo | 2 | P / E (contraste) | — | I-4.1 → puente a II | [UCO-temas] `Tema-6/libro.rkt` |
| UCO13-P5-E4..E5 | TAD pila LIFO (cima, apilar, desapilar, vacía) más programa con ficheros | TAD | ejercicio | 2 | P* (pila persistente) | — | I-4.1; II | [UCO13-P5] |
| UCO13-P5-E6..E7 | TAD polinomio (crear variádico, grado, coeficiente, modificar!, evaluar) y discutir una representación eficiente para polinomios dispersos; más programa de gestión | TAD | ejercicio | 3 | P* | ~SICP 2.5.3 | I-4.1 / I-4.6; II | [UCO13-P5] |
| UNAM-P3-E6 | Pila persistente: agregar, quitar, ver | TAD | ejercicio | 1 | P | — | I-4.1 | [UNAM-M] |

#### 4.2 Árboles binarios

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-4.2 | Árbol binario numérico (hoja = número) desde BNF: raíz, valor más a la derecha y más a la izquierda, contiene? | árboles | ejercicio | 2 | P | — | I-4.2 | [CHI-PE] |
| FRC-U4-f | árbol con datos solo en las hojas: lista de hojas | árboles | ejemplo | 1 | P | SICP count-leaves 2.2.2 | I-4.2 | [UTN-FRC] |
| PRE-4.3.2 | Árbol binario (hoja = valor, nodo = lista de 3): ejemplo bt-contains?; ejercicios suma, máximo, map y fold de árbol | árboles binarios | ejemplo + ejercicio (4) | 2 | P | — | I-4.2 | [PrePLAI] defun |
| TEC-EX-24 | Árboles básicos (archivo sin definiciones visibles) | árboles | ejemplo | — | — | — | fuera: se omite (ver el catálogo del capítulo 4) | [TEC-R] |
| UA-P09-E5/E6 | (Swift) Árbol binario y árbol n-ario como enumerados recursivos; sumar sus nodos | tipos algebraicos | ejercicio | 2 | P | — | I-4.2 | [UA-P09] |
| UA-T4-3 | Tema 4: árbol binario (dato izq der) tras su barrera; suma, a lista, cuadrados | árboles binarios | ejemplo | 1 | P | — | I-4.2 | [UA-T4] |
| UA06-C6-E3 | ¿Están todas las hojas de un árbol binario a la misma profundidad? | árboles binarios | ejercicio | 2 | P | — | I-4.2 | [UA-2006] |
| UNAM-P3-E5 | Árbol binario con nodo, hoja y vacío: altura, tres recorridos y plegado sobre las hojas | árboles binarios | ejercicio | 2 | P | — | I-4.2 | [UNAM-M] |

#### 4.3 Árboles binarios de búsqueda

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TEC-T1-2.7 | Eliminar un elemento de un árbol binario (de búsqueda) | ABB | ejercicio | 3 | P | — | I-4.3 | [TEC-TT] |
| UA-P08-E6 | ¿Está ordenado un árbol binario entre un mínimo y un máximo?; derivar las variantes acotadas a un lado y la general | invariante de ABB | ejercicio | 2 | P | — | I-4.3 | [UA-P08] |
| UA-P08-E7 | Seguir un camino de símbolos (izquierda, derecha, tomar) recolectando datos; insertar en un ABB devolviendo un árbol nuevo | caminos, ABB persistente | ejercicio | 2 | P | — | I-4.3 | [UA-P08] |
| UCO-T6-ABB | Árbol binario de búsqueda como lista (crear-arbol, raíz, hijos, insertar sin duplicados, pre/in/postorden, pertenece?) | ABB | ejemplo | 2 | P | — | I-4.3 | [UCO-temas] `Tema-6/arbol.rkt` |
| USM-T4-3 | Buscar en un ABB (lista valor-izq-der) sumando los nodos del camino, o nulo si no está | ABB | ejercicio | 2 | P | — | I-4.3 | [USM-T4] |

#### 4.4 Árboles n-arios

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-T11-5..7 | Sistema de archivos (archivos y carpetas anidadas): BNF, tipo, copiar y mover por nombre con errores | árboles n-arios | ejercicio | 3 | P | HtDP 2e (dir) | I-4.4 | [CHI-PT11] |
| UA-P08-E1 | Construir un árbol n-ario y uno binario usando solo la barrera de abstracción, y alcanzar un dato; leer la suma de datos con recursión mutua y con orden superior | barrera de abstracción | ejercicio | 2 | P | SICP 2.2.2 | I-4.4 | [UA-P08] |
| UA-P08-E2 | Concatenar los símbolos en preorden; contar apariciones de un dato; cada una con recursión mutua árbol/bosque y con `map` | recursión mutua | ejercicio | 2 | P | — | I-4.4 | [UA-P08] |
| UA-P08-E3 | Hojas que cumplen un predicado; ¿todas las hojas lo cumplen? | recursión mutua, orden superior | ejercicio | 2 | P | — | I-4.4 | [UA-P08] |
| UA-P08-E4 | Suma de las raíces de los hijos; ¿cada nodo supera a la suma de las raíces de sus hijos?; árbol de 0/1 con esa marca | árboles n-arios | ejercicio | 3 | P | — | I-4.4 | [UA-P08] |
| UA-P08-E5 | ¿Es una lista un camino de la raíz a una hoja?; nodos de un nivel dado | caminos, niveles | ejercicio | 2 | P | L-99 P62B (binario) | I-4.4 | [UA-P08] |
| UA-T4-2 | Tema 4: árbol n-ario como lista (dato . hijos) tras una barrera de abstracción; suma de datos, a lista, cuadrados, `map`, altura; cada uno con recursión mutua árbol/bosque y con `map` | árboles n-arios | ejemplo | 2 | P | SICP 2.2.2 | I-4.4 | [UA-T4] |
| UA06-C6-E1b/E2 | Máximo de un árbol n-ario; total de hijos de todos los nodos | árboles n-arios | ejercicio | 2 | P | — | I-4.4 | [UA-2006] |
| UA06-C6-E4 | Espejar un árbol n-ario invirtiendo el orden de los hijos en todos los niveles | árboles n-arios | ejercicio | 2 | P | — | I-4.4 | [UA-2006] |

#### 4.5 Listas anidadas como árboles

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA08-G3-1.25 | matriz como lista de filas: dimensiones, ¿cuadrada?, elemento (i,j), fila, columna, diagonal, triángulos superior e inferior, ¿identidad? | listas anidadas | ejercicio | 2–3 | P | SICP ej. 2.37 | I-4.5 | [UTN-G08-3] |
| PRE-4.3.3 | Listas anidadas: ejemplo nl-contains?; ejercicios map*, foldl* y max con foldl* | listas anidadas | ejemplo + ejercicio (3) | 3 | P | — | I-4.5 | [PrePLAI] defun |
| UA-P07-E1 | Pasar entre el dibujo por niveles y la escritura de una lista anidada; traza de `map` sobre una lista anidada | listas anidadas | ejercicio | 2 | P | — | I-4.5 | [UA-P07] |
| UA-P07-E2 | Concatenar los símbolos de una lista anidada; ¿son todos positivos?; cada una en versión recursiva y con orden superior | recursión car/cdr | ejercicio | 2 | P | — | I-4.5 | [UA-P07] |
| UA-P07-E3 | Hojas de una lista anidada que cumplen un predicado (lista plana); usarla para mayores que n y palabras que empiezan con una letra | filtrar árboles | ejercicio | 2 | P | — | I-4.5 | [UA-P07] |
| UA-P07-E4 | Sustituir un elemento por otro manteniendo la forma; la hoja más profunda y su nivel | `sustituir`, `profundidad` | ejercicio | 2 | P | — | I-4.5 | [UA-P07] |
| UA-P07-E5 | Mezclar dos listas anidadas de igual forma según el nivel; combinar hoja a hoja dos listas de igual forma, luego con la operación como argumento | recorrer dos árboles | ejercicio | 3 | P | — | I-4.5 | [UA-P07] |
| UA-T4-1 | Tema 4: listas estructuradas (hoja, plana, estructurada), dibujo por niveles; número de hojas, aplanar, pertenencia, elevar al cuadrado, `map` sobre la estructura, altura, nivel de una hoja; cada una recursiva y con orden superior | listas anidadas | ejemplo | 2 | P | L-99 P07; SICP 2.2.2 | I-4.5 | [UA-T4] |
| UA06-C6-E1a | Máximo de un "pseudoárbol" (lista anidada de números) | listas anidadas | ejercicio | 1 | P | — | I-4.5 | [UA-2006] |
| UCO13-P4-E10 | Contar las apariciones de x a cualquier profundidad | listas anidadas | ejercicio | 2 | P | — | I-4.5 | [UCO13-P4] |
| UCO13-P4-E11 | Suprimir x a cualquier profundidad | listas anidadas | ejercicio | 2 | P | — | I-4.5 | [UCO13-P4] |
| UCO13-P4-E12 | Quitar las sublistas y dejar solo los átomos del primer nivel | listas anidadas | ejercicio | 1 | P | — | I-4.5 | [UCO13-P4] |
| UCO13-P4-E13 | Sustituir un objeto por otro a cualquier profundidad | listas anidadas | ejercicio | 2 | P | subst (EOPL 1.2) | I-4.5 | [UCO13-P4] |
| UNAM-P2-E6 | Anidar un símbolo n niveles de paréntesis | construir anidadas | ejercicio | 1 | P | — | I-4.5 | [UNAM-M] |

#### 4.6 Expresiones aritméticas

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| PRE-5.4 | Tipo Expr (num, add, sub) y su evaluador | expresiones aritméticas | ejemplo | 2 | P | SICP 2.3.2 (afín) | I-4.6 | [PrePLAI] PLAY |
| UA06-C6-E5 | Evaluar un árbol de expresión aritmética con números envueltos en listas | expresiones aritméticas | ejercicio | 2 | P | SICP 2.3 | I-4.6 | [UA-2006] |
| UVA-P1-2 | Sintaxis abstracta de un mini-lenguaje con if/for, variantes y función que extrae símbolos por caso | sintaxis abstracta | examen | 3 | P | EOPL 2.x | I-4.6 / III | [UVA-P1] |

#### 4.7 Grafos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TEC-EX-25 | Grafo como lista de (nodo, vecinos con pesos): ¿vecinos?, ¿es nodo?, vecinos, extender caminos evitando ciclos, peso entre nodos | grafos | ejemplo | 2 | P | — | I-4.7 | [TEC-R] |
| TEC-EX-26 | DFS (un camino), DFS de todos los caminos, BFS de todos los caminos (la única diferencia es el orden de concatenación de la agenda) | grafos | ejemplo | 3 | P | ~L-99 P81 | I-4.7 | [TEC-R] |
| TEC-T1-2.8 | Todas las rutas en anchura primero en un grafo | grafos | ejercicio | 3 | P | — | I-4.7 | [TEC-TT] |
| USM-T4-8 | Contar las componentes conexas de un grafo en lista de adyacencia | grafos | ejercicio | 3 | P | L-99 P88 | I-4.7 | [USM-T4] |

### Parte I, capítulo 5 — Funciones de orden superior (98)

#### 5.1 Funciones como valores

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.3 | Discutir si es correcta una definición que elige el operador + o − con un `if` | operadores como valores | ejercicio | 1 | P | SICP Ex 1.4 | I-5.1 / I-2.6 | [CHI-PE] |
| CHI-EJ-2.14 | Abstraer 2.12 y 2.13 en un map propio | map | ejercicio | 2 | P | — | I-5.1 | [CHI-PE] |
| FRBA-G3-E2 | aplicar un par de funciones a un valor | funciones como valores | ejercicio | 1 | P | – | I-5.1 | [UTN-G3] |
| FRBA-G4-OS1..4 | ¿algún elemento de una terna cumple p?; mejor de dos funciones en x; aplicar f a ambos de un par; par de dos funciones aplicadas a x | orden superior básico | ejercicio | 1 | P | – | I-5.1 | [UTN-G4] |
| FRBA-G4-OSL10/11 | aplicar una lista de funciones a un valor (pregunta: ¿por qué falla si mezclo tipos?); sumar esos resultados | funciones en listas | ejercicio | 1 | P | – | I-5.5 (recuadro Haskell: tipos homogéneos) / 5.6 | [UTN-G4] [UTN-MK-PL] |
| FRBA-G4-OSL2..6 | promedios por sublista; idem ignorando aplazos; mejor nota por alumno; aprobó (todas ≥ umbral vía mínimo); filtrar aprobados | map/filter | ejercicio | 1–2 | P | – | I-5.4 / 5.4 | [UTN-G4] [UTN-MK-PL] |
| FRC-U4-a | "dos veces" una función aplicado a incremento | orden superior | ejemplo | 1 | P | SICP ej. 1.41 | I-5.1 | [UTN-FRC] |
| MK-AP-1..13 | funciones como valores en la consola; aplicar con menos argumentos; saludo con "titulador" (prefijo, sufijo, sin título) para parametrizar con una función; "menor según"; tipos de orden superior; misteriosas; vacío = (=0)∘longitud; suma de dobles según f | aplicación parcial, orden superior | lección | 1–2 | P | – | I-5.1–5.3 | [UTN-MK-AP] |
| PRE-3.2a | Primer múltiplo de 13 con findf y una lambda | lambda | ejercicio | 1 | P | — | I-5.4 | [PrePLAI] cap. 3 |
| UA-P04-E5 | Predecir resultados y errores de expresiones con `lambda`; reescribir definiciones de funciones como `define` + `lambda` | `lambda`, azúcar sintáctico | ejercicio | 2 | P | — | I-5.1 | [UA-P04] |
| UA-P05-E3 | Predecir expresiones con `map`, `filter`, `foldl`/`foldr`; completar huecos con una sola expresión | orden superior | ejercicio | 2 | P | — | I-5.6 | [UA-P05] |
| UA-T2-5.1/5.3 | Tema 2: `lambda`, identificadores ligados a funciones, `procedure?`, funciones como argumentos, `apply` y su uso en recursión | funciones como valores | ejemplo | 2 | P | SICP 1.3 | I-5.1 | [UA-T2] |
| UA06-C2-E1 | Predecir aplicaciones de `lambda` inmediatas, composición y funciones que reciben funciones | `lambda`, composición | ejercicio | 2 | P | — | I-5.1 | [UA-2006] |
| UA06-C2-E2 | Inventar tres procedimientos tales que ciertas autoaplicaciones extrañas devuelvan un símbolo dado | funciones como valores | ejercicio | 3 | P | — | I-5.1 | [UA-2006] |
| UCO-P3-E7 | Fracción continua finita con funciones N y D como argumentos, en versión iterativa y recursiva; aproximar 1/φ | orden superior | ejercicio | 2 | P | SICP Ex 1.37 | I-5.1 | [UCO-P3] |
| UCO-P3-E8 | Límite de cualquier sucesión convergente dada su función término | orden superior | ejercicio | 2 | P | ~SICP 1.3.3 | I-5.1 | [UCO-P3] |
| UCO-P3-E9 | Integral definida por el método de los trapecios con f como parámetro | orden superior | ejercicio | 2 | P | SICP 1.3.1 / Ex 1.29 | I-5.2 | [UCO-P3] |
| UCO13-P4-E16 | Lista de pares (n, f(n)) con f como argumento | map | ejercicio | 1 | P | — | I-5.1 | [UCO13-P4] |
| UNAM-P3-E1 | Construir una lista de n elementos aplicando f a cada índice (sin build-list) | generar | ejercicio | 1 | P | — | I-5.8 | [UNAM-M] |

#### 5.2 Abstracción funcional

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.11 | Abstraer el proceso de sumar 1..k y redefinir los dos anteriores | abstracción | ejercicio | 2 | P | SICP 1.3.1 | I-5.2 | [CHI-PE] |
| CHI-EJ-1.12 | Generalizar la abstracción a un intervalo arbitrario y redefinir | abstracción | ejercicio | 2 | P | SICP 1.3.1 | I-5.2 | [CHI-PE] |
| CHI-EJ-1.13 | Generalizar con paso no unitario (por ejemplo, sumar pares) | abstracción | ejercicio | 2 | P | SICP 1.3.1 | I-5.2 | [CHI-PE] |
| CHI-RAM-3 | sum-int, sum-sq y sum-pi → patrón común → `sum` con term/next; equivalente en Java con interfaz Function | abstracción | ejemplo | 2 | P | SICP 1.3.1 | I-5.2 (recuadro de comparación) | [CHI-PR] |
| CHI-T10-4/5 | Abstraer "qué hacer al encontrar" en `process` y redefinir filter y lookup con ella | abstracción | ejercicio | 3 | P | — | I-5.2 | [CHI-PT10] |
| CHI-T10-6 | member definido con `process` | abstracción | ejercicio | 1 | P | — | I-5.2 | [CHI-PT10] |
| FRBA-G4-OSL12/13 | subir habilidad con tope; acotar f(n) a [0,12] solo con min/max; aplicar a un equipo; llevar al mínimo 4 | abstracción, composición | ejercicio | 2 | P | – | I-5.2 | [UTN-G4] |
| FRBA-G4-OSL8/9 | definir "existe" genérico; "hay algún negativo" completando con una sección | abstracción | ejercicio | 1 | P | – | I-5.4 / 5.3 | [UTN-G4] |
| FRBA-M5 | clientes deudores / palíndromos / factura grande para motivar filter; luego map, all/any, fold (asociatividad, lista vacía, map vía foldr, fold de funciones), flip | orden superior | ejemplo | 1–2 | P | SICP 2.2.3 | I-5.4 / 5.4 / 5.6 | [UTN-M5] |
| FRBA08-G4-1.2 | transformar condicionalmente (aplicar f o g según p) y mapearlo; aplicarlo a llevar impares a pares (con id), mejor/peor nota según aprobó, textos de aprobación | orden superior + id | ejercicio | 2 | P | – | I-5.7 / 5.7 | [UTN-G08-4] |
| MK-PL | sumar según f; 4 variantes casi iguales de "llamadas" → abstraer; contar los que cumplen; rechazar; contiene; rotar 1; **pam** (lista de funciones sobre un valor); fixture con zipWith filtrando partidos de un equipo contra sí mismo; iniciales de palabras de más de 1 letra; cuántas pizzas de muzza (techo de porciones / 8) | orden superior | ejercicio | 1–2 | P | rotar ≈ L-99 P19 | I-5.2 / 5.4 | [UTN-MK-PL] |
| UA-P05-E1c | Generalizar el emparejamiento de dos listas pasando el predicado de comparación como argumento | abstracción funcional | ejercicio | 2 | P | — | I-5.2 | [UA-P05] |
| UA-T2-5.4 | Tema 2: de sumar x, x² y x³ a una suma generalizada con la función como argumento | generalización | ejemplo | 1 | P | SICP 1.3.1 | I-5.2 | [UA-T2] |
| UA06-C5-E1 | Extraer el patrón común de una suma de números y una concatenación de palabras | abstracción funcional | ejercicio | 1 | P | SICP 1.3.1 | I-5.2 | [UA-2006] |
| UCO-P3-E10 | Suma de una serie con término, siguiente y cota como parámetros, en versión iterativa y recursiva; aproximar e | abstracción de suma | ejercicio | 2 | P | SICP 1.3.1 (`sum`) | I-5.2 | [UCO-P3] |
| UCO-T4-EJ2 | `sumar-serie(término, siguiente, inicial, final)`, duplicar g, componer, cociente incremental (derivada) | orden superior | ejemplo | 2 | P | SICP 1.3.1, 1.3.4, Ex 1.41–1.42 | I-5.2 / I-5.5 | [UCO-temas] `Tema-4/paso-funcion-parametro.rkt; devolver-funcion-como-resultado.rkt` |
| UCO13-P3-E5 | Regla de Simpson: función término e integral iterativa | orden superior | ejercicio | 2 | P | SICP Ex 1.29 | I-5.2 | [UCO13-P3] |
| UCO13-P3-E6 | Suma de una serie con término general como parámetro y cota | orden superior | ejercicio | 2 | P | SICP 1.3.1 | I-5.2 | [UCO13-P3] |

#### 5.3 Secciones y currificación

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-1.17 | Abstraer la conversión de unidades y redefinir 1.14–1.16 (fábrica de conversores) | función como resultado | ejercicio | 2 | P | — | I-5.3 | [CHI-PE] |
| CHI-T10-2 | Versión currificada de filter | currificación | ejercicio | 2 | P | — | I-5.4 | [CHI-PT10] |
| FRBA-G2-E1..5 | sucesor, mitad, inversa, triple, positivo, todos como aplicación parcial de un operador | secciones | ejercicio | 1 | P | – | I-5.3 | [UTN-G2] |
| FRC-U4-c | suma currificada contra suma sobre tupla | currificación | ejemplo | 1 | P | – | I-5.3 | [UTN-FRC] |
| PRE-3.3a | Generador de sumadores `addn` y predicado "mayor que n" (ejemplos) | funciones como resultado | ejemplo | 1 | P | — | I-5.3 | [PrePLAI] cap. 3 |
| PRE-3.3c | curry de funciones binarias (aplicado a cons) | currificación | ejercicio | 2 | P | — | I-5.3 | [PrePLAI] cap. 3 |
| UA-P05-E2 | Ordenamiento por inserción con la relación de orden como argumento; probar con longitud, orden alfabético y suma de pares; ordenar cartas | orden con función de comparación | ejercicio | 2 | P | L-99 P28 (idea) | I-5.3 | [UA-P05] |
| UA-P10-E6 | (Swift) Función que recibe un operador como carácter y devuelve la función de dos argumentos correspondiente | funciones que devuelven funciones | ejercicio | 1 | P | — | I-5.1 | [UA-P10] |
| UA-T2-5.5 | Tema 2: funciones que devuelven funciones: un sumador fijo, la composición, una versión "segura" que solo llama si se cumple una condición | clausuras | ejemplo | 2 | P | SICP 1.3.4 | I-5.3 | [UA-T2] |
| UA06-C2-E3 | Fábrica de reemplazadores: dados dos elementos, devolver la función que sustituye uno por otro (en palabras en el original; en listas en Parte I) | funciones que devuelven funciones | ejercicio | 2 | P | — | I-5.3 | [UA-2006] |
| UA06-C2-E4 | Dado un predicado, devolver la función que cuenta cuántos elementos de una lista lo cumplen | currificación | ejercicio | 1 | P | — | I-5.3 | [UA-2006] |
| UA06-C2-E6 | Fábricas de buscadores y de escondedores de un elemento en una lista, que se anulan entre sí | clausuras | ejercicio | 2 | P | — | I-5.3 | [UA-2006] |
| USM-T4-1 | Bisección currificada: recibe f y devuelve una función de (intervalo, iteraciones), o nulo si el intervalo no sirve | lambda, currificación | ejercicio | 2 | P | SICP 1.3.3 | I-5.3 | [USM-T4] |
| USM-T4-7 | Operación bit a bit sobre listas de 0 y 1 con un operador dado (currificada) | orden superior | ejercicio | 1 | P | — | I-5.3 / map2 | [USM-T4] |

#### 5.4 Filtrar

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-3.1 | Primer elemento que cumple un predicado, sin recorrer de más | buscar | ejercicio | 1 | P | — | I-5.4 | [CHI-PE] |
| CHI-EJ-3.2/3.3 | filter y su opuesto (reject) | filtrar | ejercicio | 1 | P | — | I-5.4 | [CHI-PE] |
| CHI-EJ-3.4 | ¿Todos cumplen el predicado? | cuantificar | ejercicio | 1 | P | — | I-5.4 | [CHI-PE] |
| CHI-T10-1 | Definir filter con contrato y tests | filtrar | ejercicio | 1 | P | — | I-5.4 | [CHI-PT10] |
| CHI-T10-3 | Definir lookup (primer elemento que cumple) reutilizando filter, y discutir su desventaja | reutilización / eficiencia | ejercicio | 2 | P | — | I-5.4 | [CHI-PT10] |
| FRBA-G4-OSL1 | ¿n es múltiplo de alguno de la lista? | any | ejercicio | 1 | P | – | I-5.4 | [UTN-G4] [UTN-MK-PL] [UTN-MK-F] |
| NAV-9.5 | ¿Todas las sublistas están vacías? | cuantificar | ejercicio | 1 | P | — | I-5.4 | [Navas] |
| UA-P05-E1b | Llevar al frente el primer elemento que cumple un predicado | predicados como argumento | ejercicio | 2 | P | — | I-5.4 | [UA-P05] |
| UNAM-P2-E2 | Filtrar una lista heterogénea por predicado de tipo | filtrar | ejercicio | 1 | P | — | I-5.4 | [UNAM-M] |

#### 5.5 Componer y construir

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-G2-E6/E7 | rehacer múltiplo y bisiesto con aplicación parcial y composición | estilo point-free | ejercicio | 2 | P | – | I-5.5 | [UTN-G2] |
| FRBA-G2-E8..E10 | inversa de la raíz; sumar m a n²; ¿n^m es par?; todo por composición | composición | ejercicio | 1–2 | P | SICP ej. 1.42 | I-5.5 | [UTN-G2] |
| FRBA-G3-E6/E7 | mayor de edad sobre (nombre, edad); transformar un par según paridad de cada componente | composición | ejercicio | 1 | P | – | I-5.5 / 1.6 | [UTN-G3] |
| FRBA-M2 | cuádruple = doble∘doble; nombre de longitud par; mayor de edad; costo de estacionamiento; nota sobre conversión η | composición | ejemplo | 1 | P | – | I-5.5 / 2.7 | [UTN-M2] |
| FRBA08-G4-1.5 | de una lista de funciones g, quedarse con las que cumplen f(g(n)) = m | composición, filtrar | ejercicio | 2 | P | – | I-5.5 | [UTN-G08-4] |
| FRBA08-G4-1.6 | map∘filter genérico sobre productos (4 campos): accesibles, de marca conocida, livianos | map/filter | ejercicio | 2 | P | – | I-5.5 / 4.1 | [UTN-G08-4] |
| MK-PAP | doble del largo; triple más n; definir **flip** y **compose** a mano; cuánto paga cada uno (pizzas enteras, techo); "algunoCumple" sobre 3 valores | composición | ejercicio | 1–2 | P | SICP ej. 1.42 | I-5.5 / 5.2 | [UTN-MK-PAP] |
| PRE-3.3b | negate de un predicado; reject con negate y filter | combinadores | ejercicio | 1 | P | — | I-5.5 | [PrePLAI] cap. 3 |
| UA-P05-E6 | Truco de cartas generalizado: `coloca` con argumentos opcionales, aplicar una lista variable de selectores ordinales, juntar montones | aridad variable, listas de funciones | ejercicio | 3 | P | — | I-5.5 | [UA-P05] |
| UA-T2-5.6 | Tema 2: listas de funciones y aplicar todas a un argumento | funciones en estructuras de datos | ejemplo | 1 | P | MacLennan 6.9 | I-5.5 | [UA-T2] |
| UA06-C2-E5 | Aplicar una función solo si el argumento pasa un test de tipo; luego una fábrica de versiones "seguras" | envolver funciones | ejercicio | 2 | P | — | I-5.3 | [UA-2006] |
| UA06-C4-E6 | Aplicar en cadena una lista de funciones a cada elemento de una lista | composición de una lista de funciones | ejercicio | 2 | P | — | I-5.5 | [UA-2006] |
| UCO-P3-E11 | Devolver la versión "suavizada" de f (promedio en x−dx, x, x+dx) | función como resultado | ejercicio | 2 | P | SICP Ex 1.44 | I-5.5 | [UCO-P3] |
| UCO13-P3-E11 | Devolver la función "segunda diferencia" de f | función como resultado | ejercicio | 2 | P | — | I-5.5 | [UCO13-P3] |
| UCO13-P3-E12 | Devolver la función \|f(x) − g(x)\| a partir de f y g | combinadores | ejercicio | 1 | P | — | I-5.5 | [UCO13-P3] |

#### 5.6 Reducir y acumular

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-2.11 | Abstraer 2.8–2.10 en un fold propio y redefinirlas (la resta obliga a pensar en la dirección del pliegue) | plegar | ejercicio | 2 | P | — | I-5.6 | [CHI-PE] |
| FRBA-G4-OSL19..21 | suma, producto y dispersión (máx − mín) con fold | plegar | ejercicio | 1–2 | P | SICP 2.2.3 | I-5.6 | [UTN-G4] |
| MK-F-1..11 | con fold: sumar según f, múltiplo de alguno, aprobó, mejores notas, pam, filtrar, zipWith; cabeza y máximo según con foldl1; positivos y negativos con concatMap | plegar | ejercicio | 2 | P | SICP ej. 2.33 | I-5.6 | [UTN-MK-F] |
| PRE-3.1b | reject definido con foldl | plegar | ejercicio | 2 | P | — | I-5.6 | [PrePLAI] cap. 3 |
| UA-P05-E4 | Reescribir con orden superior tres funciones de la práctica anterior (contar pares iguales, expandir pares, emparejar símbolos) | plegar, `map` | ejercicio | 2 | P | — | I-5.6 | [UA-P05] |
| UA-P05-E5 | Sumar n al primer componente de cada par; completar un `busca-mayor` con plegado; `todos-menores?` en dos versiones con un cuantificador universal | `map`, plegar, cuantificadores | ejercicio | 2 | P | — | I-5.6 | [UA-P05] |
| UA-P06-E3a | Escribir el plegado por la izquierda con recursión de cola | plegar | ejercicio | 2 | P | SICP ej. 2.38 | I-5.6 | [UA-P06] |
| UA-P10-E2/E5 | (Swift) Predecir y explicar `map`/`filter`/`reduce`; consultas con orden superior sobre una lista de alumnos (cuántos aprueban, promedios en tupla); una clausura que captura variable | orden superior | ejercicio | 2 | P (salvo la clausura con `var`) | — | I-5.6 | [UA-P10] |
| UA-T2-5.7 | Tema 2: `map`, `filter`, existe, para todo, `foldr`, `foldl` (orden de Racket), `and`/`or` con orden superior, y ejemplos combinados con `lambda` (contar mayores que, palabras que contienen una letra, números hasta n) | orden superior | ejemplo | 2 | P (ojo: `filter`, `foldl`, `foldr` no son R5RS) | MacLennan 6 | I-5.6 | [UA-T2] |

#### 5.8 Funcionales recursivos

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-G4-OSL18 | lluvias diarias: rachas de días seguidos con lluvia y la racha más larga | agrupar consecutivos | ejercicio | 3 | P | L-99 P09 (aprox.) | I-5.8 | [UTN-G4] |
| FRBA08-G4-1.4 | ¿qué lista "gana" más comparaciones elemento a elemento según f? | funcional recursivo | ejercicio | 3 | P | – | I-5.8 | [UTN-G08-4] |
| FRBA08-G4-1.7 | un único "ordenar" de empleados por criterio (año, edad, cantidad de virtudes descendente) | ordenar con clave | ejercicio | 3 | P | – | I-5.8 | [UTN-G08-4] |
| MK-R-extra | definir zipWith, filter, "máximo según" y concat recursivos; intercalar un separador | funcionales recursivos | ejercicio | 2 | P | aplanar ≈ L-99 P07 (un nivel) | I-5.8 / 3.3 | [UTN-MK-R] |
| UA-P05-E1a | Aplicar n veces una composición de dos funciones a un valor | funcionales recursivos | ejercicio | 1 | P | SICP ej. 1.43 | I-5.8 | [UA-P05] |
| UA06-C2-E7 | Composición n-ésima de una función | funcionales recursivos | ejercicio | 2 | P | SICP ej. 1.43 | I-5.8 | [UA-2006] |

#### 5.9 Búsqueda

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-T11-3/4 | Resumir con map y reducir con fold (Map/Reduce) | map + fold | ejercicio | 2 | P | — | I-5.6 / I-6.9 | [CHI-PT11] |
| FRBA-P (resto) | 26 parciales más 2011–2025 (Carreras 2021, Gran DT 2025, Haskellpark 2024, Gravity Falls 2018, Samurai Jack 2016, …): mismo formato. Además parciales 2006–2012 y finales 2006–2013 en PDF | modelado | examen | 3 | P (simula el cambio devolviendo una copia) | – | I-8 / 6.9 | [UTN-P] [NV contenido] |
| FRBA-P2019 Thanos | personajes y gemas como transformaciones; "chasquido" que elimina la mitad; aptitud y energía solo con orden superior; aplicar todas las gemas (¿dónde está el "efecto de lado"?); la gema más poderosa con recursión; guantelete con gemas infinitas: ¿qué consultas terminan? | modelado, fold de transformaciones, evaluación diferida | examen | 3 | P (simula el cambio devolviendo una copia) | – | I-8 (+ pregunta para 6.3) | [UTN-P] |
| FRBA-P2020 Minigolfito | jugadores y tiros como registros; palos como funciones habilidad → tiro (familia paramétrica de hierros); obstáculos que se superan o no y alteran el tiro; palos útiles; obstáculos consecutivos superados (bonus con take-while); el palo más útil; padres que pierden la apuesta | modelado, orden superior | examen | 3 | P (simula el cambio devolviendo una copia) | – | I-8 | [UTN-P] |
| FRBA-P2025 Perruna | perros con criterio de juego (predicado en el registro); corregir un modelo defectuoso; recibir juguete con funciones de actualización; juego mutuo; volverse más exigente (conjunción de predicados); rutina = fold de tareas; ¿rutina exigente?; elegir el mejor juguete; los 5 primeros compatibles y qué pasa si la lista es infinita | modelado, combinadores de predicados | examen | 3 | P (simula el cambio devolviendo una copia) | – | I-8 / 6.3 | [UTN-P] |
| FRBA08-G5-2 | viajes en avión: horas voladas (con y sin recursión); tramos terrestres entre vuelos consecutivos; ¿pasó por la ciudad?; quiénes cumplen una o varias condiciones | recorrido de pares, filtrar | ejercicio | 3 | P | – | I-8 (o 4.7 si se modela como grafo) | [UTN-G08-5] |
| FRBA08-G5-3 | artículos de texto: filtros por criterios y lista de criterios; quitar un carácter; truncar; detectar plagio (≥ N palabras comunes) | cadenas, orden superior | ejercicio | 3 | P | – | I-8 | [UTN-G08-5] |
| MK-CH-1..11 | carrera de chocobos (registros jinete/chocobo/tramos): mayor/menor según; tiempo de un tramo; tiempo total; podio (ordenar, tomar 3); mejor del tramo; el que ganó más tramos; quiénes pueden en tiempo t; estadísticas en tuplas; ¿carrera pareja? (consecutivos dentro del 10 %); chocobo "plateado" con los mejores atributos; mejor según comparador (point-free) | integrador | ejercicio | 2–3 | P | – | I-8 | [UTN-MK-CH] |

### Parte I, capítulo 6 — Evaluación diferida y cálculo lambda (10)

#### 6.1 Orden de evaluación

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| UA-P02-E4b | Traza en ambos órdenes de una llamada cuyo segundo argumento divide por cero y no se usa: en orden normal termina, en aplicativo falla | orden de evaluación | ejercicio | 2 | P | SICP ej. 1.5 | I-6.1 | [UA-P02] |
| UA06-C1-E5 | Definir un `if` como procedimiento y ver por qué falla cuando una rama no termina o da error | formas especiales frente a procedimientos | ejercicio | 2 | P | SICP ej. 1.6 | I-6.1 | [UA-2006] |
| UA06-C1-E6 | Contar las multiplicaciones en orden normal y en orden aplicativo para dos funciones dadas | orden de evaluación | ejercicio | 2 | P | SICP 1.1.5 | I-6.1 | [UA-2006] |
| UNAM-P5-L | Ejemplo de `#lang lazy` (factorial gigante nunca forzado) y "cerraduras de expresiones" | evaluación diferida | ejemplo | 2 | P | SICP 3.5 | I-6.2 / I-6.2 | [UNAM-M] |

#### 6.2 Evaluación diferida

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| FRBA-M4c | lista infinita constante consumida con head, take y sum; la suma diverge; la metáfora del ferretero | evaluación diferida | ejemplo | 1 | P | – | I-6.2 / 6.3 | [UTN-M4] |

#### 6.3 Flujos y listas infinitas

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| MK-ED-1..9 | 1..N con iterate; diálogo infinito alternante ("el cuento de la buena pipa"); palabras numeradas (con iterate y con zipWith+repeat); ciclar; múltiplo de 3 con cycle; primer elemento de la órbita de f que cumple p; potencias de 2; mcm con lista infinita de múltiplos | flujos, listas infinitas | ejercicio | 2 | P | SICP 3.5 | I-6.3 | [UTN-MK-ED] |
| UNAM-P5-H | En Haskell: map sobre árbol, filtrar divisibles, cuadrados perfectos en un rango, lista infinita de Lucas | perezosa | ejercicio (4) | 2 | P | — | I-6.3 (recuadro Haskell) | [UNAM-M] |

#### 6.4 Cálculo lambda: sintaxis

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-C1-2 | Variables libres de un mini-lenguaje (+, if, let), luego con `let` múltiple usando map | variables libres | examen | 3 | P | EOPL 1.x | I-6.4 | [CHI-PC] |
| FRC-U4-b | (λx. x+5) 3 y la sustitución | cálculo lambda | ejemplo | 1 | P | – | I-6.5 / 6.5 | [UTN-FRC] |

#### 6.8 Prueba por inducción

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| PRE-4.2 | Naturales en BNF → plantilla de recursión; factorial y even? por inducción | inducción | ejemplo | 2 | P | — | I-6.8 (o I-1.8) | [PrePLAI] defun |

### Parte I — recuadros «La misma idea en Haskell / ML» (3)

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| PRE-4.2.4 | even? con match y patrón app (solo Racket) | pattern matching | ejercicio | 2 | P | — | recuadro de Haskell/ML | [PrePLAI] defun |
| UA-P09-E2/E3 | (Swift) Recursión sobre arreglos: prefijos, mayor par e impar en una tupla, comprobar pares con una función | recursión, tuplas | ejercicio | 1 | P | — | I-recuadro | [UA-P09] |
| UA-P10-E1 | (Swift) Máximo de dos opcionales (el `Maybe` de Haskell) | opcionales | ejercicio | 1 | P | — | I-recuadro | [UA-P10] |

### Parte II — *Simply Scheme*, primeros efectos (24)

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-EJ-3.6 | once: función invocable una sola vez; después devuelve el primer resultado | estado | ejercicio | 2 | E | — | II / III | [CHI-PE] |
| NAV-12.5 | Variádica sobre vectores: ordenar, insertar o sustituir según la cantidad de argumentos, con error | vectores | ejercicio | 3 | E (o puro con listas) | — | II | [Navas] |
| NAV-15.1..15.9 | Ficheros, agrupado: borrar letras, sustituir caracteres, contar líneas, "encriptar" en dos ficheros y descifrar, desplazamiento de caracteres, contar palabras, guardar registros | E/S | ejercicio (9) | 2 | E | — | II | [Navas] |
| PRE-1.2 | Imprimir la raíz de −1/4 | E/S, complejos | ejercicio | 1 | E | — | II | [PrePLAI] cap. 1 |
| PRE-1.5b | Elegir al azar uno de dos argumentos | aleatoriedad | ejercicio | 1 | E (`random`) | — | II | [PrePLAI] cap. 1 |
| PRE-2.2 | Elemento al azar de una lista | listas, azar | ejercicio | 1 | E | — | II | [PrePLAI] cap. 2 |
| PRE-2.3 | Cambiar un elemento al azar de un vector | mutación | ejercicio | 1 | E | — | II | [PrePLAI] cap. 2 |
| UA-P06-E5 | Curva y copo de nieve de Koch con la biblioteca de imágenes `2htdp/image` | recursión gráfica | ejercicio | 2 | P (imágenes como valores) pero no es R5RS | HtDP | II | [UA-P06] |
| UA-P06-E6 | Alfombra de Sierpinski con imágenes | recursión gráfica | ejercicio | 2 | P, pero no es R5RS | — | II | [UA-P06] |
| UA-P10-E4 | (Swift) Imprimir cinco listados ordenados por distintos criterios | ordenar con comparador | ejercicio | 2 | E (imprime); puro: devolver los listados | — | II | [UA-P10] |
| UA-T3-4 | Tema 3: figuras recursivas con imágenes: triángulo de Sierpinski y curva de Hilbert | recursión gráfica | ejemplo | 2 | P pero no es R5RS | — | II | [UA-T3] |
| UA06-C1-E1 | Predecir valores con la biblioteca de palabras de *Simply Scheme* (`first`, `butfirst`, `last` sobre palabras y números) | palabras y oraciones | ejercicio | 1 | P | Simply Scheme cap. 5 | II | [UA-2006] |
| UA06-C1-E3 | Convertir segundos a otra unidad pedida como símbolo y devolver una palabra con número y unidad | palabras, conversión | ejercicio | 1 | P | Simply Scheme | II | [UA-2006] |
| UA06-C1-E4 | Quitar las letras repetidas de una palabra dejando la última aparición | palabras, recursión | ejercicio | 2 | P | Simply Scheme ej. 14 | II | [UA-2006] |
| UA06-C1-E7/E8 | ¿Están ordenados los dígitos de una palabra?; palabra con el cuadrado de cada dígito | palabras | ejercicio | 1 | P | Simply Scheme | II | [UA-2006] |
| UA06-C5-E2/E6 | Simulador del juego de veintiuno: estrategias como funciones (plantarse en n, combinar dos estrategias, estrategia propia, comparar estrategias jugando n veces) | orden superior aplicado | ejercicio | 2 | E (azar del mazo, partidas); puro con semilla explícita | Simply Scheme proyecto Twenty-One | II | [UA-2006] |
| UA06-C5-E4 | Envolver una estrategia para que muestre lo que ve y lo que decide | decoradores | ejercicio | 2 | E (imprime) | Simply Scheme | II | [UA-2006] |
| UA06-C5-E7 | Barrera de abstracción de carta y mano para el veintiuno, y una estrategia que use los palos | abstracción de datos | ejercicio | 3 | P | Simply Scheme | II | [UA-2006] |
| UCO-P1-E5 | Ver qué pasa al aplicar `set!` a una variable no definida | asignación | ejercicio | 1 | E | — | II | [UCO-P1] |
| UCO-P5-E2 | TAD "senado": vacío, existe, insertar!, borrar!, cargar/grabar fichero, consultas por pantalla | TAD con estado | ejercicio | 2 | E (núcleo hacible puro) | — | II | [UCO-P5] |
| UCO-P5-E3 | Programa de menú para gestionar el senado | E/S | ejercicio | 2 | E | — | II | [UCO-P5] |
| UCO-P5-E5 | Programa de menú para gestionar un polígono | E/S | ejercicio | 2 | E | — | II | [UCO-P5] |
| UCO-T7-EJ | E/S: puertos, with-output-to-file, donantes con fichero, Hanoi impreso | E/S | ejemplo (7) | 2 | E | — | II | [UCO-temas] `Tema-7/` |
| UCO13-P5-E1..E3 | TAD "erasmus", lista de erasmus y programa de gestión (agrupado) | TAD con E/S | ejercicio | 2 | E | — | II | [UCO13-P5] |

### Parte III — SICP (17)

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CHI-C1-3 | Compilar expresiones aritméticas a instrucciones de pila (push/add/sub); ¿se puede con `let` sin registros? | compilación | examen | 3 | P | — | III (cierre) | [CHI-PC] |
| CHI-EJ-3.5 | memoize: envolver f con un caché | estado | ejercicio | 3 | E | — | III | [CHI-PE] |
| PRE-3.3d | memoize con tabla hash | estado | ejercicio | 3 | E | — | III | [PrePLAI] cap. 3 |
| UA-P06-E4 | Triángulo de Pascal con memoización en un diccionario mutable | memoización | ejercicio | 2 | E (tabla mutable); en Parte I se puede hacer pura pasando la tabla como lista de asociación que entra y sale | SICP ej. 3.27 | III | [UA-P06] |
| UA-T3-3 | Tema 3: Fibonacci con memoización en un diccionario mutable | memoización | ejemplo | 2 | E | SICP ej. 3.27 | III | [UA-T3] |
| UA-T5-2/3 | Tema 5 (imperativa, en Scheme): `set!`, datos mutables, igualdad de referencia y de valor, mutadores de listas, lista ordenada y diccionario mutables | mutación | ejemplo | 2 | E | SICP 3.3 | III | [UA-T5] |
| UA-T5-4/5 | Tema 5: ámbitos, `let`, clausuras y estado local; clausuras con mutación como estado local; paso de mensajes | clausuras, estado | ejemplo | 2 | E | SICP 3.1, 2.4.3 | III | [UA-T5] |
| UA06-C10-E1/E2 | `append` frente a `append!`; adivinar argumentos de `set-cdr!` para llegar a un estado dado, con cajas y punteros | datos mutables | ejercicio | 2 | E | SICP ej. 3.12 | III | [UA-2006] |
| UA06-C10-E3/E6 | Lista con cabecera: filtrar e invertir mutando; sustituir en un árbol binario mutando; espejar un árbol n-ario mutando | datos mutables | ejercicio | 3 | E | — | III | [UA-2006] |
| UA06-C7-E1/E5 | Macros con `syntax-rules`: corregir un `and` mal escrito, `let*` como `let` anidados, una lista por comprensión con rango y filtro, un `switch`, un `if` sin rama falsa | macros higiénicas | ejercicio | 2 | P | — | III | [UA-2006] |
| UA06-C8-E1/E6 | Biblioteca geométrica: círculos y rectángulos con datos etiquetados, programación dirigida por datos o paso de mensajes; intervalos; intersección; caja envolvente variádica; dibujo | datos etiquetados, genéricos | ejercicio | 3 | P* (el dibujo es E) | SICP 2.4 | III | [UA-2006] |
| UA06-C9-E1 | Generador de Fibonacci con estado: cada llamada devuelve el siguiente | estado local | ejercicio | 1 | E (`set!`) | SICP 3.1 | III | [UA-2006] |
| UA06-C9-E2 | Un procedimiento con estado cuyo resultado revela el orden de evaluación de los argumentos | asignación y orden de evaluación | ejercicio | 2 | E | SICP ej. 3.8 | III | [UA-2006] |
| UA06-C9-E3/E5/E6 | Dibujar diagramas de entornos de `let` con `set!` y de una función que recibe un thunk que muta; construir una expresión sin mutación que genere un entorno dado | modelo de entornos | ejercicio | 3 | E | SICP 3.2 | III | [UA-2006] |
| UA06-C9-E4 | Parquímetro simulado como objeto con estado (recaudación, tiempo restante) | paso de mensajes con estado | ejercicio | 3 | E | — | III | [UA-2006] |
| UNAM-P4/P6/P7 | Intérpretes AE, WAE, CFWAE (closures), estado con cajas y store-passing, `rec` con cajas (RCFWAE) (agrupado) | intérpretes | ejercicio | 3 | E (P6) | PLAI | III (P7: posible I-6.7) | [UNAM-M] |
| UVA-P1-3 | Evaluar un `let` anidado con procedimientos y dibujar los ambientes (closures) | modelo de ambientes | examen | 3 | P | SICP 3.2 | III | [UVA-P1] |

### Parte IV — Scheme avanzado (1)

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| UCO-P6-E1..E12 | Práctica de Prolog con 12 ejercicios (agrupados): relación de quién ama a quién, familia (abuelos, tíos, primos, suegros), disposición de imágenes, lectores con estructuras, aritmética, listas (duplicar, quitar repetidos, invertir en profundidad), localidades con bagof/findall, mergesort, donantes de sangre, árbol binario como [raíz, izq, der], primos, ficheros | Prolog | ejercicio | 1–3 | E (algunos) | ~L-99 P14, P08 | IV (casos de prueba para "Prolog en Scheme") | [UCO-P6] |

### Fuera del alcance del curso (3)

| id | Descripción (paráfrasis propia) | Tema | Tipo | Dif. | ¿Efectos? | Duplicado de | Ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| NAV-GUI | Ejercicios de interfaces gráficas | GUI | ejercicio | 2 | E | — | fuera de alcance | [Navas] |
| UA-P11/P12 | (Swift) Orientación a objetos: estructuras, clases, propiedades calculadas y observadas, herencia, protocolos | POO | ejercicio | — | E | — | fuera | [UA-P11], [UA-P12] |
| UCO-TRAB | Trabajo libre con gráficos de Racket (polígonos, casco convexo, juegos, k-medias) | gráficos | proyecto | 3 | E | — | fuera de alcance / II | <https://www.uco.es/users/ma1fegan/2025-2026/pd/trabajo/Trabajo.pdf> |

### Cobertura: qué no se encontró o no se pudo leer

- **Alicante**: no hay exámenes publicados (están en el Moodle, que es privado). Los temas teóricos de
  2006-07 (PDF en RUA) no se inventariaron uno por uno: cubren lo mismo que la edición actual más
  `quasiquote`, macros, tipos etiquetados y objetos en Scheme. Las notas de clase semanales del
  repositorio (`notas-clase/`) repiten los ejemplos de la teoría.
- **Córdoba**: el listado de la carpeta `/pd/` da 403; se leyeron los archivos por su nombre.
- **UNAM**: no existe un «Manual de prácticas de DrRacket» con ese título; una tesis de 2012
  (*Prácticas para Programación I*) dio 404.
- **UCA**: la página de publicaciones del departamento da 404 (el libro está en wikidot); un segundo
  título, *Programación funcional con Racket*, no estuvo accesible.
- **Inaccesibles**: el libro de la UCM *Introducción a la programación en Inteligencia Artificial*
  (Parte I en PLT Scheme), *Programación de datos con Racket* (UTP Pereira, 2021) y *Programación
  Funcional en Schema* (CINVESTAV, 2018) [contenido y licencia sin verificar].
- **Sin hojas de Scheme en castellano** tras búsquedas genéricas: UBA, UNLP, UNC, Uruguay, Sevilla
  (usa Haskell), UPM, UCM, Granada, Oviedo, Huelva, Málaga.
- **UTN**: nada público de FRSF, FRLP, FRRe, FRVM, Haedo, Pacheco ni San Nicolás; de FRRe solo un
  artículo sobre enseñar Haskell (no se pudo leer). De FRBA no se leyeron los parciales y finales
  2006–2013 (solo sus títulos), 26 de los 29 parciales recientes, el módulo de entrada y salida ni el
  apunte *Resolviendo un parcial*.
- **Repositorios de estudiantes vistos y no inventariados** (poco valor añadido, sin licencia):
  laboratorios de Racket de USACH, talleres de *Programación Declarativa* de la UCA 2024-25, otras
  tareas de INF-253 de UTFSM, un proyecto del TEC IC-4700, TPs resueltos de FRBA.

## 4. Qué tomar

### 4.1 Lo mejor de cada material

- **Alicante 2025-26**:
  - el **cifrado de César** que crece de un carácter (P2) a una cadena (P3), y las **cartas de
    póker** que vuelven en P2, P3 y P5: hilos conductores que dan sentido a ejercicios chicos
    (capítulos 2, 3 y 5);
  - el **truco de las 21 cartas** (P4-E6, generalizado en P5-E6): un proyecto chico, puro y vistoso
    para cerrar el capítulo 3 o el 5;
  - las tablas de **predicción de valores** ordenadas por dificultad (P1) para el capítulo 1;
  - las **cuatro reglas numeradas del modelo de sustitución**, con la cuarta en variante aplicativa y
    normal (Tema 2, 1.4), para 2.6 y 6.1;
  - las **listas estructuradas dibujadas por niveles** y el par «recursión pura / orden superior» de
    cada función (Tema 4, P7, P8) para 4.4 y 4.5;
  - **¿está ordenado un árbol binario entre un mínimo y un máximo?** (P8-E6) para 4.3;
  - la **guía de buenas prácticas** ([UA-BP]): nombres, `cond` con `else`, composición booleana en
    lugar de `if` que devuelve `#t`/`#f`, `(null? (cdr l))` en lugar de `length`.
- **Alicante 2006-07**: el `if` definido como procedimiento que no termina (C1-E5) y el conteo de
  multiplicaciones en orden normal y aplicativo (C1-E6) para 6.1; la **función «mágica» que cuenta
  sus llamadas** (C1-E9) como contraejemplo de 2.3; **`let` → `lambda` y `c…r` como transformación
  de programas-dato** (C4-E3, C4-E5) para 1.4; las fábricas de buscadores y escondedores (C2-E6)
  para 5.3; el **veintiuno con estrategias como funciones** (C5) para la Parte II, con semilla
  explícita si se quiere puro.
- **U. de Chile**: la progresión de la Tarea 1 de 2010 (CHI-T10): `filtrar` → `filtrar` currificado →
  `buscar` ingenuo con `filtrar` (recorre todo) → abstraer «qué hacer al encontrar» → derivar las tres.
  Es el mejor ejercicio en castellano para 5.2–5.3, y el `lookup` con acción de éxito (CHI-CDP)
  anticipa la continuación de éxito de la Parte IV. El patrón «concretas → abstracción →
  reimplementación» de la hoja de ejercicios sirve de plantilla para todo el capítulo 5. De PrePLAI:
  inducción sobre los naturales → plantilla recursiva → inducción estructural (para 3.1, 4.2, 4.5 y
  6.8), y `foldl`/`foldr` con `cons` paso a paso (para 2.6 y 5.6). Del Control 1: leer una función de
  nombre misterioso, deducir qué hace y nombrarla (2.3, 2.6); las variables libres de un
  minilenguaje (6.4).
- **Córdoba**: el banco de **análisis por casos geométrico** (posición de rectas y circunferencias,
  regiones entre el círculo, el cuadrado y el rombo unitarios, clasificar cuadriláteros) para 2.5,
  con tolerancia de flotantes en los contratos (2.8); el TAD *libro* con modificación funcional y
  destructiva lado a lado como puente de la Parte I a la II; la abstracción `sumar-serie` y las
  funciones que devuelven funciones (suavizado, segunda diferencia) para 5.2 y 5.5.
- **UCA (Navas)**: el contraste «recursión por posposición de trabajo» frente a «de cola», con trazas,
  para 3.7; los ejercicios de aridad variable (1.5).
- **UNAM**: el minilenguaje de conjuntos (convertir sintaxis concreta y calcular), que une 3.8 con 4.6.
- **TEC**: búsqueda en profundidad y en anchura de todos los caminos donde **solo cambia el orden en
  que se concatena la agenda** (TEC-EX-26), para 4.7; el taller con eliminación en un ABB.
- **UTN FRBA**:
  - la **guía de recursividad de 2008** para 1.8, 3.x y 4.5: paridad solo con sumas y restas (con y
    sin acumulador), cociente y resto por restas, cambio de base, matrices como listas de filas,
    Pascal, selección y quicksort según criterio;
  - **rehacer el mismo ejercicio con otra técnica** («múltiplo de»: directo → aplicación parcial y
    composición → `existe` → pliegue), y probar en 2.7 que las versiones son equivalentes;
  - las **funciones misteriosas** y las definiciones anónimas del Prelude: escribir el contrato y
    nombrar la función (`const`, `flip`, `curry`, `uncurry`, `compose`) en 2.4 y 2.8, con el tipo
    inferido en un recuadro Haskell;
  - la guía Mumuki de **evaluación diferida** (iterar, ciclar, repetir, primero que cumple, potencias
    de 2, mcm con múltiplos infinitos): nueve ejercicios cortos para 6.3 con `delay`/`force`;
  - el **formato de parcial** (dominio narrativo, registros, funciones dentro de los datos, rutina
    como pliegue de transformaciones `T → T`, pregunta final sobre una lista infinita) como plantilla
    del proyecto integrador 6.9; la carrera de chocobos (CC BY-SA) se puede adaptar con atribución.

### 4.2 Ideas de enfoque

1. **Predecir antes de ejecutar**, en tablas ordenadas por dificultad (Alicante): encaja con
   Ejecutar; la predicción puede ser un ejercicio de Verificar que compara el valor anotado.
2. **Hilos conductores** que vuelven de capítulo en capítulo (César, cartas, el truco de magia; en
   FRBA, el mismo «múltiplo de» con técnicas nuevas): un dominio conocido baja el costo de cada
   ejercicio nuevo.
3. **Dos versiones obligatorias** de cada función (recursión directa y orden superior; recursión
   mutua árbol/bosque y `map`; recursiva y con recursión de cola), y una prueba ecuacional de que son
   iguales.
4. **Restricciones explícitas** baratas y formativas: «sin `if`», «sin desestructurar», «en una sola
   expresión», «sin `length`».
5. **El efecto modelado de forma pura**: devolver una copia modificada (`T → T`) y plegar una lista
   de transformaciones (FRBA), con el TAD de Córdoba en sus dos versiones como contraste para la Parte II.
6. **Alinear el vocabulario con la UTN** sin perder el nuestro: decir «recursividad (recursión)»,
   «funciones partidas» al presentar la definición por casos, «guardas» en los recuadros Haskell. La
   UTN no enseña recursión de cola ni acumuladores ni clausuras: es un hueco que la sección 3.7 y el
   capítulo 5 llenan.
7. **Árboles n-arios, ABB y grafos no tienen fuente UTN** (solo un árbol de hojas en FRC y un árbol
   binario en el TP de FRM): ahí manda Alicante (árboles), Chile (sistema de archivos) y TEC (grafos).

### 4.3 Glosario: cómo dicen estos cursos

| Concepto (inglés) | Alicante | Córdoba | U. de Chile | UCA (Navas) | UNAM | UTN | Propuesta para el curso |
|---|---|---|---|---|---|---|---|
| closure | clausura (y *closure*) | — | *closures* | — | cerradura (*closure*) | no aparece; «definición local» | clausura |
| currying | — | — | currificación (*currying*) | — | — | currificación, currificar | currificación |
| partial application | — | — | — | — | — | aplicación parcial | aplicación parcial |
| higher-order function | función de orden superior (FOS) | funciones pasadas como parámetros / devueltas como resultados | funciones que producen funciones; de orden superior | — | orden superior | funciones de orden superior | función de orden superior |
| tail recursion | recursión por la cola; proceso iterativo | recursión de cola; proceso recursivo de cola | — | recursión de cola | — | no aparece | recursión de cola (proceso iterativo) |
| non-tail recursion | proceso recursivo | proceso recursivo lineal; operaciones diferidas | — | recursión por posposición de trabajo | — | — | recursión con operaciones pendientes |
| accumulator | — | parámetro «resultado» | — | — | acumulado | «guardar estados intermedios en argumentos» | acumulador |
| side effect | efecto lateral | efectos colaterales | — | efectos colaterales | — | efecto colateral, efecto de lado | efecto lateral (o colateral) |
| referential transparency | transparencia referencial | «el valor depende solo de las subexpresiones» | transparencia referencial | transparencia referencial | — | transparencia referencial | transparencia referencial |
| special form | forma especial | forma especial | forma sintáctica | — | — | — | forma especial |
| lambda / anonymous function | expresión `lambda` | procedimiento anónimo | función anónima | bloque lambda | — | expresión lambda | función anónima, expresión `lambda` |
| pair | pareja | par | par punteado | — | — | — (tupla) | par |
| nested list | lista estructurada, pseudo árbol | — | lista anidada | — | — | — | lista anidada |
| abstraction barrier | barrera de abstracción | tipo abstracto de datos | interfaz | — | — | — | barrera de abstracción |
| applicative / normal order | orden aplicativo / normal | — | — | — | — | evaluación ansiosa / diferida | orden aplicativo / normal |
| lazy evaluation | — | — | evaluación perezosa | — | evaluación perezosa | evaluación diferida o perezosa | evaluación diferida |
| pattern matching | — | — | reconocimiento de patrones | — | — | *pattern matching*, encaje de patrones | coincidencia de patrones (*pattern matching*) |
| guards / definition by cases | — | — | — | — | — | guardas; funciones partidas | definición por casos |
| memoization | *memoization* | — | *memoization* | — | — | — | memoización |
| dynamic typing | «débilmente tipado» | — | — | — | — | — | tipado dinámico |
| syntactic sugar | azúcar sintáctico | — | azúcar sintáctico | — | — | — | azúcar sintáctico |
| box-and-pointer diagram | diagrama caja y puntero | — | — | — | — | — | diagrama de cajas y punteros |
| structural induction | — | — | inducción estructural | — | — | inducción (dominó, fila del cine) | inducción estructural |

## Claves de URL

Cada clave de la columna URL lleva a esta dirección:

| Clave | Dirección |
|---|---|
| `UA-P01` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica01/practica01.html> |
| `UA-P02` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica02/practica02.html> |
| `UA-P03` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica03/practica03.html> |
| `UA-P04` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica04/practica04.html> |
| `UA-P05` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica05/practica05.html> |
| `UA-P06` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica06/practica06.html> |
| `UA-P07` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica07/practica07.html> |
| `UA-P08` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica08/practica08.html> |
| `UA-P09` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica09/practica09.html> |
| `UA-P10` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica10/practica10.html> |
| `UA-P11` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica11/practica11.html> |
| `UA-P12` | <https://domingogallardo.github.io/apuntes-lpp/practicas/practica12/practica12.html> |
| `UA-BP` | <https://domingogallardo.github.io/apuntes-lpp/practicas/buenas-practicas-programacion-funcional.html> |
| `UA-Sem` | <https://domingogallardo.github.io/apuntes-lpp/seminarios/seminario1-scheme/seminario1-scheme.html> |
| `UA-T2` | <https://domingogallardo.github.io/apuntes-lpp/teoria/tema02-programacion-funcional/tema02-programacion-funcional.html> |
| `UA-T3` | <https://domingogallardo.github.io/apuntes-lpp/teoria/tema03-procedimientos-recursivos/tema03-procedimientos-recursivos.html> |
| `UA-T4` | <https://domingogallardo.github.io/apuntes-lpp/teoria/tema04-estructuras-recursivas/tema04-estructuras-recursivas.html> |
| `UA-T5` | <https://github.com/domingogallardo/apuntes-lpp/blob/master/docs/teoria/tema05-bis-programacion-imperativa/tema05-programacion-imperativa.md> |
| `UA-T5b` | <https://github.com/domingogallardo/apuntes-lpp/blob/master/docs/teoria/tema05-bis-programacion-imperativa/ambitos-let-clousures.md> |
| `UA-2006` | <https://hdl.handle.net/10045/4051> |
| `UCO-P1` | <https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-1.pdf> |
| `UCO-P2` | <https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-2.pdf> |
| `UCO-P3` | <https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-3.pdf> |
| `UCO-P4` | <https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-4.pdf> |
| `UCO-P5` | <https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-5.pdf> |
| `UCO-P6` | <https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-6.pdf> |
| `UCO13-P3` | <https://www.uco.es/users/ma1fegan/2013-2014/pd/practicas/practica-3.pdf> |
| `UCO13-P4` | <https://www.uco.es/users/ma1fegan/2013-2014/pd/practicas/practica-4.pdf> |
| `UCO13-P5` | <https://www.uco.es/users/ma1fegan/2013-2014/pd/practicas/practica-5.pdf> |
| `UCO-temas` | <https://www.uco.es/users/ma1fegan/2025-2026/pd/temas/> |
| `CHI-PE` | <https://pleiad.cl/_media/teaching/cc4101/ejercicios_scheme.pdf> |
| `CHI-PT10` | <https://pleiad.cl/_media/teaching/cc4101/tarea1.pdf> |
| `CHI-PT11` | <https://pleiad.cl/_media/teaching/tarea1.pdf> |
| `CHI-PC` | <https://pleiad.cl/_media/teaching/cc4101/control1.pdf> |
| `CHI-PCDP` | <https://pleiad.cl/_media/teaching/cc4101/cc41-20100330.ss> |
| `CHI-PR` | <https://pleiad.cl/_media/teaching/intro_scheme.pdf> |
| `PrePLAI` | <https://users.dcc.uchile.cl/~etanter/preplai/> |
| `Navas` | <https://aliamondano-eo.wdfiles.com/local--files/racket-5/racket.pdf> |
| `UNAM-M` | <https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000836897/3/0836897.pdf> |
| `TEC-R` | <https://github.com/ce-box/CE3104-Scheme-Language/tree/master/code-examples> |
| `TEC-TT` | <https://github.com/ce-box/CE3104-Scheme-Language/blob/master/code-exercises/TallerFuncional.pdf> |
| `USM-T4` | <https://raw.githubusercontent.com/Gbeninati/Tarea-4-Lenguajes-de-Programacion-2018S2/master/Tarea4_LP.pdf> |
| `UVA-TB` | <https://github.com/cardel/taller-base-racket> |
| `UVA-P1` | <https://raw.githubusercontent.com/sebaxtian/FLP/master/Parcial1.pdf> |
| `EAFIT` | <https://asr.github.io/cursos/st0244-lenguajes-de-programacion/2024-2/diapositivas/pf.pdf> |
| `UTN-G1` | <https://docs.google.com/document/d/15VME8b-t_jXznNpPaTevLM3ETlRUAX1cI79tg6TikXY> |
| `UTN-G2` | <https://docs.google.com/document/d/1gJye29uAC9vp_e__Zq5Twt1iDs6sDcPYL1TLKY06nl0> |
| `UTN-G3` | <https://docs.google.com/document/d/1oLIJAsb8SggHxj3RpinXuUaBwYX6btMrf6d0c4eSnFQ> |
| `UTN-G4` | <https://docs.google.com/document/d/1mJWG14EllwpHuexFmOixlxPUSWa5TcG6phWEUAqQ6f0> |
| `UTN-G08-2` | <https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional2_2008_V1_4.pdf> |
| `UTN-G08-3` | <https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional3_2008_V1_6.pdf> |
| `UTN-G08-4` | <https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional_4_2008_V1_4.pdf> |
| `UTN-G08-5` | <https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional_5_2008_V1_1.pdf> |
| `UTN-S1` | <https://pdep-utn.github.io/viejogooglesite/material/apuntes/clases-sabado-a-la-manana/Funcional_Modulo1.pdf> |
| `UTN-S2` | <https://pdep-utn.github.io/viejogooglesite/material/apuntes/clases-sabado-a-la-manana/Funcional_Modulo2.pdf> |
| `UTN-S4` | <https://pdep-utn.github.io/viejogooglesite/material/apuntes/clases-sabado-a-la-manana/Funcional_Modulo4.pdf> |
| `UTN-M1` | <https://www.pdep.com.ar/material/apuntes> |
| `UTN-M2` | <https://www.pdep.com.ar/material/apuntes> |
| `UTN-M3` | <https://www.pdep.com.ar/material/apuntes> |
| `UTN-M4` | <https://www.pdep.com.ar/material/apuntes> |
| `UTN-M5` | <https://www.pdep.com.ar/material/apuntes> |
| `UTN-M6` | <https://www.pdep.com.ar/material/apuntes> |
| `UTN-MK-VF` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-valores-y-funciones> |
| `UTN-MK-TD` | <https://github.com/pdep-utn/mumuki-guia-funcional-intoduccion-tipos-de-dato-pdep-utn> |
| `UTN-MK-PTD` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-introduccion-tipos-de-dato-pdep-utn> |
| `UTN-MK-INF` | <https://github.com/pdep-utn/mumuki-guia-funcional-inferencia-de-tipos-pdep-utn> |
| `UTN-MK-GP` | <https://github.com/pdep-utn/mumuki-guia-funcional-funciones-partidas-pattern-matching-tuplas-pdep-utn> |
| `UTN-MK-PFP` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-funciones-partidas-pdep-utn> |
| `UTN-MK-AP` | <https://github.com/pdep-utn/mumuki-guia-funcional-aplicacion-parcial-y-orden-superior-pdep-utn> |
| `UTN-MK-PAP` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-aplicacion-parcial-y-orden-superior-pdep-utn> |
| `UTN-MK-L` | <https://github.com/pdep-utn/mumuki-guia-funcional-listas-pdep-utn> |
| `UTN-MK-PL` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-listas-pdep-utn> |
| `UTN-MK-R` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-recursividad-pdep-utn> |
| `UTN-MK-F` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-fold-concatmap-pdep-utn> |
| `UTN-MK-ED` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-evaluacion-diferida-pdep-utn> |
| `UTN-MK-CH` | <https://github.com/pdep-utn/mumuki-guia-funcional-practica-chocobos> |
| `UTN-P` | <https://www.pdep.com.ar/material/parciales> |
| `UTN-EF` | <https://github.com/pdep-utn/ejercicios-funcional> |
| `UTN-TC` | <https://github.com/pdep-utn/haskell-tc-autos> |
| `UTN-FRC` | <https://ria.utn.edu.ar/handle/20.500.12272/5217> |
| `UTN-FRM` | <https://jbarrancogit.github.io/paradigmas-dashboard/> |
| `UTN-FRT` | <https://github.com/Daniel-Teseira/utn-frt-paradigmas> |
| `UTN-PF` | <https://docs.google.com/document/d/1_3DssJKpfLJunDI-Qg4jaA353RvX9fiMYSzugL1zplE> |

[UA-P01]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica01/practica01.html
[UA-P02]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica02/practica02.html
[UA-P03]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica03/practica03.html
[UA-P04]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica04/practica04.html
[UA-P05]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica05/practica05.html
[UA-P06]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica06/practica06.html
[UA-P07]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica07/practica07.html
[UA-P08]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica08/practica08.html
[UA-P09]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica09/practica09.html
[UA-P10]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica10/practica10.html
[UA-P11]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica11/practica11.html
[UA-P12]: https://domingogallardo.github.io/apuntes-lpp/practicas/practica12/practica12.html
[UA-BP]: https://domingogallardo.github.io/apuntes-lpp/practicas/buenas-practicas-programacion-funcional.html
[UA-Sem]: https://domingogallardo.github.io/apuntes-lpp/seminarios/seminario1-scheme/seminario1-scheme.html
[UA-T2]: https://domingogallardo.github.io/apuntes-lpp/teoria/tema02-programacion-funcional/tema02-programacion-funcional.html
[UA-T3]: https://domingogallardo.github.io/apuntes-lpp/teoria/tema03-procedimientos-recursivos/tema03-procedimientos-recursivos.html
[UA-T4]: https://domingogallardo.github.io/apuntes-lpp/teoria/tema04-estructuras-recursivas/tema04-estructuras-recursivas.html
[UA-T5]: https://github.com/domingogallardo/apuntes-lpp/blob/master/docs/teoria/tema05-bis-programacion-imperativa/tema05-programacion-imperativa.md
[UA-T5b]: https://github.com/domingogallardo/apuntes-lpp/blob/master/docs/teoria/tema05-bis-programacion-imperativa/ambitos-let-clousures.md
[UA-2006]: https://hdl.handle.net/10045/4051
[UCO-P1]: https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-1.pdf
[UCO-P2]: https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-2.pdf
[UCO-P3]: https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-3.pdf
[UCO-P4]: https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-4.pdf
[UCO-P5]: https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-5.pdf
[UCO-P6]: https://www.uco.es/users/ma1fegan/2022-2023/pd/practicas/practica-6.pdf
[UCO13-P3]: https://www.uco.es/users/ma1fegan/2013-2014/pd/practicas/practica-3.pdf
[UCO13-P4]: https://www.uco.es/users/ma1fegan/2013-2014/pd/practicas/practica-4.pdf
[UCO13-P5]: https://www.uco.es/users/ma1fegan/2013-2014/pd/practicas/practica-5.pdf
[UCO-temas]: https://www.uco.es/users/ma1fegan/2025-2026/pd/temas/
[CHI-PE]: https://pleiad.cl/_media/teaching/cc4101/ejercicios_scheme.pdf
[CHI-PT10]: https://pleiad.cl/_media/teaching/cc4101/tarea1.pdf
[CHI-PT11]: https://pleiad.cl/_media/teaching/tarea1.pdf
[CHI-PC]: https://pleiad.cl/_media/teaching/cc4101/control1.pdf
[CHI-PCDP]: https://pleiad.cl/_media/teaching/cc4101/cc41-20100330.ss
[CHI-PR]: https://pleiad.cl/_media/teaching/intro_scheme.pdf
[PrePLAI]: https://users.dcc.uchile.cl/~etanter/preplai/
[Navas]: https://aliamondano-eo.wdfiles.com/local--files/racket-5/racket.pdf
[UNAM-M]: https://ru.dgb.unam.mx/bitstream/20.500.14330/TES01000836897/3/0836897.pdf
[TEC-R]: https://github.com/ce-box/CE3104-Scheme-Language/tree/master/code-examples
[TEC-TT]: https://github.com/ce-box/CE3104-Scheme-Language/blob/master/code-exercises/TallerFuncional.pdf
[USM-T4]: https://raw.githubusercontent.com/Gbeninati/Tarea-4-Lenguajes-de-Programacion-2018S2/master/Tarea4_LP.pdf
[UVA-TB]: https://github.com/cardel/taller-base-racket
[UVA-P1]: https://raw.githubusercontent.com/sebaxtian/FLP/master/Parcial1.pdf
[EAFIT]: https://asr.github.io/cursos/st0244-lenguajes-de-programacion/2024-2/diapositivas/pf.pdf
[UTN-G1]: https://docs.google.com/document/d/15VME8b-t_jXznNpPaTevLM3ETlRUAX1cI79tg6TikXY
[UTN-G2]: https://docs.google.com/document/d/1gJye29uAC9vp_e__Zq5Twt1iDs6sDcPYL1TLKY06nl0
[UTN-G3]: https://docs.google.com/document/d/1oLIJAsb8SggHxj3RpinXuUaBwYX6btMrf6d0c4eSnFQ
[UTN-G4]: https://docs.google.com/document/d/1mJWG14EllwpHuexFmOixlxPUSWa5TcG6phWEUAqQ6f0
[UTN-G08-2]: https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional2_2008_V1_4.pdf
[UTN-G08-3]: https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional3_2008_V1_6.pdf
[UTN-G08-4]: https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional_4_2008_V1_4.pdf
[UTN-G08-5]: https://pdep-utn.github.io/viejogooglesite/material/guas-de-ejercicios/funcional_5_2008_V1_1.pdf
[UTN-S1]: https://pdep-utn.github.io/viejogooglesite/material/apuntes/clases-sabado-a-la-manana/Funcional_Modulo1.pdf
[UTN-S2]: https://pdep-utn.github.io/viejogooglesite/material/apuntes/clases-sabado-a-la-manana/Funcional_Modulo2.pdf
[UTN-S4]: https://pdep-utn.github.io/viejogooglesite/material/apuntes/clases-sabado-a-la-manana/Funcional_Modulo4.pdf
[UTN-M1]: https://www.pdep.com.ar/material/apuntes
[UTN-M2]: https://www.pdep.com.ar/material/apuntes
[UTN-M3]: https://www.pdep.com.ar/material/apuntes
[UTN-M4]: https://www.pdep.com.ar/material/apuntes
[UTN-M5]: https://www.pdep.com.ar/material/apuntes
[UTN-M6]: https://www.pdep.com.ar/material/apuntes
[UTN-MK-VF]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-valores-y-funciones
[UTN-MK-TD]: https://github.com/pdep-utn/mumuki-guia-funcional-intoduccion-tipos-de-dato-pdep-utn
[UTN-MK-PTD]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-introduccion-tipos-de-dato-pdep-utn
[UTN-MK-INF]: https://github.com/pdep-utn/mumuki-guia-funcional-inferencia-de-tipos-pdep-utn
[UTN-MK-GP]: https://github.com/pdep-utn/mumuki-guia-funcional-funciones-partidas-pattern-matching-tuplas-pdep-utn
[UTN-MK-PFP]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-funciones-partidas-pdep-utn
[UTN-MK-AP]: https://github.com/pdep-utn/mumuki-guia-funcional-aplicacion-parcial-y-orden-superior-pdep-utn
[UTN-MK-PAP]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-aplicacion-parcial-y-orden-superior-pdep-utn
[UTN-MK-L]: https://github.com/pdep-utn/mumuki-guia-funcional-listas-pdep-utn
[UTN-MK-PL]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-listas-pdep-utn
[UTN-MK-R]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-recursividad-pdep-utn
[UTN-MK-F]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-fold-concatmap-pdep-utn
[UTN-MK-ED]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-evaluacion-diferida-pdep-utn
[UTN-MK-CH]: https://github.com/pdep-utn/mumuki-guia-funcional-practica-chocobos
[UTN-P]: https://www.pdep.com.ar/material/parciales
[UTN-EF]: https://github.com/pdep-utn/ejercicios-funcional
[UTN-TC]: https://github.com/pdep-utn/haskell-tc-autos
[UTN-FRC]: https://ria.utn.edu.ar/handle/20.500.12272/5217
[UTN-FRM]: https://jbarrancogit.github.io/paradigmas-dashboard/
[UTN-FRT]: https://github.com/Daniel-Teseira/utn-frt-paradigmas
[UTN-PF]: https://docs.google.com/document/d/1_3DssJKpfLJunDI-Qg4jaA353RvX9fiMYSzugL1zplE
