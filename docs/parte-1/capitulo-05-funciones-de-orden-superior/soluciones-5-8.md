---
search: false
---

# Soluciones de la sección 5.8

Soluciones de los ejercicios de la sección «[5.8 Funcionales recursivos](./seccion-5-8.md)» del
[capítulo 5](./index.md): el ★ del texto y los de su [práctica](./practica-5-8.md), en el orden de
la práctica.

## Ejercicio 5-8-01 — repetida por composición {#ejercicio-5-8-01}

**Ejemplos primero.** Con el doble, `f` = `(lambda (x) (* 2 x))`, y partiendo de 1:

| Llamada | Qué hace | Valor |
|---|---|---|
| `((repetida f 0) 1)` | nada: cero veces | `1` |
| `((repetida f 1) 1)` | `(f 1)` | `2` |
| `((repetida f 2) 1)` | `(f (f 1))` | `4` |
| `((repetida f 3) 1)` | `(f (f (f 1)))` | `8` |

Cada fila agrega una `f` por fuera de la anterior: aplicar `f` tres veces es aplicarla una vez al
resultado de aplicarla dos veces.

**Diseño desde los tipos.** `repetida` devuelve una función `(a -> a)` en todos los casos, así que
cada caso tiene que dar una función, no un valor.

- **Caso base, n = 0.** Aplicar `f` cero veces deja el argumento como está: la función que se
  devuelve es `identidad`, de tipo `(a -> a)`. No es `(constante x)`, que no tiene ningún `x` para
  fijar, ni el número 0.
- **Caso recursivo.** Se supone que `(repetida f (- n 1))` ya da la función que aplica `f` n − 1
  veces. Para aplicarla n veces falta una `f` más, después: eso es componer, `(componer f (repetida f
  (- n 1)))`. `componer` recibe dos funciones `(a -> a)` y devuelve otra del mismo tipo, así que el
  tipo cierra.

::: solucion 5-8-01
:::

La sustitución de `(repetida f 3)` muestra la composición que se arma, antes de recibir ningún
número:

```scheme sin-ejecutar
(repetida f 3)
(componer f (repetida f 2))
(componer f (componer f (repetida f 1)))
(componer f (componer f (componer f (repetida f 0))))
(componer f (componer f (componer f identidad)))
```

Aplicada a 1, la `identidad` lo deja igual y las tres `f` lo duplican: 8. A diferencia de la
`repetida` del ejemplo 5-8-version-repetida, que guarda `f` y `n` y cuenta solo cuando llega el
argumento, esta arma toda la cadena de composiciones primero.

**Versiones que fallan.** Con el caso base `(constante 0)` en lugar de `identidad`, toda repetición
termina en 0: `((repetida f 3) 1)` da 0 en lugar de 8, porque la función de más adentro descarta el
argumento. Con el caso base `f` (pensando que «cero veces» no puede pasar), `(repetida f 0)` aplica
`f` una vez, y `(repetida f 3)`, cuatro: la prueba de cero repeticiones lo descubre. Y escribir
`(f (repetida f (- n 1)))` le aplica `f` a una **función**: con el doble, `(* 2 procedimiento)` es un
error.

**Qué comprueba Verificar.** Verificar aplica la función que devuelve `repetida` con funciones distintas (el doble,
`car`, `cdr`, una resta, `string-append`), con 0, 1 y 1000 repeticiones, y guarda dos funciones
repetidas a la vez para ver que cada una conserva su `f` y su `n`. Dos pruebas repiten funciones
repetidas: `n` veces después de `m` veces es `m + n` veces, y repetir `m` veces la función repetida
`n` veces es aplicarla `m · n` veces.

**Lo que Verificar no ve.** Que la solución use `componer` y no una `lambda`: las pruebas comparan
valores, y la versión con `lambda` también las pasa.

**La tabla.** Las filas usan la `repetida` del ejemplo, que da los mismos valores que la de este
ejercicio. Las dos últimas multiplican las veces, como en el ejercicio 5-5-13: `((repetida (repetida
sucesor 3) 4) 0)` suma 3 cuatro veces, y `((repetida (repetida cuadrado 2) 2) 2)` eleva a la cuarta
dos veces, que es elevar a la decimosexta: $2^{16} = 65536$.

**Otras soluciones.** La `f` nueva también puede ir primero: n veces es n − 1 veces después de una.
Para `repetida` da lo mismo, porque `f` compuesta con sus propias repeticiones conmuta: `f` antes de
n − 1 veces y `f` después de n − 1 veces son, las dos, n veces.

::: solucion 5-8-01 f-primero
:::

La versión de primer orden nombra el argumento de la función que se devuelve, con una `lambda` en cada
caso: es la composición escrita a mano.

::: solucion 5-8-01 con-lambda
:::

La del ejemplo 5-8-version-repetida, con el procedimiento de dos argumentos nombrado por un `define`
interno: es iterativa y no arma ninguna composición, pero recorre la cuenta cada vez que se aplica.

::: solucion 5-8-01 con-version-repetida
:::

Con n par, aplicar `f` n veces es aplicar `(componer f f)` n/2 veces. Partir a la mitad reduce la
cantidad de llamadas a `repetida` a un número del orden de $\log_2 n$, como la potencia rápida de
las secciones 2.6 y 3.10; la cantidad de aplicaciones de `f`, en cambio, sigue siendo n.

::: solucion 5-8-01 por-mitades
:::

**Referencias.** `componer` es la del ejemplo 5-5-componer, e `identidad`, la del ejemplo
5-7-constante-e-identidad, que la anunciaba como el neutro de la composición. `repetida` generaliza
`dos-veces` (ejemplo 5-1-dos-veces) y `autocompuesta` (ejercicio 5-5-04): `(autocompuesta f)` es
`(repetida f 2)`. Las veces que se multiplican, del ejercicio 5-5-13, vuelven en el capítulo 6 como
los numerales de Church del cálculo lambda. Suavizar una función n veces, del ejercicio 5-5-15, es
`(repetida (seccion-derecha suavizada h) n)`. Los ejercicios 5-8-03 y 5-8-04 estudian los
candidatos para el caso recursivo y los usos de `repetida`, y el 5-8-12 la escribe como un plegado de
naturales.

## Ejercicio 5-8-02 — Construir una lista desde los índices {#ejercicio-5-8-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(construir-lista 3 list)` | `((0) (1) (2))` |
| `(construir-lista 5 -)` | `(0 -1 -2 -3 -4)` |
| `(construir-lista 0 list)` | `()` |
| `(uno-hasta 3)` | `(1 2 3)` |
| `(reciprocos 3)` | `(1 1/2 1/3)` |
| `(matriz-identidad 3)` | `((1 0 0) (0 1 0) (0 0 1))` |

**A. Los casos, según el dato.** Lo que se recorre no es una lista sino los índices 0, 1, …, n − 1.
La primera idea es la recursión sobre `n` de la sección 2.5, en cuatro pasos:

1. **Un ejemplo:** `(construir-lista 3 list)` es `((0) (1) (2))`.
2. **Su estructura:** 3 es el sucesor de 2.
3. **El resultado para el más chico:** `(construir-lista 2 list)` es `((0) (1))`.
4. **Cómo se combina:** falta `(list 2)`, es decir `(f (- n 1))`, y va **al final**.

```scheme sin-ejecutar
(define (construir-lista n f)
  (if (= n 0)
      '()
      (append (construir-lista (- n 1) f)
              (list (f (- n 1))))))
```

Funciona, y es la alternativa `con-append` de abajo, pero cada `append` copia la lista que ya se
construyó: para `n` elementos, el trabajo crece como $n^2$. El elemento nuevo va al final porque la
recursión sobre `n` va del último índice hacia el primero.

**Un contador que sube.** Si el índice crece, cada `(f i)` va **adelante** de los que siguen, y
alcanza con `cons`. Un `define` interno, `desde`, recibe el índice actual; `n` y `f` no cambian, y
`desde` los ve porque está definido adentro, como `aplicada` dentro de `version-repetida` en el
ejemplo 5-8-version-repetida. Cuando `i` llega a `n`, no queda nada que construir.

**B. Elegir la función de los índices.** Cada lista de la parte B es `construir-lista` con la
función que lleva el índice `i` al elemento del lugar `i`:

| Lista | Elemento en el lugar `i` |
|---|---|
| `primeros-naturales` | `i` |
| `uno-hasta` | `(+ i 1)` |
| `reciprocos` | `(/ 1 (+ i 1))`: el índice 0 da 1, y no hay división por cero |
| `primeros-pares` | `(* 2 i)` |
| fila `i` de `matriz-identidad` | otra lista: en la columna `j`, 1 si `i` es `j`, 0 si no |

La matriz es una lista construida cuyos elementos son listas construidas: la `lambda` de afuera
recibe la fila `i` y la de adentro, la columna `j`. La de adentro ve la `i` de la de afuera, y por eso
cada fila sabe dónde poner su 1.

::: solucion 5-8-02
:::

**Una versión que falla.** `(construir-lista n (lambda (i) (/ 1 i)))` para los recíprocos divide por
cero en el primer elemento: los índices empiezan en 0, y la fórmula tiene que correrlos. Con
`(/ 1.0 (+ i 1))` no hay error, pero los recíprocos salen inexactos, `0.5`, `0.333…`, y la prueba
que espera `1/2` falla.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si la parte B usa
`construir-lista` y una `lambda` sin nombre, o una recursión propia. *How to Design Programs* pide
estas listas dos veces, primero con funciones auxiliares con nombre y después con `lambda`; la
`lambda` deja cada definición en una línea y no hace inventar un nombre para «el elemento del lugar
`i`».

**Otras soluciones.** La recursión sobre `n`, con `append`:

::: solucion 5-8-02 con-append
:::

Con un acumulador, desde el último índice hacia el primero: cada `(f i)` va adelante de lo ya
construido, y como se empieza por el final, la lista sale en orden. Es de cola, como las de la
sección 3.7:

::: solucion 5-8-02 de-cola
:::

Con `map` sobre `(intervalo 0 (- n 1))`, de la sección 3.6, como en la otra solución del ejercicio
5-6-03:

::: solucion 5-8-02 con-map
:::

**Desplegar.** `construir-lista` es el caso más simple de **desplegar** una lista: plegar reduce una
lista a un valor, y desplegar genera una lista desde una semilla, aquí el índice. El curso CS017 de
Brown la llama `unfold`. El recuadro de Haskell del texto de la sección muestra `unfoldr`, que
recibe la semilla y decide en cada paso si termina o da un elemento y la semilla siguiente:
`construir-lista n f` es `unfoldr (\i -> if i == n then Nothing else Just (f i, i + 1)) 0`.

**Referencias.** `construir-lista` es la parte D del ejercicio 5-6-03; los naturales como dato, de
la sección 2.5; el contador que sube con un `define` interno, del ejemplo 5-8-version-repetida.
`uno-hasta` vuelve en el ejercicio 5-8-04, escrita con `repetida`, y el ejercicio 5-8-07 construye
la lista de los iterados de una función.

## Ejercicio 5-8-03 — Candidatos para el caso recursivo {#ejercicio-5-8-03}

**Cómo se decide.** Lo que tiene que ir en el hueco sale de los tipos. `(repetida f n)` devuelve una
**función**, de modo que el hueco también tiene que valer una función, y no un número ni una lista.
Para cada candidato se hacen tres preguntas, en este orden:

1. ¿Usa algún nombre que no existe en ese lugar, o llama a algo con los argumentos equivocados? En
   el hueco existen `f`, `n`, `repetida`, `componer` e `identidad`; `x` existe solo dentro de una
   `lambda` que lo recibe, y `repetida` recibe dos argumentos. Si no, es un **error**.
2. ¿Vale una función, y esa función aplica `f` n veces? Si devuelve otra cosa, o aplica `f` una
   cantidad fija de veces, es un **valor equivocado**.
3. ¿Dónde queda la `f` nueva? Si se aplica al resultado de las n − 1 veces, como en `(f (f … x))`, es
   **correcto**; si se aplica primero, a `x`, es **orden invertido**.

Probarlo con `((repetida cuadrado 3) 2)` ayuda: el valor correcto es 256, porque 2, 4, 16, 256.

**Por qué el orden invertido da lo mismo.** Aplicar `f` después de n − 1 veces `f`, o antes, da en
los dos casos `f` aplicada n veces: la composición es asociativa, y `f` compuesta con `f` es la
misma en cualquier orden, porque las dos son `f`. Con dos funciones distintas el orden sí importa:
`(componer cuadrado sucesor)` y `(componer sucesor cuadrado)` dan 16 y 10 en 3. Por eso el ★ 5-8-01
acepta las dos, y la alternativa `f-primero` es la de orden invertido.

::: solucion 5-8-03
:::

**El candidato que siempre da la identidad.** `(repetida (componer f f) (- n 1))` parece la
alternativa `por-mitades` del ★, pero no lo es: `por-mitades` duplica la función **y divide** `n` por
2, mientras que este candidato duplica la función y **le resta 1**. Desplegado con `n` = 3:

```scheme sin-ejecutar
(repetida f 3)
(repetida (componer f f) 2)
(repetida (componer (componer f f) (componer f f)) 1)
(repetida <f ocho veces> 0)
identidad
```

La función crece, pero en `n` = 0 se descarta: la cuenta de cuántas veces se aplicó viajaba en la
función, y el caso base no la mira. La segunda tabla lo comprueba.

**La `lambda` que no aplica.** `(lambda (x) (componer f (repetida f (- n 1))))` es una función, y
por eso no da error. Pero su cuerpo no usa `x`: devuelve una composición, y una función que devuelve
una función tiene otro tipo. `((repetida-sin-aplicar cuadrado 1) 2)` es un procedimiento, el que
aplicado a 5 da 25: el 2 se perdió en el camino. El candidato correcto con `lambda` aplica la
composición a `x`, `(lambda (x) ((componer f (repetida f (- n 1))) x))`, que es la composición sola
envuelta en una `lambda`: `(lambda (x) (g x))` es la misma función que `g`.

**Referencias.** La solución del ★ 5-8-01 y sus alternativas `f-primero`, `con-lambda` y
`por-mitades`; `componer`, de la sección 5.5; `version-repetida`, que sí recibe dos argumentos, del
ejemplo 5-8-version-repetida. El ejercicio 5-8-04 sigue con los usos de `repetida`.

## Ejercicio 5-8-04 — Usos de repetida {#ejercicio-5-8-04}

**Ejemplos primero.** La lista de `uno-hasta`, vuelta por vuelta, con el paso que agrega el
siguiente al final:

| Vueltas | Lista | Su largo | Lo que agrega la vuelta siguiente |
|---|---|---|---|
| 0 | `()` | 0 | `1` |
| 1 | `(1)` | 1 | `2` |
| 2 | `(1 2)` | 2 | `3` |
| 3 | `(1 2 3)` | 3 | `4` |
| 4 | `(1 2 3 4)` | 4 | |

Y las primeras tiradas desde la semilla 2026: las caras son 6, 5, 3, 6, 5, 5, 3, 4, 2, 2, 5, 6 (las
del ejercicio 3-7-21), así que en 12 tiradas salen 3 seis, y en las 6 primeras, 2.

**A. Qué se repite.** `repetida` aplica **la misma** función una y otra vez, así que el paso no puede
saber «en qué vuelta va» por un contador: lo único que recibe es la lista. Pero la lista lo sabe: en
la vuelta `k` tiene `k` elementos, y el número que sigue es su largo más uno. Así el paso es
`(lambda (l) (append l (list (+ (length l) 1))))`, y se aplica `b` veces a `()`.

**B. Sacar lo que sobra.** De `(uno-hasta b)` sobran los `a − 1` primeros. Sacar uno es `cdr`, y
sacar `a − 1` es `(repetida cdr (- a 1))`: `repetida` también sirve para listas.

**C. El paso del experimento.** Tirar el dado cuatro veces no es `(repetida (lambda (s) (aleatorio s
6)) 4)`: la función recibe una semilla y devuelve un par, y la segunda vez recibiría ese par. Para
que una función se pueda repetir, **lo que devuelve tiene que ser de la misma clase que lo que
recibe**: su firma es `(a -> a)`. Aquí `a` es el par `(semilla . cuenta)`: el paso recibe la
semilla para tirar y la cuenta hasta ahora, y devuelve la semilla para la tirada siguiente y la
cuenta nueva. La semilla viaja dentro del par de una vuelta a la otra, y la cuenta va en el mismo par
porque es lo que el experimento quiere guardar. Al final, `cdr` toma la cuenta y descarta la semilla.

::: solucion 5-8-04
:::

**La versión de primer orden.** `cantidad-de-seises` con recursión pasa la semilla a mano, como el
`monte-carlo` del ejercicio 5-1-26: `(cantidad-de-seises (- n 1) (cdr sorteo))`. Con `repetida`,
esa parte la hace el funcional, y lo único que se escribe es una tirada. La alternativa `recursivas`
de abajo tiene las tres en su versión de primer orden.

**D. Qué funciones se pueden repetir.** La regla de C, «de un argumento, y lo que devuelve es un
argumento válido», ordena la primera tabla. `cons` recibe dos argumentos; `length`, `even?` y
`symbol->string` devuelven otra clase de valor (un número, un booleano, una cadena) que ellas mismas
no aceptan; `(lambda (s) (aleatorio s 6))` devuelve un par. Las demás aceptan su resultado para
**algún** dato: `car` solo con listas anidadas, como `((((sol))))`, y `cdr` solo con listas de cuatro
elementos o más; `list`, `not` y la función constante, con cualquiera.

**E. map con repetida.** En `(lambda (n) ((repetida sucesor n) n))`, `n` aparece dos veces: como
cantidad de veces y como valor de partida, y el resultado es `2n`. Cuando la cantidad es fija,
`(repetida sucesor 2)` ya es una función de un argumento y se pasa a `map` sin envolverla. La fila de
`aleatorio` aplicado dos veces da un error por la razón de D, y aplicado una vez no, porque todavía
no recibe su propio resultado.

