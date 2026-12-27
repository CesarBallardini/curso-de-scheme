---
prev:
  text: "6.4 Cálculo lambda: sintaxis"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-4
next:
  text: "6.6 Codificar datos"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-6
---

# 6.5 Reducción y formas normales

La sección 6.4 enseñó a escribir términos y a sustituir. Esta enseña a **calcular** con ellos. El
cálculo lambda tiene una sola regla de cálculo, la **regla β**, que reduce la aplicación de una
abstracción a un argumento, y es la regla de aplicación del modelo de sustitución de la sección 2.6.
Repetida, lleva a un término donde ya no hay nada que aplicar, su **forma normal**, o no termina
nunca. Cuando hay varias aplicaciones para elegir, la elección es una **estrategia**: el orden normal
y el orden aplicativo de la sección 6.1, ahora con términos. La sección termina con el resultado
que hace del cálculo lambda un buen modelo de los lenguajes funcionales: el orden puede decidir si
se llega, pero no a dónde se llega.

Como la 6.4, esta sección supone solo el capítulo 1, la sección 2.6 y la 6.4. La notación es la de
la cátedra de Paradigmas de Programación de la UTN Santa Fe; el enfoque, el de los capítulos 8 y 9
de *Functional Programming: Practice and Theory*, de Bruce MacLennan.

::: actividad Antes de empezar
Con la regla de aplicación de la sección 2.6, calcular a mano `((lambda (x) (x x)) (lambda (y) y))`,
un paso por renglón, hasta que no quede ninguna aplicación de una `lambda`. Después, intentar lo
mismo con `((lambda (x) (x x)) (lambda (x) (x x)))`. ¿Cuántos pasos hacen falta en cada caso?
:::

## La regla β

Una abstracción aplicada a un argumento se calcula poniendo el argumento en lugar del parámetro, en
el cuerpo:

$$
(\lambda x.M\;\;N) \;\to_\beta\; [N/x]M
$$

Es lo que la cátedra llama «reemplazar el argumento nominal por el argumento efectivo», y lo que la
regla 4 de la sección 2.6 hacía con una `lambda` de Scheme. La sustitución $[N/x]M$ es la de la
sección 6.4, con sus seis reglas: solo cambian las apariciones **libres** de $x$, y la regla 6
renombra antes de capturar.

La flecha $\to_\beta$ se lee «se reduce en un paso a». La cátedra escribe el paso con un signo
igual, $(\lambda x.M\;N) = [N/x]M$, porque los dos términos significan lo mismo; el curso usa la
flecha cuando importa la dirección del cálculo, y el signo igual para decir que dos términos son
iguales, por una cadena de pasos en cualquier dirección.

El cálculo lambda puro no tiene números, pero se le pueden agregar como constantes, que no se
reducen nunca, con las funciones aritméticas como variables libres. Con la abreviatura de Scheme,
que escribe $(+\;x\;5)$ por $((+\;x)\;5)$:

$$
(\lambda x.(+\;x\;5)\;\;3) \;\to_\beta\; (+\;3\;5)
$$

Ahí termina la regla β: $(+\;3\;5)$ no tiene ninguna abstracción aplicada. Que eso valga 8 lo dice
la aritmética, no el cálculo lambda. El ejemplo compara los pasos con lo que hace Scheme.

::: ejemplo 6-5-regla-beta La regla β es el modelo de sustitución
<small>Fuentes: FRC-U4-b, CA-ej-sustitucion-de-libres, 61A-L6.1a.</small>
:::

- **Un paso.** `((lambda (x) (+ x 5)) 3)` y `(+ 3 5)` valen 8: la segunda es la primera después del
  paso β. En el cálculo, el paso es $[3/x](+\;x\;5) = (+\;3\;5)$, por las reglas 3, 2 y 1 de la
  sustitución. Las listas citadas son el redex y su reducido, escritos como términos.
