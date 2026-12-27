---
search: false
---

# Soluciones de la sección 4.3

Soluciones de los ejercicios de la sección «[4.3 Árboles binarios de búsqueda](./seccion-4-3.md)»
del [capítulo 4](./index.md): el ★ del texto y los de su [práctica](./practica-4-3.md), en el orden
de la práctica.

## Ejercicio 4-3-01 — ¿Es un árbol binario de búsqueda? {#ejercicio-4-3-01}

**Ejemplos primero.** Con el árbol de la sección, `(8 (3 (1 () ()) (6 (4 () ()) ())) (12 …))`:

- `(todos-menores? (arbol-izq abb) 8)` es `#t`: el 1, el 3, el 4 y el 6 son menores que 8;
- `(todos-menores? (arbol-izq abb) 6)` es `#f`: el 6 no es menor que sí mismo;
- `(todos-mayores? (arbol-der abb) 8)` es `#t`, y `(abb? abb)` también;
- `(abb? '(8 (3 () (9 () ())) ()))` es `#f`, aunque cada hijo esté del lado correcto de su padre.

**A y B: la plantilla del árbol.** `todos-menores?` es una pregunta sobre todos los nodos, como
`pertenece-arbol?` de la sección 4.2 pero con `and` en lugar de `or`. Los casos:

1. el árbol vacío: no tiene ningún valor que no sea menor, así que la respuesta es `#t`, como la de
   «todos los elementos de la lista vacía cumplen…» en el capítulo 3;
2. un nodo: la raíz es menor que `v`, **y** todos los del izquierdo lo son, **y** todos los del
   derecho.

En una capa: se supone que `(todos-menores? (arbol-izq a) v)` ya dice si el izquierdo cumple, y lo
mismo el derecho; falta la raíz. `todos-mayores?` es la misma función con `>`.

**C: el diseño en cuatro pasos**, con el árbol de la sección:

1. El resultado esperado es `#t`.
2. El árbol es la raíz 8 con dos subárboles.
3. Se supone que `(abb? (arbol-izq a))` y `(abb? (arbol-der a))` ya responden: los dos son `#t`.
4. Eso no alcanza: hace falta además que el 8 esté bien puesto respecto de **todo** lo que cuelga de
   él. Todos los del izquierdo, menores que 8 (A), y todos los del derecho, mayores (B).

**Una versión intermedia que falla.** La tentación es comparar la raíz solo con sus hijos:

```scheme sin-ejecutar
(define (abb? a)
  (or (arbol-vacio? a)
      (and (or (arbol-vacio? (arbol-izq a))
               (< (arbol-raiz (arbol-izq a)) (arbol-raiz a)))
           (or (arbol-vacio? (arbol-der a))
               (> (arbol-raiz (arbol-der a)) (arbol-raiz a)))
           (abb? (arbol-izq a))
           (abb? (arbol-der a)))))
```

Con `(8 (3 () (9 () ())) ())` responde `#t`: el 3 es menor que el 8 y el 9 es mayor que el 3, y
cada comparación local está bien. Pero el 9 está a la izquierda del 8, y `pertenece-abb?` nunca lo
encontraría. Las pruebas «el 9 está a la izquierda del 8» y «el 8 está en el derecho del 10, más
abajo» fallan con esta versión. El invariante habla de subárboles enteros, no de hijos.

**La guarda.** Las preguntas de C empiezan por el vacío: `(arbol-raiz a)` de un árbol vacío es un
error. A y B reciben subárboles que pueden estar vacíos, y lo resuelven igual.

::: solucion 4-3-01
:::

**Cuánto recorre.** `abb?` llama a `todos-menores?` y `todos-mayores?` en cada nodo, y cada una
recorre un subárbol entero. Un nodo a profundidad $k$ se visita una vez por cada uno de sus $k$
antepasados, además de la suya: en un árbol casi lleno, unas $n \log_2 n$ visitas; en una cadena,
unas $n^2/2$.

**Otras soluciones.** La solución de la Universidad de Alicante mira cada nodo una sola vez. En
lugar de preguntar, desde cada nodo, por todo lo que cuelga de él, baja llevando las **cotas** que
el nodo tiene que cumplir: al bajar a la izquierda de una raíz `r`, todo lo de abajo tiene que ser
menor que `r`, que pasa a ser el máximo; a la derecha, `r` pasa a ser el mínimo. Arriba no hay
cotas, y `#f` hace de «sin límite de este lado». Las variantes acotadas de un solo lado son los
casos en que una de las dos cotas es `#f`.

::: solucion 4-3-01 entre-cotas
:::

La otra mira el resultado del recorrido: un árbol es de búsqueda exactamente cuando su inorden es
estrictamente creciente. Es la definición más corta, y también recorre una vez cada nodo, aunque
arma una lista entera para mirarla después.

::: solucion 4-3-01 inorden-creciente
:::

