---
search: false
---

# Soluciones de la sección 6.7

Soluciones de los ejercicios de la sección «[6.7 Recursión sin nombres](./seccion-6-7.md)» del
[capítulo 6](./index.md): el ★ del texto y los de su [práctica](./practica-6-7.md), en el orden de la
práctica.

## Ejercicio 6-7-01 — Una suma recursiva sin define {#ejercicio-6-7-01}

**Ejemplos primero.** `suma-de` es la suma de siempre: lo que cambia es cómo se llama a sí misma.

| Expresión | Valor | Por qué |
|---|---|---|
| `(suma-de '())` | `0` | no hay nada que sumar |
| `(suma-de '(7))` | `7` | el primero más la suma de `()` |
| `(suma-de '(4 5 6))` | `15` | 4 más la suma de `(5 6)` |

**Por qué el `let` no alcanza.** El primer intento escribe la suma recursiva dentro del `let`,
llamando a `sumador` por su nombre:

```scheme sin-ejecutar
(define (suma-de l)
  (let ((sumador
         (lambda (l)
           (if (null? l)
               0
               (+ (car l) (sumador (cdr l)))))))   ; sumador no está ligado aquí
    (sumador l)))
```

Con `'()` da 0, porque no llega a la llamada; con `'(7)` da el error «variable no definida:
sumador». Un `let` es una `lambda` aplicada (sección 6.4): el nombre `sumador` es el parámetro de
esa `lambda`, y la expresión que se le liga está **afuera** de su cuerpo. El nombre no la ve.

**El diseño, en cuatro pasos**, con `(suma-de '(4 5 6))`:

1. **Un ejemplo:** el resultado es 15.
2. **Su estructura:** una lista vacía o un primero con un resto, como en la sección 1.8.
3. **El resultado sobre el resto:** la suma de `(5 6)` es 11. Para calcularla hace falta llamar otra
   vez al mismo procedimiento, y el único camino es tenerlo como argumento: `propio`.
4. **Cómo se combina:** `(+ 4 11)`. La llamada al resto es `(propio propio (cdr l))`: `propio`
   espera, como `sumador`, recibirse a sí mismo y la lista.

El error frecuente es olvidar pasar `propio` en la llamada recursiva: `(propio (cdr l))` llama a un
procedimiento de dos parámetros con uno solo, y da «cantidad incorrecta de argumentos».

::: solucion 6-7-01
:::

**Una traza.** Con `S` en lugar de la `lambda` de `sumador`:
`(S S '(4 5))` → `(+ 4 (S S '(5)))` → `(+ 4 (+ 5 (S S '())))` → `(+ 4 (+ 5 0))` → 9. En cada
llamada, `propio` es otra vez `S`.

**Ambigüedades del enunciado.** El `define` de `suma-de` es de afuera, y está permitido: lo que no se
permite es que `suma-de` se llame a sí misma, ni que lo haga `sumador` por su nombre.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `suma-de` recursiva común, o con
`letrec`, también las pasa. Que nada se nombre a sí mismo lo ve quien lee el código.

**Otras soluciones.** Currificada, como en el cálculo lambda: `sumador` recibe primero a sí mismo y
devuelve la función de la lista, y la llamada es `((propio propio) (cdr l))`. Es la forma de
`largo-sin-nombre`:

::: solucion 6-7-01 currificada
:::

Con un acumulador, como en la sección 3.7: `propio` lleva también la suma de lo ya visto, y la
llamada recursiva queda en posición de cola.

::: solucion 6-7-01 con-acumulador
:::

Con `z`, que llega más adelante en la sección: la fábrica tiene la forma de una suma recursiva
común, y `z`, escrito dentro del `let`, hace el resto.

::: solucion 6-7-01 con-z
:::

**Referencias.** El truco es el de *The Scheme Programming Language*, de Kent Dybvig (sección 3.2):
un `let` no deja que la `lambda` se nombre a sí misma, y se le pasa el procedimiento como argumento.
*Concrete Abstractions* escribe así el factorial, con una fábrica dentro de un `let`. McCarthy, en
el artículo que fundó Lisp, notó que la notación λ no alcanza para nombrar una función recursiva y
agregó `label`; en Scheme, ese papel lo hacen `define` y `letrec` (sección 1.8).

