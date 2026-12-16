# Catálogo del capítulo 10 — Un evaluador de expresiones (borrador)

Este archivo planea el proyecto del capítulo 10 y decide, para cada ítem fuente destinado al
capítulo, en qué ítem del curso se convierte. Es la entrada de quienes escriban las secciones (una
etapa del proyecto por sección). Lleva el prefijo `borrador-` para que `make catalogo` no lo haga
cumplir hasta que el capítulo esté escrito; después se renombra a `capitulo-10.md`.

**Fuentes.** Las filas de `plan/banco-de-ejercicios/*.md` cuya ubicación empezaba con `I 10` al
planear el capítulo (104, de once inventarios: `concrete-abstractions.md` 42, `little-schemer.md` 12, `mit-6001.md` 11,
`maclennan.md` 10, `calculo-lambda-tutoriales.md` 9, `htdp-indiana.md` 6,
`berkeley-cs61a-cs3.md` 5, `articulos-enfoque.md` 3, `tspl4.md` 3, `felleisen-flatt-pllc.md` 2 y
`drawing-programs.md` 1; desde el 15/12/2026 son 95, porque los nueve de «Fuera» dicen `III`), las filas «Fuera» de los catálogos cerrados que mandan aquí (siete del
capítulo 4 y una del 6, cuyos ids de los bancos están todos entre esos 104, salvo
`CA-ej-arbol-expresion` y `ML-5-ej8`, que el capítulo 4 cataloga en 4-6-valor y manda aquí solo en
parte), y el material de FRSF de [cursos-anteriores.md](../cursos-anteriores.md), sección 5.E
(`FRSF-guia2-ej43`; `FRSF-guia2-ej36` ya está en 4-6-06 y se cita con «véase»). [L-99](../l-99.md)
no asigna ningún problema a este capítulo. Las demás fuentes de 5.E (`61A-LIB-calc`,
`HtDP2e-ej-345`–`348`, `MIT-L19-ej2`) ya están en la 4.6 (4-6-arboles-de-expresion, 4-6-valor): aquí
se citan con «véase», sin volver a acreditarlas.

**Roles.**

- `texto`: ejemplo trabajado en `seccion-10-M.md`, explicado a fondo (qué calcula, cada forma
  nueva, una traza de la evaluación, variaciones). Archivo `ejemplos/capitulo-10/10-M-<nombre>.scm`,
  con `; ⇒ v` después de cada forma.
- `★`: una etapa del proyecto, en `seccion-10-M.md`: las funciones que el proyecto necesita, con
  Verificar. Hacer los ★ de 10.1 a 10.5 es hacer el proyecto.
- `práctica`: variaciones y ampliaciones de la etapa, en `practica-10-M.md`, por dificultad. No
  hacen falta para seguir.
- La etapa optativa (10.6) no tiene ★, como la 3.10: su línea principal es práctica.

**Ids y archivos.** Los ejemplos se llaman `10-M-<nombre>`; los ejercicios, `10-M-KK`, primero los ★
y después la práctica de dificultad (1) a (3), con archivo
`ejercicios/capitulo-10/10-M-KK-<nombre>.scm`. Páginas en
`docs/parte-1/capitulo-10-un-evaluador-de-expresiones/`. Nombres en castellano, kebab-case y ASCII.

**Columnas.** `fuentes` lista todos los ids fundidos en el ítem, el principal primero; «—» marca un
ítem propio, sin fuente. Las `notas` dicen la adaptación, lo que el ítem supone y el **formato de
respuesta**: `F1` (escribir una definición, el formato por omisión), `F7` (encontrar el error),
`F11` (escribir las pruebas: cada versión con un error sembrado debe fallar alguna), `F15` (dos
representaciones, las mismas pruebas), `F18` (una función que devuelve una función), `predecir`,
`clasificar`, `escribir` (las tablas de filas, nunca `respuesta-N`), `PP` (**prueba por
propiedad**: las pruebas ocultas definen una solución de referencia y comparan con ella, o
comprueban una propiedad del resultado, en lugar de fijar el valor exacto).

**Conteos.** 104 ids fuente de los bancos al planear (ninguno de L-99): 95 en filas del catálogo, que
son hoy todo el extracto, y 9 en «Fuera del capítulo 10» (todos a la Parte III, adonde los mandan
los bancos desde el 15/12/2026; la tabla queda como registro); además, `FRSF-guia2-ej43` en una
fila. 46 ítems del curso: 11 ejemplos `texto`, 7 ★ y 28 de práctica. Más de un tercio de las
fuentes (34) son de la etapa optativa: los intérpretes de *The Little Schemer* (capítulo 10), de
*Concrete Abstractions* (Micro-Scheme y Mini-Scheme) y de TSPL 12.7.

| Sección | texto | ★ | práctica | ids fuente |
|---|---|---|---|---|
| 10.1 Variables, entorno y tabla de operadores | 2 | 2 | 3 | 11 |
| 10.2 Los errores como símbolos | 1 | 1 | 3 | 7 |
| 10.3 El si y los booleanos | 2 | 1 | 4 | 11 |
| 10.4 Derivación simbólica con simplificación | 2 | 1 | 5 | 14 (más `FRSF-guia2-ej43`) |
| 10.5 Leer las notaciones posfija e infija | 2 | 2 | 5 | 18 |
| 10.6 `lambda` y clausuras (optativa) | 2 | 0 | 8 | 34 |
| Fuera del capítulo 10 | | | | 9 |
| **Total** | **11** | **7** | **28** | **104** |

## Plan de secciones

### El capítulo en una página

- **Qué es.** El proyecto de los programas como datos. La sección 4.6 calculaba el valor de una
  expresión aritmética constante, y para dar valor a las variables las sustituía (4-6-06). Aquí se
  escribe un evaluador de verdad: las variables se buscan en un **entorno**, una lista de asociación;
  cada operador se busca en una **tabla de operadores** que lo asocia con el procedimiento que lo
  calcula; los errores son **valores** (símbolos) que se propagan, no cortes del programa; el
  lenguaje gana el `si`; la derivación simbólica transforma expresiones en expresiones, y dos
  lectores pasan de la notación posfija y de la infija (una secuencia) al árbol. Al final, optativo,
  el lenguaje gana `lambda`: clausuras y aplicación, el corazón de un intérprete de Scheme.
- **Lo que prometió el capítulo 5.** La 5.9 y la portada del capítulo 5 lo presentan así:
  expresiones con variables y un entorno como lista de asociación, una tabla de operadores como en
  el ejercicio 5-1-09, el `if`, la derivación simbólica con simplificación, la lectura de las
  notaciones posfija e infija, la evaluación de la posfija con una pila, y los errores como
  símbolos; supone 3.9, 4.1, 4.6 y el capítulo 5, «y nada del capítulo 6». El plan lo cumple tal
  cual, y la etapa optativa es la que nombra `plan/parte-1.md`: `lambda` y clausuras
  (`TSPL-12.7-ej1`, versión pura). También cumple lo que el capítulo 4 dejó en su tabla «Fuera»
  para aquí: el entorno, los errores como símbolos y la calculadora con más operadores, la lectura
  de las notaciones, la derivación simbólica, el evaluador con definiciones por sustitución
  (`HtDP1e-ext-11`), la tabla de operadores de `CA-ej-arbol-expresion` y el contexto de `ML-5-ej8`.
- **Supone.** Las secciones 3.9 (tablas: `valor-de`, `sobrescrita`), 4.1 (registros y variantes),
  4.6 (expresiones aritméticas: la barrera `crea-operacion`, `operador`, `primer-operando`,
  `segundo-operando`, `constante?`, `variable?`, `valor-de-operacion`, con `^` para la potencia, la
  notación prefija como lista, `posfija` y la infija con los caracteres `#\(` y `#\)` de 4-6-07, y
  las gramáticas de 4-6-08) y el capítulo 5 (funciones como valores, 5-1-09, `filtrar`, `map`,
  plegados), con lo que esas secciones suponen (capítulos 1 a 3: listas de caracteres de 3-5-44 para
  leer cadenas). **Nada del capítulo 6**: ninguna etapa usa `delay`, flujos ni el cálculo lambda.
  La etapa optativa supone además 4.5 (listas anidadas) para los programas citados. Sin `eval`: el
  evaluador es el del proyecto; `apply` (R5RS, puro) sí.