**Referencias.** `pertenece-abb?` y su trampa con `sin-orden` están en el ejemplo 4-3-buscar. El
inorden ordenado de un árbol de búsqueda está en 4-2-recorridos y en 4-3-construir-y-ordenar.

## Ejercicio 4-3-02 — El menor elemento {#ejercicio-4-3-02}

**Ejemplos primero.** En el árbol de la sección, el menor es el 1 y el mayor, el 15. En una hoja
sola, el valor de la hoja es los dos. En `(5 () (9 () ()))`, el menor es la raíz, porque no tiene
nada a la izquierda.

**Los casos.** Todo lo menor que la raíz está en el izquierdo. Entonces:

1. si el izquierdo está vacío, nada es menor que la raíz, y la raíz es el menor;
2. si no, el menor del árbol es el menor del izquierdo.

No hay caso para el árbol vacío: la función recibe un árbol no vacío, y esa **precondición** va en
el contrato. Como solo se baja a un izquierdo que no está vacío, la recursión nunca llega al vacío.

**Una ambigüedad.** El enunciado no dice qué hacer con el árbol vacío. Las dos opciones razonables
son un error o un valor especial, como `#f`. Aquí da un error (`(cadr '())` dentro de `arbol-izq`),
y Verificar no prueba ese caso.

**Una versión intermedia que falla.** Si se escribe el caso del vacío primero, por costumbre, hay
que devolver algo:

```scheme sin-ejecutar
(define (menor-abb a)
  (if (arbol-vacio? a)
      0
      (min (arbol-raiz a) (menor-abb (arbol-izq a)))))
```

Con el árbol de la sección da 0, que no está en el árbol: el 0 se cuela desde el vacío de más abajo.
Ningún número sirve de neutro para el mínimo, y por eso el caso base es la hoja izquierda, no el
vacío.

::: solucion 4-3-02
:::

`mayor-abb` es la misma función, bajando por la derecha. Las dos miran un solo camino, el borde
izquierdo o el derecho del árbol: a lo sumo, tantos nodos como su altura más uno (en el árbol de la
sección, de altura 3, cada una mira tres).

**Otras soluciones.** Con un parámetro que guarda el último nodo visto, el **candidato**, la
función baja hasta el vacío y devuelve el último candidato. Es una recursión de cola, como las de la
sección 3.7:

::: solucion 4-3-02 con-candidato
:::

Y la más directa, el primero y el último del inorden, recorre el árbol entero para quedarse con un
solo valor:

::: solucion 4-3-02 primero-del-inorden
:::

**Referencias.** El ejercicio 4-3-11 usa `menor-abb` para borrar un nodo con dos hijos. El
ejercicio 4-3-07 busca, en lugar del menor de todos, el menor de los mayores que un valor.

## Ejercicio 4-3-03 — El mismo conjunto, otros árboles {#ejercicio-4-3-03}

Cada árbol se construye a mano, un número por vez: el primero de la lista queda en la raíz, y cada
uno de los siguientes baja comparando con cada nodo, a la izquierda si es menor y a la derecha si es
mayor, hasta llegar a un vacío. Conviene dibujar el árbol después de cada inserción, y solo al
final escribirlo como lista.

::: solucion 4-3-03
:::

**Lo que muestran los cuatro árboles.** El conjunto es siempre el mismo, y el inorden también:
`(3 5 8 10 13 15)`. Lo que cambia es la forma, y con ella el costo de buscar. En el primero, ningún
valor está a más de dos aristas de la raíz; en la cadena, el 15 está a cinco. Es lo que muestra la
figura de los árboles de un mismo conjunto en *Structure and Interpretation of Computer Programs*
(sección 2.3.3).

**Comprobarlo.** Con `lista->abb` del ejemplo 4-3-construir-y-ordenar, `(lista->abb '(8 3 13 5 10
15))` da el primer árbol, y lo mismo los otros. Verificar no deja usarla en las respuestas: el
ejercicio pide construir el árbol a mano.

**Referencias.** El ejemplo 4-3-construir-y-ordenar dibuja un árbol frondoso y uno flaco con los
mismos siete números; el ejercicio 4-3-09 construye el más bajo posible.

## Ejercicio 4-3-04 — La suma del camino de búsqueda {#ejercicio-4-3-04}

**Ejemplos primero.** En el árbol de la sección:

- `(suma-del-camino 8 abb)` es 8: la búsqueda encuentra el 8 en la raíz;
- `(suma-del-camino 4 abb)` es $8 + 3 + 6 + 4 = 21$;
- `(suma-del-camino 15 abb)` es $8 + 12 + 15 = 35$;
- `(suma-del-camino 5 abb)` es `#f`: la búsqueda pasa por el 8, el 3, el 6 y el 4, y no lo encuentra.

**Los casos** son los de `pertenece-abb?`:

1. el árbol vacío: el número no está, `#f`;
2. el número es la raíz: el camino termina ahí, y la suma es el número;
3. es menor que la raíz: la suma es la raíz más la suma del camino en el izquierdo;
4. es mayor: lo mismo, en el derecho.

