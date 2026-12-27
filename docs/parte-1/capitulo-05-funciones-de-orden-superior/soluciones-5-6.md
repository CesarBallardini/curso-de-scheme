---
search: false
---

# Soluciones de la sección 5.6

Soluciones de los ejercicios de la sección «[5.6 Reducir y acumular](./seccion-5-6.md)» del
[capítulo 5](./index.md): los dos ★ del texto y los de su [práctica](./practica-5-6.md), en el
orden de la práctica.

## Ejercicio 5-6-01 — El capítulo 3 con plegados {#ejercicio-5-6-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(largo '(sol luna mar))` | `3` |
| `(largo '())` | `0` |
| `(maximo '(4 11 7))` | `11` |
| `(maximo '(-5))` | `-5` |
| `(reversa '(1 2 3))` | `(3 2 1)` |
| `(mapeo (lambda (x) (* x 10)) '(1 2 3))` | `(10 20 30)` |

Las cuatro funciones ya existen con su propia recursión: `largo` y `maximo` en la sección 3.4,
`reversa` en la 3.3 y la 3.7, `mapeo` en la 5.1. La receta para pasarlas a un plegado es mirar la
versión recursiva y marcar **las dos cosas que cambian**: el valor del caso base y la cuenta que junta
el elemento con el resultado del resto.

**A. `largo`.** La versión de la sección 3.4:

```scheme sin-ejecutar
(define (largo l)
  (if (null? l)
      0
      (+ 1 (largo (cdr l)))))
```

El caso base da 0, y la cuenta suma 1 al largo del resto, sin mirar el elemento. En
`plegar-derecha`, `f` recibe el elemento y el resultado del resto, en ese orden: la cuenta es
`(lambda (x n) (+ n 1))`, con un parámetro `x` que no se usa, y el valor inicial es 0.

**B. `maximo`.** Aquí no hay caso de la lista vacía: el máximo de `'()` no existe, porque `max` no
tiene neutro. El caso base es el de un solo elemento. Para un plegado eso quiere decir que el valor
de partida es el **primer elemento**, y se pliega el resto. Con `plegar-izquierda`, lo acumulado es el
mayor visto hasta ahí, y `max` lo compara con el siguiente: `f` es `max` mismo, sin `lambda`, porque
recibe dos números y devuelve un número.

Si se elige un valor inicial «muy chico», como 0, la función falla con las listas de negativos:

```scheme
(define (plegar-izquierda f inicial l)
  (if (null? l)
      inicial
      (plegar-izquierda f (f inicial (car l)) (cdr l))))

(define (maximo-desde-cero l)
  (plegar-izquierda max 0 l))

(maximo-desde-cero '(-8 -3 -12))
```

Da 0, que no está en la lista. Por eso las pruebas incluyen una lista de negativos.

**C. `reversa`.** La versión de cola de la sección 3.7 lleva un acumulador: cada elemento va adelante
de los ya pasados.

```scheme sin-ejecutar
(define (invertida-sobre l hechos)
  (if (null? l)
      hechos
      (invertida-sobre (cdr l) (cons (car l) hechos))))
```

Es exactamente la forma de `plegar-izquierda`: el acumulador empieza en `'()`, y la cuenta es
`(cons (car l) hechos)`. Pero `plegar-izquierda` le pasa a `f` lo acumulado **primero**, y `cons`
quiere el elemento primero: la `lambda` da vuelta los argumentos, `(lambda (hechos x) (cons x
hechos))`. Si se pasa `cons` directamente, cada par queda con lo acumulado en el `car`, y salen los
pares mal armados del ejemplo 3-7-al-reves: `(((() . 1) . 2) . 3)`.

**D. `mapeo`.** La versión de la sección 5.1 arma la lista con `cons`, del final hacia el principio:
el caso base da `'()`, y la cuenta pone el valor de `f` en el elemento adelante del resultado del
resto. Es la forma de `plegar-derecha`, con `(lambda (x resto) (cons (f x) resto))` y `'()`. El
orden de los elementos se conserva porque el plegado por la derecha rearma la lista en su orden,
como `(plegar-derecha cons '() l)` del ejemplo de la sección.

::: solucion 5-6-01
:::

**¿Qué dirección?** `largo` y `maximo` dan lo mismo con los dos plegados: sumar 1 no depende del
orden, y `max` es asociativa. `reversa` y `mapeo`, en cambio, construyen listas, y ahí la dirección
decide el orden del resultado: por la izquierda, la lista sale al revés. Eso es justo lo que pide
`reversa`, y justo lo que no quiere `mapeo`.

**La tabla.** Las restas de la tabla, con sus valores arriba, muestran la diferencia con un número:
por la derecha, $8 - (5 - (1 - 0)) = 4$; por la izquierda, $((0 - 8) - 5) - 1 = -14$. Con el 8 como
valor de partida, $(8 - 5) - 1 = 2$, que es «a 8 restarle los demás». La suma da 14 en los dos
sentidos.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si una función se llama a sí misma.
La alternativa `con-recursion` pasa las mismas pruebas. Que cada una sea un solo plegado se revisa
leyendo.

**Otras soluciones.** Las versiones recursivas del capítulo 3 y de la sección 5.1, la otra mitad del ejercicio:
la misma función sin orden superior, con las mismas pruebas.

::: solucion 5-6-01 con-recursion
:::

Cada una con el otro plegado. `largo` y `maximo` cambian solo de nombre de plegado y de orden de
los argumentos de la `lambda`. `reversa` por la derecha pone cada elemento al **final** de la
reversa del resto, con `append`, que recorre esa lista entera cada vez: hace del orden de $n^2$ pasos,
como la reversa ingenua del ejemplo 3-3-reversa-ingenua. `mapeo` por la izquierda arma la lista al
revés, y hay que darla vuelta al final.

::: solucion 5-6-01 otra-direccion
:::

**Referencias.** El molde «acumular» es del ejemplo 3-4-producto; `invertida-sobre`, del ejemplo
3-7-al-reves; `mapeo`, del ★ 5-1-01. El ejercicio 5-6-12 escribe `filtrar`, `concatenada` y otras
funciones con un solo plegado, y el 5-6-03 escribe los plegados mismos.

## Ejercicio 5-6-02 — reduccion-izquierda {#ejercicio-5-6-02}

**Ejemplos primero.** Los de la cátedra, y dos que muestran el orden:

| Llamada | Valor | La cuenta |
|---|---|---|
| `((reduccion-izquierda +) '(1 2 3 4 10))` | `20` | $(((1 + 2) + 3) + 4) + 10$ |
| `((reduccion-izquierda max) '(3 5 1 8 6 7))` | `8` | |
| `((reduccion-izquierda -) '(10 4 3))` | `3` | $(10 - 4) - 3$ |
| `((reduccion-izquierda list) '(1 2 3 4))` | `(((1 2) 3) 4)` | anidada a la izquierda |
| `((reduccion-izquierda +) '(42))` | `42` | `f` no se aplica |

**Una función que devuelve una función.** `(reduccion-izquierda f)` no recibe la lista: devuelve la
función que la va a recibir. El cuerpo es entonces una `lambda` de un parámetro, la lista, como en
las fábricas de la sección 5.3:

```scheme sin-ejecutar
(define (reduccion-izquierda f)
  (lambda (l)
    ...))
```

**Los casos, según la lista.** La lista nunca es vacía, así que el caso más chico es el de un solo
elemento: se devuelve ese elemento, sin aplicar `f`. Si hay dos o más, la pista de la cátedra es
reemplazar los dos primeros por `f` aplicada a ellos: `(cons (f (car l) (cadr l)) (cddr l))` es una
lista un elemento más corta, con el resultado parcial adelante. Reducir esa lista da lo mismo que
reducir la original. Paso a paso, con la suma:

| Lista | Qué pasó |
|---|---|
| `(1 2 3 4 10)` | la de partida |
| `(3 3 4 10)` | `(+ 1 2)` en lugar de los dos primeros |
| `(6 4 10)` | `(+ 3 3)` |
| `(10 10)` | `(+ 6 4)` |
| `(20)` | `(+ 10 10)`: queda uno, y es el resultado |

¿Con qué se reduce la lista nueva? Con la misma función, que es `(reduccion-izquierda f)`. Esa
llamada es lo último que hace la `lambda`: está en posición de cola, y nada queda pendiente.

::: solucion 5-6-02
:::

**Una versión que falla.** Reducir primero el resto y aplicar `f` al final se parece mucho:

```scheme
(define (reduccion-mal-orientada f)
  (lambda (l)
    (if (null? (cdr l))
        (car l)
        (f (car l) ((reduccion-mal-orientada f) (cdr l))))))

((reduccion-mal-orientada -) '(10 4 3))
```

Da 9: es $10 - (4 - 3)$, la reducción por la **derecha**, y deja una resta pendiente por elemento.
Con `+` y `max` daría bien, porque son asociativas: por eso las pruebas usan también `-`, `/` y
`list`, que dejan ver hacia dónde se anida la cuenta.

**Qué comprueba Verificar.** Verificar primero comprueba que `(reduccion-izquierda +)` sea un procedimiento, y
después lo aplica. La última prueba guarda dos funciones, una con `+` y otra con `-`, y las aplica a
la misma lista: cada una conserva su `f`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si la recursión es de cola. La
versión mal orientada daría bien con `+`, y otra que reduzca por la izquierda dejando cuentas
pendientes pasaría todas las pruebas. Que la llamada esté en posición de cola se revisa leyendo, como
en la sección 3.7.

**Otras soluciones.** Con un acumulador explícito, el `let` con nombre de la sección 3.7: el
resultado parcial empieza en el primer elemento y recorre el resto, sin armar listas nuevas.

::: solucion 5-6-02 con-acumulador
:::

Y, con el plegado de la sección, una línea: es `plegar-izquierda` con el primer elemento como valor
de partida, como el `maximo` de la cátedra.

::: solucion 5-6-02 con-plegar-izquierda
:::

**Referencias.** `plegar-izquierda` es del ejemplo 5-6-plegar-izquierda; las fábricas de
procedimientos, de la sección 5.3; la recursión de cola, de la sección 3.7. En Haskell esta función
se llama `foldl1` (recuadro de la sección). El ejercicio 5-6-03 escribe la pareja por la derecha, y el
5-6-12 la usa para los plegados que no tienen valor inicial.

## Ejercicio 5-6-03 — Escribir los plegados {#ejercicio-5-6-03}

**Ejemplos primero.** `list` no calcula nada: arma una lista con lo que recibe, y por eso muestra en
qué orden llegan los argumentos y cómo se anidan las llamadas.

| Llamada | Valor |
|---|---|
| `(plegar-derecha list 'fin '(1 2 3))` | `(1 (2 (3 fin)))` |
| `(plegar-izquierda list 'ini '(1 2 3))` | `(((ini 1) 2) 3)` |
| `((reduccion-derecha list) '(1 2 3 4))` | `(1 (2 (3 4)))` |
| `(escena-con-marcas '(1 4))` | `(- x - - x - - -)` |
| `(construir-lista 3 list)` | `((0) (1) (2))` |

**A. Los dos plegados.** Los dos tienen el mismo caso base: la lista vacía da `inicial`. Cambia lo
que se hace con un cons:

- `plegar-derecha` junta el primero con **el plegado del resto**: `(f (car l) (plegar-derecha f
  inicial (cdr l)))`. La cuenta con el primero queda pendiente hasta que vuelve la llamada;
- `plegar-izquierda` junta **lo acumulado** con el primero y sigue: `(plegar-izquierda f (f inicial
  (car l)) (cdr l))`. Nada queda pendiente, y el resultado parcial viaja en `inicial`.

**Una versión que falla.** Con los argumentos de `f` al revés en `plegar-izquierda`, `(f (car l)
inicial)`, la suma y el producto siguen dando bien, porque no les importa el orden. La prueba con
`list` lo revela: da `(3 (2 (1 ini)))` en lugar de `(((ini 1) 2) 3)`. Por eso las pruebas pasan
`list` y `-`, que sí distinguen sus argumentos.

**B. Sin valor inicial.** En `suma-no-vacia` y `producto-no-vacio` cambian dos cosas, como siempre:

1. el caso base, que aquí es el mismo en las dos (la lista de un elemento da ese elemento), y
2. la cuenta que junta el primero con el resultado del resto: `+` o `*`.

Solo la segunda pasa a ser parámetro. Como la cátedra currifica `reduccion-izquierda` (ejercicio
5-6-02), `reduccion-derecha` recibe `f` y devuelve una `lambda` que espera la lista:

```scheme sin-ejecutar
((reduccion-derecha -) '(10 4 3))
(- 10 ((reduccion-derecha -) '(4 3)))
(- 10 (- 4 ((reduccion-derecha -) '(3))))
(- 10 (- 4 3))
9
```

*Concrete Abstractions* pide, después, la misma función con el valor de la lista vacía como
argumento: es `plegar-derecha`, la de la parte A. La diferencia es de dominio: `plegar-derecha`
acepta la lista vacía y `reduccion-derecha` no (con `'()`, `(cdr l)` da un error), y a cambio no
necesita que `f` tenga un valor «neutro». El máximo de una lista no tiene un buen valor para la
vacía, y por eso se escribe con una reducción.

**C. Lo que dice la forma.** `producto` y `escena-con-marcas` difieren en el valor de la vacía (`1`
y `escena-vacia`) y en la función que junta el primero con el resto (`*` y `marcada`). *How to
Design Programs* las abstrae en una función de dos parámetros más, `plegar2`, que es otra vez
`plegar-derecha`: no hace falta escribirla. `marcada` recibe el elemento (la posición) primero y la
escena después, que es justo el orden que pide `plegar-derecha`, así que se pasa sin `lambda`.

**D. Construir una lista.** No hay lista que recorrer: el dato es un número. La recursión va sobre un
contador `i` que sube de 0 hasta `n`, como en `intervalo` de la sección 3.6, y cada paso pone `(f
i)` delante de los siguientes. Un `let` con nombre lleva el contador.

::: solucion 5-6-03
:::

**Lo que Verificar no ve.** Que `producto` y `escena-con-marcas` usen un solo plegado y no se llamen
a sí mismas: las pruebas comparan valores, y la recursión de la sección 3.4 también las pasa.

**Otras soluciones.** La reducción por la derecha de una lista es la reducción por la izquierda de
la lista dada vuelta, con `f` volteada (`voltear`, de la sección 5.3): `(a b c)` da `(f a (f b c))`
por la derecha, y `(c b a)` con `g` igual a `(voltear f)` da `(g (g c b) a)`, que es lo mismo. En
`escena-con-marcas` también sirve `plegar-izquierda`, con `marcada` volteada: el orden de las marcas
no cambia la escena. `construir-lista` es `map` sobre los enteros de 0 a `(- n 1)`.

::: solucion 5-6-03 desde-la-izquierda
:::

**Referencias.** Los plegados son los de los ejemplos 5-6-plegar-derecha y 5-6-plegar-izquierda;
`reduccion-izquierda`, la del ejercicio 5-6-02; `intervalo`, el de la sección 3.6, y `voltear`, el
de la sección 5.3.

## Ejercicio 5-6-04 — Reducciones conocidas {#ejercicio-5-6-04}

**Cómo se arma cada fila.** Cada función de la tabla tiene una versión recursiva de los capítulos 3
y 4, y en todas cambian las mismas dos cosas: el valor de la lista vacía y la cuenta que junta el
primero con el resultado del resto. Esas dos cosas son los argumentos del plegado:

| Función | Vacía | Cuenta |
|---|---|---|
| suma | `0` | `+` |
| producto | `1` | `*` |
| todos verdaderos | `#t` | `(lambda (a b) (and a b))` |
| alguno verdadero | `#f` | `(lambda (a b) (or a b))` |
| unión de listas | `'()` | `append` |
| unión de cadenas (`pegadas`) | `""` | `string-append` |
| concatenar con otra lista | esa lista | `cons` |
| subconjunto | `#t` | `(lambda (x resto) (and (pertenece? x t) resto))` |
| diferencias alternadas | `0` | `-` |

**Qué dirección.** En casi todas da lo mismo, porque la cuenta es asociativa y el valor de la vacía
es su neutro de los dos lados. Hay tres excepciones en la tabla:

- las **diferencias alternadas** salen solo por la derecha: `(- 6 (- 2 (- 9 (- 4 0))))` alterna los
  signos, y por la izquierda, `(- (- (- (- 0 6) 2) 9) 4)`, los resta a todos;
- la **reversa** sale por la izquierda, con `cons` dado vuelta: por la derecha habría que poner cada
  letra al final, con `append`;
- la **concatenación con `cons`** sale por la derecha: por la izquierda, `cons` arma pares mal
  armados, como en el ejemplo 5-6-plegar-izquierda.

**Sin valor inicial.** El mayor, el menor y la unión de imágenes no tienen un valor natural para la
lista vacía (una imagen vacía de cero columnas sirve, pero hay que saber su altura). Se usa el
primero como valor de partida y se pliega el resto, como hace `reduccion-izquierda` del ejercicio
5-6-02.

**Una versión que falla.** `(plegar-derecha and #t respuestas)` no llega a plegar: `and` es una
forma especial, y su nombre como argumento da un error. La `lambda` la
convierte en un procedimiento.

::: solucion 5-6-04
:::

**Lo que Verificar no ve.** Cada fila compara el valor, no la forma: escribir `21` en la primera fila
da ✓, y también `(+ 6 2 9 4)`. Que la respuesta sea un plegado se revisa leyendo. En las filas que dan
un booleano, como el subconjunto, adivinar es fácil: la fila vale por la expresión.

**Referencias.** `pegadas` es la del ejercicio 3-4-09, `concatenada` la de la sección 3.3, y la
unión de conjuntos la de la sección 3.8. La unión de imágenes cumple lo que anunció el ejercicio
5-5-24: allí la hacía `apply map string-append`; aquí, un plegado con `lado-a-lado`.

## Ejercicio 5-6-05 — Con un plegado {#ejercicio-5-6-05}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(union-de-todos '((1 3) (3 5 7) () (7 2)))` | `(1 3 5 7 2)` |
| `(union-de-todos '())` | `()` |
| `(ampliado '(1 2) '(2 3 3 4))` | `(3 4 1 2)` |
| `(invertida-sobre '(a b c) '(x y))` | `(c b a x y)` |
| `(mayor-o-cero '())` | `0` |
| `(con-palabra-duplicada 'ja '(ja que ja))` | `(ja ja que ja ja)` |

**El método: dos cosas que cambian.** Cada función de este ejercicio tiene una recursión de primer
orden que ya se escribió en los capítulos 3 y 4, o que sale de su plantilla. Por ejemplo, la unión
de todos:

```scheme sin-ejecutar
(define (union-de-todos conjuntos)
  (if (null? conjuntos)
      '()                                    ; 1. el valor de la vacía
      (union (car conjuntos)                 ; 2. cómo se junta el primero
             (union-de-todos (cdr conjuntos))))) ;    con lo que dio el resto
```

Lo que cambia de una función a otra son esas dos cosas: el valor de la lista vacía y la cuenta que
junta el primer elemento con el resultado del resto. Son los dos argumentos de `plegar-derecha`, en
ese orden de lectura: primero la cuenta, después el valor de la vacía. Lo demás, la pregunta por la
vacía y la llamada sobre el `cdr`, lo hace el plegado.

**A. La unión de todos.** La cuenta es `union` misma, que recibe un conjunto y el conjunto que dio el
resto: se pasa sin envolverla. El valor de la vacía es el vacío, que no agrega nada a ninguna unión.

**B. Ampliar un conjunto.** La recursión pone cada elemento de `l` en el conjunto que dio el resto, y
la lista vacía deja `s` como estaba. El valor de partida no es `'()`: es `s`. Y `agregado` recibe el
elemento primero y el conjunto después, el orden en que `plegar-derecha` le pasa los argumentos a su
función: `(plegar-derecha agregado s l)`.

**C. `invertida-sobre`.** En la sección 3.7, `hechos` era un acumulador: empezaba con lo que había que
poner al final y cada elemento iba adelante. Es exactamente `plegar-izquierda` con `hechos` como valor
de partida. La función que se le pasa recibe lo acumulado primero, así que da vuelta los argumentos
de `cons`. Con `plegar-derecha` los elementos quedarían en su orden: hay que dar vuelta `l` antes,
como hace la alternativa.

**D. El personal.** El total de horas es una suma: `map` saca las horas y `plegar-derecha` las suma
con `+` y 0. El promedio divide la suma de las tarifas por `length`. Con tarifas enteras el promedio
puede ser racional, como `2001/2`; con una lista vacía, divide por 0 y da error, por eso el enunciado
pide una lista no vacía.

**E. El mayor, o 0.** `max` no tiene neutro entre todos los números, pero sí entre los no negativos: 0
no le gana a ninguno, y es justo lo que el enunciado pide para la vacía.

**F. La compra.** La cuenta junta un renglón con el total del resto: `(+ (* cantidad precio) total)`.
Aquí la `lambda` recibe datos de tipos distintos: un renglón y un número. Es la firma
`(a b -> b)` de `plegar-derecha`, con `a` un renglón y `b` un número.

**G. Duplicar una palabra.** La versión recursiva tiene dos casos para el primer elemento: si es `p`,
va dos veces adelante del resto; si no, una. Los dos casos van adentro de la `lambda`, con un `if`. La
comparación es `equal?`, para que sirva también con cadenas.

**H. Completar la plantilla.** En `multiplo-de-alguno?`, la `lambda` recibe un divisor `d` y la
respuesta del resto. La respuesta es «`n` es múltiplo de `d`, o de alguno de los otros»:
`(or (= (remainder n d) 0) resto)`. Una versión intermedia que pasa `or` directamente no funciona: `or` es
una forma especial, no un procedimiento, y no se puede pasar como argumento.

El total de kilos se escribe de dos maneras. Con un solo plegado, la `lambda` saca los kilos del par y
los suma al total. Con `map`, primero se sacan todos los kilos, `(map cdr pedido)`, y después se
suman con `+`: la `lambda` desaparece, porque `+` ya recibe dos números.

::: solucion 5-6-05
:::

**¿Qué dirección?** En las partes A, B, D, E, F y H, las dos direcciones dan lo mismo, porque `+`,
`max`, `or`, `union` y `agregado` no dependen del orden en que se recorre (para la unión y el
conjunto ampliado, el orden de los elementos cambia, pero el conjunto es el mismo). La C y la G sí
dependen, porque arman una lista: por la izquierda los elementos salen al revés. Es lo que pide la
C; en la G hay que dar vuelta el resultado al final, como hace la alternativa.

**Ambigüedades del enunciado.** Los conjuntos son listas sin repetidos, y su orden no está fijado: las
pruebas los ordenan antes de comparar. El libro de MacLennan pide la «tarifa horaria promedio» sin
decir si se pondera por las horas; aquí es el promedio simple de las tarifas.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si una función se llama a sí misma
ni cuántos plegados usa. Eso se revisa leyendo.

