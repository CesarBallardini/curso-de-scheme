# Práctica de la sección 5.3

Ejercicios de la sección «[5.3 Secciones y currificación](./seccion-5-3.md)» del
[capítulo 5](./index.md). Los dos marcados con ★, «quienes-hacen, la búsqueda que se devuelve» y
«Ordenar listas por longitud», están en el texto de la sección. Los de esta página están ordenados
por dificultad, y son más de los que caben en la semana: si hay una hora, el recorrido sugerido es
**5-3-17**, **5-3-12** y **5-3-18**. El resto es práctica optativa, con solución y pruebas. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-5-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `seccion-izquierda`, `seccion-derecha`, `currificar`,
`aplicada-si`, `mezcla-segun` y `ordenada-por-mezcla-segun` son los de los ejemplos de la sección, y
`sort` es el de la biblioteca del curso, `(sort lista menor?)`. Los ejercicios que los usan los dan
ya escritos en el bloque.

## Dificultad (1)

::: predecir 5-3-03 Predecir fábricas
**(1)** El bloque trae dos fábricas: `escalada`, que recibe un factor y una función `f` y devuelve
la función que da el factor por `f(x)`, y `recta`, que recibe una pendiente `m` y una ordenada `b` y
devuelve la función $x \mapsto m\,x + b$. Con ellas define `cinco-veces-el-siguiente`, que es
`(escalada 5 sucesor)`, y `h`, que es `(recta 2 5)`.

- **A.** Predecir el valor de cada expresión. Si es un procedimiento, la respuesta es
  `procedimiento`; si da un error, `error`.
- **B.** Elegir cuántos argumentos espera cada procedimiento.
- **C.** Escribir dos firmas como listas citadas, y contar cuántas aplicaciones de procedimientos
  hace cada expresión: cada vez que un procedimiento se aplica a sus argumentos cuenta una, sean
  funciones del bloque, `lambda` (también las fabricadas) o primitivas como `+` y `*`. Las formas
  especiales, como `lambda` y `define`, no cuentan. La respuesta es el número.

<small>Fuentes: CA-5.18, CA-5.20, Q1-4, MITP-ps1-11.</small>
:::

