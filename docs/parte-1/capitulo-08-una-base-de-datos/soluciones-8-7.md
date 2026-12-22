---
search: false
---

# Soluciones de la sección 8.7

Soluciones de los ejercicios de la sección «[8.7 Preguntas en castellano](./seccion-8-7.md)» del
[capítulo 8](./index.md), los de su [práctica](./practica-8-7.md), en su orden. La etapa es
optativa y no tiene ★. Las bibliotecas, sus libros y sus socios son inventados.

## Ejercicio 8-7-01 — Sustituciones y el sistema completo {#ejercicio-8-7-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(coincidencia '(quien escribio ...) '(quien escribio el faro de arena))` | `((el faro de arena))` |
| `(coincidencia '(quien escribio ...) '(quien escribio))` | `#f` |
| `(coincidencia '(cuantos libros hay) '(cuantos libros hay))` | `()` |
| `(coincidencia '(cuantos libros hay) '(cuantos libros))` | `#f` |
| `(respuesta '(cuantos libros hay) (reglas-de biblioteca-escolar))` | `15` |
| `(respuesta '(quien se llevo la escuela flotante) (reglas-ampliadas biblioteca-escolar))` | `("Facundo Gil" "Emilia Torres" "Inés Medina")` |
| `(unico-elemento '(ferreyra))` | `ferreyra` |
| `(unico-elemento '(ibarra molina))` | `(ibarra molina)` |

**`coincidencia`, en cuatro pasos.** El ejemplo: con `(quien escribio ...)` y
`(quien escribio el faro de arena)`, `((el faro de arena))`. La estructura: los mismos casos que
`coincide?`, porque las dos recorren patrón y pregunta a la vez. El resultado sobre los restos: con
`(escribio ...)` y `(escribio el faro de arena)`, también `((el faro de arena))`. Combinar: cuando
las primeras palabras son iguales, el resultado de los restos es el resultado, sea una lista o `#f`;
el comodín devuelve la lista con lo que queda; y cada caso en que `coincide?` decía `#f` sigue
diciendo `#f`. Queda el primer caso, el del patrón que se terminó. Un primer intento copia el de
`coincide?`:

```scheme sin-ejecutar
(define (coincidencia patron pregunta)
  (cond ((null? patron) (null? pregunta))
        ((null? pregunta) #f)
        ((eq? (car patron) '...) (list pregunta))
        ((equal? (car patron) (car pregunta))
         (coincidencia (cdr patron) (cdr pregunta)))
        (else #f)))
```

Con un patrón sin comodín y la misma pregunta devuelve `#t`, que no es una lista de sustituciones:
la respuesta haría `(apply accion #t)`, y `apply` da un error porque su último argumento no es una
lista. Si el patrón se terminó y la pregunta también, la coincidencia no sustituyó nada: la lista
vacía.

::: solucion 8-7-01
:::

**`respuesta`: la lista vacía no es falsa.** `respuesta` guarda la coincidencia de la primera regla
en un `let` y pregunta `(if subs …)`. Funciona porque en Scheme solo `#f` es falso: la lista vacía
de un patrón sin comodín cuenta como verdadera, y la regla responde. Una versión que pregunta
`(null? subs)` para ver si la regla no coincide se equivoca dos veces: salta las reglas sin comodín,
que coinciden con `'()`, y aplica la acción a `#f` cuando no coinciden. `sesion` es la del ejemplo.

**`reglas-ampliadas`: una pregunta que cruza tres listas.** La acción de `(quien se llevo ...)`
sigue el camino de las consultas de la sección 8.2: los libros con ese título, con `con-titulo`; sus
códigos; los préstamos de esos códigos, con `memv`, porque los códigos son números; el número de
socio de cada préstamo, y su nombre, con `socio-de-numero`. `append` pone la regla nueva después de
las tres de `reglas-de`; como su patrón no coincide con las mismas preguntas que los otros, el lugar
no importa.

