---
search: false
---

# Soluciones de la sección 2.6

Soluciones de los ejercicios de la sección «[2.6 El modelo de sustitución](./seccion-2-6.md)» del
[capítulo 2](./index.md): los tres ★ del texto y los de su [práctica](./practica-2-6.md), en el
orden de la práctica. En las trazas, cada paso lleva el número de su regla:

1. un valor vale por sí mismo;
2. un nombre se reemplaza por su valor;
3. una primitiva se aplica a operandos que ya son valores;
4. una `lambda` se aplica sustituyendo cada argumento nominal por el efectivo (en orden aplicativo,
   salvo que se diga otra cosa); con el nombre de un procedimiento definido, el paso de la regla 2
   va junto con este;
5. una forma especial sigue su propia regla.

## Ejercicio 2-6-01 — La traza de 3 por 5 {#ejercicio-2-6-01}

**El valor.** `(producto-por-sumas 3 5)` vale 15, y cada paso de la traza también tiene que valer
15: es lo que se puede comprobar ejecutando cada línea sin la comilla.

**La primera llamada, regla por regla.** Como en el ejemplo, el cuerpo es un `if`:

```scheme sin-ejecutar
(producto-por-sumas 3 5)
= (if (zero? 5) 0 (suma-por-sucesor 3 (producto-por-sumas 3 (predecesor 5))))  ; regla 4
= (if #f 0 (suma-por-sucesor 3 (producto-por-sumas 3 (predecesor 5))))         ; regla 3
= (suma-por-sucesor 3 (producto-por-sumas 3 (predecesor 5)))                    ; regla 5
= (suma-por-sucesor 3 (producto-por-sumas 3 (- 5 1)))                           ; regla 4
= (suma-por-sucesor 3 (producto-por-sumas 3 4))                                 ; regla 3
```

Cinco pasos por llamada. El enunciado pide la traza resumida, con una línea por llamada: la última
de estas cinco es la segunda línea de la traza.

**Un paso que parece bien y no lo es.** En la segunda línea se podría querer aplicar ya
`suma-por-sucesor`, reemplazándola por su cuerpo con `(producto-por-sumas 3 4)` sin calcular. El
valor sería el mismo, pero eso es el orden normal: en orden aplicativo, `suma-por-sucesor` espera a
que su segundo operando sea un valor. Por eso la suma queda **pendiente**, y la siguiente llamada se
escribe dentro de ella.

**La traza.** Cinco llamadas que bajan de 5 a 0 dejan cinco sumas pendientes; el caso base pone 0
en el lugar de la última llamada, y las sumas se resuelven de adentro hacia afuera: 3, 6, 9, 12 y
15.

::: solucion 2-6-01
:::

**La cadena de igualdades.** Con `+` y `*`, la traza dice
$3 \times 5 = 3 + 3 \times 4 = 3 + (3 + 3 \times 3) = \dots = 3 + (3 + (3 + (3 + (3 + 0)))) = 15$:
cinco veces 3. La traza de 5 por 3 sería otra, con tres sumas de 5: el mismo valor por otro camino.

**Lo que Verificar no ve.** Que cada paso salga del anterior. Las pruebas miran el principio, el
final y las líneas por las que pasa toda traza resumida correcta; una traza con más pasos, como los
cinco de la primera llamada, también pasa.

## Ejercicio 2-6-02 — ¿Qué regla se usa? {#ejercicio-2-6-02}

**Cómo se elige.** Se mira qué cambió entre la izquierda y la derecha de la flecha. Si un nombre se
cambió por un valor, es la regla 2. Si una combinación de una primitiva con valores se cambió por
el resultado, la 3. Si una aplicación se cambió por un cuerpo, la 4. Si un `if` o un `cond`
perdió partes, la 5.

::: solucion 2-6-02
:::

**El primer programa.** El nombre `iva` no es un argumento: la regla 4 sustituye solo `precio`, y
`iva` queda hasta que se lo evalúa, con la regla 2. El producto `(* 200 21/100)` es exacto: 42.

**El segundo.** Dentro de un `cond` se evalúan las condiciones de a una, y solo las necesarias. La
expresión de una cláusula tachada, como el 500, nunca se calcula.

**El tercero.** Aquí `doble` se definió con una `lambda` escrita, y la traza separa el paso del
nombre del de la aplicación: el nombre se reemplaza por la `lambda` (regla 2), y después la
`lambda` se aplica (regla 4). En las trazas de la sección esos dos pasos van juntos.