**Ambigüedad del enunciado.** `enteros-entre` pide `a` ≥ 1: con `a` = 0, la cuenta de
`(repetida cdr -1)` baja de −1 sin pasar nunca por 0, y `cdr` se aplica hasta que la lista se acaba y
da un error. Con `a` = `b` + 1 da `()`, y con `a` mayor, `cdr` de la lista vacía es un error. Las pruebas usan
1 ≤ `a` ≤ `b`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones se llaman a sí
mismas. La alternativa `recursivas` también pasa.

**Otras soluciones.** Agregar adelante con `cons` es más barato que al final con `append`, que
recorre la lista entera en cada vuelta; la lista sale al revés, de `b` a 1, y se da vuelta una sola
vez. `enteros-entre` también sale de correr cada número de `(uno-hasta (+ (- b a) 1))`:

::: solucion 5-8-04 adelante-y-reverse
:::

Las versiones de primer orden, con recursión:

::: solucion 5-8-04 recursivas
:::

**Referencias.** `repetida`, del ejemplo 5-8-version-repetida y del ★ 5-8-01; `uno-hasta` con
`construir-lista`, en el ejercicio 5-8-02; `aleatorio` y la semilla que entra y sale, de la sección
1.9 y del ejercicio 3-7-21; el experimento repetido con un `let` con nombre, en el ejercicio 5-1-26,
que anunciaba esta forma de repetirlo. El ejercicio 5-8-15 pasa la semilla por una recursión que
parte un segmento.

## Ejercicio 5-8-05 — Una fábrica de acumuladores {#ejercicio-5-8-05}

**Ejemplos primero.** Las dos funciones de la sección 1.8, una después de la otra:

```scheme sin-ejecutar
(define (factorial n)
  (if (= n 0)
      1
      (* n (factorial (- n 1)))))

(define (suma-hasta n)
  (if (= n 0)
      0
      (+ n (suma-hasta (- n 1)))))
```

Lo que cambia es el 1 por el 0 y el `*` por el `+`: esos son los dos argumentos de la fábrica, y lo
que no cambia es su cuerpo.

| Llamada | Valor |
|---|---|
| `((acumulacion-hasta * 1) 4)` | `24`, que es 4 · 3 · 2 · 1 · 1 |
| `((acumulacion-hasta + 0) 4)` | `10` |
| `((acumulacion-hasta list 'fin) 2)` | `(2 (1 fin))`: se ve el anidamiento |
| `((acumulacion-de-terminos-hasta + 0 (lambda (k) (* k k))) 3)` | `14`, que es 9 + 4 + 1 + 0 |

**A. La fábrica con nombre adentro.** `acumulacion-hasta` no recibe `n`: devuelve la función que lo
recibe. Esa función se llama a sí misma con `(- n 1)`, así que necesita un nombre, y un `define`
interno se lo da, como `aplicada` dentro de `version-repetida` en el ejemplo 5-8-version-repetida:

```scheme sin-ejecutar
(define (acumulacion-hasta op inicial)
  (define (acumulada n)
    ...)
  acumulada)
```

El cuerpo de `acumulada` es la plantilla de los naturales de la sección 2.5, con `inicial` en el caso
0 y `op` en el sucesor. `op` e `inicial` no se pasan en cada llamada: `acumulada` los ve porque está
definida adentro. `factorial` y `suma-hasta` ya no se escriben con `(define (factorial n) …)`: son el
**valor** que devuelve la fábrica, y se definen como cualquier valor, `(define factorial
(acumulacion-hasta * 1))`.

**B. Un argumento más.** En la suma de cuadrados, lo que se combina con el resultado del resto no es
`n` sino `(* n n)`: el término. Agregar `termino` como argumento cambia una sola línea,
`(op (termino n) (acumulada (- n 1)))`, y la fábrica de A es la de B con la identidad como término.

::: solucion 5-8-05
:::

**Una versión más costosa.** Sin el `define` interno, la `lambda` no tiene nombre con que llamarse,
y la recursión tiene que pasar por la fábrica:

```scheme sin-ejecutar
(define (acumulacion-hasta op inicial)
  (lambda (n)
    (if (= n 0)
        inicial
        (op n ((acumulacion-hasta op inicial) (- n 1))))))
```

Esta funciona, pero en cada llamada fabrica otra vez la misma función: la recursión pasa por la
fábrica, y no por la función fabricada. El `define` interno (o un `let` con nombre, como en la
alternativa `con-lambda`) nombra la función una sola vez.

**Qué comprueba Verificar.** Verificar aplica la función que devuelve la fábrica con varias operaciones (`cons`,
`list`, `-`, `*`, `+`) y varios valores iniciales, y guarda dos fabricadas a la vez para ver que cada
una conserva su `op` y su `inicial`. Las pruebas con `cons` y `list` fijan el orden: el término de `n`
queda afuera de todo, y el valor `inicial`, en el fondo.

**Comparación con `acumulacion` del ejercicio 5-6-13.** Aquella recibe seis argumentos, `op`,
`inicial`, `termino`, `a`, `siguiente` y `b`, y devuelve el **valor** acumulado de `a` hasta `b`. Esta
recibe tres y devuelve la **función** de `n`: fija lo que se acumula y deja abierto hasta dónde, como
`repetida` fija la función y deja abierto a qué se aplica. Hay otra diferencia: `acumulacion` deja
afuera el término de `a`, el primero, y esta, el de `n`, el último. Con `+` o `*` da lo mismo, porque
son conmutativas y asociativas; con `cons`, `(30 20 10)` y `(10 20 30)` son listas distintas. La
alternativa `con-acumulacion` escribe esta con aquella, pidiendo el término de `n + 1 − i` en el
lugar `i`.

**Otras soluciones.** Primero la general, y la particular con la identidad como término:

::: solucion 5-8-05 una-con-la-otra
:::

Con una `lambda` y un `let` con nombre, sin `define` interno:

::: solucion 5-8-05 con-lambda
:::

Con `acumulacion` del ejercicio 5-6-13:

::: solucion 5-8-05 con-acumulacion
:::

**Referencias.** El factorial y `suma-hasta`, de la sección 1.8; la plantilla de los naturales, de la
sección 2.5; el `define` interno que nombra la función devuelta, del ejemplo 5-8-version-repetida;
`acumulacion`, del ejercicio 5-6-13. El ejercicio 5-8-12 escribe el mismo esquema como un plegado de
naturales, que recibe también el `n`.

## Ejercicio 5-8-06 — Mejora iterativa {#ejercicio-5-8-06}

**Ejemplos primero.** La raíz de 9 de la sección 1.8, conjetura por conjetura:

| Conjetura `e` | `e²` | ¿Dista de 9 menos de 0.001? | Mejorada: promedio de `e` y `9/e` |
|---|---|---|---|
| `1.0` | `1.0` | no | `5.0` |
| `5.0` | `25.0` | no | `3.4` |
| `3.4` | `11.56` | no | `3.0235294117647058` |
| `3.0235294117647058` | `9.1417…` | no | `3.00009155413138` |
| `3.00009155413138` | `9.00054…` | sí | |

`(raiz 9)` es `3.00009155413138`. Con el número de oro, desde el exacto 1, las conjeturas son 1, 2,
3/2, 5/3, 8/5, 13/8… (cocientes de números de Fibonacci seguidos), y `punto-fijo` se detiene en
`610/377`, la primera que dista de su imagen, `987/610`, menos de 0.00001.

**Primero, la de primer orden.** El ejemplo 5-8-metodo-de-newton ya tiene el ciclo:

```scheme sin-ejecutar
(define (mejorada-hasta buena? mejora x)
  (if (buena? x)
      x
      (mejorada-hasta buena? mejora (mejora x))))
```

Recibe tres cosas, y dos de ellas, la prueba y el paso, no cambian de vuelta en vuelta: solo cambia
la conjetura. `mejora-iterativa` separa lo fijo de lo que cambia: recibe la prueba y el paso, y
devuelve la función que solo espera la conjetura. Es la misma idea que separa `repetida` de
`version-repetida` en el ejemplo 5-8-version-repetida, o la currificación de la sección 5.3.

**A. La fábrica.** La función que se devuelve tiene que poder llamarse a sí misma con la conjetura
mejorada; un `define` interno le da nombre, como `aplicada` dentro de `version-repetida`. `buena?` y
`mejora` no se pasan en cada vuelta: `mejorada` los ve porque está definida adentro.

::: solucion 5-8-06
:::

La llamada `(mejorada (mejora x))` es lo último que hace `mejorada`: es de cola, y el proceso es
iterativo, como el de la sección 3.7. La firma `(a -> booleano) (a -> a) -> (a -> a)` dice que la
conjetura puede ser de cualquier tipo: un número, una lista (`cdr` hasta que quede uno) o lo que el
paso sepa mejorar.

**B y C. Dos usos.** En `raiz`, la prueba mira el cuadrado de la conjetura, y el paso es el
promedio de la sección 1.8. En `punto-fijo`, el paso es la misma `f`, y la prueba compara la
conjetura con su imagen. Las dos fabrican la función y la aplican en seguida al valor de partida.
`punto-fijo` devuelve la conjetura que alcanzó, no su imagen; *SICP* devuelve la imagen, que está un
poco más cerca. Es una ambigüedad del enunciado de la fuente, y aquí lo fija el enunciado.

Con el paso de la raíz cuadrada, `(lambda (y) (promedio y (/ 2 y)))`, `punto-fijo` da
`1.4142156862745097`, lo mismo que `(raiz 2)`: es la misma mejora, y las dos pruebas se cumplen por
primera vez en la misma conjetura. Esa función tiene a $\sqrt{2}$ como punto fijo porque
$\sqrt{2} = 2/\sqrt{2}$, y promediar con `y` (el *promedio amortiguado* de *SICP*) evita que las
conjeturas salten de un lado al otro sin acercarse, que es lo que pasa con `(lambda (y) (/ 2 y))`
sola: 1, 2, 1, 2…, y `punto-fijo` no termina.

Con exactos, `punto-fijo` no redondea nada: `(punto-fijo (lambda (x) (+ 1 (/ 1 x))) 1)` da
`610/377`, y con `1.0`, el mismo número como inexacto, `1.6180371352785146`.

**D. Una con la otra.** `mejorada-hasta` es la fábrica aplicada en seguida: `((mejora-iterativa
buena? mejora) x)`.

**Una versión que falla.** Comparar con `=`:

```scheme sin-ejecutar
(define (raiz-exacta x)
  ((mejora-iterativa (lambda (e) (= (* e e) x))
                     (lambda (e) (promedio e (/ x e))))
   1.0))
```

Con `(raiz-exacta 2)`, las conjeturas llegan a `1.414213562373095`, cuyo cuadrado es
`1.9999999999999996`, y el promedio la deja igual: la prueba no se cumple nunca y el programa no
termina. Por eso las pruebas con inexactos preguntan si el valor está cerca, con una tolerancia.

**Qué comprueba Verificar.** Verificar comprueba que `mejora-iterativa` devuelva un procedimiento, y lo aplica con
pruebas y pasos distintos: números que se duplican o se restan, listas que pierden su primero. Una
prueba guarda dos funciones fabricadas a la vez, para ver que cada una conserva su paso.

**Lo que Verificar no ve.** Que el proceso sea iterativo. Una prueba da cien mil pasos, pero Hoot y
Racket también admiten cien mil llamadas pendientes, así que una versión que no es de cola la pasa
igual. Tampoco ve que `raiz`, `punto-fijo` y `mejorada-hasta` usen `mejora-iterativa`: compara
valores.

**Otras soluciones.** Al revés: `mejorada-hasta` recursiva, y la fábrica, una `lambda` que espera la
conjetura y se la pasa.

::: solucion 5-8-06 con-mejorada-hasta
:::

Sin `define` interno, la función devuelta puede volver a pedirle la función a la fábrica en cada
vuelta. Sigue siendo una llamada de cola, pero arma una `lambda` nueva por cada conjetura.

::: solucion 5-8-06 pidiendo-otra-vez-la-funcion
:::

::: haskell
En Haskell, `until` es `mejorada-hasta`, con la prueba, el paso y el valor en ese orden. Como toda
función de Haskell está currificada (sección 5.3), `until buena mejora`, sin el valor, ya es
`mejora-iterativa`:

```haskell
until :: (a -> Bool) -> (a -> a) -> a -> a

puntoFijo :: (Double -> Double) -> Double -> Double
puntoFijo f = until (\x -> abs (x - f x) < 0.00001) f
```

En Scheme hacen falta dos funciones, porque una recibe tres argumentos y la otra dos.
:::

**Referencias.** `mejorada-hasta` es la del ejemplo 5-8-metodo-de-newton, que con `paso-de-newton`
halla un cero de cualquier función. La raíz de 1.8 es la del ejemplo 1-8-raiz-cuadrada. El
criterio de `punto-fijo`, dos aproximaciones seguidas que están cerca, es el de `limite` del
ejercicio 5-1-25, cuya solución anunciaba esta mejora iterativa. El ejercicio 5-8-18 escribe
`mientras`, que es `mejorada-hasta` con la prueba negada, y el 5-8-07 guarda en una lista todas las
conjeturas que aquí se descartan.

## Ejercicio 5-8-07 — Iterados {#ejercicio-5-8-07}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(iterados (lambda (k) (* 3 k)) 1 0)` | `()` |
| `(iterados (lambda (k) (* 3 k)) 1 1)` | `(1)` |
| `(iterados (lambda (k) (* 3 k)) 1 3)` | `(1 3 9)` |
| `(iterados (lambda (k) (* 3 k)) 3 2)` | `(3 9)` |
| `(iterados cdr '(a b c) 3)` | `((a b c) (b c) (c))` |

La tercera y la cuarta fila muestran la recursión: después del 1, la lista `(3 9)` son los iterados
de 3, el triple de 1, uno menos.

**A. El diseño, en cuatro pasos.**

1. **Un ejemplo:** `(iterados triple 1 3)` es `(1 3 9)`.
2. **Su estructura:** el primero es `x`, y el resto, `(3 9)`.
3. **El resultado sobre el resto:** `(3 9)` es `(iterados triple 3 2)`: los iterados de `(f x)`,
   de largo `n − 1`.
4. **Cómo se combina:** `cons` de `x` y ese resto. Con `n = 0`, la lista vacía.

La recursión es sobre `n`, como la de los naturales de la sección 2.6, y lo que cambia en cada
llamada, además de `n`, es el valor de partida.

::: solucion 5-8-07
:::

**La firma.** `f` se aplica a `x` y después a lo que devolvió: su resultado vuelve a ser su
argumento, así que `f` es `(a -> a)`, y `x`, de tipo `a`. Todos los elementos de la lista son del
tipo de `x`: `(a -> a) a natural -> (lista-de a)`, que es la fila de la tabla. Es la firma de
`repetida` con un natural más y una lista en lugar de un valor.

**B, C y D: tres usos, sin recursión propia.** Cada uso elige `f`, el valor de partida y el largo.
En `intervalo`, el paso es `sucesor` y el largo, $n - m + 1$; si `m > n`, esa cuenta es cero o
negativa, y `max` la lleva a 0: un largo negativo haría que `iterados` no llegara nunca al caso
base, porque restando 1 no se pasa por el 0.

**Lo que se aplica de más.** La solución calcula `(f x)` antes de saber si hace falta: con `n = 1`,
llama a `iterados` con `(f x)` y largo 0, que lo descarta. Si `f` no está definida para el último
valor, eso es un error que no tendría por qué estar: `(iterados cdr '(a b c) 4)` debería dar `((a b
c) (b c) (c) ())`, y la solución calcula también `(cdr '())`, que es un error. Para evitarlo, el
caso `n = 1` se puede tratar aparte; la alternativa que mapea el resto, de más abajo, no tiene el
problema, porque aplica `f` solo a los iterados que ya están en la lista. Las pruebas de Verificar
usan funciones que sirven para un valor más, así que no distinguen las dos versiones.

**La relación con `repetida`.** El elemento `k` de la lista es `f` aplicada `k` veces a `x`:
`(list-ref (iterados f x n) k)` es `((repetida f k) x)` para todo `k < n`. Una prueba de Verificar
lo comprueba para `k` de 0 a 5, con su propia repetición escrita en un `let` con nombre, para no
depender de nada del bloque.

**Lo que Verificar no ve.** Que B, C y D no se llamen a sí mismas: compara valores.

**Otras soluciones.** MacLennan da otra ecuación: los iterados de `x` son `x` seguido de `f`
aplicada a cada uno de los `n − 1` primeros iterados de `x`. Es correcta, porque aplicar `f` a la
lista $x, f(x), f^2(x), \dots$ la corre un lugar: $f(x), f^2(x), \dots$ Pero cada nivel de la
recursión recorre con `map` la lista entera, y la cantidad de aplicaciones de `f` crece como el
cuadrado de `n`.

::: solucion 5-8-07 mapeando-el-resto
:::

Con un proceso iterativo, la lista se junta al revés en un acumulador, como en la sección 3.7, y se
da vuelta al final.

::: solucion 5-8-07 de-cola
:::

Y la relación con `repetida`, tomada como definición: el elemento `k` es `((repetida f k) x)`. Cada
elemento vuelve a empezar desde `x`, así que también hace un trabajo que crece como el cuadrado de
`n`.

::: solucion 5-8-07 con-repetida
:::

::: haskell
En Haskell, `iterate f x` es la lista de **todos** los iterados, sin largo: es infinita, y se
calcula a medida que se piden sus elementos. `take n` toma los `n` primeros:

```haskell
iterate :: (a -> a) -> a -> [a]

iterados :: (a -> a) -> a -> Int -> [a]
iterados f x n = take n (iterate f x)
```

`takeWhile (/= 1) (iterate pasoDeCollatz 6)` da la sucesión de Collatz hasta antes del 1, sin saber
de antemano su largo. En Scheme, una lista infinita necesita retrasar el cálculo del resto: es el
tema del capítulo 6, con `delay` y `force`.
:::

