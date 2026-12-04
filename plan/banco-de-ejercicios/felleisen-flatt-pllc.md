# Banco de ejercicios: Felleisen y Flatt, *Programming Languages and Lambda Calculi*

Relevamiento completo de Matthias Felleisen y Matthew Flatt, *Programming Languages and Lambda
Calculi* (apuntes del curso CS7520 de la Universidad de Utah, borrador del 8 de marzo de 2006). Se
leyeron las tres partes y sus veinte capítulos. El libro trae 98 ejercicios y ninguna respuesta. Hay
dos clases de ítems:

- cada ejercicio (`Exercise N.M`), uno por fila;
- cada ejemplo o desarrollo del texto que sirve como ejemplo trabajado: una definición con su
  reducción, una codificación, una máquina, un teorema con la idea que el curso puede contar sin la
  prueba.

La fuente es la conversión local a Markdown en `libros/felleisen-flatt-pllc/` (texto de un PDF hecho
con pdfTeX; ignorada por git, ver `libros/README.md`). Cada página empieza con `<!-- page P (pdf
N) -->` y la página impresa coincide con la del PDF. La conversión pierde la disposición de la
matemática: las fórmulas y las reducciones salen como texto corrido, y el signo de definición de
las macros (un punto sobre `=`) sale como un `.` suelto.

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide o se muestra, no traducen el
  texto. Los nombres del libro (`mkpair`, `mkmult0`, `Yv`, CEK) se conservan solo para identificar
  el ítem.
- La columna **página** da la página del libro (igual a la del PDF).
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos integradores
  son `I 7` a `I 10`) y las notas de las Partes II–IV de [README.md](../README.md). «Recuadro ML»
  quiere decir un recuadro `::: haskell` de esa sección.

## 1. El libro y su enfoque

**Estructura.** Tres partes. La primera define lenguajes como conjuntos de texto y relaciones sobre
ellos, y llega al cálculo λ. La segunda modela un lenguaje por valor realista (ISWIM, el núcleo de
Scheme y ML), su reducción estándar, máquinas abstractas cada vez más concretas y las extensiones de
control y de estado. La tercera agrega tipos.

| Capítulo | Páginas | Ejercicios | Contenido | Ubicación principal |
|---|---|---|---|---|
| 1. *Computing with Text* | 9–14 | 5 | Conjuntos definidos por gramáticas y árboles de prueba; relaciones, sus clausuras y la clausura compatible; una función de evaluación | I 6.4, I 6.5 |
| 2. *Structural Induction* | 15–20 | 6 | Inducción estructural sobre gramáticas, sobre árboles de prueba y sobre varias estructuras a la vez | I 6.8, fuera |
| 3. *Consistency of Evaluation* | 21–24 | 2 | La evaluación es una función: Church-Rosser y la propiedad del diamante | I 6.5, fuera |
| 4. *The λ-Calculus* | 25–38 | 15 | Gramática, variables libres, sustitución, α, β, η; booleanos, pares y numerales de Church; recursión por autoaplicación y Y; formas normales | I 6.4–6.7 |
| 5. *ISWIM* | 41–52 | 6 | Constantes y primitivas; valores y βv; el combinador Yv; la función de evaluación; consistencia; equivalencia observacional | I 6.1, I 6.5, I 6.7, I 9, fuera |
| 6. *Standard Reduction* | 53–68 | 2 | Contextos de evaluación y reducción estándar; el teorema y su prueba; evaluación uniforme | I 9, fuera |
| 7. *Machines* | 69–82 | 8 | Máquinas CC, SCC, CK y CEK | I 9, I 10, IV |
| 8. *SECD, Tail Calls, and Safe for Space* | 83–88 | 2 | La máquina SECD; las llamadas de cola no hacen crecer el contexto; espacio de los entornos | I 3.7, fuera |
| 9. *Continuations* | 89–92 | 6 | `letcc` y `cc`; máquina textual y CEK con continuaciones | IV |
| 10. *Errors and Exceptions* | 93–110 | 16 | Errores que abortan, excepciones con manejadores, sus cálculos y máquinas | I 6.1, I 10, IV, fuera |
| 11. *Imperative Assignment* | 111–118 | 3 | Asignación con almacenamiento, recolección de basura, máquina CEKS | III, fuera |
| 12. *Types* | 121–126 | 6 | Juicios de tipo para números y booleanos; solidez | I 2.8, fuera |
| 13. *Simply Typed ISWIM* | 127–134 | 3 | Tipos de función; reglas; solidez; normalización | I 5.3, I 6.7, fuera |
| 14. *Variations on Simply Typed ISWIM* | 135–140 | 4 | Condicionales, pares, variantes y recursión con `fix` | I 4.1, I 6.7, fuera |
| 15. *Polymorphism* | 141–144 | 2 | ISWIM polimórfico (cuantificación explícita) | I 5.1, fuera |
| 16. *Type Inference* | 145–150 | 2 | Generación de restricciones y unificación; polimorfismo de `let` | I 5.1, IV |
| 17. *Recursive Types* | 151–156 | 3 | Tipos µ; igualdad e isomorfismo; listas | I 4.1, fuera |
| 18. *Data Abstraction and Existential Types* | 157–162 | 1 | Abstracción de datos y tipos existenciales; módulos | III, fuera |
| 19. *Subtyping* | 163–168 | 1 | Registros y subtipos | fuera |
| 20. *Objects and Classes* | 169–184 | 5 | MiniJava: sintaxis, evaluación, tipos, solidez | fuera |

**Enfoque.** El libro es de posgrado: cada lenguaje es un conjunto de textos y cada evaluación una
relación sobre ellos, definida por reglas, y las propiedades se prueban. Pero el capítulo 4 es una
presentación corta y muy limpia del cálculo λ con codificaciones y recursión, y el capítulo 5
explica, con un solo ejemplo, por qué Scheme no es el cálculo λ: evalúa los argumentos antes de
aplicar (llamada por valor), y por eso necesita otra Y. La parte II pasa de la reducción de texto a
máquinas: primero un contexto explícito (CC), después la pila de marcos (CK), después entornos en
lugar de sustitución (CEK). Es una secuencia que el curso puede seguir en los proyectos I 9 e I 10.

### 1.1 Notación y portabilidad a R5RS

**La notación difiere de la de FRSF en cuatro puntos.** La columna **adaptación** recuerda la
diferencia en cada fila.

| Felleisen y Flatt | FRSF / curso | Comentario |
|---|---|---|
| `(λX.M)` | `λx.M` | Metavariables en mayúscula: `X` es una variable cualquiera, `M` un término |
| `(M N)`; `M N L` asocia a la izquierda; `λXYZ.M` | `(M N)` siempre | El libro omite paréntesis con convenciones (4.2); FRSF no |
| `M[X ← N]` | `[N/x]M` | **Orden invertido**: el término va primero y el reemplazo después |
| `→n`, `→→n`, `=n` | `$\to_\beta$`, `$\twoheadrightarrow_\beta$`, `=` | La letra indica el cálculo: `n` es el cálculo λ (con α, β y η), `v` es ISWIM |
| `M ≐ N` (macro) | `(define m N)` | Una abreviatura que se expande antes de reducir; no puede ser recursiva |
| `⌈3⌉` | `3` | La constante 3 de ISWIM; en el cap. 4 los números son numerales de Church |
| `true`, `mkpair`, `add1` en sans serif | nombres de Scheme en castellano | En el curso: `verdadero`, `par`, `sucesor` |

**Pasar a Scheme.** Las codificaciones del cap. 4 se escriben como `lambda` currificadas. Los
ejercicios de reducción del cap. 4 se escriben con términos como datos, `'(λ x (x x))`, para el
reductor del proyecto I 9. ISWIM es Scheme sin `define`: los ejemplos del cap. 5 se escriben tal
cual en R5RS, con `if` en lugar de `if0` y la Y por valor (Yv) en lugar de Y. Las máquinas del cap.
7 se escriben como funciones puras de un estado al siguiente, con el estado como lista.

### 1.2 Lo que el libro no cubre del plan