**Otras soluciones.** Cada función con el otro plegado. La `lambda` recibe ahora lo acumulado primero,
y por eso `agregado` ya no se pasa tal cual. `con-palabra-duplicada` por la izquierda arma la lista al
revés y la endereza con `reverse`, y la tarifa promedio cuenta los empleados en el mismo recorrido que
suma las tarifas, con un par, como el ejemplo 5-6-registros.

::: solucion 5-6-05 otra-direccion
:::

**Referencias.** `union` y `agregado` son de los ejemplos 3-8-interseccion y 3-8-conjuntos;
`invertida-sobre`, de la sección 3.7; la barrera de empleado, del ejemplo 4-1-registros;
`multiplo-de-alguno?`, del ejercicio 3-8-20, que la escribe con recursión, y del 5-4-06, que la
escribe con `alguno?`. Duplicar cada elemento de una lista, sin elegir cuál, es el ejercicio 3-5-01
(L-99 P14).

## Ejercicio 5-6-06 — Predecir plegados {#ejercicio-5-6-06}

**Cómo se lee cada fila.** Tres preguntas ordenan cualquier expresión con funciones de orden
superior:

1. **Qué recibe la función que se pasa.** `map` con una lista le pasa un argumento; con dos listas,
   dos. `filtrar` le pasa uno. Los dos plegados le pasan dos: el elemento y el resultado del resto
   (`plegar-derecha`) o lo acumulado y el elemento (`plegar-izquierda`).
2. **En qué orden se hacen las cuentas.** Por la derecha, la primera cuenta que se termina es la del
   último elemento con el valor inicial; por la izquierda, la del valor inicial con el primero. Por
   eso `"uno-dos-tres-"` termina en guion y `"panquesosollunaab"` empieza por el último par.
3. **Qué tipo tiene lo acumulado.** No tiene que ser del tipo de los elementos: en la fila del par
   `(14 . 5)` es un par que lleva la suma y la cantidad, y en las trazas, una cadena.

**Las aridades equivocadas.** Una función con la aridad equivocada da un error solo cuando se la
llama. `(plegar-derecha car '() '(1 2))` llega a llamar `(car 2 '())`, y `filtrar` con una `lambda`
de dos parámetros llama `((lambda (x tope) …) 3)`. Pero `(plegar-izquierda (lambda (x) (* x 2)) 1
'())` da 1: con la lista vacía, el plegado devuelve el valor inicial sin llamar a `f`. Scheme no
revisa la aridad de un argumento cuando lo recibe, solo cuando lo aplica.

**Los huecos.** En cada uno, el tipo dice qué va: el primer argumento de `filtrar` es un predicado,
el de `map` una función que transforma un elemento, y el de un plegado, una función de dos
argumentos. En la tercera fila, el plegado con `cons` y `'()` rearma la lista, y la `lambda` cambia
cada par por su `car` antes de ponerlo: es `map car`, escrito con un plegado.

**Las firmas.** Se leen de adentro hacia afuera. `(filtrar pair? ll)` es una lista de listas;
`map` cambia cada una por su suma, que es un número; `todos?` da un booleano. Como las listas se
suman, son de números: `misterio` recibe `(lista-de (lista-de numero))` y devuelve `booleano`.

**Las trazas.** En la traza A, cada paso agrega una llamada pendiente a `separados-por-coma`, y las
cuentas se hacen al volver, empezando por el último nombre. En la traza B no queda nada pendiente:
cada paso es una sola llamada a `plegar-izquierda`, y lo hecho viaja en el segundo argumento. El
resultado sale con los nombres al revés, porque cada uno se pone **delante** de lo acumulado.

::: solucion 5-6-06
:::

**Lo que Verificar no ve.** En las filas de la parte B, que la expresión tenga la forma pedida:
`'(6 14 12)` escrito a mano también da ✓. En las trazas, cada paso vale lo mismo que la expresión
de partida, así que cualquier expresión con ese valor da ✓: el paso correcto es el que hace una sola
reducción.

**Referencias.** La traza con `string-append` es la que anunció la solución del ejercicio 5-1-04:
*How to Design Programs* la pide con el `foldl` de Racket, que le pasa a la función el elemento
primero; con `plegar-izquierda` va lo acumulado primero, y por eso `antepuesto-con-coma` recibe los
argumentos en ese orden. Las firmas siguen la notación del ejercicio 5-1-17, y el par
`(cantidad . total)` acumulado en un recorrido es el del ejemplo 5-6-registros.

## Ejercicio 5-6-07 — Qué abstracción {#ejercicio-5-6-07}

**Cómo se elige.** La forma del resultado dice cuál:

| El resultado | La abstracción |
|---|---|
| una lista del mismo largo, un valor por elemento, en el mismo orden | `map` |
| una lista con algunos de los elementos, sin cambiarlos, en su orden | `filtrar` |
| cualquier otra cosa armada con todos los elementos: un número, un booleano, una lista en otro orden | un plegado |
| algo que no sale de recorrer una lista: el dato es un número, o la búsqueda se detiene antes | ninguna de las tres |

Un plegado puede hacer lo de los otros dos (el ejercicio 5-6-01 escribe `mapeo` con un plegado),
pero cuando `map` o `filtrar` alcanzan, dicen más con menos: quien lee `filtrar` sabe, sin leer la
`lambda`, que el resultado tiene algunos de los elementos de la lista.

**Las expansiones.** Desarmar una llamada en sus cuentas es la regla de sustitución de la sección
2.2, hecha hasta el final. `map` deja una llamada a `f` por elemento, dentro de un `list`; `filtrar`,
una pregunta por elemento, que aporta el elemento o nada; un plegado, una `f` anidada dentro de otra,
con el valor inicial en el fondo. La fila del `cond` se detiene en el primero que cumple, como
`primero-que-cumple` de la sección 5.4: ninguna de las tres se detiene.

**El plegado con `even?`.** El plegado no revisa la aridad de `f`: arma las mismas llamadas que con
`+`, y el error aparece al intentar la primera, `(even? 3 #t)` por la derecha y `(even? #t 1)` por la
izquierda.

**Los huecos.** Para la suma de días, la `+` y el `0` del plegado ya están: falta el nombre del
plegado y el `map` que saca el día de cada fecha. Para contar los que no son átomos hay dos caminos,
como dice el examen original: filtrar los pares y medir la lista, o contar con un plegado que suma
1 por cada par. El segundo no arma ninguna lista intermedia.

::: solucion 5-6-07
:::

**Lo que Verificar no ve.** En la parte D, que la expresión tenga los huecos completados y no
otra forma: `5` también da ✓.

**Referencias.** Las tres abstracciones vienen de las secciones 5.1 (`map`), 5.4 (`filtrar`) y
5.6 (los plegados); contar sin filtrar vuelve en el ejercicio 5-6-15.

## Ejercicio 5-6-08 — Lluvia por mes {#ejercicio-5-6-08}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(lluvia-total '(marzo enero) lluvias)` | `275`: 147 + 128 |
| `(lluvia-total '(abril mayo abril) lluvias)` | `233`: abril cuenta dos veces |
| `(lluvia-de-la-tabla '(abril mayo abril) lluvias)` | `137`: abril cuenta una vez |
| `(lluvia-total '(junio octubre) lluvias)` | `22`: octubre no está y suma 0 |
| `(talle-desde 97 86 rangos-de-saco)` | `m` |
| `(talle-desde 80 86 rangos-de-saco)` | `sin-talle` |

**A. Recorrer la lista pedida.** Con recursión, la lluvia de la lista vacía es 0, y la de una lista no
vacía es la del primer mes más la del resto:

```scheme sin-ejecutar
(define (lluvia-total meses tabla)
  (if (null? meses)
      0
      (+ (valor-de (car meses) tabla 0)
         (lluvia-total (cdr meses) tabla))))
```

La cuenta tiene dos etapas mezcladas: buscar el mes y sumar. Separadas, la búsqueda es un `map` con
una `lambda` que ve la tabla, `(lambda (m) (valor-de m tabla 0))`, y la suma es el plegado con `+` y 0,
como en el ejemplo 5-6-sumatoria-con-plegar. El 0 de `valor-de` es lo que hace que un mes ausente no
rompa la suma: con `#f` como valor por omisión, `+` recibiría un booleano.

**B. Recorrer la tabla.** Los tres huecos son las tres etapas, de adentro hacia afuera:

1. `filtrar` se queda con los pares cuyo mes está en la lista pedida:
   `(lambda (par) (pertenece? (car par) meses))`.
2. `map` saca los milímetros de cada par: `cdr`, sin `lambda`, porque ya es una función de un
   argumento.
3. El plegado suma: `+`.

Las dos versiones dan lo mismo si la lista pedida no tiene repetidos. Con repetidos, la A suma el mes
cada vez que aparece, y la B, una sola: la pregunta de `filtrar` es si el mes se pidió, no cuántas
veces. La tabla del ejercicio muestra las dos cuentas paso a paso.

**C. `talle-desde` con un plegado.** La recursión del ejercicio 3-9-41 lleva el comienzo del rango de
una llamada a la siguiente. Hay una manera más corta de verlo, la de su alternativa
`un-solo-comienzo`: si la medida no llega a `desde`, no hay talle; si llega, el talle es el del
**primer** rango cuyo final supera a la medida. «El primero que cumple» es un plegado por la derecha:

- **El valor de la vacía:** `sin-talle`, porque si ningún final supera a la medida, quedó después del
  último rango.
- **La cuenta:** la `lambda` recibe un rango y lo que encontró el resto. Si la medida es menor que el
  final del rango, responde su talle; si no, lo que encontró el resto.

Como en `alguno?` con un plegado, el rango que responde tapa a todos los de después. La pregunta por
`desde` queda afuera del plegado, en un `if`, porque se hace una sola vez.

::: solucion 5-6-08
:::

**¿Qué dirección?** En A y B, la suma da lo mismo en las dos. En C, no: por la izquierda, el último
rango que cumple taparía a los anteriores, y 97 daría `xxl`. Por eso, si se quiere la izquierda, lo
acumulado tiene que recordar si ya se encontró el talle.

**Ambigüedades del enunciado.** El examen de Berkeley no dice qué pasa con un mes que no está en la
tabla. Aquí suma 0, y la tabla lo muestra con `#f` para ver el error que se evita.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `talle-desde` se llama a sí misma.
Eso se revisa leyendo.

**Otras soluciones.** La lluvia total sin `map`: la `lambda` del plegado busca el mes y lo suma. Y
`talle-desde` por la izquierda, como la recursión original: lo acumulado es un par con el comienzo del
rango siguiente y el talle encontrado hasta ahí, que empieza en `(desde . sin-talle)`. Un rango cambia
el talle solo si todavía no se encontró ninguno y la medida está entre su comienzo y su final.

::: solucion 5-6-08 con-comienzo
:::

**Referencias.** `valor-de` es de la sección 3.9; `talle-desde`, del ejercicio 3-9-41, que la sección
3.9 había anunciado como un plegado; el filtro y la suma, del ejemplo 5-6-sumatoria-con-plegar.

## Ejercicio 5-6-09 — Promedios y máximos {#ejercicio-5-6-09}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(promedio-ponderado '((8 . 6) (6 . 4) (10 . 2)))` | `23/3`: $(48 + 24 + 20) / 12 = 92/12$ |
| `(prioridad-maxima '())` | `0` |
| `(precio-maximo '((yerba . 3500) (aceite . 4800)))` | `4800` |
| `(mas-caro '((aceite . 4800) (queso . 4800)))` | `(aceite . 4800)`: el primero |
| `(suma-de-cubos-de-impares '(1 2 3 4 5))` | `153`: $1 + 27 + 125$ |

**A. Dos sumas.** El promedio ponderado es un cociente: arriba, la suma de cada nota por sus horas;
abajo, la suma de las horas. Cada suma, con recursión, sería una función con 0 para la vacía y `+`
para juntar el primero con el resto: es `plegar-derecha + 0` sobre la lista que da un `map`. Para la
de arriba, el `map` multiplica `car` por `cdr`; para la de abajo, saca el `cdr`. Con notas y horas
enteras, el promedio puede salir racional, como `23/3`; y con la lista vacía, las dos sumas son 0 y
la división da error: por eso el enunciado pide una lista no vacía.

**B. La mayor prioridad.** `map` saca la prioridad de cada regla, con el selector de la barrera, y el
plegado se queda con la mayor. El valor de la vacía es 0: como las prioridades son positivas, 0 no le
gana a ninguna, y es lo que el enunciado pide sin reglas.

**C. Con `acumula`.** `acumula` recibe la cuenta y el valor de la vacía, y **devuelve** la función que
pliega: `(acumula max 0)` es una función que espera la lista. Por eso la llamada lleva dos pares de
paréntesis: `((acumula max 0) (map cdr productos))`.

`mas-caro` no devuelve un número, sino el par entero, y la lista no es vacía. Es el molde del ejemplo
5-6-registros para el legajo del que más cobra: el primero es el valor de partida, y la `lambda`
compara lo mejor hasta ahí con el producto siguiente. Que un empate deje al primero depende de usar
`>` y no `>=`: con `>=`, el aceite y el queso empatan y queda el queso.

**D. Una tubería.** Tres etapas, de adentro hacia afuera: `filtrar` con `odd?`, `map` con el cubo y el
plegado con `+`. Es la suma de cuadrados de impares del ejemplo 5-6-sumatoria-con-plegar, con otro
término.

::: solucion 5-6-09
:::

**¿Qué dirección?** Las sumas y `max` dan lo mismo en las dos. `mas-caro` sí depende: por la izquierda,
con `>`, el primero de un empate llega antes y se queda.

**Otras soluciones.** Cada una en un solo recorrido, sin `map` ni `filtrar`: la `lambda` del plegado
hace también su trabajo. El promedio lleva las dos sumas a la vez en un par, `(puntos . horas)`, como
el par `(cantidad . total)` del ejemplo 5-6-registros. `mas-caro` por la derecha parte del último, y
para que un empate deje al primero usa `>=`: el de más adelante llega después y gana.

::: solucion 5-6-09 un-solo-plegado
:::

**Referencias.** `acumula` y `plegar-derecha` son del ejemplo 5-6-plegar-derecha; el máximo con el
primero como valor de partida, del ejemplo 5-6-registros; la tubería con `filtrar`, del ejemplo
5-6-sumatoria-con-plegar.

## Ejercicio 5-6-39 — Una cadena repetida n veces {#ejercicio-5-6-39}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(cadena-repetida "ja" 3)` | `"jajaja"` |
| `(cadena-repetida "-" 0)` | `""` |
| `(cadena-repetida "la " 2)` | `"la la "` |

**La recursión de la sección 3.6.** El ejemplo 3-6-repetida la escribe con la plantilla de los
naturales:

```scheme sin-ejecutar
(define (cadena-repetida s n)
  (if (= n 0)
      ""                                         ; el valor para 0
      (string-append s (cadena-repetida s (- n 1)))))  ; cómo se junta una copia
```

Las dos cosas que cambian respecto de `suma` son `""` en lugar de 0 y `string-append` en lugar de `+`.
Pero `plegar-derecha` recorre una **lista**, no un número: hace falta una lista con un elemento por
cada copia.

**Del número a la lista.** `(intervalo 1 n)` tiene `n` elementos, y `map` cambia cada uno por `s`: la
`lambda` recibe el número y no lo mira, `(lambda (i) s)`. Con `n` igual a 3 y `"ja"`, la lista es
`("ja" "ja" "ja")`. Con `n` igual a 0, `intervalo` da la vacía, y el plegado devuelve su valor de
partida, `""`: el caso de 0 sale solo.

**El plegado.** `string-append` recibe dos cadenas y da una: es una cuenta de la forma `(a b -> b)`,
con `a` y `b` cadenas, y se pasa sin envolverla. `""` es su neutro, como 0 lo es de `+`: una versión
intermedia con `'()` como valor de partida da error, porque `string-append` no recibe una lista.

::: solucion 5-6-39
:::

**¿Qué dirección?** `string-append` es asociativa y `""` es neutro de los dos lados: las dos direcciones
dan lo mismo. Con todas las copias iguales, el orden ni siquiera se nota.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `cadena-repetida` se llama a sí
misma. Eso se revisa leyendo.

**Otras soluciones.** Por la izquierda, y sin `map`: el plegado recorre los números de `intervalo` sin
mirarlos, y cada uno agrega una copia a lo acumulado. Y sin plegado: `string-append` recibe cualquier
cantidad de cadenas, y `apply`, de la sección 1.5, le pasa la lista entera de una vez.

::: solucion 5-6-39 con-plegar-izquierda
:::

::: solucion 5-6-39 con-apply
:::

**Referencias.** La versión recursiva es la del ejemplo 3-6-repetida; `intervalo`, de la sección 3.6;
el molde «`map` sobre un intervalo y después plegar» es el del ejemplo 5-6-sumatoria-con-plegar.

## Ejercicio 5-6-10 — Componer una lista de funciones {#ejercicio-5-6-10}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((encadenada (list cdr car)) '(1 2 3))` | `2`: primero `cdr`, después `car` |
| `((encadenada '()) 'colcha)` | `colcha` |
| `(suma-de-valores-en (list abs - (lambda (x) (* 3 x))) -5)` | `-5`: 5 + 5 − 15 |
| `(suma-de-valores-en '() 9)` | `0` |
| `((suma-de-funciones (list abs -)) -3)` | `6` |
| `((suma-de-funciones '()) 7)` | `0` |

**La recursión de primer orden.** Las tres ya están escritas con recursión en la sección 5.5 (la
alternativa `con-recursion`, más abajo). Las tres tienen la forma de `suma` del ejemplo
5-6-plegar-derecha, y en cada una cambian las mismas dos cosas:

| Función | Valor de la lista vacía | Cuenta que junta la primera función `f` con el resultado del resto |
|---|---|---|
| `encadenada` | `(lambda (x) x)` | `(componer resto f)` |
| `suma-de-valores-en` | `0` | `(+ (f x) suma)` |
| `suma-de-funciones` | `(lambda (x) 0)` | `((elevada +) f resto)` |

Con esas dos cosas como argumentos de `plegar-derecha`, cada función es una línea.

**A.** La cuenta recibe una función `f` de la lista y la cadena ya armada del resto, en ese orden,
porque `plegar-derecha` le pasa primero el elemento. `f` se aplica **antes** que el resto, y en
`componer` la que se aplica primero va a la derecha: `(componer resto f)`. El valor de la vacía es la
identidad: componer con ella no cambia nada, como sumar 0.

La versión que falla pasa `componer` tal cual:

```scheme
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(define (componer f g)
  (lambda (x) (f (g x))))

((plegar-derecha componer (lambda (x) x) (list cdr car)) '(1 2 3))
```

Da error: es la `compuesta` del ejemplo de la sección, que aplica primero `car`, y `cdr` de 1 no
existe. La primera fila de la tabla de predecir lo muestra con números: `sucesor` de `doble` de 5 es
11, no 12.

¿Y por la izquierda? `plegar-izquierda` pasa primero lo acumulado, la cadena de las funciones ya
vistas, y después la nueva, que se aplica al final: `(componer f hecha)`. Es la alternativa
`con-plegar-izquierda`. Las dos direcciones dan la misma función porque la composición es
asociativa y la identidad es su neutro (la tercera fila de la tabla): lo que decide el orden de
aplicación es el lugar de cada función dentro de `componer`, no la dirección del plegado.

**B.** La cuenta junta una función con la suma de los valores de las demás: suma su valor en `x`.
`x` no es un argumento del plegado: la `lambda` lo ve porque está escrita dentro de
`suma-de-valores-en`, como en las fábricas de la sección 5.3. Es la suma del ejemplo de la sección
con un paso más, aplicar la función antes de sumar: `(plegar-derecha + 0 (map (lambda (f) (f x))
fs))` hace lo mismo en dos etapas, como la tubería del ejemplo 5-6-sumatoria-con-plegar.

**C.** Aquí lo que se pliega son funciones, y el resultado también es una función. La suma de dos
funciones es `(elevada +)`, del ejercicio 5-5-16, que recibe dos funciones y devuelve una. La suma
de ninguna función es la que vale 0 en todas partes, `(lambda (x) 0)`: un valor inicial que es una
función, como la identidad en **A**. La sección 5.7 da nombre a estas funciones constantes.

::: solucion 5-6-10
:::

**Las filas de predecir.** Plegar con `componer` sin dar vuelta sus argumentos da la `compuesta` del
ejemplo de la sección, y la dirección del plegado no cambia el resultado. La última fila pone el
valor inicial de la suma, 0, donde va el de la composición: el plegado arma la cadena sin quejarse, y
el error aparece solo al aplicarla, cuando se intenta llamar a 0.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones se llaman a sí
mismas, y la alternativa `con-recursion` las pasa todas. Que cada una sea un solo plegado se revisa
leyendo.

**Otras soluciones.** Por la izquierda, con lo acumulado primero:

::: solucion 5-6-10 con-plegar-izquierda
:::

La `lambda` de **A** es `componer` con los argumentos dados vuelta: `(voltear componer)`, del
ejercicio 5-3-04. Y **C** se puede escribir a partir de **B**, esperando el `x`:

::: solucion 5-6-10 con-voltear
:::

Las de la sección 5.5, con su propia recursión, que pasan las mismas pruebas:

::: solucion 5-6-10 con-recursion
:::

**Referencias.** `compuesta` y `acumula` son del ejemplo 5-6-plegar-derecha; `encadenada`, del
ejercicio ★ 5-5-01; `suma-de-valores-en`, del 5-5-03; `elevada` y `suma-de-funciones`, del 5-5-16;
`voltear`, del 5-3-04. `empaque-sucesivo`, del ejercicio 5-4-16, también es un plegado por la
izquierda: lleva el empaque de una prueba a la siguiente, como `encadenada` lleva el valor de una
función a la siguiente.

## Ejercicio 5-6-11 — Cuándo coinciden los dos plegados {#ejercicio-5-6-11}

**Las dos formas.** Con `list` como `f`, el plegado no calcula: muestra la forma de las cuentas.
Para una lista $(x_1\ x_2\ x_3)$ y un valor inicial $e$, con $\oplus$ en lugar de `f`:

$$
\text{derecha: } x_1 \oplus (x_2 \oplus (x_3 \oplus e)) \qquad
\text{izquierda: } ((e \oplus x_1) \oplus x_2) \oplus x_3
$$

Los elementos están en el mismo orden; cambian los paréntesis y el lugar de $e$.

**Qué tiene que cumplir la operación.** Para que las dos formas den lo mismo alcanza con dos
propiedades:

1. **Asociativa:** $(a \oplus b) \oplus c = a \oplus (b \oplus c)$, para mover los paréntesis.
2. **Con $e$ neutro de los dos lados:** $e \oplus a = a = a \oplus e$, para que $e$ desaparezca
   en los dos extremos.

`+` con 0, `*` con 1, `append` con `'()` y `string-append` con `""` cumplen las dos. Las filas que
dan distinto fallan en una:

- `-`, `/` y el promedio de dos no son asociativas;
- `append` con `(z)` y «quedarse con el primero» son asociativas, pero su valor inicial no es neutro.

