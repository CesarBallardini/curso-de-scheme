# Práctica de la sección 6.8

Ejercicios de la sección «[6.8 Prueba por inducción](./seccion-6-8.md)» del [capítulo 6](./index.md).
Los marcados con ★, «La suma de las potencias de 2» y «La longitud de una concatenación», están en
el texto de la sección. Los de esta página están ordenados por dificultad: si hay tres cuartos de
hora, el recorrido sugerido es **6-8-09** (concatenar: neutro y asociativa) y **6-8-08** (iguales? cumple su especificación). El resto es práctica optativa, con solución. Las soluciones,
con cada demostración escrita entera, están en la [página de soluciones](./soluciones-6-8.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Casi todos son **demostraciones guiadas**, como las de la sección: el contexto trae las
definiciones, copiadas de su sección, y unos testigos; en cada tabla de pasos se elige la
justificación de cada igualdad, o «no vale» si es falsa o usa lo que se quiere demostrar; en las
filas para escribir, Verificar evalúa la expresión con los testigos; y la última fila comprueba la
propiedad en muchos casos, lo que no la demuestra. Cada ejercicio dice qué secciones supone.

## Dificultad (1)

::: predecir 6-8-03 Contar lo que se construye
**(1)** Demostrar dos propiedades de funciones que arman listas, con `copias` del ejemplo
3-6-repetida y `largo` de la sección 3.1, y decir por qué una lista se termina:

- **A.** Por inducción sobre $n$: `(largo (copias x n))` es igual a `n`, para todo dato `x` y todo
  natural `n`. En la primera tabla, decir qué parte de la demostración es cada afirmación; en la
  segunda, elegir la justificación de cada igualdad, o «no vale».
- **B.** Por inducción sobre $n$: `copias-de-a-dos`, del contexto, pone dos copias por vuelta, y
  `(copias-de-a-dos x n)` es igual a `(copias x (* 2 n))`. En la tercera tabla, elegir la
  justificación de cada igualdad, o «no vale».
- **C.** En la cuarta tabla, decir si cada frase es verdadera o falsa: explican por qué aplicar
  `cdr` una cantidad finita de veces a una lista finita llega siempre a `'()`.

Después, escribir con los testigos las expresiones que se piden. Supone las secciones 1.8 y 3.6.

<small>Fuentes: CA-7.39, CA-7.43, ML-2.27.</small>
:::

[Solución del ejercicio 6-8-03](./soluciones-6-8.md#ejercicio-6-8-03)

::: predecir 6-8-04 Funciones que repiten un paso
**(1)** Demostrar por inducción que tres funciones que repiten un paso calculan lo que prometen:

- **A.** `doble-por-sumas`, que suma 2 en cada paso, calcula $2n$, por inducción sobre $n$.
- **B.** `cuadrado-iterado-de-2`, que eleva al cuadrado en cada paso, calcula $2^{2^n}$, por
  inducción sobre $n$. Hacen falta dos leyes de los exponentes: $(2^p)^2 = 2^{2p}$ y
  $2^p \cdot 2 = 2^{p+1}$.
- **C.** `producto-por-sumas`, de la sección 2.6, calcula $a \cdot b$, por inducción sobre $b$. Antes
  se demuestra, también por inducción sobre $b$, que `suma-por-sucesor` calcula $a + b$; esa es la
  propiedad ya probada de la última tabla.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone la sección 1.8 y el ejemplo 2-6-producto-por-sumas.

<small>Fuentes: CA-2.18, CA-2.19.</small>
:::

[Solución del ejercicio 6-8-04](./soluciones-6-8.md#ejercicio-6-8-04)

::: predecir 6-8-05 Conjuntos: el vacío y agregar
**(1)** Con los conjuntos como listas sin repetidos de la sección 3.8 (`pertenece?`,
`conjunto-vacio` y `agregado` del ejemplo 3-8-conjuntos) y `conjunto-de-elementos`, del contexto,
que agrega uno por uno los elementos de una lista, demostrar:

- **A.** Nada pertenece al vacío, `(pertenece? y conjunto-vacio)` es `#f`, y agregar nunca da el
  vacío, `(null? (agregado x s))` es `#f`.
- **B.** La pertenencia a un conjunto agrandado: `(pertenece? y (agregado x s))` es igual a
  `(or (equal? x y) (pertenece? y s))`.
- **C.** Por inducción sobre la lista `l`, la conversión conserva la pertenencia:
  `(pertenece? y (conjunto-de-elementos l))` es igual a `(pertenece? y l)`.

A y B no necesitan inducción: alcanza con los dos casos del `if` de `agregado`. En cada tabla,
elegir la justificación de cada igualdad, o «no vale»; «aritmética» incluye las cuentas con
booleanos. Después, escribir con los testigos las expresiones que se piden. Supone la sección 3.8.

<small>Fuentes: ML-4.30, ML-4.31, ML-4.32, ML-4.21.</small>
:::

[Solución del ejercicio 6-8-05](./soluciones-6-8.md#ejercicio-6-8-05)

::: predecir 6-8-06 Componer es asociativo
**(1)** Sin inducción, solo con las definiciones de `componer` y `construccion` de la sección 5.5,
demostrar tres leyes para todas las funciones `f`, `g` y `h` de un argumento. Dos funciones son
iguales si dan lo mismo con cada argumento `a`: en cada ley, los dos lados se aplican a `a` y se
llevan a la misma expresión.

- **A.** `(componer f (componer g h))` es igual a `(componer (componer f g) h)`: se puede escribir
  $f \circ g \circ h$ sin paréntesis.
- **B.** `(componer (construccion f g) h)` es igual a
  `(construccion (componer f h) (componer g h))`.
- **C.** `(componer car (construccion f g))` es igual a `f`, y `(componer cadr (construccion f g))`,
  a `g`.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone la sección 5.5.

<small>Fuentes: ML-6.45, ML-6.62, ML-6.63.</small>
:::

[Solución del ejercicio 6-8-06](./soluciones-6-8.md#ejercicio-6-8-06)

## Dificultad (2)

::: predecir 6-8-07 Leyes de la concatenación de lenguajes
**(2)** Un lenguaje finito es un conjunto de cadenas, escrito como una lista sin repetidos de la
sección 3.8. `lenguaje-concatenado`, del contexto, arma las cadenas que empiezan con una de `s` y
siguen con una de `t`, sin repetidos; `prefijadas` antepone una cadena a cada una de un lenguaje.
Demostrar, por inducción sobre el lenguaje `s`:

- **A.** El lenguaje de la cadena vacía es neutro por la derecha: `(lenguaje-concatenado s '(""))`
  es `s`.
- **B.** La concatenación distribuye sobre la unión: `(lenguaje-concatenado s (union t u))` es el
  mismo conjunto que `(union (lenguaje-concatenado s t) (lenguaje-concatenado s u))`. En esta
  tabla, `=` es igualdad de conjuntos, en cualquier orden.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone las secciones 3.8 y 5.1.

<small>Fuentes: ML-7.10, ML-7.11.</small>
:::

[Solución del ejercicio 6-8-07](./soluciones-6-8.md#ejercicio-6-8-07)

::: predecir 6-8-08 iguales? cumple su especificación
**(2)** `iguales?`, del ejercicio 3-6-03, compara dos listas planas de átomos elemento por elemento,
con `eqv?`. Demostrar que hace lo que promete, por inducción sobre la primera lista `s`:

- **A.** Si `s` y `t` son la misma lista, `(iguales? s t)` es `#t`. Basta demostrar que
  `(iguales? s s)` es `#t`: la primera tabla tiene el caso base y el paso, y la segunda pide qué
  parte de la demostración es cada afirmación.
- **B.** La recíproca: si `(iguales? s t)` es `#t`, `s` y `t` son la misma lista. La tercera tabla es
  el caso base, la cuarta el paso, y la quinta las partes. La hipótesis inductiva habla del resto
  `r` y de **toda** lista `q`.
- **C.** Juntando las dos: `(iguales? s t)` es igual a `(equal? s t)`. La última tabla pide si cada
  frase es verdadera o falsa.

En las tablas de pasos, elegir la justificación de cada afirmación, o «no vale». Después, escribir
con los testigos las expresiones que se piden. Supone la sección 3.6.

<small>Fuentes: ML-3.75, ML-3.76, ML-3.77, ML-3.78, ML-3.79, ML-3.80, ML-3.81.</small>
:::

[Solución del ejercicio 6-8-08](./soluciones-6-8.md#ejercicio-6-8-08)

::: predecir 6-8-09 Concatenar: neutro y asociativa
**(2)** Con `concatenada` de la sección 3.3, demostrar por inducción sobre la lista `s`, para todas
las listas `s`, `t` y `u`:

- **A.** La lista vacía es neutra por los dos lados: `(concatenada '() s)` y `(concatenada s '())`
  son `s`.
- **B.** `concatenada` es asociativa: `(concatenada (concatenada s t) u)` es igual a
  `(concatenada s (concatenada t u))`.
- **C.** La concatenación del ejercicio 4-1-43, escrita con `con-otro-resto` (aquí,
  `concatenada-con-otro-resto`), da lo mismo que `concatenada` en toda lista.
- **D.** `concatenada` hace tantos `cons` como elementos tiene la primera lista:
  `(cons-de-concatenada s t)`, del ejemplo 3-10-contar-pasos, es `(largo s)`.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden; la primera escribe una concatenación anteponiendo uno por uno
los elementos. Supone la sección 3.3.

<small>Fuentes: ML-3.15, ML-3.14.</small>
:::

[Solución del ejercicio 6-8-09](./soluciones-6-8.md#ejercicio-6-8-09)

::: predecir 6-8-10 Pertenecer
**(2)** Con `pertenece?` de la sección 3.2 y `concatenada` de la 3.3, demostrar por inducción sobre la
lista:

- **A.** `(pertenece? y l)` es `#t` si y solo si `y` está en alguna posición de `l`: hay un $i$, de 0
  a `(largo l)` menos 1, con `(list-ref l i)` igual a `y`.
- **B.** Pertenecer a una concatenación es pertenecer a una de las partes:
  `(pertenece? y (concatenada s t))` es igual a `(or (pertenece? y s) (pertenece? y t))`.
- **C.** El principio de inducción se lee en la definición del dato. En la tercera tabla, decir
  cuántas hipótesis inductivas tiene cada caso de otras inducciones: naturales, listas, árboles
  binarios y términos del cálculo lambda.

En las dos primeras tablas, elegir la justificación de cada afirmación, o «no vale»; «aritmética»
incluye las cuentas con booleanos. Después, escribir con los testigos las expresiones que se piden.
Supone las secciones 3.2 y 3.3.

<small>Fuentes: ML-3.18, ML-3.19, TFP-ej-induccion-estructural.</small>
:::

[Solución del ejercicio 6-8-10](./soluciones-6-8.md#ejercicio-6-8-10)

::: predecir 6-8-11 Reemplazar en una posición
**(2)** `reemplazado-en`, del ejercicio 3-2-12, cambia el elemento de la posición `n` de `l`, contando
desde 0, por `x`. Demostrar por inducción sobre `n`, para toda lista `l` y toda posición `n` de `l`:

- **A.** Cambia la posición indicada y deja las demás: `(list-ref (reemplazado-en l n x) n)` es `x`,
  y `(list-ref (reemplazado-en l n x) j)` es `(list-ref l j)` para toda otra posición `j`.
- **B.** No cambia el largo, y reemplazar dos veces en la misma posición deja el último:
  `(reemplazado-en (reemplazado-en l n x) n y)` es `(reemplazado-en l n y)`.
- **C.** En las tres últimas filas «escribir», enunciar propiedades de `reemplazados`, del ejercicio
  3-5-05, que cambia cada aparición de `viejo` por `nuevo`: escribir el lado derecho de cada una.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Las hipótesis inductivas valen
para **toda** lista, no solo para `l`: la tabla dice por qué. Supone las secciones 3.2 y 3.5.

<small>Fuentes: ML-3.26, ML-3.27, ML-3.30.</small>
:::

[Solución del ejercicio 6-8-11](./soluciones-6-8.md#ejercicio-6-8-11)

::: predecir 6-8-12 Sumas y productos de listas
**(2)** Con `suma` y `producto` de la sección 3.4, demostrar para todas las listas de números:

- **A.** Sin inducción: `(suma (cons x s))` es `(+ x (suma s))`, y si `l` no es vacía,
  `(suma (cdr l))` es `(- (suma l) (car l))`.
- **B.** Por inducción sobre `s`: `(suma (concatenada s t))` es `(+ (suma s) (suma t))`, y
  `(producto (concatenada s t))` es `(* (producto s) (producto t))`.
- **C.** Por inducción sobre `n`, con `reemplazado-en` del ejercicio 3-2-12:
  `(suma (reemplazado-en l n x))` es `(+ (- (suma l) (list-ref l n)) x)`, para toda posición `n`
  de `l`.
- **D.** Las leyes análogas para `producto` cambian la resta por una división. En la última tabla,
  decir para qué listas vale cada igualdad.

En las tablas de pasos, elegir la justificación de cada igualdad, o «no vale». Después, escribir con
los testigos las expresiones que se piden. Supone las secciones 3.2 a 3.4.

<small>Fuente: ML-3.35.</small>
:::

[Solución del ejercicio 6-8-12](./soluciones-6-8.md#ejercicio-6-8-12)

::: predecir 6-8-13 Un map concreto
**(2)** `cuadrados`, de la sección 3.5, es un `mapeo` con la función fija. Demostrar por inducción
sobre la lista `s` que, para todas las listas de números `s` y `t`,
`(cuadrados (concatenada s t))` es igual a `(concatenada (cuadrados s) (cuadrados t))`, y, sin
inducción, qué son el primero y el resto de los cuadrados de una lista no vacía. En las tres
primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la cuarta, escribir con
los testigos las expresiones que se piden: dos huecos de la demostración y el lado derecho de dos
identidades más, con `list-ref` y con `reemplazado-en` del ejercicio 3-2-12. Supone las secciones
3.3 y 3.5.

<small>Fuentes: ML-3.44, ML-3.45, ML-3.46, ML-3.47.</small>
:::

[Solución del ejercicio 6-8-13](./soluciones-6-8.md#ejercicio-6-8-13)

::: predecir 6-8-14 Intervalos
**(2)** Con `intervalo` y `mezcla` de la sección 3.6 (el `rango` de MacLennan es `intervalo`, pero
el suyo no incluye el último entero), demostrar por inducción:

- **A.** `(largo (intervalo m n))` es `(+ (- n m) 1)` para todos los enteros `m` y `n` con
  $m \le n + 1$. La inducción va sobre el natural $n - m + 1$, la cantidad de enteros del intervalo.
- **B.** Dos tramos contiguos se pegan: `(concatenada (intervalo k m) (intervalo (+ m 1) n))` es
  `(intervalo k n)`, con $k \le m + 1$ y $m \le n$.
- **C.** `(largo (mezcla a b))` es `(+ (largo a) (largo b))`. `mezcla` a veces achica una lista y a
  veces la otra: la inducción va sobre la suma de los dos largos.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la quinta,
escribir con los testigos las expresiones que se piden. Supone las secciones 3.3 y 3.6.

<small>Fuente: ML-3.57.</small>
:::

[Solución del ejercicio 6-8-14](./soluciones-6-8.md#ejercicio-6-8-14)

::: predecir 6-8-15 Fórmulas de sumas
**(2)** Demostrar por inducción sobre $n$ tres fórmulas cerradas:

- **A.** La de Gauss, que el ejercicio 3-10-03 usó sin demostrar:
  $1 + 2 + \cdots + n = \frac{n(n+1)}{2}$, para `suma-hasta` de la sección 1.8.
- **B.** $1^2 + 2^2 + \cdots + n^2 = \frac{n(n+1)(2n+1)}{6}$, para `suma-de-cuadrados` del ejercicio
  1-8-10.
- **C.** $x^0 + x^1 + \cdots + x^n = \frac{x^{n+1} - 1}{x - 1}$ para todo número $x \neq 1$, que
  generaliza el ★ 6-8-02, donde $x = 2$.

En la primera tabla, los tres casos base; en las tres siguientes, los pasos: elegir la
justificación de cada igualdad, o «no vale». En la quinta, escribir con los testigos las
expresiones que se piden; la última es el producto de los enteros de $m$ a $n$ escrito con
`factorial`. Solo supone la sección 1.8.

<small>Fuentes: ML-3.60, CA-2.16.</small>
:::

[Solución del ejercicio 6-8-15](./soluciones-6-8.md#ejercicio-6-8-15)

::: predecir 6-8-16 Sumas de fracciones
**(2)** Dos sumas de fracciones con fórmula cerrada:

- **A.** $\frac{1}{1 \cdot 2} + \frac{1}{2 \cdot 3} + \cdots + \frac{1}{n(n+1)} = \frac{n}{n+1}$,
  para `suma-telescopica` del ejercicio 1-8-10.
- **B.** La suma de $\frac{1}{4i^2 - 1}$ para $i$ de 1 a $n$ es $\frac{n}{2n+1}$, para
  `suma-telescopica-de-impares` del contexto.

En la primera tabla, calcular a mano las primeras sumas, como fracciones exactas. En las dos
siguientes, elegir la justificación de cada igualdad del paso inductivo de A y de B, o «no vale».
En la cuarta, escribir con el testigo las expresiones que se piden. Solo supone la sección 1.8.

<small>Fuentes: CA-2.20, CA-2.22.</small>
:::

[Solución del ejercicio 6-8-16](./soluciones-6-8.md#ejercicio-6-8-16)

::: predecir 6-8-17 Una prueba que se traba
**(2)** `cuadrado-de-dos-en-dos`, del contexto, calcula el cuadrado de $n$ a partir del de
$n - 2$, porque $(n-2)^2 + 4n - 4 = n^2$. Intentar demostrar por inducción completa sobre $n$ que
`(cuadrado-de-dos-en-dos n)` es `(* n n)` para todo natural $n$:

- **A.** En las dos primeras tablas, elegir la justificación de cada igualdad del paso, o «no
  vale»: primero con $n \ge 2$, después con $n = 1$. ¿Dónde se traba la demostración?
- **B.** Escribir la menor entrada natural con la que la función no da su cuadrado.
- **C.** En la tercera tabla, decir qué pasa con cada uno de cuatro cambios a la función.

La cuarta tabla pide un hueco de la demostración, y la última, predecir el valor de dos llamadas,
o `no-termina`, y el de una comprobación en muchos naturales. Solo supone la sección 1.8.

<small>Fuente: CA-2.3.</small>
:::

[Solución del ejercicio 6-8-17](./soluciones-6-8.md#ejercicio-6-8-17)

::: predecir 6-8-18 Apilar n veces
**(2)** Una imagen de texto es una lista de renglones, como en el ejemplo 5-5-colchas, y su altura
es su `largo`. Con `apilada` de ese ejemplo y las funciones del contexto, demostrar:

- **A.** Sin inducción, que `(apilada-sobre-si-misma imagen)` tiene el doble de altura que `imagen`.
- **B.** Por inducción sobre $n$, que `(apilada-n-veces imagen n)` es $2^n$ veces más alta que
  `imagen`.
- **C.** Por inducción sobre $n$, la forma cerrada de la recurrencia $x(n) = 2\,x(n-1) + c$ que
  anunció el ejercicio 3-10-21: $x(n) = 2^n (x(0) + c) - c$, para `termino-de-recurrencia`.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la quinta,
escribir con los testigos las expresiones que se piden; dos de ellas muestran que la altura de B y
las marcas de la regla del ejercicio 3-10-21 son casos de C. Supone las secciones 3.3 y 5.5.

<small>Fuente: CA-2.21.</small>
:::

[Solución del ejercicio 6-8-18](./soluciones-6-8.md#ejercicio-6-8-18)

::: predecir 6-8-19 Invariantes de procesos iterativos
**(2)** El texto de la sección demostró el invariante de `producto-por-factorial` generalizando el
enunciado a todo acumulador. Hacer lo mismo con tres procesos iterativos del contexto:

- **A.** `(producto-por-potencia a b e)` es $a \cdot b^e$, del ejemplo 3-7-invariante, por
  inducción sobre $e$.
- **B.** `(exponente-de-dos-desde n c)`, del ejercicio 3-7-08, es `c` más `(exponente-de-2 n)`, la
  versión recursiva del ejercicio 1-8-47, para todo entero positivo $n$, por inducción completa
  sobre $n$.
- **C.** `(duplicado-n-veces a k)`, que duplica el acumulador $k$ veces, es $2^k \cdot a$, por
  inducción sobre $k$.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale»; en todas, la
hipótesis inductiva vale para **cualquier** acumulador. En la quinta, escribir con los testigos las
expresiones que se piden. Supone la sección 3.7.

<small>Fuentes: CA-3.4, CA-3.5, CA-3.19.</small>
:::

[Solución del ejercicio 6-8-19](./soluciones-6-8.md#ejercicio-6-8-19)

::: predecir 6-8-20 El largo de las curvas C
**(2)** La curva C del ejercicio 3-10-20, sin dibujarla: una lista de segmentos. En la primera
tabla, predecir el largo de la curva de largo 1 en algunos niveles, y buscar el patrón. Después,
demostrar por inducción sobre $n$, para todos los puntos `p` y `q`:

- **A.** La curva de nivel $n$ tiene $2^n$ segmentos.
- **B.** Su largo es $(\sqrt{2})^n$ veces el largo del segmento de `p` a `q`.

En las dos tablas siguientes, elegir la justificación de cada igualdad del paso, o «no vale». En la
cuarta, escribir con los testigos las expresiones que se piden; la última es la regla, sin raíces.
Supone la sección 3.10.

<small>Fuente: CA-4.7.</small>
:::

[Solución del ejercicio 6-8-20](./soluciones-6-8.md#ejercicio-6-8-20)

::: predecir 6-8-21 Nodos y hojas según la altura
**(2)** Con los árboles binarios de la sección 4.2, donde el árbol vacío tiene altura $-1$:

- **A.** Demostrar por inducción estructural que todo árbol binario `a` tiene a lo sumo
  $2^{h+1} - 1$ nodos, con $h$ igual a `(altura a)`. En el paso hay dos hipótesis, una por hijo.
- **B.** Demostrar por inducción sobre $h$, desde $-1$, que el árbol completo de altura $h$ del
  contexto tiene exactamente $2^{h+1} - 1$ nodos.
- **C.** Escribir las fórmulas de las hojas y de los nodos del árbol completo, la recurrencia de
  CA entre ellas y su generalización a árboles de $m$ hijos.

En las dos primeras tablas, elegir la justificación de cada paso, o «no vale». En la tercera,
escribir con los testigos las expresiones que se piden. Supone las secciones 4.2 a 4.4.

<small>Fuentes: CA-ej-nodos-por-altura, CA-8.10, CA-8.11.</small>
:::

[Solución del ejercicio 6-8-21](./soluciones-6-8.md#ejercicio-6-8-21)

::: predecir 6-8-22 Invertir
**(2)** Con `reversa` y `con-ultimo` de la sección 3.3, demostrar por inducción sobre la lista:

- **A.** `(reversa (con-ultimo l x))` es `(cons x (reversa l))`.
- **B.** `(reversa (reversa l))` es `l`, usando A.
- **C.** `(con-ultimo l x)` es `(concatenada l (list x))`.
- **D.** `(reversa (concatenada s t))` es `(concatenada (reversa t) (reversa s))`, usando C y la
  asociatividad de `concatenada` del ejercicio 6-8-09.

En las cuatro primeras tablas, elegir la justificación de cada igualdad del paso, o «no vale». En la
quinta, escribir con los testigos las expresiones que se piden, que muestran otras propiedades de
`reversa`: el primero, el resto y una posición. Supone la sección 3.3.

<small>Fuente: ML-3.84.</small>
:::

[Solución del ejercicio 6-8-22](./soluciones-6-8.md#ejercicio-6-8-22)

::: predecir 6-8-23 Concatenar con acumulador
**(2)** `concatenada-iterativa`, del ejercicio 3-10-29, concatena en dos fases con llamadas en
cola: da vuelta `l1` con `invertida-sobre`, y después la vuelca, de a un elemento, delante de `l2`.
Demostrar dos leyes suyas directamente sobre su definición, y después por otro camino:

- **A.** El lema de las dos fases, por inducción sobre `s` para todo `a` y todo `t`:
  `(invertida-sobre (invertida-sobre s a) t)` es igual a
  `(invertida-sobre a (concatenada s t))`.
- **B.** La ley con `cons`: `(concatenada-iterativa (cons x s) t)` es igual a
  `(cons x (concatenada-iterativa s t))`, con el lema de A.
- **C.** El lema del largo, `(largo (invertida-sobre p t))` es `(+ (largo p) (largo t))`, por
  inducción sobre `p`, y con él la ley del largo: `(largo (concatenada-iterativa s t))` es
  `(+ (largo s) (largo t))`.
- **D.** **(3)** La otra estrategia: demostrar que `(concatenada-iterativa s t)` es igual a
  `(concatenada s t)`, y decir qué propiedades de `concatenada` pasan entonces a la iterativa sin
  otra demostración y cuáles no.

En las tablas de pasos, elegir la justificación de cada igualdad, o «no vale»; en la de D,
decir si cada propiedad se hereda. Al final, escribir con los testigos las expresiones que se
piden. Supone la sección 3.7.

<small>Fuentes: ML-3.101, ML-3.102, ML-3.103.</small>
:::

[Solución del ejercicio 6-8-23](./soluciones-6-8.md#ejercicio-6-8-23)

::: predecir 6-8-24 Tuplas iguales
**(2)** Una tupla de $n$ componentes es una lista de largo $n$. Demostrar por inducción sobre $n$
que dos tuplas son iguales si y solo si lo son componente a componente: con `iguales?` de la
sección 3.6,

`(iguales? (list x1 … xn) (list y1 … yn))` es igual a `(and (eqv? x1 y1) … (eqv? xn yn))`.

En la primera tabla, decir qué parte de la demostración es cada afirmación; en las dos
siguientes, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone la sección 3.6.

<small>Fuente: ML-5.6.</small>
:::

[Solución del ejercicio 6-8-24](./soluciones-6-8.md#ejercicio-6-8-24)

::: predecir 6-8-25 Agregar, quitar y diferencia
**(2)** Con el prototipo de los conjuntos de la sección 3.8, demostrar por razonamiento ecuacional,
sin inducción nueva, leyes de agregar y de la diferencia. Las igualdades entre conjuntos son como
conjuntos, con los mismos elementos en cualquier orden, y se apoyan en las leyes de la pertenencia
que demuestran los ejercicios 6-8-05 y 6-8-26, como `(pertenece? y (union a b))` igual a
`(or (pertenece? y a) (pertenece? y b))`.

- **A.** Agregar nunca da el vacío: `(null? (agregado x s))` es `#f`.
- **B.** De las ocho leyes de la diferencia, y de otras tres que parecen leyes, decir cuáles valen.
- **C.** La ley de De Morgan: `(diferencia s (interseccion t u))` es
  `(union (diferencia s t) (diferencia s u))`.
- **D.** Agregar y unir conmutan: `(union (agregado x s) t)` es `(agregado x (union s t))`.
- **E.** Si `x` no pertenece a `t`, `(interseccion (agregado x s) t)` es `(interseccion s t)`; si
  pertenece, es `(agregado x (interseccion s t))`.

En las tablas de A, C, D y E, elegir la justificación de cada igualdad, o «no vale»; en la de B,
decir si cada ley vale. Después, escribir con los testigos las expresiones que se piden. Supone la
sección 3.8.

<small>Fuentes: ML-4.2, ML-4.10, ML-4.11, ML-4.12, ML-4.13.</small>
:::

[Solución del ejercicio 6-8-25](./soluciones-6-8.md#ejercicio-6-8-25)

::: predecir 6-8-26 El prototipo de conjuntos cumple su contrato
**(2)** El contrato de los conjuntos dice qué hace cada operación sin mirar las listas: por ejemplo,
`(pertenece? y (union a b))` es `(or (pertenece? y a) (pertenece? y b))`. El modelo es la
demostración para la unión del prototipo de la sección 3.8, por inducción sobre `a` (la ley de
`agregado` es la del ejercicio 6-8-05):

```scheme sin-ejecutar
; caso base, a = '():
(pertenece? y (union '() b))
= (pertenece? y b)                                            ; definición de union
= (or (pertenece? y '()) (pertenece? y b))                    ; (pertenece? y '()) es #f

; paso, a = (cons z r), con la hipótesis para r:
(pertenece? y (union (cons z r) b))
= (pertenece? y (agregado z (union r b)))                     ; definición de union
= (or (equal? z y) (pertenece? y (union r b)))                ; ley de agregado (6-8-05)
= (or (equal? z y) (or (pertenece? y r) (pertenece? y b)))    ; hipótesis inductiva
= (or (or (equal? z y) (pertenece? y r)) (pertenece? y b))    ; asociativa del or
= (or (pertenece? y (cons z r)) (pertenece? y b))             ; definición de pertenece?
```

Demostrar del mismo modo el resto del contrato:

- **A.** El cardinal: `(cardinal '())` es 0, y `(cardinal (agregado x s))` es `(cardinal s)` si
  `x` pertenece a `s`, y `(+ 1 (cardinal s))` si no.
- **B.** La intersección: `(pertenece? y (interseccion a b))` es
  `(and (pertenece? y a) (pertenece? y b))`, el caso base y el paso cuando el primero de `a`
  pertenece a `b`.
- **C.** La diferencia: `(pertenece? y (diferencia a b))` es
  `(and (pertenece? y a) (not (pertenece? y b)))`.
- **D.** El subconjunto: `(subconjunto? '() t)` es `#t`, y `(subconjunto? (agregado x s) t)` es
  `(and (pertenece? x t) (subconjunto? s t))`.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone la sección 3.8.

<small>Fuentes: ML-4-ej5, ML-4.33, ML-4.34, ML-4.35, ML-4.36.</small>
:::

[Solución del ejercicio 6-8-26](./soluciones-6-8.md#ejercicio-6-8-26)

::: predecir 6-8-27 Leyes de las tablas
**(2)** Con las tablas de la sección 3.9, sin pares tapados, demostrar:

- **A.** Por inducción sobre la tabla `f`: `(valor-de z (sobrescrita x y f) d)` es
  `(if (equal? x z) y (valor-de z f d))`. Sobrescribir cambia el valor de `x`, y solo ese.
- **B.** Por inducción sobre `f`: `(sobrescrita x u (sobrescrita x y f))` es
  `(sobrescrita x u f)`, como listas.
- **C.** Sin inducción: si `x` no es `w`, `(extendida x y (extendida w u f))` y
  `(extendida w u (extendida x y f))` dan el mismo valor en cada clave.
- **D.** De otras leyes de sobrescribir, quitar y restringir, y de las tablas escritas con sus
  pares, decir cuáles valen.

En las tablas de A, B y C, elegir la justificación de cada igualdad, o «no vale»; en la de D,
decir si cada ley vale. Después, escribir con los testigos las expresiones que se piden. Supone la
sección 3.9.

<small>Fuentes: ML-4.70, ML-4.72, ML-4.73, ML-4.78.</small>
:::

[Solución del ejercicio 6-8-27](./soluciones-6-8.md#ejercicio-6-8-27)

::: predecir 6-8-28 Recorrido e inversa de una tabla
**(2)** Con las tablas de la sección 3.9, `recorrido` (el rango de MacLennan) e `invertidos`, de los
ejercicios 3-9-28 y 3-9-29, demostrar:

- **A.** El recorrido de una tabla escrita con sus pares es el conjunto de sus valores: por
  inducción sobre $n$, `(valores (list (cons x1 y1) … (cons xn yn)))` es `(list y1 … yn)`, y
  entonces `(recorrido …)` es `(sin-repetidos (list y1 … yn))`.
- **B.** Dar vuelta dos veces: `(invertidos (invertidos f))` es `f`, por inducción sobre `f`.
- **C.** Un par está dado vuelta en `(invertidos t)` si y solo si está derecho en `t`:
  `(pertenece? (cons c a) (invertidos t))` es `(pertenece? (cons a c) t)`, por inducción sobre `t`.
- **D.** Con C, la inversa de una composición: decir qué afirmaciones sobre
  `(invertidos (compuesta f g))` y `(compuesta (invertidos g) (invertidos f))` son verdaderas.

En las tablas de A, B y C, elegir la justificación de cada igualdad, o «no vale». Después,
escribir con los testigos las expresiones que se piden. Supone la sección 3.9.

<small>Fuentes: ML-4.75, ML-4.86.</small>
:::

[Solución del ejercicio 6-8-28](./soluciones-6-8.md#ejercicio-6-8-28)

::: predecir 6-8-29 Leyes de map
**(2)** Con `mapeo` de la sección 5.1 y `componer` de la 5.5, demostrar:

- **A.** Sin inducción: `(null? (mapeo f l))` es `(null? l)`.
- **B.** Por inducción sobre `s`: `(mapeo f (concatenada s t))` es
  `(concatenada (mapeo f s) (mapeo f t))`.
- **C.** Por inducción sobre `l`: `(mapeo f (mapeo g l))` es `(mapeo (componer f g) l)`. Mapear
  dos veces es mapear una vez la composición.
- **D.** Para `(car (mapeo f l))` y `(f (car l))`, y otros dos pares de lados de identidades de
  `mapeo`, decir cuándo termina cada uno sin error; después, predecir qué pasa con una lista que
  tiene un 0 y una función que divide por cada elemento.

En las tablas de A, B y C, elegir la justificación de cada igualdad, o «no vale». Después,
escribir con los testigos las expresiones que se piden. Supone las secciones 5.1 y 5.5.

<small>Fuentes: ML-6.12, ML-6.13, ML-6.56.</small>
:::

[Solución del ejercicio 6-8-29](./soluciones-6-8.md#ejercicio-6-8-29)

::: predecir 6-8-30 Un lema de filtrar
**(2)** Con `filtrar` de la sección 5.4, y `tomar-mientras` y `descartar-mientras` del ejercicio
5-4-14, demostrar por inducción sobre la lista:

- **A.** Filtrar una concatenación es concatenar los filtros: `(filtrar p (concatenada s t))` es
  `(concatenada (filtrar p s) (filtrar p t))`.
- **B.** Lo que se toma, delante de lo que se descarta, es la lista:
  `(concatenada (tomar-mientras p l) (descartar-mientras p l))` es `l`.
- **C.** Un elemento está en el filtro si y solo si cumple la pregunta y está en la lista:
  `(pertenece? y (filtrar p l))` es `(and (p y) (pertenece? y l))`. Incluye el lema que el
  ejercicio 5-4-18 dejó pendiente: no se pierde ninguno.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone la sección 5.4.

<small>Fuente: ML-6.39.</small>
:::

[Solución del ejercicio 6-8-30](./soluciones-6-8.md#ejercicio-6-8-30)

::: predecir 6-8-31 Construcción y producto directo
**(2)** Demostrar, por ecuaciones y para todos los datos, sin inducción:

- **A.** Las leyes del registro de empleados de la sección 4.1, que el ejercicio 4-1-40 comprobó en
  algunos ejemplos: la de selección, `(empleado-nombre (crea-empleado n a t h))` es `n`, y así cada
  campo; y la de reconstrucción, armar un empleado con los cuatro campos de `e` da `e`.
- **B.** Con `producto-directo` y `construccion-de-dos` del ejercicio 5-5-17, el producto directo de
  dos composiciones: `(componer (producto-directo f1 f2) (producto-directo g1 g2))` da lo mismo que
  `(producto-directo (componer f1 g1) (componer f2 g2))`, con cualquier par; en notación de
  MacLennan, $(f_1 \times f_2) \circ (g_1 \times g_2) = (f_1 \circ g_1) \times (f_2 \circ g_2)$.
- **C.** El producto directo después de una construcción:
  `(componer (producto-directo f1 f2) (construccion-de-dos g1 g2))` da lo mismo que
  `(construccion-de-dos (componer f1 g1) (componer f2 g2))`.
- **D.** `(car ((producto-directo f g) p))` es `(f (car p))`: decir cuándo termina cada lado, y
  predecir qué pasa con un par cuyo segundo elemento no es un número.

En las tablas de A, B y C, elegir la justificación de cada igualdad, o «no vale». Después,
escribir con los testigos las expresiones que se piden. Supone las secciones 4.1 y 5.5.

<small>Fuentes: ML-6.64, ML-6.72, ML-6.73, ML-6.74.</small>
:::

[Solución del ejercicio 6-8-31](./soluciones-6-8.md#ejercicio-6-8-31)

::: predecir 6-8-33 La función constante
**(2)** Demostrar, sin inducción, identidades entre funciones hechas con `constante`, `identidad`,
`componer`, `construccion` y las secciones. Dos funciones son iguales si dan lo mismo con cualquier
argumento `z`: cada demostración aplica los dos lados a `z`. Supone las secciones 5.3, 5.5 y 5.7.

- **A.** `(componer f (constante k))` es `(constante (f k))`.
- **B.** Tres consecuencias de A, con otra función en el lugar de `f`, y qué pasa cuando la
  constante va a la izquierda: `(componer (constante k) f)`.
- **C.** `(construccion (constante j) (constante k))` es `(constante (list j k))`.
- **D.** Con `(seccion-izquierda apply op)`, que aplica `op` a los dos elementos de una lista,
  `(componer (seccion-izquierda apply op) (construccion (constante k) identidad))` es
  `(seccion-izquierda op k)`: componer con la construcción de una constante y la identidad es
  fijar el primer argumento.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la quinta,
escribir con los testigos las expresiones que se piden; la última es la identidad que fija el
segundo argumento.

<small>Fuentes: ML-6.103, ML-6.105.</small>
:::

[Solución del ejercicio 6-8-33](./soluciones-6-8.md#ejercicio-6-8-33)

::: predecir 6-8-34 Listas infinitas, por inducción en la posición
**(2)** Un flujo no tiene caso base, pero dos flujos son iguales si tienen el mismo elemento en cada
posición, y eso se demuestra por inducción sobre la posición. Supone la sección 6.3.

- **A.** Sin inducción: las secuencias como funciones de la posición, del ejemplo
  `6-3-secuencias`, cumplen las leyes de los flujos. El resto de `(antepuesta x s)` es `s`, y
  `(antepuesta (s 0) (resto-de-secuencia s))` es `s`.
- **B.** `(elemento unos k)` es 1 en toda posición $k$: `unos` es 1 antepuesto a sí mismo.
- **C.** `(elemento (sumar-flujos a b) k)` es `(+ (elemento a k) (elemento b k))`, para todos los
  flujos `a` y `b`.
- **D.** `naturales`, definido por su ecuación, 0 y después `(sumar-flujos unos naturales)`, tiene
  en cada posición su número: `(elemento naturales k)` es $k$.
- **E.** `fibonacci`, del ejercicio 6-3-02, tiene los números de Fibonacci:
  `(elemento fibonacci k)` es `(numero-de-fibonacci k)`, con la función recursiva de la sección 1.8.
  Hace falta la inducción completa.

En las cinco primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la sexta,
escribir con los testigos las expresiones que se piden.

<small>Fuentes: ML-7.24, ML-7.50, ML-7.51, ML-7.52, TFP-ej-fib-acumulador.</small>
:::

[Solución del ejercicio 6-8-34](./soluciones-6-8.md#ejercicio-6-8-34)

::: predecir 6-8-35 La suma de Peano
**(2)** La suma de los naturales de MacLennan (ejercicio 6-6-04) recurre sobre el segundo: $m + 0 = m$
y $m + n$ es el sucesor de $m + (n - 1)$. Para que los testigos se puedan evaluar, el bloque la
escribe sobre los naturales de Scheme, con `zero?`, `sucesor` y `predecesor`, como
`suma-de-peano`. Demostrar por inducción:

- **A.** `(suma-de-peano 0 n)` es `n`: el 0 es neutro también por la izquierda.
- **B.** `(suma-de-peano (sucesor m) n)` es `(sucesor (suma-de-peano m n))`.
- **C.** La suma es conmutativa: `(suma-de-peano m n)` es `(suma-de-peano n m)`.
- **D.** La suma es asociativa: `(suma-de-peano (suma-de-peano a b) c)` es
  `(suma-de-peano a (suma-de-peano b c))`.
- **E.** `suma-sobre-el-primero`, del ejercicio 2-7-11, que recurre sobre el primero, da lo mismo
  que `suma-de-peano` para todos los naturales `a` y `b`.

En las cinco primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la sexta,
escribir con los testigos las expresiones que se piden. Supone las secciones 2.7 y 6.6.

<small>Fuentes: ML-8.32, ML-8.33, BB-ej-2.4.</small>
:::

[Solución del ejercicio 6-8-35](./soluciones-6-8.md#ejercicio-6-8-35)

::: predecir 6-8-36 Resta, menor que, cociente y resto
**(2)** Las operaciones de los ejercicios 6-6-10 y 6-6-11, escritas sobre los naturales de Scheme como
la suma del ejercicio 6-8-35: `resta-de-peano` (truncada en cero), `menor-de-peano?`,
`producto-de-peano` y `cociente-y-resto-de-peano`, que da el par `(cociente . resto)`. Demostrar:

- **A.** $m - m = 0$, por inducción, y $0 - n = 0$.
- **B.** $a - (b + c) = (a - b) - c$, por inducción sobre $b$, con dos casos en el paso.
- **C.** Sin inducción: $0 < 0$ es falso, $0 < 1$ es verdadero, y $a < b$ da lo mismo que
  $a + 1 < b + 1$.
- **D.** «Menor que» es transitiva: si $a < b$ y $b < c$, entonces $a < c$.
- **E.** Un lema: si $a$ no es menor que $b$, $(a - b) + b = a$.
- **F.** Si la división de $a$ por $b$, con $b > 0$, da el par `(q . r)`, entonces
  $b \cdot q + r = a$, por inducción completa sobre $a$.

En las seis primeras tablas, elegir la justificación de cada igualdad, o «no vale»; las propiedades
de la suma demostradas en el ejercicio 6-8-35 son propiedades ya probadas. En la séptima, escribir
con los testigos las expresiones que se piden. Supone la sección 6.6.

<small>Fuentes: ML-8.35, ML-8.41, ML-8.42, ML-8.44.</small>
:::

[Solución del ejercicio 6-8-36](./soluciones-6-8.md#ejercicio-6-8-36)

::: predecir 6-8-50 Variables libres, por inducción
**(2)** Con los términos de la sección 6.4 como listas, `variables-libres` da las variables libres de
un término, sin repetidos, y `cantidad-de-nodos`, su tamaño: un nodo por cada variable, abstracción
y aplicación. Demostrar, por inducción sobre el término `t`, que
`(largo (variables-libres t))` no supera `(cantidad-de-nodos t)`.

- **A.** Dos lemas sobre listas, por inducción: quitar con `sin-todos` no alarga una lista, y la
  unión de la sección 3.8 no es más larga que las dos listas juntas.
- **B.** El teorema, con un caso por tipo de término: variable, abstracción (una hipótesis, para el
  cuerpo) y aplicación (dos hipótesis, una por parte).

En cada tabla, elegir la justificación de cada fila, que es una igualdad o una desigualdad, o «no
vale». Después, escribir con los testigos las expresiones que se piden. La última tabla comprueba el
teorema en términos del capítulo. Supone la sección 6.4.

<small>Fuente: TAPL-5.3.3.</small>
:::

[Solución del ejercicio 6-8-50](./soluciones-6-8.md#ejercicio-6-8-50)

::: predecir 6-8-52 Inducción sobre una gramática
**(2)** Dos gramáticas chicas, con sus datos escritos como listas:

```text
collar ::= perla | (nudo collar) | (cadena collar collar)
planta ::= semilla | (brote planta planta ...)      ; una o más plantas después de brote
```

`collar?` y `planta?` reconocen cada gramática. Primero, predecir qué datos están en ellas. Después,
demostrar por inducción estructural, con un caso por regla:

- **A.** Todo collar tiene al menos una perla: `(cantidad-de-perlas c)` es al menos 1.
- **B.** En toda planta, cada `brote` es el primer elemento de una lista:
  `(brotes-al-principio? d)` es `#t`.

En las tablas de pasos, elegir la justificación de cada fila, o «no vale». Después, escribir con los
testigos las expresiones que se piden. La última tabla comprueba las dos propiedades en muchos casos.
Supone la sección 4.5.

<small>Fuentes: PLLC-2.1, PLLC-2.2.</small>
:::

[Solución del ejercicio 6-8-52](./soluciones-6-8.md#ejercicio-6-8-52)

## Dificultad (3)

::: predecir 6-8-32 Reducir y acumular, bien definidas
**(3)** Con `plegar-izquierda` y `plegar-derecha` de la sección 5.6, y `con-ultimo` y `reversa` de
la sección 3.3, demostrar por inducción sobre la lista:

- **A.** `plegar-izquierda` calcula lo que promete: `(plegar-izquierda f z (list x1 … xn))` es
  `(f (… (f (f z x1) x2) …) xn)`.
- **B.** La ecuación de la acumulación por la izquierda de MacLennan, con un elemento al final:
  `(plegar-izquierda f z (con-ultimo l y))` es `(f (plegar-izquierda f z l) y)`.
- **C.** Un lema de `plegar-derecha`: `(plegar-derecha g z (con-ultimo l y))` es
  `(plegar-derecha g (g y z) l)`.
- **D.** El prototipo de MacLennan: `(plegar-izquierda f z l)` es
  `(plegar-derecha (cruzada f) z (reversa l))`, donde `(cruzada f)` es `f` con los argumentos
  cruzados.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. Supone las secciones 3.3 y 5.6.

<small>Fuentes: ML-6.83, ML-6.93.</small>
:::

[Solución del ejercicio 6-8-32](./soluciones-6-8.md#ejercicio-6-8-32)

::: predecir 6-8-37 Unión e intersección: un retículo
**(3)** Demostrar que la unión y la intersección de la sección 3.8 son idempotentes, conmutativas,
asociativas, absorbentes y distributivas una sobre la otra, comparando como conjuntos. La manera es
la de MacLennan: se demuestra qué es pertenecer a cada operación, y cada ley pasa a ser una ley de
los booleanos.

- **A.** Por inducción sobre la lista `a`: `(pertenece? y (union a b))` es
  `(or (pertenece? y a) (pertenece? y b))`. La pertenencia a una intersección, con `and`, es del
  ejercicio 6-8-26.
- **B.** $S \cup S = S$ y $S \cap T = T \cap S$, como conjuntos y no como listas.
- **C.** $S \cup (T \cup U) = (S \cup T) \cup U$ y $S \cup (S \cap T) = S$.
- **D.** $S \cap (T \cup U) = (S \cap T) \cup (S \cap U)$, y la otra distributividad.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la quinta,
escribir con los testigos las expresiones que se piden. Supone la sección 3.8.

<small>Fuente: ML-4.9.</small>
:::

[Solución del ejercicio 6-8-37](./soluciones-6-8.md#ejercicio-6-8-37)

::: predecir 6-8-38 Cardinal y subconjunto
**(3)** Demostrar, por inducción sobre la lista `a`, cuatro propiedades de los conjuntos de la sección
3.8. Supone la sección 3.8.

- **A.** `(subconjunto? a b)` es `(null? (diferencia a b))`: estar incluido es que no sobre nada.
- **B.** Dos conjuntos con los mismos elementos son iguales: `conjuntos-iguales?` da `#t`, aunque
  las listas estén en otro orden.
- **C.** El cardinal de la unión más el de la intersección es la suma de los cardinales:
  $|A \cup B| + |A \cap B| = |A| + |B|$.
- **D.** Las tres definiciones de subconjunto del ejercicio 3-8-17, `subconjunto?`,
  `subconjunto-por-interseccion?` y `subconjunto-por-union?`, dan lo mismo.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la quinta,
escribir con los testigos las expresiones que se piden.

<small>Fuentes: ML-4.16, ML-4.19.</small>
:::

[Solución del ejercicio 6-8-38](./soluciones-6-8.md#ejercicio-6-8-38)

::: predecir 6-8-39 El mínimo
**(3)** La especificación del mínimo de un conjunto no vacío `s` tiene dos partes: el mínimo
pertenece a `s`, y ningún elemento de `s` es menor. Supone la sección 3.8 y el ejercicio 3-8-22.

- **A.** Demostrar por inducción sobre `s` que `minimo-del-conjunto`, del ejercicio 3-8-22, cumple
  las dos partes. El caso base es un conjunto de un elemento.
- **B.** MacLennan define el mínimo como el primero del conjunto ordenado. Demostrar que
  `(car (en-orden-por-insercion s))` es `(minimo-del-conjunto s)`: primero un lema sobre el primero
  de `insertado-en-orden`, sin inducción, y después la inducción sobre `s`.

En las dos primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la tercera,
escribir con los testigos las expresiones que se piden.

<small>Fuente: ML-4.56.</small>
:::

[Solución del ejercicio 6-8-39](./soluciones-6-8.md#ejercicio-6-8-39)

::: predecir 6-8-40 assoc sobre una cremallera
**(3)** `cremallera`, del ejercicio 3-5-04, junta dos listas `s` y `t` del mismo largo en una tabla:
cada elemento de `s` con el de `t` de la misma posición. Si los elementos de `s` son distintos,
`(assoc (list-ref s i) (cremallera s t))` da siempre lo mismo. En la primera tabla, escribir qué da,
sin `assoc` ni `cremallera`. En la segunda, elegir la justificación de cada paso de la demostración
por inducción sobre `s`, o «no vale». En la tercera, escribir con los testigos las expresiones que
se piden. Supone las secciones 3.5 y 3.9.

<small>Fuente: ML-3.22.</small>
:::

[Solución del ejercicio 6-8-40](./soluciones-6-8.md#ejercicio-6-8-40)

::: predecir 6-8-41 Las dos invertir dan lo mismo
**(3)** `invertida`, con acumulador (ejercicio 3-7-01), y `reversa`, la ingenua de la sección 3.3,
dan lo mismo en toda lista. Supone las secciones 3.3 y 3.7.

- **A.** Intentar la demostración directa, por inducción sobre la lista, y encontrar dónde se traba.
- **B.** Un lema: `(con-ultimo m x)` es `(concatenada m (list x))`.
- **C.** Generalizar el enunciado con el acumulador y demostrarlo:
  `(invertida-sobre l a)` es `(concatenada (reversa l) a)`, para toda lista `l` y todo acumulador
  `a`. Con `a` vacío, queda lo que se quería.
- **D.** Demostrar directamente para la versión con acumulador una propiedad de `reversa` del
  ejercicio 6-8-22: el largo no cambia.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale»; la
asociatividad y el neutro de `concatenada` son del ejercicio 6-8-09. En la quinta, escribir con los
testigos las expresiones que se piden.

<small>Fuentes: ML-3.104, ML-3.87.</small>
:::

[Solución del ejercicio 6-8-41](./soluciones-6-8.md#ejercicio-6-8-41)

::: predecir 6-8-42 Un tipo suma de productos
**(3)** Un artículo del catálogo etiquetado de la sección 4.1 es una película, un libro o un disco: un
tipo suma, en el que cada variante es un producto con su constructor y sus selectores. Para la
variante película, con $C$ = `(seccion-izquierda apply crea-pelicula)`, que arma una película con una
lista de campos, y $C^{-1}$ = `(construccion pelicula-titulo pelicula-minutos pelicula-precio)`,
demostrar por ecuaciones, sin inducción:

- **A.** Las leyes de selección: cada selector devuelve su campo.
- **B.** $C^{-1} \circ C$ es la identidad en las listas de tres campos.
- **C.** $C \circ C^{-1}$ es la identidad en las películas, y no en los demás artículos.
- **D.** Cada selector es una posición de la lista de campos, y la operación genérica `precio`
  elige el selector de la variante.

En las cuatro primeras tablas, elegir la justificación de cada igualdad, o «no vale». En la quinta,
escribir con los testigos las expresiones que se piden. Supone las secciones 4.1, 5.3 y 5.5.

<small>Fuente: ML-6.65.</small>
:::

[Solución del ejercicio 6-8-42](./soluciones-6-8.md#ejercicio-6-8-42)

::: predecir 6-8-43 Reducir por mitades
**(3)** `reduccion-por-mitades`, del ejercicio 5-6-34, parte una lista no vacía al medio, reduce cada
mitad y junta los dos resultados con `f`. Demostrar que, si `f` es asociativa, da lo mismo que
`reduccion-derecha`, del ejercicio 5-6-03: para toda lista no vacía `l`,
`(reduccion-por-mitades f l)` es igual a `((reduccion-derecha f) l)`. Y deducir que la reducción
por mitades distribuye sobre la concatenación: para `a` y `b` no vacías,
`(reduccion-por-mitades f (concatenada a b))` es `(f (reduccion-por-mitades f a) (reduccion-por-mitades f b))`.
La demostración va en cuatro partes, una o dos tablas cada una, en las que se elige la
justificación de cada igualdad, o «no vale»:

- **A.** El lema A, por inducción sobre la lista no vacía `a`, con caso base en la lista de un
  elemento: `((reduccion-derecha f) (concatenada a b))` es
  `(f ((reduccion-derecha f) a) ((reduccion-derecha f) b))`.
- **B.** El lema B, por inducción sobre `k`: `(concatenada (primeros k l) (sin-los-primeros k l))`
  es `l`.
- **C.** El teorema, por inducción completa sobre el largo de `l`: la hipótesis vale para las dos
  mitades, que son más cortas.
- **D.** El corolario, sin inducción.

Después, escribir con los testigos las expresiones que se piden. La última tabla comprueba el
teorema en doscientas listas, con `+` y con `-`. Supone la sección 5.6.

<small>Fuente: ML-6.86.</small>
:::

[Solución del ejercicio 6-8-43](./soluciones-6-8.md#ejercicio-6-8-43)

::: predecir 6-8-44 Un camino en el árbol infinito
**(3)** En `cadenas-binarias`, el árbol infinito del ejercicio 6-3-39, un **camino** es una lista de
pasos `izq` y `der`, y `subarbol-del-camino` baja por él desde la raíz, en orden. Demostrar, por
inducción sobre el camino `p`, que
`(arbol-infinito-raiz (subarbol-del-camino p cadenas-binarias))` es `(cadena-del-camino p)`: la
cadena con un 0 por cada `izq` y un 1 por cada `der`, en el orden del camino.

- **A.** Primero un lema, por inducción sobre `p` y para todos los árboles a la vez: la raíz del
  subárbol de un mapa es `f` de la raíz del subárbol. Dos tablas, caso base y paso.
- **B.** El teorema, con el lema como «propiedad ya probada». Dos tablas, caso base y paso.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con el
testigo las expresiones que se piden; una de ellas explica por qué MacLennan habla de la cadena
«invertida». La última tabla comprueba el teorema en todos los caminos de seis pasos. Supone la
sección 6.3.

<small>Fuente: ML-7.54.</small>
:::

[Solución del ejercicio 6-8-44](./soluciones-6-8.md#ejercicio-6-8-44)

::: predecir 6-8-45 El producto de Peano
**(3)** `producto-de-peano` es el producto del ejercicio 6-6-10 escrito sobre los naturales de
Scheme: $m \cdot 0 = 0$ y $m \cdot n = m + m \cdot (n - 1)$, con `suma-de-peano` del ejercicio
6-8-35. Demostrar sus leyes, con las de la suma (6-8-35) como «propiedad ya probada»:

- **A.** El 1 es neutro por la derecha: `(producto-de-peano m 1)` es `m`, sin inducción.
- **B.** El lema del cero: `(producto-de-peano 0 n)` es 0, por inducción sobre `n`.
- **C.** La distributividad: $m \cdot (n + k) = m \cdot n + m \cdot k$, por inducción sobre $k$.
- **D.** La asociatividad: $(m \cdot n) \cdot k = m \cdot (n \cdot k)$, por inducción sobre $k$, con
  la distributividad.
- **E.** El lema del sucesor: $(j + 1) \cdot m = m + j \cdot m$, por inducción sobre $m$.
- **F.** La conmutatividad: $m \cdot n = n \cdot m$, por inducción sobre $n$, con los dos lemas.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. La última tabla comprueba las leyes en muchos casos. Supone
la sección 6.6.

<small>Fuente: ML-8.37.</small>
:::

[Solución del ejercicio 6-8-45](./soluciones-6-8.md#ejercicio-6-8-45)

::: predecir 6-8-46 Contar multiplicaciones: a veces conviene probar más
**(3)** `potencia-modular-en-arbol`, del ejercicio 3-10-22, calcula la potencia de la mitad dos veces,
y `multiplicaciones-de-potencia-modular-en-arbol` cuenta sus multiplicaciones: un valor devuelto,
como los contadores de la sección 3.7. Demostrar por inducción completa sobre el exponente $e$:

- **A.** La cota inferior: hace al menos $e$ multiplicaciones, para todo natural $e$.
- **B.** La cota superior: hace a lo sumo $2e - 1$, para todo $e \ge 1$.
- **C.** Intentar lo mismo con la cota $2e$, más débil, y encontrar el paso que no sale.

En cada tabla, elegir la justificación de cada fila, que es una igualdad o una desigualdad, o «no
vale». Después, escribir con el testigo las cotas que se piden. La última tabla comprueba las cotas
en los exponentes de 0 a 200. Supone la sección 3.7.

<small>Fuente: CA-4.2.</small>
:::

[Solución del ejercicio 6-8-46](./soluciones-6-8.md#ejercicio-6-8-46)

::: predecir 6-8-47 Por qué los naturales son inductivos
**(3)** En el ejercicio 4-1-42, un natural es una lista de listas vacías: `cero` es `'()`, y
`(sucesor n)` agrega una lista vacía adelante, como un `cons`. Un natural es `cero`, o el sucesor de
un natural, **y solo eso**.

- **A.** Decir si cada afirmación sobre esa construcción y el principio de inducción es verdadera o
  falsa.
- **B.** Demostrar, por inducción sobre el natural `m`, que la suma del ejercicio es correcta:
  `(entero-de-natural (suma n m))` es `(+ (entero-de-natural n) (entero-de-natural m))`. En las
  tablas del caso base y del paso, elegir la justificación de cada igualdad, o «no vale».

Después, escribir con los testigos las expresiones que se piden. La última tabla comprueba la suma
en muchos pares. Supone la sección 4.1.

<small>Fuentes: CS017-F17-HW1-4, CS017-F07-Lab10.</small>
:::

[Solución del ejercicio 6-8-47](./soluciones-6-8.md#ejercicio-6-8-47)

::: predecir 6-8-48 Una medida que decrece
**(3)** Un dato es un átomo o una lista de dos datos. `alineado`, la función `align` de *The Little
Schemer*, corre a la derecha el primer componente mientras sea una lista, con
`corrido-a-la-derecha` del ejercicio 4-5-07: `((a b) c)` pasa a `(a (b c))`. Su argumento no es una
parte del dato, y no se achica: ¿termina siempre? Para mostrarlo hace falta una **medida**, un natural
que baje en cada llamada recursiva.

- **A.** Predecir las dos medidas del contexto, `cantidad-de-atomos` y `peso-ponderado`, antes y
  después de un corrimiento.
- **B.** Decir qué medida cumple cada afirmación.
- **C.** Demostrar, por inducción sobre el dato, que `(peso-ponderado p)` es al menos 1, y con eso,
  que el peso baja en las dos llamadas recursivas de `alineado`. En cada tabla, elegir la
  justificación de cada fila, o «no vale».

Después, escribir con los testigos las expresiones que se piden. La última tabla comprueba que el
peso baja en todos los datos de hasta seis átomos. Supone la sección 4.5.

<small>Fuente: TLS-align.</small>
:::

[Solución del ejercicio 6-8-48](./soluciones-6-8.md#ejercicio-6-8-48)

::: predecir 6-8-49 Aplanar después de mapear es asociativo
**(3)** `mapeo-aplanado`, de la sección 5.2, aplica a cada elemento una función que devuelve una lista
y concatena las listas que salen. Demostrar, por inducción sobre la lista `l`, que para todas las
funciones `f` y `g` que devuelven listas,
`(mapeo-aplanado g (mapeo-aplanado f l))` es igual a
`(mapeo-aplanado (lambda (y) (mapeo-aplanado g (f y))) l)`: dar dos pasadas, primero con `f` y
después con `g`, es dar una sola con la función que hace las dos cosas a cada elemento.

- **A.** Primero el lema: `mapeo-aplanado` distribuye sobre la concatenación, por inducción sobre la
  primera lista, con las leyes de la concatenación del ejercicio 6-8-09.
- **B.** Después el teorema, con el lema.

En cada tabla, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden. La última tabla compara los dos lados en doscientas listas.
Supone las secciones 5.1 y 5.6.

<small>Fuente: C311-a12-B1.</small>
:::

[Solución del ejercicio 6-8-49](./soluciones-6-8.md#ejercicio-6-8-49)

::: predecir 6-8-51 Nodos negros por rango
**(3)** *Concrete Abstractions* define los árboles rojinegros sin colores: cada nodo tiene un
**rango**, un natural, y (R1) el vacío tiene rango 0 y el padre de un vacío, rango 1; (R2) el rango
de un nodo es el de cada hijo o uno más; (R3) el rango de un nodo es mayor que el de cada nieto. Con
los árboles rojinegros del ejercicio 4-3-12, `rango` cuenta los nodos negros por debajo de cada
nodo, sin contarlo a él y contando el vacío del final. Demostrar que en un árbol rojinegro los
rangos cumplen las tres condiciones en todos los nodos.

- **A.** El lema P, sin inducción: el rango de un nodo es el de su hijo, más 1 si el hijo es negro.
- **B.** Las tres condiciones en un nodo, con el lema.
- **C.** El teorema, por inducción sobre el árbol: ¿qué invariantes pasan de un árbol a sus hijos?

En cada tabla, elegir la justificación de cada fila, o «no vale». Después, escribir con el testigo
las expresiones que se piden. La última tabla comprueba las condiciones en cinco árboles. Supone la
sección 4.3.

<small>Fuente: CA-13.14.</small>
:::

[Solución del ejercicio 6-8-51](./soluciones-6-8.md#ejercicio-6-8-51)