**Un paso que no tiene regla.** En la traza de `(+ 200 "10")`, después de la regla 2 no hay
ninguna regla que se aplique: `+` no suma cadenas. Un intérprete se detiene con un error. Los
lenguajes con tipos estáticos, como Haskell u OCaml, rechazan ese programa antes de ejecutarlo; a
cambio, garantizan que un programa aceptado nunca queda trabado así, con un paso que ninguna regla
puede dar. Esa garantía se llama **solidez** del sistema de tipos, y la sección 2.8 vuelve sobre los
tipos.

## Ejercicio 2-6-03 — ¿Son coprimos? {#ejercicio-2-6-03}

**Llamadas.** `(mcd 35 64)` es 1: los restos son 35, 29, 6, 5, 1 y 0. `(mcd 35 63)` es 7. Dos
números son coprimos justamente cuando su mcd es 1, así que `(coprimos? 35 64)` es `#t` y
`(coprimos? 35 63)` es `#f`.

**Un primer intento** devuelve el mcd, que no es un booleano:

```scheme
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))

(define (coprimos? a b)
  (mcd a b))

(list (coprimos? 35 64) (coprimos? 35 63))
```

Da `(1 7)`. Verificar lo marca: «se obtuvo 1, se esperaba #t». El predicado tiene que **comparar**
el mcd con 1.

**Por composición.** `coprimos?` no busca divisores: le pregunta al `mcd`, que ya los busca, y
compara. Es la manera de definir de la sección 2.5, con la función de la 2.6.

::: solucion 2-6-03
:::

**El orden de los argumentos.** `(coprimos? 64 35)` da lo mismo: la primera llamada de `mcd` los da
vuelta.

### Otras soluciones

**Con la primitiva.** `gcd` es el mcd de R5RS:

::: solucion 2-6-03 con-gcd Con gcd
:::

Las dos versiones coinciden con naturales positivos, que es lo que pide el contrato, y también con
un 0: `(coprimos? 0 1)` vale `#t` con las dos, porque el mcd de 0 y 1 es 1, y `(coprimos? 0 5)` vale
`#f`, porque el de 0 y 5 es 5 (sección 2.6, «gcd con 0»). Racket con R5RS da los mismos valores.

## Ejercicio 2-6-04 — Trazas de expresiones anidadas {#ejercicio-2-6-04}

**El doble del doble.** El operando `(doble 5)` va primero; después, la llamada de afuera:

```scheme sin-ejecutar
(doble (doble 5))
= (doble (+ 5 5))      ; regla 4, en el operando
= (doble 10)           ; regla 3
= (+ 10 10)            ; regla 4
= 20                   ; regla 3
```

**La suma de dos dobles.** Cada `(doble 5)` es una combinación distinta, y la sustitución la
calcula entera cada vez: `(+ 5 5)` aparece dos veces en la traza. El modelo **no reutiliza**
resultados: no tiene memoria de lo que ya calculó. Por transparencia referencial se podría calcular
una vez y copiar el 10 (sección 2.3), y eso es lo que hace un `let`:
`(let ((d (doble 5))) (+ d d))` calcula el doble una sola vez.

**La distancia y la escalera.** Las dos son una raíz de una cuenta con cuadrados. La raíz es el
último paso: `(sqrt 25)` y `(sqrt 16)`. Hoot escribe 5.0 y 4.0, y Racket 5 y 4: la raíz exacta de un
cuadrado exacto es optativa en R5RS (sección 2.5, ejercicio 2-5-20). Por eso la prueba compara el
último paso con `=`, que acepta los dos.

**El cubo del cubo.** `(cubo 2)` va primero y da 8; después, `(* 8 8 8)`, 512. `*` acepta tres
operandos, así que el cuerpo de `cubo` es una sola combinación.

**El `cond`.** La primera condición se calcula en dos pasos, `(* 2 3)` y `(> 6 10)`; vale `#f`, y
la cláusula se tacha. La segunda vale `#t`, y el `cond` se reemplaza por `'mediano`. La tercera
cláusula nunca se mira: la última prueba comprueba que la traza no llega a `(cond (else 'chico))`.

::: solucion 2-6-04
:::

