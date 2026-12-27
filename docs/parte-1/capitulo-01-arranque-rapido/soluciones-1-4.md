---
search: false
---

# Soluciones de la sección 1.4

Soluciones de los ejercicios de la sección «[1.4 Formas](./seccion-1-4.md)» del [capítulo 1](./index.md): los doce
de la [práctica](./practica-1-4.md), primero los tres marcados con ★. Cada bloque de solución
tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio.

Casi todas las respuestas salen de cuatro reglas de la sección:

- una combinación evalúa su operador y sus operandos, y aplica el valor del operador a los valores
  de los operandos;
- `quote` devuelve su operando sin evaluar nada de lo que tiene adentro, y `'E` es la lista
  `(quote E)`;
- una forma especial tiene su propia regla, que dice qué partes se evalúan;
- en una cuasicita, solo se evalúa lo que sigue a una coma, y `,@` pone los elementos de una lista.

## Ejercicio 1-4-01 — De infija a prefija {#ejercicio-1-4-01}

**El método.** En una fórmula infija se busca la operación que se hace **última**: esa es la que va
primero en la notación prefija, y sus operandos son las partes de la fórmula que quedan a cada lado.
Cada parte se traduce de la misma manera, hasta llegar a números.

**Fórmula 1, (3 + 5) × (7 − 2).** Lo último que se hace es multiplicar, porque los paréntesis
obligan a sumar y a restar antes. La multiplicación tiene dos operandos, la suma y la resta:

```text
(* (+ 3 5) (- 7 2))
= (* 8 5)
= 40
```

**Fórmula 2, (1/2 + 3/4) ÷ (2/3 − 1/6).** La última operación es la división:
`(/ (+ 1/2 3/4) (- 2/3 1/6))`. Las fracciones se escriben como racionales exactos, `1/2`, y el
resultado es exacto: `(/ 5/4 1/2) ⇒ 5/2`. Si se escribe `0.5` en lugar de `1/2`, el valor es `2.5`,
inexacto, y la prueba «exacto» falla.

**Fórmula 3, −2.5 × 4 + 1.5 × (−6).** Sin paréntesis, la multiplicación se hace antes que la suma, así
que la última operación es la suma, y sus operandos son los dos productos:
`(+ (* -2.5 4) (* 1.5 -6)) ⇒ -19.0`. Un número negativo se escribe con su signo pegado, `-6`. Con
decimales, el resultado es inexacto.

**Fórmula 4, 1 + 1 ÷ (1 + 1 ÷ (1 + 1/2)).** Es una fracción continua, y se traduce de afuera hacia
adentro: una suma de 1 y un cociente, cuyo divisor es otra suma de 1 y un cociente, y así.

```text
(+ 1 (/ 1 (+ 1 (/ 1 (+ 1 1/2)))))
= (+ 1 (/ 1 (+ 1 (/ 1 3/2))))
= (+ 1 (/ 1 (+ 1 2/3)))
= (+ 1 (/ 1 5/3))
= (+ 1 3/5)
= 8/5
```

**Fórmula 5.** La raya de fracción es la última operación, una división cuyo dividendo es la línea de
arriba y cuyo divisor es la de abajo. Arriba, `6 + 3 + (…)` es una sola suma de tres operandos, porque
`+` acepta cualquier cantidad. Abajo, un producto de tres. El resultado es `-49/72`, exacto.

```scheme
(/ (+ 6 3 (- 4 (- 2 (+ 5 1/3))))
   (* 2 (- 7 3) (- 1 4)))
```

**Las raíces.** La fórmula cuadrática tiene una raya de fracción, que es lo último, así que empieza
con `/`. Un primer intento traduce la línea como se lee, sin la raya:

```scheme
(define a 2)
(define b -7)
(define c 3)
(+ (- b) (/ (sqrt (- (* b b) (* 4 a c))) (* 2 a)))
```

Vale `8.25`, y no es una raíz: con 2·x² − 7·x + 3, el valor 8.25 da 81.375, no 0. La expresión divide
solo la raíz cuadrada por 2·a, como si la fórmula fuera −b + √(b² − 4ac) / (2a). La raya alcanza al
numerador entero, así que la división tiene que envolver la suma:

```scheme
(define a 2)
(define b -7)
(define c 3)
(/ (+ (- b) (sqrt (- (* b b) (* 4 a c))))
   (* 2 a))
```

Ahora vale `3.0`. Con la resta en lugar de la suma, la otra raíz vale `0.5`. `(- b)` es el opuesto de
`b`, y `(* 4 a c)` multiplica los tres factores en una sola combinación. Los dos valores son
inexactos, porque en el intérprete del sitio `sqrt` da un resultado inexacto (sección 1.2); otro
intérprete puede dar `3` y `1/2` exactos, y las pruebas usan `probar-aprox` para aceptar los dos.

**Lo que Verificar no ve.** Las pruebas comparan cada valor con el de la fórmula y comprueban que las
raíces anulen el polinomio con los `a`, `b` y `c` del bloque. Un número escrito a mano, como `40` o
`3.0`, pasaría: que la expresión haga todas las operaciones lo controla quien resuelve. Para probar
las raíces con otros datos, se pueden cambiar `a`, `b` y `c`: con 1, −5 y 6, las raíces son 3 y 2.

