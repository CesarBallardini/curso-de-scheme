# Banco de ejercicios: Friedman y Felleisen, *The Little Schemer*

Relevamiento completo de Daniel P. Friedman y Matthias Felleisen, *The Little Schemer* (4.ª edición,
The MIT Press, 1996). Se leyeron los mandamientos y las leyes, el prólogo, el prefacio, los diez
capítulos (1166 marcos de pregunta y respuesta) y el intermedio. El libro no trae ejercicios
separados: el diálogo es la práctica. Por eso cada fila de este inventario agrupa los marcos que
forman un mismo ejercicio. Hay cuatro clases de ítems:

- cada función que el libro construye;
- cada mandamiento, con sus revisiones, y cada una de las cinco leyes;
- las secuencias de marcos «¿cuál es el valor?» que sirven como ejercicios de «predecir el valor»;
- las preguntas sin programa (clasificar, nombrar una función misteriosa, explicar).

La fuente es la conversión local a Markdown en `libros/friedman-felleisen-little-schemer/` (texto de
un PDF; ignorada por git, ver `libros/README.md`). Su `README.md` explica la numeración: cada marco es
`Q c.n`/`A c.n` y cada página empieza con `<!-- page P (pdf N) -->`. El libro no imprime números de
marco: los de este inventario son los de la conversión. La conversión deja algunas marcas que hay que
leer con cuidado: el operador de potencia del libro (una flecha hacia arriba) sale como `t`, el de
división como `+` y el de multiplicación como `x`. Además, los marcos 2.57, 4.46, 5.9 y 5.15 solo
contienen el texto de un mandamiento.

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide o se muestra, no traducen el
  diálogo ni citan sus respuestas. Los nombres de funciones del libro (`rember`, `insertR`, `tup+`)
  se conservan solo para identificar el ítem. Donde el curso ya tiene un nombre en castellano
  (`pertenece?`, `largo`, `k-esimo`, `union`, `interseccion`, `diferencia`, `iguales?`,
  `currificar`) se usa ese. Para las demás se sugiere un nombre por el valor que devuelve
  (`sin-primero` para `rember`, `sin-todos` para `multirember`); lo decide quien escriba la sección.
- La columna URL da el archivo dentro de `libros/friedman-felleisen-little-schemer/`, por su número
  (`01` los mandamientos, `03` el prefacio, `04` a `13` los capítulos 1 a 10), y los marcos. Es una
  copia local de trabajo, **no se publica**.
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos integradores
  son `I 7` a `I 10`) y las notas de las Partes II–IV de [README.md](../README.md).

## 1. El libro y su enfoque

**Estructura.** Diez capítulos sin otra división que el diálogo, precedidos por una página con los
diez mandamientos y las cinco leyes, y seguidos por un intermedio con lecturas recomendadas.

| Capítulo | Marcos | Contenido | Ubicación principal |
|---|---|---|---|
| 1. *Toys* | 69 | Átomos, listas y S-expresiones; `car`, `cdr`, `cons`, `null?`, `atom?`, `eq?`, y las cinco leyes | I 1.3, I 1.4, I 1.6 |
| 2. *Do It, Do It Again…* | 123 | La primera recursión: `lat?` y `member?`, recorridos línea por línea; `or`; el primer mandamiento | I 1.8, I 3.2 |
| 3. *Cons the Magnificent* | 184 | Construir listas: `rember`, `firsts`, la familia de insertar y sustituir, las versiones `multi`; mandamientos 2 a 4 | I 3.2, I 3.5 |
| 4. *Numbers Games* | 162 | Aritmética desde `add1`, `sub1` y `zero?`; tuplas; `tup+`, comparaciones, potencia, cociente, `length`, `pick`, `occur`; el quinto mandamiento | I 1.8, I 2.5, I 3.4 |
| 5. *Oh My Gawd: It's Full of Stars* | 76 | Recursión sobre listas anidadas (las funciones «estrella»), `leftmost`, `eqlist?` y `equal?`; versiones finales del primer y del cuarto mandamiento; el sexto | I 4.5 |
| 6. *Shadows* | 96 | Expresiones aritméticas y sus representaciones; `numbered?`, `value`; selectores que ocultan la representación; los números como listas; mandamientos 7 y 8 | I 4.6, I 4.1 |
| 7. *Friends and Relations* | 71 | Conjuntos como listas, pares, relaciones y funciones finitas | I 3.8, I 3.9, I 4.1 |
| 8. *Lambda the Ultimate* | 126 | Funciones como argumento y como resultado, currificación, `insert-g`, colectores (`multirember&co`, `evens-only*&co`); mandamientos 9 y 10 | I 5.1–I 5.8, IV |
| 9. *…and Again, and Again…* | 159 | Funciones parciales, terminación (`looking`, `align`, Collatz, Ackermann), el problema de la detención y la derivación del combinador Y | I 2.6, I 3.2, I 4.2, I 6.7, III |
| 10. *What Is the Value of All of This?* | 100 | Un intérprete de un Scheme mínimo: entornos como tablas, acciones por tipo de expresión, clausuras, `apply` | I 10 (proyecto), I 1.4 |

**Enfoque.** Todo el libro es un diálogo en dos columnas: a la izquierda una pregunta, a la derecha
su respuesta, y el lector tapa la derecha. Cada concepto aparece primero en ejemplos que el lector
debe responder, y la regla se enuncia después, cuando ya se vio el patrón. El prefacio lo dice
explícitamente: no hay definiciones formales, el lector las forma por sí mismo, y programar en
forma recursiva es reconocer patrones. Cada función nueva sale de la anterior con un cambio chico, y
muchas aparecen primero en una versión equivocada que el diálogo corrige. Los mandamientos condensan
los patrones ya vistos. El prólogo (de Sussman) compara el libro con aprender la técnica de la
fotografía antes que la creatividad: práctica deliberada y repetida de pocas ideas. El prefacio pide
leer despacio, en al menos tres sesiones, y probar los ejemplos. Los datos son casi siempre comida,
para que sean fáciles de imaginar y para distraer. La sección 4 de este banco analiza cada rasgo y
propone dónde usarlo.

### 1.1 Dialecto y portabilidad a R5RS

El libro usa un Scheme idealizado con muy pocas formas: `car`, `cdr`, `cons`, `eq?`, `null?`,
`zero?`, `add1`, `sub1`, `number?`, `and`, `or`, `quote`, `lambda`, `define` y `cond`. Todo es
puro: no hay `set!`, ni secuencias, ni entrada y salida (`letcc` y `set!` aparecen recién en la
secuela, *The Seasoned Schemer*). Las funciones se definen como `(define f (lambda …))`, que es R5RS.
Al portar a la Parte I hay que cambiar lo siguiente; la columna **efectos** del inventario nombra
cada caso con la palabra clave en negrita:

- **`atom?`**: no es R5RS. El prefacio da su definición (ni par ni lista vacía). El curso ya tiene
  `atomo?` (ejercicio 1-6-14, de TSPL-2.7.1), que es «no es un par» y por lo tanto cuenta la lista
  vacía como átomo. Las dos definiciones dan valores distintos con `'()`: `lat?`, las funciones
  «estrella» y `leftmost` dependen de cuál se use. Hay que elegir una y decirlo en el enunciado.
- **`add1`/`sub1`**: no son R5RS. Se definen (el curso ya tiene `sucesor` y `predecesor` en 1-8-05)
  o se escriben `(+ n 1)` y `(- n 1)`.
- **`eq?` con números**: el libro compara números con `eq?` en algunos ejemplos y prohíbe hacerlo en
  otros. R5RS no garantiza `eq?` entre números: se usa `eqv?` o `=`.
- **nombre de primitiva**: el libro redefine `+`, `-`, `<`, `>`, `=`, `length`, `equal?`, `even?` y
  `apply`, y usa `value` para dos funciones distintas (capítulos 6 y 10). El curso les da nombres
  castellanos para no pisar las primitivas del entorno.
- **operador tipográfico**: multiplicación, potencia y cociente se escriben con símbolos que no son
  identificadores cómodos; en Scheme son `*`, `expt` y `quotient`, o los nombres castellanos
  (`producto`, `potencia`, `cociente`).
- **«sin respuesta»**: el libro marca *No answer* tanto lo que en Scheme es un error (`car` de la
  vacía) como lo que en R5RS sí tiene valor: `cons` sobre un átomo da un par con punto, `null?` de un
  átomo da `#f`, `eq?` entre listas da `#f`, `(sub1 0)` da `-1`. Las leyes del libro son una
  disciplina para listas, no hechos de R5RS. En un ejercicio de «predecir el valor» la respuesta es
  la de R5RS: un valor, `error` o `no-termina`.
- **`no-termina`**: el ítem contiene un cálculo que no termina (`eternity`, `looking` con ciertos
  datos, `shuffle`, la expansión aplicativa de `mk-length`). En el sitio se ejecuta con Detener a
  mano, y en Verificar se pregunta como dato (`no-termina`), sin ejecutarlo.
- **error a propósito**: la tabla inicial del intérprete provoca un error con `(car '())`. En la
  Parte I los errores se devuelven como símbolos (proyecto 10).

### 1.2 Lo que el libro no cubre del plan

El libro no tiene cadenas, caracteres, vectores, `let`, `letrec`, `let` con nombre, recursión de
cola, acumuladores, `map` ni `delay`/`force`. Tampoco árboles binarios explícitos, árboles n-arios
ni grafos: sus «árboles» son listas anidadas (capítulo 5), pares anidados (capítulo 9) y
expresiones (capítulo 6). Del capítulo 1 del curso cubre solo 1.3, 1.4, 1.6 y 1.8; del capítulo 6,
solo la recursión sin nombres (6.7) y la no terminación (6.1), sin flujos ni cálculo lambda en
notación matemática.

## 2. Licencia