**Lo que Verificar no ve.** El orden de los operandos. Las trazas van de izquierda a derecha, como
pide el enunciado; R5RS no fija ese orden, y una traza de derecha a izquierda daría otros pasos
intermedios con el mismo valor (sección 2.2).

## Ejercicio 2-6-05 — Trazas con cadenas y booleanos {#ejercicio-2-6-05}

**Los valores.** `(insertada "helado" 3)` es `"hel_ado"`: las tres primeras letras, el guion y el
resto. Con 0 el guion va adelante, y con 6, el largo, atrás.

::: solucion 2-6-05
:::

**La primera letra.** Dos pasos: la regla 4 cambia `s` por `"mate"`, y la 3 aplica `substring`. El
resultado es una cadena, `"m"`, no un carácter: `(string-ref "mate" 0)` daría `#\m`.

**La implicación.** El cuerpo de `implica` es `(o (no p) q)`; con `p` en `#t` y `q` en `#f`, queda
`(o (no #t) #f)`. Antes de aplicar `o` hay que evaluar su operando `(no #t)`, que es `#f`. Después,
`(o #f #f)` es `#f`, la última fila de su tabla. Si se escribieran los pasos internos de `no` y de
`o`, la traza tendría su `cond` y su `let`; el enunciado pide resolver cada llamada en un paso.

**La inserción.** La regla 4 copia `"helado"` en los tres lugares donde aparece `s`, y el 3 en los
dos donde aparece `i`. Después se evalúan los tres operandos de `string-append` de izquierda a
derecha; el tercero necesita antes el largo, 6.

## Ejercicio 2-6-06 — Evaluar a mano, con errores {#ejercicio-2-6-06}

**Cómo se lee la sesión.** Las filas sin pregunta son definiciones, que quedan para las filas
siguientes. En cada fila con error, la pregunta es en qué paso aparece: la sustitución avanza hasta
que ninguna regla se puede aplicar.

::: solucion 2-6-06
:::

**Tres clases de error.** De tipo: una primitiva recibe un valor que no sabe operar, como `+` con
una cadena. De aridad: una `lambda` recibe otra cantidad de argumentos efectivos que de nominales.
De aplicación: el operador no es un procedimiento. Los tres aparecen al aplicar, nunca antes: los
operandos se calcularon sin problema.

## Ejercicio 2-6-07 — Valores en un entorno dado {#ejercicio-2-6-07}

**Cada nombre, su valor.** Los `define` del contexto se evaluaron en orden, así que `b` guardó 12 y
`c` guardó 6. La regla 2 usa esos valores, ya calculados.

::: solucion 2-6-07
:::

**Las dos filas con `let`.** La regla 4 reemplaza en el cuerpo de `mas-a` solo su argumento nominal,
`x`. La `a` del cuerpo no es un argumento: es el nombre del `define`, y vale 6. Un `let` que liga
otra `a` alrededor de la llamada no la cambia, porque la sustitución del `let` se hace en **su**
cuerpo, `(mas-a a)`, y no entra en el cuerpo de `mas-a`. Esa regla, en la que un nombre se busca
donde se escribió la función y no donde se la llama, se llama **alcance léxico**, y vuelve en el
capítulo 6 con el cálculo lambda.

## Ejercicio 2-6-08 — Predecir programas con cond {#ejercicio-2-6-08}

**Los selectores.** Un pedido es la lista `(producto cantidad precio)`, y cada campo se lee con su
selector. El resto del programa no usa `car` ni `cdr` sobre un pedido: así, si el registro cambia
de forma, se cambian solo los selectores.

::: solucion 2-6-08
:::

**Los puntos sobre los ejes.** `cuadrante` no tiene una cláusula para los ejes, y los puntos que
están sobre ellos caen en la primera cláusula cuya condición se cumple. `(punto 0 5)` y
`(punto 0 -5)` dan 2 y 4, aunque no están en ningún cuadrante; solo el origen llega al `else`. Es
un error de diseño que la traza deja ver: para el eje hacía falta una cláusula antes de las otras.

## Ejercicio 2-6-09 — Reescribir con reglas {#ejercicio-2-6-09}

**Datos, no expresiones.** `(mas 3 2)` no es una llamada de Scheme: es una lista, y las reglas dicen
cómo cambiarla por otra. Por eso las trazas no se pueden comprobar ejecutando los pasos, como en los
otros ejercicios: `mas` y `suc` no están definidas. El único control es aplicar cada regla al pie de
la letra.