Todo lo que no es semántica: listas, árboles, grafos, orden superior como técnica de programación,
evaluación diferida y flujos (solo la llamada por nombre del cap. 4), contratos. El libro sirve solo
para el capítulo 6 del curso, para tres ideas puntuales de los capítulos 2 y 3 (equivalencia
observacional, recursión de cola, orden de evaluación observable) y para los proyectos I 9 e I 10.

## 2. Licencia

| Material | Licencia | Fuente | Uso en el curso |
|---|---|---|---|
| El libro completo | «Copyright © 1989, 2003 Felleisen, Flatt», sin licencia | Portada, `00-front-matter.md` | **Protegido por derecho de autor.** Solo se toman ideas: ningún enunciado, término, dato ni párrafo se copia ni se traduce. Los ejercicios del curso se escriben de cero, con otros términos, y se cita el origen («Basado en Felleisen y Flatt, `PLLC-4.11`») |

## 3. Inventario completo

Una fila por ítem, agrupadas por **capítulo del libro** y en el orden del texto. Prefijos de `id`:

- `PLLC-N.M`: el ejercicio N.M del libro (numeración del libro).
- `PLLC-ej-<nombre>`: un ejemplo o desarrollo del texto, con un nombre en kebab-case tomado del tema
  o de la definición del libro; va en el orden del texto.

Columnas: **tipo** es ejemplo, ejercicio (escribir una definición o un programa), demostración
(probar una propiedad) o pregunta (reducir, explicar, decidir, sin programar); **dif.** de 1 a 3;
**adaptación** dice «puro», las diferencias de notación con FRSF (sección 1.1) y lo que hay que
cambiar para R5RS; **duplicado de** remite a los ítems de los otros bancos con sus prefijos, como en
[michaelson.md](michaelson.md) (`MIC-…`), [maclennan.md](maclennan.md) (`ML-…`),
[little-schemer.md](little-schemer.md) (`TLS-…`), [tspl4.md](tspl4.md) (`TSPL-…`),
[concrete-abstractions.md](concrete-abstractions.md) (`CA-…`), [htdp-indiana.md](htdp-indiana.md)
(`HtDP2e-…`, `CS2500-…`, `CS017-…`, `C311-…`), [berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md)
(`61A-…`, `PY-…`), [mit-6001.md](mit-6001.md) (`L…-ej…`) y
[cursos-en-castellano.md](cursos-en-castellano.md) (`UA…`), y a los ítems de FRSF de
[cursos-anteriores.md](../cursos-anteriores.md) (`FRSF-…`); `[?]` marca una equivalencia dudosa o
parcial. Todos los ids citados se comprobaron con un script. **ubicación** es una sección de la
Parte I (`I N.M`), un proyecto (`I 7` a `I 10`), otra parte (`II`, `III`, `IV`) o `fuera: razón`.
El libro no da soluciones, así que no hay columna de solución.

### Capítulo 1 — Computing with Text

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-conjuntos-por-gramatica | Una gramática BNF define el menor conjunto de textos que cumple sus reglas; un árbol de prueba muestra que un texto pertenece, regla por regla | gramáticas y pertenencia | ejemplo | 2 | puro; en Scheme, un predicado recursivo de pertenencia sobre listas | FRSF-guia1-ej1 [?], C311-a2-5 [?] | I 6.4 | p. 9–10 |
| PLLC-1.1 | Decidir cuáles de cuatro textos pertenecen a un lenguaje de booleanos combinados con un operador, y dar el árbol de prueba de los que sí | pertenencia a una gramática | pregunta | 1 | lenguaje propio; en Scheme, el predicado de pertenencia y las respuestas como dato | FRSF-guia1-ej1 [?] | I 6.4 | p. 10 |
| PLLC-ej-relaciones-y-clausuras | Una relación de un paso sobre ese lenguaje (un «o» que se reduce por la izquierda), su clausura reflexiva, la de equivalencia y la compatible (reducir en cualquier subexpresión) | relaciones de reducción | ejemplo | 2 | puro; la notación de flechas (`→r`, `→→r`) corresponde a `$\to_\beta$` y su clausura | — | I 6.6 | p. 10–13 |
| PLLC-1.2 | Reducir una expresión con la relación de un paso, mostrando cada paso | reducción | pregunta | 1 | expresión propia | — | I 6.6 | p. 12 |
| PLLC-1.3 | Explicar por qué una expresión no está relacionada en un paso con un resultado, aunque sí en varios | un paso frente a varios | pregunta | 1 | expresión propia | — | I 6.4 | p. 13 |
| PLLC-1.4 | Mostrar la reducción en varios pasos de esa misma expresión, reduciendo dentro de una subexpresión | clausura compatible | pregunta | 1 | expresión propia | — | I 6.5 | p. 13 |
| PLLC-ej-funcion-de-evaluacion | La función de evaluación: el resultado que la reducción alcanza desde un programa; el contexto como «la expresión con un agujero» donde ocurre el paso | evaluación en contexto | ejemplo | 2 | puro; en Scheme, un evaluador por reescritura del lenguaje de booleanos | CA-10.13 [?] | I 10 | p. 12–13 |
| PLLC-1.5 | Decidir cuáles de las relaciones del capítulo son funciones, y dar un contraejemplo para cada una que no lo es | relaciones y funciones | pregunta | 2 | puro | — | I 6.4 | p. 13 |

### Capítulo 2 — Structural Induction

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-induccion-estructural | Para probar algo de todos los elementos de un conjunto definido por una gramática, un caso por regla: los casos base son las reglas sin recursión y los inductivos suponen la propiedad para las partes | inducción estructural | ejemplo | 2 | puro; el curso la usa sobre listas y árboles, con gramáticas propias | CA-ej-bst-inorder [?] | I 6.8 | p. 15–17 |
| PLLC-2.1 | Probar por inducción estructural que todo elemento de una gramática chica contiene cierto símbolo | inducción estructural | demostración | 2 | gramática propia; en el curso, la misma prueba sobre árboles binarios | — | I 6.8 | p. 17 |
| PLLC-2.2 | Probar por inducción estructural una propiedad de posición (cada símbolo de cierta clase va precedido de un paréntesis) en otra gramática | inducción estructural | demostración | 3 | gramática propia | — | I 6.8 | p. 17 |
| PLLC-ej-induccion-en-arboles-de-prueba | Inducción sobre los árboles de prueba de una relación definida por reglas, y sobre varias estructuras a la vez | inducción sobre derivaciones | ejemplo | 3 | — | — | fuera: inducción sobre derivaciones, de posgrado | p. 17–20 |
| PLLC-2.3 | Probar un teorema sobre una relación por inducción sobre una estructura distinta de la del teorema anterior | inducción sobre derivaciones | demostración | 3 | — | — | fuera: inducción sobre derivaciones, de posgrado | p. 19 |
| PLLC-2.4 | Probar que todo elemento de un conjunto definido por reglas pertenece a otro conjunto | inducción sobre derivaciones | demostración | 3 | — | — | fuera: inducción sobre derivaciones, de posgrado | p. 20 |
| PLLC-2.5 | Probar que todo término que cumple un juicio y no es un valor puede dar un paso (progreso) | progreso | demostración | 3 | — | — | fuera: inducción sobre derivaciones, de posgrado | p. 20 |
| PLLC-2.6 | Probar que un paso preserva el juicio (preservación), por dos caminos posibles | preservación | demostración | 3 | — | — | fuera: inducción sobre derivaciones, de posgrado | p. 20 |

### Capítulo 3 — Consistency of Evaluation

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-consistencia | La evaluación es una función solo si dos caminos de reducción se pueden volver a juntar: el teorema de Church-Rosser y la propiedad del diamante, con un diagrama | Church-Rosser | ejemplo | 2 | puro; solo la idea y el diagrama | ML-9-ej1, MIC-ej-church-rosser | I 6.5 | p. 21–24 |
| PLLC-3.1 | Probar la propiedad del diamante de la reducción en varios pasos formalmente, sin diagrama | diamante | demostración | 3 | — | ML-9.7 [?] | fuera: prueba formal de Church-Rosser | p. 24 |
| PLLC-3.2 | Probar que todo programa del lenguaje de booleanos tiene un resultado | terminación | demostración | 3 | — | — | fuera: prueba formal de terminación | p. 24 |

