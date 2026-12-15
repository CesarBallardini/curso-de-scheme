---
prev:
  text: "5.9 Búsqueda"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-9
next:
  text: "6.1 Orden de evaluación"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-1
---

# Capítulo 6 — Evaluación diferida y cálculo lambda

Desde el capítulo 2, cada valor se calculó con el modelo de sustitución: se evalúan los argumentos,
se reemplazan los parámetros por sus valores en el cuerpo, y se sigue. La regla dejó una elección
abierta, que la sección 2.2 nombró y no usó: los argumentos se pueden calcular antes de entrar en la
función, como hace Scheme, o recién cuando el cuerpo los necesita. Mientras todo termina, las dos
maneras dan el mismo valor. Este capítulo mira qué pasa cuando algo **no** termina, y aprovecha la
segunda manera: con ella, un programa puede nombrar un cálculo sin hacerlo todavía, y una lista
puede ser **infinita**, porque solo se calcula la parte que alguien mira.

El capítulo tiene dos mitades. La primera sigue en Scheme. Empieza por el orden de evaluación: qué
cambia entre calcular los argumentos antes o después, qué significa que un cálculo no tenga valor, y
por qué `if`, `and` y `or` no pueden ser procedimientos. Sigue con `delay` y `force`, que la sección
1.9 anticipó, y que demoran un cálculo y lo hacen una sola vez. Con ellas se construyen los
**flujos**: los naturales, los primos de la criba de Eratóstenes o la sucesión de Fibonacci, enteros,
como listas que no terminan.

La segunda mitad es el **cálculo lambda**, el lenguaje mínimo del que salen los lenguajes funcionales:
solo variables, funciones de un parámetro y aplicaciones. Sus términos se escriben como en la cátedra,
$\lambda x.M$ y $(M\,N)$, y como listas de Scheme, `(λ x M)` y `(M N)`. La regla β, que reduce una
aplicación, es la regla de aplicación del modelo de sustitución del capítulo 2. Con ella se estudian
las formas normales, las estrategias de reducción, la manera de escribir booleanos, pares y números
con funciones, y la recursión sin ningún nombre. El capítulo termina volviendo a Scheme para
**demostrar** propiedades de las funciones de los capítulos 3 a 5 por inducción, en lugar de
probarlas con ejemplos.

El recorrido sigue los capítulos 12, 7 y 8 de *Functional Programming: Practice and Theory*, de
Bruce MacLennan: el orden de evaluación, las estructuras de datos que se definen a partir de sí mismas
y el cálculo lambda. *The Little Schemer* aporta las funciones parciales y el camino hacia el
combinador Y; *Concrete Abstractions*, la inducción junto a la recursión. Como siempre, nada se
modifica: las promesas de `delay` se cumplen una sola vez, pero desde el programa no se ve ningún
cambio.

Las secciones 6.4 a 6.7 se pueden leer solas, porque suponen solo el capítulo 1 y el modelo de
sustitución de la sección 2.6. El programa de la cátedra enseña el cálculo lambda antes que Scheme, y
una cursada que siga ese orden puede leerlas en la segunda semana. Su texto y sus ejercicios ★ se
resuelven a mano o con tablas.

## Objetivos del capítulo

Al terminar el capítulo, quien lo estudia puede:

- distinguir el orden aplicativo del orden normal, trazar una llamada en cada uno y decir cuál
  termina, cuál da error y cuál calcula de más;
- escribir $\bot$ para un cálculo que no termina, y decir si una función es estricta o qué
  argumentos no necesita;
- explicar por qué `if`, `cond`, `and` y `or` son formas especiales y no procedimientos;
- demorar un cálculo con `delay` y cumplirlo con `force`, y explicar por qué una promesa se calcula
  una sola vez;
- construir flujos infinitos como `(cons a (delay resto))`, tomar sus primeros elementos, y
  transformarlos y filtrarlos;
- leer y escribir términos del cálculo lambda, distinguir sus variables libres y ligadas, y
  sustituir sin capturar variables;
- reducir un término con la regla β, paso a paso, en orden normal y en orden aplicativo, y
  reconocer una forma normal;
- codificar booleanos, pares y números naturales como funciones;
- escribir una función recursiva sin darle nombre, con un combinador de punto fijo;
- demostrar por inducción propiedades de funciones sobre naturales y sobre listas.

