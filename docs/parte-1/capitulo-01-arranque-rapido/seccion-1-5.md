---
prev:
  text: "1.4 Formas"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-4
next:
  text: "1.6 Condicionales"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-6
---

# 1.5 Procedimientos

Hasta aquí, cada cálculo se escribió con números concretos: el área de un rectángulo de 5 por 3 es
`(* 5 3)`, y la de otro de 7 por 2 es otra combinación. La sección 1.4 llamó **medio de abstracción**
a lo que permite dar un nombre a un cálculo y usarlo como si fuera primitivo. Para los datos, ese
medio es `define`. Para los cálculos, son dos formas especiales que esta sección presenta: `lambda`,
que arma un procedimiento, y `define`, que le da un nombre. Después se ven los procedimientos que
reciben otros procedimientos, los que aceptan cualquier cantidad de argumentos y `apply`, que
aplica un procedimiento a los elementos de una lista.

::: actividad
Calcular a mano el área de tres rectángulos: de 5 por 3, de 2.5 por 4 y de 7 por 2. ¿Qué parte del
cálculo se repite en los tres, y qué parte cambia? Escribir con palabras una regla que sirva para
cualquier rectángulo, y señalar en ella las palabras que ocupan el lugar de lo que cambia.
:::

## lambda

`lambda` es la forma especial que arma un procedimiento nuevo. Tiene dos partes: la lista de los
**parámetros**, que son los nombres de los datos que el procedimiento va a recibir, y el **cuerpo**,
una expresión que calcula el resultado usando esos nombres.

```text
(lambda (parámetro …) cuerpo)
```

::: ejemplo 1-5-lambda lambda
<small>Fuentes: TYS-3.1-ej1, TYS-3.1-ej2, TSPL-2.5-ej1, L2-ej1, CA-ej-precio-con-impuesto; el
`(lambda () 10)`, de FRSF-clase2511-formas.</small>
:::

- **Por qué hace falta.** El bloque empieza con dos cuentas que solo difieren en un número: el
  precio con el 21 % de IVA, para un artículo de $1500 y otro de $2400. `(* 1500 121/100) ⇒ 1815`
  y `(* 2400 121/100) ⇒ 2904`; el porcentaje se escribe como fracción para que el resultado sea
  exacto. Lo que cambia de una cuenta a la otra es el precio, y eso es lo que pasa a ser el
  parámetro: `(lambda (precio) (* precio 121/100))` es «la cuenta del IVA, para cualquier precio».
  Aplicado a 1500 y a 2400 da los mismos resultados que las dos cuentas sueltas. Escribir la cuenta
  una vez y darle los datos después es la razón de ser de `lambda`; la sección siguiente le da un
  nombre, para no repetir ni siquiera el `lambda`.

- **Un procedimiento como valor.** `(lambda (x) (+ x 2))` se lee «el procedimiento que, dado `x`,
  devuelve `x` más 2». El parámetro es `x` y el cuerpo es `(+ x 2)`. Evaluar la forma no suma nada:
  arma el procedimiento, que el intérprete escribe `#<procedure>`, igual que escribe `+` o `car`
  (sección 1.1). El nombre viene del cálculo lambda, donde la misma función se escribe
  $\lambda x.\,x+2$; el capítulo 6 lo estudia.
- **Aplicarlo en el acto.** Un procedimiento se aplica escribiéndolo como operador de una
  combinación: `((lambda (x) (+ x 2)) 5) ⇒ 7`. La regla es la de la sección 1.4: se evalúa el
  operador, que vale el procedimiento, y el operando, que vale 5, y después se aplica el
  procedimiento a 5. **Aplicar** un procedimiento armado con `lambda` es evaluar su cuerpo con cada
  parámetro reemplazado por el valor de su argumento. Así se evalúa `((lambda (x) (* x x)) 5)`:

  ```text
  ((lambda (x) (* x x)) 5)
  = (* 5 5)        ; el cuerpo, con 5 en lugar de x
  = 25
  ```

  Esa manera de calcular a mano se llama **modelo de sustitución**, y el capítulo 2 vuelve sobre
  ella.
