---
search: false
---

# Soluciones de la sección 7.1

Soluciones de los ejercicios de la sección «[7.1 El mapa como dato](./seccion-7-1.md)» del
[capítulo 7](./index.md): los ★ del texto y los de su [práctica](./practica-7-1.md), en el orden de
la práctica. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias
de aima-python (MIT); la tierra es un dato del curso.

## Ejercicio 7-1-01 — Tramos y vecinas {#ejercicio-7-1-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(tramo-entre 'arad 'sibiu rumania-noroeste)` | `(sibiu 140 50)` |
| `(tramo-entre 'arad 'oradea rumania-noroeste)` | `#f` |
| `(tramo-entre 'bucharest 'pitesti rumania-noroeste)` | `#f` |
| `(km-entre 'craiova 'pitesti rumania)` | `138` |
| `(km-entre 'arad 'bucharest rumania)` | `#f` |
| `(vecinas-sin-tierra 'arad rumania-noroeste)` | `(timisoara zerind)` |
| `(vecinas-sin-tierra 'sibiu rumania-noroeste)` | `()` |
| `(tierra-total-desde 'sibiu rumania-noroeste)` | `90` |
| `(tierra-total-desde 'bucharest rumania)` | `45` |

`arad` y `oradea` no son vecinas en el noroeste: se llega de una a la otra, pero por `zerind`. En el
noroeste no hay fila de `bucharest`, y `tramos-desde` da la lista vacía: no hay ningún tramo que
buscar. Los 45 km de tierra de `bucharest` son los 25 de la carretera a `fagaras` y los 20 de la de
`giurgiu`.

**Los casos de `tramo-entre`.** Es el molde «buscar» de la sección 3.2 sobre la lista de tramos de
`a`, con una auxiliar, `tramo-hacia`, que recibe esa lista:

1. la lista está vacía: no hay tramo hasta `b`, y la respuesta es `#f`;
2. el primer tramo llega a `b`: es la respuesta;
3. si no, la respuesta es la que se encuentre en el resto.

**El diseño en cuatro pasos**, con `(tramo-hacia 'zerind '((sibiu 140 50) (timisoara 118 0) (zerind
75 0)))`:

1. El resultado esperado es `(zerind 75 0)`.
2. El primer tramo llega a `sibiu`, que no es `zerind`; el resto es `((timisoara 118 0) (zerind 75
   0))`.
3. Se supone que la función ya busca en el resto: da `(zerind 75 0)`.
4. Como el primero no sirve, la respuesta es la del resto, tal cual.

**Una versión intermedia que falla.** Sin el caso de la lista vacía, la búsqueda funciona mientras
el tramo esté:

```scheme sin-ejecutar
(define (tramo-hacia b tramos)
  (if (eq? (tramo-destino (car tramos)) b)
      (car tramos)
      (tramo-hacia b (cdr tramos))))
```

`(tramo-entre 'arad 'sibiu rumania-noroeste)` da `(sibiu 140 50)`, pero
`(tramo-entre 'arad 'oradea rumania-noroeste)` recorre los tres tramos de `arad` sin encontrar
`oradea` y termina pidiendo el `car` de la lista vacía: un error, en lugar de `#f`.

**`km-entre`.** La tentación es `(tramo-km (tramo-entre a b mapa))`, que funciona con dos vecinas y da
error con dos que no lo son, porque `tramo-km` recibe `#f`. Hay que mirar el resultado antes de
usarlo: `let` le da un nombre, y el `if` separa los dos casos. Es lo mismo que hacía `peso` en el
ejercicio 4-7-09.

**`vecinas-sin-tierra`.** Es una tubería de la sección 5.5: `filtrar` se queda con los tramos de
tierra 0, y `map` con `tramo-destino` da sus destinos. El orden importa: después del `map` ya no
quedan tramos, solo nombres, y no se podría preguntar por la tierra.

