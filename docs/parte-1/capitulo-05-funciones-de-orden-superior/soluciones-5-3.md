---
search: false
---

# Soluciones de la sección 5.3

Soluciones de los ejercicios de la sección «[5.3 Secciones y currificación](./seccion-5-3.md)» del
[capítulo 5](./index.md): los dos ★ del texto y los de su [práctica](./practica-5-3.md), en el orden
de la práctica.

## Ejercicio 5-3-01 — quienes-hacen, la búsqueda que se devuelve {#ejercicio-5-3-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((quienes-hacen personas) 'musica)` | `("Astor Piazzolla" "Mercedes Sosa" "María Elena Walsh")` |
| `((quienes-hacen personas) 'arquitectura)` | `("Clorindo Testa")` |
| `((quienes-hacen personas) 'danza)` | `()` |
| `(quienes-hacen personas)` | un procedimiento |
| `(pintores personas)` | `("Xul Solar" "Antonio Berni" "Clorindo Testa")` |

`quienes-hacen` recibe un solo argumento, la base, y lo que devuelve es un procedimiento: la
búsqueda, que espera la actividad. Una persona puede hacer varias cosas, y aparece en todas: Ernesto
Sábato está entre los de literatura y entre los de ciencia.

**Primero, con los dos datos juntos.** Antes de devolver una función, conviene escribir la búsqueda
de primer orden, que recibe la actividad y la base a la vez. Es un recorrido de la sección 3.2: con
la base vacía no hay nadie; si la primera persona tiene la actividad entre las suyas, su nombre va
adelante de los del resto; si no, quedan los del resto.

```scheme sin-ejecutar
(define (nombres-con-actividad actividad base)
  (cond ((null? base) '())
        ((member actividad (persona-actividades (car base)))
         (cons (persona-nombre (car base))
               (nombres-con-actividad actividad (cdr base))))
        (else (nombres-con-actividad actividad (cdr base)))))
```

`member` devuelve una lista o `#f`, y `cond` toma cualquier valor que no sea `#f` como verdadero:
alcanza para preguntar si la actividad está.

**Después, de a uno.** `quienes-hacen` reparte los dos datos en dos llamadas: recibe la base y
devuelve la función que recibe la actividad. Es la currificación del ejemplo `5-3-currificar`, con
los argumentos en el orden que pide el enunciado:

```scheme sin-ejecutar
(define (quienes-hacen base)
  (lambda (actividad) (nombres-con-actividad actividad base)))
```

La `lambda` está escrita dentro de `quienes-hacen`, así que ve `base`: cada llamada a
`quienes-hacen` fabrica una búsqueda con su propia base, como cada llamada a `multiplicador` fabrica
un producto con su propio `k`.

**Una versión intermedia que falla.** Devolver los nombres en lugar de la función:

```scheme sin-ejecutar
(define (quienes-hacen base actividad)
  (nombres-con-actividad actividad base))
```

Es la función de primer orden con otro nombre. `((quienes-hacen personas) 'musica)` da un error,
porque `quienes-hacen` espera dos argumentos y recibe uno; y aunque se le dieran los dos, el valor
sería una lista, que no se puede aplicar.

**Sin la auxiliar.** La recursión también se puede escribir adentro de la `lambda`, como hace la
cátedra con `aplicaSi`: la búsqueda en el resto de la base es la función que fabrica
`(quienes-hacen (cdr base))`, aplicada a la misma actividad.

::: solucion 5-3-01
:::

**B.** `pintores` es la búsqueda de la base aplicada a `'pintura`. Las dos llamadas van una dentro de
la otra: `((quienes-hacen base) 'pintura)`. Con una base sin pintores, la lista vacía.

**Lo que Verificar no ve.** Las pruebas aplican la función devuelta, y una prueba guarda la búsqueda
de la orquesta y la aplica a dos actividades: una solución que no devuelve una función falla. Lo que
no ven es si `pintores` usa `quienes-hacen` o repite la búsqueda; eso se revisa leyendo.

**Otras soluciones.** La de primer orden con una `lambda` que la currifica, como se mostró arriba:

::: solucion 5-3-01 con-auxiliar
:::

Y sin recursión propia, con `map` y `apply append`, como `mapeo-aplanado` de la sección 5.2: cada
persona da una lista con su nombre, si hace la actividad, o la lista vacía si no, y `apply append`
junta todas.

::: solucion 5-3-01 con-map
:::

**Referencias.** La regla de oro de los registros (usar siempre los selectores) es de la sección 4.1;
`member` y `pertenece?`, de la sección 3.2. La cátedra llama `selecciona` a `quienes-hacen`, y pide
además `nombres` (los nombres de toda la base, un `map` con `persona-nombre`) y las personas vivas
en un año dado. Con `filtrar`, de la sección 5.4, `quienes-hacen` se escribe sin recursión y sin
`apply append`: los nombres de las personas que cumplen la pregunta «¿hace esta actividad?».

## Ejercicio 5-3-02 — Ordenar listas por longitud {#ejercicio-5-3-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(ordenada-por-largo '((a b c) (d) (e f)))` | `((d) (e f) (a b c))` |
| `(ordenada-por-largo '((1 2) () (3)))` | `(() (3) (1 2))` |
| `(ordenada-por-frecuencia-de-largo '((a b) (c) (d e) (f g h) (i j)))` | `((c) (f g h) (a b) (d e) (i j))` |
| `(ordenada-por-frecuencia-de-largo '((1) (2) (3) (4 5)))` | `((4 5) (1) (2) (3))` |

En el tercero, `(c)` y `(f g h)` tienen largos que aparecen una sola vez, 1 y 3; los tres de largo 2
van al final. En el cuarto, por largo `(4 5)` iría al final, pero su largo es el único que aparece
una vez, y va primero.

**A.** `sort` recibe la lista y el comparador. El comparador recibe dos listas y dice si la primera
va antes: si es más corta. Es una `lambda` de dos argumentos:

```scheme sin-ejecutar
(lambda (a b) (< (length a) (length b)))
```

Con `<`, dos listas del mismo largo no son «menores» una que la otra, y `sort` las deja en el orden
en que venían, porque es estable. Con `<=`, en cambio, cada lista empatada sería «menor» que la otra,
y la mezcla pondría primero la de la segunda mitad: `(sort '((a) (b)) …)` daría `((b) (a))`. La
estabilidad de `sort` vale para un comparador estricto, como pide la biblioteca.

**B. Lo que se compara.** Ya no se compara el largo, sino una cuenta sobre el largo: cuántas listas
de la lista entera tienen ese largo. Esa cuenta es una función aparte, `cantidad-con-largo`, que
recorre las listas y cuenta las de largo `n`:

| Llamada | Valor |
|---|---|
| `(cantidad-con-largo 2 '((a b) (c) (d e) (f g h) (i j)))` | `3` |
| `(cantidad-con-largo 1 '((a b) (c) (d e) (f g h) (i j)))` | `1` |
| `(cantidad-con-largo 4 '((a b) (c)))` | `0` |

**La lista entera, dentro del comparador.** El comparador recibe solo dos listas, `a` y `b`, pero
para contar necesita todas. La `lambda` está escrita dentro de `ordenada-por-frecuencia-de-largo`, y
ve su parámetro `listas`: el comparador es una función fabricada con la lista completa adentro.

**Una versión intermedia que falla.** Comparar las frecuencias contando dentro de la parte que se
está ordenando, en lugar de la lista entera, no tiene sentido con `sort`: el comparador no sabe qué
parte se ordena. Y escribir `(cantidad-con-largo (length a) a)` cuenta dentro de la lista `a`, no
entre las listas: da cuántos elementos de `a` son listas de ese largo, casi siempre 0, y todo queda
empatado, sin cambios.

::: solucion 5-3-02
:::

**Ambigüedad del enunciado.** «Primero las de largo más raro» no dice qué hacer entre dos largos
igual de raros, como 1 y 3 en el ejemplo. Con `sort` estable, las listas de esos largos quedan
mezcladas en el orden en que venían, no agrupadas por largo: en `((1 2 3) (4) (5 6 7) (8))`, con los
largos 3 y 1 dos veces cada uno, el resultado es la misma lista. L-99 da el mismo criterio: el orden
de los empates es el de la entrada.

**Otras soluciones.** Las dos funciones comparan con `<` una medida de cada lista: el largo, o la
cantidad de listas de su largo. Una fábrica, `comparador-por`, arma el comparador a partir de la
medida, y cada función le pasa la suya:

::: solucion 5-3-02 con-medida
:::

`ordenada-por-frecuencia-de-largo` cuenta la frecuencia de una lista cada vez que `sort` la compara,
y `sort` hace muchas comparaciones. La versión decorada la calcula una vez por lista: arma pares
`(frecuencia . lista)`, los ordena por su `car` y les saca la frecuencia con `map cdr`. Como `sort`
es estable, el resultado es el mismo.

::: solucion 5-3-02 decorada
:::

**Referencias.** `sort` es de la biblioteca del curso (sección 1.9); el ejercicio 3-6-25 copió el
ordenamiento por inserción para cada criterio, que es lo que este ejercicio evita. El ejemplo
`5-3-ordenar-con-comparador` explica la estabilidad. El ejercicio 5-3-18 escribe una fábrica de
ordenadores por clave.

## Ejercicio 5-3-03 — Predecir fábricas {#ejercicio-5-3-03}

**Qué devuelve la fábrica.** Cada fila se resuelve en dos tiempos, como `((multiplicador 3) 7)` en el
ejemplo [5-3-fabricas](./seccion-5-3.md): primero se aplica la fábrica, que devuelve su `lambda` con
los datos ya reemplazados; después, si hay otro par de paréntesis, esa `lambda` se aplica. Con
`escalada`:

```scheme sin-ejecutar
((escalada 2 (escalada 5 sucesor)) 2)
((escalada 2 (lambda (x) (* 5 (sucesor x)))) 2)
((lambda (x) (* 2 ((lambda (x) (* 5 (sucesor x))) x))) 2)
(* 2 ((lambda (x) (* 5 (sucesor x))) 2))
(* 2 (* 5 (sucesor 2)))
(* 2 (* 5 3))
30
```

La `lambda` de la fábrica de afuera tiene como `f` la que fabricó la de adentro. Escalar por 5 y
después por 2 es escalar por 10, y por eso cambiar el orden de los factores no cambia el valor.

**Fabricar no es aplicar.** `(escalada 2 5)` no da error: la fábrica no hace ninguna cuenta con sus
argumentos, solo los guarda en la `lambda` que devuelve. El error aparece solo cuando lo fabricado
se aplica y su cuerpo calcula `(5 1)`. Lo mismo pasa con `(* (recta 2 5) 4)`: `(recta 2 5)` es un
procedimiento, y `*` no multiplica procedimientos. En cambio `(recta 3)` falla enseguida, porque
`recta` pide dos argumentos y la cantidad se controla antes de evaluar el cuerpo.

**Cuántos argumentos.** `recta` y `escalada` esperan dos (sus datos); todo lo que fabrican espera
uno, la `x` de su `lambda`, sean cuales sean los datos. La firma lo dice: en
`numero numero -> (numero -> numero)`, lo de la izquierda de la flecha principal es lo que recibe
`recta`, y lo de la derecha, entre paréntesis, es lo que devuelve, con su propia flecha.

**Una `lambda` currificada.** `(lambda (x) (lambda (y) (- x y)))` recibe sus dos números de a uno:
su firma es `numero -> (numero -> numero)`. Aplicada a 6 da la `lambda` de adentro, con `x`
reemplazada:

```scheme sin-ejecutar
((lambda (x) (lambda (y) (- x y))) 6)
(lambda (y) (- 6 y))
```

cuya firma es `numero -> numero`. Darle los dos números juntos es un error: la de afuera tiene un
solo parámetro.

::: solucion 5-3-03
:::

**Contar aplicaciones.** Se cuenta cada vez que un procedimiento recibe sus argumentos. En
`((recta 2 5) 3)` son cuatro: `recta` (que fabrica), la fabricada aplicada a 3, `*` y `+`. En
`(h 3)` son tres, porque la aplicación de `recta` ya se hizo al definir `h`: fabricar una vez y
aplicar muchas veces ahorra la fabricación. Con `escalada` anidada, la cuenta sigue la sustitución
de arriba, renglón por renglón: dos aplicaciones de `escalada`, dos de las fabricadas, `sucesor`, su
`+`, y los dos `*`, ocho en total.

**Ambigüedades.** La cuenta depende de qué se cuente: aquí, todas las aplicaciones de
procedimientos, también las primitivas; las formas especiales (`define`, `lambda`) no aplican nada.
Con otra convención, por ejemplo contar solo las funciones definidas y las fabricadas, las cuentas
son otras: el enunciado fija la convención para que la respuesta sea una sola.

**Lo que Verificar no ve.** En las cuentas, Verificar compara el número: no sabe cómo se llegó a él.

**Referencias.** La sustitución de una fábrica está en el ejemplo
[5-3-fabricas](./seccion-5-3.md); currificar una función de dos argumentos, en
[5-3-currificar](./seccion-5-3.md). Lo que fabrica `escalada` aplica primero `f` y después la
sección `(seccion-izquierda * factor)`: es una composición, la operación que presenta la sección
5.5.

## Ejercicio 5-3-04 — Currificar, descurrificar y voltear {#ejercicio-5-3-04}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((descurrificar (currificar -)) 10 3)` | `7` |
| `((descurrificar (lambda (x) (lambda (y) (list y x)))) 'a 'b)` | `(b a)` |
| `((voltear -) 1 10)` | `9` |
| `((voltear cons) 1 2)` | `(2 . 1)` |
| `(aplicada-de-a-uno (currificar -) '(2 3))` | `-1` |
| `((aplicada-de-a-uno (currificar expt) '(2)) 10)` | `1024` |

**A. Descurrificar.** Las tres son fábricas, como `currificar`: reciben una función y devuelven otra,
que es una `lambda`. Lo primero es decidir cuántos parámetros tiene esa `lambda`. La descurrificada
recibe los dos argumentos juntos, así que es `(lambda (x y) …)`; su cuerpo le da a `g` los
argumentos de a uno: `((g x) y)`. La sustitución lo muestra con `g` igual a `(currificar -)`:

```scheme sin-ejecutar
((descurrificar (currificar -)) 10 3)
((lambda (x y) (((currificar -) x) y)) 10 3)
(((currificar -) 10) 3)
(((lambda (x) (lambda (y) (- x y))) 10) 3)
((lambda (y) (- 10 y)) 3)
(- 10 3)
7
```

`descurrificar` deshace lo que hace `currificar`: la ida y la vuelta dan una función que se comporta
como la del principio, y las pruebas lo comprueban con `-`, `cons` y `expt`. Una versión que falla es
`(lambda (x y) (g x y))`: le da a `g` los dos argumentos juntos, y `g`, que es currificada, recibe
uno solo. Su firma es la de `currificar` dada vuelta: `(a -> (b -> c)) -> (a b -> c)`.

**B. Voltear.** La `lambda` que se devuelve también recibe dos argumentos, y se los pasa a `f` en el
otro orden: `(lambda (x y) (f y x))`. Su firma cambia de lugar los tipos de los argumentos,
`(a b -> c) -> (b a -> c)`. Voltear dos veces deja la función como estaba. `voltear` cambia el lado
de las secciones: `((currificar f) x)` fija el **primer** argumento, y
`((currificar (voltear f)) y)` fija el **segundo**, como `(seccion-derecha f y)`. Por eso `sort` de
la biblioteca, que recibe la lista primero y el comparador después, se puede currificar por el
comparador:

```scheme
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

(define (voltear f)
  (lambda (x y) (f y x)))

(define de-mayor-a-menor ((currificar (voltear sort)) >))
(de-mayor-a-menor '(3 9 1 4))
```

`de-mayor-a-menor` es el mismo ordenador que `(seccion-derecha sort >)` del ejemplo
[5-3-ordenar-con-comparador](./seccion-5-3.md).

**C. Uno por vez.** Para `aplicada-de-a-uno` alcanza con los casos de la lista de argumentos. Si
está vacía, no hay nada que aplicar y el valor es `g`. Si no, se aplica `g` al primero; lo que da es
otra función currificada (o el valor final, si era el último argumento), y con ella y el resto de
la lista se sigue igual:

```scheme sin-ejecutar
(aplicada-de-a-uno (currificar -) '(2 3))
(aplicada-de-a-uno ((currificar -) 2) '(3))
(aplicada-de-a-uno (lambda (y) (- 2 y)) '(3))
(aplicada-de-a-uno ((lambda (y) (- 2 y)) 3) '())
(aplicada-de-a-uno -1 '())
-1
```

La recursión es de cola: la llamada recursiva es lo último que se hace. La lista dice cuántas veces
aplicar, y la función currificada, cuántas veces se puede: con menos argumentos que niveles, el
valor es una función que espera los que faltan; con más, se termina aplicando un valor que no es un
procedimiento, y eso es un error.

::: solucion 5-3-04
:::

**La tabla con `cons`.** `((currificar cons) x)` es la función que antepone `x`, la misma que
`(seccion-izquierda cons x)`. El primero que llega va al `car`: con la lista primero, el resultado
es el par `((2 3) . 1)`, no una lista.

**Otras soluciones.** `aplicada-de-a-uno` con un `let` con nombre, que lleva lo aplicado hasta ahora
y los argumentos que faltan:

::: solucion 5-3-04 con-let-con-nombre
:::

**Ambigüedades.** La firma de `aplicada-de-a-uno` depende de cuántos niveles tenga `g`, y la
notación de firmas no lo puede decir con una sola fórmula: el comentario del archivo la escribe con
`...`, un nivel por argumento. Los argumentos de la lista podrían ser de tipos distintos si cada
nivel de `g` espera uno distinto; las pruebas usan números.

