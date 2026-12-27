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
MacLennan, ampliado con árboles de cualquier cantidad de hijos, con las listas anidadas de *The
Little Schemer*, de Friedman y Felleisen, y con grafos. De *Concrete Abstractions*, de Hailperin,
Kaiser y Knight, viene el orden con que empieza: primero lo que se le pregunta a un dato, y solo
después cómo se guarda. Como en el capítulo 3, nada se modifica: cada operación devuelve una
estructura nueva, y la vieja sigue disponible tal como estaba.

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
  **4 h 33 min**. Las secciones llevan de 30 min (la 4.3) a 50 min (la 4.1); la 4.7, con los
  grafos, unos 45 min.
- Resolver los 13 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 27 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **8 h**.
- Resolver ejercicios de las páginas de práctica: **4 h**. Los recorridos sugeridos de las siete
  páginas suman unas 3 h 50 min.
- Total: unas **12 h**.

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
- [4.4 Árboles n-arios](./seccion-4-4.md): un nodo con la lista de sus hijos, que es un bosque; la
  recursión mutua entre árbol y bosque, con su plantilla doble; contar, sumar, medir la altura y
  buscar; árboles genealógicos de descendientes y árboles de directorios; los caminos de la raíz a
  cada hoja.
- [4.5 Listas anidadas como árboles](./seccion-4-5.md): una lista con listas adentro es un árbol
  cuyas hojas son los átomos; las tres preguntas y la recursión sobre el `car` y el `cdr`; contar
  átomos, aplanar, medir la profundidad, sustituir a cualquier nivel, invertir en todos los niveles
  y comparar dos S-expresiones.
- [4.6 Expresiones aritméticas](./seccion-4-6.md): una expresión es un árbol con los operadores en
  los nodos internos y los números en las hojas, escondido detrás de una barrera; su valor, con un
  `case` sobre el operador; las notaciones prefija, infija y posfija; las variables por sustitución
  y la tabla de verdad de una fórmula lógica.
- [4.7 Grafos](./seccion-4-7.md): el grafo como tabla que asocia a cada nodo sus vecinos, dirigido
  o no; de la lista de aristas a la de adyacencia; el recorrido en profundidad con los visitados como
  argumento y como resultado, y por qué la versión ingenua no termina; nodos alcanzables y un camino
  con vuelta atrás; el recorrido en anchura con una cola, y el camino más corto.

## Ejercicios

Los ejercicios marcados con ★ son el recorrido mínimo de la semana, 13 en total, y están en el
texto de las secciones 4.1 a 4.7, en el lugar donde se usan. La lista siguiente los enlaza allí, en
el orden en que aparecen, con su dificultad: (1) se resuelve con lo que presenta la sección, (2) pide
combinar ideas o una recursión menos directa, y (3) pide elaboración propia. Cada sección tiene
además su página de práctica, ordenada por dificultad, y su página de soluciones, explicadas paso a
paso; conviene leerlas después de intentar el ejercicio.

