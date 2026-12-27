---
prev:
  text: "1.1 El intérprete"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-1
next:
  text: "1.3 Datos compuestos"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-3
---

# 1.2 Datos simples

Un **tipo de datos** es un conjunto de valores junto con las operaciones que se les pueden aplicar.
Los números forman un tipo porque se suman, se restan y se comparan; los caracteres, otro, porque
se comparan y se pasan a mayúscula. Scheme tiene tipos **simples**, cuyos valores no se descomponen
en partes, y tipos **compuestos**, que se arman combinando otros valores. Esta sección presenta los
simples: los booleanos, los números, los caracteres y los símbolos. La sección 1.3 presenta los
compuestos: las cadenas, los vectores, los pares y las listas.

## Cada valor lleva su tipo

En Scheme, el tipo no se declara: cada valor lo lleva consigo, y el intérprete lo consulta cuando
aplica una operación.

::: ejemplo 1-2-tipado-dinamico Cada valor lleva su tipo
<small>Fuentes: UA-S-ej, MK-TD-1..15.</small>
:::

- **Predicados de tipo.** `number?`, `char?` y `boolean?` preguntan si un valor pertenece a un
  tipo, y responden `#t` o `#f`. `(number? 7) ⇒ #t`, pero `(number? #\a) ⇒ #f`: `#\a` es un
  carácter, la letra a. Cada tipo simple tiene su predicado, y por convención su nombre termina en
  `?`.
- **Un procedimiento sin tipos declarados.** `siguiente` se define con `lambda`, como `doble` en la
  sección 1.1: recibe un valor `x` y devuelve `(+ x 1)`. Nada en la definición dice que `x` tenga
  que ser un número, y el intérprete no lo controla al definir el procedimiento.
- **Tres clases de números.** `siguiente` sirve para un entero, `(siguiente 7) ⇒ 8`; para un
  decimal, `(siguiente 4.5) ⇒ 5.5`; y para una fracción, `(siguiente 2/3) ⇒ 5/3`, porque
  2/3 + 1 = 5/3. Por sustitución, `(siguiente 2/3)` se reduce a `(+ 2/3 1)`, y la suma acepta los
  tres.
- **El error.** `(siguiente #\a)` se reduce a `(+ #\a 1)`. Al aplicar la suma, el intérprete mira el
  tipo de cada argumento, encuentra un carácter y se detiene:
  `✗ +: argumento de tipo incorrecto (se esperaba number): #\a`. El error no aparece al escribir ni
  al definir `siguiente`, sino al ejecutar la suma.

Que los tipos se controlen al ejecutar, y no antes, es lo que se llama **tipado dinámico**. Algunos
textos dicen que Scheme es «débilmente tipado», pero el ejemplo muestra que no es así: Scheme nunca
convierte un carácter en un número por su cuenta, como hacen otros lenguajes, sino que rechaza la
operación. Es un lenguaje de tipado dinámico y **fuerte**. Haskell y ML, en cambio, controlan los
tipos antes de ejecutar (recuadro al final de la sección).

La tabla resume los cuatro tipos simples, con algunos valores y algunas operaciones de cada uno.

| Tipo | Algunos valores | Algunas operaciones | Predicado |
|---|---|---|---|
| booleano | `#t`, `#f` | `not` | `boolean?` |
| número | `42`, `22/7`, `3.1416` | `+`, `-`, `*`, `/`, `=`, `<` | `number?` |
| carácter | `#\a`, `#\Z`, `#\space` | `char=?`, `char<?`, `char-upcase` | `char?` |
| símbolo | `'hola`, `'xyz` | `eq?` | `symbol?` |

Para probar una variante: cambiar la última forma por `(siguiente #t)` o por `(siguiente "7")`, y
leer el mensaje de error. La cadena `"7"` no es el número 7.

## Booleanos

Los **booleanos** son dos valores: `#t`, verdadero, y `#f`, falso. Son el resultado de toda
comparación y de todo predicado.

::: ejemplo 1-2-booleanos Booleanos
<small>Fuentes: TYS-2.1.1-ej1, TYS-2.1.1-ej2.</small>
:::

