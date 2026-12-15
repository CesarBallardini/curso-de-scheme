# Práctica de la sección 6.4

Ejercicios de la sección «[6.4 Cálculo lambda: sintaxis](./seccion-6-4.md)» del
[capítulo 6](./index.md). Los marcados con ★, «¿Es un término?», «Libres y ligadas, en tabla» y
«Sustituciones con las seis reglas», están en el texto de la sección. Los de esta página están
ordenados por dificultad: si hay veinticinco minutos, el recorrido sugerido es **6-4-05** (a qué λ apunta cada nombre) y **6-4-11** (¿cambia el significado?). El resto es
práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-6-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Los términos se escriben como en la sección: en las tablas que preguntan por un término, con la
notación de la cátedra, $\lambda x.M$ y $(M\,N)$; en las que piden escribirlo, como lista citada,
`'(λ x M)` y `'(M N)`. En esas casillas, la letra λ se escribe con el botón λ o tecleando `\`, y
la respuesta vale aunque cambie el nombre de una variable ligada. Los ejercicios que escriben
funciones sobre términos o sobre programas dicen qué secciones de
los capítulos 3 a 5 suponen: las tablas, en cambio, se pueden hacer con lo que da la sección.

## Dificultad (1)

::: predecir 6-4-04 De Scheme a término
**(1)** Como en la primera pregunta de los parciales, cada fila da una expresión de Scheme (o un
término) y cuatro candidatos para su traducción: elegir el que corresponde exactamente, con una λ
por cada `lambda` de un parámetro y una aplicación $(M\,N)$ por cada llamada de un argumento. Las
opciones que no son la respuesta pueden no ser términos, o ser términos que dicen otra cosa.
Después, escribir como lista el término de tres expresiones de Scheme; la λ se escribe con el botón
λ de la casilla o tecleando `\`.

<small>Fuentes: FRSF-mc-2, FRSF-mc-12.</small>
:::

[Solución del ejercicio 6-4-04](./soluciones-6-4.md#ejercicio-6-4-04)

::: predecir 6-4-05 A qué λ apunta cada nombre
**(1)** Cada aparición ligada de una variable apunta a la λ que la liga. En la primera tabla, las λ
de dos términos llevan un número, $\lambda_1$, $\lambda_2$, $\lambda_3$, y cada fila marca una
aparición entre corchetes: elegir la λ que la liga, o «libre». La segunda tabla hace la misma
pregunta en Scheme, sobre una `lambda` con dos `let` anidados: elegir qué forma liga el nombre
marcado, o «global» si no lo liga ninguna. Conviene dibujar las flechas en un papel antes de
responder.

<small>Fuentes: HtDP2e-ej-511, ML-8.25.</small>
:::

[Solución del ejercicio 6-4-05](./soluciones-6-4.md#ejercicio-6-4-05)

::: ejercicio 6-4-06 Constructores, selectores y predicados de términos
**(1)** Supone las secciones 4.1 y 4.5. Como los registros y las variantes de la sección 4.1, un
término se usa a través de una **interfaz**: predicados que dicen de qué tipo es, selectores que
sacan sus partes y constructores que lo arman. En la representación de la sección, una variable es
un símbolo distinto de `λ`, una abstracción es la lista `(λ x m)` y una aplicación, la lista
`(m n)`. `abstraccion?` y `parametro-de` ya están escritas (ejercicio 1-9-05).

- **A.** Escribir los predicados `variable?` y `aplicacion?` (una lista de dos elementos cuyo
  primero no es `λ`).
- **B.** Escribir los selectores `nombre-de-variable` (el símbolo de una variable), `cuerpo-de`,
  `operador-de` y `operando-de`, y los constructores `crea-variable`, `crea-abstraccion` y
  `crea-aplicacion`: `(crea-abstraccion 'x 'x)` vale `(λ x x)`.
- **C.** Escribir `termino?`, que recibe cualquier dato y responde si es un término bien formado a
  cualquier profundidad: una variable, una abstracción cuyo parámetro es una variable y cuyo cuerpo
  es un término, o una aplicación de dos términos. Escribirla con los predicados y selectores de A y
  B, y no con `car` y `cadr`.

<small>Fuentes: HtDP2e-ej-512, C311-a2-5.</small>
:::

[Solución del ejercicio 6-4-06](./soluciones-6-4.md#ejercicio-6-4-06)

::: ejercicio 6-4-07 Otra representación de los términos
**(1)** Supone la sección 4.1 y el ejercicio 6-4-06. Los términos se pueden representar también
como las **variantes etiquetadas** de la sección 4.1, donde el primer elemento de cada lista dice
qué es: una variable es `(var x)`, una abstracción es `(abs x m)`, con `x` un símbolo, y una
aplicación es `(apl m n)`. Así, $\lambda x.(x\,y)$ se escribe `(abs x (apl (var x) (var y)))`.
Escribir para esta representación la misma interfaz del ejercicio 6-4-06, con el mismo
significado: `variable?`, `abstraccion?`, `aplicacion?`, `nombre-de-variable`, `parametro-de`,
`cuerpo-de`, `operador-de`, `operando-de`, `crea-variable`, `crea-abstraccion`, `crea-aplicacion` y
`termino?`. Verificar corre las pruebas de 6-4-06 que usan solo la interfaz, sin cambiar ninguna, y
otras propias de esta representación.

<small>Fuentes: HtDP2e-ej-513.</small>
:::

[Solución del ejercicio 6-4-07](./soluciones-6-4.md#ejercicio-6-4-07)

::: ejercicio 6-4-08 Aparece y todas las variables
**(1)** Supone las secciones 3.8 y 4.5. Una **aparición** de una variable en un término es cada
lugar donde está escrita, salvo el sitio de ligadura: el parámetro que sigue a una λ no cuenta,
como en el ejercicio 6-4-02. El bloque trae la parte de la interfaz de 6-4-06 que hace falta, y
`sin-repetidos` del ejercicio 3-8-01.

- **A.** Escribir `(aparece? x t)`, que responde si la variable `x` aparece en el término `t`:
  `(aparece? 'x '(λ y x))` da `#t`, y `(aparece? 'x '(λ x y))`, `#f`.