**Referencias.** `repetida` es la del ejemplo 5-8-version-repetida y del ★ 5-8-01; `paso-de-collatz`,
del ejemplo 5-7-construccion-condicional, y la sucesión de Collatz, de la sección 2.6. El ejercicio
5-8-06 se queda solo con el último valor de una iteración, y el 5-8-02 construye una lista desde los
índices en lugar de desde el valor anterior. El ejercicio 5-8-18 escribe `iterados` con `mientras`.

## Ejercicio 5-8-08 — Ecuaciones funcionales de los plegados {#ejercicio-5-8-08}

**Ejemplos primero.**

| Llamada | Valor | La cuenta |
|---|---|---|
| `((plegar-derecha - 1) '(10 4 3))` | `8` | `(- 10 (- 4 (- 3 1)))` |
| `((reduccion-derecha -) '(10 4 3))` | `9` | `(- 10 (- 4 3))` |
| `((reduccion-izquierda -) '(10 4 3))` | `3` | `(- (- 10 4) 3)` |
| `((plegar-izquierda - 1) '(10 4 3))` | `-16` | `(- (- (- 1 10) 4) 3)` |
| `(emparejadas (cons '(a b c) '(1 2)))` | `((a . 1) (b . 2))` | |

La columna de la cuenta es la tabla del ejercicio: cada valor sale de desplegar la ecuación.

**Primero, las versiones de primer orden.** Las cuatro fábricas devuelven una `lambda` que recibe
la lista y pregunta por sus casos con `if`, como en la sección 5.6, salvo que ahora la llamada
recursiva es `((plegar-derecha f inicial) (cdr l))`: primero se arma la función y después se aplica.
`emparejadas` recibe el par de listas y para cuando alguna es vacía:

::: solucion 5-8-08 recursivas
:::

**Los casos, como piezas de una condicional.** La ecuación de `mapeo` del ejemplo tiene tres lugares,
y cada funcional los llena con otras piezas:

| Funcional | La pregunta | Si es el caso base | Si no |
|---|---|---|---|
| `mapeo f` (el ejemplo) | `null?` | `identidad` | `(producto-directo-de-pares f (mapeo f))` |
| A `plegar-derecha f inicial` | `null?` | `(constante inicial)` | f aplicada al par `(primero . resto plegado)` |
| B `reduccion-derecha f` | `(componer null? cdr)` | `car` | lo mismo, con la reducción |
| C `reduccion-izquierda f` | `(componer null? cdr)` | `car` | f aplicada al par `(reducción sin el último . último)` |
| D `plegar-izquierda f inicial` | `null?` | `(constante inicial)` | lo mismo, con el plegado |

**A.** Una lista no vacía es el par `(primero . resto)`. El producto directo de `identidad` y del
propio plegado lo lleva al par `(primero . resto plegado)`, y `(aplicada-al-par f)` junta sus dos
partes. Componer las dos cosas da el lado derecho:

```scheme sin-ejecutar
(componer (aplicada-al-par f)
          (producto-directo-de-pares identidad (plegar-derecha f inicial)))
```

En la vacía no hay nada que juntar: el resultado es `inicial`, sea cual sea la lista, y por eso la
pieza es `(constante inicial)`.

**Una versión que falla.** Copiar el caso base de `mapeo` da `identidad`, que devuelve la lista
vacía en lugar de `inicial`: `((plegar-derecha + 0) '())` da `()`, y `((plegar-derecha + 0) '(1 2))`
termina en `(+ 2 '())`, un error. En `mapeo` la vacía se transforma en la vacía; en un plegado, en el
valor de partida.

**Desplegar la ecuación.** Con f = `-` e inicial = 1, cada paso cambia `(plegar-derecha - 1)` por su
lado derecho; como la lista no es vacía, la condicional elige la tercera pieza:

```scheme sin-ejecutar
((plegar-derecha - 1) '(10 4 3))
((aplicada-al-par -) (cons (identidad 10) ((plegar-derecha - 1) '(4 3))))
(- 10 ((plegar-derecha - 1) '(4 3)))
(- 10 (- 4 ((plegar-derecha - 1) '(3))))
(- 10 (- 4 (- 3 ((plegar-derecha - 1) '()))))
(- 10 (- 4 (- 3 ((constante 1) '()))))
(- 10 (- 4 (- 3 1)))
```

y la cuenta vale 8, el valor de la primera fila de la tabla.

**Por qué la ecuación describe el plegado (ML-6.139).** El `plegar-derecha` de la sección 5.6 queda
fijado por dos ecuaciones, una por cada forma que puede tener la lista:

- `(plegar-derecha f inicial '())` es `inicial`;
- `(plegar-derecha f inicial (cons x r))` es `(f x (plegar-derecha f inicial r))`.

Aplicada a la vacía, la condicional elige `(constante inicial)`, y da `inicial`: la primera se
cumple. Aplicada a `(cons x r)`, elige la tercera pieza, que da
`((aplicada-al-par f) (cons x ((plegar-derecha f inicial) r)))`, es decir,
`(f x ((plegar-derecha f inicial) r))`: la segunda se cumple. Toda lista es vacía o es un par, y las
dos definiciones coinciden en la vacía y dan el mismo paso para un par: por inducción en el largo
(sección 3.6), coinciden en todas las listas.

**La `lambda` que demora.** Sin ella, el lado derecho se escribiría así:

```scheme sin-ejecutar
(define (plegar-derecha f inicial)
  (condicional null?
               (constante inicial)
               (componer (aplicada-al-par f)
                         (producto-directo-de-pares identidad (plegar-derecha f inicial)))))
```

En orden aplicativo, `(plegar-derecha + 0)` evalúa los argumentos de `condicional` antes de
aplicarla, y uno de ellos es otra vez `(plegar-derecha + 0)`, que vuelve a pedir lo mismo: la función
no se termina de armar nunca, antes de ver ninguna lista. Con la `lambda`, la llamada recursiva se
evalúa solo cuando hay una lista no vacía, y sobre su resto, que es más corto. Es lo mismo que pasa
con `mapeo` en el ejemplo [5-8-map-como-ecuacion](./seccion-5-8.md).

**B.** La reducción no tiene valor de partida: la lista de un elemento es la que termina, y su valor
es ese elemento. La pregunta es «¿el resto es vacío?», `(componer null? cdr)`, y la respuesta, `car`.
El resto de la ecuación es el de A. Esta es la derivación que pide ML-6.141, por analogía con la de
`reduccion-izquierda` que da MacLennan.

**C.** Por la izquierda, la última cuenta que se hace es la del último elemento: en
`(- (- 10 4) 3)` el 3 está afuera, y lo de adentro es la reducción de `(10 4)`. Entonces la lista se
parte en otro par, `(reducción sin el último . último)`, que arma `(elevada cons)` con
`(componer (reduccion-izquierda f) sin-ultimo)` y `ultimo`; `(aplicada-al-par f)` lo junta. Es la
ecuación de ML-6.140. Se demuestra como la de A: con un elemento da ese elemento, y con más,
`(f (reducción de la lista sin el último) último)`, que es como termina la cuenta de izquierda a
derecha, f(f(…f(x1, x2)…), xn).

**D.** El plegado por la izquierda es C con el caso base de A (ML-6.142): con la vacía, `inicial`;
con más, f de lo plegado sin el último y del último. Desplegada en `'(10 4 3)` con `-` y 1:

```scheme sin-ejecutar
((plegar-izquierda - 1) '(10 4 3))
(- ((plegar-izquierda - 1) '(10 4)) 3)
(- (- ((plegar-izquierda - 1) '(10)) 4) 3)
(- (- (- ((plegar-izquierda - 1) '()) 10) 4) 3)
(- (- (- 1 10) 4) 3)
```

que vale −16. El despliegue es el mismo que el de C, con una cuenta más adentro, la del inicial.

**E.** `emparejadas` es una función, no una fábrica: recibe un par de listas, y por eso se define con
`(define emparejadas …)`, sin paréntesis alrededor del nombre. Las piezas trabajan sobre ese par:
`(producto-directo-de-pares car car)` lo lleva al par de los primeros, y
`(producto-directo-de-pares cdr cdr)`, al par de los restos, que `emparejadas` vuelve a emparejar.
`(elevada cons)` pone uno adelante del otro. MacLennan habla de funciones «de varios niveles»: `car`
toma el primero de una lista, y el producto directo de dos `car` toma el primero de cada una de un
par de listas.

Aquí la `lambda` hace falta por otro motivo: al evaluar el `define`, `emparejadas` todavía no tiene
valor, y `(componer emparejadas …)` fuera de la `lambda` lo leería antes de tiempo: Racket y Hoot
dan un error de variable no definida.

::: solucion 5-8-08
:::

**Lo que Verificar no ve.** Que las ecuaciones no usen `if` ni `cond`: Verificar compara valores, y
las versiones recursivas de primer orden pasan las mismas pruebas. Tampoco ve la forma de las
expresiones de la tabla: cualquier expresión que valga 8, 9, 3 o −16 da por buena la fila, aunque no
sea la cuenta desplegada.

**La ecuación de `mapeo` que coincide con la definición (ML-6.138).** La del ejemplo devuelve la
misma lista vacía que recibe (`identidad`) y arma el resultado con el producto directo de pares. La
definición recursiva de la sección 5.1 dice otra cosa, aunque el efecto sea el mismo: para la vacía,
la lista vacía nueva, `'()`; si no, `cons` de f del primero y del mapeo del resto. Escrita con las
mismas piezas que este ejercicio, dice exactamente eso:

```scheme
; firma: (a -> booleano) (a -> b) (a -> b) -> (a -> b)
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

; firma: a -> (b -> a)
(define (constante k)
  (lambda (x) k))

; firma: (b -> c) (a -> b) -> (a -> c)
(define (componer f g)
  (lambda (x) (f (g x))))

; firma: (b c -> d) -> ((a -> b) (a -> c) -> (a -> d))
(define (elevada op)
  (lambda (f g)
    (lambda (x) (op (f x) (g x)))))

; firma: (a -> b) -> ((lista-de a) -> (lista-de b))
(define (mapeo f)
  (condicional null?
               (constante '())
               (lambda (l)
                 (((elevada cons) (componer f car) (componer (mapeo f) cdr)) l))))

((mapeo (lambda (x) (* x 10))) '(1 2 3))       ; ⇒ (10 20 30)
```

**Otras soluciones.** La versión de C recorre la lista dos veces por paso (`ultimo` y `sin-ultimo`),
así que hace una cantidad de pasos que crece con el cuadrado del largo. La reducción de la cátedra, en
el ejercicio 5-6-02, no busca el último: reemplaza los dos primeros por f de ellos. Vista como
ecuación, una lista no vacía es el par `(acumulado . resto)`, y un paso lleva `(a x . resto)` a
`((f a x) . resto)`, con las piezas de siempre. Y plegar desde `inicial` es reducir la lista con
`inicial` adelante, una composición con la sección izquierda de `cons` (sección 5.3), sin ninguna
condicional nueva:

::: solucion 5-8-08 estado-en-un-par
:::

**Referencias.** La ecuación de `mapeo` y el despliegue están en el ejemplo
[5-8-map-como-ecuacion](./seccion-5-8.md); los plegados recursivos, en la sección 5.6, y
`reduccion-izquierda`, en el ejercicio 5-6-02; la construcción condicional y `constante`, en la 5.7;
`elevada`, en el ejercicio 5-5-16. El ejercicio 5-8-09 usa un plegado por la izquierda con una pila
como acumulado.

## Ejercicio 5-8-09 — Evaluar expresiones posfijas {#ejercicio-5-8-09}

**Ejemplos primero.** La pila de `(2 3 + 4 *)` después de cada elemento, con la cima a la
izquierda:

| Elemento | Pila |
|---|---|
| | `()` |
| `2` | `(2)` |
| `3` | `(3 2)` |
| `+` | `(5)` |
| `4` | `(4 5)` |
| `*` | `(20)` |

El valor es el único número que queda: 20. Y algunas expresiones mal formadas:

| Expresión | Qué pasa | Valor |
|---|---|---|
| `(2 +)` | al `+` le falta un operando | `mal-formada` |
| `(2 3 4 +)` | quedan dos números, `(7 2)` | `mal-formada` |
| `()` | no queda ninguno | `mal-formada` |
| `(2 3 mod)` | `mod` no es un operador | `mal-formada` |

**Una ambigüedad del enunciado: qué hacer con una expresión mal formada.** Se decidió devolver un
símbolo, como en otros ejercicios del curso que avisan con un valor en lugar de fallar, y llevar el
fallo dentro de la pila como `#f` (la firma `(o-falso (lista-de numero))`), para que el plegado siga
hasta el final sin perder el aviso. Dividir por cero, en cambio, es una expresión bien formada cuya
cuenta falla: `(valor-posfijo '(4 2 2 - /))` es un error de Scheme.

**A.** `case` compara el símbolo con cada lista de casos, y el valor de la cláusula es el
procedimiento `+`, `-`, `*` o `/`, sin aplicarlo: un procedimiento es un valor (sección 5.1).

**B.** Los casos salen de la forma del elemento: un número, un operador o cualquier otra cosa. Un
operador necesita que la pila tenga dos números, es decir, que sea un par y que su `cdr` también lo
sea. Entonces el resultado reemplaza a los dos de arriba: `(cddr pila)` es lo que queda debajo.

**Una versión que falla.** Tomar la cima como primer operando:

```scheme sin-ejecutar
(cons ((operacion elemento) (car pila) (cadr pila)) (cddr pila))
```

Con `+` y `*` no se nota, pero `(10 4 -)` da −6 en lugar de 6, y `(1 2 /)`, 2 en lugar de 1/2. El
4 entró a la pila **después** que el 10, y por eso está arriba: es el segundo operando.

**C, primero con la pila como acumulador.** El acumulador de la sección 3.7: un `let` con nombre
lleva lo que falta leer y la pila. Cada vuelta procesa un elemento con `pila-despues`, y cuando la
expresión se acaba, mira cuántos números quedaron. Si la pila falla antes, para enseguida, sin leer
el resto:

::: solucion 5-8-09 pila-como-acumulador
:::

**C, con el plegado.** La vuelta del `let` con nombre es exactamente la de `plegar-izquierda`: lo
acumulado empieza en `'()`, y cada paso lo combina con el elemento siguiente, con `pila-despues`
como f. Lo que queda afuera del plegado es la mirada final a la pila. Esta es la consigna de
MacLennan (ML-6.143): una acumulación por la izquierda cuyo valor acumulado es la pila.

| Lugar en `plegar-izquierda` | Qué va |
|---|---|
| f | `pila-despues` |
| inicial | `'()`, la pila vacía |
| la lista | la expresión |

Como `#f` se arrastra de un paso al siguiente, el plegado no para cuando la pila falla: recorre el
resto de la expresión sin cambiar nada, y al final la mirada encuentra `#f`.

::: solucion 5-8-09
:::

**Lo que Verificar no ve.** Que `valor-posfijo` no tenga recursión propia: la versión con el `let`
con nombre pasa las mismas pruebas.

**Otras soluciones.** `pila-despues` recibe dos argumentos, y `condicional` arma funciones de uno.
Si se le pasa el par `(pila . elemento)`, cada pregunta y cada rama son funciones del par, y las tres
ramas quedan como una condicional dentro de otra: la que falla da la constante `#f`, la del número
apila, y la del operador opera. La versión gana nombres para cada caso (`falla?`, `apilado`,
`operado`) y pierde la lectura de corrido del `cond`:

::: solucion 5-8-09 con-condicional
:::

**Referencias.** `case` está en la sección 4.1; el acumulador y el `let` con nombre, en la 3.7;
`plegar-izquierda`, en la 5.6, y sus ecuaciones, en el ejercicio 5-8-08. El proyecto del capítulo
10 es un evaluador de expresiones: con las expresiones escritas como listas anidadas, la estructura
de la lista ya dice qué operador va con qué operandos, y no hace falta pila.

## Ejercicio 5-8-10 — Funcionales para conjuntos y tablas {#ejercicio-5-8-10}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `(conjunto-mapeo abs '(-2 1 2 -1))` | `(2 1)` | `abs` lleva −2 y 2 al mismo 2, y −1 y 1 al mismo 1 |
| `(conjunto-mapeo (lambda (x) 'cero) '(a b c))` | `(cero)` | una función constante tiene un solo valor en su imagen |
| `(conjunto-filtrado even? '(5 2 8))` | `(2 8)` | los que cumplen, como `filtrar` |
| `(tabla-mapeo - '((lunes . 3) (martes . -4)))` | `((lunes . -3) (martes . 4))` | las claves no cambian |
| `(tabla-compuesta '((1 . uno) (2 . dos)) '((a . 2) (b . 3) (c . 1)))` | `((a . dos) (c . uno))` | `b` va a 3, y 3 no es clave de la primera |

**A. La imagen.** Un conjunto es una lista, de modo que `map` ya transforma cada elemento. Lo que
`map` no hace es cuidar que el resultado siga siendo un conjunto: si `f` no es inyectiva (si lleva
dos elementos distintos al mismo valor), aparecen repetidos. `(map abs '(-2 1 2 -1))` es `(2 1 2 1)`,
una lista con repetidos, que no representa un conjunto en la segunda representación de la 3.8.
`sin-repetidos` los quita.

**B. El filtrado.** Quitar elementos de una lista sin repetidos no puede crear repetidos: cada
elemento que queda ya aparecía una sola vez. `conjunto-filtrado` es `filtrar`, sin nada más; la
respuesta a la pregunta del enunciado es «no».

**C. Una tabla es una función finita.** La tabla `t` lleva cada clave a su valor; `tabla-mapeo f t`
lleva cada clave a `f` de su valor. Es la composición de `f` con `t`, en el orden de `componer`:
primero `t`, después `f`. Cada par se rearma con su clave y el valor transformado.