**Lo que Verificar no ve.** Las firmas del código son comentarios, y Verificar no las lee: las
comprueban las filas de la parte E.

**Referencias.** `currificar` y las secciones están en los ejemplos
[5-3-currificar](./seccion-5-3.md) y [5-3-secciones](./seccion-5-3.md). El ejercicio 5-3-27 usa
`currificar` con `map`, y el 5-3-28 currifica funciones de más de dos argumentos.

## Ejercicio 5-3-05 — Secciones {#ejercicio-5-3-05}

**Cómo se lee una sección.** Para saber qué calcula una sección, se la aplica a un argumento
cualquiera, `x`, y se reemplaza por la definición del ejemplo [5-3-secciones](./seccion-5-3.md): la
izquierda pone el dato fijo **primero** y la `x` después; la derecha, al revés.

```scheme sin-ejecutar
((seccion-izquierda - 0) x)
((lambda (y) (- 0 y)) x)
(- 0 x)
```

`(- 0 x)` es el opuesto de `x`: la sección es el **negado**. Con el mismo operador y el mismo dato
del otro lado, `((seccion-derecha - 0) x)` es `(- x 0)`, que es `x`: la **identidad**, que no cambia
nada. Así se justifica cada fila de la tabla del ejemplo, que es lo que pide MacLennan: escribir la
sección aplicada a `x` y simplificar.

**Para escribir una sección.** El camino inverso: se escribe la cuenta con `x`, como `x / 2` para la
mitad o `1 / x` para el recíproco; el operador es lo que está en el medio, y el dato fijo, lo que no
es `x`. Si el dato está a la izquierda de `x`, la sección es izquierda; si está a la derecha,
derecha.

| Cuenta | Sección |
|---|---|
| $1 + x$ | `(seccion-izquierda + 1)` |
| $x / 2$ | `(seccion-derecha / 2)` |
| $1 / x$ | `(seccion-izquierda / 1)` |
| $3 \cdot x$ | `(seccion-izquierda * 3)` |
| $x > 0$ | `(seccion-derecha > 0)` |

Con `+` y `*` el lado no importa, porque son conmutativas. Con `-`, `/`, `<` y `cons`, sí: la sección
del lado equivocado da otra función, como `(seccion-izquierda - 1)`, que calcula $1 - x$ y no el
predecesor (fila 6 de la tabla de predecir).

::: solucion 5-3-05
:::

**Una sección sobre pares.** MacLennan aplica `[+]`, la suma sobre un par, a cada par de una
secuencia. En Scheme, si cada par es una lista de dos números, `(apply + p)` los suma, y
`(seccion-izquierda apply +)` es la función que lo hace: fija el primer argumento de `apply`, que es
la operación. Si los números vienen en dos listas separadas, `map` de dos listas hace lo mismo sin
ninguna sección: `(map + '(5 -4 0) '(2 4 7))` da `(7 0 7)`.

**Ambigüedades.** «Positivo» deja fuera al 0 (`>`), y «negativo» también (`<`); el no negativo y el
no positivo usan `>=` y `<=`. Las opciones del menú nombran la función que calcula cada sección; otra
manera de clasificarlas sería por el argumento que fijan (izquierda o derecha), pero eso ya se ve en
el nombre.

**Lo que Verificar no ve.** En la parte A se compara el valor de la lista: una `lambda` en lugar de
la sección, o la lista escrita a mano, también dan ✓. Que la respuesta sea una sección se revisa
leyendo.

**Referencias.** La tabla de secciones está en el ejemplo [5-3-secciones](./seccion-5-3.md). En
Haskell, las secciones son parte de la notación: `(+ 1)`, `(/ 2)` y `(1 /)` son el sucesor, la
mitad y el recíproco. El ejercicio 5-3-17 reescribe con secciones las `lambda` del ejercicio 5-2-05.

## Ejercicio 5-3-06 — Fábricas de predicados {#ejercicio-5-3-06}

**Ejemplos primero.** Cada fábrica se usa en dos tiempos: primero recibe su dato y da un
procedimiento; después, ese procedimiento recibe la palabra o la lista.

| Llamada | Lo que fabrica | Valor |
|---|---|---|
| `((detector-de 'mar) 'sol)` | el predicado «es `mar`» | `#f` |
| `((presente-en '(do re mi)) 'mi)` | el predicado «está en `(do re mi)`» | `#t` |
| `((todos-cumplen even?) '(2 4 6))` | el predicado «todos son pares» | `#t` |
| `((contador-de negative?) '(3 -1 0 -7))` | la función «cuántos son negativos» | 2 |
| `((filtro-de (detector-de 'el)) '(el mar y el sol))` | la función «deja los `el`» | `(el el)` |

**A. La sustitución a la vista.** `detector-de` devuelve una `lambda` con la palabra ya puesta:

```scheme
(define (detector-de palabra)
  (lambda (w) (eq? w palabra)))

((detector-de 'mar) 'sol)           ; ⇒ #f
((lambda (w) (eq? w 'mar)) 'sol)    ; ⇒ #f
(eq? 'sol 'mar)                     ; ⇒ #f
```

Las palabras son símbolos, y dos símbolos se comparan con `eq?`; `equal?` da lo mismo. Es `igual-a`
del ejemplo [5-3-fabricas](./seccion-5-3.md), reducido a símbolos.

La versión que se olvida de la `lambda` devuelve un valor, no un predicado:

```scheme sin-ejecutar
(define (detector-de palabra)
  (eq? w palabra))
```

`w` no está definida en ningún lado, y la primera llamada, `(detector-de 'mar)`, ya da error. La
otra equivocación es recibir los dos datos juntos, `(define (detector-de palabra w) …)`: entonces
`(detector-de 'mar)` falla por un argumento de menos, y `((detector-de 'mar) 'sol)` nunca llega a
comparar. La prueba `(detector-de 'mar 'mar)` espera un error por la misma razón al revés: la
fábrica recibe un solo argumento.

**B. Una pregunta con dos respuestas.** `member` dice si la palabra está, pero devuelve la cola de
la oración que empieza en ella, o `#f`. Un predicado responde `#t` o `#f`, y el `if` lo convierte:

```scheme
(define (presente-en oracion)
  (lambda (w)
    (if (member w oracion) #t #f)))
```

Sin el `if`, `((presente-en '(el mar canta)) 'mar)` daría `(mar canta)`: sirve en un `cond` o en un
`if`, porque todo lo que no es `#f` cuenta como verdadero, pero no cumple el contrato, y la prueba
que espera `#t` falla.

**C y D. La versión de primer orden, primero.** Contar los elementos que cumplen `p` ya se hizo con
los dos datos juntos: es `cuantos-cumplen` del ejercicio 5-1-17.

```scheme
(define (cuantos-cumplen p l)
  (cond ((null? l) 0)
        ((p (car l)) (+ 1 (cuantos-cumplen p (cdr l))))
        (else (cuantos-cumplen p (cdr l)))))

(cuantos-cumplen negative? '(3 -1 0 -7))   ; ⇒ 2
```

La fábrica recibe `p` sola y espera la lista: `(lambda (l) (cuantos-cumplen p l))`. Esa es la
alternativa `con-auxiliar`, de abajo. La solución principal escribe la recursión adentro, en una
función interna que ve a `p`, como `aplicada-si` del ejemplo [5-3-aplica-si](./seccion-5-3.md): la
fábrica define `cuenta` y la devuelve sin aplicarla.

El diseño en cuatro pasos para la `cuenta` de `negative?` con `(3 -1 0 -7)`: el resultado esperado
es 2; la lista es 3 seguido de `(-1 0 -7)`; se supone que la cuenta del resto ya da 2; y como 3 no
es negativo, no se suma nada. `todos-cumplen` tiene la misma forma: la lista vacía cumple (no tiene
ningún elemento que no cumpla), y si el primero no cumple, la respuesta es `#f` sin mirar el resto.

**E. Una sección de `filtrar`.** `filtro-de` fija el primer argumento de `filtrar` y deja libre la
oración. Es `(seccion-izquierda filtrar p)`, y también `((currificar filtrar) p)`, con las
funciones de los ejemplos [5-3-secciones](./seccion-5-3.md) y [5-3-currificar](./seccion-5-3.md).

::: solucion 5-3-06
:::

**Lo que fabrica cada llamada conserva su dato.** `(detector-de 'sol)` y `(detector-de 'mar)` son
dos procedimientos distintos, cada uno con su palabra: por eso una prueba guarda los dos a la vez y
los aplica a la misma palabra.

**Lo que Verificar no ve.** Que `filtro-de` use `filtrar`: las pruebas comparan los valores, y una
recursión propia da los mismos.

**Otras soluciones.** Con las funciones de primer orden escritas aparte, cada fábrica es una línea
que solo separa los datos:

::: solucion 5-3-06 con-auxiliar
:::

Sin ninguna recursión propia, con `filtrar`: contar es medir lo filtrado, todos cumplen cuando el
filtro no quita ninguno, y una palabra está presente cuando el filtro con su detector no queda vacío.

::: solucion 5-3-06 con-filtrar
:::

**Referencias.** `igual-a` y `mayor-que` están en el ejemplo [5-3-fabricas](./seccion-5-3.md);
`cuantos-cumplen`, en el ejercicio 5-1-17. La sección 5.4 presenta `filtrar` y escribe `todos?` y
`alguno?`, que reciben el predicado y la lista juntos.

## Ejercicio 5-3-07 — Fábricas de transformaciones {#ejercicio-5-3-07}

**Ejemplos primero.**

| Llamada | Lo que fabrica | Valor |
|---|---|---|
| `((elevador-a 2) 7)` | `(lambda (x) (expt x 2))` | 49 |
| `((elevador-a -1) 4)` | `(lambda (x) (expt x -1))` | `1/4` |
| `((escalador -1) '(3 0 -2))` | la que cambia el signo de cada uno | `(-3 0 2)` |
| `((combinador-de-listas -) '(10 20) '(1 2))` | la que resta posición por posición | `(9 18)` |
| `(o-de-bits '(1 1 0 0) '(1 0 1 0))` | | `(1 1 1 0)` |

**A. La sustitución a la vista.** `elevador-a` es `multiplicador` del ejemplo
[5-3-fabricas](./seccion-5-3.md) con `expt` en lugar de `*`:

```scheme
(define (elevador-a n)
  (lambda (x) (expt x n)))

((elevador-a 2) 7)              ; ⇒ 49
((lambda (x) (expt x 2)) 7)     ; ⇒ 49
(expt 7 2)                      ; ⇒ 49
```

Aquí el orden de los argumentos de `expt` importa, porque la potencia no es conmutativa. Con
`(expt n x)` la fábrica daría «n elevado a x»: `((elevador-a 2) 7)` sería 128, y la prueba del
cuadrado lo descubre.

**B. Una fábrica cuyo producto recorre una lista.** La función que devuelve `escalador` recibe una
lista y le aplica a cada elemento «multiplicar por `factor`». Eso es un `map` con una `lambda` que
usa el `factor` de la fábrica:

```scheme
(define (escalador factor)
  (lambda (l)
    (map (lambda (x) (* factor x)) l)))

((escalador 5) '(1 2))                                ; ⇒ (5 10)
((lambda (l) (map (lambda (x) (* 5 x)) l)) '(1 2))    ; ⇒ (5 10)
(map (lambda (x) (* 5 x)) '(1 2))                     ; ⇒ (5 10)
```

Hay dos `lambda`: la de afuera es lo que se fabrica y espera la lista; la de adentro es la función
que `map` aplica a cada número. La de adentro es `(multiplicador factor)`, y así la escribe la
alternativa `con-aritmetica`. La versión que recibe los dos datos juntos,
`(define (escalador factor l) …)`, es la función de primer orden: sirve como paso intermedio, pero
`(escalador 5)` falla por un argumento de menos, y `(escalador 5 '(1 2))` da una lista en lugar del
error que espera la prueba.

**C. `map` ya combina dos listas.** Desde la sección 5.1, `map` recibe una función de dos argumentos
y dos listas del mismo largo, y aplica la función a los elementos de la misma posición. La fábrica
solo fija la operación: `(lambda (a b) (map op a b))`. Lo fabricado es una función de **dos**
argumentos, las dos listas: la firma
`(a b -> c) -> ((lista-de a) (lista-de b) -> (lista-de c))` lo dice con los dos tipos dentro del
paréntesis de la derecha.

**D. Los bits.** Con ceros y unos, el mínimo de dos bits es 1 solo si los dos son 1, que es el «y»;
el máximo es 1 si alguno es 1, que es el «o». El «o exclusivo» vale 1 cuando los bits son distintos,
y eso lo dice una `lambda`. Cada una es una línea, sin recursión:

| `x` | `y` | `(min x y)` | `(max x y)` | distintos |
|---|---|---|---|---|
| 1 | 1 | 1 | 1 | 0 |
| 1 | 0 | 0 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 |
| 0 | 0 | 0 | 0 | 0 |

::: solucion 5-3-07
:::

**Ambigüedad.** El enunciado no dice qué pasa con listas de distinto largo. El `map` de R5RS pide
listas del mismo largo, y la recursión de la alternativa `con-recursion` termina cuando se acaba la
primera; las pruebas solo usan listas del mismo largo.

**Lo que Verificar no ve.** Que `y-de-bits`, `o-de-bits` y `o-exclusivo-de-bits` se escriban con
`combinador-de-listas` y en una línea: las pruebas comparan valores.

**Otras soluciones.** Con la recursión escrita en una función interna, sin `map`: el patrón de
`aplicada-si` del ejemplo [5-3-aplica-si](./seccion-5-3.md). `combinadas` avanza por las dos listas
a la vez.

::: solucion 5-3-07 con-recursion
:::

Con cuentas en lugar de `min`, `max` y la comparación: con ceros y unos, el producto es el «y»,
$x + y - xy$ es el «o», y el resto de dividir la suma por 2 es el «o exclusivo». `escalador` usa
`multiplicador`: una fábrica que llama a otra.

::: solucion 5-3-07 con-aritmetica
:::

**Referencias.** `multiplicador` está en el ejemplo [5-3-fabricas](./seccion-5-3.md), y el `map` de
varias listas, en la sección 5.1. El ejercicio 5-3-14 abstrae `multiplicador` y `elevador-a` en una
sola fábrica de fábricas.

## Ejercicio 5-3-08 — Fábricas de selectores {#ejercicio-5-3-08}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((selector-de-posicion 0) '(a b c))` | `a` |
| `(map (selector-de-posicion 1) '((ana 7) (luis 9) (eva 8)))` | `(7 9 8)` |
| `((cortador 3 5) '(a b c d e f g))` | `(c d e)` |
| `((cortador 5 3) '(a b c d e f g))` | `()` |
| `(map (cortador 2 3) '((1 2 3 4) (5 6) (7)))` | `((2 3) (6) ())` |

La segunda fila muestra para qué sirve un selector fabricado: con una lista de filas, cada una con un
nombre y una nota, `map` y el selector de la posición 1 sacan la columna de las notas.

**A. Una sección de `list-ref`.** `(list-ref l n)` ya da el elemento de la posición `n`. La fábrica
fija `n` y espera la lista:

```scheme
(define (selector-de-posicion n)
  (lambda (l) (list-ref l n)))

((selector-de-posicion 2) '(a b c d))        ; ⇒ c
((lambda (l) (list-ref l 2)) '(a b c d))     ; ⇒ c
(list-ref '(a b c d) 2)                      ; ⇒ c
```

Lo que se fija es el **segundo** argumento de `list-ref`, así que es una sección derecha:
`(seccion-derecha list-ref n)`, con la función del ejemplo [5-3-secciones](./seccion-5-3.md). La
sección del lado equivocado, `(seccion-izquierda list-ref n)`, arma `(lambda (y) (list-ref n y))`,
que trata a `n` como la lista: `((seccion-izquierda list-ref 2) '(a b c d))` da error.

**B. La versión de primer orden, primero.** El ejercicio 3-3-14 escribió `tramo`, que recibe la
lista y las dos posiciones juntas, contando desde 1:

```scheme
(define (primeros n l)
  (if (or (= n 0) (null? l))
      '()
      (cons (car l) (primeros (- n 1) (cdr l)))))

(define (sin-los-primeros n l)
  (if (or (= n 0) (null? l))
      l
      (sin-los-primeros (- n 1) (cdr l))))

(define (tramo l i k)
  (if (> i k)
      '()
      (primeros (+ (- k i) 1) (sin-los-primeros (- i 1) l))))

(tramo '(a b c d e f g) 3 5)                 ; ⇒ (c d e)
```

El cortador separa los datos: recibe las dos posiciones y espera la lista. La solución escribe el
cuerpo de `tramo` adentro de la `lambda`; la alternativa `con-secciones` llama a `tramo`. Para
fijar dos argumentos a la vez no alcanza una sección, que fija uno solo: hace falta una `lambda`.

Las guardas son las de `tramo`, y por las mismas razones: sin la de `(> desde hasta)`,
`((cortador 5 3) l)` le pediría a `primeros` los primeros −1, y como `primeros` solo se detiene en 0
o en la lista vacía, se saltearía el 0 y devolvería la lista entera desde la posición 5.

::: solucion 5-3-08
:::

**Dos maneras de contar.** El selector cuenta desde 0 y el cortador desde 1 porque cada uno sigue a
la función en la que se apoya: `list-ref` es de R5RS y cuenta desde 0; `tramo` sigue a L-99, que
cuenta desde 1. Con las dos fábricas, el elemento de la posición `n` es también el único del tramo
de `n + 1` a `n + 1`: `((selector-de-posicion 2) l)` es `(car ((cortador 3 3) l))`.

**Otras soluciones.** Con una sección derecha de `list-ref` y con `tramo` del ejercicio 3-3-14:

::: solucion 5-3-08 con-secciones
:::

