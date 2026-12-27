---
prev:
  text: "5.2 Abstracción funcional"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-2
next:
  text: "5.4 Filtrar"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-4
---

# 5.3 Secciones y currificación

Las secciones 5.1 y 5.2 pasaron funciones como argumento. Esta sección mira el otro lado: funciones
que **devuelven** funciones. Ya aparecieron algunas. `sumador`, en la sección 1.7, recibe un número
y devuelve el procedimiento que lo suma; `derivada`, en la 5.1, recibe una función y devuelve otra;
`al-menos-temas`, en el ejercicio 5-1-08, recibe una cantidad y devuelve una pregunta sobre
materias. Fueron casos sueltos. Aquí se convierten en tres herramientas: la **fábrica** de
procedimientos, la **sección**, que fija uno de los dos argumentos de una función, y la
**currificación**, que reparte los argumentos de una función en llamadas de a uno.

Con esas herramientas, muchas de las `lambda` que se escribían en el lugar se arman sin escribirlas,
y una función general, como un ordenamiento, se ajusta a cada caso con un argumento: el orden con
que se compara.

::: actividad Antes de empezar
En la sección 5.2 se escribió `(map (lambda (x) (+ x 1/2)) medidas)`. ¿Qué cambia entre esa
`lambda` y las de sumar 1, sumar 10 o sumar 100? Escribir en un papel una función que reciba el
número que se suma y **devuelva** la `lambda`. ¿Cuántos argumentos tiene? ¿Qué tipo de valor
devuelve? Hacer lo mismo con `(lambda (x) (* 2 x))`: ¿se parece la nueva función a la anterior?
:::

## Fábricas de procedimientos

Una **fábrica de procedimientos** es una función que recibe datos y devuelve un procedimiento armado
con ellos. Cada llamada arma uno nuevo, que guarda los datos con que se lo armó. La sección 1.7 lo
llamó **clausura**: el procedimiento junto con las ligaduras de sus variables libres.

::: ejemplo 5-3-fabricas multiplicadores, dobladores y fábricas de predicados
<small>Fuentes: CA-ej-fabrica-de-multiplicadores, TSPL-2.6-ej4, PY-sp23-lab11.make-adder, PRE-3.3a,
UA-T2-5.5, TLS-eq?-c.</small>
:::

- **`multiplicador`**, del ejemplo 1-7-sumador, recibe `k` y devuelve `(lambda (x) (* k x))`. Su
  firma lo dice: `numero -> (numero -> numero)`, un número da una función de números en números.
  `doble` y `triple` son dos de esas funciones, cada una con su `k`.
- **La sustitución paso a paso.** `((multiplicador 3) 7)` tiene una llamada como operador. Se
  evalúa primero, como cualquier operador, y el modelo de sustitución de la sección 2.6 la resuelve:

  | Expresión | Qué pasó |
  |---|---|
  | `((multiplicador 3) 7)` | la expresión de partida |
  | `((lambda (x) (* 3 x)) 7)` | el cuerpo de `multiplicador`, con `k` reemplazada por 3: una `lambda` |
  | `(* 3 7)` | la `lambda` aplicada a 7: `x` reemplazada por 7 |
  | `21` | el valor |

  La segunda fila es el procedimiento fabricado. No hace ninguna cuenta: espera su argumento.
- **Lo fabricado no necesita nombre.** `(map (multiplicador 10) '(1 2 3))` pasa a `map` el
  procedimiento que multiplica por 10 sin bautizarlo. Es lo que hacía `multiplicados-por` en la
  sección 5.2 con una `lambda` escrita en el lugar; la fábrica la escribe una sola vez.
- **Una fábrica que recibe una función.** `doblador`, de *The Scheme Programming Language*, recibe
  una función de dos argumentos y devuelve la de uno que le pasa el mismo valor dos veces. Con
  `cons` arma el par de un valor consigo mismo; con `list`, la lista; con `+`, el doble; con `*`, el
  cuadrado. `par-doble` y `lista-doble` conservan cada una su `f`, como `doble` y `triple` su `k`.
