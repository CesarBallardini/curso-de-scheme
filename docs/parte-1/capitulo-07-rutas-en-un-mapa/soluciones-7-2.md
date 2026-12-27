---
search: false
---

# Soluciones de la sección 7.2

Soluciones de los ejercicios de la sección «[7.2 Recorridos](./seccion-7-2.md)» del
[capítulo 7](./index.md): el ★ del texto y los de su [práctica](./practica-7-2.md), en el orden de
la práctica. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias
de aima-python (MIT); la tierra es un dato del curso.

## Ejercicio 7-2-01 — ¿Es un recorrido del mapa? {#ejercicio-7-2-01}

**Ejemplos primero.**

| Recorrido | Mapa | válido | longitud | tierra | sin ciclos |
|---|---|---|---|---|---|
| `(arad sibiu rimnicu-vilcea)` | `rumania-noroeste` | `#t` | `220` | `80` | `#t` |
| `(rimnicu-vilcea sibiu arad)` | `rumania-noroeste` | `#t` | `220` | `80` | `#t` |
| `(arad)` | `rumania-noroeste` | `#t` | `0` | `0` | `#t` |
| `(arad oradea sibiu)` | `rumania-noroeste` | `#f` | — | — | `#t` |
| `(arad zerind oradea arad)` | `rumania-noroeste` | `#f` | — | — | `#f` |
| `(arad zerind oradea sibiu arad)` | `rumania-noroeste` | `#t` | `437` | `75` | `#f` |
| `(arad bucharest)` | `rumania-noroeste` | `#f` | — | — | `#t` |
| `(arad sibiu rimnicu-vilcea pitesti bucharest)` | `rumania` | `#t` | `418` | `100` | `#t` |

El segundo es el primero al revés: el mapa no es dirigido, y mide lo mismo. En el cuarto falta
`zerind` entre `arad` y `oradea`. El quinto va bien hasta `oradea`, pero de `oradea` a `arad` no hay
carretera: el error está en el último par, y una solución que mira solo el primero no lo ve. El
sexto da la vuelta al ciclo del noroeste: es válido y tiene un ciclo. `sin-ciclos?` no mira el
mapa, así que responde aunque el recorrido no sea válido.

**Una ambigüedad.** Un recorrido de una sola ciudad no tiene pares, así que ninguno puede fallar:
es válido. El enunciado no dice qué pasa si esa ciudad no está en el mapa, como
`(recorrido-valido? '(bucharest) rumania-noroeste)`. La solución de referencia da `#t`, por la
misma razón, y Verificar no lo prueba. La lista vacía no es un recorrido: no tiene primera ciudad.

**`recorrido-valido?`.** «Cada ciudad está unida a la siguiente» es «todos los pares consecutivos
son tramos»: `todos?`, de la sección 5.4, sobre `(pares-consecutivos recorrido)`. El predicado
recibe un par y pregunta si hay tramo entre sus dos ciudades. `tramo-entre` da el tramo o `#f`, y
`unidas?` lo convierte en `#t` o `#f`. Pasar directamente la `lambda` con `tramo-entre` también
funciona, porque en Scheme todo lo que no es `#f` cuenta como verdadero; `unidas?` hace que el predicado
sea un predicado.

**Una versión intermedia que falla.** Mirar solo el primer par:

```scheme sin-ejecutar
(define (recorrido-valido? recorrido mapa)
  (unidas? (car recorrido) (cadr recorrido) mapa))
```

Da `#t` con `(arad sibiu rimnicu-vilcea)` y `#f` con `(arad oradea sibiu)`, pero `#t` con
`(arad zerind oradea arad)`, cuyo último par no es un tramo, y un error con `(arad)`, que no tiene
`cadr`. Con `todos?` sobre los pares, el recorrido de una ciudad no tiene pares, y `todos?` de la
lista vacía es `#t`: no hace falta un caso aparte.

**Los tramos del recorrido.** Para sumar hace falta la lista de los tramos, uno por par: es lo que
hizo el ejemplo 7-2-recorridos con `map` y una `lambda`. `tramos-del-recorrido` le da un nombre. En
un recorrido válido ningún tramo es `#f`.

**`longitud-del-recorrido`, en cuatro pasos**, sobre la lista de tramos de
`(arad sibiu rimnicu-vilcea)`, que es `((sibiu 140 50) (rimnicu-vilcea 80 30))`:

1. El resultado esperado es 220.
2. El primer tramo es `(sibiu 140 50)`; el resto, `((rimnicu-vilcea 80 30))`.
3. Se supone que la suma del resto ya está hecha: 80.
4. Se combina sumando los kilómetros del primero: 140 + 80.

El paso 4 es la operación del plegado: una `lambda` que recibe un tramo y la suma de los que
siguen, y devuelve `(+ (tramo-km t) suma)`. La lista vacía suma 0, el valor inicial.