## Ejercicio 6-7-02 — La autoaplicación que no termina {#ejercicio-6-7-02}

**Cómo se piensa cada fila.** Antes de responder, se sigue a mano qué calcula Scheme primero: los
argumentos, antes de entrar en la función (sección 6.1). Una fila no termina si en algún momento se
llama a `eternidad`, o si un argumento vuelve a pedir el mismo cálculo que lo contiene.

- **La torre de fábricas.** Cada `fabrica-de-largo` alrededor de `eternidad` sirve para un elemento
  más. Con una fábrica, la lista vacía da 0 y `(a)` no termina; con dos, `(a)` da 1 y `(a b)` no
  termina: el fondo de la torre siempre es `eternidad`.
- **La fábrica aplicada a sí misma, sin más.** `(fabrica-de-largo fabrica-de-largo)` recibe una
  fábrica donde esperaba un largo. Con `'()` no la usa, y da 0; con `'(a)`, llama a la fábrica con
  la lista vacía, que devuelve una función, y suma 1 a esa función: un error.
- **Las tres versiones del ejemplo.** Con `(fabrica eternidad)` en la llamada sirve hasta un
  elemento; con `(fabrica fabrica)`, para cualquier lista.
- **Sacar la autoaplicación.** La versión con `(fabrica fabrica)` como argumento de la `lambda` de
  `largo` no termina **ni con la lista vacía**: el operador de la aplicación es lo primero que Scheme
  calcula, y nunca termina de calcularse. Es la sorpresa del capítulo 9 de *The Little Schemer*.
- **Y y Z.** `(combinador-y fabrica-de-largo)` no termina sin que se le dé ninguna lista: el
  argumento de la fábrica, `(x x)`, se calcula antes, y da otra vez lo mismo. `(z fabrica-de-largo)`
  da un procedimiento, el largo.

::: solucion 6-7-02
:::

**La traza de MacLennan (ML-12.13).** Con $F$ la fábrica y $A = \lambda x.(F\,(x\,x))$, el orden
aplicativo hace:

$$
(\mathsf{Y}\;F) \to (A\,A) \to (F\;(A\,A)) \to (F\;(F\;(A\,A))) \to (F\;(F\;(F\;(A\,A)))) \to \cdots
$$

Cada paso calcula el argumento de la $F$ de más adentro, que es otra vez $(A\,A)$, y ninguna $F$
llega a aplicarse. En Hoot, cada vuelta deja pendiente la aplicación de una $F$, y la pila se acaba:
Verificar lo informa como `no-termina`, igual que un cálculo que se corta por tiempo.

**El tipo de la autoaplicación.** Ningún lenguaje con tipos acepta `(fabrica fabrica)`, como dice
el recuadro de la sección: `fabrica` tendría que ser a la vez una función y su propio argumento.
Barendregt y Barendsen lo muestran para $\lambda x.(x\,x)$ y para los términos que la contienen.
*Types and Programming Languages*, de Pierce, pregunta por qué su factorial usa un condicional
primitivo en lugar del booleano codificado: con el booleano, en orden aplicativo, las dos ramas se
calculan siempre, la recursiva también, y el cálculo no termina. Es la razón de las `lambda` sin
parámetros de la sección 6.6.

## Ejercicio 6-7-03 — De una declaración recursiva a un término {#ejercicio-6-7-03}

**Las reglas, en orden.** La regla 1 saca el nombre de adentro de la definición: abstrae $f$ en
$E$, y le aplica $\mathsf{Y}$ a lo que queda, el funcional. La regla 2 convierte el `let` que queda en
una abstracción aplicada, como en la sección 6.4. Después de las dos, no queda ningún `let` ni ningún
nombre que se use antes de ligarse.

Para el largo, con $E = \lambda l.(\mathsf{si}\;(\mathsf{vacia?}\;l)\;0\;(+\;1\;(\mathit{largo}\;(\mathsf{resto}\;l))))$:

