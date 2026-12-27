# Práctica de la sección 5.7

Ejercicios de la sección «[5.7 Funciones constantes, construcción condicional y datos hechos de
funciones](./seccion-5-7.md)» del [capítulo 5](./index.md). El marcado con ★, «mapeo-condicional»,
está en el texto de la sección. Los de esta página están ordenados por dificultad, y son más de los
que caben en la semana: si hay una hora, el recorrido sugerido es **5-7-03**, **5-7-05** y **5-7-08** (una de cada parte de la sección). El resto es práctica
optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-5-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `constante`, `identidad` y `condicional` son las de los
ejemplos de la sección; los conjuntos son predicados, como en el ejemplo
5-7-conjuntos-como-predicados, y las secuencias responden mensajes, como en el ejemplo
5-7-secuencias-por-mensajes. Los ejercicios que las usan las dan ya escritas en el bloque.

## Dificultad (1)

::: ejercicio 5-7-02 Funciones constantes
**(1)** Sin mirar el ejemplo [5-7-constante-e-identidad](./seccion-5-7.md):

- **A.** Escribir `constante`, que recibe un valor `k` y devuelve la función que da `k`, reciba lo
  que reciba. `((constante 'sol) 42)` es `sol`.
- **B.** Escribir `en-blanco`, que recibe una palabra, como cadena, y devuelve una cadena de blancos
  del mismo largo: `(en-blanco "gato")` es `"    "`. Pasar la palabra a una lista de caracteres con
  `string->list`, cambiar cada uno por un blanco (`#\space`) con `map` y una función constante, y
  volver a una cadena con `list->string`.
- **C.** Escribir `blancos`, que recibe un natural `n` y devuelve la cadena de `n` blancos, con
  `intervalo` de la sección 3.6 (en el bloque) y la idea de la parte B.
- **D.** Un grupo de estudiantes forma parejas para un trabajo práctico, a veces con alguna regla
  (que vivan cerca, que tengan nombres del mismo largo). El bloque trae `parejas-que-cumplen`, que
  recibe un predicado sobre parejas y un grupo, y devuelve las parejas del grupo que lo cumplen. Con
  ella y una función constante, escribir `todas-las-parejas`, sin ninguna regla:
  `(todas-las-parejas '(luz teo noel))` es `((luz . teo) (luz . noel) (teo . noel))`.

<small>Fuentes: ML-6.99, ML-6.100, ML-6.101, CS3-fa02-mt2-PCc.</small>
:::

