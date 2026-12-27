---
prev:
  text: "1.6 Condicionales"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-6
next:
  text: "1.8 Primera recursión"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-8
---

# 1.7 Variables léxicas

La sección 1.5 mostró que los parámetros de un procedimiento son **locales**: el `x` de `cuadrado`
existe solo dentro de su cuerpo, y no tiene nada que ver con un `x` global. Esta sección presenta
tres maneras de crear nombres locales sin escribir un procedimiento aparte: `let`, `let*` y los
`define` internos. Con ellas aparece la pregunta de fondo: en un programa con varias variables del
mismo nombre, ¿a cuál se refiere cada aparición? Scheme responde mirando solo el texto del programa,
y por eso sus variables se llaman **léxicas**. La sección termina con la consecuencia más importante
de esa regla: un procedimiento que devuelve otro procedimiento conserva las ligaduras visibles en el
lugar donde está escrito. Las otras dos formas de nombres locales de R5RS, `letrec` y el `let` con
nombre, sirven para la recursión, y llegan en la sección 1.8.

::: actividad
Un libro de geometría escribe: «el área de un triángulo de lados a, b y c es
√(s(s − a)(s − b)(s − c)), **donde** s = (a + b + c)/2». Calcular a mano el área del triángulo de
lados 5, 5 y 6 de dos maneras: primero sin usar s, escribiendo la suma cada vez que hace falta, y
después calculando s una sola vez. ¿Cuántas veces se calcula la suma en cada manera? ¿Qué parte de
la frase del libro dice que s es un nombre que vale solo para esa fórmula?
:::

## let

`let` liga uno o más nombres a valores, y evalúa una expresión, su **cuerpo**, con esos nombres. La
primera parte es la lista de las **ligaduras**: cada una es una lista con un nombre y una
expresión, que da el valor de ese nombre.

```scheme sin-ejecutar
(let ((nombre-1 expresión-1)
      …
      (nombre-n expresión-n))
  cuerpo)
```

::: ejemplo 1-7-let let
<small>Fuentes: TYS-5.1-ej1, TSPL-2.4-ej1, TSPL-2.4-ej2.</small>
:::

- **Una variable.** `(let ((x 4)) (* x x))` liga `x` a 4 y evalúa el cuerpo, `(* x x)`, con esa
  ligadura: vale 16. Los paréntesis dobles son la lista de las ligaduras, que aquí tiene una sola,
  `(x 4)`.
- **Varias variables.** `(let ((x 1) (y 2) (z 3)) (list x y z)) ⇒ (1 2 3)`. Con `base` y `altura`,
  el cuerpo calcula el área de un triángulo, como el `lambda` de la sección 1.5: `(/ (* 6 5) 2)`,
  que vale 15.
- **Las expresiones, antes que el cuerpo.** En `(let ((a (+ 2 3)) (b (* 2 3))) …)`, primero se
  evalúan `(+ 2 3)` y `(* 2 3)`, y `a` y `b` se ligan a sus valores, 5 y 6. Solo después se evalúa
  el cuerpo, `(list a b (+ a b))`, que vale `(5 6 11)`.
- **Para no repetir una subexpresión.** `(+ (* 7 4) (- (* 7 4) 1))` calcula `(* 7 4)` dos veces. El
  `let` siguiente la calcula una vez, la llama `p`, y escribe el cuerpo con ese nombre:
  `(+ p (- p 1))` vale lo mismo, 55.
- **En un procedimiento.** `precio-y-descuento` calcula una vez el precio con IVA, `con-iva`, y lo
  usa dos veces: como primer elemento de la lista y para calcular el precio con un 10 % de
  descuento. `121/100` y `9/10` son racionales exactos (sección 1.2), así que el resultado también
  lo es:

  ```text
  (precio-y-descuento 1000)
  = (let ((con-iva (* 1000 121/100))) (list con-iva (* con-iva 9/10)))
  = (let ((con-iva 1210)) (list con-iva (* con-iva 9/10)))
  = (list 1210 (* 1210 9/10))     ; el cuerpo, con 1210 en lugar de con-iva
  = (list 1210 1089)
  = (1210 1089)
  ```

