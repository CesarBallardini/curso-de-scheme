---
search: false
---

# Soluciones de la sección 7.6

Soluciones de los ejercicios de la sección «[7.6 Un flujo de caminos ordenados por
longitud](./seccion-7-6.md)» del [capítulo 7](./index.md), los de su
[práctica](./practica-7-6.md). La etapa es optativa y no tiene ★. Los mapas son los de Rumania de
Russell y Norvig (*AIMA*, cap. 3), con las distancias de aima-python (MIT); la tierra es un dato del
curso.

## Ejercicio 7-6-01 — Las rutas, en orden {#ejercicio-7-6-01}

**Ejemplos primero.** Desde `arad`, en el noroeste y en el mapa entero:

| Llamada | Valor |
|---|---|
| `(primeros 5 (filtrar-flujo (lambda (camino) (eq? (ultimo camino) 'oradea)) (caminos-por-longitud 'arad rumania-noroeste)))` | `((arad zerind oradea) (arad sibiu oradea))` |
| `(primeros 2 (rutas-en-orden 'arad 'rimnicu-vilcea 1000 rumania-noroeste))` | `((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea))` |
| `(primeros 2 (rutas-en-orden 'arad 'rimnicu-vilcea 60 rumania-noroeste))` | `((arad zerind oradea sibiu rimnicu-vilcea))` |
| `(k-mas-cortas 'arad 'bucharest 75 2 rumania)` | `((arad sibiu fagaras bucharest) (arad zerind oradea sibiu rimnicu-vilcea pitesti bucharest))` |
| `(ruta-mas-corta 'arad 'rimnicu-vilcea 60 rumania-noroeste)` | `(arad zerind oradea sibiu rimnicu-vilcea)` |
| `(ruta-mas-corta 'arad 'oradea 10 rumania-noroeste)` | `#f` |

En la primera llamada se piden cinco y llegan dos: hay dos caminos de `arad` a `oradea`, y después
el flujo se acaba. En la tercera, con tope 60, de las dos rutas a `rimnicu-vilcea` queda una.

**A. `filtrar-flujo`, a partir del de 6-3-07.** El de 6-3-07 tiene dos casos, según la cabeza cumpla
o no el predicado:

```scheme sin-ejecutar
(define (filtrar-flujo p s)
  (if (p (cabeza s))
      (cons (cabeza s) (delay (filtrar-flujo p (cola s))))
      (filtrar-flujo p (cola s))))
```

Con los caminos de `arad` a `oradea` da el primero y el segundo, pero `(primeros 5 …)` falla: para
el tercero, el filtro pasa por los tres caminos que quedan, llega a la cola del último, que es
`'()`, y le pide la cabeza. Falta un caso. Los casos salen de la forma del dato: un flujo que se acaba es
`'()` o un par, y un par tiene una cabeza que cumple o no cumple. Son tres:

1. el flujo vacío: el filtrado también es el flujo vacío;
2. la cabeza cumple: queda, en un par nuevo, con la promesa del filtro de la cola;
3. la cabeza no cumple: el filtrado es el filtro de la cola, enseguida, sin armar ningún par.

El caso del flujo vacío va primero: con `'()` no hay cabeza que mirar. Es lo único que cambia
respecto de 6-3-07, y por eso el filtro sigue sirviendo con los flujos infinitos, que nunca llegan
a ese caso.

**Una versión que falla de otra manera.** Sin `delay` en el segundo caso, el filtro arma la lista
entera antes de devolver nada:

```scheme sin-ejecutar
        ((p (cabeza s))
         (cons (cabeza s) (filtrar-flujo p (cola s))))
```

Con un flujo que se acaba, da el resultado correcto, pero después de recorrer el flujo entero:
pedir la ruta más corta costaría lo mismo que pedirlas todas. Con un flujo infinito no termina.
Verificar lo detecta con un flujo de dos números cuya cola siguiente divide por cero: el filtro
correcto devuelve su primer par sin forzarla.

