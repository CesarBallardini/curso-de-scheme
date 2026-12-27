---
prev:
  text: "3.3 Concatenar"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-3
next:
  text: "3.5 Transformar y filtrar elemento a elemento"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-5
---

# 3.4 Reducir

Muchas preguntas sobre una lista se contestan con un solo valor: cuánto suman los gastos del mes,
cuántos alumnos aprobaron, cuál fue la nota más baja. Una función que recorre la lista y la resume
en un valor es una **reducción**: la lista entera se reduce a un número, a un booleano, a una
cadena. La sección 1.8 escribió las dos primeras, la suma y el máximo, y la tabla de moldes de la
sección 3.1 les puso nombre: el molde «acumular» y el molde «máximo». Esta sección los mira de
cerca, con una pregunta que hasta ahora se respondía sin pensarla: ¿qué tiene que devolver una
reducción cuando la lista es vacía?

## Tres reducciones con la misma forma

La suma de una lista, su largo y su producto se escriben con la plantilla de la sección 3.1, y las
tres quedan casi iguales:

::: ejemplo 3-4-producto el molde «acumular»: la suma, el largo y el producto
<small>Fuentes: ML-3-ej3, ML-3.33, ML-3.34, ML-3.7, ML-3.8, TLS-mandamiento-5, FRSF-guia2-ej2,
PDR-RES-001, PDR-RES-002, UA-T2-2.8, HtDP2e-ej-137, FRBA-G4-L1, CS2500-S23-Lab5-2,
CS2500-S23-Lab5-mp4, C211-24-Lec13, CS017-F07-HW3, CS017-F07-Lab03, DP-3.2-2, DP-5.2-8.</small>
:::

`suma` es `suma-de-lista`, de la sección 1.8, con un nombre más corto, y `producto` es su
`producto-de-lista`. Puestas lado a lado con `largo`, las tres funciones solo difieren en dos
lugares:

| Función | Para la vacía | Para un `cons` |
|---|---|---|
| `suma` | 0 | `(+ (car l) (suma (cdr l)))` |
| `largo` | 0 | `(+ 1 (largo (cdr l)))` |
| `producto` | 1 | `(* (car l) (producto (cdr l)))` |

- **Lo que cambia y lo que no.** Lo demás, la pregunta `null?` y la llamada con `(cdr l)`, sale de
  la definición de lista y no del problema. Por eso las plantillas de dos funciones distintas sobre listas coinciden: la plantilla
  depende del dato que se recorre, y lo que cambia de un problema a otro es solo cómo se llenan sus
  huecos. `largo` usa la plantilla sin mirar el `car`: cada elemento cuenta 1, sea cual sea.
- **Pensar en una capa.** Para escribir el caso de un `cons` no hace falta seguir la recursión hasta
  el fondo. Se acepta que `(producto (cdr l))` ya es el producto del resto, y la única pregunta es
  qué hacer con el primero: multiplicarlo por ese producto. Es la confianza en la recursión de la
  sección 1.8, que *Concrete Abstractions* llama pensar en una sola capa de la cadena de papel.
- **La traza.** Las multiplicaciones quedan pendientes mientras se baja, y se hacen a la vuelta:

  ```text
  (producto '(4 7 2))
  = (* 4 (producto '(7 2)))
  = (* 4 (* 7 (producto '(2))))
  = (* 4 (* 7 (* 2 (producto '()))))
  = (* 4 (* 7 (* 2 1)))
  = 56
  ```

  La primera multiplicación que se hace es la de más adentro, `(* 2 1)`: el valor del caso base es
  el primer número que entra en la cuenta.
- **Por qué 1 y no 0.** Con 0 en el caso base, la multiplicación de más adentro sería `(* 2 0)`, y
  el 0 arrastraría a todas las demás: `producto-con-cero`, en el archivo, vale 0 con cualquier
  lista. El caso base tiene que ser un valor que **no cambie nada** al operarlo con otro: para `*`,
  el 1, porque `(* x 1)` es `x`; para `+`, el 0, porque `(+ x 0)` es `x`. Ese valor es el
  **neutro** de la operación.

