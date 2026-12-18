---
search: false
---

# Soluciones de la sección 8.3

Soluciones de los ejercicios de la sección «[8.3 Consultas que devuelven consultas](./seccion-8-3.md)»
del [capítulo 8](./index.md): el ★ del texto y los de su [práctica](./practica-8-3.md), en el orden
de la práctica. Las bibliotecas, los diarios y los jugadores son inventados.

## Ejercicio 8-3-01 — Fábricas de consultas {#ejercicio-8-3-01}

**Ejemplos primero.** Con `b` la base del barrio y `libros` su lista de libros:

| Llamada | Valor |
|---|---|
| `(seleccion (del-genero 'novela))` | un procedimiento |
| `(map libro-codigo ((seleccion (del-genero 'novela)) libros))` | `(101 103 106)` |
| `((proyeccion libro-anio) libros)` | `(1987 1979 1995 2003 1968 2011 1984 1999)` |
| `((proyeccion libro-titulo) '())` | `()` |
| `(map libro-codigo ((seleccion (y-tambien (del-genero 'novela) (publicado-antes-de 2000))) libros))` | `(101 103)` |
| `((todos-los-criterios '()) (car libros))` | `#t` |
| `((consulta base-prestamos prestamo-abierto? prestamo-codigo (lambda (codigos) codigos)) b)` | `(106 104 102)` |
| `((consulta base-prestamos prestamo-abierto? prestamo-codigo length) b)` | `3` |

Las cinco devuelven un procedimiento, y el valor que interesa aparece recién cuando ese procedimiento
se aplica. Por eso cada llamada de la tabla tiene dos pares de paréntesis al principio: el de adentro
llama a la fábrica, y el de afuera aplica lo que la fábrica devolvió.

**`seleccion`: la consulta de la 8.2, sin la lista.** En la sección 8.2, elegir filas es
`(filtrar criterio registros)`. Ahora el criterio llega antes que la lista, en otra llamada. Un
primer intento agrega los dos parámetros:

```scheme sin-ejecutar
(define (seleccion criterio registros)
  (filtrar criterio registros))
```

Esta versión elige bien las filas, pero no es una fábrica: `(seleccion (del-genero 'novela))` le da
un argumento a una función de dos, y es un error. Lo que la fábrica tiene que devolver es «lo que
falta para terminar», una función que espera la lista:

```scheme sin-ejecutar
(define (seleccion criterio)
  (lambda (registros) (filtrar criterio registros)))
```

Es `filtrar` currificado, como en la sección 5.3, y también es `(seccion-izquierda filtrar criterio)`.
La `lambda` recuerda el criterio que recibió `seleccion`, como la de `del-genero` recuerda el género.

**`proyeccion`: lo mismo con `map`.** `(lambda (registros) (map selector registros))`. El selector
puede ser uno de la barrera, como `libro-titulo`, o cualquier función del registro, como
`(lambda (l) l)`, que deja los registros enteros.

**`y-tambien` y `todos-los-criterios`: juntar criterios.** `y-tambien` es la gemela de `o-bien`, con
`and`: `(lambda (r) (and (criterio-1 r) (criterio-2 r)))`. Para una lista de criterios, la pregunta
a un registro es «¿todos los criterios lo aceptan?», y eso es `todos?` sobre la lista de criterios,
con una `lambda` que le aplica cada criterio al registro:

```scheme sin-ejecutar
(define (todos-los-criterios criterios)
  (lambda (r) (todos? (lambda (criterio) (criterio r)) criterios)))
```

La lista vacía sale bien sin un caso aparte: `todos?` de una lista vacía es `#t`, así que la lista
vacía de criterios acepta cualquier registro, como pide el enunciado. Es la misma razón por la que la
suma de una lista vacía es 0: `#t` es el neutro de `and`. Una versión que pliega los criterios con
`y-tambien` muestra por qué importa el neutro:

```scheme sin-ejecutar
(define (todos-los-criterios criterios)
  (plegar-derecha y-tambien (lambda (r) #f) criterios))
```

Con el criterio inicial que rechaza todo, cualquier `y-tambien` con él también rechaza todo, y la
consulta queda siempre vacía. El valor inicial tiene que ser el criterio que acepta todo, el neutro de
`y-tambien`: con `(lambda (r) #t)`, el plegado es una de las otras soluciones.