- `#t` y `#f` se evalúan a sí mismos, como los números.
- `boolean?` pregunta si un valor es un booleano. `(< 2 3)` vale `#t`, que es un booleano; la cadena
  `"falso"` no lo es, aunque diga «falso».
- `not` niega su argumento: `(not #f) ⇒ #t` y `(not #t) ⇒ #f`.
- **Todo lo que no es `#f` cuenta como verdadero.** `not` acepta cualquier valor, y solo responde
  `#t` para `#f`. La cadena `"falso"`, el número `0` y la lista vacía `'()` cuentan como verdaderos,
  así que `not` responde `#f` para los tres. En C, el 0 es falso, y en algunos Lisp antiguos la
  lista vacía también lo era; en Scheme, el único valor falso es `#f`. La sección 1.6 aprovecha
  esta regla en `if`, `and` y `or`.

Para probar una variante: preguntar `(not (not 5))` y `(boolean? (not 5))`.

## Números

Scheme clasifica los números en **enteros** (`42`), **racionales** (`22/7`), **reales** (`3.1416`) y
**complejos** (`2+3i`). Cada clase está incluida en la siguiente: un entero es un racional, un
racional es un real, y un real es un complejo. Esa cadena de inclusiones se llama la **torre
numérica**.

| Clase | Ejemplos | Predicado |
|---|---|---|
| número | todos los de abajo | `number?` |
| complejo | `2+3i`, y todos los de abajo | `complex?` |
| real | `3.1416`, `22/7`, `42` | `real?` |
| racional | `3.1416`, `22/7`, `42` | `rational?` |
| entero | `42`, `42.0` | `integer?` |

Además de su clase, cada número es **exacto** o **inexacto**. Un número exacto es un valor
matemático preciso: un entero o una fracción, de cualquier tamaño. Uno inexacto es una aproximación
con una cantidad fija de cifras: se escribe con punto decimal, como `3.1416`.

::: ejemplo 1-2-torre-numerica La torre numérica
<small>Fuentes: TYS-2.1.2-ej1, TSPL-2.2-ej1.</small>
:::

- **Números que se evalúan a sí mismos.** `123456789987654321` es un entero exacto: los enteros de
  Scheme no tienen tope, y el intérprete conserva todas sus cifras. `22/7` es una fracción exacta.
  `6/4` vale `3/2`: el intérprete siempre simplifica las fracciones. `3.1416` es un decimal.
- **Un complejo.** Un número complejo se escribe con su parte real y su parte imaginaria, como
  `2+3i`, o se construye con `(make-rectangular 2 3)`. Los complejos son optativos en R5RS: un
  intérprete puede no tenerlos. El del sitio los tiene, y siempre los guarda inexactos; por eso
  escribe `2.0+3.0i` y responde `(inexact? z) ⇒ #t`. R5RS (6.2.4) lee `2+3i` como un número
  exacto, porque no tiene punto ni exponente: DrRacket, con el lenguaje R5RS, escribe `2+3i` y
  responde `(inexact? z) ⇒ #f`. El bloque le da el nombre `z` para usarlo en las preguntas
  siguientes.
- **Los predicados recorren la torre.** `(complex? 42) ⇒ #t`, porque todo número real es complejo.
  `(real? z) ⇒ #f`, porque `z` tiene parte imaginaria, y por la misma razón `(rational? z) ⇒ #f`.
  Una fracción, `22/7`, es real y racional, pero no entera.
- **Dos respuestas que conviene mirar.** `(rational? 3.1416) ⇒ #t`: un decimal con una cantidad
  finita de cifras es una fracción, 31416/10000. `(integer? 42.0) ⇒ #t`: ser entero depende del
  valor, y 42.0 vale cuarenta y dos, aunque esté escrito con punto.
- **La exactitud es otra pregunta.** `exact?` e `inexact?` no miran la clase sino la exactitud.
  `42.0` es entero e inexacto a la vez, y `22/7` es racional y exacto.

Para probar una variante: preguntar `(integer? 6/3)` y `(exact? (* 2 0.5))`.

## Enteros en otras bases