**A.** La regla (d) cambia el 3, primer argumento de `mas`, por `(suc 2)`; después, (m1) saca el
`suc` afuera: `(suc (mas 2 2))`.

**B.** Se repite lo mismo con el 2 y con el 1 hasta que el primer argumento es 0, y (m2) borra el
`mas`: queda `(suc (suc (suc 2)))`. Ya no hay `mas`, y el 2 que quedaba se escribe con (d) dos
veces. El resultado tiene cinco `suc`: 3 + 2 = 5.

**C y D.** La regla (p2) pide que el elemento buscado sea **el mismo** que el primero de la
secuencia; si no, (p3) lo saltea. `uva` aparece en el segundo lugar: un (p3) y un (p2). `mango` no
aparece: dos (p3) y un (p1).

::: solucion 2-6-09
:::

**Por qué importa el orden.** Las reglas de los dígitos se pueden aplicar a cualquier dígito, en
cualquier momento. Con estas reglas el resultado no cambia, pero MacLennan muestra un cálculo con
suma y producto en el que aplicar primero la suma da otro número: un juego de reglas cuyo resultado
depende del orden es **inconsistente**. Las reglas de Scheme no tienen ese problema con los
programas de la Parte I, y por eso el orden de evaluación no importa (sección 2.2). Las reglas de la
pertenencia son las ecuaciones de `pertenece?`, que la sección 3.2 escribe en Scheme.

## Ejercicio 2-6-10 — Un factorial sin caso base, paso a paso {#ejercicio-2-6-10}

**La traza cortada.** Cada llamada deja una multiplicación pendiente y llama con el predecesor:

```scheme sin-ejecutar
(factorial-sin-base 3)
= (* 3 (factorial-sin-base 2))
= (* 3 (* 2 (factorial-sin-base 1)))
= (* 3 (* 2 (* 1 (factorial-sin-base 0))))
= (* 3 (* 2 (* 1 (* 0 (factorial-sin-base -1)))))
= ...
```

En la quinta línea ya se sabe que el resultado tendría que ser 0, porque hay un factor 0. Pero la
regla 3 no puede multiplicar mientras un operando no sea un valor, y el operando es otra llamada,
con -1, -2, -3… La traza no termina: es la fila `no-termina` de la tabla. En Hoot, la evaluación se
detiene al quedarse sin pila, y la tabla lo cuenta como `no-termina`.

**La corrección.** La plantilla de la sección 2.5 pregunta primero `(zero? n)`. El factorial de 0
es 1, el neutro de la multiplicación; con 0, la llamada con 1 daría 0 y todos los factoriales
valdrían 0.

::: solucion 2-6-10
:::

**La regla 5 es la que corta.** Con el `cond`, la llamada con 0 elige la primera cláusula, y la
recursiva no se evalúa: la traza de `(factorial 3)` termina en `(* 3 (* 2 (* 1 1)))`, 6.

## Ejercicio 2-6-11 — Contar pasos {#ejercicio-2-6-11}

**Contar siguiendo la recursión.** Una función que cuenta tiene la misma forma que la que cuenta:
cada llamada suma 1 a lo que cuenten las demás, y el caso base cuenta lo que hace él solo.

- **A.** El factorial con 0 no multiplica, y con `n` hace una multiplicación más que con `n - 1`:
  `(multiplicaciones-del-factorial 5)` es 5.
- **B.** La búsqueda prueba `d` desde el menor; si `d` divide a los dos, termina con esa llamada, y
  si no, cuenta una y sigue con `d - 1`. Con 12 y 18 prueba 12, 11, 10, 9, 8, 7 y 6: siete llamadas.
- **C.** Euclides con `b` en 0 hace una sola llamada; si no, una más que la llamada con `b` y el
  resto. Con 252 y 105: cuatro.

::: solucion 2-6-11
:::

**La comparación.** Con 1071 y 462, la búsqueda hace 442 llamadas y Euclides 4. La búsqueda baja
de a uno desde 462 hasta 21, el mcd; Euclides salta de resto en resto: 462, 147, 21 y 0. Los peores
casos de Euclides son dos números seguidos de Fibonacci, como 89 y 55, que hacen 10 llamadas: cada
resto es el número de Fibonacci anterior. Aun así, las llamadas crecen con la **cantidad de cifras**
de los números, y las de la búsqueda, con los números mismos.

### Otras soluciones

