---
prev:
  text: "6.3 Flujos y listas infinitas"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3
next:
  text: "6.5 Reducción y formas normales"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-5
---

# 6.4 Cálculo lambda: sintaxis

Alonzo Church propuso el **cálculo lambda** en la década de 1930, para estudiar qué es una función y
qué se puede calcular con funciones. Es un lenguaje con tres clases de expresiones, y nada más: no
tiene números, ni `define`, ni primitivas. Una función no tiene nombre, recibe un solo argumento y
devuelve un resultado. Sobre esa base mínima se apoyan los lenguajes funcionales: la `lambda` de
Scheme, la `\x -> …` de Haskell y la `fn x => …` de ML vienen de ahí, y la regla de aplicación del
modelo de sustitución de la sección 2.6 es su regla de cálculo.

Esta sección trata de cómo se escribe: qué es un **término**, qué variables de un término están
**libres** y cuáles **ligadas**, y cómo se reemplaza una variable sin cambiar lo que significan las
demás, que es la **sustitución**. Calcular con los términos es el tema de la 6.5. Como las secciones
6.5 a 6.7, esta supone solo el capítulo 1 y la sección 2.6. La notación es la de la cátedra de
Paradigmas de Programación de la UTN Santa Fe; el enfoque, el del capítulo 8 de *Functional
Programming: Practice and Theory*, de Bruce MacLennan.

::: actividad Antes de empezar
¿De qué depende el valor de $\sum_{i=1}^{3} i \cdot n$: de $i$, de $n$ o de los dos? ¿Cambia algo
si se escribe con $k$ en lugar de $i$? ¿Y con $n$ en lugar de $i$? Después, en Scheme, con una `y`
global que vale 10, predecir el valor de `((lambda (x) (+ x y)) 1)` y el de
`((lambda (y) (+ y y)) 1)`, que es la misma expresión con la `x` renombrada como `y`.
:::

## Tres clases de términos

Un término del cálculo lambda es una de tres cosas. La gramática de la cátedra lo dice en tres
renglones:

$$
\begin{aligned}
\langle\text{término}\rangle \;::=\;\; & \langle\text{variable}\rangle \\
\mid\;\; & \lambda\langle\text{variable}\rangle.\langle\text{término}\rangle \\
\mid\;\; & (\langle\text{término}\rangle\;\langle\text{término}\rangle)
\end{aligned}
$$

- **Una variable** es un nombre: $x$, $y$, $f$.
- **Una abstracción**, $\lambda x.M$, es la función de parámetro $x$ y cuerpo $M$: la que, aplicada
  a un argumento, da $M$ con el argumento en lugar de $x$. Es la `(lambda (x) M)` de Scheme, con un
  solo parámetro y sin nombre. Después del punto viene un término entero: en $\lambda x.(x\,y)$ el
  cuerpo es la aplicación $(x\,y)$.
- **Una aplicación**, $(M\,N)$, es la función $M$ aplicada al argumento $N$. Va siempre entre
  paréntesis, y tiene siempre dos términos: el **operador** y el **operando**.

Con esas tres reglas, $\lambda f.\lambda x.(f\,(f\,x))$ es un término: una abstracción cuyo cuerpo
es otra abstracción, cuyo cuerpo es una aplicación. Aplicada a una función $f$, da la función que
aplica $f$ dos veces. En cambio, no son términos $(x\,y\,z)$, porque una aplicación tiene dos
términos y no tres; $\lambda x\,y.M$, porque una λ liga una sola variable; ni $(\lambda x.x)$, porque
los paréntesis marcan una aplicación y aquí encierran un término solo.

MacLennan, como la mayoría de los libros, usa abreviaturas: omite los paréntesis de la aplicación
(escribe $M\,N\,P$ por $((M\,N)\,P)$) y escribe $\lambda x y.M$ por $\lambda x.\lambda y.M$. El curso no
las usa: cada aplicación lleva sus paréntesis, como en la cátedra y como en Scheme.

