---
prev:
  text: "1.3 Datos compuestos"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-3
next:
  text: "1.5 Procedimientos"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-5
---

# 1.4 Formas

Las secciones 1.2 y 1.3 presentaron los datos de Scheme. Esta mira el texto de los programas, y
encuentra los mismos datos: un número es un programa, un nombre es un símbolo, y una combinación es
una lista. Que los programas se escriban con los datos que manipulan es una de las ideas centrales de
la familia Lisp. La sección 1.1 adelantó las cuatro clases de expresiones y la comilla; aquí se ve
por qué hace falta citar, cómo se evalúa una combinación paso a paso, qué distingue a una forma
especial de una combinación, y cómo se arma un programa como dato.

::: actividad
Alguien pide: «Decir la capital de Entre Ríos». Otra persona pide: «Decir "la capital de Entre
Ríos"». Escribir las dos respuestas. ¿Qué cambiaron las comillas del segundo pedido?
:::

## El nombre y la cosa nombrada

En el primer pedido de la actividad, las palabras nombran una ciudad, y la respuesta es la ciudad:
Paraná. En el segundo, las comillas convierten a las palabras mismas en el objeto del pedido, y la
respuesta es «la capital de Entre Ríos». Scheme hace la misma distinción con `quote`: un nombre sin
comilla habla de su valor, y un nombre citado habla de sí mismo.

::: ejemplo 1-4-nombres-y-simbolos El nombre y la cosa nombrada
<small>Fuentes: L9-ej3, L9-ej2, L9-ej4, L9-ej5, L9-ej6, TSPL-2.2-ej4, TLS-1.61-1.69.</small>
:::

- **Un nombre cuyo valor es un símbolo.** `(define rio 'parana)` liga el nombre `rio` al símbolo
  `parana`. Los dos son símbolos, pero cumplen papeles distintos: `rio` es el nombre de una
  variable, y `parana` es el dato que esa variable guarda. Por eso `rio ⇒ parana`, mientras que
  `'rio ⇒ rio`: la comilla impide buscar el valor y deja el nombre tal cual. Con `largo-km` pasa lo
  mismo, pero su valor es un número.
- **`symbol?` pregunta por el valor.** `symbol?` es un procedimiento, así que su argumento se evalúa
  antes de la pregunta. En `(symbol? rio)`, el argumento vale `parana`, que es un símbolo: `#t`. En
  `(symbol? largo-km)`, vale 4880, que no lo es: `#f`. En `(symbol? 'largo-km)`, el argumento es el
  nombre mismo, y un nombre siempre es un símbolo: `#t`.
- **Una lista de valores y una lista de nombres.** `list` evalúa sus argumentos, de modo que
  `(list rio largo-km)` arma la lista de los dos valores, `(parana 4880)`. Con los argumentos
  citados, `(list 'rio 'largo-km)` arma la lista de los dos nombres, igual que la lista citada
  `'(rio largo-km)`. `(list 'rio rio)` mezcla las dos cosas: el nombre y su valor.
- **Comparar símbolos y comparar números.** Dos símbolos escritos igual son el mismo símbolo
  (sección 1.2), y `eq?` responde si dos valores son el mismo objeto: `(eq? rio 'parana) ⇒ #t`
  porque el valor de `rio` es ese símbolo. En cambio, `(eq? 'rio 'parana) ⇒ #f`: con las dos
  comillas se comparan dos símbolos distintos, el nombre `rio` y el dato `parana`. Para números se
  usa `=`, que compara valores numéricos
  aunque uno sea exacto y el otro no: `(= largo-km 4880.0) ⇒ #t`. Para listas y cadenas está
  `equal?`, que compara elemento por elemento; la sección 3.6 compara las cuatro igualdades de
  Scheme.