Cada fábrica se usa a sí misma, sin `list-ref`, `primeros` ni `sin-los-primeros`: el elemento `n`
de una lista es el `n - 1` de su `cdr`, y el tramo de 3 a 5 de una lista es el tramo de 2 a 4 de su
`cdr`. La llamada recursiva fabrica otro selector (u otro cortador) y lo aplica en el mismo
paso. Es la forma de `quienes-hacen` del ejercicio ★ 5-3-01, y del `tramo` de una sola recursión
de 3-3-14.

::: solucion 5-3-08 recursiva
:::

**Referencias.** `tramo` y sus casos borde están en el ejercicio 3-3-14; `primeros` y
`sin-los-primeros`, en la sección 3.3; las secciones, en el ejemplo
[5-3-secciones](./seccion-5-3.md).

## Ejercicio 5-3-09 — Versiones seguras {#ejercicio-5-3-09}

**Ejemplos primero.**

| Llamada | ¿Cumple? | Valor |
|---|---|---|
| `(imagen-si string? string-length "hola")` | sí | 4 |
| `(imagen-si string? string-length 'hola)` | no | `#f` |
| `(imagen-si even? (lambda (n) (/ n 2)) 10)` | sí | 5 |
| `((version-segura pair? car) '())` | no | `#f` |
| `(map (version-segura number? (lambda (x) (* x x))) '(3 a "b" -4))` | | `(9 #f #f 16)` |

El nombre `imagen-si` sigue la regla del curso: la función se nombra por lo que devuelve, la imagen
de `x` por `f`, si `x` cumple `p`. La firma lo dice con `(o-falso b)`: un valor del tipo que
devuelve `f`, o `#f`.

**A. Los casos**, según la respuesta de `p`: si `x` la cumple, `(f x)`; si no, `#f`. Es un `if`:

```scheme
(define (imagen-si p f x)
  (if (p x)
      (f x)
      #f))

(imagen-si pair? car '())                    ; ⇒ #f
```

Que `f` se aplique **solo** si `x` cumple es lo que importa. Una versión que calcula `(f x)` antes de
preguntar falla justo en los casos que tenía que proteger:

```scheme sin-ejecutar
(define (imagen-si p f x)
  (let ((y (f x)))
    (if (p x) y #f)))

(imagen-si pair? car '())                    ; ⇒ error: car de la lista vacía
```

El `if` evalúa solo una de sus dos ramas, y por eso protege. Un procedimiento no podría hacer lo
mismo: sus argumentos se evalúan todos antes de la llamada (sección 2.6).

**B. La versión de primer orden ya está escrita.** `imagen-si` recibe los tres datos juntos;
`version-segura` recibe los dos primeros y espera el tercero:

```scheme
(define (imagen-si p f x)
  (if (p x) (f x) #f))

(define (version-segura p f)
  (lambda (x) (imagen-si p f x)))

((version-segura pair? car) '(a b))              ; ⇒ a
((lambda (x) (imagen-si pair? car x)) '(a b))    ; ⇒ a
(imagen-si pair? car '(a b))                     ; ⇒ a
```

La versión que se olvida de la `lambda`, `(define (version-segura p f) (imagen-si p f x))`, no tiene
ningún `x` a la vista y da error en cuanto se la llama.

::: solucion 5-3-09
:::

**Ambigüedad.** Si `f` misma puede devolver `#f`, la respuesta `#f` ya no dice si el argumento no era
del tipo: `((version-segura number? even?) 3)` y `((version-segura number? even?) 'tres)` dan los dos
`#f`. El contrato `(o-falso b)` sirve cuando `f` nunca devuelve `#f`, como `car` sobre listas de
símbolos o `string-length`.

**Tan segura como su predicado.** La versión segura no atrapa errores: solo pregunta antes. Con
`number?` como predicado, el inverso `(lambda (x) (/ 1 x))` deja pasar el 0 y da error. La prueba
del inverso usa un predicado propio, `numero-no-cero?`, que pregunta lo que de verdad hace falta.

**Otras soluciones.** Al revés: primero la fábrica con su propio `if`, y `imagen-si` fabrica la
versión segura y la aplica en el mismo paso, como `((multiplicador 3) 7)`.

::: solucion 5-3-09 al-reves
:::

Con `and`, que evalúa sus expresiones de izquierda a derecha y se detiene en la primera que da
`#f`: si `(p x)` da `#f`, `(f x)` no se evalúa; si no, el valor del `and` es el de `(f x)`.

::: solucion 5-3-09 con-and
:::

**Referencias.** `aplicada-si`, del ejemplo [5-3-aplica-si](./seccion-5-3.md), también pregunta
antes de aplicar, pero a cada elemento de una lista, y deja como estaban los que no cumplen. La
sección 5.5 compone funciones: una versión segura se puede componer con otra función como cualquier
función de un argumento.

## Ejercicio 5-3-10 — Una fábrica de conversores {#ejercicio-5-3-10}

**La receta de abstracción.** Las soluciones de 1-5-02, una al lado de la otra:

| Conversor | Cuerpo | Factor | Desplazamiento |
|---|---|---|---|
| `fahrenheit` | `(+ (* c 9/5) 32)` | `9/5` | 32 |
| `celsius` | `(* (- f 32) 5/9)` | ? | ? |
| `kilometros` | `(* mi 1.609344)` | `1.609344` | 0 |
| `millas` | `(/ km 1.609344)` | `(/ 1 1.609344)` | 0 |

Lo que cambia de una a otra son dos números: esos son los parámetros de la fábrica. Lo que no cambia
es la cuenta, «multiplicar por el factor y sumar el desplazamiento», y eso queda en la `lambda`.

**A. La sustitución a la vista.**

```scheme
(define (conversor factor desplazamiento)
  (lambda (x) (+ (* factor x) desplazamiento)))

((conversor 9/5 32) 100)                     ; ⇒ 212
((lambda (x) (+ (* 9/5 x) 32)) 100)          ; ⇒ 212
(+ (* 9/5 100) 32)                           ; ⇒ 212
```

**B. Despejar `celsius`.** `celsius` no tiene la forma «factor por x, más desplazamiento» a la vista:
resta primero y multiplica después. Se distribuye:

$$C = (F - 32) \cdot \frac{5}{9} = \frac{5}{9} F - \frac{160}{9}$$

así que es `(conversor 5/9 -160/9)`. `millas` divide por 1.609344, que es multiplicar por
`(/ 1 1.609344)`. Cada conversor se define con `define` y un valor, sin paréntesis alrededor del
nombre: `(define fahrenheit (conversor 9/5 32))`. El valor es el procedimiento fabricado, como
`doble` en el ejemplo [5-3-fabricas](./seccion-5-3.md).

Con racionales exactos, la vuelta es exacta: `(celsius (fahrenheit 37))` da 37, y
`(celsius 451)` da `2095/9`. Si el desplazamiento de `celsius` se escribe como un decimal,
`-17.77777777777778`, los resultados son inexactos y la prueba exacta falla, aunque las de 1-5-02,
con `probar-aprox`, pasen.

**C. Un conversor de dos argumentos.** `pesos` recibe el monto y la cotización, y la cotización
cambia de un día para otro: no es un número fijo del conversor, como 9/5. Hay dos maneras:

- fabricar el conversor con la cotización y aplicarlo en el mismo paso,
  `((conversor cotizacion 0) monto)`, como hace la solución;
- o fabricar un conversor por cotización y darle nombre cuando se lo usa varias veces:
  `(define dolar (conversor 1250 0))`, como `a-pesos` en la alternativa de abajo.

Con `pesos` ya escrita, fijar la cotización es fijar su segundo argumento: una sección derecha,
`(seccion-derecha pesos 1250)`, con la función del ejemplo [5-3-secciones](./seccion-5-3.md). Es lo
que quedó pendiente en el ejercicio 5-1-07: fijar la cotización sin escribir la `lambda`.

::: solucion 5-3-10
:::

**Lo que quedó afuera.** `temperatura-almibar`, de 1-5-02, no es un conversor de unidades: corrige
una temperatura según la altura y redondea con `round`, así que no tiene la forma de `conversor`.

**Lo que Verificar no ve.** Que cada conversor se defina con `conversor` y en una línea: las pruebas
comparan valores, y las de las temperaturas, además, que sean exactos.

**Otras soluciones.** Una segunda fábrica, `conversor-inverso`, da la inversa de un conversor a
partir de **los mismos** números: si $y = f \cdot x + d$, entonces $x = \frac{y - d}{f}$. Así
`celsius` se escribe con 9/5 y 32, sin despejar a mano, y `millas` con 1.609344.

::: solucion 5-3-10 con-inversa
:::

**Referencias.** Los conversores escritos de a uno están en el ejercicio 1-5-02, y la receta de
abstracción, en la sección 5.2. La sección 5.5 compone conversores: de millas a kilómetros y de
kilómetros a metros es componer dos de ellos.

## Ejercicio 5-3-11 — Ordenada según un comparador {#ejercicio-5-3-11}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(ordenada-segun? < '(1 3 3 8))` | `#t` |
| `(ordenada-segun? < '(1 3 2 8))` | `#f` |
| `(ordenada-segun? > '(9 4 4 0))` | `#t` |
| `(ordenada-segun? < '())` | `#t` |
| `((verificador-de-orden >) '(2 5 7))` | `#f` |
| `(consecutivos-cumplen? <= '(1 1 2))` | `#t` |
| `(consecutivos-cumplen? < '(1 1 2))` | `#f` |
| `(todos-entre? string<? "c" "m" '("casa" "mate"))` | `#f` |

**A: los casos salen de la lista.** Una lista vacía o de un elemento no tiene vecinos que puedan
estar mal: está ordenada. Con dos o más elementos, el diseño en cuatro pasos:

1. Un ejemplo: `(ordenada-segun? < '(1 3 2 8))`.
2. Su estructura: el primero, `1`, el segundo, `3`, y el resto desde el segundo, `(3 2 8)`.
3. El resultado sobre el resto: `(ordenada-segun? < '(3 2 8))` es `#f`, porque `2` va antes que `3`.
4. Cómo se combina: la lista está ordenada si el segundo **no** va antes que el primero y el resto
   desde el segundo está ordenado. Aquí, `(< 3 1)` es `#f`, así que todo depende del resto, que da
   `#f`.

La pregunta es «¿el segundo va antes que el primero?», y no «¿el primero va antes que el segundo?».
Una primera versión que pregunta lo segundo falla con los empates:

```scheme
(define (ordenada-segun? menor? l)
  (cond ((null? l) #t)
        ((null? (cdr l)) #t)
        ((menor? (car l) (cadr l)) (ordenada-segun? menor? (cdr l)))
        (else #f)))

(ordenada-segun? < '(1 3 3 8))   ; #f: (< 3 3) es #f
```

Con un orden estricto, dos elementos empatados no cumplen `menor?` en ningún sentido. Por eso la
condición de orden es «el siguiente no va antes»: así una lista con empates juntos cuenta como
ordenada, y lo que devuelve `sort` siempre pasa la prueba.

**B: una fábrica.** `verificador-de-orden` no recorre ninguna lista: devuelve una `lambda` que
espera la lista. La sustitución de `(verificador-de-orden >)` da

```scheme sin-ejecutar
(lambda (l) (ordenada-segun? > l))
```

con `menor?` ya reemplazado por `>`. Aplicarla a `'(2 5 7)` da `(ordenada-segun? > '(2 5 7))`, que es
`#f`. Una versión que falla es la que recibe la lista junto con el comparador,
`(define (verificador-de-orden menor? l) …)`: eso es `ordenada-segun?` otra vez, y
`(verificador-de-orden <)` da un error por falta de un argumento. Como lo fabricado no necesita
nombre, `(map (verificador-de-orden <) '((1 2) (2 1) () (5)))` verifica cuatro listas.

**C: la misma forma, con la pregunta al derecho.** `consecutivos-cumplen?` recorre los vecinos igual
que `ordenada-segun?`, pero cada par tiene que **cumplir** `rel`, y con el primero antes:
`(rel (car l) (cadr l))`. Con `<=`, los vecinos iguales pasan; con `<`, no. Una lista de un
elemento no tiene vecinos, y `rel` no se llega a aplicar: por eso una de las pruebas pasa una `rel`
que daría un error si se aplicara a un número.

::: solucion 5-3-11
:::

**D: un rango según el orden.** «Estar entre `bajo` y `alto`» se dice con `menor?` y negaciones: `x`
no va antes que `bajo`, y `alto` no va antes que `x`. Así las cotas quedan incluidas, como en
`(todos-entre? < 1 10 '(1 10 5))`. Con cadenas, `"mate"` está fuera del rango de `"c"` a `"m"`:
`(string<? "m" "mate")` es `#t`, porque `"m"` es un prefijo de `"mate"` y un prefijo va antes. Con `>`,
el «bajo» es el mayor: `(todos-entre? > 10 1 '(3 7))` es `#t`.

**Ambigüedades.** El enunciado pide un `menor?` estricto, como en el ejemplo del texto. Con uno no
estricto, `<=`, la misma `ordenada-segun?` rechaza los empates: `(ordenada-segun? <= '(1 1))` es
`#f`, porque `(<= 1 1)` es `#t` y la pregunta es si el segundo va antes que el primero. HtDP recibe
en cambio una comparación no estricta y pregunta si cada par la cumple: es `consecutivos-cumplen?`
con `<=`. Las dos formas dicen lo mismo con los argumentos adecuados: `(ordenada-segun? < l)` y
`(consecutivos-cumplen? <= l)`. En la fuente de C, la función devuelve el predicado; aquí recibe la
lista, y el predicado se fabrica con una sección: `(seccion-izquierda consecutivos-cumplen? rel)`.
Los ejercicios 1-8-23 y 3-7-21 escribieron un `todos-entre?` solo para números, con `<=`; este recibe
el orden.

**Otras soluciones.** `ordenada-segun?` es un caso de `consecutivos-cumplen?`: cada par de vecinos
cumple «el segundo no va antes que el primero». Y `todos-entre?` pregunta si cada lista
`(bajo x alto)` está ordenada.

::: solucion 5-3-11 con-consecutivos
:::

Con `map` de dos listas (sección 5.1), los vecinos se aparean sin recursión: los elementos sin el
último, con los del `cdr`. Las dos listas tienen que tener el mismo largo, porque R5RS no define
`map` con listas de largos distintos; por eso se quita el último. La lista de respuestas no tiene que
tener ningún `#f`, y `member` lo busca.

::: solucion 5-3-11 con-map
:::

**Referencias.** El orden estricto y el comparador como argumento son del ejemplo
5-3-ordenar-con-comparador; el ordenamiento por inserción, de la sección 3.6. La pregunta «¿todos
los elementos cumplen?» tiene nombre propio en la sección 5.4, `todos?`, y con ella
`todos-entre?` es una línea.

## Ejercicio 5-3-12 — Números que se verifican solos {#ejercicio-5-3-12}

::: solucion 5-3-12
:::

**Ejemplos primero.** El código de libro `(9 5 0 4 7 1 3 8 2 3)`, leído desde la derecha, tiene un 3
en la posición 1, un 2 en la 2, un 8 en la 3, y así hasta el 9 de la posición 10. Con
$f(i, d) = i \cdot d$:

$$1 \cdot 3 + 2 \cdot 2 + 3 \cdot 8 + 4 \cdot 3 + 5 \cdot 1 + 6 \cdot 7 + 7 \cdot 4 + 8 \cdot 0 + 9 \cdot 5 + 10 \cdot 9 = 253 = 11 \cdot 23$$

y el código es válido. Si se intercambian el 7 y el 1 de las posiciones 6 y 5, sus pesos cambian:
la suma pasa a 247, que no es múltiplo de 11, y el error se detecta.

| Llamada | Valor |
|---|---|
| `(suma-de-cifras-divisible-por-17? '(8 9))` | `#t` |
| `(suma-de-cifras-divisible-por-17? '(9 9 9 8))` | `#f` (35) |
| `((verificador (lambda (i d) d) 3) '(1 2 4))` | `#f` (7) |
| `((verificador (lambda (i d) (if (= i 1) d 0)) 10) '(3 0))` | `#t`: solo cuenta el 0 de la derecha |
| `(isbn-valido? '(9 5 0 4 1 7 3 8 2 3))` | `#f` (247) |

**A.** Es la suma de las cifras, con `apply +` de la sección 5.1, y la pregunta de siempre por la
divisibilidad: `(= 0 (remainder suma 17))`. No hace falta ninguna fábrica.

**B. Primero, con todos los datos juntos.** El paso intermedio es la función de primer orden que
recibe $f$, $m$ y el número a la vez:

```scheme sin-ejecutar
(define (valido? f m cifras)
  (= 0 (remainder (suma-desde f 1 (reverse cifras)) m)))
```

donde `suma-desde` suma `(f i d)` para cada cifra, con `i` desde 1. Las posiciones se cuentan desde
la derecha y la lista empieza por la izquierda: `reverse` la da vuelta, y la recursión sobre la lista
dada vuelta sube `i` de a uno. Los cuatro pasos del diseño: con `(3 2 1)` (el número 123 dado vuelta)
y la posición 1, la suma es $f(1, 3) + f(2, 2) + f(3, 1)$; la estructura es una cifra y el resto; el
resto da $f(2, 2) + f(3, 1)$, que es la suma **desde la posición 2**; se combina sumándole
$f(1, 3)$. Por eso la llamada recursiva es `(suma-desde (+ i 1) (cdr cifras-al-reves))`.

**Después, de a uno.** `verificador` recibe solo $f$ y $m$, y devuelve la `lambda` que espera el
número. Esta versión falla:

```scheme sin-ejecutar
(define (verificador f m cifras)
  (= 0 (remainder (suma-desde f 1 (reverse cifras)) m)))
```

Devuelve el valor, no la función: `(verificador * 11)` da un error, porque faltan las cifras, y
`isbn-valido?` no se puede definir. La solución pone la `lambda` en el lugar del cuerpo, y deja
`suma-desde` como definición interna, que ve a `f` sin recibirla.