Un término es un árbol. Una abstracción es un nodo con su variable y un hijo, el cuerpo; una
aplicación, un nodo `@` con dos hijos, el operador y el operando; una variable, una hoja. El árbol de
$\lambda f.\lambda x.(f\,(f\,x))$:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  lf [label="λf"]
  lx [label="λx"]
  a1 [label="@"]
  f1 [label="f"]
  a2 [label="@"]
  f2 [label="f"]
  x1 [label="x"]
  lf -> lx
  lx -> a1
  a1 -> f1
  a1 -> a2
  a2 -> f2
  a2 -> x1
}
```

En Scheme, un término se guarda como un dato, en una lista citada: una variable es un símbolo, una
abstracción es la lista de tres elementos `(λ x M)`, y una aplicación, la lista de dos elementos
`(M N)`. La sección 1.9 ya mostró que `'(λ x x)` es una lista de tres símbolos que representa la
identidad. Las tres maneras de escribir lo mismo:

| Clase | Notación de la cátedra | Como lista | En Scheme |
|---|---|---|---|
| variable | $x$ | `x` | `x` |
| abstracción | $\lambda x.(f\,x)$ | `(λ x (f x))` | `(lambda (x) (f x))` |
| aplicación | $(f\,x)$ | `(f x)` | `(f x)` |

La lista sigue al árbol: cada paréntesis abre un nodo. Una abstracción de la lista lleva sus propios
paréntesis, que la notación de la cátedra no tiene, y por eso $(\lambda x.x\;\lambda y.y)$ se escribe
`((λ x x) (λ y y))`.

::: ejemplo 6-4-terminos Variable, abstracción y aplicación
<small>Fuentes: ML-8-ej2, ML-10-ej3, ROJ-1-gramatica, BB-2.1, BB-2.3, TAPL-5.1-sintaxis, PLLC-1.5,
MIC-ej-expresiones-lambda, MIC-ej-def-y-trazas, MIC-ej-notaciones-simplificadas.</small>
:::

- **Datos, no código.** Cada término está citado, y su valor es él mismo. Sin la cita, Scheme
  intentaría evaluar `(λ x x)` y respondería que `λ` no está definida: en el curso, el código
  escribe siempre `lambda`, y `λ` aparece solo dentro de un término.
- **Las partes.** En una abstracción, `cadr` da el parámetro y `caddr` el cuerpo; en una aplicación,
  `car` da el operador y `cadr` el operando. `dos-veces` es $\lambda f.\lambda x.(f\,(f\,x))$: su
  cuerpo es otra abstracción, y el cuerpo de esa, la aplicación `(f (f x))`.
- **`texto-del-termino`.** Devuelve la cadena del término en la notación de la cátedra, con un caso
  por clase de término. Un símbolo es una variable, y su texto es su nombre, que da
  `symbol->string`. Una lista que empieza con `λ` es una abstracción: su texto es `λ`, el parámetro,
  un punto y el texto del cuerpo. Cualquier otra lista es una aplicación: paréntesis, el texto del
  operador, un espacio, el texto del operando. Es una recursión como las de la sección 1.8, pero
  con dos llamadas en el caso de la aplicación, una por cada parte.
- **Una traza.** Para `'(λ x (f x))`:
  `(texto-del-termino '(λ x (f x)))` es `(string-append "λ" "x" "." (texto-del-termino '(f x)))`; la
  llamada de adentro es una aplicación, y da `(string-append "(" "f" " " "x" ")")`, que es
  `"(f x)"`. El resultado es `"λx.(f x)"`.

Para probar una variante: escribir como lista $(\lambda x.(x\,x)\;y)$ y pedir su texto; agregar a
`texto-del-termino` un caso para los números, con `number->string`, y probarlo con `'(f 3)`.

Leer la notación de la cátedra, el camino inverso, desde la cadena hasta la lista, es la primera etapa
del reductor del capítulo 9.

::: predecir 6-4-01 ¿Es un término?
★ **(1)** En la primera tabla, decidir si cada cadena es un término de la gramática de la cátedra.
En la segunda, decir si cada término es una variable, una abstracción o una aplicación. En la
tercera, escribir cada término como una lista de Scheme, citada: `'(λ x (x y))`.