**D. Dos tablas compuestas.** Ahora la función que se aplica después también es una tabla. Para
cada par `(k . v)` de `t1` hay dos casos, según los datos: `v` es clave de `t2` (entonces queda el
par `(k . valor de v en t2)`) o no lo es (entonces `k` no tiene imagen y el par no queda). Dos
funcionales se reparten el trabajo: `filtrar` deja los pares del primer caso, y `tabla-mapeo` cambia
cada valor por el que le da `t2`.

Primero la versión de primer orden, con las cuatro recursiones escritas a mano:

::: solucion 5-8-10 recursivas
:::

Cada una es una de las recursiones de los capítulos 3 y 5, con la misma forma: la vacía da `'()`,
y una lista no vacía combina lo que pasa con el primero y el resultado del resto. Los funcionales
`map` y `filtrar` ya tienen esa forma, de modo que la solución con ellos queda en una o dos líneas
cada una:

::: solucion 5-8-10
:::

**Una versión que falla.** Sin `sin-repetidos`, `conjunto-mapeo` es solo `map`, y las pruebas lo
notan: la imagen de `(1 2 3 4 5 6 7)` por el resto de dividir entre 3 tiene tres elementos, y `map`
devuelve siete. Y una `tabla-compuesta` que busca con `(valor-de v t2 #f)` y deja afuera los pares
cuyo valor es `#f` confunde «la clave no está» con «la clave está y vale `#f`»: por eso la solución
pregunta con `assoc`, que devuelve el par, y una prueba usa una tabla cuyo valor es `#f`.

**Ambigüedades.** El enunciado decide dos: qué pasa con una clave de `t1` que no tiene imagen en
`t2` (se omite, como en la composición de funciones parciales, definida donde lo están las dos) y
el orden del resultado (el de `t1`). El orden de los elementos de un conjunto no está fijado: por
eso las pruebas de `conjunto-mapeo` y `conjunto-filtrado` ordenan el resultado con `sort` antes de
comparar, o miden su largo.

**Otras soluciones.** Con un plegado por la derecha de la sección 5.6, la imagen se arma agregando
cada `(f x)` con `agregado` (sección 3.8), que no agrega lo que ya está; el conjunto sale en otro
orden, y las pruebas lo aceptan igual. Las otras tres son el mismo plegado con otra combinación:

::: solucion 5-8-10 con-plegado
:::

**Referencias.** Los conjuntos son los de la sección 3.8 (`sin-repetidos` es el ejercicio 3-8-01) y
las tablas, las de la 3.9 (ejemplo 3-9-asociacion). La 5.7 representa los conjuntos de otra manera,
como predicados (ejemplo 5-7-conjuntos-como-predicados): allí la imagen no se puede calcular, porque
un predicado no deja recorrer sus elementos, y el filtrado es la intersección con el predicado `p`.

## Ejercicio 5-8-11 — map sobre las colas {#ejercicio-5-8-11}

**Ejemplos primero.** Las colas no vacías de `(1 2 3 4)` son `(1 2 3 4)`, `(2 3 4)`, `(3 4)` y
`(4)`. `mapeo-de-colas` aplica f a cada una:

| Llamada | Valor |
|---|---|
| `(mapeo-de-colas length '(1 2 3 4))` | `(4 3 2 1)` |
| `(mapeo-de-colas car '(1 2 3 4))` | `(1 2 3 4)` |
| `(mapeo-de-colas cdr '(1 2))` | `((2) ())` |
| `(mapeo-de-colas length '())` | `()` |

Con `car`, cada cola da su primer elemento, y el resultado es la lista: `mapeo` es
`mapeo-de-colas` con f compuesta con `car`. Al revés no se puede, porque f recibe más información,
todo lo que sigue al elemento.

**Una ambigüedad del enunciado: ¿entra la cola vacía?** Las colas de una lista de n elementos son
n + 1 si se cuenta la vacía. El enunciado dice «hasta la última no vacía», como `maplist`: así f
puede pedir el `car` de cualquier cola sin preguntar. El resultado tiene tantos elementos como l.

**A.** La plantilla de `mapeo` de la sección 5.1, con un solo cambio: f recibe `l`, no `(car l)`.

| Caso | Valor |
|---|---|
| `l` vacía | `'()` |
| `l` no vacía | `(f l)` adelante de `(mapeo-de-colas f (cdr l))` |

**B, C y D.** Cada una es un `mapeo-de-colas` con la función justa: `(lambda (cola) (apply + cola))`
suma una cola (`apply` de la sección 5.1), y `length` la mide. Para D, los prefijos de `(a b c)` del
más largo al más corto son las colas de `(c b a)`, cada una dada vuelta: `(c b a)` → `(a b c)`,
`(b a)` → `(a b)`, `(a)` → `(a)`.

**Una versión que falla.** Escribir D como `(mapeo-de-colas reverse l)` da las colas de `l` dadas
vuelta, `((c b a) (c b) (c))`: son los sufijos, no los prefijos. Lo que hay que dar vuelta primero es
la lista, para que sus colas empiecen por el final.

::: solucion 5-8-11
:::

**Lo que Verificar no ve.** Que B, C y D no tengan recursión propia: Verificar compara los valores.

**Otras soluciones.** La separación en dos pasos: primero la lista de las colas, que es la de
`sufijos` del ejercicio 3-6-34 sin la vacía del final, y después `map`:

::: solucion 5-8-11 con-colas
:::

::: haskell
```haskell
import Data.List (tails)

mapeoDeColas :: ([a] -> b) -> [a] -> [b]
mapeoDeColas f xs = map f (init (tails xs))

tails [1, 2, 3]                    -- [[1,2,3],[2,3],[3],[]]
mapeoDeColas sum [1, 2, 3, 4]      -- [10,9,7,4]
[length t | t <- tails "sol", not (null t)]   -- [3,2,1]
```

`tails` devuelve todas las colas, con la vacía al final, como `sufijos` en el ejercicio 3-6-34; `init`
la saca. La tercera línea hace lo mismo con una lista por comprensión que descarta la vacía.
:::

`sumas-de-sufijos` con `mapeo-de-colas` suma cada cola desde el principio: con n números hace
n + (n − 1) + … + 1 sumas, una cantidad que crece con el cuadrado de n (sección 3.10). Pero la suma
de una cola es su primer elemento más la suma de la cola siguiente, que ya está calculada. Un plegado
por la derecha la tiene a mano, en el `car` de lo que dio el resto, y hace una suma por elemento; los
largos, lo mismo. Es `acumulados-derecha` del ejercicio 5-6-20, el `scanr` de Haskell, sin el valor
de partida del final:

::: solucion 5-8-11 sin-volver-a-sumar
:::

**Referencias.** `mapeo` es el de la sección 5.1, y `sufijos` y `prefijos`, los del ejercicio
3-6-34. McCarthy usa `maplist` para derivar sumas y productos de cualquier cantidad de términos: en
un producto, cada término se deriva con los demás fijos, y la cola dice cuál es el que se deriva.

## Ejercicio 5-8-12 — Plegar números naturales {#ejercicio-5-8-12}

**Ejemplos primero.** Un natural, mirado como la lista de sus sucesores hacia abajo:

| Llamada | Como si `3` fuera `(3 2 1)` | Valor |
|---|---|---|
| `(plegar-natural list 'fin 3)` | `plegar-derecha` de `list` | `(3 (2 (1 fin)))` |
| `(plegar-natural-izquierda list 'ini 3)` | `plegar-izquierda` de `list` | `(((ini 3) 2) 1)` |
| `(plegar-natural - 0 4)` | 4 − (3 − (2 − (1 − 0))) | `2` |
| `(plegar-natural-izquierda - 0 4)` | (((0 − 4) − 3) − 2) − 1 | `-10` |

**A. La plantilla, con los huecos como argumentos.** La sección 2.5 da la plantilla de un natural:
dos preguntas, si es 0 y si no, y en el sucesor, el valor para `(- n 1)`. El factorial y
`suma-hasta` la llenan con un valor para 0 y una manera de combinar `n` con el resultado del
anterior. Esos dos huecos pasan a ser `inicial` y `f`, como en `plegar-derecha` de la sección 5.6,
donde `f` recibe el elemento y el resultado del resto. Aquí recibe el natural y el resultado para
el anterior.

**B. Lo acumulado, como argumento.** En el plegado por izquierda, `f` se aplica **antes** de la
llamada recursiva, a lo acumulado hasta ahora y a `n`, y el resultado viaja como el `inicial` de la
llamada siguiente. Nada queda pendiente: la llamada recursiva es de cola, y el proceso es iterativo,
como en la sección 3.7.

::: solucion 5-8-12
:::

**C. Las tres, sin recursión.** El factorial combina con `*` y parte de 1; `suma-hasta`, con `+` y
de 0. La lista de 1 a `n` pide cuidado con el orden: por izquierda, el primer natural que se agrega
es `n` y el último, 1, así que agregar **adelante** con `cons` deja el 1 primero. Por derecha, con
`cons` saldría `(n … 2 1)`, al revés.

**D. `repetida` con otra mirada.** En el ★ 5-8-01, `repetida` hace una pregunta sobre `n`: si es 0,
`identidad`; si no, `(componer f (repetida f (- n 1)))`. Es la plantilla de los naturales, con
`identidad` como valor para 0 y «componer `f` con el resultado del anterior» como combinación. La
combinación recibe el natural `k` y no lo usa: lo único que importa es cuántas vueltas hay.

```scheme sin-ejecutar
(plegar-natural (lambda (k g) (componer f g)) identidad 2)
((lambda (k g) (componer f g)) 2 (plegar-natural … identidad 1))
(componer f (componer f identidad))
```

**Ambigüedad de la fuente.** El examen de COMP210 no fija el orden de los argumentos de `f` en el
plegado por izquierda. Aquí se toma el de `plegar-izquierda` de la sección 5.6: lo acumulado
primero, el natural después. Con el de `plegar-natural` (el natural primero), `uno-hasta` sería
`(plegar-natural-izquierda cons '() n)`, pero `(plegar-natural-izquierda list 'ini 3)` daría
`(1 (2 (3 ini)))` en lugar de `(((ini 3) 2) 1)`: otra función. Las pruebas con `list` y `-` fijan
el orden.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones de C y D usan los
plegados ni si `plegar-natural-izquierda` es de cola. La prueba de 10000 vueltas pasa también con un
proceso recursivo, porque Hoot y Racket admiten recursiones mucho más profundas.

**Otras soluciones.** Las de C y D con el plegado por izquierda (para el producto, la suma y la
composición de `f` consigo misma, el orden no cambia el valor), y `uno-hasta` por derecha, con
`append` al final:

::: solucion 5-8-12 por-izquierda
:::

`repetida` sin `componer`: la función que se devuelve recibe `x` y pliega los naturales con `x`
como valor inicial. Cada vuelta aplica `f` una vez más al resultado de las anteriores:

::: solucion 5-8-12 plegando-el-valor
:::

**El plegado y la fábrica.** La fábrica de acumuladores del ejercicio 5-8-05 es el plegado con `n`
sin dar: `(acumulacion-hasta op inicial)` es `(lambda (n) (plegar-natural op inicial n))`. Y la
`version-repetida` del ejemplo 5-8-version-repetida es un plegado por izquierda que no mira el
natural: `((version-repetida f) x n)` es
`(plegar-natural-izquierda (lambda (acumulado k) (f acumulado)) x n)`.

**Referencias.** Los naturales como dato, de la sección 2.5; los plegados de listas, de la sección
5.6; el proceso iterativo, de la sección 3.7; `repetida`, del ★ 5-8-01; la fábrica de acumuladores,
del ejercicio 5-8-05; `uno-hasta`, de los ejercicios 5-8-02 y 5-8-04.

## Ejercicio 5-8-13 — Instanciar un esquema general {#ejercicio-5-8-13}

**Ejemplos primero.** Las cuatro respuestas de la receta, para cada función:

| Función | `trivial?` | `resolver` | `generar` | `combinar` |
|---|---|---|---|---|
| `largo` | `null?` | `(lambda (l) 0)` | `cdr` | `(lambda (l s) (+ 1 s))` |
| `negados` | `null?` | `(lambda (l) '())` | `cdr` | `(lambda (l s) (cons (- (car l)) s))` |
| `en-mayusculas` | `null?` | `(lambda (l) '())` | `cdr` | `(lambda (l s) (cons (char-upcase (car l)) s))` |
| `mcd` | `(lambda (par) (= (cdr par) 0))` | `car` | el par `(b . resto de a entre b)` | `(lambda (par s) s)` |

**Primero de primer orden.** Las cuatro, escritas cada una con su recursión, tienen la misma forma:
un `if` que pregunta si el problema es trivial, una respuesta directa, y una llamada con un problema
más chico cuyo resultado se combina con algo del problema original.

::: solucion 5-8-13 recursivas
:::

**A. El funcional.** Las cuatro piezas que cambian pasan a ser parámetros, y lo que queda es el
esquema. La función que se devuelve se llama a sí misma con el problema generado, así que necesita
un nombre: un `define` interno, `resuelto`, como el `aplicada` de `version-repetida` (ejemplo
5-8-version-repetida).

```scheme sin-ejecutar
(define (solucion-generativa trivial? resolver generar combinar)
  (define (resuelto problema)
    (if (trivial? problema)
        (resolver problema)
        (combinar problema (resuelto (generar problema)))))
  resuelto)
```

`combinar` recibe el problema **y** la solución del chico: `negados` necesita el primero de la
lista, que el problema chico ya no tiene.

**B y C. Las instancias.** Cada fila de la tabla se pasa a `solucion-generativa`, y lo que devuelve
es la función: `largo`, `negados` y `en-mayusculas` se definen sin parámetro. `mcd` sí recibe `a` y
`b`, arma el par y le aplica la función del esquema.

::: solucion 5-8-13
:::

**La traza de `(largo '(a b))`.**

```scheme sin-ejecutar
(resuelto '(a b))
= (combinar '(a b) (resuelto (cdr '(a b))))      ; (a b) no es trivial
= (+ 1 (resuelto '(b)))
= (+ 1 (combinar '(b) (resuelto '())))
= (+ 1 (+ 1 (resolver '())))                      ; () es trivial
= (+ 1 (+ 1 0))
= 2
```

**Una versión que falla.** Un esquema cuyo `combinar` recibiera solo la solución del chico,
`(combinar (resuelto (generar problema)))`, alcanzaría para `largo` (`(lambda (s) (+ 1 s))`) y para
`mcd`, pero no para `negados`: no tendría de dónde sacar el número que cambia de signo.

**D. Estructural disfrazada.** En `largo`, `negados` y `en-mayusculas`, `trivial?` es `null?` y
`generar` es `cdr`: el problema chico no se **calcula**, se **toma** del dato, y es exactamente el
que escribe la plantilla de listas de la sección 3.1. La pregunta 5 de la receta de la 2.6, por qué
termina, no necesita un argumento: el resto de una lista es más corto. En `mcd`, el problema chico
sí se calcula con una cuenta, `(remainder a b)`, que no es una parte del par, y que termine hay que
argumentarlo: el segundo número baja en cada vuelta y nunca es negativo (sección 2.6). Que una
función estructural se pueda escribir con el esquema generativo dice que la estructural es un caso
particular: aquel en que `generar` es un selector del dato.

**Ambigüedades.** El esquema de esta versión genera **un** problema chico. Ordenar por partición
(ejemplo 3-10-rapido) genera dos, los menores y los mayores que el pivote; para ese caso, `generar`
devolvería una lista de problemas y `combinar` recibiría la lista de sus soluciones.

**Lo que Verificar no ve.** Que `largo`, `negados`, `en-mayusculas` y `mcd` no tengan recursión
propia: las pruebas comparan valores, y la versión de primer orden de arriba también pasa. Por eso
las pruebas de `solucion-generativa` la instancian con otras funciones (la suma, el factorial, las
cifras de un número), que una solución que no usa los parámetros no puede dar.

**Otras soluciones.** El esquema es también una ecuación entre funciones, como el `mapeo` del
ejemplo 5-8-map-como-ecuacion: `(solucion-generativa trivial? resolver generar combinar)` es la
construcción condicional que pregunta `trivial?`, da `resolver` en un caso y, en el otro, combina con
el resultado de la misma función. La `lambda` del tercer argumento demora la llamada a
`solucion-generativa`: sin ella, en orden aplicativo, cada llamada armaría la siguiente antes de
devolver nada, y no terminaría.

::: solucion 5-8-13 con-condicional
:::

**Referencias.** La receta de la recursión generativa y el mcd están en la sección 2.6 (ejemplo
2-6-mcd); el `define` interno que nombra la función devuelta, en el ejemplo 5-8-version-repetida.
El ejercicio 5-8-12 escribe el funcional de la recursión estructural sobre naturales, `plegar-natural`.

## Ejercicio 5-8-14 — Curvas por reescritura {#ejercicio-5-8-14}

**Ejemplos primero.** Con las reglas `'((a . (a b)) (b . (a)))`, desde `(a)`:

| Veces | Lista | Largo |
|---|---|---|
| 0 | `(a)` | 1 |
| 1 | `(a b)` | 2 |
| 2 | `(a b a)` | 3 |
| 3 | `(a b a a b)` | 5 |
| 4 | `(a b a a b a b a)` | 8 |

Cada `a` da una `a` y una `b`, y cada `b` da una `a`: las `a` de un paso son todos los símbolos del
anterior, y las `b`, sus `a`. Los largos son la sucesión de Fibonacci, la respuesta a la pregunta de
B.

**Primero de primer orden.** La reescritura es una recursión sobre la lista: la vacía da la vacía,
y una no vacía pega el reemplazo del primero (su regla, o él solo) con la reescritura del resto.
Las `n` veces son una recursión sobre `n`, que reescribe antes de bajar:

```scheme sin-ejecutar
(define (reescrita reglas l)
  (if (null? l)
      '()
      (append (valor-de (car l) reglas (list (car l)))
              (reescrita reglas (cdr l)))))

(define (reescrita-n-veces reglas n l)
  (if (= n 0)
      l
      (reescrita-n-veces reglas (- n 1) (reescrita reglas l))))
```

La solución completa de primer orden, con las curvas, está abajo, en «Otras soluciones».

