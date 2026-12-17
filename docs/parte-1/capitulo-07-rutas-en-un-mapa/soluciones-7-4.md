---
search: false
---

# Soluciones de la sección 7.4

Soluciones de los ejercicios de la sección «[7.4 Una búsqueda, dos agendas](./seccion-7-4.md)» del
[capítulo 7](./index.md): el ★ del texto y los de su [práctica](./practica-7-4.md), en el orden de
la práctica. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias
de aima-python (MIT); la tierra es un dato del curso.

## Ejercicio 7-4-01 — La búsqueda genérica {#ejercicio-7-4-01}

**Ejemplos primero.** En el noroeste, con el objetivo «ser `zerind`»:

| Llamada | Valor |
|---|---|
| `(en-profundidad '((b a) (c a)) '((d a)))` | `((b a) (c a) (d a))` |
| `(en-anchura '((b a) (c a)) '((d a)))` | `((d a) (b a) (c a))` |
| `busqueda` desde `arad`, con `en-profundidad` | `(arad sibiu oradea zerind)` |
| `busqueda` desde `arad`, con `en-anchura` | `(arad zerind)` |
| `busqueda` desde `zerind`, con cualquiera | `(zerind)` |
| `busqueda` con el objetivo «ser `bucharest`» | `#f` |
| `(orden-de-visita 'arad en-profundidad rumania-noroeste)` | `(arad sibiu oradea zerind rimnicu-vilcea timisoara)` |
| `(orden-de-visita 'arad en-anchura rumania-noroeste)` | `(arad sibiu timisoara zerind oradea rimnicu-vilcea)` |

**Las combinaciones.** Son la línea que cambiaba entre las dos funciones del ejemplo
7-4-dos-busquedas, con nombre y con dos argumentos: los caminos nuevos y la agenda que quedaba.
`en-profundidad` los junta con los nuevos adelante, y `en-anchura`, con los nuevos atrás. Cada una
es un `append`. Los caminos son listas, pero ninguna de las dos los mira: sirven igual para
agendas de cualquier cosa.

**`busqueda`, a partir del ejemplo.** No hay que diseñarla desde cero: es
`profundidad-con-agenda`, con dos cambios.

1. Donde decía `(eq? (extremo (car agenda)) destino)` va `(objetivo? (extremo (car agenda)))`. El
   argumento `destino` pasa a ser `objetivo?`, un predicado.
2. Donde decía `(append (extensiones …) (cdr agenda))` va
   `(combinacion (extensiones …) (cdr agenda))`. La función recibe un argumento más, `combinacion`,
   y lo pasa igual en cada llamada recursiva.

Como en el ejemplo, hacen falta dos funciones. La que hace el trabajo recibe la agenda y las
visitadas, que cambian en cada paso; la solución la llama `busqueda-con-agenda`. `busqueda` es la
que pide el enunciado, y solo arma la primera llamada: una agenda con un camino de una ciudad, y
ninguna visitada.

**Una versión intermedia que falla.** Empezar con `(list inicio)` en lugar de
`(list (list inicio))`. La agenda es una lista de caminos, y un camino es una lista de ciudades:
con un solo `list`, el primer «camino» de la agenda es el símbolo `arad`, y `extremo` le pide el
`car` a un símbolo. Es un error en el primer paso.

**Otra, que no termina.** Sin la lista de visitadas, y con una `extensiones` que no filtra:

```scheme sin-ejecutar
(define (busqueda-con-agenda agenda objetivo? combinacion mapa)
  (cond ((null? agenda) #f)
        ((objetivo? (extremo (car agenda))) (reverse (car agenda)))
        (else
         (busqueda-con-agenda
          (combinacion (map (lambda (ciudad) (cons ciudad (car agenda)))
                            (vecinas (extremo (car agenda)) mapa))
                       (cdr agenda))
          objetivo?
          combinacion
          mapa))))
```

Con `en-profundidad`, de `arad` a `zerind`: sale `(arad)`, después `(sibiu arad)`, después
`(arad sibiu arad)`, después `(sibiu arad sibiu arad)`. El camino va y vuelve entre las dos
ciudades y nunca llega. Con `en-anchura` esta versión sí encuentra `zerind`, porque los caminos
cortos salen primero; pero si el objetivo no está en el mapa, la agenda crece sin fin en lugar de
vaciarse. Las visitadas son las que garantizan que la búsqueda termine: cada paso descarta un
camino o visita una ciudad nueva, y las ciudades se acaban.

