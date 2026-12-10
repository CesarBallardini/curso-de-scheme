# Práctica de la sección 6.3

Ejercicios de la sección «[6.3 Flujos y listas infinitas](./seccion-6-3.md)» del
[capítulo 6](./index.md). Los marcados con ★, «Iterar y buscar» y «Fibonacci y dobles factoriales a
partir de sí mismos», están en el texto de la sección. Los de esta página están ordenados por
dificultad, y son muchos más de los que caben en la semana: si hay cuarenta minutos, el recorrido
sugerido es **6-3-06**, **6-3-07** y **6-3-13**. El resto es práctica optativa, con solución y
pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-6-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `cabeza`, `cola`, `primeros`, `elemento`, `mapa-flujo` y los
demás nombres de flujos son los de los ejemplos de la sección, y cada bloque los trae ya escritos. En
las tablas, un flujo se pregunta siempre con `primeros`, `cabeza` o `elemento`; el valor de una
promesa sola se responde con la palabra `promesa`. Conviene recordar que `(primeros n s)` arma el
par de la posición n, uno más de los que devuelve.

## Dificultad (1)

::: predecir 6-3-03 Leer flujos
**(1)** El bloque trae los selectores y `mapa-flujo` del ejemplo 6-3-flujos, y define seis flujos.
`triples` e `impares` están definidos a partir de sí mismos; `luces` vuelve a su primer par;
`cuenta-atras` y `repartos` son mapas sobre los naturales, y `corto` es un par cuyo `cdr` promete
una lista común. Leer cada definición, escribir a mano sus primeros elementos y predecir el valor de
cada expresión: un valor, `error` o `promesa`. Conviene recordar qué pares arma `primeros` y cuáles
`elemento`.

<small>Fuentes: MITP-ps9-T1, FT98-PS5-T2, FT98-PS5-T1, 61A-L11.2.</small>
:::

