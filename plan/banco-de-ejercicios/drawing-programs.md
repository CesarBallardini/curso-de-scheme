# Banco de ejercicios: Addis y Addis, *Drawing Programs*

Relevamiento completo de Tom Addis y Jan Addis, *Drawing Programs: The Theory and Practice of
Schematic Functional Programming* (Springer, 2010). Se leyeron el prefacio, los diez capítulos con
sus proyectos y los tres apéndices. Se inventarían los **ejercicios numerados** (cada «Exercise N.M»
o «Exercises N.M» agrupa varias tareas numeradas: una fila por tarea), las **preguntas de repaso**
(«Questions N.M», una fila por pregunta) y los **ejemplos trabajados** del texto y de los proyectos.

El libro enseña programación funcional con un lenguaje esquemático propio, **Clarity**: el programa
es un dibujo de cajas (funciones), rombos alargados (tipos y parámetros) y flechas, que el entorno
traduce a un lenguaje textual funcional, **Faith** (una base de datos funcional, cercana a Hope y
Miranda). Por eso interesa al curso por dos lados: el enfoque didáctico de la recursión, la
coincidencia de patrones y el orden superior, y las **convenciones de sus diagramas**, que la
sección 4.9 recoge con cuidado para sumar a los diagramas Mermaid y DOT del curso.

La fuente es la conversión local a Markdown en `libros/addis-addis-drawing-programs/` (texto de un
PDF; ignorada por git, ver `libros/README.md`). Su `README.md` enumera los defectos que afectan la
lectura: los programas son dibujos y no se reproducen (solo quedan sus epígrafes y, a veces, algún
rótulo suelto); las consultas a Clarity (`QUERY> factorial #5`) y el código Faith quedan como texto.

Convenciones:

- Las descripciones son **redacción propia**: resumen lo que se pide o se muestra, no traducen el
  enunciado. Los nombres de funciones del libro (`stringcopy`, `item_difference`, `chest_size`) se
  conservan solo para identificar el ítem. Donde el curso ya tiene un nombre en castellano (`largo`,
  `pertenece?`, `invertir`, `plegar`, `filtrar`) se usa ese.
- Los datos del libro (tallas de un catálogo comercial, nombres de personas casadas, fechas en
  formato estadounidense) no se toman: cada enunciado del curso lleva datos propios.
- La columna **página** da la página del PDF (`pdf N`), no la impresa: al PDF le faltan las páginas
  en blanco, así que la diferencia entre las dos cambia de capítulo en capítulo (14 en los capítulos
  1 a 3, 13 en el 4, 12 en el 5, 11 en el 6, 10 en el 7 a 9).
- Las ubicaciones siguen [parte-1.md](../parte-1.md) (secciones `I N.M`; los proyectos integradores
  son `I 7` a `I 10`) y las notas de las Partes II–IV de [README.md](../README.md).

## 1. El libro y su enfoque

**Estructura.** Diez capítulos y tres apéndices. Cada capítulo abre con un versículo de la primera
carta a los Corintios, alterna secciones teóricas (marcadas con una flecha hacia la sección práctica)
y prácticas (marcadas con un asterisco, para hacer frente al entorno), y cierra con ejercicios,
preguntas de repaso y un proyecto: un programa completo que se construye por etapas.

| Capítulo | Ejercicios | Preguntas | Contenido | Ubicación principal |
|---|---|---|---|---|
| 1. Why Schematic Functional Programming? | 15 | 15 | Por qué dibujar programas: los planos de ingeniería; la función como caja con entradas y una salida; composición dibujada; efecto principal y efecto lateral; primer programa; proyecto: un dado | I 1.1, I 1.4, I 2.1, I 2.3 |
| 2. Making Changes | 19 | 19 | Diseño y cambio; listas con `:` (cons), `head`, `tail`; conversiones de tipo; currificación; `map` y `filter`; proyecto: adivinar un número con recursión mutua | I 1.3, I 3.3, I 5.1, I 5.3, I 3.7 |
| 3. In Pursuit of Elegance | 32 | 14 | Semántica formal e informal; funciones por componentes (coincidencia de patrones); constructores y tipos propios; diagramas de estructura de procesos; escribir un entero con cifras; proyecto: piedra, papel o tijera | I 2.5, I 4.1, I 3.7, I 3.9 |
| 4. Mind Maps and Mechanisms | 13 | 16 | Organizar los dibujos: uniones, colores, anotaciones; leer enteros; funciones como arreglos; programas sin `if`; experimento con estudiantes; proyecto: aritmética desde los dígitos | I 3.7, I 3.9, I 1.6, I 4.1 |
| 5. Functional Thinking | 31 | 12 | Recursión de cabeza y de cola, la pila, funciones auxiliares; funciones como tablas; los diez pasos de «programar por números»; proyecto: serpientes y escaleras | I 1.8, I 3.7, I 3.9, I 3.2–I 3.6 |
| 6. Thinking Practically | 7 | 7 | Control condicional; cascadas de pruebas reemplazadas por componentes; orden superior y `@`; ciclos sin recursión (`foldr`, `until`, `map`); `lambda`; proyecto: un jugador de ta-te-ti que aprende | I 1.6, I 5.1–I 5.8 |
| 7. Side Effect Programming and Schematic Design | 5 | 7 | Funciones como datos y como relaciones; secuencias y efectos benignos y malignos; diseño emergente; búsqueda en grafos y grafos Y/O | I 2.3, I 4.7, I 8, III, IV |
| 8. Adult Things | 0 | 0 | Biblioteca completa: gráficos, diálogos, archivos, decisiones bayesianas, matrices, conjuntos; proyecto: préstamos | fuera |
| 9. Higher-Order Programming and Lower Level Activity | 0 | 0 | Manejo de funciones y constructores, redes, extensiones en C; proyecto: sudoku | I 5.9, fuera |
| 10. Programming with Uncertainty | 0 | 0 | Modelos y programas; teoría de juegos; teoría de la información; ajuste de creencias | fuera |
| Apéndices A–C | — | — | Gramática BNF de Faith, su extensión esquemática y el formato de archivo | fuera |

**Enfoque.** La tesis del prefacio y del capítulo 1 es que un programa funcional se lee mejor como
plano de ingeniería que como fórmula, siempre que el dibujo sea formal (cada dibujo se traduce a
código y se ejecuta) y no un diagrama de flujo. Cada función es una caja con una sola salida; sus
entradas llegan por flechas ordenadas en sentido horario desde la salida; una función definida por
casos tiene varios **componentes**, uno por patrón de sus argumentos, y el intérprete elige el que
mejor coincide; los tipos propios se dibujan como constructores. El libro insiste en dos «hebras» de
todo programa: la formal (lo que la máquina hace) y la informal (lo que significa para las
personas), que va en los nombres y en las anotaciones. Enseña con un entorno real que se usa desde
la primera página: casi todas las secciones prácticas son instrucciones de uso de Clarity. El
apartado 4 analiza cada rasgo y propone dónde usarlo en el curso.

### 1.1 Dialecto y portabilidad a R5RS

Faith es un lenguaje funcional tipado, con currificación, coincidencia de patrones por componentes
y orden de evaluación aplicativo, pero con efectos a mano (`print`, `putchar`, `setq`, `progN`) y
una biblioteca grande. Al pasar a la Parte I:

- **Componentes por patrón**: cada componente es una cláusula; en Scheme se escriben con `cond`
  (o `case` para constantes). Faith elige el componente que «mejor coincide» (el más específico),
  Scheme la primera cláusula verdadera: el caso general va al final.
- **Constructores**: los tipos con constructores (`Co_Ord (X r) (Y r)`, `Date d m a`) son variantes
  etiquetadas, como en la sección 4.1 del curso: listas con un símbolo al frente, constructor,
  selectores y predicado.
- **Efectos**: `print`, `putchar` y los diálogos se reemplazan por devolver la cadena o la lista;
  el azar (`rand`) se pasa como semilla con `(aleatorio semilla n)`; `setq` y la memoria global no
  entran en la Parte I.
- **Números**: `#5` es el entero 5 y `#r3.6` el real 3.6. Los enteros de Clarity son de 32 bits y
  desbordan; los de Scheme son exactos y no desbordan, así que las preguntas sobre el máximo entero
  cambian de respuesta.
- **Nombres**: `head`/`tail` son `car`/`cdr`; `:` es `cons`; `nil` es `'()`; `@` es aplicar una
  función a un argumento; `combine` es `apply`; `list_of_int` es un rango; `until` y `foldr` son
  funcionales que el curso escribe en 5.6 y 5.8.

## 2. Licencia

| Material | Aviso (textual) | Fuente | Consecuencia |
|---|---|---|---|
| El libro completo (texto, dibujos, programas, ejercicios) | "© Springer-Verlag London Limited 2010 … this publication may only be reproduced, stored or transmitted, in any form or by any means, with the prior permission in writing of the publishers" | Página de derechos, `00-front-matter.md`, y pie de la primera página de cada capítulo | **Todos los derechos reservados.** Solo se toman ideas: ningún enunciado, dibujo, dato ni párrafo se copia ni se traduce. Los ejercicios del curso se escriben de cero, con otros datos, y se cita el origen («Basado en Addis y Addis, *Drawing Programs*, `DP-5.2-14`») |
| Las convenciones de los diagramas | — | — | Una notación no es objeto de derecho de autor, pero los dibujos del libro sí: el curso dibuja sus propios diagramas, con su propio estilo, y toma solo la idea de cada convención |
| Clarity (el entorno) | El prefacio dice que el entorno, con su código fuente y bases de ejemplo, se regala | Prefacio | No se usa: el curso corre Scheme en el navegador |
| Copia local en `libros/` | — | `libros/README.md` | Copia personal de referencia, ignorada por git; nunca se publica en el sitio ni se enlaza desde él |

## 3. Inventario completo

Una fila por ítem, agrupadas por **capítulo del libro** y en el orden del texto. Prefijos de `id`:

- `DP-N.M-k`: la tarea `k` del bloque de ejercicios «Exercise N.M» o «Exercises N.M»; un bloque de
  una sola tarea es `DP-N.M` (solo `DP-1.2`).
- `DP-QN.M-k`: la pregunta `k` del bloque «Questions N.M».
- `DP-ej-<nombre>`: un ejemplo trabajado del texto o de un proyecto, con un nombre en castellano.

Columnas: **tipo** es ejemplo (el libro desarrolla el programa), ejercicio (pide escribir o cambiar
un programa), predecir (pide un valor) o pregunta (pide explicar, sin programar); **dificultad** de
1 a 3; **adaptación** dice «puro» o qué cambia al pasar a R5RS sin efectos (`E/S`: devolver un valor
en lugar de leer o imprimir; `azar`: semilla con `aleatorio`; `dibujo`: el diagrama se reemplaza por
código Scheme o por un diagrama Mermaid/DOT); **duplicados** remite a L-99 (`L-99 Pnn`), a los ítems
de los otros bancos con sus prefijos y a otras filas de este banco; `[?]` marca una equivalencia
dudosa o parcial. **ubicación** es una sección de la Parte I (`I N.M`), un proyecto (`I 7` a
`I 10`), otra parte (`II`, `III`, `IV`) o `fuera: razón`.

