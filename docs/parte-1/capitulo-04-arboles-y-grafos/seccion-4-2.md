---
prev:
  text: "4.1 Registros y variantes"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-1
next:
  text: "4.3 Árboles binarios de búsqueda"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-3
---

# 4.2 Árboles binarios

Una lista es un dato encadenado con un solo resto: después del primer elemento viene otra lista. Un
**árbol binario** tiene **dos** restos. El cuadro de un torneo de eliminación es uno: cada partido
tiene dos partidos anteriores, de donde vienen los dos equipos. El árbol de los antepasados de una
persona es otro: cada persona tiene un padre y una madre, cada uno con su propio árbol. El circuito
de la sección 4.1, con sus conexiones en serie y en paralelo, también lo era.

Esta sección escribe los árboles binarios con listas, los esconde detrás de constructores y
selectores, y los recorre con una sola idea, que es la de las listas con un cambio: una llamada
recursiva por cada subárbol. Con ella se cuentan los nodos y las hojas, se mide la altura, se arma un
árbol reflejado y se listan los valores en tres órdenes distintos.

## Un árbol escrito como lista

Un árbol binario es el **árbol vacío**, o un **nodo** con un valor y dos árboles binarios, el
**subárbol izquierdo** y el **subárbol derecho**. Es un tipo recursivo con dos variantes, como el
circuito de la sección 4.1, y su variante compuesta contiene dos valores del mismo tipo. El nodo de
arriba es la **raíz**; los nodos que cuelgan de un nodo son sus **hijos**; un nodo sin hijos es una
**hoja**. El árbol de esta sección tiene cinco nodos, con el 6 en la raíz y tres hojas, el 7, el 4 y
el 9:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n6 [label="6"]
  n2 [label="2"]
  n9 [label="9"]
  n7 [label="7"]
  n4 [label="4"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

El curso escribe un nodo como la lista de tres elementos `(valor izq der)`: el valor, el subárbol
izquierdo y el derecho. La hoja del 7 es un nodo con dos árboles vacíos, y el vacío se puede
escribir de dos maneras. Las guías de la cátedra de la FRSF y los problemas de L-99 usan la lista
vacía, `'()`; una clase de noviembre de 2026 y un parcial de 2023 de la misma cátedra usan el símbolo
`nil`, que es el nombre de la lista vacía en Lisp. Las dos sirven.

::: ejemplo 4-2-dos-arboles-vacios el mismo árbol en las dos notaciones
<small>Fuentes: L99-P54A, FRSF-clase2411-arbol, FRSF-parcial-1C2023-ej3.</small>
:::

- **Dos datos, un árbol.** `con-listas` y `con-nil` son dos listas distintas, pero describen el mismo
  árbol: las mismas cinco etiquetas, en los mismos lugares. Lo único que cambia es lo que hay donde
  falta un hijo: `()` en una, `nil` en la otra.
- **Llegar a un nodo.** `cadr` da el subárbol izquierdo y `caddr`, el derecho, en las dos notaciones.
  El 4 está en la raíz del derecho del izquierdo: `(car (caddr (cadr con-listas)))`. La expresión
  se lee de adentro hacia afuera, y muestra el problema que resuelve la próxima subsección: una
  cadena de `car` y `cdr` es difícil de escribir y de leer.
- **La pregunta por el vacío.** En la primera notación, un subárbol vacío se reconoce con `null?`;
  en la segunda, con `(eq? x 'nil)`. Todo el resto del código es igual.
- **¿Es un árbol?** `arbol?` recibe un dato cualquiera y sigue la definición: es el vacío, o una
  lista de exactamente tres elementos cuyos dos últimos son árboles. `list?` y `length` están
  para que `(6 (2) ())` (el izquierdo tiene un solo elemento) y `(6 () () ())` (cuatro elementos)
  den `#f`. La función hace dos llamadas recursivas, una por subárbol, dentro de un `and`: si el
  izquierdo ya no es un árbol, el derecho no se mira.
- **Una sola línea cambia.** La segunda `arbol?` reemplaza a la primera, y solo cambia la pregunta
  por el vacío. Con ella, `con-listas` ya no es un árbol: `()` no es `nil`. Es la misma situación
  que el número 12 de la sección 4.1, que era un estado distinto en cada representación: el dato no
  dice qué notación usa; lo dice el código que lo lee.

El subárbol izquierdo, `(2 (7 () ()) (4 () ()))`, dibujado en cajas y punteros: tres pares por nodo,
y cada árbol vacío, una mitad conectada a tierra.

```dot cajas
digraph {
  { rank=same; t1 t2 t3 }
  { rank=same; a1 a2 a3 b1 b2 b3 }
  t1 [label="<car> 2|<cdr> "]
  t2 [label="<car> |<cdr> "]
  t3 [label="<car> |<cdr> ⏚"]
  a1 [label="<car> 7|<cdr> "]
  a2 [label="<car> ⏚|<cdr> "]
  a3 [label="<car> ⏚|<cdr> ⏚"]
  b1 [label="<car> 4|<cdr> "]
  b2 [label="<car> ⏚|<cdr> "]
  b3 [label="<car> ⏚|<cdr> ⏚"]
  t1:cdr:c -> t2
  t2:cdr:c -> t3
  t2:car:c -> a1
  t3:car:c -> b1
  a1:cdr:c -> a2
  a2:cdr:c -> a3
  b1:cdr:c -> b2
  b2:cdr:c -> b3
}
```

Una hoja ocupa tres pares, y tres de sus seis mitades van a tierra. En el árbol dibujado con
círculos, en cambio, los vacíos no se ven: están en cada lugar donde falta una flecha.

Para probar una variante: escribir como lista, en las dos notaciones, el árbol que tiene un 1 en la
raíz y un solo hijo, el 3, a la derecha; preguntar si `(arbol? '(nil nil nil))` es `#t` en cada
notación, y explicar por qué.

## Esconder el vacío: constructores y selectores

La solución del ejercicio 1-5-03 ya anunciaba que el capítulo 4 iba a usar con los árboles la idea
de los constructores y los selectores. Un árbol no es un registro con etiqueta, como el punto de la
sección 4.1, pero se trata igual: se arma con constructores, se lee con selectores, y la regla de
oro vale para él. Los nombres son los de la cátedra de la FRSF.

::: ejemplo 4-2-constructores-y-selectores la barrera, y el mismo código con las dos notaciones
<small>Fuentes: FRSF-rkt01-molde6, FRSF-guia2-ej9, FRSF-guia2-ej16, PDR-RES-101.a, CA-8.2, UA-T4-3,
ML-5.22, C211-24-Lec19, UA-P09-E5/E6, CS017-F17-HW11.</small>
:::

- **Siete nombres.** `arbol-vacio` es el árbol vacío, un valor y no una función. `arbol-vacio?`
  pregunta por él. `crea-arbol` arma un nodo con su valor y sus dos subárboles, y `crea-hoja`, un
  nodo con dos vacíos. `arbol-raiz`, `arbol-izq` y `arbol-der` son los tres selectores. Es todo lo
  que el resto del programa sabe de un árbol.
- **El árbol, armado.** `ejemplo` se escribe con los constructores, que muestran la forma del
  árbol mejor que la lista: un 6 con dos hijos, de los cuales el primero tiene a su vez dos hojas.
  `(arbol-raiz (arbol-izq ejemplo))` se lee «la raíz del izquierdo», y vale 2.
- **El molde «árbol».** `cantidad-nodos` es el molde que anunció la tabla de la sección 3.1: el
  árbol vacío no tiene nodos, y un nodo es uno más que los nodos de sus dos subárboles. Una
  pregunta por variante, y una llamada recursiva por cada parte que es un árbol, como
  `resistencia-total` en la sección 4.1.
- **Pertenencia, con `if`.** `pertenece-arbol-con-if?` hace las preguntas en orden. Primero, la
  **guarda** del vacío: un árbol vacío no tiene nada. Solo después mira la raíz, porque
  `(arbol-raiz '())` es `(car '())`, un error. Si la raíz no es `x`, busca en el izquierdo, y solo si
  ahí tampoco está, en el derecho. Compara con `equal?`, como `pertenece?` de la sección 3.2, para
  que sirva con números, símbolos y cadenas.
- **Pertenencia, con `and` y `or`.** Cada `if` de la primera versión devuelve `#t` o `#f` en una de
  sus ramas, y eso es lo que hacen `and` y `or`. `pertenece-arbol?` dice la definición en una línea:
  el árbol no está vacío, **y** `x` está en la raíz, **o** en el izquierdo, **o** en el derecho. El
  orden importa igual que antes: `and` no evalúa lo que sigue si el árbol está vacío, y `or` deja de
  buscar en cuanto encuentra.
- **La otra notación.** El final del archivo vuelve a definir `arbol-vacio` y `arbol-vacio?` con
  `nil`, y nada más. El árbol se vuelve a armar con los mismos constructores, porque `crea-hoja` toma
  el `arbol-vacio` vigente en el momento de la llamada, y ahora se escribe con `nil`. `cantidad-nodos`
  y `pertenece-arbol?` no se tocaron, y dan lo mismo que antes.

::: tip La regla de oro, en un árbol
Fuera de `arbol-vacio`, `arbol-vacio?`, `crea-arbol`, `crea-hoja` y los tres selectores, nadie usa
`car`, `cdr`, `null?` ni una lista escrita a mano sobre un árbol. Así la elección entre `'()` y
`nil` queda en dos líneas, y cambiarla no toca nada más. Los ejercicios ★ de la sección lo
comprueban: Verificar repite sus pruebas con `nil`, y una función que pregunta `null?` en lugar de
`arbol-vacio?` falla.
:::

Una función sobre un árbol empieza siempre igual: una pregunta por el vacío, y para un nodo, la
raíz y una llamada recursiva por cada subárbol.

::: plantilla Recursión sobre un árbol
```scheme sin-ejecutar
(define (f a)
  (if (arbol-vacio? a)
      ...
      (... (arbol-raiz a)
           (f (arbol-izq a))
           (f (arbol-der a)) ...)))
```

- El caso del vacío devuelve el resultado para un árbol sin nodos: 0 para una cuenta, `#f` para
  una búsqueda, `'()` para una lista, `arbol-vacio` para un árbol.
- El caso de un nodo combina la raíz con los dos resultados recursivos. Se piensa **en una capa**,
  como en la sección 1.8: se supone que `(f (arbol-izq a))` y `(f (arbol-der a))` ya dan lo que
  prometen, y solo se decide cómo juntarlos.
- Si la función necesita mirar una hoja aparte, se agrega una pregunta entre las dos, y el `if` se
  vuelve un `cond`.
:::

Pensar en una capa es lo que hace funcionar la plantilla. Para `cantidad-nodos` de `ejemplo`, se
supone que el izquierdo tiene 3 nodos y el derecho 1, sin seguir esas llamadas; entonces el árbol
tiene $1 + 3 + 1 = 5$. Las dos suposiciones se cumplen por la misma razón, un nivel más abajo, hasta
llegar a los vacíos, que tienen 0.

::: actividad Una cuenta de papel
Dibujar el árbol de `ejemplo` en papel y escribir, al lado de cada nodo, cuántos nodos tiene el
subárbol que empieza en él, de abajo hacia arriba: primero las hojas, después el 2, al final el 6.
¿Qué número va al lado de cada vacío? Hacer lo mismo con `pertenece-arbol?` buscando el 4, con `#t`
o `#f` al lado de cada nodo, y marcar los nodos que la función con `or` nunca llega a mirar.
:::

::: haskell
En Haskell, el tipo del árbol se declara en una línea, con sus dos variantes:

```haskell
data Arbol a = Vacio | Nodo a (Arbol a) (Arbol a)

cantidadNodos :: Arbol a -> Int
cantidadNodos Vacio        = 0
cantidadNodos (Nodo _ i d) = 1 + cantidadNodos i + cantidadNodos d

perteneceArbol :: Eq a => a -> Arbol a -> Bool
perteneceArbol _ Vacio        = False
perteneceArbol x (Nodo r i d) = x == r || perteneceArbol x i || perteneceArbol x d
```

`Vacio` y `Nodo` son los constructores, y los patrones de cada ecuación hacen de selectores. La `a`
es una **variable de tipo**: `Arbol a` es un tipo **polimórfico**, y `Arbol Int` y `Arbol String`
son dos tipos concretos. Un mismo árbol no puede mezclar números y cadenas; en Scheme sí puede,
porque nadie lo comprueba. `cantidadNodos` sirve para árboles de cualquier tipo, igual que la firma
`(arbol-de a) -> natural` de `cantidad-nodos`; `perteneceArbol` necesita que los valores se puedan
comparar con `==`, y eso dice `Eq a`. El árbol con enteros solo en las hojas, sin árbol vacío,
cambia las variantes y conserva la recursión: `data ArbolH = Hoja Int | Rama ArbolH ArbolH`. En
OCaml, la variable de tipo va delante:

```ocaml
type 'a arbol = Vacio | Nodo of 'a * 'a arbol * 'a arbol
```
:::

Para probar una variante: escribir `cantidad-de-apariciones`, que dice cuántas veces aparece un
valor en el árbol; cambiar el ejemplo para que el vacío sea el símbolo `hueco`, tocando solo dos
definiciones.

## Medir un árbol

Un árbol se mide de varias maneras: cuántas hojas tiene, cuán alto es, cuánto suman sus valores.

::: ejemplo 4-2-medir hojas, altura y suma
<small>Fuentes: CA-8.8, CA-8.9, UNAM-P3-E5, HtDP2e-ej-485.</small>
:::

- **Una hoja.** `hoja?` recibe un árbol no vacío y pregunta si sus dos subárboles están vacíos. No
  recurre: mira un solo nodo. Con el árbol vacío daría un error, porque pide su izquierdo; por eso
  quien la usa pregunta antes por el vacío.
- **La altura.** Es la cantidad de aristas del camino más largo desde la raíz hasta una hoja. Un
  nodo solo tiene altura 0, porque el camino no tiene ninguna arista; `ejemplo` tiene altura 2, de
  la raíz al 7 o al 4. La altura de un nodo es uno más que la del más alto de sus hijos, y `max`
  elige al más alto.
- **El vacío mide −1.** Es la convención que hace valer la regla anterior también para la hoja:
  $1 + \max(-1, -1) = 0$. Algunos libros cuentan nodos en lugar de aristas, y entonces la hoja mide
  1 y el vacío 0; el capítulo usa siempre la primera convención, la de *Concrete Abstractions* y la
  de MacLennan. Esos dos libros no definen la altura del árbol vacío; el −1 es lo que hay que
  agregar para que la plantilla, que llega hasta los vacíos, dé la misma altura.
- **La suma.** `suma-de-arbol` es `cantidad-nodos` con la raíz en lugar del 1, y su traza con un
  árbol de tres nodos muestra cómo se abre en dos en cada nodo:

  ```text
  (suma-de-arbol (5 (1 () ()) (3 () ())))
  = (+ 5 (suma-de-arbol (1 () ())) (suma-de-arbol (3 () ())))
  = (+ 5 (+ 1 (suma-de-arbol ()) (suma-de-arbol ()))
         (+ 3 (suma-de-arbol ()) (suma-de-arbol ())))
  = (+ 5 (+ 1 0 0) (+ 3 0 0))
  = (+ 5 1 3)
  = 9
  ```

- **Cuánto cuesta.** `llamadas-de-suma` cuenta las llamadas de `suma-de-arbol`, con la misma
  plantilla: una por cada nodo y una por cada vacío. Un árbol de $n$ nodos tiene $n + 1$ vacíos:
  sus $n$ nodos tienen $2n$ lugares para un hijo, y $n - 1$ de esos lugares los ocupan los nodos
  que no son la raíz; los demás son vacíos. Así que la suma hace $2n + 1$ llamadas: es lineal en la
  cantidad de nodos, como la suma de una lista en la sección 3.10.
- **Dos formas extremas.** `cadena` y `lleno` tienen siete nodos, los mismos valores y la misma
  suma, y la suma hace 15 llamadas en los dos. Lo que cambia es la altura: 6 en la cadena, que es una
  lista disfrazada de árbol, y 2 en el lleno. La altura dice cuántas sumas quedan pendientes a la
  vez, en el punto más hondo de la recursión. Un árbol lleno de altura $h$ tiene $2^{h+1} - 1$ nodos:
  con mil nodos, la cadena tiene altura 999, y un árbol casi lleno, 9.

Para probar una variante: escribir `producto-de-arbol`, y decidir qué devuelve para el árbol vacío;
predecir la altura de `(crea-arbol 1 (crea-hoja 2) arbol-vacio)` y comprobarla.

El primer ejercicio ★ de la sección cuenta las hojas. Necesita una pregunta más que la plantilla:

::: ejercicio 4-2-01 Contar hojas
★ **(1)** Escribir `cantidad-hojas`, que cuenta las hojas de un árbol binario. Los constructores, los
selectores y `hoja?` ya están escritos; usarlos, sin `car`, `cdr` ni `null?` sobre el árbol.
Verificar prueba la función con `'()` y con `nil` como árbol vacío.

<small>Fuentes: L99-P61, DP-Q3.1-2, DP-Q3.1-4.</small>
:::

[Solución del ejercicio 4-2-01](./soluciones-4-2.md#ejercicio-4-2-01)

El segundo baja por el árbol contando niveles: la raíz está en el nivel 1, sus hijos en el 2, sus
nietos en el 3. Un nivel de un árbol es el nivel anterior de cada uno de sus subárboles.

::: ejercicio 4-2-02 Nodos de un nivel
★ **(1)** Escribir `etiquetas-del-nivel`, que recibe un árbol y un número de nivel `n`, y devuelve la
lista de los valores de los nodos de ese nivel, de izquierda a derecha. En el árbol de la sección,
el nivel 2 es `(2 9)` y el nivel 3, `(7 4)`. Si el árbol no llega a ese nivel, la lista es vacía.

<small>Fuentes: L99-P62B, MIC-ej-arboles.</small>
:::

[Solución del ejercicio 4-2-02](./soluciones-4-2.md#ejercicio-4-2-02)

## Un árbol nuevo desde otro

Una función que devuelve un árbol lo arma nodo por nodo con `crea-arbol`. Como en la sección 4.1,
donde cambiar un campo era construir otro registro, el árbol que recibe no cambia.

::: ejemplo 4-2-espejo el árbol reflejado, y el árbol de los cuadrados
<small>Fuentes: PRE-5.3.</small>
:::

- **El espejo.** `espejo` es el árbol que se ve al poner el original frente a un espejo vertical: la
  raíz queda en su lugar, y lo que estaba a la izquierda pasa a la derecha, en todos los niveles.
  Por eso el nuevo izquierdo no es el viejo derecho, sino **su espejo**: las dos llamadas
  recursivas van cruzadas. El caso del vacío devuelve `arbol-vacio`: el espejo de un árbol sin
  nodos es el mismo árbol vacío.
- **Pensar en una capa.** Si se supone que `(espejo (arbol-der a))` ya es el derecho reflejado, y
  lo mismo con el izquierdo, solo falta armar el nodo con la misma raíz y los dos resultados en el
  orden contrario.
- **El original no cambia.** Después de reflejar, `ejemplo` se escribe igual que antes. Y reflejar
  dos veces da un árbol igual al original: `equal?` responde `#t`. Es un árbol nuevo, no el mismo.
- **La misma forma con otros valores.** `cuadrados-de-arbol` arma un árbol con la misma forma y cada
  valor elevado al cuadrado. Es la transformación de la sección 3.5 sobre otro dato: allí la
  lista de los cuadrados, aquí el árbol. Una sola cosa cambia respecto de `espejo`: las llamadas no
  se cruzan, y la raíz se transforma.

El capítulo 5 escribe una sola función para todas las transformaciones de este tipo, que recibe
como argumento lo que se le hace a cada valor.

Para probar una variante: escribir `dobles-de-arbol`, con cada valor multiplicado por 2; predecir
`(preorden (espejo ejemplo))` cuando se lean los recorridos, y compararlo con `(preorden ejemplo)`.

El tercer ejercicio ★ compara un árbol con su propio espejo, sin mirar los valores:

::: ejercicio 4-2-03 ¿Es simétrico?
★ **(2)** Un árbol es **simétrico** si, al trazar una línea vertical por la raíz, el subárbol
izquierdo tiene la forma del espejo del derecho. Solo cuenta la forma: los valores de los nodos no
importan. Escribir `simetrico?`. El árbol vacío es simétrico. Conviene escribir antes un auxiliar
que reciba **dos** árboles.

<small>Fuentes: L99-P56.</small>
:::

[Solución del ejercicio 4-2-03](./soluciones-4-2.md#ejercicio-4-2-03)

## Recorrer un árbol

**Recorrer** un árbol es visitar todos sus nodos, uno por uno, y aquí, juntar sus valores en una
lista. En una lista hay un solo orden natural; en un árbol hay varios, según cuándo se visita la
raíz respecto de sus dos subárboles. Los tres clásicos, en los que el izquierdo va siempre antes
que el derecho:

- **preorden**: la raíz, después el izquierdo, después el derecho;
- **inorden**: el izquierdo, la raíz, el derecho;
- **posorden**: el izquierdo, el derecho, y al final la raíz.

::: ejemplo 4-2-recorridos preorden, inorden y posorden
<small>Fuentes: CA-ej-bst-preorder, CA-8.5, HtDP2e-ej-324, FRSF-guia2-ej11, FRSF-guia2-ej12,
FRSF-guia2-ej13.</small>
:::

- **Tres funciones casi iguales.** Las tres tienen la plantilla del árbol, y el caso del vacío es
  la lista vacía. En el de un nodo, las tres arman la lista con los dos recorridos de los
  subárboles y la raíz; solo cambia dónde va la raíz.
- **`append`.** Juntar los dos recorridos es concatenar listas, y `append` es la primitiva de R5RS
  que hace lo que `concatenada`, de la sección 3.3. Acepta cualquier cantidad de listas, y el
  posorden le pasa tres: los dos recorridos y la lista de un elemento con la raíz. En el preorden, la
  raíz va adelante con `cons`; en el inorden, va adelante del recorrido del derecho, también con
  `cons`.
- **El orden de visita.** En los tres dibujos, el número debajo de cada valor dice en qué lugar lo
  visita cada recorrido. El preorden baja primero por la izquierda y anota cada nodo al llegar; el
  posorden anota cada nodo al irse, cuando ya terminó con sus dos hijos.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.6, fontsize=11]
  ordering=out
  label="preorden: (6 2 7 4 9)"
  labelloc=b
  n6 [label="6\n1"]
  n2 [label="2\n2"]
  n9 [label="9\n5"]
  n7 [label="7\n3"]
  n4 [label="4\n4"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.6, fontsize=11]
  ordering=out
  label="inorden: (7 2 4 6 9)"
  labelloc=b
  n6 [label="6\n4"]
  n2 [label="2\n2"]
  n9 [label="9\n5"]
  n7 [label="7\n1"]
  n4 [label="4\n3"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.6, fontsize=11]
  ordering=out
  label="posorden: (7 4 2 9 6)"
  labelloc=b
  n6 [label="6\n5"]
  n2 [label="2\n3"]
  n9 [label="9\n4"]
  n7 [label="7\n1"]
  n4 [label="4\n2"]
  n6 -> n2
  n6 -> n9
  n2 -> n7
  n2 -> n4
}
```

- **El inorden de un árbol de búsqueda.** En `de-busqueda`, cada valor del subárbol izquierdo de un
  nodo es menor que el del nodo, y cada valor del derecho, mayor. Su inorden sale ordenado de menor a
  mayor: primero todo lo menor que la raíz, ya ordenado, después la raíz, después todo lo mayor. La
  sección 4.3 se dedica a esos árboles.
- **Sin concatenar.** Cada `append` copia su primera lista entera, como en la sección 3.3, y en un
  árbol alto que baja por la izquierda eso suma muchas copias: cada nodo vuelve a copiar el
  recorrido de todo lo que tiene debajo. `preorden-sobre` evita todas: recibe además una lista `resto`
  y devuelve el preorden del árbol **puesto delante** de ella. Para un nodo, primero recorre el
  derecho sobre `resto`, después el izquierdo sobre lo que quedó, y pone la raíz adelante con
  `cons`. Es la idea de `invertida-sobre` de la sección 3.7: el parámetro extra junta el resultado,
  y el preorden de siempre es `(preorden-sobre a '())`. En la traza, con `izq` por el subárbol
  `(2 (7 () ()) (4 () ()))`, la lista se arma de derecha a izquierda y solo con `cons`:

  ```text
  (preorden-sobre ejemplo '(fin))
  = (cons 6 (preorden-sobre izq (preorden-sobre (9 () ()) '(fin))))
  = (cons 6 (preorden-sobre izq '(9 fin)))
  = (cons 6 (cons 2 (preorden-sobre (7 () ()) (preorden-sobre (4 () ()) '(9 fin)))))
  = (cons 6 (cons 2 (preorden-sobre (7 () ()) '(4 9 fin))))
  = (cons 6 (cons 2 '(7 4 9 fin)))
  = (6 2 7 4 9 fin)
  ```

Para probar una variante: escribir `posorden-sobre`, con la misma idea; predecir los tres
recorridos de `(espejo ejemplo)`, y comprobar que el inorden del espejo es la reversa del inorden.

## Lo que viene

La práctica tiene árboles de todas las clases: el árbol escrito a partir de su dibujo, los
antepasados de una persona, edificios de ladrillos, móviles que cuelgan del techo, el cuadro de un
torneo y los códigos de Huffman, que comprimen un texto con un árbol de pesos. También preguntas
sobre la forma (completo, balanceado, con las hojas a la misma profundidad), un árbol reconstruido
desde dos de sus recorridos, el recorrido por niveles y la disposición de un árbol en el plano para
dibujarlo.

La sección 4.3 ordena los valores: en un **árbol binario de búsqueda**, buscar un valor baja por una
sola rama, y cada comparación descarta uno de los dos subárboles.

Ejercicios de esta sección: [Práctica 4.2](./practica-4-2.md).