### Capítulo 4 — The λ-Calculus

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-funciones-lambda | Una función como regla anónima `λx.M`; las funciones de varios argumentos como funciones que devuelven funciones (currificación) | abstracción y currificación | ejemplo | 1 | `(λX.M)` es `λx.M` de FRSF | ML-8-ej5, MIC-ej-expresiones-lambda | I 6.4 | p. 25–26 |
| PLLC-ej-gramatica-y-sustitucion | Gramática del cálculo λ, variables libres, sustitución que renombra para no capturar, y las relaciones α, β y η con sus clausuras | sintaxis y sustitución | ejemplo | 2 | `M[X ← N]` es `[N/x]M` de FRSF (orden invertido) | ML-8-ej3, FRSF-lambda-sust, MIC-ej-conversion-alfa | I 6.4 | p. 26–27 |
| PLLC-ej-convenciones-de-parentesis | Convenciones para omitir paréntesis: la aplicación asocia a la izquierda, el cuerpo de λ llega hasta el final, `λxyz.M` abrevia tres abstracciones | convenciones de notación | ejemplo | 1 | FRSF exige `(M N)`: se muestra la convención y se deshace | ML-8.4 [?], MIC-ej-notaciones-simplificadas | I 6.4 | p. 27–28 |
| PLLC-4.1 | Reducir dos términos (uno ya en forma normal) hasta que no quede redex, mostrando cada paso | reducción β | pregunta | 1 | términos propios; Verificar compara la forma normal salvo α | FRSF-guia1-ej6, MIC-2.2 [?] | I 6.5 | p. 28 |
| PLLC-4.2 | Probar dos equivalencias reduciendo los dos lados a un término común (una de ellas solo por α) | equivalencia | demostración | 2 | términos propios | MIC-2.3 [?], ML-9.3 [?] | I 6.5 | p. 28 |
| PLLC-ej-booleanos | Booleanos como selectores de dos argumentos y un `if` que aplica la condición a las dos ramas | booleanos codificados | ejemplo | 1 | `lambda` currificadas en Scheme | ML-8-ej7, FRSF-lambda-extra, MIC-ej-condicional | I 6.6 | p. 28–29 |
| PLLC-4.3 | Mostrar que el `if` aplicado solo a la condición es equivalente a la condición misma | booleanos codificados | demostración | 2 | puro; requiere η | — | I 6.6 | p. 29 |
| PLLC-4.4 | Definir la conjunción y la disyunción prefijas de booleanos codificados | booleanos codificados | ejercicio | 1 | en Scheme, `lambda` currificadas; Verificar prueba las cuatro combinaciones | ML-8.11, MIC-ej-and, MIC-ej-or | I 6.6 | p. 29 |
| PLLC-ej-pares | Pares codificados: el constructor guarda dos valores y espera un selector; primero y segundo | pares codificados | ejemplo | 1 | puro | ML-8-ej8, MIC-ej-hacer-par | I 6.6 | p. 29–30 |
| PLLC-4.5 | Mostrar que el constructor y los selectores de pares cumplen sus dos ecuaciones | pares codificados | demostración | 1 | puro | ML-8.14, ML-8.16 [?] | I 6.6 | p. 30 |
| PLLC-ej-numerales-de-church | Numerales de Church (`n` aplica una función `n` veces); sucesor, suma (aplicar `n` veces el sucesor), prueba de cero y predecesor con una función que envuelve pares; el 0 y el falso son el mismo término | numerales de Church | ejemplo | 2 | en Scheme, `lambda` currificadas; convertir a número aplicando `(lambda (k) (+ k 1))` a 0 | 61A-H4.X2, C311-a3-6, CS2500-S23-Lab8-14 [?], ML-8.9 [?] | I 6.6 | p. 30–31 |
| PLLC-4.6 | Mostrar que el sucesor de uno es dos | numerales de Church | pregunta | 1 | puro | CS2500-S23-Lab8-16 [?] | I 6.6 | p. 31 |
| PLLC-4.7 | Mostrar que la prueba de cero de uno es falso | numerales de Church | pregunta | 1 | puro | ML-8.30 [?] | I 6.6 | p. 31 |
| PLLC-4.8 | Mostrar que el predecesor de uno es cero | numerales de Church | pregunta | 2 | puro; la traza es larga: en Scheme se pide el valor convertido a número | — | I 6.6 | p. 31 |
| PLLC-4.9 | Definir la multiplicación sin recursión, aprovechando que `n` aplica una función `n` veces | numerales de Church | ejercicio | 2 | en Scheme, `lambda` currificada; Verificar convierte a número | 61A-H4.X2, C311-a3-6 [?] | I 6.6 | p. 31 |
| PLLC-4.10 | ¿Qué pasa con el predecesor de cero y con la prueba de cero de un booleano? El cálculo no tiene errores | codificaciones sin tipos | pregunta | 1 | puro | MIC-ej-tipos-y-programacion [?] | I 6.6 | p. 31 |
| PLLC-ej-recursion-por-macro | Definir la multiplicación con una macro que se nombra a sí misma no es legal: una macro se expande a un término finito | recursión sin nombres | ejemplo | 2 | en Scheme `define` sí lo permite: el ejemplo muestra qué agrega `define` | MIC-ej-recursion-por-definicion, TLS-9.92-9.124 [?] | I 6.7 | p. 31–32 |
| PLLC-ej-autoaplicacion | Un «fabricante» de multiplicaciones recibe la multiplicación como argumento; pasarle el fabricante a sí mismo y llamarlo como `(t t)` da la multiplicación, con traza | autoaplicación | ejemplo | 2 | en Scheme, `lambda` con datos propios | MIC-ej-pasarse-a-si-misma, TLS-9.125-9.144, CA-ej-factorial-autoaplicado, L26-ej7 | I 6.7 | p. 32–33 |
| PLLC-4.11 | Definir un fabricante tal que aplicado a sí mismo sume los naturales de 0 a `n` | autoaplicación | ejercicio | 2 | en Scheme, con números de Scheme; Verificar prueba varios `n` | TSPL-3.2-ej1, 61A-H2.X [?], MIC-4.1 [?] | I 6.7 | p. 33 |
| PLLC-ej-sacar-autoaplicacion | Sacar la autoaplicación a una función general que recibe cualquier fabricante «normal» (que llama a `t`, no a `(t t)`) y produce la función recursiva | abstraer la autoaplicación | ejemplo | 3 | puro | TLS-Y [?], L26-ej9 [?] | I 6.7 | p. 33–34 |
| PLLC-ej-combinador-y | Puntos fijos: todo término tiene uno; el combinador Y lo construye; la suma definida con Y | combinador Y | ejemplo | 3 | en Scheme hace falta Yv (`PLLC-ej-yv`) | ML-8-ej11, TLS-Y, L26-ej9, MIC-ej-funcion-recursiva | I 6.7 | p. 34–35 |
| PLLC-4.12 | Probar que Y aplicado a un término es un punto fijo de ese término | punto fijo | demostración | 2 | puro | L26-ej11 [?], ML-8.26 [?] | I 6.7 | p. 34 |
| PLLC-4.13 | Codificar las celdas de LISP: una lista vacía, un constructor y los selectores y pruebas | codificar listas | ejercicio | 2 | en Scheme, `lambda` currificadas sobre pares y booleanos codificados | ML-8-ej9, ML-8.21 [?], MIC-ej-representacion-de-listas [?] | I 6.6 | p. 34–35 |
| PLLC-4.14 | Con esa codificación, el largo de una lista de booleanos, recursivo con Y | recursión con Y | ejercicio | 3 | en Scheme, con Yv y numerales convertidos a número | ML-8.28 [?] | I 6.7 | p. 35 |
| PLLC-ej-formas-normales | Formas normales; consecuencias de Church-Rosser (la forma normal es única); un término sin forma normal; el orden normal la encuentra si existe y equivale a la llamada por nombre | formas normales y estrategias | ejemplo | 2 | puro | ML-9-ej1, ML-8-ej4, MIC-ej-church-rosser | I 6.5 | p. 35–37 |
| PLLC-4.15 | Probar que la autoaplicación de la autoaplicación no tiene forma normal | término sin forma normal | demostración | 2 | en Scheme, respuesta `no-termina` | HtDP2e-ej-284, MIC-ej-autoaplicacion | I 6.5 | p. 36 |

