---
search: false
---

# Soluciones de la sección 6.5

Soluciones de los ejercicios de la sección «[6.5 Reducción y formas normales](./seccion-6-5.md)» del
[capítulo 6](./index.md): los tres ★ del texto y los de su [práctica](./practica-6-5.md), en el orden
de la práctica.

## Ejercicio 6-5-01 — Redex y forma normal {#ejercicio-6-5-01}

**Cómo se decide.** Un redex es una aplicación cuyo operador es una abstracción. Para encontrarlos se
mira cada paréntesis de aplicación, uno por uno, y se pregunta qué hay justo después de que abre:

- si es una **λ**, la aplicación es un redex: $(\lambda x.M\;N)$;
- si es una **variable**, como en $(f\;\lambda x.x)$, no lo es;
- si es **otro paréntesis**, el operador es una aplicación, como en $((\lambda x.x\;\lambda y.y)\;z)$:
  la aplicación de afuera no es un redex, pero la de adentro puede serlo.

Hay que mirar todas, también las que están adentro del cuerpo de una abstracción. Un término está en
forma normal cuando ninguna es un redex.

::: solucion 6-5-01
:::

**El redex de más afuera a la izquierda.** De todos los redex, es el que empieza más a la izquierda
en el texto: el de su λ, si se escriben los términos en la notación de la cátedra. Si un redex
contiene a otro, el de afuera empieza antes; si están uno al lado del otro, como en
$((\lambda x.x\;\lambda y.y)\;\;(\lambda z.z\;w))$, el de la izquierda. En la última fila de la
tercera tabla hay tres, y el elegido es el término entero, que contiene a los otros dos.

**Lo que Verificar no ve.** La tercera tabla compara los términos salvo el nombre de las variables
ligadas, así que `'((λ u u) x)` vale por `'((λ y y) x)`. Cambiar una variable libre da ✗. Las tablas
de `clasificar` se corrigen al elegir, y la nota de cada fila, arriba, explica la razón.

**Referencias.** Los términos imitan los del ejercicio 4 de la Guía 1 de la cátedra, que pide
decidir cuáles están en forma normal, y el Ej. 2a de sus parciales, que pide marcar los redex. La
función que da la lista de los redex de un término es una etapa del reductor del capítulo 9.

## Ejercicio 6-5-02 — Forma normal paso a paso {#ejercicio-6-5-02}

**Cómo se resuelve.** Cada paso tiene tres partes: elegir el redex que indica la estrategia,
resolver su sustitución con las seis reglas de la sección 6.4, y copiar el resto del término sin
tocarlo. Se escribe un paso por renglón, con las reglas al costado, como en las resoluciones de la
cátedra. El primer término, en orden normal:

$$
\begin{aligned}
((\lambda f.\lambda x.(x\,f)\;\;x)\;\;\lambda u.(u\,u))
&= ([x/f]\,\lambda x.(x\,f)\;\;\lambda u.(u\,u)) && \text{regla } \beta \\
&= (\lambda w.[x/f][w/x](x\,f)\;\;\lambda u.(u\,u)) && \text{regla 6} \\
&= (\lambda w.[x/f](w\,f)\;\;\lambda u.(u\,u)) && \text{reglas 3, 1 y 2} \\
&= (\lambda w.(w\,x)\;\;\lambda u.(u\,u)) && \text{reglas 3, 2 y 1} \\
&= [\lambda u.(u\,u)/w]\,(w\,x) && \text{regla } \beta \\
&= (\lambda u.(u\,u)\;\;x) && \text{reglas 3, 1 y 2} \\
&= [x/u]\,(u\,u) && \text{regla } \beta \\
&= (x\,x) && \text{reglas 3, 1 y 1}
\end{aligned}
$$

Los renglones que dicen «regla β» son los pasos que pide la tabla; los demás resuelven la
sustitución. El primero es el más delicado. El término entero no es un redex, porque su operador es
una aplicación: el redex de más afuera a la izquierda es ese operador. Al sustituir $x$ en
$\lambda x.(x\,f)$, la regla 5 no sirve: $x$ está libre en el argumento y $f$ en el cuerpo. Sin el
renombre quedaría $\lambda x.(x\,x)$, la autoaplicación, y la forma normal sería otra.

