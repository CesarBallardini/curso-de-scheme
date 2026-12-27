---
prev:
  text: "6.6 Codificar datos"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-6
next:
  text: "6.8 Prueba por inducción"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-8
---

# 6.7 Recursión sin nombres

La sección 6.6 dejó al cálculo lambda con booleanos, pares y números, pero sin recursión. Una
función recursiva de Scheme, como `largo`, se llama a sí misma **por su nombre**, y en el cálculo
lambda no hay nombres: las mayúsculas de la sección 6.6 abrevian términos, y un término no puede
contenerse a sí mismo. Esta sección muestra que la recursión no necesita nombres. Se llega a ella
como en el capítulo 9 de *The Little Schemer*, de Daniel Friedman y Matthias Felleisen: con cambios
chicos a un programa de Scheme que funciona, uno por vez, comprobando cada uno. El resultado, escrito
al final en la notación de la cátedra, es un término que se aplica a sí mismo: el **combinador Y**,
que da la recursión con orden normal, y su versión para Scheme, que se suele llamar **Z**. La sección
termina con los combinadores que tienen nombre propio, varios de los cuales ya aparecieron en el
curso con otro nombre.

Como las tres anteriores, la sección supone solo el capítulo 1, la sección 2.6 y las secciones 6.4 a
6.6. El enfoque del cálculo es el de los capítulos 8 y 12 de *Functional Programming: Practice and
Theory*, de Bruce MacLennan.

::: actividad Antes de empezar
Calcular a mano, con la regla de aplicación de la sección 2.6, `((lambda (f) (f 5)) (lambda (n) (* n
n)))` y `((lambda (f) (f f)) (lambda (g) 'listo))`. En la segunda, ¿qué recibe `g`? ¿Podría una
función que se recibe a sí misma usar ese argumento para volver a llamarse?
:::

## Un nombre que no se puede reemplazar

Con `define`, el largo de una lista se escribe con la recursión sobre listas de la sección 1.8, y su
cuerpo nombra a `largo`:

```scheme sin-ejecutar
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))
```

En el cálculo lambda, un nombre como $\mathsf{SUMA}$ es una abreviatura: donde aparece se puede
escribir el término entero. Con `largo` eso no funciona. Si en el cuerpo se reemplaza `largo` por su
`lambda`, el resultado tiene otra vez `largo` adentro, un nivel más abajo, y reemplazarlo de nuevo
deja otro: el término nunca termina de escribirse. Una definición que se nombra a sí misma no es una
abreviatura.

Un `define` cuyo cuerpo **no** nombra al que se define sí lo es: se puede reemplazar por su valor
sin cambiar nada. Los ejemplos de esta sección usan `define` solo así, para poner nombre a cada
paso. El objetivo es un largo que funcione para cualquier lista sin que ninguna definición se
nombre a sí misma.

## Una torre de largos

El primer intento es modesto: un largo que sirva solo para listas cortas. Para el caso de una lista
que no se sabe medir hace falta algo que poner, y lo adecuado es una función que no termine
nunca, `eternidad`. En Scheme se escribe sin nombrarse a sí misma, con el $\Omega$ de la sección 6.5.

::: ejemplo 6-7-largo-sin-nombre El largo sin define
<small>Fuentes: TLS-9.92-9.124, L26-ej7, PLLC-ej-recursion-por-macro,
MIC-ej-recursion-por-definicion.</small>
:::

- **`eternidad`.** Recibe un argumento, no lo mira, y calcula $\Omega$, la autoaplicación aplicada
  a sí misma: `(f f)` con `f` igual a la misma `lambda`, que da otra vez `(f f)`, para siempre. Su
  valor es $\bot$.
- **`largo-hasta-0`.** Es `largo` con `eternidad` en el lugar de la llamada recursiva. Con la lista
  vacía da 0, sin llamar a nadie. Con cualquier otra no termina: llama a `eternidad`. Por eso el
  bloque solo la aplica a `'()`; lo que pasa con `'(sol)` es una fila del ejercicio 6-7-02.
- **`largo-hasta-1`.** En el lugar de `eternidad` va una copia entera de `largo-hasta-0`, que mide el
  resto de la lista. Sirve para listas de cero y de un elemento. Con otra copia más, dentro de la
  copia, saldría `largo-hasta-2`, y así siguiendo: para medir cualquier lista haría falta una torre
  infinita de copias.
