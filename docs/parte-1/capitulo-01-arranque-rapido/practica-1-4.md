# Práctica de la sección 1.4

Ejercicios de la sección «[1.4 Formas](./seccion-1-4.md)» del [capítulo 1](./index.md). Los tres primeros, marcados con
★, son el recorrido mínimo de la sección; los nueve siguientes sirven para practicar más. La
dificultad va de (1), que se resuelve con lo que presenta la sección, a (3), que pide elaboración
propia; los de esta página son de dificultad (1) y (2). Las soluciones, explicadas paso a paso,
están en la [página de soluciones](./soluciones-1-4.md).

Cómo se resuelve un ejercicio, y cómo se responde uno de «predecir el valor», se explica en la
[práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). La respuesta se escribe como la
escribe el intérprete: un símbolo, un par o una lista van sin comilla delante, `mate`, `(1 . 2)`,
`(a (b))`. Si la expresión da un error, la respuesta es la palabra `error`. Cuando el valor tiene
una cita adentro, el intérprete la escribe con la forma larga, `(a (quote b))`, y la respuesta
puede usar también la abreviatura: `(a 'b)` es el mismo dato.

Dos ejercicios piden armar un valor de una manera determinada: con `list` y con cuasicita (1-4-08),
o sin cuasicita (1-4-11). **Verificar** y el botón de cada fila comparan valores, y no pueden ver con
qué se armó cada uno: la restricción es parte del ejercicio, y la controla quien lo resuelve. Las pruebas comparan con los datos que
tiene el bloque, así que un valor escrito a mano deja de pasar en cuanto se cambian esos datos.

## ★ Imprescindibles

::: ejercicio 1-4-01 De infija a prefija
★ **(1)** Escribir en notación prefija cinco fórmulas con fracciones, decimales y negativos, y las
dos raíces de una ecuación de segundo grado con la fórmula cuadrática:

$$
x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}
$$

Cada fórmula va en una sola expresión, que hace todas sus operaciones. Las raíces usan los nombres
`a`, `b` y `c`, de modo que sigan siendo correctas si se cambian sus valores.

<small>Fuentes: UCO-P1-E3, CHI-EJ-1.1, COMP210-S03-HW1-1, TSPL-2.2.1, FT96-PS1-E1.</small>
:::