**`consulta`: la tubería entera.** Las cuatro piezas, en el orden en que se aplican: `registros-de`
saca la lista de la base, `(seleccion criterio)` elige las filas, `(proyeccion selector)` elige la
columna, y `resumen` resume. `componer` aplica primero la de la derecha, así que se escriben al revés:

```scheme sin-ejecutar
(define (consulta registros-de criterio selector resumen)
  (componer resumen
            (componer (proyeccion selector)
                      (componer (seleccion criterio) registros-de))))
```

Hay dos maneras de equivocarse con el orden. Si se olvida `registros-de`, la selección recibe la base,
una lista de tres listas, y el criterio recibe la lista de libros entera como si fuera un libro:
`libro-autor` le saca el tercer elemento, que es otro libro y no un autor, y la consulta da la lista
vacía o 0 sin ningún error. Es la trampa de los registros sin etiqueta del ejercicio 8-1-02. Si se
proyecta antes de seleccionar, el criterio recibe títulos y no libros, y esta vez sí es un error, el
mismo que muestra la tabla del ejercicio 8-3-04. El criterio habla de registros, así que va antes del
selector.

::: solucion 8-3-01
:::

**Lo que Verificar no ve.** Cómo están escritas las funciones: con `componer`, con una `lambda` o
con `seccion-izquierda`, todas dan los mismos valores. Las pruebas miran primero que el resultado de
cada fábrica sea un procedimiento, y después lo aplican a las tres bases y comparan con las consultas
escritas a mano del ejercicio 8-2-01.

**Otras soluciones.** `consulta` como una `lambda` que recibe la base y aplica las piezas una dentro
de otra. Se lee de adentro hacia afuera, en el orden en que se aplican; con `componer`, en cambio, se
lee de derecha a izquierda.

::: solucion 8-3-01 sin-componer
:::

`todos-los-criterios` como un plegado con `y-tambien`, que parte del criterio que acepta todo:

::: solucion 8-3-01 con-plegado
:::

Y con recursión sobre la lista de criterios: la de la lista vacía acepta todo, y la de una lista no
vacía junta el primer criterio con el de los demás. El criterio se arma entero antes de ver ningún
registro.

::: solucion 8-3-01 con-recursion
:::

**Referencias.** Las fábricas son las de la sección 5.3 (`mayor-que`, `multiplicador`); las
secciones, `seccion-izquierda` y `componer` las de las secciones 5.3 y 5.5; `consulta` amplía la del
ejercicio 5-5-23 con la lista de la base y el resumen. La forma es la del ejercicio 3 de los parciales
de la cátedra: una función que devuelve una función.

## Ejercicio 8-3-04 — Predecir consultas armadas {#ejercicio-8-3-04}

Cada fila se responde mirando cuántas veces se aplica algo. Una fábrica sola, sin el par de paréntesis
de afuera, da un procedimiento: `(del-genero 'novela)`, `(seleccion …)` y `(consulta …)` todavía no
preguntaron nada. Con el par de afuera, la función que salió de la fábrica se aplica, y da una lista o
un número. Las dos filas que fallan tienen las piezas bien escritas pero mal encadenadas: el criterio
recibe algo que no es un libro.

::: solucion 8-3-04
:::

## Ejercicio 8-3-02 — Artículos y criterios {#ejercicio-8-3-02}

**Ejemplos primero.** Con el diario del lunes:

| Llamada | Valor |
|---|---|
| `(map articulo-titulo (filtrar (con-la-palabra 'arroyo) diario-del-lunes))` | `("Llueve en la costa" "Sube el arroyo")` |
| `(titulos-que-cumplen (de-la-seccion 'clima) diario-del-lunes)` | `("Llueve en la costa" "Sube el arroyo")` |
| `(titulos-que-cumplen-todos (list (de-la-seccion 'cultura) (con-la-palabra 'costa)) diario-del-lunes)` | `("Otra feria en la costa")` |
| `(titulos-que-cumplen-todos '() diario-del-lunes)` | los cinco títulos |
| `(articulo-truncado 3 (list-ref diario-del-lunes 4))` | `("Sube el arroyo" clima (el arroyo sube))` |
| `(plagio? 11 (list-ref diario-del-lunes 1) (list-ref diario-del-lunes 3))` | `#t` |