- **Un `let` es una expresión.** Tiene un valor, el de su cuerpo, y puede ir donde va cualquier
  valor: `(+ 1 (let ((x 10)) (* x x)))` suma 1 a 100.
- **Las ligaduras no se ven entre sí.** En la última forma, la expresión de `b` usa `a`, y el
  intérprete responde `✗ variable no definida: a`. El nombre `a` existe solo en el **cuerpo** del
  `let`, no en las expresiones de sus ligaduras. Más abajo se ve por qué, y `let*` resuelve el caso.

*The Scheme Programming Language* escribe las ligaduras entre corchetes, `(let ([x 4]) …)`. Es la
notación de R6RS, que también acepta el intérprete del sitio y DrRacket con `#lang racket`. R5RS
no la tiene, y DrRacket en modo R5RS (`plt-r5rs`) la rechaza: `` read-syntax: illegal use of `[` ``.
Este curso escribe siempre paréntesis.

La sección 1.6 escribía `codigo-de-area-2` con la búsqueda dos veces: una para preguntar si la
ciudad está en la tabla y otra para tomar su código. Con un `let`, la búsqueda se hace una vez, y
el `if` pregunta por su resultado:

```scheme
(define codigos '((rosario . 341) (santa-fe . 342) (parana . 343) (cordoba . 351)))
(define (codigo-de-area ciudad)
  (let ((par (assq ciudad codigos)))
    (if par (cdr par) 'desconocido)))
(codigo-de-area 'parana)
(codigo-de-area 'mendoza)
```

Paraná está en la tabla: `assq` devuelve el par `(parana . 343)`, que cuenta como verdadero, y el
`if` toma su `cdr`, 343. Mendoza no está: `par` vale `#f`, y el resultado es el símbolo
`desconocido`.

Para probar una variante: agregar a `precio-y-descuento` un tercer elemento, el IVA solo
(`con-iva` menos `precio`); escribir un `let` con tres variables, el largo, el ancho y el alto de una
caja, cuyo cuerpo calcule su volumen.

## let es un lambda aplicado

Un `let` no agrega nada que no se pudiera escribir con lo que presentó la sección 1.5: es la
aplicación de un `lambda` cuyos parámetros son los nombres del `let`, a los valores de sus
expresiones. Las dos formas siguientes dicen lo mismo:

```scheme sin-ejecutar
(let ((nombre-1 expresión-1) … (nombre-n expresión-n)) cuerpo)
((lambda (nombre-1 … nombre-n) cuerpo) expresión-1 … expresión-n)
```

::: ejemplo 1-7-let-es-lambda let es un lambda aplicado
<small>Fuente: TSPL-2.5-ej4.</small>
:::

- **La misma cuenta, de dos maneras.** El primer `let` liga `x` a 3 e `y` a 4. El `lambda` que le
  sigue tiene los parámetros `x` e `y`, y se aplica a 3 y 4. Las dos formas se evalúan igual por
  sustitución:

  ```text
  ((lambda (x y) (+ (* x x) (* y y))) 3 4)
  = (+ (* 3 3) (* 4 4))     ; el cuerpo, con 3 en lugar de x y 4 en lugar de y
  = (+ 9 16)
  = 25
  ```

- **Nombres y argumentos.** En el `let`, cada nombre va junto a su expresión; en el `lambda`, los
  nombres van juntos al principio y los argumentos juntos al final. Con dos o tres variables el
  `let` se lee mejor: no hace falta contar posiciones para saber que `nombre` vale `"Ana"`.
- **Dentro de un procedimiento.** `siguiente-al-doble` usa un `let` para nombrar el doble de `n`, y
  `siguiente-al-doble-con-lambda` escribe lo mismo con un `lambda`. Las dos dan 41 con 20.
- **Sin variables.** `(let () 5)` es un `let` sin ligaduras, y equivale a `((lambda () 5))`, el
  `lambda` sin parámetros de la sección 1.5. Los dos valen 5.

