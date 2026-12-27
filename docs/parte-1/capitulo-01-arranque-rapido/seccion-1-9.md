---
prev:
  text: "1.8 Primera recursión"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-8
next:
  text: "Capítulo 2 — Funciones y transparencia referencial"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/
---

# 1.9 Otras formas

Las ocho secciones anteriores cubren casi todo el Scheme que usa la Parte I. Quedan unas pocas
piezas que no encajan en ninguna de ellas y que los capítulos siguientes dan por sabidas: una forma
especial y un procedimiento para posponer un cálculo, `delay` y `force`; dos procedimientos y tres
formas de prueba de la **biblioteca del curso**, que no es R5RS; el símbolo `λ` como un dato más; y
los caracteres que el lector de Scheme usa para escribir listas. Esta sección es un **anticipo**:
alcanza con reconocer cada pieza y saber qué hace. Cada una vuelve, con su tratamiento completo, en
el capítulo que se indica, y por eso aquí no hay nada que memorizar.

::: actividad
Evaluar a mano, con la regla de la sección 1.4, `(car (cons 'listo (car '())))`. ¿Qué ocurre, y en
qué orden se evalúan las partes? Después, imaginar que existe una forma que **no** evalúa su
argumento sino que lo guarda para más tarde, como `quote` guarda un dato. ¿Cómo se escribiría para
que la misma expresión valga `listo`, y qué haría falta para pedir el valor guardado más tarde?
:::

## Promesas: `delay` y `force`

La regla de evaluación de la sección 1.4 evalúa todos los operandos antes de aplicar el operador, y
por eso `(cons 'listo (car '()))` da un error aun cuando el `car` no se necesitara. Las formas
especiales, como `if`, son la excepción: evalúan solo lo que hace falta. R5RS agrega una forma
especial que permite **posponer** un cálculo cualquiera:

```scheme sin-ejecutar
(delay expresión)   ; una promesa de calcular la expresión, más tarde
(force promesa)     ; calcula la expresión de la promesa y devuelve su valor
```

`(delay E)` no evalúa `E`: devuelve una **promesa**, un valor que recuerda la expresión y el entorno
en que se escribió. `(force P)` evalúa la expresión de la promesa `P` y devuelve su valor. Lo
importante es lo que viene después: la promesa **guarda ese valor**, y los `force` siguientes lo
devuelven sin calcular otra vez. Una promesa se evalúa, como mucho, una vez.

::: ejemplo 1-9-promesas Promesas
<small>Ejemplo propio.</small>
:::

- **Forzar.** `(delay (* 6 7))` es una promesa de calcular 42, y el primer `force` la cumple. El
  segundo devuelve el valor guardado. En la Parte I no se puede observar la diferencia, porque no hay
  efectos que muestren cuántas veces se calculó algo: el valor es el mismo. Lo que la promesa ahorra
  es el trabajo de una cuenta cara.
- **Lo que no se fuerza no se calcula.** `(delay (car '()))` es una promesa de un cálculo que daría
  error. Como el `cons` la guarda sin forzarla, el error no ocurre: el `car` del par vale `listo`. Es
  la respuesta a la actividad. Una promesa que nadie fuerza es un cálculo que nunca se hace.
- **Un flujo.** `(cons n (delay (desde (+ n 1))))` es un par cuyo `car` es el número `n` y cuyo `cdr` es
  la promesa de calcular **el resto**. Si la promesa se evaluara de inmediato, `desde` no terminaría
  nunca; pospuesta, cada `force` produce un par más. El `car` de `(desde 1)` vale 1; forzar su `cdr`
  da el par que empieza en 2, y forzar el `cdr` de ese, el que empieza en 3. La lista de los
  naturales está **definida** entera, pero solo se **calcula** hasta donde se pide.

Para probar una variante: cambiar `desde` para que avance de 2 en 2, o pedir el cuarto elemento
encadenando un `force` más.

Una promesa no tiene una escritura útil: el intérprete del sitio la muestra como `#<<promise>>`, y
DrRacket, como `#<promise:…>`. No conviene depender de cómo se escribe: el uso de una promesa es
pasarla a `force`. Tampoco hay `promise?` en R5RS. Las secciones 6.2 y 6.3 estudian la evaluación
perezosa, los flujos y las listas infinitas.