| Material | Aviso (textual) | Fuente | Consecuencia |
|---|---|---|---|
| El libro completo (texto, diálogos, programas, dibujos) | "© 1996 Massachusetts Institute of Technology All rights reserved. No part of this book may be reproduced in any form by any electronic or mechanical means (including photocopying, recording, or information storage and retrieval) without permission in writing from the publisher." | Página de derechos, `00-front-matter.md` | **Todos los derechos reservados.** Solo se toman ideas: ningún marco, enunciado, dato ni párrafo se copia ni se traduce. Los ejercicios del curso se escriben de cero, con otros datos (no la comida del libro), y se cita el origen («Basado en *The Little Schemer*, `TLS-rember`») |
| Las formas didácticas (diálogo, mandamientos, familias de funciones) | — | — | Un método no es objeto de derecho de autor, pero su expresión sí: no se calcan la numeración ni los nombres de los mandamientos ni el formato de dos columnas. Se reformulan como reglas propias del curso |
| Copia local en `libros/` | — | `libros/README.md` | Copia personal de referencia, ignorada por git; nunca se publica en el sitio ni se enlaza desde él |

## 3. Inventario completo

Una fila por ítem, agrupadas por **capítulo del libro** y en el orden del texto, como en
[maclennan.md](maclennan.md): aquí el orden importa porque cada función sale de la anterior.
Prefijos de `id`:

- `TLS-<nombre>`: una función que el libro construye, por su nombre en el libro. `*` se escribe
  `-star` y `&co` se escribe `-co` (`TLS-rember-star`, `TLS-multirember-co`), porque el chequeo del
  catálogo borra los asteriscos. Los operadores aritméticos llevan nombre castellano (`TLS-suma`,
  `TLS-resta`, `TLS-producto`, `TLS-potencia`, `TLS-cociente`, `TLS-mayor`, `TLS-menor`,
  `TLS-igual`), y las funciones de la misma familia que aparecen juntas comparten fila. `value`
  se define cinco veces y lleva un sufijo (`TLS-value-infijo`, `TLS-value-prefijo`,
  `TLS-value-selectores`, `TLS-value-meaning`; la del capítulo 8 va con `TLS-atom-to-function`); las
  acciones del intérprete del capítulo 10 pierden el asterisco inicial (`TLS-const`).
- `TLS-c.n-c.m`: una secuencia de marcos, del `c.n` al `c.m`, que forma un ejercicio de «predecir
  el valor» o una pregunta.
- `TLS-mandamiento-N`: el mandamiento N, en el marco donde se enuncia. El primero y el cuarto se
  revisan dos veces: sus versiones son `-1a`, `-1b`, `-1c` y `-4a`, `-4b`, `-4c`.
- `TLS-ley-<primitiva>`: las cinco leyes (`car`, `cdr`, `cons`, `null`, `eq`).

Columnas: **tipo** es ejemplo (el libro desarrolla la función con una traza o un recorrido completo),
ejercicio (el libro pide escribirla y da la respuesta en el marco siguiente), predecir (una secuencia
de marcos «¿cuál es el valor?», que pasa al Formato 2 de Verificar), pregunta (clasificar, nombrar
una función dada o explicar, sin programar) o regla (mandamiento o ley); **dif.** de 1 a 3;
**efectos** dice «puro» y, después de punto y coma, las palabras clave de la sección 1.1 que el ítem
necesita al pasar a R5RS; **duplicado de** remite a L-99 (`L-99 Pnn`), a los ítems de los otros
bancos con sus prefijos (`ML-…` en [maclennan.md](maclennan.md), `TSPL-…` en [tspl4.md](tspl4.md),
`TYS-…` en [fixnum-days.md](fixnum-days.md), `HtDP2e-…`, `CS2500-…`, `CS017-…`, `COMP210-…`, `C311-…`
en [htdp-indiana.md](htdp-indiana.md), `61A-…`, `CS3-…`, `PY-…` en
[berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md), `L…-ej…`, `6090-…` en [mit-6001.md](mit-6001.md),
`UA…`, `UCO…`, `CHI-…`, `FRBA…`, `TEC-…`, `NAV-…`, `UNAM-…`, `PRE-…` en
[cursos-en-castellano.md](cursos-en-castellano.md), `PDR-RES-…` en
[ejercicios-resueltos.md](ejercicios-resueltos.md)) y al material de la FRSF citado en
[cursos-anteriores.md](../cursos-anteriores.md) (`FRSF-…`); `[?]` marca una equivalencia dudosa o
parcial, y un id como `1-3-03` es un ejercicio ya escrito del curso. **ubicación** es una sección de
la Parte I (`I N.M`), un proyecto (`I 7` a `I 10`), otra parte (`II`, `III`, `IV`) o `fuera: razón`.

### Capítulo 1 — Toys

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-1.1-1.19 | Decidir si cada dato dado es un átomo, una lista o una S-expresión (palabras, números, un símbolo con signos, listas anidadas, la lista vacía, una lista de listas vacías) y contar y nombrar los elementos del primer nivel de dos listas | S-expresiones | predecir | 1 | puro; **`atom?`** (para el libro la lista vacía no es átomo) | TYS-2.4-ej1 [?] | I 1.4 | 04, Q 1.1–1.19 |
| TLS-1.20-1.37 | Predecir `car` y `cdr` sobre listas planas y anidadas, y sus composiciones; los casos sobre un átomo o sobre la lista vacía no tienen valor; decir qué argumentos aceptan | `car`/`cdr` | predecir | 1 | puro; **«sin respuesta»** (son `error`) | HtDP2e-ej-185, 61A-L4.2, UA-P01-E2, CS3-su98-mt1-P3, PY-fa22-lab10.wwsd-lists | I 1.3 | 04, Q 1.20–1.37 |
| TLS-ley-car | Ley: `car` solo está definido para listas no vacías | primitivas de listas | regla | 1 | puro; en R5RS vale para cualquier par | HtDP2e-ej-136 | I 3.1 | 04, Q 1.23; 01 |
| TLS-ley-cdr | Ley: `cdr` solo está definido para listas no vacías, y el `cdr` de una lista no vacía es otra lista | primitivas de listas | regla | 1 | puro; en R5RS vale para cualquier par, y el `cdr` de un par impropio no es lista | HtDP2e-ej-136 | I 3.1 | 04, Q 1.32; 01 |
| TLS-1.38-1.47 | Predecir `cons` de un átomo y de una lista sobre una lista, sobre la lista vacía y sobre un átomo; combinar `cons` con `car` y `cdr` de otra lista | `cons` | predecir | 1 | puro; **«sin respuesta»** (`cons` sobre un átomo da un par con punto) | 61A-L4.2, 61A-MT1-2.P1b, PY-fa22-lab10.wwsd-lists | I 1.3 | 04, Q 1.38–1.47 |
| TLS-ley-cons | Ley: `cons` recibe dos argumentos, el segundo una lista, y devuelve una lista | primitivas de listas | regla | 1 | puro; falsa en R5RS (el segundo argumento puede ser cualquier valor); vale como regla para construir listas propias | HtDP2e-ej-136 | I 3.1 | 04, Q 1.45; 01 |
| TLS-1.48-1.51 | Predecir `null?` sobre la lista vacía (escrita con `quote`), sobre una lista y sobre un átomo | `null?` | predecir | 1 | puro; **«sin respuesta»** (`null?` de un átomo da `#f`) | FRSF-carcdr-ej6 [?] | I 1.3 | 04, Q 1.48–1.51 |
| TLS-ley-null | Ley: `null?` solo está definido para listas | primitivas de listas | regla | 1 | puro; falsa en R5RS: `null?` acepta cualquier valor | — | I 3.1 | 04, Q 1.51; 01 |
| TLS-atom? | Definir `atom?`, verdadero para lo que no es par ni lista vacía, y comprobar que la lista vacía no es átomo (definición del prefacio y de una nota del capítulo 1) | predicados de tipo | ejercicio | 1 | puro; **`atom?`** | TSPL-2.7.1, CS3-fa96-mt2-P4 | I 1.6 | 03; 04, Q 1.55 |
| TLS-1.52-1.60 | Predecir `atom?` sobre un símbolo, sobre una lista, y sobre el `car`, el `cdr` y el `car` del `cdr` de listas dadas | átomos | predecir | 1 | puro; **`atom?`** | CS3-fa96-mt2-P4 | I 1.6 | 04, Q 1.52–1.60 |
| TLS-1.61-1.69 | Predecir `eq?` entre dos átomos iguales y distintos, entre dos listas, entre dos números, y entre partes de una lista | `eq?` | predecir | 1 | puro; **`eq?` con números**; **«sin respuesta»** (`eq?` entre listas da `#f`) | L9-ej6, TSPL-2.7-ej6, UCO-P2-E2 | I 1.4 | 04, Q 1.61–1.69 |
| TLS-ley-eq | Ley: `eq?` recibe dos átomos no numéricos | primitivas | regla | 1 | puro; en R5RS `eq?` acepta cualquier valor; con números se usa `eqv?` o `=` | L9-ej6 | I 3.1 | 04, Q 1.66; 01 |

### Capítulo 2 — Do It, Do It Again, and Again, and Again…

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-lat? | Predicado «lista de átomos»: cuatro predicciones antes de ver la definición (una lista vacía incluida); después la definición, recorrida línea por línea de `cond` sobre una lista que da verdadero y otra que da falso; por qué `else` va última | primera recursión sobre listas | ejemplo | 1 | puro; **`atom?`** | CHI-EJ-4.1 [?] | I 1.8 | 05, Q 2.1–2.47 |
| TLS-2.48-2.51 | Predecir `or` de dos preguntas `null?` (y una `atom?`) sobre listas dadas; describir qué hace `or` | `or` | predecir | 1 | puro; **`atom?`** | 61A-L1b.1, PY-sp23-lab11.wwsd | I 1.6 | 05, Q 2.48–2.51 |
| TLS-member? | Pertenencia de un átomo a una lista de átomos, con `or` en la cláusula `else`: la definición dada y recorrida dos veces en un caso verdadero y una vez en uno falso, anotando el valor de cada llamada al volver | pertenencia | ejemplo | 1 | puro | ML-3.17, PDR-RES-003, FRSF-rkt01-molde2, NAV-9.10, HtDP2e-ej-134 | I 3.2 | 05, Q 2.52–2.122 |
| TLS-mandamiento-1a | Primera versión del primer mandamiento: la primera pregunta de toda función es si la lista es vacía | diseño de la recursión | regla | 1 | puro | FRSF-rkt01 [?] | I 1.8 | 05, Q 2.56–2.57 |

