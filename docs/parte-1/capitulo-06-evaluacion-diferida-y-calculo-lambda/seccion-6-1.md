---
prev:
  text: "Capítulo 6 — Evaluación diferida y cálculo lambda"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/
next:
  text: "6.2 Evaluación diferida"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2
---

# 6.1 Orden de evaluación

La regla de aplicación del modelo de sustitución (sección 2.6) reemplaza cada parámetro del cuerpo
por su argumento. La sección 2.2 ya mostró que esa regla deja una elección abierta: el argumento
puede ser su **valor**, calculado antes de entrar en la función, o la **expresión** misma, sin
calcular, que se calcula solo cuando el cuerpo la necesita. La primera manera se llama **orden
aplicativo**, y es la de Scheme; la segunda, **orden normal**. Con expresiones puras, si las dos
terminan, dan el mismo valor. Esta sección muestra qué cambia: cuánto trabajo se hace, y si el
cálculo termina.

Para hablar de un cálculo que no termina hace falta un nombre para su «valor», $\bot$, y con él se
pueden clasificar las funciones según lo que hacen con un argumento que no tiene valor. Esa
clasificación explica por qué `if`, `and` y `or` no pueden ser procedimientos. El enfoque
es el del capítulo 12 de *Functional Programming: Practice and Theory*, de Bruce MacLennan, que
compara el paso de argumentos por valor y por nombre; las funciones que no terminan con algunos
datos vienen del capítulo 9 de *The Little Schemer*.

::: actividad Antes de empezar
`cuadrado` multiplica su argumento por sí mismo, y `(primero a b)` devuelve `a` sin mirar `b`.
Predecir cuántas veces se calculan la suma `(+ 2 3)` y el producto `(* 4 6)` en
`(cuadrado (primero (+ 2 3) (* 4 6)))` si los argumentos se calculan antes de entrar en cada
función. ¿Y si se pasan sin calcular, y se calculan cada vez que el cuerpo los usa? Después,
predecir qué responde Scheme a `((lambda (x) 7) (/ 1 0))`: la función no mira su argumento.
:::

## Dos órdenes para la misma regla

En **orden aplicativo** se calculan primero los argumentos, de adentro hacia afuera, y la función
recibe valores: es el **paso por valor**. En **orden normal** se aplica primero la función de más
afuera, con los argumentos sin calcular, y cada uno se calcula cuando el cuerpo necesita su valor:
es el **paso por nombre**. Las dos trazas de la llamada de la actividad, una al lado de la otra:

| Orden aplicativo | Orden normal |
|---|---|
| `(cuadrado (primero (+ 2 3) (* 4 6)))` | `(cuadrado (primero (+ 2 3) (* 4 6)))` |
| `(cuadrado (primero 5 (* 4 6)))` | `(* (primero (+ 2 3) (* 4 6)) (primero (+ 2 3) (* 4 6)))` |
| `(cuadrado (primero 5 24))` | `(* (+ 2 3) (primero (+ 2 3) (* 4 6)))` |
| `(cuadrado 5)` | `(* 5 (primero (+ 2 3) (* 4 6)))` |
| `(* 5 5)` | `(* 5 (+ 2 3))` |
| `25` | `(* 5 5)` |
| | `25` |

El valor es el mismo, como prometía la sección 2.2. El trabajo, no: el orden aplicativo calcula la
suma una vez y el producto una vez, aunque nadie use el producto; el orden normal nunca calcula el
producto, pero calcula la suma dos veces, porque `cuadrado` copia su argumento sin calcular. El
ejemplo escribe las dos trazas, una forma por paso, y después cuenta las evaluaciones con
procedimientos.

::: ejemplo 6-1-dos-ordenes Aplicativo y normal, paso a paso
<small>Fuentes: L21-ej1, L21-ej2, L21-ej3, TFP-ej-correcursion, CBN-2-ejemplo, PLLC-10.1,
MIC-ej-listas-y-evaluacion.</small>
:::

- **Las trazas son expresiones.** Cada paso de las dos trazas es una forma de Scheme que vale `25`.
  Ejecutar el bloque lo comprueba: ningún paso cambia el valor, porque cada uno reemplaza una
  expresión por otra igual. Los pasos de la columna normal también los calcula Scheme en orden
  aplicativo; lo que importa es que la columna entera es una cadena de igualdades.
