---
search: false
---

# Soluciones de la sección 9.2

Soluciones de los ejercicios de la sección «[9.2 Libres y ligadas](./seccion-9-2.md)» del
[capítulo 9](./index.md): el ★ del texto y los de su [práctica](./practica-9-2.md), en el orden de
la práctica.

## Ejercicio 9-2-01 — Libres y ligadas {#ejercicio-9-2-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(libre-en? 'x 'x)` | `#t` |
| `(libre-en? 'x '(λ x x))` | `#f` |
| `(libre-en? 'x '(λ y x))` | `#t` |
| `(ligada-en? 'x '(λ x x))` | `#t` |
| `(ligada-en? 'x '(λ x y))` | `#f` |
| `(ligada-en? 'x '(λ x (λ x x)))` | `#t` |
| `(libres '(λ x (x y)))` | `(y)` |
| `(libres '((λ x (y x)) (λ y (x y))))` | `(y x)` |
| `(ligadas '(λ x y))` | `()` |
| `(ligadas '((λ x (y x)) (λ y (x y))))` | `(x y)` |
| `(libre-y-ligada 'x '((λ x x) x))` | `(#t #t)` |
| `(libre-y-ligada 'x '(λ x y))` | `(#f #f)` |

En `(λ x y)`, la `x` es solo el sitio de ligadura: no aparece, y por eso no es libre ni ligada.

**Los casos.** Las cinco funciones recorren un término, y los casos salen de su forma: una
variable, una abstracción o una aplicación, preguntadas con `variable?` y `abstraccion?`, y la
aplicación en el `else`. Es la forma de `termino?` del ejercicio 6-4-06.

**El diseño en cuatro pasos**, con `libres` y `(λ x (x y))`:

1. El resultado esperado es `(y)`.
2. Es una abstracción: el parámetro es `x`, y el cuerpo, `(x y)`.
3. Se supone que `libres` ya da las libres del cuerpo: `(x y)`.
4. Las apariciones libres de `x` en el cuerpo quedan ligadas por esta λ: se quita `x` con
   `sin-todos`, y queda `(y)`.

En una aplicación, el paso 3 da las libres de cada parte, y el 4 las junta con `union`. En una
variable no hay recursión: la variable es libre en sí misma, y el conjunto es la lista de su nombre.

`libre-en?` es la definición de la cátedra, palabra por palabra: en una variable, si es `x`; en una
abstracción, si el parámetro es otro y `x` es libre en el cuerpo; en una aplicación, si es libre en
alguna de las dos partes, con `or`.

`ligada-en?` tiene un caso más fino. En una variable, `#f`: una variable sola no tiene ninguna λ
alrededor. En una aplicación, `or` de las dos partes. En `λy.M`, hay dos maneras de que `x` tenga una
aparición ligada: que esta misma λ la ligue, porque `y` es `x` y `x` aparece libre en `M`, o que ya
esté ligada dentro de `M`. Las dos se juntan con `or`. `ligadas` es la misma pregunta hecha para
todas las variables: en `λx.M`, las ligadas de `M`, y además `x` si es libre en `M`, con
`agregado`, que no la repite si ya estaba.

**Una versión intermedia que falla.** `ligadas` que agrega siempre el parámetro:

```scheme sin-ejecutar
(define (ligadas t)
  (cond ((variable? t) '())
        ((abstraccion? t)
         (agregado (parametro-de t) (ligadas (cuerpo-de t))))
        (else (union (ligadas (operador-de t))
                     (ligadas (operando-de t))))))
```

Con `(λ x x)` funciona. Con `(λ x y)` da `(x)`: cuenta el sitio de ligadura como si fuera una
aparición. Verificar lo prueba con $\lambda x.y$ y con los términos de las colecciones que tienen
parámetros sin usar, como $\mathsf{VERDADERO} = \lambda x.\lambda y.x$, cuya $y$ no aparece. Esta
versión da las variables que alguna λ declara, que es otra pregunta.

**Otra versión que falla.** `libre-en?` que en la abstracción no mira el parámetro:

```scheme sin-ejecutar
((abstraccion? t) (libre-en? x (cuerpo-de t)))
```

`(libre-en? 'x '(λ x x))` da `#t`: la λ no liga nada. Es la diferencia entre `libre-en?` y
`aparece?`, del ejercicio 6-4-08, que es justamente esta versión.

