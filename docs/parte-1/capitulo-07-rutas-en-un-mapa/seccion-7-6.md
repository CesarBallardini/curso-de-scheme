---
prev:
  text: "7.5 La ruta más corta con tope de tierra"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/seccion-7-5
next:
  text: "Capítulo 8 — Una base de datos"
  link: /parte-1/capitulo-08-una-base-de-datos/
---

# 7.6 Un flujo de caminos ordenados por longitud

El proyecto respondió su pregunta de dos maneras. La sección 7.3 arma todos los caminos y después
elige uno: simple, pero arma todos aunque se pida uno solo. La sección 7.5 saca los caminos de una
agenda ordenada y se detiene en el primero que sirve: trabaja poco, pero la pregunta (el destino y el
tope) quedó incorporada a la búsqueda, y para otra pregunta, como «las tres rutas más cortas», hay
que escribir otra búsqueda.

Esta etapa junta las dos ventajas con los flujos del capítulo 6. La misma agenda ordenada de la
sección 7.5, en lugar de detenerse, **entrega** cada camino que saca, de a uno y en orden de
longitud, como un flujo. El flujo no sabe nada del destino ni del tope: genera. Quien lo usa elige,
con un filtro, y pide solo los que necesita. Es la separación de la criba de Eratóstenes de la
sección 6.3: un flujo que genera en orden y otro que elige.

::: info Ampliación optativa
Esta etapa es optativa: unos **25 minutos** de lectura, fuera de las horas de la semana, y sin
ejercicios ★. Supone, además de las etapas anteriores, las secciones
[6.2 Evaluación diferida](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2.md) y
[6.3 Flujos y listas infinitas](../capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3.md).
Su práctica también es optativa; si hay tiempo, el ejercicio **7-6-01**, unos cincuenta minutos,
es la línea principal de la etapa.
:::

::: actividad Antes de empezar
Con el noroeste del mapa a la vista (cada carretera dice sus kilómetros y, después de la barra,
cuántos son de tierra; las punteadas tienen tierra), y sin escribir código:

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

1. Escribir todos los caminos sin ciclos que salen de `arad`, sin importar dónde terminan, del más
   corto al más largo. `(arad)`, que no sale, cuenta: mide 0. ¿Cuántos son?
2. En esa lista, ¿cuál es el primero que termina en `rimnicu-vilcea`? ¿Y el primero que termina en
   `rimnicu-vilcea` con 60 km de tierra o menos?
3. Si se permitiera volver por una carretera ya usada, como en `(arad zerind arad)`, ¿la lista se
   terminaría alguna vez?
:::

## Generar en orden, elegir después

La búsqueda de la sección 7.5 hace, en cada paso, dos cosas. Saca de la agenda el camino más corto,
y le pregunta si llega al destino. Si llega, termina; si no, lo extiende y sigue. La primera parte es
la que pone los caminos en orden; la segunda es la pregunta.

Si se quita la pregunta, queda un procedimiento que saca caminos en orden de longitud y no se
detiene hasta vaciar la agenda. Con una lista común, habría que esperar a que la agenda se vacíe
para tener el resultado, y eso es la fuerza bruta otra vez. Con un **flujo**, cada camino se entrega
apenas sale, y el resto queda prometido: la agenda que sigue no se calcula hasta que alguien pida el
siguiente camino.

Hay una diferencia con los flujos de la sección 6.3. Aquellos eran infinitos: los naturales, los
primos, los turnos. Los caminos sin ciclos de un mapa son finitos, y cuando la agenda se vacía, el
flujo **se acaba**. Un flujo que se acaba termina como una lista común, en `'()`, el flujo vacío,
como en el ejercicio 6-3-27 de la práctica. Las funciones que recorren un flujo tienen que
preguntar, entonces, si llegaron al final.

## El flujo de caminos

::: ejemplo 7-6-flujo-de-caminos el flujo de los caminos que salen de una ciudad, en orden de longitud
<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

- **Qué calcula.** `caminos-por-longitud` recibe una ciudad y un mapa, y devuelve el flujo de todos
  los caminos sin ciclos que salen de la ciudad, del más corto al más largo. Desde `arad`, en el
  noroeste, son diez, de 0 a 377 km. Después, el bloque elige caminos de ese flujo con un filtro: la
  ruta de la sección 7.5 y las tres rutas más cortas de `arad` a `bucharest`.