- **Fábricas de predicados.** `mayor-que` recibe `n` y devuelve la pregunta «¿es mayor que `n`?».
  `igual-a` recibe un valor y devuelve la pregunta «¿es igual a ese valor?». Sus nombres no llevan
  `?` porque no son predicados: devuelven uno. `(map (igual-a 'sal) …)` marca dónde está la sal en
  una lista de condimentos.
- **Los argumentos de a uno.** `((igual-a 'sal) 'ajo)` da lo mismo que `(equal? 'sal 'ajo)`, con
  los dos argumentos entregados en dos llamadas: primero uno, después el otro. *The Little Schemer*
  le pone nombre a esa transformación: `igual-a` es `equal?` **currificado**. La palabra vuelve más
  abajo.

Para probar una variante: escribir `restador`, que recibe `n` y devuelve el procedimiento que le
resta `n` a su argumento, y comparar `((restador 3) 10)` con `(- 3 10)`; escribir `menor-que` y usar
`(map (menor-que 0) …)` para marcar los negativos de una lista.

## Secciones: fijar un argumento

Muchas de las `lambda` que se pasan a `map` llaman a una función de dos argumentos con uno de ellos
fijo: `(lambda (x) (+ 1 x))`, `(lambda (x) (* 2 x))`, `(lambda (l) (cons 0 l))`. MacLennan llama a
esas funciones **secciones** del operador, y les da una notación propia: si $\oplus$ es un operador
de dos argumentos, $[x \oplus]$ es la función $y \mapsto x \oplus y$, que fija el de la izquierda, y
$[\oplus y]$ es $x \mapsto x \oplus y$, que fija el de la derecha. Así $[1 +]$ es el sucesor,
$[2 \times]$ es el doble y $[/ 2]$ es la mitad.

Scheme no tiene esa notación, pero se puede escribir una función para cada lado.

::: ejemplo 5-3-secciones seccion-izquierda y seccion-derecha
<small>Fuentes: ML-6-ej3, DP-2.2-2, DP-ej-lambda.</small>
:::

- **Dos fábricas.** `seccion-izquierda` recibe la operación y el primer argumento, y devuelve la
  función que espera el segundo. `seccion-derecha` recibe la operación y el segundo, y devuelve la
  que espera el primero. Sus firmas lo muestran: `(a b -> c) a -> (b -> c)` y
  `(a b -> c) b -> (a -> c)`. La operación va primero, como en todas las funciones del capítulo que
  reciben una función.
- **Las tres `lambda` del principio** salen de `seccion-izquierda` con `+` y 1, con `*` y 2, y con
  `cons` y 0. `sucesores`, de la sección 3.5, queda en una línea y sin `lambda`:
  `(map (seccion-izquierda + 1) l)`.
- **El lado importa.** Con `+` o `*` da lo mismo qué argumento se fija, porque las dos operaciones
  son conmutativas. Con `-` y `/`, no: `((seccion-izquierda - 10) 3)` es $10 - 3 = 7$, y
  `((seccion-derecha - 10) 3)` es $3 - 10 = -7$. La regla para no confundirse: el valor fijo queda
  del lado que nombra la función.
- **Una tabla de secciones.** Algunas aparecen tan seguido que conviene reconocerlas:

  | Sección | Notación de MacLennan | Qué calcula |
  |---|---|---|
  | `(seccion-izquierda + 1)` | $[1 +]$ | el siguiente |
  | `(seccion-izquierda - 0)` | $[0 -]$ | el opuesto: $0 - x$ |
  | `(seccion-derecha - 1)` | $[- 1]$ | el anterior |
  | `(seccion-izquierda / 1)` | $[1 /]$ | el recíproco |
  | `(seccion-derecha / 2)` | $[/ 2]$ | la mitad |
  | `(seccion-izquierda = 0)` | $[0 =]$ | ¿es cero? |
  | `(seccion-derecha < 0)` | $[< 0]$ | ¿es negativo? |
  | `(seccion-derecha cons '())` | $[: \mathit{nil}]$ | la lista de un elemento |
  | `(seccion-izquierda cons x)` | $[x :]$ | la lista con `x` adelante |
  | `(seccion-derecha pertenece? c)` | $[\in c]$ | ¿está en el conjunto `c`? |

  Cada fila se justifica con la sustitución: `((seccion-derecha / 2) 9)` es
  `((lambda (x) (/ x 2)) 9)`, que es `(/ 9 2)`, o sea `9/2`.