::: solucion 9-2-01
:::

**Lo que Verificar no ve.** Las pruebas ordenan `libres` y `ligadas` y les quitan los repetidos antes
de comparar: una solución con `append` en lugar de `union` pasa, aunque devuelva `(x y x)`, que no
es un conjunto. El enunciado pide conjuntos, y `union` los da. Las pruebas también aceptan, en las
preguntas, cualquier valor verdadero en lugar de `#t`, como la lista que devuelve `memq`.

**Otras soluciones.** Los dos conjuntos primero, y las preguntas por una variable después: `x` es
libre en `t` si pertenece a `(libres t)`. Es más corta, pero arma el conjunto entero aunque `x` sea la
primera variable que aparece; la versión con `or` deja de recorrer en cuanto encuentra la respuesta.

::: solucion 9-2-01 desde-los-conjuntos
:::

Con el acumulador del ejemplo 9-2-no-declaradas: una sola función recorre con las declaradas de
alrededor y junta las apariciones libres o las ligadas, según un argumento. `libre-y-ligada`, en
cambio, da las dos respuestas en **una sola pasada**, como pide la fuente: cada aparición de `x`
responde `(#t #f)` si es libre y `(#f #t)` si es ligada, y en una aplicación se juntan las dos
respuestas con `or`, la primera con la primera y la segunda con la segunda.

::: solucion 9-2-01 con-acumulador
:::

**Referencias.** Las cinco funciones son las del curso C311 de la Universidad de Indiana, que las
llama `var-occurs-free?`, `var-occurs-bound?`, `unique-free-vars`, `unique-bound-vars` y
`var-occurs-both?`. Esta última devuelve dos valores con `values`, un procedimiento de R5RS que el
curso no usa: una lista de dos elementos dice lo mismo. Los libros escriben el conjunto de las
libres de $M$ como $\mathrm{FV}(M)$, del inglés *free variables*.

## Ejercicio 9-2-04 — Combinadores y términos cerrados {#ejercicio-9-2-04}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(cerrado? 'x)` | `#f` |
| `(cerrado? '(λ x x))` | `#t` |
| `(cerrado? '(λ x (x y)))` | `#f` |
| `(nombres-de-cerrados '((uno (λ x x)) (dos (λ x y))))` | `(uno)` |
| `(clausura 'x)` | `(λ x x)` |
| `(clausura '((x z) y))` | `(λ x (λ y (λ z ((x z) y))))` |
| `(clausura '(λ x x))` | `(λ x x)` |

**A.** Un término es cerrado si el conjunto de sus libres es vacío: `(null? (libres t))`.

**B.** `nombres-de-cerrados` es un filtro de la sección 3.5 que, además, se queda con una parte de
cada fila: si el término de la primera fila, su `cadr`, es cerrado, se pone su nombre, el `car`,
delante de los nombres del resto. En la tabla del bloque, los que tienen un error son tres, y cada
uno tiene una variable libre: $\mathsf{C}$, que termina en `z` en lugar de `x`; $\mathsf{Y}$, cuya
segunda mitad dice `(x y)` en lugar de `(x x)`; y $\mathsf{SUMA}$, con `(n g)` en lugar de `(n f)`.
Es el uso de `cerrado?` como prueba: un combinador mal copiado casi siempre deja una variable libre.

**C.** `clausura` ordena las libres con `sort` y `nombre-anterior?`, y envuelve el término con una
λ por cada una. El diseño en cuatro pasos, para `envuelto`, que recibe los nombres ordenados y el
término, con los nombres `(x y)` y el término `(y x)`:

1. El resultado esperado es `(λ x (λ y (y x)))`.
2. El primer nombre es `x`, y el resto, `(y)`.
3. Se supone que `envuelto` ya envuelve con el resto: `(λ y (y x))`.
4. La λ del primer nombre va afuera: `(crea-abstraccion 'x '(λ y (y x)))`.

**Una versión intermedia que falla.** Envolver con un acumulador, en el orden de la lista:

```scheme sin-ejecutar
(define (envuelto nombres t)
  (if (null? nombres)
      t
      (envuelto (cdr nombres) (crea-abstraccion (car nombres) t))))
```

