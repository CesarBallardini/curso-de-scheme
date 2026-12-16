# Banco de ejercicios: Hailperin, Kaiser y Knight, *Concrete Abstractions*

Relevamiento completo de Max Hailperin, Barbara Kaiser y Karl Knight, *Concrete Abstractions: An
Introduction to Computer Science Using Scheme* (Brooks/Cole, 1999). Se leyeron el prefacio, los quince
capítulos con sus recuadros, problemas de repaso, inventarios y notas, y el apéndice de extensiones
no estándar. Se inventarían los **434 ejercicios** del libro (los «review problems» del final de cada
capítulo llevan la misma numeración y están incluidos) y los **ejemplos trabajados** del texto que
vale la pena reutilizar: una fila por ítem.

La fuente es la conversión local a Markdown en `libros/hailperin-kaiser-knight-concrete-abstractions/`
(texto de un PDF; ignorada por git, ver `libros/README.md`). Su `README.md` enumera los defectos de la
conversión que afectan la lectura: las figuras no están (las imágenes de las colchas y los fractales
se conocen solo por el texto), las fórmulas pierden la disposición (los exponentes quedan pegados a la
base: `2n` es 2ⁿ) y las tablas salen como párrafos.

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide o se muestra, no traducen el
  enunciado ni lo citan. Los nombres de procedimientos del libro (`together-copies-of`, `survives?`,
  `make-verifier`) se conservan solo para identificar el ítem. Donde el curso ya tiene un nombre en
  castellano (`largo`, `pertenece?`, `filtrar`, `plegar`, `componer`, `concatenar`) se usa ese, y para
  las demás se sugiere un nombre por el valor que devuelven; lo decide quien escriba la sección.
- Los datos del libro (recetas, impuestos de Estados Unidos, códigos de productos y giros postales
  norteamericanos, la canción navideña) no se toman: cada enunciado del curso lleva datos propios.
- La columna URL da el archivo dentro de `libros/hailperin-kaiser-knight-concrete-abstractions/`, por
  su número (`04` a `08` los capítulos 1 a 5, `10` a `14` los capítulos 6 a 10, `16` a `20` los
  capítulos 11 a 15), y la página impresa. Es una copia local de trabajo, **no se publica**.
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos integradores
  son `I 7` a `I 10`) y las notas de las Partes II–IV de [README.md](../README.md).

## 1. El libro y su enfoque

**Estructura.** Tres partes, quince capítulos y un apéndice. Cada capítulo termina con una sección de
aplicación, problemas de repaso, un inventario (vocabulario, lemas, nombres nuevos de Scheme, nombres
definidos, recuadros) y notas bibliográficas.

| Parte | Capítulo | Ejercicios | Contenido | Ubicación principal |
|---|---|---|---|---|
| I. Abstracción procedimental | 1. Computer Science and Programming | 16 | Procesos computacionales; expresiones, nombres, `lambda`, `define`, `if`; el modelo de sustitución; colchas con dos primitivas de imágenes | I 1.1, I 1.5, I 1.6, I 5.5 |
| | 2. Recursion and Induction | 23 | La cadena de papel; factorial; inducción sobre naturales y «pensar en una capa»; `cond`; recursión sobre cifras; colchas de cualquier tamaño | I 1.8, I 6.8, I 5.5 |
| | 3. Iteration and Invariants | 20 | Procesos iterativos; invariantes como comentarios y como pruebas; `define` interno, `let`, `and`, `or`; números perfectos, razón áurea, el problema de Josefo | I 3.7, I 6.8 |
| | 4. Orders of Growth and Tree Recursion | 20 | Ordenar cartas a mano; notación Θ; firmas digitales y potencia modular en cinco versiones; recursión en árbol; fractales | I 3.7, II |
| | 5. Higher-Order Procedures | 24 | Parámetros que son procedimientos; el problema de la detención; procedimientos que fabrican procedimientos; números que se verifican solos | I 5.1–I 5.8, III |
| II. Abstracción de datos | 6. Compound Data and Data Abstraction | 26 | Pares; constructores y selectores; el juego Nim y sus estrategias; representaciones intercambiables | I 4.1, I 5.3 |
| | 7. Lists | 52 | Definición y construcción de listas; recorridos básicos; iteración; recursión en árbol sobre listas; un sistema de consultas sobre películas | I 3.1–I 3.7, I 8 |
| | 8. Trees | 32 | Árboles binarios de búsqueda; su eficiencia; árboles de expresiones; una guía telefónica automática | I 4.2, I 4.3, I 4.6 |
| | 9. Generic Operations | 23 | Representaciones múltiples; etiquetas de tipo; tablas de operaciones; gráficos por computadora | I 4.1, III |
| | 10. Implementing Programming Languages | 38 | Sintaxis y BNF; análisis por patrones; un evaluador de Micro-Scheme y de Mini-Scheme | I 10, III |
| III. Abstracciones de estado | 11. Computers with Memory | 28 | La máquina SLIM y su lenguaje ensamblador; vectores; un simulador | fuera, II |
| | 12. Dynamic Programming | 34 | Recursión en árbol revisada; memoización; programación dinámica; formatear párrafos | I 3.7, I 5.9, II, III |
| | 13. Object-based Abstractions | 35 | Pilas, colas, árboles rojinegros y diccionarios con estado | III |
| | 14. Object-oriented Programming | 43 | Clases, herencia, un sistema de objetos escrito en Scheme y un juego de aventuras | III, fuera |
| | 15. Java, Applets, and Concurrency | 20 | El mismo programa en Java; interfaces gráficas por eventos; hilos y concurrencia | fuera |

**Enfoque.** El título junta dos ideas: los procesos de cómputo son abstracciones, pero se tocan. Cada
idea abstracta llega con un objeto concreto (una cadena de eslabones de papel, un mazo de cartas
numeradas, una colcha, un juego), y cada capítulo termina aplicándola a un problema reconocible. El
orden es el de las tres partes del libro: primero procedimientos y procesos (recursión, iteración,
orden de crecimiento, orden superior) con números e imágenes como únicos datos; recién después los
datos compuestos (pares en el capítulo 6, listas en el 7); y al final el estado, que llega con la
máquina y su memoria. El libro razona sobre los programas: prueba por inducción que un procedimiento
calcula lo que dice, escribe invariantes y cuenta pasos. El prefacio pide considerar los ejercicios
parte de la lectura, porque muchos introducen una idea o una forma del lenguaje que el texto
retoma. La sección 4 de este banco analiza cada rasgo, propone dónde usarlo y lo compara con *The
Little Schemer*.

### 1.1 Dialecto y portabilidad a R5RS

El libro usa R4RS con `lambda` explícito en cada `define` (`(define f (lambda …))`), definiciones
internas y racionales exactos, todo válido en R5RS. El apéndice lista lo que no es estándar, y la
columna **efectos** del inventario nombra cada caso con una palabra clave en negrita:

- **gráficos**: las primitivas de imágenes (`stack`, `quarter-turn-right`, `invert`, `overlay`,
  `line`, `filled-triangle`) no existen en R5RS ni en el entorno del curso. Las colchas pueden pasar a
  imágenes de texto (una lista de cadenas, con las dos primitivas escritas en el bloque); los fractales
  pueden devolver la lista de segmentos o de triángulos en lugar de dibujarlos. Lo que solo tiene
  sentido dibujando va a la Parte II o queda fuera.
- **`error`**: no es R5RS. En la Parte I se devuelve un símbolo o la precondición queda en el contrato.
- **`random`**: pasa a `(aleatorio semilla n)` de la biblioteca del curso, llevando la semilla.
- **E/S**: `display`, `newline`, `read`, la salida a archivos; se devuelven valores.
- **secuencia**: `begin` o varias expresiones en un cuerpo.
- **`set!`** y **mutación** (`set-car!`, `vector-set!`, `vector-fill!`): Partes II y III.
- **vectores**: leerlos está permitido en la Parte I; modificarlos, no.
- **`no-termina`**: el ítem contiene un cálculo que no termina; en Verificar se pregunta como dato.
- **redefinición**: redefinir un nombre global con `define` en la misma sesión; en el curso va en
  otro bloque.
- **no R5RS**: cualquier otra cosa que no es estándar, nombrada en la fila.
- **Java** y **ensamblador SLIM**: otros lenguajes.

### 1.2 Lo que el libro no cubre del plan

El libro no tiene `letrec`, `let` con nombre, `case`, `delay`/`force` ni flujos: los auxiliares
son definiciones internas y la única secuencia diferida es un ejercicio de paso de mensajes
(`CA-9.6`). Tampoco trae cálculo lambda (lo nombra una vez), evaluación perezosa, codificación de
datos con funciones, recursión sin nombres ni grafos (casi todas las apariciones de *graph* son
gráficos por computadora). Usa poco las cadenas y los caracteres (un recuadro del capítulo 13) y no
tiene macros. Del capítulo 1 del curso cubre 1.1, 1.5, 1.6 y 1.8 con material propio y toca 1.2–1.4
y 1.7 solo con ejemplos de los capítulos 6, 7 y 10; nada para 1.9. Del capítulo 6 del curso cubre
solo la prueba por inducción (6.8), con mucho material, y apenas roza 6.1–6.3.

## 2. Licencia

| Material | Aviso (textual) | Fuente | Consecuencia |
|---|---|---|---|
| El libro completo (texto, figuras, ejercicios, programas) | "COPYRIGHT 1999 by Brooks/Cole Publishing Company … All rights reserved. No part of this book may be reproduced, stored in a retrieval system, or transcribed, in any form or by any means … without the prior written permission of the publisher" | Página de derechos, `00-front-matter.md` | **Todos los derechos reservados.** Solo se toman ideas: ningún enunciado, ejemplo, dato ni párrafo se copia ni se traduce; los ejercicios del curso se escriben de cero, con otros datos, y se cita el origen («Basado en *Concrete Abstractions*, ejercicio 2.9», `CA-2.9`) |
| La versión gratuita en la web de los autores | Sello en las páginas del PDF: el libro está agotado y se ofrece gratis en la página de Max Hailperin, con el aviso de copyright de 1999 de los tres autores | `libros/hailperin-kaiser-knight-concrete-abstractions/README.md` | Gratis para leer no es una licencia para redistribuir: el sitio puede **enlazar** esa página como lectura recomendada, pero no reproduce nada |
| Copia local en `libros/` | — | `libros/README.md` | Copia personal de referencia, ignorada por git; nunca se publica en el sitio ni se enlaza desde él |

## 3. Inventario completo

Una fila por ítem, agrupadas por **capítulo del libro** y en el orden del texto, como en
[maclennan.md](maclennan.md) y [little-schemer.md](little-schemer.md): el orden importa porque muchos
ejercicios retoman un procedimiento de la sección o del capítulo anterior. Prefijos de `id`:

- `CA-N.M`: el ejercicio N.M del libro (numeración del libro, problemas de repaso incluidos).
- `CA-ej-<nombre>`: un ejemplo trabajado del texto (o una actividad del texto, como armar la cadena
  de papel), con un nombre en kebab-case tomado del procedimiento del libro o del tema; va antes de
  los ejercicios de su sección.

Columnas: **tipo** es ejemplo, ejercicio, demostración (probar una propiedad, por inducción o con un
invariante), pregunta (explicar, predecir, comparar, contar, sin programar) o actividad (con objetos
físicos o a mano); **dif.** de 1 a 3; **efectos** dice «puro» y, después de punto y coma, las palabras
clave de la sección 1.1 y la adaptación que pide el ítem para la Parte I; en los ítems de otras partes
nombra el efecto que necesita; **duplicado de** remite a L-99 (`L-99 Pnn`), a los ítems de los otros
bancos con sus prefijos (`ML-…` en [maclennan.md](maclennan.md), `TLS-…` en
[little-schemer.md](little-schemer.md), `TSPL-…` en [tspl4.md](tspl4.md), `TYS-…` en
[fixnum-days.md](fixnum-days.md), `HtDP2e-…`, `CS2500-…`, `CS017-…`, `COMP210-…`, `C211-…`, `C311-…` en
[htdp-indiana.md](htdp-indiana.md), `61A-…`, `CS3-…`, `PY-…` en
[berkeley-cs61a-cs3.md](berkeley-cs61a-cs3.md), `L…-ej…`, `6090-…`, `FT…`, `MITP-…` y otros en
[mit-6001.md](mit-6001.md), `UA…`, `UCO…`, `CHI-…`, `FRBA…`, `TEC-…`, `NAV-…`, `PRE-…` y otros en
[cursos-en-castellano.md](cursos-en-castellano.md), `PDR-RES-…` en
[ejercicios-resueltos.md](ejercicios-resueltos.md)) y a los ítems del curso del borrador del catálogo
del capítulo 1 ([capitulo-01.md](../catalogo-parte-1/capitulo-01.md): `1-8-05`,
`1-8-factorial`); `[?]` marca una equivalencia dudosa o parcial. Todos los ids citados se comprobaron
con grep. **ubicación** es una sección de la Parte I (`I N.M`), un proyecto (`I 7` a `I 10`), otra
parte (`II`, `III`, `IV`) o `fuera: razón`.

### Capítulo 1 — Computer Science and Programming

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-diccionario | Buscar una palabra en un diccionario de papel descrito como proceso computacional: qué importa de las pestañas del índice y qué se ignora de lo físico; lista de preguntas que se hace la disciplina sobre los procesos | procesos computacionales | ejemplo | 1 | puro | — | I 1.1 | 04, p. 3 |
| CA-ej-volumen-arca | Un `define` que nombra el valor de una cuenta (el volumen de una caja) y su uso como expresión suelta y dentro de otra | `define` de un valor | ejemplo | 1 | puro | L1-ej5 [?], 1-5-define [?] | I 1.5 | 04, p. 7 |
| CA-ej-precio-con-impuesto | La misma cuenta repetida para dos precios lleva a una `lambda` aplicada directamente, que después se nombra; el valor de una `lambda` es un procedimiento | `lambda` | ejemplo | 1 | puro | 1-5-lambda [?] | I 1.5 | 04, p. 8 |
| CA-ej-volumen-cilindro | `cuadrado` y el volumen de un cilindro que lo usa; el orden de las dos definiciones no importa; la evaluación como diagrama y como lista de pasos (el modelo de sustitución) | modelo de sustitución | ejemplo | 1 | puro | 1-5-cuadrado [?], 1-5-referencias-hacia-adelante [?], L3-ej1 [?] | I 1.5 | 04, p. 9–11 |
| CA-ej-impuesto-con-umbral | Un impuesto fijo que no se cobra por debajo de un umbral: primer predicado y primer `if`; traza por sustitución que muestra que solo se evalúa una rama | `if` | ejemplo | 1 | puro | 1-6-impuesto-por-tramos [?], 1-6-if [?] | I 1.6 | 04, p. 12–13 |
| CA-1.1 | Predecir tres expresiones aritméticas anidadas, y escribir la última en varias líneas con sangría | evaluar expresiones | pregunta | 1 | puro | 1-1-01 [?], UA-P01-E1 [?] | I 1.1 | 04, p. 7 |
| CA-1.2 | Nombrar con `define` el procedimiento del precio con impuesto y aplicarlo a dos precios | `define` | ejercicio | 1 | puro; los precios inexactos se comparan con `probar-aprox` | 1-5-define [?] | I 1.5 | 04, p. 9 |
| CA-1.3 | Dos nombres para el mismo procedimiento: si se vuelve a definir uno, ¿cambia el otro? Completar los valores de una sesión con un alias y una redefinición | nombres y valores | pregunta | 1 | puro; **redefinición**: la redefinición global con `define` va en otro bloque, como en 1-5-33 | 1-5-33 [?], Q1-2 [?] | I 1.5 | 04, p. 9–10 |
| CA-1.4 | La temperatura de un almíbar corregida por la altura (un grado menos cada tantos metros), y después redondeada con `round` | procedimientos con dos parámetros | ejercicio | 1 | puro; datos propios (el libro cita un recetario) | 1-5-02 [?] | I 1.5 | 04, p. 12 |
| CA-1.5 | Reescribir el impuesto del ejemplo para que solo grave lo que excede el umbral (tasa marginal), y ver por qué la versión original es injusta en el borde | casos con umbral | ejercicio | 1 | puro | 1-6-impuesto-por-tramos, HtDP2e-mp-4.6 [?], TSPL-2.7-ej10 [?] | I 1.6 | 04, p. 13 |
| CA-1.6 | Porciones que rinde una pieza de carne según su peso, con dos proporciones distintas por debajo y por encima de un límite | casos con umbral | ejercicio | 1 | puro; datos propios | 1-6-20 [?] | I 1.6 | 04, p. 13 |
| CA-1.7 | Describir qué calculan (no cómo) dos procedimientos cortos: uno suma el mayor de dos números a un tercero, el otro elige el operador con un `if` y da el valor absoluto | leer código | pregunta | 1 | puro | ST98-PS1-T3, 1-6-07 | I 1.6 | 04, p. 14 |
| CA-ej-colchas | Colchas armadas con bloques básicos y dos primitivas, apilar una imagen sobre otra y girarla un cuarto de vuelta a la derecha | composición de imágenes | ejemplo | 1 | puro; **gráficos** (la imagen pasa a ser una lista de cadenas, con `apilar` y `girada-derecha` dadas en el bloque) | — | I 5.5 | 04, p. 15–16 |
| CA-1.8 | Probar las dos primitivas de imágenes, solas y anidadas, y describir el efecto de cada una | composición de imágenes | pregunta | 1 | puro; **gráficos** | — | I 5.5 | 04, p. 16 |
| CA-1.9 | Media vuelta, cuarto de vuelta a la izquierda y «lado a lado», definidos solo con las dos primitivas (sugerencia: probar con cuadrados de papel) | componer | ejercicio | 1 | puro; **gráficos** | — | I 5.5 | 04, p. 16–17 |
| CA-1.10 | El «molinete»: cuatro copias de un bloque, cada una girada distinto; aplicado dos y tres veces, ¿de qué tamaño queda la colcha? | componer | ejercicio | 1 | puro; **gráficos** | — | I 5.5 | 04, p. 17 |
| CA-1.11 | Los bloques básicos a partir de triángulos rellenos y de la superposición de imágenes; inventar bloques propios | gráficos | ejercicio | 2 | **gráficos** (triángulos rellenos y superposición de mapas de bits) | — | fuera: dibujar triángulos exige una biblioteca gráfica que el curso no tiene | 04, p. 17–18 |
| CA-1.12 | Encontrar dos enteros con los que un procedimiento con `if` y `even?` dé un valor pedido | razonar hacia atrás | pregunta | 1 | puro; la respuesta se comprueba aplicando el procedimiento | 1-5-09, ST98-PS2-T2 [?], CS3-fa92-mt1-P2 [?] | I 1.5 | 04, p. 18 |
| CA-1.13 | Escribir una expresión sin números de más de una cifra cuyo valor sea un número de tres cifras dado | evaluar expresiones | ejercicio | 1 | puro; Verificar mira el código (sin literales de varias cifras) | — | I 1.1 | 04, p. 18 |
| CA-1.14 | El promedio de dos números | definir procedimientos | ejercicio | 1 | puro | L2-ej5 [?] | I 1.5 | 04, p. 19 |
| CA-1.15 | Completar la condición de un `if` para que una división nunca sea por cero; dar varias respuestas | condiciones | ejercicio | 1 | puro; completar el hueco, con varias respuestas válidas | 1-6-09 [?], 1-6-reciproco [?] | I 1.6 | 04, p. 19 |
| CA-1.16 | Diagrama de la evaluación por sustitución de la altura que alcanza una escalera apoyada en una pared (un cateto a partir de la hipotenusa) | modelo de sustitución | ejercicio | 1 | puro; la traza se entrega como lista de expresiones | 1-5-hipotenusa [?], L2-ej4 [?] | I 2.6 | 04, p. 19 |

### Capítulo 2 — Recursion and Induction

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-cadena-de-papel | Una fila de personas arma una cadena de eslabones de papel de largo n: cada una pide a la siguiente una cadena de n − 1 y agrega el suyo; la de largo 1 se arma sin pedir nada | recursión como procedimiento humano | actividad | 1 | puro | FRBA-S2/M4a [?] | I 1.8 | 05, p. 22–23 |
| CA-ej-factorial | El factorial: qué multiplicación conviene dejar para el final para que el resto sea el mismo problema; la primera versión, sin caso base, no termina; con caso base, la traza como diagrama y como lista de pasos; proceso recursivo lineal | primera recursión | ejemplo | 1 | puro | 1-8-factorial, L3-ej3, 1-8-sin-caso-base [?] | I 1.8 | 05, p. 23–27 |
| CA-2.1 | La potencia de exponente natural por multiplicaciones repetidas, sin `expt`; por qué la potencia cero vale 1 (el recuadro sobre exponentes) | recursión sobre naturales | ejercicio | 1 | puro | 1-8-09, TLS-potencia, ML-1.6, CHI-EJ-1.4..1.10 | I 1.8 | 05, p. 28 |
| CA-ej-cuadrado-por-induccion | Un cuadrado recursivo que suma 2n − 1 al cuadrado anterior, y la prueba por inducción de que es correcto, con caso base, hipótesis inductiva, paso y conclusión; la prueba depende de que `+` y `-` funcionen y exige probar que termina | inducción sobre naturales | ejemplo | 2 | puro | L3-ej8 [?], PRE-4.2 [?] | I 6.8 | 05, p. 28–31 |
| CA-ej-cuadrado-que-no-termina | Una versión del mismo cuadrado que recurre sobre n + 1 se aleja del caso base y no termina; intentar la prueba por inducción muestra dónde falla | terminación | ejemplo | 1 | puro; **`no-termina`** | 1-8-sin-caso-base [?], CS3-fa96-mt2-P7a [?] | I 1.8 | 05, p. 29–31 |
| CA-2.2 | Probar por inducción que el factorial es correcto, diciendo para qué argumentos vale | inducción sobre naturales | demostración | 2 | puro | L3-ej8, FRBA-S2/M4a [?] | I 6.8 | 05, p. 31 |
| CA-2.3 | Un cuadrado que recurre sobre n − 2: intentar probarlo por inducción, encontrar dónde se traba la prueba y cuál es el error (con los impares no llega al caso base) | inducción para depurar | demostración | 2 | puro; **`no-termina`** con argumentos impares | 1-8-15 [?] | I 6.8 | 05, p. 31 |
| CA-ej-pensar-en-una-capa | Escribir la recursión pensando una sola capa: la llamada sobre el argumento más chico se acepta como correcta (es la hipótesis inductiva) y solo se decide qué hacer con su resultado; el cuadrado se completa sobre una plantilla con huecos | diseño recursivo | ejemplo | 1 | puro | 1-8-suma-hasta, UA-T2-2.7 | I 1.8 | 05, p. 32–33 |
| CA-2.4 | Completar los huecos de un cuadrado que, si el número es par, usa el cuadrado de la mitad | diseño recursivo | ejercicio | 2 | puro; completar el hueco | — | I 1.8 | 05, p. 33 |
| CA-ej-cociente-por-restas | El cociente entero por restas sucesivas, para naturales; después extendido a negativos con `if` anidados y reescrito con `cond`; la negación con `-` de un argumento | recursión numérica, `cond` | ejemplo | 1 | puro | 1-8-28, FRBA08-G3-1.14, TLS-cociente [?] | I 1.8 | 05, p. 34–36 |
| CA-2.5 | El producto de dos enteros usando solo sumas (con negativos) | recursión numérica | ejercicio | 1 | puro | 1-8-05, TLS-producto, HtDP2e-ej-151 | I 1.8 | 05, p. 36 |
| CA-ej-suma-de-los-primeros | La suma de los primeros n enteros con caso base 1 y después 0 (la suma vacía); el producto vacío vale 1, como el factorial de 0 | caso base, neutro | ejemplo | 1 | puro | 1-8-suma-hasta, TLS-mandamiento-5 [?] | I 1.8 | 05, p. 36–37 |
| CA-2.6 | Variantes de la misma forma: describir qué calcula una función que resta los primeros n; por qué cambiar el orden del producto en el factorial no cambia el valor, si pasa lo mismo con la suma, y por qué en la resta sí cambia y qué da | razonar sobre recursiones | pregunta | 2 | puro | — | I 2.7 | 05, p. 37–38 |
| CA-ej-suma-entre | La suma de los enteros entre dos cotas, bajando la cota superior | recursión con dos parámetros | ejemplo | 1 | puro | 1-8-10 [?], TEC-EX-10 [?] | I 1.8 | 05, p. 38 |
| CA-2.7 | La misma suma entre cotas, subiendo la cota inferior | recursión con dos parámetros | ejercicio | 1 | puro | 1-8-10 [?] | I 1.8 | 05, p. 38 |
| CA-2.8 | Suma de los primeros n cuadrados, de los primeros n cubos y de las potencias p de 1 a n | sumas de series | ejercicio | 1 | puro | 1-8-10, CHI-EJ-1.4..1.10 [?], TEC-EX-10 [?] | I 1.8 | 05, p. 38 |
| CA-ej-cantidad-de-cifras | La cantidad de cifras de un natural con `quotient`, extendida a negativos con `cond`; `remainder` da la última cifra | recursión sobre cifras | ejemplo | 1 | puro | 1-8-06, UCO-P3-E1 | I 1.8 | 05, p. 38–39 |
| CA-2.9 | Cuántas veces aparece la cifra 6 en un entero, y después una cifra dada como argumento | recursión sobre cifras | ejercicio | 1 | puro | — | I 1.8 | 05, p. 39 |
| CA-2.10 | Cuántas cifras impares tiene un entero | recursión sobre cifras | ejercicio | 1 | puro | — | I 1.8 | 05, p. 39 |
| CA-2.11 | La suma de las cifras de un entero | recursión sobre cifras | ejercicio | 1 | puro | — | I 1.8 | 05, p. 39 |
| CA-2.12 | El exponente de 2 en un entero positivo (cuántas veces se puede dividir por 2) | recursión numérica | ejercicio | 1 | puro | — | I 1.8 | 05, p. 40 |
| CA-2.13 | Una columna de n copias de una imagen apiladas; el nombre del procedimiento deja huecos para los argumentos y ayuda a recordar su orden | recursión con imágenes | ejercicio | 1 | puro; **gráficos** | — | I 5.5 | 05, p. 40 |
| CA-2.14 | Una colcha de w por h copias de una imagen, a partir de la columna anterior | recursión con imágenes | ejercicio | 1 | puro; **gráficos** | — | I 5.5 | 05, p. 40 |
| CA-2.15 | Una colcha en damero que alterna una imagen y su inversa; antes de programar, fijar qué significa «alternar» (qué esquina empieza) | recursión con imágenes, especificar | ejercicio | 2 | puro; **gráficos** (invertir pasa a cambiar un carácter por otro) | — | I 5.5 | 05, p. 40–42 |
| CA-2.16 | Probar por inducción que la suma de las potencias de x de 0 a n es (xⁿ⁺¹ − 1)/(x − 1) | inducción | demostración | 2 | puro | L3-ej7 [?], ML-3.60 [?] | I 6.8 | 05, p. 43 |
| CA-2.17 | Dado cuántos regalos se reciben el día n de una canción acumulativa, la cantidad total recibida hasta el día n | recursión que usa otra | ejercicio | 1 | puro; datos propios | — | I 1.8 | 05, p. 43–44 |
| CA-2.18 | Probar por inducción que una función que suma 2 en cada paso calcula 2n | inducción | demostración | 1 | puro | — | I 6.8 | 05, p. 44 |
| CA-2.19 | Probar por inducción que una función que eleva al cuadrado en cada paso calcula 2 elevado a 2ⁿ | inducción | demostración | 2 | puro | — | I 6.8 | 05, p. 44 |
| CA-2.20 | Probar por inducción que la suma de 1/(i(i+1)) para i de 1 a n es n/(n+1) | inducción | demostración | 2 | puro | 1-8-10 [?] | I 6.8 | 05, p. 44–45 |
| CA-2.21 | La altura de una imagen apilada sobre sí misma, y probar por inducción que hacerlo n veces da una imagen 2ⁿ veces más alta | inducción con imágenes | demostración | 2 | puro; **gráficos** (con imágenes de texto, la altura es la cantidad de filas) | — | I 6.8 | 05, p. 45 |
| CA-2.22 | Calcular a mano la suma de 1/(4i² − 1) para n = 1, 2, 3 y probar por inducción que vale n/(2n+1) | inducción | demostración | 2 | puro | — | I 6.8 | 05, p. 45–46 |
| CA-2.23 | La imagen de una cifra con `cond` (diez casos) y la imagen de un número, armada cifra por cifra con `quotient`, `remainder` y «lado a lado» | recursión sobre cifras con imágenes | ejercicio | 2 | puro; **gráficos** (cifras dibujadas como cadenas) | — | I 5.5 | 05, p. 46 |

