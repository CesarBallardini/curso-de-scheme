---
prev:
  text: "6.2 Evaluación diferida"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-2
next:
  text: "6.4 Cálculo lambda: sintaxis"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-4
---

# 6.3 Flujos y listas infinitas

La sección 6.2 armó listas con una promesa en cada resto: los naturales, las potencias de 2,
Fibonacci. Esta sección hace de esa forma una herramienta con nombre, el **flujo**, con sus
selectores y sus funciones de orden superior, como las listas tuvieron las suyas en los capítulos 3
y 5. Un flujo es un par cuyo `cdr` es una promesa, `(cons a (delay resto))`, y no tiene final: no
hay flujo vacío, ni caso base, y por eso cada función sobre flujos se escribe con una sola
cláusula, la del par.

Con los flujos, un programa nombra una sucesión entera (todos los naturales, todos los primos,
todos los turnos de una guardia) y deja para después la pregunta de cuántos elementos hacen falta.
La sección sigue las secciones 7.5 a 7.7 de *Functional Programming: Practice and Theory*, de Bruce
MacLennan, y el apartado 3.5 de *Structure and Interpretation of Computer Programs*, de Abelson y
Sussman, que trata los mismos ejemplos con otra notación.

::: actividad Antes de empezar
La sección 2.3 mostró que `(car (cons 1 (/ 1 0)))` da error en Scheme, aunque el `car` no mire el
segundo elemento. Predecir qué da `(car (cons 1 (delay (/ 1 0))))`. Después, pensar cómo se
escribiría «los múltiplos de 3» como una lista que no termina, y cómo se pedirían sus primeros cinco
elementos sin calcular los demás.
:::

## Un par con la cola demorada

Una lista común no se puede contener a sí misma: `(define unos (cons 1 unos))` pide el valor de
`unos` antes de que exista. MacLennan parte de ese problema: si se supone que la ecuación tiene una
solución, su largo no se puede medir con la definición inductiva de `largo`, que nunca llega a
`'()`. Con una promesa en el `cdr`, la ecuación se resuelve, y el resultado es un flujo.

::: ejemplo 6-3-flujos Un par con la cola demorada
<small>Fuentes: ML-7-ej10, ML-2-ej7, L21-ej19, V-6A, WFM-ej-integracion, SICP-ej-flujos-infinitos.</small>
:::

- **`cabeza` y `cola`.** Son los selectores del flujo, como `car` y `cdr` lo son de la lista. La
  `cabeza` es el `car`; la `cola` fuerza la promesa del `cdr`. Con nombres propios, el código dice
  que trabaja con flujos, y si la representación cambiara, solo cambiarían ellos.
- **`unos`.** Un par cuya cola es la promesa del mismo par. ¿Por qué el segundo elemento es 1? La
  cola fuerza `(delay unos)`, que vale `unos`, el mismo par, y su cabeza es 1. Forzar la cola no
  arma nada nuevo: `(eq? (cola unos) unos)` es `#t`. El flujo infinito de unos ocupa un solo par.
- **`naturales-desde`.** Un generador: el primero es `n`, y el resto es la promesa de los naturales
  desde `n + 1`. A diferencia de `unos`, cada cola arma un par nuevo, una sola vez, cuando se la
  pide. No tiene caso base, y no lo necesita: la recursión está detrás de un `delay`, así que cada
  llamada termina enseguida.
- **`primeros` y `elemento`.** Son el puente con las listas: `(primeros n s)` copia los primeros `n`
  elementos en una lista común, que el intérprete escribe entera, y `(elemento s n)` da el de la
  posición `n`, contando desde 0, como `list-ref`. Las dos se detienen por `n`. El valor de un flujo
  entero no se escribe: sería un número seguido de una promesa. Por eso, en el texto y en las tablas,
  un flujo se mira siempre con `primeros`, `cabeza` o `elemento`.
- **`mapa-flujo`.** Hace lo que `map`: la cabeza transformada, y la promesa de transformar la cola.
  Como los flujos, no tiene caso base. Es la misma definición de la sección 6.2.
