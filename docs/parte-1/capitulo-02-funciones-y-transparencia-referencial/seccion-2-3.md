---
prev:
  text: "2.2 El orden de evaluación no importa"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-2
next:
  text: "2.4 Interfaces manifiestas"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-4
---

# 2.3 Transparencia referencial

La sección 2.2 terminó con una observación: cada paso de una reducción reemplaza una subexpresión
por otra que vale lo mismo, `a` por 4 o `(* 2 4)` por 8, y por eso no cambia el valor de la
expresión entera. Esta sección la convierte en una regla, la misma que se usa en álgebra desde la
escuela: **se pueden reemplazar iguales por iguales**. Si $x = 3$, en $x^2 + x$ se puede escribir 3
en lugar de $x$, y si $a + b = 7$, en $(a + b)(a + b)$ se puede escribir 7 en lugar de cada
paréntesis. Un lenguaje en el que esa regla vale siempre se dice **referencialmente transparente**:
lo único que importa de una expresión es su valor, y cualquier otra expresión con el mismo valor
puede ocupar su lugar. El nombre viene de la filosofía del lenguaje, y Christopher Strachey lo llevó
a la programación en los años sesenta.

La sección muestra la regla en tres ejemplos. En el primero, una subexpresión repetida se calcula
una sola vez, y el árbol de la expresión se vuelve un grafo. En el segundo, dos procedimientos
hechos con la misma llamada resultan intercambiables. En el tercero, un contador que usa `set!`
rompe la regla, y su versión pura la recupera.

::: actividad
En una hoja de cálculo, la celda C1 tiene la fórmula `=A1+B1`, y D1 tiene `=C1*C1`. ¿Cambia el
valor de D1 si su fórmula se reemplaza por `=(A1+B1)*(A1+B1)`? ¿Cuántas sumas hace la hoja en
cada caso? Si C1 tiene ahora `=ALEATORIO()`, que da un número al azar cada vez que se
calcula, ¿se puede seguir reemplazando C1 por su fórmula en la de D1?
:::

## Reemplazar iguales por iguales

Con `a` igual a 3 y `b` igual a 4, `(+ a b)` vale 7, y vale 7 cada vez que aparece, en cualquier
lugar del programa. Por eso se puede reemplazar por 7, o por cualquier otra expresión que valga 7,
sin que cambie el valor de la expresión que la contiene.

::: ejemplo 2-3-iguales-por-iguales reemplazar iguales por iguales
<small>Fuente: ML-1-ej3.</small>
:::

- **Una copia, por su valor.** `(* (+ a b) (+ a b))` vale 49. Si una de las dos copias de `(+ a b)`
  se reemplaza por 7, queda `(* 7 (+ a b))`, que también vale 49; si se reemplazan las dos, queda
  `(* 7 7)`. Es lo que hace cada paso de una reducción, pero aquí no hace falta seguir ningún orden:
  se puede reemplazar cualquier aparición, en cualquier momento.
- **La copia, con un nombre.** El `let` (sección 1.7) calcula `(+ a b)` una vez, liga `s` a su
  valor, y usa `s` en las dos copias. `(let ((s (+ a b))) (* s s))` es la expresión de partida con
  la subexpresión repetida reemplazada por un nombre que vale lo mismo. Con tres apariciones, como
  en `(+ (* (+ a b) (+ a b)) (- (+ a b) 1))`, que vale 55, el `let` ahorra dos sumas.
- **Un nombre por su definición, y al revés.** `cuadrado` es el de la sección 1.5. `(cuadrado 7)` y
  `(* 7 7)` valen lo mismo: aplicar la función es reemplazar la llamada por su cuerpo, con 7 en
  lugar de `x`. El reemplazo vale en los dos sentidos. Donde un programa dice `(* 7 7)` se puede
  escribir `(cuadrado 7)`, y donde dice `(* (+ a b) (+ a b))` se puede escribir
  `(cuadrado (+ a b))`: una función nueva es un nombre para una expresión que se repite.
- **Con listas, lo mismo.** `(cdr '(sol luna mar))` vale `(luna mar)` en cualquier lugar, así que
  el `append` de dos copias se puede escribir con un `let` que la calcula una vez.

La regla tiene una condición: **en un contexto fijo**. `(+ a b)` vale 7 mientras `a` y `b` sean los
de este ejemplo; dentro de un `let` que ligue otra `a`, la misma expresión vale otra cosa. Reemplazar
iguales por iguales se puede hacer dentro de un mismo contexto, que en un programa sin asignaciones
no cambia mientras se evalúa la expresión.