### Capítulo 3 — Iteration and Invariants

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-factorial-iterativo | Una estudiante piensa en voz alta: transforma el factorial en un problema más chico con el mismo resultado (multiplicar ahora dos números), lo generaliza a «a por el factorial de b» (la paradoja del inventor) y escribe un comentario que dice qué calcula; la traza queda en una sola columna (memoria fija); un procedimiento recursivo puede generar un proceso iterativo | proceso iterativo | ejemplo | 1 | puro | 1-8-factorial-iterativo, TSPL-3.2-ej7, PDR-RES-005, L3-ej5 [?], L4-ej4 [?], EAF-1 [?] | I 1.8 | 06, p. 48–54 |
| CA-3.1 | Rehacer el diseño del factorial iterativo multiplicando primero los dos números de la derecha | proceso iterativo | ejercicio | 2 | puro | — | I 3.7 | 06, p. 50 |
| CA-ej-cadena-iterativa | La cadena de papel armada por una sola persona: agregar k eslabones a una cadena ya empezada no obliga a esperar a nadie | proceso iterativo | actividad | 1 | puro | — | I 1.8 | 06, p. 52–54 |
| CA-3.2 | El exponente de 2 de un entero positivo (CA-2.12) con un proceso iterativo | proceso iterativo | ejercicio | 1 | puro | — | I 3.7 | 06, p. 54 |
| CA-3.3 | Las colchas de tamaño arbitrario y en damero (CA-2.13 a CA-2.15) con procesos iterativos, empezando por la columna | proceso iterativo con imágenes | ejercicio | 2 | puro; **gráficos** | — | I 5.5 | 06, p. 54 |
| CA-ej-invariante-factorial | El comentario «calcula a por el factorial de b» es un invariante: un parámetro baja hacia el caso base y el otro compensa; prueba por inducción de que el auxiliar es correcto, y el comentario del diseño como esbozo del paso inductivo | invariante, inducción | ejemplo | 2 | puro | HtDP2e-ej-499 [?], HtDP2e-ej-496 [?] | I 3.7 | 06, p. 54–55 |
| CA-ej-potencia-iterativa | La potencia iterativa con un auxiliar de tres parámetros, cuyos huecos se llenan con el invariante: el caso base sale de la prueba y el argumento que falta, de despejar una ecuación | invariante | ejemplo | 2 | puro | 61A-H3.4 [?] | I 3.7 | 06, p. 55–56 |
| CA-3.4 | Probar formalmente por inducción que el auxiliar de la potencia iterativa es correcto | inducción con invariante | demostración | 2 | puro | — | I 6.8 | 06, p. 57 |
| CA-3.5 | Escribir el invariante del procedimiento de CA-3.2 y probar por inducción que lo calcula | inducción con invariante | demostración | 2 | puro | — | I 6.8 | 06, p. 57 |
| CA-ej-numeros-de-fermat | Los números de Fermat: elevar al cuadrado n veces, diseñado pensando una capa (qué hay que elevar n − 1 veces para obtener lo pedido); el quinto ya no es primo | proceso iterativo | ejemplo | 1 | puro | — | I 3.7 | 06, p. 57–58 |
| CA-ej-numeros-perfectos | Números perfectos: la suma de divisores con un auxiliar interno que lleva una suma parcial (su invariante en un comentario), `divides?` con `remainder`, la búsqueda del siguiente perfecto, y `let` para no repetir una subexpresión; la distancia entre dos puntos con `let` | iteración, `define` interno, `let` | ejemplo | 1 | puro | 61A-H3.2, UCO13-P3-E8 [?], 1-7-definiciones-internas [?] | I 3.7 | 06, p. 58–61 |
| CA-3.6 | Una suma de divisores más rápida que se detiene en la raíz cuadrada y deduce el divisor complementario, sin contar dos veces la raíz exacta | eficiencia | ejercicio | 2 | puro | 1-8-08 [?] | I 3.7 | 06, p. 60 |
| CA-ej-razon-aurea | Mejora iterativa de una aproximación (`good-enough?` e `improve`); la razón áurea como fracción continua y sus aproximaciones racionales exactas; el error es menor que uno sobre el cuadrado del denominador; auxiliares internos y `denominator` | mejora iterativa | ejemplo | 2 | puro | 1-8-raiz-cuadrada [?], MITP-ps2cnt-L2.9 [?], 61A-H3.1b [?] | I 3.7 | 06, p. 61–64 |
| CA-3.7 | La siguiente aproximación de la razón áurea a partir de la anterior (uno más su recíproco) | mejora iterativa | ejercicio | 1 | puro | MITP-ps2cnt-L2.9 [?] | I 3.7 | 06, p. 64 |
| CA-3.8 | Una aproximación racional de la razón áurea con error menor que 10⁻⁷⁹ | racionales exactos | ejercicio | 1 | puro | — | I 3.7 | 06, p. 64 |
| CA-ej-josefo | El problema de Josefo simulado: quien está en la posición 3 sale, y los demás se renumeran para que el problema quede igual con uno menos; primero con `if` anidados, después con `or`, `and` y `not`; qué valor devuelven `and` y `or` con valores que no son booleanos | proceso iterativo, `and`/`or` | ejemplo | 2 | puro | — | I 3.7 | 06, p. 65–69 |
| CA-3.9 | A qué posición pasan, tras renumerar, quienes estaban en las posiciones 1 y 2 | renumerar | pregunta | 1 | puro | — | I 3.7 | 06, p. 67 |
| CA-3.10 | La nueva posición de alguien a partir de su posición anterior y la cantidad de personas | renumerar | ejercicio | 1 | puro | — | I 3.7 | 06, p. 68 |
| CA-3.11 | Terminar el predicado «sobrevive» y probarlo con casos chicos verificables a mano que cubran situaciones distintas | proceso iterativo, pruebas | ejercicio | 2 | puro | — | I 3.7 | 06, p. 68 |
| CA-3.12 | Buscar sistemáticamente las posiciones que sobreviven, como en la búsqueda de perfectos; cuáles son en un círculo de 40 | búsqueda | ejercicio | 2 | puro | — | I 3.7 | 06, p. 68 |
| CA-3.13 | ¿El mayor divisor impar, que divide por 2 mientras el número sea par, genera un proceso recursivo o iterativo? | clasificar procesos | pregunta | 1 | puro | — | I 3.7 | 06, p. 69 |
| CA-3.14 | La mayor potencia de una base que no supera un número: explicar por qué la versión dada genera un proceso recursivo y escribir una iterativa | clasificar procesos | ejercicio | 1 | puro | — | I 3.7 | 06, p. 70 |
| CA-3.15 | Dos funciones mutuamente recursivas que devuelven 0 o 1: evaluarlas por sustitución, predecir los valores siguientes y caracterizar qué argumentos dan cada uno; ¿proceso iterativo o recursivo? | recursión mutua | pregunta | 1 | puro | 1-8-par-impar [?], TYS-6-ej2 [?] | I 3.7 | 06, p. 70 |
| CA-3.16 | Dos funciones mutuamente recursivas que suman 1 en cada llamada: sustitución, tipo de proceso y valores predichos | recursión mutua | pregunta | 1 | puro | — | I 3.7 | 06, p. 70–71 |
| CA-3.17 | La potencia factorial descendente (k factores consecutivos desde n hacia abajo) con proceso iterativo | proceso iterativo | ejercicio | 1 | puro | — | I 3.7 | 06, p. 71 |
| CA-3.18 | La potencia de exponente entero, también negativo (dividir por la base); traza por sustitución de una potencia negativa y tipo de proceso | casos, proceso | ejercicio | 2 | puro | — | I 3.7 | 06, p. 71 |
| CA-3.19 | Probar que una función que duplica un acumulador n veces calcula 2ⁿ·a | inducción con invariante | demostración | 2 | puro | — | I 6.8 | 06, p. 72 |
| CA-3.20 | El factorial como producto de un intervalo: traza por sustitución, tipo de proceso y qué calcula exactamente el producto según sus parámetros | sustitución, proceso | pregunta | 1 | puro | — | I 3.7 | 06, p. 72 |

### Capítulo 4 — Orders of Growth and Tree Recursion

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-ordenar-cartas | Ordenar a mano mazos de 4, 8, 16 y 32 cartas numeradas por selección y por mezcla (las reglas, en recuadros), cronometrar en parejas y graficar: el método que más rápido se vuelve lento; por qué no basta con medir una vez | orden de crecimiento | actividad | 1 | puro | C211-24-Lec22 [?], UCO-P4-E13 [?] | I 3.10 | 07, p. 75–80 |
| CA-ej-theta | Contar cuántas veces se toca una carta: la selección hace Θ(n²) y la mezcla Θ(n log n); qué dice y qué no dice Θ, y por qué la base del logaritmo no importa (recuadro sobre logaritmos) | notación Θ | ejemplo | 2 | puro | L4-ej2 [?], HtDP2e-ej-486 [?] | I 3.10 | 07, p. 81–83 |
| CA-4.1 | La suma de 1 a n en forma cerrada, sumando el primero con el último, el segundo con el penúltimo, y contando los pares | suma de Gauss | pregunta | 1 | puro | ML-3.60 [?] | I 3.10 | 07, p. 81 |
| CA-ej-firma-digital | Firmas digitales con aritmética modular (recuadro): verificar una firma elevando al cubo módulo un número grande; firmar exige elevar a un exponente enorme, imposible por multiplicaciones sucesivas | aritmética modular, enteros grandes | ejemplo | 2 | puro | FT97-PS2 [?] | I 3.10 | 07, p. 83–90 |
| CA-ej-potencia-modular | La potencia modular en cinco versiones: recursión lineal (se queda sin memoria), iterativa (tarda demasiado), recursión en árbol partiendo el exponente a la mitad (no mejora: repite el mismo cálculo), con `let` para calcular la mitad una sola vez (logarítmica) y, como ejercicio, iterativa logarítmica; tabla de espacio y tiempo de cada una | recursión en árbol, orden logarítmico | ejemplo | 2 | puro | 61A-H3.1a, PY-sp22-lab10.pow, CS2500-S23-Lab10-mp2, FT98-PS9-T1 [?], 61A-F3.P3 [?] | I 3.10 | 07, p. 90–94 |
| CA-4.2 | Probar por inducción que la potencia modular en árbol hace al menos e y a lo sumo 2e − 1 multiplicaciones, y ver por qué probar la cota 2e, más débil, falla: a veces conviene probar más | inducción sobre costos | demostración | 3 | puro | — | I 6.8 | 07, p. 92 |
| CA-4.3 | Cuántas multiplicaciones hace la potencia modular logarítmica, como función del exponente | contar pasos | ejercicio | 2 | puro | — | I 3.10 | 07, p. 94 |
| CA-4.4 | Potencia modular logarítmica e iterativa, elevando la base al cuadrado y partiendo el exponente | orden logarítmico | ejercicio | 2 | puro | 61A-H3.1a, FT98-PS9-T1 [?] | I 3.10 | 07, p. 94 |
| CA-ej-curva-c | Fractales: el triángulo de Sierpinski y la curva C, cuyo nivel n se arma con dos curvas de nivel n − 1 que se unen en un punto calculado con `let`; recursión en árbol natural porque los dos subproblemas son distintos | recursión en árbol | ejemplo | 2 | puro; **gráficos** (en la Parte I la curva devuelve la lista de segmentos en vez de dibujarlos) | COMP210-S03-Ex2-3 [?], HtDP2e-mp-33.3 [?], C211-24-ps11b [?] | I 3.10 | 07, p. 95–98 |
| CA-4.5 | Una curva «D» que recorre la segunda mitad al revés: ¿qué figura da? | fractales | pregunta | 1 | **gráficos** | — | II | 07, p. 98 |
| CA-4.6 | El largo del camino que recorre una curva C, con la misma estructura que la curva | recursión en árbol | ejercicio | 2 | puro | — | I 3.10 | 07, p. 98 |
| CA-4.7 | Evaluar el largo de curvas C de niveles 0 a 4, encontrar la regla y probarla | recurrencias | demostración | 2 | puro | — | I 6.8 | 07, p. 99 |
| CA-4.8 | Diseñar un fractal propio con un desvío distinto que también una los dos extremos | fractales | ejercicio | 2 | **gráficos** | CS3-fa00-f-P6a [?] | II | 07, p. 99 |
| CA-4.9 | Un triángulo relleno dado por sus tres vértices | gráficos | ejercicio | 1 | **gráficos** | — | II | 07, p. 99 |
| CA-4.10 | El triángulo de Sierpinski de un nivel dado | fractales | ejercicio | 2 | **gráficos** (puro si devuelve la lista de triángulos) | UA-T3-4 [?], HtDP2e-mp-33.3 [?], CS3-fa02-f-P2c [?] | II | 07, p. 99 |
| CA-4.11 | Cuántas multiplicaciones hacen el factorial, una suma de factoriales que llama al factorial en cada término y otra que lleva el factorial en un acumulador | contar pasos | pregunta | 2 | puro | — | I 3.10 | 07, p. 99–100 |
| CA-4.12 | Cuántas maneras hay de escribir n como producto de dos o más factores no menores que m, con preguntas guía para los casos | recursión en árbol, contar | ejercicio | 3 | puro | CS3-fa05-mt2-P5 [?] | I 3.10 | 07, p. 100–101 |
| CA-4.13 | Orden de crecimiento (Θ) de las multiplicaciones de una recursión que baja de a dos | orden de crecimiento | pregunta | 1 | puro | 61A-MT1-1.P2 [?] | I 3.10 | 07, p. 101 |
| CA-4.14 | Orden de crecimiento de un procedimiento que suma un factorial y la potencia n-ésima de un factorial recalculado en cada paso | orden de crecimiento | pregunta | 2 | puro | 61A-MT1-3.P2 [?] | I 3.10 | 07, p. 101–102 |
| CA-4.15 | La moneda falsa entre n con una balanza: el máximo de pesadas partiendo en mitades; una estrategia mejor que parte en tercios, y su máximo de pesadas | recursión, estrategias | ejercicio | 2 | puro | — | I 3.10 | 07, p. 102–103 |
| CA-4.16 | La menor coordenada x que alcanza una curva C, con la estructura de la curva y `min` | recursión en árbol | ejercicio | 2 | puro | — | I 3.10 | 07, p. 103 |
| CA-4.17 | Combinaciones de n en k por recursión en árbol (cada objeto se elige o no) | recursión en árbol | ejercicio | 2 | puro | FRBA08-G3-1.26 [?], UA-T3-2.6 [?], 61A-N3 [?] | I 3.10 | 07, p. 103–104 |
| CA-4.18 | La suma de un intervalo partido por la mitad en cada paso, y el orden de crecimiento de sus sumas | recursión en árbol | ejercicio | 2 | puro | — | I 3.10 | 07, p. 104 |
| CA-4.19 | Mirando una imagen hecha de triángulos, decidir qué clase de proceso la generó y justificarlo por escrito | clasificar procesos | pregunta | 1 | **gráficos** | — | II | 07, p. 104–105 |
| CA-4.20 | Un procedimiento que dibuja marcas de una regla: qué proceso genera, tabla y recurrencia de la cantidad de líneas por nivel | recurrencias | pregunta | 2 | puro; **gráficos** (la recurrencia de la cantidad de líneas no depende del dibujo) | CS3-sp01-f-P3c [?] | I 3.10 | 07, p. 105–106 |