- **Un argumento sin calcular es un procedimiento sin argumentos.** Scheme siempre calcula los
  argumentos, pero el orden normal se puede simular a mano: en lugar de `(+ 2 3)` se pasa un
  procedimiento que, cuando se lo llama, calcula `(+ 2 3)`. El cuerpo lo llama, con `(x)`, cada vez
  que necesita el valor. Es el procedimiento sin argumentos de la sección 5.8, de firma `(-> a)`.
- **La cuenta es parte del valor.** No hay un contador que se modifique: `suma-contada` devuelve el
  par `(5 . 1)`, el valor y un 1 que cuenta esa evaluación, y cada función suma las cuentas de lo que
  llamó. `cuadrado-por-valor` llama a `x` una vez, en el `let`, y usa ese valor dos veces: devuelve
  `(25 . 1)`. `cuadrado-por-nombre` llama a `x` cada vez que lo usa: `(25 . 2)`.
- **Lo que no se usa.** `primero-por-valor` calcula sus dos argumentos al entrar, y la cuenta es 2;
  `primero-por-nombre` llama solo al primero, y la cuenta es 1. Juntas, las dos funciones muestran
  los dos lados del orden normal: repite el trabajo de un argumento que se usa varias veces, y se
  ahorra el de uno que no se usa.

| Expresión calculada | Orden aplicativo | Orden normal |
|---|---|---|
| `(+ 2 3)`, que el cuerpo usa dos veces | 1 vez | 2 veces |
| `(* 4 6)`, que el cuerpo no usa | 1 vez | 0 veces |

Hay una tercera manera que se queda con lo mejor de las dos: pasar el argumento sin calcular, como
en orden normal, pero calcularlo **una sola vez**, la primera que hace falta, y compartir ese valor
entre todas sus copias. Con ella, la suma se calcula una vez y el producto ninguna. Se llama
**evaluación perezosa**, o paso **por necesidad**, y es la de Haskell. En Scheme se escribe con
`delay` y `force`, que la sección 1.9 presentó y que son el tema de la sección 6.2.

Para probar una variante: agregar al archivo `triple`, con cuerpo `(+ x x x)`, y escribir la traza
de `(triple (* 2 5))` en los dos órdenes, contando cuántas veces se calcula `(* 2 5)` en cada uno;
después escribir `triple-por-nombre` con procedimientos sin argumentos y comprobar la cuenta.

## Un cálculo que no termina

Si los dos órdenes terminan, dan el mismo valor. Pero puede pasar que uno termine y el otro no. Un
cálculo que no termina no tiene valor, y para poder escribirlo en una igualdad se le da un nombre:
$\bot$, que se lee «fondo» (la notación del curso lo presenta). $E \Rightarrow \bot$ quiere decir
que la evaluación de $E$ sigue para siempre.

La sección 1.8 mostró dos maneras de no terminar: llamarse con el mismo argumento, y alejarse del
caso base. *The Little Schemer* muestra una tercera, más sutil: una búsqueda que sigue la lista como
un mapa. Cada número de la lista dice en qué posición seguir buscando, y el camino termina en el
primer elemento que no es un número.

::: ejemplo 6-1-bot ⊥: un cálculo que no termina
<small>Fuentes: TLS-looking, TFP-ej-mcd.</small>
:::

- **El camino.** En `mapa`, `(6 2 4 oro 5 7 3)`, la búsqueda empieza en la posición 1, que dice 6;
  la posición 6 dice 7; la 7 dice 3; la 3 dice 4; y la 4 tiene `oro`. `sigue-buscando` compara ese
  último elemento con el buscado: `(buscado? 'oro mapa)` es `#t`, y `(buscado? 'plata mapa)` es
  `#f`, porque el camino lleva siempre al mismo lugar. `k-esimo` es el de la sección 1.8, que
  cuenta desde 1.
- **Una recursión que no es natural.** `sigue-buscando` no se llama con una parte de su argumento,
  como `largo` con el `cdr`: se llama con otro elemento de la misma lista, que puede estar antes o
  después. Nada garantiza que el camino se acerque a un final, y por eso no hay que confiar en que
  termine.