- **Varios parámetros.** `(lambda (base altura) (/ (* base altura) 2))` calcula el área de un
  triángulo. Los argumentos se ligan a los parámetros **en orden**: el primero, 6, a `base`, y el
  segundo, 5, a `altura`. El resultado es `(/ (* 6 5) 2) ⇒ 15`.
- **Los argumentos se evalúan antes.** En `((lambda (x) (* x x)) (+ 1 2))`, el operando
  `(+ 1 2)` se evalúa primero, porque así lo pide la regla de la combinación, y lo que se sustituye
  en el cuerpo es su valor, 3:

  ```text
  ((lambda (x) (* x x)) (+ 1 2))
  = ((lambda (x) (* x x)) 3)
  = (* 3 3)
  = 9
  ```

- **Sin parámetros.** `(lambda () 10)` tiene la lista de parámetros vacía. Su cuerpo no se evalúa
  al armarlo, sino cada vez que se lo aplica, y se aplica sin argumentos: `((lambda () 10)) ⇒ 10`.
  Los dobles paréntesis son la combinación cuyo operador es el `lambda`, y que no tiene operandos.
- **`procedure?`.** El predicado `procedure?` responde si un valor es un procedimiento: `#t` para
  un `lambda` y para `car`, que es primitivo. `'car` es el símbolo, no el procedimiento: `#f`. Y
  `((lambda () 10))` es el número 10, que tampoco lo es. `procedure?` es un procedimiento, así que
  no se le puede preguntar por `if`: `if` solo no es una expresión (sección 1.4).
- **Un argumento de más.** El procedimiento tiene un parámetro y la última forma le da dos
  argumentos. El intérprete responde `✗ cantidad incorrecta de argumentos: #<procedure>`. La
  **aridad** de un procedimiento es la cantidad de argumentos que recibe, y un error de aridad se
  produce al aplicar, no al armar el procedimiento. DrRacket da el mismo error en inglés,
  `arity mismatch; the expected number of arguments does not match the given number`, y agrega
  cuántos argumentos esperaba (`expected: 1`) y cuántos recibió (`given: 2`).

Para probar una variante: escribir un `lambda` que reciba un número y devuelva su opuesto, y
aplicarlo a 7 y a -7; aplicar el último procedimiento del ejemplo a ningún argumento, y leer el
mensaje.

## Dar nombre a un procedimiento

Un procedimiento armado con `lambda` es un valor como cualquier otro, y `define` le puede dar un
nombre, igual que se lo da a un número. Con un nombre, se aplica cuantas veces se quiera, sin
volver a escribir el `lambda`.

::: ejemplo 1-5-define Dar nombre a un procedimiento
<small>Fuentes: TYS-3.1-ej3, TYS-3.1-ej4, L2-ej2, TSPL-2.6-ej3, TSPL-2.6-ej1, L1-ej5,
C211-24-Lec2, CA-ej-volumen-arca.</small>
:::

- **Primero, un valor.** Antes de nombrar un procedimiento, conviene recordar qué hace `define`
  con una cuenta. `(define volumen-caja (* 30 20 15))` evalúa el producto en el momento de
  definir, y liga el nombre al resultado: `volumen-caja` vale 9000, el volumen en centímetros
  cúbicos de una caja de 30 por 20 por 15. El nombre guarda el número, no la cuenta: escrito solo,
  vale 9000, y dentro de otra expresión se usa como cualquier número, `(/ volumen-caja 1000) ⇒ 9`,
  los litros que entran. Con un procedimiento pasa lo mismo: `define` evalúa el `lambda`, y el
  nombre guarda el procedimiento que resulta.

- **`define` con un `lambda`.** `(define mas-dos (lambda (x) (+ x 2)))` liga el nombre `mas-dos`
  al procedimiento. `define` evalúa su segunda parte, el `lambda`, y su valor es el procedimiento.
  Después, `(mas-dos 5)` es una combinación como `(car l)`: el operador es un nombre, y su valor es
  el procedimiento. Se aplica a 5, a -12 y a 1/2, y con un racional el resultado es exacto, 5/2.