- **Etapas.** 10.1 variables, entorno y tabla de operadores; 10.2 los errores como símbolos; 10.3
  el `si` y los booleanos; 10.4 derivación simbólica con simplificación; 10.5 leer las notaciones
  posfija e infija; 10.6 (optativa) `lambda` y clausuras. Cada etapa usa las anteriores, y su
  archivo las trae hechas.
- **Datos.** Tres entornos propios con sus expresiones: `cocina` (cantidades de una receta: harina,
  huevos, porciones; el del texto), `viaje` (kilómetros, consumo, precio del combustible, peajes;
  el de los ★) y `obra` (materiales y superficies de una construcción chica), que solo aparece en
  las pruebas ocultas, con expresiones más hondas y un operador agregado a la tabla. Números enteros
  y racionales exactos, para que las cuentas se lean.
- **Representación.** Una expresión es la lista prefija de 4.6, con su barrera: un número, una
  variable (un símbolo) o `(op e1 e2)`; 10.3 agrega `(si c a b)` y operadores de comparación y
  lógicos, y 10.6 agrega `(lambda (x …) cuerpo)` y la aplicación. Un entorno es una lista de
  asociación `((variable . valor) …)` con `valor-de-variable` y `entorno-extendido`; la tabla de
  operadores es otra, `((+ . <procedimiento>) …)`. Un **error es un símbolo**
  (`variable-no-definida`, `operador-desconocido`, `division-por-cero`, `expresion-mal-formada`,
  `no-es-booleano`, `no-es-numero`, `sintaxis`, `no-es-procedimiento`, `cantidad-de-argumentos`):
  como los valores son números o booleanos (y clausuras etiquetadas en 10.6), `error?` es
  `symbol?`, y cada caso del evaluador mira primero si una subexpresión dio error.
- **Etapas encadenadas.** Cada bloque es autocontenido, así que el `propuesto` de la etapa k trae,
  marcadas con un comentario «de la etapa j, dada», las funciones de las etapas anteriores que usa,
  en su versión de referencia: quien no terminó una etapa sigue igual, y quien prefiere la suya la
  pega encima. Es lo que hicieron las prácticas de 5.9 («dados en el bloque»).
- **Cómo verifica.** Pruebas fijas sobre las expresiones de `cocina` y `viaje`, y las mismas
  preguntas sobre `obra`, definido solo en `;;; pruebas`. Cada error se prueba con su símbolo
  (`probar` contra `'division-por-cero`), nunca con `probar-error`: un error del evaluador es un
  valor. En 10.4, prueba por propiedad (`PP`): la derivada se evalúa con el evaluador de 10.1 en
  varios puntos y se compara con el cociente incremental exacto de un paso chico, o con la derivada
  escrita a mano; la simplificación se comprueba por su forma (sin `(* 1 e)` ni `(+ 0 e)`). En 10.5,
  `PP`: el árbol leído, escrito otra vez con `posfija` o con la infija de 4.6, da la secuencia de
  partida (ida y vuelta), y su valor es el de la referencia.
- **Recuadro «La misma idea en Haskell / ML»** (uno, en 10.2): la expresión como tipo de datos
  (`data Expr = Num Integer | Var String | Op Char Expr Expr`), el entorno como `[(String,
  Integer)]` con `lookup`, y los errores con `Either String Integer` en lugar de símbolos: el tipo
  obliga a mirar el error en cada caso, que es lo que el evaluador hace a mano.

### Presupuesto

El proyecto se elige en la semana 5 y sigue en la 6 (decisión «Semana 6» de `plan/parte-1.md`).
**Propuesta:** el núcleo (10.1 a 10.5) lleva unas **7 h 25**, que ocupan el lugar de la práctica
sugerida de esas dos semanas (4 h cada una), así que la semana de quien hace el proyecto sigue en
11 h ± 1; la etapa optativa suma 1 h 50. La práctica de este capítulo queda fuera del presupuesto.
Como el capítulo no supone nada del 6, quien lo elige lo puede empezar apenas termina 5.6.

| Sección | Lectura | ★ | Práctica sugerida | Total |
|---|---|---|---|---|
| 10.1 Variables, entorno y operadores | 20 min | 1 h 10 (2) | — | 1 h 30 |
| 10.2 Los errores como símbolos | 20 min | 50 min (1) | — | 1 h 10 |
| 10.3 El si y los booleanos | 25 min | 45 min (1) | — | 1 h 10 |
| 10.4 Derivación simbólica | 25 min | 1 h (1) | — | 1 h 25 |
| 10.5 Leer las notaciones | 30 min | 1 h 40 (2) | — | 2 h 10 |
| **Núcleo** | **2 h** | **5 h 25 (7)** | **—** | **7 h 25** |
| 10.6 `lambda` y clausuras (optativa) | 35 min | — | 1 h 15 (10-6-01, 10-6-02) | 1 h 50 |

Semana 5: 10.1 a 10.3 (unas 3 h 50). Semana 6: 10.4 y 10.5 (unas 3 h 35). La portada lo dice así.

### 10.1 Variables, entorno y tabla de operadores (1 h 30)

- **Supone.** 3.9 (tablas), 4.6 (la barrera, 4-6-valor, 4-6-06), 5.1 (5-1-09, `operacion-de`).
- **Contenido.** 4-6-06 daba valor a las variables sustituyéndolas en la expresión; aquí la
  expresión no se toca y cada variable se busca, cuando hace falta, en un entorno: una lista de
  asociación `((variable . valor) …)`. Extender un entorno es agregar adelante; la ligadura nueva
  tapa a la vieja. Los operadores salen de una tabla `((+ . +) …)` en lugar de un `case`: agregar un
  operador es agregar una fila, sin tocar el evaluador (5-1-09 lo hizo con `case`). Sustituir
  antes o buscar después dan el mismo valor en este lenguaje; la diferencia vuelve en 10.6.
- **Ejemplos `texto`.** `10-1-entorno` (`valor-de-variable`, `entorno-extendido`, el entorno
  `cocina`, el valor de una expresión con variables, traza en una tabla), `10-1-tabla-de-operadores`
  (la tabla, `operacion-de` como búsqueda en ella, el evaluador sin `case`).
- **★.** 10-1-01 (`valor-en`: el valor de una expresión en un entorno, con la barrera de 4.6) y
  10-1-02 (`valor-con-tabla`: la tabla de operadores como argumento, y una tabla ampliada con
  `max`, `min` y `promedio` que corre sin tocar el evaluador).
- **Verificar.** 10-1-01: expresiones de `cocina`, `viaje` y `obra` (oculto) con variables
  repetidas, anidadas y una variable tapada por una ligadura nueva; una constante sola y una variable
  sola. 10-1-02: `F18` para la tabla ampliada (sus valores son procedimientos), las mismas pruebas
  con dos tablas, y un operador que solo existe en la tabla de `obra`.
- **Enfoque.** Del `case` a la tabla: el noveno mandamiento de *The Little Schemer* (abstraer los
  patrones comunes) aplicado a los operadores. Esconder el entorno detrás de dos funciones, para
  cambiarlo de representación en la práctica.
- **Diagramas.** DOT del árbol de una expresión de `cocina` con el entorno al lado, una flecha de
  cada hoja variable a su fila.

### 10.2 Los errores como símbolos (1 h 10)

- **Supone.** 10.1, 4.6 (4-6-05, el reconocedor de expresiones), 1.6 (`cond`).
- **Contenido.** Un evaluador recibe datos que pueden no ser expresiones: una variable que el
  entorno no tiene, un operador que la tabla no conoce, una división por cero, una lista de largo
  equivocado. En lugar de cortar el programa (`car` de la lista vacía, o la división de Scheme), el
  evaluador devuelve un símbolo que nombra el error, y cada caso que recibe un error de una
  subexpresión lo devuelve tal cual: el error «descarta su contexto». El análisis previo de una
  S-expresión cualquiera decide si es una expresión bien formada antes de evaluar.
- **Ejemplos `texto`.** `10-2-errores` (la calculadora de cuatro operaciones con errores como valor,
  `error?`, la propagación caso por caso, y la división protegida; la traza de un error que sube
  desde una hoja).
- **★.** 10-2-01 (`expresion?`, el analizador de una S-expresión cualquiera, y `valor-o-error`, que
  da el valor o el símbolo del primer error encontrado, de izquierda a derecha).
- **Verificar.** Un caso por símbolo de error y por lugar (en el primer operando, en el segundo,
  anidado), más expresiones correctas; el orden fijado por el enunciado (el primer error de
  izquierda a derecha); datos que no son listas ni átomos válidos (`"hola"`, `#t`, `(+ 1)`,
  `(+ 1 2 3)`). Sobre los tres entornos.
