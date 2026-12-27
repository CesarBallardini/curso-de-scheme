---
search: false
---

# Soluciones de la sección 5.7

Soluciones de los ejercicios de la sección «[5.7 Funciones constantes, construcción condicional y
datos hechos de funciones](./seccion-5-7.md)» del [capítulo 5](./index.md): el ★ del texto y los de
su [práctica](./practica-5-7.md), en el orden de la práctica.

## Ejercicio 5-7-01 — mapeo-condicional {#ejercicio-5-7-01}

**Ejemplos primero.** Con las reglas del enunciado, la de los negativos primero y la de los pares
después:

| Elemento | ¿Negativo? | ¿Par? | Regla que se usa | Resultado |
|---|---|---|---|---|
| `-3` | sí | | la primera, `-` | `3` |
| `8` | no | sí | la segunda, la mitad | `4` |
| `5` | no | no | ninguna | `5` |
| `-4` | sí | (sí) | la primera: gana aunque la segunda también se cumpla | `4` |
| `6` | no | sí | la segunda | `3` |

Así, `((mapeo-condicional reglas) '(-3 8 5 -4 6))` da `(3 4 5 4 3)`. Con las reglas al revés, el
−4 se toma primero como par, y da −2: el orden de las reglas importa.

**Dos funciones, una dentro de otra.** `mapeo-condicional` no recibe la lista: devuelve la función que
la recibe, como las fábricas de la sección 5.3. Esa función transforma cada elemento por separado, y
el resultado tiene el mismo largo: es un `map`. Lo único que falta es la función que se le pasa a
`map`, la que transforma **un** elemento según las reglas. Conviene escribirla aparte y darle nombre:
`transformacion`, que recibe las reglas y devuelve esa función.

```scheme sin-ejecutar
(define (mapeo-condicional reglas)
  (lambda (l) (map (transformacion reglas) l)))
```

**Los casos, según las reglas.** Las reglas son una lista, y `transformacion` se diseña como una
recursión sobre ella.

- **Sin reglas**, ningún elemento cumple nada y todos quedan igual: la transformación es
  `identidad`.
- **Con al menos una regla**, se mira la primera. Si el elemento cumple su condición, se le aplica su
  función; si no, se lo transforma con las demás reglas. «Si cumple `p`, `f`; si no, `g`» es
  exactamente una construcción condicional, con `p` la condición de la primera regla, `f` su
  función y `g` la transformación del resto de las reglas.

Una regla es un par: la condición es su `car`, y la función, su `cdr`. Para la lista de reglas del
enunciado, la transformación que se arma es

```scheme sin-ejecutar
(condicional negative? -
             (condicional even? (lambda (n) (quotient n 2))
                          identidad))
```

una cadena de condicionales que termina en `identidad`, como un `cond` cuya cláusula `else` deja el
valor como está.

::: solucion 5-7-01
:::

**Una versión que falla.** Si se confunden las ramas, `(condicional (car (car reglas))
(transformacion (cdr reglas)) (cdr (car reglas)))`, a los que cumplen la condición se les aplican las
demás reglas, y a los que no la cumplen, la función de la regla: con las reglas del enunciado, el −3
queda −3 y el 5 pasa a −5. Las pruebas con una sola regla lo descubren enseguida. Otra versión que
falla usa `(constante x)` donde hacía falta `identidad`: no hay ningún `x` fijo que devolver, porque
cada elemento tiene que quedar como él mismo.

**Qué comprueba Verificar.** Verificar primero comprueba que `(mapeo-condicional reglas)` sea un procedimiento, y
después lo aplica a listas con reglas distintas: números con `lambda`, símbolos con
`symbol->string`, y una lista sin reglas. La última prueba guarda dos funciones armadas con reglas
distintas y aplica las dos a la misma lista: cada una conserva sus reglas.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si la solución usa `condicional`,
un `cond` o `primero-que-cumple`. Las tres son correctas; lo que cambia es cuánto se apoya cada una en
las piezas de la sección.

**Otras soluciones.** Con `primero-que-cumple` del ejercicio 5-4-09, como anunciaba su solución: para
cada elemento se busca la primera regla cuya condición cumple. Si hay una, se aplica su función, y si
no, `primero-que-cumple` da `#f` y el elemento queda igual. Aquí `transformado` recibe las reglas y
el elemento, y devuelve el elemento transformado.

::: solucion 5-7-01 con-primero-que-cumple
:::

La recursión de `transformacion` tiene la forma de `plegar-derecha` de la sección 5.6: un valor para
la lista vacía, `identidad`, y una manera de juntar la primera regla con el resultado de las demás,
la construcción condicional. Con el plegado, la cadena de condicionales se arma una sola vez, en el
`let`, antes de recibir la lista.

::: solucion 5-7-01 con-plegado
:::

**Referencias.** `condicional`, `identidad` y `constante` son de los ejemplos 5-7-construccion-condicional
y 5-7-constante-e-identidad; las fábricas de procedimientos, de la sección 5.3; `primero-que-cumple`,
del ejercicio 5-4-09; el plegado, de la sección 5.6. El ejercicio 5-7-12 aplica una de dos funciones
según una sola condición, y el 5-7-14 elige la función según una etiqueta.

## Ejercicio 5-7-02 — Funciones constantes {#ejercicio-5-7-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((constante 7) 3)` | `7` |
| `((constante 7) 'cualquiera)` | `7` |
| `(map (constante 0) '(5 8 13))` | `(0 0 0)` |
| `(string->list "rio")` | `(#\r #\i #\o)` |
| `(en-blanco "rio")` | `"   "` |
| `(intervalo 1 4)` | `(1 2 3 4)` |
| `(blancos 4)` | `"    "` |
| `(todas-las-parejas '(ana beto))` | `((ana . beto))` |

**A. La fábrica.** `constante` no calcula nada con `k`: lo guarda dentro de una `lambda` que, cuando
la llaman, lo devuelve sin mirar su argumento. Es una fábrica de procedimientos de la sección 5.3,
y su firma, `a -> (b -> a)`, dice que el valor que sale es del tipo del que entró, y que el argumento
de la función fabricada puede ser de cualquier otro tipo.

**B. Primero, sin `constante`.** Con lo de la sección 5.1, cada carácter pasa a ser un blanco con una
`lambda` que no usa su parámetro:

```scheme
(list->string (map (lambda (c) #\space) (string->list "gato")))
```