- **Un procedimiento no muestra su código.** `mas-dos` solo, sin paréntesis, es un nombre, y su
  valor es el procedimiento. El intérprete del sitio lo escribe `#<procedure>`: no muestra los
  parámetros ni el cuerpo, porque el procedimiento no se guarda como texto. DrRacket agrega el
  nombre con que se lo definió, `#<procedure:mas-dos>`, pero tampoco muestra el código. Para ver
  qué hace `mas-dos`, hay que leer su definición, o aplicarlo.
- **La forma corta.** `(define (mas-tres x) (+ x 3))` escribe juntos el nombre y los parámetros, en
  el lugar donde irá la llamada, y omite el `lambda`. Es una abreviatura: el intérprete la lee como
  `(define mas-tres (lambda (x) (+ x 3)))`, y arma el mismo procedimiento. Una abreviatura así se
  llama **azúcar sintáctica**, porque endulza la escritura sin agregar nada al lenguaje. La forma
  corta se lee como el uso: la definición empieza con `(mas-tres x)`, que es como se la llama.

  | Forma larga | Forma corta |
  |---|---|
  | `(define cuadrado (lambda (x) (* x x)))` | `(define (cuadrado x) (* x x))` |
  | `(define area (lambda (largo ancho) (* largo ancho)))` | `(define (area largo ancho) (* largo ancho))` |
  | `(define diez (lambda () 10))` | `(define (diez) 10)` |

- **Como uno primitivo.** Un procedimiento definido se combina con los demás sin distinción:
  `(mas-dos (mas-tres 10))` aplica primero `mas-tres` a 10, porque es el operando, y después
  `mas-dos` a 13, y vale 15. `(list (mas-dos 0) (mas-tres 0))` arma una lista con dos resultados.
- **Un nombre para cada dato.** `puntaje` y `total` son constantes con nombre, y
  `(* 100 (/ puntaje total))` es el porcentaje, 74. Pero esa expresión solo sirve para esos dos
  valores. `porcentaje` convierte la misma cuenta en un procedimiento: `parte` y `todo` ocupan el
  lugar de los números que cambian, y se puede aplicar a las constantes o a dos números
  cualesquiera. `(porcentaje 1 3) ⇒ 100/3` es exacto; con `3.0`, el resultado es inexacto,
  `33.33333333333333` (sección 1.2).

Los nombres de los procedimientos de este curso dicen **qué valor devuelven**: `mas-dos`,
`porcentaje`, `cuadrado`, `hipotenusa`. No se los nombra con una orden, como `calcular-porcentaje`,
porque una combinación como `(porcentaje 1 3)` se lee como lo que vale: «el porcentaje de 1 en 3».

Para probar una variante: escribir `mas-dos` con la forma corta y comprobar que da los mismos
resultados; definir `promedio-de-dos`, que recibe dos números y devuelve su promedio, de las dos
maneras.

## De tres productos a cuadrado

Un procedimiento nace casi siempre de varios cálculos concretos que se parecen. Se escriben dos o
tres, se marca lo que cambia de uno a otro, y eso que cambia pasa a ser un parámetro.

::: ejemplo 1-5-cuadrado De tres productos a cuadrado
<small>Fuentes: L2-ej3, L6-ej5, TSPL-2.1-ej3, TEC-EX-06..09.</small>
:::

- **Los casos concretos.** `(* 21 21)`, `(* -3 -3)` y `(* 2.5 2.5)` multiplican un número por sí
  mismo. Lo que cambia es el número, que aparece dos veces. Con un parámetro `x` en su lugar, los
  tres quedan como `(* x x)`, y eso es el cuerpo de `cuadrado`.
- **Un procedimiento para todos los números.** `cuadrado` se aplica a un entero, a un negativo, a
  un decimal y a un racional. Nada en su definición dice qué clase de número es `x`: el resultado es
  exacto si el argumento lo es, `(cuadrado 1/2) ⇒ 1/4`, e inexacto si no, `(cuadrado 2.5) ⇒ 6.25`.