$$
\begin{aligned}
&\mathsf{let\;rec}\;\mathit{largo} = E\;\mathsf{in}\;(\mathit{largo}\;\mathit{xs}) \\
\Longrightarrow\;& \mathsf{let}\;\mathit{largo} = (\mathsf{Y}\;\lambda \mathit{largo}.E)\;\mathsf{in}\;(\mathit{largo}\;\mathit{xs}) && \text{regla 1} \\
\Longrightarrow\;& (\lambda \mathit{largo}.(\mathit{largo}\;\mathit{xs})\;\;(\mathsf{Y}\;\lambda \mathit{largo}.E)) && \text{regla 2} \\
\to_\beta\;& ((\mathsf{Y}\;\lambda \mathit{largo}.E)\;\;\mathit{xs}) && \text{regla } \beta
\end{aligned}
$$

En las respuestas, cada letra se reemplaza por su término: $\mathsf{Y}$ por
$\lambda f.(\lambda x.(f\,(x\,x))\;\lambda x.(f\,(x\,x)))$, entero.

::: solucion 6-7-03
:::

**Lo que Verificar no ve.** Las tablas comparan términos salvo el nombre de las variables ligadas:
`(λ g ((λ y (g (y y))) (λ y (g (y y)))))` vale por $\mathsf{Y}$. Un término que no es el pedido pero
tiene la misma forma normal no vale: la tabla pide el término de cada momento, no su valor.

**Referencias.** Las dos reglas son las del capítulo 10 de MacLennan, que define así el `let rec` de
su lenguaje abstracto. Michaelson escribe `rec f x = M` para lo mismo, y en Scheme es el `define`
de un procedimiento recursivo.

## Ejercicio 6-7-04 — El factorial de 3 con Y, paso a paso {#ejercicio-6-7-04}

**Los dos primeros pasos.** $(\mathsf{Y}\;F)$ es un redex: $F$ entra en lugar de $f$ en el cuerpo
de $\mathsf{Y}$, en sus dos copias, y queda $(A\,A)$. Ese término es otro redex, cuyo argumento es la
$A$ de la derecha, que entra en lugar de $x$ en $(F\,(x\,x))$: queda $(F\,(A\,A))$. Escritos
enteros, los dos términos son largos, pero cada uno es una copia de lo que ya se tenía.

**La reducción entera**, en orden normal, con la aritmética y $\mathsf{si}$ a mano:

$$
\begin{aligned}
((\mathsf{Y}\;F)\;3)
&\to_\beta ((A\,A)\;3) \to_\beta ((F\,(A\,A))\;3) \\
&\to_\beta (\lambda n.(\mathsf{si}\;(=\;n\;0)\;1\;(*\;n\;((A\,A)\,(-\;n\;1))))\;\;3) \\
&\to_\beta (\mathsf{si}\;(=\;3\;0)\;1\;(*\;3\;((A\,A)\,(-\;3\;1)))) \\
&= (*\;3\;((A\,A)\;2)) && \text{aritmética y } \mathsf{si} \\
&\twoheadrightarrow (*\;3\;(*\;2\;((A\,A)\;1))) \\
&\twoheadrightarrow (*\;3\;(*\;2\;(*\;1\;((A\,A)\;0)))) \\
&\twoheadrightarrow (*\;3\;(*\;2\;(*\;1\;1))) = 6
\end{aligned}
$$

::: solucion 6-7-04
:::

**La identidad del punto fijo.** $(\mathsf{Y}\;F) = (F\;(\mathsf{Y}\;F))$ dice que los dos lados
tienen un reducido común, $(F\,(A\,A))$, no que uno se reduzca al otro. De ella se sigue cualquier
cantidad de desenrollados, como $(F\,(F\,(\mathsf{Y}\;F)))$. Vale para todo $F$, también para
$\mathsf{K}$: $(\mathsf{Y}\;\mathsf{K})$ es un término que, aplicado a cualquier cosa, se devuelve a
sí mismo.

