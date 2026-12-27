---
search: false
---

# Soluciones de la sección 1.8

Soluciones de los ejercicios de la sección «[1.8 Primera recursión](./seccion-1-8.md)» del [capítulo 1](./index.md): los
cuarenta y siete de la [práctica](./practica-1-8.md), primero los cinco marcados con ★. Cada bloque
de solución con código tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio;
la de un ejercicio de «predecir el valor» muestra su tabla con los valores.

Casi todas las soluciones siguen el mismo camino, el de la sección:

1. **llamadas concretas** y sus valores, con los bordes (el 0, la lista vacía, la lista de un
   elemento);
2. **los casos**, que salen de la forma del dato: un número es 0 o es mayor, una lista es `'()` o es
   un par;
3. **el paso**: se acepta que la llamada sobre lo más chico devuelve lo correcto y se decide cómo
   combinar su resultado con lo que queda;
4. **el caso base**, que no llama a nadie, y la comprobación de que cada llamada se **acerca** a él.

Donde un primer intento falla, se muestra, y es ejecutable.

## Ejercicio 1-8-01 — Los dos últimos elementos {#ejercicio-1-8-01}

**Llamadas.** `(ultimos-dos '(a b c d))` es `(c d)`; `(ultimos-dos '(1 2))` es `(1 2)`, la lista
entera; con `(a)` o `'()` no hay dos elementos, y el ejercicio pide un error.

**El caso base.** La lista que termina el recorrido es la de **exactamente dos** elementos: es la
propia respuesta. Se la reconoce preguntando si el `cdr` del `cdr` es `'()`.

**Un primer intento** copia el `ultimo-par` de la sección, con la pregunta por el `cdr`:

```scheme
(define (ultimos-dos l)
  (if (null? (cdr l))
      l
      (ultimos-dos (cdr l))))
(ultimos-dos '(a b c d))
```

Da `(d)`: la pregunta se hace un par más tarde, y devuelve el **último** par, no los dos últimos.
Hay que preguntar una posición antes: `(null? (cddr l))`.

**El paso.** Si hay más de dos elementos, los dos últimos de `l` son los dos últimos de su `cdr`.
Con la lista de un elemento, `(cddr l)` es un error (`cdr` de `'()`), y con la vacía también: es el
error que pide el enunciado, sin escribir nada más.

::: solucion 1-8-01
:::

## Ejercicio 1-8-02 — El largo de una lista {#ejercicio-1-8-02}

**Llamadas.** `(largo '())` es 0, `(largo '(a))` es 1, `(largo '((a b) (c d) e))` es 3 (las sublistas
cuentan como un elemento) y `(largo '(() ()))` es 2.

**Estructura.** El largo de una lista es 1 más el largo de su `cdr`: `(largo '(a b c))` es
`(+ 1 (largo '(b c)))`. Se acepta que `(largo '(b c))` es 2, y el paso es sumar 1. El caso base es
la lista vacía, de largo 0, el neutro de la suma.

La traza de las llamadas, con sangría, deja ver cómo cada capa espera a la siguiente:

```text
(largo '(a b c))
  (largo '(b c))
    (largo '(c))
      (largo '())
      ⇒ 0
    ⇒ 1
  ⇒ 2
⇒ 3
```

**Lo que Verificar no ve.** Las pruebas comparan valores, y una solución con `length` también las
pasa. Que no se use `length` lo controla quien resuelve.

::: solucion 1-8-02
:::

### Otras soluciones

Con un acumulador: un `let` con nombre lleva la cuenta de los elementos que ya se recorrieron, y
cuando se acaba la lista, esa cuenta es la respuesta. Es el factorial iterativo de la sección, con
la lista en lugar del número.

::: solucion 1-8-02 con-acumulador Con acumulador
:::

## Ejercicio 1-8-03 — Fibonacci {#ejercicio-1-8-03}

**A. Llamadas.** La sucesión es 0, 1, 1, 2, 3, 5, 8, 13, 21, 34, 55: `(fibonacci 7)` es 13 y
`(fibonacci 10)` es 55. Desde el tercer término, cada uno es la suma de los dos anteriores.

**Los casos.** Hay **dos** casos base, porque el paso necesita los dos anteriores: `(fibonacci 0)`
es 0 y `(fibonacci 1)` es 1. Los dos se resumen en `(< n 2)`, cuyo valor es el mismo `n`.

**Un primer intento** con un solo caso base:

```scheme
(define (fibonacci n)
  (if (= n 0)
      0
      (+ (fibonacci (- n 1)) (fibonacci (- n 2)))))
(fibonacci 1)
```

No termina: `(fibonacci 1)` pide `(fibonacci 0)` y `(fibonacci -1)`, y este último, `(fibonacci -2)` y
`(fibonacci -3)`, cada vez más lejos del 0. Con el `(< n 2)` del procedimiento correcto, el 1 es un
caso base y las llamadas lo alcanzan.

**El costo.** Cada llamada hace **dos** más, así que el árbol de llamadas crece: `(fibonacci 4)` hace
9 llamadas en total, `(fibonacci 5)`, 15, `(fibonacci 10)`, 177, y `(fibonacci 20)`, 21891. Las
mismas cuentas se repiten: `(fibonacci 3)` se calcula dos veces dentro de `(fibonacci 5)`.

```text
                  (fibonacci 4)
                 /             \
        (fibonacci 3)       (fibonacci 2)
         /        \          /        \
 (fibonacci 2) (fibonacci 1) (fibonacci 1) (fibonacci 0)
   /      \
(fibonacci 1) (fibonacci 0)
```

**B. Sendero de baldosas.** Para recorrer `n` baldosas, el primer paso es de una o de dos baldosas:
si es de una, quedan `n - 1` baldosas, y si es de dos, quedan `n - 2`. Entonces
`(caminos n)` es `(caminos (- n 1))` más `(caminos (- n 2))`: la misma suma. Con una o ninguna baldosa
hay una sola manera (no dar ningún paso, o uno). Por eso los valores son 1, 2, 3, 5, 8, 13, 21: son
los números de Fibonacci, corridos un lugar.

| Expresión | Valor | Por qué |
|---|---|---|
| `(caminos 1)` | `1` | un paso de una baldosa |
| `(caminos 2)` | `2` | dos pasos de una, o un paso de dos |
| `(caminos 3)` | `3` | 1+1+1, 1+2, 2+1 |
| `(caminos 5)` | `8` | `(caminos 4)` es 5, y `(caminos 3)`, 3 |
| `(caminos 7)` | `21` | `(caminos 6)` es 13, y `(caminos 5)`, 8 |

::: solucion 1-8-03
:::

### Otras soluciones

Se puede evitar el trabajo repetido con un `let` con nombre y dos acumuladores: el término actual y el
siguiente. En cada vuelta se avanzan los dos **a la vez** (la actualización simultánea de la sección),
y la cantidad de llamadas es `n`, no una por cada nodo del árbol.

::: solucion 1-8-03 con-acumulador Con acumuladores
:::

## Ejercicio 1-8-04 — La traza de factorial {#ejercicio-1-8-04}

**A. La traza.** Cada paso reemplaza una sola cosa. En la primera fase, la llamada que queda más a
la derecha se reemplaza por el cuerpo del procedimiento con el `if` ya resuelto, hasta llegar a
`(factorial 0)`; en la segunda, las multiplicaciones se hacen de adentro hacia afuera:

```text
(factorial 4)
= (* 4 (factorial 3))
= (* 4 (* 3 (factorial 2)))
= (* 4 (* 3 (* 2 (factorial 1))))
= (* 4 (* 3 (* 2 (* 1 (factorial 0)))))
= (* 4 (* 3 (* 2 (* 1 1))))
= (* 4 (* 3 (* 2 1)))
= (* 4 (* 3 2))
= (* 4 6)
= 24
```

Son diez expresiones, y el caso base, `(factorial 0)` reemplazado por 1, es el paso 6, justo en el
centro de la «V». Cada `...` de la lista reemplaza tres de esos pasos.

