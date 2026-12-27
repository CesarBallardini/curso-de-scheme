# Práctica de la sección 8.7

Ejercicios de la sección «[8.7 Preguntas en castellano](./seccion-8-7.md)» del
[capítulo 8](./index.md). La etapa es optativa y no tiene ★: su línea principal es **8-7-01**, unos
cuarenta minutos, que junta la coincidencia y las sustituciones en una función, prueba el sistema
entero con sesiones y le agrega una pregunta. Los otros tres agrandan el lenguaje de los patrones y
quedan fuera del tiempo de la semana: **8-7-02** y **8-7-03** son de dificultad (2), y **8-7-04**,
de dificultad (3). Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-8-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Una pregunta es una lista de palabras: símbolos en minúsculas y sin tildes, y números para los
años. Una regla es un registro `(crea-regla patron accion)`, con `regla-patron` y `regla-accion`, y
las reglas de una base se arman con una función que recibe la base, como `reglas-de` del ejemplo
8-7-patrones, para que **Verificar** las pruebe con la base del barrio, la escolar y una tercera que
no se ve. Cada bloque trae escrito, marcado como dado, lo que hace falta de las etapas anteriores y
del ejemplo. Los `...` que ocupan el cuerpo de una definición por escribir son la marca de siempre,
no el comodín: el comodín va siempre dentro de un patrón citado, como `'(quien escribio ...)`.

## Dificultad (2)

::: ejercicio 8-7-01 Sustituciones y el sistema completo
**(2)** El bloque trae lo del ejemplo, salvo `coincide?`, `sustituciones`, `respuesta` y `sesion`.
Escribir:

- `coincidencia`, que recibe un patrón que puede terminar con `...` y una pregunta, y devuelve `#f`
  si no coinciden y la lista de sustituciones si coinciden, en un solo recorrido. Con un patrón sin
  comodín y la misma pregunta, la lista de sustituciones es la lista vacía, que no es falsa;
- `respuesta`, la del ejemplo, escrita con `coincidencia`: la primera regla que coincide responde,
  con el valor de su acción o con `no-se` si ese valor es la lista vacía, y si ninguna coincide la
  respuesta es `no-entiendo`; y `sesion`, la lista de las respuestas a una lista de preguntas;
- `reglas-ampliadas`, que recibe una base y devuelve las reglas de `reglas-de` y una más, para
  `(quien se llevo ...)`: los nombres de los socios que se llevaron un libro con ese título, uno por
  préstamo y en el orden de los préstamos;
- `unico-elemento`, que devuelve el elemento de una lista de uno solo, la lista vacía si recibe la
  lista vacía (así la respuesta es `no-se`) y la lista entera si tiene dos o más; y
  `reglas-de-la-biblioteca`, las de `reglas-ampliadas`, pero con `(quien escribio ...)` respondiendo
  con `unico-elemento`.

En el barrio, `(quien se llevo el faro de arena)` responde `("Ana Lucero" "Bruno Acosta")`, y con
las reglas de la biblioteca, `(quien escribio el faro de arena)` responde `ferreyra`, sin
paréntesis.

<small>Fuentes: CA-7.26, CA-7.27, CA-7.25, CA-7.28. Las sustituciones de *Concrete Abstractions*,
probadas sin el sistema, aquí en la misma función que la coincidencia; el sistema completo probado
por sesiones, sin el bucle que lee; la pregunta por los actores de una película, aquí por quienes
se llevaron un libro; y el único elemento de una lista, con lo que devuelve en los otros casos
decidido en el enunciado.</small>
:::