**`tierra-total-desde`.** Un plegado de la sección 5.6: la `lambda` recibe un tramo y la suma de los
que siguen, y suma la tierra del tramo; la lista vacía suma 0. Para una ciudad que no está, la lista
es vacía y la tierra total es 0, sin un caso aparte.

::: solucion 7-1-01
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `tierra-total-desde` usa un
plegado, ni si las funciones respetan la barrera. `(assq b (tramos-desde a mapa))` también encuentra
el tramo, porque un tramo es una lista que empieza con su destino, y pasa todas las pruebas; pero
deja de funcionar en cuanto el tramo se escribe de otra manera, como en el ejercicio 7-1-05.

**Otras soluciones.** `tramo-entre` con `filtrar`: los tramos de `a` que llegan a `b` son a lo sumo
uno, y la respuesta es el primero o `#f`. Recorre toda la fila aunque el tramo esté al principio,
algo que en un mapa de carreteras no se nota. La tierra total, como tubería: los números de tierra
con `map`, sumados con `plegar-derecha` y `+`.

::: solucion 7-1-01 con-filtrar
:::

Sin orden superior, `vecinas-sin-tierra` es un filtro de la sección 3.5 que además transforma lo
que deja, y `km-entre` se escribe con `and`: `(and t (tramo-km t))` da `#f` si `t` es `#f`, y los
kilómetros si no, porque `and` devuelve el valor de su última expresión.

::: solucion 7-1-01 sin-orden-superior
:::

**Referencias.** `vecinos` y `peso`, del ejercicio 4-7-09, hacen lo mismo en un grafo con un solo
peso por arista.

## Ejercicio 7-1-02 — Un mapa bien formado {#ejercicio-7-1-02}

**Ejemplos primero.**

| Mapa | `simetrico?` | `datos-validos?` | `ciudades-aisladas` |
|---|---|---|---|
| `rumania-noroeste` | `#t` | `#t` | `()` |
| `mapa-con-errores` | `#f` | `#t` | `(zerind)` |
| `((oradea (zerind 71 15)) (zerind (oradea 17 15)))` | `#f` | `#t` | `()` |
| `((lugoj (mehadia 70 80)) (mehadia (lugoj 70 80)))` | `#t` | `#f` | `()` |
| `((iasi (vaslui 0 0)) (vaslui (iasi 0 0)))` | `#t` | `#f` | `()` |
| `()` | `#t` | `#t` | `()` |

En `mapa-con-errores`, el tramo de `arad` a `zerind` no tiene vuelta, porque la fila de `zerind`
está vacía. En el tercer mapa la vuelta existe, pero con 17 km en lugar de 71: un error de escritura
que una búsqueda no advertiría. El cuarto es simétrico pero tiene más tierra que largo, y el quinto,
una carretera de 0 km.

**Los casos.** Las tres preguntas recorren las ciudades del mapa y, en las dos primeras, los tramos
de cada una. «Todos los tramos de todas las ciudades» es un `todos?` adentro de otro, de la sección
5.4: el de afuera recorre `(ciudades mapa)`, y el de adentro, `(tramos-desde c mapa)`. Para un tramo
`t` que sale de `c`, la vuelta es `(tramo-entre (tramo-destino t) c mapa)`, y hay tres casos:

1. no hay vuelta (`#f`): el mapa no es simétrico;
2. hay vuelta, pero con otros kilómetros o con otra tierra: tampoco;
3. hay vuelta con los mismos datos: este tramo está bien.

**Una versión intermedia que falla.** Si la comparación se escribe directamente sobre la vuelta,
sin preguntar antes si existe:

```scheme sin-ejecutar
(define (con-vuelta? ciudad t mapa)
  (let ((vuelta (tramo-entre (tramo-destino t) ciudad mapa)))
    (and (= (tramo-km vuelta) (tramo-km t))
         (= (tramo-tierra vuelta) (tramo-tierra t)))))
```

Con un mapa bien formado da `#t`, pero con `mapa-con-errores` da un error en lugar de `#f`:
`tramo-km` recibe `#f`, porque `zerind` no tiene tramo hasta `arad`. Poner `vuelta` primero en el
`and` lo arregla: si es `#f`, `and` se detiene ahí, sin evaluar las comparaciones.

