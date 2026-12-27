---
prev:
  text: "5.8 Funcionales recursivos"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-8
next:
  text: "Capítulo 6 — Evaluación diferida y cálculo lambda"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/
---

# 5.9 Búsqueda

Muchos problemas no tienen una fórmula que dé la respuesta, pero sí una manera de reconocerla: es
fácil comprobar si ocho reinas en un tablero se amenazan, o si una caja de bombones pasa de un peso,
y difícil decir de antemano dónde van las reinas o qué bombones conviene elegir. Para esos problemas
hay una receta general, **generar y probar**: armar todos los candidatos, y quedarse con los que
pasan la prueba. Las dos mitades ya están escritas: `mapeo-aplanado`, de la sección 5.2, genera
candidatos a partir de otros, y `filtrar`, de la 5.4, los prueba.

El resultado de una búsqueda así es la lista de **todas** las soluciones, que puede ser vacía. Philip
Wadler llamó a esta manera de programar la **lista de éxitos**: en lugar de fallar y volver atrás, la
búsqueda devuelve una lista, y un callejón sin salida es una lista vacía, que no agrega
nada al juntar los resultados. La búsqueda de un camino de la sección 4.7 volvía atrás para probar
otro vecino; aquí no hay ninguna vuelta atrás escrita, y tampoco efectos.

La sección tiene dos ejemplos. El primero es el acertijo de las ocho reinas, el problema 90 de
*Ninety-Nine Lisp Problems*, resuelto columna por columna. El segundo busca la mejor caja de
bombones que no pasa de un peso, un problema de optimización que *Concrete Abstractions* plantea en
su capítulo 12: allí no alcanza con encontrar las cajas posibles, hay que elegir la mejor. Al final,
la sección presenta los proyectos de los capítulos 7 a 10.

::: actividad Antes de empezar
En un tablero de 3 por 3, ¿se pueden poner tres reinas sin que ninguna amenace a otra? Una reina
amenaza a las de su fila, su columna y sus dos diagonales. Probar a mano: la primera reina en cada
una de las tres casillas de la primera columna, y para cada una, dónde puede ir la de la segunda.
Después, lo mismo en un tablero de 4 por 4: ¿cuántas soluciones hay? ¿Qué se repite al buscarlas, y
en qué momento conviene abandonar un intento?
:::

## Generar y probar

Un ejemplo chico muestra las dos mitades. ¿Qué tiradas de dos dados suman 7? Los candidatos son los
36 pares de números de 1 a 6. Para armarlos hacen falta dos generadores: para cada valor `a` del
primer dado, cada valor `b` del segundo. El `map` de adentro arma los seis pares que empiezan con
`a`; `mapeo-aplanado` junta las seis listas de seis en una sola lista de 36; `filtrar` deja las que
suman 7.

```scheme
(define (intervalo m n)
  (if (> m n)
      '()
      (cons m (intervalo (+ m 1) n))))

(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define tiradas
  (mapeo-aplanado (lambda (a)
                    (map (lambda (b) (list a b)) (intervalo 1 6)))
                  (intervalo 1 6)))

(length tiradas)
(filtrar (lambda (t) (= (+ (car t) (cadr t)) 7)) tiradas)
```

Con `map` en lugar de `mapeo-aplanado` afuera, el resultado sería una lista de seis listas, una por
cada valor del primer dado; `mapeo-aplanado` las pega, como hacía con las combinaciones de la
sección 5.2. Los valores son `36` y `((1 6) (2 5) (3 4) (4 3) (5 2) (6 1))`.

Para probar una variante: las tiradas de tres dados que suman 10, con un `mapeo-aplanado` más
(¿cuántas son?); las tiradas de dos dados con el primero menor que el segundo, cambiando el
intervalo de adentro por `(intervalo (+ a 1) 6)` en lugar de filtrar.

## Las ocho reinas

El acertijo pide poner ocho reinas en un tablero de ajedrez sin que ninguna amenace a otra. Como
dos reinas en la misma columna se amenazan, hay exactamente una por columna, y una solución se puede
escribir como la lista de las filas de las ocho reinas. Generar todas esas listas y probarlas al final
sería caro: hay $8^8$, más de dieciséis millones. La idea es colocarlas **columna por columna** y
probar cada reina apenas se coloca: una colocación que ya tiene dos reinas que se amenazan no se
sigue extendiendo.