En las tablas de términos, la letra λ se escribe con el botón λ que está junto a cada casilla, o
tecleando `\`, que la casilla convierte en λ. En el editor de los bloques de código, Ctrl+\
(Cmd+\ en Mac) también escribe λ.

<small>Fuentes: FRSF-guia1-ej1, FRSF-guia1-ej3, ML-8.3, ML-8.4, ML-10.15, BB-ej-2.1,
PLLC-ej-conjuntos-por-gramatica, PLLC-1.1, PLLC-ej-convenciones-de-parentesis, MIC-2.1.</small>
:::

[Solución del ejercicio 6-4-01](./soluciones-6-4.md#ejercicio-6-4-01)

## Libres y ligadas

La matemática está llena de variables que no se pueden reemplazar por un valor desde afuera. En
$\sum_{i=1}^{n} i^2$, el valor depende de $n$, pero no de $i$: $i$ es un nombre de uso interno, que
la sumatoria **liga**, y que recorre los valores de 1 a $n$. Se puede renombrar, y
$\sum_{k=1}^{n} k^2$ es la misma suma. $n$, en cambio, es **libre**: su valor viene de afuera. Lo
mismo pasa en otras notaciones:

| Expresión | Ligada | Libre | Depende de |
|---|---|---|---|
| $\sum_{i=1}^{n} i^2$ | $i$ | $n$ | $n$ |
| $\int_0^1 x \cdot y \, dx$ | $x$ | $y$ | $y$ |
| $\{x \mid x > a\}$ | $x$ | $a$ | $a$ |
| $\forall x\,(x + a > x)$ | $x$ | $a$ | $a$ |

En cada una hay un **sitio de ligadura** (el $i$ debajo de $\sum$, el $dx$, el $x$ antes de la
barra, el $x$ que sigue a $\forall$), un **alcance** (la expresión donde vale esa ligadura) y las **apariciones** de la variable
dentro del alcance, que son **ligadas**. Una aparición fuera de todo alcance de su nombre es
**libre**. Renombrar una variable ligada, en su sitio de ligadura y en todas sus apariciones, no
cambia el significado, siempre que el nombre nuevo no choque con otro: $\sum_{n=1}^{n} n^2$ ya no
dice nada sensato.

En el cálculo lambda hay un solo sitio de ligadura: la variable que sigue a una λ. Su alcance es el
cuerpo de la abstracción. Las definiciones siguen las de la cátedra, con una diferencia en la
primera, que se explica después de la lista:

- una aparición de $x$ es **ligada** si está dentro del cuerpo $M$ de un subtérmino de la forma
  $\lambda x.M$;
- $x$ aparece **libre** en $N$ si $N$ es la variable $x$; si $N$ es $\lambda z.M$, con $z$ distinta
  de $x$, y $x$ aparece libre en $M$; o si $N$ es $(P\,Q)$ y $x$ aparece libre en $P$ o en $Q$;
- $x$ es una **variable libre** de un término si aparece libre en él al menos una vez.

La cátedra dice «ocurrencia» donde este curso dice «aparición», y cuenta también como ocurrencia
ligada la variable que sigue a la λ: en $\lambda y.(y\,y)$ cuenta tres ocurrencias ligadas de $y$.
En este curso ese lugar es el sitio de ligadura y no se cuenta: $\lambda y.(y\,y)$ tiene dos
apariciones ligadas de $y$. Para contar como la cátedra, a las apariciones ligadas de este curso se
les suma una por cada λ que liga esa variable; las libres se cuentan igual.

Un término sin variables libres se llama **cerrado**, o **combinador**. Una misma variable puede ser
libre y ligada en el mismo término, en apariciones distintas. En
$(\lambda x.(y\,x)\;\lambda y.(x\,y))$, la primera abstracción liga la $x$ de su cuerpo, y la $y$
de ese cuerpo es libre; la segunda liga su $y$, y su $x$ es libre. En el árbol, cada aparición
ligada tiene una flecha punteada hasta la λ que la liga, y las libres, el borde grueso:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  a [label="@"]
  lx [label="λx"]
  ly [label="λy"]
  a1 [label="@"]
  a2 [label="@"]
  y1 [label="y", color="#e8590c", penwidth=2.5]
  x1 [label="x"]
  x2 [label="x", color="#e8590c", penwidth=2.5]
  y2 [label="y"]
  a -> lx
  a -> ly
  lx -> a1
  ly -> a2
  a1 -> y1
  a1 -> x1
  a2 -> x2
  a2 -> y2
  x1 -> lx [style=dashed, constraint=false]
  y2 -> ly [style=dashed, constraint=false]
}
```

