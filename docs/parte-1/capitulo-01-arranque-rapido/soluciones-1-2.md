---
search: false
---

# Soluciones de la sección 1.2

Soluciones de los ejercicios de la sección «[1.2 Datos simples](./seccion-1-2.md)» del [capítulo 1](./index.md): los
nueve de la [práctica](./practica-1-2.md), primero los tres marcados con ★. Cada bloque de
solución de código tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio; los
ejercicios de «predecir el valor» muestran su tabla con los valores.

En los ejercicios de esta sección, además del valor importa su **tipo**: si es un número, un
booleano, un carácter o un símbolo, y si un número es exacto o inexacto. Las respuestas se explican
a partir de dos reglas de la sección: cada operación controla el tipo de sus argumentos al
aplicarse, y basta un argumento inexacto para que el resultado sea inexacto.

## Ejercicio 1-2-01 — Aritmética exacta e inexacta {#ejercicio-1-2-01}

### Parte A

**Uno o ningún argumento.** `(+ 7) ⇒ 7`: la suma de un solo número es ese número. `(*) ⇒ 1`: sin
argumentos, el producto devuelve su elemento neutro, como `(+) ⇒ 0`. `(- 3) ⇒ -3` es el opuesto, y
`(/ 2) ⇒ 1/2` es el recíproco, una fracción exacta.

**El punto decimal.** `2.` es el número 2.0: un punto sin cifras detrás alcanza para que el número
sea inexacto. Por eso `(/ 2.) ⇒ 0.5`, el recíproco escrito como decimal.

**Varios argumentos.** `(- 20 4 1)` es 20 − 4 − 1 = 15. `(- 20 4. 1)` hace la misma cuenta, pero
uno de los argumentos es inexacto, y el resultado también: `15.0`. Para esta respuesta, `15` no
sirve.

**La división.** `(/ 9 6) ⇒ 3/2`: la fracción 9/6, simplificada. `(/ 9. 6) ⇒ 1.5`, el mismo valor
como decimal. `(/ 90 3 5 2)` divide de izquierda a derecha:

```text
90 ÷ 3 = 30
30 ÷ 5 = 6
6 ÷ 2  = 3
```

El resultado es el entero exacto `3`, porque todos los argumentos son exactos y la división da
justo.

**Una aproximación de π.** 22/7 es la aproximación de π que usaba Arquímedes. `(/ 22.0 7)` vale
`3.142857142857143`; π vale 3.14159…, así que la aproximación acierta dos decimales. No hace
falta copiar las dieciséis cifras: la página acepta un inexacto redondeado a seis cifras
significativas o más, como `3.142857`, y muestra entonces el valor completo. `3.14` no alcanza, y
una respuesta exacta, como `22/7`, no sirve, porque el valor es inexacto.

**El error.** `(+2 3)` parece una suma, pero falta el espacio entre el `+` y el 2. El intérprete lee
`+2` como el número 2, con signo positivo, y la forma queda como una combinación cuyo operador es
el número 2: `✗ no es un procedimiento: 2`. La respuesta es la palabra `error`.

### Parte B

Cada fila se responde eligiendo «exacto» o «inexacto» en el menú. Conviene armar una tabla con la exactitud de cada argumento y la del resultado:

| Expresión | Argumentos | Valor | Resultado |
|---|---|---|---|
| `(+ 1/2 1/3)` | exacto, exacto | `5/6` | exacto |
| `(+ 1/2 0.5)` | exacto, inexacto | `1.0` | inexacto |
| `(* 4 0.25)` | exacto, inexacto | `1.0` | inexacto |
| `(- 7 7)` | exacto, exacto | `0` | exacto |
| `(/ 7 2)` | exacto, exacto | `7/2` | exacto |
| `(/ 7.0 7)` | inexacto, exacto | `1.0` | inexacto |

La regla que se deduce: **el resultado de `+`, `-`, `*` y `/` es exacto si todos los argumentos son
exactos, e inexacto si alguno es inexacto**. No importa que el valor sea entero: `(* 4 0.25)` vale
uno, pero inexacto. Tampoco importa que la división de dos enteros no dé justo: `(/ 7 2)` es la
fracción exacta 7/2.