**B. `factorial-seguro`.** Con el factorial de la sección, `(factorial -3)` pide `(factorial -4)`, y no
termina. Basta cambiar `(= n 0)` por `(<= n 0)`: cualquier número que no sea positivo es un caso base
que vale 1. Es una decisión de contrato, y el enunciado la pide; matemáticamente, el factorial de un
negativo no existe.

::: solucion 1-8-04
:::

## Ejercicio 1-8-05 — Sumar y multiplicar con el sucesor {#ejercicio-1-8-05}

**La idea.** Con `sucesor` y `predecesor` se cuenta: sumar `b` a `a` es dar `b` veces el paso
«sucesor» a `a`. La recursión es sobre `b`, que baja de a uno hasta 0, y `zero?` hace el papel de
`null?` en una lista: `zero?` es la pregunta del caso base, y `predecesor`, el `cdr`.

**A. Suma.** `(suma-por-sucesor 3 4)` es el sucesor de `(suma-por-sucesor 3 3)`. Se acepta ese valor, 6,
y el paso es aplicarle `sucesor`: 7. El caso base es `b` igual a 0: la respuesta es `a`.

**B. Resta.** El mismo molde: `a - b` es el predecesor de `a - (b - 1)`. Con `b` igual a 0, la
respuesta es `a`. Con `b` mayor que `a`, el resultado sería negativo y no tiene sentido para los
naturales (el enunciado lo excluye).

**C. Producto.** `(producto-por-sumas 3 4)` es `3 + (producto-por-sumas 3 3)`: la suma del paso es la
de A. El caso base es `b` igual a 0: el producto vacío de ninguna copia de `a` es 0, el neutro de
la suma (en el factorial el vacío era 1, el neutro del producto).

**D. Enteros.** El producto de C solo baja `b` hacia 0. Con `b` negativo, no termina, y con `a`
negativo se cae en otra trampa: la suma de A baja su segundo argumento hacia 0, y ahora ese
argumento es el producto parcial, negativo. Un primer intento, que solo trata el `b` negativo:

```scheme
(define (suma-por-sucesor a b)
  (if (zero? b)
      a
      (+ 1 (suma-por-sucesor a (- b 1)))))
(define (producto-por-sumas a b)
  (if (zero? b)
      0
      (suma-por-sucesor a (producto-por-sumas a (- b 1)))))
(define (producto-entero a b)
  (if (< b 0)
      (- (producto-por-sumas a (- b)))
      (producto-por-sumas a b)))
(producto-entero 3 -4)
```

Da -12, bien. Pero `(producto-entero -3 4)`: el producto parcial es negativo, y `suma-por-sucesor` lo
usa como segundo argumento: `b` nunca llega a 0, y no termina. La solución es trabajar con el
**valor absoluto de los dos** y poner el signo al final: si `a` es negativo, se calcula el producto de
`(- a)` y `b`, y se niega. Cada rama usa un caso que ya anda.

**Lo que Verificar no ve.** Las pruebas comparan valores; una solución con `+`, `-` o `*` en A, B o C
también las pasa. La restricción es parte del ejercicio.

::: solucion 1-8-05
:::

## Ejercicio 1-8-06 — Cantidad de cifras {#ejercicio-1-8-06}

**Llamadas.** `(cantidad-de-cifras 4721)` es 4, `(cantidad-de-cifras 9)` es 1, `(cantidad-de-cifras
10)` es 2, y el 0 tiene una cifra. Un negativo tiene las cifras de su opuesto: -305 tiene 3.

**Estructura.** Quitar la última cifra es `(quotient n 10)`: 4721 pasa a 472. Entonces el número de
cifras de `n` es 1 más el de `(quotient n 10)`. El caso base es un número de **una** cifra: menor
que 10.

**Un primer intento** que usa el 0 como caso base, por analogía con la suma:

```scheme
(define (cantidad-de-cifras n)
  (if (= n 0)
      0
      (+ 1 (cantidad-de-cifras (quotient n 10)))))
(list (cantidad-de-cifras 4721) (cantidad-de-cifras 0))
```

Da `(4 0)`: 4721 anda, pero el 0 tiene una cifra, y no cero. La recursión sobre las cifras tiene
como último caso, no un número vacío, sino uno de una cifra, que es el caso `(< n 10)`.

**B. Con `let` con nombre.** `contar` lleva el número que falta recorrer y el contador, que empieza
en 1 porque el caso base ya cuenta la última cifra. Los negativos se tratan con `abs` antes de
empezar.

::: solucion 1-8-06
:::

## Ejercicio 1-8-07 — La cifra de una posición {#ejercicio-1-8-07}

**Llamadas.** `(cifra-en-posicion 4721 1)` es 1, la de las unidades; con 2, es 2; con 4, es 4; con 5, el
número no tiene esa posición, y la respuesta es -1.

**Estructura.** La cifra en la posición `p` de `n` es la cifra en la posición `p - 1` de
`(quotient n 10)`: se tira la última cifra y se baja la posición. El caso base es la posición 1: la
respuesta es `(remainder n 10)`. Hay dos casos más que dan -1: una posición menor que 1, y un número
que se quedó sin cifras antes de llegar a la posición pedida.

**Un primer intento** olvida el segundo:

```scheme
(define (cifra-en-posicion n p)
  (cond ((< p 1) -1)
        ((= p 1) (remainder n 10))
        (else (cifra-en-posicion (quotient n 10) (- p 1)))))
(list (cifra-en-posicion 4721 2) (cifra-en-posicion 7 2))
```

Da `(2 0)`: con 7 y la posición 2, `(quotient 7 10)` es 0, y el 0 se toma por una cifra. Por eso la
cláusula `((< n 10) -1)`, que va **antes** del `else` y después de `(= p 1)`: un número de una cifra
solo sirve para la posición 1.

::: solucion 1-8-07
:::

## Ejercicio 1-8-09 — Potencia {#ejercicio-1-8-09}

**A. Predecir.** `potencia` multiplica la base por la potencia con el exponente menor en uno, hasta
el exponente 0:

| Expresión | Valor | Por qué |
|---|---|---|
| `(potencia 5 0)` | `1` | el caso base: ningún factor, el neutro del producto |
| `(potencia 3 2)` | `9` | `(* 3 (potencia 3 1))`, y esa es `(* 3 (potencia 3 0))`: 3 · 3 · 1 |
| `(potencia 2 5)` | `32` | cinco factores 2 |
| `(potencia 2 -1)` | no-termina | el exponente baja a -2, -3… y nunca vale 0 |

**B. La definición.** Por qué la potencia 0 vale 1: porque `b^(e+1) = b · b^e`, y para que valga
con e = 0 hace falta `b^1 = b · b^0`, es decir `b^0 = 1`. Y por qué termina: el exponente, un
natural, baja de a uno en cada llamada, y llega a 0.

Con la base exacta, `(potencia 2 10)` es 1024 y `(potencia 1/2 3)` es 1/8; con una base inexacta, el
resultado también lo es: `(potencia 2.0 10)` es 1024.0, y las pruebas lo distinguen de `1024`,
como `eqv?` (sección 1.4). El caso `(potencia 0 0)` vale 1, por la convención del
caso base.

**C. Con el producto de sumas.** Se cambia `*` por el procedimiento dado: la recursión es la misma,
y el paso, `(producto-por-sumas base (potencia-por-sumas base (- exponente 1)))`, usa la
multiplicación del ejercicio 1-8-05: la potencia queda armada con productos de productos, y cada
producto con sumas de sumas.

::: solucion 1-8-09
:::

## Ejercicio 1-8-10 — Sumas de series {#ejercicio-1-8-10}

**El molde común.** Todas son la suma de un término más la suma de la serie con un término menos: el
caso base es la serie vacía, que vale 0. Se cambia solo el término:

| Serie | Término `k` | Ejemplo |
|---|---|---|
| A. cuadrados | `(* k k)` | `(suma-de-cuadrados 3)` es 1 + 4 + 9 = 14 |
| B. cubos | `(* k k k)` | `(suma-de-cubos 3)` es 1 + 8 + 27 = 36 |
| C. potencias | `(expt k p)` | `(suma-de-potencias 2 3)` es 14, y con `p` igual a 1 es la suma de 1 a k |
| D. cosenos | `(cos k)` | `(suma-de-cosenos 2)` es cos 1 + cos 2 ≈ 0.1241554693209974 |
| E. telescópica | `(/ 1 (* k (+ k 1)))` | `(suma-telescopica 3)` es 1/2 + 1/6 + 1/12 = 3/4 |
| G. armónica | `(/ 1 k)` | `(armonica 4)` es 1 + 1/2 + 1/3 + 1/4 = 25/12 |

**Las inexactas.** `cos` devuelve un número inexacto, y la suma también. Con inexactos no se compara
con igualdad: se usa `probar-aprox`, con una tolerancia, como en la sección 1.2.

**E.** Con exactos, la serie de 1/(i(i+1)) vale `k/(k+1)`: para 3, 3/4; para 9, 9/10. Es una suma
**telescópica**: 1/(i(i+1)) es 1/i − 1/(i+1), y cada término cancela al siguiente. Con exactos, el
resultado se reconoce a simple vista.

**F. Entre dos cotas.** `suma-entre` va **bajando la cota superior**: la suma de `a` a `b` es `b`
más la suma de `a` a `b - 1`. El caso base es `a` mayor que `b`: el intervalo vacío vale 0. La otra
manera, subiendo la inferior, es la misma con `a + 1`: `(+ a (suma-entre (+ a 1) b))`.

**G. La alternada.** Los signos se alternan: los términos de índice impar suman, y los de índice par
restan. El `cond` tiene tres casos: `k` igual a 0 (valor 0), `k` impar (se suma `1/k` a la serie
con `k - 1`) y `k` par (se resta). Para 4: 1 − 1/2 + 1/3 − 1/4 = 7/12.

::: solucion 1-8-10
:::

## Ejercicio 1-8-11 — Agregado al final {#ejercicio-1-8-11}

**Llamadas.** `(con-ultimo '(1 2 3) 7)` es `(1 2 3 7)`; con la lista vacía, `(con-ultimo '() 'a)` es
`(a)`.

**Estructura.** No se puede agregar al final con un solo `cons`: `cons` agrega **al principio**. La
lista con un elemento más al final es el primer elemento, con el resultado de agregar al final del
resto. El caso base es la lista vacía: la lista de un solo elemento, `(list x)`.

**Un primer intento** con un caso base equivocado:

```scheme
(define (con-ultimo l x)
  (if (null? l)
      '()
      (cons (car l) (con-ultimo (cdr l) x))))
(con-ultimo '(1 2 3) 7)
```

Da `(1 2 3)`: es `copia`, y el `7` se pierde. El elemento nuevo tiene que aparecer en el caso
base, que es donde termina la lista. La respuesta de `'()` es `(list x)`, no `'()`.

**Lo que Verificar no ve.** Una solución con `append` pasa las pruebas; no usarlo es parte del
ejercicio.

::: solucion 1-8-11
:::

### Otras soluciones

Con `reverse`: se invierte la lista, se agrega al **principio** (donde `cons` sí funciona) y se la
invierte de nuevo. Funciona, pero recorre la lista tres veces; la recursión directa la recorre una.

::: solucion 1-8-11 con-reverse Con reverse
:::

## Ejercicio 1-8-12 — Uno más a cada elemento, con map {#ejercicio-1-8-12}

**A. `uno-mas`.** `(map (lambda (x) (+ x 1)) l)`: el `lambda` es el procedimiento que se aplica a cada
elemento. `(uno-mas '(4 7 0))` es `(5 8 1)`. Con la lista vacía, `map` devuelve `'()`.

**B. Paridad.** `es-par?` compara el resto de la división por 2 con 0; `(es-par? -3)` es `#f`, porque
`(remainder -3 2)` es -1, que no es 0, y no un 1. `paridades` es `(map es-par? l)`: se pasa el nombre
del procedimiento, sin paréntesis, porque lo que se quiere es el procedimiento, no una llamada.

**C. Cuadrados.** Los primeros `n` cuadrados son los cuadrados de la lista `(1 2 … n)`, que da
`numeros-hasta`.

**D. Pares.** Los primeros `n` pares son el doble de cada elemento de esa misma lista.

**Un error común:** escribir `(map (es-par?) l)`, con paréntesis: `es-par?` se llama sin argumentos, y el
intérprete avisa de la cantidad de argumentos.

::: solucion 1-8-12
:::

## Ejercicio 1-8-13 — Las letras de una cadena {#ejercicio-1-8-13}

**Llamadas.** `(letras "sol")` es `("s" "o" "l")`, `(letras "")` es `()`.

**Pasos.** `string->list` da la lista de **caracteres**, `(#\s #\o #\l)`, y se quiere una lista de
**cadenas** de un carácter. `string` toma uno o más caracteres y arma una cadena, y `map` la aplica a
cada elemento. Las letras con tilde, como la `ñ` de `(letras "ñu")`, son un carácter como cualquier
otro.

::: solucion 1-8-13
:::

## Ejercicio 1-8-14 — El módulo de un vector {#ejercicio-1-8-14}

**A. El módulo.** El vector `#(3 4)` tiene módulo 5: la raíz de 9 + 16. `vector->list` pasa el vector
a una lista, `map` eleva cada elemento al cuadrado, `(apply + …)` suma la lista y `sqrt` calcula la
raíz. Con `#(1 2 2)` la raíz es 3, y las pruebas comparan con una tolerancia, porque `sqrt` devuelve
un inexacto salvo con cuadrados perfectos.

**B. El mayor, por índices.** El procedimiento recorre el vector con un `let` con nombre que lleva el
índice y el mayor visto hasta ahora, que empieza con el primer elemento. Se detiene cuando el
índice es el largo del vector. No se modifica ninguna casilla: solo se **lee**, con `vector-ref`.

::: solucion 1-8-14
:::

### Otras soluciones

La alternativa pasa el vector a una lista, y usa `apply` con `max`, sin recursión explícita. Es más
corta; lo que muestra la solución con índices es que se puede recorrer una estructura sin
convertirla.

::: solucion 1-8-14 con-lista Con una lista
:::

## Ejercicio 1-8-15 — ¿Termina? {#ejercicio-1-8-15}

La pregunta es siempre la misma: ¿cada llamada **se acerca** a un caso base que realmente se
alcanza? Se mira de qué valor parte el argumento, qué hace la llamada con él y cuándo se cumple la
pregunta del caso base.

**A. Sobre un número.**

| Expresión | Valor | Por qué |
|---|---|---|
| `(hasta-diez 4)` | `listo` | 4, 5, …, 10: sube de a uno hasta el 10 |
| `(hasta-diez 10)` | `listo` | ya es el caso base |
| `(hasta-diez 12)` | no-termina | sube a 13, 14…: se aleja del 10, que quedó atrás |
| `(hasta-diez-de-a-medios 4)` | `listo` | 4, 4.5, …, 10.0, y `(= 10.0 10)` es `#t` |
| `(hasta-diez-de-a-medios 4.2)` | no-termina | 4.2, 4.7, …, 9.7, 10.2: salta por encima del 10 y nunca vale justo 10 |
| `(cuenta-regresiva 3.0)` | `despegue` | 3.0, 2.0, 1.0, 0.0, y `(= 0.0 0)` es `#t` |
| `(cuenta-regresiva 3.5)` | no-termina | 3.5, 2.5, 1.5, 0.5, -0.5…: pasa el 0 sin pisarlo |
| `(cuenta-regresiva -1)` | no-termina | baja a -2, -3…: parte del lado equivocado |