### Capítulo 3 — Cons the Magnificent

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-rember | La lista sin la primera aparición de un átomo (nombre sugerido `sin-primero`): cuatro ejemplos, el diseño pregunta por pregunta, una primera versión que pierde los átomos anteriores, su corrección con `cons`, un recorrido completo que arma el resultado a la vuelta y, al final, la versión con un solo `cond` y por qué no se escribe así desde el principio | quitar de una lista | ejemplo | 1 | puro | C311-a1-3, TEC-T1-2.4 [?], NAV-9.11 [?] | I 3.2 | 06, Q 3.1–3.87 |
| TLS-mandamiento-2 | Segundo mandamiento: las listas se construyen con `cons` | diseño de la recursión | regla | 1 | puro | — | I 1.8 | 06, Q 3.43 |
| TLS-firsts | La lista de los primeros elementos de cada sublista (nombre sugerido `primeros`): ejemplos, uno con la lista vacía y otro con sublistas como primeros; el esqueleto justificado línea por línea; el «elemento típico» del resultado; la recursión sin el caso base todavía, y las tres maneras de recoger los `cons` pendientes | construir listas | ejemplo | 1 | puro | ML-6.3 [?] | I 3.5 | 06, Q 3.88–3.121 |
| TLS-mandamiento-3 | Tercer mandamiento: para construir una lista, describir el primer elemento típico y agregarlo con `cons` a la recursión natural | diseño de la recursión | regla | 1 | puro | FRSF-rkt01 [?] | I 3.5 | 06, Q 3.107 |
| TLS-insertR | Insertar un átomo nuevo a la derecha de la primera aparición de otro: tres ejemplos, las preguntas sobre la lista, dos versiones equivocadas (una que borra el viejo, otra que lo reemplaza) y la correcta | insertar en una lista | ejercicio | 1 | puro | — | I 3.5 | 06, Q 3.122–3.141 |
| TLS-insertL | Lo mismo a la izquierda; la simplificación que agrega el nuevo con `cons` sobre la lista entera | insertar en una lista | ejercicio | 1 | puro | — | I 3.5 | 06, Q 3.142–3.143 |
| TLS-subst | Reemplazar la primera aparición de un átomo por otro; coincide con una de las versiones equivocadas de `insertR` | reemplazar | ejercicio | 1 | puro | — | I 3.5 | 06, Q 3.144–3.145 |
| TLS-subst2 | Reemplazar la primera aparición de cualquiera de dos átomos; una versión con dos cláusulas y otra con `or` | reemplazar | ejercicio | 1 | puro | — | I 3.5 | 06, Q 3.146–3.147 |
| TLS-multirember | La lista sin ninguna aparición de un átomo (nombre sugerido `sin-todos`): se escribe a partir de un esqueleto y se recorre paso a paso, juntando al final los `cons` pendientes | quitar de una lista | ejemplo | 1 | puro | PY-sp21-lab10.remove, TSPL-2.8-ej5, FRSF-guia2-ej29 [?] | I 3.5 | 06, Q 3.148–3.179 |
| TLS-multiinsertR | Insertar a la derecha de todas las apariciones | insertar en una lista | ejercicio | 1 | puro | — | I 3.5 | 06, Q 3.180 |
| TLS-multiinsertL | Insertar a la izquierda de todas las apariciones: una versión dada que recurre sobre la misma lista y no termina (predecir `no-termina` y explicar por qué), y la corrección | insertar, terminación | ejercicio | 2 | puro; **`no-termina`** | C311-a1-2 | I 3.5 | 06, Q 3.181–3.183 |
| TLS-mandamiento-4a | Primera versión del cuarto mandamiento: al recurrir, cambiar al menos un argumento, acercarlo a la terminación y probarlo en la condición de terminación (`cdr` con `null?`) | terminación | regla | 1 | puro | — | I 1.8 | 06, Q 3.183 |
| TLS-multisubst | Reemplazar todas las apariciones de un átomo por otro | reemplazar | ejercicio | 1 | puro | 61A-L2.2, PDR-RES-009, FRSF-guia2-ej19, HtDP2e-ej-165, COMP210-S03-HW4-1 | I 3.5 | 06, Q 3.184 |

### Capítulo 4 — Numbers Games

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-4.1-4.11 | Los números como átomos; el libro se limita a los naturales; predecir el sucesor, el predecesor (también el de cero) y la prueba de cero | naturales | predecir | 1 | puro; **`add1`/`sub1`**; **«sin respuesta»** (el predecesor de cero da `-1`) | CS2500-S23-Lab6-1 [?], COMP210-S03-Lab04 [?] | I 2.5 | 07, Q 4.1–4.11 |
| TLS-suma | La suma de naturales escrita solo con prueba de cero, sucesor y predecesor; la prueba de cero hace el papel de `null?` y el sucesor el de `cons` | aritmética de Peano | ejercicio | 1 | puro; **`add1`/`sub1`**; **nombre de primitiva** | HtDP2e-ej-150, ML-1.8, 6090-HW2-3 | I 1.8 | 07, Q 4.12–4.15 |
| TLS-resta | La resta de naturales con predecesor, y describir cómo calcula; la resta que daría negativo no tiene valor | aritmética de Peano | ejercicio | 1 | puro; **`add1`/`sub1`**; **nombre de primitiva** | — | I 1.8 | 07, Q 4.16–4.20 |
| TLS-4.21-4.25 | Decidir cuáles de cinco listas son tuplas (listas de números), la vacía incluida | definición de datos | pregunta | 1 | puro | HtDP2e-ej-130 [?] | I 3.1 | 07, Q 4.21–4.25 |
| TLS-addtup | La suma de una tupla: el valor del caso base cuando se construye un número con `+`; las definiciones recursivas de lista de átomos, de tupla y de natural, puestas en paralelo; la última línea comparada con la de `rember` | reducir | ejemplo | 1 | puro | FRSF-rkt01-molde1, 6090-HW4-3 | I 1.8 | 07, Q 4.26–4.52 |
| TLS-mandamiento-1b | Primera revisión del primer mandamiento: dos preguntas para una lista de átomos y dos para un natural (`zero?` y `else`) | diseño de la recursión | regla | 1 | puro | — | I 2.5 | 07, Q 4.45–4.46 |
| TLS-producto | El producto de naturales como sumas repetidas, con el caso base justificado | aritmética de Peano | ejercicio | 1 | puro; **operador tipográfico**; **`add1`/`sub1`** | HtDP2e-ej-151, ML-1-ej6 | I 1.8 | 07, Q 4.53–4.59 |
| TLS-mandamiento-4b | Primera revisión del cuarto mandamiento: con números se recurre con el predecesor y se prueba con `zero?` | terminación | regla | 1 | puro | — | I 2.5 | 07, Q 4.57 |
| TLS-4.60-4.73 | Seguir el producto de 12 por 3 llamada por llamada, contar las sumas pendientes y argumentar con una cadena de igualdades que la función multiplica; el libro dice que la técnica sirve para escribir funciones y para justificarlas | traza, razonamiento ecuacional | predecir | 1 | puro; **operador tipográfico** | ML-1.5, ML-1-ej6 | I 2.6 | 07, Q 4.60–4.73 |
| TLS-mandamiento-5 | Quinto mandamiento: el valor de la línea de terminación es el neutro de la operación que construye el resultado (0 para `+`, 1 para el producto, `()` para `cons`) | diseño de la recursión | regla | 1 | puro | — | I 3.4 | 07, Q 4.74 |
| TLS-tup+ | Sumar dos tuplas elemento a elemento: primero para tuplas del mismo largo (cuatro preguntas posibles sobre dos listas, de las que bastan dos), después para largos distintos, y la simplificación final | recursión sobre dos listas | ejercicio | 2 | puro | 6090-HW5-1, TEC-EX-23 [?], C311-a1-6 [?] | I 3.5 | 07, Q 4.75–4.103 |
| TLS-mayor | «Mayor que» entre naturales con `zero?` y predecesor: una primera versión que falla cuando los números son iguales, el recorrido que lo muestra y la corrección que invierte el orden de las dos preguntas | comparar naturales, orden de las cláusulas | ejercicio | 2 | puro; **`add1`/`sub1`**; **nombre de primitiva** | ML-8.40 [?] | I 2.5 | 07, Q 4.104–4.124 |
| TLS-menor | «Menor que» con tres predicciones previas | comparar naturales | ejercicio | 1 | puro; **`add1`/`sub1`**; **nombre de primitiva** | ML-8.40 | I 2.5 | 07, Q 4.125–4.128 |
| TLS-igual | La igualdad de naturales dada por recursión, reescrita con «menor» y «mayor»; hay una igualdad para números y otra (`eq?`) para los demás átomos | comparar naturales | ejercicio | 1 | puro; **nombre de primitiva** | ML-8.39 | I 2.5 | 07, Q 4.129–4.130 |
| TLS-potencia | La potencia de naturales con tres predicciones previas, usando el producto | aritmética de Peano | ejercicio | 1 | puro; **operador tipográfico** | ML-1.6, HtDP2e-ej-418, CS2500-S23-Lab10-mp1, CHI-EJ-1.4..1.10 | I 1.8 | 07, Q 4.131–4.134 |
| TLS-cociente | Una función dada con nombre oculto y una recursión «rara» (resta el divisor y suma uno): decir qué calcula, darle nombre (el cociente) y desarrollar un caso con igualdades | aritmética, recursión que no usa el predecesor | pregunta | 2 | puro; **operador tipográfico** | ML-1.10, FRBA08-G3-1.14 | I 1.8 | 07, Q 4.135–4.143 |
| TLS-length | Largo de una lista de átomos, con dos ejemplos | reducir | ejercicio | 1 | puro; **nombre de primitiva** | L-99 P04, TSPL-2.8-ej2, FRSF-guia2-ej3 | I 1.8 | 07, Q 4.144–4.146 |
| TLS-pick | El elemento de una posición, contando desde 1; la posición 0 no tiene valor | seleccionar | ejercicio | 1 | puro; **«sin respuesta»** | L-99 P03, FRSF-guia2-ej7 [?] | I 1.8 | 07, Q 4.147–4.149 |
| TLS-rempick | La lista sin el elemento de una posición; se reescribe con `one?` | seleccionar | ejercicio | 1 | puro | L-99 P20 | I 3.2 | 07, Q 4.150–4.151, 4.162 |
| TLS-4.152-4.154 | Predecir `number?` sobre un símbolo y un número; por qué `number?` no se puede escribir con las otras primitivas | predicados de tipo | predecir | 1 | puro | UCO-P2-E1 | I 1.2 | 07, Q 4.152–4.154 |
| TLS-no-nums | La lista de átomos sin sus números | filtrar a mano | ejercicio | 1 | puro | CS017-F17-HW3-1 [?] | I 3.5 | 07, Q 4.155 |
| TLS-all-nums | La tupla de los números de una lista de átomos | filtrar a mano | ejercicio | 1 | puro | — | I 3.5 | 07, Q 4.156 |
| TLS-eqan? | Igualdad de dos átomos: `=` si los dos son números, falso si solo uno lo es, `eq?` si ninguno; reemplazar `eq?` por esta función en las funciones anteriores | igualdad | ejercicio | 1 | puro; en R5RS `eqv?` ya hace esto con exactos | UCO-P2-E2 [?], TSPL-2.7-ej6 [?] | I 3.6 | 07, Q 4.157–4.158 |
| TLS-occur | Cuántas veces aparece un átomo en una lista de átomos | contar | ejercicio | 1 | puro | C311-F15-a1-4, UCO13-P4-E21 [?] | I 3.4 | 07, Q 4.159 |
| TLS-one? | ¿Es 1 un natural?: con `zero?` y predecesor, con un `cond` de una sola cláusula `else`, y simplificado sin `cond` | simplificar condicionales | ejercicio | 1 | puro | HtDP2e-ej-112 [?] | I 1.6 | 07, Q 4.160–4.161 |