**`orden-de-visita`.** Hace falta la lista de visitadas en el momento en que la agenda se vacía, y
`busqueda` no la devuelve: con un objetivo que nunca se cumple responde `#f`, y lo visitado se
pierde. Se escribe otra vez el recorrido de la agenda, sin la cláusula del objetivo, y con otra
respuesta cuando la agenda se vacía: las visitadas, dadas vuelta, porque la lista se arma con la
última adelante.

::: solucion 7-4-01
:::

**Lo que Verificar no ve.** Las pruebas comparan valores. No ven si `busqueda` es una sola función
o dos copias con un `if` adentro, salvo por las pruebas con otras combinaciones, que con dos
copias no pasan. No miden el trabajo: `en-anchura` copia la agenda entera cada vez que agrega al
final, como la cola de la sección 4.7. Y no pueden ver que `busqueda-con-agenda` y
`visitadas-con-agenda` son casi la misma función: es lo que arregla la primera de las otras
soluciones.

**Otras soluciones.** Una sola recorrida de la agenda: `exploracion` devuelve la lista de los
caminos parciales que se visitan, en orden, y se detiene en el primero que cumple el objetivo, que
queda último. La ruta es ese último camino, si cumple el objetivo; el orden de visita son los
extremos de todos, con un objetivo que nunca se cumple. La recursión ya no es de cola, porque cada
paso espera el resto para hacer su `cons`.

::: solucion 7-4-01 una-sola-exploracion
:::

Sin filtrar al extender: las extensiones van hacia todas las vecinas, también las ya visitadas. La
agenda lleva caminos de más, que salen más tarde y se descartan por la primera pregunta del `cond`.
Las respuestas son las mismas, y eso dice cuál de los dos controles es el necesario: el que se hace
al sacar un camino. El filtro de `extensiones` es un ahorro.

::: solucion 7-4-01 sin-filtrar-al-extender
:::

**Referencias.** Las dos búsquedas que difieren en una línea son el ejercicio 4-7-07; convertir la
parte que cambia en un argumento es la abstracción funcional de la sección 5.2. La sección 5.9
resuelve búsquedas de otra manera, con la lista de todos los éxitos, y sirve como lectura
complementaria. La sección 7.5 le pasa a esta misma `busqueda` una combinación que ordena la
agenda.

## Ejercicio 7-4-02 — ¿Qué ruta da cada búsqueda? {#ejercicio-7-4-02}

Para predecir un orden de visita hay que llevar la agenda, no adivinar. Conviene anotar en cada
paso el camino que sale y la agenda que queda, con los nuevos adelante o atrás según la
combinación, y tachar los caminos cuyo extremo ya se visitó cuando les llega el turno. En la
profundidad, la búsqueda sigue por la primera vecina sin visitar hasta que no hay más, y vuelve al
pendiente más reciente. En la anchura, las ciudades salen por cantidad de tramos desde la partida,
y dentro de cada distancia, en el orden en que entraron.

::: solucion 7-4-02
:::

Las dos tablas dicen lo mismo de dos maneras: la anchura garantiza la menor cantidad de tramos, la
profundidad no garantiza nada sobre la ruta, y ninguna de las dos sabe de kilómetros.

## Ejercicio 7-4-03 — Otra red: páginas y palabras {#ejercicio-7-4-03}

**Ejemplos primero.** Desde `inicio`, la anchura visita las páginas en este orden: `inicio`,
`estantes`, `actividades`, `socios`, `novelas`, `ciencia`, `infantiles`, `taller`, `ajedrez`,
`cuotas`, `novedades`, `torneo`. `archivo` e `inventario` no aparecen: ninguna página alcanzable
las enlaza.

