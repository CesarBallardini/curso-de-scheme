# Práctica de la sección 1.5

Ejercicios de la sección «[1.5 Procedimientos](./seccion-1-5.md)» del [capítulo 1](./index.md). Los cuatro primeros,
marcados con ★, son el recorrido mínimo de la sección; los treinta y dos siguientes sirven para
practicar más. La dificultad va de (1), que se resuelve con lo que presenta la sección, a (3), que
pide elaboración propia; los de esta página son de dificultad (1) y (2). Las soluciones, explicadas
paso a paso, están en la [página de soluciones](./soluciones-1-5.md).

Cómo se resuelve un ejercicio, y cómo se escribe la respuesta de uno de «predecir el valor», se
explica en la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). Si el valor es un
procedimiento, la respuesta es `procedimiento`; si la expresión da un error, `error`; y si su
evaluación no termina nunca, `no-termina`.

Casi todos los ejercicios piden escribir un procedimiento. El bloque trae su primera línea, con el
nombre y los parámetros, y `...` en lugar del cuerpo. Conviene probarlo con **Ejecutar** antes de
verificarlo: agregar al final del bloque dos o tres llamadas con datos cuyo resultado se conozca, y
comparar. Las llamadas agregadas no cambian lo que comprueba **Verificar**, siempre que no den
un error.

Algunos ejercicios piden escribir algo de una manera determinada: sin usar `list` ni `cadr`, con un
`lambda` explícito, con constantes en lugar de números. **Verificar** compara valores, y no puede
ver cómo se escribió el código: la restricción es parte del ejercicio, y la controla quien lo
resuelve.

## ★ Imprescindibles

::: ejercicio 1-5-01 Área del círculo
★ **(1)** Escribir el procedimiento `area-circulo`, que recibe el radio de un círculo y devuelve su
área. El bloque trae ligado el nombre `pi` a una aproximación de π, para usarlo en el cuerpo.

<small>Fuentes: C311-a0-3, C311-a0-2, C311-a0.</small>
:::