- **Enfoque.** Un error es un valor más (4-1-numero-o-error ya lo hizo con una variante): la
  propagación es la misma plantilla en cada caso. El recuadro Haskell/ML va aquí.
- **Diagramas.** El árbol de una expresión con el error marcado en una hoja y las flechas que lo
  suben hasta la raíz.

### 10.3 El si y los booleanos (1 h 10)

- **Supone.** 10.1, 10.2, 1.6 (`if` como forma especial), 2.6 (modelo de sustitución).
- **Contenido.** El lenguaje gana valores booleanos, comparaciones (`<`, `=`), conectivos (`y`, `o`,
  `no`) y `(si c a b)`. El evaluador del `si` evalúa la condición y después **una sola** rama: no
  puede tratar `si` como un operador más de la tabla, que evalúa todos sus operandos. `y` y `o`
  evalúan su segundo operando solo si hace falta. Una condición que no es booleana es el error
  `no-es-booleano`, y una suma de un booleano, `no-es-numero`: es el término atascado de TAPL, una
  expresión que no es un valor y no tiene regla. Como lectura, la misma evaluación escrita en
  pequeños pasos: `paso` reescribe la expresión una vez (como el modelo de sustitución de 2.6) y
  `evaluar` repite pasos hasta llegar a un valor; es otra manera de escribir el mismo evaluador.
- **Ejemplos `texto`.** `10-3-si` (el lenguaje de booleanos y números, el `si` que evalúa una rama,
  una rama con error que no se evalúa y por eso no da error), `10-3-paso-a-paso` (`paso` y
  `evaluar` para el mismo lenguaje, con la sucesión de expresiones de un ejemplo).
- **★.** 10-3-01 (`valor-o-error` con `si`, comparaciones y conectivos que evalúan lo justo).
- **Verificar.** `si` con la rama no elegida errónea (no debe dar error: así Verificar ve que se
  evalúa una sola rama), condiciones no booleanas, `y` y `o` con un segundo operando erróneo que no
  hace falta mirar; comparaciones anidadas en `viaje` y `obra`.
- **Enfoque.** Una forma especial es un caso del evaluador, no una fila de la tabla: la razón que dio
  1.6, vista desde adentro del evaluador.
- **Diagramas.** Mermaid de flujo: evaluar un operador (todos los operandos, aplicar) frente a
  evaluar `si` (la condición, elegir, una rama).

### 10.4 Derivación simbólica con simplificación (1 h 25)

- **Supone.** 4.6 (la barrera), 10.1 (para probar la derivada evaluándola), 5.x.
- **Contenido.** La derivada respecto de una variable es otra expresión: de una constante, 0; de la
  variable, 1; de otra variable, 0; de una suma, la suma de las derivadas; de un producto, la regla
  del producto. Escrita directamente, da expresiones correctas e ilegibles (`(+ (* x 0) (* 1 y))`).
  La solución no toca la derivada: cambia los constructores, que simplifican al construir (una suma
  con 0, un producto por 0 o por 1, dos constantes que se operan). Es la idea de la barrera de 4.6
  llevada a su consecuencia: cambiar la representación sin cambiar quien la usa.
- **Ejemplos `texto`.** `10-4-derivada` (la especificación por reglas, la derivada de sumas con un
  `cond` y la barrera, y el resultado sin simplificar de un ejemplo), `10-4-simplificar` (los
  constructores que simplifican, y la misma derivada, ahora legible).
- **★.** 10-4-01 (`derivada` de sumas, productos y potencias de exponente constante, con
  constructores que simplifican).
- **Verificar.** `PP`: la derivada de expresiones de `viaje` y `obra` respecto de varias variables,
  evaluada con `valor-en` de 10.1 en varios entornos, coincide con la derivada escrita a mano y
  evaluada allí (exacta, con racionales); y pruebas de forma: el resultado no contiene sumas con 0
  ni productos por 0 o por 1, y la derivada de una constante es `0`.
- **Enfoque.** El código crece de a poco: primero la derivada sin simplificar (que pasa la `PP` y
  falla las de forma), después los constructores.
- **Diagramas.** DOT del árbol de una derivada antes y después de simplificar.

### 10.5 Leer las notaciones posfija e infija (2 h 10)

- **Supone.** 4.6 (`posfija`, la infija con paréntesis de 4-6-07, las gramáticas de 4-6-08), 3.x
  (listas de caracteres, 3-5-44), 10.1 y 10.2.
- **Contenido.** 4.6 escribió el árbol como secuencia; aquí se lee la secuencia y se arma el árbol.
  La posfija se lee de izquierda a derecha con una pila, que es una lista que se pasa como argumento:
  un número se apila; un operador desapila dos árboles y apila la operación. La misma pila, con
  valores en lugar de árboles, evalúa la posfija sin armar el árbol. La prefija se lee de arriba
  hacia abajo, una función que devuelve el árbol y lo que sobra de la secuencia. La infija necesita
  precedencia y paréntesis: el algoritmo de desplazar y reducir con una tabla de acciones decide, con
  la cima de la pila y la próxima ficha, si apila o reduce. Una secuencia mal formada da el error
  `sintaxis`.
- **Ejemplos `texto`.** `10-5-posfija-con-pila` (evaluar una posfija con la pila como argumento;
  tabla de la pila paso a paso), `10-5-desplazar-y-reducir` (la tabla de acciones para `+`, `*` y
  paréntesis, y su recorrido sobre una expresión; con las actividades de las tarjetas: la pila y la
  entrada restante, a mano).
- **★.** 10-5-01 (de posfija y de prefija a árbol, con el error `sintaxis`) y 10-5-02 (de infija
  con precedencia y paréntesis a árbol, y su valor en un entorno).
- **Verificar.** `PP` de ida y vuelta: para los árboles de `cocina`, `viaje` y `obra`, leer su
  `posfija` (y su prefija, y su infija con todos los paréntesis de 4-6-07) da el mismo árbol; las
  infijas sin paréntesis respetan la precedencia (`2 + 3 * 4` es una suma); secuencias mal formadas
  (un operador de más, uno de menos, un paréntesis sin cerrar) dan `sintaxis`.
- **Enfoque.** La pila pura de 4.1 (una lista que entra y sale como argumento): ninguna mutación,
  a diferencia de la fuente.
- **Diagramas.** Tabla de la pila paso a paso para la posfija y para desplazar y reducir; DOT del
  árbol leído.

### 10.6 `lambda` y clausuras (optativa, 1 h 50)

- **Supone.** 10.1–10.3, 4.5 (programas citados como listas anidadas), 1.5 y 1.7 (`lambda`,
  alcance léxico).
- **Contenido.** El lenguaje gana `(lambda (x …) cuerpo)` y la aplicación de una expresión a otras.
  El valor de una `lambda` es una **clausura**: los parámetros, el cuerpo y el entorno donde se
  evaluó la `lambda`, como lista etiquetada `(clausura parametros cuerpo entorno)`. Aplicar una
  clausura es evaluar su cuerpo en su entorno extendido con los parámetros ligados a los argumentos;
  aplicar una primitiva es usar el procedimiento de la tabla con `apply`. El entorno guardado es lo
  que da el alcance léxico de 1.7. La misma aplicación hecha por sustitución (el modelo de 2.6)
  funciona también, y la comparación muestra por qué el entorno evita sustituir en el cuerpo. Es el
  evaluador metacircular de TSPL 12.7 sin `set!` ni `begin`, y el de *The Little Schemer*, capítulo
  10; el intérprete completo, con definiciones globales y mutación, es de la Parte III (SICP 4.1).
- **Ejemplos `texto`.** `10-6-clausuras` (el evaluador con `lambda`, clausuras y aplicación; una
  `lambda` que captura una variable del entorno y la conserva cuando ese entorno ya no está; la
  traza de una aplicación), `10-6-por-sustitucion` (la aplicación por sustitución, con los árboles
  de sintaxis como listas etiquetadas y despacho por `case`; la aridad equivocada como el error
  `cantidad-de-argumentos`).
- **★.** Ninguno (etapa optativa).
- **Verificar** (en la práctica 10-6-01 y 10-6-02). Programas chicos citados: una `lambda` aplicada,
  una `lambda` que devuelve otra (la clausura guarda su entorno), una `lambda` de varios parámetros,
  primitivas como argumento, errores (`no-es-procedimiento`, `cantidad-de-argumentos`), y una
  variable libre que se resuelve en el entorno de la `lambda` y no en el de la llamada (alcance
  léxico frente a dinámico).
