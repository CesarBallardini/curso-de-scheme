---
prev:
  text: "7.3 Todos los caminos"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-3
next:
  text: "7.5 La ruta más corta con tope de tierra"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-5
---

# 7.4 Una búsqueda, dos agendas

La fuerza bruta de la sección 7.3 arma todos los caminos entre dos ciudades y después elige. Para
saber solamente cómo se llega de una ciudad a otra es demasiado: alcanza con un camino, y conviene
dejar de buscar en cuanto aparece. Esta sección escribe esa búsqueda. Por ahora no mira los
kilómetros ni la tierra: responde con una ruta, la primera que encuentra. Cuál encuentra primero
depende de una sola decisión, y al final de la sección esa decisión es un argumento.

La sección 4.7 ya recorrió grafos de dos maneras, en profundidad y en anchura, y el ejercicio
4-7-07 mostró que las dos funciones se diferencian en una línea. Allí quedó una promesa: escribir
una sola búsqueda que reciba esa línea. Hacía falta el capítulo 5, porque lo que se recibe es una
función.

::: actividad Antes de empezar
Con el noroeste del mapa a la vista, un papel y sin escribir código, buscar una ruta de `arad` a
`zerind` siguiendo estas reglas al pie de la letra:

```dot
graph {
  layout=neato
  inputscale=33
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  edge [fontsize=11]
  "arad" [pos="91,492!"]
  "zerind" [pos="108,531!"]
  "oradea" [pos="131,571!"]
  "sibiu" [pos="207,457!"]
  "timisoara" [pos="94,410!"]
  "rimnicu-vilcea" [pos="233,410!"]
  "arad" -- "zerind" [label="75 / 0"]
  "arad" -- "sibiu" [label="140 / 50", style=dashed]
  "arad" -- "timisoara" [label="118 / 0"]
  "oradea" -- "zerind" [label="71 / 15", style=dashed]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed]
}
```

1. Anotar en el papel una lista de pendientes con un solo camino, el que tiene nada más que
   `arad`.
2. Tachar el primer camino de la lista. Si termina en `zerind`, es la respuesta.
3. Si no, escribir **al principio** de la lista ese camino seguido de cada vecina de su última
   ciudad, en orden alfabético, salteando las ciudades en las que ya terminó un camino tachado.
   Volver al paso 2.

Después, empezar de nuevo cambiando una palabra de la regla 3: escribir los caminos nuevos **al
final** de la lista. ¿Qué ruta sale cada vez? ¿Cuántos caminos se tachan?
:::

## La agenda

La lista del papel se llama **agenda**: los caminos parciales que falta explorar. La búsqueda de la
sección 7.3 no la necesitaba, porque dejaba los pendientes en las llamadas que esperaban a que
volviera `caminos-con-recorrido`. Aquí los pendientes son un dato, una lista como cualquier otra, y
por eso se puede decidir en qué orden atenderlos.

Cada paso de la búsqueda hace lo mismo:

1. saca el primer camino de la agenda;
2. si la ciudad a la que llegó ese camino ya se visitó, lo descarta;
3. si esa ciudad es el destino, el camino es la respuesta;
4. si no, anota la ciudad como visitada y mete en la agenda las **extensiones** del camino: el
   mismo camino con una vecina más, una por cada vecina no visitada.

Si la agenda se vacía, no hay ruta. Las ciudades visitadas son otra lista, que la búsqueda recibe
como argumento y pasa agrandada a la llamada siguiente, igual que en el recorrido en profundidad de
la sección 4.7: nada se modifica.

Hay una diferencia con la sección 7.3. Allí cada camino llevaba la cuenta de sus propias ciudades,
y dos caminos distintos podían pasar por la misma: así salían todos. Aquí la lista de visitadas es
una sola para toda la búsqueda, y cada ciudad se visita una vez. Para encontrar una ruta alcanza:
si a `sibiu` ya se llegó por un camino, llegar otra vez por otro no descubre ninguna ciudad nueva.
Y el trabajo queda acotado por el tamaño del mapa, no por la cantidad de caminos.

::: ejemplo 7-4-dos-busquedas la profundidad y la anchura sobre una agenda de caminos parciales
<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

- **Qué calcula.** `(ruta-en-profundidad origen destino mapa)` y
  `(ruta-en-anchura origen destino mapa)` dan una ruta de `origen` a `destino`, o `#f` si no hay
  ninguna. Las dos son correctas y no dan lo mismo: de `arad` a `zerind`, la primera responde
  `(arad sibiu oradea zerind)`, y la segunda, `(arad zerind)`.