Para probar una variante: con `a` igual a 10 y `b` igual a −4, predecir el valor de las tres
expresiones con tres apariciones de `(+ a b)` y comprobarlo; escribir con un `let` la expresión
`(- (* (car '(5 6)) (car '(5 6))) (car '(5 6)))`, y después con `cuadrado`.

### El árbol que se vuelve grafo

La sección 2.2 dibujó una expresión como una red de caños: los valores entran por las hojas, y cada
nodo hace una cuenta con lo que le llega. `(* (+ a b) (+ a b))` es un árbol con dos sumas iguales,
cada una con sus propios caños desde `a` y `b`:

```dot
digraph {
  rankdir=BT
  node [shape=plaintext]
  a1 [label="a"]
  b1 [label="b"]
  a2 [label="a"]
  b2 [label="b"]
  mas1 [label="+"]
  mas2 [label="+"]
  por [label="*"]
  valor [label="49"]
  a1 -> mas1 [label=" 3"]
  b1 -> mas1 [label=" 4"]
  a2 -> mas2 [label=" 3"]
  b2 -> mas2 [label=" 4"]
  mas1 -> por [label=" 7"]
  mas2 -> por [label=" 7"]
  por -> valor
}
```

Las dos máquinas `+` reciben lo mismo y hacen la misma cuenta, así que entregan lo mismo. Una sola
alcanza, con dos caños de salida hacia el `*`:

```dot
digraph {
  rankdir=BT
  node [shape=plaintext]
  a [label="a"]
  b [label="b"]
  mas [label="+"]
  por [label="*"]
  valor [label="49"]
  a -> mas [label=" 3"]
  b -> mas [label=" 4"]
  mas -> por [label=" 7"]
  mas -> por [label=" 7"]
  por -> valor
}
```

El dibujo ya no es un árbol, porque un nodo cuelga de dos lugares a la vez: es un **grafo dirigido
acíclico**. Y es justo el dibujo del `let`: el nodo compartido es `s`. Compartir el nodo es
correcto porque una expresión vale siempre lo mismo en un contexto fijo; no importa cuántas veces
se calcule, ni cuál de las dos copias pida el valor primero.

El grafo resuelve también el problema del orden normal de la sección 2.2. Allí, `(cuadrado (+ 4 5))`
con el operando sin calcular se convertía en `(* (+ 4 5) (+ 4 5))`, que calcula la suma dos veces.
Si las dos copias son el mismo nodo, la primera vez que se pide el valor se calcula, y la segunda se
usa el que ya está. Esa manera de evaluar, que calcula un operando solo cuando hace falta y una sola
vez, es la **evaluación diferida** de la sección 6.2. Los compiladores de lenguajes imperativos hacen
algo parecido, la **eliminación de subexpresiones comunes**, pero solo cuando pueden asegurarse de
que la subexpresión no tiene efectos: en el contador del final de esta sección, compartir el nodo
cambiaría el resultado.

Dos expresiones son **intercambiables** cuando se puede poner una en lugar de la otra en cualquier
programa sin cambiar su resultado. Con la transparencia referencial, alcanza con que valgan lo mismo
en cada contexto. Lo mismo vale para las funciones: dos funciones que dan lo mismo para todo
argumento son intercambiables, aunque calculen de otra manera.

::: ejercicio 2-3-01 El polinomio de Horner
★ **(1)** El polinomio $p(x) = 2x^3 - 3x^2 + 5x - 7$ se puede escribir también como
$((2x - 3)x + 5)x - 7$, la **forma de Horner**, que no calcula ninguna potencia: va multiplicando por
$x$ lo acumulado y sumando el coeficiente siguiente. El bloque tiene `polinomio`, la suma de
potencias. Escribir `polinomio-horner`, la forma de Horner, sin `expt`. Las pruebas comparan sus
valores con números enteros y racionales, y con los de `polinomio`.

<small>Fuentes: CS2500-S23-HW1-3, PLLC-ej-equivalencia-observacional.</small>
:::