Un entero se escribe normalmente en base 10, pero un **prefijo** permite escribirlo en otra base:
`#b` para binario (base 2), `#o` para octal (base 8) y `#x` para hexadecimal (base 16). El prefijo
`#d`, de decimal, es optativo.

::: ejemplo 1-2-bases Enteros en otras bases
<small>Fuentes: L1-ej2, TYS-2.1.2-ej2.</small>
:::

- **Los prefijos.** `#b1100 ⇒ 12`, `#o17 ⇒ 15` (una vez 8 más 7) y `#xff ⇒ 255` (15 veces 16 más
  15). El prefijo cambia solo la forma de escribir el número, no el número: el intérprete siempre
  responde en decimal. Por eso `#d99` y `99` valen lo mismo.
- **Un binario como suma de potencias de 2.** Cada cifra de un número binario pesa el doble que la
  de su derecha. Para `101101`:

  ```text
  posición   5  4  3  2  1  0
  cifra      1  0  1  1  0  1
  peso      32 16  8  4  2  1
  ```

  El valor es la suma de los pesos de las cifras 1: 32 + 8 + 4 + 1 = 45. Las dos combinaciones del
  bloque escriben esa cuenta, una con los productos de cifra por peso y otra solo con las potencias
  de las cifras 1, y las dos valen 45, como `#b101101`.
- **Una suma de binarios.** Se suma como en decimal, cifra por cifra desde la derecha, con la regla
  1 + 1 = 10: se escribe 0 y se lleva 1.

  ```text
  acarreos   1 1 1
               1 0 1 1    = 11
           +   0 1 1 0    =  6
             ---------
             1 0 0 0 1    = 17
  ```

  El bloque comprueba la cuenta: `(+ #b1011 #b110)` vale 17, lo mismo que `#b10001`.
- **El camino inverso.** `(number->string 17 2)` escribe 17 en base 2, y devuelve la cadena
  `"10001"`. La sección 1.3 vuelve sobre las conversiones entre tipos.

Para probar una variante: escribir la edad propia en binario, a mano, y comprobarla con el prefijo
`#b`; probar `(number->string 255 16)`.

## Scheme como calculadora

Con los números y unas pocas operaciones, Scheme ya sirve de calculadora: una calculadora exacta,
que no redondea las fracciones.

::: ejemplo 1-2-aritmetica Scheme como calculadora
<small>Fuentes: TYS-2.1.2-ej6, TYS-2.1.2-ej4, TYS-2.1.2-ej5, TYS-2.1.2-ej7, TYS-2.1.2-ej8,
TYS-2.1.2-ej9, TSPL-2.2-ej2, TEC-EX-01..04, C211-24-Lec1.</small>
:::

- **Varios argumentos.** `+` y `*` aceptan cualquier cantidad de argumentos. `-` y `/` operan de
  izquierda a derecha: `(- 10 4 1)` es 10 − 4 − 1 = 5, y `(/ 60 3 5)` es 60 ÷ 3 ÷ 5 = 4. Si un
  argumento es inexacto, el resultado también lo es: `(- 5.5 2) ⇒ 3.5`.
- **La división exacta.** La división de dos enteros no se redondea: `(/ 6 3) ⇒ 2`, un entero, y
  `(/ 22 7) ⇒ 22/7`, una fracción. Para obtener un decimal hay que pedirlo con un argumento
  inexacto, como `(/ 22.0 7)`.
- **Un solo argumento.** `(- 4) ⇒ -4` es el opuesto de 4, y `(/ 4) ⇒ 1/4` es su recíproco.
- **Combinaciones anidadas.** Se evalúan de adentro hacia afuera:

  ```text
  (- 2 (* 4 1/3))             (/ (* 6/7 7/2) (- 4.5 1.5))
  = (- 2 4/3)                 = (/ 3 3.0)
  = 2/3                       = 1.0
  ```

  En la segunda, `(* 6/7 7/2)` vale 3 exacto, pero `(- 4.5 1.5)` vale 3.0, inexacto, y el cociente
  es inexacto: `1.0`.