- **Lo que trae el bloque.** Los dos mapas, lo que hace falta de la sección 7.1 para llegar a
  `vecinas`, y `filtrar`, de la sección 5.4. Como en la 7.3, la búsqueda solo pregunta qué ciudades
  están unidas.
- **Un camino parcial va al revés**, como el recorrido de la sección 7.3: la última ciudad está
  adelante, y agregar una vecina es un `cons`. `(sibiu arad)` salió de `arad` y llegó a `sibiu`.
  `extremo` da la ciudad a la que llegó, que es el `car`. Tiene nombre propio para que el resto
  del código diga «el extremo del primer camino de la agenda» y no `(car (car agenda))`.
- **`extensiones`** recibe un camino parcial, el mapa y las visitadas. Toma las vecinas del
  extremo, se queda con las que no están visitadas, con `filtrar`, y con `map` le agrega cada una
  al camino. Su resultado es una lista de caminos parciales, en el orden de la fila del mapa. Desde
  `(sibiu arad)`, con `arad` visitada, da `((oradea sibiu arad) (rimnicu-vilcea sibiu arad))`: la
  vuelta a `arad` no está. Cuando todas las vecinas están visitadas, da la lista vacía.
- **`profundidad-con-agenda`** es el paso de la búsqueda, y su `cond` tiene una cláusula por cada
  caso de la lista de arriba, en el mismo orden: la agenda vacía, el extremo ya visitado, el
  extremo que es el destino, y el caso general. En el caso general se llama a sí misma con dos
  cosas cambiadas: la agenda nueva, y las visitadas con el extremo agregado; el destino y el mapa
  pasan igual. Es recursión de cola, la de la sección 3.7: la agenda y las visitadas son sus
  acumuladores.
- **La agenda nueva** es `(append (extensiones …) (cdr agenda))`: las extensiones adelante, y
  detrás lo que quedaba. El camino que se acaba de alargar es el próximo en salir. La agenda
  funciona como una **pila**.
- **`anchura-con-agenda`** es la misma función con los argumentos del `append` al revés:
  `(append (cdr agenda) (extensiones …))`. Las extensiones van al fondo y esperan a que salgan
  todos los caminos que ya estaban. La agenda funciona como una **cola**, la de la sección 4.7.
- **`reverse`** aparece una sola vez, al llegar: da vuelta el camino parcial y lo convierte en un
  recorrido, del origen al destino.
- **`ruta-en-profundidad`** y **`ruta-en-anchura`** empiezan la búsqueda: una agenda con un solo
  camino, `(list (list origen))`, y ninguna ciudad visitada.
- **Los bordes.** De `arad` a `arad`, el primer camino que sale ya llegó, y la respuesta es
  `(arad)`. Hacia `bucharest`, que no está en el noroeste, la búsqueda visita las seis ciudades,
  la agenda se vacía y la respuesta es `#f`.
- **Retomar la búsqueda.** La agenda y las visitadas son todo lo que la búsqueda recuerda. Por
  eso el ejemplo puede llamar a `profundidad-con-agenda` con la agenda del tercer paso y obtener
  la misma respuesta: no hay ningún otro estado escondido.

Para probar una variante: buscar de `timisoara` a `zerind` con las dos y contar los tramos de cada
respuesta; pedir `(extensiones '(oradea sibiu arad) rumania-noroeste '())`, sin visitadas, y ver
qué camino aparece de más; en la fila de `arad` de `rumania-noroeste`, mover el tramo a `zerind`
adelante del tramo a `sibiu`, predecir qué ruta da ahora cada búsqueda de `arad` a `oradea`, y
comprobarlo.

## La agenda, paso a paso

Esta es la agenda de cada búsqueda antes de cada paso, de `arad` a `zerind` en el noroeste. El
primer camino de cada celda es el que sale en ese paso:

| Paso | Agenda en profundidad | Agenda en anchura |
|---|---|---|
| 1 | `(arad)` | `(arad)` |
| 2 | `(sibiu arad)`<br>`(timisoara arad)`<br>`(zerind arad)` | `(sibiu arad)`<br>`(timisoara arad)`<br>`(zerind arad)` |
| 3 | `(oradea sibiu arad)`<br>`(rimnicu-vilcea sibiu arad)`<br>`(timisoara arad)`<br>`(zerind arad)` | `(timisoara arad)`<br>`(zerind arad)`<br>`(oradea sibiu arad)`<br>`(rimnicu-vilcea sibiu arad)` |
| 4 | `(zerind oradea sibiu arad)`<br>`(rimnicu-vilcea sibiu arad)`<br>`(timisoara arad)`<br>`(zerind arad)` | `(zerind arad)`<br>`(oradea sibiu arad)`<br>`(rimnicu-vilcea sibiu arad)` |