R5RS deja una excepción a criterio de cada intérprete: multiplicar por el cero exacto puede dar el
cero exacto, aunque el otro factor sea inexacto. Con `(* 0 2.5)`, el sitio responde `0.0` y DrRacket
responde `0`. Por eso el ejercicio no pregunta ese caso.

::: solucion 1-2-01
:::

## Ejercicio 1-2-02 — Distancia al origen {#ejercicio-1-2-02}

**Ejemplos primero.** La distancia del punto (3, 4) al origen es 5: es la hipotenusa de un
triángulo rectángulo cuyos catetos miden 3 y 4. Por el teorema de Pitágoras, la distancia del
punto (x, y) al origen es √(x² + y²). Para (5, 12): √(25 + 144) = √169 = 13; para (8, 15):
√(64 + 225) = √289 = 17.

**Un primer intento** escribe el resultado: `(define distancia 13)`. Con (5, 12), Verificar lo
acepta; pero el enunciado pide que la expresión siga valiendo cuando cambian `x` e `y`. Si
se cambian a 8 y 15, `distancia` sigue valiendo 13, y la prueba «distancia es la del punto (x, y)
definido» falla. Un número escrito a mano no sigue a las constantes.

**Un segundo intento** escribe la fórmula con `x` e `y`, pero se olvida de la raíz:

```scheme
(define x 5)
(define y 12)
(define distancia (+ (* x x) (* y y)))
distancia
```

Vale 169, el cuadrado de la distancia. Falta aplicar `sqrt` a la suma. Con la raíz, `distancia`
vale `13.0` en el sitio: `sqrt` devuelve un inexacto, como se vio en la sección 1.2. La prueba
compara con `=`, que no mira la exactitud, y acepta tanto `13.0` como el `13` que darían otros
intérpretes.

::: solucion 1-2-02
:::

### Otras soluciones

El cuadrado se puede escribir con `expt`, en lugar de multiplicar un número por sí mismo. La
sección 1.5 convierte esta expresión en un procedimiento que recibe las coordenadas (ejercicio
1-5-03); así no hace falta redefinir `x` e `y` para cada punto.

::: solucion 1-2-02 con-expt Con expt
:::

## Ejercicio 1-2-03 — Predicados de tipo {#ejercicio-1-2-03}

Antes de responder conviene anotar el valor y el tipo de cada nombre de la sesión: `n` vale 7, un
número; `par?` es un procedimiento; `dato-a` es la cadena `"q"`, `dato-b` es el símbolo `q` y
`dato-c` es el carácter `#\q`.

| Pregunta | Valor | Por qué |
|---|---|---|
| `(boolean? #f)` | `#t` | `#f` es un booleano, aunque sea el falso |
| `(boolean? (< 5 2))` | `#t` | la comparación vale `#f`, que es un booleano |
| `(boolean? (* 5 2))` | `#f` | el producto vale 10, un número |
| `(number? n)` | `#t` | `n` vale 7 |
| `(negative? n)` | `#f` | 7 no es negativo |
| `(odd? (+ n 1))` | `#f` | 8 es par |
| `(procedure? par?)` | `#t` | el valor de `par?` es un procedimiento |
| `(procedure? 'par?)` | `#f` | con comilla, `'par?` es un símbolo, no el procedimiento |
| `(complex? 3)` | `#t` | todo número real es complejo, con parte imaginaria 0 |
| `(real? (make-rectangular 1 2))` | `#f` | 1 + 2i tiene parte imaginaria |
| `(rational? 0.75)` | `#t` | 0.75 es la fracción 3/4, aunque esté escrito como decimal |
| `(integer? 4/2)` | `#t` | 4/2 vale 2, que es entero |
| `(integer? 2.5)` | `#f` | 2.5 no es entero |
| `(char? dato-a)` | `#f` | `"q"` es una cadena |
| `(string? dato-a)` | `#t` | |
| `(symbol? dato-b)` | `#t` | `'q` es un símbolo |
| `(char? dato-c)` | `#t` | `#\q` es un carácter |
| `(string? #\q)` | `#f` | un carácter no es una cadena de un carácter |
| `(number? 'setenta)` | `#f` | `'setenta` es un símbolo: la palabra no lo vuelve número |