[Solución del ejercicio 8-7-01](./soluciones-8-7.md#ejercicio-8-7-01)

::: ejercicio 8-7-02 Comodines nuevos
**(2)** Los patrones aceptan ahora, además de palabras y del `...` final, tres comodines que cubren
una sola palabra y pueden ir en cualquier lugar, repetidos: `_`, que cubre cualquier palabra; una
lista de palabras, como `(libro libros)`, que cubre una de ellas; y un predicado, como `number?`,
que cubre una palabra que lo cumple. Un patrón con un predicado se arma con `list`:
`(list 'que '(libro libros) '(salio salieron) 'en number?)`. El bloque trae `respuesta` y `sesion`
del ejemplo, que usan las dos primeras funciones. Escribir:

- `coincide?`, si una pregunta coincide con un patrón;
- `sustituciones`, la lista de lo que cubre cada comodín, en el orden del patrón: la palabra, para
  los tres comodines de una palabra, y la lista de palabras, para `...`;
- `reglas-por-anio`, que recibe una base y devuelve dos reglas: la del patrón de arriba, con los
  títulos de los libros de ese año, y la de `(cuantos libros de _ hay)`, con la cantidad de libros
  de ese género.

Las sustituciones de `(que libros salieron en 1984)` son `(libros salieron 1984)`: la acción recibe
tres argumentos y usa solo el último. `(que libros salieron en marzo)` responde `no-entiendo`: el
año no es un número y no llega a `=`.

<small>Fuentes: CA-7.29, CA-7.30, CA-7.37. El comodín de una palabra, las sustituciones con uno por
comodín y los comodines que son predicados, de *Concrete Abstractions*, con los comodines de lista
de su texto.</small>
:::

[Solución del ejercicio 8-7-02](./soluciones-8-7.md#ejercicio-8-7-02)

::: ejercicio 8-7-03 Más preguntas
**(2)** El bloque trae `coincide?` y `sustituciones` de la solución del ejercicio 8-7-02, y
`palabras-del-titulo`, que pasa un título a palabras como las de una pregunta: en minúsculas,
separadas por los espacios, y un número si la palabra es un número. Escribir:

- `comparacion-de`, que recibe una palabra y devuelve el procedimiento que compara dos años: `en` es
  `=`, `desde` es `>=`, `hasta` es `<=`, `antes` es `<` y `despues` es `>`; y
  `reglas-por-comparacion`, que recibe una base y devuelve dos reglas con la misma acción, para
  `(list 'que '(libro libros) '(salio salieron) '(en desde hasta) number?)` y
  `(list 'que '(libro libros) '(salio salieron) '(antes despues) 'de number?)`: los títulos de los
  libros cuyo año se compara así con el año de la pregunta;
- `regla-entre`, la regla de
  `(list 'que '(libro libros) '(salio salieron) 'entre number? 'y number?)`, con los títulos de los
  libros de un año entre los dos, incluidos, que pueden venir en cualquier orden;
- `mismo-titulo?`, que recibe las palabras de una pregunta y un título, y dice si nombran el mismo
  título sin mirar los artículos `el`, `la`, `los`, `las`, `un`, `una`, `unos` y `unas`, estén donde
  estén; y `regla-quien-escribio`, la regla de `(quien escribio ...)` que compara los títulos con
  `mismo-titulo?`;
- `reglas-propias`, las reglas que hagan falta para que estas preguntas tengan respuesta, con
  cualquier autor y cualquier barrio de una sola palabra: `(que libro escribio molina)`,
  `(que libros escribio molina)`, `(que libros escribe molina)` y
  `(cuales son los libros de molina)`, con los títulos de ese autor; `(cuantos libros hay)`,
  `(cuantos libros tiene la biblioteca)` y `(cuantos libros tienen)`, con la cantidad de libros; y
  `(que socio es de centro)`, `(que socios son de centro)` y `(quienes son los socios de centro)`,
  con los nombres de los socios de ese barrio.

Las listas de títulos y de nombres van en el orden de la base. En el barrio,
`(que libros salieron antes de 1980)` responde `("Cuentos del río Salado" "Historia de un puerto")`,
y con `regla-quien-escribio`, `(quien escribio islas de enfrente)` responde `(quintana)`.

<small>Fuentes: CA-7.31, CA-7.32, CA-7.33, CA-7.36. La comparación elegida por la palabra de la
pregunta, las películas entre dos años, los títulos sin artículos (aquí los del castellano) y los
patrones propios, de *Concrete Abstractions*, con la biblioteca.</small>
:::

[Solución del ejercicio 8-7-03](./soluciones-8-7.md#ejercicio-8-7-03)

## Dificultad (3)

::: ejercicio 8-7-04 Comodines en cualquier lugar
**(3)** El bloque trae `cubre?` y `comodin?` de la solución del ejercicio 8-7-02, y `primeros` y
`sin-los-primeros`, del ejemplo 3-3-barajado. Escribir:

- `coincide?` y `sustituciones` para patrones con a lo sumo un `...`, que ahora puede estar en
  cualquier lugar y sigue cubriendo una palabra o más; el bloque trae las de 8-7-02, que lo aceptan
  solo al final, para cambiarlas. Y `regla-veces`, la regla de `(cuantas veces salio ... de la
  biblioteca)`, con la cantidad de préstamos de los libros con ese título, que es 0 si nunca
  salieron, o la lista vacía si ningún libro tiene ese título;
- `juegos-de-sustituciones`, para patrones con varios `...`: la lista de todos los juegos de
  sustituciones con los que el patrón coincide con la pregunta, en cualquier orden, o la lista vacía
  si no coincide. `(tienen ... de ...)` coincide con `(tienen noches de laguna de ibarra)` de dos
  maneras: `((noches) (laguna de ibarra))` y `((noches de laguna) (ibarra))`;
- después, en la misma función, el comodín de frases: una lista de listas de palabras, como
  `((libro fue escrito) (libros fueron escritos))`, que cubre las palabras de una de esas listas,
  seguidas, y cuya sustitución es la lista elegida;
- `respuesta-por-juegos`, la respuesta sin `coincide?`: responde la primera regla que tiene algún
  juego, con lo que da su acción con cada juego, juntado con `append`, o `no-se` si no queda nada; y
  `reglas-con-frases`, que recibe una base y devuelve dos reglas: `(tienen ... de ...)`, con los
  códigos de los libros con ese título cuyo autor es una de las palabras del segundo comodín, y
  `(que ((libro fue escrito) (libros fueron escritos)) por ...)`, con los títulos de los libros de
  los autores nombrados.

`(que libro fueron escritos por ibarra)` responde `no-entiendo`: el singular tiene que ir con el
singular. **Verificar** compara los juegos, y las respuestas de varios juegos, como conjuntos.

<small>Fuentes: CA-7.34, CA-7.35, CA-7.38. Un comodín en cualquier lugar, todos los juegos de
sustituciones con varios comodines y sin `matches?`, y los comodines que eligen entre listas de
palabras para exigir la concordancia, de *Concrete Abstractions*, con la biblioteca.</small>
:::

[Solución del ejercicio 8-7-04](./soluciones-8-7.md#ejercicio-8-7-04)
