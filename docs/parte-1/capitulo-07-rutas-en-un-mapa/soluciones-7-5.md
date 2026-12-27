---
search: false
---

# Soluciones de la sección 7.5

Soluciones de los ejercicios de la sección «[7.5 La ruta más corta con tope de
tierra](./seccion-7-5.md)» del [capítulo 7](./index.md): el ★ del texto y los de su
[práctica](./practica-7-5.md), en el orden de la práctica. Los mapas son los de Rumania de Russell
y Norvig (*AIMA*, cap. 3), con las distancias de aima-python (MIT); la tierra es un dato del curso.

## Ejercicio 7-5-01 — La ruta más corta con tope de tierra {#ejercicio-7-5-01}

**Ejemplos primero.** De `arad` a `rimnicu-vilcea` en el noroeste, y de `arad` a `bucharest` en el
mapa entero:

| Llamada | Valor |
|---|---|
| `(ruta-mas-corta 'arad 'rimnicu-vilcea 1000 rumania-noroeste)` | `(arad sibiu rimnicu-vilcea)` |
| `(ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste)` | `(arad zerind oradea sibiu rimnicu-vilcea)` |
| `(ruta-mas-corta 'arad 'rimnicu-vilcea 54 rumania-noroeste)` | `#f` |
| `(informe-de-ruta 'arad 'bucharest 1000 rumania)` | `((arad sibiu rimnicu-vilcea pitesti bucharest) 418 100)` |
| `(informe-de-ruta 'arad 'bucharest 60 rumania)` | `((arad zerind oradea sibiu fagaras bucharest) 607 50)` |
| `(informe-de-ruta 'arad 'arad 0 rumania)` | `((arad) 0 0)` |

Con tope 54 no hay ruta en el noroeste: a `rimnicu-vilcea` solo se llega desde `sibiu`, con 30 de
tierra, y a `sibiu` se llega con 50 o con 25.

**A. La combinación con el tope.** El ejemplo de la sección ya tiene la mitad: `por-longitud`
ordena. Falta descartar los caminos nuevos que pasan el tope, y eso es un `filtrar`. Como
`por-longitud`, es una fábrica: recibe el tope y el mapa, y devuelve la `lambda` de los caminos
nuevos y la agenda. Adentro, en lugar de repetir el `sort`, se usa la combinación que fabrica
`por-longitud`, con los nuevos ya filtrados.

El filtro va sobre los nuevos y no sobre toda la agenda: los caminos que ya estaban pasaron por el
mismo filtro cuando entraron. «No pasar el tope» es `<=`: un camino con tanta tierra como el tope
sirve. Es lo que eligió la sección 7.3 para `caminos-con-tope`, y Verificar lo prueba con el camino
`(oradea sibiu arad)`, que lleva justo 60.

**Una versión intermedia que falla.** Con la combinación lista, lo natural es pasársela a la
`busqueda` de la sección 7.4:

```scheme sin-ejecutar
(define (ruta-mas-corta origen destino tope mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-longitud-con-tope tope mapa)
            mapa))
```

Sin tope que limite, da las rutas correctas. Con tope 60 en el noroeste responde `#f`, y de `arad`
a `bucharest` con tope 60, la ruta de 733 km por el sur en lugar de la de 607. La sección cuenta
por qué, con la agenda paso a paso: el primer camino que llega a `sibiu` la marca como visitada, y
el que llega después con menos tierra se descarta. Esa respuesta no avisa que está mal; solo la
comparación con la fuerza bruta lo muestra.

**B. `busqueda-sin-ciclos`, a partir de `busqueda`.** Se parte de `busqueda-con-agenda`, la de la
solución del ejercicio 7-4-01, y se le sacan las visitadas:

1. la cláusula que descartaba un camino con el extremo visitado se va;
2. `(extensiones (car agenda) mapa visitadas)` pasa a ser
   `(extensiones-sin-ciclos (car agenda) mapa)`;
3. el argumento `visitadas` desaparece, de la definición y de la llamada recursiva.

Quedan tres cláusulas: la agenda vacía, el extremo que cumple el objetivo, y el caso general. La
función que pide el enunciado arma la primera llamada, con la agenda de un solo camino.

¿Termina? Con visitadas, cada paso visitaba una ciudad nueva o descartaba un camino, y las ciudades
se acababan. Sin ellas, la cuenta es otra: cada camino de la agenda es un camino sin ciclos que
empieza en el inicio, cada uno entra una sola vez, y de esos hay una cantidad finita. Cada paso
saca uno y mete otros más largos, que nunca son los mismos.