La equivalencia explica la última forma del ejemplo anterior. `(let ((a 2) (b (* a 10))) (+ a b))`
es `((lambda (a b) (+ a b)) 2 (* a 10))`, y `(* a 10)` es un **argumento**: se evalúa afuera del
`lambda`, antes de aplicarlo, donde `a` todavía no existe. Por eso las expresiones de un `let` no
ven sus propias variables. Un `let` es, como la forma corta de `define`, **azúcar sintáctica**: el
intérprete podría reescribir cada `let` como un `lambda` aplicado, y el resultado sería el mismo.
Los ejercicios 1-7-01 y 1-7-17 hacen esa reescritura a mano.

Para probar una variante: reescribir con un `lambda` el `let` de `precio-y-descuento`, y comprobar
que da `(1210 1089)`; aplicar `(lambda (nombre edad) (list nombre edad))` a un solo argumento, y
leer el error de aridad.

## Ámbito léxico y sombra

Una **ligadura** asocia un nombre a un valor: el `define` del nivel superior crea una, cada
parámetro de un procedimiento crea una al aplicarlo, y cada variable de un `let` crea una al
evaluarlo. El **ámbito** de una ligadura es la parte del texto del programa donde el nombre se
refiere a ella:

- el de un `define` del nivel superior es todo el programa;
- el de un parámetro es el cuerpo de su `lambda`;
- el de una variable de `let` es el cuerpo del `let`, sin las expresiones de las ligaduras.

Cuando dos ligaduras tienen el mismo nombre y una está dentro del ámbito de la otra, la de adentro
**hace sombra** a la de afuera: en su ámbito, el nombre se refiere a la más cercana que lo encierra.
Para saber a qué ligadura se refiere una aparición de un nombre, alcanza con leer el programa y
buscar, desde esa aparición hacia afuera, la primera ligadura que la encierra. Esa regla, que solo
mira el texto, se llama **ámbito léxico**.

::: ejemplo 1-7-ambito-lexico El ámbito léxico
<small>Fuentes: TYS-5-ej1, TYS-5-ej3, TYS-5.1-ej2, TSPL-2.4-ej4.</small>
:::

- **Una global y un parámetro.** `x` es una variable global que vale 20, y `mas-dos` tiene un
  parámetro que también se llama `x`. Dentro del cuerpo de `mas-dos`, `(+ x 2)`, el parámetro hace
  sombra a la global: `(mas-dos 3)` suma 2 a 3. En `(mas-dos x)`, el argumento `x` está **afuera**
  del cuerpo, así que es la global, 20, y el resultado es 22. Aplicar `mas-dos` no cambia la global,
  que sigue valiendo 20: el parámetro es otra variable, que existe mientras se evalúa el cuerpo.
  *Teach Yourself Scheme in Fixnum Days* reescribe `mas-dos` para que cambie su parámetro con
  `set!`, y comprueba que la global tampoco cambia; la Parte I no cambia el valor de ninguna
  variable, así que esa versión no aparece.
- **Las expresiones de un `let` miran afuera.** En `(let ((x 1) (y x)) (+ x y))`, la expresión de
  `y` está fuera del cuerpo del `let`: su `x` es la global, 20. El cuerpo ve las dos ligaduras del
  `let`, y suma 1 y 20.
- **Un `let` dentro de otro.** El de afuera liga `x` a 1. El de adentro liga otra `x`, y su
  expresión, `(+ x 1)`, está en el cuerpo del de afuera pero fuera del cuerpo del de adentro. Los
  comentarios marcan qué `x` ve cada parte:

  ```scheme sin-ejecutar
  (let ((x 1))              ; el ámbito de esta x es el cuerpo, que sigue
    (let ((x (+ x 1)))      ; (+ x 1) está en ese ámbito: x vale 1, y la x nueva vale 2
      (+ x x)))             ; la x de adentro hace sombra a la de afuera: (+ 2 2)
  ```

- **Cuando la sombra termina.** En `(list (let ((x 2)) x) x)`, el `let` de adentro termina después
  de su primer elemento. El segundo elemento, `x`, ya está fuera de su ámbito, y vuelve a ser la
  `x` de afuera: el resultado es `(2 1)`.
- **Renombrar para no sombrear.** Si la variable de adentro se llama `x-mas-uno`, ninguna `x` hace
  sombra a otra, y el valor no cambia: 4. Un nombre nuevo hace el programa más fácil de leer, porque
  cada nombre se refiere a una sola cosa. El ejercicio 1-7-12 practica ese cambio.