### Capítulo 5 — Higher-Order Procedures

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-juntar-copias | Tercera clase de variación, después de los valores y del tamaño del cálculo: la potencia y la columna de imágenes tienen la misma estructura y solo cambia la operación, así que se escribe un procedimiento que recibe la operación que combina n copias de algo; la potencia, la columna y la potencia modular salen de él, la última con una `lambda` sin nombre | abstracción funcional | ejemplo | 1 | puro; **gráficos** solo en la columna de imágenes | CHI-RAM-3 [?], 61A-N2 [?], UA-T2-5.4 [?] | I 5.2 | 08, p. 109–112 |
| CA-5.1 | El procedimiento que combina n copias, con proceso iterativo lineal | abstracción funcional | ejercicio | 1 | puro | — | I 5.2 | 08, p. 112 |
| CA-5.2 | El mismo procedimiento en tiempo logarítmico, suponiendo que la operación es asociativa | abstracción funcional, orden logarítmico | ejercicio | 2 | puro | — | I 5.2 | 08, p. 112 |
| CA-5.3 | ¿Qué calcula combinar con `+` a copias de b? Comparar el tiempo de las tres versiones con valores grandes | leer código, costo | pregunta | 1 | puro; contar pasos en lugar de medir tiempo | — | I 5.2 | 08, p. 112 |
| CA-ej-cifras-que-cumplen | Contar las cifras que cumplen un predicado recibido como argumento; contar los seis y las cifras impares (CA-2.9 y CA-2.10) son casos particulares | abstracción funcional | ejemplo | 1 | puro | — | I 5.2 | 08, p. 112–113 |
| CA-5.4 | La cantidad de cifras (CA-ej-cantidad-de-cifras) como caso particular del contador con predicado | abstracción funcional | ejercicio | 1 | puro | — | I 5.2 | 08, p. 113 |
| CA-5.5 | El contador de cifras con predicado, con proceso iterativo | abstracción funcional, iteración | ejercicio | 1 | puro | — | I 5.2 | 08, p. 113 |
| CA-5.6 | La suma de f(i) para i entre dos cotas, con f como argumento; sumar los cuadrados de 5 a 10 y las raíces de 10 a 100 | sumatoria | ejercicio | 1 | puro; `probar-aprox` para las raíces | TEC-EX-10, CHI-EJ-1.12, UCO13-P3-E6, UA-T2-5.4 [?], CHI-RAM-3 [?] | I 5.2 | 08, p. 113 |
| CA-ej-detencion | El problema de la detención: si existiera un predicado que decide si un procedimiento sin parámetros termina, un procedimiento que hace lo contrario de lo que él predice lleva a una contradicción (prueba por diagonalización y por reducción); recuadro biográfico sobre Turing | incomputabilidad | ejemplo | 2 | puro; el predicado no existe, así que nada se ejecuta | TLS-will-stop? | III | 08, p. 113–118 |
| CA-ej-fabrica-de-multiplicadores | Un procedimiento que devuelve procedimientos: la fábrica de multiplicadores, de la que salen el doble y el triple; qué se sustituye al aplicarla | funciones como resultado | ejemplo | 1 | puro | 1-7-sumador, PY-sp23-lab11.make-adder, PRE-3.3a, 61A-L2.1 [?] | I 5.3 | 08, p. 118–119 |
| CA-5.7 | Una fábrica de potencias: recibe el exponente y devuelve la función que eleva a él | funciones como resultado | ejercicio | 1 | puro | — | I 5.3 | 08, p. 119 |
| CA-ej-version-repetida | Una fábrica que recibe f y devuelve el procedimiento que aplica f n veces a un valor; el `define` interno da nombre al procedimiento creado para que pueda llamarse a sí mismo | funcional recursivo | ejemplo | 2 | puro | PY-sp23-lab11.repeat [?], 61A-H2.1f [?] | I 5.8 | 08, p. 119–120 |
| CA-5.8 | Una fábrica de la que salen el factorial y la suma de los primeros n | funcional recursivo | ejercicio | 2 | puro | CHI-EJ-1.11 [?] | I 5.8 | 08, p. 120 |
| CA-5.9 | Generalizar la fábrica anterior para obtener también la suma de cuadrados y la de cubos | funcional recursivo | ejercicio | 2 | puro | CHI-EJ-1.12 [?] | I 5.8 | 08, p. 120 |
| CA-ej-numeros-autoverificables | Números que se verifican solos (tarjetas, códigos de libros y de productos): la suma de f(i, dᵢ) sobre las cifras debe ser divisible por m; la suma de cifras iterativa como primer paso | funciones como resultado | ejemplo | 1 | puro | — | I 5.3 | 08, p. 120–121 |
| CA-5.10 | Un predicado: ¿la suma de las cifras es divisible por 17? | recursión sobre cifras | ejercicio | 1 | puro | — | I 5.3 | 08, p. 121 |
| CA-5.11 | Una fábrica de verificadores que recibe f y m; con ella, el verificador de códigos de libros | funciones como resultado | ejercicio | 2 | puro | — | I 5.3 | 08, p. 121–122 |
| CA-5.12 | El verificador de códigos de barras de productos (peso 1 y 3 alternados); probar si detecta cifras cambiadas o intercambiadas | funciones como resultado | ejercicio | 2 | puro; datos propios | — | I 5.3 | 08, p. 122 |
| CA-5.13 | El verificador de números de tarjeta (las cifras pares se duplican con un ajuste); decidir quién se equivocó en un diálogo dado | funciones como resultado | ejercicio | 2 | puro; datos propios | — | I 5.3 | 08, p. 122 |
| CA-5.14 | El verificador de giros postales (divisor 9, la primera cifra resta); qué número está mal escrito y qué clase de error no se detecta | funciones como resultado | ejercicio | 2 | puro; datos propios | — | I 5.3 | 08, p. 122 |
| CA-5.15 | Una fábrica que devuelve una función igual a otra salvo en un argumento, donde da un valor fijo | construcción condicional | ejercicio | 1 | puro | — | I 5.7 | 08, p. 123 |
| CA-5.16 | `componer` dos funciones de un argumento | componer | ejercicio | 1 | puro | ML-6.44, PY-sp23-lab11.composed, CS2500-F14-Ex2-4a, TSPL-2.6.2 [?] | I 5.5 | 08, p. 123 |
| CA-5.17 | Completar los huecos de un procedimiento que da el entero de un intervalo donde una función toma su menor valor | funciones como argumento | ejercicio | 1 | puro; completar el hueco | — | I 5.1 | 08, p. 123–124 |
| CA-5.18 | Predecir el valor de una función escalada y de una escalada dos veces, explicando cómo se llega | funciones como resultado | pregunta | 1 | puro | — | I 5.3 | 08, p. 124–125 |
| CA-5.19 | ¿Es creciente una función en un intervalo de enteros? | funciones como argumento | ejercicio | 1 | puro | — | I 5.1 | 08, p. 125 |
| CA-5.20 | Para seis expresiones con una fábrica de funciones lineales, decir si dan error (y por qué), un procedimiento (con cuántos argumentos) o un número (cuál) | funciones como resultado | pregunta | 1 | puro; respuestas como datos (`error`, `procedimiento`, el número) | 61A-L2.1 [?] | I 5.3 | 08, p. 125 |
| CA-5.21 | Abstraer la fábrica de multiplicadores y la de potencias en una fábrica de fábricas que recibe la operación | currificación | ejercicio | 2 | puro | — | I 5.3 | 08, p. 126 |
| CA-5.22 | Con un predicado que decide si una función de un argumento termina con un argumento dado, definir el de la detención; qué dice eso de su existencia | incomputabilidad | pregunta | 2 | puro | TLS-will-stop? [?] | III | 08, p. 126 |
| CA-5.23 | Una fábrica que devuelve la función que promedia los resultados de otras dos | construir | ejercicio | 1 | puro | — | I 5.5 | 08, p. 126–127 |
| CA-5.24 | Cuántas veces llama a f un buscador del mínimo en 1..n, su orden de crecimiento y el mínimo de llamadas posible | contar pasos | pregunta | 2 | puro | — | I 5.1 | 08, p. 127 |
### Capítulo 6 — Compound Data and Data Abstraction

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-cat-socks-model | Un pedido que necesita dos datos (largo y si es de lujo) en un solo número de modelo: un aparato constructor y dos selectores esconden la codificación; motiva la abstracción de datos sin una línea de código | abstracción de datos | ejemplo | 1 | puro | — | I 4.1 | 10, p. 133 |
| CA-ej-nim-guardian | Nim de dos pilas (y su equivalente de la barra de chocolate envenenada): jugar en parejas y luego con un tercero que lleva el estado, para descubrir qué preguntas y órdenes definen el tipo «estado del juego» | operaciones de un TAD | actividad | 1 | puro | CS017-F07-Lab09 [?] | I 4.1 | 10, p. 135 |
| CA-ej-nim-estado | Especificación del TAD estado de Nim: constructor `make-game-state`, selector `size-of-pile` y `remove-coins-from-pile`, que devuelve un estado nuevo con menos monedas (sugerido: `estado-sin-monedas`) | constructor y selectores | ejemplo | 1 | puro | — | I 4.1 | 10, p. 137 |
| CA-ej-simbolos-equal | Diálogo con símbolos citados y nombres que valen símbolos (`'x` frente a `x`); `equal?` para comparar símbolos, porque `=` es solo numérico | símbolos y quote | ejemplo | 1 | puro | 1-2-simbolos [?], 1-4-quote [?] | I 1.2 | 10, p. 138 |
| CA-ej-nim-partida | El programa de Nim escrito solo con el TAD: turnos alternados, jugada fija de la computadora, lectura de la jugada humana, fin y anuncio del ganador; un jugador mal escrito se señala con `error` | programa sobre un TAD | ejemplo | 2 | puro; **E/S**, **secuencia**, **`error`**: la partida devuelve la lista de estados y el ganador; las jugadas humanas llegan como lista; un jugador desconocido da un símbolo | — | I 5.1 | 10, p. 139 |
| CA-6.1 | Para una variante con tope de tres monedas por jugada, comparar dos interfaces: la operación general de quitar con un parámetro restringido, o tres operaciones de quitar una, dos o tres | diseño de interfaces | pregunta | 1 | puro | — | I 2.8 | 10, p. 137 |
| CA-6.2 | Validar la jugada humana (pila y cantidad posibles) y volver a pedirla si no vale; decidir si el control va en la lectura o en la jugada, y usar un predicado como parámetro | validación de datos | ejercicio | 2 | puro; **E/S**: los intentos llegan como lista y se devuelve el primero válido según un predicado `jugada-valida?` | — | I 5.1 | 10, p. 142 |
| CA-6.3 | Qué cambiar en el programa para que pierda quien toma la última moneda (variante misère) | reglas del juego | pregunta | 1 | puro; **E/S**: el ganador se devuelve como símbolo | — | I 5.1 | 10, p. 143 |
| CA-ej-nim-digitos | Primera representación: el estado como número de dos cifras (decenas y unidades), con dos versiones de quitar monedas, una que aprovecha la representación y otra que solo usa constructor y selectores | representación numérica | ejemplo | 1 | puro | — | I 4.1 | 10, p. 145 |
| CA-ej-nim-potencias | Segunda representación: el estado como 2^n·3^m, sin tope de tamaño; selector lineal en el tamaño de la pila y números que crecen rápido; un mismo entero significa cosas distintas según la representación | representación numérica | ejemplo | 2 | puro | — | I 4.1 | 10, p. 147 |
| CA-ej-nim-procedimental | Tercera representación: el estado es un procedimiento de un argumento que devuelve una pila u otra según la paridad; ecuaciones que unen constructor y selector; preguntas sobre aplicar operaciones a lo que no es un estado | representación procedimental | ejemplo | 2 | puro | ML-8-ej8 [?] | I 5.7 | 10, p. 148 |
| CA-ej-data-abstraction-principle | El principio de abstracción de datos («si se comporta como X, es X») y su versión fuerte («y no esperar de un X más que conductas de X»), con cuatro expresiones que lo violan y cuyo valor depende de la representación | principio de abstracción | ejemplo | 1 | puro | TLS-mandamiento-8 [?] | I 2.8 | 10, p. 149 |
| CA-ej-nim-pares | Cuarta representación con pares: `cons`, `car` y `cdr`, sus dos ecuaciones, el origen de los nombres en el IBM 704 y `(define make-game-state cons)`; recuadro con el TAD completo | pares | ejemplo | 1 | puro; **E/S**: `display-game-state` devuelve una lista que describe el estado | 1-3-pares [?], L5-ej5 [?] | I 1.3 | 10, p. 150 |
| CA-6.4 | Cambiar la representación de dos cifras para admitir pilas de hasta 99 monedas sin tocar el resto del programa | cambio de representación | ejercicio | 1 | puro | 61A-MT1-1.P7c [?] | I 4.1 | 10, p. 146 |
| CA-6.5 | Predecir qué da quitar más monedas de las que hay en la representación de dos cifras, y corregir la operación para que vacíe la pila | precondición de operaciones | ejercicio | 1 | puro | — | I 4.1 | 10, p. 146 |
| CA-6.6 | Proponer otras maneras de tratar los errores (devolver un valor especial, ajustar el dato, exigirlo en el contrato) | manejo de errores | pregunta | 1 | puro | — | I 2.8 | 10, p. 146 |
| CA-6.7 | Generalizar el exponente de 2 de los capítulos 2 y 3: `exponent-of-in`, el mayor exponente k tal que n^k divide a m (sugerido: `multiplicidad`) | recursión numérica | ejercicio | 1 | puro | — | I 1.8 | 10, p. 147 |
| CA-6.8 | Verificar por sustitución que el constructor y el selector procedimentales cumplen las dos ecuaciones del par | ecuaciones del TAD | demostración | 1 | puro | ML-8.14 [?] | I 2.7 | 10, p. 149 |
| CA-ej-nim-tres-pilas | Nim de tres pilas con pares anidados: el tercer valor en el `car` y los otros dos en un par del `cdr`; selector por casos con `car`, `cadr` y `cddr` | pares anidados | ejemplo | 1 | puro | 1-3-pares-anidados [?] | I 4.1 | 10, p. 153 |
| CA-ej-cajas-punteros-pares | Diagramas de pares: primero con el contenido dentro de la caja, después con flechas hacia afuera, que muestran que dos definiciones comparten un par y que cada `cons` crea exactamente uno | cajas y punteros | ejemplo | 1 | puro | TSPL-2.2.5 [?], TSPL-2.2.6 [?] | I 1.3 | 10, p. 154 |
| CA-6.9 | Escribir las ecuaciones entre constructor y selector para el estado de tres pilas | ecuaciones del TAD | pregunta | 1 | puro | — | I 2.8 | 10, p. 153 |
| CA-6.10 | Comprobar que el constructor y el selector de tres pilas coinciden en la representación | ecuaciones del TAD | demostración | 1 | puro | — | I 2.8 | 10, p. 154 |
| CA-6.11 | Adaptar a tres pilas la operación de quitar monedas, el total y la presentación del estado | extender un TAD | ejercicio | 1 | puro; **E/S**: la presentación devuelve una lista en lugar de imprimir | — | I 4.1 | 10, p. 155 |
| CA-6.12 | Explicar por qué falla la jugada fija de la computadora con tres pilas y corregirla | extender un TAD | ejercicio | 1 | puro; **E/S**: sin el aviso impreso de la jugada | — | I 4.1 | 10, p. 156 |
| CA-ej-type-checking-sidebar | Recuadro: estado e instrucción de jugada se representan igual, así que pasar los argumentos en orden inverso no da error y produce una pila negativa; tipos de argumentos y resultado como chequeo, y sus límites (rangos) | chequeo de tipos | ejemplo | 1 | puro; **E/S**: el ejemplo muestra el estado devuelto, no impreso | — | I 2.8 | 10, p. 157 |
| CA-ej-nim-estrategia-simple | Una estrategia es una función del estado a una instrucción de jugada; la jugada fija reescrita como `simple-strategy`, que se pasa a la partida como argumento | estrategias como valores | ejemplo | 1 | puro | 61A-P1.2 [?] | I 5.1 | 10, p. 158 |
| CA-6.13 | TAD instrucción de jugada (monedas y pila): especificación y ecuaciones, una representación, y `next-game-state` (sugerido: `estado-siguiente`) que reemplaza a quitar monedas en las jugadas | TAD nuevo | ejercicio | 2 | puro; **E/S**: las jugadas no imprimen ni leen | — | I 4.1 | 10, p. 156 |
| CA-6.14 | Agregar la estrategia de la computadora como parámetro de su jugada y de la partida, que la pasa de turno en turno | parámetro procedimiento | ejercicio | 2 | puro; **E/S**, **secuencia**, **`error`**: la partida devuelve sus estados | 61A-P1.3 [?] | I 5.1 | 10, p. 159 |
| CA-6.15 | Estrategia que toma todas las monedas de la primera pila no vacía | estrategias como valores | ejercicio | 1 | puro | — | I 5.1 | 10, p. 159 |
| CA-6.16 | Estrategia que elige al azar una pila no vacía y quita una moneda | azar | ejercicio | 2 | puro; **`random`**: la estrategia recibe y devuelve la semilla | — | I 5.1 | 10, p. 159 |
| CA-6.17 | Estrategia con pila y cantidad al azar, siempre válida (nunca de una pila vacía) | azar | ejercicio | 2 | puro; **`random`** | L-99 P23 [?] | I 5.1 | 10, p. 160 |
| CA-6.18 | Estrategia ganadora de la barra de chocolate: dejar siempre las dos pilas iguales; decidir qué hacer si ya lo están | estrategia ganadora | ejercicio | 2 | puro | CS3-fa02-f-P6 [?] | I 5.1 | 10, p. 160 |
| CA-6.19 | `random-mix-of` (sugerido: `mezcla-al-azar`): de dos estrategias, la estrategia que en cada turno elige una de ellas al azar | estrategias de orden superior | ejercicio | 2 | puro; **`random`**: la semilla viaja con el estado de la partida | 61A-P1.7 [?], 61A-P1.8 [?], UA06-C5-E2/E6 [?] | I 5.1 | 10, p. 160 |
| CA-6.20 | Partida de la computadora contra sí misma con cualquier par de estrategias | partida automática | ejercicio | 2 | puro; **E/S**: devuelve la lista de estados y el ganador | 61A-LIB-rps [?] | I 5.1 | 10, p. 161 |
| CA-6.21 | Una estrategia «preguntarle al humano» convierte la partida automática en juego contra una persona o entre dos personas | estrategia humana | ejercicio | 3 | puro; **E/S**: la «estrategia humana» lee de una lista de jugadas dada, que la partida pasa de turno en turno | — | I 5.1 | 10, p. 161 |
| CA-6.22 | TAD intervalo (constructor y extremos): punto medio y mitad derecha usando solo la interfaz | TAD intervalo | ejercicio | 1 | puro | 61A-H4.1 [?], L10-ej8 [?] | I 4.1 | 10, p. 161 |
| CA-6.23 | Vectores 3D por su interfaz: suma, producto escalar y escalado; después elegir una representación e implementarla | TAD vector | ejercicio | 1 | puro | L8-ej7 [?], CS2500-S23-Lab3-5 [?], TEC-EX-23 [?] | I 4.1 | 10, p. 162 |
| CA-6.24 | Ítem de horario (aula, materia, hora) con representación procedimental: constructor y tres selectores | representación procedimental | ejercicio | 2 | puro | — | I 5.7 | 10, p. 162 |
| CA-6.25 | `make-game-state-comparator` (sugerido: `comparador-de-estados`): de una comparación numérica, el predicado que compara dos estados por su total de monedas | orden superior | ejercicio | 1 | puro | — | I 5.1 | 10, p. 163 |
| CA-6.26 | TAD punto sobre pares y `distancia` entre dos puntos usando solo los selectores | TAD punto | ejercicio | 1 | puro | 1-5-03, UA-P01-E6a, PRE-5.1, L5-ej6 [?] | I 1.5 | 10, p. 163 |

### Capítulo 7 — Lists

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-two-part-list-viewpoint | La lista de compras que se tacha de a un ítem lleva a la definición recursiva: una lista es vacía o tiene cabeza y cola (otra lista); implementada con `cons`, `car`, `cdr` y `null?`, y con `head`/`tail` como alternativa más abstracta | definición de lista | ejemplo | 1 | puro | 1-3-listas [?], L5-ej9 [?] | I 3.1 | 11, p. 168 |
| CA-ej-list-quote | `list` arma una lista con sus argumentos; lo que se imprime no es una expresión que la reconstruya; la cita sirve para escribir listas y `'()` | construir listas | ejemplo | 1 | puro | 1-3-listas [?], 1-4-quote [?] | I 1.4 | 11, p. 169 |
| CA-ej-integers-from-to | De `(cons 1 (cons 2 (cons 3 '())))` a `integers-from-to` (sugerido: `enteros-entre`): la lista de enteros de un intervalo, «consando» hacia arriba | generar listas | ejemplo | 1 | puro | L-99 P22, ML-3-ej5, L5-ej12 | I 3.6 | 11, p. 171 |
| CA-7.1 | Explicar el valor de `(list + 2 3)` (el procedimiento, no el símbolo) y escribir una expresión que dé la lista que empieza con el símbolo `+` | cita y evaluación | pregunta | 1 | puro | 1-4-quote [?], 1-4-08 [?] | I 1.4 | 11, p. 170 |
| CA-7.2 | Predecir `(integers-from-to 7 1)`, caracterizar qué enteros entran según los extremos, y discutir si basta el nombre como especificación o conviene cambiar la conducta | especificación | pregunta | 1 | puro | ML-3.62 [?], L-99 P22 [?] | I 2.8 | 11, p. 171 |
| CA-7.3 | La lista de los pares entre a y b | generar listas | ejercicio | 1 | puro | HtDP2e-ej-270 [?] | I 3.6 | 11, p. 172 |
| CA-7.4 | Una versión iterativa con acumulador de `integers-from-to` devuelve la lista al revés: explicar por qué y corregirla | acumuladores | ejercicio | 2 | puro | 61A-H4.4 [?], FT98-Q1-2 [?] | I 3.7 | 11, p. 172 |
| CA-ej-length-sum-listas | `length` (largo) y `sum` (suma) recorriendo con `cdr`: paralelo con el factorial, caso base en la lista vacía | recorrer listas | ejemplo | 1 | puro | 1-8-02, 1-8-suma-de-una-lista, L-99 P04, TLS-length | I 1.8 | 11, p. 172 |
| CA-ej-filter-listas | `filter` (filtrar): recorrer una lista mientras se construye otra con los elementos que cumplen el predicado | filtrar | ejemplo | 1 | puro | ML-6-ej5, PY-sp23-hw09.my-filter | I 5.4 | 11, p. 175 |
| CA-ej-perfect-shuffle | Barajado perfecto de 52 cartas: `first-elements-of` (sugerido: `primeros`), `list-tail`, `interleave` (sugerido: `intercalada`, explicada con cartas rojas y negras) y `shuffle` repetido; ocho barajados vuelven al orden | caso de estudio | ejemplo | 2 | puro | PY-sp23-hw09.interleave [?], HtDP2e-ej-395 [?] | I 3.3 | 11, p. 175 |
| CA-ej-map-builtin | `map` aplica un procedimiento a cada elemento: los números de barajado de 1 a 100 y los cuadrados de una lista | map | ejemplo | 1 | puro | 1-8-map, TYS-6.4-ej1 | I 1.8 | 11, p. 178 |
| CA-7.5 | Generalizar la suma a un acumulador con operación como parámetro: (a) solo para listas no vacías, con el elemento como caso base; (b) con el valor para la vacía como argumento (`plegar`) | reducir | ejercicio | 2 | puro | ML-6-ej9, ML-6.82, 61A-H2.1b [?] | I 5.6 | 11, p. 173 |
| CA-7.6 | (a) Cuántas veces aparece un elemento en una lista; (b) cuántos elementos cumplen un predicado | contar | ejercicio | 1 | puro | TLS-occur, C311-F15-a1-4 [?], UA06-C2-E4, ML-6.42 [?] | I 3.4 | 11, p. 173 |
| CA-7.7 | Probar `list-ref` y escribirlo (el elemento de una posición, contando desde 0) | seleccionar | ejercicio | 1 | puro | TSPL-2.8.4, 1-8-k-esimo [?], L-99 P03 [?], C311-a2-1, ML-3-ej1 [?] | I 1.8 | 11, p. 174 |
| CA-7.8 | Siete recorridos: (a) `pertenece?`; (b) ¿alguno cumple?; (c) el primero que cumple; (d) ¿todos cumplen?; (e) posición desde 0, decidiendo ausencia y repetidos; (f) máximo de una lista no vacía; (g) posición del máximo con criterio de empate | recorrer listas | ejercicio | 2 | puro | ML-3.17, TLS-member?, PDR-RES-003, 1-8-posicion, PDR-RES-006, CHI-EJ-3.4 [?] | I 3.2 | 11, p. 174 |
| CA-7.9 | (a) `list-<`: ¿cada elemento es menor que el correspondiente de otra lista del mismo largo? y qué hacer si los largos difieren; (b) `lists-compare?` con el predicado como parámetro | dos listas a la vez | ejercicio | 1 | puro | HtDP2e-ej-404, CS3-fa91-f-P3a [?] | I 3.6 | 11, p. 174 |
| CA-7.10 | Escribir `list-tail`: la lista sin sus primeros n elementos | seleccionar | ejercicio | 1 | puro | TSPL-2.8.4, TYS-2.2.3-ej13, HtDP2e-ej-395 [?] | I 1.8 | 11, p. 176 |
| CA-7.11 | (a) `in-order?` (sugerido: `ordenada?`) para enteros crecientes; (b) `shuffle-number` (sugerido: `barajados-hasta-volver`): cuántos barajados perfectos devuelven al orden un mazo de n cartas | comparar y repetir | ejercicio | 2 | puro | EF-ordenada [?], FRBA08-G3-1.22 [?], 1-8-39 [?] | I 3.6 | 11, p. 178 |
| CA-7.12 | Tipo compuesto mazo (lista de cartas y su largo) para no pasar el tamaño aparte ni recalcularlo; diseñarlo, implementarlo y usarlo en el barajado | TAD sobre listas | ejercicio | 2 | puro | — | I 4.1 | 11, p. 178 |
| CA-7.13 | Con `map`: (a) los primeros n cuadrados; (b) los primeros n pares; (c) `sevens` (sugerido: `sietes`), n sietes; (d) para cada número de una lista, la lista de 1 a ese número | map | ejercicio | 1 | puro | 1-8-12 [?], ML-3.48 [?], TSPL-2.8.3 [?], ML-6.101 [?] | I 1.8 | 11, p. 179 |
| CA-7.14 | Escribir `map` de un procedimiento y una lista | map | ejercicio | 1 | puro | ML-6-ej1, TSPL-2.8-ej8 [?] | I 5.1 | 11, p. 179 |
| CA-ej-reverse-add-to-end | `add-to-end` (sugerido: `con-ultimo`) y `reverse` (`reversa`) ingenua que la usa; recurrencia del número de `cons`, que suma 1 + 2 + … + n y da costo cuadrático | costo de reversa | ejemplo | 2 | puro | ML-3-ej7, L-99 P05, 1-8-11 [?] | I 3.10 | 11, p. 180 |
| CA-ej-reverse-onto | Reversa iterativa con `reverse-onto` (pasar cartas de un mazo a otro): un `cons` por elemento, costo lineal; el error de 7.4 convertido en técnica | acumuladores | ejemplo | 1 | puro | ML-3-ej8, L-99 P05 | I 3.7 | 11, p. 181 |
| CA-ej-palindrome-listas | `palindrome?` (sugerido: `capicua?`) para listas de símbolos: igual a su reversa | palíndromos | ejemplo | 1 | puro | L-99 P06, 6090-HW5-1 [?] | I 3.3 | 11, p. 182 |
| CA-ej-merge-sort-odd-even | Ordenamiento por mezcla: `merge` (sugerido: `mezcla`) de dos listas ordenadas que descarta repetidos, y partición en `odd-part`/`even-part` por recursión mutua, como repartir cartas a dos personas | recursión en árbol | ejemplo | 2 | puro | ML-3.64, ML-3.65, UCO-P4-E11, UCO-P4-E13, PY-mb-proj.sort-lists | I 3.8 | 11, p. 182 |
| CA-ej-count-combos | Contar combinaciones de premios por un monto (lista de precios): se toma el primero o no se toma, dos llamadas; se identifican las tres condiciones de corte | recursión en árbol | ejemplo | 2 | puro | 61A-L3.3 [?] | I 3.10 | 11, p. 184 |
| CA-7.15 | Decidir el valor de cada caso base (monto cero, negativo, lista vacía) y completar `count-combos` (sugerido: `combinaciones`) | recursión en árbol | ejercicio | 2 | puro | 61A-L3.3, PY-sp18-proj04.list-change [?] | I 3.10 | 11, p. 186 |
| CA-7.16 | Comparar dos formatos de los datos de la tabla de premios (pares valor–cantidad, o valor máximo y lista de cantidades) y proponer uno mejor, pensando en el código que los usa | representación de datos | pregunta | 2 | puro | — | I 4.1 | 11, p. 186 |
| CA-7.17 | Generar desde la tabla la lista de precios que necesita `count-combos` y comprobar el total de combinaciones de 10 boletos | generar listas | ejercicio | 2 | puro | — | I 3.10 | 11, p. 186 |
| CA-7.18 | Contar las combinaciones de premios que no superan un monto máximo | recursión en árbol | ejercicio | 2 | puro | — | I 3.10 | 11, p. 186 |
| CA-7.19 | Contar las combinaciones de monto exacto con a lo sumo un premio de cada clase | recursión en árbol | ejercicio | 2 | puro | CS017-F17-HW7-3 [?] | I 3.10 | 11, p. 187 |
| CA-7.20 | Contar las combinaciones que no superan un monto con a lo sumo uno de cada clase | recursión en árbol | ejercicio | 2 | puro | — | I 3.10 | 11, p. 187 |
| CA-7.21 | Contar las maneras de dar un monto con monedas de 25, 10, 5 y 1 | recursión en árbol | ejercicio | 1 | puro | 61A-L3.3, 61A-L3.1 [?], 61A-H3.X2 [?] | I 3.10 | 11, p. 187 |
| CA-ej-movie-database | Registro película (título, director, año, actores) como lista con `make-movie` y selectores `car`, `cadr`, `caddr`, `cadddr`; nombres como listas de símbolos; la base es una lista de registros | registros como listas | ejemplo | 1 | puro | afín a HtDP2e-ej-403 (registros como listas frente a tablas con esquema) | I 8 | 11, p. 188 |
| CA-ej-movie-query-loop | Bucle de consultas en lenguaje natural: lee una pregunta, la compara con una lista de pares patrón–acción, aplica la acción con `apply` y responde «no sé» o «no entiendo»; `exit?` con `member` | sistema de consultas | ejemplo | 2 | puro; **E/S**, **secuencia**: una función de la pregunta a la respuesta, y la sesión como lista de preguntas a lista de respuestas | — | I 8 | 11, p. 191 |
| CA-ej-apply-builtin | `apply` de un procedimiento a una lista de argumentos: suma, producto, una `lambda` y una consulta a la base | apply | ejemplo | 1 | puro | 1-5-apply, TYS-3.2-ej1 | I 1.5 | 11, p. 194 |
| CA-ej-pattern-action | TAD par patrón–acción; el patrón `(who is the director of ...)` con comodín final y su acción, una `lambda` que consulta la base; la lista de pares que crece en la sección | patrones como datos | ejemplo | 2 | puro | — | I 8 | 11, p. 195 |
| CA-ej-matches-wildcards | `matches?` (sugerido: `coincide?`): recorrer patrón y pregunta a la vez, con el comodín `...` al final; después, comodines de lista como `(movie movies)` con `list?` y `member` | coincidencia de patrones | ejemplo | 2 | puro | 61A-L13.3a [?], CS3-fa91-f-P8b [?] | I 8 | 11, p. 196 |
| CA-7.22 | Búsquedas con `filter`: (a) películas de un año; (b) las de un director dado; (c) `movies-directed-by`; (d) `movies-with-actor`, con `member` | seleccionar registros | ejercicio | 1 | puro | afín a HtDP2e-ej-408; HtDP2e-ej-276 [?] | I 8 | 11, p. 189 |
| CA-7.23 | `titles-of-movies-satisfying` (sugerido: `titulos-que-cumplen`): los títulos de las películas que cumplen un predicado, con `filter` y `map` | seleccionar y proyectar | ejercicio | 1 | puro | afín a HtDP2e-ej-408 | I 8 | 11, p. 190 |
| CA-7.24 | Generalizar con un selector como parámetro: `movies-satisfying` devuelve ese atributo de las películas que cumplen el predicado | seleccionar y proyectar | ejercicio | 1 | puro | afín a HtDP2e-ej-408 | I 8 | 11, p. 190 |
| CA-7.25 | Agregar el par patrón–acción para preguntar quién actuó en una película, y proponer otros | patrones como datos | ejercicio | 1 | puro | — | I 8 | 11, p. 196 |
| CA-7.26 | `substitutions-in-to-match` (sugerido: `sustituciones`): la lista de lo que cubre el comodín final, probada sin el bucle | coincidencia de patrones | ejercicio | 2 | puro | 61A-L13.3a [?] | I 8 | 11, p. 197 |
| CA-7.27 | Probar el sistema completo de consultas | sistema de consultas | ejercicio | 1 | puro; **E/S**: la sesión es una lista de preguntas y se compara la lista de respuestas | — | I 8 | 11, p. 197 |
| CA-7.28 | `the-only-element-in` (sugerido: `unico-elemento`): decidir qué devolver si la lista no tiene exactamente un elemento, escribirla y usarla en la acción de los actores | casos borde | ejercicio | 1 | puro | — | I 8 | 11, p. 197 |
| CA-7.29 | Extender `matches?` con el comodín `_` de una palabra, que puede repetirse y aparecer en cualquier lugar | coincidencia de patrones | ejercicio | 2 | puro | — | I 8 | 11, p. 199 |
| CA-7.30 | Extender las sustituciones a los comodines `_` y de lista: una sustitución por comodín | coincidencia de patrones | ejercicio | 2 | puro | — | I 8 | 11, p. 199 |
| CA-7.31 | Acción para un patrón con comodín `(in before after since)`: con el símbolo recibido se elige la comparación del año | despacho por símbolo | ejercicio | 2 | puro | TLS-atom-to-function [?] | I 8 | 11, p. 200 |
| CA-7.32 | Agregar el patrón de películas hechas entre dos años | patrones como datos | ejercicio | 1 | puro | — | I 8 | 11, p. 200 |
| CA-7.33 | Predicado que compara dos títulos ignorando los artículos `the`, `a` y `an`; dónde usarlo en la interfaz | comparar listas | ejercicio | 2 | puro | — | I 8 | 11, p. 200 |
| CA-7.34 | Permitir un único `...` en cualquier posición del patrón (cuántas palabras debe cubrir) y agregar el patrón de «cuándo se hizo» | coincidencia de patrones | ejercicio | 3 | puro | — | I 8 | 11, p. 200 |
| CA-7.35 | Con varios `...` hay varias coincidencias: devolver todos los juegos de sustituciones y prescindir de `matches?` | búsqueda exhaustiva | ejercicio | 3 | puro | — | I 8 | 11, p. 201 |
| CA-7.36 | Agregar patrones propios, generales en número, tiempo verbal y forma de preguntar | patrones como datos | ejercicio | 2 | puro | — | I 8 | 11, p. 201 |
| CA-7.37 | Comodines que son predicados (como `number?`) para que un año que no es número no llegue a `=` | patrones con predicados | ejercicio | 2 | puro | — | I 8 | 11, p. 201 |
| CA-7.38 | Comodines que eligen entre listas de palabras, como `((movie was) (movies were))`, para exigir concordancia | coincidencia de patrones | ejercicio | 3 | puro | — | I 8 | 11, p. 202 |
| CA-7.39 | Probar por inducción en n que `sevens` devuelve una lista de largo n | inducción | demostración | 1 | puro | ML-2.26 [?] | I 6.8 | 11, p. 204 |
| CA-7.40 | `function-sum` (sugerido: `suma-de-funciones`): de una lista de funciones, la función que suma sus valores en x | funciones como valores | ejercicio | 1 | puro | ML-6.81 [?] | I 5.5 | 11, p. 204 |
| CA-7.41 | Versión iterativa de la suma de los cuadrados de una lista | acumuladores | ejercicio | 1 | puro | PY-fa22-disc12.tail-helpers [?] | I 3.7 | 11, p. 205 |
| CA-7.42 | `apply-all` (sugerido: `valores-de`): los valores de una lista de funciones aplicadas a un mismo número | construcción | ejercicio | 1 | puro | ML-6-ej7, ML-6.59 | I 5.5 | 11, p. 205 |
| CA-7.43 | Probar por inducción que `seventeens` devuelve 2n diecisietes | inducción | demostración | 1 | puro | — | I 6.8 | 11, p. 205 |
| CA-7.44 | Contar los `cdr` de `length` y de un `last` que pregunta el largo en cada paso: cantidad de llamadas, orden Θ y fórmula exacta | costo de procesos | pregunta | 2 | puro | ML-3.32 [?] | I 3.10 | 11, p. 205 |
| CA-7.45 | `make-couple` con selectores `smaller` y `larger` (menor y mayor de dos números), en dos versiones: ordenar al construir o al seleccionar | invariantes de un TAD | ejercicio | 1 | puro | L5-ej23 [?] | I 4.1 | 11, p. 206 |
| CA-7.46 | `make-list-scaler` (sugerido: `escalador`): de un factor, la función que multiplica cada elemento de una lista | currificación | ejercicio | 1 | puro | L5-ej15 [?] | I 5.3 | 11, p. 207 |
| CA-7.47 | `map-2`: aplicar un procedimiento binario a los elementos correspondientes de dos listas del mismo largo | map de dos listas | ejercicio | 1 | puro | TYS-6.4-ej3 [?], TLS-tup+ [?] | I 5.1 | 11, p. 207 |
| CA-7.48 | Evaluar por sustitución `sub1-each` (restar uno a cada elemento con acumulador y reversa final) y clasificar el proceso | modelo de sustitución | pregunta | 1 | puro | — | I 3.7 | 11, p. 207 |
| CA-7.49 | `all-are` (sugerido: `todos-cumplen`): de un predicado, el predicado «todos los elementos lo cumplen» | currificación | ejercicio | 1 | puro | CHI-EJ-3.4 [?], CS3-fa00-f-P5a [?] | I 5.3 | 11, p. 208 |
| CA-7.50 | Explicar por qué `repeat` (sugerido: `repetido`) genera un proceso recursivo y escribir una versión iterativa | procesos iterativos | ejercicio | 1 | puro | TSPL-2.8.3 [?], 1-8-24 [?] | I 3.7 | 11, p. 208 |
| CA-7.51 | Decodificar por longitud de corrida (un número repite la palabra siguiente): pasos clave por sustitución y si el proceso es iterativo o recursivo | codificación por corridas | pregunta | 2 | puro | UA-P04-E4c, L-99 P12 [?] | I 3.5 | 11, p. 208 |
| CA-7.52 | `make-list-combiner` (sugerido: `combinador-de-listas`): de una operación binaria, la función que la aplica elemento a elemento a dos listas | orden superior | ejercicio | 1 | puro | TLS-tup+ [?], TYS-6.4-ej3 [?] | I 5.3 | 11, p. 209 |

