---
search: false
---

# Soluciones de la sección 7.3

Soluciones de los ejercicios de la sección «[7.3 Todos los caminos](./seccion-7-3.md)» del
[capítulo 7](./index.md): el ★ del texto y los de su [práctica](./practica-7-3.md), en el orden de
la práctica. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias
de aima-python (MIT); la tierra es un dato del curso.

## Ejercicio 7-3-01 — La ruta más corta por fuerza bruta {#ejercicio-7-3-01}

**Ejemplos primero.** En el noroeste, de `arad` a `rimnicu-vilcea` hay dos caminos: el directo,
`(arad sibiu rimnicu-vilcea)`, de 220 km con 80 de tierra, y la vuelta,
`(arad zerind oradea sibiu rimnicu-vilcea)`, de 377 km con 55.

| Tope | `caminos-con-tope` | `ruta-por-fuerza-bruta` |
|---|---|---|
| 80 | los dos | `(arad sibiu rimnicu-vilcea)` |
| 60 | solo la vuelta | `(arad zerind oradea sibiu rimnicu-vilcea)` |
| 55 | solo la vuelta | `(arad zerind oradea sibiu rimnicu-vilcea)` |
| 54 | `()` | `#f` |

Con tope 80 pasan los dos y gana el más corto. Con 60, el directo queda afuera, y la ruta es la
vuelta aunque mida 157 km más. Con 55, la vuelta lleva justo el tope, y entra. Con 54 no hay ruta.
En el mapa entero, de `arad` a `bucharest`, la respuesta cambia cuatro veces a medida que sube el
tope: `#f` por debajo de 25, la vuelta por el sur (733 km) desde 25, la de `zerind` y `fagaras`
(607 km) desde 50, la de `fagaras` (450 km) desde 75 y la más corta de todas (418 km) desde 100.

**`caminos-con-tope`.** Es el paso «filtrar»: de la lista que da `caminos-sin-ciclos`, los caminos
que cumplen una condición. El predicado recibe un camino y compara su tierra con el tope. Tiene que
ser una `lambda` escrita en el lugar, porque usa `tope` y `mapa`, que son argumentos de
`caminos-con-tope`: una función definida afuera no los conocería.

**Una versión intermedia que falla.** Con `<` en lugar de `<=`, el camino que lleva justo 55 km de
tierra queda afuera con tope 55. «No pasa el tope» incluye llegar al tope: la prueba con tope 55 en
el noroeste, y las de 25, 50, 75 y 100 en el mapa entero, están para eso.

**`mas-corto`, en cuatro pasos**, con la lista `(A B C)`, donde `A` mide 450 km, `B` 605 y `C` 418:

1. El resultado esperado es `C`.
2. El primer camino es `A`; el resto, `(B C)`.
3. Se recorre el resto llevando el mejor que se vio hasta ahora. Al empezar, el mejor es `A`.
4. Cada camino se compara con el mejor: `B` no es más corto que `A`, y el mejor sigue siendo `A`;
   `C` sí, y pasa a ser el mejor. Al terminar la lista, el mejor es la respuesta.

Es un plegado por la izquierda, el de los acumuladores: el valor inicial es el primer camino, la
lista es el resto, y la operación recibe el mejor y un camino, y devuelve el que queda. Por eso la
lista no puede ser vacía: sin un primer camino no hay con qué empezar.

**El empate.** La operación cambia el mejor solo si el camino nuevo es **estrictamente** más corto.
Con `<=`, de dos caminos iguales quedaría el último, y el enunciado pide el primero.

**`ruta-por-fuerza-bruta`** junta los pasos. Los candidatos se calculan una vez y se nombran con
`let`, porque se usan dos veces: para preguntar si hay alguno y para elegir.

**Otra versión que falla.** Sin la pregunta por la lista vacía:

```scheme sin-ejecutar
(define (ruta-por-fuerza-bruta origen destino tope mapa)
  (mas-corto (caminos-con-tope origen destino tope mapa) mapa))
```

Funciona con tope 75 y da un error con tope 20: `mas-corto` le pide el `car` a la lista vacía.

**Y otra, más traicionera.** Elegir primero y filtrar después: buscar el camino más corto de todos y
devolverlo si no pasa el tope, y si lo pasa, `#f`. Con tope 100 da la respuesta correcta. Con tope
75 da `#f`, porque el más corto lleva 100 km de tierra, y hay una ruta de 450 km que sí cumple. El
orden de los pasos es parte de la solución: primero se descartan los que no sirven, y solo
entonces se elige.