**Las fábricas.** Las tres tienen la forma de `del-genero`: reciben el dato y devuelven una `lambda`
que recibe un artículo. `con-la-palabra` pregunta con `memq`, que devuelve la parte del texto que
empieza con la palabra, o `#f`. Para `filtrar` alcanza, porque cualquier valor que no sea `#f` cuenta
como verdadero; si hiciera falta un booleano, `(if (memq …) #t #f)` lo da.

**Los títulos.** `titulos-que-cumplen` es elegir filas y después la columna de los títulos, como en
la sección 8.2. `titulos-que-cumplen-todos` no necesita escribir otra vez el recorrido: convierte la
lista de criterios en uno solo con `todos-los-criterios`, y se lo pasa a `titulos-que-cumplen`. Con la
lista vacía da todos los títulos, sin un caso aparte.

**Un artículo nuevo.** `articulo-sin-palabra` tiene que devolver un **artículo**, no un texto. Un
primer intento olvida eso:

```scheme sin-ejecutar
(define (articulo-sin-palabra palabra articulo)
  (filtrar (lambda (p) (not (eq? p palabra))) (articulo-texto articulo)))
```

El texto que devuelve es el correcto, pero perdió el título y la sección. Cambiar un campo de un
registro es construir otro registro con el constructor, copiando los demás campos con sus selectores,
como en la sección 4.1. `articulo-truncado` es igual, con las primeras n palabras: `primeras` corta
cuando n llega a 0 o cuando se acaban las palabras, así que un n más grande que el texto lo deja
entero, como pide el enunciado.

**El plagio y las palabras repetidas.** «Palabras en común, contando cada una una sola vez»: la
primera idea cuenta las palabras de un artículo que están en el otro,

```scheme sin-ejecutar
(define (plagio? n a b)
  (>= (length (filtrar (lambda (p) (memq p (articulo-texto b))) (articulo-texto a))) n))
```

y falla cuando una palabra se repite. «Llueve en la costa» tiene `la` dos veces; con «Sube el
arroyo», esta versión cuenta 7 palabras en común, y las distintas son 6: `la`, `lluvia`, `sigue`,
`y`, `el` y `arroyo`. Por eso la solución quita antes las repetidas del primer texto con
`sin-repetidos`, y busca la intersección con el otro, como en la sección 3.8. El resultado no depende
de cuál de los dos artículos va primero.

::: solucion 8-3-02
:::

**Lo que Verificar no ve.** Si las funciones usan las dadas o las escriben de nuevo: las pruebas solo
comparan valores.

**Otras soluciones.** `titulos-que-cumplen-todos` con `todos?` escrito en el lugar, sin
`todos-los-criterios`; el texto sin la palabra con `sin-todos`, que ya está en el bloque; y el plagio
con `filtrar` sobre las palabras distintas:

::: solucion 8-3-02 con-lo-dado
:::

**Referencias.** El ejercicio es de la guía 5 de 2008 de Paradigmas de Programación de la UTN Buenos
Aires, que trabaja con cadenas; aquí el texto es una lista de símbolos, y quitar una palabra
reemplaza a quitar un carácter. `interseccion` y `sin-repetidos` son de las secciones 3.8 y 3.9.

## Ejercicio 8-3-03 — Palos de minigolf {#ejercicio-8-3-03}

**Ejemplos primero.** Con Rocío, `(crea-jugador "Rocío" 10 95)`, y Tomás, `(crea-jugador "Tomás" 25
40)`:

| Llamada | Valor |
|---|---|
| `((hierro 1) rocio)` | `(10 95 0)` |
| `((hierro 5) tomas)` | `(125 8 2)` |
| `((laguna 2) (crea-tiro 90 47 3))` | `(90 47 1)` |
| `((laguna 2) (crea-tiro 90 47 4))` | `detenido` |
| `(hoyo (crea-tiro 24 100 0))` | `(0 0 0)` |
| `(map (lambda (palo) (palo rocio)) (palos-utiles rocio hoyo palos))` | `((12 190 0) (10 95 0))` |
| `(obstaculos-superados (crea-tiro 12 190 0) (list tunel-con-rampa tunel-con-rampa hoyo))` | `2` |
| `((palo-mas-util tomas (list (laguna 2) (laguna 3)) palos) tomas)` | `(90 20 3)` |