[Solución del ejercicio 6-3-03](./soluciones-6-3.md#ejercicio-6-3-03)

::: ejercicio 6-3-04 Unos, naturales y múltiplos
**(1)** El flujo `unos` y los selectores están en el ejemplo 6-3-flujos.

- **A.** Escribir `naturales-desde`, que recibe un entero $n$ y devuelve el flujo $n, n+1, n+2,
  \ldots$
- **B.** Definir, con `mapa-flujo` sobre los naturales desde 0 o desde 1, tres flujos: `pares`, los
  pares positivos (2, 4, 6, …); `potencias-de-2` (1, 2, 4, 8, …), y `multiplos-de-3`, los múltiplos
  positivos de 3 (3, 6, 9, …). Para cada uno conviene escribir primero qué función da el elemento
  de cada posición.

<small>Fuentes: ST98-PS8-T2, MITP-ps9-L1, FT98-PS5-L1, PY-fa19-disc11.naturals,
PY-fa19-hw09.multiples-of-three.</small>
:::

[Solución del ejercicio 6-3-04](./soluciones-6-3.md#ejercicio-6-3-04)

::: predecir 6-3-05 Desazucarar los flujos
**(1)** En SICP los flujos se arman con `cons-stream`, una forma especial que no es de R5RS:
`(cons-stream a b)` quiere decir `(cons a (delay b))`. Este es su mapa sobre un flujo, con los
nombres de SICP para la cabeza y la cola:

```scheme sin-ejecutar
(define (stream-map f s)
  (cons-stream (f (stream-car s))
               (stream-map f (stream-cdr s))))
```

Tres traducciones a la notación del curso, sin `cons-stream`:

```scheme sin-ejecutar
; A
(define (mapa-flujo f s)
  (delay (cons (f (cabeza s))
               (mapa-flujo f (cola s)))))

; B
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (delay (mapa-flujo f (cola s)))))

; C
(define (mapa-flujo f s)
  (cons (f (cabeza s))
        (mapa-flujo f (cola s))))
```

Decidir de cuál de las tres habla cada frase de la primera tabla. Después, decidir si es cierta o
falsa cada frase de la segunda, sobre la `mapa-flujo` del ejemplo 6-3-flujos, que no tiene caso
base.

<small>Fuentes: ML-7.66, ML-7.67.</small>
:::

[Solución del ejercicio 6-3-05](./soluciones-6-3.md#ejercicio-6-3-05)

::: ejercicio 6-3-06 Map, escalar y combinar
**(1)** El bloque trae los selectores y `mapa-flujo` del ejemplo 6-3-flujos.

- **A.** Escribir `escalar-flujo`, que recibe un número $k$ y un flujo de números y devuelve el flujo
  de cada elemento multiplicado por $k$, y `combinar-flujos`, que recibe una función $f$ de dos
  argumentos y dos flujos, y devuelve el flujo de los `(f x y)`, con $x$ e $y$ en la misma posición
  de cada uno. Después, con `combinar-flujos`, escribir en una línea cada una `sumar-flujos`, la del
  ejemplo 6-3-implicitos, y `emparejar-flujos`, la del ejemplo 6-3-turnos, que da el flujo de los
  pares `(x . y)`.
- **B. (2)** Escribir `mapa-flujos`, que hace lo que `mapa-flujo` con cualquier cantidad de flujos,
  como `map` con varias listas: `f` recibe un elemento de cada flujo.
  `(primeros 3 (mapa-flujos + unos naturales naturales))` es `(1 3 5)`. Usa `apply` y la cantidad variable de
  argumentos de `suma-de`, del ejemplo de la sección 5.1.

Verificar prueba también flujos con una cola que daría error si se calculara.

<small>Fuentes: PY-fa19-disc11.map-stream, PY-fa17-hw11.scale-stream, PY-fa19-disc11.combine-with,
61A-H11.1a, ML-7.30.</small>
:::

[Solución del ejercicio 6-3-06](./soluciones-6-3.md#ejercicio-6-3-06)

::: ejercicio 6-3-07 Filtrar un flujo
**(1)** El texto usa dos filtros concretos: `de-fin-de-semana`, del ejemplo 6-3-turnos, que deja los
turnos de sábado y domingo, y `sin-multiplos`, del ejemplo 6-3-criba, que deja los números que no
son múltiplos de uno dado. Los dos tienen la misma forma, y solo cambia la pregunta que se le hace a
cada elemento. Escribir `filtrar-flujo`, que recibe un predicado `p` y un flujo `s`, y devuelve el
flujo de los elementos de `s` que cumplen `p`, en el mismo orden. Se supone que infinitos elementos
de `s` cumplen `p`. Verificar prueba también flujos con una cola que daría error si se calculara.

<small>Fuentes: ML-7.71, L21-ej18.</small>
:::

::: predecir 6-3-07 Filtrar un flujo
El bloque trae `sin-multiplos` y el flujo `datos`: 4, 9, 6, un par cuya cabeza divide por cero, y
otra vez desde el principio. Predecir el valor de cada expresión: un valor, `error` o `promesa`.
Conviene seguir, para cada una, qué colas de `datos` se fuerzan.
:::

[Solución del ejercicio 6-3-07](./soluciones-6-3.md#ejercicio-6-3-07)

::: ejercicio 6-3-08 Un tramo de un flujo
**(1)** Escribir `tramo-de-flujo`, que recibe un flujo `s` y dos posiciones, `desde` y `hasta`, y
devuelve la lista de los elementos de `s` en las posiciones `desde`, `desde` + 1, …, `hasta` − 1,
contando desde 0. Se supone que `desde` ≤ `hasta`; si son iguales, el tramo es la lista vacía.
`(tramo-de-flujo (naturales-desde 10) 2 5)` es `(12 13 14)`. Verificar prueba también un flujo con
un elemento que da error un par después del último del tramo.

<small>Fuentes: PY-fa19-disc11.slice.</small>
:::

[Solución del ejercicio 6-3-08](./soluciones-6-3.md#ejercicio-6-3-08)

::: ejercicio 6-3-09 Collatz como flujo
**(1)** El ejercicio [6-1-08](./practica-6-1.md) preguntaba si la función `collatz` termina con todo
natural positivo, y nadie lo sabe. Aquí la sucesión se escribe como flujo, que no necesita
terminar. El bloque trae `paso-de-collatz`, la regla del ejemplo 5-7-construccion-condicional: un
par se divide por 2, y un impar se multiplica por 3 y se le suma 1.

- **A.** Escribir `flujo-de-collatz`, que recibe un natural positivo $n$ y devuelve el flujo $n$,
  el paso de $n$, el paso de ese, y así. Después de 1 sigue con 4, 2, 1, 4, 2, 1, …
  `(primeros 6 (flujo-de-collatz 3))` es `(3 10 5 16 8 4)`.
- **B.** Escribir `largo-de-collatz`, que recibe $n$ y devuelve cuántos números tiene la sucesión
  desde $n$ hasta el primer 1, los dos incluidos. `(largo-de-collatz 3)` es 8.

<small>Fuentes: 61A-L11.4a, 61A-L11.4b.</small>
:::

[Solución del ejercicio 6-3-09](./soluciones-6-3.md#ejercicio-6-3-09)

::: ejercicio 6-3-10 La lista de Lucas
**(1)** La sucesión de Lucas empieza con 2 y 1, y después cada elemento es la suma de los dos
anteriores: 2, 1, 3, 4, 7, 11, 18, … Definir el flujo `lucas` a partir de sí mismo, con
`sumar-flujos`, como `fibonacci` en el ejercicio 6-3-02.

<small>Fuentes: UNAM-P5-H.</small>
:::

[Solución del ejercicio 6-3-10](./soluciones-6-3.md#ejercicio-6-3-10)

## Dificultad (2)

::: ejercicio 6-3-11 Secuencias como funciones de la posición
**(2)** Una secuencia infinita se puede escribir de tres maneras, y este ejercicio escribe las mismas
con cada una.

- **A.** Como función de la posición, contando desde 0, como `naturales-como-funcion` del ejemplo
  6-3-secuencias: escribir `factoriales-como-funcion`, cuyo valor en $i$ es $i!$, y
  `potencias-como-funcion`, que recibe $x$ y devuelve la función cuyo valor en $i$ es $x^i$. Los
  cuadrados ya están en el ejemplo.
- **B.** Como flujo definido a partir de sí mismo: escribir `flujo-de-cuadrados`, que empieza en 0
  y en el que cada elemento es el anterior más el impar que sigue ($0$, $0 + 1$, $1 + 3$, $4 + 5$,
  …), sin multiplicar, y `flujo-de-potencias`, que recibe $x$, empieza en 1 y en el que cada
  elemento es el anterior por $x$. Los factoriales ya están en el ejemplo 6-3-factoriales.
- **C.** Con las secuencias del ejercicio 6-2-05, que son un par de largo y función, un largo
  infinito se escribe con el símbolo `infinito`. Escribir `secuencia-infinita`, que recibe la
  función de cada posición y devuelve la secuencia de largo infinito, y con ella `potencias-de-3`,
  la secuencia 1, 3, 9, 27, …

El bloque trae los selectores de los flujos, `naturales-desde`, `mapa-flujo`, `sumar-flujos` y la
interfaz de las secuencias de 6-2-05. Verificar compara las representaciones entre sí, en la misma
posición.

<small>Fuentes: HtDP2e-ej-298, ML-7.25, ML-7.26, ML-7.27, ML-7.28, ML-7.56, CA-9.22.</small>
:::

[Solución del ejercicio 6-3-11](./soluciones-6-3.md#ejercicio-6-3-11)

::: ejercicio 6-3-12 Operaciones de listas, ahora infinitas
**(2)** Varias operaciones de listas de los capítulos 3 y 5 tienen su versión para flujos. Escribir:

- **A.** Con `mapa-flujo` y sin recursión, como las versiones con `map` del capítulo 5:
  `distribuido-a-izquierda-flujo`, el flujo de las listas `(x y)` para cada `y` de `s` (la
  `distribuido-a-izquierda` del ejercicio 5-2-05), y `reemplazados-flujo`, el flujo `s` con cada
  aparición de `viejo` cambiada por `nuevo` (la `reemplazados` del ejercicio 3-5-05).
- **B.** Las dos funciones de orden superior del ejercicio 5-2-20, con un flujo en lugar de una
  lista: `mapeo-de-tabla-flujo` recibe una tabla y un valor por omisión, y devuelve el
  procedimiento que convierte un flujo de claves en el flujo de sus valores en la tabla;
  `seleccion-de-flujo` recibe un flujo y devuelve el procedimiento que, dada una lista de
  posiciones desde 0, da la lista de los elementos del flujo en esas posiciones.
- **C.** `reemplazado-en-flujo`, el flujo `s` con el elemento de la posición `k` cambiado por `x`
  (la `reemplazado-en` del ejercicio 3-2-12).
- **D.** `traspuesta-de-flujos`, que recibe un flujo de flujos, las filas de una tabla infinita, y
  devuelve el flujo de sus columnas: el elemento $j$ del resultado es el flujo de los elementos $j$
  de cada fila.

El bloque trae los selectores, `naturales-desde`, `mapa-flujo` y `valor-de` de la sección 3.9.
Verificar prueba las funciones con un semáforo que se repite sin fin y con una tabla infinita de
números, siempre con `primeros` y `elemento`.

<small>Fuentes: ML-7.40, ML-7.38, ML-7.29.</small>
:::

[Solución del ejercicio 6-3-12](./soluciones-6-3.md#ejercicio-6-3-12)

::: predecir 6-3-13 Sumas parciales
**(2)** El bloque trae los selectores, `naturales-desde`, `sumar-flujos` y `multiplicar-flujos`, y
la tabla define tres flujos a partir de sí mismos. Predecir el valor de cada expresión: un valor,
`error` o `promesa`. Conviene escribir, para cada flujo, la ecuación que cumple su elemento $k+1$.

<small>Fuentes: 61A-H11.1d.</small>
:::

::: ejercicio 6-3-13 Sumas parciales
Escribir:

- **A.** `sumas-parciales`, que recibe un flujo de números $s_0, s_1, s_2, \ldots$ y devuelve el
  flujo $s_0,\ s_0 + s_1,\ s_0 + s_1 + s_2, \ldots$
- **B.** `acumulados-por-la-izquierda`, que recibe una función `f` de dos argumentos, un valor
  inicial y un flujo, y devuelve el flujo de los valores intermedios de plegar el flujo por la
  izquierda: `inicial`, `(f inicial s0)`, `(f (f inicial s0) s1)`, … Como en `plegar-izquierda`,
  `f` recibe lo acumulado primero.

Verificar prueba también que no se calculan elementos que nadie pidió.

<small>Fuentes: PY-fa19-lab12.partial-sums, ST98-PS8-T5, ML-7.32, ML-7.73.</small>
:::

[Solución del ejercicio 6-3-13](./soluciones-6-3.md#ejercicio-6-3-13)

::: predecir 6-3-14 Diferencias
**(2)** El bloque trae `sumas-parciales` del ejercicio 6-3-13, el flujo `numeros`, que repite 4, 7,
1 y 9 sin fin, y sus sumas parciales, `parciales`. Predecir el valor de cada expresión. En la última
fila, escribir una expresión que dé los primeros cinco elementos de las primeras diferencias de
`parciales` (el elemento 1 menos el 0, el 2 menos el 1, …) usando solo `primeros`, `cola` y
`numeros`.

<small>Fuentes: ML-7.34.</small>
:::

::: ejercicio 6-3-14 Diferencias
Con `combinar-flujos` del ejercicio 6-3-06, que el bloque trae, y sin recursión propia, escribir:

- **A.** `restar-flujos`, el flujo de las diferencias $a_0 - b_0,\ a_1 - b_1, \ldots$ de dos
  flujos de números.
- **B.** `primeras-diferencias`, el flujo $s_1 - s_0,\ s_2 - s_1,\ s_3 - s_2, \ldots$ de un flujo de
  números.

<small>Fuentes: ML-7.31, ML-7.33.</small>
:::

[Solución del ejercicio 6-3-14](./soluciones-6-3.md#ejercicio-6-3-14)

::: predecir 6-3-15 Un flujo que se intercala consigo mismo
**(2)** El bloque trae los selectores, `naturales-desde`, `mapa-flujo`, `filtrar-flujo` del
ejercicio 6-3-07 e `intercalar-flujos` del ejercicio 6-3-17, que da el primero de un flujo, el
primero del otro, el segundo del primero, y así. La tabla define cuatro flujos que se usan a sí
mismos: dentro de un `mapa-flujo`, de un intercalado o de un filtro. Predecir el valor de cada
expresión: un valor, `error` o `promesa`. Conviene escribir los primeros elementos a mano, y anotar
en qué posiciones cae cada uno de los dos flujos que se intercalan.

<small>Fuentes: 61A-F1.P11, 61A-F2.P6, 61A-F3.P11.</small>
:::

[Solución del ejercicio 6-3-15](./soluciones-6-3.md#ejercicio-6-3-15)

::: ejercicio 6-3-16 Selectores que aceptan listas
**(2)** Una lista común y un flujo se parecen: los dos son pares con el primero en el `car`. Se
quiere que los selectores acepten cualquiera de los dos. R5RS no trae un predicado que reconozca
una promesa, pero el `cdr` de una lista no vacía es un par o la lista vacía, y el de un flujo no es
ninguna de las dos cosas.

- **A.** Escribir `cabeza-de-flujo-o-lista` y `cola-de-flujo-o-lista`, que reciben un flujo o una
  lista no vacía y devuelven su primero y su resto: el resto de una lista es su `cdr`, y el de un
  flujo, su `cdr` forzado. Se llaman así para no redefinir `cabeza` y `cola`.
- **B.** Escribir `primeros-de-flujo-o-lista`, que da en una lista los primeros `n` elementos de un
  flujo, de una lista con al menos `n` elementos, o de una mezcla: una lista cuyo resto, en algún
  punto, es un flujo, o un flujo cuya cola es una lista.

Verificar prueba también una lista cuyos elementos son promesas, que no se tienen que forzar.

<small>Fuentes: 61A-MT3-2.P7.</small>
:::

[Solución del ejercicio 6-3-16](./soluciones-6-3.md#ejercicio-6-3-16)

::: ejercicio 6-3-17 Todos los enteros
**(2)** Los naturales se recorren en orden, uno tras otro. Los enteros no: si se empieza por los
positivos, nunca se llega a los negativos. Escribir:

- **A.** `intercalar-flujos`, que recibe dos flujos infinitos y devuelve el flujo del primero del
  primero, el primero del segundo, el segundo del primero, el segundo del segundo, y así.
- **B.** `enteros`, el flujo de todos los enteros, cada uno una sola vez: 0, 1, −1, 2, −2, …

El bloque trae `naturales-desde` y `mapa-flujo`. Verificar prueba que cualquier entero aparece en
una posición conocida.

<small>Fuentes: 61A-MT3-3.P7.</small>
:::

[Solución del ejercicio 6-3-17](./soluciones-6-3.md#ejercicio-6-3-17)

::: ejercicio 6-3-18 Los dígitos de una fracción
**(2)** Una **fracción propia** es un racional exacto $q$ con $0 \le q < 1$, como $1/7$ o $5/8$.
Escribir:

- **A.** `digitos-decimales`, el flujo de los dígitos de $q$ después de la coma. Si la expansión
  termina, como la de $5/8 = 0{,}625$, sigue con ceros.
- **B.** `aproximacion-decimal`, que recibe $q$ y un natural $n$, y devuelve el racional exacto que
  escriben los primeros $n$ dígitos de $q$: para $1/7$ y 4, $0{,}1428$, que Scheme escribe
  `357/2500`. Calcularlo a partir de los dígitos de A.

Toda la aritmética es exacta: ningún número tiene punto decimal.

<small>Fuentes: 61A-H11.2.</small>
:::

[Solución del ejercicio 6-3-18](./soluciones-6-3.md#ejercicio-6-3-18)

::: ejercicio 6-3-19 Tribonacci
**(2)** La sucesión de **Tribonacci** empieza con 0, 1, 1, y cada elemento siguiente es la suma de
los tres anteriores: 0, 1, 1, 2, 4, 7, 13, 24, … Definir el flujo `tribonacci` a partir de sí
mismo, como el Fibonacci del ejercicio 6-3-02, con `sumar-flujos`, que trae el bloque.

<small>Fuentes: C311-a7-B.</small>
:::

[Solución del ejercicio 6-3-19](./soluciones-6-3.md#ejercicio-6-3-19)

::: ejercicio 6-3-20 Más listas infinitas con nombre
**(2)** El bloque trae `ciclo` y `emparejar-flujos` del ejemplo 6-3-turnos, `iterado` y
`primero-en-flujo` del ejercicio 6-3-01, `mapa-flujo` y `combinar-flujos`. Con ellos, definir:

- **A.** `dialogo`, que recibe dos frases y devuelve el flujo que las alterna sin fin: la primera,
  la segunda, la primera… Una frase puede ser cualquier valor, por ejemplo una lista de símbolos
  como `(falta mucho)`.
- **B.** `palabras-numeradas`, que recibe una cadena y devuelve el flujo de esa cadena seguida de
  un espacio y un número, desde 1: `"fila 1"`, `"fila 2"`, … Con `iterado` y `mapa-flujo`
  (`number->string` da la cadena de un número, y `string-append` pega cadenas).
- **C.** `naturales-marcados`, el flujo de los naturales desde 1, cada uno en un par con el símbolo
  `si` o `no`, según sea múltiplo de 3 o no: `(1 . no)`, `(2 . no)`, `(3 . si)`… Sin dividir: las
  marcas salen de un ciclo.
- **D.** `multiplos-de`, que recibe un natural positivo $k$ y devuelve el flujo $k, 2k, 3k, \dots$,
  con `iterado`; y `minimo-comun-multiplo`, que recibe dos naturales positivos y devuelve el
  primero de los múltiplos del primero que es múltiplo del segundo, con `primero-en-flujo`.

<small>Fuentes: MK-ED-1..9.</small>
:::

[Solución del ejercicio 6-3-20](./soluciones-6-3.md#ejercicio-6-3-20)

::: ejercicio 6-3-21 Integrar y derivar series
**(2)** Una **serie de potencias** $a_0 + a_1 x + a_2 x^2 + a_3 x^3 + \cdots$ se representa con el
flujo de sus coeficientes: $a_0, a_1, a_2, a_3, \dots$ Por ejemplo, `(naturales-desde 1)` es la
serie $1 + 2x + 3x^2 + \cdots$ Definir:

- **A.** `integral-de-serie`, que recibe una serie y devuelve los coeficientes de su integral **sin
  el término constante**: $a_0/1, a_1/2, a_2/3, \dots$ El elemento $k$ es el coeficiente de
  $x^{k+1}$; la constante de integración se antepone aparte, con un `cons`.
- **B.** `derivada-de-serie`, que devuelve los coeficientes de la derivada:
  $a_1, 2a_2, 3a_3, \dots$

Con racionales exactos: `(primeros 4 (integral-de-serie (naturales-desde 1)))` es `(1 1 1 1)`, y
`(primeros 4 (derivada-de-serie (naturales-desde 1)))`, `(2 6 12 20)`.

<small>Fuentes: MITP-ps9-L5, FT98-PS5-L5, MITP-ps9-L8, FT98-PS5-L8.</small>
:::

[Solución del ejercicio 6-3-21](./soluciones-6-3.md#ejercicio-6-3-21)

::: predecir 6-3-22 Corregir el resto de una secuencia
**(2)** En el ejemplo 6-3-secuencias, una secuencia infinita es la función que da el elemento de
cada posición, desde 0, y `(resto-de-secuencia s)` es la función que corre las posiciones un lugar.
El bloque define `resto-de-secuencia`, `antepuesta` y `cuadrados`, como en el ejemplo. Primero,
predecir el valor de cada expresión. Después, clasificar cada frase según de qué valga: de las
listas finitas, de las secuencias infinitas (flujos o funciones de la posición), o de las dos.

<small>Fuentes: ML-7.22, ML-7.23.</small>
:::

::: ejercicio 6-3-22 Corregir el resto de una secuencia
Escribir `resto-protegido`, que recibe una secuencia y devuelve su resto, como
`resto-de-secuencia`, pero que aplicado a una posición negativa da error, en lugar de mostrar un
elemento que no le pertenece. El error se produce con `(error mensaje posicion)`, donde `mensaje`
es una cadena: `error` no es de R5RS, pero el curso lo admite para rechazar un dato.
:::

[Solución del ejercicio 6-3-22](./soluciones-6-3.md#ejercicio-6-3-22)

::: predecir 6-3-23 Lenguajes infinitos: unión, uno solo, opcional
**(2)** Una **cadena** es una lista de símbolos: `(s i)` es la cadena «si», y `()` es la cadena
vacía. Un **lenguaje** es un conjunto de cadenas, que se representa con un flujo de cadenas. Un
lenguaje puede ser finito: entonces el flujo termina en `'()`, como el flujo de éxitos de las reinas
perezosas de la sección, y el lenguaje vacío, sin ninguna cadena, es `'()`. El bloque define
`intercalar-flujos`, del ejercicio 6-3-17, un lenguaje finito, `respuestas`, y uno infinito,
`de-aes`, con las cadenas `(a)`, `(a a)`, `(a a a)`, …

- **A.** Predecir el valor de cada expresión: un valor, `error` o `promesa`. Una fila sin pregunta
  es un paso de la sesión.
- **B.** La **diferencia** de dos lenguajes $S$ y $T$ son las cadenas de $S$ que no están en $T$.
  Para saber si una cadena está en un lenguaje, se lo recorre hasta encontrarla o hasta que se
  acaba. Para cada cálculo, elegir si termina siempre o si hay casos en que no termina.

<small>Fuentes: ML-7.42, ML-7.44, ML-7.45, ML-7.48.</small>
:::

::: ejercicio 6-3-23 Lenguajes infinitos: unión, uno solo, opcional
Con la misma representación, escribir:

- **C.** `lenguaje-de-una-cadena`, el lenguaje que tiene solo la cadena `c`;
- **D.** `lenguaje-opcional`, el lenguaje que tiene la cadena vacía y después las cadenas de `s`;
- **E.** `union-de-lenguajes`, las cadenas de `a` y las de `b`, una de cada uno por turno,
  empezando por `a`. A diferencia de `intercalar-flujos`, cuando uno de los dos se acaba siguen
  las del otro, y cuando se acaban los dos, la unión termina en `'()`.

Un lenguaje dado como flujo puede repetir una cadena: la unión no tiene que quitar las repetidas.
Verificar prueba lenguajes finitos, infinitos y vacíos, y que la unión no pida el resto de `a`
para dar su primera cadena.
:::

[Solución del ejercicio 6-3-23](./soluciones-6-3.md#ejercicio-6-3-23)

::: ejercicio 6-3-24 El polvo de Cantor
**(2)** El **polvo de Cantor** se construye así: se parte del intervalo $[0, 1]$ y se le quita el
tercio del medio; a cada uno de los dos pedazos que quedan se le quita su tercio del medio, y así
sin fin. La **aproximación $n$** es lo que queda después de $n$ pasos: $2^n$ segmentos. Se
representa con la lista ordenada de los extremos de sus segmentos, de modo que cada dos números
seguidos son un segmento: la aproximación 1 es `(0 1/3 2/3 1)`. Con racionales exactos, definir:

- **A.** `extremos-de-cantor`, que recibe $n$ y devuelve la lista de la aproximación $n$.
- **B.** `aproximaciones-de-cantor`, el flujo de esas listas, desde la aproximación 0, que es
  `(0 1)`.
- **C.** `longitudes-de-cantor`, el flujo de las longitudes totales de las aproximaciones, desde la
  0: 1, 2/3, 4/9, …

<small>Fuentes: ML-7.57, ML-7.58, ML-7.59.</small>
:::

[Solución del ejercicio 6-3-24](./soluciones-6-3.md#ejercicio-6-3-24)

::: predecir 6-3-25 Una curva de cuadrados
**(2)** Una **curva de cuadrados** se construye así: se parte del cuadrado de lado 1. En el paso 1,
en el medio de cada lado, de 3/8 a 5/8 de su largo, se levanta hacia afuera un cuadrado de lado
1/4. En cada paso siguiente, sobre cada uno de los tres lados de afuera de cada cuadrado recién
levantado se levanta otro, de lado 1/4 del suyo, también en el medio. Antes de programar, dibujar
los dos primeros pasos y escribir cada número que se pide.

<small>Fuentes: ML-7.60, ML-7.61, ML-7.62, ML-7.63, ML-7.64.</small>
:::

::: ejercicio 6-3-25 Una curva de cuadrados
Un punto es una lista `(x y)`. El bloque trae `trasladado` (un punto movido por un desplazamiento),
`desplazamiento` (de un punto a otro), `escalado` (un desplazamiento multiplicado por un número) y
`girado` (un desplazamiento con un cuarto de vuelta en el sentido de las agujas del reloj: hacia
afuera de un lado que se recorre en el sentido contrario). Con racionales exactos, definir:

- **A.** `vertices-de-lado`, que recibe los extremos $p$ y $q$ de un lado y un natural $n$, y
  devuelve la lista de los vértices de ese lado después de $n$ pasos, desde $p$ y sin $q$. Si $n$
  es 0, el lado es recto: `(p)`. Si no, con $d$ el desplazamiento de $p$ a $q$, $a = p + \frac38 d$,
  $b = p + \frac58 d$ y $r = \frac14$ de $d$ girado: $p$; los vértices de los lados de $a$ a
  $a + r$, de $a + r$ a $b + r$ y de $b + r$ a $b$, después de $n - 1$ pasos; y $b$. Y
  `vertices-de-la-curva`, que recibe $n$ y devuelve los vértices de los cuatro lados del cuadrado
  después de $n$ pasos, desde `(0 0)`, en el sentido contrario al de las agujas del reloj.
- **B.** `aproximaciones-de-la-curva`, el flujo de esas listas, desde el paso 0.
- **C.** `perimetros-de-la-curva`, el flujo de los perímetros, desde el paso 0: 4, 6, …
- **D.** `areas-de-la-curva`, el flujo de las áreas, desde el paso 0: 1, 5/4, …
:::

[Solución del ejercicio 6-3-25](./soluciones-6-3.md#ejercicio-6-3-25)

::: ejercicio 6-3-26 Un ejecutor de órdenes
**(2)** Una agenda de teléfonos es una tabla de la sección 3.9, con pares `(nombre . numero)`: el
nombre es un símbolo y el número, una cadena. Una **orden** es una lista: `(buscar nombre)`,
`(definir nombre numero)` o `(borrar nombre)`. El bloque trae `resultado-de-orden`, que responde a
una orden y devuelve la respuesta y la agenda que queda, en un par `(respuesta . agenda)`: el
número, para `buscar`, y `hecho`, para las otras dos. No revisa nada.

- **A.** Cambiar `resultado-de-orden` para que buscar un nombre que no está responda
  `(error no-esta nombre)`, y borrarlo, `(aviso no-estaba nombre)`, sin cambiar la agenda. Además,
  la orden `(orden-ilegal entrada)` responde `(error orden-ilegal entrada)`, también sin cambiar la
  agenda.
- **B.** Escribir `orden-leida`, que recibe una entrada cualquiera y la devuelve tal cual si es una
  orden de las tres formas, o devuelve `(orden-ilegal entrada)` si no: `(orden-leida '(buscar))` es
  `(orden-ilegal (buscar))`.
- **C.** Escribir `respuestas`, que recibe un flujo de entradas y una agenda, y devuelve el flujo de
  las respuestas: cada entrada se lee con `orden-leida` y se ejecuta con la agenda que dejó la
  anterior. El flujo de entradas puede ser infinito: pedir las primeras respuestas no tiene que leer
  más entradas que las que hacen falta.

<small>Fuentes: ML-7.78, ML-7.79.</small>
:::

[Solución del ejercicio 6-3-26](./soluciones-6-3.md#ejercicio-6-3-26)

::: ejercicio 6-3-41 Aproximaciones: cambiar solo el selector
**(2)** Un cálculo por aproximaciones tiene dos piezas: un **generador**, el flujo de las
aproximaciones, y un **selector**, que elige una, como `limite-con-tolerancia` del ejercicio 6-3-31.
El bloque trae `limite-con-tolerancia`, `iterado` y `mapa-flujo`. Cambiando una pieza por vez,
definir:

- **A.** Otro selector: `limite-relativo`, que recibe una tolerancia y un flujo, y devuelve el
  primer elemento $b$, desde el segundo, tal que el cociente $a/b$ con el anterior $a$ difiere de 1
  en menos que la tolerancia. Se supone que ningún elemento es 0. Sirve para números muy chicos o
  muy grandes, donde una diferencia fija no dice nada.
- **B.** Otro generador: `pendientes`, que recibe una función $f$, un número $x$ y un incremento
  $h_0$, y devuelve el flujo de las pendientes $\frac{f(x + h) - f(x)}{h}$ con
  $h = h_0, h_0/2, h_0/4, \dots$, con `iterado` y `mapa-flujo`.
- **C.** `pendiente-aproximada`, que recibe una tolerancia, $f$, $x$ y $h_0$, y devuelve la primera
  de las pendientes que difiere de la anterior en menos que la tolerancia, con el selector de
  siempre.

Con racionales exactos: `(primeros 3 (pendientes (lambda (x) (* x x)) 3 1))` es `(7 13/2 25/4)`.

<small>Fuentes: WFM-ej-relativa, WFM-ej-derivada-numerica.</small>
:::

[Solución del ejercicio 6-3-41](./soluciones-6-3.md#ejercicio-6-3-41)

## Dificultad (3)

::: predecir 6-3-27 Secuencias que pueden terminar
**(3)** El flujo de éxitos de las reinas perezosas de la sección puede terminar: es `'()` o un par
con su cola prometida. Un **flujo que puede terminar** es el flujo vacío o un par con un elemento y
la promesa de otro flujo que puede terminar. Su **contrato** tiene cinco operaciones y cinco leyes:

| Ley | |
|---|---|
| `(flujo-vacio? flujo-vacio)` | `#t` |
| `(flujo-vacio? (crea-flujo x p))` | `#f` |
| `(cabeza (crea-flujo x p))` | `x` |
| `(cola (crea-flujo x p))` | el valor de `(force p)` |
| `(crea-flujo x p)` | no fuerza la promesa `p` |

Para cada frase, elegir si es verdadera, si es falsa o si el contrato no dice nada.

<small>Fuentes: ML-7.41, ML-7.77.</small>
:::

::: ejercicio 6-3-27 Secuencias que pueden terminar
Escribir:

- **A.** `flujo-vacio`, `flujo-vacio?` y `crea-flujo`, que cumplan el contrato con la `cabeza` y la
  `cola` de siempre, que trae el bloque;
- **B.** `flujo-de-lista`, el flujo de los elementos de una lista, en orden, y `lista-de-flujo`, la
  lista de los elementos de un flujo que termina;
- **C.** `mapa-flujo` para estos flujos: los `(f x)` de los `x` del flujo, que termina si el flujo
  termina, sin aplicar `f` a los elementos que nadie pide.

Verificar prueba las leyes del contrato, la ida y vuelta entre listas y flujos, y `mapa-flujo` con
flujos vacíos, finitos e infinitos.
:::

[Solución del ejercicio 6-3-27](./soluciones-6-3.md#ejercicio-6-3-27)

::: predecir 6-3-28 Una lista que se contiene a sí misma
**(3)** El ejemplo 6-3-flujos empieza con `(define unos-sin-promesa (cons 1 unos-sin-promesa))`, que
da error. Pero ¿es contradictorio que exista un valor $L$ con $L$ = `(cons 1 L)`? Se razona solo
con las leyes de los pares y de la lista vacía:

- `(car (cons a b))` es `a`, y `(cdr (cons a b))` es `b`;
- `(null? (cons a b))` es `#f`, y `(null? '())` es `#t`.

- **A.** Para cada frase sobre $L$, elegir si es verdadera, si es falsa o si las leyes no lo
  deciden.
- **B.** El bloque define `unos` como en la sección. Predecir el valor de cada expresión: un
  valor, `error` o `promesa`.

<small>Fuentes: ML-2.25.</small>
:::

[Solución del ejercicio 6-3-28](./soluciones-6-3.md#ejercicio-6-3-28)

::: predecir 6-3-29 Los números de Hamming
**(3)** Los **números de Hamming** son los naturales positivos que no tienen otros factores primos
que 2, 3 y 5: 1, 2, 3, 4, 5, 6, 8, 9, 10, 12, … El bloque los obtiene de la manera lenta, con
`filtrar-flujo` sobre los naturales desde 1 y un predicado que divide por 2, 3 y 5 mientras puede.
Después arma `triples`, el flujo de sus triples. Predecir el valor de cada expresión: un valor,
`error` o `promesa`. Para cada elemento de `triples`, pensar qué elemento de los números de Hamming
necesita.

<small>Fuentes: ML-7.55.</small>
:::

::: ejercicio 6-3-29 Los números de Hamming
- **A.** Escribir `mezclar-flujos`, que recibe dos flujos crecientes y devuelve su mezcla ordenada,
  sin repetidos: cuando las dos cabezas son iguales, el número va una sola vez. La mezcla no debe
  forzar ninguna cola para dar su cabeza.
- **B.** Definir `numeros-de-hamming` **a partir de sí mismo**, sin probar los naturales uno por
  uno: todo número de Hamming mayor que 1 es el doble, el triple o el quíntuplo de otro número de
  Hamming. Entonces el flujo es 1, seguido de la mezcla de los dobles, los triples y los quíntuplos
  del propio flujo, que se obtienen con `escalar-flujo` (la del ejercicio 6-3-06, que el bloque
  trae). Verificar pide el elemento 400, que con el filtro de la tabla costaría probar más de
  trescientos mil naturales.

<small>Fuentes: 61A-H11.1e, ML-7-ej8, ML-7.68.</small>
:::

[Solución del ejercicio 6-3-29](./soluciones-6-3.md#ejercicio-6-3-29)

::: ejercicio 6-3-30 Exponencial, seno y coseno como series
**(3)** Una **serie de potencias** $a_0 + a_1 x + a_2 x^2 + \cdots$ se representa con el flujo de sus
coeficientes $a_0, a_1, a_2, \ldots$, todos racionales exactos. El bloque trae `integral-de-serie`
(la del ejercicio 6-3-21: $a_0/1, a_1/2, a_2/3, \ldots$, los coeficientes de la integral desde
$x^1$), `sumas-parciales` (la del 6-3-13), `escalar-flujo`, `sumar-flujos` y `multiplicar-flujos`.

- **A.** Definir `serie-exponencial`, la serie de $e^x$, $1, 1, 1/2, 1/6, 1/24, \ldots$, **a partir
  de sí misma**: $e^x$ es su propia derivada, así que es 1 más la integral de $e^x$.
- **B.** Definir `serie-coseno` y `serie-seno`, cada una a partir de la otra: el seno es la integral
  del coseno, y el coseno es 1 menos la integral del seno.
- **C.** Escribir `producto-de-series`, el producto de dos series. Conviene escribir
  $A = a_0 + x A'$, donde $A'$ es la serie de la cola.
- **D.** Escribir `inversa-de-serie`, que recibe una serie $S$ con $a_0 = 1$ y devuelve la serie
  $I$ tal que $S \cdot I = 1$. Con $S = 1 + x R$, la inversa cumple $I = 1 - x (R \cdot I)$.
- **E.** Escribir `aproximaciones-de-exponencial`, que recibe un número $x$ y devuelve el flujo de
  las sumas parciales de la serie de $e^x$ en ese punto: $1$, $1 + x$, $1 + x + x^2/2$, … Con $x$
  racional, cada aproximación es exacta; Verificar compara una lejana con el valor de $e$.

<small>Fuentes: ML-7.35, ML-7.36, 61A-H11.X1, 6037-rec7, PY-fa19-disc11.exp.</small>
:::

[Solución del ejercicio 6-3-30](./soluciones-6-3.md#ejercicio-6-3-30)

::: ejercicio 6-3-31 Pares de enteros y tolerancia
**(3)** El bloque trae `iterado` (ejercicio 6-3-01) e `intercalar-flujos` (ejercicio 6-3-17).
Definir:

- **A.** `limite-con-tolerancia`, que recibe una tolerancia y un flujo de aproximaciones, y
  devuelve el primer elemento, desde el segundo, que difiere del anterior en menos que la
  tolerancia, en valor absoluto. Se supone que alguno lo cumple. Con las aproximaciones de Newton a
  la raíz de 2 desde 1, que son 1, 3/2, 17/12, 577/408, …, y tolerancia 1/100, es 577/408.
- **B.** `pares-intercalados`, que recibe dos flujos $s$ y $t$ y devuelve el flujo de todos los
  pares `(si . tj)` con $i \le j$, en este orden: primero el par de las dos cabezas; después,
  intercalados con `intercalar-flujos`, los pares de la cabeza de $s$ con cada elemento de la cola
  de $t$, y los `pares-intercalados` de las dos colas. Con los naturales desde 1, empieza
  `(1 . 1)`, `(1 . 2)`, `(2 . 2)`, `(1 . 3)`, `(2 . 3)`, …

<small>Fuentes: 61A-H11.1f.</small>
:::

::: predecir 6-3-31 Pares de enteros y tolerancia
Primero, predecir el valor de cada expresión: un valor o `no-termina`. El bloque define
`pares-sin-demora`, una versión más corta de los pares, que no arma el primero a mano. Después,
escribir cuántos pares hay antes de cada uno en `(pares-intercalados (naturales-desde 1)
(naturales-desde 1))`: la respuesta es un número, o una expresión que lo calcule, como
`(expt 2 10)`.
:::

[Solución del ejercicio 6-3-31](./soluciones-6-3.md#ejercicio-6-3-31)

::: ejercicio 6-3-32 Las torres de Hanoi como flujo
**(3)** Las varillas son `a`, `b` y `c`, y los discos, numerados desde 1, el más chico, empiezan todos
en `a`. Una jugada es un par `(de . a)`, como en el ejercicio 1-8-43, cuyo `hanoi` trae el bloque.

- **A.** Definir `jugadas-de-hanoi`, un flujo **infinito** de jugadas tal que, para cada $n$, las
  primeras $2^n - 1$ llevan los $n$ discos más chicos de `a` a otra varilla. La jugada que sigue
  mueve el disco $n + 1$, que tiene que ir a la varilla libre, así que la varilla de llegada
  alterna: los discos van a `c` cuando $n$ es impar y a `b` cuando es par. Las 7 primeras jugadas
  son las de `(hanoi 3 'a 'c 'b)`, y las 15 primeras, las de `(hanoi 4 'a 'b 'c)`.
- **B.** Definir `discos-movidos`, el flujo del disco que mueve cada jugada: 1, 2, 1, 3, 1, 2, 1, 4, …

El bloque trae también `flujo-de-lista` y `concatenado-diferido`, del ejemplo 6-3-primera-solucion,
para poner una lista delante de la promesa de un flujo. Supone la sección 1.8.

<small>Fuentes: 61A-H11.X2.</small>
:::

[Solución del ejercicio 6-3-32](./soluciones-6-3.md#ejercicio-6-3-32)

::: ejercicio 6-3-33 Patrones de tejido
**(3)** En un telar, el hilo horizontal pasa por arriba o por abajo de cada hilo vertical, y esa
elección es el patrón del tejido. Un **patrón** se representa con una lista de los símbolos `arriba`
y `abajo`, con al menos uno de cada (si no, el hilo no queda entrelazado), y puede tener cualquier
largo. Definir `patrones-de-tejido`, el flujo de todos los patrones, de menor a mayor largo; dentro
de un mismo largo, en el orden del diccionario, con `arriba` antes que `abajo`:

```scheme sin-ejecutar
(primeros 4 patrones-de-tejido)
; ⇒ ((arriba abajo) (abajo arriba) (arriba arriba abajo) (arriba abajo arriba))
```

El bloque trae `flujo-de-lista` y `concatenado-diferido` del ejemplo de las reinas perezosas, y
`filtrar`, de listas. Verificar prueba los primeros de cada largo, cuántos hay de largo 4 y que
todos tengan los dos símbolos.

<small>Fuentes: 61A-MT3-1.P7.</small>
:::

[Solución del ejercicio 6-3-33](./soluciones-6-3.md#ejercicio-6-3-33)

::: ejercicio 6-3-34 Corridas no decrecientes
**(3)** Una **corrida no decreciente** de un flujo de números es un tramo de elementos seguidos en
el que ninguno es menor que el anterior, y que no se puede alargar: el elemento que la sigue es
menor que su último. Escribir `corridas-no-decrecientes`, que recibe un flujo de números y devuelve
el flujo de sus corridas, cada una en una lista. Por ejemplo, el ciclo de 1, 2, 2, 5, 3, 4, 1 tiene
las corridas `(1 2 2 5)`, `(3 4)`, `(1 1 2 2 5)`, `(3 4)`, … Se supone que el flujo baja infinitas
veces, para que cada corrida sea finita. El bloque trae `ciclo`, del ejemplo 6-3-turnos, para
probar.

<small>Fuentes: PY-fa19-hw09.nondecreastream.</small>
:::

[Solución del ejercicio 6-3-34](./soluciones-6-3.md#ejercicio-6-3-34)

::: ejercicio 6-3-35 ¿Es un flujo cíclico?
**(3)** Un flujo es **cíclico en la memoria** cuando, avanzando por sus colas, se vuelve a un par ya
visitado: el mismo par, según `eq?`, y no uno con los mismos elementos. `unos` lo es, porque su cola
es él mismo. Como un flujo que no es cíclico no se termina de recorrer, cada función recibe un
`tope`.

- **A.** Escribir `ciclico?`, que recibe un flujo y un tope y responde si alguno de los primeros
  `tope` pares del flujo es uno de los anteriores. Recordar los pares visitados.
- **B.** Escribir `ciclico-con-dos-punteros?`, que responde lo mismo sin recordar los pares: un
  puntero avanza de a un par y otro de a dos, y el flujo es cíclico si llegan al mismo par en menos
  de `tope` pasos.

Antes de probar, predecir qué responden con `(ciclo '(1 2))`, del ejemplo 6-3-turnos, que el bloque
trae.

<small>Fuentes: PY-fa17-hw11.has-cycle.</small>
:::

[Solución del ejercicio 6-3-35](./soluciones-6-3.md#ejercicio-6-3-35)

::: ejercicio 6-3-36 Longitudes de corridas de un flujo
**(3)** La **codificación por longitudes de corridas** cambia cada tramo de elementos iguales
seguidos por una lista con el elemento y la cantidad: `a a b c c c` se codifica `(a 2) (b 1) (c 3)`.

- **A.** Escribir `longitudes-de-corridas`, que recibe un flujo y devuelve el flujo de sus corridas
  codificadas así, comparando con `equal?`. El flujo puede ser infinito, siempre que cada corrida
  sea finita, o terminar en `'()`, como los que arma `flujo-de-lista`; en ese caso, el resultado
  también termina.
- **B.** Escribir `lista-de-flujo`, que recibe un flujo que termina en `'()` y devuelve la lista de
  sus elementos: la inversa de `flujo-de-lista`, que el bloque trae del ejemplo
  6-3-primera-solucion. Con las dos se puede probar la parte A con listas comunes.

<small>Fuentes: PY-sp18-lab13.rle.</small>
:::

[Solución del ejercicio 6-3-36](./soluciones-6-3.md#ejercicio-6-3-36)

::: ejercicio 6-3-37 Reales computables
**(3)** Un número real como $\sqrt{2}$ no tiene una escritura finita, pero sí un flujo de
aproximaciones racionales cada vez mejores. Se llama **real computable** a un flujo de racionales
exactos $x_0, x_1, x_2, \ldots$ cuyo elemento $k$ está a distancia $1/2^k$ o menos del real $x$
que representa. El bloque trae dos: `raiz-de-2`, por bisección, y `numero-e`, con las sumas de la
serie de $e$. Cada operación tiene que devolver un flujo con la misma garantía.

- **A.** Escribir `real-de-racional`, el real computable de un racional $q$.
- **B.** Escribir `suma-de-reales` y `diferencia-de-reales`. Sumar $x_k + y_k$ no alcanza: el error
  puede llegar a $2/2^k$.
- **C.** Escribir `producto-de-reales`. El error de $x_k y_k$ depende del tamaño de $x$ y de $y$;
  conviene acotarlos con $|x| \le |x_0| + 1$ y $|y_k| \le |y_0| + 2$, y usar elementos de una posición
  más lejana.
- **D.** Escribir `orden-aproximado`, que recibe dos reales $x$ e $y$ y una posición $k$, y devuelve
  `menor` si con $x_k$ e $y_k$ se sabe que $x < y$, `mayor` si se sabe que $x > y$, y `cerca` si $x_k$
  e $y_k$ difieren en $2/2^k$ o menos.

Verificar compara las sumas y los productos con su valor, sin mirar los elementos exactos, que
dependen de cada solución.

<small>Fuentes: ML-7.37.</small>
:::

[Solución del ejercicio 6-3-37](./soluciones-6-3.md#ejercicio-6-3-37)

::: ejercicio 6-3-38 Concatenación y clausuras de lenguajes
**(3)** Con los lenguajes del ejercicio 6-3-23 (flujos de cadenas que terminan en `'()` si son
finitos), concatenar dos cadenas es hacer su `append`. El bloque trae `lenguaje-de-una-cadena` y
`union-de-lenguajes` de ese ejercicio, y `flujo-de-lista` y `concatenado-diferido` del ejemplo
de las reinas perezosas. Escribir:

- **A.** `concatenacion-de-lenguajes`, el lenguaje de las cadenas $st$, con $s$ de `a` y $t$ de `b`.
  Cada una tiene que aparecer en alguna posición, aunque `a` y `b` sean infinitos, y si los dos
  son finitos el flujo termina. El orden es libre. Una manera es recorrer los pares en diagonal:
  primero $s_0t_0$; después $s_1t_0$ y $s_0t_1$; después $s_2t_0$, $s_1t_1$ y $s_0t_2$, y así.
- **B.** `clausura-positiva`, el lenguaje $S^+$ de las concatenaciones de una o más cadenas de `s`.
- **C.** `clausura-de-kleene`, el lenguaje $S^*$: la cadena vacía y las cadenas de $S^+$.

Pista: $S^+$ es la concatenación de $S$ con $S^*$. Como el orden es libre, Verificar no compara
el flujo entero: prueba que ciertas cadenas aparezcan entre las primeras, que la cadena vacía no esté
en $S^+$ y que la concatenación de dos finitos termine.

<small>Fuentes: ML-7.43, ML-7.46, ML-7.47, ML-7.49.</small>
:::

[Solución del ejercicio 6-3-38](./soluciones-6-3.md#ejercicio-6-3-38)

::: ejercicio 6-3-39 Un árbol infinito de cadenas binarias
**(3)** Un **árbol infinito** es un nodo con una raíz y dos hijos que son promesas de árboles
infinitos. No tiene árbol vacío ni hojas: cada nodo tiene sus dos hijos, que se calculan cuando se
piden. Los nombres siguen la interfaz de los árboles binarios de la sección 4.2, con un sufijo
propio para no confundirlos. Escribir:

- **A.** `crea-arbol-infinito`, que recibe la raíz y las promesas de los dos hijos, y los
  selectores `arbol-infinito-raiz`, `arbol-infinito-izq` y `arbol-infinito-der`, que dan los hijos
  ya forzados;
- **B.** `mapa-arbol-infinito`, el árbol de los `(f x)` de los nodos `x`, sin aplicar `f` a los
  nodos que nadie pide, con su firma en el comentario;
- **C.** `cadenas-binarias`, el árbol de todas las cadenas de ceros y unos, escritas como listas: la
  raíz es `()`, el hijo izquierdo es el mismo árbol con un 0 adelante de cada cadena, y el derecho,
  con un 1. Definirlo a partir de sí mismo, con `mapa-arbol-infinito`;
- **D.** `arbol-de-iterados`, el árbol cuya raíz es `x` y cuyos hijos son los árboles de iterados
  de `(f x)` y de `(g x)`: el `iterado` del ★ 6-3-01, con dos funciones en lugar de una.

```scheme sin-ejecutar
(arbol-infinito-raiz (arbol-infinito-der (arbol-infinito-izq cadenas-binarias)))  ; ⇒ (0 1)
```

Verificar prueba caminos en `cadenas-binarias`, mapas, el árbol de iterados que numera los nodos
nivel por nivel, y que nada fuerce un hijo que nadie pide.

<small>Fuentes: ML-7-ej7, ML-7.53, WFM-ej-arbol-de-juego.</small>
:::

::: predecir 6-3-39 Un árbol infinito de cadenas binarias
Con la representación de la solución (la lista de la raíz y las dos promesas), elegir el tipo de
cada expresión. `(arbol-infinito-de t)` es un árbol infinito cuyos nodos son de tipo `t`.
:::

[Solución del ejercicio 6-3-39](./soluciones-6-3.md#ejercicio-6-3-39)

::: ejercicio 6-3-40 Reducciones parciales por la derecha
**(3)** Escribir `acumulados-por-la-derecha`, que recibe una función `f` de dos argumentos, un
valor `inicial` y una lista finita `l`, y devuelve la lista de los plegados por la derecha de cada
cola de `l`, desde la lista entera hasta la vacía. El primero es el plegado de toda la lista, como
lo da `plegar-derecha` de la sección 5.6, y el último es `inicial`:

```scheme sin-ejecutar
(acumulados-por-la-derecha + 0 '(4 7 2))     ; ⇒ (13 9 2 0)
(acumulados-por-la-derecha cons '() '(a b))  ; ⇒ ((a b) (b) ())
```

Es el `scanr` de Haskell. Verificar prueba también la lista vacía, una resta, en la que el orden
importa, y funciones que arman listas.

<small>Fuentes: ML-7.72.</small>
:::

::: predecir 6-3-40 Reducciones parciales por la derecha
Los acumulados por la izquierda del ejercicio 6-3-13 tienen sentido sobre un flujo infinito. ¿Y los
de la derecha? Para cada cálculo, elegir si termina o no termina.
:::

[Solución del ejercicio 6-3-40](./soluciones-6-3.md#ejercicio-6-3-40)