| Llamada | Valor |
|---|---|
| `(menciona? 'ciencia 'planetas textos)` | `#t` |
| `(menciona? 'bar 'libros textos)` | `#f` |
| `(camino-a-la-palabra 'horario 'inicio sitio textos)` | `(inicio)` |
| `(camino-a-la-palabra 'fechas 'inicio sitio textos)` | `(inicio socios cuotas)` |
| `(camino-a-la-palabra 'cajas 'inicio sitio textos)` | `#f` |
| `(paginas-con 'fechas 'inicio sitio textos)` | `(cuotas novedades torneo)` |
| `(paginas-con 'cajas 'archivo sitio textos)` | `(archivo inventario)` |

**Por qué `busqueda` anda sin cambios.** `busqueda` no sabe qué es un mapa. Lo único que hace con
su cuarto argumento es pasárselo a `extensiones`, que se lo pasa a `vecinas`. Con una `vecinas` que
lee la fila de una página en la tabla de enlaces, las «ciudades» son páginas y los «tramos» son
enlaces. Es la barrera de la sección 7.1, vista desde el otro lado: allí permitió cambiar la
representación del tramo sin tocar el resto, y aquí permite cambiar de red. Que los enlaces tengan
dirección tampoco molesta: `busqueda` nunca supuso que se pudiera volver.

**`menciona?`.** Las palabras de la página salen de la tabla con `valor-de`, y si la página no
está, la lista vacía. `memq` dice si la palabra está.

**Una versión intermedia que falla.** Devolver lo que da `memq`. `(menciona? 'ciencia 'planetas
textos)` da `(planetas revistas)`, no `#t`. Como objetivo de `busqueda` y como condición de
`filtrar` anda igual, pero el enunciado pide `#t` o `#f`, y el `if` convierte la respuesta.

**`camino-a-la-palabra`.** El objetivo ya no es «ser tal página», sino «mencionar la palabra»: una
`lambda` que recibe la página y usa `palabra` y `textos`, que son argumentos de la función. La
combinación es `en-anchura`, porque se pide la menor cantidad de clics.

**`paginas-con`.** Aquí no sirve detenerse en la primera página: hacen falta todas. Se recorre todo
lo que se alcanza, con `orden-de-visita`, y se filtra con el mismo predicado.

::: solucion 7-4-03
:::

**Lo que Verificar no ve.** Si `camino-a-la-palabra` usa `busqueda` o vuelve a escribir la
anchura, ni si `paginas-con` recorre el sitio una vez o una vez por página.

**Otras soluciones.** El predicado «menciona la palabra» aparece dos veces, como objetivo y como
condición del filtro. Una fábrica lo arma una vez: `que-menciona` recibe la palabra y los textos, y
devuelve el predicado, como `pasa-por` en el ejercicio 7-3-03.

::: solucion 7-4-03 con-fabrica-de-predicados
:::

**Referencias.** El índice que arma una función de palabra a páginas es la parte E del ejercicio
5-6-22. La búsqueda responde una pregunta recorriendo; el índice recorre una vez y después
responde muchas.

## Ejercicio 7-4-04 — La mejor primero {#ejercicio-7-4-04}

**Ejemplos primero.** Las extensiones de `(arad)` son `(sibiu arad)`, `(timisoara arad)` y
`(zerind arad)`, y sus estimaciones, 253, 329 y 374. Ya están en orden. Sale `(sibiu arad)`, y sus
extensiones son `(fagaras sibiu arad)`, `(oradea sibiu arad)` y `(rimnicu-vilcea sibiu arad)`, con
176, 380 y 193. La agenda que sigue, ordenada:

| Camino | Estimación |
|---|---|
| `(fagaras sibiu arad)` | 176 |
| `(rimnicu-vilcea sibiu arad)` | 193 |
| `(timisoara arad)` | 329 |
| `(zerind arad)` | 374 |
| `(oradea sibiu arad)` | 380 |

Sale `(fagaras sibiu arad)`, su extensión `(bucharest fagaras sibiu arad)` tiene estimación 0 y
queda primera, y en el paso siguiente la búsqueda llega.

**`estimacion`.** El extremo del camino es la ciudad a la que llegó, y `valor-de` busca su número
en la tabla. Cada fila es un par `(ciudad . km)`, y `valor-de` devuelve el `cdr` de la fila, que
aquí es el número.