`((x z) y)` da `(λ z (λ y (λ x ((x z) y))))`: la primera λ que se pone queda adentro, y la última
afuera. Con un acumulador, los nombres tienen que ir al revés; con la recursión de arriba, la
primera λ queda afuera sin más.

::: solucion 9-2-04
:::

**Lo que Verificar no ve.** El orden de las λ de la clausura está fijado por el enunciado, y las
pruebas lo miran. Cualquier otro orden da un término cerrado también, pero distinto: $\lambda x.\lambda
y.(x\,y)$ y $\lambda y.\lambda x.(x\,y)$ son funciones distintas.

**Otras soluciones.** Con las funciones de orden superior del capítulo 5: `filtrar` y `map` para la
tabla, y para la clausura un plegado a la derecha, que empieza por el término y pone primero la λ
del último nombre, de adentro hacia afuera.

::: solucion 9-2-04 con-plegado
:::

**Referencias.** La clausura de un término es la que se usa para hablar de un término con libres
como si fuera un combinador: las libres pasan a ser parámetros. Un intérprete de Scheme cierra un
`lambda` de otra manera: no le agrega parámetros, sino que guarda junto a él los valores de sus
variables libres. Los libros de lenguajes llaman **clausura** a ese par, por la misma razón: ya no
le queda ninguna variable sin definir.

## Ejercicio 9-2-02 — La tabla de apariciones {#ejercicio-9-2-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(marcado 'x)` | `(libre x)` |
| `(marcado '(λ x x))` | `(λ x (ligada x))` |
| `(marcado '(λ x (x y)))` | `(λ x ((ligada x) (libre y)))` |
| `(marcado '((λ x (y x)) (λ y (x y))))` | `((λ x ((libre y) (ligada x))) (λ y ((libre x) (ligada y))))` |
| `(tabla-de-apariciones 'x)` | `((x 1 0))` |
| `(tabla-de-apariciones '(λ x y))` | `((y 1 0))` |
| `(tabla-de-apariciones '((λ x (x x)) (λ x (x x))))` | `((x 0 4))` |
| `(tabla-de-apariciones '((λ x (λ y ((x y) z))) (λ w (w y))))` | `((w 0 1) (x 0 1) (y 1 1) (z 1 0))` |

**A. Los casos.** `marcado` arma un término nuevo con la misma forma, y en cada variable decide la
marca. La decisión depende de qué λ rodean a la variable, y eso no está en la variable: hace falta el
acumulador del ejemplo 9-2-no-declaradas. `marcado-entre` lleva las declaradas; una variable se
marca `ligada` si su nombre está entre ellas y `libre` si no; una abstracción se vuelve a armar con
su parámetro y el cuerpo marcado con el parámetro agregado; una aplicación, con sus dos partes
marcadas y las mismas declaradas.

**Una versión intermedia que falla.** Sin acumulador, preguntando por la variable en el término
entero con `libre-en?`:

```scheme sin-ejecutar
(define (marcado-en t t0)
  (cond ((variable? t)
         (list (if (libre-en? (nombre-de-variable t) t0) 'libre 'ligada)
               (nombre-de-variable t)))
        ...))
```

Con `(λ x (x y))` funciona. Con `((λ x (y x)) (λ y (x y)))` marca `libre` las dos `x` y las dos `y`:
cada variable es libre en **alguna** parte del término entero, y la pregunta no dice cuál aparición
es. Libre y ligada son propiedades de cada aparición, y la de cada una depende de su lugar.

**B. Contar.** `marcas-entre` hace el mismo recorrido y, en lugar de rearmar el término, junta las
marcas en una lista, de izquierda a derecha. Las variables de la tabla son los nombres de las marcas,
sin repetidos y ordenados con `sort` y `nombre-anterior?`. Para cada una, la fila cuenta cuántas veces
está su marca `libre` y cuántas su marca `ligada`, con `cantidad-de-marcas`, que compara cada marca
con `equal?`. Las filas se arman con `map`, una por nombre.

::: solucion 9-2-02
:::