La suma con 5 da lo mismo por otro camino: `+` también es **conmutativa**, así que el 5 puede
cambiar de lugar. `max` con 0 sobre naturales cumple las dos propiedades, porque con naturales el 0
es neutro de `max`. Con números negativos ya no: `(plegar-derecha max 0 '(-3 -1))` da 0, que no
está en la lista.

**Los inexactos.** Con números inexactos, `+` no es asociativa del todo: cada suma redondea al
flonum más cercano, y sumar en otro orden redondea otras cuentas. `(0.3 0.6 0.1)` da `1.0` por la
derecha y `0.9999999999999999` por la izquierda. Los mismos números, exactos (`3/10`, `6/10`,
`1/10`), dan 1 por los dos lados. El ejemplo 5-6-plegar-izquierda muestra lo mismo con
`(0.1 0.2 0.3)`.

**Contar el trabajo.** Las tres versiones de `absolutas` dan el mismo resultado; *How to Design
Programs* pregunta cuál conviene.

| Con 1000 distancias | `absolutas-con-map` | `absolutas-con-reversa` | `absolutas` |
|---|---|---|---|
| sumas | 499 500 | 999 | 999 |
| pares nuevos | 500 500 | 2999 | 2000 |
| cuentas pendientes a la vez | 1000 | 999 | 0 |

- `absolutas-con-map` corre todas las distancias siguientes en cada paso: el trabajo crece con el
  cuadrado del largo. Con 2000 distancias, hace cuatro veces más sumas.
- `absolutas-con-reversa` evita eso dando vuelta el resto: así el plegado por la derecha encuentra
  primero la distancia que va después del primer punto. Es lineal, pero arma dos listas de más y
  deja 999 cuentas pendientes.
- `absolutas` lleva la última distancia absoluta en lo acumulado, como un acumulador de la sección
  3.7: es lineal, arma una sola lista de más (la que da vuelta `reverse`) y no deja nada pendiente.

La pregunta del libro, «¿usa un acumulador?», tiene respuesta en la tabla: la versión con `reverse`
lo simula dando vuelta la lista para que el plegado por la derecha la recorra desde el principio;
`plegar-izquierda` lo tiene de por sí.

::: solucion 5-6-11
:::

**Lo que Verificar no ve.** En la parte C, la fila compara números: escribir `2999` o
`(+ 999 1 999 1000)` da lo mismo. La cuenta, desarmada, es la que explica el número.

**Referencias.** La sección 3.10 cuenta pasos y pares de la misma manera, y la 3.7 presenta los
acumuladores. El ★ 5-6-01 ya comparó las dos direcciones con la resta y la suma; el ejemplo
5-6-plegar-izquierda, con los inexactos.

## Ejercicio 5-6-12 — map, filtrar y más con un plegado {#ejercicio-5-6-12}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(filtrar even? '(3 8 5 2))` | `(8 2)` |
| `(cuantos-cumplen odd? '(3 8 5 2))` | `2` |
| `(tomar-mientras odd? '(3 5 4 7))` | `(3 5)` |
| `(valor-del-polinomio 3 '(4 0 -1 2))` | `49` = 4 + 3 · (0 + 3 · (−1 + 3 · 2)) |
| `(unidos - '(10 4 3))` | `9` = 10 − (4 − 3) |
| `(rechazados even? '(3 8 5 2))` | `(3 5)` |
| `(maximo-segun abs '(3 -8 5))` | `-8` |
| `(cremallera-con list '(1 2 3) '(a))` | `((1 a))` |
| `(repartida '(1 2 3 4))` | `((1 3) (2 4))` |

**La recursión de primer orden.** Todas están escritas con recursión en los capítulos 3 a 5 (la
alternativa `con-recursion`, más abajo). Para cada una, las dos cosas que cambian respecto de `suma`
son el valor de la lista vacía y la cuenta que junta el primer elemento `x` con el resultado `r` del
resto:

| Función | Valor de la vacía | Cuenta que junta el elemento con `r` |
|---|---|---|
| `filtrar` | `'()` | `(if (p x) (cons x r) r)` |
| `cuantos-cumplen` | `0` | `(if (p x) (+ r 1) r)` |
| `suma-segun` | `0` | `(+ (f x) r)` |
| `tomar-mientras` | `'()` | `(if (p x) (cons x r) '())` |
| `concatenada` | `l2` | `(cons x r)` |
| `valor-del-polinomio` | `0` | `(+ a (* x r))`, con el coeficiente `a` como elemento |
| `valores-en` | `'()` | `(cons (f x) r)`, con la función `f` como elemento |
| `mejores-notas` | `'()` | `(cons (apply max x) r)` |

Cada fila es una `lambda` y un valor inicial para `plegar-derecha`, en ese orden de argumentos: el
elemento primero y el resultado del resto después.

**A y B.** Contar, sumar y filtrar tienen la misma recursión, que la sección 5.4 escribía tres veces:
cambia solo qué se hace con el elemento. Contar es sumar 1 por cada uno que cumple; filtrar es poner
adelante el que cumple.

**C.** `tomar-mientras` es `filtrar` con una sola diferencia: cuando el elemento no cumple, se tira
también lo que dio el resto, porque nada de lo que viene después puede entrar. La cuenta se hace igual
con todos los elementos de la lista, pero el último `'()` borra lo que se juntó después de él.

`descartar-mientras`, la otra mitad del ejercicio 5-4-14, no sale tan fácil. Cuando el primero
cumple, la respuesta es la del resto; pero cuando no cumple, la respuesta es **la lista desde ese
elemento**, entera, y el plegado no la tiene: solo tiene el elemento y el resultado del resto, en el
que puede faltar algo que se descartó. La salida es que el plegado devuelva un par: el resultado y la
lista original del resto, que se rearma con `cons`.

```scheme
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(define (descartar-mientras p l)
  (car (plegar-derecha (lambda (x par)
                         (let ((desde-x (cons x (cdr par))))
                           (cons (if (p x) (car par) desde-x) desde-x)))
                       (cons '() '())
                       l)))

(descartar-mientras odd? '(1 3 4 5))
```

Da `(4 5)`. Funciona, pero rearma la lista para no perderla: la recursión del ejercicio 5-4-14, que
devuelve `l` sin tocarla, es más clara.

**D.** El ejemplo de la sección ya lo mostró: plegar con `cons` rearma la lista, y si el valor inicial
es `l2` en lugar de `'()`, la rearma sobre `l2`.

**E.** La regla de Horner anida las cuentas hacia la derecha, como el plegado: el valor de los
coeficientes que siguen se multiplica por `x` y se le suma el coeficiente actual. Con `'(4 0 -1 2)` y
`x` = 3, de atrás hacia adelante: 2; −1 + 3 · 2 = 5; 0 + 3 · 5 = 15; 4 + 3 · 15 = 49. `x` no es un
argumento de la `lambda`: la ve porque está escrita dentro de `valor-del-polinomio`.

**F y G.** `valores-en` es el `map` al revés del ejercicio 5-5-03: el elemento de la lista es una
función, y lo que se le hace es aplicarla a `x`. En `mejores-notas` el elemento es una lista de notas,
y lo que se le hace es tomar su máximo.

**H.** `unidos` no tiene valor para la lista vacía: el caso base es la lista de un elemento. Al
plegado hay que darle uno, y la primera idea es usar `'()` como marca de «todavía nada»:

```scheme
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(define (unidos-ingenuo op l)
  (plegar-derecha (lambda (x r) (if (null? r) x (op x r))) '() l))

(list (unidos-ingenuo - '(10 4 3))
      (unidos-ingenuo (lambda (a b) '()) '(1 2 3)))
```

La primera da 9, bien; la segunda da 1 en lugar de `()`. Cuando `op` devuelve `'()`, el plegado lo
confunde con la marca y se olvida de lo que ya hizo. La solución envuelve el resultado en una lista:
`'()` quiere decir «todavía nada», y `(list v)` es el resultado `v`, cualquiera sea, incluso `'()`. Al
final, `car` lo desenvuelve. La prueba «una op que devuelve la vacía» separa las dos versiones.

**I.** Por la izquierda, lo acumulado son los rechazados ya vistos, y cada uno nuevo va adelante: la
lista sale al revés, como en la `reversa` del ejemplo 5-6-plegar-izquierda, y `reverse` la endereza al
final. Sin el `reverse`, `(rechazados even? '(3 8 5 2))` da `(5 3)`. Por la derecha no hace falta
darla vuelta (está en la alternativa `otras-formas`).

**J.** Lo acumulado es la respuesta para los elementos ya vistos: `#f` al principio para «alguno»,
`#t` para «todos». `or` y `and` no se pueden pasar al plegado, porque son formas especiales; van
dentro de la `lambda`. Por la izquierda, el plegado recorre la lista entera aunque la respuesta ya
esté decidida; el `or` solo evita calcular el resto de la división. Con una lista sin divisores, nadie
divide a `n`: `#f`; una lista sin notas no tiene ninguna baja: `#t`, como `todos?` de la sección 5.4.

**K y L.** `reduccion-izquierda` empieza con el primer elemento como lo acumulado. Para `cabeza`, la
función se queda siempre con lo acumulado: el primero nunca se reemplaza. Para `maximo-segun`, con el
de mayor `f` de los dos; como gana el acumulado cuando `f` empata (la comparación es `>`, no `>=`), el
primero de los empatados se queda. Con `>=` ganaría el último, y la prueba «en un empate, la
primera» lo detecta.

**M.** Cada número da la lista de dos `(x -x)`, y `mapeo-aplanado` concatena esas listas. Con `map`
saldría una lista de pares de números, `((4 -4) (-1 1))`.

**N.** Un plegado recorre una sola lista, y la cremallera necesita avanzar por dos. Por la izquierda,
lo acumulado puede ser un par: lo que falta recorrer de `l2` y los resultados ya hechos (al revés, como
en **I**). Con cada `x` de `l1` se toma el primero de lo que falta de `l2`; si ya no queda nada, el par
no cambia. Para `(cremallera-con list '(1 2 3) '(a))`:

| `x` | Lo que falta de `l2` | Hechos |
|---|---|---|
| (inicio) | `(a)` | `()` |
| 1 | `()` | `((1 a))` |
| 2 | `()` | `((1 a))` |
| 3 | `()` | `((1 a))` |

Al final se toma el `cdr` del par y se lo da vuelta.

**O.** Por la derecha, el resultado del resto es un par de listas: las de lugar impar y las de lugar
par **del resto**. Al poner `x` adelante, todos los del resto corren un lugar: los que eran impares
pasan a ser pares, y al revés. Por eso `x` va al frente de los que eran pares del resto, y las dos
listas cambian de lugar. Con `'(a b c d e)`, de atrás hacia adelante: `((e) ())`, `((d) (e))`,
`((c e) (d))`, `((b d) (c e))`, `((a c e) (b d))`.

::: solucion 5-6-12
:::

**Ambigüedades del enunciado.** La guía de la cátedra no dice qué da `aprobado?` con una lista sin
notas, ni `multiplo-de-alguno?` sin divisores; aquí se fijan `#t` y `#f`, los valores de `todos?` y
`alguno?` con la lista vacía. Tampoco dice cuál gana un empate en `maximo-segun`: se fija el primero.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si una función se llama a sí misma,
ni qué plegado usa, ni si usa uno solo. La alternativa `con-recursion` pasa las mismas pruebas. Eso se
revisa leyendo.

**Otras soluciones.** Con la otra dirección donde se puede; `mapeo-aplanado` como un plegado con
`append`; `unidos` y `cremallera-con` con un plegado cuyo resultado es una **función**. En `unidos`,
plegar el resto de la lista da la función que espera el elemento anterior y lo une con lo que sigue;
se aplica al primero. En `cremallera-con`, plegar `l1` da la función que espera lo que queda de `l2`:
cada paso consume un elemento de cada lista, y cuando `l2` se acaba, el resto ya no se mira.

::: solucion 5-6-12 otras-formas
:::

Las versiones con su propia recursión, de las secciones anteriores:

::: solucion 5-6-12 con-recursion
:::

**Referencias.** `filtrar` y `rechazados` son de la sección 5.4 (ejercicio 5-4-01), `tomar-mientras`
y `descartar-mientras`, del ejercicio 5-4-14; `cuantos-cumplen`, del 5-1-17; `suma-segun`, del 5-2-13;
`valores-en`, del 5-5-03; `unidos`, del 5-2-12; `concatenada`, de la sección 3.3; `cremallera`, del
3-5-04; `mapeo-aplanado`, de la sección 5.2; `reduccion-izquierda`, del ★ 5-6-02. La regla de Horner
ya apareció en el ejercicio 2-3-01, para un polinomio fijo. La guía de plegados de la cátedra (en Haskell)
llama `sumarSegun`, `esMultiploDeAlguno`, `aprobo`, `mejoresNotas`, `pam`, `cabeza`, `maximoSegun`,
`aparearCon` y `positivosYNegativos` a las funciones de **B**, **J**, **G**, **F**, **K**, **L**, **N** y
**M**; aquí llevan nombres de valor, en castellano.

## Ejercicio 5-6-13 — Acumular los términos de una serie {#ejercicio-5-6-13}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(productoria (lambda (i) i) 1 (lambda (i) (+ i 1)) 5)` | `120` = 1 · 2 · 3 · 4 · 5 |
| `(productoria (lambda (i) i) 3 (lambda (i) (+ i 1)) 2)` | `1`: no hay términos |
| `(acumulacion cons '() (lambda (i) (* 10 i)) 1 (lambda (i) (+ i 1)) 4)` | `(10 20 30 40)` |
| `(acumulacion - 0 (lambda (i) i) 1 (lambda (i) (+ i 1)) 4)` | `-2` = 1 − (2 − (3 − (4 − 0))) |
| `(acumulacion-filtrada + 0 odd? (lambda (i) (* i i)) 1 (lambda (i) (+ i 1)) 5)` | `35` = 1 + 9 + 25 |
| `(suma-de-primos 1 10)` | `17` = 2 + 3 + 5 + 7 |

**A y B.** `productoria` es `sumatoria` con las dos cosas de siempre cambiadas: el valor cuando no
quedan términos, 1 en lugar de 0, y la cuenta que junta el término con el resultado del resto, `*`
en lugar de `+`. 1 es el neutro del producto: el valor inicial equivocado, 0, daría 0 con cualquier
serie. El factorial de `n` es la productoria de la identidad de 1 a `n`; con `n` = 0 no hay términos,
y da 1, como debe.

**C.** Las dos cosas que cambian pasan a ser argumentos, como en el ejemplo 5-6-plegar-derecha:
`acumulacion` es a `sumatoria` lo que `plegar-derecha` es a `suma`. `sumatoria` es
`(acumulacion + 0 …)` y `productoria`, `(acumulacion * 1 …)` (la alternativa `desde-la-filtrada`).
Con `cons` y `'()` la acumulación arma la lista de los términos, en orden; con la resta se ve que las
cuentas se anidan hacia la derecha.

**D.** Un caso más en la recursión: si el valor `a` no pasa el filtro, no aporta ningún término, y el
resultado es el del resto. Hay que fijarse en qué mira el filtro: el **valor** `i`, no el término.
En la prueba «el filtro mira el valor», los valores pares 2, 4 y 6 dan los términos 3, 5 y 7.

**E y F.** Las dos son una línea con `acumulacion-filtrada`: la operación, su neutro, el filtro y el
término. En **F**, el filtro pregunta por el `gcd`; `n` mismo no entra, porque el intervalo termina en
`n − 1`.

::: solucion 5-6-13
:::

**El plegado.** `acumulacion` hace tres cosas en una sola recursión: recorre los valores de `i`,
calcula el término de cada uno y los junta. El ejemplo 5-6-sumatoria-con-plegar las separó en tres
etapas, y lo mismo vale aquí: la lista de los valores (el `intervalo` de la sección 3.6, con un paso
cualquiera), `map` del término, y `plegar-derecha` con `op` e `inicial`. La versión filtrada agrega una
etapa, `filtrar`, antes del `map`: el filtro mira los valores. Cada etapa se prueba sola, a cambio de
armar listas intermedias.

::: solucion 5-6-13 con-plegado
:::

**Otras soluciones.** Al revés de como se escribieron: la filtrada primero, y la acumulación como la
filtrada con un filtro que deja pasar a todos.

::: solucion 5-6-13 desde-la-filtrada
:::

**Una versión con acumulador.** SICP pide también la versión con recursión de cola, que lleva el
resultado parcial en un parámetro como `suma-desde` de la sección 3.7. Esa versión hace las cuentas
en el otro orden, `(op (termino b) … (op (termino a) inicial))`, y con `+` y `*` da lo mismo; con
`cons` o con la resta, no. Las pruebas «con `cons`» y «la resta se anida a la derecha» la rechazan,
porque el enunciado fija el anidamiento de `sumatoria`. Es la misma diferencia que hay entre
`plegar-derecha` y `plegar-izquierda`.

**Referencias.** `sumatoria` es del ejemplo 5-2-sumatoria; `primo?`, del ejercicio 2-5-02;
`intervalo`, de la sección 3.6; la tubería, del ejemplo 5-6-sumatoria-con-plegar. `acumulacion` no es
`acumulado` de la sección 5.2 ni `acumula` del ejemplo 5-6-plegar-derecha: aquí los términos salen de
un recorrido numérico, no de una lista.

## Ejercicio 5-6-14 — Encontrar el error {#ejercicio-5-6-14}

**A. Una prueba que pasa por casualidad.** `menor-de-dos` compara `(< x x)`, que nunca es verdadero,
así que devuelve siempre `y`, su segundo argumento. En `plegar-izquierda`, el segundo argumento de
`f` es el elemento que llega, y cada paso cambia lo acumulado por ese elemento: al final queda el
último.

```scheme sin-ejecutar
(minimo '(2 9 4))
(plegar-izquierda menor-de-dos 2 '(9 4))
(plegar-izquierda menor-de-dos 9 '(4))       ; (menor-de-dos 2 9) da 9
(plegar-izquierda menor-de-dos 4 '())        ; (menor-de-dos 9 4) da 4
4
```

El error no se ve cuando el último elemento es el menor (o es igual al menor): `(5 3 1)`,
`(3 8 3)`, `(9 4 4 2)` y toda lista de un elemento. Por eso una prueba sola, como `(4 9 2)`, no
alcanza: las pruebas tienen que poner el menor en distintos lugares, al principio, en el medio y al
final. La corrección es una letra: `(< x y)`.

**B. Dos errores que se tapan.** Con `reduccion-derecha`, la cuenta de `(1 2 3)` es
`(f 1 (f 2 3))`. La `lambda` llama `total` a su primer parámetro y `nuevo` al segundo, pero
`reduccion-derecha` le pasa el elemento primero y el resultado del resto después:

```scheme sin-ejecutar
(f 2 3)     ; total = 2, nuevo = 3: 2 + 9 = 11
(f 1 11)    ; total = 1, nuevo = 11: 1 + 121 = 122
```

Ese es el primer error: **los parámetros están en el orden de `plegar-izquierda`**. Corregido, con
`(lambda (nuevo total) …)`, da 8: `(f 2 3)` es 3 + 4 y `(f 1 7)` es 7 + 1. Falta el 9: el último
elemento, 3, es el valor de partida de la reducción y nunca pasa por la `lambda`. Ese es el segundo
error: **una reducción sin valor inicial solo sirve cuando el resultado es del mismo tipo que los
elementos y el último ya es un resultado parcial**, como en la suma o el máximo. Aquí el resultado
parcial de `(3)` debería ser 9, no 3. Con `plegar-derecha` y 0 como valor de la vacía, cada
elemento pasa por la `lambda`, y la lista vacía también funciona.

**Una corrección que engaña.** Cambiar `reduccion-derecha` por `reduccion-izquierda` da 14 con
`(1 2 3)`: el orden `(total nuevo)` es el de la izquierda, pero ahora el que no se eleva es el
primero, y 1 al cuadrado es 1. Con `(2 3)` da 11 en lugar de 13. Las pruebas de Verificar incluyen
esa lista, y también `(5)`, que con cualquier reducción da 5.

::: solucion 5-6-14
:::

**Otras soluciones.** La `lambda` original, con lo acumulado primero, es justo la que pide
`plegar-izquierda`: con 0 como valor de partida, la suma sale bien sin tocar la `lambda`. Y el menor
de dos números es `min`, de R5RS.

::: solucion 5-6-14 por-la-izquierda
:::

Separar las dos tareas también evita el problema: `map` eleva cada número y el plegado solo suma,
con una función, `+`, que no distingue el orden de sus argumentos.

::: solucion 5-6-14 con-map
:::

**Referencias.** `reduccion-derecha` es la del ejercicio 5-6-03, y la suma de cuadrados con `map` y un plegado, la del ejemplo
5-6-sumatoria-con-plegar.

## Ejercicio 5-6-15 — Completar plegados {#ejercicio-5-6-15}

**Qué va en cada hueco.** Cada hueco es la función que junta un elemento con lo que hay hasta ahí, y
su lugar dice el orden de sus argumentos: en `plegar-derecha` y `reduccion-derecha`, el elemento
primero; en `plegar-izquierda`, lo acumulado primero.

**A. Plegar procedimientos.** Los elementos de la lista son procedimientos, y el resultado también:
la función del hueco recibe dos procedimientos y devuelve uno. La cuenta es
`(f + (f / (f * -)))`, y tiene que dar `/`. Una manera es preguntarle a cada procedimiento qué hace:
`/` es el único de los cuatro que da 2 con 6 y 3 (los otros dan 9, 18 y 3).

```scheme sin-ejecutar
(f * -)     ; (* 6 3) es 18: se queda con -
(f / -)     ; (/ 6 3) es 2: se queda con /
(f + /)     ; (+ 6 3) es 9: se queda con /
```

**Ambigüedades.** «Que dé la división» admite respuestas que no buscan nada, como una función que
devuelve `/` sin mirar sus argumentos (abajo, en «Otras soluciones»). El examen original las acepta:
lo que pide es entender que lo plegado puede ser cualquier valor, también un procedimiento.

**B. Contar sin filtrar.** La recursión de primer orden, la de la tabla del ejercicio 5-1-17, es:

```scheme sin-ejecutar
(define (cuantos-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ 1 (cuantos-cumplen p (cdr l))))
        (else (cuantos-cumplen p (cdr l)))))
```

Lo que cambia respecto de la suma son las dos cosas de siempre: la vacía vale 0, y la cuenta que
junta el elemento con el resultado del resto es «sumar 1 si cumple». Las dos ramas del `cond` pasan
a un `if` dentro de la `lambda`, que recibe el elemento y la cuenta del resto:
`(lambda (x n) (if (p x) (+ n 1) n))`.

**Una versión que falla.** `(lambda (n x) (if (p x) (+ n 1) n))`, con lo acumulado primero, es la
de `plegar-izquierda`. Pasada a `plegar-derecha`, pregunta `(p n)` por la cuenta y no por el
elemento: con `even?`, cuenta cuántas veces la cuenta parcial es par.

