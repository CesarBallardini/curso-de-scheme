---
search: false
---

# Soluciones de la sección 5.5

Soluciones de los ejercicios de la sección «[5.5 Componer y construir](./seccion-5-5.md)» del
[capítulo 5](./index.md): los dos ★ del texto y los de su [práctica](./practica-5-5.md), en el
orden de la práctica.

## Ejercicio 5-5-01 — encadenada, mapeo-encadenado y filtro-de-todos {#ejercicio-5-5-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((encadenada (list cdr car)) '(1 2 3))` | `2`: primero `cdr`, después `car` |
| `((encadenada (list car cdr)) '((1 2) 3))` | `(2)`: primero `car`, después `cdr` |
| `((encadenada '()) 'colcha)` | `colcha` |
| `(mapeo-encadenado (list sucesor doble) '(1 2 3))` | `(4 6 8)` |
| `((filtro-de-todos (list odd? (mayor-que 2))) '(4 1 3 7 6 5))` | `(3 7 5)` |
| `((filtro-de-todos '()) '(c a b))` | `(c a b)` |

`sucesor`, `doble` y `mayor-que` son las de las secciones 5.1 y 5.3; las pruebas escriben las mismas
cuentas con una `lambda`.

**A.** `encadenada` recibe una lista y devuelve una función: los casos salen de la forma de la lista.

- **La vacía.** Sin funciones no hay nada que aplicar, y el argumento sale como entró: la función es
  `(lambda (x) x)`, la identidad. Es lo único que hace funcionar el caso de una sola función, igual
  que `(todos? p '())` daba `#t` en la sección 5.4.
- **Una lista con primera función `f` y resto `fs`.** Se aplica primero `f`, y al resultado, la cadena
  del resto, que es `(encadenada fs)`: una función, por la llamada recursiva. «Primero `f`, después la
  cadena» es una composición, y en `componer` la que se aplica primero va a la **derecha**:
  `(componer (encadenada (cdr fs)) (car fs))`.

La versión que falla es la que escribe la composición en el orden en que se lee la lista:

```scheme
(define (componer f g)
  (lambda (x) (f (g x))))

(define (encadenada-al-reves fs)
  (if (null? fs)
      (lambda (x) x)
      (componer (car fs) (encadenada-al-reves (cdr fs)))))

((encadenada-al-reves (list cdr car)) '(1 2 3))
```

Da error: aplica primero `car`, que da 1, y después `cdr` a 1. Con funciones de números el error no
salta a la vista, porque la cuenta da un número igual: `(encadenada-al-reves (list sucesor doble))`
aplicada a 1 da 3 en lugar de 4. Por eso las pruebas usan funciones cuyo orden cambia el resultado.

**B.** Con la cadena hecha, `mapeo-encadenado` es una línea: `map` aplica la cadena a cada elemento.

**C.** `filtro-de-todos` recibe los predicados y devuelve una función de la lista: la `lambda` de
afuera espera la lista. Un elemento `x` queda si **todos** los predicados de `ps` dan verdadero en
`x`. Es `todos?` de la sección 5.4, pero recorriendo los predicados, no los elementos: la pregunta que
se le hace a cada predicado `p` es `(p x)`, y esa pregunta es `(lambda (p) (p x))`. Se lee al revés de
lo habitual: el predicado es el dato, y `x` está fijo.

::: solucion 5-5-01
:::

`todos?` deja de mirar en el primer predicado que falla, y eso es lo que pide el enunciado: en la
prueba «dos filtros a la vez», `string?` va antes que `string-length`, y el 7 no llega a
`string-length`. Una versión que pregunta a todos los predicados, por ejemplo filtrando los que
fallan y viendo si no queda ninguno, da error en esa prueba.

**Ambigüedades del enunciado.** La cátedra no dice qué pasa con la lista de funciones vacía. Lo más
natural es que no cambie nada: `mapeo-encadenado` devuelve la lista como estaba, y `filtro-de-todos`
deja todos los elementos, porque todos cumplen todos los predicados de una lista vacía, como en
`todos?`. La cátedra tampoco dice en qué orden se prueban los predicados; aquí se fija, para poder
poner primero los que protegen a los siguientes.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `mapeo-encadenado` se llama a sí
misma. Eso se revisa leyendo.

**Otras soluciones.** Un filtro por cada predicado, encadenados con la `encadenada` de la parte A: el
segundo filtra lo que dejó el primero. `(lambda (l) (filtrar p l))` es el `filtro-de` del ejercicio
5-3-06, y la cadena de los filtros es el filtro de todos. Que los dos caminos den lo mismo es una
ley: filtrar con `p` y después con `q` es filtrar con «`p` y `q`».

::: solucion 5-5-01 filtros-encadenados
:::

Y la versión sin `componer`: la cadena aplica las funciones con un `let` con nombre que lleva el valor
de función en función, y el filtro pregunta con una recursión sobre los predicados.

::: solucion 5-5-01 de-primer-orden
:::

**Referencias.** `componer` es del ejemplo 5-5-componer; `filtrar` y `todos?`, de la sección 5.4;
`filtro-de`, del ejercicio 5-3-06; `prueba-conjunta`, del ejercicio 5-4-16, junta pruebas como
`filtro-de-todos` junta predicados. La sección 5.6 escribe `encadenada` sin recursión, con un
plegado (ejercicio 5-6-10).

## Ejercicio 5-5-02 — La tabla de verdad de n variables {#ejercicio-5-5-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(asignaciones 0)` | `(())` |
| `(asignaciones 1)` | `((#t) (#f))` |
| `(asignaciones 2)` | `((#t #t) (#t #f) (#f #t) (#f #f))` |
| `(tabla-de-verdad 1 no)` | `((#t #f) (#f #t))` |
| `(tabla-de-verdad 2 o)` | `((#t #t #t) (#t #f #t) (#f #t #t) (#f #f #f))` |
| `(tautologia? 1 (lambda (a) (o a (no a))))` | `#t` |

**A.** `asignaciones` es una recursión sobre `n`.

- **Con 0 variables** hay una sola asignación, la vacía: la lista `(())`, con un elemento. No es
  `()`, que no tendría ninguno: es el mismo cuidado que en `arboles-de` de la sección 5.4, donde con
  0 nodos había un árbol, el vacío.
- **Con `n` variables**, se toman las asignaciones de `n − 1`. Cada una da dos: con `#t` adelante y
  con `#f` adelante. Con `n` igual a 2, las de 1 son `((#t) (#f))`; con `#t` adelante dan
  `((#t #t) (#t #f))`, con `#f` adelante, `((#f #t) (#f #f))`, y juntas son las cuatro filas.

«Poner `#t` adelante de cada una» es un `map` de una `lambda` que ve el valor; las dos mitades se
juntan con `append`, primero la de `#t`. La llamada recursiva va en un `let`, para hacerla una sola
vez.

**B.** Cada fila de la tabla es la asignación seguida del valor de `f` en ella. La asignación es una
lista, y `f` espera `n` argumentos sueltos: `apply`, de la sección 1.5, hace ese paso.
`(apply f '(#t #f))` es `(f #t #f)`. La fila es `(append fila (list (apply f fila)))`, y la tabla,
un `map` de eso sobre las asignaciones.

**C.** Una tautología es verdadera en todas las asignaciones: `todos?` con la pregunta
`(lambda (fila) (apply f fila))`.

::: solucion 5-5-02
:::

Con 3 variables hay 8 filas, y con 5, 32: la cantidad se duplica con cada variable, $2^n$. Por eso
el ejercicio no puede probar con 30 variables.

**Ambigüedades del enunciado.** L-99 da la fórmula como una expresión con variables, como la sección
4.6, y la tabla se imprime. Aquí la fórmula es una función, como en la sección 2.5, y la tabla es un
valor. El orden de las filas se fija con `#t` primero, como en la sección 2.5.

**Lo que Verificar no ve.** La parte B pide no usar recursión. Las pruebas comparan valores: eso se
revisa leyendo. `asignaciones` sí es recursiva.

**Otras soluciones.** La tabla misma se puede generar por recursión sobre `n`, sin pasar por
`asignaciones`. Las filas que empiezan con `#t` son la tabla de la fórmula con la primera variable
fija en `#t`, que es una fórmula de `n − 1` variables, con `#t` delante de cada fila; igual con `#f`.
Fijar el primer argumento es la sección izquierda de la 5.3, aquí con una cantidad cualquiera de
argumentos: `(lambda resto (apply f v resto))`. Con 0 variables, la tabla es una sola fila con el
valor de `(f)`. Y las asignaciones salen de la tabla de una fórmula que siempre da `#t`, sacando la
última columna.

::: solucion 5-5-02 fijando-la-primera
:::

**Referencias.** La tabla de dos variables es la del ejemplo 2-5-por-enumeracion; la de una fórmula
guardada como dato, la del ejemplo 4-6-tabla-de-verdad. Generar todos los candidatos, como aquí las
asignaciones, es la idea de «generar y filtrar» de la sección 5.4: una fórmula es **satisfacible** si
alguna asignación la hace verdadera, y eso es `alguno?` sobre las asignaciones.

## Ejercicio 5-5-03 — La construcción y sus parientes {#ejercicio-5-5-03}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((construccion abs - (lambda (x) (* x x))) -3)` | `(3 3 9)` |
| `((construccion car cdr length) '(a b))` | `(a (b) 2)` |
| `((construccion) 5)` | `()`: sin funciones, ningún resultado |
| `(valores-en (list abs - (lambda (x) (* 2 x))) -5)` | `(5 5 -10)` |
| `(suma-de-valores-en (list abs - (lambda (x) (* 2 x))) -5)` | `0`: 5 + 5 − 10 |
| `(valores-por-elemento (list abs -) '(-1 2))` | `((1 1) (2 -2))` |

**B, primero: el `map` al revés.** `map` aplica **una** función a muchos valores; aquí hay muchas
funciones y **un** valor. Las dos cosas se escriben con el mismo `map`: lo que cambia es qué recorre
la lista. En `(map f l)`, la lista trae los argumentos; en `valores-en`, la lista trae las funciones,
y la `lambda` que se le pasa a `map` recibe una función y la aplica al valor fijo:

```scheme sin-ejecutar
(define (valores-en fs x)
  (map (lambda (f) (f x)) fs))
```

`(f x)` aplica la función que llegó en la lista, como cualquier otra: es lo que hacía el ejemplo
[5-5-construccion](./seccion-5-5.md) con `(map (lambda (f) (f 9)) …)`. La guía de la cátedra de la
UTN llama a esta función `pam`, `map` escrito al revés; aquí se nombra por lo que devuelve: los
valores de las funciones en `x`.

**A. La construcción es `valores-en` sin el valor.** `construccion` recibe las funciones, pero
todavía no el argumento: devuelve una función que lo espera. El cuerpo de esa función es el de
`valores-en`. Lo único nuevo es el punto en `(construccion . fs)`, de la sección 1.5: junta en la
lista `fs` todos los argumentos, sean cuantos sean, incluso ninguno.

Una versión intermedia que olvida la `lambda` aplica las funciones a nada:

```scheme sin-ejecutar
(define (construccion . fs)
  (map (lambda (f) (f x)) fs))
```

Da un error en cuanto se la llama: `x` no está definida, porque no es un parámetro de
`construccion`. El argumento llega después, cuando se aplica la función devuelta, y por eso tiene que
ser el parámetro de una `lambda`.

**C. Sumar.** La suma de una lista de números es `apply +`, como `suma` en el ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md). Con la lista vacía, `(+)` da 0.

**D. Una lista por elemento.** Para cada elemento, sus valores: un `map` sobre `l` cuya función es
`valores-en` con las funciones fijas. El resultado es una tabla, con una fila por elemento y una
columna por función, como la tabla de cubos del ejemplo [5-5-construccion](./seccion-5-5.md).

::: solucion 5-5-03
:::

**Una ambigüedad.** «Aplicar todas las funciones a cada elemento», como dice la guía de la cátedra,
admite dos tablas: una lista por elemento, `((1 1) (2 -2))`, o una por función, `((1 2) (1 -2))`.
El enunciado fija la primera. La otra es la traspuesta, y se arma con un `map` por función:
`(map (lambda (f) (map f l)) fs)`. El ejercicio 5-5-07 vuelve sobre las dos tablas.

**¿Y si los resultados son de tipos distintos?** En Scheme no hay problema:
`(valores-en (list string-length string->symbol string->list) "pan")` da `(3 pan (#\p #\a #\n))`,
una lista con un número, un símbolo y una lista. La suma, en cambio, sí falla: `(+ 3 'pan)` es un
error, y lo dice la prueba de C. En Haskell la primera llamada ni siquiera se escribe: una lista
tiene todos sus elementos del mismo tipo, y `[length, show]` no es una lista válida, porque una
función da números y la otra cadenas. El compilador lo rechaza antes de correr el programa. Es la
pregunta de la guía de la UTN, «¿por qué falla si mezclo tipos?», y el recuadro Haskell de la
sección la desarrolla.

**Lo que Verificar no ve.** Que ninguna función se llame a sí misma: las pruebas comparan valores, y
las versiones recursivas de abajo dan los mismos.

**Otras soluciones.** Las tres últimas, a partir de `construccion`. `apply` le pasa las funciones
de la lista como argumentos sueltos: `(apply construccion fs)` es la construcción de esas funciones,
y `valores-en` es esa construcción aplicada a `x`. `valores-por-elemento` queda como un `map` de la
construcción, sin `lambda`:

::: solucion 5-5-03 con-construccion
:::

Las cuatro, de primer orden: una recursión sobre la lista de funciones (`valores-en` y la suma) o
sobre la de elementos (`valores-por-elemento`). `construccion` no necesita su propia recursión: usa
`valores-en`.

::: solucion 5-5-03 de-primer-orden
:::

**Referencias.** La construcción es la del ejemplo [5-5-construccion](./seccion-5-5.md), y la
solución 5-2-13 remitía aquí para aplicar una lista de funciones a un valor. Sumar los resultados
con un plegado en lugar de `apply +` es de la sección 5.6.

## Ejercicio 5-5-04 — componer, a mano {#ejercicio-5-5-04}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `((componer abs -) 4)` | `4` | `(- 4)` es -4, y `(abs -4)` es 4 |
| `((componer car cdr) '(sol luna mar))` | `luna` | el `cdr` es `(luna mar)`, y su `car`, `luna` |
| `(sin-los-dos-primeros '(a b c d))` | `(c d)` | dos veces `cdr` |
| `(tercero '(a b c d))` | `c` | el `car` de `(c d)` |
| `((autocompuesta abs) -5)` | `5` | `(abs (abs -5))` |

**A. Lo que devuelve es una función.** `componer` no calcula ningún valor: recibe `f` y `g` y
devuelve una función nueva. Esa función recibe un argumento, `x`, y hace dos pasos: primero `(g x)`,
y con lo que dio, `(f (g x))`. Escrita así, la `lambda` es el resultado:

```scheme sin-ejecutar
(define (componer f g)
  (lambda (x) (f (g x))))
```

Se lee «`f` después de `g`»: la de la derecha se aplica primero, como en matemática, donde
$(f \circ g)(x) = f(g(x))$. Una versión que falla las aplica al revés, `(lambda (x) (g (f x)))`: con
`abs` y `-` da lo mismo por casualidad, pero la prueba «la de la derecha va primero» lo descubre: da
21 donde se esperaba 30.

```scheme
(define (componer-al-reves f g)
  (lambda (x) (g (f x))))

((componer-al-reves (lambda (x) (* x 10)) (lambda (x) (+ x 1))) 2)   ; ⇒ 21
```

Otra versión que falla olvida la `lambda` y escribe `(define (componer f g x) (f (g x)))`: es la
aplicación de la composición a un valor, no la composición. Recibe tres argumentos, y
`(componer car cdr)` es un error de cantidad de argumentos.

**B. Sin nombrar la lista.** `sin-los-dos-primeros` aplica `cdr` y, al resultado, otra vez `cdr`:
es `(componer cdr cdr)`. `tercero` aplica `car` a lo que da `sin-los-dos-primeros`: es
`(componer car sin-los-dos-primeros)`. Como `componer` ya devuelve la función, alcanza con un
`define` sin paréntesis alrededor del nombre: la función se define sin escribir su parámetro. La
sustitución de una aplicación muestra que da lo mismo que `caddr`:

```scheme sin-ejecutar
(tercero '(a b c d))
((lambda (x) (car (sin-los-dos-primeros x))) '(a b c d))
(car (sin-los-dos-primeros '(a b c d)))
(car ((lambda (x) (cdr (cdr x))) '(a b c d)))
(car (cdr (cdr '(a b c d))))
(car '(c d))
c
```

**C. Una función compuesta consigo misma.** Las dos funciones de `componer` pueden ser la misma:
`(componer f f)` aplica `f` y, al resultado, otra vez `f`. Es la función `dos-veces` del ejemplo
[5-1-dos-veces](./seccion-5-1.md), escrita ahora con `componer`. Como `autocompuesta` recibe una
función y devuelve otra, también se puede aplicar a sí misma: `(autocompuesta autocompuesta)`
compone `autocompuesta` consigo misma, y aplicada a una función `g` da $g \circ g \circ g \circ g$,
cuatro veces, como `cuatro-veces` en el ejemplo 5-1-dos-veces.

::: solucion 5-5-04
:::

**La tabla.** Dos ideas deciden casi todas las filas:

- **El orden.** En `(componer f g)`, primero `g`. Por eso `(componer sucesor cuadrado)` y
  `(componer cuadrado sucesor)` dan 10 y 16 con el 3, y `(componer cdr car)` falla con `(a b c)`:
  primero `car`, que da un símbolo, y el `cdr` de un símbolo es un error.
- **Cuándo se aplica.** `componer` solo arma la `lambda`; no mira sus argumentos. `(componer 3 4)`
  da un procedimiento sin quejarse, y el error aparece cuando se lo aplica: `(4 5)` intenta aplicar
  un número. Pasa lo mismo con `(componer length sucesor)`: el error es de la aplicación a `(x y)`.

La última fila es del parcial de 6.001 de 2002: un parámetro puede llamarse `+`. Dentro de esa
`lambda`, `+` es lo que se recibió, el procedimiento `-`, y `(+ 10 4)` resta. Los nombres de las
primitivas no son palabras reservadas.

**Ambigüedades.** **C** no dice qué pasa si `f` no devuelve algo que ella misma pueda recibir:
`(autocompuesta length)` es un procedimiento, pero aplicado a una lista da un error, porque el
segundo `length` recibe un número. La firma `(a -> a) -> (a -> a)` lo dice: la función tiene que
devolver un valor del mismo tipo que recibe.

**Lo que Verificar no ve.** Que **B** use `componer` y no nombre la lista: las pruebas comparan
valores, y una versión con `(lambda (l) (cdr (cdr l)))` también pasa.

**Otras soluciones.** Primero, cada función con su dato nombrado, la versión de primer orden; ahí
`autocompuesta` queda igual a `dos-veces`:

::: solucion 5-5-04 nombrando-los-datos
:::

`tercero` con dos `componer` anidados, sin pasar por `sin-los-dos-primeros`. Como la composición es
asociativa, `(componer (componer car cdr) cdr)` y `(componer car (componer cdr cdr))` dan la misma
función:

::: solucion 5-5-04 tres-funciones
:::

**Referencias.** `componer`, la asociatividad y `segundo` están en el ejemplo
[5-5-componer](./seccion-5-5.md); `sin-los-dos-primeros` y `tercero`, de primer orden, en el
ejercicio 3-1-02. El ejercicio 5-5-21 escribe con `componer` todas las combinaciones de `car` y
`cdr`, y el 5-5-13 vuelve sobre `dos-veces`. La sección 5.8 generaliza `autocompuesta`: `repetida`
aplica una función `n` veces.

## Ejercicio 5-5-05 — Por composición y aplicación parcial {#ejercicio-5-5-05}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `((multiplo-de 3) 12)` | `#t` | `(remainder 12 3)` es 0 |
| `(bisiesto? 1900)` | `#f` | múltiplo de 100 y no de 400 |
| `((sumado-al-cuadrado 3) 4)` | `19` | $3 + 4^2$ |
| `(costo-de-estacionamiento 61)` | `1800` | 61/60 de hora, se cobran 2 horas |
| `(cuota-por-persona 5)` | `4800` | 15 porciones, 2 pizzas, 24000 entre 5 |
| `(segundo-seguro '(a))` | `#f` | `(a)` no tiene segundo |