- **Lo que se calcula.** En `inversos`, el elemento de la posición 2 es $1/0$. `(elemento inversos
  1)` llega a la posición 1 sin armar el par de la 2, y da $-1$; para llegar a la posición 3, en
  cambio, hay que armar ese par, y `mapa-flujo` calcula su cabeza al armarlo: error. `primeros`
  tiene una sorpresa: `(primeros 2 inversos)` da error, aunque pide dos elementos. El orden
  aplicativo de la sección 6.1 calcula el argumento `(cola s)` antes de la llamada en la que `n` ya
  es 0, y esa cola es el par de la posición 2.

Después de pedir la cola de `unos`, la promesa ya está cumplida, y su valor es el mismo par: el
flujo es un ciclo.

```dot cajas
digraph {
  { rank=same; u p d }
  u [shape=plaintext, label="unos"]
  p [label="<car> 1|<cdr> "]
  d [shape=box, style=dashed, label="cumplida"]
  u -> p [dir=forward]
  p:cdr:c -> d
  d -> p [constraint=false]
}
```

Para probar una variante: definir `dos-tres`, el flujo 2, 3, 2, 3, … con dos pares que se apuntan
uno al otro; pedir `(elemento naturales 100000)` y comparar el tiempo con el de
`(elemento naturales 1000)`; escribir `primeros` de modo que `(primeros 2 inversos)` no dé error.

## Un turnero sin números

Los flujos no son solo de números. Una guardia de fin de semana se reparte por turnos: los días de
la semana se repiten, las personas también, y a cada día le toca la persona que sigue. El calendario
entero de la guardia es un flujo de pares, y las preguntas se hacen sobre ese flujo.

::: ejemplo 6-3-turnos Un turnero sin números
<small>Ejemplo propio.</small>
:::

- **`ciclo`.** Recorre una lista no vacía con un `let` con nombre, `vuelta`, y cuando la lista se
  acaba, vuelve a empezar. Cada elemento se arma con su cola prometida, así que la vuelta siguiente
  se calcula cuando alguien la pide. Con una lista vacía no habría primer elemento, y `vuelta` se
  llamaría a sí misma sin fin: por eso la firma pide una `lista-no-vacia-de`.
- **`emparejar-flujos`.** Arma el par de las dos cabezas y promete el par de las dos colas: es
  `mapa-flujo` con dos flujos, posición por posición. Siete días y tres personas no coinciden: el
  lunes vuelve a tocarle a Ana tres semanas después.
- **`de-fin-de-semana`.** Un **filtro**: si el turno es de sábado o domingo, lo deja, con el resto
  prometido; si no, sigue buscando en la cola, sin armar nada. Como cada semana tiene su sábado, el
  turno siguiente aparece siempre, y la búsqueda termina. Si ningún elemento del flujo cumpliera la condición, el filtro
  no terminaría nunca: en un flujo, «no hay ninguno» no se puede responder.
- **`dia-del-primer-domingo`.** Una **búsqueda**: recorre el flujo hasta encontrar el turno pedido,
  y cuenta los días. Ana tiene el primer domingo, el día 7; Beto, el 14, y Carla, el 21.

El ejemplo no tiene ningún límite: ni cuántas semanas dura la guardia, ni cuántos turnos se
calculan. Lo decide quien pregunta. El filtro y la búsqueda están escritos para este problema; el
ejercicio 6-3-07 escribe `filtrar-flujo`, el filtro con el predicado como argumento, y el ★ 6-3-01,
la búsqueda general. La práctica tiene otros flujos sin números: los lenguajes infinitos, flujos de
palabras armadas con letras (6-3-23 y 6-3-38), los patrones de tejido (6-3-33) y un árbol infinito
de palabras de ceros y unos (6-3-39).

Para probar una variante: agregar una cuarta persona, y ver cuándo le toca a cada una su primer
domingo; armar el flujo de los turnos de Carla; emparejar los turnos con `(ciclo '(manana tarde))`
para repartir también el horario.

## La criba de Eratóstenes

Los primos se pueden encontrar sin dividir por nada que no sea primo. Se escriben los naturales
desde 2; el primero, 2, es primo, y se tachan sus múltiplos. Lo que queda empieza con 3, que es
primo, y se tachan sus múltiplos. Y así. Es la **criba de Eratóstenes**, y con flujos se escribe tal
como se describe: nunca hace falta decir hasta qué número se criba.