**La sustitución, a la vista.** `(verificador * 11)` reemplaza `f` por `*` y `m` por 11 y devuelve

```scheme sin-ejecutar
(lambda (cifras)
  (= 0 (remainder (suma-desde 1 (reverse cifras)) 11)))
```

donde `suma-desde` multiplica cada cifra por su posición. Ese procedimiento es `isbn-valido?`: la
línea de C le da nombre y nada más. Solo al aplicarlo a una lista se da vuelta la lista y
se suma. La prueba con dos verificadores a la vez muestra que cada uno conserva su $f$ y su $m$.

**Ambigüedades.**

- **El orden de la lista.** El enunciado fija el orden en que se lee el número, como lo escribe
  `cifras` del ejercicio 3-6-43, y las posiciones desde la derecha, como el libro y la cátedra. Con
  la lista al revés (como los enteros grandes de 3-4-32) no haría falta `reverse`, pero el número
  se leería al revés.
- **Por qué una lista y no un número.** La cátedra recibe el número entero, y saca las cifras con
  `quotient` y `remainder` (como `suma-de-cifras` del ejercicio 1-8-46). La lista admite la X del
  código de libro como un 10, que en un entero no cabe en una cifra: el libro avisa que su versión
  con enteros falla con esos códigos, que son uno de cada once.
- **La lista vacía** da suma 0, que es divisible por cualquier $m$: es válida. Las pruebas no la usan.

**Otras soluciones.**

::: solucion 5-3-12 por-largo
:::

Sin `reverse`: la primera cifra de la lista está en la posición que es el largo de la lista, porque
las posiciones se cuentan desde la derecha. Cada paso llama a `length`, que recorre lo que falta: el
costo pasa a ser cuadrático (sección 3.10), sin importancia con diez cifras. Esta alternativa escribe
además A con `verificador`: la suma de las cifras es el caso $f(i, d) = d$, $m = 17$.

::: solucion 5-3-12 con-map
:::

Sin recursión sobre las cifras: `map` con dos listas (sección 5.1) aplica $f$ a cada posición con su
cifra, y `apply +` suma los términos. `posiciones-hasta` arma la lista `(1 2 … n)`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si C está escrita en una línea con
`verificador` ni si A evita la fábrica.

**Referencias.** El planteo es el de *Concrete Abstractions*, sección 5.4, y `armaVerificador` de la
cátedra (números autoverificables, FRSF 2023). El ejercicio 5-3-13 usa este `verificador` para los
códigos de barras, las tarjetas y los giros.

## Ejercicio 5-3-13 — Códigos de productos, tarjetas y giros {#ejercicio-5-3-13}

::: solucion 5-3-13
:::

**Ejemplos primero.** Con números cortos se hace la cuenta a mano:

| Llamada | Términos, desde la derecha | Suma | Valor |
|---|---|---|---|
| `(codigo-de-barras-valido? '(3 1))` | $1$, $3 \cdot 3$ | 10 | `#t` |
| `(codigo-de-barras-valido? '(1 3))` | $3$, $3 \cdot 1$ | 6 | `#f` |
| `(tarjeta-valida? '(5 9))` | $9$, $2 \cdot 5 - 9$ | 10 | `#t` |
| `(giro-valido? '(1 2 3))` | $-3$, $2$, $1$ | 0 | `#t` |
| `(giro-valido? '(3 2 1))` | $-1$, $2$, $3$ | 4 | `#f` |

**Lo que cambia es $f$.** Las tres definiciones son `verificador` aplicado a una $f$ y un $m$; el
trabajo está en escribir cada $f$ como una `lambda` de la posición y la cifra. «Si $i$ es par»
es `(odd? i)` al revés, y «en la posición 1» es `(= i 1)`. La de la tarjeta tiene tres casos, y
va mejor con `cond`.

**La sustitución, a la vista.** `codigo-de-barras-valido?` es el valor de
`(verificador (lambda (i d) (if (odd? i) d (* 3 d))) 10)`: la `lambda` de `verificador` con `f`
reemplazada por la de los pesos y `m` por 10. No hay que escribir ningún `define` con parámetros:
el valor ya es un procedimiento de una lista. Una versión que falla es

```scheme sin-ejecutar
(define (codigo-de-barras-valido? cifras)
  (verificador (lambda (i d) (if (odd? i) d (* 3 d))) 10))
```

que recibe las cifras y no las usa: devuelve el verificador en lugar de aplicarlo, y
`(codigo-de-barras-valido? '(3 1))` da un procedimiento, no `#t`. Si se quiere la forma con
parámetro, hay que aplicar lo fabricado: `((verificador …) cifras)`.

**El giro resta la cifra de la derecha.** La posición 1 es la del final de la lista, no la del
principio. Las pruebas con `(1 2 3)` y `(3 2 1)` separan las dos lecturas.

**Las preguntas.**

- **La prueba del nueve** suma las cifras sin pesos. Un intercambio deja la misma suma, y cambiar un
  0 por un 9 la sube en 9: con $m = 9$ ninguno de los dos se ve.
- **El código de barras** ve casi todos los intercambios de vecinas: con pesos 1 y 3, intercambiar
  $a$ y $b$ cambia la suma en $2(a - b)$, y eso es múltiplo de 10 solo si $a$ y $b$ difieren en 5.
  Así pasa el cuarto código de `codigos-de-barras` (el 1 y el 6).
- **La tarjeta** ve todos los intercambios de vecinas salvo el de un 0 y un 9, que suman 9 en
  cualquier orden (la prueba con `(0 9 …)`).
- **Quién se equivocó.** Lo que decide es si el número **leído** es válido. Si no lo es, el error es
  de quien lo leyó, aunque el vendedor lo haya cargado bien; si lo es y la carga no, el error es de
  quien cargó. Es la pregunta del libro: ante un número rechazado, el vendedor se disculpa, pero el
  verificador puede mostrar que el número que le dictaron ya estaba mal.
- **Los giros.** El cambio de un 0 por un 7 cambia la suma, y el intercambio no: de los dos giros
  mal escritos, el verificador ve solo uno. Por eso los otros sistemas usan pesos distintos en
  posiciones vecinas.

**Ambigüedades.** El libro da la regla de la tarjeta de otra manera: $2d$ si $d < 5$, y $2d + 1$ si
$d \geq 5$. Las dos reglas dan lo mismo para $d < 5$, y para $d \geq 5$ difieren en exactamente 10
($2d + 1$ contra $2d - 9$), que no cambia el resto de dividir por 10: aceptan los mismos números. La
segunda alternativa la usa. El libro tampoco dice qué es «la primera cifra» del giro: su fórmula,
$f(1, d_1) = -d_1$, usa la posición 1, que es la de la derecha.

**Otras soluciones.**

::: solucion 5-3-13 con-nombres
:::

Cada $f$ con nombre propio: `termino-de-barras`, `termino-de-tarjeta` y `termino-de-giro`. Se pueden
probar solas, como `(termino-de-tarjeta 2 7)`, que da 5.

::: solucion 5-3-13 como-el-libro
:::

La tarjeta con la regla del libro.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si cada verificador ocupa una línea
ni si está hecho con `verificador`.

**Referencias.** `verificador` es la fábrica del ejercicio 5-3-12. Los tres sistemas son los
ejercicios 5.12 a 5.14 de *Concrete Abstractions*, con números inventados.

## Ejercicio 5-3-14 — Una fábrica de fábricas {#ejercicio-5-3-14}

**Ejemplos primero.** `fabricante` se aplica tres veces: a la operación, a `k` y a `x`.

| Llamada | Lo que da | Valor |
|---|---|---|
| `(fabricante *)` | la fábrica de multiplicadores | un procedimiento |
| `((fabricante *) 3)` | el triple | un procedimiento |
| `(((fabricante *) 3) 7)` | `(* 7 3)` | 21 |
| `(((fabricante expt) 3) 2)` | `(expt 2 3)` | 8 |
| `(((fabricante -) 1) 10)` | `(- 10 1)` | 9 |
| `(((fabricante cons) '(b c)) 'a)` | `(cons 'a '(b c))` | `(a b c)` |

**La receta de abstracción.** Se ponen las dos fábricas una al lado de la otra y se marca lo que
cambia:

| | Recibe | Devuelve |
|---|---|---|
| `multiplicador` | `k` | `(lambda (x) (* k x))` |
| `elevador-a` | `n` | `(lambda (x) (expt x n))` |

Cambia la operación, `*` o `expt`: esa es el parámetro nuevo. Pero también cambia el lugar del dato
fijo: en `multiplicador` va primero y en `elevador-a`, segundo. Para el producto da lo mismo, porque
es conmutativo; para la potencia no. Por eso el enunciado fija el orden de `expt`, `(op x k)`, y
`multiplicador` queda como `(lambda (x) (* x k))`, que da los mismos valores.

**La sustitución a la vista**, en tres pasos, uno por cada aplicación:

```scheme
(define (fabricante op)
  (lambda (k)
    (lambda (x) (op x k))))

(((fabricante expt) 3) 2)                        ; ⇒ 8
(((lambda (k) (lambda (x) (expt x k))) 3) 2)     ; ⇒ 8
((lambda (x) (expt x 3)) 2)                      ; ⇒ 8
(expt 2 3)                                       ; ⇒ 8
```

Cada aplicación consume una `lambda` y reemplaza un parámetro: primero `op` por `expt`, después `k`
por 3, al final `x` por 2.

**Las versiones intermedias que fallan.** La que tiene una `lambda` de menos,
`(define (fabricante op) (lambda (k x) (op x k)))`, devuelve una función de dos argumentos, no una
fábrica: `((fabricante *) 3)` da error por un argumento de menos, y `((fabricante *) 3 7)` da 21 en
lugar del error que espera la prueba. La que pone `(op k x)` pasa todas las pruebas de `*` y de `+`,
y falla en las de `expt`, `-`, `/` y `cons`: `((restador 1) 10)` daría −9.

**B. Cada fábrica en una línea.** `(define multiplicador (fabricante *))` se escribe sin paréntesis
alrededor del nombre: el valor de `multiplicador` es lo que devuelve `(fabricante *)`, que ya es una
fábrica. Con `cons`, el dato fijo es la lista y el argumento libre se le antepone:
`(map (antepuesto-a '()) '(a b))` es `((a) (b))`, lo mismo que `(seccion-derecha cons '())` del
ejemplo [5-3-secciones](./seccion-5-3.md).

::: solucion 5-3-14
:::

**`fabricante` y `currificar`.** `currificar`, del ejemplo [5-3-currificar](./seccion-5-3.md),
también recibe una operación de dos argumentos y la devuelve con los argumentos de a uno. La
diferencia es el orden: `(((currificar op) a) b)` es `(op a b)`, y `(((fabricante op) a) b)` es
`(op b a)`. Con `*` y `+` dan lo mismo; con `expt`, no:

```scheme
(define (currificar f)
  (lambda (x)
    (lambda (y) (f x y))))

(define (fabricante op)
  (lambda (k)
    (lambda (x) (op x k))))

(((currificar expt) 3) 2)                        ; ⇒ 9
(((fabricante expt) 3) 2)                        ; ⇒ 8
(((currificar *) 3) 2)                           ; ⇒ 6
(((fabricante *) 3) 2)                           ; ⇒ 6
```

Así que `fabricante` es `currificar` de la operación con los argumentos volteados, como muestra la
alternativa `volteada`.

**Lo que Verificar no ve.** Que las cinco de B se escriban con `fabricante` y en una línea: las
pruebas comparan valores.

**Otras soluciones.** Lo que fabrica la fábrica fija el segundo argumento de `op`: es una sección
derecha.

::: solucion 5-3-14 con-seccion
:::

Con `currificar` y `voltear`, la función que intercambia los dos argumentos de otra (ejercicio
5-3-04):

::: solucion 5-3-14 volteada
:::

La alternativa `con-seccion` dice que `(fabricante op)` es `(lambda (k) (seccion-derecha op k))`:
`seccion-derecha` con sus dos argumentos recibidos de a uno. Eso es `seccion-derecha` currificada, y
`fabricante` se define sin escribir ninguna `lambda`:

::: solucion 5-3-14 en-una-linea
:::

**Referencias.** `multiplicador` está en el ejemplo [5-3-fabricas](./seccion-5-3.md), `elevador-a`
en el ejercicio 5-3-07, `sumador` en el ejemplo 1-7-sumador, y `currificar` y `seccion-derecha` en
los ejemplos [5-3-currificar](./seccion-5-3.md) y [5-3-secciones](./seccion-5-3.md).

## Ejercicio 5-3-15 — Reemplazadores, buscadores y escondedores {#ejercicio-5-3-15}

