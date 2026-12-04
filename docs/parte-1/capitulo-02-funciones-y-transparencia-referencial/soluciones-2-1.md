---
search: false
---

# Soluciones de la sección 2.1

Solución del ejercicio de la sección «[2.1 Expresiones y sentencias](./seccion-2-1.md)» del
[capítulo 2](./index.md), el único de su [práctica](./practica-2-1.md). Cada bloque de solución
tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio.

## Ejercicio 2-1-01 — De sentencias a una expresión {#ejercicio-2-1-01}

**Ejemplos primero.** Antes de escribir nada, se sigue la función de C a mano con tres compras:

- `(precio-final 4000 3 1)`: el subtotal es 12000; el cupón lo deja en 10800; es menor que 30000,
  así que se suman 2500. Vale 13300.
- `(precio-final 10000 4 0)`: el subtotal es 40000, no hay cupones, y no se cobra envío. Vale 40000.
- `(precio-final 10000 4 3)`: 40000, después 36000, 32400 y 29160. Los cupones dejaron el total
  por debajo de 30000, y ahora sí se cobra el envío: 31660.

**Leer las sentencias como valores.** En la función de C, la variable `total` pasa por varios
valores, y cada uno tiene un significado: el subtotal, el total después de cada cupón y el total con
el envío. Sin asignaciones, cada uno de esos valores recibe su propio nombre, una sola vez:

- `subtotal`, el precio por la cantidad;
- `con-cupones`, el subtotal después de aplicar todos los cupones;
- el resultado, que es `con-cupones` con o sin el envío: una expresión `if`, que no necesita nombre
  porque es el valor de la función.

El `if` de C es una sentencia que cambia `total` o lo deja como está; en Scheme es una expresión que
elige entre dos valores, `(+ con-cupones 2500)` o `con-cupones`, como en la sección.

**Primero, sin los cupones.** Una primera versión deja el ciclo para después:

```scheme
(define (precio-final precio cantidad cupones)
  (let ((subtotal (* precio cantidad)))
    (if (< subtotal 30000)
        (+ subtotal 2500)
        subtotal)))
(precio-final 10000 4 0)
(precio-final 4000 3 1)
```

La primera llamada da 40000, bien; la segunda da 14500 y no 13300, porque el cupón no se aplicó.

**El ciclo como una recursión.** El `for` repite «multiplicar el total por 0,9» tantas veces como
cupones haya. Sin asignaciones, la repetición es un `let` con nombre (sección 1.8) con dos
variables: el total que va quedando y los cupones que faltan aplicar. En cada vuelta, el total se
multiplica por `9/10` y los cupones bajan en uno; cuando no quedan cupones, el valor es el total:

```text
(descontado 40000 3)
⇒ (descontado 36000 2)
⇒ (descontado 32400 1)
⇒ (descontado 29160 0)
⇒ 29160
```

Ninguna variable cambia: cada vuelta es una llamada nueva, con sus propios argumentos. El `let` con
nombre es una expresión, así que puede ir directamente como el valor de `con-cupones` en el `let*`.

::: solucion 2-1-01
:::

**Ambigüedades.** El enunciado en prosa no dice si el envío se decide antes o después de los
cupones, pero la función de C sí: el `if` va después del `for`. La cuarta prueba lo comprueba con
`(precio-final 10000 4 3)`, en la que los cupones bajan el total de 40000 a 29160 y hacen aparecer
el envío. Tampoco dice qué pasa con un total de exactamente 30000: el `<` de C lo deja sin envío, y
la quinta prueba lo comprueba.

**Exacto o inexacto.** La solución multiplica por `9/10`, un racional exacto, y sus resultados son
exactos. Con `0.9`, como en C, los resultados son inexactos, y las pruebas, escritas con
`probar-aprox`, los aceptan igual. La versión exacta tiene una ventaja en el borde: un total que
debería ser exactamente 30000 puede quedar, con números inexactos, en 29999.999999999996, y cobrar
un envío que no corresponde. La función de C tiene el mismo riesgo.

**Lo que Verificar no ve.** Las pruebas comparan valores: una versión que use `set!` daría los
mismos resultados y también pasaría. Lo que pide el ejercicio, que no haya asignaciones, lo comprueba
quien lo resuelve; en los archivos del curso lo comprueba `make pureza`.

### Otras soluciones

**Una función por paso.** Como en el invernadero de la sección, el cálculo se puede partir en
funciones chicas y componerlas: `con-descuentos` aplica los cupones con una recursión, y `con-envio`
suma el envío si corresponde. `precio-final` es la composición de las dos, aplicada al subtotal. Cada
parte se puede probar por separado: `(con-descuentos 40000 3)` vale 29160 y `(con-envio 29160)`,
31660.

::: solucion 2-1-01 con-auxiliar una función por paso
:::

**El ciclo es una potencia.** Aplicar `cupones` veces el factor `9/10` es multiplicar por
`9/10` elevado a `cupones`: con tres cupones, $(9/10)^3 = 729/1000$, y $40000 \cdot 729/1000 = 29160$.
`expt` (sección 1.2) hace la cuenta, y el ciclo desaparece. Con cero cupones, `(expt 9/10 0)` vale 1
y el subtotal no cambia. Es la versión más corta, y la que mejor dice **qué** es el precio, no
**cómo** se calcula.

::: solucion 2-1-01 con-potencia el ciclo es una potencia
:::