- **El argumento es otra expresión.** `(cuadrado (+ 2 3))` evalúa primero el argumento, y aplica
  `cuadrado` a 5. En `(cuadrado (cuadrado 3))`, el argumento del primer `cuadrado` es una aplicación
  del mismo procedimiento. La traza sigue la regla de la combinación, y en cada paso reemplaza una
  aplicación cuyos argumentos ya son valores por el cuerpo con el valor en lugar de `x`:

  ```text
  (cuadrado (cuadrado 3))
  = (cuadrado (* 3 3))
  = (cuadrado 9)
  = (* 9 9)
  = 81
  ```

- **Combinarlo.** `(+ (cuadrado 3) (cuadrado 4)) ⇒ 25` suma dos cuadrados: es el comienzo de la
  hipotenusa, que aparece más abajo.
- **Más procedimientos de un parámetro.** `siguiente` y `anterior` suman y restan 1, y uno deshace
  lo que hace el otro: `(anterior (siguiente 9)) ⇒ 9`. `potencia` recibe dos parámetros y aplica
  `expt`, la primitiva que eleva una base a un exponente. En
  `(potencia (siguiente 1) (cuadrado 3))`, los argumentos son 2 y 9, y el resultado es 2⁹, 512.

Para probar una variante: definir `cubo` a partir de tres productos concretos, como se hizo con
`cuadrado`; escribir la traza de `(cuadrado (siguiente (cuadrado 2)))` antes de ejecutarla.

## Área y perímetro de un rectángulo

Un procedimiento puede tener varios parámetros, y entonces cada argumento se liga al parámetro de su
misma posición. También puede no tener ningún `lambda` propio: un nombre se puede ligar a un
procedimiento que ya existe.

::: ejemplo 1-5-rectangulo Área y perímetro de un rectángulo
<small>Fuentes: TYS-3.1.1-ej1, TYS-3.1.1-ej2, L1-ej7, FRSF-ejemplos-perimetro.</small>
:::

- **Dos parámetros.** `(area 5 3)` liga `largo` a 5 y `ancho` a 3, y evalúa `(* 5 3)`.
  `perimetro` suma los dos lados y multiplica por 2: `(perimetro 5 3) ⇒ 16`. Con `7/2` y `1`,
  `(* 2 (+ 7/2 1))` es `(* 2 9/2)`, y vale 9, exacto.
- **Un nombre para un procedimiento que ya existe.** El área de un rectángulo es el producto de sus
  lados, y ese procedimiento ya existe: se llama `*`. `(define area-rectangulo *)` liga un nombre
  nuevo al mismo procedimiento, sin `lambda`, porque `*` ya es un procedimiento. `eq?` lo confirma:
  `area-rectangulo` y `*` son el mismo objeto. Lo mismo hace `(define suma +)`: `suma` es otro
  nombre para el procedimiento de sumar, y acepta, como `+`, cualquier cantidad de argumentos.
- **Dos definiciones que no son iguales.** `area` y `area-rectangulo` dan lo mismo con dos lados.
  Pero `area-rectangulo` es `*`, que acepta cualquier cantidad de argumentos, y
  `(area-rectangulo 5 3 2) ⇒ 30`. `area` tiene exactamente dos parámetros, y con tres argumentos
  da el error de aridad, `✗ cantidad incorrecta de argumentos: #<procedure>`. Para el área de un
  rectángulo, el error es lo que conviene: un rectángulo tiene solo dos medidas.

Para probar una variante: definir `perimetro` usando `suma` en lugar de `+`; definir `resta` como
otro nombre de `-` y aplicarlo a uno, dos y tres argumentos.

## La hipotenusa en tres pasos

Un problema grande se divide en partes, y cada parte se escribe como un procedimiento con nombre. La
hipotenusa de un triángulo rectángulo de catetos a y b es √(a² + b²): la raíz de una suma de
cuadrados, y cada cuadrado es un `cuadrado`.

::: ejemplo 1-5-hipotenusa La hipotenusa en tres pasos
<small>Fuentes: L2-ej4, UCO-T2-EJ.</small>
:::

- **Tres procedimientos.** `cuadrado` eleva al cuadrado, `suma-de-cuadrados` suma los cuadrados de
  sus dos argumentos, y `hipotenusa` saca la raíz de esa suma. Cada uno se lee y se prueba por
  separado: primero `(cuadrado 3)`, después `(suma-de-cuadrados 3 4)`, y al final
  `(hipotenusa 3 4)`. El resultado, `5.0`, es inexacto porque `sqrt` lo es en el intérprete del
  sitio (sección 1.2); DrRacket, con el lenguaje R5RS, responde el exacto `5`.
