---
search: false
---

# Soluciones de la sección 2.7

Soluciones de los ejercicios de la sección «[2.7 Razonamiento ecuacional](./seccion-2-7.md)» del
[capítulo 2](./index.md): los dos ★ del texto y los de su [práctica](./practica-2-7.md), en el
orden de la práctica. Cada demostración se escribe como una cadena de igualdades, con la
justificación de cada paso a la derecha:

- **una definición**, en cualquiera de los dos sentidos;
- **la regla del `if`**: `(if #f a b) = b`, y `(if v a b) = a` si `v` no es `#f`;
- **una primitiva** o una propiedad de la aritmética;
- **una ley** ya demostrada: las de los pares, las ecuaciones de los conectivos, la ley del `if`;
- **el caso supuesto**, cuando la demostración se parte en casos.

## Ejercicio 2-7-01 — La ley del if, caso falso {#ejercicio-2-7-01}

**Qué hay que probar.** Que `(f (if c a b))` y `(if c (f a) (f b))` valen lo mismo cuando `c` vale
`#f`. El ejemplo de la sección probó el otro caso, y entre los dos cubren todos los valores de `c`:
en Scheme, un valor es `#f` o no lo es.

**La demostración.** Se lleva cada lado a una misma expresión:

```scheme sin-ejecutar
(f (if c a b))
= (f (if #f a b))         ; el caso supuesto: c vale #f
= (f b)                   ; regla del if con condición falsa, dentro de la llamada

(if c (f a) (f b))
= (if #f (f a) (f b))     ; el caso supuesto
= (f b)                   ; regla del if con condición falsa
```

Los dos lados son iguales a `(f b)`, así que son iguales entre sí. Con el caso del ejemplo, la ley
vale para todo `c` que tenga valor.

::: solucion 2-7-01
:::

**Los pasos que no valen.** `(if #f (f a) (f b)) = (f a)` confunde las dos ramas. Y
`(f (if #f a b)) = (if #f a (f b))` mete `f` en una sola rama: si el paso fuera válido, la ley no
haría falta.

**Con valores.** La segunda tabla repite la demostración con `triple`. Ahí aparece un paso más,
`(> 2 5) = #f`, que en la demostración con letras no estaba: allí el caso supuesto daba directamente
`#f`. Con números, la condición se calcula con una primitiva.

**Lo que Verificar no ve.** La fila de «escribir» compara el valor, 30: `(triple 10)` también pasa,
aunque no es el lado derecho sin simplificar.

## Ejercicio 2-7-02 — Un par hecho de procedimientos {#ejercicio-2-7-02}

**El valor.** `(primero (par 1 2))` vale 1, y cada paso de la traza también tiene que valer 1.

**La traza, regla por regla.** En orden aplicativo, primero el operando `(par 1 2)`, que se
reemplaza por el cuerpo de `par` con 1 y 2 en el lugar de `a` y `b`: una `lambda`, que ya es un
valor. Después se aplica `primero`, y por último esa `lambda`:

```scheme sin-ejecutar
(primero (par 1 2))
= (primero (lambda (k) (if k 1 2)))   ; regla 4: par, con a = 1 y b = 2
= ((lambda (k) (if k 1 2)) #t)        ; regla 4: primero, con p = la lambda
= (if #t 1 2)                         ; regla 4: la lambda, con k = #t
= 1                                   ; regla 5: la condición no es #f
```

Tres veces la regla 4, con tres `lambda` distintas. En la segunda, el argumento efectivo es un
procedimiento: `p` se reemplaza por la `lambda` entera, y `(p #t)` queda como una aplicación de esa
`lambda`.

::: solucion 2-7-02
:::

**Un paso que parece bien y no lo es.** `((par x s) #t) = (par x s #t)` junta las dos aplicaciones
en una. Son distintas: `(par x s)` devuelve un procedimiento de un argumento, y es ese
procedimiento el que se aplica a `#t`. `(par x s #t)` llama a `par` con tres argumentos, y es un error.