**`por-estimacion`** es una función que devuelve una función. La de adentro es la combinación:
recibe `nuevos` y `agenda`, y recuerda la tabla con la que se la fabricó. Junta las dos listas y
las ordena con `sort` y una comparación entre estimaciones, como en la sección 5.3.

**Una versión intermedia que falla.** `(sort (append agenda nuevos) …)`, con la agenda adelante.
`sort` es estable: dos caminos con la misma estimación quedan en el orden en que estaban, así que
de dos caminos que terminan en la misma ciudad sale primero el que ya estaba, y el enunciado pide
el nuevo. Importa porque el primero que sale es el que visita la ciudad, y la ruta pasa por él. En
las rutas a `bucharest` de este mapa no llega a cambiar nada; la prueba que lo nota llama a la
combinación directamente, con dos caminos que terminan en `sibiu`.

**Otra.** Ordenar solo los nuevos y ponerlos adelante, `(append (sort nuevos …) agenda)`. Es una
profundidad que elige la mejor vecina, y no es lo mismo: un camino que esperaba en la agenda con
mejor estimación que todos los nuevos ya no sale primero. En las rutas a `bucharest` tampoco se
nota, porque la línea recta casi nunca lleva a un callejón; se nota al llamar a la combinación con
una agenda en la que un camino que esperaba es mejor que uno de los nuevos, como en el ejemplo de
arriba, donde `(timisoara arad)` queda antes que `(oradea sibiu arad)`.

**`ruta-mejor-primero`** llama a `busqueda` con la combinación fabricada. `busqueda` es la del
ejercicio 7-4-01, sin tocar.

::: solucion 7-4-04
:::

**Qué encuentra.** De `arad` a `bucharest`, la ruta por `fagaras`, de 450 km, y no la de 418. La
estimación mira lo que parece faltar y se olvida de lo que ya se recorrió: `fagaras` parece más
cerca que `rimnicu-vilcea`, y por carretera no lo está. A cambio, casi no se desvía: visita cuatro
ciudades, las de la ruta. Ordenar la agenda por la suma de lo recorrido y lo que se estima que
falta da la ruta más corta sin perder del todo esa puntería. Esa búsqueda se llama A\*, está en el
capítulo 3 de AIMA y queda fuera del proyecto. La sección 7.5 ordena por lo recorrido, sin
estimación.

**Lo que Verificar no ve.** Si la combinación usa `sort`, ni qué pasa con una agenda que llega
desordenada: las pruebas le pasan agendas ya ordenadas, como las que arma la propia combinación
desde una agenda de un solo camino.

**Otras soluciones.** Sin `sort`: como la agenda que llega ya está ordenada, alcanza con poner
cada camino nuevo en su lugar. `insertado` lo pone adelante del primero cuya estimación no es
menor, y un plegado por la derecha inserta los nuevos del último al primero, para que dos nuevos
que empatan conserven su orden. Es la inserción ordenada de la sección 3.6.

::: solucion 7-4-04 insertando-en-orden
:::

**Referencias.** La búsqueda el mejor primero se anunció en la sección 5.9. Las distancias en
línea recta son las de la figura 3.16 de AIMA.

## Ejercicio 7-4-05 — Profundidad con límite {#ejercicio-7-4-05}

**Ejemplos primero.** De `arad` a `bucharest`, en el mapa entero:

| Límite | Ruta | Caminos sacados |
|---|---|---|
| 0 | `#f` | 1 |
| 1 | `#f` | 4 |
| 2 | `#f` | 9 |
| 3 | `(arad sibiu fagaras bucharest)` | 4 |

Con límite 0 sale `(arad)`, que no es el destino y ya tiene 0 tramos: se descarta, y la agenda
queda vacía. Con límite 1 salen `(arad)` y sus tres extensiones. Con límite 3, la profundidad
llega en cuatro pasos, sin volver atrás.

**`extensiones-sin-ciclos`** es `extensiones`, del ejemplo de la sección, con otro filtro: la
vecina no tiene que estar en el propio camino. No hay lista de visitadas.

**`exploracion-con-limite`** es la profundidad del ejemplo con tres cambios. No lleva visitadas.
Lleva un contador, que crece en uno en cada llamada, y que es parte de la respuesta: el par
`(ruta . sacados)`. Y tiene una cláusula nueva, entre la del destino y la general: un camino que
ya tiene `limite` tramos no se extiende. La cantidad de tramos de un camino es su cantidad de
ciudades menos una.

