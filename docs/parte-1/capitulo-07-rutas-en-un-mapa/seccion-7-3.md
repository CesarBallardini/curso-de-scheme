---
prev:
  text: "7.2 Recorridos"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-2
next:
  text: "7.4 Una búsqueda, dos agendas"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-4
---

# 7.3 Todos los caminos

La pregunta del proyecto es cuál es la ruta más corta entre dos ciudades que no recorre más de un
máximo de kilómetros de tierra. Con lo que ya está hecho hay una manera de responderla que no
necesita ninguna idea nueva: armar la lista de todas las maneras de ir de una ciudad a la otra,
tachar las que llevan demasiada tierra y, de las que quedan, elegir la más corta. La sección 7.2
ya sabe medir un recorrido y sumar su tierra, así que solo falta la lista.

«Todas las maneras de ir» necesita un límite. `(arad sibiu arad sibiu rimnicu-vilcea)` es un
recorrido del mapa, y se le pueden agregar idas y vueltas sin fin: los recorridos entre dos
ciudades son infinitos. Pero un recorrido que repite una ciudad nunca es el más corto, ni el de
menos tierra: lo que hace entre las dos visitas se puede saltear. Alcanza con los que no repiten
ninguna. Desde aquí, un **camino** es un recorrido sin ciclos, y esos sí se pueden listar: un
camino no puede tener más ciudades que el mapa.

::: actividad Antes de empezar
Con el noroeste del mapa a la vista, y sin escribir código:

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

1. Escribir todos los caminos de `arad` a `rimnicu-vilcea`. ¿Cómo se sabe que no falta ninguno?
2. Calcular la longitud y la tierra de cada uno.
3. Si el vehículo no puede recorrer más de 60 km de tierra, ¿cuál es la ruta? ¿Y si puede
   recorrer 80?
4. ¿Cuántos caminos hay de `arad` a `timisoara`? ¿Y de `arad` a `arad`?

La pregunta 1 la responde el ejemplo de esta sección, y la 2 y la 3, el ejercicio 7-3-01.
:::

## Caminos sin ciclos

El ejercicio 4-7-01 ya buscó todos los caminos entre dos nodos de un grafo. La idea es la misma, y
solo cambia de dónde salen los vecinos: aquí, de `vecinas`, la función de la sección 7.1 que lee la
fila de una ciudad. Se parte del origen y se avanza de vecina en vecina, llevando la lista de las
ciudades por las que ya se pasó. Cuando la ciudad a la que se llega ya está en esa lista, por ahí
no hay nada. Cuando es el destino, la lista es un camino. Si no, se prueba con cada una de sus
vecinas y se juntan los caminos que encuentra cada una.

::: ejemplo 7-3-caminos todos los caminos sin ciclos entre dos ciudades, con el recorrido como argumento
<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

- **Qué calcula.** `(caminos-sin-ciclos origen destino mapa)` da la lista de todos los caminos del
  mapa que empiezan en `origen` y terminan en `destino`. Cada camino es una lista de ciudades, así
  que el resultado es una lista de listas. En el noroeste, de `arad` a `rimnicu-vilcea` hay dos: el
  directo por `sibiu` y el que da la vuelta por `zerind` y `oradea`.
- **Lo que trae el bloque.** Los dos mapas y, de la sección 7.1, solo lo que hace falta para
  llegar a `vecinas`. La búsqueda no mira los kilómetros ni la tierra: le alcanza con saber qué
  ciudades están unidas.
- **`caminos-con-recorrido`** hace el trabajo. Recibe la ciudad a la que se acaba de llegar, el
  destino, el mapa y el **recorrido**: las ciudades por las que ya se pasó, sin la actual. Su
  `cond` tiene los tres casos del párrafo anterior, y el orden importa:
  1. `(memq ciudad recorrido)`: la ciudad ya está en el recorrido. Seguir cerraría un ciclo, y
     la respuesta es la lista vacía: ningún camino;
  2. `(eq? ciudad destino)`: se llegó. El resultado es una lista con un solo camino, el recorrido
     con la ciudad agregada;
  3. si no, la ciudad se agrega al recorrido y se sigue por todas sus vecinas.