Los dos primeros pasos son iguales: sale `(arad)` y entran sus tres extensiones, y después sale
`(sibiu arad)`. La diferencia aparece al guardar las dos extensiones de `(sibiu arad)`. La
profundidad las pone adelante, y en el paso 3 sigue por `oradea`, alejándose de `arad`. La anchura
las pone atrás, y en el paso 3 atiende a `(timisoara arad)`, que esperaba desde antes. En el paso 4
las dos sacan un camino que termina en `zerind`, y no es el mismo. En la agenda de la profundidad,
`(zerind arad)` estuvo desde el paso 2, al fondo de la pila, y nunca le llegó el turno.

Sin un destino que detenga la búsqueda, cada una visita las seis ciudades en su orden. Los números
dicen en qué paso se visita cada ciudad, y las carreteras gruesas, por dónde llegó el camino que la
visitó. El primer dibujo es el de la profundidad, y el segundo, el de la anchura:

```dot
graph {
  layout=neato
  inputscale=33
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  "arad" [label="1: arad", pos="91,492!"]
  "zerind" [label="4: zerind", pos="108,531!"]
  "oradea" [label="3: oradea", pos="131,571!"]
  "sibiu" [label="2: sibiu", pos="207,457!"]
  "timisoara" [label="6: timisoara", pos="94,410!"]
  "rimnicu-vilcea" [label="5: rimnicu-vilcea", pos="233,410!"]
  "arad" -- "zerind"
  "arad" -- "sibiu" [color="#e8590c", penwidth=2.5]
  "arad" -- "timisoara" [color="#e8590c", penwidth=2.5]
  "oradea" -- "zerind" [color="#e8590c", penwidth=2.5]
  "oradea" -- "sibiu" [color="#e8590c", penwidth=2.5]
  "rimnicu-vilcea" -- "sibiu" [color="#e8590c", penwidth=2.5]
}
```

En profundidad: `arad`, `sibiu`, `oradea`, `zerind`, `rimnicu-vilcea`, `timisoara`. La búsqueda se
hunde por la primera vecina hasta que no puede seguir, y solo entonces vuelve a lo que dejó
pendiente.

```dot
graph {
  layout=neato
  inputscale=33
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  "arad" [label="1: arad", pos="91,492!"]
  "zerind" [label="4: zerind", pos="108,531!"]
  "oradea" [label="5: oradea", pos="131,571!"]
  "sibiu" [label="2: sibiu", pos="207,457!"]
  "timisoara" [label="3: timisoara", pos="94,410!"]
  "rimnicu-vilcea" [label="6: rimnicu-vilcea", pos="233,410!"]
  "arad" -- "zerind" [color="#e8590c", penwidth=2.5]
  "arad" -- "sibiu" [color="#e8590c", penwidth=2.5]
  "arad" -- "timisoara" [color="#e8590c", penwidth=2.5]
  "oradea" -- "zerind"
  "oradea" -- "sibiu" [color="#e8590c", penwidth=2.5]
  "rimnicu-vilcea" -- "sibiu" [color="#e8590c", penwidth=2.5]
}
```

En anchura: `arad`, `sibiu`, `timisoara`, `zerind`, `oradea`, `rimnicu-vilcea`. Primero las tres
ciudades que están a un tramo de `arad`, y después las dos que están a dos.

En los dos dibujos queda una carretera fina, una de las que cierran el ciclo. Por ella pasa un
camino que llega a una ciudad ya visitada. En la anchura es `(oradea zerind arad)`: entra a la
agenda cuando sale `(zerind arad)`, porque `oradea` todavía no se visitó, y sale en el último paso,
cuando `oradea` ya se visitó por `sibiu`. Ahí actúa la segunda cláusula del `cond`, que lo
descarta. En la profundidad le pasa lo mismo a `(zerind arad)`, que espera en el fondo de la pila
mientras a `zerind` se llega por `oradea`. Una ciudad puede estar varias veces en la agenda, como
extremo de caminos distintos, pero se visita una sola vez.

## Qué encuentra cada una

La anchura da siempre una ruta con **la menor cantidad de tramos**. La razón está en la cola: los
caminos salen en el orden en que entraron, los de un tramo entraron antes que los de dos, y estos
antes que los de tres. Cuando sale el primer camino que llega al destino, todos los caminos más
cortos en tramos ya salieron, y ninguno llegó.

