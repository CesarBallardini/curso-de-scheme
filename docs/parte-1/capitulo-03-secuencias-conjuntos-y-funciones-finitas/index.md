---
prev:
  text: "2.8 Contratos"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-8
next:
  text: "3.1 Listas como secuencias"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-1
---

# Capítulo 3 — Recursión sobre secuencias, conjuntos y funciones finitas

La sección 1.8 escribió las primeras recursiones sobre listas: la suma, la copia, el largo, el
último par. La sección 2.5 mostró que un número natural es un dato que se construye, el cero o el
sucesor de otro natural, y que de esa construcción sale una plantilla. Este capítulo junta las dos
ideas. Una lista también se construye, y de una sola manera: es la vacía, o un elemento delante de
otra lista. De esa definición sale la plantilla de casi todo lo que se escribe esta semana, y el
capítulo la llena una y otra vez, con problemas cada vez más grandes.

El recorrido es el de los capítulos 3 y 4 de *Functional Programming: Practice and Theory*, de Bruce
MacLennan. Primero, la lista como **secuencia**: sus cinco operaciones y las leyes que las ligan.
Después, una familia de recursiones, ordenadas por lo que hacen con la lista: seleccionar un
elemento, concatenar dos listas, reducir una lista a un valor, transformar o filtrar sus
elementos, generar una lista desde un número, comparar y ordenar. Son los **moldes** de recursión
que enseña la cátedra de Paradigmas de Programación de la FRSF, cada uno con su forma reconocible.
Con ellos, la sección 3.7 distingue dos maneras de calcular, el proceso recursivo y el iterativo, y
escribe el acumulador con su invariante. Al final, la lista sirve para representar dos objetos de
la matemática: los **conjuntos finitos**, con sus operaciones, y las **funciones finitas**, como
tablas que asocian una clave con un valor. La última sección, optativa, cuenta los pasos que da un
proceso y compara cuánto cuesta cada manera de calcular lo mismo.

Las recursiones se escriben siguiendo a *The Little Schemer*, de Friedman y Felleisen, y a
*Concrete Abstractions*, de Hailperin, Kaiser y Knight: una pregunta por cada caso del dato, una
versión que falla antes de la que anda, y la confianza en que la llamada recursiva ya resuelve el
resto de la lista. Nada de esto necesita formas nuevas: todo se escribe con lo que presentó el
capítulo 1.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- definir una lista como dato inductivo, la vacía o un `cons` de un elemento y otra lista, y
  escribir las leyes de `car`, `cdr`, `cons` y `null?`, con lo que R5RS agrega a cada una;
- escribir una función sobre listas a partir de la plantilla «Recursión sobre una lista», y
  reconocer en un problema cuál de los moldes de recursión le corresponde: acumular, buscar,
  transformar, filtrar o el máximo;
- seleccionar elementos por su valor o por su posición, recorriendo un número y una lista a la vez,
  y reconstruir la parte de la lista que queda antes del elemento quitado;
- concatenar e invertir listas, y recorrer dos listas a la vez;
- reducir una lista a un valor, eligiendo el neutro de la operación como respuesta para la vacía;
- generar listas a partir de números, comparar listas con la igualdad adecuada, y ordenar por
  inserción y por mezcla;
- distinguir un proceso recursivo de uno iterativo, escribir un acumulador con su invariante, y
  pasar el estado de mano en mano, como la semilla de `aleatorio`;
- representar conjuntos finitos con listas, con repetidos o sin ellos, y escribir su pertenencia,
  unión, intersección y diferencia;
- representar funciones finitas con listas de asociación: aplicarlas, extenderlas, restringirlas,
  componerlas e invertirlas;
- como ampliación, contar los pasos de un proceso devolviéndolos como valor, y comparar el orden de
  crecimiento de dos maneras de calcular lo mismo.

::: info Tiempo estimado

- Leer las secciones 3.1 a 3.9, ejecutar y modificar sus ejemplos y hacer las actividades:
  **4 h**.
- Resolver los 14 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 20 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h 20 min**.
- Resolver ejercicios de las páginas de práctica: **4 h**. Las de dificultad (1) de las secciones
  3.2 a 3.6 son las que más rinden.
- Total: **11 h 20 min**.
- La sección 3.10, «Cuánto cuesta un proceso», es una ampliación optativa: **30 min** más de lectura,
  sin ejercicios ★.

:::

Como en el capítulo 2, los ejercicios marcados con ★ están en el texto de cada sección, en el lugar
donde se usan. Los demás están en la **página de práctica** de la sección, enlazada al final del
texto y ordenada por dificultad. Las páginas de práctica tienen más ejercicios de los que entran en
la semana: son también práctica de repaso. Las soluciones, explicadas paso a paso, están en una
página aparte para cada sección.

## Secciones

- [3.1 Listas como secuencias](./seccion-3-1.md): la lista como dato inductivo, vacía o un `cons`;
  las cinco operaciones de una secuencia y sus leyes, con lo que agrega R5RS; la plantilla «Recursión
  sobre una lista» y los moldes de recursión; listas cuyos elementos son a su vez listas.
- [3.2 Seleccionar elementos](./seccion-3-2.md): el molde «buscar», un número y una lista que bajan
  juntos, quitar un elemento sin perder los anteriores, y buscar un registro por su clave.
- [3.3 Concatenar](./seccion-3-3.md): la concatenación por casos sobre la primera lista, la
  reversa, dos listas recorridas a la vez en el barajado perfecto, y la diferencia entre `cons`,
  `list` y `concatenada`.
- [3.4 Reducir](./seccion-3-4.md): el molde «acumular» y el neutro de cada operación, contar los
  que cumplen, las listas no vacías y el molde «máximo», y dos resultados reducidos a un par.
- [3.5 Transformar y filtrar elemento a elemento](./seccion-3-5.md): los moldes «transformar» y
  «filtrar», quitar todas las apariciones, insertar y sustituir, dos listas en paralelo y la
  codificación por corridas.
- [3.6 Generar, comparar y ordenar](./seccion-3-6.md): listas generadas desde un número, las
  cuatro igualdades de Scheme, y los ordenamientos por inserción y por mezcla.
- [3.7 Recursión de cola y acumuladores](./seccion-3-7.md): proceso recursivo e iterativo, la
  posición de cola, el acumulador y su invariante, la lista que sale al revés, y la semilla del azar
  que pasa de mano en mano.
- [3.8 Conjuntos finitos](./seccion-3-8.md): un conjunto por sus operaciones y sus leyes, dos
  representaciones con listas, inclusión, unión e intersección, quitar los repetidos, y los
  conjuntos ordenados, cuya unión es una mezcla.
- [3.9 Funciones finitas](./seccion-3-9.md): listas de asociación como tablas, buscar con un valor
  por omisión, extender y sobrescribir sin destruir, tablas de frecuencias, relaciones, funciones
  inyectivas y un autómata escrito como tabla de transiciones.
- [3.10 Cuánto cuesta un proceso](./seccion-3-10.md) (ampliación optativa): contar pasos con una
  función que los devuelve, la recursión en árbol, la potencia rápida, los órdenes de crecimiento, el
  costo de ordenar y el de los conjuntos y las tablas.

<!-- Al cerrar el capítulo van aquí ## Ejercicios, ## Resumen y ## Temas que se retoman. -->