- **La traza.** Cada aplicación se reemplaza por el cuerpo del procedimiento, con los argumentos en
  lugar de los parámetros:

  ```text
  (hipotenusa 3 4)
  = (sqrt (suma-de-cuadrados 3 4))
  = (sqrt (+ (cuadrado 3) (cuadrado 4)))
  = (sqrt (+ (* 3 3) (cuadrado 4)))
  = (sqrt (+ 9 (cuadrado 4)))
  = (sqrt (+ 9 (* 4 4)))
  = (sqrt (+ 9 16))
  = (sqrt 25)
  = 5.0
  ```

- **Los parámetros son locales.** `cuadrado` llama `x` a su parámetro, y `suma-de-cuadrados`
  también; `hipotenusa` llama `a` y `b` a los suyos. Los dos `x` son variables distintas, aunque
  el nombre sea el mismo: cada una existe solo dentro del cuerpo de su procedimiento, mientras ese
  cuerpo se evalúa. Por eso
  `(define x 100)` no cambia ningún resultado, y aplicar los procedimientos no cambia `x`, que
  sigue valiendo 100. Fuera de `hipotenusa`, `a` no tiene valor, y la última forma responde
  `✗ variable no definida: a`. El nombre de un parámetro se elige libremente: cambiar `a` y `b` por
  `cateto-1` y `cateto-2` en todo el cuerpo no cambia nada. La sección 1.7 estudia el alcance de
  los nombres.

Para probar una variante: cambiar los parámetros de `suma-de-cuadrados` por `a` y `b`, y comprobar
que los resultados no cambian; agregar `cateto`, que recibe la hipotenusa y un cateto, y devuelve
el otro cateto.

## Un procedimiento como argumento

Un procedimiento es un valor, y un valor puede ser el argumento de otro procedimiento. Esta idea es
el centro del capítulo 5; aquí se ve el primer caso.

::: ejemplo 1-5-procedimientos-como-argumentos Un procedimiento como argumento
<small>Fuente: TSPL-2.5-ej2, con `define` en lugar de `let`, que llega en la sección 1.7. La tabla
de operaciones es propia del curso.</small>
:::

- **Dos procedimientos que se parecen.** `doble` aplica `+` a su argumento, escrito dos veces como
  operando, y `par-repetido` hace lo mismo con `cons`. Lo único que cambia de uno a otro es el
  procedimiento que se aplica.
- **El operador como parámetro.** `doble-con` recibe ese procedimiento como primer argumento, `f`,
  y lo aplica a `x` y `x`. Su cuerpo, `(f x x)`, es una combinación cuyo operador es un parámetro:
  al aplicar `doble-con`, `f` vale el procedimiento que se le pasó. La traza de
  `(doble-con + 7)` es corta:

  ```text
  (doble-con + 7)
  = (+ 7 7)        ; f vale el procedimiento de sumar, x vale 7
  = 14
  ```

  Con `cons`, el resultado es `(a . a)`; con `*`, el cuadrado; con `list`, una lista de dos
  elementos. El argumento puede ser también un `lambda`, que no necesita nombre:
  `(doble-con (lambda (a b) (- a b)) 9)` resta 9 de 9.
- **Procedimientos en una lista.** `(list + - *)` evalúa sus tres argumentos, y arma una lista de
  tres procedimientos, que el intérprete escribe `(#<procedure> #<procedure> #<procedure>)`. Su car
  es el procedimiento de sumar, y `((car operaciones) 6 3)` lo aplica a 6 y 3. Es la regla de la
  sección 1.4: el operador puede ser cualquier expresión cuyo valor sea un procedimiento.
- **Una tabla de operaciones.** `tabla` guarda pares de un símbolo y un procedimiento:
  `(cons 'suma +)` tiene el nombre en el car y la operación en el cdr. `(car (cadr tabla))` es el
  nombre de la segunda operación, y `((cdr (car tabla)) 6 3)` aplica la primera. El evaluador del
  capítulo 10 usa una tabla así para saber qué procedimiento corresponde a cada operador de una
  expresión.