- **Con algunas listas, no termina.** En `(3 oro 4 1)` el camino es 1, 3, 4, 1, 3, 4…: un ciclo que
  nunca pasa por la posición 2, donde está el `oro`. Y en `mapa`, una búsqueda que empezara en la
  posición 2 o en la 5 tampoco terminaría, porque cada una dice su propio número. El bloque que
  sigue no termina; se corta con **Detener**:

  ```scheme
  (define (k-esimo l k)
    (if (= k 1)
        (car l)
        (k-esimo (cdr l) (- k 1))))

  (define (buscado? a l)
    (sigue-buscando a (k-esimo l 1) l))

  (define (sigue-buscando a x l)
    (if (number? x)
        (sigue-buscando a (k-esimo l x) l)
        (eq? x a)))

  (buscado? 'oro '(3 oro 4 1))
  ```

  Se escribe `(buscado? 'oro '(3 oro 4 1))` $\Rightarrow \bot$. En las
  tablas de los ejercicios, donde se escribe una respuesta, la misma respuesta es la palabra
  `no-termina`: el navegador corta el cálculo a los 5 segundos.
- **Un error no es $\bot$.** `(buscado? 'oro '(9 oro))` pide la posición 9 de una lista de dos, y
  `k-esimo` termina pidiendo el `car` de la lista vacía: un error, que se detiene enseguida. Para la
  teoría los dos casos son lo mismo, un cálculo sin valor; para quien programa no, y las tablas los
  distinguen: `error` o `no-termina`.
- **Funciones parciales.** `buscado?` tiene un valor para algunas listas y no para otras: es una
  función **parcial**. Una función que termina con todos los datos de su dominio es **total**.
  `mcd`, la de Euclides, tampoco se llama con una parte de su argumento, y sin embargo es total con
  dos naturales: el segundo argumento, un resto, es siempre menor que el anterior, y un natural no
  puede bajar para siempre. Esa es la pregunta que hay que hacerse ante una recursión que no es
  natural: qué cantidad baja en cada llamada.

Para probar una variante: buscar una lista de cinco elementos, con `oro` en ella, en la que el
camino pase por todas las posiciones antes de llegar; escribir `largo-del-camino`, que cuenta cuántos
números se visitan antes de llegar al final, y preguntarse qué devuelve con `(3 oro 4 1)`.

Con $\bot$ se puede decir exactamente qué ventaja tiene el orden normal. La función que siempre da 7
aplicada a un cálculo que no termina da 7 en orden normal, porque el argumento no se calcula
nunca, y $\bot$ en orden aplicativo, porque se calcula antes de entrar:

$$
((\lambda x.\,7)\ \bot) \;=\; 7 \text{ en orden normal}, \qquad
((\lambda x.\,7)\ \bot) \;=\; \bot \text{ en orden aplicativo}.
$$

El resultado general, que la sección 6.5 retoma con el cálculo lambda, es que **si el orden
aplicativo da un valor, el normal da el mismo, y a veces el normal da un valor donde el aplicativo
no termina**. Lo contrario no pasa. Por eso la sección 2.6 decía que el orden normal es el que
termina en más casos. Con $\bot$ también se escribe la respuesta a la paradoja de Russell de la
sección 5.7: la pregunta $R \in R$ no es ni verdadera ni falsa, porque $R \in R \Rightarrow \bot$.

::: predecir 6-1-01 Predecir en cada orden
★ **(1)** El bloque define `eterna`, de la sección 1.8, que no termina nunca; `prueba`, que
devuelve 0 si su primer argumento es 0 y si no devuelve el segundo; y `constante`, de la sección
5.7. En la primera tabla, predecir lo que responde Scheme a cada expresión: un valor, `error`,
`no-termina` o `procedimiento`. En la segunda, elegir qué daría cada expresión en orden normal, con
los argumentos sin calcular. En la tercera, elegir qué orden describe cada frase.

<small>Fuentes: 61A-MT1-2.P3, UA-P02-E4b, CS3-sp94-mt1-P3, ML-1.3, ML-6.102, FT96-PS1-E3,
FT97-PS1-T, FRSF-mc-3, PLLC-ej-llamada-por-valor, MIC-ej-orden-aplicativo-8.</small>
:::