Esa `lambda` es justamente la función constante `#\space`, y `(constante #\space)` la fabrica sin
escribirla. La cadena no es una lista: `map` no la recorre, y por eso se pasa a lista con
`string->list` y se vuelve con `list->string`. Así, el resultado se compara como una cadena, y no
como una lista de caracteres escritos con `#\`.

**Una versión que falla.** `(map #\space (string->list palabra))` da un error: `map` espera un
procedimiento, y `#\space` es un carácter. Se necesita la **función** que siempre da `#\space`, no el
valor.

**C. Cualquier lista del largo justo.** A la función constante no le importa qué recibe: los
caracteres de una palabra y los enteros de 1 a `n` sirven igual, porque lo único que cuenta es
cuántos son. `(intervalo 1 n)` tiene `n` elementos, y `(intervalo 1 0)` es `()`, de modo que
`(blancos 0)` da la cadena vacía sin un caso aparte.

**D. El predicado que dice que sí a todo.** `parejas-que-cumplen` deja las parejas que cumplen `p`.
Para que no deje afuera a ninguna, `p` tiene que dar `#t` con todas: `(constante #t)`. La función
general se especializa con un argumento, sin escribir de nuevo la recursión de las parejas del
ejercicio 3-6-39.

::: solucion 5-7-02
:::

**Ambigüedad del enunciado.** En el examen de Berkeley, el predicado de las parejas recibe **dos**
nombres, `(buenas? a b)`, y no una pareja. Con esa forma, `(constante #t)` no sirve: la función que
fabrica recibe un solo argumento, y llamarla con dos da un error. Allí hace falta
`(lambda (a b) #t)`. Por eso, en este ejercicio, `parejas-que-cumplen` pasa al predicado la pareja
entera, como un solo valor.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si la solución usa `constante`,
`map` o `parejas-que-cumplen`. La última de «Otras soluciones» no usa `constante` para los blancos y
también pasa. Sí ven `constante` por sí sola: la aplican con varios valores de `k`, y guardan dos
funciones constantes a la vez para ver que cada una conserva el suyo.

**Otras soluciones.** `en-blanco` puede usar `blancos`: de la palabra solo importa su largo.

::: solucion 5-7-02 por-el-largo
:::

R5RS ya trae la cadena de `n` copias de un mismo carácter: `(make-string n #\space)`.

::: solucion 5-7-02 con-make-string
:::

**Referencias.** `constante` es la del ejemplo 5-7-constante-e-identidad; `intervalo`, la de la
sección 3.6; `filtrar`, la de la sección 5.4; las parejas, las del ejercicio 3-6-39. El ejercicio
5-7-13 sigue con las leyes de las funciones constantes.

## Ejercicio 5-7-03 — condicional en Scheme {#ejercicio-5-7-03}

**Ejemplos primero.** Con el archivo `personal`:

| Empleado | Variante | ¿Vive? | Nombre | Tarifa |
|---|---|---|---|---|
| Rosa Quiroga | actual | sí (todo actual) | `"Rosa Quiroga"` | `950` |
| Hugo Ferrer | anterior | `#t` | `"Hugo Ferrer"` | `0` |
| Lía Benítez | actual | sí | `"Lía Benítez"` | `1100` |
| Elsa Duarte | anterior | `#f` | (queda afuera) | `0` |
| Tomás Ibarra | anterior | `#t` | `"Tomás Ibarra"` | `0` |

**A. El `if` como función.** `condicional` recibe tres funciones y devuelve una cuarta. Esa última
espera un `x`, le pregunta a `p` y aplica **una sola** de las otras dos:

```scheme
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

((condicional odd? - abs) 3)
```

Que se aplique una sola importa: `((condicional null? (lambda (l) 'vacia) car) '())` da `vacia`, y
no un error, porque `car` nunca recibe la lista vacía. Una prueba lo comprueba.

**Una versión que falla.** Con `f` y `g` en el orden equivocado, `(if (p x) (g x) (f x))`, la
función hace lo contrario de lo que se pide: `((condicional odd? - abs) 3)` da `3` en lugar de `-3`.
Las pruebas pasan funciones distintas en cada rama, de modo que el cambio se nota.

**B. Primero con un `if`.** Cada variante tiene su selector de nombre, y la etiqueta dice cuál usar:

```scheme sin-ejecutar
(define (nombre e)
  (if (actual? e)
      (actual-nombre e)
      (anterior-nombre e)))
```

Es exactamente la forma de `condicional`: `p` es `actual?`, `f` es `actual-nombre` y `g` es
`anterior-nombre`. Con la construcción condicional, `nombre` se define sin nombrar al empleado:
`(define nombre (condicional actual? actual-nombre anterior-nombre))`.

**C. Quién vive.** Un empleado actual vive siempre, y de uno anterior lo dice su campo. «Siempre `#t`»
es la función `(constante #t)`, de modo que la pregunta también es una construcción condicional:
`(condicional actual? (constante #t) anterior-vive?)`. Con ella se filtra el archivo y, a lo que
queda, se le saca el nombre con `map`.

**D. Las tarifas.** La tarifa de un actual es la suya, y la de un anterior, cero: otra vez
`(constante 0)` en una rama. Cada par se arma con `cons` del nombre y de la tarifa.

::: solucion 5-7-03
:::

**La traza de un elemento.** Para Elsa Duarte, `vive?` hace

```scheme sin-ejecutar
((condicional actual? (constante #t) anterior-vive?) elsa)
(if (actual? elsa) ((constante #t) elsa) (anterior-vive? elsa))
(anterior-vive? elsa)
#f
```

y `filtrar` la deja afuera.

**Lo que Verificar no ve.** Que B, C y D no tengan `if`, `cond` ni `case`: las pruebas comparan
valores, y una solución con `if` dentro de una `lambda` da lo mismo. La restricción es para practicar
la construcción condicional. Tampoco ve que `nombre` se defina sin parámetro: `(define (nombre e)
...)` también pasa.

**Otras soluciones.** Sin funciones con nombre para la pregunta y la tarifa, cada rama de la
condicional arma el par entero:

::: solucion 5-7-03 ramas-completas
:::

El par de cada empleado es `cons` aplicado a dos valores que salen del mismo empleado: el nombre y la
tarifa. Es una operación elevada al nivel de las funciones, como en el ejercicio 5-5-16:
`((elevada cons) nombre tarifa)` es la función que en `e` da `(cons (nombre e) (tarifa e))`.

::: solucion 5-7-03 con-elevada
:::

**Referencias.** `condicional` es la del ejemplo 5-7-construccion-condicional; las variantes
etiquetadas, las de la sección 4.1 (ejemplo 4-1-catalogo-etiquetado); `elevada`, la del ejercicio
5-5-16. El ejercicio 5-7-14 elige la función según una etiqueta de dos valores, `izquierda` o
`derecha`.

## Ejercicio 5-7-04 — Casi igual {#ejercicio-5-7-04}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((casi-igual abs -7 2) -7)` | `2` |
| `((casi-igual abs -7 2) -9)` | `9` |
| `((casi-igual car '() 'nada) '())` | `nada` |
| `((predicado-ampliado even? 1) 1)` | `#t` |
| `((predicado-ampliado even? 1) 0)` | `#t` |
| `((predicado-ampliado even? 1) 3)` | `#f` |

**A. Primero con un `if`.** La función que devuelve `casi-igual` recibe un argumento `y` y hace una
sola pregunta: si `y` es `a`. Si lo es, da `v`; si no, lo que da `f`:

```scheme sin-ejecutar
(define (casi-igual f a v)
  (lambda (y)
    (if (equal? y a)
        v
        (f y))))
```

**Con las piezas de la sección.** La `lambda` con un `if` tiene la forma de `condicional`: la
pregunta es `(igual-a a)`; la rama del sí, la función que siempre da `v`, que es `(constante v)`; y
la rama del no, `f` misma. Queda

```scheme sin-ejecutar
(define (casi-igual f a v)
  (condicional (igual-a a) (constante v) f))
```

**Una versión que falla.** Con `v` en lugar de `(constante v)`, `(condicional (igual-a a) v f)`, la
rama del sí recibe un número donde esperaba una función, y `((casi-igual abs -7 2) -7)` da un error
al intentar aplicar el 2. `condicional` pide **funciones** en sus dos ramas, y un valor fijo se pasa
como la función constante.

**B. El mismo molde.** El predicado ampliado hace otra vez una sola pregunta: si es `x`, `#t`; si no,
lo que diga `p`. Con `condicional`, `(condicional (igual-a x) (constante #t) p)`. Es, letra por
letra, `agregado` del ejemplo 5-7-conjuntos-como-predicados: un predicado es un conjunto, y ampliar
el predicado con `x` es agregar `x` al conjunto. Y es `casi-igual` con `v` igual a `#t`: el
predicado ampliado es casi igual a `p`, salvo en `x`, donde da `#t`.

::: solucion 5-7-04
:::

**La prueba que mira la rama.** `((casi-igual car '() 'nada) '())` da `nada`: como `condicional`
aplica una sola rama, `car` nunca recibe la lista vacía. Una solución que calculara `(f y)` antes de
preguntar, por ejemplo con un `let`, daría un error.

**Ambigüedad del enunciado.** C311 compara con `eqv?`, y aquí se compara con `equal?`, como
`igual-a` de la sección 5.3. Con números y símbolos dan lo mismo; con listas, no: `(eqv? '(a b) '(a
b))` puede dar `#f`. Una prueba pasa una lista como argumento especial, `(casi-igual length '(a b)
100)`, y espera 100 con `'(a b)`.

**Qué comprueba Verificar.** Las pruebas aplican lo que devuelven las dos fábricas, con funciones, argumentos y
valores distintos (`abs`, `-`, `length`, `symbol->string`, una `lambda`), y guardan dos funciones
fabricadas a la vez para ver que cada una conserva sus datos. También aplican una fábrica a lo que
devolvió otra: `(predicado-ampliado (predicado-ampliado even? 1) 3)` acepta los pares, el 1 y el 3.

**Otras soluciones.** La versión directa, una `lambda` con un `if` (o con `or`, en el predicado):

::: solucion 5-7-04 con-lambda
:::

Y el predicado ampliado escrito con `casi-igual`:

::: solucion 5-7-04 una-de-otra
:::

**Referencias.** `condicional`, `constante` e `igual-a` son las de los ejemplos de la sección 5.7 y
de la 5.3; `agregado`, la del ejemplo 5-7-conjuntos-como-predicados, que el ejercicio 5-7-05 pide
escribir.

## Ejercicio 5-7-05 — Conjuntos como predicados, en Scheme {#ejercicio-5-7-05}

**Ejemplos primero.** Un conjunto es la respuesta a «¿está x?». Con unas llamadas concretas se ve qué
tiene que responder cada uno:

| Llamada | Valor |
|---|---|
| `(pertenece? 4 even?)` | `#t`: `even?` ya es un conjunto, el de los pares |
| `(pertenece? 'sol vacio)` | `#f`: el vacío dice que no a todo |
| `(pertenece? 'sol universal)` | `#t`: el universal dice que sí a todo |
| `(pertenece? 7 (agregado 7 even?))` | `#t`: 7 es el agregado |
| `(pertenece? 9 (agregado 7 even?))` | `#f`: ni es 7 ni es par |
| `(pertenece? 3 (union odd? (conjunto-de-lista '(2 4))))` | `#t`: está en el primero |
| `(pertenece? -4 (interseccion positive? even?))` | `#f`: es par, pero no positivo |
| `(pertenece? 5 (diferencia positive? (conjunto-de-lista '(1 2 3))))` | `#t` |

**Un conjunto es una `lambda`.** Todo lo que se pide, salvo `pertenece?`, **devuelve** un conjunto, y
un conjunto es un procedimiento de un argumento. Por eso cada definición termina en una `lambda` que
recibe el valor por el que se pregunta y arma la respuesta:

- `vacio` responde `#f` sin mirar el valor, y `universal`, `#t`.
- `pertenece?` no arma nada: pregunta. Es aplicar el conjunto al valor, `(c x)`.
- `agregado` responde `#t` si el valor es `x`, y si no, lo que responda `c`.
- `union`, `interseccion` y `complemento` les pasan la pregunta a los conjuntos que reciben y juntan
  las respuestas con `or`, `and` y `not`.
- `diferencia` es estar en `a` y no estar en `b`.

::: solucion 5-7-05
:::

**Con las piezas de la sección.** La versión directa tiene tres formas que la sección ya nombró:

- `(lambda (x) #f)` no mira su argumento: es `(constante #f)`, y el universal, `(constante #t)`.
- El `if` de `agregado` es una construcción condicional. La prueba es «¿es `x`?», que da
  `(igual-a x)`; si se cumple, la respuesta es `#t` para ese valor, `(constante #t)`; si no, la
  pregunta pasa a `c`, que ya es una función del valor: `(condicional (igual-a x) (constante #t) c)`.
- La diferencia es la intersección de `a` con el complemento de `b`, y las dos ya están escritas.

Una versión intermedia que falla: con `(constante x)` en lugar de `(constante #t)`, el valor agregado
«pertenece», pero la respuesta no es un booleano:

```scheme sin-ejecutar
(define (agregado x c)
  (condicional (igual-a x) (constante x) c))

(pertenece? 7 (agregado 7 even?))   ; da 7, no #t
```

Un `if` lo tomaría como verdadero, porque todo lo que no es `#f` lo es, pero la prueba «agregado a un
conjunto infinito» espera `(#t #t #f)` y recibe `(#t 7 #f)`. Con las ramas en el orden equivocado,
`(condicional (igual-a x) c (constante #t))`, el error es peor: el conjunto le pregunta a `c` solo por
`x` y dice que sí a todo lo demás.

::: solucion 5-7-05 con-piezas
:::

**¿Por qué no `(elevada and)`?** La unión y la intersección parecen la operación `or` o `and`
elevada al nivel de las funciones, como la suma de funciones del ejemplo
[5-7-constante-e-identidad](./seccion-5-7.md) con `(elevada +)`. Pero `and` y `or` no son
procedimientos sino formas especiales (sección 1.4): no se pueden pasar como argumento, y
`(elevada and)` es un error. Por eso la `lambda` se escribe a mano, o se usa una de un argumento que
llame a `and`.

**Cada definición cumple su ley.** MacLennan da para cada operación la ley que la define: estar en la
intersección es estar en los dos, estar en la unión es estar en alguno, y así. Que la definición la
cumple se comprueba por sustitución, como en la sección 2.6. Para la intersección:

$$x \in S \cap T \iff x \in S \wedge x \in T$$

```scheme sin-ejecutar
(pertenece? x (interseccion s t))
= ((interseccion s t) x)                     ; pertenece?
= ((lambda (y) (and (s y) (t y))) x)         ; interseccion
= (and (s x) (t x))                          ; se aplica la lambda
= (and (pertenece? x s) (pertenece? x t))    ; pertenece?, al revés
```

Las demás siguen el mismo camino, de a un paso por definición:

| Ley | Por sustitución |
|---|---|
| $x \notin \emptyset$ | `(pertenece? x vacio)` = `((lambda (y) #f) x)` = `#f` |
| $x \in U$ | `(pertenece? x universal)` = `#t` |
| $x \in S \cup T \iff x \in S \vee x \in T$ | `(or (s x) (t x))` |
| $x \in \overline{S} \iff x \notin S$ | `(not (s x))` |
| $x \in S \setminus T \iff x \in S \wedge x \notin T$ | `(and (s x) (not (t x)))` |
| $y \in S \cup \{x\} \iff y = x \vee y \in S$ | `(if (equal? y x) #t (s y))` |

La única condición es que el conjunto responda con un booleano, como `even?` o
`conjunto-de-lista`: con `member` sin el `if`, la respuesta sería una lista, y `(not ...)` y las
pruebas la verían distinta de `#t`.

**Otra manera: todo desde dos operaciones.** El prototipo de MacLennan escribe solo la intersección y
el complemento mirando el valor. Lo demás sale de ellas: el universal es el complemento del vacío, la
diferencia es la intersección con un complemento, y la unión sale de una ley de De Morgan: estar en
`a` o en `b` es **no** estar en los dos complementos a la vez. Agregar `x`, en esta versión, es unir el
conjunto de un solo elemento, `(conjunto-de-lista (list x))`.

::: solucion 5-7-05 de-morgan
:::

**Qué se puede calcular.** La tabla separa dos clases de tareas:

- **Las que se pueden** arman un predicado nuevo o le hacen al conjunto una cantidad finita de
  preguntas: pertenencia, agregar, unir, complementar, o preguntar por cada candidato de una lista.
- **Las que no** necesitan las respuestas para **todos** los valores: listar, contar, saber si es
  vacío, si dos conjuntos son iguales o si uno está incluido en otro. El conjunto no dice para qué
  valores da `#t`; solo responde cuando se le pregunta, y los valores posibles son infinitos.

MacLennan lo explica con dos palabras de la lógica. La **extensión** de un conjunto son sus elementos;
su **intensión**, la descripción que lo define. Una lista finita da la extensión: se puede recorrer y
comparar. Un predicado da la intensión: `(lambda (n) (= (remainder n 2) 0))` y `even?` son dos
descripciones distintas del mismo conjunto, y para saber que son iguales habría que probarlas en todos
los enteros. Que ningún programa puede decidir en general si dos programas calculan lo mismo es un
resultado de la teoría de la computación (el teorema de Rice). El ejercicio 5-7-18 muestra una familia
de conjuntos infinitos en la que la igualdad sí se puede calcular, porque se guarda una lista.

**Ambigüedades del enunciado.** Un conjunto como `even?` tiene un **dominio**: preguntarle por un
símbolo es un error, no un `#f`, y las dos pruebas con `probar-error` lo muestran. Por eso
`(pertenece? 'sol (union universal even?))` da `#t`, porque `or` no llega a preguntarle a `even?`, y
`(pertenece? 'sol (union even? universal))` da un error. El enunciado no fija qué pasa fuera del
dominio; las pruebas preguntan solo dentro de él, salvo esas dos.

**Lo que Verificar no ve.** Verificar no ve si la solución se escribió sin mirar el ejemplo ni si
usa `constante` y `condicional`: las pruebas comparan las respuestas de los conjuntos.

**Referencias.** El ejemplo [5-7-conjuntos-como-predicados](./seccion-5-7.md) escribe las mismas
operaciones. La sección 3.8 representó los conjuntos finitos con listas, con los mismos nombres
`pertenece?`, `agregado`, `union`, `interseccion` y `diferencia`: es la misma interfaz con otra
representación, como en la sección 4.1. `complemento` es el del ejercicio 5-5-08. El ejercicio 5-7-06
agrega el producto cartesiano, y el 5-7-15 pregunta si un conjunto se pertenece a sí mismo.

## Ejercicio 5-7-06 — Producto cartesiano y conjuntos por comprensión {#ejercicio-5-7-06}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(pertenece? '(3 . sol) (conjunto-de-pares odd? (conjunto-de-lista '(sol luna))))` | `#t`: 3 es impar y `sol` está en la lista |
| `(pertenece? '(4 . sol) (conjunto-de-pares odd? (conjunto-de-lista '(sol luna))))` | `#f`: 4 no es impar |
| `(pertenece? '(3 . 2) (conjunto-de-pares even? odd?))` | `#f`: el orden importa |
| `(pertenece? 4 con-seno-negativo)` | `#t`: el seno de 4 es $-0{,}757\ldots$ |
| `(pertenece? 3 con-seno-negativo)` | `#f`: el seno de 3 es $0{,}141\ldots$ |
| `(pertenece? 2000 bisiestos)` | `#t`: divisible por 400 |
| `(pertenece? 1900 bisiestos)` | `#f`: divisible por 100 y no por 400 |

**A. El producto.** Un elemento del producto es un par, y la pregunta se reparte entre sus dos
mitades: el `car` se le pregunta a `a`, y el `cdr`, a `b`. Como todo conjunto, el resultado es una
`lambda` que recibe lo que se pregunta, aquí un par:

$$(x, y) \in A \times B \iff x \in A \wedge y \in B$$

La versión intermedia que falla le pregunta a cada conjunto por el par entero:

```scheme sin-ejecutar
(define (conjunto-de-pares a b)
  (lambda (par) (and (a par) (b par))))
```

Con `(conjunto-de-pares even? odd?)`, la pregunta por `(2 . 3)` llama a `(even? '(2 . 3))`, y eso es
un error: `a` es un conjunto de números, no de pares. Cada conjunto recibe la parte que le toca.

**B. Por comprensión.** $\{x \mid \sin x < 0\}$ se lee «los $x$ tales que $\sin x < 0$», y la
condición es justo lo que el predicado tiene que responder: el cuerpo de la `lambda`. El seno da un
número inexacto, pero la respuesta es un booleano, que se compara sin margen. Las pruebas usan dos
racionales que se acercan a $\pi$ desde arriba, $22/7$ y $355/113$: los dos pasan apenas a $\pi$, y
por eso su seno es negativo, aunque el de 3 no lo es.

**C. Una fábrica de conjuntos.** `divisibles-por` recibe `n` y devuelve un conjunto, como las
fábricas de la sección 5.3: la `lambda` recuerda su `n`, y por eso la prueba que guarda
`(divisibles-por 3)` y `(divisibles-por 7)` a la vez ve que cada una conserva el suyo. La regla de
los bisiestos se escribe como en el ejercicio 2-5-05, con `or`, `and` y `not`, dentro de la
`lambda`.

::: solucion 5-7-06
:::

**Con las operaciones de conjuntos.** Las tres definiciones de la solución miran el valor. Se pueden
escribir sin `lambda`, armadas con los conjuntos que ya hay:

- **El producto** es una intersección. `(componer a car)` es el conjunto de los pares cuyo `car` está
  en `a`, con cualquier `cdr`; `(componer b cdr)`, el de los pares cuyo `cdr` está en `b`. Un par
  está en el producto si está en los dos.
- **El seno negativo** es `negative?` después de `sin`: `(componer negative? sin)`.
- **Los bisiestos** salen de la regla leída como conjuntos. «Divisible por 4 y no por 100» es la
  diferencia de dos divisibles, y «además los divisibles por 400» es una unión:

```scheme sin-ejecutar
(union (diferencia (divisibles-por 4) (divisibles-por 100))
       (divisibles-por 400))
```

Para 1900, la diferencia da `#f`, porque es divisible por 100, y la unión pregunta entonces si es
divisible por 400: `#f`. Para 2000, la diferencia también da `#f`, pero el segundo conjunto de la
unión dice que sí.

::: solucion 5-7-06 con-operaciones
:::

**Ambigüedades del enunciado.** Los elementos del producto son pares con punto, `(x . y)`, y no
listas `(x y)` como en el ejercicio 3-6-20. Preguntar por algo que no es un par, como
`(pertenece? 5 (conjunto-de-pares even? odd?))`, es un error de `car`, igual que preguntarle a
`even?` por un símbolo: el conjunto tiene un dominio, el de los pares. Las pruebas no preguntan
fuera de él, salvo por el seno de un símbolo, que es un error en las dos versiones.

**Lo que Verificar no ve.** Si se usaron las operaciones de conjuntos o una `lambda`: las pruebas
comparan las respuestas.

**Referencias.** El ejercicio 3-6-20 escribió `producto-cartesiano` y el 3-8-23,
`producto-de-conjuntos`, los dos con listas: el resultado se puede recorrer, pero solo si las dos
listas son finitas. Aquí el producto de dos conjuntos infinitos, como `positive?` y `negative?`, es
otro conjunto infinito, que no se puede listar pero sí preguntar. La solución del ejercicio 5-2-19
anunció este producto. La comprensión de listas de Haskell del ejercicio 5-4-19 necesita una lista
de donde sacar los candidatos; la comprensión de conjuntos solo necesita la condición.

## Ejercicio 5-7-07 — Figuras como predicados {#ejercicio-5-7-07}

**Las figuras, punto por punto.** Cada fila es una cuenta. Para la rueda se suman los cuadrados de
las coordenadas y se compara con $2^2 = 4$; para la tabla se mira si $x$ está entre 1 y 7, y si $y$
está entre $-1$ y 1; para el carro basta con una de las dos; para la arandela, la suma de cuadrados
tiene que pasar de $1^2 = 1$ y no pasar de 4. Los bordes son parte de las figuras, porque `circulo` y
`rectangulo` comparan con `<=`. La tabla, con cada cuenta, está debajo del código de la solución.

Hay dos filas que conviene mirar de nuevo. $(3/2, 3/2)$ no está en la rueda aunque cada coordenada
sea menor que el radio: el círculo no es el cuadrado que lo rodea. Y $(1, 0)$ no está en la arandela
aunque esté en la rueda: está en el borde del agujero, y el agujero también incluye su borde, así que
la diferencia lo quita.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(distancia (crea-punto 0 0) (crea-punto 3.0 4))` | `5.0`: $\sqrt{9 + 16}$ |
| `(distancia (crea-punto 0 0) (crea-punto 1 2))` | `2.23606797749979`: $\sqrt{1 + 4} = \sqrt 5$ |
| `(distancia (crea-punto 5.5 -3) (crea-punto 5.5 -3))` | `0.0`: un punto está a distancia cero de sí mismo |
| `((circulo-con-distancia (crea-punto 1 0) 5) (crea-punto 4 4))` | `#t`: la distancia es $\sqrt{9 + 16} = 5$, que no pasa del radio |
| `((circulo-con-distancia (crea-punto 1 0) 5) (crea-punto 7 0))` | `#f`: la distancia es 6 |

**A. La distancia.** Es Pitágoras: las diferencias de las coordenadas son los catetos, y la distancia
es la hipotenusa. Como en el ejercicio 1-5-03, pero con la barrera de puntos de la sección 4.1: la
distancia se escribe con `punto-x` y `punto-y`, sin mirar cómo está hecho un punto. Un punto que no
pasó por `crea-punto`, como `'(3 4)`, da un error, porque `punto-y` pide el tercer elemento de la
lista.

`sqrt` de un número exacto cuya raíz también es exacta, como `(sqrt 25)`, da `5.0` en el navegador y
`5` en Racket: el informe R5RS recomienda el resultado exacto, pero no lo exige (6.2.5). Por eso las
pruebas de `distancia` usan `probar-aprox`, que acepta los dos.

**B. El círculo con la distancia.** Un círculo es un conjunto de puntos, y como todo conjunto en esta
sección, es un predicado: una `lambda` que recibe el punto y responde. Lo que responde se lee en la
definición: el punto está en el círculo si su distancia al centro no pasa del radio.

La versión intermedia que falla compara con `<`:

```scheme sin-ejecutar
(define (circulo-con-distancia centro radio)
  (lambda (p)
    (< (distancia p centro) radio)))
```

Da lo mismo que `circulo` adentro y afuera, pero no en el borde: para `(crea-punto 4 4)` y el círculo
de centro $(1, 0)$ y radio 5, la distancia es 5, y `(< 5.0 5)` es `#f`. `circulo` compara con `<=`, y
la prueba que compara las dos respuestas lo nota.

**¿Por qué el ejemplo no usa la raíz?** Comparar las distancias o comparar sus cuadrados da lo mismo,
porque las dos son positivas. Pero la suma de los cuadrados de coordenadas exactas es exacta, y la
comparación no tiene redondeo; la raíz, en cambio, suele dar un inexacto, y un punto justo en el
borde podría quedar de un lado o del otro por el último decimal. Con los datos de las pruebas no
pasa, y por eso `circulo-con-distancia` responde lo mismo que `circulo`.

::: solucion 5-7-07
:::

**Con `componer`.** La pregunta del círculo son dos pasos: primero, la distancia del punto al
centro; después, si esa distancia no pasa del radio. Son dos funciones de un argumento, y el
círculo es su composición, como en la sección 5.5. La distancia nombra las diferencias una vez con
`let`, en lugar de calcularlas dos veces cada una.

::: solucion 5-7-07 con-let
:::

**Lo que Verificar no ve.** Si `circulo-con-distancia` usa `distancia`: las pruebas comparan sus
respuestas con las de `circulo`, que no la usa.

**Referencias.** El ejemplo [5-7-conjuntos-como-predicados](./seccion-5-7.md) define las figuras y
sus combinaciones. La distancia es la del ejercicio 1-5-03, y la barrera de puntos, la de la
sección 4.1. `componer` es el de la sección 5.5.

## Ejercicio 5-7-08 — Usar las secuencias {#ejercicio-5-7-08}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(lista-de-secuencia (secuencia-entre 3 7))` | `(3 4 5 6 7)` |
| `(lista-de-secuencia (secuencia-entre 5 4))` | `()` |
| `(lista-de-secuencia (secuencia-de-lista '(sol mar)))` | `(sol mar)` |
| `(secuencia-vacia? sin-elementos)` | `#t` |
| `(secuencia-elemento (secuencia-de-lista '(e f g)) 0)` | `e` |
| `(secuencia-elemento (secuencia-de-lista '(e f g)) 3)` | `fuera-de-rango` |

**A. De secuencia a lista.** Una secuencia, mirada por su interfaz, tiene dos casos, como una lista:
vacía, o un primero y un resto. La receta de cuatro pasos:

1. un ejemplo: la secuencia de 3 a 7 da `(3 4 5 6 7)`;
2. su estructura: el primero es 3 y el resto es la secuencia de 4 a 7;
3. el resultado sobre el resto, confiando en la llamada recursiva: `(4 5 6 7)`;
4. cómo se combina: se pone el primero delante, con `cons`.

Es la forma de `suma-de-secuencia` del ejemplo, con `'()` en lugar de 0 y `cons` en lugar de `+`.

**Una versión que falla.** Con un mensaje mal escrito en el caso base, la secuencia no protesta:

```scheme sin-ejecutar
(define (lista-de-secuencia s)
  (if (s 'vacia)                        ; falta el signo de pregunta
      '()
      (cons (s 'primero) (lista-de-secuencia (s 'resto)))))
```

`(s 'vacia)` cae en el `else` del `case` y devuelve el símbolo `mensaje-desconocido`. Para `if`,
todo lo que no es `#f` es verdadero, así que la función da `()` con cualquier secuencia. Usar los
selectores de la interfaz evita el problema: el nombre del mensaje se escribe una sola vez, en
`secuencia-vacia?`.

**B. La secuencia vacía.** `(secuencia-de-lista '())` es una secuencia que responde `#t` a `vacia?`
y 0 a `largo`. *Concrete Abstractions* la entrega a través de un procedimiento sin argumentos, pero
un procedimiento así, sin estado ni efectos, devuelve siempre lo mismo: se le da nombre al valor.
`sin-elementos` sigue siendo un procedimiento, porque toda secuencia lo es, pero de un argumento, el
mensaje.

**C. El acceso por índice.** Los mensajes de la sección dependen solo de la secuencia: `primero`
tiene una única respuesta. El elemento i depende además de `i`, y el `case` recibe un solo
argumento, el mensaje. Por eso la respuesta a `elemento` es una función que todavía espera el
índice, como las fábricas de la sección 5.3:

```scheme sin-ejecutar
(secuencia-elemento (secuencia-de-lista '(e f g)) 2)
((lambda (i) (if (and (<= 0 i) (< i 3)) (list-ref '(e f g) i) 'fuera-de-rango)) 2)
(list-ref '(e f g) 2)
g
```

(la traza escribe `3` donde la función calcula `(length l)`). La ecuación que une constructor y
selector es `(secuencia-elemento (secuencia-de-lista l) i)` = `(list-ref l i)`, para todo `i` desde
0 hasta el largo menos uno; fuera de ese rango, `fuera-de-rango`. Como `resto` construye otra
secuencia con `secuencia-de-lista`, el resto también entiende el mensaje nuevo.

`secuencia-entre` no lo entiende: `((secuencia-entre 3 6) 'elemento)` da `mensaje-desconocido`, y
`(secuencia-elemento (secuencia-entre 3 6) 1)` termina en un error, porque intenta aplicar ese
símbolo a 1. El ejercicio 5-7-16 agrega `elemento` a cada constructor.

::: solucion 5-7-08
:::

**Lo que Verificar no ve.** Que `lista-de-secuencia` use solo los tres selectores. Una prueba pasa
una secuencia hecha a mano que no sabe su largo (responde `mensaje-desconocido` a `largo`), así que
una solución que cuente con `secuencia-largo` falla; pero una que escriba `(s 'primero)` en lugar de
`(secuencia-primero s)` pasa todas las pruebas.

**Otras soluciones.** `lista-de-secuencia` con un proceso iterativo, como en la sección 3.7: los
elementos se juntan al revés y al final se da vuelta la lista. En la misma alternativa, `elemento`
no mide la lista con `length` antes de buscar: la recorre una sola vez, bajando el índice, y si la
lista se acaba primero, el índice estaba fuera de rango.

::: solucion 5-7-08 con-acumulador
:::

**Referencias.** Las secuencias y su interfaz son las del ejemplo 5-7-secuencias-por-mensajes; la
regla de usar solo selectores, la de los registros de la sección 4.1. El ejercicio 5-7-16 sigue con
secuencias aritméticas, un largo que no se recalcula y secuencias armadas con otras.

## Ejercicio 5-7-09 — La tabla de frecuencias por acumulación {#ejercicio-5-7-09}

**Ejemplos primero.** Con los candidatos `(ruiz paz sosa)`:

| Llamada | Valor |
|---|---|
| `(conteo-en-cero '(ruiz paz sosa))` | `((ruiz . 0) (paz . 0) (sosa . 0))` |
| `(conteo-con-voto 'paz '((ruiz . 0) (paz . 0) (sosa . 0)))` | `((ruiz . 0) (paz . 1) (sosa . 0))` |
| `(conteo-con-voto 'blanco '((ruiz . 1) (paz . 1) (sosa . 0)))` | `((ruiz . 1) (paz . 1) (sosa . 0))` |
| `(conteo-de-votos '(ruiz paz sosa) '())` | `((ruiz . 0) (paz . 0) (sosa . 0))` |

Una boleta cambia un solo par del conteo, el de su candidato; el escrutinio entero es leer las
boletas una tras otra, desde el conteo en cero.

**A. El paso, primero con `if`.** `conteo-con-voto` transforma cada par del conteo, así que es un
`map`. La función que recibe cada par tiene dos casos: si el par es el de la boleta, se arma uno
nuevo con un voto más; si no, el par queda como está.

```scheme sin-ejecutar
(define (conteo-con-voto boleta conteo)
  (map (lambda (par)
         (if (equal? (car par) boleta)
             (cons (car par) (+ (cdr par) 1))
             par))
       conteo))
```

**Ahora con `condicional`.** La `lambda` de arriba es exactamente la forma que `condicional` lleva al
nivel de las funciones: `(lambda (x) (if (p x) (f x) (g x)))`. Cada parte del `if` pasa a ser una
función del par:

| Lugar en `condicional` | Qué va | Pieza |
|---|---|---|
| la pregunta `p` | ¿es el par de esta boleta? | `(lambda (par) (equal? (car par) boleta))` |
| la función `f` | el par con un voto más | `(lambda (par) (cons (car par) (+ (cdr par) 1)))` |
| la otra rama `g` | el par sin cambios | `identidad` |

La rama del «no» devuelve su argumento tal como llegó: es la `identidad`, y no hace falta escribir
`(lambda (par) par)`.

**Una versión que falla.** Con `(constante 0)` en el tercer hueco, «los demás quedan en cero» en
lugar de «los demás quedan como están»: cada boleta borra los votos de los otros candidatos, y
`(conteo-con-voto 'paz '((ruiz . 2) (paz . 1)))` da `(0 (paz . 2))`, ni siquiera una lista de pares.
`constante` sirve cuando el resultado no depende del argumento; aquí depende, y lo que hace falta es
la `identidad`. Con `f` y `g` en el orden equivocado, el voto se suma a todos los candidatos menos al
votado.

**El plegado y su valor de partida.** La `lambda` que ya está escrita, `(lambda (conteo boleta) …)`,
recibe **lo acumulado primero** y el elemento después: es la forma de `plegar-izquierda` (sección
5.6). El valor de partida es el conteo antes de la primera boleta: `(conteo-en-cero candidatos)`.
Con `'()` como valor de partida, cada `map` recorre una lista vacía, y el resultado es `()`. Con
`plegar-derecha` en el primer hueco, la `lambda` recibiría una boleta en el lugar del conteo, y
`(map … 'paz)` daría error.

::: solucion 5-7-09
:::

**B. La boleta en blanco.** `(conteo-con-voto 'blanco conteo)` pregunta a cada par si es el de
`blanco`. Ninguno lo es, así que todos van por la rama de la `identidad` y el conteo sale igual que
entró. Una pregunta aparte («¿la boleta es de un candidato?») no agregaría nada: la condición del
`map` ya la hace, par por par. Lo mismo pasa en la tabla de frecuencias del ejemplo: en
`(frecuencias '(sol mar luna) '(el sol y el mar …))`, las palabras `el` e `y` no suman nada.

**C. Las vocales.** `(conteo-de-votos (string->list "aeiou") (string->list "murcielago"))` da
`((#\a . 1) (#\e . 1) (#\i . 1) (#\o . 1) (#\u . 1))`: las letras que no son vocales son votos en
blanco. Por eso la pregunta compara con `equal?` y no con `eq?`, como el ejemplo de la sección, que
solo tenía símbolos: el informe R5RS no asegura que `eq?` reconozca dos caracteres iguales ni dos
números iguales (sección 6.1), y `equal?` sí.

**Por qué la acumulación da el conteo** (el razonamiento de MacLennan). Se prueba por inducción
sobre la lista de boletas que, después de leer las primeras k, el conteo tiene, para cada candidato,
cuántas veces aparece entre esas k boletas.

- Con k = 0 todavía no se leyó ninguna, y el conteo en cero dice 0 para todos, que es lo que aparece
  cada uno en una lista vacía.
- Si vale para las primeras k, al leer la boleta k + 1 `conteo-con-voto` suma uno al par de su
  candidato, que ahora aparece una vez más, y deja los demás como estaban, que no aparecieron otra
  vez. Si la boleta no es de nadie, no cambia nada y nadie apareció de nuevo. Vale para k + 1.

Cuando el plegado termina, k es la cantidad de boletas, y el conteo dice cuántas veces aparece cada
candidato en todas. La hipótesis de que los candidatos no se repiten importa: si `paz` estuviera dos
veces en la lista, tendría dos pares, y cada boleta de `paz` sumaría uno en los dos.

**Lo que Verificar no ve.** Que cada hueco sea una sola expresión y que ninguna función se llame a sí
misma: un `conteo-de-votos` recursivo también pasa las pruebas, que solo comparan valores.

**Otras soluciones.** La versión de primer orden, con el `if` dentro de la `lambda` del `map`:

::: solucion 5-7-09 con-if
:::

El conteo no depende del orden de las boletas: cada una suma uno a su candidato, y sumar es
conmutativo. Por eso también se puede plegar por la derecha, de la última boleta a la primera. La
`lambda` que pide `plegar-derecha` recibe la boleta primero y el conteo después, que es justo el orden
de los argumentos de `conteo-con-voto`: se la pasa sin envolverla.

::: solucion 5-7-09 por-la-derecha
:::

**Referencias.** La tabla de frecuencias es la del ejemplo 5-7-construccion-condicional; el ejercicio
3-9-12 suma los votos de varias actas con recursión, y los plegados son los de la sección 5.6.

## Ejercicio 5-7-10 — Reemplazos con orden superior {#ejercicio-5-7-10}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(injertada '(1 2) 'b '(a b c))` | `(a 1 2 c)` |
| `(injertada '() 'b '(a b c))` | `(a c)` |
| `(con-reemplazos-sucesivos '((x . y) (y . z)) '(x y w))` | `(z z w)` |
| `(con-reemplazos '((x . y) (y . z)) '(x y w))` | `(y z w)` |
| `(con-reemplazos '((a . b) (b . a)) '(a b c a))` | `(b a c b)` |

**A. Injertar.** La versión recursiva del ejercicio 3-5-35 tiene dos casos para el primer elemento:
si es `viejo`, se pega la lista `nueva` adelante del resto con `append`; si no, se le hace `cons`.

```scheme sin-ejecutar
(define (injertada nueva viejo l)
  (cond ((null? l) '())
        ((equal? (car l) viejo)
         (append nueva (injertada nueva viejo (cdr l))))
        (else (cons (car l) (injertada nueva viejo (cdr l))))))
```

Para que los dos casos tengan la misma forma, se escribe `(cons x r)` como `(append (list x) r)`:
ahora cada elemento aporta **una lista**, `nueva` o `(list x)`, y el resultado es todas esas listas
pegadas. Eso es `mapeo-aplanado` (sección 5.2) de una función que elige la lista de cada elemento, y
esa función es una construcción condicional:

| Lugar en `condicional` | Qué va |
|---|---|
| la pregunta | `(igual-a viejo)` |
| si es viejo | `(constante nueva)`: la misma lista, sea cual sea el elemento |
| si no | `list`: la lista de un elemento, el `[:nil]` de MacLennan |

`list` con un argumento ya es la función «x ↦ la lista de x»: no hace falta una `lambda`.

**Una versión que falla.** Con `identidad` en la tercera rama, `mapeo-aplanado` recibe un símbolo
donde esperaba una lista, y `append` da error. Con `map` en lugar de `mapeo-aplanado`, las listas no
se pegan: queda la lista de listas `((la reina) (ha) (muerto) (viva) (la reina))`. Y
`(reemplazado '(la reina) 'r l)` pone la lista entera como un solo elemento:
`((la reina) ha muerto viva (la reina))`, que tampoco es injertar.

**B. Reemplazos sucesivos.** Hacerlos «uno después del otro» es pasar la lista por un reemplazo, y
lo que sale, por el siguiente:

```scheme sin-ejecutar
(reemplazado 'z 'y (reemplazado 'y 'x '(x y w)))
; (reemplazado 'y 'x '(x y w)) es (y y w)
; (reemplazado 'z 'y '(y y w)) es (z z w)
```

La lista es lo acumulado, que empieza siendo `l`, y la tabla es la lista que se recorre, par por par,
de izquierda a derecha: un `plegar-izquierda` sobre la tabla, cuya `lambda` recibe la lista hasta ahí
y el par. Como el par es `(viejo . nuevo)` y `reemplazado` recibe el nuevo primero, el orden de los
argumentos se da vuelta: `(reemplazado (cdr par) (car par) lista)`.

**C. Cada elemento, una sola vez.** Lo que hace falta ahora no es una cadena de listas, sino una
cadena de **preguntas** para cada elemento: ¿es el viejo del primer par? Si sí, su nuevo; si no, ¿es
el del segundo?… y si no es ninguno, el elemento mismo. Escrito con un `if` para la tabla del ejemplo:

```scheme sin-ejecutar
(lambda (e)
  (if (equal? e 'x)
      'y
      (if (equal? e 'y)
          'z
          e)))
```

Cada `if` es una `condicional` cuya otra rama es el resto de la cadena, y la cadena termina en la
`identidad`:

```scheme sin-ejecutar
(condicional (igual-a 'x) (constante 'y)
             (condicional (igual-a 'y) (constante 'z)
                          identidad))
```

Es la misma cadena que `transformacion` en el ★ 5-7-01, y se arma igual: plegando la tabla por la
derecha, con la `identidad` como valor de partida. La cadena se aplica a cada elemento con un `map`,
y como cada elemento la recorre una sola vez, la `y` que puso el primer par ya no se vuelve a mirar.
El primer par que tiene un viejo es el que pregunta antes, por eso gana, como en `valor-de` del
capítulo 3.

**Cuál pide el enunciado.** Las dos maneras de leer «varios reemplazos» dan lo mismo cuando ningún
nuevo es viejo de otro par, y difieren cuando sí: con la tabla `((x . y) (y . z))`, la `x` termina en
`z` con los reemplazos sucesivos (el segundo cambia lo que puso el primero) y en `y` con
`con-reemplazos`. El `sublis` de MacLennan, hecho con un plegado de `subst`, encadena, y es lo que
pide B; el `con-reemplazos` del ejercicio 3-9-27 busca cada elemento una sola vez en la tabla, y es
lo que pide C. Las pruebas distinguen las dos con esa tabla y con un intercambio, `((a . b) (b . a))`:
encadenado, el intercambio falla, como mostraba la tabla de predicciones de 3-9-27.

**D. Dos listas paralelas.** `map` con dos listas arma la tabla de una vez:
`(map cons '(a b) '(b a))` es `((a . b) (b . a))`. Las dos funciones de D son B y C aplicadas a esa
tabla; no hace falta recorrer las dos listas a la par, como la alternativa `en-las-dos-listas` de
3-9-27.

::: solucion 5-7-10
:::

**Lo que Verificar no ve.** Que ninguna función se llame a sí misma: las versiones recursivas de 3-5-35
y 3-9-27 también pasan las pruebas, que solo comparan valores.

**Otras soluciones.** MacLennan escribe A como «`append` después de `map`»: `(apply append listas)`
pega todas las listas de una lista, que es lo que hace `mapeo-aplanado` después del `map`.

::: solucion 5-7-10 con-apply-append
:::

B también se puede hacer con `plegar-derecha`, la acumulación por la derecha que pide MacLennan, si
lo que se pliega no es la lista sino **funciones**: cada par da la función que hace su reemplazo, y el
plegado las compone desde la `identidad`, que no reemplaza nada (como `compuesta` en el ejemplo
5-7-constante-e-identidad). Para que el primer par actúe primero, su función va a la derecha en
`componer`: `(componer resto reemplazo-del-par)`. Con la composición al revés, los reemplazos se hacen
desde el último par, y `((x . y) (y . z))` da `(y z w)`.

::: solucion 5-7-10 con-funciones-compuestas
:::

**Referencias.** `reemplazado` es el del ejemplo 5-7-construccion-condicional; las versiones
recursivas son `reemplazados` (3-5-05), `injertada` (3-5-35) y `con-reemplazos` (3-9-27), que en su
solución anunció esta reescritura. La cadena de condicionales es la del ★ 5-7-01.

## Ejercicio 5-7-11 — filtrar como acumulación {#ejercicio-5-7-11}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(filtrar even? '(3 8 5 2))` | `(8 2)` |
| `(rechazados even? '(3 8 5 2))` | `(3 5)` |
| `(particion 5 '(7 2 5 9 1))` | `((2 1) 7 5 9)`, el par `((2 1) . (7 5 9))` |
| `(particion 5 '())` | `(())`, el par `(() . ())` |

**A. Primero con `if`.** La solución del ejercicio 5-6-12 escribe la cuenta que junta el elemento `x`
con lo filtrado del resto:

```scheme sin-ejecutar
(define (filtrar p l)
  (plegar-derecha (lambda (x resto)
                    (if (p x) (cons x resto) resto))
                  '()
                  l))
```

**El problema de las aridades.** El `if` de la `lambda` mira `(p x)` y elige entre `(cons x resto)` y
`resto`. Para que lo elija una `condicional`, cada rama tiene que ser una **función de x**, pero la
`lambda` del plegado recibe dos argumentos y `condicional` devuelve funciones de uno. La salida es que
`resto` ya esté fijo cuando se arma la condicional: dentro de la `lambda`, `resto` es un valor
conocido, y con él las dos ramas son funciones de un argumento:

| Lugar en `condicional` | Qué va |
|---|---|
| la pregunta | `p` |
| si cumple | `(lambda (y) (cons y resto))`: anteponer al resto |
| si no | `(constante resto)`: el resto, sea cual sea el elemento |

La condicional que sale es una función de un argumento, y se aplica enseguida a `x`:

```scheme sin-ejecutar
(lambda (x resto)
  ((condicional p (lambda (y) (cons y resto)) (constante resto)) x))
```

Se arma una condicional nueva por cada elemento, porque cada una lleva adentro el resto que le toca.
La rama del «no» es una **constante** y no la `identidad`: `(identidad x)` daría el elemento, no la
lista del resto.

**Una versión que falla.** `(condicional p (lambda (y) (cons y resto)) identidad)` devuelve, para un
elemento que no cumple, el elemento mismo: `(filtrar even? '(3 8))` da `3`, porque el último paso, con
el 3, no devuelve una lista.

**B.** `rechazados` es la misma condicional con las ramas cambiadas de lugar: el que cumple se
saltea, y el que no, se antepone. Es la otra manera de negar la pregunta, sin `complemento`
(ejercicio 5-5-08).

**C.** Lo plegado ahora es un par de listas, el de los menores y el de los mayores o iguales del
resto, y el valor de partida es `(cons '() '())`. Cada número entra adelante en una de las dos, y la
otra queda como estaba. Como las dos ramas arman el par entero, ninguna es una constante:

| Lugar en `condicional` | Qué va |
|---|---|
| la pregunta | `(lambda (z) (< z x))` |
| si es menor | `(lambda (z) (cons (cons z (car par)) (cdr par)))` |
| si no | `(lambda (z) (cons (car par) (cons z (cdr par))))` |

Por la derecha, cada número se antepone a los que estaban **después** de él en `l`, y por eso las dos
listas quedan en el orden de `l`, como en la `particion` de 5-4-01, que filtraba dos veces.

::: solucion 5-7-11
:::

**Lo que Verificar no ve.** Que haya un solo plegado y ningún `if` fuera de `condicional`: el
`filtrar` recursivo de la sección 5.4 y el de 5-6-12, con `if`, también pasan las pruebas.

**Otras soluciones.** «Anteponer al resto», `(lambda (y) (cons y resto))`, es una sección derecha de
`cons` (sección 5.3), y «menor que x», una sección derecha de `<`:

::: solucion 5-7-11 con-secciones
:::

MacLennan lo hace sin fijar el resto: la condicional no recibe el elemento sino el par `(x . resto)`,
que **ya es** la lista con x adelante. Si x cumple, el par queda como está, la `identidad`; si no, se
le saca x, con `cdr`. La pregunta mira el `car` del par: `(componer p car)`. Ahora las tres piezas son
funciones conocidas, ninguna `lambda` nueva, y la misma condicional sirve para todos los elementos:

```scheme sin-ejecutar
((condicional (componer p car) identidad cdr) (cons x resto))
```

::: solucion 5-7-11 sobre-el-par
:::

**Referencias.** `filtrar` con `if` y un plegado está en el ejercicio 5-6-12; `rechazados` y
`particion` con `filtrar`, en el 5-4-01; `seccion-derecha` es la de la sección 5.3 y `componer`, la de
la 5.5.

## Ejercicio 5-7-12 — Transformar condicionalmente {#ejercicio-5-7-12}

**Ejemplos primero.** Con el curso `((7 5 9 4) (8 3 6 10) (4 4 5 6) (2 9 7 8))`:

| Alumno | ¿Aprobó? | Nota elegida | Texto |
|---|---|---|---|
| `(7 5 9 4)` | sí | la más alta, `9` | `"aprobó"` |
| `(8 3 6 10)` | no, tiene un 3 | la más baja, `3` | `"no aprobó"` |
| `(4 4 5 6)` | sí, el 4 aprueba | `6` | `"aprobó"` |
| `(2 9 7 8)` | no | `2` | `"no aprobó"` |

**A. Primero con un `if`.** Cada elemento se decide solo, sin mirar a los demás: es un `map`, y la
función que se aplica a cada uno pregunta y elige.

```scheme sin-ejecutar
(define (transformadas-segun p f g l)
  (map (lambda (x) (if (p x) (f x) (g x))) l))
```

La `lambda` es `(condicional p f g)`, escrita a mano. Con la pieza de la sección, la definición dice
lo mismo que la de Haskell: `(map (condicional p f g) l)`. Las guardas `| p x = f x` y
`| otherwise = g x` son el `if` de la construcción condicional.

**B. La rama que no hace nada.** Los impares suman uno, y los pares «quedan como están»: la función
que deja un valor como está es `identidad`, y la guía da justamente esa pista (`id` en Haskell). Con
`(constante n)` no se puede: no hay un `n` fijo, cada par tiene que quedar como él mismo.

**C. Las funciones reciben listas.** Aquí cada elemento del curso es una **lista de notas**: `p`,
`f` y `g` reciben esa lista. `p` es aprobar con umbral 4, `(lambda (notas) (aprobo? 4 notas))`, o
una función con nombre, `aprobado-con-4?`. `f` da la más alta, `(apply max notas)`, y `g`, la más
baja, `(apply min notas)`.

**D. Ramas que no miran las notas.** El texto depende solo de si aprobó: las dos ramas son funciones
constantes, `(constante "aprobó")` y `(constante "no aprobó")`. El resultado es una lista de cadenas,
aunque el curso era una lista de listas de números: `f` y `g` pueden devolver otro tipo.

::: solucion 5-7-12
:::

**Las firmas.** Las variables de tipo cuentan qué tiene que coincidir:

- `p`, `f` y `g` reciben los elementos de `l`, de modo que las tres tienen el mismo tipo de entrada,
  `a`;
- `f` y `g` devuelven lo que va en el resultado, y por eso tienen el mismo tipo de salida, `b`, que
  puede no ser `a` (en `textos-finales`, `a` es una lista de notas y `b`, una cadena).

Con `g` igual a `identidad`, que es `a -> a`, `b` tiene que ser `a`: la función que queda,
`(lambda (p f l) (transformadas-segun p f identidad l))`, tiene la firma de `aplicada-si` de la
sección 5.3. Es la diferencia que la guía pide notar entre `a -> a` y `a -> b`.

**Una versión que falla.** `(transformadas-segun aprobado-con-4? max min curso)` da un error: `max`
recibe **una** lista y no la mira como varios números, de modo que compara una lista. Hace falta
`apply`, dentro de una `lambda`.

**Lo que Verificar no ve.** Que B, C y D usen `transformadas-segun`, y que A use `condicional`: las
pruebas comparan valores, y la versión con `if` de «Otras soluciones» también pasa.

**Otras soluciones.** La versión directa, con una `lambda` y un `if` en cada `map`:

::: solucion 5-7-12 con-lambda
:::

En `notas-elegidas`, la condicional también puede elegir **la función** `max` o `min`, con
`(constante max)` y `(constante min)`, y aplicarla después con `apply`. Y `llevados-a-pares` puede
preguntar al revés: los pares, `identidad`; los demás, el sucesor.

::: solucion 5-7-12 la-funcion-elegida
:::

**Referencias.** `condicional`, `constante` e `identidad` son las de los ejemplos de la sección 5.7;
`aprobo?`, la del ejercicio 5-4-10; `aplicada-si`, la del ejemplo 5-3-aplica-si; las firmas como
listas, las del ejercicio 5-1-17. El ★ 5-7-01 elige entre varias reglas en lugar de dos funciones.

## Ejercicio 5-7-13 — Leyes de las funciones constantes {#ejercicio-5-7-13}

**Cómo se decide una ley.** Dos funciones son iguales cuando dan lo mismo en **cada** argumento.
Para ver si una ley vale, se aplican los dos lados al mismo `x` y se sustituye. Por ejemplo, con
`(componer f (constante k))`:

```scheme sin-ejecutar
((componer f (constante k)) x)
(f ((constante k) x))
(f k)
```

El resultado no depende de `x`: es la función constante `(f k)`. Con `(componer (constante k) f)`,
en cambio, la sustitución da

```scheme sin-ejecutar
((componer (constante k) f) x)
((constante k) (f x))
k                          ; si (f x) tiene valor
```

y la última línea vale solo si `(f x)` tiene valor: Scheme evalúa el argumento `(f x)` antes de
llamar a la constante, aunque ella no lo mire. Allí donde `f` da error, el lado izquierdo da error y
`(constante k)` da `k`. Es la pregunta de MacLennan sobre los **dominios**: el lado izquierdo está
definido solo donde lo está `f`, y el derecho, en todas partes. La ley vale **a veces**.

**La función constante y el orden aplicativo.** `((constante 7) (car '()))` da error, como mostró el
ejemplo 5-7-constante-e-identidad: la función no mira su argumento, pero el argumento se calcula
antes. Por eso «`((constante 7) x)` da 7 sea cual sea la expresión `x`» vale solo a veces. En el
capítulo 6, con la evaluación perezosa, esa respuesta cambia.

::: solucion 5-7-13
:::

**Las leyes que valen siempre.** Varias son identidades de MacLennan (ejercicio 6.103), escritas con
`componer`: una constante compuesta con cualquier otra constante es la de afuera; `identidad` es el
neutro de `componer` de los dos lados; y una función aplicada después de una constante es otra
constante. Las que valen a veces fallan por una de dos razones: un dominio más chico de un lado (la
ley de `(componer (constante k) f)`), o dos valores que coinciden solo para ciertos datos
(`(componer (constante a) (constante b))` y `(constante b)`, solo cuando `a` y `b` son iguales).
`(constante k)` e `identidad` no dan lo mismo en cada `x` para ningún `k`: coinciden solo en `k`, y
por eso la respuesta es «nunca».

**Funciones elevadas.** MacLennan observa que una expresión como «el primero más uno» se puede leer de
dos maneras: como un `+` que mezcla una función (el primero) con un número, o como un `+` elevado al
nivel de las funciones que junta dos funciones, el primero y **la función constante 1**. La segunda
lectura es la de la tabla «escribir»: `((elevada +) car (constante 1))` en `x` vale `(+ (car x) 1)`. El
número 1 se eleva a la función que siempre da 1, igual que en `suma-de-funciones` del ejemplo
5-7-constante-e-identidad la suma de ninguna función es `(constante 0)`.

**Una versión que falla.** `((elevada +) car 1)` no es la función pedida: aplicada a `numeros`, da
un error, porque `elevada` aplica sus dos argumentos a `x`, y `(1 numeros)` no es una llamada
posible. Del mismo modo, `((elevada cons) 0 identidad)` falla, y hace falta `(constante 0)`.

**Lo que Verificar no ve.** Cada fila de la tabla «escribir» compara el valor: escribir `5` en la primera
da ✓, y también `(+ (car numeros) 1)`. Que la respuesta sea una función elevada aplicada a `numeros`
se revisa leyendo. En las afirmaciones, elegir al azar acierta una de cada tres: la fila vale por el
razonamiento de la sustitución.

**Referencias.** `constante` e `identidad` son las del ejemplo 5-7-constante-e-identidad; `componer`,
la de la sección 5.5; `elevada`, la del ejercicio 5-5-16. La evaluación perezosa, que cambia la ley
del orden aplicativo, llega en el capítulo 6.

## Ejercicio 5-7-14 — Valores etiquetados y su rama {#ejercicio-5-7-14}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(crea-izquierda 20)` | `(izquierda . 20)` |
| `(sin-etiqueta (crea-derecha 212))` | `212` |
| `((segun-etiqueta identidad celsius) (crea-derecha 212))` | `100` |
| `((segun-etiqueta string-length abs) (crea-izquierda "hola"))` | `4` |
| `((transformacion-por-rama - string-length) (crea-izquierda 4))` | `(izquierda . -4)` |

**A. La barrera.** Es la de las variantes etiquetadas de la sección 4.1, con la etiqueta en el `car`:
un constructor y una pregunta por variante. Hace falta **un solo** selector, porque las dos variantes
guardan el valor en el mismo lugar, el `cdr`. MacLennan lo llama V, la operación que «quita la
etiqueta»: con dos selectores, uno por variante, V tendría que elegir cuál usar mirando la etiqueta;
con esta representación, los dos son el mismo `cdr`.

**B. Primero con `if`.** La función que devuelve `segun-etiqueta` tiene dos casos, uno por etiqueta,
como el despacho con `case` de 4.1:

```scheme sin-ejecutar
(define (segun-etiqueta f g)
  (lambda (e)
    (if (izquierda? e)
        (f (sin-etiqueta e))
        (g (sin-etiqueta e)))))
```

**Ahora con `condicional`.** Es exactamente la forma de `condicional`: la pregunta es `izquierda?`, y
cada rama es una función del valor etiquetado `e`. La rama de la izquierda hace dos cosas, primero
quita la etiqueta y después aplica `f`: es la composición `(componer f sin-etiqueta)` (sección 5.5).

| Lugar en `condicional` | Qué va |
|---|---|
| la pregunta | `izquierda?` |
| si es de la izquierda | `(componer f sin-etiqueta)` |
| si es de la derecha | `(componer g sin-etiqueta)` |

Es la «alternación» $f \mid g$ de MacLennan, $\mathit{cond}(\mathit{1st?}, f \circ
\mathit{1st}^{-1}, g \circ \mathit{2nd}^{-1})$, con `izquierda?` en lugar de $\mathit{1st?}$ y
`sin-etiqueta` en lugar de las dos inversas; en Haskell, la función `either` del tipo `Either a b`.
`segun-etiqueta` es una fábrica: devuelve una función, y las pruebas la aplican, con varios pares de
funciones y con dos fabricadas a la vez.

**Una versión que falla.** `(componer (condicional izquierda? f g) sin-etiqueta)` quita la etiqueta
**antes** de preguntarla: `izquierda?` recibe el valor solo, `20`, y `(car 20)` da error. La
pregunta tiene que mirar el valor etiquetado entero; la etiqueta se quita después, dentro de cada
rama. Es la misma trampa que señala MacLennan para $(F \mid G) \circ P$: el resultado de la pregunta
pierde el valor que se quería transformar.

**Las dos identidades.** `(segun-etiqueta identidad identidad)` le aplica la identidad al valor, sea
cual sea su etiqueta: es `sin-etiqueta` (la igualdad $V = I \mid I$ de MacLennan, ejercicio 6.116).
Una de las pruebas lo comprueba.

**C. Conservar la etiqueta.** La rama de la izquierda tiene que volver a poner su etiqueta al
resultado de `f`: es `(componer crea-izquierda f)`, y la de la derecha, `(componer crea-derecha g)`.
Con esas dos funciones, `segun-etiqueta` hace el resto. Es la «suma» $f + g$ de MacLennan, que lleva
un valor de la suma de los dominios a la suma de las imágenes, escrita como
$(\mathit{1st} \circ f) \mid (\mathit{2nd} \circ g)$. Como cada rama conserva su etiqueta, `f` y `g`
pueden dar valores de tipos distintos: `-` da un número y `string-length` también, pero
`symbol->string` daría una cadena, y el resultado sigue diciendo de qué rama vino.

::: solucion 5-7-14
:::

**`condicional` a partir de los valores etiquetados** (MacLennan, ejercicio 6.129). Un booleano es
también un valor de dos variantes, `#t` o `#f`. MacLennan define el «condicional con prueba previa»
$p \to Q$: primero **etiqueta** x según la respuesta de p, a la izquierda si es verdadera y a la
derecha si no, y después le pasa el valor etiquetado a Q. Con $Q = f \mid g$ sale la construcción
condicional:

$$\mathit{cond}(p, f, g) = p \to f \mid g$$

En Scheme, etiquetar x según p es `(condicional p crea-izquierda crea-derecha)`, y la igualdad dice:

```scheme sin-ejecutar
(condicional p f g)
; es la misma función que
(componer (segun-etiqueta f g)
          (condicional p crea-izquierda crea-derecha))
```

Por sustitución, para un x que cumple p: la condicional de adentro da `(crea-izquierda x)`, que es
`(izquierda . x)`; `segun-etiqueta` pregunta `izquierda?`, que da `#t`, y aplica
`(componer f sin-etiqueta)`, que da `(f x)`. Es lo mismo que da `(condicional p f g)` con ese x. Para
un x que no cumple p, el mismo camino por la derecha da `(g x)`. Las dos funciones dan lo mismo para
todo x: son iguales. No sirve como definición de `condicional`, porque la usa adentro, pero muestra que
elegir entre dos funciones según una pregunta y elegir según una etiqueta son la misma idea.

**Lo que Verificar no ve.** Que `segun-etiqueta` no tenga `if`: la versión con `if` pasa las mismas
pruebas.

**Otras soluciones.** La versión de primer orden de las dos funciones, con el `if` dentro de una
`lambda`:

::: solucion 5-7-14 con-if
:::

`transformacion-por-rama` también se escribe directamente con `condicional`, como la escribe
MacLennan: en cada rama, quitar la etiqueta, aplicar la función y volver a ponerla.

::: solucion 5-7-14 sin-segun-etiqueta
:::

**Referencias.** Las variantes etiquetadas y el despacho con `case` son los de la sección 4.1, cuyo
capítulo anunció estos valores; `componer` es la de la sección 5.5, y `condicional`, la del ejemplo
5-7-construccion-condicional. En Haskell, `Either a b` tiene los constructores `Left` y `Right`, y la
función `either f g` es `segun-etiqueta`.

## Ejercicio 5-7-15 — El conjunto de los conjuntos que no se contienen {#ejercicio-5-7-15}

**A. Preguntar es aplicar.** Todas las filas se resuelven igual: `(pertenece? x c)` es `(c x)`, y
después se sigue la definición de `c`. Con `no-se-contienen`, preguntar por `x` es preguntar
`(x x)` y negar la respuesta; con `se-contienen`, lo mismo sin negar. Por eso un conjunto que se le
pasa a estos dos tiene que poder recibirse a sí mismo: `even?` y `contienen-al-dos` no pueden, y la
pregunta da un error. `universal` y `vacio`, en cambio, responden sin mirar lo que reciben, y con
ellos todo termina, aunque lo que se pregunte sea `no-se-contienen`.

**La paradoja.** La pregunta interesante es si `no-se-contienen` se contiene. Paso a paso, por
sustitución, como en la sección 2.6:

```scheme sin-ejecutar
(pertenece? no-se-contienen no-se-contienen)
(no-se-contienen no-se-contienen)
(not (pertenece? no-se-contienen no-se-contienen))
(not (no-se-contienen no-se-contienen))
(not (not (pertenece? no-se-contienen no-se-contienen)))
(not (not (not (pertenece? no-se-contienen no-se-contienen))))
...
```

En la tercera línea vuelve a aparecer la pregunta del principio, ahora dentro de un `not` que espera
su respuesta. Para responderla hace falta la respuesta de la pregunta misma, y la cuenta no tiene de
dónde sacarla: cada vuelta agrega otro `not` pendiente.

Bertrand Russell hizo esta pregunta en 1901 sobre la teoría de conjuntos de su época, en la que
cualquier propiedad definía un conjunto. Si el conjunto $R$ de los conjuntos que no se contienen
estuviera en $R$, cumpliría la propiedad de los elementos de $R$, y entonces no se contendría; si no
estuviera, cumpliría esa propiedad, y entonces estaría. Las dos respuestas se contradicen. Con
conjuntos que son programas no hay contradicción, porque la pregunta no da ninguna de las dos
respuestas: el cálculo no termina. La contradicción venía de suponer que la pregunta tenía un valor
de verdad. El capítulo 6 escribe ese «no hay valor» como $\bot$: $R \in R \Rightarrow \bot$.

**La pareja.** `se-contienen` no tiene contradicción: si se contuviera, cumpliría su propiedad, y si
no, tampoco la cumpliría; cualquiera de las dos respuestas sería coherente. Pero el programa no elige
ninguna:

```scheme sin-ejecutar
(pertenece? se-contienen se-contienen)
(se-contienen se-contienen)
(pertenece? se-contienen se-contienen)
(se-contienen se-contienen)
...
```

La pregunta se reescribe como ella misma, sin nada alrededor.

**C. Crecer o no crecer.** Las dos trazas no terminan, pero no se parecen. En la de
`no-se-contienen`, la llamada a `pertenece?` está dentro de un `not`, que tiene que esperar su
resultado: no es una llamada de cola (sección 3.7), y cada vuelta guarda un `not` más. En la de
`se-contienen`, la llamada a `pertenece?` es lo último que se hace: es una llamada de cola, y la
expresión vuelve a ser la misma, del mismo tamaño, para siempre. En el navegador se cortan las dos,
pero no por lo mismo: la que crece puede agotar la memoria antes, y la otra solo se corta por tiempo,
a los pocos segundos.

Las mezclas se leen igual, mirando qué queda pendiente. `(pertenece? no-se-contienen se-contienen)`
es `(se-contienen no-se-contienen)`, que llama, en cola, a `(pertenece? no-se-contienen
no-se-contienen)`: crece. `(pertenece? se-contienen no-se-contienen)` deja un solo `not` pendiente y
sigue con la pregunta de `se-contienen`, que no crece.

**B. Extensión e intensión.** Un predicado es una descripción: dice qué propiedad tienen los
elementos. Esa descripción es la **intensión** del conjunto; los elementos mismos, sin importar cómo
se describan, son su **extensión**. «El autor del *Quijote*» y «el autor de las *Novelas
ejemplares*» son dos descripciones distintas de la misma persona. En la tabla, cada fila tiene dos
intensiones, y la pregunta es por la extensión: se responde con un poco de álgebra, para todos los
enteros a la vez, y no probando valores. La fila de $n \cdot n > n$ muestra por qué: con 2, 3 y 10
coincide con «mayor que 1», y solo un negativo, como $-1$, muestra la diferencia.

Un programa puede comparar intensiones, porque son textos, pero no extensiones: para eso tendría que
preguntarles a los dos predicados por todos los valores. Es la fila «Saber si dos conjuntos tienen
los mismos elementos» del ejercicio 5-7-05.

::: solucion 5-7-15
:::

**El tipo de `no-se-contienen`.** En un lenguaje con tipos, `no-se-contienen` recibe un conjunto del
mismo tipo que ella misma: un tipo $T$ tal que $T$ es el tipo de los predicados sobre $T$. Haskell no
lo acepta (lo dice el recuadro de la sección), y Russell salió de su paradoja con una teoría de
tipos que prohíbe algo así. Scheme no revisa tipos antes de correr, y por eso la definición se acepta
y la pregunta corre. Un procedimiento que se aplica a sí mismo vuelve en la sección 6.7, donde da
recursión sin nombres.

**Referencias.** La sección 5.7 cuenta la paradoja al final de los conjuntos como predicados, y el
ejercicio 5-7-05 pregunta qué se puede calcular con ellos. El ejercicio 1-5-34 tenía otro
procedimiento que se recibe a sí mismo, `(doble-con doble-con doble-con)`, que tampoco termina. La
recursión de cola es la de la sección 3.7, y $\bot$ y el orden de evaluación, los de la
sección 6.1.

## Ejercicio 5-7-16 — Secuencias aritméticas y largo en tiempo constante {#ejercicio-5-7-16}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(lista-de-secuencia (secuencia-aritmetica 5 6 -1))` | `(6 5 4 3 2)` |
| `(secuencia-elemento (secuencia-aritmetica 5 10 3) 4)` | `22` |
| `(lista-de-secuencia (secuencia-desde-hasta 5 1))` | `(5 4 3 2 1)` |
| `(lista-de-secuencia (secuencia-con-extremos 0 1 4))` | `(0 1/3 2/3 1)` |
| `(secuencia-largo (secuencia-de-lista-de-largo '(a b c) 7))` | `7` |
| `(lista-de-secuencia (secuencia-cons 'a (secuencia-aritmetica 3 1 1)))` | `(a 1 2 3)` |

**A. Tres números alcanzan.** Como `secuencia-entre`, una secuencia aritmética no guarda sus
elementos: guarda el largo, el inicio y el incremento, y calcula cada respuesta. Las ecuaciones que
la definen, para un largo `n` mayor que 0:

- `(secuencia-primero (secuencia-aritmetica n a d))` = `a`;
- `(secuencia-resto (secuencia-aritmetica n a d))` = `(secuencia-aritmetica (- n 1) (+ a d) d)`;
- `(secuencia-largo (secuencia-aritmetica n a d))` = `n`;
- `(secuencia-elemento (secuencia-aritmetica n a d) i)` = a + i·d, si 0 ≤ i < n.

Cada ecuación es una cláusula del `case`. La última no recorre nada: el elemento 4 de
⟨10, 13, 16, 19, 22⟩ es 10 + 4 · 3 = 22, sin pasar por los anteriores. La secuencia vacía es la de
largo 0, cualesquiera sean el inicio y el incremento.

**B. Un caso particular.** De 3 a 8 hay 8 − 3 + 1 = 6 enteros, con incremento 1; de 5 a 1, también
5 − 1 + 1 = 5, con incremento −1. La distancia se cuenta siempre del mayor al menor, y el signo del
incremento dice el sentido.

**Una versión que falla.** B parece otro caso particular, el de C con el largo de la distancia:

```scheme sin-ejecutar
(define (secuencia-desde-hasta a b)
  (secuencia-con-extremos a b (+ (abs (- b a)) 1)))
```

Funciona mientras `a` y `b` sean distintos. Con `(secuencia-desde-hasta 4 4)`, el largo es 1, y C
divide por `(- largo 1)`, que es 0: un error. Una secuencia de un solo elemento no tiene saltos, y el
incremento queda sin definir.

**C. Los saltos.** Entre el primero y el último de `largo` elementos hay `largo − 1` saltos iguales,
así que cada uno mide (fin − inicio) / (largo − 1). De 5 a 11 en 4 elementos, 6 / 3 = 2. Con enteros
exactos, `/` da un racional exacto, y la secuencia de 0 a 1 en 4 elementos tiene 1/3 y 2/3 exactos.
El libro usa incrementos inexactos, como `.1`; el curso los evita, porque sumar `0.1` varias veces no
da exactamente los décimos.

**D. Cuánto cuesta el largo.** `length` recorre la lista entera. En la secuencia del ejemplo, eso
pasa cada vez que se pregunta el largo; recorrer la secuencia con `vacia?`, `primero` y `resto` no
lo pregunta nunca, y no cuesta nada.

- **Medir al construir** hace barata la pregunta, pero mueve el costo: el resto es otra secuencia
  medida, que vuelve a medir su lista. Recorrer una lista de 10 elementos mide listas de 10, 9, …, 0:
  55 pasos, aunque nadie pregunte el largo. Para n elementos son n(n+1)/2, que crece con el cuadrado
  de n.
- **Pasar el largo** lo resuelve: quien construye el resto ya sabe que tiene un elemento menos. Solo
  `secuencia-de-lista` mide, una vez.

::: solucion 5-7-16
:::

La tabla, con sus cuentas:

| Recorrido de 10 elementos | Del ejemplo | Medida | De largo |
|---|---|---|---|
| con `secuencia-vacia?` | 0 | 55 | 10 |
| con `(= (secuencia-largo s) 0)` | 55 | 55 | 10 |

Una prueba de `secuencia-de-lista-de-largo` le pasa a propósito un largo equivocado, 7 para una
lista de 3: la secuencia responde 7, y su resto, 6. Es la única manera de ver desde afuera que no
mide la lista; con un largo verdadero, las tres versiones responden lo mismo.

**E. Secuencias hechas de secuencias.** `secuencia-cons` y `secuencia-concatenada` no saben de qué
representación son sus partes: solo les hacen preguntas por la interfaz. Cada pregunta a la
secuencia nueva se contesta con preguntas a las partes:

- en `secuencia-cons`, el primero es `x`, el resto es `s` tal cual, el largo es uno más que el de
  `s`, y el elemento `i` es `x` si `i` es 0, y si no, el elemento `i − 1` de `s`;
- en `secuencia-concatenada`, el primero es el de `s`, el resto es la concatenación del resto de `s`
  con `t`, el largo es la suma, y el elemento `i` se busca en `s` si `i` es menor que el largo de
  `s`, y si no, en `t`, corrido ese largo.

```scheme sin-ejecutar
(secuencia-elemento (secuencia-concatenada (secuencia-de-lista '(a b)) (secuencia-desde-hasta 3 1)) 3)
(secuencia-elemento (secuencia-desde-hasta 3 1) (- 3 2))      ; 3 no es menor que 2
(secuencia-elemento (secuencia-desde-hasta 3 1) 1)
2
```

Un índice negativo baja hasta una secuencia de base (una aritmética o una de lista), que responde
`fuera-de-rango`; uno demasiado grande, también. Los largos de las partes se preguntan una vez, en el
`let`, y no en cada mensaje. `secuencia-concatenada` empieza con dos atajos: si `s` es vacía, el
resultado es `t` (y se necesita: una concatenación con `s` vacía no tendría primero); si `t` es
vacía, el resultado es `s`, que se ahorra un envoltorio.

**Lo que Verificar no ve.** Los pasos: las pruebas comparan valores, y las tres versiones de D dan
los mismos. Tampoco ve que `secuencia-cons` y `secuencia-concatenada` usen solo la interfaz: una
solución que les escriba mensajes directamente, como `(s 'largo)`, pasa igual.

**Otras soluciones.** Poner `x` delante de `s` es concatenar la secuencia de un elemento con `s`:

::: solucion 5-7-16 cons-como-concatenada
:::

Es más corta y reusa lo escrito, pero cada pregunta pasa por una concatenación, y `primero`
pregunta por la secuencia de un elemento en lugar de responder `x` directamente.

**Referencias.** La interfaz y `secuencia-entre` son las del ejemplo 5-7-secuencias-por-mensajes;
`secuencia-elemento`, `lista-de-secuencia` y el mensaje `elemento`, las del ejercicio 5-7-08. El
costo cuadrático de medir una y otra vez es el de la sección 3.10. Las secuencias de A, B y C, que
calculan cada elemento solo cuando se lo pide, anticipan los flujos del capítulo 6.

## Ejercicio 5-7-17 — Un horario hecho de procedimientos {#ejercicio-5-7-17}

**Ejemplos primero.** Lo que tiene que valer no cambia con la representación:

| Llamada | Valor |
|---|---|
| `(clase-aula (crea-clase 'aula-105 'algebra 830))` | `aula-105` |
| `(clase-materia (crea-clase 'aula-105 'algebra 830))` | `algebra` |
| `(clase-hora (crea-clase 'aula-105 'algebra 830))` | `830` |
| `(materias-en 'lab-2 horario)` | `(paradigmas sintaxis)` |

Lo que cambia es `(crea-clase 'aula-105 'algebra 830)`: con la lista etiquetada se escribe
`(clase aula-105 algebra 830)`, y con un procedimiento, `#<procedure>`.

**Los mensajes.** Una clase hecha de procedimiento recuerda sus tres campos porque la `lambda` que
devuelve `crea-clase` se creó con ellos, como las fábricas de la sección 5.3. Solo falta decidir
cómo se pide cada uno. Con mensajes, como las secuencias del ejemplo, un `case` responde un campo
por símbolo, y cada selector manda el suyo. Las ecuaciones de la barrera se comprueban por
sustitución:

```scheme sin-ejecutar
(clase-aula (crea-clase 'aula-105 'algebra 830))
((crea-clase 'aula-105 'algebra 830) 'aula)
((lambda (mensaje) (case mensaje ((aula) 'aula-105) ((materia) 'algebra) ((hora) 830) (else 'mensaje-desconocido))) 'aula)
(case 'aula ((aula) 'aula-105) ((materia) 'algebra) ((hora) 830) (else 'mensaje-desconocido))
aula-105
```

Igual, `(clase-materia (crea-clase a m h))` = `m` y `(clase-hora (crea-clase a m h))` = `h`. Esas
tres ecuaciones son todo lo que `materias-en`, `map` y `sort` necesitan de una clase, y por eso las
pruebas pasan sin cambios.

**Una versión que falla.** Un selector que manda un mensaje mal escrito, como `(c 'salon)`, no da
un error: devuelve `mensaje-desconocido`, y `materias-en` compara ese símbolo con el aula y no
encuentra ninguna. La prueba «las materias del laboratorio» da `()`. El error aparece lejos de donde
se cometió; escribir cada mensaje una sola vez, dentro de su selector, lo hace fácil de encontrar.

::: solucion 5-7-17
:::

**Por qué las pruebas no miran la clase por dentro.** Una prueba que sí la mira deja de ser una
prueba de la barrera y pasa a serlo de una representación. Esta pasa con la lista etiquetada de la
sección 4.1 y falla con la clase de este ejercicio:

```scheme
(define (crea-clase aula materia hora)
  (lambda (mensaje)
    (case mensaje
      ((aula) aula)
      ((materia) materia)
      ((hora) hora)
      (else 'mensaje-desconocido))))

(probar "una clase es una lista etiquetada"
        (pair? (crea-clase 'lab-2 'paradigmas 1400))
        #t)
```

Lo mismo le pasa a quien escribe `(cadr c)` en lugar de `(clase-aula c)` fuera de la barrera: su
código depende de que la clase sea una lista, y se rompe cuando la representación cambia. La regla de
oro de la sección 4.1 lo prohíbe por eso. Las pruebas del ejercicio solo usan el constructor, los
selectores y funciones escritas sobre ellos (`materias-en`), y así sirven para cualquier
representación.

**Lo que Verificar no ve.** Que la clase sea un procedimiento. La representación de la sección 4.1,
la del enunciado, pasa las mismas pruebas:

::: solucion 5-7-17 lista-etiquetada La lista etiquetada de la sección 4.1
:::

**Otras soluciones.** En lugar de un símbolo, la clase puede recibir el número del campo, como el
estado del juego del ejemplo 5-7-secuencias-por-mensajes. Es más corta, pero `(c 2)` dice menos que
`(c 'materia)`, y cualquier número que no sea 1 ni 2 da la hora:

::: solucion 5-7-17 por-numero-de-campo
:::

**Referencias.** Las listas etiquetadas, los selectores y la regla de oro son los de la sección 4.1;
el estado del juego hecho de procedimiento y los mensajes, los del ejemplo
5-7-secuencias-por-mensajes; `filtrar`, el de la sección 5.4. El capítulo 8 vuelve a los registros
en el proyecto de una base de datos.

## Ejercicio 5-7-18 — Conjuntos cofinitos {#ejercicio-5-7-18}

**Ejemplos primero.** Con `sin-1-2`, el cofinito `(cofinito 1 2)`, y los pares chicos `(finito 2 4 6)`:

| Expresión | Valor | Por qué |
|---|---|---|
| `(pertenece? 4 (crea-finito '(2 4 6)))` | `#t` | está en la lista |
| `(pertenece? 5 sin-1-2)` | `#t` | no está entre los que faltan |
| `(pertenece? 2 sin-1-2)` | `#f` | es uno de los que faltan |
| `(complemento sin-1-2)` | `(finito 1 2)` | lo que le falta a uno es lo que tiene el otro |
| `(lista-de-elementos sin-1-2)` | `#f` | tiene infinitos elementos |

**Los casos, según la etiqueta.** Todas las operaciones miran la etiqueta, como el despacho de la
sección 4.1, y trabajan con la lista guardada.

- **A.** En un finito, `x` pertenece si está en la lista; en un cofinito, si **no** está. El
  complemento deja la misma lista y cambia la etiqueta: los valores que tiene un conjunto son los que
  le faltan al otro.
- **B. La unión.** Se razona por casos, con dibujos de conjuntos si ayuda:
  - dos finitos: la unión de las listas, como en la sección 3.8;
  - un finito $A$ y un cofinito al que le falta $L$: a la unión le falta lo que falta en el cofinito y
    tampoco está en $A$, es decir, $L$ menos $A$, y es cofinita;
  - dos cofinitos: a la unión le falta solo lo que les falta a los dos, la intersección de las dos
    listas, y es cofinita.
- **B. La intersección** es el caso dual: con un finito $A$ y un cofinito al que le falta $L$, quedan
  los de $A$ que no están en $L$, y es finita; con dos cofinitos le falta lo que le falta a alguno, la
  unión de las listas.
- **C.** Un finito se lista con su lista guardada; un cofinito no, y la respuesta convenida es `#f`
  (por eso la firma dice `(o-falso (conjunto-de a))`).
- **D.** Como hay infinitos valores, un finito nunca es igual a un cofinito: el finito tiene una
  cantidad finita de elementos y el cofinito, infinitos. Con la misma etiqueta, los conjuntos son
  iguales si las listas guardadas tienen los mismos elementos, en cualquier orden.

::: solucion 5-7-18
:::

**Una versión que falla.** Si la unión de un finito y un cofinito se escribe como un cofinito con la
lista del cofinito tal cual, `(crea-cofinito lb)`, la unión de `(finito 1 2)` con `(cofinito 2 3)`
queda sin el 2, que sí está en el finito. Las pruebas de las cuatro combinaciones lo descubren.

**Lo que se ganó.** Con predicados, `lista-de-elementos` y `mismo-conjunto?` eran imposibles (sección
5.7, «Conjuntos como predicados»). Aquí son computables porque la representación guarda una lista
finita: la de los elementos o la de los que faltan. El precio es que solo se representan estos
conjuntos; los pares, por ejemplo, no son finitos ni cofinitos.

**Lo que Verificar no ve.** Que la solución use solo la barrera: una que haga `(cdr c)` en lugar de
`(guardados c)` pasa las mismas pruebas, y se revisa leyendo, como en la sección 4.1.

**Otras soluciones.** Con las leyes de De Morgan, la intersección sale de la unión y el complemento:
lo que está en $a$ y en $b$ es lo que no está fuera de $a$ ni fuera de $b$. `pertenece?` elige con la
etiqueta qué hacer con la respuesta de la lista: dejarla con `identidad` o darla vuelta con `not`.

::: solucion 5-7-18 de-morgan
:::

Y, como la unión y la intersección no dependen del orden de sus argumentos, el caso de un cofinito
con un finito se puede dar vuelta y reducir a tres casos:

::: solucion 5-7-18 simetrica
:::

**Referencias.** Las operaciones de listas son las de la sección 3.8; las variantes etiquetadas, de
la sección 4.1; los conjuntos como predicados, del ejemplo 5-7-conjuntos-como-predicados y del
ejercicio 5-7-05.