- **El recorrido va al revés.** Este argumento no es todavía un recorrido como los de la sección
  7.2: empieza vacío y lleva las ciudades en el orden contrario. Agregar una ciudad adelante de
  una lista es un `cons`; agregarla al final obliga a copiar la lista entera. Por eso el recorrido
  lleva adelante la última ciudad visitada: después de pasar por `arad` y `sibiu` es
  `(sibiu arad)`. Solo al llegar al destino se lo da vuelta, una vez, con `reverse`. Es el
  acumulador de la sección 3.7.
- **`caminos-desde-lista`** recibe una lista de ciudades, las vecinas, y junta con `append` los
  caminos que salen por cada una. Las dos funciones se llaman una a la otra, como las de un árbol
  n-ario y su bosque en la sección 4.4: una resuelve una ciudad, y la otra, una lista de ciudades.
- **`caminos-sin-ciclos`** empieza la búsqueda: el origen, con el recorrido vacío.
- **El orden del resultado.** Las vecinas se prueban en el orden de la fila del mapa, que es
  alfabético, y todos los caminos que siguen por la primera vecina quedan antes que los de la
  segunda. Es el orden de la búsqueda en profundidad de la sección 4.7. Desde `arad` las vecinas
  son `(sibiu timisoara zerind)`, y por eso el camino por `sibiu` sale antes que el que va por
  `zerind`.
- **Los bordes.** De `arad` a `arad` hay un camino, `(arad)`: la ciudad es el destino antes de
  mirar ninguna vecina. Hacia `bucharest`, que no está en el noroeste, no hay ninguno, y el
  resultado es la lista vacía, no un error.
- **El mapa entero.** De `arad` a `bucharest` hay diez caminos. El primero que aparece es el que
  va por `sibiu` y `fagaras`, porque `fagaras` está antes que `oradea` y `rimnicu-vilcea` en la
  fila de `sibiu`. No es el más corto: el orden en que la búsqueda encuentra los caminos no dice
  nada de su longitud. El más largo tiene once ciudades.

Para probar una variante: pedir los caminos de `zerind` a `sibiu` y predecir antes cuál sale
primero; pedir los de `arad` a `bucharest` enteros, sin `length`, y buscar en la lista el más corto
en cantidad de tramos; cambiar el orden de las dos primeras cláusulas del `cond` y ver que el
resultado no cambia, y pensar por qué (una ciudad que ya está en el recorrido nunca es el destino:
al llegar al destino no se sigue).

## El árbol de caminos parciales

Cada llamada a `caminos-con-recorrido` que no se corta agrega una ciudad a un camino que todavía no
llegó: un **camino parcial**. Los caminos parciales forman un árbol. La raíz es el camino que solo
tiene el origen, y los hijos de cada uno son sus **extensiones**, el mismo camino con una vecina
más, siempre que la vecina no esté ya en él. Este es el árbol de la búsqueda de `arad` a
`rimnicu-vilcea` en el noroeste, con los caminos parciales numerados en el orden en que la
búsqueda los arma:

```dot
digraph {
  node [shape=box, style=rounded, fontsize=11, margin="0.08,0.04", width=0, height=0]
  edge [arrowsize=0.6]
  ordering=out
  n1 [label="1: arad"]
  n2 [label="2: arad sibiu"]
  n3 [label="3: arad sibiu oradea"]
  n4 [label="4: arad sibiu oradea zerind", style="rounded,dashed"]
  n5 [label="5: arad sibiu rimnicu-vilcea", color="#e8590c", penwidth=2.5]
  n6 [label="6: arad timisoara", style="rounded,dashed"]
  n7 [label="7: arad zerind"]
  n8 [label="8: arad zerind oradea"]
  n9 [label="9: arad zerind oradea sibiu"]
  n10 [label="10: arad zerind oradea sibiu rimnicu-vilcea", color="#e8590c", penwidth=2.5]
  n1 -> n2
  n1 -> n6
  n1 -> n7
  n2 -> n3
  n2 -> n5
  n3 -> n4
  n7 -> n8
  n8 -> n9
  n9 -> n10
}
```

Las dos hojas de borde grueso llegan al destino: son los dos caminos del resultado, en ese orden.
Las dos de borde punteado son callejones sin salida: todas las vecinas de su última ciudad ya
están en el camino. Las extensiones que repiten una ciudad no se dibujan, pero la búsqueda las
intenta, y son las llamadas que responden `'()` por la primera cláusula. La tabla sigue las
primeras llamadas, hasta el primer camino:

| Llamada | `ciudad` | `recorrido` | Qué pasa |
|---|---|---|---|
| 1 | `arad` | `()` | sigue por `(sibiu timisoara zerind)` |
| 2 | `sibiu` | `(arad)` | sigue por `(arad oradea rimnicu-vilcea)` |
| — | `arad` | `(sibiu arad)` | ya está en el recorrido: `()` |
| 3 | `oradea` | `(sibiu arad)` | sigue por `(sibiu zerind)` |
| — | `sibiu` | `(oradea sibiu arad)` | ya está: `()` |
| 4 | `zerind` | `(oradea sibiu arad)` | sigue por `(arad oradea)`, y las dos ya están: `()` |
| 5 | `rimnicu-vilcea` | `(sibiu arad)` | es el destino: `((arad sibiu rimnicu-vilcea))` |

Después de la llamada 5, `sibiu` no tiene más vecinas, y la búsqueda vuelve a `arad` para seguir por
`timisoara`. Ese volver atrás no lo hace ninguna instrucción: el recorrido es un argumento, y cada
llamada tiene el suyo. Cuando la llamada 4 termina, la 3 conserva su `(sibiu arad)` intacto, sin
`oradea` ni `zerind`. Con una lista de visitados que se modificara habría que deshacer cada paso;
con valores que no cambian, no hay nada que deshacer.

## Generar, filtrar y elegir

Con todos los caminos en una lista, la pregunta del proyecto se responde en tres pasos, y cada uno
es una herramienta que ya existe:

1. **generar** los candidatos: `caminos-sin-ciclos`;
2. **filtrar** los que cumplen la condición: `filtrar`, de la sección 5.4, con un predicado que
   compara la `tierra-del-recorrido` con el tope;
3. **elegir** el mejor de los que quedan: un plegado de la sección 5.6, que recorre la lista
   llevando el más corto que vio hasta ahora, según su `longitud-del-recorrido`.

Estos son los diez caminos de `arad` a `bucharest`, en el orden en que los da la búsqueda, con lo
que miden:

| Camino | km | tierra |
|---|---|---|
| `(arad sibiu fagaras bucharest)` | 450 | 75 |
| `(arad sibiu rimnicu-vilcea craiova pitesti bucharest)` | 605 | 130 |
| `(arad sibiu rimnicu-vilcea pitesti bucharest)` | 418 | 100 |
| `(arad timisoara lugoj mehadia drobeta craiova pitesti bucharest)` | 733 | 25 |
| `(arad timisoara lugoj mehadia drobeta craiova pitesti rimnicu-vilcea sibiu fagaras bucharest)` | 1119 | 100 |
| `(arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea pitesti bucharest)` | 838 | 75 |
| `(arad timisoara lugoj mehadia drobeta craiova rimnicu-vilcea sibiu fagaras bucharest)` | 1030 | 110 |
| `(arad zerind oradea sibiu fagaras bucharest)` | 607 | 50 |
| `(arad zerind oradea sibiu rimnicu-vilcea craiova pitesti bucharest)` | 762 | 105 |
| `(arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest)` | 575 | 75 |

Con un tope de 75 km de tierra quedan cinco, los de 450, 733, 838, 607 y 575 km, y el más corto es
el primero, por `fagaras`. Con un tope de 100 entra el de 418 km, y gana. Con un tope de 20 no
queda ninguno: toda manera de llegar a `bucharest` pisa al menos 25 km de tierra, y la respuesta
tiene que decir que no hay ruta. Como en `tramo-entre`, de la sección 7.1, «no hay» se responde con
`#f`.

Esta manera de resolver un problema se llama **fuerza bruta**: generar todas las respuestas posibles
y quedarse con la mejor. Tiene dos virtudes. Se escribe sin ninguna idea nueva, porque cada paso es
una función conocida y ninguno sabe nada de los otros. Y su corrección se justifica en una línea: si
la lista tiene todos los caminos, la mejor ruta está en la lista, y el filtro y el plegado no la
pueden perder. Por eso, cuando la sección 7.5 escriba una búsqueda que trabaja menos, **Verificar**
comparará sus respuestas con las de esta.

## Cuántos caminos hay