Dos lecciones. Un caso base que pregunta por **igualdad** exacta (`(= n 10)`) no se alcanza si el
argumento puede saltarlo; con `(>= n 10)` o `(<= n 0)` sí. Y «se acerca» depende de dónde parte el
argumento, no solo de qué operación se le aplica: `(- n 1)` se acerca al 0 desde un natural y se
aleja desde un negativo. Es la segunda manera de no terminar de la sección.

**B. Sobre una lista.**

| Expresión | Valor | Por qué |
|---|---|---|
| `(hay-cero? '(0 5))` | `#t` | el primer elemento es 0, y el `or` no sigue |
| `(hay-cero? '(5 0))` | no-termina | `(zero? 5)` es falso, y la llamada recursiva es sobre la **misma** lista |
| `(cuantos '())` | `0` | el caso base, sin llamada |
| `(cuantos '(a b))` | no-termina | `(cuantos l)` se llama con `l`, no con `(cdr l)` |
| `(cuantos-bien '(a b))` | `2` | el `cdr` acorta la lista en cada llamada |
| `(cuantos-bien '(a b . c))` | error | la lista termina en `c`, que no es `'()` ni un par: `(null? 'c)` es falso y `(cdr 'c)` falla |

`hay-cero?` es la versión de la lista de `eterna`: es correcta mientras el primer elemento
resuelva todo, y la recursión sin acortar la lista se nota solo con otros datos. Una prueba que
solo mira `(hay-cero? '(0 5))` no la descubre.

::: solucion 1-8-15
:::

## Ejercicio 1-8-16 — Encontrar el error {#ejercicio-1-8-16}

Encontrar el error es probar con un dato que lo muestre, y después corregirlo. Se prueba con los
**bordes**: el valor mínimo, el más chico, un negativo, un elemento repetido.

**A. El promedio.** Divide por 2 en lugar de por 3. Cualquier terna con suma distinta de 0 lo
muestra: `(3 3 3)`, cuyo promedio es 3 y da 4.5. La corrección es el `3`.

**B. El mayor.** El caso base devuelve 0 para la lista vacía, y el 0 se compara con los elementos.
Si todos son negativos, `(-3 -1 -2)`, el 0 gana y el resultado es 0, que **no está en la lista**.
Con una lista que tenga algún número positivo, el error no se ve: es el tipo de error que solo
muestra un borde. La corrección es hacer del caso base la lista de **un** elemento, que es el
máximo de sí misma.

```scheme
(define (mayor-con-error l)
  (if (null? l)
      0
      (let ((mayor-del-resto (mayor-con-error (cdr l))))
        (if (> (car l) mayor-del-resto)
            (car l)
            mayor-del-resto))))
(mayor-con-error '(-3 -1 -2))
```

**C. Las apariciones.** Cuando el elemento coincide, la rama no suma 1: devuelve solo el resultado
de la llamada, y el procedimiento da siempre 0. Cualquier lista que contenga el elemento muestra el
error: `(a (a b a))`, cuyo valor es 2 y da 0. La corrección es el `(+ 1 …)`.

**D. El factorial.** El caso base devuelve 0 en lugar de 1, y todo el producto es 0. La entrada
`(4)` lo muestra: da 0 y debería dar 24. La entrada tiene que ser un natural: con un negativo, el
procedimiento con error tampoco termina.

**La prueba que falla.** Cada entrada se aplica con `apply` a las dos versiones, y Verificar controla
que den **distinto**: un caso que no distingue una versión de la otra no sirve como prueba.

::: solucion 1-8-16
:::

## Ejercicio 1-8-17 — Potencias menores que un límite {#ejercicio-1-8-17}

**Llamadas.** `(potencias-menores 3 100)` es `(1 3 9 27 81)`: el siguiente sería 243, que pasa de 100.
`(potencias-menores 2 16)` es `(1 2 4 8)`, sin el 16: «menores» es estricto. Si el límite es 1, no
hay ninguna potencia menor: la lista es vacía, porque la primera, 1, no es menor que 1.

**Estructura.** Es una recursión sobre la potencia actual, que parte de 1 y se multiplica por `n`
en cada llamada: si la potencia actual ya no es menor que el límite, la respuesta es `'()`; si lo es,
se la pone al frente de las que siguen. Con `n` igual a 1 las potencias no crecen y no terminaría,
por eso el enunciado pide `n` al menos 2.

::: solucion 1-8-17
:::

## Ejercicio 1-8-18 — Más recursiones numéricas {#ejercicio-1-8-18}

**A. El saldo.** `(saldo 1000 1/10 2)`: después de un mes, el capital es 1000 · (1 + 1/10) = 1100, y
después de otro, 1210. La recursión es sobre los meses: el saldo después de `m` meses es el saldo
después de `m - 1`, multiplicado por `1 + tasa`. Con 0 meses, el capital. Con exactos, las
fracciones no pierden nada.

**B. Agregar cifras.** `(agregar-cifras 12 '(3 4))` es 1234: se agrega el 3 (12 · 10 + 3 = 123) y
después el 4 (1230 + 4). Cada llamada **lleva el número ya armado** y le suma la primera cifra de
las que quedan; con la lista vacía, el número armado es la respuesta. Es la forma con acumulador.

**C. ¿Divide?** `(divide? 3 12)`: 12 − 3 = 9, 9 − 3 = 6, 6 − 3 = 3, 3 − 3 = 0, y llegó a 0 sin
pasarse: sí divide. `(divide? 5 12)`: 12, 7, 2, y 2 es menor que 5: no. Dos casos base: `n` igual a
0 (divide), `n` menor que `d` (no divide). Con `d` igual a 0 el procedimiento no termina; el
enunciado lo excluye.

::: solucion 1-8-18
:::

## Ejercicio 1-8-19 — Nombrar el resultado de la llamada recursiva {#ejercicio-1-8-19}

**A. `suma-de-impares`.** El enésimo impar es `2n − 1`, y la suma de los primeros `n` impares es
la de los primeros `n − 1` más ese: `(suma-de-impares 4)` es `(suma-de-impares 3)`, 9, más 7: 16. El
`let` nombra el resultado de la llamada, `anterior`, y el cuerpo suma el impar que falta. Con el
nombre, el cuerpo se lee casi como el enunciado.

**B. `mayor-y-menor`.** El resultado es un par `(mayor . menor)`, y la llamada recursiva da el par
del resto. Si se la escribiera dos veces, una para el mayor y otra para el menor, se recorrería dos
veces la lista, y, como en la sección, la cuenta crece a lo largo de cada capa. Con el `let`, la
llamada se hace una vez y se usan sus dos partes: `(car resto)` y `(cdr resto)`. El caso base es la
lista de un elemento, que es su propio mayor y su propio menor.

::: solucion 1-8-19
:::

## Ejercicio 1-8-20 — El cubo n veces {#ejercicio-1-8-20}

**Llamadas.** Con `n` igual a 0, `(cubo-n-veces 2 0)` es 2: ningún cubo. Con 1, es 8, el cubo de 2.
Con 2, es el cubo de 8: 512.

**Estructura.** El resultado con `n` veces es el cubo del resultado con `n - 1` veces. El `let`
nombra ese resultado, `cubo-anterior`, y el cuerpo lo multiplica **tres** veces por sí mismo: sin el
nombre habría que llamar tres veces a `cubo-n-veces`, con la misma explosión que el máximo sin `let`:
con `n` igual a 10 serían más de cincuenta mil llamadas.

::: solucion 1-8-20
:::

## Ejercicio 1-8-21 — La traza del máximo {#ejercicio-1-8-21}

Cada paso es una de tres cosas: la llamada reemplazada por el cuerpo del procedimiento, el `let`
reemplazado por su cuerpo con el valor de la variable, o el `if` reemplazado por la rama que elige.
Se evalúa de adentro hacia afuera: el valor de `(maximo-de-lista '(9 4))` hay que tenerlo antes de
poder resolver el `let` de afuera.