- **Enfoque.** El de *The Little Schemer*: acciones por tipo de expresión, cada una una función
  chica.
- **Diagramas.** `dot cajas` de una clausura: la caja con parámetros y cuerpo y una flecha a su
  entorno; dos clausuras que comparten un entorno.

## 10.1 Variables, entorno y tabla de operadores

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 10-1-entorno | texto | El valor de una expresión con variables | HtDP2e-ej-355, TLS-lookup-in-table, CA-10.36 | ejemplos/capitulo-10/10-1-entorno.scm | 1 | El entorno como lista de asociación `((variable . valor) …)` buscado con `assq` (HtDP2e-ej-355); `valor-de-variable` y `entorno-extendido`, que agrega adelante y tapa la ligadura vieja (la tabla como lista de entradas de TLS-lookup-in-table, aquí una sola lista de pares; los marcos van a 10.6); el entorno `cocina`. El valor de una expresión con variables, con la barrera de 4.6 y `valor-de-operacion` de 4-6-valor (véase ML-5-ej8 y CA-ej-arbol-expresion, catalogados allí y mandados aquí en parte). CA-10.36 (el entorno global como pares nombre–valor) es la misma representación, citada en el texto. Compara con 4-6-06, que sustituía (véase FRSF-guia2-ej36, catalogado allí). Traza en una tabla y DOT del árbol con el entorno al lado. |
| 10-1-tabla-de-operadores | texto | Una tabla de operadores | CA-10.35 | ejemplos/capitulo-10/10-1-tabla-de-operadores.scm | 1 | La tabla `((+ . +) (- . -) (* . *) (/ . /) (^ . expt))`, armada con `list` y `cons` (los procedimientos no se pueden citar), y `operacion-de` como búsqueda en ella en lugar del `case` de 5-1-09: un nombre buscado en una tabla en vez de un `cond` largo (CA-10.35). Agregar un operador es agregar una fila. |
| 10-1-01 | ★ | El valor en un entorno | ML-5.43, ML-5.42 | ejercicios/capitulo-10/10-1-01-valor-en-un-entorno.scm | 1 | F1. `valor-en expresion entorno`: el evaluador de MacLennan con contexto (ML-5.42 lo pide como condicional, ML-5.43 en Scheme), con la barrera de 4.6 y `valor-de-variable` y `entorno-extendido` de `10-1-entorno`, dados. El enunciado dice que toda variable está en el entorno (los errores son de 10.2). Pruebas sobre `cocina`, `viaje` y `obra` (solo en `;;; pruebas`): una constante sola, una variable sola, variables repetidas y anidadas, y una ligadura que tapa otra. |
| 10-1-02 | ★ | La tabla como argumento | CA-10.11 | ejercicios/capitulo-10/10-1-02-tabla-como-argumento.scm | 2 | F1 y F18. `valor-con-tabla expresion entorno tabla`: el evaluador de 10-1-01 con la tabla de operadores como argumento; `tabla-ampliada`, la tabla con `max`, `min` y `promedio` (de dos números) agregados, como ampliar la tabla de primitivas con las preferidas (CA-10.11). Pruebas: las de 10-1-01 con la tabla básica, las nuevas con la ampliada (Verificar mira primero que cada valor de la tabla sea un procedimiento), y un operador que solo existe en una tabla de `obra` definida en las pruebas. |
| 10-1-03 | práctica | La traza del valor en un entorno | ML-5.44 | ejercicios/capitulo-10/10-1-03-traza-en-un-entorno.scm | 1 | `predecir`, propio sobre ML-5.44: con `valor-en` y `viaje` en el contexto, el argumento y el resultado de cada llamada sobre una expresión con identificadores, escritos como filas de la sesión (como 4-6-02); una fila con una variable tapada. |
| 10-1-04 | práctica | Sustituir antes o buscar después | HtDP2e-ej-354, ML-10.18 | ejercicios/capitulo-10/10-1-04-sustituir-o-buscar.scm | 2 | F1 y `PP`. HtDP2e-ej-354: evaluar sustituyendo primero todas las variables desde el entorno (con `expresion-sustituida` de 4-6-06, dada) y después con `valor` de 4-6-valor; las pruebas comparan con `valor-en` de 10-1-01 sobre los tres entornos. ML-10.18: la misma evaluación como reglas de reescritura de un paso con contexto, sobre la forma de 4-6-11 (véase, catalogado allí); `clasificar` qué regla se aplica en cada paso. |
| 10-1-05 | práctica | Nombres predefinidos | CA-10.12 | ejercicios/capitulo-10/10-1-05-nombres-predefinidos.scm | 2 | F1. Un entorno inicial con constantes que la expresión puede usar sin definirlas (`docena`, `media`, `pi` como racional aproximado) y operadores que Scheme no trae (`hipotenusa` de catetos enteros cuadrados perfectos, `porcentaje`), puestos en la tabla (CA-10.12); `entorno-con-predefinidos`, que extiende el del usuario sin taparlo. Pruebas con un entorno del usuario que redefine `docena`. |

## 10.2 Los errores como símbolos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 10-2-errores | texto | Un error es un valor | TSPL-3.5-ej6, PLLC-ej-errores-que-abortan | ejemplos/capitulo-10/10-2-errores.scm | 2 | La calculadora prefija de TSPL 3.5 con operadores como símbolos, en versión pura: la fuente sale con una continuación de error y `set!`; aquí el error es un símbolo devuelto (`operador-desconocido`, `expresion-mal-formada`, `division-por-cero`, `variable-no-definida`), `error?` es `symbol?`, y cada caso devuelve tal cual el error de una subexpresión: el error descarta su contexto (PLLC-ej-errores-que-abortan, sin la notación de ISWIM). La división protegida. Traza de un error que sube desde una hoja. Lleva el recuadro Haskell/ML del capítulo (`Either`). Retoma 4-1-numero-o-error. |
| 10-2-01 | ★ | Analizar y evaluar, o dar el error | HtDP2e-ej-351 | ejercicios/capitulo-10/10-2-01-analizar-y-evaluar.scm | 2 | F1. HtDP2e-ej-351 con entorno: `expresion?`, el analizador de una S-expresión cualquiera (números, variables, operaciones de dos operandos cuyo operador está en la tabla), y `valor-o-error`, que da el valor o el símbolo del primer error, de izquierda a derecha (el enunciado fija el orden). Con `valor-con-tabla` de 10-1-02, dada. Pruebas: un caso por símbolo y por lugar (primer operando, segundo, anidado), datos que no son expresiones (`"hola"`, `#t`, `(+ 1)`, `(+ 1 2 3)`, `()`), y expresiones correctas de los tres entornos. Los errores se prueban con `probar` contra el símbolo, nunca con `probar-error`. |
| 10-2-02 | práctica | Las pruebas del analizador | HtDP2e-ej-349, HtDP2e-ej-350 | ejercicios/capitulo-10/10-2-02-pruebas-del-analizador.scm | 2 | F11 y `clasificar`. HtDP2e-ej-349: escribir `casos-del-analizador`, una lista de `(dato resultado-esperado)` que la solución de 10-2-01 pasa y que cinco versiones con un error sembrado (una rama de menos en cada una) fallan. HtDP2e-ej-350: una tabla `clasificar` con frases sobre en qué se aparta el analizador de la receta de diseño (sus casos no salen de una definición de datos sino de cualquier dato), «verdadera» o «falsa». |
| 10-2-03 | práctica | Más operadores y el menos unario | TSPL-3.5.4 | ejercicios/capitulo-10/10-2-03-menos-unario.scm | 2 | F1. TSPL-3.5.4 sobre la versión pura de 10-2-errores: el menos unario `(- e)`, que convive con la resta por la cantidad de operandos, y operadores de un operando en la tabla (`abs`, `cuadrado`); la aridad equivocada da `expresion-mal-formada`. Pruebas con la tabla de 10-1-02 ampliada. |
| 10-2-04 | práctica | Palabras en la calculadora | 61A-H5.11 | ejercicios/capitulo-10/10-2-04-palabras.scm | 2 | F1. 61A-H5.11 sin el bucle lector: las palabras como datos, escritas como cadenas (los símbolos ya son variables y errores), que se evalúan a sí mismas; operaciones sobre palabras en la tabla (`junta`, que es `string-append`, `largo`); una operación sobre un tipo equivocado da `no-es-numero` o `no-es-palabra`. La solución dice por qué la fuente puede usar símbolos y aquí no. |

