---
prev:
  text: "9.5 La forma normal con un tope"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-5
next:
  text: "9.7 Términos sin nombres"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-7
---

# 9.6 El grafo de reducción

La etapa 9.5 siguió una estrategia: en cada término, el redex que elige el orden normal o el
aplicativo, y nada más. El **grafo de reducción** de la sección 6.5 sigue todos: sus nodos son los
términos a los que se llega desde el primero, y sale una flecha por cada redex de cada nodo. La
sección 6.5 lo dibujó a mano, y el ejercicio 6-5-06 armó los sucesores de cada nodo en una lista.
Esta etapa lo calcula. El teorema de Church-Rosser de esa sección dice, sobre el grafo, que dos
términos a los que se llega desde el primero se reducen siempre a un término común. Su primera
consecuencia es que en todo grafo completo hay a lo sumo una forma normal, y es lo que la etapa
comprueba en cada término.

Para el programa, el grafo es una tabla de adyacencia de la sección 4.7, una fila
`(nodo sucesor …)` por nodo, y se arma con el recorrido en anchura de esa sección. La diferencia
con los grafos de 4.7 es que nadie escribe la tabla de antemano: los sucesores de cada nodo se
calculan cuando el recorrido llega a él. Es lo que hizo el ejercicio 4-7-13 con los misioneros y los
caníbales, cuyos estados salían de una función, no de una tabla.

::: actividad Antes de empezar
Con lápiz y papel, sobre el término $(\lambda f.(f\,a)\;\;\lambda x.(\lambda y.y\;x))$:

1. Marcar sus redex, y escribir el término que da reducir cada uno.
2. Seguir reduciendo cada término que apareció, de todas las maneras posibles, hasta que no quede
   ninguno. ¿Cuántos términos distintos hay en total?
3. ¿Son el mismo término $(\lambda y.y\;a)$ y $(\lambda x.x\;a)$?
4. Con $\Omega = (\lambda x.(x\,x)\;\;\lambda x.(x\,x))$, ¿cuántos nodos tiene el grafo? ¿Y con
   $(\lambda x.((x\,x)\,x)\;\;\lambda x.((x\,x)\,x))$?

La respuesta a la pregunta 2 depende de la 3.
:::

## Primero, con las dos estrategias

Con lo que ya hay se puede armar un grafo: desde cada término, los que dan `paso-normal` y
`paso-aplicativo` de la etapa 9.4. El recorrido en anchura del ejemplo 4-7-anchura los junta en una
tabla. Una cola guarda los términos pendientes; el que sale de la cola recibe su fila, con los
términos que lo siguen, y esos entran a la cola. Un término que ya tiene fila no se vuelve a mirar.

::: ejemplo 9-6-grafo El grafo de las dos estrategias
<small>Ejemplo propio del curso, con el término de la cátedra de la colección del capítulo y el del
ejercicio 6-5-06.</small>
:::

- **El bloque** trae las etapas 9.1 a 9.4, `alfa-equivalentes?` del ejercicio 6-4-21 y la cola del
  ejemplo 4-7-anchura: `cola-vacia?`, `frente`, `sin-frente` y `encolados`.
- **`pasos-de-las-estrategias`** da los términos que siguen a `t` con cada estrategia, sin repetir.
  Las dos dan `#f` exactamente en las formas normales, así que basta mirar una. En el término de la
  cátedra, el orden normal reduce el término entero y el aplicativo reduce $(\lambda y.y\;x)$,
  adentro del argumento: dos términos distintos.
- **`filas-en-anchura`** tiene tres casos, como `visitados-en-anchura` de la sección 4.7: la cola
  vacía, y la respuesta son las filas, dadas vuelta; un término que ya tiene fila, que se saltea; y
  un término nuevo, cuya fila `(término siguiente …)` se agrega, mientras sus siguientes entran a la
  cola. La pregunta «¿ya tiene fila?» la hace `assoc`, que busca en una lista de filas la que empieza
  con el término y compara con `equal?`.
- **El término de la cátedra** da seis filas. Dos son $(\lambda y.y\;a)$ y $(\lambda x.x\;a)$, que
  difieren solo en el nombre de la variable ligada: `alfa-equivalentes?` responde `#t`.
- **El término de 6-5-06**, $((\lambda x.x\;\lambda y.(y\,b))\;\;(\lambda z.z\;a))$, da cinco filas,
  y el grafo del ejercicio tiene seis nodos. Falta $((\lambda x.x\;\lambda y.(y\,b))\;\;a)$, el que sale de
  reducir primero el redex de la derecha: ninguna estrategia lo elige, porque las dos empiezan por
  la izquierda.