```text
(maximo-de-lista '(3 9 4))
= (let ((resto (maximo-de-lista '(9 4)))) (if (> 3 resto) 3 resto))
= (let ((resto (let ((resto (maximo-de-lista '(4)))) (if (> 9 resto) 9 resto))))
     (if (> 3 resto) 3 resto))
= (let ((resto (let ((resto 4)) (if (> 9 resto) 9 resto)))) (if (> 3 resto) 3 resto))
= (let ((resto (if (> 9 4) 9 4))) (if (> 3 resto) 3 resto))
= (let ((resto (if #t 9 4))) (if (> 3 resto) 3 resto))
= (let ((resto 9)) (if (> 3 resto) 3 resto))
= (if (> 3 9) 3 9)
= (if #f 3 9)
= 9
```

El nombre `resto` aparece dos veces, en dos `let`: el de adentro **sombrea** al de afuera (sección 1.7), y
cada `resto` vale lo que dice su propio `let`. Los diez pasos de la lista son estos.

::: solucion 1-8-21
:::

## Ejercicio 1-8-22 — Apariciones entre los argumentos {#ejercicio-1-8-22}

**Llamadas.** `(apariciones 'a 'b 'a 'c 'a)` es 2 (la `a` del primer lugar es el elemento buscado, no
cuenta); `(apariciones 'a)` es 0.

**Estructura.** La lista `otros`, de los parámetros opcionales (sección 1.5), es una lista como
cualquier otra: el caso base es `'()`, y el paso mira el primero. Si coincide con el buscado, se suma
1; en los dos casos, se sigue con el resto. Como `apariciones` recibe los argumentos **sueltos**,
la llamada recursiva se hace con `apply`: `(apply apariciones x (cdr otros))` arma los argumentos
con `x` seguido de los elementos de `(cdr otros)`.

**Un error común:** `(apariciones x (cdr otros))`, sin `apply`, pasa la lista como **un único**
argumento, y `otros` pasa a ser `((b c))`, una lista de una lista.

::: solucion 1-8-22
:::

## Ejercicio 1-8-23 — Todos entre dos cotas {#ejercicio-1-8-23}

**Llamadas.** `(todos-entre? 1 10 3 5 10)` es `#t`: el 10 es un extremo, y los extremos cuentan.
`(todos-entre? 1 10)`, sin valores, es `#t`: ninguno falla. `(todos-entre? 1 10 3 11)` es `#f`.

**Estructura.** Es el mismo molde que `apariciones`: caso base `'()`, que es verdadero. El paso
mira el primero; si está fuera de las cotas, la respuesta es `#f` y no se mira el resto, y si no,
se sigue con `apply` y el resto. El `or` de la condición arma los dos modos de salirse: por abajo
o por arriba.

::: solucion 1-8-23
:::

## Ejercicio 1-8-24 — k copias de una expresión {#ejercicio-1-8-24}

**A. `k-copias`.** `(k-copias 3 'x)` es `(x x x)`. Se pone un `x` al frente de la lista de
`k - 1` copias; el caso base es `k` igual a 0, la lista vacía. La expresión es un **dato**: con `'(a b)`,
dos copias dan `((a b) (a b))`.

**B. La llamada como dato.** `(llamada-con-copias '+ 3 '(* 2 2))` es `(+ (* 2 2) (* 2 2) (* 2 2))`:
una lista cuyo primer elemento es el procedimiento (un símbolo) y el resto son las copias. Es
`(cons procedimiento (k-copias k x))`. La lista resultante **sería evaluable** si se la pasara a
`eval`, que el curso no usa en la Parte I; aquí se la compara como dato.

::: solucion 1-8-24
:::

## Ejercicio 1-8-25 — De let con nombre a letrec {#ejercicio-1-8-25}

**La regla.** Un `let` con nombre es un `letrec` con un solo `lambda`, aplicado a los valores
iniciales (sección 1.8). `(let f ((n n) (i 2)) cuerpo)` se escribe
`(letrec ((f (lambda (n i) cuerpo))) (f n 2))`: las variables del `let` pasan a ser los parámetros del
`lambda`, y la primera llamada va en el cuerpo del `letrec`.

**El procedimiento.** `factores` busca el menor divisor `i` de `n`: si `i` llegó a `n`, el factor es
`n` mismo; si `i` divide a `n`, es un factor y se sigue con el cociente, **sin avanzar** `i`, porque
puede repetirse; si no, se prueba `i + 1`. Para 60: 2, 2, 3, 5.

**Cuál se prefiere.** El `let` con nombre es más corto, y el valor inicial queda junto al nombre de
la variable. El `letrec` separa la definición de la primera llamada, y es más claro cuando hay que
llamar al procedimiento local desde varios lugares, o cuando son dos procedimientos que se llaman
entre sí. Para un solo bucle, el `let` con nombre.

**Lo que Verificar no ve.** Una solución que deje el `let` con nombre también pasa las pruebas.

::: solucion 1-8-25
:::

## Ejercicio 1-8-27 — ¿Cuadrado perfecto? {#ejercicio-1-8-27}

**La idea.** Los cuadrados son sumas de impares consecutivos: 1 = 1, 4 = 1 + 3, 9 = 1 + 3 + 5, 16 =
1 + 3 + 5 + 7. Para decidir si `n` es un cuadrado, se suman impares hasta llegar a `n` o pasarse.

**Llamadas.** `(cuadrado-perfecto? 49)`: 1, 4, 9, 16, 25, 36, 49: igual, es `#t`. Con 50, la suma pasa
de 49 a 64 sin tocar 50: `#f`.

**Un primer intento** se olvida de la pregunta por la igualdad:

```scheme
(define (sumando-desde impar suma n)
  (cond ((> suma n) #f)
        (else (sumando-desde (+ impar 2) (+ suma impar) n))))
(sumando-desde 1 0 49)
```

Da `#f` para el 49: la suma pasa por 49 y no se detiene a avisar. El caso `(= suma n)` va **antes**
del `(> suma n)`.

**El auxiliar.** `sumando-desde` tiene dos parámetros que cambian, el siguiente impar y la suma hecha,
y uno que no cambia, `n`. Termina porque la suma crece siempre, y alguna vez iguala o pasa a `n`.
`cuadrado-perfecto?` lo llama con 1 y 0, los valores iniciales.

::: solucion 1-8-27
:::

### Otras soluciones

Con un `let` con nombre dentro de `cuadrado-perfecto?`: el auxiliar desaparece y `n` queda libre.

::: solucion 1-8-27 con-let-con-nombre Con let con nombre
:::

## Ejercicio 1-8-28 — Cociente y resto por restas {#ejercicio-1-8-28}

**A. ¿Qué calcula `misterio`?**

| Expresión | Valor | Por qué |
|---|---|---|
| `(misterio 17 5)` | `3` | 17 − 5 = 12, 12 − 5 = 7, 7 − 5 = 2: se restó tres veces |
| `(misterio 20 5)` | `4` | cuatro restas llegan a 0, y `(< 0 5)` corta |
| `(misterio 3 5)` | `0` | ya es menor: ninguna resta |
| `(misterio 0 7)` | `0` | ninguna resta |

Cuenta cuántas veces se puede restar `d` de `n` sin pasarse: es el **cociente entero**, como
`quotient`, para `n` natural y `d` positivo. La expresión pedida es `(quotient 17 5)`.

**B. El par.** El resultado del paso depende de **dos** cosas de la llamada recursiva: el cociente
aumenta en uno, y el resto no cambia. Si se llama dos veces a `cociente-y-resto`, una por parte,
la cuenta se repite: el `let` nombra el par.

```scheme
(define (cociente-y-resto n d)
  (if (< n d)
      (cons 0 n)
      (cons (+ 1 (car (cociente-y-resto (- n d) d)))
            (cdr (cociente-y-resto (- n d) d)))))
(cociente-y-resto 17 5)
```

