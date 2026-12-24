---
search: false
---

# Soluciones de la sección 9.6

Soluciones de los ejercicios de la sección «[9.6 El grafo de reducción](./seccion-9-6.md)» del
[capítulo 9](./index.md): el ★ del texto y los de su [práctica](./practica-9-6.md), en el orden de
la práctica.

## Ejercicio 9-6-01 — El grafo de un término chico {#ejercicio-9-6-01}

**Ejemplos primero.** Con los términos de la sección:

| Llamada | Valor |
|---|---|
| `(sucesores 'x)` | `()` |
| `(sucesores '((λ x x) (λ y y)))` | `((λ y y))` |
| `(sucesores '(((λ x x) (λ y (y b))) ((λ z z) a)))` | `(((λ y (y b)) ((λ z z) a)) (((λ x x) (λ y (y b))) a))` |
| `(sucesores '((λ x x) ((λ x x) a)))` | `(((λ x x) a) ((λ x x) a))` |
| `(sucesores '(λ x ((λ y (y x)) (λ z z))))` | `((λ x ((λ z z) x)))` |
| `(grafo-de-reduccion '((λ x x) ((λ x x) a)) 10)` | `((((λ x x) ((λ x x) a)) ((λ x x) a) ((λ x x) a)) (((λ x x) a) a) (a))` |
| `(grafo-de-reduccion '((λ x x) ((λ x x) a)) 3)` | la misma tabla: tres nodos |
| `(grafo-de-reduccion '((λ x x) ((λ x x) a)) 2)` | `demasiados-nodos` |
| `(formas-normales-del-grafo '((a b c) (b) (c)))` | `(b c)` |

**Los casos de `sucesores`.** Salen de la forma del término, como en `redexes`:

- una variable: ningún sucesor;
- una abstracción: los sucesores del cuerpo, cada uno con la λ de vuelta;
- una aplicación: el término que da reducirla, si es un redex; los sucesores del operador, cada uno
  con el operando de vuelta; y los del operando, cada uno con el operador de vuelta.

**El diseño en cuatro pasos**, con $(\lambda x.(\lambda y.(y\,x)\;\;\lambda z.z))$:

1. El resultado esperado es `((λ x ((λ z z) x)))`: un solo redex, adentro del cuerpo.
2. Es una abstracción, y su cuerpo es `((λ y (y x)) (λ z z))`.
3. Se supone que `sucesores` ya da los del cuerpo: `(((λ z z) x))`.
4. Cada uno vuelve a tener la λx adelante: `map` con
   `(lambda (cuerpo) (crea-abstraccion (parametro-de t) cuerpo))`.

En una aplicación, las tres listas se juntan con `append`, en el orden de `redexes`: primero el
término entero, después el operador, después el operando.

**Una versión intermedia que falla.** Con la lista de `redexes` de la etapa 9.4 a mano, la idea
natural es reducir cada redex y poner el resultado donde estaba, buscándolo con `equal?`:

```scheme sin-ejecutar
(define (cambiado r n t)
  (cond ((equal? t r) n)
        ((pair? t) (map (lambda (u) (cambiado r n u)) t))
        (else t)))
(define (sucesores t)
  (map (lambda (r) (cambiado r (reducido r) t)) (redexes t)))
```

Con $((\lambda y.y\;a)\;\;(\lambda y.y\;a))$, los dos redex son iguales, y `cambiado` reemplaza los
dos a la vez: da `(a a)` dos veces, en lugar de `(a ((λ y y) a))` y `(((λ y y) a) a)`. Un redex no
es solo un término: es un término **en un lugar**. La recursión de arriba lleva el lugar sin
nombrarlo: cada `map` sabe en qué parte está.