### Capítulo 1 — Why Schematic Functional Programming?

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-copiar-cadena | Una cadena repetida n veces, primero en el dibujo clásico de un libro de texto de programación funcional y después como programa de Clarity, con tres consultas de prueba (0, 1 y 3 copias) | recursión sobre naturales | ejemplo | 1 | puro; `string-append` | DP-5.2-3; DP-6.1-4; CS2500-S23-Lab6-6 [?] | I 1.8 | pdf 23–24 |
| DP-ej-entre | El predicado «¿está b entre a y c?» compuesto con una suma, `(entre 4 (+ 3 4) 15)`: la anidación se lee de adentro hacia afuera y el dibujo de arriba hacia abajo | composición, orden de evaluación | ejemplo | 1 | puro; **dibujo** | — | I 1.4 | pdf 30 |
| DP-ej-hola-mundo | Imprimir un saludo devuelve un booleano: el efecto principal de una función es su valor y lo impreso es un efecto lateral | valor frente a efecto | ejemplo | 1 | **E/S**: en el curso el saludo es el valor de la expresión | DP-ej-despierta | I 1.1 | pdf 31–32 |
| DP-1.1-1 | Mostrar una frase dada en la ventana de consultas | valores | ejercicio | 1 | **E/S**: escribir la cadena como valor | DP-ej-hola-mundo | I 1.1 | pdf 32 |
| DP-1.1-2 | Sumar dos enteros dados | aritmética | ejercicio | 1 | puro | — | I 1.2 | pdf 32 |
| DP-1.1-3 | Sumar un tercer número al resultado anterior en una sola expresión | combinaciones anidadas | ejercicio | 1 | puro | — | I 1.4 | pdf 32 |
| DP-1.1-4 | Restar un entero de otro (el orden de los argumentos importa) | aritmética | ejercicio | 1 | puro | — | I 1.2 | pdf 32 |
| DP-1.1-5 | Restar la expresión anterior de un tercer número, en una sola expresión | combinaciones anidadas | ejercicio | 1 | puro | — | I 1.4 | pdf 32 |
| DP-1.1-6 | Sumar tres enteros en una sola expresión | aridad variable de `+` | ejercicio | 1 | puro; en Scheme `+` acepta cualquier cantidad de argumentos, en Clarity se anida | — | I 1.4 | pdf 32 |
| DP-1.1-7 | Sumar el resultado de una suma con el de una resta, en una sola expresión | combinaciones anidadas | ejercicio | 1 | puro | — | I 1.4 | pdf 32 |
| DP-1.2 | Las mismas siete expresiones, dibujadas como diagramas de funciones | árbol de una expresión | ejercicio | 1 | **dibujo**: dibujar el árbol de cada expresión (Mermaid) o completar uno dado | DP-1.1-1 a DP-1.1-7 | I 1.4 | pdf 38 |
| DP-ej-despierta | Primer programa dibujado: una función sin argumentos que muestra un saludo; cómo se declara, se nombra y se prueba | definir sin argumentos | ejemplo | 1 | **E/S**: devolver la cadena | DP-ej-hola-mundo | I 1.1 | pdf 34–38 |
| DP-ej-dado | Tirar un dado: el generador del entorno da enteros grandes; con el resto de dividir por 6 más uno se obtiene una cara; la semilla elige dónde empieza la sucesión | azar, resto | ejemplo | 1 | **azar**: `(aleatorio semilla 6)`, sumar 1 a la cara | TYS-5.3-ej3 [?] | I 3.7 | pdf 42–46 |
| DP-1.3-1 | Que la serie de tiradas empiece en un lugar elegido al azar | azar | ejercicio | 1 | **azar**: recibir la semilla como argumento | DP-ej-dado | I 3.7 | pdf 46 |
| DP-1.3-2 | Cambiar el texto de la invitación a tirar | interfaz de consola | ejercicio | 1 | no se adapta | — | fuera: texto de la interfaz de consola | pdf 46 |
| DP-1.3-3 | Cambiar la invitación por un solo carácter sin la función que imprime una línea | interfaz de consola | ejercicio | 1 | no se adapta | — | fuera: salida carácter a carácter | pdf 46 |
| DP-1.3-4 | Anteponer un texto al número que sale, después de la tecla y en una línea nueva | interfaz de consola | ejercicio | 1 | no se adapta | — | fuera: orden de lectura y escritura | pdf 46 |
| DP-1.3-5 | Agregar una línea en blanco después del número | interfaz de consola | ejercicio | 1 | no se adapta | — | fuera: formato de salida | pdf 46 |
| DP-1.3-6 | Un dado de doce caras | azar, resto | ejercicio | 1 | **azar** | DP-ej-dado | I 3.7 | pdf 46 |
| DP-1.3-7 | Un dado que solo da los pares del 2 al 12 | azar, aritmética | ejercicio | 1 | **azar** | DP-ej-dado | I 3.7 | pdf 46 |
| DP-Q1.1-1 | Valor de una suma con una resta anidada | combinaciones anidadas | predecir | 1 | puro | — | I 1.4 | pdf 46 |
| DP-Q1.1-2 | Valor de una suma de restas y sumas anidadas en dos niveles | combinaciones anidadas | predecir | 1 | puro | — | I 1.4 | pdf 46 |
| DP-Q1.1-3 | ¿Cuántas salidas puede tener una función? | una función, un valor | pregunta | 1 | puro | — | I 2.1 | pdf 46 |
| DP-Q1.1-4 | Tipo de un entero, de un carácter y de otro carácter | tipos atómicos | pregunta | 1 | puro; en Scheme, menú de clasificación con `integer?`, `char?` | — | I 1.2 | pdf 46 |
| DP-Q1.1-5 | Cómo se decide el orden de los argumentos, con la resta como ejemplo en los dos órdenes | orden de los argumentos | pregunta | 1 | **dibujo**: en Scheme el orden es el de la escritura | — | I 1.4 | pdf 46 |
| DP-Q1.1-6 | Qué quiere decir que una función tiene transparencia referencial | transparencia referencial | pregunta | 1 | puro | — | I 2.3 | pdf 46 |
| DP-Q1.1-7 | Por qué conviene la transparencia referencial | transparencia referencial | pregunta | 1 | puro | DP-Q1.1-6 | I 2.3 | pdf 46 |
| DP-Q1.1-8 | Diferencias entre un lenguaje funcional y uno imperativo | paradigmas | pregunta | 1 | puro | DP-Q7.1-1 | I 2.1 | pdf 46 |
| DP-Q1.1-9 | Cuántos archivos tiene un programa de Clarity | entorno | pregunta | 1 | no se adapta | — | fuera: archivos del entorno Clarity | pdf 47 |
| DP-Q1.1-10 | Qué extensiones tienen esos archivos | entorno | pregunta | 1 | no se adapta | — | fuera: archivos del entorno Clarity | pdf 47 |
| DP-Q1.1-11 | Qué guarda cada uno | entorno | pregunta | 1 | no se adapta | — | fuera: archivos del entorno Clarity | pdf 47 |
| DP-Q1.1-12 | Cómo se determina el tipo de una función (por el de su salida) | tipos de funciones | pregunta | 1 | puro; en el curso, la firma del contrato | — | I 2.8 | pdf 47 |
| DP-Q1.1-13 | Qué pasa si se escribe mal el nombre de una función | errores | pregunta | 1 | puro; en Scheme es el error de variable no definida | — | I 1.5 | pdf 47 |
| DP-Q1.1-14 | Por qué algunas cajas aparecen sombreadas (son de la biblioteca) | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity (ver la sección 4.9) | pdf 47 |
| DP-Q1.1-15 | Qué significan las flechas en una ventana de función y en una ventana de red | notación de Clarity | pregunta | 1 | **dibujo** | — | fuera: notación de Clarity (ver la sección 4.9) | pdf 47 |

### Capítulo 2 — Making Changes

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-red-de-dependencias | El grafo de qué función usa a cuál en un programa: las de abajo (las que habilitan) se reparten distinto que las de arriba (las que dependen), y cambiar una función obliga a mirar sus dependientes | dependencias entre funciones | ejemplo | 1 | puro; **dibujo**: grafo de llamadas en Mermaid | — | I 2.3 | pdf 49–53 |
| DP-ej-listas-con-cons | Una lista de caracteres escrita como cabeza y cola con `:`, desarmada paso a paso hasta la lista vacía; `head`, `tail`, `front`, `last`; pasar de cadena a lista de caracteres y volver | pares y listas | ejemplo | 1 | puro; `car`, `cdr`, `string->list`, `list->string` | TLS-1.38-1.47 [?] | I 1.3 | pdf 57–58 |
| DP-ej-despierta-mejorado | Agregar un salto de línea al final de una cadena: pasarla a lista, invertir, poner el carácter adelante, invertir y volver a cadena; el entorno avisa los tipos que no cierran | composición, agregar al final | ejemplo | 1 | **E/S**: devolver la cadena | DP-2.1-5; ML-3.70 [?] | I 3.2 | pdf 58–61 |
| DP-ej-currificar-y-tipos | La firma de la suma con un producto de dominios y su versión currificada; las firmas de `filter` y `map`, que reciben una función | currificación, firmas | ejemplo | 1 | puro | — | I 5.3 | pdf 62–63 |
| DP-2.1-1 | Consultas que extraen de listas planas y anidadas el primero, los tres últimos, el segundo, y el primero o el segundo de una sublista | `car`/`cdr` | ejercicio | 1 | puro | TLS-1.20-1.37 [?] | I 1.3 | pdf 64 |
| DP-2.1-2 | Consultas que agregan un elemento al principio de una lista, una lista como primer elemento de una lista de listas, y una lista como último elemento | `cons`, `append` | ejercicio | 1 | puro | TLS-1.38-1.47 [?] | I 1.3 | pdf 64 |
| DP-2.1-3 | Cambiar el saludo mejorado para que el salto de línea vaya al principio | salida por consola | ejercicio | 1 | **E/S**: anteponer el carácter a la cadena | DP-ej-despierta-mejorado | I 1.3 | pdf 65 |
| DP-2.1-4 | Saltos de línea al principio y al final del saludo | salida por consola | ejercicio | 1 | **E/S**: devolver la cadena | DP-2.1-3 | I 1.3 | pdf 65 |
| DP-2.1-5 | Agregar un elemento al final de una lista, con la firma dada | agregar al final | ejercicio | 1 | puro | ML-3.70 [?] | I 3.2 | pdf 65 |
| DP-Q2.1-1 | Pasar tres expresiones escritas con `:` a la notación de lista | notación de pares | predecir | 1 | puro; `cons` en lugar de `:` | TLS-1.38-1.47 [?] | I 1.3 | pdf 65 |
| DP-Q2.1-2 | Escribir cinco listas (planas y anidadas) con `:` | notación de pares | ejercicio | 1 | puro; fila «escribir» con `cons` | — | I 1.3 | pdf 65 |
| DP-Q2.1-3 | Qué es una conversión de tipo, con un ejemplo | conversiones entre tipos | pregunta | 1 | puro | DP-Q3.2-1 | I 1.3 | pdf 65 |
| DP-Q2.1-4 | Diferencia entre las dos funciones de secuencia del entorno | secuenciación | pregunta | 1 | no se adapta | — | II | pdf 65 |
| DP-Q2.1-5 | Qué es una función currificada | currificación | pregunta | 1 | puro | — | I 5.3 | pdf 65 |
| DP-Q2.1-6 | Qué es una función de orden superior | orden superior | pregunta | 1 | puro | — | I 5.1 | pdf 65 |
| DP-Q2.1-7 | La convención de nombres de Clarity (funciones en minúscula, constructores en mayúscula) | convenciones de nombres | pregunta | 1 | no se adapta | — | fuera: convención de Clarity; el curso tiene la suya | pdf 65 |
| DP-ej-imprimir-con-map | Mostrar una cadena carácter por carácter aplicando con `map` una función con efecto y juntando los resultados con una conjunción | `map` con efectos | ejemplo | 2 | no se adapta | — | fuera: `map` usado por sus efectos | pdf 66–68 |
| DP-2.2-1 | Restar uno a cada número de una lista | `map` | ejercicio | 1 | puro | DP-5.2-18 | I 5.1 | pdf 72 |
| DP-2.2-2 | Sumar dos a cada número de una lista | `map` con una sección | ejercicio | 1 | puro | DP-5.2-7 | I 5.3 | pdf 72 |
| DP-2.2-3 | Los primeros elementos de una lista de listas | `map` | ejercicio | 1 | puro | — | I 5.1 | pdf 72 |
| DP-2.2-4 | La inicial de cada palabra de una lista de cadenas | `map` sobre cadenas | ejercicio | 1 | puro; `string-ref` | — | I 5.1 | pdf 72 |
| DP-2.2-5 | La sigla de una frase: las iniciales de sus palabras como cadena | `map`, conversiones | ejercicio | 2 | puro; partir la frase en palabras con una función propia | DP-2.2-4 | I 5.1 | pdf 72 |
| DP-2.2-6 | Un saludo que antepone un texto fijo al nombre recibido | cadenas | ejercicio | 1 | **E/S**: devolver la cadena | — | I 1.5 | pdf 72 |
| DP-2.3-1 | Una función que pregunta el nombre al usuario | diálogo | ejercicio | 1 | no se adapta | — | fuera: diálogo interactivo | pdf 75 |
| DP-2.3-2 | Una conversación de dos turnos que responde con el nombre y con la respuesta del usuario | diálogo | ejercicio | 2 | no se adapta | — | fuera: diálogo interactivo | pdf 75 |
| DP-2.3-3 | Un mensaje que incluye el nombre del usuario, con la firma de dos cadenas a una cadena | cadenas | ejercicio | 1 | **E/S**: devolver la cadena | DP-2.2-6 | I 1.5 | pdf 75 |
| DP-2.3-4 | Encadenar la pregunta del nombre y el agradecimiento | diálogo | ejercicio | 2 | no se adapta | — | fuera: diálogo interactivo | pdf 75 |
| DP-Q2.2-1 | Qué es un efecto lateral | efectos | pregunta | 1 | puro | DP-ej-hola-mundo | I 2.1 | pdf 75 |
| DP-Q2.2-2 | Qué memorias guardan una función confirmada | entorno | pregunta | 1 | no se adapta | — | fuera: memorias del entorno Clarity | pdf 75 |
| DP-Q2.2-3 | Cuál es la «cuarta» memoria | entorno | pregunta | 1 | no se adapta | — | fuera: memorias del entorno Clarity | pdf 75 |
| DP-Q2.2-4 | En qué menú está la ventana de anotaciones | entorno | pregunta | 1 | no se adapta | — | fuera: menús de Clarity | pdf 75 |
| DP-Q2.2-5 | Cuántos archivos tiene la base de datos | entorno | pregunta | 1 | no se adapta | — | fuera: archivos del entorno Clarity | pdf 75 |
| DP-Q2.2-6 | Dónde están las copias de respaldo y cómo se recuperan | entorno | pregunta | 1 | no se adapta | — | fuera: archivos del entorno Clarity | pdf 76 |
| DP-Q2.2-7 | Qué se pierde al regenerar un dibujo desde el código Faith | entorno | pregunta | 1 | no se adapta | — | fuera: entorno Clarity | pdf 76 |
| DP-ej-si-por-componentes | El condicional definido como función de dos componentes, uno para cada valor de verdad de su primer argumento | condicional por casos | ejemplo | 1 | puro; en Scheme `if` es forma especial: definido como función evalúa las dos ramas | ML-1-ej4 [?] | I 6.1 | pdf 78 |
| DP-ej-adivinar | Adivinar un número con la menor cantidad de preguntas: partir el intervalo por la mitad; componentes por patrón, una variable local («hold») y dos funciones que se llaman entre sí | búsqueda binaria, recursión mutua | ejemplo | 2 | **E/S**: el número elegido entra como argumento y se devuelve la lista de intervalos preguntados | — | I 3.6 | pdf 76–85 |
| DP-2.4-1 | Un conmutador de tres ramas elegido por una de tres respuestas («sí», «no», «no sé») | selección por casos | ejercicio | 1 | puro; `cond` con `string=?`, o símbolos con `case` | — | I 1.6 | pdf 85 |
| DP-2.4-2 | Una lista con un número al azar y su doble | azar | ejercicio | 1 | **azar** | DP-ej-dado | I 3.7 | pdf 85 |
| DP-2.4-3 | Una lista de dos números al azar | azar | ejercicio | 1 | **azar**: la semilla pasa de la primera tirada a la segunda | DP-ej-dado | I 3.7 | pdf 85 |
| DP-2.4-4 | Ampliar el juego de adivinar a otro intervalo | búsqueda binaria | ejercicio | 2 | **E/S**: como DP-ej-adivinar | DP-ej-adivinar | I 3.7 | pdf 85 |
| DP-Q2.3-1 | Qué es la recursión mutua | recursión mutua | pregunta | 1 | puro | — | I 4.4 | pdf 85 |
| DP-Q2.3-2 | Para qué se introdujo la variable local del entorno | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity | pdf 85 |
| DP-Q2.3-3 | Cómo simular un arreglo con una función, con un ejemplo | funciones finitas | pregunta | 1 | puro; una tabla de casos o una lista de asociación | DP-Q4.1-11 | I 3.9 | pdf 85 |
| DP-Q2.3-4 | Cómo simular una selección múltiple, con un ejemplo | selección por casos | pregunta | 1 | puro; `case` | — | I 1.6 | pdf 86 |
| DP-Q2.3-5 | Qué es la evaluación perezosa y por qué importa | evaluación diferida | pregunta | 2 | puro | — | I 6.2 | pdf 86 |

