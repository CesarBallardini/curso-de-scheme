---
prev:
  text: "Capítulo 5 — Funciones de orden superior"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/
next:
  text: "5.2 Abstracción funcional"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-2
---

# 5.1 Funciones como valores

Un número se puede guardar con un nombre, pasar a una función, recibir como resultado y meter en
una lista. Nadie lo piensa dos veces: para eso están los valores. Desde el capítulo 1, un
procedimiento también es un valor. La sección 1.5 pasó `+` y `cons` como argumentos, y guardó
operaciones en una lista; la sección 1.7 escribió `sumador`, que devuelve un procedimiento; la 1.8
usó `map`, que recibe uno. Fueron casos sueltos. Esta sección los convierte en una manera de
programar.

La pregunta que guía el capítulo viene de los capítulos 3 y 4: cuando dos funciones se parecen
mucho, ¿se puede escribir una sola? La respuesta es que sí, si lo que las distingue es una función
y se la puede pasar como argumento. Esta sección escribe la primera de esas funciones, `mapeo`, a
partir de tres transformaciones de la sección 3.5. Antes muestra todo lo que se puede hacer con un
procedimiento; después, funciones que **devuelven** funciones, y por último un juego en el que cada
jugador es una función.

::: actividad Antes de empezar
Hacer una lista de todo lo que un programa de los capítulos anteriores hizo alguna vez con el número
`7`: ponerle un nombre, sumarlo, pasarlo como argumento, devolverlo, compararlo con otro, guardarlo
en una lista, en un registro… Después, para cada cosa de la lista, decidir si se puede hacer con el
procedimiento `abs`. ¿Hay alguna que no?
:::

## Un procedimiento es un valor

Casi todo lo de la lista se puede hacer con `abs`. Lo que no se puede es hacer cuentas con él: no hay
`(+ abs 1)`. Pero tampoco se puede hacer `(+ "siete" 1)`, y una cadena es un valor como cualquiera:
cada clase de valor tiene sus operaciones. La operación propia de un procedimiento es **aplicarlo**.

La cátedra lo dice así: una **función de orden superior** es una función que recibe una o más
funciones como argumentos, o que devuelve una función como resultado. Una función que solo recibe y
devuelve números, listas o símbolos es **de primer orden**: todas las de los capítulos 2 a 4 lo
fueron. Que se pueda escribir una función de orden superior depende de que las funciones sean
valores **de primera clase**: que tengan los mismos derechos que un número.

::: ejemplo 5-1-funciones-como-datos un procedimiento se nombra, se pasa, se devuelve y se guarda
<small>Fuentes: FRSF-fos2026-definicion, FRSF-fos-listaf, UA-T2-5.1/5.3, 61A-L2.1, V-2A,
MK-AP-1..13, DP-Q2.1-6, DP-Q6.1-5.</small>
:::

- **Un nombre vale un procedimiento.** `(define (cuadrado x) …)` es una manera corta de escribir
  `(define cuadrado (lambda (x) …))`, como mostró la sección 1.5: el nombre `cuadrado` queda ligado
  a un valor, y ese valor es un procedimiento. Escrito solo, el REPL lo muestra como
  `#<procedure>`. `(define al-cuadrado cuadrado)` le da un segundo nombre al mismo valor; no copia
  nada, como `(define otro 7)` no copia el 7.
- **`procedure?`** es el predicado de los procedimientos, como `number?` el de los números.
  `(cuadrado 3)` es 9, que no es un procedimiento; `'cuadrado` es un símbolo, que tampoco lo es.
  `car`, en cambio, sí: las primitivas son procedimientos como los que se definen.
- **Una `lambda` es un procedimiento sin nombre.** `((lambda (x) (+ x 1)) 41)` lo arma y lo aplica en
  el mismo lugar. La sección 5.2 usa mucho las `lambda` sin nombre: sirven para pasar una cuenta
  pequeña sin tener que bautizarla.