**Primero, con el dato nombrado.** Cada función se escribe primero como en los capítulos
anteriores, con su parámetro: `(define (persona-mayor? persona) (>= (cdr persona) 18))`. Después se
lee de adentro hacia afuera qué se le hace al dato: primero `cdr`, y al resultado, «comparar con 18».
Esa lectura es la composición: `(componer (seccion-derecha >= 18) cdr)`. La de la derecha es la
primera que se aplica.

**A. Un predicado fabricado.** «`a` es múltiplo de `b`» es «el resto de dividir `a` por `b` es
cero»: primero `(remainder a b)`, con `b` fijo como **segundo** argumento (una sección derecha), y
después `zero?`. `bisiesto?` necesita `or` y `and`, que son formas especiales: no son funciones, no
se pueden pasar a `componer`, y por eso el año se nombra. Lo que sí es una composición es «no es
múltiplo de 100»: `(componer not (multiplo-de 100))`. El ejercicio 5-5-08 llama a eso el complemento
de un predicado.

**B y C. Leer la cadena de derecha a izquierda.**

- `inversa-de-la-raiz`: primero `sqrt`, después «1 dividido por»: la sección **izquierda** de `/`
  con el 1, porque el 1 es el dividendo. Con `(seccion-derecha / 1)` se dividiría por 1 y daría la
  raíz misma: es la versión que falla de esta parte.
- `sumado-al-cuadrado`: primero `cuadrado`, después «sumarle `m`». Es una fábrica: devuelve una
  función distinta para cada `m`, y las pruebas guardan dos a la vez.
- `potencia-par?`: con `n` fijo, primero «`n` elevado a», después `even?`. `m` queda como dato de la
  composición, que se aplica enseguida.
- `costo-de-estacionamiento`: minutos, horas con fracción (`(seccion-derecha / 60)`), horas enteras
  hacia arriba (`ceiling`), pesos (`(seccion-izquierda * 900)`). Tres pasos, dos `componer`
  anidados. Con racionales exactos, `(/ 61 60)` es `61/60` y `ceiling` da el entero exacto 2.

```scheme
(define (componer f g)
  (lambda (x) (f (g x))))

(define (seccion-izquierda op x)
  (lambda (y) (op x y)))

(define (seccion-derecha op y)
  (lambda (x) (op x y)))

((componer ceiling (seccion-derecha / 60)) 61)   ; ⇒ 2
((componer ceiling (seccion-derecha / 60)) 60)   ; ⇒ 1
((componer ceiling (seccion-derecha / 60)) 0)    ; ⇒ 0
```

`paso-de-collatz` muestra otra cosa: el `if` no tiene por qué elegir un **valor**, puede elegir una
**función**, y la función elegida se aplica a `n`. Para un impar, la elegida es «triple más uno», la
composición de dos secciones. `par-siguiente` aplica el mismo paso a las dos componentes: el par es
el dato de dos composiciones, `paso-de-collatz` después de `car` y después de `cdr`. Como el par se
usa dos veces, se nombra.

**D. Contar pizzas.** `pizzas-necesarias` es otra cadena de tres pasos: porciones (`* 3`), pizzas
con fracción (`/ 8`) y pizzas enteras (`ceiling`). En `cuota-por-persona` la cantidad de personas
aparece **dos veces**, para contar las pizzas y para repartir: una composición recibe su dato una
sola vez, así que la cantidad se nombra. `alguno-de-tres?` es de orden superior, pero no de
composición: el predicado se aplica a tres valores y `or` devuelve la primera respuesta que no es
`#f`, como `alguno?` de la sección 5.4.

**E. Tres promesas de la sección 5.3.**

- `escalada`, del ejercicio 5-3-03, aplica primero `f` y después multiplica por el factor: es
  `(componer (seccion-izquierda * factor) f)`, como anunció su solución.
- Los conversores del ejercicio 5-3-10 se componen: de millas a kilómetros, `(conversor 201168/125
  0)`, y de kilómetros a metros, `(conversor 1000 0)`. El orden importa: primero el de millas a
  kilómetros, que es el de la derecha. Una milla da exactamente 1609344 metros.
- Una versión segura, del ejercicio 5-3-09, es una función de un argumento como cualquier otra, y se
  compone. `segundo-seguro` aplica el `cdr` seguro y, al resultado, el `car` seguro. Si la lista no
  tiene `cdr`, el primero da `#f`, y como `#f` no es un par, el segundo también da `#f`: el `#f` pasa
  por la cadena sin causar un error.

::: solucion 5-5-05
:::

**La tabla.** Las dos últimas filas son las `lambda` del ejercicio 5-3-17 que no eran secciones
porque «la variable está dentro de otra llamada». En `(lambda (x) (* 2 (+ x 1)))`, `x` pasa primero
por `(+ x 1)` y el resultado, por `(* 2 …)`: dos secciones, una después de la otra. Es la composición
que esa solución anunció.

**La conversión η.** `(define cuadruple (componer doble doble))` y
`(define (cuadruple x) ((componer doble doble) x))` definen la misma función: la segunda recibe `x`
solo para pasárselo a la primera. En el cálculo lambda, quitar ese paso se llama conversión η:
$\lambda x.(M\ x)$ es $M$ cuando $x$ no aparece libre en $M$. El capítulo 6 la presenta con las demás
reglas del cálculo lambda.

**Ambigüedades.** «900 por hora o fracción» se lee como cada hora empezada se cobra entera; con 0
minutos no se paga nada, porque `(ceiling 0)` es 0. En **D**, `cuota-por-persona` puede dar un
racional, `36000/7` para siete personas: el enunciado no pide redondear.

**Lo que Verificar no ve.** Que las funciones estén escritas con `componer` y sin nombrar el dato:
las pruebas comparan valores, y la versión con los datos nombrados de abajo también las pasa. En la
tabla tampoco ve que la respuesta no use `lambda`: compara el valor, y `28` escrito a mano también
da ✓.

::: haskell
```haskell
esMultiploDe :: Int -> Int -> Bool
esMultiploDe b = (== 0) . (`mod` b)

esMayor :: (String, Int) -> Bool
esMayor = (>= 18) . snd

inversaRaiz :: Double -> Double
inversaRaiz = (1 /) . sqrt
```

En Haskell la composición es el operador `(.)`, y las secciones se escriben con paréntesis:
`(>= 18)` fija el segundo argumento y `(1 /)`, el primero. Una función definida así, sin nombrar su
argumento, se dice escrita «sin puntos» (*point-free*).
:::

**Otras soluciones.** Cada función con su dato nombrado, sin `componer`: la versión de primer orden.
Hacen lo mismo; la de la composición dice **qué pasos** se aplican y en qué orden, y la de primer
orden dice **qué se hace con el dato**.

::: solucion 5-5-05 nombrando-los-datos
:::

**Referencias.** La composición y las tuberías están en el ejemplo [5-5-componer](./seccion-5-5.md),
y las secciones, en [5-3-secciones](./seccion-5-3.md). `multiplo?` es del ejercicio 1-6-01;
`bisiesto?`, del 2-5-05; el paso de Collatz, del 2-6-22; `escalada`, del 5-3-03; `version-segura`,
del 5-3-09; `conversor`, del 5-3-10; y las `lambda` de la tabla, del 5-3-17. `voltear` y `componer`
a mano, que también pide la guía de Mumuki, son los ejercicios 5-3-04 y 5-5-04.

## Ejercicio 5-5-06 — Tuberías sin recursión {#ejercicio-5-5-06}

**Ejemplos primero.** Con los datos del bloque:

| Llamada | Valor |
|---|---|
| `(entre-0-y-99 '(5 -3 120 99 0 100))` | `(5 99 0)` |
| `(raices-de-no-negativos '(-4 2 -9 3))` | `(1.4142135623730951 1.7320508075688772)` |
| `(primer-no-blanco "  hola")` | `#\h` |
| `(actual? (car plantel))` | `#t`: Paz no está en `bajas` |
| `(map empleado-nombre (actuales-con-tarifa-alta plantel))` | `("Ana" "Diego")` |
| `(producto-interno '(1 2 3) '(4 5 6))` | 32, que es 4 + 10 + 18 |

**Primero, nombrando los datos.** Cada función es una consulta de la sección 5.4: un filtro con su
pregunta, y a veces un `map` o un `car` después. Escrita con un parámetro, la pregunta es una
`lambda` y la consulta se lee de adentro hacia afuera:

```scheme sin-ejecutar
(define (raices-de-no-negativos l)
  (map sqrt (filtrar (lambda (x) (>= x 0)) l)))
```

Las seis están completas, así, en la alternativa `con-parametro`:

::: solucion 5-5-06 con-parametro
:::

**Después, sin nombrar los datos.** En `(map sqrt (filtrar … l))` la lista `l` pasa primero por el
filtro y después por el `map`: es una tubería, y cada etapa es una función de la lista. El filtro
con su pregunta fija es `(seccion-izquierda filtrar pregunta)`; el `map` con `sqrt` fijo,
`(seccion-izquierda map sqrt)`; y la pregunta misma, «es mayor o igual que 0», es la sección
`(seccion-derecha >= 0)`, porque el 0 va a la derecha de `x`. `componer` pone las etapas en fila,
y se lee de derecha a izquierda: la de la derecha se aplica primero.

```scheme sin-ejecutar
(define raices-de-no-negativos
  (componer (seccion-izquierda map sqrt)
            (seccion-izquierda filtrar (seccion-derecha >= 0))))
```

Así se reemplaza una aplicación, paso a paso:

```text
(raices-de-no-negativos '(-4 2))
= ((seccion-izquierda map sqrt) ((seccion-izquierda filtrar (seccion-derecha >= 0)) '(-4 2)))
= ((seccion-izquierda map sqrt) (filtrar (seccion-derecha >= 0) '(-4 2)))
= ((seccion-izquierda map sqrt) '(2))
= (map sqrt '(2))
= (1.4142135623730951)
```

- **A. Dos condiciones, dos filtros.** «Entre 0 y 99» son dos preguntas, y `and` no se puede pasar
  como argumento: es una forma especial, no un procedimiento. Sin `lambda`, cada condición es su
  propio filtro, y los dos van en fila: el de la derecha quita los negativos, y el de la izquierda,
  de lo que queda, los mayores que 99. Lo que pasa los dos filtros cumple las dos condiciones.
- **C. El primero es `car`.** La tubería tiene tres etapas: `string->list`, el filtro de los que no
  son blancos y `car`. La pregunta «no es un blanco» es otra composición, `not` después de
  `char-whitespace?`: `(componer not char-whitespace?)`. Es lo que el ejercicio 5-5-08 llama el
  complemento de un predicado.
- **D. Tres funciones en fila dentro de la pregunta.** `actual?` toma el apellido, lo busca en
  `bajas` con `member`, que se queda esperando el primer argumento, `(seccion-derecha member bajas)`,
  y niega la respuesta. `member` devuelve una cola o `#f`, y `not` lo vuelve booleano. La tarifa alta
  es otra composición, `(componer (seccion-derecha > 100) empleado-tarifa)`, y las dos condiciones
  vuelven a ser dos filtros en fila, como en **A**.

**Una versión que falla.** Si en **C** las etapas van en el orden de lectura de izquierda a
derecha, como en una receta, `car` se aplica antes que el filtro:

```scheme sin-ejecutar
(define primer-no-blanco
  (componer (seccion-izquierda filtrar (componer not char-whitespace?))
            (componer car string->list)))
```

`(primer-no-blanco "  hola")` toma el primer carácter, `#\space`, y se lo pasa a `filtrar`, que
espera una lista: da un error. En una tubería escrita con `componer`, la primera etapa es la de más
a la derecha.

::: solucion 5-5-06
:::

**E y F. Dos argumentos.** `componer` compone funciones de un argumento: `(lambda (x) (f (g x)))`
recibe un solo `x`. El producto elemento a elemento recibe dos vectores, y por eso se escribe con
sus parámetros, `(map * v w)`, el `map` de dos listas de la sección 5.1. MacLennan escribe el
producto interno como `suma` después del producto elemento a elemento porque en su notación los dos
vectores viajan juntos, en un solo par. En Scheme se puede imitar con una lista de los dos vectores:

```scheme sin-ejecutar
(define producto-interno-de-un-par
  (componer suma (seccion-izquierda apply producto-elemento-a-elemento)))

(producto-interno-de-un-par (list '(1 2 3) '(4 5 6)))   ; ⇒ 32
```

Funciona, pero obliga a armar la lista en cada llamada: con dos parámetros se lee mejor.

**Ambigüedades.** «Menores que 0 o mayores que 99» deja adentro el 0 y el 99, y también los
racionales que están entre ellos, como 1/2. «Tarifa mayor que 100» deja afuera la de 100 justa. La
barrera de empleado de la sección 4.1 no dice si un empleado sigue en la empresa: el ejercicio lo
decide con la lista `bajas`, y otra forma habría sido agregar un campo al registro. Si la cadena de
**C** no tiene ningún carácter que no sea blanco, el filtro da `()` y `car` falla: el enunciado lo
fija como un error. Para devolver otra cosa, por ejemplo `#f`, hace falta un `if` que pregunte si
el filtro quedó vacío, y la tubería deja de ser una cadena de funciones.

**Raíces exactas.** `sqrt` de un cuadrado perfecto da un número exacto en Racket y uno inexacto en
Hoot: `(sqrt 25)` es `5` en Racket y `5.0` en Hoot. Por eso las pruebas usan 2, 3, 5, 7 y 11.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si una función se llama a sí misma,
ni si tiene una `lambda` o nombra sus datos. La alternativa `con-parametro` pasa las mismas pruebas.
Que **A** a **D** sean tuberías se revisa leyendo.

**Referencias.** Las tuberías de clientes del ejemplo [5-5-componer](./seccion-5-5.md) tienen la
misma forma que **D**. El producto elemento a elemento y el producto interno son los del ejercicio
3-5-12, escritos allí con recursión. La sección 5.6 suma sin `apply`, con un plegado.

## Ejercicio 5-5-07 — Mostrar con una construcción {#ejercicio-5-5-07}

**Dos cosas que deciden las filas.**

- **Qué recibe cada función de la construcción.** Todas reciben el mismo argumento, entero. Con
  `(map (construccion f g h) cortos)`, `map` le pasa a la construcción un número por vez, y sale una
  fila por número. Con `((construccion (seccion-izquierda map f) …) cortos)`, la construcción recibe
  la lista entera, y cada sección de `map` la recorre: sale una fila por función. Las dos tablas
  tienen los mismos números, traspuestos. Es el ejercicio 6.58 de MacLennan, con cuadrados y cubos
  en lugar del seno y el coseno, para que los valores sean exactos.
- **Una lista no es varios argumentos.** La construcción siempre da **una** lista. Para usarla como
  los argumentos de una operación, hace falta `apply`: `(seccion-izquierda apply /)` divide el
  primero por el segundo. Con `/` sola, la composición le pasa a `/` la lista `(15 3)` como único
  argumento, y eso es un error. Es la versión que falla del promedio del ejemplo
  [5-5-a-nivel-de-funciones](./seccion-5-5.md).

::: solucion 5-5-07
:::

**Leer de derecha a izquierda.** Las primeras diferencias, en MacLennan, son
$\Delta = \mathrm{map}\,[-] \circ \mathrm{pairs} \circ (\mathrm{rest}; \mathrm{butlast})$. En
Scheme, `pairs` sobra: `map` de dos listas ya recorre las dos a la par. Se lee así: primero, la
construcción arma la lista sin el primero y la lista sin el último, `((4 9 16) (1 4 9))`; después,
`apply` le pasa esas dos listas a una función que las resta con `map`. La sección de `map` no sirve
para esto: `(seccion-izquierda map -)` recibe un solo argumento, y aquí llegan dos listas. Por eso la
función que recibe `apply` es una `lambda` de dos parámetros. Si se cambia el orden de la
construcción, cada número se resta del anterior y las diferencias salen con el signo cambiado.

**`and` no es una función.** MacLennan escribe la condición «entre 2 y 100» como
$[\wedge] \circ ([>2]; [<100])$: la conjunción, compuesta con la construcción de las dos
comparaciones. En Scheme, `and` es una forma especial (secciones 1.2 y 1.4): no evalúa sus argumentos antes
de empezar, y por eso no es un valor que se pueda pasar a `apply` ni a `componer`. La construcción
da una lista de booleanos, y quien la junta es `todos?` con la identidad, `(lambda (x) x)`, como
pregunta. Lo mismo para «28, 29, 30 o 31» con `alguno?` en lugar del `or`. Con `memv`, la pregunta
no necesita construcción: `(memv 30 '(28 29 30 31))` da la cola `(30 31)`, que cuenta como
verdadera.

**Las secciones de comparación.** `(seccion-derecha > 2)` es «mayor que 2»: fija el **segundo**
argumento, y el número que llega va primero, `(> x 2)`. `(seccion-izquierda > 2)` fija el primero y
pregunta `(> 2 x)`, «2 es mayor que x»: la fila de 50 da `(#f #f)`, las dos preguntas al revés.

**Ambigüedades.** «Entre 2 y 100» deja afuera los extremos, como en MacLennan: las comparaciones son
estrictas, y 2 y 100 dan `#f`. En la parte B, más de una expresión da el valor pedido; la fila
acepta cualquiera que lo dé.

**Lo que Verificar no ve.** En la parte B se compara el valor: una lista escrita a mano, como
`'(3 5 7 9)`, también da ✓. Que la respuesta use `componer` y `construccion` se revisa leyendo.

**Referencias.** La tabla de una fila por argumento y el promedio sin nombrar la lista son de los
ejemplos [5-5-construccion](./seccion-5-5.md) y [5-5-a-nivel-de-funciones](./seccion-5-5.md); la
tabla por columnas es la del ejercicio 5-5-03, parte D, traspuesta. `todos?` y `alguno?` con la
identidad como pregunta están en el ejercicio 5-4-04. MacLennan muestra la misma conjunción a nivel
de funciones como `[>2] ∧ [<100]`, con `∧` elevado a las funciones: el ejercicio 5-5-18 escribe esa
`conjuncion-de`.

## Ejercicio 5-5-08 — El complemento de un predicado {#ejercicio-5-5-08}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `((complemento even?) 3)` | `#t` | `(even? 3)` es `#f` |
| `((complemento (lambda (x) (member x '(a b)))) 'a)` | `#f` | `member` da `(a b)`, que no es `#f` |
| `(rechazados even? '(1 2 3 4))` | `(1 3)` | los que no son pares |
| `(ninguno-empieza-con? "Be" '("Ana" "Beto"))` | `#f` | `"Beto"` empieza con `"Be"` |
| `(sin-apariciones 'te '(te mate te cafe))` | `(mate cafe)` | se quitan todos los `te` |

**A. Una fábrica de predicados.** `complemento` recibe una función y devuelve otra: es una fábrica,
como las de la sección 5.3. La función que devuelve recibe `x`, le hace a `x` la pregunta de
`p` y niega la respuesta:

```scheme sin-ejecutar
(define (complemento p)
  (lambda (x) (not (p x))))
```

Es la `lambda` del ★ 5-4-01, `(lambda (x) (not (p x)))`, con un nombre y con `p` como argumento.
`not` devuelve `#t` solo si recibe `#f`: con `member`, que devuelve una cola de la lista o `#f`, el
complemento responde `#f` para un elemento que está y `#t` para uno que no está. Por eso el
enunciado dice «cualquier otro valor».

Una versión que falla olvida la `lambda` y escribe `(define (complemento p x) (not (p x)))`: es la
respuesta para un `x`, no el predicado. Recibe dos argumentos, y `(complemento even?)` es un error;
las pruebas que aplican el resultado y la que espera el error con `(complemento even? 3)` lo
descubren.

**B, C y D. El predicado ya está hecho.** `(complemento p)` es un predicado como cualquier otro, y se
le pasa a `filtrar` o a `todos?` sin escribir ninguna `lambda`:

- `rechazados` queda `(filtrar (complemento p) l)`: la línea que prometió la solución del ★ 5-4-01.
- «Ninguno empieza con el prefijo» es «todos cumplen *no empieza con el prefijo*»:
  `(todos? (complemento (empieza-con prefijo)) nombres)`. Con la lista vacía da `#t`, como `todos?`:
  en la vacía no hay ninguno que empiece con el prefijo.
