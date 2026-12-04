# Práctica de la sección 1.3

Ejercicios de la sección «[1.3 Datos compuestos](./seccion-1-3.md)» del [capítulo 1](./index.md). Los cuatro primeros,
marcados con ★, son el recorrido mínimo de la sección; los catorce siguientes sirven para practicar
más. La dificultad va de (1), que se resuelve con lo que presenta la sección, a (3), que pide
elaboración propia; los de esta página son de dificultad (1) y (2). Las soluciones, explicadas paso
a paso, están en la [página de soluciones](./soluciones-1-3.md).

Cómo se resuelve un ejercicio, y cómo se escribe la respuesta de uno de «predecir el valor», se
explica en la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). Un par o una lista
se escriben como los escribe el intérprete, sin comilla: `(1 . 2)`, `(a (b))`, `()`. Sirve también
cualquier otra notación del mismo dato: `(1 2)` y `(1 . (2 . ()))` son la misma respuesta. Si la
expresión da un error, la respuesta es `error`.

Varios ejercicios piden armar un valor de una manera determinada: solo con `cons`, solo con `car` y
`cdr`, sin citar listas. **Verificar** compara valores, y no puede ver con qué se armó cada uno: la
restricción es parte del ejercicio, y la controla quien lo resuelve. Las pruebas comparan con los
datos que tiene el bloque, así que un valor escrito a mano deja de pasar en cuanto se cambian esos
datos.

## ★ Imprescindibles

::: ejercicio 1-3-01 Listas anidadas con cons
★ **(1)** Con los símbolos `a`, `b` y `c` ya definidos, armar cuatro listas anidadas usando solo
`cons`, los tres nombres y `'()`. Después, armar una de ellas otra vez de dos maneras: con `list` y
como dato citado.

<small>Fuentes: FRSF-carcdr-ej1, PY-fa22-disc10.build-list, 6090-HW4-3.</small>
:::

