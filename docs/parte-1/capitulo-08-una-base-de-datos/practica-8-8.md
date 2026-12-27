# Práctica de la sección 8.8

Ejercicios de la sección «[8.8 Índices por clave](./seccion-8-8.md)» del [capítulo 8](./index.md).
La etapa es optativa y no tiene ★: su línea principal es **8-8-01**, unos treinta y cinco minutos,
que escribe las operaciones del índice. El **8-8-02** carga una base entera en los dos índices y
cuenta comparaciones, y queda fuera del tiempo de la semana. Los dos son de dificultad (2). Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-8-8.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Un índice es un registro `(crea-indice comparacion clave arbol)`, con `indice-comparacion`,
`indice-clave` e `indice-arbol`, y `indice-vacio` da uno sin registros. Su árbol es un árbol
rojinegro `(color valor izq der)` de 4-3-12, ordenado por la clave de cada registro, y su
comparación devuelve `<`, `=` o `>`. Cada bloque trae escrito, marcado como dado, lo que hace falta
del ejemplo 8-8-indices y de las etapas anteriores. **Verificar** prueba con la base del barrio, la
escolar y una tercera que no se ve, y compara lo que da el índice con lo que da `filtrar` sobre la
lista de libros: los registros de una clave pueden salir en cualquier orden.

## Dificultad (2)

::: ejercicio 8-8-01 Insertar y recuperar
**(2)** El bloque trae lo del ejemplo, con la búsqueda de un camino, `registro-de-clave-en-arbol`, y
los dos índices del barrio, `por-titulo` y `por-autor`. Escribir:

- `con-registro`, que recibe un registro y un índice y devuelve el índice nuevo, con el registro
  agregado con la inserción rojinegra dada, `insertado-rn-por-clave`. La comparación y la clave
  salen del índice, y el índice nuevo tiene las mismas;
- `registro-de-clave`, un registro del índice cuya clave es `k`, el que encuentra la búsqueda de un
  camino, o `#f` si no hay ninguno;
- `registros-de-clave-sobre`, que recibe la comparación, la clave, `k`, un árbol y una lista
  `resto`, y devuelve los registros del árbol cuya clave es `k` puestos delante de `resto`, sin
  `append`: cada registro se agrega con un `cons`. Con `<` están en el subárbol izquierdo, con `>`
  en el derecho, y con `=` en los dos;
- `registros-de-clave`, todos los registros del índice cuya clave es `k`, en cualquier orden.

`(registros-de-clave 'ferreyra por-autor)` da los dos libros de Ferreyra, aunque uno quedó a la
izquierda del otro al rebalancear, y `(registros-de-clave 'borges por-autor)`, la lista vacía.

<small>Fuentes: CA-13.25, CA-13.26, CA-13.23. La inserción en un diccionario de *Concrete
Abstractions*, que en el libro modifica el árbol, aquí devuelve el índice nuevo; la recuperación de
un diccionario, que en el libro devuelve todos los registros de la clave y aquí es
`registros-de-clave` (`registro-de-clave`, que devuelve uno solo, es propio); y la recuperación en
el árbol de todos los registros de una clave con un parámetro «sobre» en lugar de `append` (véase
4-3-06).</small>
:::

[Solución del ejercicio 8-8-01](./soluciones-8-8.md#ejercicio-8-8-01)

::: ejercicio 8-8-02 Cargar la base en dos índices
**(2)** El bloque trae lo del ejemplo, los plegados de la sección 5.6 y la solución de 8-8-01.
Escribir:

- `con-registros`, el índice con todos los registros de una lista agregados, con un plegado y sin
  recursión explícita; e `indice-por-titulo` e `indice-por-autor`, que reciben una base y devuelven
  el índice de sus libros por título, con `comparacion-de-cadenas`, y por autor, con
  `comparacion-de-simbolos`;
- tres funciones que cuentan cuántas veces se llama a la comparación:
  - `comparaciones-del-primero`, las de `registro-de-clave`: en el árbol vacío, 0; si no, 1 por la
    raíz, más las del subárbol izquierdo si la comparación da `<`, las del derecho si da `>`, y
    nada más si da `=`;
  - `comparaciones-de-todos`, las de `registros-de-clave`: en el árbol vacío, 0; si no, 1 por la
    raíz, más las del izquierdo con `<`, las del derecho con `>`, y las de los dos con `=`;
  - `comparaciones-en-la-lista`, que recibe `k`, la comparación, la clave y una lista, y cuenta las
    de buscar en la lista, registro por registro, el primero con la clave `k`: una por registro
    mirado, hasta ese inclusive, o una por registro si no hay ninguno.

Los dos índices pueden cargarse en cualquier orden: el árbol cambia, y lo que devuelven no. En el
barrio, el primer libro de `molina` es el quinto de la lista, y uno de sus libros está en la raíz
del índice por autor: cinco comparaciones contra una.

<small>Fuentes: CA-13.27. La carga de la base de películas en sus dos diccionarios, que en *Concrete
Abstractions* usa `for-each` por su efecto, aquí con un plegado que devuelve el índice; las cuentas
de comparaciones, propias.</small>
:::

[Solución del ejercicio 8-8-02](./soluciones-8-8.md#ejercicio-8-8-02)