[Solución del ejercicio 5-3-03](./soluciones-5-3.md#ejercicio-5-3-03)

::: ejercicio 5-3-04 Currificar, descurrificar y voltear
**(1)** El bloque trae `currificar`, del ejemplo [5-3-currificar](./seccion-5-3.md), que convierte
una función de dos argumentos en una que los recibe de a uno.

- **A.** Escribir `descurrificar`, la operación inversa: recibe una función currificada `g` y
  devuelve la función de dos argumentos que da lo mismo que `((g x) y)`.
  `((descurrificar (currificar -)) 10 3)` es 7. Escribir también su firma.
- **B.** Escribir `voltear`, que recibe una función `f` de dos argumentos y devuelve la que los
  recibe en el otro orden: `((voltear -) 1 10)` es 9, porque calcula `(- 10 1)`. Escribir su firma.
- **C.** Escribir `aplicada-de-a-uno`, que recibe una función currificada `g` y una lista de
  argumentos, y aplica `g` al primero, lo que da, al segundo, y así hasta agotar la lista:
  `(aplicada-de-a-uno (currificar +) '(2 3))` es 5. Con la lista vacía, el valor es `g`, sin
  aplicar.

<small>Fuentes: ML-6.37, ML-6.38, PRE-3.3c, ML-6.20, PY-sp22-hw07.curry-consume.</small>
:::

::: predecir 5-3-04 Currificar, descurrificar y voltear
- **D.** Predecir el valor de cada expresión con `currificar` y `cons`. Si es un procedimiento, la
  respuesta es `procedimiento`; si da un error, `error`.
- **E.** Escribir como listas citadas las firmas de `currificar`, `descurrificar` y `voltear`.
:::

[Solución del ejercicio 5-3-04](./soluciones-5-3.md#ejercicio-5-3-04)

::: predecir 5-3-05 Secciones
**(1)** El bloque trae `seccion-izquierda` y `seccion-derecha`, del ejemplo
[5-3-secciones](./seccion-5-3.md), `pertenece?`, de la sección 3.2, y una lista `numeros`.

- **A.** Escribir cada función pedida como una sección de un operador, sin `lambda`, y aplicarla a
  cada número de `numeros` con `map`.
- **B.** Predecir el valor de cada `map` con una sección.
- **C.** Elegir qué calcula cada sección. Algunas son las de la tabla del ejemplo; otras tienen el
  dato fijo del otro lado.

<small>Fuentes: FRBA-G2-E1..5, ML-6.33, ML-6.34, ML-6.35.</small>
:::

[Solución del ejercicio 5-3-05](./soluciones-5-3.md#ejercicio-5-3-05)

::: ejercicio 5-3-06 Fábricas de predicados
**(1)** Una oración es una lista de símbolos, como `(el mar y el sol)`. Cada función de este
ejercicio es una fábrica: recibe un dato y devuelve un procedimiento de un argumento. Por eso sus
nombres no llevan `?`, como `mayor-que` e `igual-a` del ejemplo
[5-3-fabricas](./seccion-5-3.md); los predicados que fabrican responden `#t` o `#f`.

- **A.** Escribir `detector-de`, que recibe una palabra y devuelve el predicado «la palabra que
  recibe es esa»: `((detector-de 'mar) 'mar)` es `#t`.
- **B.** Escribir `presente-en`, que recibe una oración y devuelve el predicado «la palabra que
  recibe está en esa oración»: `((presente-en '(el mar canta)) 'luna)` es `#f`.
- **C.** Escribir `todos-cumplen`, que recibe un predicado `p` y devuelve el predicado «todos los
  elementos de la lista que recibe cumplen `p`»: `((todos-cumplen even?) '(2 4 5))` es `#f`.
- **D.** Escribir `contador-de`, que recibe un predicado `p` y devuelve la función que da cuántos
  elementos de una lista cumplen `p`: `((contador-de (detector-de 'el)) '(el mar y el sol))` es 2.
- **E.** Escribir `filtro-de`, que recibe un predicado `p` y devuelve la función que, de una
  oración, deja las palabras que cumplen `p`, en su orden. El bloque trae `filtrar`, que presenta la
  sección 5.4, escrito con recursión: `((filtro-de (presente-en '(sol luna))) '(el sol y la luna))`
  es `(sol luna)`.

<small>Fuentes: 61A-L2.7, CS3-fa04-mt2-P4c, CA-7.49, UA06-C2-E4, CS3-sp01-f-P2c.</small>
:::

[Solución del ejercicio 5-3-06](./soluciones-5-3.md#ejercicio-5-3-06)

::: ejercicio 5-3-07 Fábricas de transformaciones
**(1)** Cuatro fábricas de funciones que transforman números y listas.

- **A.** Escribir `elevador-a`, que recibe un exponente `n` y devuelve la función que eleva un número
  a la `n`, con `expt`: `((elevador-a 3) 2)` es 8.
- **B.** Escribir `escalador`, que recibe un factor y devuelve la función que, de una lista de
  números, da la lista de cada uno multiplicado por el factor: `((escalador 5) '(1 2 3 4))` es
  `(5 10 15 20)`.
- **C.** Escribir `combinador-de-listas`, que recibe una operación de dos argumentos y devuelve la
  función que, de dos listas del mismo largo, da la lista de la operación aplicada a los elementos
  de la misma posición: `((combinador-de-listas +) '(1 2 3) '(2 4 6))` es `(3 6 9)`.
- **D.** Una lista de bits es una lista de ceros y unos. Definir con `combinador-de-listas`, en una
  línea cada una, `y-de-bits` (1 donde las dos listas tienen 1), `o-de-bits` (1 donde alguna tiene
  1) y `o-exclusivo-de-bits` (1 donde una sola tiene 1): `(y-de-bits '(1 1 0 0) '(1 0 1 0))` es
  `(1 0 0 0)`.

<small>Fuentes: CA-5.7, CA-7.46, CA-7.52, USM-T4-7.</small>
:::

[Solución del ejercicio 5-3-07](./soluciones-5-3.md#ejercicio-5-3-07)

::: ejercicio 5-3-08 Fábricas de selectores
**(1)** Dos fábricas de funciones que sacan partes de una lista. Las dos cuentan las posiciones de
distinta manera, como las funciones en las que se apoyan.

- **A.** Escribir `selector-de-posicion`, que recibe `n` y devuelve la función que, de una lista, da
  su elemento de la posición `n`, contando desde 0, como `list-ref`:
  `((selector-de-posicion 2) '(a b c d))` es `c`. La lista tiene más de `n` elementos.
- **B.** Escribir `cortador`, que recibe dos posiciones, `desde` y `hasta`, y devuelve la función
  que, de una lista, da sus elementos de la posición `desde` a la posición `hasta`, las dos
  incluidas, contando desde 1, como `tramo` del ejercicio 3-3-14: `((cortador 3 5) '(a b c d e f
  g))` es `(c d e)`. Si `desde` es mayor que `hasta`, la lista vacía; si `hasta` pasa el largo,
  hasta el final: `((cortador 2 9) '(a b c))` es `(b c)`. El bloque trae `primeros` y
  `sin-los-primeros`, de la sección 3.3.

<small>Fuentes: 61A-F1.P1, PY-sp21-ep07.get-slicer.</small>
:::

[Solución del ejercicio 5-3-08](./soluciones-5-3.md#ejercicio-5-3-08)

::: ejercicio 5-3-09 Versiones seguras
**(1)** `(car '())` y `(string-length 'hola)` dan error. Una versión segura de una función primero
pregunta si el argumento es del tipo que la función espera, y si no lo es devuelve `#f`, sin error.

- **A.** Escribir `imagen-si`, que recibe un predicado `p`, una función `f` de un argumento y un
  valor `x`, y devuelve `(f x)` si `x` cumple `p`, o `#f` si no lo cumple. `f` se aplica solo si `x`
  cumple `p`: `(imagen-si string? string-length "hola")` es 4, y `(imagen-si pair? car '())` es
  `#f`.
- **B.** Escribir `version-segura`, que recibe un predicado `p` y una función `f` de un argumento, y
  devuelve la versión segura de `f`: la función de un argumento que da lo mismo que `f` si el
  argumento cumple `p`, y `#f` si no lo cumple. `((version-segura pair? car) '(a b))` es `a`, y
  `((version-segura pair? car) 'a)` es `#f`.

<small>Fuentes: 61A-L3.4, 61A-L3.5, UA06-C2-E5.</small>
:::

[Solución del ejercicio 5-3-09](./soluciones-5-3.md#ejercicio-5-3-09)

::: ejercicio 5-3-10 Una fábrica de conversores
**(1)** El ejercicio 1-5-02 escribió cada conversor de unidades por separado: `fahrenheit`,
`celsius`, `kilometros`, `millas` y `pesos`. Todos multiplican por un factor, y algunos, además,
suman algo.

- **A.** Escribir `conversor`, que recibe un factor y un desplazamiento y devuelve la función que
  lleva $x$ a $\text{factor} \cdot x + \text{desplazamiento}$: `((conversor 2 1) 5)` es 11.
- **B.** Redefinir con `conversor`, en una línea cada uno, los conversores de 1-5-02: `fahrenheit`
  (de grados Celsius a Fahrenheit, $F = C \cdot \frac{9}{5} + 32$), `celsius` (la inversa),
  `kilometros` (de millas a kilómetros; una milla mide 1.609344 km) y `millas` (la inversa). Los
  factores y los desplazamientos de las temperaturas, con racionales exactos: así
  `(celsius (fahrenheit 37))` es exactamente 37.
- **C.** `pesos` recibe un monto en otra moneda y la cotización, en pesos por unidad de esa moneda.
  Redefinirla con `conversor`.

<small>Fuentes: CHI-EJ-1.17.</small>
:::

[Solución del ejercicio 5-3-10](./soluciones-5-3.md#ejercicio-5-3-10)

::: ejercicio 5-3-11 Ordenada según un comparador
**(1)** Como en el ejemplo [5-3-ordenar-con-comparador](./seccion-5-3.md), `menor?` es un orden
estricto, como `<` o `string<?`: `(menor? x y)` dice si `x` va antes que `y`. Dos elementos están
empatados si ninguno va antes que el otro, y una lista ordenada puede tenerlos juntos. Escribir:

- **A.** `ordenada-segun?`, que recibe `menor?` y una lista `l` y dice si `l` está ordenada según
  `menor?`: ningún elemento va antes que el que lo precede. `(ordenada-segun? < '(1 3 3 8))` es
  `#t`.
- **B.** `verificador-de-orden`, que recibe `menor?` y devuelve el predicado de un argumento «la
  lista está ordenada según `menor?`»: `((verificador-de-orden string<?) '("sol" "luna"))` es `#f`.
- **C.** `consecutivos-cumplen?`, que recibe una relación `rel` y una lista, y dice si cada par de
  vecinos `x`, `y` (con `x` justo antes que `y`) cumple `(rel x y)`:
  `(consecutivos-cumplen? (lambda (x y) (= y (+ x 1))) '(4 5 6))` es `#t`.
- **D.** `todos-entre?`, que recibe `menor?`, dos cotas `bajo` y `alto` y una lista, y dice si cada
  elemento está entre las cotas, las dos incluidas, según `menor?`: ninguno va antes que `bajo` ni
  después de `alto`. Con cadenas, `(todos-entre? string<? "c" "m" '("casa" "luz" "foca"))` es `#t`.

<small>Fuentes: 61A-MT1-1.P6a, 61A-MT1-1.P6b, HtDP2e-ej-292, CS3-sp94-f-P4, CS2500-S23-HW9-7,
DP-6.1-6.</small>
:::

[Solución del ejercicio 5-3-11](./soluciones-5-3.md#ejercicio-5-3-11)

## Dificultad (2)

::: ejercicio 5-3-12 Números que se verifican solos
**(2)** Los números de las tarjetas, los códigos de los libros y los de los productos del
supermercado se **verifican solos**: están armados para que un número bien escrito cumpla una
cuenta, y para que casi cualquier error al escribirlo (una cifra cambiada, dos cifras vecinas al
revés) deje de cumplirla. Casi todos esos sistemas usan la misma cuenta: con $d_i$ la cifra de la
posición $i$, contando desde la derecha y empezando en 1, el número es válido si

$$f(1, d_1) + f(2, d_2) + f(3, d_3) + \cdots \text{ es divisible por } m.$$

De un sistema a otro solo cambian la función $f$ y el divisor $m$. Un número se escribe como la
lista de sus cifras, en el orden en que se lee: 2026 es `(2 0 2 6)`, y su 6 está en la posición 1.

- **A.** Escribir `suma-de-cifras-divisible-por-17?`, que dice si la suma de las cifras de un número
  es divisible por 17. `(suma-de-cifras-divisible-por-17? '(9 8 0 9 8))` es `#t`.
- **B.** Escribir la fábrica `verificador`, que recibe $f$ (un procedimiento de dos argumentos, la
  posición y la cifra) y $m$, y devuelve el predicado que dice si una lista de cifras es válida para
  ellos. `((verificador (lambda (i d) d) 3) '(1 2 3))` es `#t`, porque 3 + 2 + 1 = 6.
- **C.** Un código de libro de diez cifras usa $f(i, d) = i \cdot d$ y $m = 11$. Definir
  `isbn-valido?` en una línea, con `verificador`. Cuando la cuenta pide un 10 en la última cifra,
  el código lleva una X: en la lista va un 10.

<small>Fuentes: CA-ej-numeros-autoverificables, CA-5.10, CA-5.11, FRSF-fos2023-verificador.</small>
:::

[Solución del ejercicio 5-3-12](./soluciones-5-3.md#ejercicio-5-3-12)

::: ejercicio 5-3-13 Códigos de productos, tarjetas y giros
**(2)** Con `verificador` del ejercicio 5-3-12, que el bloque trae escrito, definir tres
verificadores, cada uno en una línea. Las posiciones se cuentan desde la derecha y empiezan en 1.

- **A.** `codigo-de-barras-valido?`, para los códigos de barras de los productos: $m = 10$, y
  $f(i, d)$ es $d$ si $i$ es impar y $3d$ si $i$ es par.
- **B.** `tarjeta-valida?`, para los números de tarjeta: $m = 10$, y $f(i, d)$ es $d$ si $i$ es
  impar; si $i$ es par, es $2d$, y si $2d$ pasa de 9, se le resta 9.
- **C.** `giro-valido?`, para los números de los giros postales: $m = 9$, y $f(i, d)$ es $d$, salvo
  en la posición 1, donde es $-d$.

Todos los números del ejercicio son inventados.

<small>Fuentes: CA-5.12, CA-5.13, CA-5.14.</small>
:::

::: predecir 5-3-13 Códigos de productos, tarjetas y giros
Con los verificadores escritos arriba (se pueden probar en el bloque de código), responder las
preguntas. El bloque de las tablas trae `verificador`, la prueba del nueve `suma-divisible-por-9?`
y los números de cada pregunta, pero no los verificadores de A a C: en las filas para escribir, la
expresión puede ser el valor mismo o armarlo con `verificador`. Predecir el valor de cada expresión;
escribir una expresión con el valor pedido; elegir la respuesta de cada clasificación.
:::

[Solución del ejercicio 5-3-13](./soluciones-5-3.md#ejercicio-5-3-13)

::: ejercicio 5-3-14 Una fábrica de fábricas
**(2)** `multiplicador`, del ejemplo [5-3-fabricas](./seccion-5-3.md), y `elevador-a`, del
ejercicio 5-3-07, tienen la misma forma: reciben un número `k` y devuelven la función que opera su
argumento `x` con `k`.

```scheme sin-ejecutar
(define (multiplicador k)
  (lambda (x) (* k x)))

(define (elevador-a n)
  (lambda (x) (expt x n)))
```

- **A.** Escribir `fabricante`, que recibe una operación `op` de dos argumentos y devuelve una
  fábrica: la que recibe `k` y devuelve la función que lleva `x` a `(op x k)`. El `k` fijo va
  segundo, como el exponente de `expt`: `(((fabricante *) 3) 7)` es 21, y
  `(((fabricante expt) 3) 2)` es 8.
- **B.** Redefinir con `fabricante`, en una línea cada uno, `multiplicador`, `elevador-a`,
  `sumador` (del ejemplo 1-7-sumador: `(sumador n)` suma `n`), `restador` (`(restador k)` le resta
  `k` a su argumento: `((restador 1) 10)` es 9) y `antepuesto-a` (`(antepuesto-a l)` antepone su
  argumento a la lista `l`: `((antepuesto-a '(b c)) 'a)` es `(a b c)`).

<small>Fuentes: CA-5.21.</small>
:::

[Solución del ejercicio 5-3-14](./soluciones-5-3.md#ejercicio-5-3-14)

::: ejercicio 5-3-15 Reemplazadores, buscadores y escondedores
**(2)** Escribir cuatro fábricas. Las listas se comparan con `equal?`, y solo en el primer nivel:
los elementos de una sublista no se miran.

- **A.** `reemplazador`: recibe `viejo` y `nuevo` y devuelve la función que, dada una lista, la
  devuelve con cada elemento igual a `viejo` cambiado por `nuevo`.
  `((reemplazador 'a 'o) '(c a s a))` es `(c o s o)`.
- **B.** `buscador`: recibe `x` y devuelve la función que, dada una lista, da `x` si está en la
  lista, y `#f` si no. `((buscador 4) '(1 2 3 4 5))` es `4`.
- **C.** `escondedor`: recibe `x` y devuelve la función que, dada una lista, esconde cada aparición
  de `x` dentro de la lista `(escondido x)`, en una línea con `reemplazador`.
  `((escondedor 4) '(1 2 3 4 5))` es `(1 2 3 (escondido 4) 5)`. Lo escondido no se encuentra:
  `((buscador 4) ((escondedor 4) '(1 2 3 4 5)))` es `#f`.
- **D.** `buscador-en-tabla`: recibe una tabla (una lista de pares, sección 3.9) y devuelve la
  función que, dada una clave, da su valor en la tabla, o `#f` si no está. Sin recursión propia,
  con `busqueda-en-tabla` del ejercicio 5-2-23, que el bloque trae escrita.

<small>Fuentes: UA06-C2-E3, UA06-C2-E6.</small>
:::

[Solución del ejercicio 5-3-15](./soluciones-5-3.md#ejercicio-5-3-15)

::: predecir 5-3-16 Quitar, currificado
**(2)** `quitado-segun`, del ejercicio [5-1-10](./practica-5-1.md), recibe juntos la prueba, el
valor `x` y la lista. Currificarla es separar la prueba: `quitador` la recibe sola y devuelve la
función de `x` y de la lista. El bloque trae `quitado-segun` y `quitador` escrita con ella, la
versión más corta. Predecir el valor de cada expresión; si es un procedimiento, la respuesta es
`procedimiento`, y si da error, `error`.

<small>Fuentes: TLS-8.27-8.34.</small>
:::

::: ejercicio 5-3-16 Quitar, currificado
El bloque trae `igual-a` y `mayor-que`, del ejemplo [5-3-fabricas](./seccion-5-3.md), y `quitador`
con un hueco.

- **A.** Completar `quitador` sin llamar a `quitado-segun`: el hueco de la última cláusula tiene que
  quitar el elemento del resto de la lista, con la misma prueba. La prueba recibe primero el
  elemento de la lista y después `x`. `((quitador =) 5 '(6 2 5 3))` es `(6 2 3)`.
- **B.** Definir con `quitador`, en una línea cada una, tres funciones de `x` y de una lista:
  `quitado-numero`, que compara con `=`; `quitado-simbolo`, que compara con `eq?`, y `sin-primero`,
  que compara con `equal?`, como la de la sección 3.2.
- **C.** Escribir `quitado-primero-que`, que recibe un predicado de un argumento, `p`, y una lista,
  y devuelve la lista sin su primer elemento que cumple `p`. El predicado ya trae adentro el valor
  con el que compara: `(quitado-primero-que (igual-a 'pan) '(queso pan vino pan))` es
  `(queso vino pan)`.
:::

[Solución del ejercicio 5-3-16](./soluciones-5-3.md#ejercicio-5-3-16)

::: predecir 5-3-17 Secciones en lugar de lambda
**(2)** El ejercicio [5-2-05](./practica-5-2.md) escribió cada pedido con `map` y una `lambda`. El
bloque trae sus datos y sus funciones (`sin-primero`, `valor-de`), las dos secciones del ejemplo
[5-3-secciones](./seccion-5-3.md) y `doblador`, del ejemplo [5-3-fabricas](./seccion-5-3.md).

- **A.** Escribir de nuevo los pedidos, con `map` y una sección en lugar de la `lambda`, sin escribir
  ninguna `lambda`.
- **B.** Decir de cada `lambda` si se puede escribir como una sección de una función de dos
  argumentos, de qué lado, y si no se puede, por qué.

<small>Fuentes: ML-6.36.</small>
:::

[Solución del ejercicio 5-3-17](./soluciones-5-3.md#ejercicio-5-3-17)

::: ejercicio 5-3-18 Ordenar según un criterio
**(2)** El bloque trae `posicion`, del ejemplo 1-8-posicion; `sin-primero`, de la sección 3.2; la
lista `palos` de una baraja española; y la barrera de los artículos de un almacén,
`(articulo nombre costo precio)`. `menor?` es un orden estricto, como en el ejemplo
[5-3-ordenar-con-comparador](./seccion-5-3.md). Escribir:

- **A.** `insertado-en-orden-segun` y `ordenada-por-insercion-segun`: las funciones del ejemplo
  3-6-insercion con `menor?` como primer argumento, en el lugar de `<=`. Un elemento empatado con
  otros va delante de ellos, para que el ordenamiento sea estable:
  `(ordenada-por-insercion-segun > '(3 9 1))` es `(9 3 1)`.
- **B.** Una carta es un par `(valor . palo)`, con el valor de 1 a 12. `carta-menor?`: una carta va
  antes que otra si su palo está antes en `palos`, o si tienen el mismo palo y su valor es menor.
  `mano-ordenada`: una lista de cartas, ordenada con A.
- **C.** Del parcial de la cátedra, que las llama `valorExtremo` y `ordenGenerico`: `valor-extremo`,
  que recibe un `criterio` de dos argumentos y una lista no vacía, y devuelve el elemento `x` tal
  que `(criterio x y)` vale para cualquier otro `y`: `(valor-extremo > '(2 3 1 0 9 7))` es `9`. Y
  `ordenador-generico`, que recibe `criterio` y devuelve la función que ordena una lista sacando,
  una y otra vez, el valor extremo de lo que queda: `((ordenador-generico char<=?) '(#\h #\w #\p))`
  es `(#\h #\p #\w)`.
- **D.** `ordenador-por`, que recibe una `clave` (una función de un elemento) y un orden estricto
  `menor?` entre claves, y devuelve la función que ordena una lista por esa clave, con `sort`:
  `((ordenador-por string-length <) '("pera" "uva"))` es `("uva" "pera")`. Con ella,
  `inventario-por-ganancia`: los artículos, de la mayor ganancia (precio menos costo) a la menor.

<small>Fuentes: UA-P05-E2, FA02-P1-11, FA02-P1-12, FRSF-recup-2C2022-ej3, HtDP2e-ej-268,
HtDP2e-ej-286, CS3-sp92-f-P5c.</small>
:::

::: predecir 5-3-18 Las firmas de ordenar
**E.** Escribir cada firma como una lista citada, como en el ejercicio 5-1-17.

<small>Fuentes: HtDP2e-ej-254.</small>
:::

[Solución del ejercicio 5-3-18](./soluciones-5-3.md#ejercicio-5-3-18)

::: ejercicio 5-3-19 Fusión guiada por un predicado
**(2)** `menor?` es un orden estricto, como en el ejemplo
[5-3-ordenar-con-comparador](./seccion-5-3.md). Escribir:

- **A.** `union-ordenada-segun`, la unión de dos listas ordenadas según `menor?`, cada una sin
  elementos empatados: el resultado está ordenado y tampoco los tiene. Si un elemento de `a` y uno
  de `b` empatan, queda solo el de `a`. `(union-ordenada-segun > '(9 5 2) '(7 5 1))` es
  `(9 7 5 2 1)`.
- **B.** `fusion-segun`, que recibe un predicado `p` de dos argumentos, una función `f` de dos
  argumentos y dos listas del mismo largo, y las recorre a la par: por cada par `x`, `y` de la misma
  posición que cumple `(p x y)`, pone `(f x y)` en el resultado, en orden.
  `(fusion-segun < cons '(1 5 2) '(3 4 9))` es `((1 . 3) (2 . 9))`.
- **C.** Un mercado ideal alterna una oferta de venta y una de compra de acciones. Cada oferta,
  `(oferta precio acciones)`, tiene un precio y una cantidad de acciones; el bloque trae su barrera.
  Las ventas y las compras de un día son dos listas del mismo largo. Hay operación si quien compra
  paga al menos lo que pide quien vende, y entonces se opera al precio de venta, por la menor de las
  dos cantidades. Con `fusion-segun`, sin otra recursión: `hay-operacion?`, que recibe una venta y
  una compra; `precios-operados`, el precio de cada operación del día; `acciones-operadas`, las
  acciones de cada una; `total-de-acciones`; y `monto-operado`, la suma del precio por las acciones
  de cada operación.

<small>Fuentes: PY-sp23-proj04.P16, FT98-PS2-C9, FT98-PS2-C10, FT98-PS2-C11, FT98-PS2-C12.</small>
:::

[Solución del ejercicio 5-3-19](./soluciones-5-3.md#ejercicio-5-3-19)

::: ejercicio 5-3-20 Predicados que especifican una búsqueda
**(2)** Una prueba con `probar` compara el resultado de **una** llamada con un valor esperado. Una
**especificación** dice, en cambio, qué resultados son correctos para cualquier llamada, sin
calcularlos: es un predicado sobre el resultado. Las especificaciones de este ejercicio son fábricas:
reciben los datos de una llamada y devuelven el predicado que juzga su resultado. Ninguna llama a
`member` ni a `posicion`: describen la respuesta con `pertenece?` (sección 3.2), `primeros` y
`sin-los-primeros` (sección 3.3), `length` y `list-ref`. El bloque trae esas funciones, `posicion`
(sección 1.8) y `posiciones-al-azar`, que sortea posiciones con `aleatorio`, de la biblioteca del
curso.

- **A.** Escribir `especificacion-de-busqueda`, que recibe `x` y `l` y devuelve el predicado «`r` es
  una respuesta correcta de `(member x l)`»: si `x` no está en `l`, la única es `#f`; si está, el
  sufijo de `l` que empieza con su **primera** aparición.
  `((especificacion-de-busqueda 'c '(a b c d)) '(c d))` es `#t`.
- **B.** Escribir `especificacion-de-indice`, que recibe `x` y `l` y devuelve el predicado «`i` es
  una respuesta correcta de `(posicion x l)`»: `#f` si `x` no está; si está, la posición de su
  primera aparición, contando desde 0. `((especificacion-de-indice 'b '(a b c b)) 3)` es `#f`.
- **C.** Escribir `especificacion-de-posiciones`, que recibe `n`, `ancho` y `alto` y devuelve el
  predicado «la lista tiene exactamente `n` posiciones, y cada una es un par `(x . y)` de enteros con
  $0 \le x < \text{ancho}$ y $0 \le y < \text{alto}$». Comprobar con ella el resultado de
  `posiciones-al-azar`.
- **D.** Escribir `posiciones-malas`, que recibe lo mismo que `posiciones-al-azar` y devuelve una
  lista que cumple la especificación de **C** sin ser al azar. ¿Qué dice eso de la especificación?

<small>Fuentes: HtDP2e-ej-293, HtDP2e-ej-294, HtDP2e-ej-295.</small>
:::

[Solución del ejercicio 5-3-20](./soluciones-5-3.md#ejercicio-5-3-20)

::: ejercicio 5-3-21 Visitantes y comparadores currificados
**(2)** Un **visitante** de listas es un registro `(visitante si-vacia si-par)`, como los de la
sección 4.1, con dos funciones: `si-vacia`, sin argumentos, da el resultado para la lista vacía, y
`si-par` recibe el primer elemento y el resultado para el resto, y da el resultado para la lista
entera. El bloque trae su barrera, y la de los libros del ejercicio 5-1-29 con
`comparacion-de-anios`. Escribir:

- **A.** `lista-visitada`, el resultado de recorrer una lista `l` con un visitante `v`. Y
  `visitante-sin-negativos`, un visitante (no una función) con el que `lista-visitada` da la lista
  sin sus números negativos: `(lista-visitada visitante-sin-negativos '(3 -1 0 -7))` es `(3 0)`.
- **B.** `comparador-currificado`, que recibe una relación `rel` de dos argumentos y devuelve una
  función que recibe `y` y devuelve el predicado «`x` cumple `(rel x y)`»:
  `(((comparador-currificado <) 10) 5)` es `#t`.
- **C.** `visitante-filtro`, el visitante que conserva los elementos que cumplen un predicado `p`.
  Con él y con B, sin recursión propia, `filtrada-segun`: los `x` de `l` que cumplen `(rel x y)`.
  `(filtrada-segun < 5 '(3 8 1))` es `(3 1)`.
- **D.** El ejercicio 5-1-29 pasaba una comparación de tres resultados, `comparacion-de-anios`, que
  dice si un año va antes (`<`), coincide (`=`) o va después (`>`) del año de un libro. Escribir
  `orden-entre`, que da `<`, `=` o `>` según si `a` va antes que `b` para `menor?`, empatan o va
  después; y `comparacion-segun`, que recibe `menor?` y una `clave` y devuelve la función de un
  valor `k` y un registro que dice dónde va `k` respecto de la clave del registro.
  `(comparacion-segun < libro-anio)` tiene que dar lo mismo que `comparacion-de-anios`.

<small>Fuentes: COMP210-S03-HW8-3, CS017-F07-HW6.</small>
:::

[Solución del ejercicio 5-3-21](./soluciones-5-3.md#ejercicio-5-3-21)

::: ejercicio 5-3-22 Un cuento para completar
**(2)** En el juego de completar un cuento, alguien prepara un texto con huecos marcados según la
clase de palabra que falta, y los jugadores, sin leerlo, dicen palabras de cada clase. Una plantilla
es una lista de símbolos en la que algunos son marcas: `_sustantivo` y `_adjetivo`.

- **A.** Escribir `completador`, que recibe una plantilla y devuelve la función que recibe dos
  listas, la de los sustantivos y la de los adjetivos, y da el cuento: la plantilla con cada
  `_sustantivo` cambiado por el siguiente sustantivo y cada `_adjetivo` por el siguiente adjetivo,
  en orden. Cada lista trae exactamente tantas palabras como marcas de su clase tiene la plantilla.
  `((completador '(el _sustantivo _adjetivo come _sustantivo)) '(perro pan) '(flaco))` es
  `(el perro flaco come pan)`.
- **B.** Escribir `cuentos-completados`, con `completador` y `map`: la lista de los cuentos de una
  plantilla, uno por cada par de listas de sustantivos y de adjetivos (la primera de cada una con la
  primera de la otra, y así).

<small>Fuentes: 61A-MT1-3.P5.</small>
:::

[Solución del ejercicio 5-3-22](./soluciones-5-3.md#ejercicio-5-3-22)

::: ejercicio 5-3-23 Bisección currificada
**(2)** Si una función continua cambia de signo entre dos puntos, tiene un cero entre ellos. La
**bisección** lo busca partiendo el intervalo por la mitad una y otra vez, y quedándose cada vez con
la mitad donde la función sigue cambiando de signo.

- **A.** Escribir `biseccion`, que recibe una función $f$ y devuelve la función que recibe los
  extremos $a$ y $b$ de un intervalo y una cantidad $n$ de iteraciones:
  - si $f(a)$ y $f(b)$ tienen el mismo signo, y ninguno es 0, el intervalo no sirve, y devuelve `#f`;
  - si no, mira el punto medio $m$. Si $n$ es 0 o $f(m)$ es 0, devuelve $m$. Si no, sigue con la
    mitad donde $f$ cambia de signo (la de $a$, si $f(a)$ y $f(m)$ no tienen el mismo signo) y con
    $n - 1$ iteraciones.

  `((biseccion (lambda (x) (- x 1/3))) 0 1 3)` es `5/16`, y
  `((biseccion (lambda (x) (+ (* x x) 1))) -1 1 10)` es `#f`.
- **B.** Escribir `raiz-cuadrada-aproximada`: la raíz cuadrada de $x \geq 0$ como el cero de
  $y^2 - x$ entre `0.0` y el mayor de 1 y $x$, con $n$ iteraciones de `biseccion`. Con los extremos
  inexactos, el resultado es inexacto: `(raiz-cuadrada-aproximada 2 40)` da 1.41421356237…, con un
  error menor que $10^{-9}$.

<small>Fuentes: USM-T4-1.</small>
:::

[Solución del ejercicio 5-3-23](./soluciones-5-3.md#ejercicio-5-3-23)

::: ejercicio 5-3-24 Estrategias del dilema del prisionero
**(2)** El dilema del prisionero se juega de a dos, en rondas. En cada ronda, los dos jugadores
eligen a la vez una jugada, `coopera` o `traiciona`, y ganan los puntos de la tabla de pagos: si los
dos cooperan, 3 cada uno; si los dos traicionan, 1 cada uno; si uno traiciona y el otro coopera, el
que traiciona gana 5 y el otro 0. Traicionar conviene en cada ronda, pero si los dos lo hacen
siempre, ganan menos que si cooperan.

La **historia** de un jugador es la lista de sus jugadas, la más reciente primero, como en el
ejercicio [3-2-18](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-2.md): cada
ronda se agrega adelante, con `cons`. Una **estrategia** es una función de dos argumentos, la
historia propia y la del rival, que devuelve la jugada de la ronda siguiente; su firma,
`(lista-de simbolo) (lista-de simbolo) -> simbolo`, se abrevia `estrategia`. El bloque trae
`tabla-de-pagos`, una tabla de la sección 3.9 cuya clave son las dos jugadas, `puntos-de`, que da
los puntos de quien juega la primera, y tres estrategias: `cooperadora`, que siempre coopera;
`traidora`, que siempre traiciona, y `ojo-por-ojo`, que empieza cooperando y después repite la
última jugada del rival.

- **A.** Escribir la fábrica `ojo-por-n-ojos`, que recibe un natural positivo `n` y devuelve la
  estrategia que traiciona si el rival traicionó en **cada una** de sus últimas `n` jugadas, y si no
  coopera (también mientras el rival no jugó `n` rondas).
  `((ojo-por-n-ojos 2) '(coopera coopera) '(traiciona traiciona))` es `traiciona`.
- **B.** Escribir `rotativa`, que recibe una estrategia `primera`, un natural positivo `n`, una
  estrategia `segunda` y un natural positivo `m`, y devuelve la estrategia que juega como `primera`
  durante `n` rondas, como `segunda` durante las `m` siguientes, y vuelve a empezar. Cuántas rondas
  se jugaron lo dice el largo de la historia. Con `(rotativa cooperadora 2 traidora 1)`, las rondas
  son coopera, coopera, traiciona, coopera, coopera, traiciona…

<small>Fuentes: P2-5, MITP-ps4prs-3, P2-6.</small>
:::

[Solución del ejercicio 5-3-24](./soluciones-5-3.md#ejercicio-5-3-24)

::: ejercicio 5-3-25 Estrategias amables
**(2)** El juego, las historias y las estrategias son los del ejercicio 5-3-24; el bloque trae
`cooperadora`, `traidora` y `ojo-por-ojo`. Una estrategia que juega al azar necesita una semilla,
como las de la sección 5.1 que usan `aleatorio`: una **estrategia con semilla** recibe las dos
historias y una semilla, y devuelve un par con la jugada y la semilla para la ronda siguiente,
`(jugada . semilla-nueva)`. Su firma,
`(lista-de simbolo) (lista-de simbolo) entero -> (par-de simbolo entero)`, se abrevia
`estrategia-con-semilla`.

- **A.** Escribir `con-semilla`, que recibe una estrategia y devuelve la estrategia con semilla que
  juega lo mismo y devuelve la semilla sin cambios. `((con-semilla traidora) '() '() 7)` es
  `(traiciona . 7)`.
- **B.** Escribir `amable`, que recibe una estrategia y una probabilidad `p`, un racional entre 0 y
  1, y devuelve la estrategia con semilla que juega como la estrategia, salvo que, cuando esta
  traiciona, coopera con probabilidad `p`. Para que el resultado sea uno solo: si la estrategia
  coopera, el resultado es `(coopera . semilla)`, sin sortear; si traiciona, se sortea una vez,
  `(aleatorio semilla 1000)`, que da `(k . semilla-nueva)`, y el resultado es
  `(coopera . semilla-nueva)` si $k < 1000\,p$, o `(traiciona . semilla-nueva)` si no.
  `((amable traidora 1/3) '() '() 13)` es `(coopera . 235298)`.
- **C.** Definir `traidora-amable` y `ojo-por-ojo-amable`: `traidora` y `ojo-por-ojo`, que cuando
  traicionan cooperan con probabilidad 1/10.
- **D.** Escribir `cantidad-de-cooperaciones`, que recibe una estrategia con semilla, las dos
  historias, una semilla y un natural `k`, y cuenta cuántas de `k` jugadas seguidas de la
  estrategia, con las mismas historias, son cooperaciones; cada jugada usa la semilla que dejó la
  anterior. Con `(amable traidora 1/3)`, la semilla 2026 y 300 jugadas, son 100.

<small>Fuentes: P2-8, MITP-ps4prs-5.</small>
:::

[Solución del ejercicio 5-3-25](./soluciones-5-3.md#ejercicio-5-3-25)

## Dificultad (3)

::: ejercicio 5-3-26 Quicksort y una plantilla de ordenamiento
**(3)** Este ejercicio se hace **después de la sección 5.4**, porque usa `filtrar`, que el bloque
trae escrito con recursión, como en esa sección. Trae también `mezcla-segun`, `primeros` y
`sin-los-primeros`, del ejemplo [5-3-ordenar-con-comparador](./seccion-5-3.md), e
`insertado-en-orden-segun`, del ejercicio 5-3-18. `menor?` es un orden estricto. Escribir:

- **A.** `ordenada-rapida-segun`, el ordenamiento rápido del ejemplo 3-10-rapido con `menor?` como
  argumento, en una sola función y con una sola comparación: el primero es el pivote; los del resto
  que van antes que él, ordenados, van delante, y los que no van antes, ordenados, detrás.
  `(ordenada-rapida-segun > '(5 2 8 1))` es `(8 5 2 1)`.
- **B.** `ordenador-por-partes`, la plantilla de todo ordenamiento que parte la lista, ordena las
  partes y las une. Recibe dos funciones: `partida`, que da un par `(parte1 . parte2)` con los
  elementos de una lista de dos o más, las dos partes más cortas que la lista; y `unidas`, que junta
  dos listas ordenadas en una ordenada. Las dos reciben `menor?` primero. `ordenador-por-partes`
  devuelve la función de `menor?` y una lista que la ordena; una lista de cero o un elemento ya está
  ordenada.
- **C.** Con B y sin otra recursión: `partida-primero-y-resto`, `unidas-insertando` (que inserta el
  único elemento de la primera lista en la segunda), `partida-en-mitades` (la primera mitad tiene la
  mitad de los elementos, redondeada hacia abajo: `(partida-en-mitades < '(1 2 3 4 5))` es
  `((1 2) 3 4 5)`) y `unidas-mezclando`. Y con ellas, como valores, `ordenada-por-insercion-segun` y
  `ordenada-por-mezcla-segun`, que se aplican a listas de cadenas con `string<?`, con `string-ci<?`
  o con un comparador por largo.

<small>Fuentes: HtDP2e-ej-430, COMP210-S03-HW7-2.</small>
:::

[Solución del ejercicio 5-3-26](./soluciones-5-3.md#ejercicio-5-3-26)

::: predecir 5-3-27 map aplicado a map
**(3)** `map` es una función como cualquier otra: también se le puede pasar a `map`. El bloque trae
`sucesor`, `doble`, `cuadrado`, `currificar`, del ejemplo [5-3-currificar](./seccion-5-3.md), y dos
listas, `intervalo` y `listas`.

- **A.** Predecir el valor de cada expresión. Si es un procedimiento, la respuesta es
  `procedimiento`; si da un error, `error`.
- **B.** Escribir como listas citadas las firmas de `map` con una lista, de `(currificar map)` y de
  `map map`; después, dos tablas de valores de funciones, una con `(currificar map)` y otra con
  `map map`, y una expresión que duplica los números de cada lista de `listas` sin escribir ninguna
  `lambda`.

<small>Fuentes: ML-6.19.</small>
:::

[Solución del ejercicio 5-3-27](./soluciones-5-3.md#ejercicio-5-3-27)

::: ejercicio 5-3-28 Currificar con n argumentos
**(3)** `currificar`, del ejemplo [5-3-currificar](./seccion-5-3.md), sirve para funciones de dos
argumentos. Este ejercicio la generaliza a funciones de cualquier cantidad, con `apply` (sección 1.5).

- **A.** Escribir `currificado-n`, que recibe una función `f` y un natural `n`, y devuelve la función
  que recibe los `n` argumentos de `f` de a uno, en `n` llamadas; después de la última, aplica `f` a
  todos, en el orden en que llegaron: `((((currificado-n list 3) 'a) 'b) 'c)` es `(a b c)`. Con
  `n` igual a 0 no hay nada que esperar: el valor es el de `(f)`. Se sugiere un auxiliar que reciba
  los argumentos ya recibidos y cuántos faltan.
- **B.** Una sección fija uno de los dos argumentos de una función. Escribir `parcialmente-aplicada`,
  que fija varios, de una función con cualquier cantidad de argumentos: recibe `f`, una lista de
  posiciones (contando desde 0, en orden creciente) y una lista con un valor para cada posición, y
  devuelve la función que recibe los argumentos que faltan, en orden, y aplica `f` con cada valor en
  su posición y los recibidos en las demás:
  `((parcialmente-aplicada list '(1 3) '(b d)) 'a 'c 'e)` es `(a b c d e)`. La función que devuelve
  recibe una cantidad variable de argumentos, como `(lambda libres …)` en la sección 1.5.

<small>Fuentes: PY-fa21-final.Q4b, PY-sp21-ep09.k-curry.</small>
:::

[Solución del ejercicio 5-3-28](./soluciones-5-3.md#ejercicio-5-3-28)
