---
prev:
  text: "8.6 La pregunta sobre una lista infinita"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-6
next:
  text: "8.8 Índices por clave"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-8
---

# 8.7 Preguntas en castellano

Las consultas de las etapas anteriores se escriben en Scheme: quien quiere saber quién escribió un
libro tiene que saber que existen `filtrar`, `libro-titulo` y `libro-autor`, y cómo se combinan. En
el mostrador de una biblioteca las preguntas llegan de otra manera: «¿quién escribió *El faro de
arena*?», «¿qué libros escribió Ibarra?». Esta etapa escribe un pequeño sistema que responde
preguntas escritas así, como listas de palabras: `(quien escribio el faro de arena)`.

La idea es la del sistema de consultas de *Concrete Abstractions*, en su capítulo sobre listas. Las
preguntas que el sistema entiende tienen pocas formas, y cada forma se escribe como un **patrón**,
una lista de palabras con un hueco, el **comodín**: `(quien escribio ...)`. Junto a cada patrón va
una **acción**, la función que responde las preguntas de esa forma: recibe lo que cubrió el comodín
y consulta la base. Los patrones son datos y las acciones son funciones, y las dos cosas viajan
juntas en una lista, como las funciones guardadas en datos de la sección 5.1.

::: info Ampliación optativa
Esta etapa es optativa: unos **25 minutos** de lectura, fuera de las horas de la semana, y sin
ejercicios ★. Supone, además de las etapas 8.1 a 8.3, recorrer dos listas a la vez, como en
[3.3 Concatenar](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-3.md), las
funciones guardadas en datos de
[5.1 Funciones como valores](../capitulo-05-funciones-de-orden-superior/seccion-5-1.md), y `apply`,
de la [sección 1.5](../capitulo-01-arranque-rapido/seccion-1-5.md). Su práctica también es
optativa; si hay tiempo, el ejercicio **8-7-01**, unos cuarenta minutos, es la línea principal de
la etapa.
:::

::: actividad Antes de empezar
Estos son tres patrones; el comodín `...` cubre una palabra o más, y solo puede ir al final:

- `(quien escribio ...)`
- `(que libros escribio ...)`
- `(cuantos libros hay)`

Sin escribir código, decidir con qué patrón coincide cada pregunta, si coincide con alguno, y qué
palabras cubre el comodín:

1. `(quien escribio noches de laguna)`
2. `(que libros escribio ibarra y molina)`
3. `(quien escribio)`
4. `(cuantos libros hay)`
5. `(cuantos libros hay en la biblioteca)`
6. `(que libro escribio ibarra)`

La primera cubre `(noches de laguna)`, y la segunda, `(ibarra y molina)`. La tercera no coincide
con ninguno: al comodín no le queda ninguna palabra. La cuarta coincide con un patrón sin comodín,
que no cubre nada. La quinta y la sexta no coinciden con ninguno: a la quinta le sobran palabras, y
la sexta dice `libro` donde el patrón dice `libros`.
:::

## Preguntas como listas de palabras

Una pregunta es una lista de símbolos, sin signos de pregunta ni mayúsculas ni tildes, y con un
número donde hace falta un año: `(que libros salieron en 1984)`. Es la forma en que Scheme lee una
frase entre paréntesis, y la que permite recorrerla con `car` y `cdr`, como cualquier lista. Las
palabras van en minúsculas: el informe R5RS no distingue `Quien` de `quien`, pero Hoot, el Scheme
del sitio, sí, como mostró la sección 1.2. Las tildes no se escriben: el informe R5RS solo garantiza
en un símbolo las letras de la `a` a la `z`, los dígitos y unos pocos signos, y el proyecto escribe
así todos los suyos, como los autores y los barrios de la base.

Un **patrón** es otra lista de palabras, que puede terminar con el comodín `...`. La pregunta
**coincide** con el patrón si las palabras del patrón están, en el mismo orden, al principio de la
pregunta, y el comodín cubre el resto, que tiene que tener al menos una palabra; un patrón sin
comodín coincide solo con la misma pregunta. Las
**sustituciones** son lo que cubrió cada comodín: con `(quien escribio ...)` y
`(quien escribio el faro de arena)`, la lista `((el faro de arena))`, que tiene un solo elemento
porque hay un solo comodín.

Una **regla** es un registro de dos campos: un patrón y una acción. La acción recibe una sustitución
por cada comodín, y devuelve la respuesta. Responder una pregunta es probar las reglas en orden: la
primera cuyo patrón coincide responde, aplicando su acción a las sustituciones. Si la acción
devuelve la lista vacía, la respuesta es el símbolo `no-se`: la pregunta se entendió, pero la base
no tiene la respuesta. Si ningún patrón coincide, la respuesta es `no-entiendo`.

::: ejemplo 8-7-patrones patrones, comodines y acciones
<small>Fuentes: CA-ej-pattern-action, CA-ej-matches-wildcards, CA-ej-movie-query-loop. El sistema de
consultas de *Concrete Abstractions*, cap. 7, con preguntas en castellano sobre la biblioteca, y
sin el bucle que lee las preguntas y escribe las respuestas.</small>
:::