**Con una fórmula.** Las dos primeras cuentas tienen fórmula: el factorial hace `n`
multiplicaciones, y la búsqueda prueba desde el menor hasta el mcd, ambos incluidos. La de Euclides
no tiene una fórmula tan simple, y sigue siendo recursiva:

::: solucion 2-6-11 por-formula Con una fórmula
:::

## Ejercicio 2-6-23 — Expandir la diferencia de dos listas {#ejercicio-2-6-23}

**Los valores.** `sobrante` quita un elemento de cada lista por vuelta, hasta que una se vacía, y
devuelve la otra. Con tres soles y dos lunas sobra `(sol)`; con un sol y dos lunas, `(luna)`.

**Las trazas.** Cada llamada se reemplaza por la siguiente, sin nada alrededor:

```scheme sin-ejecutar
(sobrante '(sol sol sol) '(luna luna))
= (sobrante '(sol sol) '(luna))     ; reglas 4, 5 y 3: ni a ni b son vacías
= (sobrante '(sol) '())
= '(sol)                            ; regla 5: la segunda cláusula, b es vacía
```

La expresión no crece, como en el mcd: no queda ninguna operación pendiente. La traza de un sol y
dos lunas termina por la primera cláusula, con `a` vacía, y no llega a `(sobrante '() '())`.

::: solucion 2-6-23
:::

**Por qué termina.** Las dos listas pierden un elemento en cada llamada, y la recursión se detiene
cuando una se vacía: la medida que baja es el largo de la más corta.

## Ejercicio 2-6-12 — Trazas con definiciones y cond {#ejercicio-2-6-12}

**A y B.** `puntaje` es una resta de un producto: cada llamada son tres pasos, la regla 4 y dos de
la 3. En B, la llamada de adentro va primero, porque es un operando: la de afuera recibe 11, no
`(puntaje 3 1)`.

**C.** El operando `(+ 8 7)` se calcula antes de aplicar `premio`, así que el `cond` recibe 15 en
sus dos condiciones. La primera, `(< 15 10)`, es falsa y se tacha; la segunda es verdadera, y el
`cond` vale `'plata`.

**D.** El nombre `altura` aparece dos veces, y cada una se reemplaza cuando se la evalúa: la de la
condición, en el primer paso; la del `else`, solo cuando el `cond` se reemplazó por ella. Escribir
las dos de entrada no cambia el valor, pero no es el orden en que trabaja la sustitución.

::: solucion 2-6-12
:::

**La tabla.** Un `define` evalúa su expresión en el momento en que se lo escribe. `helada` pide
`(celsius 23)` cuando `celsius` todavía no existe: el `define` falla, y `helada` queda sin valor.
Definir `celsius` después no lo arregla: hay que volver a escribir el `define` de `helada`. Con los
`define` de **funciones** pasa otra cosa: el cuerpo no se evalúa al definir, así que una función
puede nombrar a otra que se define más abajo, como `caso-par` nombra a `collatz` en el ejercicio
2-6-22.

## Ejercicio 2-6-13 — Cláusulas solapadas {#ejercicio-2-6-13}

**La traza del caso que falla.** Con 4 y 4, la primera condición, `(>= 4 4)`, ya es verdadera:

```scheme sin-ejecutar
(forma-con-error 4 4)
= (cond ((>= 4 4) 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical))   ; regla 4
= (cond (#t 'apaisado) ((= 4 4) 'cuadrado) (else 'vertical))         ; regla 3
= 'apaisado                                                           ; regla 5
```

La cláusula del cuadrado nunca se mira: todos los cuadrados cumplen la primera condición. Las dos
condiciones se **solapan**, y el `cond` elige la primera que se cumple (sección 2.5, «Casos que se
tocan»).

**La corrección.** Que las condiciones no se solapen: `>` en lugar de `>=`. Así cada rectángulo
cumple una sola, y el orden de las cláusulas deja de importar.

::: solucion 2-6-13
:::

**Lo que Verificar no ve.** Si las condiciones se solapan. Una versión que deja el `>=` y pone el
cuadrado primero pasa las pruebas, y es la alternativa que sigue.

### Otras soluciones

**La igualdad primero.** Si la pregunta más estricta va antes, el solapamiento ya no hace daño:
cuando el `>=` se evalúa, los cuadrados ya salieron.

::: solucion 2-6-13 igualdad-primero La igualdad primero
:::