- **`eq?` con listas.** Cada llamada a `list` arma pares nuevos (sección 1.3). En
  `(eq? (list 'rio 'arroyo) (list 'rio 'arroyo))`, las dos listas se escriben igual pero son dos
  cadenas de pares distintas, y `eq?` responde `#f`: no son el mismo objeto. `equal?` compara
  elemento por elemento, y responde `#t`. Lo que sí son el mismo objeto son los símbolos de
  adentro: `(eq? (car (list 'parana 'uruguay)) rio) ⇒ #t`, porque el car de esa lista es el
  símbolo `parana`, el mismo que vale `rio`. Con dos listas citadas iguales, `'(a)` y `'(a)`, R5RS
  no fija la respuesta de `eq?`: un intérprete puede guardar una sola copia de los datos citados
  repetidos. Tampoco la fija para dos números iguales, y por eso los números se comparan con `=`.
- **Citar lo que se evalúa a sí mismo.** `'4880 ⇒ 4880`: la comilla devuelve el número sin
  evaluarlo, pero evaluarlo habría dado lo mismo. Con una cadena o un booleano pasa igual. La
  comilla solo cambia algo delante de un símbolo, de una lista (también la vacía), de un par o de
  un vector (que R5RS exige citar, sección 1.3). Son los datos que, escritos sin ella, el intérprete
  toma como programa o rechaza.

Para probar una variante: definir `ciudad` como `'parana` y preguntar `(eq? rio ciudad)`; armar con
`list` la lista `(largo-km 4880)`, usando el nombre dos veces; definir `par` como
`(list 'rio 'arroyo)` y preguntar `(eq? par par)`.

## quote y su abreviatura

`quote` es la forma especial que convierte un programa en dato. Esta parte muestra qué arma
exactamente, y por qué no puede ser un procedimiento.

::: ejemplo 1-4-quote quote y su abreviatura
<small>Fuentes: TSPL-2.2-ej3, TYS-2.1.4-ej3, L9-ej7, UA-T2-2.3/2.5, CA-ej-list-quote.</small>
:::

- **Una lista, dos usos.** `(* 6 7)` y `'(* 6 7)` tienen el mismo texto entre paréntesis. Sin
  comilla, el intérprete lo toma como combinación y responde 42. Con comilla, lo toma como dato: una
  lista de tres elementos, que el intérprete escribe como la leyó.
- **`quote` no evalúa su operando.** `(quote E)` vale `E`, tal como está escrito. Si `quote` fuera
  un procedimiento, su operando se evaluaría antes, como el de cualquier combinación, y
  `(quote (* 6 7))` recibiría 42. Que el resultado sea la lista muestra que `quote` es una forma
  especial.
- **El dato.** El car de `'(* 6 7)` es el símbolo `*`, no el procedimiento de multiplicar: es un
  nombre que nadie buscó. `(symbol? (car '(* 6 7))) ⇒ #t`, y el cdr es la lista de los operandos,
  `(6 7)`.
- **Lo que arma el lector.** El **lector** es la parte del intérprete que lee el texto, antes de
  evaluar nada. Cuando lee una forma, construye el dato que el texto describe: con `mate` construye
  un símbolo, con `16` un número, y con `(mate amargo 16)` una lista de esos tres datos. `quote`
  devuelve ese dato. Por eso `'16` es el número 16, igual que `16`.
- **A cualquier profundidad.** En `'(mate (+ 1 2) "con azúcar")`, la sublista `(+ 1 2)` no se
  evalúa: la comilla alcanza a todo lo que está adentro. El segundo elemento es una lista de tres
  elementos, no el número 3.
- **`'E` abrevia `(quote E)`.** La comilla no es un signo con significado propio: el lector la
  reemplaza por una lista de dos elementos, el símbolo `quote` y lo que sigue. `'mate` se lee como
  `(quote mate)`. Así se explica `'(a 'b)`: la comilla de adentro también se lee como `quote`, y el
  segundo elemento de la lista es la lista `(quote b)`, de dos elementos. El intérprete del sitio la
  escribe con la forma larga, igual que DrRacket con el lenguaje R5RS; DrRacket con `#lang racket`
  la abrevia, `'(a 'b)`, pero es el mismo dato.