- **Pertenecer, de los dos lados.** `pertenece?`, de la sección 3.2, recibe un elemento y una
  lista. Con la lista fija a la derecha, `(seccion-derecha pertenece? '(a e i o u))` pregunta si
  cada letra es una vocal; con el elemento fijo a la izquierda, `(seccion-izquierda pertenece? 'a)`
  pregunta si cada conjunto tiene una `a`. La misma función da dos preguntas distintas.
- **Cuándo no alcanza.** Una sección fija un argumento de una función de **dos**. Si la variable
  aparece dos veces, como en `(lambda (x) (cons x x))`, o fija dos argumentos de una función de tres,
  como `(lambda (t) (valor-de 'mate t 'no-hay))` en el ejercicio 5-2-05, la `lambda` sigue siendo
  necesaria. El primer caso lo resuelve `doblador`.

Para probar una variante: con `seccion-derecha` y `expt`, calcular los cuadrados de una lista; con
`seccion-izquierda` y `expt`, las potencias de 2. ¿Cuál de las dos es la función «elevar al
cuadrado»?

## Currificar

Una función de dos argumentos los recibe juntos: `(suma 2 3)`. Hay otra manera de pasarle dos
datos a una función: darle el primero y que devuelva una función que espera el segundo. Es lo que
hacen `sumador` y `multiplicador`. Esa manera se llama **currificación**, por el lógico Haskell
Curry, aunque la idea es de Moses Schönfinkel.

::: ejemplo 5-3-currificar la suma currificada, currificar y la aplicación parcial
<small>Fuentes: ML-6-ej4, FRC-U4-c, FRBA-M6, MK-AP-1..13, DP-ej-currificar-y-tipos, DP-Q2.1-5,
DP-ej-aplicar-a-lista, MIC-ej-curry, MIC-ej-aplicacion-parcial.</small>
:::

- **Dos firmas para la misma suma.** `suma` tiene la firma `numero numero -> numero`; `suma-c`, la
  versión currificada, `numero -> (numero -> numero)`. Las dos dan 5 con 2 y 3, pero se llaman
  distinto: `(suma 2 3)` y `((suma-c 2) 3)`. `(suma-c 2 3)` es un error, porque `suma-c` recibe un
  solo argumento.
- **La aplicación parcial.** `(suma-c 10)` no es un error ni un número: es la función que suma 10, y
  se le puede pasar a `map`. Darle a una función currificada menos argumentos que todos es
  **aplicarla parcialmente**. `empieza-con`, que recibe un prefijo y devuelve la pregunta «¿la cadena
  empieza con ese prefijo?», se usa así: `(map (empieza-con "con") palabras)`. Con `filtrar`, de la
  sección 5.4, la misma pregunta sirve para quedarse con las palabras que empiezan con el prefijo.
- **`currificar`** hace la transformación para cualquier función de dos argumentos. Son dos `lambda`,
  una dentro de la otra: la de afuera recibe `x` y devuelve la de adentro, que recibe `y` y solo
  entonces llama a `f`. Su firma, `(a b -> c) -> (a -> (b -> c))`, recibe una función y devuelve
  otra, como `dos-veces`.
- **Partes de funciones conocidas.** `((currificar expt) 2)` es la función $n \mapsto 2^n$;
  `((currificar list-ref) '(cero uno dos tres))` es la función que da la palabra de cada posición. En los dos casos el
  argumento que se fija es el primero: `((currificar f) x)` es la sección izquierda
  `(seccion-izquierda f x)`. Para fijar el segundo, `currificar` no alcanza: hace falta una `lambda`
  o una sección derecha.