- **`fabrica-de-largo`.** Las copias son todas iguales, salvo lo que tienen en el lugar de la
  llamada, y eso se convierte en un parámetro (es la receta de abstracción de la sección 5.2): la
  fábrica recibe un largo que sirve para listas de hasta $n$ elementos y devuelve uno que sirve
  hasta $n + 1$.
  `(fabrica-de-largo eternidad)` es `largo-hasta-0`, y cada fábrica que se agrega alrededor sirve
  para un elemento más. La torre ahora es de aplicaciones, y sigue siendo infinita.
- **La fábrica se recibe a sí misma.** `(lambda (fabrica) (fabrica fabrica))` es la autoaplicación
  $\lambda x.(x\,x)$ de la sección 6.5: recibe la fábrica y se la pasa a sí misma. Adentro, el
  parámetro `fabrica` ya no es un largo sino la fábrica, y para obtener un largo hay que aplicarla a
  algo. Aplicada a `eternidad`, `(fabrica eternidad)` es `largo-hasta-0`, y el resultado sirve hasta
  un elemento.
- **`largo-sin-nombre`.** Aplicada **a sí misma**, `(fabrica fabrica)` vuelve a armar el largo
  completo, cada vez que hace falta medir un resto. No hay fondo: la torre se construye a medida que
  se baja. La última forma del bloque es la misma, sin ningún `define`.

La traza por sustitución lo muestra. Con `fab` en lugar de la `lambda` de la fábrica, el primer
paso pone `fab` en lugar de `fabrica`, y cada llamada al resto vuelve a dar el mismo `(fab fab)`:

```scheme sin-ejecutar
((fab fab) '(sol luna))
((lambda (l) (if (null? l) 0 (+ 1 ((fab fab) (cdr l))))) '(sol luna))
(+ 1 ((fab fab) '(luna)))
(+ 1 (+ 1 ((fab fab) '())))
(+ 1 (+ 1 0))
2
```

Para probar una variante: escribir `largo-hasta-2` con dos copias; cambiar la fábrica que se recibe a
sí misma para que cuente solo los símbolos de la lista; aplicar `largo-sin-nombre` a una lista de
listas y predecir si cuenta los elementos de adentro.

La técnica no depende del largo. Cualquier procedimiento que necesite llamarse a sí mismo puede
recibirse como argumento, y pasarse otra vez en cada llamada. *The Scheme Programming Language*, de
Kent Dybvig, lo usa para escribir un procedimiento recursivo dentro de un `let`, que no deja que una
`lambda` vea su propio nombre.

::: ejercicio 6-7-01 Una suma recursiva sin define
★ **(2)** Completar `suma-de`, que suma los números de una lista, con un procedimiento que se recibe
a sí mismo como argumento, como la fábrica del ejemplo. El `let` del bloque nombra a `sumador`,
pero adentro de su `lambda` ese nombre no está ligado: un `let` no alcanza para llamarse a sí mismo.
Sin `define` interno, `letrec` ni `let` con nombre, y sin llamar a `suma-de` en su propio cuerpo.

<small>Fuentes: TSPL-3.2-ej1, CA-ej-factorial-autoaplicado, RFSE-ej-label, PLLC-4.11.</small>
:::