::: solucion 7-3-01
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `caminos-con-tope` usa
`filtrar` ni si `mas-corto` usa un plegado. El resultado de `caminos-con-tope` se compara como
conjunto, así que tampoco ven su orden. Y no miden el trabajo: `mas-corto` vuelve a calcular la
longitud del mejor en cada comparación, cosa que en diez caminos no se nota.

**Otras soluciones.** Con `#f` como valor inicial: el plegado empieza sin ningún camino, y la
operación acepta el primero que ve. Así `mas-corto` responde `#f` con la lista vacía, y
`ruta-por-fuerza-bruta` no necesita preguntar nada. Está escrita con `plegar-derecha`, que mira
primero el último camino: para que en un empate gane el de más a la izquierda, la comparación pasa
a ser `<=`.

::: solucion 7-3-01 con-falso-inicial
:::

Con `sort`: ordenados por longitud, el más corto es el primero. El `sort` de la biblioteca del curso
es estable, así que dos caminos iguales quedan en el orden en que estaban y el empate se resuelve
solo. Ordenar toda la lista para quedarse con un elemento hace más trabajo que el plegado. El filtro
está escrito aquí con la recursión de la sección 5.4, sin `filtrar`.

::: solucion 7-3-01 con-sort
:::

**Referencias.** Generar todos los caminos es el ejercicio 4-7-01, y elegir el más corto de un
grafo con pesos, el 4-7-09. La pregunta, la ruta más corta que no supera un máximo de tierra, es la
de la Guía 2 de la cátedra, que la sección 7.5 responde sin generar todos los caminos.

## Ejercicio 7-3-02 — ¿Cuántos caminos hay? {#ejercicio-7-3-02}

Para contar caminos sin escribirlos todos sirve buscar una ciudad por la que haya que pasar. En
`rumania-centro`, todo camino de `arad` a `bucharest` pasa por `sibiu`, y pasa una sola vez: los
caminos son las maneras de llegar a `sibiu` multiplicadas por las de seguir desde ahí. Cada ciclo
que hay que atravesar aporta sus dos lados, y las ciudades que cuelgan de una sola carretera no
aportan nada. Cuando los ciclos comparten carreteras, como los dos que pasan por `rimnicu-vilcea` y
`pitesti` en `rumania-centro-sur`, ya no alcanza con multiplicar por dos, y hay que contar las
maneras de cruzar ese tramo del mapa.

::: solucion 7-3-02
:::

La cuenta pasa de 2 a 4, a 6 y a 10 a medida que el mapa crece, y Rumania sigue siendo un mapa
tranquilo. Lo que hace crecer la cuenta no son las ciudades, sino las carreteras que cierran ciclos.

## Ejercicio 7-3-03 — Caminos que pasan por una ciudad o la evitan {#ejercicio-7-3-03}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((pasa-por 'sibiu) '(arad sibiu fagaras))` | `#t` |
| `((pasa-por 'fagaras) '(arad sibiu fagaras))` | `#t` |
| `((pasa-por 'oradea) '(arad sibiu fagaras))` | `#f` |
| `((evita 'oradea) '(arad sibiu fagaras))` | `#t` |
| `((y-tambien (pasa-por 'sibiu) (evita 'fagaras)) '(arad sibiu fagaras))` | `#f` |
| `(caminos-que-cumplen (evita 'sibiu) 'arad 'rimnicu-vilcea rumania-noroeste)` | `()` |

Cada llamada tiene dos pares de paréntesis al principio: `(pasa-por 'sibiu)` da una función, y esa
función se aplica al camino. En el noroeste no se llega a `rimnicu-vilcea` sin pasar por `sibiu`, y
el último resultado es la lista vacía.

**`pasa-por`.** Una función que devuelve una función: el cuerpo es una `lambda` que recibe el
camino. La `lambda` recuerda la ciudad con la que se la fabricó, como `mayor-que` recordaba su
número en la sección 5.3. «El camino pasa por la ciudad» es «la ciudad está en la lista», y de eso
se ocupa `memq`.

**Una versión intermedia que falla.** Devolver lo que da `memq`:

```scheme sin-ejecutar
(define (pasa-por ciudad)
  (lambda (camino)
    (memq ciudad camino)))
```

`((pasa-por 'sibiu) '(arad sibiu fagaras))` da `(sibiu fagaras)`, no `#t`. Dentro de `filtrar` funciona
igual, porque todo lo que no es `#f` cuenta como verdadero, pero el enunciado pide un predicado, y
Verificar compara con `#t`. El `if` convierte la respuesta.

**`evita`** niega la misma búsqueda. `not` ya devuelve `#t` o `#f`, y no hace falta el `if`.