::: solucion 1-4-01
:::

### Otras soluciones

El discriminante, b² − 4ac, aparece dos veces. La alternativa le da un nombre con `define`, uno de
los medios de abstracción de la sección, y escribe cada raíz con él. La sección 1.7 muestra cómo darle
un nombre local con `let`, sin que quede definido para todo el programa.

::: solucion 1-4-01 con-discriminante Con un nombre para el discriminante
:::

## Ejercicio 1-4-02 — Datos citados, reescritos {#ejercicio-1-4-02}

**Con `list`.** Cada par de paréntesis del dato se convierte en una llamada a `list`, y cada elemento
se escribe como una expresión que vale ese elemento. Los números, las cadenas y los booleanos se
evalúan a sí mismos, así que se escriben igual. Los símbolos no: hay que citarlos, uno por uno.

El dato 1 es una lista plana: `(list 1 "uno" 2 #f 3 "tres")`. El dato 2 tiene tres sublistas, y cada
una es otro `list`: `(list (list "ana" 31) (list "beto" 27) (list "carla" 45))`.

En el dato 3, un primer intento olvida citar los símbolos:

```text
(list semaforo (list (list inicial rojo)))
```

El intérprete responde `variable no definida: semaforo`: sin la comilla, `semaforo` es un nombre, y
`list` evalúa sus argumentos. Con cada símbolo citado:

```scheme
(list 'semaforo
      (list (list 'inicial 'rojo))
      (list 'cambio (list (list 'de 'rojo) (list 'a 'verde))))
```

Los paréntesis dobles de `((inicial rojo))` son dos listas: una lista de un elemento, cuyo elemento es
la lista `(inicial rojo)`. Por eso hay dos `list` seguidos.

**Con `cons`.** Una lista de n elementos son n `cons` y un `'()` al final (sección 1.3). El dato 1
tiene seis elementos, así que lleva seis `cons`. En el dato 2, un primer intento escribe cada sublista
como un solo `cons`:

```scheme
(cons (cons "ana" 31) (cons (cons "beto" 27) (cons (cons "carla" 45) '())))
```

Vale `(("ana" . 31) ("beto" . 27) ("carla" . 45))`: cada sublista quedó como un par con punto, porque
su cdr es un número y no una lista. `("ana" 31)` tiene dos elementos, y lleva dos `cons`:
`(cons "ana" (cons 31 '()))`.

El dato 3 se arma igual, nivel por nivel. Conviene escribir primero el esqueleto de afuera, con tres
elementos, y después reemplazar cada elemento por su propia lista de `cons`; la solución está
sangrada para que se vea cada nivel.

**Lo que Verificar no ve.** Las pruebas comparan cada valor con el dato citado. Copiar el dato citado
pasaría todas las pruebas: que se use solo `list` o solo `cons`, y ninguna lista citada, lo controla
quien resuelve.

::: solucion 1-4-02
:::

## Ejercicio 1-4-03 — Predecir citas {#ejercicio-1-4-03}

### Parte A

| Expresión | Valor | Por qué |
|---|---|---|
| `(cons 'cabeza 'cola)` | `(cabeza . cola)` | el cdr es un símbolo, no una lista: queda el punto |
| `(list 'esto '(es raro))` | `(esto (es raro))` | dos elementos; el segundo es una lista |
| `(cons 'es '(raro esto?))` | `(es raro esto?)` | `es` al frente de la lista; `esto?` es un símbolo |
| `(quote (* 6 7))` | `(* 6 7)` | la lista sin evaluar |
| `(cons '* '(6 7))` | `(* 6 7)` | el símbolo `*` al frente de `(6 7)` |
| `(car '(* 6 7))` | `*` | el símbolo, no el procedimiento |
| `(cdr '(* 6 7))` | `(6 7)` | el resto de la lista |
| `list` | procedimiento | un nombre ligado a un procedimiento primitivo |
| `(quote list)` | `list` | el nombre mismo, un símbolo |
| `(* '6 '7)` | `42` | citar un número no lo cambia |
| `(* (car '(6 7)) (cadr '(6 7)))` | `42` | el primero por el segundo |
| `((car (list * +)) 6 7)` | `42` | el operador vale el procedimiento de multiplicar |
| `((car '(* +)) 6 7)` | error | el operador vale el **símbolo** `*` |
| `(list (list 'gaucho))` | `((gaucho))` | una lista cuyo único elemento es la lista `(gaucho)` |
| `(cadr '((sol luna) (dia noche)))` | `(dia noche)` | el segundo elemento es una lista |
| `(pair? (car '(una lista corta)))` | `#f` | el car es el símbolo `una`, que no es un par |

**Las preguntas 4 y 5** dan el mismo dato por dos caminos: la cita lo escribe entero, y `cons` lo arma
con un símbolo citado y una lista citada. **Las preguntas 8 y 9** muestran el nombre y la cosa
nombrada: `list` vale el procedimiento, y `'list` es el símbolo.