- **Lo que trae.** Las barreras de la sección 8.1 y la base del barrio, `filtrar`, de la 5.4, y
  `libros-de-autores`, del ejemplo 8-2-consultas, que elige los libros de cualquiera de los autores
  de una lista.
- **Las palabras y el título.** Los títulos de la base son cadenas, y las palabras de una pregunta,
  símbolos. Para compararlos, `texto-de` junta las palabras en una cadena, con un espacio entre cada
  dos: la de una palabra sola es su texto, y la de varias, el texto de la primera, un espacio y el
  texto de las demás. `texto-de-palabra` usa `symbol->string`, de la sección 1.3, o `number->string`
  si la palabra es un número, como el 9 de `(poemas de la linea 9)`, la segunda llamada del ejemplo.
- **`string-ci=?`.** Es un procedimiento nuevo, de R5RS: compara dos cadenas como `string=?`, pero
  sin distinguir mayúsculas de minúsculas. `"El faro de arena"` y `"el faro de arena"` son distintas
  para `string=?` e iguales para `string-ci=?`. Con ella, `con-titulo` es una fábrica de criterios
  como las de la sección 8.3: recibe las palabras de un título y devuelve el criterio que cumplen
  los libros con ese título.
- **`coincide?`.** Recorre el patrón y la pregunta a la vez, como el barajado de la sección 3.3
  recorría dos mazos. Tiene cinco casos, en este orden: si el patrón se terminó, coincide solo si
  la pregunta también; si la pregunta se terminó y el patrón no, no coincide; si el patrón sigue con
  el comodín, coincide (la pregunta todavía tiene palabras para él); si las dos primeras palabras
  son iguales, sigue con los restos; si no, no coincide. Las palabras se comparan con `equal?`,
  porque pueden ser números. La pregunta `(quien escribio el faro de arena)` avanza así:

  | Paso | Patrón | Pregunta | Caso |
  |---|---|---|---|
  | 1 | `(quien escribio ...)` | `(quien escribio el faro de arena)` | `quien` y `quien`: sigue |
  | 2 | `(escribio ...)` | `(escribio el faro de arena)` | `escribio` y `escribio`: sigue |
  | 3 | `(...)` | `(el faro de arena)` | el comodín, con palabras: `#t` |

  Con `(quien escribio)`, el tercer paso tiene el patrón `(...)` y la pregunta vacía, y el segundo
  caso responde `#f` antes de llegar al comodín. El orden de los casos es lo que hace que el comodín
  cubra al menos una palabra.
- **`sustituciones`.** Se llama solo cuando la pregunta coincide, así que no tiene que volver a
  comparar las palabras: avanza hasta el comodín y devuelve una lista con lo que queda de la
  pregunta. Si el patrón no tiene comodín, llega al final y devuelve la lista vacía: no hay nada
  que sustituir.
- **Las reglas.** `crea-regla`, `regla-patron` y `regla-accion` son una barrera como las de la
  sección 8.1: una regla es la lista de su patrón y su acción. Mostrar una regla entera no sirve de
  mucho, porque la acción es un procedimiento; el ejemplo muestra el patrón de la primera.
- **`reglas-de`.** Recibe una base y devuelve sus tres reglas. Cada acción es una `lambda` que ve la
  base que recibió `reglas-de`, como las fábricas de la sección 8.3 veían el autor o el género: las
  mismas reglas sirven para cualquier biblioteca. La acción de `(quien escribio ...)` recibe las
  palabras del título y devuelve los autores de los libros con ese título; la de
  `(que libros escribio ...)` recibe las palabras como una lista de autores, así que
  `(que libros escribio ibarra y molina)` da los libros de los dos (`y` no es autor de nada); la de
  `(cuantos libros hay)` no tiene comodín, y por eso no tiene parámetros.
- **`apply`.** Las sustituciones son una lista, y la acción espera un argumento por comodín. `apply`,
  de la sección 1.5, aplica un procedimiento a los elementos de una lista: la acción de la primera
  regla, aplicada a `((el faro de arena))`, recibe `(el faro de arena)`, y la de la tercera,
  aplicada a la lista vacía, no recibe ningún argumento.
- **`respuesta`.** Prueba las reglas en orden. La primera que coincide calcula el resultado, y la
  respuesta es ese resultado, o `no-se` si es la lista vacía; si se terminan las reglas, la
  respuesta es `no-entiendo`. El resultado no tiene que ser una lista: `(cuantos libros hay)`
  responde con un número. Las preguntas del ejemplo cubren los tres resultados:

  | Pregunta | Regla que coincide | Sustituciones | Respuesta |
  |---|---|---|---|
  | `(quien escribio el faro de arena)` | la primera | `((el faro de arena))` | `(ferreyra)` |
  | `(cuantos libros hay)` | la tercera | `()` | `8` |
  | `(quien escribio la isla del tesoro)` | la primera | `((la isla del tesoro))` | `no-se` |
  | `(cuando abre la biblioteca)` | ninguna | — | `no-entiendo` |