### Capítulo 3 — In Pursuit of Elegance

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-doble-semantica | Todo programa tiene dos significados: el formal, que ejecuta la máquina, y el informal, que le dan las personas por los nombres y los comentarios; solo el primero se puede comprobar | semántica formal e informal | ejemplo | 1 | puro | — | I 2.1 | pdf 92–94 |
| DP-ej-suma-por-componentes | Una suma definida solo para algunos pares de enteros, un componente por par, sin caso general: lo que no está definido vuelve sin evaluar | definir por enumeración, funciones parciales | ejemplo | 1 | puro; en Scheme, `cond` sin `else` y un caso de error | ML-1-ej4 [?] | I 2.5 | pdf 95–99 |
| DP-ej-coordenadas | Un tipo coordenada con su constructor y dos constructores internos para x e y; una segunda forma polar del mismo tipo; selectores por coincidencia de patrones y la suma de dos coordenadas | registros y variantes | ejemplo | 2 | puro; listas etiquetadas con constructor, selectores y predicado | ML-5-ej1 [?] | I 4.1 | pdf 100–107 |
| DP-3.1-1 | Un tipo que enumera los meses del año | tipos enumerados | ejercicio | 1 | puro; símbolos y un predicado de pertenencia | — | I 4.1 | pdf 108 |
| DP-3.1-2 | Un tipo que enumera los días de la semana | tipos enumerados | ejercicio | 1 | puro | DP-3.1-1 | I 4.1 | pdf 108 |
| DP-3.1-3 | De un número a su mes | definir por enumeración | ejercicio | 1 | puro | — | I 2.5 | pdf 108 |
| DP-3.1-4 | De un número a su día de la semana | definir por enumeración | ejercicio | 1 | puro | DP-3.1-3 | I 2.5 | pdf 108 |
| DP-3.1-5 | Un tipo fecha con constructor de día, mes y año, y una variante para la fecha desconocida | registros y variantes | ejercicio | 1 | puro | — | I 4.1 | pdf 108 |
| DP-3.1-6 | El día de una fecha | selectores | ejercicio | 1 | puro | DP-3.1-5 | I 4.1 | pdf 108 |
| DP-3.1-7 | El mes de una fecha | selectores | ejercicio | 1 | puro | DP-3.1-5 | I 4.1 | pdf 108 |
| DP-3.1-8 | El año de una fecha | selectores | ejercicio | 1 | puro | DP-3.1-5 | I 4.1 | pdf 108 |
| DP-3.1-9 | Una segunda variante de fecha hecha de tres enteros | variantes | ejercicio | 1 | puro | — | I 4.1 | pdf 108 |
| DP-3.1-10 | Pasar una fecha numérica a la variante con nombres | conversión entre variantes | ejercicio | 2 | puro | DP-3.1-3 | I 4.1 | pdf 108 |
| DP-3.1-11 | Pasar una fecha con nombres a la variante numérica | conversión entre variantes | ejercicio | 2 | puro | DP-3.1-10 | I 4.1 | pdf 108 |
| DP-3.1-12 | Una función que devuelve siempre la variante con nombres, reciba la que reciba | despacho por variante | ejercicio | 2 | puro | DP-3.1-10 | I 4.1 | pdf 108 |
| DP-3.1-13 | Una función que devuelve siempre la variante numérica | despacho por variante | ejercicio | 2 | puro | DP-3.1-11 | I 4.1 | pdf 108 |
| DP-3.1-14 | El nombre de un mes o de un día como cadena | conversiones | ejercicio | 1 | puro; `symbol->string` | — | I 1.3 | pdf 108 |
| DP-3.1-15 | Un año de un conjunto acotado como cadena; fuera del conjunto, indefinido | funciones parciales | ejercicio | 1 | puro; `number->string` y un error fuera del conjunto | — | I 2.5 | pdf 108 |
| DP-Q3.1-1 | Qué tres mecanismos de un lenguaje funcional bastan para representar cualquier sistema formal | expresividad | pregunta | 2 | puro | DP-Q4.2-3 | I 4.6 | pdf 108 |
| DP-Q3.1-2 | Cuándo una función se comporta como constructor | constructores | pregunta | 2 | puro | — | I 4.2 | pdf 108 |
| DP-Q3.1-3 | Qué es un tipo enumerado | tipos enumerados | pregunta | 1 | puro | — | I 4.1 | pdf 108 |
| DP-Q3.1-4 | Dos razones para usar un constructor en la salida de una función | constructores | pregunta | 2 | puro | — | I 4.2 | pdf 108 |
| DP-Q3.1-5 | Límite teórico de constructores de un tipo | constructores | pregunta | 1 | puro | — | I 4.1 | pdf 108 |
| DP-Q3.1-6 | Los tres usos de «genérico» en programación | terminología | pregunta | 1 | no se adapta | — | fuera: terminología del libro | pdf 108 |
| DP-Q3.1-7 | Cuándo hay que declarar una función sin definirla | firmas | pregunta | 1 | puro; la firma del contrato antes que la definición | — | I 2.8 | pdf 108 |
| DP-ej-diagrama-de-proceso | Un diagrama de estructura de procesos para escribir un entero: se descompone en convertir a cifras y convertir cifras a caracteres, y eso en resto y cociente por 10; las hojas son primitivas | descomposición | ejemplo | 1 | puro; **dibujo**: árbol de descomposición en Mermaid | — | I 2.6 | pdf 109–110 |
| DP-ej-cifra-a-caracter | De una cifra a su carácter, definida por enumeración, un componente por cifra, sin caso general | definir por enumeración | ejemplo | 1 | puro | — | I 2.5 | pdf 110–111 |
| DP-ej-entero-a-caracteres | Los caracteres de un entero: resto y cociente por 10 con una lista que crece como acumulador; dos casos de terminación (el cero inicial y el fin de las cifras) y el signo | acumuladores, cifras | ejemplo | 2 | **E/S**: devolver la cadena en lugar de imprimirla | CA-ej-cantidad-de-cifras [?] | I 3.7 | pdf 111–115 |
| DP-3.2-1 | Sumar un número a cada elemento de una lista de enteros, con recursión | recursión que transforma | ejercicio | 1 | puro | DP-5.2-7 | I 3.4 | pdf 115 |
| DP-3.2-2 | Contar los elementos de una lista, con recursión | reducir | ejercicio | 1 | puro | L-99 P04; ML-3.7; DP-5.2-8 | I 3.4 | pdf 115 |
| DP-3.2-3 | ¿Está un entero dado en una lista de números? | selección | ejercicio | 1 | puro | ML-3.17; DP-5.2-9 | I 3.2 | pdf 115 |
| DP-3.2-4 | La misma pertenencia para listas de cualquier tipo de dato | igualdad genérica | ejercicio | 1 | puro; `equal?` | DP-5.2-10 | I 3.6 | pdf 115 |
| DP-3.2-5 | Sumar una lista de enteros | reducir | ejercicio | 1 | puro | DP-5.2-11 | I 3.4 | pdf 115 |
| DP-3.2-6 | Dividir dos enteros y devolver la lista de cociente, resto y cociente real | aritmética, conversiones | ejercicio | 1 | puro; `quotient`, `remainder`, `exact->inexact` | — | I 1.5 | pdf 115 |
| DP-3.2-7 | Promedio de una lista de números (con las dos anteriores) | reducir, composición | ejercicio | 1 | puro | DP-5.2-12 | I 3.4 | pdf 115 |
| DP-3.2-8 | El mayor número de una lista | reducir | ejercicio | 1 | puro | DP-5.2-13 | I 3.4 | pdf 115 |
| DP-3.2-9 | Terminar la escritura de un entero con sus cifras | acumuladores | ejercicio | 2 | **E/S**: devolver la cadena | DP-ej-entero-a-caracteres | I 3.6 | pdf 115 |
| DP-3.2-10 | Escribir un número real con sus cifras (el enunciado está cortado en la copia) | acumuladores, reales | ejercicio | 3 | **E/S**: devolver la cadena | DP-3.2-9; DP-4.1-6 | I 3.7 | pdf 115 |
| DP-Q3.2-1 | Qué es una función de conversión de tipo | conversiones | pregunta | 1 | puro | DP-Q2.1-3 | I 1.3 | pdf 116 |
| DP-Q3.2-2 | Por qué convertir cifras no necesita funciones especiales de la biblioteca | conversiones | pregunta | 1 | no se adapta | — | fuera: biblioteca de Clarity | pdf 116 |
| DP-Q3.2-3 | Qué ventaja tiene un diagrama de estructura de procesos | descomposición | pregunta | 1 | puro | DP-ej-diagrama-de-proceso | I 2.6 | pdf 116 |
| DP-Q3.2-4 | Qué es lo que nunca hay que olvidar al escribir una función recursiva (la terminación) | recursión | pregunta | 1 | puro | — | I 1.8 | pdf 116 |
| DP-ej-piedra-papel-tijera | El juego de mostrar la mano contra la computadora: un tipo enumerado de jugadas, una función por componentes que decide quién gana cada par, la jugada de la máquina al azar y la lectura de la tecla | tablas de casos, azar | ejemplo | 2 | **azar**; **E/S**: la jugada del usuario entra como argumento | 61A-LIB-rps | I 3.7 | pdf 116–122 |
| DP-3.3-1 | Pasar fechas del orden mes-día-año al orden día-mes-año y viceversa, con coincidencia de patrones | registros | ejercicio | 1 | puro | DP-3.1-5 | I 4.1 | pdf 122 |
| DP-3.3-2 | Pasar coordenadas polares a cartesianas y viceversa | representaciones intercambiables | ejercicio | 2 | puro; `sin`, `cos`, `atan`, `sqrt` | DP-ej-coordenadas | I 4.1 | pdf 123 |
| DP-3.3-3 | Escribir un entero en base 16 | acumuladores, cifras | ejercicio | 2 | **E/S**: devolver la cadena | DP-ej-entero-a-caracteres | I 3.6 | pdf 123 |
| DP-3.3-4 | Cambiar el juego por uno de cuatro jugadas que se ganan en ronda | tablas de casos | ejercicio | 1 | puro; con la jugada de la máquina como argumento | DP-ej-piedra-papel-tijera | I 3.10 | pdf 123 |
| DP-3.3-5 | El juego para dos personas y la computadora, con puntaje de ganadas menos perdidas | tablas de casos, reducir | ejercicio | 2 | **E/S**: las jugadas de una ronda entran como lista | DP-ej-piedra-papel-tijera | I 3.4 | pdf 123 |
| DP-3.3-6 | Puntaje acumulado de varias rondas | acumular | ejercicio | 2 | **E/S**: las rondas entran como lista de listas | DP-3.3-5 | I 5.6 | pdf 123 |
| DP-3.3-7 | El juego para cualquier cantidad de personas | orden superior | ejercicio | 3 | **E/S**: como DP-3.3-6 | DP-3.3-6 | I 5.6 | pdf 123 |
| DP-Q3.3-1 | Qué constructor extra suele hacer falta en un tipo enumerado (el «desconocido») | tipos enumerados | pregunta | 1 | puro | DP-3.1-5 | I 4.1 | pdf 123 |
| DP-Q3.3-2 | Una situación en que hace falta un caso general | caso general | pregunta | 1 | puro | — | I 2.6 | pdf 123 |
| DP-Q3.3-3 | Una situación en que no debe haber caso general | funciones parciales | pregunta | 1 | puro | DP-ej-suma-por-componentes | I 2.7 | pdf 123 |