**Referencias.** La reducción es el ejercicio 8.26 de MacLennan, que el curso hace con 3 en lugar de
completar la suya; la clase 26 de 6.001 del MIT la expande para 10. La prueba de que
$(\mathsf{Y}\;F)$ es un punto fijo es la de la sección, en dos pasos. Michaelson escribe la suma de
los naturales y el producto con su `recursive`, que es $\mathsf{Y}$.

## Ejercicio 6-7-05 — Igualdad de listas codificadas {#ejercicio-6-7-05}

**Ejemplos primero.** Con `numeros-iguales?` como igualdad de los elementos:

| Listas | Resultado | Por qué |
|---|---|---|
| vacía y vacía | `verdadero` | no hay nada que comparar |
| `(4 8 15)` y `(4 8 15)` | `verdadero` | los primeros y los restos coinciden |
| `(4 8 15)` y `(4 9 15)` | `falso` | los segundos difieren |
| `(4 8)` y `(4 8 15)` | `falso` | la primera se acaba antes |

**Los casos, por la forma de los datos.** Dos listas, cada una vacía o no: cuatro combinaciones,
que se juntan en tres casos. Si la primera está vacía, son iguales cuando la segunda también lo
está: el resultado es `(vacia? l2)`. Si la primera no está vacía y la segunda sí, son distintas. Si
ninguna está vacía, son iguales cuando los primeros son iguales y los restos también.

**La recursión, sin nombre.** La fábrica recibe `iguales?`, «la igualdad de listas», y la usa para
los restos: `((iguales? (resto l1)) (resto l2))`, currificada, porque `z` da funciones de un
argumento. `z` hace el resto, como con el largo.

**La versión que falla.** Elegir con los booleanos codificados, sin demorar las ramas:

```scheme sin-ejecutar
(((vacia? l1) (vacia? l2))
 (((vacia? l2) falso)
  ((((igual? (primero l1)) (primero l2))
    ((iguales? (resto l1)) (resto l2)))
   falso)))
```

Scheme calcula las dos ramas de cada elección antes de que el booleano elija, y la tercera rama
compara los primeros aunque las listas estén vacías. Con dos listas vacías ya falla: el «primero» de
la lista vacía de 6-6-08 es un procedimiento, y `numeros-iguales?` termina en un error de `=`. Cada
rama va dentro de una `lambda` sin parámetros, y se llama solo la elegida.

::: solucion 6-7-05
:::

**Lo que Verificar no ve.** Las pruebas miran el resultado con `como-booleano`: una
`listas-iguales?` escrita con `define` recursivo también las pasa.

**Otras soluciones.** Con la conjunción y la disyunción codificadas: es más corta, pero `y` recibe
sus dos argumentos calculados, y compara los restos aunque los primeros ya sean distintos. Termina,
porque las listas son finitas, pero trabaja de más.

::: solucion 6-7-05 con-y-codificado
:::

**Referencias.** MacLennan da la igualdad de los pares codificados y pregunta (8.23) por qué no la
de las listas; su ejercicio 8.28 la pide con recursión. El ejercicio 6-6-08 dejó la pregunta
pendiente.

## Ejercicio 6-7-08 — Sumatorias con lambda {#ejercicio-6-7-08}

**Ejemplos primero.** Con `doble`, que multiplica por 2:

| Expresión | Cuenta | Valor |
|---|---|---|
| `((sumatoria doble) 4)` | 0 + 2 + 4 + 6 + 8 | 20 |
| `(((sumatoria-con-paso doble) 3) 10)` | 20 + 14 + 8 + 2 | 44 |
| `(((sumatoria-con-paso doble) 3) 1)` | 2 | 2 |

**A, la sumatoria.** El caso base es 0, que da $f(0)$; el caso recursivo suma $f(n)$ a la sumatoria
hasta $n - 1$. La fábrica recibe «la sumatoria de $f$», `suma`, y `f` queda libre en ella, ligada por
la `lambda` de afuera: así `z` recibe una fábrica de un solo argumento.

**B, con paso.** Bajar de a $p$ no siempre pasa por 0: con 10 y paso 3, los números son 10, 7, 4, 1
y después $-2$. Por eso el caso base no es «$n = 0$» sino «$n < 0$», que da 0. Con un caso base
$n = 0$, la recursión saltearía el 0 y seguiría con los negativos para siempre. Es lo que pide
nombrar Michaelson: su versión baja «hasta cero o menos».