Una versión intermedia que falla: escribir el primer paso como `'((λ x (x x)) (λ u (u u)))` da ✗.
Ese término es $\Omega$, y su reducción no termina: la captura no solo da un resultado equivocado,
sino que puede hacer que no haya ninguno.

::: solucion 6-5-02
:::

**Las dos reducciones del segundo término.** El orden aplicativo calcula primero el argumento,
$(\lambda y.y\;\lambda z.z) \to_\beta \lambda z.z$, y después lo copia ya calculado: tres pasos. El
normal copia el argumento sin calcular, y tiene que reducir una de las copias; la otra la descarta la
identidad sin mirarla: cuatro pasos. Es el trabajo de más que la sección 2.6 vio con
`(cuadrado (- 7 3))`. Los dos llegan a $\lambda z.z$, como asegura el teorema de Church-Rosser.

**La regla de cada sustitución.** Se mira la forma del término donde se sustituye, como en la tabla
de la solución de 6-4-03: una variable (reglas 1 y 2), una aplicación (regla 3) o una abstracción
(reglas 4, 5 y 6). En una abstracción, se pregunta primero si liga la misma variable (regla 4), y
después si hay peligro de captura (regla 6) o no (regla 5).

**Lo que Verificar no ve.** Las tablas de términos comparan salvo el nombre de las variables ligadas,
así que el renombre del primer paso vale con cualquier nombre nuevo que no capture: `'((λ v (v x))
(λ u (u u)))` también da ✓. No miran las reglas que se usaron para llegar: eso lo preguntan la cuarta
tabla y el papel.

**Referencias.** El formato es el del Ej. 2c de los parciales de la cátedra, y la solución sigue sus
resoluciones de 2013 y 2014: un paso por renglón, «regla β» para cada paso y los números de las reglas
de la sustitución para cada sustitución. El renombre antes de reducir es el ejercicio 8.6 de
MacLennan. El reductor del capítulo 9 da estos mismos pasos, y elige solo el nombre nuevo.

## Ejercicio 6-5-03 — Opción múltiple: regla β, redex y forma normal {#ejercicio-6-5-03}

**Cómo se responde.** En una opción múltiple conviene descartar: buscar, para cada opción, un término
que la contradiga. Casi todas las afirmaciones falsas de esta tabla caen con uno de tres términos de
la sección: $\Omega$, que no tiene forma normal; $(\lambda x.a\;\Omega)$, que tiene forma normal pero
el orden aplicativo no la encuentra; y $(\lambda x.x\;\lambda y.y)$, un redex sin variables libres.

::: solucion 6-5-03
:::

**Las frases verdaderas.** Las tres verdaderas de la segunda tabla resumen la sección: un redex es un
lugar donde se aplica la regla β; la forma normal es única, salvo el nombre de las variables
ligadas (teorema de Church-Rosser); y cada paso es una igualdad, así que un término es igual a su
forma normal.

**Lo que Verificar no ve.** Cada fila se corrige al elegir. La razón de cada respuesta está en la
nota de la fila, en la tabla de arriba: conviene leerla también cuando se acierta.

**Referencias.** Las preguntas cubren lo que preguntan las de opción múltiple de la cátedra (1, 4, 8,
9 y 11), el Ej. 1 de su parcial de 2022 (a, b, c y e) y el de 2015 (1.1 a 1.3), con términos y
redacción propios. La pregunta 13 de la cátedra, sobre el primer paso de una sustitución, está en
6-4-03; la 3, sobre la estrategia de Scheme, en la sección 6.1.

## Ejercicio 6-5-08 — Combinadores por ecuaciones {#ejercicio-6-5-08}

**Cómo se construye.** Una ecuación como $((F\,a)\,b) = (b\,a)$ dice cuántos argumentos recibe $F$ y
qué hace con ellos. Se escribe una λ por cada argumento del lado izquierdo, con nombres nuevos, y el
cuerpo es el lado derecho con esos nombres:

1. $F$ recibe dos argumentos: $\lambda x.\lambda y.\ldots$;
2. el lado derecho es $(b\,a)$: el segundo aplicado al primero, $(y\,x)$;
3. $F = \lambda x.\lambda y.(y\,x)$.

Se comprueba reduciendo: $((\lambda x.\lambda y.(y\,x)\;a)\;b) \to_\beta (\lambda y.(y\,a)\;b)
\to_\beta (b\,a)$.

::: solucion 6-5-08
:::

**$I$ adentro de un combinador.** En $(J\,a) = (a\,I)$, el lado derecho usa $I$. Escribir
$\lambda x.(x\,I)$ no sirve: $I$ sería una variable libre, y el término no sería cerrado. Se escribe la
identidad entera, $\lambda x.(x\;\lambda y.y)$.

**Lo que Verificar no ve.** La tabla compara salvo reducción β: vale cualquier término que llegue a la
misma forma normal, como `'((λ f f) (λ x (λ y (y x))))` en la primera fila. Pero no comprueba la
ecuación misma. Un término que la cumple de otro modo, por ejemplo uno que espera menos argumentos y
devuelve una función que hace lo mismo, puede dar ✗ aunque sea correcto. Las ecuaciones del ejercicio
están elegidas para que eso no pase con las respuestas naturales.

**Referencias.** Las ecuaciones siguen las de los ejercicios 2.8 y 2.9 del texto de Barendregt y
Barendsen, con otros reordenamientos. $H$ es el combinador que la literatura llama $C$; $D$, la
autoaplicación de la sección. La sección 6.6 usa combinadores como estos para escribir booleanos y
pares.

## Ejercicio 6-5-04 — Aplicar una abstracción a su variable {#ejercicio-6-5-04}

**La primera tabla.** En las cinco filas, el paso β da el cuerpo, sin cambios:
$(\lambda x.M\;x) \to_\beta [x/x]M$, y poner $x$ en lugar de $x$ no cambia nada. Es la regla que
MacLennan llama de cancelación: $(\lambda x.M\;x) = M$.

**Por qué vale siempre.** Se mira cada forma que puede tener $M$, como en las seis reglas:

- $M$ es $x$: por la regla 1, $[x/x]x = x$.
- $M$ es otra variable $y$: por la regla 2, queda $y$.
- $M$ es una aplicación $(P\,Q)$: por la regla 3, $([x/x]P\;\;[x/x]Q)$, y cada parte, que es más
  chica, queda igual.
- $M$ es $\lambda x.P$: por la regla 4, queda igual.
- $M$ es $\lambda y.P$, con $y$ distinta de $x$: la regla 6 no se aplica, porque pide que $y$ esté
  libre en el término que entra, que es $x$. Por la regla 5, $\lambda y.[x/x]P$, y $P$, más chico,
  queda igual.

Es una demostración por inducción sobre la forma del término, como las de la sección 6.8.

::: solucion 6-5-04
:::

**La segunda tabla.** La primera fila, paso a paso:

$$
\begin{aligned}
(\lambda p.(p\;\lambda x.\lambda y.(y\,x))\;\;\lambda s.((s\,a)\,b))
&\to_\beta (\lambda s.((s\,a)\,b)\;\;\lambda x.\lambda y.(y\,x)) \\
&\to_\beta ((\lambda x.\lambda y.(y\,x)\;\;a)\;\;b) \\
&\to_\beta (\lambda y.(y\,a)\;\;b) \to_\beta (b\,a)
\end{aligned}
$$

El par le pasa sus dos componentes al selector, y el selector es una abstracción de dos parámetros:
el resultado es su cuerpo con $a$ en lugar de $x$ y $b$ en lugar de $y$. Es la regla de MacLennan
para una abstracción sobre un par de parámetros: aplicar $\lambda(x, y).M$ al par $(a, b)$ da $M$
con las dos componentes en lugar de los dos parámetros.

**Lo que Verificar no ve.** Las dos tablas comparan salvo el nombre de las variables ligadas, y piden
el término exacto: en la segunda, la forma normal, no un paso intermedio.