Funciona, pero ahora el orden importa: quien cambie de lugar las cláusulas vuelve a romperla. La
versión con `>` se puede leer cláusula por cláusula, sin mirar las anteriores.

## Ejercicio 2-6-14 — Aplicativo y normal {#ejercicio-2-6-14}

**Orden aplicativo.** Primero los dos operandos de `par-con-la-suma`: `(* 2 3)` es 6, y
`(car (cons 4 5))` necesita antes `(cons 4 5)`, el par `'(4 . 5)`, cuyo `car` es 4. Después la
regla 4, con `a` en 6 y `b` en 4, y las primitivas.

**Orden normal.** La regla 4 se aplica primero, y copia los operandos sin calcular: `a` aparece dos
veces en el cuerpo, así que `(* 2 3)` queda escrito dos veces. `cons` y `+` son primitivas, y una
primitiva necesita valores en las dos variantes, así que desde ahí se calcula de adentro hacia
afuera.

::: solucion 2-6-14
:::

**La diferencia.** El orden normal tiene un paso más: el de la segunda copia de `(* 2 3)`. El valor
es el mismo, como siempre que no hay efectos. Si `b` no apareciera en el cuerpo, el orden normal no
calcularía `(car (cons 4 5))` y tendría menos pasos: depende de cuántas veces se usa cada argumento.
La sección 6.1 compara los dos órdenes en general.

## Ejercicio 2-6-15 — Recursivo e iterativo, paso a paso {#ejercicio-2-6-15}

**Las dos sumas.** Las dos suman 3 y 4, y las dos tienen el caso `a = 0`. La diferencia está en
la llamada: `suma-recursiva` la deja dentro de un `(+ 1 …)`, que queda pendiente, y
`suma-iterativa` pasa el 1 a su segundo argumento, sin dejar nada.

**El cociente.** `cociente-iterativo` lleva la cuenta de las restas en `q`: 17 − 5 − 5 − 5 deja 2,
que es menor que 5, y `q` vale 3. Cada línea de la traza es una llamada completa.

**El producto de la lista.** Como `cuadrados` en la sección: un `*` pendiente por elemento, y el
caso base, 1, el neutro de la multiplicación.

::: solucion 2-6-15
:::

**La forma de las trazas.** La de `suma-recursiva` y la del producto crecen y después se achican;
la de `suma-iterativa` y la del cociente tienen siempre el mismo ancho. Las dos formas son dos
clases de **proceso**, recursivo e iterativo, que la sección 3.7 nombra y mide. Las dos sumas son
programas recursivos (cada una se llama a sí misma), pero solo una genera un proceso recursivo.

## Ejercicio 2-6-16 — Funciones que devuelven funciones {#ejercicio-2-6-16}

**Cómo se lee.** En `((f a) b)`, el operador es `(f a)`, una combinación: se evalúa primero, y su
valor tiene que ser un procedimiento, que después se aplica a `b`. Cuando el valor es una `lambda`
sin aplicar, la respuesta es `procedimiento`.

::: solucion 2-6-16
:::

**La regla 4 con una `lambda` en el cuerpo.** `(sumador 3)` sustituye `n` por 3 en
`(lambda (x) (+ x n))`, y el resultado es `(lambda (x) (+ x 3))`: un valor, porque una `lambda` no
se evalúa por dentro hasta que se la aplica. Por eso la sustitución puede «guardar» el 3 dentro de
la función que devuelve.

**`(dos-veces dos-veces)`.** Es la fila más difícil. La regla 4 da
`(lambda (x) (dos-veces (dos-veces x)))`; aplicada a `(sumador 3)`, el `dos-veces` de adentro
devuelve una función que suma 6, y el de afuera la aplica dos veces: suma 12.

## Ejercicio 2-6-17 — Otro mcd, por búsqueda {#ejercicio-2-6-17}

**Llamadas.** Con 12 y 18, los divisores comunes son 1, 2, 3 y 6, y el mayor es 6. Ninguno puede
pasar del menor de los dos números, 12: un divisor de 12 no es mayor que 12. Por eso la búsqueda
empieza en el menor y baja: el primer candidato que divide a los dos es el mayor de los divisores
comunes, y la búsqueda termina ahí.

**Por qué termina.** El candidato baja de a uno desde un natural positivo, y 1 divide a todos: la
búsqueda se detiene, a más tardar, en 1. Con 0 como argumento no sirve: `(min 0 b)` es 0, y
`(remainder a 0)` es una división por cero. El enunciado pide naturales positivos.