*The Little Schemer* lo dice en su quinto mandamiento: al construir un valor con `+`, la línea que
termina la recursión devuelve 0; con `*`, devuelve 1; con `cons`, devuelve `'()`. La regla vale
para cualquier operación que combine:

| Operación que combina | Valor del caso base | Una reducción con ella |
|---|---|---|
| `+` | `0` | `suma`, `largo` |
| `*` | `1` | `producto` |
| `cons` | `'()`, que no es un neutro: es la lista a la que todavía no se le antepuso nada | `copia`, de la sección 1.8 |
| `concatenada` | `'()` | `aplanada-un-nivel`, del ejercicio 3-3-01 |
| `and` | `#t` | ¿son todos verdaderos? |
| `or` | `#f` | ¿alguno es verdadero? |
| `string-append` | `""` | todas las cadenas, pegadas |

Las tres últimas filas son ejercicios de la práctica. Hay una segunda razón para elegir el neutro, y
es una ley: reducir una lista concatenada tiene que dar lo mismo que reducir cada parte y combinar
los dos resultados. `(suma (append a b))` es `(+ (suma a) (suma b))`, y el archivo lo comprueba.
Si `a` es la vacía, la ley dice que `(suma b)` es `(+ (suma '()) (suma b))`, y eso solo es cierto
si `(suma '())` vale 0. La respuesta para la vacía no se elige a gusto: la decide la operación.

::: actividad Las primitivas también lo saben
`+`, `*`, `append` y `string-append` aceptan cualquier cantidad de argumentos, y `and` y `or`,
cualquier cantidad de expresiones. ¿Qué devuelve cada una con **ninguno**? Predecir los seis
valores antes de ejecutar el bloque.

```scheme
(+)
(*)
(and)
(or)
(append)
(string-append)
```
:::

Las respuestas son `0`, `1`, `#t`, `#f`, `()` y `""`: cada primitiva devuelve su neutro, por la
misma razón que la reducción. El informe R5RS da las cuatro primeras como ejemplos (secciones 4.2.1
y 6.2.5).

- **Una variación: ¿un solo elemento?** `un-solo-elemento?`, al final del archivo, no es una
  reducción: no necesita recorrer la lista. `(= (largo l) 1)` daría la misma respuesta, pero
  contaría todos los elementos de una lista de mil para responder `#f`. Alcanza con mirar si hay un
  primer par y si su `cdr` es la vacía.

Para probar una variante: escribir la traza de `(suma '(4 7 2))` y compararla con la de
`producto`; predecir qué devuelve `producto-con-cero` con la lista vacía, y por qué es el único caso
en que acierta.

::: haskell
En Haskell, las ecuaciones de `producto` son las mismas dos, una por caso, y la firma dice que
recibe una lista de números y devuelve un número. El Prelude la trae con el nombre `product`, junto
con `sum`, `and` y `or`, que son las otras reducciones de la tabla.

```haskell
producto :: [Integer] -> Integer
producto []     = 1
producto (x:xs) = x * producto xs
```

En ML se escribe con `fun` y una barra entre los casos:
`fun producto [] = 1 | producto (x :: xs) = x * producto xs`.
:::

## Contar los que cumplen

Contar es una suma en la que cada elemento aporta 1 o 0, según cumpla o no una condición. La suma de
siempre, con una pregunta en el medio:

::: ejemplo 3-4-contar cuántos cumplen una condición
<small>Fuentes: TLS-occur, CA-7.6, C311-F15-a1-4, CS2500-S23-HW5-1b, MIC-9.3.i-iii.</small>
:::

- **`apariciones`, con tres casos.** Una lista vacía no tiene ninguna aparición de nada: 0. Si el
  primero es `x`, la cuenta es 1 más las apariciones en el resto; si no, solo las del resto. El
  `cond` tiene una cláusula por cada una de esas respuestas, y compara con `equal?`, como
  `pertenece?` de la sección 3.2, para que valga con símbolos, números, cadenas y listas.