Cuando dos λ anidadas ligan el mismo nombre, como en $\lambda x.\lambda x.(x\,y)$, una aparición
pertenece a la **más cercana** que la encierra: la de adentro hace sombra a la de afuera, como un
`let` dentro de otro en la sección 1.7. Lo que importa de una variable ligada es a qué λ apunta su
flecha, no su nombre: $\lambda x.x$ y $\lambda y.y$ son el mismo término, la identidad, escrito con
nombres distintos.

La sección 1.7 definió lo mismo para Scheme: en `(lambda (x) (+ x y))`, `x` es ligada e `y` libre.
El ejemplo vuelve sobre esas ideas con procedimientos que se pueden ejecutar.

::: ejemplo 6-4-ligaduras Libres y ligadas
<small>Fuentes: ML-8-ej1, ROJ-1.1-libres-ligadas, BB-1-beta, BB-2.4, TAPL-5.1-alcance,
TAPL-5.3-terminos.</small>
:::

- **Renombrar.** `(lambda (x) (* x x))` y `(lambda (u) (* u u))` son el mismo procedimiento. En
  `(lambda (x) (+ x y))`, la `y` libre toma el valor de la global, 10, y el resultado es 11; pero
  renombrar `x` como `y` da `(lambda (y) (+ y y))`, donde la `y` que era libre quedó dentro del
  alcance del parámetro: el valor pasa a 2. Es la pregunta de la actividad del principio, y la de
  $\sum_{n=1}^{n} n^2$.
- **Libre y ligada a la vez.** En `(list x ((lambda (x) (+ x 1)) 5))`, la primera `x` es la global,
  100, y la segunda es el parámetro, 5. En el `let`, `(+ x 1)` está afuera del alcance de su
  propia variable, y usa la `x` global: el `let` la liga solo en su cuerpo.
- **La más cercana.** En `(lambda (x) (lambda (x) (* x 10)))`, la `x` del cuerpo es la del `lambda`
  de adentro, y el resultado usa el segundo argumento, 2. Con otro nombre adentro, `z`, la `x` es la
  de afuera, y da 10.
- **Las primitivas también.** `+` y `*` son variables libres de casi todas las expresiones: su
  valor viene del entorno global. En `((lambda (+) (+ 2 3)) *)`, el parámetro se llama `+` y recibe
  la multiplicación: da 6.

Para probar una variante: en `(lambda (f) (lambda (x) (f (g x))))`, decir qué variables son libres
y comprobarlo definiendo antes solo algunas de ellas; renombrar `x` como `g` y ver qué cambia.

::: predecir 6-4-02 Libres y ligadas, en tabla
★ **(2)** En la primera tabla, cada fila marca entre corchetes una aparición de una variable:
decidir si es el sitio de ligadura, una aparición ligada o una aparición libre. En la segunda,
escribir la lista de las variables libres de cada término o expresión, citada, en orden
alfabético (`'(x y)`), y la lista vacía, `'()`, si no tiene ninguna.

<small>Fuentes: FRSF-guia1-ej2, ML-8.1, TSPL-2.5.3, RFSE-ej-variables-ligadas, PLLC-ej-valores-y-beta-v,
MIC-ej-libres-y-ligadas, MIC-2.5.</small>
:::