**C. El último que cumple.** Por la izquierda, lo acumulado es «el último que cumplió hasta ahora»,
y empieza en `#f`. Cada elemento que cumple lo reemplaza; los demás lo dejan como está. Por la
derecha saldría el **primero** que cumple: cada elemento que cumple taparía a los de su derecha. La
dirección del plegado decide cuál de los dos se encuentra.

::: solucion 5-6-15
:::

**Lo que Verificar no ve.** Que cada respuesta sea un solo plegado: una `cuantos-cumplen` recursiva
o hecha con `filtrar` y `length` también pasa las pruebas.

**Otras soluciones.** El examen de Berkeley plantea el conteo con una reducción **sin** valor
inicial, sobre la lista con un 0 adelante: `(cons 0 l)`. El 0 hace de valor de partida, y como es el
primero, con `reduccion-izquierda` (ejercicio 5-6-02) la función recibe la cuenta primero y cada
elemento después. El mismo recurso sirve para `ultimo-que-cumple`, con `#f` adelante.

::: solucion 5-6-15 sin-valor-inicial
:::

**Referencias.** `cuantos-cumplen` con recursión está en el ejercicio 5-1-17, y con `filtrar`, en el
5-4-05; la solución del ejercicio 5-4-02 anunció este conteo sin filtrar. `primero-que-cumple` es el de la sección 5.4, y
`reduccion-derecha` y `reduccion-izquierda`, las de los ejercicios 5-6-03 y 5-6-02.

## Ejercicio 5-6-16 — Consultas con plegados {#ejercicio-5-6-16}

**Ejemplos primero.** Con el curso de las pruebas,
`((ana 8 4) (bruno 5 7) (carla 9 9) (dario 6 5) (elena 3 2) (fede 7 6))`:

| Llamada | Valor |
|---|---|
| `(el-mayor > '(3 8 5))` | `8` |
| `(el-mayor (lambda (a b) (> (cdr a) (cdr b))) '((x . 2) (y . 7) (z . 7)))` | `(y . 7)`: empate, el primero |
| `(todos-por-debajo? '((10 30 20) (1 50 30) (30 40 90)) 90)` | `#f`: el 90 no es menor |
| `(cuantos-aprueban-solo-el-primero curso)` | `2`: Ana y Darío |
| `(nombres-de-aprobados curso)` | `(ana bruno carla fede)` |
| `(promedios-de-parciales curso)` | `(19/3 . 11/2)`: 38/6 y 33/6 |
| `(multiplos-y-no-multiplos 3 '(3 4 6 9 10))` | `(3 . 2)` |

**A. Un `map`.** Cada par da un par nuevo, con el `car` cambiado y el `cdr` igual: no hay nada que
plegar. La `lambda` ve `n` porque está escrita adentro de la función.

**B. Completar `el-mayor`.** La plantilla ya pone el primero como valor de partida y recorre el resto
por la izquierda: la `lambda` recibe el mejor hasta ahí y el elemento siguiente, en ese orden. Si el
siguiente es mayor, lo reemplaza; si no, el mejor sigue:
`(lambda (mejor x) (if (mayor? x mejor) x mejor))`. Con un empate, `mayor?` da `#f` y el que ya
estaba se queda: el primero. Una versión intermedia que pregunta al revés,
`(lambda (mejor x) (if (mayor? mejor x) mejor x))`, da el mismo mayor cuando no hay empates, pero
con un empate se queda con el último: la prueba «un empate deja el primero» da `(z . 7)`.

**C. Dos maneras de preguntar por todos.** Una sublista está por debajo de `n` si su mayor lo está:
`(< (el-mayor > sub) n)`, y todas lo están si `todos?` lo dice de cada una. La versión con plegados une
las sublistas con `(plegar-derecha append '() listas)`, la `pegadas` del ejercicio 3-4-09, y pregunta
por cada número con `and` adentro de una `lambda`, como el `todos?` del ejemplo 5-6-plegar-derecha:
`and` no se puede pasar como argumento.

**D. El curso.** Contar sin filtrar es sumar 1 solo cuando el alumno cumple: el valor de la vacía es 0,
y la `lambda` devuelve `(+ cuenta 1)` o `cuenta`. Los nombres de los aprobados son una tubería:
`filtrar` con la pregunta por el promedio y `map car`. Los promedios necesitan dos sumas en un solo
recorrido: lo acumulado es un par, que empieza en `(0 . 0)`, como en el ejemplo 5-6-registros; al
final, cada suma se divide por la cantidad.

**E. Dos cuentas a la vez.** Otra vez un par: cada número suma 1 al `car` si es múltiplo y al `cdr`
si no. El 0 es múltiplo de cualquier número, y `remainder` lo dice: su resto es 0.

**F. Promesa del ejercicio 3-9-17.** Su recursión de `tablas-sumadas` era:

```scheme sin-ejecutar
(define (tablas-sumadas a b)
  (if (null? a)
      b                                         ; el valor de la vacía
      (con-puntos-sumados (car (car a)) (cdr (car a))
                          (tablas-sumadas (cdr a) b))))  ; la cuenta
```

Las dos cosas que cambian son `b` y «sumar el par al resultado del resto». La `lambda` recibe el par
y la tabla del resto, y llama a `con-puntos-sumados`. `puntos-acumulados` es todavía más corta:
`tablas-sumadas` ya recibe una tabla y lo que dio el resto, así que se pasa tal cual, con `'()` para la
vacía, sobre la lista que da un `map` con la tabla de cada carrera.

**G. Promesa del ejercicio 4-1-38.** Su recursión tenía como caso base `(cons 0 '())` y como cuenta
«sumar el efecto al saldo del resto y poner el concepto delante de los del resto». Son los dos
argumentos del plegado, y la `lambda` hace lo que hacía el `let`: recibe el resumen del resto ya
calculado, una vez.

::: solucion 5-6-16
:::

**¿Qué dirección?** Las sumas y las cuentas dan lo mismo en las dos. `el-mayor` va por la izquierda
porque la plantilla lo pide y porque así el primero de un empate llega antes. `resumen` va por la
derecha porque los conceptos quedan en su orden; por la izquierda salen al revés. Las tablas de F
pueden quedar en otro orden según la dirección, y las pruebas las ordenan antes de comparar.

**Ambigüedades del enunciado.** La guía de Alicante aprueba con 5 y pondera los parciales; aquí se
aprueba con 6 y el promedio es simple, y los promedios del curso son un par porque hay dos parciales.
`(todos-por-debajo? '() n)` es `#t`, como `todos?` con la vacía.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si una función se llama a sí misma,
si usa `filtrar` donde no debía ni cuántos plegados hace.

**Otras soluciones.** `con-izquierda-sumada` con un plegado que rearma la lista; `el-mayor` con
`reduccion-izquierda` del ejercicio 5-6-02, que ya parte del primero; `todos-por-debajo?` como en la
guía, con «ningún número llega a `n`», `(not (alguno? …))`, y con un plegado adentro de otro sin unir
las listas; las demás por la izquierda. `puntos-acumulados` por la izquierda suma la tabla de cada
carrera a la de las anteriores, como la alternativa `de-cola` del ejercicio 3-9-17.

::: solucion 5-6-16 otro-plegado
:::

**Referencias.** `todos?` y `alguno?` con plegados son del ejemplo 5-6-plegar-derecha; el par
acumulado, del ejemplo 5-6-registros; `reduccion-izquierda`, del ejercicio 5-6-02. Las recursiones que
aquí se pliegan son las de los ejercicios 3-9-17 (el campeonato) y 4-1-38 (los movimientos).

## Ejercicio 5-6-17 — Matrices como listas de listas {#ejercicio-5-6-17}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(plegar-n + 0 '((1 2 3) (4 5 6) (7 8 9) (10 11 12)))` | `(22 26 30)`: 1 + 4 + 7 + 10, 2 + 5 + 8 + 11, 3 + 6 + 9 + 12 |
| `(plegar-n list 'fin '((1 2) (3 4)))` | `((1 (3 fin)) (2 (4 fin)))` |
| `(producto-interno '(1 2 3) '(4 5 6))` | `32`: 4 + 10 + 18 |
| `(matriz-por-vector '((1 2) (3 4)) '(1 1))` | `(3 7)` |
| `(transpuesta '((1 2 3) (4 5 6)))` | `((1 4) (2 5) (3 6))` |
| `(matriz-por-matriz '((1 2) (3 4)) '((5 6) (7 8)))` | `((19 22) (43 50))` |

**A. Primero, una función concreta.** Las sumas de las columnas se escriben como la `transpuesta`
del ejercicio 5-1-15: la primera columna es `(map car ls)`, y las demás son las columnas de
`(map cdr ls)`. Solo que la primera columna, en lugar de quedar como está, se suma:

```scheme
; De la sección 5.6.
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(define (sumas-de-columnas ls)
  (if (null? (car ls))
      '()
      (cons (plegar-derecha + 0 (map car ls))
            (sumas-de-columnas (map cdr ls)))))

(sumas-de-columnas '((1 2 3) (4 5 6) (7 8 9) (10 11 12)))
```

Los máximos de las columnas, o sus productos, repiten todo salvo **dos cosas**: la operación con
que se pliega cada columna, `+`, y su valor inicial, `0`. Pasan a ser los parámetros `f` e
`inicial`, y la función es `plegar-n`. La pregunta que termina es la de 5-1-15: `(null? (car ls))`,
no `(null? ls)`. La cantidad de listas no cambia nunca; lo que se acorta son las listas, y cuando la
primera se vacía, todas lo están. Con `(null? ls)`, después de la última columna quedaría
`(() () () ())`, y `(map car …)` pediría el `car` de una lista vacía: un error.

Cada columna se pliega **por la derecha**, como pide el enunciado: con `list`, que muestra el
anidamiento, la primera columna `(1 3)` da `(1 (3 fin))`. Con `+` daría lo mismo plegar por la
izquierda; con `-`, no: la prueba de la resta lo ve.

**B. Un `map` y un plegado.** MacLennan escribe el producto interno como la reducción por `+` del
`map` del producto aplicado a los pares de elementos. En Scheme, `map` con dos listas forma los
pares y multiplica en un solo paso: `(map * '(1 2 3) '(4 5 6))` es `(4 10 18)`, y el plegado con `+`
y `0` lo suma. La dirección da lo mismo, porque `+` es asociativa y 0 es su neutro; se elige
`plegar-derecha`. Con vectores vacíos la suma es 0, el valor inicial.

**C. Una fila por vez.** Cada elemento del resultado sale de una fila de `m` sola: es un `map`, con
una `lambda` que ve a `v`.

**D. La transpuesta es un `plegar-n`.** Plegar una lista con `cons` y `()` la rearma igual (ejemplo
5-6-plegar-derecha). Plegar cada columna así deja cada columna como lista: la lista de las columnas,
que es la transpuesta. `(plegar-n cons '() '((1 2 3) (4 5 6)))` es `((1 4) (2 5) (3 6))`.

**E. Filas por columnas.** El elemento $(i, j)$ del producto es el producto interno de la fila $i$
de `a` con la columna $j$ de `b`. Las columnas de `b` son las filas de su transpuesta, y para una
fila de `a`, los productos internos con todas ellas son `(matriz-por-vector columnas fila)`, con las
columnas en el lugar de la matriz. La fila $i$ del resultado es eso, y el resultado, su `map` sobre
las filas de `a`.

::: solucion 5-6-17
:::

La transpuesta se calcula una vez, en el `let`, fuera de la `lambda`. Escrita adentro, se
calcularía de nuevo para cada fila de `a`: el mismo valor, $n$ veces.

**Cuánto cuesta.** *The Scheme Programming Language* arma este paquete con vectores, y pide
rehacerlo con listas anidadas y comparar. Contando multiplicaciones, como en la sección 3.10, el
producto de dos matrices de $n \times n$ hace $n^2$ productos internos de $n$ multiplicaciones
cada uno: $n^3$, con listas o con vectores. La diferencia está en llegar a una columna: con un
vector, el elemento $(i, j)$ se lee en un paso, con `vector-ref`; con listas, una columna de `b` se
arma recorriendo todas sus filas. Por eso conviene transponer `b` una sola vez, con $n^2$ pasos,
antes de empezar: después cada columna es una lista que se recorre en orden, como una fila.

**Ambigüedades del enunciado.** Una matriz sin filas, `()`, no tiene primera lista que mirar, y
`plegar-n` daría error; por eso el enunciado pide al menos una. Las funciones no revisan que los
tamaños sean compatibles: `map` con listas de distinto largo es un error en R5RS.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si **B** a **E** usan recursión ni
si **D** usa `plegar-n`. Eso se revisa leyendo.

**Otras soluciones.** La transpuesta en una línea del ejercicio 5-1-15, `(apply map list m)`, que
allí quedó para multiplicar matrices. Con ella, `plegar-n` es plegar cada fila de la transpuesta:
la recursión queda escondida en `map` y en `apply`.

::: solucion 5-6-17 apply-map-list
:::

**La tabla.** La suma de todos los elementos es una composición: el `map` de la suma de cada fila,
y la suma de esa lista. Con `max` en lugar de `+` es el mayor elemento, y el valor inicial 0 sirve
solo porque los números de `m` son positivos; con negativos haría falta partir de un elemento, como
`maximo` del ejemplo 5-6-registros.

**Referencias.** La transpuesta con recursión y con `apply map list` es el ejercicio 5-1-15; las
matrices con recursión de primer orden, el ejercicio 3-5-24; `producto-interno` como tubería, el
ejercicio 5-5-06. Que `cons` y `()` rearmen la lista está en el ejemplo 5-6-plegar-derecha.

## Ejercicio 5-6-18 — Emparejar plegados de listas anidadas {#ejercicio-5-6-18}

**El plegado de una lista anidada.** Las funciones de la sección 4.5 sobre listas anidadas tienen
todas la misma forma. `cantidad-atomos`, por ejemplo:

```scheme
(define (atomo? x)
  (not (pair? x)))

(define (cantidad-atomos l)
  (cond ((null? l) 0)
        ((atomo? (car l)) (+ 1 (cantidad-atomos (cdr l))))
        (else (+ (cantidad-atomos (car l))
                 (cantidad-atomos (cdr l))))))

(cantidad-atomos '(a (b c) ((d)) e))
```

Comparada con `aplanada` o con `apariciones-profundas`, cambian **tres** cosas, no dos: el valor de
la lista vacía (`0`), lo que aporta un átomo (`1`) y la cuenta que junta el resultado del primero
con el del resto (`+`). En una lista plana el aporte del elemento quedaba adentro de la cuenta; aquí
el primero puede ser un átomo o una lista, y los dos casos se juntan con la misma cuenta: la del
átomo pasa por `hoja`, y la de la lista, por la recursión. Los tres lugares son los parámetros
`inicial`, `hoja` y `combinar` de `(plegar-profundo hoja combinar inicial l)`.

Su firma es `(atomo -> b) (b b -> b) b (lista-de s-expresion) -> b`: `combinar` recibe dos
resultados del mismo tipo `b`, el del primero y el del resto, porque el primero puede ser una
lista, que también da un `b`. Es el `tree-accumulate` de los cursos de 6.001.

**A. Cómo se empareja.** Conviene leer cada llamada como «cada átomo se cambia por `hoja` de él,
cada `cons` por `combinar` y la vacía del final de cada lista por `inicial`»: es lo que hace
`plegar-derecha` con una lista plana, a todas las profundidades. Con `cons` y `()` la lista se
rearma: la llamada que copia es la de la identidad, y la que envuelve cada átomo, la de `list`.
Con `+` y `0` la cuenta es numérica: cada átomo aporta 1, y se cuentan. Con `append` y `()`, lo que
`hoja` devuelve se pega en una sola lista plana: si `hoja` es `list`, se aplana.

La que invierte cambia el orden de `combinar`: pone el resultado del primero **detrás** del
resultado del resto. Como el resultado del primero ya está invertido, si era una lista, la inversión
llega a todas las profundidades: `(b c)` sale `(c b)`. La descripción que sobra, «invierte solo el
primer nivel», es la de `plegar-derecha` con esa misma `lambda`, que no entra en las sublistas.

La que da error usa `identidad`, que no está definida: la función que deja su argumento como está
no tiene nombre hasta la sección 5.7. Mientras tanto se escribe `(lambda (x) x)`.

::: solucion 5-6-18
:::

**B. La lista vacía de adentro.** En `(a () (b))` hay dos vacías distintas. La de adentro es un
elemento: `atomo?` responde `#t`, y vale lo que diga `hoja`, como en la sección 4.5, donde
`cantidad-atomos` la contaba y `aplanada` la dejaba en el resultado. La del final de cada lista no
es un elemento: es donde termina la lista, y vale `inicial`. Por eso `(a () (b))` tiene 3 átomos y
no 2. Con la recursión sobre el `car` y el `cdr` sin preguntar por el primero, que es otra manera de
escribir el plegado, la vacía de adentro valdría `inicial`, y daría 2: es una decisión, y aquí se
toma la de la sección 4.5.

**C. El árbol del ejercicio 4-2-08 es una lista anidada.** En `(5 (8 3 -2) 11)` los valores de los
nodos y los de las hojas son todos átomos de la lista, a distintas profundidades, y la forma del
árbol es la forma de la lista. Por eso `suma-total`, `aparece?` y el `map` de ese árbol, que el
ejercicio 4-2-08 dejó para este capítulo, son plegados profundos: cambian solo `hoja`, `combinar` e
`inicial`. El máximo necesita un valor para la vacía, y 0 no sirve si todos los valores son
negativos; sirve el de la raíz, que es uno de los valores del árbol, como en la solución con
acumulador de 4-2-08.

Lo que no se puede escribir así es una función que distinga el valor de un nodo del de una hoja,
como la cantidad de hojas: para `plegar-profundo`, el 5 y el 3 son dos átomos iguales. Para eso hace
falta el plegado del árbol mismo, que recibe una función para la hoja y otra para el nodo, como
`movil-procesado` del ejercicio 5-2-12.

**Referencias.** Las tres preguntas de las listas anidadas son de la sección 4.5; `mapeo-profundo`,
del ejercicio 5-2-16, es la copia con `hoja` haciendo la cuenta. El ejercicio 5-6-19 escribe con
`plegar-profundo` las funciones de la sección 4.5, y `plegar-arbol`, del ejemplo 5-6-plegar-arbol,
es el plegado de los árboles binarios con vacío.

## Ejercicio 5-6-19 — Plegar listas anidadas y ensamblados {#ejercicio-5-6-19}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(cantidad-atomos '((a b) c (d (e f))))` | `6` |
| `(apariciones-profundas 'mate '((mate cocido) (te (mate)) mate))` | `3` |
| `(aplanada '(1 (2 (3 4)) 5))` | `(1 2 3 4 5)` |
| `(profundidad '(a (b (c)) d))` | `3` |
| `(horas-en-serie bicicleta)` | `22` |
| `(cantidad-estaciones bicicleta)` | `9` |
| `(horas-en-paralelo bicicleta)` | `9` |
| `(materias-primas fabrica)` | `(tabla liston tornillo barniz)` |

**A. Las tres cosas de cada función.** Cada función de la sección 4.5 se lee buscando los tres
lugares de `plegar-profundo`: cuánto vale la vacía, qué aporta un átomo y cómo se juntan el
resultado del primero y el del resto.

| Función | `hoja` | `combinar` | `inicial` |
|---|---|---|---|
| `cantidad-atomos` | `(lambda (a) 1)` | `+` | `0` |
| `apariciones-profundas` | 1 si el átomo es `x`, 0 si no | `+` | `0` |
| `aplanada` | `list` | `append` | `()` |
| `profundidad` | `(lambda (a) 0)` | el mayor entre el primero más uno y el resto | `1` |

En `apariciones-profundas`, la `lambda` de `hoja` ve a `x`, que es un parámetro de la función: está
escrita adentro. `profundidad` pide pensar un poco más. En la sección 4.5, un primero que es átomo
no cambia nada: decide el resto. Un primero que es lista está un nivel más adentro: compite, con uno
más, contra el resto. Para que una sola `combinar` sirva en los dos casos, el átomo tiene que valer
algo que nunca gane: con 0, el primero aporta $0 + 1 = 1$, y el resto vale al menos 1, el valor de
la vacía. La versión intermedia que falla es la que le da al átomo el valor 1, «un nivel»:

```scheme
(define (atomo? x)
  (not (pair? x)))

(define (plegar-profundo hoja combinar inicial l)
  (cond ((null? l) inicial)
        ((atomo? (car l))
         (combinar (hoja (car l))
                   (plegar-profundo hoja combinar inicial (cdr l))))
        (else (combinar (plegar-profundo hoja combinar inicial (car l))
                        (plegar-profundo hoja combinar inicial (cdr l))))))

(plegar-profundo (lambda (a) 1)
                 (lambda (primero resto) (max (+ primero 1) resto))
                 1
                 '(a b c))
```

Da 2 para una lista plana, que tiene profundidad 1: el átomo contó como una sublista.

**B. Lo que cambia entre las tres de 4-4-17.** `horas-en-serie` y `cantidad-estaciones` suman algo
de la estación a la suma de las ramas; `horas-en-paralelo` suma las horas de la estación al
**máximo** de las ramas. Cambian dos cosas: el número de cada estación (sus horas, o 1) y la cuenta
que junta los resultados de las ramas (`+` o `max`), siempre desde 0. Son los parámetros `valor` y
`combinar` de `plegar-linea`. La función para la lista de ramas, que 4-4-17 escribía tres veces,
desaparece: los resultados de las ramas son un `map`, y juntarlos, un `plegar-derecha`. La
recursión queda en un solo lugar.

El 0 sirve de valor inicial para los dos: es el neutro de `+`, y con `max` funciona porque las
horas no son negativas. Para la estación sin ramas, el plegado de la lista vacía da 0, y el
resultado es su propio valor.

**C. Un plegado y un filtro.** `agrupada` de 4-4-30 tenía la forma de `plegar-derecha`: la tabla
vacía para la lista vacía, y cada par sumado, con `sumada`, a la tabla que dejó el resto. La
`lambda` recibe el par primero y la tabla después, en el orden de `plegar-derecha`; con los
argumentos al revés, `(lambda (tabla par) …)`, la tabla sería el par y `sumada` daría un error.
`materias-primas` deja las filas de la tabla que no tienen líneas: un filtro, y después un `map` que
toma el producto de cada fila.

::: solucion 5-6-19
:::

**Ambigüedades del enunciado.** El orden de las filas de `agrupada` no se pide: las pruebas
consultan la tabla con `valor-de` y cuentan sus filas. La vacía de adentro de una lista podría
contarse como un átomo o no; aquí se sigue la sección 4.5, que la cuenta.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones de **A** y las
tres de **B** se llaman a sí mismas, ni si `plegar-linea` recorre las ramas con `map` o con una
recursión propia.