Las tres últimas definiciones de la sesión escriben la letra q de tres maneras, y cada una es un
dato de otro tipo: con comillas dobles, una cadena; con una comilla, un símbolo; con `#\`, un
carácter. Los predicados preguntan por el valor, y no por cómo se escribió: `(integer? 4/2)` vale
`#t` porque 4/2 es el número 2.

**La pregunta 20: la respuesta es «no».** Las dos opciones que dicen «sí» suponen que `=` y `-`
devuelven `#f` cuando el argumento no es un número. No es así: fallan. Se puede probar en un bloque:

```scheme
(= 'calor 'calor)
```

El intérprete responde `=: argumento de tipo incorrecto (se esperaba number): calor`, y lo mismo
pasa con `(- "a" "a")`. Un procedimiento escrito con esas operaciones daría `#t` para un número y
un error para todo lo demás, nunca `#f`. Las operaciones aritméticas solo saben trabajar con
números; para distinguir un número de lo que no lo es hace falta una operación que acepte
cualquier valor y conteste sí o no, y esa operación es justamente `number?`. Por eso tiene que
venir con el lenguaje, como `symbol?`, `string?` y los demás predicados de tipo: ninguno se puede
escribir a partir de los otros procedimientos. En cambio, una vez que se tiene `number?`, otros
predicados sí se escriben con él; por ejemplo, el que pregunta si un valor es un número positivo
necesita primero `number?` y después `>`, como se verá en la sección 1.6.

::: solucion 1-2-03
:::

## Ejercicio 1-2-04 — Funciones matemáticas predefinidas {#ejercicio-1-2-04}

### Parte A

Cada fórmula se traduce de afuera hacia adentro: la operación principal es el operador de la
combinación, y sus partes son los operandos.

| Fórmula | En Scheme | Valor |
|---|---|---|
| \|a² − b²\| | `(abs (- (* a a) (* b b)))` | \|4 − 9\| = 5 |
| √(b² − 4ac) | `(sqrt (- (* b b) (* 4 a c)))` | √(9 + 32) = √41 ≈ 6.4031 |
| (3a − 2b + c)² | `(expt (+ (* 3 a) (* -2 b) c) 2)` | (6 − 6 − 4)² = 16 |
| ln(e elevado a la a) | `(log (exp a))` | 2.0 |
| (a + b) elevado a la c | `(expt (+ a b) c)` | 5⁻⁴ = 1/625 |
| sen(π/2) | `(sin (/ pi 2))` | 1.0 |
| arco tangente de a/b | `(atan a b)` | ≈ 0.5880 |
| mínimo de 2a, 3b y 4c | `(min (* 2 a) (* 3 b) (* 4 c))` | mín(4, 9, −16) = −16 |

Algunas traducciones merecen un comentario.

- **El discriminante.** En b² − 4ac, el producto 4ac es un solo término. Un primer intento lo parte
  en dos:

  ```scheme
  (define a 2)
  (define b 3)
  (define c -4)
  (sqrt (- (* b b) (* 4 a) c))
  ```

  Ese bloque calcula √(9 − 8 − (−4)) = √5, porque `-` resta cada argumento por separado. Los tres
  factores de 4ac van juntos en un solo `*`: `(* 4 a c)`.
- **El cuadrado.** R5RS no tiene una función `square`, aunque algunos intérpretes la traen. Se
  escribe `(expt x 2)`, o se multiplica el número por sí mismo.
- **Una potencia negativa.** `(expt 5 -4)` es 1/5⁴ = 1/625, y el resultado es exacto, porque la base
  y el exponente lo son.