[Solución del ejercicio 6-4-02](./soluciones-6-4.md#ejercicio-6-4-02)

## Sustituir sin capturar

$[N/x]M$ es el término que queda al poner $N$ en lugar de cada aparición **libre** de $x$ en $M$.
Se lee «$N$ en lugar de $x$ en $M$». Es lo que hace la regla de aplicación de la sección 2.6:
aplicar $\lambda x.M$ a $N$ da el cuerpo $M$ con el argumento en lugar del parámetro, y la sección
6.5 lo escribe como la regla β, $(\lambda x.M\;N) = [N/x]M$. La cátedra define la sustitución con
seis reglas, una por cada forma que puede tener $M$ (y escribe $:=:$ donde aquí va $=$):

$$
\begin{array}{lll}
1. & [N/x]\,x = N \\
2. & [N/x]\,y = y & \text{si } y \neq x \\
3. & [N/x]\,(P\,Q) = ([N/x]P\;\;[N/x]Q) \\
4. & [N/x]\,\lambda x.M = \lambda x.M \\
5. & [N/x]\,\lambda y.M = \lambda y.[N/x]M & \text{si } y \text{ no está libre en } N \text{, o } x \text{ no está libre en } M \\
6. & [N/x]\,\lambda y.M = \lambda z.[N/x][z/y]M & \text{si } y \text{ está libre en } N \text{ y } x \text{ está libre en } M
\end{array}
$$

En la regla 6, $z$ es un nombre nuevo: una variable que no está libre ni en $N$ ni en $M$.

Una variable se reemplaza si es la $x$ (regla 1) y queda si es otra (regla 2); en una aplicación
se sustituye en las dos partes (regla 3). Una abstracción que liga la misma $x$ queda igual, porque
adentro no hay ninguna $x$ libre (regla 4). En una que liga otra variable se entra en el cuerpo si
no hay peligro (regla 5). El peligro es el caso de la regla 6: $N$ tiene una $y$ libre, y el cuerpo una $x$
que se va a reemplazar; copiar $N$ adentro de $\lambda y$ dejaría esa $y$ ligada por una λ que no
era suya. Primero se renombra el parámetro, y después se entra.

Una sustitución resuelta, un paso por renglón, con la regla de cada paso:

$$
\begin{aligned}
[(g\,z)/x]\;\lambda w.(w\,x) &= \lambda w.[(g\,z)/x](w\,x) && \text{regla 5: } w \text{ no está libre en } (g\,z) \\
&= \lambda w.([(g\,z)/x]w\;\;[(g\,z)/x]x) && \text{regla 3} \\
&= \lambda w.(w\;(g\,z)) && \text{reglas 2 y 1}
\end{aligned}
$$

### La captura

Sin la regla 6, la regla 5 se aplicaría siempre, y fallaría. Al sustituir $w$ por $x$ en
$\lambda w.(w\,x)$, que es la función que aplica su argumento a la $x$ libre, la regla 5 daría
$\lambda w.(w\,w)$: la función que aplica su argumento a sí mismo. La $w$ que entró era libre, una
variable de afuera, y quedó **capturada** por la λ. El significado cambió, y no por la sustitución,
sino por un choque de nombres:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  label="con captura: λw.(w w)"
  labelloc=b
  lw [label="λw"]
  a [label="@"]
  w1 [label="w"]
  w2 [label="w", color="#e8590c", penwidth=2.5]
  lw -> a
  a -> w1
  a -> w2
  w1 -> lw [style=dashed, constraint=false]
  w2 -> lw [style=dashed, constraint=false, color="#e8590c", penwidth=2.5]
}
```

La regla 6 primero cambia el nombre del parámetro por uno que no esté en uso, $z$:
$\lambda z.[w/x][z/w](w\,x) = \lambda z.[w/x](z\,x) = \lambda z.(z\,w)$. Cambiar el nombre de una
variable ligada, en su sitio y en todas sus apariciones, por uno que no aparezca en el cuerpo, ni
libre ni ligado, se llama **renombre α**, y no cambia el término: $\lambda w.(w\,x)$ y $\lambda z.(z\,x)$ son la misma
función. Después del renombre, la $w$ que entra queda libre, como estaba:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  label="sin captura: λz.(z w)"
  labelloc=b
  lz [label="λz"]
  a [label="@"]
  z1 [label="z"]
  w2 [label="w", color="#e8590c", penwidth=2.5]
  lz -> a
  a -> z1
  a -> w2
  z1 -> lz [style=dashed, constraint=false]
}
```

El mismo problema apareció en las soluciones de la sección 1.7: al expandir un `or` con un `lambda`,
el parámetro capturaba un nombre de la expresión, y había que elegir uno que el `or` no usara. Scheme
no tiene el problema al aplicar un procedimiento, porque no copia texto: el cuerpo busca cada
variable libre en el entorno donde se creó el procedimiento (el alcance léxico de la sección 1.7).
El ejemplo usa eso para comprobar, con valores, una sustitución hecha a mano.