**El problema del `#f`.** En los casos 3 y 4, la suma del subárbol puede ser `#f`, y `(+ 8 #f)` es un
error. Antes de sumar hay que mirar el resultado. `let` le pone nombre, `resto`, para no calcularlo
dos veces, y `(and resto (+ (arbol-raiz a) resto))` da `#f` si `resto` es `#f`, y la suma si no.

**Una versión intermedia que falla.** Sin la pregunta:

```scheme sin-ejecutar
(define (suma-del-camino x a)
  (cond ((arbol-vacio? a) #f)
        ((= x (arbol-raiz a)) x)
        ((< x (arbol-raiz a))
         (+ (arbol-raiz a) (suma-del-camino x (arbol-izq a))))
        (else
         (+ (arbol-raiz a) (suma-del-camino x (arbol-der a))))))
```

Para el 4 da 21, pero para el 5 termina en `(+ 4 #f)`, que es un error: las pruebas de los valores
que no están fallan.

**Una trampa más.** Con `(5 (-5 () ()) ())`, el camino del −5 suma 0. En Scheme, 0 no es falso:
solo `#f` lo es, y `(and 0 …)` sigue adelante. Quien viene de C, donde 0 es falso, podría
preguntar `(if (= resto 0) …)` y confundir una suma 0 con «no está». La prueba «una suma que da cero
no es #f» lo comprueba.

::: solucion 4-3-04
:::

**Otras soluciones.** Con un acumulador, la suma de los nodos de arriba viaja hacia abajo, y al
encontrar el número ya está calculada. No hay que mirar ningún resultado intermedio: si se llega al
vacío, `#f`, y si no, la suma. Es una recursión de cola.

::: solucion 4-3-04 con-acumulador
:::

Los casos 3 y 4 de la primera solución solo difieren en el subárbol. Un auxiliar que elige el lado,
`lado-de`, los junta en uno:

::: solucion 4-3-04 con-el-lado
:::

**Referencias.** La búsqueda es la de 4-3-buscar, y `nodos-visitados`, en el mismo ejemplo, cuenta
los nodos del camino en lugar de sumarlos. Un resultado que puede ser `#f`, preguntado antes de
usarlo, aparece en `valor-de` de la sección 3.9.

## Ejercicio 4-3-05 — Un diccionario de palabras {#ejercicio-4-3-05}

**Ejemplos primero.** Con la frase `("la" "casa" "de" "la" "abuela")`, el árbol crece así: `"la"`
entra en la raíz con cuenta 1; `"casa"` es menor que `"la"` con `string<?` y va a la izquierda;
`"de"` va a la izquierda de `"la"` y a la derecha de `"casa"`; el segundo `"la"` encuentra la raíz y
su cuenta pasa a 2; `"abuela"` va a la izquierda de `"casa"`. El inorden da las entradas en orden
alfabético: `(("abuela" . 1) ("casa" . 1) ("de" . 1) ("la" . 2))`.

**A: los casos de `contada`** son los de `insertado`, con una diferencia en el caso del igual:

1. el árbol vacío: una hoja con la entrada `(palabra . 1)`;
2. la palabra es la de la raíz: un nodo nuevo con la misma palabra y la cuenta más uno, y los mismos
   dos subárboles;
3. es menor (`string<?`): un nodo nuevo con la misma raíz y la palabra contada en el izquierdo;
4. es mayor: lo mismo, en el derecho.

El valor de cada nodo es una entrada, no una palabra: para comparar hay que pasar por dos barreras,
`(entrada-palabra (arbol-raiz a))`, una por cada tipo. Es la misma situación que la agenda del
ejercicio 4-2-11.

**B: un acumulador.** `cuentas` necesita el árbol de todas las palabras, insertadas en el orden de la
lista. Es `insertados` del ejemplo 4-3-construir-y-ordenar con `contada` en lugar de `insertado`:
`contadas` lleva el árbol armado hasta ahora como segundo parámetro. Si se escribiera
`(contada (car palabras) (arbol-de (cdr palabras)))`, la última palabra quedaría en la raíz. El
inorden, y con él `cuentas`, sería el mismo: solo cambiaría la forma del árbol, que las pruebas de B
no miran.

**Una versión intermedia que falla.** Si en el caso 2 se devuelve `a` sin cambios, como en
`insertado`, las cuentas se quedan en 1: `(cuentas '("b" "a" "b" "b"))` da
`(("a" . 1) ("b" . 1))`. El caso del igual es justamente donde está la cuenta.

**C: sin mayúsculas.** `string-ci=?` y `string-ci<?` comparan como si las dos cadenas estuvieran en
minúsculas. Con `string<?`, en cambio, `"Sol"` es menor que `"luna"`, porque las mayúsculas van
antes que todas las minúsculas en el orden de los códigos de los caracteres, que es el que usan
Hoot y Racket (el informe R5RS, sección 6.3.4, no fija dónde van las mayúsculas respecto de las
minúsculas); por eso la prueba de B da
`(("Sol" . 1) ("luna" . 1) ("sol" . 1))`. La entrada guarda la palabra que llegó primero: en el caso
2 se reusa `(entrada-palabra (arbol-raiz a))`, no la palabra nueva.