- **Un paso por argumento.** `(lambda (x) (lambda (y) (- x y)))` es la resta currificada de la
  sección 6.4. Aplicada a 10 da, en un paso β, la abstracción que resta su argumento de 10; aplicada
  esa a 4, otro paso da `(- 10 4)`. Las tres expresiones valen 6.
- **Solo las apariciones libres.** En `((lambda (x) (+ x ((lambda (x) (* x x)) 4))) 12)`, el cuerpo
  tiene dos `x`: la primera es la del parámetro de afuera, y la segunda está ligada por la `lambda`
  de adentro. El paso β sustituye solo la primera; en la `lambda` de adentro, la regla 4 de la
  sustitución deja todo como está. Después, otro paso β calcula `(* 4 4)`, y la suma da 28.
- **El reemplazo ingenuo.** Reemplazar cada `x` del cuerpo por 12, sin mirar quién la liga, da
  `(+ 12 ((lambda (x) (* 12 12)) 4))`, que vale 156: el 4 queda sin usar. No es lo que hace Scheme
  ni lo que dice la regla β.

Para probar una variante: cambiar el 12 por otro número y predecir el valor antes de ejecutar;
escribir los pasos β de `(((lambda (x) (lambda (y) (- y x))) 10) 4)` y comprobarlos en el bloque.

Una reducción se escribe un paso por renglón, con el redex elegido y, al costado, la regla. Así la
piden los exámenes parciales de la cátedra: «regla β» para el paso, y los números de las reglas de la
sustitución que lo resuelven.

$$
\begin{aligned}
((\lambda x.\lambda y.(y\,x)\;\;a)\;\;\lambda z.z)
&\to_\beta (\lambda y.(y\,a)\;\;\lambda z.z) && \text{regla } \beta \text{; sustitución: reglas 5, 3, 2 y 1} \\
&\to_\beta (\lambda z.z\;\;a) && \text{regla } \beta \text{; reglas 3, 1 y 2} \\
&\to_\beta a && \text{regla } \beta \text{; regla 1}
\end{aligned}
$$

En el primer paso, el término entero no es un redex: su operador es una aplicación. El que se
reduce es ese operador, $(\lambda x.\lambda y.(y\,x)\;a)$, y el $\lambda z.z$ de afuera espera su
turno.

## Redex y forma normal

Un **redex** (de *reducible expression*) es un término de la forma $(\lambda x.M\;N)$: una
abstracción aplicada a un argumento, el único lugar donde se puede aplicar la regla β. Un término
puede tener varios, uno dentro de otro o uno al lado de otro. En
$(\lambda f.(\lambda y.(f\,y)\;a)\;\;g)$ hay dos: el término entero, cuyo operador es una
abstracción, y $(\lambda y.(f\,y)\;a)$, adentro de su cuerpo. En cambio, $(f\;\lambda y.y)$ no
es un redex: su operador es una variable, y la regla β solo reduce una aplicación cuyo operador es
una abstracción.

Un término sin ningún redex está en **forma normal**: es una respuesta, no queda nada por calcular.
$\lambda f.\lambda x.(f\,(f\,x))$, $(x\,y)$ y $\lambda z.z$ lo están; $\lambda x.(\lambda y.y\;x)$
no, porque tiene un redex adentro del cuerpo. Si un término $P$ se reduce, en cero o más pasos, a
un término $Q$ en forma normal, se dice que $Q$ es **la forma normal de $P$**.

No todo término tiene forma normal. La autoaplicación $\lambda x.(x\,x)$ recibe un argumento y lo
aplica a sí mismo. Aplicada a la identidad llega en dos pasos a la identidad, como en la actividad.
Aplicada a sí misma, da el término que se llama $\Omega$:

$$
\Omega \;=\; (\lambda x.(x\,x)\;\;\lambda x.(x\,x)) \;\to_\beta\; [\lambda x.(x\,x)/x](x\,x)
\;=\; (\lambda x.(x\,x)\;\;\lambda x.(x\,x))
$$