**A. Con `mapeo-aplanado`.** La recursión de `reescrita` es la de `mapeo-aplanado`: aplicar a cada
elemento una función que devuelve una lista, y pegar las listas. La función es «el reemplazo de
`s`», `(lambda (s) (valor-de s reglas (list s)))`: `valor-de` busca la regla, y si no hay, el valor
por omisión es la lista con `s` solo.

**Dos versiones que fallan.** Con `map` en lugar de `mapeo-aplanado`, cada reemplazo queda como una
sublista, `((a b) (a) (a b))`, y la segunda vuelta ya no encuentra símbolos sino listas. Y con `s`
como valor por omisión en lugar de `(list s)`, `append` recibe un símbolo donde espera una lista, y
es un error.

**B. Con `repetida`.** Un paso de reescritura es una función de listas en listas, `(lambda (pasos)
(reescrita reglas pasos))`, y `repetida` la aplica `n` veces. Las reglas quedan fijas dentro de la
`lambda`: es la sección de la 5.3, con las reglas en el primer lugar.

**C. El dragón.** Desde `(x)`:

```scheme sin-ejecutar
(x)
(x derecha y)
(x derecha y derecha x izquierda y)
```

y la última reescritura, con `'((x . (avanzar)) (y . (avanzar)))`, cambia cada segmento por un paso
de la tortuga. Cada `x` y cada `y` dan una `x` y una `y`: la curva de orden `n` tiene $2^n$
segmentos y $2^n - 1$ giros.

**D. El papel plegado.** Al plegar una vez, la tira desplegada tiene un giro, `derecha`. Al plegar
una tira ya plegada, los giros que tenía aparecen dos veces: tal como estaban, y del otro lado del
pliegue nuevo, recorridos al revés y espejados, con cada giro cambiado por el otro; el pliegue nuevo
queda en el medio. Es una recursión sobre `n`, sin reescritura: `giros-del-dragon` arma la lista de
orden `n` a partir de la de orden `n − 1`. Una prueba comprueba, en el orden 5, que los giros de la
curva de C son estos; que valga para todo `n` se demuestra por inducción sobre `n` (capítulo 6).

**E y F. El copo y el árbol.** Las reglas son datos, una tabla de una fila cada una, y las dos
funciones son `reescrita-n-veces` con su punto de partida. El copo tiene $3 \cdot 4^n$ segmentos,
porque cada `avanzar` da cuatro. El árbol de orden `n` tiene $2^n$ ramas finales y $2^n - 1$
troncos, y cada uno es un `avanzar`: $2^{n+1} - 1$ en total.

::: solucion 5-8-14
:::

**Ambigüedades.** Todos los símbolos se reescriben **a la vez**: el reemplazo de un símbolo no
vuelve a reescribirse en la misma vuelta. `mapeo-aplanado` lo asegura, porque cada reemplazo sale
de la lista original. El orden de los argumentos de `reescrita-n-veces`, reglas, veces y lista, es
una elección: deja la lista al final, como `repetida` deja el valor para el final.

**Lo que Verificar no ve.** Que `reescrita` use `mapeo-aplanado` y `reescrita-n-veces` use
`repetida`: las pruebas comparan las listas, y la versión de primer orden también pasa.

**Otras soluciones.** La de primer orden entera, con los giros del dragón espejados por una
recursión propia:

::: solucion 5-8-14 recursivas
:::

Los giros del dragón también son un paso repetido `n` veces desde la lista vacía: el paso es un
pliegue más.

::: solucion 5-8-14 giros-con-repetida
:::

**Referencias.** `mapeo-aplanado` es la del ejemplo 5-2-combinaciones; `repetida`, la del ejemplo
5-8-version-repetida (el ★ 5-8-01 la escribe por composición); las tablas y `valor-de`, las de la
sección 3.9. En Haskell, `mapeo-aplanado` es `concatMap`, y repetir el paso es `iterate`, una lista
infinita de todas las reescrituras, de la que se toma la de lugar `n`: el capítulo 6 construye esas
listas infinitas con flujos.

## Ejercicio 5-8-15 — Terreno por desplazamiento del punto medio {#ejercicio-5-8-15}

**Ejemplos primero, sin azar.** Como el desplazamiento es una función que se recibe, las primeras
cuentas se hacen con funciones que no usan la semilla, y se pueden seguir a mano:

| Desplazamiento | Llamada | Alturas |
|---|---|---|
| siempre 0 | `a = 0`, `b = 8`, 2 niveles | `(0 2 4 6 8)`: una recta |
| siempre el rango | `a = 0`, `b = 0`, rango 8, 2 niveles | `(0 8 8 8 0)` |
| la semilla misma, que crece de a 1 | `a = 0`, `b = 0`, rango 0, 2 niveles, semilla 1 | `(0 2 1 3 0)` |

En la segunda fila, el medio sube 8; en el nivel siguiente el rango es 4, y los medios de `(0, 8)` y
de `(8, 0)` son 4 + 4. La tercera muestra el orden en que se gastan las semillas: el medio de todo
recibe la 1, el de la mitad izquierda la 2, y el de la derecha la 3.

**Con azar**, `(terreno 0 0 8 2 7)`:

| Segmento | Semilla | Rango | Desplazamiento | Altura del medio |
|---|---|---|---|---|
| de 0 a 0 | 7 | 8 | −5 | 0 − 5 = −5 |
| de 0 a −5 | 134456 | 4 | 1 | −2 + 1 = −1 |
| de −5 a 0 | 112335152 | 4 | −4 | −2 − 4 = −6 |

y el terreno es `(0 -1 -5 -6 0)`. `(quotient -5 2)` es −2: `quotient` trunca hacia el cero.

**A.** `aleatorio` da un entero de 0 a `n − 1`; con `n = 2·rango + 1`, de 0 a `2·rango`, y restando
el rango queda entre `-rango` y `rango`. La semilla siguiente es la que devolvió `aleatorio`.

**B. Una recursión generativa.** No recorre una lista que ya existe: parte un segmento en dos
segmentos nuevos, y el caso base es «no quedan niveles». Los casos:

- **0 niveles:** el segmento queda como está, `(a b)`, y la semilla no se usa.
- **Si quedan niveles:** se desplaza el medio, `m`; se arma la mitad de `a` a `m` y la de `m` a `b`,
  con un nivel menos y la mitad del rango; y se juntan. Las dos mitades comparten la altura `m`: la
  izquierda termina en `m` y la derecha empieza en `m`, así que la derecha se pega sin su primera
  altura, con `(cdr …)`.

La semilla pasa de mano en mano, como en `monte-carlo` del ejercicio 5-1-26: el desplazamiento
devuelve la siguiente, la mitad izquierda la recibe y devuelve otra, y la derecha recibe esa. Por
eso cada llamada devuelve un par, las alturas y la semilla que dejó, y el `let*` nombra cada paso en
orden.

::: solucion 5-8-15
:::

**Una versión que falla.** Pasar a las dos mitades la misma semilla, la que dejó el medio:

```scheme sin-ejecutar
(derecha (terreno-y-semilla desplazamiento m b
                            (quotient rango 2)
                            (- niveles 1)
                            (cdr medio)))
```

Las dos mitades reciben entonces los mismos desplazamientos, y con extremos iguales el terreno sale
simétrico: `(terreno 0 0 8 2 7)` da `(0 -1 -5 -1 0)`. Las pruebas con la semilla como
desplazamiento lo descubren: la tercera fila de la primera tabla daría `(0 2 1 2 0)`.

**C.** `terreno` llama a `terreno-y-semilla` con `desplazamiento-al-azar` y se queda con el `car`.

**Lo que prueba Verificar.** Las pruebas de B usan desplazamientos que no dependen del azar: siempre
0, siempre el rango, la semilla misma, y uno que solo cuenta las semillas (con 3 niveles se gastan
$1 + 2 + 4 = 7$, y la semilla 100 termina en 107). De C se prueba lo que no depende de los números:
que haya $2^n + 1$ alturas, que los extremos no cambien, que la misma semilla dé el mismo terreno y
otra semilla, otro; y dos terrenos concretos, que Hoot y Racket calculan igual porque `aleatorio` es
de la biblioteca del curso y trabaja con enteros exactos.

**Otras soluciones.** La misma recursión, con el armado de una mitad en una `lambda` local y la
unión de dos resultados en `juntados`, que recibe dos pares `(alturas . semilla)` seguidos.

::: solucion 5-8-15 con-funcion-de-la-semilla
:::

**Referencias.** `aleatorio` y el azar con semilla son de la sección 1.9; pasar la semilla de un
paso al siguiente, del ejercicio 5-1-26 y de las estrategias del 5-1-23; el `let*`, de la sección
1.7. El ejercicio 5-8-04 repite un experimento con semilla usando `repetida`. Partir un problema en
partes nuevas que no son la cola de un dato es recursión generativa; el ejercicio 5-8-13 la escribe
como un esquema general.

## Ejercicio 5-8-16 — zipWith, máximo según y concatenar {#ejercicio-5-8-16}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(mapeo-2 + '(1 2 3) '(10 20))` | `(11 22)` |
| `(mapeo-2 cons '(a b) '(1 2))` | `((a . 1) (b . 2))` |
| `(filtrar odd? '(4 7 1 8))` | `(7 1)` |
| `(maximo-segun abs '(3 -5 5 2))` | `-5`, el primero de los dos que dan 5 |
| `(aplanada-un-nivel '((1 (2)) ((3))))` | `(1 (2) (3))`: un nivel, no todos |
| `(intercalada 'y '(pan))` | `(pan)`: con uno solo, no hay entre quién intercalar |
| `(intercalada 0 '())` | `()` |

**Dos ambigüedades del enunciado.** La primera, qué hace `mapeo-2` con listas de largos distintos.
En R5RS, `map` con varias listas exige que tengan el mismo largo (sección 6.4 del informe), y por eso
el ejercicio 5-1-11 lo pedía así. Aquí se para en la más corta, como el `zipWith` de Haskell: con
listas del mismo largo da lo mismo que antes. La segunda, el empate de `maximo-segun`: el enunciado
fija el primero, como `argumento-minimo` del ejercicio 5-2-08 fija el primero de los menores.

**A.** El caso base se lee de los datos: hay un par más de la misma posición mientras las **dos**
listas tengan elementos. Si cualquiera es vacía, el resultado es la vacía:

| `l1` | `l2` | Valor |
|---|---|---|
| vacía | cualquiera | `'()` |
| cualquiera | vacía | `'()` |
| no vacía | no vacía | `(f (car l1) (car l2))` adelante de `mapeo-2` de los dos restos |

**Una versión que falla.** Preguntar solo por `l1`, como en 5-1-11: con la segunda más corta,
`(mapeo-2 + '(1 2 3) '(10 20))` llega a pedir `(car '())`, un error.

**B.** La plantilla de la sección 5.4: tres casos, la vacía, el primero cumple, el primero no cumple.

**C.** La de `argumento-minimo`, con el sentido de la comparación cambiado. Para una lista de un
elemento, ese es el máximo. Si no, se compara el primero con el máximo del resto, y `>=` hace que el
primero gane el empate:

```scheme sin-ejecutar
(maximo-segun abs '(3 -5 5 2))
; el máximo de (-5 5 2) es -5, porque |-5| >= |5| y |5| > |2|
; |3| >= |-5| es falso: el resultado es -5
```

Con `>` en lugar de `>=`, el empate lo ganaría el de más atrás: `(maximo-segun abs '(3 -5 5 2))`
daría `5`.

**D.** Como en el ejercicio 3-3-01: la vacía da la vacía, y si no, la primera lista concatenada con
la concatenación del resto. Solo se abre un nivel: `(1 (2))` aporta sus dos elementos, el segundo
de los cuales es una lista, y queda como está.

**E.** Ahora hay **tres** casos, porque el último elemento no lleva separador después: la vacía, la
de un elemento, que queda igual, y la de más, donde el primero va seguido del separador y de lo que da
el resto. Con dos casos, `(cons (car l) (cons s (intercalada s (cdr l))))` también pone un separador
después del último: `(1 0 2 0 3 0)`.

::: solucion 5-8-16
:::

**Lo que Verificar no ve.** Que la recursión sea explícita, sin `map`, `append` ni plegados:
Verificar compara los valores, y la alternativa con plegados de abajo también pasa.

**Otras soluciones.** Con recursión de cola y un acumulador (sección 3.7): `mapeo-2` y `filtrar` juntan
el resultado al revés y lo dan vuelta al final, `aplanada-un-nivel` recorre las listas de la última a
la primera, y `maximo-segun` lleva el mejor y su valor de f. Esta versión aplica f **una vez** por
elemento; la recursiva la aplica dos veces por comparación, porque vuelve a calcular el valor del
máximo del resto:

::: solucion 5-8-16 con-acumulador
:::

Cuatro de las cinco son plegados de la sección 5.6, como en el ejercicio 5-6-12: el caso de la vacía
es el valor de partida, y la cuenta con el primero es la función. `mapeo-2` no: recorre dos listas a
la vez, y un plegado recorre una (5-6-12 lo resuelve con un par como valor plegado, en
`cremallera-con`):

::: solucion 5-8-16 con-plegados
:::

::: haskell
```haskell
import Data.List (intercalate, intersperse, maximumBy)
import Data.Ord (comparing)

zipWith (+) [1, 2, 3] [10, 20]          -- [11,22]
filter odd [4, 7, 1, 8]                 -- [7,1]
maximumBy (comparing abs) [3, -5, 5, 2] -- 5
concat [[1], [], [2, 3]]                -- [1,2,3]
intersperse '-' "UTN"                   -- "U-T-N"
```

Las cinco están en la biblioteca de Haskell con esos nombres. Con un empate, `maximumBy` se queda con
el **último**: por eso da `5` y no `-5`. `intercalate` es `intersperse` seguido de `concat`.
:::

**Referencias.** `mapeo-2` para listas del mismo largo es la del ejercicio 5-1-11; `filtrar`, la de la
sección 5.4; `argumento-minimo`, la del ejercicio 5-2-08; `aplanada-un-nivel`, la del 3-3-01, e
`intercalada`, con listas no vacías, la del 5-5-24. Las versiones con plegados son las del ejercicio
5-6-12.

## Ejercicio 5-8-17 — Árbol de expansión mínima {#ejercicio-5-8-17}

**Ejemplos primero.** El árbol crece de a un pueblo. En cada paso, la tabla muestra los nodos ya
unidos, las aristas que salen (de `(aristas red)`, en su orden) y la más liviana:

| Paso | Adentro | Aristas que salen (peso) | Elegida |
|---|---|---|---|
| 1 | santa-fe | esperanza 35, coronda 48, parana 30, san-justo 100 | `(santa-fe parana 30)` |
| 2 | santa-fe, parana | esperanza 35, coronda 48, san-justo 100 | `(santa-fe esperanza 35)` |
| 3 | …, esperanza | coronda 48, san-justo 100, rafaela 60, coronda 70 | `(santa-fe coronda 48)` |
| 4 | …, coronda | san-justo 100, rafaela 60 | `(esperanza rafaela 60)` |
| 5 | …, rafaela | san-justo 100, san-justo 110 | `(santa-fe san-justo 100)` |
| 6 | los seis | ninguna | (termina) |

El peso del árbol es $30 + 35 + 48 + 60 + 100 = 273$ kilómetros. En el dibujo, las aristas del árbol
van gruesas:

```dot
graph {
  node [shape=ellipse];
  "santa-fe" -- "parana" [label="30", color="#e8590c", penwidth=2.5];
  "santa-fe" -- "esperanza" [label="35", color="#e8590c", penwidth=2.5];
  "santa-fe" -- "coronda" [label="48", color="#e8590c", penwidth=2.5];
  "santa-fe" -- "san-justo" [label="100", color="#e8590c", penwidth=2.5];
  "esperanza" -- "rafaela" [label="60", color="#e8590c", penwidth=2.5];
  "esperanza" -- "coronda" [label="70"];
  "rafaela" -- "san-justo" [label="110"];
}
```

Por qué alcanza con elegir siempre la más liviana: el árbol final tiene que cruzar de algún modo
entre lo que está adentro y lo que está afuera, y cambiar el cruce elegido por otro más pesado nunca
abarata la suma. Elegir lo mejor en cada paso, sin volver atrás, da el mínimo en este problema (no en
todos: la sección 5.9 trae búsquedas en las que hace falta probar candidatos).

**A. Qué arista sale.** El grafo es no dirigido, pero cada tramo aparece dos veces en
`(aristas g)`, una desde cada extremo. Por eso basta con mirar las aristas cuyo `desde` está adentro:
la que va en el otro sentido aparece también, y la que sale es la que tiene el `hasta` afuera. Así
la arista elegida queda escrita desde el árbol, como pide el enunciado.

**Una versión que falla.** Si se pregunta solo por el `desde`,

```scheme sin-ejecutar
(define (sale-del-arbol? a adentro)
  (if (memq (arista-desde a) adentro) #t #f))
```

en el segundo paso la arista `(santa-fe parana 30)` sigue «saliendo», es otra vez la más liviana, y
el árbol la agrega una y otra vez: la llamada no termina. La segunda condición, que el `hasta` esté
afuera, es la que hace que cada paso agregue un nodo nuevo, y por eso que haya a lo sumo tantos pasos
como nodos.

**B. Primero con recursión.** Sin funcionales, cada paso necesita una recursión sobre las aristas
que devuelve la más liviana de las que salen, o `#f` si ninguna sale. Es la alternativa
`primer-orden`, más abajo. La recursión del árbol lleva dos acumuladores: los nodos de adentro y las
aristas elegidas.

**Con `filtrar` y `argumento-minimo`.** Esa recursión hace dos cosas a la vez, y cada una ya tiene
su funcional:

- quedarse con las que salen es `(filtrar (lambda (a) (sale-del-arbol? a adentro)) (aristas g))`;
  la `lambda` ve `adentro`, que cambia en cada paso;
- la más liviana es `(argumento-minimo arista-peso salientes)`: el selector `arista-peso` ocupa el
  lugar de la función que da el número de cada elemento.