**B. `rutas-en-orden`: generar y elegir.** El flujo de caminos ya está en orden, y el filtro
conserva el orden. Solo falta el predicado, que pregunta lo que la búsqueda de la sección 7.5
preguntaba en dos lugares distintos: el destino en el objetivo, el tope en la combinación. Aquí
van juntos: el camino termina en el destino, con `ultimo`, y su tierra no pasa el tope, con `<=`,
como en las etapas anteriores. Los caminos del flujo van del origen al extremo, así que el destino
es el último, no el `car`.

**C. `k-mas-cortas`: tomar k.** Son los `primeros` k del flujo de rutas. El enunciado de 7-3-04
pide «todas las que haya» cuando son menos de k, y el `primeros` de la sección ya lo hace: se
detiene en `'()`. Con k igual a 0 da `'()`. Aun así, la primera ruta se busca igual: el filtro
trabaja hasta encontrar su primer elemento en el momento en que se lo llama, y
`(rutas-en-orden …)` es un argumento de `primeros`, que se calcula antes de la llamada.

**D. `ruta-mas-corta`: tomar uno, o `#f`.** El flujo de rutas es `'()` o un par. Si es `'()`, no hay
ruta: `#f`. Si no, la respuesta es su cabeza. El `let` evita armar el flujo dos veces: preguntar
`(null? (rutas-en-orden …))` y después pedir `(cabeza (rutas-en-orden …))` buscaría la primera ruta
dos veces.

::: solucion 7-6-01
:::

**Por qué coincide con 7-3-04 y con 7-5-01.** `k-mas-cortas` da exactamente las listas de 7-3-04:
las dos ordenan por longitud, y en estos mapas no hay dos rutas entre las mismas ciudades con la
misma longitud, así que no hay empates que ordenar distinto. `ruta-mas-corta` da exactamente la
ruta de 7-5-01: la búsqueda de esa etapa saca los caminos en el mismo orden de longitud, y solo deja
afuera los que pasan el tope, que aquí descarta el filtro.

**Lo que Verificar no ve.** Que `rutas-en-orden` use el flujo. Una solución que armara todos los
caminos con la fuerza bruta de la sección 7.3, los ordenara y los convirtiera en un flujo daría las
mismas respuestas, con todo el trabajo hecho antes de la primera. Verificar mira los valores, no
cuántos caminos se armaron. Tampoco ve el orden de dos rutas de la misma longitud, que en estos
mapas no aparece.

**Otras soluciones.** El filtro en dos pasos, como la alternativa de 6-3-07: primero se busca el
flujo que empieza en el primer elemento que cumple, o el final; después se arma el par. La
búsqueda auxiliar tiene ahora tres casos, como el filtro. `ruta-mas-corta` usa `(primeros 1 …)`,
que da una lista de un elemento o la lista vacía; con el `primeros` de la sección, pedir uno no
fuerza ninguna cola.

::: solucion 7-6-01 desde-el-que-cumple
:::

El tope aplicado al generar. El flujo de la solución genera todos los caminos y el filtro descarta
los que pasan el tope. Pero un camino que pasa el tope no vuelve a cumplirlo por más que se lo siga,
y la sección 7.5 lo descartaba antes de meterlo en la agenda. Con la combinación
`por-longitud-con-tope` del ejercicio 7-5-01, el flujo `caminos-dentro-del-tope` tiene solo los
caminos que caben en el tope, y el filtro pregunta solo por el destino. Las respuestas son las
mismas; el trabajo, mucho menor cuando el tope es bajo. Desde `arad`, en el mapa entero, el flujo
entero tiene 172 caminos; con un tope de 60, 33; con uno de 24, 8. Cuando no hay ninguna ruta, la
diferencia se nota: el filtro tiene que llegar al final del flujo para saberlo. A cambio, el flujo
deja de ser «todos los caminos»: cada tope arma el suyo.

::: solucion 7-6-01 con-el-tope-al-generar
:::

## Ejercicio 7-6-02 — Un flujo que no se acaba {#ejercicio-7-6-02}

**Ejemplos primero.** En el noroeste:

| Llamada | Valor |
|---|---|
| `(extensiones-con-ciclos '(sibiu arad) rumania-noroeste)` | `((arad sibiu arad) (oradea sibiu arad) (rimnicu-vilcea sibiu arad))` |
| `(extensiones-sin-ciclos '(sibiu arad) rumania-noroeste)` | `((oradea sibiu arad) (rimnicu-vilcea sibiu arad))` |
| `(primeros 6 (recorridos-por-longitud 'arad rumania-noroeste))` | `((arad) (arad zerind) (arad timisoara) (arad sibiu) (arad zerind oradea) (arad zerind arad))` |
| `(primeros 6 (caminos-por-longitud 'arad rumania-noroeste))` | `((arad) (arad zerind) (arad timisoara) (arad sibiu) (arad zerind oradea) (arad sibiu rimnicu-vilcea))` |

Los dos flujos empiezan igual: hasta 146 km, ningún recorrido desde `arad` puede repetir una
ciudad. El sexto ya difiere: `(arad zerind arad)` mide 150, menos que los 220 de
`(arad sibiu rimnicu-vilcea)`.

**A. `extensiones-con-ciclos`.** Es `extensiones-sin-ciclos` sin el filtro: cada vecina del extremo,
esté o no en el camino. Desde `(sibiu arad)` aparece `(arad sibiu arad)`, que vuelve.

**B. `recorridos-por-longitud`.** Es `caminos-por-longitud` con la otra extensión: el auxiliar
recibe la agenda; si está vacía, el flujo se acaba; si no, entrega su primer recorrido dado vuelta y
promete el flujo de la agenda que sigue, ordenada por `por-longitud`.

¿Cuándo se vacía la agenda? Solo si un recorrido sale sin dejar extensiones, y eso solo le pasa a
uno cuyo extremo no tiene vecinas. En un mapa no dirigido, toda ciudad a la que se llegó tiene por
lo menos una vecina, la de la que se vino. Así que el flujo se acaba solo si el origen no tiene
carreteras, como `giurgiu` en `rumania-este`: su flujo es `((giurgiu))` y nada más. Desde cualquier otra
ciudad, el flujo es infinito.

**Una versión intermedia que falla.** Sin `delay`, el auxiliar se llama a sí mismo para armar la
cola antes de devolver el primer par:

```scheme sin-ejecutar
(define (recorridos-de-la-agenda agenda mapa)
  (if (null? agenda)
      '()
      (cons (reverse (car agenda))
            (recorridos-de-la-agenda
             ((por-longitud mapa)
              (extensiones-con-ciclos (car agenda) mapa)
              (cdr agenda))
             mapa))))
```

Con `caminos-por-longitud` esa versión terminaba, con todos los caminos en una lista común. Con los
recorridos no termina nunca, ni siquiera para dar el primero: la agenda no se vacía. Con `delay`,
el primer par sale enseguida y cada `cola` hace un paso.

**Una ambigüedad.** Dos recorridos pueden medir lo mismo, y el enunciado no dice en qué orden van.
El `sort` del curso es estable: entre dos de la misma longitud, el que ya estaba en la agenda queda
antes que el nuevo. Otra manera de juntar la agenda puede darlos al revés. Verificar no fija ese
orden: compara la lista de las longitudes, y que los recorridos sean distintos, salgan del origen y
sean del mapa.

::: solucion 7-6-02
:::

**Lo que Verificar no ve.** Que la agenda sea la de la sección 7.5. Una solución que generara los
recorridos de otra manera, por ejemplo por cantidad de tramos y después ordenando cada grupo, podría
dar el mismo flujo. Lo que sí ve es que el flujo no mida antes de tiempo: un mapa de prueba tiene
un tramo cuyo largo no es un número, y medir un recorrido que lo usa da error. Los dos primeros
recorridos no lo usan, y el flujo tiene que darlos.

**Otras soluciones.** Los dos flujos, el de caminos y el de recorridos, difieren solo en la
extensión. Con la extensión como argumento, el auxiliar se escribe una vez, como la búsqueda de la
sección 7.4 recibe la combinación:

::: solucion 7-6-02 con-la-extension-como-argumento
:::

Sin `sort`: la agenda ya está ordenada, y cada recorrido nuevo se inserta en su lugar, detrás de los
que miden lo mismo, como en una de las soluciones del ejercicio 7-5-01. Insertar cada nuevo recorre
la agenda una vez; `sort` la ordena entera en cada paso.

::: solucion 7-6-02 insertando-en-orden
:::