[Solución del ejercicio 5-7-02](./soluciones-5-7.md#ejercicio-5-7-02)

::: ejercicio 5-7-03 condicional en Scheme
**(1)** El archivo de personal de una empresa tiene dos variantes de registro, como las de la
sección 4.1: los empleados **actuales**, con nombre, legajo (su número de empleado) y tarifa por hora, y los **anteriores**,
con nombre, si siguen vivos y el año en que dejaron la empresa. El bloque trae los constructores
`crea-actual` y `crea-anterior`, los predicados `actual?` y `anterior?`, un selector por campo, un
archivo de ejemplo, `personal`, y también `constante` y `filtrar`.

- **A.** Escribir `condicional` sin mirar el ejemplo
  [5-7-construccion-condicional](./seccion-5-7.md): recibe un predicado `p` y dos funciones `f` y
  `g`, y devuelve la función que en `x` da `(f x)` si `x` cumple `p`, y `(g x)` si no.
- **B.** Escribir `nombre`, el nombre de un empleado de cualquiera de las dos variantes.
- **C.** Escribir `nombres-de-vivos`, que recibe un archivo y devuelve los nombres de los empleados
  actuales y de los anteriores que siguen vivos, en el orden del archivo.
- **D.** Escribir `tarifas-por-nombre`, que recibe un archivo y devuelve un par `(nombre . tarifa)`
  por empleado, con tarifa 0 para los anteriores.

En B, C y D no se usa `if`, `cond` ni `case`: la elección entre las variantes la hace `condicional`.

<small>Fuentes: ML-6.108, ML-6.109, ML-6.128.</small>
:::

[Solución del ejercicio 5-7-03](./soluciones-5-7.md#ejercicio-5-7-03)

::: ejercicio 5-7-04 Casi igual
**(1)** Dos fábricas de funciones que cambian otra en un solo punto. En las dos, «ser igual» es
según `equal?`. El bloque trae `constante`, `condicional` e `igual-a`, por si sirven.

- **A.** Escribir `casi-igual`, que recibe una función `f`, un argumento `a` y un valor `v`, y
  devuelve la función que da lo mismo que `f`, salvo en `a`, donde da `v`. Con
  `(define casi-doble (casi-igual (lambda (n) (* 2 n)) 5 0))`, `(map casi-doble '(4 5 6))` es
  `(8 0 12)`. *Concrete Abstractions* la llama `make-function-with-exception`.
- **B.** Escribir `predicado-ampliado`, que recibe un predicado `p` y un valor `x`, y devuelve el
  predicado que acepta a `x` y a todo lo que acepta `p`. `((predicado-ampliado even? 1) 1)` y
  `((predicado-ampliado even? 1) 4)` dan `#t`, y `((predicado-ampliado even? 1) 3)`, `#f`. En el
  curso C311 de Indiana se llama `stretch`.

<small>Fuentes: CA-5.15, C311-a2-3, C311-F15-a2-3.</small>
:::

[Solución del ejercicio 5-7-04](./soluciones-5-7.md#ejercicio-5-7-04)

::: ejercicio 5-7-05 Conjuntos como predicados, en Scheme
**(1)** Un conjunto de valores se representa por su pregunta de pertenencia: el predicado que da
`#t` para sus elementos y `#f` para lo demás. El bloque trae `constante` y `condicional`, de la
sección, `igual-a`, de la sección 5.3, y `conjunto-de-lista`, que convierte una lista en el conjunto
de sus elementos. Escribir, sin mirar el ejemplo
[5-7-conjuntos-como-predicados](./seccion-5-7.md):

- **A.** `vacio`, el conjunto sin ningún elemento, y `universal`, el que tiene todos los valores.
- **B.** `pertenece?`, que recibe un valor `x` y un conjunto `c` y dice si `x` está en `c`, y
  `agregado`, el conjunto `c` con `x` agregado. `(pertenece? 7 (agregado 7 even?))` es `#t`.
- **C.** `union` e `interseccion` de dos conjuntos.
- **D.** `complemento`, los valores que no están en un conjunto, y `diferencia`, los de `a` que no
  están en `b`. `(pertenece? 'b (diferencia universal (conjunto-de-lista '(a b))))` es `#f`.

Las pruebas preguntan por conjuntos finitos, hechos con `conjunto-de-lista`, y por infinitos, como
`even?`, `positive?` o una `lambda`.

<small>Fuentes: ML-7.1, ML-7.2, ML-7.3, CA-9.21, HtDP2e-ej-299.</small>
:::

::: predecir 5-7-05 Qué se puede calcular con un conjunto así
Un programa que recibe un conjunto en esta representación solo puede aplicarle el predicado a los
valores que elija. Para cada tarea, elegir si se puede escribir para un conjunto cualquiera.

<small>Fuentes: CA-9.21.</small>
:::

[Solución del ejercicio 5-7-05](./soluciones-5-7.md#ejercicio-5-7-05)

::: ejercicio 5-7-06 Producto cartesiano y conjuntos por comprensión
**(1)** Los conjuntos son predicados, como en el ejemplo
[5-7-conjuntos-como-predicados](./seccion-5-7.md). El bloque trae `pertenece?`,
`conjunto-de-lista`, `union`, `interseccion`, `complemento` y `diferencia`, del ejemplo, y
`componer`, de la sección 5.5.

- **A.** `conjunto-de-pares`, el producto cartesiano de dos conjuntos `a` y `b`: el conjunto de los
  pares `(x . y)` con `x` en `a` e `y` en `b`.
  `(pertenece? '(3 . sol) (conjunto-de-pares odd? (conjunto-de-lista '(sol luna))))` es `#t`.
- **B.** `con-seno-negativo`, el conjunto de los números $x$ con $\sin x < 0$. Un matemático lo
  escribe por comprensión, $\{x \mid \sin x < 0\}$. `(pertenece? 4 con-seno-negativo)` es `#t`.
- **C.** `divisibles-por`, que recibe un entero `n` y devuelve el conjunto de los enteros divisibles
  por `n`, y `bisiestos`, el conjunto de los años bisiestos: los divisibles por 4 que no son
  divisibles por 100, y además los divisibles por 400. `(pertenece? 1900 bisiestos)` es `#f`, y
  `(pertenece? 2000 bisiestos)`, `#t`.

<small>Fuentes: ML-7.4, ML-7.5.</small>
:::

[Solución del ejercicio 5-7-06](./soluciones-5-7.md#ejercicio-5-7-06)

::: predecir 5-7-07 Figuras como predicados
**(1)** El bloque trae las figuras del ejemplo [5-7-conjuntos-como-predicados](./seccion-5-7.md),
con la barrera de puntos de la sección 4.1: `rueda`, el círculo de centro $(0, 0)$ y radio 2;
`tabla`, el rectángulo de 6 por 2 con la esquina de abajo a la izquierda en $(1, -1)$; `carro`, la
unión de las dos; y `arandela`, la rueda menos el círculo de radio 1 con el mismo centro. Predecir,
haciendo las cuentas a mano, si cada punto está en la figura. Hay puntos adentro, afuera y en los
bordes. Si una expresión da error, la respuesta es `error`; si su valor es un procedimiento,
`procedimiento`.

<small>Fuentes: HtDP2e-ej-296.</small>
:::

::: ejercicio 5-7-07 Figuras como predicados
El círculo del ejemplo compara los cuadrados de las distancias, para no sacar una raíz. Escribir:

- **A.** `distancia`, que recibe dos puntos y devuelve la distancia entre ellos: la raíz cuadrada de
  la suma de los cuadrados de las diferencias de sus coordenadas, como en el ejercicio 1-5-03.
- **B.** `circulo-con-distancia`, que recibe un centro y un radio y devuelve el mismo círculo que
  `circulo`, como predicado, escrito con `distancia`: los puntos que no están más lejos del centro
  que el radio.

`sqrt` da un número inexacto, y las pruebas de `distancia` lo comparan con un margen. Las de
`circulo-con-distancia` comparan sus respuestas con las de `circulo`.

<small>Fuentes: HtDP2e-ej-297.</small>
:::

[Solución del ejercicio 5-7-07](./soluciones-5-7.md#ejercicio-5-7-07)

::: ejercicio 5-7-08 Usar las secuencias
**(1)** El bloque trae `secuencia-entre`, `secuencia-de-lista` y la interfaz de las secuencias
(`secuencia-vacia?`, `secuencia-primero`, `secuencia-resto` y `secuencia-largo`), del ejemplo
[5-7-secuencias-por-mensajes](./seccion-5-7.md).

- **A.** Escribir `lista-de-secuencia`, que recibe una secuencia y devuelve la lista de sus
  elementos, en orden, usando **solo** `secuencia-vacia?`, `secuencia-primero` y
  `secuencia-resto`. `(lista-de-secuencia (secuencia-entre 3 7))` es `(3 4 5 6 7)`. Con ella, una
  secuencia se puede mirar entera en el intérprete. *Concrete Abstractions* la llama
  `sequence->list`.
- **B.** Definir `sin-elementos`, la secuencia vacía, hecha con `secuencia-de-lista`. El libro pide
  un procedimiento sin argumentos, `empty-sequence`, que la devuelva; aquí es un valor.
- **C.** Agregar a `secuencia-de-lista` el mensaje `elemento`. Su respuesta no es un elemento sino
  un **procedimiento**: recibe un índice `i`, contado desde 0, y devuelve el elemento que está en
  ese lugar, o el símbolo `fuera-de-rango` si la secuencia no tiene lugar `i` (por ejemplo, si `i`
  es negativo). Escribir también su selector, `secuencia-elemento`, que recibe la secuencia y el
  índice. `(secuencia-elemento (secuencia-de-lista '(e f g)) 2)` es `g`, y con el índice 3 da
  `fuera-de-rango`.

<small>Fuentes: CA-9.1, CA-9.3, CA-9.5.</small>
:::

[Solución del ejercicio 5-7-08](./soluciones-5-7.md#ejercicio-5-7-08)

## Dificultad (2)

::: ejercicio 5-7-09 La tabla de frecuencias por acumulación
**(2)** El ejemplo [5-7-construccion-condicional](./seccion-5-7.md) arma la tabla de frecuencias de
unas palabras en un texto. Este ejercicio la rehace con otros datos: el escrutinio de una elección.
Los candidatos vienen en una lista, sin repetidos, y las boletas en otra; cada boleta es el nombre de
un candidato, o algo que no lo es (un voto en blanco o anulado). El conteo es una lista de pares
`(candidato . votos)`, en el orden de la lista de candidatos, y `conteo-en-cero` ya está escrita.

- **A.** Completar cada hueco `...` con una sola expresión, sin que ninguna función se llame a sí
  misma. En `conteo-con-voto`, los tres huecos son la pregunta, lo que se hace con el par que la
  cumple y lo que se hace con los demás; en `conteo-de-votos`, el plegado que hace falta y su valor
  de partida. `(conteo-de-votos '(ruiz paz sosa) '(paz ruiz paz blanco paz))` es
  `((ruiz . 1) (paz . 3) (sosa . 0))`.
- **B.** Explicar, antes de probarlo, qué le hace al conteo una boleta que no nombra a ningún
  candidato, y por qué no hace falta una pregunta aparte para ella.
- **C.** Contar las vocales de una palabra con las mismas funciones, sin cambiarlas:
  `(string->list "aeiou")` son los candidatos.

<small>Fuentes: ML-6.107.</small>
:::

[Solución del ejercicio 5-7-09](./soluciones-5-7.md#ejercicio-5-7-09)

::: ejercicio 5-7-10 Reemplazos con orden superior
**(2)** Los reemplazos del capítulo 3 se escribieron con recursión. Aquí se escriben sin que
ninguna función se llame a sí misma, con las piezas que el bloque trae escritas: `constante`,
`identidad`, `condicional`, `igual-a`, `reemplazado` (del ejemplo
[5-7-construccion-condicional](./seccion-5-7.md), el `subst` de MacLennan), `mapeo-aplanado` y los dos
plegados. Una tabla de reemplazos es una lista de pares `(viejo . nuevo)`, como en el ejercicio
3-9-27.

- **A.** Escribir `injertada`, del ejercicio 3-5-35 (el `lsubst` de MacLennan): la lista `l` con cada
  aparición de `viejo` cambiada por los elementos de la lista `nueva`, injertados en su lugar.
  `(injertada '(la reina) 'r '(r ha muerto viva r))` es `(la reina ha muerto viva la reina)`.
- **B.** Escribir `con-reemplazos-sucesivos` (el `sublis` de MacLennan), que hace los reemplazos de la
  tabla uno después del otro, en el orden de la tabla: primero el del primer par en toda la lista,
  después el del segundo en lo que quedó, y así. Con un plegado de `reemplazado`.
- **C.** Escribir `con-reemplazos`, del ejercicio 3-9-27: cada elemento de `l` que es viejo en algún
  par se cambia **una sola vez** por el nuevo del primer par que lo tiene, y los demás quedan como
  están. `(con-reemplazos '((x . y) (y . z)) '(x y w))` es `(y z w)`, pero
  `(con-reemplazos-sucesivos '((x . y) (y . z)) '(x y w))` es `(z z w)`.
- **D.** Escribir `con-reemplazos-sucesivos-paralelos` y `con-reemplazos-paralelos` (el `subpair` de
  MacLennan): B y C con los viejos y los nuevos en dos listas del mismo largo, el primer viejo con el
  primer nuevo, y así.

<small>Fuentes: ML-6.110, ML-6.111, ML-6.112, ML-6.113.</small>
:::

[Solución del ejercicio 5-7-10](./soluciones-5-7.md#ejercicio-5-7-10)

::: ejercicio 5-7-11 filtrar como acumulación
**(2)** En el ejercicio 5-6-12, `filtrar` es un `plegar-derecha` cuya función tiene un `if`: con el
elemento que cumple, se lo antepone al resto filtrado; con el que no, queda el resto. Ese `if` elige
entre dos cosas que hacer con el elemento, y eso es lo que hace una construcción condicional. Escribir
cada función con un solo `plegar-derecha`, sin que se llame a sí misma y **sin ningún `if` ni `cond`
fuera de `condicional`**; el bloque trae `constante`, `identidad`, `condicional` y `plegar-derecha`.

- **A.** `filtrar`: los elementos de `l` que cumplen `p`, en el orden de `l`.
- **B.** `rechazados`: los que no cumplen `p`, en el orden de `l`.
- **C.** `particion`, del ejercicio 5-4-01: el par `(menores . mayores-o-iguales)` con los números de
  `l` menores que `x` y los mayores o iguales, cada lista en el orden de `l`.
  `(particion 5 '(7 2 5 9 1))` es `((2 1) 7 5 9)`.

Una pista: `condicional` devuelve una función de **un** argumento, y la función que recibe
`plegar-derecha` tiene **dos**, el elemento y el resultado del resto.

<small>Fuentes: ML-6.114.</small>
:::

[Solución del ejercicio 5-7-11](./soluciones-5-7.md#ejercicio-5-7-11)

::: ejercicio 5-7-12 Transformar condicionalmente
**(2)** Una guía de Haskell de la cátedra define una función que aplica una de dos funciones según un
predicado, y la lleva a listas con `map`. En Haskell, con guardas, se escribe así:

```haskell
transformadaSegun p f g x
  | p x       = f x
  | otherwise = g x

transformadasSegun p f g l = map (transformadaSegun p f g) l
```

El bloque trae `constante`, `identidad`, `condicional`, `todos?` (sección 5.4) y `aprobo?` (ejercicio
5-4-10). Las notas de un curso van de 1 a 10, y aprueba quien tiene todas sus notas de 4 para arriba.
Un curso es una lista con la lista de notas de cada alumno.

- **A.** Escribir `transformadas-segun`, que recibe `p`, `f`, `g` y una lista, y devuelve la lista
  con `f` aplicada a los elementos que cumplen `p` y `g` a los demás, con `condicional` y `map`.
  `(transformadas-segun even? - abs '(4 -3 -2 5))` es `(-4 3 2 5)`.
- **B.** Con `transformadas-segun`, escribir `llevados-a-pares`, que pasa cada impar al par
  siguiente y deja los pares como están: `(llevados-a-pares '(5 8 11 1 0))` es `(6 8 12 2 0)`.
- **C.** Con `transformadas-segun`, escribir `notas-elegidas`: de cada alumno, su nota más alta si
  aprobó, y la más baja si no. `(notas-elegidas '((7 5 9 4) (8 3 6 10)))` es `(9 3)`.
- **D.** Con `transformadas-segun`, escribir `textos-finales`: de cada alumno, la cadena `"aprobó"`
  o `"no aprobó"`.

<small>Fuentes: FRBA08-G4-1.2.</small>
:::

::: predecir 5-7-12 Transformar condicionalmente
La guía pide, antes de programar, el tipo de las funciones: cuáles variables de tipo tienen que ser
la misma y cuáles pueden ser distintas. Escribir cada firma como una lista citada, como en el
ejercicio 5-1-17.
:::

[Solución del ejercicio 5-7-12](./soluciones-5-7.md#ejercicio-5-7-12)

::: predecir 5-7-13 Leyes de las funciones constantes
**(2)** El bloque trae `constante`, `identidad`, `componer` (sección 5.5), `elevada` (ejercicio
5-5-16) y una lista, `numeros`. Primero, predecir el valor de unas composiciones con constantes; si
una da error, la respuesta es `error`. Después, decidir si cada afirmación vale **siempre**, **a
veces** o **nunca**. En ellas, `k`, `a` y `b` son valores cualesquiera, `f` es una función de un
argumento y `l`, una lista; «dan lo mismo en cada `x`» quiere decir que, aplicadas al mismo `x`, las
dos dan el mismo valor, o las dos dan error. Por último, escribir cada función pedida al nivel de las
funciones, con `elevada` y una función constante, y aplicarla a `numeros`.

<small>Fuentes: ML-6.104, ML-6.106.</small>
:::

[Solución del ejercicio 5-7-13](./soluciones-5-7.md#ejercicio-5-7-13)

::: ejercicio 5-7-14 Valores etiquetados y su rama
**(2)** Un valor etiquetado lleva una de dos etiquetas, `izquierda` o `derecha`, como las variantes
etiquetadas de la sección 4.1: es el par `(izquierda . v)` o el par `(derecha . v)`. Sirve para un
dato que puede venir de dos maneras, como una temperatura medida en grados Celsius o en Fahrenheit.
El bloque trae `identidad`, `condicional`, `componer` y `celsius` (ejercicio 1-5-02).

- **A.** Escribir la barrera: `crea-izquierda` y `crea-derecha` arman el valor etiquetado;
  `izquierda?` y `derecha?` preguntan su etiqueta, y `sin-etiqueta` devuelve el valor `v`, tenga la
  etiqueta que tenga.
- **B.** Escribir `segun-etiqueta`, que recibe dos funciones `f` y `g` y devuelve la función que, para
  un valor etiquetado, da `f` del valor si es de la izquierda y `g` del valor si es de la derecha. Con
  `condicional`, sin `if`. `(map (segun-etiqueta identidad celsius) (list (crea-izquierda 20)
  (crea-derecha 212)))` es `(20 100)`.
- **C.** Escribir `transformacion-por-rama`, como `segun-etiqueta` pero con un resultado que conserva
  la etiqueta del valor que recibió. `((transformacion-por-rama - string-length) (crea-derecha "sol"))`
  es `(derecha . 3)`.

<small>Fuentes: ML-6.116, ML-6.129.</small>
:::

[Solución del ejercicio 5-7-14](./soluciones-5-7.md#ejercicio-5-7-14)

::: predecir 5-7-15 El conjunto de los conjuntos que no se contienen
**(2)** Si un conjunto es un predicado, también es un valor, y puede ser elemento de otro conjunto:
el de los conjuntos que contienen al 2, por ejemplo, o el de los que se contienen a sí mismos. El
bloque trae `pertenece?`, `vacio` y `universal`, de la sección, y dos conjuntos de conjuntos:
`no-se-contienen`, el de los conjuntos que no son elementos de sí mismos, y `se-contienen`, el de los
que sí lo son. Son los del final de la sección.

- **A.** Predecir el valor de cada expresión. Si da error, la respuesta es `error`; si su valor es un
  procedimiento, `procedimiento`; si la cuenta no termina, `no-termina`.
- **B.** Cada fila de la segunda tabla describe dos conjuntos de enteros con dos predicados
  distintos. Decir si tienen los mismos elementos.
- **C.** Para cada pregunta de la tercera tabla, decir si termina y, si no termina, si la cuenta
  crece en cada vuelta o vuelve a la misma pregunta sin crecer.

<small>Fuentes: ML-7-ej2, ML-7.8, ML-7.9.</small>
:::

[Solución del ejercicio 5-7-15](./soluciones-5-7.md#ejercicio-5-7-15)

::: ejercicio 5-7-16 Secuencias aritméticas y largo en tiempo constante
**(2)** El bloque trae la interfaz de las secuencias con `secuencia-elemento` y
`lista-de-secuencia`, del ejercicio 5-7-08. Cada secuencia de este ejercicio responde los mensajes
`vacia?`, `primero`, `resto`, `largo` y `elemento` (un procedimiento del índice, desde 0, que da el
símbolo `fuera-de-rango` si no hay ese lugar), y `mensaje-desconocido` a cualquier otro. Se escribe
⟨6, 5, 4⟩ para la secuencia de los elementos 6, 5 y 4.

- **A.** Escribir `secuencia-aritmetica`, que recibe un largo, un valor inicial y un incremento, y
  devuelve la secuencia aritmética correspondiente: `(secuencia-aritmetica 5 6 -1)` es
  ⟨6, 5, 4, 3, 2⟩, y `(secuencia-aritmetica 4 1/2 1/4)`, ⟨1/2, 3/4, 1, 5/4⟩. El elemento `i` se
  calcula sin recorrer la secuencia.
- **B.** Escribir `secuencia-desde-hasta`, con una sola llamada a `secuencia-aritmetica`: los
  enteros de `a` hasta `b`, crecientes o decrecientes. `(secuencia-desde-hasta 3 8)` es
  ⟨3, 4, 5, 6, 7, 8⟩ y `(secuencia-desde-hasta 5 1)`, ⟨5, 4, 3, 2, 1⟩. A diferencia de
  `secuencia-entre`, nunca es vacía.
- **C.** Escribir `secuencia-con-extremos`, que recibe el primer valor, el último y el largo (al
  menos 2): `(secuencia-con-extremos 5 11 4)` es ⟨5, 7, 9, 11⟩, y
  `(secuencia-con-extremos 0 1 4)`, ⟨0, 1/3, 2/3, 1⟩.
- **D.** La `secuencia-de-lista` del ejemplo [5-7-secuencias-por-mensajes](./seccion-5-7.md) llama a
  `length`, que recorre la lista entera, cada vez que se le pregunta el largo. Escribir dos correcciones:
  - `secuencia-de-lista-medida`, que mide la lista una sola vez, con un `let`, al construir la
    secuencia, y responde `largo` con ese valor;
  - `secuencia-de-lista-de-largo`, que recibe la lista y su largo, y responde `largo` con el que
    recibió, sin medir: su resto recibe el largo ya calculado. Con ella, `secuencia-de-lista`, que
    mide la lista una vez y la pasa.
- **E.** Escribir dos constructores que arman una secuencia con otras, de cualquier representación,
  usando solo la interfaz de sus partes. Cada uno calcula su largo una vez, al construir, con los
  largos de las partes:
  - `secuencia-cons`, la secuencia con `x` delante de los elementos de `s`;
  - `secuencia-concatenada`, los elementos de `s` y después los de `t`.

  `(lista-de-secuencia (secuencia-concatenada (secuencia-de-lista '(a b)) (secuencia-desde-hasta 3 1)))`
  es `(a b 3 2 1)`.

Los nombres de *Concrete Abstractions* son `sequence-with-from-by`, `sequence-from-to`,
`sequence-from-to-with`, `list->sequence`, `list-of-length->sequence`, `sequence-cons` y
`sequence-append`; el libro detiene el programa con un error ante un índice fuera de rango.

<small>Fuentes: CA-9.2, CA-9.4, CA-ej-secuencia-ref-cons-append.</small>
:::

::: predecir 5-7-16 Cuántos pasos cuesta el largo
**(2)** La parte D, en números: cuánto trabaja `length` con cada versión de `secuencia-de-lista`
al recorrer una secuencia entera. Verificar no puede medir pasos; las filas se cuentan a mano.
:::

[Solución del ejercicio 5-7-16](./soluciones-5-7.md#ejercicio-5-7-16)

::: ejercicio 5-7-17 Un horario hecho de procedimientos
**(2)** Una clase del horario de una facultad tiene tres campos: el aula y la materia, que son
símbolos, y la hora de comienzo, un número como 1415 para las 14:15. Con la barrera de la sección
4.1, una clase es una lista etiquetada, y estas son sus pruebas:

```scheme sin-ejecutar
(define (crea-clase aula materia hora)
  (list 'clase aula materia hora))

(define (clase-aula c) (cadr c))
(define (clase-materia c) (caddr c))
(define (clase-hora c) (cadddr c))

(define horario
  (list (crea-clase 'lab-2 'paradigmas 1400)
        (crea-clase 'aula-105 'algebra 830)
        (crea-clase 'lab-2 'sintaxis 1930)
        (crea-clase 'aula-210 'fisica-2 1015)))
(probar "el aula" (clase-aula (crea-clase 'aula-105 'algebra 830)) 'aula-105)
(probar "las horas del horario" (map clase-hora horario) '(1400 830 1930 1015))
(probar "las materias del laboratorio" (materias-en 'lab-2 horario) '(paradigmas sintaxis))
```

(Verificar corre estas y algunas más del mismo estilo, que tampoco miran cómo está hecha una clase.)
`materias-en`, que el bloque trae escrita con `filtrar` de la sección 5.4, da las materias que se
dictan en un aula, y solo usa los selectores.

Escribir `crea-clase`, `clase-aula`, `clase-materia` y `clase-hora` con una **representación
procedimental**: `crea-clase` devuelve un procedimiento, y cada selector se lo aplica a un mensaje
(o a un número de campo, como el estado del juego del ejemplo
[5-7-secuencias-por-mensajes](./seccion-5-7.md)). Las pruebas tienen que pasar sin cambios.
*Concrete Abstractions* llama al constructor `make-schedule-item`, y a los selectores, `room`,
`course` y `time`.

<small>Fuentes: CA-6.24.</small>
:::

[Solución del ejercicio 5-7-17](./soluciones-5-7.md#ejercicio-5-7-17)

## Dificultad (3)

::: ejercicio 5-7-18 Conjuntos cofinitos
**(3)** Un conjunto **cofinito** es uno al que le faltan solo unos pocos valores: su complemento es
finito, como «todos los números menos el 1 y el 2». Con predicados, los conjuntos finitos y los
cofinitos ya se pueden representar, pero no listar ni comparar. MacLennan propone guardarlos de otra
manera, que sí lo permite: un par `(etiqueta . lista)`, con una variante etiquetada de la sección
4.1. `(finito . l)` tiene los elementos de `l` y ningún otro; `(cofinito . l)` tiene todos los
valores salvo los de `l`. La lista no tiene repetidos, y se supone que hay infinitos valores
posibles. El bloque trae la barrera (`crea-finito`, `crea-cofinito`, `finito?`, `cofinito?`,
`guardados`) y las operaciones de listas de la sección 3.8 con nombres que no chocan con los de los
conjuntos (`en-lista?`, `union-de-listas`, `interseccion-de-listas`, `diferencia-de-listas`,
`listas-iguales?`). Sin salir de la barrera, escribir:

- **A.** `pertenece?` y `complemento`.
- **B.** `union` e `interseccion`, para las cuatro combinaciones de etiquetas. El resultado tiene que
  ser otra vez finito o cofinito: la familia queda cerrada.
- **C.** `lista-de-elementos`, los elementos de un finito, y `#f` para un cofinito, que tiene
  infinitos.
- **D.** `mismo-conjunto?`, si dos conjuntos tienen los mismos elementos.

`(pertenece? 7 (crea-cofinito '(1 2)))` da `#t`, y la unión de `(crea-finito '(1 2))` con
`(crea-cofinito '(2 3))` es el cofinito al que solo le falta el 3. Verificar compara las listas sin
depender de su orden.

<small>Fuentes: ML-7.7.</small>
:::

[Solución del ejercicio 5-7-18](./soluciones-5-7.md#ejercicio-5-7-18)