- **`exp` y `log`.** Son inversas: `(log (exp a))` vuelve a dar 2, pero como `2.0`, porque `exp`
  devuelve un inexacto. `log` es el logaritmo natural, en base e.
- **`atan` con dos argumentos.** `(atan a b)` es el arco tangente de a/b. Con un argumento,
  `(atan (/ a b))` da lo mismo cuando b es positivo. Los dos argumentos sirven para distinguir el
  cuadrante cuando b es negativo.

### Parte B

| Expresión | Valor | Por qué |
|---|---|---|
| `(floor -2.7)` | `-3.0` | el entero inmediato inferior: hacia −∞ |
| `(ceiling -2.7)` | `-2.0` | el entero inmediato superior: hacia +∞ |
| `(truncate -2.7)` | `-2.0` | se descartan los decimales: hacia el 0 |
| `(round -2.5)` | `-2.0` | −2.5 está justo entre −3 y −2, y se elige el par |
| `(round 7.5)` | `8.0` | entre 7 y 8, se elige el par |
| `(modulo 13 -4)` | `-3` | resto con el signo del divisor: 13 = (−4)·(−4) + (−3) |
| `(remainder 13 -4)` | `1` | resto con el signo del dividendo: 13 = (−3)·(−4) + 1 |
| `(gcd 12 18 -30)` | `6` | el mayor número que divide a los tres; nunca es negativo |

Hay dos detalles fáciles de pasar por alto.

- **La exactitud.** `floor`, `ceiling`, `truncate` y `round` devuelven un entero, pero inexacto si
  el argumento lo es: la respuesta es `-3.0`, no `-3`.
- **Los negativos.** Con números positivos, `floor` y `truncate` coinciden, y también `modulo` y
  `remainder`. Las diferencias aparecen solo con negativos, y por eso el ejercicio los usa.

::: solucion 1-2-04
:::

### Otras soluciones

Las fórmulas admiten muchas escrituras equivalentes. La alternativa escribe los cuadrados con
`expt` o con un producto, la potencia negativa como un cociente, `(/ 1 (expt (+ a b) (- c)))`,
y el arco tangente con un solo argumento. Las pruebas comparan valores, así que aceptan todas.

::: solucion 1-2-04 otras-formas Otras escrituras
:::

## Ejercicio 1-2-05 — Literales con y sin comilla {#ejercicio-1-2-05}

| Expresión | Valor | Por qué |
|---|---|---|
| `#f` | `#f` | un booleano se evalúa a sí mismo |
| `7` | `7` | un número se evalúa a sí mismo |
| `12.50` | `12.5` | el mismo número; el intérprete no escribe el cero final |
| `"un ejemplo"` | `"un ejemplo"` | una cadena se evalúa a sí misma |
| `'dato` | `dato` | la comilla devuelve el símbolo sin evaluarlo |
| `(quote dato)` | `dato` | es la misma expresión, escrita sin abreviar |
| `dato` | error | sin comilla, `dato` es una variable, y no está definida |
| `'#f` | `#f` | citar un dato autoevaluado no cambia nada |
| `(quote 7)` | `7` | ídem |
| `'"un ejemplo"` | `"un ejemplo"` | ídem |
| `(* 2 3)` | `6` | una combinación |
| `'(* 2 3)` | `(* 2 3)` | con comilla, una lista de tres elementos: no se evalúa |
| `'(lunes martes miercoles)` | `(lunes martes miercoles)` | una lista de tres símbolos |
| `''dato` | `(quote dato)` | ver abajo |

**La comilla doble.** `''dato` es `(quote (quote dato))`. La comilla de afuera devuelve su operando
sin evaluarlo, y su operando es `(quote dato)`: una lista de dos símbolos, `quote` y `dato`. El
intérprete la escribe `(quote dato)`. Como respuesta sirven `(quote dato)` y también `'dato`: el
lector lee las dos escrituras como el mismo dato. La sección 1.4 vuelve sobre este caso.

**El error.** La pregunta 7 es la única que da un error: `variable no definida: dato`. Las preguntas
5 y 6 muestran cómo evitarlo cuando lo que se quiere es el símbolo.