**`y-tambien`** recibe dos predicados y fabrica un tercero, que le hace las dos preguntas al mismo
dato. No sabe nada de caminos: sirve igual con `even?` y `positive?`.

**Otra versión que falla.** `(define (y-tambien p q) (and p q))` no aplica los predicados: `p` y
`q` son procedimientos, los dos cuentan como verdaderos, y `and` devuelve el último. El resultado es
`q`, que es una función, así que la prueba «devuelve un procedimiento» pasa; pero el segundo
predicado solo no es la conjunción. Falta la `lambda` que recibe el dato.

**`caminos-que-cumplen`** es `caminos-con-tope`, del ejercicio 7-3-01, con el predicado como
argumento en lugar del tope. Y `caminos-con-tope` se puede escribir con ella: su predicado es
`(lambda (camino) (<= (tierra-del-recorrido camino mapa) tope))`.

::: solucion 7-3-03
:::

**Lo que Verificar no ve.** Si `caminos-que-cumplen` usa `filtrar`. Tampoco prueba predicados que
devuelvan otra cosa que `#t` o `#f`.

**Otras soluciones.** Con `complemento`, del ejercicio 5-5-08, que fabrica el predicado contrario
de otro: evitar una ciudad es lo contrario de pasar por ella, y `evita` no repite la búsqueda.
`y-tambien` está escrita con `if`, que es lo que `and` hace con dos operandos.

::: solucion 7-3-03 con-complemento
:::

Con plegados: pasar por una ciudad es que alguna del camino sea esa, un plegado con `or`; evitarla,
que todas sean otra, un plegado con `and`. Son `alguno?` y `todos?` de la sección 5.4, escritos como
en la 5.6. El filtro también es un plegado.

::: solucion 7-3-03 con-plegado
:::

**Referencias.** Las fábricas de predicados son de la sección 5.3 (`mayor-que`, `igual-a`), y
combinar predicados, de la 5.5. La sección 7.4 le pasa a la búsqueda un predicado que dice cuándo
se llegó.

## Ejercicio 7-3-04 — Las k rutas más cortas {#ejercicio-7-3-04}

**Ejemplos primero.** De `arad` a `bucharest`, con tope 75, quedan cinco caminos. Ordenados:

| km | tierra | Camino |
|---|---|---|
| 450 | 75 | `(arad sibiu fagaras bucharest)` |
| 575 | 75 | `(arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)` |
| 607 | 50 | `(arad zerind oradea sibiu fagaras bucharest)` |
| 733 | 25 | `(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest)` |
| 838 | 75 | `(arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest)` |

Con `k` igual a 2, la respuesta son los dos primeros; con 5 o con 50, los cinco; con 0, la lista
vacía. Con tope 0 no hay caminos, y la respuesta es la lista vacía para cualquier `k`: aquí «no hay»
no es `#f`, porque el resultado es una lista, y la lista vacía ya lo dice.

**`ordenados-por-longitud`.** `sort` recibe la lista y una función de dos argumentos que responde
si el primero va antes que el segundo. Aquí, si su longitud es menor. La `lambda` usa `mapa`, y por
eso se escribe en el lugar.

**Una versión intermedia que falla.** Con `<=` en la comparación. `sort` espera una pregunta
estricta, «va antes», que dé `#f` cuando los dos empatan. Con `<=`, de dos caminos iguales cada uno
va antes que el otro, y el orden de los empates deja de estar garantizado.

**`k-mas-cortas`** son cuatro pasos en fila: generar y filtrar, que es `caminos-con-tope`, ordenar
y cortar. `primeros` ya se ocupa del caso en que hay menos de `k`.

**Otra versión que falla.** Cortar antes de ordenar,
`(ordenados-por-longitud (primeros k (caminos-con-tope …)) mapa)`, da los `k` primeros que encontró
la búsqueda, ordenados entre sí. Con tope 75 y `k` igual a 2 serían el de 450 y el de 733 km, y el
de 575 se pierde. El orden en que la búsqueda encuentra los caminos no tiene que ver con su
longitud.

::: solucion 7-3-04
:::

**Lo que Verificar no ve.** Si se usa `sort`, ni cuántas veces se calcula la longitud de cada
camino.

**Otras soluciones.** Con la longitud al lado: `sort` compara cada camino varias veces, y cada
comparación vuelve a sumar sus tramos. Si antes de ordenar se arma, para cada camino, el par
`(longitud . camino)`, la longitud se calcula una vez; se ordena por el `car` y al final se quitan
las longitudes con `map cdr`.

::: solucion 7-3-04 con-la-longitud-al-lado
:::