::: info Tiempo estimado

- Leer las secciones 6.1 a 6.8, ejecutar y modificar sus ejemplos y hacer las actividades:
  **4 h 30 min**. Las secciones llevan de 27 min (la 6.6) a 45 min (la 6.3, con los flujos, más
  unos 12 min optativos de «Para ir más lejos»).
- Resolver los 15 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 20 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h 50 min**.
- Resolver ejercicios de las páginas de práctica: **4 h**. Cada página propone un recorrido de
  veinte a cuarenta y cinco minutos, y los ocho entran en las cuatro horas.
- Total: unas **11 h 50 min**.

:::

Como en los capítulos 2 a 5, los ejercicios marcados con ★ están en el texto de cada sección, en el
lugar donde se usan. Los demás están en la **página de práctica** de la sección, enlazada al final
del texto y ordenada por dificultad. Las páginas de práctica tienen más ejercicios de los que entran
en la semana: son también práctica de repaso. Las soluciones, explicadas paso a paso, están en una
página aparte para cada sección.

## Secciones

- [6.1 Orden de evaluación](./seccion-6-1.md): la misma llamada en orden aplicativo y en orden
  normal, contando cuántas veces se calcula cada argumento; $\bot$, el valor de un cálculo que no
  termina, y las funciones parciales; funciones estrictas e indulgentes, y por qué `if`, `and` y
  `or` son formas especiales.
- [6.2 Evaluación diferida](./seccion-6-2.md): promesas con `delay` y `force`, que calculan solo
  cuando hace falta y una sola vez; los naturales definidos a partir de sí mismos, como lista
  infinita; Fibonacci, exponencial sin memoria y lineal con promesas.
- [6.3 Flujos y listas infinitas](./seccion-6-3.md): un flujo como `(cons a (delay resto))`, con
  sus selectores y `mapa-flujo`; un turnero sin números; la criba de Eratóstenes; flujos definidos
  a partir de sí mismos, como los factoriales; una secuencia como función de la posición.
- [6.4 Cálculo lambda: sintaxis](./seccion-6-4.md): variables, abstracciones y aplicaciones, en la
  notación de la cátedra y como listas de Scheme; variables libres y ligadas; la sustitución con
  las seis reglas, la captura y el renombre α; varios parámetros por currificación, y `let` como
  abstracción aplicada.
- [6.5 Reducción y formas normales](./seccion-6-5.md): la regla β, que es la regla de aplicación de
  la sección 2.6; redex y forma normal, y $\Omega$, que no la tiene; el orden normal y el aplicativo
  con términos; el grafo de reducción, la propiedad del diamante y el teorema de Church-Rosser.
- [6.6 Codificar datos](./seccion-6-6.md): booleanos que eligen, pares hechos de funciones y
  numerales de Church que repiten una función, como `lambda` de Scheme y como términos que se
  reducen a mano; los naturales de MacLennan, con el predecesor como selector de un par.
- [6.7 Recursión sin nombres](./seccion-6-7.md): el largo sin `define`, con una fábrica que se
  recibe a sí misma; la expansión η y el combinador Z, que corre en Scheme; el combinador Y y el
  punto fijo de un funcional; los combinadores con nombre (I, K, S, B, C, W, ω, Ω, Y, Θ), y el orden
  normal imitado en Scheme.
- [6.8 Prueba por inducción](./seccion-6-8.md): el principio de inducción sobre los naturales, con
  el factorial y la fila de fichas de dominó; la inducción estructural sobre listas, con `largo` y
  `mapeo`; probar no es demostrar; generalizar el enunciado con un acumulador, y la inducción sobre
  árboles, términos y flujos.

## Ejercicios

Los ejercicios marcados con ★ son el recorrido mínimo de la semana, 15 en total, y están en el
texto de las secciones 6.1 a 6.8, en el lugar donde se usan. La lista siguiente los enlaza allí, en
el orden en que aparecen, con su dificultad: (1) se resuelve con lo que presenta la sección, (2) pide
combinar ideas o un razonamiento menos directo, y (3) pide elaboración propia. Once de ellos son
tablas que se responden fila por fila, y los de las secciones 6.4 a 6.7 se resuelven a mano, sin
escribir funciones que recorran términos. Cada sección tiene además su página de práctica, ordenada
por dificultad, y su página de soluciones, explicadas paso a paso; conviene leerlas después de
intentar el ejercicio.