- **Lo que se escribe es el dato.** `(list 'mate (+ 1 2))` arma la lista `(mate 3)`, y el
  intérprete escribe eso: el dato, no la expresión que lo armó. Por eso lo que se lee en la
  respuesta no siempre se puede volver a escribir tal cual como programa: `(mate 3)` sin comilla
  sería una combinación cuyo operador es `mate`. Para escribir esa misma lista directamente hace
  falta la cita, `'(mate 3)`, y `equal?` confirma que las dos expresiones arman el mismo dato.
- **El error.** Sin la comilla, `(1 2 3)` es una combinación cuyo operador es 1, y el intérprete
  responde `✗ no es un procedimiento: 1`.

El camino inverso también existe: el procedimiento `eval` recibe un dato y lo evalúa como programa.
En R5RS pide un segundo argumento, el **entorno** donde se buscan los nombres:

```scheme sin-ejecutar
(eval '(* 6 7) (scheme-report-environment 5))   ; ⇒ 42
```

El intérprete del sitio no tiene `scheme-report-environment`, y la Parte I no usa `eval`. El
capítulo 10 recorre el camino completo: escribe en Scheme un evaluador de expresiones que recibe el
programa como dato.

Para probar una variante: pedir el largo y el `cadr` de `'(* 6 (+ 3 4))`; citar una cadena y
compararla con la misma cadena sin citar usando `equal?`.

## Los programas son datos

Todos los datos de las secciones 1.2 y 1.3 pertenecen a un tipo más amplio, las **S-expresiones**
(la S es de *simbólicas*): un número, un booleano, un carácter, una cadena, un símbolo o la lista
vacía, y también un par, una lista o un vector cuyos elementos son S-expresiones. Un programa de
Scheme se escribe siempre como una S-expresión. El curso llama **forma** a una S-expresión escrita
para ser evaluada, sea un programa entero o una parte de uno.

::: ejemplo 1-4-s-expresiones Los programas son datos
<small>Fuentes: TYS-3-ej1, TYS-2.4-ej1, L5-ej4, P0-3.</small>
:::

- **Diez S-expresiones en una lista.** `muestras` guarda una de cada clase: un entero, un racional,
  un booleano, un carácter, una cadena, un símbolo, un par, un vector y dos listas. Como la lista
  está citada, nada de lo que tiene adentro se evalúa: el elemento de la posición 8 es la lista
  `(string->number "16")`, y el de la posición 9 es la lista `(quote mate)`, no el símbolo `mate`.
- **Una llamada como dato.** `llamada` es una lista de dos elementos: el símbolo `string->number` y
  la cadena `"16"`. Se desarma con `car` y `cdr` como cualquier otra lista. El diagrama de cajas y
  punteros de un programa más grande, `'(* 2 (+ 5 6))`, muestra que una combinación anidada es una
  lista que tiene otra lista adentro:

  ```dot cajas
  digraph {
    { rank=same; p1 p2 p3 }
    { rank=same; q1 q2 q3 }
    p1 [label="<car> *|<cdr> "]
    p2 [label="<car> 2|<cdr> "]
    p3 [label="<car> |<cdr> ⏚"]
    q1 [label="<car> +|<cdr> "]
    q2 [label="<car> 5|<cdr> "]
    q3 [label="<car> 6|<cdr> ⏚"]
    p1:cdr:c -> p2
    p2:cdr:c -> p3
    p3:car:c -> q1
    q1:cdr:c -> q2
    q2:cdr:c -> q3
  }
  ```

- **Las mismas S-expresiones, como formas.** Escritas sin comilla, el intérprete las evalúa. `#\c`
  es un programa completo, y vale `#\c`. `(string->number "16")` es una combinación y
  vale 16. `(quote mate)` es una forma especial y vale el símbolo `mate`. Y `mate`, sin comilla, es
  un nombre: después de `(define mate 'amargo)`, vale `amargo`.
- **No toda S-expresión es un programa.** `(1 . 2)` es un par, una S-expresión perfectamente
  válida como dato, pero no es una forma: el intérprete no sabe evaluarla, y responde con un error
  de sintaxis, `source expression failed to match any pattern`.