Como `argumento-minimo` pide una lista no vacía, primero se pregunta si quedó alguna arista que sale.

::: solucion 5-8-17
:::

Las aristas elegidas se acumulan al revés, con `cons`, y `reverse` las devuelve en el orden en que
se agregaron. Las pruebas no dependen de ese orden: miran la cantidad de aristas y que cada una
esperada esté en el resultado.

**Ambigüedades del enunciado.** Con pesos repetidos puede haber varios árboles de expansión mínima,
todos con el mismo peso. En las salas de las pruebas (cuatro salas en círculo unidas por pasillos de
4 metros, y una diagonal de 6), desde `hall` hay dos candidatas de 4 en el segundo paso; el enunciado
elige la primera en el orden de `(aristas g)`, `(hall patio 4)`, y el árbol queda
`(hall aula 4)`, `(hall patio 4)`, `(aula taller 4)`. Otro criterio daría otro árbol con el mismo
peso, 12, que es lo que comprueba la prueba que empieza desde `taller`. Con un grafo que no es
conexo, el algoritmo se detiene cuando ninguna arista sale, y el árbol une solo la parte que se
alcanza desde el inicio.

**C. El peso.** Es la suma de una lista de números que se obtiene con `map`:
`(apply + (map arista-peso arbol))`. Con un pueblo de inicio distinto, el árbol se escribe con otras
orientaciones, pero su peso es el mismo, 273: las pruebas lo comprueban desde cuatro pueblos.

**Cuánto cuesta.** Cada paso recorre todas las aristas para filtrarlas, y hay un paso por nodo: con
$n$ nodos y $m$ aristas, del orden de $n \cdot m$ preguntas. Las versiones eficientes de Prim guardan
las candidatas en una cola de prioridad, que el curso no ve.

**Lo que Verificar no ve.** Que B use `filtrar` y `argumento-minimo`: las pruebas comparan valores,
y la versión de primer orden también pasa. Tampoco ve el orden en que se agregan las aristas.

**Otras soluciones.** La de primer orden, con una sola recursión que filtra y elige a la vez. En un
empate se queda con la primera, porque la del resto gana solo si es estrictamente más liviana:

::: solucion 5-8-17 primer-orden
:::

La misma búsqueda como un plegado izquierdo: lo acumulado es la mejor arista vista hasta ahí, y `#f`
mientras no apareció ninguna que sale. El peso del árbol también es un plegado.

::: solucion 5-8-17 con-plegar-izquierda
:::

**Referencias.** El grafo con pesos es el del ejercicio 4-7-09; `argumento-minimo`, el del ejercicio
5-2-08; `filtrar`, el de la sección 5.4. La sección 5.9 genera todos los árboles de expansión de un
grafo y los filtra, y el capítulo 7 busca rutas en un mapa con pesos.

## Ejercicio 5-8-26 — Buscar el primero que cumple y aplicarle una función {#ejercicio-5-8-26}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 4 6))` | `40` |
| `(aplicada-al-primero even? (lambda (x) (* x 10)) 'ninguno '(3 5))` | `ninguno` |
| `(aplicada-al-primero even? abs 'nada '())` | `nada` |
| `(aplicada-al-primero not (lambda (x) 'hallado) 'ninguno '(#t #f #t))` | `hallado` |

En la primera llamada, el 6 también es par, pero no se mira: el primero que cumple es el 4.

**A. Los casos, según la lista.** Una lista vacía no tiene nada que cumpla: la respuesta es
`por-omision`. Si el primero cumple, la respuesta es `(f (car l))`, y el resto no se recorre. Si no,
la respuesta es la de buscar en el resto, con los mismos `p`, `f` y `por-omision`. Es el molde de
`primero-que-cumple` del ejercicio 5-4-09, con dos cambios: el hallado pasa por `f`, y la vacía da
`por-omision` en lugar de `#f`.

**Una versión que falla: con `filtrar`.** Los que cumplen son `(filtrar p l)`, y el primero de ellos
es el buscado:

```scheme sin-ejecutar
(define (aplicada-al-primero p f por-omision l)
  (let ((cumplen (filtrar p l)))
    (if (null? cumplen)
        por-omision
        (f (car cumplen)))))
```

Da los mismos valores, salvo cuando `p` no se puede aplicar a algún elemento posterior al hallado:
con `(3 4 dos)` y `even?`, `filtrar` llega hasta `dos` y da un error. Además recorre la lista entera
aunque el primero ya cumpla. Una prueba lo comprueba.

**B. Las piezas en su lugar.** En `interno-de`, se busca el par cuyo `car` es el nombre (una
`lambda` que ve `nombre`), lo que se hace con él es tomar su `cdr`, y el valor por omisión es
`sin-interno`: es `assq` y un `cdr` en una sola llamada. En `cuadrado-del-primer-par`, `p` es
`even?`, `f` el cuadrado y el valor por omisión, 0.

**C. El respaldo como función.** En la fuente, el valor por omisión es una función sin argumentos:
se la llama, `(respaldo)`, solo cuando ninguno cumple. Así, un respaldo costoso, o uno que da un
error, no se evalúa si no hace falta: con `(lambda () (car '()))` como respaldo, una búsqueda que
halla algo responde sin error. Con un valor, en cambio, el argumento ya se evaluó antes de la
llamada, porque Scheme evalúa los argumentos primero. Demorar un cálculo envolviéndolo en una
`lambda` sin argumentos es la idea que el capítulo 6 retoma con `delay` y `force`. El ejercicio
5-2-23 ya la usó: su `busqueda-en-tabla` recibe un procedimiento sin argumentos para el caso en que
la clave no está.

**Por qué no alcanza con `primero-que-cumple`.** La tabla de predecir lo muestra.
`primero-que-cumple` usa `#f` para decir «no hay», pero `#f` también puede ser el elemento hallado.
Con `(#t #f #t)` y `not`, el hallado es `#f`, y `aplicada-tras-buscar` lo confunde con «no hay»:
responde `ninguno` en lugar de `hallado`. La versión recursiva no tiene ese problema, porque decide
en el lugar en que halla el elemento, sin pasarlo por un valor que tenga dos sentidos.

::: solucion 5-8-26
:::

**Ambigüedades del enunciado.** Si `f` se aplica también al valor por omisión: no, el valor por
omisión es la respuesta tal cual; por eso puede ser de un tipo que `f` no acepta, como el símbolo
`sin-interno`.

**Lo que Verificar no ve.** Que B use `aplicada-al-primero` y quepa en una línea: las pruebas
comparan valores.

**Otras soluciones.** Como `member`, que devuelve la cola que empieza en el hallado y no el elemento:
una cola vacía dice «no hay» sin confundirse con ningún elemento, y una cola no vacía lleva el
hallado en su `car`, aunque sea `#f`.

::: solucion 5-8-26 con-la-cola
:::

A es un caso de C: un valor fijo es el respaldo que siempre lo devuelve, `(lambda () por-omision)`.

::: solucion 5-8-26 desde-el-respaldo
:::

**Referencias.** `primero-que-cumple` es la del ejercicio 5-4-09; `filtrar`, la de la sección 5.4;
`busqueda-en-tabla`, la del ejercicio 5-2-23, es esta búsqueda sobre una tabla. Las tablas, con
`valor-de` y su valor por omisión, son las de la sección 3.9. El capítulo 6 demora cálculos con
`delay` y `force`.

## Ejercicio 5-8-18 — Mientras {#ejercicio-5-8-18}

**Ejemplos primero.** Con `p` = «menor que 100» y `f` = «el triple»:

| Valor | ¿Cumple `p`? | Sigue con |
|---|---|---|
| 2 | sí | 6 |
| 6 | sí | 18 |
| 18 | sí | 54 |
| 54 | sí | 162 |
| 162 | no | se devuelve 162 |

Y con un valor que ya no cumple `p`, `(mientras … 500)` da 500 sin aplicar `f` ninguna vez.

**A. Primero, con `if`.** La definición de Backus tiene dos casos, y se escribe tal cual:

```scheme sin-ejecutar
(define (mientras p f x)
  (if (p x)
      (mientras p f (f x))
      x))
```

**Después, con `condicional`.** Las dos ramas del `if` son dos funciones de `x`: si cumple `p`,
«seguir con `(f x)`», y si no, `identidad`. La primera, escrita como función, es
`(lambda (y) (mientras p f (f y)))`. La construcción condicional de esas dos funciones, aplicada a
`x`, es `mientras`:

::: solucion 5-8-18
:::

**Desplegar la ecuación.** Currificada, `mientras` es una ecuación entre funciones, como el `mapeo`
del ejemplo 5-8-map-como-ecuacion. Con $M$ por `(mientras p f)`:

$$M = p \to M \circ f \mid I$$

Cambiar $M$ por su lado derecho una vez, y otra, da

$$M = p \to (p \to M \circ f \mid I) \circ f \mid I = p \to (p \to (p \to M \circ f \mid I) \circ f \mid I) \circ f \mid I$$

y cada despliegue agrega una vuelta posible. Si la tercera aparición de $M$ se cambia por $I$, queda
una función que aplica `f` a lo sumo dos veces; es la tercera fila de la tabla, con `even?` y
`mitad`: `12` pasa a `6` y a `3`, pero `40` se queda en `10`, porque el despliegue se acabó. La
`mientras` verdadera es el despliegue infinito, y cada valor usa solo las vueltas que necesita.

**Por qué hace falta la `lambda`.** En `mientras-sin-demora`, el lado derecho llama a
`(mientras-sin-demora p f)` como argumento de `componer`. Scheme evalúa los argumentos antes de
aplicar (orden aplicativo, sección 2.2), así que para armar la función pide la misma función, que
para armarse la vuelve a pedir… sin haber recibido ningún valor. Por eso las dos últimas filas no
terminan, aunque 7 no sea par. La `lambda` demora el pedido hasta que hay un valor y se sabe que
cumple `p`; en la versión de tres argumentos, la `lambda` además le da a `mientras` su `x`.

**B. Todo con `mientras`.** Cada función elige un estado, una prueba («quedan pendientes») y un paso:

| Función | Estado | Un paso | Al final |
|---|---|---|---|
| `mapeo` | `(pendientes . hechos)` | el primero pendiente, transformado, se agrega a los hechos | `reverse` de los hechos |
| `filtrar` | `(pendientes . hechos)` | el primero pendiente se agrega a los hechos solo si cumple | `reverse` de los hechos |
| `plegar-izquierda` | `(pendientes . acumulado)` | `(f acumulado primero)` | el acumulado |
| `iterados` | `(faltan actual hechos)` | `actual` a los hechos, y `(f actual)` | `reverse` de los hechos |

Los hechos se agregan adelante, con `cons`, y por eso quedan al revés: el último paso los da vuelta.
`plegar-izquierda` no necesita darlos vuelta: su acumulado ya es el resultado, y su orden es el de
`mientras`, de izquierda a derecha. Por eso entre los plegados el izquierdo es el que encaja: un
`plegar-derecha` necesitaría recorrer la lista dada vuelta.

La traza de `(mapeo (lambda (n) (* n n)) '(1 2 3))`, estado por estado:

```scheme sin-ejecutar
((1 2 3))
((2 3) 1)
((3) 4 1)
(() 9 4 1)
```

y `(reverse '(9 4 1))` es `(1 4 9)`. El par `((2 3) . (1))` se escribe `((2 3) 1)`.

**C. Una vez por elemento.** `aplicada-por-cada` recorre la lista solo para contar: en cada vuelta
aplica `f` a `x` y descarta un elemento. `largo` cuenta con `f` = sumar uno, desde 0. El `rep f` de
MacLennan aplica `f` a la **misma** lista tantas veces como elementos tiene: es
`(aplicada-por-cada f l l)`, y por eso una prueba quita con `cdr` tantos elementos como hay y llega a
la vacía. MacLennan pide demostrar que `rep f S` es el último de los `1 + largo S` iterados de `S`:
el elemento $k$ de `(iterados f S n)` es $f^k(S)$, y el último, con $n = 1 + |S|$, es $f^{|S|}(S)$.

**La tabla.** Las cuatro primeras filas arman la construcción condicional a mano y la aplican; las
dos últimas muestran que la ecuación sin la `lambda` no termina, ni siquiera para armar la función.

**La clasificación.** `mientras` puede todo lo que pueden los otros, y por eso es tentador quedarse
solo con él; pero cada funcional de listas dice **qué** se calcula, garantiza que termina y tiene
leyes que permiten razonar (secciones 5.1 y 5.5), y `mapeo` puede repartir el trabajo entre procesadores. Con
`mientras`, todo eso queda escondido en un estado y un paso, como en un ciclo imperativo.

**Lo que Verificar no ve.** Que `mientras` use `condicional`, que las funciones de B no se llamen a
sí mismas, y que el proceso sea iterativo: compara valores.

**Otras soluciones.** La versión con `if`, de primer orden:

::: solucion 5-8-18 con-if
:::

`mientras` es `mejorada-hasta`, del ejemplo 5-8-metodo-de-newton, con la prueba negada: seguir
mientras vale `p` es parar cuando deja de valer.

::: solucion 5-8-18 con-mejorada-hasta
:::

Y `aplicada-por-cada` como un `mientras`, con el estado `(x . faltan)`: así, MacLennan escribe `rep`
en términos de `while`.

::: solucion 5-8-18 por-cada-con-mientras
:::

::: haskell
En Haskell, `until` es `mientras` con la prueba al revés, como `mejorada-hasta`:

```haskell
until :: (a -> Bool) -> (a -> a) -> a -> a

mientras :: (a -> Bool) -> (a -> a) -> a -> a
mientras p = until (not . p)
```

Al revés, MacLennan escribe `while` con `gen`: es la lista infinita de iterados, de la que se toma el
primero que no cumple `p`; en Haskell, `head (dropWhile p (iterate f x))`. En Scheme hace falta el
capítulo 6 para escribir esa lista infinita.
:::

**Referencias.** `condicional` e `identidad` son de la sección 5.7, y la ecuación con la `lambda` que
demora, del ejemplo 5-8-map-como-ecuacion. `mejorada-hasta` es la del ejemplo 5-8-metodo-de-newton,
y `mejora-iterativa`, la del ejercicio 5-8-06; `iterados`, del ejercicio 5-8-07. Los plegados son de
la sección 5.6, y la recursión de cola con acumuladores, de la sección 3.7.

## Ejercicio 5-8-19 — Separar con un colector {#ejercicio-5-8-19}

**Ejemplos primero.** Con `(pan mate queso mate)` y `a` igual a `mate`, las dos listas son
`(pan queso)` y `(mate mate)`, y cada colector hace otra cosa con ellas:

| Colector | Valor |
|---|---|
| `list` | `((pan queso) (mate mate))` |
| `(lambda (distintos iguales) distintos)` | `(pan queso)` |
| `(lambda (distintos iguales) (length iguales))` | `2` |
| `(lambda (distintos iguales) (null? distintos))` | `#f` |
| `append` | `(pan queso mate mate)` |

**Los casos, según la lista.** La vacía no tiene elementos de ninguna clase: el colector recibe
`'()` y `'()`, y lo que devuelva es el valor. Una lista no vacía tiene un primero, igual a `a` o no,
y un resto.

**El diseño en cuatro pasos**, para `(separada-con 'mate '(mate queso mate) list)`:

1. **Un ejemplo.** El valor buscado es `((queso) (mate mate))`.
2. **Su estructura.** El primero, `mate`, es igual a `a`; el resto es `(queso mate)`.
3. **El resultado del resto.** Separar `(queso mate)` da las listas `(queso)` y `(mate)`. Pero
   `separada-con` no **devuelve** las listas: se las entrega a un colector. Para tenerlas en la mano,
   hay que pasarle al resto un colector que las reciba.
4. **Cómo combinar.** Ese colector nuevo recibe `distintos` e `iguales` del resto, agrega el
   primero adelante de `iguales` (porque es igual a `a`), y le pasa las dos al colector que había
   recibido la llamada: `(lambda (distintos iguales) (colector distintos (cons (car l) iguales)))`.
   Si el primero fuera distinto de `a`, iría adelante de `distintos`.

::: solucion 5-8-19
:::

**La traza: un colector que crece.** La tabla de predecir es esta traza. Para `(pan mate queso
mate)`, cada llamada arma un colector sobre el anterior, y ninguna lista se construye hasta el
final:

```scheme sin-ejecutar
(separada-con 'mate '(pan mate queso mate) list)
(separada-con 'mate '(mate queso mate) colector-1)    ; colector-1 agrega pan a los distintos
(separada-con 'mate '(queso mate) colector-2)         ; colector-2 agrega mate a los iguales
(separada-con 'mate '(mate) colector-3)               ; colector-3 agrega queso a los distintos
(separada-con 'mate '() colector-4)                   ; colector-4 agrega mate a los iguales
(colector-4 '() '())
(colector-3 '() '(mate))
(colector-2 '(queso) '(mate))
(colector-1 '(queso) '(mate mate))
(list '(pan queso) '(mate mate))
((pan queso) (mate mate))
```

La primera mitad baja por la lista y apila trabajo dentro de los colectores; la segunda lo hace, del
último elemento al primero. Por eso cada lista sale en el orden de `l`: el último colector en
actuar, `colector-1`, es el del primer elemento, y lo pone adelante.

**B. Un colector para cada pregunta.** Cada función de B es `separada-con` con un colector: `list`
para las dos listas, el que devuelve `distintos` para `sin-todos` (la función de la sección 3.5,
ahora de otra manera), el que mide `iguales` para `apariciones` y el que pregunta si `distintos` es
vacía para `todos-iguales-a?`.

**Una versión que falla.** Con `'()` en el caso base en lugar de `(colector '() '())`, el último
colector nunca se llama, y ninguno de los anteriores tampoco: `(separada-con 'mate '(pan) list)` da
`()`, sin pasar por `list`. Y si el colector nuevo llama al colector de antes con los argumentos
cambiados de lugar, `(colector (cons (car l) iguales) distintos)`, las dos listas se mezclan en cada
vuelta.