- **La global, al final.** Después de todos los `let`, `x` vale 20: ninguno la cambió. Un `let`
  crea ligaduras nuevas, y no toca las que ya existen.

Para probar una variante: cambiar el `(y x)` del segundo `let` por `(y (* x 2))` y predecir el
valor; escribir un `let` dentro de otro en el que la `x` de adentro valga el triple de la de afuera.

## Sombrear un primitivo

Los nombres de los procedimientos primitivos, como `cons` o `+`, son variables como cualquier otra
(sección 1.4): se ligan a un procedimiento en el entorno global. Una variable local con el mismo
nombre les hace sombra, igual que a una variable global definida por el programa.

::: ejemplo 1-7-sombrear-primitivos Sombrear un primitivo
<small>Fuentes: TYS-5.1-ej5, TSPL-2.4-ej3.</small>
:::

- **`cons` que suma.** El primer `let` liga `cons` a un `lambda` que suma sus dos argumentos. En su
  cuerpo, `(cons 1 2)` aplica ese `lambda`, y vale 3. Afuera del `let`, `cons` vuelve a ser el
  primitivo, y `(cons 1 2)` es el par `(1 . 2)`.
- **Una variable como operador.** En `(let ((f +)) (f 2 3))`, el operador `f` es una variable cuyo
  valor es el procedimiento de sumar. La regla de la combinación (sección 1.4) evalúa el operador
  como cualquier otra expresión, y por eso puede ser un nombre local.
- **`+` que multiplica.** En `(let ((+ *)) (+ 2 3))`, `+` es una variable local ligada al
  procedimiento de multiplicar, y el resultado es 6. Afuera, `(+ 2 3)` vuelve a valer 5.
- **También en un `let` anidado.** El `lambda` de `doble`, `(lambda (n) (+ n 2))`, está escrito
  dentro del cuerpo del `let` que liga `+` a `*`, así que su `+` multiplica: `(doble 10)` es
  `(* 10 2)`, y vale 20. Leído fuera de ese `let`, el mismo `lambda` sumaría 2. Lo que decide a qué
  `+` se refiere es dónde está escrito el `lambda`.

La sección 1.5 ligó otro nombre al procedimiento de sumar con `(define suma +)`, que agrega un
nombre global. Un `let` no agrega ni cambia nada fuera de su cuerpo. Aun así, sombrear un
primitivo confunde a quien lee: el ejercicio 1-7-02 lo hace a propósito, para practicar la regla, y
un programa real elige otro nombre.

Para probar una variante: ligar `list` a `cons` en un `let` y aplicarlo a 1 y 2; ligar a la vez
`+` a `-` y `-` a `+`, y predecir el valor de `(- 12 (+ 9 4))` en el cuerpo.

## let*

A veces un valor local se calcula a partir de otro: primero el subtotal, después el descuento, que
depende del subtotal. Con `let` hay que anidar un `let` por paso, porque las expresiones de un mismo
`let` no se ven entre sí. `let*` liga sus variables **una por una**, y la expresión de cada una ve
las variables anteriores. Es una abreviatura de los `let` anidados, uno por variable:

```scheme sin-ejecutar
(let* ((nombre-1 expresión-1) (nombre-2 expresión-2) (nombre-3 expresión-3))
  cuerpo)

(let ((nombre-1 expresión-1))
  (let ((nombre-2 expresión-2))
    (let ((nombre-3 expresión-3))
      cuerpo)))
```

::: ejemplo 1-7-let-estrella let*
<small>Fuentes: TYS-5.1-ej3, TYS-5.1-ej4, TEC-EX-06..09.</small>
:::

- **En secuencia.** En `(let* ((x 1) (y x)) (+ x y))`, primero se liga `x` a 1, y después se
  evalúa la expresión de `y`, que ya ve esa `x`: `y` vale 1, y el cuerpo, 2.
- **La abreviatura.** Los dos `let` anidados dan lo mismo: el de adentro está en el cuerpo del de
  afuera, así que su expresión `x` ve la `x` que vale 1. `let*` es azúcar sintáctica para esa
  escritura.