- `sin-apariciones` es la condición invertida del ejercicio 5-4-08: `(igual-a x)` es la pregunta «es
  igual a `x`», y su complemento, «no es igual a `x`». `filtrar` deja los que no son iguales.

::: solucion 5-5-08
:::

**La tabla.** Lo que decide las filas es qué recibe `not`. `((complemento (lambda (x) x)) 0)` da `#f`
porque 0 no es `#f`: en Scheme solo `#f` es falso (sección 1.6). `((complemento car) '(#f a))` da `#t`
porque `car` da `#f`. Y `complemento` no aplica nada al recibir su argumento: `(complemento 5)` se
acepta, y el error aparece al aplicar el resultado, como pasaba con `componer` en el ejercicio
5-5-04.

**Ambigüedades.** La firma dice que `p` es un predicado, pero `complemento` también acepta una
función que no devuelve booleanos, como `car` o `member`: cualquier valor que no sea `#f` cuenta como
verdadero. En **C**, `empieza-con` distingue mayúsculas: `"ana"` no es prefijo de `"Ana"`, y
`(ninguno-empieza-con? "ana" '("Ana"))` es `#t`.

**Lo que Verificar no ve.** Que **B** use `complemento`, que **C** use `todos?` y que **D** no tenga
`lambda`: las pruebas comparan valores, y la versión con guardas de abajo también las pasa.

**Otras soluciones.** El complemento es `not` aplicado después de `p`: una composición, como en el
ejemplo [5-5-componer](./seccion-5-5.md). Escrito así no nombra ni el predicado ni el valor de la
pregunta:

::: solucion 5-5-08 con-componer
:::

Sin `filtrar` ni `todos?`: la recursión por casos, con una guarda en cada caso, como presenta Turner
el filtro en «Total Functional Programming». El complemento está en la segunda guarda: el que cumple
`p` es el que se quita. **D**
necesita entonces la `lambda` que `igual-a` evitaba.

::: solucion 5-5-08 con-guardas
:::

::: haskell
```haskell
complemento :: (a -> Bool) -> (a -> Bool)
complemento p = not . p

rechazados :: (a -> Bool) -> [a] -> [a]
rechazados p = filter (not . p)
```

En Haskell un predicado devuelve un `Bool`, y `not . p` solo compila si `p` lo hace: la ambigüedad
de `member` no existe. La biblioteca estándar no trae `complemento`, porque `not . p` ya es corto.
:::

**Referencias.** La `lambda` del complemento es la del ★ 5-4-01; «ninguno empieza con», la promesa
de la solución del 5-4-06; la condición invertida, la del 5-4-08. El ejercicio 5-5-05 usa
`(componer not (multiplo-de 100))` para «no es múltiplo de 100».

## Ejercicio 5-5-09 — Vocales y siglas {#ejercicio-5-5-09}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(vocales-de "paradigma")` | `(#\a #\a #\i #\a)` |
| `(vocales-de "brr")` | `()` |
| `(cantidad-de-vocales "paradigma")` | 4 |
| `(vocales-de-la-lista '("sol" "y" "luna"))` | 3: una, ninguna y dos |
| `(predominan-las-consonantes? "tren")` | `#t`: tres consonantes y una vocal |
| `(predominan-las-consonantes? "mate")` | `#f`: dos y dos |
| `(sigla '("tren" "de" "las" "sierras"))` | `"TDLS"` |

**Primero, nombrando los datos.** Cada función dice qué se hace con la palabra, en orden: se pasa a
caracteres, se filtran las vocales, se cuentan.

```scheme sin-ejecutar
(define (vocales-de p)
  (filtrar (lambda (c) (memv c vocales)) (string->list p)))

(define (cantidad-de-vocales p)
  (length (vocales-de p)))
```

Las cinco, así, están en la alternativa `con-parametro`:

::: solucion 5-5-09 con-parametro
:::

**Después, como tuberías.** Cada `(f (g p))` en la que `p` aparece una sola vez, al final, es
`((componer f g) p)`, y la función entera es `(componer f g)`, sin `p`.

- **A.** Las etapas son `string->list` y el filtro. La pregunta «está en `vocales`» es `memv` con su
  segundo argumento fijo: `(seccion-derecha memv vocales)`. `memv` no devuelve `#t` sino la cola
  de `vocales` que empieza en el carácter, o `#f`; para `filtrar` alcanza, porque solo `#f` cuenta
  como falso. `memv` compara con `eqv?`, que sirve para caracteres.
- **B.** `length` después de **A**: `(componer length vocales-de)`.
- **C.** Primero `map` de **B** sobre la lista, que da una cuenta por palabra, `(1 0 2)`, y después
  `suma`. Es la forma de `deuda-total` en el ejemplo [5-5-componer](./seccion-5-5.md).
- **E.** La sigla del ejercicio 5-1-31 era `(list->string (map char-upcase (iniciales palabras)))`:
  tres funciones anidadas, y `palabras` al final. Es una tubería de tres etapas, que se escribe
  con dos `componer`. Encadenar transformaciones como en esa sigla era componer funciones.

```text
(sigla '("tren" "de"))
= (list->string ((seccion-izquierda map char-upcase) (iniciales '("tren" "de"))))
= (list->string (map char-upcase '(#\t #\d)))
= (list->string '(#\T #\D))
= "TD"
```

**Una versión que falla.** La sección del lado equivocado:

```scheme sin-ejecutar
(define vocales-de
  (componer (seccion-izquierda filtrar (seccion-izquierda memv vocales))
            string->list))
```

`(seccion-izquierda memv vocales)` es `(lambda (c) (memv vocales c))`: busca la lista `vocales`
adentro del carácter, y `memv` da un error en cuanto recibe un carácter donde espera una lista. El
valor fijo, `vocales`, es el segundo argumento de `memv`: la sección es la derecha.

::: solucion 5-5-09
:::

**D. Con la palabra nombrada.** La palabra se usa dos veces, para su largo y para sus vocales, y una
tubería pasa el dato por una sola fila de funciones. Por eso **D** puede nombrarla. Las consonantes
son el largo menos las vocales, y hay más consonantes que vocales cuando el largo es mayor que el
doble de las vocales. Sin nombrar la palabra también se puede, con una construcción que da las dos
cuentas en una lista, `(largo doble-de-las-vocales)`, y `apply >` que las compara. Funciona, pero
cuesta más leerla que la versión con `p`, como `horas-pagas-sin-datos` en el ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md):

::: solucion 5-5-09 sin-datos
:::

**Ambigüedades.** Con tildes, `"canción"` tendría una `ó` que no está en `vocales`, y contaría como
consonante. Para aceptar tildes alcanza con agregar las vocales acentuadas a la lista `vocales`. Con
mayúsculas, lo mismo, o pasar antes cada carácter a minúscula con `char-downcase`, otra etapa de la
tubería. Si la palabra tuviera números o signos, «consonante» ya no sería «lo que no es vocal», y
habría que preguntar además `char-alphabetic?`. Un empate, como en `"mate"`, no es «más
consonantes»: da `#f`.

**Lo que Verificar no ve.** Las pruebas comparan valores: la alternativa `con-parametro` pasa igual.
Que no haya `lambda` ni nombres de datos se revisa leyendo.

**Referencias.** El ejercicio 3-4-08 escribió las mismas funciones con recursión, y el 5-1-31,
`iniciales` y `sigla` con `map`. El 5-4-07 filtra las palabras antes de la sigla: con `componer`,
es una etapa más a la derecha. La sección 5.6 suma las cuentas de **C** con un plegado.

## Ejercicio 5-5-10 — Giros y molinete {#ejercicio-5-5-10}

**Qué hace cada primitiva.** Las filas de la tabla lo muestran con imágenes chicas, en las que se
puede seguir un solo cuadradito:

- `apilada` pone la primera imagen arriba y la segunda abajo: junta los renglones, con `append`. El
  ancho no cambia y los altos se suman.
- `girada-derecha` da un cuarto de vuelta en el sentido de las agujas del reloj: lo que estaba
  arriba a la izquierda pasa arriba a la derecha, y el ancho y el alto se intercambian (`barra`, un
  renglón de 3, pasa a ser una columna de 3).

Anidadas, cada una trabaja sobre la imagen que le da la otra, de adentro hacia afuera, como
cualquier composición.

::: solucion 5-5-10
:::

**A. Media vuelta y cuarto a la izquierda.** Dos cuartos a la derecha son media vuelta, y tres
cuartos a la derecha dejan la imagen como si se hubiera girado uno a la izquierda. La solución las
escribe nombrando la imagen; sin nombrarla, con `componer`, son las del ejemplo
[5-5-colchas](./seccion-5-5.md), en la alternativa `con-componer`.

**B. Lado a lado, solo con apilar y girar.** No hay una primitiva que ponga una imagen al lado de
otra, pero sí una que pone una encima de otra. La idea es girar el problema: dos imágenes lado a
lado, giradas un cuarto a la izquierda, quedan una encima de la otra. Entonces se giran las dos a
la izquierda, se apilan, y el resultado se gira a la derecha para volver a enderezarlo.

Falta decidir cuál va arriba. La primera versión que se escribe suele apilar en el orden de los
argumentos:

```scheme sin-ejecutar
(define (lado-a-lado izquierda derecha)
  (girada-derecha (apilada (girada-izquierda izquierda)
                           (girada-izquierda derecha))))
```

Con `'("ab" "cd")` y `'("x" "y")` da `("xab" "ycd")`: las dos piezas quedan al revés. El cuarto de
vuelta a la derecha lleva lo de arriba a la derecha (como `punta` en la primera fila de la tabla),
así que arriba tiene que ir la imagen que debe terminar a la derecha. Con cuadrados de papel se ve
enseguida.

Las dos imágenes tienen que tener el mismo alto: giradas, ese alto es su ancho, y `apilada` solo
arma una imagen con dos del mismo ancho. Con altos distintos los renglones quedarían de largos
distintos, y eso ya no es una imagen.

**C. El molinete.** Es una fila de dos piezas apilada sobre otra fila de dos piezas, cada una con su
giro:

```text
imagen              girada-derecha
girada-izquierda    media-vuelta
```

Recorridas en el sentido del reloj, desde arriba a la izquierda, cada pieza está girada un cuarto
más que la anterior: por eso parece que gira. Con `ele`, el molinete y la cruz que sale de
`diagonal` son:

```text
#..###      #....#
#..#..      .#..#.
####..      ..##..
..####      ..##..
..#..#      .#..#.
###..#      #....#
```

El molinete del molinete repite el motivo cuatro veces. Con la cruz de `diagonal`:

```text
#....##....#
.#..#..#..#.
..##....##..
..##....##..
.#..#..#..#.
#....##....#
#....##....#
.#..#..#..#.
..##....##..
..##....##..
.#..#..#..#.
#....##....#
```

**Su tamaño.** Cada molinete duplica el ancho y el alto: de 3 por 3 pasa a 6 por 6, después a 12
por 12 y después a 24 por 24. Aplicado $k$ veces a una imagen de lado $n$, da una de lado
$n \cdot 2^k$: las colchas de molinetes solo salen en esos tamaños. El ejercicio 5-5-11 arma colchas
de cualquier ancho y alto.

La imagen tiene que ser cuadrada: si no, la imagen y su girada tienen altos distintos y no se
pueden poner lado a lado.

**Lo que Verificar no ve.** Que `lado-a-lado` use solo las dos primitivas: el `lado-a-lado` del
ejemplo, con `map string-append`, da las mismas imágenes y pasa las pruebas. Las filas de
`;;; escribir` comparan valores: `(list 24 24)` escrito a mano también da ✓; lo que se pide es la
cuenta.

**Otras soluciones.** Los giros sin nombrar la imagen, con `componer`, como en el ejemplo:

::: solucion 5-5-10 con-componer
:::

El molinete armado por columnas en lugar de por filas: la columna de la izquierda tiene la imagen y
la girada a la izquierda, y la de la derecha, la girada a la derecha y la media vuelta.

::: solucion 5-5-10 por-columnas
:::

**Referencias.** En *Concrete Abstractions* el molinete empieza en otra esquina: abajo a la
izquierda va la imagen, y las demás siguen girando en el mismo sentido. Da el mismo dibujo girado.
El ejercicio 5-5-28 vuelve a armar el molinete con imágenes hechas de segmentos y triángulos.

## Ejercicio 5-5-11 — Columnas, colchas y damero {#ejercicio-5-5-11}

**Ejemplos primero.** Con imágenes de letras se ve dónde queda cada copia:

| Llamada | Valor |
|---|---|
| `(columna '("ab") 3)` | `("ab" "ab" "ab")` |
| `(colcha '("ab") 3 1)` | `("ababab")`: tres de ancho, una de alto |
| `(colcha '("ab") 1 3)` | `("ab" "ab" "ab")`: una de ancho, tres de alto |
| `(damero '("a") '("b") 4 3)` | `("abab" "baba" "abab")` |

**A. La columna.** Es la de la sección 5.2, en el ejemplo
[5-2-juntar-copias](./seccion-5-2.md), con `apilada` en lugar de `append` (que es lo mismo). Se
diseña con los cuatro pasos de siempre:

1. Un ejemplo: `(columna '("ab") 3)` es `("ab" "ab" "ab")`.
2. La estructura: `n` es un natural desde 1; el caso más chico es una sola copia, la imagen.
3. El resultado con `n − 1`: `(columna '("ab") 2)` es `("ab" "ab")`.
4. Cómo se combina: se apila una copia encima.

**B. La colcha, una columna a la vez.** Con el mismo razonamiento, ahora sobre el ancho: una colcha
de ancho 1 es una columna, y una de ancho `ancho` es una columna con, a su derecha, una colcha de
`ancho − 1`. La versión que confunde los dos números pasa las pruebas con colchas cuadradas y
falla con `(colcha '("ab") 3 1)`, que daría tres renglones en lugar de uno: por eso la prueba
compara los dos órdenes.

**C. El negativo.** Una imagen es una lista de renglones y un renglón es una cadena: hace falta un
`map` por cada nivel. El de afuera recorre los renglones; adentro, `string->list`, un `map` que
cambia cada carácter y `list->string`. Un carácter que no es `#` ni `.` queda como está.

::: solucion 5-5-11
:::

**D. El damero.** La primera columna empieza con `imagen` y alterna. ¿Y la segunda? Empieza con
`inversa`. Esa es la observación que ordena todo: el resto del damero, sin la primera columna, es un
damero que empieza con `inversa`, y basta llamar a `damero` con los dos papeles cambiados. Lo mismo
pasa dentro de la columna: debajo de la primera pieza hay una columna alternada que empieza con la
otra. La versión que se olvida de cambiar los papeles en la llamada sobre el resto del ancho da
rayas, no un tablero:

```scheme sin-ejecutar
(define (damero imagen inversa ancho alto)
  (if (= ancho 1)
      (columna-alternada imagen inversa alto)
      (lado-a-lado (columna-alternada imagen inversa alto)
                   (damero imagen inversa (- ancho 1) alto))))
```

Con `'("#")`, `'(".")`, 3 y 2 da `("###" "...")`: todas las columnas empiezan igual.

**Qué esquina empieza.** El enunciado lo fija: arriba a la izquierda, `imagen`. Con ancho y alto
impares las cuatro esquinas llevan `imagen` y da lo mismo dónde se empiece; con un ancho par, la
esquina de arriba a la derecha lleva `inversa`, y otra convención daría otra colcha. Por eso conviene
fijarlo antes de escribir el código.

`damero` recibe las dos imágenes, y no solo una con su negativo: así sirve para alternar dos
imágenes cualesquiera. El damero de *Concrete Abstractions*, que recibe una sola, es
`(damero imagen (en-negativo imagen) ancho alto)`. Con `ele` y su negativo, de 3 por 3:

```text
#...###..
#...###..
###...###
.###...##
.###...##
...###...
#...###..
#...###..
###...###
```

**E. Con procesos iterativos.** Cada versión de cola lleva la colcha hecha hasta ahora en un
parámetro, y su invariante dice cuánto tiene:

- `columna-de-cola`: `hecha` tiene siempre `k` copias. Empieza con una y termina cuando `k` es `n`.
- `colcha-de-cola`: arma la columna una sola vez y la junta con `hecha`, que tiene siempre `k`
  columnas.
- `damero-de-cola`: no todas las columnas son iguales, así que se arman las dos que hay (la que
  empieza con `imagen` y la que empieza con `inversa`) y se elige una por la paridad de su número.
  Se va de derecha a izquierda, para poner cada columna nueva **a la izquierda** de lo hecho: la
  columna `j` empieza con `imagen` si `j` es impar. La columna alternada se arma igual, de abajo
  hacia arriba.

Como `apilada` y `lado-a-lado` no son conmutativas, el orden importa: cada pieza nueva se pone a la
izquierda (o arriba) de lo hecho, y por eso el recorrido empieza por la última.

**Lo que Verificar no ve.** Que las versiones de cola den procesos iterativos: las
pruebas comparan valores, y las recursivas de B y D dan los mismos. Tampoco ve que `colcha` use
`columna`.

**Otras soluciones.** Por filas: primero una fila de copias lado a lado, después una columna de
filas. Para el damero, la fila alternada hace el papel de la columna alternada.

::: solucion 5-5-11 por-filas
:::

**Referencias.** La columna es la de la sección 5.2, que allí llevó a `copias-juntadas`: con ella,
`(copias-juntadas apilada imagen n)`. Las versiones de cola siguen a la sección 3.7. El ejercicio
5-5-10 arma el molinete, que es la pieza de las colchas de *Concrete Abstractions*.

## Ejercicio 5-5-12 — Combinar estrategias del dilema {#ejercicio-5-5-12}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((dual cooperadora 2 traidora) '() '())` | `coopera`: ronda 1 |
| `((dual cooperadora 2 traidora) '(coopera) '(coopera))` | `coopera`: ronda 2 |
| `((dual cooperadora 2 traidora) '(coopera coopera) '(coopera coopera))` | `traiciona`: ronda 3 |
| `((ciclica (list cooperadora traidora)) '() '())` | `coopera`: le toca la primera |
| `((ciclica (list cooperadora traidora)) '(coopera) '(coopera))` | `traiciona`: la segunda |
| `((ciclica (list cooperadora traidora)) '(traiciona coopera) '(coopera coopera))` | `coopera`: vuelve a empezar |
| `(duro-combinado '(coopera) '(traiciona) '(coopera))` | `traiciona` |
| `(blando-combinado '(coopera) '(traiciona) '(coopera))` | `coopera` |
| `((amable traidora 1/3) '() '() 13)` | `(coopera . 235298)`, como en 5-3-25 |

**Tres fábricas de estrategias.** A, B y C devuelven una estrategia, es decir, una función de las
historias: las tres empiezan con `(lambda (mias suyas) …)` (o con tres historias en C), y adentro
deciden con lo que recibió la fábrica y lo que traen las historias. Es el molde de `ojo-por-n-ojos`
y `rotativa` del ejercicio 5-3-24.

**A. Contar las rondas.** Las rondas ya jugadas son `(length mias)`: en la primera ronda la historia
está vacía, y en la ronda $r$ tiene $r - 1$ jugadas. «Las `n` primeras rondas» son las de largo 0 a
$n - 1$: mientras `(< (length mias) n)`, juega `primera`. Cada estrategia recibe las dos historias
enteras, no solo las rondas que le tocaron: `segunda` puede mirar lo que pasó antes de empezar a
jugar.

**Una versión que falla.** Con `(<= (length mias) n)`, la primera estrategia juega una ronda de
más: `((dual cooperadora 2 traidora) '(coopera coopera) '(coopera coopera))` da `coopera`.

**B. La ronda módulo el largo de la lista.** Con $k$ estrategias, la ronda de largo $r$ usa la de
posición $r \bmod k$, contando desde 0, que es como cuenta `list-ref`. `remainder` da ese resto. Con
`(list cooperadora traidora)`, las rondas de largo 0, 2, 4… cooperan, y las de largo 1, 3, 5…
traicionan. `dual` es una cíclica que no vuelve a empezar; `rotativa` de 5-3-24, una cíclica de dos
estrategias en la que cada una dura varias rondas.

**C. Un combinador de jugadas.** La estrategia de tres recibe `(mias suyas-1 suyas-2)`. Contra el
primer rival, la estrategia de dos ve `mias` y `suyas-1`; contra el segundo, `mias` y `suyas-2`. Las
dos jugadas que salen se le pasan al combinador:

```scheme sin-ejecutar
(lambda (mias suyas-1 suyas-2)
  (combinador (estrategia-1 mias suyas-1)
              (estrategia-2 mias suyas-2)))
```

El `ojo-por-ojo-duro` de 5-4-11 juega `ojo-por-ojo` contra cada rival y traiciona si alguna de las
dos respuestas es una traición: `(combinada ojo-por-ojo ojo-por-ojo jugada-mas-dura)`. El blando
cambia solo el combinador. Ninguna de las dos definiciones nombra las historias: `combinada` ya
devuelve la estrategia, y se le da nombre con un `define` sin parámetros, como `deudor?` en el
ejemplo [5-5-componer](./seccion-5-5.md).

**D. Primero `con-semilla`, después `ablandada`.** `(ablandada (con-semilla estrategia) p)` es una
función aplicada al resultado de otra, con `p` fija. Fijar el segundo argumento de `ablandada` es una
sección derecha, `(seccion-derecha ablandada p)`, una función de un solo argumento: la estrategia
con semilla. Compuesta con `con-semilla`, se lee de derecha a izquierda: primero se le da semilla a
la estrategia, después se la ablanda.

```scheme sin-ejecutar
((componer (seccion-derecha ablandada p) con-semilla) traidora)
⇒ ((seccion-derecha ablandada p) (con-semilla traidora))
⇒ (ablandada (con-semilla traidora) p)
```

**Una versión que falla.** Con las funciones en el otro orden,
`(componer con-semilla (seccion-derecha ablandada p))`, primero se ablanda la estrategia sin semilla,
y después `con-semilla` llama a la ablandada con dos argumentos, `(estrategia mias suyas)`, cuando
espera tres. La definición no falla, pero da error en cuanto se juega: las firmas de las dos
funciones no encajan en ese orden.

::: solucion 5-5-12
:::

**Ambigüedades.** La fuente de A no dice si `n` puede ser 0; aquí puede, y la dual juega siempre como
`segunda`. B pide una lista no vacía: con la vacía, `remainder` dividiría por 0. En C, los dos rivales
no son intercambiables si las dos estrategias son distintas: la primera juega contra `suyas-1`.

**Lo que Verificar no ve.** Las pruebas comparan jugadas: no ven si `duro-combinado` y
`blando-combinado` usan `combinada`, ni si `amable` está escrita con `componer`.

**Otras soluciones.** La estrategia se puede elegir primero y aplicar después: el operador de una
aplicación puede ser cualquier expresión cuyo valor sea un procedimiento, como en la alternativa de
5-3-24. Los combinadores también salen con un solo `if`: la más dura, si `a` coopera, es `b`; si no,
`a`, que traiciona. Y `amable-con` da, para cada `p`, la función de estrategias en estrategias con
semilla: una fábrica de transformaciones, como las de la sección 5.3.

::: solucion 5-5-12 eligiendo-la-estrategia
:::

**Referencias.** El juego y `rotativa` son del ejercicio 5-3-24; `con-semilla`, `ablandada` y
`amable`, del 5-3-25; la firma de tres jugadores y las dos ojo-por-ojo, del 5-4-11. En el ejercicio
5-6-21 se juega el torneo, y las estrategias de este ejercicio pueden participar.

## Ejercicio 5-5-13 — dos-veces y tres-veces {#ejercicio-5-5-13}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `((tres-veces (lambda (x) (* x 2))) 1)` | `8` | 1, 2, 4, 8 |
| `((tres-veces cdr) '(a b c d e))` | `(d e)` | tres `cdr` |
| `((nueve-veces (lambda (x) (+ x 1))) 0)` | `9` | nueve sucesores |

**A. Una aplicación más que `dos-veces`.** `dos-veces` devuelve `(lambda (x) (f (f x)))`;
`tres-veces` devuelve la misma `lambda` con una `f` más: `(lambda (x) (f (f (f x))))`. Con
`componer`, es `f` después de `f` compuesta consigo misma, y con `dos-veces`, `f` después de
`(dos-veces f)`. Que `dos-veces` es `(componer f f)` ya lo mostró el ejercicio 5-5-04.

**B. Componer funciones que reciben funciones.** `tres-veces` recibe una función y devuelve una
función: se puede componer consigo misma. `(componer tres-veces tres-veces)` recibe `f`, le aplica
`tres-veces` y al resultado, otra vez `tres-veces`:

```scheme sin-ejecutar
((componer tres-veces tres-veces) f)
(tres-veces (tres-veces f))
```

`(tres-veces f)` aplica `f` 3 veces, y `tres-veces` de eso la aplica $3 \cdot 3 = 9$ veces. Es lo
mismo que `(dos-veces tres-veces)`: `tres-veces` aplicada dos veces. Una versión que falla escribe
`(tres-veces tres-veces)`: tres veces `tres-veces` da $3 \cdot 3 \cdot 3 = 27$, y la prueba del
sucesor da 27 en lugar de 9.

::: solucion 5-5-13
:::

**La tabla: contar antes de sumar.** Cuando una de estas funciones recibe otra que también repite,
las veces se **multiplican**:

| Expresión | Veces que se aplica `sucesor` |
|---|---|
| `(tres-veces sucesor)` | 3 |
| `(tres-veces (tres-veces sucesor))` | $3 \cdot 3 = 9$ |
| `((dos-veces tres-veces) sucesor)` | $3 \cdot 3 = 9$ |
| `((tres-veces dos-veces) sucesor)` | $2 \cdot 2 \cdot 2 = 8$ |
| `((tres-veces tres-veces) sucesor)` | $3^3 = 27$ |
| `((dos-veces (dos-veces dos-veces)) sucesor)` | $4 \cdot 4 = 16$ |
| `((tres-veces (tres-veces tres-veces)) sucesor)` | $27^3 = 19683$ |

La fila de SICP (ejercicio 1.41) es la que más confunde: `(dos-veces dos-veces)` es la función que
aplica otra 4 veces, y `dos-veces` de ella la aplica $4 \cdot 4 = 16$ veces, no 8. Desde 5, da 21.
La sustitución de `(dos-veces dos-veces)` lo muestra:

```scheme sin-ejecutar
((dos-veces dos-veces) g)
(dos-veces (dos-veces g))      ; dos-veces de «g dos veces»: g cuatro veces
```

Que la función sea `sucesor`, definida con nombre, o una `lambda` sin nombre no cambia nada: a
`tres-veces` solo le llega el procedimiento. En el curso de Berkeley, la segunda versión de la
pregunta cambia el sucesor de la biblioteca por uno definido por el estudiante, y las respuestas son
las mismas.

**Cuidado con el tiempo.** Las veces crecen como potencias: `((tres-veces tres-veces) tres-veces)`
aplicada a `sucesor` y a 0, aplicaría `sucesor` $3^{27}$ veces, más de siete billones, y no
termina en un tiempo razonable. La
última fila de la tabla, con 19683 aplicaciones, todavía es instantánea.

**Lo que Verificar no ve.** Que **B** no tenga `lambda`: las pruebas comparan valores, y
`(define (nueve-veces f) (lambda (x) …))` también las pasa.

**Otras soluciones.** `tres-veces` como composición, y `nueve-veces` como `dos-veces` de
`tres-veces`:

::: solucion 5-5-13 con-componer
:::

Con `dos-veces` y el dato `f` nombrado en `nueve-veces`:

::: solucion 5-5-13 con-dos-veces
:::

**Referencias.** `dos-veces`, `cuatro-veces` y la fila de SICP están en el ejemplo
[5-1-dos-veces](./seccion-5-1.md); `autocompuesta`, que es `dos-veces` con `componer`, en el
ejercicio 5-5-04. La sección 5.8 generaliza: `repetida` aplica una función `n` veces, y estas
multiplicaciones y potencias de veces reaparecen en el capítulo 6, con los numerales de Church del
cálculo lambda.

## Ejercicio 5-5-14 — distl y distr con composición {#ejercicio-5-5-14}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(distribuido-a-izquierda 'x '(a b))` | `((x a) (x b))` |
| `(distribuido-a-derecha '(a b) 'x)` | `((a x) (b x))` |
| `(distribuido-a-izquierda 0 '())` | `()` |

**Primero, nombrando los datos.** La solución del ejercicio 5-2-05 es un `map` con una `lambda` que
arma cada lista de dos: `(map (lambda (y) (list x y)) l)`. Lo único que hay que reescribir es esa
`lambda`, que recibe `y` y da `(x y)`.

**A. Dos `cons`, en fila.** La lista `(x y)` es `(cons x (cons y '()))`. Leída de adentro hacia
afuera, a `y` se le hacen dos cosas: primero se pone delante de la vacía, `(cons y '())`, y después
se pone `x` delante del resultado. Cada paso es una sección de `cons`: `(seccion-derecha cons '())`
tiene la vacía fija a la derecha, y `(seccion-izquierda cons x)`, la `x` fija a la izquierda. La
`lambda` es la composición de las dos, con la que se aplica primero a la derecha:

```text
((componer (seccion-izquierda cons 'x) (seccion-derecha cons '())) 'a)
= ((seccion-izquierda cons 'x) ((seccion-derecha cons '()) 'a))
= ((seccion-izquierda cons 'x) (cons 'a '()))
= (cons 'x '(a))
= (x a)
```

Es la definición de MacLennan, `map([x:]∘[:nil])`: en su notación, `[x:]` y `[:nil]` son las dos
secciones de `cons`.

**Una versión que falla.** Con las dos secciones en el otro orden, la primera fila que se aplica es
`(cons x y)`, y para dos símbolos da el par con punto `(x . a)`. Después, ese par va delante de la
vacía: `((x . a))`, una lista de un elemento. Es la cuarta fila de la tabla.

**B. Una sola sección.** `(y x)` es `(cons y (cons x '()))`. Ahora el `cons` de adentro no tiene a
`y`: `(cons x '())`, o `(list x)`, es un valor fijo, que se calcula una sola vez. Queda un solo
`cons` que recibe `y`, con `(list x)` fijo a la derecha: `(seccion-derecha cons (list x))`. La
composición no hace falta.

::: solucion 5-5-14
:::

**C y D. Una construcción de varios niveles.** MacLennan da también `distl` como
`map(x̄ : I : nil)`: la lista hecha, función por función, con una función constante, `x̄`, que da
siempre `x`, y la identidad, `I`. En el curso, una construcción ya da una lista, así que esa
definición es la construcción de dos funciones: `(lambda (y) 'q)`, la constante, y
`(lambda (y) y)`, la identidad. Para la de derecha, las mismas dos en el otro orden. La sección 5.7
les da nombre, `constante` e `identidad`.

**Razonar con las definiciones.** Que la definición de **A** es correcta se ve reemplazando: para
cada `y` de `l`, la composición da `(cons x (cons y '()))`, que es `(x y)`, el mismo elemento que
pone la recursiva en esa posición; y `map` conserva el orden y el largo. Las pruebas lo comprueban
con algunos datos, comparando con la versión recursiva de la sección 3.5:

```scheme sin-ejecutar
(define (distribuido-a-izquierda-recursivo x l)
  (if (null? l)
      '()
      (cons (list x (car l)) (distribuido-a-izquierda-recursivo x (cdr l)))))
```

**Ambigüedades.** Cuando `x` es la lista vacía, `(distribuido-a-derecha '(a) '())` es `((a ()))`: la
lista de dos cuyo segundo elemento es `()`. La sección `(seccion-derecha cons '())` de **A** es otra
cosa: la vacía como el final de la lista, no como un elemento.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si hay `lambda`, y la solución del
ejercicio 5-2-05 pasa igual. En **C** y **D**, la fila compara el valor de la expresión: la lista
escrita a mano, o hecha con `list`, también da ✓.

**Otras soluciones.** `list` recibe cualquier cantidad de argumentos, y por eso una sola sección de
`list` arma la lista de dos de cada lado. Los dos `cons` de MacLennan vienen de que sus secciones
son de operadores de dos argumentos:

::: solucion 5-5-14 con-list
:::

La de derecha es la de izquierda con cada lista dada vuelta: `(map reverse (distribuido-a-izquierda
x l))`. Dos `map` seguidos son un `map` de la composición, `(map (componer reverse g) l)`, y la
lista se recorre una vez en lugar de dos:

::: solucion 5-5-14 con-reverse
:::

**Referencias.** El ejercicio 3-5-16 escribió las dos funciones con recursión, y el 5-2-05, con
`map` y una `lambda`. Que `map f` después de `map g` es `map` de `f` después de `g` se demuestra por
inducción en la sección 6.8 (ejercicio 6-8-29).

## Ejercicio 5-5-15 — Suavizar y derivar {#ejercicio-5-5-15}

**Ejemplos primero, a mano.** Con números exactos, los valores se calculan sin aproximaciones:

| Llamada | Cuenta | Valor |
|---|---|---|
| `((suavizada abs 1) 0)` | $(\lvert -1 \rvert + \lvert 0 \rvert + \lvert 1 \rvert) / 3$ | `2/3` |
| `((suavizada cuadrado 1) 3)` | $(4 + 9 + 16) / 3$ | `29/3` |
| `((segunda-diferencia cuadrado 1) 10)` | $121 - 200 + 81$ | `2` |
| `((segunda-diferencia cubo 1) 2)` | $27 - 16 + 1$ | `12` |
| `((doblemente-suavizada abs 1) 0)` | $(1 + 2/3 + 1) / 3$ | `8/9` |

En la última, la suavizada de `abs` vale 1 en −1 y en 1, y 2/3 en 0: la segunda pasada promedia
esos tres valores.

**A y B. Una función que devuelve una función.** Lo que se devuelve es una `lambda` que espera `x`;
`f` y `h` quedan guardados en ella, como el `dx` de `derivada`. La suavizada en `x` es el promedio de
tres valores de `f`:

```scheme sin-ejecutar
(define (suavizada f h)
  (lambda (x)
    (/ (+ (f (- x h)) (f x) (f (+ x h)))
       3)))
```

Una versión que recibe también `x`, `(define (suavizada f h x) …)`, da el número, pero no la
función: `((suavizada abs 1) 0)` llama a `suavizada` con dos argumentos en lugar de tres, y es un
error. El ejercicio pide la función, para poder suavizarla de nuevo, derivarla o pasarla a `map`.

La segunda diferencia sigue el mismo molde. Se entiende mejor como una diferencia de diferencias:
cuánto sube `f` de $x$ a $x + h$, menos cuánto subía de $x - h$ a $x$. Para una recta las dos
subidas son iguales y da 0; para $x^2$ da siempre $2h^2$, en cualquier `x`. Dividida por $h^2$, se
acerca a la segunda derivada; con el cubo da exactamente $6x$, y la prueba lo comprueba en 5:
`(/ ((segunda-diferencia cubo 1/10) 5) 1/100)` es 30.

**C. Derivar la derivada.** La primera versión nombra `f`: `(define (segunda-derivada f) (derivada
(derivada f)))`. Es `derivada` aplicada dos veces, una después de la otra: la composición de
`derivada` consigo misma. Escrita con `componer`, no queda ningún parámetro:

```scheme sin-ejecutar
(define segunda-derivada
  (componer derivada derivada))
```

`derivada` recibe una función y da una función, así que se puede componer con ella misma, como
`cdr` con `cdr`. La versión que confunde componer con aplicar falla:

```scheme sin-ejecutar
(define segunda-derivada
  (derivada derivada))
```

Es la derivada **de la función `derivada`**: en 3, calcula `(derivada 3.00001)` y `(derivada 3)`,
que son procedimientos, y restarlos es un error. La composición de una función consigo misma es lo
que la fuente llama «duplicar g»: `(componer g g)`, que es el `dos-veces` del ejemplo
5-1-dos-veces. `(dos-veces derivada)` es la
misma segunda derivada.

**D. Suavizar dos veces.** Ahora lo que se aplica dos veces es la operación «suavizar con paso h»,
que recibe una función y da otra. `suavizada` recibe dos argumentos; la sección
`(seccion-derecha suavizada h)` fija el segundo y espera la función: es la transformación que
`dos-veces` repite. La sección del lado equivocado, `(seccion-izquierda suavizada h)`, llamaría a
`(suavizada h f)`, con el número en el lugar de la función.

::: solucion 5-5-15
:::

**Por qué `probar-aprox` en C.** La derivada del ejemplo 5-1-derivada es inexacta: divide por
`dx`, que vale 0.00001. La segunda derivada aproxima sobre una aproximación, y el error crece: la del
cubo en 5 da algo como 30.00025, no 30. Por eso las pruebas de C admiten una diferencia de 0.01, y
las de A, B y D, con enteros y racionales exactos, comparan con `probar`. Con un paso exacto como
1/10, la segunda diferencia de B no tiene ningún error de redondeo.

**Ambigüedades.** El paso de la suavizada es un parámetro, para poder probar con pasos exactos; en
*Structure and Interpretation of Computer Programs*, de donde viene la idea, es un `dx` global
pequeño. La segunda diferencia puede ser también la de adelante, $f(x + 2h) - 2f(x + h) + f(x)$;
aquí es la centrada, que está bien equilibrada alrededor de `x`, como la suavizada.

**Lo que Verificar no ve.** Que `segunda-derivada` no use `lambda` y que `doblemente-suavizada` use
`dos-veces`: las pruebas comparan valores, y las versiones que nombran los datos dan los mismos.

**Otras soluciones.** Todas nombrando los datos: la suavizada con un `promedio-de-tres` propio, la
segunda diferencia escrita como diferencia de diferencias y la doble suavizada como
`(suavizada (suavizada f h) h)`.

::: solucion 5-5-15 nombrando-los-datos
:::

**Referencias.** `derivada` es la del ejemplo [5-1-derivada](./seccion-5-1.md), y la sumatoria que
acompaña a estas funciones en la fuente está en el ejemplo 5-2-sumatoria. Suavizar n veces, con n
cualquiera, es `(repetida (seccion-derecha suavizada h) n)`, de la sección 5.8.

## Ejercicio 5-5-16 — Funciones elevadas {#ejercicio-5-5-16}

**Ejemplos primero.**

| Llamada | Cuenta | Valor |
|---|---|---|
| `((suma-de-funciones (list abs - cuadrado)) -3)` | $3 + 3 + 9$ | `15` |
| `((suma-de-funciones '()) 7)` | ninguna función | `0` |
| `((promediadas cuadrado sucesor) 3)` | $(9 + 4) / 2$ | `13/2` |
| `(((elevada max) cuadrado sucesor) 3)` | `(max 9 4)` | `9` |
| `(((elevada list) car cdr) '(1 2))` | `(list 1 '(2))` | `(1 (2))` |

**A y B. Nombrar el argumento.** Las dos devuelven una `lambda` que espera `x`, y en su cuerpo se
escribe la cuenta como si `x` fuera un número cualquiera: la suma de los valores es `apply +` de los
valores de la construcción del ejercicio 5-5-03, y el promedio, `(/ (+ (f x) (g x)) 2)`.

**C. Tres esperas.** `elevada` espera tres cosas, en tres momentos: la operación, las dos funciones
y, por último, el argumento. Cada espera es una `lambda`:

```scheme sin-ejecutar
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))
```

Por eso las llamadas llevan tres pares de paréntesis al principio: `(elevada max)` da la función que
espera `f` y `g`, `((elevada max) cuadrado sucesor)` da la que espera `x`, y la tercera aplicación
da el número. Una versión intermedia que junta las dos últimas esperas en una sola,
`(lambda (f g x) …)`, pide los tres argumentos a la vez: `((elevada max) cuadrado sucesor)` es
entonces un error, porque falta `x`.

**La firma de `elevada`.** Se arma de afuera hacia adentro. Recibe una operación de dos argumentos,
`(b c -> d)`. Devuelve una función que recibe dos funciones y devuelve otra: `f` da lo que `op` espera
primero, `(a -> b)`; `g`, lo que espera segundo, `(a -> c)`; y el resultado lleva un `a` al valor de
`op`, `(a -> d)`:

```scheme sin-ejecutar
; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
```

Con `max`, los tres tipos `b`, `c` y `d` son números; con `list`, `car` y `cdr`, `b` es lo que hay
en el `car`, `c` es una lista y `d` es una lista de dos elementos. La firma no obliga a que `f` y `g`
den lo mismo.

**D. Sin `lambda`.** `(elevada /)` ya es la función que recibe dos funciones y da su cociente: es
`cociente-de`. Basta con darle un nombre:

```scheme sin-ejecutar
(define cociente-de (elevada /))
```

Así se define una función sin escribir sus parámetros, como `segundo` en el ejemplo
[5-5-componer](./seccion-5-5.md). Escribir `(define (cociente-de f g) (elevada /))` es un error
distinto: esa versión recibe `f` y `g` y no los usa, y devuelve la función que todavía espera las
dos funciones.

::: solucion 5-5-16
:::

**Elevar es componer con una construcción.** MacLennan escribe la elevada de $f$ como
$f \circ (g; h)$: primero la construcción de $g$ y $h$, que da la lista de sus dos valores, y
después $f$ aplicada a esa lista. En Scheme, la lista se reparte en dos argumentos con `apply`:

```scheme sin-ejecutar
(define (elevada op)
  (lambda (f g)
    (componer (seccion-izquierda apply op) (construccion f g))))
```

Es la misma forma de `promedio-sin-datos` en el ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md), con `/` en lugar de `op`.

**Lo que Verificar no ve.** Que D no use `lambda`: una versión con `(lambda (f g) (lambda (x) …))`
escrita a mano da los mismos valores.

**Otras soluciones.** Las cuatro, a partir de `elevada`. La suma de una lista de funciones suma la
primera con la suma de las demás, y la de ninguna es la función que vale 0 en todas partes. El
promedio es la suma elevada, compuesta con «dividir por 2»: una sección de `/`.

::: solucion 5-5-16 desde-elevada
:::

La recursión de `suma-de-funciones` tiene la forma de un plegado, con `(elevada +)` como operación
y la función 0 como valor inicial: la sección 5.6 lo escribe así. La función que vale 0 en todas
partes es una función constante, de la sección 5.7.

**Referencias.** `cociente-de` y `producto-de` son las del ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md). El ejercicio 5-5-18 usa `suma-de-funciones` para
escribir las horas pagas a nivel de funciones, y `conjuncion-de`, el `and` elevado.

## Ejercicio 5-5-17 — Producto directo {#ejercicio-5-5-17}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((producto-directo abs -) '(-3 4))` | `(3 -4)`: `abs` al −3, `-` al 4 |
| `((producto-directo car length) '((a b) (c d e)))` | `(a 3)` |
| `(par-diagonal 5)` | `(5 5)` |
| `((construccion-de-dos abs -) -3)` | `(3 3)`: las dos funciones, al mismo −3 |

**El arquetipo y el prototipo.** MacLennan describe cada operación sobre funciones con dos dibujos
en palabras: el **arquetipo**, que dice de qué tipo es lo que entra y lo que sale, y el
**prototipo**, que dice cómo se calcula. Para el producto directo, con la notación de firmas del
curso:

- arquetipo: `(a -> c) (b -> d) -> ((lista a b) -> (lista c d))`: recibe dos funciones, que pueden
  ser de tipos distintos, y devuelve una función de pares en pares;
- prototipo: $(f \times g)(x, y) = (f\,x, g\,y)$: cada función trabaja con su mitad del par.

El diagrama de flujo de datos lo muestra: el par se separa, cada mitad pasa por su función, en
paralelo, y los resultados se juntan otra vez en un par.

```dot
digraph {
  rankdir=LR
  node [shape=box]
  entrada [shape=plaintext, label="(x y)"]
  salida [shape=plaintext, label="(f(x) g(y))"]
  entrada -> f [label="car"]
  entrada -> g [label="cadr"]
  f -> salida
  g -> salida
}
```

En la construcción, en cambio, el mismo `x` entra entero a las dos funciones:

```dot
digraph {
  rankdir=LR
  node [shape=box]
  entrada [shape=plaintext, label="x"]
  salida [shape=plaintext, label="(f(x) g(x))"]
  entrada -> f
  entrada -> g
  f -> salida
  g -> salida
}
```

**A. Primero, nombrando el par.** La versión que nombra los datos se lee como el prototipo:

```scheme sin-ejecutar
(define (producto-directo f g)
  (lambda (par)
    (list (f (car par)) (g (cadr par)))))
```

**A, sin `lambda`.** Cada mitad del resultado es una función del par entero: la primera es `f`
después de `car`, y la segunda, `g` después de `cadr`. Dos funciones del mismo argumento, cuyos
resultados se juntan en una lista: es una construcción.

```scheme sin-ejecutar
(define (producto-directo f g)
  (construccion (componer f car) (componer g cadr)))
```

La composición se lee de derecha a izquierda: `(componer f car)` toma primero el `car` y después le
aplica `f`. Con el orden cambiado, `(componer car f)`, se aplicaría `f` al par entero: con `abs` y
`'(-3 4)` es un error, porque `abs` no recibe listas.

**B y C. La construcción, a partir del producto.** El producto directo necesita dos datos, y la
construcción tiene uno: la diagonal lo duplica. Después, el producto directo manda cada copia a su
función. Se lee de derecha a izquierda: primero `par-diagonal`, después el producto:

```scheme sin-ejecutar
(define (construccion-de-dos f g)
  (componer (producto-directo f g) par-diagonal))
```

Paso a paso, con `abs`, `-` y −3:

$$
\begin{aligned}
&((\texttt{construccion-de-dos abs -})\ {-3}) \\
&\Rightarrow ((\texttt{producto-directo abs -})\ (\texttt{par-diagonal}\ {-3})) \\
&\Rightarrow ((\texttt{producto-directo abs -})\ (-3\ \ {-3})) \\
&\Rightarrow (\texttt{abs}\ {-3})\ \ (\texttt{-}\ {-3}) \Rightarrow (3\ \ 3)
\end{aligned}
$$

::: solucion 5-5-17
:::

**Una trampa.** `((producto-directo abs -) 3 4)` es un error: la función recibe **un** par, no dos
argumentos sueltos. Y un par con más de dos elementos no da error: `car` y `cadr` miran solo los dos
primeros, y el tercero se pierde.

**Lo que Verificar no ve.** Que A y C no usen `lambda`. La alternativa de abajo las escribe con
`lambda` y pasa las mismas pruebas.

**Otras soluciones.** Las tres nombrando los datos: el par en `producto-directo` y el argumento en
`construccion-de-dos`.

::: solucion 5-5-17 nombrando-el-par
:::

**Referencias.** La construcción es la del ejemplo [5-5-construccion](./seccion-5-5.md); en
MacLennan, construcción y producto directo dan tuplas, y aquí listas. La prueba «dos productos
compuestos» muestra una ley: componer dos productos directos es el producto directo de las
composiciones, $(f_1 \times f_2) \circ (g_1 \times g_2) = (f_1 \circ g_1) \times (f_2 \circ g_2)$.
Esa ley y sus parientes se demuestran en el capítulo 6 (ejercicio 6-8-31).

## Ejercicio 5-5-18 — Definiciones a nivel de funciones {#ejercicio-5-5-18}

**Ejemplos primero.** Con la plantilla del bloque:

| Empleado | Tarifa | Horas | Horas pagas | Sueldo | Aumentado | ¿Tarifa alta con extras? |
|---|---|---|---|---|---|---|
| Ana | 2500 | 160 | 160 | 400000 | 2750 | no: 160 no pasa de 160 |
| Bruno | 2000 | 180 | 190 | 380000 | 2200 | no: 2000 no pasa de 2000 |
| Carla | 3000 | 120 | 120 | 360000 | 3300 | no |
| Darío | 1800 | 200 | 220 | 396000 | 1980 | no |
| Emilia | 2200 | 170 | 175 | 385000 | 2420 | sí |
| Fabio | 2600 | 190 | 205 | 533000 | 2860 | sí |

**A. Un registro nuevo, no uno cambiado.** En la Parte I no se modifica nada: «darle un aumento» a
un empleado es armar **otro** empleado, con los mismos campos salvo la tarifa. El constructor nuevo,
`con-tarifa`, lo hace con la barrera: lee cada campo con su selector y arma el registro con
`crea-empleado`. Así, si la sección 4.1 cambiara el orden de los campos, `con-tarifa` seguiría
funcionando sin tocarla.

```scheme sin-ejecutar
(define (con-tarifa e tarifa)
  (crea-empleado (empleado-nombre e) (empleado-apellido e) tarifa (empleado-horas e)))
```

El aumento multiplica por 11/10, un racional exacto: 2500 da 2750, y 1005 da 2211/2, sin redondeos.
Con 1.1, inexacto, la tarifa de Darío sería 1980.0000000000002. Con `aumentado` escrito, la lista
aumentada es un `map`, y sin nombrar la lista, la sección `(seccion-izquierda map aumentado)`. Es
el ejercicio 6.76 de MacLennan: $\mathrm{map}\ \mathrm{aumentado}\ S$.

**B. Dos filtros, o un filtro con dos preguntas.** La consulta de MacLennan encadena dos filtros: de
la plantilla, primero los que trabajaron más de 160 horas, y de ellos, los de tarifa alta:

```scheme sin-ejecutar
(define tarifa-alta-con-extras
  (componer (seccion-izquierda filtrar (componer (mayor-que 2000) empleado-tarifa))
            (seccion-izquierda filtrar (componer (mayor-que 160) empleado-horas))))
```

Es correcta (es la alternativa `filtros-encadenados`), pero cuesta leerla: hay que seguir cuatro
`componer` para ver que son dos condiciones sobre el mismo empleado. MacLennan la mejora con el
`and` **elevado** a las funciones, como `cociente-de` eleva la división: «tarifa mayor que 2000 y
horas mayores que 160». `and` es una forma especial y no se puede pasar a `elevada` del ejercicio
5-5-16, así que `conjuncion-de` se escribe con su propia `lambda`:

```scheme sin-ejecutar
(define (conjuncion-de p q)
  (lambda (x) (and (p x) (q x))))
```

Por ser un `and`, si `p` falla, `q` ni se pregunta: `((conjuncion-de number? (mayor-que 0)) 'a)` da
`#f` sin comparar un símbolo con 0. Con ella, la consulta es un solo filtro, y su pregunta se lee
como se dice:

```scheme sin-ejecutar
(define tarifa-alta-con-extras
  (seccion-izquierda filtrar
                     (conjuncion-de (componer (mayor-que 2000) empleado-tarifa)
                                    (componer (mayor-que 160) empleado-horas))))
```

Los dos filtros encadenados y el filtro con la conjunción dan la misma lista, en el mismo orden: un
empleado queda si pasa las dos preguntas, en cualquier orden que se hagan. Una prueba lo comprueba.

**C. El sueldo de MacLennan.** El sueldo es el producto de dos funciones del empleado, la tarifa y
las horas pagas. A nivel de funciones, la construcción arma la lista de los dos factores, y
`apply *` los multiplica:

```scheme sin-ejecutar
(define sueldo-por-construccion
  (componer (seccion-izquierda apply *)
            (construccion empleado-tarifa (componer horas-pagas empleado-horas))))
```

**Que es igual a `sueldo-con-extras`** (los ejercicios 6.75 y 6.78 de MacLennan) se ve por
sustitución, con un empleado `e` cualquiera. Escribiendo $T$ por `empleado-tarifa`, $H$ por
`empleado-horas` y $P$ por `horas-pagas`:

$$
\begin{aligned}
&((\texttt{componer}\ (\texttt{seccion-izquierda apply *})\ (\texttt{construccion}\ T\ (\texttt{componer}\ P\ H)))\ e) \\
&\Rightarrow ((\texttt{seccion-izquierda apply *})\ ((\texttt{construccion}\ T\ (\texttt{componer}\ P\ H))\ e)) \\
&\Rightarrow ((\texttt{seccion-izquierda apply *})\ (\texttt{list}\ (T\ e)\ (P\ (H\ e)))) \\
&\Rightarrow (\texttt{apply * }(\texttt{list}\ (T\ e)\ (P\ (H\ e)))) \\
&\Rightarrow (\texttt{*}\ (T\ e)\ (P\ (H\ e)))
\end{aligned}
$$

La última línea es el cuerpo de `sueldo-con-extras`. Cada paso aplica una definición: la de
`componer`, la de `construccion` (con `(componer P H)` aplicada a `e`), la de la sección y la de
`apply`. Las pruebas comparan las dos funciones en los seis empleados; la sustitución vale para
todos.

**D. Varios niveles.** `producto-de` es el `*` elevado, y `suma-de-funciones`, el `+` elevado. Con
ellas, el sueldo se escribe como la fórmula, pero entre funciones: la tarifa **por** la suma de las
horas normales **más** 3/2 de las extras. Cada sumando es una función del empleado: primero sus
horas, después la cuenta, leída de derecha a izquierda.

```scheme sin-ejecutar
(define sueldo-multinivel
  (producto-de empleado-tarifa
               (suma-de-funciones
                (list (componer (seccion-derecha min 160) empleado-horas)
                      (componer (seccion-izquierda * 3/2)
                                (componer (seccion-derecha max 0)
                                          (componer (seccion-derecha - 160)
                                                    empleado-horas)))))))
```

Una versión intermedia que escribe `(seccion-izquierda - 160)` calcula $160 - h$ en lugar de
$h - 160$: con 180 horas da −20, `max` lo lleva a 0, y Bruno cobra 320000 en lugar de 380000. La
prueba que compara con `sueldo-con-extras` lo encuentra.

::: solucion 5-5-18
:::

**¿Cuál conviene?** Es la pregunta del ejercicio 6.75 de MacLennan. La versión que nombra al
empleado, `sueldo-con-extras`, se lee de un vistazo: dice qué se hace con cada dato. La de C muestra
el flujo de los datos (el empleado entra, se separa en dos factores y se multiplica), y se presta a
demostraciones algebraicas como la de arriba, que no necesitan inducción. Pero cuando la cuenta
crece, como en `horas-pagas-sin-datos` del ejemplo [5-5-a-nivel-de-funciones](./seccion-5-5.md),
cuesta más leerla que escribirla. Las funciones elevadas de D son un punto medio: quitan los
parámetros sin perder la forma de la fórmula, «tarifa por horas», que ya estaba en el
`promedio-de-funciones` del ejemplo, «la suma dividida por el largo». No hay una respuesta única;
lo que importa es elegir la que se lea mejor en cada caso.

**Ambigüedades.** La fuente filtra por departamento; el empleado de la sección 4.1 no tiene ese
campo, y el enunciado usa las horas en su lugar. «Más de 2000» y «más de 160» son estrictos: Ana,
con 160 horas justas, y Bruno, con una tarifa de 2000 justa, quedan afuera.

**Lo que Verificar no ve.** Que A no use `car` ni `cdr` sobre el empleado, que B, C y D no usen
`lambda`, y que D no use `horas-pagas`: las pruebas comparan valores, y la alternativa de abajo
nombra todos los datos y las pasa igual.

**Otras soluciones.** Todas a nivel de los datos: cada función nombra al empleado o a la lista.

::: solucion 5-5-18 nombrando-los-datos
:::

La consulta como dos filtros encadenados, tal como la escribe MacLennan antes de mejorarla:

::: solucion 5-5-18 filtros-encadenados
:::

**Referencias.** El empleado y su barrera son de la sección 4.1; `horas-pagas`, `producto-de` y
`sueldo-sin-datos`, del ejemplo [5-5-a-nivel-de-funciones](./seccion-5-5.md), que ya escribía el
sueldo a nivel de funciones con `horas-pagas`. La conjunción de dos comparaciones con una
construcción y `todos?` está en el ejercicio 5-5-07; aquí es una función elevada. Los ejercicios
6.77 y 6.78 de MacLennan, que demuestran que las versiones multinivel equivalen a las de
construcción, siguen la misma sustitución de C.

## Ejercicio 5-5-19 — assoc y la distancia como composiciones {#ejercicio-5-5-19}

**Ejemplos primero.** Con `alturas`, la tabla `((ana . 162) (bruno . 175) (carla . 158))` de la
sección 3.9:

| Llamada | Valor |
|---|---|
| `(pares-con-clave 'bruno alturas)` | `((bruno . 175))` |
| `(pares-con-clave 'dario alturas)` | `()` |
| `(valor-de 'bruno alturas 0)` | 175 |
| `(valor-de 'dario alturas 'sin-dato)` | `sin-dato` |
| `(pares '(3 1) '(0 -2))` | `((3 0) (1 -2))` |
| `(map diferencia-al-cuadrado '((3 0) (1 -2)))` | `(9 9)` |
| `(distancia '(3 1) '(0 -2))` | la raíz de 18, `4.242640687119285` |

**Primero, nombrando los datos.** La pregunta de **A**, con una `lambda`, es
`(lambda (par) (equal? (car par) clave))`: tomar la clave del par y compararla con la buscada. Y la
distancia, como en el ejercicio 1-5-03, nombra los dos puntos y cada coordenada.

**A. La pregunta, compuesta.** Tomar la clave es `car`, y compararla con la buscada es
`(igual-a clave)`, el predicado fabricado de la sección 5.3. La pregunta es la composición de los
dos, en ese orden: primero `car`, a la derecha.

**B. El primero, si hay.** El valor del primer par es `(cdr (car encontrados))`. MacLennan lo
escribe como una sola composición, «derecho después de primero después del filtro», pero en la
lista vacía `car` da un error: una clave que no está rompería la función. La de la sección 3.9
devuelve `por-omision`, y por eso aquí hay un `if` que pregunta antes si el filtro quedó vacío.

**C, D y E. La composición de MacLennan.** Se lee de derecha a izquierda, como una tubería:

$$\delta = \mathit{sqrt} \circ \mathit{suma} \circ \mathit{map}\,(\mathit{cuadrado} \circ [-]) \circ \mathit{pares}$$

Cada etapa es una función de un argumento. `pares` junta los dos puntos en una lista de listas de
dos; `map` de **D** da el cuadrado de cada diferencia; `suma` las suma; `sqrt` saca la raíz. En
**D**, `[-]` es la resta aplicada a una lista de dos: `(seccion-izquierda apply -)`, que con `(2 7)`
da `(apply - '(2 7))`, −5. Después, `cuadrado`.

```text
(distancia '(3 1) '(0 -2))
= ((componer sqrt (componer suma (seccion-izquierda map diferencia-al-cuadrado))) '((3 0) (1 -2)))
= (sqrt (suma (map diferencia-al-cuadrado '((3 0) (1 -2)))))
= (sqrt (suma '(9 9)))
= (sqrt 18)
= 4.242640687119285
```

**Una versión que falla.** El `map` de dos listas, de la sección 5.1, haría los pares y la resta en
un solo paso: `(map (componer cuadrado -) p q)`. Pero `componer` da una función de **un**
argumento, `(lambda (x) (cuadrado (- x)))`, y `map` de dos listas la llama con dos: da un error. Por
eso MacLennan junta primero los dos puntos en un solo dato, la lista de pares.

::: solucion 5-5-19
:::

**Por qué es correcta: razonar con las definiciones.** Se reemplaza cada función por su definición,
como en una cuenta. Para dos puntos $p = (p_1, \dots, p_n)$ y $q = (q_1, \dots, q_n)$:

$$\mathit{pares}(p, q) = ((p_1\ q_1) \dots (p_n\ q_n))$$

$$\mathit{map}\,(\mathit{cuadrado} \circ [-])\,(\mathit{pares}(p, q)) = ((p_1 - q_1)^2 \dots (p_n - q_n)^2)$$

y la suma y la raíz dan $\sqrt{(p_1 - q_1)^2 + \dots + (p_n - q_n)^2}$, la definición de la distancia
euclídea. El mismo razonamiento muestra que **B** es la búsqueda de la sección 3.9: si la tabla
tiene pares con la clave, el primero que deja el filtro es el primero de la tabla que tiene esa
clave, porque `filtrar` conserva el orden; si no tiene ninguno, el filtro da `()` y las dos
devuelven `por-omision`.

**Por qué es menos eficiente.** La versión recursiva de la sección 3.9 se detiene en el primer par
con la clave. `filtrar` recorre la tabla entera y arma la lista de todos los pares con esa clave,
aunque después se use solo el primero. Con una tabla de mil pares y la clave en el primero, la
recursiva hace una comparación y la del filtro, mil. Es el precio de armar la función con piezas
generales: más fácil de leer y de comprobar, y más trabajo para la máquina.

**Ambigüedades.** Una clave repetida vale por su primer par, como en la sección 3.9, que lo fija así
para las tablas. Las claves se comparan con `equal?`, así que
sirven las cadenas. Dos puntos con distinta cantidad de coordenadas no tienen distancia: `map` de
dos listas de distinto largo es un error en R5RS, que el enunciado evita pidiendo la misma
cantidad.