La diferencia entre un dato y un programa, entonces, no está en el texto sino en lo que se hace con
él: la lista `(string->number "16")` se puede desarmar con `car` o evaluar como llamada. Esta idea
vuelve en los proyectos: el reductor del capítulo 9 y el evaluador del capítulo 10 reciben
programas como datos y los recorren como cualquier lista.

Para estudiar un lenguaje de programación, *Structure and Interpretation of Computer Programs*
(SICP, sección 1.1) propone mirar tres cosas: sus elementos **primitivos**, sus **medios de
combinación** para armar elementos más grandes, y sus **medios de abstracción** para darles un
nombre y usarlos como si fueran primitivos. La tabla ordena lo visto hasta aquí, para los datos y
para los procedimientos:

| | Datos | Procedimientos |
|---|---|---|
| Primitivos | números, booleanos, caracteres, cadenas, símbolos, `'()` | `+`, `*`, `car`, `cons`, `string-append`, … |
| Medios de combinación | `cons`, `list`, `vector`: los datos compuestos | la combinación `(f a b)`, y las combinaciones anidadas |
| Medios de abstracción | `define`: un nombre para un dato | `lambda` y `define`: un nombre para un cálculo (sección 1.5) |

**La sangría.** Una forma larga se escribe en varias líneas, como la definición de `muestras`, con
una sangría que muestra qué está adentro de qué. El intérprete no la mira: solo cuentan los
paréntesis. El editor de cada bloque ayuda a mantenerla: al pulsar Enter sangra la línea nueva según
los paréntesis que siguen abiertos, al abrir un paréntesis agrega el que lo cierra, y resalta la
pareja del paréntesis que tiene al lado.

Para probar una variante: agregar a `muestras` la lista vacía citada, `'()`, y ver cómo la escribe
el intérprete; escribir de nuevo la definición de `muestras`, cortando las líneas en otros lugares, y
observar la sangría que propone el editor.

## Cómo se evalúa una combinación

La sección 1.1 dio la regla de una combinación en una línea. Escrita con más cuidado, tiene dos
pasos:

1. se evalúan el operador y los operandos, en algún orden;
2. el valor del operador, que tiene que ser un procedimiento, se **aplica** a los valores de los
   operandos.

La regla es **recursiva**: si un operando es a su vez una combinación, para obtener su valor se
aplica la misma regla, y así hasta llegar a números, nombres y otras expresiones que se evalúan sin
combinar nada.

::: ejemplo 1-4-regla-de-evaluacion Cómo se evalúa una combinación
<small>Fuentes: L1-ej4, TSPL-2.3-ej1.</small>
:::

- **Anatomía.** En `(+ 214 386)`, el operador es el nombre `+` y los operandos son los números 214
  y 386. `(/ 18 12) ⇒ 3/2`: la división de dos exactos es exacta (sección 1.2).
- **Combinaciones anidadas.** En `(* (+ 2 (* 4 6)) (+ 3 5 7))`, el primer operando es una
  combinación que tiene otra adentro. La traza reemplaza en cada paso una combinación cuyos operandos
  ya son valores por su valor:

  ```text
  (* (+ 2 (* 4 6)) (+ 3 5 7))
  = (* (+ 2 24) (+ 3 5 7))
  = (* 26 (+ 3 5 7))
  = (* 26 15)
  = 390
  ```

  El árbol de la combinación muestra lo mismo: cada nodo necesita el valor de los nodos de abajo, y
  los valores suben desde las hojas hasta la raíz.

  ```dot
  digraph {
    node [shape=plaintext]
    r [label="(* (+ 2 (* 4 6)) (+ 3 5 7))  ⇒ 390"]
    a [label="(+ 2 (* 4 6))  ⇒ 26"]
    b [label="(+ 3 5 7)  ⇒ 15"]
    c [label="(* 4 6)  ⇒ 24"]
    r -> a
    r -> b
    a -> c
  }
  ```