**El orden de los pasos.** En la demostración, el primer paso desarrolla `primero` antes que su
argumento, al revés que la traza. En una ecuación se puede: todas las expresiones son puras, y el
orden no cambia el valor (sección 2.2).

**La tercera ley.** La del rearmado diría que `(par (primero p) (segundo p))` es igual a `p`. Como
procedimientos, los dos dan lo mismo con `#t` y con `#f`:

```scheme
(define (par a b) (lambda (k) (if k a b)))
(define (primero p) (p #t))
(define (segundo p) (p #f))
(define p (par 'mate 'yerba))
(define rearmado (par (primero p) (segundo p)))
(list (primero rearmado) (segundo rearmado))
```

Vale `(mate yerba)`, como `p`. Pero no hay manera de comprobar con `equal?` que `rearmado` y `p`
son iguales: comparar dos procedimientos no está especificado en R5RS (sección 2.3). Se comportan
igual, y para este tipo de datos, eso es todo lo que se puede pedir.

**Lo que Verificar no ve.** Las pruebas miran el principio, el final y dos pasos por los que toda
traza correcta pasa; no comprueban que cada paso salga del anterior por una sola regla.

## Ejercicio 2-7-03 — Resto y anteponer {#ejercicio-2-7-03}

**El resto.** Como el `car` de la sección, en dos pasos:

```scheme sin-ejecutar
(cdr '(7 4 9))
= (cdr (cons 7 '(4 9)))   ; notación de listas
= '(4 9)                  ; ley del cdr
```

**Anteponer.** Es la notación de listas leída al revés: el `cons` de 5 y de la lista citada
`(7 4 9)` es la lista citada `(5 7 4 9)`. Un solo paso. Con números, `'5` y `5` son lo mismo, así
que no hace falta citar el 5.

::: solucion 2-7-03
:::

**Las trampas.** `(cons 5 '(7 4 9))` no es `'(5 (7 4 9))`: esa lista tiene dos elementos, el segundo
una lista, y se escribe `(cons 5 '((7 4 9)))`. Y `(cons '(7 4 9) 5)` pone la lista en el car y el
número en el cdr: es el par `((7 4 9) . 5)`, que no es una lista porque no termina en `'()`.

**El cdr del cdr.** Dos veces la notación y la ley del cdr: `(cdr '(a b c d)) = '(b c d)`, y
`(cdr '(b c d)) = '(c d)`.

**Lo que Verificar no ve.** Las filas de «escribir» comparan valores: `'(5 7 4 9)` pasa la primera,
aunque no está escrita con `cons`.

## Ejercicio 2-7-04 — Simplificar el k-ésimo {#ejercicio-2-7-04}

**Qué es simplificar.** Reescribir la expresión con iguales hasta que no tenga `cons` adentro de
`k-esimo`, sin conocer `x`, `s` ni `k`. Lo único que se sabe de `k` es que es mayor que 1, y eso
alcanza para decidir el `if`.

**La primera.**

```scheme sin-ejecutar
(k-esimo (cons x s) k)
= (if (= k 1) (car (cons x s)) (k-esimo (cdr (cons x s)) (- k 1)))  ; definición de k-esimo
= (if #f (car (cons x s)) (k-esimo (cdr (cons x s)) (- k 1)))       ; la hipótesis k > 1
= (k-esimo (cdr (cons x s)) (- k 1))                                ; regla del if, falsa
= (k-esimo s (- k 1))                                               ; ley del cdr
```

El k-ésimo de una lista que empieza con `x` es el (k − 1)-ésimo del resto: `x` no importa.

**La segunda.** Se usa dos veces la primera, ya demostrada. `n + 2` es mayor que 1, así que
`(k-esimo (cons x (cons y s)) (+ n 2))` es `(k-esimo (cons y s) (+ n 1))`. Como `n` es por lo menos 1,
`n + 1` también es mayor que 1, y la misma ley da `(k-esimo s n)`.

::: solucion 2-7-04
:::