- **Un símbolo no es un procedimiento.** `'(+ -)` no evalúa nada: es una lista de dos **símbolos**,
  y su car es el símbolo `+`. El intérprete responde `✗ no es un procedimiento: +`, que nombra el
  símbolo con el mismo texto que el procedimiento (sección 1.4).

Para probar una variante: aplicar `doble-con` a `string-append` y a `"ja"`; agregar a `tabla` el par
de `'resta` y `-`, y aplicar esa operación a 6 y 3.

## Nombres que todavía no existen

`define` evalúa su segunda parte en el momento de definir. Pero si esa parte es un `lambda`, lo que
se evalúa es el `lambda`, que arma un procedimiento sin evaluar su cuerpo. Los nombres que el cuerpo
usa se buscan solo cuando el procedimiento se aplica.

::: ejemplo 1-5-referencias-hacia-adelante Nombres que todavía no existen
<small>Fuentes: TSPL-2.6-ej5, CA-ej-volumen-cilindro.</small>
:::

- **Una referencia hacia adelante.** El cuerpo de `doble-del-siguiente` usa `siguiente`, que
  todavía no está definido. El intérprete acepta la definición, porque no evalúa el cuerpo: solo
  arma el procedimiento. Cuando `siguiente` se define y después se aplica `doble-del-siguiente`, el
  nombre ya tiene valor: `(doble-del-siguiente 4) ⇒ 10`. Así, dos procedimientos se pueden definir
  en cualquier orden, siempre que los dos existan cuando se use el primero.
- **Un caso de todos los días.** `volumen-cilindro` usa `cuadrado` para el área de la base, y
  está escrito antes que `cuadrado`. No importa: cuando se aplica, las dos definiciones ya están.
  El volumen de un cilindro de radio 10 y altura 5, con 314/100 en lugar de π para que la cuenta
  sea exacta, se calcula así:

  ```text
  (volumen-cilindro 10 5)
  = (* 314/100 (cuadrado 10) 5)
  = (* 314/100 (* 10 10) 5)
  = (* 314/100 100 5)
  = 1570
  ```

  Cada paso reemplaza una expresión por otra que vale lo mismo: primero la aplicación de
  `volumen-cilindro` por su cuerpo, después la de `cuadrado` por el suyo, y al final las cuentas.
- **Aplicar antes de tiempo.** `mitad-del-anterior` usa `anterior`, que se define al final del
  bloque. La definición se acepta, y `procedure?` confirma que es un procedimiento. Pero aplicarlo
  evalúa el cuerpo, `(anterior n)` no tiene valor todavía, y el intérprete responde
  `✗ variable no definida: anterior`. La última definición no llega a evaluarse, porque
  **Ejecutar** se detiene en el primer error.
- **Una constante, en cambio, se evalúa en el acto.** Escrita antes de definir `anterior`,
  `(define ocho (anterior 9))` daría el error al definir, porque su segunda parte no es un `lambda`
  sino una combinación, y `define` la evalúa en ese momento.

Para probar una variante: mover la definición de `anterior` antes de la aplicación, y ejecutar otra
vez; definir `cuadruple` usando `doble`, y `doble` después.

## Cantidad variable de argumentos

`+`, `max` y `list` aceptan cualquier cantidad de argumentos. Un procedimiento propio también puede
hacerlo, según cómo se escriba su lista de parámetros.

::: ejemplo 1-5-aridad-variable Cantidad variable de argumentos
<small>Fuentes: TYS-3.1.2-ej1, UA-T2-4.4, TSPL-2.5-ej5, L16-ej5.</small>
:::

- **Primitivas de aridad variable.** `(+) ⇒ 0`, `(+ 5) ⇒ 5`, `(max 4 9 2 7) ⇒ 9` y
  `(list) ⇒ ()`. Sin argumentos, `+` devuelve 0, el valor neutro de la suma (sección 1.4).
- **Una lista propia de parámetros.** `(lambda (x y) …)` recibe exactamente dos argumentos, ni uno
  más ni uno menos. Es la forma de todos los procedimientos anteriores.
