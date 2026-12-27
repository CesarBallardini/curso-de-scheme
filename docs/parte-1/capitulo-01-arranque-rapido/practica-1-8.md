# Práctica de la sección 1.8

Ejercicios de la sección «[1.8 Primera recursión](./seccion-1-8.md)» del [capítulo 1](./index.md). Los cinco primeros,
marcados con ★, son el recorrido mínimo de la sección; los cuarenta y dos siguientes sirven para
practicar más, y no hace falta resolverlos todos. La dificultad va de (1), que se resuelve con lo
que presenta la sección, a (3), que pide elaboración propia; los de esta página son de dificultad
(1) y (2). Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-1-8.md).

Cómo se resuelve un ejercicio, y cómo se responde una tabla de «predecir el valor», se explica en
la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). El valor se escribe como lo
escribe el intérprete; si es un procedimiento, la respuesta es `procedimiento`, si la expresión da
un error, `error`, y si la evaluación no termina nunca, `no-termina`.

Casi todos los ejercicios piden escribir un procedimiento recursivo. Antes de escribir el cuerpo
conviene hacer lo que la sección enseñó: elegir un ejemplo con su resultado, preguntar qué parte es
el mismo problema más chico, **aceptar** la respuesta de esa llamada y decidir cómo combinarla, y
solo entonces escribir el caso base. Para probarlo con **Ejecutar**, agregar al final del bloque
llamadas con un dato de cada caso y con los **bordes**: el 0, la lista vacía, la lista de un solo
elemento.

Dos precauciones. Una recursión mal escrita puede no terminar, y entonces **Detener** corta la
evaluación. Y algunos ejercicios piden escribir algo de una manera determinada: sin `length`, sin
`append`, solo con la suma por sucesor. **Verificar** compara valores, y no puede ver cómo se
escribió el código: la restricción es parte del ejercicio, y la controla quien lo resuelve.

## ★ Imprescindibles

::: ejercicio 1-8-01 Los dos últimos elementos
★ **(1)** Escribir `ultimos-dos`, que devuelve la lista de los dos últimos elementos de una lista.
Con menos de dos elementos, el procedimiento da un error. El caso base de una recursión sobre una
lista no tiene por qué ser `'()`.

<small>Fuente: L99-P02. El enunciado está reescrito.</small>
:::