**`unico-elemento`: decidir los otros casos.** La lista de un solo elemento es la que tiene un par
cuyo `cdr` es la lista vacía. Para los otros casos, el enunciado decide: con la lista vacía devuelve
la lista vacía, para que la respuesta siga siendo `no-se`; con dos o más, la lista entera, para no
esconder ninguna respuesta. Devolver `#f` para la lista vacía haría que la respuesta fuera `#f`, que
no es ni una respuesta ni `no-se`; dar un error haría que una pregunta por un título que no está
detuviera toda la sesión. En `reglas-de-la-biblioteca`, la regla de `(quien escribio ...)` cambia, y
las demás quedan: es la primera de la lista, así que basta con ponerle adelante la regla nueva al
`cdr` de `reglas-ampliadas`.

**Ambigüedades.** Si un socio se llevó dos veces el mismo libro, el enunciado dice «uno por
préstamo»: aparece dos veces. La otra lectura, sin repetidos, también es razonable, y pediría quitar
los repetidos de la lista de nombres.

**Lo que Verificar no ve.** Si `coincidencia` hace un solo recorrido: la versión que llama a
`coincide?` y después a `sustituciones` da los mismos valores y pasa las pruebas.

**Otras soluciones.** `coincidencia` con las dos funciones del ejemplo, que recorre dos veces; y
`respuesta` con la cláusula `=>` de `cond`, de la sección 1.6: el valor de la condición, si no es
`#f`, pasa a la función que sigue a `=>`.

::: solucion 8-7-01 con-coincide
:::

La pregunta de `(quien se llevo ...)` también se puede hacer préstamo por préstamo: buscar el libro
de cada préstamo con `libro-de-codigo`, de la etapa 8.1, y quedarse con los préstamos cuyo libro
tiene ese título. Hace una búsqueda por préstamo, en lugar de una sola pasada por los libros.

::: solucion 8-7-01 prestamo-por-prestamo
:::

**Referencias.** Las reglas, `coincide?` y `sustituciones` son del ejemplo 8-7-patrones; las
consultas que cruzan listas, de la sección 8.2; `apply`, de la 1.5. El ejercicio sigue los
ejercicios 7.25 a 7.28 de *Concrete Abstractions*.

## Ejercicio 8-7-02 — Comodines nuevos {#ejercicio-8-7-02}

**Ejemplos primero.** Con `anio`, el patrón
`(list 'que '(libro libros) '(salio salieron) 'en number?)`:

| Llamada | Valor |
|---|---|
| `(coincide? '(_ escribio ...) '(quien escribio noches de laguna))` | `#t` |
| `(coincide? '(cuantos libros de _ hay) '(cuantos libros de ciencia ficcion hay))` | `#f` |
| `(coincide? anio '(que libro salio en 1987))` | `#t` |
| `(coincide? anio '(que libros salieron en marzo))` | `#f` |
| `(sustituciones anio '(que libros salieron en 1984))` | `(libros salieron 1984)` |
| `(sustituciones '(_ escribio ...) '(quien escribio noches de laguna))` | `(quien (noches de laguna))` |
| `(respuesta '(cuantos libros de novela hay) (reglas-por-anio biblioteca-escolar))` | `5` |

**Los casos salen de los elementos del patrón.** `coincide?` conserva los casos del ejemplo para el
final del patrón, de la pregunta y el `...`; lo que cambia es la pregunta «¿este elemento cubre esta
palabra?», que antes era `equal?` y ahora depende del elemento. Esa pregunta es una función aparte,
`cubre?`, con un caso por clase de elemento: `_` cubre cualquier palabra; una lista, si la palabra es
uno de sus elementos, con `member`; un predicado, si la palabra lo cumple; y una palabra, si es
igual. Las listas se reconocen con `pair?`, los predicados con `procedure?`, y `_` con `eq?`, porque
es un símbolo. El caso de la palabra va último: es el que queda.

::: solucion 8-7-02
:::

**`sustituciones`: solo los comodines.** Una sustitución por comodín, en el orden del patrón. Un
primer intento agrega la palabra de la pregunta en cada paso:

```scheme sin-ejecutar
(define (sustituciones patron pregunta)
  (cond ((null? patron) '())
        ((eq? (car patron) '...) (list pregunta))
        (else (cons (car pregunta)
                    (sustituciones (cdr patron) (cdr pregunta))))))
```

Con `(que libros salieron en 1984)` devuelve las cinco palabras, y la acción, que espera tres
argumentos, da un error al recibir cinco. Las palabras del patrón que no son comodines no se
sustituyen: `comodin?` dice cuáles sí, y las demás se saltan.

**`reglas-por-anio`: palabras de relleno.** La acción del primer patrón recibe tres argumentos,
`libros`, `salieron` y el año, y usa solo el último: los dos primeros solo dejan que la pregunta
venga en singular o en plural. El predicado `number?` hace que `(que libros salieron en marzo)` no
coincida, y la respuesta es `no-entiendo`; sin él, con `_` en su lugar, la acción compararía `marzo`
con `=`, y la sesión entera se detendría con un error.

**Lo que Verificar no ve.** Que la pregunta sea gramatical: `(que libro salieron en 1987)` coincide,
porque cada lista elige su palabra sin mirar a la otra. El ejercicio 8-7-04 lo arregla con
comodines de frases.

**Otras soluciones.** Sin las funciones auxiliares, con las preguntas de `cubre?` y de `comodin?`
escritas dentro de cada `cond`, en un `or`.

::: solucion 8-7-02 sin-auxiliares
:::

En un solo recorrido, como `coincidencia` del ejercicio 8-7-01: `coincidencia` devuelve `#f` o las
sustituciones, `con-sustitucion` pone la palabra de un comodín delante de las sustituciones del
resto, y `coincide?` y `sustituciones` se escriben con ella.

::: solucion 8-7-02 un-recorrido
:::

**Referencias.** Los comodines de una palabra, de lista y de predicado son los de los ejercicios
7.29, 7.30 y 7.37 de *Concrete Abstractions* y de su texto; `member` y `procedure?`, de la sección
1.6 y la 5.1.

## Ejercicio 8-7-03 — Más preguntas {#ejercicio-8-7-03}

**Ejemplos primero.** En el barrio:

| Llamada | Valor |
|---|---|
| `((comparacion-de 'antes) 1979 1980)` | `#t` |
| `((comparacion-de 'desde) 1980 1980)` | `#t` |
| `(respuesta '(que libros salieron despues de 2000) (reglas-por-comparacion biblioteca-del-barrio))` | `("Poemas para leer en el colectivo" "Las islas de enfrente")` |
| `(respuesta '(que libros salieron antes 1980) (reglas-por-comparacion biblioteca-del-barrio))` | `no-entiendo` |
| `(respuesta '(que libros salieron entre 1990 y 1980) (list (regla-entre biblioteca-del-barrio)))` | `("El faro de arena" "Noches de laguna")` |
| `(mismo-titulo? '(el faro de la arena) "El faro de arena")` | `#t` |
| `(mismo-titulo? '(viaje centro barrio) "Viaje al centro del barrio")` | `#f` |

**`comparacion-de`: despachar por un símbolo.** Una palabra elige un procedimiento: es un `case`,
de la sección 1.6, cuyas cláusulas devuelven `=`, `>=`, `<=`, `<` y `>`, los procedimientos mismos.
Un primer intento devuelve los símbolos:

```scheme sin-ejecutar
(define (comparacion-de palabra)
  (case palabra
    ((en) '=)
    ((antes) '<)
    ...))
```

`((comparacion-de 'antes) 1979 1980)` da un error: `'<` es un símbolo, el nombre del procedimiento,
y un símbolo no se puede aplicar. Sin la comilla, `<` es el procedimiento.

**`reglas-por-comparacion`: una acción para dos patrones.** «Antes» y «después» piden un `de` que
«en», «desde» y «hasta» no llevan, así que hacen falta dos patrones. Los dos tienen cuatro comodines
en el mismo orden (el sustantivo, el verbo, la palabra de la comparación y el año), y la misma acción
sirve para los dos: se la define una vez, en un `let`, y las dos reglas la comparten.