**Otra versión que falla.** `(plegar-derecha + 0 (tramos-del-recorrido recorrido mapa))` parece más
corta, pero `+` recibiría un tramo, que es una lista, y daría un error: hay que sacar los
kilómetros de cada tramo antes de sumar, con la `lambda` o con un `map` previo.

**`tierra-del-recorrido`** es el mismo plegado con `tramo-tierra`.

**`sin-ciclos?`, en cuatro pasos**, con `(arad sibiu arad)`:

1. El resultado esperado es `#f`.
2. La primera ciudad es `arad`; el resto, `(sibiu arad)`.
3. `(sin-ciclos? '(sibiu arad))` es `#t`.
4. Pero `arad` vuelve a aparecer en el resto, así que la respuesta es `#f`, diga lo que diga el
   resto.

Los casos: la lista vacía no repite nada (`#t`); si la primera está en el resto, `#f`; si no, la
respuesta es la del resto. `memq` busca la ciudad en el resto.

**Otra versión que falla.** Comparar cada ciudad con la siguiente, `(eq? (car r) (cadr r))`,
encuentra `(sibiu sibiu)`, pero no `(arad sibiu arad)`: un ciclo casi nunca vuelve a la ciudad en el
paso siguiente.

::: solucion 7-2-01
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `recorrido-valido?` usa
`todos?`, ni si las sumas usan un plegado. Tampoco prueban la longitud de un recorrido inválido: con
la solución de referencia es un error, y el ejercicio 7-2-02 lo muestra.

**Otras soluciones.** Con recursión sobre el recorrido, sin `pares-consecutivos`: cada función mira
las dos primeras ciudades, y el caso base es el recorrido de una ciudad. Es el diseño en cuatro
pasos aplicado al recorrido mismo, y repite la misma recursión en tres funciones, que es lo que
`pares-consecutivos` con `todos?` y los plegados evita.

::: solucion 7-2-01 con-recursion
:::

Con una suma por campo: la longitud y la tierra son la misma suma con otro selector, así que el
selector se pasa como argumento, como en la sección 5.2. Un recorrido es válido si `#f` no está
entre sus tramos. Y sin ciclos es no perder ninguna ciudad al quitar los duplicados, que es un
plegado.

::: solucion 7-2-01 una-suma-por-campo
:::

**Referencias.** El ejercicio 4-7-03 validaba un proceso productivo paso a paso; los caminos sin
ciclos de la sección 4.7 llevaban la lista de los visitados para no repetir nodos.

## Ejercicio 7-2-02 — Predecir recorridos {#ejercicio-7-2-02}

Cada fila se responde con el dibujo y la definición de cada función. Las trampas son tres. Un
recorrido al revés pasa por las mismas carreteras, y mide lo mismo. Una ciudad que no está en el
mapa no da error: `tramo-entre` no encuentra el tramo y da `#f`. Y la longitud de un recorrido que no
es válido sí da error, porque el plegado le pide los kilómetros a `#f`.

::: solucion 7-2-02
:::

## Ejercicio 7-2-03 — Tiempo de viaje {#ejercicio-7-2-03}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(horas-del-tramo (crea-tramo 'sibiu 140 50))` | `8/3` |
| `(horas-del-tramo (crea-tramo 'zerind 75 0))` | `5/6` |
| `(velocidad-media (crea-tramo 'sibiu 140 50))` | `105/2` |
| `(velocidad-media (crea-tramo 'zerind 75 0))` | `90` |
| `(horas-del-recorrido '(arad sibiu rimnicu-vilcea) rumania-noroeste)` | `38/9` |
| `(tramo-mas-lento '(arad sibiu rimnicu-vilcea) rumania-noroeste)` | `(sibiu rimnicu-vilcea 360/7)` |
| `(tramo-mas-lento '(timisoara arad zerind) rumania-noroeste)` | `(timisoara arad 90)` |

El tramo de `arad` a `sibiu` tiene 90 km de asfalto, una hora, y 50 de tierra, 5/3 de hora: 8/3.
El de `sibiu` a `rimnicu-vilcea` tiene 50 de asfalto y 30 de tierra: 5/9 + 1 = 14/9 de hora. Juntos,
24/9 + 14/9 = 38/9, algo más de cuatro horas.

**`horas-del-tramo`.** El asfalto de un tramo son sus kilómetros menos su tierra. Cada parte se
divide por su velocidad, y las dos se suman. Con números exactos, `/` da un racional exacto: `(/ 50
30)` es `5/3`, no `1.6666666666666667`. Así las comparaciones de `tramo-mas-lento` no dependen del
redondeo.