::: haskell
En Haskell **todo** cálculo está pospuesto hasta que hace falta: no existe un `delay` porque cada
argumento ya es una promesa. `naturales = [1..]` es la lista infinita, y `take 3 naturales` calcula
solo los tres primeros. En ML (Standard ML y OCaml) la evaluación es estricta, como en Scheme, y una
promesa se escribe a mano como una función sin argumentos, `fn () => e` en Standard ML y
`fun () -> e` en OCaml, que se «fuerza» aplicándola a `()`. OCaml tiene además `lazy e` y
`Lazy.force`, que coinciden con `delay` y `force`, incluso en que guardan el valor.
:::

## La biblioteca del curso

R5RS no trae todo lo que los ejercicios necesitan, y el sitio agrega cinco nombres, disponibles en
cualquier bloque, sin cargar nada. Dos procedimientos de uso corriente y tres formas de prueba.

### `sort`

`(sort lista menor?)` devuelve una lista **nueva** con los elementos de `lista` ordenados según
`menor?`, un procedimiento de dos argumentos que responde si el primero va antes que el segundo.

::: ejemplo 1-9-ordenar Ordenar
<small>Ejemplo propio.</small>
:::

- **Con un primitivo.** `<` ordena los números de menor a mayor, y `>` de mayor a menor. Para cadenas
  y caracteres, `string<?` y `char<?`. La lista vacía se ordena sin llamar a `menor?`.
- **Con un procedimiento propio.** El criterio es cualquier procedimiento de dos argumentos.
  `mas-corta?` compara los largos de dos cadenas, y `sort` ordena por largo.
- **Estable.** Si el criterio no distingue a dos elementos, como `"pera"` y `"higo"`, que tienen el mismo
  largo, `sort` los deja en el orden en que estaban. Es una garantía del curso, y los ejercicios
  cuentan con ella.
- **No cambia el original.** `notas` sigue siendo `(7 3 9)`: `sort` construye una lista nueva.

Para probar una variante: ordenar `notas` de mayor a menor; ordenar las cuatro cadenas por su
última letra, con un criterio propio que use `string-ref` y `string-length`.

`sort` **no es R5RS**. En DrRacket, con el lenguaje «R5RS» (`#lang r5rs`) no existe, y el nombre da
`sort: unbound identifier`. Con el lenguaje Racket (`#lang racket` o `racket/base`) existe, es
estable y recibe los mismos dos argumentos en el mismo orden, así que los ejemplos de esta página
dan lo mismo allí. Racket además admite palabras clave (`#:key`), que el curso no usa. Después de esta
página, la sección 3.6 lo usa por primera vez, para comparar con el ordenamiento por inserción.

### `aleatorio`

Un número al azar es lo contrario de una función pura: dos llamadas iguales darían resultados
distintos. El curso lo resuelve con una **semilla** que se pasa de llamada en llamada. `(aleatorio
semilla n)` devuelve un par `(k . siguiente-semilla)`: `k` es un entero entre 0 y `n - 1`, y la
`siguiente-semilla` se le da a la próxima llamada.

::: ejemplo 1-9-azar Azar puro
<small>Ejemplo propio.</small>
:::

- **La misma semilla, el mismo resultado.** Las dos primeras llamadas dan `(4 . 33614)`: no hay
  estado escondido que las haga distintas. Es lo que permite probar un programa con azar.
- **Encadenar.** Para tirar de nuevo se usa la semilla que dejó la tirada anterior: `(cdr primero)`.
  Si se volviera a pasar la primera semilla, saldría el mismo número.
- **Un dado.** `(+ 1 (car (aleatorio semilla 6)))` da un número entre 1 y 6.

Para probar una variante: tirar un tercer dado con la semilla que dejó `segundo`; cambiar la
semilla inicial por 2 y comprobar que la secuencia es otra, y que se repite al ejecutar de nuevo.

Los valores concretos dependen del generador del sitio, y no hace falta saberlos: solo importa que
`k` esté en el rango y que la semilla viaje. El capítulo 3 (sección 3.7) lo usa para los problemas
de L-99 que sortean elementos.

### `probar`, `probar-aprox` y `probar-error`

Cada ejercicio tiene pruebas ocultas, que **Verificar** corre contra el código de quien lo resuelve.
Las pruebas se escriben con estas tres formas, y el capítulo 2 enseña a escribir las propias.

