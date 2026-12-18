# Práctica de la sección 8.1

Ejercicios de la sección «[8.1 Los registros y la base](./seccion-8-1.md)» del
[capítulo 8](./index.md). El marcado con ★, «Consultas de primer orden», es la primera etapa del
proyecto y está en el texto de la sección. Los de esta página son variaciones y ampliaciones de la
etapa, ordenadas por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del
tiempo de la semana. Si sobra tiempo, **8-1-02** y **8-1-04** son los que más enseñan, unos
cuarenta minutos entre los dos. Las soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-8-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un libro es `(codigo titulo autor anio genero)`, un socio
`(numero nombre barrio)`, un préstamo `(codigo numero salida devolucion)`, con `#f` en la
devolución mientras el libro no volvió, y la base es `(libros socios prestamos)`; todos se usan a
través de las barreras del ejemplo 8-1-biblioteca, que cada bloque trae escritas. Las bibliotecas,
sus libros y sus socios son inventados.

## Dificultad (1)

::: predecir 8-1-02 Predecir sobre la base
**(1)** Predecir el valor de cada expresión. El contexto trae las barreras, `biblioteca-del-barrio`,
`libro-de-codigo` del ejemplo y las consultas del ejercicio 8-1-01, en su solución de referencia;
`libros`, `socios` y `prestamos` son las tres listas de la base. Los libros son estos:

| Código | Título | Autor | Año | Género |
|---|---|---|---|---|
| 101 | El faro de arena | ferreyra | 1987 | novela |
| 102 | Cuentos del río Salado | ibarra | 1979 | cuentos |
| 103 | La casa de los jacarandás | ferreyra | 1995 | novela |
| 104 | Poemas para leer en el colectivo | soria | 2003 | poemas |
| 105 | Historia de un puerto | molina | 1968 | ensayo |
| 106 | Las islas de enfrente | quintana | 2011 | novela |
| 107 | Noches de laguna | ibarra | 1984 | cuentos |
| 108 | El jardín de los números | molina | 1999 | ensayo |

Los socios son Ana Lucero (1, candioti), Bruno Acosta (2, guadalupe), Carla Benítez (3, centro) y
Diego Funes (4, candioti). Los préstamos, en orden de salida:

| Libro | Socio | Salida | Devolución |
|---|---|---|---|
| 101 | 1 | 10 | 24 |
| 104 | 2 | 12 | 20 |
| 102 | 3 | 15 | 40 |
| 105 | 1 | 26 | 33 |
| 101 | 2 | 30 | 45 |
| 106 | 3 | 41 | — |
| 103 | 1 | 44 | 58 |
| 104 | 1 | 52 | — |
| 107 | 2 | 55 | 63 |
| 102 | 2 | 60 | — |

Una cadena se escribe entre comillas, como la escribe el intérprete, y un error con la palabra
`error`. Dos filas tienen una trampa: no dan error aunque deberían.
:::

[Solución del ejercicio 8-1-02](./soluciones-8-1.md#ejercicio-8-1-02)

## Dificultad (2)

::: ejercicio 8-1-03 Un almacén: lo que falta y lo que llega
**(2)** Una despensa lleva sus **existencias**: por cada artículo, la cantidad que tiene y su **punto
de pedido**, la cantidad por debajo de la cual hay que reponerlo. Una existencia es
`(articulo cantidad punto-de-pedido)`, y una **entrada** de mercadería, `(articulo cantidad)`; el
bloque trae sus barreras, `despensa` y `entradas-del-lunes`. Escribir, con recursión:

- `a-reponer`, los artículos cuya cantidad es **menor** que su punto de pedido, en el orden de la
  lista: en la despensa, `(polenta aceite)`. Los `fideos`, con 6 y punto de pedido 6, todavía no;
- `existencia-de`, la cantidad de un artículo, o `#f` si no está;
- `con-cantidad`, las existencias con otra cantidad para un artículo, sin cambiar su punto de
  pedido; si el artículo no está, las mismas existencias;
- `con-entradas`, las existencias después de sumar cada entrada a su artículo. Las entradas vienen
  en cualquier orden, un artículo puede tener varias o ninguna, y la entrada de un artículo que no
  está en las existencias se descarta. Con las del lunes, la polenta queda en 14 y el aceite en 11,
  y la sal no aparece.

Cada función devuelve una lista nueva: la despensa que se pasa no cambia. **Verificar** prueba las
cuatro con la despensa, un taller y un kiosco, con artículos que no están, entradas repetidas y
listas vacías.

<small>Fuentes: MIC-ej-secuencias-de-registros, MIC-9.3.vi, FRSF-recup-2C2024-almacenes. Basado en
los registros de existencias de Michaelson (*An Introduction to Functional Programming through
Lambda Calculus*, cap. 9), sin efectos y con datos propios.</small>
:::

[Solución del ejercicio 8-1-03](./soluciones-8-1.md#ejercicio-8-1-03)

::: ejercicio 8-1-04 Prestar y devolver
**(2)** Escribir tres funciones que devuelven un registro o una base nuevos, sin cambiar los que
reciben:

- `prestamo-devuelto`, que recibe un préstamo y un día, y devuelve el mismo préstamo con ese día
  de devolución;
- `con-prestamo`, que recibe un código, un número de socio, un día y una base, y devuelve la base
  con un préstamo nuevo, abierto, **al final** de la lista de préstamos. Si el libro ya está
  prestado, devuelve el símbolo `ya-estaba-prestado`. Se supone que el libro y el socio están en la
  base;
- `con-devolucion`, que recibe un código, un día y una base, y devuelve la base con el préstamo
  abierto de ese libro devuelto ese día; los demás préstamos quedan como estaban, en el mismo orden.
  Si el libro no tiene un préstamo abierto, devuelve el símbolo `no-estaba-prestado`.

El bloque trae las barreras, las dos bases y `prestamo-abierto?`, `prestamos-abiertos` y `prestado?`
del ejercicio 8-1-01. En la base del barrio, `(con-devolucion 101 70 biblioteca-del-barrio)` es
`no-estaba-prestado`, porque el 101 volvió el día 45. **Verificar** mira la base nueva con las
consultas del ejercicio 8-1-01 y comprueba que la vieja no cambió.
:::

[Solución del ejercicio 8-1-04](./soluciones-8-1.md#ejercicio-8-1-04)