## 10.3 El si y los booleanos

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 10-3-si | texto | Un lenguaje con si, números y booleanos | TAPL-3.2-terminos, TAPL-3.5-atascado | ejemplos/capitulo-10/10-3-si.scm | 2 | El lenguaje de TAPL 3 (booleanos, `si`, sucesor, predecesor y prueba de cero) ampliado a los números de Scheme, las comparaciones `<` y `=` y los conectivos `y`, `o`, `no`; sus expresiones definidas por una gramática y reconocidas por `expresion?` (TAPL-3.2-terminos, sin las reglas de inferencia ni los niveles, que van a la práctica). El `si` evalúa la condición y una sola rama: una rama con error que no se elige no da error. Una suma con un booleano no tiene regla: es el término atascado de TAPL-3.5-atascado, aquí el error `no-es-numero`; una condición que no es booleana, `no-es-booleano`. Mermaid de flujo: operador frente a `si`. |
| 10-3-paso-a-paso | texto | El mismo evaluador, paso a paso | TAPL-3.5-evaluacion, TAPL-4.2-eval, PLLC-ej-funcion-de-evaluacion | ejemplos/capitulo-10/10-3-paso-a-paso.scm | 2 | `paso` reescribe una expresión una vez (el operando de más a la izquierda que no es un valor, o la operación si los dos lo son, o el `si` con su condición ya evaluada) y devuelve `#f` cuando no hay regla; `evaluar` repite pasos hasta un valor o un atascamiento. Es el modelo de sustitución de 2.6 como programa (TAPL-3.5-evaluacion: un paso, determinismo, valor y forma normal; TAPL-4.2-eval: `eval1` y `eval`, de OCaml a R5RS, con `cond` sobre la forma de la lista y `#f` en lugar de la excepción). La sucesión de expresiones de un ejemplo, en una tabla. PLLC-ej-funcion-de-evaluacion: el valor que alcanza la reducción es el que da la función de evaluación (el contexto con un agujero se nombra en una nota). No supone el capítulo 6. |
| 10-3-01 | ★ | El si, las comparaciones y los conectivos | — | ejercicios/capitulo-10/10-3-01-si-y-conectivos.scm | 2 | F1, propio. `valor-o-error` de 10-2-01 (dada) ampliada con `(si c a b)`, `<`, `=`, `y`, `o` y `no`: `si` evalúa una rama; `y` y `o` evalúan el segundo operando solo si hace falta; `no-es-booleano` para una condición o un conectivo que recibe otra cosa. Pruebas: ramas no elegidas con error (no deben dar error), conectivos con un segundo operando erróneo que no hace falta, condiciones no booleanas, comparaciones anidadas en `viaje` y `obra`. |
| 10-3-02 | práctica | ¿Cuántas expresiones hay de cada tamaño? | TAPL-3.2.4 | ejercicios/capitulo-10/10-3-02-cuantas-expresiones.scm | 2 | F1. TAPL-3.2.4 con el lenguaje de TAPL 3 sin números de Scheme (`verdadero`, `falso`, `cero`, sucesor, predecesor, ¿es cero?, `si`): `expresiones-de-nivel n`, la lista de todas las expresiones que se arman en n niveles (los de nivel 0 son las tres constantes), con `map` y `mapeo-aplanado` de 5.x; `;;; escribir` cuántas hay en el nivel 1 y en el 2; la cuenta del nivel 3 se pide como número y Verificar la compara con `(length (expresiones-de-nivel 3))`, calculada en las pruebas. |
| 10-3-03 | práctica | paso y evaluar | TAPL-3.5.10, TAPL-4.2.1 | ejercicios/capitulo-10/10-3-03-paso-y-evaluar.scm | 2 | F1 y `PP`. Escribir `paso` y `evaluar` para el lenguaje de 10-3-si (TAPL-3.5.10: la evaluación de varios pasos como repetición del paso). TAPL-4.2.1: `paso` devuelve `#f` cuando no hay regla, y `evaluar` es recursiva de cola (Formato 17, que Verificar no ve: lo dice la solución); en Scheme de la Parte I no hay excepciones. `evaluar-con-pasos` devuelve también la lista de expresiones intermedias. Pruebas contra `valor-o-error` de 10-3-01 en los tres entornos sin variables. |
| 10-3-04 | práctica | Gran paso y pequeño paso | TAPL-3.5.17, TAPL-4.2.2 | ejercicios/capitulo-10/10-3-04-gran-paso.scm | 3 | F1 y `PP`. TAPL-4.2.2: el evaluador de gran paso (cada regla da directamente el valor de una expresión a partir del de sus partes) escrito aparte; TAPL-3.5.17, solo la parte programable: las pruebas comparan los dos evaluadores sobre todas las expresiones de `expresiones-de-nivel 2` (10-3-02, en las pruebas), atascadas incluidas. La demostración de la equivalencia queda fuera, nombrada en la solución. |
| 10-3-05 | práctica | El si aritmético | CA-10.37 | ejercicios/capitulo-10/10-3-05-si-aritmetico.scm | 2 | F1. CA-10.37 sobre este evaluador: `(signo e si-negativo si-cero si-positivo)` evalúa e y después una sola de las tres ramas; su caso en `expresion?` y en `valor-o-error`; `no-es-numero` si e no es un número. Retoma el «if aritmético» de Fortran que nombra la fuente, en una nota (véase 1-6-03). |

## 10.4 Derivación simbólica con simplificación

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 10-4-derivada | texto | La derivada como expresión | L9-ej9, L9-ej12, V-3B | ejemplos/capitulo-10/10-4-derivada.scm | 2 | Las reglas de la derivada de constantes, variables y sumas, escritas como especificación (L9-ej9, en prefija como 4.6) y después como `derivada` con un `cond` y la barrera de 4.6; la cita de 1.4 al servicio de construir expresiones (V-3B, sin el video). El resultado sin simplificar de un ejemplo, correcto e ilegible, y la crítica de la versión que mira la representación directamente en lugar de usar selectores (L9-ej12). Datos propios. |
| 10-4-simplificar | texto | Constructores que simplifican | L9-ej14 | ejemplos/capitulo-10/10-4-simplificar.scm | 2 | `suma-de` simplifica al construir (0 neutro, dos constantes se suman) sin tocar `derivada` (L9-ej14); la misma derivada del ejemplo anterior, ahora legible. El producto, que es el ★, queda nombrado. DOT del árbol antes y después. |
| 10-4-01 | ★ | La derivada de sumas, productos y potencias | L9-ej11, L9-ej13, 6037-P1-5, 6037-P1-6, 6037-P1-7, 6037-P1-8, PY-sp18-hw09.derive | ejercicios/capitulo-10/10-4-01-derivada.scm | 2 | F1 y `PP`. `derivada expresion variable`: la de una variable (6037-P1-5) y el despacho por la forma de la expresión (6037-P1-6, L9-ej13 con `cond` y la barrera), suma (6037-P1-7) y producto (6037-P1-8; L9-ej11 lo deja de ejercicio), y la potencia de exponente constante con `^` (PY-sp18-hw09.derive: `make-exp`/`derive-exp`); `producto-de` y `potencia-de` que simplifican, como `suma-de` de 10-4-simplificar (dada). Pruebas por propiedad: la derivada de expresiones de `viaje` y `obra` respecto de varias variables, evaluada con `valor-en` de 10-1-01 (en las pruebas) en tres entornos, da lo mismo que la derivada escrita a mano evaluada allí (exacto, con racionales); pruebas de forma: ninguna suma con 0 ni producto por 0 o por 1 en el resultado, y la derivada de una constante es `0`. Del Python de CS61A y del Scheme de 6.037, datos propios. |
| 10-4-02 | práctica | Sumas y productos de muchos términos | 6037-P1-9, RFSE-ej-derivada | ejercicios/capitulo-10/10-4-02-muchos-terminos.scm | 2 | F1. Expresiones `(+ e1 e2 …)` y `(* e1 e2 …)` de cualquier cantidad de operandos (SICP 2.57, que 6037-P1-9 propone como opcional): la derivada de la suma con `map` sobre los operandos (RFSE-ej-derivada la escribe con `maplist` y funciones anónimas: aquí `map` y `lambda`), la del producto por la regla generalizada, y más pruebas sobre los casos de 10-4-01 (6037-P1-9). La barrera de 4.6 se generaliza con `operandos`. |
| 10-4-03 | práctica | La regla de la cadena | — | ejercicios/capitulo-10/10-4-03-regla-de-la-cadena.scm | 3 | F1 y `PP`, propio. La potencia de exponente constante sobre una expresión cualquiera (`(^ e n)` con e compuesta) y el cociente `/`, con la regla de la cadena; la simplificación junta las constantes de un producto. Pruebas por propiedad como en 10-4-01. |
| 10-4-04 | práctica | Derivar como reescritura | ML-10.50 | ejercicios/capitulo-10/10-4-04-derivar-como-reescritura.scm | 3 | F1. ML-10.50: la derivación como reglas de reescritura de un paso sobre árboles (la forma de 4-6-11, véase), con las simplificaciones obvias como reglas más; `derivada-reescrita` aplica reglas hasta que ninguna aplica. Las pruebas comparan su valor, en varios entornos, con el de 10-4-01. |
| 10-4-05 | práctica | La integral de una expresión | FRSF-guia2-ej43 | ejercicios/capitulo-10/10-4-05-integral.scm | 3 | F1. De la Guía 2 de FRSF, con expresiones propias: la integral definida aproximada de una expresión en una variable entre dos límites, por la regla de los trapecios con n intervalos, evaluando con `valor-en` de 10-1-01; la expresión la genera una gramática chica dada (polinomios de grado a lo sumo 3), y para ellos la integral exacta se calcula también simbólicamente (la primitiva de un polinomio), para comparar. `probar-aprox` con tolerancia fijada. |
| 10-4-06 | práctica | Simplificar una expresión entera | — | ejercicios/capitulo-10/10-4-06-simplificar.scm | 2 | F1, propio. `simplificada`, una pasada aparte que recorre un árbol cualquiera de 4.6 y aplica las simplificaciones de los constructores de abajo hacia arriba (neutros, absorbentes, constantes que se operan); comparar con simplificar al construir. Pruebas de forma y `PP` de valor con `valor-en`. Véase el polinomio de 4-6-06 (FRSF-guia2-ej36, catalogado allí). |