::: ejemplo 6-3-criba La criba de Eratóstenes
<small>Fuentes: L21-ej21, 61A-N11, L21-ej17, TFP-ej-criba-total, SICP-ej-flujos-primos.</small>
:::

- **`sin-multiplos`.** Otro filtro, como `de-fin-de-semana`: salta los múltiplos de `p` y deja los
  demás, con el resto prometido.
- **`criba`.** La cabeza del flujo es primo, porque ningún primo menor la divide (si la dividiera, ya
  la habría tachado). La cola es la criba de lo que queda después de tachar sus múltiplos. Cada primo
  nuevo agrega un filtro a la cadena: el flujo que recibe la criba después de 5 es el de los
  naturales desde 6 sin múltiplos de 2, sin múltiplos de 3 y sin múltiplos de 5.

  ```mermaid
  flowchart LR
    N["naturales desde 2"] --> F2["sin múltiplos de 2"]
    F2 --> F3["sin múltiplos de 3"]
    F3 --> F5["sin múltiplos de 5"]
    F5 --> F7["sin múltiplos de 7"]
    F7 --> M["…"]
    N -. cabeza .-> P2((2))
    F2 -. cabeza .-> P3((3))
    F3 -. cabeza .-> P5((5))
    F5 -. cabeza .-> P7((7))
    F7 -. cabeza .-> P11((11))
  ```

- **Por qué la criba avanza.** Para dar el primo siguiente, `sin-multiplos` tiene que encontrar un
  elemento que no sea múltiplo. Que siempre lo haya no sale del código: sale de que hay infinitos
  primos, que Euclides demostró. Si la cadena de filtros dejara de dejar pasar números, la cola de la
  criba no terminaría nunca. Una función sobre flujos que siempre da el elemento siguiente se llama
  **productiva**; la de la criba lo es por un teorema, no por la forma del código.
- **Los primeros n primos.** `(primeros 10 primos)` da los diez primeros, y `(elemento primos 99)`,
  el centésimo, 541. Con listas comunes, hay que adivinar hasta dónde generar: los primos hasta 500
  son 95, y no alcanzan; hasta 600, sí. *Structure and Interpretation of Computer Programs* muestra
  lo mismo con el segundo primo entre 10 000 y 1 000 000: la lista arma el millón de números para
  usar unos pocos, y el flujo, solo los que mira.
- **`primeros-mientras`.** Es el `takeWhile` del recuadro de la sección 5.4, para flujos: copia los
  elementos mientras cumplen el predicado, y se detiene en el primero que no cumple, sin mirar los
  que siguen. Con él, «los primos menores que 60» se escribe sin saber cuántos son.
- **La tubería de la sección 5.6, con flujos.** La suma de los cuadrados impares menores que 1000 es
  la tubería de generar, transformar, cortar y plegar: los impares, sus cuadrados, los que son menores
  que 1000, y la suma. Nadie dice cuántos impares hacen falta, porque el corte está en el valor y no
  en la posición. Con listas, habría que calcular antes que el último impar es 31.

¿Qué plegados tienen sentido sobre un flujo? Ninguno de los de la sección 5.6, aplicado al flujo
entero: `plegar-derecha` y `plegar-izquierda` recorren hasta el final, que no existe, y no terminan.
Un flujo se pliega **después** de cortarlo, con `primeros` o `primeros-mientras`, como en la
tubería. Lo que sí tiene sentido sobre un flujo infinito son los resultados **parciales**: el flujo
de las sumas de los primeros 1, 2, 3, … elementos, que el ejercicio 6-3-13 escribe. La versión
parcial por la derecha, en cambio, no existe: su primer elemento necesitaría el final
(ejercicio 6-3-40).

Para probar una variante: pedir el primo de la posición 500 y comparar el tiempo con el de la
posición 100; pedir los primos entre 1000 y 1100, con `primeros-mientras` y una búsqueda del primero
mayor que 1000; sumar los cubos de los primos menores que 30.