- **Comparaciones.** `=` compara valores numéricos sin mirar la exactitud: `(= 42 42.0) ⇒ #t`. Con
  más de dos argumentos, `<` pregunta si están en orden creciente: `(< 1 2 3) ⇒ #t`, pero
  `(< 1 3 2) ⇒ #f`. Lo mismo vale para `>`, `<=` y `>=`.
- **`max`, `min`, `abs` y `expt`.** `max` y `min` aceptan cualquier cantidad de argumentos. `abs` es
  el valor absoluto. `(expt 2 10)` es 2 elevado a la 10, y `(expt 2 100)` muestra otra vez que los
  enteros exactos no tienen tope.
- **Un resultado que depende del intérprete.** `(expt 4 1/2)` es la raíz cuadrada de 4. R5RS permite
  que el resultado sea el entero exacto `2` o el decimal `2.0`: DrRacket responde `2`, y el
  intérprete del sitio, `2.0`. Lo mismo pasa con `sqrt`, como muestra más abajo «Exactos frente a
  inexactos».
- **Predicados numéricos.** `zero?`, `positive?` y `negative?` comparan un número con cero, y
  responden `#t` o `#f`. `(zero? (- 7 7)) ⇒ #t`, porque la resta vale 0, y `(zero? 0.0) ⇒ #t`,
  porque, como `=`, `zero?` no mira la exactitud. `(positive? 1/1000) ⇒ #t`, por pequeña que sea la
  fracción, y `(negative? 0) ⇒ #f`, porque el cero no es positivo ni negativo. `even?` y `odd?`
  preguntan si un entero es par o impar: `(even? 10) ⇒ #t` y `(odd? 10) ⇒ #f`. Como responden sí o
  no, sus nombres terminan en `?`, igual que los de los predicados de tipo.
- **Un error de tipo.** `=` solo compara números: `(= 42 #f)` da el error
  `✗ =: argumento de tipo incorrecto (se esperaba number): #f`. Para comparar valores de cualquier
  tipo está `eqv?`, que se presenta junto con los exactos e inexactos.

R5RS define muchos más procedimientos numéricos (sección 6.2.5 del informe). La tabla reúne los que
más usa el curso:

| Procedimiento | Qué calcula | Ejemplo |
|---|---|---|
| `quotient`, `remainder` | cociente y resto de la división entera | `(quotient 17 5) ⇒ 3`, `(remainder 17 5) ⇒ 2` |
| `modulo` | resto con el signo del divisor | `(modulo -7 3) ⇒ 2`, `(remainder -7 3) ⇒ -1` |
| `gcd`, `lcm` | máximo común divisor y mínimo común múltiplo | `(lcm 4 6) ⇒ 12` |
| `floor`, `ceiling` | el entero inmediato inferior o superior | `(floor 2.5) ⇒ 2.0` |
| `truncate` | la parte entera, sin los decimales | `(truncate -2.7) ⇒ -2.0` |
| `round` | el entero más cercano; en un empate, el par | `(round 2.5) ⇒ 2.0`, `(round 3.5) ⇒ 4.0` |
| `sqrt`, `exp`, `log` | raíz cuadrada, exponencial y logaritmo natural | `(exp 0) ⇒ 1.0` |
| `sin`, `cos`, `tan`, `asin`, `acos`, `atan` | trigonométricas, en radianes | `(acos -1.0) ⇒ 3.141592653589793` |
| `zero?` | si un número es cero | `(zero? (- 3 3)) ⇒ #t` |
| `positive?`, `negative?` | si un número es mayor o menor que cero | `(positive? 0) ⇒ #f`, `(negative? -2/3) ⇒ #t` |
| `even?`, `odd?` | si un entero es par o impar | `(even? 0) ⇒ #t`, `(odd? -7) ⇒ #t` |

`round` no redondea como en la escuela: un número que está justo en el medio de dos enteros va al
**par**, de modo que `(round 2.5) ⇒ 2.0` y `(round 3.5) ⇒ 4.0`. Así lo pide R5RS, para que los
redondeos hacia arriba y hacia abajo se compensen. Con un número exacto, `round` devuelve un número
exacto: `(round 5/2) ⇒ 2`.