**Las preguntas 12 y 13** se parecen mucho, y valen cosas muy distintas. `(list * +)` evalúa sus
argumentos: es una lista de dos **procedimientos**, y su car es el de multiplicar. `'(* +)` no evalúa
nada: es una lista de dos **símbolos**, y su car es el símbolo `*`. Un símbolo no se puede aplicar, y
el intérprete responde `✗ no es un procedimiento: *`, que se lee como si fuera el procedimiento, pero
es el nombre.

### Parte B

Con `n` ligado a 9, la regla es la de la sección: `n` sin comilla vale 9, `'n` es el símbolo, y dentro
de una lista citada nada se evalúa.

| Expresión | Valor | Por qué |
|---|---|---|
| `(list 'n n)` | `(n 9)` | el nombre y su valor |
| `'(n n)` | `(n n)` | la cita alcanza a los dos |
| `(list n '(n))` | `(9 (n))` | el valor, y una lista citada que contiene el nombre |
| `(car '(list n))` | `list` | la llamada citada es un dato, y su car es un símbolo |
| `(list 'list n)` | `(list 9)` | una llamada armada como dato, con el valor de `n` |

La última respuesta parece una llamada a `list`, pero es un dato: una lista de dos elementos, el
símbolo `list` y el número 9.

### Parte C

Toda la parte gira alrededor de `(list + 2 3)`. `list` es un procedimiento, así que evalúa sus tres
argumentos antes de armar la lista. `+` es un nombre, y su valor es el procedimiento de sumar; `2` y
`3` valen ellos mismos. La lista resultante tiene tres elementos, y el primero es el procedimiento,
no el símbolo. El intérprete la escribe `(#<procedure> 2 3)`, una escritura que no se puede leer de
vuelta: no hay manera de escribir ese valor como dato citado, y por eso el ejercicio pregunta por
sus partes.

| Expresión | Valor | Por qué |
|---|---|---|
| `(car (list + 2 3))` | un procedimiento | el valor del nombre `+` |
| `(car (list '+ 2 3))` | `+` | con la comilla, `list` recibe el símbolo |
| `(cdr (list + 2 3))` | `(2 3)` | el resto de la lista: dos números |
| `(list '+ (* 2 3) '(* 2 3))` | `(+ 6 (* 2 3))` | el símbolo, un producto evaluado y uno citado |

Para obtener la lista `(+ 2 3)`, la que empieza con el símbolo, hay tres caminos: citarla entera,
`'(+ 2 3)`; citar solo el operador, `(list '+ 2 3)`; o agregarlo con `cons`, `(cons '+ (list 2 3))`.
La última pregunta muestra la utilidad de mezclar: el primer elemento citado, el segundo calculado
y el tercero citado otra vez.

::: solucion 1-4-03
:::

## Ejercicio 1-4-04 — ¿Expresión, definición o error? {#ejercicio-1-4-04}

El enunciado clasifica cada frase por lo que hace el intérprete con ella, no solo por su forma
escrita. Un error de sintaxis, como un `define` mal escrito, y un error al evaluar, como aplicar un
número, cuentan los dos como `error`.

| Frase | Clase | Por qué |
|---|---|---|
| `x` | expresión | un nombre ligado: vale 5 |
| `(= y 2)` | expresión | una combinación: vale `#t` |
| `(not (= y 2))` | expresión | vale `#f` |
| `(= (= y 2) 0)` | error | `(= y 2)` vale `#t`, y `=` solo compara números |
| `(3 + 4)` | error | el operador es 3, que no es un procedimiento |
| `number?` | expresión | un nombre ligado a un procedimiento |
| `(x)` | error | el operador vale 5, que no es un procedimiento |
| `(+ 1 (not x))` | error | `(not x)` vale `#f`, y `+` solo suma números |
| `(+ 1 2 3)` | expresión | vale 6 |
| `(define z (* x y))` | definición | liga `z` a 10 |
| `(define "z" 3)` | error | lo que se define tiene que ser un nombre, no una cadena |
| `(define f (lambda (u) u))` | definición | liga `f` a un procedimiento |
| `(define g (lambda (u) w))` | definición | ver abajo |
| `(define h (lambda () 10))` | definición | un procedimiento sin parámetros |
| `(define k (lambda ("u") u))` | error | un parámetro tiene que ser un nombre |
| `(define m (lambda (u u) u))` | error | dos parámetros con el mismo nombre |
| `'(define p 3)` | expresión | una lista citada: vale `(define p 3)`, y no define nada |
| `(if (> x y) 'mayor 'menor 'igual)` | error | `if` lleva una condición y dos ramas, no tres |
| `(define n (lambda (* u 2)))` | error | ver abajo |
| `((lambda (u) u))` | error | el procedimiento pide un argumento y no recibe ninguno |
| `(lambda (u) (u u))` | expresión | vale un procedimiento: el cuerpo no se evalúa todavía |

**La frase 13.** `w` no está definido, y aun así la definición se acepta. `lambda` no evalúa su cuerpo
al armar el procedimiento, así que nadie busca `w` todavía. El error aparece cuando se aplica `g`:
`(g 1)` responde `variable no definida: w`.