**Diferencias con la fuente.** El programa de *The Scheme Programming Language* que inspira el ejercicio lee
las palabras de un archivo y modifica los nodos en su lugar. Aquí la entrada es una lista de cadenas
y cada inserción devuelve un árbol nuevo, que es lo que pide su ejercicio 12.4.5. Las letras con
tilde se ordenan por su código, no como en un diccionario: `"árbol"` va después de `"zorro"`. Las
pruebas no las usan.

::: solucion 4-3-05
:::

**Otras soluciones.** Las dos versiones de `contada` solo difieren en las dos comparaciones. Si una
función con nombre, `comparacion`, responde uno de los símbolos `<`, `=` o `>`, cada versión de
`contada` es un `case` sobre esa respuesta, y lo único que cambia entre ellas es qué función de
comparación llama. El capítulo 5 da el paso siguiente: una sola `contada` que recibe la comparación
como argumento.

::: solucion 4-3-05 con-comparacion
:::

**Referencias.** La inserción es la de 4-3-insertar; las entradas son pares como los de la tabla de
frecuencias de la sección 3.9. El ejercicio 4-3-06 compara también con una función que devuelve `<`,
`=` o `>`.

## Ejercicio 4-3-06 — Todos los registros con una clave {#ejercicio-4-3-06}

**Ejemplos primero.** En la biblioteca de las pruebas, «Historias de cronopios y de famas» (1962)
está en la raíz; a su izquierda, «El túnel» (1948), y a su derecha, «Rayuela» (1963). Hay tres libros
de 1962: la raíz, «Bomarzo», abajo a la izquierda, y «La muerte de Artemio Cruz», a la izquierda de
«Rayuela». `(libros-del-anio 1962 biblioteca)` los da en preorden: los cronopios, Bomarzo, Artemio
Cruz.

**Por qué hay que mirar los dos lados.** Con repetidos, el invariante es «menores o iguales a la
izquierda, mayores o iguales a la derecha». Si el año buscado es el de la raíz, puede haber más
libros de ese año en los dos subárboles: en la biblioteca, hay uno de cada lado.

**Los casos**, con la respuesta de `comparacion-de-anios`:

1. el árbol vacío: ningún libro, `'()`;
2. `<`: el año es menor que el de la raíz, y solo puede haber libros de ese año a la izquierda;
3. `>`: solo a la derecha;
4. `=`: la raíz es uno de ellos, y va primero, por ser preorden; después los del izquierdo y los del
   derecho, juntados con `append`.

La función no mira el año de la raíz directamente: lo hace `comparacion-de-anios`, y el código
despacha con `case` sobre el símbolo, como el despacho por etiqueta de la sección 4.1.

**B: sin `append`.** Como `preorden-sobre` de la sección 4.2: en el caso 4, primero se ponen los del
derecho delante de `resto`, después los del izquierdo delante de eso, y la raíz adelante de todo.
En los casos 2 y 3, `resto` pasa tal cual, y en el vacío, se devuelve.

**Una versión intermedia que falla.** Copiando `pertenece-abb?`, el caso `=` devolvería solo la
raíz, `(list (arbol-raiz a))`, y la búsqueda de 1962 daría un solo libro. La prueba «tres libros de
1962» falla. Si se siguiera solo el derecho en el caso `=` (por la idea de «los iguales a la
derecha»), se perdería Bomarzo, que está a la izquierda: el invariante de este árbol permite iguales
de los dos lados.

**Lo que Verificar no ve.** Que B no use `append`: la alternativa que escribe A desde B pasa, y una B
escrita como `(append (libros-del-anio anio a) resto)` también pasaría.

::: solucion 4-3-06
:::

**Otras soluciones.** A es B con nada detrás: `(libros-del-anio-sobre anio a '())`. Escribir primero
B y derivar A de ella es lo que hace la versión sin concatenaciones de *Concrete Abstractions*:

::: solucion 4-3-06 a-desde-b
:::

**Referencias.** `preorden-sobre` está en 4-2-recorridos. Pasar `comparacion-de-anios` como
argumento, para que la misma búsqueda sirva con cualquier clave, es del capítulo 5.

## Ejercicio 4-3-07 — El sucesor {#ejercicio-4-3-07}

**Ejemplos primero.** En el árbol de la sección:

- el sucesor del 6 es el 8: el 6 no tiene nada a su derecha, y el siguiente es un antepasado;
- el del 7, que no está, también es el 8;
- el del 3 es el 4, que está abajo, en su subárbol derecho;
- el del 0 es el 1, el menor de todos; el 15 no tiene sucesor, y la función devuelve `defecto`.