### Capítulo 5 — ISWIM

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-llamada-por-valor | Una función constante aplicada a un argumento sin sentido da un resultado en el cálculo λ; la mayoría de los lenguajes, Scheme entre ellos, evalúan antes el argumento y fallan | llamada por valor | ejemplo | 1 | en Scheme, `((lambda (x) 1) (car '()))` da error | ML-1.3 [?], ML-6.102 [?], 61A-MT1-2.P3 [?] | I 6.1 | p. 41 |
| PLLC-ej-iswim | ISWIM: el cálculo λ más constantes y operaciones primitivas, con un `if0` definido como macro; variables libres y sustitución extendidas | un lenguaje núcleo | ejemplo | 2 | ISWIM es Scheme sin `define`; en el reductor, términos con números y primitivas | — | I 9 | p. 41–42 |
| PLLC-ej-valores-y-beta-v | Los valores son constantes, variables y abstracciones; la reducción βv solo aplica una abstracción a un valor; las primitivas reducen con δ | βv y valores | ejemplo | 2 | la estrategia aplicativa del curso; una abstracción es valor aunque su cuerpo no lo sea | — | I 6.4 | p. 42–43 |
| PLLC-5.1 | Reducir a un valor, con βv y δ, una aplicación de funciones de orden superior con números | reducción por valor | pregunta | 2 | en Scheme, predecir el valor y escribir la traza; expresión propia | — | I 6.5 | p. 43 |
| PLLC-ej-yv | Con llamada por valor, Y no termina; envolviendo la autoaplicación en una λ (η inversa) se obtiene Yv, que sí; prueba de que da un punto fijo | Y por valor | ejemplo | 3 | es la Y que funciona en Scheme | ML-12-ej3, ML-12.13, TLS-Y, L26-ej8, MIC-ej-orden-aplicativo | I 6.7 | p. 43–45 |
| PLLC-ej-eval-iswim | La función de evaluación de ISWIM: un número o «una función» | evaluador | ejemplo | 2 | puro | — | I 9 | p. 45 |
| PLLC-5.2 | Discutir una función de evaluación más fina, que distingue funciones distintas: por qué no es una función | semántica | pregunta | 3 | — | — | fuera: semántica formal | p. 45 |
| PLLC-ej-consistencia-iswim | Consistencia de ISWIM por reducción paralela | Church-Rosser | ejemplo | 3 | — | — | fuera: prueba formal de Church-Rosser | p. 45–49 |
| PLLC-5.3 | Probar que la reducción paralela se preserva por sustitución | reducción paralela | demostración | 3 | — | — | fuera: prueba formal de Church-Rosser | p. 49 |
| PLLC-5.4 | Probar un lema de intercambio de sustituciones | sustitución | demostración | 3 | — | — | fuera: prueba formal de Church-Rosser | p. 49 |
| PLLC-5.5 | Probar que la clausura de la reducción paralela coincide con la reducción en varios pasos | reducción paralela | demostración | 3 | — | — | fuera: prueba formal de Church-Rosser | p. 49 |
| PLLC-ej-equivalencia-observacional | Dos expresiones son observacionalmente equivalentes si se pueden intercambiar en cualquier programa sin cambiar su resultado; la igualdad del cálculo es más débil | equivalencia observacional | ejemplo | 3 | solo la idea, como definición precisa de «reemplazar iguales por iguales» | — | I 2.3 | p. 49–51 |
| PLLC-5.6 | Con una evaluación que solo dice si hay valor, caracterizar su equivalencia observacional | equivalencia observacional | demostración | 3 | — | — | fuera: semántica formal | p. 51 |

### Capítulo 6 — Standard Reduction

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-contextos-de-evaluacion | Contextos de evaluación (el agujero va en el primer argumento que no es valor, nunca dentro de una λ); un paso estándar parte el programa en contexto y redex, de una sola forma | contextos de evaluación | ejemplo | 2 | en el reductor, la función que separa contexto y redex | — | I 9 | p. 53–55 |
| PLLC-6.1 | Reducir a un valor con pasos estándar, marcando el contexto de evaluación en cada paso | reducción estándar | pregunta | 2 | expresión propia; el contexto como término con un agujero `[]` | — | I 9 | p. 55 |
| PLLC-6.2 | Discutir una evaluación que distingue funciones, ahora con reducción estándar | semántica | pregunta | 3 | — | — | fuera: semántica formal | p. 55 |
| PLLC-ej-teorema-reduccion-estandar | Prueba del teorema de la reducción estándar: si hay valor, la reducción estándar lo alcanza | reducción estándar | ejemplo | 3 | — | — | fuera: semántica formal | p. 56–63 |
| PLLC-ej-equivalencia-observacional-estandar | Pruebas de no equivalencia observacional con la reducción estándar | equivalencia observacional | ejemplo | 3 | — | — | fuera: semántica formal | p. 63–66 |
| PLLC-ej-evaluacion-uniforme | La evaluación como iteración de pasos estándar hasta un valor o un estado trabado (un error) | evaluador por pasos | ejemplo | 2 | puro | — | I 9 | p. 66–68 |

### Capítulo 7 — Machines

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-maquina-cc | Máquina CC: el estado es la expresión de control y el contexto de evaluación; cada regla mueve el foco o reduce | máquina de reducción | ejemplo | 3 | estado como lista; una función pura de un estado al siguiente | — | IV (máquinas abstractas) | p. 69–72 |
| PLLC-7.1 | Ejecutar la máquina CC sobre una aplicación de orden superior hasta un valor | máquina CC | pregunta | 2 | expresión propia | — | IV (máquinas abstractas) | p. 72 |
| PLLC-7.2 | Implementar la máquina CC | máquina CC | ejercicio | 3 | en Scheme puro; etapa opcional del reductor | — | IV (máquinas abstractas) | p. 72 |
| PLLC-ej-maquina-scc | Máquina SCC: evita volver a recorrer el contexto, tomando siempre la aplicación más interna | máquina de reducción | ejemplo | 3 | puro | — | IV (máquinas abstractas) | p. 72–75 |
| PLLC-7.3 | Ejecutar la máquina SCC sobre la misma expresión | máquina SCC | pregunta | 2 | expresión propia | — | IV (máquinas abstractas) | p. 75 |
| PLLC-7.4 | Implementar la máquina SCC | máquina SCC | ejercicio | 3 | en Scheme puro | — | IV (máquinas abstractas) | p. 75 |
| PLLC-ej-maquina-ck | Máquina CK: el contexto pasa a ser una pila de marcos (la continuación), con una regla por marco | continuación como dato | ejemplo | 3 | puro; la continuación como lista de marcos | — | IV | p. 75–77 |
| PLLC-7.5 | Ejecutar la máquina CK sobre la misma expresión | máquina CK | pregunta | 2 | expresión propia | — | IV | p. 77 |
| PLLC-7.6 | Implementar la máquina CK | máquina CK | ejercicio | 3 | en Scheme puro | — | IV | p. 77 |
| PLLC-ej-maquina-cek | Máquina CEK: en lugar de sustituir, un entorno asocia variables con valores; las λ se vuelven clausuras | entornos y clausuras | ejemplo | 3 | entorno como lista de asociación | CA-ej-mini-scheme-entorno [?] | IV (máquinas abstractas) | p. 77–80 |
| PLLC-7.7 | Ejecutar la máquina CEK sobre la misma expresión | máquina CEK | pregunta | 2 | expresión propia | — | IV (máquinas abstractas) | p. 80 |
| PLLC-7.8 | Implementar la máquina CEK | máquina CEK | ejercicio | 3 | en Scheme puro; etapa opcional del evaluador | — | IV (máquinas abstractas) | p. 80 |
| PLLC-ej-resumen-de-maquinas | Las cuatro máquinas lado a lado, con sus reglas completas | máquinas abstractas | ejemplo | 2 | tabla de referencia para los proyectos | — | IV (máquinas abstractas) | p. 81–82 |