**Raíces exactas.** `sqrt` de un cuadrado perfecto da un número exacto en Racket y uno inexacto en
Hoot: `(sqrt 25)` es `5` en Racket y `5.0` en Hoot. Las pruebas de **E** usan `probar-aprox` y
puntos cuya distancia no es un entero.

**Lo que Verificar no ve.** Que no haya `lambda` ni recursión: las pruebas comparan valores, y la
`valor-de` de la sección 3.9 pasa igual.

**Otras soluciones.** El valor del primer par con la clave es también el primero de los valores de
todos los pares con la clave: `car` después de `map cdr`. Es la ley «primero después de `map f`
es `f` después de primero», que vale para toda lista no vacía. La distancia, con las llamadas
anidadas en lugar de compuestas, es la misma cadena con los datos nombrados:

::: solucion 5-5-19 con-map
:::

**Referencias.** `valor-de` es el ejemplo 3-9-asociacion, y la distancia en el plano, el ejercicio
1-5-03. `igual-a` es una fábrica de la sección 5.3. Las leyes de `map` se demuestran por inducción
en la sección 6.8.

## Ejercicio 5-5-20 — Elegir la definición correcta {#ejercicio-5-5-20}

**Cómo leer cada expresión.** Las tres herramientas se leen con una pregunta cada una:

- **`componer`:** ¿cuál se aplica primero? La de la derecha.
- **`seccion-izquierda`:** ¿qué argumento queda fijo? El **primero**. `(seccion-izquierda - 0)` es
  $x \mapsto 0 - x$, y `(seccion-izquierda expt 2)` es $x \mapsto 2^x$.
- **`voltear`:** ¿en qué orden llegan los argumentos? Al revés. `((voltear expt) 2 5)` es
  `(expt 5 2)`. Por eso `(seccion-izquierda (voltear op) y)` fija el **segundo** argumento de `op`:
  es la `seccion-derecha` de la sección 5.3, armada con las otras dos herramientas.

Con eso, cada expresión se reescribe como una `lambda` y se compara con la función pedida. Por
ejemplo, para la segunda:

```scheme sin-ejecutar
(seccion-izquierda (voltear expt) 2)
(lambda (y) ((voltear expt) 2 y))
(lambda (y) (expt y 2))          ; y elevado a 2: el cuadrado
```

::: solucion 5-5-20
:::

**Tres trampas.**

- **El orden de `componer`.** `(componer car (seccion-izquierda - 0))` aplica primero la resta, a la
  lista entera: es un error. La misma pieza en el otro orden es correcta.
- **`-` ya cambia el signo.** `(componer - car)` es correcta sin ninguna sección: `-` con un solo
  argumento da el opuesto. Un problema puede tener más de una respuesta correcta.
- **Voltear dos veces.** `(voltear (voltear expt))` recibe los argumentos, los da vuelta y los vuelve
  a dar vuelta: es `expt` otra vez. Lo mismo pasa con `(seccion-izquierda (voltear -) 0)`: calcula
  $x - 0$, que no cambia nada.

En la tercera función, `(seccion-izquierda < 10)` es la pregunta $10 < x$, «mayor que 10», aunque se
lea «menor que 10» de izquierda a derecha. La que pregunta $x < 10$ fija el segundo argumento de
`<`: con `voltear`. Y la última expresión compone dos filtros: primero deja los números, después los
menores que 10. En una lista de números el primero no quita nada, así que da la función pedida.

**Ambigüedades.** «Correcta» se juzga con los datos de la función pedida: una lista de números en la
primera y la tercera, un número en la segunda. Con una lista que mezcla números y símbolos, la
expresión con el filtro de `number?` daría un valor y la otra correcta, un error: fuera de esos
datos, dejan de ser la misma función.

**Lo que Verificar no ve.** En **A** la clasificación se corrige con la respuesta guardada, sin
evaluar nada. **B** es la comprobación que hace el intérprete: cada fila aplica una de las
expresiones a un dato.

**Referencias.** `componer` y la asociatividad están en el ejemplo [5-5-componer](./seccion-5-5.md);
las secciones, en [5-3-secciones](./seccion-5-3.md); `voltear`, en el ejercicio 5-3-04; y `filtrar`,
en [5-4-filtrar](./seccion-5-4.md). El ejercicio 5-3-17 decide cuándo una `lambda` es una sección, y
el 5-5-05 escribe funciones con estas mismas piezas.

## Ejercicio 5-5-21 — Las combinaciones de car y cdr con componer {#ejercicio-5-5-21}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `(cadr-compuesta '(a b c))` | `b` | `car` después de `cdr` |
| `(cddar-compuesta '((a b c) d))` | `(c)` | `car` da `(a b c)`; dos `cdr`, `(c)` |
| `((selector-de 'caddr) '(a b c d))` | `c` | `car` después de dos `cdr` |
| `((selector-de 'cdr) '(a b))` | `(b)` | una sola letra: `cdr` |

**A. El nombre ya es la composición.** Las letras de `cadr` se leen de izquierda a derecha, `a` y
`d`, y en `componer` también se escribe primero la función de la izquierda: `cadr` es
`(componer car cdr)`, con las letras en el mismo orden. La de la derecha se aplica primero, en el
nombre y en `componer`. Para tres niveles se compone una letra con una combinación de dos que ya
está escrita: `caddr` es `car` seguida de las letras `dd`, `(componer car cddr-compuesta)`, y
`cddar` es `cdr` seguida de `da`, `(componer cdr cdar-compuesta)`. Así, cada combinación nueva
cuesta un `componer`, y con las 4 de dos niveles se arman las 8 de tres y las 16 de cuatro.

Una versión que falla da vuelta el orden: `(define cadr-compuesta (componer cdr car))` es la `cdar`.
Con `'(a b c)` da un error, porque `car` da el símbolo `a`, y `cdr` de un símbolo no existe; con
un árbol de pares da otro valor. Las pruebas comparan cada combinación con la primitiva de R5RS
sobre un árbol de pares completo de cuatro niveles, donde todas las combinaciones están definidas y
dan valores distintos.

**B. De las letras a la función.** Primero, los datos: `(symbol->string 'caddr)` es `"caddr"`, y
`(string->list "caddr")` es `(#\c #\a #\d #\d #\r)`. Se salta la `c` con `cdr`, y se recorren las
letras que siguen hasta la `r`. Los casos salen de la letra:

- **`#\r`:** no queda nada por aplicar. La función de «ninguna letra» devuelve su argumento: la
  identidad, `(lambda (x) x)`.
- **`#\a`:** `car`, aplicado **después** de lo que digan las letras siguientes:
  `(componer car (selector-de-letras (cdr letras)))`.
- **`#\d`:** lo mismo con `cdr`.

La recursión sigue el orden de las letras y `componer` pone cada una a la izquierda de las
siguientes, como en el nombre:

```scheme sin-ejecutar
(selector-de 'cadr)
(selector-de-letras '(#\a #\d #\r))
(componer car (selector-de-letras '(#\d #\r)))
(componer car (componer cdr (selector-de-letras '(#\r))))
(componer car (componer cdr (lambda (x) x)))     ; car después de cdr
```

::: solucion 5-5-21
:::

**Ambigüedades.** El enunciado asegura que el nombre es válido: empieza con `c`, termina con `r` y
entre ellas solo hay `a` y `d`. Con otro símbolo, `selector-de` trata como `cdr` cualquier letra que
no sea `a`, o se queda sin letras antes de la `r` y da un error. Los nombres se escriben en
minúsculas: `(symbol->string 'CADR)` puede dar `"CADR"` o `"cadr"` según el intérprete, y el código
del curso va siempre en minúsculas.

**Lo que Verificar no ve.** Que **A** use `componer` y no nombre la lista, y que **B** componga
funciones en lugar de aplicar las letras al dato: las pruebas comparan valores, y la versión
nombrando el dato de abajo también las pasa. Tampoco ve si se usaron las primitivas de R5RS dentro
de la solución: `(define cadr-compuesta cadr)` pasa todas las pruebas de esa función.

**Otras soluciones.** Al revés: cada combinación es la **última** letra aplicada primero, seguida de
las demás (`caddr` es `cadr` después de `cdr`). En **B**, la composición se arma con un acumulador
que empieza en la identidad: cada letra que se lee se compone a la **derecha** de lo acumulado,
porque se aplica antes que las que ya se leyeron. Es un proceso iterativo, de la sección 3.7.

::: solucion 5-5-21 por-la-derecha
:::

Sin `componer`: cada combinación con su dato nombrado, y `selector-de` devuelve una `lambda` que
aplica las letras al dato, de la última a la primera. Recorre las letras en cada aplicación, en
lugar de armar la función una sola vez.

::: solucion 5-5-21 nombrando-el-dato
:::

**Referencias.** Las combinaciones de `car` y `cdr` se presentan en la sección 1.3, y los
selectores `segundo` y `tercero`, en el ejercicio 3-1-02; `componer` y su asociatividad, en el
ejemplo [5-5-componer](./seccion-5-5.md), y `sin-los-dos-primeros` y `tercero` con `componer`, en el
ejercicio 5-5-04. El ★ 5-5-01 arma con `encadenada` la composición de una lista de funciones, que es
otra forma de escribir **B**: la lista de las funciones de las letras, al revés.

## Ejercicio 5-5-22 — Las funciones que dan m {#ejercicio-5-5-22}

**Ejemplos primero.** Con `f` igual a `abs`, `n` igual a −3 y `m` igual a 3, cada función de la
lista da:

| g | (g −3) | (abs (g −3)) | ¿Es 3? |
|---|---|---|---|
| `sucesor` | −2 | 2 | no |
| `cuadrado` | 9 | 9 | no |
| `doble` | −6 | 6 | no |
| `abs` | 3 | 3 | sí |
| `-` | 3 | 3 | sí |

Quedan `abs` y `-`. Una lista de procedimientos no se puede escribir de modo que se lea (Hoot y
Racket los escriben distinto), así que para verla se aplica cada uno a un valor:
`(map (aplicacion-a 10) …)` da `(10 -10)`.

**A. Un valor que espera una función.** Hasta ahora, una función recibía un dato y se la aplicaba a
él. `aplicacion-a` da vuelta los papeles: el dato `n` queda fijo y la función es el argumento. Es una
fábrica, como `mayor-que` en la sección 5.3: `(aplicacion-a 3)` guarda el 3, y cada vez que recibe
una función, la aplica a 3. Por eso `(map (aplicacion-a 4) (list sucesor cuadrado))` da `(5 16)`:
es la construcción del ejemplo [5-5-construccion](./seccion-5-5.md), con la lista de funciones
como dato.

**B. Primero, nombrando `g`.** La pregunta que se hace a cada función de la lista es
`(lambda (g) (equal? (f (g n)) m))`:

::: solucion 5-5-22 con-lambda
:::

**Después, sin nombrar `g`.** Leída de adentro hacia afuera, la pregunta le hace tres cosas a `g`:
la aplica a `n`, aplica `f` al resultado y lo compara con `m`. Son tres funciones en fila:
`(aplicacion-a n)`, `f` y `(igual-a m)`. La pregunta es su composición, con la primera a la
derecha:

```text
((componer (igual-a 3) (componer abs (aplicacion-a -3))) -)
= ((igual-a 3) (abs ((aplicacion-a -3) -)))
= ((igual-a 3) (abs (- -3)))
= ((igual-a 3) 3)
= #t
```

::: solucion 5-5-22
:::

**Una versión que falla.** Con `f` a la derecha de `(aplicacion-a n)`,
`(componer (igual-a m) (componer (aplicacion-a n) f))`, la pregunta le aplica `f` a `g`: `(abs -)`
es un error, porque `abs` espera un número y recibe un procedimiento.

**La misma idea en Haskell.** La fuente es de una guía en Haskell, donde la composición es `.` y
`($ n)` es la sección de la aplicación, la `aplicacion-a n` de aquí:

```haskell
funcionesQueDan f gs n m = filter ((== m) . f . ($ n)) gs
```

**Ambigüedades.** «Igual» se pregunta con `equal?`, a través de `igual-a`, así que `m` puede ser un
número, un booleano o una lista: `(funciones-que-dan length (list cdr reverse) '(a b c) 3)` deja
`reverse`. Si ninguna función da `m`, el resultado es `()`. Una función que aparece dos veces en la
lista queda dos veces.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si hay `lambda`, y la alternativa
`con-lambda` pasa igual. Las pruebas aplican el resultado, porque comparar procedimientos con
`equal?` solo dice si son el mismo objeto.

**Otras soluciones.** Con `componer` adentro de la `lambda`: para cada `g`, la composición de `f`
con `g`, aplicada a `n`. Es la forma más cercana al enunciado, f(g(n)):

::: solucion 5-5-22 compuesta-g
:::

**Referencias.** `igual-a` y las fábricas son de la sección 5.3; la construcción, del ejemplo
[5-5-construccion](./seccion-5-5.md), es `map` de `(aplicacion-a x)` sobre una lista de funciones.

## Ejercicio 5-5-23 — Consultas sobre productos {#ejercicio-5-5-23}

**Ejemplos primero.** Con la `gondola` del bloque:

| Llamada | Valor |
|---|---|
| `((consulta even? (lambda (x) (* 10 x))) '(1 2 3 4))` | `(20 40)` |
| `((consulta negative? abs) '(-3 5 -1 0))` | `(3 1)` |
| `(nombres-de-accesibles gondola)` | `("galletitas" "fideos" "sal")` |
| `(precios-de-marcas-conocidas gondola)` | `(("yerba" 3200) ("aceite" 4100) ("fideos" 1100))` |
| `(marcas-de-livianos gondola)` | `(tres-rios sin-marca)` |

**Primero, nombrando los datos.** Cada consulta, escrita sola, es un `map` después de un `filtrar`,
como las de la sección 5.4:

```scheme sin-ejecutar
(define (nombres-de-accesibles productos)
  (map producto-nombre
       (filtrar (lambda (x) (< (producto-precio x) 2000)) productos)))
```

Las tres tienen la misma forma, y solo cambian dos cosas: la pregunta del filtro y la función del
`map`. Es la receta de abstracción de la sección 5.2: lo que cambia pasa a ser un parámetro.

**A. La consulta general.** `consulta` recibe las dos cosas que cambian y devuelve la función de la
lista. Como `mayor-que` en la sección 5.3, `p` y `f` quedan guardados en la `lambda` que se
devuelve: `(lambda (l) (map f (filtrar p l)))`. También es una tubería de dos etapas, el filtro con
`p` fijo y el `map` con `f` fijo, que se escribe con `componer`: es la alternativa `con-componer`, de
abajo.

**B, C y D. Una consulta para cada pedido.** Cada una se define dándole a `consulta` sus dos
argumentos, sin nombrar la lista:

- **B.** La pregunta es «el precio es menor que 2000»: `producto-precio` y después
  `(seccion-derecha < 2000)`. La función es `producto-nombre`.
- **C.** La pregunta busca la marca en `marcas-conocidas` con `memq`, que compara símbolos y
  devuelve una cola o `#f`; para `filtrar` una cola cuenta como verdadero. La función arma la lista
  `(nombre precio)` con una construcción, `(construccion producto-nombre producto-precio)`, como la
  tabla de alumnos del ejemplo [5-5-construccion](./seccion-5-5.md).
- **D.** La misma forma que **B**, con el peso y la marca.

```text
(nombres-de-accesibles (list (crea-producto "sal" 'sin-marca 600 250)))
= (map producto-nombre (filtrar (componer (seccion-derecha < 2000) producto-precio) …))
= (map producto-nombre (list (crea-producto "sal" 'sin-marca 600 250)))
= ("sal")
```

**Una versión que falla.** Con el `map` antes del filtro, `(lambda (l) (filtrar p (map f l)))`, el
predicado recibe lo que dio `f`, no el producto: en `nombres-de-accesibles`, `producto-precio`
recibe una cadena, como `"yerba"`, y da un error.

::: solucion 5-5-23
:::

**Ambigüedades.** «Accesible» y «liviano» necesitan un número, y el enunciado los fija: menos de
2000 pesos y menos de 500 gramos. Un producto de 2000 justos no es accesible, y uno de 500 gramos no
es liviano; las pruebas lo comprueban. Una marca repetida en **D** aparece repetida, una vez por
producto: si se quisieran las marcas sin repetir, haría falta una etapa más, la de quitar los
repetidos de la sección 3.8.

**Lo que Verificar no ve.** Que **B**, **C** y **D** usen `consulta` y no nombren la lista: las
pruebas comparan valores, y la versión con un parámetro pasa igual.

**Otras soluciones.** `consulta` como composición de dos secciones, y las preguntas escritas con
`lambda`, que algunos leen mejor que las composiciones:

::: solucion 5-5-23 con-componer
:::

**Referencias.** Las consultas de la sección 5.4 (`de-origen` en la solución del ejercicio 5-4-03)
eran un filtro y un `map` escritos cada vez; `consulta` los junta una vez para todas. El
registro sigue la barrera de la sección 4.1. El proyecto del capítulo 8, una base de datos, vuelve
sobre consultas como estas.

## Ejercicio 5-5-24 — Números dibujados {#ejercicio-5-5-24}

**A. Diez casos.** Un `cond` con una cláusula por cifra; la última puede ser `else`, porque el
enunciado promete que `d` está entre 0 y 9. Con `if` anidados harían falta nueve niveles: para eso
está `cond` (sección 1.6).

**B. Separar la última cifra.** Ejemplos primero:

| `n` | `(quotient n 10)` | `(remainder n 10)` |
|---|---|---|
| 143 | 14 | 3 |
| 14 | 1 | 4 |
| 1 | — | — (una sola cifra) |

El dibujo de 143 es el de 14 con el de 3 a la derecha, y el de 14 es el de 1 con el de 4 a la
derecha. Los cuatro pasos:

1. Un ejemplo: el dibujo de 143.
2. La estructura: un número de una cifra (menor que 10) es el caso base; si no, es el cociente por
   10, con una cifra menos, seguido del resto.
3. El resultado con el cociente: el dibujo de 14.
4. Cómo se combina: `lado-a-lado`, con el cociente **a la izquierda**, porque la cifra del resto es
   la última.

Escrito al revés, `(lado-a-lado (imagen-de-cifra (remainder n 10)) (imagen-de-numero (quotient n
10)))`, 143 se dibuja como 341. Los ceros de adentro no necesitan un caso aparte: 100 es 10 y
después 0, y 10 es 1 y después 0.

**C. Un separador.** Sin separación, los dibujos se pegan y 2026 no se lee:

```text
############
..##.#..##..
####.#######
#..#.##..#.#
############
```

La columna de puntos, `separador`, es una imagen de 1 de ancho por 5 de alto, y va entre el dibujo
del cociente y el de la última cifra. Un número de una cifra no lleva separador. Así, 2026 queda:

```text
###.###.###.###
..#.#.#...#.#..
###.#.#.###.###
#...#.#.#...#.#
###.###.###.###
```

::: solucion 5-5-24
:::

**Lo que Verificar no ve.** Que `imagen-de-cifra` use un `cond`, y que `imagen-de-numero` use
`quotient` y `remainder`: la alternativa de abajo no usa ninguno de los dos y da los mismos
valores.

**Otras soluciones.** Sin `cond` ni aritmética: los diez dibujos en una lista, y `list-ref` toma el
de la posición `d`; las cifras salen de la cadena que da `number->string`. Con todas las imágenes
en una lista, `(apply map string-append imagenes)` las pone lado a lado de una vez: `map` con
varias listas (sección 1.8) junta el primer renglón de cada una, después el segundo, y así. Para
espaciar, `intercalada` pone el separador entre cada imagen y la siguiente.

::: solucion 5-5-24 con-cadena
:::

**Referencias.** `lado-a-lado` es el del ejemplo [5-5-colchas](./seccion-5-5.md), y la misma
separación de cifras con `quotient` y `remainder` es la de los ejercicios 1-8-06 (cantidad de
cifras) y 3-6-43 (un número como cadena). La unión de varias
imágenes en una sola, que aquí hace `apply map string-append`, la hace en la sección 5.6 un
plegado con `lado-a-lado`.

## Ejercicio 5-5-25 — Curvas como listas de puntos {#ejercicio-5-5-25}