**Una versión intermedia que falla.** Dividir todo por la velocidad en tierra, o todo por la de
asfalto, da un número que parece razonable: `(/ 140 90)` es `14/9`, una hora y media. Pero ignora
que 50 de esos kilómetros se hacen a 30 por hora. La prueba con un tramo de asfalto pasa; la de un
tramo con tierra, no.

**`velocidad-media`** son los kilómetros divididos por las horas: `(/ 140 8/3)` es `105/2`, 52,5 km
por hora. Un tramo todo de asfalto va a 90, y uno todo de tierra a 30.

**`horas-del-recorrido`** es el plegado de `longitud-del-recorrido` con `horas-del-tramo` en lugar
de `tramo-km`.

**`tramo-mas-lento`, y una ambigüedad.** «El más lento» puede ser el que más tarda o el de menor
velocidad. El enunciado elige el segundo. En `(arad sibiu rimnicu-vilcea)`, el tramo de `arad` a
`sibiu` tarda más, 8/3 de hora contra 14/9, porque es más largo, pero el de `sibiu` a
`rimnicu-vilcea` es más lento: 360/7, unos 51,4 km por hora, contra 52,5. El resultado lleva las dos
ciudades, así que primero se arma, para cada par, la lista `(desde hasta velocidad)`
(`velocidades-del-recorrido`), y después se elige la de menor velocidad.

**Elegir con un plegado.** El primero empieza como elegido, y `plegar-izquierda` recorre los demás
de izquierda a derecha: cada uno reemplaza al elegido si es **estrictamente** más lento.

**Una versión intermedia que falla.** Con `<=` en lugar de `<`, un empate cambia el elegido: en
`(timisoara arad zerind)` los dos tramos son de asfalto, a 90, y la respuesta sería
`(arad zerind 90)`, el último, en lugar del primero que pide el enunciado.

::: solucion 7-2-03
:::

**Lo que Verificar no ve.** Si `horas-del-recorrido` usa un plegado. Tampoco ve el tiempo de un
recorrido inválido, que no se pide.

**Una observación para la sección 7.5.** Con estas velocidades, la ruta más corta de `arad` a
`bucharest`, `(arad sibiu rimnicu-vilcea pitesti bucharest)`, 418 km, lleva `103/15` horas, unas 6 h
52 min; la que pasa por `fagaras`, 450 km, lleva `20/3`, 6 h 40 min. La más larga es más rápida,
porque tiene menos tierra. La práctica de la sección 7.5 busca la ruta más rápida con la misma
búsqueda que la más corta.

**Otras soluciones.** Con `sort`: la biblioteca del curso ordena de manera estable, así que, ordenadas
por velocidad, entre dos iguales queda primero la que estaba primero, y el más lento es el `car`.
Ordenar todo para quedarse con uno hace más trabajo que el plegado, cosa que en un recorrido no se
nota.

::: solucion 7-2-03 con-sort
:::

Con recursión sobre el recorrido: el más lento de un recorrido de dos ciudades es su único par; con
más, se compara el primer par con el más lento del resto, y en un empate gana el primero.

::: solucion 7-2-03 con-recursion
:::

## Ejercicio 7-2-04 — El tramo más largo y la proporción de tierra {#ejercicio-7-2-04}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(tramo-mas-largo '(timisoara arad zerind oradea sibiu) rumania-noroeste)` | `(oradea sibiu 151)` |
| `(tramo-mas-largo '(sibiu arad sibiu) rumania-noroeste)` | `(sibiu arad 140)` |
| `(tramo-mas-largo '(arad sibiu fagaras bucharest) rumania)` | `(fagaras bucharest 211)` |
| `(proporcion-de-tierra '(arad sibiu rimnicu-vilcea) rumania-noroeste)` | `4/11` |
| `(proporcion-de-tierra '(arad sibiu fagaras bucharest) rumania)` | `1/6` |
| `(proporcion-de-tierra '(timisoara arad zerind) rumania-noroeste)` | `0` |
| `(proporcion-de-tierra '(arad) rumania-noroeste)` | `0` |

En `(sibiu arad sibiu)` se pasa dos veces por la misma carretera, y los dos pares miden 140: el
primero gana. La ruta por `fagaras` mide 450 km con 75 de tierra: 75/450 es 1/6.

**`tramo-mas-largo`.** Es la elección de `tramo-mas-lento`, del ejercicio 7-2-03, con otra clave:
los kilómetros en lugar de la velocidad, y el mayor en lugar del menor. Primero, la lista
`(desde hasta km)` de cada par (`kms-del-recorrido`); después, un plegado que elige.

**Una versión intermedia que falla.** El máximo de los kilómetros sale rápido,
`(plegar-derecha max 0 (map tramo-km (tramos-del-recorrido recorrido mapa)))`, y da 151. Pero el
enunciado pide **cuál** es el tramo, y al quedarse con los números se perdieron las ciudades. Por
eso los datos que se pliegan llevan el par entero.

