---
prev:
  text: "9.1 Leer la notación de la cátedra"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-1
next:
  text: "9.3 Sustitución sin captura"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-3
---

# 9.2 Libres y ligadas

La sección 6.4 distinguió a mano las apariciones **libres** de una variable, las que ninguna λ
liga, de las **ligadas**, las que están dentro de una λ con su nombre. Esta etapa lo hace por
programa, sobre los términos que arma el lector de la 9.1. Es la segunda pregunta del ejercicio 2 de
los parciales, la tabla de libres y ligadas, y es lo que la etapa siguiente necesita: las reglas 5
y 6 de la sustitución preguntan si una variable está libre en un término, y sin esa respuesta no se
puede saber si hay que renombrar.

Hay dos maneras de recorrer un término para responder. La primera sigue la definición de la cátedra,
un caso por clase de término, y arma la respuesta de abajo hacia arriba: cada parte calcula sus
libres, y la λ quita su parámetro al volver. La segunda baja llevando un **acumulador**, la lista de
las variables que declaran las λ de alrededor, y decide en cada aparición. Las dos dan lo mismo, y
cada una tiene su uso.

::: actividad Antes de empezar
Con lápiz y papel, sobre el término $((\lambda x.\lambda y.((x\,y)\,z)\;\lambda w.(w\,y))$:

1. Marcar cada aparición de una variable como libre o ligada, y unir cada ligada con la λ que la
   liga.
2. ¿Qué variables libres tiene? ¿Qué variables tienen alguna aparición ligada? ¿Hay alguna en las
   dos listas?
3. Al llegar a la $z$, ¿qué λ la rodean? ¿Y al llegar a la última $y$?
4. En $\lambda x.\lambda x.x$, ¿qué λ liga la $x$ del cuerpo? En $\lambda x.y$, ¿tiene $x$ alguna
   aparición ligada?

La pregunta 3 es la idea del acumulador: para decidir, alcanza con saber qué λ rodean el lugar.
:::

## Por casos: las definiciones de la cátedra

La sección 6.4 dio la definición de la cátedra: una variable $x$ aparece libre en $x$; aparece libre
en $\lambda z.M$ si es distinta de $z$ y aparece libre en $M$; y aparece libre en $(P\,Q)$ si aparece
libre en $P$ o en $Q$. Una aparición de $x$ es ligada si está dentro del cuerpo $M$ de un subtérmino
$\lambda x.M$. En este curso el sitio de ligadura, el nombre que sigue a la λ, **no es una
aparición**, como en el ejercicio 6-4-08: en $\lambda x.y$, la $x$ no aparece, ni libre ni ligada.
El material de la cátedra, que dice «ocurrencia», sí cuenta ese lugar, como una ocurrencia ligada
más. Para pasar a su cuenta, a las apariciones ligadas de cada variable se les suma una por cada λ
que la liga, como explica la sección 6.4; las libres se cuentan igual.

Las mismas definiciones dan los dos **conjuntos** de un término, el de sus variables libres y el de
las que tienen alguna aparición ligada, con un caso por clase de término:

| Término | Libres | Ligadas |
|---|---|---|
| $x$ | $\{x\}$ | ninguna |
| $\lambda x.M$ | las libres de $M$, sin $x$ | las ligadas de $M$, y además $x$ si es libre en $M$ |
| $(M\,N)$ | las libres de $M$ unidas a las de $N$ | las ligadas de $M$ unidas a las de $N$ |

La fila de la abstracción es la única que decide algo. Las apariciones libres de $x$ en $M$ quedan
ligadas por esta λ, así que $x$ sale de las libres y entra en las ligadas. Las de $M$ que ya estaban
ligadas, lo siguen estando. Con $\lambda x.\lambda x.x$: el cuerpo de la λ de afuera es $\lambda
x.x$, cuyas libres son ninguna y cuyas ligadas son $\{x\}$. La de afuera no tiene nada que quitar, y
$x$ ya está entre las ligadas: la respuesta es $\{x\}$ ligada, ninguna libre.

Los conjuntos son los de la sección 3.8: listas sin repetidos, donde el orden no importa. La tabla
pasa a Scheme con sus funciones, que los bloques de esta etapa traen hechas: `sin-todos`, del
ejercicio 3-8-01, quita el parámetro; `union`, del ejemplo 3-8-interseccion, junta las dos partes de
una aplicación; y `agregado`, de la misma sección, pone el parámetro entre las ligadas solo si no
estaba. Cada fila es una cláusula de un `cond`, que pregunta la clase con la interfaz de los
términos del ejercicio 6-4-06 (`variable?`, `abstraccion?`) y saca las partes con sus selectores
(`parametro-de`, `cuerpo-de`, `operador-de`, `operando-de`). Es la misma forma que `termino?`, de
ese ejercicio: un caso por clase, y una llamada recursiva por cada parte que es un término.

En el término de la actividad, la $y$ es libre en el operando, $\lambda w.(w\,y)$, y ligada en el
operador, dentro de $\lambda y$: está en los dos conjuntos, como la $x$ de los términos del
ejercicio 6-4-09. Por eso la pregunta por una variable tiene dos respuestas, libre y ligada, que no
se excluyen.

## Con un acumulador: las declaradas de alrededor

La tabla de arriba decide al volver: una aparición de $x$ es libre hasta que una λ de más afuera la
quita. Al revés, se puede decidir al bajar, si se sabe en cada lugar qué λ lo rodean. Esa información
viene de arriba, y la recursión la lleva en un argumento más, un **acumulador**: la lista de los
parámetros de las λ que se cruzaron en el camino desde la raíz. *How to Design Programs* lo llama
el acumulador de las variables **declaradas**, y con él busca las que no lo están.

::: ejemplo 9-2-no-declaradas Las variables no declaradas
<small>Fuentes: HtDP2e-mp-33.1. De *How to Design Programs*, que busca las variables no declaradas
de un término con un acumulador; aquí, con la interfaz de los términos de la sección 6.4.</small>
:::

- **El acumulador.** `no-declaradas-entre` recibe el término y `declaradas`, los parámetros de las λ
  que lo rodean, de la más cercana a la más lejana. Los tres casos son los de siempre, y lo único
  nuevo es qué se hace con la lista:
  - una variable es una aparición, y se decide ahí: si su nombre está entre las declaradas, alguna λ
    de alrededor la liga, y no se junta nada; si no está, es libre, y se junta su nombre;
  - una abstracción no decide nada: agrega su parámetro adelante de la lista, con `cons`, y recorre
    el cuerpo con la lista nueva;
  - una aplicación recorre sus dos partes con la **misma** lista, porque una λ del operador no rodea
    al operando, y junta las dos respuestas con `append`.
- **La llamada de afuera.** `no-declaradas` empieza con la lista vacía: en la raíz no hay ninguna λ
  alrededor. Es la forma de todas las funciones con acumulador de la sección 3.7: una función de
  afuera, con la firma que se pide, y una de adentro, que lleva el acumulador con su valor inicial.
- **Una aparición por vez.** El resultado es una lista con una entrada por aparición libre, de
  izquierda a derecha: `((x y) (x z))` da `(x y x z)`. Para el conjunto de las libres, falta quitar
  los repetidos con `sin-repetidos`, del ejercicio 3-8-01.
- **La sombra.** En `(λ x (λ x x))`, al llegar al cuerpo la lista es `(x x)`: las dos λ declaran `x`.
  Para decidir si es libre no importa cuál de las dos la liga, y la respuesta es la lista vacía.

La traza de `no-declaradas` sobre el término de la actividad, `((λ x (λ y ((x y) z))) (λ w (w y)))`.
Cada fila es una llamada a `no-declaradas-entre`, con lo que recibe y lo que devuelve; las de las
apariciones no dependen de ninguna otra:

| Subtérmino | Declaradas | Devuelve |
|---|---|---|
| el término entero | `()` | `(z y)`: la del operador y la del operando |
| `(λ x (λ y ((x y) z)))` | `()` | `(z)`, lo de su cuerpo con `(x)` |
| `(λ y ((x y) z))` | `(x)` | `(z)`, lo de su cuerpo con `(y x)` |
| `((x y) z)` | `(y x)` | `(z)` |
| `(x y)` | `(y x)` | `()` |
| `x` | `(y x)` | `()`: está declarada |
| `y` | `(y x)` | `()`: está declarada |
| `z` | `(y x)` | `(z)`: no está |
| `(λ w (w y))` | `()` | `(y)`, lo de su cuerpo con `(w)` |
| `(w y)` | `(w)` | `(y)` |
| `w` | `(w)` | `()`: está declarada |
| `y` | `(w)` | `(y)`: no está; la `λy` está en el operador |

Las dos `y` reciben listas distintas. La primera está dentro de `λy`, y la lista lo dice; la segunda
está en el operando, adonde no llegó lo que agregó `λy`, porque la aplicación pasó la lista vacía a
cada parte. Esa es la pregunta 3 de la actividad.

## Qué λ liga cada aparición

La lista de las declaradas dice más que si una aparición es libre: dice **qué** λ la liga. Como cada
λ agrega su parámetro adelante, la primera de la lista con el nombre de la aparición es la λ más
cercana que la encierra, que es la que liga, como explicó la sección 6.4 con las λ que se tapan. La
última parte del ejemplo, `apariciones`, hace el mismo recorrido sin decidir: devuelve, para cada
aparición, su nombre y la lista que la acompaña. Sobre el término de la actividad da
`((x (y x)) (y (y x)) (z (y x)) (w (w)) (y (w)))`, que es la columna «Declaradas» de las filas de
las apariciones en la traza.

El dibujo sale de esa lista, como el de la sección 6.4: una flecha punteada va de cada aparición a la
primera λ de su lista que tiene su nombre, y las que no tienen ninguna, la `z` y la última `y`, son
libres y llevan el borde grueso:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  a0 [label="@"]
  lx [label="λx"]
  ly [label="λy"]
  a1 [label="@"]
  a2 [label="@"]
  x1 [label="x"]
  y1 [label="y"]
  z1 [label="z", color="#e8590c", penwidth=2.5]
  lw [label="λw"]
  a3 [label="@"]
  w1 [label="w"]
  y2 [label="y", color="#e8590c", penwidth=2.5]
  a0 -> lx
  a0 -> lw
  lx -> ly
  ly -> a1
  a1 -> a2
  a1 -> z1
  a2 -> x1
  a2 -> y1
  lw -> a3
  a3 -> w1
  a3 -> y2
  x1 -> lx [style=dashed, constraint=false]
  y1 -> ly [style=dashed, constraint=false]
  w1 -> lw [style=dashed, constraint=false]
}
```

En `(λ x (λ x x))`, `apariciones` da `((x (x x)))`: la primera `x` de la lista es la de la λ de
adentro, y la flecha va a ella. Los índices de De Bruijn del ejercicio 6-4-20, que vuelven en la
sección 9.7, cuentan cuántas λ hay entre una aparición y la suya: la posición del primer lugar de
esta lista donde está su nombre, contando desde cero.

Para probar una variante: cambiar `no-declaradas-entre` para que junte las apariciones declaradas en
lugar de las otras; aplicar `no-declaradas` a los términos de la tabla del ejercicio 6-4-02 y
comparar con sus respuestas; y, en `apariciones-entre`, cambiar `cons` por un `append` que agregue el
parámetro al final, y ver qué λ queda primera en `(λ x (λ x x))`.

## La etapa

Las dos maneras dan las mismas libres; la primera es la que sigue la definición de la cátedra, y la
etapa la pide así. La segunda queda como otra solución, y vuelve en la práctica, donde la tabla de
apariciones necesita decidir aparición por aparición.

::: ejercicio 9-2-01 Libres y ligadas
★ **(2)** Escribir, con la interfaz de los términos y los conjuntos de la sección 3.8 que trae el
bloque:

- `libre-en?`, que responde si una variable `x` aparece libre en un término `t`;
- `ligada-en?`, que responde si `x` tiene alguna aparición ligada en `t`; el parámetro de una λ no
  es una aparición;
- `libres`, el conjunto de las variables libres de `t`;
- `ligadas`, el conjunto de las variables de `t` que tienen alguna aparición ligada;
- `libre-y-ligada`, la lista de las dos respuestas para `x`: `(libre ligada)`.

```scheme sin-ejecutar
(libre-en? 'y '(λ x (x y)))                    ; ⇒ #t
(ligada-en? 'x '(λ x y))                       ; ⇒ #f
(libres '((λ x (y x)) (λ y (x y))))            ; ⇒ (y x)
(ligadas '((λ x (λ y ((x y) z))) (λ w (w y)))) ; ⇒ (x y w), en algún orden
(libre-y-ligada 'y '((λ x (λ y ((x y) z))) (λ w (w y)))) ; ⇒ (#t #t)
```

Verificar compara `libres` y `ligadas` como conjuntos: el orden no importa. Prueba los términos de
la tabla del ejercicio 6-4-02, variables solas, términos cerrados, parámetros que se tapan, como
$\lambda x.\lambda x.x$, y las tres colecciones de términos del capítulo.

<small>Fuentes: C311-a2-9, C311-a2-10, C311-a2-11, C311-a2-12, C311-a2-16, FRSF-guia1-ej2. Del curso
C311 de la Universidad de Indiana, que pide estas funciones sobre los términos como listas, y que
para la última devuelve dos valores; aquí, una lista. Lo que el ejercicio 2 de la Guía 1 de la
cátedra hace a mano.</small>
:::

[Solución del ejercicio 9-2-01](./soluciones-9-2.md#ejercicio-9-2-01)

::: haskell
En Haskell y en ML, un término es un **tipo de datos** con un constructor por clase de término, y
cada caso de la definición de las libres es una ecuación, elegida por coincidencia de patrones. Los
nombres son cadenas, y `union` es la de la biblioteca `Data.List`, que se importa con
`import Data.List (union)`:

```haskell
data Termino = Var String | Abs String Termino | Apl Termino Termino

libres :: Termino -> [String]
libres (Var x)   = [x]
libres (Abs x m) = filter (/= x) (libres m)
libres (Apl m n) = libres m `union` libres n

noDeclaradas :: [String] -> Termino -> [String]
noDeclaradas declaradas (Var x)
  | x `elem` declaradas = []
  | otherwise           = [x]
noDeclaradas declaradas (Abs x m) = noDeclaradas (x : declaradas) m
noDeclaradas declaradas (Apl m n) = noDeclaradas declaradas m ++ noDeclaradas declaradas n
```

En ML, el tipo es `datatype termino = Var of string | Abs of string * termino | Apl of termino *
termino`, y las ecuaciones se separan con `|`. Las etapas siguientes del reductor (la sustitución,
el paso β) también son pocas ecuaciones así, una por constructor.

El tipo hace imposible un término mal formado: `Abs` lleva siempre un nombre y un cuerpo, y una
abstracción sin cuerpo no se puede escribir. En Scheme, `(λ x)` es una lista como cualquier otra,
y lo que la descarta es `termino?`, del ejercicio 6-4-06, o el lector de la sección 9.1. Por eso las
funciones de esta etapa suponen que reciben términos: con `(λ x)`, terminan en un error.
:::

## Lo que viene

La práctica cuenta las apariciones libres y ligadas de cada variable, la tabla que pide el ejercicio
2 de los parciales; rehace la etapa sobre la representación etiquetada del ejercicio 6-4-07, para
ver que solo cambia la interfaz; y busca los términos cerrados de una tabla de combinadores.

La sección 9.3 usa `libres` para sustituir sin capturar: la regla 6 de la cátedra renombra el
parámetro de una λ cuando está libre en lo que entra, y el nombre nuevo tiene que ser uno que no esté
libre en ninguna de las dos partes.

Ejercicios de esta sección: [Práctica 9.2](./practica-9-2.md).