El problema de la fuerza bruta es el primer paso. Para elegir entre todos los caminos hay que
armarlos todos, también el de 1119 km que nadie va a tomar, y la cantidad de caminos depende de los
ciclos del mapa. En el noroeste hay un ciclo, el de `arad`, `zerind`, `oradea` y `sibiu`, y entre
`arad` y `sibiu` hay dos caminos, uno por cada lado. Si entre dos ciudades hay que atravesar un
ciclo y después otro, las maneras se multiplican: dos lados del primero por dos del segundo, cuatro
caminos. Rumania tiene pocos ciclos, 23 carreteras para 20 ciudades, y de `arad` a `bucharest`
salen diez caminos. Diez caminos se generan en un instante.

Un mapa con más carreteras no es así. En una ciudad de calles en cuadrícula, la cantidad de caminos
sin ciclos de una esquina a la esquina opuesta crece de esta manera:

| Esquinas por lado | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| Caminos | 2 | 12 | 184 | 8512 | 1 262 816 | 575 780 564 |

Con 49 esquinas, menos que las ciudades de una provincia, hay más de quinientos millones de caminos,
y la fuerza bruta los arma a todos para quedarse con uno. Se dice que un método así **no escala**:
funciona con datos chicos y deja de funcionar cuando crecen, no porque esté mal sino porque el
trabajo crece mucho más rápido que los datos. La sección 3.10 contaba los pasos de un proceso; aquí
la cuenta es la cantidad de candidatos.

Las secciones que siguen buscan sin generar todo. La 7.4 lleva una **agenda** de caminos parciales
y se detiene en el primero que llega; la 7.5 ordena la agenda por longitud, de modo que el primero
que llega es el más corto. La fuerza bruta queda como lo que es en la práctica de quien programa:
la primera versión, la que se escribe para tener una respuesta en la que confiar.

## La tercera etapa

Las tres funciones de la etapa son los pasos 2 y 3, y la que los junta. El bloque trae las barreras
de la sección 7.1, `filtrar`, los dos plegados, `longitud-del-recorrido` y `tierra-del-recorrido`
del ejercicio 7-2-01 y `caminos-sin-ciclos` del ejemplo. **Verificar** las prueba sobre
`rumania-noroeste`, `rumania` y los dos mapas ocultos, con topes que no dejan ninguna ruta, que
obligan a dar un rodeo y que no descartan ninguna ruta, y con el origen igual al destino.

::: ejercicio 7-3-01 La ruta más corta por fuerza bruta
★ **(2)** Escribir tres funciones:

- `caminos-con-tope`, que recibe el origen, el destino, un tope de tierra y un mapa, y da los
  caminos de origen a destino cuya tierra no pasa el tope. Escribirla con `filtrar`. Un camino
  con tanta tierra como el tope entra;
- `mas-corto`, que recibe una lista no vacía de caminos y un mapa, y da el de menor longitud.
  Escribirla con un plegado. Si dos caminos empatan, gana el que está antes en la lista;
- `ruta-por-fuerza-bruta`, que recibe el origen, el destino, el tope y el mapa, y da el camino más
  corto entre los que no pasan el tope, o `#f` si no hay ninguno.

En el noroeste, `(caminos-con-tope 'arad 'rimnicu-vilcea 60 rumania-noroeste)` es
`((arad zerind oradea sibiu rimnicu-vilcea))`. En el mapa entero,
`(ruta-por-fuerza-bruta 'arad 'bucharest 75 rumania)` es `(arad sibiu fagaras bucharest)`, con un
tope de 100 es `(arad sibiu rimnicu-vilcea pitesti bucharest)` y con uno de 20 es `#f`. La ruta de
una ciudad a ella misma es el camino de una sola ciudad, con cualquier tope. El orden de los
caminos que da `caminos-con-tope` no se prueba.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-3-01](./soluciones-7-3.md#ejercicio-7-3-01)

## Lo que viene

La práctica cuenta caminos en mapas cada vez más grandes; arma predicados que dicen si un camino
pasa por una ciudad o la evita, y los combina; da las k rutas más cortas en lugar de una; y
resuelve el problema al revés, la ruta con menos tierra que no pasa de cierta longitud, con un
`mas-corto` que recibe la comparación como argumento.

La sección 7.4 deja de generar todos los caminos: lleva una agenda de caminos parciales, y según
dónde ponga los nuevos recorre el mapa en profundidad o en anchura, con una sola función.

Ejercicios de esta sección: [Práctica 7.3](./practica-7-3.md).

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python (MIT). Los
kilómetros de tierra son datos del curso. Fuente: AIMA-3-rumania.</small>