**Una ambigüedad.** Con `n` igual a 0 la segunda simplificación no vale: `(+ n 1)` sería 1, y el
`if` elegiría la consecuencia, `(car (cons y s))`, que es `y`. Por eso el enunciado pide `n ≥ 1`.

**Lo que Verificar no ve.** Las filas de «escribir» comparan el valor con los datos del contexto:
`'higo` y `'mango` también pasan.

## Ejercicio 2-7-05 — Un caso base de más {#ejercicio-2-7-05}

**Llamadas.** `(combinaciones 4 4)` es 1: hay una sola manera de elegir los cuatro. `(combinaciones
3 5)` es 0: no se pueden elegir cinco entre tres. Y `(combinaciones 5 2)` es 10.

**Qué caso sobra.** El de `(= n k)`. Si se lo borra, con `n` igual a `k` mayor que 0 se aplica la
regla de Pascal:

```scheme sin-ejecutar
(combinaciones 3 3)
= (+ (combinaciones 2 2) (combinaciones 2 3))   ; regla de Pascal: ningún caso base
= (+ (combinaciones 2 2) 0)                     ; el caso (< n k)
= (combinaciones 2 2)                           ; aritmética
```

y así, bajando de a uno, hasta `(combinaciones 0 0)`, que vale 1 por el caso `(= k 0)`. El caso
`(< n k)` pone el 0 que hace falta, y el `(= k 0)` el 1 del final.

**La versión sin ese caso.** Se borra la cláusula, y nada más:

::: solucion 2-7-05
:::

Con la definición nueva, los valores de `n` igual a `k` siguen dando 1:

```scheme
(define (combinaciones n k)
  (cond ((< n k) 0)
        ((= k 0) 1)
        (else (+ (combinaciones (- n 1) (- k 1))
                 (combinaciones (- n 1) k)))))

(map (lambda (n) (combinaciones n n)) '(0 1 2 3 4 5))
```

Vale `(1 1 1 1 1 1)`.

**El caso que no sobra.** Sin `(< n k)`, `(combinaciones 0 1)` llama a `(combinaciones -1 0)` y a
`(combinaciones -1 1)`, y esta a `(combinaciones -2 1)`: `n` baja sin fin, `k` se queda en 1, y
ningún caso base responde. Un caso base sobra cuando los otros ya dan su valor; este no lo da ningún
otro.

**Por qué conviene saberlo.** El caso `(= n k)` no cambia ningún valor, pero ahorra llamadas: con él,
`(combinaciones 30 30)` responde en una sola llamada, y sin él hace sesenta y una: dos por cada
nivel, de 30 a 1, más la primera. Sacar un caso que sobra
simplifica la definición, y dejarlo puede hacerla más rápida; lo que no se puede es sacar uno sin
saber si sobra, y la demostración es la manera de saberlo.

**Lo que Verificar no ve.** Las pruebas comparan valores, y la definición de tres casos también las
pasa: Verificar no ve si la cláusula se borró.

## Ejercicio 2-7-06 — ¿Qué calcula? {#ejercicio-2-7-06}

**Caso por caso, con la definición.** `misterio` hace las dos preguntas de una lista:

- si el inventario es vacío, vale `#t`;
- si no, mira la cantidad del primer par, `(car (car inventario))`: si es mayor que 0, la respuesta
  es la del resto; si no, es `#f`.

Así, `(misterio '((12 . yerba) (3 . azucar)))` es `(misterio '((3 . azucar)))`, que es
`(misterio '())`, que es `#t`. Una sola cantidad que no es positiva corta la recursión con `#f`.

::: solucion 2-7-06
:::

**El nombre.** `misterio` responde `#t` justo cuando **todas** las cantidades son positivas:
`cantidades-positivas?`. `alguna-cantidad-positiva?` daría `#t` con `'((-2 . te) (5 . mate))`, y
`misterio` da `#f`. `primera-cantidad-positiva?` daría `#t` con el inventario del café, que tiene un 0
en el segundo par. Y `sin-ceros?` falla con −2.