::: solucion 8-7-03
:::

**`regla-entre`: en cualquier orden.** `(<= desde (libro-anio l) hasta)` deja afuera todos los libros
si los años vienen al revés: con 1990 y 1980, ningún año está entre los dos en ese orden. La
solución acepta los dos órdenes con un `or`; la alternativa, con `min` y `max`.

**`mismo-titulo?`: sin artículos de los dos lados.** Quitar los artículos solo de la pregunta no
alcanza: `(faro de arena)` y las palabras de «El faro de arena», `(el faro de arena)`, siguen siendo
distintas. Se quitan de las dos listas, con `filtrar`, y se comparan con `equal?`. Como se quitan
estén donde estén, `(el faro de la arena)` también nombra «El faro de arena». En cambio, «al» y «del»
no son artículos sino contracciones, y se quedan.

**Ambigüedades.** *Concrete Abstractions* pregunta dónde usar esta comparación: en toda acción que
busca un libro por las palabras de su título, como `(quien escribio ...)` aquí, o
`(quien se llevo ...)` del ejercicio 8-7-01. Que «el faro de la arena» nombre «El faro de arena» es
una consecuencia de quitar los artículos en cualquier lugar: quien prefiera quitarlos solo al
principio tiene que decirlo en el enunciado.

**`reglas-propias`: muchas respuestas correctas.** El enunciado fija las preguntas, no las reglas.
La solución usa un comodín de lista donde las preguntas cambian una palabra, como
`(que (libro libros) (escribio escribe) _)`, y un patrón por cada forma distinta; las acciones que se
repiten se definen una vez, en un `let`.

**Lo que Verificar no ve.** Qué tan generales son las reglas propias: las pruebas solo hacen las
preguntas del enunciado, y unas reglas que entienden más también pasan. Si `comparacion-de` devuelve
el procedimiento de Scheme o una `lambda` que hace lo mismo.

**Otras soluciones.** `comparacion-de` con una tabla de asociación y `assq`, de la sección 1.6;
`regla-entre` con `min` y `max`; `mismo-titulo?` recorriendo las dos listas a la vez y saltando los
artículos de cada una; y otras reglas propias, una por pregunta, con `(cuantos libros ...)`, que
entiende cualquier pregunta que empiece así.

::: solucion 8-7-03 con-tabla
:::

**Referencias.** Los ejercicios 7.31 a 7.33 y 7.36 de *Concrete Abstractions*, con los artículos
del castellano; `case` y `assq`, de la sección 1.6.

## Ejercicio 8-7-04 — Comodines en cualquier lugar {#ejercicio-8-7-04}

**Ejemplos primero.** Con `veces`, el patrón `(cuantas veces salio ... de la biblioteca)`:

| Llamada | Valor |
|---|---|
| `(coincide? veces '(cuantas veces salio rayuela de la escuela))` | `#f` |
| `(sustituciones veces '(cuantas veces salio historia de un puerto de la biblioteca))` | `((historia de un puerto))` |
| `(sustituciones '(... es de ibarra) '(noches de laguna es de ibarra))` | `((noches de laguna))` |
| `(juegos-de-sustituciones '(tienen ... de ...) '(tienen noches de laguna de ibarra))` | `(((noches) (laguna de ibarra)) ((noches de laguna) (ibarra)))`, en algún orden |
| `(juegos-de-sustituciones '(cuantos libros hay) '(cuantos libros hay))` | `(())` |
| `(juegos-de-sustituciones '(cuantos libros hay) '(cuantos libros))` | `()` |
| `(respuesta-por-juegos '(que libro fue escrito por quintana) (reglas-con-frases biblioteca-del-barrio))` | `("Las islas de enfrente")` |

