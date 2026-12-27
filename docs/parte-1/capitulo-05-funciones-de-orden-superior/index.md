---
prev:
  text: "4.7 Grafos"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-7
next:
  text: "5.1 Funciones como valores"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-1
---

# Capítulo 5 — Funciones de orden superior

Los capítulos 3 y 4 escribieron muchas funciones que se parecen demasiado. `cuadrados`, `mitades` y
`sucesores` recorren una lista de la misma manera y solo cambian la cuenta que le hacen a cada
elemento. Los filtros cambian solo la pregunta que decide si un elemento queda; las sumas, los
productos y los máximos, solo la operación que junta los resultados y el valor de la lista vacía.
Cada vez se volvió a escribir la recursión entera, para que su forma se aprendiera de memoria. Este
capítulo da el paso siguiente: la parte que cambia pasa a ser un **argumento**, y la recursión se
escribe una sola vez.

Para eso hace falta tratar a un procedimiento como a cualquier otro valor: darle un nombre, pasarlo
como argumento, devolverlo como resultado y guardarlo en una lista. Una función que recibe funciones
o devuelve una función se llama **de orden superior**. El capítulo empieza por esa idea y por la
primera de esas funciones, `map`, que sale de las tres transformaciones de arriba. Sigue con la
manera de encontrar el patrón común de dos funciones y de convertirlo en una sola; con las funciones
que se arman fijando un argumento de otra; con `filtrar`, que recibe la pregunta; con la composición;
y con los plegados, que reciben la operación con que se junta una lista o un árbol. Después
aparecen las funciones que construyen funciones, los datos hechos de funciones y los funcionales
definidos por recursión. El capítulo termina con la búsqueda: generar todos los candidatos de un
problema y quedarse con los que cumplen, como en el acertijo de las ocho reinas.

El recorrido sigue el capítulo 6 de *Functional Programming: Practice and Theory*, de Bruce
MacLennan, con su enfoque de siempre: cada abstracción sale de dos o tres funciones concretas que ya
están escritas, nunca al revés. De *Concrete Abstractions*, de Hailperin, Kaiser y Knight, vienen las
fábricas de procedimientos y los juegos en los que una estrategia es una función; de *The Little
Schemer*, la manera de abstraer una familia entera de funciones con un solo argumento nuevo. De
«Why Functional Programming Matters», de John Hughes, viene la razón de fondo: las funciones de
orden superior son el pegamento con que un programa se arma a partir de piezas pequeñas, escritas y
probadas por separado. Como en los capítulos anteriores, nada se modifica: las funciones que se
pasan y se devuelven son puras, y cada resultado es un valor nuevo.

El capítulo cierra con la presentación de los cuatro proyectos de los capítulos 7 a 10. El que se
elija se empieza esta semana.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- tratar un procedimiento como un valor: nombrarlo, pasarlo como argumento, devolverlo como
  resultado y guardarlo en una lista o en un registro;
- escribir el contrato de una función que recibe o devuelve funciones, con firmas como
  `(a -> b) (lista-de a) -> (lista-de b)`;
- reconocer la parte que cambia entre dos o tres funciones de primer orden, y convertirla en un
  parámetro;
- escribir y usar `mapeo`, `filtrar`, `plegar-derecha` y `plegar-izquierda`, y con ellas reescribir
  sin recursión funciones de los capítulos 3 y 4;
- fijar un argumento de una función, y pasar de una función de varios argumentos a una cadena de
  funciones de un argumento cada una (currificación);
- componer funciones, y construir funciones nuevas a partir de otras sin nombrar sus argumentos;
- representar un dato con funciones, como un conjunto representado por su pregunta de pertenencia;
- definir funcionales por recursión, como la función que aplica otra n veces;
- resolver un problema de búsqueda generando sus candidatos y quedándose con los que cumplen.

::: info Tiempo estimado

- Leer las secciones 5.1 a 5.9, ejecutar y modificar sus ejemplos y hacer las actividades:
  **4 h 21 min**. Las secciones llevan de 23 min (la 5.8) a 38 min (la 5.2, con la receta de
  abstracción).
- Resolver los 13 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 15 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h 35 min**.
- Resolver ejercicios de las páginas de práctica: **4 h**. Cada página propone un recorrido de una
  hora, y las cuatro horas alcanzan para cuatro de ellos.