**La lista vacía.** `(misterio '())` vale `#t`: en un inventario vacío no hay ninguna cantidad que
no sea positiva. Es la misma convención de `and` sin argumentos, que vale `#t`.

## Ejercicio 2-7-07 — implica cumple sus ecuaciones {#ejercicio-2-7-07}

**Qué hay que probar.** `(y (no p) (implica p q)) = (no p)` para todo `p` y todo `q` booleanos. Se
parte en dos casos según `p`; `q` queda como letra.

**Si `p` es `#t`:**

```scheme sin-ejecutar
(y (no #t) (implica #t q))
= (y #f (implica #t q))       ; ecuación de no
= #f                          ; ecuación de y: (y #f q) = #f
= (no #t)                     ; ecuación de no, al revés
```

**Si `p` es `#f`:**

```scheme sin-ejecutar
(y (no #f) (implica #f q))
= (y #t (implica #f q))       ; ecuación de no
= (implica #f q)              ; ecuación de y: (y #t q) = q
= (o (no #f) q)               ; definición de implica
= (o #t q)                    ; ecuación de no
= #t                          ; ecuación de o: (o #t q) = #t
= (no #f)                     ; ecuación de no, al revés
```

::: solucion 2-7-07
:::

**La ecuación de MacLennan.** El libro escribe la segunda ecuación con un lado derecho más largo,
$\lnot p \lor (\lnot p \land q)$. Por la ley de absorción de la lógica, eso es igual a $\lnot p$: si
$\lnot p$ es verdadero, la disyunción lo es; si es falso, la conjunción también. La sección usa la
forma corta, que dice lo mismo.

**Con la tabla.** La fila de «predecir» comprueba la ecuación en las cuatro filas. Con booleanos es
también una demostración, por enumeración; la de arriba tiene la ventaja de que no necesita saber
cuántos valores puede tomar `q`.

## Ejercicio 2-7-08 — if anidados y and {#ejercicio-2-7-08}

**Los casos.** `p` es falso, o es verdadero; y si es verdadero, `q` es falso o verdadero. Son tres
casos (cuando `p` es falso, `q` no importa):

- **`p` falso:** el lado izquierdo es `z` por la regla del `if`. En el derecho, `(and #f q)` vale `#f`
  sin mirar `q`; el `cond` tacha la primera cláusula, tacha la segunda porque `p` es `#f`, y responde
  el `else`: `z`.
- **`p` y `q` verdaderos:** el `if` de afuera da `(if #t x y)`, y este da `x`. En el derecho,
  `(and #t #t)` es `#t`, y la primera cláusula responde `x`.
- **`p` verdadero, `q` falso:** el `if` de afuera da `(if #f x y)`, y este da `y`. En el derecho,
  `(and #t #f)` es `#f`, se tacha la primera cláusula, y la segunda, `(p y)`, responde `y`.

En los tres casos los dos lados valen lo mismo.

::: solucion 2-7-08
:::

**Cuando `q` no tiene valor.** Con `p` falso, ningún lado evalúa `q`: el `if` no mira su
consecuencia, y `and` se detiene en el primer `#f`. Con `p` verdadero, los dos evalúan `q`, y los dos
dan el mismo error. La ecuación vale también en esos casos, y vale gracias a que `and` es una forma
especial. Con `conjuncion`, que es un procedimiento, los operandos se evalúan antes de aplicarlo, y
con `p` falso el lado derecho da error donde el izquierdo vale 3. MacLennan pide comparar justamente
esto: si la conjunción evalúa sus dos partes, como un procedimiento, los dos lados se comportan
distinto cuando `q` no tiene valor. En Scheme, con `and`, se comportan igual.

**Lo que Verificar no ve.** La fila de «escribir» compara el valor, 2.

## Ejercicio 2-7-09 — cons no confunde {#ejercicio-2-7-09}

**La forma de las tres demostraciones.** Se supone que dos cosas son iguales y se aplica la misma
función a los dos lados: si dos expresiones valen lo mismo, `(f E1)` y `(f E2)` también. Se elige
una función que dé valores distintos, y se llega a algo falso: la suposición no podía valer.