**La idea.** Cuando la raíz es mayor que `x`, es un **candidato**: el sucesor es ella, o algún
valor menor que ella y mayor que `x`, que tiene que estar en el izquierdo. Cuando no lo es, la raíz
y todo su izquierdo son menores o iguales que `x`, y el sucesor solo puede estar en el derecho.

**Los tres huecos.**

1. En el árbol vacío no hay ningún valor mayor que `x` que no se haya visto ya: la respuesta es el
   mejor candidato encontrado hasta ahí, que llega como `defecto`. El primer hueco es `defecto`.
2. Si la raíz es mayor que `x`, se busca en el izquierdo, y si ahí no hay nada mejor, la respuesta es
   la raíz: el nuevo valor por defecto es `(arbol-raiz a)`.
3. Si no, se busca en el derecho, `(arbol-der a)`, con el mismo `defecto`.

Así, `defecto` cumple dos papeles: al principio es el valor para «no hay sucesor», y después, el mejor
candidato visto. La traza del sucesor del 6 lo muestra:

```text
(sucesor 6 (8 (3 …) (12 …)) ninguno)    el 8 es mayor que 6: candidato
= (sucesor 6 (3 (1 …) (6 …)) 8)        el 3 no: a la derecha
= (sucesor 6 (6 (4 …) ()) 8)            el 6 no es mayor que 6: a la derecha
= (sucesor 6 () 8)                      vacío: el candidato
= 8
```

**Una versión intermedia que falla.** Si en el hueco 2 se pasa `defecto` en lugar de la raíz, el 8
se olvida: el sucesor del 6 da `ninguno`. Las pruebas «el sucesor de una hoja es un antepasado» y
«un valor que no está» fallan.

::: solucion 4-3-07
:::

**Cuánto cuesta.** Una sola llamada por nivel, como una búsqueda: a lo sumo la altura más uno.

**Otras soluciones.** El inorden da los valores ordenados, y el sucesor es el primero mayor que `x`.
Es corta y su corrección se ve a simple vista, pero recorre todo el árbol:

::: solucion 4-3-07 por-el-inorden
:::

**Referencias.** `menor-abb` (4-3-02) es el caso en que no hay cota: el menor de todos. El ejercicio
4-3-11 usa el menor del subárbol derecho, que es el sucesor de la raíz.

## Ejercicio 4-3-08 — Cuántos hay entre dos cotas {#ejercicio-4-3-08}

**Ejemplos primero.** `(lista->abb '(5 3 8 3 7 5 9 1 5))` tiene nueve valores, con el 3 dos veces y
el 5 tres veces. Entre 3 y 5 hay cinco: los dos 3 y los tres 5. Entre 6 y 8, dos: el 7 y el 8. Con las
cotas cruzadas, como 8 y 3, ninguno.

**Los casos.** Con la raíz `r`:

1. el árbol vacío: 0;
2. `r` < `inf`: la raíz no cuenta, y todo el izquierdo es menor que `r`, así que tampoco. Solo
   puede haber valores en el derecho;
3. `r` > `sup`: todo el derecho es mayor o igual que `r`, y no cuenta. Solo el izquierdo;
4. si no, `r` está entre las cotas: cuenta 1, más los de los dos subárboles.

**Por qué el invariante importa.** El caso 2 descarta el izquierdo porque ahí todo es **menor** que
`r`; el caso 3 descarta el derecho porque ahí todo es **mayor o igual**. Los repetidos van a la
derecha, y los dos descartes siguen valiendo con ellos.

**Una versión intermedia que falla, sin fallar las cuentas.** Recorrer todo el árbol y contar los
nodos que cumplen da los mismos números:

```scheme sin-ejecutar
(define (cantidad-entre a inf sup)
  (if (arbol-vacio? a)
      0
      (+ (if (and (<= inf (arbol-raiz a)) (<= (arbol-raiz a) sup)) 1 0)
         (cantidad-entre (arbol-izq a) inf sup)
         (cantidad-entre (arbol-der a) inf sup))))
```

Pero mira todos los nodos. Las dos pruebas de «poda» lo detectan: sus árboles esconden el símbolo
`no-mirar` en el lado que no hay que recorrer, y esta versión, al compararlo con `<=`, da un error.
Los árboles de esas dos pruebas no son de búsqueda, pero la función correcta nunca se entera.

::: solucion 4-3-08
:::

**Cuánto cuesta.** Los nodos que cuentan se visitan todos, porque hay que contarlos; los demás, solo
los de los dos caminos que bajan buscando las cotas. Con un rango chico en un árbol frondoso, es
cerca de dos búsquedas.

**Otras soluciones.** Con un acumulador `cuenta`, los casos 2 y 3 quedan como llamadas de cola;
el caso 4 sigue teniendo dos llamadas, y una queda pendiente dentro de la otra:

::: solucion 4-3-08 con-acumulador
:::