- **$\Omega$** da una fila, `(Ω Ω)`: su único siguiente es él mismo, y la flecha vuelve al nodo.
  $(\lambda x.a\;\;\Omega)$ da dos: el orden normal llega a $a$, y el aplicativo vuelve al mismo
  término.
- **El último término** renombra en un camino y no en el otro. El orden normal reduce primero el de
  afuera, y la λy tiene que cambiar de nombre porque el argumento tiene a $y$ libre; el aplicativo
  reduce antes $(\lambda z.w\;y)$, que da $w$, y la $y$ desaparece. Las dos filas sin siguientes son
  $\lambda y_1.(w\,y_1)$ y $\lambda y.(w\,y)$.

El recorrido, paso a paso, con $U = (\lambda x.a\;\;\Omega)$. Cada renglón es una llamada a
`filas-en-anchura`:

| Cola de pendientes | Filas hechas, al revés | Qué pasa |
|---|---|---|
| $U$ | ninguna | $U$ no tiene fila: sus siguientes son $a$ y $U$ |
| $a,\ U$ | $(U\;a\;U)$ | $a$ no tiene fila, ni siguientes |
| $U$ | $(a),\ (U\;a\;U)$ | $U$ ya tiene fila: se saltea |
| vacía | $(a),\ (U\;a\;U)$ | la respuesta: las filas dadas vuelta |

El segundo $U$ que entró a la cola es la flecha que vuelve: se anotó en la fila de $U$, pero no se
recorre otra vez. Por eso el recorrido termina aunque el grafo tenga un ciclo.

Para variar el ejemplo, pedir el grafo de $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$, el de la sección
6.5, y contar sus filas.

El ejemplo muestra los tres arreglos que le faltan a esta tabla para ser el grafo de reducción:

1. **Todos los redex.** Las estrategias eligen uno; el grafo sigue cada uno. Por eso faltaba un nodo
   del grafo de 6-5-06.
2. **Los nodos salvo α.** $(\lambda y.y\;a)$ y $(\lambda x.x\;a)$ son el mismo término: tienen que
   ser un solo nodo. Si no, el último término parece tener dos formas normales, y por el teorema de
   Church-Rosser eso no pasa. Las dos son la misma, salvo el nombre.
3. **Un tope.** El recorrido termina solo si se llega a una cantidad finita de términos. Con un
   término que crece en cada paso, la cola no se vacía nunca:

```scheme sin-ejecutar
(grafo-de-las-estrategias '((λ x ((x x) x)) (λ x ((x x) x))))
```

## Los sucesores

Los **sucesores** de un término son los que da un paso β desde él: uno por cada redex, que se reduce
en su lugar, y el resto del término queda como estaba. Se calculan con el mismo molde de `redexes`
de la etapa 9.4, un caso por clase de término:

- una variable no tiene sucesores;
- los sucesores de una abstracción $\lambda x.M$ son $\lambda x.M'$, por cada sucesor $M'$ del
  cuerpo;
