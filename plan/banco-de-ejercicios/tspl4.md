# Banco de ejercicios: Dybvig, *The Scheme Programming Language*, 4.ª edición

Relevamiento de los capítulos 2, 3 y 12 de *The Scheme Programming Language* (TSPL4), de R. Kent
Dybvig (4.ª edición, MIT Press, 2009), en su edición web <https://www.scheme.com/tspl4/>. La
**3.ª edición** (2003, anterior a R6RS) es **bibliografía obligatoria** de Paradigmas de Programación
en UTN FRSF ([utn-paradigmas-programa.md](../utn-paradigmas-programa.md)); la 4.ª es la que está en
línea y la que se relevó. Se inventarían **todos** los ejercicios de esos tres capítulos, los ejemplos
de los capítulos 2 y 3 que sirven para el curso y los once programas del capítulo 12. La copia local
de trabajo está en `libros/dybvig-tspl4/` (ignorada por git, ver `libros/README.md`).

Convenciones:

- **[verificado]**: el dato se leyó en la copia local de la edición web, en noviembre de 2026.
  **[sin verificar]**: dato deducido o no comprobado en el entorno de ejecución del curso.
- Las descripciones son **redacción propia**; ningún enunciado ni respuesta del libro se copia. Los
  nombres de procedimientos se conservan solo para identificar el ítem.
- Los enlaces van a la página del capítulo con el ancla original del sitio: `start.html` (cap. 2),
  `further.html` (cap. 3) y `examples.html` (cap. 12). Los ejercicios del cap. 12 casi no tienen
  ancla propia (solo 12.1.2 y 12.5.2): sus filas enlazan la sección.

## 1. Enfoque del libro

- **Una introducción al lenguaje, no a la programación.** El prefacio se dirige a quien ya programa.
  El cap. 2 recorre el REPL, expresiones simples, la regla de evaluación, `let`, `lambda`,
  definiciones, condicionales, recursión simple y, al final, asignación (2.9). El cap. 3 sigue con
  extensión sintáctica (`syntax-rules`), más recursión (`letrec`, `let` con nombre, llamadas de cola),
  continuaciones, CPS, definiciones internas y bibliotecas. El cap. 12 trae once programas extendidos,
  cada uno con ejercicios "más difíciles" que los de los capítulos 2 y 3 [verificado].
- **Ocho secciones sin asignación.** `set!` aparece recién en 2.9, después de toda la recursión
  simple, y el propio libro reescribe la fórmula cuadrática sin `set!` para mostrar que la versión con
  `let` es más clara (TSPL-2.9-ej2). Es el mismo argumento de la Parte I, y el ejemplo sirve de
  contraejemplo en 2.1.
- **Valores, no salidas.** Los ejemplos muestran el valor con `⇒`, la misma notación `E ⇒ v` del curso.
  Las trazas de llamadas con sangría (`length`, `fib`, `factor`) son el modelo de las trazas de 3.7.