**`grafo-de-reduccion`.** Es `filas-en-anchura` del ejemplo 9-6-grafo con tres cambios: `sucesores`
en lugar de `pasos-de-las-estrategias`; `fila-de`, que busca la fila con `alfa-equivalentes?`, en
lugar de `assoc`; y un contador de filas, `cuantas`, con un caso más, antes de armar una fila nueva:
si ya hay `tope`, la respuesta es `demasiados-nodos`. El caso del tope va después del que saltea los
términos que ya tienen fila: un término repetido no es un nodo nuevo, y no cuenta.

**Otra versión intermedia que falla.** Poner el caso del tope primero, antes de mirar si el término
ya tiene fila. Con el término de 6-5-06 y tope 6, cuando se arma la sexta fila, la de `(a b)`, la
cola todavía tiene una segunda copia de `(a b)`, que llegó por el otro camino; la primera pregunta
ve seis filas y responde `demasiados-nodos`, aunque el grafo, de seis nodos, entraba.

**`formas-normales-del-grafo`.** Un recorrido de la tabla que se queda con el nodo de cada fila sin
sucesores: `(null? (cdr fila))`.

::: solucion 9-6-01
:::

**Las ambigüedades.** Tres, que el enunciado fija:

- **Qué es el tope.** Podría ser la cantidad de pasos desde el término, como en la etapa 9.5, o la
  cantidad de nodos. El enunciado dice nodos, que es lo que limita el trabajo de armar la tabla. Con
  tope `n`, un grafo de `n` nodos entra; uno de `n + 1`, no.
- **Qué responde cuando no entra.** No `sin-forma-normal`: un grafo infinito puede tener forma
  normal, como el de $(\lambda x.a\;\;(\lambda x.((x\,x)\,x)\;\;\lambda x.((x\,x)\,x)))$. El símbolo
  `demasiados-nodos` dice lo que pasó, nada más.
- **Qué pasa con dos redex que dan el mismo término.** El término va dos veces en `sucesores`, y
  dos veces en la fila: son dos pasos distintos. Barendregt y Barendsen definen el grafo como un
  multigrafo, con una flecha por paso.

**Lo que Verificar no ve.** Los sucesores se comparan en orden, salvo α. Las tablas se comparan salvo
α, sin mirar el orden de las filas (salvo que la primera sea la del término) ni el de los sucesores
de cada fila, que se comparan como conjuntos: una solución que no repite un sucesor en la fila, o
que escribe cada sucesor como el nodo de su fila, pasa. Verificar no ve si el recorrido es en
anchura: un recorrido en profundidad da la misma tabla, con otro orden de filas, y es correcto, como
muestra la segunda de las otras soluciones.

**Otras soluciones.** `sucesores` contando redex: el sucesor número $k$ reduce el redex número $k$ de
`redexes`. `reducido-el` baja por el término sabiendo cuántos redex tiene el operador, con
`cantidad-de-redex` de la etapa 9.4: si $k$ es menor, el redex está en el operador; si no, en el
operando, con $k$ menos los del operador. Recorre el término una vez por redex, y cuenta los redex
de cada operador en cada bajada.

::: solucion 9-6-01 el-redex-numero-k
:::

El grafo en profundidad, como `4-7-profundidad`: visitar un nodo es armar su fila y después visitar
sus sucesores, uno por uno, pasando las filas hechas de una visita a la siguiente. Si se llega al
tope, el símbolo pasa sin cambios hasta el final. La fila del término es la primera que se arma.

::: solucion 9-6-01 en-profundidad
:::

**Referencias.** El grafo de reducción es el de la sección 6.5 y el ejercicio 6-5-06; Barendregt y
Barendsen lo definen en el capítulo 4 de *Introduction to Lambda Calculus* (definición 4.20), con
los términos salvo α. El recorrido es el de la sección 4.7, sobre un grafo implícito como el del
ejercicio 4-7-13.

## Ejercicio 9-6-03 — El grafo como diagrama {#ejercicio-9-6-03}

**Ejemplos primero.** Con la tabla de $\Omega$, `(((λ x (x x)) (λ x (x x))) ((λ x (x x)) (λ x (x x))))`:

| Llamada | Valor |
|---|---|
| `(numero-de-nodo '((λ y (y y)) (λ y (y y))) tabla)` | `1` |
| `(numero-de-nodo 'a tabla)` | `#f` |
| `(lineas-mermaid tabla)` | `("flowchart TB" "n1[\"(λx.(x x) λx.(x x))\"]" "n1 --> n1")` |

**Los casos.** `numero-de-nodo` recorre las filas con un contador, como `posicion` del ejemplo
1-8-posicion, pero desde 1: la tabla vacía da `#f`; una fila cuyo nodo es α-equivalente da el
contador; si no, la siguiente, con el contador más uno. Las líneas de los nodos se arman con otro
contador, que da el número de cada fila. Las de las flechas, con el mismo contador para la fila de
salida, y `numero-de-nodo` sobre la tabla **entera** para la de llegada.

**El diseño en cuatro pasos**, con `lineas-de-flechas` y la tabla de 6-5-06:

1. El resultado esperado son las siete flechas, `"n1 --> n2"` … `"n5 --> n6"`.
2. La primera fila tiene dos sucesores, y el resto de la tabla, cinco filas.
3. Se supone que `lineas-de-flechas` ya da las flechas de las otras cinco, desde el número 2:
   `("n2 --> n4" "n2 --> n5" "n3 --> n5" "n4 --> n6" "n5 --> n6")`.
4. Se agregan adelante las de la primera fila, una por sucesor, con `map`.

**Una versión intermedia que falla.** Buscar el número del sucesor en `filas`, la parte de la tabla
que le queda a la recursión, en lugar de la tabla entera. Los números se cuentan entonces desde la
fila actual: en la tabla de 6-5-06, la segunda fila da `"n2 --> n3"` en lugar de `"n2 --> n4"`. Y
una flecha hacia una fila anterior, como las de un ciclo de dos nodos, no encuentra ninguna:
`numero-de-nodo` da `#f`, y `number->string` de `#f` es un error. Por eso `lineas-de-flechas` lleva
dos tablas: la que recorre y la entera.

::: solucion 9-6-03
:::

Con la tabla de 6-5-06, `texto-mermaid` da un texto que Mermaid dibuja tal cual:

```mermaid
flowchart TB
n1["((λx.x λy.(y b)) (λz.z a))"]
n2["(λy.(y b) (λz.z a))"]
n3["((λx.x λy.(y b)) a)"]
n4["((λz.z a) b)"]
n5["(λy.(y b) a)"]
n6["(a b)"]
n1 --> n2
n1 --> n3
n2 --> n4
n2 --> n5
n3 --> n5
n4 --> n6
n5 --> n6
```

**Las ambigüedades.** El enunciado fija el formato letra por letra, porque Verificar compara cadenas:
`flowchart TB`, los nombres `n1`, `n2`, …, las comillas del texto y los espacios alrededor de `-->`.
Un sucesor que aparece dos veces en una fila da dos flechas iguales: Mermaid dibuja las dos.

**Lo que Verificar no ve.** Las pruebas usan tablas escritas en ellas, no las de
`grafo-de-reduccion`: así el resultado no depende del orden en que otra versión de la etapa arme las
filas. No ve si el texto, pegado en un diagrama de Mermaid, se dibuja bien: eso se ve copiándolo en
un bloque `mermaid`, como el de arriba. Un texto con comillas adentro rompería la etiqueta, pero
`texto-del-termino` no las escribe nunca.

**Otras soluciones.** Con los números de las filas en una lista y `map` sobre ella: `list-ref` da la
fila de cada número. Cada `list-ref` recorre la tabla desde el principio, así que es más lenta con
tablas largas, pero cada línea se arma de una vez.

::: solucion 9-6-03 con-los-numeros
:::