### Capítulo 8 — SECD, Tail Calls, and Safe for Space

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-secd | La máquina SECD de Landin, con pila, entorno, control y volcado, comparada con la CEK | máquinas abstractas | ejemplo | 3 | — | — | fuera: máquinas de implementación (como SICP cap. 5) | p. 83–84 |
| PLLC-ej-llamadas-de-cola | En la CEK una llamada en posición de cola no hace crecer la continuación; en la SECD sí: «recursión de cola» es una propiedad de la implementación | recursión de cola | ejemplo | 2 | solo la idea: un proceso iterativo corre en espacio constante | CA-ej-theta [?] | I 3.10 | p. 84–86 |
| PLLC-8.1 | Decidir cuáles de tres bucles con Yv corren en espacio acotado: el que llama en posición de cola y el que no | recursión de cola | pregunta | 2 | en Scheme, tres procedimientos recursivos; ¿cuáles son procesos iterativos? | — | I 3.7 | p. 85–86 |
| PLLC-8.2 | Decidir cuáles de tres programas corren en un espacio que no depende de `n` (uno con una negación después de la llamada) | recursión de cola | pregunta | 2 | como PLLC-8.1 | — | I 3.7 | p. 86 |
| PLLC-ej-espacio-de-entornos | Seguridad de espacio: un entorno no debe retener valores que ya no se usan | espacio de los entornos | ejemplo | 3 | — | — | fuera: gestión de memoria | p. 86–87 |

### Capítulo 9 — Continuations

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-letcc | Guardar el contexto actual como valor (`letcc`) y volver a él (`cc`), con la regla de la máquina textual | continuaciones | ejemplo | 3 | en R5RS, `call-with-current-continuation` | TSPL-3.3-ej1 [?] | IV | p. 89–91 |
| PLLC-ej-cek-con-continuaciones | La CEK extendida: la continuación guardada es la pila de marcos misma | continuaciones como dato | ejemplo | 3 | puro | — | IV | p. 91–92 |
| PLLC-9.1 | Ejecutar la CEK extendida sobre una suma que salta con una continuación | continuaciones | pregunta | 2 | en Scheme, con `call/cc` | — | IV | p. 91 |
| PLLC-9.2 | Simplificar la gramática de continuaciones y las reglas de la CEK extendida | continuaciones | ejercicio | 3 | — | — | IV | p. 91 |
| PLLC-9.3 | Con un par de funciones que pasan su continuación, decidir qué calcula una expresión | continuaciones | pregunta | 3 | en Scheme, con `call/cc` | — | IV | p. 91 |
| PLLC-9.4 | ¿Qué hace `call/cc` aplicado a sí mismo dos veces, aplicado a otro igual? | rompecabezas de continuaciones | pregunta | 3 | en Scheme, con `call/cc` | — | IV | p. 91 |
| PLLC-9.5 | ¿Corre en espacio acotado esa expresión en la CEK extendida? | continuaciones y espacio | pregunta | 3 | — | — | IV | p. 91–92 |
| PLLC-9.6 | Lo mismo con una variante de la expresión | continuaciones y espacio | pregunta | 3 | — | — | IV | p. 92 |

### Capítulo 10 — Errors and Exceptions

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-errores-que-abortan | ISWIM con errores: una primitiva sin sentido da un error y el error descarta su contexto | errores | ejemplo | 2 | en el evaluador del curso, el error es un símbolo que se propaga | MIC-ej-errores [?] | I 10 | p. 93–95 |
| PLLC-10.1 | Dos reducciones distintas de una suma con dos errores: el error que sale depende del orden de evaluación | orden observable | pregunta | 2 | en R5RS el orden de los argumentos no está especificado: el mismo fenómeno con dos errores | — | I 6.1 | p. 95 |
| PLLC-10.2 | Probar que un paso desde una expresión con error da otra expresión con el mismo error | errores | demostración | 3 | — | — | fuera: semántica formal | p. 96 |
| PLLC-10.3 | Probar que un error en un contexto de evaluación sigue en un contexto de evaluación después de un paso | errores | demostración | 3 | — | — | fuera: semántica formal | p. 96 |
| PLLC-10.4 | Adaptar la prueba de un teorema del cap. 6 a ISWIM con errores | errores | demostración | 3 | — | — | fuera: semántica formal | p. 99 |
| PLLC-10.5 | Con un solo error, otra regla de propagación por las aplicaciones; comparar | errores | demostración | 3 | — | — | fuera: semántica formal | p. 99 |
| PLLC-10.6 | Una evaluación que no distingue errores: ¿cambia la equivalencia observacional? | equivalencia observacional | demostración | 3 | — | — | fuera: semántica formal | p. 102 |
| PLLC-10.7 | Mostrar que los errores revelan en qué orden un procedimiento llama a sus argumentos funcionales | orden observable | demostración | 3 | — | — | fuera: semántica formal | p. 102 |
| PLLC-10.8 | Relacionar la igualdad de ISWIM con la de ISWIM con errores y sus equivalencias observacionales | equivalencia observacional | demostración | 3 | — | — | fuera: semántica formal | p. 102 |
| PLLC-ej-excepciones | Excepciones: `throw` y un manejador que atrapa, con su cálculo y su reducción estándar | excepciones | ejemplo | 3 | — | TSPL-3.5.3 [?] | IV | p. 102–107 |
| PLLC-10.9 | Una evaluación con manejadores que no distingue los valores arrojados | excepciones | demostración | 3 | — | — | fuera: semántica formal | p. 106 |
| PLLC-10.10 | Una evaluación todavía más débil para ISWIM con manejadores | excepciones | demostración | 3 | — | — | fuera: semántica formal | p. 107 |
| PLLC-ej-maquinas-con-excepciones | La máquina CC extendida con manejadores y la máquina CCH, que guarda una pila de manejadores | máquinas con excepciones | ejemplo | 3 | — | — | IV | p. 107–109 |
| PLLC-10.11 | Probar un teorema sobre la máquina CC con manejadores | excepciones | demostración | 3 | — | — | fuera: semántica formal | p. 108 |
| PLLC-10.12 | Probar que una regla de la máquina sobra si el programa se envuelve en un manejador | excepciones | demostración | 3 | — | — | fuera: semántica formal | p. 108 |
| PLLC-10.13 | Probar la corrección de la máquina CCH | excepciones | demostración | 3 | — | — | fuera: semántica formal | p. 109 |
| PLLC-10.14 | Implementar las máquinas CC con manejadores y CCH | máquinas con excepciones | ejercicio | 3 | en Scheme puro | — | IV | p. 109 |
| PLLC-10.15 | Derivar las máquinas CK y CEK con excepciones a partir de la CCH | máquinas con excepciones | ejercicio | 3 | — | — | IV | p. 109 |
| PLLC-10.16 | Diseñar una CCH con un registro para el manejador actual y probar que equivale a la original | máquinas con excepciones | demostración | 3 | — | — | fuera: semántica formal | p. 109 |

### Capítulo 11 — Imperative Assignment

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-asignacion | Asignación con un almacenamiento: las variables asignables nombran celdas, y la máquina lleva el almacenamiento aparte | estado | ejemplo | 3 | efectos: no en la Parte I | — | III | p. 111–114 |
| PLLC-11.1 | Rehacer la evaluación de un contador que acumula con asignación dentro de un bucle recursivo | estado | pregunta | 2 | efectos (`set!`) | — | III | p. 115 |
| PLLC-ej-recoleccion-de-basura | Recolección de basura como regla de reducción: las celdas que ya no se alcanzan se descartan | recolección de basura | ejemplo | 3 | — | — | fuera: gestión de memoria | p. 114–116 |
| PLLC-11.2 | Por qué una regla que recoge una celda por vez no alcanza (conteo de referencias) | recolección de basura | pregunta | 3 | — | — | fuera: gestión de memoria | p. 115 |
| PLLC-ej-ceks | La máquina CEKS: la CEK más un almacenamiento, y cómo implementar la recolección | máquina con estado | ejemplo | 3 | efectos | — | III | p. 116–118 |
| PLLC-11.3 | Implementar la CEKS con un paso de recolección cada dos | máquina con estado | ejercicio | 3 | — | — | fuera: gestión de memoria | p. 118 |