::: solucion 2-6-17
:::

**Por qué la plantilla no alcanza.** La plantilla de la sección 2.5 escribiría el mcd de `a` y `b`
con el mcd de `a - 1` y `b`. Pero esos dos números no tienen nada que ver: el mcd de 12 y 18 es 6, y
el de 11 y 18 es 1. No hay manera de combinar el 1 para obtener el 6. El problema más chico que
sirve no es el del predecesor sino otro, que hay que **generar**: el candidato siguiente, o, en
Euclides, el resto. Por eso las dos versiones del mcd son recursión generativa.

### Otras soluciones

**Con un auxiliar** en el nivel superior, que recibe el candidato como argumento y se puede probar
solo: `(divisor-comun-desde 12 18 5)` busca desde 5 y da 3.

::: solucion 2-6-17 con-auxiliar Con un auxiliar
:::

## Ejercicio 2-6-18 — mcd iterativo y mcm {#ejercicio-2-6-18}

**A. Iterativo.** Las dos variables del `let` con nombre, `x` e `y`, empiezan en `a` y `b`, y en
cada vuelta pasan a ser `y` y el resto de `x` por `y`, **a la vez**: `(paso y (remainder x y))`. Es
la misma cuenta que el `mcd` recursivo, que tampoco dejaba nada pendiente: la traza de
`(mcd-iterativo 48 18)` pasa por los pares (48, 18), (18, 12), (12, 6) y (6, 0), y vale 6.

**B. `mcm`.** El mínimo común múltiplo es el primer múltiplo del mayor que el menor divide. Se
prueba `mayor`, `2 · mayor`, `3 · mayor`…: `(mcm 4 6)` es 12, porque 6 no es múltiplo de 4 y 12 sí.

**Por qué termina.** La búsqueda no baja: sube. Pero entre los múltiplos del mayor está
`mayor · menor`, que el menor divide, así que se detiene a lo sumo allí, después de `menor`
candidatos. La medida que baja es cuántos candidatos faltan para llegar a `mayor · menor`.

::: solucion 2-6-18
:::

### Otras soluciones

**Con el mcd.** El producto de dos números es su mcd por su mcm: 4 · 6 = 24 = 2 · 12. Así, el mcm es
el producto dividido por el mcd, sin buscar nada. `quotient` da el cociente entero, que aquí es
exacto.

::: solucion 2-6-18 con-el-mcd Con el mcd
:::

R5RS trae también `lcm`. Con naturales positivos, que es lo que pide el enunciado, `lcm` y `mcm`
coinciden; `lcm` acepta además el 0: `(lcm 0 5)` vale 0, en Racket y en estas páginas, porque el
único múltiplo común de 0 y 5 es 0.

## Ejercicio 2-6-19 — Potencia: estructural y generativa {#ejercicio-2-6-19}

**Contar con la misma forma.** Cada función que cuenta copia las preguntas de la potencia que
cuenta, y en lugar de multiplicar suma 1 por cada multiplicación del caso:

- la rápida, con exponente par, hace un cuadrado más lo de la mitad; con impar, un producto más lo
  de `n - 1`: con 10 son 5 (10, 5, 4, 2 y 1);
- la de la mitad dos veces, con exponente par, hace una multiplicación y **dos veces** lo de la
  mitad: con 16 son 31, el doble menos uno.

::: solucion 2-6-19
:::

**La comparación.** Con exponente 16, `potencia` hace 16 multiplicaciones, `potencia-rapida` 5, y
la de la mitad dos veces 31: partir a la mitad no sirve si después se calcula la mitad dos veces.
La rápida gana porque usa el resultado de la mitad **una sola vez**, con `cuadrado` (o con un
`let`). Las dos llamadas iguales de la tercera versión valen lo mismo, por transparencia
referencial, y se pueden reemplazar por una sola: es la regla de la sección 2.3 aplicada a la
eficiencia.

**El interés compuesto.** Cada año el capital se multiplica por `(+ 1 tasa)`, así que en `anios`
años se multiplica por esa potencia. Con tasas racionales la cuenta es exacta: 1000 al 10 % durante
3 años son 1331.

## Ejercicio 2-6-20 — Un natural como cadena {#ejercicio-2-6-20}