- **Una cadena de pasos.** `total-a-pagar` nombra tres valores, y cada uno usa los anteriores:
  `subtotal` es el precio por la cantidad; `descuento` es el 10 % del subtotal si llega a 10000, y 0
  si no; `neto` es el subtotal menos el descuento. Con 1500 y 8, los pasos son
  `subtotal` = 12000, `descuento` = `(if (>= 12000 10000) (/ 12000 10) 0)` = 1200 y
  `neto` = 10800. Con 1500 y 4, el subtotal es 6000, que no llega, y no hay descuento.
- **`let` frente a `let*`.** Con una `x` global que vale 20, el `let` da 21, porque la expresión de
  `y` ve la global (como en el ejemplo del ámbito léxico), y el `let*` da 2, porque ve la `x` que
  acaba de ligar.
- **Un nombre repetido.** `(let* ((n 5) (n (* n n)) (n (+ n 1))) n)` liga tres variables `n`, cada
  una en el ámbito de la anterior, y cada una le hace sombra a la anterior: 5, después 25, después
  26. En un `let`, en cambio, un nombre repetido es un error: `(let ((x 1) (x 2)) x)` responde
  `✗ let: duplicate bound variable` en el sitio, y `let: duplicate identifier` en DrRacket.

Cuando los valores no dependen unos de otros, conviene `let`, que lo dice; cuando forman una
cadena, `let*`.

Para probar una variante: agregar a `total-a-pagar` un cuarto paso, el IVA del neto, y devolverlo
en la lista; cambiar el `let*` de `total-a-pagar` por un `let` y leer el error.

## Definiciones internas

Un `define` también puede ir **al principio de un cuerpo**: el de un `lambda`, el de un `define`
con la forma corta o el de un `let`. Esa **definición interna** liga el nombre solo dentro de ese
cuerpo. Un cuerpo puede tener varias definiciones internas, y después de ellas va **una sola
expresión**, cuyo valor es el del cuerpo:

```scheme sin-ejecutar
(define (nombre parámetro …)
  (define nombre-local-1 expresión-1)
  (define nombre-local-2 expresión-2)
  expresión)
```

R5RS permite varias expresiones después de las definiciones: se evalúan en orden y el cuerpo vale
la última, así que las anteriores solo sirven por sus efectos. La Parte I no tiene efectos, y por
eso el curso escribe siempre una sola.

::: ejemplo 1-7-definiciones-internas Definiciones internas
<small>Fuentes: TSPL-3.5-ej1, C211-24-Lec17; de FRBA-M6, la definición local.</small>
:::

- **Un nombre local para un valor.** `promedio-de-tres` define `suma` dentro de su cuerpo, y la
  expresión final la divide por 3. Con 7, 8 y 9, `suma` vale 24 y el promedio es 8; con 7, 8 y 10,
  el promedio es el racional exacto `25/3`. Es lo mismo que un `let` con `suma`, escrito como en
  matemática: «el promedio es la suma dividida por 3, donde la suma es…».
- **Un procedimiento interno.** `precios-con-iva` define `con-iva`, que suma el impuesto a un
  precio. El cuerpo de `con-iva` usa `tasa`, que no es su parámetro: es el parámetro del
  procedimiento que lo contiene, y está a la vista porque `con-iva` está escrito dentro de su
  cuerpo. Así no hace falta pasarle la tasa en cada llamada. Con la tasa 21/100, 100 pasa a 121 y
  200 a 242.
- **Sombra a un global.** El global `escalado` multiplica por 10. Dentro del `let`, una definición
  interna liga otro `escalado`, que multiplica por `k`, 3, y `(escalado 4)` vale 12. Afuera, el
  global sigue igual: `(escalado 4) ⇒ 40`.
- **Afuera no existe.** `suma` se definió dentro de `promedio-de-tres`, y en el nivel superior el
  intérprete responde `✗ variable no definida: suma`.

R5RS pide una condición más: la expresión de una definición interna no puede usar el **valor** de
otra definición del mismo cuerpo. Este bloque no es R5RS:

```scheme sin-ejecutar
(define (cuadruple-encadenado n)
  (define doble (* 2 n))
  (define cuadruple (* 2 doble))    ; usa el valor de doble
  cuadruple)
```