**Dos fábricas.** `hierro` recibe n y devuelve un palo, una función del jugador; adentro, la `lambda`
usa n para calcular el tiro. Es una **familia** de palos: `(hierro 1)`, `(hierro 2)` y los demás son
diez funciones distintas, todas salidas de la misma definición. Por eso la bolsa se arma con
`(map hierro '(1 2 3 4 5 6 7 8 9 10))`: `map` aplica la fábrica a cada número, y el resultado es una
lista de diez palos. `laguna` es igual, con un obstáculo: el largo queda guardado en la `lambda`, y
se usa cuando el tiro llega. La condición de altura «de 1 a 3» se escribe `(<= 1 (tiro-altura t) 3)`:
`<=` acepta más de dos argumentos y pregunta si están en orden.

**Superar un obstáculo.** Un obstáculo devuelve un tiro o el símbolo `detenido`, así que la pregunta
«¿lo supera?» es si el resultado no es `detenido`. Una auxiliar con nombre, `supera?`, la escribe una
vez; `palos-utiles` es `filtrar` sobre los palos, preguntando si el obstáculo deja pasar el tiro de
cada uno.

**Los obstáculos seguidos.** `tomados-mientras` es una recursión corta: si la lista está vacía o el
primero no cumple, `()`; si no, el primero y lo que se tome del resto. La pregunta del enunciado es
por qué no alcanza para contar los obstáculos superados. Esta versión la usa directamente:

```scheme sin-ejecutar
(define (obstaculos-superados tiro obstaculos)
  (length (tomados-mientras (lambda (o) (supera? o tiro)) obstaculos)))
```

El problema es que le pasa a cada obstáculo el **mismo** tiro, el del principio, y cada obstáculo
recibe el tiro que dejó el anterior. Con el putter de Rocío, `(12 190 0)`, y el recorrido túnel,
túnel, hoyo, esta versión responde 3: el tiro del principio es lento y entraría en el hoyo. Pero
después de los dos túneles el tiro va a 48, demasiado rápido para el hoyo, y la respuesta es 2. El
criterio de `tomados-mientras` mira cada elemento por separado, y aquí lo que se pregunta depende de
lo que pasó antes. La recursión lleva el tiro nuevo de un obstáculo al siguiente:

```scheme sin-ejecutar
(define (obstaculos-superados tiro obstaculos)
  (if (null? obstaculos)
      0
      (let ((siguiente ((car obstaculos) tiro)))
        (if (eq? siguiente 'detenido)
            0
            (+ 1 (obstaculos-superados siguiente (cdr obstaculos)))))))
```

**El palo más útil.** Es el mayor según la cantidad de obstáculos que supera el tiro de cada palo:
`el-mayor-segun`, del ejercicio 8-2-01, con un criterio que recibe un palo. Ya se queda con el primero
en un empate, como pide el enunciado. El resultado es un palo, una función, y dos funciones no se
pueden comparar con `equal?`; por eso las pruebas no comparan palos, sino los tiros que dan.

::: solucion 8-3-03
:::

**Lo que Verificar no ve.** Si `palos-utiles` usa `filtrar` o una recursión, y si `palo-mas-util`
usa `el-mayor-segun`: solo se comparan los tiros.

**Otras soluciones.** `tomados-mientras` sí sirve si antes se arma la lista de lo que deja cada
obstáculo, uno tras otro, cada uno con el tiro del anterior (después del primer `detenido`, todos
son `detenido`). Los superados son los resultados del principio que no son `detenido`:

::: solucion 8-3-03 con-tomados-mientras
:::

Y `palo-mas-util` con recursión, sin `el-mayor-segun`: con `>=`, el primero de la lista gana los
empates contra el mejor del resto.

::: solucion 8-3-03 mas-util-recursivo
:::

**Referencias.** El parcial «Minigolfito» de Paradigmas de Programación de la UTN Buenos Aires
(2020) está escrito en Haskell, con los palos y los obstáculos como funciones y `takeWhile` para los
obstáculos consecutivos; aquí los números son propios, el obstáculo devuelve `detenido` en lugar de
tener dos partes (una para saber si se supera y otra para el efecto), y la parte de las apuestas,
que es un ranking, no entra.
