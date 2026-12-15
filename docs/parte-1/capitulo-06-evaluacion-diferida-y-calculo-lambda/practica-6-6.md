# Práctica de la sección 6.6

Ejercicios de la sección «[6.6 Codificar datos](./seccion-6-6.md)» del [capítulo 6](./index.md).
El marcado con ★, «Repetidores», está en el texto de la sección. Los de esta página están ordenados
por dificultad: si hay media hora, el recorrido sugerido es **6-6-02** (disyunción e igualdad de booleanos) y **6-6-07** (un par que responde mensajes). El resto es práctica optativa,
con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-6-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Las codificaciones son las de la sección: `lambda` de un solo parámetro, currificadas, que se
prueban convirtiéndolas en valores de Scheme con `como-booleano`, `como-natural` y las demás
conversiones que trae cada bloque. Una función recursiva que elige con el `si` codificado demora sus
dos ramas en `lambda` sin parámetros, como en el ejemplo de los booleanos: si no, la recursión no
termina. En las tablas que piden un término, la letra λ se escribe con el botón λ o tecleando `\`;
cada tabla dice si vale cualquier término con la misma forma normal o si pide el término exacto,
salvo el nombre de las variables ligadas. Los ejercicios que suponen secciones de los capítulos 3 a 5
lo dicen.

## Dificultad (1)

::: ejercicio 6-6-02 Disyunción e igualdad de booleanos
**(1)** Con los booleanos codificados del ejemplo 6-6-booleanos, escribir en Scheme, currificadas
como `y`:

- **A.** `o`, la disyunción: si `p` es verdadero, el resultado es `verdadero`; si no, es `q`.
- **B.** `booleanos-iguales?`, que da `verdadero` si `p` y `q` son el mismo booleano y `falso` si
  no.

Las dos devuelven un booleano codificado, que se mira con `como-booleano`. Antes de escribir, armar
en un papel la tabla de verdad de cada una: las pruebas recorren las cuatro combinaciones.

<small>Fuentes: ML-8.11, ML-8.12, ML-8.13, TAPL-5.2.1, PLLC-4.4, MIC-2.3, MIC-ej-or, MIC-3.1, MIC-3.2,
MIC-3.3.</small>
:::

::: predecir 6-6-02 Disyunción e igualdad de booleanos
Después, a mano, con $\mathsf{VERDADERO} = \lambda x.\lambda y.x$, $\mathsf{FALSO} = \lambda x.\lambda
y.y$ y $\mathsf{O} = \lambda p.\lambda q.((p\;\mathsf{VERDADERO})\;q)$. En la primera tabla,
escribir el término que queda después de cada paso β de la reducción de
$((\mathsf{O}\;\mathsf{FALSO})\;\mathsf{VERDADERO})$ en orden normal. En la segunda, escribir la
forma normal de dos filas de la tabla de la igualdad, donde $\mathsf{IGUALES}$ es el término de la
`booleanos-iguales?` que se escribió. En la tercera, escribir un término que se comporte como se
pide: vale cualquiera con la misma forma normal. Los términos van enteros, como listas, sin los
nombres en mayúsculas; la letra λ se escribe con el botón λ de la casilla o tecleando `\`.
:::

[Solución del ejercicio 6-6-02](./soluciones-6-6.md#ejercicio-6-6-02)

::: predecir 6-6-03 La derecha de un par
**(1)** La sección demostró la primera ley de los pares reduciendo
$(\mathsf{IZQUIERDA}\;((\mathsf{PAR}\;M)\;N))$. En la primera tabla, la segunda: escribir el término
que queda después de cada paso β de la reducción de $(\mathsf{DERECHA}\;((\mathsf{PAR}\;m)\;n))$ en
orden normal, con $\mathsf{PAR} = \lambda a.\lambda b.\lambda s.((s\;a)\;b)$,
$\mathsf{DERECHA} = \lambda p.(p\;\mathsf{FALSO})$ y $\mathsf{FALSO} = \lambda x.\lambda y.y$; $m$ y
$n$ son variables libres. Los términos van enteros, como listas; la letra λ se escribe con el botón
λ de la casilla o tecleando `\`. En la segunda tabla, el bloque escribe dos veces una función de
un par y dos veces una de tres componentes: con `izquierda` y `derecha`, y pasándole al par un
selector que nombra sus componentes. Predecir el valor de cada expresión: un valor o `error`.

<small>Fuentes: ML-8.14, ML-8.15, ML-8.19, PLLC-4.5.</small>
:::

::: ejercicio 6-6-03 La derecha de un par
Después, escribir `pares-iguales?`, la igualdad de dos pares codificados. Recibe, de a uno, la
igualdad de las izquierdas, la igualdad de las derechas y los dos pares, y devuelve un booleano
codificado:

```scheme sin-ejecutar
((((pares-iguales? igual-izquierda) igual-derecha) p) q)
```

Cada igualdad es una función currificada que devuelve un booleano codificado, como la
`numeros-iguales?` del bloque, y los pares son los del ejemplo 6-6-pares.
:::

[Solución del ejercicio 6-6-03](./soluciones-6-6.md#ejercicio-6-6-03)

::: predecir 6-6-04 Los naturales de MacLennan
**(1)** Un natural de MacLennan es un par: su izquierda dice si es el cero, y su derecha es el
predecesor. Con los términos de la sección y
$\mathsf{NO} = \lambda p.((p\;\mathsf{FALSO})\;\mathsf{VERDADERO})$, se definen
$\mathsf{CERO} = ((\mathsf{PAR}\;\mathsf{VERDADERO})\;\mathsf{VERDADERO})$,
$\mathsf{SUCESOR} = \lambda n.((\mathsf{PAR}\;\mathsf{FALSO})\;n)$,
$\mathsf{UNO} = (\mathsf{SUCESOR}\;\mathsf{CERO})$, $\mathsf{DOS} = (\mathsf{SUCESOR}\;\mathsf{UNO})$,
$\mathsf{CERO?} = \lambda n.(\mathsf{IZQUIERDA}\;n)$,
$\mathsf{SUCESOR?} = \lambda n.(\mathsf{NO}\;(\mathsf{CERO?}\;n))$ y
$\mathsf{PREDECESOR} = \lambda n.(\mathsf{DERECHA}\;n)$. En la primera tabla, escribir como lista la
forma normal de cada uno, con los nombres reemplazados por sus términos. En la segunda, la forma
normal de cada aplicación: conviene reducir primero en un papel, un paso por renglón.

<small>Fuentes: ML-8-ej12, ML-8.29, ML-8.30, ML-8.31, ROJ-3.2-es-cero, BB-3.3, TAPL-5.2-iszro,
TAPL-5.2-prd, PLLC-4.7, MIC-ej-naturales, MIC-3.4.</small>
:::

::: ejercicio 6-6-04 Los naturales de MacLennan
Escribir en Scheme `suma`, la suma de dos naturales de MacLennan, por recursión sobre el segundo:
$m + 0 = m$, y $m + n$ es el sucesor de $m + (n - 1)$. El bloque trae los booleanos, el par, el
cero, `sucesor`, `cero?`, `predecesor` y las conversiones `como-natural` y `natural-codificado`. La
elección se hace con `si`, y como Scheme calcula las dos ramas antes de llamar, cada rama va
demorada en una `lambda` sin parámetros, como en el ejemplo 6-6-booleanos: si no, la recursión no
termina.
:::

[Solución del ejercicio 6-6-04](./soluciones-6-6.md#ejercicio-6-6-04)

::: ejercicio 6-6-05 Comparar sin condicionales
**(1)** Con `igual?` y `menor?` del ejercicio 6-6-10, que el bloque trae escritas, y los conectivos
`no`, `y` y `o`, escribir las otras cuatro comparaciones de los naturales de MacLennan:
`distinto?`, `mayor?`, `menor-o-igual?` y `mayor-o-igual?`. Cada una devuelve un booleano
codificado, y se escribe **sin `si`, sin `if` y sin recursión**: solo combinando las funciones
dadas.

<small>Fuentes: ML-8.46.</small>
:::

[Solución del ejercicio 6-6-05](./soluciones-6-6.md#ejercicio-6-6-05)

## Dificultad (2)

::: predecir 6-6-06 Operadores sobre tuplas
**(2)** El contrato de los pares de la sección 2.7 tiene tres ecuaciones: la ley del `car`, la del
`cdr` y la del rearmado, que pide que `p` sea un par. Escritas con $\mathsf{PAR}$,
$\mathsf{IZQUIERDA}$ y $\mathsf{DERECHA}$, ¿las cumple la codificación de la sección? Decidir si se
cumple cada ecuación, donde $M = N$ quiere decir que $M$ y $N$ son convertibles (sección 6.5); $m$,
$n$, $k$ y $p$ son variables, y $\Omega$ es $(\lambda w.(w\;w)\;\;\lambda w.(w\;w))$. Conviene
reducir cada lado en un papel.

<small>Fuentes: ML-8.16, ML-8.17.</small>
:::

::: ejercicio 6-6-06 Operadores sobre tuplas
Después, escribir sin currificar, como `suma-de-cuadrados` del ejemplo 6-6-pares, los conectivos de
la sección: cada función recibe **un** argumento, un par de booleanos codificados, y saca de él las
componentes.

- **A.** `y-de-un-par`, la conjunción de las dos componentes.
- **B.** `o-de-un-par`, su disyunción, con la `o` del ejercicio 6-6-02.
- **C.** `y-de-una-terna`, la conjunción de tres booleanos guardados en el par anidado
  `((par a) ((par b) c))`.
:::

[Solución del ejercicio 6-6-06](./soluciones-6-6.md#ejercicio-6-6-06)

::: ejercicio 6-6-07 Un par que responde mensajes
**(2)** Un par también puede ser un procedimiento que **responde mensajes**: recibe un símbolo y
devuelve la componente que se le pide. `par-por-mensajes` arma uno con dos valores, y responde
`primero` y `resto`; si el resto de cada par es otro par, y el último termina en `()`, los pares
forman una lista.

- **A.** Agregar a `par-por-mensajes` el mensaje `segundo`, que responde el primero del resto,
  como `cadr` en las listas de Scheme. No hace falta ocuparse de un par cuyo resto no es un par.
- **B.** Escribir `lista-por-mensajes`, que recibe una lista de Scheme y devuelve la misma lista
  hecha con pares por mensajes: `((lista-por-mensajes '(7 8 9)) 'segundo)` da `8`.

Supone las secciones 1.6 (`case`) y 1.8.

<small>Fuentes: 61A-F3.P8.</small>
:::

[Solución del ejercicio 6-6-07](./soluciones-6-6.md#ejercicio-6-6-07)

::: ejercicio 6-6-08 Listas codificadas
**(2)** Una **suma** de dos variantes es un par cuya izquierda es una etiqueta, un booleano
codificado, y cuya derecha es un valor. Una lista es una suma: la lista vacía lleva la etiqueta
`verdadero` (y a la derecha, cualquier cosa); una lista no vacía, la etiqueta `falso`, y su valor
es el par de su primero y su resto. Escribir en Scheme `lista-vacia`, `vacia?`, que devuelve un
booleano codificado, `con-primero`, que recibe un elemento y una lista, uno por vez, y devuelve la
lista con ese elemento adelante, `primero` y `resto`, todos con `par`, `izquierda` y `derecha`, y
`lambda` de un solo parámetro. El bloque trae `como-lista`, que convierte una lista codificada en
una lista de Scheme.

<small>Fuentes: ML-8-ej9, ML-8.20, ML-8.21, ML-8.22, ML-8.23, ROJ-P8, ROJ-P9, TAPL-5.2.8, PLLC-4.13,
MIC-ej-representacion-de-listas.</small>
:::

::: predecir 6-6-08 Listas codificadas
En la primera tabla, escribir como lista la forma normal de cada término. Como términos:

$$
\begin{aligned}
\mathsf{VACIA} &= ((\mathsf{PAR}\;\mathsf{VERDADERO})\;\mathsf{VERDADERO}) &
\mathsf{VACIA?} &= \lambda l.(\mathsf{IZQUIERDA}\;l) \\
\mathsf{CON\text{-}PRIMERO} &= \lambda x.\lambda l.((\mathsf{PAR}\;\mathsf{FALSO})\;((\mathsf{PAR}\;x)\;l)) &
\mathsf{PRIMERO} &= \lambda l.(\mathsf{IZQUIERDA}\;(\mathsf{DERECHA}\;l)) \\
& & \mathsf{RESTO} &= \lambda l.(\mathsf{DERECHA}\;(\mathsf{DERECHA}\;l))
\end{aligned}
$$

y la lista de $a$ y $b$ se abrevia
$\langle a, b\rangle = ((\mathsf{CON\text{-}PRIMERO}\;a)\;((\mathsf{CON\text{-}PRIMERO}\;b)\;\mathsf{VACIA}))$.
Aquí $\mathsf{PRIMERO}$ y $\mathsf{RESTO}$ son los de las listas, no los nombres que la cátedra da a
la izquierda y la derecha de un par. En la segunda tabla, decidir si cada frase sobre la igualdad de
dos listas codificadas es verdadera o falsa.
:::

[Solución del ejercicio 6-6-08](./soluciones-6-6.md#ejercicio-6-6-08)

::: predecir 6-6-09 Sumar numerales reduciendo
**(2)** Los numerales y las operaciones son los de la sección: $\mathsf{CERO} = \lambda f.\lambda x.x$,
$\mathsf{UNO} = \lambda f.\lambda x.(f\;x)$, $\mathsf{DOS}$ y $\mathsf{TRES}$, con
$\mathsf{SUCESOR} = \lambda n.\lambda f.\lambda x.(f\;((n\;f)\;x))$ y
$\mathsf{SUMA} = \lambda m.\lambda n.\lambda f.\lambda x.((m\;f)\;((n\;f)\;x))$. En la primera
tabla, escribir como lista un término que valga el numeral pedido, armado con $\mathsf{SUCESOR}$ o
$\mathsf{SUMA}$ aplicados a numerales más chicos: vale cualquier término con la misma forma normal.
En la segunda, escribir el término que queda después de cada paso β de la reducción de
$((\mathsf{SUMA}\;\mathsf{UNO})\;\mathsf{UNO})$ en orden normal. En la tercera, escribir la forma
normal de cada término. Los términos van enteros, sin los nombres en mayúsculas, que no son
variables; la letra λ se escribe con el botón λ de la casilla o tecleando `\`.

<small>Fuentes: ML-8.9, ROJ-2-numerales, ROJ-2.1-suma, BB-2.14, BB-ej-3.1i, BB-ej-3.4, BB-ej-4.11,
TAPL-5.2-numerales, TAPL-5.2.3.</small>
:::

[Solución del ejercicio 6-6-09](./soluciones-6-6.md#ejercicio-6-6-09)

::: ejercicio 6-6-10 Resta, producto, igualdad y menor
**(2)** Sobre los naturales de MacLennan del ejercicio 6-6-04, escribir por recursión, como `suma`:

- **A.** `resta`, $m - n$, **truncada** en cero: si $n$ es mayor que $m$, el resultado es el cero,
  porque no hay naturales negativos.
- **B.** `producto`, $m \times n$, con el cero como caso base.
- **C.** `igual?`, si $m$ y $n$ son iguales, como booleano codificado.
- **D.** `menor?`, si $m$ es menor que $n$, como booleano codificado.

El bloque trae los booleanos (con `no` e `y`), el par, los naturales de MacLennan, las conversiones
y la `suma` de 6-6-04. Cada elección va con `si` y las ramas demoradas en `lambda` sin parámetros:
Scheme calcula las dos ramas antes de llamar a `si`, y una rama recursiva calculada siempre no
termina.

<small>Fuentes: ML-8.34, ML-8.36, ML-8.39, ML-8.40, ROJ-3.4-comparar, ROJ-P1, TAPL-5.2.5,
TAPL-5.2.7, MIC-ej-potencia, MIC-ej-resta, MIC-ej-comparaciones, MIC-4.5.</small>
:::

[Solución del ejercicio 6-6-10](./soluciones-6-6.md#ejercicio-6-6-10)

::: ejercicio 6-6-11 Cociente y resto
**(2)** Sobre los naturales de MacLennan, con `resta` y `menor?` del ejercicio 6-6-10, que el
bloque trae escritas, escribir:

- **A.** `cociente-y-resto`, que recibe $m$ y $n$, con $n$ distinto de cero, y devuelve el par
  codificado (cociente, resto) de dividir $m$ por $n$. Si $m < n$, el cociente es cero y el resto
  es $m$; si no, se divide $m - n$ por $n$, y el cociente es uno más.
- **B.** `cociente` y `resto-de-division`, cada uno por separado, a partir de `cociente-y-resto`.

La elección va con `si` y las ramas demoradas, como en 6-6-10.

<small>Fuentes: ML-8.43, ML-8.45, ML-8.38, ROJ-P4, MIC-ej-division, MIC-4.6.</small>
:::

::: predecir 6-6-11 Por qué dividir cuesta más
MacLennan pregunta por qué la definición recursiva de la división es más complicada que las de las
otras tres operaciones. Decidir si cada frase es verdadera o falsa.
:::

[Solución del ejercicio 6-6-11](./soluciones-6-6.md#ejercicio-6-6-11)

## Dificultad (3)

::: ejercicio 6-6-12 Aritmética de Church
**(3)** Los numerales de Church del ejemplo 6-6-numerales y del ★ 6-6-01 repiten una función, y
la suma de la sección compone dos repeticiones. Escribir en Scheme, currificadas como `suma`:

- **A.** `producto`, que recibe `m` y `n` y devuelve el numeral de $m \cdot n$;
- **B.** `potencia`, que recibe la base `m` y el exponente `n` y devuelve el numeral de $m^n$.
  La sección preguntaba qué hace `(dos tres)`: la respuesta sirve aquí;
- **C.** como desafío, `predecesor`, que devuelve el numeral anterior (el predecesor de `cero` es
  `cero`), y `resta`, que recibe `m` y `n` y devuelve $m - n$, o `cero` si $n > m$.

Ninguna usa `como-natural` ni `como-numeral`, que son para probar. Para el predecesor, una pista:
contar de nuevo desde cero con un par (anterior, actual) de los del ejemplo 6-6-pares, que el
bloque trae escritos; la cátedra trae otro, sin pares,
$\lambda n.\lambda f.\lambda x.(((n\;\lambda g.\lambda h.(h\;(g\;f)))\;\lambda u.x)\;\lambda u.u)$.
Para la resta, repetir algo $n$ veces.

<small>Fuentes: 61A-H4.X2 (con el ejercicio 2.6 de *Structure and Interpretation of Computer
Programs*), C311-a3-6, ROJ-2.2-producto, TAPL-5.2.4, PLLC-ej-numerales-de-church, PLLC-4.9.</small>
:::

::: predecir 6-6-12 Aritmética de Church
Los mismos numerales, como términos. Escribir como lista un término que valga el numeral pedido,
armado con la operación que se nombra: vale cualquier término con la misma forma normal. Los
términos van enteros, sin los nombres en mayúsculas; la letra λ se escribe con el botón λ de la
casilla o tecleando `\`.
:::

[Solución del ejercicio 6-6-12](./soluciones-6-6.md#ejercicio-6-6-12)

::: ejercicio 6-6-13 Un tipo de tres variantes
**(3)** Un árbol tiene tres variantes: una **hoja** guarda un número; un **nodo unario**, una
etiqueta (otro número) y un hijo; un **nodo binario**, dos ramas. Se codifica con dos sumas
anidadas, como las listas del ejercicio 6-6-08: una hoja es la primera variante de una suma, con la
etiqueta `verdadero`; un nodo es la segunda, con la etiqueta `falso`, y su valor es otra suma, cuya
primera variante es el nodo unario y la segunda, el binario. Escribir en Scheme:

- **A.** los constructores `crea-hoja`, `crea-unario` y `crea-binario`, currificados;
- **B.** las preguntas `hoja?`, `unario?` y `binario?`, que devuelven un booleano codificado;
- **C.** los selectores `valor-de` (de una hoja), `etiqueta-de` e `hijo-de` (de un nodo unario),
  `rama-izquierda-de` y `rama-derecha-de` (de un nodo binario);
- **D.** `suma-de-hojas`, la suma de los números de todas las hojas, con `si` y las ramas demoradas
  en `lambda` sin parámetros, como en el ejemplo 6-6-booleanos.

El bloque trae `como-arbol`, que convierte un árbol en una lista etiquetada de Scheme:
`(unario 5 (hoja 3))`. Cuidado: Scheme calcula las dos ramas de `si`, y la derecha de una hoja es
un número, que no tiene etiqueta. Supone la sección 4.1.

<small>Fuentes: ML-8.24.</small>
:::

[Solución del ejercicio 6-6-13](./soluciones-6-6.md#ejercicio-6-6-13)

::: ejercicio 6-6-14 Binarios como listas de booleanos
**(3)** Los naturales de MacLennan cuentan de a uno, como palitos. Una computadora los escribe en
binario, y el binario también se codifica: un natural es una lista codificada de bits, la del
ejercicio 6-6-08, y un bit es un booleano codificado, `verdadero` para el 1 y `falso` para el 0.
El primer elemento es el bit menos significativo: el seis, 110 en binario, es la lista
(`falso`, `verdadero`, `verdadero`), y el cero es la lista vacía. Una lista puede traer ceros de
más al final, que no cambian el número, como los ceros a la izquierda de 0110. El bloque trae los
booleanos, los pares, las listas codificadas y dos conversiones: `como-natural-binario`, que da el
número de Scheme, y `binario-codificado`, que da la lista de bits de un natural de Scheme, sin
ceros de más. Escribir:

- **A.** `siguiente-binario`, que recibe un natural en binario y devuelve el siguiente, con
  acarreo: $0111 + 1 = 1000$;
- **B.** `suma-binaria`, que recibe dos y devuelve su suma, bit a bit, con acarreo;
- **C.** `igual-binario?` y `menor-binario?`, que comparan dos naturales en binario y devuelven un
  booleano codificado; los ceros de más no cuentan.

Si los datos no traen ceros de más, los resultados tampoco. Ninguna pasa por los números de
Scheme: las conversiones son para probar. Las funciones recursivas eligen con `si`, con las
ramas demoradas en `(lambda () …)` como en el ejemplo 6-6-booleanos: si no, la recursión no
termina. Las de dos argumentos se escriben con `define` de dos parámetros, sin currificar. Pueden
servir funciones auxiliares, como la «o exclusiva» de dos bits.

<small>Fuentes: ML-8.47, PLLC-4.3.</small>
:::

[Solución del ejercicio 6-6-14](./soluciones-6-6.md#ejercicio-6-6-14)

::: ejercicio 6-6-15 Enteros con signo
**(3)** Los naturales de MacLennan (ejercicio 6-6-04) no tienen negativos. Un **entero** se
codifica como un par (signo, magnitud): la izquierda es un booleano codificado, $\mathsf{VERDADERO}$
si el entero es negativo, y la derecha es un natural de MacLennan, su valor absoluto. Así, $-3$ es
el par ($\mathsf{VERDADERO}$, 3) y $3$, el par ($\mathsf{FALSO}$, 3). El cero tiene una sola
representación: su signo es siempre $\mathsf{FALSO}$. El bloque trae los booleanos, el par, los
naturales con sus conversiones, y la suma, la resta (que trunca en cero), el producto y `menor?` de
los naturales, escritos como en los ejercicios 6-6-04 y 6-6-10.

- **A.** Escribir `crea-entero`, que recibe el signo y la magnitud y arma el entero, con el signo
  $\mathsf{FALSO}$ si la magnitud es cero, y los selectores `negativo?` (que devuelve un booleano
  codificado) y `magnitud`.
- **B.** Escribir las conversiones `entero-codificado`, de un entero de Scheme a uno codificado, y
  `como-entero`, de vuelta.
- **C.** Escribir `negado`, `suma-entera`, `resta-entera` y `producto-entero`. Las de dos
  argumentos van sin currificar, como `suma`. Si alguna elige con `si` entre ramas recursivas, hay
  que demorarlas, como en la suma de los naturales.

Verificar prueba enteros entre $-6$ y $6$.

<small>Fuentes: ML-8.48, ROJ-P2, ROJ-P3, ROJ-P6.</small>
:::

[Solución del ejercicio 6-6-15](./soluciones-6-6.md#ejercicio-6-6-15)

::: ejercicio 6-6-16 Cadenas codificadas
**(3)** Una **cadena codificada** es una lista codificada, la del ejercicio 6-6-08, de caracteres;
y cada carácter es su código, como natural de MacLennan, el del ejercicio 6-6-04: `#\a` es el 97.
El bloque trae los booleanos, los pares, los naturales y las listas codificadas, y `como-cadena`,
que convierte una cadena codificada en una cadena de Scheme. Escribir en Scheme:

- **A.** `cadena-codificada`, que recibe una cadena de Scheme y devuelve la cadena codificada;
- **B.** `largo`, que devuelve la cantidad de caracteres de una cadena codificada, como natural
  codificado;
- **C.** `concatenada`, que recibe dos cadenas codificadas, sin currificar, y devuelve la primera
  seguida de la segunda.

`largo` y `concatenada` se escriben con `si` y las ramas demoradas en `lambda` sin parámetros, como
la suma de los naturales. Para la parte A sirven `string->list` y `char->integer`, de la sección
1.3.

<small>Fuentes: ML-8.50, MIC-ej-caracteres.</small>
:::

[Solución del ejercicio 6-6-16](./soluciones-6-6.md#ejercicio-6-6-16)

::: ejercicio 6-6-17 Aritmética de racionales
**(3)** Supone el ejercicio 6-6-15. Un **racional** se codifica como un par (numerador,
denominador): el numerador es un entero del ejercicio 6-6-15 y el denominador, un natural de
MacLennan distinto de cero. Las fracciones no se simplifican: $\frac{1}{2} + \frac{1}{2}$ da
$\frac{4}{4}$. El bloque trae los booleanos, el par, los naturales con su aritmética y los enteros de
6-6-15 con la suya.

- **A.** Escribir `crea-racional`, que recibe el numerador y el denominador ya codificados, y los
  selectores `numerador` y `denominador`.
- **B.** Escribir las conversiones `racional-codificado`, que recibe dos enteros de Scheme, $n$ y
  $d > 0$, y devuelve el racional $n/d$, y `como-racional`, que devuelve el número de Scheme
  `(/ n d)`. Scheme sí simplifica: `(/ 4 4)` vale `1`.
- **C.** Escribir `suma-racional`, `resta-racional`, `producto-racional` y `cociente-racional` (con
  el divisor distinto de cero), sin currificar. El denominador del cociente tiene que seguir siendo
  un natural: decidir adónde va el signo del divisor.

Verificar prueba numeradores y denominadores hasta 4.

<small>Fuentes: ROJ-P7.</small>
:::

[Solución del ejercicio 6-6-17](./soluciones-6-6.md#ejercicio-6-6-17)