### Capítulo 12 — Types

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-juicios-de-tipo | Un lenguaje de números y booleanos con reglas de tipo: una expresión mal tipada se rechaza antes de evaluarla | tipos estáticos | ejemplo | 2 | recuadro ML; en Scheme el error llega al evaluar | MIC-ej-estatico-dinamico | I 2.8 | p. 121–124 |
| PLLC-12.1 | Dar el árbol de prueba del tipo de un condicional con sumas y pruebas de cero | derivación de tipos | demostración | 2 | — | — | fuera: derivaciones formales de tipos | p. 124 |
| PLLC-12.2 | Probar el lema del contexto de evaluación único | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 124 |
| PLLC-12.3 | Probar el lema del tipo único | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 124 |
| PLLC-12.4 | Probar un lema de progreso | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 124 |
| PLLC-12.5 | Probar un lema de preservación | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 124 |
| PLLC-ej-solidez | Solidez: un programa bien tipado no se traba; progreso más preservación | solidez | ejemplo | 2 | recuadro ML: «los programas bien tipados no fallan» | — | I 2.6 | p. 124–126 |
| PLLC-12.6 | Probar el teorema de solidez a partir de la preservación en varios pasos | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 125 |

### Capítulo 13 — Simply Typed ISWIM

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-tipos-de-funcion | Tipos de función `T1 → T2` y abstracciones con el tipo de su parámetro | tipos de función | ejemplo | 1 | recuadro ML | MIC-ej-ml-funciones | I 5.7 | p. 127–128 |
| PLLC-ej-reglas-de-tipo | Las reglas de tipo de ISWIM con tipos simples y su solidez | sistema de tipos | ejemplo | 3 | — | — | fuera: semántica formal | p. 128–131 |
| PLLC-13.1 | Elegir los tipos que faltan en una aplicación de funciones de orden superior y probar que la expresión los tiene | deducir tipos | ejercicio | 2 | recuadro ML: solo deducir los tipos, sin árbol de prueba | — | I 5.5 | p. 130 |
| PLLC-13.2 | Probar la preservación para ISWIM con tipos simples | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 130 |
| PLLC-13.3 | Probar el progreso para ISWIM con tipos simples | solidez | demostración | 3 | — | — | fuera: semántica formal | p. 130 |
| PLLC-ej-normalizacion | Con tipos simples todo programa termina: la autoaplicación no tiene tipo, así que Ω y Y no se pueden escribir | normalización | ejemplo | 2 | recuadro ML de 6.7 | MIC-ej-lambda-en-ml | I 6.7 | p. 131–133 |

### Capítulo 14 — Variations on Simply Typed ISWIM

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-condicionales-y-pares-tipados | Booleanos con `if` y pares con tipo producto | tipos producto | ejemplo | 2 | recuadro ML | MIC-ej-ml-listas-y-tuplas | I 4.1 | p. 135–137 |
| PLLC-14.1 | Completar la extensión con booleanos: reglas de tipo, contextos y reducciones | sistema de tipos | demostración | 3 | — | — | fuera: semántica formal | p. 136 |
| PLLC-14.2 | Mostrar que el primero de un par tiene tipo y valor | tipos producto | demostración | 2 | — | — | fuera: derivaciones formales de tipos | p. 137 |
| PLLC-ej-variantes | Tipos suma (variantes) con inyecciones y análisis de casos; listas de números con ellas | tipos suma | ejemplo | 2 | recuadro ML (`datatype`); en Scheme, listas etiquetadas | MIC-ej-ml-tipos-nuevos, ML-5-ej2 [?] | I 4.1 | p. 137–138 |
| PLLC-14.3 | Mostrar que la prueba de lista vacía de una lista de un elemento tiene tipo y valor | tipos suma | demostración | 2 | — | — | fuera: derivaciones formales de tipos | p. 138 |
| PLLC-ej-fix | Como la autoaplicación no tipa, la recursión entra como primitiva `fix` con su regla de tipo | recursión con tipos | ejemplo | 2 | recuadro ML de 6.7 (`let rec`) | — | I 6.7 | p. 138–139 |
| PLLC-14.4 | `fix` de la identidad tiene cualquier tipo: ¿qué número da al evaluarlo? | no terminación y tipos | pregunta | 2 | recuadro ML; la respuesta es que no termina ($\bot$) | — | I 6.6 | p. 139 |

### Capítulo 15 — Polymorphism

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-polimorfismo | Funciones polimórficas con cuantificación explícita sobre tipos (la identidad para cualquier tipo) | polimorfismo | ejemplo | 2 | recuadro ML: en ML la cuantificación es implícita | MIC-ej-ml-polimorfismo | I 5.7 | p. 141–143 |
| PLLC-15.1 | Mostrar el tipo polimórfico de la función que intercambia los componentes de un par | polimorfismo | demostración | 2 | — | — | fuera: derivaciones formales de tipos | p. 143 |
| PLLC-15.2 | Dar tipos polimórficos a la codificación de pares del cálculo λ | polimorfismo | ejercicio | 3 | — | — | fuera: polimorfismo explícito (Sistema F) | p. 143 |

### Capítulo 16 — Type Inference

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-inferencia | Inferir tipos sin anotaciones: generar ecuaciones entre variables de tipo y resolverlas por unificación | inferencia de tipos | ejemplo | 2 | recuadro ML: cómo se deduce el tipo de una función | MIC-ej-ml-polimorfismo [?], C311-a11 [?] | I 5.7 | p. 145–149 |
| PLLC-16.1 | Generar las restricciones de tipo de una expresión chica | inferencia de tipos | pregunta | 2 | — | — | IV | p. 147 |
| PLLC-16.2 | Resolver esas restricciones con el algoritmo de unificación | unificación | pregunta | 2 | la unificación de términos se programa en la Parte IV (Prolog) | ML-5-ej9 [?] | IV | p. 149 |
| PLLC-ej-polimorfismo-de-let | Inferir polimorfismo: generalizar el tipo de una definición de `let` | polimorfismo de `let` | ejemplo | 3 | recuadro ML | C311-a11-D [?] | I 5.5 | p. 149–150 |

### Capítulo 17 — Recursive Types

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-tipos-recursivos | Tipos recursivos (µ): una lista de números es vacía o un par de número y lista; con ellos la autoaplicación vuelve a tener tipo | tipos recursivos | ejemplo | 3 | recuadro ML (`datatype` recursivo) | MIC-ej-ml-arboles [?] | I 4.1 | p. 151–155 |
| PLLC-17.1 | Mostrar que una versión tipada de Ω reduce a sí misma | tipos recursivos | demostración | 3 | — | — | fuera: tipos recursivos formales | p. 153 |
| PLLC-17.2 | Mostrar que esa versión de Ω tiene tipo | tipos recursivos | demostración | 3 | — | — | fuera: tipos recursivos formales | p. 154 |
| PLLC-17.3 | Mostrar que el primero de una lista de un elemento reduce a ese elemento y tiene tipo número | tipos recursivos | demostración | 3 | — | — | fuera: tipos recursivos formales | p. 155 |

### Capítulo 18 — Data Abstraction and Existential Types

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-abstraccion-de-datos | Un cliente que depende de la representación se rompe al cambiarla; una biblioteca que la oculta (tipos existenciales, módulos) lo impide | abstracción de datos | ejemplo | 2 | idea para las barreras de abstracción | — | III | p. 157–161 |
| PLLC-18.1 | Mostrar el tipo y el valor de un uso de un paquete existencial | tipos existenciales | demostración | 3 | — | — | fuera: tipos existenciales | p. 161 |