### Capítulo 5 — *Oh My Gawd*: It's Full of Stars

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-rember-star | Quitar todas las apariciones de un átomo en una lista anidada, a cualquier profundidad: dos ejemplos, un esqueleto de tres cláusulas, y la observación de que ahora se recurre también sobre el `car` | listas anidadas | ejercicio | 2 | puro; **`atom?`** | — | I 4.5 | 08, Q 5.1–5.5 |
| TLS-insertR-star | Insertar a la derecha de todas las apariciones, a cualquier profundidad | listas anidadas | ejercicio | 2 | puro; **`atom?`** | — | I 4.5 | 08, Q 5.6–5.7 |
| TLS-mandamiento-1c | Versión final del primer mandamiento: tres preguntas para una lista de S-expresiones (`null?`, `atom?` del `car` y `else`) | diseño de la recursión | regla | 1 | puro; **`atom?`** | — | I 4.5 | 08, Q 5.8–5.9 |
| TLS-5.8-5.14 | Comparar las funciones «estrella» entre sí y con `multirember`: cuántas preguntas hacen, sobre qué recurren y por qué (las tres formas de una lista de S-expresiones) | listas anidadas | pregunta | 1 | puro | — | I 4.5 | 08, Q 5.8–5.14 |
| TLS-mandamiento-4c | Versión final del cuarto mandamiento: con listas de S-expresiones se recurre sobre el `car` y el `cdr` | terminación | regla | 1 | puro; **`atom?`** | — | I 4.5 | 08, Q 5.14–5.15 |
| TLS-occur-star | Contar las apariciones de un átomo a cualquier profundidad; primero se predice el valor con un nombre provisorio y se busca uno mejor | listas anidadas | ejercicio | 2 | puro; **`atom?`** | UCO13-P4-E10, HtDP2e-mp-19.3, HtDP2e-ej-376 | I 4.5 | 08, Q 5.16–5.18 |
| TLS-subst-star | Reemplazar todas las apariciones de un átomo a cualquier profundidad | listas anidadas | ejercicio | 2 | puro; **`atom?`** | 61A-H4.5, PY-sp15-hw8.substitute, HtDP2e-ej-319, UCO13-P4-E13, UA-P07-E4 | I 4.5 | 08, Q 5.19–5.20 |
| TLS-insertL-star | Insertar a la izquierda de todas las apariciones, a cualquier profundidad | listas anidadas | ejercicio | 2 | puro; **`atom?`** | — | I 4.5 | 08, Q 5.21–5.22 |
| TLS-member-star | Pertenencia a cualquier profundidad, con `or`; cuál de dos apariciones encuentra primero | listas anidadas | ejercicio | 2 | puro; **`atom?`** | CS3-sp92-f-P5d, UCO-T5-EJ [?] | I 4.5 | 08, Q 5.23–5.26 |
| TLS-leftmost | El átomo más a la izquierda de una lista anidada: cuatro predicciones (dos sin valor), la descripción de su dominio (listas no vacías que no contienen la vacía) y por qué le bastan dos preguntas | listas anidadas, funciones parciales | ejercicio | 2 | puro; **`atom?`**; **«sin respuesta»** (son `error`) | CHI-EJ-4.2 [?] | I 4.5 | 08, Q 5.27–5.34 |
| TLS-5.35-5.42 | Predecir `and` de `atom?` y `eq?` sobre listas dadas, dar un ejemplo en que sea verdadero, describir `and` y `or`, y verlos como abreviaturas de `cond` que pueden no evaluar su segundo argumento | `and`/`or` | predecir | 1 | puro; **`atom?`** | PY-sp23-lab11.wwsd, TSPL-3.1.1 [?], TSPL-3.1.2 [?] | I 1.6 | 08, Q 5.35–5.42 |
| TLS-eqlist? | Igualdad de dos listas de S-expresiones: cinco predicciones; por qué hay nueve casos (tres formas por argumento); una versión con nueve preguntas y su simplificación | recursión sobre dos listas, igualdad | ejercicio | 2 | puro; **`atom?`** | HtDP2e-ej-401, COMP210-S03-HW6-4, 61A-H5.10 [?], ML-3-ej6 [?] | I 4.5 | 08, Q 5.43–5.56 |
| TLS-equal? | Igualdad de dos S-expresiones con cuatro preguntas, simplificada; `eqlist?` reescrita con ella (recursión mutua) | igualdad, recursión mutua | ejercicio | 2 | puro; **`atom?`**; **nombre de primitiva** (el curso la llama `iguales?`) | HtDP2e-ej-401, 61A-H5.10 [?] | I 4.5 | 08, Q 5.57–5.65 |
| TLS-mandamiento-6 | Sexto mandamiento: simplificar solo cuando la función ya es correcta | diseño de la recursión | regla | 1 | puro | — | I 3.2 | 08, Q 5.65 |
| TLS-5.66-5.76 | `rember` generalizada a S-expresiones con la igualdad nueva; las dos ramas iguales se funden y el `cond` interno sube al externo; por qué `insertL*` no admite esa simplificación; qué funciones pueden cambiar `eq?` por la igualdad general | simplificar | ejercicio | 2 | puro; **`atom?`** | — | I 3.6 | 08, Q 5.66–5.76 |

### Capítulo 6 — Shadows

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-6.1-6.16 | Decidir si varios datos son expresiones aritméticas (un número, un símbolo, una expresión infija con suma, producto y potencia); distinguir la expresión de su representación citada como lista; cuántas subexpresiones tiene una expresión | expresiones como datos | pregunta | 1 | puro | HtDP2e-ej-351 [?] | I 4.6 | 09, Q 6.1–6.16 |
| TLS-numbered? | ¿Es una expresión infija con números, suma, producto y potencia?: las preguntas sobre la forma del dato, una versión que mira cada subexpresión y su simplificación cuando ya se sabe que el dato es una expresión | expresiones como datos | ejercicio | 2 | puro; **`atom?`** | CS017-F07-HW4-7 [?] | I 4.6 | 09, Q 6.17–6.38 |
| TLS-value-infijo | El valor de una expresión aritmética infija, con tres predicciones previas | evaluar expresiones | ejercicio | 2 | puro; **`atom?`**; **operador tipográfico**; **nombre de primitiva** (el curso la llama `valor`) | ML-5-ej5, 61A-LIB-calc [?] | I 4.6 | 09, Q 6.39–6.49 |
| TLS-mandamiento-7 | Séptimo mandamiento: recurrir sobre las subpartes de la misma naturaleza (sublistas de una lista, subexpresiones de una expresión) | diseño de la recursión | regla | 1 | puro | — | I 4.5 | 09, Q 6.48 |
| TLS-value-prefijo | Otra representación, prefija; reescribir el valor para ella; una primera versión que recurre sobre el `cdr` y falla, y su corrección | representaciones | ejercicio | 2 | puro; **`atom?`**; **operador tipográfico** | ML-5-ej6 [?] | I 4.6 | 09, Q 6.50–6.66 |
| TLS-value-selectores | Selectores de la primera y la segunda subexpresión y del operador; el valor escrito con ellos; para cambiar de representación basta cambiar los selectores | ocultar la representación | ejemplo | 2 | puro; **`atom?`**; **operador tipográfico** | ML-5-ej8, HtDP2e-ej-351, 61A-LIB-calc, CS017-F07-HW4-7 | I 4.6 | 09, Q 6.67–6.75 |
| TLS-mandamiento-8 | Octavo mandamiento: usar funciones auxiliares para abstraerse de las representaciones | representaciones | regla | 1 | puro | — | I 4.6 | 09, Q 6.75 |
| TLS-sero? | Los naturales representados como listas de listas vacías: prueba de cero, sucesor, predecesor y la suma escrita con ellas, igual que en el capítulo 4 | representaciones, aritmética de Peano | ejercicio | 2 | puro | ML-5.21, 61A-F2.P8a | I 4.1 | 09, Q 6.76–6.91 |
| TLS-6.92-6.96 | Predecir `lat?` sobre una lista de números en esa representación: la respuesta muestra que una función escrita para la representación anterior no respeta la abstracción («sombras») | representaciones | predecir | 2 | puro; **`atom?`** | — | I 4.1 | 09, Q 6.92–6.96 |