**La vacía no es un cons.** Si `'() = (cons x s)`, aplicando `null?`:

```scheme sin-ejecutar
#t
= (null? '())             ; ecuación de null?, al revés
= (null? (cons x s))      ; la igualdad supuesta, iguales por iguales
= #f                      ; ecuación de null?
```

Queda `#t = #f`. Para que eso sea un absurdo hace falta saber que `#t` y `#f` son distintos: es lo
que MacLennan pide notar de los booleanos. Si los dos booleanos fueran el mismo valor, la cadena no
probaría nada.

**Primeros distintos.** Si `(cons x s) = (cons y t)`, aplicando `car` a los dos lados y la ley del
car, `x = y`. Entonces, si `x` y `y` son distintos, los dos `cons` no pueden ser iguales.

**Restos distintos.** Lo mismo con `cdr` y la ley del cdr: si `s` y `t` son distintos, los `cons`
también.

::: solucion 2-7-09
:::

**Al revés no vale.** De listas iguales salen `car` iguales, pero de `car` iguales no salen listas
iguales: `'(1 2)` y `'(1 3)`. Por eso hacen falta las dos condiciones, la del primero y la del resto,
para que dos `cons` sean iguales.

**La lista de la lista vacía.** `(cons '() '())` es `'(())`, una lista de un elemento: no es vacía,
y `null?` lo dice. Su primer elemento es la lista vacía, pero ella no lo es.

## Ejercicio 2-7-10 — Variantes del factorial {#ejercicio-2-7-10}

**Qué calcula `resta-en-cadena`.** Una capa: si `(resta-en-cadena (- n 1))` es
$-(1 + 2 + \dots + (n - 1))$, restarle `n` da $-(1 + 2 + \dots + n)$. Con 0 vale 0, que es el opuesto
de la suma de ningún número. Vale $-n(n+1)/2$: con 4, −10.

**Dar vuelta los operandos.** En `factorial-invertido`, el caso recursivo es `(* r n)` en lugar de
`(* n r)`, donde `r` es el resultado de la llamada sobre `n - 1`. Por la conmutatividad del
producto, `(* r n) = (* n r)` para cualquier `r`: si la llamada recursiva de las dos versiones da lo
mismo, la combinación también. Con una capa, y el caso base igual, las dos funciones coinciden para
todo `n`. Con la suma pasa lo mismo.

**Con la resta, cambia.** `(- n r)` no es `(- r n)`: es su opuesto. `resta-en-cadena-invertida`
calcula $n - (n-1) - \dots$, pero cada resta cambia el signo de todo lo que está adentro:

$$
4 - (3 - (2 - (1 - 0))) = 4 - 3 + 2 - 1 = 2
$$

Los términos se agrupan de a dos, $(4 - 3) + (2 - 1)$, y cada par vale 1. Con `n` par quedan $n/2$
pares; con `n` impar, $(n-1)/2$ pares y el 1 del final: en los dos casos, la mitad de `n` redondeada
hacia arriba. Con 5, 3. Agrupar así usa la **asociatividad** de la suma, después de pasar cada resta
a una suma con el opuesto.

::: solucion 2-7-10
:::

**Ninguna de las seis es la única forma correcta.** El orden de los operandos en la combinación es
una elección. Con una operación conmutativa no cambia el valor; con una que no lo es, cambia la
función.

## Ejercicio 2-7-11 — Dos sumas que coinciden {#ejercicio-2-7-11}

**Llamadas.** `(suma-sobre-el-primero 3 4)` es 7, `(suma-sobre-el-primero 0 5)` es 5: con el primero
en 0, la suma es el segundo.

**Los casos, del primer argumento.** Ahora se recurre sobre `a`: la plantilla de la sección 2.5
pregunta `(zero? a)`, y si no, usa `(predecesor a)`.

**Un primer intento** copia el caso base de `suma-por-sucesor` sin pensarlo:

```scheme
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (suma-sobre-el-primero a b)
  (if (zero? a)
      a
      (sucesor (suma-sobre-el-primero (predecesor a) b))))

(list (suma-sobre-el-primero 3 4) (suma-sobre-el-primero 0 5))
```

