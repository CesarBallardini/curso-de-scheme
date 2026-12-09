# Práctica de la sección 1.1

Ejercicios de la sección «[1.1 El intérprete](./seccion-1-1.md)» del [capítulo 1](./index.md). Los dos primeros,
marcados con ★, son el recorrido mínimo de la sección; los seis siguientes sirven para practicar
más. La dificultad va de (1), que se resuelve con lo que presenta la sección, a (3), que pide
elaboración propia; todos los de esta página son de dificultad (1). Las soluciones, explicadas paso
a paso, están en la [página de soluciones](./soluciones-1-1.md).

## Cómo se resuelve un ejercicio {#como-se-resuelve}

Esta parte vale para todas las páginas de práctica del capítulo, que remiten a ella.

Un ejercicio es un bloque editable, como los ejemplos del texto, con un enunciado arriba. Su código
trae `...` en los lugares que hay que completar. **Ejecutar** evalúa las formas del bloque y escribe
el valor de cada una, igual que en un ejemplo; sirve para probar ideas mientras se resuelve.
**Verificar** evalúa el bloque y después corre unas pruebas ocultas, y marca cada prueba con ✔ o
✘. Con el código tal como viene, Verificar avisa que todavía quedan `...` sin completar.

### Cómo se responde un ejercicio de «predecir el valor» {#como-se-responde}

Muchos ejercicios del capítulo piden predecir el valor de unas expresiones antes de ejecutarlas.
Esos ejercicios son una tabla con una fila por expresión. El valor se escribe en la casilla de la
fila tal como lo escribe el intérprete, y se comprueba con el botón de la fila o con Enter:

| Valor | Se escribe |
|---|---|
| un número | `7`, `7.0`, `1/2` |
| una cadena | `"siete"`, con sus comillas |
| un carácter | `#\z` |
| un booleano | `#t` o `#f` |
| un símbolo o una lista | `mate`, `(1 2)`, sin comilla delante |
| un procedimiento | `procedimiento` |
| una promesa, el valor de un `delay` (capítulo 6) | `promesa` |
| una forma que da un error | `error` |
| una forma que no termina | `no-termina` |
| una forma que no devuelve ningún valor, como un `define` | `nada` |

El intérprete del sitio evalúa la expresión de la fila y la marca con ✓ o ✗ al instante, sin
revelar el valor. Ante una ✗ conviene razonar la respuesta de nuevo. **Ver el valor** muestra el
valor que calculó el intérprete; la fila deja de contar como correcta, aunque después se responda
bien. El contador de abajo de cada tabla lleva la cuenta de las respuestas correctas.

Algunas tablas usan una sesión: unas definiciones arriba, que todas las filas ven, y filas con un
`define` que las filas siguientes también ven. Otras tablas tienen otras dos clases de filas: un
menú para clasificar una forma, que se corrige al elegir una opción, y una casilla para escribir
una expresión que cumpla un pedido, que se corrige comparando su valor con el que se pide.

## ★ Imprescindibles

::: predecir 1-1-01 Veinte expresiones para predecir
★ **(1)** Predecir el valor de cada una de las veinte expresiones de la tabla, que van de la más
fácil a la más difícil, y escribirlo en su casilla. La última está escrita en varias líneas, con
una sangría que pone cada operando debajo del anterior; antes de terminar, escribir la 18 de la
misma manera, en un papel o en un bloque aparte.

<small>Fuentes: UA-P01-E1, P0-2, FA02-P0-2.2, CA-1.1.</small>
:::