### Capítulo 8 — Trees

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-bst-in | Árbol binario de búsqueda como lista de tres (raíz, izquierdo, derecho) detrás de dos constructores y cuatro selectores; `in?` (`pertenece?`) baja por un solo subárbol según la comparación con la raíz; el principio de pensar la estructura «de a una capa» | ABB, pertenencia | ejemplo | 1 | puro | HtDP2e-ej-325, PY-sp15-hw7.bst-sets, UCO-T6-ABB, L13-ej8, USM-T4-3 [?] | I 4.3 | 12, p. 216 |
| CA-8.1 | El menor elemento de un ABB de números no vacío (`minimo`), bajando siempre por la izquierda | ABB, mínimo | ejercicio | 1 | puro | — | I 4.3 | 12, p. 217 |
| CA-8.2 | Cantidad de elementos de un árbol binario (`cantidad-de-nodos`) | árboles binarios, contar | ejercicio | 1 | puro | HtDP2e-ej-310 [?], UNAM-P3-E5 [?] | I 4.2 | 12, p. 217 |
| CA-ej-bst-list-by-key | Todos los registros de un ABB con una clave dada (`list-by-key`), con un comparador pasado como argumento que devuelve uno de los símbolos `<`, `=` o `>`; al coincidir se siguen ambos subárboles; recorrido en preorden con `cons` y `append` | ABB, comparador, recorrido | ejemplo | 2 | puro | — | I 4.3 | 12, p. 218 |
| CA-ej-bst-preorder | Recorrido en preorden con `append`, y su versión con un parámetro «sobre» (`preorder-onto`) que antepone los nodos a una lista dada y evita las concatenaciones, como `reversa` con acumulador | recorridos, acumulador | ejemplo | 2 | puro | UNAM-P3-E5, UCO-T6-ABB, L-99 P68 [?] | I 4.2 | 12, p. 219 |
| CA-8.3 | Reescribir la búsqueda por clave con un parámetro «sobre» para eliminar el `append` | ABB, acumulador | ejercicio | 2 | puro | — | I 4.3 | 12, p. 219 |
| CA-ej-bst-inorder | Recorrido en inorden: la raíz va entre los dos subárboles y, en un ABB, la lista sale ordenada | recorridos, ABB | ejemplo | 1 | puro | HtDP2e-ej-324, UCO-T6-ABB, UNAM-P3-E5 | I 4.3 | 12, p. 219 |
| CA-8.4 | Inorden sin `append`, con un parámetro «sobre» | recorridos, acumulador | ejercicio | 2 | puro | — | I 4.2 | 12, p. 220 |
| CA-8.5 | Recorrido en posorden (izquierdo, derecho, raíz) de un árbol binario | recorridos | ejercicio | 1 | puro | UNAM-P3-E5, UCO-T6-ABB | I 4.2 | 12, p. 220 |
| CA-8.6 | Dónde conviene agregar un elemento a un ABB, y `insertado`: el árbol nuevo con un número más (se supone que no estaba) | ABB, inserción persistente | ejercicio | 2 | puro | HtDP2e-ej-326, UCO-T6-ABB, UA-P08-E7, COMP210-S03-Ex2-1 | I 4.3 | 12, p. 220 |
| CA-8.7 | `lista->abb` por inserciones sucesivas; dibujar los árboles de varias listas y decir qué listas dan árboles bajos y frondosos y cuáles altos y flacos | ABB, construcción | ejercicio | 2 | puro | L-99 P57, HtDP2e-ej-327, HtDP1e-ext-8 | I 4.3 | 12, p. 220 |
| CA-8.8 | ¿La raíz de un árbol es una hoja?, es decir, ¿tiene un único nodo? (`hoja?`) | árboles binarios, hojas | ejercicio | 1 | puro | — | I 4.2 | 12, p. 222 |
| CA-8.9 | Altura de un árbol no vacío (un solo nodo tiene altura 0) | árboles binarios, altura | ejercicio | 1 | puro | UNAM-P3-E5, HtDP2e-ej-498 [?], ML-5.37 [?] | I 4.2 | 12, p. 222 |
| CA-ej-nodos-por-altura | Máximo de hojas (2^h) y de nodos de un árbol de altura h: la recurrencia nodos(h) = hojas(h) + nodos(h−1), resuelta por sustitución repetida y por el truco de duplicar y restar (2^(h+1) − 1); altura mínima ⌊log₂ n⌋ y máxima n − 1; costo O(h) de buscar | recurrencias, costo de ABB | ejemplo | 2 | puro | — | I 6.8 | 12, p. 222 |
| CA-8.10 | Probar por inducción, desde la recurrencia, que un árbol de altura h tiene a lo sumo 2^(h+1) − 1 nodos | inducción, árboles | demostración | 2 | puro | — | I 6.8 | 12, p. 223 |
| CA-8.11 | Generalizar a árboles m-arios las cotas de hojas y de nodos según la altura | inducción, árboles m-arios | demostración | 2 | puro | — | I 6.8 | 12, p. 223 |
| CA-8.12 | ABB de altura mínima a partir de una lista ordenada (`lista-ordenada->abb-minimo`): el elemento del medio es la raíz y las dos mitades, los subárboles | ABB equilibrado | ejercicio | 2 | puro | C211-24-lab12a | I 4.3 | 12, p. 224 |
| CA-8.13 | `abb-optimizado`: el mismo conjunto de nodos en un ABB de altura mínima, componiendo el inorden con la construcción del ejercicio anterior | ABB, composición | ejercicio | 1 | puro | — | I 4.3 | 12, p. 224 |
| CA-8.14 | Ordenar una lista insertándola en un ABB y leyéndola en inorden (ordenamiento por árbol) | ordenamiento, ABB | ejercicio | 1 | puro | — | I 4.3 | 12, p. 225 |
| CA-ej-arbol-expresion | Árbol de expresión aritmética binaria en notación infija como lista de tres, con constructores y selectores; `evaluate` traduce el símbolo del operador con una tabla (`look-up-value`) y aplica el procedimiento a los valores de los operandos | árboles de expresión, evaluar | ejemplo | 1 | puro; **`error`** (operador desconocido: devolver un símbolo) | ML-5-ej8, HtDP2e-ej-347, TLS-value-infijo, 61A-LIB-calc, UA06-C6-E5, PRE-5.4 | I 4.6 | 12, p. 227 |
| CA-8.15 | Escribir la expresión de ejemplo con los constructores en vez de una lista citada | abstracción, árboles de expresión | ejercicio | 1 | puro | TLS-value-selectores [?] | I 4.6 | 12, p. 228 |
| CA-ej-posorden-expresion | Posorden de un árbol de expresión con parámetro «sobre»: el caso base es la constante; da la notación posfija de las calculadoras de pila | posfija | ejemplo | 1 | puro | ML-5-ej7, ML-5.34 | I 4.6 | 12, p. 228 |
| CA-8.16 | Lista de los operadores que aparecen en una expresión | árboles de expresión | ejercicio | 1 | puro | ML-5.54 [?] | I 4.6 | 12, p. 229 |
| CA-8.17 | Cantidad de operaciones que contiene una expresión | árboles de expresión, contar | ejercicio | 1 | puro | ML-5.36 [?] | I 4.6 | 12, p. 229 |
| CA-ej-trie-telefonico | Guía telefónica por teclado: un *trie* de ocho subárboles (dígitos 2 a 9), cada nodo con la lista de personas cuyo nombre se teclea con ese camino; selector del subárbol de un dígito con `list-ref`; registro persona (nombre, teléfono) | tries, árboles n-arios | ejemplo | 2 | puro | C211-24-ps10 [?] | I 4.4 | 12, p. 231 |
| CA-ej-trie-consulta-con-menu | Consulta interactiva: lee dígitos uno por uno, baja por el trie y muestra los teléfonos al recibir 0 | tries, consulta | ejemplo | 1 | puro; **E/S** (los dígitos llegan como lista y se devuelve la lista de personas); **secuencia** | — | I 4.4 | 12, p. 233 |
| CA-8.18 | Cantidad de valores guardados en un trie (`cantidad-en-trie`), con `map` sobre los subárboles y una suma | árboles n-arios, `map` | ejercicio | 2 | puro | — | I 4.4 | 12, p. 235 |
| CA-8.19 | Lista de todos los valores de un trie, con la misma forma que el anterior pero concatenando | árboles n-arios, aplanar | ejercicio | 2 | puro | — | I 4.4 | 12, p. 235 |
| CA-8.20 | Mejorar la consulta: a) responder en cuanto queden menos de dos valores; b) con el dígito 1, listar a todos los del subárbol actual y seguir leyendo | consulta interactiva | ejercicio | 2 | **E/S** (`read`, `display`), **secuencia** | — | II | 12, p. 235 |
| CA-8.21 | Dígito del teclado telefónico que corresponde a una letra (q en 7, z en 9), con `cond` y pertenencia a listas de letras (o con `case`) | condicionales, `case` | ejercicio | 1 | puro | — | I 1.6 | 12, p. 236 |
| CA-8.22 | Lista de dígitos de un nombre (`nombre->digitos`), partiendo el símbolo en letras con `symbol->string`, `string->list` y `map` | `map`, símbolos y cadenas | ejercicio | 1 | puro | — | I 3.5 | 12, p. 236 |
| CA-8.23 | ¿Un valor etiquetado tiene vacía su lista de etiquetas? | registros, selectores | ejercicio | 1 | puro | — | I 4.4 | 12, p. 237 |
| CA-8.24 | Primera etiqueta de un valor etiquetado | registros, selectores | ejercicio | 1 | puro | — | I 4.4 | 12, p. 237 |
| CA-8.25 | El valor etiquetado con una etiqueta menos (un registro nuevo, sin modificar el anterior) | registros, actualización funcional | ejercicio | 1 | puro | — | I 4.4 | 12, p. 237 |
| CA-8.26 | El valor etiquetado de una persona, con las etiquetas que da su nombre | registros, composición | ejercicio | 1 | puro | — | I 4.4 | 12, p. 237 |
| CA-8.27 | Los valores etiquetados cuya primera etiqueta es un dígito dado, sin esa etiqueta | filtrar y transformar | ejercicio | 2 | puro | — | I 5.4 | 12, p. 238 |
| CA-8.28 | Clasificar valores etiquetados por primera etiqueta: siempre ocho listas, una por dígito de 2 a 9 | agrupar, `map` | ejercicio | 2 | puro | — | I 4.4 | 12, p. 238 |
| CA-8.29 | Construir el trie a partir de los valores etiquetados: los de etiquetas vacías van a la raíz y el resto se reparte recursivamente en los ocho subárboles | tries, construcción | ejercicio | 3 | puro | C211-24-ps10 [?] | I 4.4 | 12, p. 239 |
| CA-8.30 | Completar el sucesor en un ABB: el menor elemento mayor que un valor, o un valor por defecto si no hay | ABB, sucesor | ejercicio | 2 | puro | — | I 4.3 | 12, p. 239 |
| CA-8.31 | Cuántos elementos de un ABB con repetidos están entre dos cotas, sin recorrer ramas innecesarias | ABB, rango | ejercicio | 2 | puro | — | I 4.3 | 12, p. 240 |
| CA-8.32 | Lista ordenada de los elementos de un ABB entre dos cotas, con parámetro «sobre» y podando ramas | ABB, rango, acumulador | ejercicio | 3 | puro | — | I 4.3 | 12, p. 240 |

### Capítulo 9 — Generic Operations

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-secuencia-por-mensajes | Una secuencia de enteros consecutivos guardada solo por sus extremos, representada como un procedimiento que responde a símbolos (`head`, `tail`, `empty-sequence?`, `sequence-length`); las operaciones de la interfaz se escriben encima, así el usuario no ve los mensajes | paso de mensajes, procedimientos como datos | ejemplo | 2 | puro; **`error`** (mensaje desconocido: devolver un símbolo) | 61A-F3.P8 [?], 61A-H6.2 [?] | I 5.7 | 13, p. 246 |
| CA-9.1 | Pasar una secuencia a lista usando solo la interfaz (primero, resto, ¿vacía?) | interfaz, recursión | ejercicio | 1 | puro | — | I 5.7 | 13, p. 248 |
| CA-9.2 | Secuencias aritméticas por mensajes: a) dados largo, inicio e incremento; b) de un entero a otro, creciente o decreciente, como caso particular; c) dados inicio, fin y largo | paso de mensajes, sucesiones aritméticas | ejercicio | 2 | puro | ML-3-ej5 [?], ML-3.62 [?] | I 5.7 | 13, p. 248 |
| CA-ej-lista-a-secuencia | Una segunda representación: la secuencia que envuelve una lista de Scheme y delega cada mensaje en la primitiva correspondiente; las dos representaciones conviven detrás de la misma interfaz | representaciones múltiples | ejemplo | 1 | puro; **`error`** | PY-sp22-hw07.kwlist [?] | I 5.7 | 13, p. 249 |
| CA-9.3 | La secuencia vacía, construida a partir de la lista vacía | representaciones múltiples | ejercicio | 1 | puro | — | I 5.7 | 13, p. 249 |
| CA-9.4 | Largo en tiempo constante: a) calcularlo una vez con `let` al construir; b) evitar el costo cuadrático al recorrer pasando el largo a un constructor auxiliar | eficiencia, `let` | ejercicio | 2 | puro | — | I 5.7 | 13, p. 249 |
| CA-ej-secuencia-ref-cons-append | El mensaje de acceso por índice devuelve un procedimiento del índice; `sequence-cons` y `sequence-append` son constructores nuevos que solo usan la interfaz de sus partes, de cualquier representación, y guardan los largos | constructores genéricos | ejemplo | 2 | puro; **`error`** (índice fuera de rango) | — | I 5.7 | 13, p. 250 |
| CA-9.5 | Agregar el acceso por índice a la secuencia hecha desde una lista | paso de mensajes | ejercicio | 1 | puro; **`error`** | — | I 5.7 | 13, p. 251 |
| CA-9.6 | `sequence-map` que no aplica la función al construir, sino recién cuando se pide un elemento | aplicación diferida | ejercicio | 2 | puro | — | I 6.2 | 13, p. 252 |
| CA-ej-catalogo-etiquetado | Un catálogo que mezcla películas, libros y discos: cada dato se etiqueta con un símbolo de tipo (`tagged-datum`, `type`, `contents`), hay un predicado por tipo y cada operación genérica despacha por la etiqueta; la tabla de operaciones por tipo, llenada fila por fila | variantes etiquetadas, despacho | ejemplo | 2 | puro; **`error`** (tipo sin esa operación: devolver un símbolo) | 61A-LIB-resist [?], L10-ej6 [?], TSPL-12.1.4 [?], COMP210-S03-HW2-3 [?] | I 4.1 | 13, p. 255 |
| CA-9.7 | Etiquetar con un mismo tipo cada elemento de una lista (`lista-etiquetada`) | variantes etiquetadas, `map` | ejercicio | 1 | puro | — | I 4.1 | 13, p. 255 |
| CA-9.8 | a) Pasar un nombre (lista de símbolos) de apellido primero a apellido al final; b) el creador genérico que siempre da el apellido al final | listas, despacho | ejercicio | 1 | puro; **`error`** | L-99 P19 [?] | I 4.1 | 13, p. 256 |
| CA-9.9 | Discutir devolver la lista vacía en vez de señalar un error cuando una operación no se aplica a un tipo, y su efecto en las consultas | errores como valores | pregunta | 1 | puro | — | I 4.1 | 13, p. 257 |
| CA-9.10 | Con etiquetas simbólicas, qué cuesta agregar un tipo nuevo, una operación nueva o una sola entrada de la tabla | extensibilidad | pregunta | 2 | puro | 61A-H6.2 [?] | III | 13, p. 257 |
| CA-ej-tipos-con-tabla | La etiqueta deja de ser un símbolo y pasa a ser un tipo con nombre y su columna de la tabla de operaciones; `operate` busca la operación en el tipo del dato y la aplica al contenido | dirigido por datos | ejemplo | 2 | puro; **`error`** | 61A-N6 [?], 61A-H6.1 [?] | III | 13, p. 258 |
| CA-ej-table-find | Tabla inmutable como par de listas (claves y valores); la búsqueda recibe qué hacer si encuentra (un procedimiento del valor) y si no (un procedimiento sin argumentos) | tablas, continuaciones de éxito y fracaso | ejemplo | 2 | puro | CHI-CDP [?], TSPL-3.4-ej3 [?] | I 5.2 | 13, p. 259 |
| CA-9.11 | Escribir los predicados de tipo cuando la etiqueta es el tipo con su tabla | dirigido por datos | ejercicio | 1 | puro | — | III | 13, p. 261 |
| CA-9.12 | Las preguntas de extensibilidad de 9.10, ahora con la tabla dentro del tipo | extensibilidad | pregunta | 2 | puro | 61A-H6.2 [?] | III | 13, p. 261 |
| CA-9.13 | Libros con varios autores: a) una operación genérica que siempre devuelva la lista de creadores, también para películas; b) ventajas y desventajas de cambiar la base de películas | integración de tipos | ejercicio | 2 | puro | — | III | 13, p. 261 |
| CA-ej-imagenes-y-medios | Gráficos por paso de mensajes: punto como par; imagen (ancho, alto, dibujarse) y medio de dibujo (línea, triángulo lleno); línea, superposición, curva C y giro de un cuarto, que dibuja sobre un medio transformado que mueve los puntos | genéricos, composición | ejemplo | 3 | puro; **gráficos** (la imagen devuelve la lista de segmentos y triángulos transformados); **secuencia** | — | I 5.5 | 13, p. 262 |
| CA-9.14 | Constructor de la imagen de un triángulo lleno, con puntos de −1 a 1 llevados al tamaño básico | genéricos, imágenes | ejercicio | 1 | puro; **gráficos**; **`error`** | — | I 5.5 | 13, p. 266 |
| CA-9.15 | Imagen reflejada en espejo respecto del eje vertical, con un medio transformado | transformaciones | ejercicio | 2 | puro; **gráficos** | — | I 5.5 | 13, p. 270 |
| CA-9.16 | Imagen escalada por un factor real: cambian el ancho, el alto y el dibujo | transformaciones | ejercicio | 2 | puro; **gráficos** | — | I 5.5 | 13, p. 270 |
| CA-9.17 | Apilar una imagen sobre otra desplazando hacia arriba el medio de la de encima; con el giro, rearmar el molinete de las colchas | transformaciones, composición | ejercicio | 2 | puro; **gráficos**; **`error`** (anchos distintos) | — | I 5.5 | 13, p. 271 |
| CA-ej-medio-eps | Un medio que «dibuja» escribiendo órdenes de PostScript encapsulado en un archivo, con `with-output-to-file` | salida a archivo | ejemplo | 2 | **E/S** (`display`, archivos; no R5RS: `with-output-to-file` es opcional) | — | II | 13, p. 272 |
| CA-9.18 | Resumir una imagen: una `l` por segmento y una `t` por triángulo, con un medio que escribe letras | medios de dibujo | ejercicio | 2 | puro; **gráficos**; **E/S** (devolver la lista de símbolos en vez de mostrarla) | — | I 5.5 | 13, p. 274 |
| CA-9.19 | Figuras geométricas (cuadrado y círculo) con selectores genéricos de centro y área: elegir una estrategia, justificarla y escribir los constructores y selectores | variantes, despacho | ejercicio | 2 | puro | COMP210-S03-HW2-3, UA06-C8-E1/E6 [?], 61A-N6 [?], L10-ej6 [?] | I 4.1 | 13, p. 274 |
| CA-9.20 | Hacer convivir datos etiquetados con tabla y objetos por paso de mensajes, distinguiéndolos con `pair?` y `procedure?` | integración de estilos | ejercicio | 3 | puro | — | III | 13, p. 275 |
| CA-9.21 | Conjuntos como predicados: a) pertenencia; b) agregar un elemento; c) unión; d) explicar por qué el ejercicio está en este capítulo | funciones características | ejercicio | 2 | puro | ML-7-ej1, ML-7.2 | I 5.7 | 13, p. 275 |
| CA-9.22 | Un constructor de alguna secuencia infinita interesante, con un largo infinito | secuencias infinitas | ejercicio | 2 | puro; **no R5RS** (el infinito de punto flotante `(/ 1.0 0.0)`) | — | I 6.3 | 13, p. 276 |
| CA-9.23 | Integrar las bases de películas, libros y discos con paso de mensajes en vez de etiquetas | paso de mensajes | ejercicio | 2 | puro | 61A-H6.1 [?] | III | 13, p. 276 |