### Capítulo 4 — Mind Maps and Mechanisms

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-mapa-mental | Un mapa mental centrado en el entorno: ideas en ramas, sin orden de lectura; se contrasta con un diagrama que describe un proceso | organizar ideas | ejemplo | 1 | no se adapta | — | fuera: técnica de estudio, sin programa | pdf 124–125 |
| DP-ej-uniones-y-colores | Ordenar un dibujo: puntos de unión que doblan, saltan o cruzan una flecha; varias salidas desde un punto; agrupar entradas; colores por grupo | legibilidad de diagramas | ejemplo | 1 | no se adapta; ver la sección 4.9 | — | fuera: edición de dibujos de Clarity (ver la sección 4.9) | pdf 125–128 |
| DP-ej-anotaciones | Anotaciones en un dibujo: rótulos generales, comentarios por flecha de entrada y salida, y una función de distancia cuyas partes se explican «por transparencia» | documentar una función | ejemplo | 1 | puro; en Scheme, comentarios y el contrato | — | I 2.8 | pdf 128–131 |
| DP-ej-puentes | Tres representaciones del mismo problema de los puentes de una ciudad (el mapa, un grafo y una lista de pares): elegir la representación que hace visible la estructura | representación de grafos | ejemplo | 2 | puro; el grafo como lista de aristas | — | I 4.7 | pdf 131–132 |
| DP-ej-leer-entero | Leer un entero: juntar caracteres hasta el fin de línea y convertir la lista de caracteres en número, cifra por cifra con un acumulador | acumuladores, conversiones | ejemplo | 2 | **E/S**: recibir la lista de caracteres y devolver el número | TYS-2.2.4-ej4 [?] | I 3.7 | pdf 133–135 |
| DP-ej-funcion-como-arreglo | Una función definida por casos como arreglo: cada componente es una casilla; cambiar una casilla es redefinir un componente | funciones finitas | ejemplo | 2 | puro; en Scheme la tabla es una lista de asociación y «cambiar una casilla» devuelve una tabla nueva | DP-Q2.3-3 | I 3.7 | pdf 136–137 |
| DP-4.1-1 | Leer una cadena desde la consola | lectura | ejercicio | 1 | **E/S**: de lista de caracteres a cadena con `list->string` | — | I 1.3 | pdf 137 |
| DP-4.1-2 | Escribir una cadena carácter por carácter | escritura | ejercicio | 1 | no se adapta | DP-ej-imprimir-con-map | fuera: salida carácter a carácter | pdf 137 |
| DP-4.1-3 | Leer enteros negativos | acumuladores, conversiones | ejercicio | 2 | **E/S**: de lista de caracteres a número, con signo | DP-ej-leer-entero | I 3.7 | pdf 137 |
| DP-4.1-4 | Aceptar también los prefijos de entero y de real de la notación del entorno | conversiones | ejercicio | 2 | **E/S**: como DP-4.1-3 | DP-4.1-3 | I 3.7 | pdf 137 |
| DP-4.1-5 | Leer un número con decimales, con signo y prefijos | acumuladores, reales | ejercicio | 3 | **E/S**: de lista de caracteres a número inexacto | DP-4.1-3 | I 3.7 | pdf 137 |
| DP-4.1-6 | Escribir un número con decimales | acumuladores, reales | ejercicio | 3 | **E/S**: devolver la cadena | DP-3.2-10 | I 3.7 | pdf 137 |
| DP-4.1-7 | Escribir un dato cualquiera según su tipo | despacho por tipo | ejercicio | 2 | **E/S**: devolver la cadena; `cond` con `number?`, `string?`, `char?`, `symbol?` | — | I 4.1 | pdf 137 |
| DP-4.1-8 | Leer un dato cualquiera reconociendo su tipo | análisis léxico | ejercicio | 3 | **E/S**: de lista de caracteres a dato | DP-4.1-5 | I 10 | pdf 137 |
| DP-4.1-9 | Que la lectura muestre lo leído mientras lee | eco por consola | ejercicio | 2 | no se adapta | — | fuera: eco interactivo de la consola | pdf 137 |
| DP-4.1-10 | Que la lectura permita borrar caracteres equivocados | edición de línea | ejercicio | 2 | puro si el borrado es un carácter de la lista: la lista de entrada con borrados se reduce a la línea final | — | I 3.7 | pdf 137 |
| DP-Q4.1-1 | En qué dirección deben correr los dibujos | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity (ver la sección 4.9) | pdf 137 |
| DP-Q4.1-2 | Tres usos de un punto de unión | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity (ver la sección 4.9) | pdf 137 |
| DP-Q4.1-3 | Cómo se llaman los dos puntos que forman un salto | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity | pdf 137 |
| DP-Q4.1-4 | Diferencia entre saltar y cruzar | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity | pdf 137 |
| DP-Q4.1-5 | Qué es agrupar entradas y cómo se hace | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity | pdf 137 |
| DP-Q4.1-6 | Qué colores son permanentes y cuáles duran una sesión | entorno | pregunta | 1 | no se adapta | — | fuera: entorno Clarity | pdf 137 |
| DP-Q4.1-7 | Los dos tipos de significado del código | semántica formal e informal | pregunta | 1 | puro | DP-ej-doble-semantica | I 2.8 | pdf 137 |
| DP-Q4.1-8 | A qué semántica pertenecen las anotaciones | semántica informal | pregunta | 1 | puro | DP-Q4.1-7 | I 2.1 | pdf 137 |
| DP-Q4.1-9 | Qué es la anotación «por transparencia» y cómo se marca | notación de Clarity | pregunta | 1 | no se adapta | — | fuera: notación de Clarity | pdf 137 |
| DP-Q4.1-10 | Con qué se empaqueta información distinta en un solo dato (constructores) | registros | pregunta | 1 | puro | DP-Q3.1-2 | I 4.1 | pdf 137 |
| DP-Q4.1-11 | Cómo se representa un arreglo | funciones finitas | pregunta | 1 | puro | DP-ej-funcion-como-arreglo | I 3.9 | pdf 137 |
| DP-Q4.1-12 | Cómo se cambia una casilla del arreglo | funciones finitas | pregunta | 2 | puro; sin mutación: se devuelve la tabla nueva | DP-ej-funcion-como-arreglo | I 3.7 | pdf 137 |
| DP-Q4.1-13 | Qué puede servir de índice | funciones finitas | pregunta | 1 | puro; cualquier dato comparable con `equal?` | DP-Q4.1-11 | I 3.9 | pdf 137 |
| DP-ej-mejor-coincidencia | Qué componente elige el intérprete cuando varios coinciden: se escribe un 1 por cada argumento fijo y se ordenan los componentes como números binarios, de mayor a menor | orden de las cláusulas | ejemplo | 2 | puro; en Scheme el orden lo da la escritura de las cláusulas, del caso más específico al general | DP-Q4.2-1; DP-Q4.2-2 | I 2.4 | pdf 138–139 |
| DP-ej-sin-if | Un árbol de decisión con condiciones anidadas (de un experimento con programadores) reescrito sin condicionales: tipos enumerados de rasgos y de acciones, y una función definida por extensión que mapea combinaciones de rasgos a acciones | tablas de decisión | ejemplo | 2 | puro; la tabla es una lista de asociación de listas de rasgos a acciones | — | I 3.8 | pdf 139–148 |
| DP-ej-programas-reales | Medición de programas reales: funciones hijas y padres por función, y condicionales por función, comparados con programas en C | estilo funcional | ejemplo | 1 | no se adapta | — | fuera: estudio empírico, sin programa | pdf 148–153 |
| DP-ej-cifras-de-peano | Aritmética sin biblioteca: las diez cifras como tipo enumerado, el sucesor de una cifra por tabla, los números como listas de cifras, siguiente y anterior con acarreo, y la suma, resta, producto y cociente por repetición | inducción, tipos de datos inductivos | ejemplo | 3 | puro; las cifras como símbolos y los números como listas | ML-1.8; ML-5.21 [?]; HtDP2e-ej-150; 61A-L2.6 [?] | I 4.1 | pdf 153–158 |
| DP-4.2-1 | Una respuesta de cuatro grados según cuántos de tres caracteres son una letra dada | tablas de casos | ejercicio | 1 | puro | — | I 2.5 | pdf 158 |
| DP-4.2-2 | Un clasificador por reglas: cada combinación de rasgos (contextura, pelo, ojos, edad) da una categoría | tablas de decisión | ejercicio | 2 | puro; datos propios | DP-ej-sin-if | I 3.9 | pdf 158 |
| DP-4.2-3 | Sumar y restar números romanos del 1 al 9 usando solo el símbolo de la unidad y la sucesión | definir por enumeración, sucesor | ejercicio | 2 | puro | CS3-fa92-f-P2 [?]; UA06-C3-E5 [?]; DP-ej-cifras-de-peano | I 4.1 | pdf 158 |
| DP-Q4.2-1 | Entre un componente con el primer argumento fijo y otro con los dos últimos fijos, cuál se elige | orden de las cláusulas | pregunta | 2 | puro; en Scheme se pregunta qué cláusula debe ir primero | DP-ej-mejor-coincidencia | I 2.8 | pdf 159 |
| DP-Q4.2-2 | Entre uno con el primero fijo y otro con el primero y el último fijos, cuál se elige | orden de las cláusulas | pregunta | 2 | puro | DP-Q4.2-1 | I 2.8 | pdf 159 |
| DP-Q4.2-3 | Cuáles son los elementos mínimos para definir cualquier cálculo en un lenguaje funcional | expresividad | pregunta | 2 | puro | DP-Q3.1-1; DP-ej-cifras-de-peano | I 6.7 | pdf 159 |

