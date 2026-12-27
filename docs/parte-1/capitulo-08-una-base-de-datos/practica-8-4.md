# Práctica de la sección 8.4

Ejercicios de la sección «[8.4 Un álgebra relacional](./seccion-8-4.md)» del
[capítulo 8](./index.md). Los marcados con ★, «Seleccionar, proyectar y unir» y «Reunir dos
tablas», son la cuarta etapa del proyecto y están en el texto de la sección. Los de esta página
siguen con las tablas, ordenados por dificultad: no hacen falta para seguir con el proyecto, y quedan
fuera del tiempo de la semana. Si sobra tiempo, **8-4-06** se hace en unos quince minutos, y
**8-4-03** y **8-4-05** en unos cuarenta cada uno; **8-4-04** es el más largo. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-8-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae escritas las barreras de sus registros y de las tablas, y las funciones de los
capítulos anteriores que hacen falta, marcadas como dadas. Las prendas, los talles y los clientes son
inventados.

## Dificultad (1)

::: predecir 8-4-06 Relaciones y funciones
**(1)** Elegir si cada afirmación es verdadera o falsa. Las tablas son las de la sección 8.4: la de
libros, cuya clave es el código; la de socios; y la de préstamos, en la que un mismo libro puede
aparecer varias veces.

<small>Fuentes: DP-Q7.1-3, DP-Q7.1-4. Basado en dos preguntas del capítulo 7 de *Drawing
Programs*: por qué conviene escribir el modelo de un dominio con funciones definidas por extensión, y
en qué se diferencia una base de datos relacional de una funcional.</small>
:::

[Solución del ejercicio 8-4-06](./soluciones-8-4.md#ejercicio-8-4-06)

## Dificultad (2)

::: ejercicio 8-4-03 Sacar un cálculo de la recursión
**(2)** La proyección del ejercicio 8-4-01 busca en el esquema la posición de cada columna una vez
por fila, aunque el esquema y las columnas son los mismos en todas. El bloque trae esa proyección,
`proyeccion-fila-por-fila` (sin el caso de error), con sus partes: `columnas-que-quedan`,
`posiciones` (las posiciones de unas columnas) y `celdas-en` (las celdas de una fila en unas
posiciones); y `posiciones-contadas`, que devuelve el par `(posiciones . cuantas)`, con la cantidad
de posiciones que calculó. Escribir:

- `proyeccion-con-posiciones`, que da la misma tabla que `proyeccion-fila-por-fila`, pero calcula
  las posiciones una sola vez, con un `let`, antes de recorrer las filas;
- dos versiones contadas, que devuelven el par `(tabla . posiciones-calculadas)`, con la tabla
  proyectada y la suma de las cuentas de todas las llamadas a `posiciones-contadas` que hicieron:
  `fila-por-fila-contada`, que llama a `posiciones-contadas` una vez por fila, y
  `con-posiciones-contada`, que la llama una sola vez, antes de mirar las filas, aunque la tabla no
  tenga ninguna.

En la base del barrio, proyectar los libros a `(titulo anio)` calcula 16 posiciones fila por fila,
ocho filas por dos columnas, y 2 de la otra manera. Decir cuántas posiciones calcula cada versión
con una tabla de 100 filas, y con una tabla sin filas. **Verificar** compara las tablas con la
proyección fila por fila, y las cuentas con tablas de 10 y de 100 filas.

<small>Fuentes: HtDP2e-ej-406. Basado en el ejercicio de *How to Design Programs* que saca de la
recursión de la proyección un cálculo que no cambia entre llamadas; las versiones contadas son
propias.</small>
:::

[Solución del ejercicio 8-4-03](./soluciones-8-4.md#ejercicio-8-4-03)

::: ejercicio 8-4-05 Talles y factura
**(2)** Una tienda de ropa guarda su modelo en tablas. `talles` tiene el esquema
`(medida talle desde hasta)`: para cada medida del cuerpo (`pecho`, `cuello`, `cintura`), cada
talle (`s`, `m`, `l`, `xl`) abarca los centímetros de `desde` a `hasta`, los dos incluidos.
`prendas` tiene el esquema `(prenda medida precio)`: la medida que decide el talle de cada prenda y
su precio en pesos. Las medidas de un cliente son una tabla `(medida valor)`; el bloque trae las de
Lucía y las de Tomás. También trae las tablas, `seleccion-de-filas`, `proyeccion-de-columnas` y
`reunion` de la etapa, `filtrar`, `todos?` y `plegar-derecha`. Escribir:

- `talle-para`, el talle de una medida con un valor según una tabla de talles, o el símbolo
  `sin-talle` si ningún talle de esa medida lo abarca;
- `talles-del-cliente`, la tabla `(medida valor talle)` con el talle de cada medida del cliente,
  con una reunión; una medida sin talle no aparece, y las filas van en cualquier orden;
- `factura`, que recibe la compra, una lista de prendas, las medidas del cliente, la tabla de
  prendas y la de talles, y devuelve la tabla `(prenda talle precio)` con una línea por prenda de la
  compra, en su orden; una prenda que no está en la tabla de prendas, o cuya medida no tiene talle
  para el cliente, no va;
- `total-de-factura`, la suma de los precios de una factura.

Lucía tiene 95 cm de pecho, así que su talle de pecho es `m`; el cuello de Tomás, 44 cm, no tiene
talle, y la factura de una campera, una camisa y una remera para él tiene dos líneas, que suman
72000. **Verificar** prueba también con otra tabla de talles, de ropa para chicos, cuyos talles son
números, y con dos clientes que no se ven.

<small>Fuentes: DP-7.1-1, DP-7.1-2, DP-7.1-5. Basado en el problema de los talles de *Drawing
Programs*: su modelo (que allí se dibuja), generalizado con otras medidas y con el precio, y la
factura de una compra, que allí se imprime y aquí es una tabla; con datos propios.</small>
:::

[Solución del ejercicio 8-4-05](./soluciones-8-4.md#ejercicio-8-4-05)

## Dificultad (3)

::: ejercicio 8-4-04 Reordenar las columnas
**(3)** Escribir:

- `reordenada`, que recibe una lista con los nombres de las columnas de una tabla en otro orden, y
  la tabla, y devuelve la tabla con ese esquema y cada fila en ese orden; si algún nombre no es una
  columna de la tabla, el símbolo `columna-inexistente`; si todos lo son pero a la lista le falta
  alguna columna, el símbolo `faltan-columnas`;
- `proyeccion-en-orden`, como `reordenada`, pero la lista puede nombrar solo algunas columnas: la
  tabla con las columnas nombradas, en el orden de la lista, y sin las otras; si algún nombre no es
  una columna, `columna-inexistente`.

Se supone que la lista no repite ningún nombre. Reordenada a `(barrio numero nombre)`, la primera
fila de los socios del barrio es `(candioti 1 "Ana Lucero")`. Explicar en qué se diferencia
`proyeccion-en-orden` de `proyeccion-de-columnas` del ejercicio 8-4-01, y decidir cuál de las dos
funciones de este ejercicio conviene escribir primero, para usarla en la otra.

<small>Fuentes: HtDP2e-ej-409. Basado en el ejercicio de *How to Design Programs* que reordena las
columnas de una base y pregunta qué cambia si la lista nombra menos columnas o nombres que no son
columnas; con datos propios.</small>
:::

[Solución del ejercicio 8-4-04](./soluciones-8-4.md#ejercicio-8-4-04)