### Capítulo 7 — Friends and Relations

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-set? | ¿Es un conjunto (una lista sin repetidos)?: predicciones (una lista con números incluida), la definición y su simplificación | conjuntos | ejercicio | 1 | puro; **`eq?` con números** (usar la igualdad general) | TEC-EX-22, UA-P03-E2b | I 3.8 | 10, Q 7.1–7.7 |
| TLS-makeset | Convertir una lista en conjunto: con pertenencia (conserva la última aparición) y con `multirember` (conserva la primera); seguir las dos sobre la misma lista | conjuntos | ejercicio | 1 | puro | FRSF-guia2-ej18, PDR-RES-008, 61A-L1b.4, PY-sp23-hw09.no-repeats, FRBA08-G3-1.10, NAV-9.2, UNAM-P3-E2 | I 3.8 | 10, Q 7.8–7.15 |
| TLS-subset? | ¿Un conjunto está incluido en otro?: con `cond` y con `and` | conjuntos | ejercicio | 1 | puro | ML-4.27 | I 3.8 | 10, Q 7.16–7.20 |
| TLS-eqset? | ¿Dos conjuntos son iguales?: inclusión en los dos sentidos, con `cond` y como una sola expresión | conjuntos | ejercicio | 1 | puro | ML-4.27 [?] | I 3.8 | 10, Q 7.21–7.24 |
| TLS-intersect? | ¿Dos conjuntos tienen algún elemento en común?: con `cond` y con `or`; comparación con `subset?` | conjuntos | ejercicio | 1 | puro | — | I 3.8 | 10, Q 7.25–7.28 |
| TLS-intersect | La intersección de dos conjuntos | conjuntos | ejercicio | 1 | puro | ML-4.28, FRBA08-G3-1.2, HtDP2e-ej-393, TEC-EX-22 | I 3.8 | 10, Q 7.29–7.30 |
| TLS-union | La unión de dos conjuntos | conjuntos | ejercicio | 1 | puro | C311-a2-2, CS2500-S23-HW9-8, TEC-EX-22, HtDP2e-ej-393 | I 3.8 | 10, Q 7.31–7.32 |
| TLS-xxx | Una función dada sin nombre: decir qué calcula (la diferencia de conjuntos) y darle nombre | conjuntos | pregunta | 1 | puro | ML-4.25, C311-a1-16 | I 3.8 | 10, Q 7.33 |
| TLS-intersectall | La intersección de una lista no vacía de conjuntos | conjuntos | ejercicio | 2 | puro | ML-4.29 [?] | I 3.8 | 10, Q 7.34–7.36 |
| TLS-a-pair? | ¿Es una lista de exactamente dos S-expresiones?: predicciones y definición | pares | ejercicio | 1 | puro; **`atom?`** | — | I 4.1 | 10, Q 7.37–7.41 |
| TLS-first | Primer y segundo elemento de un par, constructor de un par y tercer elemento de una lista: las funciones que esconden la representación de los pares | registros | ejercicio | 1 | puro; **nombre de primitiva** (`first`, `second` y `third` existen en otros dialectos) | 1-3-03 [?] | I 4.1 | 10, Q 7.42–7.48 |
| TLS-rel | ¿Es una relación (un conjunto de pares)?: predicciones | relaciones | predecir | 1 | puro | — | I 3.9 | 10, Q 7.49–7.52 |
| TLS-fun? | ¿Una relación es una función finita? (los primeros de los pares no se repiten); con `firsts` y `set?` | funciones finitas | ejercicio | 1 | puro | ML-4-ej8, ML-4.92 | I 3.9 | 10, Q 7.53–7.58 |
| TLS-revrel | La relación inversa: primero directa, después con `build`, `first` y `second`, después con una función auxiliar que invierte un par | funciones finitas, representaciones | ejercicio | 1 | puro | ML-4.85 | I 3.9 | 10, Q 7.59–7.62 |
| TLS-fullfun? | ¿Es una función inyectiva? (los segundos no se repiten): con `seconds` y `set?`, y como «la inversa es función» | funciones finitas | ejercicio | 1 | puro | — | I 3.9 | 10, Q 7.63–7.70 |
| TLS-7.71 | Una receta de galletas como cierre humorístico del capítulo | — | — | — | — | — | fuera: no es un ejercicio | 10, Q 7.71 |

### Capítulo 8 — Lambda the Ultimate

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-rember-f | `rember` con la prueba de igualdad como argumento: predicciones con tres pruebas distintas (igualdad de números, `eq?`, igualdad general) y la definición, simplificada | funciones como argumento | ejercicio | 1 | puro | C311-F24-a1, UA06-C2-E3 | I 5.1 | 11, Q 8.1–8.14 |
| TLS-eq?-c | Una función que recibe un átomo y devuelve el predicado «es igual a ese átomo»; darle nombre al resultado de aplicarla; la palabra «currificar» | funciones como resultado, currificación | ejercicio | 1 | puro | PRE-3.3a, COMP210-S03-HW8-3, ML-6-ej4 | I 5.3 | 11, Q 8.15–8.26 |
| TLS-8.27-8.34 | `rember-f` currificada: recibe la prueba y devuelve una función de dos argumentos; nombrar sus aplicaciones a pruebas concretas y predecir sus valores | currificación | ejercicio | 2 | puro | — | I 5.3 | 11, Q 8.27–8.34 |
| TLS-insertL-f | `insertL` e `insertR` con la prueba como argumento, currificadas | funciones como argumento | ejercicio | 1 | puro | — | I 5.2 | 11, Q 8.35–8.37 |
| TLS-insert-g | Las dos funciones anteriores difieren solo en cómo arman el resultado: extraer esa diferencia como una función argumento (`seqL`, `seqR`) y escribir una sola función que inserta a la izquierda o a la derecha; definir las dos de antes con ella, también sin nombrar las funciones argumento | abstracción funcional | ejemplo | 2 | puro | — | I 5.2 | 11, Q 8.38–8.51 |
| TLS-8.52-8.57 | `subst` como caso de `insert-g` con otra función argumento; una función dada sin nombre que resulta ser `rember` (la función argumento descarta todo) | abstracción funcional | pregunta | 2 | puro | — | I 5.2 | 11, Q 8.52–8.57 |
| TLS-mandamiento-9 | Noveno mandamiento: abstraer los patrones comunes en una función nueva | abstracción funcional | regla | 1 | puro | — | I 5.2 | 11, Q 8.57 |
| TLS-atom-to-function | Del símbolo de un operador a la función que lo implementa, y el valor de una expresión del capítulo 6 reescrito con ella (otra aplicación del noveno mandamiento) | funciones como valores | ejercicio | 2 | puro; **operador tipográfico** | ML-5-ej5 [?] | I 5.1 | 11, Q 8.58–8.65 |
| TLS-multirember-f | `multirember` con la prueba como argumento, currificada; predecir una aplicación | funciones como argumento | ejercicio | 1 | puro | C311-F24-a1-4 [?] | I 5.4 | 11, Q 8.66–8.71 |
| TLS-multiremberT | Combinar la prueba y el átomo en un solo predicado (`eq?-tuna`) y quitar los elementos que lo cumplen: un filtro con la condición invertida | filtrar | ejercicio | 1 | puro | C311-F24-a1-4 | I 5.4 | 11, Q 8.72–8.78 |
| TLS-multirember-co | Una función que separa los elementos iguales a un átomo de los demás y entrega las dos listas a una función «colectora» que recibe como argumento: tres colectores de ejemplo (si la segunda lista es vacía, el largo de la primera, un tercero que se arma en cada paso) y el recorrido completo que muestra cómo se encadenan los colectores | colectores (estilo de paso de continuaciones) | ejemplo | 3 | puro | C311-a6 [?], PY-sp23-final.Q8 [?] | I 5.8 | 11, Q 8.79–8.96 |
| TLS-mandamiento-10 | Décimo mandamiento: para que una función devuelva varios valores a la vez, hacer que los entregue a un colector | colectores | regla | 2 | puro | — | I 5.8 | 11, Q 8.97 |
| TLS-multiinsertLR | Insertar un átomo a la izquierda de las apariciones de uno y a la derecha de las de otro, en una sola pasada | insertar en una lista | ejercicio | 1 | puro | — | I 3.5 | 11, Q 8.98–8.99 |
| TLS-multiinsertLR-co | Lo mismo con colector: la lista nueva y cuántas inserciones a izquierda y a derecha hubo; predecir con tres colectores | colectores | ejercicio | 3 | puro | C311-a6 [?] | IV | 11, Q 8.100–8.111 |
| TLS-even? | Paridad de un natural con cociente y producto | aritmética | ejercicio | 1 | puro; **nombre de primitiva**; **operador tipográfico** | — | I 2.5 | 11, Q 8.112 |
| TLS-evens-only-star | Quitar los impares de una lista anidada de números, a cualquier profundidad | listas anidadas | ejercicio | 2 | puro; **`atom?`** | — | I 4.5 | 11, Q 8.113–8.114 |
| TLS-evens-only-star-co | Lo mismo con colector, que recibe además el producto de los pares y la suma de los impares; un colector final y el valor para una lista dada | colectores sobre listas anidadas | ejercicio | 3 | puro; **`atom?`** | — | IV | 11, Q 8.115–8.126 |