**Referencias.** Los ejercicios 6.14 y 8.18 de MacLennan piden las dos demostraciones, con su
notación; aquí se calcula con términos concretos y la demostración general va en la solución. Los
pares son los de la sección 6.6.

## Ejercicio 6-5-05 — ¿Son convertibles? {#ejercicio-6-5-05}

**Cómo se decide.** Buscar una cadena de pasos en las dos direcciones parece difícil, pero el teorema
de Church-Rosser lo simplifica: dos términos son convertibles si y solo si se reducen a un término
común. Cuando los dos tienen forma normal, alcanza con calcularlas y compararlas, salvo el nombre de
las variables ligadas:

1. reducir cada término hasta su forma normal, en orden normal;
2. si las dos formas normales son el mismo término, salvo α, los términos son convertibles;
3. si no lo son, no lo son: una forma normal no se reduce a nada más.

::: solucion 6-5-05
:::

**La trampa.** Las filas quinta y sexta tienen el mismo término a la izquierda. La sustitución
correcta, con el renombre de la regla 6, da $\lambda z.(y\,z)$; la que captura da $\lambda y.(y\,y)$,
y por eso la sexta fila dice que no. Son dos términos distintos: el primero aplica la $y$ libre a su
argumento, y el segundo aplica su argumento a sí mismo.

**Sin forma normal.** El método falla si un término no tiene forma normal: $\Omega$ no se reduce a
nada que no sea $\Omega$. Pero $(\lambda x.a\;\Omega)$ sí la tiene, y el orden normal la encuentra en
un paso.

**Lo que Verificar no ve.** La segunda tabla pide la forma normal exacta, salvo el nombre de las
variables ligadas: un término intermedio da ✗, aunque sea convertible con los dos.

**Referencias.** El ejercicio 9.3 de MacLennan pregunta si dos términos son convertibles, y el texto
de Barendregt y Barendsen define la igualdad del cálculo con la regla β y las reglas de la igualdad.
La última fila, dos formas normales que no son iguales, es la consistencia del cálculo.

## Ejercicio 6-5-06 — El grafo de reducción {#ejercicio-6-5-06}

**Cómo se dibuja.** Se empieza por el término, se buscan sus redex de izquierda a derecha, y se
dibuja una flecha por cada uno, hasta el término que da su paso β. Después se repite con cada
término nuevo, hasta que no aparezcan más: un término que ya está en el grafo, salvo el nombre de
sus variables ligadas, no se dibuja dos veces. Las formas normales son los nodos sin flechas que
salen. El grafo de $T_0$ tiene seis nodos; el orden normal pasa por $T_1$ y $T_3$, y el aplicativo
por $T_1$ y $T_4$:

```mermaid
flowchart TB
  T0["$$((\lambda x.x\;\lambda y.(y\,b))\;\;(\lambda z.z\;a))$$"]
  T1["$$(\lambda y.(y\,b)\;\;(\lambda z.z\;a))$$"]
  T2["$$((\lambda x.x\;\lambda y.(y\,b))\;\;a)$$"]
  T3["$$((\lambda z.z\;a)\;\;b)$$"]
  T4["$$(\lambda y.(y\,b)\;\;a)$$"]
  T5["$$(a\,b)$$"]
  T0 -->|"$$\to_\beta$$"| T1
  T0 -->|"$$\to_\beta$$"| T2
  T1 -->|"$$\to_\beta$$"| T3
  T1 -->|"$$\to_\beta$$"| T4
  T2 -->|"$$\to_\beta$$"| T4
  T3 -->|"$$\to_\beta$$"| T5
  T4 -->|"$$\to_\beta$$"| T5
```

::: solucion 6-5-06
:::

**Una flecha que nadie sigue.** La flecha de $T_0$ a $T_2$ reduce primero el redex de la derecha.
Es un paso legítimo, y está en el grafo, pero ninguna de las dos estrategias empieza por ahí: el
redex de la izquierda es a la vez el de más afuera a la izquierda y el de más adentro a la izquierda.
Una estrategia es una regla para elegir un camino; el grafo los tiene todos.