**Referencias.** Ejercicio propio del curso. Los diagramas de Mermaid de la sección 6.5 se
escribieron a mano; los de la sección 9.6 salen de las tablas de `grafo-de-reduccion`, con
fórmulas de KaTeX en lugar de `texto-del-termino`.

## Ejercicio 9-6-04 — La reducción más corta {#ejercicio-9-6-04}

**Ejemplos primero.** Con $(\lambda x.(x\,x)\;\;(\lambda y.y\;a))$, cuyo grafo tiene seis nodos:

| Camino | Pasos |
|---|---|
| orden normal: copiar, y reducir cada copia | 3 |
| orden aplicativo: reducir el argumento, y copiarlo | 2 |
| la reducción más corta | 2 |

**Los casos.** Los de `mas-corto-desde` del ejemplo 4-7-anchura, con una cola de caminos guardados
al revés: la cola vacía, y no hay forma normal; el primer camino termina en un nodo sin sucesores, y
es la respuesta, dado vuelta; si no, se lo extiende con cada sucesor de su último nodo que no esté
ya en el camino, y los caminos nuevos van al final de la cola. Como los caminos salen de la cola de
menos pasos a más, el primero que llega es uno de los más cortos.

**El diseño.** Tres cambios respecto de 4.7: los sucesores de un nodo son los de su fila, que se
busca salvo α con `fila-de`; «ya está en el camino» se pregunta con `pertenece-salvo-alfa?`, y no con
`memq`; y el destino no es un nodo dado, sino cualquiera sin sucesores. `menor-cantidad-de-pasos` es
el largo de esa reducción menos uno.

**Una versión intermedia que falla.** Agregar los caminos nuevos adelante de la cola, con `append`
al revés: es un recorrido en profundidad, y el primer camino que llega no es el más corto. En la
tabla `((a b c) (b d) (c e) (d e) (e))` da `(a b d e)`, de tres pasos, en lugar de `(a c e)`.

::: solucion 9-6-04
:::

**La tabla.** El contexto de la tabla calcula lo mismo sin la tabla de adyacencia, por niveles: el
nivel 0 es el término; el nivel $k + 1$, los sucesores de los del nivel $k$ que no aparecieron antes,
salvo α. La respuesta es el primer nivel que tiene una forma normal.

**Las ambigüedades.** Puede haber más de una reducción con la menor cantidad de pasos: en el grafo
de 6-5-06, los tres caminos tienen tres. El enunciado pide una cualquiera.

**Lo que Verificar no ve.** Cada reducción se comprueba por sus propiedades, no contra una lista
fija: empieza en el primer nodo, cada término es, salvo α, un sucesor del anterior en la tabla, el
último no tiene sucesores, y su largo es la menor cantidad de pasos más uno. Las tablas que reciben
las funciones las arma la referencia, así que no dependen de la versión de la etapa que esté en el
bloque.

**Otras soluciones.** `menor-cantidad-de-pasos` por niveles, como el contexto de la tabla pero sobre
la tabla de adyacencia: no arma caminos, solo cuenta los niveles, y cada nodo se mira una sola vez.

::: solucion 9-6-04 por-niveles
:::

**Referencias.** Ejercicio propio del curso. El teorema de normalización dice que el orden normal
llega a la forma normal si existe, pero no que llegue por el camino más corto: la tabla muestra un
término donde ninguna de las dos estrategias lo hace. Encontrar siempre una estrategia con la menor
cantidad de pasos es un problema conocido del cálculo lambda, el de la reducción óptima, que el
curso no trata.

## Ejercicio 9-6-02 — Grafos de términos autoaplicados {#ejercicio-9-6-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(con-ciclo? '((a b) (b c) (c a)))` | `#t` |
| `(con-ciclo? '((a b) (b c) (c d) (d b) (e)))` | `#t`: el ciclo `b c d` no pasa por `a` |
| `(con-ciclo? '((a b c) (b c) (c)))` | `#f` |
| `(clase-del-grafo '(((λ x x) (λ y (y b))) ((λ z z) a)) 10)` | `termina-siempre` |
| `(clase-del-grafo '(((λ x x) (λ y (y b))) ((λ z z) a)) 5)` | `demasiados-nodos` |
| `(clase-del-grafo '((λ x (x x)) (λ x (x x))) 10)` | `sin-forma-normal` |