`datos-validos?` tiene la misma forma con otra pregunta por tramo, `tramo-valido?`. En R5RS, `<=`
recibe cualquier cantidad de argumentos: `(<= 0 tierra km)` pregunta las dos desigualdades de una
vez. `ciudades-aisladas` filtra las ciudades cuya lista de tramos es vacía.

::: solucion 7-1-02
:::

**Ambigüedades.** Un tramo hacia una ciudad sin fila no tiene vuelta, así que `simetrico?` responde
`#f`: no hace falta una pregunta aparte. El mapa vacío es simétrico y tiene datos válidos, porque
`todos?` de la lista vacía es `#t`: no hay ningún tramo que lo contradiga. Una ciudad aislada no
rompe nada: el mapa del este de las pruebas ocultas, que no incluye a `bucharest` y deja a `giurgiu`
sin tramos, está bien formado. El enunciado no considera una ciudad con dos filas ni un tramo de una
ciudad a sí misma; las pruebas no los usan.

**Otras soluciones.** La vuelta esperada se puede armar con el constructor y comparar entera con
`equal?`: si no hay vuelta, `equal?` compara `#f` con un tramo y da `#f`, sin un caso aparte. Sirve
para cualquier representación del tramo que se pueda comparar con `equal?`, como la del ejercicio
7-1-05.

::: solucion 7-1-02 con-equal
:::

Una pregunta por «todos» es una pregunta por «ninguno» al revés: el mapa es simétrico si la lista de
las ciudades con algún tramo sin vuelta es vacía. Es la ley de De Morgan, con `filtrar` en lugar de
`todos?`. Recorre el mapa entero aunque el primer tramo ya falle; `todos?` se detiene en el primero.

::: solucion 7-1-02 contando-los-malos
:::

## Ejercicio 7-1-03 — De vuelta a la lista de carreteras {#ejercicio-7-1-03}

**Ejemplos primero.**

| Mapa | `carreteras-del-mapa` (un orden posible) |
|---|---|
| `((arad (zerind 75 0)) (zerind (arad 75 0)))` | `((arad zerind 75 0))` |
| `rumania-noroeste` | `((arad sibiu 140 50) (arad timisoara 118 0) (arad zerind 75 0) (oradea sibiu 151 10) (oradea zerind 71 15) (rimnicu-vilcea sibiu 80 30))` |
| `()` | `()` |

Con el noroeste sale exactamente `carreteras-del-noroeste`, el registro del ejemplo
7-1-de-carreteras-a-mapa. Con la tabla `construido` de ese ejemplo, cuyas filas empiezan por
`rimnicu-vilcea` y `sibiu`, la carretera de `arad` a `sibiu` sale como `(sibiu arad 140 50)`: la fila
de `sibiu` aparece antes que la de `arad`.

**Los casos.** Se recorren las ciudades en el orden de la tabla, llevando la lista de las ya
recorridas, `vistas`:

1. no quedan ciudades: no hay más carreteras;
2. si no, de la primera ciudad salen las carreteras de sus tramos que **no** van a una ciudad
   vista; las que van a una vista ya se contaron desde la otra punta. Después siguen las
   carreteras del resto de las ciudades, con esta agregada a las vistas.

**El diseño en cuatro pasos**, con el noroeste:

1. El resultado esperado son las seis carreteras de arriba.
2. La primera ciudad es `arad`, y todavía no hay vistas: sus tres tramos dan tres carreteras,
   `(arad sibiu 140 50)`, `(arad timisoara 118 0)` y `(arad zerind 75 0)`.
3. Se supone que la función ya da las carreteras de `(oradea rimnicu-vilcea sibiu timisoara zerind)`
   con `(arad)` como vistas: son las otras tres. El tramo de `sibiu` a `arad`, por ejemplo, no
   aparece, porque `arad` está vista.
4. Falta juntar las dos listas con `append`.