### Capítulo 10 — Implementing Programming Languages

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-ebnf-micro-scheme | La notación EBNF (producciones, no terminales y terminales, alternativas con barra, repetición con `*` y `+`) y la gramática completa de Micro-Scheme: nombre, constante (literal o cita), condicional, abstracción y aplicación | gramáticas, sintaxis | ejemplo | 2 | puro | ML-8-ej2 [?], ML-5-ej5 [?] | I 10 | 14, p. 280 |
| CA-10.1 | a) `palabra-clave?` para `lambda`, `quote` e `if`; b) `nombre?`: un símbolo que no es palabra clave | formas como datos, predicados | ejercicio | 1 | puro | 1-4-formas-especiales [?] | I 1.4 | 14, p. 283 |
| CA-10.2 | Producciones EBNF para enteros sin signo, enteros con signo y reales con punto decimal opcional (al menos un dígito a un lado del punto) | gramáticas | pregunta | 2 | puro | ML-7.19 [?] | I 4.6 | 14, p. 283 |
| CA-10.3 | Producciones EBNF para expresiones aritméticas binarias en prefija, infija y posfija; d) posfija sin paréntesis en las subexpresiones, como la da el posorden | gramáticas, notaciones | pregunta | 2 | puro | ML-5-ej5, ML-5.29 | I 4.6 | 14, p. 284 |
| CA-10.4 | Producciones EBNF para `let` (con una categoría para las ligaduras) y para `cond` (con `else` opcional al final) | gramáticas, formas especiales | pregunta | 2 | puro; en la Parte I cada cuerpo y cada cláusula llevan una sola expresión | — | I 4.6 | 14, p. 284 |
| CA-10.5 | Conjeturar por qué algunos autores escriben la aplicación como una expresión seguida de cero o más, en vez de una o más | gramáticas | pregunta | 1 | puro | — | I 4.6 | 14, p. 284 |
| CA-10.6 | Decidir cuáles de diez expresiones potenciales son sintácticamente válidas en Micro-Scheme y por qué (un `if` de más ramas, `lambda` sin lista de parámetros, palabras clave como nombres, aplicaciones sin sentido) | sintaxis frente a semántica | pregunta | 1 | puro | 1-4-04 [?], HtDP2e-ej-116 [?], HtDP2e-ej-117 [?] | I 1.4 | 14, p. 286 |
| CA-ej-micro-scheme-syntax-ok | Verificador de sintaxis guiado por la gramática: literales y nombres directamente; las formas compuestas con una lista de pares patrón/acción (de la búsqueda de películas del capítulo 7) cuyas acciones verifican las partes; recursión mutua que copia la forma de la expresión | análisis sintáctico, recursión mutua | ejemplo | 3 | puro | C311-a2-5 [?]; afín a HtDP2e-ej-351 | I 10 | 14, p. 287 |
| CA-10.7 | Por qué termina la recursión mutua del verificador en `(if 3 1 5)` y en cualquier expresión que sea una lista | terminación, recursión estructural | pregunta | 2 | puro | — | I 10 | 14, p. 289 |
| CA-10.8 | Qué pasa al verificar la lista vacía | casos borde | pregunta | 1 | puro | — | I 10 | 14, p. 289 |
| CA-ej-micro-scheme-parse | El analizador: misma lista de patrones que el verificador, pero cada acción arma un árbol de sintaxis abstracta (nombre, constante, condicional, abstracción, aplicación); separar sintaxis superficial de evaluación | árbol de sintaxis abstracta | ejemplo | 2 | puro; **`error`** (expresión inválida: devolver un símbolo) | TLS-expression-to-action [?], L19-ej1 [?] | I 10 | 14, p. 293 |
| CA-10.9 | Por qué la acción de `lambda` analiza el cuerpo pero no los parámetros | análisis sintáctico | pregunta | 1 | puro | — | I 10 | 14, p. 295 |
| CA-ej-micro-scheme-ast | Los árboles como objetos que responden a dos mensajes, evaluar y sustituir un valor por un nombre: el nombre se busca en una tabla de primitivas, la constante se devuelve, el condicional evalúa la prueba y una rama, la aplicación evalúa todo y aplica con `apply` | evaluador por sustitución | ejemplo | 3 | puro; **`error`**; versión de la Parte I: árboles como listas etiquetadas con despacho por `case` | 61A-L6.1a [?], TLS-value-meaning [?], L19-ej2 [?] | I 10 | 14, p. 295 |
| CA-10.10 | Dibujar el árbol de una aplicación de una `lambda` con un `if` en el cuerpo y seguir paso a paso su evaluación | trazas de evaluación | actividad | 2 | puro | — | I 10 | 14, p. 297 |
| CA-10.11 | Extender la tabla de nombres predefinidos con las primitivas preferidas de Scheme | tabla de operadores | ejercicio | 1 | puro | — | I 10 | 14, p. 299 |
| CA-10.12 | Predefinir en Micro-Scheme nombres útiles que Scheme no trae | tabla de operadores | ejercicio | 1 | puro | — | I 10 | 14, p. 299 |
| CA-ej-sustitucion-de-libres | La abstracción sustituye solo las apariciones libres: si el nombre es un parámetro, el árbol queda igual; con una `lambda` interna que repite el parámetro, el resultado es 28 y no 12 (como se sustituyen valores, no hay captura) | variables libres y ligadas, sustitución | ejemplo | 2 | puro | ML-8-ej3 [?], ML-10.17 [?], 61A-L6.1a [?] | I 6.5 | 14, p. 301 |
| CA-10.13 | Dibujar el árbol del ejemplo que da 28 y seguir su evaluación, numerando los 19 árboles que aparecen (en pareja) | trazas, sustitución | actividad | 3 | puro | — | I 6.5 | 14, p. 301 |
| CA-ej-make-procedure | El procedimiento que crea una abstracción: recibe sus argumentos como lista (`(lambda args …)`), sustituye uno por uno en el cuerpo y avisa si sobran o faltan | aridad variable, aplicación | ejemplo | 2 | puro; **`error`** (aridad) | 1-5-aridad-variable [?] | I 10 | 14, p. 302 |
| CA-10.14 | Qué primitiva se comporta igual que `(lambda x x)` | aridad variable | pregunta | 1 | puro | 1-5-aridad-variable [?], 1-5-04 [?], TSPL-2.5.2 [?] | I 1.5 | 14, p. 302 |
| CA-10.15 | Agregar `let` a Micro-Scheme | extender el lenguaje | ejercicio | 2 | puro | afín a 61A-H6.6 (el `let` de `scheme-1`, en el 9); PY-sp23-proj04.opt [?] | I 10 | 14, p. 303 |
| CA-10.16 | Agregar una forma `with x = E compute C` (un solo nombre y un solo cuerpo) | extender el lenguaje | ejercicio | 2 | puro | — | I 10 | 14, p. 303 |
| CA-10.17 | Agregar a Micro-Scheme otra forma de Scheme, a elección | extender el lenguaje | ejercicio | 2 | puro | 61A-L6.1d [?] | I 10 | 14, p. 303 |
| CA-10.18 | Agregar una forma que no exista en Scheme, a elección | extender el lenguaje | ejercicio | 2 | puro | — | I 10 | 14, p. 303 |
| CA-ej-mini-scheme-entorno | Mini-Scheme: definiciones globales para poder escribir recursión; el ciclo lector pasa el entorno global como argumento y lo extiende con cada `define`, sin mutación; el entorno es un procedimiento del nombre al valor; cada procedimiento recibe el entorno como primer argumento y las primitivas se adaptan para ignorarlo | entornos, definiciones globales | ejemplo | 3 | puro; **E/S** (el ciclo lector recibe la lista de entradas y devuelve la de respuestas); **`error`** | TLS-lookup-in-table [?], HtDP2e-ej-355 [?] | I 10 | 14, p. 304 |
| CA-10.19 | Reescribir el procedimiento creado con una lista de parámetros con punto (entorno, luego el resto) | aridad variable, parámetro resto | ejercicio | 1 | puro | 1-5-aridad-variable, TSPL-2.5-ej5 | I 1.5 | 14, p. 309 |
| CA-10.20 | Completar el entorno global inicial con todas las primitivas | entornos | ejercicio | 1 | puro; **`error`** | — | I 10 | 14, p. 311 |
| CA-10.21 | Aplicar la lista de parámetros con punto también al adaptador de primitivas | aridad variable | ejercicio | 1 | puro | — | I 10 | 14, p. 311 |
| CA-ej-mini-scheme-traza | Salida explicativa: una operación nueva reconstruye la expresión desde el árbol (`unparse`); la evaluación lleva el nivel de subproblema, sangra cada paso y, al final, dibuja con caracteres flechas de ida y vuelta y líneas que unen problemas equivalentes | trazas, modelo de sustitución | ejemplo | 3 | puro; **E/S** (devolver la traza como lista de líneas); **secuencia** | — | III (con SICP 4.1 y 5.4) | 14, p. 311 |
| CA-10.22 | Agregar la reconstrucción de la expresión a los demás árboles; una constante que no es número, cadena ni booleano vuelve como cita | árboles de sintaxis, `quote` | ejercicio | 2 | puro | — | I 10 | 14, p. 312 |
| CA-10.23 | Proponer cómo volver a concentrar en un solo lugar el conocimiento de la forma de las expresiones, hoy repartido entre el analizador y la reconstrucción | diseño, separación de intereses | pregunta | 3 | puro | — | III (SICP 4.1.7) | 14, p. 313 |
| CA-10.24 | Evaluación con nivel en los demás árboles: la prueba de un condicional es un subproblema, la rama elegida sigue en el mismo nivel | niveles de subproblema | ejercicio | 2 | puro; **E/S** (traza como lista de líneas) | — | III (con SICP 4.1 y 5.4) | 14, p. 314 |
| CA-10.25 | Hacer que el ciclo lector evalúe en el nivel 1 | ciclo lector | ejercicio | 1 | **E/S** (`read`, `write`), **secuencia** | — | II | 14, p. 315 |
| CA-10.26 | Que los procedimientos reciban el nivel después del entorno y evalúen el cuerpo en él; adaptar la aplicación y las primitivas | niveles de subproblema | ejercicio | 2 | puro; **E/S** (traza como lista de líneas) | — | III (con SICP 4.1 y 5.4) | 14, p. 315 |
| CA-10.27 | Cambiar tres evaluaciones por la variante que continúa el mismo problema (cuerpo tras sustituir y rama de un condicional) | trazas, problemas equivalentes | ejercicio | 2 | puro; **E/S**; **secuencia** | — | III (con SICP 4.1 y 5.4) | 14, p. 322 |
| CA-10.28 | Poner la línea en blanco antes del valor de una primitiva | trazas | ejercicio | 1 | puro; **E/S** | — | III (con SICP 4.1 y 5.4) | 14, p. 322 |
| CA-10.29 | Mostrar en la traza qué procedimiento se aplica y a qué argumentos, una vez evaluados | trazas | ejercicio | 2 | puro; **E/S** | — | III (con SICP 4.1 y 5.4) | 14, p. 322 |
| CA-10.30 | Otras mejoras de la salida explicativa, a elección | trazas | ejercicio | 2 | puro; **E/S** | — | III (con SICP 4.1 y 5.4) | 14, p. 323 |
| CA-10.31 | Gramática EBNF de las cadenas de dígitos que alternan par e impar y además son capicúas | gramáticas | pregunta | 3 | puro | — | I 4.6 | 14, p. 323 |
| CA-10.32 | Dibujar el árbol de `((lambda (x) x) (if (+ 2 3) + 3))` y marcar los dos subárboles que no se evalúan, con la razón | árboles de sintaxis, `if` | pregunta | 2 | puro | — | I 10 | 14, p. 324 |
| CA-10.33 | Que una «aplicación» cuyo operador no es un procedimiento dé la lista de los valores; argumentar a favor y en contra | diseño de lenguajes | ejercicio | 2 | puro | — | I 10 | 14, p. 324 |
| CA-10.34 | Un condicional que evalúa las tres partes antes de elegir: un ejemplo donde da lo mismo, uno donde cambia el resultado y si conviene | `if` como forma especial, orden de evaluación | pregunta | 2 | puro | 61A-H1.1, CS017-F18-HW2-6, L2-ej6, TSPL-2.7-ej2 [?] | I 6.1 | 14, p. 324 |
| CA-10.35 | Buscar el valor de un nombre en una tabla de nombres y valores en vez de un `cond` largo | tablas, funciones finitas | ejercicio | 1 | puro | TLS-lookup-in-table [?] | I 10 | 14, p. 325 |
| CA-10.36 | Representar el entorno global como lista de pares nombre–valor | entornos, listas de asociación | ejercicio | 2 | puro | TLS-lookup-in-table, HtDP2e-ej-355 | I 10 | 14, p. 325 |
| CA-10.37 | Agregar un «if aritmético» con ramas para negativo, cero y positivo: evaluar, sustituir y su patrón en el analizador | extender el lenguaje, condicionales | ejercicio | 2 | puro | 1-6-03 [?] | I 10 | 14, p. 325 |
| CA-10.38 | Agregar `(uncons E into a and d in C)`, que liga el `car` y el `cdr` de un par en el cuerpo: escribir su evaluación y su sustitución | extender el lenguaje, pares | ejercicio | 2 | puro; **`error`** (el valor no es un par) | — | I 10 | 14, p. 326 |
| CA-ej-factorial-autoaplicado | En las notas: el factorial sin definiciones, pasándose a sí mismo un procedimiento fábrica dentro de un `let` | autoaplicación | ejemplo | 2 | puro | TSPL-3.2-ej1, 61A-H2.X, L26-ej7, TLS-9.125-9.144, 61A-L6.1b [?] | I 6.7 | 14, p. 329 |

### Capítulo 11 — Computers with Memory

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-slim-arquitectura | La máquina inventada SLIM vista por capas: memoria de datos direccionada desde 0, procesador con registros, ALU y unidad de control, contador de programa y saltos; el recuadro sobre qué cabe en una posición (bits, tamaño de palabra, enteros con signo, punto flotante) | arquitectura de computadoras | ejemplo | 2 | **ensamblador SLIM** | — | fuera: arquitectura de máquina | 16, p. 333 |
| CA-ej-slim-primeros-programas | Primeros programas en ensamblador: escribir una constante, leer dos números y mostrar su producto, el mayor de dos con un salto condicional; nombres de registros y etiquetas que el ensamblador traduce a números | lenguaje ensamblador | ejemplo | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 343 |
| CA-11.1 | Sobre el diagrama completo de la máquina, marcar el camino que recorren una constante y una dirección hasta la memoria, y escribir las instrucciones que guardan la constante en esa dirección | arquitectura, camino de datos | actividad | 1 | **ensamblador SLIM** | — | fuera: arquitectura de máquina | 16, p. 344 |
| CA-11.2 | Programa en ensamblador que lee dos números y muestra la suma de sus cuadrados | lenguaje ensamblador | ejercicio | 1 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 345 |
| CA-11.3 | Programa en ensamblador que lee los coeficientes de una cuadrática e informa cuántas raíces reales tiene, según el signo del discriminante | lenguaje ensamblador, condicionales | ejercicio | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 347 |
| CA-ej-slim-iteracion | Un ciclo con salto hacia atrás (contar de 1 a 10, con su diagrama de flujo) y la traducción del factorial con acumulador a ensamblador; el comentario de la etiqueta hace de contrato del «procedimiento» | iteración en ensamblador | ejemplo | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 349 |
| CA-11.4 | Traducir a ensamblador la potencia iterativa de la sección 3.2 | iteración en ensamblador | ejercicio | 2 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 351 |
| CA-11.5 | Traducir a ensamblador la potencia rápida con acumulador (`power-product`, tres casos) y comparar con el simulador la cantidad de instrucciones ejecutadas, prediciéndola antes | iteración en ensamblador, costo | ejercicio | 3 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 351 |
| CA-11.6 | Traducir a ensamblador el exponente de 2 en un entero positivo (ejercicio 3.2 del libro) | iteración en ensamblador | ejercicio | 2 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 352 |
| CA-11.7 | Traducir a ensamblador el número de Fermat por elevaciones al cuadrado sucesivas de la sección 3.2 | iteración en ensamblador | ejercicio | 2 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 352 |
| CA-ej-factorial-product-let | El orden de las actualizaciones importa: el factorial con acumulador escrito con dos `let` anidados, correcto si se multiplica antes de decrementar y erróneo al revés; en el MCD de Euclides cada parámetro nuevo depende del viejo del otro y hace falta un nombre temporal. En Scheme puro la llamada recursiva pasa los dos valores a la vez, que es lo que se pierde al secuenciar: sirve para contrastar `let` con `let*` | `let` frente a `let*`, actualización simultánea | ejemplo | 2 | puro | 1-8-factorial-iterativo [?], 1-8-26 [?], L-99 P32 [?] | I 1.8 | 16, p. 352 |
| CA-11.8 | Programa en ensamblador que lee dos números y muestra su máximo común divisor, con un registro auxiliar para el valor que se pisa | iteración en ensamblador | ejercicio | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 353 |
| CA-ej-two-factorials | n! + (2n)! en ensamblador con un único bloque de factorial: un registro de continuación indica dónde seguir al terminar cada invocación, y los valores que deben sobrevivir se copian a registros que el bloque no toca; contraste con (n!)! | registro de continuación | ejemplo | 3 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador (la idea de continuación como «adónde seguir» reaparece en IV) | 16, p. 354 |
| CA-11.9 | Programa que lee x, y, n y m y muestra xⁿ + yᵐ reutilizando las mismas instrucciones para las dos potencias | registro de continuación | ejercicio | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 357 |
| CA-ej-slim-factorial-pila | Factorial recursivo en ensamblador: cada nivel guarda su n y su continuación en memoria, un puntero de pila cuenta las posiciones ocupadas y cada invocación deja la pila como la encontró (disciplina de pila, apilar y desapilar) | recursión y pila | ejemplo | 3 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador (la idea de que la recursión consume una pila sirve, sin código, en I 3.7) | 16, p. 357 |
| CA-11.10 | Versión en ensamblador de la potencia recursiva del ejercicio 2.1, guardando en la pila lo mínimo, y comparación de instrucciones ejecutadas con las dos iterativas | recursión en ensamblador, costo | ejercicio | 3 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 361 |
| CA-11.11 | Versión en ensamblador de la suma recursiva de los dígitos de un número (ejercicio 2.11) | recursión en ensamblador | ejercicio | 3 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 361 |
| CA-11.12 | Versión en ensamblador del exponente de 2 recursivo (ejercicio 2.12) | recursión en ensamblador | ejercicio | 3 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 361 |
| CA-ej-vectores-make-vector | Los vectores como trozos de memoria en Scheme: `make-vector`, `vector-length`, `vector-ref` y `vector-set!`, cuyo valor no está especificado; la convención del signo `!` para los procedimientos que modifican; estilo imperativo (secuencia, estado) frente a funcional (anidamiento) | vectores mutables, estilos | ejemplo | 1 | **mutación** (`vector-set!`), **secuencia** | — | II | 16, p. 361 |
| CA-ej-grade-histogram | Histograma de notas: un vector de diez contadores que se pone en cero (`zero-out-vector!`), se incrementa con cada nota leída y se muestra como barras de X, en una versión con escala para que la barra más larga entre en pantalla | vectores como contadores | ejemplo | 2 | **mutación**, **E/S**, **secuencia** | 61A-MT3-1.P5, FA02-P1-9 [?], TSPL-3.6.3 [?] | II | 16, p. 363 |
| CA-11.13 | Extender el histograma a notas de 100: evaluar alternativas (rango propio, sumar al último, ampliar el rango), elegir una, justificarla e implementarla | vectores como contadores | ejercicio | 2 | **mutación**, **E/S** | 61A-MT3-1.P5 [?] | II | 16, p. 366 |
| CA-11.14 | El mayor elemento de un vector de números (`mayor-del-vector`), que el histograma con escala necesita; solo lee el vector, por recursión sobre los índices | vectores de solo lectura, recursión | ejercicio | 1 | puro | UCO13-P4-E1..E7 [?], 1-8-maximo-con-let [?] | I 1.8 | 16, p. 367 |
| CA-ej-slim-simulador | Simulador de SLIM en Scheme en tres módulos: el modelo de máquina (memoria, registros y estado en vectores, con selectores y modificadores), las instrucciones representadas como procedimientos que actualizan el modelo y el ciclo `load-and-run`; un ensamblador en notación de listas | simulador de máquina | ejemplo | 3 | **mutación**, **`error`**, **E/S** | — | fuera: arquitectura de máquina (el simulador de máquinas de registros de SICP 5.2 tampoco entra) | 16, p. 367 |
| CA-11.15 | Completar los selectores y modificadores del modelo de máquina: contador de programa, detenida, memoria | simulador de máquina | ejercicio | 1 | **mutación** | — | fuera: arquitectura de máquina | 16, p. 370 |
| CA-11.16 | Escribir los constructores de todas las instrucciones restantes del simulador (almacenar, cargar constante, aritméticas, comparaciones, saltos, leer, escribir, detener) | simulador de máquina | ejercicio | 2 | **mutación**, **E/S** | — | fuera: arquitectura de máquina | 16, p. 371 |
| CA-11.17 | ¿Cuántas de las seis comparaciones se pueden quitar sin alargar los programas, y cuántas si se acepta alargarlos? Explicar | conjunto de instrucciones | pregunta | 2 | **ensamblador SLIM** | — | fuera: arquitectura de máquina | 16, p. 372 |
| CA-11.18 | Programa en ensamblador que lee dígitos sueltos hasta un negativo y muestra el número decimal que forman, el primero como el más significativo | lenguaje ensamblador | ejercicio | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 373 |
| CA-11.19 | Programa en ensamblador que muestra uno por uno los dígitos de un natural, de izquierda a derecha | recursión en ensamblador | ejercicio | 3 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 373 |
| CA-11.20 | Explicar cómo reescribir los programas si el salto incondicional no funciona | conjunto de instrucciones | pregunta | 1 | **ensamblador SLIM** | — | fuera: arquitectura de máquina | 16, p. 373 |
| CA-11.21 | Intercambiar en el lugar el contenido de dos posiciones de un vector | vectores mutables | ejercicio | 1 | **mutación** (`vector-set!`) | — | II | 16, p. 373 |
| CA-11.22 | Llenar un vector con 0, 1, 2, … en sus posiciones | vectores mutables | ejercicio | 1 | **mutación** (`vector-set!`) | L-99 P22 [?] | II | 16, p. 373 |
| CA-11.23 | Barajar un mazo representado como vector: elegir al azar una posición del prefijo y cambiarla con la última, achicando el prefijo (Fisher–Yates), para vectores de cualquier tamaño | vectores mutables, azar | ejercicio | 2 | **mutación**, **`random`** | L-99 P25 [?], 61A-N9 | II | 16, p. 373 |
| CA-11.24 | Correr una posición hacia el principio el contenido de un vector, en el lugar, dejando igual el último; el sentido del recorrido importa | vectores mutables | ejercicio | 2 | **mutación** | 61A-MT3-2.P5 [?] | II | 16, p. 374 |
| CA-11.25 | Dado un programa en ensamblador, decir qué función de x e y calcula (x·(−3)ʸ) y justificar | lectura de ensamblador | pregunta | 2 | **ensamblador SLIM** | — | fuera: lenguaje ensamblador | 16, p. 374 |
| CA-11.26 | Programa en ensamblador para la suma de los dígitos con acumulador, siguiendo el procedimiento iterativo dado en Scheme | iteración en ensamblador | ejercicio | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 375 |
| CA-11.27 | Multiplicar en el lugar cada elemento de un vector por un número (`multiply-by!`) | vectores mutables | ejercicio | 1 | **mutación** | — | II | 16, p. 375 |
| CA-11.28 | Programa en ensamblador para el mayor divisor impar de un positivo, según el procedimiento del ejercicio 3.13 | iteración en ensamblador | ejercicio | 2 | **ensamblador SLIM**, **E/S** | — | fuera: lenguaje ensamblador | 16, p. 376 |