**Referencias.** El ejercicio 4-3-10 devuelve los valores en lugar de contarlos, con la misma poda.
`insertado-con-repetidos` es la variante de `insertado` que propone el ejemplo
4-3-construir-y-ordenar para que el orden por árbol conserve los repetidos.

## Ejercicio 4-3-09 — Un árbol de altura mínima {#ejercicio-4-3-09}

**Ejemplos primero.**

- `(lista-ordenada->abb '(1 2 3))`: la lista tiene 3 elementos, el medio está en la posición
  `(quotient 3 2)`, que es 1, y es el 2. A su izquierda queda `(1)`, a su derecha `(3)`:
  `(2 (1 () ()) (3 () ()))`.
- `(lista-ordenada->abb '(10 20 30 40))`: el medio está en la posición 2, y es el 30. A la izquierda
  queda `(10 20)`, cuyo medio, en la posición 1, es el 20; a la derecha, `(40)`. El resultado es
  `(30 (20 (10 () ()) ()) (40 () ()))`.
- Con los números del 1 al 7, el árbol es el lleno de altura 2 del ejemplo 4-3-buscar.

**Los casos.** La recursión es sobre la lista, pero no sobre su `cdr`: se parte en dos mitades.

1. la lista vacía: el árbol vacío;
2. si no: con `medio` igual a `(quotient (length lista) 2)`, la raíz es `(list-ref lista medio)`; el
   izquierdo, el árbol de los `medio` primeros, y el derecho, el de los que siguen después del medio,
   `(sin-los-primeros lista (+ medio 1))`.

Las dos mitades son más cortas que la lista, porque el medio no está en ninguna: la recursión
termina. Y el árbol es de búsqueda porque la lista está ordenada: todo lo que queda antes del medio
es menor, y todo lo de después, mayor.

**Una versión intermedia que falla.** Si se olvida el `+ 1`, el derecho es
`(sin-los-primeros lista medio)`, que todavía empieza por el medio. Con un solo elemento, `medio` es
0 y el derecho es la lista entera otra vez: la función se llama a sí misma con el mismo argumento y
no termina. Hay que usar **Detener**.

**Por qué la altura es mínima.** Cada mitad tiene a lo sumo la mitad de los elementos, así que cada
nivel divide por dos lo que queda. Con $n$ elementos, la altura es $\lfloor \log_2 n \rfloor$, la menor
posible: un árbol de altura $h$ tiene a lo sumo $2^{h+1} - 1$ nodos. Con diez elementos, altura 3.

**B, en una línea.** El inorden de un árbol de búsqueda es la lista ordenada de sus valores, y A
arma desde ella el árbol más bajo. Componerlas reacomoda cualquier árbol: la cadena de siete nodos
queda como el árbol lleno.

::: solucion 4-3-09
:::

**Cuánto cuesta.** En cada nivel, `length`, `list-ref`, `primeros` y `sin-los-primeros` recorren
cada lista: el total es del orden de $n \log_2 n$, como el orden por mezcla de la sección 3.6, que
también parte por la mitad.

**Otras soluciones.** Sin contar ni cortar: `arbol-y-resto` arma el árbol de los primeros `n`
elementos y devuelve, junto con él, lo que queda de la lista. Para un `n` mayor que 0, arma primero el
izquierdo con la mitad de los elementos; lo que sobra empieza por la raíz; con el resto arma el
derecho, y devuelve el nodo y lo que sobró del derecho. Cada elemento se mira una vez. El resultado
doble es un par, como `(k . siguiente-semilla)` de `aleatorio`.

::: solucion 4-3-09 en-un-recorrido
:::

**Referencias.** `primeros` y `sin-los-primeros` son las del ejercicio 3-2-08. Insertar los elementos
de una lista en un árbol y recorrerlo en inorden hace las mismas comparaciones que el *quicksort*,
un ordenamiento que el curso todavía no presentó (elige un elemento, el pivote, separa los menores
de los mayores y ordena cada parte de la misma manera), con el primer elemento como pivote: la raíz
es el pivote, y los dos subárboles, las dos particiones. La diferencia es que el árbol es una
estructura, y su recursión sigue a los datos; las particiones del *quicksort* no son partes de la
lista original.

## Ejercicio 4-3-10 — Los elementos entre dos cotas, ordenados {#ejercicio-4-3-10}

**Ejemplos primero.** En el árbol de la sección, entre 4 y 10 están `(4 6 8 10)`; entre 5 y 11,
`(6 8 10)`, porque las cotas no tienen que estar en el árbol; entre 16 y 20, ninguno. Y
`(entre-cotas-sobre abb 9 13 '(fin))` es `(10 12 fin)`.

**Dos ideas juntas.** La poda es la del ejercicio 4-3-08: si la raíz es menor que `inf`, solo se
mira el derecho; si es mayor que `sup`, solo el izquierdo. Y el orden es el del inorden, armado sin
`append` con un parámetro «sobre», como `preorden-sobre` de la sección 4.2:

- el inorden de un nodo sobre `resto` es el del izquierdo, puesto delante de la raíz, puesta delante
  del inorden del derecho sobre `resto`;