[Solución del ejercicio 1-4-01](./soluciones-1-4.md#ejercicio-1-4-01)

::: ejercicio 1-4-02 Datos citados, reescritos
★ **(1)** Reescribir tres datos citados de dos maneras: con `list`, sin citar ninguna lista, y solo
con `cons` y `'()`.

<small>Fuentes: HtDP2e-ej-381, HtDP2e-ej-231.</small>
:::

[Solución del ejercicio 1-4-02](./soluciones-1-4.md#ejercicio-1-4-02)

::: predecir 1-4-03 Predecir citas
★ **(1)** Predecir el valor de veinticinco expresiones que mezclan `quote`, `cons`, `list`, `car` y
`cdr`: listas citadas dentro de otras, el car de una combinación citada, un operador que sale de
una lista, un nombre ligado que aparece citado y sin citar, y el procedimiento `+` frente al
símbolo `+` dentro de una lista.

<small>Fuentes: TSPL-2.2.3, ST98-PS4-T2, L9-ej8, 61A-L5.1, CA-7.1.</small>
:::

[Solución del ejercicio 1-4-03](./soluciones-1-4.md#ejercicio-1-4-03)

## Dificultad (1)

::: predecir 1-4-04 ¿Expresión, definición o error?
**(1)** Después de definir `x` e `y`, clasificar cada una de veintiuna frases según lo que hace el
intérprete con ella: «expresión» si responde un valor, «definición» si es un `define` que acepta,
y «error» si responde con un error. Las últimas son formas mal armadas: un `if` con una rama de
más, un `lambda` sin lista de parámetros y una aplicación sin argumentos.

<small>Fuentes: HtDP2e-ej-120, HtDP2e-ej-116, HtDP2e-ej-117, HtDP2e-ej-118, HtDP2e-ej-119,
CA-10.6.</small>
:::

[Solución del ejercicio 1-4-04](./soluciones-1-4.md#ejercicio-1-4-04)

::: predecir 1-4-05 ¿Falta una comilla?
**(1)** Predecir el valor de catorce expresiones a las que les falta o les sobra una comilla, o que
la tienen justo donde hace falta. Varias dan un error.

<small>Fuentes: CS3-fa92-mt1-P1, CS3-fa00-f-P1d.</small>
:::

[Solución del ejercicio 1-4-05](./soluciones-1-4.md#ejercicio-1-4-05)

::: predecir 1-4-06 ¿Cuáles son formas especiales?
**(1)** El ejercicio tiene cuatro partes, y en todas la respuesta se elige de un menú.

- **A.** Para ocho de los operadores que usan las expresiones del ejercicio 1-1-01, decidir si son
  formas especiales o procedimientos.
- **B.** Decidir si cada una de diez afirmaciones sobre formas especiales y combinaciones es
  verdadera o falsa.
- **C.** Clasificar nueve expresiones en cinco clases: autoevaluada, cita, nombre, forma especial o
  combinación.
- **D.** Para cuatro símbolos, decidir si son palabras clave (la primera palabra de una forma
  especial) o nombres que se pueden ligar a un valor.

<small>Fuentes: P0-5.2, CS3-su98-mt1-P2, TLS-10.25-10.35, CA-10.1.</small>
:::

[Solución del ejercicio 1-4-06](./soluciones-1-4.md#ejercicio-1-4-06)

::: predecir 1-4-07 Predecir cuasicitas
**(1)** Con `a` ligado a 3 y `l` a la lista `(4 5)`, predecir el valor de dieciséis cuasicitas con
coma y con coma y arroba.

<small>Fuente: PY-fa22-lab12.wwsd-quasiquote.</small>
:::

[Solución del ejercicio 1-4-07](./soluciones-1-4.md#ejercicio-1-4-07)

::: ejercicio 1-4-08 Un if armado como dato
**(1)** Con tres expresiones guardadas como datos —una condición y dos resultados—, armar la
expresión `if` que las combina, con `list` y con cuasicita. Después, armar la expresión equivalente
que niega la condición e intercambia las ramas.

<small>Fuente: PY-fa22-disc11.if-program.</small>
:::

[Solución del ejercicio 1-4-08](./soluciones-1-4.md#ejercicio-1-4-08)

::: predecir 1-4-12 Átomo, lista o S-expresión
**(1)** Un **átomo** es una S-expresión que no es un par; para el curso, la lista vacía también lo
es. El ejercicio tiene dos partes.

- **A.** Para once textos, elegir a qué clases pertenecen: átomo, lista, átomo y lista, solo
  S-expresión (un par que no es una lista) o ninguna, cuando el texto no es una sola S-expresión.
- **B.** Contar las S-expresiones del primer nivel de dos listas, y dar una de ellas.

<small>Fuente: TLS-1.1-1.19.</small>
:::

[Solución del ejercicio 1-4-12](./soluciones-1-4.md#ejercicio-1-4-12)

## Dificultad (2)

::: ejercicio 1-4-09 Cómo se evalúa una aplicación
**(2)** La aplicación `((car (cddr (list + - * /))) (+ 1 5) 7)` saca su operador de una lista de
procedimientos. El ejercicio tiene cuatro partes.

- **A.** Escribir el nombre del procedimiento que vale el operador.
- **B.** Escribir la lista de los valores de los operandos.
- **C.** Escribir la traza de la evaluación como una lista de expresiones, desde la aplicación hasta
  su valor. Cada paso reemplaza una subexpresión por su valor; un procedimiento se escribe con su
  nombre, y una lista de procedimientos, con `list`.
- **D.** Decidir qué se evalúa primero, el operador o los operandos.

Después, explicar con palabras propias cómo se evalúa una combinación, y comprobar si la explicación
cubre un operador que no es un nombre, como el de esta aplicación.

<small>Fuentes: TSPL-2.3.1, TSPL-2.2.8.</small>
:::

[Solución del ejercicio 1-4-09](./soluciones-1-4.md#ejercicio-1-4-09)

::: predecir 1-4-10 El car de una cita doble
**(2)** Predecir el valor de doce expresiones con un símbolo citado una, dos y tres veces. ¿Por qué
el car de `''yacare` es un símbolo que no aparece escrito en la expresión?

<small>Fuente: 61A-L5.2.</small>
:::

[Solución del ejercicio 1-4-10](./soluciones-1-4.md#ejercicio-1-4-10)

::: predecir 1-4-11 Cuasicita con list
**(2)** El ejercicio tiene dos partes.

- **A.** Reescribir cinco cuasicitas sin cuasicita, usando solo `list`, `cons`, `append` y los datos
  citados que ya estaban. Cada fila compara el valor de la expresión escrita con el de la cuasicita.
- **B.** Predecir el valor de cada una.

<small>Fuentes: HtDP2e-ej-232, HtDP2e-ej-233.</small>
:::

[Solución del ejercicio 1-4-11](./soluciones-1-4.md#ejercicio-1-4-11)