[Solución del ejercicio 1-3-01](./soluciones-1-3.md#ejercicio-1-3-01)

::: predecir 1-3-02 car y cdr de un cons
★ **(1)** El ejercicio tiene dos partes.

- **A.** Para cinco combinaciones de valores `x` y `l`, definidas en la tabla antes de cada par de
  filas, predecir el valor de `(car (cons x l))` y de `(cdr (cons x l))`.
- **B.** Predecir el valor de doce expresiones con `cons`, `list`, `car` y `cdr`, con pares,
  listas anidadas y tres errores.

<small>Fuentes: FRSF-carcdr-ej2, FRSF-carcdr-ej3, UA-P01-E2, UA-P01-E3, 61A-L4.2, TLS-1.20-1.37,
CA-ej-nim-pares.</small>
:::

[Solución del ejercicio 1-3-02](./soluciones-1-3.md#ejercicio-1-3-02)

::: predecir 1-3-03 Primero, resto, segundo
★ **(1)** Predecir el valor de trece expresiones que aplican `car`, `cdr`, `cadr`, `caddr`,
`cadddr` y `cddddr` a dos listas. Algunas piden un elemento que la lista no tiene.

<small>Fuente: HtDP2e-ej-185.</small>
:::

[Solución del ejercicio 1-3-03](./soluciones-1-3.md#ejercicio-1-3-03)

::: ejercicio 1-3-04 De cadena a lista y vuelta
★ **(1)** El ejercicio tiene dos partes.

- **A.** Con la constante `palabra`, definir `letras`, la lista de sus caracteres, y
  `reconstruida`, la cadena que se arma de nuevo a partir de `letras`. Las dos expresiones tienen que
  usar los nombres, de modo que sigan valiendo si se cambia `palabra`.
- **B.** Predecir el valor de tres expresiones que pasan de cadenas a listas y de vuelta, en la
  tabla que sigue.

<small>Fuente: HtDP2e-ej-209.</small>
:::

::: predecir 1-3-04 De cadena a lista y vuelta, parte B
:::

[Solución del ejercicio 1-3-04](./soluciones-1-3.md#ejercicio-1-3-04)

## Dificultad (1)

::: predecir 1-3-05 La cadena de selectores que llega a un elemento
**(1)** Para cada una de seis listas, planas y anidadas, escribir una expresión que llegue al
elemento pedido usando solo `car`, `cdr` y sus abreviaturas. **Comprobar** evalúa la expresión y
compara su valor con el del elemento; no puede ver con qué se armó.

<small>Fuentes: FRSF-carcdr-ej4, FRSF-carcdr-ej5, UA-P01-E4, TSPL-2.2.4, CS3-su98-mt1-P3,
61A-L5.1.</small>
:::

[Solución del ejercicio 1-3-05](./soluciones-1-3.md#ejercicio-1-3-05)

::: predecir 1-3-06 Verdadero o falso con list?, null? y eq?
**(1)** Decidir si cada una de trece expresiones con `list?`, `null?`, `pair?` y `eq?` es
verdadera o falsa, y responder `#t` o `#f`.

<small>Fuentes: FRSF-carcdr-ej6, TLS-1.48-1.51.</small>
:::

[Solución del ejercicio 1-3-06](./soluciones-1-3.md#ejercicio-1-3-06)

::: predecir 1-3-07 Pares con punto
**(1)** Predecir el valor de diecisiete expresiones que combinan `cons`, `list`, la comilla, `car`
y `cdr`. Muchos de los valores son pares con punto o listas impropias.

<small>Fuentes: PY-fa22-lab10.wwsd-lists, CS3-fa00-f-P1a, CS3-sp01-f-P1c, TLS-1.38-1.47.</small>
:::

[Solución del ejercicio 1-3-07](./soluciones-1-3.md#ejercicio-1-3-07)

::: predecir 1-3-08 cons, list y append
**(1)** Predecir el valor de nueve expresiones que aplican `cons`, `list` y `append` a listas
vacías y a listas de un elemento. Después, dibujar el diagrama de cajas y punteros de las dos
primeras.

<small>Fuente: 61A-MT1-2.P1b.</small>
:::

[Solución del ejercicio 1-3-08](./soluciones-1-3.md#ejercicio-1-3-08)

::: ejercicio 1-3-09 Entre cons y list
**(1)** El ejercicio tiene cuatro partes.

- **A.** Reescribir con `list` dos expresiones hechas con `cons`.
- **B.** Reescribir solo con `cons` y `'()` dos expresiones hechas con `list`.
- **C.** Reescribir solo con `list` dos expresiones que mezclan `cons` y `list`.
- **D.** Predecir el valor de cuatro listas armadas con `list`, en la tabla que sigue.

<small>Fuentes: HtDP2e-ej-181, HtDP2e-ej-182, HtDP2e-ej-183, HtDP2e-ej-184.</small>
:::

::: predecir 1-3-09 Entre cons y list, parte D
:::

[Solución del ejercicio 1-3-09](./soluciones-1-3.md#ejercicio-1-3-09)

::: ejercicio 1-3-10 Todos los puntos a la vista
**(1)** Escribir tres listas con la notación de pares con punto en todos sus pares, como cadenas:
la lista `(a)` se escribe `"(a . ())"`. En este ejercicio **Verificar** sí mira la escritura, sin
contar los espacios.

<small>Fuente: C311-a1-12.</small>
:::

[Solución del ejercicio 1-3-10](./soluciones-1-3.md#ejercicio-1-3-10)

::: ejercicio 1-3-11 Del diagrama a la expresión
**(1)** El diagrama muestra una estructura de cinco pares.

```dot cajas
digraph {
  { rank=same; p1 p3 }
  { rank=same; p2 p4 p5 }
  p1 [label="<car> |<cdr> "]
  p2 [label="<car> a|<cdr> b"]
  p3 [label="<car> |<cdr> e"]
  p4 [label="<car> c|<cdr> "]
  p5 [label="<car> d|<cdr> ⏚"]
  p1:car:c -> p2
  p1:cdr:c -> p3
  p3:car:c -> p4
  p4:cdr:c -> p5
}
```

- Definir `estructura`, una expresión que la construya con la menor cantidad posible de llamadas a
  `cons` y a `list`, sin citar ninguna lista (solo los símbolos), y `llamadas`, esa cantidad.
- Definir `atomo-b` y `atomo-d`, dos expresiones que lleguen a `b` y a `d` aplicando `car`, `cdr`
  y sus abreviaturas a `estructura`.

<small>Fuentes: TSPL-2.2.5, UA-P03-E3, PY-fa22-lab10.make-structure.</small>
:::

[Solución del ejercicio 1-3-11](./soluciones-1-3.md#ejercicio-1-3-11)

::: ejercicio 1-3-12 Un nombre completo de dos maneras
**(1)** Con las constantes `nombre` y `apellido`, definir con `string-append` la cadena que
escribe el nombre completo de dos maneras, unidas por « o »: primero el nombre y después el
apellido, y después el apellido, una coma y el nombre.

<small>Fuente: CS2500-S23-Lab1-8.</small>
:::

[Solución del ejercicio 1-3-12](./soluciones-1-3.md#ejercicio-1-3-12)

## Dificultad (2)

::: ejercicio 1-3-13 Una lista de meses
**(2)** Para dos listas de meses, se dan tres sucesiones de palabras: una con `list`, una con `cons`
y una con `append`. Agregarle a cada una solo paréntesis y comillas, sin tocar las palabras, para
obtener la lista pedida.

<small>Fuentes: CS3-fa91-mt1-P1, CS3-sp92-mt1-P1a, CS3-sp92-mt1-P1b, CS3-sp92-mt1-P1c,
CS3-sp97-mt1-P2a, CS3-sp97-mt1-P2b.</small>
:::

[Solución del ejercicio 1-3-13](./soluciones-1-3.md#ejercicio-1-3-13)

::: predecir 1-3-14 De la expresión a lo que escribe el intérprete
**(2)** Para cada una de ocho expresiones con pares y listas, predecir lo que escribe el intérprete
(parte A) y decidir si el valor es una lista (parte B). Conviene dibujar primero el diagrama de cajas y punteros.

<small>Fuentes: FT98-PS2-T1, FT98-Q1-1, TSPL-2.2.6, UA06-C4-E1/E2, 6090-Q1-1.</small>
:::

[Solución del ejercicio 1-3-14](./soluciones-1-3.md#ejercicio-1-3-14)

::: ejercicio 1-3-15 Llamadas que arman una lista dada
**(2)** El bloque define `con-dos-al-final`, que agrega dos elementos al final de una lista.
Completar una llamada y dos pares de llamadas anidadas para que produzcan las listas pedidas.

<small>Fuentes: CS3-sp93-mt2-P1c, CS3-sp93-mt2-P1d.</small>
:::

[Solución del ejercicio 1-3-15](./soluciones-1-3.md#ejercicio-1-3-15)

::: ejercicio 1-3-16 Todas las composiciones de car y cdr
**(2)** R5RS define treinta composiciones de `car` y `cdr`, de una a cuatro letras entre la `c` y
la `r`. Escribir la lista de los nombres de las que no dan un error aplicadas a la lista
`((x y) (z w))`, como símbolos y en cualquier orden.

<small>Fuente: TSPL-2.2.7.</small>
:::

[Solución del ejercicio 1-3-16](./soluciones-1-3.md#ejercicio-1-3-16)

::: predecir 1-3-17 append frente a cons
**(2)** Predecir el valor de tres expresiones que aplican `append` y `cons` a un `cadddr`, y elegir
cuál de cinco afirmaciones sobre ellas es la correcta.

<small>Fuente: FRSF-parcial-2C2022-ej1d.</small>
:::

[Solución del ejercicio 1-3-17](./soluciones-1-3.md#ejercicio-1-3-17)

::: ejercicio 1-3-18 Una lista para un cdadr dado
**(2)** Escribir una lista para la que `cdadr` valga la lista vacía, y otra para la que valga el
símbolo `fin`.

<small>Fuentes: CS3-fa02-f-P1b, CS3-fa02-f-P1c.</small>
:::

[Solución del ejercicio 1-3-18](./soluciones-1-3.md#ejercicio-1-3-18)