### Capítulo 5 — Functional Thinking

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-factorial-de-cabeza | El factorial con recursión de cabeza: el dibujo de la definición y el árbol de llamadas con el valor que vuelve por cada flecha; la pila llega a n+1 llamadas | recursión, pila | ejemplo | 1 | puro; **dibujo**: árbol de llamadas con valores de vuelta | TYS-6-ej1; CA-ej-factorial; ML-1-ej8 [?] | I 1.8 | pdf 161–164 |
| DP-ej-diferencia-de-listas | Una función con dos casos de terminación, uno por cada lista que puede vaciarse primero, que compara largos dejando los elementos que sobran | recursión sobre dos listas | ejemplo | 2 | puro | — | I 3.6 | pdf 165–166 |
| DP-ej-factorial-de-cola | El factorial con recursión de cola y un acumulador; su expansión paso a paso muestra que la pila no crece; una función de fachada fija el acumulador inicial por currificación | recursión de cola, acumuladores | ejemplo | 2 | puro; la fachada se escribe con `define` interno o con un `let` con nombre | CA-ej-factorial-iterativo; CA-ej-invariante-factorial | I 3.7 | pdf 166–168 |
| DP-5.1-1 | Expandir paso a paso la diferencia de una lista de un elemento y otra de dos | trazas de evaluación | predecir | 1 | puro; la traza por sustitución, y el valor como `respuesta-N` | DP-ej-diferencia-de-listas | I 2.6 | pdf 168 |
| DP-5.1-2 | Expandir la diferencia de una lista de tres elementos y otra de dos | trazas de evaluación | predecir | 1 | puro | DP-5.1-1 | I 2.6 | pdf 168 |
| DP-5.1-3 | Expandir la versión con recursión de cabeza de «sumar uno a cada elemento» | trazas de evaluación | predecir | 1 | puro | DP-5.2-18 | I 3.7 | pdf 168 |
| DP-5.1-4 | Expandir la versión auxiliar con recursión de cola de la misma función | trazas de evaluación | predecir | 2 | puro | DP-5.1-3 | I 3.7 | pdf 169 |
| DP-Q5.1-1 | Por qué la programación imperativa oscurece el código | paradigmas | pregunta | 1 | puro | DP-Q1.1-8 | I 2.1 | pdf 169 |
| DP-Q5.1-2 | Cómo lo evita un lenguaje funcional | paradigmas | pregunta | 1 | puro | DP-Q5.1-1 | I 2.1 | pdf 169 |
| DP-Q5.1-3 | Cuál es el equivalente imperativo de la recursión | recursión e iteración | pregunta | 1 | puro | — | I 3.7 | pdf 169 |
| DP-Q5.1-4 | Las tres ideas que requiere una solución recursiva | diseño recursivo | pregunta | 1 | puro | DP-ej-programar-por-numeros | I 1.8 | pdf 169 |
| DP-Q5.1-5 | Qué ventaja tiene la recursión de cola sobre la de cabeza | recursión de cola | pregunta | 1 | puro | DP-ej-factorial-de-cola | I 3.7 | pdf 169 |
| DP-Q5.1-6 | Qué es una pila | pila de llamadas | pregunta | 1 | puro | — | I 3.7 | pdf 169 |
| DP-Q5.1-7 | Cómo averiguar el mayor entero de una computadora | enteros acotados | pregunta | 1 | puro; en Scheme los enteros exactos no tienen máximo, y la pregunta pasa a ser por qué | — | I 1.2 | pdf 169 |
| DP-Q5.1-8 | Por qué un entero que pasa su máximo se vuelve negativo | enteros acotados | pregunta | 1 | no se adapta | — | fuera: desborde de enteros, que Scheme no tiene | pdf 169 |
| DP-Q5.1-9 | Qué es expandir una función | trazas de evaluación | pregunta | 1 | puro | DP-5.1-1 | I 2.6 | pdf 169 |
| DP-Q5.1-10 | Para qué hace falta una función auxiliar | funciones auxiliares | pregunta | 1 | puro | DP-ej-factorial-de-cola | I 3.7 | pdf 169 |
| DP-ej-funciones-como-tablas | Una relación entre dos conjuntos de personas como tabla completa (producto cartesiano, dominio y rango) y después como unos pocos casos verdaderos más un caso general falso: tablas dispersas y bases de datos funcionales | funciones finitas, caso por omisión | ejemplo | 1 | puro; datos propios | DP-5.2-4 | I 3.9 | pdf 169–171 |
| DP-ej-programar-por-numeros | Diez pasos para escribir una función recursiva: nombre, firma, ejemplos, casos según el tipo del argumento (cero, uno y otro para enteros; vacía, unitaria y no vacía para listas y cadenas), los casos simples, el caso general, la simplificación, las pruebas y las anotaciones | receta de diseño | ejemplo | 1 | puro | — | I 2.8 | pdf 172–177 |
| DP-5.2-1 | Negación lógica | definir por enumeración | ejercicio | 1 | puro; sin usar `not` | ML-1-ej4 [?] | I 2.5 | pdf 177 |
| DP-5.2-2 | Negación aritmética | aritmética | ejercicio | 1 | puro; el nombre `negado` del curso | — | I 1.5 | pdf 177 |
| DP-5.2-3 | Una cadena repetida n veces | recursión sobre naturales | ejercicio | 1 | puro | DP-ej-copiar-cadena; CS2500-S23-Lab6-6 [?] | I 1.8 | pdf 177 |
| DP-5.2-4 | La relación «está casado con» como tabla con caso por omisión | funciones finitas | ejercicio | 1 | puro; otra relación y otros datos | DP-ej-funciones-como-tablas | I 3.9 | pdf 177 |
| DP-5.2-5 | La misma relación, simétrica: no importa el orden de los argumentos | funciones finitas, simetría | ejercicio | 1 | puro | DP-5.2-4 | I 3.9 | pdf 177 |
| DP-5.2-6 | El último elemento de una lista | recursión sobre listas | ejercicio | 1 | puro | L-99 P01 [?] | I 3.2 | pdf 177 |
| DP-5.2-7 | Sumar un número a cada elemento de una lista, con recursión | recursión que transforma | ejercicio | 1 | puro | DP-3.2-1; DP-2.2-2 | I 3.4 | pdf 177 |
| DP-5.2-8 | Contar los elementos de una lista | reducir | ejercicio | 1 | puro | DP-3.2-2; L-99 P04; ML-3.7 | I 3.4 | pdf 178 |
| DP-5.2-9 | ¿Está un entero en una lista de números? | selección | ejercicio | 1 | puro | DP-3.2-3; ML-3.17 | I 3.2 | pdf 178 |
| DP-5.2-10 | Lo mismo para cualquier tipo de elemento | igualdad genérica | ejercicio | 1 | puro | DP-3.2-4 | I 3.6 | pdf 178 |
| DP-5.2-11 | Sumar una lista de enteros | reducir | ejercicio | 1 | puro | DP-3.2-5 | I 3.4 | pdf 178 |
| DP-5.2-12 | Promedio de una lista, con las dos anteriores | composición | ejercicio | 1 | puro | DP-3.2-7 | I 3.4 | pdf 178 |
| DP-5.2-13 | El mayor de una lista de números | reducir | ejercicio | 1 | puro | DP-3.2-8; ML-4.61 [?] | I 3.8 | pdf 178 |
| DP-5.2-14 | Sumar dos listas posición a posición | recursión sobre dos listas | ejercicio | 1 | puro | TYS-6.4-ej3 | I 3.7 | pdf 178 |
| DP-5.2-15 | Insertar un elemento en la posición n de una lista | recursión con índice | ejercicio | 1 | puro | L-99 P21; UA-P04-E2a; HtDP2e-ej-3 [?] | I 3.2 | pdf 178 |
| DP-5.2-16 | Ordenar una lista de enteros | ordenamiento | ejercicio | 2 | puro | L-99 P28 [?]; DP-6.1-6 | I 3.8 | pdf 178 |
| DP-5.2-17 | Sumar las hojas de un árbol | recursión sobre árboles | ejercicio | 2 | puro | CS3-fa96-mt2-P6 [?] | I 4.2 | pdf 178 |
| DP-5.2-18 | Sumar uno a cada elemento de una lista | recursión que transforma | ejercicio | 1 | puro | DP-2.2-1; DP-5.2-7 | I 3.5 | pdf 178 |
| DP-5.2-19 | El término n de la sucesión de Fibonacci | recursión doble | ejercicio | 1 | puro | TFP-ej-fib-ecuaciones; PY-fa22-disc10.vir-fib | I 1.8 | pdf 178 |
| DP-5.2-20 | La lista de enteros de n a m | recursión que construye | ejercicio | 1 | puro | L-99 P22 | I 3.5 | pdf 178 |
| DP-Q5.2-1 | Qué es una correspondencia (función como relación entre conjuntos) | funciones | pregunta | 1 | puro | DP-ej-funciones-como-tablas | I 2.5 | pdf 178 |
| DP-Q5.2-2 | Los diez pasos para crear una función recursiva, en orden | receta de diseño | pregunta | 1 | puro | DP-ej-programar-por-numeros | I 2.8 | pdf 178 |
| DP-ej-serpientes-y-escaleras | Un juego de tablero para dos personas: el tablero como función de posición a posición, la tirada al azar, el turno, la llegada a la meta y el dibujo del tablero con componentes por patrón; en la segunda versión, la mejor coincidencia de cuatro argumentos | coincidencia de patrones, estado como argumento | ejemplo | 3 | **azar**; **E/S**: el estado del juego pasa de turno a turno y se devuelve la lista de posiciones | — | III | pdf 178–195 |
| DP-5.3-1 | El juego para tres personas | estado como argumento | ejercicio | 2 | **azar**; **E/S**: como el ejemplo | DP-ej-serpientes-y-escaleras | III | pdf 195 |
| DP-5.3-2 | El juego para n personas, con n como argumento | estado como argumento | ejercicio | 2 | **azar** | DP-5.3-1 | III | pdf 195 |
| DP-5.3-3 | Un número en la casilla cuando hay varias personas en ella | dibujo del tablero | ejercicio | 1 | no se adapta | — | fuera: dibujo en la consola | pdf 195 |
| DP-5.3-4 | Al margen de cada fila, quiénes están en ella y en qué casilla | dibujo del tablero | ejercicio | 2 | no se adapta | — | fuera: dibujo en la consola | pdf 195 |
| DP-5.3-5 | Una trampa que retiene a quien cae de uno a tres turnos | estado como argumento | ejercicio | 2 | **azar** | DP-5.3-2 | III | pdf 195 |
| DP-5.3-6 | Una casilla que deja salir de una trampa | estado como argumento | ejercicio | 2 | **azar** | DP-5.3-5 | III | pdf 195 |
| DP-5.3-7 | Un guardián que libra de una trampa o reduce su castigo | estado como argumento | ejercicio | 2 | **azar** | DP-5.3-5 | III | pdf 195 |