Da `(3 . 2)` con tantas llamadas como el doble en cada capa. Con el `let`, `(cociente-y-resto 17 5)` pide
`(cociente-y-resto 12 5)`, que es `(2 . 2)`, y arma `(3 . 2)`. El caso base es `n` menor que `d`:
cociente 0, y `n` es el resto.

**C. Enteros.** Con el criterio de `quotient` y `remainder`, el **resto tiene el signo de `n`** y el
cociente tiene el de `n` por `d`. `(cociente-y-resto-entero -17 5)` es `(-3 . -2)`: se calcula con 17
y se niegan las dos partes. Con `d` negativo, `(17 -5)` es `(-3 . 2)`: se calcula con `-d` y se niega
solo el cociente. Con los dos negativos, el primer caso (`n` negativo) lo pasa a `n` positivo y `d`
negativo, y el segundo termina: `(3 . -2)`.

::: solucion 1-8-28
:::

## Ejercicio 1-8-29 — Cifras en otra base {#ejercicio-1-8-29}

**A. Cantidad.** Es `cantidad-de-cifras` del ejercicio 1-8-06 con `b` en lugar de 10: 255 tiene
8 cifras en base 2, 2 en base 16 (`ff`), y 0 tiene una.

**B. Las cifras.** `(cifras-en-base 13 2)` es `(1 1 0 1)`. El `remainder` por `b` da la **última** cifra, y
el `quotient`, el número sin ella. Las cifras se calculan de la última a la primera, y cada una se
pone con `cons` **al frente** de las que ya se tienen: al terminar, la lista queda con la cifra más
significativa primero. Por eso el procedimiento lleva `cifras` como acumulador, en un `let` con
nombre; con la recursión de siempre, el `cons` armaría la lista al revés.

**C. De vuelta.** `(de-cifras '(1 1 0 1) 2)`: el valor empieza en 0, y con cada cifra se multiplica por
`b` y se suma la cifra: 0 · 2 + 1 = 1, 1 · 2 + 1 = 3, 3 · 2 + 0 = 6, 6 · 2 + 1 = 13. Es el método de
Horner. El 0 y la lista vacía dan 0. La prueba de ida y vuelta,
`(de-cifras (cifras-en-base 2026 7) 7)`, devuelve 2026.

::: solucion 1-8-29
:::

## Ejercicio 1-8-30 — ¿Capicúa? {#ejercicio-1-8-30}

**La idea.** Un número es capicúa si es igual a su inverso: 12321 invertido es 12321. Se arma el
inverso sin cadenas, tomando la última cifra de `n` y poniéndola al final del inverso. Con un
acumulador: `(invertido 1234)` va 1234 → resto 123, inverso 4 → 12, 43 → 1, 432 → 0, 4321.

**Un detalle.** `(invertido 1200)` es 21: los ceros finales del original, que pasarían a ser ceros
iniciales, desaparecen. Por eso `120` **no** es capicúa: su inverso es 21, distinto de 120. La comparación
con el original es la que decide.

```scheme
(define (capicua? n)
  (= n (string->number (list->string (reverse (string->list (number->string n)))))))
(list (capicua? 12321) (capicua? 120))
```

La misma pregunta con cadenas da `(#t #f)`, pero el ejercicio pide hacerlo sin ellas, con `quotient` y
`remainder`.

::: solucion 1-8-30
:::

## Ejercicio 1-8-31 — La ficha que salta {#ejercicio-1-8-31}

**Llamadas.** `(ficha-que-salta 2 3 7 10)` es 14: 2, 5, 8, 11, 14, y 14 es múltiplo de 7. Con un tope de 3
saltos solo se llega a 11 y la respuesta es `#f`; con 4, sí, a 14. Si la casilla de partida ya es
múltiplo de `m`, no hace falta saltar: `(ficha-que-salta 14 3 7 0)` es 14.

**Estructura.** Un `let` con nombre con dos variables: la casilla y los saltos hechos. Tiene **dos**
condiciones de parada, y el orden importa: primero se pregunta si la casilla ya es múltiplo (se la
devuelve, aunque se hayan agotado los saltos: con tope 0 y partida 14 sí hay respuesta), y después
si se agotaron los saltos (`#f`). Solo entonces se salta. Hay casos sin respuesta aunque el tope
sea grande: `(ficha-que-salta 1 2 4 50)` salta por los impares y nunca cae en un múltiplo de 4; por eso
se necesita el tope.

::: solucion 1-8-31
:::

## Ejercicio 1-8-32 — La primera cifra y el resto {#ejercicio-1-8-32}

**A. La primera cifra.** Se tira la última cifra con `quotient` hasta que quede una sola: la
primera cifra de 4721 es la de 472, que es la de 47, que es la de 4. El caso base es el número de
una cifra, `(< n 10)`, y su primera cifra es él mismo.

**B. Sin ella.** `(sin-primera-cifra 4721)` es 721. Se acepta el resultado de la llamada con
`(quotient n 10)` (472 sin su primera cifra: 72) y se le vuelve a poner la **última** cifra de `n`:
`(+ (* 72 10) 1)`. El caso base es el número de una cifra, que sin ella queda en 0. Los ceros
iniciales se pierden solos: `(sin-primera-cifra 4021)` es 21, porque 021 es 21.

::: solucion 1-8-32
:::

## Ejercicio 1-8-33 — Paridad con sumas y restas {#ejercicio-1-8-33}

**A. De dos en dos.** Restar 2 no cambia la paridad, y los dos casos base son el 0 (par) y el 1
(impar): `(par-por-restas? 7)` baja 7, 5, 3, 1, y 1 no es par. Hace falta un caso base para el 1, o
con los impares se llegaría a -1 y no terminaría.

**B. Con acumulador.** Se resta de a **uno**, y el acumulador lleva si lo restado hasta ahora es par o
no: empieza en `#t`, se niega en cada paso, y al llegar a 0 es la respuesta. Se escribe con un
`letrec`, con el procedimiento local `restar` de dos parámetros, `resto` y `es-par`.

**C. Negativos.** La paridad de un número y la de su opuesto coinciden: `(par-entero? -8)` es lo
mismo que `(par-entero? 8)`. Se lo pasa a positivo con una llamada y se usa A.

::: solucion 1-8-33
:::

## Ejercicio 1-8-34 — Raíz por bisección {#ejercicio-1-8-34}

**El método.** La raíz de `x` está entre 0 y el mayor de 1 y `x`: si `x` es menor que 1, su raíz es
mayor que `x`, y la raíz de 1/4 es 1/2. Se mira el punto medio: si su cuadrado pasa de `x`, la
raíz está en la mitad de abajo; si no, en la de arriba. Cada paso **divide a la mitad** el
intervalo, y cuando mide menos que la tolerancia, el punto medio es la respuesta.

**Estructura.** Un `let` con nombre con los dos extremos. El punto medio se **nombra con un `let`**, porque
se usa tres veces: en la condición, en el cuadrado y como extremo de la llamada. El extremo superior
empieza como inexacto, `(exact->inexact (max 1 x))`, para que los promedios sean inexactos desde el
principio y no fracciones cada vez más largas.

**Termina** porque el intervalo se achica a la mitad en cada llamada, y alguna vez mide menos que
la tolerancia. Con la tolerancia 1e-9, son unos treinta pasos. Verificar compara con una tolerancia
mayor que la del procedimiento.

::: solucion 1-8-34
:::

## Ejercicio 1-8-35 — Series con acumulador {#ejercicio-1-8-35}

**A. Recíprocos.** `(suma-de-reciprocos-de-cuadrados 3)` es 1 + 1/4 + 1/9 = 49/36. Un `let` con nombre
con el índice `i` y la suma, que empieza en 0 y sube de `i` a `i + 1` hasta pasar de `k`.

**B. π/8.** La serie 1/(1·3) + 1/(5·7) + 1/(9·11) + … suma π/8. El término `i` es
`1 / ((4i − 3)(4i − 1))`. La suma empieza en `0.0` para que todo sea inexacto: con exactos, con
2000 términos las fracciones tendrían miles de cifras. Con 2 términos, 1/3 + 1/35 ≈ 0.3619, y con
2000, 8 veces la suma coincide con π en unas tres cifras: la serie converge lento.