[Solución del ejercicio 6-1-01](./soluciones-6-1.md#ejercicio-6-1-01)

## Estrictas e indulgentes

Con $\bot$ se clasifican las funciones según lo que hacen con un argumento que no tiene valor. Una
función es **estricta** en un argumento si, cuando ese argumento es $\bot$, el resultado también es
$\bot$: $f(\bot) = \bot$. Una función que puede dar un valor aunque el argumento no lo tenga es
**indulgente** (o **no estricta**) en ese argumento. MacLennan resume la relación con los órdenes en
una tabla:

| Orden de evaluación | Empieza por | Las funciones son | El argumento se pasa |
|---|---|---|---|
| Aplicativo | la aplicación de más adentro | estrictas | por valor |
| Normal | la aplicación de más afuera | indulgentes donde no usan el argumento | por nombre |

En Scheme, todo procedimiento es estricto en todos sus argumentos, aunque no los use: eso es el
orden aplicativo. Pero algunas formas tienen que ser indulgentes para servir de algo. `if` es
estricto en la condición, porque la necesita para elegir, e indulgente en las dos ramas: calcula
solo la que elige. `and` es estricto en su primer operando e indulgente en los demás: si el primero
vale `#f`, no mira el resto. Un procedimiento no puede hacer eso, y por eso `if`, `cond`, `and` y
`or` son **formas especiales**: cada una tiene su propia regla de evaluación, la de la sección 2.6.

```mermaid
flowchart LR
    subgraph proc["Un procedimiento: (f a b)"]
        direction TB
        p1["calcular f, a y b"] --> p2["aplicar f a los valores"]
    end
    subgraph si["La forma especial (if c x y)"]
        direction TB
        s1["calcular c"] --> s2{"¿c es #35;f?"}
        s2 -- no --> s3["calcular x"]
        s2 -- sí --> s4["calcular y"]
    end
```

En el ejemplo, un error hace el papel del argumento sin valor: `(/ 1 0)` y `(car '())` no tienen
valor, igual que un cálculo que no termina, pero se cortan enseguida y se pueden ejecutar.

::: ejemplo 6-1-formas-especiales Estrictas e indulgentes
<small>Fuentes: ML-12-ej1, TFP-ej-estricta, TFP-ej-conjuncion-bottom, BB-4.22, TAPL-5.1-estrategias,
TAPL-5.3-semantica, CBN-4-equivalencia.</small>
:::

- **Un procedimiento, siempre estricto.** `((lambda (x) 7) (/ 1 0))` da error: la función no usa
  `x`, pero el argumento se calcula antes de entrar. `(* 0 (/ 1 0))` también: la multiplicación
  podría saber que el resultado es 0 mirando solo el primer factor, pero es un procedimiento, y
  calcula los dos.
- **`y` frente a `and`.** `y` es la conjunción de la sección 2.5, escrita como procedimiento. Con
  argumentos que tienen valor da lo mismo que `and`; con `(/ 1 0)` como segundo argumento, `y` da
  error y `(and #f (/ 1 0))` da `#f`. Pero `(and (/ 1 0) #f)` da error: `and` mira sus operandos de
  izquierda a derecha, y es estricto en el primero. Con los cuatro casos de $\bot$:

  | Expresión | Valor |
  |---|---|
  | `(and #f ⊥)` | `#f` |
  | `(and #t ⊥)` | $\bot$ |
  | `(and ⊥ #f)` | $\bot$ |
  | `(and ⊥ #t)` | $\bot$ |

  Una conjunción que diera `#f` también en el tercer caso tendría que calcular los dos operandos a la
  vez, y quedarse con el primero que diga `#f`: se llama **conjunción paralela**, y los lenguajes de
  uso común no la traen. `or` es igual, con `#t` en lugar de `#f`.
- **`if` y `cond`.** `(if (> 2 1) 'mayor (/ 1 0))` vale `mayor`: la división está en la rama que no
  se elige. `(if (/ 1 0) 'mayor 'menor)` da error, porque la condición siempre se calcula. `cond` es
  igual: calcula las condiciones hasta la primera que se cumple, y solo la expresión de esa cláusula.
- **Para qué sirve la indulgencia.** `empieza-con?` pregunta si una lista empieza con un elemento. La
  primera pregunta, `(pair? l)`, **protege** a la segunda: si la lista es vacía, el `and` se detiene
  y nunca pide su `car`. Es el cortocircuito de la sección 1.6. Con el procedimiento `y`,
  `empieza-con-y?` calcula `(car l)` aunque la lista sea vacía, y da error. MacLennan cuenta el mismo
  error en Pascal, donde `and` recibe sus dos operandos ya calculados: un recorrido de un arreglo
  que pregunta «¿el índice está en rango, y el elemento es distinto del buscado?» consulta una
  posición fuera del arreglo cuando el elemento no está. Ada tiene para eso `and then`, que calcula
  el segundo operando solo si hace falta.

Para probar una variante: escribir `o`, la disyunción como procedimiento, y buscar una expresión con
la que `o` y `or` den resultados distintos; reescribir `empieza-con?` con `if` en lugar de `and`.

Una función de orden superior de la sección 5.8 tropezaba con lo mismo. La ecuación de `mapeo` con la
construcción condicional, escrita tal cual, no terminaba, porque el orden aplicativo calculaba
`(mapeo f)` dentro de sus propios argumentos antes de llamar a nada. En orden normal, la misma
ecuación funciona: `(mapeo f)` se calcula solo cuando llega una lista no vacía.

::: predecir 6-1-02 Un si que es procedimiento
★ **(2)** El bloque define `nuevo-si`, un `if` escrito como procedimiento con `cond`, y dos
factoriales: `factorial`, con `if`, y `factorial-con-si`, con `nuevo-si`. También trae `eterna`.
Predecir el valor de cada expresión de la primera tabla (un valor, `error` o `no-termina`), y
decidir, para cada expresión de la segunda, si cambiar `if` por `nuevo-si` cambia el resultado.

<small>Fuentes: 61A-H1.1, UA06-C1-E5, CS017-F18-HW2-6, ST98-PS1-T4, L2-ej6, CA-10.34,
CS3-fa00-f-P1i, CS3-fa03-mt2-P1.1, TAPL-3.5.18, DP-ej-si-por-componentes,
MIC-ej-aplicativo-consistente.</small>
:::

[Solución del ejercicio 6-1-02](./soluciones-6-1.md#ejercicio-6-1-02)

::: haskell
**ML evalúa por valor**, como Scheme. Una función constante aplicada a una división por cero
termina con la excepción de la división, aunque no mire su argumento, y por eso el condicional y las
conectivas de ML son formas especiales, con su propia regla: `if`, `andalso` y `orelse`.

```ocaml
(* Standard ML *)
fun constante k x = k;
constante 7 (1 div 0);          (* excepción Div *)
false andalso (1 div 0 = 0);    (* false: andalso no mira el segundo *)
```

**Haskell evalúa por necesidad**: un argumento se calcula solo cuando hace falta su valor, y una
sola vez. Por eso un `si` escrito como función común funciona, y la conjunción `&&` no es una forma
especial, sino una función de la biblioteca, definida por casos:

```haskell
si :: Bool -> a -> a -> a
si True  x _ = x
si False _ y = y

(&&) :: Bool -> Bool -> Bool
True  && x = x
False && _ = False

factorial :: Integer -> Integer
factorial n = si (n == 0) 1 (n * factorial (n - 1))   -- termina
```

`si (n == 0) 1 (n * factorial (n - 1))` no calcula la rama recursiva cuando `n` es 0, porque `si`
no la mira: el `nuevo-si` del ejercicio 6-1-02, que en Scheme no termina, en Haskell funciona. Y
`const 7 undefined`, la función constante aplicada a un valor indefinido, da 7, cosa que en la
sección 5.7 Scheme no podía hacer.
:::

## Lo que viene

En la sección 6.2 Scheme aprende a pasar un argumento sin calcularlo: `delay` arma una **promesa**,
que es un cálculo guardado para después, y `force` la cumple, una sola vez. Es la evaluación
perezosa de Haskell, escrita a mano donde hace falta. Con ella, en la sección 6.3, una lista puede
tener un resto que todavía no se calculó, y por eso puede no terminar nunca.

Ejercicios de esta sección: [Práctica 6.1](./practica-6-1.md).