Da `(3 0)`. Verificar lo marca: «se obtuvo 3, se esperaba 7». Con `a` en 0, el caso base devuelve
`a`, que es 0, y `b` se pierde. La ecuación del caso base es $0 + b = b$: hay que devolver `b`.

::: solucion 2-7-11
:::

**Por qué coinciden siempre.** Se razona con una capa sobre `a`. Si `a` es 0,
`(suma-sobre-el-primero 0 b)` es `b`, y `(suma-por-sucesor 0 b)` también es `b`: esa es la suma de
0 y `b` (sección 1.8). Si `a` no es 0, y se supone que la llamada sobre el predecesor da la suma
$(a - 1) + b$, el sucesor da $(a - 1) + b + 1 = a + b$. Las dos funciones calculan $a + b$, cada una
por su lado. Que la suposición sobre la llamada recursiva esté justificada para todo `a` es la
inducción de la sección 6.8.

### Otras soluciones

**Pasando de a uno.** Una unidad pasa de `a` a `b` en cada llamada: $a + b = (a - 1) + (b + 1)$. Cuando
`a` llega a 0, `b` ya tiene la suma:

::: solucion 2-7-11 pasando-de-a-uno Pasando de a uno
:::

No queda ningún sucesor pendiente: la traza no crece, como la del mcd de la sección 2.6.

## Ejercicio 2-7-12 — El cuadrado sin multiplicar {#ejercicio-2-7-12}

**Llamadas.** `(cuadrado-por-sumas 5)` es 25 y `(cuadrado-por-sumas 0)` es 0.

**De la identidad al caso recursivo.** La plantilla de un natural pide el cuadrado de `n` a partir del
de `n - 1`. La identidad está escrita al revés, de `n` a `n + 1`. Un **primer intento** la copia tal
cual:

```scheme
(define (cuadrado-por-sumas n)
  (if (zero? n)
      0
      (+ (cuadrado-por-sumas (- n 1)) n n 1)))

(map cuadrado-por-sumas '(0 1 2 3))
```

Da `(0 3 8 15)`, que es $(n+1)^2 - 1$: el caso recursivo usó $2n + 1$, que es lo que se suma para
pasar de $n^2$ a $(n+1)^2$, pero aquí se pasa de $(n-1)^2$ a $n^2$. La identidad se usa con
$n - 1$ en el lugar de $n$:

$$
n^2 = ((n-1) + 1)^2 = (n-1)^2 + 2(n-1) + 1 = (n-1)^2 + 2n - 1
$$

Así, lo que se suma es $2n - 1$, que sin multiplicar se escribe `n n -1`:

::: solucion 2-7-12
:::

**Lo que Verificar no ve.** Si la definición usa `*`. Las pruebas comparan valores.

### Otras soluciones

**Con los impares.** Los números que se suman en cada paso, $2n - 1$, son los impares: 1, 3, 5, 7… El
cuadrado de `n` es la suma de los `n` primeros impares, y se puede calcular con un `let` con nombre
que lleva el impar siguiente y el total:

::: solucion 2-7-12 impares Con los impares
:::

## Ejercicio 2-7-13 — Horner: muchos puntos o álgebra {#ejercicio-2-7-13}

**Llamadas.** Con el polinomio y su forma de Horner, de −10 a 10, la lista es vacía. Con la forma con
error, de −3 a 3, la lista es `(-3 -2 -1 2 3)`: coinciden en 0 y en 1, y en ningún otro.

**Los casos.** Un intervalo vacío (`desde` mayor que `hasta`) no tiene puntos. Si no, se mira
`desde`: si las funciones coinciden, la respuesta es la del resto del intervalo; si no, `desde` va
delante de la respuesta del resto.

**Un primer intento** invierte la pregunta:

```scheme
(define (polinomio x)
  (+ (* 2 (expt x 3)) (* -3 (expt x 2)) (* 5 x) -7))
(define (polinomio-horner x)
  (- (* (+ (* (- (* 2 x) 3) x) 5) x) 7))
(define (puntos-distintos f g desde hasta)
  (cond ((> desde hasta) '())
        ((= (f desde) (g desde)) (cons desde (puntos-distintos f g (+ desde 1) hasta)))
        (else (puntos-distintos f g (+ desde 1) hasta))))

(puntos-distintos polinomio polinomio-horner -2 2)
```

Da `(-2 -1 0 1 2)`: los puntos donde **coinciden**. Verificar lo marca en la primera prueba.

::: solucion 2-7-13
:::

**Muchos puntos no son todos.** Dos mil puntos sin diferencias no prueban que las expresiones sean
iguales en todos los números: podrían diferir en 1/2, o en 5000. La forma con error coincide con el
polinomio en 0 y en 1; si se hubiera probado solo ahí, habría pasado.

**La prueba algebraica.** Se desarrolla la forma de Horner con las leyes de la aritmética:

$$
((2x - 3)x + 5)x - 7 = (2x^2 - 3x + 5)x - 7 = 2x^3 - 3x^2 + 5x - 7
$$

La primera igualdad distribuye $x$ en el paréntesis de adentro, y la segunda otra vez. Vale para
todo $x$, sin probar ningún punto.

**Una sorpresa.** Para polinomios hay un atajo: dos polinomios de grado 3 que coinciden en cuatro
puntos distintos son iguales, porque su diferencia es un polinomio de grado a lo sumo 3 con cuatro
raíces, y el único así es el cero. Probar cuatro puntos alcanza, pero solo porque un teorema de
álgebra lo garantiza. Sin ese teorema, los puntos no prueban nada.

## Ejercicio 2-7-14 — La φ de Euler {#ejercicio-2-7-14}

**Llamadas.** `(phi 10)` es 4: entre 1 y 10, los coprimos con 10 son 1, 3, 7 y 9. `(phi 7)` es 6,
porque 7 es primo y todos los anteriores son coprimos con él. `(phi 1)` es 1.

**La plantilla sobre `r`.** `phi` cuenta, y contar entre 1 y `m` es recorrer los naturales de `m`
hacia abajo, con la plantilla de la sección 2.5. Hace falta un auxiliar con dos argumentos:
`(coprimos-hasta r m)`, cuántos naturales entre 1 y `r` son coprimos con `m`. Con `r` igual a 0, ninguno;
si no, se suma 1 si `r` es coprimo con `m`, y se sigue con `r - 1`.

**Un primer intento** cuenta desde `m - 1`, porque `m` nunca es coprimo consigo mismo:

```scheme
(define (mcd a b)
  (if (= b 0)
      a
      (mcd b (remainder a b))))
(define (coprimos? a b)
  (= (mcd a b) 1))
(define (coprimos-hasta r m)
  (cond ((zero? r) 0)
        ((coprimos? r m) (+ 1 (coprimos-hasta (- r 1) m)))
        (else (coprimos-hasta (- r 1) m))))
(define (phi m)
  (coprimos-hasta (- m 1) m))

(list (phi 10) (phi 7) (phi 1))
```

Da `(4 6 0)`. Verificar marca `(phi 1)`: «se obtuvo 0, se esperaba 1». Hay una excepción: el mcd de
1 y 1 es 1, así que 1 es coprimo consigo mismo. Contar hasta `m` incluido resuelve el caso sin
preguntar nada:

::: solucion 2-7-14
:::

**Las propiedades.** Las pruebas no se quedan en unos valores: comprueban que, entre 2 y 60, `(phi n)`
es `n - 1` exactamente para los primos, que $\varphi(36) = \varphi(4)\,\varphi(9)$ porque 4 y 9 son
coprimos, y que $\varphi(81) = 81 - 27$, la fórmula de una potencia de un primo. Una propiedad
describe muchos valores a la vez, y es más difícil de pasar por casualidad que una tabla.

**El costo.** `phi` calcula un mcd por cada número entre 1 y `m`. La sección 3.10 compara esta
versión con la que usa los factores primos (L-99 P37 y P38).