### Capítulo 9 — …and Again, and Again, and Again, …

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-looking | Buscar un átomo siguiendo la lista como un mapa: cada número indica la posición del próximo elemento a mirar; predicciones, una lista con la que no termina, y la noción de «recursión no natural» (la llamada no es sobre una parte del argumento) y de función parcial | terminación, funciones parciales | ejercicio | 2 | puro; **`no-termina`** | — | I 6.1 | 12, Q 9.1–9.24 |
| TLS-eternity | La función parcial más pequeña: se llama a sí misma con el mismo argumento y nunca devuelve | no terminación | ejemplo | 1 | puro; **`no-termina`** | TSPL-2.8-ej1, L26-ej1, CS3-fa96-mt2-P7a | I 1.8 | 12, Q 9.25–9.28 |
| TLS-shift | Reacomodar un par cuyo primer componente es otro par, empujando el segundo componente interno hacia la derecha | pares anidados | ejercicio | 1 | puro | — | I 4.5 | 12, Q 9.29–9.32 |
| TLS-align | Aplicar `shift` hasta que el primer componente sea un átomo; por qué el argumento de la recursión no es más chico; buscar una medida que sí decrezca: contar átomos no alcanza (`length*`), dar más peso al primer componente sí (`weight*`) | terminación, medidas | ejercicio | 3 | puro; **`atom?`** | — | I 6.8 | 12, Q 9.33–9.49 |
| TLS-shuffle | Como `align` pero intercambiando los componentes: dar un argumento con el que no termina y concluir que no es total | terminación | predecir | 2 | puro; **`atom?`**; **`no-termina`** | — | I 6.1 | 12, Q 9.50–9.57 |
| TLS-C | La función de Collatz sobre naturales positivos: ¿es total? Nadie lo sabe | terminación | pregunta | 2 | puro | 61A-L11.4a, C311-a1-21 | I 6.1 | 12, Q 9.58 |
| TLS-A | La función de Ackermann: predecir valores chicos, decidir si es total aunque su recursión no sea natural, y ver que con argumentos apenas mayores el cálculo no termina en la práctica | terminación, crecimiento | predecir | 2 | puro; **`no-termina`** (en la práctica) | UCO13-P3-E10, UNAM-P2-E1, COMP210-S03-Lab10, C311-a2-13 | I 6.1 | 12, Q 9.59–9.67 |
| TLS-will-stop? | El problema de la detención: suponer escrita una función que decide si otra termina con la lista vacía y construir una función con la que esa suposición lleva a una contradicción | indecidibilidad | ejemplo | 3 | puro; **`no-termina`** | L26-ej5, L26-ej6 | III | 12, Q 9.68–9.91 |
| TLS-9.92-9.124 | Sin `define`, el largo no puede llamarse a sí mismo: armar a mano el largo para listas de hasta 0, 1 y 2 elementos poniendo `eternity` al fondo; abstraer la parte común en una función que fabrica la versión siguiente (`mk-length`) y ver que haría falta una torre infinita de aplicaciones | recursión sin nombres | ejercicio | 3 | puro; **`no-termina`** (con listas más largas que la torre) | L26-ej7 [?], ML-8-ej11 [?] | I 6.7 | 12, Q 9.92–9.124 |
| TLS-9.125-9.144 | Pasar la fábrica a sí misma en lugar de `eternity`, y usar ese argumento para crear la llamada siguiente: el largo completo; luego, al extraer la autoaplicación para recuperar la forma del largo, el cálculo con orden aplicativo no termina (predecir y explicar) | autoaplicación, orden de evaluación | predecir | 3 | puro; **`no-termina`** | ML-8.26 [?], L26-ej11 [?] | I 6.7 | 12, Q 9.125–9.144 |
| TLS-Y | Envolver la autoaplicación en una `lambda` de un argumento (expansión η) para demorarla, sacar la función que se parece al largo como parámetro y separar lo que queda: el combinador Y para orden aplicativo; por qué funciona; qué da aplicarlo a sí mismo | combinador Y | ejemplo | 3 | puro; **`no-termina`** (`(Y Y)`) | L26-ej7, L26-ej11, ML-8-ej11, ML-8.26, ML-12-ej3 | I 6.7 | 12, Q 9.145–9.159 |

### Capítulo 10 — What Is the Value of All of This?

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| TLS-lookup-in-entry | Una entrada es un par de listas del mismo largo (nombres sin repetir y valores): construirla y buscar el valor de un nombre, con una función de respaldo como argumento para cuando no está | funciones finitas | ejercicio | 2 | puro | ML-4-ej10 [?] | I 3.9 | 13, Q 10.1–10.7 |
| TLS-lookup-in-table | Una tabla (entorno) es una lista de entradas: extenderla y buscar un nombre en la primera entrada que lo tenga | entornos | ejercicio | 2 | puro | ML-4-ej10, ML-11.5 | I 10 | 13, Q 10.8–10.12 |
| TLS-10.13-10.24 | Predecir el valor de expresiones dadas como datos: una aplicación de primitiva, un `cond`, una `lambda`, una aplicación de `lambda`, un identificador sin valor | programas como datos | predecir | 2 | puro; **«sin respuesta»** (son `error`) | ML-11-ej2 [?] | I 10 | 13, Q 10.13–10.24 |
| TLS-10.25-10.35 | Clasificar expresiones en seis tipos (constante, cita, identificador, `lambda`, `cond`, aplicación), los números, los booleanos y los nombres de primitivas incluidos | formas especiales y aplicación | pregunta | 1 | puro | TSPL-12.7-ej1 [?] | I 1.4 | 13, Q 10.25–10.35 |
| TLS-expression-to-action | Elegir la acción que corresponde a una expresión según su tipo, con una función para átomos y otra para listas | despacho por tipo | ejercicio | 2 | puro | HtDP2e-ej-362 [?] | I 10 | 13, Q 10.36–10.40 |
| TLS-value-meaning | El valor de una expresión: su significado en la tabla vacía | intérprete | ejercicio | 1 | puro; **nombre de primitiva** | ML-11.3 | I 10 | 13, Q 10.41–10.42 |
| TLS-const | Las acciones de constantes (números, booleanos, primitivas, que se etiquetan) y de citas | intérprete | ejercicio | 1 | puro; los booleanos se comparan con `eq?` | — | I 10 | 13, Q 10.43–10.44 |
| TLS-identifier | La acción de los identificadores busca en la tabla; la tabla inicial produce un error a propósito, porque nunca debería consultarse | intérprete, entornos | ejercicio | 2 | puro; **error a propósito** | — | I 10 | 13, Q 10.45–10.48 |
| TLS-lambda | La acción de `lambda` arma una clausura: la tabla, los parámetros y el cuerpo, con selectores para cada parte | clausuras | ejercicio | 2 | puro | ML-11-ej2 | I 10 | 13, Q 10.49–10.55 |
| TLS-evcon | Evaluar las cláusulas de un `cond` en orden; tratar `else` sin buscarlo en la tabla; por qué una función que no pregunta `null?` no viola el primer mandamiento | intérprete | ejercicio | 2 | puro | — | I 10 | 13, Q 10.56–10.62 |
| TLS-evlis | Evaluar la lista de argumentos y la acción de las aplicaciones; por qué los argumentos se evalúan antes de aplicar | intérprete, orden de evaluación | ejercicio | 2 | puro | CS2500-S23-HW11 [?] | I 10 | 13, Q 10.63–10.72 |
| TLS-apply | Dos clases de funciones, primitivas y clausuras; aplicar una primitiva por su nombre (con una versión de `atom?` que reconoce funciones etiquetadas) | intérprete | ejercicio | 2 | puro; **nombre de primitiva** | TSPL-12.7-ej1 | I 10 | 13, Q 10.73–10.77 |
| TLS-apply-closure | Aplicar una clausura: extender su tabla con los parámetros y los valores y evaluar el cuerpo; un ejemplo seguido paso a paso | clausuras, entornos | ejemplo | 3 | puro | TSPL-12.7-ej1, ML-11-ej2, HtDP2e-ej-362 | I 10 | 13, Q 10.78–10.93 |
| TLS-10.94-10.100 | Por qué el intérprete no necesita `define` (basta Y) y por qué no puede escribirse una función que decida si `value` termina | intérprete, combinador Y, indecidibilidad | pregunta | 3 | puro | — | III (con SICP 4.15 y 4.21) | 13, Q 10.94–10.100 |

## 4. Enfoque didáctico

Cómo enseña el libro, en redacción propia, y dónde conviene usar cada rasgo en el curso. Cada
apartado termina con lo que hay que evitar. La lectura completa confirma lo que
[bibliografia.md](../bibliografia.md), sección 3, dejaba **[sin verificar]**:

- el orden de los capítulos es el que allí se da: el 5 trata las funciones «estrella», el 6 las
  representaciones, el 7 los conjuntos y las relaciones, y el 8 la familia `insert-g` y los
  colectores;
- no hay `set!` ni `letcc` en todo el libro: los dos son de *The Seasoned Schemer*;
- la conversión tiene 1166 marcos;
- el núcleo corre en R5RS con las adaptaciones de la sección 1.1.

La página de derechos de la copia dice © 1996; bibliografía da 1995 para la 4.ª edición.

### 4.1 Marcos socráticos y su ritmo

Cada marco pregunta una sola cosa y la respuesta está al lado. Una idea nueva ocupa muchos marcos:
`lat?` lleva 47 y `rember` 87, porque el mismo recorrido se repite con variaciones mínimas. Cuando
el patrón ya está, el ritmo se acelera: `multiinsertR` ocupa un marco. El prefacio pide leer en
varias sesiones y no apurarse.

- **En el curso.** El capítulo 1 es una lectura de una sola sentada, con el ritmo de Fixnum Days:
  allí los marcos no van en el texto. Van en las prácticas, como series de 6 a 15 preguntas de
  «predecir el valor» (Formato 2), cada una comprobada como dato. En el texto bastan recuadros
  `::: actividad` de 3 a 5 preguntas antes de explicar una forma nueva. Desde el capítulo 3 el ritmo
  del libro sí sirve: una serie de preguntas abre cada sección (lo que ya propone bibliografía).
- **Evitar.** Calcar el formato de dos columnas, que es la expresión del libro. Copiar sus
  recorridos de 40 marcos en el cuerpo del texto. Frenar la primera semana.

### 4.2 Predecir antes de conocer la regla

El libro pide el valor de `car`, de `lat?` o de `>` antes de decir qué hacen. La regla llega
después, cuando el lector ya formuló una hipótesis. Los casos «sin respuesta» son parte de la serie:
enseñan el dominio de cada primitiva.

- **En el curso.** Las filas `;;; predecir` (`expresión ; ⇒ valor`), que el navegador comprueba al
  instante; la respuesta puede ser `error`, `no-termina`, `procedimiento`, `nada` o `promesa`. Lugares:
  las prácticas de 1.3, 1.4 y 1.6; la actividad de 3.1 sobre las leyes; las series de 6.1 y 6.7 con
  `no-termina`.
- **Evitar.** Dar como respuesta la del libro donde R5RS dice otra cosa (sección 1.1: `cons` sobre un
  átomo, `null?` de un átomo). Preguntar valores que R5RS deja sin especificar, como `eq?` entre
  números o entre caracteres: no tienen una respuesta única.

### 4.3 Mandamientos, leyes y el diseño en cuatro pasos

Los mandamientos llegan después de los ejemplos y resumen un patrón ya visto. El primero y el
cuarto se revisan cuando cambia la forma de los datos (lista de átomos, natural, lista de
S-expresiones): la regla depende de la definición del dato, como la plantilla de HtDP. Las cinco
leyes son contratos de las primitivas para listas propias, no hechos de R5RS.

Comparación con los cuatro pasos de las soluciones guiadas del curso (un ejemplo, su estructura, el
resultado sobre el resto, cómo combinar):