**C. `ruta-mas-corta`** es la versión intermedia con `busqueda-sin-ciclos` en lugar de `busqueda`.
El objetivo es una `lambda` que compara con el destino, y la combinación es la de la parte A.

**D. `informe-de-ruta`.** La primera idea pide la ruta tres veces:

```scheme sin-ejecutar
(define (informe-de-ruta origen destino tope mapa)
  (list (ruta-mas-corta origen destino tope mapa)
        (longitud-del-recorrido (ruta-mas-corta origen destino tope mapa) mapa)
        (tierra-del-recorrido (ruta-mas-corta origen destino tope mapa) mapa)))
```

Además de buscar tres veces, falla cuando no hay ruta: `longitud-del-recorrido` recibe `#f`, y
`pares-consecutivos` le pide el `cdr`. La solución busca una vez, con un `let`, y pregunta antes de
medir.

::: solucion 7-5-01
:::

**Ambigüedades del enunciado.** Dos rutas de la misma longitud, las dos dentro del tope: el
enunciado no dice cuál, y la búsqueda da la que sale primero de la agenda. Por eso Verificar
compara la longitud y no la ruta, salvo en los casos con una sola respuesta. De una ciudad a ella
misma, la ruta es esa ciudad, con 0 km y 0 de tierra, aun con tope 0; con un tope negativo, solo
esa. Una ciudad que no está en el mapa no tiene vecinas: la agenda se vacía y la respuesta es `#f`.

**Lo que Verificar no ve.** Las pruebas comparan las rutas con las de la fuerza bruta, que las
encuentra a todas; no ven si la búsqueda arma menos caminos que ella. Una `ruta-mas-corta` que
armara todos los caminos y eligiera, como la de la sección 7.3, pasaría todas las pruebas de la
parte C. La práctica 7-5-04 cuenta los caminos que arma cada una. Tampoco ven cuánto cuesta
ordenar: `sort` reordena toda la agenda en cada paso, aunque ya estaba ordenada salvo por los
nuevos.

**Otras soluciones.** Sin `sort`: como la agenda que llega a la combinación ya está ordenada, basta
con meter cada camino nuevo en su lugar. `insertado` recorre la agenda hasta el primer camino más
largo; con uno de la misma longitud sigue de largo, para que los viejos queden antes, como con el
`sort` estable.

::: solucion 7-5-01 insertando-en-orden
:::

Los ciclos, al sacar: las extensiones van hacia todas las vecinas, con `extensiones` y ninguna
visitada, y el camino que vuelve sobre sí mismo se descarta cuando sale de la agenda, como se
descartaban las visitadas en la sección 7.4. Las respuestas son las mismas, porque un camino con un
ciclo nunca se extiende. La agenda lleva caminos de más.

::: solucion 7-5-01 sin-ciclos-al-sacar
:::

**Referencias.** La pregunta es el ejercicio 33 de la Guía 2 de la cátedra, con el mapa de Rumania
en lugar de los datos de la guía. La búsqueda de costo uniforme está en el capítulo 3 de *AIMA*,
junto al mapa; el algoritmo de Dijkstra, que hace lo mismo guardando una distancia por ciudad, es
de 1959. La respuesta de la fuerza bruta, la que Verificar usa de referencia, es la del ejercicio
7-3-01.

## Ejercicio 7-5-02 — ¿Qué cambia con el tope? {#ejercicio-7-5-02}

Para predecir una ruta con tope conviene no buscar: listar las rutas de `arad` a `bucharest` de
más corta a más larga, con su tierra, y bajar por la lista hasta la primera que no pasa el tope. La
sección 7.3 dejó las diez, y las seis primeras alcanzan: 418 km con 100 de tierra, 450 con 75,
575 con 75, 605 con 130, 607 con 50 y 733 con 25. Las de 575 y 605 nunca son la respuesta: la de
450 es más corta y no lleva más tierra que la de 575, y la de 605 lleva más tierra que la de 418.

::: solucion 7-5-02
:::

La escalera de las primeras filas sale de esa lista: al bajar el tope, la ruta se alarga de a
saltos, en 100, 75, 50 y 25, y por debajo de 25 no hay ruta. Entre dos escalones la respuesta no
cambia. Las filas de `ruta-con-visitadas` son el contraejemplo de la sección, en el noroeste y en
el mapa entero: con un tope que limita, puede dar `#f` o una ruta peor, y sin tope da siempre la
correcta.