::: solucion 1-2-05
:::

## Ejercicio 1-2-06 — El orden de una suma inexacta {#ejercicio-1-2-06}

**Un número grande y uno pequeño.** Un inexacto tiene unas 16 cifras decimales significativas. El
número 10¹⁶ tiene 17 cifras, y a esa altura los inexactos no están a distancia 1 sino a distancia 2
uno del otro: 10¹⁶ + 1 no se puede representar, y se redondea a 10¹⁶. Con eso, cada suma depende de
qué se suma primero.

```text
(+ 1e16 -1e16 1.0)    (1e16 + -1e16) + 1.0  =  0.0 + 1.0   = 1.0
(+ 1e16 1.0 -1e16)    (1e16 + 1.0) + -1e16  =  1e16 - 1e16 = 0.0
(+ 1.0 1e16 -1e16)    (1.0 + 1e16) + -1e16  =  1e16 - 1e16 = 0.0
```

La pregunta 5 lo confirma: `(= (+ 1e16 1.0) 1e16) ⇒ #t`. El 1 se pierde en cuanto se suma al
número grande. Con exactos no se pierde nada: `(+ 10000000000000000 1 -10000000000000000) ⇒ 1`, en
cualquier orden.

**Decimales.** `(+ 0.1 0.2)` vale `0.30000000000000004`, no 0.3, y por eso
`(= (+ 0.1 0.2) 0.3) ⇒ #f`. Los mismos tres números, sumados en dos órdenes, dan
`0.6000000000000001` y `0.6`: la comparación de la pregunta 7 vale `#f`. Con las fracciones 1/10, 2/10 y 3/10 las dos sumas dan
3/5 exacto, y la pregunta 8 vale `#t`.

**Potencias de 2.** 0.5, 0.25 y 0.125 son 1/2, 1/4 y 1/8: tienen una escritura binaria finita y se
guardan sin error. Sus sumas también, así que la pregunta 9 vale `#t`. El problema no es que los
números sean inexactos, sino que haya que redondearlos.

La conclusión es que **la suma de inexactos no es asociativa**: (a + b) + c puede ser distinto de
a + (b + c). Con exactos, la suma es asociativa, como en matemática.

::: solucion 1-2-06
:::

## Ejercicio 1-2-07 — El costo de cada clase {#ejercicio-1-2-07}

### Parte A

**Ejemplos primero.** Los gastos suman 1.200.000 + 450.000 + 300.000 + 50.000 = 2.000.000 pesos.
Las clases del cuatrimestre son 32 por materia y 5 materias: 160 clases. Cada clase cuesta
2.000.000 / 160 = 12.500 pesos.

**Un primer intento** divide el total solo por las clases de una materia:

```scheme
(define arancel 1200000)
(define alojamiento 450000)
(define comida 300000)
(define otros-gastos 50000)
(define clases-por-materia 32)
(define materias 5)
(/ (+ arancel alojamiento comida otros-gastos) clases-por-materia)
```

Vale 62.500: el costo de un día en que se asiste a todas las materias, no el de una clase. Falta
multiplicar las clases por las materias. Con `(* clases-por-materia materias)` en el divisor, el
valor es `12500`.

Como `/` divide de izquierda a derecha, `(/ total clases-por-materia materias)` también da 12.500:
dividir por 32 y después por 5 es dividir por 160. Las dos escrituras son correctas; la del
producto dice mejor qué se calcula.

**Una ambigüedad.** El enunciado pide no escribir números a mano, pero `(/ 2000000 160)` vale lo
mismo, y Verificar no puede distinguirlo: compara valores. La diferencia aparece cuando cambia un
dato. Si el arancel sube, la versión con nombres se actualiza sola, y la de los números hay que
volver a calcularla.

### Parte B

Con 4 materias, las clases son 32 · 4 = 128, y cada una cuesta 2.000.000 / 128 = 15.625 pesos: más
que antes, porque los mismos gastos se reparten entre menos clases. La expresión es la de la parte
A con `4` en lugar de `materias`.