- de adentro hacia afuera: primero el derecho sobre `resto`; después la raíz adelante, con `cons`; al
  final, el izquierdo sobre todo eso.

**Los casos de `entre-cotas-sobre`:**

1. el árbol vacío: no agrega nada, `resto`;
2. la raíz es menor que `inf`: los del derecho sobre `resto`;
3. la raíz es mayor que `sup`: los del izquierdo sobre `resto`;
4. si no: los del izquierdo sobre `(cons raíz (los del derecho sobre resto))`.

`entre-cotas` es `entre-cotas-sobre` con `'()`.

**La traza** de `(entre-cotas-sobre (8 (3 …) (12 …)) 4 10 ())`, abreviada: el 8 está entre las
cotas, así que primero se calcula el derecho sobre `()`. En el 12, mayor que 10, solo se mira su
izquierdo, el 10, que está: `(10)`. Con eso, `(8 10)`. Después el izquierdo, el 3, sobre `(8 10)`: el
3 es menor que 4, y solo se mira su derecho, el 6, que da `(4 6)` delante: `(4 6 8 10)`. El 1 nunca
se mira, ni el 15.

**Una versión intermedia que falla.** Si en el caso 4 se pone la raíz delante del izquierdo, en lugar
de entre los dos, `(cons raíz (izquierdo sobre (derecho sobre resto)))`, el resultado es un preorden
podado: `(8 6 4 10)`. Las pruebas de orden fallan.

**Lo que Verificar no ve.** Que no haya `append`. La alternativa de abajo lo usa y pasa todas las
pruebas. Las dos de «poda» sí comprueban que no se baje a la rama equivocada.

::: solucion 4-3-10
:::

**Otras soluciones.** Con `append`, la misma poda, y `entre-cotas-sobre` derivada de `entre-cotas`.
Se lee mejor, pero cada `append` copia la lista de su izquierda:

::: solucion 4-3-10 con-append
:::

**Referencias.** El preorden «sobre» está en 4-2-recorridos; el inorden sin concatenar, en el
ejercicio 4-2-17; la poda, en 4-3-08.

## Ejercicio 4-3-11 — Borrar un elemento {#ejercicio-4-3-11}

**Ejemplos primero.** En el árbol de la sección:

- quitar el 1, una hoja: su lugar queda vacío;
- quitar el 6, que solo tiene el 4 a la izquierda: el 4 sube a su lugar, a la derecha del 3;
- quitar el 3, que tiene dos hijos: el menor de su derecho, `(6 (4 () ()) ())`, es el 4. El 4 pasa a
  ocupar el lugar del 3, y se quita del subárbol derecho, que queda `(6 () ())`. El resultado es
  `(8 (4 (1 () ()) (6 () ())) (12 …))`;
- quitar el 8, la raíz: sube el 10, el menor del derecho.

**Los casos.** Primero, encontrar el valor, como en una búsqueda; después, quitarlo:

1. el árbol vacío: el valor no estaba, y el árbol queda igual;
2. `x` es menor que la raíz: un nodo nuevo con la misma raíz, `x` quitado del izquierdo y el mismo
   derecho;
3. es mayor: lo mismo, del lado derecho;
4. es la raíz y no tiene izquierdo: el resultado es el derecho;
5. es la raíz y no tiene derecho: el izquierdo;
6. es la raíz y tiene los dos: con `s`, el menor del derecho, un nodo nuevo con `s` en la raíz, el
   mismo izquierdo, y el derecho sin `s`.

Los casos 4 y 5 incluyen la hoja: si los dos subárboles están vacíos, el caso 4 devuelve el derecho,
que es el vacío.

**Por qué el caso 6 mantiene el orden.** `s` es mayor que la vieja raíz, así que es mayor que todo
el izquierdo; y es el menor del derecho, así que, sin él, todo lo que queda a la derecha es mayor que
`s`. Quitar `s` del derecho no vuelve a pasar por el caso 6: el menor no tiene hijo izquierdo, y cae en el caso 4.

**Una versión intermedia que falla.** Si en el caso 6 se olvida quitar `s` del derecho, el 4 queda
dos veces: `(8 (4 (1 () ()) (6 (4 () ()) ())) …)`. La prueba «un nodo con dos hijos» falla, y el
árbol ya no es de búsqueda, porque el 4 de abajo no es mayor que el 4 de arriba.

::: solucion 4-3-11
:::

**Lo que se comparte.** Como `insertado`, `sin-elemento` copia solo el camino hasta el nodo quitado
(y, en el caso 6, el camino hasta `s`). El resto se comparte con el árbol original, que no cambia.

**Otras soluciones.** En el caso 6, buscar el menor y después quitarlo con la función general recorre
dos veces el borde izquierdo del derecho. Un auxiliar `sin-el-menor` quita el menor sin compararlo con
nada: baja por la izquierda hasta el nodo sin hijo izquierdo y lo reemplaza por su derecho.

