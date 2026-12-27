---
prev:
  text: "5.7 Funciones constantes, construcción condicional y datos hechos de funciones"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-7
next:
  text: "5.9 Búsqueda"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-9
---

# 5.8 Funcionales recursivos

Las funciones de orden superior de las secciones anteriores se escribieron con una `lambda` que
devuelve otra función, o con una recursión sobre una lista de datos. Esta sección junta las dos
cosas: **funcionales** (funciones que reciben o devuelven funciones) que se definen por recursión.
El primero es una fábrica que aplica una función n veces; su caso base, cuando n es 0, es la
`identidad` de la sección 5.7. El segundo es `map`, mirado como una ecuación cuyos dos lados son
funciones. El tercero repite un paso de mejora hasta que el resultado alcance, y con la derivada de
la sección 5.1 da el método de Newton para encontrar ceros de funciones.

El enfoque es el de MacLennan en su sección 6.16, «Recursively Defined Functionals», y el de
*Concrete Abstractions* en su capítulo 5, que llama a estas funciones «fábricas de procedimientos».

::: actividad Antes de empezar
`dos-veces`, de la sección 5.1, aplica una función dos veces. ¿Cómo se escribe la que la aplica tres
veces? ¿Y cien? ¿Qué debería devolver la que la aplica cero veces? En la sección 1.8, la raíz cuadrada
mejoraba una estimación hasta que fuera suficientemente buena. ¿Qué partes de ese programa son
propias de la raíz cuadrada, y cuáles servirían para cualquier otra aproximación?
:::

## La versión repetida de una función

Multiplicar dos naturales es sumar uno de ellos tantas veces como dice el otro, empezando de 0.
Elevar a una potencia es multiplicar tantas veces como dice el exponente, empezando de 1. Escritas
por separado, las dos recursiones tienen la misma forma: un paso que se aplica n veces a un valor de
partida. Cuando dos funciones se parecen así, la receta de la sección 5.2 saca la diferencia como
argumento.

::: ejemplo 5-8-version-repetida version-repetida y repetida
<small>Fuentes: CA-ej-version-repetida, L7-ej11.</small>
:::

- **La misma forma dos veces.** `producto-por-sumas` y `potencia-por-productos` solo difieren en el
  valor de partida (0 o 1) y en el paso (sumar `a` o multiplicar por `base`). Lo que se repite es
  «aplicar el paso n veces».
- **Una fábrica con nombre adentro.** `version-repetida` recibe el paso `f` y devuelve un
  procedimiento de dos argumentos, el valor y la cantidad de veces. Ese procedimiento tiene que
  llamarse a sí mismo para las veces que faltan, y una `lambda` sola no tiene nombre con el cual
  llamarse. Por eso la fábrica lo define adentro, con un `define` interno que lo llama `aplicada`, y
  después devuelve el valor de ese nombre. Es la misma técnica de `biseccion` en el ejercicio
  5-3-23. `aplicada` ve la `f` que recibió la fábrica: cada llamada a `version-repetida` crea un
  `aplicada` nuevo, con su propia `f`.
- **Un proceso iterativo.** `aplicada` aplica `f` antes de llamarse: `(aplicada (f x) (- n 1))` es
  una llamada de cola, como las de la sección 3.7, y no deja nada pendiente.
- **El paso depende de un dato.** Para multiplicar por sumas, el paso es «sumar `a`», y `a` cambia en
  cada llamada. `multiplicado` arma ese paso con una sección de la 5.3, `(seccion-izquierda + a)`, y
  le pasa a la versión repetida el valor de partida, 0, y la cantidad de veces, `b`. Por eso los dos
  ejemplos del principio no salen de `version-repetida` sin más: hace falta el dato extra para armar
  el paso, y el valor de partida, que en las recursiones estaba escondido en el caso base.
- **De dos argumentos a uno.** `repetida` recibe `f` y `n`, y devuelve una función de un solo
  argumento: fija `n`, como hacía la currificación de la sección 5.3. Así el resultado se puede
  componer, pasar a `map` o volver a repetir.

La traza de `((repetida doble 3) 1)` muestra cómo se arma y cómo se usa la función:

```scheme sin-ejecutar
((repetida doble 3) 1)
((lambda (x) ((version-repetida doble) x 3)) 1)
((version-repetida doble) 1 3)
(aplicada 1 3)           ; aplicada, con f = doble
(aplicada (doble 1) 2)
(aplicada 2 2)
(aplicada 4 1)
(aplicada 8 0)
8
```

Para probar una variante: `((version-repetida cdr) '(a b c) 3)`; una `elevado-a` que reciba primero
el exponente; `((repetida (repetida doble 2) 3) 1)`, que repite una función repetida (¿cuántas veces
se duplica?).