**Otras soluciones.** Una sola idea alcanza para varias de **A**: contar átomos es medir la
aplanada, y contar las apariciones de `x` es medir la aplanada filtrada. Se arma una lista
intermedia, como en la tubería del ejemplo 5-6-sumatoria-con-plegar. `plegar-linea` sale de un
plegado más general, `plegar-estaciones`, que recibe la estación y la lista de los resultados de sus
ramas, como `plegar-arbol-nario` del ejemplo 5-6-plegar-arbol: con él se escribe cualquier recorrido
de la línea, no solo los que suman. Y `agrupada` también se puede plegar por la izquierda: la tabla
viaja de par en par, como en la otra solución de 4-4-30, y las claves quedan en el orden en que
aparecen por primera vez.

::: solucion 5-6-19 plegado-general
:::

**Referencias.** `cantidad-atomos`, `apariciones-profundas`, `aplanada` y `profundidad` son de la
sección 4.5; el ejercicio 5-2-16 dejó para esta sección las que juntan resultados, y el 5-2-24, la
manera de juntar como argumento. La línea de ensamblado es de los ejercicios 4-4-17 y 4-4-24, y la
lista de materiales, del 4-4-30.

## Ejercicio 5-6-20 — Acumulaciones parciales {#ejercicio-5-6-20}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(acumulados-izquierda + 0 '(1 2 3 4))` | `(0 1 3 6 10)` |
| `(acumulados-izquierda - 10 '(1 2 3))` | `(10 9 7 4)` |
| `(acumulados-izquierda + 0 '())` | `(0)` |
| `(acumulados-derecha + 0 '(1 2 3))` | `(6 5 3 0)` |
| `(acumulados-derecha cons '() '(a b c))` | `((a b c) (b c) (c) ())` |
| `(puntajes-acumulados '((3 . 1) (0 . 2)))` | `((0 . 0) (3 . 1) (3 . 3))` |

El último de `acumulados-izquierda` es lo que daría `plegar-izquierda`, y el primero de
`acumulados-derecha`, lo que daría `plegar-derecha`. Con la lista vacía no hay ninguna cuenta, y la
lista tiene un solo valor: `inicial`.

**A.** Se parte de la recursión de `plegar-izquierda`, del ejemplo 5-6-plegar-izquierda: cada llamada
recibe lo acumulado y le aplica `f` con el elemento siguiente. Para no perder los valores
intermedios, cada llamada pone lo acumulado adelante de lo que dé el resto. Los dos cambios
respecto de `plegar-izquierda` son el caso base, `(list inicial)` en lugar de `inicial`, y el
`(cons inicial …)` alrededor de la llamada. Ya no es recursión de cola: el `cons` queda pendiente.

```text
(acumulados-izquierda + 0 '(1 2 3))
(cons 0 (acumulados-izquierda + 1 '(2 3)))
(cons 0 (cons 1 (acumulados-izquierda + 3 '(3))))
(cons 0 (cons 1 (cons 3 (acumulados-izquierda + 6 '()))))
(cons 0 (cons 1 (cons 3 (list 6))))                ⇒ (0 1 3 6)
```

**B.** Por la derecha, los acumulados del resto ya están calculados, y su primer elemento es el
plegado del resto. El plegado de toda la lista es `f` del `car` con ese valor, y va adelante:
`(cons (f (car l) (car del-resto)) del-resto)`. El `let` evita calcular `del-resto` dos veces, como en
el ejercicio 3-10-09. Con `cons` y `'()`, los acumulados por la derecha son los sufijos de la lista
(ejercicio 5-6-28).

**C.** Cada una es una línea: la operación y su neutro. Las sumas desde la derecha usan **B**.

**D.** Lo acumulado es un par de totales, y `f` suma los puntos de la ronda a cada uno. Como
`acumulados-izquierda` le pasa a `f` lo acumulado primero, la `lambda` recibe `(total ronda)`. Con
`plegar-izquierda` en lugar de `acumulados-izquierda` saldría solo el total final.

::: solucion 5-6-20
:::

**Otras soluciones.** Las dos con un plegado. Por la derecha, el plegado mismo puede devolver la lista
de acumulados: `f` recibe el elemento y la lista de acumulados del resto, y le pone adelante el nuevo,
calculado con el primero de ella. Es **B** sin recursión propia. Por la izquierda, lo acumulado es la
lista de acumulados al revés, con el último adelante; al final se da vuelta.

::: solucion 5-6-20 con-plegados
:::

::: haskell
```haskell
scanl :: (b -> a -> b) -> b -> [a] -> [b]
scanr :: (a -> b -> b) -> b -> [a] -> [b]

scanl (+) 0 [1, 2, 3, 4]    -- [0,1,3,6,10]
scanr (+) 0 [1, 2, 3]       -- [6,5,3,0]
take 5 (scanl (+) 0 [1 ..]) -- [0,1,3,6,10]
```

`acumulados-izquierda` y `acumulados-derecha` son `scanl` y `scanr`, con los argumentos en el mismo
orden y la misma firma que `foldl` y `foldr`. Se cumple que `last (scanl f z xs)` es `foldl f z xs` y
que `head (scanr f z xs)` es `foldr f z xs`. Como Haskell evalúa de manera perezosa, `scanl` sirve
también con una lista infinita: la tercera línea pide los cinco primeros acumulados de los naturales
desde 1. En Scheme, esa versión se escribe con los flujos del capítulo 6.
:::

**Referencias.** `plegar-izquierda` y `plegar-derecha` son de los ejemplos de esta sección; la
`suma-desde` de la sección 3.7 es la recursión que `acumulados-izquierda` extiende. El juego de rondas
viene del juego de piedra, papel o tijera de la fuente, sin entrada ni salida: las rondas llegan como
una lista.

## Ejercicio 5-6-21 — El torneo del dilema {#ejercicio-5-6-21}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(partida (con-semilla ojo-por-ojo) (con-semilla traidora) 4 7)` | `((traiciona traiciona traiciona coopera) (traiciona traiciona traiciona traiciona) 7)` |
| `(partida azarosa (con-semilla cooperadora) 0 99)` | `(() () 99)`: sin rondas, nada cambia |
| `(puntos-totales '(coopera traiciona) '(coopera coopera))` | `8`: 3 + 5 |
| `(fila-de-promedios (con-semilla ojo-por-ojo) tres 10 1)` | `((3 9/10 3) . 1)`, con `tres` la lista de `cooperadora`, `traidora` y `ojo-por-ojo` con semilla |
| `(puntos-totales-3 '(coopera traiciona) '(coopera coopera) '(traiciona coopera))` | `(8 4 8)`: `(2 2 6)` más `(6 2 2)` |
| `(probabilidades-de-cooperar '((3 . 4) (0 . 0) (1 . 3)))` | `(3/4 #f 1/3)` |

En la primera partida, `ojo-por-ojo` empieza cooperando y después repite la última jugada del
rival; las historias se leen de derecha a izquierda. Ninguna estrategia usa la semilla, y la
semilla final es la del principio.

**A. La partida es un plegado.** En el capítulo 3, una partida de $n$ rondas se escribe con un
proceso iterativo: un `let` con nombre que lleva las dos historias y la semilla, y que en cada vuelta
le resta 1 a las rondas que faltan (es la alternativa `con-recursion`, abajo). Marcando las dos cosas
que cambian, como en la sección:

- el **valor de partida** es el estado antes de la primera ronda, `(list '() '() semilla)`;
- la **cuenta** recibe el estado y devuelve el de la ronda siguiente: `e1` juega con la semilla del
  estado, `e2` con la que dejó `e1`, y las dos jugadas van adelante de sus historias.

Lo que se recorre es la lista de las rondas, `(intervalo 1 rondas)`, y la cuenta no mira el número
de ronda: el intervalo solo dice cuántas veces se aplica. La dirección tiene que ser la izquierda,
porque la ronda 2 necesita las historias **después** de la ronda 1: lo acumulado es lo que ya pasó,
y la `lambda` recibe `(estado ronda)`, en ese orden. Por la derecha, la primera cuenta que se hace
es la de la última ronda; como el número de ronda no se mira, la partida saldría igual, pero el
plegado dejaría pendientes todas las rondas y haría pensar que el orden no importa, cuando sí
importa: la semilla y las historias pasan de una ronda a la siguiente.

**Una versión que falla.** Si `e2` recibe la misma semilla que `e1`, `(e2 h2 h1 (caddr estado))`,
las dos estrategias al azar sortean el mismo número y juegan siempre lo mismo:
`(partida azarosa azarosa 4 13)` daría dos historias iguales. La prueba «e2 juega con la semilla
que dejó e1» lo detecta.

**B. Map y un plegado.** `map` con dos listas da los puntos de cada ronda, y `plegar-derecha` con
`+` y 0 los suma, como `suma` en el ejemplo [5-6-plegar-derecha](./seccion-5-6.md). Las historias
tienen el mismo largo, como pide `map` en R5RS.

**C y D. La semilla impide usar `map`.** La fila parece un `map` sobre los rivales: una partida por
rival. Pero cada partida empieza con la semilla que dejó la anterior, y `map` no pasa nada de un
elemento al siguiente (además, R5RS no dice en qué orden aplica la función). Por eso lo acumulado es
un par, `(promedios . semilla)`: la semilla viaja junto con los resultados, como el par
`(cantidad . total)` del ejemplo [5-6-registros](./seccion-5-6.md). Cada promedio va adelante de los
ya calculados, y al final se da vuelta la lista, como en la `reversa` del ★ 5-6-01. La matriz es el
mismo molde una vez más: una fila por estrategia, y la semilla de la última fila es la de la
siguiente. El promedio es exacto: `(/ 27 10)` es `27/10`, sin redondeo.

::: solucion 5-6-21
:::

**El torneo de cinco.** Con `cooperadora`, `traidora`, `ojo-por-ojo`, `azarosa` y la
`(dual cooperadora 3 traidora)` del ejercicio 5-5-12, 10 rondas y la semilla 2026, la matriz (fila:
quien juega; columna: contra quién) es:

| | cooperadora | traidora | ojo-por-ojo | azarosa | dual |
|---|---|---|---|---|---|
| cooperadora | 3 | 0 | 3 | 21/10 | 9/10 |
| traidora | 5 | 1 | 7/5 | 17/5 | 11/5 |
| ojo-por-ojo | 3 | 9/10 | 3 | 23/10 | 3/2 |
| azarosa | 19/5 | 3/5 | 23/10 | 13/5 | 17/10 |
| dual | 22/5 | 7/10 | 2 | 12/5 | 8/5 |

`traidora` saca lo máximo de quien coopera siempre (5 por ronda), y la fila de más puntos es la suya:
en un torneo con dos rivales que se dejan explotar, traicionar paga. `ojo-por-ojo` nunca saca más que
su rival en una partida, pero tampoco queda lejos: contra `traidora` pierde solo la primera ronda
(9/10 contra 7/5), y con las que cooperan saca el 3 de la cooperación mutua. Con más estrategias
recíprocas en el torneo, la cuenta cambia: es lo que el trabajo práctico original invita a probar.

**E. De a tres.** `partida-3` es `partida` con tres historias y sin semilla; el único cuidado es el
orden de las historias que ve cada una, el de las pruebas del ejercicio 5-4-11. `puntos-totales-3`
junta dos ideas: `map` con **tres** listas aplica `pagos-3` ronda por ronda, y da una lista de
ternas; el plegado las suma lugar por lugar, y la cuenta que junta una terna con la suma del resto es
otro `map`, `(map + pagos suma)`. El valor de partida es la terna `(0 0 0)`, el neutro de esa suma.

**Una versión que falla.** Con `0` como valor de partida, la primera cuenta que se hace es
`(map + '(2 2 6) 0)`, y `map` recibe un número donde espera una lista: da un error. El valor de
partida tiene que ser del mismo tipo que el resultado.

**F. Un `map` sobre el resumen.** Cada situación es un par `(cooperaciones . veces)`, y la fracción
es `(/ cooperaciones veces)`, salvo cuando `veces` es 0: no hay datos, y dividir por 0 sería un
error. La respuesta es `#f`, como la de `assoc` o `member` cuando no encuentran nada. Las fracciones
quedan exactas: `3/4`, no `0.75`. `resumen-de-historias`, dada, también es un plegado: recorre las
rondas y anota cada respuesta en su situación, como el cuadro del ejercicio 4-1-39.

**Ambigüedades.** La fuente no fija la tabla de pagos de tres: esta premia al que traiciona solo (6)
y deja en 0 al que coopera solo. Tampoco dice si una estrategia juega contra sí misma en el torneo:
aquí sí, y la diagonal de la matriz lo muestra. En C, D y la partida, el orden en que se pasa la
semilla está fijado en el enunciado: otro orden da otros sorteos, y otros números.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `partida` y las demás usan un
plegado o su propia recursión. La alternativa `con-recursion` pasa las mismas pruebas.

**Otras soluciones.** Cada bucle con su propia recursión: la partida y la matriz con un `let` con
nombre que lleva el estado en sus variables, y la fila, los puntos y las probabilidades con la
recursión del capítulo 3. Compararla con la solución muestra lo que hace el plegado: el `let` con
nombre de la partida tiene un parámetro por cada parte del estado, y el plegado los junta en uno.

::: solucion 5-6-21 con-recursion
:::

**Referencias.** El juego, la tabla de pagos y las estrategias son del ejercicio 5-3-24; la semilla
y `con-semilla`, del 5-3-25; el juego de a tres, del 5-4-11; `dual` y `combinada`, del 5-5-12, y
juegan aquí en las pruebas. El par que acumula dos cosas a la vez es el del ejemplo
[5-6-registros](./seccion-5-6.md), y la semilla que pasa de una llamada a la siguiente, la de
`aleatorio` en el ejemplo 3-7-azar.

## Ejercicio 5-6-22 — Recorrer un grafo con orden superior {#ejercicio-5-6-22}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(camino 'prolog 'noticias paginas)` | `(prolog inicio noticias)` |
| `(camino 'noticias 'inicio paginas)` | `#f`: desde `noticias` no sale ningún enlace |
| `(visitados-desde 'a red '())` | `(d e c b a)`: al revés, el último visitado adelante |
| `(plegar-grafo (lambda (k nodo) (+ k 1)) 0 'inicio paginas)` | `6` |
| `(plegar-grafo (lambda (l nodo) (cons nodo l)) '() 'inicio paginas)` | `(noticias prolog ejercicios scheme cursos inicio)` |
| `(plegar-grafo-en-anchura (lambda (l nodo) (cons nodo l)) '() 'inicio paginas)` | `(ejercicios prolog scheme noticias cursos inicio)` |
| `((indice-del-sitio 'inicio paginas textos) 'listas)` | `(cursos scheme ejercicios prolog)` |

**A. `camino-desde-alguno` era `alguno?`.** En el ejemplo 4-7-camino, la búsqueda entre los vecinos
es esta recursión:

```scheme sin-ejecutar
(define (camino-desde-alguno ns destino g evitados)
  (if (null? ns)
      #f
      (or (camino-evitando (car ns) destino g evitados)
          (camino-desde-alguno (cdr ns) destino g evitados))))
```

Es la forma de `alguno?`, con la pregunta «¿hay un camino desde este vecino?» y `#f` para la lista
vacía. Lo que la hace útil aquí es que `or` devuelve el **valor** del primer operando que no es
`#f`, no `#t`: el `alguno?` de la sección 5.4 devuelve el camino que encontró. Con la pregunta
escrita como una `lambda` del vecino, la auxiliar desaparece, y con ella los argumentos que solo
pasaba de largo (`destino`, `g`): con una definición interna, como en la segunda versión del ejemplo,
`desde` los ve sin recibirlos.

**¿Y el `alguno?` con plegado?** El ejemplo [5-6-plegar-derecha](./seccion-5-6.md) escribe
`alguno?` con `plegar-derecha`. Da los mismos valores (la alternativa `alguno-con-plegado` pasa
todas las pruebas), pero hace otra cuenta: `plegar-derecha` calcula el resultado del resto **antes**
de llamar a la `lambda`, porque es un argumento. El `or` de la `lambda` ya no corta nada: la
búsqueda prueba todos los vecinos, aunque el primero ya haya dado un camino, y en un grafo grande
eso multiplica el trabajo. Un plegado recorre siempre la lista entera; para cortar al encontrar, la
recursión con `or` o `alguno?` de la 5.4.

**B. Lo que deja un vecino lo recibe el siguiente.** `visitados-desde-lista` de 4-7-profundidad:

```scheme sin-ejecutar
(define (visitados-desde-lista ns g visitados)
  (if (null? ns)
      visitados
      (visitados-desde-lista (cdr ns) g (visitados-desde (car ns) g visitados))))
```

Es `plegar-izquierda` escrita a mano: la lista vacía da lo acumulado, y la cuenta junta lo
acumulado, los visitados, con el vecino siguiente, `(visitados-desde v g vistos)`. El valor de partida
son los visitados con `n` agregado. La `lambda` recibe `(vistos v)`, lo acumulado primero; con los
argumentos al revés, `(lambda (v vistos) …)`, `visitados-desde` recibe la lista de visitados como
nodo y el vecino como lista de visitados, y el recorrido no tiene sentido.

**C. Un plegado que recorre.** `plegar-grafo` hace el recorrido de B, pero además de los visitados
lleva un valor: lo acumulado es el par `(visitados . valor)`, como el `(cantidad . total)` del
ejemplo [5-6-registros](./seccion-5-6.md). Al visitar un nodo nuevo, se agrega a los visitados y
`f` lo junta con el valor; después se pliegan sus vecinos con ese estado. Al final, el valor es el
`cdr`. Es la búsqueda que «hace algo en cada nodo» del trabajo práctico de 6.001, sin efectos: lo
que se hace queda acumulado.

**D. En anchura.** El recorrido en anchura ya da la lista de los nodos en su orden; plegarla es una
línea. Con `f` que no depende del orden, como contar, profundidad y anchura dan lo mismo; con `cons`,
cada una deja su orden.

**E. El índice.** Al visitar una página, cada una de sus palabras la anota en la tabla
palabra → páginas: un plegado sobre las palabras **dentro** de la `f` del plegado sobre las páginas.
`con-pagina` agrega la página al final de la lista de la palabra, para que queden en el orden de la
visita, y no la agrega si ya está, para que una palabra repetida en una página no la anote dos
veces. Al final, la tabla queda armada una sola vez, y lo que se devuelve es una `lambda` que solo
la consulta: cada llamada al índice es una búsqueda en la tabla, no un recorrido nuevo del sitio. La
`lambda` recuerda su tabla, como las fábricas de la sección 5.3: dos índices de páginas de inicio
distintas conviven, cada uno con la suya.

::: solucion 5-6-22
:::

**Ambigüedades.** La fuente no dice en qué orden van las páginas de una palabra: aquí, el del
recorrido en profundidad. Las páginas que no se alcanzan desde el inicio no entran en el índice,
como no las encuentra quien navega desde ahí: desde `noticias`, `listas` no aparece en ninguna.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones usan `alguno?` y
plegados o su propia recursión, ni si el índice recorre el sitio una sola vez. La alternativa
`alguno-con-plegado` pasa las mismas pruebas con más trabajo.

**Otras soluciones.** `alguno?` escrito con `plegar-derecha`, que da lo mismo sin cortar:

::: solucion 5-6-22 alguno-con-plegado
:::

Y `plegar-grafo` sobre la lista del recorrido, como D: primero `visitados-desde`, dada vuelta, y
después un `plegar-izquierda`. Es más corta, pero arma una lista que solo se usa para recorrerla.

::: solucion 5-6-22 con-la-lista-del-recorrido
:::

**Referencias.** Los grafos, `vecinos`, el camino y los dos recorridos son de la sección 4.7; las
tablas, de la 3.9; `alguno?`, de la 5.4. *How to Design Programs* propone la misma reescritura de la
búsqueda con `ormap` de Racket, que también devuelve el primer valor que no es `#f`. En el capítulo
7, el proyecto de rutas escribe profundidad y anchura como una sola búsqueda que recibe cómo armar la
agenda.

## Ejercicio 5-6-23 — MapReduce para contar palabras {#ejercicio-5-6-23}

**Ejemplos primero.** Con `(lambda (n) (list (cons (remainder n 3) n)))` como mapeador y los datos
`(9 4 5 7)`, las tres etapas dan:

| Etapa | Valor |
|---|---|
| los pares de todos los datos | `((0 . 9) (1 . 4) (2 . 5) (1 . 7))` |
| los grupos, una tabla clave → valores | `((1 4 7) (2 5) (0 9))` |
| cada grupo reducido con `+` y 0 | `((1 . 11) (2 . 5) (0 . 9))` |
| ordenado por clave | `((0 . 9) (1 . 11) (2 . 5))` |

El grupo de la clave 1 es el par `(1 . (4 7))`, que se escribe `(1 4 7)`: una tabla de la sección 3.9
cuyos valores son listas.

**A. Tres etapas, tres plegados.** La tabla del ejercicio trae la versión con recursión propia,
una función por etapa. Cada una es un plegado por la derecha disfrazado:

- `pares-de` junta las listas que da el mapeador con `append`: la cuenta es
  `(append (mapeador dato) resto)` y el valor de la vacía, `'()`. Es el `mapeo-aplanado` de la
  sección 5.2.
- `agrupados` anota cada par en la tabla que dejaron los demás: la cuenta es
  `(sobrescrita clave (cons valor (valor-de clave tabla '())) tabla)`, y el valor de la vacía, la
  tabla vacía. Como se pliega por la derecha, el último par se anota primero, y cada valor queda
  **adelante** de los que vienen después: los grupos salen en el orden de los datos.
- `reducido` es `plegar-derecha` misma, con el reductor y el valor inicial. `grupos-reducidos` es un
  `map` que reemplaza la lista de cada grupo por su resultado.

Al final, `sort` con `clave-anterior?` fija el orden de las claves, que la tabla deja librado a cómo
se armó.

**Una versión que falla.** Con `cons` en lugar de `append` en la primera etapa, cada dato aporta
**una** lista de pares, no sus pares: `(cons (mapeador dato) resto)` da `(((1 . 4)) ((2 . 5)) …)`, y
la segunda etapa toma `((1 . 4))` por un par cuya clave es `(1 . 4)`. Y con `plegar-izquierda` para
agrupar (con la `lambda` dada vuelta), los valores de cada grupo quedan al revés: con `cons` como
reductor se ve, `(1 7 4)` en lugar de `(1 4 7)`; con `+`, no, porque la suma no depende del orden.

::: solucion 5-6-23
:::

**B. Un mapeador y un reductor.** Para contar palabras, cada palabra de una línea es el par
`(palabra . 1)`, y el reductor suma los unos: `+` con 0. Es la cuenta de 61A: el mapeador no cuenta
nada, solo dice qué contar; agrupar y sumar lo hace `mapeo-reduccion`. Una palabra que se repite en
una línea da dos pares, y cuenta dos veces.