DrRacket en modo R5RS responde `doble: undefined; cannot use before initialization`. El intérprete
del sitio y `#lang racket` lo aceptan, porque evalúan las definiciones internas en orden, como manda
R7RS, la versión siguiente del estándar. La Parte I usa la regla de R5RS: para una cadena de
valores, `let*`. Un procedimiento interno, en cambio, sí puede usar otro, porque su cuerpo no se
evalúa al definirlo (sección 1.5, «Nombres que todavía no existen»); la sección 1.8 aprovecha eso.

| Forma | Dónde se ven los nombres | Cuándo conviene |
|---|---|---|
| `let` | en el cuerpo | valores que no dependen unos de otros |
| `let*` | en el cuerpo y en las expresiones que siguen | una cadena de pasos |
| `define` interno | en todo el cuerpo, también en los procedimientos internos | procedimientos auxiliares, y nombres que se leen como el «donde» de la matemática |

Para probar una variante: agregar a `precios-con-iva` un tercer precio; escribir
`promedio-de-tres` con un `let` en lugar del `define` interno.

## Herón, con y sin nombres locales

La fórmula de Herón calcula el área de un triángulo a partir de sus tres lados, con el
semiperímetro s, la mitad de la suma de los lados. Es el cálculo de la actividad del principio.

::: ejemplo 1-7-area-de-heron Herón, con y sin nombres locales
<small>Fuente: UCO-T2-EJ.</small>
:::

- **Sin nombres locales.** `area-1` escribe `(/ (+ a b c) 2)` cuatro veces, y lo calcula cuatro
  veces en cada llamada. Además, cuesta leer que los cuatro factores son s, s − a, s − b y s − c.
- **Con `let`.** `area-2` liga `s` al semiperímetro, y el cuerpo es la fórmula del libro. La suma se
  calcula una vez.
- **Con `let*`.** `area-3` nombra también el producto, que usa `s`, así que necesita `let*`. El
  cuerpo queda en `(sqrt producto)`.
- **Con un `define` interno.** `area-4` define `s` al principio del cuerpo, y la expresión final es
  otra vez la fórmula. Se lee como el «donde» del libro.
- **Los mismos valores.** Las cuatro dan 6.0 con los lados 3, 4 y 5, y 12.0 con 5, 5 y 6. El
  resultado es inexacto porque `sqrt` lo es en el sitio (sección 1.2), aunque la raíz sea exacta;
  DrRacket, con el lenguaje R5RS, responde los exactos 6 y 12.
  El triángulo equilátero de lado 1 tiene un área irracional, √3/4, que el sitio escribe
  aproximado: 0.4330127018922193.

Nombrar una subexpresión no cambia el valor, porque la Parte I no tiene efectos: calcularla una o
cuatro veces da lo mismo. Cambia lo que cuesta calcular, y cambia lo que se lee. El ejercicio 1-7-03
vuelve sobre eso.

Para probar una variante: escribir `perimetro-y-area`, que reciba los tres lados y devuelva la
lista del perímetro y el área; aplicar `area-2` a 1, 2 y 3, y explicar el resultado.

## Variables libres y ligadas

En una expresión, una aparición de una variable es **ligada** si la expresión contiene la ligadura
a la que se refiere, y **libre** si no. En `(lambda (x) (+ x y))`, `x` es ligada, porque el `lambda`
la liga, e `y` es libre; `+` también es libre, aunque nadie lo note, porque su valor viene del
entorno global. En `(let ((y 2)) (lambda (x) (+ x y)))`, en cambio, `y` es ligada: el `let` que
encierra al `lambda` la liga. Que una variable sea libre o ligada depende de la expresión que se
mira. La sección 6.4 vuelve sobre estas dos ideas en el cálculo lambda, donde sirven para sustituir
una variable sin cambiar a qué ligadura se refieren las demás.

El valor de una variable ligada lo da su ligadura. El de una libre viene de afuera del
procedimiento, y hay dos respuestas posibles a la pregunta de dónde: de afuera del lugar donde el
procedimiento está **escrito**, o de afuera del lugar donde se lo **llama**. La primera es el ámbito
léxico, el de Scheme; la segunda se llama **ámbito dinámico**.