La profundidad da la primera ruta que aparece siguiendo la primera vecina de cada ciudad. Puede
ser buena o muy mala, y depende del orden de las filas del mapa. En el mapa entero:

| De | A | En profundidad | En anchura |
|---|---|---|---|
| `arad` | `bucharest` | por `sibiu` y `fagaras`: 3 tramos, 450 km | la misma |
| `rimnicu-vilcea` | `bucharest` | por `craiova`, `drobeta`, `mehadia`, `lugoj`, `timisoara`, `arad`, `sibiu` y `fagaras`: 9 tramos, 1090 km | por `pitesti`: 2 tramos, 198 km |

Desde `rimnicu-vilcea`, la primera vecina es `craiova`, y la profundidad da la vuelta al mapa antes
de probar con `pitesti`, que estaba al lado.

Ninguna de las dos responde la pregunta del proyecto. De `arad` a `bucharest`, la ruta más corta
mide 418 km y tiene cuatro tramos; la anchura da la de tres, que mide 450. La anchura cuenta
tramos, no kilómetros, y ninguna mira la tierra. Para eso hace falta una agenda que no sea ni pila
ni cola, la de la sección 7.5.

Tampoco trabajan lo mismo. De `arad` a `bucharest`, la profundidad saca cuatro caminos de la agenda
y llega; la anchura saca diez, porque antes de mirar un camino de tres tramos atiende a todos los
de uno y de dos. Y la fuerza bruta de la sección 7.3 armaba los diez caminos completos, el de 1119
km incluido, para elegir uno.

## La línea que cambia, como argumento

Las dos funciones del ejemplo tienen el mismo `cond`, palabra por palabra, salvo una línea:

```scheme sin-ejecutar
(append (extensiones (car agenda) mapa visitadas) (cdr agenda))   ; en profundidad
(append (cdr agenda) (extensiones (car agenda) mapa visitadas))   ; en anchura
```

Es la situación de la sección 5.2: la misma estructura, con una parte que cambia. La receta es la
misma de entonces: la parte que cambia pasa a ser un argumento. Las dos líneas usan los mismos dos
datos, los caminos nuevos y la agenda que quedaba, y los juntan de distinta manera. Esa manera de
juntar es una función de dos argumentos, la **combinación**:

```scheme sin-ejecutar
(combinacion (extensiones (car agenda) mapa visitadas) (cdr agenda))
```

Con `(lambda (nuevos agenda) (append nuevos agenda))` como combinación, la búsqueda es la
profundidad. Con `(lambda (nuevos agenda) (append agenda nuevos))`, es la anchura. Y cualquier
otra función que reciba dos agendas y devuelva una es otra búsqueda, que no hace falta escribir: la
que ordena los caminos por kilómetros, la que prueba primero el que parece más cerca del destino.
La sección 5.9 lo había anunciado: el orden en que se prueban los candidatos es lo único que cambia
entre una búsqueda y otra.

Hay una segunda parte que conviene convertir en argumento. La pregunta
`(eq? (extremo (car agenda)) destino)` ata la búsqueda a un solo destino. Con un predicado en su
lugar, el **objetivo**, la misma búsqueda responde «una ciudad que tenga hospital» o «cualquiera de
estas tres» (cuál encuentra, la más cercana u otra, depende de la combinación), y buscar una ciudad
es el caso `(lambda (ciudad) (eq? ciudad 'bucharest))`, o `(igual-a 'bucharest)` con la fábrica de
la sección 5.3.

La función que queda se llama `busqueda`, y recibe cuatro cosas: la ciudad de partida, el
objetivo, la combinación y el mapa.

::: haskell
En Haskell, los tipos dicen qué es cada parte. Un camino es una lista de ciudades, la agenda es una
lista de caminos, y la combinación es una función de dos agendas en una agenda. El resultado es un
`Maybe`: `Just` con la ruta, o `Nothing`, lo que en Scheme se escribe con `#f`.

```haskell
type Ciudad      = String
type Mapa        = [(Ciudad, [(Ciudad, Int, Int)])]   -- destino, km, tierra
type Camino      = [Ciudad]                           -- al revés: el extremo adelante
type Combinacion = [Camino] -> [Camino] -> [Camino]

busqueda :: Ciudad -> (Ciudad -> Bool) -> Combinacion -> Mapa -> Maybe Camino
busqueda inicio objetivo combinacion mapa = paso [[inicio]] []
  where
    paso [] _ = Nothing
    paso (camino : resto) visitadas
      | extremo `elem` visitadas = paso resto visitadas
      | objetivo extremo         = Just (reverse camino)
      | otherwise                = paso (combinacion nuevos resto) (extremo : visitadas)
      where
        extremo = head camino
        nuevos  = [c : camino | c <- vecinas extremo, c `notElem` visitadas]
    vecinas c = maybe [] (map (\(destino, _, _) -> destino)) (lookup c mapa)

enProfundidad, enAnchura :: Combinacion
enProfundidad nuevos agenda = nuevos ++ agenda
enAnchura     nuevos agenda = agenda ++ nuevos
```