**La reducción con dos valores.** `(((sumatoria-con-paso doble) 3) 4)`:
`(+ (doble 4) (suma 1))` → `(+ 8 (+ (doble 1) (suma -2)))` → `(+ 8 (+ 2 0))` → 10.

::: solucion 6-7-08
:::

**Lo que Verificar no ve.** Las pruebas miran los valores. Un paso que no es positivo no se prueba:
con paso 0 la recursión no termina, y el enunciado lo excluye.

**Otras soluciones.** La sumatoria es la sumatoria con paso 1:

::: solucion 6-7-08 una-sola-fabrica
:::

Subiendo de 0 hasta $n$, con el número actual y el tope currificados:

::: solucion 6-7-08 de-abajo-hacia-arriba
:::

**Referencias.** Son los ejercicios 4.3 y 4.4 de *An Introduction to Functional Programming Through
Lambda Calculus*, de Greg Michaelson, que los escribe con su `recursive` y los reduce a mano. La
sumatoria de orden superior es la de la sección 5.6.

## Ejercicio 6-7-09 — Combinadores {#ejercicio-6-7-09}

**Formas normales.** Cada término se reduce en un papel, el redex de más afuera primero. Los
combinadores no tienen variables libres, y en estos términos ninguna sustitución necesita renombrar
(la regla 6 de la sección 6.4 no se usa). Dos casos piden entrar en el cuerpo de una abstracción, porque falta un
argumento: $((\mathsf{S}\;\mathsf{K})\;\mathsf{K})$ y $((\mathsf{S}\;(\mathsf{K}\;\mathsf{S}))\;\mathsf{K})$.

$$
\begin{aligned}
((\mathsf{S}\;(\mathsf{K}\;\mathsf{S}))\;\mathsf{K})
&\twoheadrightarrow \lambda z.(((\mathsf{K}\;\mathsf{S})\;z)\;(\mathsf{K}\;z)) \\
&\twoheadrightarrow \lambda z.(\mathsf{S}\;(\mathsf{K}\;z)) \\
&\twoheadrightarrow \lambda z.\lambda y.\lambda w.(((\mathsf{K}\;z)\;w)\;(y\,w)) \\
&\twoheadrightarrow \lambda z.\lambda y.\lambda w.(z\,(y\,w)) \;=\; \mathsf{B}
\end{aligned}
$$

**Armar con combinadores.** La segunda tabla compara formas normales: $((\mathsf{S}\;\mathsf{K})\;\mathsf{K})$
vale por $\mathsf{I}$ porque las dos llegan a $\lambda z.z$. $((\mathsf{S}\;\mathsf{S})\;(\mathsf{K}\;\mathsf{I}))$
es $\mathsf{W}$: aplicado a $f$ y $x$, da $(((\mathsf{S}\;f)\;((\mathsf{K}\;\mathsf{I})\;f))\;x)$, que es
$((f\,x)\;(\mathsf{I}\;x))$, y eso es $((f\,x)\,x)$.

**En Scheme.** Los combinadores corren en Scheme mientras ningún argumento sea $\Omega$: `(k 'a)`
aplicado a `(omega omega)` no termina, porque Scheme calcula el argumento antes de que `k` lo
descarte. Demorado en una `lambda` sin parámetros, es un valor, y `k` lo descarta.

::: solucion 6-7-09
:::

**Lo que Verificar no ve.** En la segunda tabla, la restricción de usar solo ciertos combinadores no
se comprueba: $\lambda x.x$ escrito directamente vale por $\mathsf{I}$, porque tiene la misma forma
normal. Tampoco hay reducción η: un término que se comporta como el pedido solo salvo η, como
$\lambda f.\lambda x.(f\,x)$ por $\mathsf{I}$, da ✗.

**Referencias.** El ejercicio es propio. Los combinadores y sus ecuaciones son los del capítulo 2 de
Barendregt y Barendsen, y la escritura de todo término con $\mathsf{S}$ y $\mathsf{K}$, de
Schönfinkel y Curry.