[Solución del ejercicio 1-1-01](./soluciones-1-1.md#ejercicio-1-1-01)

::: predecir 1-1-02 Tipo y valor de cada expresión
★ **(1)** El ejercicio tiene tres partes. **A.** Las formas de una sesión del intérprete aparecen
dos veces: en la primera tabla, elegir la clase de cada una (autoevaluada, nombre, combinación o
forma especial); en la segunda, predecir su valor. Un `define` no tiene pregunta de valor, porque
su valor no está especificado: se evalúa, y las filas siguientes ven lo que define.

<small>Fuentes: 6090-HW1-2, 6090-HW1-3.</small>
:::

::: ejercicio 1-1-02
- **B.** Definir los nombres que faltan para que tres expresiones tengan el valor indicado.
- **C.** Completar el hueco de cuatro expresiones que usan procedimientos todavía no presentados:
  `abs`, `expt`, `gcd` y `number->string`. Para cada uno, adivinar qué hace por su nombre,
  buscarlo en el informe R5RS (sección 6.2.5 para los números), probarlo con **Ejecutar** y
  completar.
:::

[Solución del ejercicio 1-1-02](./soluciones-1-1.md#ejercicio-1-1-02)

## Dificultad (1)

::: predecir 1-1-03 Autoevaluados, nombres y formas especiales
**(1)** El ejercicio tiene tres partes. **A.** Predecir el valor de diez expresiones de una sola
palabra: datos que se evalúan a sí mismos y nombres, algunos ligados y otros no.

<small>Fuente: 6090-HW1-1.</small>
:::

::: ejercicio 1-1-03
- **B.** Escribir una lista citada con tres datos que se evalúen a sí mismos, cada uno de una
  clase distinta: número, cadena, carácter o booleano.
- **C.** Escribir una lista citada con los nombres de las cuatro formas especiales que presenta la
  sección 1.1.
:::

[Solución del ejercicio 1-1-03](./soluciones-1-1.md#ejercicio-1-1-03)

::: predecir 1-1-04 Primeros pasos en el intérprete
**(1)** Predecir el valor de quince formas de una sesión: sumas anidadas, `+` con uno y con ningún
operando, una raíz cuadrada, el nombre `+` con comilla y sin ella, una lista citada, una constante
y un procedimiento definidos con `define`. La explicación de cada respuesta está en la solución.

<small>Fuente: 61A-L1a.2a.</small>
:::

[Solución del ejercicio 1-1-04](./soluciones-1-1.md#ejercicio-1-1-04)

::: predecir 1-1-05 Una sesión encadenada
**(1)** En esta sesión, cada definición usa las anteriores: la altura de un triángulo depende de
su base, y el área, de las dos. Predecir el valor de doce expresiones que usan esos nombres.

<small>Fuentes: ST98-PS1-T1, FT96-PS1-E1.</small>
:::

[Solución del ejercicio 1-1-05](./soluciones-1-1.md#ejercicio-1-1-05)

::: predecir 1-1-06 Paréntesis que cambian el valor
**(1)** El ejercicio tiene tres partes.

- **A.** Predecir el valor de siete expresiones aritméticas. Las dos últimas tienen los mismos
  números y los mismos operadores, y solo difieren en dónde se cierra un paréntesis. Escritas con
  sangría, la diferencia se ve:

  ```scheme sin-ejecutar
  (* 3
     (+ 1 (/ 6 3))
     (/ 4 3))

  (* 3
     (+ 1 (/ 6 3) (/ 4 3)))
  ```

- **B.** Una sesión define tres procedimientos, y uno de ellos tiene un error. Predecir el valor
  de tres aplicaciones.

<small>Fuente: ST97-PS1.</small>
:::

::: ejercicio 1-1-06
**C.** Corregir el procedimiento que tiene el error.
:::

[Solución del ejercicio 1-1-06](./soluciones-1-1.md#ejercicio-1-1-06)

::: predecir 1-1-07 Primer laboratorio
**(1)** El ejercicio tiene cuatro partes.

- **A.** Usar Scheme como calculadora con fracciones: predecir el valor de seis expresiones.
- **D.** Hay tres clases de errores. Un error de **sintaxis** impide leer la forma; un error de
  **ejecución** aparece al evaluarla; un error **lógico** no produce ningún aviso, pero el valor no
  es el que se buscaba. Clasificar los cuatro errores de la segunda tabla.

<small>Fuente: C211-24-lab1 (ejercicios 6, 7, 14, 15 y 17).</small>
:::

::: ejercicio 1-1-07
- **B.** Definir `numero-grande`, un número de al menos siete cifras; `numero-mas-grande`, su
  cuadrado, calculado con `*`, y `uno-mayor`, cualquier número mayor que `numero-mas-grande`.
- **C.** Con las constantes `pi`, `diametro` y `altura` ya definidas, definir `superficie`, la
  superficie de un cilindro de ese diámetro y esa altura: las dos tapas circulares más el lateral,
  que es un rectángulo cuyo ancho es el perímetro de la tapa.
:::

[Solución del ejercicio 1-1-07](./soluciones-1-1.md#ejercicio-1-1-07)

::: ejercicio 1-1-08 Números grandes con cifras sueltas
**(1)** Escribir tres expresiones que valgan 246, 1000 y 365, sin escribir en ninguna un número de
más de una cifra: solo valen las cifras sueltas, de `0` a `9`, y los procedimientos aritméticos.
Por ejemplo, `(+ (* 4 5) 3)` vale 23 y respeta la regla; `23` y `(+ 20 3)` no la respetan.
Verificar comprueba el valor de cada expresión, pero no ve si se respetó la regla: eso queda a
cargo de quien resuelve.

<small>Fuente: CA-1.13.</small>
:::

[Solución del ejercicio 1-1-08](./soluciones-1-1.md#ejercicio-1-1-08)