[Solución del ejercicio 1-8-01](./soluciones-1-8.md#ejercicio-1-8-01)

::: ejercicio 1-8-02 El largo de una lista
★ **(1)** Escribir `largo`, que devuelve la cantidad de elementos de una lista, **sin usar
`length`**. Es el molde de `suma-de-lista`, con otro paso.

<small>Fuentes: L99-P04, FRSF-guia2-ej3, TSPL-2.8-ej2, TLS-length.</small>
:::

[Solución del ejercicio 1-8-02](./soluciones-1-8.md#ejercicio-1-8-02)

::: ejercicio 1-8-03 Fibonacci
★ **(1)** El ejercicio tiene dos partes.

- **A.** Escribir `fibonacci`: 0 para `n` igual a 0, 1 para `n` igual a 1, y para los demás, la suma
  de los dos anteriores. La sucesión empieza con 0 1 1 2 3 5 8 13. Es una recursión con **dos**
  llamadas.
- **B.** Un sendero de baldosas, que se recorre dando pasos de una o de dos baldosas, da una
  recursión parecida (la tabla siguiente).

<small>Fuentes: FRSF-guia2-ej17, FRBA08-G3-1.1, TEC-EX-11..12, TEC-T1-2.1..2.2, CHI-EJ-1.4..1.10, UCO-T4-EJ1, CA-12.3.</small>
:::

::: predecir 1-8-03
**B.** Un sendero tiene `n` baldosas en fila, y se lo recorre dando pasos de una o de dos
baldosas. `caminos` cuenta las maneras de recorrerlo. Predecir su valor para cinco senderos, y
reconocer una sucesión conocida.
:::

[Solución del ejercicio 1-8-03](./soluciones-1-8.md#ejercicio-1-8-03)

::: ejercicio 1-8-04 La traza de factorial
★ **(1)** El ejercicio tiene dos partes.

- **A.** Completar la traza de `(factorial 4)`: la lista de las expresiones por las que pasa la
  evaluación. Cada paso reemplaza una sola cosa. Hay diez expresiones: en la primera fase, la
  llamada se expande hasta `(factorial 0)`, y en la segunda se multiplica de adentro hacia afuera.
  Los extremos de cada fase están escritos, y cada `...` reemplaza los **tres** pasos que faltan.
- **B.** Escribir `factorial-seguro`, que devuelva 1 también para un número negativo.

<small>Fuentes: FRSF-guia2-ej1, C311-F15-a1-10, TEC-T1-2.1..2.2.</small>
:::

[Solución del ejercicio 1-8-04](./soluciones-1-8.md#ejercicio-1-8-04)

::: ejercicio 1-8-05 Sumar y multiplicar con el sucesor
★ **(1)** Con `sucesor`, `predecesor` y `zero?` como únicas herramientas, definir la suma de dos
naturales (A), su resta (B) y su producto, que se apoya en la suma (C); y extender el producto a
enteros cualesquiera (D). En A, B y C **no se puede usar `+`, `-` ni `*`**: son la restricción del
ejercicio, que Verificar no controla. En C, el producto de `a` por `b` es `a` sumado `b` veces.

<small>Fuentes: HtDP2e-ej-151, HtDP2e-ej-150, 6090-HW2-3, 6090-HW3, TLS-suma, TLS-resta, TLS-producto, CA-2.5.</small>
:::

[Solución del ejercicio 1-8-05](./soluciones-1-8.md#ejercicio-1-8-05)

## Dificultad (1)

::: ejercicio 1-8-06 Cantidad de cifras
**(1)** Escribir `cantidad-de-cifras`, por recursión sobre `quotient`: el 0 tiene una cifra y un
negativo tiene las de su opuesto (A). Después, la misma cuenta con un `let` con nombre y un
contador (B).

<small>Fuentes: UCO-P3-E1, 6090-HW3, CA-ej-cantidad-de-cifras.</small>
:::

[Solución del ejercicio 1-8-06](./soluciones-1-8.md#ejercicio-1-8-06)

::: ejercicio 1-8-07 La cifra de una posición
**(1)** Escribir `cifra-en-posicion`: la cifra de un natural en una posición contada desde la
derecha (la 1 es la de las unidades), o -1 si el número no tiene esa posición.

<small>Fuente: UCO-P3-E2.</small>
:::

[Solución del ejercicio 1-8-07](./soluciones-1-8.md#ejercicio-1-8-07)

::: predecir 1-8-09 Potencia
**(1)** El ejercicio tiene tres partes.

- **A.** Con la definición de `potencia` de la tabla, predecir el valor de cuatro llamadas.
:::

::: ejercicio 1-8-09
- **B.** Escribir `potencia`, de una base y un exponente natural, **sin `expt`**. Probarla con una
  base exacta, con una base inexacta como `2.0`, y con la fracción `1/2`.
- **C.** Escribir `potencia-por-sumas`, con la misma recursión pero con el producto `producto-por-sumas`
  del bloque en lugar de `*`.

<small>Fuentes: CHI-EJ-1.4..1.10, HtDP2e-ej-418, TLS-potencia, CA-2.1.</small>
:::

[Solución del ejercicio 1-8-09](./soluciones-1-8.md#ejercicio-1-8-09)

::: ejercicio 1-8-10 Sumas de series
**(1)** Escribir siete sumas, cada una como una recursión sobre su último término: los cuadrados
de 1 a k (A), los cubos (B), las potencias `p` (C), los cosenos de 1 a k (D), la suma de
1/(i(i+1)) (E), los enteros entre dos cotas, bajando la superior (F), y las series armónica y
armónica alternada (G). Las que dan resultados inexactos se verifican con una tolerancia.

<small>Fuentes: CHI-EJ-1.4..1.10, TEC-EX-10, CS017-F07-HW4-3, CA-ej-suma-entre, CA-2.7, CA-2.8.</small>
:::

[Solución del ejercicio 1-8-10](./soluciones-1-8.md#ejercicio-1-8-10)

::: ejercicio 1-8-11 Agregado al final
**(1)** Escribir `con-ultimo`, que devuelve una lista nueva con un elemento más al final, **sin
usar `append`**.

<small>Fuente: 6090-HW4-3. El enunciado está generalizado.</small>
:::

[Solución del ejercicio 1-8-11](./soluciones-1-8.md#ejercicio-1-8-11)

::: ejercicio 1-8-12 Uno más a cada elemento, con map
**(1)** Con `map` y procedimientos propios, sin recursión explícita: sumar uno a cada elemento (A),
decidir la paridad de cada uno con `remainder` (B), los primeros `n` cuadrados (C) y los primeros
`n` pares (D). C y D usan `numeros-hasta`, que viene en el bloque.

<small>Fuentes: C311-a0-8, C311-a0-9, CA-7.13.</small>
:::

[Solución del ejercicio 1-8-12](./soluciones-1-8.md#ejercicio-1-8-12)

::: ejercicio 1-8-13 Las letras de una cadena
**(1)** Escribir `letras`, que devuelve la lista de las letras de una cadena, cada una como una
cadena de un carácter, con `string->list` y `map`.

<small>Fuente: NAV-9.16.</small>
:::

[Solución del ejercicio 1-8-13](./soluciones-1-8.md#ejercicio-1-8-13)

::: ejercicio 1-8-14 El módulo de un vector
**(1)** Con un vector que solo se **lee**: escribir `modulo-de`, la raíz de la suma de los cuadrados
de sus elementos (A), y `mayor-de-vector`, el mayor elemento de un vector no vacío, recorrido por
índices (B).

<small>Fuentes: UCO-P4-E1, CA-11.14.</small>
:::

[Solución del ejercicio 1-8-14](./soluciones-1-8.md#ejercicio-1-8-14)

::: predecir 1-8-15 ¿Termina?
**(1)** Predecir el valor de cada llamada, o responder `no-termina` si la evaluación no acaba. En
la parte A, la recursión es sobre un número y en la B, sobre una lista.

<small>Fuentes: CS3-fa96-mt2-P7a, CS3-fa03-mt2-P1.5, CS3-fa96-mt2-P7b, CA-ej-cuadrado-que-no-termina. Los enunciados están reescritos con datos propios.</small>
:::

[Solución del ejercicio 1-8-15](./soluciones-1-8.md#ejercicio-1-8-15)

::: ejercicio 1-8-16 Encontrar el error
**(1)** Cuatro procedimientos tienen un error. Para cada uno, completar una **entrada** (la lista
de sus argumentos) con la que el procedimiento con error da un resultado distinto del correcto, y
escribir el procedimiento corregido. Verificar comprueba las dos cosas.

<small>Fuentes: MITP-ps1-1, MITP-ps1-2.</small>
:::

[Solución del ejercicio 1-8-16](./soluciones-1-8.md#ejercicio-1-8-16)

::: ejercicio 1-8-17 Potencias menores que un límite
**(1)** Escribir `potencias-menores`, que devuelve la lista de las potencias de `n` (con `n`
mayor o igual que 2) menores que un límite, en orden creciente y empezando por n⁰ = 1:
`(potencias-menores 3 100) ⇒ (1 3 9 27 81)`.

<small>Fuente: FRSF-varios-ej3.</small>
:::

[Solución del ejercicio 1-8-17](./soluciones-1-8.md#ejercicio-1-8-17)

::: ejercicio 1-8-18 Más recursiones numéricas
**(1)** Escribir el saldo de un capital con interés compuesto después de `m` meses (A), agregar a un
natural, por la derecha, las cifras de una lista (B), y decidir si un número divide a otro restando
(C).

<small>Fuente: 6090-HW3.</small>
:::

[Solución del ejercicio 1-8-18](./soluciones-1-8.md#ejercicio-1-8-18)

::: ejercicio 1-8-19 Nombrar el resultado de la llamada recursiva
**(1)** Completar `suma-de-impares`, la suma de los primeros `n` impares, con un `let` que nombre
el resultado de la llamada recursiva (A); y escribir `mayor-y-menor`, que devuelve ambos en un par
con un solo recorrido (B).

<small>Fuente: C311-a0-10.</small>
:::

[Solución del ejercicio 1-8-19](./soluciones-1-8.md#ejercicio-1-8-19)

::: ejercicio 1-8-20 El cubo n veces
**(1)** Completar `cubo-n-veces`, que eleva un número al cubo `n` veces seguidas, con un `let` que
nombre el resultado anterior.

<small>Fuente: PY-sp23-hw08.repeatedly-cube.</small>
:::

[Solución del ejercicio 1-8-20](./soluciones-1-8.md#ejercicio-1-8-20)

::: ejercicio 1-8-21 La traza del máximo
**(1)** Completar la traza de `(maximo-de-lista '(3 9 4))`, con la definición de la sección. Cada
`...` es un solo paso: una llamada reemplazada por su cuerpo, un `let` por su cuerpo con el valor
de su variable, o un `if` por la rama elegida.

<small>Fuente: HtDP2e-ej-264.</small>
:::

[Solución del ejercicio 1-8-21](./soluciones-1-8.md#ejercicio-1-8-21)

::: ejercicio 1-8-22 Apariciones entre los argumentos
**(1)** Escribir `apariciones`, que recibe un elemento y una cantidad cualquiera de argumentos
más, y devuelve cuántas veces aparece el elemento entre ellos.

<small>Fuente: UCO13-P4-E21.</small>
:::

[Solución del ejercicio 1-8-22](./soluciones-1-8.md#ejercicio-1-8-22)

::: ejercicio 1-8-23 Todos entre dos cotas
**(1)** Escribir `todos-entre?`, que recibe dos cotas y una cantidad cualquiera de números, y
responde si todos están entre las cotas, extremos incluidos.

<small>Fuente: UCO13-P4-E22.</small>
:::

[Solución del ejercicio 1-8-23](./soluciones-1-8.md#ejercicio-1-8-23)

::: ejercicio 1-8-24 k copias de una expresión
**(1)** Escribir `k-copias`, la lista con `k` copias de una expresión, tomada como dato (A), y
`llamada-con-copias`, que devuelve como dato la llamada a un procedimiento con esas copias como
argumentos (B).

<small>Fuente: PY-sp21-ep09.repeater.</small>
:::

[Solución del ejercicio 1-8-24](./soluciones-1-8.md#ejercicio-1-8-24)

::: ejercicio 1-8-25 De let con nombre a letrec
**(1)** El procedimiento `factores` devuelve los factores primos de un número, con un `let` con
nombre. Reescribirlo como `factores-con-letrec`, con un `letrec` y sin `let` con nombre, y con las
mismas pruebas. La restricción de forma no se controla.

<small>Fuente: TSPL-3.2.2.</small>
:::

[Solución del ejercicio 1-8-25](./soluciones-1-8.md#ejercicio-1-8-25)

::: ejercicio 1-8-46 Contar cifras
**(1)** Con `quotient` y `remainder`, escribir cuántas veces aparece una cifra dada en un natural
(A), cuántas cifras impares tiene (B) y la suma de sus cifras (C). El 0 es un caso aparte: tiene una
cifra.

<small>Fuentes: CA-2.9, CA-2.10, CA-2.11.</small>
:::

[Solución del ejercicio 1-8-46](./soluciones-1-8.md#ejercicio-1-8-46)

::: ejercicio 1-8-47 El exponente de un factor
**(1)** Escribir `exponente-de-2`, cuántas veces se puede dividir por 2, sin resto, un entero
positivo (A), y `exponente-de-factor`, lo mismo para cualquier base mayor que 1 (B).

<small>Fuentes: CA-2.12, CA-6.7.</small>
:::

[Solución del ejercicio 1-8-47](./soluciones-1-8.md#ejercicio-1-8-47)

::: ejercicio 1-8-48 Una suma de sumas
**(1)** Una pila triangular de latas tiene `k` latas en la fila de abajo, `k − 1` en la siguiente y
así hasta 1 arriba. Escribir `latas-de-la-pila`, las latas de la pila de `k` filas (A), y
`latas-en-las-primeras`, las latas que hay en total en las pilas de 1, 2, …, `n` filas, que usa
la anterior (B).

<small>Fuente: CA-2.17.</small>
:::

[Solución del ejercicio 1-8-48](./soluciones-1-8.md#ejercicio-1-8-48)

::: ejercicio 1-8-49 La lista sin sus primeros n
**(1)** Escribir `sin-los-primeros`, que devuelve la lista sin sus primeros `n` elementos, sin usar
`list-tail`. Si `n` es mayor que el largo de la lista, el resultado es la lista vacía.

<small>Fuente: CA-7.10.</small>
:::

[Solución del ejercicio 1-8-49](./soluciones-1-8.md#ejercicio-1-8-49)

## Dificultad (2)

::: ejercicio 1-8-27 ¿Cuadrado perfecto?
**(2)** Escribir `cuadrado-perfecto?` **sin inexactos**, sumando impares sucesivos, con un auxiliar
de dos parámetros: el siguiente impar y la suma hecha.

<small>Fuente: FRBA-G1-E12.</small>
:::

[Solución del ejercicio 1-8-27](./soluciones-1-8.md#ejercicio-1-8-27)

::: ejercicio 1-8-28 Cociente y resto por restas
**(2)** El ejercicio tiene tres partes.

- **A.** ¿Qué calcula `misterio`? Predecir cuatro llamadas y escribir una expresión de R5RS que dé
  el mismo valor que una de ellas.
:::

::: predecir 1-8-28
:::

::: ejercicio 1-8-28
- **B.** Escribir `cociente-y-resto`, que devuelve el par `(cociente . resto)` restando, sin
  `quotient`, `remainder` ni `modulo`.
- **C.** Extenderlo a enteros cualesquiera, con el criterio de `quotient` y `remainder`.

<small>Fuentes: FRBA08-G3-1.14, TLS-cociente, CA-ej-cociente-por-restas.</small>
:::

[Solución del ejercicio 1-8-28](./soluciones-1-8.md#ejercicio-1-8-28)

::: ejercicio 1-8-29 Cifras en otra base
**(2)** Para una base `b` al menos 2: cuántas cifras tiene un natural en esa base (A), la lista de
sus cifras (B) y el número que escribe una lista de cifras (C).

<small>Fuente: FRBA08-G3-1.18.</small>
:::

[Solución del ejercicio 1-8-29](./soluciones-1-8.md#ejercicio-1-8-29)

::: ejercicio 1-8-30 ¿Capicúa?
**(2)** Escribir `capicua?` para un natural, sin cadenas, con `quotient` y `remainder`. La
sugerencia es armar primero el número con las cifras al revés, `invertido`.

<small>Fuentes: UCO-P3-E3, FRBA08-G3-1.19.</small>
:::

[Solución del ejercicio 1-8-30](./soluciones-1-8.md#ejercicio-1-8-30)

::: ejercicio 1-8-31 La ficha que salta
**(2)** Una ficha parte de la casilla `i` y avanza `s` casillas en cada salto. Escribir
`ficha-que-salta`, que devuelve la primera casilla que es múltiplo de `m` (contando la de partida),
o `#f` si no la alcanza en `tope` saltos. Con un `let` con nombre.

<small>Fuente: FRBA08-G3-1.23.</small>
:::

[Solución del ejercicio 1-8-31](./soluciones-1-8.md#ejercicio-1-8-31)

::: ejercicio 1-8-32 La primera cifra y el resto
**(2)** Sin cadenas: escribir `primera-cifra` de un natural (A) y `sin-primera-cifra`, el número
que queda sin ella (B).

<small>Fuente: FRBA08-G3-1.24.</small>
:::

[Solución del ejercicio 1-8-32](./soluciones-1-8.md#ejercicio-1-8-32)

::: ejercicio 1-8-33 Paridad con sumas y restas
**(2)** Sin `even?`, `odd?`, `remainder`, `quotient` ni `modulo`: la paridad restando 2 cada vez
(A), con un acumulador dentro de un `letrec` (B), y extendida a enteros negativos (C).

<small>Fuentes: FRBA08-G3-1.13, 6090-HW2-3.</small>
:::

[Solución del ejercicio 1-8-33](./soluciones-1-8.md#ejercicio-1-8-33)

::: ejercicio 1-8-34 Raíz por bisección
**(2)** Escribir `raiz-por-biseccion`: se parte del intervalo entre 0 y el mayor de 1 y `x`, y se lo
divide a la mitad mientras mida la tolerancia o más, quedándose con la mitad que contiene a la
raíz. Se verifica con una tolerancia.

<small>Fuentes: TEC-EX-13, UCO-T4-EJ3.</small>
:::

[Solución del ejercicio 1-8-34](./soluciones-1-8.md#ejercicio-1-8-34)

::: ejercicio 1-8-35 Series con acumulador
**(2)** Con un `let` con nombre y acumuladores: la suma de los recíprocos de los cuadrados (A), la
serie de π/8 (B) y el seno por su serie, donde cada término sale del anterior (C).

<small>Fuentes: UCO-T4-EJ1, ST97-PS1.</small>
:::

[Solución del ejercicio 1-8-35](./soluciones-1-8.md#ejercicio-1-8-35)

::: ejercicio 1-8-36 De letrec a let con nombre
**(2)** `par-y-impar` usa un `letrec` con dos procedimientos que se llaman entre sí. ¿Se puede
escribir con un único `let` con nombre? Si se puede, escribir `par-y-impar-con-nombre`. La
respuesta razonada va en la solución.

<small>Fuente: TSPL-3.2.3.</small>
:::

[Solución del ejercicio 1-8-36](./soluciones-1-8.md#ejercicio-1-8-36)

::: ejercicio 1-8-37 Los de la paridad del primero
**(2)** Escribir `con-la-paridad-del-primero`, de uno o más enteros: la lista de los que tienen la
misma paridad que el primero, el primero incluido.

<small>Fuente: 61A-H4.3.</small>
:::

[Solución del ejercicio 1-8-37](./soluciones-1-8.md#ejercicio-1-8-37)

::: ejercicio 1-8-38 Expandir pares con apply
**(2)** Una lista de pares `(elemento . cantidad)` se expande en la lista que repite cada elemento
tantas veces como dice su cantidad. Escribir `expandir-lista`, con un auxiliar sobre la lista (A),
y `expandir`, que recibe los pares como argumentos separados y es recursivo con `apply` (B).

<small>Fuente: UA-P04-E4b.</small>
:::

[Solución del ejercicio 1-8-38](./soluciones-1-8.md#ejercicio-1-8-38)

::: ejercicio 1-8-39 Argumentos en orden creciente
**(2)** Escribir `creciente?`, sobre una lista (A), y `en-orden-creciente?`, que recibe al menos
dos números como argumentos separados (B). El orden es estricto.

<small>Fuente: UCO13-P4-E20.</small>
:::

[Solución del ejercicio 1-8-39](./soluciones-1-8.md#ejercicio-1-8-39)

::: ejercicio 1-8-40 La abreviatura c…r de una expresión
**(2)** Escribir `abreviatura`, que recibe como dato una expresión de `car` y `cdr` anidados
sobre una variable y devuelve el símbolo `c…r` equivalente, con `symbol->string` y
`string-append`.

<small>Fuente: UA06-C4-E3.</small>
:::

[Solución del ejercicio 1-8-40](./soluciones-1-8.md#ejercicio-1-8-40)

::: ejercicio 1-8-41 De let a lambda, como datos
**(2)** Escribir `let->lambda`, que transforma un `let` dado como dato en la aplicación de
`lambda` equivalente, con `map`. Es la versión automática del ejercicio 1-7-01.

<small>Fuente: UA06-C4-E5.</small>
:::

[Solución del ejercicio 1-8-41](./soluciones-1-8.md#ejercicio-1-8-41)

::: ejercicio 1-8-42 Los operandos en posición par
**(2)** Escribir `operandos-pares`, que recibe como dato una llamada y devuelve la llamada con el
operador y solo los operandos en posición par (el segundo, el cuarto…).

<small>Fuente: PY-sp22-hw07.prune-expr.</small>
:::

[Solución del ejercicio 1-8-42](./soluciones-1-8.md#ejercicio-1-8-42)

::: ejercicio 1-8-43 Torres de Hanoi
**(2)** Escribir `hanoi`, que devuelve la lista de los movimientos (cada uno, un par `(de . a)`)
para pasar `n` discos de una varilla a otra, con una tercera auxiliar. En lugar de imprimir cada
movimiento, se devuelve la lista.

<small>Fuente: UCO-T4-EJ1. Versión pura.</small>
:::

[Solución del ejercicio 1-8-43](./soluciones-1-8.md#ejercicio-1-8-43)

::: ejercicio 1-8-44 Los números de 1 a n
**(2)** Escribir `desde-hasta`, que devuelve la lista de los enteros desde un número hasta un tope
que no cambia en la llamada recursiva (A), y `numeros-hasta`, con ese auxiliar como definición
interna, donde el tope es el `n` libre (B).

<small>Fuente: COMP210-S03-Lab07.</small>
:::

[Solución del ejercicio 1-8-44](./soluciones-1-8.md#ejercicio-1-8-44)

::: ejercicio 1-8-45 El cuadrado desde la mitad
**(2)** Completar `cuadrado`, que calcula `n²` sin multiplicar `n` por `n`: si `n` es par, es 4 por el
cuadrado de `n/2`; si es impar, es el cuadrado de `n − 1` más `2n − 1`. Las pruebas comparan con
`(* n n)`.

<small>Fuente: CA-2.4.</small>
:::

[Solución del ejercicio 1-8-45](./soluciones-1-8.md#ejercicio-1-8-45)