::: ejercicio 6-3-01 Iterar y buscar
★ **(2)** Escribir `iterado`, que recibe una función `f` y un valor `x` y devuelve el flujo $x$,
$f(x)$, $f(f(x))$, …, y `primero-en-flujo`, que recibe un predicado y un flujo infinito y devuelve
el primer elemento que lo cumple. `primero-en-flujo` generaliza la búsqueda de
`dia-del-primer-domingo`: se supone que algún elemento cumple, y si ninguno cumple, la búsqueda no
termina. Con las dos, los naturales de 1 a n son los primeros n iterados del sucesor desde 1, y la
primera potencia de 2 mayor que 1000, una búsqueda entre los iterados del doble. Verificar prueba
también una función que da error, que `iterado` no debe aplicar antes de tiempo, y la raíz cuadrada
de 2 por el método de Newton, con racionales.

<small>Fuentes: MK-ED-1..9, PY-fa17-hw11.find, ML-7.39, ML-7.76, WFM-ej-raiz-newton.</small>
:::

[Solución del ejercicio 6-3-01](./soluciones-6-3.md#ejercicio-6-3-01)

## Flujos definidos a partir de sí mismos

Los naturales de la sección 6.2 eran «0, seguido del sucesor de cada natural». Hay otras ecuaciones
que los describen, y cada una da una definición. Con una operación entre dos flujos, `sumar-flujos`,
la ecuación puede sumar el flujo consigo mismo o con otro.

::: ejemplo 6-3-implicitos Flujos definidos a partir de sí mismos
<small>Fuentes: L21-ej20, TFP-ej-pares-implicitos.</small>
:::

- **`sumar-flujos`.** Suma las cabezas y promete la suma de las colas: es la de la sección 6.2, con
  `cabeza` en lugar de `car`.
- **Los naturales, otra vez.** «0, seguido de la suma de los unos con los naturales»: el elemento
  $k + 1$ es el elemento $k$ más 1. Para dar el segundo natural, la cola suma la cabeza de `unos`
  con la de `naturales`, que ya está: 0 + 1. Para el tercero, suma la segunda cabeza de cada uno,
  que se calculó en el paso anterior. Cada elemento sale del anterior, sin repetir nada, porque las
  promesas recuerdan lo calculado.
- **Las potencias de 2.** «1, seguido de la suma del flujo consigo mismo»: cada potencia es la
  anterior más la anterior. La posición 64 da $2^{64}$, exacto, porque los enteros de Scheme no
  tienen tope.
- **Los pares.** «2, seguido de la suma de un flujo de doses con los pares». La definición usa el
  flujo en el medio de la suma, no en la cola de un `map` como la sección 6.2: lo que importa para
  que funcione es que cada elemento se pueda calcular con los anteriores.

La regla que hace funcionar estas definiciones es la misma en todas: la cabeza está escrita, y cada
elemento de la cola se calcula con elementos de **posiciones anteriores**. Si un elemento dependiera
de sí mismo o de uno posterior, la promesa se forzaría mientras se está cumpliendo, y no habría
valor.

Para probar una variante: definir las potencias de 3 sumando el flujo tres veces; definir los
impares como 1 seguido de la suma de los impares con un flujo de doses; cambiar la cabeza de los
naturales por 5 y ver qué flujo resulta.

### Los factoriales

El factorial cumple una ecuación de la misma forma: $0! = 1$, y $(k+1)! = k! \cdot (k+1)$. Como flujo,
es «1, seguido del producto de los factoriales por los naturales desde 1».

::: ejemplo 6-3-factoriales Los factoriales como flujo
<small>Fuentes: PY-fa19-disc11.factorials-fibs, ST98-PS8-T4.</small>
:::

- **`multiplicar-flujos`.** Es `sumar-flujos` con `*` en lugar de `+`.
- **La definición, paso a paso.** La cabeza, el elemento 0, es 1. La cola fuerza la promesa, que
  calcula `(multiplicar-flujos factoriales (naturales-desde 1))`: un par con el producto de las dos
  cabezas, $1 \cdot 1 = 1$, y la promesa de multiplicar las dos colas. Ese es el elemento 1. Para el
  elemento 2, se fuerza esa promesa, que multiplica la cabeza de la cola de `factoriales`, el
  elemento 1 recién calculado, por la cabeza de la cola de los naturales, 2: $1 \cdot 2 = 2$. Y así,
  cada producto usa el factorial que el paso anterior dejó guardado:

  | Posición $k$ | 0 | 1 | 2 | 3 | 4 | 5 |
  |---|---|---|---|---|---|---|
  | factoriales | 1 | 1 | 2 | 6 | 24 | 120 |
  | naturales desde 1 | 1 | 2 | 3 | 4 | 5 | 6 |
  | producto | 1 | 2 | 6 | 24 | 120 | 720 |

  La fila «producto» es la fila «factoriales» desde la posición 1: eso dice la definición.
- **El mismo valor que antes.** `factorial`, el procedimiento recursivo de la
  [sección 1.8](../capitulo-01-arranque-rapido/seccion-1-8.md), da los mismos números. La diferencia
  está en el trabajo: pedir los primeros 15 factoriales con el procedimiento hace
  $0 + 1 + \cdots + 14 = 105$ multiplicaciones, porque cada uno empieza de cero; el flujo hace una
  por posición, como el factorial iterativo de la
  [sección 3.7](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-7.md), cuyo
  acumulador lleva el producto de los anteriores. El flujo es ese acumulador, con todos sus valores
  a la vista.

Para probar una variante: pedir el factorial de 100 con `elemento` y contar sus cifras; definir el
flujo de los productos $1, 1 \cdot 3, 1 \cdot 3 \cdot 5, \ldots$ de los impares.

::: ejercicio 6-3-02 Fibonacci y dobles factoriales a partir de sí mismos
★ **(2)** Definir `fibonacci`, el flujo 0, 1, 1, 2, 3, 5, … en el que cada elemento es la suma de
los dos anteriores, y `dobles-factoriales`, el flujo de los dobles factoriales: el elemento $k$ es
$k!! = k \cdot (k-2) \cdot (k-4) \cdots$, hasta 2 o 1, con $0!! = 1!! = 1$. Cada uno se define a
partir de sí mismo, con `sumar-flujos` o `multiplicar-flujos`, que el bloque trae. Conviene empezar
por una tabla como la de los factoriales, con una fila para el flujo y otra para lo que se le suma o
multiplica. Verificar prueba posiciones lejanas, que solo salen rápido si cada elemento se calcula
una vez.

<small>Fuentes: FT98-Q2-3, ML-7-ej6, ML-7.70.</small>
:::

[Solución del ejercicio 6-3-02](./soluciones-6-3.md#ejercicio-6-3-02)

## Una secuencia como función de la posición

Hay otra manera de tener una sucesión infinita sin guardarla: la **función** que da el elemento de
cada posición. MacLennan la llama la función que enumera la sucesión, y con ella la sucesión es un
procedimiento de un argumento. Es la secuencia del ejercicio 6-2-05, sin el largo.

::: ejemplo 6-3-secuencias Una secuencia infinita como función de los naturales
<small>Fuentes: ML-7-ej4.</small>
:::

- **La secuencia es la función.** Los naturales son la identidad, y los cuadrados, `(lambda (i) (* i
  i))`. El elemento de la posición 1000 es una aplicación, sin recorrer las 999 anteriores, a
  diferencia de `elemento` sobre un flujo.
- **Las operaciones.** El resto de la secuencia es la función que mira una posición más adelante;
  `antepuesta` agrega un elemento en la posición 0 y corre los demás; el mapa es la composición de
  la sección 5.5. Cada una devuelve una `lambda`, y ninguna calcula ningún elemento.
- **Los primos.** `primo-en` busca el primo de la posición `i` desde 2, probando cada número con
  `primo?`. Cada pedido empieza de cero: pedir los primeros diez prueba 2 diez veces, 3 nueve veces,
  y así. El flujo de la criba, en cambio, calcula cada primo una vez y lo guarda.

Las dos representaciones se complementan. La función de la posición sirve cuando el elemento $i$ se
calcula directamente a partir de $i$, como los cuadrados: el acceso es inmediato, y nada se guarda.
El flujo sirve cuando cada elemento sale de los anteriores, como los primos, los factoriales o
Fibonacci: recorrer es más lento que aplicar, pero lo calculado se comparte.

Para probar una variante: escribir los factoriales como función de la posición y comparar
`(primeros-de-secuencia 20 …)` con `(primeros 20 factoriales)`; pedir `(primo-en 300)` y comparar el
tiempo con el de `(elemento primos 300)` de la criba, pedido dos veces.

::: haskell
**En Haskell, las listas ya son flujos.** Como el lenguaje es perezoso, una lista se calcula a medida
que se la mira, y las listas infinitas se escriben con las mismas funciones que las finitas:

```haskell
take 10 [1 ..]                    -- [1,2,3,4,5,6,7,8,9,10]
take 5 (iterate (* 2) 1)          -- [1,2,4,8,16]
take 4 (cycle ["ana", "beto"])    -- ["ana","beto","ana","beto"]
take 2 (zip (cycle "LM") (cycle ["ana", "beto"]))  -- [('L',"ana"),('M',"beto")]

fibonacci :: [Integer]
fibonacci = 0 : 1 : zipWith (+) fibonacci (tail fibonacci)

factoriales :: [Integer]
factoriales = 1 : zipWith (*) factoriales [1 ..]
```

`iterate` es `iterado`, `cycle` es `ciclo`, `zip` es `emparejar-flujos`, y `zipWith (+)` es
`sumar-flujos`. Las **listas por comprensión** de la sección 5.4 también pueden ser infinitas, y se
cortan con `take` o `takeWhile`:

```haskell
take 5 [x * x | x <- [1 ..], odd x]          -- [1,9,25,49,81]
take 4 [n | n <- [1 ..], n `mod` 7 == 0]     -- [7,14,21,28]
takeWhile (<= 150) [k * k | k <- [8 ..]]     -- [64,81,100,121,144]

primos :: [Integer]
primos = criba [2 ..]
  where criba (p : resto) = p : criba [n | n <- resto, n `mod` p /= 0]

takeWhile (< 30) primos                      -- [2,3,5,7,11,13,17,19,23,29]
```

La criba es la del ejemplo: cada comprensión es un `sin-multiplos`. Una comprensión infinita con una
condición que nadie cumple no termina, como el filtro de un flujo: `take 1 [n | n <- [1 ..], n < 0]`
es $\bot$.

**En ML**, que es estricto, una sucesión perezosa se escribe a mano, como en Scheme. OCaml trae el
tipo `Seq.t`, cuyas colas son funciones sin argumentos (como las de la sección 6.2: no guardan el
valor), con `Seq.take`, `Seq.map`, `Seq.filter` e `Seq.iterate`.
:::

## Para ir más lejos

Los dos ejemplos de esta parte son optativos, y no cuentan en el tiempo de lectura de la semana.

### Hasta la primera solución

La búsqueda de las ocho reinas de la sección 5.9 devuelve la **lista de éxitos**: todas las
soluciones, aunque se pida solo la primera. `(car (reinas 8))` construye las 92 para quedarse con
una. Si la lista de éxitos es un flujo, que puede terminar en `'()` cuando no hay más soluciones, la
misma búsqueda calcula solo lo que se mira.

::: ejemplo 6-3-primera-solucion Hasta la primera solución
<small>Ejemplo propio, sobre las reinas de la sección 5.9.</small>
:::

- **Un flujo que puede terminar.** Las soluciones de un tablero son finitas, y puede no haber
  ninguna, como en el de 3 por 3. El flujo de éxitos es `'()` o un par con la cola prometida, como
  `por-colas` del ejercicio 6-2-01. `flujo-de-lista` convierte una lista en un flujo así.
- **`concatenado-diferido`.** El `append` de dos flujos, con el segundo prometido: lo fuerza recién
  cuando el primero se acaba. Si nadie llega al final del primero, el segundo no se calcula.
- **`mapeo-aplanado-flujo`.** El `mapeo-aplanado` de la sección 5.2, con `concatenado-diferido`: lo
  que producen los elementos que siguen queda prometido.
- **`colocaciones-perezosas`.** Es `colocaciones` de la sección 5.9 palabra por palabra, salvo que
  el filtro de las colocaciones seguras se aplica a las extensiones de cada colocación (una lista de
  a lo sumo `n`), y el aplanado es perezoso. Pedir la primera colocación de `k` columnas pide la
  primera de `k − 1`, la extiende y filtra; si ninguna extensión es segura, recién entonces pide la
  segunda de `k − 1`. La búsqueda recorre el árbol de colocaciones en profundidad, y se detiene en
  la primera hoja que es solución.

El orden de las soluciones es el de la sección 5.9, y la primera es la misma: `(4 2 7 3 6 8 5 1)`.
La diferencia está en el trabajo. Para las 92 soluciones, la búsqueda pregunta 15 720 veces si una
reina está segura; para la primera, con el flujo, 904. Las cuentas no salen del programa, que no
puede contar su propio trabajo sin efectos: salen de contar las llamadas a `segura?` con un contador
agregado fuera del curso.

Para probar una variante: pedir la primera solución de 12 reinas; pedir las dos primeras de 8 con
`(cabeza (cola …))`; contar todas las soluciones de 6 reinas recorriendo el flujo hasta `'()`.

### La función de Ackermann, fila por fila

La función de Ackermann del ejercicio 6-1-08 crece tan rápido que su recursión, escrita como en sus
ecuaciones, repite cálculos sin fin: $A(3,3)$ hace unas dos mil quinientas llamadas. Las ecuaciones,
leídas con el primer argumento fijo, describen **filas**: la fila $m$ es el flujo $A(m,0), A(m,1),
A(m,2), \ldots$, y cada fila se calcula a partir de la anterior.

::: ejemplo 6-3-ackermann La función de Ackermann como flujo de filas
<small>Ejemplo propio. Véanse TLS-A y TFP-ej-ackermann, en el ejercicio 6-1-08.</small>
:::

- **La fila 0.** $A(0,n) = n + 1$: los naturales desde 1.
- **La fila siguiente.** Las ecuaciones dicen $A(m+1,0) = A(m,1)$ y
  $A(m+1,n) = A(m, A(m+1,n-1))$. Con la fila $m$ a mano, la fila $m+1$ empieza en el elemento 1 de
  la fila $m$, y cada elemento siguiente es el elemento de la fila $m$ en la **posición** que da el
  anterior. `fila-siguiente` es un generador con ese anterior como argumento.
- **Las filas, un flujo de flujos.** «La fila 0, y después la siguiente de cada fila»: la misma forma
  que los naturales de la sección 6.2, con `fila-siguiente` en lugar del sucesor. Cada elemento de
  `filas` es un flujo.
- **Lo que se comparte.** Cada fila se arma una vez, y sus elementos se calculan una vez: pedir
  $A(3,3)$ y después $A(3,4)$ reusa todo lo que el primer pedido dejó cumplido en las filas 0 a 3.

| $m \backslash n$ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | 5 |
| 1 | 2 | 3 | 4 | 5 | 6 |
| 2 | 3 | 5 | 7 | 9 | 11 |
| 3 | 5 | 13 | 29 | 61 | 125 |

La fila 4 está fuera de alcance. Empieza en $A(4,0) = A(3,1) = 13$, pero su segundo elemento es
$A(3,13) = 65\,533$, y para llegar a la posición 13 de la fila 3 hay que recorrer la fila 2 hasta la
posición 32 765, cada uno de cuyos elementos recorre la fila 1 desde el principio: unos mil millones
de pasos. $A(4,2)$ tiene 19 729 cifras. Recordar lo calculado ahorra repeticiones, pero no cambia
cuán grandes son los números, y aquí todo se cuenta sumando de a uno.

La función que el ejercicio 2-5-29 escribe con recursión es una variante con otras ecuaciones, y el
ejercicio 5-8-21 la generaliza como una escalera de funciones que repiten la anterior: la suma, el
producto, la potencia. Cada fila de esta tabla es un peldaño de esa escalera.

Para probar una variante: pedir la fila 3 hasta la posición 8 y comparar con $2^{n+3} - 3$; pedir
$A(4,0)$.

## Lo que viene

La sección 6.4 empieza la segunda mitad del capítulo, el **cálculo lambda**: un lenguaje con solo
variables, funciones de un parámetro y aplicaciones, en el que las promesas, los flujos y los
números se escriben con funciones. Sus términos se escriben en la notación de la cátedra,
$\lambda x.M$ y $(M\,N)$, y también como listas de Scheme.

Ejercicios de esta sección: [Práctica 6.3](./practica-6-3.md).