::: ejemplo 6-4-sustitucion Sustituir sin capturar
<small>Fuentes: ML-8-ej3, FRSF-lambda-sust, ROJ-1.2-sustitucion, BB-2.8, TAPL-5.3-sustitucion,
PLLC-ej-gramatica-y-sustitucion, MIC-ej-conversion-alfa.</small>
:::

- **Aplicar es sustituir.** Con $M = \lambda y.(x\,(x\,y))$ y $N$ el doble,
  $[N/x]M = \lambda y.(N\,(N\,y))$ por las reglas 5, 3, 1 y 2. En Scheme, aplicar
  `(lambda (x) (lambda (y) (x (x y))))` a `doble` da un procedimiento que, con 5, da 20; el término
  sustituido a mano, `(lambda (y) (doble (doble y)))`, también da 20.
- **Los términos como datos.** Las listas citadas son $M$ y el resultado, escritos como en la tabla
  de arriba; con `doble` en el lugar de $N$.
- **La captura, con valores.** $M = \lambda y.(\textit{list}\;x\;y)$, con $x$ libre, y $N = y$, que
  afuera vale el símbolo `afuera`. Scheme aplica sin capturar, y da `(afuera 1)`. La sustitución que
  captura, `(lambda (y) (list y y))`, da `(1 1)`: otro procedimiento. La de la regla 6,
  `(lambda (z) (list y z))`, da `(afuera 1)`, lo mismo que la aplicación.

Para probar una variante: con `(define y 'afuera)`, comprobar del mismo modo que
$[y/x]\lambda w.(\textit{list}\;w\;x)$ es $\lambda w.(\textit{list}\;w\;y)$ por la regla 5, sin
renombrar nada, porque la $y$ que entra no choca con $w$.

En el capítulo 9 la sustitución se escribe como una función de Scheme sobre las listas, con un
renombre que inventa el nombre nuevo. Aquí se hace a mano, regla por regla, como en los exámenes parciales de la
cátedra.

::: predecir 6-4-03 Sustituciones con las seis reglas
★ **(2)** En la primera tabla, escribir como lista el resultado de cada sustitución; cuando hace
falta un nombre nuevo, el pedido dice cuál usar. En la segunda, elegir la regla que se aplica en el
primer paso de cada sustitución. En la tercera, decidir si cada renombre deja el término con el
mismo significado.

<small>Fuentes: FRSF-guia1-ej5, ML-9.1, ML-9.2, ML-8.5, FRSF-mc-13, CBN-2-reglas, MIC-2.6.</small>
:::