## 10.5 Leer las notaciones posfija e infija

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 10-5-posfija-con-pila | texto | Evaluar una posfija con una pila | ML-5.47 | ejemplos/capitulo-10/10-5-posfija-con-pila.scm | 2 | La posfija de 4-6-posfija leída de izquierda a derecha: un número se apila, un operador desapila dos valores y apila el resultado; la pila es una lista que entra como argumento y sale como resultado, sin mutación (ML-5.47, solo la evaluación directa; armar el árbol es el ★ 10-5-01). Tabla de la pila paso a paso. Una secuencia que deja dos valores en la pila, o que pide desapilar de una vacía, da `sintaxis`. |
| 10-5-desplazar-y-reducir | texto | Desplazar y reducir | CA-ej-shift-reduce-evaluate, CA-13.2, CA-13.5 | ejemplos/capitulo-10/10-5-desplazar-y-reducir.scm | 3 | El evaluador de infijas con precedencia de CA 13 en versión pura: la tabla de acciones (desplazar, reducir, aceptar, error) se consulta con la cima de la pila, el elemento de abajo y la próxima ficha; cada paso recibe la pila y la entrada y devuelve las nuevas (la fuente usa `push!` y `pop!`); el error es el símbolo `sintaxis`. Las fichas son una lista: números, los símbolos de los operadores, `abre`, `cierra` y `$` al final. Las dos actividades de las tarjetas (CA-13.2 sin paréntesis, CA-13.5 con un par), como recuadros `::: actividad` con una tabla de pila y entrada para completar a mano. |
| 10-5-01 | ★ | De posfija y de prefija a árbol | ML-5.45, ML-5.46 | ejercicios/capitulo-10/10-5-01-posfija-y-prefija-a-arbol.scm | 2 | F1 y `PP`. `arbol-de-posfija` (ML-5.45: la pila simulada con una lista, que ahora guarda árboles) y `arbol-de-prefija` (ML-5.46: una función auxiliar que devuelve el par árbol y resto de la secuencia), con la barrera de 4.6; `sintaxis` para secuencias mal formadas. `PP` de ida y vuelta: para los árboles de `cocina`, `viaje` y `obra`, `(arbol-de-posfija (posfija a))` es `a` (`posfija` de 4-6-posfija y `prefija` de 4-6-07, en las pruebas). Pruebas fijas: un número solo, un operador de más, uno de menos, una secuencia vacía. |
| 10-5-02 | ★ | De infija a árbol, con precedencia | ML-5.48, PY-sp21-ep08.infix | ejercicios/capitulo-10/10-5-02-infija-a-arbol.scm | 3 | F1 y `PP`. `arbol-de-infija`: ML-5.48, el algoritmo de precedencia con una pila de operadores y una de operandos como listas, sobre secuencias con `+`, `-`, `*`, `/` y paréntesis escritos con los caracteres `#\(` y `#\)` de 4-6-07; agrupación a izquierda. Y `valor-de-infija secuencia entorno`, que lee y evalúa con `valor-o-error` de 10.2, con variables (PY-sp21-ep08.infix, que usa el `eval` de Python para las variables: aquí, el entorno). `PP`: la infija con todos los paréntesis de 4-6-07 da el árbol de partida; las infijas sin paréntesis respetan la precedencia (`(2 + 3 * 4)` es una suma); `sintaxis` para un paréntesis sin cerrar o dos operadores seguidos. |
| 10-5-03 | práctica | De la cadena a las fichas | CA-ej-tokenize, DP-4.1-8 | ejercicios/capitulo-10/10-5-03-fichas.scm | 2 | F1. CA-ej-tokenize: `fichas`, de una cadena (como lista de caracteres, 3-5-44) a la lista de fichas de `10-5-desplazar-y-reducir`: los dígitos seguidos forman un número, los operadores pasan a símbolos, los paréntesis a `abre` y `cierra`, los espacios se descartan, y `$` cierra la lista; un carácter ilegal da `sintaxis` (la fuente llama a `error`). DP-4.1-8 (parte B, dif. 3): `dato-leido`, que reconoce de una lista de caracteres un número, un booleano (`#t`, `#f`) o un símbolo, como lo haría el lector (la versión pura de la lectura). |
| 10-5-04 | práctica | Corregir una calculadora infija | CS3-sp01-mt2-P3a, CS3-sp01-mt2-P3b | ejercicios/capitulo-10/10-5-04-corregir-calculadora.scm | 2 | F7 y F1. Una calculadora infija de sumas y productos con precedencia, dada con dos errores (de Common Lisp a Scheme, oraciones como listas, código propio): parte A, el caso de solo sumas que falla (CS3-sp01-mt2-P3a): dar una entrada que la versión dada calcula mal y corregirla; parte B, la entrada con productos que no termina (CS3-sp01-mt2-P3b): una fila `predecir` con `no-termina` y la corrección. Las pruebas de la corrección corren sobre las infijas de 10-5-02. |
| 10-5-05 | práctica | La tabla de acciones | CA-13.1, CA-13.3, CA-13.4, CA-13.8 | ejercicios/capitulo-10/10-5-05-tabla-de-acciones.scm | 2 | `clasificar` y `escribir`, con la tabla de `10-5-desplazar-y-reducir` en el contexto. CA-13.1 y CA-13.3: para cada caso de error de la tabla (sin y con paréntesis), una expresión mal formada que llega a él: fila `escribir` cuyo valor (la acción que da la tabla en ese punto) debe ser `error`; CA-13.4: tres regularidades de la tabla extendida, como frases «verdadera»/«falsa»; CA-13.8: la altura máxima de la pila con ocho paréntesis anidados y sin paréntesis, como filas `predecir` sobre una versión de la evaluación que devuelve la altura máxima. |
| 10-5-06 | práctica | El factorial posfijo | CA-13.28 | ejercicios/capitulo-10/10-5-06-factorial-posfijo.scm | 3 | F1. CA-13.28: agregar a la tabla de acciones el operador posfijo `!`, con una fila y una columna nuevas, detectando los errores lo antes posible; la tabla se pasa como argumento, así que el evaluador no cambia. Pruebas con `!` junto a `+`, `*` y paréntesis, y con `!` mal puesto (`sintaxis`). |
| 10-5-07 | práctica | Posfija a árbol por reescritura | ML-10.14 | ejercicios/capitulo-10/10-5-07-posfija-por-reescritura.scm | 3 | F1. ML-10.14: la lectura de la posfija como un cálculo de reescritura (una regla reemplaza «árbol árbol operador» por el árbol de la operación, en la secuencia misma), aplicada hasta que no hay regla; con la forma de 4-6-11 (véase). Las pruebas comparan con `arbol-de-posfija` de 10-5-01. |