[Solución del ejercicio 1-5-01](./soluciones-1-5.md#ejercicio-1-5-01)

::: ejercicio 1-5-02 Conversores
★ **(1)** Escribir cinco procedimientos de conversión: `fahrenheit` y su inversa `celsius`, para
temperaturas; `kilometros` y su inversa `millas`, para distancias; y `pesos`, que convierte un monto
en otra moneda según la cotización. Las pruebas comprueban también que cada inversa deshace a la
otra. Por último, `temperatura-almibar`, que corrige la temperatura de una receta según la altura y
redondea el resultado con `round`.

<small>Fuentes: CHI-EJ-1.14..1.16, FRBA-G1-E6/E7, UCO-P1-E8, UA-S-5, CA-1.4.</small>
:::

[Solución del ejercicio 1-5-02](./soluciones-1-5.md#ejercicio-1-5-02)

::: ejercicio 1-5-03 Distancia entre dos puntos
★ **(1)** El ejercicio tiene dos partes.

- **A.** Un punto del plano se representa con un par `(x . y)`. Escribir `distancia`, que recibe
  dos puntos y devuelve la distancia entre ellos.
- **B.** Ahora un punto se arma con `punto` y se lee con `punto-x` y `punto-y`, que el bloque
  define. Escribir `distancia-abstracta`, que hace lo mismo usando solo esos dos selectores.

<small>Fuentes: UA-P01-E6a, HtDP2e-ej-11, PRE-5.1, CA-6.26.</small>
:::

[Solución del ejercicio 1-5-03](./soluciones-1-5.md#ejercicio-1-5-03)

::: ejercicio 1-5-04 lista y segundo, con lo visto
★ **(1)** Sin usar `list`, `cadr` ni `cddr`, escribir tres procedimientos que hacen lo mismo que esas
primitivas: `lista`, que recibe cualquier cantidad de argumentos y devuelve la lista de todos;
`segundo`, que devuelve el segundo elemento de una lista; y `sin-los-dos-primeros`, que devuelve la
lista sin sus dos primeros elementos.

<small>Fuentes: TSPL-2.5.2, TSPL-2.6-ej2.</small>
:::

[Solución del ejercicio 1-5-04](./soluciones-1-5.md#ejercicio-1-5-04)

## Dificultad (1)

::: predecir 1-5-05 Evaluar lambdas
**(1)** El ejercicio tiene tres partes; las dos primeras son de predecir.

- **A.** Predecir el valor de diez aplicaciones de `lambda`, algunas sin argumentos, una con un
  argumento de menos, y una cuyo operador es a su vez una aplicación.
- **B.** Con un procedimiento `triple` y una constante `cuatro`, predecir el valor de cuatro
  expresiones; en una, `cuatro` es también el nombre de un parámetro.

Cada valor se escribe como lo escribe el intérprete: `12`, `n`, `(segundo primero)`. Si el valor es
un procedimiento, se escribe `procedimiento`; si la expresión da un error, `error`.

<small>Fuentes: 6090-HW2-1, 6037-rec1a.</small>
:::

::: ejercicio 1-5-05 Evaluar lambdas, parte C
**C.** Reescribir una definición hecha con el `define` corto como un `define` de un `lambda`
explícito.
:::

[Solución del ejercicio 1-5-05](./soluciones-1-5.md#ejercicio-1-5-05)

::: predecir 1-5-06 Aplicaciones con parámetros variables
**(1)** El ejercicio tiene dos partes.

- **A.** Predecir el valor de diez aplicaciones de procedimientos cuya lista de parámetros es una
  lista propia, un solo símbolo o una lista con punto. Cada valor se escribe como lo escribe el
  intérprete: `sol`, `(sol luna)`, `()`; si la expresión da un error, `error`.
- **B.** Elegir en el menú la primitiva que se comporta igual que `(lambda x x)`, y reescribir con
  una lista de parámetros con punto un procedimiento que usa `car` y `cdr` sobre la lista de sus
  argumentos (el código, más abajo).

<small>Fuentes: TSPL-2.5.1, CA-10.14, CA-10.19.</small>
:::

::: ejercicio 1-5-06 Aplicaciones con parámetros variables, parte B
**B.** Reescribir `primero-y-resto` con una lista de parámetros con punto, sin `car` ni `cdr`.
:::

[Solución del ejercicio 1-5-06](./soluciones-1-5.md#ejercicio-1-5-06)

::: predecir 1-5-07 Valor y tipo de expresiones
**(1)** Para cada una de trece expresiones, elegir el tipo de su valor en la primera tabla, y
escribir el valor en la segunda, como lo escribe el intérprete: `15`, `x`, `(1 2)`. Si el valor es un
procedimiento, se escribe `procedimiento`; si la expresión da un error, `error`.

<small>Fuente: 6090-Q1-16.</small>
:::

[Solución del ejercicio 1-5-07](./soluciones-1-5.md#ejercicio-1-5-07)

::: ejercicio 1-5-08 Primeras definiciones
**(1)** Escribir `cubo` con un `lambda` explícito, `area-rectangulo` con el `define` corto,
`suma-de-dos`, que suma dos números, con la forma que se prefiera, `con-iva`, el precio con el IVA
del ejemplo de `lambda`, con un `lambda` explícito, y `promedio-de-dos`. Después, escribir cada uno
con la otra forma, y comprobar que pasan las mismas pruebas.

<small>Fuentes: ST98-PS1-T2, FRBA-G1-E3/E4, PRE-1.5a, CA-1.2, CA-1.14.</small>
:::

[Solución del ejercicio 1-5-08](./soluciones-1-5.md#ejercicio-1-5-08)

::: ejercicio 1-5-09 Llamadas que dan un valor dado
**(1)** El ejercicio tiene tres partes.

- **A.** Con el procedimiento `diferencia-doble`, que recibe `a` y `b` y devuelve 2·a − b, elegir
  los argumentos de cinco llamadas para que valgan lo pedido: 2, con distintas condiciones sobre los
  argumentos, y 0. Cada respuesta es la lista de los dos argumentos, que las pruebas pasan con
  `apply`.
- **B.** Con el procedimiento `rotulo`, escribir citada una llamada que no dé error, y el valor que
  da.
- **C.** Con el procedimiento `cinco-o-producto`, que tiene un `if`, elegir dos enteros para que
  valga 24 y dos para que valga 5.

<small>Fuentes: ST98-PS2-T2, CS3-fa92-mt1-P2, CA-1.12.</small>
:::

::: predecir 1-5-09 Llamadas que dan un valor dado, pregunta 9
La última pregunta de la parte C: ¿hay dos enteros que hagan valer 15 a `cinco-o-producto`? Elegir
la respuesta en el menú.
:::

[Solución del ejercicio 1-5-09](./soluciones-1-5.md#ejercicio-1-5-09)

::: ejercicio 1-5-10 Errores de aridad y de tipo
**(1)** El ejercicio tiene dos partes.

- **A.** Elegir los argumentos de tres aplicaciones para que den un error de cantidad de argumentos.
- **B.** Predecir el valor de nueve expresiones, en la tabla que sigue.

<small>Fuentes: CS3-fa05-mt1-P1.6, CS2500-S23-Lab1-11.</small>
:::

::: predecir 1-5-10 Errores de aridad y de tipo, parte B
**B.** Predecir el valor de nueve expresiones, varias con argumentos del tipo equivocado: el valor
como lo escribe el intérprete, o `error`. Para cada una que da error, ejecutarla después en un
bloque aparte y leer el mensaje: ¿qué procedimiento informa el error, y cuál es?
:::

[Solución del ejercicio 1-5-10](./soluciones-1-5.md#ejercicio-1-5-10)

::: predecir 1-5-11 ¿Da error la definición?
**(1)** Una sesión define procedimientos que usan otros todavía no definidos, y los aplica antes y
después de definirlos. Para cada una de sus diez formas, decidir si el intérprete la acepta, qué
valor da o si responde con un error. Un `define` que el intérprete acepta no escribe ningún valor:
se responde `nada`. Un procedimiento se responde `procedimiento`, y un error, `error`.

<small>Fuente: CS3-fa00-f-P1h.</small>
:::

[Solución del ejercicio 1-5-11](./soluciones-1-5.md#ejercicio-1-5-11)

::: ejercicio 1-5-12 Un polinomio como función
**(1)** Escribir como procedimientos de un argumento los polinomios p(x) = 3x⁴ − 2x³ + x − 7 y
q(x) = 2x³ + 5x² − x + 4.

<small>Fuentes: 6037-P0-1, CS2500-S23-HW1-2.</small>
:::

[Solución del ejercicio 1-5-12](./soluciones-1-5.md#ejercicio-1-5-12)

::: ejercicio 1-5-13 Volumen y superficie de un cubo
**(1)** Escribir `volumen-cubo` y `superficie-cubo`, que reciben el lado de un cubo.

<small>Fuente: HtDP2e-ej-12.</small>
:::

[Solución del ejercicio 1-5-13](./soluciones-1-5.md#ejercicio-1-5-13)

::: ejercicio 1-5-14 Primer y último carácter
**(1)** Escribir `primer-caracter` y `ultimo-caracter`, que reciben una cadena no vacía y devuelven,
respectivamente, su primer y su último carácter.

<small>Fuentes: HtDP2e-ej-13, HtDP2e-ej-14.</small>
:::

[Solución del ejercicio 1-5-14](./soluciones-1-5.md#ejercicio-1-5-14)

::: ejercicio 1-5-15 Dos cadenas unidas por un guion bajo
**(1)** Escribir una expresión que una dos cadenas con un guion bajo entre ellas. Después, convertirla
en el procedimiento `unidas-por-guion`, que recibe las dos cadenas.

<small>Fuentes: HtDP2e-ej-18, HtDP2e-ej-2.</small>
:::

[Solución del ejercicio 1-5-15](./soluciones-1-5.md#ejercicio-1-5-15)

::: ejercicio 1-5-16 Un guion bajo en la posición i
**(1)** Escribir una expresión que inserte un guion bajo en la posición `i` de una cadena. Después,
convertirla en el procedimiento `con-guion-en`. ¿Qué posiciones admite la cadena vacía?

<small>Fuentes: HtDP2e-ej-19, HtDP2e-ej-3.</small>
:::

[Solución del ejercicio 1-5-16](./soluciones-1-5.md#ejercicio-1-5-16)

::: ejercicio 1-5-17 Sin el carácter de la posición i
**(1)** Escribir una expresión que quite de una cadena el carácter de la posición `i`. Después,
convertirla en el procedimiento `sin-caracter`. ¿Qué valores de `i` son válidos?

<small>Fuentes: HtDP2e-ej-20, HtDP2e-ej-4.</small>
:::

[Solución del ejercicio 1-5-17](./soluciones-1-5.md#ejercicio-1-5-17)

::: ejercicio 1-5-18 La ganancia del cine, con constantes
**(1)** El bloque trae el programa que calcula la ganancia de un cine según el precio de la entrada,
con los números escritos dentro de cada procedimiento. Completar seis constantes con nombre y
reescribir los procedimientos para que las usen, sin cambiar lo que calculan.

<small>Fuente: HtDP2e-ej-27.</small>
:::

[Solución del ejercicio 1-5-18](./soluciones-1-5.md#ejercicio-1-5-18)

::: ejercicio 1-5-19 Una carta como cadena
**(1)** Con tres procedimientos que arman las partes de una carta, escribir `carta`, que devuelve la
carta entera como una cadena. Después, definir tres constantes de cadena y la carta que se arma con
ellas.

<small>Fuentes: HtDP2e-ej-31, CS2500-S23-Lab1-9.</small>
:::

[Solución del ejercicio 1-5-19](./soluciones-1-5.md#ejercicio-1-5-19)

::: ejercicio 1-5-20 El cuadrado de una suma
**(1)** Escribir `cuadrado-de-suma`, que recibe dos números y devuelve el cuadrado de su suma.

<small>Fuente: CS2500-S23-Lab1-5.</small>
:::

[Solución del ejercicio 1-5-20](./soluciones-1-5.md#ejercicio-1-5-20)

::: ejercicio 1-5-21 La deuda y la pizza
**(1)** Escribir tres procedimientos sobre una pizza: `deuda`, lo que paga quien comió algunas
porciones; `area-pizza`, el área según el diámetro; y `precio-por-cm2`. Antes de verificar, probar
cada uno con dos llamadas propias cuyo resultado se haya calculado a mano.

<small>Fuente: COMP210-S03-HW1-3.</small>
:::

[Solución del ejercicio 1-5-21](./soluciones-1-5.md#ejercicio-1-5-21)

::: ejercicio 1-5-22 Ángulos de un polígono y suma de 1 a n
**(1)** Escribir, con fórmulas y sin recursión, `suma-de-angulos`, la suma de los ángulos interiores
de un polígono convexo de n lados, y `suma-hasta`, la suma de los enteros de 0 a n, como entero
exacto.

<small>Fuente: CS017-F18-HW2-3.</small>
:::

[Solución del ejercicio 1-5-22](./soluciones-1-5.md#ejercicio-1-5-22)

::: ejercicio 1-5-23 Posición en función del tiempo
**(1)** Escribir cinco procedimientos de física: las dos componentes de la velocidad inicial de un
proyectil, su altura y su distancia recorrida a los t segundos, y la posición de una partícula con
aceleración constante.

<small>Fuentes: C211-24-ps3a, P1-1.</small>
:::

[Solución del ejercicio 1-5-23](./soluciones-1-5.md#ejercicio-1-5-23)

::: ejercicio 1-5-24 Área y perímetro en una lista
**(1)** Escribir `medidas-circulo`, que recibe el radio, y `medidas-rectangulo`, que recibe una lista
con los dos lados. Cada uno devuelve una lista de dos números: el área y el perímetro.

<small>Fuentes: C311-a0-4, C311-a0-5.</small>
:::

[Solución del ejercicio 1-5-24](./soluciones-1-5.md#ejercicio-1-5-24)

::: ejercicio 1-5-25 Proyecciones de una terna
**(1)** Una terna es una lista de tres elementos. Escribir `primera`, `segunda` y `tercera`, que
devuelven el elemento de cada posición.

<small>Fuente: FRBA-G3-E1.</small>
:::

[Solución del ejercicio 1-5-25](./soluciones-1-5.md#ejercicio-1-5-25)

::: ejercicio 1-5-26 Un par incrementado
**(1)** Escribir `par-incrementado`, que recibe un par de números y devuelve el par con cada componente
aumentada en 1.

<small>Fuente: PRE-2.1.</small>
:::

[Solución del ejercicio 1-5-26](./soluciones-1-5.md#ejercicio-1-5-26)

::: ejercicio 1-5-27 Tres distancias
**(1)** Con los puntos como pares, como en el ejercicio 1-5-03, escribir tres distancias entre dos
puntos: la euclídea, la de Manhattan y la de Chebyshev.

<small>Fuente: UCO-P1-E11.</small>
:::

[Solución del ejercicio 1-5-27](./soluciones-1-5.md#ejercicio-1-5-27)

::: ejercicio 1-5-28 Variables calculadas
**(1)** Completar once definiciones de constantes calculadas a partir de otras: la amplitud y la
media de dos temperaturas, y los totales y los porcentajes de una elección. Cada una es una
expresión que usa los nombres ya definidos.

<small>Fuente: UCO-P1-E4.</small>
:::

[Solución del ejercicio 1-5-28](./soluciones-1-5.md#ejercicio-1-5-28)

::: ejercicio 1-5-29 Mínimo común múltiplo
**(1)** Escribir `mcm`, el mínimo común múltiplo de dos enteros positivos, usando la primitiva `gcd`.

<small>Fuente: FRBA-G1-E9.</small>
:::

[Solución del ejercicio 1-5-29](./soluciones-1-5.md#ejercicio-1-5-29)

::: ejercicio 1-5-30 Cuatro bits a decimal
**(1)** Escribir `valor-binario`, que recibe cuatro bits sueltos, del más significativo al menos
significativo, y devuelve el número que representan.

<small>Fuente: UA-P02-E1a.</small>
:::

[Solución del ejercicio 1-5-30](./soluciones-1-5.md#ejercicio-1-5-30)

::: ejercicio 1-5-31 Jerigonza
**(1)** Escribir `en-jerigonza`, que traduce una palabra a un lenguaje de juego, una jerigonza al
modo del *pig latin* inglés: la primera letra pasa al final y se agrega «ay».

<small>Fuente: CS2500-S23-Lab2-3.</small>
:::

[Solución del ejercicio 1-5-31](./soluciones-1-5.md#ejercicio-1-5-31)

::: ejercicio 1-5-32 Días a minutos e hipotenusa
**(1)** Escribir tres procedimientos cortos: `raiz-mayor`, la mayor de las raíces de una ecuación
de segundo grado a·x² + b·x + c = 0 con a > 0; `minutos`, los minutos de una cantidad de días; e
`hipotenusa`.

<small>Fuente: 6090-HW2-2.</small>
:::

[Solución del ejercicio 1-5-32](./soluciones-1-5.md#ejercicio-1-5-32)

## Dificultad (2)

::: predecir 1-5-33 Operadores con otro nombre
**(2)** El ejercicio tiene tres partes. Cada valor se escribe como lo escribe el intérprete, o `error`
si la expresión da un error.

- **A.** Un `lambda` cuyos parámetros se llaman `+` y `*` recibe el producto y la suma, en ese
  orden, y así los intercambia dentro de su cuerpo. Predecir su valor con cinco cuerpos distintos.
- **B.** Predecir el valor de seis aplicaciones de `lambda` cuyos parámetros se llaman como
  primitivas: `+`, `car`.
- **C.** Con dos nombres para un mismo procedimiento, predecir cuatro valores, dos de ellos después
  de que uno de los nombres se vuelve a definir; esos dos se eligen en un menú.

<small>Fuentes: Q1-2, Q1-3, FA02-Q1-1, CA-1.3.</small>
:::

[Solución del ejercicio 1-5-33](./soluciones-1-5.md#ejercicio-1-5-33)

::: predecir 1-5-34 Un procedimiento aplicado a sí mismo
**(2)** Con `doble-con`, el procedimiento de la sección que recibe otro procedimiento como argumento,
predecir el valor de seis expresiones, en las que `doble-con` se recibe a sí mismo o recibe un
`lambda`. Cada valor se escribe como lo escribe el intérprete, o `error` si la expresión da un
error. Una de ellas no termina, y su respuesta es `no-termina`: ¿cuál, y por qué? Para comprobarlo,
se puede ejecutar en un bloque aparte y detenerla con **Detener**.

<small>Fuente: TSPL-2.6.1.</small>
:::

[Solución del ejercicio 1-5-34](./soluciones-1-5.md#ejercicio-1-5-34)

::: ejercicio 1-5-35 El peso de cada tarea
**(2)** Una materia tiene n trabajos prácticos que suman 100 puntos. Todos valen lo mismo, salvo el
primero, que vale una fracción p de lo que vale cada uno de los otros. Escribir `peso-de-los-otros`
y `peso-del-primero`, que reciben n y p.

<small>Fuente: CS2500-S23-HW1-5.</small>
:::

[Solución del ejercicio 1-5-35](./soluciones-1-5.md#ejercicio-1-5-35)

::: ejercicio 1-5-36 Sucesiones por fórmula
**(2)** Escribir tres procedimientos de sucesiones dadas por una fórmula: `capital`, con interés
compuesto; `fibonacci`, con la fórmula de Binet; y `cociente-fibonacci`, el cociente de dos
términos consecutivos, que se acerca al número áureo φ.

<small>Fuente: UCO-P1-E7.</small>
:::

[Solución del ejercicio 1-5-36](./soluciones-1-5.md#ejercicio-1-5-36)