- **B.** Escribir `(variables-de t)`, la lista de todas las apariciones de variables de `t`, de
  izquierda a derecha y con repetidos: `(variables-de '((λ y (f f)) (f y)))` da `(f f f y)`.
- **C.** Escribir `(variables-distintas t)`, las mismas variables sin repetidos, en el orden de su
  primera aparición: `(variables-distintas '((λ y (f f)) (f y)))` da `(f y)`.

<small>Fuentes: C311-a2-6, C311-a2-7, C311-a2-8, C311-a2.</small>
:::

[Solución del ejercicio 6-4-08](./soluciones-6-4.md#ejercicio-6-4-08)

::: ejercicio 6-4-09 Un término con x libre y ligada
**(1)** Una misma variable puede aparecer libre en un lugar de un término y ligada en otro, como la
$x$ de $(\lambda x.(x\,y)\;x)$ en el ★ 6-4-02. Definir `termino-1`, `termino-2` y `termino-3`, tres
términos distintos, escritos como listas, en los que la variable `x` aparece libre al menos una vez
y ligada al menos una vez. Verificar comprueba que cada uno es un término bien formado, que tiene una
`x` libre y una `x` ligada, y que los tres son distintos. En el editor, λ se escribe con el botón λ
del bloque o con Ctrl+\ (Cmd+\ en Mac).

<small>Fuentes: HtDP2e-ej-514.</small>
:::

[Solución del ejercicio 6-4-09](./soluciones-6-4.md#ejercicio-6-4-09)

::: ejercicio 6-4-10 La lambda currificada como dato
**(1)** Un programa de Scheme es una lista, y se puede armar como cualquier otra, con `list`, `cons`
o la cuasicita de la sección 1.4. Escribir:

- **A.** `lambda-con-parametros`, que recibe una lista de parámetros y un cuerpo y devuelve la
  expresión `lambda` con esos parámetros y ese cuerpo, como lista: con `'(x y)` y `'(+ x y)`, la
  lista `(lambda (x y) (+ x y))`. La fuente la llama `make-lambda`, una orden; aquí el nombre dice
  qué devuelve.
- **B.** `lambda-currificada`, que recibe lo mismo y devuelve la versión currificada de esa
  `lambda`, como en el ejemplo 6-4-azucar: una `lambda` de un solo parámetro por cada parámetro de
  la lista, anidadas en el mismo orden. Con `'(x y)` y `'(+ x y)`, la lista
  `(lambda (x) (lambda (y) (+ x y)))`. Sin parámetros, el resultado es el cuerpo solo, sin ninguna
  `lambda` alrededor.

Los programas armados son datos: no se ejecutan, y las pruebas los comparan con `equal?`. Supone las
secciones 1.4 y 3.4.

<small>Fuentes: PY-fa19-disc11.make-lambda, PY-sp22-hw07.curry-cook.</small>
:::

[Solución del ejercicio 6-4-10](./soluciones-6-4.md#ejercicio-6-4-10)

## Dificultad (2)

::: predecir 6-4-11 ¿Cambia el significado?
**(2)** Cada fila da una expresión, de la matemática o del cálculo lambda, y un cambio de nombre.
Salvo que la fila diga otra cosa, se renombran el sitio de ligadura y todas las apariciones que
liga. Decidir si la expresión renombrada significa lo mismo que la original. Hay casos sutiles: un
nombre nuevo que ya está ligado más adentro, un renombre que no toca todas las apariciones, una
variable que parece ligada y también es libre.

<small>Fuentes: ML-8.2.</small>
:::

[Solución del ejercicio 6-4-11](./soluciones-6-4.md#ejercicio-6-4-11)

::: predecir 6-4-12 Una abstracción aplicada a otra
**(2)** Aplicar $\lambda x.M$ a un argumento $N$ da $[N/x]M$. ¿Hace falta una regla aparte para
aplicar una abstracción a otra abstracción, como en $(\lambda x.(x\,x)\;\lambda y.y)$? En la
primera tabla, decidir si cada frase es verdadera o falsa. En la segunda, escribir como lista el
resultado de tres sustituciones en las que el término que entra es una abstracción, sin seguir
calculando lo que quede (eso es de la sección 6.5).

<small>Fuentes: ML-10.16.</small>
:::

[Solución del ejercicio 6-4-12](./soluciones-6-4.md#ejercicio-6-4-12)

::: ejercicio 6-4-13 or como let e if
**(2)** `(or e1 e2)` vale lo que vale `e1`, si no es falso, y si no, lo que vale `e2`. Se puede
reescribir con un `let` y un `if` que calculan `e1` una sola vez:
`(let ((v e1)) (if v v e2))`, con la variable `v`. Escribir:

- **A.** `expansion-de-or`, que recibe las dos expresiones como datos y devuelve ese `let`, como
  lista: con `'(memv 3 numeros)` y `'(list 3)`, la lista
  `(let ((v (memv 3 numeros))) (if v v (list 3)))`. La variable se llama siempre `v`.
- **B.** `expansion-de-or-larga`, que recibe una lista de expresiones y devuelve la expansión del
  `or` de todas, con un `let` dentro de otro, como `(or a b c)` es `(or a (or b c))`: con
  `'(a b c)`, la lista `(let ((v a)) (if v v (let ((v b)) (if v v c))))`. Sin expresiones, el
  resultado es `#f`, que es lo que vale `(or)`; con una sola, la expresión misma.

Las fuentes las llaman `make-or` y `make-long-or`, órdenes; aquí el nombre dice qué devuelven.
Supone las secciones 1.4 y 3.4.

<small>Fuentes: PY-fa22-disc11.make-or, PY-fa22-disc13.make-long-or.</small>
:::

[Solución del ejercicio 6-4-13](./soluciones-6-4.md#ejercicio-6-4-13)

::: ejercicio 6-4-14 De un switch a cond
**(2)** Scheme no tiene una forma `switch`, como la de C o Java, pero se puede escribir como dato y
traducir a un `cond`. Una expresión `(switch valor (caso resultado) …)` vale el resultado del primer
caso que es igual al valor. Escribir `cond-de-switch`, que recibe el `switch` como lista y devuelve el
`cond` equivalente, como lista: una cláusula por caso, en el mismo orden, que compara el valor con
el caso con `equal?`. Con `'(switch dia (1 "lunes") (2 "martes"))`, la lista
`(cond ((equal? dia 1) "lunes") ((equal? dia 2) "martes"))`.

El valor, el caso y el resultado son expresiones, y se copian como están: el valor se repite en cada
cláusula. Para comparar con un símbolo, el caso lo cita: `('rojo 1)`. El `switch` tiene al menos un
caso. La fuente la llama `switch-to-cond`, una orden; aquí el nombre dice qué devuelve. Supone las
secciones 1.4 y 5.1.

<small>Fuentes: PY-sp24-hw09.switch-to-cond.</small>
:::

[Solución del ejercicio 6-4-14](./soluciones-6-4.md#ejercicio-6-4-14)

::: ejercicio 6-4-15 Una potencia escrita como programa
**(2)** La potencia rápida de la sección 2.6 eleva `n` a la `p` con cuadrados y productos. Escribir
`expresion-de-potencia`, que no calcula la potencia: devuelve, como lista, la expresión de Scheme que
la calcularía, con los mismos pasos. Si `p` es 0, la expresión es el número 1; si `p` es par, es el
cuadrado de la expresión para $p/2$, escrito con un `let` que la nombra `m`,
`(let ((m expresión-para-p/2)) (* m m))`; si `p` es impar, es `(* n expresión-para-p−1)`. La base
`n` puede ser un número o un símbolo: `(expresion-de-potencia 'x 3)` vale
`(* x (let ((m (* x 1))) (* m m)))`. Supone las secciones 1.4 (cuasicita) y 2.6.

<small>Fuentes: PY-fa22-disc11.pow-expr.</small>
:::

[Solución del ejercicio 6-4-15](./soluciones-6-4.md#ejercicio-6-4-15)

## Dificultad (3)

::: predecir 6-4-16 Generar el generador de or
**(3)** Una cuasicita puede ir dentro de otra. Cada cuasicita sube un nivel, y cada coma baja uno:
solo se calcula lo que queda en el nivel de la cuasicita de afuera, y el resto queda en la lista.
Predecir el valor de cada expresión. El intérprete escribe las cuasicitas y las comas que quedan en
la lista con sus formas largas, `(quasiquote …)` y `(unquote …)`, como en la sección 1.4; la
respuesta se escribe igual.

<small>Fuentes: PY-fa22-disc11.make-make-or.</small>
:::

::: ejercicio 6-4-16 Generar el generador de or
Un programa que arma programas también es un programa, y se puede armar como dato. La definición de
`expansion-de-or` del ejercicio 6-4-13 es esta, con estos nombres:

```scheme sin-ejecutar
(define (expansion-de-or e1 e2)
  `(let ((v ,e1))
     (if v v ,e2)))
```

Escribir:

- **A.** `definicion-de-expansion-de-or`, cuyo valor es esa definición, como lista, escrita con una
  cuasicita.
- **B.** `definicion-de-or-con-nombre`, que recibe un símbolo y devuelve la misma definición con ese
  símbolo como nombre de la función, en lugar de `expansion-de-or`.

Las pruebas comparan las listas exactas. La lista no se ejecuta: la Parte I no usa `eval`. La fuente
la llama `make-make-or`, una orden; aquí el nombre dice qué es. Supone la sección 1.4 y el ejercicio
6-4-13.
:::

[Solución del ejercicio 6-4-16](./soluciones-6-4.md#ejercicio-6-4-16)

::: ejercicio 6-4-17 Llamadas de un solo operando
**(3)** En el cálculo lambda, una aplicación tiene un solo operando, y una función de varios
argumentos se aplica de a uno (ejemplo 6-4-azucar). Las expresiones de este ejercicio son datos de
un lenguaje sin formas especiales: un átomo (un símbolo o un número), o una **llamada**, que es
cualquier lista, con el operador primero y después sus operandos, al menos uno.

- **A.** Escribir `llamada-currificada`, que recibe un operador y una lista de operandos y devuelve
  la llamada que los pasa de a uno: `(llamada-currificada 'f '(a b c))` vale `(((f a) b) c)`. Sin
  operandos, devuelve el operador solo. No transforma nada por dentro de los operandos.
- **B.** Escribir `con-llamadas-de-un-operando`, que transforma una expresión en otra donde toda
  llamada, a cualquier profundidad (también la que está en el lugar del operador), tiene un solo
  operando: `(con-llamadas-de-un-operando '(f (g a b) c))` vale `((f ((g a) b)) c)`.

Supone la sección 4.5.

<small>Fuentes: PY-fa21-final.Q4a, PY-fa21-final.Q4c.</small>
:::

[Solución del ejercicio 6-4-17](./soluciones-6-4.md#ejercicio-6-4-17)

::: ejercicio 6-4-18 Todo let a lambda
**(3)** El ejercicio 1-8-41 escribió `let->lambda`, que reescribe como aplicación de una `lambda` el
`let` de más arriba de una expresión, y deja igual lo de adentro. Escribir `sin-let`, que lo
generaliza: recibe una expresión de Scheme como dato y devuelve la misma expresión con **cada**
`let` reescrito, a cualquier profundidad: en el cuerpo de un `let`, en las expresiones de sus
variables, dentro de una `lambda`, de un `if` o de una llamada. Lo citado, `(quote …)`, no se toca:
es un dato, no código. Cada `let` tiene un cuerpo de una sola expresión y no tiene nombre, y ninguna
variable se llama `let` ni `quote`.

```scheme sin-ejecutar
(sin-let '(* 2 (let ((x 3)) (let ((y x)) (+ x y)))))
; ⇒ (* 2 ((lambda (x) ((lambda (y) (+ x y)) x)) 3))
```

Supone las secciones 4.5 y 5.1.

<small>Fuentes: PY-sp23-proj04.opt.</small>
:::

[Solución del ejercicio 6-4-18](./soluciones-6-4.md#ejercicio-6-4-18)

::: ejercicio 6-4-19 Variables libres de un minilenguaje
**(3)** Un minilenguaje tiene cinco formas de expresión: un número, una variable (un símbolo),
`(+ e1 e2)`, `(if e1 e2 e3)` y `(let ((x1 e1) … (xk ek)) e)`. Sus `let` ligan como los de Scheme:
cada variable vale en el cuerpo `e`, y no en las expresiones `e1` … `ek`. `+` e `if` son palabras del
lenguaje, no variables. Escribir `libres-de-expresion`, que devuelve el conjunto de las variables
libres de una expresión, sin repetidos y en el orden de su primera aparición libre, de izquierda a
derecha:

- **A.** primero, para expresiones cuyos `let` tienen una sola variable;
- **B.** después, para `let` de varias variables, con `map`.

```scheme sin-ejecutar
(libres-de-expresion '(+ y (+ x y)))                ; ⇒ (y x)
(libres-de-expresion '(let ((x y)) (+ x z)))        ; ⇒ (y z)
(libres-de-expresion '(let ((x 1) (y x)) (+ x y)))  ; ⇒ (x)
```

El bloque trae `pertenece?` y `diferencia` de las secciones 3.2 y 3.8. Verificar prueba la versión
B, que incluye a la A. No es la función de las variables libres de un término del capítulo 9: el
lenguaje es otro, con `let` e `if` en lugar de λ. Supone las secciones 3.8, 4.5 y 5.1.

<small>Fuentes: CHI-C1-2.</small>
:::

[Solución del ejercicio 6-4-19](./soluciones-6-4.md#ejercicio-6-4-19)

::: ejercicio 6-4-20 Direcciones léxicas e índices de De Bruijn
**(3)** Supone la sección 4.5. Escribir `en-indices-de-bruijn`, que recibe un término y lo devuelve
sin los nombres de sus variables ligadas: cada abstracción `(λ x M)` pierde su parámetro y queda
`(λ M')`, y cada aparición ligada se reemplaza por la cantidad de λ que hay entre ella y la λ que la
liga, contando desde 0. Las variables libres quedan con su nombre. Así, $\lambda x.\lambda y.(x\,y)$
se escribe $\lambda.\lambda.(1\,0)$, y como lista:

```scheme sin-ejecutar
(en-indices-de-bruijn '(λ x (λ y (x y))))  ; ⇒ (λ (λ (1 0)))
(en-indices-de-bruijn '(λ x (x z)))        ; ⇒ (λ (0 z))
```

El índice de una aparición depende de lo que la rodea: conviene una función auxiliar con un
acumulador, la lista de las variables ligadas alrededor del término, de la más cercana a la más
lejana. El bloque trae la interfaz de los términos del ejercicio 6-4-06.

<small>Fuentes: C311-a3-1, HtDP2e-ej-517.</small>
:::

[Solución del ejercicio 6-4-20](./soluciones-6-4.md#ejercicio-6-4-20)

::: ejercicio 6-4-21 Alfa-equivalentes
**(3)** Supone la sección 4.5. Dos términos son **α-equivalentes** cuando difieren solo en los nombres
de sus variables ligadas: $\lambda x.(x\,z)$ y $\lambda y.(y\,z)$ lo son; $\lambda x.\lambda y.x$ y
$\lambda y.\lambda y.y$ no, porque el renombre capturó la variable. Escribir
`alfa-equivalentes?`, que recibe dos términos y responde si son α-equivalentes.

- **A.** Con `en-indices-de-bruijn`, del ejercicio 6-4-20, que el bloque trae escrita.
- **B.** Otra vez, sin índices: recorriendo los dos términos a la vez, con una lista de pares de
  variables ligadas, la más cercana primero. Verificar prueba la versión que quede escrita en el
  bloque.

<small>Fuentes: C311-F15-a2-D2.</small>
:::

[Solución del ejercicio 6-4-21](./soluciones-6-4.md#ejercicio-6-4-21)

::: ejercicio 6-4-22 Ligadas con nombres únicos
**(3)** Supone las secciones 3.9 y 4.5. Las expresiones son las de un Scheme chico, escritas como
datos: números, variables, `(lambda (x …) cuerpo)` con un solo cuerpo, y llamadas, que son todas las
demás listas. Se trata de renombrar las variables ligadas para que cada parámetro tenga un nombre
distinto de todos los demás: `v1`, `v2`, `v3`, …, en el orden en que aparecen los parámetros, de
izquierda a derecha. Se supone que la expresión no usa esos nombres.

La fuente lleva la cuenta de los nombres en una variable que se modifica. Aquí el número del
próximo nombre nuevo se pasa como argumento, y se **devuelve** junto con el resultado, en un par
`(valor . siguiente)`, como `aleatorio` de la biblioteca del curso.

- **A.** Escribir `renombrada`, que recibe una expresión, una tabla `renombres` de pares
  `(viejo . nuevo)` y el número `n` del próximo nombre nuevo, y devuelve el par de la expresión
  renombrada y el número del próximo nombre después de los que usó:

  ```scheme sin-ejecutar
  (renombrada 'y '((y . v2)) 7)            ; ⇒ (v2 . 7)
  (renombrada '(lambda (x) (f x)) '() 4)   ; ⇒ ((lambda (v4) (f v4)) . 5)
  ```

- **B.** Escribir `con-nombres-unicos`, que recibe una expresión y la devuelve renombrada desde `v1`:

  ```scheme sin-ejecutar
  (con-nombres-unicos '(lambda (x y) ((lambda (x) (+ x y)) x)))
  ; ⇒ (lambda (v1 v2) ((lambda (v3) (+ v3 v2)) v1))
  ```

El bloque trae `nombre-nuevo`, que da el símbolo `v` seguido de un número.

<small>Fuentes: 61A-H8.X.</small>
:::

[Solución del ejercicio 6-4-22](./soluciones-6-4.md#ejercicio-6-4-22)