**Llamadas.** 2026 es 202 · 10 + 6: la cadena de 2026 es la de 202 seguida de `"6"`. Un número
menor que 10 es una sola cifra. El carácter de una cifra se toma de la cadena `"0123456789"`, en la
posición de la cifra.

**Por qué termina.** El cociente por 10 de un número mayor o igual que 10 es menor que él y no es
negativo, y la recursión para antes de 10. Es recursión generativa: el argumento de la llamada no es
el predecesor.

::: solucion 2-6-20
:::

**Un caso base con un error.** Si el caso base fuera 0, con la cadena vacía, el 0 mismo daría
`""` en lugar de `"0"`. Preguntar por `(< n 10)` resuelve los dos casos.

**Lo que Verificar no ve.** Que la solución no use `number->string`; la última prueba la usa para
comparar con un número grande.

### Otras soluciones

**Con el código del carácter.** El código de `#\0` es 48 y las cifras siguen en orden, así que la
cifra `d` es el carácter de código `48 + d`.

::: solucion 2-6-20 con-el-codigo Con el código
:::

## Ejercicio 2-6-21 — Reglas para and, or y cond {#ejercicio-2-6-21}

**Las reglas.** Como la del `if`, cada una dice qué parte se evalúa primero y por qué se reemplaza
la forma. `v` es un valor distinto de `#f`, y `e`, cualquier expresión:

- `(and)` se reemplaza por `#t`, y `(and e)` por `e`.
- `(and #f e …)` se reemplaza por `#f`, y `(and v e …)` por `(and e …)`.
- `(or)` se reemplaza por `#f`, y `(or e)` por `e`.
- `(or #f e …)` se reemplaza por `(or e …)`, y `(or v e …)` por `v`.
- `(cond (#f e …) cláusula …)` se reemplaza por `(cond cláusula …)`: se tacha.
- `(cond (v e) cláusula …)` se reemplaza por `e`, y `(cond (else e))` también.
- `(cond (v) cláusula …)`, una cláusula sin expresión, se reemplaza por `v`.

En todas, antes de elegir, la primera parte se evalúa hasta ser un valor. Lo que viene después
solo se evalúa si la regla lo deja.

::: solucion 2-6-21
:::

**Un `cond` sin cláusula que se cumpla.** Las reglas tachan la única cláusula de
`(cond (#f 1))` y no dicen por qué reemplazar lo que queda: cuando ninguna condición se cumple y no
hay `else`, el informe R5RS (4.2.1) deja el valor sin especificar. Hoot no devuelve ningún valor, y la tabla lo pide como
`nada`; Racket con R5RS devuelve `#<void>`, que se ve dentro de una lista (sección 2.5).

## Ejercicio 2-6-22 — Collatz {#ejercicio-2-6-22}

**Los casos.** Cada caso recibe una función, `siguiente`, y devuelve otra: si el número es el suyo,
lo resuelve; si no, se lo pasa a `siguiente`. `fuera-del-dominio` es el último respaldo.

**A. Combinarlos.** El 1 tiene que preguntarse primero, porque 1 también es impar, y la regla lo
llevaría a 4, 2, 1, 4… Después el par, después el impar, y al final el respaldo. Cada caso es el
`siguiente` del anterior, así que se escriben de afuera hacia adentro:

::: solucion 2-6-22
:::

`collatz` no tiene `lambda` porque las `lambda` ya las escribieron los casos: la línea solo los
compone. `caso-par` y `caso-impar` nombran a `collatz` antes de su `define`, y no hay error, porque
su cuerpo no se evalúa hasta que se llama.

**B. Los pasos.** Con 6: 6, 3, 10, 5, 16, 8, 4, 2, 1, ocho pasos. Con 27 hacen falta 111, y en el
camino se pasa por 9232.

**¿Termina?** Nadie lo sabe. En la rama impar, el argumento **sube**: 3n + 1 es mayor que n. Ninguna
medida conocida baja en cada llamada, como bajaba el segundo argumento del mcd o el exponente de la
potencia rápida. Se comprobó con computadoras que todos los números hasta más de $10^{20}$ llegan a
1, pero una comprobación de muchos casos no es una demostración: la conjetura de Collatz sigue
abierta desde 1937. Las pruebas de este ejercicio usan números que se sabe que llegan.

**Lo que Verificar no ve.** Que `collatz` esté en una línea y sin `lambda`.