**C. El máximo según las veces.** La lista de cuentas no está vacía, porque las líneas tienen al
menos una palabra, y no hay un valor inicial natural: se usa la primera cuenta como valor de partida,
como `maximo` en el ★ 5-6-01, y se pliega el resto por la izquierda. Es lo que hace
`reduccion-izquierda`, del ★ 5-6-02, que recibe la cuenta y devuelve la función que reduce la lista
de cuentas. La cuenta se queda con el par
nuevo solo si tiene **más** veces, con `>` estricto: en un empate se queda la que ya estaba, que es
la anterior en orden alfabético, porque la lista ya viene ordenada. Con `>=`, el empate iría a la
última: `(mas-frecuente cancion)` daría `(mar . 3)` en lugar de `(el . 3)`.

**D. Filtrar y quedarse con las claves.** Las cuentas iguales a 1, con `filtrar`, y de cada par, la
palabra, con `map car`. El orden alfabético viene de `mapeo-reduccion`.

**La tabla.** Las seis expresiones usan el mismo `mapeo-reduccion`; lo que cambia es el mapeador y el
reductor. La que da vuelta los pares tiene números como claves: los grupos son los nombres de quienes
vendieron cada monto. Con `cons` y `'()`, cada grupo queda como lista; con `+`, el reductor intenta
sumar símbolos, y es un error de tipos: el mapeador y el reductor tienen que estar de acuerdo en qué
son los valores. Es la trampa de la pregunta del examen de 61A.

**Ambigüedades.** La fuente agrupa con un clúster que ordena las claves; aquí se ordenan con `sort` y
`clave-anterior?`, que compara números con `<` y símbolos por su nombre. El orden de los valores
dentro de un grupo es el de los datos: importa cuando el reductor no es conmutativo, como `-` o
`cons`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `mapeo-reduccion` usa plegados o
su propia recursión. La alternativa `de-primer-orden`, que es la versión de la tabla, pasa las mismas
pruebas.

**Otras soluciones.** La versión de la tabla, con una función recursiva por etapa:

::: solucion 5-6-23 de-primer-orden
:::

Y la que ordena primero, como hace el clúster de 61A: `sort` es estable, así que al ordenar los pares
por clave los valores de una misma clave quedan juntos y en el orden de los datos. Un plegado por la
derecha recorre los pares ordenados y junta cada uno con el grupo que tiene adelante, si es de su
misma clave, o empieza un grupo nuevo. Los grupos ya salen ordenados, y no hace falta la tabla.

::: solucion 5-6-23 ordenando-primero
:::

**Referencias.** La tabla de frecuencias del ejemplo 3-9-frecuencias cuenta las palabras de una
sola lista con `anotada`; aquí la cuenta se separa en un mapeador y un reductor. `mapeo-aplanado` es
de la sección 5.2; el máximo con el primero como valor de partida, del ★ 5-6-01, y
`reduccion-izquierda`, del ★ 5-6-02.
`mapeo-reduccion` se reusa en los ejercicios 5-6-24 (un índice invertido) y 5-6-25 (correos).

## Ejercicio 5-6-24 — Índice invertido {#ejercicio-5-6-24}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(indice-invertido '((b (x y x)) (a (y) (z y))))` | `((x b) (y b a) (z a))` |
| `(valor-de 'tomate (indice-invertido documentos) '())` | `(receta-pizza receta-ensalada nota-compras)` |
| `(indice-invertido-largas 3 '((b (x yy zzz)) (a (zzz wwww yy))))` | `((wwww a) (zzz b a))` |
| `(lineas-que-coinciden '(? * ?) '((d (a) (a b) (a b c) ())))` | `((d (a b) (a b c)))`: dos palabras o más |

**Qué es clave y qué es valor.** Con `mapeo-reduccion`, el trabajo es decidir qué pares da cada
dato. Un índice invertido va de la palabra a los documentos: la clave es la palabra, y el valor, el
nombre del documento. El mapeador recibe un documento y da un par `(palabra . nombre)` por cada
palabra; `mapeo-reduccion` junta los nombres de cada palabra, en el orden de los documentos, y ordena
las palabras.

**A. Cada documento una sola vez.** Con `cons` y `'()` como reductor, un documento que repite una
palabra aparece dos veces en su lista: en `(b (x y x))`, `x` daría `(b b)`. Hay dos correcciones. Una es
que el mapeador no repita palabras (la alternativa). El otro, el de la solución, usa algo que
`mapeo-reduccion` garantiza: los valores de un grupo llegan en el orden de los datos, así que los
pares de un mismo documento llegan **seguidos**. El reductor `con-documento` agrega el nombre adelante
de la lista, salvo que ya esté primero. Como `plegar-derecha` le pasa el elemento y el resultado del
resto, la `lambda` recibe `(nombre nombres)`, en ese orden.

**B. El mismo índice, con un filtro.** A y B difieren solo en qué palabras entran. La receta de
abstracción de la sección 5.2 lo convierte en un parámetro: `indice-de-las-que-cumplen` recibe el
predicado, y A es el caso en que todas cumplen, `(lambda (palabra) #t)`; la 5.7 le da nombre a esa
función constante. La cantidad de letras de un símbolo es la de su nombre,
`(string-length (symbol->string palabra))`.

**C. Las líneas como valores.** Aquí la clave es el documento, y el valor, una línea que coincide: el
mapeador filtra las líneas del documento con `coincide?` y arma un par por cada una. Con `cons` y
`'()` como reductor, las líneas de cada documento quedan en una lista, en su orden, y el par
`(documento . (línea …))` se escribe `(documento línea …)`. Un documento sin líneas que coincidan no da
ningún par, y no aparece en el resultado.

::: solucion 5-6-24
:::

**Una versión que falla.** Si el mapeador de C da `(cons linea (car documento))`, la clave es la línea
y no el documento: cada línea queda en su propio grupo, y `clave-anterior?` intenta comparar listas
con `symbol->string`, que da un error.

**Ambigüedades.** La fuente no dice si un documento que repite una palabra aparece una o dos veces en
su lista: aquí, una. Tampoco fija el orden de las palabras ni el de los documentos: las palabras y los
documentos de C van en orden alfabético, porque `mapeo-reduccion` ordena las claves; los documentos
de cada palabra, en el orden de la lista de documentos.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones usan
`mapeo-reduccion`.

**Otras soluciones.** Sin repetidas desde el mapeador: `sin-repetidas`, con un plegado por la
derecha, deja cada palabra una sola vez, y el reductor vuelve a ser `cons`. B filtra el índice ya
armado, que es una tabla de pares `(palabra documento …)`: otra manera de no repetir el trabajo. Y el
mapeador de C hace el filtro y los pares en un solo plegado.

::: solucion 5-6-24 sin-repetidas
:::

**Referencias.** `mapeo-reduccion` es del ejercicio 5-6-23. `coincide?` es un reconocedor de patrones
como el de *Simply Scheme* (capítulo 16), con dos comodines. El índice del ejercicio 5-6-22 se arma
recorriendo un sitio y se devuelve como función; este, como tabla.

## Ejercicio 5-6-25 — Correos {#ejercicio-5-6-25}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(cuentas-de-asuntos '((ana asado) (beto asado) (ana informe)))` | `((asado . 2) (informe . 1))` |
| `(cuentas-de-asuntos correos)` | `((asado . 3) (factura . 1) (informe . 2) (oferta . 4) (premio . 2))` |
| `(asuntos-por-frecuencia correos)` | `(oferta asado informe premio factura)` |
| `(frecuentes-por-remitente 2 correos)` | `((ana . 1) (banco . 1) (beto . 1) (carla . 1) (tienda . 3))` |

**A. Contar es sumar unos.** Como las palabras del ejercicio 5-6-23: cada correo da el par
`(asunto . 1)`, y el reductor suma con 0. El asunto es el `cadr` del correo.

**B. Ordenar por otra cosa.** `mapeo-reduccion` ordena por clave, y aquí hace falta ordenar por la
cantidad: `sort` con un comparador que mira el `cdr`, `(lambda (a b) (> (cdr a) (cdr b)))`, como
los comparadores de la sección 5.3. Los empates salen solos: las cuentas llegan en orden alfabético,
y el `sort` de la biblioteca del curso es **estable**, es decir, no cambia el orden de los que el
comparador considera iguales. Con `>=` el comparador diría que `informe` va antes que `premio` y
también que `premio` va antes que `informe`, y el orden de los empates quedaría librado a cómo trabaja
`sort`. Al final, `map car` se queda con los asuntos.

**C. Un mapeador que a veces no da nada.** Primero, los `k` asuntos más frecuentes, con `primeros`
sobre lo que da B. Después, un correo cuyo asunto está entre ellos da el par `(remitente . 1)`, y uno
que no, la lista vacía: no aporta ningún par. Un remitente sin correos frecuentes no queda en ningún
grupo, y no aparece en el resultado. `memq` alcanza para preguntar, porque los asuntos son símbolos.

::: solucion 5-6-25
:::

**Una versión que falla.** Si el mapeador de C da `(cons (car correo) 0)` para los correos de asuntos
poco frecuentes, todos los remitentes aparecen, algunos con 0: es otra respuesta, que las pruebas no
aceptan, porque el enunciado pide solo los remitentes que mandaron alguno.

**Ambigüedades.** La fuente no dice qué hacer con los empates entre asuntos: aquí van en orden
alfabético, y por eso «los `k` más frecuentes» queda bien definido. Si `k` es mayor que la cantidad
de asuntos, entran todos, y C cuenta todos los correos de cada remitente.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones usan
`mapeo-reduccion` ni si B usa `sort`.

**Otras soluciones.** B como en la fuente, que aprovecha que `mapeo-reduccion` ordena las claves: un
segundo `mapeo-reduccion`, con la cantidad como clave y el asunto como valor, junta los asuntos de
cada cantidad (en orden alfabético, porque así llegan) y deja las cantidades de menor a mayor. Se da
vuelta la lista y se pegan los grupos con un plegado. C, en cambio, filtra los correos antes de
mapear, y el mapeador da siempre un par.

::: solucion 5-6-25 ordenando-por-cantidad
:::

**Referencias.** `mapeo-reduccion` es del ejercicio 5-6-23; `primeros`, de la sección 3.3; ordenar
con un comparador, de la 5.3. El ejemplo 3-9-frecuencias ordena una tabla de frecuencias de la misma
manera, con `antes-por-cuenta?`.

## Ejercicio 5-6-26 — Diccionario y discoteca con orden superior {#ejercicio-5-6-26}

**Ejemplos primero.** Con las `frutas` del bloque,
`("pera" "mango" "pomelo" "kiwi" "mandarina" "palta" "durazno" "pasa" "kaki")`:

| Llamada | Valor |
|---|---|
| `(map inicial '("pera" "kiwi"))` | `(#\p #\k)` |
| `(cuenta-por-letra frutas)` | `((#\k . 2) (#\p . 4) (#\d . 1) (#\m . 2))`: el orden depende de la versión |
| `(inicial-predominante '("te" "trigo" "mate" "miel"))` | `(#\m . 2)`: empate, la anterior |
| `(duracion-total coleccion)` | `1139` |
| `(titulos-de 'cielo-abierto coleccion)` | `("Zamba de la luna" "Río de noche" "Vidala")` |
| `(albumes coleccion)` | `(cielo-abierto tierra-adentro costa)` |

**Las palabras son cadenas,** como en los ejercicios 3-8-09 y 3-9-19, y la inicial es un carácter:
`(string-ref palabra 0)`. Con símbolos haría falta un paso más, `symbol->string`, antes de
`string-ref`.

**A. `cuenta-por-letra`.** En el ejercicio 3-9-19 era `frecuencias` de las iniciales, y `frecuencias`
era una recursión con `'()` para la vacía y `anotada` para juntar el primero con la tabla del resto.
Esas son las dos cosas que van al plegado. Y `anotada` recibe el elemento primero y la tabla después,
el orden de `plegar-derecha`: se pasa tal cual, sobre la lista de iniciales que da el `map`.

**`inicial-predominante`.** En 3-9-19, `par-preferido` era el molde «máximo» con recursión: el primero
de la tabla, o el preferido entre el primero y el del resto. Es un plegado sin valor inicial, con el
primer par como partida, como el `maximo` del ejemplo 5-6-registros. `preferido` decide entre dos
pares, y como desempata por letra, siempre elige el mismo de los dos, en cualquier orden: la dirección
no cambia el resultado. Por eso no importa en qué orden quedó la tabla.

**`palabras-por-letra`.** La recursión de 3-9-19 agregaba la primera palabra a la tabla del resto. En
el plegado, la `lambda` recibe la palabra y la tabla del resto, y pone la palabra delante de las de su
letra con `sobrescrita`. Va por la derecha para que cada grupo quede en el orden del diccionario: la
primera palabra se agrega última, y queda adelante.

**B. La discoteca.** `duracion-total` y `titulos-de` son tuberías: `map` con un selector y un plegado
con `+`; `filtrar` con la pregunta por el álbum y `map` con el título.

`albumes` es la más delicada, por el orden. Si cada álbum se agrega con `agregado` a los del resto, un
álbum repetido queda en el lugar de su **última** aparición: con los álbumes `(x y x)`, da `(y x)`. La
`lambda` correcta pone el álbum adelante y lo **quita** de los del resto: así, la aparición que queda
es la primera.

`duracion-por-album` combina las anteriores: para cada álbum, la duración total de sus temas.

::: solucion 5-6-26
:::

**Ambigüedades del enunciado.** HtDP pide la letra más frecuente sin decir qué pasa con un empate;
aquí, como en 3-9-19, gana la letra anterior. Las tablas del diccionario se comparan ordenadas, porque
el enunciado no fija su orden; las de la discoteca sí lo fijan.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si alguna función se llama a sí
misma. Eso se revisa leyendo.

**Otras soluciones.** La predominante, ordenando la tabla con el mismo criterio y tomando la primera,
con `sort` de la biblioteca; las palabras de cada letra con un `filtrar` por letra; los álbumes por la
izquierda, agregando al final los nuevos; y la duración por álbum en un solo recorrido, sumando cada
tema en la tabla con `sobrescrita` y `valor-de`, que es el molde de `anotada` con otra cuenta.

::: solucion 5-6-26 otras-herramientas
:::

**Referencias.** Las versiones recursivas son las de los ejercicios 3-9-19 (el diccionario) y 3-8-09
(los álbumes); `anotada` y `sobrescrita`, de la sección 3.9; el máximo sin valor inicial, del ejemplo
5-6-registros.

## Ejercicio 5-6-27 — Figuras con orden superior {#ejercicio-5-6-27}

**Ejemplos primero.** Con la escena de las pruebas, un rectángulo de 20 × 10 en el origen y dos
círculos de radios 3 y 2:

| Llamada | Valor |
|---|---|
| `(circulos-de-radios (crea-punto 0 0) '(1 2))` | `((circulo (punto 0 0) 1) (circulo (punto 0 0) 2))` |
| `(trasladadas (list (crea-circulo (crea-punto 5 5) 3)) 1 -2)` | `((circulo (punto 6 3) 3))` |
| `(radio-maximo escena)` | `3` |
| `(radio-maximo (list (crea-rectangulo (crea-punto 0 0) 2 2)))` | `0` |
| `(mundo-dibujado (list (crea-punto 1 1)) '())` | `((circulo (punto 1 1) 1))` |
| `(con-figura-en 'z 2 '(a b))` | `(a b z)` |

**A y B: `map`.** Cada radio da un círculo, y cada figura, una figura movida: una lista del mismo largo,
elemento por elemento. La `lambda` ve el centro, o `dx` y `dy`, porque está escrita adentro de la
función. `trasladada` ya sabe mover las dos variantes: `trasladadas` no pregunta qué figura es.

**C. El máximo con centinela.** Tres etapas: `filtrar` con `circulo?` deja los círculos, `map` con
`circulo-radio` saca sus radios, y el plegado con `max` y 0 se queda con el mayor. El 0 es el
centinela: no le gana a ningún radio y es la respuesta si no queda ninguno. Una versión intermedia
que no filtra, `(map circulo-radio figuras)`, le aplica `circulo-radio` a un rectángulo: no da error,
porque el selector solo hace `caddr`, y devuelve su ancho, 20. La barrera no protege de eso; el
filtro sí.

**D. Reconocer el plegado en la firma.** `con-marca` es un `cons`:

```scheme sin-ejecutar
; firma: punto (lista-de figura) -> (lista-de figura)
(define (con-marca posicion escena)
  (cons (crea-circulo posicion 1) escena))
```

Su firma, `punto (lista-de figura) -> (lista-de figura)`, es la forma `(a b -> b)` de la función que
recibe `plegar-derecha`: `a` es un punto y `b` una escena. Una recursión sobre las posiciones pondría
la marca de la primera sobre la escena que dejan las demás; la escena original es el valor de la
vacía. Con el plegado: `(plegar-derecha con-marca escena posiciones)`, y `con-marca` se pasa sin
envolverla. Por la derecha, la marca de la primera posición se agrega última y queda primera: en el
orden de las posiciones.

**E. Insertar sin recursión.** La figura nueva va delante de la que está en el lugar `n`, así que hace
falta saber el lugar de cada una. `(map cons (intervalo 0 (- (length escena) 1)) escena)` arma los pares
`(lugar . figura)`. El plegado rearma la escena con `cons`, y en el lugar `n` pone también la nueva.
Queda un caso: si `n` es el largo, ninguna figura tiene ese lugar. Ahí la nueva va al final, y el final
de un plegado por la derecha es su valor de partida: `(list figura)` en lugar de `'()`.

::: solucion 5-6-27
:::

**¿Qué dirección?** A, B, D y E rearman listas: por la derecha quedan en su orden. C da lo mismo en las
dos.

**Ambigüedades del enunciado.** «Al fondo» y «al frente» dependen de que la escena se dibuje en orden;
el enunciado lo fija. Las fuentes dibujan sobre una imagen: aquí la escena es una lista y dibujar es
agregarle figuras.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si una función se llama a sí misma ni
si `mundo-dibujado` usa `con-marca`.

**Otras soluciones.** A y B con un plegado que rearma la lista: es el `mapeo` del ejercicio 5-6-01.
C con un solo plegado que pregunta adentro de la `lambda`. D sin plegado: las marcas con `map`, pegadas
delante de la escena con `append`. Y E con `list-tail`, de R5RS, que da la cola desde un lugar, y un
filtro sobre los lugares para la parte de adelante.

::: solucion 5-6-27 otras-combinaciones
:::

**Referencias.** La barrera de figuras y `trasladada` son del ejercicio 4-1-01; `intervalo`, de la
sección 3.6; el `mapeo` con un plegado, del ejercicio 5-6-01.

## Ejercicio 5-6-28 — Prefijos y sufijos {#ejercicio-5-6-28}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(sufijos '(a b c))` | `((a b c) (b c) (c) ())` |
| `(sufijos '())` | `(())`: la vacía tiene un sufijo, ella misma |
| `(prefijos '(a b c))` | `(() (a) (a b) (a b c))` |
| `(prefijos '(x))` | `(() (x))` |
| `(tramos '(1 2))` | `((1) (1 2) (2))` |

Una lista de $n$ elementos tiene $n + 1$ sufijos y $n + 1$ prefijos, contando la vacía.

**La recursión de primer orden.** Es la del ejercicio 3-6-34 (alternativa `con-recursion`). Las dos
cosas que cambian respecto de `suma`:

| Función | Valor de la vacía | Cuenta con el primer elemento `x` y el resultado `r` del resto |
|---|---|---|
| `sufijos` | `(list '())` | `(cons (cons x (car r)) r)` |
| `prefijos` | `(list '())` | `(cons '() (map (lambda (p) (cons x p)) r))` |

**A.** La recursión del ejercicio 3-6-34 pone adelante `l` misma, que es `(cons (car l) (cdr l))`.
El plegado no tiene `l`: tiene `x` y los sufijos del resto. Pero el primero de los sufijos del resto
es el resto entero, y `x` adelante de él es `l`. Es el mismo recurso que en `acumulados-derecha` del
ejercicio 5-6-20, y no es casualidad: los sufijos son los acumulados por la derecha con `cons` y `'()`.

**B.** Los prefijos de `l` son la vacía y cada prefijo del resto con `x` adelante. Esa segunda parte
es un `map` (el `antepuesto-a-cada-una` del ejercicio 3-3-08). Con `'(a b)`, de atrás hacia adelante:
`(())`, después `(() (b))`, después `(() (a) (a b))`.

**C.** Un tramo de elementos consecutivos empieza en algún lugar de `l` y sigue algunos elementos: es
un prefijo de un sufijo. Para cada sufijo, sus prefijos no vacíos, que son el `cdr` de `prefijos`; y
todas esas listas unidas, que es lo que hace `mapeo-aplanado`. Sin el `cdr`, la vacía aparecería una
vez por sufijo.

::: solucion 5-6-28
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones se llaman a sí
mismas (la alternativa `con-recursion` pasa todas). Eso se revisa leyendo.

**Otras soluciones.** Por la izquierda, lo acumulado es la lista de prefijos al revés, y cada prefijo
nuevo es el último con `x` agregado **al final**, con `append`: más trabajo que el `cons` del plegado
por la derecha. Los sufijos, por la izquierda, salen plegando la lista dada vuelta.

::: solucion 5-6-28 con-plegar-izquierda
:::

Las del ejercicio 3-6-34, con su propia recursión:

::: solucion 5-6-28 con-recursion
:::

**Referencias.** `sufijos` y `prefijos` son del ejercicio 3-6-34; `antepuesto-a-cada-una`, del
3-3-08; `mapeo-aplanado`, de la sección 5.2; `acumulados-derecha`, del ejercicio 5-6-20.

## Ejercicio 5-6-29 — Partir en mitades y ordenar por mezcla {#ejercicio-5-6-29}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(mitades-alternadas '(5 2 8 1 9 3))` | `((5 8 9) 2 1 3)`: el par de `(5 8 9)` y `(2 1 3)` |
| `(mitades-alternadas '(a b c))` | `((a c) b)` |
| `(mitades-alternadas '())` | `(())`: el par de dos listas vacías |
| `(partida-al-medio '(1 2 3 4 5))` | `((1 2) 3 4 5)` |
| `(ordenada-por-mezcla-alternada > '(5 2 8 1 9 3))` | `(9 8 5 3 2 1)` |
| `(mezcla-de-todas < '((1 5 9) (2 3) () (4 8)))` | `(1 2 3 4 5 8 9)` |

**A. Primero, la recursión.** `repartidas`, del ejercicio 3-2-22, usaba dos funciones que se
llamaban una a la otra. Con una sola, la pregunta es qué hacer con el primero `x` cuando las
mitades del resto ya están hechas. Con `(1 2 3)`:

1. Las mitades del resto, `(2 3)`, son `(2)` y `(3)`.
2. En `l`, las posiciones se corren en uno: lo que era impar en el resto es par en `l`, y al revés.
   Las impares de `l` son `x` seguido de las **pares** del resto: `(1 3)`. Las pares de `l` son las
   **impares** del resto: `(2)`.

```scheme
(define (mitades-alternadas l)
  (if (null? l)
      (cons '() '())
      (let ((mitades (mitades-alternadas (cdr l))))
        (cons (cons (car l) (cdr mitades))
              (car mitades)))))

(mitades-alternadas '(1 2 3))
```