::: solucion 1-2-07
:::

### Otras soluciones

La suma de los gastos aparece dos veces. La alternativa le da un nombre, `gasto-total`, y escribe
cada costo como un cociente corto. La sección 1.7 presenta `let`, que da nombres locales sin
definirlos en todo el programa.

::: solucion 1-2-07 por-pasos Por pasos
:::

## Ejercicio 1-2-08 — Una suma que da error de tipo {#ejercicio-1-2-08}

- **Hueco 1.** `+` solo acepta números. Cualquier dato de otro tipo produce el error: un símbolo,
  como `'cuatro`, un carácter, como `#\4`, o un booleano. El carácter `#\4` es una trampa
  interesante: se ve como un 4, pero es un carácter, y `+` lo rechaza.
- **Hueco 2.** La suma tiene que valer 8.5 = 3 + 5 + 0.5. Sirve `0.5`, y también `1/2`: la suma da
  entonces `17/2`, que es 8.5 exacto. La prueba compara con `=`, que no mira la exactitud, así que
  acepta las dos. Si comparara con `eqv?`, solo aceptaría `0.5`.
- **Hueco 3.** `(not hueco-3)` vale `#t` solo cuando `hueco-3` es `#f`, el único valor falso. Un
  primer intento con `0`, que en C es falso, da `(not 0) ⇒ #f`, y la prueba falla. También sirve
  una expresión que valga `#f`, como `(< 2 1)`.
- **Hueco 4.** `char-upcase` solo acepta caracteres: sirven un símbolo como `'a`, un número como
  `65` o una cadena.
- **Hueco 5.** `(* 2 hueco-5)` vale 1 cuando el hueco es un medio: `1/2` da `1` y `0.5` da `1.0`.

::: solucion 1-2-08
:::

### Otras soluciones

Cada hueco con error admite cualquier dato del tipo equivocado. La alternativa usa el carácter
`#\4`, la fracción `1/2`, la comparación `(< 2 1)`, el número `65` y el decimal `0.5`.

::: solucion 1-2-08 otros-valores Con otros valores
:::

## Ejercicio 1-2-09 — Mayúsculas en los símbolos {#ejercicio-1-2-09}

### Parte A

El intérprete del sitio distingue mayúsculas de minúsculas en los símbolos, como R7RS y Racket.
DrRacket con el lenguaje R5RS no las distingue, y allí `(eq? 'Hola 'hola) ⇒ #t`.

| Expresión | Valor | Por qué |
|---|---|---|
| `(eq? 'hola 'hola)` | `#t` | el mismo nombre es el mismo símbolo |
| `(eq? 'Hola 'hola)` | `#f` | la H mayúscula hace otro nombre |
| `(eq? 'HOLA 'HOLA)` | `#t` | los dos están escritos igual |
| `(eq? 'abc 'aBc)` | `#f` | difieren en una letra |
| `(symbol? 'Hola)` | `#t` | las mayúsculas no impiden que sea un símbolo |
| `(equal? '(Ana Luis) '(ana luis))` | `#f` | las listas tienen símbolos distintos |
| `(char=? #\H #\h)` | `#f` | son dos caracteres distintos |
| `(char-ci=? #\H #\h)` | `#t` | la comparación no distingue mayúsculas |

En los caracteres no hay diferencias entre intérpretes: todos distinguen `#\H` de `#\h`, y para
compararlos sin distinguir está `char-ci=?`.

### Parte B

R5RS establece que en los nombres no se distinguen mayúsculas de minúsculas, salvo dentro de los
caracteres y las cadenas. Un intérprete que lo sigue al pie de la letra lee `Hola` y `hola` como el
mismo símbolo, y responde `#t`. Esta parte se responde en un menú, porque el intérprete del sitio
no puede mostrar ese valor. Por eso el curso escribe todos los nombres en minúsculas: el código
vale lo mismo con las dos reglas.

::: solucion 1-2-09
:::