| mandamiento | qué pide (resumen propio) | paso del curso |
|---|---|---|
| 1 | Las preguntas salen de la forma del dato | 2 (estructura) |
| 2 | Construir listas con `cons` | 4 (combinar) |
| 3 | Describir el primer elemento típico y agregarlo a la recursión natural | 4 |
| 4 | Recurrir sobre una parte más chica y probar la terminación con la pregunta del caso base | 2 y 3 |
| 5 | El caso base devuelve el neutro de la operación que combina | 4; falta en el curso |
| 6 | Simplificar solo cuando la función ya es correcta | «Otras soluciones» |
| 7 | Recurrir sobre las subpartes de la misma naturaleza | 2, para árboles (4.5, 4.6) |
| 8 | Esconder la representación detrás de funciones auxiliares | 4.1 y 4.6 |
| 9 | Abstraer el patrón común en una función nueva | 5.2 |
| 10 | Entregar varios resultados a un colector | 5.8 |

- **En el curso.** Las «Reglas de la recursión» propias del curso, redactadas de cero, en un recuadro
  que crece: listas y naturales en 1.8 y 2.5, listas anidadas en 4.5, representaciones en 4.6.
  Cada regla aparece cuando aparece su tipo de dato, como en el libro. El quinto mandamiento es lo que
  más aporta al paso 4: preguntar qué valor del caso base no altera la combinación. Las leyes van como
  «contratos» de `car`, `cdr`, `cons`, `null?` y `eq?` en la actividad de 3.1, con la corrección de
  R5RS al lado.
- **Evitar.** Numerarlas como mandamientos (es la forma del libro, y el tono religioso no ayuda).
  Enunciar las reglas antes de los ejemplos. Dar por cierta la ley de `cons`: contradice los pares
  con punto de 1.3 (ejercicio 1-3-07).

### 4.4 Cada función sale de la anterior, a veces equivocada

`rember` lleva a `firsts`; `firsts` a `insertR`, que falla dos veces antes de salir bien; de ahí salen
`insertL`, `subst` y las versiones `multi`. Los errores son deliberados:

- `rember` pierde los átomos anteriores;
- `insertR` reemplaza en lugar de insertar;
- `multiinsertL` no termina;
- `>` falla con números iguales por el orden de las preguntas;
- el valor prefijo recurre sobre el `cdr`.

El lector ve el error, entiende por qué ocurre y lo corrige con un cambio chico.

- **En el curso.** Es la «versión intermedia que falla» de las soluciones guiadas, y el Formato 7
  (encontrar el error) con esos errores reescritos: perder el prefijo (3.2), el orden de las
  cláusulas en `mayor?` (2.5), una recursión que no achica el argumento (`no-termina`, 1.8 o 3.5).
  La familia quitar, insertar y sustituir de 3.5 puede encadenarse: cada enunciado parte de la
  solución del anterior.
- **Evitar.** Tomar las ocho variantes casi iguales del capítulo 3: elegir tres o cuatro para el
  camino ★ y dejar el resto en dificultad (1).

### 4.5 Comida y datos tontos

Los datos son nombres de comida, a veces con chistes, para que sean concretos y distraigan un poco,
según el prefacio. Pero también están elegidos para que cada respuesta sea distinguible: en
`makeset` el elemento repetido está en posiciones que dejan ver cuál aparición se conserva.

- **En el curso.** Datos propios y cercanos. Lo que sí se toma es el criterio de diseño: datos en los
  que una respuesta equivocada se vea (repetidos en el lugar justo, listas de largos distintos,
  sublistas como primer elemento).
- **Evitar.** Las listas de comida del libro (licencia) y los juegos de palabras que solo funcionan
  en inglés.

### 4.6 El orden de las preguntas en `cond`

La primera pregunta es siempre `null?` (o `zero?`); `else` va al final; `atom?` del `car` va en el
medio cuando el dato es una lista anidada. El libro muestra cuándo el orden importa (`>` con
números iguales) y cuándo la regla no se cumple: `leftmost` hace dos preguntas porque su dominio
excluye la lista vacía, y `eqlist?` empieza con nueve casos y los reduce.

- **En el curso.** El paso 2 del diseño en 1.8, 2.5 y 4.5. Un Formato 7 con las cláusulas de `mayor?`
  invertidas, y un Formato 16 que exige la forma de tres preguntas en 4.5.
- **Evitar.** Volverlo dogma. Una función parcial con precondición, como `leftmost` o `pick`, no
  pregunta por la lista vacía, y el contrato de 2.8 tiene que nombrar esa precondición.

### 4.7 Colectores

`multirember&co` no devuelve un valor: llama a una función recibida con los dos resultados. En cada
paso arma un colector nuevo que envuelve al anterior. El lector sigue la cadena de colectores en un
recorrido largo y llega al décimo mandamiento. Es lo más difícil del libro y la antesala del estilo
de paso de continuaciones, que el libro no nombra.

- **En el curso.** Un único ejercicio ★★★ opcional en 5.8, como ya decidió bibliografía. Su solución
  muestra los colectores de cada paso como una tabla, no como `lambda` anidadas. Las otras dos
  funciones con colector (`multiinsertLR&co`, `evens-only*&co`) van a la Parte IV como
  precalentamiento de CPS.
- **Evitar.** Llamarlo CPS en la Parte I. Pedirlo antes de que se hayan usado funciones como
  resultado (5.3). Agregar más de un ejercicio de colectores.

### 4.8 Y por abstracción repetida

Sin `define`, el libro arma a mano el largo para listas de 0, 1 y 2 elementos. Abstrae la parte que
se repite en una fábrica, la aplica a sí misma, y encuentra que la versión más limpia no termina en
orden aplicativo. La demora con una `lambda` (expansión η), saca la función que se parece al largo y
llega al combinador. Cada paso es una transformación chica de un programa que funciona.

- **En el curso.** Es exactamente 6.7 ★★★. Conviene escribirla en Scheme, con `lambda`, y recién al
  final mostrar el término en la notación de la FRSF. El combinador al que llega el libro es el de
  orden aplicativo (el que suele llamarse Z), no el Y de orden normal del cálculo lambda. La
  diferencia es la expansión η, y la explican 6.1 y 6.5. El paso que no termina es una pregunta de
  «predecir el valor» con respuesta `no-termina`.
- **Evitar.** Empezar por la fórmula. Llamar Y al resultado sin señalar la expansión η. Ejecutar la
  versión que no termina sin Detener a mano.

### 4.9 El intérprete como culminación

El capítulo 10 reúne todo lo anterior:

- tablas como funciones finitas (capítulo 7);
- selectores que esconden la representación (capítulo 6);
- despacho por el tipo de la expresión;
- clausuras;
- otra vez el argumento de la detención.

No agrega primitivas: arma un programa grande con las que ya se conocen.

- **En el curso.** Los proyectos 9 (reductor) y 10 (evaluador) cierran la Parte I. Del libro se
  toma la arquitectura del 10: el entorno como lista de entradas, el despacho por tipo, las clausuras
  como datos, los argumentos evaluados antes de aplicar (que enlaza con el orden aplicativo de 6.1).
  El evaluador del curso parte de expresiones aritméticas (4.6), y `lambda`, `cond` y las clausuras
  pueden ser su etapa final optativa.
- **Evitar.** El error a propósito de la tabla inicial (en la Parte I los errores se devuelven como
  símbolos). Redefinir `apply` (en el curso, `aplicar`). Un intérprete completo de Scheme: es de la
  Parte III (SICP, capítulo 4).

### 4.10 Resumen: rasgo y lugar

| rasgo | lugar en el curso |
|---|---|
| Series de marcos | Prácticas de 1.3, 1.4 y 1.6 (Formato 2); actividades breves en el texto; apertura de las secciones de los capítulos 3 y 4 |
| Predecir antes de la regla | Ejercicios de «predecir el valor», con `error` y `no-termina` |
| Mandamientos y leyes | «Reglas de la recursión» propias que crecen de 1.8 a 4.6; leyes como contratos en 3.1 |
| Funciones encadenadas y versiones equivocadas | Soluciones guiadas («versión que falla»), Formato 7, familia de 3.5 |
| Datos | Propios, elegidos para que el error se vea |
| Orden de las preguntas | Paso 2 del diseño; Formato 7 y 16 |
| Colectores | Un ★★★ en 5.8; el resto en la Parte IV |
| Y por abstracción | 6.7, con la diferencia entre Y y Z |
| Intérprete | Proyecto 10, etapa final optativa |

## 5. Qué tomar

### Los mejores ítems, por capítulo del curso

- **Capítulo 1 (arranque rápido).** Las series de predicción sobre `car`, `cdr`, `cons` y `null?`
  (TLS-1.20-1.37, TLS-1.38-1.47, TLS-1.48-1.51) se funden con los ejercicios de 1.3 que ya existen.
  La clasificación de S-expresiones (TLS-1.1-1.19) es lo único nuevo para 1.4. En 1.8, `lat?`
  (TLS-lat?) es un buen primer ejemplo recorrido línea por línea, y la aritmética desde el sucesor
  (TLS-suma, TLS-producto, TLS-potencia, TLS-cociente) refuerza 1-8-05, 1-8-09 y 1-8-28. La tabla de
  la sección siguiente lo detalla.
- **Capítulo 2 (funciones).** La comparación de naturales con el orden equivocado de las cláusulas
  (TLS-mayor) para el Formato 7 de 2.5; la traza del producto con su cadena de igualdades
  (TLS-4.60-4.73) para 2.6 y 2.7.
- **Capítulo 3 (secuencias, conjuntos, funciones finitas).** La familia quitar, insertar y sustituir
  (TLS-rember, TLS-firsts, TLS-insertR, TLS-multirember, TLS-multisubst) como cadena de ejercicios
  de 3.2 y 3.5; TLS-tup+ para recorrer dos listas de largos distintos; las leyes como contratos en
  3.1. En 3.8, `makeset` con sus dos versiones (qué aparición se conserva) y la diferencia como
  función a nombrar (TLS-xxx). En 3.9, `fun?`, `revrel` y `fullfun?`.
- **Capítulo 4 (árboles).** Las funciones «estrella» de 4.5 (TLS-rember-star, TLS-occur-star,
  TLS-subst-star, TLS-member-star) y TLS-leftmost por su dominio; TLS-eqlist? y TLS-equal? como
  recursión sobre dos árboles. En 4.6, el valor de una expresión con selectores
  (TLS-value-selectores) y el cambio de representación; en 4.1, los naturales como listas
  (TLS-sero?) con su «sombra» (TLS-6.92-6.96).
- **Capítulo 5 (orden superior).** TLS-rember-f (5.1), TLS-eq?-c (5.3), TLS-insert-g como el
  ejemplo de abstracción funcional de 5.2, TLS-multiremberT para 5.4 y TLS-multirember-co como el
  único ★★★ de 5.8.