- los de una aplicación $(M\;N)$ son, si es un redex, el término que da reducirla; después
  $(M'\;N)$, por cada sucesor $M'$ del operador; y después $(M\;N')$, por cada sucesor $N'$ del
  operando.

Así salen en el orden de `redexes`: el primer sucesor reduce el primer redex de la lista, el segundo
el segundo, y así. Puede pasar que dos redex distintos den el mismo término. En
$(\lambda x.x\;\;(\lambda x.x\;a))$, reducir el de afuera da su argumento, $(\lambda x.x\;a)$, y
reducir el de adentro da $(\lambda x.x\;a)$ también. Son dos pasos distintos, y el término va dos
veces en la lista: dos flechas hasta el mismo nodo. Barendregt y Barendsen definen el grafo así, como
un multigrafo, con una flecha por paso.

## Un nodo por término, salvo α, y un tope de nodos

Para que dos términos α-equivalentes sean un solo nodo, la pregunta «¿ya tiene fila?» se hace con
`alfa-equivalentes?` en lugar de `equal?`: se busca una fila cuyo nodo sea α-equivalente al término.
Un sucesor de una fila puede quedar escrito con otros nombres que la fila de su nodo, como
$(\lambda x.x\;a)$ y $(\lambda y.y\;a)$; el nodo es el mismo.

El tope es, como en la etapa 9.5, la manera de asegurar que el programa termina, pero ahora cuenta
**nodos**: es la mayor cantidad de filas que puede tener la tabla. Antes de armar una fila nueva se
mira si ya hay `tope` filas; si hay, el grafo tiene más nodos que el tope, y la respuesta es el
símbolo `demasiados-nodos`. No es `sin-forma-normal`: el grafo de
$(\lambda x.a\;\;(\lambda x.((x\,x)\,x)\;\;\lambda x.((x\,x)\,x)))$ es infinito, porque el argumento
crece cada vez que se lo reduce, y la forma normal, $a$, está a un paso. Un grafo que entra en el
tope está completo: tiene todos los términos a los que se llega.

En un grafo completo, las **formas normales** son los nodos sin sucesores. El teorema de
Church-Rosser tiene como consecuencia que hay a lo sumo una, y el de normalización, de la sección
6.5, agrega que si hay una, el orden normal llega a ella. Verificar comprueba las dos cosas en cada
grafo completo de las colecciones. No es una demostración, porque mira solo esos grafos, pero sí una
buena prueba del programa: un `sucesores` que olvida un redex, o dos filas α-equivalentes, suelen
dar una forma normal de más o de menos.

## La etapa

::: ejercicio 9-6-01 El grafo de un término chico
★ **(2)** El bloque trae las etapas 9.1 a 9.4, `alfa-equivalentes?` del ejercicio 6-4-21 y la cola
del ejemplo 4-7-anchura. Escribir:

- `sucesores`, que da los términos que da un paso β desde un término, uno por cada redex, en el
  orden de `redexes`: el primero reduce en su lugar el primer redex de la lista, y así. Si dos redex
  dan el mismo término, el término va dos veces;
- `grafo-de-reduccion`, que recibe un término y un tope, y da la tabla de adyacencia de su grafo de
  reducción: una fila `(nodo sucesor …)` por nodo, con los sucesores que da `sucesores`, y la fila del
  término dado primero. Los nodos son los términos a los que se llega desde el término dado en cero o
  más pasos, y dos términos α-equivalentes son un solo nodo: ninguna fila empieza con un término
  α-equivalente al de otra. El tope es la mayor cantidad de nodos: si el grafo tiene más, la
  respuesta es el símbolo `demasiados-nodos`;
- `formas-normales-del-grafo`, que da los nodos de una tabla que no tienen sucesores, en el orden de
  las filas.

```scheme sin-ejecutar
(sucesores '(((λ x x) (λ y (y b))) ((λ z z) a)))
; ⇒ (((λ y (y b)) ((λ z z) a)) (((λ x x) (λ y (y b))) a))
(sucesores '((λ x x) ((λ x x) a)))                 ; ⇒ (((λ x x) a) ((λ x x) a))
(grafo-de-reduccion '((λ x x) ((λ x x) a)) 10)
; ⇒ ((((λ x x) ((λ x x) a)) ((λ x x) a) ((λ x x) a)) (((λ x x) a) a) (a))
(grafo-de-reduccion '((λ x x) ((λ x x) a)) 2)      ; ⇒ demasiados-nodos
(formas-normales-del-grafo (grafo-de-reduccion '((λ x x) ((λ x x) a)) 10))
; ⇒ (a)
```

Verificar compara los sucesores de términos con cero, uno, dos y tres redex, y de las tres
colecciones del capítulo, con los de la referencia, en orden y salvo α. Compara cada grafo con el de
la referencia salvo α, sin mirar el orden de las filas ni el de los sucesores de cada fila, y mira
que la primera fila sea la del término; prueba el borde del tope con grafos de 1, 6 y 10 nodos, y
`demasiados-nodos` con un término que crece y con Y. Y comprueba la consecuencia de Church-Rosser:
en cada grafo completo de las colecciones, a lo sumo una forma normal, la misma que da el orden
normal.

<small>Ejercicio propio del curso: el grafo de reducción de la sección 6.5, que la Unidad 6 de la
cátedra nombra, calculado con la anchura de la sección 4.7.</small>
:::

[Solución del ejercicio 9-6-01](./soluciones-9-6.md#ejercicio-9-6-01)

## El grafo de 6-5-06, calculado

Con el término del ejercicio 6-5-06, `grafo-de-reduccion` da seis filas, ahora con el nodo que las
estrategias no veían:

```scheme sin-ejecutar
(((((λ x x) (λ y (y b))) ((λ z z) a))  ((λ y (y b)) ((λ z z) a))  (((λ x x) (λ y (y b))) a))
 (((λ y (y b)) ((λ z z) a))            (((λ z z) a) b)  ((λ y (y b)) a))
 ((((λ x x) (λ y (y b))) a)            ((λ y (y b)) a))
 ((((λ z z) a) b)                      (a b))
 (((λ y (y b)) a)                      (a b))
 ((a b)))
```

Cada fila es un nodo y cada sucesor una flecha. Numerando las filas en orden, el diagrama sale de la
tabla sin mirar nada más: el nodo $k$ lleva el término de la fila $k$, y de él sale una flecha hasta
el nodo de cada sucesor.

```mermaid
flowchart TB
  n1["$$((\lambda x.x\;\lambda y.(y\,b))\;\;(\lambda z.z\;a))$$"]
  n2["$$(\lambda y.(y\,b)\;\;(\lambda z.z\;a))$$"]
  n3["$$((\lambda x.x\;\lambda y.(y\,b))\;\;a)$$"]
  n4["$$((\lambda z.z\;a)\;\;b)$$"]
  n5["$$(\lambda y.(y\,b)\;\;a)$$"]
  n6["$$(a\,b)$$"]
  n1 --> n2
  n1 --> n3
  n2 --> n4
  n2 --> n5
  n3 --> n5
  n4 --> n6
  n5 --> n6
```

La única forma normal es $(a\,b)$, y todos los caminos tienen tres pasos. El grafo del término de la
cátedra tiene cinco nodos: $(\lambda y.y\;a)$ y $(\lambda x.x\;a)$ son ahora uno solo. Del segundo
nodo salen dos flechas hasta él, porque los dos redex de $(\lambda x.(\lambda y.y\;x)\;\;a)$, el de
afuera y el de adentro, dan el mismo término salvo el nombre:

```mermaid
flowchart TB
  n1["$$(\lambda f.(f\,a)\;\;\lambda x.(\lambda y.y\;x))$$"]
  n2["$$(\lambda x.(\lambda y.y\;x)\;\;a)$$"]
  n3["$$(\lambda f.(f\,a)\;\;\lambda x.x)$$"]
  n4["$$(\lambda y.y\;a)$$"]
  n5["$$a$$"]
  n1 --> n2
  n1 --> n3
  n2 --> n4
  n2 --> n4
  n3 --> n4
  n4 --> n5
```

El término de la sección 6.5, $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$, da los seis nodos que esa
sección dibujó. La práctica 9-6-03 escribe el texto de estos diagramas a partir de la tabla, con la
notación de la cátedra en lugar de las fórmulas.

::: haskell
**Los sucesores con listas por comprensión.** Con un tipo para los términos, cada caso de
`sucesores` es una ecuación, y cada `map` de la versión en Scheme es una lista por comprensión:

```haskell
data Termino = Var String | Abs String Termino | Apl Termino Termino

sucesores :: Termino -> [Termino]
sucesores (Var _)       = []
sucesores (Abs x m)     = [Abs x m' | m' <- sucesores m]
sucesores t@(Apl m n)   = [reducido t | esRedex t]
                       ++ [Apl m' n | m' <- sucesores m]
                       ++ [Apl m n' | n' <- sucesores n]
```

`[reducido t | esRedex t]` es una lista de un elemento si la condición se cumple, y vacía si no: el
`(if (redex? t) (list (reducido t)) '())` de Scheme. La lista es perezosa, así que en Haskell el
grafo entero, aunque sea infinito, se puede escribir como un valor, y el tope se aplica al
recorrerlo.
:::

## Lo que viene

Con esta etapa termina el núcleo del proyecto: los ★ de las secciones 9.1 a 9.6 leen un término de
la cátedra, calculan sus libres y ligadas, sustituyen sin captura, lo reducen en cada orden con un
tope y arman su grafo. La práctica examina los grafos de términos que se aplican a sí mismos, como
pide un ejercicio de Barendregt y Barendsen: cuáles son finitos, cuáles tienen ciclos y cuáles
crecen sin fin; escribe el texto del diagrama de un grafo; y busca en el grafo la reducción más
corta, que a veces no es la de ninguna de las dos estrategias.

Las secciones 9.7 y 9.8, optativas, cambian la representación de los términos: sin nombres, con los
índices de De Bruijn, y con números y primitivas, evaluados por valor.

Ejercicios de esta sección: [Práctica 9.6](./practica-9-6.md).