**Ejemplos primero.** Una curva se aplica como cualquier función:

| Llamada | Valor |
|---|---|
| `(parabola 1/2)` | `(1/2 . 1/4)` |
| `(recta 1/2)` | `(1/2 . 1/2)` |
| `(muestras parabola 2)` | `((0 . 0) (1/2 . 1/4) (1 . 1))` |
| `(largo-aproximado parabola 1)` | `1.4142135623730951`: la diagonal del cuadrado, $\sqrt 2$ |

**A. Las muestras.** La muestra número `k` está en $t = k/n$, para `k` de 0 a `n`: un `map` sobre
`(intervalo 0 n)` con la función `k ↦ (curva (/ k n))`. Son `n + 1` puntos para `n` tramos, como
los postes de un alambrado. Con `n` entero, `(/ k n)` es un racional exacto, y las muestras de la
parábola salen exactas.

**B. El largo, por tramos.** Se mide la poligonal que une las muestras. Cada tramo va de un punto
al siguiente, y `map` con dos listas los recorre juntos: la lista sin el último y la lista sin el
primero, que tienen el mismo largo. La primera versión que se suele escribir pasa `puntos` y
`(cdr puntos)`:

```scheme sin-ejecutar
(map distancia puntos (cdr puntos))
```

Las dos listas tienen largos distintos, y R5RS no dice qué hace `map` en ese caso: un intérprete
puede dar un error, y otro, cortar en la más corta. Por eso `sin-el-ultimo`. La suma es
`(apply + …)`, como `suma` del ejemplo [5-5-a-nivel-de-funciones](./seccion-5-5.md).

Con más tramos, la poligonal se pega a la curva y el largo se acerca al verdadero (para la parábola,
1.4789…): con 4 tramos da 1.4743, y con 100, 1.47894. Un segmento recto da su largo exacto con
cualquier cantidad de tramos. `sqrt` da números inexactos, y las pruebas los comparan con
`probar-aprox`.

**C. Una interpolación para todo.** Interpolar números es $(1 - t) \cdot a + t \cdot b$: con
$t = 0$ da $a$, y con $t = 1$, $b$. Para puntos es lo mismo coordenada a coordenada; para curvas,
lo mismo punto a punto. Las tres cuentas tienen la misma forma, y lo único que cambia es qué
significan «sumar» y «multiplicar por un número». Es la receta de abstracción de la sección 5.2:
lo que cambia pasa a ser parámetro, y `interpolador` recibe las dos operaciones y devuelve la
función de interpolación.

Para los números, las operaciones son `+` y `*`, y `entre-numeros` es `(interpolador + *)`, sin
nombrar los datos. Para los puntos hacen falta `suma-de-puntos` y `punto-escalado`. Para las curvas,
la suma y el producto se llevan a las funciones, como `producto-de` en el ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md): la suma de dos curvas es la curva que en cada `s`
vale la suma de sus puntos. Con eso, `entre-curvas` devuelve una curva, que se puede muestrear:
a mitad de camino entre la parábola y la recta, en $s = 1/2$, está el punto `(1/2 . 3/8)`, entre
`(1/2 . 1/4)` y `(1/2 . 1/2)`.

**D. Cambiar de escala.** Un `x` del intervalo de `a` a `b` está en la proporción
$\frac{x - a}{b - a}$ del camino; el resultado está en la misma proporción del camino de `c` a `d`,
y eso es `entre-numeros`. Si `c` es mayor que `d`, la escala se da vuelta: es lo que pasa en una
pantalla, donde la `y` crece hacia abajo, y `(cambio-de-escala -1 1 200 0)` lleva el borde de
arriba, 1, al renglón 0. La función devuelve una función, y las pruebas guardan dos escalas a la
vez, para comprobar que cada una conserva sus datos.

`grafico` convierte una función en una curva: el parámetro `t` recorre de 0 a 1, `x` recorre de
`a` a `b` en la misma proporción, y el punto es `(x . (f x))`. Así, los puntos de una función para
graficarla son `(muestras (grafico f a b) n)`: dos funciones del ejercicio, compuestas.

::: solucion 5-5-25
:::

**E. Filtrar y marcar.** Un punto es visible si su `x` está entre las `x` de las dos esquinas y su
`y`, entre las `y`: `<=` con tres argumentos dice las dos cosas de una vez. `marcas-del-eje` es una
recursión que avanza `paso` y se detiene cuando pasa de `hasta`; con pasos racionales, como 1/4,
la última marca cae justo en 1.

**Ambigüedades.** «Dentro del rectángulo» podría excluir los bordes; el enunciado los incluye.
`marcas-del-eje` con `desde` mayor que `hasta` no da ninguna marca. Con `paso` 0 no terminaría:
el enunciado supone un paso positivo.

**Lo que Verificar no ve.** Que `entre-numeros`, `entre-puntos` y `entre-curvas` se definan con
`interpolador`: la alternativa de abajo las escribe una por una y pasa las mismas pruebas.

**Otras soluciones.** Cada interpolación escrita para su tipo, y las muestras y el largo con
recursión. `entre-numeros` como $a + t \cdot (b - a)$ da lo mismo que $(1 - t) \cdot a + t \cdot b$
con números exactos; con inexactos, las dos cuentas pueden diferir en la última cifra.

::: solucion 5-5-25 sin-interpolador
:::

**Referencias.** La distancia es la del ejercicio 1-5-03, y `filtrar`, la de la sección 5.4. Un
largo es una suma de una lista, y la sección 5.6 escribe esa suma como un plegado. Las curvas
como funciones vuelven en la sección 5.7, con otros datos hechos de funciones.

## Ejercicio 5-5-26 — Aplicar en una posición y por pares consecutivos {#ejercicio-5-5-26}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(aplicada-en - '(7 -3 5) 1)` | `(-7 -3 5)` |
| `(aplicada-en - '(7 -3 5) 3)` | `(7 -3 -5)` |
| `(aplicada-en - '(7 -3 5) 4)` | `(7 -3 5)`: no hay posición 4 |
| `(aplicadas-en-cada-posicion - '(7 -3 5))` | `((-7 -3 5) (7 3 5) (7 -3 -5))` |
| `(mapeo-de-consecutivos - '(10 4 1 0))` | `(6 3 1)`: 10 − 4, 4 − 1, 1 − 0 |
| `(mapeo-de-consecutivos cons '(a b c))` | `((a . b) (b . c))` |
| `(mapeos-sucesivos (list abs -) '(7 -3))` | `((7 3) (-7 -3))` |

**A. Contar hacia abajo.** Los casos salen de la lista y de `n`. Con la lista vacía no hay nada que
cambiar: `'()`. Si `n` es 1, el elemento es el primero: `(cons (f (car l)) (cdr l))`, y el resto
queda como estaba. Si no, el primero queda, y la posición `n` de `l` es la posición $n - 1$ de su
`cdr`. El diseño en cuatro pasos, con `(aplicada-en - '(7 -3 5) 2)`:

1. La respuesta esperada es `(7 3 5)`.
2. `n` no es 1: el primero, 7, no cambia; el resto es `(-3 5)`.
3. Se supone que `(aplicada-en - '(-3 5) 1)` ya da `(3 5)`.
4. Se pega el 7 adelante: `(7 3 5)`.

**Una versión que falla.** Con `(map (lambda (x) (if (= x (list-ref l (- n 1))) (f x) x)) l)` se
cambian todos los elementos **iguales** al de la posición `n`: `(aplicada-en - '(4 4 4) 2)` da
`(-4 -4 -4)`. `map` no sabe en qué posición está cada elemento: la posición es un dato que hay que
llevar, y la recursión lo lleva en `n`.

**B. Una fábrica.** `transformacion-en` no hace nada nuevo: guarda `n` y `f` en una `lambda` que
espera la lista. Es la sección de `aplicada-en` que fija los dos últimos argumentos, aunque no en el
orden de `seccion-izquierda` ni de `seccion-derecha`.

**C. Una posición por elemento.** Las posiciones son `(intervalo 1 (length l))`, y cada una da una
lista: `map` sobre las posiciones, con la transformación de cada posición aplicada a la misma `l`.

```scheme sin-ejecutar
(map (lambda (n) ((transformacion-en n f) l)) (intervalo 1 (length l)))
```

**D. Vecinos.** Con menos de dos elementos no hay ningún par de vecinos: `'()`. Si no, `f` del
primero y el segundo, y lo mismo con el `cdr`, que empieza en el segundo: cada elemento del medio
participa de dos pares, uno con el anterior y otro con el siguiente.

**E. Una lista por paso.** `mapeo-encadenado` del ★ 5-5-01 da solo el resultado final. Para tener
los pasos, la recursión recorre las funciones y lleva la lista del paso anterior: la primera función
se aplica a `l`, la segunda a lo que dio la primera, y así. Con una lista vacía de funciones no hay
pasos. El último paso es `(mapeo-encadenado fs l)`.

::: solucion 5-5-26
:::

**Ambigüedades.** La cátedra no dice qué pasa con una posición que no existe; aquí la lista queda
igual. En D, con un solo elemento no hay pares y el resultado es vacío. En E, la lista original no
es un paso: hay tantas listas como funciones.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si C está escrita sin recursión, con
`map` y `transformacion-en`.

**Otras soluciones.** C es una construcción, de esta sección: una transformación por posición, todas
aplicadas a la misma lista. `(seccion-derecha transformacion-en f)` es, para cada posición `n`, la
transformación de esa posición, y `apply construccion` las junta. D con `map` de dos listas: `l` sin
el último y `l` sin el primero tienen el mismo largo, y `map` aplica `f` a los elementos de la misma
posición de las dos, como las primeras diferencias de MacLennan en el ejercicio 5-5-07.

::: solucion 5-5-26 con-construccion
:::

**Referencias.** El ★ 5-5-01 resuelve los ejercicios vecinos de la misma guía de la cátedra,
`aplica-mapeo` y `aplica-filtro`. La construcción es del ejemplo [5-5-construccion](./seccion-5-5.md)
y `map` de varias listas, de la sección 5.1.

## Ejercicio 5-5-27 — Imágenes por paso de mensajes {#ejercicio-5-5-27}

**Cómo se lee el bloque.** `linea` es el modelo: devuelve una `lambda` que espera un mensaje y lo
compara con `eq?` contra los tres que conoce. Con `'ancho` y `'alto` responde un número; con
`'dibujo` responde **otra** función, la que recibe el medio. Por eso `dibujo-en` tiene dos pares
de paréntesis: `((imagen 'dibujo) medio)` primero pide la función y después la aplica.

La imagen no sabe qué es una figura: le pide al medio un segmento con `segmento-en`, y lo que el
medio devuelva es lo que queda en la lista. Con `medio-lista`, cada figura es una lista con su
nombre y sus puntos; con otro medio podría ser cualquier otra cosa (el ejercicio 5-5-28 escribe uno
que da una letra por figura).

**A. El triángulo lleno.** Es `linea` con tres puntos en lugar de dos y `triangulo-en` en lugar de
`segmento-en`. Lo nuevo es la comprobación: un punto es válido si sus dos coordenadas están entre
−1 y 1, y `<=` con tres argumentos lo dice de una vez. Se comprueba al construir la imagen, no al
dibujarla: un triángulo inválido ni siquiera llega a ser una imagen, y `triangulo-lleno` da `#f`.
El libro llama a `error` en ese caso; aquí, sin efectos, el valor `#f` avisa, como el `(o-falso
imagen)` de la firma.

**B. El espejo.** Un espejo vertical deja la altura de cada punto y da vuelta su posición de
izquierda a derecha: el punto `(x . y)` pasa a `(ancho − x . y)`. Igual que `girada-derecha`, la
imagen reflejada no dibuja nada por su cuenta: le pide a la original que se dibuje en un medio
transformado, que mueve cada punto antes de pasarlo al medio verdadero.

La versión que se suele escribir primero usa el lado de las imágenes básicas:

```scheme sin-ejecutar
(lambda (p) (crea-punto (- lado-basico (punto-x p)) (punto-y p)))
```

Pasa las pruebas con imágenes básicas, que miden 100, y falla con una agrandada: el espejo de
`(a-escala 2 raya)` tiene que usar su ancho, 200. Por eso la transformación pregunta
`(ancho imagen)`.

Otra versión que falla dibuja la original en el medio verdadero y después intenta dar vuelta las
figuras de la lista. Eso supone que las figuras son listas de puntos, y solo con `medio-lista` lo
son: con otro medio las figuras pueden ser cualquier cosa. La transformación tiene que ocurrir
**antes** de que el medio vea los puntos.

**C. A escala.** Lo mismo con otra transformación, `(x . y)` a `(k·x . k·y)`, y otro tamaño:
el ancho y el alto se multiplican por el factor.

::: solucion 5-5-27
:::

**El orden de los medios.** Cada transformación agrega un medio encima del que recibe. En
`(reflejada (girada-derecha cuna))`, la reflejada le da a la girada un medio que refleja, y la
girada le da a `cuna` un medio que gira encima de ese. El vértice `(50 . 100)` de `cuna` pasa
primero por el giro y después por el espejo:

```dot
digraph {
  rankdir=LR;
  node [shape=box, fontsize=12];
  edge [fontsize=11];
  cuna [label="cuna"];
  giro [label="medio de girada-derecha\n(x . y) -> (y . 100 - x)"];
  espejo [label="medio de reflejada\n(x . y) -> (100 - x . y)"];
  lista [label="medio-lista"];
  cuna -> giro [label="(50 . 100)"];
  giro -> espejo [label="(100 . 50)"];
  espejo -> lista [label="(0 . 50)"];
}
```

Es una composición: el punto que llega al medio verdadero es (espejo ∘ giro)(p), y la transformación
de la imagen de más afuera se aplica última. Por eso reflejar la girada no es lo mismo que girar
la reflejada, y una prueba compara las dos.

**Lo que Verificar no ve.** Que `reflejada` y `a-escala` usen `medio-transformado`: las pruebas
comparan las figuras que dan. Sí ve que la transformación se haga antes de llegar al medio: una
prueba usa otro medio, que de cada figura anota solo un vértice.

**Otras soluciones.** Las imágenes `girada-derecha`, `reflejada` y `a-escala` tienen la misma
forma: un tamaño nuevo y un dibujo en un medio transformado. Es la receta de abstracción de la
sección 5.2, e `imagen-transformada` recibe lo que cambia:

::: solucion 5-5-27 con-transformada
:::

**Referencias.** Las colchas de texto del ejemplo [5-5-colchas](./seccion-5-5.md) giraban una lista
de cadenas; aquí se gira una imagen que se dibuja: la misma operación con otra representación. Las
imágenes y los medios como procedimientos que reciben un mensaje son datos hechos de funciones, el
tema de la sección 5.7. El ejercicio 5-5-28 apila estas imágenes y rearma el molinete.

## Ejercicio 5-5-32 — Tipos de combinadores {#ejercicio-5-5-32}

**Los tipos de $I$, $K$ y $S$.** El tipo de una función sale de lo que hace con sus argumentos,
mirando una aplicación por vez, como con las firmas de la sección 2.4:

- `i` devuelve lo que recibe: $I : \alpha \to \alpha$.
- `k` recibe `x`, de tipo $\alpha$, y devuelve una función que ignora su argumento, de cualquier
  tipo $\beta$, y da `x`: $K : \alpha \to (\beta \to \alpha)$.
- En `s`, `z` es de tipo $\alpha$. `(y z)` aplica `y` a `z`: `y` es de tipo $\alpha \to \beta$.
  `((x z) (y z))` aplica `x` a `z`, y el resultado, a un $\beta$: `x` es de tipo
  $\alpha \to (\beta \to \gamma)$. Entonces

$$S : (\alpha \to \beta \to \gamma) \to (\alpha \to \beta) \to \alpha \to \gamma$$

con la flecha que asocia a la derecha, como en el cálculo lambda: $\alpha \to \beta \to \gamma$ es
$\alpha \to (\beta \to \gamma)$. En la notación del curso van todos los paréntesis.

**El tipo de una aplicación.** Para `(s k)`, el tipo del argumento de `s`,
$\alpha \to \beta \to \gamma$, tiene que ser el de `k`, $\alpha' \to \beta' \to \alpha'$. Se igualan
las partes: $\alpha = \alpha'$, $\beta = \beta'$ y $\gamma = \alpha'$. Lo que queda del tipo de `s`
es

$$S\,K : (\alpha \to \beta) \to (\alpha \to \alpha)$$

que en el curso es `'((a -> b) -> (a -> a))`. Del mismo modo, `(k i)` es
$\beta \to (\alpha \to \alpha)$: `k` recibe `i`, y devuelve la función que ignora otro argumento y da
`i`. Con las variables nombradas en orden, `'(a -> (b -> b))`.

**Dos términos, una forma reducida.** $S\,K\,y \to_\beta \lambda z.K\,z\,(y\,z) \to_\beta \lambda z.z$,
y también $K\,I\,y \to_\beta I = \lambda z.z$. Los dos se reducen a $\lambda y.\lambda z.z$, que es
`(lambda (y) (lambda (z) z))`, de tipo `'(a -> (b -> b))`. Pero `(s k)` **no** tiene ese tipo: su
primer argumento tiene que ser una función. La forma reducida tiene tipos que el término original no
tenía. Al revés no pasa: si un término tiene un tipo, lo que sale de reducirlo lo tiene también.

**$S\,I\,I$ no tiene tipo.** `(((s i) i) x)` es `((i x) (i x))`, que es `(x x)`: `x` se aplica a sí
misma. Si `x` tuviera tipo $\alpha$, por ser una función tendría que ser $\alpha = \alpha \to \beta$, y
ningún tipo es igual a una flecha que lo contiene. Por eso `(((s i) i) ((s i) i))` no termina: es el
término $\Omega$, sin forma normal, que no tiene tipo. Que los términos con tipo siempre terminen es
un teorema del cálculo lambda con tipos simples.

**Dos términos propios.** En `(lambda (x) (lambda (y) ((y x) x)))`, `y` recibe `x` y, con lo que
devuelve, otra vez `x`: `y` es de tipo `(a -> (a -> b))`, y el tipo es
`'(a -> ((a -> (a -> b)) -> b))`. En `(lambda (f) (lambda (x) (f (f x))))`, `f` recibe su propio
resultado, así que su argumento y su resultado son del mismo tipo: `'((a -> a) -> (a -> a))`.

**Tipos de una aplicación.** En `(((lambda (x) (lambda (y) (y x))) "sol") string-length)`, `x` recibe
`"sol"`: `cadena`. `y` recibe `string-length`: `(cadena -> natural)`. El valor es `(y x)`, un
`natural`: 3.

**Ahora al revés: del tipo, el término.** En los dos casos, el tipo dice qué argumentos llegan y
qué hay que devolver, y hay una sola manera de armarlo con lo que se tiene.

**A.** `tuberia` recibe `f : a -> b`, después `g : b -> c`, y tiene que dar una función de `a` en
`c`. Con un `x : a`, el único `b` es `(f x)`, y el único `c`, `(g (f x))`. Es `componer` con los
argumentos al revés y de a uno, la tubería que se lee de izquierda a derecha.

**B.** `recuperada` recibe `h : ((a -> b) -> b) -> b` y tiene que dar una función de `a` en `b`.
Con un `x : a`, el único que da un `b` es `h`, que pide una función de tipo `(a -> b) -> b`: una que
recibe una `f : a -> b` y da un `b`. Con `x` a mano, esa función es «aplicar a `x`»:
`(lambda (f) (f x))`.

**Una versión que falla.** En A, `(lambda (x) (f (g x)))` aplica `g` primero: es `componer`, y con
`sucesor` y `cuadrado` da 10 en lugar de 16. Su tipo no es el pedido, sino
`(b -> c) -> ((a -> b) -> (a -> c))`.

::: solucion 5-5-32
:::

**Ambigüedades.** Un tipo tiene muchos nombres: `'(b -> (a -> b))` también es el tipo de `k`. Por eso
el enunciado fija el orden de las variables, `a`, `b`, `c`… según aparecen. «Tiene ese tipo» quiere
decir que el tipo dado sale del más general cambiando variables por tipos, no que sea el más general.

**Lo que Verificar no ve.** Las pruebas aplican `tuberia` y `recuperada` a datos: no ven sus tipos.
Las filas de tipos comparan la lista escrita con la del archivo: un tipo correcto con las variables
en otro orden cuenta como distinto.

