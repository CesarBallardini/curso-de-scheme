# Práctica de la sección 4.3

Ejercicios de la sección «[4.3 Árboles binarios de búsqueda](./seccion-4-3.md)» del
[capítulo 4](./index.md). El marcado con ★, «¿Es un árbol binario de búsqueda?», está en el texto de
la sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la
semana: el recorrido sugerido es **4-3-03**, **4-3-02** y **4-3-07**, unos veinticinco minutos en
total. El resto es práctica optativa, con solución y pruebas. Las soluciones, explicadas paso a
paso, están en la [página de soluciones](./soluciones-4-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un árbol de búsqueda es un árbol binario de la sección 4.2,
la lista `(valor izq der)` o el árbol vacío, que se usa a través de la barrera: `arbol-vacio`,
`arbol-vacio?`, `crea-arbol`, `crea-hoja`, `arbol-raiz`, `arbol-izq` y `arbol-der`, que los
ejercicios dan ya escritos. Sus valores son números, sin repetidos, y se comparan con `=` y `<`.
Verificar repite algunas pruebas con `nil` como árbol vacío. Algunos ejercicios guardan otros
valores (palabras con su cuenta, libros) o admiten repetidos, y el enunciado lo dice.

## Dificultad (1)

::: ejercicio 4-3-02 El menor elemento
**(1)** Escribir `menor-abb`, el menor valor de un árbol de búsqueda **no vacío**, y `mayor-abb`, el
mayor. Ninguna de las dos necesita mirar todo el árbol. Con el árbol vacío no hay menor ni mayor: no
se piden.

<small>Fuentes: CA-8.1.</small>
:::

[Solución del ejercicio 4-3-02](./soluciones-4-3.md#ejercicio-4-3-02)

::: predecir 4-3-03 El mismo conjunto, otros árboles
**(1)** Los mismos seis números, 3, 5, 8, 10, 13 y 15, insertados en un árbol vacío con `insertado`
del ejemplo 4-3-insertar, uno por uno y en cuatro órdenes distintos, dan cuatro árboles de búsqueda
distintos. Escribir cada árbol como dato, a mano, y después compararlos.

<small>Fuentes: 61A-L6.3.</small>
:::

[Solución del ejercicio 4-3-03](./soluciones-4-3.md#ejercicio-4-3-03)

## Dificultad (2)

::: ejercicio 4-3-04 La suma del camino de búsqueda
**(2)** Escribir `suma-del-camino`, que busca un número en un árbol de búsqueda y devuelve la suma
de los valores de todos los nodos que la búsqueda compara con él, el suyo incluido; si el número no
está, devuelve `#f`. En el árbol de la sección, buscar el 4 pasa por el 8, el 3, el 6 y el 4, y la
suma es 21.

<small>Fuentes: USM-T4-3.</small>
:::

[Solución del ejercicio 4-3-04](./soluciones-4-3.md#ejercicio-4-3-04)

::: ejercicio 4-3-05 Un diccionario de palabras
**(2)** Para contar cuántas veces aparece cada palabra de un texto, se guardan **entradas**
`(palabra . cuenta)` en un árbol de búsqueda ordenado por la palabra con `string<?`. El texto llega
como una lista de cadenas. Con `crea-entrada`, `entrada-palabra`, `entrada-cuenta` e `inorden`, que
están escritas:

- **A.** Escribir `contada`, el árbol con una palabra contada una vez más: si ya estaba, su entrada
  suma uno; si no, entra con cuenta 1. Devuelve un árbol nuevo.
- **B.** Escribir `cuentas`, la lista de las entradas de una lista de palabras, en orden alfabético.
  Las palabras se insertan en el orden de la lista, así que la primera queda en la raíz.
- **C.** Escribir `contada-sin-mayusculas` y `cuentas-sin-mayusculas`, para las que `"Sol"` y `"sol"`
  son la misma palabra, con `string-ci=?` y `string-ci<?`. La entrada conserva la forma de la
  primera aparición.

Por ejemplo, `(cuentas '("la" "casa" "de" "la" "abuela"))` es
`(("abuela" . 1) ("casa" . 1) ("de" . 1) ("la" . 2))`.

<small>Fuentes: TSPL-12.4-ej1, TSPL-12.4.1, TSPL-12.4.5.</small>
:::

[Solución del ejercicio 4-3-05](./soluciones-4-3.md#ejercicio-4-3-05)

::: ejercicio 4-3-06 Todos los registros con una clave
**(2)** Una biblioteca guarda registros `(libro título año)` en un árbol de búsqueda ordenado por
año. Puede haber varios libros del mismo año, así que el invariante es más débil que el de la
sección: en cada nodo, los años del izquierdo son menores **o iguales** que el de la raíz, y los del
derecho, mayores o iguales. Los nodos se comparan solo con `comparacion-de-anios`, que ya está
escrita y devuelve uno de los símbolos `<`, `=` o `>`, según el año buscado sea menor, igual o mayor que el año del libro.

- **A.** Escribir `libros-del-anio`, la lista de los libros de un año, en preorden (cada nodo antes
  que sus subárboles, el izquierdo antes que el derecho), con `append`.
- **B.** Escribir `libros-del-anio-sobre`, que pone esos mismos libros delante de una lista `resto`,
  sin `append`, como `preorden-sobre` de la sección 4.2.

<small>Fuentes: CA-ej-bst-list-by-key, CA-8.3, MIC-ej-arboles-de-registros.</small>
:::

[Solución del ejercicio 4-3-06](./soluciones-4-3.md#ejercicio-4-3-06)

::: ejercicio 4-3-07 El sucesor
**(2)** El **sucesor** de un número `x` en un árbol de búsqueda es el menor de sus valores que es
mayor que `x`; `x` no tiene por qué estar en el árbol. Si ningún valor es mayor, `sucesor` devuelve
un valor `defecto` dado. Completar los tres huecos de `sucesor`. En el árbol de la sección, el
sucesor del 6 es el 8, el del 7 también, y el 15 no tiene.

<small>Fuentes: CA-8.30.</small>
:::

[Solución del ejercicio 4-3-07](./soluciones-4-3.md#ejercicio-4-3-07)

::: ejercicio 4-3-08 Cuántos hay entre dos cotas
**(2)** En un árbol de búsqueda **con repetidos**, los valores menores que la raíz están a la
izquierda, y los mayores o iguales, a la derecha; `lista->abb` arma uno así desde una lista. Escribir
`cantidad-entre`, la cantidad de valores `v` del árbol con `inf` ≤ `v` ≤ `sup`, contando cada
repetido. No tiene que bajar a un subárbol donde no puede haber ninguno: Verificar lo comprueba con
árboles que esconden, en el lado que no hay que mirar, algo que no es un número.

<small>Fuentes: CA-8.31.</small>
:::

[Solución del ejercicio 4-3-08](./soluciones-4-3.md#ejercicio-4-3-08)

::: ejercicio 4-3-09 Un árbol de altura mínima
**(2)** Con `primeros`, `sin-los-primeros` e `inorden`, que están escritas:

- **A.** Escribir `lista-ordenada->abb`, el árbol de búsqueda de altura mínima con los elementos de
  una lista ordenada sin repetidos. La raíz es el elemento del medio, el de la posición
  `(quotient n 2)` contando desde 0, si la lista tiene `n` elementos; los anteriores forman el
  subárbol izquierdo y los posteriores el derecho, armados de la misma manera.
- **B.** Escribir `abb-de-altura-minima`, un árbol de búsqueda con los mismos valores que uno dado,
  y altura mínima.

<small>Fuentes: CA-8.12, CA-8.13, C211-24-lab12a, TFP-ej-treesort.</small>
:::

[Solución del ejercicio 4-3-09](./soluciones-4-3.md#ejercicio-4-3-09)

## Dificultad (3)

::: ejercicio 4-3-10 Los elementos entre dos cotas, ordenados
**(3)** Escribir `entre-cotas-sobre`, que pone los valores `v` de un árbol de búsqueda con
`inf` ≤ `v` ≤ `sup`, de menor a mayor, delante de una lista `resto`, y `entre-cotas`, la lista
ordenada de esos valores. Sin `append` y sin bajar a un subárbol donde no puede haber ninguno.

<small>Fuentes: CA-8.32.</small>
:::

[Solución del ejercicio 4-3-10](./soluciones-4-3.md#ejercicio-4-3-10)

::: ejercicio 4-3-11 Borrar un elemento
**(3)** Escribir `sin-elemento`, el árbol de búsqueda sin un valor dado, devuelto nuevo; si el valor
no está, el árbol queda igual. Al quitar un nodo:

- si no tiene hijo izquierdo, su lugar lo ocupa su subárbol derecho;
- si no tiene hijo derecho, lo ocupa el izquierdo;
- si tiene los dos, su valor se reemplaza por el menor del subárbol derecho, que se quita de ese
  subárbol.

Hace falta `menor-abb`, la del ejercicio 4-3-02.

<small>Fuentes: TEC-T1-2.7.</small>
:::

[Solución del ejercicio 4-3-11](./soluciones-4-3.md#ejercicio-4-3-11)

::: ejercicio 4-3-12 Árboles rojinegros
**(3)** Un árbol de búsqueda construido desde una lista ordenada es una cadena. Un **árbol
rojinegro** lo evita: cada nodo tiene un color, rojo o negro, y la inserción reacomoda unos pocos
nodos para mantener tres invariantes, que garantizan que ningún camino de la raíz a un árbol vacío es más del
doble de largo que otro. Aquí un nodo se escribe `(color valor izq der)`, con su propia barrera, y
el árbol vacío cuenta como negro. Un árbol es rojinegro si:

1. la raíz es negra;
2. ningún nodo rojo tiene un hijo rojo;
3. todos los caminos de la raíz a un árbol vacío pasan por la misma cantidad de nodos negros.

- **A.** Escribir `rojinegro?`, que comprueba los tres invariantes de color (el orden de los valores
  no se pide). Conviene escribir antes `sin-rojos-seguidos?`, y `altura-negra`, la cantidad de
  negros de cada camino, o `#f` si no es la misma en todos.
- **B.** Insertar. `insertado-en-rojo` es la inserción de siempre, pero el nodo nuevo es rojo y cada
  nodo del camino se rearma con `balanceado` en lugar de `crea-rn`. `balanceado` arregla un nodo
  negro con un hijo rojo que tiene, a su vez, un hijo rojo: según de qué lado estén el hijo y el
  nieto, hay cuatro casos. El primero está escrito, y los otros tres dan la misma forma, un nodo
  rojo con dos hijos negros. `insertado-rn` pinta de negro la raíz al final, y también está escrita.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  label="el primer caso, antes y después"
  labelloc=b
  z [label="30"]
  y [label="20", style=dashed]
  x [label="10", style=dashed]
  vz [style=invis]
  vy [style=invis]
  z -> y
  z -> vz [style=invis]
  y -> x
  y -> vy [style=invis]
  y2 [label="20", style=dashed]
  x2 [label="10"]
  z2 [label="30"]
  y2 -> x2
  y2 -> z2
}
```

En el dibujo, los nodos rojos tienen el borde de trazos.

<small>Fuentes: CA-ej-red-black-insert, CA-13.15, CA-13.35.</small>
:::

::: predecir 4-3-12 Árboles rojinegros
**C.** Escribir a mano el árbol rojinegro después de cada una de seis inserciones, empezando por el
árbol vacío: 40, 20, 10, 30, 35 y 50.
:::

[Solución del ejercicio 4-3-12](./soluciones-4-3.md#ejercicio-4-3-12)