## Ejercicio 7-5-03 — La ruta más rápida {#ejercicio-7-5-03}

**Ejemplos primero.** De `arad` a `bucharest`, con tres costos:

| Costo de un tramo | Ruta | Costo de la ruta |
|---|---|---|
| `tramo-km` | `(arad sibiu rimnicu-vilcea pitesti bucharest)` | 418 km |
| `horas-del-tramo` | `(arad sibiu fagaras bucharest)` | `20/3` h, 6 h 40 min |
| `(lambda (t) 1)` | `(arad sibiu fagaras bucharest)` | 3 tramos |

**A. `costo-del-recorrido`** es `longitud-del-recorrido`, de la sección 7.2, con la parte que
cambia como argumento: en lugar de `tramo-km`, el costo que recibe. Es la abstracción de la sección
5.2. Con `tramo-km` da la longitud, con `tramo-tierra` da la tierra, y con `horas-del-tramo`, las
horas. Como la longitud, no depende del sentido: sirve para un camino parcial al revés.

**La combinación.** `por-longitud`, del ejemplo de la sección, con `costo-del-recorrido` en lugar
de `longitud-del-recorrido`. La solución la llama `por-costo`, y recibe el costo y el mapa.

**B. `ruta-de-menor-costo` devuelve una función.** Recibe solo el costo, y lo que devuelve es una
`lambda` del origen, el destino y el mapa, que llama a `busqueda` con `por-costo`.

**Una versión intermedia que falla.** Escribirla con cuatro argumentos:

```scheme sin-ejecutar
(define (ruta-de-menor-costo costo origen destino mapa)
  (busqueda origen
            (lambda (ciudad) (eq? ciudad destino))
            (por-costo costo mapa)
            mapa))
```

Calcula bien, pero no es lo que se pide: `(ruta-de-menor-costo tramo-km)` es un error, porque
faltan tres argumentos, y Verificar se detiene en la primera prueba, que pregunta si el resultado
es un procedimiento. La versión que devuelve una `lambda` permite nombrar la búsqueda una vez y
usarla con muchos pares de ciudades.

**C. `ruta-mas-rapida`** es la búsqueda que fabrica `ruta-de-menor-costo` con `horas-del-tramo`,
aplicada al origen, el destino y el mapa.

::: solucion 7-5-03
:::

**Qué encuentra.** De `arad` a `bucharest`, la ruta por `fagaras`: 450 km en 6 h 40 min, contra
418 km en unas 6 h 52 min. De `arad` a `craiova` la diferencia es mayor: la más corta mide 366 km,
por `sibiu` y `rimnicu-vilcea`, con 120 de tierra; la más rápida da la vuelta por el sur, 494 km
con 15 de tierra, y llega en unas 5 h 49 min, casi una hora antes.

**Por qué alcanza con `busqueda`.** Sin tope, la lista de visitadas no pierde nada con cualquier
costo que no sea negativo: el razonamiento de la sección no usaba nada propio de los kilómetros.
Vale también con costos cero, como la tierra de una carretera de asfalto: seguir un camino no lo
abarata. Con un tope de tierra, en cambio, haría falta `busqueda-sin-ciclos`, por la misma razón
que en la etapa.

**Ambigüedades del enunciado.** Con la tierra o con un costo de 1 por tramo hay muchos empates, y
el enunciado no dice cuál dar. Verificar compara el costo de la ruta con el menor costo de todos
los caminos, no la ruta.

**Lo que Verificar no ve.** Si `ruta-mas-rapida` usa `ruta-de-menor-costo` o repite la búsqueda,
ni si `por-costo` usa `sort`.

**Otras soluciones.** Mezclando: la agenda que llega ya está ordenada, así que se ordenan solo los
caminos nuevos, que son pocos, y se mezclan con ella, como en el ordenamiento por mezcla del
capítulo 5. `mezcla` toma de la agenda en los empates, para que los viejos queden antes.

::: solucion 7-5-03 mezclando
:::

**Referencias.** Las horas de un tramo son las del ejercicio 7-2-03, que ya observó que la ruta más
corta no es la más rápida. La comparación con otra medida es la de `comparador-por`, del ejercicio
7-3-05.