## Ejercicio 6-7-06 — Factorial y map sin ningún nombre {#ejercicio-6-7-06}

**A, el factorial de 10.** La forma es la del ★: un procedimiento de dos argumentos que se recibe a
sí mismo y recibe el número. Lo único nuevo es que todo va en una sola expresión: la `lambda` que se
recibe a sí misma y la autoaplicación que la arranca, `((lambda (fact) (fact fact n)) …)`, con el 10
pasado como argumento de una `lambda` de `n`, o escrito directamente.

**B, el mapeo.** La plantilla de la sección 1.8 para construir una lista: la vacía da la vacía, y si
no, `cons` del primero transformado con el mapeo del resto. El procedimiento que se recibe a sí mismo
tiene tres parámetros: a sí mismo, la función y la lista. La función no cambia en la recursión, pero
pasarla en cada llamada deja el procedimiento interno sin variables libres: es un combinador.

::: solucion 6-7-06
:::

**Lo que Verificar no ve.** `factorial-de-10` se compara con 3628800: un número escrito a mano
también pasa la prueba. Que el mapeo no use `map` ni se nombre a sí mismo tampoco se ve.

**Otras soluciones.** Con `z` escrito adentro de cada expresión:

::: solucion 6-7-06 con-z
:::

La forma del ejercicio 4.21 de *Structure and Interpretation of Computer Programs*:

::: solucion 6-7-06 de-sicp
:::

**Referencias.** La tarea 2 de 61A de Berkeley pide el factorial sin nombrar nada, como el ejercicio
4.21 de SICP; el laboratorio 6 pide el `map` que se pasa a sí mismo, dentro de un intérprete chico,
que el curso deja para el capítulo 9.

## Ejercicio 6-7-07 — Recursión mutua sin nombres {#ejercicio-6-7-07}

**Ejemplos primero.** `((car predicados-de-paridad) 10)` da `#t`, y `((cadr predicados-de-paridad)
10)`, `#f`. Para 3: `impar? 3` pregunta `par? 2`, que pregunta `impar? 1`, que pregunta `par? 0`:
`#t`.

**Dos funciones, un punto fijo.** Cada predicado necesita al otro. La fábrica se recibe a sí misma y
devuelve **la lista de los dos**; cuando `par?` necesita a `impar?`, vuelve a armar la lista con
`(fabrica fabrica)` y toma el segundo. La autoaplicación está dentro de las `lambda` de `n`, así que
Scheme la calcula recién cuando se llama a un predicado: no hace falta ninguna expansión η.

El intento que no termina saca la autoaplicación afuera, como en la sección:

```scheme sin-ejecutar
((lambda (fabrica) (fabrica fabrica))
 (lambda (fabrica)
   ((lambda (ambos)
      (list (lambda (n) (if (= n 0) #t ((cadr ambos) (- n 1))))
            (lambda (n) (if (= n 0) #f ((car ambos) (- n 1))))))
    (fabrica fabrica))))
```

`(fabrica fabrica)` se calcula antes de entrar, y es otra vez lo mismo.

::: solucion 6-7-07
:::

**Lo que Verificar no ve.** Las pruebas miran los dos predicados con naturales: una lista hecha con
`even?` y `odd?` también las pasa.

**Otras soluciones.** Un combinador para dos funciones, `z2`, que recibe las dos fábricas y devuelve
la lista de los dos puntos fijos: es el teorema del punto fijo múltiple de Barendregt y Barendsen,
con la expansión η de `z`.

::: solucion 6-7-07 punto-fijo-de-dos
:::

Dos funciones mutuamente recursivas son una sola con un argumento más, que dice cuál de las dos se
quiere:

::: solucion 6-7-07 con-selector
:::

**Referencias.** MacLennan pregunta (8.27) cómo reducir al cálculo puro definiciones mutuamente
recursivas; Barendregt y Barendsen construyen el punto fijo de varias ecuaciones con un par. El
ejemplo 1-8-par-impar escribió los dos predicados con `define`, y el `letrec` de la sección 1.8 los
liga juntos.