::: ejemplo 5-9-ocho-reinas las n reinas, columna por columna
<small>Fuentes: L99-P90, HtDP2e-ej-478, C211-24-Lec27, L13-ej15, DP-ej-sudoku.</small>
:::

- **La representación.** Una colocación de k columnas es la lista de las filas de sus k reinas,
  numeradas desde 1, con la reina de la **última** columna colocada adelante. `(3 1)` es una reina
  en la fila 1 de la columna 1 y otra en la fila 3 de la columna 2. Ponerla adelante hace barata la
  reina nueva (un `cons`) y deja a mano las anteriores en orden de cercanía: la de adelante está a
  una columna, la siguiente a dos.
- **La prueba.** Dos reinas a `d` columnas de distancia se amenazan si están en la misma fila, o si
  la diferencia de sus filas es `d`, porque entonces están en la misma diagonal. `segura?` pregunta
  si una reina nueva en la fila `f` no amenaza a **ninguna** de la colocación: es `todos?`, de la
  sección 5.4, sobre los pares `(fila . distancia)`. Esos pares los arma `map` con dos listas, como
  en la sección 1.8: las filas de la colocación y las distancias `(1 2 … k)`.
- **El generador.** `extendidas` agrega la columna siguiente de todas las maneras, una por fila, sin
  preguntar nada. `colocaciones` es la recursión: para 0 columnas hay una sola colocación, la vacía;
  para k columnas, cada colocación segura de k − 1 se extiende de todas las maneras con
  `mapeo-aplanado`, y `filtrar` deja las que tienen segura la reina nueva. Alcanza con mirar la
  nueva, porque las anteriores ya estaban seguras entre sí.
- **Pensar en una capa.** Como en las combinaciones de la sección 5.2, no hace falta seguir la
  recursión entera: si `(colocaciones (- k 1) n)` da todas las colocaciones seguras de k − 1
  columnas, toda colocación segura de k columnas sale de extender una de ellas, así que el filtro las
  encuentra todas.
- **La lista de éxitos.** `(reinas 3)` da `()`: no hay solución, y la respuesta es una lista vacía,
  no un error. `(reinas 4)` da las dos soluciones del tablero de 4 por 4. La primera solución de las
  ocho reinas es el `car` de la lista, y «¿hay solución?» es preguntar si la lista no es vacía.

El árbol de la búsqueda en el tablero de 4 por 4 muestra lo que hace el filtro. Cada nodo es una
colocación segura, y sus hijos son las extensiones que sobreviven; un nodo sin hijos antes de la
cuarta columna es un callejón sin salida, que `mapeo-aplanado` absorbe como una lista vacía. Las dos
soluciones tienen el borde grueso:

```dot
digraph {
  node [shape=box, fontsize=11]
  v [label="()"]
  a1 [label="(1)"]; a2 [label="(2)"]; a3 [label="(3)"]; a4 [label="(4)"]
  b31 [label="(3 1)"]; b41 [label="(4 1)"]; b42 [label="(4 2)"]
  b13 [label="(1 3)"]; b14 [label="(1 4)"]; b24 [label="(2 4)"]
  c241 [label="(2 4 1)"]; c142 [label="(1 4 2)"]; c413 [label="(4 1 3)"]; c314 [label="(3 1 4)"]
  d3142 [label="(3 1 4 2)", color="#e8590c", penwidth=2.5]
  d2413 [label="(2 4 1 3)", color="#e8590c", penwidth=2.5]
  v -> a1; v -> a2; v -> a3; v -> a4
  a1 -> b31; a1 -> b41; a2 -> b42; a3 -> b13; a4 -> b14; a4 -> b24
  b41 -> c241; b42 -> c142; b13 -> c413; b14 -> c314
  c142 -> d3142; c413 -> d2413
}
```

La tabla compara, en el tablero de 6 por 6, cuántas colocaciones genera `extendidas` en cada columna
(seis por cada colocación segura de la anterior) y cuántas deja el filtro. Son los números de la
última línea del ejemplo:

| Columnas | Generadas | Seguras |
|---|---|---|
| 1 | 6 | 6 |
| 2 | 36 | 20 |
| 3 | 120 | 36 |
| 4 | 216 | 46 |
| 5 | 276 | 40 |
| 6 | 240 | 4 |