[Solución del ejercicio 6-4-03](./soluciones-6-4.md#ejercicio-6-4-03)

## Varios parámetros y `let`

Una abstracción tiene un solo parámetro. Una función de dos se escribe como una función de uno que
devuelve otra función de uno: $\lambda x.\lambda y.M$, aplicada de a un argumento,
$((\lambda x.\lambda y.M\;a)\;b)$. La cátedra lo escribe $\lambda x_1.\lambda x_2.\ldots\lambda x_n.M$.
Esa manera de escribir funciones de varios argumentos se llama **currificación**, por Haskell Curry,
aunque ya la había usado Moses Schönfinkel. La sección 1.7 la usó sin nombrarla: `(sumador 2)`
devolvía la función que suma 2.

`let` tampoco hace falta: dar un nombre a un valor es aplicar una abstracción. La sección 1.7 mostró
que `(let ((x e)) cuerpo)` vale lo mismo que `((lambda (x) cuerpo) e)`, y el ejercicio 1-8-41
traducía uno en el otro. En el cálculo lambda, es $(\lambda x.\textit{cuerpo}\;\;e)$. El «donde» de
la matemática es lo mismo: «$x^2 + x$, donde $x = 3$» es $(\lambda x.(x^2 + x)\;\;3)$.

| Scheme con `let` | Scheme con `lambda` | Término |
|---|---|---|
| `(let ((x e)) c)` | `((lambda (x) c) e)` | $(\lambda x.c\;\;e)$ |
| `(let ((x e1) (y e2)) c)` | `((lambda (x y) c) e1 e2)` | $((\lambda x.\lambda y.c\;\;e_1)\;\;e_2)$ |
| `(let ((x e1)) (let ((y e2)) c))` | `((lambda (x) ((lambda (y) c) e2)) e1)` | $(\lambda x.(\lambda y.c\;\;e_2)\;\;e_1)$ |

En la segunda fila, $e_2$ queda afuera del alcance de $x$, como en el `let` de Scheme; en la tercera,
adentro, y puede usarla.

::: ejemplo 6-4-azucar Varios parámetros y let
<small>Fuentes: ML-8-ej5, ML-8-ej10, BB-1-currificacion, TAPL-5.2-currificacion, PLLC-1.3,
PLLC-ej-funciones-lambda, MIC-ej-abstraccion.</small>
:::

- **Dos parámetros a la vez.** `suma-de-cuadrados` recibe `x` e `y` en la misma llamada.
- **De a uno.** `suma-de-cuadrados-currificada` recibe `x` y devuelve un procedimiento que espera
  `y`. `((suma-de-cuadrados-currificada 3) 4)` son dos aplicaciones anidadas, como
  $((M\,3)\,4)$, y dan 25.
- **Aplicada a uno solo.** `(suma-de-cuadrados-currificada 3)` es un valor: la función que suma 9 al
  cuadrado de su argumento. Con nombre, `nueve-mas-cuadrado`, se aplica como cualquier otra.
- **Los términos.** $\lambda x.\lambda y.(y\,x)$ es la lista `(λ x (λ y (y x)))`, dos abstracciones
  anidadas, y su aplicación a $a$ y $b$, `(((λ x (λ y (y x))) a) b)`, dos aplicaciones anidadas.
- **`let` como aplicación.** Cada `let` del bloque tiene al lado su traducción con `lambda`, y dan lo
  mismo. En el `let` anidado, el de adentro ve `lado`, porque su `lambda` está dentro del cuerpo de
  la de afuera.

Para probar una variante: escribir `area-de-rectangulo-currificada`, aplicarla a 3 y usar el
resultado con dos anchos distintos; traducir a `lambda` un `let` de tres variables.

::: haskell
**Abstracciones.** Haskell escribe $\lambda x.M$ como `\x -> M`, con la barra en lugar de la λ, y
ML como `fn x => M`. Una abstracción de varios parámetros, `\x y -> M`, es una abreviatura de
`\x -> \y -> M`.

```haskell
sumaDeCuadrados :: Integer -> Integer -> Integer
sumaDeCuadrados x y = x * x + y * y      -- es \x -> \y -> x * x + y * y

nueveMasCuadrado :: Integer -> Integer
nueveMasCuadrado = sumaDeCuadrados 3     -- aplicada a uno solo
```

**Todas las funciones de Haskell están currificadas.** `Integer -> Integer -> Integer` se lee
`Integer -> (Integer -> Integer)`: recibe un entero y devuelve una función. Aplicar a menos
argumentos de los que la función espera no es un error, sino otra función.

**`let` y `where`.** `let x = 3 in x * x + x` y `f = x * x + x where x = 3` son la abstracción aplicada
$(\lambda x.\ldots\;3)$, escrita con el nombre antes o después. En ML: `let val x = 3 in x * x + x
end`.

**Un argumento que viaja sin calcular.** Haskell evalúa por necesidad (sección 6.2): el argumento de
una abstracción aplicada viaja como un término sin reducir, hasta que alguien necesita su valor. Es
el acumulador de `sumaDesde` de la sección 3.7: cada llamada recibía `s + x` sin sumar, y al final
el acumulador era el término `((0 + 5) + 2) + 7`. `seq` y `foldl'` obligan a calcularlo antes de
entrar, como el orden aplicativo de Scheme.
:::

## Lo que viene

La sección 6.5 calcula: la **regla β**, $(\lambda x.M\;N) \to_\beta [N/x]M$, reduce una
aplicación de una abstracción, y repetida lleva a un término sin nada más que reducir, su **forma
normal**. Elegir qué aplicación se reduce primero es elegir entre el orden aplicativo y el normal de
la sección 6.1. El reductor del capítulo 9 escribe en Scheme todo lo que estas secciones hacen a
mano.

Ejercicios de esta sección: [Práctica 6.4](./practica-6-4.md).
