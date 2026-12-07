# Práctica de la sección 4.6

Ejercicios de la sección «[4.6 Expresiones aritméticas](./seccion-4-6.md)» del
[capítulo 4](./index.md). El marcado con ★, «Tamaño, altura y operadores», está en el texto de la
sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la semana:
el recorrido sugerido es **4-6-02**, **4-6-04** y **4-6-06**, unos cuarenta minutos en total. El
resto es práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en
la [página de soluciones](./soluciones-4-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, una expresión se arma y se recorre con la barrera de la
sección: `crea-operacion`, `operador`, `primer-operando`, `segundo-operando` y `constante?`, con la
plantilla «Recursión sobre una expresión». Los ejercicios dan la barrera ya escrita.

## Dificultad (1)

::: predecir 4-6-02 Trazas del valor y de la posfija
**(1)** `valor` y `posfija`, de los ejemplos de la sección, ya están escritas, con la barrera. Cada
fila de las tablas es una de las llamadas que se hacen al calcular una expresión: la parte A sigue a
`valor` con `(+ 4 (- 9 (* 2 3)))`, y la parte B, a `posfija` con el árbol de este dibujo, que es
`(* (* 2 6) 5)`:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  r [label="*"]
  p [label="*"]
  n2 [label="2"]
  n6 [label="6"]
  n5 [label="5"]
  r -> p
  r -> n5
  p -> n2
  p -> n6
}
```

Predecir qué devuelve cada llamada. Las filas están en el orden en que empiezan las llamadas,
suponiendo que los argumentos se evalúan de izquierda a derecha: el informe R5RS no fija ese orden.
Después, escribir en papel cada traza completa, como la de `(valor '(+ 1 (+ 2 3)))` de la sección,
una igualdad por renglón.

<small>Fuentes: ML-5.40, L19-ej3, ML-5.33.</small>
:::

[Solución del ejercicio 4-6-02](./soluciones-4-6.md#ejercicio-4-6-02)

::: ejercicio 4-6-03 Cadenas con más
**(1)** Una **cadena con más** es un árbol como el de las expresiones, con cadenas en las hojas y el
operador `+` en cada nodo interno, que las une: `(+ "ma" (+ "te" "ína"))` es una. La barrera es la de
la sección, con una sola diferencia: `constante?` pregunta `string?` en lugar de `number?`. Escribir
`cadena-unida`, que recibe una cadena con más y devuelve la cadena que resulta de pegar todas sus
hojas, de izquierda a derecha. Con el ejemplo da `"mateína"`. Se usa `string-append`, de la sección
1.1, y la barrera, sin `car` ni `cdr`: **Verificar** repite algunas pruebas con el operador en el
medio, `("ma" + ("te" + "ína"))`.

<small>Fuentes: CS2500-F17-Ex2-4.</small>
:::

[Solución del ejercicio 4-6-03](./soluciones-4-6.md#ejercicio-4-6-03)

## Dificultad (2)

::: predecir 4-6-04 La misma calculadora en notación infija
**(2)** *The Little Schemer* escribe las expresiones con el operador en el medio, como en la escuela:
`(1 + (2 * 3))`, siempre con todos los paréntesis. Además de la suma y el producto, tiene la potencia,
que aquí se escribe con el símbolo `^`: `(2 ^ 10)` es $2^{10}$. En la parte A, `valor-infijo`, ya
escrita, calcula el valor de esas expresiones como lo hace la primera versión del libro, con `car`,
`cadr` y `caddr` en lugar de una barrera. Predecir el valor de cada fila.

<small>Fuentes: TLS-value-infijo, TLS-value-selectores, MIC-7.3.</small>
:::

::: ejercicio 4-6-04 La misma calculadora en notación infija
Parte B. El bloque tiene la barrera, `valor-de-operacion` y `valor` de la sección, en la
representación prefija. Pasar a la representación infija cambiando **solo** `crea-operacion`,
`operador` y `primer-operando`, y agregar a `valor-de-operacion` una cláusula para `^`, que calcula
la potencia con `expt`. `valor` no se toca. Por ejemplo, `(crea-operacion '^ 2 (crea-operacion '+ 1
2))` tiene que dar `(2 ^ (1 + 2))`, y su valor, 8. **Verificar** prueba primero la representación
infija, y después vuelve a poner la prefija y repite las pruebas que arman las expresiones con
`crea-operacion`: las dos representaciones tienen que andar con el mismo `valor`.
:::

[Solución del ejercicio 4-6-04](./soluciones-4-6.md#ejercicio-4-6-04)

::: ejercicio 4-6-05 ¿Es una expresión aritmética?
**(2)** *The Little Schemer* escribe las expresiones en notación infija, con el operador en el medio:
$3 + 4 \times 5$ es `(3 + (4 * 5))`. El lenguaje de este ejercicio tiene tres operadores: `+`, `*` y
`^`, la potencia. Su gramática es la de la sección con el operador cambiado de lugar:

```text
expresion  =  numero
           |  ( expresion operador expresion )
operador   =  +  |  *  |  ^
```

El bloque trae la barrera de la representación infija y `operacion?`, que dice si un dato tiene la
forma de una operación, una lista de tres elementos. Escribir sin `car` ni `cdr` sobre las
expresiones:

- **A.** `operador?`, que dice si un dato es uno de los tres operadores, y `expresion?`, que recibe un
  dato cualquiera y dice si es una expresión del lenguaje, con solo números en las hojas:
  `(expresion? '(3 + (4 * 5)))` es `#t`, y `(expresion? '(2 * manzanas))`, `#f`.
- **B.** `sin-variables?`, que recibe una expresión que ya se sabe bien formada, con números y
  variables (símbolos) en las hojas, y dice si todas sus hojas son números. Como el dato ya es una
  expresión, la función hace menos preguntas que `expresion?`.
- **C.** Sin paréntesis, la notación prefija de este lenguaje tiene esta gramática:

  ```text
  prefija  =  numero  |  operador prefija prefija
  ```

  Escribir `prefija-completa?`, que dice si una secuencia, como `(+ 1 * 2 3)`, es exactamente una
  expresión prefija completa. Para eso, escribir antes `prefijas-seguidas?`, que recibe la secuencia
  y un natural $n$, y dice si la secuencia es exactamente $n$ expresiones prefijas, una detrás de otra.
  La idea es contar: $n$ es la cantidad de expresiones que faltan leer. Sin armar el árbol.

<small>Fuentes: TLS-numbered?, L9-ej10, ML-5.29.</small>
:::

::: predecir 4-6-05 ¿Es una expresión aritmética?
Clasificar cada dato. Si es una expresión infija del lenguaje, la respuesta es `expresión`; si no, se
elige qué falla primero, mirando de afuera hacia adentro: el operador, la forma (el dato no es un
número ni una lista de tres elementos) o una hoja (no es un número).
:::

[Solución del ejercicio 4-6-05](./soluciones-4-6.md#ejercicio-4-6-05)

::: ejercicio 4-6-06 Variables por sustitución
**(2)** Una expresión con **variables** tiene símbolos en algunas hojas: `(+ x (* x y))`. La barrera
de la sección suma una pregunta, `variable?`, que reconoce una hoja que es un símbolo, y
`valor-de-operacion` suma la potencia, `^`. Las funciones se escriben con la barrera y con la
plantilla de tres casos: una constante, una variable o una operación.

- **A.** Escribir `expresion-sustituida`, que recibe un número `n`, una variable `x` y una expresión
  `e`, y devuelve `e` con cada aparición de `x` reemplazada por `n`. Por ejemplo,
  `(expresion-sustituida 3 'x '(+ x (* x y)))` es `(+ 3 (* 3 y))`.
- **B.** Escribir `numerica?`, que dice si una expresión no tiene ninguna variable.
- **C.** Un polinomio en `x` es una expresión cuya única variable es `x`: $x^3 - x$ es
  `(- (^ x 3) x)`. Escribir `valor-en`, que recibe un polinomio `p` y un número `a` y devuelve el
  valor de `p` en $x = a$, sustituyendo y calculando con `valor`. Después, escribir `impar-en?`, que
  recibe un polinomio y una lista de puntos, y dice si para cada punto $a$ de la lista el valor en
  $-a$ es el opuesto del valor en $a$, como en una función impar.

**Verificar** repite algunas pruebas con el operador en el medio, `(x + 1)`.

<small>Fuentes: HtDP2e-ej-352, HtDP2e-ej-353, FRSF-guia2-ej36.</small>
:::

[Solución del ejercicio 4-6-06](./soluciones-4-6.md#ejercicio-4-6-06)

::: ejercicio 4-6-07 De árbol a prefija y a infija
**(2)** Las otras dos notaciones de la sección, como listas planas:

- **A.** `prefija`, la notación prefija sin paréntesis: cada operador antes de sus dos operandos. Por
  ejemplo, `(prefija ejemplo)` es `(* + 2 3 - 7 4)`.
- **B.** `prefija-sobre`, que recibe además una lista `resto` y pone la prefija de la expresión
  delante, sin `append`, como `posfija-sobre` del ejemplo 4-6-posfija.
- **C.** `infija`, la notación infija con todos los paréntesis: cada operación va entre paréntesis,
  también la expresión entera, y una constante sola queda sin ellos. Los paréntesis son los
  caracteres `#\(` y `#\)` de la sección 1.9, que en una lista se escriben así:
  `(infija ejemplo)` es `(#\( #\( 2 + 3 #\) * #\( 7 - 4 #\) #\))`.
- **D.** `infija-sobre`, lo mismo con un parámetro «sobre», sin `append`.

Con `ejemplo`, que es `(* (+ 2 3) (- 7 4))`. **Verificar** repite dos pruebas con el operador en el
medio, como el ejercicio ★.

<small>Fuentes: ML-5.35, ML-5.38.</small>
:::

[Solución del ejercicio 4-6-07](./soluciones-4-6.md#ejercicio-4-6-07)

::: ejercicio 4-6-08 Gramáticas como reconocedores
**(2)** Una gramática se convierte en un reconocedor con una función por categoría: cada función dice
si su argumento pertenece a la categoría de su nombre. Las gramáticas de este ejercicio usan, además
de `=` y `|`, dos marcas de la notación EBNF: `{ x }` es cero o más `x` seguidas, y `[ x ]` es una
`x` optativa, que puede estar o no. Cada categoría se escribe como su función, sin el signo de
pregunta.

- **A.** Números escritos como listas de caracteres, como `(string->list "-12.5")`. Un real puede
  llevar un punto decimal, con al menos una cifra a algún lado: `-43.`, `.43`, `43`, `+43.21` y
  `43.0` son reales.

  ```text
  cifra             =  0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9
  signo             =  + | -
  cifras            =  { cifra }
  entero-sin-signo  =  cifra cifras
  entero            =  [ signo ] entero-sin-signo
  numero-real       =  [ signo ] real-sin-signo
  real-sin-signo    =  cifra resto-real  |  . entero-sin-signo
  resto-real        =  cifras [ . cifras ]
  ```

  El bloque trae `cifra?` y `signo?`. Escribir `cifras?`, `entero-sin-signo?`, `entero?`,
  `numero-real?`, `real-sin-signo?` y `resto-real?`.
- **B.** Expresiones con `+`, `-`, `*` y `/`, con paréntesis, en las tres notaciones:

  ```text
  prefija   =  numero  |  ( operador prefija prefija )
  infija    =  numero  |  ( infija operador infija )
  posfija   =  numero  |  ( posfija posfija operador )
  operador  =  +  |  -  |  *  |  /
  ```

  El bloque trae `operador?` y `tres-elementos?`. Escribir `expresion-prefija?`,
  `expresion-infija?` y `expresion-posfija?`.
- **C.** La posfija sin paréntesis, como la da `posfija`: `(2 3 + 7 4 - *)`.

  ```text
  secuencia-posfija  =  numero  |  secuencia-posfija secuencia-posfija operador
  ```

  Escribir `secuencia-posfija?`. Esta gramática no dice dónde termina la primera
  `secuencia-posfija` y empieza la segunda, así que conviene contar, de izquierda a derecha, cuántas
  expresiones completas se llevan leídas.

Los reconocedores dicen si un dato está bien escrito: no calculan su valor ni arman el árbol.

<small>Fuentes: CA-10.2, CA-10.3, CA-10.5.</small>
:::

[Solución del ejercicio 4-6-08](./soluciones-4-6.md#ejercicio-4-6-08)

::: ejercicio 4-6-09 ¿Es un let bien formado?
**(2)** Las formas `let` y `cond` de la Parte I tienen esta gramática, con la notación del ejercicio
4-6-08 (`{ x }` es cero o más `x`). Como en todo el curso, el cuerpo de un `let` y cada cláusula de un
`cond` llevan una sola expresión, y el `else`, si está, es la última cláusula:

```text
let             =  ( let ligaduras expresion )
                |  ( let nombre ligaduras expresion )
ligaduras       =  ( { ligadura } )
ligadura        =  ( nombre expresion )
cond            =  ( cond clausulas )
clausulas       =  clausula-final  |  clausula clausulas
clausula-final  =  clausula  |  clausula-else
clausula        =  ( prueba expresion )
clausula-else   =  ( else expresion )
nombre          =  cualquier símbolo
prueba          =  cualquier S-expresión salvo el símbolo else
expresion       =  cualquier S-expresión
```

Las formas llegan citadas, como datos: `'(let ((x 1)) (* x 2))`. El bloque trae `nombre?`,
`prueba?` y `expresion?`, que acepta cualquier dato sin mirarlo por dentro. Escribir una función por
cada una de las demás categorías: `ligadura?`, `ligaduras?`, `let-bien-formado?`, `clausula?`,
`clausula-else?`, `clausula-final?`, `clausulas?` y `cond-bien-formado?`. Así,
`(let-bien-formado? '(let ((x 1)) x x))` es `#f`, porque el cuerpo tiene dos expresiones, y
`(cond-bien-formado? '(cond (else 1) (#t 2)))` también, porque el `else` no es la última cláusula.

<small>Fuentes: CA-10.4.</small>
:::

[Solución del ejercicio 4-6-09](./soluciones-4-6.md#ejercicio-4-6-09)

::: ejercicio 4-6-10 Las apariciones de cada identificador
**(2)** Una expresión puede tener **identificadores** en las hojas, además de números: el código
agrega a la barrera `variable?`, que es `symbol?`. Por ejemplo, $(2 \times a \times x + b) \times
(2 \times a \times x + c)$ es el árbol `(* (+ (* (* 2 a) x) b) (+ (* (* 2 a) x) c))`.

- **A.** Escribir `frecuencias-de-identificadores`, que recibe una expresión y devuelve su tabla de
  frecuencias, como las de la sección 3.9: cada identificador con su cantidad de apariciones, en el
  orden de la primera aparición, de izquierda a derecha. Con la expresión de arriba, es
  `((a . 2) (x . 2) (b . 1) (c . 1))`. `valor-de` y `sobrescrita`, de la sección 3.9, ya están
  escritas.
- **B.** (Más difícil.) Un **programa** de un lenguaje de juguete es una expresión, un
  `(si condicion entonces sino)` o un `(para variable desde hasta cuerpo)`. La condición, `desde` y
  `hasta` son expresiones; `entonces`, `sino` y `cuerpo` son programas, y `variable` es un
  identificador. Escribir sus dos variantes como registros, al estilo de la sección 4.1: `crea-si`,
  `si?`, `si-condicion`, `si-entonces`, `si-sino`, `crea-para`, `para?`, `para-variable`,
  `para-desde`, `para-hasta` y `para-cuerpo`. Después, `simbolos-usados`: los identificadores que usa
  un programa, cada uno una vez y en cualquier orden, con una cláusula por variante. `agregado` y
  `union`, de la sección 3.8, ya están escritos. Por ejemplo,
  `(simbolos-usados '(para i 1 n (si (< i k) (* i i) k)))` es una lista con `i`, `k` y `n`.

<small>Fuentes: ML-5.54, UVA-P1-2.</small>
:::

[Solución del ejercicio 4-6-10](./soluciones-4-6.md#ejercicio-4-6-10)

::: predecir 4-6-11 Reglas de reescritura
**(2)** Este ejercicio calcula sin `+` ni `*`: reescribe árboles con reglas, como hace MacLennan en el
capítulo 10. Un número natural se escribe con `0` y el **sucesor**, `(s t)`: el 3 es
`(s (s (s 0)))`. Un **término** es una cifra (un número del 0 al 9), un sucesor, una operación con
`+`, `*` o `-` y dos términos, o un numeral decimal, que se explica en la parte D:

```text
término  =  cifra
         |  ( s término )
         |  ( + término término )  |  ( * término término )  |  ( - término término )
         |  ( decimal cifra cifra … )
cifra    =  0  |  1  |  2  |  3  |  4  |  5  |  6  |  7  |  8  |  9
```

**Por qué árboles y no cadenas.** Una regla como «`(s m) + n` se reescribe como `s (m + n)`» se
podría aplicar al texto, buscando el patrón en la cadena de caracteres. Pero en el texto
`((s 1) + 1) * 4` hay más de una manera de repartir los caracteres entre `m` y `n`, y algunas toman
un pedazo que no es un término, como `1) + 1`: el resultado tiene los paréntesis desparejos. En un
árbol, cada variable de una regla es un subárbol entero, y ese error no se puede cometer.

Parte A. Escribir cada expresión como término; `crea-sucesor` y `crea-operacion` ya están
definidas.

<small>Fuentes: ML-10-ej1, ML-10.8.</small>
:::

::: ejercicio 4-6-11 Reglas de reescritura
Estas son las reglas; `k` es una cifra, y `m` y `n`, términos cualesquiera:

```text
k                =>  (s k−1)          si k no es 0
(+ 0 n)          =>  n
(+ (s m) n)      =>  (s (+ m n))
(* 0 n)          =>  0
(* (s m) n)      =>  (+ n (* m n))
(- m 0)          =>  m
(- (s m) (s n))  =>  (- m n)
```

- **B.** Escribir `reducible-en-la-raiz?`, que dice si alguna regla se aplica al término entero, y
  `reescrito-en-la-raiz`, que devuelve lo que da esa regla. No hay regla para `(- 0 (s n))`: un
  natural no tiene un número más chico que 0.
- **C.** Un **paso** reescribe un solo lugar del término: el primer subtérmino reducible en preorden,
  es decir, la raíz si alguna regla se le aplica; si no, el primer operando (o el término de adentro
  de un sucesor), y si no, el segundo. Escribir `reducible?`, que dice si alguna regla se aplica en
  algún lugar del término, y `reescrito`, el término después de un paso. Por ejemplo,
  `(reescrito '(+ 2 1))` es `(+ (s 1) 1)`, y `(reescrito '(+ (s 1) 1))` es `(s (+ 1 1))`.
- **D.** Un término sin ningún lugar reducible está en **forma normal**. Escribir `forma-normal`, que
  repite el paso hasta llegar a ella. Por ejemplo, `(forma-normal '(* 3 2))` es el 6 con sucesores.
  Agregar a las dos funciones de la parte B los numerales decimales: `(decimal 1 2)` es el 12, y se
  reescribe como `(+ (* (decimal 1) (s 9)) 2)`, «el numeral sin la última cifra, por diez, más la
  última»; con una sola cifra, `(decimal 7)` se reescribe como `7`. `ultima-cifra` y
  `sin-la-ultima-cifra` ya están escritas.

El código da la barrera de los términos, con `cifra?`, `cero?`, `sucesor?`, `predecesor` (el término
de adentro de un sucesor), `decimal?` y `cifras`, además de los selectores de la sección.

<small>Fuentes: ML-10-ej2, ML-10.6, ML-10.7, ML-10.9, ML-10.10.</small>
:::

[Solución del ejercicio 4-6-11](./soluciones-4-6.md#ejercicio-4-6-11)

## Dificultad (3)

::: predecir 4-6-12 Los paréntesis justos
**(3)** La infija del ejercicio 4-6-07 pone paréntesis en cada operación, aunque muchos sobran. Una
cuenta se lee con las reglas de la escuela:

- el producto y la división se hacen antes que la suma y la resta: tienen más **precedencia**;
- dos operaciones de la misma precedencia seguidas se agrupan **a izquierda**: $7 - 4 - 1$ es
  $(7 - 4) - 1$.

Parte A. Para cada cuenta, decidir qué pasa si se le quitan los paréntesis: si cambia el valor, si
cambia solo el árbol (la cuenta se lee de otra manera, pero vale lo mismo) o si no cambia nada.

<small>Fuentes: ML-5.39.</small>
:::

::: ejercicio 4-6-12 Los paréntesis justos
Parte B. Escribir `infija-justa`, que pone solo los paréntesis necesarios para que la lista se lea
como el árbol, con esas dos reglas. La expresión entera va sin paréntesis, y los paréntesis son los
caracteres `#\(` y `#\)`, como en 4-6-07. Por ejemplo, `(- 7 (- 4 1))` necesita paréntesis a la
derecha y da `(7 - #\( 4 - 1 #\))`, pero `(- (- 7 4) 1)` no los necesita y da `(7 - 4 - 1)`.
`(* (+ 1 2) 3)` da `(#\( 1 + 2 #\) * 3)`, y `(+ (* 1 2) 3)`, `(1 * 2 + 3)`. Una suma a la derecha de
otra suma también lleva paréntesis, aunque no cambien el valor: sin ellos, la lista se leería como
otro árbol.

**Verificar** repite dos pruebas con el operador en el medio.
:::

[Solución del ejercicio 4-6-12](./soluciones-4-6.md#ejercicio-4-6-12)

::: ejercicio 4-6-13 Capicúas de paridad alternada
**(3)** Una secuencia de cifras **alterna** si cada cifra tiene la otra paridad que la anterior, como
`1 2 1 4` o `8 3 6`, y es **capicúa** si se lee igual en los dos sentidos, como `4 7 0 7 4`. Se
consideran solo las secuencias de una o más cifras: la secuencia vacía no cuenta, y una cifra sola
alterna y es capicúa.

- **A.** Escribir una gramática, con la notación del ejercicio 4-6-08, de las secuencias de cifras
  que alternan y además son capicúas. Una idea: separar las que empiezan con una cifra par de las que
  empiezan con una impar.
- **B.** Escribir `capicua-alternada?`, que recibe una lista de números y dice si es una secuencia de
  cifras de esa clase: `(capicua-alternada? '(4 7 0 7 4))` es `#t`, y `(capicua-alternada? '(1 3 1))`,
  `#f`. Escribir una función por cada categoría de la gramática de A. El bloque trae `cifra-par?`,
  `cifra-impar?`, y `ultimo` y `sin-ultimo`, de la sección 3.2.

<small>Fuentes: CA-10.31.</small>
:::

[Solución del ejercicio 4-6-13](./soluciones-4-6.md#ejercicio-4-6-13)

::: ejercicio 4-6-14 El tipo de cada parámetro
**(3)** Un programa de Scheme, citado, es un dato: `'(define (f a b) (+ a (car b)))` es una lista de
tres elementos. Escribir `tipos-de-parametros`, que recibe una definición citada,
`(define (nombre parámetro …) cuerpo)`, y adivina el tipo de cada parámetro por cómo se usa en el
cuerpo:

- `procedimiento`, si aparece en posición de operador, como `f` en `(f x)`;
- `numero`, si es argumento de `+`, `-`, `*`, `/`, `=`, `<` o `>`;
- `lista`, si es argumento de `car`, `cdr`, `null?`, `length` o `append`;
- `desconocido`, si no se usa de ninguna de esas maneras: por ejemplo, si solo se pasa a otro
  procedimiento;
- `conflicto`, si tiene dos usos de clases distintas.

Un nombre citado, como el `a` de `'a`, no es un uso. El resultado es una tabla, como las de la
sección 3.9, con los parámetros en su orden. Por ejemplo,
`(tipos-de-parametros '(define (f a b) (+ a (car b))))` es `((a . numero) (b . lista))`, y con
`'(define (g h k) (h (car h) k))` es `((h . conflicto) (k . desconocido))`. El cuerpo no tiene
`lambda` ni `let` que vuelvan a usar el nombre de un parámetro. El código da `atomo?`, `valor-de`,
`sobrescrita`, `parametros`, `cuerpo` y `tipo-que-pide`, que devuelve el tipo que un procedimiento
pide a sus argumentos, o `ninguno`.

<small>Fuentes: 61A-H6.X.</small>
:::

[Solución del ejercicio 4-6-14](./soluciones-4-6.md#ejercicio-4-6-14)

::: ejercicio 4-6-15 Expresiones de conjuntos como árboles
**(3)** Una **expresión de conjuntos** describe un conjunto con operaciones, como
$(A \cup B) \setminus C$, y es un árbol: las operaciones en los nodos internos y los conjuntos
escritos por extensión en las hojas. Se representa como una lista que empieza con un símbolo:

- un **literal**, `(conjunto 1 2 3)`, es el conjunto de los elementos que siguen al símbolo
  `conjunto`, que no se repiten; la etiqueta lo distingue de una operación;
- `(union e1 e2)`, `(interseccion e1 e2)` y `(diferencia e1 e2)` son las operaciones de la sección
  3.8;
- `(producto e1 e2)` es el producto cartesiano del ejercicio 3-8-23, el conjunto de los pares `(x y)`;
- `(complemento e1)` son los números del **universo**, los naturales del 0 al 99, que no están en el
  valor de `e1`.

Las funciones de conjuntos, `universo` y la barrera (`operador`, `literal?`, `elementos`,
`primer-operando` y `segundo-operando`) ya están escritas.

- **A.** Escribir `valor-de-conjunto`, que recibe una expresión de conjuntos y devuelve su valor, un
  conjunto sin repetidos, en cualquier orden. Por ejemplo,
  `(valor-de-conjunto '(diferencia (conjunto 1 2 3) (conjunto 2)))` es `(1 3)`.
- **B.** Escribir `contenida?`, que dice si el valor de una expresión está incluido en el de otra, y
  `equivalentes?`, que dice si dos expresiones tienen el mismo valor. Con ellas se puede comprobar, en
  este universo, una ley de De Morgan: el complemento de una unión es la intersección de los
  complementos.

<small>Fuentes: UNAM-P3-E3, UNAM-P3-E4.</small>
:::

[Solución del ejercicio 4-6-15](./soluciones-4-6.md#ejercicio-4-6-15)