Las carreteras de la primera ciudad son una tubería: `filtrar` se queda con los tramos cuyo destino no
está en `vistas`, y `map` convierte cada tramo en una carretera, con `crea-carretera`.

**Una versión intermedia que falla.** Sin `vistas`, cada carretera sale dos veces, una desde cada
punta: con el noroeste, la lista tiene doce carreteras, y entre ellas `(arad sibiu 140 50)` y
`(sibiu arad 140 50)`.

::: solucion 7-1-03
:::

**Ambigüedades.** «Aparece antes en la tabla» no es «va antes en orden alfabético»: en el
noroeste coinciden, porque la tabla está en orden alfabético, pero en `construido` no. Una ciudad
aislada no tiene ninguna carretera, así que el registro la pierde: la vuelta con el ejemplo
7-1-de-carreteras-a-mapa no devuelve la fila `(giurgiu)` del mapa del este. Un registro de
carreteras no tiene dónde anotar una ciudad sin carreteras; por eso las pruebas de ida y vuelta
usan mapas sin ciudades aisladas.

**Lo que Verificar no ve.** Las pruebas comparan las carreteras como conjuntos, porque el orden no es
parte del enunciado, y arman el mapa de vuelta con su propia copia del ejemplo.

**Otras soluciones.** Sin acumulador: un tramo de `c` a `d` da una carretera si `d` está entre las
ciudades que vienen después de `c` en la tabla. `(memq c (ciudades mapa))` es la cola de la lista
de ciudades que empieza en `c`, y su `cdr`, las que siguen. Las carreteras de cada ciudad se juntan
con `apply` y `append`, de la sección 1.5. Pregunta la posición de cada destino recorriendo la
lista de ciudades, así que hace más trabajo que la solución con `vistas`.

::: solucion 7-1-03 ciudades-siguientes
:::

Con dos recursiones, sin `filtrar` ni `map`: una por las ciudades y otra por los tramos de cada
una. La de los tramos recibe, como último argumento, las carreteras del resto de las ciudades, y
les pone adelante las suyas: así no hace falta `append`.

::: solucion 7-1-03 sin-orden-superior
:::

## Ejercicio 7-1-04 — Abrir y cortar carreteras {#ejercicio-7-1-04}

**Ejemplos primero.** Con el noroeste:

| Llamada | Lo que cambia |
|---|---|
| `(mapa-con-carretera 'arad 'oradea 130 0 rumania-noroeste)` | `(tramo-entre 'oradea 'arad …)` es `(arad 130 0)` |
| `(mapa-con-carretera 'sibiu 'fagaras 99 0 rumania-noroeste)` | aparece la fila de `fagaras`, con el tramo `(sibiu 99 0)` |
| `(mapa-sin-carretera 'arad 'sibiu rumania-noroeste)` | `(vecinas 'arad …)` es `(timisoara zerind)`, y `(vecinas 'sibiu …)`, `(oradea rimnicu-vilcea)` |
| `(mapa-sin-carretera 'sibiu 'rimnicu-vilcea rumania-noroeste)` | la fila de `rimnicu-vilcea` queda vacía, pero sigue |
| `(mapa-asfaltado 'arad 'sibiu rumania-noroeste)` | la carretera es `(sibiu 140 0)` desde `arad` y `(arad 140 0)` desde `sibiu` |

En todos los casos, `rumania-noroeste` sigue igual después de la llamada.

**`mapa-con-carretera`.** Es `con-carretera` del ejemplo, con los datos sueltos en lugar de un registro:
un tramo de ida en la fila de `a`, y sobre ese mapa, uno de vuelta en la fila de `b`. `con-tramo`
crea las filas que faltan.

**`mapa-sin-carretera`.** Son dos cortes, uno por fila. Para sacar el tramo de `a` hasta `b`, la fila
de `a` se reemplaza, con `sobrescrita`, por sus tramos menos el que llega a `b`: un `filtrar` con la
pregunta negada, que conserva el orden de los demás.