- Total: unas **11 h 35 min**, más el comienzo del proyecto elegido (ver «Proyectos»).

:::

Como en los capítulos 2 a 4, los ejercicios marcados con ★ están en el texto de cada sección, en el
lugar donde se usan. Los demás están en la **página de práctica** de la sección, enlazada al final
del texto y ordenada por dificultad. Las páginas de práctica tienen más ejercicios de los que entran
en la semana: son también práctica de repaso. Las soluciones, explicadas paso a paso, están en una
página aparte para cada sección.

## Secciones

- [5.1 Funciones como valores](./seccion-5-1.md): un procedimiento se nombra, se pasa, se devuelve y
  se guarda en una lista como un número; `'(cubo cuadrado)` frente a `(list cubo cuadrado)`;
  `dos-veces`, que recibe y devuelve una función; de `cuadrados`, `mitades` y `sucesores` a
  `mapeo`, y las firmas de orden superior; la derivada como función que devuelve otra; estrategias
  de juego como funciones del estado.
- [5.2 Abstracción funcional](./seccion-5-2.md): `lambda` sin nombre; la receta de abstracción,
  que convierte en parámetros las diferencias entre dos funciones; `sumatoria`, `copias-juntadas`
  e `insertado-segun`; `map` sobre listas anidadas y sobre los hijos de un árbol n-ario, sin la
  función del bosque; las combinaciones de k elementos y `mapeo-aplanado`.
- [5.3 Secciones y currificación](./seccion-5-3.md): fábricas de procedimientos que devuelven
  funciones armadas con sus datos; secciones, que fijan un argumento de una función de dos
  (`seccion-izquierda` y `seccion-derecha`); `currificar` y la aplicación parcial; `aplicada-si`;
  ordenar con el comparador como argumento, con una mezcla estable y con `sort`.
- [5.4 Filtrar](./seccion-5-4.md): `filtrar`, que R5RS no trae, con la pregunta como argumento, y lo
  que se sabe de cualquier filtro; `alguno?` y `todos?`, y lo que dan con la lista vacía; generar y
  filtrar, con los árboles completamente balanceados; las listas por comprensión de Haskell.
- [5.5 Componer y construir](./seccion-5-5.md): `componer` y las tuberías de `filtrar` y `map`;
  la construcción, que aplica varias funciones al mismo argumento; colchas de texto que se giran y
  se apilan; definiciones a nivel de funciones, sin nombrar los datos; la tabla de verdad de n
  variables.
- [5.6 Reducir y acumular](./seccion-5-6.md): `plegar-derecha` y `plegar-izquierda`, cuándo dan lo
  mismo y el `acumula` de la cátedra; el capítulo 3 reescrito con ellas; la sumatoria como tubería;
  `plegar-arbol` para árboles binarios y n-arios; consultas sobre registros.
- [5.7 Funciones constantes, construcción condicional y datos hechos de funciones](./seccion-5-7.md):
  `constante`, `identidad` y `condicional`; la tabla de frecuencias; un conjunto como su pregunta de
  pertenencia, figuras y el conjunto de los que no se contienen; secuencias y estados que responden
  mensajes.
- [5.8 Funcionales recursivos](./seccion-5-8.md): `repetida`, la función aplicada n veces, como
  fábrica con un `define` interno y como composición; `map` como ecuación entre funciones; la mejora
  iterativa y el método de Newton; iterar, «mientras» y desplegar.
- [5.9 Búsqueda](./seccion-5-9.md): generar y probar con `mapeo-aplanado` y `filtrar`; la lista de
  éxitos; las n reinas columna por columna, podando con la prueba; las permutaciones; la mejor caja
  de bombones que no pasa de un peso, usando o descartando cada clase; la presentación de los
  proyectos de los capítulos 7 a 10.

## Proyectos

