# Banco de ejercicios: ejercicios resueltos paso a paso (`programacion-drracket`)

Relevamiento de los 15 PDF de la carpeta `ejercicios-resueltos/pdf/` del repositorio
`CesarBallardini/programacion-drracket` [verificado: [res], diciembre de 2026]. Son del autor del
curso. Cada uno resuelve un problema paso a paso y después agrega soluciones alternativas más
avanzadas, así que son también el **modelo de las páginas de soluciones** del curso (ver
[parte-1.md](../parte-1.md), «Soluciones guiadas»).

Convenciones:

- Mismas nueve columnas que los demás inventarios.
- **La numeración indica la complejidad:**
  - del 001 al 100, ejercicios básicos: listas simples y recursión;
  - del 101 al 200, árboles, grafos y funciones de orden superior.
- Los ejercicios con variantes que van a secciones distintas se separan en filas (`PDR-RES-007.1`,
  `PDR-RES-101.a`).
- **Duplicados:** casi todos tienen un equivalente en MacLennan cap. 3, L-99 o las guías de FRSF. La
  columna «duplicado de» queda para el catálogo, que es el que funde los ítems.
- **Adaptaciones que pide la Parte I:**
  - valores (`⇒`) en lugar de `display`;
  - `'()` en lugar de `null`;
  - paréntesis en lugar de corchetes en `let`;
  - nombres en castellano que describen el resultado: `bintree-member?` pasa a `pertenece-al-arbol?`;
  - `filtrar` y `plegar` del capítulo 5 en lugar de `filter` y `fold`.

## Ítems

| id | descripción | tema | tipo | dif. | efectos | duplicado de | ubicación | URL |
|---|---|---|---|---|---|---|---|---|
| PDR-RES-001 | Longitud de una lista simple: el caso vacío y el caso cabeza más cola; la primitiva `length` | longitud | ejercicio resuelto | 1 | no | — | I 3.4 | [res] |
| PDR-RES-002 | Suma de los elementos de una lista, comparada con la longitud del 001 | reducir | ejercicio resuelto | 1 | no | — | I 3.4 | [res] |
| PDR-RES-003 | Pertenencia de un elemento a una lista. Se construye por pasos: primero el caso de la cabeza, después la recursión sobre la cola, al final la guarda de la lista vacía. Alternativas: una fórmula booleana con `and`/`or`; las primitivas `member`, `memv` y `memq` | pertenencia | ejercicio resuelto | 1 | no | — | I 3.2 | [res] |
| PDR-RES-004 | El enésimo elemento de una lista: primero el caso simplificado, después el error cuando la lista es corta | seleccionar | ejercicio resuelto | 1 | no | — | I 3.2 | [res] |
| PDR-RES-005 | Factorial desde su definición recurrente. Lo compara con un factorial iterativo y uno recursivo en C, y muestra los enteros grandes de Scheme. Distingue programa de proceso, y resuelve con un acumulador en recursión de cola | recursión e iteración | ejercicio resuelto | 1 | sí (`display`); versión pura: el valor | — | I 1.8 | [res] |
| PDR-RES-006 | Máximo de una lista de números: error si está vacía, y el caso de un solo elemento | reducir | ejercicio resuelto | 1 | no | — | I 3.4 | [res] |
| PDR-RES-007.1 | Invertir el primer nivel de una lista. Método en cuatro pasos (ejemplo concreto, estructura, resultado de la cola, combinación). Discute si la lista vacía se invierte o es un error | invertir | ejercicio resuelto | 2 | no | — | I 3.3 | [res] |
| PDR-RES-007.2 | Invertir en todos los niveles: la cabeza que es lista también se invierte; el `if` como expresión | listas anidadas | ejercicio resuelto | 2 | no | — | I 4.5 | [res] |
| PDR-RES-007.3 | Invertir una lista anidada en forma de cadena, `(a (b (c)))` ⇒ `(c (b (a)))`: hace falta un acumulador y un auxiliar interno que lo «ceba» | acumuladores | ejercicio resuelto | 3 | sí (`display`); versión pura: el valor | — | I 3.7 | [res] |
| PDR-RES-008 | Eliminar duplicados dejando la primera copia. Primero resuelve la variante que deja la última; después el original, con el truco del doble `reverse`. Oculta el auxiliar con `letrec`, como el «donde» de la matemática. Al final, un acumulador como lista de comprobación | conjuntos | ejercicio resuelto | 2 | no | — | I 3.8 | [res] |
| PDR-RES-009 | Reemplazar todas las apariciones de un elemento por otro: tres casos al mirar la cabeza | transformar | ejercicio resuelto | 1 | no | — | I 3.5 | [res] |
| PDR-RES-010 | Concatenar dos listas, con la lista vacía como elemento neutro. Cómo reducir un problema a uno más chico de la misma forma | concatenar | ejercicio resuelto | 1 | no | — | I 3.3 | [res] |
| PDR-RES-011 | Aplanar una lista anidada: qué es un átomo, y los tres casos | listas anidadas | ejercicio resuelto | 2 | no | — | I 4.5 | [res] |
| PDR-RES-012 | Unir dos listas como un cierre de cremallera, en una lista de pares. Qué pasa cuando una de las listas se termina antes | transformar | ejercicio resuelto | 2 | no | — | I 3.5 | [res] |
| PDR-RES-013 | ¿Es una lista prefijo de otra? Analiza los casos que sí y los que no | comparar | ejercicio resuelto | 1 | no | — | I 3.6 | [res] |
| PDR-RES-014 | ¿Es una lista sufijo de otra? Se reduce al 013 con las listas invertidas | comparar | ejercicio resuelto | 2 | no | — | I 3.6 | [res] |
| PDR-RES-101.a | Pertenencia a un árbol binario `(etiqueta izq der)`. La guarda del árbol vacío, y la versión con `and`/`or` frente a la de `if` anidados | árboles binarios | ejercicio resuelto | 2 | no | — | I 4.2 | [res] |
| PDR-RES-101.b | Pertenencia a un árbol n-ario `(etiqueta hijo …)`. Primero con `filter` y después con recursión mutua árbol/bosque, comparando cuántas evaluaciones hace cada una (`or` corta, `filter` recorre todo) | árboles n-arios | ejercicio resuelto | 2 | no | — | I 4.4 | [res] |

## Enlaces

[res]: https://github.com/CesarBallardini/programacion-drracket/tree/master/ejercicios-resueltos/pdf