::: ejemplo 1-7-lexico-frente-a-dinamico Léxico frente a dinámico
<small>Fuentes: UCO-T1-EJ, TYS-5.2-ej2, TSPL-2.5-ej3, UA-T5b-6.</small>
:::

- **Una variable libre.** En el cuerpo de `nivel-visto`, `nivel` es libre. `nivel-visto` está
  escrito en el nivel superior, así que su `nivel` es la global, `global`.
- **Llamado desde otro procedimiento.** `visto-desde` tiene un parámetro `nivel` y llama a
  `nivel-visto`. La llamada está dentro del ámbito del parámetro, pero el cuerpo de `nivel-visto`
  no: está escrito afuera. Por eso `(visto-desde 'parametro) ⇒ global`. Lo mismo pasa con un `let`
  que liga `nivel`: no cambia lo que ve `nivel-visto`.
- **Un impuesto.** `con-iva` lee la `tasa` global, 21. Un `let` que liga `tasa` a 10 alrededor de
  la llamada no la cambia: `(con-iva 100)` vale 121 también ahí. La expresión de la forma siguiente,
  en cambio, está **escrita** dentro del `let`, y ve la `tasa` local: vale 110.
- **Un `lambda` escrito dentro de un `let`.** `con-recargo` es el valor de un `let` que liga `tasa`
  a 5: el `lambda` está escrito dentro de ese `let`, así que su `tasa` es la que vale 5. El `let`
  ya terminó cuando se aplica `con-recargo`, pero la ligadura sigue a su disposición: el
  procedimiento la **conserva**. Por eso `(con-recargo 100)` vale 105, también dentro de un `let`
  que liga `tasa` a 50. La global no cambió: sigue en 21.

Con ámbito dinámico, una variable libre se busca entre las ligaduras **vigentes en el momento de la
llamada**: la del parámetro o el `let` más reciente que todavía no terminó. El ámbito dinámico no
existe en Scheme, y no se puede ejecutar aquí; la tabla compara lo que respondería con lo que
responde Scheme.

| Expresión | Ámbito léxico (Scheme) | Ámbito dinámico |
|---|---|---|
| `(visto-desde 'parametro)` | `global` | `parametro`: la ligadura vigente es el parámetro de `visto-desde` |
| `(let ((nivel 'let)) (nivel-visto))` | `global` | `let` |
| `(let ((tasa 10)) (con-iva 100))` | `121` | `110` |
| `(let ((tasa 50)) (con-recargo 100))` | `105` | `150`: el `let` de la tasa 5 ya terminó, y la vigente es la de 50 |

El primer Lisp, de 1960, buscaba las variables libres de esa manera, y varios dialectos lo
siguieron. Scheme, en 1975, fue el primer Lisp que adoptó el ámbito léxico, que hoy usan casi todos
los lenguajes. La ventaja es la que mostró el ejemplo: para saber qué valor usa un procedimiento,
alcanza con leer dónde está escrito, sin saber desde dónde se lo llama. *Fixnum Days* presenta
además `fluid-let`, que imita el ámbito dinámico cambiando el valor de una variable mientras dura
una expresión; necesita `set!`, y la Parte I no la usa.

Para probar una variante: definir una `tasa` dentro de `con-iva`, con un `let`, y comprobar que el
`let` de afuera sigue sin importar; escribir `visto-desde` para que devuelva su propio `nivel` en
lugar de llamar a `nivel-visto`.

## Un procedimiento que devuelve un procedimiento

`con-recargo` mostró un `lambda` que conserva una ligadura del `let` donde está escrito. Lo mismo
pasa con un `lambda` escrito en el cuerpo de otro procedimiento: conserva los parámetros de ese
procedimiento. Así, un procedimiento puede **fabricar** procedimientos.

::: ejemplo 1-7-sumador Un procedimiento que devuelve un procedimiento
<small>Ejemplo propio.</small>
:::

- **El valor es un procedimiento.** El cuerpo de `sumador` es un `lambda`, así que `(sumador 2)`
  no suma nada: devuelve el procedimiento que suma 2 a su argumento, y el intérprete lo escribe
  `#<procedure>`.