### Capítulo 6 — Thinking Practically

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-patron-como-control | La coincidencia de patrones como forma de control: cada componente cubre un caso y no hace falta preguntar | casos por patrón | ejemplo | 1 | puro; `cond` | DP-ej-mejor-coincidencia | I 1.6 | pdf 196–197 |
| DP-ej-redondear-con-si | Redondear un real con un condicional que compara la parte fraccionaria con un medio | condicional | ejemplo | 1 | puro; ojo: `round` de R5RS redondea las mitades al par | — | I 1.6 | pdf 197–198 |
| DP-ej-choque | Dos objetos en el plano chocan o no según la distancia entre sus centros; el resultado es uno de dos constructores | variantes como resultado | ejemplo | 1 | puro; los resultados como símbolos | DP-ej-coordenadas | I 4.1 | pdf 198 |
| DP-ej-talles | Elegir el talle de una prenda según una medida: primero una cascada de comparaciones con rangos, después la misma decisión con una función auxiliar de un componente por talle | cascada de pruebas, tablas de rangos | ejemplo | 2 | puro; datos propios; la tabla de rangos como lista | DP-7.1-3 | I 3.9 | pdf 199–201 |
| DP-ej-operacion-entre-coordenadas | La suma de dos coordenadas generalizada a cualquier operación: la operación entra como argumento y se aplica componente a componente | orden superior | ejemplo | 2 | puro | DP-ej-coordenadas | I 5.3 | pdf 202–204 |
| DP-ej-factorial-con-plegado | El factorial sin recursión propia: generar la lista de 1 a n y plegarla con el producto («pregeneración») | plegar | ejemplo | 1 | puro; `plegar` del curso | CA-ej-factorial [?] | I 5.6 | pdf 205–206 |
| DP-ej-plegar-por-ambos-lados | Plegar por la derecha y por la izquierda con la concatenación: el mismo dato da listas distintas según el lado | plegar a izquierda y derecha | ejemplo | 2 | puro | — | I 5.6 | pdf 205–206 |
| DP-ej-factorial-con-hasta | El factorial «arrastrando» un par (contador, producto) con un funcional que aplica una función hasta que se cumple un predicado | iterar hasta una condición | ejemplo | 2 | puro; `hasta` se escribe con recursión de cola | DP-ej-factorial-de-cola | I 5.3 | pdf 206–207 |
| DP-ej-aplicar-a-lista | Aplicar una función a una lista de argumentos, deshaciendo la lista de a un argumento por vez gracias a la currificación | aplicar, currificación | ejemplo | 2 | puro; en Scheme es `apply` | — | I 5.3 | pdf 207–208 |
| DP-ej-zip | Juntar varias listas en una lista de tuplas tomando las cabezas con `map` y siguiendo con las colas: la trasposición de una matriz | `map`, trasposición | ejemplo | 2 | puro; en Scheme también `(apply map list m)` | ML-3.72; TSPL-2.8.7; ML-3.21 [?]; PY-sp18-proj04.cons-all-zip [?] | I 5.1 | pdf 209–210 |
| DP-ej-map-sobre-pares | Seleccionar la primera o la segunda componente de cada par de una lista con `map`, y armar pares desde dos listas | `map` | ejemplo | 1 | puro | DP-ej-zip | I 5.3 | pdf 210–211 |
| DP-ej-lambda | `lambda` para fijar qué argumento recibe un valor cuando la sección de una función currificada no alcanza (dividir por un número fijo y no un número fijo dividido por otro) | `lambda`, secciones | ejemplo | 1 | puro | — | I 5.3 | pdf 211–213 |
| DP-ej-chequear-jugada | Comprobar si una jugada choca con alguno de varios objetos con `map`, `zip` y la aplicación a una lista; extraer una parte del dibujo a una función con nombre | composición de orden superior | ejemplo | 2 | puro | DP-ej-choque | I 5.5 | pdf 211–215 |
| DP-6.1-1 | El mayor, el menor u otra comparación de dos números dados en una lista, sin recursión | comparador como argumento | ejercicio | 1 | puro | — | I 5.2 | pdf 215 |
| DP-6.1-2 | El extremo de una lista según un comparador, primero con recursión y después sin ella | plegar | ejercicio | 2 | puro | DP-3.2-8; DP-5.2-13 | I 5.6 | pdf 215 |
| DP-6.1-3 | Lo mismo de otra manera sin recursión | plegar, ordenar | ejercicio | 2 | puro; por ejemplo, el primero tras ordenar con `sort` | DP-6.1-2 | I 5.6 | pdf 215 |
| DP-6.1-4 | Una cadena repetida n veces, sin recursión | `map` sobre un rango | ejercicio | 1 | puro; con un rango y `plegar` | DP-5.2-3 | I 5.6 | pdf 216 |
| DP-6.1-5 | Insertar en la posición n, sin recursión | orden superior sobre índices | ejercicio | 2 | puro | DP-5.2-15 | I 5.6 | pdf 216 |
| DP-6.1-6 | Ordenar una lista según un comparador recibido | ordenamiento genérico | ejercicio | 2 | puro | DP-5.2-16; L-99 P28 [?] | I 5.3 | pdf 216 |
| DP-6.1-7 | Un comparador único para números, caracteres, cadenas y talles de prenda, y usarlo para ordenar | despacho por tipo | ejercicio | 2 | puro | DP-6.1-6; DP-ej-talles | I 5.2 | pdf 216 |
| DP-Q6.1-1 | Qué dos beneficios da la elegancia | estilo | pregunta | 1 | puro | — | I 2.1 | pdf 216 |
| DP-Q6.1-2 | Qué pregunta hacerse para definir una función con elegancia | estilo | pregunta | 1 | puro | — | I 2.8 | pdf 216 |
| DP-Q6.1-3 | Tres maneras en que los puntos de unión dan elegancia | notación de Clarity | pregunta | 1 | no se adapta | DP-Q4.1-2 | fuera: notación de Clarity | pdf 216 |
| DP-Q6.1-4 | Qué es lo más importante al hacer coincidir patrones de varios argumentos | orden de las cláusulas | pregunta | 1 | puro | DP-ej-mejor-coincidencia | I 2.5 | pdf 216 |
| DP-Q6.1-5 | Cómo se declara un argumento que es una función, y por qué importa | firmas de orden superior | pregunta | 1 | puro; la firma del contrato | — | I 5.1 | pdf 216 |
| DP-Q6.1-6 | La razón principal para evitar la recursión explícita | pila, abstracción | pregunta | 1 | puro; en Scheme la recursión de cola no gasta pila, y la razón pasa a ser la claridad | — | I 5.2 | pdf 216 |
| DP-Q6.1-7 | Por qué los nombres propios no deben coincidir con los de la biblioteca | nombres | pregunta | 1 | puro; el curso nombra en castellano y conserva los de R5RS | — | I 1.7 | pdf 216 |
| DP-ej-ta-te-ti | Un jugador de ta-te-ti que aprende: el tablero, las jugadas posibles, la elección al azar ponderada por la experiencia y la memoria de partidas en una variable global | juego con aprendizaje | ejemplo | 3 | **azar**; la memoria pasa de partida en partida como argumento | CS3-fa05-mt2-P2 [?] | III | pdf 216–232 |

### Capítulo 7 — Side Effect Programming and Schematic Design

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-funciones-como-datos | Una función sin argumentos es una constante; redefinirla en ejecución la usa como variable global, y eso rompe la transparencia | constantes frente a variables | ejemplo | 1 | puro el contraste; la redefinición va en `::: contraejemplo` | — | I 2.3 | pdf 234–236 |
| DP-ej-funciones-como-relaciones | Un modelo de compras como funciones definidas por extensión; cada función equivale a una relación de una base de datos, y la tabla de equivalencias entre las dos vistas | funciones finitas, relaciones | ejemplo | 2 | puro; las relaciones como listas de tuplas y las funciones como búsquedas en ellas | DP-ej-funciones-como-tablas | I 8 | pdf 236–241 |
| DP-ej-secuencias | Hacer cosas en orden en un lenguaje funcional: funciones de secuencia que evalúan todos sus argumentos y devuelven uno | secuenciación | ejemplo | 1 | no se adapta | — | II | pdf 240–243 |
| DP-ej-factorial-con-efectos | El factorial con dos variables globales que se asignan en cada vuelta: la pila no crece, pero el resultado depende del estado | asignación | ejemplo | 2 | contraejemplo | DP-ej-factorial-de-cola | I 2.1 | pdf 242–243 |
| DP-ej-control-de-evaluacion | Controlar cuándo se evalúa un argumento: evaluación diferida y funciones que retienen sus argumentos | evaluación diferida | ejemplo | 2 | puro; `delay` y `force` | DP-Q2.3-5 | I 6.2 | pdf 243–244 |
| DP-ej-efectos-benignos-y-malignos | Efectos que no cambian el valor de ninguna expresión (mostrar, registrar) frente a efectos que sí (asignar estado que otra función lee) | efectos | ejemplo | 1 | puro | DP-Q2.2-1 | I 2.1 | pdf 244–245 |
| DP-ej-busqueda-en-grafos | Resolver un problema como búsqueda en un grafo de estados: el rompecabezas de fichas deslizantes, el espacio de estados y los movimientos que lo recorren | búsqueda en grafos | ejemplo | 2 | puro; un rompecabezas propio, más chico | HtDP2e-mp-29.1; HtDP2e-mp-33.2 [?]; L-99 P87 [?] | I 4.7 | pdf 246–249 |
| DP-ej-grafo-y-o | Grafos Y/O para descomponer un problema en subproblemas que se resuelven todos (Y) o alcanza con uno (O); diseño emergente del modelo en tres intentos, los tipos de datos y la función que resuelve | grafos Y/O, diseño | ejemplo | 3 | puro; el grafo como lista de asociación de nodos a conectores | DP-ej-busqueda-en-grafos | I 7 (práctica 7-4-06, búsqueda sobre un grafo implícito) | pdf 249–263 |
| DP-7.1-1 | Un modelo conceptual del problema de los talles | modelado de datos | ejercicio | 2 | **dibujo**: el modelo como diagrama Mermaid o como tipos y tablas | DP-ej-talles | I 8 | pdf 263 |
| DP-7.1-2 | Generalizar el modelo con otras medidas y con el precio | modelado de datos | ejercicio | 2 | puro; datos propios | DP-7.1-1 | I 8 | pdf 263 |
| DP-7.1-3 | Volver recursiva la auxiliar de un componente por talle | tablas de rangos | ejercicio | 2 | puro | DP-ej-talles | I 3.9 | pdf 263 |
| DP-7.1-4 | Volverla no recursiva con un plegado | plegar | ejercicio | 2 | puro | DP-7.1-3 | I 5.6 | pdf 263 |
| DP-7.1-5 | Generalizar el programa de talles y emitir una factura | consultas | ejercicio | 2 | **E/S**: la factura como lista de líneas | DP-7.1-2 | I 8 | pdf 263 |
| DP-Q7.1-1 | Una ventaja y una desventaja de un lenguaje funcional frente a uno imperativo | paradigmas | pregunta | 1 | puro | DP-Q1.1-8 | I 2.1 | pdf 263 |
| DP-Q7.1-2 | Por qué el entorno no necesita herramientas de depuración | transparencia referencial | pregunta | 1 | puro; en el curso, por qué basta con evaluar subexpresiones | — | I 2.3 | pdf 263 |
| DP-Q7.1-3 | Por qué el modelo de un dominio debe estar en funciones definidas por extensión | funciones finitas | pregunta | 2 | puro | DP-ej-funciones-como-relaciones | I 8 | pdf 263 |
| DP-Q7.1-4 | Diferencia entre una base de datos relacional y una funcional | bases de datos | pregunta | 2 | puro | DP-ej-funciones-como-relaciones | I 8 | pdf 263 |
| DP-Q7.1-5 | Qué es un efecto lateral maligno | efectos | pregunta | 1 | puro | DP-ej-efectos-benignos-y-malignos | I 2.1 | pdf 263 |
| DP-Q7.1-6 | De qué maneras se controla la evaluación y para qué | evaluación diferida | pregunta | 2 | puro | DP-ej-control-de-evaluacion | I 6.2 | pdf 263 |
| DP-Q7.1-7 | Qué garantiza que la búsqueda en un grafo encuentre una solución si la hay | búsqueda completa | pregunta | 2 | puro | DP-ej-busqueda-en-grafos | I 4.7 | pdf 263 |
| DP-ej-ta-te-ti-que-aprende | Cuatro mejoras del jugador de ta-te-ti: aprender de las derrotas, recordar mejor, jugar mejor y estorbar al rival | juego con aprendizaje | ejemplo | 3 | **azar**; memoria como argumento | DP-ej-ta-te-ti; WFM-ej-minimax [?] | III | pdf 264–276 |

### Capítulo 8 — Adult Things

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-graficos-y-dialogos | Operaciones de gráficos, botones, diálogos y la ventana de narración del entorno | interfaz gráfica | ejemplo | 1 | no se adapta | — | fuera: interfaz gráfica de Clarity | pdf 277–282 |
| DP-ej-red-con-uniones | Insertar puntos de unión automáticamente en una red de dependencias para que se lea mejor; regenerar dibujos desde el código Faith | legibilidad de diagramas | ejemplo | 1 | no se adapta; ver la sección 4.9 | DP-ej-red-de-dependencias | fuera: herramienta del entorno (ver la sección 4.9) | pdf 282–285 |
| DP-ej-archivos-como-listas | Un archivo tratado como lista: filtrar, plegar y transformar sus palabras o líneas; tablas como listas de listas | listas, `filtrar` | ejemplo | 1 | **E/S**: el «archivo» es una lista de cadenas | — | II | pdf 285–289 |
| DP-ej-enlaces-entre-funciones | Construir, filtrar y mostrar el grafo de qué función usa a cuál en la base de datos del programa | grafos | ejemplo | 2 | no se adapta | DP-ej-red-de-dependencias | fuera: introspección del entorno | pdf 289–291 |
| DP-ej-clasificador-bayesiano | Funciones de decisión bayesianas: probabilidades a priori, evidencia y clasificación | probabilidad | ejemplo | 3 | no se adapta | — | fuera: estadística, ajena al curso | pdf 292–297 |
| DP-ej-matrices-y-conjuntos | Operaciones de la biblioteca sobre matrices, sistemas de ecuaciones lineales, conjuntos e interruptores | biblioteca | ejemplo | 1 | no se adapta | — | fuera: referencia de biblioteca; los conjuntos del curso se escriben en 3.8 | pdf 297–299 |
| DP-ej-prestamos | Un programa de préstamos escrito en Faith y conectado con el entorno gráfico: cuotas, intereses y su presentación | aplicación | ejemplo | 2 | no se adapta | — | fuera: aplicación con interfaz gráfica | pdf 299–310 |