Los capítulos 7 a 10 son cuatro proyectos integradores, uno por capítulo. Cada uno se divide en
etapas, una por sección, cada etapa con sus pruebas de Verificar, y empieza con la lista de las
secciones que supone. Se elige uno, y se empieza en la semana 5, la de este capítulo, para que no
cargue entero la semana 6. La sección 5.9 los presenta en
«[Los proyectos de los capítulos 7 a 10](./seccion-5-9.md#los-proyectos-de-los-capitulos-7-a-10)»;
aquí se dice qué toma cada uno de este capítulo y cuándo se lo puede empezar.

**Capítulo 7, rutas en un mapa.** Es el proyecto de la búsqueda. Toma el grafo de la sección 4.7,
con la distancia y los kilómetros de tierra de cada tramo, y lleva hasta el final una idea que la
sección 5.9 deja planteada: el recorrido en profundidad y el recorrido en anchura son una misma
función de orden superior, que recibe la manera de armar la agenda de caminos por explorar. Supone
las secciones 3.9, 4.7 y 5.4 a 5.6, así que se puede empezar apenas se terminan los plegados. Solo
su parte optativa, un flujo de caminos ordenados por longitud, espera a la sección 6.3.

**Capítulo 8, una base de datos.** Es el proyecto de las consultas. Las «Consultas sobre registros»
de la sección 5.6 eligen filas con `filtrar`, eligen columnas con `map` y resumen con un plegado;
aquí se hace lo mismo con los registros de un dominio entero (un torneo, una biblioteca, una
planilla de notas), con consultas armadas por funciones que devuelven funciones y con el formato del
ejercicio 4 de los parciales de FRSF. Supone las secciones 3.9, 4.1 y 5.3 a 5.6; solo la pregunta
final, sobre una lista infinita, espera a la sección 6.3.

**Capítulo 9, un reductor del cálculo lambda.** Es el proyecto de los términos como datos: leerlos
en la notación de la cátedra, encontrar sus variables libres y sus redex, sustituir sin capturar
variables y reducir paso a paso en orden normal y en orden aplicativo, con un tope de pasos para los
términos que no terminan. Los términos se recorren como las listas anidadas de la sección 4.5, con
las herramientas de todo este capítulo. Supone la sección 4.5, el capítulo 5 y las secciones 6.4 a
6.7, que se pueden leer antes que el resto del capítulo 6, porque solo suponen el capítulo 1 y el
modelo de sustitución del capítulo 2: quien elige este proyecto empieza por ellas.

**Capítulo 10, un evaluador de expresiones.** Es el proyecto de los programas como datos. La
sección 4.6 calculaba el valor de una expresión sustituyendo sus variables; aquí se evalúa con un
entorno, una lista de asociación, y cada operador se busca en una tabla que lo asocia con el
procedimiento que lo calcula, como en el ejercicio
[5-1-09](./practica-5-1.md#ejercicio-5-1-09). Siguen el `if`, la derivación simbólica con
simplificación, la lectura de las notaciones posfija e infija y los errores como símbolos. Supone
las secciones 3.9, 4.1 y 4.6 y el capítulo 5, y nada del capítulo 6.

## Ejercicios

Los ejercicios marcados con ★ son el recorrido mínimo de la semana, 13 en total, y están en el
texto de las secciones 5.1 a 5.9, en el lugar donde se usan. La lista siguiente los enlaza allí, en
el orden en que aparecen, con su dificultad: (1) se resuelve con lo que presenta la sección, (2) pide
combinar ideas o una recursión menos directa, y (3) pide elaboración propia. Cada sección tiene
además su página de práctica, ordenada por dificultad, y su página de soluciones, explicadas paso a
paso; conviene leerlas después de intentar el ejercicio.

- **5.1 Funciones como valores** ([práctica](./practica-5-1.md), [soluciones](./soluciones-5-1.md)):
  - [5-1-01](./seccion-5-1.md#ejercicio-5-1-01) `mapeo`, y una transformación de 3.5 sin
    recursión (1)
  - [5-1-02](./seccion-5-1.md#ejercicio-5-1-02) Predecir con funciones como valores (1)
- **5.2 Abstracción funcional** ([práctica](./practica-5-2.md), [soluciones](./soluciones-5-2.md)):
  - [5-2-01](./seccion-5-2.md#ejercicio-5-2-01) `arbol-mapeo` para árboles n-arios (2)
- **5.3 Secciones y currificación** ([práctica](./practica-5-3.md),
  [soluciones](./soluciones-5-3.md)):
  - [5-3-01](./seccion-5-3.md#ejercicio-5-3-01) `quienes-hacen`, la búsqueda que se devuelve (2)
  - [5-3-02](./seccion-5-3.md#ejercicio-5-3-02) Ordenar listas por longitud (2)
- **5.4 Filtrar** ([práctica](./practica-5-4.md), [soluciones](./soluciones-5-4.md)):
  - [5-4-01](./seccion-5-4.md#ejercicio-5-4-01) `particion` y `rechazados`, con `filtrar` (1)
- **5.5 Componer y construir** ([práctica](./practica-5-5.md), [soluciones](./soluciones-5-5.md)):
  - [5-5-01](./seccion-5-5.md#ejercicio-5-5-01) `encadenada`, `mapeo-encadenado` y
    `filtro-de-todos` (2)
  - [5-5-02](./seccion-5-5.md#ejercicio-5-5-02) La tabla de verdad de n variables (2)
- **5.6 Reducir y acumular** ([práctica](./practica-5-6.md), [soluciones](./soluciones-5-6.md)):
  - [5-6-01](./seccion-5-6.md#ejercicio-5-6-01) El capítulo 3 con plegados, y restas por los dos
    lados (2)
  - [5-6-02](./seccion-5-6.md#ejercicio-5-6-02) `reduccion-izquierda` (2)
- **5.7 Funciones constantes, construcción condicional y datos hechos de funciones**
  ([práctica](./practica-5-7.md), [soluciones](./soluciones-5-7.md)):
  - [5-7-01](./seccion-5-7.md#ejercicio-5-7-01) `mapeo-condicional` (2)
- **5.8 Funcionales recursivos** ([práctica](./practica-5-8.md), [soluciones](./soluciones-5-8.md)):
  - [5-8-01](./seccion-5-8.md#ejercicio-5-8-01) `repetida` por composición, y el cuadrado
    repetido (2)
- **5.9 Búsqueda** ([práctica](./practica-5-9.md), [soluciones](./soluciones-5-9.md)):
  - [5-9-01](./seccion-5-9.md#ejercicio-5-9-01) Permutaciones (2)

Las páginas de práctica tienen 248 ejercicios más: muchos más de los que caben en la semana, porque
reúnen todo el material de las fuentes y sirven también de repaso. Cada página abre con un recorrido
sugerido de tres ejercicios para una hora, que se listan aquí. Los nueve suman unas 9 h, más que las
cuatro horas de práctica de la semana: se empieza por los de las secciones 5.3 a 5.6, en las que se
apoyan los proyectos, o por los de las secciones que más costaron, y el resto queda para repasar. Todos
tienen solución y pruebas.

- 5.1: [5-1-07](./practica-5-1.md#ejercicio-5-1-07-tablas) Conversiones con `map` (1),
  [5-1-12](./practica-5-1.md#ejercicio-5-1-12) Estrategias simples de Nim (1) y
  [5-1-17](./practica-5-1.md#ejercicio-5-1-17-tablas) Firmas de orden superior (2)
- 5.2: [5-2-06](./practica-5-2.md#ejercicio-5-2-06) La receta de abstracción (1),
  [5-2-02](./practica-5-2.md#ejercicio-5-2-02) Sumatorias con `sumatoria` (1) y
  [5-2-16](./practica-5-2.md#ejercicio-5-2-16) `map` en listas anidadas (2)
- 5.3: [5-3-17](./practica-5-3.md#ejercicio-5-3-17) Secciones en lugar de `lambda` (2),
  [5-3-12](./practica-5-3.md#ejercicio-5-3-12) Números que se verifican solos (2) y
  [5-3-18](./practica-5-3.md#ejercicio-5-3-18) Ordenar según un criterio (2)
- 5.4: [5-4-14](./practica-5-4.md#ejercicio-5-4-14) Tomar y descartar mientras (2),
  [5-4-20](./practica-5-4.md#ejercicio-5-4-20) Simétricos y balanceados (2) y
  [5-4-12](./practica-5-4.md#ejercicio-5-4-12) Filtrar transacciones (2)
- 5.5: [5-5-04](./practica-5-5.md#ejercicio-5-5-04) `componer`, a mano (1),
  [5-5-06](./practica-5-5.md#ejercicio-5-5-06) Tuberías sin recursión (1) y
  [5-5-10](./practica-5-5.md#ejercicio-5-5-10-tablas) Giros y molinete (1)
- 5.6: [5-6-11](./practica-5-6.md#ejercicio-5-6-11) Cuándo coinciden los dos plegados (2),
  [5-6-15](./practica-5-6.md#ejercicio-5-6-15) Completar plegados (2) y
  [5-6-16](./practica-5-6.md#ejercicio-5-6-16) Consultas con plegados (2)
- 5.7: [5-7-03](./practica-5-7.md#ejercicio-5-7-03) `condicional` en Scheme (1),
  [5-7-05](./practica-5-7.md#ejercicio-5-7-05) Conjuntos como predicados, en Scheme (1) y
  [5-7-08](./practica-5-7.md#ejercicio-5-7-08) Usar las secuencias (1)
- 5.8: [5-8-04](./practica-5-8.md#ejercicio-5-8-04) Usos de `repetida` (2),
  [5-8-07](./practica-5-8.md#ejercicio-5-8-07) Iterados (2) y
  [5-8-06](./practica-5-8.md#ejercicio-5-8-06) Mejora iterativa (2)
- 5.9: [5-9-04](./practica-5-9.md#ejercicio-5-9-04) Suma de subconjunto (2),
  [5-9-10](./practica-5-9.md#ejercicio-5-9-10) Amigo invisible (2) y
  [5-9-14](./practica-5-9.md#ejercicio-5-9-14) Sudoku (2)

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 5.1 Funciones como valores | Un procedimiento es un valor como un número: se nombra, se pasa, se devuelve y se guarda en una lista; `'(cubo cuadrado)` guarda símbolos, `(list cubo cuadrado)` guarda procedimientos; de tres transformaciones a `mapeo`, con la operación como argumento; la firma de una función de orden superior, con flechas adentro; funciones que devuelven funciones, como `dos-veces` y la derivada; una estrategia de juego como función del estado |
| 5.2 Abstracción funcional | `lambda` sin nombre, escrita donde se usa; la receta de abstracción: comparar dos funciones, marcar lo que cambia y convertirlo en parámetro; `sumatoria`, `copias-juntadas` e `insertado-segun`; `map` sobre los hijos de un árbol n-ario, que reemplaza a la función del bosque; las combinaciones de k elementos y `mapeo-aplanado` |
| 5.3 Secciones y currificación | Fábricas de procedimientos, que devuelven funciones armadas con sus datos; una sección fija un argumento de una función de dos, y el lado importa; currificar es pasar de una función de varios argumentos a una cadena de funciones de uno; `aplicada-si`; ordenar con el comparador como argumento |
| 5.4 Filtrar | `filtrar` recibe la pregunta; lo que vale para cualquier filtro, leído en sus cláusulas; la partición sin recursión; `alguno?` y `todos?`, y lo que dan con la lista vacía; generar todos los candidatos y filtrar los que cumplen; las listas por comprensión de Haskell |
| 5.5 Componer y construir | `componer` y las tuberías de `filtrar` y `map`; la composición es asociativa; la construcción aplica varias funciones al mismo argumento; colchas de texto armadas con dos primitivas; definir a nivel de funciones, sin nombrar los datos, y cuándo conviene; la tabla de verdad de n variables |
| 5.6 Reducir y acumular | `plegar-derecha` recibe el elemento y el resultado del resto; `plegar-izquierda`, lo acumulado y el elemento; cuándo dan lo mismo, y la reducción en árbol; el capítulo 3 reescrito con plegados; la sumatoria como tubería de generar, transformar y plegar; `plegar-arbol` para árboles binarios y n-arios; elegir filas, elegir columnas y resumir |
| 5.7 Funciones constantes, construcción condicional y datos hechos de funciones | `constante`, `identidad` y `condicional`, piezas para armar funciones sin `lambda`; un conjunto representado por su pregunta de pertenencia, y el conjunto de los que no se contienen; secuencias y estados que responden mensajes: un dato hecho de un procedimiento |
| 5.8 Funcionales recursivos | `repetida`, la función aplicada n veces, con un `define` interno y como composición; `map` como ecuación entre funciones, y por qué el orden aplicativo necesita la `lambda`; la mejora iterativa y el método de Newton; iterar, «mientras» y desplegar |
| 5.9 Búsqueda | Generar y probar; la lista de éxitos, en la que una rama muerta devuelve `()`; las n reinas, columna por columna, podando con la prueba; las permutaciones; la mejor caja de bombones, usando o descartando cada clase, y por qué la elección voraz no alcanza |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Un procedimiento es un valor más: se pasa, se devuelve y se guarda como un número o una lista, y su
  firma lo dice con una flecha.
- Cuando dos funciones se parecen, la parte que cambia se convierte en un argumento, y el recorrido se
  escribe una sola vez: `map` transforma, `filtrar` elige y los plegados juntan.
- Una función que devuelve otra guarda los datos con que se la armó: las fábricas, las secciones y la
  currificación arman funciones nuevas sin escribir su cuerpo.
- Componer piezas chicas, como en una tubería, reemplaza a muchas recursiones escritas a mano, y las
  leyes de esas piezas, como la asociatividad, permiten razonar sin mirar los datos.
- Un dato también puede ser una función: un conjunto como su pregunta de pertenencia, una secuencia
  como el procedimiento que responde mensajes.
- Buscar es generar todos los candidatos y quedarse con los que cumplen; podar a tiempo evita generar
  los que no pueden cumplir.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| Un procedimiento como valor, y las firmas con flechas (5.1) | Capítulo 6: en el cálculo lambda todo es una función (6.4), y los booleanos, los pares y los números se codifican con funciones (6.6), con el tipo `(a -> a) -> a -> a` del numeral de Church en el recuadro de Haskell; capítulo 10: la tabla que asocia cada operador con el procedimiento que lo calcula; Parte III: los procedimientos como valores de retorno, con el método de Newton y el punto fijo de *Structure and Interpretation of Computer Programs* |
| La receta de abstracción y la `lambda` sin nombre (5.2) | Capítulo 6: la `lambda` de Scheme frente a la abstracción $\lambda x.M$ (6.4), y la recursión sin nombres, que abstrae la función que se llama a sí misma hasta llegar a un combinador (6.7) |
| Las secciones y la currificación (5.3) | Capítulo 6 (6.4): una abstracción del cálculo lambda tiene un solo parámetro, y varios se escriben currificando; `let` como abstracción aplicada; en Haskell todas las funciones están currificadas; capítulo 8: consultas armadas por funciones que devuelven funciones |
| `filtrar`, generar y filtrar, y las listas por comprensión (5.4) | Capítulo 6: `filtrar-flujo` y la criba de Eratóstenes como cadena de filtros sobre un flujo, y las comprensiones infinitas de Haskell (6.3); los lemas de `filtrar`, demostrados por inducción (6.8); capítulos 7 y 8: los caminos que cumplen una condición y las filas que se eligen |
| `componer`, las tuberías y las definiciones sin nombrar los datos (5.5) | Capítulo 6 (6.8): la asociatividad de `componer` y las leyes de la construcción, demostradas con razonamiento ecuacional, y mapear dos veces como mapear la composición |
| Los plegados, `plegar-arbol` y las consultas sobre registros (5.6) | Capítulo 6: la tubería de la sumatoria con flujos, que calculan solo lo que hace falta, y cuáles plegados tienen sentido sobre una lista infinita (6.3); `plegar-izquierda` demostrada correcta, y la reducción por mitades (6.8); capítulo 8: elegir filas, elegir columnas y resumir, sobre un dominio entero |
| `constante`, `identidad`, `condicional` y los datos hechos de funciones (5.7) | Capítulo 6 (6.6): booleanos que eligen entre dos valores y pares hechos de funciones, en Scheme y como términos; las identidades de la función constante (6.8); Parte III: el paso de mensajes y las operaciones genéricas, y los objetos con estado local, que responden mensajes y cambian |
| `repetida`, `map` como ecuación y la mejora iterativa (5.8) | Capítulo 6: el numeral de Church es la función que repite otra n veces (6.6); la evaluación perezosa, en la que la ecuación de `map` funciona tal como se escribe (6.1 y 6.2), y los iterados como un flujo infinito (6.3); el combinador Y como punto fijo de un funcional (6.7); Parte IV: el colector del ejercicio 5-8-19, que anticipa el estilo de paso de continuaciones |
| Generar y probar, y la lista de éxitos (5.9) | Capítulo 6: con la evaluación diferida, la misma búsqueda de las reinas calcula solo hasta la primera solución (6.2 y 6.3); capítulo 7: búsquedas en las que solo cambia la agenda, incluida la del mejor primero; Parte IV: el no determinismo con `amb`, la vuelta atrás con continuaciones y un Prolog pequeño |
| Los recuadros «La misma idea en Haskell / ML» (5.1 a 5.9) | Capítulo 6: la evaluación perezosa por omisión de Haskell, que explica por qué `foldr (&&) True` se detiene y `const 7 undefined` da 7 (6.2); `iterate`, `take` y las comprensiones infinitas (6.3); por qué `\x -> x x` no tiene tipo (6.7) |