## 10.6 `lambda` y clausuras (optativa)

| id | rol | título | fuentes | archivo | dif. | notas |
|---|---|---|---|---|---|---|
| 10-6-clausuras | texto | lambda, clausuras y aplicación | TSPL-12.7-ej1, TLS-lambda, TLS-apply-closure, RFSE-ej-apply-eval | ejemplos/capitulo-10/10-6-clausuras.scm | 3 | El intérprete de las formas núcleo de TSPL 12.7 en versión pura: sin `set!` (la fuente lo interpreta con `set-cdr!`), cuerpos de una sola expresión, sin `call/cc`; cita, `lambda`, `si` y aplicación, con el entorno como lista de asociación y las primitivas de la tabla de 10.1 aplicadas con `apply`. La acción de `lambda` arma la clausura `(clausura parametros cuerpo entorno)` con sus selectores (TLS-lambda); aplicar una clausura extiende su entorno con los parámetros y evalúa el cuerpo, seguido paso a paso en un ejemplo (TLS-apply-closure). La función universal de McCarthy (RFSE-ej-apply-eval: despacho por la primera palabra, `evcon`, `evlis`), nombrada como el origen de la idea. Una `lambda` que captura una variable y la conserva; `dot cajas` de dos clausuras que comparten un entorno. |
| 10-6-por-sustitucion | texto | La aplicación por sustitución | CA-ej-micro-scheme-ast, CA-ej-make-procedure | ejemplos/capitulo-10/10-6-por-sustitucion.scm | 3 | El evaluador de Micro-Scheme de CA 10 en versión de la Parte I: los árboles de sintaxis como listas etiquetadas (`nombre`, `constante`, `condicional`, `abstraccion`, `aplicacion`) con despacho por `case`, en lugar de objetos que responden mensajes; evaluar y sustituir un valor por un nombre (CA-ej-micro-scheme-ast). La abstracción se convierte en un procedimiento de Scheme que recibe sus argumentos como lista y los sustituye uno por uno, con `cantidad-de-argumentos` si sobran o faltan (CA-ej-make-procedure, con el parámetro con punto de 1-5-aridad-variable, véase). Comparación con `10-6-clausuras`: el mismo valor, y por qué el entorno evita sustituir en el cuerpo. |
| 10-6-01 | práctica | Una acción por tipo de expresión | TLS-expression-to-action, TLS-value-meaning, TLS-const, TLS-identifier | ejercicios/capitulo-10/10-6-01-acciones.scm | 2 | F1. Línea principal de la etapa (con 10-6-02). Como *The Little Schemer*, capítulo 10, con la tabla de 10.1 en lugar de primitivas etiquetadas: `accion-de`, que elige la acción por el tipo de expresión (una función para átomos y otra para listas; TLS-expression-to-action); `significado` de una expresión en un entorno y `valor` en el entorno vacío (TLS-value-meaning); la acción de las constantes y de la cita (TLS-const); la de los identificadores, que busca en el entorno y da `variable-no-definida` (TLS-identifier: la fuente falla a propósito con la tabla inicial; aquí, el símbolo del error de 10.2). Es la práctica sugerida de la etapa, con 10-6-02. |
| 10-6-02 | práctica | Aplicar primitivas y clausuras | TLS-evlis, TLS-apply | ejercicios/capitulo-10/10-6-02-aplicar.scm | 2 | F1 y `PP`. `valores-de-argumentos` (TLS-evlis: la lista de argumentos se evalúa antes de aplicar, y por qué) y `aplicado`, que distingue una primitiva (un procedimiento de la tabla, con `apply`) de una clausura (TLS-apply); con 10-6-01 y la acción de `lambda` de `10-6-clausuras`, dadas. Pruebas: una `lambda` aplicada, una `lambda` que devuelve otra, varios parámetros, una primitiva como argumento, `no-es-procedimiento`, `cantidad-de-argumentos`, y una variable libre resuelta en el entorno de la `lambda` y no en el de la llamada (alcance léxico, 1.7). |
| 10-6-03 | práctica | El cond en el evaluador | TLS-evcon | ejercicios/capitulo-10/10-6-03-cond.scm | 2 | F1. TLS-evcon: evaluar las cláusulas de un `cond` en orden, con `else` como caso propio (no se busca en el entorno); `no-es-booleano` si una prueba da otra cosa que un booleano (el lenguaje del proyecto es más estricto que Scheme: lo dice el enunciado). Por qué una función que no pregunta `null?` no rompe el primer mandamiento, en la solución. |
| 10-6-04 | práctica | Predecir programas como datos | TLS-10.13-10.24, RFSE-ej-traza-apply, CA-10.10, CA-10.32 | ejercicios/capitulo-10/10-6-04-predecir-programas.scm | 1 | `predecir` y `clasificar`, con el evaluador de 10-6-02 en el contexto. TLS-10.13-10.24: el `valor` de expresiones citadas (una primitiva aplicada, un `cond`, una `lambda`, que da una clausura, su aplicación, un identificador sin valor, que da `variable-no-definida`); las de TLS «sin respuesta» son aquí ese error. RFSE-ej-traza-apply y CA-10.10: las llamadas a `significado` y `aplicado` sobre una aplicación chica de una `lambda` con un `si` en el cuerpo, como filas de la sesión. CA-10.32: en el árbol de `((lambda (x) x) (si (< 2 3) 7 (/ 1 0)))` (datos propios), `clasificar` cada subárbol en «se evalúa» o «no se evalúa». |
| 10-6-05 | práctica | De la S-expresión al árbol de sintaxis | CA-ej-micro-scheme-parse, CA-ej-ebnf-micro-scheme, CA-ej-micro-scheme-syntax-ok, CA-10.7, CA-10.8, CA-10.9, CA-10.22 | ejercicios/capitulo-10/10-6-05-arbol-de-sintaxis.scm | 3 | F1 y `clasificar`. La gramática de Micro-Scheme en EBNF, con la notación de 4-6-08 (CA-ej-ebnf-micro-scheme); `sintaxis-valida?`, guiado por la gramática, con una lista de pares patrón–acción y recursión mutua (CA-ej-micro-scheme-syntax-ok); `analizada`, la misma lista de patrones con acciones que arman el árbol etiquetado de `10-6-por-sustitucion` o dan `sintaxis` (CA-ej-micro-scheme-parse); `reconstruida`, la vuelta del árbol a la S-expresión, con una constante que no es número, cadena ni booleano escrita como cita (CA-10.22). Tabla `clasificar` de las preguntas: por qué termina la recursión mutua (CA-10.7), qué pasa con `()` (CA-10.8), por qué la acción de `lambda` no analiza los parámetros (CA-10.9). `PP`: `(reconstruida (analizada s))` es `s` para las expresiones válidas. |
| 10-6-06 | práctica | Extender el lenguaje | CA-10.15, CA-10.16, CA-10.17, CA-10.18, CA-10.38 | ejercicios/capitulo-10/10-6-06-extender-el-lenguaje.scm | 2 | F1. Formas nuevas para el evaluador de 10-6-02, cada una con su caso en el análisis y en la evaluación: `let` (CA-10.15; véase 61A-H6.6, del capítulo 9), `(con x = E calcula C)` (CA-10.16, en castellano), `y` con cortocircuito como otra forma de Scheme (CA-10.17), una forma propia que Scheme no tiene, `(a-menos-que c e1 e2)` (CA-10.18, fijada por el enunciado para poder probarla), y `(separar E en a y d en C)`, que liga el `car` y el `cdr` de un par (CA-10.38; `no-es-par` si E no da un par). |
| 10-6-07 | práctica | Cuando el operador no es un procedimiento | CA-10.33 | ejercicios/capitulo-10/10-6-07-operador-no-procedimiento.scm | 2 | F1 y `clasificar`. CA-10.33: una variante del evaluador en la que una «aplicación» cuyo operador no da un procedimiento devuelve la lista de los valores (`(1 2 3)` vale `(1 2 3)`), frente a la de 10-6-02, que da `no-es-procedimiento`; una tabla `clasificar` con argumentos a favor y en contra («a favor», «en contra»). |
| 10-6-08 | práctica | Un programa con definiciones | HtDP1e-ext-11, CA-ej-mini-scheme-entorno, CA-10.20, CA-10.21 | ejercicios/capitulo-10/10-6-08-programa-con-definiciones.scm | 3 | F1. Un programa es una lista de definiciones de funciones seguida de una expresión. Parte A (HtDP1e-ext-11): aplicar una función definida por sustitución en su cuerpo. Parte B (CA-ej-mini-scheme-entorno, versión pura): el ciclo lector como función de la lista de entradas a la lista de respuestas, que pasa el entorno global como argumento y lo extiende con cada `define`, sin mutación; cada procedimiento recibe el entorno global al aplicarse, y así puede ser recursivo; el entorno inicial con todas las primitivas de la tabla (CA-10.20, `variable-no-definida` para lo demás) y el adaptador de primitivas con parámetro con punto (CA-10.21). Pruebas con un factorial y un `largo` recursivos. La versión con entornos y marcos de SICP 4.1 es de la Parte III. |