**Las frases 18 a 21.** Las tres primeras dan error por razones distintas, y la 19 es la
trampa del ejercicio: se parece a una definición correcta. El `if` de la 18
tiene una rama de más: quien lo escribió pensaba en tres casos (mayor, menor, igual), pero `if`
elige solo entre dos, y la forma no se puede leer; el sitio responde
`source expression failed to match any pattern`. En la 19, `lambda` toma `(* u 2)` como su lista de
parámetros, porque es lo primero que recibe, y se queda sin cuerpo; además, `2` no puede ser un
parámetro. Se olvidó la lista `(u)`: lo que se quería era `(lambda (u) (* u 2))`. El sitio responde
`lambda: bad lambda`. La 20 está bien escrita, pero aplica un procedimiento de un parámetro a
ninguno, y falla al evaluar: `cantidad incorrecta de argumentos`. La 21, en cambio, es una
expresión correcta, aunque su cuerpo no tenga sentido para casi ningún argumento: `(u u)` aplica `u`
a sí mismo, y eso solo se intentaría al llamarla. Que una forma se pueda evaluar sin error no
dice nada sobre si sirve para algo.

**Las frases 3 y 4.** Las dos comparan con el resultado de `(= y 2)`, que es un booleano. `not`
acepta un booleano, y `=` no: la comparación de un booleano con un número es un error.

**Comparación con HtDP.** Las fuentes de este ejercicio usan los lenguajes de enseñanza de *How to
Design Programs*, más estrictos que Scheme: en ellos, `number?` sola o `(x)` se rechazan antes de
evaluar, porque esos lenguajes exigen que el operador sea un nombre de función. Scheme acepta las dos
formas como expresiones, y la segunda falla solo al aplicar 5. Lo mismo pasa con la frase 13: esos
lenguajes, y también un módulo `#lang racket`, la rechazan antes de evaluar porque `w` no está
definido, mientras que Scheme la acepta y falla solo al aplicar `g`.

::: solucion 1-4-04
:::

## Ejercicio 1-4-05 — ¿Falta una comilla? {#ejercicio-1-4-05}

| Expresión | Valor | Por qué |
|---|---|---|
| `(cons dia '(martes))` | `(lunes martes)` | `dia` vale `lunes` |
| `(cons 'dia '(martes))` | `(dia martes)` | el nombre, citado |
| `(cons lunes '(martes))` | error | `lunes` es un nombre sin definir: falta la comilla |
| `(cons 'lunes (martes))` | error | `(martes)` es una combinación, y `martes` no está definido |
| `(list 'dia dia)` | `(dia lunes)` | el nombre y su valor |
| `(car '(dia))` | `dia` | dentro de la cita, `dia` no se evalúa |
| `(car (dia))` | error | `(dia)` aplica `lunes`, que no es un procedimiento |
| `(cons 'domingo ''())` | `(domingo quote ())` | ver abajo |
| `(length '(cons 1 '()))` | `3` | ver abajo |
| `(+ '1 '2)` | `3` | citar un número no lo cambia |
| `('+ 1 2)` | error | el operador es el símbolo `+`, no el procedimiento: sobra la comilla |
| `(equal? '(1 2) (list 1 2))` | `#t` | las dos son la lista `(1 2)` |
| `(equal? '(1 2) '(list 1 2))` | `#f` | la segunda es una lista de tres elementos |
| `(equal? '(1 2) (list (1) 2))` | error | `(1)` aplica el número 1 |

**La pregunta 8.** Sobra una comilla. `''()` se lee `(quote (quote ()))`, y su valor es la lista
`(quote ())`, de dos elementos, no la lista vacía. `cons` agrega `domingo` al frente, y el resultado
es una lista de tres elementos: `domingo`, `quote` y `()`.

**La pregunta 9.** Dentro de la cita nada se evalúa, tampoco la comilla de `'()`, que el lector
convirtió en `(quote ())`. La lista citada tiene tres elementos: el símbolo `cons`, el número 1 y la
lista `(quote ())`.

**La pregunta 14.** `equal?` es un procedimiento, así que sus argumentos se evalúan antes de
comparar. El segundo es `(list (1) 2)`, y `(1)` es una combinación cuyo operador es un número: el
error aparece antes de que `equal?` llegue a comparar nada.

::: solucion 1-4-05
:::

## Ejercicio 1-4-06 — ¿Cuáles son formas especiales? {#ejercicio-1-4-06}

### Parte A

Una prueba práctica: escribir el nombre solo y pulsar **Ejecutar**. Un procedimiento es un valor, y
el intérprete responde `#<procedure>`; una forma especial no tiene valor, y el nombre solo da un error
de sintaxis.

| Operador | Clase | Por qué |
|---|---|---|
| `+` | procedimiento | evalúa todos sus operandos y los suma |
| `sqrt` | procedimiento | ídem, con un operando |
| `=` | procedimiento | compara los valores de todos sus operandos |
| `not` | procedimiento | recibe un valor y responde su negación |
| `remainder` | procedimiento | el resto de dividir dos valores |
| `and` | forma especial | se detiene en el primer operando falso, sin evaluar los demás |
| `odd?` | procedimiento | pregunta por el valor de su operando |
| `if` | forma especial | evalúa una sola de sus dos ramas |