- **Una lista de procedimientos.** `(list cuadrado cubo)` evalúa sus argumentos, como toda
  aplicación, y guarda los dos procedimientos: `((car potencias) 4)` saca el primero y lo aplica.
  `'(cuadrado cubo)`, con la cita, no evalúa nada: guarda los **símbolos** `cuadrado` y `cubo`, y
  aplicar un símbolo es un error. Es la misma diferencia que la sección 1.4 mostró con
  `(list + 2 3)` y `'(+ 2 3)`.
- **Un procedimiento como argumento.** `saludo` arma un saludo y recibe, como primer argumento, la
  función que le pone el título al nombre. Cambiar el título no cambia `saludo`: basta con pasarle
  otra función, con nombre (`con-doctora`, `sin-titulo`) o sin él, como la `lambda` de la última
  llamada. `saludo` es de orden superior; `con-doctora` es de primer orden.
- **El menor según una medida.** `menor-segun` recibe una medida y dos valores, y devuelve el que
  tiene la medida menor. Con `abs`, entre −7 y 3 gana 3; con `string-length`, la cadena más corta.
  Con `-`, la medida de 9 es −9, que es menor que −4: el menor según el opuesto es el mayor. Una sola
  función sirve para todas las comparaciones que se puedan medir.
- **`map` y `apply` ya eran de orden superior.** Las dos reciben un procedimiento. `map` puede
  recibir incluso una lista de procedimientos como datos: `(map (lambda (f) (f 3)) potencias)`
  aplica cada uno a 3.
- **`apply` dentro de una recursión.** `suma-de` recibe cualquier cantidad de números, que llegan
  en la lista `numeros` (sección 1.5). Para sumar el resto, tiene que llamarse a sí misma con los
  elementos de `(cdr numeros)` como argumentos sueltos, y eso es lo que hace `apply`.

Para probar una variante: escribir `con-mayusculas`, que convierte el nombre a mayúsculas con
`string->list`, `char-upcase` y `list->string`, y pasarlo a `saludo`; con `menor-segun`, elegir de
dos listas la que tiene menos elementos, y de dos puntos `(x . y)` el más cercano al origen.

## Recibir una función: de `cuadrados` a `mapeo`

La sección 3.5 escribió tres transformaciones de listas de números: `cuadrados`, `mitades` y
`sucesores`. Las tres tienen la misma forma, la plantilla «transformar», y solo cambian en la cuenta
que se le hace al `car`: `(* (car l) (car l))`, `(/ (car l) 2)` o `(+ (car l) 1)`. Esa sección
anunció que este capítulo las convertiría en una sola función.

::: ejemplo 5-1-de-cuadrados-a-map de tres transformaciones a una sola función
<small>Fuentes: ML-6-ej1, L6-ej10, HtDP2e-mp-16.5, CS017-F07-HW5.</small>
:::

- **Lo que cambia.** Si se ponen las tres definiciones una al lado de la otra, todo coincide salvo
  el nombre de la función, que también aparece en la llamada recursiva, y la cuenta. La cuenta es
  una función de un número: `cuadrado`, `mitad` o `sucesor`. El paso decisivo es convertir esa
  función en un **parámetro**, `f`, y aplicarla al `car`: `(f (car l))`.
- **`mapeo`.** La función general se llama `mapeo`, el nombre que usa la cátedra: es «el mapeo de
  `f` sobre `l`», nombrado por lo que devuelve. La recursión es la de las tres, con `f` en lugar de la
  cuenta, y la llamada recursiva le pasa `f` sin cambios: `(mapeo f (cdr l))`. La sección 1.8
  escribió la misma función con el nombre `mapear`; desde aquí se llama `mapeo`.
- **La traza.** Con la sustitución de la sección 2.6, `(mapeo cuadrado '(2 5 3))` da
  `(cons (cuadrado 2) (mapeo cuadrado '(5 3)))`, después
  `(cons 4 (cons (cuadrado 5) (mapeo cuadrado '(3))))`, y así hasta la lista vacía. Es la traza de
  `cuadrados` de la sección 2.6, con `(cuadrado 2)` en el lugar donde estaba `(* 2 2)`.