- `(probar descripción obtenido esperado)` pasa si el valor obtenido es `equal?` al esperado.
- `(probar-aprox descripción obtenido esperado tolerancia)` pasa si la diferencia entre los dos
  números no supera la tolerancia, que hace falta para los inexactos.
- `(probar-error descripción expresión)` pasa si evaluar la expresión da un error.

::: ejemplo 1-9-pruebas Tres pruebas
<small>Ejemplo propio.</small>
:::

Las tres escriben una línea por prueba: `✔` con su descripción si pasó, y `✘` con el valor obtenido y
el esperado si no. Como son formas especiales, un error dentro de una prueba no detiene a las
demás: cuenta como esa prueba fallida (o, en `probar-error`, como acertada). Para ver una falla,
cambiar el 25 por otro número. Estas tres formas tampoco son R5RS, y en DrRacket hay que definirlas
a mano si se quieren usar.

## El símbolo `λ` como dato

La letra griega λ es un carácter más, y `λ` es un símbolo como `x` o `ceibo`: la sección 1.2 dijo
que casi cualquier secuencia de caracteres puede ser un nombre. Citado, es un dato. La Parte I usa
esa idea en el cálculo lambda de los capítulos 6 y 9, donde los términos se guardan en listas:
`'(λ x x)` es la lista de los tres símbolos `λ`, `x` y `x`, y representa la función identidad.

::: ejemplo 1-9-lambda-como-dato λ como dato
<small>Ejemplo propio.</small>
:::

- **Un símbolo y una lista.** `'λ` vale el símbolo `λ`, y `'(λ x x)` es una lista de tres elementos,
  cuyo primero se reconoce con `eq?`, como cualquier otro símbolo. Con `car`, `caddr` y los demás
  selectores se arma o se desarma un término sin darle ningún significado.
- **Sin significado todavía.** Evaluar `(λ x x)` sin citar no es una función: `λ` no es una forma
  especial del sitio y da `variable no definida: λ`. En DrRacket, con el lenguaje Racket, `λ` es un
  sinónimo de `lambda`, y `(λ (x) x)` sí se evalúa; por eso **el código del curso escribe siempre
  `lambda`**, y `λ` aparece solo dentro de una cita, en los términos del cálculo.
- **El carácter.** `#\λ` es el carácter, el que está dentro de la cadena `"λx"`, y su código es 955.
  El intérprete del sitio escribe `#\λ` como `#\x3bb`, su número en hexadecimal, y DrRacket lo
  escribe `#\λ`; por eso los ejemplos comparan con `char=?` en lugar de mostrar el carácter.

Para probar una variante: armar con `list` el término `(λ y y)` y compararlo con `'(λ y y)`
usando `equal?`; pedir el `cadr` de `'(λ x (x x))`.

## Los caracteres `#\(`, `#\)` y `#\.`

Un carácter se escribe `#\` y el carácter. Cuando ese carácter es un paréntesis o un punto, la
notación se ve extraña, pero sigue la misma regla, y el lector no lo confunde con el paréntesis que
cierra una lista o con el punto de un par: `#\(` es un carácter y vale lo que vale, él mismo. Son
los caracteres que aparecen cuando un programa lee o arma una expresión como texto, como en los
árboles escritos entre paréntesis del capítulo 4.

::: ejemplo 1-9-caracteres-delimitadores Caracteres delimitadores
<small>Ejemplo propio.</small>
:::

- **Escribirlos.** `#\(`, `#\)` y `#\.` se escriben solos, y se leen y se evalúan como cualquier
  carácter. Sus códigos son 40, 41 y 46. Dentro de una lista, `(list #\( #\a #\))` arma una lista de tres
  caracteres: el último paréntesis cierra el `list`, y el anterior es el carácter.
- **En una cadena no hace falta `#\`.** `"(a)"` es una cadena de tres caracteres, y `string-ref`
  devuelve cada uno. `(char=? #\( (string-ref "(a)" 0))` es verdadero.
- **Más caracteres y cadenas especiales.** `#\,` es la coma. Dentro de una cadena, la comilla doble
  se escribe `\"` y la barra invertida se escribe `\\`: `"a\"b"` tiene tres caracteres, y `"a\\b"`
  también.

Para probar una variante: contar con `string-length` los caracteres de `"(1 . 2)"`, o comprobar con
`char->integer` que `#\.` y `#\,` son distintos.

Ejercicios de esta sección: [Práctica 1.9](./practica-1-9.md) (primero los ★).