- **El operador también se evalúa.** En `((car (list max min)) 3 8)`, el operador no es un nombre
  sino una combinación. `max` y `min` son los procedimientos que devuelven el mayor y el menor de
  sus argumentos. La regla se aplica igual: `(list max min)` vale una lista de dos procedimientos,
  su car es `max`, y `max` aplicado a 3 y 8 da 8. Con `cadr` se elige `min`, y el resultado es 3.
- **`quote` no sigue la regla.** Si la siguiera, `(quote (+ 2 3))` evaluaría su operando y daría
  5. Da la lista `(+ 2 3)`, cuyo car es el símbolo `+`.
- **Un error en un operando.** En `(+ 1 (car '()))`, el segundo operando da un error, y `+` nunca
  llega a aplicarse: el error de `car` es el de toda la combinación.

**El orden de los operandos.** R5RS no fija en qué orden se evalúan el operador y los operandos: un
intérprete puede ir de izquierda a derecha, de derecha a izquierda o en otro orden. En un programa
sin efectos laterales, como todos los de la Parte I, el orden no cambia el valor, porque cada
operando vale lo mismo cuando sea que se lo evalúe. Lo único que puede cambiar es cuál de dos errores
aparece primero. La sección 2.2 vuelve sobre esta propiedad.

Para probar una variante: escribir la traza de `(- (* 3 (+ 4 5)) (/ 12 4))` antes de ejecutarla;
cambiar `(list max min)` por `(list min max)` y predecir los dos valores.

## Formas especiales

Una **forma especial** es una lista cuyo primer elemento es una palabra clave del lenguaje, como
`define`, `if` o `quote`. Se parece a una combinación, pero no sigue su regla: cada forma especial
tiene la propia, que dice qué partes se evalúan, cuándo y cuántas veces. La tabla reúne las que usa
la cátedra de FRSF, con la sección donde se estudia cada una.

| Forma especial | Qué evalúa | Sección |
|---|---|---|
| `(define nombre expresión)` | la expresión, y liga el nombre a su valor; el nombre no | 1.1 y 1.5 |
| `(lambda (x1 … xn) cuerpo)` | nada: arma un procedimiento que evaluará el cuerpo al aplicarse | 1.5 |
| `(if condición consecuencia alternativa)` | la condición, y después una sola de las dos ramas | 1.6 |
| `(cond (condición expresión) … (else expresión))` | las condiciones, en orden, hasta la primera verdadera, y su expresión | 1.6 |
| `(and e1 … en)` | de izquierda a derecha, hasta el primer valor falso | 1.6 |
| `(or e1 … en)` | de izquierda a derecha, hasta el primer valor verdadero | 1.6 |
| `(quote dato)` | nada: devuelve el dato | 1.4 |
| `(let ((nombre expresión) …) cuerpo)` | las expresiones, y después el cuerpo con los nombres ligados | 1.7 |

R5RS tiene otras: `case` (sección 1.6), `let*` (1.7), `letrec` y el `let` con nombre (1.8), la
cuasicita (más abajo) y `delay` (sección 1.9 y capítulo 6). Algunas, como `set!` y `begin`, existen
para producir efectos laterales, y la Parte I no las usa.

::: ejemplo 1-4-formas-especiales Formas especiales
<small>Fuente: FRSF-clase2511-formas.</small>
:::

- **`if`.** `(if (> 4 7) 'mayor 'menor)` evalúa la condición, que vale `#f`, y después solo la
  alternativa. `(if 0 1 2) ⇒ 1`, porque en Scheme el único valor falso es `#f`: el 0, la lista
  vacía y la cadena vacía cuentan como verdaderos. En `(if (null? '()) 'vacia (car '()))`, la
  alternativa daría un error, pero no se evalúa.
- **`and` y `or` sin operandos.** `(and) ⇒ #t` y `(or) ⇒ #f`: son los valores neutros de cada
  operación, como `(+) ⇒ 0` y `(*) ⇒ 1`.