`not` suele confundirse con `and` y `or`, pero no necesita dejar nada sin evaluar: su único operando
siempre hace falta. Por eso puede ser un procedimiento.

### Parte B

| Afirmación | Respuesta | Por qué |
|---|---|---|
| `if` evalúa siempre sus tres operandos | falsa | evalúa la condición y una sola rama |
| `null?` es una forma especial | falsa | es un procedimiento: su operando siempre se evalúa |
| `(cuadrado (car '()))` da un error antes de calcular | verdadera | los operandos se evalúan antes de aplicar |
| `quote` es un procedimiento | falsa | si lo fuera, evaluaría su operando |
| `(and #f (car '()))` da un error | falsa | `and` se detiene en `#f` y vale `#f` |
| el nombre de una forma especial tiene un valor | falsa | `if` solo da un error de sintaxis |
| `define` no evalúa el nombre que define | verdadera | si lo evaluara, el nombre tendría que estar definido antes |
| `(null? '())` y `(null? ())` valen lo mismo | falsa | `()` sin comilla no es una expresión, y da un error |
| toda forma con paréntesis es una combinación | falsa | las formas especiales también llevan paréntesis |
| el operador se evalúa como los operandos | verdadera | por eso puede ser una combinación, como en `((car (list max min)) 3 8)` |

**La afirmación 11.** No importa qué haga `cuadrado`: es un procedimiento, y la combinación evalúa
`(car '())` antes de aplicarlo. El error aparece antes de que el cuerpo de `cuadrado` empiece. Esa es
la diferencia con `if` y `and`, que existen como formas especiales para poder dejar partes sin
evaluar.

### Parte C

La clase se decide mirando la forma escrita, sin evaluarla: primero si es un átomo o una lista, y
si es una lista, por su primer elemento.

| Expresión | Clase | Por qué |
|---|---|---|
| `1810` | autoevaluada | un número |
| `#f` | autoevaluada | un booleano, aunque sea el falso |
| `'ceibo` | cita | la comilla abrevia `(quote ceibo)` |
| `cdr` | nombre | un símbolo sin comilla: su valor es un procedimiento |
| `(lambda (x) (* x x))` | forma especial | empieza con la palabra clave `lambda` |
| `((lambda (x) (* x x)) 9)` | combinación | el primer elemento es una lista, no una palabra clave |
| `(if (> 3 2) 'si 'no)` | forma especial | empieza con `if` |
| `(cdr '(ceibo tala))` | combinación | empieza con un nombre ligado a un procedimiento |
| `(quote (cdr x))` | cita | la forma larga de `'(cdr x)` |

La cita es una forma especial, pero se separa de las demás porque su regla es la más simple: el
valor es el operando, tal como está escrito. La 24 es la que más se confunde: tiene un `lambda`
adentro, pero su primer elemento es una lista, y una lista no es una palabra clave. Se evalúa como
cualquier combinación: el operador vale un procedimiento, el operando vale 9, y el resultado es 81.
El capítulo 10 usa esta misma clasificación para escribir un evaluador: mirar el primer elemento
decide qué regla se aplica.

### Parte D

`quote` y `lambda` son **palabras clave**: la primera palabra de una forma especial. Escritas
solas no tienen valor, y el intérprete responde con un error (`lambda: bad lambda`). `cuadrado` y
`x` son **nombres**: se pueden ligar a un valor con `define`, y desde ahí valen ese valor. La parte
A hacía la misma pregunta con los operadores: `if` y `and` son palabras clave, y `+` y `not` son
nombres cuyo valor es un procedimiento.

Para R5RS, una palabra clave también es un identificador, pero ligado a una forma especial en lugar
de a un valor. El curso nunca redefine una palabra clave.

::: solucion 1-4-06
:::

## Ejercicio 1-4-07 — Predecir cuasicitas {#ejercicio-1-4-07}

Con `a` ligado a 3 y `l` a `(4 5)`: sin coma, la cuasicita es una cita; con coma, el valor; con coma y
arroba, los elementos del valor.