### Capítulo 19 — Subtyping

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-subtipos | Registros y subtipos; subtipos de funciones (contravariancia) y de campos | subtipos | ejemplo | 3 | — | — | fuera: subtipos y objetos | p. 163–167 |
| PLLC-19.1 | ¿Tiene tipo un condicional cuyas ramas son registros de tipos distintos? Proponer una regla sólida | subtipos | pregunta | 3 | — | — | fuera: subtipos y objetos | p. 164 |

### Capítulo 20 — Objects and Classes

| id | resumen | concepto | tipo | dif. | adaptación | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| PLLC-ej-minijava | MiniJava: sintaxis, evaluación, chequeo de tipos y solidez de un núcleo de Java con clases | objetos y clases | ejemplo | 3 | — | — | fuera: Java y objetos | p. 169–184 |
| PLLC-20.1 | Qué pasa con la solidez si se cambia una regla de la conversión de `null` | solidez | pregunta | 3 | — | — | fuera: Java y objetos | p. 173 |
| PLLC-20.2 | Evaluar el programa de ejemplo del capítulo | evaluación de objetos | pregunta | 2 | — | — | fuera: Java y objetos | p. 173 |
| PLLC-20.3 | Mostrar que las expresiones de un programa chico están bien tipadas | tipos de objetos | demostración | 3 | — | — | fuera: Java y objetos | p. 175 |
| PLLC-20.4 | Mostrar que el programa de ejemplo está bien tipado | tipos de objetos | demostración | 3 | — | — | fuera: Java y objetos | p. 175 |
| PLLC-20.5 | Agregar un operador de prueba de clase y extender la prueba de solidez | tipos de objetos | demostración | 3 | — | — | fuera: Java y objetos | p. 180 |

## 4. Enfoque didáctico

Felleisen y Flatt escriben para posgrado, con definiciones por reglas y pruebas. El curso no toma
las pruebas, pero sí cuatro cosas que ningún otro banco da tan claras: la presentación compacta del
cálculo λ (cap. 4), la diferencia entre el cálculo y Scheme (cap. 5), el camino de la reducción a
las máquinas (caps. 6 y 7) y la recursión de cola como propiedad de la implementación (cap. 8).

### 4.1 Un lenguaje es texto, y evaluar es reescribir texto

El cap. 1 no empieza con λ sino con un lenguaje de juguete (booleanos con un operador) y una
relación de un paso. Sobre él muestra todo el vocabulario: un paso, la clausura reflexiva y
transitiva, la clausura compatible (reducir adentro de una subexpresión), la función de evaluación y
el contexto como expresión con un agujero. Cuando llega el cálculo λ, solo cambia la relación.

- **Frente a MacLennan (cap. 9) y FRSF:** los dos presentan las reglas de reducción directamente
  sobre términos λ. Un lenguaje más chico separa las dos dificultades: qué es una relación de
  reducción y qué es la sustitución. El curso puede usar el lenguaje de booleanos en 6.5 como
  calentamiento de cinco minutos, y como primera etapa del evaluador de I 10.

### 4.2 El cálculo λ en catorce páginas

El cap. 4 recorre en orden: funciones anónimas y currificación, gramática, variables libres,
sustitución que renombra, α, β y η, convenciones de paréntesis, booleanos, pares, numerales de
Church (con el predecesor por pares envueltos), la recursión ilegal como macro, la autoaplicación
del fabricante, sacar la autoaplicación y Y. Cada paso tiene su ejercicio corto («mostrar que el
sucesor de uno es dos»).

- **Frente a Michaelson:** la misma secuencia, pero con numerales de Church en lugar de pares
  anidados, y con la recursión derivada desde la multiplicación. Michaelson muestra trazas
  completas; Felleisen y Flatt muestran las ecuaciones y dejan las trazas como ejercicio. El curso
  usa Michaelson para presentar y Felleisen y Flatt para los ejercicios cortos de 6.6.
- **Frente a *The Little Schemer*:** la derivación de Y en tres pasos (fabricante, `(t t)`, sacar
  la autoaplicación) es la de TLS, escrita en una página y con términos. Sirve como resumen al
  final de 6.7, después del diálogo.

### 4.3 Por qué Scheme no es el cálculo λ: llamada por valor y Yv

Con un ejemplo de una línea (una función constante aplicada a un argumento sin sentido), el cap. 5
muestra que el cálculo λ ignora argumentos que Scheme evalúa. De ahí salen los valores, la regla βv
(solo se aplica una abstracción a un valor) y la consecuencia práctica: Y no termina en Scheme, y
envolver la autoaplicación en una λ da Yv, que sí. Es la explicación más directa de por qué el Y de
6.7 tiene que escribirse con una expansión η.

- **Frente a MacLennan (cap. 12) y Michaelson (cap. 8):** los dos llegan a la misma conclusión
  después de comparar estrategias en general. Felleisen y Flatt la ligan a un lenguaje real y a una
  definición precisa de valor.

### 4.4 De la reducción a las máquinas

Los caps. 6 y 7 transforman, paso a paso, la reducción de texto en algo que se puede implementar:
contextos de evaluación (dónde reducir), máquina CC (el contexto aparte), SCC (sin recorrerlo cada
vez), CK (el contexto como pila de marcos: la continuación) y CEK (entornos y clausuras en lugar de
sustitución). Cada máquina tiene su ejercicio de traza y su ejercicio de implementación.

- **Frente a *Concrete Abstractions* (cap. 10) y SICP (cap. 4):** esos evaluadores van directo a
  entornos. Felleisen y Flatt muestran por qué el entorno reemplaza a la sustitución. El curso
  puede usar CC como etapa avanzada del reductor I 9 (elegir el redex con un contexto), CEK como
  etapa avanzada del evaluador I 10, y CK como puente hacia las continuaciones de la Parte IV.

### 4.5 La recursión de cola es una propiedad de la implementación

El cap. 8 muestra que en la máquina CEK una llamada en posición de cola no agrega marcos a la
continuación, y que en la SECD sí. La pregunta «¿corre en espacio acotado?» de los ejercicios 8.1 y
8.2 es la misma que 3.7 hace con procesos recursivos e iterativos, pero contestada mirando la pila.

### 4.6 Tipos: solo para los recuadros

La parte III es teoría de tipos formal. Para el curso quedan cinco ideas para los recuadros
«La misma idea en Haskell / ML»: tipos de función, sumas y productos, por qué Y no tipa y la
recursión entra como `fix` o `let rec`, polimorfismo, e inferencia por unificación.

### 4.7 Resumen: rasgo y lugar

| rasgo | lugar en el curso | se combina con |
|---|---|---|
| Lenguaje de juguete antes del cálculo λ (relación, clausuras, contexto) | Calentamiento de 6.5; primera etapa de I 10 | Reglas de FRSF (`FRSF-lambda-sust`) |
| Cálculo λ completo y compacto, con ejercicios cortos | Ejercicios de 6.4–6.6 | Trazas de Michaelson, propiedades de MacLennan 8 |
| Numerales de Church con predecesor por pares | 6.6, comparado con los naturales de Michaelson | `CS2500-S23-Lab8-14`–`17`, `61A-H4.X2` |
| Derivación de Y en tres pasos | Cierre de 6.7 | TLS cap. 9, Michaelson cap. 4 |
| Llamada por valor, valores y Yv | 6.1 (ejemplo de una línea) y 6.7 (Yv) | MacLennan 12, Michaelson 8 |
| Equivalencia observacional | Nota en 2.3: definición precisa de reemplazar iguales por iguales | MacLennan 1.4 |
| Contextos de evaluación y máquinas CC/SCC | Etapa avanzada de I 9 | — |
| Máquina CEK: entornos en lugar de sustitución | Etapa avanzada de I 10 | *Concrete Abstractions* 10 |
| Máquina CK: la continuación como pila de marcos | Parte IV, antes de `call/cc` | TSPL 3.3 |
| Llamadas de cola y espacio acotado | 3.7 | *Concrete Abstractions* 3 |
| Orden de evaluación observable con errores | 6.1 | — |
| Tipos de función, sumas, `fix`, polimorfismo, inferencia | Recuadros ML de 4.1, 5.1, 5.3 y 6.7 | Michaelson cap. 9 |