En total se prueban 894 colocaciones, contra las $6^6 = 46\,656$ que habría que probar si se
generaran tableros completos para filtrarlos al final. Es lo que anunciaba la sección 5.4: el
generador y la prueba avanzan juntos, y la prueba **poda** las ramas del árbol antes de que
crezcan. El árbol completo de las ocho reinas tiene menos de dieciséis mil nodos, en lugar de
dieciséis millones de tableros.

La búsqueda de la sección 4.7, para no perder el camino, recordaba por dónde había venido y volvía
atrás cuando un vecino no llevaba a ninguna parte. Aquí nadie vuelve: cada rama devuelve sus éxitos, y
una rama muerta devuelve `()`. El precio es que se calculan **todas** las soluciones aunque se pida
solo la primera: `(car (reinas 8))` construye las 92 para quedarse con una. El capítulo 6 muestra la
evaluación diferida, con la que la misma búsqueda calcula solo hasta la primera solución. La clase
27 del curso C211 de la Universidad de Indiana, «el camino no tomado», trata el mismo tema desde la
vuelta atrás.

Hay otro orden posible: probar primero las colocaciones que parecen más prometedoras, según una
estimación de cuánto les falta. Es la búsqueda **el mejor primero**, que necesita una agenda de
candidatos ordenada por esa estimación; el proyecto del capítulo 7 escribe búsquedas en las que
solo cambia la agenda. El sudoku de la práctica (ejercicio 5-9-14) se resuelve con la misma receta que
las reinas: llenar una casilla por vez, con los candidatos que no chocan con su fila, su columna ni
su bloque.

Para probar una variante: las soluciones de 5 por 5 (son 10) y cuántas de ellas tienen una reina en
una esquina; un `segura?` escrito con `alguno?` y `se-amenazan?`; `colocaciones` sin el filtro,
para ver cuántas colocaciones genera con n = 4.

Cada solución usa cada fila exactamente una vez, así que es un reordenamiento de `(1 2 … n)`: otra
manera de buscar es generar todas las **permutaciones** de esa lista y filtrar las que no tienen dos
reinas en una diagonal. Para eso hace falta el generador de permutaciones.

::: ejercicio 5-9-01 Permutaciones
★ **(2)** Escribir `permutaciones`, que devuelve todos los reordenamientos de una lista. Para cada
elemento `x` de la lista, las permutaciones que empiezan con `x` son `x` delante de cada permutación
de la lista sin `x`; `mapeo-aplanado` junta las de todos los `x`. El bloque trae `mapeo-aplanado` y
`sin-primero`, de la sección 3.2. ¿Cuántas permutaciones tiene la lista vacía? Verificar compara el
resultado como un conjunto, sin mirar el orden, y también reordena las letras de una palabra.

<small>Fuentes: PY-sp18-lab13.permutations, HtDP2e-ej-477, HtDP1e-ext-7,
SICP-ej-mapeos-anidados.</small>
:::