- **Las tres, en una línea.** `(define (cuadrados l) (mapeo cuadrado l))` da lo mismo que la
  recursión de la sección 3.5. Lo que se escribía una vez por transformación ahora está escrito una
  sola vez, y probado una sola vez.
- **Lo que antes pedía otra recursión.** `(mapeo length …)` da el largo de cada lista de una lista de
  listas, que es el `map_length` con el que MacLennan presenta `map`; `(mapeo even? …)` pasa de
  números a booleanos; `corrido-a-la-derecha` mueve un punto, guardado como par `(x . y)`, y
  `mapeo` mueve todos los de una lista.
- **Las leyes de la sección 3.5.** El largo no cambia, y transformar una concatenación es concatenar
  las transformadas. Ahora son leyes de `mapeo`, y valen para cualquier `f`, porque la recursión no
  sabe nada de la cuenta.
- **`map`.** El `map` de R5RS, de la sección 1.8, es `mapeo` con una ventaja: acepta varias listas a
  la vez. De aquí en adelante se usa `map` donde haga falta, y `mapeo` cuando interesa ver la
  recursión.

Para probar una variante: escribir `dobles` y `opuestos` en una línea cada una, con `mapeo`; aplicar
`mapeo` a `reverse` sobre una lista de listas, y a `car` sobre una lista de pares.

::: tip Cómo se abstrae una función
1. Escribir dos o tres funciones concretas que se parecen, y comprobarlas.
2. Marcar lo único que cambia entre ellas.
3. Convertir lo que cambia en un parámetro, también en la llamada recursiva.
4. Reescribir las funciones concretas con la general, y comprobar que dan lo mismo que antes.

Es el camino de MacLennan: lo concreto primero, la abstracción después. Una función general que no
sale de dos o tres concretas suele resolver un problema que nadie tiene.
:::

::: ejercicio 5-1-01 mapeo, y una transformación de 3.5 sin recursión
★ **(1)** **A.** Escribir `mapeo`, sin mirar el ejemplo y sin usar `map`. **B.** El ejercicio 3-5-05
escribió `reemplazados`, que cambia cada aparición de `viejo` en una lista por `nuevo`, con una
recursión. Escribirla de nuevo sin que se llame a sí misma: con `mapeo`. Verificar prueba `mapeo`
con varias funciones y `reemplazados` con los casos de aquel ejercicio, pero no puede ver si se usó
`map` en A o una recursión en B.

<small>Fuentes: FRSF-fos-mapeo, FRSF-guia2-ej19, PY-fa22-disc10.map-fn, C311-a1-4, CHI-EJ-2.14,
CA-7.14, MIC-ej-mapcars.</small>
:::