Eligiendo de a uno: el más corto adelante, con `mas-corto` del ejercicio 7-3-01, y después los
demás. Para las `k` más cortas no hace falta ordenar todos: se elige `k` veces. Con `k` chico y
muchos caminos hace menos trabajo que ordenar; con `k` grande, más.

::: solucion 7-3-04 eligiendo-de-a-uno
:::

**Referencias.** `primeros` es del ejercicio 3-2-08, y `sort` con un comparador, de la sección 5.3.
Aun para dar dos rutas, esta solución arma todos los caminos. La sección 7.6 los entrega de a uno,
del más corto al más largo, como un flujo, y calcula solo los que se le piden.

## Ejercicio 7-3-05 — La ruta con menos tierra que no pasa de L km {#ejercicio-7-3-05}

**Ejemplos primero.** De `arad` a `bucharest`:

| Largo máximo | `ruta-con-menos-tierra` | km | tierra |
|---|---|---|---|
| 400 | `#f` | — | — |
| 418 | `(arad sibiu rimnicu-vilcea pitesti bucharest)` | 418 | 100 |
| 450 | `(arad sibiu fagaras bucharest)` | 450 | 75 |
| 607 | `(arad zerind oradea sibiu fagaras bucharest)` | 607 | 50 |
| 733 | `(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest)` | 733 | 25 |

Es la misma escalera del ejercicio 7-3-01, subida por el otro lado: allá, más tope de tierra
permitía una ruta más corta; aquí, más kilómetros permiten una ruta con menos tierra.

**`mejor-segun`.** `mas-corto` es un plegado con una comparación escrita adentro, la de las
longitudes. Si la comparación se saca y se recibe como argumento, queda la misma función para
cualquier criterio: es la abstracción de la sección 5.2, «la misma estructura, cambia una parte».
`(mejor-segun < '(5 2 8 2))` es el mínimo, y con `>`, el máximo. Como en `mas-corto`, el mejor se
cambia solo por uno estrictamente mejor, y eso deja primero al que estaba antes. `mas-corto` se
puede volver a escribir así:

```scheme sin-ejecutar
(define (mas-corto caminos mapa)
  (mejor-segun (lambda (a b)
                 (< (longitud-del-recorrido a mapa)
                    (longitud-del-recorrido b mapa)))
               caminos))
```

**`comparador-por`.** La comparación que hace falta tiene dos niveles: primero la tierra, y la
longitud solo para desempatar. Es el orden de un diccionario, que mira la segunda letra cuando la
primera coincide. La función recibe las dos medidas y devuelve la comparación, una `lambda` de dos
argumentos: `a` es mejor si su primera medida es menor, o si son iguales y su segunda medida es
menor.

**Una versión intermedia que falla.** Comparar solo la tierra,
`(lambda (a b) (< (medida a) (medida b)))`, resuelve bien todas las filas de la tabla, porque en
ninguna hay empate. Falla de `arad` a `pitesti` con un largo de 600: hay dos caminos con 75 km de
tierra, el que va por `fagaras` y `bucharest`, de 551 km, y el que va por `zerind`, `oradea` y
`rimnicu-vilcea`, de 474. La búsqueda encuentra primero el de 551, y sin el desempate esa sería la
respuesta. Con el desempate, la de 474.

**Otra versión que falla.** Sumar las dos medidas, o compararlas con `and`,
`(and (< tierra-a tierra-b) (< km-a km-b))`: un camino con menos tierra y más kilómetros no sería
mejor que el otro, ni el otro mejor que él, y quedaría el primero de la lista, sea cual sea.

**`ruta-con-menos-tierra`** tiene la forma de `ruta-por-fuerza-bruta`: generar, filtrar por
longitud, preguntar si quedó alguno y elegir. Las medidas son dos `lambda` que reciben un camino y
usan `mapa`.

::: solucion 7-3-05
:::

**Lo que Verificar no ve.** Si `ruta-con-menos-tierra` usa `mejor-segun` y `comparador-por`, o si
tiene la comparación escrita adentro.

**Otras soluciones.** Con `sort`: una comparación estricta es justo lo que `sort` recibe, y como es
estable, el mejor es el primero de la lista ordenada.

::: solucion 7-3-05 con-sort
:::

Con recursión y un acumulador, que es lo que `plegar-izquierda` hace por dentro: el candidato viaja
como argumento. `comparador-por` está escrita con `cond`, que deja a la vista los tres casos: gana
la primera medida, pierde la primera medida, o empatan y decide la segunda.

::: solucion 7-3-05 con-recursion
:::

**Referencias.** La sección 7.5 ordena su agenda con una comparación como estas, y su práctica
cambia la longitud por otro costo sin tocar la búsqueda.
