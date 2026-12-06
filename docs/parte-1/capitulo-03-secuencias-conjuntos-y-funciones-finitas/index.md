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
- La sección 3.10, «Cuánto cuesta un proceso», es una ampliación optativa: **40 min** más de lectura,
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

## Ejercicios

Los ejercicios marcados con ★ son el recorrido mínimo de la semana, 14 en total, y están en el
texto de las secciones 3.1 a 3.9, en el lugar donde se usan. La lista siguiente los enlaza allí, con
su dificultad: (1) se resuelve con lo que presenta la sección, (2) pide combinar ideas o una
recursión menos directa, y (3) pide elaboración propia. Cada sección tiene además su página de
práctica, ordenada por dificultad, y su página de soluciones, explicadas paso a paso; conviene
leerlas después de intentar el ejercicio.

- **3.1 Listas como secuencias** ([práctica](./practica-3-1.md), [soluciones](./soluciones-3-1.md)):
  - [3-1-01](./seccion-3-1.md#ejercicio-3-1-01) Las leyes, puestas a prueba (1)
- **3.2 Seleccionar elementos** ([práctica](./practica-3-2.md), [soluciones](./soluciones-3-2.md)):
  - [3-2-01](./seccion-3-2.md#ejercicio-3-2-01) Quitar el k-ésimo (1)
- **3.3 Concatenar** ([práctica](./practica-3-3.md), [soluciones](./soluciones-3-3.md)):
  - [3-3-01](./seccion-3-3.md#ejercicio-3-3-01) Aplanar un nivel (1)
  - [3-3-02](./seccion-3-3.md#ejercicio-3-3-02) ¿Capicúa? (1)
- **3.4 Reducir** ([práctica](./practica-3-4.md), [soluciones](./soluciones-3-4.md)):
  - [3-4-01](./seccion-3-4.md#ejercicio-3-4-01) El mínimo de una lista (1)
- **3.5 Transformar y filtrar elemento a elemento** ([práctica](./practica-3-5.md),
  [soluciones](./soluciones-3-5.md)):
  - [3-5-01](./seccion-3-5.md#ejercicio-3-5-01) Duplicar cada elemento (1)
  - [3-5-02](./seccion-3-5.md#ejercicio-3-5-02) Sin repetidos consecutivos (2)
  - [3-5-03](./seccion-3-5.md#ejercicio-3-5-03) Decodificar (2)
- **3.6 Generar, comparar y ordenar** ([práctica](./practica-3-6.md),
  [soluciones](./soluciones-3-6.md)):
  - [3-6-01](./seccion-3-6.md#ejercicio-3-6-01) Cuatro igualdades (2)
  - [3-6-02](./seccion-3-6.md#ejercicio-3-6-02) La conjetura de Goldbach (2)
- **3.7 Recursión de cola y acumuladores** ([práctica](./practica-3-7.md),
  [soluciones](./soluciones-3-7.md)):
  - [3-7-01](./seccion-3-7.md#ejercicio-3-7-01) Largo e invertida con acumulador (1)
  - [3-7-02](./seccion-3-7.md#ejercicio-3-7-02) Factores primos (2)
- **3.8 Conjuntos finitos** ([práctica](./practica-3-8.md), [soluciones](./soluciones-3-8.md)):
  - [3-8-01](./seccion-3-8.md#ejercicio-3-8-01) Sin repetidos (1)
- **3.9 Funciones finitas** ([práctica](./practica-3-9.md), [soluciones](./soluciones-3-9.md)):
  - [3-9-01](./seccion-3-9.md#ejercicio-3-9-01) Una base de ternas (2)
- **3.10 Cuánto cuesta un proceso** ([práctica](./practica-3-10.md),
  [soluciones](./soluciones-3-10.md)): sin ★; la sección es una ampliación optativa.

Las páginas de práctica tienen 328 ejercicios más, 290 de las secciones 3.1 a 3.9 y 38 de la 3.10:
muchos más de los que caben en la semana, porque reúnen todo el material de las fuentes y sirven
también de repaso. Cada página abre con un recorrido sugerido de dos o tres ejercicios, que se
listan aquí. Juntos suman unas 5 h 50 min, más que las cuatro horas de práctica de la semana: se
empieza por los de las secciones que más costaron, y el resto queda para repasar. Todos tienen
solución y pruebas.

- 3.1: [3-1-02](./practica-3-1.md#ejercicio-3-1-02) cadr, cddr y caddr a mano (1) y
  [3-1-04](./practica-3-1.md#ejercicio-3-1-04) Qué escribe el intérprete, y su diagrama (1)
- 3.2: [3-2-06](./practica-3-2.md#ejercicio-3-2-06) Alguno, todos, el primero que cumple (1),
  [3-2-08](./practica-3-2.md#ejercicio-3-2-08) Los primeros n (1) y
  [3-2-10](./practica-3-2.md#ejercicio-3-2-10) El último y todos menos el último (1)
- 3.3: [3-3-03](./practica-3-3.md#ejercicio-3-3-03) ¿cons, list o concatenada? (1),
  [3-3-06](./practica-3-3.md#ejercicio-3-3-06) Partir en dos (1) y
  [3-3-07](./practica-3-3.md#ejercicio-3-3-07) Intercalar (1)
- 3.4: [3-4-02](./practica-3-4.md#ejercicio-3-4-02) La traza de una reducción (1),
  [3-4-04](./practica-3-4.md#ejercicio-3-4-04) Todos y alguno (1) y
  [3-4-07](./practica-3-4.md#ejercicio-3-4-07) Promedios (1)
- 3.5: [3-5-05](./practica-3-5.md#ejercicio-3-5-05) Reemplazar todas (1),
  [3-5-06](./practica-3-5.md#ejercicio-3-5-06) La familia de insertar (1) y
  [3-5-27](./practica-3-5.md#ejercicio-3-5-27) Codificación modificada (2)
- 3.6: [3-6-03](./practica-3-6.md#ejercicio-3-6-03) iguales? a mano (1),
  [3-6-04](./practica-3-6.md#ejercicio-3-6-04) ¿Está ordenada? (1) y
  [3-6-24](./practica-3-6.md#ejercicio-3-6-24) Ordenar por selección (2)
- 3.7: [3-7-03](./practica-3-7.md#ejercicio-3-7-03) ¿De cola o no? (1),
  [3-7-10](./practica-3-7.md#ejercicio-3-7-10) Recorrer y dar vuelta al final (1) y
  [3-7-13](./practica-3-7.md#ejercicio-3-7-13) Horner (1)
- 3.8: [3-8-04](./practica-3-8.md#ejercicio-3-8-04) El cardinal (1),
  [3-8-05](./practica-3-8.md#ejercicio-3-8-05-tablas) La diferencia (1) y
  [3-8-21](./practica-3-8.md#ejercicio-3-8-21) Lo que falta para una receta (2)
- 3.9: [3-9-07](./practica-3-9.md#ejercicio-3-9-07) Quitar una clave (1),
  [3-9-12](./practica-3-9.md#ejercicio-3-9-12) Sumar votos (2) y
  [3-9-22](./practica-3-9.md#ejercicio-3-9-22) Un aceptador genérico (2)
- 3.10, optativa: [3-10-03](./practica-3-10.md#ejercicio-3-10-03) La suma de Gauss (1),
  [3-10-04](./practica-3-10.md#ejercicio-3-10-04) El costo de la selección (1) y
  [3-10-09](./practica-3-10.md#ejercicio-3-10-09) El mínimo sin nombrar la llamada (2), unos
  45 minutos

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 3.1 Listas como secuencias | Una lista es la vacía o un `cons` de un elemento y otra lista; las cinco operaciones de una secuencia y sus leyes, con los pares con punto que agrega R5RS; la plantilla «Recursión sobre una lista», con una pregunta por cada caso del dato; los moldes de recursión; listas cuyos elementos son listas |
| 3.2 Seleccionar elementos | El molde «buscar», que termina al encontrar y responde `#f` si no hay; un número y una lista que bajan juntos; la precondición cuando la lista es corta; quitar un elemento reconstruyendo con `cons` lo que estaba antes; un registro buscado por su clave |
| 3.3 Concatenar | `concatenada`, por casos sobre la primera lista, que copia la primera y comparte la segunda; la reversa; dos listas recorridas a la vez en el barajado perfecto; cuándo se usa `cons`, `list` o `concatenada` |
| 3.4 Reducir | El molde «acumular»: la respuesta para la vacía es el neutro de la operación; contar los que cumplen; la lista no vacía como otra definición de datos, con el molde «máximo»; dos resultados en un solo recorrido, reducidos a un par |
| 3.5 Transformar y filtrar elemento a elemento | El molde «transformar», un `cons` por cada elemento; el molde «filtrar», que agrega o saltea; quitar todas las apariciones, insertar y sustituir; dos listas en paralelo y qué hacer cuando una se acaba; empaquetar y codificar por corridas, y decodificar |
| 3.6 Generar, comparar y ordenar | Listas generadas desde un número, con la plantilla de los naturales; buscar probando candidatos; `eq?`, `eqv?`, `equal?` y `=`, y qué compara cada una; insertar en una lista ordenada, el ordenamiento por inserción y el ordenamiento por mezcla |
| 3.7 Recursión de cola y acumuladores | El proceso recursivo, que deja operaciones pendientes, frente al iterativo, que no deja ninguna; la posición de cola; el acumulador y su invariante, escrito como comentario; la lista que sale al revés y cómo se arregla; el estado que pasa de mano en mano, como la semilla de `aleatorio` |
| 3.8 Conjuntos finitos | Un conjunto definido por sus operaciones y sus leyes antes que por su representación; dos representaciones con listas, con repetidos y sin ellos; pertenencia, inclusión, igualdad, unión, intersección y diferencia; quitar los repetidos; los conjuntos ordenados, cuya unión es una mezcla |
| 3.9 Funciones finitas | La lista de asociación como tabla; buscar con un valor por omisión; extender agregando adelante, que tapa el par viejo sin destruirlo; quitar y sobrescribir; tablas de frecuencias; relaciones, funciones e inyectividad; un autómata finito escrito como tabla de transiciones |
| 3.10 Cuánto cuesta un proceso (optativa) | Contar pasos con una función que los devuelve como valor, en lugar de cronometrar; la recursión en árbol y la señal «mucho cómputo, poca variedad»; la potencia rápida; los órdenes de crecimiento, por lo que pasa al duplicar el dato; el costo de los ordenamientos, del ordenamiento rápido y de las operaciones de conjuntos y de tablas |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- Una lista se construye de una sola manera, y una función sobre listas tiene un caso por cada
  manera de construirla: la vacía y el `cons`.
- La llamada recursiva ya resuelve el resto de la lista; solo falta decidir qué hacer con el primer
  elemento.
- Casi todas las funciones de la semana son un molde con otra pieza adentro: acumular, buscar,
  transformar, filtrar, el máximo.
- Un acumulador cambia la forma del proceso, no el valor, y su invariante dice por qué el resultado
  es el correcto.
- Con listas se representan objetos de la matemática, los conjuntos y las funciones finitas, si las
  operaciones respetan sus leyes.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| La lista como dato inductivo y la plantilla «Recursión sobre una lista» (3.1) | Capítulo 4: la plantilla «Recursión sobre un árbol», con una llamada por cada hijo (4.2), la recursión mutua entre árbol y bosque (4.4) y las listas anidadas, con tres preguntas (4.5); capítulo 6 (6.8): la inducción estructural sobre listas, que justifica la confianza en la llamada recursiva |
| Los moldes «transformar», «filtrar» y «acumular» (3.1, 3.4 y 3.5) | Capítulo 5: cada molde se vuelve una sola función que recibe lo que cambia, `map` (5.1), `filtrar` (5.4) y `plegar-derecha` (5.6), con las que se reescriben funciones de este capítulo |
| El acumulador y la recursión de cola (3.7) | Capítulo 5 (5.6): `plegar-izquierda`, el recorrido con acumulador que recibe la operación y el valor inicial; Parte IV: el estilo de paso de continuaciones, `call/cc` y los trampolines, que dan recursión de cola a un anfitrión que no la tiene |
| Seleccionar por posición y tomar los primeros (3.2) | Capítulo 6 (6.3): tomar los primeros n elementos de un flujo infinito |
| Generar una lista desde un número (3.6) | Capítulo 5 (5.6): el rango, `map` y el plegado encadenados; capítulo 6 (6.3): los flujos de naturales, de Fibonacci y la criba de Eratóstenes, listas que no terminan |
| `concatenada` y la reversa (3.3) | Capítulo 4: los recorridos de un árbol binario (4.2), y aplanar e invertir en todos los niveles (4.5); capítulo 6 (6.8): la longitud de una concatenación, demostrada por inducción |
| Las igualdades `eq?`, `eqv?` y `equal?` (3.6) | Capítulo 4 (4.5): la igualdad de dos S-expresiones, escrita a mano |
| Ordenar por inserción y por mezcla (3.6) | Capítulo 4 (4.3): ordenar con un árbol binario de búsqueda y un recorrido inorden; capítulo 5 (5.3): ordenar con el comparador como argumento |
| Un registro buscado por su clave (3.2) | Capítulo 4 (4.1): registros con constructor, selectores y predicado; capítulo 8, el proyecto de una base de datos |
| Los conjuntos finitos (3.8) | Capítulo 4 (4.3): conjuntos ordenados guardados en un árbol binario de búsqueda, y (4.6) expresiones de conjuntos como árboles; capítulo 5 (5.7): un conjunto representado por su pregunta «¿pertenece?»; capítulo 6 (6.8): propiedades de conjuntos demostradas por inducción |
| Las funciones finitas y las tablas (3.9) | Capítulo 4 (4.7): el grafo como tabla que asocia a cada nodo sus vecinos; capítulo 5 (5.2 y 5.3): la búsqueda que recibe la acción para el éxito y para el fracaso; capítulos 7, 8 y 10: el mapa de rutas, la base de datos y el entorno de un evaluador, que asocia a cada variable su valor |
| El costo de un proceso (3.10) | Capítulo 4 (4.3): buscar en un árbol de búsqueda, donde cada comparación descarta una rama; capítulo 6 (6.8): las fórmulas de las cuentas, demostradas por inducción; Parte II: recordar resultados ya calculados en una tabla que se actualiza; Parte III: los procesos y el orden de crecimiento en *Structure and Interpretation of Computer Programs* |
| Las firmas con tipos de listas, conjuntos y tablas (3.1, 3.8 y 3.9) | Capítulo 4: los tipos de los registros y de los árboles; capítulo 5: las firmas de las funciones que reciben funciones, `(t -> u)`; recuadros «La misma idea en Haskell / ML», con `data` y los tipos polimórficos (4.1 y 4.2) |
| Las listas por comprensión de Haskell (3.5 y 3.8) | Capítulo 5: un generador y un filtro (5.4) y dos generadores (5.9); capítulo 6 (6.3): las comprensiones infinitas |
| Extender y sobrescribir una tabla sin destruir la vieja (3.9) | Capítulo 4 (4.3): insertar en un árbol de búsqueda devuelve un árbol nuevo que comparte lo que no cambia; Parte II, que presenta con cuidado la mutación de listas y vectores, y lo que se pierde con ella |