- **`and` y `or` devuelven valores.** `and` evalúa sus operandos de izquierda a derecha; si alguno
  vale `#f`, se detiene y responde `#f`, y si ninguno, responde el valor del último: por eso
  `(and 1 2 3) ⇒ 3`. `or` se detiene en el primer valor que no es `#f` y lo responde:
  `(or (< 3 2) 'yerba (> 100 20)) ⇒ yerba`. La sección 1.6 vuelve sobre esto.
- **Se detienen antes de tiempo.** `(and #f (car '()))` vale `#f` sin error: con el primer operando
  falso, `and` ya conoce la respuesta y no evalúa el segundo. Lo mismo hace `or` con un primer
  operando verdadero.
- **`lambda`.** `(lambda (x) (* x x))` vale un procedimiento, que el intérprete escribe
  `#<procedure>`: el cuerpo no se evalúa al armarlo, sino cada vez que se aplica, como en
  `((lambda (x) (* x x)) 9) ⇒ 81`. Por eso `(lambda () (car '()))` tampoco da un error: el error
  aparecería al aplicar el procedimiento, que nadie aplica.
- **`quote`.** Citada, la misma `lambda` es una lista de tres elementos: el símbolo `lambda`, la
  lista `(x)` y la lista `(* x x)`.
- **Por qué `if` no puede ser un procedimiento.** La última forma aplica un procedimiento que hace
  el trabajo de `if`: recibe una condición y dos valores, y devuelve uno de ellos. Pero un
  procedimiento se aplica con la regla de la combinación, que evalúa todos los operandos antes de
  empezar. `(car '())` se evalúa, aunque la condición sea `#t` y el resultado no lo vaya a usar, y
  el error detiene todo. `if`, `and` y `or` existen justamente para **no** evaluar alguna de sus
  partes, y eso no lo puede hacer un procedimiento. El capítulo 6 muestra otra manera de evaluar, la
  evaluación diferida, en la que un procedimiento sí podría hacerlo.

R5RS permite escribir un `if` sin alternativa. Si la condición es falsa, su valor no está
especificado: cada implementación decide qué responde, y el sitio no escribe nada. Como con el valor
de un `define`, el curso no lo usa, y todos los `if` de la Parte I tienen su alternativa.

```scheme sin-ejecutar
(if (> 3 2) 'mayor)   ; ⇒ mayor
(if (< 3 2) 'mayor)   ; valor no especificado
```

El nombre de una forma especial, escrito solo, no es una expresión: a diferencia de `+`, que es un
nombre ligado a un procedimiento, `if` no tiene un valor. El bloque siguiente da un error de
sintaxis.

```scheme
if
```

Para probar una variante: cambiar en la última forma del ejemplo `#t` por `#f`, y comprobar que el
error es el mismo; escribir con `if` una forma que devuelva `'vacia` o el car de `'(1 2)`, según una
condición.

## Cuasicita

Para armar un programa como dato con `list`, hay que citar cada símbolo y dejar sin citar lo que se
calcula: `(list '* n n)`. Cuando la mayor parte de la lista es fija y solo unas pocas partes se
calculan, conviene la **cuasicita** (en inglés, *quasiquote*). Se escribe con el acento grave, `` ` ``,
y funciona como la comilla, salvo donde aparece una coma: lo que sigue a la coma se evalúa, y su
valor ocupa ese lugar. La cuasicita es R5RS y no tiene efectos laterales.

::: ejemplo 1-4-cuasicita Cuasicita
<small>Ejemplo propio del curso: ninguna de las fuentes presenta la cuasicita en este punto.</small>
:::

- **Sin coma, igual que la cita.** `` `(rio largo-km) `` es la lista de los dos nombres, como
  `'(rio largo-km)`.
- **La coma.** En `` `(el ,rio mide ,largo-km km) ``, `,rio` se reemplaza por el valor de `rio` y
  `,largo-km` por el de `largo-km`; lo demás queda como está. Es la misma lista que arma `list`
  citando cada símbolo, pero se lee como la lista que resulta. Después de la coma puede ir cualquier
  expresión, como `,(* 2 largo-km)`, y la coma funciona a cualquier profundidad dentro de la
  cuasicita: `` `(datos (,rio ,largo-km)) ``.