**Las ambigüedades.** El enunciado pide una fila por variable que aparece, y el parámetro de una λ
no es una aparición: en `(λ x y)` no hay fila para `x`. La cátedra cuenta el parámetro como
una ocurrencia ligada, así que en su tabla esa `x` tiene una fila, con ninguna libre y una ligada, y
la `x` de `(λ x x)` tiene dos ligadas donde aquí hay una. Las pruebas siguen la cuenta del curso,
porque el enunciado lo dice; para pasar a la de la cátedra se suma, a las ligadas de cada variable,
una por cada λ que la liga. Y el orden alfabético es el de
`string<?` sobre los nombres: `x1` va después de `x` y antes de `y`.

**Otras soluciones.** Desde el término marcado, sin otro recorrido sobre el término: una marca es una
lista que empieza con `libre` o con `ligada`, y en el término marcado no hay nada más que empiece
así, porque las partes de una aplicación son marcas o listas. Por eso el enunciado avisa que el
resultado no es un término: leer un término marcado con la interfaz de 6.4 tomaría `(libre x)` por
una aplicación, pero leerlo con `marca?` es seguro. Cada fila se arma filtrando las marcas de su
nombre y contando las de cada clase, con el `filtrar` de la sección 5.4.

::: solucion 9-2-02 desde-el-marcado
:::

**Referencias.** La tabla es la del inciso b del ejercicio 2 de los parciales de la cátedra, en el
formato que el ejercicio 6-5-02 usó para las reducciones. *How to Design Programs* marca las
apariciones con `*declared` y `*undeclared`; el marcado de aquí usa las palabras de la cátedra.

## Ejercicio 9-2-03 — Libres sobre otra representación {#ejercicio-9-2-03}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(etiquetado 'x)` | `(var x)` |
| `(etiquetado '(λ x (x y)))` | `(abs x (apl (var x) (var y)))` |
| `(sin-etiquetas '(abs f (abs x (apl (var f) (var x)))))` | `(λ f (λ x (f x)))` |
| `(libres (etiquetado '(λ x (x y))))` | `(y)` |

**A.** La interfaz es la del ejercicio 6-4-07: cada predicado mira la etiqueta y el largo, los
selectores toman el `cadr` y el `caddr`, y los constructores ponen la etiqueta adelante. El único
cuidado es el parámetro de una abstracción, que es un símbolo suelto y no un término `(var x)`: así
`(eq? (parametro-de t) x)`, en `libre-en?`, sigue comparando dos símbolos.

**B.** `etiquetado` tiene los tres casos de un término, pero no los puede preguntar con
`variable?` y `abstraccion?`, que ahora reconocen términos etiquetados: lee la lista de 6.4 con
`symbol?` y `car`, como `texto-del-termino`, y arma con los constructores nuevos. `sin-etiquetas`
es al revés: lee con la interfaz nueva y arma la lista de 6.4 con `list`.

**Lo que se aprende.** Las funciones de la etapa 9.2 no cambian una letra y siguen funcionando,
porque nunca miran una lista: preguntan con `variable?` y `abstraccion?`, y sacan las partes con los
selectores. **Una versión que falla** muestra lo que pasa si no fuera así. Una `libres` escrita
directamente sobre las listas de 6.4:

```scheme sin-ejecutar
(define (libres t)
  (cond ((symbol? t) (list t))
        ((eq? (car t) 'λ) (sin-todos (cadr t) (libres (caddr t))))
        (else (union (libres (car t)) (libres (cadr t))))))
```

Con `(var x)` no ve un símbolo ni una λ, y lo trata como una aplicación: las libres de `var` unidas a
las de `x`, `(var x)`. Para el término etiquetado de `(λ x (x y))`, `(abs x (apl (var x) (var y)))`,
da `(abs x)`: la etiqueta y el parámetro, como si fueran el operador y el operando, y el cuerpo no se
mira. Con la barrera de abstracción, cambiar la representación es reescribir once funciones
cortas; sin ella, todas las que usan los términos.

::: solucion 9-2-03
:::

**Otras soluciones.** Las mismas conversiones con `if` anidados y con `case` sobre la etiqueta, de la
sección 1.6, que compara con `eqv?` y sirve para símbolos.

::: solucion 9-2-03 con-if-y-case
:::

**Referencias.** *How to Design Programs* pide rehacer la búsqueda de las no declaradas para los
términos como estructuras, y su punto es el mismo: el diseño sigue la forma de los datos, y si la
forma no cambia, solo cambian las preguntas y los selectores. Es la barrera de abstracción que
respetaron las consultas del capítulo 8.