## Ejercicio 7-5-05 — Una ruta con paradas {#ejercicio-7-5-05}

**Ejemplos primero.**

| Paradas | Ruta | km |
|---|---|---|
| `(arad)` | `(arad)` | 0 |
| `(arad bucharest)` | `(arad sibiu rimnicu-vilcea pitesti bucharest)` | 418 |
| `(arad craiova bucharest)` | `(arad sibiu rimnicu-vilcea craiova pitesti bucharest)` | 605 |
| `(arad fagaras bucharest)` | `(arad sibiu fagaras bucharest)` | 450 |
| `(oradea sibiu oradea)` | `(oradea sibiu oradea)` | 302 |

**A. `ruta-sin-tope`** es la `busqueda` de la sección 7.4 con `por-longitud`: sin tope, la lista de
visitadas no pierde nada, y no hace falta `busqueda-sin-ciclos`.

**B. Los casos** salen de la forma de la lista de paradas, que no es vacía. Con una sola parada no
hay que ir a ningún lado: el recorrido es esa ciudad. Con dos o más, el recorrido es la ruta de la
primera a la segunda, seguida del recorrido desde la segunda hasta el final, que es una llamada
recursiva con el `cdr` de las paradas.

**Una versión intermedia que falla.** Unirlas con `(append primera resto)`. El recorrido del resto
empieza en la segunda parada, que es también la última ciudad de `primera`, y queda repetida: de
`arad` a `bucharest` por `craiova` sale `(arad sibiu rimnicu-vilcea craiova craiova pitesti
bucharest)`, que no es un recorrido del mapa, porque no hay carretera de `craiova` a `craiova`. Se
une con el `cdr` del resto.

**El `#f`.** Si la ruta a la segunda parada no existe, o el recorrido del resto es `#f`, la
respuesta es `#f`. El `and` pregunta por los dos antes de unir.

::: solucion 7-5-05
:::

**Ambigüedades del enunciado.** El resultado es un recorrido, no un camino: puede pasar dos veces
por la misma ciudad, como `(oradea sibiu oradea)`, que va y vuelve. Dos paradas iguales seguidas
dan una ruta de una ciudad, y no agregan nada. Cada tramo elige la más corta entre sus dos
paradas, y si hay empates, el enunciado no dice cuál: Verificar suma las longitudes.

**Por qué el tope no se reparte así.** Con un tope de tierra para todo el viaje, unir las rutas
más cortas de cada tramo no sirve, porque cada tramo elegiría sin ver a los otros. De `arad` a
`bucharest` pasando por `sibiu`, con 50 de tierra en total: la ruta más corta de `arad` a `sibiu`
dentro de 50 es la directa, que gasta los 50, y de `sibiu` a `bucharest` no queda nada. Pero yendo
a `sibiu` por `zerind` y `oradea` se gastan 25, y por `fagaras` alcanzan los otros 25: 607 km en
total. Un tramo más largo al principio deja tierra para después. Es el mismo error de la lista de
visitadas: elegir lo mejor hasta una ciudad sin mirar cuánto le queda al resto.

**Lo que Verificar no ve.** Si `ruta-sin-tope` usa `busqueda` o la fuerza bruta.

**Otras soluciones.** Con `ruta-mas-corta` de la etapa y un tope que no limita. Un número enorme
funciona, pero es un número mágico; mejor es la tierra de todo el mapa, que ninguna ruta sin ciclos
puede superar. `tierra-del-mapa` la suma con dos plegados, uno por las filas y otro por los tramos
de cada fila. Cuenta cada carretera dos veces, una por fila, y no importa: el tope solo tiene que
ser grande.

::: solucion 7-5-05 con-tope-enorme
:::

**Referencias.** Unir el resto con su `cdr` es lo mismo que hacía `caminos-con-recorrido` de la
sección 7.3 al no repetir la ciudad del medio.

## Ejercicio 7-5-04 — Cuánto trabajo ahorra la agenda {#ejercicio-7-5-04}

**Ejemplos primero.** Caminos parciales generados, de `arad` a `bucharest` en el mapa entero, y de
`arad` a `rimnicu-vilcea` en el noroeste:

| Búsqueda | `arad`–`bucharest`, tope 1000 | tope 60 | tope 24 | noroeste, tope 60 |
|---|---|---|---|---|
| fuerza bruta | 62 | 62 | 62 | 10 |
| `ruta-mas-corta` | 26 | 22 | 12 | 10 |
| con la poda | 25 | 21 | 12 | 9 |

