# Práctica de la sección 9.2

Ejercicios de la sección «[9.2 Libres y ligadas](./seccion-9-2.md)» del [capítulo 9](./index.md).
El marcado con ★, «Libres y ligadas», es la segunda etapa del proyecto y está en el texto de la
sección. Los de esta página son variaciones y ampliaciones de la etapa, ordenadas por dificultad: no
hacen falta para seguir con el proyecto, y quedan fuera del tiempo de la semana. Si sobra tiempo,
**9-2-02** es el que más enseña, unos treinta minutos: es la tabla del ejercicio 2 de los
parciales. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-9-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae la interfaz de los términos del ejercicio 6-4-06 y las funciones de conjuntos de la
sección 3.8 (`pertenece?`, `agregado`, `sin-todos`, `union`). Los que las usan traen también las
funciones de la etapa 9.2, en su solución de referencia. Verificar prueba cada función con términos
fijos y con las tres colecciones de términos del capítulo.

## Dificultad (1)

::: ejercicio 9-2-04 Combinadores y términos cerrados
**(1)** Un término es **cerrado**, o un **combinador**, si no tiene variables libres (sección 6.4).

**A.** Escribir `cerrado?`.

**B.** El bloque trae `tabla-de-terminos`, una lista de filas `(nombre termino)` con los combinadores
de la sección 6.7 y algunos términos de la sección 6.6. Al copiarla, algunos términos se escribieron
con un error, y dejaron de ser cerrados. Escribir `nombres-de-cerrados`, que recibe una tabla así y
devuelve los nombres de sus términos cerrados, en el orden de la tabla. ¿Cuáles de la tabla del
bloque tienen un error?

**C.** Escribir `clausura`, que cierra un término: le pone delante una λ por cada variable libre,
en orden alfabético, de modo que la primera en el orden es la λ de más afuera.
`(clausura '((x z) y))` es `(λ x (λ y (λ z ((x z) y))))`, y la clausura de un término cerrado es el
mismo término.

El bloque trae `libres`, de la etapa 9.2, y `nombre-anterior?`, del ejercicio 3-9-14, para ordenar
con `sort`.

<small>Ejercicio propio del curso, sobre la tabla de los combinadores de la sección 6.7.</small>
:::

[Solución del ejercicio 9-2-04](./soluciones-9-2.md#ejercicio-9-2-04)

## Dificultad (2)

::: ejercicio 9-2-02 La tabla de apariciones
**(2)** El ejercicio 2 de los parciales pide, para un término, una tabla con la cantidad de
apariciones libres y ligadas de cada variable.

**A.** Escribir `marcado`, que devuelve el término con cada aparición de una variable `x` cambiada
por `(libre x)` o por `(ligada x)`. Las λ y las aplicaciones quedan donde estaban, con sus partes
marcadas. El resultado **no es un término**: `(libre x)` se leería como una aplicación de la
variable `libre`.

```scheme sin-ejecutar
(marcado '(λ x (x y)))        ; ⇒ (λ x ((ligada x) (libre y)))
```

**B.** Escribir `tabla-de-apariciones`, que devuelve una fila `(x libres ligadas)` por cada
variable que aparece en el término, con las dos cantidades, y las filas en orden alfabético. Como
en la sección, el parámetro de una λ no es una aparición: en $\lambda x.y$, la única fila es la de
$y$. La cátedra sí cuenta ese lugar, como una ocurrencia ligada: su tabla tiene, entre las ligadas
de cada variable, una más por cada λ que la liga.

```scheme sin-ejecutar
(tabla-de-apariciones '((λ x (y x)) (λ y (x y))))   ; ⇒ ((x 1 1) (y 1 1))
(tabla-de-apariciones '((x y) (x z)))               ; ⇒ ((x 2 0) (y 1 0) (z 1 0))
```

El bloque trae los constructores de los términos, `sin-repetidos` del ejercicio 3-8-01 y
`nombre-anterior?`, para ordenar con `sort`.

<small>Fuentes: HtDP2e-ej-515. *How to Design Programs* pide marcar cada aparición como libre o
ligada; la tabla, en el formato `((x 1 2) (y 0 1))`, es la del inciso b del ejercicio 2 de los
parciales de la cátedra, que el ejercicio 6-5-02 acredita.</small>
:::

[Solución del ejercicio 9-2-02](./soluciones-9-2.md#ejercicio-9-2-02)

::: ejercicio 9-2-03 Libres sobre otra representación
**(2)** El ejercicio 6-4-07 representó los términos con listas etiquetadas: una variable es
`(var x)`, una abstracción `(abs x M)`, con el parámetro como un símbolo suelto, y una aplicación
`(apl M N)`.

**A.** Escribir la interfaz de los términos para esa representación: `variable?`, `abstraccion?`,
`aplicacion?`, `nombre-de-variable`, `parametro-de`, `cuerpo-de`, `operador-de`, `operando-de`,
`crea-variable`, `crea-abstraccion` y `crea-aplicacion`.

**B.** Escribir `etiquetado`, que recibe un término de la sección 6.4 y devuelve el mismo término
etiquetado, y `sin-etiquetas`, que hace el camino inverso. `etiquetado` no puede usar la interfaz de
6.4, porque sus nombres ahora son los de la representación nueva: lee la lista directamente, como
`texto-del-termino`.

```scheme sin-ejecutar
(etiquetado '(λ x (x y)))                       ; ⇒ (abs x (apl (var x) (var y)))
(sin-etiquetas '(abs x (apl (var x) (var y))))  ; ⇒ (λ x (x y))
```

El bloque trae, sin cambiar una letra, las funciones de la etapa 9.2. Verificar corre con términos
etiquetados las pruebas de la etapa: si la interfaz está bien, `libres` y `ligadas` dan las mismas
respuestas que con la representación de 6.4.

<small>Fuentes: HtDP2e-ej-516. *How to Design Programs* pide rehacer la búsqueda de las no declaradas
sobre otra representación de los términos.</small>
:::

[Solución del ejercicio 9-2-03](./soluciones-9-2.md#ejercicio-9-2-03)