La ecuación de la agenda vacía y las tres guardas de la otra ecuación de `paso` son las cuatro
cláusulas del `cond`. La tabla de adyacencia es una
lista de pares, como en Scheme, y `lookup` hace de `valor-de`; con muchas ciudades se usaría
`Data.Map`. El tipo `Combinacion` documenta lo que en Scheme dice un comentario: quien escribe una
agenda nueva sabe qué recibe y qué tiene que devolver, y el compilador lo comprueba.
:::

## La cuarta etapa

La etapa escribe `busqueda` y sus dos combinaciones. Pide además `orden-de-visita`, que no se
detiene en ningún objetivo y da las ciudades en el orden en que se visitan: es la manera de ver
qué hace una combinación, y la que usan las tablas de la práctica. El bloque trae las barreras de
la sección 7.1, `filtrar`, y `extremo` y `extensiones` del ejemplo. **Verificar** prueba las
cuatro funciones sobre `rumania-noroeste`, `rumania` y los dos mapas ocultos; comprueba que la ruta
de la anchura tiene tantos tramos como el más corto de los caminos de la sección 7.3, y que en el
mapa entero ninguna ciudad se visita dos veces. También llama a `busqueda` con combinaciones que no
son ninguna de las dos pedidas, entre ellas la de la sección 7.5: tienen que funcionar sin cambiar una
letra de `busqueda`.

::: ejercicio 7-4-01 La búsqueda genérica
★ **(2)** Escribir cuatro funciones:

- `en-profundidad` y `en-anchura`, las dos combinaciones. Cada una recibe los caminos nuevos y la
  agenda que quedaba, y devuelve la agenda que sigue: la primera pone los nuevos adelante, y la
  segunda, atrás;
- `busqueda`, que recibe la ciudad de partida, el objetivo, una combinación y un mapa, y da la ruta
  desde la partida hasta la primera ciudad que cumple el objetivo, o `#f`. El objetivo es un
  predicado que recibe una ciudad. La agenda empieza con el camino que solo tiene la partida, y
  cada paso saca el primer camino: si su extremo ya está visitado, lo descarta; si su extremo
  cumple el objetivo, es la respuesta; si no, la agenda que sigue es la combinación de sus
  extensiones con el resto, y el extremo queda visitado;
- `orden-de-visita`, que recibe la ciudad de partida, una combinación y un mapa, y da las ciudades
  en el orden en que la búsqueda las visita cuando ninguna cumple el objetivo: todas las que se
  alcanzan desde la partida, cada una una sola vez.

En el noroeste, `(busqueda 'arad (lambda (ciudad) (eq? ciudad 'zerind)) en-profundidad
rumania-noroeste)` es `(arad sibiu oradea zerind)`, y con `en-anchura`, `(arad zerind)`.
`(orden-de-visita 'arad en-anchura rumania-noroeste)` es
`(arad sibiu timisoara zerind oradea rimnicu-vilcea)`. Las vecinas se prueban en el orden de la
fila del mapa, que es el que da `extensiones`.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso. Fuentes: P3-2a, P3-2b,
P3-2c.</small>
:::

[Solución del ejercicio 7-4-01](./soluciones-7-4.md#ejercicio-7-4-01)

## Lo que viene

La práctica predice qué ruta y qué orden de visita da cada combinación; lleva `busqueda`, sin
tocarla, a una red que no es un mapa, las páginas de un sitio que se enlazan; escribe la
combinación de la búsqueda **el mejor primero**, que ordena la agenda por lo que parece faltar; le
pone un límite a la profundidad y lo va subiendo; y resuelve problemas que se parten en otros, con
un grafo en el que algunos nodos piden todos sus hijos y otros, uno cualquiera.

La sección 7.5 escribe la combinación que falta: la agenda ordenada por los kilómetros recorridos.
Con ella, el primer camino que llega es el más corto. El tope de tierra obliga además a revisar
una decisión de esta sección, la de visitar cada ciudad una sola vez.

Ejercicios de esta sección: [Práctica 7.4](./practica-7-4.md).

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python (MIT). Los
kilómetros de tierra son datos del curso. Fuente: AIMA-3-rumania.</small>