- **Capítulo 6 (evaluación diferida y cálculo lambda).** TLS-eternity, TLS-shuffle y TLS-A para 6.1;
  la derivación de Y en tres ejercicios (TLS-9.92-9.124, TLS-9.125-9.144, TLS-Y) para 6.7; la medida
  de terminación de TLS-align para 6.8.
- **Proyectos.** El proyecto 10 toma la arquitectura del intérprete (TLS-lookup-in-table a
  TLS-apply-closure). TLS-will-stop? queda para la Parte III, junto a SICP 4.15.

### Propuestas para el capítulo 1

Las secciones 1.1 a 1.7 ya están escritas; 1.8 y 1.9 no. Según la decisión del capítulo, el texto no
tiene `::: ejercicio`: todo lo que sigue va a las prácticas (`practica-1-M.md`), salvo lo marcado
«texto». Las propuestas no tocan los archivos del curso: las decide el autor.

| ítem TLS | sección | propuesta | ítem del curso | motivo |
|---|---|---|---|---|
| TLS-1.1-1.19 | 1.4 | Agregar | — | Nada en 1.4 pide clasificar átomos, listas y S-expresiones. Formato 3 con datos propios; decir qué definición de átomo se usa |
| TLS-1.20-1.37 | 1.3 | Fusionar | 1-3-02, 1-3-05, 1-3-16 | Agregar dos o tres casos cuya respuesta es `error` (`car` de la vacía, `cdr` de un átomo) |
| TLS-1.38-1.47 | 1.3 | Fusionar | 1-3-02, 1-3-07 | `cons` sobre un átomo da un par con punto: la respuesta es la de R5RS, no la del libro |
| TLS-1.48-1.51 | 1.3 | Fusionar | 1-3-06 | Mismo formato verdadero o falso; agregar `null?` de un átomo |
| TLS-ley-car a TLS-ley-eq | 3.1 | Omitir en el capítulo 1 | 1-3-07 (nota) | Son de 3.1. En 1.3 basta la frase de que `cons` no exige una lista |
| TLS-atom? y TLS-1.52-1.60 | 1.6 | Fusionar | 1-6-14 | El curso define el átomo como «no es un par», el libro excluye `'()`. Agregar la pregunta por `'()` y nombrar la diferencia |
| TLS-1.61-1.69 | 1.4 | Fusionar | 1-4-nombres-y-simbolos, 1-3-06 | Solo `eq?` entre símbolos y entre listas; sin `eq?` entre números (sin especificar en R5RS) |
| TLS-4.152-4.154 | 1.2 | Fusionar | 1-2-03 | Ya pide predicados de tipo; sumar la pregunta de por qué `number?` es primitiva |
| TLS-2.48-2.51 y TLS-5.35-5.42 | 1.6 | Fusionar | 1-6-05, 1-6-09, 1-7-17 | `and` y `or` como abreviaturas de `cond` que pueden no evaluar su segundo argumento |
| TLS-one? | 1.6 | Fusionar | 1-6-22 | Un `cond` que devuelve `#t` o `#f` se reduce a la condición |
| TLS-lat? | 1.8 | Agregar (texto) | antes de 1-8-suma-de-una-lista | Primera recursión que devuelve un booleano, recorrida línea por línea; nombre `lista-de-atomos?`, con `atomo?` del curso |
| TLS-mandamiento-1a, -2, -4a | 1.8 | Fusionar (texto) | guía de diseño de 1.8 | Primeras «Reglas de la recursión»: preguntar `null?`, construir con `cons`, recurrir sobre el `cdr` |
| TLS-addtup | 1.8 | Fusionar | 1-8-suma-de-una-lista | Mismo problema; tomar del libro el porqué del 0 (quinto mandamiento) |
| TLS-length | 1.8 | Fusionar | 1-8-02 | Mismo problema (L-99 P04) |
| TLS-pick | 1.8 | Fusionar | 1-8-k-esimo | Mismo problema (L-99 P03); nombrar si se cuenta desde 0 o desde 1 |
| TLS-suma, TLS-resta, TLS-producto | 1.8 | Fusionar | 1-8-05 | Misma idea; la resta es lo nuevo |
| TLS-potencia | 1.8 | Fusionar | 1-8-09 | Mismo problema, desde el producto |
| TLS-cociente | 1.8 | Fusionar | 1-8-28 | Variante «¿qué calcula esta función?» del mismo problema |
| TLS-eternity | 1.8 | Fusionar (texto) | 1-8-sin-caso-base | La forma mínima de una recursión que no termina |
| TLS-multiinsertL (versión que no termina) | 1.8 | Fusionar | 1-8-15 | Un caso más de «¿termina?», con respuesta `no-termina`; la función entera queda en 3.5 |
| TLS-member?, TLS-rember, TLS-firsts | 3.2, 3.5 | Postergar | — | El plan pone `pertenece?` en 3.2 y la construcción de listas en 3.5; 1.6 ya tiene `memq` (1-6-pertenencia) y 1.8 ya tiene `1-8-copia` y `map` |
| TLS-4.1-4.11, TLS-4.60-4.73 | 2.5, 2.6 | Postergar | — | Naturales de Peano y trazas son del capítulo 2 |
| TLS-10.25-10.35 | 1.4 | Fusionar | 1-4-06 | Clasificar expresiones por tipo; el libro agrega constantes, citas y aplicaciones a las formas especiales |

### Cambios que este relevamiento sugiere en otros archivos

No se hicieron: los decide el autor.

- [bibliografia.md](../bibliografia.md), sección 3: quitar las marcas **[sin verificar]** del orden
  de capítulos y de la portabilidad; corregir que no hay `letcc`; poner la cantidad de marcos (1166);
  revisar el año (la copia dice © 1996).
- La misma sección, tabla de recomendaciones: la familia `insert-g` es abstracción funcional (5.2);
  en 5.3 queda la currificación (`eq?-c`, `rember-f` currificada).
- Los catálogos de los capítulos 1 a 6 y de los proyectos deberán asignar cada `TLS-…` de este
  banco a un ítem del curso, como exige `make catalogo`.

## 6. Cifras

### Filas por capítulo del libro

| Capítulo | Ejemplos | Ejercicios | Predecir | Preguntas | Reglas | Filas | Parte I | III | IV | Fuera |
|---|---|---|---|---|---|---|---|---|---|---|
| 1. Toys | 0 | 1 | 6 | 0 | 5 | 12 | 12 | 0 | 0 | 0 |
| 2. Do It, Do It Again… | 2 | 0 | 1 | 0 | 1 | 4 | 4 | 0 | 0 | 0 |
| 3. Cons the Magnificent | 3 | 7 | 0 | 0 | 3 | 13 | 13 | 0 | 0 | 0 |
| 4. Numbers Games | 1 | 16 | 3 | 2 | 3 | 25 | 25 | 0 | 0 | 0 |
| 5. Full of Stars | 0 | 10 | 1 | 1 | 3 | 15 | 15 | 0 | 0 | 0 |
| 6. Shadows | 1 | 4 | 1 | 1 | 2 | 9 | 9 | 0 | 0 | 0 |
| 7. Friends and Relations | 0 | 13 | 1 | 1 | 0 | 16 | 15 | 0 | 0 | 1 |
| 8. Lambda the Ultimate | 2 | 12 | 0 | 1 | 2 | 17 | 15 | 0 | 2 | 0 |
| 9. …and Again… | 3 | 4 | 3 | 1 | 0 | 11 | 10 | 1 | 0 | 0 |
| 10. What Is the Value… | 1 | 10 | 1 | 2 | 0 | 14 | 14 | 0 | 0 | 0 |
| **Total** | **13** | **77** | **17** | **9** | **19** | **136** | **132** | **1** | **2** | **1** |

La fila «fuera» (TLS-7.71) no tiene tipo. Dificultad: 85 filas de (1), 40 de (2) y 10 de (3).

### Filas por sección del curso

Solo las secciones con alguna fila.

| Ubicación | Filas |
|---|---|
| I 1.2 Datos simples | 1 |
| I 1.3 Datos compuestos | 3 |
| I 1.4 Formas | 3 |
| I 1.6 Condicionales | 5 |
| I 1.8 Primera recursión | 13 |
| I 2.5 Definir funciones | 7 |
| I 2.6 El modelo de sustitución | 1 |
| I 3.1 Listas como secuencias | 6 |
| I 3.2 Seleccionar elementos | 4 |
| I 3.4 Reducir | 2 |
| I 3.5 Transformar y filtrar elemento a elemento | 14 |
| I 3.6 Generar, comparar y ordenar | 2 |
| I 3.8 Conjuntos finitos | 9 |
| I 3.9 Funciones finitas | 5 |
| I 4.1 Registros y variantes | 4 |
| I 4.5 Listas anidadas como árboles | 15 |
| I 4.6 Expresiones aritméticas | 6 |
| I 5.1 Funciones como valores | 2 |
| I 5.2 Abstracción funcional | 4 |
| I 5.3 Secciones y currificación | 2 |
| I 5.4 Filtrar | 2 |
| I 5.8 Funcionales recursivos | 2 |
| I 6.1 Orden de evaluación | 4 |
| I 6.7 Recursión sin nombres | 3 |
| I 6.8 Prueba por inducción | 1 |
| I 10 Proyecto: evaluador de expresiones | 11 |
| **Parte I** | **131** |
| III | 2 |
| IV | 2 |
| Fuera | 1 |
| **Total** | **136** |

Parte I por capítulo del curso: cap. 1, 25; cap. 2, 8; cap. 3, 42; cap. 4, 25; cap. 5, 12; cap. 6,
8; proyecto 10, 11 (`TLS-10.94-10.100` pasó a la Parte III el 15/12/2026).

### Duplicados

89 de las 136 filas remiten a otro banco; 64 sin la marca `[?]`. Por banco (una fila puede contar en
varios): HtDP e Indiana, 38; MacLennan, 33; cursos en castellano, 21; Berkeley, 19; TSPL4, 10;
MIT, 10; FRSF, 10; L-99, 3; ejercicios resueltos, 3; Fixnum Days, 1.

### Motivos de "fuera"

| Motivo | Filas |
|---|---|
| no es un ejercicio (la receta de galletas) | 1 |