**La misma idea en Haskell.** El intérprete de Haskell deduce estos tipos solo:

```haskell
s x y z = x z (y z)
k x y = x
-- :t s k                         s k :: (a -> b) -> a -> a
-- :t \f g x -> g (f x)           (a -> b) -> (b -> c) -> a -> c
-- :t \x -> x x                   error: no se puede construir el tipo infinito
```

**Otras soluciones.** Con los combinadores también se escribe la composición: $S\,(K\,S)\,K$ recibe
`g`, después `f`, y da `g` después de `f`, porque $S\,(K\,S)\,K\,g\,f\,x = S\,(K\,g)\,f\,x = g\,(f\,x)$.
`tuberia` es esa composición con los argumentos cambiados de lugar.

::: solucion 5-5-32 con-s-y-k
:::

**Referencias.** Las firmas son de las secciones 2.4 y 2.8, y las firmas como dato, del ejercicio
5-1-17. El capítulo 6 estudia el cálculo lambda: los términos, la reducción $\beta$, $\Omega$ y las
formas normales (6.4 y 6.5), y la recursión sin nombres (6.7), que en el cálculo con tipos simples
no se puede escribir.

## Ejercicio 5-5-28 — Apilar y resumir imágenes {#ejercicio-5-5-28}

**A. Apilar es engañar a la de arriba.** Las dos imágenes se dibujan en el mismo medio, pero la de
arriba no sabe que va arriba: dibuja sus puntos con `y` desde 0, como siempre. El truco es darle
un medio transformado que sube cada punto el alto de la de abajo, `(x . y)` a
`(x . y + alto abajo)`. Con `cuna` sobre `raya`, el vértice `(50 . 100)` de `cuna` llega al medio
como `(50 . 200)`.

| Pregunta | Respuesta de `(apilada arriba abajo)` |
|---|---|
| `'ancho` | el ancho de cualquiera de las dos (son iguales) |
| `'alto` | la suma de los dos altos |
| `'dibujo` | las figuras de arriba, en el medio que sube, seguidas de las de abajo |

La comprobación de los anchos se hace al construir, como en `superpuesta`: si no coinciden, el
resultado es `#f` y no una imagen. Un `#f` no responde mensajes: si se lo apila otra vez, la
pregunta `(ancho #f)` intenta aplicar `#f` y da un error. Es el precio de devolver `#f` en lugar de
detenerse con `error` como el libro.

**B. El código de 5-5-10, otra vez.** `media-vuelta`, `girada-izquierda`, `lado-a-lado` y
`molinete` se escriben igual que en el ejercicio 5-5-10, letra por letra: solo usan `apilada` y
`girada-derecha`, y no saben cómo está hecha una imagen. Allí una imagen era una lista de cadenas;
aquí es un procedimiento que se dibuja. Al cambiar la representación, solo cambian las dos
primitivas, y todo lo que se construyó encima sigue sirviendo. Es la barrera de abstracción de la
sección 4.1, ahora con funciones.

Lo único nuevo es la comprobación de los altos en `lado-a-lado`: girada, una imagen de alto
distinto tiene un ancho distinto, y `apilada` daría `#f`; preguntar antes evita girar un `#f`.

::: solucion 5-5-28
:::

**C. Un medio que resume.** `medio-resumen` responde a los mismos mensajes que `medio-lista`,
pero sus funciones ignoran los puntos y devuelven un símbolo. `resumen` es dibujar en ese medio:
`(dibujo-en imagen medio-resumen)`. Ninguna imagen cambió para eso: cada una le pide figuras al
medio, y el medio decide qué es una figura. En el libro, el resumen se muestra con `display`;
aquí es el valor, la lista de símbolos.

La curva C de nivel $n$ tiene $2^n$ segmentos, porque cada nivel superpone dos curvas del anterior:
la de nivel 3 da ocho `l`, y la de nivel 6, 64. Los medios transformados no agregan figuras: el
molinete de `(superpuesta raya cuna)` da cuatro veces `l t`.

**Lo que Verificar no ve.** El orden de las figuras de `lado-a-lado` y `molinete` no está fijado:
las pruebas comparan las figuras sin mirar el orden. Tampoco ve que esas cuatro funciones sean las
del ejercicio 5-5-10 sin cambios; la alternativa de abajo escribe `lado-a-lado` de otra manera.

**Otras soluciones.** `lado-a-lado` sin girar, con la misma idea que `apilada` de costado: la de la
derecha se dibuja en un medio que corre cada punto el ancho de la izquierda. Con ella, el molinete
se arma por columnas. Es más directa y no da cuatro vueltas por imagen; la de la solución muestra
que no hace falta.

::: solucion 5-5-28 sin-girar
:::

**Referencias.** El molinete con listas de cadenas es el del ejercicio 5-5-10, y las colchas de
cualquier tamaño, las del 5-5-11: con este `apilada` y este `lado-a-lado`, `columna`, `colcha` y
`damero` también funcionan sin cambios. La representación de los datos por procedimientos que
reciben mensajes vuelve en la sección 5.7.

## Ejercicio 5-5-29 — Componer tablas y funciones {#ejercicio-5-5-29}

**Ejemplos primero.** Con `t = ((1 . uno) (2 . dos))`:

| Llamada | Valor | Qué es |
|---|---|---|
| `(composicion abs -)` | el procedimiento $x \mapsto \lvert -x \rvert$ | procedimiento |
| `(composicion - '((a . 1) (b . 2)))` | `((a . -1) (b . -2))` | tabla |
| `(composicion t '((x . 2) (y . 3) (z . 1)))` | `((x . dos) (z . uno))`: el 3 no es clave de `t` | tabla |
| `((composicion t length) '(p q))` | `dos` | procedimiento |
| `((composicion t length) '())` | error: 0 no es clave de `t` | procedimiento |

**Por qué una tabla, y cuándo no.** Una tabla es una función con el dominio a la vista: sus claves.
«`f` después de `g`» tiene el dominio de `g`, o parte de él. Si `g` es una tabla, ese dominio se
conoce y el resultado puede ser otra tabla, con las mismas claves (o menos). Si `g` es un
procedimiento, sus argumentos posibles no se pueden enumerar, y el resultado solo puede ser otro
procedimiento.

**A. Los valores, transformados.** Cada par `(clave . valor)` pasa a `(clave . (f valor))`: un `map`
sobre los pares, con una `lambda` que arma el par nuevo. Ninguna clave se pierde.

**B. La tabla, como procedimiento.** `assoc` da el par de la clave, o `#f` si no está. El `cdr` del
par es el valor, y el `cdr` de `#f` es un error: justo lo que se pide fuera del dominio. No se puede
devolver `#f` cuando la clave falta, porque `#f` puede ser un valor de la tabla, como en la tabla
`asistio` de la sección 3.9.

**C. Un caso por combinación.** Con `procedure?` sobre `f` y sobre `g` salen cuatro casos:

| `f` | `g` | Resultado |
|---|---|---|
| procedimiento | procedimiento | `(componer f g)` |
| procedimiento | tabla | `(tabla-transformada f g)` |
| tabla | procedimiento | `(componer (funcion-de-tabla f) g)` |
| tabla | tabla | `(compuesta f g)` |

En el tercer caso, la tabla se vuelve un procedimiento con B, y la composición es la de siempre.

**Una versión que falla.** Si el tercer caso se escribe como el segundo, con los papeles cambiados,
`(tabla-transformada g f)`, el resultado aplica `g` a los valores de `f`: «`g` después de `f`», al
revés. Con `t` y `length` da error, porque `length` recibe los símbolos `uno` y `dos`.

**D. La liquidación, sin nombrar los datos.** Se arma de adentro hacia afuera:

- `(composicion tarifas legajos)`: de legajo a nombre, de nombre a tarifa. Las dos son tablas, y el
  resultado también: `((101 . 1500) (102 . 1800))`. El legajo 103, `carla`, no tiene tarifa y queda
  afuera.
- La tarifa de un par `(legajo . horas)` es la tarifa de su `car`: `(composicion tarifa-por-legajo
  car)`, una tabla después de un procedimiento, que da un procedimiento. Las horas son el `cdr`, y
  el pago es el producto de las dos: `(producto-de (composicion tarifa-por-legajo car) cdr)`.
- De cada par, la construcción da la lista `(nombre pago)`: el nombre es
  `(composicion legajos car)`. Y `(seccion-izquierda map …)` lo hace con cada par de la semana.

```scheme sin-ejecutar
(pago '(102 . 8))
⇒ (* ((composicion tarifa-por-legajo car) '(102 . 8)) (cdr '(102 . 8)))
⇒ (* (tarifa de 102) 8)
⇒ (* 1800 8)
⇒ 14400
```

Es el razonamiento de MacLennan con su nómina: el nombre de un empleado es «nombre después del
registro después del primero», y el pago, una construcción de ese nombre y el sueldo.

::: solucion 5-5-29
:::

**Ambigüedades.** Con dos tablas, una clave de `g` cuyo valor no es clave de `f` queda afuera, como en
3-9-29: la composición está definida en menos puntos. Con una tabla después de un procedimiento,
ese punto da error, porque el resultado es un procedimiento y no tiene cómo «quedar afuera». Una
tabla con la misma clave dos veces vale por su primer par (sección 3.9), y `assoc` encuentra ese.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si D está escrita sin `lambda`.

**Otras soluciones.** Dos tablas se componen también con A y B: primero se quitan de `g` los pares
cuyo valor no es clave de `f`, con `filtrar`, y a los que quedan se les transforma el valor con la
función de `f`. Y los dos casos con un procedimiento a la derecha se juntan en uno: si `f` es una
tabla, se la vuelve procedimiento, y se compone.

::: solucion 5-5-29 filtrando-antes
:::

**Referencias.** Las tablas, `valor-de` y `assoc` son de la sección 3.9, y la composición de dos
tablas, del ejercicio 3-9-29. `producto-de` y el sueldo a nivel de funciones son del ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md); el ejercicio 5-5-18 sigue con la nómina de MacLennan.

## Ejercicio 5-5-30 — Un truco de cartas generalizado {#ejercicio-5-5-30}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(colocadas '(() () ()) 'x 'y 'z)` | `((x) (y) (z))` |
| `(colocadas '((a b) (c)))` | `((a b) (c))`: sin cartas |
| `(repartida 4 '(a b c d e f g h))` | `((a e) (b f) (c g) (d h))` |
| `(elegidas '(a b c d) tercero segundo cuarto primero)` | `(c b d a)` |
| `(elegidas '(1 2 3))` | `()` |
| `(montones-ordenados '(a b c d e f) segundo primero tercero)` | `((b e) (a d) (c f))` |
| `(juntada '((b e) (a d) (c f)))` | `(b e a d c f)` |
| `(par-del-monton 'e '((b e) (a d) (c f)))` | `(1 . 3)` |

**A. Argumentos sueltos.** Con `(colocadas montones . cartas)`, las cartas llegan juntas en una lista,
como los argumentos de `construccion` en el ejemplo [5-5-construccion](./seccion-5-5.md). Cada carta
va sobre el montón de su posición: `map` de dos listas con `cons`, `(map cons cartas montones)`. Sin
cartas, en cambio, `map` recibiría una lista vacía y otra que no lo es, y R5RS pide listas del mismo
largo: ese caso va aparte, y devuelve los montones como estaban.

`repartida` sigue el molde de la fuente, una recursión sobre las cartas. Con `n` cartas o más, las
`n` primeras van una a cada montón, **encima** del reparto del resto. El diseño en cuatro pasos, con
`(repartida 2 '(a b c d))`:

1. La respuesta esperada es `((a c) (b d))`: `a` y `c` al montón 1, `b` y `d` al 2.
2. Las dos primeras cartas son `a` y `b`; el resto, `(c d)`.
3. Se supone que `(repartida 2 '(c d))` ya da `((c) (d))`.
4. `a` va encima del primero y `b` del segundo: `(colocadas '((c) (d)) 'a 'b)`.

Las cartas están en una lista, `(primeros n cartas)`, y `colocadas` las quiere sueltas: `apply` las
pasa como argumentos, después de los montones, `(apply colocadas montones (primeros n cartas))`. Sin
cartas, el reparto es una lista de `n` montones vacíos.

**B. Una construcción de selectores.** `elegidas` aplica cada selector a la misma lista: es
`(map (lambda (selector) (selector lista)) selectores)`, la construcción de la sección con los
selectores. Para ordenar los montones, primero se reparte en tantos montones como selectores hay, y
después se eligen: `(apply elegidas montones selectores)`, otra vez `apply` para pasar los selectores
sueltos.

**C.** `(apply append montones)`: `append` recibe cualquier cantidad de listas.

**D. Contar montones.** Se recorren los montones con un `let` con nombre que lleva la posición, desde
1, hasta el que tiene la carta, con `member`. El total es el largo de la lista de montones. Si la
carta no está en ningún montón, la recursión llega a la lista vacía y da error: el espectador eligió
una carta de la baraja.

**Por qué el mago acierta.** Una carta que está a profundidad $d$ de su montón (contando desde 0) y
en el montón $c$ de $n$, en una baraja de 48, queda en la posición $(c - 1) \cdot \frac{48}{n} + d$
al juntar. Al repartir de nuevo en $m$ montones, va a la profundidad que es el cociente de su
posición por $m$. En el truco de 4, 3 y 4 montones, eso da, al final, la posición

$$(c_3 - 1) \cdot 12 + (c_2 - 1) \cdot 4 + (c_1 - 1)$$

donde $c_1$, $c_2$ y $c_3$ son los montones que dijo el espectador: cada reparto empuja el número del
montón anterior una «cifra» más abajo, como en un sistema de numeración de bases 4, 3 y 4. Es la
cuenta de `adivinada`. No importa en qué orden se juntan los montones: el espectador dice el
número del montón **después** de ordenarlos. Lo que importa es que el producto de las tres
cantidades de montones sea 48: con 2, 4 y 6 también funciona, y con 2, 3 y 4, que dan 24, no. La
fuente pide que las cantidades sumen 11, pensando en 4, 3 y 4; pero 2, 3 y 6 también suman 11, su
producto es 36, y el mago acierta solo 3 de las 48 cartas.

::: solucion 5-5-30
:::

**Ambigüedades.** La fuente no dice qué pasa con una cantidad de cartas que `n` no divide: aquí es una
precondición. En D, la carta tiene que estar en algún montón.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `colocadas`, `elegidas` y
`juntada` evitan la recursión. Sí juegan el truco entero con las 48 cartas, en tres órdenes de
repartos.

**Otras soluciones.** `elegidas` es, literalmente, una construcción aplicada a la lista. Y el reparto
se puede armar montón por montón: el montón $j$, contando desde 0, tiene las cartas de las posiciones
$j$, $j + n$, $j + 2n$…, que `salteadas` toma de a una cada `n`. Así `repartida` es un `map` sobre
los montones, sin `colocadas`.

::: solucion 5-5-30 con-construccion
:::

**Referencias.** Las listas de parámetros con punto son de la sección 1.5, y `apply`, de la 5.1. La
construcción, del ejemplo [5-5-construccion](./seccion-5-5.md); `primeros` e `intervalo`, de las
secciones 3.3 y 3.6. `aleatorio`, de la biblioteca del curso, podría mezclar la baraja antes del
primer reparto, pasando la semilla como en el ejercicio 5-3-25.

## Ejercicio 5-5-31 — El selector de una posición {#ejercicio-5-5-31}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((selector-del-valor 5 '(1 2 (3 4 5) 6 7)) '(a b (c d e) f g))` | `e` |
| `((selector-del-valor 'sol '(sol luna)) '(1 2))` | `1`: el selector es `car` |
| `(selector-del-valor 9 '(1 (2 3)))` | `#f` |
| `(arbol-de-caminos 2 "")` | `(("aa" . "ad") "da" . "dd")` |
| `(nombre-de-cxr cadr)` | `cadr` |
| `(nombre-de-cxr (lambda (x) (caar (cddr x))))` | `caaddr` |
| `(nombre-de-cxr (selector-del-valor 5 '(1 2 (3 4 5) 6 7)))` | `caddaddr` |

**A. Un selector que crece mientras se baja.** Los casos salen de la forma de la estructura, como en
las funciones de la sección 4.5:

- si la estructura **es** el valor, no hay que dar ningún paso: el selector es la identidad,
  `(lambda (x) x)`;
- si es un par, el valor está en el `car` o en el `cdr`. Si la búsqueda en el `car` da un selector
  `s`, el selector de la estructura entera es «primero `car`, después `s`»: `(componer s car)`. Si
  no, lo mismo con el `cdr`;
- si es otro átomo, el valor no está: `#f`.

El diseño en cuatro pasos, con el valor `x` y la estructura `((a x))`:

1. La respuesta esperada es la función que, de `((p q))`, da `q`: `cadar`.
2. La estructura es un par. En su `car`, `(a x)`, está `x`.
3. Se supone que la búsqueda de `x` en `(a x)` ya da su selector, `cadr`.
4. El selector de la estructura entera es `cadr` después de `car`: `(componer cadr car)`, que es
   `cadar`.

Un selector es un procedimiento, y cualquier procedimiento cuenta como verdadero en un `if`: la
respuesta «no está» tiene que ser `#f` para que se distinga, como en `(o-falso t)` de la sección 5.2.

**Una versión que falla.** Con `(componer car s)` en lugar de `(componer s car)`, el selector aplica
`s` primero, a la estructura de afuera. Con `'(sol luna)` y `'sol` no se nota, porque `s` es la
identidad; con el ejemplo, `((selector-del-valor 5 '(1 2 (3 4 5) 6 7)) '(a b (c d e) f g))` da error: los
pasos salen al revés, empieza por el último, un `car`, que da `a`, y el `cdr` de `a` no existe. La
composición se lee de derecha a izquierda: lo que se hace primero va a la derecha.

**B. Un árbol que recuerda el camino.** Con profundidad 0, el árbol es la hoja: el camino hecho
hasta ahí. Si no, un par: en el `car`, el árbol del camino con una `a` más; en el `cdr`, con una `d`.

**C. Leer el camino.** La función recibe el árbol de profundidad 8 y da lo que hay al final de su
camino. Si da $k$ pasos:

- con $k = 8$, llega a una hoja, la cadena de sus 8 pasos;
- con $k < 8$, llega a un subárbol de profundidad $8 - k$. Todas sus hojas empiezan con los $k$
  pasos; la de más a la izquierda, por ejemplo, sigue con $8 - k$ letras `a`. Bajando por los `car`
  hasta ella y contando los pasos, $h$, se sabe cuántas letras quitar del final: el camino son las
  primeras $8 - h$.

En el nombre, las letras van al revés que en el camino: `cadr` aplica primero `cdr`, y su camino es
`"da"`. Con `(lambda (x) (caar (cddr x)))`, el resultado es el subárbol al que se llega por
`cdr`, `cdr`, `car`, `car`; su profundidad es 4, su hoja de más a la izquierda es `"ddaaaaaa"`, y
sus primeras 4 letras, `"ddaa"`, dadas vuelta, son `aadd`: el nombre es `caaddr`.

::: solucion 5-5-31
:::

**Ambigüedades.** A supone que el valor está una sola vez; si está dos, se elige el que aparece
primero, buscando primero en el `car`. Con `equal?`, una estructura puede tener valores escondidos:
`'()` está al final de cada lista, como `cdr` de su último par, y `(selector-del-valor '() '(1 2))` da
`cddr`. C funciona con hasta 8 pasos; con 9, la función le pediría el `car` a una cadena y daría
error. El límite es una elección: un árbol más hondo admite nombres más largos, pero su tamaño se
duplica con cada nivel.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si C aplica la función al árbol o
la reconoce de otra manera, por ejemplo comparándola con una lista de funciones conocidas (lo que,
además, no serviría con una `lambda`: dos procedimientos no se pueden comparar con `equal?`).

**Otras soluciones.** A se puede hacer en dos pasos: primero se busca el **camino**, la lista de
`car` y `cdr` en el orden en que se aplican, y después se arma el selector con la `encadenada` del ★
5-5-01. Y en C, la profundidad y la hoja se pueden buscar por separado.

::: solucion 5-5-31 con-el-camino
:::

**Referencias.** Las S-expresiones y los árboles de pares son de la sección 4.5, y `encadenada`, del
★ 5-5-01. El ejercicio 5-5-21 hace lo contrario de C: del nombre de una c…r, como símbolo, arma la
función.