[Solución del ejercicio 6-7-01](./soluciones-6-7.md#ejercicio-6-7-01)

## De la autoaplicación al combinador

`largo-sin-nombre` funciona, pero su cuerpo ya no se parece al de `largo`: donde `largo` llamaba a
`largo`, aparece `(fabrica fabrica)`. El siguiente paso es recuperar la forma de siempre, con un
parámetro `largo` ligado a `(fabrica fabrica)`. La manera directa es sacar la autoaplicación afuera,
como argumento de una `lambda` de `largo`:

```scheme sin-ejecutar
((lambda (fabrica) (fabrica fabrica))
 (lambda (fabrica)
   ((lambda (largo)
      (lambda (l)
        (if (null? l)
            0
            (+ 1 (largo (cdr l))))))
    (fabrica fabrica))))
```

La expresión es correcta, pero Scheme no termina de calcularla, ni siquiera antes de recibir una
lista. La autoaplicación de afuera le pasa la fábrica a sí misma, y el cuerpo de la fábrica es una
aplicación de la `lambda` de `largo` a `(fabrica fabrica)`. Scheme calcula el argumento antes de
entrar, en orden aplicativo, y ese argumento es otra vez una fábrica aplicada a sí misma, que
calcula su argumento, que es otra vez lo mismo: la cuenta no llega nunca a la `lambda` de `largo`.
Antes la autoaplicación estaba dentro de la `lambda` de `l`, y se calculaba solo cuando hacía falta
medir un resto; ahora se calcula antes de saber si hace falta. Por eso el bloque es `sin-ejecutar`:
el ejercicio 6-7-02 lo pregunta como una fila, cuya respuesta es `no-termina`.

Con orden normal, el argumento entraría en el cuerpo sin calcular, y todo funcionaría. En Scheme
hace falta demorarlo, como se demoraron las ramas de `si` en la sección 6.6. Pero esta vez no sirve
una `lambda` sin parámetros, que obligaría a cambiar `(largo (cdr l))` por `((largo) (cdr l))`. Sirve
una `lambda` de un parámetro que hace lo mismo que `(fabrica fabrica)` cuando se la llama:

```scheme sin-ejecutar
(lambda (x) ((fabrica fabrica) x))
```

Aplicada a una lista, da lo mismo que `(fabrica fabrica)` aplicada a esa lista. La diferencia es
que ya es un valor: Scheme no entra en el cuerpo de una `lambda` hasta que alguien la llama (sección
6.5), y la autoaplicación queda demorada hasta que haga falta. En el cálculo lambda, pasar de un
término $M$ a $\lambda x.(M\,x)$, con $x$ no libre en $M$, se llama **expansión η** (eta), y el paso
inverso, **reducción η**. Los dos términos dan lo mismo aplicados a cualquier argumento.

::: ejemplo 6-7-combinador-y De la autoaplicación al combinador
<small>Fuentes: TLS-Y, L26-ej8, L26-ej9, L26-ej10, ML-8-ej11, ML-12-ej3, ROJ-4-Y, BB-2.12, BB-3.11,
BB-4.24, TAPL-5.2-fix, DP-Q4.2-3, PLLC-ej-sacar-autoaplicacion, PLLC-ej-combinador-y, PLLC-ej-yv,
PLLC-ej-normalizacion, PLLC-ej-fix, MIC-ej-reduccion-eta, MIC-ej-orden-aplicativo,
MIC-ej-funcion-recursiva, MIC-ej-lambda-en-ml.</small>
:::

- **`largo-demorado`.** Es el bloque `sin-ejecutar` de arriba con `(fabrica fabrica)` expandido.
  La `lambda` de `largo` tiene otra vez el cuerpo de siempre, y mide listas de cualquier largo.
- **Sacar la fábrica.** En `largo-demorado`, la `lambda` de `largo` es exactamente
  `fabrica-de-largo`. Convertida en un parámetro `f`, lo que queda no sabe nada de listas: es `z`,
  que recibe una fábrica y devuelve la función recursiva que la fábrica describe. Los nombres `g` y
  `x` son los de `fabrica` y del argumento demorado.
- **Cualquier fábrica.** `funcional-del-factorial` es el factorial de siempre con un parámetro más,
  `fact`, en el lugar de la llamada recursiva. `(z funcional-del-factorial)` es el factorial, y
  ninguna definición se nombra a sí misma.
- **Un punto fijo.** Un **punto fijo** de una función es un valor que la función deja como está:
  1 es punto fijo de `(lambda (x) (* x x))`, y 2 lo es de `(lambda (x) (- 6 (* 2 x)))`. El
  factorial es un punto fijo del funcional: aplicado al factorial, el funcional devuelve una
  función que calcula otra vez el factorial. Aplicado a otra función, como la que siempre da 1, el
  funcional devuelve una función distinta de la que recibió: con 6 da $6 \cdot 1 = 6$, y no 1. `z`
  encuentra el punto fijo de cualquier funcional, y
  por eso se lo llama un **combinador de punto fijo**.
- **Dos argumentos.** `z` arma funciones de un argumento, porque la `lambda` de la expansión η tiene
  uno. Una función de dos argumentos se currifica, como en la sección 6.4: `potencia` recibe la base
  y devuelve la función del exponente, y la llamada recursiva es `((pot b) (- e 1))`.
- **Los términos.** Y y Z como listas, en la notación de las secciones 6.4 a 6.6.

Para probar una variante: escribir la fábrica de la suma de los números de una lista y aplicarle
`z`; calcular `(z (lambda (f) (lambda (n) 0)))` aplicado a 7 y explicar por qué la fábrica no
necesita usar su parámetro.

La cadena de cambios, de `largo` al combinador:

```mermaid
flowchart TB
  A["largo, con define: se nombra a sí mismo"]
  B["largo-hasta-0: eternidad al fondo"]
  C["largo-hasta-1, largo-hasta-2, …: una copia por elemento"]
  D["fabrica-de-largo: la copia, abstraída"]
  E["(fabrica fabrica): la fábrica se recibe a sí misma"]
  F["$$\bot$$"]
  G["largo-demorado: (lambda (x) ((fabrica fabrica) x))"]
  H["z: la fábrica, como parámetro f"]
  A -->|"sacar el nombre"| B
  B -->|"una copia en lugar de eternidad"| C
  C -->|"abstraer"| D
  D -->|"autoaplicar"| E
  E -->|"sacar (fabrica fabrica), en orden aplicativo"| F
  E -->|"sacarla con expansión η"| G
  G -->|"abstraer la fábrica"| H
```

## El combinador Y

En el cálculo lambda, la cadena llega a un término más corto, porque el orden normal no necesita la
expansión η. Es el combinador de punto fijo de Haskell Curry:

$$
\mathsf{Y} = \lambda f.(\lambda x.(f\,(x\,x))\;\;\lambda x.(f\,(x\,x)))
$$

Su cuerpo es una autoaplicación, como `(fabrica fabrica)`, y lo que se aplica a sí mismo es
$\lambda x.(f\,(x\,x))$, la fábrica con la autoaplicación sacada afuera, como argumento de $f$. Para
cualquier término $F$, dos pasos β muestran qué hace $\mathsf{Y}$:

$$
\begin{aligned}
(\mathsf{Y}\;F)
&\to_\beta (\lambda x.(F\,(x\,x))\;\;\lambda x.(F\,(x\,x))) \\
&\to_\beta (F\;\;(\lambda x.(F\,(x\,x))\;\;\lambda x.(F\,(x\,x))))
\end{aligned}
$$

El argumento de $F$ en el último renglón es el término del primer paso, al que también se reduce
$(\mathsf{Y}\;F)$. Los dos son iguales, en el sentido de la sección 6.5, y por eso

$$
(\mathsf{Y}\;F) = (F\;(\mathsf{Y}\;F)):
$$

$(\mathsf{Y}\;F)$ es un punto fijo de $F$. Es exactamente lo que pide una definición recursiva.
$\mathsf{FACT} = \lambda n.\ldots(\mathsf{FACT}\;(-\;n\;1))\ldots$ no es una abreviatura, sino una
**ecuación**: $\mathsf{FACT}$ es un término tal que $\mathsf{FACT} = (F\;\mathsf{FACT})$, donde $F$
es el funcional, que recibe el factorial como parámetro:

$$
F = \lambda f.\lambda n.(\mathsf{SI}\;(=\;n\;0)\;\;1\;\;(*\;n\;(f\,(-\;n\;1))))
$$

Una solución de la ecuación es $(\mathsf{Y}\;F)$. MacLennan escribe la definición recursiva
$\mathsf{let\;rec}\;f = E$, y la reemplaza por $\mathsf{let}\;f = (\mathsf{Y}\;\lambda f.E)$, que ya
no se nombra a sí misma; la sección 6.4 había convertido un $\mathsf{let}$ en una abstracción
aplicada. El ejercicio 6-7-03 hace los dos reemplazos.

Con números como constantes, como en la sección 6.5, y la aritmética y el $\mathsf{SI}$ de la
sección 6.6 hechos a mano, el factorial de 1 en orden normal es así, con $A = \lambda x.(F\,(x\,x))$:

$$
\begin{aligned}
((\mathsf{Y}\;F)\;1)
&\twoheadrightarrow ((F\;(A\,A))\;1) && \text{los dos pasos de arriba} \\
&\to_\beta (\lambda n.(\mathsf{SI}\;(=\;n\;0)\;\;1\;\;(*\;n\;((A\,A)\,(-\;n\;1))))\;\;1) && \text{regla } \beta \\
&\to_\beta (\mathsf{SI}\;(=\;1\;0)\;\;1\;\;(*\;1\;((A\,A)\,(-\;1\;1)))) && \text{regla } \beta \\
&= (*\;1\;((A\,A)\;0)) && \text{aritmética y } \mathsf{SI} \\
&\twoheadrightarrow (*\;1\;((F\,(A\,A))\;0)) && \text{como arriba} \\
&\twoheadrightarrow (*\;1\;1) = 1 && \text{la rama del cero}
\end{aligned}
$$

En cada vuelta, $(A\,A)$ se convierte en $(F\,(A\,A))$ solo cuando el orden normal llega a él, es
decir, cuando hace falta otra llamada. En el caso base, la rama recursiva se descarta sin calcularse.

**En orden aplicativo, Y no termina.** En $(F\,(A\,A))$, el orden aplicativo reduce primero el
argumento, $(A\,A)$, que da $(F\,(A\,A))$, cuyo argumento es otra vez $(A\,A)$: $(F\,(F\,(F\ldots)))$,
sin llegar nunca a aplicar $F$. Es lo que le pasó al bloque `sin-ejecutar` de la sección anterior.
La versión para Scheme, que Scheme sí termina, es Y con la autoaplicación expandida:

$$
\mathsf{Z} = \lambda f.(\lambda x.(f\;\lambda v.((x\,x)\,v))\;\;\lambda x.(f\;\lambda v.((x\,x)\,v)))
$$

$\lambda v.((x\,x)\,v)$ es una abstracción, y Scheme no entra en ella hasta que se la llama. En el
cálculo lambda, que también reduce dentro de las abstracciones, $(\mathsf{Z}\;F)$ no tiene forma
normal cuando $F$ es un funcional como el del factorial, y $(\mathsf{Y}\;F)$ tampoco: la llamada
recursiva queda en el cuerpo de la función y se despliega sin fin. Z funciona en Scheme porque
Scheme se detiene ante una `lambda`, como dijo la sección 6.5.

## Los combinadores con nombre

La sección 6.4 llamó **combinador** a un término cerrado, sin variables libres. Algunos son tan
útiles que tienen nombre propio, de una letra, desde los trabajos de Moses Schönfinkel y Haskell
Curry en la década de 1920. Varios ya aparecieron en el curso con otro nombre. El ejemplo los escribe
en Scheme, con `lambda` de un parámetro, currificadas como los términos.

::: ejemplo 6-7-combinadores Los combinadores con nombre
<small>Ejemplo propio del curso.</small>
:::

**I, la identidad.** $\mathsf{I} = \lambda x.x$ devuelve lo que recibe:
$(\mathsf{I}\;M) \to_\beta M$. Es la `identidad` de la sección 5.7 y el término que más se usó desde la
sección 6.4.

**K, la constante.** $\mathsf{K} = \lambda x.\lambda y.x$ recibe dos argumentos y se queda con el
primero: $((\mathsf{K}\;M)\;N) \to_\beta (\lambda y.M\;\;N) \to_\beta M$, si $y$ no es libre en
$M$. $(\mathsf{K}\;M)$ es la función que siempre da $M$: la `constante` de la sección 5.7. Y
$\mathsf{K}$ es, letra por letra, el $\mathsf{VERDADERO}$ de la sección 6.6.

**KI, la otra constante.** $(\mathsf{K}\;\mathsf{I}) \to_\beta \lambda y.\lambda x.x$: descarta su
primer argumento y devuelve la identidad, que devuelve el segundo. Salvo el nombre de las variables
ligadas, es el $\mathsf{FALSO}$ de la sección 6.6.

**S, el que reparte.** $\mathsf{S} = \lambda x.\lambda y.\lambda z.((x\,z)\,(y\,z))$ recibe tres
argumentos, le da el tercero a cada uno de los otros dos, y aplica el primer resultado al segundo:
$(((\mathsf{S}\;M)\;N)\;P) \twoheadrightarrow ((M\,P)\,(N\,P))$. Con $\mathsf{K}$ en los dos primeros
lugares da la identidad, porque el primer $\mathsf{K}$ descarta lo que fabrica el segundo:

$$
(((\mathsf{S}\;\mathsf{K})\;\mathsf{K})\;M) \twoheadrightarrow ((\mathsf{K}\;M)\;(\mathsf{K}\;M))
\twoheadrightarrow M
$$

La forma normal de $((\mathsf{S}\;\mathsf{K})\;\mathsf{K})$ es $\lambda z.z$: $\mathsf{I}$ no hace falta,
porque $\mathsf{S}$ y $\mathsf{K}$ la escriben. Más todavía: **todo término cerrado se puede escribir
solo con aplicaciones de $\mathsf{S}$ y $\mathsf{K}$**, sin ninguna λ ni variable. Es el resultado de
Schönfinkel, y la base de la lógica combinatoria de Curry. El ejercicio 5-5-32 ya armó funciones así.

**B, la composición.** $\mathsf{B} = \lambda f.\lambda g.\lambda x.(f\,(g\,x))$ aplica primero $g$ y
después $f$: $(((\mathsf{B}\;F)\;G)\;M) \twoheadrightarrow (F\,(G\,M))$. Es `componer` de la sección
5.5, currificada. Con $\mathsf{S}$ y $\mathsf{K}$ se escribe $((\mathsf{S}\;(\mathsf{K}\;\mathsf{S}))\;\mathsf{K})$.

**C, el que intercambia.** $\mathsf{C} = \lambda f.\lambda x.\lambda y.((f\,y)\,x)$ recibe una
función de dos argumentos y la devuelve con los argumentos al revés:
$(((\mathsf{C}\;F)\;M)\;N) \twoheadrightarrow ((F\,N)\,M)$. Es la `flip` de Haskell que nombró el
recuadro de la sección 5.3, y el $H$ del ejercicio 6-5-08. Aplicado a $\mathsf{K}$, que elige el
primero, elige el segundo: $(\mathsf{C}\;\mathsf{K})$ tiene la misma forma normal que
$(\mathsf{K}\;\mathsf{I})$.

**W, el que duplica.** $\mathsf{W} = \lambda f.\lambda x.((f\,x)\,x)$ le da dos veces el mismo
argumento a una función de dos: $((\mathsf{W}\;F)\;M) \twoheadrightarrow ((F\,M)\,M)$. Con el
producto da el cuadrado. Es el $G$ del ejercicio 6-5-08, y `doble-con`, del ejercicio 1-5-34, es su
versión de dos parámetros.

**ω, la autoaplicación.** $\omega = \lambda x.(x\,x)$ aplica su argumento a sí mismo:
$(\omega\;M) \to_\beta (M\,M)$. Con la identidad llega a la identidad, $(\omega\;\mathsf{I}) \to_\beta
(\mathsf{I}\;\mathsf{I}) \to_\beta \mathsf{I}$, como en la actividad de la sección 6.5. Es la
`(lambda (fabrica) (fabrica fabrica))` de esta sección. Algunos libros la llaman $\mathsf{M}$.

**Ω, la que no termina.** $\Omega = (\omega\;\omega)$ es la autoaplicación aplicada a sí misma, de la
sección 6.5: $\Omega \to_\beta \Omega$, sin forma normal. Es lo que calcula `eternidad`.

**Y, el punto fijo de Curry.** $(\mathsf{Y}\;F) = (F\;(\mathsf{Y}\;F))$, como se vio arriba. Es una
igualdad, no una reducción: $(\mathsf{Y}\;F)$ y $(F\;(\mathsf{Y}\;F))$ se reducen a un término común,
pero el primero no se reduce al segundo. Con orden normal da la recursión; con orden aplicativo no
termina.

**Θ, el punto fijo de Turing.** Alan Turing dio otro combinador de punto fijo, que con
$A = \lambda x.\lambda y.(y\,((x\,x)\,y))$ es $\Theta = (A\,A)$. Este sí **se reduce** a lo que
promete:

$$
(\Theta\;F) = ((A\,A)\;F) \to_\beta (\lambda y.(y\,((A\,A)\,y))\;\;F)
\to_\beta (F\;((A\,A)\;F)) = (F\;(\Theta\;F))
$$

Tampoco termina en orden aplicativo, por la misma razón que $\mathsf{Y}$; la subsección siguiente
lo hace correr en Scheme.

**Z, el punto fijo de Scheme.** Es $\mathsf{Y}$ con la autoaplicación expandida, y cumple
$(\mathsf{Z}\;F) = (F\;(\mathsf{Z}\;F))$ salvo una expansión η: los dos lados dan lo mismo aplicados
a cualquier argumento.

**Los numerales de la sección 6.6** también se dejan ver con combinadores. $\mathsf{CERO} =
\lambda f.\lambda x.x$ es $\mathsf{K}\,\mathsf{I}$, el $\mathsf{FALSO}$, salvo α. $\mathsf{UNO} =
\lambda f.\lambda x.(f\,x)$ se convierte en $\lambda f.f$, que es $\mathsf{I}$, con una reducción η
de su cuerpo: aplicados a cualquier función, uno y la identidad dan la misma.

| Nombre | Término | Qué hace | En Scheme | Dónde aparece |
|---|---|---|---|---|
| $\mathsf{I}$ | $\lambda x.x$ | devuelve su argumento | `(lambda (x) x)` | `identidad` (5.7); 6.4 a 6.6 |
| $\mathsf{K}$ | $\lambda x.\lambda y.x$ | se queda con el primero | `(lambda (x) (lambda (y) x))` | `constante` (5.7); $\mathsf{VERDADERO}$ (6.6) |
| $\mathsf{K}\,\mathsf{I}$ | $\lambda y.\lambda x.x$ | se queda con el segundo | `(k i)` | $\mathsf{FALSO}$ y $\mathsf{CERO}$ (6.6) |
| $\mathsf{S}$ | $\lambda x.\lambda y.\lambda z.((x\,z)\,(y\,z))$ | reparte el tercero | `(lambda (x) (lambda (y) (lambda (z) ((x z) (y z)))))` | ejercicio 5-5-32 |
| $\mathsf{B}$ | $\lambda f.\lambda g.\lambda x.(f\,(g\,x))$ | compone | `(lambda (f) (lambda (g) (lambda (x) (f (g x)))))` | `componer` (5.5) |
| $\mathsf{C}$ | $\lambda f.\lambda x.\lambda y.((f\,y)\,x)$ | intercambia los argumentos | `(lambda (f) (lambda (x) (lambda (y) ((f y) x))))` | `flip` (5.3); ejercicio 6-5-08 |
| $\mathsf{W}$ | $\lambda f.\lambda x.((f\,x)\,x)$ | duplica el argumento | `(lambda (f) (lambda (x) ((f x) x)))` | `doble-con` (1-5-34); ejercicio 6-5-08 |
| $\omega$ | $\lambda x.(x\,x)$ | se aplica a sí mismo | `(lambda (x) (x x))` | 6.5; `(fabrica fabrica)` (6.7) |
| $\Omega$ | $(\omega\;\omega)$ | no termina | no termina; demorado en una `lambda` sin parámetros, es un valor | 6.5; `eternidad` (6.7) |
| $\mathsf{Y}$ | $\lambda f.(\lambda x.(f\,(x\,x))\;\lambda x.(f\,(x\,x)))$ | punto fijo, orden normal | no termina; `y-demorado` sí | 6.7 |
| $\Theta$ | $(A\,A)$, $A = \lambda x.\lambda y.(y\,((x\,x)\,y))$ | punto fijo que se reduce | no termina; `theta-demorado` sí | 6.7 |
| $\mathsf{Z}$ | $\lambda f.(\lambda x.(f\;\lambda v.((x\,x)\,v))\;\lambda x.(f\;\lambda v.((x\,x)\,v)))$ | punto fijo, orden aplicativo | `z` (6.7) | 6.7 |

Raymond Smullyan, en *To Mock a Mockingbird*, les dio nombres de pájaros (I, K, S, B, C, W y M son
el *idiot*, el *kestrel*, el *starling*, el *bluebird*, el *cardinal*, el *warbler* y el
*mockingbird*), y armó con ellos acertijos de lógica. El ejercicio 6-7-09 reduce combinaciones de
estos combinadores y arma unos con otros.

## Y, Θ y Ω con el orden normal imitado

$\Omega$, $\mathsf{Y}$ y $\Theta$ no terminan en Scheme porque Scheme calcula cada argumento antes
de llamar. La sección 6.5 imitó el orden normal pasando el argumento dentro de una `lambda` sin
parámetros, que ya es un valor. La misma regla, aplicada con cuidado, hace correr a los tres: el
argumento que podría no terminar se pasa demorado, y se llama, con un par de paréntesis, solo
donde se usa.

::: ejemplo 6-7-orden-normal Y, Θ y Ω con el orden normal imitado
<small>Ejemplo propio del curso.</small>
:::

- **K y Ω.** `(k 'a)` aplicado a $\Omega$ no termina en Scheme: el argumento se calcula primero
  (ejercicio 6-7-09). Con $\Omega$ dentro de una `lambda` sin parámetros, el argumento ya es un
  valor, y `k` lo descarta sin llamarlo: da `a`, como
  $((\mathsf{K}\;a)\;\Omega) \twoheadrightarrow a$ en orden normal.
- **Y demorado.** En $\mathsf{Y}$, el argumento que no termina es la autoaplicación $(x\,x)$, que
  $f$ recibe. `y-demorado` se la pasa a `f` como `(lambda () (x x))`, y la fábrica la llama,
  `(largo)`, solo cuando tiene que medir un resto. La fábrica cambia: donde decía `largo` dice
  `(largo)`.
- **Θ demorado.** En $\Theta$, el argumento de $y$ es $((x\,x)\,y)$: demorado, `theta-demorado`
  recibe la misma fábrica y da el mismo largo.
- **El factorial.** La fábrica de siempre, con `(fact)` en lugar de `fact` en la llamada recursiva.
- **Z.** Es $\mathsf{Y}$ con la autoaplicación demorada de otra manera: con una `lambda` de **un**
  parámetro, la expansión η, que se desenvuelve sola cuando se la aplica a la lista. Por eso la
  fábrica de Z es la de siempre, sin paréntesis de más.
- **Con promesas.** Quien leyó la sección 6.2 puede demorar con `delay` y llamar con `force`. La
  diferencia es que una promesa recuerda su valor: el orden normal **con** memoria, que es la
  evaluación por necesidad de Haskell.

Para probar una variante: escribir la suma de los números de una lista con `theta-demorado`; quitar
los paréntesis de `(largo)` en la fábrica demorada y predecir el error.

::: warning Esto no es R5RS: Racket con `#lang lazy`
El bloque de abajo no corre en este sitio: el Scheme del navegador no tiene un lenguaje perezoso. Se
puede probar en DrRacket, el entorno que usa la cátedra, que lee el lenguaje de la primera línea
del archivo. Ese lenguaje, `#lang lazy`, evalúa **por necesidad**: en orden normal, y
cada argumento una sola vez. Con él, $\mathsf{Y}$, $\Theta$ y $\mathsf{K}$ aplicado a $\Omega$
corren tal como se escriben en el cálculo lambda, sin ninguna demora a mano. El programa fuerza su
resultado con `!!`; sin él, Racket escribiría promesas sin cumplir. Escribe `'(3 4 a)`.

<<< @/../ejemplos/capitulo-06/6-7-perezoso.rkt{racket}
:::

::: haskell
**La autoaplicación no tiene tipo.** En Haskell y en ML, `\x -> x x` es un error de tipos: si `x`
tiene tipo `a`, para aplicarla a sí misma tendría que tener también el tipo `a -> b`, y ningún tipo
es igual a una función de sí mismo. Sin autoaplicación no se pueden escribir ni $\Omega$ ni Y. En el
cálculo lambda con tipos simples pasa lo mismo, y por eso ahí todo término tiene forma normal: todo
programa termina, pero no hay recursión.

**La recursión viene de los nombres.** Por eso esos lenguajes dejan que una definición se nombre a
sí misma. En Haskell, toda definición puede ser recursiva, y el combinador de punto fijo, `fix`, se
define con su propio nombre; funciona porque Haskell no calcula `fix f` hasta que hace falta
(sección 6.2):

```haskell
fix :: (a -> a) -> a
fix f = f (fix f)                  -- la ecuación del punto fijo, tal cual

factorial :: Integer -> Integer
factorial = fix (\fact n -> if n == 0 then 1 else n * fact (n - 1))
-- factorial 5  da  120
```

En ML, la definición recursiva se marca con `let rec`, como en MacLennan, y un `fix` escrito así no
terminaría, porque ML evalúa en orden aplicativo: hace falta la misma expansión que en Scheme.

```ocaml
let rec fix f x = f (fix f) x      (* el x de más es la expansión η *)
let factorial = fix (fun fact n -> if n = 0 then 1 else n * fact (n - 1))
```
:::

## Lo que viene

Con los datos de la sección 6.6 y la recursión de esta, el cálculo lambda escribe cualquier
programa de Scheme de la Parte I: es tan expresivo como el lenguaje entero. La sección 6.8 vuelve a
Scheme para demostrar, por inducción, que las funciones recursivas de los capítulos 3 a 5 hacen lo
que prometen. Dos proyectos retoman el orden normal de esta sección sin imitarlo a mano. El del
capítulo 9 es un reductor del cálculo lambda, que trabaja sobre los términos como datos, con el
orden normal como estrategia principal y la traza de cada paso: con él, $((\mathsf{Y}\;F)\;3)$
llega a su valor. La Parte III, con la sección 4.2 de *Structure and Interpretation of Computer
Programs*, escribe un intérprete de Scheme perezoso, por necesidad, que recuerda el valor de cada
argumento con `set!`, permitido desde la Parte II.

Ejercicios de esta sección: [Práctica 6.7](./practica-6-7.md).