**Los casos de `con-ciclo?`.** Un nodo está en un ciclo si se llega a él desde sus propios
sucesores. Para cada fila, se recorren en anchura los nodos alcanzables desde sus sucesores, como en
`recorrido-en-anchura` de la sección 4.7, y se pregunta si el nodo de la fila está entre ellos. Hay
un ciclo si alguna fila cumple.

**Una versión intermedia que falla.** Preguntar solo por la primera fila: con
`((a b) (b c) (c d) (d b) (e))`, `a` no vuelve a sí mismo, pero hay un ciclo entre `b`, `c` y `d`.
Un grafo de reducción tiene el mismo problema: en $(\lambda x.a\;\;\Omega)$ el primer nodo sí vuelve,
pero en uno más largo el ciclo puede estar más adelante.

**`clase-del-grafo`.** El orden de las preguntas importa. Primero, si el grafo entró en el tope;
después, si tiene forma normal; y solo entonces, si tiene un ciclo. Al revés, $\Omega$, que tiene un
ciclo y no tiene forma normal, daría `puede-no-terminar`.

::: solucion 9-6-02
:::

**Por qué cuatro clases.** En un grafo finito sin ciclos, todo camino termina, porque no puede pasar
dos veces por el mismo nodo: toda reducción llega a la forma normal, que es una sola. Con un ciclo,
alguna reducción da vueltas para siempre, aunque otra llegue, como en $(\lambda x.a\;\;\Omega)$. Y
un grafo finito sin forma normal tiene siempre un ciclo: desde cada nodo sale una flecha, y con
finitos nodos alguna vuelve. Las cuatro clases de la tabla, en cambio, dependen de si el grafo es
infinito, algo que el programa no puede decidir con un tope.

**Las ambigüedades.** Una tabla con un ciclo puede no tener ningún nodo sin sucesores, como la de
$\Omega$: `con-ciclo?` responde `#t` igual. Y un lazo, una flecha de un nodo a sí mismo, es un ciclo
de una flecha.

**Lo que Verificar no ve.** `con-ciclo?` se prueba con tablas completas: si un sucesor no tuviera
fila, `fila-de` daría `#f`, y `cdr` de `#f` sería un error. Las tablas de `clase-del-grafo` salen de
`grafo-de-reduccion` del bloque. Verificar no corrige la tabla de clasificación, que se corrige al
elegir cada opción.

**Otras soluciones.** Podando: un nodo sin sucesores no está en ningún ciclo, así que se lo quita, con
las flechas que llegan a él, y se repite. Si la tabla se vacía, no había ciclo; si en algún momento
todos los nodos que quedan tienen sucesores, se puede andar por ellos para siempre. La recursión no
es estructural, pero cada vuelta quita al menos una fila.

::: solucion 9-6-02 podando
:::

**Referencias.** El ejercicio 4.6 de Barendregt y Barendsen, que atribuyen a Corrado Böhm, examina
$HIH$ con $H = \lambda x.\lambda y.((x\;\lambda z.((y\,z)\,y))\;x)$, $LLI$ con
$L = \lambda x.\lambda y.((x\;(y\,y))\;x)$ y $QIQ$ con
$Q = \lambda x.\lambda y.((((x\,y)\;I)\;x)\;y)$, donde $I = \lambda x.x$. Con `clase-del-grafo`, el
grafo de $QIQ$ tiene 13 nodos y una forma normal, y los de $HIH$ y $LLI$ pasan de 40 nodos: decidir
qué forma tienen es el ejercicio del libro. La tabla usa términos propios del mismo estilo.