### Capítulo 9 — Higher-Order Programming and Lower Level Activity

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-manejar-funciones | Funciones que construyen, inspeccionan y redefinen funciones y constructores en tiempo de ejecución | metaprogramación | ejemplo | 3 | no se adapta | — | fuera: redefinición en ejecución, sin equivalente puro | pdf 311–319 |
| DP-ej-redes-de-maquinas | Varias copias del entorno conectadas en red, a mano y desde funciones del usuario | redes | ejemplo | 2 | no se adapta | — | fuera: redes | pdf 319–326 |
| DP-ej-extensiones-en-c | Extensiones del entorno como bibliotecas dinámicas escritas en C, importar y exportar bases, organizar ventanas | extensiones en C | ejemplo | 3 | no se adapta | — | fuera: bibliotecas dinámicas en C | pdf 326–337 |
| DP-ej-sudoku | Resolver un sudoku buscando: candidatos por casilla, restricciones por fila, columna y bloque, y búsqueda con vuelta atrás | búsqueda | ejemplo | 3 | puro | L-99 P97 | I 5.9 | pdf 337–351 |

### Capítulo 10 — Programming with Uncertainty

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-modelos | El papel de un modelo en un programa: qué representa, qué deja afuera | modelado | ejemplo | 1 | no se adapta | — | fuera: discusión sin programa | pdf 352–360 |
| DP-ej-juego-de-los-cubiletes | Elegir la mejor jugada con incertidumbre: matriz de pagos, estrategias probabilísticas y el máximo nivel de seguridad, calculado con un sistema de ecuaciones | teoría de juegos | ejemplo | 3 | no se adapta | WFM-ej-minimax [?] | fuera: teoría de juegos, ajena al curso | pdf 360–371 |
| DP-ej-teoria-de-la-informacion | Cantidad de información y entropía de una elección | teoría de la información | ejemplo | 2 | no se adapta | — | fuera: teoría de la información, ajena al curso | pdf 371–378 |
| DP-ej-recuperacion-por-creencias | Ajustar la confianza en hipótesis con la evidencia, y un sistema de recuperación por palabras clave basado en esos grados de creencia | razonamiento con incertidumbre | ejemplo | 3 | no se adapta | — | fuera: razonamiento probabilístico, ajeno al curso | pdf 378–388 |

### Apéndices

| id | resumen | concepto | tipo | dificultad | adaptación | duplicados | ubicación | página |
|---|---|---|---|---|---|---|---|---|
| DP-ej-gramatica-de-faith | La gramática BNF de Faith, su extensión para los dibujos y el formato de archivo de una base de Clarity | gramática | ejemplo | 2 | no se adapta | — | fuera: sintaxis de otro lenguaje | pdf 389–397 |

## 4. Enfoque didáctico

Cómo enseña el libro, en redacción propia, y dónde conviene usar cada rasgo en el curso. Cada
apartado compara con los libros que ya fijan el enfoque de la Parte I: MacLennan
([maclennan.md](maclennan.md)), que da el enfoque funcional; *Teach Yourself Scheme in Fixnum Days*
([fixnum-days.md](fixnum-days.md)), que da el ritmo de la primera semana; *The Little Schemer*
([little-schemer.md](little-schemer.md)) y *Concrete Abstractions*
([concrete-abstractions.md](concrete-abstractions.md)). *Drawing Programs* es el único de los cinco
que enseña con un lenguaje que no es Scheme y con programas que se dibujan; de él se toman ideas de
didáctica y de notación, no código.

### 4.1 El programa como plano

El libro sostiene que un programa funcional, como un circuito o un plano de máquina, se entiende
mejor mirando su forma que leyendo una cadena de símbolos, y que los diagramas de flujo fracasaron
porque describían secuencias de órdenes y no estructura. Por eso cada dibujo de Clarity es formal:
cada caja es una aplicación, cada flecha lleva un valor, y el dibujo se traduce a código y se
ejecuta. La primera composición (`DP-ej-entre`) ya muestra la tensión central: los datos bajan por
el dibujo, pero el intérprete lo lee desde la salida hacia arriba, pidiendo lo que necesita.

- **MacLennan** usa notación matemática y texto; distingue expresiones de sentencias con
  argumentos, no con dibujos. **Fixnum Days** no dibuja nada. **The Little Schemer** dibuja solo la
  comida. **Concrete Abstractions** dibuja datos (colchas, árboles) y procesos (la cadena de papel),
  pero nunca el programa.
- **En el curso:** el árbol de una expresión anidada como diagrama Mermaid en 1.4, y el mismo árbol
  reducido paso a paso en 2.6, para que la sustitución se vea como cajas que se reemplazan por su
  valor. Las siete expresiones de `DP-1.1` y `DP-1.2` sirven de actividad: escribir la expresión de
  un árbol dado y dibujar el árbol de una expresión dada.
- **Evitar:** dibujar todo. El libro mismo informa (`DP-ej-programas-reales`) que los dibujos solo
  ganan con funciones cortas; el curso dibuja expresiones de dos o tres niveles y deja el resto en
  texto.

### 4.2 Una función, varios componentes

En Clarity una función definida por casos tiene un dibujo por caso, y cada uno fija algunos
argumentos (un patrón) y deja libres los demás; el caso general deja todos libres. El intérprete
elige el componente que **mejor** coincide, sin importar el orden en que se escribieron
(`DP-ej-mejor-coincidencia`): cuenta los argumentos fijos como bits y prefiere el número mayor. El
libro lo aprovecha para tres cosas: definir por enumeración (`DP-ej-cifra-a-caracter`), dejar
funciones parciales a propósito (`DP-ej-suma-por-componentes`, sin caso general) y reemplazar
cascadas de `if` por casos (`DP-ej-talles`, `DP-ej-sin-if`).

- **MacLennan** define por enumeración, por casos y por composición (la sección 2.5 del curso sigue
  esa lista). **The Little Schemer** enseña que en `cond` el orden de las preguntas importa: la
  primera verdadera gana, y la pregunta por la lista vacía va primero.
- **En el curso:** 2.5 muestra la definición por casos en Scheme con `cond`, y el recuadro
  `::: haskell` de esa sección puede mostrar la misma función con ecuaciones por patrón, como en Haskell o
  ML. La regla de Clarity da una buena pregunta de clasificación para la práctica de 2.5: dado un
  conjunto de casos de Haskell, ordenarlos como cláusulas de `cond` para que Scheme dé lo mismo
  (`DP-Q4.2-1`, `DP-Q4.2-2`).
- **Evitar:** presentar la «mejor coincidencia» como regla de Haskell o ML: allí también gana la
  primera ecuación que coincide. Es una particularidad de Clarity.

### 4.3 Programar por números: diez pasos

Tomado de un artículo de Glaser, Hartel y Garratt, el capítulo 5 propone diez pasos para escribir
una función recursiva (`DP-ej-programar-por-numeros`): nombrarla, dar su firma, escribir ejemplos,
enumerar los casos **según el tipo** del argumento, resolver los casos simples, el general,
simplificar, probar y anotar. Su tabla de casos por tipo es el aporte más útil: para un entero, cero,
uno y otro (con el anterior o el siguiente); para una lista o cadena, vacía, unitaria y no vacía
(con la cabeza y la cola); para un par o un tipo propio, un caso por constructor.

- **The Little Schemer** llega a lo mismo con mandamientos que se descubren; **Concrete
  Abstractions** pide «pensar en una capa» y justificarlo con inducción; el plan del curso diseña la
  recursión en cuatro pasos (un ejemplo, su estructura, el resultado sobre la cola, cómo combinar).
- **En el curso:** la tabla de casos por tipo, reescrita, va en 2.8 junto a los contratos y se
  reusa en las soluciones guiadas («nombrar los casos según la forma del dato»). Los veinte
  ejercicios de `DP-5.2` coinciden casi todos con ítems que el curso ya tiene: sirven para acreditar
  la fuente, no suman enunciados nuevos.
- **Evitar:** un caso «unitario» obligatorio. El libro lo propone siempre, pero para casi todas las
  funciones sobre listas sobra; el curso lo usa solo cuando el resultado lo exige (`ultimo`, el
  máximo de una lista no vacía).

### 4.4 Recursión de cabeza y de cola, con la pila a la vista

El libro explica la diferencia con dibujos de llamadas: en la de cabeza, cada llamada espera el
valor de la siguiente y lo combina al volver (`DP-ej-factorial-de-cabeza`, con los valores que
vuelven por cada flecha); en la de cola, el resultado parcial viaja hacia adelante en un acumulador
(`DP-ej-factorial-de-cola`). Cada epígrafe dice la profundidad máxima de la pila. Después «expande»
funciones, es decir, hace trazas por sustitución (`DP-5.1-1` a `DP-5.1-4`).

- **Concrete Abstractions** cuenta lo mismo con la cadena de papel y con invariantes; **Fixnum
  Days** muestra el `let` con nombre como bucle; **MacLennan** deja la eficiencia en segundo plano.
- **En el curso:** 3.7, con un diagrama de llamadas para cada versión del factorial o de la longitud
  y la profundidad de la pila en el texto. Las expansiones de `DP-5.1` son trazas de 2.6.
- **Evitar:** «la recursión gasta pila, conviene evitarla» (`DP-Q6.1-6`). En Scheme la recursión de
  cola no gasta pila y el estándar lo exige; la razón para preferir `map` o `plegar` es la claridad.

### 4.5 Funciones como tablas

Una función finita puede escribirse como tabla: todos los pares del dominio con su valor, o solo
los casos verdaderos con un caso general falso (`DP-ej-funciones-como-tablas`). El libro lleva la
idea lejos: un arreglo es una función por extensión (`DP-ej-funcion-como-arreglo`), una base de datos
es un conjunto de funciones por extensión, y cada una equivale a una relación
(`DP-ej-funciones-como-relaciones`).

- **MacLennan** trata las funciones finitas como listas de pares y opera sobre ellas (buscar,
  extender, componer), que es lo que hace la sección 3.9.
- **En el curso:** 3.9 toma el contraste tabla completa / casos más valor por omisión; el proyecto
  I 8 (la base de datos) toma la equivalencia función-relación como idea guía (`DP-Q7.1-4`).
- **Evitar:** modificar la tabla. Clarity redefine un componente para «asignar» un elemento; en la
  Parte I se devuelve una tabla nueva.

### 4.6 Sin `if`: tablas de decisión

El capítulo 4 parte de un experimento con programadores que encontró los programas gráficos más
lentos de leer que los textuales cuando había condicionales anidados, y responde reescribiendo el
árbol de decisión sin condicionales: los rasgos y las acciones como tipos enumerados, y la decisión
como una función por extensión de combinaciones de rasgos a acciones (`DP-ej-sin-if`). El ejercicio
`DP-4.2-2` pide lo mismo con reglas propias.

- Ningún otro de los cuatro libros lo plantea así; **The Little Schemer** y **Concrete
  Abstractions** usan `cond` siempre.
- **En el curso:** una actividad de 3.9: la misma clasificación con `cond` anidados y con una lista
  de asociación, y comparar qué cambia al agregar una regla.
- **Evitar:** presentar las conclusiones del experimento como resultados generales: el libro mide
  programas propios y lo dice.

### 4.7 Ciclos sin recursión: generar y plegar, o arrastrar

El capítulo 6 pide resolver sin recursión propia problemas que ya se resolvieron con ella
(`DP-6.1`). Da dos patrones con nombre: **pregenerar** (construir la lista de 1 a n y plegarla con el
producto, `DP-ej-factorial-con-plegado`) y **arrastrar** (repetir una función sobre un par de
contador y resultado hasta que se cumple una condición, `DP-ej-factorial-con-hasta`). También muestra
que plegar por la izquierda y por la derecha con la concatenación da listas distintas
(`DP-ej-plegar-por-ambos-lados`), y escribe `zip` como trasposición con `map` (`DP-ej-zip`).

- **MacLennan** organiza el orden superior en funcionales (`map`, filtro, reducción) y escribe
  funcionales recursivos; el curso sigue ese orden en el capítulo 5.
- **En el curso:** los nombres «generar y plegar» y «arrastrar un estado» sirven en 5.6 y 5.8 para
  clasificar soluciones; `DP-6.1-2` y `DP-6.1-3` piden la misma función de dos maneras, buen formato
  para «Otras soluciones».
- **Evitar:** el factorial con variables globales (`DP-ej-factorial-con-efectos`), salvo en un
  `::: contraejemplo` de 2.3.

### 4.8 Proyectos con juegos y azar

Cada capítulo cierra con un juego: un dado, adivinar un número, piedra papel o tijera, serpientes y
escaleras, ta-te-ti que aprende. Son interactivos y usan el generador de números al azar del entorno
y variables globales.

- **Concrete Abstractions** también usa juegos (Nim), pero puros y con la jugada humana como
  argumento. **Fixnum Days** deja la entrada y la salida para más adelante.