**El empate.** Con `plegar-izquierda` y `>`, el elegido cambia solo por uno estrictamente más largo,
y en un empate queda el primero.

**`proporcion-de-tierra`, y un caso que divide por cero.** La tierra dividida por la longitud, con
las funciones del ejercicio 7-2-01. Pero un recorrido de una ciudad mide 0, y `(/ 0 0)` es un error.
El enunciado pide 0 para ese caso: el `if` lo separa antes de dividir. Como los dos números son
exactos, el resultado es un racional exacto, y Scheme lo escribe simplificado: 80/220 es `4/11`.

::: solucion 7-2-04
:::

**Lo que Verificar no ve.** Si `tramo-mas-largo` usa un plegado.

**Otras soluciones.** Con `plegar-derecha`: el plegado mira primero el último par, así que para que
en un empate gane el de más a la izquierda, cada par reemplaza al mejor de los que le siguen si es
más largo **o igual**. El valor inicial es el primer par, que ya está en la lista: no cambia el
resultado, y evita tener que pedir el último.

::: solucion 7-2-04 con-plegar-derecha
:::

Con recursión sobre el recorrido, sin la lista intermedia: el primer par contra el más largo del
resto.

::: solucion 7-2-04 con-recursion
:::

## Ejercicio 7-2-05 — Un reparto que pasa por todos {#ejercicio-7-2-05}

**Ejemplos primero.** Con el depósito en `sibiu` y entregas en `arad` y `oradea`, en el noroeste:

| Recorrido | `pasa-por-todos?` | `reparto-valido?` | Por qué |
|---|---|---|---|
| `(sibiu arad zerind oradea sibiu)` | `#t` | `#t` | sale, entrega y vuelve |
| `(sibiu oradea zerind arad sibiu)` | `#t` | `#t` | lo mismo, en el otro sentido |
| `(sibiu arad zerind oradea)` | `#t` | `#f` | no vuelve al depósito |
| `(arad zerind oradea sibiu arad)` | `#t` | `#f` | no sale del depósito |
| `(sibiu arad sibiu)` | `#f` | `#f` | no pasa por `oradea` |
| `(sibiu arad oradea sibiu)` | `#t` | `#f` | de `arad` a `oradea` no hay carretera |

Sin entregas, el recorrido `(sibiu)` es un reparto válido: sale del depósito y ya está de vuelta.

**`pasa-por-todos?`.** La pregunta es sobre las entregas: «cada entrega está en el recorrido». Es
`todos?` sobre la lista de entregas, con un predicado que busca cada una en el recorrido con `memq`.
`memq` da una lista o `#f`, y el `if` lo vuelve booleano.

**Una versión intermedia que falla.** Recorrer la lista equivocada:

```scheme sin-ejecutar
(define (pasa-por-todos? recorrido entregas)
  (todos? (lambda (c) (if (memq c entregas) #t #f))
          recorrido))
```

pregunta si cada ciudad del recorrido es una entrega, que es otra cosa: con
`(sibiu arad zerind oradea sibiu)` da `#f`, porque `sibiu` y `zerind` no son entregas. Las
cuantificaciones se leen con cuidado: «cada entrega está en el recorrido» recorre las entregas.

**`reparto-valido?`.** Son cuatro condiciones, unidas con `and`: el recorrido es válido, su primera
ciudad es el depósito, la última también, y pasa por todas las entregas. La última ciudad es
`ultimo`, del ejercicio 3-2-10. Como un recorrido nunca es vacío, `car` y `ultimo` no fallan.

**Ambigüedades.** Las entregas pueden repetirse, o incluir el depósito: las dos cosas se responden
igual, porque solo se pregunta si cada una aparece. El recorrido puede pasar varias veces por una
ciudad, como `(urziceni hirsova eforie hirsova urziceni …)`, que va y vuelve por la misma carretera
porque `eforie` no tiene otra. Un reparto que vuelve al depósito siempre tiene un ciclo, salvo el
de una sola ciudad: aquí `sin-ciclos?` no tiene nada que decir.

::: solucion 7-2-05
:::

**Lo que Verificar no ve.** Si `pasa-por-todos?` usa `todos?`.

**Otras soluciones.** Con `filtrar`: las entregas que faltan son las que no están en el recorrido, y
pasa por todas si no falta ninguna. Tener la lista de las que faltan sirve, además, para decir
cuáles son. La última ciudad, como el primero del recorrido dado vuelta.

::: solucion 7-2-05 con-filtrar
:::

Sin orden superior, `pasa-por-todos?` es la recursión de `todos?` escrita a mano sobre las entregas.

::: solucion 7-2-05 sin-orden-superior
:::
