---
prev:
  text: "3.10 Cuánto cuesta un proceso"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-10
next:
  text: "4.1 Registros y variantes"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-1
---

# Capítulo 4 — Árboles y grafos

El capítulo 3 recorrió listas: secuencias de datos de una misma clase, cada uno al lado del
siguiente. Muchos datos no tienen esa forma. Un empleado tiene un nombre, una tarifa y sus horas,
tres datos de clases distintas que van juntos. Una figura es un círculo o un rectángulo, y cada una
se mide de otra manera. Un árbol genealógico tiene personas que tienen hijos, que tienen hijos; un
mapa de rutas tiene ciudades unidas entre sí, a veces en círculo. Este capítulo representa todos
esos datos con las mismas listas del capítulo 3, y los recorre con la misma idea: una función tiene
un caso por cada forma que puede tomar el dato, y se llama a sí misma sobre cada parte que es de su
misma clase.

El capítulo empieza por los **registros**, datos hechos de campos, y las **variantes**, datos que
pueden ser de una clase o de otra. Las dos ideas juntas dan los **tipos recursivos**, y el primero
que se estudia a fondo es el **árbol binario**: un árbol vacío, o un nodo con un valor y dos
subárboles. Siguen los árboles de búsqueda, que guardan un conjunto ordenado; los árboles de
cualquier cantidad de hijos; las listas anidadas, que también son árboles; y las expresiones
aritméticas, árboles cuyos nodos son operadores. El capítulo termina con los **grafos**, que
pueden tener ciclos, y con la manera de recorrerlos sin volver a pasar por el mismo lugar.

El recorrido sigue el capítulo 5 de *Functional Programming: Practice and Theory*, de Bruce
MacLennan, ampliado con árboles de cualquier cantidad de hijos y con grafos. De *Concrete
Abstractions*, de Hailperin, Kaiser y Knight, viene el orden con que empieza: primero lo que se le
pregunta a un dato, y recién después cómo se guarda. Como en el capítulo 3, nada se modifica: cada
operación devuelve una estructura nueva, y la vieja sigue disponible tal como estaba.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- definir un registro como lista etiquetada, con su constructor, un selector por campo y su
  predicado, y escribir el resto del programa sin mirar adentro del registro;
- definir un tipo con variantes, y escribir funciones que tienen una cláusula por variante;
- elegir entre varias representaciones del mismo dato sin cambiar el código que lo usa;
- representar árboles binarios con listas, y medirlos, transformarlos y recorrerlos en preorden,
  inorden y posorden;
- buscar e insertar en un árbol binario de búsqueda, devolviendo un árbol nuevo que comparte con el
  viejo lo que no cambia;
- recorrer árboles de cualquier cantidad de hijos con dos funciones que se llaman entre sí, una
  para el árbol y otra para la lista de sus hijos;
- tratar una lista anidada como un árbol, recurriendo sobre el `car` y sobre el `cdr`;
- calcular el valor de una expresión aritmética dada como árbol, y escribirla en notación prefija,
  infija y posfija;
- representar un grafo con listas de adyacencia, y recorrerlo en profundidad y en anchura sin
  entrar en un ciclo.

::: info Tiempo estimado

- Leer las secciones 4.1 a 4.7, ejecutar y modificar sus ejemplos y hacer las actividades:
  **4 h 20 min**.
- Resolver los 13 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 27 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h 47 min**.
- Resolver ejercicios de las páginas de práctica: **4 h**.
- Total: unas **11 h 45 min**.

:::

Como en los capítulos 2 y 3, los ejercicios marcados con ★ están en el texto de cada sección, en el
lugar donde se usan. Los demás están en la **página de práctica** de la sección, enlazada al final
del texto y ordenada por dificultad. Las páginas de práctica tienen más ejercicios de los que entran
en la semana: son también práctica de repaso. Las soluciones, explicadas paso a paso, están en una
página aparte para cada sección.

## Secciones

- [4.1 Registros y variantes](./seccion-4-1.md): la interfaz de un dato antes que su
  representación; registros con constructor, selectores y predicado, y la regla de oro; cambiar un
  campo construyendo otro registro; variantes etiquetadas, un número o un error, y el despacho con
  `case`; los tipos recursivos, puente a los árboles.
- [4.2 Árboles binarios](./seccion-4-2.md): el árbol como lista `(valor izq der)`, con `'()` o
  `nil` como árbol vacío, escondidos detrás de constructores y selectores; la plantilla «Recursión
  sobre un árbol»; contar, medir la altura, reflejar y recorrer en preorden, inorden y posorden.
- [4.3 Árboles binarios de búsqueda](./seccion-4-3.md): el orden como invariante; buscar bajando
  por un solo subárbol, con el costo medido por la altura; insertar devolviendo un árbol nuevo que
  comparte con el viejo lo que no cambia; construir desde una lista y ordenar con el inorden.
- 4.4 Árboles n-arios (en preparación): un nodo con la lista de sus hijos, la recursión mutua entre
  árbol y bosque, árboles genealógicos y de directorios.
- 4.5 Listas anidadas como árboles (en preparación): las S-expresiones como árboles, aplanar,
  profundidad y sustituir a cualquier nivel.
- 4.6 Expresiones aritméticas (en preparación): árboles de expresión, su valor, las notaciones
  prefija, infija y posfija, y la tabla de verdad de una expresión lógica.
- 4.7 Grafos (en preparación): listas de adyacencia, recorridos en profundidad y en anchura con los
  visitados como argumento, nodos alcanzables y caminos.

<!-- Al cerrar el capítulo van aquí ## Ejercicios, ## Resumen y ## Temas que se retoman. -->