- **En el curso:** solo las piezas puras: la tabla de quién gana (3.9), la búsqueda binaria de
  `DP-ej-adivinar` con el número elegido como argumento (3.7), y las tiradas con
  `(aleatorio semilla n)` (3.7). Los juegos completos con estado y turnos van a la Parte III.
- **Evitar:** el «hold» y las variables globales; el estado del juego entra y sale como argumento.

### 4.9 Convenciones de diagramas

Registro de cada convención de los dibujos de Clarity y si se suma a los diagramas Mermaid y DOT
del curso. Solo se proponen **agregados**. **La convención de cajas y punteros del `README.md` (car y
cdr, `'()` como puntero a tierra ⏚) no cambia**: Clarity no dibuja pares ni listas, y nada de lo que
sigue la toca.

| convención de Clarity | qué muestra | se suma al curso | cómo y dónde |
|---|---|---|---|
| Una función es una caja con varias entradas y **una sola** salida | Que una función da un valor | Sí | Nodos rectangulares para las aplicaciones en los árboles de expresión (1.4, 2.6) |
| Las flechas bajan: argumentos arriba, resultado abajo | El sentido de los datos | Sí | `flowchart TD` en Mermaid y `rankdir=TB` en DOT para los árboles de expresión; el resultado queda abajo |
| El intérprete lee desde la salida hacia arriba («orden de proceso» frente a «interpretación») | Que la evaluación la pide el resultado | Sí, en un solo lugar | Dos diagramas lado a lado en 2.6: el árbol con los datos bajando y el mismo árbol numerado en el orden en que se piden los valores; vuelve en 6.1 con la evaluación diferida |
| Orden de los argumentos en sentido horario desde la salida | Qué argumento es cuál | No como regla | El orden se escribe: rótulos `1`, `2`… en las flechas de entrada cuando importa (resta, división, `cons`) |
| Funciones de biblioteca sombreadas en gris | Qué es primitiva y qué es propia | Sí | Una clase `primitiva` (fondo gris claro, con variante oscura) para R5RS y la biblioteca del curso; las funciones del estudiante sin relleno |
| Nombre desconocido en cursiva | Un error de nombre | Sí, opcional | Borde punteado para una variable no definida en el diagrama que explica ese error (1.5) |
| Rombos alargados para parámetros, tipos y salida | La firma | Sí | Nodos con forma de estadio (`([…])` en Mermaid) para parámetros y resultado en el diagrama de un contrato (2.8) |
| Un dibujo por componente, el caso general aparte | Definición por casos | Sí | Un subgrafo por cláusula de `cond` en 2.5 y 4.1, numerados en el orden de Scheme, con el caso `else` al final |
| La llamada recursiva como caja de borde grueso con el nombre de la propia función | Dónde se repite | Sí | Una clase `recursiva` (borde grueso) para la llamada a sí misma en 1.8 y en los diagramas del capítulo 3 |
| Árbol de llamadas con los valores que vuelven y la profundidad de pila en el epígrafe | Recursión de cabeza frente a cola | Sí | En 3.7: flechas punteadas de vuelta con el valor en la de cabeza; cadena sin vuelta, con el acumulador en cada flecha, en la de cola; la profundidad en el texto que sigue al diagrama |
| Ventana de constructores: cajas y rombos punteados, fondo propio | Un tipo con sus variantes | Sí, adaptada | En 4.1: el tipo como nodo de borde punteado y cada variante como hijo con sus campos; los nombres en minúscula, como los símbolos de Scheme (sin la regla de mayúsculas de Clarity) |
| Ventana de red: quién usa a quién | Dependencias de un programa | Sí | Grafo de llamadas en DOT (`rankdir=BT`: las que habilitan abajo, las que dependen arriba) para los proyectos I 7 a I 10 y en 2.5 para un programa de tres o cuatro funciones |
| Puntos de unión que doblan, saltan o cruzan flechas; agrupar entradas | Dibujos sin cruces | No | Graphviz y Mermaid trazan las flechas solos; se conserva solo el criterio: si un diagrama tiene cruces o flechas hacia arriba, se parte en dos |
| Colores por grupo, permanentes o de sesión | Partes de un programa | Sí, con mesura | Subgrafos con un fondo suave en los grafos de llamadas de los proyectos; el grupo también lleva un rótulo, para no depender solo del color y verse en el tema claro y el oscuro |
| Ventana de anotaciones y anotación «por transparencia» | La semántica informal junto al dibujo | No en el dibujo | El curso ya pone propósito y ejemplos en el contrato (2.8); el diagrama no repite texto |
| Diagrama de estructura de procesos: «se compone de», «luego», «repetir» | Descomposición de un problema | Sí | Árbol de descomposición en Mermaid en 2.5 y en soluciones guiadas largas (la escritura de un entero de `DP-ej-diagrama-de-proceso` es un buen primer caso) |
| Mapas mentales | Ideas sin orden | No | El `## Resumen` de cada capítulo es una tabla |
| El condicional dibujado como conmutador, invertido respecto de un diagrama de flujo | Que `if` elige un valor, no un camino | No | El curso no dibuja `if` como diagrama de flujo; una decisión se muestra como tabla o como subgrafos por caso |

### 4.10 Resumen: rasgo y lugar

| rasgo | lugar en el curso |
|---|---|
| El programa como plano formal, datos que bajan | Árboles de expresión en 1.4; reducción en cajas en 2.6 |
| Orden de proceso frente a orden de interpretación | Par de diagramas en 2.6; retomado en 6.1 |
| Una función, varios componentes | 2.5 (`cond` y recuadro `::: haskell`); práctica de ordenar cláusulas |
| Tabla de casos por tipo de dato | 2.8; soluciones guiadas |
| Pila a la vista: cabeza frente a cola | 3.7, con diagramas de llamadas |
| Expandir una función | Trazas de 2.6 |
| Funciones como tablas y como relaciones | 3.9; proyecto I 8 |
| Decidir sin `if` | Actividad de 3.9 |
| Generar y plegar, arrastrar un estado | 5.6 y 5.8; «Otras soluciones» |
| `zip` como trasposición con `map` | 5.2 |
| Juegos y azar | Piezas puras en 3.7 y 3.9; juegos completos en la Parte III |
| Convenciones de diagramas | 1.4, 1.8, 2.5, 2.6, 2.8, 3.7, 4.1 y proyectos I 7–I 10, según la tabla de 4.9 |

## 5. Cifras

### Filas por capítulo del libro

| Capítulo | Ejercicios | Preguntas | Ejemplos | Filas | Parte I | II | III | Fuera |
|---|---|---|---|---|---|---|---|---|
| 1. Why Schematic Functional Programming? | 17 | 13 | 5 | 35 | 26 | 0 | 0 | 9 |
| 2. Making Changes | 21 | 17 | 7 | 45 | 32 | 1 | 0 | 12 |
| 3. In Pursuit of Elegance | 32 | 14 | 7 | 53 | 51 | 0 | 0 | 2 |
| 4. Mind Maps and Mechanisms | 13 | 16 | 10 | 39 | 27 | 0 | 0 | 12 |
| 5. Functional Thinking | 31 | 12 | 6 | 49 | 40 | 0 | 6 | 3 |
| 6. Thinking Practically | 7 | 7 | 14 | 28 | 26 | 0 | 1 | 1 |
| 7. Side Effect Programming and Schematic Design | 5 | 7 | 9 | 21 | 19 | 1 | 1 | 0 |
| 8. Adult Things | 0 | 0 | 7 | 7 | 0 | 1 | 0 | 6 |
| 9. Higher-Order Programming and Lower Level Activity | 0 | 0 | 4 | 4 | 1 | 0 | 0 | 3 |
| 10. Programming with Uncertainty | 0 | 0 | 4 | 4 | 0 | 0 | 0 | 4 |
| Apéndices | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 1 |
| **Total** | **126** | **86** | **74** | **286** | **222** | **3** | **8** | **53** |

«Ejercicios» cuenta las filas `DP-N.M-k` y `DP-1.2` y, en el capítulo 1, las dos preguntas que piden
un valor (`DP-Q1.1-1`, `DP-Q1.1-2`); «Ejemplos», las filas `DP-ej-…`. Ninguna fila va a la Parte IV.
Por tipo: 119 ejercicios, 7 de predecir, 86 preguntas y 74 ejemplos. Dificultad: 191 filas de (1),
79 de (2) y 16 de (3).

### Filas por capítulo del curso

| Capítulo del curso | Filas | Secciones |
|---|---|---|
| I 1 | 43 | 1.1: 2, 1.2: 4, 1.3: 11, 1.4: 9, 1.5: 7, 1.6: 4, 1.8: 6 |
| I 2 | 43 | 2.1: 5, 2.2: 1, 2.3: 7, 2.4: 1, 2.5: 16, 2.6: 3, 2.8: 10 |
| I 3 | 63 | 3.2: 3, 3.3: 2, 3.4: 9, 3.5: 4, 3.6: 2, 3.7: 28, 3.8: 1, 3.9: 14 |
| I 4 | 30 | 4.1: 25, 4.2: 1, 4.4: 1, 4.7: 3 |
| I 5 | 30 | 5.1: 6, 5.2: 6, 5.3: 5, 5.5: 1, 5.6: 10, 5.8: 1, 5.9: 1 |
| I 6 | 5 | 6.1: 1, 6.2: 3, 6.6: 1 |
| I 7 | 1 | Grafos Y/O como búsqueda (`DP-ej-grafo-y-o`, práctica 7-4-06) |
| I 8 | 6 | La base de datos: funciones como relaciones, el modelo de talles, la factura |
| I 9 | 0 | — |
| I 10 | 1 | Leer un dato reconociendo su tipo (`DP-4.1-8`) |
| II | 3 | Secuenciación, archivos como listas |
| III | 8 | Serpientes y escaleras y ta-te-ti, con estado y turnos |
| fuera | 53 | Ver «Motivos de "fuera"» |

Las cargas fuertes son 3.7 (acumuladores, cifras, recursión de cola: 28 filas, muchas de ellas
lecturas y escrituras de números que se vuelven funciones de lista de caracteres a número y de
número a cadena) y 4.1 (tipos enumerados, fechas y coordenadas: 25 filas). El capítulo 6 del curso
recibe poco, porque el libro trata la evaluación diferida solo en preguntas.

### Duplicados

40 filas remiten a 45 ítems de otras fuentes (57 citas); 34 de esas citas llevan `[?]`. Las más
firmes:

- **L-99:** `L-99 P04` (contar, `DP-3.2-2` y `DP-5.2-8`), `L-99 P21` (insertar en una posición,
  `DP-5.2-15`), `L-99 P22` (rango, `DP-5.2-20`), `L-99 P97` (sudoku, `DP-ej-sudoku`); con `[?]`,
  `L-99 P01` (el último) y `L-99 P28` (ordenar).
- **MacLennan:** `ML-3.7` (longitud), `ML-3.17` (pertenencia), `ML-1.8` (suma de Peano, junto a
  `HtDP2e-ej-150`), `ML-3.72` y `TSPL-2.8.7` (trasposición con `map`, `DP-ej-zip`), `ML-1-ej4`
  (negación por enumeración).
- **Fixnum Days:** `TYS-6-ej1` (factorial), `TYS-6.4-ej3` (sumar dos listas posición a posición).
- **Concrete Abstractions:** `CA-ej-factorial`, `CA-ej-factorial-iterativo` y
  `CA-ej-invariante-factorial` (las dos formas del factorial del capítulo 5).
- **Otros cursos:** `61A-LIB-rps` (piedra, papel o tijera), `UA-P04-E2a` (insertar en una
  posición), `HtDP2e-mp-29.1` (camino en un grafo), `TFP-ej-fib-ecuaciones` y
  `PY-fa22-disc10.vir-fib` (Fibonacci).

Dentro del banco, `DP-5.2` repite casi entero a `DP-3.2` (los diez ejercicios de listas aparecen en
los dos capítulos) y `DP-6.1` repite cuatro de `DP-5.2` sin recursión: se fusionan en un solo ítem
del curso que acredita los tres ids.

### Motivos de "fuera"

| Motivo | Filas |
|---|---|
| El entorno y la notación de Clarity (archivos, memorias, menús, uniones, colores, introspección) | 26 |
| Diálogo y salida por consola (preguntas al usuario, eco, formato de impresión, dibujo de tableros) | 12 |
| Interfaz gráfica, redes, bibliotecas en C, redefinir funciones en ejecución, referencia de biblioteca | 6 |
| Temas ajenos a la Parte I (estadística bayesiana, teoría de juegos y de la información, desborde de enteros, gramática de Faith) | 6 |
| Texto sin programa (mapas mentales, estudio empírico, papel de los modelos) | 3 |
| **Total** | **53** |