### Capítulo 12 — Dynamic Programming

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-walk-count | Cuántas maneras hay de cubrir un sendero de n pies con baldosas de 1 y 2 pies: recursión en árbol que da los números de Fibonacci; la tabla de tiempos, el argumento de que el árbol tiene F(n+1) hojas y 2F(n+1) − 1 llamadas, y la señal «mucho cómputo, poca variedad» (millones de llamadas, pocos argumentos distintos). La definición sola cabe también en I 1.8 | recursión en árbol, costo | ejemplo | 2 | puro (la tabla de segundos pasa a contar llamadas) | 1-8-03 [?], L4-ej5, TSPL-3.2-ej8, TSPL-3.2.4 [?], 6037-rec1b [?] | I 3.10 | 17, p. 380 |
| CA-ej-memoized-walk-count | La versión memoizada: un vector lleno de `#f` como tabla, un auxiliar que asegura que el subproblema esté en la tabla y lo devuelve, y `vector-fill!` para inicializarla | memoización con vector | ejemplo | 2 | **mutación** (`vector-set!`, `vector-fill!`), **secuencia** | 61A-N9b, UA-T3-3, 61A-H9.3 [?], 6037-P2-4 [?] | III | 17, p. 383 |
| CA-12.1 | Escribir `vector-fill!` | vectores mutables | ejercicio | 1 | **mutación** | — | II | 17, p. 385 |
| CA-ej-dp-walk-count | Programación dinámica: la misma tabla se llena de principio a fin antes de pedir el resultado, sin preguntar si cada entrada ya está; la sección 12.5 agrega que una recurrencia de historia limitada se resuelve con dos posiciones (la versión con dos acumuladores es la iterativa pura de I 3.7) | programación dinámica | ejemplo | 2 | **mutación**, **secuencia** | — | II | 17, p. 386 |
| CA-12.2 | Listar qué partes de las versiones memoizada y dinámica coinciden y cuáles difieren | memoización frente a programación dinámica | pregunta | 1 | **mutación** | — | III | 17, p. 387 |
| CA-12.3 | Calcular a mano el número de maneras para un sendero de 10 pies (F₁₁); se verifica como dato `respuesta` | recursión en árbol | pregunta | 1 | puro | 1-8-03 [?] | I 1.8 | 17, p. 387 |
| CA-ej-from-to-do | Un procedimiento de orden superior que aplica un cuerpo a cada entero de un rango, por su efecto, y la versión dinámica reescrita con él | ciclo de orden superior | ejemplo | 1 | **secuencia** (`begin`), **mutación** | — | II | 17, p. 387 |
| CA-ej-choose-recursivo | Coeficiente binomial C(n, k) por recursión en árbol (elegir o no el primer objeto); la cantidad de sumas es C(n, k) − 1 y la tabla de C(2k, k) muestra que el caso central crece muy rápido. También cabe en I 1.8 como segunda recursión doble | recursión en árbol, costo | ejemplo | 2 | puro | UA-T3-2.6 [?], FRBA08-G3-1.26 [?] | I 3.10 | 17, p. 388 |
| CA-12.4 | Dibujar el árbol de llamadas de C(4, 2), con seis hojas 1 (en el curso, como lista anidada) | árbol de llamadas | pregunta | 1 | puro | CS3-fa04-mt2-P5a [?] | I 3.10 | 17, p. 390 |
| CA-12.5 | Aplicar la señal «mucho cómputo, poca variedad» a C(40, 20): cuántos pares (n, k) distintos pueden aparecer | costo, subproblemas repetidos | pregunta | 2 | puro | — | I 3.10 | 17, p. 390 |
| CA-ej-make-table | Tablas de dos dimensiones como tipo abstracto (crear, consultar, modificar, alto, ancho), representadas como vector de filas, cada fila un vector | tablas bidimensionales | ejemplo | 2 | **mutación** | UCO-P4-E3 [?] | II | 17, p. 391 |
| CA-12.6 | Con el tipo tabla, llenar todas las entradas con un valor (`table-fill!`) y mostrar la tabla con buen formato | tablas bidimensionales | ejercicio | 2 | **mutación**, **E/S** | — | II | 17, p. 391 |
| CA-12.7 | Escribir `table-set!` sobre la representación de vector de filas | tablas bidimensionales | ejercicio | 1 | **mutación** | — | II | 17, p. 392 |
| CA-12.8 | Alto y ancho de una tabla (`alto-de-tabla`, `ancho-de-tabla`): solo leen el vector de filas | selectores, vectores de solo lectura | ejercicio | 1 | puro | UCO-P4-E3 [?] | I 4.1 | 17, p. 392 |
| CA-ej-memoized-choose | El binomial memoizado con una tabla de n filas y k + 1 columnas, y por qué alcanza ese tamaño | memoización con tabla | ejemplo | 2 | **mutación**, **secuencia** | UA-P06-E4 | III | 17, p. 392 |
| CA-ej-chocolate-box | Bombones como registro (relleno, cobertura, peso, preferencia) y cajas que guardan la lista de bombones junto con su peso y su preferencia totales, para no recalcularlos: un invariante que el constructor mantiene | registros, invariante | ejemplo | 2 | puro | — | I 4.1 | 17, p. 393 |
| CA-12.9 | La mejor de dos cajas según su preferencia total (`mejor-caja`), cualquiera si empatan | registros, comparación | ejercicio | 1 | puro | — | I 4.1 | 17, p. 395 |
| CA-12.10 | Con la lista de bombones dada: cuáles tres pueden aparecer en una caja óptima, y armar a mano las cajas óptimas de 20 y de 25 gramos | optimización, razonamiento | pregunta | 2 | puro | — | I 5.9 | 17, p. 396 |
| CA-ej-pick-chocolates | La mejor caja que no supere un peso (mochila con repetición) por recursión en árbol: o se descarta el primer tipo de bombón o se usa uno y se busca con el peso restante; casos base de lista vacía y peso cero | búsqueda exhaustiva, optimización | ejemplo | 3 | puro | — | I 5.9 | 17, p. 396 |
| CA-12.11 | Por qué hace falta que los pesos sean enteros (índices de la tabla) | memoización con tabla | pregunta | 1 | puro | — | III | 17, p. 397 |
| CA-ej-memoized-pick-chocolates | La mochila memoizada: las filas de la tabla se indexan por el largo de la sublista de bombones que queda y las columnas por el peso | memoización con tabla | ejemplo | 3 | **mutación**, **secuencia** | — | III | 17, p. 397 |
| CA-12.12 | Medir cómo crece el tiempo del contador de combinaciones de premios del capítulo 7 al aumentar los boletos, escribir su versión memoizada y comparar | memoización, costo | ejercicio | 2 | **mutación**, **no R5RS** (medir tiempos) | 61A-L3.2 [?] | III | 17, p. 398 |
| CA-ej-dp-choose | El binomial por programación dinámica: se agrega el caso k > n (vale 0) para poder llenar la tabla entera fila por fila; comparación de la tabla memoizada (con huecos) y la completa | programación dinámica | ejemplo | 2 | **mutación**, **secuencia** | — | II | 17, p. 399 |
| CA-12.13 | Explicar por qué, con el caso n < k, el caso n = k sobra | casos base | pregunta | 1 | puro | — | I 2.7 | 17, p. 400 |
| CA-12.14 | La mochila de bombones por programación dinámica, con un auxiliar que da los últimos n elementos de la lista | programación dinámica | ejercicio | 3 | **mutación** | — | II | 17, p. 400 |
| CA-ej-changes | Mínimo de cambios (insertar, borrar, reemplazar) para convertir un vector de símbolos en otro, por recursión en árbol sobre los prefijos: si los últimos coinciden se descartan, si no se toma el mínimo de tres opciones; aplicaciones a versiones de documentos y ADN. Solo lee los vectores | distancia de edición | ejemplo | 3 | puro | CS017-F17-Lab05 [?] | I 5.9 | 17, p. 400 |
| CA-12.15 | Versión memoizada de la distancia de edición | memoización con tabla | ejercicio | 2 | **mutación** | — | III | 17, p. 403 |
| CA-ej-dp-changes | La distancia de edición por programación dinámica: cada entrada depende de la de arriba, la de la izquierda y la diagonal, y la tabla se llena fila por fila | programación dinámica | ejemplo | 3 | **mutación**, **secuencia** | — | II | 17, p. 403 |
| CA-12.16 | Llenar la tabla columna por columna y comprobar que funciona, dar un orden inválido y un tercer orden válido | orden de llenado | ejercicio | 2 | **mutación** | — | II | 17, p. 404 |
| CA-12.17 | Explicar por qué en la distancia de edición se puede leer el resultado final de la tabla y en el binomial dinámico no (la tabla del binomial no tiene fila n) | tamaño de la tabla | pregunta | 2 | **mutación** | — | II | 17, p. 404 |
| CA-12.18 | Reescribir la distancia de edición dinámica con un único caso base D(0, 0) = 0 y los bordes definidos recursivamente | programación dinámica | ejercicio | 2 | **mutación** | — | II | 17, p. 405 |
| CA-12.19 | Devolver la lista de cambios y no solo su cantidad: un tipo para cada cambio (reemplazo, inserción, borrado, con posición y símbolo), un tipo colección que lleva su tamaño, la menor de tres colecciones y la versión dinámica que las guarda en la tabla (las partes a–c son puras y caben en I 4.1) | variantes, programación dinámica | ejercicio | 3 | **mutación** (solo en la parte d) | — | II | 17, p. 405 |
| CA-ej-format-paragraph | Partir un párrafo en líneas minimizando la suma de los cubos del espacio sobrante (salvo la última línea): se reduce a anchos de palabras, se prueba cada cantidad posible de palabras en la primera línea con un `mejor-de-un-rango` de orden superior y se recursa sobre el resto; las soluciones guardan cortes y costo | búsqueda exhaustiva, optimización | ejemplo | 3 | puro; **`error`** (párrafo imposible: devolver un símbolo) | HtDP2e-ej-510 [?] | I 5.9 | 17, p. 406 |
| CA-12.20 | De una lista de palabras (cadenas), la lista de sus anchos (`anchos`); con `map` también cabe en I 1.8 | transformar | ejercicio | 1 | puro | FRBA08-G3-1.17 [?] | I 3.5 | 17, p. 408 |
| CA-12.21 | Partir una lista en sublistas según una lista de cantidades que suman su largo (`en-lineas`) | partir listas | ejercicio | 2 | puro | L-99 P17 [?], HtDP2e-ej-422 [?] | I 3.3 | 17, p. 409 |
| CA-12.22 | Tipo solución: constructor y selectores para la lista de cortes y su costo | registros | ejercicio | 1 | puro | — | I 4.1 | 17, p. 409 |
| CA-12.23 | La solución de menor costo entre dos (`mejor-solucion`) | registros, comparación | ejercicio | 1 | puro | — | I 4.1 | 17, p. 409 |
| CA-12.24 | Cuántas palabras del principio entran en una línea de ancho dado, contando los espacios entre ellas (`cuantas-entran`) | seleccionar prefijo | ejercicio | 2 | puro | — | I 3.2 | 17, p. 410 |
| CA-12.25 | Armar el formateador completo (anchos, búsqueda, cortes a líneas) y observar cómo crece el costo con más palabras o líneas más anchas | búsqueda exhaustiva, costo | ejercicio | 2 | puro; **`error`**, **no R5RS** (medir tiempos: contar llamadas en su lugar) | HtDP2e-ej-510 [?] | I 5.9 | 17, p. 411 |
| CA-12.26 | Versión memoizada del formateador (tabla de una dimensión indexada por la cantidad de palabras restantes), comprobada contra la otra y comparada en tiempo | memoización con vector | ejercicio | 3 | **mutación**, **no R5RS** (medir tiempos) | — | III | 17, p. 412 |
| CA-12.27 | Versión del formateador por programación dinámica, con un auxiliar que da la cola de largo n | programación dinámica | ejercicio | 3 | **mutación**, **no R5RS** (medir tiempos) | — | II | 17, p. 412 |
| CA-12.28 | Reimplementar la tabla bidimensional en un único vector de n·m posiciones, por filas o por columnas, guardando alto y ancho | representación, aritmética de índices | ejercicio | 2 | **mutación** | — | II | 17, p. 412 |
| CA-12.29 | Cantidad de maneras de repartir n estudiantes en k equipos no vacíos (números de Stirling de segunda especie): la recursión en árbol con sus casos base (pura, también cabe en I 1.8) y luego su versión memoizada o dinámica (III) | recursión en árbol, combinatoria | ejercicio | 2 | puro; **mutación** (solo la versión eficiente) | L-99 P27 [?] | I 3.10 | 17, p. 413 |
| CA-12.30 | Agregar un ciclo FOR al Mini-Scheme del capítulo 10: la regla de análisis sintáctico, la evaluación (con `from-to-do`) y la sustitución en el árbol sintáctico de paso de mensajes | evaluador, formas especiales | ejercicio | 3 | **secuencia**, **E/S**, **`error`** | — | III | 17, p. 413 |
| CA-12.31 | Menor cantidad de movidas para salir de un camino de casillas blancas (avanzar 1 o 2) y negras (1 o 4): versiones memoizada y dinámica (llenando desde el final) y la lista de movidas. La recursión en árbol dada es pura | memoización, programación dinámica | ejercicio | 3 | **mutación** | — | III | 17, p. 414 |
| CA-12.32 | Cantidad de maneras de parentizar una expresión de n operandos (números de Catalan), dada como recursión en árbol con una suma sobre un rango: versiones memoizada y dinámica | memoización, programación dinámica | ejercicio | 2 | **mutación** | — | III | 17, p. 415 |
| CA-12.33 | Una recurrencia h(n) que usa h(n − 1) y h(n − 2) o h(n/2) según la paridad: versión dinámica y si puede usar un vector de tamaño fijo (no: h(n/2) queda lejos) | programación dinámica, historia limitada | ejercicio | 2 | **mutación** | — | II | 17, p. 416 |
| CA-12.34 | Juego de tomar k puntos y saltear los k siguientes de una lista: el mejor puntaje, dado por recursión en árbol pura, en versiones memoizada y dinámica | memoización, programación dinámica | ejercicio | 3 | **mutación** | — | III | 17, p. 416 |

### Capítulo 13 — Object-based Abstractions

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-shift-reduce-evaluate | Evaluador de expresiones infijas con precedencia y paréntesis por desplazamiento y reducción: una tabla de acciones (desplazar, reducir, aceptar, error) decide según la cima de la pila, el elemento de abajo y el próximo token. En la Parte I la pila es una lista que se pasa como argumento y cada paso devuelve la pila nueva | evaluación desplazamiento-reducción | ejemplo | 3 | puro; **mutación** (`push!`/`pop!`), **secuencia**, **`error`** (devolver el símbolo `error-de-sintaxis`) | ML-5.48 [?], ML-6.143 [?], PY-sp21-ep08.infix [?], 61A-P4.opt [?] | I 10 | 18, p. 421 |
| CA-13.1 | Justificar los cinco casos de error de la tabla de acciones sin paréntesis, con una expresión mal formada para cada uno que marque dónde falla | tabla de acciones | pregunta | 1 | puro | — | I 10 | 18, p. 424 |
| CA-13.2 | Evaluar a mano una expresión de cuatro operadores con dos pilas de tarjetas (pila y entrada restante) y registrar los pasos en una tabla | desplazamiento-reducción | actividad | 1 | puro | — | I 10 | 18, p. 425 |
| CA-13.3 | Explicar con ejemplos los ocho casos de error que agregan los paréntesis a la tabla de acciones | paréntesis mal balanceados | pregunta | 2 | puro | — | I 10 | 18, p. 428 |
| CA-13.4 | Explicar tres regularidades de la tabla extendida: columnas de número y `(` iguales, filas de `$`, `(` y operador iguales | tabla de acciones | pregunta | 2 | puro | — | I 10 | 18, p. 428 |
| CA-13.5 | Repetir la evaluación con tarjetas para una expresión con un par de paréntesis | desplazamiento-reducción | actividad | 1 | puro | — | I 10 | 18, p. 429 |
| CA-ej-ra-stack-vector | Pila de acceso aleatorio (`top-minus` llega a cualquier nivel) como vector cabecera con la altura y un vector de celdas; invariante de representación probado por inducción sobre constructores y mutadores; ecuaciones que relacionan `push!`, `pop!` y `top-minus`. En la Parte I, la pila pura es una lista y `top-minus` es `list-ref` | pila, invariante de representación | ejemplo | 2 | puro; **mutación** (`vector-set!`), **vectores**, **`error`** | L12-ej6 [?], TSPL-2.9-ej8 [?], UNAM-P3-E6 [?], UCO13-P5-E4..E5 [?] | III | 18, p. 429 |
| CA-ej-tokenize | Recuadro sobre cadenas y caracteres: `tokenize` recorre una cadena con un índice y un estado anterior, junta dígitos en números, pasa operadores a símbolos y paréntesis a `lparen`/`rparen`, y termina con `$`. Ya es puro salvo el `error` | análisis léxico | ejemplo | 2 | puro; **`error`** (carácter ilegal) | HtDP2e-ej-453 [?] | I 10 | 18, p. 433 |
| CA-13.6 | Escribir ecuaciones que relacionen la altura con apilar y desapilar, y el predicado de vacía con la altura y con el constructor. Con una pila pura (`apilada`, `desapilada` devuelven pilas nuevas) las ecuaciones son igualdades literales | especificación ecuacional | demostración | 2 | puro; **mutación** (en la Parte I, operaciones que devuelven la pila nueva) | L12-ej6 [?] | I 4.1 | 18, p. 435 |
| CA-13.7 | Reescribir las ecuaciones para que ambos lados tengan también el mismo efecto, nombrando el valor antes de mutar | ecuaciones con efectos | pregunta | 2 | **mutación**, **secuencia** | — | III | 18, p. 436 |
| CA-13.8 | Altura máxima de la pila al evaluar una suma con ocho paréntesis anidados, y al evaluar cualquier expresión sin paréntesis | tamaño de la pila | pregunta | 2 | puro | — | I 10 | 18, p. 437 |
| CA-13.9 | Cambiar `push!` para que, con el vector lleno, cree uno del doble, copie los elementos y siga | vector que crece | ejercicio | 2 | **mutación** (`vector-set!`) | — | III | 18, p. 441 |
| CA-ej-ra-stack-node-list | Segunda representación: lista enlazada de nodos (vectores de dos celdas) con una cabecera que guarda la altura; invariante de lista de nodos (sin ciclos) y de pila; `nodes-down`; al final los nodos pasan a ser pares con `set-car!`/`set-cdr!` | listas enlazadas mutables | ejemplo | 2 | **mutación** (`set-car!`, `set-cdr!`, `vector-set!`) | L12-ej8 [?], TSPL-2.9-ej8 [?] | III | 18, p. 442 |
| CA-ej-queue-circular-vector | Cola FIFO en un vector circular: cabecera con largo, inicio y celdas; invariante con aritmética modular; `enqueue!` agranda el vector al doble cuando está lleno | cola, vector circular | ejemplo | 2 | **mutación** (`vector-set!`), **`error`** | L12-ej9 [?] | III | 18, p. 446 |
| CA-13.10 | Explicar por qué, al agrandar la cola, no se pueden copiar los elementos a las mismas posiciones del vector nuevo | vector circular | pregunta | 2 | **mutación** | — | III | 18, p. 451 |
| CA-13.11 | Escribir `dequeue!` para la cola circular, manteniendo el inicio dentro del rango | cola circular | ejercicio | 2 | **mutación**, **`error`** | — | III | 18, p. 451 |
| CA-13.12 | Escribir el invariante de la cola como lista de nodos con cabecera que apunta al primero y al último, incluido el caso vacío | invariante de cola | demostración | 2 | **mutación** | L12-ej10 [?] | III | 18, p. 452 |
| CA-13.13 | Implementar las operaciones de la cola sobre esa lista de nodos, actualizando el puntero al último al encolar | cola enlazada | ejercicio | 2 | **mutación** | L12-ej10, TSPL-2.9-ej10, 61A-H9.X1 [?] | III | 18, p. 453 |
| CA-ej-red-black-insert | Árboles rojinegros: invariantes de color, prueba de que la altura es O(log n), definición equivalente por rango, promoción y rotaciones, y la inserción que rebalancea subiendo desde la hoja. En la Parte I se reescribe como inserción que devuelve un árbol nuevo (rebalanceo por casos sobre el nieto, sin punteros al padre) | árboles balanceados | ejemplo | 3 | puro; **mutación** (árbol de vectores con enlace al padre, `set-...!`), **secuencia**, **`error`** | — | I 4.3 | 18, p. 453 |
| CA-13.14 | Mostrar que asignar a cada nodo la cantidad de nodos negros hasta una hoja da un árbol que cumple la definición por rangos | equivalencia de invariantes | demostración | 3 | puro | — | I 6.8 | 18, p. 456 |
| CA-13.15 | Insertar a mano seis números en un árbol rojinegro dado, aplicando las rotaciones y promociones que correspondan después de cada uno | inserción rojinegra | actividad | 2 | puro | — | I 4.3 | 18, p. 460 |
| CA-ej-ranked-btree | Capa de árboles binarios con rango mutables: vector de seis celdas (vacío, valor, padre, izquierdo, derecho, rango), mutadores que mantienen el enlace al padre, `which-subtree`, `sibling`; advierte que la estructura es cíclica y el REPL no debe imprimirla | árboles mutables, ciclos | ejemplo | 2 | **mutación** (`vector-set!`), **`error`** | TSPL-2.9.7 [?] | III | 18, p. 463 |
| CA-13.16 | Mostrar un árbol con rango con un nodo por línea, sangrado por profundidad, con su valor (o vacío) y su rango, en preorden. En la Parte I devuelve la lista de líneas (profundidad, valor, rango) sobre un árbol puro | recorrido de árboles | ejercicio | 2 | puro; **E/S** (devolver una lista de líneas), **mutación** (árbol como lista) | — | I 4.2 | 18, p. 465 |
| CA-ej-bst-insertion-point | Árbol binario de búsqueda sobre la capa anterior: `binary-search-in?`, `insertion-point` (la hoja vacía donde va el elemento, a la derecha si se repite) y `binary-search-insert!`, que devuelve el nodo insertado | ABB mutable | ejemplo | 2 | **mutación** | HtDP2e-ej-326 [?], UCO-T6-ABB [?] | III | 18, p. 466 |
| CA-13.17 | Hallar otra secuencia de intercambios de valores y subárboles que logre la rotación a la izquierda y escribir esa versión de `rotate-left!` | rotaciones por intercambio | ejercicio | 3 | **mutación**, **secuencia** | — | III | 18, p. 470 |
| CA-ej-key-comparator | Diccionario como capa sobre el árbol rojinegro: extractor de clave y comparador de tres vías que devuelve `<`, `=` o `>` (`string-comparator` con `string<?`/`string=?`); dos diccionarios sobre los mismos registros de películas, por título y por director | diccionario por clave | ejemplo | 2 | **mutación** (inserción en el árbol), **vectores** en el libro; la versión del curso es pura (el rojinegro de 4-3-12) | 61A-N4b [?], PY-sp22-hw07.kwlist [?] | I 8 | 18, p. 472 |
| CA-13.18 | Comparador de tres vías para símbolos a partir de sus nombres como cadenas. Con un Scheme sensible a mayúsculas (R7RS, Hoot) el ejemplo con mayúsculas del libro da otro resultado | comparación de símbolos | ejercicio | 1 | puro | — | I 3.6 | 18, p. 473 |
| CA-13.19 | Comparador de tres vías para listas de símbolos en orden lexicográfico (un prefijo va antes) | orden lexicográfico | ejercicio | 2 | puro | ML-4.52 | I 3.6 | 18, p. 473 |
| CA-13.20 | Generalizar `insertion-point` con un comparador y un extractor de clave como argumentos. En la Parte I no hace falta el punto de inserción: la inserción pura baja y reconstruye | ABB con clave | ejercicio | 2 | puro; **mutación** (devuelve un nodo para mutar) | — | I 5.1 | 18, p. 474 |
| CA-13.21 | Generalizar la inserción en el ABB con comparador y extractor; en la Parte I, `insertado` devuelve un árbol nuevo | ABB con clave | ejercicio | 2 | puro; **mutación** | HtDP2e-ej-326 [?], L-99 P57 [?] | I 5.1 | 18, p. 474 |
| CA-13.22 | Variante del listado sangrado del árbol que muestra solo lo que devuelve un selector del registro (por ejemplo el título) | orden superior sobre árboles | ejercicio | 1 | puro; **E/S** (devolver líneas), **mutación** (árbol como lista) | — | I 4.2 | 18, p. 475 |
| CA-13.23 | Recuperar todos los registros con una clave dada, con comparador y extractor, acumulando en un parámetro «sobre» en lugar de `append` | búsqueda por clave | ejercicio | 2 | puro (solo lee el árbol) | — | I 8 | 18, p. 476 |
| CA-13.24 | Agregar comparador y extractor a la inserción rojinegra; en la Parte I, sobre la versión pura que devuelve un árbol nuevo | árbol rojinegro con clave | ejercicio | 3 | puro; **mutación** | — | I 5.1 | 18, p. 476 |
| CA-13.25 | Insertar un registro en un diccionario; en la Parte I devuelve el diccionario nuevo | diccionario | ejercicio | 1 | **mutación** en el libro; en la Parte I devuelve el diccionario nuevo | — | I 8 | 18, p. 478 |
| CA-13.26 | Recuperar de un diccionario los registros de una clave | diccionario | ejercicio | 1 | puro | — | I 8 | 18, p. 478 |
| CA-13.27 | Cargar la base de películas en los dos diccionarios (por título y por director); el libro usa `for-each` por efecto, en la Parte I se pliega la lista con `plegar` | carga de una base | ejercicio | 1 | **mutación** en el libro (`for-each` por efecto); en la Parte I devuelve el diccionario nuevo | — | I 8 | 18, p. 478 |
| CA-13.28 | Agregar el factorial posfijo `!` al evaluador: una fila y una columna nuevas en la tabla de acciones, detectando los errores lo antes posible | tabla de acciones | pregunta | 2 | puro | — | I 10 | 18, p. 478 |
| CA-13.29 | Si la pila se guarda al final del vector de celdas, ¿qué operaciones cambian y cuáles no? Justificar | cambio de representación | pregunta | 1 | **mutación**, **vectores** | — | III | 18, p. 479 |
| CA-13.30 | Película mutable con préstamo: prestar a una persona, devolver y consultar a quién está prestada, con error si la operación no corresponde al estado. En la Parte I se puede rehacer como actualización funcional del registro en el proyecto de la base de datos | objeto con estado | ejercicio | 2 | **mutación**, **`error`** | UCO-T6-LIBRO [?] | III | 18, p. 479 |
| CA-13.31 | Imagen que gira de verdad: tres representaciones (imagen sola; imagen y cuenta de giros; cuenta de giros que se resuelve y se guarda al consultar) que se comportan igual | representaciones intercambiables | ejercicio | 2 | **gráficos**, **mutación** | — | III | 18, p. 479 |
| CA-13.32 | Estado del juego de Nim de dos pilas como objeto mutable en un vector: quitar fichas cambia el estado | objeto con estado | ejercicio | 1 | **mutación** (`vector-set!`) | — | III | 18, p. 480 |
| CA-13.33 | Describir desde afuera qué recupera un «widget» dado como código con vectores (el penúltimo valor insertado, o vacío) y justificarlo desde adentro | especificación de comportamiento | pregunta | 2 | **mutación** | — | III | 18, p. 481 |
| CA-13.34 | Mini-Scheme más modular: el entorno global vive en un objeto de estado del REPL que solo leen los nombres y solo escribe el bucle, en lugar de pasarse por todos los AST | evaluador con estado | ejercicio | 3 | **mutación**, **E/S** (bucle de lectura) | — | III | 18, p. 481 |
| CA-13.35 | Insertar seis números en un árbol rojinegro vacío y dibujar el árbol con rangos antes y después de cada rebalanceo | inserción rojinegra | actividad | 2 | puro | — | I 4.3 | 18, p. 483 |