- **Lo que trae el bloque.** Los dos mapas; las barreras, `tramo-entre`, los plegados, `filtrar`,
  la longitud y la tierra de un recorrido, de las secciones 7.1, 7.2 y del capítulo 5; `extremo`,
  `extensiones-sin-ciclos` y `por-longitud`, de las secciones 7.4 y 7.5, sin cambios; `ultimo`,
  del ejercicio 3-2-10; y `cabeza` y `cola`, del ejemplo 6-3-flujos.
- **`primeros`**, del ejemplo 6-3-flujos, cambia en dos cosas. La primera: si el flujo se acaba
  antes de dar `n` elementos, da los que hay, como el `primeros` de listas que usa el ejercicio
  7-3-04. La segunda: con el último elemento pedido, no fuerza la cola. El de la sección 6.3 armaba
  siempre un par de más, el de la posición `n`; con los números daba igual, pero aquí armar un par
  es sacar un camino de la agenda y ordenar la que sigue. El caso `(= n 1)` responde
  `(list (cabeza s))` y no pide nada más.
- **`caminos-de-la-agenda`** recibe una agenda ordenada y el mapa. Si la agenda está vacía, el flujo
  se acaba: `'()`. Si no, arma el par del flujo: adelante, el primer camino de la agenda, dado vuelta
  con `reverse` para que empiece en el origen, como los caminos de la sección 7.3; atrás, la
  **promesa** del flujo de la agenda que sigue. Esa agenda es la de la sección 7.5: las extensiones
  sin ciclos del primer camino, ordenadas por `por-longitud` junto con el resto. No hay objetivo ni
  tope: el flujo entrega todos los caminos.
- **`caminos-por-longitud`** empieza con la agenda de un solo camino, `(arad)`: es la misma agenda
  inicial de `busqueda`. Como la agenda queda dentro de un `delay`, llamar a `caminos-por-longitud`
  no busca nada: solo arma el primer par. Cada `cola` que se pide hace un paso de la búsqueda.
- **Las primeras llamadas.** La cabeza es `(arad)`, de 0 km. La cabeza de la cola es
  `(arad zerind)`, de 75: la vecina más cercana. `(primeros 5 …)` da los cinco más cortos. La lista
  de las longitudes de los diez muestra el orden: nunca baja. Y `(primeros 100 …)` da diez caminos,
  no cien: el flujo se acaba.
- **Elegir es filtrar.** `filtrar-flujo` es la del ejercicio 6-3-07: deja los elementos que cumplen
  un predicado, y promete el resto del filtro. El predicado pregunta lo que antes preguntaba la
  búsqueda: si el camino termina en `rimnicu-vilcea`, con `ultimo`, y si su tierra no pasa 60. La
  cabeza del flujo filtrado es la ruta de la sección 7.5, la de 377 km por `zerind` y `oradea`.
- **Varias rutas.** Con un predicado que solo pregunta por el destino, `(primeros 3 …)` da las tres
  rutas más cortas de `arad` a `bucharest` en el mapa entero, de 418, 450 y 575 km: la respuesta
  del ejercicio 7-3-04, sin armar todos los caminos.
- **Un filtro que no alcanza.** De `arad` a `oradea` no hay ninguna ruta con 10 km de tierra o
  menos. El `filtrar-flujo` de 6-3-07 supone que infinitos elementos cumplen el predicado, así que
  no pregunta por el final: recorre los diez caminos, llega a `'()` y le pide la cabeza. El
  resultado es un error. La práctica 7-6-01 escribe el filtro que sirve también con un flujo que se
  acaba.

Para probar una variante: pedir `(primeros 20 (caminos-por-longitud 'timisoara rumania-noroeste))`
y comparar el orden con el de `arad`; cambiar en el predicado el tope de 60 por 80 y predecir qué
ruta sale; pedir con `primeros` las cinco rutas más cortas de `arad` a `bucharest` y medirlas.

## El flujo, paso a paso

Esta es la agenda que tiene cada par del flujo de `arad` en el noroeste, con la longitud de cada
camino, y el camino que ese par entrega. Cada fila es una `cola` más:

| Par | Agenda (km) | Entrega |
|---|---|---|
| 1 | `(arad)` 0 | `(arad)` |
| 2 | `(zerind arad)` 75<br>`(timisoara arad)` 118<br>`(sibiu arad)` 140 | `(arad zerind)` |
| 3 | `(timisoara arad)` 118<br>`(sibiu arad)` 140<br>`(oradea zerind arad)` 146 | `(arad timisoara)` |
| 4 | `(sibiu arad)` 140<br>`(oradea zerind arad)` 146 | `(arad sibiu)` |
| 5 | `(oradea zerind arad)` 146<br>`(rimnicu-vilcea sibiu arad)` 220<br>`(oradea sibiu arad)` 291 | `(arad zerind oradea)` |
| 6 | `(rimnicu-vilcea sibiu arad)` 220<br>`(oradea sibiu arad)` 291<br>`(sibiu oradea zerind arad)` 297 | `(arad sibiu rimnicu-vilcea)` |
| 7 | `(oradea sibiu arad)` 291<br>`(sibiu oradea zerind arad)` 297 | `(arad sibiu oradea)` |
| 8 | `(sibiu oradea zerind arad)` 297<br>`(zerind oradea sibiu arad)` 362 | `(arad zerind oradea sibiu)` |
| 9 | `(zerind oradea sibiu arad)` 362<br>`(rimnicu-vilcea sibiu oradea zerind arad)` 377 | `(arad sibiu oradea zerind)` |
| 10 | `(rimnicu-vilcea sibiu oradea zerind arad)` 377 | `(arad zerind oradea sibiu rimnicu-vilcea)` |

Las cinco primeras filas son las de la primera tabla de la sección 7.5, la de la búsqueda sin tope,
sin su columna de visitadas: es la misma búsqueda. La diferencia está en lo que pasa con cada camino
que sale. La búsqueda le preguntaba si llegaba; el flujo lo entrega y sigue. En el par 6 sale
`(arad sibiu rimnicu-vilcea)`, la ruta más corta sin tope, y en el par 10, la de 377 km, la más
corta con un tope de 60. Después del par 10 la agenda queda vacía, porque
`(rimnicu-vilcea sibiu oradea zerind arad)` no tiene extensiones sin ciclos: la cola de ese par es
`'()`.

Lo que la tabla no muestra es **cuándo** se calcula cada fila: solo cuando se pide la cola del par
anterior. `(cabeza (caminos-por-longitud 'arad rumania-noroeste))` calcula la fila 1 y nada más.

## Elegir del flujo

Con el flujo de caminos, cada pregunta del proyecto se escribe como un filtro y una manera de
tomar elementos:

- **la ruta más corta con tope** es la cabeza del flujo de los caminos que terminan en el destino y
  no pasan el tope, o `#f` si ese flujo está vacío;
- **las k rutas más cortas** son los `primeros` k de ese mismo flujo;
- **todas las rutas, en orden**, son el flujo filtrado entero, que se va pidiendo a medida que hace
  falta.

El primero del flujo filtrado es la ruta más corta por la misma razón de la sección 7.5: el flujo
entrega los caminos en orden de longitud, todos, y el filtro conserva el orden. El primero que
cumple es el más corto de los que cumplen. Aquí ni siquiera hace falta el argumento sobre los
caminos que pasan el tope: el flujo genera todos, y el filtro descarta.

**Lo que cuesta.** El flujo calcula solo hasta donde se le pide. De `arad` a `bucharest` en el mapa
entero, la primera ruta, la de 418 km, es el par 18 del flujo: para darla, el flujo arma 26
caminos parciales, los mismos que la búsqueda de la sección 7.5, porque hasta ese momento hace
exactamente lo mismo. La segunda ruta es el par 19, y la tercera, el 33. Las diez rutas salen hasta
el par 143, de los 172 caminos que salen de `arad`. La fuerza bruta de la sección 7.3, en cambio,
arma 62 caminos parciales siempre, se pida una ruta o se pidan diez. Para pocas rutas, el flujo
trabaja menos; para todas, más, porque recorre también los caminos que no van a `bucharest`.

El filtro tampoco puede responder «no hay» antes de mirar todo el flujo. Si ninguna ruta cumple el
tope, el filtro recorre los 172 caminos hasta llegar al final, y solo ahí sabe que el flujo
filtrado está vacío. La práctica 7-6-01 muestra, en una de sus soluciones, cómo aplicar el tope al
generar, como en la sección 7.5, para que el flujo no siga caminos que ya lo pasaron.

::: haskell
En Haskell, las listas son perezosas: el resto de una lista no se calcula hasta que se usa, sin
`delay` ni `force`. El flujo de caminos es una lista común, y `take` y `filter` son los de siempre.
`sortOn` ordena por una medida y es estable. Con `vecinas`, `longitud` y `tierra` sobre el mapa:

```haskell
caminosPorLongitud :: Mapa -> Ciudad -> [Camino]
caminosPorLongitud mapa origen = desde [[origen]]
  where
    desde []               = []
    desde (camino : resto) =
      reverse camino : desde (sortOn (longitud mapa) (resto ++ nuevos))
      where nuevos = [c : camino | c <- vecinas mapa (head camino), c `notElem` camino]

rutasEnOrden :: Mapa -> Ciudad -> Ciudad -> Int -> [Camino]
rutasEnOrden mapa origen destino tope =
  filter (\r -> last r == destino && tierra mapa r <= tope)
         (caminosPorLongitud mapa origen)

-- take 3 (rutasEnOrden rumania "arad" "bucharest" 1000)    las tres más cortas
-- listToMaybe (rutasEnOrden rumania "arad" "bucharest" 60)  Just la ruta, o Nothing
```

En ML, que evalúa los argumentos antes de la llamada, como Scheme, el resto del flujo se escribe
como una función sin argumentos, `fn () => …`, que hace el papel de `delay`.
:::

## Un flujo que no se acaba

El flujo de caminos se acaba porque cada camino evita sus propios ciclos, y en un mapa finito hay
una cantidad finita de caminos sin ciclos. Si se permite volver a una ciudad ya visitada, como en
`(arad zerind arad)`, los recorridos no se acaban nunca: siempre se puede ir y volver por una
carretera más. Basta con cambiar `extensiones-sin-ciclos` por una extensión que siga hacia todas
las vecinas, y el flujo de recorridos, en orden de longitud, es **infinito**, aunque el mapa sea
finito.

Un flujo infinito sigue sirviendo para tomar los primeros: el sexto recorrido desde `arad`, de
150 km, es `(arad zerind arad)`, que cabe antes que `(arad sibiu rimnicu-vilcea)`, de 220. Y sirve
para buscar: el recorrido más corto que sale de `arad` y vuelve es la cabeza de un filtro. Lo que
ya no se puede es responder «no hay». Sirve de ejemplo `rumania-este`, un mapa que la práctica
7-6-02 trae en su contexto: es el este de Rumania sin `bucharest`. En el mapa entero, la única
carretera de `giurgiu` llega a `bucharest`, de modo que en `rumania-este` su fila queda vacía, y
ningún recorrido que sale de `urziceni` llega a ella. Sobre el flujo de caminos, que se acaba, el
filtro llega al final y responde con el flujo vacío. Sobre el flujo de recorridos, el filtro busca
para siempre: es lo que la sección 6.3 dijo de un flujo infinito, en el que «no hay ninguno» no se
puede responder. La práctica 7-6-02 escribe ese flujo y predice qué preguntas terminan.

## La etapa optativa

La etapa no tiene ★: el proyecto ya está completo. Su línea principal es la práctica **7-6-01**,
que escribe el filtro que sirve con un flujo que se acaba, y con él el flujo de las rutas en orden,
las k más cortas del ejercicio 7-3-04 y la ruta más corta del ejercicio 7-5-01, cada una en una o
dos líneas. **Verificar** comprueba que las rutas sean recorridos del mapa, sin ciclos, del origen
al destino y dentro del tope, que sus longitudes sean las que corresponden y no bajen, y que las
respuestas coincidan con las de los ejercicios 7-3-04 y 7-5-01 en los cuatro mapas. La práctica
**7-6-02** escribe el flujo de los recorridos, que no se acaba, y predice el valor de varias
preguntas sobre los dos flujos, una de ellas sin respuesta.

## Lo que viene

Con esta etapa termina el proyecto del capítulo 7. Lo que deja es una manera de pensar una
búsqueda: una agenda y una manera de ordenarla, que deciden en qué orden aparecen las respuestas,
y, separada de eso, la pregunta que elige entre ellas. La búsqueda de la sección 7.5 junta las dos
cosas y se detiene; el flujo de esta etapa las separa y deja que quien pregunta decida cuántas
respuestas quiere.

Ejercicios de esta sección: [Práctica 7.6](./practica-7-6.md).

<small>El mapa de Rumania: Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern
Approach*, 4.ª ed., cap. 3, fig. 3.1; los datos, de `romania_map` en aima-python (MIT). Los
kilómetros de tierra son datos del curso. Fuente: AIMA-3-rumania.</small>