- **4.1 Registros y variantes** ([práctica](./practica-4-1.md), [soluciones](./soluciones-4-1.md)):
  - [4-1-02](./seccion-4-1.md#ejercicio-4-1-02) La hora del día en dos representaciones (2)
  - [4-1-01](./seccion-4-1.md#ejercicio-4-1-01) Figuras (2)
- **4.2 Árboles binarios** ([práctica](./practica-4-2.md), [soluciones](./soluciones-4-2.md)):
  - [4-2-01](./seccion-4-2.md#ejercicio-4-2-01) Contar hojas (1)
  - [4-2-02](./seccion-4-2.md#ejercicio-4-2-02) Nodos de un nivel (1)
  - [4-2-03](./seccion-4-2.md#ejercicio-4-2-03) ¿Es simétrico? (2)
- **4.3 Árboles binarios de búsqueda** ([práctica](./practica-4-3.md),
  [soluciones](./soluciones-4-3.md)):
  - [4-3-01](./seccion-4-3.md#ejercicio-4-3-01) ¿Es un árbol binario de búsqueda? (2)
- **4.4 Árboles n-arios** ([práctica](./practica-4-4.md), [soluciones](./soluciones-4-4.md)):
  - [4-4-01](./seccion-4-4.md#ejercicio-4-4-01) Longitud de camino interna (1)
- **4.5 Listas anidadas como árboles** ([práctica](./practica-4-5.md),
  [soluciones](./soluciones-4-5.md)):
  - [4-5-01](./seccion-4-5.md#ejercicio-4-5-01) Invertir en todos los niveles (2)
  - [4-5-02](./seccion-4-5.md#ejercicio-4-5-02-tablas) ¿Son iguales dos S-expresiones? (2)
- **4.6 Expresiones aritméticas** ([práctica](./practica-4-6.md),
  [soluciones](./soluciones-4-6.md)):
  - [4-6-01](./seccion-4-6.md#ejercicio-4-6-01) Tamaño, altura y operadores (1)
- **4.7 Grafos** ([práctica](./practica-4-7.md), [soluciones](./soluciones-4-7.md)):
  - [4-7-01](./seccion-4-7.md#ejercicio-4-7-01) Todos los caminos acíclicos (2)
  - [4-7-02](./seccion-4-7.md#ejercicio-4-7-02) Componentes conexas (2)
  - [4-7-03](./seccion-4-7.md#ejercicio-4-7-03) El grafo de un proceso productivo (2)

Las páginas de práctica tienen 167 ejercicios más: muchos más de los que caben en la semana, porque
reúnen todo el material de las fuentes y sirven también de repaso. Cada página abre con un recorrido
sugerido de tres ejercicios, que se listan aquí. Juntos suman unas 3 h 50 min, dentro de las cuatro
horas de práctica de la semana; si sobra tiempo, conviene seguir por la sección que más costó. Todos
tienen solución y pruebas.

- 4.1, unos 25 minutos: [4-1-06](./practica-4-1.md#ejercicio-4-1-06) Valores, selectores y
  errores (1), [4-1-12](./practica-4-1.md#ejercicio-4-1-12) Un intervalo y un par ordenado (1) y
  [4-1-19](./practica-4-1.md#ejercicio-4-1-19) Sumar números o errores (1)
- 4.2, unos 25 minutos: [4-2-05](./practica-4-2.md#ejercicio-4-2-05) Escribir el árbol del
  dibujo (1), [4-2-04](./practica-4-2.md#ejercicio-4-2-04) Hojas y nodos internos (1) y
  [4-2-17](./practica-4-2.md#ejercicio-4-2-17) Inorden sin concatenar (2)
- 4.3, unos 25 minutos: [4-3-03](./practica-4-3.md#ejercicio-4-3-03) El mismo conjunto, otros
  árboles (1), [4-3-02](./practica-4-3.md#ejercicio-4-3-02) El menor elemento (1) y
  [4-3-07](./practica-4-3.md#ejercicio-4-3-07) El sucesor (2)
- 4.4, unos 35 minutos: [4-4-03](./practica-4-4.md#ejercicio-4-4-03) Nodos de abajo hacia
  arriba (1), [4-4-06](./practica-4-4.md#ejercicio-4-4-06) Preorden y apariciones (2) y
  [4-4-09](./practica-4-4.md#ejercicio-4-4-09) Las sumas de los caminos (2)
- 4.5, unos 35 minutos: [4-5-04](./practica-4-5.md#ejercicio-4-5-04-tablas) Contar y quitar a
  cualquier profundidad (1), [4-5-08](./practica-4-5.md#ejercicio-4-5-08) Reducir una lista
  anidada (1) y [4-5-13](./practica-4-5.md#ejercicio-4-5-13) Solo los números, solo los pares (2)
- 4.6, unos 40 minutos: [4-6-02](./practica-4-6.md#ejercicio-4-6-02) Trazas del valor y de la
  posfija (1), [4-6-04](./practica-4-6.md#ejercicio-4-6-04-tablas) La misma calculadora en
  notación infija (2) y [4-6-06](./practica-4-6.md#ejercicio-4-6-06) Variables por
  sustitución (2)
- 4.7, unos 45 minutos: [4-7-04](./practica-4-7.md#ejercicio-4-7-04) El orden de visita, a
  mano (1), [4-7-05](./practica-4-7.md#ejercicio-4-7-05-tablas) ¿Por qué no termina? (1) y
  [4-7-07](./practica-4-7.md#ejercicio-4-7-07) Cambiar una línea (2)

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 4.1 Registros y variantes | Un dato se describe primero por lo que se le pregunta y después se elige cómo guardarlo; el registro como lista etiquetada, con constructor, un selector por campo y predicado; la regla de oro: nadie fuera de los selectores mira adentro; cambiar un campo es construir otro registro; las variantes etiquetadas y el despacho con `case`; un número o un error; los tipos que se contienen a sí mismos |
| 4.2 Árboles binarios | El árbol como lista `(valor izq der)`, con `'()` o `nil` como árbol vacío, escondido detrás de constructores y selectores para que el mismo código sirva con las dos notaciones; la plantilla «Recursión sobre un árbol», con una llamada por cada subárbol; contar, medir la altura y sumar; un árbol nuevo desde otro, como el espejo; los recorridos en preorden, inorden y posorden |
| 4.3 Árboles binarios de búsqueda | El orden como invariante que cada operación conserva; buscar bajando por un solo subárbol, con un costo que depende de la altura y no de la cantidad de nodos; insertar devuelve un árbol nuevo que comparte con el viejo los subárboles que no cambian; la forma del árbol depende del orden de llegada; ordenar con un recorrido inorden |
| 4.4 Árboles n-arios | Un nodo con la lista de sus hijos, que es un bosque; dos definiciones de datos que se nombran entre sí, y dos funciones que se llaman entre sí, una para el árbol y otra para el bosque; árboles genealógicos y árboles de directorios; los caminos de la raíz a cada hoja |
| 4.5 Listas anidadas como árboles | Una lista con listas adentro es un árbol cuyas hojas son los átomos; las tres preguntas: la lista vacía, un primero que es un átomo, un primero que es una lista; recurrir sobre el `car` y sobre el `cdr`, las subpartes de la misma naturaleza; aplanar, medir la profundidad, sustituir e invertir a cualquier nivel; la igualdad de dos S-expresiones, escrita a mano |
| 4.6 Expresiones aritméticas | Una expresión es un árbol con los operadores en los nodos internos y los números en las hojas, detrás de una barrera; su valor, con un `case` sobre el operador; las notaciones prefija, infija y posfija, que son recorridos del mismo árbol; las variables por sustitución; la tabla de verdad de una fórmula lógica |
| 4.7 Grafos | El grafo como tabla que asocia a cada nodo sus vecinos, dirigido o no, y el paso desde la lista de aristas; la búsqueda ingenua que no termina en un ciclo; el recorrido en profundidad con los visitados como argumento y como resultado; los alcanzables y un camino con vuelta atrás; el recorrido en anchura con una cola, y el camino más corto; aristas con datos |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Un dato se usa a través de su interfaz: con un constructor, selectores y predicados, la
  representación se puede cambiar sin tocar el resto del programa.
- Una función tiene un caso por cada variante del dato, y una llamada recursiva por cada parte que
  es de la misma clase que el todo: un subárbol, un hijo, el `car` de una lista anidada.
- Cuando dos definiciones de datos se nombran entre sí, como el árbol y el bosque, las funciones que
  las recorren también se llaman entre sí.
- Nada se modifica: insertar, sustituir o cambiar un campo devuelve una estructura nueva, que comparte
  con la vieja lo que no cambia, y la vieja sigue disponible.
- En un grafo, a diferencia de un árbol, un camino puede volver al mismo nodo; por eso el recorrido
  lleva consigo los visitados, y es eso lo que le asegura que termina.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| Los registros, la regla de oro y la interfaz antes que la representación (4.1) | Capítulo 5: consultas sobre listas de registros con `map`, `filtrar` y los plegados (5.4 y 5.6), y un registro representado por un procedimiento que responde a mensajes, con el que las pruebas de 4.1 pasan sin cambios (5.7); capítulo 8: el proyecto de una base de datos, con registros de un dominio entero; capítulo 10: el entorno y la tabla de operadores del evaluador; Parte II: registros con campos que se modifican en el lugar |
| Las variantes etiquetadas y el despacho con `case` (4.1) | Capítulo 5 (5.7): los valores etiquetados `izquierda` y `derecha`, y una función que aplica una de dos según la etiqueta; capítulo 6 (6.4): los términos del cálculo lambda como variantes etiquetadas; Parte III: la tabla de operaciones por tipo de *Structure and Interpretation of Computer Programs* |
| La plantilla «Recursión sobre un árbol» y la recursión mutua árbol–bosque (4.2 y 4.4) | Capítulo 5: `map` sobre los hijos de un árbol n-ario, que hace desaparecer la recursión mutua (5.2), y `plegar-arbol`, un solo recorrido que recibe qué hacer en la hoja y cómo combinar (5.6); capítulo 6 (6.8): la inducción estructural, que justifica confiar en la llamada recursiva sobre cada parte |
| Construir árboles binarios con sus constructores (4.2) | Capítulo 5: todos los árboles balanceados de n nodos, generados con `mapeo-aplanado` y filtrados con el `simetrico?` del ★ 4-2-03 (5.4) |
| Los árboles de búsqueda (4.3) | Capítulo 5 (5.1): la inserción, también la de los árboles rojinegros, con el comparador y la clave como argumentos; capítulo 6 (6.8): una propiedad de los árboles rojinegros de la práctica, demostrada por inducción |
| Las listas anidadas y las tres preguntas (4.5) | Capítulo 5: `map` sobre listas anidadas (5.2) y una S-expresión cuya clase de átomos llega como argumento; capítulo 6 (6.4): los términos del cálculo lambda, que se recorren como listas anidadas; capítulo 9: el reductor, que lee, sustituye y reduce términos |
| El valor de una expresión, las notaciones y las variables por sustitución (4.6) | Capítulo 5 (5.1): el operador de una expresión convertido en el procedimiento que lo calcula; capítulo 10: el evaluador, con un entorno en lugar de la sustitución, una tabla de operadores, el `if`, los errores como símbolos, la lectura de las notaciones posfija e infija y la derivación simbólica; capítulo 6 (6.4) y capítulo 9: la sustitución en los términos del cálculo lambda, que además debe evitar capturar variables |
| Los grafos, los visitados y los recorridos en profundidad y en anchura (4.7) | Capítulo 5: la búsqueda sobre la lista de vecinos con orden superior (5.6), el árbol de expansión mínima de un grafo con pesos (5.8) y los árboles de expansión generados y filtrados (5.9); capítulo 7: el proyecto de rutas en un mapa, con profundidad y anchura escritas como una sola búsqueda que recibe cómo armar la agenda, y la ruta más corta que no supera un máximo de tierra |
| La vuelta atrás de un camino (4.7) | Capítulo 5 (5.9): generar y probar candidatos, en las ocho reinas y la mochila; Parte IV: el no determinismo con `amb` y las continuaciones, que esconden la vuelta atrás |
| Los recuadros «La misma idea en Haskell / ML» (4.1 a 4.7) | Capítulo 5: los tipos de las funciones que reciben funciones y su polimorfismo; capítulo 6: `data` en los numerales de Church y los patrones en el razonamiento ecuacional |