- **Una lista de funciones.** `(map (currificar +) '(1 10 100))` aplica la suma currificada a cada
  número y da tres funciones, cada una esperando su segundo argumento, como la lista de estrategias
  de la sección 5.1. Aplicadas a 5, dan `(6 15 105)`.

**¿Conviene currificar todo?** Algunos lenguajes funcionales, como Haskell y Miranda, lo hacen:
toda función de varios argumentos los recibe de a uno, y la aplicación parcial no pide nada más. En
ML conviven las dos maneras, como muestra el recuadro del final. MacLennan señala el precio.
Currificar fija bien el **primer** argumento, pero no los otros: para fijar el segundo hace falta
otro recurso. Una función que devuelve funciones puede ser más lenta que una de primer orden en
algunas implementaciones. Y los argumentos juntos, como una lista o una tupla, se pueden manipular
como un dato, lo que se pierde al repartirlos. Scheme elige no currificar: las funciones reciben sus
argumentos juntos, y quien quiere la versión currificada la pide con `currificar` o la escribe.

Para probar una variante: currificar `cons` y aplicarlo a `'x` y después a cada lista de una lista
de listas; escribir `suma-c3`, la suma de tres números recibidos de a uno, y calcular
`(((suma-c3 1) 2) 3)`.

## Una condición y una operación

La cátedra usa un ejemplo, `aplicaSi`, que junta las dos ideas de la sección: recibe funciones y
devuelve una función. Dada una condición y una operación, devuelve la función que recorre una lista
y aplica la operación a los elementos que cumplen la condición. Los demás quedan como estaban.

::: ejemplo 5-3-aplica-si aplicada-si, la función que transforma los que cumplen
<small>Fuentes: FRSF-fos-aplicaSi, DP-ej-operacion-entre-coordenadas, DP-ej-factorial-con-hasta.</small>
:::

- **El nombre por el resultado.** El de la cátedra es un verbo; el del curso, `aplicada-si`, nombra lo
  que devuelve: la operación aplicada si se cumple la condición. Su firma es
  `(a -> booleano) (a -> a) -> ((lista-de a) -> (lista-de a))`: dos funciones dan una función de
  listas en listas.
- **Quién recorre.** `aplicada-si` no recorre nada. Define adentro la función `aplicada`, que recorre
  la lista con la recursión de siempre y ve `p` y `f` porque está escrita adentro, y la devuelve. La
  versión de la cátedra, en lugar de una función interna, se llama de nuevo con la misma condición y
  la misma operación en cada paso: `((aplica-si condic operac) (cdr l))`. Da lo mismo, pero arma un
  procedimiento nuevo por cada elemento.
- **Tres usos.** Con `negative?` y `-`, el valor absoluto de cada número: los negativos cambian de
  signo y los demás quedan. Con una `lambda` que pregunta por el precio y otra que descuenta el 10 %,
  `con-descuento`, que rebaja los precios de más de 1000 y no los otros. Con símbolos: los lunes pasan
  a ser feriado.
- **Es un `map`.** Cada elemento se decide solo, sin mirar a los demás, así que la segunda versión
  usa `map` con una `lambda` que pregunta: si cumple, `(f x)`; si no, `x`. La recursión desaparece.

Para probar una variante: con `aplicada-si`, redondear hacia arriba las notas de 3 (las que valen
exactamente 3 pasan a 4) de una lista de notas; escribir `aplicada-si-no`, que aplica la operación a
los que **no** cumplen la condición, usando `aplicada-si`.

La cátedra propone otro ejercicio con la misma forma: una base de personas y una función que, en
lugar de recorrer la base cada vez con una actividad distinta, recibe la base y devuelve la búsqueda.