**Una versión intermedia que falla.** Si el corte se escribe solo con `sobrescrita`:

```scheme sin-ejecutar
(define (mapa-sin-tramo a b mapa)
  (sobrescrita a
               (filtrar (lambda (t) (not (eq? (tramo-destino t) b)))
                        (tramos-desde a mapa))
               mapa))
```

Funciona con dos ciudades del mapa, pero `(mapa-sin-carretera 'bucharest 'arad rumania-noroeste)` no da
el mismo mapa: `sobrescrita` agrega al final una fila `(bucharest)`, porque la ciudad no estaba.
Hay que preguntar antes si la ciudad tiene fila, con `memq` sobre `(ciudades mapa)`.

**`mapa-asfaltado`.** Asfaltar es cortar la carretera y volver a abrirla con los mismos kilómetros y
tierra 0. Los kilómetros se leen antes de cortar, con `tramo-entre`; si no hay carretera, el mapa es el
mismo.

::: solucion 7-1-04
:::

**El mapa viejo no cambia.** Ninguna de las tres funciones modifica nada: cada una arma listas
nuevas con `cons`, `sobrescrita` y `filtrar`, y la vieja sigue en su lugar, como el registro nuevo
de la sección 4.1 (ejemplo 4-1-registro-nuevo). Las filas que no cambian no se copian: el mapa
nuevo y el viejo las comparten.

**Ambigüedades.** Si ya hay una carretera entre `a` y `b`, `mapa-con-carretera` agrega otro tramo en cada
fila: el mapa queda con dos carreteras entre las mismas ciudades, y `tramo-entre` encuentra el nuevo,
que está adelante. El enunciado lo deja afuera. `mapa-asfaltado` pone la carretera asfaltada adelante
en cada fila; el enunciado no pide conservar ese orden, y las pruebas miran la carretera con
`tramo-entre`.

**Otras soluciones.** Cortar y asfaltar son la misma operación: reemplazar, en las dos filas, el
tramo de la carretera por una lista de tramos, vacía para cortar o con el tramo sin tierra para
asfaltar. `con-tramos-cambiados` recorre las filas con `map` y cambia solo la de `a`; así el tramo
asfaltado queda en su lugar, y una ciudad que no tiene fila no se agrega.

::: solucion 7-1-04 en-su-lugar
:::

## Ejercicio 7-1-05 — Otra representación del tramo {#ejercicio-7-1-05}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(crea-tramo 'sibiu 140 50)` | `(tramo sibiu 140 90)` |
| `(crea-tramo 'zerind 75 0)` | `(tramo zerind 75 75)` |
| `(tramo-tierra (crea-tramo 'sibiu 140 50))` | `50` |
| `(tramo? (crea-tramo 'iasi 92 0))` | `#t` |
| `(tramo? '(iasi 92 0))` | `#f` |

Una carretera toda de asfalto guarda su largo entero como asfalto, y una toda de tierra guarda 0.

**El diseño.** La lista tiene ahora una etiqueta adelante, así que cada campo se corrió un lugar: el
destino es el `cadr`, los kilómetros el `caddr`, y el asfalto el `cadddr`. `crea-tramo` recibe la
tierra, como antes, y guarda la diferencia con los kilómetros; `tramo-tierra` hace la cuenta al
revés. `tramo?` mira la etiqueta, como `punto?` en el ejemplo 4-1-registros.

**Una versión intermedia que falla.** Si `crea-tramo` guarda la tierra en el lugar del asfalto, sin
hacer la cuenta:

```scheme sin-ejecutar
(define (crea-tramo destino km tierra)
  (list 'tramo destino km tierra))
```

`(tramo-tierra (crea-tramo 'sibiu 140 50))` da 90, y todo el ejercicio 7-1-01 responde mal sin dar
ningún error: `(vecinas-sin-tierra 'arad rumania-noroeste)` deja de dar `(timisoara zerind)`, porque
los dos tramos de asfalto parecen todos de tierra.

::: solucion 7-1-05
:::