**Los nodos son términos salvo α.** Con $(\lambda x.x\;(\lambda y.y\;a))$, los dos redex dan
$(\lambda y.y\;a)$ y $(\lambda x.x\;a)$, que son el mismo término con otro nombre para la variable
ligada: el grafo tiene un nodo en el medio, con dos flechas que llegan, y no un rombo. Por eso los
términos de esta tabla usan identidades con cuerpos distintos.

**Lo que Verificar no ve.** La primera tabla compara cada lista término por término, salvo el
nombre de las variables ligadas: el orden importa, y por eso el enunciado lo fija, de izquierda a
derecha. Las demás tablas se corrigen al elegir.

**Referencias.** Ejercicio propio: la Unidad 6 de la cátedra nombra el grafo de reducción, y ninguna
de sus guías lo trae. Las formas de la última tabla siguen la idea del ejercicio 4.2 de Barendregt y
Barendsen, que pide términos con grafos de formas dadas, y el 4.10, que pide dibujar grafos. El
reductor del capítulo 9 calcula los sucesores de un término, y con ellos el grafo entero.

## Ejercicio 6-5-07 — El árbol que da 28 {#ejercicio-6-5-07}

**Cómo se cuenta.** El árbol de la expresión $E$, con un nodo `@` por cada combinación (su primer
hijo es el operador, y los demás, los operandos) y un nodo por cada `lambda`, con su cuerpo como
hijo. Los trece nodos:

```dot
digraph {
  node [shape=box, fontsize=12]
  ordering=out
  a1 [label="@"]
  l1 [label="lambda (x)"]
  n12 [label="12"]
  a2 [label="@"]
  mas [label="+"]
  x1 [label="x"]
  a3 [label="@"]
  l2 [label="lambda (x)"]
  n4 [label="4"]
  a4 [label="@"]
  por [label="*"]
  x2 [label="x"]
  x3 [label="x"]
  a1 -> l1
  a1 -> n12
  l1 -> a2
  a2 -> mas
  a2 -> x1
  a2 -> a3
  a3 -> l2
  a3 -> n4
  l2 -> a4
  a4 -> por
  a4 -> x2
  a4 -> x3
}
```

**Cómo se sigue.** Cada paso del modelo de sustitución cambia el árbol:

1. aplicar la `lambda` de afuera a 12: el subárbol del cuerpo, con 12 en lugar de cada `x` libre.
   La `x` de la izquierda era libre en el cuerpo; las dos de abajo, no, porque las liga la `lambda`
   de adentro (regla 4). Quedan 10 nodos.
2. aplicar la `lambda` de adentro a 4: su cuerpo con 4 en lugar de `x`. Quedan 7.
3. calcular `(* 4 4)` y `(+ 12 16)`, con la aritmética de Scheme.

::: solucion 6-5-07
:::

**El reemplazo ingenuo.** Cambiar todas las `x` del cuerpo por 12, sin mirar cuál `lambda` liga cada
una, mete el 12 también en la `lambda` de adentro, y el 4 queda sin usar: 156 en lugar de 28. En la
segunda tabla pasa lo mismo, con 18 en lugar de 30.

**Lo que Verificar no ve.** La primera tabla compara las expresiones como datos, exactamente: una
`x` de más o un número en otro lugar da ✗. Las cantidades dependen de cómo se cuenta: el enunciado
fija la regla, y no cuenta la lista de parámetros.

**Un ejercicio de laboratorio.** *Concrete Abstractions* propone hacerlo en pareja: uno dibuja los
árboles, el otro los revisa, y se intercambian. En su intérprete, cada sustitución arma árboles
nuevos solo donde algo cambia, y el ejercicio pide numerarlos: la fuente cuenta 19 al final. Con
el árbol de arriba se puede intentar la misma cuenta.

**Referencias.** Es el ejercicio 10.13 de *Concrete Abstractions*, con otros números que dan el mismo
valor. El intérprete que se recorre aquí a mano lo escribe el proyecto del capítulo 10.
