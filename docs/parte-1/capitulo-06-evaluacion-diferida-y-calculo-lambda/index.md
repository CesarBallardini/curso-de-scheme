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
  **4 h**.
- Resolver los 15 ejercicios marcados con ★, que están en el texto de cada sección:
  **3 h 20 min**. Con la lectura, el recorrido mínimo de la semana lleva unas **7 h 20 min**.
- Resolver ejercicios de las páginas de práctica: **4 h**.
- Total: unas **11 h 20 min**.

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

<!-- Al cerrar el capítulo van aquí ## Ejercicios, ## Resumen y ## Temas que se retoman. -->