El paso β da otra vez $\Omega$, y $\Omega$ es su único redex: la reducción no termina, y $\Omega$
no tiene forma normal. Su valor es $\bot$, el de un cálculo que no termina en la sección 6.1. Otros
términos sin forma normal no se repiten, sino que crecen en cada paso, como
$(\lambda x.((x\,x)\,b)\;\;\lambda x.((x\,x)\,b))$, que pasa a
$((\lambda x.((x\,x)\,b)\;\;\lambda x.((x\,x)\,b))\;\;b)$, y así para siempre.

```mermaid
flowchart LR
  O["$$\Omega = (\lambda x.(x\,x)\;\lambda x.(x\,x))$$"]
  O -->|"$$\to_\beta$$"| O
```

En Scheme, $\Omega$ es un procedimiento que se llama a sí mismo sin hacer nada más. El bloque no
termina: se corta con **Detener**.

```scheme
((lambda (x) (x x)) (lambda (x) (x x)))
```

::: predecir 6-5-01 Redex y forma normal
★ **(1)** En la primera tabla, decidir si cada término está en forma normal. En la segunda, contar
sus redex. En la tercera, escribir como lista el redex de más afuera a la izquierda, el que tiene su
λ más a la izquierda en el texto. La λ se escribe con el botón λ de la casilla o tecleando `\`.

<small>Fuentes: FRSF-guia1-ej4, ML-8.7, TFP-regla-2, BB-ej-2.6, PLLC-1.4.</small>
:::

[Solución del ejercicio 6-5-01](./soluciones-6-5.md#ejercicio-6-5-01)

## Estrategias de reducción

Cuando un término tiene varios redex, hay que elegir cuál reducir primero. Las dos estrategias de la
cátedra son las de la sección 6.1, escritas con términos:

- **Orden normal**: se reduce siempre el redex **de más afuera a la izquierda**, el que tiene su λ
  más a la izquierda en el texto. El argumento entra en el cuerpo sin calcular.
- **Orden aplicativo**: se reduce primero el redex **de más adentro a la izquierda**, uno que no
  contiene a ningún otro. Antes de aplicar una abstracción se calculan sus dos partes, la
  abstracción y el argumento.

El término $(\lambda x.a\;\;\Omega)$ es una función constante, que siempre da $a$, aplicada a
$\Omega$. Tiene dos redex: el término entero y $\Omega$. El orden normal reduce el de afuera, y
como $x$ no aparece en el cuerpo, el argumento desaparece sin calcularse: un paso, y la forma
normal es $a$. El orden aplicativo reduce primero $\Omega$, que da $\Omega$, y vuelve a empezar:

```mermaid
flowchart LR
  T["$$(\lambda x.a\;\;\Omega)$$"]
  A["$$a$$"]
  T -->|orden normal| A
  T -->|orden aplicativo| T