::: actividad
Antes de pulsar **Ejecutar**, escribir en un papel el valor de cada forma, cuidando si es exacto o
inexacto. Después ejecutar y comparar.

```scheme
(+ 1/2 1/3 1/6)
(* 1.0 1/3)
(- 10)
(/ 1 2 2)
(max 3 7.0 5)
(expt 0 0)
```

:::

## Exactos frente a inexactos

Un número inexacto se guarda con una cantidad fija de cifras binarias, unas 16 cifras decimales.
Eso alcanza para casi todo, pero cada operación puede perder un poco, y las pérdidas se acumulan.

::: ejemplo 1-2-exacto-e-inexacto Exactos frente a inexactos
<small>Fuentes: HtDP2e-ej-414, TYS-2.1.2-ej3.</small>
:::

- **El contagio.** Basta un argumento inexacto para que el resultado sea inexacto:
  `(+ 1/2 0.5) ⇒ 1.0`, aunque los dos valgan un medio.
- **`eqv?` frente a `=`.** `eqv?` pregunta si dos valores son el mismo dato, y para eso mira también
  la exactitud: `(eqv? 2 2.0) ⇒ #f`. `=` compara solo el valor numérico: `(= 2 2.0) ⇒ #t`. A
  diferencia de `=`, `eqv?` acepta valores de cualquier tipo: `(eqv? 42 #f) ⇒ #f`, sin error.
- **Diez veces un décimo.** Con fracciones exactas, diez veces 1/10 da exactamente `1`. Con
  decimales, diez veces 0.1 da `0.9999999999999999`, y la comparación con `1.0` da `#f`.
- **Por qué.** El número 0.1 no tiene una escritura binaria finita, del mismo modo que 1/3 no tiene
  una escritura decimal finita. El intérprete guarda la fracción binaria más cercana, y
  `inexact->exact` la muestra:
  `(inexact->exact 0.1) ⇒ 3602879701896397/36028797018963968`, que es apenas más que un décimo. En
  cambio, 0.5 es un medio exacto, y `(inexact->exact 0.5) ⇒ 1/2`. El camino inverso,
  `exact->inexact`, redondea una fracción: `(exact->inexact 1/3) ⇒ 0.3333333333333333`.
- **Una raíz cuadrada.** `(sqrt 16)` vale `4.0` en el sitio, y `(inexact->exact (sqrt 16))`
  recupera el entero exacto `4`. Como `expt`, R5RS permite que `sqrt` devuelva el exacto 4, y
  DrRacket lo hace. Cuando el resultado es irracional, como la raíz de 2, solo puede ser inexacto.

De aquí sale una regla práctica: **dos inexactos no se comparan con `=`**, sino preguntando si su
diferencia es pequeña. Eso hace `probar-aprox`, la forma de prueba que usan los ejercicios con
resultados inexactos. Cuando la cuenta lo permite, conviene trabajar con exactos.

Para probar una variante: sumar diez veces `0.5` en lugar de `0.1`, y comparar con `5.0`; esta vez
la suma no pierde nada, porque un medio sí tiene una escritura binaria finita. El resultado, `5.0`,
sigue siendo un número inexacto. La sección 1.8 vuelve sobre esta suma, escrita como una recursión
que suma un inexacto muchas veces.

## Caracteres

Un **carácter** es una unidad de texto: una letra, un dígito, un signo de puntuación o un espacio.
Se escribe con el prefijo `#\`: el carácter c es `#\c`.

::: ejemplo 1-2-caracteres Caracteres
<small>Fuentes: TYS-2.1.3-ej1, TYS-2.1.3-ej2, TYS-2.1.3-ej3, TYS-2.1.3-ej4.</small>
:::

- **Literales.** `#\c` y `#\A` son la letra c minúscula y la A mayúscula, dos caracteres distintos.
  Los caracteres que no se ven tienen nombre: `#\space` es el espacio y `#\newline`, el salto de
  línea. Muchos intérpretes tienen otros nombres, como `#\tab`, pero R5RS solo define esos dos.
- **`char?`.** `(char? #\;) ⇒ #t`: después de `#\`, el punto y coma es un carácter y no empieza un
  comentario. `"c"` es una cadena de un carácter, no un carácter: `(char? "c") ⇒ #f`.
