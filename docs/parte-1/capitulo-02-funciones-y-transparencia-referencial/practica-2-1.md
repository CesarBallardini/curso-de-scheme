# Práctica de la sección 2.1

Ejercicios de la sección «[2.1 Expresiones y sentencias](./seccion-2-1.md)» del
[capítulo 2](./index.md). La sección es la entrada conceptual del capítulo y no tiene ejercicios
marcados con ★; el de esta página es la práctica sugerida, de unos diez minutos. La dificultad (1)
indica que se resuelve con lo que presentan la sección y el capítulo 1. La solución, explicada paso
a paso, está en la [página de soluciones](./soluciones-2-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Una tienda calcula el precio final de una compra con la función siguiente, escrita en C. `precio`
es el precio de una unidad, `cantidad` la cantidad de unidades y `cupones` la cantidad de cupones de
descuento. Cada cupón descuenta el 10 % del total que queda después de los anteriores, y si el total,
ya con los cupones, es menor que 30000, se cobran 2500 de envío.

::: contraejemplo La función en C
```c
double precio_final(double precio, int cantidad, int cupones) {
    double total = precio * cantidad;
    int i;
    for (i = 0; i < cupones; i++) {
        total = total * 0.9;
    }
    if (total < 30000) {
        total = total + 2500;
    }
    return total;
}
```
:::

::: ejercicio 2-1-01 De sentencias a una expresión
**(1)** Escribir `precio-final`, que recibe el precio de una unidad, la cantidad de unidades y la
cantidad de cupones, y devuelve el mismo resultado que la función de C, sin asignaciones. Por
ejemplo, `(precio-final 4000 3 1)` vale 13300: el subtotal es 12000, el cupón lo deja en 10800, y
como es menor que 30000 se suman 2500 de envío. Se puede usar `let*` para nombrar cada valor
intermedio y un `let` con nombre (sección 1.8) para aplicar los cupones uno por uno.

<small>Fuente: UA-T2-1.3.</small>
:::

[Solución del ejercicio 2-1-01](./soluciones-2-1.md#ejercicio-2-1-01)