- **La coma con arroba.** `,@` va seguida de una expresión cuyo valor es una lista, y pone los
  **elementos** de esa lista en lugar de la lista entera. `` `(afluentes ,afluentes) `` tiene dos
  elementos, el segundo una lista; `` `(afluentes ,@afluentes) `` tiene cuatro. Es lo que hacen
  `cons` y `append`: `` `(x ,@l) `` es `(cons 'x l)`, y `` `(,@l y mas) `` es
  `(append l '(y mas))`.
- **Un programa armado.** `` `(* ,n ,n) `` vale `(* 12 12)`: una combinación, como dato, armada con
  el valor de `n`. `` `(+ ,@(list 1 2 3)) `` vale `(+ 1 2 3)`.
- **Las formas largas.** Así como `'E` se lee `(quote E)`, el lector reemplaza las otras tres
  abreviaturas por listas de dos elementos. La forma larga se puede escribir directamente:
  `(quasiquote (a (unquote (+ 1 2)))) ⇒ (a 3)`, igual que `` `(a ,(+ 1 2)) ``. La última forma del
  ejemplo cita una cuasicita, y el dato muestra los tres nombres largos. DrRacket con
  `#lang racket` lo escribe abreviado, `` '`(a ,b ,@c) ``, pero es el mismo dato.

| Abreviatura | Forma larga | Qué hace |
|---|---|---|
| `'E` | `(quote E)` | `E` sin evaluar |
| `` `E `` | `(quasiquote E)` | `E` sin evaluar, salvo las partes con coma |
| `,E` | `(unquote E)` | dentro de una cuasicita, el valor de `E` |
| `,@E` | `(unquote-splicing E)` | dentro de una cuasicita, los elementos de la lista que vale `E` |

Para probar una variante: agregar `,@afluentes` al final de la primera cuasicita con coma; armar con
cuasicita la lista `(el parana tiene 3 afluentes)`, calculando el 3 con `length`.

::: haskell
En Haskell y en ML básicos, un programa no es un dato del lenguaje: no hay una comilla que convierta una
expresión en una lista. Para manipular expresiones como datos se define un **tipo** nuevo, con un
**constructor** para cada clase de expresión, y se las recorre por **coincidencia de patrones**, un
análisis por casos según el constructor:

```haskell
data Expr = Num Integer | Suma Expr Expr | Prod Expr Expr
  deriving Show

valor :: Expr -> Integer
valor (Num n)    = n
valor (Suma a b) = valor a + valor b
valor (Prod a b) = valor a * valor b
```

Con esas definiciones cargadas en GHCi:

```haskell
ghci> Suma (Num 2) (Prod (Num 4) (Num 6))
Suma (Num 2) (Prod (Num 4) (Num 6))
ghci> valor (Suma (Num 2) (Prod (Num 4) (Num 6)))
26
```

`Suma (Num 2) (Prod (Num 4) (Num 6))` es el dato que en Scheme se escribe `'(+ 2 (* 4 6))`. El
proyecto del capítulo 10 hace en Scheme lo mismo que `valor`. En OCaml, un dialecto de ML, el tipo se
declara casi igual:

```ocaml
type expr = Num of int | Suma of expr * expr | Prod of expr * expr
```

Las formas especiales también se ven distintas. Haskell evalúa un argumento solo cuando hace falta
su valor (capítulo 6), así que `&&`, su `and`, es una función común, y una función definida por el
programador puede hacer el trabajo de `if`:

```haskell
si :: Bool -> a -> a -> a
si c a b = if c then a else b
```

```haskell
ghci> si True 1 (div 1 0)
1
ghci> False && (div 1 0 == 0)
False
```

El ejemplo equivalente en Scheme daba un error, porque un procedimiento evalúa todos sus argumentos.
OCaml evalúa los argumentos antes de aplicar, como Scheme, y por eso su `&&` y su `if` no son
funciones comunes.
:::

Ejercicios de esta sección: [Práctica 1.4](./practica-1-4.md) (primero los ★).