- **Comparaciones.** `char=?`, `char<?` y `char>=?` comparan caracteres según su código numérico.
  R5RS (6.3.4) solo exige que las mayúsculas estén en orden alfabético entre sí, y lo mismo las
  minúsculas y los dígitos. En el código Unicode, que usan el sitio y DrRacket, además todas las
  mayúsculas van antes que todas las minúsculas: `(char<? #\Z #\a) ⇒ #t`, y por eso
  `(char<? #\a #\B) ⇒ #f`.
- **Sin distinguir mayúsculas.** `char-ci=?` y `char-ci<?` comparan sin distinguir mayúsculas de
  minúsculas (*ci* abrevia *case insensitive*). `(char-ci=? #\a #\A) ⇒ #t`, y
  `(char-ci<? #\a #\B) ⇒ #t`, porque la a va antes que la b.
- **Mayúsculas y minúsculas.** `char-upcase` y `char-downcase` pasan una letra a mayúscula o a
  minúscula. Un carácter que no es una letra, como `#\7`, queda igual.

El intérprete del sitio escribe los caracteres que no están en el alfabeto inglés por su código
hexadecimal: `#\ñ ⇒ #\xf1` y `(char-upcase #\ñ) ⇒ #\xd1`, que es la Ñ. Es la misma letra, escrita
con su número en el código Unicode (F1 en hexadecimal, 241 en decimal).

Para probar una variante: comparar `#\0` con `#\9` y con `#\A`; preguntar `(char-upcase #\;)`.

## Símbolos y variables

Los booleanos, los números y los caracteres se evalúan a sí mismos. Un **símbolo** no: escrito
solo, es un nombre, y su valor es el que tiene ligado. Para usar el símbolo mismo como dato hay que
citarlo con `quote`.

::: ejemplo 1-2-simbolos Símbolos y variables
<small>Fuentes: TYS-2.1.4-ej2, TYS-2.1.4-ej1, TYS-2.1.4-ej4, TYS-2.1.4-ej5, TYS-2.1.4-ej6,
TYS-2.1.4-ej7, CA-ej-simbolos-equal.</small>
:::

- **Autoevaluados.** `#t`, `42` y `#\c` valen ellos mismos.
- **Un símbolo citado.** `(quote xyz) ⇒ xyz`: `quote` devuelve su operando sin evaluarlo. La
  comilla es su abreviatura: `'xyz` es lo mismo que `(quote xyz)`. El intérprete escribe el
  símbolo sin la comilla.
- **Nombres de símbolos.** Un símbolo puede tener letras, dígitos y muchos signos:
  `esto-es-un-simbolo`, `i18n`, `<=>` y `lista->vector` son símbolos. Lo único que no puede es
  confundirse con otro dato: `16` es un número, `-i` es un número complejo, `#t` es un booleano,
  `"hola"` es una cadena y `(hola)` es una lista.
- **`symbol?`.** `(symbol? 'xyz) ⇒ #t`, pero un número o una cadena no son símbolos.
- **Convenciones de nombres.** Los nombres de los predicados terminan en `?` (`symbol?`,
  `char-ci=?`), y los de las conversiones llevan `->` (`number->string`). Los que terminan en `!`
  modifican un dato, y la Parte I no los usa.
- **Mismo nombre, mismo símbolo.** `eq?` pregunta si dos valores son el mismo objeto. Dos símbolos
  escritos igual son siempre el mismo: `(eq? 'calor 'calor) ⇒ #t`.
- **Mayúsculas.** En el sitio, `(eq? 'Calor 'calor) ⇒ #f`: `Calor` y `calor` son símbolos
  distintos. No todos los intérpretes responden lo mismo. R5RS establece que en los nombres no se
  distinguen mayúsculas de minúsculas, de modo que un intérprete que lo sigue al pie de la letra
  responde `#t`; es lo que hace DrRacket con el lenguaje R5RS. Los informes siguientes, R6RS y
  R7RS, cambiaron esa regla, y hoy la mayoría de los intérpretes, Racket (con `#lang racket`) y el
  del sitio entre ellos, distinguen mayúsculas. El curso escribe todos los nombres en minúsculas,
  para que el código funcione igual con las dos reglas.