- **La aplicación anidada.** En `((sumador 2) 3)`, el operador es la combinación `(sumador 2)`. La
  regla de la sección 1.4 la evalúa como cualquier operador, y su valor es un procedimiento, que se
  aplica a 3. En el modelo de sustitución, el 2 queda escrito en el cuerpo del `lambda`:

  ```text
  ((sumador 2) 3)
  = ((lambda (m) (+ 2 m)) 3)     ; el cuerpo de sumador, con 2 en lugar de n
  = (+ 2 3)
  = 5
  ```

- **Un procedimiento por llamada.** `mas-cinco` y `mas-cien` son dos procedimientos distintos,
  cada uno con su propio `n`: 5 y 100. `(mas-cinco (mas-cien 1))` suma primero 100 y después 5, y
  vale 106.
- **Con la forma larga.** `multiplicador` es un `lambda` cuyo cuerpo es otro `lambda`: recibe `k`
  y devuelve el procedimiento que multiplica por `k`. `doble` y `triple` son dos de esos
  procedimientos, y `(list (doble 7) (triple 7)) ⇒ (14 21)`.
- **El `n` que conserva.** `mas-cinco` sigue sumando 5 dentro de un `let` que liga otro `n` a
  1000: el `n` de su cuerpo es el parámetro de `sumador` en la llamada que lo armó. Con ámbito
  dinámico, en cambio, ese parámetro ya no estaría vigente, y el resultado sería 1001.

Un procedimiento junto con las ligaduras de sus variables libres se llama **clausura**: `mas-cinco`
es el `lambda` de `sumador` con `n` ligada a 5. El capítulo 5 usa clausuras para escribir de otra
manera los procedimientos de varios parámetros (la **currificación**, sección 5.3), y el capítulo
6 construye números y booleanos solo con procedimientos que devuelven procedimientos (sección 6.6).

Para probar una variante: definir `potencia-de`, que recibe un exponente y devuelve el
procedimiento que eleva a ese exponente, y aplicarlo a 2 y después a 10; escribir `restador`, que
recibe `n` y devuelve el procedimiento que resta `n`, y predecir `((restador 2) 10)`.

::: haskell
Haskell tiene dos maneras de escribir un nombre local. `let … in` es una expresión, como el `let`
de Scheme: liga los nombres y vale la expresión que sigue a `in`. `where` va al final de una
ecuación, y sus nombres valen en toda la ecuación, como el «donde» de la matemática:

```haskell
areaHeron :: Double -> Double -> Double -> Double
areaHeron a b c = sqrt (s * (s - a) * (s - b) * (s - c))
  where s = (a + b + c) / 2

areaHeron' :: Double -> Double -> Double -> Double
areaHeron' a b c =
  let s = (a + b + c) / 2
  in sqrt (s * (s - a) * (s - b) * (s - c))
```

```haskell
ghci> areaHeron 3 4 5
6.0
```

Los nombres de un `let` o de un `where` de Haskell se ven entre sí, en cualquier orden: un nombre
puede usar el valor de otro escrito después, algo que no permiten ni el `let` ni las definiciones
internas de Scheme. Haskell calcula cada valor solo cuando hace falta (sección 6.2). Así, en

```haskell
precioFinal :: Double -> Double
precioFinal p = conIva - descuento
  where descuento = if conIva > 10000 then 500 else 0
        conIva    = p * 1.21
```

`descuento` usa `conIva`, que está escrito después: `conIva` se calcula cuando `descuento` lo
pide. Haskell también tiene ámbito léxico, y sus funciones devuelven funciones con naturalidad:
`sumador n = \m -> n + m` es el `sumador` de Scheme, y `sumador 2 3` vale 5 sin paréntesis dobles,
porque toda función de dos parámetros es una función que devuelve otra (sección 1.5).

En ML, el nombre local se escribe `let … in`: `let val s = (a + b + c) / 2.0 in … end` en Standard
ML, y `let s = (a +. b +. c) /. 2.0 in …` en OCaml, que separa los operadores de los números
decimales. Como en `let*`, cada nombre de un `let` de ML ve los anteriores. Para un nombre que se
usa a sí mismo, como en el `letrec` de la sección 1.8, Standard ML escribe `fun` (o `val rec`), y
OCaml, `let rec`.
:::

Ejercicios de esta sección: [Práctica 1.7](./practica-1-7.md) (primero los ★).
