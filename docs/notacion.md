# Notación del curso

Esta página reúne las notaciones que usa el curso para valores, estructuras de datos, firmas, costos y
términos del cálculo lambda. Cada capítulo las presenta cuando las necesita; aquí quedan juntas para
consultarlas.

## Valores

El valor de una expresión se escribe con una flecha doble: `E ⇒ v` se lee «la expresión `E` vale
`v`». Es lo que muestra el botón **Ejecutar** debajo de cada bloque, una línea por forma.

```scheme sin-ejecutar
(+ 1 2)          ; ⇒ 3
(list 1 2 3)     ; ⇒ (1 2 3)
```

En una evaluación escrita paso a paso, el signo `=` entre dos líneas dice que las dos expresiones
valen lo mismo; `⇒` queda para el valor que escribe el intérprete (secciones 1.1 y 2.6).

```text
(* 2 (+ 5 6))
= (* 2 11)
= 22
```

## Cajas y punteros

Un par se dibuja como una caja partida en dos mitades: la izquierda guarda el `car` y la derecha el
`cdr`. Un dato simple, como un número o un símbolo, se escribe dentro de su mitad; un par se señala con
una flecha que sale del centro de la mitad, marcado con un punto. La lista vacía, `'()`, también se
señala desde el centro de su mitad, que queda vacía: un trazo corto baja hasta el símbolo ⏚, como la
conexión a tierra de un circuito. Ahí termina la cadena.

El par `(1 . 2)` es una sola caja con un dato en cada mitad:

```dot cajas
digraph {
  par [label="<car> 1|<cdr> 2"]
}
```

La lista `(1 2 3)` es una cadena de tres pares: el `cdr` de cada uno señala el siguiente, y el del
último señala la lista vacía.

```dot cajas
digraph {
  { rank=same; p1 p2 p3 }
  p1 [label="<car> 1|<cdr> "]
  p2 [label="<car> 2|<cdr> "]
  p3 [label="<car> 3|<cdr> ⏚"]
  p1:cdr:c -> p2
  p2:cdr:c -> p3
}
```

En la lista `((1 2) 3)` el primer elemento es otra lista: el `car` del primer par la señala con una
flecha hacia abajo.

```dot cajas
digraph {
  { rank=same; a1 a2 }
  { rank=same; b1 b2 }
  a1 [label="<car> |<cdr> "]
  a2 [label="<car> 3|<cdr> ⏚"]
  b1 [label="<car> 1|<cdr> "]
  b2 [label="<car> 2|<cdr> ⏚"]
  a1:cdr:c -> a2
  a1:car:c -> b1
  b1:cdr:c -> b2
}
```

La lista vacía puede estar también en un `car`: la lista `(() 1)` tiene dos elementos, y el primero es
la lista vacía.

```dot cajas
digraph {
  { rank=same; p1 p2 }
  p1 [label="<car> ⏚|<cdr> "]
  p2 [label="<car> 1|<cdr> ⏚"]
  p1:cdr:c -> p2
}
```

Un procedimiento que recorre una lista avanza por los `cdr` hasta encontrar ⏚. Por ejemplo, el largo de
una lista:

```mermaid
flowchart TD
  P{"¿la lista es ⏚?"}
  P -->|sí| V["el largo es 0"]
  P -->|no| R["1 + el largo del cdr"]
  R --> P
```

## Firmas

Una **firma** dice qué tipo de dato recibe un procedimiento y qué tipo devuelve, en un comentario
sobre su definición (sección 2.4):

```scheme sin-ejecutar
; firma: numero numero -> booleano
(define (suficiente? estimacion x)
  ...)
```

Los tipos se escriben en castellano, en singular y sin tildes:

| Tipo | Sus valores |
|---|---|
| `numero` | los números |
| `entero` | los enteros |
| `racional` | los números racionales exactos, como `3/4` |
| `natural` | los enteros exactos desde 0 |
| `natural-positivo` | los enteros exactos desde 1 (sección 5.2) |
| `booleano` | `#t` y `#f` |
| `cadena`, `caracter`, `simbolo` | las cadenas, los caracteres y los símbolos |
| `valor` | cualquier valor de Scheme (sección 3.1) |
| `atomo` | lo que no es un par: números, booleanos, caracteres, cadenas, símbolos y la lista vacía (ejercicio 1-6-14, que define `atomo?`, y sección 1.8) |
| `(lista-de t)` | las listas cuyos elementos son de tipo `t` |
| `(lista-no-vacia-de t)` | las listas de `t` con al menos un elemento (sección 3.4) |
| `(lista t u …)` | las listas de largo fijo con un `t` primero, un `u` después, y así: `(lista simbolo natural entero)` es una lista de tres elementos, un símbolo, un natural y un entero, como las filas de la tabla de posiciones del ejercicio 8-5-02 |
| `(vector-de t)` | los vectores cuyos elementos son de tipo `t` (sección 3.4) |
| `(par-de t u)` | los pares con un `t` en el `car` y un `u` en el `cdr` |
| `(o-falso t)` | un valor de tipo `t`, o `#f` cuando no hay ninguno, como lo que devuelve `member` (sección 5.2) |
| `(t o u)` | un valor de tipo `t` o uno de tipo `u`: `(corrida o atomo)` es un elemento de una codificación por corridas, una corrida o un átomo suelto (sección 3.5), y `((lista-de (lista-de cadena)) o simbolo)`, las líneas de un párrafo o el símbolo `imposible` cuando una palabra no entra en la línea (ejercicio 5-9-22) |
| `(t -> u)` | los procedimientos que reciben un `t` y devuelven un `u` |
| `procedimiento` | cualquier procedimiento, cuando no importa qué recibe ni qué devuelve (ejercicio 5-5-27) |
| `(-> t)` | los procedimientos sin argumentos que devuelven un `t`, como el procedimiento de fracaso que recibe `reciproco` en el ejercicio 5-1-19 |
| `(conjunto-de t)` | las listas sin repetidos que representan un conjunto de `t` (sección 3.8) |
| `(conjunto-no-vacio-de t)` | los conjuntos de `t` con al menos un elemento (sección 3.8) |
| `(conjunto-ordenado-de t)` | los conjuntos de `t` escritos en orden creciente (sección 3.8) |
| `(tabla-de c v)` | las listas de pares `(clave . valor)`; si una clave se repite, vale el primer par (sección 3.9) |
| `(tabla-no-vacia-de c v)` | las tablas con al menos un par (sección 3.9) |
| `(relacion-de a b)` | los conjuntos de pares `(a . b)` (sección 3.9) |
| `(arbol-de t)` | los árboles binarios cuyos nodos tienen valores de tipo `t` (sección 4.2) |
| `(arbol-nario-de t)` | los árboles n-arios cuyos nodos tienen valores de tipo `t` (sección 4.4) |
| `(bosque-de t)` | las listas de árboles n-arios con valores de tipo `t`; es `(lista-de (arbol-nario-de t))` (sección 4.4) |
| `s-expresion` | un átomo o una lista de S-expresiones, a cualquier profundidad (sección 4.5) |
| `expresion` | una expresión aritmética: un número, o una operación con un operador y dos expresiones (sección 4.6) |
| `formula` | una fórmula lógica: `#t`, `#f`, una variable, o un conectivo (`y`, `o`, `no`) con sus fórmulas (sección 4.6) |
| `nodo` | los nodos de un grafo; en el curso, símbolos, que se comparan con `eq?` (sección 4.7) |
| `grafo` | una lista de adyacencia: una fila `(nodo vecino …)` por nodo; es `(tabla-de nodo (lista-de nodo))` (sección 4.7) |
| `arbol-de-pares` | un átomo, o un par cuyo `car` y cuyo `cdr` son árboles de pares; admite pares con punto (sección 4.5) |
| `semilla` | la semilla de `aleatorio`: un entero que pasa de llamada en llamada (secciones 1.9 y 3.7) |
| `(promesa-de t)` | las promesas que arma `delay` y que, forzadas, dan un `t` (sección 6.2) |
| `(secuencia-de t)` | un par con el largo y la función que da el elemento de cada posición, desde 0; el largo puede ser infinito (ejercicios 6-2-05 y 6-3-11) |
| `(flujo-de t)` | los flujos de `t`: un par cuyo `car` es un `t` y cuyo `cdr` es una promesa de otro flujo de `t` (sección 6.3) |
| `(arbol-infinito-de t)` | los árboles sin hojas cuya raíz es un `t` y cuyos dos hijos son promesas de árboles infinitos (ejercicio 6-3-39) |
| `termino` | un término del cálculo lambda escrito como lista: un símbolo, una abstracción `(λ x M)` o una aplicación `(M N)` (sección 6.4) |
| `termino-sin-nombres` | un término con índices de De Bruijn: cada abstracción `(λ M)` pierde su parámetro, y cada variable ligada es un natural (ejercicio 6-4-20) |
| `booleano-codificado` | `verdadero` y `falso` escritos como funciones que eligen entre dos valores (sección 6.6) |
| `(par-codificado-de a b)` | los pares hechos de funciones, con un `a` a la izquierda y un `b` a la derecha (sección 6.6) |
| `numeral` | los numerales de Church: el natural n es la función que repite otra n veces (sección 6.6) |
| `natural-codificado` | los naturales de MacLennan: un par codificado con un booleano codificado que dice si es el cero, y el predecesor (sección 6.6 y ejercicio 6-6-04) |
| `(lista-codificada-de a)` | las listas hechas de pares y booleanos codificados, con elementos de tipo `a` (ejercicio 6-6-08) |
| `arbol-de-tres-variantes`, `binario-codificado`, `entero-codificado`, `cadena-codificada`, `racional-codificado` | otros datos codificados con pares y booleanos codificados, uno por ejercicio de la práctica de la sección 6.6 (6-6-13 a 6-6-17) |
| `(par-por-mensajes-de a b)`, `(lista-por-mensajes-de a)` | un par, o una lista, hechos de procedimientos que reciben un mensaje y responden con una componente (ejercicio 6-6-07) |
| `ciudad` | una ciudad de un mapa: un símbolo en minúsculas, como `arad` o `rimnicu-vilcea`, que se compara con `eq?` (sección 7.1) |
| `tramo` | una carretera vista desde una de sus puntas: el registro `(destino km tierra)`, con la ciudad de llegada, el largo en kilómetros y cuántos de ellos son de tierra (sección 7.1) |
| `mapa` | una fila `(ciudad tramo …)` por ciudad, con cada carretera en las filas de sus dos puntas; es `(tabla-de ciudad (lista-de tramo))` (sección 7.1) |
| `carretera` | una carretera del registro con que se arma un mapa: `(desde hasta km tierra)` (sección 7.1) |
| `recorrido` | una lista no vacía de ciudades, de la primera a la última; un camino es un recorrido que no repite ciudades (secciones 7.2 y 7.3) |
| `agenda` | los caminos parciales que faltan explorar en una búsqueda, cada uno una lista de ciudades al revés, con su extremo adelante; es `(lista-de (lista-de ciudad))` (sección 7.4) |
| `pagina`, `palabra`, `sitio` | las páginas y las palabras de un sitio, símbolos, y el sitio, una fila `(pagina enlace …)` por página; es `(tabla-de pagina (lista-de pagina))` (ejercicio 7-4-03) |
| `problema`, `conector` | un problema de un grafo Y/O, un símbolo, y su conector, `(tipo hijo …)`, con el tipo `y` u `o`; allí `grafo` es una fila `(problema tipo hijo …)` por problema que se parte (ejercicio 7-4-06) |
| `libro` | un libro de una biblioteca: el registro sin etiqueta `(codigo titulo autor anio genero)`, con un código natural, el título como cadena, el autor y el género como símbolos, y el año (sección 8.1) |
| `socio` | un socio de una biblioteca: el registro `(numero nombre barrio)`, con un número natural, el nombre como cadena y el barrio como símbolo (sección 8.1) |
| `dia` | un día, un natural: del 1 al 365 en las bases, y más allá en el flujo de pedidos de la sección 8.6; sin fechas ni calendario (sección 8.1) |
| `prestamo` | un préstamo: el registro `(codigo numero salida devolucion)`, con el código del libro, el número del socio, el día en que salió y el día en que volvió, o `#f` mientras no volvió; un pedido de la sección 8.6 es un préstamo que sale ese día (sección 8.1) |
| `base` | la base de una biblioteca: el registro `(libros socios prestamos)`, con una lista de cada clase (sección 8.1) |
| `tabla`, `fila` | una tabla con esquema, `(esquema fila …)`: el esquema es la lista de los nombres de las columnas, símbolos, y cada fila, la lista de sus valores en ese orden; no es la `(tabla-de c v)` de la sección 3.9 (sección 8.4) |
| `palabra`, `patron`, `regla`, `respuesta` | en la sección 8.7: una palabra de una pregunta, un símbolo en minúsculas o un número; un patrón, una lista de palabras y comodines `...`; una regla, el registro `(patron accion)`, cuya acción recibe una sustitución por comodín; y una respuesta, lo que devuelve la acción (una lista o un número) o uno de los símbolos `no-se` y `no-entiendo` |
| `elemento`, `juego`, `manera` | en la práctica de la sección 8.7: un elemento de un patrón (una palabra, un comodín o un predicado; en 8-7-04, también una lista de frases); un juego de sustituciones, `(lista-de (palabra o (lista-de palabra)))`; y una manera de cubrir el principio de una pregunta, el par `(sustitucion . resto)` (ejercicios 8-7-02 a 8-7-04) |
| `color`, `(arbol-rn-de a)` | un árbol rojinegro de valores de tipo `a`: `'()`, o el nodo `(color valor izq der)`, con el color `rojo` o `negro` (ejercicio 4-3-12 y sección 8.8) |
| `(indice-de a)` | un índice de registros de tipo `a`: el registro `(comparacion clave arbol)`, con una comparación de tres vías entre dos claves, `(c c -> simbolo)`, que responde `<`, `=` o `>`, la clave de cada registro, `(a -> c)`, y un `(arbol-rn-de a)` ordenado por esa clave (sección 8.8) |
| `entrada`, `existencia`, `ejercicio`, `nota`, `resultado`, `vuelo`, `pasajero`, `articulo`, `jugador`, `tiro`, `partido`, `ciclista`, `etapa`, `puntaje`, `auto`, `personaje`, `mascota`, `juguete` | los registros sin etiqueta de los otros dominios de la práctica del capítulo 8, cada uno con su constructor `crea-…` y un selector por campo: `entrada` y `existencia` del almacén (8-1-03); `ejercicio`, `nota` y `resultado` de la planilla (8-2-02); `vuelo` y `pasajero` (8-2-03); `articulo` (8-3-02); `jugador` y `tiro` del minigolf (8-3-03); `partido` y `resultado` del torneo (8-5-02); `ciclista` y `etapa` (8-5-03); `jugador`, `puntaje` y `auto` (8-5-04); `personaje` (8-6-02); `mascota` y `juguete` (8-6-03). Un nombre repetido en dos ejercicios es otro registro en cada uno |
| `punto`, `empleado`, `figura`, … | los registros y los tipos con variantes que define cada programa, con el nombre de su etiqueta o del tipo (sección 4.1) |