**C. El seno.** `sen x = x − x³/3! + x⁵/5! − …`. Cada término sale del anterior: se multiplica por
`−x²` y se divide por `(2i + 2)(2i + 3)`, por ejemplo, de `x` a `−x³/6`. No se calculan factoriales
ni potencias: el término se **lleva** en una variable del `let` con nombre, junto con la suma y el
índice, y las tres cambian a la vez. Con 6 términos, `(seno-aproximado 1.0 6)` coincide con el seno
de 1 en nueve cifras.

::: solucion 1-8-35
:::

## Ejercicio 1-8-36 — De letrec a let con nombre {#ejercicio-1-8-36}

**La respuesta razonada.** **Sí se puede, pero no con una traducción mecánica.** Un `let` con nombre
liga un solo procedimiento, y `par?` e `impar?` son dos que se llaman entre sí: no hay forma de
escribir las dos llamadas cruzadas con un nombre. Pero se pueden **fundir** en un procedimiento con
una variable más, que dice en cuál de los dos se está: `par-ahora?`. Cada «pasar de `par?` a
`impar?`» es una vuelta que cambia esa variable con `not`. Es la solución del ejercicio 1-8-33 B.

**El resultado.** `par-y-impar-con-nombre` calcula una vez si `n` es par, con `alternar`, y de ahí sale
el otro valor: `(list es-par (not es-par))`. Los dos procedimientos del original calculaban cada
uno su respuesta, con el doble de trabajo.

**Cuál se prefiere.** El `letrec` es más cercano al enunciado de la recursión mutua; el `let` con
nombre es más corto y no deja dos procedimientos que dependan uno de otro. Cuando la mutua es
más complicada, que cada procedimiento tenga lógica propia, el `letrec` es insustituible.

::: solucion 1-8-36
:::

## Ejercicio 1-8-37 — Los de la paridad del primero {#ejercicio-1-8-37}

**Llamadas.** `(con-la-paridad-del-primero 1 2 3 4 5)` es `(1 3 5)`; con `2` primero, `(2 4 6)`; con
un solo argumento, la lista de ese argumento; con negativos, `-3` y `-5` son impares como el `-3` del
primer lugar.

**Estructura.** El primero siempre está en la respuesta. Del resto, que es una lista (el parámetro
opcional), se **filtra**: un `let` con nombre recorre la lista y, para cada elemento, mira si su
paridad coincide con la del primero; si coincide, lo conserva con `cons`, y si no, lo salta.
Compara las dos paridades con `even?`, no con `remainder`, porque `(remainder -3 2)` es -1 y
`(remainder 5 2)` es 1, y no serían iguales. `equal?` compara los dos booleanos.

::: solucion 1-8-37
:::

## Ejercicio 1-8-38 — Expandir pares con apply {#ejercicio-1-8-38}

**Llamadas.** `(expandir-lista '((a . 2) (b . 1) (c . 3)))` es `(a a b c c c)`. Un par con cantidad 0
no aporta nada: `(expandir-lista '((x . 0) (y . 1)))` es `(y)`.

**A. Sobre una lista.** Para cada par, `copias` arma la lista de la cantidad dada, y `append` la pega
delante de la expansión de los pares que siguen. El caso base es la lista vacía.

**B. Argumentos sueltos.** `(expandir '(a . 2) '(b . 1))` recibe cada par como un argumento, y
`pares` es la lista de todos. El caso base es `'()`. El paso es el mismo, pero la llamada
recursiva es `(apply expandir (cdr pares))`, que pasa los argumentos que quedan como si estuvieran
escritos uno por uno. Un par puede tener como elemento una lista: `(expandir '((1 2) . 2))` es
`((1 2) (1 2))`.

::: solucion 1-8-38
:::

## Ejercicio 1-8-39 — Argumentos en orden creciente {#ejercicio-1-8-39}

**A. Sobre una lista.** Una lista vacía, o de un elemento, está en orden trivialmente. Con dos o
más, el primero tiene que ser **menor** que el segundo, y el resto de la lista tiene que estar a
su vez en orden: `(creciente? '(1 3 7))` pregunta `(< 1 3)` y sigue con `(3 7)`. El `or` y el `and`
arman los tres casos sin `cond`; `cond` también sirve.

**B. Argumentos sueltos.** Con al menos dos argumentos, `a` y `b`, y una cantidad cualquiera más,
basta armar la lista de todos, `(cons a (cons b resto))`, y usar A: `(en-orden-creciente? 1 3 3)`
es `#f`, porque 3 no es menor que 3. El orden es estricto; si se quisiera no decreciente, se
cambiaría `<` por `<=`.

::: solucion 1-8-39
:::

## Ejercicio 1-8-40 — La abreviatura c…r de una expresión {#ejercicio-1-8-40}

**Llamadas.** `(abreviatura '(car (cdr x)))` es `cadr`; `(abreviatura '(cdr (cdr (car x))))` es
`cddar`. Las letras van **en el orden en que se escriben las operaciones**, de afuera hacia
adentro: `(car (cdr x))` es primero `cdr` y después `car`, y `cadr` se lee de derecha a izquierda.

**Estructura.** La expresión es un símbolo (la variable, caso base: sin letras) o una lista de dos
elementos, la operación y la expresión interior. La letra de la operación es el segundo carácter de su
nombre: `car` da `a`, `cdr` da `d`, y `(substring (symbol->string 'car) 1 2)` es `"a"`. Las letras de
la expresión son esa letra seguida de las de la interior, y el resultado es `c`, las letras y `r`,
convertido otra vez en símbolo con `string->symbol`.

**Los símbolos.** `(abreviatura '(car x))` es `car`, y `(abreviatura '(cdr x))`, `cdr`: la abreviatura de
una sola operación es la misma operación.

La función `letras` es un procedimiento auxiliar **interno**, que ve la expresión recibida y
no necesita parámetros extra.

::: solucion 1-8-40
:::

## Ejercicio 1-8-41 — De let a lambda, como datos {#ejercicio-1-8-41}

**Llamadas.** El `let` `(let ((x 1) (y 2)) (+ x y))`, como dato, es la lista `(let ligaduras cuerpo)`.
Sus partes son `(cadr e)`, las ligaduras `((x 1) (y 2))`, y `(caddr e)`, el cuerpo `(+ x y)`.

**La traducción.** El resultado, `((lambda (x y) (+ x y)) 1 2)`, es la lista de `(lambda (nombres)
cuerpo)` seguida de los valores. Los **nombres** son el primer elemento de cada ligadura: `(map car
ligaduras)`; los **valores** son el segundo: `(map cadr ligaduras)`. El resultado se arma con `cons`
de la lista `lambda` sobre los valores.

**Los bordes.** `(let () 7)` tiene una lista de ligaduras vacía, `(map car '())` es `()`, y el resultado
es `((lambda () 7))`, la aplicación sin argumentos. El `lambda` aparece como el símbolo `lambda`, con
la `l` minúscula: λ solo se usa en el cálculo lambda (capítulo 6).

::: solucion 1-8-41
:::

## Ejercicio 1-8-42 — Los operandos en posición par {#ejercicio-1-8-42}

**Llamadas.** `(operandos-pares '(f a b c d))` es `(f b d)`: el operador `f`, y de los operandos
`a b c d`, el segundo y el cuarto. Con un solo operando, `(g x)` da `(g)`, porque el único operando
está en posición 1.

**Estructura.** El operador queda siempre. Para los operandos, el auxiliar `cada-dos` toma el segundo
de la lista que le queda y sigue **dos lugares más allá**, con `cddr`: `(cons (cadr l) (cada-dos (cddr l)))`.
Hay dos casos base: la lista vacía, y la de un solo elemento, que no tiene segundo. La pregunta
`(or (null? l) (null? (cdr l)))` ordena los dos: primero la vacía, porque `(cdr '())` sería un error.