El orden de las cláusulas importa. La pregunta por el destino va antes que la del límite: un
camino con justo `limite` tramos que llega al destino es una ruta.

**Una versión que falla: con la lista de visitadas.** Parece natural reusar `busqueda`, con una
combinación que deje afuera los caminos demasiado largos. De `rimnicu-vilcea` a `bucharest`, con
límite 2, pasa esto: la primera vecina es `craiova`, y desde ella se llega a `pitesti` con dos
tramos. `pitesti` queda visitada, y su camino no se extiende, por el límite. Más tarde sale
`(pitesti rimnicu-vilcea)`, de un tramo, que sí podría seguir hasta `bucharest`; pero `pitesti` ya
está visitada, y se descarta. La respuesta es `#f`, y la ruta `(rimnicu-vilcea pitesti bucharest)`
tiene dos tramos.

La lista de visitadas supone que llegar a una ciudad por un camino o por otro da lo mismo. Con un
límite deja de ser cierto: importa con cuántos tramos se llegó, porque de eso depende hasta dónde
se puede seguir. La sección 7.5 encuentra el mismo problema con el tope de tierra.

**`ruta-por-profundizacion`.** Una recursión sobre el límite, que empieza en 0. Si el intento con
ese límite da una ruta, es la respuesta; si no, se prueba con uno más. `or` hace las dos cosas:
devuelve el primer valor que no es `#f`. La recursión se corta cuando el límite pasa la cantidad
de ciudades menos una: un camino sin ciclos no puede ser más largo, así que un límite mayor no
encontraría nada nuevo.

**`sacados-por-profundizacion`** es la misma recursión, juntando el contador de cada intento.

::: solucion 7-4-05
:::

**La cuenta.** La ruta que da la profundización tiene la menor cantidad de tramos: antes de probar
con límite 3 ya se probó con 0, 1 y 2, y no había ruta. Es lo que garantizaba la anchura. El
precio es repetir el trabajo de los intentos anteriores: de `arad` a `bucharest` se sacan 1 + 4 +
9 + 4 = 18 caminos, contra los 10 de la anchura. Lo que se gana es agenda. La anchura guarda todos
los caminos de un largo antes de pasar al siguiente, y la profundidad con límite, solo los
pendientes de un camino. En Rumania no se nota. En un mapa donde cada ciudad tiene diez vecinas,
los caminos de seis tramos son cerca de un millón, y la anchura llega a tenerlos a todos en la
agenda a la vez.

De `rimnicu-vilcea` a `bucharest`, la profundidad sin límite sacaba 10 caminos y daba una ruta de
nueve tramos. La profundización saca 1 + 4 + 6 = 11, y da la de dos.

**Lo que Verificar no ve.** Las pruebas comparan la ruta y los contadores, así que el orden de las
cláusulas y el de las extensiones tienen que ser los del enunciado. No ven si la agenda es una pila
de verdad ni si `tramos` vuelve a contar el largo del camino en cada paso.

**Otras soluciones.** `ruta-por-profundizacion` y `sacados-por-profundizacion` hacen la misma
recursión y cada una tira la mitad del resultado. `intentos` la hace una vez y devuelve todos los
pares; la ruta es la del último, y los contadores, los `cdr` de todos.

::: solucion 7-4-05 todos-los-intentos
:::

**Referencias.** La cuenta de pasos es la de la sección 3.10. La práctica de la sección 7.5 cuenta
de la misma manera lo que ahorra la agenda ordenada.

## Ejercicio 7-4-06 — Problemas que se parten: grafos Y/O {#ejercicio-7-4-06}

**Ejemplos primero.** Con `(puerta-vieja listones clavos tornillos taladro)` a mano:

| Problema | Tipo | ¿Resoluble? | Por qué |
|---|---|---|---|
| `clavos` | sin fila | sí | está a mano |
| `torno` | sin fila | no | no está a mano y no se parte |
| `caballetes` | Y | sí | hay `listones` y `clavos` |
| `patas-torneadas` | Y | no | hay `listones`, falta `torno` |
| `patas` | O | sí | alcanza con `caballetes` |
| `tablero` | O | sí | no hay `madera-nueva`, hay `puerta-vieja` |
| `mesa-comprada` | Y | no | falta `dinero` |
| `mesa` | O | sí | no se puede comprar, se puede hacer |

**Los casos.** La forma del dato da cuatro, y el orden importa:

1. el problema está en la lista de resueltos: `#t`, sin mirar el grafo;
2. no está y no tiene fila: `#f`;
3. tiene fila de tipo `y`: es resoluble si lo son **todos** sus hijos;
4. tiene fila de tipo `o`: es resoluble si lo es **alguno**.

`todos?` y `alguno?`, de la sección 5.4, son exactamente los casos 3 y 4. El predicado que
reciben es la propia `resoluble?`, envuelta en una `lambda` que le agrega el grafo y los
resueltos. La recursión termina porque el grafo no tiene ciclos: cada llamada baja a un hijo.

**Una versión intermedia que falla.** Preguntar primero por la fila. `(conector-tipo (conector
'clavos taller))` le pide el `car` a `#f`, porque `clavos` no tiene fila. El `cond` tiene que
despachar los problemas sin fila antes de mirar el tipo.

**`plan-de-solucion`** tiene los mismos cuatro casos, y cada uno arma un árbol en lugar de
responder `#t`:

1. una hoja con el problema;
2. `#f`;
3. los planes de todos los hijos, con `map`. Si alguno es `#f`, no hay plan. Si están todos, un
   nodo con el problema y esos planes como hijos;
4. el plan del primer hijo que tenga plan, que busca `primer-plan`. Si lo hay, un nodo con el
   problema y ese único hijo.

`primer-plan` usa que `or` devuelve el primer valor que no es `#f`: no hace falta calcular el plan
dos veces, una para preguntar si existe y otra para usarlo.

**`insumos-del-plan`** son las hojas de un árbol n-ario, con el par de funciones de la sección
4.4: una para el árbol y otra para el bosque de sus hijos.

::: solucion 7-4-06
:::

El plan de la mesa es
`(mesa (mesa-hecha (tablero (puerta-vieja)) (patas (caballetes (listones) (clavos))) (armado (tornillos) (taladro))))`,
y sus insumos, `(puerta-vieja listones clavos tornillos taladro)`: todo lo que había.

**La ambigüedad del enunciado.** Los resueltos son cosas que se tienen, y el modelo no las gasta:
si dos ramas de un nodo Y piden `listones`, el plan los usa dos veces y `insumos-del-plan` los
lista dos veces. Para un problema que consume recursos haría falta llevar la cuenta de lo que
queda, y un nodo Y ya no podría resolver sus hijos por separado.

**Lo que Verificar no ve.** Si `resoluble?` usa `todos?` y `alguno?`, ni cuántas veces se recorre
cada problema.

**Otras soluciones.** Con una agenda, como en la sección: la agenda es la lista de los problemas
que falta resolver, y hay que resolverlos todos. Un problema resuelto sale de la agenda. Un nodo Y
pone **todos** sus hijos en la agenda a la vez, adelante: es una búsqueda en profundidad. Un nodo
O prueba con un hijo por vez, cada uno adelante del resto; si con uno no se puede, `alguno?` sigue
con el siguiente, y el resto de la agenda está intacto, porque nadie lo modificó. Es el mismo
«volver atrás sin deshacer nada» de la sección 7.3.

::: solucion 7-4-06 con-agenda
:::

Preguntar primero y armar después: `plan-seguro` arma el árbol de un problema que se sabe
resoluble, sin ningún `#f` en el camino, y en un nodo O elige con `filtrar` el primer hijo
resoluble. Es más fácil de leer y hace más trabajo, porque cada nivel vuelve a preguntar por todo
lo que tiene debajo.

::: solucion 7-4-06 elegir-y-despues-armar
:::

**Referencias.** `todos?` y `alguno?` son de la sección 5.4, y las hojas de un árbol n-ario, de la
4.4. En un grafo Y/O, la solución no es un camino sino un árbol: el mapa del proyecto es el caso
en que todos los nodos son O.