- **6.1 Orden de evaluación** ([práctica](./practica-6-1.md), [soluciones](./soluciones-6-1.md)):
  - [6-1-01](./seccion-6-1.md#ejercicio-6-1-01) Predecir en cada orden (1)
  - [6-1-02](./seccion-6-1.md#ejercicio-6-1-02) Un si que es procedimiento (2)
- **6.2 Evaluación diferida** ([práctica](./practica-6-2.md), [soluciones](./soluciones-6-2.md)):
  - [6-2-01](./seccion-6-2.md#ejercicio-6-2-01) Diferir la lista entera o cada elemento (2)
- **6.3 Flujos y listas infinitas** ([práctica](./practica-6-3.md),
  [soluciones](./soluciones-6-3.md)):
  - [6-3-01](./seccion-6-3.md#ejercicio-6-3-01) Iterar y buscar (2)
  - [6-3-02](./seccion-6-3.md#ejercicio-6-3-02) Fibonacci y dobles factoriales a partir de sí
    mismos (2)
- **6.4 Cálculo lambda: sintaxis** ([práctica](./practica-6-4.md),
  [soluciones](./soluciones-6-4.md)):
  - [6-4-01](./seccion-6-4.md#ejercicio-6-4-01) ¿Es un término? (1)
  - [6-4-02](./seccion-6-4.md#ejercicio-6-4-02) Libres y ligadas, en tabla (2)
  - [6-4-03](./seccion-6-4.md#ejercicio-6-4-03) Sustituciones con las seis reglas (2)
- **6.5 Reducción y formas normales** ([práctica](./practica-6-5.md),
  [soluciones](./soluciones-6-5.md)):
  - [6-5-01](./seccion-6-5.md#ejercicio-6-5-01) Redex y forma normal (1)
  - [6-5-02](./seccion-6-5.md#ejercicio-6-5-02) Forma normal paso a paso (2)
  - [6-5-03](./seccion-6-5.md#ejercicio-6-5-03) Opción múltiple: regla β, redex y forma normal (1)
- **6.6 Codificar datos** ([práctica](./practica-6-6.md), [soluciones](./soluciones-6-6.md)):
  - [6-6-01](./seccion-6-6.md#ejercicio-6-6-01) Repetidores (2)
- **6.7 Recursión sin nombres** ([práctica](./practica-6-7.md), [soluciones](./soluciones-6-7.md)):
  - [6-7-01](./seccion-6-7.md#ejercicio-6-7-01) Una suma recursiva sin `define` (2)
- **6.8 Prueba por inducción** ([práctica](./practica-6-8.md), [soluciones](./soluciones-6-8.md)):
  - [6-8-02](./seccion-6-8.md#ejercicio-6-8-02) La suma de las potencias de 2 (2)
  - [6-8-01](./seccion-6-8.md#ejercicio-6-8-01) La longitud de una concatenación (2)

Las páginas de práctica tienen 148 ejercicios más: muchos más de los que caben en la semana, porque
reúnen todo el material de las fuentes y sirven también de repaso. Cada página abre con un recorrido
sugerido de uno a tres ejercicios, para veinte a cuarenta y cinco minutos, que se listan aquí. Los
ocho suman unas cuatro horas, la práctica de la semana; el resto queda para repasar. Todos tienen
solución, y los que piden escribir código tienen además pruebas.

- 6.1, media hora: [6-1-04](./practica-6-1.md#ejercicio-6-1-04) ¿Forma especial o
  procedimiento? (2) y, si sobra tiempo, [6-1-05](./practica-6-1.md#ejercicio-6-1-05) Contar
  multiplicaciones en cada orden (2)
- 6.2, veinte minutos: [6-2-02](./practica-6-2.md#ejercicio-6-2-02) Predecir con promesas (1)
- 6.3, cuarenta minutos: [6-3-06](./practica-6-3.md#ejercicio-6-3-06) Map, escalar y combinar (1),
  [6-3-07](./practica-6-3.md#ejercicio-6-3-07) Filtrar un flujo (1) y
  [6-3-13](./practica-6-3.md#ejercicio-6-3-13-tablas) Sumas parciales (2)
- 6.4, veinticinco minutos: [6-4-05](./practica-6-4.md#ejercicio-6-4-05) A qué λ apunta cada
  nombre (1) y [6-4-11](./practica-6-4.md#ejercicio-6-4-11) ¿Cambia el significado? (2)
- 6.5, treinta y cinco minutos: [6-5-06](./practica-6-5.md#ejercicio-6-5-06) El grafo de
  reducción (2)
- 6.6, media hora: [6-6-02](./practica-6-6.md#ejercicio-6-6-02) Disyunción e igualdad de
  booleanos (1) y [6-6-07](./practica-6-6.md#ejercicio-6-6-07) Un par que responde mensajes (2)
- 6.7, veinte minutos: [6-7-02](./practica-6-7.md#ejercicio-6-7-02) La autoaplicación que no
  termina (2)
- 6.8, tres cuartos de hora: [6-8-09](./practica-6-8.md#ejercicio-6-8-09) Concatenar: neutro y
  asociativa (2) y [6-8-08](./practica-6-8.md#ejercicio-6-8-08) `iguales?` cumple su
  especificación (2)

## Resumen

| Sección | Ideas que se incorporan |
|---|---|
| 6.1 Orden de evaluación | La regla de sustitución deja elegir cuándo se calculan los argumentos: antes de entrar en la función (orden aplicativo, el de Scheme) o cuando el cuerpo los usa (orden normal); el normal puede repetir trabajo o ahorrarlo; $\bot$ es el valor de un cálculo que no termina; si el aplicativo da un valor, el normal da el mismo; funciones estrictas e indulgentes, y por qué `if`, `cond`, `and` y `or` son formas especiales |
| 6.2 Evaluación diferida | `delay` arma una promesa, un cálculo guardado, y `force` la cumple una sola vez y recuerda el valor; desde el programa no se ve ningún cambio; los naturales definidos a partir de sí mismos; Fibonacci exponencial sin memoria y lineal con promesas; la evaluación perezosa de Haskell, escrita a mano donde hace falta |
| 6.3 Flujos y listas infinitas | Un flujo es un par con la cola demorada, `(cons a (delay resto))`; sus selectores y `primeros`, que mira solo una parte; un turnero sin números; la criba de Eratóstenes como cadena de filtros; flujos definidos a partir de sí mismos, como Fibonacci y los factoriales; una secuencia como función de la posición, que no comparte lo calculado |
| 6.4 Cálculo lambda: sintaxis | Tres clases de términos: variable, abstracción $\lambda x.M$ y aplicación $(M\,N)$, en la notación de la cátedra y como listas de Scheme; variables libres y ligadas; la sustitución $[N/x]M$ con sus seis reglas, la captura y el renombre α; varios parámetros por currificación, y `let` como abstracción aplicada |
| 6.5 Reducción y formas normales | La regla β es la regla de aplicación del modelo de sustitución; un redex se reduce y una forma normal no tiene ninguno; $\Omega$ no tiene forma normal; el orden normal la encuentra siempre que existe y el aplicativo puede no terminar; el grafo de reducción, la propiedad del diamante y el teorema de Church-Rosser: una sola forma normal |
| 6.6 Codificar datos | Con abstracciones solas se escriben los datos: booleanos que eligen entre dos valores, pares que entregan sus componentes a una función y numerales de Church que repiten una función n veces; las operaciones se calculan reduciendo; los naturales de MacLennan, con el predecesor como selector |
| 6.7 Recursión sin nombres | Una función se llama a sí misma sin nombre si se recibe como argumento: la fábrica autoaplicada; el combinador Y da el punto fijo de un funcional en orden normal, y Z, su expansión η, corre en Scheme; los combinadores con nombre (I, K, S, B, C, W, ω, Ω, Y, Θ, Z), y el orden normal imitado en Scheme demorando cada argumento |
| 6.8 Prueba por inducción | El principio de inducción sobre los naturales: un caso base y un paso que usa la hipótesis inductiva; la inducción estructural sobre listas, con `largo`, `concatenada` y `mapeo`; probar con ejemplos no es demostrar; generalizar el enunciado cuando la prueba se traba, como con un acumulador; inducción sobre árboles, términos y flujos |

Las ideas que sostienen todo lo anterior, en pocas líneas:

- El orden en que se calculan los argumentos no cambia el valor de una expresión pura que termina:
  cambia cuánto trabajo se hace y si el cálculo termina.
- Demorar un cálculo y hacerlo una sola vez, cuando hace falta, permite nombrar estructuras
  infinitas y mirar solo la parte que se necesita.
- El cálculo lambda tiene solo variables, funciones de un parámetro y aplicaciones, y la regla β; con
  eso alcanza para escribir datos, operaciones y recursión: es tan expresivo como Scheme.
- La forma normal de un término, si existe, es una sola, cualquiera sea el orden de reducción; el
  orden normal la encuentra siempre.
- Una función recursiva no necesita nombre: alcanza con que se reciba a sí misma, y un combinador de
  punto fijo hace esa autoaplicación de una vez para todas.
- Una propiedad de una función recursiva se demuestra con la misma forma que la función: un caso
  base y un paso que supone la propiedad para el resto. Los ejemplos solo la prueban.

## Temas que se retoman

| Tema de este capítulo | Dónde vuelve |
|---|---|
| Orden aplicativo y orden normal, $\bot$ y las formas especiales (6.1) | Capítulo 9: el reductor reduce en orden normal y en orden aplicativo, con un tope de pasos para los términos que no terminan; capítulo 10: el `if` del evaluador calcula solo la rama elegida; Parte III: el evaluador metacircular de *Structure and Interpretation of Computer Programs* (SICP), que trata cada forma especial aparte de las aplicaciones |
| `delay`, `force` y la promesa que se cumple una vez (6.2) | Parte III: los flujos de la sección 3.5 de SICP, cuyas promesas recuerdan su valor con asignación, y lo que se ve cuando el cálculo demorado tiene efectos |
| Flujos y listas infinitas (6.3) | Capítulo 7: la parte optativa, un flujo de caminos ordenados por longitud; capítulo 8: la pregunta final, sobre una lista infinita; Parte III: los flujos de SICP, combinados con estado, y la coinducción, que demuestra propiedades de flujos sin caso base |
| Términos como datos, libres y ligadas, y la sustitución sin captura (6.4) | Capítulo 9: leer la notación de la cátedra, las funciones de variables libres y ligadas y la sustitución sin captura con un nombre nuevo, que esta sección hizo a mano; la misma captura de nombres es la que evitan las macros higiénicas, cuando el curso las presenta |
| La regla β, las estrategias de reducción y el grafo de reducción (6.5) | Capítulo 9: la lista de los redex, un paso β en cada orden, la forma normal con un tope de pasos y el grafo de reducción de un término chico; Parte III: el modelo de entornos de SICP, que reemplaza al de sustitución cuando hay asignación; Parte IV: las máquinas abstractas CC, SCC, CEK y CK de Felleisen y Flatt, que reducen con una estrategia fija |
| Booleanos, pares y numerales codificados (6.6) | Capítulo 9: los numerales de Church como datos de prueba del reductor; Parte III: los pares hechos de procedimientos de la sección 2.1.3 de SICP, que preguntan qué es un dato |
| La fábrica autoaplicada y el combinador Y (6.7) | Capítulo 9: el reductor trabaja sobre los términos como datos, con el orden normal como estrategia principal y la traza de cada paso, y lleva $((\mathsf{Y}\;F)\;3)$ hasta su valor sin imitar nada a mano |
| El orden normal imitado en Scheme y Racket con `#lang lazy` (6.7) | Parte III: el intérprete perezoso de la sección 4.2 de SICP, con llamada por nombre y por necesidad, que recuerda el valor de cada argumento con `set!` |
| Los combinadores con nombre: I, K, S, B, C, W, Y, Θ y Z (6.7) | Parte IV: el Scheme avanzado, donde vuelven con el estilo de paso de continuaciones, por ejemplo un combinador de punto fijo pasado a ese estilo |
| La inducción sobre naturales, listas, árboles, términos y flujos (6.8) | Capítulo 9: el reductor recorre los términos con la misma recursión estructural que esta sección convierte en demostraciones; Parte III: la coinducción sobre flujos |