**El décimo mandamiento.** *The Little Schemer* lo resume en una regla: cuando una función tiene que
producir más de un valor a la vez, que no los devuelva, que se los entregue a una función que los
recibe todos juntos. Aquí son dos listas; podrían ser una lista y dos números.

**La Parte IV vuelve sobre esta forma de programar.** Pasarle a una función lo que tiene que hacer
con su resultado, en lugar de esperar que lo devuelva, es la idea del receptor del ejercicio 5-1-19,
y la Parte IV la lleva mucho más lejos.

**Otras soluciones.** De primer orden en el recorrido, con dos filtrados: da lo mismo, pero recorre
la lista dos veces, una por lista. Las pruebas no lo distinguen: Verificar no ve cuántas veces se
recorre `l`.

::: solucion 5-8-19 dos-pasadas
:::

Con una sola pasada que devuelve un par `(distintos . iguales)`, como la `particion` del ejemplo
3-10-rapido, y el colector aplicado una vez, al final. Cada vuelta tiene que desarmar el par del
resto con `car` y `cdr` y armar otro: es justo lo que el colector evita.

::: solucion 5-8-19 con-par
:::

::: haskell
Con tuplas y patrones, devolver dos valores es natural: `partition` (del módulo `Data.List`)
devuelve un par de listas, y un patrón lo desarma al recibirlo.

```haskell
separadas :: Eq a => a -> [a] -> ([a], [a])
separadas a l = partition (/= a) l

apariciones :: Eq a => a -> [a] -> Int
apariciones a l = let (_, iguales) = separadas a l in length iguales
```
:::

**Referencias.** El receptor de dos valores es el del ejercicio 5-1-19 (`car-y-cdr`); `sin-todos`,
de la sección 3.5; `apariciones`, del ejemplo 3-9-frecuencias; la partición en un par, del ejemplo
3-10-rapido. El ejemplo de *The Little Schemer* es `multirember&co`, del capítulo 8.

## Ejercicio 5-8-20 — Visitantes {#ejercicio-5-8-20}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(visitada visitante-de-conteo-hacia-atras '(a b c) 'nada)` | `3` |
| `(visitada visitante-de-conteo-hacia-adelante '(x y) 10)` | `12`: la cuenta empezó en 10 |
| `(visitada visitante-del-ultimo '() 'ninguno)` | `ninguno` |
| `(visitada (visitante-de-plegado-izquierdo -) '(1 2 3) 10)` | `4`, que es `(- (- (- 10 1) 2) 3)` |
| `(visitada visitante-de-insercion '(2 3) 8)` | `(2 3 8)` |
| `(visitada visitante-de-ordenamiento '(5 2 5 -1 0) '())` | `(-1 0 2 5 5)` |

**Primero, sin visitantes.** Cada parte es una función conocida, escrita de las dos maneras de la
sección 3.7: el largo hacia atrás, `(+ 1 (largo (cdr l)))`, que deja una suma pendiente por elemento,
y hacia adelante, con la cuenta en un parámetro propio que crece en cada llamada:

```scheme sin-ejecutar
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))

(define (largo-desde l cuenta)
  (if (null? l)
      cuenta
      (largo-desde (cdr l) (+ cuenta 1))))
```

`ultimo` es la del ejercicio 3-2-10, `plegar-izquierda`, la de la sección 5.6, y el ordenamiento por
inserción, el de la sección 3.6. Las cinco tienen la misma forma: una pregunta por la vacía, un valor
para ella, y un caso para el par que, a veces, sigue con el resto. Un visitante es esa forma con los
dos lugares que cambian, el valor de la vacía y el caso del par, convertidos en argumentos.

**A.** Los casos salen de la lista: la vacía va al caso base, con el parámetro; un par va al caso
inductivo, con el primero, el resto, el parámetro y la manera de seguir. Esa manera es una función
que recuerda v: recibe otra lista y otro parámetro, y vuelve a llamar a `visitada` con el mismo
visitante.

| Caso | Valor |
|---|---|
| `l` vacía | `((car v) p)` |
| `l` no vacía | `((cdr v) (car l) (cdr l) p recorrido)`, con `recorrido` = `(lambda (lista q) (visitada v lista q))` |

**Una versión que falla.** Si `recorrido` no usa el parámetro que recibe, sino el de la llamada,
`(lambda (lista q) (visitada v lista p))`, los visitantes hacia atrás funcionan igual, porque no
cambian el parámetro. Pero `(visitada visitante-de-conteo-hacia-adelante '(a b c) 0)` da 0: cada
cuenta nueva se pierde, y la vacía recibe el 0 del principio.

**B.** Hacia atrás, el caso inductivo recorre el resto con el mismo parámetro, que nadie mira, y suma
uno a lo que da; el caso base da 0. Hacia adelante, el caso inductivo suma uno a la cuenta **antes**
de seguir, y recorre el resto con la cuenta nueva; el caso base devuelve la cuenta que le llega. La
traza de la segunda no tiene nada pendiente:

```scheme sin-ejecutar
(visitada visitante-de-conteo-hacia-adelante '(a b c) 0)
(visitada visitante-de-conteo-hacia-adelante '(b c) 1)
(visitada visitante-de-conteo-hacia-adelante '(c) 2)
(visitada visitante-de-conteo-hacia-adelante '() 3)
3
```

**C y D.** Las dos van hacia adelante, y lo que viaja en el parámetro es lo que cambia: en C, el
último elemento visto, que reemplaza al anterior; en D, lo acumulado, que se combina con el elemento
mediante f. En las dos, el caso base devuelve el parámetro. D es una fábrica: cada f da otro
visitante, y dos visitantes hechos con distintas f no se mezclan.

| Visitante | El parámetro | El caso base | El caso inductivo |
|---|---|---|---|
| conteo hacia atrás | no se usa | `0` | uno más lo que da el resto |
| conteo hacia adelante | la cuenta hecha | la cuenta | el resto, con la cuenta más uno |
| del último | el último visto | el último visto | el resto, con x como último visto |
| plegado izquierdo | lo acumulado | lo acumulado | el resto, con `(f acumulado x)` |
| inserción | el número que se inserta | la lista de ese número | parar, o el resto, con el mismo número |
| ordenamiento | no se usa | `'()` | insertar x en el resto ordenado |

**E.** La inserción usa el parámetro para otra cosa: no es un resultado parcial, sino el dato que se
busca ubicar. Y es el único caso inductivo que puede **no** recorrer el resto: si el número va antes
que el primero, la lista ya está, y el resto queda como estaba. El ordenamiento va hacia atrás: ordena
el resto, y le inserta el primero con otro visitante.

::: solucion 5-8-20
:::

**Un visitante hacia atrás es un plegado por la derecha.** Si el caso base no mira el parámetro y el
caso inductivo solo usa el resto para recorrerlo, el visitante es un valor para la vacía y una
función que junta el primero con lo que da el resto: los dos argumentos de `plegar-derecha`, juntos
en un par. Es el visitante del ejercicio 5-3-21. Escrito como fábrica:

```scheme
; firma: visitante (lista-de a) p -> r
(define (visitada v l p)
  (if (null? l)
      ((car v) p)
      ((cdr v) (car l) (cdr l) p
               (lambda (lista q) (visitada v lista q)))))

; El plegado por la derecha de la sección 5.6, como visitante.
; firma: (a b -> b) b -> visitante
(define (visitante-de-plegado-derecho f inicial)
  (cons (lambda (p) inicial)
        (lambda (x resto p recorrido) (f x (recorrido resto p)))))

(visitada (visitante-de-plegado-derecho + 0) '(1 2 3) 'nada)      ; ⇒ 6
(visitada (visitante-de-plegado-derecho cons '(fin)) '(a b) 'nada) ; ⇒ (a b fin)
```

Del mismo modo, D muestra que un visitante hacia adelante es un plegado por la izquierda, con el
parámetro como valor acumulado. Lo que un visitante agrega a los dos plegados es el control del
recorrido: puede parar antes, como la inserción, o seguir con otra lista.

**Lo que Verificar no ve.** Cómo recorre cada visitante: las pruebas comparan valores. Un conteo hacia
adelante que no usara el parámetro fallaría la prueba que empieza en 10, pero el ordenamiento se
puede escribir hacia atrás o hacia adelante y pasa igual (la alternativa de abajo va hacia adelante).
La tabla de clasificación es la que pregunta por el recorrido.

**Otras soluciones.** `recorrido` no necesita armarse en cada paso: un `define` interno lo nombra una
vez, como `aplicada` en el ejemplo [5-8-version-repetida](./seccion-5-8.md), y lo pasa a sí mismo.
En esta versión, además, el ordenamiento va hacia adelante: el parámetro es lo ya ordenado, empieza
en `'()`, y cada elemento se inserta en él antes de seguir:

::: solucion 5-8-20 con-define-interno
:::

**Referencias.** El visitante que solo va hacia atrás, con un registro, está en el ejercicio 5-3-21;
los procesos con un acumulador, en la sección 3.7; la inserción en orden, en la 3.6; los dos plegados,
en la 5.6, y sus ecuaciones, en el ejercicio 5-8-08.

## Ejercicio 5-8-21 — Ackermann generalizado {#ejercicio-5-8-21}

**Ejemplos primero.** Con `a = 2` y `b` de 0 a 3, nivel por nivel:

| Nivel | `b = 0` | `b = 1` | `b = 2` | `b = 3` | Qué es |
|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | el sucesor de `b` |
| 1 | 2 | 3 | 4 | 5 | $2 + b$ |
| 2 | 0 | 2 | 4 | 6 | $2 \cdot b$ |
| 3 | 1 | 2 | 4 | 8 | $2^b$ |
| 4 | 1 | 2 | 4 | 16 | $2^{2^{\cdot^{\cdot}}}$, `b` doses |

Cada fila sale de la de arriba: en el nivel 3, el valor con `b = 3` es el nivel 2 aplicado a 2 y al
valor con `b = 2`, $2 \cdot 4 = 8$. En el nivel 4, con `b = 3`, es el nivel 3 de 2 y 4: $2^4 = 16$.
La columna de `b = 2` da 4 en todos los niveles desde el 1, porque $2 + 2 = 2 \cdot 2 = 2^2$.

**A. Los valores en cero.** Lo que da cada operación con `b = 0`: $a + 0 = a$, $a \cdot 0 = 0$,
$a^0 = 1$, y una torre de cero potencias, por convención, también 1 (así la torre de una sola `a`
es $a^1 = a$). Esos son los tres huecos de `valor-en-cero`.

**A. El caso recursivo.** Las ecuaciones de la escalera tienen todas la misma forma:

$$a \cdot b = a + a \cdot (b - 1) \qquad a^b = a \cdot a^{b - 1} \qquad a + b = \mathrm{suc}(a + (b - 1))$$

el nivel `k` con `b` es el nivel `k − 1` aplicado a `a` y al nivel `k` con `b − 1`. El nivel `k − 1`
es `(operacion-de-nivel (- k 1))`, una función que se aplica en seguida, y el nivel `k` con `b − 1`
es la misma `operacion`, que el `define` interno deja llamar por su nombre, como en
`version-repetida`:

::: solucion 5-8-21
:::

**La traza de `((operacion-de-nivel 3) 2 2)`**, con $\cdot$ por el nivel 2 y $+$ por el nivel 1:

```scheme sin-ejecutar
((operacion-de-nivel 3) 2 2)
((operacion-de-nivel 2) 2 ((operacion-de-nivel 3) 2 1))
((operacion-de-nivel 2) 2 ((operacion-de-nivel 2) 2 ((operacion-de-nivel 3) 2 0)))
((operacion-de-nivel 2) 2 ((operacion-de-nivel 2) 2 1))
((operacion-de-nivel 2) 2 2)
4
```

El último paso a su vez baja al nivel 1 y al 0: $2 \cdot 2$ es $2 + (2 \cdot 1)$, que es $2 + 2$, que
es el sucesor del sucesor de 2. Todo se reduce a sumar 1, y por eso los niveles altos tardan tanto:
`(torre 2 4)`, que es 65536, sumaría de a uno cerca de mil millones de veces.

**Versiones que fallan.** Con 1 como valor en cero de todos los niveles, la suma ya falla:
`((operacion-de-nivel 1) 7 0)` da 1, y el error sube por la escalera: `((operacion-de-nivel 2) 3 2)`
da 3 en lugar de 6. Y con los argumentos del nivel anterior al revés, `((operacion-de-nivel (- k 1))
(operacion a (- b 1)) a)`, la suma da `a + 1` para todo `b ≥ 1`: `((operacion-de-nivel 1) 7 5)` es 8,
porque el nivel 0 solo mira su segundo argumento, que ahora es `a`. El orden importa aunque la suma
y el producto conmuten.

**B.** `operacion-de-nivel` devuelve una función, así que basta con nombrarla:
`(define suma (operacion-de-nivel 1))`. Es un `define` de un valor, como el de `cuadrado-repetido` en
el ejemplo 5-8-version-repetida, sin `lambda` y sin parámetros.

**C.** `diagonal` sube de nivel a la vez que agranda los números: `(diagonal 3)` es $3^3 = 27$, y
`(diagonal 4)` es una torre de cuatro cuatros, $4^{4^{4^4}}$, un número que tiene más cifras que
átomos hay en el universo. Ningún nivel fijo crece tan rápido como la
diagonal, y esa es la idea de la función de Ackermann: no se puede escribir con una cantidad fija de
recursiones simples anidadas, como la suma, el producto o la potencia.

**Y Ackermann.** La variante del ejercicio 2-5-29 sube por esta escalera: con `a = 2`, su segundo
argumento elige el nivel y el primero es `b`. Para `x ≥ 1` e `y ≥ 1`, `(ackermann x y)` es
`((operacion-de-nivel (+ y 1)) 2 x)`: con `y = 1`, el doble; con `y = 2`, la potencia de 2; con
`y = 3`, la torre de doses, y `(ackermann 3 3)` es 16, como `(torre 2 3)`.

**Qué comprueba Verificar.** Verificar comprueba que `operacion-de-nivel` devuelva un procedimiento, la aplica en
los niveles 0 a 4 con bases distintas y con `b` igual a 0 y a 1, y guarda dos niveles a la vez para
ver que cada uno conserva su `k`.

**Otras soluciones.** El nivel `k` con `b` es **repetir** `b` veces «aplicar el nivel `k − 1` con
`a` fijo», empezando por el valor en cero: es `repetida` del ejemplo 5-8-version-repetida, con el
nivel anterior como paso. Así se ve que cada nivel es la versión repetida del anterior.

::: solucion 5-8-21 con-repetida
:::

Sin el `define` interno, la función devuelta vuelve a pedirle su propio nivel a la fábrica:

::: solucion 5-8-21 sin-define-interno
:::

**Referencias.** La función de Ackermann es la del ejercicio 2-5-29, y su terminación, con una medida
que es un par, está en la sección 2.6. El producto como suma repetida y la potencia como producto
repetido son los del ejemplo 5-8-version-repetida; `repetida`, del ★ 5-8-01. El capítulo 6 vuelve
sobre la escalera con los numerales de Church: allí la suma, el producto y la potencia son
composiciones de funciones.

## Ejercicio 5-8-22 — Programación por ejemplos {#ejercicio-5-8-22}

**Ejemplos primero.** Con la lista `(el sol de mayo brilla)`, de cinco elementos:

| Patrón | Unidad | `d` | Unidades que entran | Valor |
|---|---|---|---|---|
| `((1 2) (3 4) etc)` | `((1 2))` | 2 | `((1 2))`, `((3 4))`; `((5 6))` ya no | `((el sol) (de mayo))` |
| `(2 1 4 3 etc)` | `(2 1)` | 2 | `(2 1)`, `(4 3)` | `(sol el mayo de)` |
| `(1 3 etc)` | `(1)` | 2 | `(1)`, `(3)`, `(5)` | `(el de brilla)` |
| `((1 2) (2 3) etc)` | `((1 2))` | 1 | cuatro, hasta `((4 5))` | `((el sol) (sol de) (de mayo) (mayo brilla))` |
| `(5 1)` | (sin `etc`) | | | `(brilla el)` |

**A. Llenar una plantilla.** Los casos salen de los datos: un elemento de la plantilla es una
posición o una plantilla. Una posición `p` da `(list-ref l (- p 1))` (las posiciones empiezan en 1
y `list-ref`, en 0); una plantilla da su lista, llenada de la misma manera. Es la recursión de los
árboles de la sección 4.5, con `map` recorriendo un nivel. `corrida` tiene la misma forma, con
`(+ p d)` en lugar del elemento.

**C. Primero de primer orden.** Con dos argumentos, el patrón y la lista, la función se escribe
como cualquier otra. Para un patrón con `etc`:

1. Lo que precede a `etc` son los **bloques**; la unidad es su primera mitad.
2. `d` es la diferencia entre la primera posición de la segunda mitad y la primera de la unidad.
3. Si la mayor posición de la unidad pasa del largo de la lista, la unidad no entra y no queda nada
   más; si no, se llena, y se sigue con la unidad corrida en `d`. Como `d > 0`, la mayor posición
   crece en cada vuelta, y la recursión termina: es generativa, con el argumento de terminación de
   la sección 2.6.

Las unidades llenadas se pegan con `append`: en `(2 1 4 3 etc)` cada unidad aporta dos elementos
sueltos, y en `((1 2) (3 4) etc)`, una lista de dos.

::: solucion 5-8-22 en-dos-pasos
:::

**Después, la fábrica.** En esa versión, `reagrupacion` solo fija el patrón: `(lambda (l)
(reagrupada patron l))`, la currificación de la sección 5.3. La solución principal hace algo más:
analiza el patrón **una vez**, al armar la función (busca `etc`, separa la unidad, calcula `d`), y
la función que devuelve ya tiene `unidad` y `d` a mano. Llamar muchas veces a `en-pares` no vuelve a
analizar el patrón.

::: solucion 5-8-22
:::