[Solución del ejercicio 5-9-01](./soluciones-5-9.md#ejercicio-5-9-01)

## La mejor caja de bombones

Una casa de bombones vende varias clases, cada una con su peso y un puntaje de 1 a 10 que dice
cuánto gusta. Se quiere armar la caja de mayor puntaje total que no pase de un peso dado, con tantos
bombones de cada clase como se quiera. No alcanza con encontrar **una** caja posible: hay que
encontrar **la mejor**. Es el problema de la mochila, en la versión con repetición, y aparece cada
vez que hay que elegir con un presupuesto.

::: ejemplo 5-9-mochila la mejor caja que no pasa de un peso
<small>Fuentes: CA-ej-pick-chocolates, FRBA-M3.</small>
:::

- **Los datos.** Un bombón es un registro con la barrera de la sección 4.1: un constructor y un
  selector por campo. Una caja es la lista de sus bombones, con repetidos, y su peso y su puntaje son
  sumas: `apply` de la sección 1.5 aplica `+` a la lista que arma `map`.
- **Las cajas posibles.** `cajas-posibles` es la lista de éxitos: todas las cajas que no pasan del
  límite. Sus casos se parecen a los de las combinaciones de la sección 5.2: sin bombones, la única
  caja es la vacía; si el primero no entra, se sigue sin él; si entra, se juntan las cajas que no lo
  llevan y las que lo llevan. La diferencia está en la segunda rama: como se puede repetir, el
  primero no se descarta, y se busca con **la misma lista** y el peso que queda.
- **Elegir la mejor.** `argumento-maximo`, de la tabla del ejercicio 5-2-08, es el `argumento-minimo`
  de ese ejercicio al revés: el elemento de una lista con mayor valor de una función, aquí
  `puntaje-de-caja`. La mejor caja de 20 gramos tiene dos bombones de dulce de leche, con 14 puntos.
- **Sin guardar la lista.** `mejor-caja` recorre el mismo árbol de decisiones, pero en cada nodo se
  queda solo con la mejor de sus dos ramas, usar el primero o descartarlo. No arma la lista de las
  105 cajas de 40 gramos: devuelve una sola caja por llamada. Cuando hay empate, `argumento-maximo`
  se queda con la primera, la de la rama que descarta.

El árbol de `cajas-posibles` con solo dos clases, menta (7 gramos) y almendra (8), y un límite de 15
gramos, tiene una llamada por nodo. Cada nodo muestra los nombres de los bombones que quedan por
considerar y el peso que queda:

```dot
digraph {
  node [shape=box, fontsize=11]
  n0 [label="menta almendra | 15"]
  n1 [label="almendra | 15"]; n2 [label="— | 15"]; n3 [label="almendra | 7"]; n4 [label="— | 7"]
  n5 [label="menta almendra | 8"]; n6 [label="almendra | 8"]; n7 [label="— | 8"]
  n8 [label="almendra | 0"]; n9 [label="— | 0"]
  n10 [label="menta almendra | 1"]; n11 [label="almendra | 1"]; n12 [label="— | 1"]
  n0 -> n1 [label="sin menta"]; n0 -> n5 [label="con menta"]
  n1 -> n2 [label="sin almendra"]; n1 -> n3 [label="con almendra"]
  n3 -> n4 [label="no entra"]
  n5 -> n6 [label="sin menta"]; n5 -> n10 [label="con menta"]
  n6 -> n7 [label="sin almendra"]; n6 -> n8 [label="con almendra"]
  n8 -> n9 [label="no entra"]
  n10 -> n11 [label="no entra"]; n11 -> n12 [label="no entra"]
}
```

Cada hoja da la caja vacía, y cada arista «con» le agrega un bombón a las cajas de abajo. Las cinco
cajas son `()`, `(almendra)`, `(menta)`, `(menta almendra)` y `(menta menta)`, y la mejor es menta
con almendra, con 9 puntos.

El árbol crece rápido con el límite. Con las seis clases del surtido, `mejor-caja` hace 58 llamadas
para 20 gramos, 368 para 40 y 1425 para 60: es una recursión en árbol, como las de la sección 3.10,
y el ejercicio 5-9-07 las cuenta. *Concrete Abstractions* sigue el capítulo guardando en una tabla
la mejor caja de cada pedido ya resuelto, para no volver a calcularla: es la **programación
dinámica**, que necesita una tabla que se modifica y queda fuera de la Parte I.

¿Y si se eligiera sin buscar? Una idea natural es tomar siempre el bombón que da más puntos por
gramo: la trufa da 10 en 13 gramos, más que cualquier otro. Con 20 gramos, la trufa va primero, y en
los 7 gramos que quedan solo entra una menta: 13 puntos, contra los 14 de los dos de dulce de leche.
Elegir lo mejor en cada paso sin volver a mirar, que en el árbol de expansión mínima del ejercicio
5-8-17 daba el óptimo, aquí no alcanza: hay que comparar las alternativas.

Para probar una variante: la mejor caja de 13 gramos (¿por qué no es una menta y lo que entre?);
`mejor-caja` con un criterio distinto, la caja con más bombones, cambiando `puntaje-de-caja` por
`length`; un surtido sin el dulce de leche, para ver qué cambia en la caja de 20 gramos.

::: haskell
Las listas por comprensión de la sección 5.4 tenían un generador y un filtro. Con dos generadores,
el segundo recorre todo su rango por cada valor del primero, como el `map` adentro de
`mapeo-aplanado`:

```haskell
[(a, b) | a <- [1 .. 6], b <- [1 .. 6], a + b == 7]
-- [(1,6),(2,5),(3,4),(4,3),(5,2),(6,1)]
```

Las reinas se escriben casi como en Scheme: las colocaciones de `k` columnas toman cada colocación
`c` de `k - 1`, cada fila `f`, y se quedan con `f : c` si `f` es segura.

```haskell
reinas :: Int -> [[Int]]
reinas n = colocaciones n
  where
    colocaciones 0 = [[]]
    colocaciones k = [f : c | c <- colocaciones (k - 1), f <- [1 .. n], segura f c]
    segura f c = and [f /= g && abs (f - g) /= d | (g, d) <- zip c [1 ..]]
```

La traducción es la de esta sección: el primer generador es `mapeo-aplanado`, el segundo es el `map`
de `extendidas`, y la condición es `filtrar`. `zip c [1 ..]` arma los pares de fila y distancia con
una lista **infinita** de distancias: como Haskell es perezoso, solo se calcula la parte que `zip`
usa. Por lo mismo, `head (reinas 8)` calcula solo la primera solución. El capítulo 6 hace las dos
cosas en Scheme.

En ML no hay comprensiones; `List.concat (List.map f l)` es `mapeo-aplanado`, que OCaml llama
`List.concat_map`.
:::

## Los acertijos de la práctica

La práctica empieza con las reinas: cuándo dos se amenazan, el tablero dibujado como cadenas, otra
representación con las casillas libres y un verificador hecho por una fábrica. Sigue con
subconjuntos que suman un objetivo, las maneras de dar el cambio, las particiones de un número, los
bombones del ejemplo a mano, el cifrado de César roto por fuerza bruta, ternas de dígitos, el amigo
invisible (las permutaciones en las que nadie se regala a sí mismo) y los árboles de expansión de un
grafo, generados y filtrados. Los más largos son los acertijos de *Ninety-Nine Lisp Problems*, en
tamaños chicos para que corran en el navegador: el recorrido del caballo, el sudoku, la conjetura de
Von Koch, el acertijo aritmético, los grafos isomorfos y regulares, los nonogramas y el crucigrama.
También hay búsquedas de la mejor solución: la subsecuencia creciente más larga, la distancia de
edición, el formateo de un párrafo y minimax en el Nim de la sección 5.1. Hay problemas clásicos de
estados: misioneros y caníbales, un laberinto, el solitario de clavijas y la asignación de aulas.
Cierran la página los reconocedores de gramáticas de MacLennan, en los que un reconocedor devuelve
la lista de los restos posibles de la entrada: otra lista de éxitos.

## Los proyectos de los capítulos 7 a 10

Con este capítulo terminan las herramientas que necesitan los cuatro proyectos de la Parte I. Cada
uno ocupa un capítulo, se divide en etapas con sus pruebas de Verificar, y empieza con la lista de
las secciones que supone. Se elige uno, y se empieza esta semana:

- **Capítulo 7, rutas en un mapa.** Un grafo de ciudades con la distancia y los kilómetros de tierra
  de cada tramo: vecinos, caminos sin ciclos, búsquedas en profundidad y en anchura con una sola
  función de orden superior, y la ruta más corta que no supera un máximo de tierra. Supone las
  secciones 3.9 y 4.7, y de la 5.4 a la 5.6; su parte optativa, la 6.3.
- **Capítulo 8, una base de datos.** Registros de un dominio (un torneo, una biblioteca, una planilla
  de notas) con consultas de primer orden y de orden superior: seleccionar, proyectar y unir, y una
  pregunta final sobre una lista infinita. Supone 3.9, 4.1, de la 5.3 a la 5.6, y 6.3.
- **Capítulo 9, un reductor del cálculo lambda.** Leer términos en la notación de la cátedra,
  encontrar variables libres y redex, sustituir sin capturar variables, reducir en orden normal y en
  orden aplicativo, y dibujar el grafo de reducción de un término chico. Supone 4.5, el capítulo 5 y
  las secciones 6.4 a 6.7.
- **Capítulo 10, un evaluador de expresiones.** Expresiones con variables y un entorno como lista de
  asociación, una tabla de operadores, derivación simbólica con simplificación, y lectura de las
  notaciones posfija e infija. Supone 3.9, 4.1, 4.6 y el capítulo 5.

El capítulo 6, el último de la parte, cambia el orden de evaluación: con la evaluación diferida, una
búsqueda como la de las reinas calcula solo hasta la primera solución, y una lista puede ser
infinita.

Ejercicios de esta sección: [Práctica 5.9](./practica-5-9.md).