- **`cantidad-de-pares`, con la pregunta adentro.** La misma idea, escrita de otra manera: siempre
  se suma, y el `if` decide si lo que se suma es 1 o 0. Las dos formas dan lo mismo; la de
  `apariciones` hace visible que el elemento que no cumple **no suma nada**, y la de
  `cantidad-de-pares`, que el 0 que se suma es el neutro.
- **Las pelotas, otra vez.** La lista de pelotas de la sección 3.1 vuelve, con la promesa de contar
  las que están dentro de la mesa. `cantidad-en-la-mesa` tiene la forma de `apariciones`, y la
  pregunta sobre cada pelota es `en-la-mesa?`, que ya estaba escrita: la plantilla de la lista
  llama a la de la pelota, como en `todas-en-la-mesa?`.
- **Contar no es buscar.** `(apariciones x l)` es mayor que 0 exactamente cuando `(pertenece? x l)`
  es `#t`. Pero `pertenece?` deja de mirar en cuanto encuentra a `x`, y `apariciones` recorre siempre
  la lista entera: para saber cuántas veces aparece algo, no hay otra manera.

Para probar una variante: escribir `cantidad-a-la-izquierda`, que cuenta las pelotas cuya `x` es
menor que 100, sin mirar si están en la mesa; predecir `(apariciones '(1 2) '((1 2) 1 2))`.

## Listas no vacías

El promedio de una lista es su suma dividida por su largo. ¿Y el promedio de la vacía? No tiene
ninguno: no hay un número que sea el promedio de ningún número. Ahora no hay un neutro que elegir, y
la pregunta es qué hacer con un caso que no tiene respuesta.

::: ejemplo 3-4-no-vacias el promedio y las listas no vacías
<small>Fuentes: HtDP2e-ej-143, HtDP2e-ej-144, HtDP2e-ej-146, HtDP2e-ej-148, PDR-RES-006.</small>
:::

El archivo muestra tres salidas:

1. **Dejar que falle.** `promedio` divide `(suma '())` por `(largo '())`, 0 por 0, y la división da
   un error. Es correcto, porque no hay respuesta, pero el error nombra una división y no el
   promedio: quien lo lee tiene que deducir qué ocurrió.
2. **Devolver otra cosa.** `promedio-o-falso` pregunta primero por la vacía y devuelve `#f`, un valor
   que no es un número. La firma lo dice: `numero o #f`. Quien la llama tiene que mirar qué le
   devolvieron antes de usarlo, como con `member` en la sección 3.2.
3. **Pedir en el contrato una lista no vacía.** Es la precondición de la sección 2.8: la función
   no promete nada para la vacía, y quien la llama se compromete a no pasársela.

La tercera salida tiene su propia **definición de datos**. Una lista no vacía es `(list x)`, una
lista de un solo elemento, o `(cons x l)`, con `l` otra lista no vacía. El caso base ya no es la
vacía, sino la lista de un elemento, y la plantilla lo reconoce mirando el `cdr`:

```scheme sin-ejecutar
(define (f l)
  (if (null? (cdr l))
      ... (car l) ...
      ... (car l) ... (f (cdr l)) ...))
```

- **`cantidad`** sigue esa plantilla: una lista de un elemento tiene 1, y una más larga, 1 más que
  su resto. **`suma-de-no-vacia`** devuelve el único elemento en el caso base. Con las dos,
  `promedio-de-no-vacia` nunca divide por 0. La firma usa `(lista-no-vacia-de numero)` para que el
  contrato se lea sin el comentario.
- **Con la vacía, un error.** `(cantidad '())` pide `(cdr '())` en su primera pregunta. No es una
  falla de la función: la vacía no cumple la precondición.
- **¿Hacía falta?** `suma` y `largo` sirven sin cambios para listas no vacías, porque una lista no
  vacía también es una lista, y el archivo lo comprueba. La nueva definición no agrega poder; agrega
  un contrato más preciso.