**Un `...` en cualquier lugar: cuántas palabras cubre.** Las versiones de 8-7-02 que trae el bloque
dicen que coincide en cuanto llegan al `...`, sin mirar lo que sigue: con el comodín al final no
había nada más, pero ahora `(cuantas veces salio rayuela de la escuela)` coincidiría con un patrón
que termina en `de la biblioteca`. Como hay un solo `...`, y cada uno de los demás elementos cubre
exactamente una palabra, se sabe cuántas cubre: las palabras de la pregunta menos los elementos que
quedan después del comodín. Si son menos de una, no coincide; si no, el resto del patrón tiene que
coincidir con la pregunta sin esas palabras, que `sin-los-primeros` saca. `sustituciones` cuenta
igual, y la sustitución del comodín es `(primeros cuantas pregunta)`. El caso del `...` va antes que
el de la pregunta vacía, porque cuenta las palabras él mismo.

**`regla-veces`: cero no es «no sé».** Si hay un libro con ese título y nunca salió, la respuesta es
`0`, que es un número y no la lista vacía: la base sabe la respuesta. Si no hay ningún libro con ese
título, la acción devuelve la lista vacía, y la respuesta es `no-se`.

::: solucion 8-7-04
:::

**`juegos-de-sustituciones`: una lista de éxitos.** Con varios `...` no se puede contar: el primero
puede cubrir una palabra, dos, tres, y cada elección deja un resto distinto para los demás. La
función devuelve todos los juegos posibles, como la búsqueda de la sección 5.9 que devolvía la
lista de todas las soluciones: la lista vacía es el fracaso, y cada elemento, un éxito. Los casos:

- el patrón se terminó: si la pregunta también, hay **un** juego, el que no sustituye nada,
  `(list '())`; si no, ninguno, `'()`. Confundir los dos hace que nada coincida nunca;
- el patrón empieza con `...`: para cada k de 1 al largo de la pregunta, los juegos del resto del
  patrón con la pregunta sin sus primeras k palabras, cada uno con esas k palabras adelante;
  `juegos-del-comodin` junta todo con `append`;
- el patrón empieza con un elemento de una palabra que la cubre: los juegos de los restos, con la
  palabra adelante si el elemento es un comodín, y tal cual si no;
- en otro caso, ninguno.

**El comodín de frases, en la misma función.** Una lista de listas: se lo reconoce porque es un par
cuyo primer elemento también es un par, y su caso va antes que el de `cubre?`, que lo tomaría por un
comodín de lista. Para cada frase que está al principio de la pregunta (`al-principio?`), los juegos
del resto del patrón con la pregunta sin esas palabras, cada uno con la frase adelante. Como las
frases pueden tener distinto largo, también pueden dar varios juegos.

**`respuesta-por-juegos`: sin `coincide?`.** Una regla coincide si tiene algún juego, así que
`coincide?` sobra: la respuesta pide los juegos de la primera regla, y si no hay ninguno, pasa a la
siguiente. Si hay, aplica la acción a cada juego, con `apply`, y junta las listas que dan con
`apply append`. En `(tienen noches de laguna de ibarra)`, el juego `((noches) (laguna de ibarra))`
no encuentra ningún libro, y el otro encuentra el 107: juntos, `(107)`.

**Ambigüedades.** Con varios juegos, el orden de las respuestas depende del orden de los juegos, que
el enunciado deja libre; por eso **Verificar** compara como conjuntos. Si dos juegos encuentran el
mismo libro, aparece dos veces: el enunciado pide juntar con `append`, no sin repetidos.

**Lo que Verificar no ve.** Que haya a lo sumo un `...` en los patrones de la primera parte: con dos,
`coincide?` cuenta mal, y ninguna prueba lo usa así.

**Otras soluciones.** `coincide?` y `sustituciones` escritas con `juegos-de-sustituciones`: con un
solo `...` hay a lo sumo un juego. Y los juegos con un plegado sobre las maneras de cubrir el
principio de la pregunta: cada elemento del patrón da una lista de pares (sustitución, resto), con
`#f` como sustitución de una palabra que no es comodín, y el plegado junta los juegos del resto de
cada manera.

::: solucion 8-7-04 con-juegos
:::

**Referencias.** Los ejercicios 7.34, 7.35 y 7.38 de *Concrete Abstractions*; `primeros` y
`sin-los-primeros`, del ejemplo 3-3-barajado; la lista de éxitos, de la sección 5.9.