La fuerza bruta arma siempre lo mismo, porque genera todos los caminos y solo después mira el
tope. La búsqueda arma menos cuanto más bajo es el tope: descarta antes. En el noroeste no hay
diferencia con la fuerza bruta, porque el mapa es tan chico que la búsqueda termina armando casi
todo.

**A. Contar los nodos del árbol.** No hace falta cambiar `ruta-por-fuerza-bruta`: el número sale
de otra recursión con la misma forma que `caminos-con-recorrido`. Donde aquella devolvía `'()`,
esta devuelve 0; donde devolvía un camino, 1; y en el caso general, 1 por el camino que se armó
más la suma de lo que arman las vecinas, con `parciales-desde-lista` en lugar de
`caminos-desde-lista` y `+` en lugar de `append`. `fuerza-bruta-contada` junta la ruta y la
cuenta en un par.

**B. Contar en la búsqueda.** `busqueda-sin-ciclos` con un argumento más, los generados, que empieza
en 1 por el camino inicial y crece en cada paso con la cantidad de extensiones. Como el resultado es
un par y no una ruta, conviene escribirla con el destino en lugar de un objetivo: es una búsqueda
para medir, no para reusar. Las extensiones se guardan con un `let`, porque se usan dos veces: para
la agenda y para contarlas.

**Una versión intermedia que falla.** Contar después del filtro del tope, con
`(length (combinacion nuevos (cdr agenda)))` menos la agenda vieja, o contando los caminos que
salen de la agenda. Da otros números: el enunciado cuenta los caminos que se arman, y un camino
que pasa el tope se armó antes de descartarlo. Con tope 24, de `arad` a `bucharest`, la búsqueda
arma 12 y saca 8; sin tope, arma 26 y saca 18.

**C. La poda.** Hace falta recordar, de cada camino que se extendió, a qué ciudad llegó y con
cuántos kilómetros y cuánta tierra: una **llegada**, la lista `(ciudad km tierra)`. La búsqueda
lleva la lista de llegadas como un argumento más. Al sacar un camino, `dominado?` pregunta con
`alguno?` si hay una llegada a la misma ciudad que no tenga más kilómetros ni más tierra; si la
hay, el camino se descarta. Si no, y no es el destino, se extiende y su llegada se agrega a la
lista.

¿Por qué no se pierde ninguna ruta? Si un camino llega a una ciudad con más kilómetros y más tierra
que otro, cualquier manera de seguirlo se puede copiar siguiendo el otro, con menos kilómetros y
menos tierra; y si la copia repite una ciudad, sacar la vuelta la acorta todavía más. La mejor ruta
nunca necesita al camino dominado. Es lo que la lista de visitadas hacía de más: descartaba un
camino que llegaba con más kilómetros aunque tuviera **menos** tierra. La poda descarta solo cuando
el otro es mejor en las dos cosas.

::: solucion 7-5-04
:::

**Lo que Verificar no ve.** Si `fuerza-bruta-contada` arma los caminos de verdad o solo los cuenta:
las pruebas comparan el número.

**Cuánto ahorra.** De `timisoara` a `neamt`, la fuerza bruta arma 180 caminos, la búsqueda 136 y
la poda 52: esa búsqueda cruza todo el mapa, y muchos caminos llegan a las mismas ciudades por
rutas peores. En un mapa con más carreteras la diferencia crece mucho, como mostró la cuadrícula de
la sección 7.3. Cada camino que sale de la agenda cuesta una recorrida de la lista de llegadas, así
que la poda no es gratis; con mapas grandes, las llegadas se guardan en una tabla por ciudad, para
no recorrerlas todas.

**Otras soluciones.** En una sola pasada: la recursión de `caminos-sin-ciclos` devuelve el par
`(caminos . generados)`, y la fuerza bruta filtra y elige sobre esos caminos. Arma los caminos una
sola vez, a cambio de juntar dos resultados en cada paso.

::: solucion 7-5-04 en-una-sola-pasada
:::

**Referencias.** Contar los pasos de un proceso es la idea de la sección 3.10, y los caminos
sacados de la agenda se contaron en el ejercicio 7-4-05. Descartar las etiquetas dominadas es la
técnica de los problemas de camino más corto con recursos, de los que el tope de tierra es el caso
más sencillo.