## 5. Qué tomar

### Los mejores ítems, por capítulo del curso

- **Capítulo 2:** `PLLC-ej-equivalencia-observacional` como nota de 2.3.
- **Capítulo 3:** `PLLC-ej-llamadas-de-cola`, `PLLC-8.1` y `PLLC-8.2` reescritos como procedimientos
  Scheme en 3.7.
- **Capítulo 6:** `PLLC-ej-llamada-por-valor` y `PLLC-10.1` en 6.1; el lenguaje de booleanos
  (`PLLC-ej-relaciones-y-clausuras`, `PLLC-1.2`–`PLLC-1.4`) en 6.5; `PLLC-4.1`, `PLLC-4.4`,
  `PLLC-4.6`–`PLLC-4.9`, `PLLC-4.13` en 6.4–6.6; `PLLC-ej-autoaplicacion`,
  `PLLC-ej-sacar-autoaplicacion`, `PLLC-4.11`, `PLLC-4.14` y `PLLC-ej-yv` en 6.7.
- **Proyectos:** `PLLC-ej-contextos-de-evaluacion`, `PLLC-6.1` y la máquina CC (`PLLC-7.1`,
  `PLLC-7.2`) para I 9; el lenguaje de booleanos (`PLLC-ej-funcion-de-evaluacion`), los errores
  (`PLLC-ej-errores-que-abortan`) y la máquina CEK (`PLLC-7.7`, `PLLC-7.8`) para I 10.
- **Parte IV:** la máquina CK (`PLLC-7.5`, `PLLC-7.6`) y las continuaciones del cap. 9.

### Cambios que este relevamiento sugiere en otros archivos

- [parte-1.md](../parte-1.md), 6.7: decir que el Y que se programa en Scheme es la variante por
  valor (Yv), y por qué.
- [parte-1.md](../parte-1.md), proyectos I 9 e I 10: las máquinas CC y CEK como etapas opcionales.

## 6. Cifras

### Filas por capítulo del libro

| Capítulo | Ejercicios | Ejemplos | Filas | Parte I (1–6) | Proyectos | III | IV | Fuera |
|---|---|---|---|---|---|---|---|---|
| 1. Computing with Text | 5 | 3 | 8 | 7 | 1 | 0 | 0 | 0 |
| 2. Structural Induction | 6 | 2 | 8 | 3 | 0 | 0 | 0 | 5 |
| 3. Consistency of Evaluation | 2 | 1 | 3 | 1 | 0 | 0 | 0 | 2 |
| 4. The λ-Calculus | 15 | 11 | 26 | 26 | 0 | 0 | 0 | 0 |
| 5. ISWIM | 6 | 7 | 13 | 5 | 2 | 0 | 0 | 6 |
| 6. Standard Reduction | 2 | 4 | 6 | 0 | 3 | 0 | 0 | 3 |
| 7. Machines | 8 | 5 | 13 | 0 | 10 | 0 | 3 | 0 |
| 8. SECD, Tail Calls, and Safe for Space | 2 | 3 | 5 | 3 | 0 | 0 | 0 | 2 |
| 9. Continuations | 6 | 2 | 8 | 0 | 0 | 0 | 8 | 0 |
| 10. Errors and Exceptions | 16 | 3 | 19 | 1 | 1 | 0 | 4 | 13 |
| 11. Imperative Assignment | 3 | 3 | 6 | 0 | 0 | 3 | 0 | 3 |
| 12. Types | 6 | 2 | 8 | 2 | 0 | 0 | 0 | 6 |
| 13. Simply Typed ISWIM | 3 | 3 | 6 | 3 | 0 | 0 | 0 | 3 |
| 14. Variations on Simply Typed ISWIM | 4 | 3 | 7 | 4 | 0 | 0 | 0 | 3 |
| 15. Polymorphism | 2 | 1 | 3 | 1 | 0 | 0 | 0 | 2 |
| 16. Type Inference | 2 | 2 | 4 | 2 | 0 | 0 | 2 | 0 |
| 17. Recursive Types | 3 | 1 | 4 | 1 | 0 | 0 | 0 | 3 |
| 18. Data Abstraction and Existential Types | 1 | 1 | 2 | 0 | 0 | 1 | 0 | 1 |
| 19. Subtyping | 1 | 1 | 2 | 0 | 0 | 0 | 0 | 2 |
| 20. Objects and Classes | 5 | 1 | 6 | 0 | 0 | 0 | 0 | 6 |
| **Total** | **98** | **59** | **157** | **59** | **17** | **4** | **17** | **60** |

### Filas por sección del curso

| Capítulo del curso | Filas | Secciones |
|---|---|---|
| 2. Funciones y transparencia referencial | 3 | 2.3: 1, 2.8: 2 |
| 3. Secuencias, conjuntos y funciones finitas | 3 | 3.7: 3 |
| 4. Árboles y grafos | 3 | 4.1: 3 |
| 5. Funciones de orden superior | 5 | 5.1: 3, 5.3: 2 |
| 6. Evaluación diferida y cálculo lambda | 45 | 6.1: 2, 6.4: 5, 6.5: 12, 6.6: 12, 6.7: 11, 6.8: 3 |
| Proyecto I 9 (reductor del cálculo lambda) | 11 | — |
| Proyecto I 10 (evaluador de expresiones) | 6 | — |
| Parte III | 4 | asignación y máquina CEKS, abstracción de datos |
| Parte IV | 17 | máquina CK, continuaciones, excepciones, unificación |
| Fuera | 60 | ver motivos |
| **Total** | **157** | |

Las filas de 2.8, 4.1, 5.1, 5.3 y cuatro de 6.7 son material de recuadros ML.

### Duplicados

47 de las 157 filas remiten a otro banco o a FRSF; 25 tienen al menos una equivalencia sin la marca
`[?]`. Por fuente (una fila puede contar en varias): Michaelson, 27; MacLennan, 21; HtDP e Indiana,
7; FRSF, 5; *Concrete Abstractions*, 5; *The Little Schemer*, 5; MIT, 5; Berkeley, 4; TSPL4, 3.
Las fusiones más claras:

- el cap. 4 entero con Michaelson caps. 2–4 y MacLennan cap. 8: booleanos (`MIC-ej-condicional`,
  `ML-8-ej7`), pares (`MIC-ej-hacer-par`, `ML-8-ej8`), y/o (`ML-8.11`), autoaplicación
  (`MIC-ej-pasarse-a-si-misma`, `TLS-9.125-9.144`, `CA-ej-factorial-autoaplicado`), Y
  (`ML-8-ej11`, `TLS-Y`, `L26-ej9`);
- los numerales de Church con `61A-H4.X2` y `C311-a3-6`;
- Yv con `ML-12-ej3`, `TLS-Y`, `L26-ej8` y `MIC-ej-orden-aplicativo`;
- la sustitución con `FRSF-lambda-sust` y la reducción paso a paso con `FRSF-guia1-ej6`.

Las máquinas (caps. 7 a 11) no tienen duplicados: ningún otro banco las trae.

### Motivos de "fuera"

| Motivo | Filas |
|---|---|
| semántica formal (pruebas sobre errores, excepciones, equivalencias, solidez) | 27 |
| Java y objetos | 6 |
| inducción sobre derivaciones, de posgrado | 5 |
| prueba formal de Church-Rosser | 5 |
| gestión de memoria | 4 |
| derivaciones formales de tipos | 4 |
| tipos recursivos formales | 3 |
| subtipos y objetos | 2 |
| prueba formal de terminación | 1 |
| máquinas de implementación (como SICP cap. 5) | 1 |
| polimorfismo explícito (Sistema F) | 1 |
| tipos existenciales | 1 |
| **Total** | **60** |