El auxiliar es interno a `operandos-pares`: nadie más lo usa, y no hay que pasarle nada que el
procedimiento externo ya tenga.

::: solucion 1-8-42
:::

## Ejercicio 1-8-43 — Torres de Hanoi {#ejercicio-1-8-43}

**Llamadas.** Con un disco, un solo movimiento: `(hanoi 1 'a 'c 'b)` es `((a . c))`. Con dos, de `a`
a `c` con `b` auxiliar: el chico va a `b`, el grande a `c`, y el chico se pasa a `c`:
`((a . b) (a . c) (b . c))`.

**Estructura.** Mover `n` discos es: mover los `n - 1` de arriba a la varilla auxiliar, mover el más
grande al destino, y mover los `n - 1` desde el auxiliar al destino. Se acepta que se sabe mover
`n - 1` discos entre dos varillas cualesquiera, y la lista de movimientos es la unión de tres
listas: la primera mitad, el movimiento del grande, y la segunda mitad. Con `n` igual a 0, no hay
movimientos.

El **orden de las varillas** cambia en cada llamada: la primera mitad es `(hanoi (- n 1) origen
auxiliar destino)`, con el destino y el auxiliar intercambiados. La cantidad de movimientos es
`2^n − 1`: `(length (hanoi 8 'a 'c 'b))` es 255. Se devuelve la lista, en lugar de imprimir cada
movimiento: la Parte I no tiene efectos.

::: solucion 1-8-43
:::

## Ejercicio 1-8-44 — Los números de 1 a n {#ejercicio-1-8-44}

**A. Con el tope como parámetro.** `(desde-hasta 5 4)` es `(4 5)`. El tope, 5, **no cambia** en la
llamada recursiva: se pasa igual en cada vuelta. Lo que cambia es el número, que sube de a uno; el
caso base es pasarse del tope, y la lista es vacía.

**B. Con el tope libre.** `numeros-hasta` mete el auxiliar `desde` adentro: ya no recibe el tope, que
es el `n` del procedimiento externo, una variable libre (sección 1.7). El auxiliar queda con el
único parámetro que cambia, y el cuerpo termina con la llamada `(desde 1)`.

**Cuál se prefiere.** Cuando un parámetro no cambia en las llamadas, la versión interna es más
corta y no lo repite. Es la misma observación de la raíz cuadrada de Newton, con `x`.

::: solucion 1-8-44
:::

## Ejercicio 1-8-45 — El cuadrado desde la mitad {#ejercicio-1-8-45}

**Por qué valen las dos reglas.** Si `n` es par, `n = 2m`, y `n² = 4m²`: el cuadrado de la mitad,
por 4. Si `n` es impar, `n² = (n − 1)² + 2n − 1`: por ejemplo, `7² = 6² + 13 = 36 + 13 = 49`.

**Los huecos.** En la rama par, el cuadrado de `(quotient n 2)`. En la impar, el cuadrado de
`(- n 1)`, y se suma `(- (* 2 n) 1)`. El caso base es 0, que devuelve 0 sin llamar a nadie.

**Termina** porque el argumento es siempre menor que `n`: la mitad en el caso par, y `n − 1` en el
impar, que a su vez es par y, en la llamada siguiente, se reduce a la mitad. Una potencia de 2,
como 64, llega a 0 en 7 pasos, no en 64: la mitad reduce los pasos a algo proporcional al número de
cifras binarias, no al número.

::: solucion 1-8-45
:::

## Ejercicio 1-8-46 — Contar cifras {#ejercicio-1-8-46}

**El molde.** Los tres recorren las cifras como en 1-8-06: se mira la **última** con `remainder` y
se sigue con el número sin ella, `quotient`. La diferencia con `cantidad-de-cifras` es que el caso base
(un número de una cifra) ya tiene una cifra para mirar: no devuelve un valor fijo.

**A. Una cifra dada.** `(cuantas-veces-la-cifra 7 7177)` es 3. La última cifra suma 1 si es `c`, 0
si no, y a eso se suma el resultado de las cifras restantes. En el caso base, el número de una cifra
vale 1 si es `c`, y 0 si no. **El 0 es un caso aparte:** `(cuantas-veces-la-cifra 0 0)` es 1, porque
el 0 tiene una cifra, que es 0. Si el caso base fuera `(= n 0)`, daría 0.

**B. Cuántas impares.** Lo mismo con `odd?` en lugar de la igualdad con `c`: `(cuantas-impares 12345)`
es 3, y `(cuantas-impares 0)` es 0.

**C. La suma.** La última cifra más la suma de las demás. El caso base, un número de una cifra, es
esa cifra. `(suma-de-cifras 4721)` es 1 + 2 + 7 + 4 = 14.

::: solucion 1-8-46
:::

## Ejercicio 1-8-47 — El exponente de un factor {#ejercicio-1-8-47}

**A. Potencias de 2.** `(exponente-de-2 40)` es 3: 40 = 8 · 5. Si `m` es impar, el exponente es 0: no
se puede dividir por 2. Si es par, es 1 más el exponente de `m/2`. El caso base es el impar. Con
`m` igual a 0, que es par siempre, no termina: el enunciado pide un entero positivo.

**B. Otra base.** El mismo molde, con `(remainder m b)` en lugar de la pregunta por la paridad, y
`(quotient m b)` en lugar de la mitad: `(exponente-de-factor 3 54)` es 3, porque 54 = 27 · 2 y 27 =
3³. Si `b` no divide a `m`, el exponente es 0. Es el mayor `k` tal que `b^k` divide a `m`. Con `b`
igual a 1, divide siempre y no termina: el enunciado pide `b` mayor que 1.

**Una aplicación.** El exponente de cada primo en la descomposición de un número es el que da esta
función con ese primo; `factores`, del ejercicio 1-8-25, lo hace repitiendo el primo en la lista.

::: solucion 1-8-47
:::

## Ejercicio 1-8-48 — Una suma de sumas {#ejercicio-1-8-48}

**A. Una pila.** `(latas-de-la-pila 3)` es 3 + 2 + 1, es decir 6. La pila de `k` filas es la fila de
abajo, `k` latas, más la pila de `k − 1` filas que queda encima: el resultado de la llamada
recursiva. El caso base es la pila sin filas, que tiene 0 latas.

**B. Todas las pilas.** `(latas-en-las-primeras 3)` es 1 + 3 + 6, es decir 10. Se trata igual: el total
de las `n` pilas es la pila de `n` filas más el total de las `n − 1` pilas anteriores, que es la
llamada recursiva. Cada vuelta de B llama a una recursión completa, la de A: una recursión que usa
otra. El caso base es 0 pilas, que son 0 latas.

**Una comprobación.** El resultado de B para `n` es `n(n + 1)(n + 2)/6`: para 4 da 4 · 5 · 6 / 6 = 20, el
mismo valor que `(latas-en-las-primeras 4)`.

::: solucion 1-8-48
:::

## Ejercicio 1-8-49 — La lista sin sus primeros n {#ejercicio-1-8-49}

**Dos argumentos que se achican.** `(sin-los-primeros 2 '(a b c d))` es `(c d)`. Cada llamada
recursiva descarta un elemento con `cdr` y baja `n` en uno: es la primera recursión de este
capítulo con dos argumentos que cambian a la vez.

**Dos casos base.** Si `n` es 0 no hay nada que descartar y el resultado es la lista tal como está. Si
la lista es vacía no hay más elementos que descartar, aunque a `n` le queden vueltas; el resultado
es `'()`, y por eso `(sin-los-primeros 5 '(a b c))` da `()`. Sin esta segunda pregunta, `(cdr '())`
daría error. `list-tail` de R5RS, en cambio, falla si `n` supera el largo: la prueba comparativa
usa un `n` que alcanza.

::: solucion 1-8-49
:::