| Expresión | Valor | Por qué |
|---|---|---|
| `` `a `` | `a` | sin coma, el símbolo |
| `` `(a l) `` | `(a l)` | sin coma, los dos nombres |
| `` `(,a l) `` | `(3 l)` | solo `a` lleva coma |
| `` `(a ,(+ a 1)) `` | `(a 4)` | la coma evalúa la combinación |
| `` `(,l) `` | `((4 5))` | una lista con un elemento, la lista `l` |
| `` `(,@l) `` | `(4 5)` | los elementos de `l`, sin envolver |
| `` `(1 ,l 6) `` | `(1 (4 5) 6)` | tres elementos |
| `` `(1 ,@l 6) `` | `(1 4 5 6)` | cuatro elementos |
| `` `(,@l ,@l) `` | `(4 5 4 5)` | los elementos de `l`, dos veces |
| `` `(+ ,a ,@l) `` | `(+ 3 4 5)` | una combinación armada como dato |
| `` `(a (b ,a)) `` | `(a (b 3))` | la coma funciona dentro de una sublista |
| `` `(,(car l) . ,(cadr l)) `` | `(4 . 5)` | un par con punto: el car es 4 y el cdr es 5 |
| `` `(x ,'(y z)) `` | `(x (y z))` | la coma evalúa `'(y z)`, que vale la lista |
| `` `(1 ,@'() 2) `` | `(1 2)` | la lista vacía no aporta elementos |
| ``(car `(,a))`` | `3` | la cuasicita vale `(3)` |
| `` `(,b) `` | error | `b` no está definido |

**Las preguntas 5 y 6** son la diferencia entre `,` y `,@` en su forma más corta. `,l` pone la lista
como **un** elemento; `,@l` pone **sus** elementos. Lo mismo hacen `list` y `append`: `(list l)` vale
`((4 5))`, y `(append l)` vale `(4 5)`.

**La pregunta 12.** El punto también funciona dentro de una cuasicita, y lo que sigue al punto es el
cdr del par. Como el cdr es 5, que no es una lista, el resultado es un par con punto y no una lista.

::: solucion 1-4-07
:::

## Ejercicio 1-4-08 — Un if armado como dato {#ejercicio-1-4-08}

**El objetivo.** La lista que hay que armar es `(if (>= nota 6) "aprobado" "recupera")`: cuatro
elementos, el símbolo `if` y los tres datos guardados. No se evalúa: `nota` ni siquiera está definida,
y no hace falta, porque la expresión es un dato.

**Un primer intento** cita toda la lista:

```scheme
(define condicion '(>= nota 6))
(define si-verdadero "aprobado")
(define si-falso "recupera")
'(if condicion si-verdadero si-falso)
```

Vale `(if condicion si-verdadero si-falso)`: la cita no evalúa los nombres, y la lista tiene los
nombres en lugar de sus valores. Hace falta que `if` quede citado y que los otros tres se evalúen.

**Con `list`.** `list` evalúa cada argumento: `(list 'if condicion si-verdadero si-falso)`. El único
símbolo citado es `if`.

**Con cuasicita.** Se escribe la lista que se quiere obtener, y se pone una coma delante de cada
parte que sale de un nombre: `` `(if ,condicion ,si-verdadero ,si-falso) ``. Las dos versiones dan la
misma lista.

**La expresión invertida.** `(if (not (>= nota 6)) "recupera" "aprobado")` tiene la misma forma, con
dos cambios: la condición queda envuelta en una lista `(not …)`, y las ramas se intercambian. Con
cuasicita, la coma funciona dentro de la sublista:
`` `(if (not ,condicion) ,si-falso ,si-verdadero) ``. Un error frecuente es poner `,@condicion`, que
pega los elementos de la condición en lugar de la lista entera, y da `(if (not >= nota 6) …)`.

Las dos expresiones son equivalentes: para cualquier valor de `nota`, eligen el mismo resultado.

**Lo que Verificar no ve.** Las pruebas comparan con la lista armada a partir de los tres nombres del
bloque, así que una lista escrita a mano deja de pasar si se cambia, por ejemplo, `si-falso`. Pero no
distinguen `list` de cuasicita: las dos versiones de la parte 1 pasan las mismas pruebas.

::: solucion 1-4-08
:::

### Otras soluciones

La alternativa arma también la expresión invertida con `list`. Para la sublista `(not …)` hace falta
otro `list` adentro, con `not` citado: `(list 'if (list 'not condicion) si-falso si-verdadero)`.
Cuando hay listas dentro de listas, la cuasicita suele ser más fácil de leer, porque se parece al
resultado.

::: solucion 1-4-08 todo-con-list Todo con list
:::

## Ejercicio 1-4-12 — Átomo, lista o S-expresión {#ejercicio-1-4-12}

### Parte A

Las tres clases se definen una a partir de la otra. Toda S-expresión es un átomo o un par. Una
lista es la lista vacía o un par cuyo cdr es una lista. Un átomo, para este ejercicio, es lo que no
es un par. Antes de clasificar conviene leer cada texto como lo leería el intérprete: ¿cuántas
S-expresiones hay, y de qué clase es cada una?

| Texto | Clases | Por qué |
|---|---|---|
| `ceibo` | átomo | un símbolo |
| `1810` | átomo | un número |
| `"ombú"` | átomo | una cadena: aunque tenga varios caracteres, no es un par |
| `%mate*` | átomo | un símbolo: los signos `%` y `*` pueden ir en un nombre |
| `(ceibo)` | lista | una lista de un elemento |
| `(ceibo tala espinillo)` | lista | una lista de tres símbolos |
| `(ceibo tala) espinillo` | ninguna | son dos S-expresiones, una lista y un símbolo, no una |
| `((ceibo tala) espinillo)` | lista | ahora un paréntesis las encierra a las dos |
| `()` | átomo y lista | la lista vacía: es una lista y no es un par |
| `(() () ())` | lista | una lista de tres listas vacías |
| `(ceibo . tala)` | solo S-expresión | un par cuyo cdr no es una lista |

Todos menos el texto 7 son además S-expresiones.

**El texto 7.** Se parece al 8, pero le falta el paréntesis de afuera. El intérprete leería primero
la lista `(ceibo tala)` y después, aparte, el símbolo `espinillo`: dos formas, no una. Por eso no
pertenece a ninguna clase.

**El texto 9, y la ambigüedad.** `()` es la única S-expresión que es a la vez átomo y lista. Depende
de la definición de átomo, y no todos los libros usan la misma. Para el curso, un átomo es lo que no
es un par, y `()` no lo es. *The Little Schemer* define el átomo de otra manera, y excluye la lista
vacía: para ese libro, `()` es solo una lista. Con su definición, la respuesta sería «lista».
Por eso el enunciado dice cuál se usa. El ejercicio 1-6-14, de la práctica de la sección 1.6,
escribe el predicado `atomo?` del curso.

**El texto 11.** Un par con punto es una S-expresión, pero no una lista, porque su cdr no es una
lista; tampoco es un átomo, porque es un par.

### Parte B

La lista `(((ceibo) tala) ((ombu) (sauce jacaranda)) espinillo)` tiene **3** S-expresiones en el
primer nivel: `((ceibo) tala)`, `((ombu) (sauce jacaranda))` y `espinillo`. Para contarlas conviene
seguir los paréntesis: cada vez que se cierra uno que se abrió en el primer nivel, termina un
elemento. Los paréntesis de adentro no cuentan, por más que haya muchos. `length` cuenta justamente
eso, y por eso `(length arboles)` vale 3. La segunda es `((ombu) (sauce jacaranda))`, el valor de
`(cadr arboles)`. `(() () ())` también tiene 3 elementos: cada `()` es una S-expresión, aunque esté
vacía.

::: solucion 1-4-12
:::

## Ejercicio 1-4-09 — Cómo se evalúa una aplicación {#ejercicio-1-4-09}

### Partes A y B

El operador es la combinación `(car (cddr (list + - * /)))`. `(list + - * /)` evalúa los cuatro
nombres y arma una lista de cuatro procedimientos. `cddr` quita los dos primeros y deja la lista de
`*` y `/`, y `car` toma el primero: el operador vale el procedimiento de multiplicar, cuyo nombre es
`*`. Los operandos valen 6, por `(+ 1 5)`, y 7.

### Parte C

La traza reemplaza en cada paso una subexpresión por su valor. Empezando por el operador:

```text
((car (cddr (list + - * /))) (+ 1 5) 7)
= ((car (list * /)) (+ 1 5) 7)
= (* (+ 1 5) 7)
= (* 6 7)
= 42
```

El primer paso junta dos: `(list + - * /)` vale una lista de procedimientos, que solo se puede
escribir como `(list + - * /)`, y su `cddr` vale la lista de los dos últimos, que se escribe
`(list * /)`. El segundo paso toma el car de esa lista, el procedimiento `*`. Cada paso es una
expresión que vale lo mismo que la anterior: 42.

**Un error frecuente** escribe los procedimientos como una lista citada:

```scheme
((car (cddr '(+ - * /))) (+ 1 5) 7)
```

Responde `✗ no es un procedimiento: *`. `'(+ - * /)` es una lista de **símbolos**, y su `cddr` y su
`car` dan el símbolo `*`, que no se puede aplicar. En la traza, `(list * /)` está bien porque `list`
evalúa los nombres.

### Parte D

R5RS no fija el orden: un intérprete puede evaluar primero el operador o primero los operandos, y en
un programa sin efectos laterales el resultado es el mismo. La respuesta es `'no-especificado`. Por
eso la traza de la parte C también puede evaluar primero `(+ 1 5)`; la alternativa de abajo lo hace.

### La regla con palabras propias

Una explicación posible: «Para evaluar una combinación, se evalúa cada una de sus partes, la primera
incluida. La primera tiene que dar un procedimiento, que se aplica a los valores de las demás.» Esta
explicación cubre la aplicación del ejercicio, porque no dice que la primera parte sea un nombre: dice
que se **evalúa**, y `(car (cddr (list + - * /)))` se evalúa con la misma regla, como cualquier
combinación. Una explicación que dijera «se busca el procedimiento que nombra la primera palabra» no
la cubriría.

**Lo que Verificar no ve.** Las pruebas de la traza comprueban que empiece con la aplicación, que
tenga al menos cuatro pasos, que termine en el valor, y que el penúltimo aplique el procedimiento de
la parte A a los valores de la parte B. No comprueban que cada paso intermedio salga del anterior.

::: solucion 1-4-09
:::

### Otras soluciones

La alternativa evalúa primero el operando `(+ 1 5)` y después el operador. Las dos trazas son
correctas, y las dos pasan las mismas pruebas.

::: solucion 1-4-09 operandos-primero Los operandos primero
:::

## Ejercicio 1-4-10 — El car de una cita doble {#ejercicio-1-4-10}

**La clave.** El lector reemplaza cada comilla por una lista con `quote`. `''yacare` se lee como
`(quote (quote yacare))`. Al evaluarla, la `quote` de afuera devuelve su operando sin evaluarlo: la
lista `(quote yacare)`, de dos elementos. El car de esa lista es el símbolo `quote`, que no aparece
escrito en la expresión porque estaba escondido en la comilla.

| Expresión | Valor | Por qué |
|---|---|---|
| `'yacare` | `yacare` | un símbolo citado una vez |
| `''yacare` | `(quote yacare)` | una lista de dos elementos |
| `(car ''yacare)` | `quote` | el primer elemento de esa lista |
| `(cdr ''yacare)` | `(yacare)` | el resto, una lista de un elemento |
| `(cadr ''yacare)` | `yacare` | el segundo elemento |
| `(length ''yacare)` | `2` | |
| `(symbol? (car ''yacare))` | `#t` | `quote` es un símbolo |
| `(car '''yacare)` | `quote` | el valor es `(quote (quote yacare))` |
| `(cadr '''yacare)` | `(quote yacare)` | el segundo elemento es otra lista |
| `(car 'yacare)` | error | un símbolo no es un par |
| `(car '(quote yacare))` | `quote` | la misma lista, escrita con la forma larga |
| ``(car '`yacare)`` | `quasiquote` | el acento grave se lee como `quasiquote` |

El intérprete del sitio escribe `''yacare ⇒ (quote yacare)`, igual que DrRacket con el lenguaje
R5RS. DrRacket con `#lang racket` escribe `''yacare`, con las comillas abreviadas. Las dos escrituras
son el mismo dato, y como respuesta valen las dos: `(quote yacare)` y `'yacare`.

**Las preguntas 3 y 11** muestran que la abreviatura y la forma larga son la misma cosa: `''yacare` y
`'(quote yacare)` valen la misma lista.

::: solucion 1-4-10
:::

## Ejercicio 1-4-11 — Cuasicita con list {#ejercicio-1-4-11}

### Parte A

**El método.** Cada par de paréntesis de la cuasicita se convierte en un `list`. Cada elemento sin
coma se escribe como un dato: los números, las cadenas y los booleanos tal cual, y los símbolos
citados. Cada elemento con coma se escribe sin la coma, porque `list` ya evalúa sus argumentos.

- **1.** `(list 1 "uno" (+ 1 1) #f)`.
- **2.** Una lista de dos sublistas: `(list (list "ana" (* 2 15)) (list "beto" 27))`.
- **3.** Tres niveles, con `titulo` sin comilla en los dos lugares donde tenía coma:

  ```text
  (list 'html
        (list 'head (list 'title titulo))
        (list 'body (list 'h1 titulo) (list 'p "Una página")))
  ```

**La coma con arroba.** `,@` no se traduce con `list`. Un primer intento lo intenta en la cuasicita 4:

```scheme
(list 0 '(1 2 3) 4)
```

Vale `(0 (1 2 3) 4)`, una lista de tres elementos: la lista `(1 2 3)` quedó como un elemento, que es lo
que hace la coma sola. `,@` pone los elementos, y eso lo hacen `cons`, que agrega un elemento al frente
de una lista, y `append`, que junta listas. `(cons 0 (append '(1 2 3) (list 4)))` vale `(0 1 2 3 4)`.

- **5.** `` `(("ana" 30) ,@otros) `` agrega un elemento al frente de `otros`:
  `(cons (list "ana" 30) otros)`.

### Parte B

Cada cuasicita vale lo mismo que su versión de la parte A:

| Cuasicita | Valor |
|---|---|
| 1 | `(1 "uno" 2 #f)` |
| 2 | `(("ana" 30) ("beto" 27))` |
| 3 | `(html (head (title "notas")) (body (h1 "notas") (p "Una página")))` |
| 4 | `(0 1 2 3 4)` |
| 5 | `(("ana" 30) ("beto" 27) ("carla" 45))` |

La cuasicita 3 arma una página web como dato: cada lista es una etiqueta de HTML, con su nombre como
primer elemento. Es una manera habitual de representar documentos en Scheme.

**Lo que Verificar no ve.** Cada fila de la parte A compara el valor de la expresión escrita con el de
la cuasicita, calculado con los `titulo` y `otros` de la tabla. No puede ver si la expresión usa solo
`list`, `cons` y `append`: la misma cuasicita, copiada, también vale lo mismo.

::: solucion 1-4-11
:::

### Otras soluciones

Un elemento al frente de una lista también se puede agregar con `append`, envolviéndolo en una lista
de un elemento. Las dos cuasicitas con `,@` quedan así:

```scheme
(define otros '(("beto" 27) ("carla" 45)))

(append (list 0) '(1 2 3) (list 4))     ; ⇒ (0 1 2 3 4)
(append (list (list "ana" 30)) otros)   ; ⇒ (("ana" 30) ("beto" 27) ("carla" 45))
```

Es la traducción más directa: cada parte sin arroba es una lista de un elemento, cada parte con arroba
es la lista misma, y `append` las junta en orden.