::: solucion 4-3-11 sin-el-menor
:::

Subir el **mayor del izquierdo**, en lugar del menor del derecho, también mantiene el orden, y da
otro árbol. Las pruebas comparan árboles exactos, así que siguen la regla del enunciado.

**Referencias.** `menor-abb` es la del ejercicio 4-3-02; el menor del derecho es el sucesor de la
raíz, como en 4-3-07.

## Ejercicio 4-3-12 — Árboles rojinegros {#ejercicio-4-3-12}

**A: tres preguntas.** Cada invariante es una función:

1. la raíz es negra: `(negro? a)`, que también vale para el vacío;
2. `sin-rojos-seguidos?` sigue la plantilla del árbol con `and`: el nodo no es un rojo con un hijo
   rojo, y lo mismo vale en cada subárbol;
3. `altura-negra` cuenta los negros de los caminos. En el vacío, 0. En un nodo, calcula la de cada
   subárbol; si alguna es `#f`, o si son distintas, el árbol no cumple, y devuelve `#f`; si no, la
   común, más uno si el nodo es negro.

`altura-negra` devuelve un número o `#f`, como `suma-del-camino` del ejercicio 4-3-04, y por eso usa
`let` y `and`. `rojinegro?` necesita un booleano: `(if (altura-negra a) #t #f)` convierte el número
en `#t`.

**Una versión intermedia que falla.** Si `altura-negra` compara solo la cantidad de negros del
camino de más a la izquierda con la del de más a la derecha, el árbol de la prueba «la diferencia de
negros está abajo» pasa por bueno: sus dos caminos de los bordes tienen dos negros, y el que sale a la
derecha del 10 tiene uno. Todos los caminos tienen que coincidir, y la recursión lo comprueba en
cada nodo.

**B: los cuatro casos de `balanceado`.** Un nodo negro `z` con un hijo rojo que tiene un hijo rojo
rompe el invariante 2. Según de qué lado estén el hijo y el nieto, los tres nodos, ordenados, son
`x < y < z` (el negro es el mayor, el del medio o el menor), y los cuatro subárboles que cuelgan de
ellos, de izquierda a derecha, son `a`, `b`, `c` y `d`. En los cuatro casos, el resultado es el mismo:
`y` rojo, con `x` negro a la izquierda (sobre `a` y `b`) y `z` negro a la derecha (sobre `c` y `d`).

- **El orden se conserva**: $a < x < b < y < c < z < d$, antes y después.
- **Los negros también**: antes, cada camino que bajaba a `a`, `b`, `c` o `d` pasaba por un negro de
  los tres; después, pasa por uno de `x` o `z`.
- **Lo que queda**: `y` es rojo, y su padre podría serlo. Por eso `balanceado` se aplica en cada nodo
  del camino al volver de la recursión: el problema sube hasta que desaparece o llega a la raíz, que
  se pinta de negro.

**La inserción.** `insertado-en-rojo` es `insertado` con dos cambios: la hoja nueva es roja (así no
cambia ninguna cantidad de negros), y cada nodo del camino se arma con `balanceado`, que no hace nada
cuando no hay rojos seguidos debajo de un negro.

**Una versión intermedia que falla.** Sin `balanceado`, con `crea-rn`, insertar 40, 20 y 10 da una
cadena negra, roja y roja: la prueba «tres inserciones» falla, y `rojinegro?` del resultado es `#f`.

**C: las seis inserciones**, con la explicación de cada paso:

::: solucion 4-3-12
:::

**La altura.** Con 31 valores insertados en orden, un árbol de búsqueda común es una cadena de altura
30. El rojinegro queda de altura 4, la mínima: lo comprueba la última prueba de B. En general, como
ningún camino tiene dos rojos seguidos y todos tienen los mismos negros, el más largo mide a lo sumo
el doble del más corto, y la altura crece como el logaritmo de la cantidad de nodos. La demostración
es del capítulo 6, que prueba propiedades por inducción.

**Otras soluciones.** Los cuatro casos de `balanceado` construyen lo mismo. Un auxiliar
`reacomodado`, que recibe los tres valores y los cuatro subárboles, escribe esa forma una sola vez, y
cada caso solo dice de dónde sale cada parte:

::: solucion 4-3-12 un-solo-resultado
:::

**Diferencias con la fuente.** *Concrete Abstractions* explica los árboles rojinegros con nodos que se modifican
en su lugar y un enlace al padre, y rebalancea subiendo desde la hoja nueva, con rotaciones. Esta
versión no modifica nada: el rebalanceo sucede al volver de cada llamada recursiva, por casos sobre
el hijo y el nieto, y devuelve un árbol nuevo. Los dos dan árboles rojinegros, pero no siempre los
mismos.

**Referencias.** `insertado` está en 4-3-insertar, y la cadena que resulta de una lista ordenada, en
4-3-construir-y-ordenar. Generalizar la inserción con la comparación como argumento es del capítulo 5.
