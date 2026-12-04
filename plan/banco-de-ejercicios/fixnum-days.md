# Banco de ejercicios: *Teach Yourself Scheme in Fixnum Days* (adaptación castellana)

Relevamiento de los capítulos 1 a 6 de *Teach Yourself Scheme in Fixnum Days*, de Dorai Sitaram
(1998, revisado hasta 2024), en la adaptación castellana del repositorio
`CesarBallardini/programacion-drracket`, carpeta `teach-yourself-scheme-in-fixnum-days/`, archivos
`tys-01.md` a `tys-06.md` [verificado: [tys1]…[tys6]]. Esos capítulos marcan el ritmo de la semana 1
de la Parte I (secciones 1.1 a 1.8, ver [parte-1.md](../parte-1.md)).

Convenciones:

- **[verificado]** con su URL: el dato se leyó en la fuente en noviembre de 2026.
  **[sin verificar]**: dato deducido o no comprobado en el entorno de ejecución del curso.
- Las descripciones son **redacción propia**; ningún texto de la adaptación ni del original se copia.
  Los nombres de procedimientos se conservan solo para identificar el ítem.
- Los enlaces usan etiquetas (`[tys2]`, `[o2]`) que se resuelven en la sección [Enlaces](#5-enlaces).
  `[tysN]` es el archivo de la adaptación; `[oN]` es la página del original. La sección exacta sale
  del `id`; en el original, cada sección tiene el ancla `#TAG:__tex2page_sec_<sección>` (por ejemplo
  `index-Z-H-4.html#TAG:__tex2page_sec_2.1.3`) [verificado: [o-toc]].

## 1. Enfoque del libro y de la adaptación

- **Arranque rápido guiado por el REPL.** El libro abre con el "Hola, mundo" escrito con `begin`,
  `display` y `newline`, lo carga con `load`, y recién después contrasta ese efecto con el **valor**
  de la cadena; introduce la notación `E ⇒ v` en el capítulo 1. Luego recorre tipos de datos (cap. 2),
  formas y procedimientos (cap. 3), condicionales (cap. 4), variables léxicas (cap. 5) y recursión e
  iteración (cap. 6), con ejemplos de una o dos líneas y sin teoría previa [verificado: [o-toc]].
- **Efectos desde el primer día.** `set!` aparece en 2.1.4 (para redefinir una variable), los
  mutadores de cadenas, vectores y pares en 2.2, la secuenciación en 3.3, `when`/`unless` en 4.1,
  un contador con estado y `fluid-let` en el cap. 5, y `for-each` y `reverse!` en el cap. 6. La Parte I
  toma el ritmo y el orden, no los efectos ([parte-1.md](../parte-1.md), semana 1).
- **Sin ejercicios.** Ni el original ni la adaptación tienen ejercicios en los capítulos 1 a 6: todos
  los ítems de este inventario son **ejemplos**. La carpeta de la adaptación trae además las versiones
  HTML de los capítulos 1 a 6 y un `hola.scm` con el programa del capítulo 1; el repositorio tiene una
  carpeta aparte, `ejercicios-resueltos/pdf/`, con 15 PDF de ejercicios sobre listas que no dependen de
  Fixnum Days y no se inventarían aquí [verificado: clon del repositorio].
- **Dialecto.** El original apunta a R5RS con MzScheme; la adaptación usa Racket y DrRacket. Todo lo
  de los capítulos 1 a 6 es R5RS salvo `when`/`unless` (4.1), `fluid-let` (5.2) y `random` (5.3).

### 1.1 Diferencias entre la adaptación y el original

Se compararon los seis archivos de la adaptación con las páginas del original publicadas hoy
[verificado: [o1]…[o6]]:

- **Secciones del original que la adaptación no incluye**: 5.2 (`fluid-let`), 5.3 (generadores
  pseudoaleatorios: `random`, uno y dos dados) y, en 6.3, el método de Monte Carlo. Se inventarían
  igual, marcadas "solo en el original", porque 5.3 y Monte Carlo dan ejemplos de azar que la Parte I
  reescribe con semilla explícita (L-99 P23–P25). Es probable que la adaptación siga una edición
  anterior del original [sin verificar].
- **Erratas de la adaptación** que hay que corregir al tomar un ejemplo:
  - `(char-ci<? #\a #\B)` figura como `#f`; el original y R5RS dan `#t` (2.1.3).
  - `(eqv? 'Calorie 'calorie) ⇒ #t` vale en R5RS, que no distingue mayúsculas en los símbolos; en
    Racket y en R7RS (y por lo tanto en Hoot) da `#f` [sin verificar en Hoot] (2.1.4).
  - El bloque de `string-set!` tiene líneas sueltas y mezcla los nombres `hey` y `hola` (2.2.1).
  - Faltan paréntesis de apertura en `string->number "16")` (2.2.4) y en `define contador 0)` (cap. 5).
  - El título de 3.1.1 dice "3.3.3"; falta el título "4.2 `cond`" (el `cond` queda bajo 4.1); 6.4 dice
    `fo-each`.
- La adaptación pasa nombres al castellano (`posicion` en lugar de `list-position`, `par?`/`impar?`
  en lugar de `is-even?`/`is-odd?`, `contador` en lugar de `counter`, `presion`, `bomba-de-piso`) y
  usa comandos de Racket (`racket --script`, `drracket`) en lugar de los de MzScheme.

## 2. Licencias

| Material | Licencia o aviso | Fuente | Consecuencia |
|---|---|---|---|
| Original (Sitaram), fuente TeX en GitHub | Archivo `COPYING`: copyright de Dorai Sitaram, 1998–2015, todos los derechos reservados, **con permiso de distribuir y usar la obra para cualquier fin siempre que la copia incluya el aviso de copyright**, y sin garantía | [copying] [verificado] | Se puede adaptar y redistribuir si se incluye el aviso. Esto corrige a [bibliografia.md](../bibliografia.md), que dice que el libro no declara licencia |
| Original, páginas HTML | La página de contenidos dice "© Dorai Sitaram, 1998–2024" y "All Rights Reserved" | [o-toc] [verificado] | El permiso amplio está en `COPYING`; conviene citar ambos |
| Adaptación castellana (`programacion-drracket`) | El repositorio **no tiene archivo de licencia** (GitHub no detecta ninguna) y ni el README ni los `tys-0N.md` mencionan licencia ni reproducen el aviso de Sitaram | [tys-repo] [verificado] | Es del mismo titular que este curso. Al reutilizarla hay que **agregar el aviso de copyright de Sitaram** que exige `COPYING`; los textos del curso se escriben de nuevo igual, por la regla de redacción propia |

## 3. Inventario completo

Una fila por bloque de código (o por ejemplo en el texto, cuando no hay bloque), agrupadas por
**ubicación propuesta**. Prefijo de `id`: `TYS-<sección>-ej<k>`, con la sección del libro (`TYS-1-ej1`
para el capítulo 1, que no tiene secciones; `TYS-5-ej2` para un ejemplo de la introducción del
cap. 5). Las filas "solo en el original" usan la numeración del original.

Columnas: **tipo** es ejemplo (no hay ejercicios); **dif.** de 1 a 3; **efectos** dice qué efecto usa
el ítem y si hay versión pura ("no" = ya es puro); **duplicado de** remite a L-99 (`Pnn`), a TSPL4
(`TSPL-2.8.6`, ver [tspl4.md](tspl4.md)) o a otro inventario de esta carpeta (`L12-ej1` de
[mit-6001.md](mit-6001.md), `61A-…` y `CS3-…` de [berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md),
`UA-…`, `UCO-…`, `PRE-…` de [cursos-en-castellano.md](cursos-en-castellano.md), `HtDP2e-…`, `C311-…`
de [htdp-indiana.md](htdp-indiana.md)); `[?]` marca una equivalencia dudosa. **ubicación** es la
sección de la Parte I (`I 1.3`), `I N.M (versión pura)` si se reescribe sin efectos, `II` o
`fuera: <razón>`.

### Parte I, capítulo 1 — Arranque rápido

#### 1.1 El intérprete

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-1-ej1 | Primer programa en un archivo: un comentario y un `begin` que escribe el saludo y un salto de línea | primer programa | ejemplo | 1 | sí (`begin`, `display`, `newline`); versión pura: `"¡Hola, mundo!"` como valor | — | I 1.1 (versión pura) | [tys1], [o1] |
| TYS-1-ej4 | La misma forma escrita directamente en el REPL y el texto que aparece en la consola | REPL | ejemplo | 1 | sí (`begin`, `display`, `newline`); versión pura: escribir una expresión y leer su valor | L1-ej6 [?] | I 1.1 (versión pura) | [tys1], [o1] |
| TYS-1-ej6 | La cadena del saludo se evalúa a sí misma; primer uso de la notación `E ⇒ v` con un valor | autoevaluación, notación | ejemplo | 1 | no | L1-ej3 [?] | I 1.1 | [tys1], [o1] |

#### 1.2 Datos simples

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-2.1.1-ej1 | `boolean?` aplicado a un booleano y a una cadena | booleanos, predicados de tipo | ejemplo | 1 | no | UCO-P2-E1 | I 1.2 | [tys2], [o2] |
| TYS-2.1.1-ej2 | `not` sobre `#f`, `#t` y una cadena: todo lo que no es `#f` cuenta como verdadero | booleanos, veracidad | ejemplo | 1 | no | — | I 1.2 (y 1.6) | [tys2], [o2] |
| TYS-2.1.2-ej1 | Predicados de la torre numérica (`number?`, `complex?`, `real?`, `rational?`, `integer?`) sobre un entero, un racional, un decimal y un complejo | torre numérica | ejemplo | 1 | no (los complejos son optativos en R5RS [sin verificar en Hoot]) | UCO-P2-E1 | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej2 | Prefijos de base `#b`, `#o`, `#x` y `#d` en literales enteros (en el texto, sin bloque) | literales numéricos | ejemplo | 1 | no | L1-ej2 [?] | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej3 | `eqv?` entre números: un entero y el mismo entero inexacto no son equivalentes | igualdad, exactitud | ejemplo | 1 | no | UCO-P2-E2 | I 1.2 (y 3.6) | [tys2], [o2] |
| TYS-2.1.2-ej4 | `=` compara valores numéricos sin mirar la exactitud; con un argumento no numérico da error | igualdad numérica | ejemplo | 1 | no | UCO-P2-E2 | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej5 | Comparaciones `<` y `>=` | comparación | ejemplo | 1 | no | TEC-EX-01..04 | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej6 | `+`, `-`, `*`, `/` con varios argumentos y `expt`; la división de enteros da un racional exacto; potencia con exponente 1/2 | aritmética, exactos y racionales | ejemplo | 1 | no (el resultado exacto o inexacto de `expt` con exponente racional depende de la implementación [sin verificar en Hoot]) | UCO-P1-E2; TSPL-2.2.2 | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej7 | `-` y `/` con un solo argumento: opuesto y recíproco exacto | aritmética | ejemplo | 1 | no | UCO-P1-E2 | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej8 | `max` y `min` con cualquier cantidad de argumentos | aritmética, aridad variable | ejemplo | 1 | no | — | I 1.2 | [tys2], [o2] |
| TYS-2.1.2-ej9 | `abs` de un positivo y de un negativo | aritmética | ejemplo | 1 | no | — | I 1.2 | [tys2], [o2] |
| TYS-2.1.3-ej1 | Literales de carácter (`#\c`, `#\space`, `#\newline`, `#\tab`) y `char?` | caracteres | ejemplo | 1 | no | UCO-P2-E1 | I 1.2 | [tys2], [o2] |
| TYS-2.1.3-ej2 | `char=?`, `char<?` y `char>=?` | caracteres, comparación | ejemplo | 1 | no | — | I 1.2 | [tys2], [o2] |
| TYS-2.1.3-ej3 | Comparaciones sin distinguir mayúsculas (`char-ci=?`, `char-ci<?`); corregir la errata de la adaptación en el segundo resultado | caracteres | ejemplo | 1 | no | — | I 1.2 | [tys2], [o2] |
| TYS-2.1.3-ej4 | `char-downcase` y `char-upcase` | caracteres | ejemplo | 1 | no | — | I 1.2 | [tys2], [o2] |
| TYS-2.1.4-ej1 | Booleanos, números y caracteres se evalúan a sí mismos | autoevaluación | ejemplo | 1 | no | L1-ej3; 6090-HW1-1 | I 1.2 (y 1.4) | [tys2], [o2] |
| TYS-2.1.4-ej2 | `quote` de un símbolo: el símbolo como dato y no como variable | `quote`, símbolos | ejemplo | 1 | no | L9-ej3 | I 1.2 (y 1.4) | [tys2], [o2] |
| TYS-2.1.4-ej4 | Nombres válidos de símbolos (guiones, dígitos, signos) y lecturas que no son símbolos (número, complejo, booleano, cadena, lista), en el texto | símbolos, sintaxis | ejemplo | 1 | no | — | I 1.2 | [tys2], [o2] |
| TYS-2.1.4-ej5 | `symbol?` sobre un símbolo citado y un número | símbolos | ejemplo | 1 | no | L9-ej4 | I 1.2 | [tys2], [o2] |
| TYS-2.1.4-ej6 | Dos símbolos que difieren solo en mayúsculas: iguales en R5RS, distintos en R7RS y Racket | símbolos, mayúsculas | ejemplo | 1 | no | P0-5.7 | I 1.2 (con la aclaración sobre el entorno del sitio) | [tys2], [o2] |
| TYS-2.1.4-ej7 | `define` de una variable global y su valor en el REPL | `define` | ejemplo | 1 | no | L1-ej6 | I 1.2 (y 1.5) | [tys2], [o2] |

#### 1.3 Datos compuestos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-2.2.1-ej1 | Una cadena se evalúa a sí misma | cadenas | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.2.1-ej2 | `define` de una cadena que contiene un punto y coma, que no inicia un comentario | cadenas, comentarios | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.2.1-ej3 | `string-ref` con índices desde 0 | cadenas | ejemplo | 1 | no | HtDP2e-ej-13 [?] | I 1.3 | [tys2], [o2] |
| TYS-2.2.1-ej4 | `string-append` de tres cadenas | cadenas | ejemplo | 1 | no | HtDP2e-ej-2 [?] | I 1.3 | [tys2], [o2] |
| TYS-2.2.1-ej5 | `string` arma una cadena con caracteres sueltos | cadenas | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.2.1-ej6 | `make-string` de longitud dada, pensado para llenarlo después | cadenas | ejemplo | 1 | sí (contenido sin especificar hasta un `string-set!`); versión pura: `make-string` con carácter de relleno | — | I 1.3 (versión pura) | [tys2], [o2] |
| TYS-2.2.2-ej1 | `vector` y la notación `#(…)` con la que se imprime | vectores | ejemplo | 1 | no (en R5RS un vector literal se cita) | UCO13-P4-E1..E7 [?] | I 1.3 | [tys2], [o2] |
| TYS-2.2.2-ej2 | `make-vector` de longitud 5 | vectores | ejemplo | 1 | sí (contenido sin especificar, pensado para `vector-set!`); versión pura: con valor de relleno | — | I 1.3 (versión pura) | [tys2], [o2] |
| TYS-2.2.2-ej3 | `vector-ref`, `vector-set!` y `vector?`, nombrados en el texto sin bloque | vectores | ejemplo | 1 | sí (`vector-set!`); versión pura: solo `vector-ref` y `vector?` | — | I 1.3 (versión pura); `vector-set!`, II | [tys2], [o2] |
| TYS-2.2.3-ej1 | `cons` de un número y un booleano: el par con punto | pares | ejemplo | 1 | no | L5-ej5; 61A-L4.1 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej2 | Un par citado es un dato; sin cita, el REPL intenta evaluarlo y da error | pares, `quote` | ejemplo | 1 | no | — | I 1.3 (y 1.4) | [tys2], [o2] |
| TYS-2.2.3-ej3 | `car` y `cdr` de un par nombrado | pares | ejemplo | 1 | no | 61A-L4.2; TSPL-2.2.3 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej5 | Un par cuyo `car` es otro par, y cómo se imprime | pares anidados | ejemplo | 1 | no | 61A-L4.1 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej6 | `car` del `car` y `cdr` del `car` | pares anidados | ejemplo | 1 | no | TSPL-2.2.4 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej7 | Las abreviaturas `caar` y `cdar`, hasta cuatro niveles | selectores compuestos | ejemplo | 1 | no | TSPL-2.6.3 [?]; CS3-sp01-f-P1c | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej8 | `cons` encadenados por el `cdr` con un número al final: la notación de lista impropia | listas impropias | ejemplo | 1 | no | C311-a1-12 [?] | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej9 | La lista vacía y por qué se cita | lista vacía | ejemplo | 1 | no | L5-ej10 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej10 | Una lista como abreviatura de pares terminados en la lista vacía, construida con `cons` anidados | listas | ejemplo | 1 | no | L5-ej10; HtDP2e-ej-182 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej11 | `list` con cuatro argumentos | listas | ejemplo | 1 | no | HtDP2e-ej-181 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej12 | La misma lista escrita como dato citado | listas, `quote` | ejemplo | 1 | no | PY-fa22-disc10.build-list | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej13 | `list-ref` y `list-tail` con índices desde 0 | listas | ejemplo | 1 | no | P03; TSPL-2.8.4 | I 1.3 | [tys2], [o2] |
| TYS-2.2.3-ej14 | `pair?`, `list?` y `null?` sobre pares, listas, listas impropias y la lista vacía | predicados de tipo | ejemplo | 1 | no | TSPL-2.9.8 [?] | I 1.3 | [tys2], [o2] |
| TYS-2.2.4-ej1 | `char->integer` e `integer->char` | conversiones | ejemplo | 1 | no | UA-P02-E1b [?] | I 1.3 | [tys2], [o2] |
| TYS-2.2.4-ej2 | `string->list`, y los nombres de `list->string`, `vector->list` y `list->vector` | conversiones | ejemplo | 1 | no | HtDP2e-ej-209 | I 1.3 | [tys2], [o2] |
| TYS-2.2.4-ej3 | `number->string` | conversiones | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.2.4-ej4 | `string->number`, que devuelve `#f` si la cadena no es un número | conversiones | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.2.4-ej5 | `string->number` con base 8 | conversiones, bases | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.2.4-ej6 | `symbol->string` y `string->symbol` | conversiones | ejemplo | 1 | no | — | I 1.3 | [tys2], [o2] |
| TYS-2.3-ej1 | El valor de `cons` es un procedimiento, que el REPL muestra de forma opaca | procedimientos como datos | ejemplo | 1 | no | L1-ej3 | I 1.1 (y 5.1) | [tys2], [o2] |

#### 1.4 Formas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-2.1.4-ej3 | La abreviatura `'E` equivale a `(quote E)` | `quote` | ejemplo | 1 | no | L9-ej7 | I 1.4 | [tys2], [o2] |
| TYS-2.4-ej1 | Lista de s-expresiones de todos los tipos vistos, en el texto | s-expresiones | ejemplo | 1 | no (incluye un `begin` como dato: conviene cambiarlo por otra lista) | — | I 1.4 | [tys2], [o2] |
| TYS-3-ej1 | Los programas son datos: un carácter, un símbolo y una llamada como formas; un par que no es un programa válido; regla de evaluación de una forma lista y de las formas especiales (en el texto) | formas, regla de evaluación | ejemplo | 1 | no (nombra `begin` y `set!` como formas especiales) | L1-ej4; P0-5.2 | I 1.4 | [tys3], [o3] |

#### 1.5 Procedimientos

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-3.1-ej1 | Un `lambda` que suma 2: lista de parámetros y cuerpo | `lambda` | ejemplo | 1 | no | L2-ej1 | I 1.5 | [tys3], [o3] |
| TYS-3.1-ej2 | Aplicar ese `lambda` directamente a un número | aplicación | ejemplo | 1 | no | L2-ej1 | I 1.5 | [tys3], [o3] |
| TYS-3.1-ej3 | Nombrar el procedimiento con `define` | `define` | ejemplo | 1 | no | L2-ej2; L1-ej7 | I 1.5 | [tys3], [o3] |
| TYS-3.1-ej4 | Llamar al procedimiento nombrado con dos argumentos distintos | aplicación | ejemplo | 1 | no | — | I 1.5 | [tys3], [o3] |
| TYS-3.1.1-ej1 | Área de un rectángulo: procedimiento de dos parámetros | parámetros | ejemplo | 1 | no | FRBA-G1-E3/E4 | I 1.5 | [tys3], [o3] |
| TYS-3.1.1-ej2 | Ligar el nombre del área directamente al producto primitivo | procedimientos como valores | ejemplo | 1 | no | L1-ej7 | I 1.5 | [tys3], [o3] |
| TYS-3.1.2-ej1 | Cantidad variable de argumentos: un solo símbolo o una lista con punto como parámetros (en el texto, sin bloque) | aridad variable | ejemplo | 1 | no | L16-ej5; UA-T2-4.4; TSPL-2.5.2 | I 1.5 | [tys3], [o3] |
| TYS-3.2-ej1 | `apply` de la suma a una lista | `apply` | ejemplo | 1 | no | UA-T2-5.1/5.3 | I 1.5 | [tys3], [o3] |
| TYS-3.2-ej2 | `apply` con argumentos sueltos delante de la lista | `apply` | ejemplo | 1 | no | — | I 1.5 | [tys3], [o3] |

#### 1.6 Condicionales

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-4-ej1 | Esquema del `if`: prueba, rama verdadera y rama falsa optativa | `if` | ejemplo | 1 | no | — | I 1.6 | [tys4], [o4] |
| TYS-4-ej2 | `if` sobre una presión definida antes, con alternativa y sin ella | `if` | ejemplo | 1 | no (un `if` sin alternativa tiene valor no especificado cuando la prueba falla: en la Parte I se escribe siempre la alternativa) | P0-2 | I 1.6 | [tys4], [o4] |
| TYS-4.2-ej1 | `if` anidados que comparan un carácter con `#\c` y dan -1, 0 o 1 | `if` anidados | ejemplo | 1 | no (supone `c` definido: el bloque no es autocontenido) | PY-sp23-lab11.over-or-under | I 1.6 | [tys4], [o4] |
| TYS-4.2-ej2 | El mismo condicional con `cond` y `else` (la adaptación omite el título 4.2) | `cond` | ejemplo | 1 | no | HtDP2e-ej-123; CS017-F18-HW2-5 | I 1.6 | [tys4], [o4] |
| TYS-4.3-ej1 | `case` sobre caracteres con cláusula `else` | `case` | ejemplo | 1 | no | UCO-T3-EJ | I 1.6 | [tys4], [o4] |
| TYS-4.4-ej1 | `and` devuelve el valor de la última subforma o `#f` | `and` | ejemplo | 1 | no | CS3-fa05-mt1-P1.8 | I 1.6 | [tys4], [o4] |
| TYS-4.4-ej2 | `or` devuelve el primer valor verdadero | `or` | ejemplo | 1 | no | CS3-fa05-mt1-P1.7 | I 1.6 | [tys4], [o4] |
| TYS-4.4-ej3 | Cortocircuito: la subforma que daría error nunca se evalúa | evaluación de `and`/`or` | ejemplo | 1 | no | — | I 1.6 (y 6.1) | [tys4], [o4] |

#### 1.7 Variables léxicas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-5-ej1 | Una `x` global y el parámetro `x` de un procedimiento: la global no cambia con las llamadas | ámbito léxico, sombreado | ejemplo | 1 | no | Q1-5 | I 1.7 | [tys5], [o5] |
| TYS-5-ej3 | El mismo procedimiento reescrito con `set!` sobre su parámetro, y sus llamadas; la global no se altera | asignación local | ejemplo | 1 | sí (`set!`, cuerpo con dos expresiones); versión pura: la de TYS-5-ej1, que el propio texto declara indistinguible | — | I 1.7 (versión pura) | [tys5], [o5] |
| TYS-5.1-ej1 | `let` con tres variables que devuelve su lista | `let` | ejemplo | 1 | no | — | I 1.7 | [tys5], [o5] |
| TYS-5.1-ej2 | Las inicializaciones de un `let` ven la variable de afuera, no la recién ligada | `let`, ámbito | ejemplo | 1 | no (el resultado supone la global modificada por un `set!` previo; en la versión autocontenida se define con ese valor) | 61A-MT1-2.P1a-3 | I 1.7 | [tys5], [o5] |
| TYS-5.1-ej3 | `let*` encadena las ligaduras | `let*` | ejemplo | 1 | no | TEC-EX-06..09 | I 1.7 | [tys5], [o5] |
| TYS-5.1-ej4 | El mismo cálculo con `let` anidados: `let*` como abreviatura | `let*` como azúcar | ejemplo | 1 | no | 6090-HW4-1 [?] | I 1.7 | [tys5], [o5] |
| TYS-5.1-ej5 | Un `let` que liga `cons` a una suma: sombrear un primitivo solo adentro | sombreado | ejemplo | 1 | no | 61A-MT1-3.P1a-3 | I 1.7 | [tys5], [o5] |
| TYS-5.2-ej2 | (Solo en el original) El cuerpo del ejemplo de `fluid-let` escrito con `let`: la variable local no afecta a un procedimiento definido afuera, que sigue viendo la global | ámbito léxico frente a dinámico | ejemplo | 2 | sí (`display`, `newline`, `set!` en el procedimiento); versión pura: un procedimiento que lee la global y un `let` que la sombrea sin cambiar su resultado | UCO-T1-EJ | I 1.7 (versión pura) | [o5] |

#### 1.8 Primera recursión

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-6-ej1 | `factorial` recursivo | recursión | ejemplo | 1 | no | L3-ej3; TEC-EX-11..12 | I 1.8 | [tys6], [o6] |
| TYS-6-ej2 | `par?` e `impar?` mutuamente recursivos | recursión mutua | ejemplo | 1 | no | TSPL-2.8.6; 6090-HW2-3 | I 1.8 | [tys6], [o6] |
| TYS-6.1-ej1 | Intento con `let` de definir los dos predicados como locales: falla porque ninguna inicialización ve a la otra | `let` frente a `letrec` | ejemplo | 2 | no | PRE-3.2b | I 1.8 | [tys6], [o6] |
| TYS-6.1-ej2 | La versión con `letrec`, que devuelve la lista de ambos resultados | `letrec` | ejemplo | 2 | no | TSPL-3.2.3 | I 1.8 | [tys6], [o6] |
| TYS-6.2-ej1 | Cuenta regresiva desde 10 con `letrec`: muestra cada número y al final devuelve un símbolo | bucle por recursión | ejemplo | 1 | sí (`begin`, `display`, `newline`); versión pura: devolver la lista de los números seguida del símbolo | — | I 1.8 (versión pura) | [tys6], [o6] |
| TYS-6.2-ej2 | La misma cuenta regresiva con `let` con nombre | `let` con nombre | ejemplo | 1 | sí (los mismos); versión pura como la anterior | — | I 1.8 (versión pura) | [tys6], [o6] |
| TYS-6.3-ej1 | Posición de la primera aparición de un objeto en una lista, o `#f`; recursión de cola con `let` con nombre | recursión de cola | ejemplo | 2 | no | C311-a0-6 [?] | I 1.8 (y 3.7) | [tys6], [o6] |
| TYS-6.4-ej1 | `map` de un procedimiento de un argumento sobre una lista | `map` | ejemplo | 1 | no (usa el procedimiento de 3.1: hay que repetir su definición) | C311-a0-8 | I 1.8 (y 5.1) | [tys6], [o6] |
| TYS-6.4-ej3 | `map` con dos listas: `cons` y la suma posición a posición | `map` con varias listas | ejemplo | 1 | no | CS017-F17-HW6-3 [?]; TSPL-2.8.7 [?] | I 1.8 (y 5.1) | [tys6], [o6] |

### Parte I, capítulo 2 — Funciones y transparencia referencial

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-1-ej5 | La notación `E ⇒ v` aplicada al `begin` del saludo: no tiene valor, solo efecto | efecto frente a valor | ejemplo | 1 | sí (`begin`, `display`, `newline`): contraejemplo no ejecutable | — | I 2.1 (contraejemplo: sentencia frente a expresión) | [tys1], [o1] |
| TYS-2.1.4-ej8 | `set!` cambia el valor de una variable global; convención de nombres terminados en `!` y en `?` | asignación | ejemplo | 1 | sí (`set!`): contraejemplo no ejecutable; la convención de nombres va a 1.2 | L12-ej1 [?] | I 2.3 (contraejemplo); la asignación como tema, II | [tys2], [o2] |
| TYS-5-ej2 | `set!` sobre la `x` global, que cambia el resultado de expresiones ya vistas | asignación | ejemplo | 1 | sí (`set!`): contraejemplo no ejecutable | L12-ej1 [?] | I 2.3 (contraejemplo) | [tys5], [o5] |
| TYS-5-ej4 | Un contador global y un procedimiento sin argumentos que lo incrementa: tres llamadas iguales con tres valores distintos | estado, transparencia referencial | ejemplo | 1 | sí (`set!`): es justo el contraejemplo que pide el plan | L12-ej1; 61A-N8 | I 2.3 (contraejemplo no ejecutable) | [tys5], [o5] |

### Parte I, capítulo 3 — Secuencias, conjuntos y funciones finitas

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-5.3-ej1 | (Solo en el original) `random` sin argumentos da un número distinto en [0, 1) en cada llamada | azar | ejemplo | 1 | sí (`random` no es R5RS y cambia un estado oculto); versión pura: generador con semilla explícita | P23 [?] | I 3.7 (versión pura, estado explícito) | [o5] |
| TYS-5.3-ej2 | (Solo en el original) Tirar un dado escalando el número al azar y redondeando hacia arriba | azar, aritmética | ejemplo | 1 | sí (`random`); versión pura: recibe la semilla y devuelve cara y semilla nueva | P24 [?] | I 3.7 (versión pura) | [o5] |
| TYS-5.3-ej3 | (Solo en el original) Sumar dos tiradas: el total no es uniforme | azar | ejemplo | 1 | sí (`random`); versión pura: encadenar la semilla entre las dos tiradas | — | I 3.7 (versión pura) | [o5] |
| TYS-6.3-ej2 | Invertir una lista en el lugar con `set-cdr!` y un `let` con nombre | inversión, recursión de cola | ejemplo | 2 | sí (`set-cdr!`, cuerpo de dos expresiones); versión pura: invertir con acumulador | P05; 6037-rec3 | II (versión pura); la destructiva, II | [tys6], [o6] |

### Parte I, capítulo 5 — Funciones de orden superior

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-6.3-ej3 | (Solo en el original) Monte Carlo: repetir un experimento al azar muchas veces y promediar; el experimento entra como argumento | orden superior, iteración, azar | ejemplo | 2 | sí (`random` del experimento); versión pura: el experimento recibe la semilla y la devuelve con el resultado | — | I 5.1 (versión pura) | [o6] |

### Parte II — Efectos y E/S

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-2.2.1-ej7 | `string-set!` reemplaza un carácter de una cadena creada con `string` | mutación de cadenas | ejemplo | 1 | sí (`string-set!`); una versión pura (cadena nueva con `substring` y `string-append`) enseña otra cosa | — | II: mutación de cadenas | [tys2], [o2] |
| TYS-2.2.3-ej4 | `set-car!` y `set-cdr!` modifican un par ya construido | mutación de pares | ejemplo | 1 | sí (`set-car!`, `set-cdr!`) | L12-ej4 [?] | II: mutación de estructuras (SICP 3.3 la retoma en la Parte III) | [tys2], [o2] |
| TYS-2.3-ej2 | `display` con el puerto de salida explícito | puertos | ejemplo | 1 | sí (`display`, puertos) | — | II: entrada/salida (cap. 7 del original) | [tys2], [o2] |
| TYS-3.3-ej1 | Procedimiento que muestra tres argumentos separados por espacios, con `begin` explícito | secuenciación | ejemplo | 1 | sí (`begin`, `display`, `newline`) | — | II: la secuencia solo tiene sentido por los efectos; el plan saca 3.3 de la Parte I | [tys3], [o3] |
| TYS-3.3-ej2 | El mismo procedimiento con el `begin` implícito del cuerpo de `lambda` | cuerpo con varias formas | ejemplo | 1 | sí (`display`, `newline`, cuerpo con varias expresiones) | — | II: igual que la fila anterior | [tys3], [o3] |
| TYS-4.1-ej1 | `when` con cinco acciones sobre un caño y un inflador | `when` | ejemplo | 1 | sí (`when`, acciones imperativas sin definir) | — | II: solo sirve por sus efectos y `when` no es R5RS | [tys4], [o4] |
| TYS-4.1-ej2 | El mismo programa con `if` y `begin` | `if` con `begin` | ejemplo | 1 | sí (`begin`) | — | II: igual que la fila anterior | [tys4], [o4] |
| TYS-4.1-ej3 | El mismo programa con `unless` y la prueba negada | `unless` | ejemplo | 1 | sí (`unless`) | — | II: igual que la fila anterior | [tys4], [o4] |
| TYS-6.4-ej2 | `for-each` que muestra tres cadenas | `for-each` | ejemplo | 1 | sí (`for-each`, `display`) | ST98-PS3-T1 [?] | II: solo sirve por sus efectos | [tys6], [o6] |

### Fuera del curso

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TYS-1-ej2 | Arrancar DrRacket desde la consola del sistema (dos bloques) | entorno | ejemplo (consola) | 1 | herramienta externa | — | fuera: el curso corre en el navegador, sin instalar nada | [tys1] |
| TYS-1-ej3 | Cargar el archivo del saludo desde el REPL con `load` | carga de archivos | ejemplo | 1 | sí (`load`, archivos) | — | fuera: el sitio no tiene archivos y cada bloque es autocontenido | [tys1], [o1] |
| TYS-1-ej7 | Salir del REPL con `exit` | REPL | ejemplo | 1 | sí (termina el proceso) | — | fuera: el REPL del sitio no es una sesión de la que se sale | [tys1], [o1] |
| TYS-1-ej8 | Correr el archivo como guion desde la línea de comandos de Racket | guiones | ejemplo (consola) | 1 | sí (sistema operativo) | — | fuera: herramienta local (los guiones son el cap. 16 del original) | [tys1], [o1] |
| TYS-5.2-ej1 | (Solo en el original) `fluid-let` cambia por un rato una variable global, muestra tres llamadas al contador y la restaura al salir | ligadura dinámica | ejemplo | 2 | sí (`fluid-let`, `display`, `set!`) | — | fuera: `fluid-let` no es R5RS y es ligadura dinámica por asignación | [o5] |

## 4. Capítulos posteriores (7 a 17) citados en el plan

El original tiene 17 capítulos y cuatro apéndices (A: dialectos; B: DOS; C: integración numérica;
D: un reloj para los motores) [verificado: [o-toc] y `index.tex` de [tys-orig]]. No se inventarían;
estas son las menciones que hacen los documentos del repositorio:

| Capítulo | Tema | Dónde se cita | Uso |
|---|---|---|---|
| 7 | Entrada y salida | Solo en el índice de [bibliografia.md](../bibliografia.md) §7 | Ninguno; la Parte I excluye la E/S |
| 8 | Macros | Pautas del repositorio (raíz); [README.md](../README.md) (notas de la Parte IV); [bibliografia.md](../bibliografia.md) §7 y "Macros" | **Excluido**: usa `define-macro`, que no es higiénica; las macros salen de TSPL4 3.1 y cap. 8, R7RS §4.3 y PLAI |
| 9–12 | Estructuras, listas de asociación y tablas, interfaz con el sistema, objetos y clases | Solo en el índice de [bibliografia.md](../bibliografia.md) §7 | Ninguno |
| 13 | Saltos (`call/cc`, escapes, corrutinas) | [README.md](../README.md) (Parte IV); [bibliografia.md](../bibliografia.md) (tabla de libros y unidad 5 de la Parte IV); `research_notes/` | Parte IV, unidad 5 |
| 14 | No determinismo (`amb`, kalotanos, coloreo de mapas) | Pautas del repositorio (raíz); [README.md](../README.md); [bibliografia.md](../bibliografia.md) (unidad 6 de la Parte IV); `research_notes/` | Parte IV, unidad 6; el `amb` se reescribe con `syntax-rules`; exige `call/cc` reentrante |
| 15 | Motores (*engines*) | [README.md](../README.md); [bibliografia.md](../bibliografia.md) (unidad 3: motor con combustible en lugar del reloj) | Parte IV, unidad 3, sin la interrupción por reloj |
| 16–17 | Guiones de shell y CGI | Índice de [bibliografia.md](../bibliografia.md) §7; el cap. 1 del original remite al 16 | Ninguno (fuera: el sitio no corre en un sistema operativo) |
| Apéndice C | Integración numérica | El cap. 6 del original remite a él | Ninguno por ahora [posible fuente para la Parte II] |

## 5. Enlaces

[tys-repo]: https://github.com/CesarBallardini/programacion-drracket
[tys1]: https://github.com/CesarBallardini/programacion-drracket/blob/master/teach-yourself-scheme-in-fixnum-days/tys-01.md
[tys2]: https://github.com/CesarBallardini/programacion-drracket/blob/master/teach-yourself-scheme-in-fixnum-days/tys-02.md
[tys3]: https://github.com/CesarBallardini/programacion-drracket/blob/master/teach-yourself-scheme-in-fixnum-days/tys-03.md
[tys4]: https://github.com/CesarBallardini/programacion-drracket/blob/master/teach-yourself-scheme-in-fixnum-days/tys-04.md
[tys5]: https://github.com/CesarBallardini/programacion-drracket/blob/master/teach-yourself-scheme-in-fixnum-days/tys-05.md
[tys6]: https://github.com/CesarBallardini/programacion-drracket/blob/master/teach-yourself-scheme-in-fixnum-days/tys-06.md
[o-toc]: https://ds26gte.github.io/tyscheme/index-Z-H-1.html
[o1]: https://ds26gte.github.io/tyscheme/index-Z-H-3.html
[o2]: https://ds26gte.github.io/tyscheme/index-Z-H-4.html
[o3]: https://ds26gte.github.io/tyscheme/index-Z-H-5.html
[o4]: https://ds26gte.github.io/tyscheme/index-Z-H-6.html
[o5]: https://ds26gte.github.io/tyscheme/index-Z-H-7.html
[o6]: https://ds26gte.github.io/tyscheme/index-Z-H-8.html
[tys-orig]: https://github.com/ds26gte/tyscheme
[copying]: https://github.com/ds26gte/tyscheme/blob/master/COPYING

| Etiqueta | Contenido |
|---|---|
| [tys1]…[tys6] | Adaptación castellana, capítulos 1 a 6 (último cambio de la carpeta: 2020-08-04) |
| [o1]…[o6] | Original, capítulos 1 a 6 (páginas generadas en 2024) |
| [o-toc] | Original, tabla de contenidos con las anclas de cada sección |
| [tys-orig], [copying] | Fuente TeX del original y su aviso de copyright y permiso |

## 6. Qué tomar

### Los mejores ítems

- **El contraste del capítulo 1 entre efecto y valor (TYS-1-ej1, ej5, ej6)**: el mismo saludo como
  salida (`begin` con `display`) y como valor (la cadena). La sección 1.1 se queda con el valor y la
  notación `E ⇒ v`; el lado del efecto pasa a 2.1 como contraejemplo no ejecutable, que es la
  pregunta "¿expresión o sentencia?".
- **El contador de TYS-5-ej4** es exactamente el contraejemplo con `set!` que pide el capítulo 2:
  tres llamadas idénticas con tres valores distintos. Junto con TYS-5-ej2 (un `set!` que cambia el
  valor de expresiones ya vistas) cubre 2.3.
- **La tanda de datos de 2.1–2.2** (unos cincuenta ejemplos de una línea) es el material de "predecir
  el valor" de 1.2 y 1.3, y casi todo se verifica con **Verificar** tal cual: cada fila es un par
  expresión–valor.
- **`let` frente a `letrec` con `par?`/`impar?` (TYS-6.1-ej1 y ej2)**: muestra por qué falla `let`
  para procedimientos locales mutuamente recursivos; coincide con TSPL-3.2.3 y PRE-3.2b.
- **La posición en una lista con `let` con nombre (TYS-6.3-ej1)**: primera recursión de cola útil,
  que reaparece en 3.7.
- **El azar del original (TYS-5.3 y Monte Carlo)**, reescrito con semilla explícita, da a 3.7 y 5.1
  ejemplos concretos del generador puro que L-99 P23–P25 necesitan.

### Qué se deja

- `begin` y la secuenciación (3.3), `when`/`unless` (4.1), `for-each` (6.4), `string-set!`,
  `set-car!`/`set-cdr!` y `display` con puertos: a la Parte II, como prevé el plan.
- `load`, `exit`, los comandos de consola y `fluid-let`: fuera del curso.

### Cómo se reescribe en puro

- **Mostrar** se reemplaza por **devolver**: la cuenta regresiva devuelve la lista de números en
  lugar de escribirlos (TYS-6.2); el saludo es una cadena (TYS-1).
- **Crear y luego llenar** se reemplaza por **construir de una vez**: `make-string` y `make-vector`
  con valor de relleno, o `string`, `vector` y `list` con todos los elementos.
- **Mutar en el lugar** se reemplaza por **construir uno nuevo**: `reverse!` pasa a invertir con
  acumulador (L-99 P05).
- **Estado oculto** se reemplaza por **estado explícito**: `random` pasa a recibir y devolver una
  semilla; el contador queda solo como contraejemplo.
- **Cada bloque es autocontenido**: varios ejemplos usan definiciones de bloques anteriores (`add2`
  en 5 y 6.4, `p` y `c` en el cap. 4, la `x` global en 5.1). Al portarlos se repite la definición
  dentro del bloque.
- **Erratas**: se corrigen las de la sección 1.1 de este documento antes de escribir los valores
  `; ⇒` de los ejemplos.

### Recuento por sección del curso

| Sección | Filas |
|---|---|
| I 1.1 El intérprete | 3 |
| I 1.2 Datos simples | 21 |
| I 1.3 Datos compuestos | 29 |
| I 1.4 Formas | 3 |
| I 1.5 Procedimientos | 9 |
| I 1.6 Condicionales | 8 |
| I 1.7 Variables léxicas | 8 |
| I 1.8 Primera recursión | 9 |
| I 2.1 Expresiones y sentencias (contraejemplo) | 1 |
| I 2.3 Transparencia referencial (contraejemplos) | 3 |
| I 3.7 Recursión de cola y acumuladores (versión pura) | 4 |
| I 5.1 Funciones como valores (versión pura) | 1 |
| II | 9 |
| Fuera del curso | 5 |
| **Total** | **113** |

De las 113 filas, 107 vienen de la adaptación y 6 solo del original (TYS-5.2-ej1, TYS-5.2-ej2,
TYS-5.3-ej1 a ej3, TYS-6.3-ej3). Quedan en la Parte I 99 filas, 14 de ellas como versión pura y 4 como
contraejemplo no ejecutable.