Una letra minúscula, como `t` o `a`, está en lugar de cualquier tipo: `(lista-de a) -> natural`
es la firma de `largo`, que sirve para listas de cualquier cosa.

Una función puede ser argumento o resultado de otra, y su tipo va entre paréntesis en el lugar que
ocupa: `(a -> b) (lista-de a) -> (lista-de b)` es la firma de `mapeo`, que recibe una función, y
`(a -> a) -> (a -> a)`, la de `dos-veces`, que además devuelve una (sección 5.1).

## Costo de un proceso

El costo de un proceso se mide contando pasos (llamadas, `cons`, comparaciones), no con un reloj
(sección 3.10). Su **orden de crecimiento** dice qué le pasa a la cuenta cuando el tamaño $n$ del
dato se duplica: $T(n) = \Theta(g(n))$ cuando, desde algún $n$ en adelante,
$c_1\, g(n) \le T(n) \le c_2\, g(n)$ para dos constantes positivas $c_1$ y $c_2$.

| Orden | Si $n$ se duplica, los pasos… |
|---|---|
| $\Theta(1)$, constante | no cambian |
| $\Theta(\log n)$, logarítmico | suman un paso |
| $\Theta(n)$, lineal | se duplican |
| $\Theta(n \log n)$ | algo más que se duplican |
| $\Theta(n^2)$, cuadrático | se cuadruplican |
| $\Theta(2^n)$, exponencial | se elevan al cuadrado |