**D.** `en-pares` y `pares-intercambiados` son valores que devuelve `reagrupacion`: se definen sin
parámetros, como `sucesores` en el ejemplo 5-8-map-como-ecuacion.

**Una versión que falla.** Con la condición de corte `(>= (apply max (posiciones unidad)) (length
l))`, la última unidad completa se pierde: `(en-pares '(1 2 3 4))` da `((1 2))` en lugar de
`((1 2) (3 4))`. Y si la unidad se corre siempre a partir de la original, `(corrida unidad d)`, en
lugar de la ya corrida, la función repite la segunda unidad sin fin.

**Ambigüedades.** El enunciado decide tres cosas que la fuente deja abiertas: el patrón tiene
exactamente dos copias de la unidad antes de `etc`; lo que no completa una unidad se descarta (como
`plain` en el ejemplo de la fuente, que queda afuera de los pares); y `d` es positivo. Un patrón mal
formado, con `d` igual a 0 o una cantidad impar de bloques, no se comprueba: con `d` igual a 0, la
función no termina. Un sistema de programación por ejemplos de verdad adivina mucho más, por
ejemplo `(1 2 4 8 etc)`, con posiciones que se duplican; el de este ejercicio entiende solo
corrimientos.

**Lo que Verificar no ve.** Que la solución analice el patrón una sola vez: las dos versiones dan
los mismos valores y pasan las mismas pruebas.

**Referencias.** Las funciones que devuelven funciones son las de la sección 5.3; `posiciones`
aplana una plantilla con `mapeo-aplanado` (ejemplo 5-2-combinaciones), como las listas anidadas de
la sección 4.5; la recursión generativa y su argumento de terminación, de la sección 2.6.

## Ejercicio 5-8-23 — Rachas de lluvia {#ejercicio-5-8-23}

**Ejemplos primero.**

| Días | Rachas | Más larga | Milímetros por racha |
|---|---|---|---|
| `(0 3 4 0 0 9)` | `((3 4) (9))` | `2` | `(7 9)` |
| `(5 0 0 1 0 7)` | `((5) (1) (7))` | `1` | `(5 1 7)` |
| `(2 1 6)` | `((2 1 6))` | `3` | `(9)` |
| `(0 0 0)` | `()` | `0` | `()` |
| `()` | `()` | `0` | `()` |

Abril tiene cinco rachas, `(12 5)`, `(3 8 22 1)`, `(4)`, `(7 7 2 15 9)` y `(6)`; la más larga dura
5 días, y en ella cayeron 40 milímetros.

**A. Primero con recursión.** Es la forma de `empaquetada` de la sección 3.5: la recursión sobre el
resto devuelve sus rachas, y el primer día se suma a la primera de ellas o no. En cuatro pasos, con
`(3 4 0 9)`:

1. El ejemplo: `(rachas-de-lluvia '(3 4 0 9))` es `((3 4) (9))`.
2. La estructura: el primer día, `3`, y el resto, `(4 0 9)`.
3. El resultado del resto: `((4) (9))`.
4. Cómo combinar: como el 3 es un día con lluvia y el día siguiente también, el 3 se suma a la
   primera racha.

**Una versión que falla.** Si cada día con lluvia se suma a la primera racha del resto,

```scheme sin-ejecutar
(cons (cons (car dias) (car del-resto)) (cdr del-resto))
```

con `(3 0 4)` el resto da `((4))` y el 3 se pega al 4: `((3 4))`, una racha que en realidad está
cortada por un día seco. El resultado del resto no alcanza: `(0 4)` y `(4)` dan las mismas rachas,
`((4))`, y la respuesta depende de si el día siguiente llovió.

**Lo que hace falta saber del resto.** La recursión tiene que devolver un dato más: la racha que
empieza en el primer día del resto, vacía si ese día fue seco. La alternativa `recursiva` devuelve el
par `(abierta . cerradas)`:

- un día con lluvia se suma a la racha abierta;
- un día seco cierra la abierta, si no estaba vacía, y deja una vacía en su lugar;
- al final, la abierta se agrega a las cerradas si tiene algún día.

**Con un plegado.** El par se puede evitar con otra representación de lo acumulado: una lista de **grupos**
cuyo primero es la racha abierta. Un día con lluvia se suma al primer grupo; un día seco abre un
grupo vacío delante. Los grupos vacíos que dejan los días secos seguidos se quitan al final con
`filtrar pair?`. `plegar-derecha` recorre la lista desde el final, como la recursión: la función
recibe el día y el resultado del resto, y el valor inicial es un solo grupo vacío, `(())`. Con
`(0 3 4 0 0 9)`, de atrás hacia adelante:

| Día | Grupos después del día |
|---|---|
| (inicio) | `(())` |
| 9 | `((9))` |
| 0 | `(() (9))` |
| 0 | `(() () (9))` |
| 4 | `((4) () (9))` |
| 3 | `((3 4) () (9))` |
| 0 | `(() (3 4) () (9))` |

Sin los vacíos, `((3 4) (9))`.

::: solucion 5-8-23
:::

**B y C.** Las dos salen de las rachas sin otra recursión: la más larga es el máximo de sus largos,
`(map length …)` plegado con `max` desde 0, de modo que un mes sin lluvia da 0; los milímetros de
cada racha son su suma, `(apply + racha)`, aplicada a cada una con `map`.

**Ambigüedades del enunciado.** Si la racha es la lista de milímetros o solo su largo: la fuente da
las listas, y con ellas salen B y C. Con dos rachas igual de largas, B no tiene que elegir: devuelve
la cantidad de días.

**Lo que Verificar no ve.** Que A use un solo plegado: las pruebas comparan valores, y la versión
recursiva también pasa.

::: haskell
La fuente está en Haskell. Con `takeWhile` y `dropWhile` (sección 5.4), la misma idea de la
alternativa `con-tomar-mientras`:

```haskell
rachasDeLluvia :: [Int] -> [[Int]]
rachasDeLluvia dias = case dropWhile (== 0) dias of
  []    -> []
  resto -> takeWhile (> 0) resto : rachasDeLluvia (dropWhile (> 0) resto)

rachaMasLarga :: [Int] -> Int
rachaMasLarga = maximum . (0 :) . map length . rachasDeLluvia
```

El `0 :` delante de la lista de largos es el valor inicial del plegado: `maximum` de una lista vacía
es un error. La biblioteca `Data.List` trae además `groupBy`, que junta los elementos vecinos
«equivalentes»; agrupar por «llovió o no» y quedarse con los grupos de días con lluvia da las mismas
rachas.
:::

**Otras soluciones.** La de primer orden, con el par `(abierta . cerradas)` en una función interna:

::: solucion 5-8-23 recursiva
:::

La pista de la fuente: saltear los días secos con `descartar-mientras`, tomar la racha con
`tomar-mientras` y seguir con lo que queda después de ella. Cada llamada recursiva recibe una lista
más corta, porque la racha tomada no está vacía.

::: solucion 5-8-23 con-tomar-mientras
:::

**Referencias.** `empaquetada` es la de la sección 3.5 (L-99 P09), que agrupa los elementos iguales
seguidos; aquí la pregunta no es si dos vecinos son iguales sino si llovió. `tomar-mientras` y
`descartar-mientras` son las del ejercicio 5-4-14; `plegar-derecha`, la de la sección 5.6.

## Ejercicio 5-8-24 — Qué lista gana {#ejercicio-5-8-24}

**Ejemplos primero.** Con `abs`, `(4 -9 2)` contra `(-5 3 2 8)`:

| Posición | Primera | Segunda | `abs` | Resultado |
|---|---|---|---|---|
| 1 | `4` | `-5` | 4 contra 5 | `segunda` |
| 2 | `-9` | `3` | 9 contra 3 | `primera` |
| 3 | `2` | `2` | 2 contra 2 | `empate` |
| 4 | | `8` | (no se compara) | |

Cada lista gana una posición: gana la primera, por la regla del empate. Con el cuadrado,
`(2 -5 1)` contra `(-3 0 4)` da `(segunda primera segunda)`, y gana la segunda. Con `-` como `f`,
el mayor `(f x)` es el menor `x`, y las mismas listas dan `(segunda primera primera)`.

**A. Una posición, después todas.** El resultado de una posición es una función de los dos
elementos:

```scheme sin-ejecutar
(lambda (a b)
  (cond ((> (f a) (f b)) 'primera)
        ((< (f a) (f b)) 'segunda)
        (else 'empate)))
```

La `lambda` ve `f`, que llega como argumento. `map` con dos listas la aplica a los primeros, a los
segundos, y así, y da la lista de resultados.

**Por qué se recortan las listas.** El informe R5RS (6.4) pide que las listas de `map` tengan todas
el mismo largo. Con largos distintos, Racket da un error, y otro intérprete puede cortar en la más
corta: el resultado depende del intérprete. Por eso A recorta las dos al largo de la más corta con
`primeros`, y la cuenta de `map` queda bien definida.

**B. Contar.** Las posiciones que ganó la primera son
`(length (filtrar (lambda (r) (eq? r 'primera)) resultados))`, y las de la segunda, lo mismo con
`segunda`; los empates no cuentan para ninguna. Con `>=` en la comparación, una cuenta igualada da
la primera lista.

**C. La pregunta como argumento.** En lugar de comparar `(f a)` con `(f b)`, se pregunta `(gana? a b)`
y, si no, `(gana? b a)`; si ninguno le gana al otro, es un empate. Entre `(piedra papel tijera)` y
`(tijera tijera piedra)`, la piedra le gana a la tijera, la tijera al papel y la piedra a la tijera:
`(primera segunda segunda)`, y gana la segunda lista.

::: solucion 5-8-24
:::

**B es un caso de C.** «`a` gana» en B quiere decir `(> (f a) (f b))`: con
`(lambda (a b) (> (f a) (f b)))` como `gana?`, C hace lo mismo que B. La alternativa
`desde-la-general` escribe C primero y A y B con ella, y nombra esa fábrica de comparadores
`mayor-segun`.

**Ambigüedades del enunciado.** La fuente deja elegir cualquiera de las dos listas cuando empatan; el
enunciado elige la primera, para que la respuesta sea una sola. Si `gana?` dijera que `a` le gana a
`b` y también que `b` le gana a `a`, la posición contaría para la primera: el `cond` pregunta primero
por ella.

**Lo que Verificar no ve.** Que A use `map` y B, `filtrar` y `length`: las pruebas comparan valores, y
la versión de primer orden pasa igual.

::: haskell
En Haskell, `zipWith` es el `map` de dos listas, y corta en la más corta, de modo que no hace falta
recortar:

```haskell
listaGanadora :: Ord b => (a -> b) -> [a] -> [a] -> [a]
listaGanadora f xs ys
  | ganadas xs ys >= ganadas ys xs = xs
  | otherwise                      = ys
  where ganadas as bs = length (filter id (zipWith (\a b -> f a > f b) as bs))
```

La firma pide solo que los valores de `f` se puedan ordenar (`Ord b`): sirven números, cadenas o
caracteres.
:::

**Otras soluciones.** C primero, y A y B como sus casos particulares:

::: solucion 5-8-24 desde-la-general
:::

La de primer orden recorre las dos listas a la vez y termina cuando se acaba cualquiera de ellas,
así que no necesita recortarlas. En lugar de contar las ganadas de cada lista, lleva la **ventaja**
de la primera: suma uno cuando gana, resta uno cuando pierde. Gana la primera si la ventaja no es
negativa.

::: solucion 5-8-24 primer-orden
:::

**Referencias.** `map` con varias listas es el de la sección 5.1; `filtrar`, el de la sección 5.4;
`primeros`, el de la sección 3.3. El ejercicio 5-8-16 escribe `mapeo-2`, el `zipWith` del curso.

## Ejercicio 5-8-25 — Un único ordenar por criterio {#ejercicio-5-8-25}

**Ejemplos primero.** El plantel del bloque, y los cuatro órdenes pedidos (con el nombre de cada
integrante):

| Integrante | Edad | Ingreso | Virtudes |
|---|---|---|---|
| Julia | 31 | 2019 | 2 |
| Tomás | 24 | 2022 | 1 |
| Irene | 45 | 2008 | 3 |
| Nahuel | 29 | 2019 | 1 |
| Paula | 24 | 2015 | 3 |
| Ciro | 38 | 2022 | 0 |

| Orden | Resultado |
|---|---|
| por ingreso | Irene, Paula, Julia, Nahuel, Tomás, Ciro |
| por edad | Tomás, Paula, Nahuel, Julia, Ciro, Irene |
| por virtudes, de más a menos | Irene, Paula, Julia, Tomás, Nahuel, Ciro |
| por ingreso y edad | Irene, Paula, Nahuel, Julia, Tomás, Ciro |

Los empatados conservan el orden del plantel: Julia antes que Nahuel (2019), Tomás antes que Paula
(24 años), Irene antes que Paula (3 virtudes).

**A. Primero, un comparador por orden.** Sin una fábrica, cada orden escribe su comparador:

```scheme sin-ejecutar
(ordenada-por-mezcla-segun (lambda (x y) (< (integrante-ingreso x) (integrante-ingreso y))) p)
(ordenada-por-mezcla-segun (lambda (x y) (< (integrante-edad x) (integrante-edad y))) p)
```

Las dos `lambda` son iguales salvo el selector, y la receta de abstracción de la sección 5.2 lo
vuelve un parámetro; el orden entre claves, `<`, también. La fábrica recibe los dos y devuelve el
comparador:

```scheme sin-ejecutar
(define (criterio-por clave menor?)
  (lambda (x y) (menor? (clave x) (clave y))))
```

La `lambda` que devuelve ve `clave` y `menor?`: dos comparadores fabricados con claves distintas
conviven sin mezclarse, y una prueba lo comprueba guardando dos a la vez. Es la `lambda` que el ejercicio
5-3-18 escribía dentro de `ordenador-por`, ahora con nombre: allí la fábrica devolvía el ordenador
entero; aquí devuelve solo el criterio, y el ordenamiento es siempre el mismo.

**B. El orden descendente.** Para «de más a menos virtudes», el comparador tiene que responder `#t`
cuando el primero tiene **más** virtudes. `voltear` cambia el orden de los argumentos:
`((voltear c) x y)` es `(c y x)`, y si `c` es «x tiene menos que y», el volteado es «x tiene más que
y». Sigue siendo un orden estricto: dos integrantes con 3 virtudes no van uno antes que el otro.

**Una versión que falla.** Negar el criterio parece lo mismo, pero no lo es:

```scheme sin-ejecutar
(ordenada-por-mezcla-segun
 (lambda (x y) (not ((criterio-por (lambda (i) (length (integrante-virtudes i))) <) x y)))
 p)
```

«No tiene menos» es «tiene más **o igual**»: un orden que no es estricto. `mezcla-segun` pasa
adelante el elemento de la segunda mitad cuando `menor?` dice que va antes, y con un empate ahora lo
dice. Los empatados se invierten: el resultado es Paula, Irene, Julia, Nahuel, Tomás, Ciro, y la
prueba de los empates falla. Para invertir un orden estricto, se voltea; no se niega.

**C. Dos claves con dos ordenamientos.** Como el ordenamiento es estable, se ordena primero por la
clave que desempata, la edad, y después por la principal, el año: el segundo ordenamiento deja a los
del mismo año en el orden que les dio el primero, es decir, por edad. El orden de las dos llamadas
importa: al revés, el resultado queda ordenado por edad, con el año solo como desempate.

::: solucion 5-8-25
:::

**Las firmas.** El único ordenamiento no sabe nada de integrantes: su firma es la de cualquier
lista y cualquier comparador entre sus elementos, y lo que cambia de un orden a otro es solo ese
argumento. Es la respuesta a la nota de la fuente, que pide una función de ordenar «genérica y
única».

**Ambigüedades del enunciado.** La fuente no dice qué hacer con los empates; el enunciado pide que
conserven su orden, y por eso el ordenamiento tiene que ser estable y los comparadores, estrictos.

**Lo que Verificar no ve.** Que B se escriba con `ordenada-por-mezcla-segun`, `criterio-por` y
`voltear`, y que C use dos ordenamientos: las pruebas comparan valores. Un comparador negado sí se
nota, por los empates.

::: haskell
En Haskell, el ordenamiento único es `sortBy`, de `Data.List`, que recibe una función que compara
dos elementos y da `LT`, `EQ` o `GT`; `comparing` es la fábrica de comparadores por clave, y `Down`
invierte un orden. `sortBy` también es estable.

```haskell
data Integrante = Integrante
  { nombre :: String, edad :: Int, ingreso :: Int, virtudes :: [String] }

sortBy :: (a -> a -> Ordering) -> [a] -> [a]

porIngreso, porEdad, porVirtudes :: [Integrante] -> [Integrante]
porIngreso  = sortBy (comparing ingreso)
porEdad     = sortBy (comparing edad)
porVirtudes = sortBy (comparing (Down . length . virtudes))
```

Un `Ordering` dice en una sola respuesta lo que en Scheme hacen dos preguntas, `(menor? x y)` y
`(menor? y x)`, y dos criterios se combinan con `<>`: `comparing ingreso <> comparing edad` es el
comparador de C.
:::

**Otras soluciones.** El ordenamiento por inserción con orden genérico del ejercicio 5-3-18 en lugar
de la mezcla. Es estable, así que los criterios y las pruebas no cambian; solo cambia cuánto cuesta
ordenar una lista larga:

::: solucion 5-8-25 con-insercion
:::

C con un solo ordenamiento: `con-desempate` arma, de dos comparadores, el que usa el segundo solo
cuando el primero no ordena a los dos elementos en ningún sentido. Esta versión usa `sort`, de la
biblioteca del curso, que recibe la lista primero:

::: solucion 5-8-25 un-criterio-compuesto
:::

**Referencias.** `ordenada-por-mezcla-segun` es la del ejemplo 5-3-ordenar-con-comparador;
`ordenada-por-insercion-segun` y `ordenador-por`, las del ejercicio 5-3-18; `voltear`, la del
ejercicio 5-3-04; los registros, los de la sección 4.1.