[Solución del ejercicio 5-1-01](./soluciones-5-1.md#ejercicio-5-1-01)

## La firma de una función de orden superior

La firma de `mapeo` es `(a -> b) (lista-de a) -> (lista-de b)`. El primer argumento es una
función, y su tipo se escribe entre paréntesis con la flecha adentro: `(a -> b)` es «un
procedimiento que recibe un `a` y devuelve un `b`», como dice la [notación del curso](/notacion).
Las letras dicen cómo encajan las piezas: los elementos de la lista tienen que ser de la clase que
`f` recibe, y los del resultado son de la clase que `f` devuelve. Con `length`, que es de tipo
`(lista-de c) -> natural`, la lista tiene que ser de listas y el resultado es de naturales.

Declarar el tipo de un argumento que es una función es lo que más ayuda a usar bien una función de
orden superior: dice qué hay que pasarle y qué recibe esa función de vuelta. `(mapeo length '(1 2))`
no cumple la firma, porque 1 no es una lista, y falla adentro de `length`, lejos de donde está el
error. Algunas firmas de la sección:

| Función | Firma |
|---|---|
| `saludo` | `(cadena -> cadena) cadena -> cadena` |
| `menor-segun` | `(a -> numero) a a -> a` |
| `mapeo` | `(a -> b) (lista-de a) -> (lista-de b)` |
| `dos-veces` | `(a -> a) -> (a -> a)` |
| `derivada` | `(numero -> numero) -> (numero -> numero)` |

Las dos últimas tienen una flecha en el resultado: **devuelven** una función.

## Devolver una función: `dos-veces`

`sumador`, de la sección 1.7, recibe un número y devuelve un procedimiento. `dos-veces` recibe un
procedimiento y devuelve otro: el que aplica el que recibió dos veces seguidas.

::: ejemplo 5-1-dos-veces una función que recibe una función y devuelve otra
<small>Fuentes: FRSF-clase2411-dos-veces, FRC-U4-a, L6-ej21.</small>
:::

- **El resultado es una `lambda`.** El cuerpo de `dos-veces` es `(lambda (x) (f (f x)))`. Evaluar
  `(dos-veces sucesor)` no suma nada: arma un procedimiento nuevo que recuerda que `f` es `sucesor`,
  como `sumador` recordaba su `n`. Por eso el REPL responde `#<procedure>`, y hace falta un segundo
  par de paréntesis, `((dos-veces sucesor) 5)`, para aplicarlo.
- **Para cualquier `f` de un argumento.** Con `cuadrado`, `(cuadrado (cuadrado 3))` es 81; con
  `cdr`, quita dos elementos. La firma `(a -> a) -> (a -> a)` exige que `f` devuelva algo de la
  misma clase que recibe, porque su resultado vuelve a entrar en ella.
- **El resultado tiene nombre.** `(define mas-dos (dos-veces sucesor))` nombra el procedimiento que
  devuelve `dos-veces`, y se lo pasa a `map` como a cualquier otro.
- **`dos-veces` de sí misma.** `dos-veces` es una función que recibe y devuelve funciones de un
  argumento, así que ella misma es de clase `(a -> a)`, con `a` igual a «función de un argumento», y
  se le puede pasar. `cuatro-veces` es `(dos-veces dos-veces)`.

La traza de `((cuatro-veces sucesor) 0)`, por sustitución, muestra por qué son cuatro. En cada paso
se reemplaza una llamada por el cuerpo de la función con sus argumentos:

| Expresión | Por qué |
|---|---|
| `(((dos-veces dos-veces) sucesor) 0)` | `cuatro-veces` es `(dos-veces dos-veces)` |
| `(((lambda (x) (dos-veces (dos-veces x))) sucesor) 0)` | el cuerpo de `dos-veces`, con `f` igual a `dos-veces` |
| `((dos-veces (dos-veces sucesor)) 0)` | se aplica la `lambda` a `sucesor` |
| `((dos-veces mas-dos) 0)` | `(dos-veces sucesor)` es la función que suma 2, `mas-dos` |
| `(mas-dos (mas-dos 0))` | el cuerpo de `dos-veces`, con `f` igual a `mas-dos` |
| `(mas-dos 2)` | |
| `4` | |

`cuatro-veces` aplica `dos-veces` dos veces: a `sucesor` le aplica `dos-veces`, y al resultado le
aplica `dos-veces` otra vez. Con `cuadrado`, eleva cuatro veces al cuadrado: $2^{2^4} = 65536$. Un
nivel más, `(dos-veces cuatro-veces)`, aplica `cuatro-veces` a lo que devuelve `cuatro-veces`:
$4 \cdot 4 = 16$ veces.

Para probar una variante: predecir `(((dos-veces dos-veces) dos-veces) sucesor)` aplicado a 0, y
comprobarlo; escribir `tres-veces` y averiguar cuántas veces aplica `(tres-veces tres-veces)`.

## La derivada, una función que devuelve otra

En matemática, la derivada transforma una función en otra: la de $x^2$ es $2x$, la de $x^3$ es
$3x^2$. Una aproximación numérica de la derivada de $f$ en $x$ es la pendiente de la recta que pasa
por dos puntos muy cercanos del gráfico:

$$
f'(x) \approx \frac{f(x + dx) - f(x)}{dx}
$$

Con funciones como valores, esa transformación se escribe tal cual: `derivada` recibe $f$ y
devuelve la función $f'$.

::: ejemplo 5-1-derivada la derivada numérica, una función que devuelve otra
<small>Fuentes: L6-ej9, SICP-ej-derivada-devuelta.</small>
:::

- **Recibe una función y devuelve otra.** `(derivada cuadrado)` no es un número: es la función que,
  dado `x`, calcula la pendiente cerca de `x`. Su firma es `(numero -> numero) -> (numero ->
  numero)`, como la de `dos-veces` con números.
- **Una aproximación.** `dx` es 0.00001, un número inexacto, y los resultados son inexactos:
  10.000009999444615 en lugar de 10, 75.00014999664018 en lugar de 75. Achicar `dx` mejora la
  aproximación hasta un punto; después la resta de dos números casi iguales pierde cifras, y el
  error vuelve a crecer.
- **Con nombre o sin él.** `pendiente-del-cubo` nombra la derivada del cubo; la derivada de
  `(lambda (x) (* 3 x))` se pide sin nombrar la función, y da 3 en todas partes, salvo por el error.
- **La derivada de la derivada.** Como el resultado es otra vez una función de números, se le puede
  aplicar `derivada`: `(derivada (derivada cubo))` es la segunda derivada, $6x$, que en 5 vale 30. El
  error es mayor, 0.00025, porque cada nivel aproxima sobre una aproximación.

`derivada` vuelve en la sección 5.8, donde el método de Newton la usa para encontrar ceros de
funciones.

Para probar una variante: cambiar `dx` por un racional exacto, `1/1000`, y ver qué devuelve
`((derivada cuadrado) 5)`; comparar `((derivada cuadrado) 5)` con `(* 2 5)` para varios valores de
`dx`.

::: predecir 5-1-02 Predecir con funciones como valores
★ **(1)** El bloque define `cuadrado` y `dos-veces`. Predecir el valor de cada expresión. Si el valor
es un procedimiento, la respuesta es la palabra `procedimiento`; si da un error, `error`.

<small>Fuentes: UA06-C2-E1, CS3-sp94-mt2-P1, CS3-fa00-f-P1b, CS3-fa00-f-P1c, 61A-MT1-1.P1a-2,
CS3-sp01-f-P1f, CHI-EJ-1.3.</small>
:::

[Solución del ejercicio 5-1-02](./soluciones-5-1.md#ejercicio-5-1-02)

## Estrategias como funciones

La sección 4.1 empezó con un juego de dos montones de fichas: en cada turno se sacan una o más
fichas de un montón, y gana quien saca la última. Allí importaba cómo guardar el estado. Aquí importa
cómo **juega** cada jugador. Una manera de jugar es una **estrategia**: una regla que, mirando el
estado, elige una jugada. Es decir, una función del estado a la jugada.

::: ejemplo 5-1-estrategias-de-nim estrategias de juego que se pasan a la partida
<small>Fuentes: CA-ej-nim-estrategia-simple, CA-ej-nim-partida (*Concrete Abstractions*, cap. 6;
versión pura, sin lectura ni escritura).</small>
:::

- **La interfaz de la sección 4.1.** El estado es un par, la tercera representación de
  4-1-estado-de-un-juego, y la jugada es el registro `(jugada fichas monton)` del ejercicio 4-1-20.
  El resto del programa los usa solo a través de su interfaz.
- **Dos estrategias.** `una-del-primero` saca una ficha del primer montón que tiene alguna, y
  `todas-del-mayor` vacía el montón más grande. Las dos tienen la firma `estado -> jugada`, y reciben
  un estado que no está terminado: con los dos montones vacíos no hay jugada posible.
- **La partida recibe las estrategias.** `estados-de-la-partida` recibe el estado y dos estrategias:
  la que juega ahora, `juega`, y la que espera su turno, `espera`. Si el juego terminó, devuelve la
  lista con ese estado. Si no, le pide la jugada a `juega`, calcula el estado siguiente, y se llama
  a sí misma con los papeles cambiados: `espera` pasa a jugar, y `juega` a esperar. Intercambiar los
  dos argumentos en cada llamada es todo lo que hace falta para alternar los turnos.
- **La partida no sabe cómo se juega.** `estados-de-la-partida` no contiene ninguna regla para
  elegir jugadas: las recibe. Agregar otra estrategia no cambia la partida, como agregar otro título
  no cambiaba `saludo`.
- **La ganadora.** Cada jugada agrega un estado a la lista. Si la cantidad de jugadas es impar, la
  última la hizo quien empezó, y gana la primera estrategia; si es par, la segunda. Desde `(3 . 5)`,
  `una-del-primero` empezando contra `todas-del-mayor` pierde en cuatro jugadas; con el orden
  cambiado, `todas-del-mayor` gana en tres.
- **Una lista de estrategias.** Las estrategias se guardan en una lista y se recorren con `map`, como
  cualquier valor: el último `map` del archivo juega cada una contra `una-del-primero`.
- **Nada se modifica.** Después de todas las partidas, `inicio` sigue siendo `(3 . 5)`: cada jugada
  construyó un estado nuevo.

Para probar una variante: escribir `una-del-segundo`, que saca una ficha del segundo montón si
tiene, y jugarla contra las otras dos desde `(3 . 5)` y desde `(4 . 4)`. ¿Hay alguna estrategia que
gane siempre empezando desde `(3 . 5)`? La práctica tiene una.

::: haskell
En Haskell, la firma de una función de orden superior se escribe igual que en el contrato, con la
flecha entre los tipos y paréntesis alrededor del tipo de la función que se recibe:

```haskell
map :: (a -> b) -> [a] -> [b]
map f []       = []
map f (x : xs) = f x : map f xs

dosVeces :: (a -> a) -> (a -> a)
dosVeces f = \x -> f (f x)

potencias :: [Double -> Double]
potencias = [\x -> x * x, \x -> x * x * x]
```

`\x -> …` es la `lambda` de Haskell. La firma de `map` tiene una flecha más que la de `mapeo`, y no
es un error: en Haskell, toda función recibe un argumento por vez, y `map f` es una función que
espera la lista. La sección 5.3 explica esa idea, la **currificación**, en Scheme.

Una lista de Haskell es **homogénea**: todos sus elementos tienen el mismo tipo. `potencias` es una
lista de funciones de `Double` en `Double`, y el compilador rechaza `[(\x -> x * x), length]`,
porque `length` recibe listas. En Scheme, `(list cuadrado length 7)` es una lista válida, y el
error aparece recién cuando se aplica la función equivocada. En OCaml, `List.map` tiene el tipo
`('a -> 'b) -> 'a list -> 'b list`, y `let dos_veces f = fun x -> f (f x)` tiene
`('a -> 'a) -> 'a -> 'a`: la flecha agrupa a la derecha, así que los paréntesis del resultado
sobran.
:::

## Lo que viene

La práctica empieza con preguntas sobre qué es un valor y qué devuelve una expresión con `lambda`,
trazas con funciones como argumento y la firma de funciones de orden superior. Sigue con muchas
conversiones de listas con `map` (de una lista, de dos y de listas de listas), funciones guardadas
en pares y en registros, la operación que corresponde a un símbolo, funciones numéricas que reciben
funciones (el mínimo en un intervalo, la fracción continua, el límite de una sucesión, la búsqueda
binaria en una tabla), y las estrategias del juego: la que gana siempre que puede, las que juegan al
azar con una semilla, y la partida con jugadas leídas de una lista.

La sección 5.2 hace con la abstracción lo que esta sección hizo con `mapeo`, pero con funciones que
se parecen menos: sumatorias, combinaciones, y `map` sobre los hijos de un árbol n-ario, que hace
desaparecer la recursión mutua de la sección 4.4.

Ejercicios de esta sección: [Práctica 5.1](./practica-5-1.md).