La sección 5.7 anunciaba otra manera de escribir `repetida`, que no nombra el valor: aplicar `f` cero
veces es la `identidad`, y aplicarla n veces es aplicarla una vez después de las otras n − 1. Cada
caso devuelve una función, y la recursión arma una composición.

::: ejercicio 5-8-01 repetida por composición
★ **(2)** La cátedra llama `repetir` a esta función; aquí se nombra por lo que devuelve, como en el
ejemplo. Escribir `repetida`, que recibe una función `f` de un argumento y un natural `n` y devuelve la
función que aplica `f` n veces, con `componer` de la sección 5.5 y sin escribir una `lambda`: el caso
base es `identidad`. Antes de escribir, conviene completar las firmas: si `f` es `(a -> a)`, ¿de qué
tipo es `(repetida f 0)`? ¿Y `(componer f (repetida f (- n 1)))`? El bloque trae `componer` e
`identidad`. Verificar aplica la función que devuelve `repetida` a números, listas y cadenas, con cero,
una y mil repeticiones, y guarda dos de las funciones devueltas a la vez, para comprobar que cada
una conserva sus datos.

<small>Fuentes: FRSF-guia2-ej27, L7-ej12, 61A-H2.1f, UA06-C2-E7, PY-sp23-lab11.repeat,
PY-fa19-lab11.apply-many, UA-P05-E1a, MITP-ps2cnt-T2.4, FA02-Q1-1.</small>
:::

::: predecir 5-8-01 El cuadrado repetido
El bloque trae la `repetida` del ejemplo, `cuadrado` y `sucesor`. Predecir el valor de cada expresión.
Si es un procedimiento, la respuesta es la palabra `procedimiento`; si da un error, `error`.
:::