**Por qué el resto funciona sin cambios.** Las funciones del ejercicio 7-1-01 y `mapa-de-carreteras`
usan solo `crea-tramo` y los tres selectores: ninguna sabe en qué lugar de la lista está cada dato.
Si `tramo-entre` se hubiera escrito con `assq`, que busca una lista cuyo primer elemento es el
destino, no encontraría nada: ahora el primer elemento es la etiqueta `tramo`.

**Por qué el mapa se arma con `mapa-de-carreteras`.** Una tabla escrita a mano tiene los tramos en la
representación vieja: con la barrera nueva, `(tramo-destino '(sibiu 140 50))` es `140`. El mapa
armado desde el registro de carreteras pasa por `crea-tramo`, y por eso sirve con cualquier barrera.
Es la otra cara de la barrera: los datos también se construyen a través de ella.

**Lo que Verificar no ve.** Que el resto del bloque quedó sin cambios: las pruebas corren lo que el
bloque tiene. Si se cambia `tramo-entre`, ya no se está probando la barrera.

**Otras soluciones.** Con `list-ref`, de la sección 1.3, cada selector dice el número de su campo, y
un selector más, `tramo-asfalto`, es el único que sabe dónde está el asfalto: `tramo-tierra` se
escribe con los otros dos. `tramo?` pregunta además que la lista tenga cuatro elementos.

::: solucion 7-1-05 con-selector-de-asfalto
:::

## Ejercicio 7-1-06 — Las ciudades más conectadas {#ejercicio-7-1-06}

**Ejemplos primero.** En el noroeste:

| Ciudad | `arad` | `oradea` | `rimnicu-vilcea` | `sibiu` | `timisoara` | `zerind` |
|---|---|---|---|---|---|---|
| Grado | 3 | 2 | 1 | 3 | 1 | 2 |

Ordenadas de mayor a menor grado, y en el orden de la tabla las de igual grado:
`(arad sibiu oradea zerind rimnicu-vilcea timisoara)`. En el mapa entero, las de grado 4 son
`bucharest` y `sibiu`, y las de grado 1, `eforie`, `giurgiu` y `neamt`. La tierra del noroeste es
50 + 10 + 15 + 30 = 105: las cuatro carreteras punteadas del dibujo de la sección.

**`grado`.** El largo de la lista de tramos. Una ciudad que no está tiene grado 0.

**`ciudades-por-grado`.** `sort` recibe la lista de ciudades y un comparador que dice cuándo una va
antes que otra: cuando su grado es mayor. Como `sort` es estable, las de igual grado conservan el
orden que tenían, que es el de la tabla.

**Una versión intermedia que falla.** `(sort (ciudades mapa) >)` compara las ciudades mismas, y
`>` no recibe símbolos: es un error. El comparador tiene que comparar los grados, y por eso es una
`lambda` que llama a `grado` con cada una.

**`km-de-tierra-del-mapa`.** La suma de `tierra-total-desde` sobre todas las ciudades cuenta cada
carretera dos veces, una en cada fila: la mitad es la tierra del mapa. En el noroeste, la suma de las
filas da 210.

::: solucion 7-1-06
:::

**Ambigüedades.** La mitad solo es correcta si el mapa es simétrico: en un mapa con un tramo sin
vuelta, la suma puede ser impar y la mitad, un racional como `35/2`. El enunciado supone un mapa
bien formado, como los del ejercicio 7-1-02.

**Otras soluciones.** Sin `sort`: para cada grado, desde el mayor hasta 0, las ciudades que lo
tienen, con `filtrar`, que conserva el orden de la tabla. Calcula el grado de cada ciudad una vez
por cada grado posible. La tierra, contando cada carretera una sola vez: un tramo de `c` a `d` cuenta
solo si `d` viene después de `c` en la tabla, como en el ejercicio 7-1-03; así no hace falta
suponer que el mapa es simétrico.

::: solucion 7-1-06 por-grados-descendentes
:::

**Referencias.** El ejercicio 4-7-11 calcula los grados de un grafo sin datos para colorearlo.