## Cómputos que no terminan

Un cómputo que no termina no tiene valor. Se escribe $E \Rightarrow \bot$: el símbolo $\bot$ (se lee
«fondo») indica que la evaluación de $E$ sigue para siempre. Nunca se confunde con ⏚, que es un valor:
la lista vacía.

## Cálculo lambda

Los términos del cálculo lambda se escriben como en el programa de la materia:

- una abstracción, $\lambda x.M$: la función de parámetro $x$ y cuerpo $M$;
- una aplicación, siempre entre paréntesis: $(M\ N)$ aplica $M$ a $N$;
- una sustitución, $[N/x]M$: el término $M$ con $N$ en lugar de cada aparición libre de $x$.

Un paso de reducción beta reemplaza una aplicación de una abstracción por el cuerpo con el argumento
sustituido:

$$
((\lambda x.M)\ N) \to_\beta [N/x]M
$$

Un grafo de reducción muestra todos los caminos de un término a sus reducidos. El término
$((\lambda x.x)\ ((\lambda y.y)\ z))$ tiene dos reducciones posibles, según cuál aplicación se reduzca
primero, y las dos llegan a la misma forma normal, $z$:

```mermaid
flowchart LR
  A["$$((\lambda x.x)\ ((\lambda y.y)\ z))$$"]
  B["$$((\lambda y.y)\ z)$$"]
  C["$$((\lambda x.x)\ z)$$"]
  D["$$z$$"]
  A -->|"$$\to_\beta$$"| B
  A -->|"$$\to_\beta$$"| C
  B -->|"$$\to_\beta$$"| D
  C -->|"$$\to_\beta$$"| D
```

En Scheme, el curso representa los mismos términos como listas: `(λ x M)` es una abstracción y
`(M N)` una aplicación. El código Scheme, en cambio, escribe siempre `lambda`.