[Solución del ejercicio 5-8-01](./soluciones-5-8.md#ejercicio-5-8-01)

## map como ecuación entre funciones

MacLennan propone mirar `map` desde el tipo de su dato. Una lista es vacía o es un par: un primero y
un resto. «Mapear f» sobre la vacía da la vacía; sobre un par, da el par formado por f del primero y
«mapear f» del resto. Si se escribe `map f` como una función de listas, eso es una ecuación entre
funciones, sin listas a la vista:

$$\textit{map}\,f = \textit{nula?} \to I \;\big|\; f \times \textit{map}\,f$$

Se lee: si la lista es nula, la identidad; si no, el producto directo de `f` con `map f`, que aplica
`f` a la primera componente del par y `map f` a la segunda. El producto directo es el de la sección
5.5, y la flecha con la barra es la construcción condicional de la 5.7.

::: ejemplo 5-8-map-como-ecuacion mapeo como ecuación
<small>Fuentes: ML-6-ej14, ML-6.149, ML-13.6.</small>
:::

- **Una lista es un par.** `producto-directo-de-pares` hace con un par lo que el producto directo de
  la sección 5.5 hacía con una lista de dos elementos: `f` para el `car`, `g` para el `cdr`. Como una
  lista no vacía es un par cuyo `cdr` es el resto, aplicado a `'(1 2 3)` con `sucesor` e `identidad`
  cambia solo el primero.
- **`mapeo`, currificada.** En la sección 5.1, `mapeo` recibía la función y la lista juntas. Aquí
  `(mapeo f)` devuelve una función de listas, porque la ecuación es entre funciones: el lado izquierdo
  es «mapear f», sin lista. La definición es la ecuación escrita en Scheme, con `condicional`,
  `null?`, `identidad` y el producto directo.
- **La `lambda` que demora.** Del lado derecho aparece `(mapeo f)`. Si se escribiera tal cual, sin la
  `lambda` que lo envuelve, Scheme evaluaría los argumentos de `producto-directo-de-pares` antes de
  llamarlo, y entre ellos `(mapeo f)`, que vuelve a evaluar `(mapeo f)`, y así sin fin:

  ```scheme sin-ejecutar
  (define (mapeo f)
    (condicional null?
                 identidad
                 (producto-directo-de-pares f (mapeo f))))   ; no termina

  (mapeo sucesor)   ; pide (mapeo sucesor) antes de devolver nada
  ```

  La ecuación es correcta, pero el orden aplicativo de la sección 2.2 no la puede usar así. Con la
  `lambda`, `(mapeo f)` se pide solo cuando llega una lista no vacía, y cada vez sobre una lista
  más corta. El capítulo 6 muestra la evaluación perezosa, en la que la ecuación funciona tal como
  está escrita.
- **Funciones con nombre, sin lista.** `(mapeo sucesor)` es una función, y `sucesores` la nombra sin
  nombrar ninguna lista. Como es una función de listas, se le puede pasar a otro `mapeo`: `(mapeo
  sucesores)` trabaja sobre listas de listas.
- **Desplegar la ecuación.** Una ecuación recursiva se puede **desplegar**: cambiar `map f` del lado
  derecho por todo el lado derecho. Desplegada una vez, la ecuación tiene dos `f` y un `map f` al
  final; con ese último cambiado por la identidad, la función transforma los dos primeros elementos y
  deja el resto: es `mapeo-de-los-dos-primeros`. Esta no necesita la `lambda`, porque ya no se llama a sí misma.

MacLennan escribe la elección entre los dos casos como una suma, $I + (f \times \textit{map}\,f)$:
el signo $+$ separa los casos según la forma de la lista, como la barra de la condicional. Si se
despliega sin parar, llega a una suma infinita en la que cada término se ocupa de las listas de un
largo:

$$\textit{map}\,f = I + (f \times I) + (f \times f \times I) + (f \times f \times f \times I) + \cdots$$

Las listas vacías pasan por $I$; las de un elemento, por $f \times I$; las de dos, por
$f \times f \times I$. La definición recursiva es una manera finita de escribir esa suma infinita.

Para probar una variante: un `mapeo-del-primero`, la ecuación sin desplegar y con la identidad en
lugar de `(mapeo f)`; `(mapeo (mapeo sucesor))`
aplicado a `'((1) (2 3))`; la ecuación de `filtrar`, que necesita una condicional más (¿cuál?). El
ejercicio 5-8-08 escribe así los plegados.

::: actividad Un funcional propio
MacLennan cierra su capítulo con dos preguntas abiertas. La primera: proponer un funcional útil sobre
listas que no esté en el capítulo, y para él escribir su firma, una ecuación que diga qué hace (como
la de `map`), tres ejemplos de uso, una definición en Scheme y un argumento de que la definición
cumple la ecuación. Ideas para empezar: aplicar una función a cada par de elementos vecinos; partir
una lista en tramos según un predicado; el `map` que también recibe la posición. La segunda, de su
capítulo 13: ¿qué clases de funciones de orden superior hacen falta en un lenguaje? ¿Alcanza con
`map`, los plegados y la composición, o hay programas que piden otras? Discutirlo con lo visto en el
capítulo: el ejercicio 5-6-12 escribió muchas funciones con un solo plegado.
:::

## La mejora iterativa y el método de Newton

La raíz cuadrada de la sección 1.8 repetía un ciclo: si la estimación es suficientemente buena,
devolverla; si no, mejorarla y volver a preguntar. La pregunta y la mejora eran propias de la raíz,
pero el ciclo no. `mejorada-hasta` es ese ciclo, con la pregunta y la mejora como argumentos:

```dot
digraph {
  node [fontsize=11]
  x [label="x", shape=plaintext]
  p [label="(buena? x)", shape=diamond]
  m [label="x ← (mejora x)", shape=box]
  r [label="x", shape=plaintext]
  x -> p
  p -> r [label="#t"]
  p -> m [label="#f"]
  m -> p
}
```

::: ejemplo 5-8-metodo-de-newton mejorada-hasta y el método de Newton
<small>Fuentes: UCO-T4-EJ3.</small>
:::

- **El ciclo como funcional.** `mejorada-hasta` recibe la pregunta `buena?`, el paso `mejora` y un
  valor de partida, y es recursiva de cola: un ciclo «hasta», escrito sin estado. La raíz de la
  sección 1.8 es un caso, con las mismas piezas y el mismo resultado: `(raiz 9)` da otra vez
  3.00009155413138.
- **Un paso de Newton.** Para encontrar un cero de una función $f$, se parte de un $x$ y se sigue la
  recta tangente a la curva en $x$ hasta donde corta el eje horizontal. Ese punto,
  $x - f(x)/f'(x)$, suele estar mucho más cerca del cero. `paso-de-newton` recibe $f$ y devuelve la
  función que da un paso; la derivada es la de la sección 5.1, una función que devuelve otra
  función.
- **Cada vez más cerca.** Tres pasos desde 1.0 para $y^2 - 2$ dan 1.4999975…, 1.416666…,
  1.4142157…: la raíz de 2 es 1.41421356…, y las cifras correctas casi se duplican en cada paso.
- **El método general.** `cero-por-newton` junta las dos ideas: mejorar con el paso de Newton hasta
  que $|f(x)|$ sea menor que una tolerancia. La raíz cuadrada de $a$ es un cero de $y^2 - a$, y la
  cúbica, de $y^3 - a$: cada una es una línea. El último ejemplo es la ecuación con la que Newton
  presentó su método, $x^3 - 2x - 5 = 0$.
- **Inexactos.** `dx` es inexacto, así que todo el cálculo lo es. Por eso la pregunta compara con una
  tolerancia y nunca con `(= (f x) 0)`: con inexactos, el cero exacto puede no llegar nunca, y el
  ciclo no terminaría. Por lo mismo, el resultado se compara con `(sqrt 2)` preguntando si está
  cerca, y las pruebas de los ejercicios usan `probar-aprox`. `sqrt` de un cuadrado perfecto exacto,
  como `(sqrt 9)`, da `3` en Racket y `3.0` en Hoot (el desvío `sqrt-exacta` del registro): el
  ejemplo no lo usa.

Newton no siempre llega. Si la función no tiene ceros, la pregunta nunca se cumple y el cálculo no
termina; por eso este bloque no se ejecuta:

```scheme sin-ejecutar
(cero-por-newton (lambda (y) (+ (* y y) 1)) 1.0)   ; y² + 1 nunca vale 0: no termina
```

La bisección del ejercicio 5-3-23 es más lenta (gana una cifra binaria por paso) pero más segura:
recibe un intervalo donde la función cambia de signo, y una cantidad fija de pasos. Newton no
necesita el intervalo, sino la derivada y un buen punto de partida.

Para probar una variante: la raíz quinta de 32; un cero de $y^3 - y - 1$ desde 1.0; una tolerancia
más chica, para ver cuántas cifras cambian.

## Iterar, «mientras» y desplegar

`repetida`, `mapeo` y `mejorada-hasta` son tres maneras de repetir un paso. Hay otras, y la práctica
las escribe:

- **Iterar y guardar.** `(iterados f x n)` es la lista de los n primeros valores de la sucesión
  `x`, `(f x)`, `(f (f x))`, …: `repetida` da solo el último, `iterados` da todos (ejercicio 5-8-07).
- **«Mientras».** John Backus, que había dirigido el diseño de Fortran, propuso un funcional `while` para la programación
  funcional: aplicar `f` mientras valga `p`. Es `mejorada-hasta` con la pregunta negada, y alcanza
  para escribir `map`, `filtrar` y los plegados (ejercicio 5-8-18).
- **Desplegar.** Plegar reduce una lista a un valor; **desplegar** hace lo contrario: genera una
  lista a partir de una semilla. `construir-lista`, que arma la lista de `f` aplicada a 0, 1, …,
  n − 1, es el caso más simple (ejercicio 5-8-02).

Un experimento con azar, como los de la sección 5.1, también se repite así: el paso recibe el par
`(semilla . resultado)` y devuelve el siguiente, para que la semilla viaje de una vuelta a la otra
(ejercicio 5-8-04).

::: haskell
Haskell trae estos funcionales en su biblioteca estándar. `iterate` da la sucesión **infinita** de
iterados, y `take` toma los primeros: como Haskell es perezoso, la lista se calcula solo hasta donde
se mira. El capítulo 6 hace lo mismo en Scheme, con flujos.

```haskell
iterate :: (a -> a) -> a -> [a]
take 5 (iterate (* 2) 1)            -- [1,2,4,8,16]

until :: (a -> Bool) -> (a -> a) -> a -> a
until (> 100) (* 2) 1               -- 128: es mejorada-hasta

unfoldr :: (b -> Maybe (a, b)) -> b -> [a]
unfoldr (\n -> if n > 5 then Nothing else Just (n * n, n + 1)) 1
                                    -- [1,4,9,16,25]
```

`until` es el «hasta» de `mejorada-hasta`, y el `while` de Backus es `until` con la condición negada.
`unfoldr` despliega: la función recibe la semilla y devuelve `Nothing` para terminar, o el par con el
próximo elemento y la semilla siguiente. `map` se escribe en Haskell casi como la ecuación de
MacLennan, una línea por cada forma de la lista:

```haskell
map :: (a -> b) -> [a] -> [b]
map f []       = []
map f (x : xs) = f x : map f xs
```
:::

## Lo que viene

La práctica empieza con `construir-lista`, candidatos para el caso recursivo de `repetida` y sus
usos. Sigue con fábricas de acumuladores, la mejora iterativa con el punto fijo, `iterados` y los
plegados escritos como ecuaciones. Después vienen las expresiones posfijas, funcionales para
conjuntos y tablas, `map` sobre las colas, los naturales plegados y un esquema general de recursión.
Hay curvas por reescritura, un terreno al azar con semilla, funciones de biblioteca y el árbol de
expansión mínima de un grafo. Termina con `mientras`, un colector que recibe dos listas, visitantes,
Ackermann generalizado y problemas de los cursos de Haskell de la UTN escritos en Scheme.

La sección 5.9 usa estos funcionales para buscar: generar todos los candidatos y quedarse con los
que cumplen.

Ejercicios de esta sección: [Práctica 5.8](./practica-5-8.md).