- **Un solo símbolo, sin paréntesis.** En `(lambda args (length args))`, la lista de parámetros es
  un símbolo, `args`. El procedimiento acepta cualquier cantidad de argumentos, también ninguna, y
  `args` se liga a la **lista** de todos ellos. Por eso `cantidad` devuelve el largo de esa lista.
  Con la forma corta de `define`, el símbolo va después de un punto: `(define (con-etiqueta . datos) …)`
  liga `datos` a la lista de los argumentos, y `(con-etiqueta 1 2 3) ⇒ (datos 1 2 3)`.
- **Una lista con punto.** `(a b . resto)` es una lista impropia de parámetros (sección 1.3). Los
  nombres antes del punto son **obligatorios**, uno por argumento, y el nombre después del punto se
  liga a la lista de los argumentos que sobran, que puede ser vacía: `(dos-y-resto 1 2) ⇒ (1 2 ())`
  y `(dos-y-resto 1 2 3 4 5) ⇒ (1 2 (3 4 5))`. Con un solo argumento, falta `b`, y el intérprete
  responde con el error de aridad.

| Parámetros | Con `lambda` | Con el `define` corto | Argumentos que acepta |
|---|---|---|---|
| lista propia | `(lambda (x y) …)` | `(define (f x y) …)` | exactamente dos |
| un símbolo | `(lambda args …)` | `(define (f . args) …)` | cualquier cantidad; `args` es su lista |
| lista con punto | `(lambda (x . resto) …)` | `(define (f x . resto) …)` | uno o más; `resto` es la lista de los demás |

Para probar una variante: definir `primero-de-todos`, que recibe uno o más argumentos y devuelve el
primero; aplicar `(lambda args args)` a tres argumentos y comparar el resultado con `list`.

## apply

Con un procedimiento de aridad variable aparece el problema inverso: los argumentos ya están en una
lista, y hay que pasarlos sueltos. Si `notas` vale `(7 9 4 10)`, `(max notas)` le pasa a `max` un
solo argumento, la lista, y da un error de tipo: `max` espera números. `apply` resuelve eso:
`(apply f lista)` aplica `f` a los elementos de la lista, como si se hubieran escrito uno por uno.

::: ejemplo 1-5-apply apply
<small>Fuentes: TYS-3.2-ej1, TYS-3.2-ej2, CA-ej-apply-builtin, CA-ej-symbol-append.</small>
:::

- **Una lista de argumentos.** `(apply + '(1 2 3))` es lo mismo que `(+ 1 2 3)`, y vale 6. Con
  `notas`, `(apply + notas)` suma las cuatro notas, `(apply max notas)` da la mayor y
  `(apply min notas)` la menor. El promedio es la suma dividida por el largo, `15/2`, exacto. Con la
  lista vacía, `(apply + '())` es `(+)`, y vale 0. Con otros procedimientos es igual:
  `(apply * '(2 3 4))` es `(* 2 3 4)`, 24, y el procedimiento puede ser un `lambda`:
  `(apply (lambda (a b) (- a b)) '(10 3))` le pasa 10 y 3, y vale 7.
- **Argumentos sueltos antes de la lista.** `apply` acepta argumentos entre el procedimiento y la
  lista, y los pone delante de los elementos de la lista: `(apply + 1 2 '(3 4 5))` es
  `(+ 1 2 3 4 5)`, y `(apply list 'a 'b '(c d))` es `(list 'a 'b 'c 'd)`. Del mismo modo,
  `(apply max 3 notas)` es `(max 3 7 9 4 10)`: el 3 es un candidato más, y el máximo sigue siendo
  10. Sirve para comparar un número suelto con todos los de una lista.
- **Cualquier procedimiento.** `apply` no exige aridad variable: `(apply cons '(1 2))` es
  `(cons 1 2)`, y funciona porque la lista tiene exactamente los dos elementos que pide `cons`.
  `(apply string-append …)` une las cadenas de una lista.