- **Ejercicios y respuestas** [verificado]: 35 en el cap. 2, 26 en el cap. 3 y 50 en el cap. 12, en
  total **111**. El apéndice "Answers to Selected Exercises" responde **60**: todos los de los
  capítulos 2 y 3 salvo 3.3.5, y ninguno del cap. 12. En el inventario, la columna **tipo** dice
  `ejercicio (resp.)` cuando hay respuesta (<https://www.scheme.com/tspl4/answers.html>).

### 1.1 Dialecto y portabilidad a R5RS

TSPL4 sigue R6RS. Al portar a la Parte I [verificado en el código de los capítulos 2, 3 y 12]:

- **Corchetes** en las ligaduras de `let` y en las cláusulas de `cond` y `case`: R6RS los acepta como
  paréntesis; en R5RS se escriben paréntesis.
- **`assertion-violation`** y las excepciones de R6RS: en la Parte I se devuelve `#f` o un valor
  centinela.
- **Bibliotecas** (`library`, `import`, `export`): R5RS no las tiene; la Parte I usa definiciones
  sueltas y bloques autocontenidos.
- `div` pasa a `quotient`; `let-values` a `call-with-values`; `letrec*` a las definiciones internas
  de R5RS (con semántica de `letrec`); `define-record-type`, tablas hash, `list-sort` y `syntax-case`
  son de R6RS. Los números complejos son optativos en R5RS.
- **Nombres**: muchos ejercicios redefinen primitivas (`list`, `length`, `list-ref`, `list-tail`,
  `append`, `make-list`, `list?`, `even?`, `odd?`). El curso les da nombres en castellano (`longitud`,
  `n-esimo`, `concatenar`) para no pisar las primitivas del entorno, como pide el plan.

## 2. Licencia

| Material | Licencia o aviso | Fuente | Consecuencia |
|---|---|---|---|
| Edición web completa (texto, código, ejercicios, respuestas) | Pie de cada página: "Copyright © 2009 The MIT Press. Electronically reproduced by permission."; las ilustraciones, © 2009 Jean-Pierre Hébert | <https://www.scheme.com/tspl4/> [verificado] | **Sin licencia abierta: todos los derechos reservados.** Se enlaza, no se copia. Los enunciados se escriben de cero, con otros nombres y datos cuando conviene, y se cita el origen ("Basado en TSPL4, ejercicio 2.8.3"). Las soluciones del curso son propias: las respuestas del libro no se reproducen |
| Copia local en Markdown | La misma; `libros/README.md` y `libros/dybvig-tspl4/README.md` la declaran de uso personal | `libros/dybvig-tspl4/README.md` [verificado] | Nunca se publica en el sitio |

Las **ideas** (un intérprete metacircular, una calculadora de expresiones, un contador de
frecuencias) no son objeto de derecho de autor; los ejercicios del curso que sigan de cerca un
enunciado de TSPL4 lo citan igual.

## 3. Inventario completo

Una fila por ejercicio, por ejemplo del texto o por programa del cap. 12, agrupadas por **ubicación
propuesta**. Prefijos de `id`:

- `TSPL-2.8.3`: ejercicio 2.8.3 del libro.
- `TSPL-2.4-ej1`: primer ejemplo de la sección 2.4, numerado en orden de aparición.
- `TSPL-12.7-ej1`: el programa de la sección 12.7.

Columnas: **tipo** es ejemplo, ejercicio (con `(resp.)` si el libro trae la respuesta) o programa;
**dif.** de 1 a 3; **efectos** dice qué efecto o rasgo fuera de R5RS usa el ítem y cómo se vuelve puro
("no" = ya es puro); **duplicado de** remite a L-99 (`Pnn`), a SICP (`SICP 1.42`, `SICP §2.2.1`) o a
otro inventario de esta carpeta: `TYS-…` de [fixnum-days.md](fixnum-days.md), `L12-ej1`, `P0-2`,
`FT98-…`, `FA02-…` de [mit-6001.md](mit-6001.md), `61A-…`, `PY-…` de
[berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md), `UCO13-…`, `CHI-…` de
[cursos-en-castellano.md](cursos-en-castellano.md), `HtDP2e-…`, `C211-…`, `C311-…` de
[htdp-indiana.md](htdp-indiana.md); `[?]` marca una equivalencia dudosa. **ubicación** es la sección
de la Parte I (`I 1.3`), con `(versión pura)` si se reescribe sin efectos o `(contraejemplo)` si va
como bloque no ejecutable; o bien la parte y la unidad (`II`, `III (macros)`, `IV u5`, según la
secuencia de la Parte IV de [bibliografia.md](../bibliografia.md)), o `fuera: <razón>`.

### Parte I, capítulo 1 — Arranque rápido (67)

#### 1.1 El intérprete

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.1-ej1 | Primeras interacciones con el REPL: dos cadenas, un entero, un racional, un decimal, el valor del nombre `+`, una suma, un producto y una lista citada | REPL, valores | ejemplo | 1 | no | L1-ej3 | I 1.1 | [ver](https://www.scheme.com/tspl4/start.html#./start:s1) |

#### 1.2 Datos simples

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.2-ej1 | Números que el REPL devuelve tal cual: entero grande, racional, decimal y complejo | números | ejemplo | 1 | no (los complejos son optativos en R5RS) | TYS-2.1.2-ej1 | I 1.2 | [ver](https://www.scheme.com/tspl4/start.html#./start:s5) |
| TSPL-2.2-ej2 | Las cuatro operaciones en notación prefija, mezclando exactos e inexactos, y aplicaciones anidadas: Scheme como calculadora | aritmética | ejemplo | 1 | no | TYS-2.1.2-ej6 | I 1.2 | [ver](https://www.scheme.com/tspl4/start.html#./start:s11) |
| TSPL-2.2.1 | Pasar a notación prefija cuatro fórmulas con fracciones, decimales y negativos, y evaluarlas | notación prefija | ejercicio (resp.) | 1 | no | SICP 1.2 | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#g7) |
| TSPL-2.2.2 | Experimentar con `+`, `-`, `*` y `/` para deducir qué clase de número devuelven según la de sus argumentos (exactitud) | exactitud | ejercicio (resp.) | 1 | no | — | I 1.2 | [ver](https://www.scheme.com/tspl4/start.html#g8) |

#### 1.3 Datos compuestos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.1-ej2 | Adelanto de `car`, `cdr` y `cons` sobre listas citadas, para practicar antes de la explicación | listas | ejemplo | 1 | no | TYS-2.2.3-ej3 | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#g5) |
| TSPL-2.2-ej5 | `car`, `cdr` y `cons` sobre listas planas y anidadas; agregar un elemento al frente | listas | ejemplo | 1 | no | L5-ej10 | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#./start:s20) |
| TSPL-2.2-ej6 | Pares, listas propias e impropias, notación con punto y `list` con cualquier cantidad de argumentos | pares | ejemplo | 1 | no | TYS-2.2.3-ej8 | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#./start:s27) |
| TSPL-2.2.4 | Hallar las composiciones de `car` y `cdr` que extraen cada símbolo de una lista de dos listas | `car`/`cdr` | ejercicio (resp.) | 1 | no | TYS-2.2.3-ej6 | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#g10) |
| TSPL-2.2.5 | Escribir una expresión que construya la estructura de un diagrama de cajas y punteros | pares | ejercicio (resp.) | 1 | no | FT98-PS2-T1 | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#g11) |
| TSPL-2.2.6 | Dibujar la estructura que construye una expresión con pares con punto y listas anidadas | pares | ejercicio (resp.) | 2 | no | FT98-Q1-1 | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#g12) |
| TSPL-2.2.7 | Enumerar todas las composiciones de `car` y `cdr` que no fallan sobre una lista de dos listas | `car`/`cdr` | ejercicio (resp.) | 2 | no | — | I 1.3 | [ver](https://www.scheme.com/tspl4/start.html#g13) |

#### 1.4 Formas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.2-ej3 | Por qué hace falta `quote` para que una lista sea dato y no aplicación; la abreviatura `'` | `quote` | ejemplo | 1 | no | L9-ej7 | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#./start:s13) |
| TSPL-2.2-ej4 | Un símbolo citado frente a una variable; citar números y cadenas no cambia su valor | símbolos, `quote` | ejemplo | 1 | no | TYS-2.1.4-ej2 | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#./start:s18) |
| TSPL-2.2.3 | Predecir y comprobar quince expresiones con `cons`, `list`, citas anidadas, el `car` de una cita y un operador sacado de una lista | `quote`, listas | ejercicio (resp.) | 1 | no | P0-2 [?] | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#g9) |
| TSPL-2.2.8 | Explicar con palabras propias cómo se evalúa una expresión, y si la explicación cubre un operador obtenido con `car` | regla de evaluación | ejercicio (resp.) | 2 | no | — | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#g14) |
| TSPL-2.3-ej1 | Regla de evaluación de una aplicación (operador y argumentos primero, después aplicar), en qué difiere `quote`, y que el orden de los argumentos no está fijado | regla de evaluación | ejemplo | 1 | no | SICP §1.1.3 | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#g15) |
| TSPL-2.3.1 | Escribir los pasos para evaluar una aplicación cuyo operador sale de una lista de procedimientos | regla de evaluación | ejercicio (resp.) | 1 | no | — | I 1.4 | [ver](https://www.scheme.com/tspl4/start.html#g16) |

#### 1.5 Procedimientos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.1-ej3 | `square` definido con `define` y `lambda`, aplicado a un entero, un negativo, un decimal y un racional | procedimientos | ejemplo | 1 | no | TYS-3.1-ej3 | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s2) |
| TSPL-2.1-ej4 | `reciprocal`: 1/n, o una cadena de aviso si n es cero; se guarda en un archivo, se carga con `load` y se compone consigo mismo | procedimientos, `if` | ejemplo | 1 | sí (`load`): el bloque trae la definición | TYS-1-ej3 [?] | I 1.6 (versión pura) | [ver](https://www.scheme.com/tspl4/start.html#./start:s4) |
| TSPL-2.5-ej1 | `lambda` crea un procedimiento; aplicarlo directamente a un argumento | `lambda` | ejemplo | 1 | no | TYS-3.1-ej2 | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s60) |
| TSPL-2.5-ej2 | `double` ligado con `let` y usado tres veces; `double-cons`; `double-any` recibe el procedimiento como argumento | procedimientos como argumentos | ejemplo | 1 | no | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s65) |
| TSPL-2.5-ej5 | Parámetros formales como lista propia, como una sola variable o como lista impropia: cantidad variable de argumentos | aridad variable | ejemplo | 1 | no | TYS-3.1.2-ej1 | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s70) |
| TSPL-2.5.1 | Predecir el valor de cuatro aplicaciones con parámetros fijos, una sola variable y lista impropia | aridad variable | ejercicio (resp.) | 1 | no | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#g22) |
| TSPL-2.5.2 | Definir `list` con lo visto hasta ahí | aridad variable | ejercicio (resp.) | 1 | no | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#g23) |
| TSPL-2.6-ej1 | `define` en el nivel superior: `double-any` usado como si fuera primitiva, una cadena con nombre, una definición sombreada por `let` | `define` | ejemplo | 1 | no | TYS-2.1.4-ej7 | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s79) |
| TSPL-2.6-ej2 | Definir con lo ya visto `list`, `cadr` y `cddr` | `define` | ejemplo | 1 | no (en el curso, con nombres propios para no pisar primitivas) | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#defn:list) |
| TSPL-2.6-ej3 | Forma abreviada de `define`, sin `lambda`, para parámetros fijos, una sola variable y lista impropia | `define` | ejemplo | 1 | no | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s85) |
| TSPL-2.6-ej5 | Una variable sin definir da error, pero dentro de una `lambda` se acepta hasta que se aplica (referencias hacia adelante) | errores, definiciones | ejemplo | 1 | no | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s89) |
| TSPL-2.6.1 | Predecir qué pasa al aplicar `double-any` a sí mismo dos veces | aplicación | ejercicio (resp.) | 2 | no | — | I 1.5 | [ver](https://www.scheme.com/tspl4/start.html#g26) |

#### 1.6 Condicionales

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.7-ej1 | `abs` con `if` y cinco variantes equivalentes; la última elige el operador con `if` | `if` | ejemplo | 1 | no | TYS-2.1.2-ej9 [?] | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s98) |
| TSPL-2.7-ej2 | Por qué `if` es forma especial y no procedimiento: `reciprocal` no debe evaluar la división cuando n es cero | formas especiales | ejemplo | 1 | no | SICP 1.6 [?] | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s102) |
| TSPL-2.7-ej3 | Qué cuenta como verdadero y como falso; `not`, y `or` devuelve el valor de la última subexpresión evaluada | veracidad | ejemplo | 1 | no | TYS-4.4-ej2 | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s106) |
| TSPL-2.7-ej4 | `reciprocal` con `and`: `#f` si n es cero | `and` | ejemplo | 1 | no | TYS-4.4-ej1 | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s109) |
| TSPL-2.7-ej5 | Predicados: `null?`, y un `cdr` al estilo de Common Lisp que no falla con la lista vacía | predicados | ejemplo | 1 | no | — | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s114) |
| TSPL-2.7-ej7 | Predicados de tipo (`pair?`, `symbol?`, `number?`, `string?`) y un `reciprocal` que valida su argumento y devuelve una cadena de aviso | predicados de tipo | ejemplo | 1 | no | — | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s117) |
| TSPL-2.7-ej8 | `reciprocal` que señala el error con `assertion-violation` en lugar de devolver una cadena | errores | ejemplo | 1 | sí (excepción de R6RS): devolver `#f` | — | I 1.6 (versión pura) | [ver](https://www.scheme.com/tspl4/start.html#./start:s123) |
| TSPL-2.7-ej9 | `sign` con dos `if` anidados y con `cond`, con `else` y sin él | `cond` | ejemplo | 1 | no | TYS-4.2-ej2 | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s124) |
| TSPL-2.7-ej10 | Impuesto por tramos con `cond`, donde importa el orden de las cláusulas | `cond` | ejemplo | 1 | no | HtDP2e-ej-58 [?] | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s124) |
| TSPL-2.7.1 | Definir `atom?`: verdadero si el argumento no es un par | predicados | ejercicio (resp.) | 1 | no | — | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#g30) |
| TSPL-2.7.2 | Con `length`, definir `shorter`, que devuelve la más corta de dos listas, o la primera si empatan | `if`, listas | ejercicio (resp.) | 1 | no | — | I 1.6 | [ver](https://www.scheme.com/tspl4/start.html#g31) |
| TSPL-3.1.1 | Expandir a formas núcleo un `let` cuyo cuerpo es un `and` con `memv` | desazucarado | ejercicio (resp.) | 2 | no | — | I 1.7 (sin macros: reescribir a mano con `lambda` e `if`) | [ver](https://www.scheme.com/tspl4/further.html#g51) |
| TSPL-3.1.2 | Expandir a formas núcleo un `or` de dos expresiones | desazucarado | ejercicio (resp.) | 2 | no | — | I 1.7 (sin macros: reescribir a mano con `let` e `if`) | [ver](https://www.scheme.com/tspl4/further.html#g52) |
| TSPL-3.5-ej7 | `case` traducido a `cond` con `memv` | `case` | ejemplo | 1 | no | TYS-4.3-ej1 | I 1.6 | [ver](https://www.scheme.com/tspl4/further.html#./further:h5) |

#### 1.7 Variables léxicas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.4-ej1 | `let` con una y con dos variables; forma general y cuerpo | `let` | ejemplo | 1 | no | TYS-5.1-ej1 | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#./start:s50) |
| TSPL-2.4-ej2 | `let` para no repetir una subexpresión común; corchetes en lugar de paréntesis en las ligaduras | `let` | ejemplo | 1 | no (corchetes de R6RS: en R5RS, paréntesis) | — | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#./start:s53) |
| TSPL-2.4-ej3 | Una variable de `let` en posición de operador; ligar `+` a la multiplicación solo dentro del cuerpo | ámbito léxico | ejemplo | 1 | no | TYS-5.1-ej5 | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#./start:s53) |
| TSPL-2.4-ej4 | `let` anidados, sombreado de una variable y cómo evitarlo renombrando | sombreado | ejemplo | 1 | no | — | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#./start:s54) |
| TSPL-2.4.1 | Reescribir dos expresiones con `let` para nombrar las subexpresiones repetidas, sin simplificar el álgebra | `let` | ejercicio (resp.) | 1 | no | — | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#g18) |
| TSPL-2.4.2 | Calcular el valor de un `let` anidado que sombrea `x` y explicar cómo se obtuvo | sombreado | ejercicio (resp.) | 1 | no | — | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#g19) |
| TSPL-2.4.3 | Renombrar las variables de dos expresiones con `let` anidados para que ninguna quede sombreada, conservando el valor | sombreado | ejercicio (resp.) | 2 | no | — | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#g20) |
| TSPL-2.5-ej3 | Variables libres y clausuras: un procedimiento conserva la ligadura de `x` vigente al crearse, aunque se aplique dentro de otra | ámbito léxico | ejemplo | 2 | no | — | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#./start:s67) |
| TSPL-2.5-ej4 | `let` como aplicación directa de una `lambda`: la equivalencia entre las dos formas | `let` y `lambda` | ejemplo | 1 | no | SICP §1.3.2 | I 1.7 | [ver](https://www.scheme.com/tspl4/start.html#./start:s69) |
| TSPL-3.5-ej1 | Definiciones internas: un `define` dentro de un `let` sombrea al global solo en ese cuerpo | definiciones internas | ejemplo | 1 | no | — | I 1.7 | [ver](https://www.scheme.com/tspl4/further.html#./further:s80) |

#### 1.8 Primera recursión

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8-ej1 | Un procedimiento sin argumentos que se llama a sí mismo y no termina: hace falta un caso base | recursión | ejemplo | 1 | no (no termina: se corta con Detener) | — | I 1.8 | [ver](https://www.scheme.com/tspl4/start.html#./start:s133) |
| TSPL-2.8-ej2 | `length` recursivo, con caso base y paso, y la traza de las llamadas con sangría | recursión sobre listas | ejemplo | 1 | no | P04 | I 1.8 | [ver](https://www.scheme.com/tspl4/start.html#defn:simplelength) |
| TSPL-2.8-ej3 | `list-copy`: reconstruir una lista con `cons` | recursión sobre listas | ejemplo | 1 | no | — | I 1.8 | [ver](https://www.scheme.com/tspl4/start.html#./start:s140) |
| TSPL-2.8-ej7 | `abs-all` recursivo y con `map`; `map` con una `lambda` y con dos listas | `map` | ejemplo | 1 | no | TYS-6.4-ej3 | I 1.8 | [ver](https://www.scheme.com/tspl4/start.html#./start:s146) |
| TSPL-2.8.6 | Definir `odd?` y `even?`, cada uno en términos del otro (recursión mutua) | recursión mutua | ejercicio (resp.) | 1 | no | TYS-6-ej2 | I 1.8 | [ver](https://www.scheme.com/tspl4/start.html#g38) |
| TSPL-3.2-ej2 | `letrec` para la suma recursiva y para `even?` y `odd?` mutuamente recursivos | `letrec` | ejemplo | 1 | no | TYS-6.1-ej2 | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#./further:s35) |
| TSPL-3.2-ej3 | Restricción de `letrec`: cada valor tiene que poder calcularse sin usar variables todavía no ligadas | `letrec` | ejemplo | 2 | no | — | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#./further:s38) |
| TSPL-3.2-ej5 | `let` con nombre: sintaxis y traducción a `letrec` | `let` con nombre | ejemplo | 1 | no | TYS-6.2-ej2 | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#./further:s41) |
| TSPL-3.2-ej7 | Factorial recursivo y factorial iterativo con acumulador, los dos con `let` con nombre | acumuladores | ejemplo | 1 | no | TYS-6-ej1 | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#./further:s46) |
| TSPL-3.2.2 | Reescribir `factor` con `letrec` en lugar de `let` con nombre y elegir una versión | `letrec` | ejercicio (resp.) | 1 | no | — | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#g57) |
| TSPL-3.2.3 | Decidir si un `letrec` con `even?` y `odd?` puede pasarse a `let` con nombre, y hacerlo si se puede | `let` con nombre | ejercicio (resp.) | 2 | no | TYS-6.1-ej2 [?] | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#g58) |
| TSPL-3.5-ej2 | `even?` y `odd?` como definiciones internas mutuamente recursivas | definiciones internas | ejemplo | 1 | no | TYS-6-ej2 | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#./further:s82) |
| TSPL-3.5-ej3 | Equivalencia entre definiciones internas y `letrec*` | definiciones internas | ejemplo | 2 | no (`letrec*` es de R6RS; en R5RS, `letrec`) | — | I 1.8 | [ver](https://www.scheme.com/tspl4/further.html#./further:s85) |

### Parte I, capítulo 2 — Funciones y transparencia referencial (3)

#### 2.1 Expresiones y sentencias

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.9-ej2 | Fórmula cuadrática escrita con variables inicializadas en cero y cinco `set!`, y reescrita con dos `let` sin asignación | sentencias frente a expresiones | ejemplo | 1 | sí (`set!`): la primera versión es el contraejemplo; la segunda ya es pura | L12-ej1 [?] | I 2.1 (contraejemplo) | [ver](https://www.scheme.com/tspl4/start.html#./start:s166) |

#### 2.3 Transparencia referencial

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.9-ej1 | `set!` sobre una variable global y sobre una local: la misma expresión vale distinto antes y después | asignación | ejemplo | 1 | sí (`set!`): contraejemplo no ejecutable | TYS-5-ej2 | I 2.3 (contraejemplo) | [ver](https://www.scheme.com/tspl4/start.html#./start:s163) |
| TSPL-2.9-ej4 | `count` devuelve 0, 1, 2…: la misma llamada sin argumentos da valores distintos; después el contador queda oculto en un `let` | estado local | ejemplo | 1 | sí (`set!`): contraejemplo no ejecutable | TYS-5-ej4 | I 2.3 (contraejemplo) | [ver](https://www.scheme.com/tspl4/start.html#./start:s167) |

### Parte I, capítulo 3 — Secuencias, conjuntos y funciones finitas (25)

#### 3.1 Listas como secuencias

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.9.8 | Definir `list?` (lista propia): primero sin ciclos, después detectando ciclos con la liebre y la tortuga | listas propias | ejercicio (resp.) | 2 | la detección de ciclos necesita listas cíclicas (`set-cdr!`) | — | I 3.1 (versión pura: solo listas impropias; los ciclos, en II) | [ver](https://www.scheme.com/tspl4/start.html#g48) |

#### 3.2 Seleccionar elementos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8-ej4 | `memv`, con dos casos base: devuelve la cola que empieza en el elemento, o `#f` | pertenencia | ejemplo | 1 | no | — | I 3.2 | [ver](https://www.scheme.com/tspl4/start.html#./start:s141) |
| TSPL-2.8.4 | Definir `list-ref` y `list-tail`: el n-ésimo elemento y la n-ésima cola, contando desde 0 | seleccionar | ejercicio (resp.) | 1 | no | P03 | I 3.2 | [ver](https://www.scheme.com/tspl4/start.html#g36) |

#### 3.3 Concatenar

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8.2 | Definir `append` de dos argumentos y explicar qué pasa si se invierte el orden en la llamada recursiva | concatenar | ejercicio (resp.) | 1 | no | UCO13-P4-E9 | I 3.3 | [ver](https://www.scheme.com/tspl4/start.html#g34) |

#### 3.4 Reducir

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.6.1 | Que el promedio ignore las notas `x` y no falle si todas lo son | promedio | ejercicio (resp.) | 1 | no | — | I 3.4 (versión pura, sin biblioteca) | [ver](https://www.scheme.com/tspl4/further.html#g85) |
| TSPL-12.1.2 | Hacer que `matrix?` verifique que las filas sean vectores del mismo largo y con números | validación | ejercicio | 2 | no (solo lee vectores) | — | I 3.4 | [ver](https://www.scheme.com/tspl4/examples.html#g154) |

#### 3.5 Transformar elemento a elemento

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8-ej5 | `remv`, con dos casos recursivos: quita todas las apariciones de un elemento | quitar elementos | ejemplo | 1 | no | — | I 3.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s143) |
| TSPL-12.4.2 | Aceptar apóstrofos dentro de una palabra al separarlas | separar palabras | ejercicio | 2 | sí (lee de un puerto): separar una lista de caracteres | — | I 3.5 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h4) |

#### 3.6 Generar y comparar

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.7-ej6 | `eqv?` sobre símbolos, booleanos, números, cadenas y pares: dos pares construidos por separado no son `eqv?` | igualdad | ejemplo | 1 | no | L9-ej6 | I 3.6 | [ver](https://www.scheme.com/tspl4/start.html#./start:s116) |
| TSPL-2.8.3 | Definir `make-list`: una lista de n copias de un objeto, con recursión sobre el natural n | generar listas | ejercicio (resp.) | 1 | no | PY-fa19-hw09.replicate | I 3.6 | [ver](https://www.scheme.com/tspl4/start.html#g35) |
| TSPL-2.8.5 | Escribir `shorter` sin `length`, con un auxiliar recursivo que recorre las dos listas a la vez | dos listas | ejercicio (resp.) | 2 | no | — | I 3.6 | [ver](https://www.scheme.com/tspl4/start.html#g37) |
| TSPL-12.5.1 | Imprimir enteros y racionales exactos sin `number->string` | dígitos | ejercicio | 2 | sí (escribe en un puerto): devolver la cadena | P95 [?] | I 3.6 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h5) |

#### 3.7 Rendimiento y recursión de cola

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.2-ej6 | Posición de cola: en cuatro `lambda`, qué llamadas están en posición de cola y cuáles no | recursión de cola | ejemplo | 2 | no | SICP §1.2.1 | I 3.7 | [ver](https://www.scheme.com/tspl4/further.html#./further:s43) |
| TSPL-3.2-ej8 | Fibonacci doblemente recursivo frente a iterativo, con la traza de ambos para n = 5 | procesos | ejemplo | 2 | no | L4-ej5 | I 3.7 | [ver](https://www.scheme.com/tspl4/further.html#fibonacci) |
| TSPL-3.2-ej9 | `factor` (factores primos) con una llamada recursiva en posición de cola y otra no; una traza muestra la diferencia | recursión mixta | ejemplo | 2 | no | P35 | I 3.7 | [ver](https://www.scheme.com/tspl4/further.html#./further:s50) |
| TSPL-3.2.1 | Decidir cuáles de los procedimientos recursivos de la sección son de cola | recursión de cola | ejercicio (resp.) | 1 | no | — | I 3.7 | [ver](https://www.scheme.com/tspl4/further.html#g56) |
| TSPL-3.2.4 | Contar las llamadas recursivas de las dos versiones de Fibonacci para varios n y comparar | crecimiento | ejercicio (resp.) | 2 | sí (`set!` sobre un contador global): devolver la cantidad de llamadas como valor | P38 [?] | I 3.10 (versión pura) | [ver](https://www.scheme.com/tspl4/further.html#g59) |
| TSPL-3.2.7 | Mejorar `factor`: probar solo hasta la raíz, no dividir dos veces y saltear los pares después del 2 | eficiencia | ejercicio (resp.) | 2 | no | P35 | I 3.7 | [ver](https://www.scheme.com/tspl4/further.html#g62) |
| TSPL-3.3.2 | Reescribir `product` sin `call/cc`, sin hacer ninguna multiplicación si hay un cero | salida temprana | ejercicio (resp.) | 2 | no (la respuesta es una recursión pura) | C311-a6-4 | I 3.7 | [ver](https://www.scheme.com/tspl4/further.html#g71) |
| TSPL-12.2.1 | Por qué el caso de un elemento construye una lista nueva, y cuánta memoria se ahorraría devolviendo la misma cuando se puede | memoria | ejercicio | 2 | no | — | I 3.10 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h2) |
| TSPL-12.2.2 | Cuánto trabajo ahorra no copiar la primera mitad al partir la lista | eficiencia | ejercicio | 2 | no | — | I 3.10 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h2) |

#### 3.8 Conjuntos finitos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.3.3 | Un `set-cons` que mantenga el conjunto ordenado, para que la pertenencia sea más rápida | conjuntos ordenados | ejercicio | 2 | no | — | I 3.8 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h3) |

#### 3.9 Funciones finitas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.6-ej1 | Biblioteca `(grades)`: promedio de notas en letras con la macro `gpa`, y de promedio a letra con la macro de intervalos `range-case` | bibliotecas, macros | ejemplo | 2 | no (biblioteca de R6RS; `assertion-violation`) | — | I 3.9 (versión pura: procedimientos sobre una lista de letras, sin biblioteca ni macro) | [ver](https://www.scheme.com/tspl4/further.html#./further:h6) |
| TSPL-3.6.2 | Exportar `distribution`: cuántas veces aparece cada nota, como lista de pares | conteo | ejercicio (resp.) | 2 | no | FA02-P1-7 [?] | I 3.9 (versión pura, sin biblioteca ni macro) | [ver](https://www.scheme.com/tspl4/further.html#g86) |
| TSPL-3.6.3 | Imprimir en un puerto un histograma de asteriscos a partir de una distribución | salida | ejercicio (resp.) | 2 | sí (escribe en un puerto): devolver los renglones como lista de cadenas | FA02-P1-8 [?] | I 3.9 (versión pura) | [ver](https://www.scheme.com/tspl4/further.html#g87) |

### Parte I, capítulo 4 — Árboles y grafos (12)

#### 4.1 Registros y variantes

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.9.2 | Cambiar el `cond` de `make-stack` por un `case` y agregar un segundo nombre para el mensaje `empty?` | `case`, despacho | ejercicio (resp.) | 1 | sí (`set!`): pila inmutable cuyos mensajes de cambio devuelven una pila nueva | L12-ej6 | I 4.1 (versión pura) | [ver](https://www.scheme.com/tspl4/start.html#g42) |
| TSPL-2.9.3 | Agregar a la pila los mensajes `ref` (el i-ésimo desde el tope) y `set!` (reemplazarlo) | despacho, `list-ref` | ejercicio (resp.) | 2 | sí (`set-car!`): el reemplazo devuelve una pila nueva | — | I 4.1 (versión pura) | [ver](https://www.scheme.com/tspl4/start.html#g43) |
| TSPL-12.1.4 | Suma y resta genéricas, y un despacho por tipo reutilizable (procedimiento o forma sintáctica) | despacho por tipo | ejercicio | 2 | no | SICP §2.4.3 [?] | I 4.1 (versión pura sobre listas anidadas; la variante con macro, en III) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h1) |

#### 4.3 Árboles binarios de búsqueda

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.4-ej1 | Frecuencia de palabras de un archivo, traducida casi literalmente de C: leer palabras, insertarlas en un árbol binario de búsqueda con contador e imprimir el recorrido en orden | árbol de búsqueda | programa | 3 | sí (archivos; registros mutables): las palabras van como lista de cadenas en el código y cada inserción devuelve un árbol nuevo | CHI-T11-1 | I 4.3 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s23) |
| TSPL-12.4.1 | Comparar las palabras sin distinguir mayúsculas | cadenas | ejercicio | 1 | no (sobre la versión pura) | — | I 4.3 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h4) |
| TSPL-12.4.5 | Insertar en el árbol sin los modificadores de los campos izquierdo y derecho | árbol de búsqueda | ejercicio | 2 | no (es la versión pura) | — | I 4.3 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h4) |

#### 4.5 Listas anidadas como árboles

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8-ej6 | `tree-copy`: recursión sobre el `car` y sobre el `cdr` de un árbol de pares | árboles de pares | ejemplo | 2 | no | — | I 4.5 | [ver](https://www.scheme.com/tspl4/start.html#./start:s144) |
| TSPL-2.8.1 | Describir qué cambia si se invierten los argumentos de `cons` en `tree-copy` | árboles de pares | ejercicio (resp.) | 1 | no | — | I 4.5 | [ver](https://www.scheme.com/tspl4/start.html#g33) |
| TSPL-12.5.2 | `object->string`: la representación impresa de un dato, como cadena | dato a cadena | ejercicio | 2 | sí (búfer interno): recorrer el dato y armar la cadena | P67 [?] | I 4.5 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#g178) |
| TSPL-12.6.4 | `format`, que devuelve la cadena en lugar de escribirla, apoyado en `object->string` | cadenas | ejercicio | 2 | sí en el original (sobre el código de `fprintf`): armar la cadena por recursión | — | I 4.5 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h6) |

#### 4.6 Expresiones aritméticas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.5-ej6 | Calculadora de cuatro operaciones sobre expresiones prefijas con símbolos (`add`, `sub`, …) que informa expresiones u operadores inválidos con una continuación de error | evaluador de expresiones | ejemplo | 2 | sí (`set!`, `call/cc`): el error se devuelve como valor y la recursión lo propaga | L19-ej2 [?] | I 10 (versión pura) | [ver](https://www.scheme.com/tspl4/further.html#./further:h5) |
| TSPL-3.5.4 | Agregar a la calculadora el menos unario y otros operadores | evaluador de expresiones | ejercicio (resp.) | 2 | no (sobre la versión pura de TSPL-3.5-ej6) | — | I 10 | [ver](https://www.scheme.com/tspl4/further.html#g83) |

### Parte I, capítulo 5 — Funciones de orden superior (11)

#### 5.1 Funciones como valores

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8.7 | Con `map`, definir `transpose`: de una lista de pares a un par de listas | `map` | ejercicio (resp.) | 2 | no | PY-sp18-proj04.cons-all-zip | I 5.1 | [ver](https://www.scheme.com/tspl4/start.html#g39) |
| TSPL-3.4-ej2 | `car&cdr` pasa dos resultados a un procedimiento receptor (`list`, `cons`, `memv`) | procedimientos como argumentos | ejemplo | 1 | no | — | I 5.1 (puro; anticipa IV u1) | [ver](https://www.scheme.com/tspl4/further.html#./further:s73) |
| TSPL-3.4-ej3 | División entera con un procedimiento de éxito (recibe cociente y resto) y otro de fracaso (división por cero) | continuaciones de éxito y fracaso | ejemplo | 2 | no | 61A-L14.2b | I 5.1 (puro; anticipa IV u1) | [ver](https://www.scheme.com/tspl4/further.html#./further:s74) |
| TSPL-3.4.1 | Recíproco con un procedimiento de éxito y otro de fracaso, como la división entera | continuaciones de éxito y fracaso | ejercicio (resp.) | 1 | no | 61A-L14.2b | I 5.1 (puro; anticipa IV u1) | [ver](https://www.scheme.com/tspl4/further.html#g76) |

#### 5.2 Abstracción funcional

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.8-ej8 | `map1`: abstraer el `abs` de `abs-all` en un parámetro procedimiento | abstracción funcional | ejemplo | 1 | no | SICP §2.2.1 | I 5.2 | [ver](https://www.scheme.com/tspl4/start.html#defn:map1) |
| TSPL-12.1.5 | Rehacer el paquete con listas anidadas en lugar de vectores y comparar la eficiencia | matrices como listas | ejercicio | 2 | no | SICP 2.37 | I 5.6 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h1) |

#### 5.3 Secciones y currificación

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.6-ej4 | `doubler` devuelve un procedimiento; `double` y `double-cons` salen de él y conservan su `f` | procedimientos que devuelven procedimientos | ejemplo | 2 | no | — | I 5.3 | [ver](https://www.scheme.com/tspl4/start.html#./start:s87) |
| TSPL-12.2-ej1 | Ordenamiento por mezcla genérico (`sort` con un predicado) y `merge` estable de dos listas ordenadas | ordenamiento | programa | 2 | no (biblioteca de R6RS; `div` pasa a `quotient`) | C211-24-Lec22 | I 5.3 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s9) |

#### 5.4 Filtrar

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.4.3 | Descartar palabras muy frecuentes (artículos, preposiciones) para acortar la salida | filtrar | ejercicio | 1 | sí (salida): devolver la lista filtrada | — | I 5.4 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h4) |

#### 5.5 Componer y construir

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.6.2 | Escribir `compose` y redefinir `cadr` y `cddr` con él | composición | ejercicio (resp.) | 1 | no | L6-ej22 | I 5.5 | [ver](https://www.scheme.com/tspl4/start.html#g27) |
| TSPL-2.6.3 | Definir con `compose` todas las combinaciones de `car` y `cdr` de hasta cuatro niveles (`caar`, `cdar`, …) | composición | ejercicio (resp.) | 2 | no | TYS-2.2.3-ej7 [?] | I 5.5 | [ver](https://www.scheme.com/tspl4/start.html#g28) |

### Parte I, capítulo 6 — Evaluación diferida y cálculo lambda (5)

#### 6.1 Orden de evaluación

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.7.5 | Llamada por nombre: pasar los argumentos sin evaluar, envueltos en `lambda`, y evaluarlos al usarlos | orden de evaluación | ejercicio | 3 | no (sobre la versión pura de TSPL-12.7-ej1) | C311-a5-3 | I 6.2 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h7) |

#### 6.2 Evaluación diferida

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.9-ej7 | `lazy`: un procedimiento sin argumentos que calcula su valor la primera vez y después lo recuerda; se ilustra con un mensaje impreso | evaluación diferida | ejemplo | 2 | sí (`set!`, `begin`, `display`): `delay` y `force` hacen lo mismo | SICP §3.5.1 | I 6.2 (versión pura) | [ver](https://www.scheme.com/tspl4/start.html#./start:s171) |

#### 6.4 Cálculo lambda: sintaxis

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.5.3 | Listar las variables libres de seis expresiones `lambda`, incluidos los nombres de primitivas | variables libres | ejercicio (resp.) | 2 | no | C311-a2-11 | I 6.4 | [ver](https://www.scheme.com/tspl4/start.html#g24) |

#### 6.7 Recursión sin nombres

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.2-ej1 | Un `let` no alcanza para una suma recursiva; el truco de pasarse a sí misma como argumento | autoaplicación | ejemplo | 2 | no | — | I 6.7 | [ver](https://www.scheme.com/tspl4/further.html#./further:s32) |

#### 6.9 Proyecto integrador

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.7-ej1 | Intérprete metacircular de las formas núcleo (`quote`, `lambda`, `if`, `set!`, aplicación), con el entorno como lista de asociación y primitivas del anfitrión | intérprete | programa | 3 | sí (`set!` interpretado con `set-cdr!`; `begin`): sin `set!`, con cuerpos de una expresión y sin `call/cc` | L20 | I 10 (versión pura) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s46) |

### Parte II — Estado, mutación y entrada/salida (27)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-2.9-ej3 | Un `cons` que cuenta cuántas veces se lo llamó, con un contador global | asignación | ejemplo | 1 | sí (`set!`) | — | II | [ver](https://www.scheme.com/tspl4/start.html#./start:s166) |
| TSPL-2.9-ej5 | `make-counter`: cada contador creado tiene su propio estado | estado local | ejemplo | 2 | sí (`set!`) | L15-ej1 | II | [ver](https://www.scheme.com/tspl4/start.html#./start:s168) |
| TSPL-2.9-ej6 | Dos procedimientos globales que comparten una variable secreta creada en un `let` | estado compartido | ejemplo | 2 | sí (`set!`) | — | II | [ver](https://www.scheme.com/tspl4/start.html#./start:s169) |
| TSPL-2.9-ej8 | `make-stack`: una pila como objeto que responde a mensajes (`empty?`, `push!`, `top`, `pop!`) y guarda su lista con `set!` | objetos con estado | ejemplo | 2 | sí (`set!`) | L12-ej6 | II | [ver](https://www.scheme.com/tspl4/start.html#./start:s176) |
| TSPL-2.9-ej9 | `set-car!` y `set-cdr!` modifican una lista ya construida | mutación de pares | ejemplo | 1 | sí (`set-car!`, `set-cdr!`) | TYS-2.2.3-ej4 | II | [ver](https://www.scheme.com/tspl4/start.html#./start:s179) |
| TSPL-2.9-ej10 | Cola con un par de cabecera que apunta al primero y al último, más un par vacío al final; `make-queue`, `putq!`, `getq`, `delq!` | colas mutables | ejemplo | 2 | sí (`set-car!`, `set-cdr!`) | SICP §3.3.2 | II | [ver](https://www.scheme.com/tspl4/start.html#./start:s180) |
| TSPL-2.9.1 | Dar a `make-counter` un valor inicial y un incremento | estado local | ejercicio (resp.) | 1 | sí (`set!`) | — | II | [ver](https://www.scheme.com/tspl4/start.html#g41) |
| TSPL-2.9.4 | Reimplementar la pila con un vector de tamaño fijo sin cambiar su interfaz | vectores | ejercicio (resp.) | 2 | sí (`vector-set!`, `set!`) | — | II | [ver](https://www.scheme.com/tspl4/start.html#g44) |
| TSPL-2.9.5 | Agregar `emptyq?` a la cola y hacer que `getq` y `delq!` señalen un error si está vacía | colas, errores | ejercicio (resp.) | 1 | sí (mutación; excepción de R6RS) | — | II | [ver](https://www.scheme.com/tspl4/start.html#g45) |
| TSPL-2.9.6 | Rehacer la cola sin el par vacío del final y comparar las dos versiones | colas mutables | ejercicio (resp.) | 2 | sí (`set-car!`, `set-cdr!`) | — | II | [ver](https://www.scheme.com/tspl4/start.html#g46) |
| TSPL-2.9.7 | Construir una lista cíclica con `set-cdr!` y observar qué hacen el REPL, el `length` propio y el primitivo | listas cíclicas | ejercicio (resp.) | 2 | sí (`set-cdr!`) | 61A-H9.X1 [?] | II | [ver](https://www.scheme.com/tspl4/start.html#g47) |
| TSPL-3.2-ej4 | `list?` con la liebre y la tortuga, con un auxiliar en `letrec` y luego con `let` con nombre | `let` con nombre | ejemplo | 2 | no, pero solo tiene sentido con listas cíclicas, que se construyen mutando | — | II | [ver](https://www.scheme.com/tspl4/further.html#defn:list?) |
| TSPL-3.5-ej5 | Módulos: un `let` sin variables define lo interno y exporta con `set!` a variables globales | modularidad | ejemplo | 2 | sí (`set!`) | — | II | [ver](https://www.scheme.com/tspl4/further.html#./further:h5) |
| TSPL-3.5.3 | Quitar `call/cc` de la calculadora y señalar los errores con una excepción | excepciones | ejercicio (resp.) | 2 | sí (excepción de R6RS; la versión pura con errores como valores es TSPL-3.5-ej6) | — | II | [ver](https://www.scheme.com/tspl4/further.html#g82) |
| TSPL-12.1-ej1 | Multiplicación genérica `mul` de escalares, vectores y matrices (vectores de vectores), con despacho por tipo y bucles `do` | matrices | programa | 2 | sí (`vector-set!`, `do`; excepciones de R6RS) | SICP 2.37 [?] | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s1) |
| TSPL-12.1.3 | Un tipo registro para matrices que no permita crear una mal formada | registros | ejercicio | 2 | no (registros de R6RS; la Parte I representa registros con listas) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h1) |
| TSPL-12.2.3 | Versiones destructivas `sort!` y `merge!` con `set-cdr!`, comparando memoria y tiempo | mutación | ejercicio | 3 | sí (`set-cdr!`; mide tiempos) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h2) |
| TSPL-12.4.4 | Acumular los caracteres de una palabra en una cadena que crece, en lugar de una lista | cadenas | ejercicio | 2 | sí (cadena mutable o puerto de cadena) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h4) |
| TSPL-12.4.6 | Usar una tabla hash en lugar del árbol y comparar tiempos con archivos grandes | tablas hash | ejercicio | 3 | sí (tablas hash mutables; mide tiempos) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h4) |
| TSPL-12.5-ej1 | Impresora de datos de Scheme (`write` y `display`), recursiva sobre el tipo del objeto, que escribe en un puerto | impresión | programa | 2 | sí (puertos de salida, `do`) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s31) |
| TSPL-12.5.3 | Escribir con escapes hexadecimales los símbolos que no se podrían volver a leer tal cual | símbolos | ejercicio | 3 | sí (salida) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h5) |
| TSPL-12.6-ej1 | `printf` y `fprintf` con las directivas `~s`, `~a`, `~%` y `~~` | salida con formato | programa | 2 | sí (puertos de salida) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s37) |
| TSPL-12.6.1 | Validar el puerto, las directivas y la cantidad de argumentos | errores | ejercicio | 2 | sí (salida; excepciones) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h6) |
| TSPL-12.6.2 | Directivas para escribir en binario, octal y hexadecimal | salida con formato | ejercicio | 1 | sí (salida) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h6) |
| TSPL-12.6.3 | Directiva indirecta que inserta otra cadena de formato | salida con formato | ejercicio | 2 | sí (salida) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h6) |
| TSPL-12.6.5 | `format` con un puerto de cadena | puertos de cadena | ejercicio | 1 | sí (puerto de salida) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h6) |
| TSPL-12.6.6 | Ancho de campo en las directivas `~a` y `~s` | salida con formato | ejercicio | 2 | sí (salida) | — | II | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h6) |

### Parte III — Macros con `syntax-rules` (cierre de la Parte III) (13)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.1-ej1 | Formas núcleo frente a extensiones sintácticas; gramática del núcleo; `begin` como aplicación de una `lambda` sin parámetros | formas núcleo | ejemplo | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#./further:s3) |
| TSPL-3.1-ej2 | `let` definido con `define-syntax` y `syntax-rules`: patrón, plantilla y puntos suspensivos | macros | ejemplo | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#./further:s13) |
| TSPL-3.1-ej3 | `and` como macro recursiva de tres reglas, su expansión paso a paso, y una versión más corta que da un valor equivocado | macros | ejemplo | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#defn:and) |
| TSPL-3.1-ej4 | `or` como macro con una variable temporal (higiene), y una versión más corta, sutilmente incorrecta | macros, higiene | ejemplo | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#defn:or) |
| TSPL-3.1.3 | Definir `let*` con `define-syntax`, como `let` anidados | macros | ejercicio (resp.) | 2 | no | TYS-5.1-ej4 [?] | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#g53) |
| TSPL-3.1.4 | Definir `when` con `if` y `begin`, y `unless` con `when` | macros | ejercicio (resp.) | 2 | sí (`begin`; solo sirven por sus efectos) | PY-fa22-hw09.when | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#g54) |
| TSPL-3.2.5 | Extender la macro `let` para que acepte también `let` con nombre | macros | ejercicio (resp.) | 3 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#g60) |
| TSPL-3.2.6 | Explicar por qué una versión más simple de la macro `or` es incorrecta (pierde la posición de cola) | macros, recursión de cola | ejercicio (resp.) | 3 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#g61) |
| TSPL-3.5-ej4 | Una macro definida con `define-syntax` dentro de un cuerpo | macros | ejemplo | 2 | sí (`set!` dentro de la macro) | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#./further:h5) |
| TSPL-3.5.1 | Redefinir `complain` de la calculadora como macro | macros | ejercicio (resp.) | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/further.html#g80) |
| TSPL-12.3-ej1 | `set-of`: macro de conjuntos por comprensión (generadores `in`, ligaduras `is`, filtros) que se expande en `let` con nombre e `if` | macros, comprensiones | programa | 3 | no | SICP §2.2.3 [?] | III (macros) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s15) |
| TSPL-12.3.1 | `union` de cualquier cantidad de conjuntos usando solo `set-of` | conjuntos | ejercicio | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h3) |
| TSPL-12.3.2 | Por qué un `map` definido con `set-of` pierde los elementos repetidos, y cómo arreglarlo | comprensiones | ejercicio | 2 | no | — | III (macros) | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h3) |

### Parte III — Evaluadores y objetos (9)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.7.1 | Reescribir el intérprete solo con las formas que él mismo acepta, para que pueda interpretarse | autointerpretación | ejercicio | 3 | sí (necesita `set!` y cuerpos con varias expresiones) | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h7) |
| TSPL-12.7.2 | Torre de intérpretes: cuántos niveles aguanta el sistema | autointerpretación | ejercicio | 2 | no | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h7) |
| TSPL-12.7.3 | Por qué una forma más simple del caso `lambda` es incorrecta (rompe la recursión de cola) | recursión de cola | ejercicio | 3 | no | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h7) |
| TSPL-12.7.4 | Hacer más eficiente el intérprete: direcciones léxicas en lugar de búsquedas por nombre | direcciones léxicas | ejercicio | 3 | no | SICP 5.39 [?] | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h7) |
| TSPL-12.8-ej1 | `define-object` y `send-message`: objetos abstractos que responden a mensajes, con campos locales, una contraseña y estadísticas de acceso | objetos | programa | 3 | sí (`set!`; macro) | L16-ej4 [?] | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s60) |
| TSPL-12.8.1 | Definir con `define-object` la pila de 2.9 | objetos | ejercicio | 2 | sí (`set!`) | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h8) |
| TSPL-12.8.2 | Definir con `define-object` una cola | objetos | ejercicio | 2 | sí (mutación) | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h8) |
| TSPL-12.8.3 | Herencia: un tipo de objeto que toma campos y mensajes de otro | herencia | ejercicio | 3 | sí (`set!`; macro) | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h8) |
| TSPL-12.8.4 | Un sistema de objetos completo, con registros en lugar de vectores, a partir de `method` del cap. 8 | objetos | ejercicio | 3 | sí (mutación; `syntax-case`) | — | III | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h8) |

### Parte IV, unidad 1 — CPS a mano (4)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.4-ej1 | Tres procedimientos anidados pasados a estilo de paso de continuaciones: cada uno recibe lo que falta hacer con su resultado | CPS | ejemplo | 2 | no | — | IV u1 | [ver](https://www.scheme.com/tspl4/further.html#./further:s71) |
| TSPL-3.4-ej4 | `product` en CPS, con salida temprana y sin `call/cc` | CPS | ejemplo | 3 | no | C311-a6-4 | IV u1 | [ver](https://www.scheme.com/tspl4/further.html#./further:s74) |
| TSPL-3.4.2 | Pasar a CPS el factorial que guarda su continuación | CPS | ejercicio (resp.) | 3 | sí (`set!`) | — | IV u1 | [ver](https://www.scheme.com/tspl4/further.html#g77) |
| TSPL-3.4.3 | Pasar a CPS, sin `call/cc`, `reciprocals`, que abandona con un mensaje si encuentra un cero | CPS | ejercicio (resp.) | 3 | no | C311-a12-5 [?] | IV u1 | [ver](https://www.scheme.com/tspl4/further.html#g78) |

### Parte IV, unidad 5 — `call/cc`: escapes y reentrada (18)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-3.3-ej1 | Qué es una continuación; `call/cc` cuya continuación no se usa, se usa dentro del procedimiento y se usa en medio de una suma | continuaciones | ejemplo | 2 | no (`call/cc` de escape) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#./further:s62) |
| TSPL-3.3-ej2 | `product` que sale de inmediato con `call/cc` al encontrar un cero | escapes | ejemplo | 2 | no (`call/cc` de escape) | C311-a6-4 | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#defn:product-call/cc) |
| TSPL-3.3-ej3 | Una continuación que se devuelve a sí misma y vuelve a invocarse con la identidad | reentrada | ejemplo | 3 | no (`call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#./further:s63) |
| TSPL-3.3-ej4 | Factorial que guarda en una variable global la continuación del caso base, para reanudar el cálculo con otro valor | reentrada | ejemplo | 3 | sí (`set!`; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#retry) |
| TSPL-3.3-ej5 | Procesos livianos (`lwp`, `start`, `pause`) que se turnan y escriben una palabra letra por letra | corrutinas | ejemplo | 3 | sí (`set!`, `display`; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#./further:h3) |
| TSPL-3.3.1 | Con `call/cc`, sin recursión ni asignación, un bucle infinito que imprime los naturales | reentrada | ejercicio (resp.) | 3 | sí (`display`; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#g70) |
| TSPL-3.3.3 | Qué pasa si un proceso de `lwp` termina sin llamar a `pause`; escribir `quit` | corrutinas | ejercicio (resp.) | 3 | sí (`set!`; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#g72) |
| TSPL-3.3.4 | Usar en `lwp` la cola de 2.9 para no copiar la lista de procesos | corrutinas, colas | ejercicio (resp.) | 3 | sí (mutación; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#g73) |
| TSPL-3.3.5 | Diseñar e implementar una aplicación que cree procesos livianos a medida que corre | corrutinas | ejercicio | 3 | sí (`set!`; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#./further:h3) |
| TSPL-3.5.2 | Anidar las definiciones de la calculadora para no pasar la continuación de error en cada llamada | ámbito léxico | ejercicio (resp.) | 2 | no (`call/cc` de escape) | — | IV u5 | [ver](https://www.scheme.com/tspl4/further.html#g81) |
| TSPL-12.11-ej1 | Motores: cálculos con una cantidad de combustible que se interrumpen y se reanudan, construidos con `call/cc` y un temporizador simulado | motores | programa | 3 | sí (`set!`; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s82) |
| TSPL-12.11.1 | Cargar las bibliotecas de motores redefiniendo `lambda` y probar los ejemplos de la sección | motores | ejercicio | 2 | sí (bibliotecas de R6RS; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |
| TSPL-12.11.2 | Por qué no se pueden juntar en un solo `let` el valor del cálculo y la lectura del temporizador | orden de evaluación | ejercicio | 2 | sí (temporizador) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |
| TSPL-12.11.3 | Por qué tampoco sirve leer el temporizador como argumento de la llamada final | orden de evaluación | ejercicio | 2 | sí (temporizador) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |
| TSPL-12.11.4 | `engine-return`: salir de inmediato de un motor | motores | ejercicio | 3 | sí (`call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |
| TSPL-12.11.5 | Núcleo de un sistema operativo pequeño, con motores como procesos que piden servicios con `trap` | motores | ejercicio | 3 | sí (entrada del usuario; `call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |
| TSPL-12.11.6 | El mismo núcleo sin motores, con continuaciones e interrupciones del temporizador | continuaciones | ejercicio | 3 | sí (`call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |
| TSPL-12.11.7 | Motores anidados: un motor que corre otros | motores | ejercicio | 3 | sí (`call/cc` reentrante) | — | IV u5 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h11) |

### Parte IV, unidad 7 — Un Prolog en Scheme (4)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.10-ej1 | Unificación de términos con prueba de ocurrencia, en CPS con continuaciones de éxito y de fracaso; las sustituciones son procedimientos | unificación | programa | 3 | no | C311-a6-11 | IV u7 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s76) |
| TSPL-12.10.1 | Devolver la sustitución en lugar del término unificado y comprobar que da lo mismo aplicada a los dos términos | unificación | ejercicio | 2 | no | — | IV u7 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h10) |
| TSPL-12.10.2 | Otra representación de la sustitución que la aplique en una sola pasada | sustituciones | ejercicio | 3 | no | — | IV u7 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h10) |
| TSPL-12.10.3 | Extender la unificación en CPS a un sistema completo de programación lógica | programación lógica | ejercicio | 3 | no | SICP §4.4 | IV u7 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h10) |

### Fuera del curso (7)

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TSPL-12.1.1 | Exportar `mul` con el nombre `*` | bibliotecas | ejercicio | 1 | no | — | fuera: renombrar exportaciones de una biblioteca de R6RS; R5RS no tiene bibliotecas | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h1) |
| TSPL-12.9-ej1 | Transformada rápida de Fourier recursiva sobre listas, con aritmética compleja y `let-values` | FFT | programa | 3 | no | — | fuera: aritmética compleja (optativa en R5RS), `let-values` y teoría de señales ajena a la materia | [ver](https://www.scheme.com/tspl4/examples.html#./examples:s69) |
| TSPL-12.9.1 | Usar un caso base de cuatro puntos y evitar los productos por potencias que no hacen falta | FFT | ejercicio | 3 | no | — | fuera: como TSPL-12.9-ej1 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h9) |
| TSPL-12.9.2 | Recibir y devolver vectores sin convertirlos a listas en la entrada y la salida | FFT, vectores | ejercicio | 3 | no | — | fuera: como TSPL-12.9-ej1 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h9) |
| TSPL-12.9.3 | Probar que las potencias de posición par para n puntos son las potencias para n/2 | FFT, prueba | ejercicio | 3 | no | — | fuera: como TSPL-12.9-ej1 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h9) |
| TSPL-12.9.4 | Evitar las listas intermedias del paso recursivo | FFT, memoria | ejercicio | 3 | no | — | fuera: como TSPL-12.9-ej1 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h9) |
| TSPL-12.9.5 | Transformada inversa, y comprobar que deshace la directa | FFT | ejercicio | 3 | no | — | fuera: como TSPL-12.9-ej1 | [ver](https://www.scheme.com/tspl4/examples.html#./examples:h9) |

## 4. Qué tomar

### Los mejores ítems

- **El cap. 2 hasta 2.8 como banco de "predecir el valor" de la semana 1, con respuestas.** Las
  quince expresiones de 2.2.3, las composiciones de `car` y `cdr` de 2.2.4 y 2.2.7, el sombreado de
  2.4.2 y 2.4.3, los parámetros de 2.5.1 y la evaluación paso a paso de 2.3.1 son pares
  expresión–valor que **Verificar** comprueba tal cual. Completan a Fixnum Days, que no tiene
  ejercicios ([fixnum-days.md](fixnum-days.md)).
- **La fórmula cuadrática con y sin `set!` (TSPL-2.9-ej2)** para 2.1, y el contador `count`
  (TSPL-2.9-ej4) para 2.3: el libro mismo hace el contraste entre sentencias y expresiones.
- **Las trazas de 3.2 para 3.7**: Fibonacci doble frente a iterativo con sus trazas (TSPL-3.2-ej8),
  `factor` con una llamada de cola y otra no (TSPL-3.2-ej9), y contar llamadas (TSPL-3.2.4) devolviendo
  el conteo como valor, en la línea de L-99 P38. `product` sin `call/cc` (TSPL-3.3.2) es una salida
  temprana pura.
- **La autoaplicación de `sum` (TSPL-3.2-ej1) para 6.7**: pasar la función a sí misma para recursar
  sin `letrec` es el primer paso hacia el combinador Y.
- **La calculadora de 3.5 (TSPL-3.5-ej6 y 3.5.4) para 4.6**, en versión pura: el error es un valor
  que la recursión propaga, sin `call/cc` ni `set!`. Es un evaluador de expresiones prefijas con
  despacho por `case`.
- **El intérprete metacircular de 12.7 para 6.9** (sin `set!`, con cuerpos de una expresión), con la
  llamada por nombre de 12.7.5 para 6.1: la misma pieza muestra los dos órdenes de evaluación. Es una
  opción más del proyecto integrador, junto al reductor del cálculo lambda.
- **El ordenamiento por mezcla de 12.2 para 5.3** (orden con función de comparación) y sus preguntas
  de memoria (12.2.1, 12.2.2) para 3.7.
- **El contador de palabras de 12.4 para 4.3**, en versión pura: las palabras como lista en el código
  y un árbol de búsqueda que se reconstruye en cada inserción. El ejercicio 12.4.5 pide justamente
  quitar los modificadores del árbol, que es la versión pura.
- **`set-of` (12.3) como recuadro de Haskell/ML**: sus expansiones (`let` con nombre e `if`) muestran
  qué hace una lista por comprensión. En la Parte I se muestra la expansión escrita a mano, no la
  macro, que va a la Parte III.
- **Las continuaciones y el CPS de 3.3 y 3.4 para IV u1 y u5, y la unificación de 12.10 para IV u7**,
  como ya prevé [bibliografia.md](../bibliografia.md). `car&cdr`, la división entera con éxito y
  fracaso y el recíproco de 3.4.1 son puros y simples: entran en 5.1 como funciones pasadas como
  argumento y anticipan el CPS.

### Qué se deja fuera de la Parte I

- **2.9 casi entera** (contadores, pilas y colas con estado, `set-car!`, listas cíclicas): a la Parte
  II. Las pilas de 2.9.2 y 2.9.3 se rescatan en 4.1 como pila inmutable con despacho por mensajes.
- **3.1 y toda macro** (`let`, `and`, `or`, `let*`, `when`, `set-of`, `define-object`): a la Parte III,
  al cierre del evaluador. Los ejercicios 3.1.1 y 3.1.2 quedan en 1.6 como reescritura a mano, sin
  definir macros.
- **Las bibliotecas** (3.6, 12.1.1): la versión del promedio de notas sin biblioteca ni macro entra en
  3.4 y 3.9; renombrar exportaciones queda fuera.
- **Entrada y salida** (12.4, 12.5, 12.6): a la Parte II, salvo `object->string` (12.5.2) y `format`
  (12.6.4), que armando la cadena por recursión entran en 4.5.
- **La FFT de 12.9**: fuera, por la aritmética compleja, `let-values` y un tema ajeno a la materia.
- **Los motores de 12.11 y los procesos livianos de 3.3**: a IV u5; dependen de `call/cc` reentrante,
  todavía no verificado en Hoot ([bibliografia.md](../bibliografia.md)).

### Recuento por sección del curso

| Sección | Filas |
|---|---|
| I 1.1 El intérprete | 1 |
| I 1.2 Datos simples | 4 |
| I 1.3 Datos compuestos | 7 |
| I 1.4 Formas | 6 |
| I 1.5 Procedimientos | 12 |
| I 1.6 Condicionales | 14 |
| I 1.7 Variables léxicas | 10 |
| I 1.8 Primera recursión | 13 |
| I 2.1 Expresiones y sentencias | 1 |
| I 2.3 Transparencia referencial | 2 |
| I 3.1 Listas como secuencias | 1 |
| I 3.2 Seleccionar elementos | 2 |
| I 3.3 Concatenar | 1 |
| I 3.4 Reducir | 2 |
| I 3.5 Transformar y filtrar elemento a elemento | 2 |
| I 3.6 Generar, comparar y ordenar | 4 |
| I 3.7 Recursión de cola y acumuladores | 9 |
| I 3.8 Conjuntos finitos | 1 |
| I 3.9 Funciones finitas | 3 |
| I 4.1 Registros y variantes | 3 |
| I 4.3 Árboles binarios de búsqueda | 3 |
| I 4.5 Listas anidadas como árboles | 4 |
| I 4.6 Expresiones aritméticas | 2 |
| I 5.1 Funciones como valores | 4 |
| I 5.2 Abstracción funcional | 2 |
| I 5.3 Secciones y currificación | 2 |
| I 5.4 Filtrar | 1 |
| I 5.5 Componer y construir | 2 |
| I 6.1 Orden de evaluación | 1 |
| I 6.2 Evaluación diferida | 1 |
| I 6.4 Cálculo lambda: sintaxis | 1 |
| I 6.7 Recursión sin nombres | 1 |
| I 6.9 Proyecto integrador | 1 |
| Parte II — Estado, mutación y entrada/salida | 27 |
| Parte III — Macros con `syntax-rules` (cierre de la Parte III) | 13 |
| Parte III — Evaluadores y objetos | 9 |
| Parte IV, unidad 1 — CPS a mano | 4 |
| Parte IV, unidad 5 — `call/cc`: escapes y reentrada | 18 |
| Parte IV, unidad 7 — Un Prolog en Scheme | 4 |
| Fuera del curso | 7 |
| **Total** | **205** |

De las 205 filas, 111 son ejercicios (60 con respuesta en el libro), 83 ejemplos y
11 programas del cap. 12. Quedan en la Parte I 123 filas, 21 de ellas como versión
pura y 3 como contraejemplo no ejecutable.