::: solucion 5-3-15
:::

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((reemplazador 6 7) '(2 4 6 8 2 4 6))` | `(2 4 7 8 2 4 7)` |
| `((reemplazador 'a 'z) '((a) a))` | `((a) z)`: la `a` de la sublista no se mira |
| `((buscador 'z) '(c a s a))` | `#f` |
| `((escondedor 4) '(4 1 4))` | `((escondido 4) 1 (escondido 4))` |
| `((buscador 1) ((escondedor 4) '(4 1 4)))` | `1`: el escondedor solo tapa el 4 |
| `(map (buscador-en-tabla precios) '(leche pan te))` | `(1500 1200 #f)`, con la tabla de las pruebas |

**A. Primero, con todos los datos juntos.** El paso intermedio es `reemplazado` del ejercicio
3-10-36, que recibe `viejo`, `nuevo` y la lista. La fábrica separa los argumentos: recibe los dos
primeros y devuelve la `lambda` que espera la lista. Esta versión falla:

```scheme sin-ejecutar
(define (reemplazador viejo nuevo)
  (map (lambda (y) (if (equal? y viejo) nuevo y)) l))
```

Usa una `l` que no es parámetro de nadie: `(reemplazador 'a 'o)` da el error de una variable no
definida. Falta la `lambda` que la recibe. La solución la pone, y adentro, `map` con la `lambda` que
decide qué va en lugar de cada elemento.

**La sustitución, a la vista.** `(reemplazador 'a 'o)` devuelve

```scheme sin-ejecutar
(lambda (l)
  (map (lambda (y) (if (equal? y 'a) 'o y)) l))
```

y al aplicarla a `(c a s a)`, `map` cambia cada `a` por una `o`. La prueba con dos reemplazadores a
la vez muestra que cada uno conserva su par de elementos.

**B.** `member`, de R5RS, da la cola que empieza en `x`, o `#f`: la `lambda` devuelve `x` en el
primer caso. Devolver `x` y no `#t` es lo que pide la fuente; sirve como respuesta de sí o no,
porque todo valor que no es `#f` es verdadero en un `if`.

**C. Esconder es reemplazar.** Esconder `x` es reemplazarlo por `(escondido x)`, y por eso C es una
sola línea: `(reemplazador x (list 'escondido x))`. Hace falta `list`: con
`(reemplazador x '(escondido x))` el reemplazo sería la lista con el **símbolo** `x`, y
`((escondedor 4) '(4))` daría `((escondido x))`.

**Se anulan.** Después de esconder, el buscador de `x` no encuentra `x`: lo que quedó en la lista es
`(escondido x)`, que no es igual a `x`. Los demás elementos se siguen encontrando, y lo escondido se
encuentra si se busca `(escondido x)`. Un reemplazador al revés lo destapa:
`((reemplazador '(escondido 4) 4) ((escondedor 4) l))` devuelve `l`, como muestra la última prueba
de C.

**D. Fijar la tabla en lugar de la clave.** `buscador` fija el elemento y espera la lista;
`buscador-en-tabla` fija la colección y espera lo que se busca. Son los dos lados de una búsqueda,
como las dos secciones de `pertenece?` del ejemplo 5-3-secciones. Con la tabla fija, el resultado es
la tabla convertida en función: se puede pasar a `map` con una lista de claves. Lo que se hace con el
valor y lo que se devuelve si la clave no está son los dos procedimientos de `busqueda-en-tabla`:
`(lambda (valor) valor)` y `(lambda () #f)`, como `telefono-de` del ejercicio 5-2-23.

**Ambigüedades.**

- **Palabras o listas.** La fuente reemplaza letras dentro de una palabra y esconde un número
  pegándole un `*` (`*4`). Con listas, la letra es un elemento, y el `*` se reemplaza por la lista
  `(escondido x)`.
- **Un `x` que es `#f`.** `((buscador #f) '(#f))` da `#f`, igual que si no estuviera: el valor no
  distingue los dos casos. Lo mismo pasa con un valor `#f` en la tabla de D. El ejercicio 5-2-23
  resuelve esa ambigüedad con dos procedimientos, uno para cada caso.
- **Los niveles.** Solo se mira el primer nivel. Reemplazar también dentro de las sublistas pide
  una recursión profunda, como las de las listas anidadas de la sección 4.5.

**Otras soluciones.**

::: solucion 5-3-15 recursiva
:::

La función devuelta tiene nombre, porque es una definición interna, y se llama a sí misma. No hace
falta volver a llamar a la fábrica para cada resto, como en `quienes-hacen` del ★ 5-3-01: `viejo` y
`nuevo` ya están fijos para todas las llamadas.

::: solucion 5-3-15 de-primer-orden
:::

Con `reemplazado` del ejercicio 3-10-36: la fábrica solo separa los argumentos.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si C está hecha con `reemplazador`
ni si D tiene recursión propia.

**Referencias.** La fuente son los ejercicios 3 y 6 de la clase 2 de prácticas de Alicante (2006).
`reemplazado` es del ejercicio 3-10-36; `busqueda-en-tabla`, del 5-2-23, que la escribió a partir de
`figura?` y `telefono-de` del 3-9-14: aquí la búsqueda en la tabla se **devuelve**, en lugar de
hacerse. La sección 5.4 escribe `primero-que-cumple`, que generaliza `buscador` a un predicado.

## Ejercicio 5-3-16 — Quitar, currificado {#ejercicio-5-3-16}

**La tabla.** `quitador` recibe un argumento y devuelve un procedimiento de dos: cada fila pregunta
cuántos argumentos llegan en cada paso, y con qué prueba se compara. Como en el ejercicio 5-1-10,
`eq?` se usa solo con símbolos y con pares: entre dos números, o entre dos cadenas escritas en el
programa, su valor depende de la implementación (sección 3.6).

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((quitador =) 5 '(6 2 5 3))` | `(6 2 3)` |
| `((quitador eq?) 'pan '(queso pan vino pan))` | `(queso vino pan)` |
| `((quitador <) 5 '(7 9 1 2))` | `(7 9 2)` |
| `(quitado-numero 2 '(1 2.0 2))` | `(1 2)` |
| `(sin-primero 2 '(1 2.0 2))` | `(1 2.0)` |
| `(quitado-primero-que even? '(3 8 5 4))` | `(3 5 4)` |

**A. Qué devuelve `quitador`.** Por sustitución, `(quitador =)` es la `lambda` del cuerpo con
`prueba` reemplazada por `=`:

```scheme sin-ejecutar
(lambda (x l)
  (cond ((null? l) '())
        ((= (car l) x) (cdr l))
        (else (cons (car l) ...))))
```

Al aplicarla a `5` y a `(6 2 5 3)`, el primer elemento, 6, no es igual a 5: queda adelante, y el
hueco tiene que dar `(2 3)`, el resto `(2 5 3)` sin el 5. Es lo mismo que se está calculando, con
la misma prueba, sobre una lista más corta. En el ejercicio 5-1-10, eso era
`(quitado-segun prueba x (cdr l))`. Ahora la función que quita con `prueba` no tiene nombre propio:
es lo que devuelve `(quitador prueba)`. Se la pide y se la aplica, a `x` y al resto:
`((quitador prueba) x (cdr l))`.

**Dos versiones que fallan.**

- `(quitador prueba x (cdr l))` le da tres argumentos a `quitador`, que recibe uno: es un error de
  aridad en cuanto el primer elemento no es el buscado. Es la tercera fila de la tabla.
- `((quitador prueba) (cdr l))` pide bien la función, pero le pasa un solo argumento, y la función
  espera dos: falta `x`, que es la cuarta fila.

**B. Nombrar lo que devuelve `quitador`.** `(quitador =)` ya es la función de `x` y de la lista:
alcanza con darle un nombre, con el `define` sin paréntesis alrededor del nombre, como
`(define doble (multiplicador 2))` en el ejemplo 5-3-fabricas. No hace falta escribir los
parámetros: *The Little Schemer* lo pregunta, y responde que el nombre ni siquiera es necesario,
porque `((quitador eq?) 'pan l)` hace lo mismo sin él.

Una versión que falla: `(define (quitado-numero) (quitador =))`, con paréntesis, define una función
**sin argumentos** que devuelve el quitador. `(quitado-numero 2 '(1 2))` es un error de aridad, y
para usarla habría que escribir `((quitado-numero) 2 '(1 2))`.

Las tres comparan distinto: `quitado-numero` con `=`, que da a `2.0` por igual a `2`;
`quitado-simbolo` con `eq?`, que pregunta si es **el mismo** valor; `sin-primero` con `equal?`, que
compara listas elemento a elemento y distingue un exacto de un inexacto. `sin-primero` es la de la
sección 3.2, ahora en una línea.

**C. El predicado ya fijado.** `quitado-primero-que` tiene las tres cláusulas de siempre, pero la
pregunta es `(p (car l))`, con un argumento: el valor con el que se compara viaja adentro de `p`.
*The Little Schemer* llega a esta forma cuando nota que la prueba y el valor no cambian en toda la
recursión, y se pueden juntar en una sola función, como la que fabrica `igual-a`.

::: solucion 5-3-16
:::

**Ambigüedades.** El orden de los argumentos de la prueba no importa para `=`, `eq?` ni `equal?`,
pero sí para `<`: el enunciado lo fija como en el ejercicio 5-1-10, el elemento primero, y por eso
`((quitador <) 5 l)` quita el primer elemento **menor** que 5. `igual-a` compara en el otro orden,
`(equal? x y)`, y da lo mismo porque `equal?` es simétrica.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A llama a `quitado-segun` (que
el bloque no trae: habría que escribirla), ni si las tres de B están escritas con `quitador`.

**Otras soluciones.** `quitador` vuelve a llamarse en cada paso de la recursión, y cada vez arma una
función nueva con la misma prueba. La función que devuelve puede tener nombre, con un `define`
interno, y llamarse a sí misma: ve a `prueba` sin recibirla, como `aplicada-si` en el ejemplo
5-3-aplica-si.

::: solucion 5-3-16 con-auxiliar
:::

La prueba con `x` fijo a la derecha, `(seccion-derecha prueba x)`, es un predicado de un argumento,
el elemento: `quitador` solo tiene que armarlo y pasárselo a `quitado-primero-que`. Y `sin-primero`
se escribe con `igual-a`, el predicado ya fijado de *The Little Schemer*: la misma idea con
`equal?` adentro.

::: solucion 5-3-16 con-predicado-fijo
:::

::: haskell
```haskell
deleteBy :: (a -> a -> Bool) -> a -> [a] -> [a]
delete   :: Eq a => a -> [a] -> [a]
delete = deleteBy (==)
```

En Haskell toda función está currificada: `deleteBy` recibe la igualdad, el valor y la lista de a
uno, y `deleteBy (==)` ya es la función de los otros dos, como `(quitador equal?)`. `delete`, la de
la biblioteca, se define así, en una línea.
:::

**Referencias.** `quitado-segun` es del ejercicio 5-1-10, cuya solución anunció este paso;
`sin-primero` y `pertenece?` son de la sección 3.2, y `eq?`, `eqv?`, `equal?` y `=`, comparadas, de
la 3.6. `igual-a` y `mayor-que` son del ejemplo 5-3-fabricas, y `seccion-derecha`, de
5-3-secciones. `quitado-primero-que` quita el **primero** que cumple `p`; quitar **todos** los que
lo cumplen es quedarse con los que no lo cumplen, `rechazados` del ejercicio 5-4-01, que se escribe
con `filtrar`.

## Ejercicio 5-3-17 — Secciones en lugar de lambda {#ejercicio-5-3-17}

**Cuándo una `lambda` es una sección.** `(lambda (x) (op a x))` es `(seccion-izquierda op a)`, y
`(lambda (x) (op x a))` es `(seccion-derecha op a)`. Para reconocerlas, se miran tres cosas en el
cuerpo de la `lambda`:

1. es **una sola llamada**, a una función de **dos** argumentos;
2. el parámetro es **uno de esos dos argumentos**, tal cual, no metido dentro de otra llamada;
3. el **otro** argumento no depende del parámetro: es un valor fijo.

El lado de la sección es el lado donde queda el valor fijo: a la izquierda del parámetro, sección
izquierda; a la derecha, sección derecha.

| `lambda` de 5-2-05 | Sección |
|---|---|
| `(lambda (x) (+ x 1/2))` | `(seccion-derecha + 1/2)` |
| `(lambda (g) (/ g 180))` | `(seccion-derecha / 180)` |
| `(lambda (x) (>= x 0))` | `(seccion-derecha >= 0)` |
| `(lambda (x) (list x))` | `(seccion-derecha cons '())`, o `list` sola |
| `(lambda (c) (sin-primero 'a c))` | `(seccion-izquierda sin-primero 'a)` |
| `(lambda (s) (list-ref s 1))` | `(seccion-derecha list-ref 1)` |

La sustitución confirma cada fila: `((seccion-derecha / 180) 90)` es `((lambda (x) (/ x 180)) 90)`,
que es `(/ 90 180)`, `1/2`.

**Dos niveles de `map`.** En G, la `lambda` de afuera es
`(lambda (fila) (map (lambda (x) (/ 1 x)) fila))`. Su cuerpo es una sola llamada, a `map`, que es una
función de dos argumentos; el parámetro `fila` es el segundo, y el primero, una función, no depende
de `fila`. Las tres condiciones se cumplen: es `(seccion-izquierda map …)`, donde `…` es la `lambda`
de adentro, que a su vez es la sección `(seccion-izquierda / 1)`. Dos niveles de `map` no impiden las
secciones: la de adentro va como argumento fijo de la de afuera.

::: solucion 5-3-17
:::

**Lo que no se puede.**

- **La variable aparece dos veces.** `(lambda (x) (cons x x))` no cumple la condición 3: el otro
  argumento también es `x`. Ninguna sección pone el mismo valor en los dos lugares; `doblador`, del
  ejemplo [5-3-fabricas](./seccion-5-3.md), sí: `(doblador cons)`.
- **La variable está dentro de otra llamada.** En `(lambda (x) (* 2 (+ x 1)))`, el argumento de `*`
  es `(+ x 1)`, no `x`: no cumple la condición 2. Son dos secciones, `(seccion-izquierda + 1)` y
  después `(seccion-izquierda * 2)`, aplicadas una a continuación de la otra: eso es componerlas, y
  la composición llega en la sección 5.5.
- **Fija dos argumentos.** `(lambda (t) (valor-de 'mate t 'no-hay))` llama a una función de **tres**
  argumentos y fija dos: no cumple la condición 1. Las secciones son para funciones de dos.

**Fijar los otros argumentos de `valor-de`.** El ejercicio 5-2-20 anticipó que fijar argumentos de
`valor-de` para quedarse con una función de uno es currificar. Una sección no alcanza, pero se puede
escribir a mano la versión currificada que hace falta, como `suma-c` en el ejemplo
[5-3-currificar](./seccion-5-3.md): una fábrica que recibe la clave y el valor por omisión, y
devuelve la función que espera la tabla.

```scheme
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define (valor-de-c clave por-omision)
  (lambda (tabla) (valor-de clave tabla por-omision)))

(map (valor-de-c 'mate 'no-hay)
     '(((mate . 900) (pan . 1500)) ((pan . 1600)) ((mate . 950))))
```

La `lambda` sigue ahí, pero escrita una sola vez, dentro de la fábrica: cada uso es
`(valor-de-c clave por-omision)`, sin `lambda`. El ejercicio 5-3-28 escribe una fábrica general que
fija los argumentos de las posiciones que se le digan, de una función con cualquier cantidad de
argumentos: con ella, la `lambda` de esta fila es
`(parcialmente-aplicada valor-de '(0 2) '(mate no-hay))`.

**Ambigüedades.** Con `+`, `*`, `char=?` y las demás operaciones conmutativas, la sección del otro
lado da los mismos valores: en la parte A las dos se aceptan, porque se comparan valores. En la parte
B se clasifica la `lambda` tal como está escrita.

**Lo que Verificar no ve.** En la parte A, una `lambda` o el resultado escrito a mano también dan ✓:
que la respuesta sea una sección se revisa leyendo.

**Referencias.** Las `lambda` son las del ejercicio [5-2-05](./soluciones-5-2.md#ejercicio-5-2-05),
de MacLennan (ejercicios 6.24 a 6.29); la tabla de secciones, el ejemplo
[5-3-secciones](./seccion-5-3.md). La sección 5.5 escribe con `componer` las que tienen la variable
dentro de otra llamada.

## Ejercicio 5-3-18 — Ordenar según un criterio {#ejercicio-5-3-18}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(insertado-en-orden-segun > 5 '(9 4 1))` | `(9 5 4 1)` |
| `(ordenada-por-insercion-segun string<? '("el" "gato" "come"))` | `("come" "el" "gato")` |
| `(carta-menor? '(12 . oro) '(1 . copa))` | `#t` |
| `(valor-extremo < '(2 3 1 0 9))` | `0` |
| `((ordenador-generico >) '(2 1 3))` | `(3 2 1)` |
| `((ordenador-por abs <) '(-5 2 -1 4))` | `(-1 2 4 -5)` |

**A: el orden, como argumento.** En el ejemplo 3-6-insercion, `insertado-en-orden` pregunta
`(<= x (car l))`: si `x` puede ir delante del primero. Con un orden estricto `menor?`, «`x` no es
mayor que el primero» se dice «el primero no va antes que `x`»: `(not (menor? (car l) x))`. Lo demás
no cambia, salvo que `menor?` pasa sin cambios en cada llamada recursiva. Con `<`, las dos funciones
dan lo mismo que las de la sección 3.6.

**Dónde va un empatado.** Con la pregunta al revés, `(menor? x (car l))`, el resultado con números es
el mismo, pero `x` pasa por detrás de los que empatan con él:

```scheme
(define (insertado-en-orden-segun menor? x l)
  (cond ((null? l) (list x))
        ((menor? x (car l)) (cons x l))
        (else (cons (car l) (insertado-en-orden-segun menor? x (cdr l))))))

(insertado-en-orden-segun (lambda (p q) (< (cdr p) (cdr q)))
                          '(x . 2)
                          '((a . 1) (b . 2) (c . 3)))
; ((a . 1) (b . 2) (x . 2) (c . 3)): x quedó detrás de b
```

`ordenada-por-insercion-segun` inserta el **primero** de la lista en el resto ya ordenado. Los que
empatan con él venían después en la lista, y para que el orden sea estable tiene que quedar delante
de ellos. Por eso la pregunta es «¿el primero del resto no va antes que `x`?». Con los pares
`((3 . 4) (1 . 1) (2 . 5) (0 . 2))` ordenados por su suma, `(3 . 4)` y `(2 . 5)` suman 7 y quedan
en el orden en que venían.

**B: un comparador de dos niveles.** Las cartas se comparan primero por el palo, con la posición en
`palos`, y solo si el palo es el mismo, por el valor. `posicion` traduce cada palo a un número, y
el `or` dice las dos maneras de ir antes. `mano-ordenada` no tiene recursión propia: es
`ordenada-por-insercion-segun` con `carta-menor?` como argumento, sin aplicarla.

**C: el parcial de la cátedra.** `valor-extremo` es una recursión sobre la lista no vacía: el
extremo del resto compite con el primero, y si `(criterio (car l) r)` vale, gana el primero. Con
`<`, el extremo es el menor; con `>`, el mayor; con `char>=?`, el carácter más alto. Es casi
`extremo-segun` del ejercicio 5-2-12, que pregunta al revés, si el del resto es mejor que el primero:
las dos eligen el mismo valor, salvo entre empatados. `ordenador-generico` es el ordenamiento por
selección: el extremo va primero, y detrás va lo que queda, `(sin-primero e l)`, ordenado igual. Como
`ordenador-generico` es una fábrica, la recursión no puede llamar a `ordenador-generico` con la
lista; va en una función interna, `ordenada`, que ve a `criterio`, y la fábrica la devuelve. La
sustitución de `(ordenador-generico >)` da `ordenada` con `criterio` reemplazado por `>`.

**D: una fábrica de ordenadores.** La sustitución de `(ordenador-por abs <)` da

```scheme sin-ejecutar
(lambda (l)
  (sort l (lambda (x y) (< (abs x) (abs y)))))
```

y aplicarla a `'(-5 2 -1 4)` ordena por valor absoluto. `inventario-por-ganancia` fabrica el
ordenador con una `lambda` como clave (la ganancia de cada artículo) y `>`, y lo aplica al
inventario. Una versión que falla devuelve el ordenador en lugar de aplicarlo:
`(ordenador-por ganancia >)` sin el inventario da un procedimiento, no una lista.

::: solucion 5-3-18
:::

**Ambigüedades.** El `criterio` de C viene de la cátedra, que lo usa estricto (`<`, `>`) y no
estricto (`char<=?`, `<=`). Con uno estricto y dos elementos empatados, ningún elemento cumple el
criterio frente a todos los demás: `(valor-extremo < '(1 1))` devuelve igual un `1`, el último. Con
uno no estricto, el extremo es el primero de los empatados, y `ordenador-generico` es estable. El
orden del inventario no lo fija la fuente: aquí va de la mayor ganancia a la menor. La firma de E va
con el comparador primero, como en todas las funciones del curso; HtDP lo pone segundo, como `sort`.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `mano-ordenada` con `sort`, un
`ordenador-por` con el orden por inserción o un `ordenador-generico` sin `valor-extremo` pasan
igual.

**Otras soluciones.** Sin `sort`, `ordenador-por` se arma con el orden por inserción de A, que también
es estable; la ganancia, con nombre, es la clave.

::: solucion 5-3-18 con-insercion
:::

En `ordenador-por`, el comparador calcula la clave de cada elemento cada vez que lo compara. Si la
clave cuesta, conviene calcularla una vez por elemento: se arma el par `(clave . elemento)`, se
ordenan los pares por su `car` y se les quita la clave, como en la alternativa decorada del ★ 5-3-02.
Las cartas, por su lado, se pueden comparar por un solo número: 12 valores por palo.

::: solucion 5-3-18 decorada
:::

**Referencias.** El orden por inserción es del ejemplo 3-6-insercion, y el ejercicio 5-2-26 lo
escribió con la comparación como parámetro en su alternativa con inserción. Allí `menor?` es un
comparador único para números, caracteres, cadenas y talles, y `ordenada` es `(sort l menor?)`.
`ordenador-por` es la función que devuelve la función que ordena que esa solución anunciaba:
`(ordenador-por (lambda (x) x) menor?)` es la `ordenada` de 5-2-26, y
`(ordenador-por (lambda (x) x) mayor?)`, su `ordenada-al-reves`. El ejemplo
5-3-ordenar-con-comparador fabricó un ordenador con una sección, `(seccion-derecha sort string<?)`.
El ordenamiento por inserción con orden genérico vuelve en el ejercicio 5-8-25.

## Ejercicio 5-3-19 — Fusión guiada por un predicado {#ejercicio-5-3-19}

**Ejemplos primero.** Con las ventas `(1010 200)`, `(1005 200)`, `(1010 100)` y `(1020 50)`, y las
compras `(1005 100)`, `(1005 100)`, `(1010 300)` y `(1015 80)` (precio y acciones):

| Llamada | Valor |
|---|---|
| `(union-ordenada-segun < '(1 2 3) '(2 3 4))` | `(1 2 3 4)` |
| `(union-ordenada-segun string<? '("ajo" "pan") '("pan" "té"))` | `("ajo" "pan" "té")` |
| `(fusion-segun equal? (lambda (x y) x) '(a b c) '(a z c))` | `(a c)` |
| `(precios-operados ventas compras)` | `(1005 1010)` |
| `(acciones-operadas ventas compras)` | `(100 100)` |
| `(monto-operado ventas compras)` | `201500` |

**A: tres casos en lugar de dos.** `mezcla-segun`, del ejemplo, compara los dos primeros una vez:
si el de `b` va antes, pasa el de `b`; si no, el de `a`. Para descartar repetidos hacen falta tres
casos, como en `union-ordenada` de la sección 3.8: el de `a` va antes, el de `b` va antes, o
**ninguno** va antes que el otro. Con `menor?` no hay un `=`, y el empate se reconoce por
descarte, en el `else`: se pone el de `a` y avanzan las dos listas. Usar `mezcla-segun` tal como está
deja los dos empatados juntos:

```scheme
(define (mezcla-segun menor? a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((menor? (car b) (car a))
         (cons (car b) (mezcla-segun menor? a (cdr b))))
        (else (cons (car a) (mezcla-segun menor? (cdr a) b)))))

(mezcla-segun < '(1 2 3) '(2 3 4))   ; (1 2 2 3 3 4): repetidos
```

**B: una fusión que no ordena.** `fusion-segun` es el `merge2` del problema de 6.001: no compara
para ordenar, sino que recorre las dos listas a la par, como `map` de dos listas. De `map` tiene `f`,
que arma un elemento con un par; de un filtro tiene `p`, que decide si el par entra. El diseño en
cuatro pasos, con `(fusion-segun < cons '(1 5 2) '(3 4 9))`: los primeros son `1` y `3`, y los
restos, `(5 2)` y `(4 9)`; la fusión de los restos es `((2 . 9))`; como `(< 1 3)` vale, se antepone
`(cons 1 3)`. Si el par no cumple `p`, el resultado es solo el de los restos.

**C: el mismo recorrido, cuatro veces.** Las cuatro funciones del mercado usan `hay-operacion?` como
`p` y cambian solo `f`: el precio de venta, la menor de las cantidades, o el producto de los dos. El
total y el monto suman una lista con `apply +`, de la sección 5.1. Ninguna necesita recursión
propia: la pone `fusion-segun`.

::: solucion 5-3-19
:::

**Ambigüedades.** La fuente no dice cuántas acciones cambian de mano en una operación; aquí, la menor
de las dos cantidades, porque nadie vende ni compra más de lo que ofreció. Tampoco dice qué pasa si
la compra paga **más** que la venta: se opera al precio de venta, como en `ticker-prices` de la
fuente. Las listas de B tienen el mismo largo: si `b` es más corta, `(car b)` da error; R5RS tampoco
define `map` con listas de largos distintos. En A, la unión supone que cada lista ya está ordenada y
sin empatados; si `a` trae dos empatados, el resultado también los trae.

**Otras soluciones.** A es `mezcla-segun` seguida de quitar los empatados que quedan juntos, dejando
el primero de cada tramo, que es el de `a`. B es un `map` de dos listas en el que cada par da una
lista de cero o un elemento, y `apply append` las junta, como en la sección 5.2. Y el monto sale de
las dos listas de C, multiplicadas posición a posición con `map`.

::: solucion 5-3-19 con-map
:::

**Referencias.** `mezcla-segun` es del ejemplo 5-3-ordenar-con-comparador, y `union-ordenada`, del
ejemplo 3-8-ordenados; `sin-empatados-seguidos` hace con un orden lo que `sin-repetidos-consecutivos`
(ejercicio 3-5-02) hace con `equal?`. `map` de dos listas es de la sección 5.1. La sección 5.4
separa la parte de filtro de `fusion-segun`: con `filtrar`, primero se eligen los pares y después
se les aplica `f`.

## Ejercicio 5-3-20 — Predicados que especifican una búsqueda {#ejercicio-5-3-20}

**Ejemplos primero.** Con `l` igual a `(a b c b)`:

| Llamada | Valor |
|---|---|
| `(member 'b l)` | `(b c b)` |
| `((especificacion-de-busqueda 'b l) '(b c b))` | `#t` |
| `((especificacion-de-busqueda 'b l) '(b))` | `#f`: es un sufijo que empieza con `b`, pero no el de la primera |
| `((especificacion-de-busqueda 'b l) '(c b))` | `#f`: no empieza con `b` |
| `((especificacion-de-busqueda 'z l) #f)` | `#t`: `z` no está |
| `(posicion 'b l)` | `1` |
| `((especificacion-de-indice 'b l) 1)` | `#t` |
| `((especificacion-de-indice 'b l) 3)` | `#f` |

La especificación no busca nada: recibe una respuesta ya calculada, por quien sea, y dice si es
aceptable.

**A. Primero, con todos los datos juntos.** La pregunta tiene tres datos, `x`, `l` y la respuesta
`r`, y se puede escribir primero como un predicado de primer orden, de tres argumentos. Los casos
salen de los datos: si `x` no está en `l`, la única respuesta correcta es `#f`, y `(not r)` lo
pregunta; si está, `r` tiene que cumplir cuatro condiciones.

1. Es un par: ni `#f` ni la lista vacía.
2. Su primer elemento es `x`.
3. Es un sufijo de `l`. Si `r` tiene un largo de `(length r)`, el único sufijo de ese largo es lo que
   queda de `l` después de sus `k` primeros elementos, con `k` igual a `(length l)` menos
   `(length r)`. `k` no puede ser negativo, porque un sufijo no puede ser más largo que `l`.
4. `x` no está entre esos `k` primeros: si estuviera, el sufijo de la primera aparición sería más
   largo.

```scheme sin-ejecutar
(define (busqueda-correcta? x l r)
  (if (pertenece? x l)
      (and (pair? r)
           (equal? (car r) x)
           (let ((k (- (length l) (length r))))
             (and (>= k 0)
                  (equal? (sin-los-primeros k l) r)
                  (not (pertenece? x (primeros k l))))))
      (not r)))
```

`and` se detiene en la primera condición falsa: si `r` no es un par, `(car r)` y `(length r)` no
llegan a evaluarse.

**Después, la fábrica.** `especificacion-de-busqueda` recibe `x` y `l`, y devuelve una `lambda` que
espera `r`, con el mismo cuerpo. `(especificacion-de-busqueda 'b '(a b c b))` es, por sustitución:

```scheme sin-ejecutar
(lambda (r)
  (if (pertenece? 'b '(a b c b))
      (and (pair? r)
           (equal? (car r) 'b)
           (let ((k (- (length '(a b c b)) (length r))))
             ...))
      (not r)))
```

Aplicada a `(b)`, `k` vale 3: lo que queda después de los tres primeros es `(b)`, igual a `r`, pero
los tres primeros, `(a b c)`, tienen una `b`. La respuesta es `#f`.

**Dos versiones que fallan.**

- La de primer orden con el nombre de la fábrica, `(define (especificacion-de-busqueda x l r) …)`,
  da un error de aridad en `((especificacion-de-busqueda 'c '(a b c d)) '(c d))`: recibe dos
  argumentos y espera tres.
- Sin la condición 4, la especificación acepta `(b)` como respuesta de buscar `b` en `(a b c b)`: un
  `member` que devolviera el sufijo de la **última** aparición la cumpliría. Una especificación que
  olvida una condición es demasiado permisiva, y nadie lo nota hasta que aparece una respuesta
  equivocada que la cumple.

**B.** Las mismas ideas con un número: si `x` está, `i` es un entero exacto, está entre 0 y el largo
menos uno, en esa posición está `x` (`list-ref`) y entre los `i` primeros no. El orden de las
condiciones importa: `(integer? i)` va primero, porque `(<= 0 i)` con `i` igual a `#f` es un error,
y `list-ref` recibe una posición que ya se sabe válida.

**C.** Las posiciones se juzgan de a una: `dentro-del-rectangulo` es otra fábrica, que recibe el
ancho y el alto y devuelve el predicado de una posición, y `todos-cumplen?`, del ejercicio 3-1-06,
lo aplica a todas. El largo se compara aparte, con `=`.

::: solucion 5-3-20
:::

**D. La especificación es incompleta.** `posiciones-malas` pone todas las posiciones en `(0 . 0)`, y
cumple la especificación con cualquier `n`, `ancho` y `alto`. La especificación mira **un**
resultado, y que las posiciones sean al azar no es una propiedad de un resultado: es una propiedad de
muchos, de cómo se reparten. *How to Design Programs* la llama incompleta por eso. Las de A y B, en
cambio, son completas: para cada `x` y cada `l` aceptan una sola respuesta, y una función que las
cumple con todos los datos es correcta.

**Ambigüedades.** Si `x` no está en `l`, la respuesta correcta es `#f` y no la lista vacía, aunque
las dos digan «no hay nada»: `member` responde `#f`. En C, el enunciado pide enteros: la posición
`(1/2 . 3)` está dentro del rectángulo, pero no es una posición de pantalla.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A y B llaman a `member` o a
`posicion`. Una especificación que calcula la respuesta y la compara pasa las mismas pruebas, como
muestra la primera de las otras soluciones.

**Otras soluciones.** La más corta compara con lo que dan `member` y `posicion`. Es correcta, pero
no es una especificación: si `member` tuviera un error, la especificación lo tendría también, y
juzgar a `member` con ella sería preguntarle si está de acuerdo consigo misma. En C, cada posición
da 1 si está dentro y 0 si no, y la suma, con `apply +`, tiene que ser `n`; no se puede escribir
`(apply and …)`, porque `and` es una forma especial y no un procedimiento. En D, otra lista mala:
las posiciones al azar, pero todas en la fila `y = 0`.

::: solucion 5-3-20 comparando
:::

**Referencias.** `pertenece?` es de la sección 3.2; `primeros` y `sin-los-primeros`, de la 3.3;
`posicion`, de la 1.8, e `indice`, que supone que `x` está, del ejercicio 3-2-07.
`sufijo-que-empieza-con`, del ejercicio 5-2-15, es la misma búsqueda que `member`. La sección 5.4
escribe `todos?`, que hace lo de `todos-cumplen?`. Ordenar tiene una especificación parecida: el
resultado está en orden y tiene los mismos elementos que la lista de partida; el ejercicio 5-3-11
escribe la primera mitad.

## Ejercicio 5-3-21 — Visitantes y comparadores currificados {#ejercicio-5-3-21}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(lista-visitada visitante-sin-negativos '(3 -1 0 -7 5))` | `(3 0 5)` |
| `(lista-visitada (crea-visitante (lambda () 0) +) '(4 5 6))` | `15` |
| `(((comparador-currificado <) 0) 5)` | `#f` |
| `(filtrada-segun string<? "m" '("sol" "ala" "luz"))` | `("ala" "luz")` |
| `(orden-entre string<? "pan" "ajo")` | `>` |
| `((comparacion-segun < libro-anio) 1950 zama)` | `<` |

**A: la recursión, una sola vez.** Toda recursión sobre una lista tiene dos casos: la lista vacía y
el par. `lista-visitada` escribe ese recorrido una vez, y lo que se hace en cada caso lo dice el
visitante. En el caso vacío, `(visitante-si-vacia v)` es una función sin argumentos, y para obtener
su resultado hay que llamarla: `((visitante-si-vacia v))`, con dos paréntesis. Una versión que
devuelve `(visitante-si-vacia v)` sin llamarla da un procedimiento al final de la lista, y el
`cons` del caso par lo pone dentro del resultado. En el caso par, `si-par` recibe el primero y el
resultado del resto, como la combinación del paso 4 del diseño de una recursión.

`visitante-sin-negativos` no es una función: es un registro hecho con `crea-visitante`. Para la
lista vacía, la lista vacía; para un par, el resultado del resto, con el primero adelante si no es
negativo.

**B: currificar con el segundo argumento primero.** `comparador-currificado` recibe `rel` y
devuelve una función que espera `y`; esa función devuelve otra, que espera `x`. La sustitución de
`((comparador-currificado <) 10)` da `(lambda (x) (< x 10))`, el predicado «menor que 10». Los
argumentos llegan en el orden en que se usan en la práctica: primero la relación, después el valor
fijo, al final el elemento. Por eso no es `currificar` del ejemplo 5-3-currificar, que fija primero
el **primer** argumento: `(((currificar <) 10) 5)` pregunta `(< 10 5)`.

**C: el filtro, como visitante.** `visitante-filtro` es `visitante-sin-negativos` con la pregunta
como argumento. `filtrada-segun` arma el predicado con B, el visitante con C, y recorre la lista con
A: ninguna de las tres funciones nuevas tiene recursión propia. `visitante-sin-negativos` es
`(visitante-filtro ((comparador-currificado >=) 0))`.

**D: la comparación de tres resultados, en una línea.** Con un orden estricto, `a` va antes que `b`
si `(menor? a b)`, va después si `(menor? b a)`, y si no pasa ninguna de las dos cosas, empatan. Eso
es `orden-entre`. `comparacion-segun` es una fábrica: devuelve una `lambda` de dos argumentos, `k` y
el registro, que compara `k` con la clave del registro. Su cuerpo es una línea. La sustitución de
`(comparacion-segun < libro-anio)` da

```scheme sin-ejecutar
(lambda (k registro) (orden-entre < k (libro-anio registro)))
```

que da lo mismo que `comparacion-de-anios` con cualquier año: una prueba lo comprueba con 1950,
1956 y 1960 frente a *Zama*, de 1956. Con `string<?` y `libro-titulo` sale la comparación por
título, y con `>`, la del orden de mayor a menor.

::: solucion 5-3-21
:::

**Ambigüedades.** La fuente no dice si `si-vacia` es un valor o una función sin argumentos; aquí es
una función, como pide el enunciado, para que las dos partes del visitante sean funciones. En B, el
orden de los argumentos de `rel` es `(rel x y)`, con `y` fijo: con el orden al revés,
`((comparador-currificado <) 0)` sería «0 es menor que x», el predicado de los positivos. Las
pruebas fijan el orden del enunciado.

**Otras soluciones.** `((comparador-currificado rel) y)` es la sección derecha de `rel` con `y`, del
ejemplo 5-3-secciones; con ella, `filtrada-segun` no necesita B. Y `comparacion-segun` se puede
escribir sin `orden-entre`, con el `cond` dentro de la `lambda`: deja de ser una línea, pero no
necesita un auxiliar.

::: solucion 5-3-21 con-secciones
:::

**Referencias.** Las barreras de registros son de la sección 4.1; `comparacion-de-anios`, del
ejercicio 4-3-06, y su uso como argumento, del ejercicio 5-1-29, que anunció esta comparación hecha
a partir de `menor?` y `clave`. `currificar` y las secciones son de los ejemplos de esta sección. El
filtro tiene nombre propio en la sección 5.4, `filtrar`, y el recorrido que el visitante escribe una
vez es el plegado de la sección 5.6: `lista-visitada` recibe en el visitante los mismos dos datos
que recibe `plegar-derecha`.

## Ejercicio 5-3-22 — Un cuento para completar {#ejercicio-5-3-22}

::: solucion 5-3-22
:::

**Ejemplos primero.** Con `almuerzo`, la plantilla `(el _sustantivo _adjetivo come _sustantivo)`:

| Llamada | Valor |
|---|---|
| `((completador almuerzo) '(perro pan) '(flaco))` | `(el perro flaco come pan)` |
| `((completador almuerzo) '(pan perro) '(flaco))` | `(el pan flaco come perro)` |
| `((completador '(nada que completar)) '() '())` | `(nada que completar)` |
| `((completador '()) '() '())` | `()` |

El segundo ejemplo muestra que el orden de los sustantivos importa: el primero va en la primera marca
de sustantivo.

**Los casos salen de la plantilla.** La plantilla vacía da el cuento vacío. Si no, su primer símbolo
es una marca de sustantivo, una de adjetivo o una palabra cualquiera. La palabra va tal cual; la
marca se cambia por la primera palabra de su lista, y esa palabra ya no está para las marcas que
siguen.

**Primero, con todos los datos juntos.** El paso intermedio es `completado`, que recibe la
plantilla y las dos listas (está en la alternativa `de-primer-orden`). Los cuatro pasos, con
`(el _sustantivo _adjetivo come _sustantivo)`, `(perro pan)` y `(flaco)`: la estructura es el
primer símbolo, `el`, y el resto de la plantilla; el resto, completado con las mismas listas, da
`(perro flaco come pan)`; se combina con `cons`. Si el primer símbolo es `_sustantivo`, el resto se
completa con el `cdr` de los sustantivos, y delante va el `car`.

**Después, de a uno.** `completador` recibe solo la plantilla, y la función que devuelve recibe las
palabras. La solución hace la recursión con la fábrica misma, como `quienes-hacen` del ★ 5-3-01:
`((completador (cdr plantilla)) (cdr sustantivos) adjetivos)` fabrica el completador del resto y lo
aplica a las palabras que quedan. Esta versión falla:

```scheme sin-ejecutar
(cons (car sustantivos)
      (completador (cdr plantilla) (cdr sustantivos) adjetivos))
```

Le pasa tres argumentos a la fábrica, que recibe uno: es la llamada de la versión de primer orden
con el nombre de la currificada. Hay que llamar a la fábrica con la plantilla, y aplicar lo que
devuelve a las palabras.

**La sustitución, a la vista.** `(completador almuerzo)` devuelve la `lambda` de dos parámetros con
`plantilla` reemplazada por `(el _sustantivo _adjetivo come _sustantivo)`. Al aplicarla a
`(perro pan)` y `(flaco)`, el `cond` ve `el`, que no es una marca, y arma
`(cons 'el ((completador '(_sustantivo _adjetivo come _sustantivo)) '(perro pan) '(flaco)))`; el
paso siguiente ve `_sustantivo` y pone `perro`, con `(pan)` para el resto. La prueba con dos
completadores a la vez muestra que cada uno conserva su plantilla.

**B.** `map` con dos listas (sección 5.1) llama al procedimiento con un elemento de cada una:
`(completador plantilla)` recibe dos argumentos, y eso es lo que `map` le da. No hace falta ninguna
`lambda`: lo fabricado se pasa directamente, como `(map (multiplicador 10) …)` del ejemplo
5-3-fabricas.

**Ambigüedades.**

- **Las marcas.** La fuente usa palabras que empiezan con `*` (`*NOUN`, `*ADJECTIVE`); aquí son
  `_sustantivo` y `_adjetivo`. El guion bajo es un carácter permitido al principio de un
  identificador en R5RS, y hace que una marca no se confunda con una palabra del cuento.
- **Palabras de más o de menos.** El enunciado, como la fuente, asegura que cada lista trae
  exactamente las palabras que hacen falta. Con menos, `car` de la lista vacía da un error; con más,
  las que sobran no se usan. Las pruebas no cubren ninguno de los dos casos.

**Otras soluciones.**

::: solucion 5-3-22 de-primer-orden
:::

La función con los tres datos juntos, y la fábrica que solo separa la plantilla de las palabras.

::: solucion 5-3-22 con-define-interno
:::

La recursión, dentro de la fábrica: `completado` es una definición interna que recorre el resto de la
plantilla. Ya no se fabrica un completador nuevo en cada paso.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si B usa `map` y `completador`.

**Referencias.** El juego es el del problema 5 del parcial 1 de CS 61A en Berkeley (*Mad Libs*), con
una plantilla propia. Cambiar marcas por palabras en orden es un reemplazo como el del ejercicio
5-3-15, pero cada marca consume una palabra de su lista.

## Ejercicio 5-3-23 — Bisección currificada {#ejercicio-5-3-23}

::: solucion 5-3-23
:::

**Ejemplos primero.** Con $f(x) = x - \frac{1}{3}$, que vale $-\frac{1}{3}$ en 0 y $\frac{2}{3}$ en
1, el intervalo $[0, 1]$ sirve. Con números exactos, cada punto medio es un racional, y se puede
seguir a mano:

| Iteraciones que quedan | Intervalo | Punto medio $m$ | $f(m)$ | Sigue con |
|---|---|---|---|---|
| 3 | $[0, 1]$ | $\frac{1}{2}$ | $\frac{1}{6} > 0$ | $[0, \frac{1}{2}]$ |
| 2 | $[0, \frac{1}{2}]$ | $\frac{1}{4}$ | $-\frac{1}{12} < 0$ | $[\frac{1}{4}, \frac{1}{2}]$ |
| 1 | $[\frac{1}{4}, \frac{1}{2}]$ | $\frac{3}{8}$ | $\frac{1}{24} > 0$ | $[\frac{1}{4}, \frac{3}{8}]$ |
| 0 | $[\frac{1}{4}, \frac{3}{8}]$ | $\frac{5}{16}$ | | devuelve $\frac{5}{16}$ |

Los puntos medios se acercan a $\frac{1}{3}$ sin llegar nunca: $\frac{1}{3}$ no es una fracción con
denominador potencia de 2. El ejemplo de la fuente, $x^2 + 2x - 3$ en $[0, 2]$, acierta en el primer
punto medio: $f(1) = 0$, y la respuesta es 1 aunque se pidan diez iteraciones.

**Los casos.** El intervalo no sirve si $f(a) \cdot f(b) > 0$: el producto es positivo justo cuando
los dos tienen el mismo signo y ninguno es 0. Si sirve, cada paso tiene tres casos: se terminó ($n$
es 0, o $m$ es un cero exacto), el cambio de signo está en la mitad de $a$ ($f(a) \cdot f(m) \leq 0$)
o está en la de $b$. Por la condición del intervalo, en una de las dos mitades $f$ cambia de signo, y
la recursión mantiene esa propiedad: es el invariante de la búsqueda.

**Primero, con todos los datos juntos.** El paso intermedio es `cero-aproximado`, que recibe $f$,
los extremos y las iteraciones (está en la alternativa `de-primer-orden`). Después, `biseccion`
separa $f$ de lo demás: recibe la función y devuelve la `lambda` de tres parámetros. La comprobación
del intervalo se hace una sola vez, en la `lambda`; las iteraciones van en la definición interna
`aproximacion`, que ve la $f$ de `biseccion` sin recibirla. Si se deja `cero-aproximado` con el
nombre `biseccion`, la versión falla: `(biseccion cos)` da un error, porque faltan tres argumentos,
y la fábrica no se puede aplicar a una sola función.

Otra versión, menos ordenada, pone la comprobación dentro de la recursión y vuelve a llamar a la
fábrica en cada paso:

```scheme sin-ejecutar
(define (biseccion f)
  (lambda (a b n)
    (let ((medio (/ (+ a b) 2)))
      (cond ((> (* (f a) (f b)) 0) #f)
            ((or (= n 0) (= (f medio) 0)) medio)
            ((<= (* (f a) (f medio)) 0) ((biseccion f) a medio (- n 1)))
            (else ((biseccion f) medio b (- n 1)))))))
```

Da los mismos valores, porque la mitad elegida siempre cambia de signo, pero evalúa $f$ en los dos
extremos en cada paso, y mezcla una pregunta sobre los datos de entrada con la iteración. Separarlas
deja a la vista qué se comprueba una vez y qué se repite.

**La sustitución, a la vista.** `(biseccion cos)` devuelve la `lambda` de `a`, `b` y `n` con `f`
reemplazada por `cos`. Al aplicarla a `1.0`, `2.0` y 40, comprueba que $\cos 1 > 0$ y $\cos 2 < 0$
y hace las 40 iteraciones: el intervalo final mide $2^{-40}$, y su punto medio está a menos de
$10^{-12}$ de $\frac{\pi}{2}$. Con extremos inexactos, todo el cálculo es inexacto, y por eso esas
pruebas usan `probar-aprox`; con extremos exactos y una $f$ racional, el resultado es exacto, y se
puede comparar con `probar`.

**B.** La raíz cuadrada de $x$ es el cero de $y^2 - x$ entre 0 y el mayor de 1 y $x$, como en
`raiz-por-biseccion` del ejercicio 1-8-34: en 0 la función vale $-x \leq 0$, y en el otro extremo,
$\geq 0$. La diferencia es cuándo se para: allí, cuando el intervalo mide menos que una tolerancia;
aquí, después de $n$ iteraciones. 40 iteraciones parten un intervalo de largo 9 en tramos de menos
de $10^{-11}$.

**Ambigüedades.**

- **Cómo se pasa el intervalo.** La fuente lo recibe como una lista, `((biseccion f) '(0 2) 10)`.
  Aquí los extremos van como dos argumentos, que es más simple; una variante igual de válida es
  currificar del todo, `(((biseccion f) a b) n)`, que fija el intervalo y deja elegir las
  iteraciones.
- **`#f` en lugar de nulo.** La fuente devuelve el valor nulo si el intervalo no sirve; en Scheme, la
  convención para «no hay respuesta» es `#f`, como en `member`.
- **Un cero en un extremo.** Si $f(a) = 0$, el intervalo sirve, y la bisección se acerca a $a$
  quedándose siempre con la primera mitad: `((biseccion (lambda (x) x)) 0 1 5)` da $\frac{1}{64}$.
  No devuelve $a$ directamente; el enunciado solo mira $f$ en los puntos medios.
- **Los ceros que la bisección no ve.** Si $f$ tiene dos ceros entre $a$ y $b$, puede tener el mismo
  signo en los dos extremos, y la respuesta es `#f` aunque haya ceros: $x^2 - \frac{1}{4}$ en
  $[-1, 1]$.

**Otras soluciones.**

::: solucion 5-3-23 de-primer-orden
:::

La función con todos los datos juntos, y `biseccion`, que solo separa $f$.

::: solucion 5-3-23 con-let-con-nombre
:::

La iteración, con un `let` con nombre dentro de la `lambda`, como en el ejercicio 1-8-34.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `raiz-cuadrada-aproximada` usa
`biseccion`.

**Referencias.** `raiz-por-biseccion` del ejercicio 1-8-34 es esta misma búsqueda para una sola
función. La búsqueda binaria del ejercicio 5-1-28 parte por la mitad un tramo de una tabla creciente
para encontrar un valor; aquí se parte un intervalo de números para encontrar un cero. SICP (sección
1.3.3) usa la bisección como ejemplo de procedimiento que recibe una función.

## Ejercicio 5-3-24 — Estrategias del dilema del prisionero {#ejercicio-5-3-24}

**El juego en datos.** Una jugada es un símbolo, `coopera` o `traiciona`; una historia, la lista de
las jugadas de un jugador con la más reciente primero, y una estrategia, una función de las dos
historias. Con la más reciente primero, agregar una ronda es un `cons`, la última jugada es el `car`
y el largo es la cantidad de rondas jugadas. Las estrategias de los ejercicios 5-3-25, 5-4-11,
5-5-12 y 5-6-21 usan esta misma representación.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((ojo-por-n-ojos 2) '() '())` | `coopera`: el rival todavía no jugó |
| `((ojo-por-n-ojos 2) '(coopera coopera) '(traiciona traiciona))` | `traiciona` |
| `((ojo-por-n-ojos 2) '(coopera coopera) '(traiciona coopera))` | `coopera`: la anterior fue cooperar |
| `((ojo-por-n-ojos 3) '(coopera coopera) '(traiciona traiciona))` | `coopera`: faltan rondas |
| `((rotativa cooperadora 2 traidora 1) '(coopera coopera) '(coopera coopera))` | `traiciona`: es la tercera ronda |

**A. Primero, con todos los datos juntos.** La jugada depende de `n` y de la historia del rival, y
se puede escribir primero con los tres argumentos:

```scheme sin-ejecutar
(define (jugada-de-ojo-por-n-ojos n mias suyas)
  (if (traiciones-seguidas? n suyas)
      'traiciona
      'coopera))
```

`traiciones-seguidas?` pregunta si las `n` jugadas más recientes de una historia son traiciones. Los
casos salen de los datos: con `n` igual a 0 no queda nada que mirar, y la respuesta es `#t`; si la
historia se terminó antes, `#f`; si la más reciente es una traición, la pregunta sigue con `n - 1`
y el resto, y si no, `#f`. El diseño en cuatro pasos, con `n` = 2 y la historia
`(traiciona traiciona coopera)`:

1. La respuesta esperada es `#t`.
2. La historia es `traiciona` delante de `(traiciona coopera)`.
3. Se supone que `(traiciones-seguidas? 1 '(traiciona coopera))` ya responde `#t`.
4. Como la primera también es una traición, la respuesta es esa misma; si no lo fuera, `#f`.

**Después, la fábrica.** `ojo-por-n-ojos` recibe solo `n`, y devuelve una `lambda` que espera las
dos historias. `(ojo-por-n-ojos 2)` es, por sustitución:

```scheme sin-ejecutar
(lambda (mias suyas)
  (if (traiciones-seguidas? 2 suyas)
      'traiciona
      'coopera))
```

Es la estrategia de `jugada-del-rencoroso`, del ejercicio 3-2-18, que fijaba el 2 en el código; la
fábrica lo recibe, y con 1 da una estrategia que hace lo mismo que `ojo-por-ojo`.

**Una versión que falla.** Si la fábrica pregunta por la historia antes de devolver la `lambda`:

```scheme sin-ejecutar
(define (ojo-por-n-ojos n)
  (if (traiciones-seguidas? n suyas)
      (lambda (mias suyas) 'traiciona)
      (lambda (mias suyas) 'coopera)))
```

`(ojo-por-n-ojos 2)` ya es un error: `suyas` no tiene valor fuera de la `lambda`. Cuando se fabrica
la estrategia no hay ninguna historia todavía; llega después, en cada ronda, y la pregunta tiene que
estar adentro de la `lambda`.

**B. En qué ronda se está.** El largo de la historia es la cantidad de rondas jugadas, y por eso
también el número de la ronda que se va a jugar, contando desde 0. Cada vuelta dura `n + m` rondas;
el resto de dividir por `n + m` dice en qué ronda de la vuelta se está, y las `n` primeras, de la 0 a
la `n - 1`, son de `primera`. Con `n` = 2 y `m` = 1:

| Ronda | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| Resto de dividir por 3 | 0 | 1 | 2 | 0 | 1 | 2 | 0 |
| Juega | `primera` | `primera` | `segunda` | `primera` | `primera` | `segunda` | `primera` |

La estrategia elegida recibe las dos historias enteras, no solo las rondas de su turno: `ojo-por-ojo`
dentro de una rotativa repite la última jugada del rival, aunque esa ronda la haya jugado la otra.

**Una versión que falla.** Con `(<= (remainder (length mias) (+ n m)) n)`, la ronda 2 también es de
`primera`: `(rotativa cooperadora 2 traidora 1)` coopera siempre, porque el resto nunca pasa de 2.

::: solucion 5-3-24
:::

**Ambigüedades.** El enunciado pide `n` positivo. Con `n` igual a 0, la solución da una estrategia
que siempre traiciona: «traicionó en cada una de sus últimas 0 jugadas» es verdad sin mirar nada,
como `(traiciones-seguidas? 0 h)`. En B, `n` y `m` positivos también evitan `(remainder r 0)`, que
es un error.

**Otras soluciones.** En A, el rival traicionó en sus `n` últimas jugadas si jugó al menos `n` y
entre las `n` primeras de su historia no hay ninguna cooperación: `primeros`, de la sección 3.3, y
`member`, como en la alternativa del ejercicio 3-2-18. En B, el `if` puede elegir la estrategia, y
el resultado se aplica a las dos historias: el operador de una aplicación puede ser cualquier
expresión cuyo valor sea un procedimiento.

::: solucion 5-3-24 con-primeros
:::

::: haskell
```haskell
data Jugada = Coopera | Traiciona deriving Eq
type Estrategia = [Jugada] -> [Jugada] -> Jugada

ojoPorNOjos :: Int -> Estrategia
ojoPorNOjos n _ suyas
  | length suyas >= n && all (== Traiciona) (take n suyas) = Traiciona
  | otherwise                                              = Coopera
```

Un tipo de datos propio da las dos jugadas, y un sinónimo de tipo nombra la firma de las
estrategias. Como toda función de Haskell está currificada, `ojoPorNOjos` se define con sus tres
argumentos, y `ojoPorNOjos 2` ya es una estrategia: la fábrica sale sola.
:::

**Referencias.** `jugada-del-rencoroso` es del ejercicio 3-2-18, y `primeros`, de la sección 3.3;
`tabla-de-pagos` es una tabla de la sección 3.9. El dilema sigue en el ejercicio 5-3-25, con
estrategias que cooperan al azar; en 5-4-11, con predicados que reconocen la estrategia de un rival;
en 5-5-12, con estrategias que combinan otras, y en 5-6-21, con el torneo completo.

## Ejercicio 5-3-25 — Estrategias amables {#ejercicio-5-3-25}

**Por qué una semilla.** Una función pura da siempre el mismo valor con los mismos argumentos: una
estrategia que a veces coopera y a veces no, ante las mismas historias, no puede depender solo de
ellas. El azar entra como un argumento más, la semilla, y sale junto con la jugada, para que la
ronda siguiente use otra. Es lo que hace `aleatorio`, de la biblioteca del curso, y lo que hicieron
las estrategias al azar del ejercicio 5-1-23.

**Ejemplos primero.** `(aleatorio 13 1000)` es `(298 . 235298)`, y `(aleatorio 5 1000)` es
`(842 . 100842)`.

| Llamada | Valor |
|---|---|
| `((con-semilla traidora) '() '() 7)` | `(traiciona . 7)` |
| `((amable cooperadora 1/2) '() '() 42)` | `(coopera . 42)`: no traiciona, no se sortea |
| `((amable traidora 1/3) '() '() 13)` | `(coopera . 235298)`: 298 es menor que 1000/3 |
| `((amable traidora 1/3) '() '() 5)` | `(traiciona . 100842)`: 842 no |
| `((amable traidora 1/10) '() '() 13)` | `(traiciona . 235298)`: 298 no es menor que 100 |

**A.** `con-semilla` es una fábrica que no sortea nada: `(con-semilla traidora)` es, por
sustitución, `(lambda (mias suyas semilla) (cons (traidora mias suyas) semilla))`. Sirve para que
una estrategia sin azar se pueda usar donde se espera una con semilla, como en D.

**B. Primero, con todos los datos juntos.** La jugada amable depende de la estrategia, de `p`, de
las dos historias y de la semilla, y se puede escribir primero con los cinco argumentos:

```scheme sin-ejecutar
(define (jugada-amable estrategia p mias suyas semilla)
  (if (eq? (estrategia mias suyas) 'coopera)
      (cons 'coopera semilla)
      (let ((sorteo (aleatorio semilla 1000)))
        (cons (if (< (car sorteo) (* 1000 p)) 'coopera 'traiciona)
              (cdr sorteo)))))
```

Los casos salen de la jugada de la estrategia: si coopera, no hay nada que ablandar; si traiciona,
el sorteo da un número `k` de 0 a 999, y coopera si `k` es menor que `1000 p`. Con `p` igual a
1/10 son cien números de mil, del 0 al 99. **La fábrica** recibe solo la estrategia y `p`, y
devuelve la `lambda` de las historias y la semilla: `(amable traidora 1/3)` es, por sustitución,

```scheme sin-ejecutar
(lambda (mias suyas semilla)
  (if (eq? (traidora mias suyas) 'coopera)
      (cons 'coopera semilla)
      (let ((sorteo (aleatorio semilla 1000)))
        (cons (if (< (car sorteo) (* 1000 1/3)) 'coopera 'traiciona)
              (cdr sorteo)))))
```

**Una versión que falla.** Si el par lleva la semilla que llegó, `(cons … semilla)`, en lugar de la
del sorteo, cada ronda sortea con la misma semilla y obtiene el mismo número: la estrategia «al
azar» juega siempre lo mismo. `cantidad-de-cooperaciones` lo delata: con `(amable traidora 1/3)` y
300 jugadas da 0 con la semilla 2026 (siempre sale 789) y 300 con la 13 (siempre sale 298).

**C.** `(amable traidora 1/10)` ya es la estrategia: se le da nombre con un `define` sin
parámetros, como `quitado-numero` en el ejercicio 5-3-16.

**D. La semilla pasa de una jugada a la otra.** El diseño en cuatro pasos, con `k` jugadas: con 0
jugadas, la cuenta es 0. Si no, se juega una vez, con la semilla dada; se supone que la recursión ya
cuenta las `k - 1` restantes, con la semilla **nueva**, la del `cdr` del resultado, y se le suma 1
si la jugada fue una cooperación. Con `traidora-amable` y la semilla 7, de 1000 jugadas cooperan
96, cerca de las 100 que se esperan; con `(amable traidora 1/3)` y la semilla 2026, 100 de 300.

::: solucion 5-3-25
:::

**Ambigüedades.** «Coopera con probabilidad `p`» se puede sortear de muchas maneras; el enunciado
fija una, para que el resultado de cada semilla sea uno solo y las pruebas lo puedan comparar. Con
mil números, la probabilidad es exacta si `1000 p` es entero: con 1/3 cooperan los `k` de 0 a 333,
334 de mil. Y el enunciado dice qué semilla devolver cuando no se sortea: la misma que llegó.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si C está escrita con `amable`.

**Otras soluciones.** `ablandada` hace el trabajo sobre una estrategia que **ya** tiene semilla: si
la jugada fue una traición, la vuelve a decidir con un sorteo que parte de la semilla que dejó esa
jugada. `amable` es `ablandada` aplicada a `(con-semilla estrategia)`, y como `ablandada` recibe y
devuelve estrategias con semilla, se puede aplicar a una estrategia al azar, o dos veces seguidas.
`cantidad-de-cooperaciones` también se puede escribir con un acumulador y un `let` con nombre, como
un proceso iterativo de la sección 3.7.

::: solucion 5-3-25 ablandada
:::

**Referencias.** El juego y las tres estrategias son del ejercicio 5-3-24; `aleatorio`, de la
biblioteca del curso, se usó para jugar al azar en el ejercicio 5-1-23. Escribir `amable` con
`ablandada` y `con-semilla` es aplicar una función al resultado de otra: la sección 5.5 lo llama
componer. En el ejercicio 5-6-21, el torneo pasa la semilla de ronda en ronda, como D.

## Ejercicio 5-3-26 — Quicksort y una plantilla de ordenamiento {#ejercicio-5-3-26}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(ordenada-rapida-segun < '(4 4 1 4))` | `(1 4 4 4)` |
| `(partida-primero-y-resto < '(7 8 9))` | `((7) 8 9)` |
| `(partida-en-mitades < '(1 2 3 4 5))` | `((1 2) 3 4 5)` |
| `(unidas-insertando < '(5) '(1 3 7))` | `(1 3 5 7)` |
| `(ordenada-por-mezcla-segun string<? '("pera" "Kiwi" "banana"))` | `("Kiwi" "banana" "pera")` |
| `(ordenada-por-insercion-segun string-ci<? '("pera" "Kiwi" "banana"))` | `("banana" "Kiwi" "pera")` |

**A: dos filtros con la misma comparación.** En el ejemplo 3-10-rapido, `particion` arma los menores
y los mayores o iguales con `<`. Con un orden cualquiera, «mayor o igual» se dice «no va antes»:
`(not (menor? x pivote))`. Así hace falta una sola comparación, `menor?`, y no un par como `<` y
`>=`. Cada parte sale de un `filtrar` con una `lambda` que ve al pivote; las dos partes se ordenan
con la misma función y se pegan con el pivote en el medio. Todo cabe en una función, sin
`particion` aparte. Los empatados con el pivote van detrás de él, como venían en la lista, y
`filtrar` no cambia el orden: el ordenamiento es estable. Si la parte de adelante llevara los que no
van después del pivote, `(not (menor? pivote x))`, los empatados quedarían delante de él y se
perdería la estabilidad.

**B: la plantilla.** Inserción, mezcla y el ordenamiento rápido hacen lo mismo con una lista de dos o
más elementos: la parten, ordenan las partes y las unen. Lo que cambia es **cómo** se parte y
**cómo** se une. Esas dos son los argumentos de `ordenador-por-partes`, y la recursión queda en una
función interna, `ordenada`, que ve a `partida` y a `unidas`. La plantilla la devuelve: es una
fábrica de ordenamientos. Las dos funciones reciben `menor?` aunque alguna no lo use, para que
cualquier ordenamiento pueda pasar por la misma plantilla.

**C: dos instancias.** Para la inserción, la primera parte es el primer elemento solo, y unir es
insertarlo en el resto ordenado. Para la mezcla, las partes son las dos mitades, y unir es mezclar.
La sustitución de `(ordenador-por-partes partida-en-mitades unidas-mezclando)` da `ordenada` con
`partida` y `unidas` reemplazadas: es `ordenada-por-mezcla-segun` del ejemplo, ahora como un valor.
Las piezas se combinan: con `partida-primero-y-resto` y `unidas-mezclando`, mezclar una lista de un
elemento con el resto ordenado es insertarlo, y sale otra vez la inserción.

::: solucion 5-3-26
:::

**Una instancia que no termina.** El ordenamiento rápido parece una instancia más, con una partida
que pone el pivote al principio de la segunda parte:

```scheme sin-ejecutar
(define (partida-por-pivote menor? l)
  (cons (filtrar (lambda (x) (menor? x (car l))) (cdr l))
        (cons (car l) (filtrar (lambda (x) (not (menor? x (car l)))) (cdr l)))))

((ordenador-por-partes partida-por-pivote (lambda (menor? a b) (append a b)))
 < '(1 2))   ; no termina
```

Con `'(1 2)`, la primera parte es `()` y la segunda es `(1 2)`, la misma lista: la recursión la
vuelve a partir igual, sin fin. La plantilla exige que las dos partes sean **más cortas** que la
lista, y aquí, cuando el pivote es el menor, no lo son. El ordenamiento rápido parte en tres, con el
pivote aparte, y por eso A es una función propia.

**Ambigüedades.** «Una sola comparación», en HtDP, quiere decir que las dos partes se arman con la
misma función de comparación, no que se llame una sola vez: A llama a `menor?` dos veces por elemento
y por nivel, una en cada filtro. En C, `unidas-insertando` supone que la primera lista tiene un solo
elemento, como la da `partida-primero-y-resto`; con dos mitades perdería elementos. Las cadenas se
comparan carácter a carácter, y las mayúsculas van antes que todas las minúsculas: `"Kiwi"` antes que
`"banana"` con `string<?`, y en su lugar alfabético con `string-ci<?`.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `ordenada-rapida-segun` sin `filtrar`, o
un `ordenada-por-mezcla-segun` escrito sin la plantilla, pasan igual.

**Otras soluciones.** Las dos llamadas a `filtrar` recorren el resto dos veces. Un `let` con nombre
lo recorre una vez y arma las dos partes a la vez, como `particion` del ejemplo 3-10-rapido; las
partes se arman al revés y se dan vuelta al final, para que el orden siga siendo estable. Y
`unidas-mezclando` recibe lo mismo que `mezcla-segun`, en el mismo orden: no hace falta una función
que la envuelva, basta con el valor.

::: solucion 5-3-26 con-particion
:::

**Referencias.** El ordenamiento rápido es del ejemplo 3-10-rapido, con su cuenta de comparaciones;
la inserción, del ejemplo 3-6-insercion y del ejercicio 5-3-18; la mezcla, del ejemplo
5-3-ordenar-con-comparador. `filtrar` es de la sección 5.4. Las tres dan el mismo resultado que
`sort` de la biblioteca del curso, que también es estable: una prueba lo comprueba.

## Ejercicio 5-3-27 — map aplicado a map {#ejercicio-5-3-27}

**Qué hace `map map`.** Con dos listas, `map` aplica su función a un elemento de cada una, en
paralelo: `(map f '(x1 x2) '(y1 y2))` es `(list (f x1 y1) (f x2 y2))`. Si la función es el mismo
`map`, los elementos de la primera lista tienen que ser funciones, y los de la segunda, listas:

```scheme sin-ejecutar
(map map (list sucesor doble) '((1 2) (3 4)))
(list (map sucesor '(1 2)) (map doble '(3 4)))
(list '(2 3) '(6 8))
((2 3) (6 8))
```

De ahí salen las condiciones para que `(map map fs ls)` funcione: `fs` es una lista de funciones de un
argumento, `ls` una lista de listas, las dos del mismo largo (R5RS lo exige para `map` de varias
listas), y cada función acepta los elementos de su lista. Las listas de adentro pueden tener largos
distintos. Su firma es
`(lista-de (a -> b)) (lista-de (lista-de a)) -> (lista-de (lista-de b))`.

**El `map map` de MacLennan.** En el libro, todas las funciones de orden superior están
currificadas, y `map map S` aplica `map` a cada función de `S`: el resultado es una secuencia de
funciones, cada una esperando su secuencia. En Scheme eso es `(map (currificar map) fs)`. Cada
elemento es `((currificar map) f)`, que por sustitución es:

```scheme sin-ejecutar
((currificar map) sucesor)
((lambda (x) (lambda (y) (map x y))) sucesor)
(lambda (y) (map sucesor y))
```

la función que aplica `sucesor` a cada elemento de una lista. Para usarlas, se aplica cada una a una
lista, con una `lambda` que recibe la función: `(map (lambda (m) (m intervalo)) …)`. El resultado es
una **tabla de valores**, una fila por función, como la tabla de funciones trigonométricas que arma
MacLennan entre 0 y 90 grados.

::: solucion 5-3-27
:::

**Con la misma lista para todas.** `map map` sin currificar necesita una lista por función, aunque
sean iguales: `(list intervalo intervalo intervalo)`. Con `(currificar map)`, la lista se da una sola
vez. Y si la función es una sola y las listas muchas, `((currificar map) doble)` es el `map` con la
función fija, que se aplica a cada lista con otro `map`, sin escribir ninguna `lambda`: es la sección
`(seccion-izquierda map doble)` del ejercicio 5-3-17.

**Por qué sin trigonometría.** El libro usa seno, coseno y tangente. En Scheme sus valores son
inexactos, salvo en casos especiales que cada implementación trata a su manera: `(cos 0)` es `1`
exacto en Racket y `1.0` en Hoot (está en el registro de desvíos del curso), y `(sin 30)` toma el 30
en radianes, no en grados. Para que cada fila tenga un valor que se pueda escribir igual en todas
partes, las funciones del ejercicio son exactas.

**Ambigüedades.** «El valor de `map map`» depende de si `map` está currificada: en Scheme no lo
está, y `(map map fs)`, con una sola lista, es un error, porque cada `(map f)` llama a `map` sin
lista.

**Lo que Verificar no ve.** Las filas de escribir comparan valores: la tabla escrita a mano, o con
otra combinación de `map`, también da ✓.

**Referencias.** `map` con varias listas es del ejemplo 1-8-map; `currificar`, del ejemplo
[5-3-currificar](./seccion-5-3.md), y su firma, del ejercicio 5-3-04. El ejercicio 5-2-16 usa `map`
dentro de `map` para listas anidadas, con `lambda`.

## Ejercicio 5-3-28 — Currificar con n argumentos {#ejercicio-5-3-28}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((((currificado-n list 3) 'a) 'b) 'c)` | `(a b c)` |
| `(((currificado-n - 2) 10) 3)` | `7` |
| `((currificado-n abs 1) -5)` | `5` |
| `(currificado-n + 0)` | `0` |
| `((parcialmente-aplicada - '(1) '(10)) 50)` | `40` |
| `((parcialmente-aplicada list '(1 3) '(b d)) 'a 'c 'e)` | `(a b c d e)` |

**A. La versión con todos los argumentos juntos.** Antes de recibirlos de a uno, conviene ver qué
pasa al final: con todos los argumentos en una lista, en orden, la respuesta es `(apply f lista)`.
Currificar es llegar a esa lista de a un argumento por vez. Por eso el auxiliar tiene dos
parámetros: `recibidos`, la lista de los que ya llegaron, y `k`, cuántos faltan. Los casos salen de
`k`:

- si no falta ninguno, `(apply f recibidos)`;
- si falta alguno, todavía no se puede aplicar `f`: se devuelve una `lambda` que espera el
  siguiente, lo agrega **al final** de `recibidos` y sigue con uno menos.

La sustitución, con `list` y 2:

```scheme sin-ejecutar
(((currificado-n list 2) 'a) 'b)
(((currificado-con '() 2) 'a) 'b)
(((lambda (x) (currificado-con (append '() (list x)) 1)) 'a) 'b)
((currificado-con '(a) 1) 'b)
((lambda (x) (currificado-con (append '(a) (list x)) 0)) 'b)
(currificado-con '(a b) 0)
(apply list '(a b))
(a b)
```

Cada `lambda` devuelta tiene adentro su propia lista `recibidos`: una función a medias se puede usar
muchas veces, con distintos argumentos, y cada uso arma su lista sin tocar la de los otros (la
prueba «una a medias, usada dos veces»).

**Una versión que falla.** Con `(cons x recibidos)` en lugar del `append`, los argumentos quedan al
revés: `((((currificado-n list 3) 'a) 'b) 'c)` da `(c b a)`, y `(((currificado-n - 2) 10) 3)` da
`-7`. Las pruebas con `+` no lo notan, porque la suma no depende del orden; las de `list` y `-` sí.
Si se usa `cons`, hay que dar vuelta la lista una vez, al aplicar `f` (la alternativa `al-reves`).

**El caso `n` = 0.** Una función de cero argumentos no tiene nada que esperar: `currificado-n`
aplica `f` enseguida y da su valor, no una función. Así lo hace la fuente, y es lo que dice la regla
de los casos: con `k` igual a 0 se aplica `f`.

**B. Fijar argumentos en posiciones.** Primero, la lista completa de argumentos. Con las posiciones
`(1 3)`, los valores `(b d)` y los libres `(a c e)`, se recorre cada posición `i`, desde 0, y se
decide qué va en ella:

| `i` | ¿Está en las posiciones? | Va | Quedan libres | Quedan posiciones y valores |
|---|---|---|---|---|
| 0 | no | `a` | `(c e)` | `(1 3)`, `(b d)` |
| 1 | sí | `b` | `(c e)` | `(3)`, `(d)` |
| 2 | no | `c` | `(e)` | `(3)`, `(d)` |
| 3 | sí | `d` | `(e)` | `()`, `()` |
| 4 | no quedan posiciones | `(e)`, el resto entero | | |

Esa recursión es `intercalados`. `parcialmente-aplicada` devuelve una `lambda` con parámetro resto,
`(lambda libres …)`, que recibe cualquier cantidad de argumentos en la lista `libres` y aplica `f` a
la lista intercalada.

`seccion-izquierda` y `seccion-derecha` son dos casos particulares:
`(parcialmente-aplicada op '(0) (list x))` fija el primero y `(parcialmente-aplicada op '(1) (list y))`
el segundo. La generalización resuelve lo que una sección no podía en el ejercicio 5-3-17: fijar dos
argumentos de una función de tres, como en `(parcialmente-aplicada valor-de '(0 2) '(mate no-hay))`.

::: solucion 5-3-28
:::

**Otras soluciones.** Con `cons` y una sola vuelta al final, que evita recorrer la lista con `append`
en cada argumento:

::: solucion 5-3-28 al-reves
:::

Y sin auxiliar: cada argumento que llega se fija en `f` (que pasa a esperar uno menos) y se currifica
lo que queda. `(lambda resto (apply f x resto))` es `f` con su primer argumento fijo en `x`: la
sección izquierda, para cualquier cantidad de argumentos. En esta alternativa, B sigue a la fuente:
en lugar de contar la posición `i`, a cada paso les resta 1 a las posiciones que faltan, y la que
llega a 0 es la de adelante.

::: solucion 5-3-28 fijando-el-primero
:::

**Ambigüedades.** La fuente de B es una macro de una práctica de examen de CS 61A, que recibe los
nombres de los parámetros y arma la `lambda` con los que no se fijan. Sin macros (que la Parte I no
usa), la función devuelta recibe los argumentos libres con un parámetro resto, sin nombres; el
resultado es el mismo. El enunciado pide las posiciones en orden creciente; con otro orden,
`intercalados` no encuentra la posición cuando le toca. Si faltan argumentos, `car` de la lista
vacía da un error; si sobran, el error lo da `f`, que recibe más de los que acepta.

**Lo que Verificar no ve.** Las pruebas no ven si hay un auxiliar, ni si se usa `append` o `cons`:
solo el orden de los argumentos que llegan a `f`.

**Referencias.** `currificar`, en el ejemplo [5-3-currificar](./seccion-5-3.md); las secciones, en
[5-3-secciones](./seccion-5-3.md); `apply` y el parámetro resto, en la sección 1.5;
`aplicada-de-a-uno`, que aplica una función currificada a una lista de argumentos, en el ejercicio
5-3-04: `(aplicada-de-a-uno (currificado-n f n) argumentos)` es `(apply f argumentos)` cuando la
lista tiene `n` elementos.