[Solución del ejercicio 2-3-01](./soluciones-2-3.md#ejercicio-2-3-01)

## ¿El mismo sumador?

Dos expresiones iguales en el papel, `(sumador 3)` y `(sumador 3)`, dan dos procedimientos. ¿Son el
mismo procedimiento? `sumador` es el de la sección 1.7: recibe `n` y devuelve el procedimiento que
suma `n`.

::: ejemplo 2-3-el-mismo-sumador dos sumadores hechos igual
<small>Fuentes: L22-ej1, L22-ej2.</small>
:::

- **Dos llamadas, dos procedimientos.** `mas-tres` y `otro-mas-tres` se hicieron con la misma
  llamada, `(sumador 3)`, por separado. Aplicados a 10, los dos dan 13.
- **Uno en lugar del otro.** En `(* (mas-tres 4) (otro-mas-tres 5))` se puede poner `mas-tres` en
  lugar de `otro-mas-tres`, o escribir la llamada `(sumador 3)` en lugar de cualquiera de los dos, y
  el valor sigue siendo 56. Lo mismo al componerlos: `(mas-tres (otro-mas-tres 1))` y
  `(otro-mas-tres (mas-tres 1))` valen 7. Para todo lo que se puede hacer con un procedimiento,
  aplicarlo a argumentos, los dos son intercambiables.
- **`eq?` mira otra cosa.** `eq?` (sección 1.2) no aplica los procedimientos: pregunta si son el
  mismo objeto en la memoria. Un procedimiento es el mismo que sí mismo, y `(eq? mas-tres mas-tres)`
  vale `#t`. Entre dos procedimientos hechos por separado, R5RS deja la respuesta sin fijar: cada
  intérprete puede dar `#t` o `#f`. Hoot da `#f`, y DrRacket con `#lang r5rs` también. Un programa
  cuyo resultado dependa de esa pregunta depende de algo que el lenguaje no promete, así que `eq?`
  no sirve para decidir si dos procedimientos son iguales. Saber si dos procedimientos dan lo mismo
  para todo argumento es, en general, un problema que ningún programa puede resolver.

La pregunta tiene dos respuestas, y conviene separarlas. La **igualdad** dice que dos cosas valen
lo mismo; la **identidad**, que son una sola cosa. En un programa sin asignaciones solo importa la
igualdad: dos sumadores que suman lo mismo hacen lo mismo en cualquier lugar, y da igual si son uno
o dos. La identidad empieza a importar cuando las cosas tienen estado. Dos cuentas bancarias abiertas
con 100 pesos cada una son iguales al principio, pero no intercambiables: si se extraen 30 de una,
la otra sigue teniendo 100, y una extracción hecha en una no aparece en la otra. Que dos cuentas
sean «la misma» quiere decir que una extracción en una se ve en la otra, y eso no se puede saber
mirando cuánto tienen. La Parte III construye objetos con estado como esas cuentas; la Parte I
trabaja solo con valores, para los que ser iguales alcanza.

Para probar una variante: definir `doble` y `otro-doble`, uno como `(lambda (x) (* 2 x))` y el otro
como `(lambda (x) (+ x x))`, y comprobar que dan lo mismo en varios argumentos; predecir qué da
`eq?` entre ellos.

## Un contador rompe la regla

Una asignación hace que la misma expresión valga distinto en distintos momentos. El bloque
siguiente es el segundo y último del capítulo escrito en Scheme con `set!` (el primero está en la
sección 2.1), y no se ejecuta. Primero, una variable global `x` que se asigna; después, un
**contador**: una función sin argumentos que, cada vez que se la llama, suma 1 a una variable
global `n` y devuelve el valor nuevo.

::: contraejemplo Un contador con set!
```scheme
(define x 1)
(+ x 1)                      ; vale 2
(set! x 10)
(+ x 1)                      ; vale 11: la misma expresión, otro valor

(define n 0)
(define (contador)
  (set! n (+ n 1))
  n)

(contador)                   ; vale 1
(contador)                   ; vale 2
(contador)                   ; vale 3

; Cada línea siguiente empieza con n en 0.
(+ (contador) (contador))    ; vale 1 + 2 = 3
(* 2 (contador))             ; vale 2 · 1 = 2
(- (contador) (contador))    ; vale -1 o 1, según qué operando se evalúe primero

; La misma, con n escondida en un let: nadie la ve de afuera, pero cambia.
(define contador-oculto
  (let ((n 0))
    (lambda ()
      (set! n (+ n 1))
      n)))
```
:::

- **La misma expresión, otro valor.** `(+ x 1)` vale 2 antes de `(set! x 10)` y 11 después. Para
  saber cuánto vale hay que saber qué asignaciones se hicieron antes: la historia del programa
  forma parte del contexto.
- **Tres llamadas iguales, tres valores.** `(contador)` no recibe argumentos, y sin embargo vale 1,
  después 2, después 3. Ninguna función matemática hace eso. El cuerpo de `contador` tiene dos
  expresiones: la primera, `(set! n (+ n 1))`, está solo por su efecto, y la segunda, `n`, da el
  valor. Es un `begin` escondido: un cuerpo con más de una expresión las evalúa en orden y vale lo
  que vale la última. La Parte I no los usa.
- **$x + x$ ya no es $2x$.** Con `n` en 0, `(+ (contador) (contador))` vale 1 + 2 = 3, y
  `(* 2 (contador))` vale 2 · 1 = 2. Reemplazar iguales por iguales dejó de funcionar: las dos
  llamadas se escriben igual, pero no valen lo mismo, así que no se pueden juntar en una: el grafo
  de más arriba no puede compartir el nodo `(contador)`.
- **$x - x$ ya no es 0.** `(- (contador) (contador))` vale 1 − 2 = −1 si se evalúa primero el
  operando izquierdo, y 2 − 1 = 1 si se evalúa primero el derecho. R5RS no fija el orden, así que
  el valor depende del intérprete: es la seudofunción `siguiente()` de la
  [práctica 2.2](./practica-2-2.md), ahora en Scheme.
- **Escondida, la variable sigue ahí.** `contador-oculto` guarda su `n` dentro de un `let`, así que
  nada fuera de la función la puede leer ni cambiar. Pero las llamadas siguen dando 1, 2, 3: el
  estado ya no se ve, y por eso es más difícil razonar sobre él.
- **El modelo de sustitución deja de servir.** Si se calcula `(contador)` una vez y se reemplazan
  todas sus apariciones por ese valor, como con `(+ a b)`, `(+ (contador) (contador))` daría
  1 + 1 = 2, que no es lo que hace el programa. La sección 2.6 vuelve sobre este límite.

Los nombres de Scheme que terminan en `!`, como `set!`, `set-car!` o `vector-set!`, son por
convención los que modifican algo, así como los que terminan en `?` son predicados. Son justamente
los que la Parte I no usa, y las comprobaciones automáticas del curso rechazan cualquier código que
los tenga. Un nombre terminado en `!` avisa: con esto, la transparencia referencial se termina.

El contador se puede escribir sin asignación, como la bandera de la sección 2.2: la cuenta entra
como argumento, y la cuenta nueva sale en el resultado.

::: ejemplo 2-3-contador el contador, sin nada escondido
<small>Fuentes: TYS-5-ej4, TSPL-2.9-ej4, TYS-5-ej2, TSPL-2.9-ej1, L12-ej1, TYS-2.1.4-ej8,
DP-Q1.1-6, DP-Q1.1-7, DP-ej-red-de-dependencias, DP-ej-funciones-como-datos, DP-Q7.1-2.</small>
:::

- **La cuenta entra y sale.** `(siguiente n)` recibe la cuenta y devuelve un par: en el `car`, el
  número que daba `(contador)`; en el `cdr`, la cuenta para la llamada siguiente. Aquí los dos son
  `(+ n 1)`, pero cumplen papeles distintos: el `car` es el valor que se usa, y el `cdr`, el estado
  que se pasa. La sección 2.4 tiene funciones en las que no coinciden.
- **La misma llamada, el mismo valor.** `(siguiente 0)` vale `(1 . 1)` las dos veces. Ahora sí se
  puede reemplazar `(siguiente 0)` por `(1 . 1)` en cualquier lugar.
- **Tres llamadas seguidas.** En el `let*`, cada llamada recibe la cuenta que dejó la anterior, y
  la lista de los tres números es `(1 2 3)`, como las tres llamadas a `contador`. La diferencia es
  que la dependencia entre una llamada y la siguiente está escrita.
- **Dos programas distintos.** Lo que hacía `(+ (contador) (contador))` es un `let*` con dos
  llamadas, la segunda con la cuenta de la primera, y vale 3. Lo que hacía `(* 2 (contador))` es un
  `let` con una sola llamada, y vale 2. Con `set!`, la diferencia entre las dos se escondía en dos
  expresiones que parecían equivalentes; aquí son dos programas que se ven distintos. Y si las dos
  llamadas reciben la misma cuenta, `(+ (car (siguiente 0)) (car (siguiente 0)))` y
  `(* 2 (car (siguiente 0)))` valen lo mismo, 2, como en álgebra.
- **Una función sin argumentos es una constante.** Sin asignaciones, una función que no recibe nada
  no tiene de qué depender, así que da siempre lo mismo: `(tasa)` vale 21 cada vez, y
  `(+ (tasa) (tasa))` y `(* 2 (tasa))` valen 42. Por eso el `contador` de `set!` delataba su
  efecto con solo mirar su llamada: una función sin argumentos que da valores distintos tiene que
  estar leyendo algo que cambia.

Para probar una variante: con `siguiente`, escribir un `let*` de cuatro llamadas que devuelva la
suma de los cuatro números (10); escribir `siguiente-de-a-dos`, que cuenta de dos en dos, y
comprobar que `(+ (car (siguiente-de-a-dos 0)) (car (siguiente-de-a-dos 0)))` sigue siendo el doble
de una llamada.

### ¿Intercambiables?

El mismo problema aparece en cualquier lenguaje con asignación, y no hace falta un contador: alcanza
con una función que lea una variable global. La función `con_iva`, en Python, calcula el precio con
el IVA, pero la tasa no es un argumento: la lee de afuera. `con_iva_pura` la recibe.

::: contraejemplo Una función que lee una variable global
```python
tasa = 21

def con_iva(precio):
    return precio * (100 + tasa) / 100

def con_iva_pura(precio, tasa):
    return precio * (100 + tasa) / 100

con_iva(100)             # 121.0
tasa = 10.5
con_iva(100)             # 110.5: la misma llamada, otro valor
con_iva_pura(100, 21)    # 121.0, en cualquier lugar del programa
```
:::

::: predecir 2-3-02 ¿Intercambiables?
★ **(1)** Para cada par de expresiones, decidir si una se puede poner en lugar de la otra en
cualquier programa sin cambiar su resultado. `con_iva` y `con_iva_pura` son las del recuadro de
Python; `contador`, `mas-tres` y `otro-mas-tres` son los de esta sección; `a` y `b` son dos nombres
definidos con `define`.

<small>Fuente: FRT-py.</small>
:::

[Solución del ejercicio 2-3-02](./soluciones-2-3.md#ejercicio-2-3-02)

## Por qué conviene

La transparencia referencial es lo que permite razonar sobre un programa por partes:

- **Para entender una expresión** alcanza con conocer el valor de sus subexpresiones, y no hace
  falta saber qué pasó antes en el programa. `(+ x 1)` vale uno más que `x`, siempre.
- **Para buscar un error** alcanza con evaluar en el intérprete cada subexpresión, desde las más
  chicas, hasta encontrar la que no vale lo que debería. Con asignaciones, el valor de una
  subexpresión aislada puede no ser el que tenía dentro del programa, y hace falta un depurador que
  siga la ejecución paso a paso.
- **Para cambiar un programa**, una función se puede reemplazar por otra que dé los mismos valores,
  más rápida o más clara, como la forma de Horner, y las funciones que la usan no se enteran. En un
  programa con estado, hay que revisar también qué variables lee y cambia cada una, y a quién más
  afectan esos cambios.
- **Para demostrar** que una función hace lo que debe, se usa el álgebra de la escuela: se reemplaza
  una llamada por su cuerpo y una expresión por otra igual, hasta llegar a lo que se quería
  probar. La sección 2.7 lo hace.

::: haskell
Haskell no tiene asignación: es una decisión de diseño, no una regla de estilo como la de la Parte
I. En Haskell, `x = 1` es una ecuación, que define `x` para siempre, y `x = x + 1` no cambia nada:
define `x` en términos de sí misma, y pedir su valor no termina (un programa compilado con GHC
suele detectarlo y avisa `<<loop>>`). Un contador, por lo tanto, tiene que recibir la cuenta y devolver la nueva, como
`siguiente`:

```haskell
siguiente :: Int -> (Int, Int)
siguiente n = (n + 1, n + 1)
```

La subexpresión repetida se nombra con `where` o con `let … in` (sección 1.7), y como Haskell
calcula cada nombre cuando hace falta y una sola vez (sección 6.2), el nombre es exactamente el nodo
compartido del grafo:

```haskell
cuadradoDeLaSuma :: Int -> Int -> Int
cuadradoDeLaSuma a b = s * s
  where s = a + b
```

Los programas de Haskell que leen o escriben lo declaran en el tipo de sus funciones (el tipo `IO`),
así que una función cuyo tipo no lo dice es pura, y el compilador lo garantiza.

ML, en cambio, tiene asignación, pero solo sobre **referencias**, valores de un tipo aparte: en
OCaml, `let r = ref 0` crea una, `r := !r + 1` la cambia y `!r` lee su contenido. Un nombre ligado
con `let` o `val` no cambia nunca, igual que en Scheme sin `set!`. Pero una función de ML puede
cambiar una referencia global sin que su tipo lo diga: el contador de esta sección se escribe en
OCaml con una referencia, y su tipo, `unit -> int`, es el de una función cualquiera.
:::

Ejercicios de esta sección: [Práctica 2.3](./practica-2-3.md).