- **`equal?` y `=`.** `equal?` pregunta si dos valores son iguales, y sirve para cualquier clase
  de dato: `(equal? 'calor 'calor) ⇒ #t` y `(equal? 'calor 'frio) ⇒ #f`. Con símbolos responde lo
  mismo que `eq?`; la diferencia aparece con listas y cadenas (sección 1.4). En cambio, `=` es una
  comparación **numérica**: `(= 'calor 'calor)` no responde `#t`, sino el error
  `=: argumento de tipo incorrecto (se esperaba number): calor`. Para comparar símbolos se usa
  `eq?` o `equal?`; `=` queda para los números.
- **Una variable.** `(define xyz 42)` liga el nombre `xyz` al valor 42. Desde ahí, `xyz ⇒ 42`,
  mientras que `'xyz` sigue siendo el símbolo. `(symbol? xyz)` pregunta por el valor de `xyz`, que es
  un número, y responde `#f`; `(symbol? 'xyz)` pregunta por el símbolo, y responde `#t`.
- **Una variable cuyo valor es un símbolo.** `(define clima 'calor)` liga el nombre `clima` al
  símbolo `calor`. Ahora hay dos símbolos en juego, y la comilla decide cuál se usa: `clima ⇒ calor`
  busca el valor de la variable, mientras que `'clima ⇒ clima` es el símbolo que la nombra. Por eso
  `(equal? clima 'calor) ⇒ #t`, porque compara el valor de `clima` con el símbolo `calor`, y
  `(equal? 'clima 'calor) ⇒ #f`, porque compara dos símbolos distintos.

Sin el `define`, evaluar `xyz` da el error `variable no definida: xyz`: un símbolo sin comilla
siempre se busca como variable.

Para probar una variante: definir `color` como el símbolo `'rojo`, y preguntar `color`, `'color`,
`(symbol? color)` y `(eq? color 'rojo)`; después cambiar `eq?` por `=` y leer el mensaje de error.

::: haskell
Haskell controla los tipos **antes** de ejecutar: cada expresión tiene un tipo, que el compilador
deduce solo (**inferencia de tipos**), y un programa con un error de tipo no llega a ejecutarse. En
GHCi, `:t` responde el tipo de una expresión sin evaluarla.

```haskell
ghci> :t 'a'
'a' :: Char
ghci> :t True
True :: Bool
ghci> 2 ^ 100
1267650600228229401496703205376
ghci> (2 :: Int) ^ 100
0
ghci> 22 / 7 :: Rational
22 % 7
ghci> 22 / 7 :: Double
3.142857142857143
ghci> siguiente x = x + 1
ghci> siguiente 'a'
error: No instance for (Num Char) arising from a use of 'siguiente'
```

Los tipos se corresponden con los de Scheme. `Bool` son los booleanos y `Char`, los caracteres.
`Integer` son los enteros sin tope, como los exactos de Scheme, mientras que `Int` es un entero de
tamaño fijo, que se desborda: por eso `(2 :: Int) ^ 100` da 0. `Rational` son las fracciones
exactas, escritas con `%`, y `Double`, los inexactos. Scheme no tiene una división en tipos tan
fina: un número es un número, y la exactitud es un atributo de cada valor.

La diferencia de fondo está en el momento del control. En Scheme, `(siguiente #\a)` falla al
ejecutar la suma; en Haskell, `siguiente 'a'` se rechaza antes de ejecutar nada, porque `Char` no es
un tipo numérico. OCaml, un dialecto de ML, es todavía más estricto: ni siquiera mezcla enteros con
decimales, y tiene una suma para cada tipo.

```ocaml
# 'a';;
- : char = 'a'
# 7 / 2;;
- : int = 3
# 7.0 /. 2.0;;
- : float = 3.5
# 1 + 2.5;;
Error: This expression has type float but an expression was expected of type int
```

:::

Ejercicios de esta sección: [Práctica 1.2](./practica-1-2.md) (primero los ★).
