# Práctica de la sección 7.4

Ejercicios de la sección «[7.4 Una búsqueda, dos agendas](./seccion-7-4.md)» del
[capítulo 7](./index.md). El marcado con ★, «La búsqueda genérica», es la cuarta etapa del proyecto
y está en el texto de la sección. Los de esta página son variaciones y ampliaciones de la etapa,
ordenadas por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del tiempo de
la semana. Si sobra tiempo, **7-4-02** y **7-4-04** son los que más enseñan, unos cuarenta y cinco
minutos entre los dos: el primero afirma qué hace cada agenda, y el segundo escribe una agenda
nueva sin tocar `busqueda`, que es lo que hace la sección 7.5. Las soluciones, explicadas paso a
paso, están en la [página de soluciones](./soluciones-7-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un mapa es una tabla con una fila `(ciudad tramo …)` por
ciudad; cada tramo es `(destino km tierra)`, y se usan a través de las barreras del ejemplo
7-1-mapa. Un camino parcial es una lista de ciudades al revés, con su extremo adelante; una agenda
es una lista de caminos parciales, y una combinación recibe los caminos nuevos y la agenda que
quedaba, y devuelve la agenda que sigue. Cada bloque trae escrito lo que hace falta de las etapas
anteriores. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias
de aima-python (MIT); la tierra es un dato del curso.

## Dificultad (1)

::: predecir 7-4-02 ¿Qué ruta da cada búsqueda?
**(1)** Predecir el valor de cada expresión y, en la segunda tabla, decidir si cada frase es
verdadera o falsa. El contexto trae `busqueda`, `orden-de-visita`, `en-profundidad` y `en-anchura`,
del ejercicio 7-4-01, y tres mapas: `rumania-noroeste`, `rumania-centro` y `rumania`. El noroeste
es el de la sección, y el mapa entero está dibujado en la
[sección 7.1](./seccion-7-1.md#el-mapa-de-rumania). `rumania-centro` es este:

```dot
graph {
  layout=neato
  inputscale=40
  node [shape=box, style=rounded, fontsize=12, margin="0.05,0.02", width=0, height=0]
  edge [fontsize=11]
  "arad" [pos="91,492!"]
  "zerind" [pos="108,531!"]
  "oradea" [pos="131,571!"]
  "sibiu" [pos="207,457!"]
  "rimnicu-vilcea" [pos="233,410!"]
  "fagaras" [pos="305,449!"]
  "pitesti" [pos="320,368!"]
  "bucharest" [pos="400,327!"]
  "arad" -- "zerind" [label="75 / 0"]
  "arad" -- "sibiu" [label="140 / 50", style=dashed]
  "bucharest" -- "pitesti" [label="101 / 0"]
  "bucharest" -- "fagaras" [label="211 / 25", style=dashed]
  "fagaras" -- "sibiu" [label="99 / 0"]
  "oradea" -- "zerind" [label="71 / 15", style=dashed]
  "oradea" -- "sibiu" [label="151 / 10", style=dashed]
  "pitesti" -- "rimnicu-vilcea" [label="97 / 20", style=dashed]
  "rimnicu-vilcea" -- "sibiu" [label="80 / 30", style=dashed]
}
```

En cada mapa, las vecinas de una ciudad se prueban en orden alfabético. Escribir el valor como lo
escribe el intérprete. Conviene llevar la agenda en un papel, como en la actividad de la sección.
:::

[Solución del ejercicio 7-4-02](./soluciones-7-4.md#ejercicio-7-4-02)

## Dificultad (2)

::: ejercicio 7-4-03 Otra red: páginas y palabras
**(2)** El sitio de una biblioteca de barrio: páginas que se enlazan, y las palabras que tiene cada
una. `sitio` es una tabla con una fila `(pagina enlace …)` por página, y `textos`, otra con una
fila `(pagina palabra …)`. Los enlaces tienen dirección: `inicio` enlaza a `socios`, y `cuotas` no
enlaza a ninguna.

```dot
digraph {
  rankdir=LR
  node [shape=box, style=rounded, fontsize=11, margin="0.08,0.04", width=0, height=0]
  edge [arrowsize=0.6]
  inicio -> estantes
  inicio -> actividades
  inicio -> socios
  estantes -> novelas
  estantes -> ciencia
  estantes -> infantiles
  actividades -> taller
  actividades -> ajedrez
  actividades -> inicio
  socios -> cuotas
  socios -> inicio
  novelas -> estantes
  ciencia -> estantes
  ciencia -> novedades
  infantiles -> taller
  taller -> actividades
  ajedrez -> torneo
  torneo -> ajedrez
  torneo -> socios
  novedades -> ciencia
  novedades -> inicio
  archivo -> inventario
  inventario -> archivo
}
```

El bloque trae `busqueda`, `orden-de-visita` y las dos combinaciones del ejercicio 7-4-01, sin
cambiar una letra. Lo único distinto es la barrera: aquí `vecinas` da las páginas que enlaza una
página. Escribir tres funciones:

- `menciona?`, que recibe una página, una palabra y la tabla de textos, y da `#t` si la página
  tiene esa palabra, y `#f` si no la tiene o si la página no está en la tabla;
- `camino-a-la-palabra`, que recibe una palabra, la página de inicio, el sitio y los textos, y da
  los enlaces que hay que seguir para llegar con la menor cantidad de clics a una página que
  menciona la palabra: la lista de páginas, del inicio a esa página. Si ninguna página alcanzable
  la menciona, `#f`;
- `paginas-con`, que recibe lo mismo y da todas las páginas alcanzables que mencionan la palabra,
  en el orden en que las visita la búsqueda en anchura.

`(camino-a-la-palabra 'planetas 'inicio sitio textos)` es `(inicio estantes ciencia)`, y
`(paginas-con 'fechas 'inicio sitio textos)`, `(cuotas novedades torneo)`. La palabra `cajas` solo
está en `archivo` y en `inventario`, a las que no se llega desde `inicio`.

<small>Fuentes: P3-6a, P3-6b, P3-6c.</small>
:::

::: predecir 7-4-03 Otra red: páginas y palabras
El ejercicio 5-6-22 respondía la misma pregunta de otra manera: recorría el sitio una sola vez y
armaba un **índice**, una función que recibe una palabra y da sus páginas. Para cada situación,
elegir qué conviene: la búsqueda de este ejercicio o el índice.
:::

[Solución del ejercicio 7-4-03](./soluciones-7-4.md#ejercicio-7-4-03)

::: ejercicio 7-4-04 La mejor primero
**(2)** Quien busca una ruta a `bucharest` con un mapa en la mano no prueba las carreteras en orden
alfabético: prueba primero la que apunta hacia `bucharest`. La búsqueda **el mejor primero**, que
anunció la sección 5.9, hace eso: ordena la agenda por una **estimación** de lo que le falta a cada
camino. La estimación es aquí la distancia en línea recta desde el extremo del camino hasta
`bucharest`, que el bloque trae en la tabla `linea-recta-a-bucharest`, con una fila
`(ciudad . km)` por ciudad. Escribir tres funciones:

- `estimacion`, que recibe un camino parcial y una tabla de estimaciones, y da el número que la
  tabla le asigna al extremo del camino;
- `por-estimacion`, que recibe una tabla de estimaciones y **devuelve una combinación**. La
  combinación da la agenda con los caminos nuevos y los que quedaban, ordenada de menor a mayor
  estimación. Si dos caminos empatan, los nuevos van antes que los que quedaban, y dos de la misma
  lista conservan su orden. La agenda que recibe la combinación ya está ordenada;
- `ruta-mejor-primero`, que recibe el origen, el destino, la tabla de estimaciones hasta ese
  destino y el mapa, y da la ruta que encuentra `busqueda` con esa combinación, o `#f`.

`(estimacion '(sibiu arad) linea-recta-a-bucharest)` es `253`, y
`(ruta-mejor-primero 'arad 'bucharest linea-recta-a-bucharest rumania)`,
`(arad sibiu fagaras bucharest)`. El bloque trae `busqueda` y lo demás del ejercicio 7-4-01, y
`longitud-del-recorrido`, del 7-2-01, para medir las rutas.

<small>Mapa y distancias en línea recta: AIMA, cap. 3, figs. 3.1 y 3.16, y aima-python (MIT);
tierra, dato del curso.</small>
:::

::: predecir 7-4-04 La mejor primero
Predecir el valor de cada expresión. El contexto trae el mapa entero, la tabla y las tres funciones
del ejercicio. Las distancias en línea recta a `bucharest` que hacen falta: `arad` 366, `sibiu`
253, `timisoara` 329, `zerind` 374, `oradea` 380, `fagaras` 176, `rimnicu-vilcea` 193, `pitesti`
100, `lugoj` 244, `mehadia` 241, `drobeta` 242 y `craiova` 160.
:::

[Solución del ejercicio 7-4-04](./soluciones-7-4.md#ejercicio-7-4-04)

## Dificultad (3)

::: ejercicio 7-4-05 Profundidad con límite
**(3)** La profundidad gasta poca agenda y puede dar la vuelta al mapa; la anchura da la ruta con
menos tramos y carga con una agenda larga. Hay una manera de tener las dos virtudes: buscar en
profundidad sin seguir ningún camino de más de `n` tramos, y si no se llega, empezar de nuevo con
un tramo más. Se llama **profundización iterativa**.

Esta búsqueda no usa la lista de ciudades visitadas de `busqueda`: cada camino cuida solo de no
repetir sus propias ciudades, como en la sección 7.3. La solución muestra qué se rompe si se la
usa. Escribir cuatro funciones:

- `extensiones-sin-ciclos`, que recibe un camino parcial y un mapa, y da el camino seguido un
  tramo más hacia cada vecina de su extremo que no está en el propio camino;
- `exploracion-con-limite`, que recibe el origen, el destino, un límite y el mapa, y da un par: la
  ruta (o `#f`) y la cantidad de caminos que sacó de la agenda. La agenda empieza con el camino
  que solo tiene el origen, y cada paso saca el primero y lo cuenta: si su extremo es el destino,
  es la ruta; si ya tiene tantos tramos como el límite, lo descarta; si no, pone sus extensiones
  sin ciclos adelante de la agenda;
- `ruta-por-profundizacion`, que recibe el origen, el destino y el mapa, prueba con límite 0,
  después 1, después 2, y da la primera ruta que encuentra. Ningún camino tiene más tramos que las
  ciudades del mapa menos una: si con ese límite tampoco hay ruta, `#f`;
- `sacados-por-profundizacion`, que recibe lo mismo y da la lista de cuántos caminos sacó de la
  agenda cada uno de esos intentos, en orden.

`(exploracion-con-limite 'arad 'bucharest 3 rumania)` es `((arad sibiu fagaras bucharest) . 4)`, y
con límite 2, `(#f . 9)`. `(ruta-por-profundizacion 'rimnicu-vilcea 'bucharest rumania)` es
`(rimnicu-vilcea pitesti bucharest)`, y `(sacados-por-profundizacion 'arad 'bucharest rumania)`,
`(1 4 9 4)`.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-4-05](./soluciones-7-4.md#ejercicio-7-4-05)

::: ejercicio 7-4-06 Problemas que se parten: grafos Y/O
**(3)** No toda búsqueda es de un camino. Para tener una mesa se la puede comprar o se la puede
hacer; para hacerla hacen falta el tablero, las patas y armarla, las tres cosas. Un problema que
se parte en otros se dibuja con un **grafo Y/O**: de un nodo **Y** hay que resolver todos los
hijos, y de un nodo **O**, uno cualquiera.

```dot
digraph {
  node [shape=box, style=rounded, fontsize=11, margin="0.08,0.04", width=0, height=0]
  edge [arrowsize=0.6]
  mesa [label="mesa (o)"]
  comprada [label="mesa-comprada (y)"]
  hecha [label="mesa-hecha (y)"]
  tablero [label="tablero (o)"]
  patas [label="patas (o)"]
  torneadas [label="patas-torneadas (y)"]
  caballetes [label="caballetes (y)"]
  armado [label="armado (y)"]
  flete [label="flete (o)"]
  node [shape=plaintext]
  nueva [label="madera-nueva"]
  puerta [label="puerta-vieja"]
  prestada [label="camioneta-prestada"]
  mesa -> comprada
  mesa -> hecha
  comprada -> dinero
  comprada -> flete
  hecha -> tablero
  hecha -> patas
  hecha -> armado
  tablero -> nueva
  tablero -> puerta
  patas -> torneadas
  patas -> caballetes
  torneadas -> listones
  torneadas -> torno
  caballetes -> listones
  caballetes -> clavos
  armado -> tornillos
  armado -> taladro
  flete -> camioneta
  flete -> prestada
}
```

El grafo es una tabla con una fila `(problema tipo hijo …)` por cada problema que se parte; el tipo
es `y` u `o`. Un problema sin fila no se parte: está resuelto si figura en la lista de lo que ya se
tiene, y si no, no tiene solución. El grafo no tiene ciclos. El bloque trae el grafo `taller`, la
lista `a-mano`, la barrera del grafo (`conector`, `conector-tipo`, `conector-hijos`), `todos?` y
`alguno?`, de la sección 5.4, y el árbol n-ario de la sección 4.4 (`crea-nodo`, `nodo-valor`,
`nodo-hijos`). Escribir tres funciones:

- `resoluble?`, que recibe un problema, el grafo y la lista de los problemas ya resueltos, y dice
  si el problema se puede resolver. Un problema que está en la lista está resuelto, tenga o no
  fila. Escribirla con `todos?` y `alguno?`;
- `plan-de-solucion`, que recibe lo mismo y da el árbol de los problemas elegidos, o `#f` si no
  hay solución. Un problema ya resuelto es una hoja; un nodo Y tiene un hijo por cada hijo del
  grafo, en el mismo orden; un nodo O tiene un solo hijo, el plan del primero de sus hijos que es
  resoluble;
- `insumos-del-plan`, que recibe un plan y da sus hojas, de izquierda a derecha: lo que se usa de
  lo que había. Si algo se usa dos veces, aparece dos veces.

Con `a-mano`, que es `(puerta-vieja listones clavos tornillos taladro)`,
`(resoluble? 'mesa taller a-mano)` es `#t`, `(resoluble? 'mesa-comprada taller a-mano)` es `#f`, y
`(plan-de-solucion 'patas taller a-mano)` es `(patas (caballetes (listones) (clavos)))`.

<small>Fuentes: DP-ej-grafo-y-o.</small>
:::

[Solución del ejercicio 7-4-06](./soluciones-7-4.md#ejercicio-7-4-06)