Las dos cosas que cambian respecto de cualquier otra recursión sobre una lista son el valor de la
vacía, el par de dos listas vacías, y la cuenta que junta `x` con las mitades del resto: «`x`
delante de la segunda, y las dos intercambiadas». Esa cuenta es la `lambda` del plegado, con el
elemento primero y el resultado del resto después, como pide `plegar-derecha`.

La versión que falla es la que no intercambia, `(cons (cons x (car mitades)) (cdr mitades))`:
todos los elementos caen en la primera mitad, y la segunda queda vacía. Ordenar con esa partición
no termina nunca, porque la mitad que se ordena es la lista entera.

La dirección importa: por la derecha, cada mitad sale en el orden de `l`. Por la izquierda, con la
misma idea, cada elemento se pondría delante de los que ya pasaron, y las mitades saldrían al revés.

**B.** `partida-al-medio` corta donde corta `ordenada-por-mezcla-segun` del ejemplo
5-3-ordenar-con-comparador, y lo devuelve como un par. Es el `split` de MacLennan, que parte
`<2, 3, 1, 7, 3, 6>` en `<2, 3, 1>` y `<7, 3, 6>`: las mitades son **contiguas**, y juntas, en
orden, rearman la lista. No es un plegado: primero hay que saber el largo, que es un plegado
(ejercicio 5-6-01).

**C.** Es `ordenada-por-mezcla` de la sección 3.6 con el orden como argumento, como en la sección
5.3, y con la partición de **A**. Para ordenar da lo mismo cuál de las dos particiones se use: las
dos dan mitades de largos que difieren a lo sumo en uno, y la mezcla no depende del orden de los
elementos dentro de cada mitad.

**D. Un plegado de mezclas.** La mezcla de ninguna lista es la vacía, y cada lista se mezcla con
la mezcla de las demás. `mezcla-segun` es asociativa y tiene neutro, `()`: por eso la dirección
del plegado no cambia el resultado.

::: solucion 5-6-29
:::

**Ambigüedades del enunciado.** Con un largo impar, ¿qué mitad lleva el elemento de más? En **A**,
la de las impares; en **B**, la segunda, como en la sección 5.3. Y el orden entre elementos que
empatan: `ordenada-por-mezcla-segun` de la sección 5.3 es estable, porque las mitades son contiguas
y ante un empate la mezcla prefiere la primera. Con mitades alternadas eso se pierde: ordenando
`((a . 1) (b . 2) (c . 2) (d . 3))` por el `cdr`, las mitades son `((a . 1) (c . 2))` y
`((b . 2) (d . 3))`, y la mezcla pone `c` antes que `b`, al revés de como venían. Por eso el
enunciado no pide nada sobre los empates.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si **A** usa un plegado ni si
**B** y **D** se llaman a sí mismas.

**Otras soluciones.** Cada elemento solo ya es una lista ordenada: ordenar es mezclar todas las
listas de un elemento, `(mezcla-de-todas menor? (map list l))`. No hace falta partir. Pero cada
mezcla del plegado junta un elemento con todo lo ya ordenado: es el ordenamiento por inserción de
la sección 3.6, con sus $n^2$ comparaciones en el peor caso, y no las $n \log n$ de la mezcla por
mitades.

::: solucion 5-6-29 con-mezcla-de-todas
:::

**Referencias.** `repartidas` es del ejercicio 3-2-22, y `ordenada-por-mezcla`, del ejemplo
3-6-mezcla; `mezcla-segun` y `ordenada-por-mezcla-segun`, del ejemplo 5-3-ordenar-con-comparador.
El ejercicio 5-6-34 usa `partida-al-medio` para reducir una lista por mitades, y allí la diferencia
entre las dos particiones sí importa.

## Ejercicio 5-6-30 — Un número en palabras {#ejercicio-5-6-30}

**Ejemplos primero.** El trabajo se parte en tres pasos, una tubería como las de la sección 5.5:

| Paso | Con 175 |
|---|---|
| `cifras` | `(1 7 5)` |
| `map palabra-de-cifra` | `("uno" "siete" "cinco")` |
| unir con guiones | `"uno-siete-cinco"` |

**A. La palabra de una cifra.** Los nombres de las diez cifras, en orden, en una lista: la cifra es
la posición de su nombre, y `list-ref` lo toma. Un `cond` de diez ramas da lo mismo, con más
renglones.

**B. Unir con guiones.** Unir palabras es un plegado con `string-append`, como `pegadas` del
ejercicio 3-4-09, pero con un guion **entre** cada dos palabras. El primer intento pone el guion
junto a cada palabra:

```scheme sin-ejecutar
(plegar-derecha (lambda (palabra resto) (string-append palabra "-" resto))
                ""
                '("uno" "siete" "cinco"))
; ⇒ "uno-siete-cinco-"
```

Sobra el último guion: la última palabra se une con la cadena vacía del valor inicial, y el guion
queda colgando. Por la izquierda, con `""` de partida, el guion sobra al principio:
`"-uno-siete-cinco"`. Hay `n - 1` guiones para `n` palabras, así que una palabra no tiene que pasar
por la `lambda`: la primera, si se la usa como **valor de partida**. Con `plegar-izquierda`, la
primera palabra empieza lo hecho, y cada una de las demás se agrega con su guion adelante.

```scheme sin-ejecutar
(plegar-izquierda f "uno" '("siete" "cinco"))
(plegar-izquierda f "uno-siete" '("cinco"))
(plegar-izquierda f "uno-siete-cinco" '())
"uno-siete-cinco"
```

Tomar `(car palabras)` sin preguntar es seguro: todo natural tiene al menos una cifra (el 0 tiene
una, el 0), así que la lista de palabras nunca es vacía.

::: solucion 5-6-30
:::

**Lo que Verificar no ve.** Que `numero-en-palabras` no se llame a sí misma y use `map` y un
plegado: las pruebas comparan las cadenas.

**Otras soluciones.** El plegado con el primero como valor de partida es `reduccion-izquierda`, del
ejercicio 5-6-02.

::: solucion 5-6-30 con-reduccion-izquierda
:::

Por la derecha también se puede, si la `lambda` pregunta si lo que sigue es vacío: la última
palabra va sola, y las demás, con un guion. Es una pregunta por cada palabra, para resolver un caso
que ocurre una sola vez.

::: solucion 5-6-30 con-plegar-derecha
:::

**Referencias.** `cifras` es la del ejercicio 3-6-43 (el 1-8-29 separa cifras en cualquier base), y
el ejemplo 5-6-plegar-izquierda arma un número a partir de sus cifras, el camino inverso. Este es
el problema 95 de *Ninety-Nine Lisp Problems*.

## Ejercicio 5-6-31 — De a dos {#ejercicio-5-6-31}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(diferencias temperaturas)` | `(9 9 8)`: 17 − 8, 20 − 11, 14 − 6 |
| `(diferencias de-a-dos-vacia)` | `()` |
| `(suma-total temperaturas)` | `76` |
| `(plegar-de-a-dos list 'fin (crea-de-a-dos 'a 'b (crea-de-a-dos 'c 'd de-a-dos-vacia)))` | `(a b (c d fin))` |
| `(cantidad-de-pares temperaturas)` | `3` |
| `(pares-de (de-a-dos-desde-pares '((1 . 2) (3 . 4))))` | `((1 . 2) (3 . 4))` |

**Los casos salen de la forma del dato.** Una lista de a dos es la vacía, o un par de elementos y el
resto, que es otra lista de a dos. Las funciones tienen esos dos casos, como las de listas del
capítulo 3, con una diferencia: en el caso no vacío hay **dos** elementos, que se leen con
`de-a-dos-primero` y `de-a-dos-segundo`, y la recursión sigue con `de-a-dos-resto`.

**A.** Sin acumulador, la resta del par va adelante de las diferencias del resto: la forma de
`mapeo`.

**B.** Con acumulador, `s` lleva lo ya sumado, y cada vuelta le agrega los dos elementos del par. Un
`let` con nombre, como en la sección 3.7; la llamada es lo último que se hace.

**C.** Las funciones de **A** (y la suma, escrita sin acumulador) difieren en las dos cosas de siempre:

| Función | Valor de la vacía | Cuenta con el par `a`, `b` y el resultado `r` del resto |
|---|---|---|
| `diferencias` | `'()` | `(cons (- b a) r)` |
| `suma-total` | `0` | `(+ a b r)` |

Pasan a ser argumentos, como en `plegar-derecha`, con una diferencia: `f` recibe **tres** argumentos,
porque el dato tiene dos elementos por paso. Cada estructura tiene su plegado, con un argumento de `f`
por cada parte del caso no vacío: `plegar-arbol` del ejemplo 5-6-plegar-arbol recibía la raíz y los
resultados de los dos subárboles.

**D.** Dos líneas con `plegar-de-a-dos`: cada par, armado con `cons`, adelante de los pares del resto;
y 1 más por cada par.

**E.** Se pliega la lista de pares, una lista común, con `plegar-derecha`: cada par se pone adelante
de la lista de a dos que dio el resto, con `crea-de-a-dos`, y la de ningún par es `de-a-dos-vacia`.

::: solucion 5-6-31
:::

**Lo que Verificar no ve.** Las pruebas comparan valores. Una `suma-total` escrita con `car`, `cadr` y
`cddr` en lugar de la barrera pasa todas las pruebas, porque la representación del bloque es esa; pero
deja de funcionar si la representación cambia. Tampoco ven si **B** usa un acumulador, ni si **D** y **E**
se llaman a sí mismas. Eso se revisa leyendo.

**Otras soluciones.** **A** y **B** son también plegados de la estructura. La suma con el plegado
anida las cuentas al revés que la del acumulador, y da lo mismo porque la suma es asociativa y
conmutativa.

::: solucion 5-6-31 con-el-plegado-propio
:::

Y la prueba de que la barrera esconde la representación: la lista de a dos se guarda ahora como una
lista de pares `(a . b)`. Cambian las seis definiciones de la barrera; todo lo demás es la solución,
copiada sin tocar una letra, y pasa las mismas pruebas, porque ninguna prueba ni ninguna función mira
cómo está guardada.

::: solucion 5-6-31 otra-representacion
:::

**Referencias.** Las barreras de registros son de la sección 4.1, y la del árbol binario, de la 4.2;
`suma-desde` y el acumulador, de la sección 3.7; `plegar-arbol`, del ejemplo 5-6-plegar-arbol.

## Ejercicio 5-6-38 — El extremo según un comparador {#ejercicio-5-6-38}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(extremo-segun < '(3 1 2))` | `1` |
| `(extremo-segun (lambda (a b) (< (car a) (car b))) '((2 x) (1 y) (1 z)))` | `(1 y)`: empate, el primero |
| `(extremos-segun > '(4 9 1 7))` | `(9 . 1)` |
| `(extremos-segun < '(5))` | `(5 . 5)` |
| `(cerro-de-mayor-altura '((domuyo . 4702) (tronador . 3478)))` | `domuyo` |

**La recursión de primer orden.** La del ejercicio 5-2-12 (alternativa `con-recursion`): el extremo
del resto compite con el primero, y el primero gana salvo que el del resto sea estrictamente mejor. El
caso base es la lista de un elemento, no la vacía, que no tiene extremo: por eso el plegado no tiene
un valor de partida natural, y el primer elemento hace de valor de partida.

**A.** Es el caso de `reduccion-izquierda`: de dos, el mejor. La `lambda` recibe lo acumulado
primero, el mejor de los ya vistos, y el elemento nuevo después. El nuevo reemplaza al actual solo si
es **estrictamente** mejor, `(mejor? x actual)`; en un empate se queda el que ya estaba, que apareció
antes. La versión con los argumentos del comparador al revés,

```scheme sin-ejecutar
(lambda (actual x) (if (mejor? actual x) actual x))
```

da el mismo extremo cuando no hay empates, pero con un empate se queda con el **último**: con
`'((2 x) (1 y) (1 z))` da `(1 z)`. La prueba «en un empate, el primero» la rechaza.

¿Por qué por la izquierda? Por la derecha, el plegado empezaría con el último elemento como valor de
partida, y habría que separarlo del resto; además, en los empates tendría que ganar el elemento nuevo
para que el primero se quede. Por la izquierda, el primero es `(car l)` y el resto, `(cdr l)`.

**B.** Lo acumulado es un par: el mejor y el peor de los ya vistos. El primer elemento es las dos
cosas a la vez, `(cons (car l) (car l))`. Con cada `x`, el mejor cambia si `x` es estrictamente mejor,
y el peor si `x` es estrictamente peor, es decir, si el peor actual es mejor que `x`. Un solo recorrido
da los dos, como el par `(cantidad . total)` del ejemplo 5-6-registros.

**C.** Solo hay que decir qué es «mejor»: para los cerros, mayor altura, que es el `cdr`; para las
palabras, menor largo. `cerro-de-mayor-altura` devuelve el nombre, el `car` del par elegido.

::: solucion 5-6-38
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones se llaman a sí
mismas (la alternativa `con-recursion` pasa todas), ni si **B** hace un solo recorrido. Eso se revisa
leyendo.

**Otras soluciones.** Con `plegar-izquierda` directamente, que es lo que hace `reduccion-izquierda`;
y `extremos-segun` con dos llamadas a `extremo-segun`, la segunda con el comparador dado vuelta: es más
corta, pero recorre la lista dos veces.

::: solucion 5-6-38 con-plegar-izquierda
:::

Sin plegado: el primero de la lista ordenada con `mejor?`. El `sort` de la biblioteca del curso es
estable, así que de dos empatados queda adelante el que estaba antes. Ordenar toda la lista para
quedarse con uno cuesta más que recorrerla una vez.

::: solucion 5-6-38 ordenando
:::

La del ejercicio 5-2-12, con su propia recursión, y `extremos-segun` con la misma forma:

::: solucion 5-6-38 con-recursion
:::

**Referencias.** `extremo-segun` es del ejercicio 5-2-12 (con `unidos` en su alternativa
`extremo-con-unidos`); `valor-extremo`, del 5-3-18; `menor-segun`, que elige entre dos con una medida,
del ejemplo 5-1-funciones-como-datos; `reduccion-izquierda`, del ★ 5-6-02; `sort` con un comparador,
del ejemplo 5-3-ordenar-con-comparador.

## Ejercicio 5-6-32 — Sin duplicados consecutivos, con un plegado {#ejercicio-5-6-32}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(sin-repetidos-consecutivos '(a a b c c a))` | `(a b c a)` |
| `(sin-repetidos-consecutivos '())` | `()` |
| `(sin-repetidos-consecutivos '(x y y))` | `(x y)` |
| `(ordenada? '(1 2 2 5))` | `#t` |
| `(ordenada? '(1 4 2 6))` | `#f`: el 4 y el 2 |
| `(ordenada? '())` | `#t` |

**A.** La recursión de primer orden es la alternativa `mirando-el-resultado` del ejercicio 3-5-02:
el primero se compara con el primero del resultado del resto, que ya no tiene repetidos
consecutivos. Si son iguales, el primero sobra; si no, va adelante. Las dos cosas que cambian
respecto de `suma` son el valor de la vacía, `'()`, y esa cuenta, que recibe el elemento `x` y el
resultado del resto: la forma justa de `plegar-derecha`.

La primera versión de la cuenta olvida que el resultado del resto puede ser la vacía:

```scheme
(define (plegar-derecha f inicial l)
  (if (null? l)
      inicial
      (f (car l) (plegar-derecha f inicial (cdr l)))))

(plegar-derecha (lambda (x r) (if (equal? x (car r)) r (cons x r)))
                '()
                '(a a b))
```

Da error: con el último elemento, `r` es la vacía, y `(car '())` no existe. El `(pair? …)` delante,
con `and`, evita la comparación cuando no hay con qué comparar. Con `'(a a b)`, de atrás hacia
adelante: `(b)`; `a` es distinto de `b`, `(a b)`; `a` es igual a `a`, queda `(a b)`.

¿Por qué por la derecha? Porque el resultado sale en orden y `x` se compara con el que va a quedar a
su lado. Por la izquierda también se puede, comparando con el último guardado, pero la lista sale al
revés (alternativa `otra-direccion`).

**B.** La recursión del ejercicio 3-6-04 mira el primero y el segundo, y sigue con el `cdr`. Un
plegado le da a `f` un solo elemento por vez, y la respuesta del resto, `#t` o `#f`, no alcanza: para
saber si `x` está en orden hace falta su **vecino**. Lo acumulado tiene que llevarlo.

Por la izquierda, lo acumulado es un par: si lo visto hasta ahí está en orden, y el último visto. Con
cada `x`, la respuesta nueva es «estaba en orden, y el anterior es menor o igual que `x`», y `x` pasa a
ser el anterior. El primer elemento no tiene anterior: es el valor de partida del anterior, y el
plegado recorre el `cdr`, como en `maximo` del ejercicio ★ 5-6-01. La lista vacía se contesta aparte.

| `x` | Lo acumulado después |
|---|---|
| (inicio) | `(#t . 1)` |
| 4 | `(#t . 4)` |
| 2 | `(#f . 2)` |
| 6 | `(#f . 6)` |

Al final, el `car`: `#f`.

::: solucion 5-6-32
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones se llaman a sí
mismas ni qué plegado usan (la alternativa `con-recursion` pasa todas). Eso se revisa leyendo.
Tampoco ven que la versión por la izquierda de `ordenada?` sigue recorriendo la lista después del
primer par desordenado, cuando la respuesta ya está decidida: la recursión del capítulo 3 se detiene
ahí, gracias al `and`.

**Otras soluciones.** **A** por la izquierda, con el `reverse` al final; **B** por la derecha. Por la
derecha, el resultado del resto lleva la respuesta y el **primero** del resto, que es el vecino de `x`.
La vacía no tiene primero: su resultado es `'()`, y el de una lista no vacía, la lista
`(en-orden? primero)`, el mismo envoltorio que `unidos` del ejercicio 5-6-12.

::: solucion 5-6-32 otra-direccion
:::

Las de los ejercicios 3-5-02 y 3-6-04, con su propia recursión:

::: solucion 5-6-32 con-recursion
:::

**Referencias.** `sin-repetidos-consecutivos` es del ejercicio 3-5-02; `ordenada?`, del 3-6-04, cuya
solución anunció este plegado; `maximo` con el primero como valor de partida, del ★ 5-6-01; el
envoltorio en una lista, de `unidos` en el 5-6-12.

## Ejercicio 5-6-33 — Elecciones {#ejercicio-5-6-33}

**Ejemplos primero.** Con la elección del bloque:

| Distrito | Electores | Votos | Ganador |
|---|---|---|---|
| norte | 5 | rivas 1200, sosa 980, pardo 400 | rivas |
| centro | 9 | rivas 2100, sosa 2300, pardo 1500 | sosa |
| sur | 4 | rivas 700, sosa 650, pardo 900 | pardo |
| litoral | 6 | rivas 1800, sosa 1800, pardo 300 | rivas: empata con sosa y aparece primero |
| cordillera | 3 | rivas 500, sosa 450, pardo 520 | pardo |

`rivas` suma 5 + 6 = 11 electores, `sosa` 9 y `pardo` 4 + 3 = 7: gana `rivas`. En votos,
`rivas` tiene 6300, `sosa` 6180 y `pardo` 3620.

**Sin recursión propia.** Cada pregunta es un recorrido de una lista que ya tiene nombre: el máximo
de los candidatos de un distrito, un `map` sobre los distritos, una tabla armada con un plegado, el
máximo de una tabla. El trabajo es elegir cuál, con qué cuenta y con qué valor de partida.

**A. El máximo de un distrito.** Los candidatos de un distrito son `(cddr distrito)`, una lista no
vacía de pares `(candidato . votos)`. No hay un valor de partida natural, así que se reduce con
`reduccion-izquierda`, del ★ 5-6-02: el primero es el mejor hasta ahí, y la cuenta lo compara con
cada uno de los siguientes. La regla del empate decide la comparación: con `>` estricto, el par nuevo
reemplaza al mejor solo si tiene **más** votos, y en un empate queda el que ya estaba, el primero de
la lista. Con `>=`, el litoral sería de `sosa`, y la elección también: 9 + 6 = 15 electores. Después,
un `map` arma la lista `(distrito candidato votos)` de cada distrito.

**B. Una tabla armada con un plegado.** Cada distrito suma sus electores a su ganador: la cuenta es
`(sumada ganador electores tabla)`, el valor de partida es la tabla vacía, y como lo acumulado es la
tabla, se pliega por la izquierda, con la `lambda` de `(tabla distrito)`. Es el `maestro-actualizado`
del ejemplo [5-6-plegar-izquierda](./seccion-5-6.md): cada distrito actualiza la tabla que dejaron los
anteriores. El orden de la tabla depende de qué candidato ganó primero; `sort` con
`candidato-anterior?` lo fija.

**C. Todos los votos, uno detrás de otro.** Los pares de todos los distritos se juntan con
`plegar-derecha` y `append`, como `pegadas`, y otro plegado por la izquierda los suma en una tabla,
como en B.

**D. El máximo según dos criterios.** Los candidatos de B llegan en orden alfabético, y se reducen
con una comparación que mira primero los electores y, si empatan, los votos de C, que se buscan con
`valor-de`. Si también empatan los votos, la cuenta se queda con el que ya estaba, que es el anterior
en orden alfabético: el tercer criterio sale del orden de la lista y del `>` estricto, sin escribirlo.

::: solucion 5-6-33
:::

**Una versión que falla.** Si D reduce la tabla de C, los votos, en lugar de la de B, gana el que
tiene más votos en el país. Con la elección del bloque da lo mismo, porque `rivas` tiene más electores
y más votos; pero con `((d1 5 (ana . 51) (beto . 49)) (d2 1 (beto . 100) (ana . 0)))`, `ana` gana el
distrito grande por 2 votos y suma 5 electores contra 1, aunque `beto` tiene 149 votos contra 51: gana
`ana`, y esa versión diría `beto`. Una prueba lo detecta.

**Ambigüedades.** La fuente (un examen de CS 3, en Common Lisp) da los ganadores de cada estado ya
calculados y no dice qué pasa con los empates. Aquí cada distrito trae sus votos, el ganador se
calcula, y los empates se resuelven con las reglas del enunciado. B solo nombra a los candidatos que
ganaron algún distrito: los demás tienen 0 electores y no pueden ganar, salvo que nadie gane nada,
lo que no pasa con al menos un distrito.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si alguna función se llama a sí
misma. Las auxiliares dadas (`valor-de`, `sobrescrita`) sí son recursivas: la restricción es para lo
que se escribe.

**Otras soluciones.** Como en el examen original: para cada ganador, sus electores salen de filtrar
los distritos que ganó y sumar sus electores, sin tabla. Hace una pasada por la elección por cada
candidato, y necesita quitar los ganadores repetidos; la tabla de la solución hace una sola pasada.
D ordena los candidatos por mérito con `sort` y toma el primero: el orden estable deja los empates
completos en orden alfabético.

::: solucion 5-6-33 como-en-el-examen
:::