### Capítulo 14 — Object-oriented Programming

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-compu-duds | Catálogo de ropa en línea con clases: diseño a partir de los sustantivos del enunciado, jerarquía `item` → `oxford-shirt`/`chinos`, lista de artículos en un vector que crece, `init` que invoca al de la superclase (`item^init`), métodos que se especializan y diagramas UML con asociaciones y multiplicidades | diseño orientado a objetos | ejemplo | 2 | **mutación**, **E/S**, **no R5RS** (sistema de objetos del libro, `define-class`) | 61A-L7.1 [?] | III | 19, p. 487 |
| CA-14.1 | Si se olvida la parte que agranda el vector al agregar, ¿cuándo pasa inadvertido y qué síntoma aparece después? | errores latentes | pregunta | 1 | **mutación** | — | III | 19, p. 496 |
| CA-14.2 | Copiar los elementos de un vector en las mismas posiciones de otro al menos igual de largo | copia de vectores | ejercicio | 1 | **mutación** (`vector-set!`) | — | III | 19, p. 497 |
| CA-14.3 | Método privado que reemplaza el vector de la lista por otro del doble, copiando el contenido | vector que crece | ejercicio | 1 | **mutación**, **no R5RS** (sistema de objetos) | — | III | 19, p. 497 |
| CA-14.4 | Precio en centavos como texto en dólares, con `quotient` y `remainder` (1950 → `$19.50`); en la Parte I devuelve la cadena en lugar de mostrarla. Discute por qué se usan enteros y no decimales | formato de montos | ejercicio | 1 | puro; **E/S** (devolver una cadena) | — | I 3.5 | 19, p. 498 |
| CA-14.5 | Método que suma los precios de todos los artículos de la lista | suma sobre una colección | ejercicio | 1 | **mutación**, **no R5RS** (sistema de objetos) | — | III | 19, p. 498 |
| CA-14.6 | Método que borra un artículo dado (comparado con `eq?`) corriendo los siguientes una posición; error si no está | borrado en un vector | ejercicio | 2 | **mutación**, **`error`** | — | III | 19, p. 499 |
| CA-14.7 | Al borrar, dejar un valor cualquiera en la celda liberada para que el recolector pueda reclamar el artículo | recolección de basura | ejercicio | 1 | **mutación** | — | III | 19, p. 499 |
| CA-14.8 | Los métodos de precio, mostrar e ingresar datos del artículo simple | métodos básicos | ejercicio | 1 | **E/S**, **no R5RS** (sistema de objetos) | — | III | 19, p. 502 |
| CA-14.9 | Probar las clases a mano: crear artículos, agregarlos y borrarlos, mostrarlos y observar con `object/describe` cómo crece el vector | exploración interactiva | actividad | 1 | **mutación**, **E/S** | — | III | 19, p. 502 |
| CA-14.10 | Método de revisar datos que se limita a invocar el de ingresarlos, para que las subclases lo especialicen | despacho dinámico | ejercicio | 1 | **E/S**, **no R5RS** (sistema de objetos) | — | III | 19, p. 502 |
| CA-14.11 | Hacer que los `init` de la lista y del artículo invoquen primero al de su superclase | inicialización encadenada | ejercicio | 1 | **mutación**, **no R5RS** (sistema de objetos) | — | III | 19, p. 505 |
| CA-14.12 | Predecir y explicar lo que muestra una lista con artículos simples y camisas sin datos | despacho dinámico | pregunta | 2 | **E/S** | — | III | 19, p. 506 |
| CA-14.13 | Explicar para qué sirve cada condicional de los métodos de los pantalones | lectura de código | pregunta | 1 | **E/S** | — | III | 19, p. 511 |
| CA-14.14 | Llevar un total acumulado que se actualiza al agregar y borrar, sin cambiar el resto del programa | cambio de representación | ejercicio | 2 | **mutación** | — | III | 19, p. 513 |
| CA-14.15 | Agregar clases de prendas a gusto | subclases | ejercicio | 1 | **mutación**, **E/S** | — | III | 19, p. 513 |
| CA-14.16 | Reorganizar la jerarquía con clases intermedias de pantalones y camisas y llevar a ellas lo común | refactorización de jerarquías | ejercicio | 2 | **mutación**, **E/S** | — | III | 19, p. 513 |
| CA-14.17 | Proponer un nivel más de especialización entre pantalones o camisas y las prendas concretas | diseño de jerarquías | pregunta | 1 | **no R5RS** (sistema de objetos) | — | III | 19, p. 514 |
| CA-14.18 | Subclase «ahorrativa» de la lista que achica el vector a la mitad cuando queda a un tercio o menos, sin bajar del tamaño inicial; explica por qué no conviene achicar a la mitad exacta | vector que crece y se achica | ejercicio | 3 | **mutación** | — | III | 19, p. 514 |
| CA-14.19 | Opción que cambia de una vez la cintura de todos los pantalones elegidos, usando el predicado de clase | predicados de clase | ejercicio | 2 | **mutación**, **E/S** | — | III | 19, p. 515 |
| CA-14.20 | Lista de artículos como clase abstracta pura con dos implementaciones, sobre vector y sobre lista con `set-cdr!` | clases abstractas | ejercicio | 3 | **mutación** (`set-cdr!`, `vector-set!`) | — | III | 19, p. 516 |
| CA-14.21 | Revisar datos de forma selectiva, sin volver a pedirlos todos | especialización de métodos | ejercicio | 2 | **E/S** | — | III | 19, p. 516 |
| CA-14.22 | Precio como tipo propio (dólares y centavos, sumar, mostrar); comparar guardar dos campos o solo centavos. En la Parte I se hace como registro inmutable con `precio`, `suma-de-precios` y la cadena del monto; integrarlo al catálogo queda en III | tipo abstracto de montos | ejercicio | 2 | puro; **mutación** (clase → registro inmutable), **E/S** (devolver una cadena) | — | I 4.1 | 19, p. 516 |
| CA-ej-oop-system | Implementación del sistema de objetos: cada objeto es un vector de variables de instancia (las heredadas primero); métodos virtuales en un vector por clase; predicados de clase en tiempo constante con el vector de ancestros; `class` como instancia de sí misma resuelta por arranque (bootstrapping); `define-class` genera definiciones como listas y las evalúa escribiendo un archivo y cargándolo | implementación de objetos | ejemplo | 3 | **mutación**, **`error`**, **no R5RS** (`eval-globally` con archivo y `load`; generar nombres pide macros no higiénicas) | TSPL-12.8.4 [?], TSPL-12.8.3 [?] | III | 19, p. 517 |
| CA-14.23 | Contar los `vector-ref` entre la llamada al método virtual y la aplicación del método real | costo del despacho | pregunta | 2 | **vectores** | — | III | 19, p. 525 |
| CA-14.24 | Hacer que el método virtual verifique la clase del objeto antes de despachar | verificación de tipos | ejercicio | 1 | **`error`**, **no R5RS** (sistema de objetos) | — | III | 19, p. 526 |
| CA-14.25 | Aplicar al método no sobrescribible las mismas tres mejoras: argumentos extra, posición calculada y verificación | métodos no virtuales | ejercicio | 2 | **`error`**, **no R5RS** (sistema de objetos) | — | III | 19, p. 526 |
| CA-14.26 | Fábricas de procedimientos que generan métodos virtuales y no sobrescribibles para una clase y un nombre | procedimientos que devuelven procedimientos | ejercicio | 3 | **`error`**, **no R5RS** (sistema de objetos) | — | III | 19, p. 526 |
| CA-14.27 | Escribir el predicado de la clase raíz y trazar la recursión infinita que produce el chequeo preventivo | recursión infinita | pregunta | 2 | **no R5RS** (sistema de objetos) | — | III | 19, p. 530 |
| CA-14.28 | Describir cada chequeo de consistencia del predicado de clase que rechaza lo que no es un objeto | validación de representación | pregunta | 2 | **vectores** | — | III | 19, p. 531 |
| CA-14.29 | Cortar la recursión infinita con accesos sin chequeo, como en el instanciador | arranque sin chequeo | ejercicio | 2 | **no R5RS** (sistema de objetos) | — | III | 19, p. 531 |
| CA-14.30 | Método de la clase de clases que fabrica el predicado de cada clase | fábricas de predicados | ejercicio | 2 | **no R5RS** (sistema de objetos) | — | III | 19, p. 531 |
| CA-14.31 | Detectar con `assq` nombres de variables o métodos ya usados en la superclase e informar el error | validación con listas de asociación | ejercicio | 2 | **`error`**, **mutación** | — | III | 19, p. 535 |
| CA-14.32 | Escribir las herramientas de depuración (`describe` de objetos y de clases, árbol de clases) o explicar las del libro | introspección | ejercicio | 2 | **E/S**, **no R5RS** (sistema de objetos) | — | III | 19, p. 536 |
| CA-ej-alist-from-onto | Lista de asociación de nombres a posiciones construida sobre la de la superclase, con un contador y un acumulador | listas de asociación | ejemplo | 1 | puro | — | I 3.9 | 19, p. 534 |
| CA-ej-symbol-append | Procedimiento variádico que pega símbolos pasando por cadenas (`symbol->string`, `apply string-append`, `string->symbol`), y su uso para generar una definición como lista (`(define widget? ...)`) | símbolos y variádicos | ejemplo | 1 | puro | — | I 1.5 | 19, p. 541 |
| CA-ej-land-of-gack | Juego de aventuras: registro de personajes automáticos, objetos con nombre, cosas, pergaminos, lugares con mapa de vecinos, personas que mantienen relaciones recíprocas (quién manda en cada relación), bruja y mago con `act` propio, y una interfaz con patrones que admiten predicados | simulación con objetos | ejemplo | 3 | **mutación**, **E/S**, **`random`**, **no R5RS** (sistema de objetos) | MITP-ps6-1 [?], 61A-P3.1 [?], ST97-PS6 [?] | III | 19, p. 543 |
| CA-ej-verbalize-list | Intercalar «and» entre los elementos de una lista, o devolver una palabra de reemplazo si está vacía | listas de palabras | ejemplo | 1 | puro | — | I 3.5 | 19, p. 558 |
| CA-14.33 | Jugar: llegar del dormitorio al laboratorio sin volverse rana, y con el pergamino; subir la dificultad | juego de aventuras | actividad | 1 | **E/S**, **`random`**, **mutación** | MITP-ps6-1 [?] | III | 19, p. 568 |
| CA-14.34 | Agregar un pergamino nuevo y el comando para dárselo a otro personaje, verificando que las dos partes de la relación quedan coherentes | relaciones recíprocas | ejercicio | 2 | **mutación**, **E/S** | 61A-P3.1 [?] | III | 19, p. 568 |
| CA-14.35 | Extensiones libres: chocolates que se comen y sobornan a la bruja, un troll, pergaminos mágicos con cargas y nombre oculto, mago que elige al azar | extensión de una simulación | ejercicio | 3 | **mutación**, **E/S**, **`random`** | MITP-ps6-1 [?], 61A-P3.B6 [?] | III | 19, p. 569 |
| CA-14.36 | ¿Cómo ver las variables de instancia reales de un objeto clase, en lugar de la descripción especial? | método no sobrescribible | pregunta | 1 | **no R5RS** (sistema de objetos) | — | III | 19, p. 570 |
| CA-14.37 | Listar todas las clases recorriendo el árbol de subclases, saber si una clase tiene un método y listar los nombres de las clases que lo tienen | recorrido del árbol de clases | ejercicio | 2 | **no R5RS** (sistema de objetos) | — | III | 19, p. 570 |
| CA-14.38 | Rehacer los árboles rojinegros del capítulo 13 como jerarquía de clases: árbol binario, ABB y rojinegro, donde recién aparece el rango | jerarquía de estructuras | ejercicio | 3 | **mutación**, **no R5RS** (sistema de objetos) | — | III | 19, p. 570 |
| CA-14.39 | Mostrar con una clase y una subclase que la misma subclase cumple o no según qué especificación razonable se haya escrito para la superclase, y reflexionar sobre cómo anticiparlo | especificación y subclases | pregunta | 3 | **no R5RS** (sistema de objetos) | — | III | 19, p. 571 |
| CA-14.40 | Presentación de los personajes con saludo y despedida comunes y un párrafo propio de cada subclase | método plantilla | ejercicio | 2 | **E/S**, **no R5RS** (sistema de objetos) | — | III | 19, p. 571 |
| CA-14.41 | Explicar por qué el mago intenta tomar un pergamino que ya tiene y cómo evitarlo | invariantes entre objetos | pregunta | 2 | **mutación** | — | III | 19, p. 572 |
| CA-14.42 | Que los objetos de un lugar «oigan» lo que se dice (método vacío por defecto) y crear objetos que respondan, como una puerta mágica | notificación a objetos | ejercicio | 2 | **mutación**, **E/S** | 61A-P3.A4a [?] | III | 19, p. 572 |
| CA-14.43 | Predicado que dice si un objeto es instancia de una clase o de alguna descendiente | pertenencia a clases | ejercicio | 1 | **no R5RS** (sistema de objetos) | — | III | 19, p. 573 |

### Capítulo 15 — Java, Applets, and Concurrency

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| CA-ej-compu-duds-java | El catálogo de ropa traducido a Java: tipos declarados, todo dentro de clases, métodos de clase (`static`), `super`, arreglos, bucles `for` y `while`, excepciones al leer la entrada | otro lenguaje orientado a objetos | ejemplo | 2 | **Java** | — | fuera: Java | 20, p. 578 |
| CA-ej-java-if-statement | En Java `if` es una sentencia y no puede elegir entre dos valores; para eso está la expresión condicional `?:`. Sirve como recuadro no ejecutable que contrasta expresiones y sentencias | expresiones y sentencias | ejemplo | 1 | puro; **Java** (recuadro no ejecutable) | — | I 2.1 | 20, p. 587 |
| CA-15.1 | Averiguar cómo se corren programas Java y probar el catálogo sin cambios | entorno de Java | actividad | 1 | **Java** | — | fuera: Java | 20, p. 598 |
| CA-15.2 | Total acumulado en la lista de artículos de Java (como 14.14) | cambio de representación | ejercicio | 1 | **Java**, **mutación** | — | fuera: Java | 20, p. 598 |
| CA-15.3 | Más subclases de prendas en Java y su opción en el menú | subclases | ejercicio | 1 | **Java**, **E/S** | — | fuera: Java | 20, p. 599 |
| CA-15.4 | Descuento del 10 % con aritmética entera (por 9 y cociente por 10), aplicado a toda la lista; muestra que la suma de los precios rebajados puede diferir del total rebajado por el redondeo. La idea vale en Scheme: `map` del descuento sobre una lista de centavos y comparar con el total | redondeo con enteros | ejercicio | 2 | puro; **Java**, **mutación**, **E/S** (opción del menú) | CS2500-F14-Ex2-5c [?] | I 3.5 | 20, p. 599 |
| CA-ej-puzzle-applet | Rompecabezas de 15 fichas como applet: botones, oyentes de acciones, interfaces, disposición en grilla; desplazar fichas en fila o columna; por qué mezclar las etiquetas al azar puede dar configuraciones sin solución (caso 2×2) | interfaz gráfica por eventos | ejemplo | 2 | **Java**, **gráficos** (GUI), **mutación** | — | fuera: interfaces gráficas | 20, p. 601 |
| CA-15.5 | Explicar por qué el desplazamiento es correcto cuando se toca la ficha vacía y por qué no se ejecutan los dos bucles | bucles de cero vueltas | pregunta | 2 | **Java** | — | fuera: Java | 20, p. 609 |
| CA-15.6 | Principio de igualdad (lo igual por coincidencia se duplica, lo igual por necesidad se comparte): hallar casos que lo cumplen y uno que no, y corregirlo. En el curso, sobre el código propio | cuándo abstraer | pregunta | 2 | puro | — | I 5.2 | 20, p. 613 |
| CA-15.7 | Comparar los riesgos de compartir lo que coincide por casualidad y de duplicar lo que debe ser igual | cuándo abstraer | pregunta | 2 | puro | — | I 5.2 | 20, p. 614 |
| CA-15.8 | Botón «Randomize» con su oyente | interfaz gráfica | ejercicio | 1 | **Java**, **gráficos** (GUI) | — | fuera: interfaces gráficas | 20, p. 615 |
| CA-15.9 | Variante: grilla de monedas donde tocar una da vuelta ella y sus cuatro vecinas. La lógica (parte d) es independiente del lenguaje: en la Parte I, `volteado` devuelve un tablero nuevo (lista de listas de símbolos) | grilla de monedas | ejercicio | 2 | puro; **Java**, **gráficos** (tablero como lista de listas) | — | I 3.5 | 20, p. 616 |
| CA-ej-poltergeist-threads | Un hilo que mueve fichas al azar: carreras entre hilos, el invariante de representación como unidad indivisible (`synchronized`), interbloqueo (recuadro), espera activa frente a `wait`/`notify` y la carrera entre comprobar y esperar | concurrencia con hilos | ejemplo | 3 | **Java**, **mutación**, **`random`** | L22-ej5 [?], L22-ej12 [?] | fuera: concurrencia con hilos | 20, p. 616 |
| CA-15.10 | Agregar el botón que lanza el hilo y probarlo | hilos | actividad | 1 | **Java**, **gráficos** (GUI) | — | fuera: concurrencia con hilos | 20, p. 620 |
| CA-15.11 | Explicar cómo dos hilos pueden dejar dos fichas vacías, o dos con el mismo número | condiciones de carrera | pregunta | 2 | **Java**, **mutación** | L22-ej5 [?], 61A-H10.6 [?] | fuera: concurrencia con hilos | 20, p. 621 |
| CA-15.12 | Por qué la lista de artículos nunca entrega una celda vacía con un solo hilo, por qué el razonamiento falla con varios y qué hacer | invariantes y concurrencia | pregunta | 2 | **Java**, **mutación** | — | fuera: concurrencia con hilos | 20, p. 624 |
| CA-15.13 | Terminar el hilo pidiéndoselo con una bandera en lugar de matarlo, aun si está dormido esperando | terminación de hilos | ejercicio | 3 | **Java**, **mutación** | — | fuera: concurrencia con hilos | 20, p. 632 |
| CA-ej-compound-interest | Applet que simula interés compuesto año por año en un hilo; su invariante (monto = inicial por multiplicador a la potencia del año, una línea por año) y el plan para reproducir y corregir una carrera reportada por clientes | depuración de carreras | ejemplo | 3 | **Java**, **gráficos** (GUI), **mutación** | — | fuera: concurrencia con hilos | 20, p. 632 |
| CA-15.14 | Explicar, sin concurrencia, cómo cada método del simulador preserva su invariante | invariante de clase | pregunta | 2 | **Java**, **mutación** | — | fuera: Java | 20, p. 637 |
| CA-15.15 | Describir tres carreras distintas entre el año simulado y los cambios del usuario, con el orden de los eventos y lo que se ve | condiciones de carrera | pregunta | 3 | **Java**, **mutación** | — | fuera: concurrencia con hilos | 20, p. 637 |
| CA-15.16 | Provocar esas carreras con pausas (`Thread.sleep`) que agrandan la ventana | reproducir carreras | ejercicio | 2 | **Java**, **mutación** | — | fuera: concurrencia con hilos | 20, p. 637 |
| CA-15.17 | Agregar `synchronized` donde corresponde y comprobar que desaparecen, aun con las pausas | exclusión mutua | ejercicio | 2 | **Java**, **mutación** | — | fuera: concurrencia con hilos | 20, p. 637 |
| CA-15.18 | Campo para un aporte anual que el simulador suma cada año | interfaz gráfica | ejercicio | 2 | **Java**, **gráficos** (GUI), **mutación** | — | fuera: interfaces gráficas | 20, p. 639 |
| CA-15.19 | Precondición y descripción «desde afuera» de un método misterioso (devuelve el artículo más caro, el primero si empatan) y tres usos posibles. En la Parte I, el mismo cálculo en Scheme como reducción de una lista no vacía | máximo de una colección | pregunta | 1 | puro; **Java** (reescribir en Scheme) | PDR-RES-006 [?], COMP210-S03-HW4-6 [?] | I 3.4 | 20, p. 640 |
| CA-15.20 | Achicar el arreglo de la lista de Java cuando queda a un tercio, sin bajar de 10 (como 14.18) | vector que se achica | ejercicio | 2 | **Java**, **mutación** | — | fuera: Java | 20, p. 640 |

## 4. Enfoque didáctico

Cómo enseña el libro, en redacción propia, y dónde conviene usar cada rasgo en el curso. Cada
apartado termina con lo que hay que evitar y con la comparación con *The Little Schemer*
([little-schemer.md](little-schemer.md), sección 4). Los dos libros parten de la recursión, pero
por caminos opuestos: *The Little Schemer* la hace descubrir con preguntas sobre listas, sin
nombrar la inducción; *Concrete Abstractions* la presenta con números, la justifica con una prueba
por inducción y la mide.

### 4.1 Primero los procedimientos, después los datos

Los capítulos 1 a 5 trabajan solo con números (y con imágenes en los ejemplos de colchas). Los
pares llegan en el capítulo 6 y las listas en el 7. El primer paso de abstracción es procedimental:
una cuenta escrita dos veces con distintos números (el precio con impuesto) pide una `lambda`, que
después recibe un nombre. Cada capítulo agrega una forma de proceso (recursivo, iterativo, en
árbol) o un nivel de abstracción (procedimientos como argumentos y como resultados) antes de tocar
una estructura de datos.

- **En el curso.** El orden del curso es otro: Fixnum Days pide listas desde la primera semana
  (1.3), y la Parte I recorre listas desde el capítulo 3. Del libro se toma el **motivo** de la
  abstracción, no el orden. En la lectura del capítulo 1, el paso de la cuenta repetida a la
  `lambda` (`CA-ej-precio-con-impuesto`) puede abrir 1.5 en un párrafo. En 1.8, las recursiones
  sobre números (cifras, sumas entre cotas, potencias) preparan la recursión sobre listas, con el
  mismo diseño en cuatro pasos. En 2.5 («Definir funciones»), la cuenta repetida es el ejemplo de
  por qué se define una función.
- **Evitar.** Postergar las listas hasta después del orden superior. Las imágenes como único dato
  no numérico: el curso no tiene primitivas gráficas y una imagen de texto no es lo mismo.
- **Frente a *The Little Schemer*.** El otro libro empieza al revés, por las listas de átomos, y
  deja los números para el capítulo 4. El curso mezcla los dos: listas en 1.3 y 1.8 por Fixnum
  Days, y recursión numérica en 1.8 por este libro.

### 4.2 Recursión e inducción, juntas

El capítulo 2 presenta la recursión con una actividad: una fila de personas arma una cadena de
eslabones de papel, y cada una pide a la siguiente una cadena un eslabón más corta. Después da el
factorial preguntando qué multiplicación conviene dejar para el final, y enseña a **pensar en una
sola capa**: suponer que la llamada sobre el argumento más chico ya funciona y decidir solo qué
hacer con su resultado. Esa suposición se justifica en seguida con una prueba por inducción sobre
los naturales, y el texto alterna código y prueba en el resto del libro (8 demostraciones solo en
ese capítulo, 22 en total). La no terminación aparece como un error de diseño concreto: una
versión que recurre sobre n + 1 se aleja del caso base.

- **En el curso.** La cadena de papel cabe en 1.8 como `::: actividad` breve antes del factorial
  (`CA-ej-cadena-de-papel`). «Pensar en una capa» es la frase que justifica el paso 3 del diseño en
  cuatro pasos (el resultado sobre la cola) y debe aparecer, con palabras propias, en
  `1-8-suma-hasta` y en las soluciones guiadas. La prueba se pospone: en el capítulo 1 basta decir
  que la confianza en la llamada recursiva tiene una justificación, que llega en 6.8; allí entran
  las demostraciones del libro (`CA-2.2`, `CA-2.16`, `CA-2.18`–`CA-2.22`, `CA-3.4`, `CA-4.2`), con
  datos propios. En 2.6 y 2.7, las trazas por sustitución y las ecuaciones de los pares.
- **Evitar.** Probar por inducción en la primera semana: frena la lectura de una sentada. Usar
  `error` para la precondición (el libro lo hace): en la Parte I la precondición va en el contrato.
- **Frente a *The Little Schemer*.** Allí la recursión se aprende por repetición y por mandamientos
  («pregunta siempre `null?`», «recurre sobre el `cdr`»), sin prueba. Aquí la regla es una sola
  (una capa y un argumento que se achica) y la prueba es la garantía. Los mandamientos sirven para
  la forma del código; la inducción, para saber por qué funciona. El curso puede escribir sus
  «Reglas de la recursión» con los mandamientos y justificar el paso recursivo con la capa.

### 4.3 La iteración, otra forma de proceso

El capítulo 3 separa el procedimiento del **proceso** que genera: un mismo factorial produce un
proceso recursivo (que guarda trabajo pendiente) o uno iterativo (que lleva el resultado parcial en
un parámetro). La cadena de papel se arma otra vez, ahora pasando la cadena de mano en mano. Cada
versión iterativa trae su **invariante**, primero como comentario y después como enunciado que se
prueba. Las aplicaciones (números perfectos, la razón áurea por aproximaciones, el problema de
Josefo simulado) son problemas en los que la iteración es natural.

- **En el curso.** 1.8 ya tiene `1-8-factorial-iterativo`: la segunda cadena de papel puede ilustrar
  allí la diferencia, en un párrafo. El resto va a 3.7 (rendimiento, acumuladores y procesos), con
  el invariante escrito como comentario del acumulador, que es lo que pide el formato de
  `FRSF-fos-cola-ej`. Josefo, los números perfectos y la razón áurea dan ejercicios de 3.7 con datos
  propios; las pruebas de invariantes (`CA-3.4`, `CA-3.5`, `CA-3.19`), 6.8.
- **Evitar.** Medir tiempos o pedir «comparar empíricamente»: se cuentan pasos devolviéndolos como
  valor. Presentar la iteración como un ciclo: es una recursión de cola, sin `do`.
- **Frente a *The Little Schemer*.** El otro libro no tiene recursión de cola ni acumuladores: sus
  colectores son la única forma de llevar un resultado parcial, y van a 5.8 y a la Parte IV. Este
  libro es la fuente principal de 3.7 junto con SICP 1.2.

### 4.4 Órdenes de crecimiento con objetos en la mano

El capítulo 4 empieza con una actividad: ordenar a mano mazos de cartas numeradas de distintos
tamaños y anotar cuánto se tarda. De ahí pasa a contar operaciones y a la notación Θ, y la aplica a
un problema con interés propio: las firmas digitales, que necesitan potencias modulares de números
enormes. La potencia modular aparece en cinco versiones, cada una más rápida, y la recursión en
árbol (los fractales, las combinaciones) muestra el crecimiento exponencial. El capítulo 12 vuelve
sobre lo mismo: si el árbol de llamadas tiene una hoja por cada unidad del resultado, el costo es
al menos el resultado; muchas llamadas con pocos argumentos distintos señalan que conviene una
tabla.

- **En el curso.** 3.7 es el lugar: la actividad de las cartas, contar pasos, y la potencia en sus
  versiones lineal, logarítmica e iterativa. La notación Θ, como mucho mencionada: la Parte I cuenta
  pasos con una función que los devuelve. La señal de «mucho cómputo, poca variedad» se enuncia al
  contar las llamadas de Fibonacci (`1-8-03`) y del binomial, aunque las tablas queden para II y III.
  Las firmas digitales sirven de motivación en un párrafo, sin criptografía.
- **Evitar.** Las tablas de segundos y los cronómetros (no son R5RS y dependen del equipo). Los
  fractales dibujados: si se usan, devuelven la lista de segmentos.
- **Frente a *The Little Schemer*.** No hay costo en el otro libro. Los dos coinciden en una idea:
  escribir primero la versión obvia y después mejorarla.

### 4.5 Abstracción de datos desde la interfaz

El capítulo 6 diseña el estado de un juego (Nim) por lo que los jugadores preguntan y piden: el
programa entero se escribe con un constructor y dos selectores antes de elegir cómo se guarda el
estado. Después da **cuatro representaciones** intercambiables (un número de dos cifras, 2ⁿ·3ᵐ, una
función, un par) y las compara. El principio que el capítulo formula es que un dato es lo que su
comportamiento dice que es. Los capítulos 8, 9 y 13 extienden la idea: árboles detrás de
constructores, representaciones múltiples con etiquetas de tipo, e **invariantes de
representación** que el constructor establece y cada operación conserva. Un recuadro muestra el
error de pasar los argumentos al revés cuando dos tipos comparten representación.

- **En el curso.** 4.1 (registros y variantes) toma el orden interfaz → representación y las
  cuatro representaciones del estado de Nim, con un juego propio de reglas parecidas; el recuadro
  de tipos motiva los contratos de 2.8 y el recuadro Haskell/ML de tipos definidos por el usuario.
  La representación como función se retoma en 6.6. El invariante de representación se enuncia en
  4.1 y 4.3 (un ABB que guarda su tamaño, una caja que guarda su peso) y se prueba en 6.8. En el
  proyecto I 8, los registros de la base se manejan solo por selectores.