### Otras soluciones

**Con un `let` con nombre** que lleva el número que se prueba y la cuenta:

::: solucion 2-7-14 con-let-con-nombre Con un let con nombre
:::

**Con `gcd`**, la primitiva de R5RS, en lugar de `coprimos?`. Como `r` y `m` nunca son 0, da los
mismos valores que el mcd del bloque, en Racket con R5RS y en el intérprete de estas páginas:

::: solucion 2-7-14 con-gcd Con gcd
:::

## Ejercicio 2-7-15 — La única implicación {#ejercicio-2-7-15}

**A mano, con la tabla.** Las filas son `(#t #t)`, `(#t #f)`, `(#f #t)` y `(#f #f)`. En las dos
primeras `p` es `#t`, y la primera ecuación dice que `(f #t q)` es `q`: los dos primeros valores de la
tabla son `#t` y `#f`. En las dos últimas `p` es `#f`, y la segunda ecuación dice que `(f #f q)` es
`#t`: los dos últimos valores son `#t` y `#t`. La tabla queda determinada: `(#t #f #t #t)`, la de
`implica`. Las otras quince fallan en alguna fila.

**Las tablas de n booleanos.** Una tabla de 0 booleanos hay una sola, la vacía. Las de `n` se arman
con las de `n - 1`: cada una, con `#t` delante y con `#f` delante. Un **primer intento** escribe mal
el caso base:

```scheme
(define (tablas n)
  (if (zero? n)
      '()
      (let ((mas-cortas (tablas (- n 1))))
        (append (map (lambda (t) (cons #t t)) mas-cortas)
                (map (lambda (t) (cons #f t)) mas-cortas)))))

(tablas 2)
```

Da `()`. Con `'()` como caso base no hay **ninguna** tabla de 0 booleanos, y anteponer algo a cada una
de ninguna da ninguna. El caso base es `'(())`: una lista con una sola tabla, la vacía. Con él,
`(tablas 2)` es `((#t #t) (#t #f) (#f #t) (#f #f))`, cuatro tablas, y `(tablas 4)`, dieciséis.

**Las ecuaciones en una fila.** Con `valor-en`, la función de la tabla se aplica como cualquier otra:
`(valor-en tabla p q)` en el lugar de `(implica p q)`. Una tabla cumple si las dos ecuaciones se
cumplen en las cuatro filas.

::: solucion 2-7-15
:::

**Lo que hace el programa.** Es la demostración por enumeración: con booleanos, las funciones de dos
argumentos son finitas, y se pueden revisar todas. Que la respuesta sea una sola tabla prueba que la
definición implícita define una sola función. Con números no se podría: hay infinitas funciones.

## Ejercicio 2-7-16 — Una sola manera de escribir cada lista {#ejercicio-2-7-16}

**Dos partes.** «De una sola manera» quiere decir dos cosas: que hay **por lo menos una**, y que no
hay **dos distintas**.

- **Por lo menos una.** Una lista es `'()` o un par cuyo cdr es una lista (sección 1.3). Si es un
  par, la ley del rearmado la escribe como `(cons (car l) (cdr l))`.
- **No dos distintas.** Hay tres maneras de tener dos: vacía y `cons` a la vez, que el ejercicio
  2-7-09 descarta con `null?`; dos `cons` con primeros distintos, que descarta con `car`; o con
  restos distintos, que descarta con `cdr`.

::: solucion 2-7-16
:::

**Por qué importa.** Las funciones sobre listas se definen con una ecuación para `'()` y otra para
`(cons x s)`, como `k-esimo` o como las del capítulo 3. Si una lista se pudiera escribir de dos
maneras, las ecuaciones podrían dar dos valores distintos para la misma lista, y la función no
estaría bien definida. MacLennan lo plantea así: que cada lista tenga una sola forma es lo que hace
que esas ecuaciones definan algo.

**Lo que Verificar no ve.** La fila de «escribir» compara el valor, `(a (b))`.