## Fuera del capítulo 10

Nueve ids salen del capítulo, todos a la Parte III (los bancos dicen `III` desde el 15/12/2026). Ocho son la salida explicativa de Mini-Scheme de
*Concrete Abstractions*: una herramienta para mirar el proceso de un evaluador con definiciones
globales (niveles de subproblema, sangrías, flechas dibujadas con caracteres), que en la Parte I
sería, sobre todo, un programa de formato de texto con la traza devuelta como lista de líneas, en
siete ítems. Su lugar natural es junto al evaluador con entornos de SICP 4.1 y el evaluador de
control explícito de SICP 5.4, donde los subproblemas y la recursión de cola del evaluador son el
tema. El noveno pide el combinador Y, del capítulo 6, que este capítulo no supone.

| fuente | motivo | destino |
|---|---|---|
| CA-ej-mini-scheme-traza, CA-10.24, CA-10.26, CA-10.27, CA-10.28, CA-10.29, CA-10.30 | La salida explicativa de Mini-Scheme: reconstruir cada paso, llevar el nivel de subproblema, sangrar, marcar los problemas equivalentes (la continuación del mismo problema en el cuerpo y en la rama de un condicional), mostrar la primitiva y sus argumentos, y otras mejoras. Con efectos en la fuente (impresión); su versión pura es formatear una traza como lista de líneas. `CA-10.22` (reconstruir la expresión del árbol), que no depende de la traza, queda en 10-6-05 | Parte III (con el evaluador de SICP 4.1 y el de control explícito de 5.4: subproblemas y recursión de cola del evaluador) |
| CA-10.23 | Pregunta de diseño: cómo concentrar en un solo lugar el conocimiento de la forma de las expresiones, repartido entre el analizador y la reconstrucción. Supone la traza de arriba y el análisis sintáctico separado de la ejecución | Parte III (SICP 4.1.7, separar el análisis de la ejecución) |
| TLS-10.94-10.100 | Por qué el intérprete no necesita `define` (basta Y, de la 6.7) y por qué no se puede escribir una función que decida si `value` termina: el capítulo 10 no supone nada del capítulo 6, y la indecidibilidad es una pregunta sobre evaluadores | Parte III (junto a SICP 4.15, la parada, y 4.21, Y en el evaluador) |

## Correcciones a los bancos

Aplicadas el 15 de diciembre de 2026.

- `concrete-abstractions.md`: `CA-ej-mini-scheme-traza`, `CA-10.23`, `CA-10.24` y `CA-10.26` a
  `CA-10.30` tienen ubicación `I 10`; proponer `III` (ver «Fuera»). Si se cambia, `make catalogo` los
  deja de exigir al capítulo 10, y la fila «Fuera» puede quedar como registro. **Aplicado (15/12/2026):** los ocho dicen `III` (con SICP 4.1 y 5.4; `CA-10.23`, SICP 4.1.7), y las cifras del banco bajan el proyecto 10 de 42 a 34; la fila «Fuera» queda como registro.
- `little-schemer.md`, `TLS-10.94-10.100`: ubicación `I 10`; proponer `III` por la misma razón. **Aplicado (15/12/2026):** dice `III` (con SICP 4.15 y 4.21); proyecto 10, 12 → 11.
- `concrete-abstractions.md`, `CA-ej-micro-scheme-syntax-ok`: «duplicado de `HtDP2e-ej-351` [?]»
  no es un duplicado (uno verifica la sintaxis de Micro-Scheme; el otro analiza y evalúa una
  expresión aritmética): proponer «afín a». Lo mismo con `CA-10.15` frente a `61A-H6.6` (el `let`
  de dos evaluadores distintos, uno en el capítulo 10 y otro en el 9). **Aplicado (15/12/2026)** en las dos filas.
- `calculo-lambda-tutoriales.md`, `TAPL-3.5-evaluacion` y `TAPL-4.2-eval`: «duplicado de
  `61A-L6.1a`» (la traza de `scheme-1`, en 6-5-regla-beta) es una afinidad, no un duplicado. **Aplicado (15/12/2026).**
- `berkeley-cs61a-cs3.md`, `PY-sp21-ep08.infix`: la columna de efectos dice «usa `eval` para
  variables»; agregar «en el curso, un entorno». **Aplicado (15/12/2026).**
- `cursos-anteriores.md`, sección 5.E: las fuentes `HtDP2e-ej-345`–`355` son en parte de la 4.6
  (`345`–`348`, en 4-6-arboles-de-expresion y 4-6-valor) y en parte de aquí (`349`–`355`; `352` y
  `353` están en 4-6-06). Precisarlo. **Aplicado (15/12/2026)**, en la sección 5.E: `345`–`348` en 4.6, `352` y `353` en 4-6-06, el resto en el capítulo 10.

## Cambios propuestos al plan

Aplicados el 15 de diciembre de 2026 en `plan/parte-1.md` (los valores por omisión, en «Decisiones pendientes de confirmar», Capítulos 7 a 10).

1. **Tabla «Capítulos 7 a 10», fila del 10.** Etapas: 10.1 variables, entorno y tabla de operadores;
   10.2 los errores como símbolos; 10.3 el `si` y los booleanos (con la evaluación paso a paso como
   lectura); 10.4 derivación simbólica; 10.5 leer las notaciones posfija e infija; 10.6 optativa,
   `lambda` y clausuras. La optativa suma a `TSPL-12.7-ej1` el intérprete del capítulo 10 de *The
   Little Schemer* y el Micro-Scheme de *Concrete Abstractions*, y supone además 1.5, 1.7 y 4.5. **Aplicado (15/12/2026)**, en la fila del 10 (las fuentes de la optativa; «Supone» agrega «nada del capítulo 6 (1.5, 1.7 y 4.5 para lo opcional)») y en la lista «Etapas».
2. **Errores como símbolos** (a «Decisiones pendientes de confirmar», capítulo 10): un error es un
   símbolo y los valores del lenguaje son números, booleanos y (en 10.6) clausuras etiquetadas, así
   que `error?` es `symbol?`; por eso las palabras de 61A-H5.11 son cadenas. Los errores se prueban
   con `probar` contra el símbolo, nunca con `probar-error`. **Aplicado (15/12/2026)**, en «Decisiones», «Proyectos» (no solo como valor por omisión: la viñeta de pendientes del capítulo 10 lo remite allí).
3. **Parte III** (sección 6 de `cursos-anteriores.md`, propuesto): recibe la salida explicativa de
   Mini-Scheme (`CA-ej-mini-scheme-traza`, `CA-10.23`, `CA-10.24`, `CA-10.26`–`10.30`) y
   `TLS-10.94-10.100`, junto al evaluador de SICP 4.1 y las preguntas 4.15 y 4.21. **Aplicado (15/12/2026)**, en `cursos-anteriores.md`, sección 6, Parte III, «Evaluadores», y en el párrafo de «Capítulos 7 a 10».
4. **Temas que se retoman** (al cerrar el capítulo): la evaluación paso a paso de 10.3 es la
   reducción de 6.5 vista sobre otro lenguaje; las clausuras de 10.6 vuelven en el evaluador con
   entornos de la Parte III; la sustitución de `10-6-por-sustitucion` es el reductor del capítulo 9. **Aplicado (15/12/2026)**, al final de la etapa del 10 en la lista «Etapas», para el cierre del capítulo.
5. **Comunes a los cuatro proyectos** (presupuesto, roles, `PP`, etapas encadenadas): los mismos que
   propone el borrador del capítulo 7. **Aplicado (15/12/2026)**, una sola vez, en «Decisiones», «Proyectos».