**Referencias.** `sumada` es del ejercicio 3-9-36; la tabla actualizada con un plegado por la
izquierda, del ejemplo [5-6-plegar-izquierda](./seccion-5-6.md); `reduccion-izquierda`, del ★
5-6-02, y el máximo de unos registros, del ejemplo [5-6-registros](./seccion-5-6.md).

## Ejercicio 5-6-34 — Reducir por mitades {#ejercicio-5-6-34}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(reduccion-por-mitades + '(1 2 3 4 10))` | `20` |
| `(reduccion-por-mitades list '(1 2 3 4))` | `((1 2) (3 4))` |
| `(reduccion-por-mitades list '(1 2 3 4 5))` | `((1 2) (3 (4 5)))` |
| `(reduccion-por-mitades - '(10 4 3 2))` | `5` |
| `(niveles-de-reduccion '(a b c d e f g h))` | `3` |

**A. Los casos.** Como en `reduccion-izquierda`, no hay valor inicial: la lista vacía no tiene
resultado, y el caso base es la lista de **un** elemento, que se devuelve sin aplicar `f`. Con dos
o más, `partida-al-medio` deja dos mitades de al menos un elemento cada una, y la recursión vuelve a
recibir listas no vacías. La versión intermedia que falla es la que toma como caso base la vacía,
por costumbre:

```scheme sin-ejecutar
(define (reduccion-sin-caso-de-uno f l)
  (if (null? l)
      '()
      (let ((mitades (partida-al-medio l)))
        (f (reduccion-sin-caso-de-uno f (car mitades))
           (reduccion-sin-caso-de-uno f (cdr mitades))))))
```

`(reduccion-sin-caso-de-uno + '(1 2))` no termina. La mitad de `(1)` es `()` y `(1)`, y para
reducir `(1)` hay que reducir otra vez `(1)`: la lista de un elemento nunca se achica. Y aunque
terminara, `(+ '() …)` no es una suma: sin valor inicial no hay qué devolver para la vacía.

Con `list` se ve la forma de la cuenta: `((1 2) (3 4))` es un árbol, y cada `list` es una
aplicación de `f`. Con un largo impar, la segunda mitad lleva el elemento de más:
`((1 2) (3 (4 5)))`.

**¿Da lo mismo que plegar?** Con `+`, `max`, `append` o `string-append`, sí: son asociativas, y
agrupar las cuentas de otra manera no cambia el resultado. Con `-` no: `(10 4 3 2)` da
$(10 - 4) - (3 - 2) = 5$ por mitades, y $((10 - 4) - 3) - 2 = 1$ por la izquierda. Con `append`,
además, importa que las mitades sean contiguas: si se partiera con `mitades-alternadas`, la cuenta
cambiaría el orden de las listas, y haría falta que `f` fuera también conmutativa. Por eso este
ejercicio usa `partida-al-medio`, el `split` de MacLennan.

**B. Contar niveles.** `niveles-de-reduccion` tiene la misma forma que la reducción: un elemento
no hace más llamadas, y una lista más larga hace un nivel más que la más honda de sus mitades. Cada
nivel parte el largo a la mitad, así que los niveles son las veces que hay que dividir por 2 hasta
llegar a 1, $\lceil \log_2 n \rceil$:

| Largo $n$ | Niveles por mitades | Llamadas anidadas de `plegar-derecha` |
|---|---|---|
| 1 | 0 | 0 |
| 8 | 3 | 7 |
| 1000 | 10 | 999 |
| 1024 | 10 | 1023 |
| 1025 | 11 | 1024 |

`plegar-derecha` deja una cuenta pendiente por elemento: cada llamada espera a la del resto. La
reducción por mitades, en cambio, solo anida $\log_2 n$ niveles.

::: solucion 5-6-34
:::

**Lo que cuentan los niveles, y lo que no.** La cantidad de aplicaciones de `f` es la misma por
mitades que por cualquier plegado: $n - 1$, porque cada una junta dos resultados en uno. La
ventaja de las mitades es otra: las dos mitades no dependen una de la otra, y un computador con
muchos procesadores puede reducirlas **a la vez**. Si partir tardara un paso, el tiempo sería el de
los niveles, logarítmico; es el ejercicio 6.84 de MacLennan. Partir una lista, en cambio, no tarda
un paso: `partida-al-medio` recorre la lista, y con esos recorridos la reducción secuencial cuesta
del orden de $n \log n$ pasos. MacLennan supone un `split` de tiempo constante, que una lista no
tiene y un vector sí: basta con dos índices.

**C. Por qué no hay una acumulación por mitades.** `plegar-derecha` y `plegar-izquierda` son las
reducciones con un valor inicial: el valor de la vacía entra una sola vez, en un extremo de la
cuenta. En la reducción por mitades no hay un extremo: las cuentas forman un árbol. Si el valor
inicial se juntara con cada elemento, entraría $n$ veces; si entrara en uno solo, habría que elegir
cuál, y el resultado dependería de esa elección. Solo un **neutro** de `f`, como 0 para `+`, puede
entrar en cualquier lugar, cualquier cantidad de veces, sin cambiar nada; y con un neutro no hace
falta una acumulación aparte: la reducción por mitades devuelve el neutro para la lista vacía, y
listo. Es el ejercicio 6.92 de MacLennan.

**Ambigüedades del enunciado.** Con un largo impar, la mitad más larga es la segunda, como en
`partida-al-medio`; con una `f` asociativa da lo mismo, y con `list` o `-` se ve la diferencia.

**Otras soluciones.** Los niveles son ellos mismos una reducción por mitades: cada elemento vale 0,
y cada aplicación de `f` suma un nivel al más hondo de sus dos resultados.

::: solucion 5-6-34 niveles-como-reduccion
:::

**Referencias.** `reduccion-izquierda` es el ★ 5-6-02, y `partida-al-medio`, del ejercicio
5-6-29. Contar pasos y el orden de crecimiento logarítmico son de la sección 3.10. La misma idea de
partir al medio da el ordenamiento por mezcla (sección 3.6) y la búsqueda binaria (ejercicio
5-1-28).

## Ejercicio 5-6-35 — Filtrar columnas con un plegado {#ejercicio-5-6-35}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(plegar-derecha-dos list 'fin '(1 2) '(a b))` | `(1 a (2 b fin))` |
| `(fila-filtrada '("ana" 19 a #t) '(#t #f #f #t))` | `("ana" #t)` |
| `(proyeccion alumnos '(comision nombre))` | `((nombre comision) ("ana" a) ("bruno" b) ("carla" a))` |
| `(proyeccion alumnos '())` | `(() () () ())` |

**A. Dos listas a la vez.** Es `plegar-derecha` con dos `car` y dos `cdr`: los dos primeros se
juntan con el resultado de los dos restos. La pregunta mira solo `l1`, porque las dos listas tienen
el mismo largo. `f` recibe tres argumentos, en el orden que muestra la prueba con `list`: el de
`l1`, el de `l2` y el resultado del resto. En *How to Design Programs*, el `foldr` del lenguaje
admite varias listas; el `plegar-derecha` de la sección, no, y por eso se escribe aparte.

**B. Primero, la recursión.** La que escribe *How to Design Programs* recorre la fila y las marcas
juntas:

```scheme
(define (fila-filtrada fila marcas)
  (cond ((null? fila) '())
        ((car marcas) (cons (car fila) (fila-filtrada (cdr fila) (cdr marcas))))
        (else (fila-filtrada (cdr fila) (cdr marcas)))))

(fila-filtrada '("ana" 19 a #t) '(#t #f #f #t))
```

Las dos cosas que cambian: el valor de las listas vacías, `()`, y la cuenta que junta la celda y su
marca con lo que quedó del resto: si la marca es `#t`, la celda va delante; si no, el resto queda
como está. Es el `filtrar` de la sección 5.4, con la pregunta en otra lista en lugar de un
predicado. Esa cuenta es la `lambda` de tres argumentos de `plegar-derecha-dos`.

**C. Calcular las marcas una vez.** La pregunta «¿esta columna se queda?» tiene la misma respuesta
en todas las filas: depende del nombre de la columna, no de la fila. Se calcula una vez, con un
`map` sobre el encabezado, y la lista de booleanos viaja a cada fila. Con
`(nombre edad comision presente)` y `(nombre presente)`, las marcas son `(#t #f #f #t)`.

Y el encabezado es una fila más: filtrado con las mismas marcas, da el encabezado de la tabla
nueva. Por eso un solo `map` sobre toda la tabla alcanza, sin tratar aparte el `car`. Las columnas
salen en el orden de la tabla, y no en el de `columnas`: las marcas siguen el encabezado, y un
nombre de `columnas` que no es columna no marca nada.

::: solucion 5-6-35
:::

**Ambigüedades del enunciado.** ¿Qué pasa si `columnas` tiene un nombre que no está en la tabla?
Aquí se ignora; una base de datos de verdad daría un error. ¿Y si se pide una columna dos veces?
Sale una vez, porque la marca es un booleano.

**Lo que Verificar no ve.** Las pruebas comparan tablas: no ven si **B** y **C** se llaman a sí
mismas, ni si las marcas se calculan una vez o en cada fila.

**Otras soluciones.** *How to Design Programs* sugiere fundir la proyección de una fila con el
filtro: un solo plegado recorre cada fila junto con los nombres del encabezado, y pregunta en el
lugar si el nombre está en `columnas`. Se ahorra la lista de marcas, pero con $f$ filas y $c$
columnas pregunta $f \cdot c$ veces lo que la solución pregunta $c$ veces.

::: solucion 5-6-35 fundida
:::

**Referencias.** `filtrar` es de la sección 5.4, y `pertenece?`, del ejemplo 3-2-pertenece.
Seleccionar filas, proyectar columnas y unir tablas son las consultas del proyecto del capítulo 8,
una base de datos.

## Ejercicio 5-6-36 — Funcionales para árboles {#ejercicio-5-6-36}

**Ejemplos primero.** `numeros` es `(5 (3 (1) (4) (2)) (8) (6 (7)))`: en preorden,
5 3 1 4 2 8 6 7; en postorden, 1 4 2 3 8 7 6 5.

| Llamada | Valor |
|---|---|
| `(arbol-mapeo - (crea-nodo 9 '()))` | `(-9)` |
| `(plegar-arbol-nario (lambda (v rs) (+ v (plegar-derecha + 0 rs))) numeros)` | `36` |
| `(plegar-preorden list 'inicio (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()))))` | `(((inicio 1) 2) 3)` |
| `(plegar-postorden list 'inicio (crea-nodo 1 (list (crea-nodo 2 '()) (crea-nodo 3 '()))))` | `(((inicio 2) 3) 1)` |
| `(nombres-en-postorden carpetas)` | `("figuras" "capitulos" "pruebas" "codigo" "curso")` |
| `(arbol-de-nombres carpetas)` | `("curso" ("capitulos" ("figuras")) ("codigo" ("pruebas")))` |

**A y B.** `arbol-mapeo` es la del ejercicio 5-2-01, y `plegar-arbol-nario`, la del ejemplo
5-6-plegar-arbol: las dos hacen un `map` sobre los hijos con la misma función, y difieren en lo que
hacen con los resultados. `arbol-mapeo` rearma el nodo con el valor cambiado; `plegar-arbol-nario`
se los pasa a `f`, que decide.

**C. Un plegado que viaja por el árbol.** En `plegar-izquierda`, lo acumulado pasa de un elemento
al siguiente. En preorden, el «siguiente» del nodo es su primer hijo, y el de un hijo terminado, su
hermano. Escrito como recursión, con `numeros` y la suma desde 0:

1. El nodo 5 se junta con lo acumulado: $0 + 5 = 5$.
2. Con 5 acumulado se recorre el hijo 3 entero, en preorden: $5 + 3 + 1 + 4 + 2 = 15$.
3. Con 15, el hijo 8: 23. Con 23, el hijo 6 y el 7: 36.

Los pasos 2 y 3 son un plegado por la izquierda **sobre la lista de hijos**: el valor de partida es
lo acumulado después del nodo, y la cuenta que junta lo acumulado con un hijo es plegar ese hijo
en preorden. La recursión queda adentro de la `lambda`, y la lista de los valores en preorden no se
arma nunca. La versión intermedia que falla es la que pliega los hijos con `plegar-derecha`, con la
misma `lambda` de argumentos dados vuelta: lo acumulado pasaría del último hijo al primero, y los
hermanos se recorrerían de derecha a izquierda. Con la suma no se nota; con `cons`, el resultado es
`(1 4 2 3 8 7 6 5)` y no el preorden al revés: la prueba con `list` lo ve.

**D.** En postorden cambia solo cuándo entra el nodo: primero se pliegan los hijos, con lo
acumulado de antes, y el valor del nodo se junta al final.

**E.** Cada una es una línea con la función de la biblioteca que corresponde. `bytes-totales`
junta, en cada nodo, los bytes de sus archivos con los totales de las subcarpetas: un
`plegar-arbol-nario`. `nombres-en-postorden` acumula con `cons`, que deja la lista al revés, y la
da vuelta al final, como `reversa` del ejercicio 5-6-01. `arbol-de-nombres` es un `arbol-mapeo`
con `car`, que toma el nombre del par.

::: solucion 5-6-36
:::

**Ambigüedades del enunciado.** MacLennan propone diseñar la biblioteca sin decir qué funciones
lleva. Aquí se eligen las que tienen las listas: el `map`, el plegado por la estructura y las
acumulaciones por la izquierda en los dos órdenes de recorrido. El inorden no tiene sentido en un
árbol n-ario: no hay un lugar «entre» los hijos para el nodo.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si **C** arma la lista del
preorden ni si alguna función recorre la lista de hijos con una recursión propia.

**Otras soluciones.** Todo sale de `plegar-arbol-nario`: el `map` es un plegado que rearma cada
nodo, como la copia con `crea-arbol` del ejemplo 5-6-plegar-arbol; los recorridos son plegados que
pegan listas, y las acumulaciones, `plegar-izquierda` sobre esos recorridos. Arma las listas
intermedias que **C** evita, y por eso pega con `append`.

::: solucion 5-6-36 todo-con-plegar-arbol-nario
:::

**El plegado con tres reemplazos.** Hay otra manera de escribir el plegado de un árbol n-ario, con
la recursión mutua de la sección 4.4 entre el árbol y el bosque: un árbol es un valor y un bosque,
y un bosque es la vacía o un árbol seguido de otro bosque. El plegado cambia cada uno de esos tres
constructores por una función: `en-nodo` en lugar de `crea-nodo`, `en-cons` en lugar del `cons`
del bosque, y `en-vacia` en lugar de `()`.

```scheme
(define (crea-nodo v hijos)
  (cons v hijos))

(define (nodo-valor a)
  (car a))

(define (nodo-hijos a)
  (cdr a))

(define (plegar-nodo en-nodo en-cons en-vacia a)
  (en-nodo (nodo-valor a)
           (plegar-bosque en-nodo en-cons en-vacia (nodo-hijos a))))

(define (plegar-bosque en-nodo en-cons en-vacia bosque)
  (if (null? bosque)
      en-vacia
      (en-cons (plegar-nodo en-nodo en-cons en-vacia (car bosque))
               (plegar-bosque en-nodo en-cons en-vacia (cdr bosque)))))

(define numeros
  (crea-nodo 5
             (list (crea-nodo 3 (list (crea-nodo 1 '())
                                      (crea-nodo 4 '())
                                      (crea-nodo 2 '())))
                   (crea-nodo 8 '())
                   (crea-nodo 6 (list (crea-nodo 7 '()))))))

(plegar-nodo + + 0 numeros)
(plegar-nodo cons append '() numeros)
(plegar-nodo crea-nodo cons '() numeros)
```

La suma de los valores es `+`, `+` y 0: 36. Los valores en preorden, `cons`, `append` y `()`. Y con
los mismos constructores, `crea-nodo`, `cons` y `()`, el plegado copia el árbol: la prueba de que
reemplaza cada constructor por una función. Es `plegar-arbol-nario` con la cuenta de la lista de
resultados separada en dos argumentos, `en-cons` y `en-vacia`, que allí hacía `plegar-derecha`.

**El móvil también se pliega.** `movil-procesado`, del ejercicio 5-2-12, ya es el plegado de un
móvil: cambia el constructor de la hoja por `en-hoja` y el de la varilla por `en-varilla`. Con los
dos constructores mismos copia el móvil, como `plegar-arbol` con `crea-arbol` y el vacío:

```scheme
(define (crea-hoja peso) (list 'hoja peso))

(define (crea-varilla izq dist-izq dist-der der)
  (list 'varilla izq dist-izq dist-der der))

(define (hoja? m) (eq? (car m) 'hoja))
(define (hoja-peso m) (cadr m))
(define (varilla-izq m) (cadr m))
(define (varilla-dist-izq m) (caddr m))
(define (varilla-dist-der m) (cadddr m))
(define (varilla-der m) (list-ref m 4))

(define (movil-procesado en-hoja en-varilla m)
  (if (hoja? m)
      (en-hoja (hoja-peso m))
      (en-varilla (movil-procesado en-hoja en-varilla (varilla-izq m))
                  (varilla-dist-izq m)
                  (varilla-dist-der m)
                  (movil-procesado en-hoja en-varilla (varilla-der m)))))

(define movil
  (crea-varilla (crea-hoja 3) 2 3 (crea-varilla (crea-hoja 1) 1 1 (crea-hoja 1))))

(movil-procesado crea-hoja crea-varilla movil)
(movil-procesado (lambda (peso) 1) (lambda (izq dist-izq dist-der der) (+ izq der)) movil)
(movil-procesado (lambda (peso) 0) (lambda (izq dist-izq dist-der der) (+ 1 (max izq der))) movil)
```

La copia, la cantidad de hojas (3) y la altura (2) son tres plegados del mismo móvil. Cada tipo de
dato recursivo tiene su plegado, con una función por constructor; los de esta sección son los de
las listas, los árboles binarios, los n-arios, las listas anidadas y los móviles.

**Referencias.** `arbol-mapeo` es el ★ 5-2-01, y `plegar-arbol-nario`, del ejemplo
5-6-plegar-arbol; el árbol de carpetas, del ejemplo 4-4-directorios; `movil-procesado`, del
ejercicio 5-2-12; `plegar-profundo`, del ejercicio 5-6-18.

## Ejercicio 5-6-37 — El juego para cualquier cantidad de personas {#ejercicio-5-6-37}

**Ejemplos primero.** Las tres rondas del bloque, jugador por jugador:

| Ronda | Jugadas | Puntos |
|---|---|---|
| 1 | ana piedra, beto tijera | ana 1, beto −1 |
| 2 | ana papel, beto papel, carla tijera | ana −1, beto −1, carla 2 |
| 3 | carla piedra, beto tijera, dario papel, ana piedra | carla 0, beto −1, dario 1, ana 0 |

En la segunda ronda, carla le gana con tijera a los dos papeles, y ana y beto empatan entre ellos y
pierden con carla. Acumulado: ana 0, beto −3, carla 2 y dario 1, y lidera carla. Los puntos de una
ronda siempre suman 0: lo que uno gana, otro lo pierde.

**A. Contra todos, incluido uno mismo.** Los puntos de un jugador son la suma de `resultado` contra
cada uno de los demás: un `map` sobre la ronda da un número por rival, y `plegar-derecha` con `+` y 0
los suma. El jugador también aparece en la ronda, pero contra sí mismo empata, y suma 0: no hace
falta sacarlo. Otro `map`, por fuera, hace lo mismo para cada jugador y arma los pares. En el
ejercicio 3-4-31 cada persona jugaba solo contra la computadora; aquí la cuenta es la misma, repetida
contra todos.

**B. El estado del juego es una tabla.** De turno en turno pasa la tabla de puntajes, y una ronda la
cambia: cada par `(nombre . puntos)` se suma con `sumada`, que empieza en 0 a quien no estaba. Es un
plegado por la izquierda sobre los puntos de la ronda (`tabla-con-ronda`), y otro sobre las rondas,
con la tabla vacía como valor de partida. La dirección importa por el orden de la tabla: por la
izquierda, cada jugador nuevo queda al final, en el orden en que jugó por primera vez; los puntajes
darían lo mismo por la derecha, porque la suma no depende del orden. Quien no juega una ronda no
aparece en sus puntos, y su fila queda como estaba.

`tabla-con-ronda` recibe la tabla y la ronda, en ese orden: es justo la `f` que espera
`plegar-izquierda`, y se pasa sin `lambda`.

**C. El máximo y los que lo alcanzan.** El mayor puntaje sale de reducir los puntajes con `max`, con
`reduccion-izquierda`: no hay un valor de partida natural (los puntajes pueden ser negativos, y 0 no
sirve). Después, `filtrar` se queda con los pares de ese puntaje, y `map car` con sus nombres. Como
`filtrar` conserva el orden, los líderes salen en el orden de la tabla.

**D. Un plegado que lleva dos cosas.** La jugada de la computadora depende de la semilla, y cada ronda
le deja la suya a la siguiente: lo acumulado es el par `(tabla . semilla)`, como en el torneo del
ejercicio 5-6-21. En cada ronda se sortea, se agrega el par `(computadora . jugada)` al final de la
ronda, se suma la ronda a la tabla y se pasa la semilla nueva. Al final, la tabla es el `car`.

::: solucion 5-6-37
:::

**Una versión que falla.** Si `tabla-de-puntajes` pliega por la izquierda con
`(lambda (ronda tabla) …)`, los argumentos llegan al revés: la «ronda» es la tabla acumulada, y la
primera llamada calcula los puntos de la tabla vacía y los «suma» a la primera ronda, y la segunda
termina sumando un número a una jugada, `(+ 1 'papel)`: un error. Con `plegar-izquierda`, lo
acumulado va primero.

**Ambigüedades.** El libro pide que el juego funcione «para cualquier cantidad de personas en
cualquier momento», sin decir cómo se cuentan los puntos ni qué pasa con quien llega tarde. Aquí cada
uno juega contra todos los demás de su ronda, con el puntaje de 3-4-31 (ganadas menos perdidas), y
quien llega empieza con 0. La jugada de la computadora, que en el libro es al azar, sale de una
semilla, como en el ejemplo 3-7-azar.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si alguna función se llama a sí
misma.

**Otras soluciones.** Todo junto: los puntos de todas las rondas, uno detrás de otro, se suman en
una sola tabla, sin pasar ronda por ronda (da lo mismo, porque sumar no depende del orden en que se
agrupan las sumas). Los líderes salen de un solo plegado que lleva el mejor puntaje y los nombres que
lo tienen. Y la computadora se agrega primero a todas las rondas, con un plegado que pasa la semilla,
y después se usa `tabla-de-puntajes`.

::: solucion 5-6-37 todo-junto
:::

**Referencias.** `le-gana?` y `resultado` son del ejercicio 3-4-31; `sumada`, del 3-9-36;
`reduccion-izquierda`, del ★ 5-6-02. La tabla que pasa de turno en turno es la del
`maestro-actualizado` del ejemplo [5-6-plegar-izquierda](./seccion-5-6.md), y el par
`(tabla . semilla)`, el del ejercicio 5-6-21.