- **Evitar.** Selectores que se llaman `car` y `cdr` (el libro mismo lo critica): se nombran por lo
  que devuelven. Las versiones con mutación del capítulo 13 en la Parte I: allí se escribe la
  versión que devuelve un dato nuevo.
- **Frente a *The Little Schemer*.** El otro libro cambia de representación una vez (los números
  como listas, sus «sombras») y lo dice en una ley; este libro lo convierte en método. Las dos
  ideas juntas dan la sección 4.1: una representación, una ley que la sostiene, y otra
  representación que la cumple.

### 4.6 Ejercicios, problemas de repaso y recuadros

El prefacio considera los ejercicios parte del texto: muchos introducen una variante que la sección
siguiente usa, y el texto los cita por número. Cada capítulo cierra con problemas de repaso
numerados en la misma serie. Hay preguntas sin código («describir qué calcula, no cómo», «decir
cuál de las representaciones conviene»), actividades con objetos y pedidos de redacción. Los
recuadros cuentan historia y ética: el origen de `car` y `cdr` en el IBM 704, el problema de la
detención, la privacidad de las bases de datos cruzadas, la habitación china de Searle, el
Therac-25.

- **En el curso.** Los ejercicios encadenados son el formato de las prácticas: una serie
  `practica-N-M.md` puede seguir la cadena del libro (contar la cifra 6, después una cifra dada,
  después las impares) con datos propios. «Describir qué calcula, no cómo» es un Formato 3 o una
  pregunta de la solución guiada. Los recuadros caben como notas al margen, redactadas de nuevo y
  breves: la detención en la Parte III, la privacidad en el proyecto I 8. Las preguntas de
  redacción no son verificables: van a la solución como discusión, no como ejercicio.
- **Evitar.** Ejercicios que solo se entienden con el texto del libro al lado (citan un
  procedimiento por número): cada ejercicio del curso es autocontenido. Recuadros largos en el
  capítulo 1.
- **Frente a *The Little Schemer*.** Allí no hay ejercicios separados: los marcos son los
  ejercicios. Los dos libros se complementan en las prácticas: series cortas de predicción
  (*The Little Schemer*) y cadenas de ejercicios que crecen (*Concrete Abstractions*).

### 4.7 Lo concreto: colchas, cadenas, cartas y juegos

Cada idea abstracta llega con un objeto: colchas cosidas con dos bloques básicos que se giran y se
apilan (capítulos 1 a 3), la cadena de papel (2 y 3), las cartas numeradas (4), la barra de
chocolate envenenada y el juego de Nim (6), un sendero cubierto de baldosas (12), una persona que
lleva el estado del juego para dos jugadores (6), tarjetas para simular una pila (13). Cada
capítulo termina con una aplicación reconocible: firmas digitales, números que se verifican solos
(códigos de barras, giros), consultas sobre una base de películas, una guía telefónica por
dígitos, un evaluador de Scheme, el formateo de párrafos, un juego de aventuras.

- **En el curso.** Las actividades con objetos sirven tal cual en clase y caben como `::: actividad`
  en el texto: la cadena de papel en 1.8, las cartas en 3.7, el guardián del juego en 4.1, las
  tarjetas de la pila en el proyecto I 10. Las colchas pasan a imágenes de texto (listas de cadenas,
  con las dos primitivas escritas en el bloque) y van a 5.5, donde girar y apilar son composición
  de funciones. Las aplicaciones dan proyectos: la base de películas al I 8 con datos propios, la
  guía telefónica a 4.4, el evaluador al I 10, el formateo de párrafos a 5.9, los números
  autoverificables a 5.3.
- **Evitar.** Copiar los datos de las aplicaciones (películas reales, códigos de Estados Unidos, la
  canción navideña): se reemplazan. Las colchas en el capítulo 1: sin primitivas gráficas el
  ejemplo pierde su gracia y frena la lectura.
- **Frente a *The Little Schemer*.** Los datos del otro libro son comida y bromas, elegidos para
  que el error se vea; los de este son problemas con uso real. El curso usa los primeros para los
  ejercicios cortos y los segundos para los ejemplos que cierran una sección y para los proyectos.

### 4.8 Resumen: rasgo y lugar

| rasgo | lugar en el curso | se combina con *The Little Schemer* |
|---|---|---|
| Cuenta repetida → `lambda` | Párrafo de 1.5; ejemplo de 2.5 | — |
| Cadena de papel | `::: actividad` en 1.8; versión iterativa en `1-8-factorial-iterativo` | Antes de `lat?` y de los primeros mandamientos |
| Pensar en una capa | Paso 3 del diseño (1.8); soluciones guiadas | Mandamientos para la forma, capa para el porqué |
| Prueba por inducción | 6.8, con las demostraciones del libro; 2.6 y 2.7 para trazas y ecuaciones | La medida de terminación de `align` |
| Proceso iterativo e invariante | 3.7; comentario del acumulador | Colectores en 5.8 como tercera forma |
| Contar pasos, Θ | 3.7, contando como valor devuelto | — |
| Interfaz antes que representación | 4.1, 2.8, proyecto I 8 | Las «sombras» de los números |
| Invariante de representación | 4.1, 4.3, 6.8 | — |
| Ejercicios encadenados | Prácticas `practica-N-M.md` | Series de predicción (Formato 2) |
| Recuadros de historia y ética | Notas al margen; I 8 y Parte III | — |
| Objetos y aplicaciones | Actividades en 1.8, 3.7, 4.1; proyectos I 8 e I 10; 5.5 para colchas | Comida para ejercicios cortos |

## 5. Qué tomar

### Los mejores ítems, por capítulo del curso

- **Capítulo 1.** La cadena de papel, «pensar en una capa» y la recursión sobre cifras
  (`CA-ej-cantidad-de-cifras`, `CA-2.9`–`CA-2.12`) para 1.8; la cuenta repetida que pide una
  `lambda` para 1.5; el impuesto con umbral y su versión marginal para 1.6. La tabla de la sección
  siguiente lo detalla.
- **Capítulo 2.** Las trazas por sustitución del impuesto (`CA-ej-impuesto-con-umbral`, `CA-1.16`)
  para 2.6; las ecuaciones de los pares y las variantes de 2.6 del libro (`CA-2.6`) para 2.7; el
  recuadro de chequeo de tipos y los contratos del estado de Nim para 2.8.
- **Capítulo 3.** Toda la iteración de los capítulos 3 y 4 para 3.7 (60 filas): factorial y
  potencia iterativos con invariante, Josefo, números perfectos, razón áurea, la potencia modular
  en cinco versiones, las cartas. De las listas, el barajado perfecto como ejemplo de 3.2–3.6 y la
  reversa con su costo (`CA-ej-reverse-add-to-end`, `CA-ej-reverse-onto`) para 3.7.
- **Capítulo 4.** El estado de Nim en cuatro representaciones (4.1); los ABB con su costo, su
  construcción equilibrada y el recorrido con parámetro «sobre» (4.2, 4.3); la guía telefónica como
  árbol de ocho hijos (4.4); los árboles de expresión con tabla de operadores, que se funden con
  `ML-5-ej7` y `ML-5-ej8` (4.6).
- **Capítulo 5.** Procedimientos que fabrican procedimientos y números autoverificables (5.3);
  `juntar-copias` y las cifras que cumplen un predicado como abstracción funcional (5.2);
  estrategias de juego como funciones y secuencias por paso de mensajes sin estado (5.1); colchas
  como imágenes de texto (5.5); la versión repetida (5.8); el formateo de párrafos y la distancia de
  edición como búsqueda (5.9).
- **Capítulo 6.** Las demostraciones de los capítulos 2, 3, 4, 7 y 8 (6.8, 19 filas); los
  conjuntos como predicados, fundidos con `ML-7-ej1`; `sequence-map` diferido (6.2).
- **Proyectos.** I 8: el sistema de consultas sobre películas, con datos propios (21 filas del
  capítulo 7) y los diccionarios con extractor de clave y comparador de tres vías (capítulo 13).
  I 10: el evaluador de Micro-Scheme por sustitución, el análisis guiado por la gramática y el
  evaluador por desplazamiento y reducción (42 filas).
- **Partes II y III.** La programación dinámica y los vectores mutables a II; la memoización, las
  pilas y colas con estado, los objetos y el juego de aventuras (que se funde con `MITP-ps6-1` y
  `61A-P3.1`) a III; el problema de la detención (con `TLS-will-stop?`) también a III.

### Propuestas para el capítulo 1

Las secciones 1.1 a 1.7 ya están escritas; 1.8 y 1.9 no. Todo va a las prácticas
(`practica-1-M.md`), salvo lo marcado «texto». Las propuestas no tocan los archivos del curso: las
decide el autor. «Fusionar» quiere decir que el ítem del curso suma la fuente `CA-…` y, si se
indica, una variante.

| ítem CA | sección | propuesta | ítem del curso | motivo |
|---|---|---|---|---|
| CA-ej-diccionario | 1.1 | Agregar (texto, opcional) | junto a 1-1-valores-y-nombres | Un párrafo: un proceso de cómputo descrito sin computadora. No debe frenar la lectura |
| CA-1.1 | 1.1 | Fusionar | 1-1-01 | Misma predicción de expresiones anidadas; suma la escritura con sangría |
| CA-1.13 | 1.1 | Agregar | — | Formato 16: una expresión con solo cifras sueltas que valga un número dado. Nada parecido en 1.1 |
| CA-ej-simbolos-equal | 1.2 | Fusionar | 1-2-simbolos | `equal?` para símbolos y `=` solo para números |
| CA-ej-cajas-punteros-pares | 1.3 | Fusionar (texto) | 1-3-pares, 1-3-11 | Dos definiciones que comparten un par; dibujado con la convención del curso |
| CA-ej-nim-pares | 1.3 | Fusionar en parte | 1-3-02 | Solo las dos ecuaciones de `car` y `cdr` sobre `cons`; el estado de Nim va a 4.1 |
| CA-14.4 | 1.3 | Postergar | — | Formatear centavos como texto usa `quotient`, `remainder` y cadenas: cabe en 1.5 junto a 1-5-14–1-5-17 o en 3.5 |
| CA-ej-list-quote | 1.4 | Fusionar (texto) | 1-4-quote | Lo que se imprime no es la expresión que construye la lista |
| CA-7.1 | 1.4 | Fusionar | 1-4-03 | `(list + 2 3)`: el procedimiento frente al símbolo |
| CA-10.1 | 1.4 | Fusionar | 1-4-06 | Distinguir palabras clave de nombres; como clasificación (Formato 3), sin escribir el predicado |
| CA-10.6 | 1.4 | Fusionar | 1-4-04 | Más casos de expresiones mal formadas (`if` de más ramas, `lambda` sin parámetros) |
| CA-ej-precio-con-impuesto | 1.5 | Fusionar (texto) | 1-5-lambda | La cuenta repetida como motivo de la `lambda` (sección 4.1) |
| CA-ej-volumen-arca | 1.5 | Fusionar (texto) | 1-5-define | `define` de un valor antes que de un procedimiento |
| CA-ej-volumen-cilindro | 1.5 | Fusionar (texto) | 1-5-cuadrado, 1-5-referencias-hacia-adelante | El orden de las definiciones no importa |
| CA-1.2 | 1.5 | Fusionar | 1-5-08 | Nombrar un procedimiento y aplicarlo dos veces |
| CA-1.14 | 1.5 | Fusionar | 1-5-08 | El promedio de dos números, como una definición más |
| CA-1.3 | 1.5 | Fusionar | 1-5-33 | Un alias y una redefinición; la redefinición va en otro bloque (**redefinición**) |
| CA-1.4 | 1.5 | Fusionar | 1-5-02 | Otro conversor de dos parámetros, con `round` |
| CA-6.26 | 1.5 | Fusionar | 1-5-03 | Distancia entre dos puntos, solo con selectores |
| CA-ej-apply-builtin | 1.5 | Fusionar (texto) | 1-5-apply | Mismos usos de `apply` |
| CA-ej-symbol-append | 1.5 | Fusionar | 1-5-aridad-variable | Un variádico real con `apply` y conversiones entre símbolos y cadenas |
| CA-10.14 | 1.5 | Fusionar | 1-5-06 | `(lambda x x)` se comporta como `list` |
| CA-10.19 | 1.5 | Fusionar | 1-5-06 | Lista de parámetros con punto |
| CA-ej-impuesto-con-umbral | 1.6 | Fusionar (texto) | 1-6-if | Solo se evalúa una rama: traza por sustitución |
| CA-1.5 | 1.6 | Fusionar | 1-6-impuesto-por-tramos | La tasa marginal y el salto injusto en el borde |
| CA-1.6 | 1.6 | Fusionar | 1-6-20 | Otro caso con umbral, con datos propios |
| CA-1.7 | 1.6 | Fusionar | 1-6-07 | Ya cita la misma idea (`ST98-PS1-T3`); suma «qué calcula, no cómo» |
| CA-1.12 | 1.5 | Fusionar | 1-5-09 | Argumentos que dan un valor pedido, con `if` y `even?` |
| CA-1.15 | 1.6 | Fusionar | 1-6-09 | Completar una condición para no dividir por cero |
| CA-8.21 | 1.6 | Fusionar | 1-6-case | La letra y su dígito del teclado: un `case` con listas de datos |
| CA-ej-factorial-product-let | 1.7 | Mover a 1.8 (texto) | 1-8-factorial-iterativo | La llamada de cola pasa los valores nuevos a la vez; con `let*` el orden importa. Necesita el acumulador, que llega en 1.8 |
| CA-ej-cadena-de-papel | 1.8 | Agregar (texto) | antes de 1-8-factorial | `::: actividad` de la cadena de papel; abre la recursión con un objeto |
| CA-ej-factorial | 1.8 | Fusionar (texto) | 1-8-factorial | Qué multiplicación dejar para el final |
| CA-ej-pensar-en-una-capa | 1.8 | Fusionar (texto) | 1-8-suma-hasta | «Pensar en una capa» como el paso 3 del diseño |
| CA-ej-suma-de-los-primeros | 1.8 | Fusionar (texto) | 1-8-suma-hasta | Caso base 0, la suma vacía, frente a 1 |
| CA-ej-cuadrado-que-no-termina | 1.8 | Fusionar (texto) | 1-8-sin-caso-base | Segunda forma de no terminar: el argumento se aleja del caso base; puede sumar un caso a 1-8-15 con `no-termina` |
| CA-2.1 | 1.8 | Fusionar | 1-8-09 | Misma potencia natural; suma la pregunta de por qué termina |
| CA-2.4 | 1.8 | Agregar | — | Formato 8: completar un cuadrado que usa el de la mitad si el número es par |
| CA-ej-cociente-por-restas | 1.8 | Fusionar | 1-8-28 | Mismo problema; suma la extensión a negativos |
| CA-2.5 | 1.8 | Fusionar | 1-8-05 | El producto con sumas, con negativos |
| CA-ej-suma-entre, CA-2.7, CA-2.8 | 1.8 | Fusionar | 1-8-10 | Sumas entre cotas, bajando una o subiendo la otra; de cuadrados, de cubos, de potencias |
| CA-ej-cantidad-de-cifras | 1.8 | Fusionar | 1-8-06 | Mismo problema; suma los negativos con `cond` |
| CA-2.9, CA-2.10, CA-2.11 | 1.8 | Agregar | junto a 1-8-06, 1-8-07, 1-8-32 | Una serie que crece: cuántas veces una cifra fija, una cifra dada, las impares, la suma de las cifras |
| CA-2.12, CA-6.7 | 1.8 | Agregar | junto a 1-8-18 | El exponente de 2, generalizado después a cualquier base; un solo ítem en dos partes |
| CA-2.17 | 1.8 | Agregar | — | Una suma de sumas, con datos propios en lugar de la canción |
| CA-ej-length-sum-listas | 1.8 | Fusionar (texto) | 1-8-suma-de-una-lista, 1-8-02 | El paralelo con el factorial: el mismo molde sobre una lista |
| CA-ej-map-builtin | 1.8 | Fusionar (texto) | 1-8-map | `map` sobre una lista de tamaños |
| CA-7.7 | 1.8 | Fusionar | 1-8-k-esimo | Contar desde 0 (`list-ref`) frente a desde 1 (L-99 P03) |
| CA-7.10 | 1.8 | Agregar | — | La lista sin sus primeros n: `list-tail`, primera recursión sobre dos argumentos |
| CA-7.13 | 1.8 | Fusionar | 1-8-12, 1-8-24 | Más casos de `map`; los n sietes son las k copias |
| CA-11.14 | 1.8 | Fusionar | 1-8-14 | El mayor de un vector por índices, solo lectura |
| CA-12.3 | 1.8 | Fusionar | 1-8-03 | El sendero de baldosas como motivo de Fibonacci; un valor para predecir |
| CA-ej-factorial-iterativo, CA-ej-cadena-iterativa | 1.8 | Fusionar (texto) | 1-8-factorial-iterativo | La segunda cadena de papel muestra el otro proceso; los invariantes, en 3.7 |
| CA-3.1, CA-3.2, CA-7.50 | 1.8 | Postergar | — | Versiones iterativas con invariante: 3.7 |
| CA-ej-walk-count, CA-ej-choose-recursivo, CA-12.29 | 1.8 | Postergar | — | Recursión en árbol con su costo: 3.7. 1-8-03 ya da la forma |
| CA-ej-colchas, CA-1.8–CA-1.10, CA-2.13–CA-2.15, CA-2.23 | 1.8 | Postergar | — | Sin primitivas gráficas; como imágenes de texto, en 5.5 |
| CA-1.16 | 1.5 | Postergar | — | Diagrama de evaluación por sustitución: 2.6 |
| CA-1.11 | 1.5 | Omitir | — | Dibujar triángulos; no hay forma pura que conserve la idea |
| CA-9.6, CA-6.16, CA-6.17 | 1.9 | Omitir en 1.9 | — | El libro no tiene `delay`/`force`; su único diferido es `sequence-map` (6.2) y el azar de las estrategias de Nim usa `aleatorio` en 5.1 |

### Cambios que este relevamiento sugiere en otros archivos

No se hicieron: los decide el autor.

- [bibliografia.md](../bibliografia.md): agregar *Concrete Abstractions* como fuente de 3.7 (procesos
  e invariantes), 4.1 (representaciones) y 6.8 (inducción), y la página gratuita de los autores
  como lectura recomendada.
- [parte-1.md](../parte-1.md), «Soluciones guiadas»: «pensar en una capa» como justificación del
  paso 3 del diseño.
- `plan/catalogo-parte-1/capitulo-01.md`: las fusiones y altas de la tabla anterior.
- Los catálogos de los capítulos 1 a 6 y de los proyectos deberán asignar cada `CA-…` ubicado en la
  Parte I a un ítem del curso, como exige `make catalogo`.

## 6. Cifras

### Filas por capítulo del libro

| Capítulo | Ejercicios | Ejemplos | Filas | Parte I | II | III | Fuera |
|---|---|---|---|---|---|---|---|
| 1. Computer Science and Programming | 16 | 6 | 22 | 21 | 0 | 0 | 1 |
| 2. Recursion and Induction | 23 | 9 | 32 | 32 | 0 | 0 | 0 |
| 3. Iteration and Invariants | 20 | 8 | 28 | 28 | 0 | 0 | 0 |
| 4. Orders of Growth and Tree Recursion | 20 | 5 | 25 | 20 | 5 | 0 | 0 |
| 5. Higher-Order Procedures | 24 | 6 | 30 | 28 | 0 | 2 | 0 |
| 6. Compound Data and Data Abstraction | 26 | 14 | 40 | 40 | 0 | 0 | 0 |
| 7. Lists | 52 | 17 | 69 | 69 | 0 | 0 | 0 |
| 8. Trees | 32 | 9 | 41 | 40 | 1 | 0 | 0 |
| 9. Generic Operations | 23 | 8 | 31 | 23 | 1 | 7 | 0 |
| 10. Implementing Programming Languages | 38 | 9 | 47 | 46 | 1 | 0 | 0 |
| 11. Computers with Memory | 28 | 9 | 37 | 2 | 8 | 0 | 27 |
| 12. Dynamic Programming | 34 | 14 | 48 | 20 | 16 | 12 | 0 |
| 13. Object-based Abstractions | 35 | 9 | 44 | 26 | 0 | 18 | 0 |
| 14. Object-oriented Programming | 43 | 6 | 49 | 5 | 0 | 44 | 0 |
| 15. Java, Applets, and Concurrency | 20 | 5 | 25 | 6 | 0 | 0 | 19 |
| **Total** | **434** | **134** | **568** | **406** | **32** | **83** | **47** |

«Ejemplos» cuenta las filas `CA-ej-…`. Ninguna fila va a la Parte IV: las continuaciones solo
aparecen como idea (el registro de continuación de SLIM, la búsqueda que recibe qué hacer si
encuentra y si no). Por tipo: 314 ejercicios, 130 ejemplos, 87 preguntas, 22 demostraciones y 15
actividades. Dificultad: 249 filas de (1), 264 de (2) y 55 de (3).

### Filas por sección del curso

Solo las secciones con alguna fila.

| Ubicación | Filas |
|---|---|
| I 1.1 El intérprete | 3 |
| I 1.2 Datos simples | 1 |
| I 1.3 Datos compuestos | 2 |
| I 1.4 Formas | 4 |
| I 1.5 Procedimientos | 13 |
| I 1.6 Condicionales | 6 |
| I 1.8 Primera recursión | 29 |
| I 2.1 Expresiones y sentencias | 1 |
| I 2.6 El modelo de sustitución | 1 |
| I 2.7 Razonamiento ecuacional | 3 |
| I 2.8 Contratos | 7 |
| I 3.1 Listas como secuencias | 1 |
| I 3.2 Seleccionar elementos | 2 |
| I 3.3 Concatenar | 3 |
| I 3.4 Reducir | 2 |
| I 3.5 Transformar y filtrar elemento a elemento | 7 |
| I 3.6 Generar, comparar y ordenar | 6 |
| I 3.7 Recursión de cola y acumuladores | 27 |
| I 3.8 Conjuntos finitos | 1 |
| I 3.9 Funciones finitas | 1 |
| I 3.10 Cuánto cuesta un proceso | 32 |
| I 4.1 Registros y variantes | 28 |
| I 4.2 Árboles binarios | 8 |
| I 4.3 Árboles binarios de búsqueda | 16 |
| I 4.4 Árboles n-arios | 10 |
| I 4.6 Expresiones aritméticas | 10 |
| I 5.1 Funciones como valores | 21 |
| I 5.2 Abstracción funcional | 11 |
| I 5.3 Secciones y currificación | 14 |
| I 5.4 Filtrar | 2 |
| I 5.5 Componer y construir | 19 |
| I 5.6 Reducir y acumular | 1 |
| I 5.7 Funciones constantes | 12 |
| I 5.8 Funcionales recursivos | 3 |
| I 5.9 Búsqueda | 5 |
| I 6.1 Orden de evaluación | 1 |
| I 6.2 Evaluación diferida | 1 |
| I 6.3 Flujos | 1 |
| I 6.5 Reducción y formas normales | 2 |
| I 6.7 Recursión sin nombres | 1 |
| I 6.8 Prueba por inducción | 20 |
| I 8 Proyecto: base de datos | 26 |
| I 10 Proyecto: evaluador de expresiones | 34 |
| **Parte I** | **398** |
| II | 32 |
| III | 91 |
| Fuera | 47 |
| **Total** | **568** |

Parte I por capítulo del curso: cap. 1, 58; cap. 2, 12; cap. 3, 82; cap. 4, 76; cap. 5, 85; cap. 6,
25; proyecto 8, 26; proyecto 10, 34 (ocho filas de la salida explicativa de Mini-Scheme pasaron a la
Parte III el 15/12/2026). Ninguna fila va a los proyectos 7 (rutas) ni 9 (reductor del
cálculo lambda), ni a las secciones 4.5, 4.7, 6.4 y 6.6.

### Duplicados

226 de las 568 filas remiten a otro banco, al borrador del capítulo 1 o a L-99; 66 tienen al menos
una equivalencia sin la marca `[?]`. Por fuente (una fila puede contar en varias): Berkeley, 71;
borrador del capítulo 1, 59; MIT y otros cursos, 50; cursos en castellano, 50; HtDP e Indiana, 48;
MacLennan, 35; TSPL4, 22; *The Little Schemer*, 21; L-99, 18; Fixnum Days, 6; ejercicios
resueltos, 3. Las fusiones más claras:

- factorial, potencia, producto y cociente por restas, cantidad de cifras y sumas de series con los
  ítems de 1.8 (`1-8-factorial`, `1-8-09`, `1-8-05`, `1-8-28`, `1-8-06`, `1-8-10`);
- factorial iterativo con `1-8-factorial-iterativo`, `TSPL-3.2-ej7` y `PDR-RES-005`; potencia
  modular con `61A-H3.1a`, `PY-sp22-lab10.pow` y `CS2500-S23-Lab10-mp2`;
- fabricar procedimientos con `1-7-sumador` y `PY-sp23-lab11.make-adder`; componer con `ML-6.44`;
- reversa con `ML-3-ej7`, `ML-3-ej8` y L-99 P05; palíndromo con L-99 P06; rangos con L-99 P22;
- ABB con `HtDP2e-ej-325`–`327`, `UCO-T6-ABB` y L-99 P57; árboles de expresión y posfija con
  `ML-5-ej7` y `ML-5-ej8`; conjuntos como predicados con `ML-7-ej1`;
- el evaluador por sustitución con `61A-L6.1a` y `61A-H6.6`; el factorial autoaplicado con
  `TSPL-3.2-ej1` y `TLS-9.125-9.144`; la detención con `TLS-will-stop?`;
- Fibonacci y el binomial memoizados con `61A-N9b` y `UA-T3-3`; el juego de aventuras con
  `MITP-ps6-1` y `61A-P3.1`.

### Motivos de "fuera"

| Motivo | Filas |
|---|---|
| lenguaje ensamblador SLIM | 20 |
| concurrencia con hilos | 9 |
| arquitectura de máquina (SLIM y su simulador) | 7 |
| Java | 7 |
| interfaces gráficas | 3 |
| dibujo de triángulos sin biblioteca gráfica | 1 |
| **Total** | **47** |