- **El molde «máximo» ya era así.** `maximo-de-lista`, del ejemplo 1-8-maximo-con-let, tiene ese caso
  base: el máximo de una lista de un elemento es ese elemento. No podía ser de otra manera, porque
  el máximo no tiene neutro entre los números: no hay un número menor que todos los demás. El
  ejercicio 3-2-10 encontró lo mismo con `ultimo`.

¿Cuándo conviene cada definición? La de listas que pueden ser vacías es la que se usa casi siempre:
una lista de compras, de alumnos o de pelotas puede no tener nada, y una función que la recorre
tiene que responder algo. La de listas no vacías conviene cuando la pregunta **no tiene respuesta**
para la vacía, como el promedio, el máximo o el último, y es mejor decirlo en el contrato que
inventar un valor.

Para probar una variante: cambiar el caso base de `cantidad` a `((null? l) 0)` con la plantilla de
siempre, y ver que la función sigue dando lo mismo con listas no vacías y ahora también con la vacía;
predecir `(promedio '(1 2))` y `(promedio '(1.0 2))`.

El mínimo es el máximo dado vuelta:

::: ejercicio 3-4-01 El mínimo de una lista
★ **(1)** Escribir `minimo`, que devuelve el menor de los números de una lista no vacía, sin aplicar
`min` a la lista entera. Por ejemplo, `(minimo '(5 3 8))` vale 3.

<small>Fuentes: FRSF-tp3-2C2025-A-3, UA-P03-E1a, CS3-fa92-mt2-P4, ML-3.40, DP-3.2-8.</small>
:::

[Solución del ejercicio 3-4-01](./soluciones-3-4.md#ejercicio-3-4-01)

## Reducir a un par

Una reducción devuelve un valor, pero ese valor puede ser un par, y así una sola pasada calcula dos
cosas: la suma de los números pares de una lista y la de los impares, o cuántos hay de cada clase.

::: ejemplo 3-4-a-un-par dos resultados en un solo recorrido
<small>Fuentes: UA-P03-E6, NAV-9.8, MIC-ej-largo, MIC-ej-resultados-compuestos.</small>
:::

- **El par de los neutros.** `sumas-pares-e-impares` devuelve `(suma-de-pares . suma-de-impares)`.
  Para la vacía, las dos sumas valen 0, y el caso base es `(cons 0 0)`, que el intérprete escribe
  `(0 . 0)`.
- **Cada elemento cambia un lado.** Un par suma su valor a la izquierda del par del resto, y un impar
  a la derecha. Los dos auxiliares, `sumado-a-la-izquierda` y `sumado-a-la-derecha`, arman un par
  **nuevo** con un lado cambiado y el otro copiado: el par del resto no se modifica, se usa para
  armar otro.
- **Con `let`, sin auxiliares.** `cantidades-pares-e-impares` nombra `del-resto`, el par del resto,
  una vez, y lo desarma con `car` y `cdr` en cada rama. Es la manera de `maximo-de-lista`, que
  nombraba el máximo del resto para no calcularlo dos veces.
- **Por qué un solo recorrido.** Con `suma-de-pares` y `suma-de-impares` por separado, la lista se
  recorrería dos veces. El par es la manera de devolver los dos resultados de un recorrido sin
  efectos: no hay variables que cambiar, así que lo que se calcula viaja en el valor.

Para probar una variante: escribir `menor-y-mayor`, que devuelve el par del mínimo y el máximo de
una lista no vacía en una sola pasada; predecir `(sumas-pares-e-impares '(0))`.

## Lo que viene

La sección 3.5 recorre la lista de otra manera: en lugar de resumirla en un valor, devuelve otra
lista, con cada elemento transformado o solo con los que cumplen una condición. `vagones-de-carga`,
del ejercicio 3-4-10, ya tiene esa forma. Algunas reducciones de la práctica llevan un valor parcial
como argumento, como la resta sucesiva del ejercicio 3-4-17 o la tortuga del 3-4-29: la sección 3.7
convierte esa idea en el acumulador. El capítulo 5 escribe una sola función para todas las
reducciones de esta sección, que recibe la operación y su neutro como argumentos.

Ejercicios de esta sección: [Práctica 3.4](./practica-3-4.md).
