# Práctica de la sección 1.2

Ejercicios de la sección «[1.2 Datos simples](./seccion-1-2.md)» del [capítulo 1](./index.md). Los tres primeros,
marcados con ★, son el recorrido mínimo de la sección; los seis siguientes sirven para practicar
más. La dificultad va de (1), que se resuelve con lo que presenta la sección, a (3), que pide
elaboración propia; todos los de esta página son de dificultad (1). Las soluciones, explicadas paso
a paso, están en la [página de soluciones](./soluciones-1-2.md).

Cómo se resuelve un ejercicio, y cómo se escribe la respuesta de uno de «predecir el valor», se
explica en la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve): el valor se escribe
como lo escribe el intérprete, sin comilla delante (`7`, `"hola"`, `hola`, `(1 2)`), o con una
palabra: `procedimiento` si el valor es un procedimiento y `error` si la expresión da un error.
Cada fila se comprueba con su botón o con Enter, y una fila de menú se corrige al elegir.

En esta sección se agrega una regla: la exactitud es parte del valor. Un número exacto se escribe
como entero o como fracción (`3`, `3/4`), y uno inexacto, con punto decimal (`3.0`, `0.75`); por
eso `3` y `3.0` son respuestas distintas.

## ★ Imprescindibles

::: predecir 1-2-01 Aritmética exacta e inexacta
★ **(1)** El ejercicio tiene dos partes.

- **A.** Predecir el valor de doce expresiones aritméticas: operaciones con uno, ninguno o varios
  argumentos, con exactos y con inexactos, y una aproximación de π.
- **B.** Para seis expresiones, elegir si el valor es exacto o inexacto. Después, enunciar la regla:
  ¿de qué depende la exactitud del resultado de `+`, `-`, `*` y `/`?

<small>Fuentes: UCO-P1-E2, TSPL-2.2.2.</small>
:::

[Solución del ejercicio 1-2-01](./soluciones-1-2.md#ejercicio-1-2-01)

::: ejercicio 1-2-02 Distancia al origen
★ **(1)** Con las constantes `x` e `y`, que dan las coordenadas de un punto, definir `distancia`,
la distancia del punto al origen, (0, 0). Para el punto (5, 12), la distancia es 13. La expresión
tiene que usar `x` e `y`, de modo que siga dando la distancia correcta cuando se cambian sus
valores: con (8, 15), la distancia es 17.

<small>Fuente: HtDP2e-ej-1.</small>
:::

[Solución del ejercicio 1-2-02](./soluciones-1-2.md#ejercicio-1-2-02)

::: predecir 1-2-03 Predicados de tipo
★ **(1)** Predecir el valor de diecinueve preguntas de tipo, después de una sesión que define un
número, un procedimiento, una cadena, un símbolo y un carácter. Cada respuesta es `#t` o `#f`. La
pregunta 20 se responde eligiendo en un menú: ¿se podría escribir `number?` en un intérprete que no
tuviera ningún predicado de tipo?

<small>Fuentes: UCO-P2-E1, TLS-4.152-4.154.</small>
:::

[Solución del ejercicio 1-2-03](./soluciones-1-2.md#ejercicio-1-2-03)

## Dificultad (1)

::: ejercicio 1-2-04 Funciones matemáticas predefinidas
**(1)** El ejercicio tiene dos partes.

- **A.** Con las constantes `a`, `b`, `c` y `pi` ya definidas, escribir en Scheme ocho fórmulas
  que usan funciones matemáticas predefinidas. R5RS no trae una función para el cuadrado: se
  escribe con `*` o con `expt`.
- **B.** En la tabla que sigue al editor.

<small>Fuente: UCO-P1-E6.</small>
:::

::: predecir 1-2-04 Funciones matemáticas predefinidas, parte B
**B.** Predecir el valor de ocho expresiones con `floor`, `ceiling`, `truncate`, `round`,
`modulo`, `remainder` y `gcd`. La tabla de la sección 1.2 dice qué calcula cada una; para los
detalles, la sección 6.2.5 del informe R5RS.
:::

[Solución del ejercicio 1-2-04](./soluciones-1-2.md#ejercicio-1-2-04)

::: predecir 1-2-05 Literales con y sin comilla
**(1)** Predecir el valor de catorce expresiones: datos que se evalúan a sí mismos, los mismos datos
con comilla y sin ella, un símbolo, una combinación y una lista citada, y una comilla doble.

<small>Fuente: UCO-P1-E1.</small>
:::

[Solución del ejercicio 1-2-05](./soluciones-1-2.md#ejercicio-1-2-05)

::: predecir 1-2-06 El orden de una suma inexacta
**(1)** Predecir el valor de nueve expresiones que suman los mismos números en distinto orden: un
número muy grande y uno pequeño, decimales y fracciones. ¿En qué casos el orden cambia el
resultado, y por qué?

<small>Fuente: CS2500-S23-Lab11-3.</small>
:::

[Solución del ejercicio 1-2-06](./soluciones-1-2.md#ejercicio-1-2-06)

::: ejercicio 1-2-07 El costo de cada clase
**(1)** Un cuatrimestre tiene unos gastos fijos: arancel, alojamiento, comida y otros gastos. Cada
materia tiene 32 clases, y se cursan 5 materias.

- **A.** Definir `costo-por-clase`, cuánto cuesta cada clase a la que se asiste. La expresión tiene
  que usar todas las constantes con nombre, y ningún número escrito a mano.
- **B.** Definir `costo-con-cuatro-materias`, cuánto costaría cada clase si se cursaran 4 materias
  en lugar de 5.

<small>Fuente: CS2500-S23-HW1-1.</small>
:::

[Solución del ejercicio 1-2-07](./soluciones-1-2.md#ejercicio-1-2-07)

::: ejercicio 1-2-08 Una suma que da error de tipo
**(1)** Completar cinco huecos con un dato simple. En dos de ellos, la expresión tiene que dar un
error de tipo; en los otros tres, tiene que tener el valor indicado.

<small>Fuente: CS3-fa05-mt1-P1.5.</small>
:::

[Solución del ejercicio 1-2-08](./soluciones-1-2.md#ejercicio-1-2-08)

::: predecir 1-2-09 Mayúsculas en los símbolos
**(1)** El ejercicio tiene dos partes.

- **A.** Predecir el valor que da el intérprete del sitio para ocho comparaciones de símbolos y de
  caracteres escritos con mayúsculas y minúsculas.
- **B.** Elegir qué valor daría `(eq? 'Hola 'hola)` en un intérprete que sigue al pie de la letra
  el informe R5RS.

<small>Fuente: P0-5.7.</small>
:::

[Solución del ejercicio 1-2-09](./soluciones-1-2.md#ejercicio-1-2-09)