```

Es la salvedad que la sección 2.2 anunció, con $(\lambda x.1\;\;(/\;1\;0))$: un orden puede
llegar a un valor y otro no. La cátedra lo muestra con un argumento que, además, crece en cada paso.

::: ejemplo 6-5-estrategias Orden normal y orden aplicativo
<small>Fuentes: FRSF-lambda-estrategias, ML-8-ej4, HtDP2e-ej-284, L26-ej1, BB-4.2, BB-4.3, BB-4.6,
BB-ej-4.8, TAPL-5.1-beta, TAPL-5.2-omega, PLLC-4.15, PLLC-5.1, MIC-ej-identidad,
MIC-ej-autoaplicacion, MIC-ej-aplicar-funcion, MIC-ej-funciones-de-funciones, MIC-ej-forma-normal,
MIC-ej-orden-normal, MIC-ej-lambda-en-lisp.</small>
:::

- **La autoaplicación aplicada a la identidad.** $(\lambda x.(x\,x)\;\lambda y.y) \to_\beta
  (\lambda y.y\;\lambda y.y) \to_\beta \lambda y.y$. En Scheme el resultado es un procedimiento, y
  para ver cuál es se lo aplica a 5: las tres expresiones, una por paso, dan 5.
- **$\Omega$ como dato.** La lista citada se puede mirar sin calcularla: tiene dos copias de
  `(λ x (x x))`. Sin la cita, es el bloque de arriba, que no termina.
- **Una función constante.** `((lambda (x) 'a) (+ 1 2))` da `a`. Scheme calculó `(+ 1 2)` antes de
  entrar, y no lo usó. Con $\Omega$ en lugar de `(+ 1 2)`, Scheme no termina: va en el bloque de
  abajo.
- **El orden normal, imitado.** Una `lambda` sin parámetros, `(lambda () Ω)`, ya es un valor: Scheme
  no entra en su cuerpo hasta que alguien la llama. Pasarla como argumento es pasar $\Omega$ sin
  calcular, como hace el orden normal, y la función constante da `a`. Es la idea de `delay`, de la
  sección 6.2.
- **El argumento que se usa dos veces.** En el último grupo, `list` hace el papel de la $f$ de
  $(\lambda x.((f\,x)\,x)\;\;(\lambda y.y\;a))$. El orden aplicativo calcula el argumento una vez y
  después lo copia; el normal copia el redex sin calcular y lo calcula dos veces. Las tres
  expresiones dan `(a a)`.

El mismo término, reducido en los dos órdenes, con la cuenta de los pasos:

$$
\begin{aligned}
\text{normal:}\quad (\lambda x.((f\,x)\,x)\;\;(\lambda y.y\;a))
&\to_\beta ((f\;(\lambda y.y\;a))\;\;(\lambda y.y\;a)) \\
&\to_\beta ((f\,a)\;\;(\lambda y.y\;a)) \to_\beta ((f\,a)\,a) \\
\text{aplicativo:}\quad (\lambda x.((f\,x)\,x)\;\;(\lambda y.y\;a))
&\to_\beta (\lambda x.((f\,x)\,x)\;\;a) \to_\beta ((f\,a)\,a)
\end{aligned}
$$

Tres pasos contra dos: el orden normal termina en más casos, pero a veces trabaja de más, como mostró la
sección 2.6 con `(cuadrado (- 7 3))`. Haskell evita el trabajo repetido con la evaluación por
necesidad de la sección 6.2: copia una referencia al argumento, no el argumento, y lo calcula una
sola vez.

Para probar una variante: ejecutar el bloque de abajo, que no termina, y cortarlo con Detener;
cambiar `'a` por `x` en la función constante del ejemplo y pensar qué pasa con el argumento
demorado.

```scheme
((lambda (x) 'a) ((lambda (x) (x x)) (lambda (x) (x x))))
```

Scheme usa el orden aplicativo, con una diferencia: nunca entra en el cuerpo de una `lambda` que no
se llamó. Una `lambda` es ya un valor, aunque su cuerpo tenga redex. En el cálculo lambda, en
cambio, una forma normal no puede tener redex en ningún lugar, tampoco bajo una λ. Cuando hace falta
distinguirlas, las estrategias que no entran en las abstracciones se llaman **por valor** (la de
Scheme) y **por nombre** (el orden normal que se detiene ante una λ); el capítulo 9 escribe las
cuatro.

::: predecir 6-5-02 Forma normal paso a paso
★ **(2)** Como el ejercicio 2 de los parciales de la cátedra: reducir cada término hasta su forma
normal, con la estrategia indicada. En las tres primeras tablas, escribir como lista el término que
queda después de cada paso β, uno por fila. En la cuarta, elegir la regla de la sustitución que se
aplica en el primer paso de cada sustitución. En la quinta, decidir qué estrategia da cada paso de
las dos reducciones del segundo término. Conviene escribir antes la reducción en un papel, un paso
por renglón, con la regla de cada uno.

<small>Fuentes: FRSF-guia1-ej6, FRSF-parcial-2C2022-ej2, FRSF-parcial-1C2023-ej2,
FRSF-parcial-1C2015-ej2, FRSF-parcial-2C2018-ej2, FRSF-lambda-resol-2013, FRSF-lambda-resol-2014,
ML-8.8, ML-8.6, BB-ej-2.5, BB-ej-2.7, PLLC-4.1, MIC-2.2.</small>
:::

[Solución del ejercicio 6-5-02](./soluciones-6-5.md#ejercicio-6-5-02)

## Una sola forma normal

El **grafo de reducción** de un término muestra todas sus reducciones a la vez: sus nodos son el
término y todos los que se alcanzan desde él, y hay una flecha de un nodo a otro por cada redex
cuyo paso β lleva del primero al segundo. Dos términos que solo difieren en el nombre de sus
variables ligadas son el mismo nodo. Una estrategia es un camino por el grafo.

El término $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$ tiene dos redex, y su grafo seis nodos. El orden
normal baja por la izquierda, y copia el redex $(\lambda y.y\;a)$, que después hay que reducir dos
veces; el aplicativo va por la derecha, en dos pasos. Todos los caminos terminan en $(a\,a)$:

```mermaid
flowchart TB
  T0["$$(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$$"]
  T1["$$((\lambda y.y\;a)\;\;(\lambda y.y\;a))$$"]
  T2["$$(\lambda x.(x\,x)\;\;a)$$"]
  T3["$$(a\;\;(\lambda y.y\;a))$$"]
  T4["$$((\lambda y.y\;a)\;\;a)$$"]
  T5["$$(a\,a)$$"]
  T0 -->|"$$\to_\beta$$"| T1
  T0 -->|"$$\to_\beta$$"| T2
  T1 -->|"$$\to_\beta$$"| T3
  T1 -->|"$$\to_\beta$$"| T4
  T3 -->|"$$\to_\beta$$"| T5
  T4 -->|"$$\to_\beta$$"| T5
  T2 -->|"$$\to_\beta$$"| T5
```

Que todos los caminos se junten no es una casualidad de este término. Se escribe $M \twoheadrightarrow N$
cuando $M$ se reduce a $N$ en cero o más pasos. El cálculo lambda tiene la **propiedad del
diamante** para esa reducción: si un término se reduce a dos, esos dos se reducen a uno común.

```mermaid
flowchart TB
  M["$$M$$"]
  P["$$P$$"]
  Q["$$Q$$"]
  T["$$T$$"]
  M -->|"$$\twoheadrightarrow$$"| P
  M -->|"$$\twoheadrightarrow$$"| Q
  P -.->|"$$\twoheadrightarrow$$"| T
  Q -.->|"$$\twoheadrightarrow$$"| T
```

De ahí sale el **teorema de Church-Rosser**, que Alonzo Church y J. Barkley Rosser demostraron en
1936: si dos términos son iguales, por una cadena de pasos en cualquier dirección, los dos se reducen
a un término común. El curso lo enuncia sin demostración. Tiene tres consecuencias:

1. **La forma normal es única**, salvo el nombre de las variables ligadas. Dos formas normales de
   un mismo término se reducirían a un término común, pero una forma normal no se reduce a nada más
   que a sí misma: son el mismo término.
2. **El cálculo no dice cualquier cosa.** $\lambda x.\lambda y.x$ y $\lambda x.\lambda y.y$ son
   formas normales distintas, y por lo tanto no son iguales. Si lo fueran, todos los términos lo
   serían.
3. **Ninguna estrategia da un resultado equivocado.** Una estrategia puede no terminar, como el orden
   aplicativo con $(\lambda x.a\;\Omega)$, pero si termina, termina en la forma normal.

Falta saber cuál estrategia conviene. El **teorema de normalización** responde: si un término tiene
forma normal, el orden normal llega a ella. Es la versión con términos de lo que la sección 6.1
dijo con valores: si el orden aplicativo da un valor, el normal da el mismo, y a veces el normal da
un valor donde el aplicativo no termina.

El resultado vale también para otros sistemas de reglas, aunque no para cualquiera. Las ecuaciones de la sección 3.3, leídas de
izquierda a derecha, eran reglas de reescritura, como las de los árboles de la sección 4.6: en todos
esos casos, el valor no depende del orden en que se aplican. Es la razón de la libertad de la
sección 2.2: sin efectos, el orden de evaluación puede cambiar cuánto se trabaja o si se termina,
pero no el valor al que se llega.

::: ejemplo 6-5-church-rosser Una sola forma normal
<small>Fuentes: ML-9-ej1, TFP-ej-church-rosser, BB-4.9, BB-4.20, PLLC-ej-consistencia,
PLLC-ej-formas-normales, MIC-ej-church-rosser.</small>
:::

- **Los nodos del grafo.** Las seis primeras formas son los seis términos del grafo, como listas,
  en el orden en que los encuentra un recorrido por niveles desde la raíz.
- **La misma forma en Scheme.** En `((lambda (x) (* x x)) ((lambda (y) (+ y 1)) 4))`, el operador
  usa dos veces su argumento, como $\lambda x.(x\,x)$, y el operando es otra aplicación de una
  `lambda`, como $(\lambda y.y\;a)$. Las expresiones que siguen son los nodos de su grafo, con
  `(+ 4 1)` en el lugar de $a$, y todas valen 25.
- **Los dos órdenes en Scheme.** La primera de las dos últimas formas es el camino aplicativo, el
  de Scheme. La segunda pasa el operando dentro de una `lambda` sin parámetros, y el cuerpo la llama,
  `(x)`, cada vez que lo usa: el operando se calcula dos veces, como en el orden normal, y el valor
  es el mismo.

Para probar una variante: dibujar el grafo de $(\lambda x.(x\,b)\;\;(\lambda y.y\;a))$, que tiene
cuatro nodos, y marcar el camino de cada estrategia.

::: predecir 6-5-03 Opción múltiple: regla β, redex y forma normal
★ **(1)** Como el ejercicio 1 de los parciales de la cátedra. En la primera tabla, cada fila es una
pregunta con cuatro opciones: elegir la correcta. En la segunda, decidir si cada frase es verdadera
o falsa.

<small>Fuentes: FRSF-mc-1, FRSF-mc-4, FRSF-mc-8, FRSF-mc-9, FRSF-mc-11, FRSF-parcial-2C2022-ej1a,
FRSF-parcial-2C2022-ej1b, FRSF-parcial-2C2022-ej1c, FRSF-parcial-2C2022-ej1e,
FRSF-parcial-1C2015-ej1.1, FRSF-parcial-1C2015-ej1.2, FRSF-parcial-1C2015-ej1.3.</small>
:::

[Solución del ejercicio 6-5-03](./soluciones-6-5.md#ejercicio-6-5-03)

::: haskell
**Orden normal, sin entrar en las abstracciones.** Haskell reduce el redex de más afuera, como el
orden normal, pero se detiene cuando el resultado es una abstracción o un constructor: no reduce el
cuerpo de una función que nadie llamó. Por eso una función constante aplicada a un cálculo sin fin
da su valor:

```haskell
omega :: a
omega = omega            -- un cálculo que no termina

constante :: b -> Char
constante _ = 'a'

-- constante omega  da  'a': el argumento no se calcula
```

**Una sola vez.** Un argumento que el cuerpo usa dos veces se calcula una sola, la primera vez que
hace falta (evaluación por necesidad, sección 6.2): el orden normal, sin su trabajo repetido.

**ML y Scheme**, en cambio, evalúan en orden aplicativo: en ML, `(fn _ => 1) (loop ())` no termina
si `loop` no termina.
:::

## Lo que viene

La sección 6.6 usa la regla β para algo más que calcular: con abstracciones solas se escriben los
booleanos, los pares y los números naturales, y las operaciones sobre ellos se calculan reduciendo.
El reductor del capítulo 9 escribe en Scheme lo que esta sección hizo a mano: la lista de los
redex, un paso β con sustitución sin captura, y la forma normal con un tope de pasos.

Ejercicios de esta sección: [Práctica 6.5](./practica-6-5.md).