- **`sesion`.** Es `map` de la respuesta sobre una lista de preguntas: una lista de preguntas
  entra, y una lista de respuestas sale, en el mismo orden.

Para probar una variante: agregar a `reglas-de` una regla `(de que genero es ...)`, con el género
de los libros con ese título; preguntar `(que libros escribio ibarra)` con las reglas de otra base,
armada con los constructores; cambiar el orden de los casos de `coincide?`, poniendo el del comodín
antes del de la pregunta vacía, y ver qué responde `(quien escribio)`.

## Una sesión es un valor

El sistema de *Concrete Abstractions* es un bucle: lee una pregunta del teclado, escribe la
respuesta en la pantalla y vuelve a empezar, hasta que la pregunta es una despedida. Leer y escribir
son efectos, y la Parte I no los usa. Aquí la conversación entera es un dato: la lista de las
preguntas. `sesion` la recorre y devuelve la lista de las respuestas, y la misma lista de preguntas
da siempre las mismas respuestas. **Verificar** compara sesiones enteras, como compara cualquier otro
valor.

`no-se` y `no-entiendo` son símbolos, no mensajes impresos: una respuesta más, que quien usa el
sistema puede reconocer con `eq?`. Una sesión puede mezclar las tres clases de respuesta:

```scheme sin-ejecutar
(sesion '((quien escribio noches de laguna)
          (que libros escribio quintana)
          (que libros escribio borges)
          (por que el cielo es azul))
        reglas)
; ⇒ ((ibarra) ("Las islas de enfrente") no-se no-entiendo)
```

Es la última forma del ejemplo, que se puede ejecutar arriba.

## Lo que todavía no entiende

El sistema es muy rígido, y sus límites son la práctica de la etapa:

- **Las tildes.** `(quien escribio el jardin de los numeros)` responde `no-se`, aunque el libro está
  en la base: su título es «El jardín de los números», y `jardin` no es `jardín`. Con las preguntas
  escritas sin tildes, ningún título con tilde se puede nombrar. Hoot y Racket leen el símbolo
  `jardín`, pero el informe R5RS no lo garantiza.
- **Los artículos.** `(quien escribio faro de arena)` también responde `no-se`: el título empieza
  con «El». El ejercicio 8-7-03 compara títulos sin mirar los artículos.
- **Una sola forma por patrón.** `(que libro escribio ibarra)` no se entiende, porque el patrón dice
  `libros`. El ejercicio 8-7-02 agrega comodines que cubren una palabra: cualquiera (`_`), una de
  una lista (`(libro libros)`) o una que cumple un predicado (`number?`, para que un año que no es
  número no llegue a `=`).
- **El comodín, solo al final.** `(cuantas veces salio el faro de arena de la biblioteca)` necesita
  el comodín en el medio. El ejercicio 8-7-04 lo permite en cualquier lugar, y después varios a la
  vez: con dos comodines, una pregunta puede coincidir de varias maneras, y el sistema tiene que
  probarlas todas.
- **La primera regla responde.** Si dos patrones coinciden con una pregunta, responde la regla que
  está primero en la lista, aunque su respuesta sea `no-se` y la otra supiera más. El orden de las
  reglas es parte del programa.

### ¿Entiende?

El sistema no sabe qué es un libro ni qué es escribir: compara símbolos y aplica funciones. Aun así,
con las reglas suficientes, la conversación se parece a la de una persona detrás del mostrador. Si
algún día no se pudiera distinguir de una persona, ¿habría que decir que entiende? Hay quien
responde que sí, porque entender no sería otra cosa que responder bien, que es la idea de la prueba
de Turing; y hay quien responde que no, porque un programa que manipula símbolos según reglas no
sabe de qué hablan los símbolos, como en el argumento de la habitación china de John Searle. La
pregunta sigue abierta. *Concrete Abstractions* la plantea, con las dos posiciones, en el recuadro
que cierra su sección sobre el sistema de consultas; el sistema de esta etapa está lejos de ese
límite.

## Lo que viene

La práctica hace crecer el sistema. El ejercicio 8-7-01, la línea principal, junta `coincide?` y
`sustituciones` en una sola función, que devuelve `#f` o las sustituciones, y reescribe la respuesta
con ella. Agrega además la pregunta «¿quién se llevó…?», que cruza préstamos, libros y socios, y
responde con el único autor en lugar de una lista de uno. El 8-7-02 agrega los comodines de una
palabra. El 8-7-03 agrega preguntas por año con «antes», «después», «desde» y «hasta», títulos sin
artículos y reglas propias que admiten singular y plural. El 8-7-04 permite comodines en cualquier
lugar, calcula todas las maneras de coincidir y agrega comodines que eligen entre frases, para que
el singular vaya con el singular: `(que libro fue escrito por quintana)` y `(que libros fueron
escritos por ibarra)`.

La otra etapa optativa, la 8.8, busca registros sin recorrer la lista entera: con un índice sobre un
árbol de búsqueda balanceado.

Ejercicios de esta sección: [Práctica 8.7](./practica-8-7.md).