::: ejercicio 5-3-01 quienes-hacen, la búsqueda que se devuelve
★ **(2)** Una persona es un registro `(persona nombre actividades)`, con el nombre como cadena y
las actividades como lista de símbolos; una base es una lista de personas. El bloque trae la barrera
y una base, `personas`. **A.** Escribir `quienes-hacen`, que recibe una base y devuelve una función
de un argumento: dada una actividad, da los nombres de las personas de la base que la hacen, en el
orden de la base. **B.** Escribir `pintores`, los nombres de quienes hacen pintura en una base, en
una línea, con `quienes-hacen`. Verificar prueba `quienes-hacen` con dos bases y varias actividades,
y aplica una misma función devuelta a dos actividades.

<small>Fuentes: FRSF-varios-ej2, FRSF-rkt03-P1, DP-ej-map-sobre-pares.</small>
:::

[Solución del ejercicio 5-3-01](./soluciones-5-3.md#ejercicio-5-3-01)

## Ordenar con un comparador

La sección 3.6 ordenó listas de números por inserción y por mezcla, y el ejercicio 3-6-25 copió el
ordenamiento por inserción cuatro veces: de mayor a menor, cadenas y listas por su largo, y cadenas
en orden alfabético. Solo cambiaba la comparación. Por la receta de abstracción, la comparación pasa a ser un parámetro: una
función de dos argumentos que dice si el primero va antes que el segundo. Se la llama
**comparador**.

::: ejemplo 5-3-ordenar-con-comparador la mezcla con el orden como argumento, y sort
<small>Fuentes: TSPL-12.2-ej1.</small>
:::

- **`mezcla-segun`** es la `mezcla` de la sección 3.6 con el comparador `menor?` como primer
  argumento, pasado sin cambios en cada llamada recursiva. Con `<` mezcla de menor a mayor; con `>`,
  dos listas ordenadas de mayor a menor; con `string<?`, cadenas en orden alfabético.
- **Un orden estricto.** `menor?` responde `#t` solo si el primero va **antes** que el segundo, como
  `<`, y no si son iguales, como `<=`. Por eso la mezcla pregunta si el de `b` es menor que el de
  `a`: si son iguales, la respuesta es `#f` y pasa primero el de `a`.
- **`ordenada-por-mezcla-segun`** parte la lista en su **primera** y su **segunda** mitad, con
  `primeros` y `sin-los-primeros` de la sección 3.3, ordena cada una y las mezcla. La de la sección
  3.6 repartía los elementos de las posiciones impares y pares; esta los deja en el orden en que
  venían, y la mezcla deja primero a los de la primera mitad cuando empatan. Así, dos elementos que
  el comparador considera iguales quedan en el orden en que estaban. Un ordenamiento con esa
  propiedad se llama **estable**.
- **Comparadores hechos en el lugar.** Con `(lambda (a b) (< (string-length a) (string-length b)))`
  se ordenan cadenas por su largo, y `"pera"`, `"higo"` y `"kiwi"`, que tienen cuatro letras,
  quedan en el orden en que venían. Con `(lambda (p q) (> (cdr p) (cdr q)))` se ordenan pares
  `(nombre . nota)` de la nota más alta a la más baja; `ana` y `eva`, con 7, también conservan su
  orden.
- **`sort`**, de la biblioteca del curso (sección 1.9), es también un ordenamiento por mezcla
  estable, con los argumentos al revés: `(sort lista menor?)`. Da lo mismo que
  `ordenada-por-mezcla-segun` en todos los casos del ejemplo.
- **Un ordenador.** Con el comparador fijo, `sort` es una función de un argumento: la sección
  derecha `(seccion-derecha sort string<?)` es `en-orden-alfabetico`, el del ejercicio 3-6-25, y
  `(map (seccion-derecha sort <) listas)` ordena cada lista de una lista de listas.

Para probar una variante: ordenar con `sort` una lista de pares `(nombre . nota)` por nombre, con
`string<?` sobre los `car`; ordenar una lista de números por su valor absoluto, y ver dónde quedan
`3` y `-3` si vienen en ese orden y en el inverso.

El problema 28 de L-99 ordena listas por su largo y por algo menos obvio: cuántas otras listas tienen
el mismo largo.

::: ejercicio 5-3-02 Ordenar listas por longitud
★ **(2)** Con `sort` de la biblioteca y un comparador escrito con `lambda`: **A.** Escribir
`ordenada-por-largo`, que ordena una lista de listas de la más corta a la más larga. **B.** Escribir
`ordenada-por-frecuencia-de-largo`, que pone primero las listas cuyo largo es el más raro (el que
menos listas tienen) y al final las del largo más común: en
`((a b) (c) (d e) (f g h) (i j))`, los largos 1 y 3 aparecen una vez y el 2, tres veces, así que el
resultado es `((c) (f g h) (a b) (d e) (i j))`. Las listas empatadas quedan en el orden en que
venían, porque `sort` es estable. Verificar compara con resultados que dependen de esa estabilidad.

<small>Fuentes: L99-P28 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 5-3-02](./soluciones-5-3.md#ejercicio-5-3-02)

::: haskell
En Haskell **toda** función está currificada. La firma de la suma tiene dos flechas, y se lee
agrupando a la derecha: `Int -> (Int -> Int)`, un entero da una función. Por eso la firma de `map`
tiene una flecha más que la de `mapeo`, como se vio en la sección 5.1: `map f` es una función que
espera la lista.

```haskell
suma :: Int -> Int -> Int
suma x y = x + y

suma 2 3                    -- 5
map (suma 10) [1, 2, 3]     -- [11,12,13]: aplicación parcial

map (1 +) [4, 0, 9]         -- [5,1,10]: la sección [1 +]
map (2 *) [4, 0, 9]         -- [8,0,18]
map (`div` 2) [6, 8, 3]     -- [3,4,1]: la mitad entera, [/ 2]
map (0 :) [[1, 2], [], [5]] -- [[0,1,2],[0],[0,5]]

sumaPar :: (Int, Int) -> Int
sumaPar (x, y) = x + y      -- un solo argumento: una tupla

curry sumaPar 2 3           -- 5
uncurry suma (2, 3)         -- 5
sortBy (comparing length) [[1, 2], [3], []]   -- [[],[3],[1,2]]
```

Las secciones van entre paréntesis: `(+ 1)` y `(1 +)` son las dos secciones de la suma, y la del
ejercicio 5-2-18, `(x :)`, es la que pone `x` adelante. Una excepción: `(- 1)` es el número −1, no
una sección, y la función que resta 1 se escribe `subtract 1`. Para pasar de una función sobre
tuplas a una currificada están `curry` y `uncurry`; `flip` intercambia los argumentos.

En ML las dos maneras conviven, y el tipo las distingue:

```ocaml
let suma x y = x + y          (* int -> int -> int: currificada *)
let suma_par (x, y) = x + y   (* int * int -> int: sobre una tupla *)
let mas_diez = suma 10        (* int -> int *)
```

En ML estándar la currificada también se escribe `fn x => fn y => x + y`, dos funciones de un
argumento, una dentro de la otra, como `currificar`.
:::

## Lo que viene

La práctica empieza con tablas: predecir el valor de fábricas y de funciones currificadas, escribir
secciones, y rehacer con secciones las `lambda` del ejercicio 5-2-05. Sigue con fábricas de todo tipo:
de predicados, de transformaciones, de selectores, de conversores y de versiones seguras, una fábrica
de fábricas, y verificadores de números que se comprueban solos, como los códigos de barras.
Después, ordenar con comparadores: comprobar si una lista está ordenada, ordenar por inserción y por
cualquier criterio, mezclar cotizaciones y un ordenamiento rápido. Termina con `currificar`,
`descurrificar` y `voltear`, la currificación de funciones de n argumentos, y estrategias del dilema
del prisionero fabricadas a partir de un número.

La sección 5.4 escribe `filtrar`, la función de la que `aplicada-si` es pariente: en lugar de
transformar los elementos que cumplen una condición, se queda solo con ellos. Las fábricas de
predicados de esta sección son sus argumentos naturales.

Ejercicios de esta sección: [Práctica 5.3](./practica-5-3.md).
