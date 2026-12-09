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
Schemer*, la manera de abstraer una familia entera de funciones con un solo argumento nuevo. Como en
los capítulos anteriores, nada se modifica: las funciones que se pasan y se devuelven son puras, y
cada resultado es un valor nuevo.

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
  **4 h 05 min**.
- Resolver los 13 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 15 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h 20 min**.
- Resolver ejercicios de las páginas de práctica: **4 h**.
- Total: unas **11 h 20 min**.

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

<!-- Al cerrar el capítulo van aquí ## Proyectos, ## Ejercicios, ## Resumen y ## Temas que se retoman. -->