- **Con un procedimiento propio.** `promedio` recibe uno o más números: `primero` es obligatorio,
  porque el promedio de ningún número no existe, y `resto` junta los demás. Para sumarlos todos, el
  cuerpo usa `apply` con `primero` suelto y `resto` como lista: `(apply + primero resto)`. La
  cantidad de números es 1 más el largo de `resto`. En `(promedio 7 9 4 10)`, `primero` se liga a
  7 y `resto` a la lista `(9 4 10)`, que en la traza se escribe citada:

  ```text
  (promedio 7 9 4 10)
  = (/ (apply + 7 '(9 4 10)) (+ 1 (length '(9 4 10))))
  = (/ (+ 7 9 4 10) (+ 1 (length '(9 4 10))))
  = (/ 30 (+ 1 (length '(9 4 10))))
  = (/ 30 (+ 1 3))
  = (/ 30 4)
  = 15/2
  ```

  Con un solo número, `(promedio 8)`, `resto` es la lista vacía: la suma es `(apply + 8 '())`, que
  es `(+ 8)`, y se divide por 1, así que vale 8. `(apply promedio notas)` le pasa a `promedio` las
  cuatro notas sueltas, y da lo mismo que `(promedio 7 9 4 10)`.
- **Símbolos pegados.** `simbolo-pegado` recibe cualquier cantidad de cadenas y devuelve el
  símbolo que forman juntas. `partes` es la lista de las cadenas; `(apply string-append partes)`
  las une en una sola, y `string->symbol` (sección 1.3) la convierte en símbolo:
  `(simbolo-pegado "mate" "-" "cocido") ⇒ mate-cocido`. Si lo que se tiene es un símbolo, se pasa
  antes a cadena con `symbol->string`, como `'mate` en `(simbolo-pegado "es-" (symbol->string 'mate)
  "?") ⇒ es-mate?`. Así se pueden armar nombres nuevos a partir de otros: el nombre del predicado
  que corresponde a `mate`, por ejemplo.
- **El último argumento es una lista.** En `(apply + 1 2)`, el último argumento es 2, y el
  intérprete del sitio responde `✗ apply to non-list: 2`, uno de los pocos mensajes que no traduce.

Para probar una variante: calcular con `apply` el máximo de `notas` y de 12 a la vez; aplicar
`promedio` a un solo número, y a `1 2`, y explicar por qué el segundo resultado es `3/2`; armar con
`simbolo-pegado` el símbolo `cuadrado-de-mate` a partir de los símbolos `cuadrado` y `mate`.

::: haskell
En Haskell, un procedimiento sin nombre se escribe con una barra invertida, que recuerda a λ, y una
flecha: `\x -> x + 2`. Una función con nombre se define como una ecuación, con los parámetros
después del nombre y sin paréntesis, y su **firma de tipo** dice qué recibe y qué devuelve:

```haskell
cuadrado :: Integer -> Integer
cuadrado x = x * x

area :: Double -> Double -> Double
area largo ancho = largo * ancho
```

```haskell
ghci> (\x -> x + 2) 5
7
ghci> cuadrado 21
441
ghci> area 5 3
15.0
```

La aplicación no lleva paréntesis ni comas: `area 5 3` aplica `area` a 5 y a 3. La firma
`Double -> Double -> Double` se lee «recibe un número, después otro, y devuelve un número»: en
Haskell, una función de dos parámetros recibe uno y devuelve una función que espera el otro, de modo
que `area 5` es una función que todavía espera el ancho. El capítulo 5 hace lo mismo en Scheme, y
lo llama **currificación**.

Una función de Haskell tiene una cantidad fija de parámetros, y no hay `apply`: cuando la cantidad
de datos varía, se pasa una lista, como en `sum [7, 9, 4, 10]` o `maximum [7, 9, 4, 10]`. En OCaml,
un dialecto de ML, `fun x -> x + 2` es el `lambda`, y una función con nombre se define con `let`:

```ocaml
# let cuadrado x = x * x;;
val cuadrado : int -> int = <fun>
# cuadrado 21;;
- : int = 441
```

El intérprete de OCaml también escribe una función sin mostrar su código, como `<fun>`, igual que
Scheme escribe `#<procedure>`.
:::

Ejercicios de esta sección: [Práctica 1.5](./practica-1-5.md) (primero los ★).
