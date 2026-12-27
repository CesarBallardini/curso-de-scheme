---
search: false
---

# Soluciones de la sección 4.4

Soluciones de los ejercicios de la sección «[4.4 Árboles n-arios](./seccion-4-4.md)» del
[capítulo 4](./index.md): el ★ del texto y los de su [práctica](./practica-4-4.md), en el orden de la
práctica.

## Ejercicio 4-4-01 — Longitud de camino interna {#ejercicio-4-4-01}

**Ejemplos primero.** Con el árbol de L-99, `(a (f (g)) (c) (b (d) (e)))`:

- `(longitud-de-camino-interna ejemplo)` es 9: la `a` aporta 0, la `f`, la `c` y la `b` aportan 1
  cada una, y la `g`, la `d` y la `e`, 2 cada una;
- una hoja sola tiene longitud 0: su único nodo es la raíz;
- `(suma-de-profundidades '(b (d) (e)) 2)` es 8: si la `b` está a profundidad 2, aporta 2, y sus dos
  hijos, 3 cada uno.

**El parámetro.** La profundidad de un nodo no se ve mirando el nodo: depende de dónde está. Por eso
la función recibe, además del árbol, la profundidad de su raíz. Al bajar a los hijos, la profundidad
crece en uno. Es la misma idea que la altura con acumulador del ejercicio 4-2-12, ahora con un
bosque en el medio.

**Los casos.** La plantilla doble de la sección, con `p` en las dos funciones:

1. un árbol: la profundidad de la raíz, `p`, más las de su bosque, cuyos árboles tienen la raíz a
   profundidad `p + 1`;
2. el bosque vacío: no tiene nodos, y su suma es 0;
3. un bosque no vacío: la suma de su primer árbol más la del resto, todos con la raíz a la misma
   profundidad `p`.

**El diseño en cuatro pasos**, con el árbol de la `b` a profundidad 1:

1. El resultado esperado es $1 + 2 + 2 = 5$.
2. El árbol es la `b` con el bosque `((d) (e))`.
3. Se supone que `(suma-de-profundidades-bosque '((d) (e)) 2)` ya responde: 4.
4. Falta la raíz: $1 + 4 = 5$.

**Una versión intermedia que falla.** El `+ 1` tiene que aparecer en un solo lugar: al pasar de un
nodo a sus hijos. Si se suma también al pasar de un bosque a cada uno de sus árboles, cada nivel
cuenta doble:

```scheme sin-ejecutar
(define (suma-de-profundidades-bosque b p)
  (if (null? b)
      0
      (+ (suma-de-profundidades (car b) (+ p 1))
         (suma-de-profundidades-bosque (cdr b) p))))
```

Con el árbol de L-99, los hijos de la `a` quedan a profundidad 2 y los nietos a 4, y el resultado es
$0 + 3 \cdot 2 + 3 \cdot 4 = 18$. El bosque no es un nivel más del árbol: sus árboles están todos a la
profundidad que recibió.

::: solucion 4-4-01
:::

**La barrera.** La solución nunca toma el `cdr` de un nodo: los hijos salen de `nodo-hijos`. Por eso
pasa las pruebas que Verificar repite con el nodo escrito como `(valor (hijo …))`. Los `car` y `cdr`
de `suma-de-profundidades-bosque` recorren un bosque, que es una lista en las dos representaciones.

**Otras soluciones.** Se puede prescindir del parámetro. Cuando un árbol cuelga de un nodo, cada uno
de sus nodos queda una arista más lejos de la raíz nueva que de la suya. Entonces la longitud de un
árbol es la suma de las longitudes de sus hijos, más uno por cada nodo que cuelga de la raíz, es
decir, más la cantidad de nodos del bosque. La solución usa `cantidad-nodos-bosque` del ejemplo
4-4-arbol-y-bosque, y define las funciones con parámetro a partir de ella, porque las pruebas también
las llaman: un árbol cuya raíz está a profundidad `p` suma `p` más por cada nodo.

::: solucion 4-4-01 sin-parametro
:::

Esta versión cuenta otra vez los nodos de cada bosque en cada nivel: un nodo a profundidad $k$ se
cuenta una vez por cada uno de sus $k$ antepasados, y en una cadena eso da unas $n^2/2$ visitas. La
del parámetro visita cada nodo una sola vez.

**Referencias.** La plantilla doble está en el ejemplo 4-4-arbol-y-bosque; la profundidad que crece al
bajar, en el ejercicio 4-2-12; el camino hasta un nodo, cuyo largo es uno más que su profundidad, en
el ejemplo 4-4-caminos.

## Ejercicio 4-4-02 — ¿Es un árbol n-ario? {#ejercicio-4-4-02}

**Ejemplos primero.**

- `(arbol-nario? '(c))` es `#t`: una hoja, un valor seguido del bosque vacío.
- `(arbol-nario? '(a (f (g)) (c) (b (d) (e))))` es `#t`.
- `(arbol-nario? '((a) (b)))` es `#f`: es una lista de dos hojas, un bosque, y su `car` no es un valor
  simple sino una lista.
- `(arbol-nario? '(a b))` es `#f`: el bosque de la `a` tiene un elemento, `b`, que no es un árbol.
- `(arbol-nario? '())` es `#f`, porque no hay árbol n-ario vacío, pero `(bosque? '())` es `#t`.

**Por qué no se usa la barrera.** `nodo-valor` y `nodo-hijos` suponen que su argumento ya es un
nodo. Un predicado que decide **si** un dato es un nodo tiene que mirar el dato crudo, con `pair?`,
`car` y `cdr`. Es lo mismo que hace `arbol?` en el ejemplo 4-2-dos-arboles-vacios: un predicado de
la representación conoce la representación.

**A. Las dos definiciones, traducidas.** Cada frase de la definición de datos pasa a ser una pregunta,
unidas con `and` y `or`:

- un árbol es un par **y** su `car` es un valor simple **y** su `cdr` es un bosque;
- un bosque es la lista vacía **o** (un par **y** su `car` es un árbol **y** su `cdr` es un bosque).

`arbol-nario?` llama a `bosque?` con el `cdr`, y `bosque?` llama a `arbol-nario?` con el `car` y a sí
misma con el `cdr`: la plantilla doble de la sección, con el dato sin saber todavía qué es. El
`(pair? x)` va primero en los dos casos: `and` deja de evaluar en cuanto algo da `#f`, y así nunca se
pide el `car` de algo que no es un par.

**Pensar en una capa.** Para `(b (d) (e))`: es un par, `b` es un valor simple, y se supone que
`(bosque? '((d) (e)))` ya responde `#t`. Entonces el árbol es un árbol. Para `((a) (b))`, la segunda
pregunta ya falla: `(a)` es un par, no un valor simple.

**Una versión intermedia que falla.** Si se olvida el `(pair? x)` del bosque,

```scheme sin-ejecutar
(define (bosque? x)
  (or (null? x)
      (and (arbol-nario? (car x))
           (bosque? (cdr x)))))
```

funciona con todas las listas, pero `(arbol-nario? '(a (b) . c))` termina pidiendo `(car 'c)`, que es un
error, en lugar de responder `#f`. Un predicado sobre datos cualesquiera no puede suponer nada de su
argumento.

**B. La abreviatura de L-99.** Un árbol de L-99 puede ser dos cosas, y la función tiene un `or` más: un
valor simple solo, que es una hoja, **o** una lista con un valor simple adelante y un bosque **no
vacío** atrás. Ese «no vacío» es el `(pair? (cdr x))`, y es lo que hace que `(a)` no sea un árbol. El
bosque es el mismo de A, con `arbol-l99?` en lugar de `arbol-nario?`.

**Una ambigüedad del enunciado.** L-99 no dice si `(a)` es un árbol. Si se lo aceptara, la hoja `a`
tendría dos escrituras, `a` y `(a)`, y todo árbol del curso sería además un árbol de L-99. Con la
regla del enunciado cada árbol tiene una sola escritura en cada notación, y las dos notaciones no
comparten ningún dato: todo árbol tiene al menos una hoja, que en el curso es una lista de un elemento
y en L-99 no puede serlo. Es la última fila de la tabla.

::: solucion 4-4-02
:::

**Por qué el curso no usa la abreviatura.** En la notación de L-99, un hijo puede ser un valor o una
lista, y cada función sobre el árbol tiene que preguntar cuál es antes de pedirle el valor: hay dos
clases de árbol en lugar de una. En la del curso, todo árbol es un nodo, y los selectores sirven para
todos. La abreviatura ahorra paréntesis al escribir y los cobra al recorrer.

**Referencias.** `arbol?` del ejemplo 4-2-dos-arboles-vacios es el mismo predicado para el árbol
binario; la recursión mutua de `par?` e `impar?` está en la sección 1.8, y la plantilla doble, en el
ejemplo 4-4-arbol-y-bosque. La sección 4.5 vuelve a mirar datos crudos: una lista cualquiera con listas
adentro.

## Ejercicio 4-4-03 — Nodos de abajo hacia arriba {#ejercicio-4-4-03}

**Ejemplos primero.**

- Una hoja: `(posorden-nario '(c))` es `(c)`.
- La `b` con dos hojas: `(posorden-nario '(b (d) (e)))` es `(d e b)`, los hijos y después la `b`.
- El árbol de la sección: `(g f c d e b a)`. La `g` va antes que la `f`, su madre; la `d` y la `e`,
  antes que la `b`; y la `a`, al final de todo.
- El bosque vacío: `(posorden-bosque '())` es `()`.

Es el **posorden** del ejemplo 4-2-recorridos, con un bosque en lugar de los dos hijos: en el binario,
el izquierdo, el derecho y la raíz; aquí, todos los hijos en orden, y la raíz.

**Los casos.** Uno para el árbol, dos para el bosque, como en la plantilla de la sección:

1. un árbol: el posorden de su bosque, seguido de la lista de su valor;
2. el bosque vacío: `()`;
3. un bosque no vacío: el posorden del primer árbol, seguido del posorden del resto.

**El diseño en cuatro pasos**, con la `b`:

1. El resultado esperado es `(d e b)`.
2. El árbol es la `b` con el bosque `((d) (e))`.
3. Se supone que `(posorden-bosque '((d) (e)))` ya responde `(d e)`.
4. Falta la raíz, al final: `(append '(d e) (list 'b))`.

**Una versión intermedia que falla.** El valor va al final, y es tentador pasárselo solo a `append`,
sin envolverlo:

```scheme sin-ejecutar
(define (posorden-nario a)
  (append (posorden-bosque (nodo-hijos a))
          (nodo-valor a)))
```

`append` junta listas, y `(nodo-valor a)` no es una lista: la hoja `(c)` da `(append '() 'c)`, que es
`c`, un símbolo y no una lista, y la `b` llega a `(append 'e '())`, que es un error: el primer
argumento de `append` tiene que ser una lista. El valor va envuelto en una lista,
`(list (nodo-valor a))`.

::: solucion 4-4-03
:::

**La barrera.** Los hijos salen de `nodo-hijos` y el valor, de `nodo-valor`. Una versión que tome
`(cdr a)` funciona con la representación de la sección, pero falla con la que Verificar usa al final, en la
que el nodo es `(valor (hijo …))`: allí `(cdr a)` es una lista de un solo elemento, el bosque entero, y
la función lo trata como si fuera un árbol.

**Otras soluciones.** Cada `append` copia su primera lista, y en un árbol alto los valores de abajo se
copian una vez por cada antepasado. Con un parámetro `resto`, como `preorden-sobre` del ejemplo
4-2-recorridos, no se copia nada: `posorden-nario-sobre` pone el posorden de un árbol delante de
`resto`. Como la raíz va al final, es lo primero que se agrega: va delante de `resto`, y los hijos van
delante de eso. `posorden-bosque-sobre` pone el primer árbol delante de lo que dan los demás.

::: solucion 4-4-03 sobre
:::

**Referencias.** `posorden` y `preorden-sobre` del ejemplo 4-2-recorridos; la plantilla doble del
ejemplo 4-4-arbol-y-bosque; `invertida-sobre` de la sección 3.7 es la misma idea en una lista. El
ejercicio 4-4-06 escribe el preorden.

## Ejercicio 4-4-04 — Los otros dos modelos de directorios {#ejercicio-4-4-04}

**El árbol en cada modelo.** Se escribe de afuera hacia adentro, carpeta por carpeta, en el orden del
dibujo:

::: solucion 4-4-04
:::

**A: tres casos, dos llamadas.** La definición del modelo 1 tiene tres líneas, y la función, un caso
por línea:

1. la carpeta vacía no tiene archivos: 0;
2. si el primer elemento es una cadena, es un archivo: 1 más los del resto;
3. si no, es una carpeta: sus archivos más los del resto.

`string?` decide entre los casos 2 y 3. El caso 3 llama dos veces a la misma función, una con el
`car` y otra con el `cdr`: no hay función para el bosque, porque una carpeta y su resto son la misma
clase de dato, una lista. Es la recursión sobre el `car` y sobre el `cdr` que la sección 4.5 usa
para cualquier lista con listas adentro.

**El diseño en cuatro pasos**, con la carpeta `capitulos`, `(("arbol.svg" "notas.txt") "cap1.md"
"cap2.md")`:

1. El resultado esperado es 4.
2. El primer elemento es una carpeta, `figuras`, y el resto es `("cap1.md" "cap2.md")`.
3. Se supone que la función ya responde para las dos partes: 2 y 2.
4. Se suman: 4.

**B: un registro y un contenido mezclado.** En el modelo 2, la carpeta vuelve a tener nombre, y por
eso es un registro con dos selectores. La plantilla doble de la sección se aplica con el contenido en
el lugar del bosque: `cantidad-archivos-v2` pasa el contenido a `cantidad-archivos-contenido`, que es
la plantilla de una lista con una pregunta más. Cada elemento puede ser de dos clases, y la pregunta
`string?` las separa: un archivo suma 1, y una carpeta suma lo que diga `cantidad-archivos-v2`.

**Una versión intermedia que falla.** Si se olvida que un elemento puede ser una carpeta, y cada
elemento cuenta 1, la cuenta da los elementos del primer nivel: en `curso`, 3, porque `capitulos` y
`codigo` cuentan como un archivo cada una.

```scheme sin-ejecutar
(define (cantidad-archivos-contenido l)
  (if (null? l)
      0
      (+ 1 (cantidad-archivos-contenido (cdr l)))))
```

Es `length` con otro nombre. La definición de datos dice que hay dos clases de elementos, y la
función necesita una pregunta para cada una.

**La barrera.** `cantidad-archivos-v2` toma el contenido con `carpeta-v2-contenido`, no con `caddr`.
Verificar repite tres pruebas con la carpeta escrita `(carpeta-v2 contenido nombre)`: una solución
que mira adentro de la carpeta con `caddr` recibe el nombre en lugar del contenido, y falla. En el
modelo 1 no hay barrera que respetar: una carpeta es una lista, y se recorre con `car` y `cdr`.

**Tres modelos, tres preguntas.** Cada modelo agrega algo al anterior, y con eso se pueden responder
más preguntas:

| | Modelo 1 | Modelo 2 | Modelo 3 (la sección) |
|---|---|---|---|
| Una carpeta es | una lista de archivos y carpetas | un nombre y una lista mezclada | un nombre, una lista de carpetas y otra de archivos |
| Un archivo es | su nombre | su nombre | un registro con nombre y bytes |
| Para separar las clases | `string?` | `string?` | no hace falta: cada lista tiene una sola clase |
| Funciones para contar | una, con dos llamadas | dos, mutuamente recursivas | dos, más `length` para los archivos |
| Se puede saber | cuántos archivos hay y cómo se llaman | además, los nombres de las carpetas y los caminos | además, los tamaños |

Es lo que *How to Design Programs* llama **refinamiento iterativo**: se empieza por el modelo más
simple que sirve, y se refina cuando aparece una pregunta que no se puede responder. El modelo 3
paga su precisión con una tercera clase de dato, pero ya no necesita preguntar de qué clase es cada
elemento: la forma del registro lo dice. Las respuestas de la tabla de clasificación salen de la
última fila.

**Otras soluciones.** El modelo 1 también se puede leer como árbol y bosque: una carpeta es una lista
de **elementos**, y un elemento es un archivo o una carpeta. Entonces hay dos funciones, como en la
plantilla doble: una para la lista y otra, `archivos-del-elemento`, para un elemento. La segunda tiene
la pregunta `string?`, y la primera queda como la plantilla de una lista. En el modelo 2, la pregunta
puede ser la otra, `carpeta-v2?`: lo que no es una carpeta es un archivo.

::: solucion 4-4-04 por-elemento
:::

**Referencias.** El modelo 3 y `cantidad-archivos` están en el ejemplo 4-4-directorios; la plantilla
doble, en el ejemplo 4-4-arbol-y-bosque; un registro con su predicado, en la sección 4.1; la
recursión sobre el `car` y el `cdr`, en la sección 4.5.

## Ejercicio 4-4-05 — La mayor cantidad de hijos {#ejercicio-4-4-05}

**Ejemplos primero.** Con `numeros`, `(5 (3 (1) (4) (2)) (8) (6 (7)))`:

- `(mayor-ramificacion numeros)` es 3: el 5 tiene tres hijos, el 3 también, el 6 tiene uno y las
  hojas, ninguno;
- `(total-de-hijos numeros)` es $3 + 3 + 1 = 7$;
- `(mayor-etiqueta numeros)` es 8;
- en `(1 (2) (3 (4) (5) (6) (7)))`, la raíz tiene dos hijos y el 3, cuatro: la mayor ramificación
  está abajo, y es 4.

**A: los casos.** La plantilla doble de la sección:

1. un árbol: la cantidad de hijos de la raíz, `(length (nodo-hijos a))`, compite con la mayor de su
   bosque; gana el máximo;
2. el bosque vacío: no tiene nodos, y su mayor ramificación es 0. El 0 sirve de neutro del máximo
   porque ninguna cantidad de hijos es negativa;
3. un bosque no vacío: el máximo entre su primer árbol y el resto.

`length` aparece sobre el bosque, que es una lista: no rompe la barrera.

**El diseño en cuatro pasos**, con `(1 (2) (3 (4) (5) (6) (7)))`:

1. El resultado esperado es 4.
2. La raíz tiene el bosque `((2) (3 (4) (5) (6) (7)))`, de dos árboles.
3. Se supone que `mayor-ramificacion-bosque` ya responde para ese bosque: 4, la del 3.
4. Se combina con los dos hijos de la raíz: `(max 2 4)` es 4.

**Una versión intermedia que falla.** Si se olvida comparar con los hijos de la propia raíz, la
función solo mira el bosque:

```scheme sin-ejecutar
(define (mayor-ramificacion a)
  (mayor-ramificacion-bosque (nodo-hijos a)))
```

Ningún nodo suma nada propio, y todo baja hasta los bosques vacíos: el resultado es 0 para cualquier
árbol. Es la misma forma que la suma sin `(nodo-valor a)`.

**B** cambia el máximo por la suma: cada nodo aporta la cantidad de sus hijos.

**C: el máximo sin neutro.** Para las etiquetas no hay un valor que sirva para el bosque vacío: si
fuera 0, en un árbol de números negativos se colaría un 0 que no está en el árbol, como en el
ejercicio 4-3-02. Por eso `mayor-etiqueta-bosque` recibe un bosque no vacío, y su caso base es el
bosque de **un** árbol, `(null? (cdr b))`. `mayor-etiqueta` cuida esa precondición: si el nodo es una
hoja, su valor es el máximo, y solo si tiene hijos llama a la del bosque.

**D: el arbusto.** Un arbusto no tiene barrera ni valores en las horquillas: es un número o una
lista. La pregunta que distingue los dos casos es `number?`. Una horquilla es, a la vez, el nodo y
la lista de sus ramas, y por eso `mayor-ramificacion-arbusto` toma su `length` y le pasa la misma
lista a `mayor-ramificacion-ramas`. La forma es la de A: una función para el arbusto y otra para la
lista de arbustos, que se llaman entre sí.

::: solucion 4-4-05
:::

**En qué se parecen y en qué no.** El arbusto y el árbol del curso son los dos árboles n-arios, y
las dos recursiones tienen la misma forma. Pero en el árbol del curso todo nodo tiene un valor, y no
hay árbol vacío; en el arbusto, solo las hojas tienen valor, y una horquilla sin ramas, `()`, es un
arbusto. Tampoco hay barrera: el arbusto se recorre preguntando por la forma del dato (número o
lista), como las listas anidadas de la sección 4.5.

**Otras soluciones.** `total-de-hijos` se puede contar de otra manera: cada nodo, salvo la raíz, es
hijo de exactamente uno, así que hay tantos hijos como nodos menos uno. En un bosque, cada árbol
tiene una raíz que no es hija de nadie: se restan tantas como árboles. Esta alternativa usa
`cantidad-nodos-nario` del ejemplo 4-4-arbol-y-bosque, y escribe además `mayor-etiqueta` con un
**candidato** que baja por el árbol, el mayor valor visto hasta ahora, como en la sección 3.7: así no
hace falta un caso base especial para el bosque de un árbol.

::: solucion 4-4-05 contando-nodos
:::

**Referencias.** La plantilla doble y `cantidad-nodos-nario` están en el ejemplo 4-4-arbol-y-bosque;
el máximo sin neutro, en el ejercicio 4-3-02; las listas anidadas que se recorren preguntando por la
forma, en la sección 4.5.

## Ejercicio 4-4-06 — Preorden y apariciones {#ejercicio-4-4-06}

**Ejemplos primero.** Con el árbol de la sección, `(a (f (g)) (c) (b (d) (e)))`:

- `(preorden-nario ejemplo)` es `(a f g c b d e)`: la `a`, después todo el árbol de la `f`, después
  la `c`, después todo el árbol de la `b`;
- `(cadena-en-preorden ejemplo)` es `"afgcbde"`, y `(simbolo-en-preorden ejemplo)`, el símbolo
  `afgcbde`;
- `(apariciones 'b ejemplo)` es 1, y `(apariciones 'z ejemplo)`, 0.

Con números repetidos, en `(1 (2 (1)) (1) (3 (2) (1)))` el 1 aparece cuatro veces: en la raíz, debajo
del 2, como segundo hijo y debajo del 3.

**Los casos.** Las tres preguntas tienen la forma de la plantilla de la sección, y solo cambia lo que
hace cada caso:

| caso | `preorden` | `cadena-en-preorden` | `apariciones` |
|---|---|---|---|
| árbol | el valor, con `cons`, delante del preorden del bosque | el nombre del valor, pegado delante de la cadena del bosque | 1 o 0 según la raíz, más las del bosque |
| bosque vacío | `'()` | `""` | 0 |
| bosque no vacío | `append` del primero y del resto | `string-append` del primero y del resto | `+` del primero y del resto |

Cada caso del bosque vacío es el neutro de su operación: `'()` para `append`, `""` para
`string-append` y 0 para `+`.

**A. El diseño en cuatro pasos**, con la `b`:

1. El resultado esperado es `(b d e)`.
2. El árbol es la `b` con el bosque `((d) (e))`.
3. Se supone que `(preorden-bosque '((d) (e)))` ya responde `(d e)`.
4. La raíz va adelante: `(cons 'b '(d e))`.

A diferencia del posorden del ejercicio 4-4-03, la raíz se agrega con `cons`, que no copia nada. El
bosque sí necesita `append`, porque pega dos listas.

**B. Del símbolo a la cadena, y de vuelta.** Un símbolo no se puede pegar a otro: `string-append`
recibe cadenas. Por eso el recorrido trabaja con cadenas, con `symbol->string` en cada nodo, y el
símbolo se arma una sola vez, al final, con `string->symbol`. La cadena vacía hace en el bosque vacío
lo que hace `'()` en el preorden.

**Una versión intermedia que falla.** Si la conversión a símbolo se hace en cada nodo, el bosque recibe
símbolos de su primer árbol y tiene que pegarlos:

```scheme sin-ejecutar
(define (simbolo-en-preorden a)
  (string->symbol
   (string-append (symbol->string (nodo-valor a))
                  (cadena-en-preorden-bosque (nodo-hijos a)))))

(define (cadena-en-preorden-bosque b)
  (if (null? b)
      ""
      (string-append (simbolo-en-preorden (car b))
                     (cadena-en-preorden-bosque (cdr b)))))
```

En cuanto el árbol tiene un hijo, `string-append` recibe un símbolo, y da un error. Cada función tiene
que devolver siempre la misma clase de dato: la del árbol y la del bosque, cadenas, y el símbolo, solo
afuera.

**C. Apariciones.** Es `apariciones` de la sección 3.4, repartida entre dos funciones. La raíz aporta 1
si es `x` y 0 si no, y el resto lo cuenta el bosque. No termina al encontrar el primero: tiene que
recorrer el árbol entero, porque `x` puede estar más abajo otra vez.

::: solucion 4-4-06
:::

**La barrera.** Verificar repite tres pruebas con el nodo escrito como `(valor (hijo …))`. Las
funciones que toman los hijos con `nodo-hijos` las pasan; las que toman `(cdr a)`, no.

**Otras soluciones.** Una vez escrito el preorden, B y C se pueden responder sobre la lista que
devuelve, con dos funciones de lista del capítulo 3: una que pega los nombres de una lista de símbolos
y otra que cuenta las apariciones en una lista. El árbol se recorre una sola vez, para armar la lista,
y el resto es recursión de listas. Se paga una lista intermedia del tamaño del árbol.

::: solucion 4-4-06 desde-el-preorden
:::

**Con `map`.** La fuente escribe cada función también con `map`, que aplica una función a cada árbol
del bosque y devuelve la lista de los resultados: la función del bosque desaparece, y queda sumar o
concatenar esa lista. Es orden superior, y llega con el capítulo 5; la sección 5.2 vuelve sobre estos
recorridos.

**Referencias.** `preorden` del ejemplo 4-2-recorridos es el mismo recorrido en el árbol binario;
`posorden-nario` está en el ejercicio 4-4-03; `apariciones` sobre una lista, en el ejemplo 3-4-contar;
`pertenece-nario?`, que deja de buscar al encontrar, en el ejemplo 4-4-arbol-y-bosque.

## Ejercicio 4-4-07 — Etiquetas que cumplen {#ejercicio-4-4-07}

**Ejemplos primero.** Con el árbol del enunciado, `(6 (3 (8) (5)) (4 (7) (2 (1) (10))) (9))`:

- `(etiquetas-pares arbol)` es `(6 8 4 2 10)`: el 3, el 5, el 7, el 1 y el 9 quedan afuera;
- sus hojas son el 8, el 5, el 7, el 1, el 10 y el 9, y `(hojas-pares arbol)` es `(8 10)`: el 6, el 4
  y el 2 son pares, pero no son hojas;
- `(todas-las-hojas-pares? arbol)` es `#f`, por el 5, el 7, el 1 y el 9;
- `(impares-tachadas '(6 (3 (8) (5)) (9)))` es `(6 (#f (8) (#f)) (#f))`.

**A: los casos.** Es la plantilla doble con una lista como resultado, como `caminos` del ejemplo
4-4-caminos:

1. un árbol: si el valor es par, va adelante de los pares del bosque; si no, quedan solo los del
   bosque. Un padre impar no esconde a sus hijos: el bosque se recorre igual;
2. el bosque vacío: ningún valor, `'()`;
3. un bosque no vacío: los pares del primer árbol, pegados con `append` a los del resto, en orden.

**B: la hoja, primero.** La función del árbol tiene ahora tres casos: un nodo con hijos solo pasa la
pregunta a su bosque; una hoja par da la lista de su valor; una hoja impar, la lista vacía.

**C: el diseño en cuatro pasos**, con `(1 (3 (2) (4)) (6))`:

1. El resultado esperado es `#t`: las hojas son el 2, el 4 y el 6. La raíz impar no importa, porque no
   es una hoja.
2. La raíz tiene el bosque `((3 (2) (4)) (6))`.
3. Se supone que `todas-las-hojas-pares-bosque?` ya responde para ese bosque: `#t`.
4. La raíz no es hoja: la respuesta es la del bosque.

El bosque vacío responde `#t`: no tiene ninguna hoja impar, como «todos los elementos de la lista
vacía cumplen» del capítulo 3. El bosque no vacío pide las dos cosas con `and`, y deja de mirar en
cuanto encuentra una hoja impar.

**Una versión intermedia que falla.** Si la función del árbol no pregunta primero si es una hoja:

```scheme sin-ejecutar
(define (todas-las-hojas-pares? a)
  (todas-las-hojas-pares-bosque? (nodo-hijos a)))
```

Una hoja tiene el bosque vacío, que responde `#t` sin mirar el valor, y la función da `#t` para
cualquier árbol: con la hoja `(5)` también. El valor de una hoja es lo único que se pregunta, y solo
la función del árbol lo ve.

**D: un árbol nuevo.** Una función que devuelve un árbol arma un nodo con `crea-nodo`: el valor,
cambiado o no, y el bosque que devuelve la función del bosque, que arma la lista de los árboles
tachados con `cons`, uno por uno. El árbol que se recibe no cambia.

::: solucion 4-4-07
:::

**¿Por qué tachar y no quitar?** La fuente de D, un laboratorio de Berkeley, conserva los impares y
reemplaza los pares por la lista vacía; aquí se fija `even?` y se tachan los impares, con `#f`. En los
dos casos se **reemplaza**: quitar un nodo interno dejaría a sus hijos sin padre, y habría que decidir
qué hacer con ellos (¿suben al lugar del nodo? ¿se van con él?). Reemplazar el valor conserva la forma
del árbol, y la pregunta no aparece. `#f` no se confunde con ningún entero.

**Una sola pregunta, fija.** Las cuatro funciones preguntan `even?`. Con otra condición (los
múltiplos de 3, los positivos) habría que escribirlas de nuevo, cambiando solo esa pregunta. En el
capítulo 5 la condición pasa a ser un argumento, y cada función se escribe una sola vez.

**Otras soluciones.** En dos pasos: primero se aplana el árbol en una lista, la de todos sus valores
en preorden o la de sus hojas, y después se trabaja sobre la lista, con `solo-pares` y `todos-pares?`,
dos recursiones de lista como las del capítulo 3. Separa el recorrido del árbol de la pregunta,
aunque arma una lista intermedia entera, y C ya no deja de mirar en la primera hoja impar.

::: solucion 4-4-07 en-dos-pasos
:::

**Referencias.** La lista armada con `append` en el bosque está en el ejemplo 4-4-caminos; las hojas
de un árbol binario, en el ejercicio 4-2-04; `and` y `or` sobre un bosque, en `pertenece-nario?` del
ejemplo 4-4-arbol-y-bosque.

## Ejercicio 4-4-08 — Caminos y niveles {#ejercicio-4-4-08}

**Ejemplos primero.** Con el árbol de la sección, `(a (f (g)) (c) (b (d) (e)))`:

- `(camino-a-hoja? '(a b d) ejemplo)` es `#t`, y también `(a f g)` y `(a c)`;
- `(a b)` da `#f`: la `b` no es una hoja; `(a c x)` da `#f`: la lista sigue después de la hoja `c`;
- `(b d)` da `#f`, porque no empieza en la raíz, y `(a f d)`, también, porque la `d` no es hija de la
  `f`;
- `(etiquetas-del-nivel-nario ejemplo 2)` es `(f c b)`, y con 3, `(g d e)`; con 4, `()`.

**A. Los casos salen de los dos datos.** La función recibe una lista y un árbol, y la lista manda
primero: si está vacía, no es un camino. Si no, su primer valor tiene que ser el de la raíz. Después
decide el árbol:

1. si la raíz es una hoja, el camino termina ahí: el resto de la lista tiene que estar vacío;
2. si no, el resto de la lista tiene que ser un camino en alguno de los hijos.

Ese «alguno» es la función del bosque: falso para el bosque vacío, y para uno no vacío, el primer
árbol **o** el resto. Es la forma de `pertenece-bosque?` del ejemplo 4-4-arbol-y-bosque. El `or` es
importante cuando dos hermanos tienen el mismo valor: en `(1 (2 (5)) (2 (6)) (7))`, el camino
`(1 2 6)` no sigue por el primer 2, y la búsqueda tiene que probar con el segundo.

**Pensar en una capa.** Para `(a b d)`: la `a` coincide, la raíz no es hoja, y se supone que
`(camino-a-hoja-bosque? '(b d) hijos)` ya responde. Responde `#t` porque el tercer hijo, la `b`,
coincide con la `b` y su bosque tiene a `(d)` como camino.

**Una versión intermedia que falla.** Si la función solo mira la lista, y no si el nodo es una hoja,

```scheme sin-ejecutar
(define (camino-a-hoja? l a)
  (and (pair? l)
       (equal? (car l) (nodo-valor a))
       (or (null? (cdr l))
           (camino-a-hoja-bosque? (cdr l) (nodo-hijos a)))))
```

responde si la lista es un camino que **empieza** en la raíz, termine donde termine: `(a b)` da `#t`.
El final del camino depende del árbol, no de la lista.

**B. El nivel n de un árbol** es el nivel `n - 1` de su bosque, porque cada hijo está un nivel más
abajo que la raíz; el nivel 1 es la lista de la raíz. El bosque junta los niveles de sus árboles con
`append`, de izquierda a derecha, y el bosque vacío no tiene nodos en ningún nivel. Si el árbol no
llega a ese nivel, se acaban los bosques antes de que `n` llegue a 1, y la respuesta es `()`.

Comparado con `etiquetas-del-nivel` del ejercicio 4-2-02, desaparece el caso del árbol vacío, que el
árbol n-ario no tiene, y aparece el del bosque vacío. El `append` del izquierdo y el derecho pasa a la
función del bosque.

::: solucion 4-4-08
:::

**La barrera.** Las tres últimas pruebas cambian la representación del nodo. `nodo-hoja?` pregunta con
`nodo-hijos`, y sigue funcionando.

**Otras soluciones.** Con `caminos` del ejemplo 4-4-caminos, A se responde buscando la lista entre todos
los caminos, con `pertenece?` de la sección 3.2, que compara con `equal?`. Es corto, pero arma todos los
caminos aunque el buscado sea el primero.

::: solucion 4-4-08 con-caminos
:::

B tiene otra lectura, por bosques enteros: el nivel 1 de un bosque son sus raíces, y el nivel `n` es
el nivel `n - 1` del bosque de todos los hijos de todos sus árboles, juntos en una sola lista. Un árbol
es un bosque de un solo árbol. Aquí la recursión no alterna entre árbol y bosque: baja un nivel entero
en cada paso. Es la idea del recorrido en anchura, que vuelve en la sección 4.7.

::: solucion 4-4-08 por-bosques
:::

**Referencias.** `etiquetas-del-nivel` del ejercicio 4-2-02 (L-99 P62B, en el árbol binario);
`caminos` y `camino-hasta` del ejemplo 4-4-caminos; `pertenece?` de la sección 3.2.

## Ejercicio 4-4-09 — Las sumas de los caminos {#ejercicio-4-4-09}

**Ejemplos primero.** Con `numeros`, `(5 (3 (1) (4) (2)) (8) (6 (7)))`, los caminos son `(5 3 1)`,
`(5 3 4)`, `(5 3 2)`, `(5 8)` y `(5 6 7)`:

- `(sumas-de-caminos numeros)` es `(9 12 10 13 18)`, en el orden de las hojas;
- `(mayor-suma-de-camino numeros)` es 18, y `(menor-suma-de-camino numeros)`, 9;
- una hoja sola tiene un camino, que suma su valor: `(sumas-de-caminos '(4))` es `(4)`.

**A** es una recursión sobre una lista, del capítulo 3, con la forma de `con-raiz-adelante` del
ejemplo 4-4-caminos: donde aquella pone el valor adelante con `cons`, esta lo suma con `+`.

**B: los casos.** Son los de `caminos`, con sumas en lugar de listas:

1. una hoja: un solo camino, que suma su valor, `(list (nodo-valor a))`;
2. un nodo con hijos: las sumas de su bosque empiezan en un hijo; con el valor del nodo sumado a cada
   una, empiezan en la raíz. Eso hace `incrementadas`;
3. el bosque vacío: ninguna suma, `'()`;
4. un bosque no vacío: las sumas del primer árbol pegadas con `append` a las del resto.

**El diseño en cuatro pasos**, con el árbol del 3, `(3 (1) (4) (2))`:

1. El resultado esperado es `(4 7 5)`.
2. El 3 tiene el bosque `((1) (4) (2))`.
3. Se supone que `sumas-de-caminos-bosque` ya responde para ese bosque: `(1 4 2)`.
4. Falta el 3 en cada camino: `(incrementadas 3 '(1 4 2))` es `(4 7 5)`.

**C: sin neutro.** La mayor suma de un árbol es su valor más la mayor de su bosque. Para el bosque
vacío no hay un número que sirva: un 0 se colaría en un árbol de valores negativos, como en el
ejercicio 4-4-05. Por eso la función del bosque recibe un bosque no vacío, y la del árbol separa la
hoja.

**Una versión intermedia que falla.** Con el caso de la hoja escrito como el de cualquier nodo y un
bosque vacío que da 0:

```scheme sin-ejecutar
(define (mayor-suma-de-camino a)
  (+ (nodo-valor a)
     (mayor-suma-de-camino-bosque (nodo-hijos a))))

(define (mayor-suma-de-camino-bosque b)
  (if (null? b)
      0
      (max (mayor-suma-de-camino (car b))
           (mayor-suma-de-camino-bosque (cdr b)))))
```

Con valores positivos funciona: el 0 del final de cada bosque nunca gana. Con
`(-1 (-5) (-2 (-1)))` da $-1$, cuando los caminos suman $-6$ y $-4$: el 0 del final del bosque de la
raíz le gana a los dos, y el resultado es el camino de un solo nodo, que no termina en una hoja. Con
`min` el error aparece al revés, con valores positivos: la menor suma de `numeros` sería 5.

::: solucion 4-4-09
:::

**Otras soluciones.** La suma se puede llevar **hacia abajo**, como la profundidad del ejercicio
4-4-01: un parámetro `s` guarda la suma del camino desde la raíz hasta el padre del nodo. Al llegar a
una hoja, el camino termina, y su suma es `s` más el valor de la hoja. Todos los árboles de un bosque
reciben la misma `s`, la de su padre. Ya no hace falta `incrementadas`: cada suma se completa en su
hoja.

::: solucion 4-4-09 suma-hacia-abajo
:::

La más directa reusa `caminos` del ejemplo 4-4-caminos, y todo lo demás es trabajo sobre listas:
sumar cada camino, y buscar el mayor o el menor de una lista no vacía. Arma todos los caminos
enteros, con sus valores repetidos en cada camino que pasa por el mismo nodo, para quedarse con un
número.

::: solucion 4-4-09 con-caminos
:::

**Referencias.** `caminos` y `con-raiz-adelante` están en el ejemplo 4-4-caminos; el parámetro que
baja, en el ejercicio 4-4-01; el máximo sin neutro, en los ejercicios 4-3-02 y 4-4-05.

## Ejercicio 4-4-10 — El espejo de un árbol n-ario {#ejercicio-4-4-10}

**Ejemplos primero.**

- Una hoja es su propio espejo: `(espejo-nario '(c))` es `(c)`.
- La `b` con dos hojas: `(espejo-nario '(b (d) (e)))` es `(b (e) (d))`.
- El árbol de la sección: `(a (b (e) (d)) (c) (f (g)))`. Los hijos de la `a` quedan al revés, `b`, `c`,
  `f`, y los de la `b` también; la `f` tiene un solo hijo, y la `c` ninguno, y no cambian.
- Una cadena, en la que cada nodo tiene un solo hijo, queda igual.
- Reflejar dos veces deja el árbol como estaba.

**En el binario, en el n-ario.** `espejo` del ejemplo 4-2-espejo intercambia los dos hijos de cada nodo:
el nuevo izquierdo es el espejo del viejo derecho, y al revés. Con un bosque, «intercambiar» pasa a ser
**invertir** una lista, y cada árbol de la lista se refleja también. El nodo no hace nada nuevo: arma
un nodo con el mismo valor y el bosque reflejado. La inversión está toda en el bosque.

**Los casos.**

1. un árbol: `crea-nodo` con su valor y el espejo de su bosque;
2. el bosque vacío: `()`;
3. un bosque no vacío: el espejo del resto, y **al final** el espejo del primer árbol.

El caso 3 es `reversa` de la sección 3.3, con un cambio: lo que se pone al final no es el primer
elemento sino su espejo.

**El diseño en cuatro pasos**, con el bosque de la `a`, `((f (g)) (c) (b (d) (e)))`:

1. El resultado esperado es `((b (e) (d)) (c) (f (g)))`.
2. El primer árbol es `(f (g))`, y el resto, `((c) (b (d) (e)))`.
3. Se supone que el espejo del resto ya da `((b (e) (d)) (c))`, y que `(espejo-nario '(f (g)))` da
   `(f (g))`.
4. El espejo del primero va al final: `(append '((b (e) (d)) (c)) (list '(f (g))))`.

**Una versión intermedia que falla.** Si se invierte el bosque pero se olvida reflejar cada árbol,

```scheme sin-ejecutar
(define (espejo-bosque b)
  (if (null? b)
      '()
      (append (espejo-bosque (cdr b))
              (list (car b)))))
```

los hijos de la raíz quedan al revés, pero los de más abajo no: el árbol de la sección da
`(a (b (d) (e)) (c) (f (g)))`. La prueba con el árbol de números, que tiene hijos en dos niveles, lo
descubre. La versión opuesta, que refleja cada árbol pero no invierte, devuelve el árbol sin cambios.

::: solucion 4-4-10
:::

**La barrera.** El resultado es un árbol, y se arma con `crea-nodo`. Una versión que lo arme con `cons`
funciona con la representación de la sección, pero no con la que Verificar usa al final: allí el resultado
esperado es `(b ((e ()) (d ())))`, y `cons` daría otra cosa.

**Otras soluciones.** Cada `append` del bosque copia lo ya reflejado, y un nodo con $k$ hijos hace del
orden de $k^2/2$ pasos, como la `reversa` de la sección 3.3. Con un acumulador, como `invertida-sobre` de
la sección 3.7, cada árbol reflejado pasa adelante de los ya hechos, y el último que pasa queda
primero: una sola pasada, sin copiar.

::: solucion 4-4-10 acumulador
:::

**Referencias.** `espejo` del ejemplo 4-2-espejo; `reversa` (3.3) e `invertida-sobre` (3.7); la
simetría del ejercicio 4-2-03, que compara un árbol con su espejo.

## Ejercicio 4-4-11 — El árbol del mundo {#ejercicio-4-4-11}

**Ejemplos primero.** En `mundo`:

- las ciudades de la provincia de San Juan son `("San Juan" "Caucete")`, y las de una ciudad sola,
  como `(crea-nodo "Rafaela" '())`, son `("Rafaela")`;
- `(pais-de "Rosario" mundo)` es `"Argentina"`, y `(pais-de "Biobío" mundo)`, `"Chile"`: una
  provincia también tiene país;
- `(pais-de "Mundo" mundo)` y `(pais-de "Lima" mundo)` son `#f`;
- `(en-mayusculas "Río Cuarto")` es `"RÍO CUARTO"`.

**A: las hojas.** Las ciudades son las hojas del árbol. Con la plantilla doble, la función del árbol
tiene dos casos, porque la pregunta distingue hojas de nodos internos:

1. una hoja es una ciudad: su lista de ciudades es la que la tiene solo a ella;
2. un nodo con hijos (el mundo, un país, una provincia) no es una ciudad: sus ciudades son las de su
   bosque.

La del bosque junta con `append` las ciudades del primer árbol y las del resto, como `caminos-bosque`
del ejemplo 4-4-caminos. Pensando en una capa: si `ciudades-bosque` da las ciudades de las tres
provincias de la Argentina, en orden, esas son las ciudades del país.

**Una versión intermedia que falla.** Si la función del árbol pone siempre el valor del nodo en la
lista, como hace un preorden, la provincia de San Juan aparece junto a su capital:

```scheme sin-ejecutar
(define (ciudades a)
  (cons (nodo-valor a) (ciudades-bosque (nodo-hijos a))))
```

Con la provincia de San Juan da `("San Juan" "San Juan" "Caucete")`: el primer `"San Juan"` es la provincia. Lo que
hace de un nodo una ciudad no es su nombre, sino que no tenga hijos.

**B: el camino ya sabe el país.** `camino-hasta` devuelve la lista de los nombres desde la raíz hasta
el lugar: para Rosario, `("Mundo" "Argentina" "Santa Fe" "Rosario")`. El país es el segundo
elemento, el del nivel 2. Hay dos casos sin país: el camino vacío, cuando el lugar no está, y el
camino `("Mundo")`, que tiene un solo elemento. `cadr` sobre el camino no rompe la barrera: el
camino es una lista de nombres, no un nodo.

**Una ambigüedad.** Un nombre puede estar dos veces: `"Santa Fe"` es una provincia y una ciudad, y
`"Valparaíso"` también. `camino-hasta` encuentra el primero en preorden, la provincia, pero las dos
están en el mismo país, así que la respuesta no cambia. Si dos países tuvieran una ciudad con el mismo
nombre, `pais-de` respondería con el primero, de izquierda a derecha.

**C: un árbol nuevo.** `en-mayusculas` es una recursión sobre la lista de caracteres de la cadena,
del capítulo 3: `char-upcase` a cada uno, y `list->string` al final. Con las tildes también funciona:
`#\í` pasa a `#\Í`. `arbol-en-mayusculas` arma un nodo nuevo con `crea-nodo`, con el valor cambiado
y el bosque cambiado; la del bosque arma una lista nueva con `cons`, árbol por árbol. El árbol
resultante tiene la misma forma que el original, y `mundo` no cambia.

**D: qué operación va en cada hueco.** Cada hueco se aplica a algo, y lo que importa es la clase de
ese algo:

- en `ciudades-san`, `a` es un **nodo**: `(null? (nodo-hijos a))` pregunta si es una ciudad, y
  `(nodo-valor a)`, dos veces, da su nombre; el último hueco pasa al bosque con `(nodo-hijos a)`;
- en `ciudades-san-bosque`, `b` es un **bosque**, una lista común: `(car b)` es su primer árbol, y
  `(cdr b)`, el resto.

Con `car` y `cdr` en todos los huecos, el programa también da la respuesta correcta en `mundo`, y por
eso esa versión es tentadora: así está escrito el original de Berkeley antes de pedir la corrección.
Pero falla con la otra representación de las pruebas, en la que el nodo es `(valor (hijo …))` y el
`cdr` de una hoja, `(())`, no es la lista vacía.

::: solucion 4-4-11
:::

**Otras soluciones.** `pais-de` no necesita el camino entero: alcanza con preguntar, país por país,
si el lugar está en él, con `pertenece-nario?` del ejemplo 4-4-arbol-y-bosque. El primer país que
lo contiene es la respuesta. `pais-entre` recorre los hijos de la raíz como una lista, sin bajar por
su cuenta: la búsqueda en profundidad la hace `pertenece-nario?`.

::: solucion 4-4-11 pais-por-pais
:::

`ciudades-san` también sale de `ciudades`: las ciudades «San» son las de la lista de ciudades que
cumplen `empieza-con-san?`. `solo-san` es la plantilla de filtrar del capítulo 3, con la pregunta
fija.

::: solucion 4-4-11 filtrando-ciudades
:::

**Lo que viene.** `en-mayusculas` es una transformación fija, y `solo-san`, un filtro con la pregunta
fija; con el capítulo 5, `arbol-en-mayusculas` pasa a recibir la transformación como argumento, y
`solo-san`, la pregunta. Los apuntes de Berkeley recorren el mismo árbol del mundo también **en
anchura**, nivel por nivel: primero el mundo, después todos los países, después todas las
provincias. Ese orden necesita una lista de árboles pendientes, y llega con los grafos, en la sección
4.7. La primera palabra de un nombre se mira con `substring` y `string=?`: «Santa Fe» empieza con las
letras «San», pero su primera palabra es «Santa».

## Ejercicio 4-4-12 — ¿Qué árbol devuelve? {#ejercicio-4-4-12}

**Cómo leer `misterio`.** `misterio-desde` recibe un árbol y un número, `arriba`, y arma un nodo
nuevo cuyo valor es el del nodo más `arriba`. A sus hijos les pasa ese valor nuevo como su `arriba`.
La raíz empieza con 0. Entonces, cada nodo queda con su valor más el valor nuevo de su padre, que a su
vez era el del padre más el del abuelo, y así hasta la raíz: la **suma del camino** que baja de la
raíz hasta él. Es un acumulador que baja por el árbol, como la profundidad del ejercicio 4-4-01, y el
que *How to Design Programs* lleva por un árbol genealógico en su sección de acumuladores.

**Cómo leer `enigma`.** Una hoja se copia. Un nodo con hijos suma 100 a su valor y se queda con
`(cdr (nodo-hijos a))`: su bosque sin el primer árbol. El `cdr` se aplica a un bosque, una lista, y
no rompe la barrera. Lo que cuelga del primer hijo desaparece entero, porque `enigma` nunca lo visita.
Un nodo que tenía un solo hijo queda sin hijos, con la forma de una hoja, pero con los 100 sumados.

Con `arbol-a`, `misterio` da un árbol de la misma forma, con las sumas de los caminos:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  m3 [label="3"]
  m5 [label="5"]
  m4a [label="4"]
  m6a [label="6"]
  m9a [label="9"]
  m9b [label="9"]
  m4b [label="4"]
  m6b [label="6"]
  m3 -> m5
  m3 -> m4a
  m5 -> m6a
  m5 -> m9a
  m4a -> m9b
  m4a -> m4b
  m4b -> m6b
}
```

En `arbol-b`, `enigma` conserva solo los nodos del borde grueso: los demás cuelgan de un primer hijo.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  b1 [label="1", color="#e8590c", penwidth=2.5]
  b2 [label="2"]
  b3 [label="3", color="#e8590c", penwidth=2.5]
  b4 [label="4", color="#e8590c", penwidth=2.5]
  b5 [label="5"]
  b6 [label="6"]
  b7 [label="7", color="#e8590c", penwidth=2.5]
  b9 [label="9"]
  b8a [label="8", color="#e8590c", penwidth=2.5]
  b8b [label="8"]
  b1 -> b2
  b1 -> b3
  b1 -> b4
  b2 -> b5
  b3 -> b6
  b3 -> b7
  b7 -> b9
  b7 -> b8a
  b4 -> b8b
}
```

Y el resultado, `(101 (103 (107 (8))) (104))`:

```dot
digraph {
  node [shape=circle, fontsize=11]
  ordering=out
  e101 [label="101"]
  e103 [label="103"]
  e104 [label="104"]
  e107 [label="107"]
  e8 [label="8"]
  e101 -> e103
  e101 -> e104
  e103 -> e107
  e107 -> e8
}
```

::: solucion 4-4-12
:::

**Los nombres.** Un nombre dice qué devuelve la función. `misterio` devuelve un árbol con las sumas
desde la raíz: `con-sumas-desde-la-raiz`. `enigma` devuelve el árbol sin los primeros hijos:
`sin-primeros-hijos`. Las órdenes (`sumar-ancestros`, `podar-primero`) no dicen qué se obtiene, y
`suma-de-ancestros` promete un número.

**Sin `map`.** En las fuentes, de Berkeley, las dos funciones recorren los hijos con `map` y una
`lambda`; aquí, cada una tiene su función para el bosque. En el capítulo 5, `misterio-bosque` y
`enigma-bosque` se vuelven una línea.

**Referencias.** Las sumas de los caminos están en el ejercicio 4-4-09; el parámetro que baja, en el
ejercicio 4-4-01; el árbol nuevo armado con `crea-nodo` y `cons`, en `impares-tachadas` del ejercicio
4-4-07.

## Ejercicio 4-4-13 — De n-ario a binario {#ejercicio-4-4-13}

**Ejemplos primero.**

- `(binario-equivalente '(7))` es `(7 () ())`: una hoja n-aria es una hoja binaria;
- `(binario-equivalente '(1 (2)))` es `(1 (2 () ()) ())`: el hijo único va a la izquierda;
- `(binario-equivalente '(a (f (g)) (b (d) (e))))` es `(a (f (g () ()) ()) (b (d () ()) (e () ())))`;
- `(binario-equivalente '(1 (2) (3 (4) (5) (6))))` es `#f`: la raíz tiene dos hijos, pero el 3 tiene
  tres.

(Los árboles se escriben aquí como datos para leerlos más rápido; las funciones los arman con
`crea-nodo`.)

**Una ambigüedad.** Un nodo n-ario con un solo hijo no dice si ese hijo es izquierdo o derecho: en un
árbol n-ario los hijos tienen orden, pero no lado. El enunciado lo fija, a la izquierda, como la
fuente, un examen de Berkeley. Con la otra elección, `(1 (2))` daría `(1 () (2 () ()))`, y las dos
respuestas son igual de razonables. Por eso la conversión no es reversible sin más: los dos árboles
binarios `(1 (2 () ()) ())` y `(1 () (2 () ()))` vienen del mismo n-ario.

**Los casos**, según la forma del bosque de la raíz:

1. vacío: el nodo es una hoja, y el resultado, `(crea-hoja (nodo-valor a))`;
2. un árbol: a la izquierda, su conversión; a la derecha, `arbol-vacio`;
3. dos árboles: la conversión de cada uno, en orden;
4. tres o más: `#f`, sin mirar más.

El bosque tiene a lo sumo dos árboles cuando se puede convertir, y por eso no hace falta recorrerlo
con una función propia: se pregunta su forma con `null?` sobre el bosque, su `cdr` y su `cddr`, que
son operaciones de lista.

**El `#f` que sube.** La conversión de un hijo puede ser `#f`, porque más abajo hay un nodo con tres
hijos. Entonces el nodo de arriba también tiene que dar `#f`, y no un árbol con un `#f` adentro.
`arbol-o-falso` lo resuelve con `and`: si `i` o `d` es `#f`, el `and` se detiene y da `#f`; si no, da
el valor de su última expresión, el nodo armado. Un árbol vacío, `'()`, no detiene el `and`: en Scheme
solo `#f` es falso, y la lista vacía es verdadera.

**Una versión intermedia que falla.** Sin `arbol-o-falso`, el caso de dos hijos arma el nodo
directamente:

```scheme sin-ejecutar
((null? (cddr hijos))
 (crea-arbol (nodo-valor a)
             (binario-equivalente (car hijos))
             (binario-equivalente (cadr hijos))))
```

Con `(1 (2) (3 (4) (5) (6)))`, el 3 da `#f`, y el resultado es `(1 (2 () ()) #f)`: algo que no es ni
un árbol binario ni `#f`. Las pruebas de un nodo de abajo con tres hijos fallan.

::: solucion 4-4-13
:::

**Las dos barreras.** La solución lee el árbol n-ario solo con `nodo-valor` y `nodo-hijos`, y arma el
binario solo con `crea-arbol`, `crea-hoja` y `arbol-vacio`. Por eso pasa las pruebas con el nodo
n-ario escrito como `(valor (hijo …))` y también las del árbol binario con `nil` como vacío: cada
barrera esconde su representación de la otra.

**Otras soluciones.** En dos pasos: primero se pregunta si algún nodo tiene más de dos hijos, con
`mayor-ramificacion` del ejercicio 4-4-05, y después se convierte sabiendo que no. La conversión ya no
tiene que preocuparse por el `#f`: `convertido-primero` convierte el primer árbol de un bosque, o da
el árbol vacío si no hay ninguno, y se usa con el bosque y con su `cdr`. Recorre el árbol dos veces,
una para preguntar y otra para convertir.

::: solucion 4-4-13 con-mayor-ramificacion
:::

**Referencias.** La barrera binaria y `nil` como vacío están en el ejercicio 4-2-01; `mayor-ramificacion`,
en el ejercicio 4-4-05; el `and` que devuelve su último valor, en la sección 1.4 y en el ejercicio
4-3-04.

## Ejercicio 4-4-14 — Al estilo Prolog {#ejercicio-4-4-14}

**Ejemplos primero.**

- La hoja `(c)` es `t(c,[])`: siete fichas, `(t "(" c "," "[" "]" ")")`.
- `(a (b) (c))` es `t(a,[t(b,[]),t(c,[])])`: las fichas de la `a` envuelven las de sus dos hijos, con
  una coma entre ellos.
- El árbol de la sección, `(a (f (g)) (c) (b (d) (e)))`, es
  `t(a,[t(f,[t(g,[])]),t(c,[]),t(b,[t(d,[]),t(e,[])])])`: 52 fichas, siete por cada uno de sus siete
  nodos, más tres comas, dos entre los hijos de la `a` y una entre los de la `b`.

**A. El árbol.** Las fichas de un nodo son siempre las mismas cinco al principio, `t ( valor , [`, las
del bosque en el medio y dos al final, `] )`. Es un `append` de tres listas, y la del medio la da la
función del bosque. No hay caso para la hoja: su bosque no tiene fichas, y queda `t ( c , [ ] )`.

**A. El bosque, y la coma.** La coma va **entre** dos árboles, ni antes del primero ni después del
último. Por eso el bosque tiene tres casos:

1. el bosque vacío: ninguna ficha;
2. un solo árbol: sus fichas, sin coma;
3. más de uno: las fichas del primero, una coma, y las del resto.

**Una versión intermedia que falla.** Con los dos casos de la plantilla, la coma se pone detrás de cada
árbol:

```scheme sin-ejecutar
(define (fichas-prolog-bosque b)
  (if (null? b)
      '()
      (append (fichas-prolog (car b))
              (cons "," (fichas-prolog-bosque (cdr b))))))
```

y la `a` con dos hojas da `t(a,[t(b,[]),t(c,[]),])`, con una coma de más antes del corchete. Es el
problema de los postes y los alambres: entre $k$ árboles hay $k - 1$ comas, y el caso de un solo árbol
es el que no pone ninguna.

**B. Leer es consumir.** Para armar el árbol hay que saber dónde termina cada hijo, y eso solo se
descubre leyendo sus fichas. Por eso las funciones de B devuelven dos cosas: lo que leyeron, y las
fichas que quedan, que son las que lee la siguiente. Un par las junta, como en
`(aleatorio semilla n)` de la biblioteca del curso, que devuelve el número y la semilla siguiente.

- `arbol-y-resto`: las fichas empiezan con `t ( valor , [`. El valor es la ficha 2 (`list-ref`
  cuenta desde 0), y el bosque empieza en la ficha 5, `(list-tail f 5)`. `bosque-y-resto` lee el
  bosque y su `"]"`, y detrás queda el `")"` del árbol, que se saltea con un `cdr` más.
- `bosque-y-resto`: si la primera ficha es `"]"`, el bosque está vacío. Si no, empieza un árbol: se
  lo lee con `arbol-y-resto`, y se mira lo que queda. Una coma dice que viene otro árbol, y se lee el
  resto del bosque con la misma función; un `"]"` dice que el bosque se terminó.

Las dos funciones se llaman entre sí, como las de la plantilla de la sección, pero aquí lo que se
recorre es la lista de fichas, no el árbol: el árbol es lo que se construye.

**Pensar en una capa.** Para `(bosque-y-resto '(t "(" x "," "[" "]" ")" "," t "(" y "," "[" "]" ")" "]" ")"))`:
se supone que `arbol-y-resto` lee la `x` y deja `("," t "(" y … "]" ")")`. Hay una coma: se supone que
`bosque-y-resto` lee lo que sigue y da `(((y)) ")")`. El bosque es la `x` delante de `((y))`, y quedan
las mismas fichas: `(((x) (y)) ")")`.

**Una ambigüedad del enunciado.** Las funciones de B suponen fichas bien formadas. Con una lista mal
formada, como una a la que le falta un `"]"`, las funciones piden fichas que no están, y dan un
error. Revisar la forma, y responder algo como `#f` cuando no es la de un árbol, es otro ejercicio.

::: solucion 4-4-14
:::

**La barrera.** El árbol que devuelve B se arma con `crea-nodo`, y el que recibe A se lee con
`nodo-valor` y `nodo-hijos`. Las fichas son una lista común y se recorren con `car`, `cdr`, `list-ref`
y `list-tail`. Verificar repite tres pruebas con la otra representación: la hoja leída es entonces
`(c ())`.

**Otras soluciones.** Las fichas de A se pueden armar sin `append`, con un parámetro `resto`, como
`preorden-sobre` del ejemplo 4-2-recorridos: las de un árbol van delante de `resto`, y se escriben de
adelante hacia atrás con `cons`, poniendo primero, al fondo, el `"]"` y el `")"` del final. El bosque
conserva sus tres casos, y la coma va delante de lo que da el resto.

::: solucion 4-4-14 sobre
:::

**De las fichas al texto.** Pegando las fichas, con `symbol->string` y `number->string` para los
valores, se obtiene el texto `t(a,[t(b,[]),t(c,[])])`. Leer un árbol desde un texto así, carácter por
carácter, es lo que hacen los ejercicios de árboles y cadenas de la sección 4.5 (L-99 P67, P69 y P70).

**Referencias.** La plantilla doble del ejemplo 4-4-arbol-y-bosque; `preorden-sobre` del ejemplo
4-2-recorridos; el par de valor y estado de `aleatorio` (sección 3.7); el ejercicio 4-4-02 compara la
notación del curso con la abreviatura de L-99.

## Ejercicio 4-4-15 — Directorios: más consultas {#ejercicio-4-4-15}

**Ejemplos primero.** En `curso`, los archivos de `capitulos` suman $900 + 750 = 1650$, y con los de
`figuras`, $1650 + 340 = 1990$. Con `codigo` y el `notas.txt` de la raíz, el total es 2320. Las
carpetas son cinco: `curso`, `capitulos`, `figuras`, `codigo` y `pruebas`, así que el espacio ocupado
es 2325. La carpeta vacía `pruebas` no tiene bytes de archivos, pero ocupa 1.

**A: tres clases de datos, tres funciones.** Una carpeta tiene una lista de archivos y una lista de
carpetas, y cada lista lleva su función:

1. `bytes-de-archivos` es la suma de una lista del capítulo 3, con `archivo-bytes` en lugar del
   elemento: no es recursiva sobre el árbol, porque un archivo no contiene nada;
2. `bytes-totales` suma lo de sus dos listas, cada una con su función;
3. `bytes-totales-lista` es la plantilla del bosque: 0 para la lista vacía, y la primera carpeta más
   el resto.

Es `cantidad-archivos` del ejemplo con `bytes-de-archivos` en lugar de `length`.

**B: dónde va el 1.** Cada carpeta cuenta una vez, así que el 1 va en la función que recibe **una**
carpeta, `espacio-ocupado`. Pensando en una capa: si `espacio-ocupado-lista` ya da el espacio de las
subcarpetas, con su 1 cada una incluido, a la carpeta le falta sumar su propio 1 y sus archivos.

**Una versión intermedia que falla.** Si el 1 se suma en la función de la lista, en el caso del
bosque no vacío, cada carpeta sigue contando una vez, salvo la raíz, que no está en ninguna lista:

```scheme sin-ejecutar
(define (espacio-ocupado c)
  (+ (bytes-de-archivos (carpeta-archivos c))
     (espacio-ocupado-lista (carpeta-subcarpetas c))))

(define (espacio-ocupado-lista lc)
  (if (null? lc)
      0
      (+ 1
         (espacio-ocupado (car lc))
         (espacio-ocupado-lista (cdr lc)))))
```

Da 2324 para `curso`, y 0 para una carpeta vacía, que debería ocupar 1. Curiosamente, poner el 1 en
el caso de la lista vacía sí da bien: cada carpeta recorre su lista de subcarpetas hasta el final, y
llega a exactamente una lista vacía. Pero hace falta ese razonamiento para creerlo; en la función de
la carpeta, el 1 se lee como lo que es.

**C: tres búsquedas.** Un nombre aparece en una carpeta si está en su lista de archivos **o** en
alguna de sus subcarpetas; en una lista, si no está vacía **y** está en el primer elemento **o** en el
resto. Es `pertenece-nario?` del ejemplo 4-4-arbol-y-bosque, repartida en tres funciones porque hay
tres clases de datos. `or` deja de buscar en cuanto encuentra: `"notas.txt"` se encuentra en la raíz
sin bajar a ninguna subcarpeta. Los nombres se comparan con `string=?`, porque son cadenas.

**D: dos campos más.** Un directorio es un registro de la sección 4.1 con cinco campos. La solución lo
escribe como la lista etiquetada `(directorio nombre bytes legible subdirectorios archivos)`, con
`list-ref` en los selectores; cualquier otra representación sirve, porque las pruebas solo lo usan a
través de la barrera. `bytes-visibles` tiene un caso más que `bytes-totales`: si el directorio no es
legible, devuelve 0 sin llamar a nadie, y la recursión no baja a lo que cuelga de él. En el ejemplo
de las pruebas, `casa` es legible y muestra $4 + 60 = 64$; `fotos` muestra $4 + 500 = 504$, y su
subdirectorio `privadas` no muestra nada; `claves` tampoco: en total, 568.

**Una ambigüedad.** El enunciado de *How to Design Programs* pide solo la definición de datos, sin
decir qué consulta hacer con ella, ni si el tamaño de un directorio cerrado se ve desde afuera. Este
ejercicio decide que no: el directorio cerrado no aporta nada, ni su tamaño propio.

::: solucion 4-4-15
:::

**La barrera.** Ninguna función mira adentro de una carpeta con `caddr` o `cadddr`: las subcarpetas y
los archivos salen de sus selectores. Verificar repite pruebas de A, B y C con la carpeta escrita
`(carpeta nombre archivos subcarpetas)`, las dos listas cambiadas de lugar. Una función que toma
`(cadddr c)` como lista de archivos recibe las subcarpetas, y falla.

**Otras soluciones.** B es A más la cantidad de carpetas: `espacio-ocupado` se puede escribir como la
suma de `bytes-totales` y `cantidad-carpetas`, una función nueva que cuenta la carpeta y todas las que
cuelgan de ella. Es diseñar por **composición**, con funciones ya probadas; el precio es recorrer el
árbol dos veces. En la misma alternativa, C está escrita con `cond` en lugar de `and` y `or`, y el
directorio de D con otra representación, los dos campos nuevos al final, como si se hubieran agregado
a una carpeta: pasa las mismas pruebas, porque `bytes-visibles` no cambia.

::: solucion 4-4-15 por-composicion
:::

**Referencias.** Los registros y `cantidad-archivos` están en el ejemplo 4-4-directorios; la
pertenencia con `and` y `or`, en el ejemplo 4-4-arbol-y-bosque; la suma de una lista, en el capítulo
3. El ejercicio 4-4-16 busca el camino hasta un archivo, y no solo si está.

## Ejercicio 4-4-16 — Directorios: caminos {#ejercicio-4-4-16}

**Ejemplos primero.** En `curso`:

- `(camino-a-archivo "arbol.svg" curso)` es `("curso" "capitulos" "figuras" "arbol.svg")`;
- `(camino-a-archivo "notas.txt" curso)` es `("curso" "notas.txt")`: el archivo de la raíz se mira
  antes que las subcarpetas;
- `(camino-a-archivo "figuras" curso)` es `#f`: `figuras` es una carpeta, no un archivo;
- `(todos-los-caminos-a "notas.txt" curso)` tiene los dos caminos, el de la raíz y el de `figuras`.

**A: el camino o `#f`.** Es `camino-hasta` del ejemplo 4-4-caminos con carpetas:

1. si el archivo está en la lista de archivos de la carpeta, el camino es el nombre de la carpeta y
   el del archivo;
2. si no, se busca en las subcarpetas; si de ahí vuelve un camino, se le pone adelante el nombre de
   la carpeta, y si vuelve `#f`, la respuesta es `#f`;
3. en una lista de carpetas, se prueba con la primera, y si no está, con el resto.

La diferencia con `camino-hasta` es la respuesta «no está». Allí era la lista vacía, y el bosque
necesitaba un `let` para preguntar si el primer árbol devolvía `()`. Aquí es `#f`, y `or` hace ese
trabajo: devuelve el primer valor que no es `#f`, que es el camino encontrado. Es lo que sugiere
*How to Design Programs*: no preguntar primero `aparece-archivo?` en cada subcarpeta y después
buscar el camino, porque eso recorre las mismas carpetas una y otra vez.

**Una versión intermedia que falla.** Si en el caso 2 se olvida poner el nombre de la carpeta
adelante, el camino pierde los nombres de arriba:

```scheme sin-ejecutar
(define (camino-a-archivo nombre c)
  (if (hay-archivo-llamado? nombre (carpeta-archivos c))
      (list (carpeta-nombre c) nombre)
      (camino-a-archivo-lista nombre (carpeta-subcarpetas c))))
```

Con `arbol.svg` da `("figuras" "arbol.svg")`: solo la carpeta donde está el archivo, que agregó el
caso 1. Cada nivel que la búsqueda atraviesa tiene que dejar su nombre.

**B: todos los caminos.** Es `caminos` del ejemplo 4-4-caminos, con dos fuentes de caminos en cada
carpeta: sus archivos, cada uno con un camino de un solo nombre, y sus subcarpetas, con los caminos
que da `caminos-a-archivos-lista`. Se juntan con `append`, archivos primero, y `con-raiz-adelante`
les pone adelante el nombre de la carpeta. A diferencia de `caminos`, una carpeta sin nada adentro no
aporta ningún camino: `pruebas` no aparece en la lista, porque los caminos llevan a archivos.

**C: diseñar componiendo.** Todos los caminos a un nombre son los caminos de B que terminan en ese
nombre. `caminos-que-terminan-en` es un filtro del capítulo 3 sobre una lista de caminos, con `ultimo`
para mirar el final de cada uno. Si el nombre no está, la respuesta es la lista vacía: ningún camino
termina en él. *How to Design Programs* plantea esta parte como un desafío del ejercicio de `find`;
con B ya escrita, deja de serlo.

::: solucion 4-4-16
:::

**La barrera.** Ninguna función mira adentro de una carpeta sin sus selectores, y Verificar lo
comprueba con la carpeta escrita `(carpeta nombre archivos subcarpetas)`.

**Otras soluciones.** C también se puede escribir directamente, como B, pero quedándose solo con los
archivos que tienen el nombre buscado: `caminos-de-archivos-llamados` reemplaza a
`caminos-de-archivos`. Y con C escrita, A sale por composición: el primer camino de la lista, o `#f`
si la lista está vacía. Es más simple de escribir, pero arma todos los caminos aunque el primero
aparezca enseguida; la búsqueda de la solución se detiene en cuanto lo encuentra.

::: solucion 4-4-16 por-composicion
:::

Si B listara también los caminos a las carpetas, con un camino por carpeta además de uno por
archivo, el filtro de C encontraría carpetas y archivos con el mismo esfuerzo: es la observación con
que cierra el ejercicio 344 de *How to Design Programs*.

**Referencias.** `camino-hasta` y `caminos` están en el ejemplo 4-4-caminos; los registros, en
4-4-directorios; `hay-archivo-llamado?`, en el ejercicio 4-4-15; `ultimo`, en el ejercicio 3-2-10.
El orden superior del capítulo 5 escribe `caminos-que-terminan-en` como un `filter` con una pregunta.

## Ejercicio 4-4-17 — Una línea de ensamblado {#ejercicio-4-4-17}

**Ejemplos primero.** En `bicicleta`:

- en serie, una persona hace las nueve estaciones: $2 + 3 + 4 + 2 + 1 + 3 + 5 + 1 + 1 = 22$ horas;
- en paralelo, el cuadro tarda $3 + \max(4, 2) = 7$ horas: espera los caños, que llegan a las 4, y
  trabaja 3 más; las ruedas, $1 + \max(3, 5, 1) = 6$; el manubrio, 1; y el armado espera al cuadro,
  el más lento, y trabaja 2 más: $2 + \max(7, 6, 1) = 9$;
- un puesto solo tarda sus horas, en serie y en paralelo.

**Los datos.** La estación es el árbol, y sus ramas, el bosque: la misma forma que el árbol n-ario,
con un registro de la sección 4.1 en lugar de `crea-nodo`. Cada pregunta son dos funciones, una para
la estación y otra para la lista de ramas, como `cantidad-personas` y `cantidad-personas-lista` del
ejemplo 4-4-genealogia.

**A y B: dos sumas.** `horas-en-serie` es `suma-de-nario` del ejemplo 4-4-arbol-y-bosque, con las
horas de la estación en lugar del valor del nodo, y `cantidad-estaciones` es `cantidad-nodos-nario`.
En las dos, la lista sin ramas da 0.

**C: el diseño en cuatro pasos**, con el armado de la bicicleta:

1. El resultado esperado es 9.
2. La estación tiene 2 horas propias y tres ramas.
3. Se supone que `horas-en-paralelo-ramas` ya da lo que tardan las tres ramas trabajando a la vez:
   lo que tarda la más lenta, el cuadro, 7.
4. Se combinan con una suma: $2 + 7 = 9$.

La función de la lista es la del máximo de una lista del capítulo 3, con la recursión que pasa por
`horas-en-paralelo` en cada elemento. Su caso de la lista vacía es 0: un puesto no espera a nadie.
Aquí 0 sirve como neutro del máximo porque las horas nunca son negativas.

**Una versión intermedia que falla.** Si `horas-en-paralelo-ramas` toma el máximo de las horas
**propias** de cada rama, sin bajar por ellas:

```scheme sin-ejecutar
(define (horas-en-paralelo-ramas l)
  (if (null? l)
      0
      (max (estacion-horas (car l))
           (horas-en-paralelo-ramas (cdr l)))))
```

la bicicleta da $2 + \max(3, 1, 1) = 5$: el cuadro cuenta sus 3 horas, pero no las 4 de los caños que
espera. La recursión mutua tiene que pasar por la función de la estación, que mira todo lo que cuelga
de cada rama.

**Una ambigüedad.** En la línea de la fuente, una unión no es una estación: los puestos son las hojas,
cada nodo interno une sus subárboles en una hora fija, y la cuenta de estaciones en serie da 5 (solo
las hojas) y en paralelo 8 (hojas y uniones). Aquí cada unión es una estación con sus propias horas,
y por eso hay una sola cuenta. `widget`, en las pruebas, es la línea de la fuente en este modelo:
cinco puestos y tres uniones de una hora; da 7 horas en paralelo, como allí, y 8 estaciones.

::: solucion 4-4-17
:::

**Otras soluciones.** Las tres preguntas salen de una sola lista, la de las horas de todas las
estaciones en preorden: su suma con `apply`, de la sección 1.5, da las horas en serie, y su largo,
la cantidad de estaciones. En paralelo hace falta la forma del árbol, pero la lista de ramas se
resuelve armando la lista de las horas de cada rama y tomando su máximo con `apply max`; el `0`
agregado adelante hace de máximo de la lista vacía.

::: solucion 4-4-17 con-listas-de-horas
:::

**Lo que viene.** El ejercicio 4-4-24 escala las horas de la línea y calcula el costo de las piezas.
Las tres funciones tienen la misma forma, y difieren en el número de la estación y en cómo se combinan
las ramas: el capítulo 5 las escribe como un solo plegado del árbol, que recibe esas dos cosas como
argumentos (la fuente lo pide con `tree-accumulate`, en el ejercicio 5-6-19).

## Ejercicio 4-4-18 — Una guía telefónica por teclado (1) {#ejercicio-4-4-18}

**Ejemplos primero.** Con los datos del ejercicio:

- `(teclas-de-nombre "Luz")` es `(5 8 9)`, y `(abonado-etiquetado luz)` es
  `(etiquetado (5 8 9) (abonado "Luz" 4914))`;
- su primera etiqueta es 5, y sin ella queda `(etiquetado (8 9) (abonado "Luz" 4914))`;
- `(valores-de-teclas '(5 8) guia-de-ejemplo)` es la lista de Lu, aunque el nodo de Lu tenga un hijo,
  el de Luz; `(valores-de-teclas '(5) guia-de-ejemplo)` es `()`: ese nodo existe, pero ningún nombre
  de una sola letra se teclea 5.

**A a D: un selector y una operación de lista.** Las cuatro primeras no recorren nada: son la
sección 4.1. `etiquetas-vacias?` y `primera-etiqueta` toman la lista de etiquetas con su selector y
le preguntan `null?` o le piden el `car`. `sin-primera-etiqueta` arma un registro **nuevo** con
`crea-etiquetado`, el `cdr` de las etiquetas y el mismo valor: el registro que recibió no cambia, y
una prueba lo comprueba. `abonado-etiquetado` compone tres funciones: el nombre del abonado, sus
teclas y el constructor.

**Una versión intermedia que falla.** Escrita sobre la lista y no sobre los selectores,

```scheme sin-ejecutar
(define (primera-etiqueta e)
  (car (cadr e)))
```

pasa las pruebas con `(etiquetado etiquetas valor)`, pero falla cuando Verificar escribe el registro
como `(etiquetas valor)`: el `cadr` pasa a ser el abonado. Con `etiquetado-etiquetas`, la función no
sabe dónde está el campo, y no le importa.

**E: bajar por la guía.** La consulta es la de *Concrete Abstractions*, sin el menú: allí el programa
lee una tecla por vez y muestra los teléfonos al recibir un 0; aquí las teclas llegan juntas, en una
lista, y se devuelve la lista de valores. Los casos:

1. la guía es vacía: no hay nodo, y no hay valores, `()`;
2. no quedan teclas: se llegó al nodo buscado, y sus valores son la respuesta;
3. quedan teclas: se baja al hijo de la primera, `(guia-hijo g (car teclas))`, con el resto.

El orden de las preguntas importa: con `'()` y una guía vacía, `guia-valores` de la guía vacía sería
un error. Por eso la vacía se mira primero.

No es la plantilla doble: la consulta baja por un **solo** camino, como la búsqueda en un árbol de
búsqueda de la sección 4.3, y la tecla elige el hijo, como allí lo elegía la comparación. Cada
llamada tiene una tecla menos, y la recursión termina cuando se acaban las teclas o la guía.

::: solucion 4-4-18
:::

**Una ambigüedad.** El enunciado no dice qué devolver si el camino cae en una guía vacía antes de
terminar las teclas. `()` es lo más útil: «nadie se teclea así», igual que un nodo sin valores. Otra
opción sería `#f`, para distinguir «no hay nodo» de «hay nodo, pero vacío»; las pruebas piden `()`.

**Otras soluciones.** La consulta se puede partir en dos pasos: primero el nodo al que llevan las
teclas, o la guía vacía, y después sus valores. `guia-de-teclas` es útil por sí sola: el ejercicio
4-4-19 cuenta los valores de un nodo y de todo lo que cuelga de él, y con ella se cuentan los nombres
que **empiezan** con unas teclas.

::: solucion 4-4-18 en-dos-pasos
:::

**Referencias.** La guía es de *Concrete Abstractions* (sección 8.4), con datos propios. El ejercicio
4-4-19 cuenta y lista sus valores, y el 4-4-27 la construye a partir de una lista de abonados. La
tecla de cada letra, con `case`, es la de la sección 1.6; las teclas de un nombre, una recursión sobre
la lista de sus caracteres, como las del capítulo 3.

## Ejercicio 4-4-19 — Una guía telefónica por teclado (2) {#ejercicio-4-4-19}

**Ejemplos primero.** En la guía de ejemplo:

- `(cantidad-en-guia guia-de-ejemplo)` es 8, y `(cantidad-en-guia guia-vacia)`, 0;
- el hijo de la tecla 2 guarda tres: Ada y Bea, en 2-3-2, y Ana, en 2-6-2;
- `(valores-de-guia (guia-hijo guia-de-ejemplo 5))` es la lista de Lu y Luz, en ese orden: Lu está en
  el nodo 5-8, y Luz en su hijo 5-8-9.

**Una guía es un árbol n-ario.** Un nodo de la guía tiene un valor, que aquí es una lista de
abonados, y un bosque de hijos, que aquí tiene siempre ocho. Por eso la plantilla es la doble de la
sección, con dos diferencias:

1. el árbol tiene un caso más, la guía vacía, que no tiene valores;
2. lo que aporta la raíz no es un número sino una lista: para contar se suma su largo.

Los casos de `cantidad-en-guia`: la guía vacía, 0; un nodo, el largo de su lista de valores más la
cantidad en la lista de sus hijos. Los de `cantidad-en-guia-lista`: la lista vacía, 0; una lista con
una primera guía, la cantidad en ella más la del resto.

**El diseño en cuatro pasos**, con el hijo de la tecla 5:

1. El resultado esperado es 2: Lu y Luz.
2. Es un nodo sin valores, con ocho hijos: siete vacíos y el de la tecla 8.
3. Se supone que `(cantidad-en-guia-lista (guia-hijos g))` ya responde: 2.
4. Se le suma el largo de los valores de la raíz, 0: el resultado es 2.

**B es la misma función.** Donde A suma, B concatena: `append` de los valores de la raíz con los del
bosque, y en el bosque, de los del primer hijo con los del resto. El orden sale solo: la raíz antes
que sus hijos, y los hijos de la tecla 2 a la 9, porque así están en la lista.

**Una versión intermedia que falla.** Si el caso de la guía vacía se olvida, la función llega a los
hijos vacíos, que son la mayoría, y pide sus valores:

```scheme sin-ejecutar
(define (cantidad-en-guia g)
  (+ (length (guia-valores g))
     (cantidad-en-guia-lista (guia-hijos g))))
```

`(guia-valores '())` es el `cadr` de la lista vacía: un error, en cuanto aparece el primer hijo
vacío. En el árbol n-ario de la sección no hacía falta ese caso, porque allí no hay árbol vacío; aquí
sí, porque cada nodo tiene sus ocho hijos aunque no lleven a nadie.

::: solucion 4-4-19
:::

**Lo que hace *Concrete Abstractions*.** El libro escribe la cantidad con `map`, que aplica la misma
función a cada hijo y devuelve la lista de las cantidades, y suma esa lista; la lista de valores, con
`map` y una función que concatena una lista de listas. La función del bosque desaparece: la escribe
`map`. Eso llega en la sección 5.2; hasta entonces, la lista de los ocho hijos se recorre con su
propia función.

**Otras soluciones.** `append` copia los valores de cada nodo una vez por cada antepasado. Con un
parámetro `resto`, como `preorden-sobre` de la sección 4.2, cada valor se agrega con un solo `cons`:
la lista de hijos se recorre de modo que el primero quede adelante, y los valores de la raíz se ponen
delante de todo. Con la lista hecha, la cantidad es su largo; cuesta más memoria, porque arma la
lista para contarla.

::: solucion 4-4-19 sin-append
:::

**Referencias.** La plantilla doble está en el ejemplo 4-4-arbol-y-bosque, y `preorden-sobre`, en el
ejemplo 4-2-recorridos. El ejercicio 4-4-27 construye esta misma guía a partir de una lista de
abonados.

## Ejercicio 4-4-20 — Palabras binarias {#ejercicio-4-4-20}

**Ejemplos primero.** Con el árbol `lenguaje`:

- `(palabra-del-lenguaje? '(1 0 1 1) lenguaje)` es `#t`: la raíz es 1, de ahí se baja al 0, al 1 y al
  1, que es una hoja;
- `(palabra-del-lenguaje? '(1 0 1) lenguaje)` es `#f`: el camino existe, pero termina en un nodo con
  hijos; 101 es un **prefijo** de dos palabras, no una palabra;
- `(palabra-del-lenguaje? '(1 1 0 0) lenguaje)` es `#f`: después de 110 se llega a una hoja, y sobra
  un bit;
- `(palabra-del-lenguaje? '(0 1 1) lenguaje)` es `#f`: todas las palabras empiezan con el bit de la
  raíz, 1.

**A: los casos.** Para un árbol, el primer bit tiene que ser el de la raíz, y además:

1. si era el último bit, la raíz tiene que ser una hoja: la rama termina ahí;
2. si quedan bits, el resto de la palabra tiene que ser una rama de alguno de los hijos.

Para un bosque, la plantilla de la pertenencia de la sección: el bosque vacío no tiene ramas, y uno
que no está vacío tiene la palabra si la tiene su primer árbol **o** el resto. Es
`pertenece-bosque?` del ejemplo 4-4-arbol-y-bosque, con la palabra en lugar del valor, y con una
diferencia: el árbol no recibe la palabra entera para buscarla en cualquier lado, sino que consume un
bit en cada nivel.

**El diseño en cuatro pasos**, con `(1 0 1 0 1)`:

1. El resultado esperado es `#t`.
2. La raíz es 1, igual al primer bit, y quedan cuatro bits.
3. Se supone que `(palabra-del-bosque? '(0 1 0 1) (nodo-hijos lenguaje))` ya responde: `#t`, porque
   0101 es una rama del primer hijo.
4. Las dos condiciones se cumplen, y el resultado es `#t`.

**Una versión intermedia que falla.** Si el caso del último bit no pregunta por la hoja,

```scheme sin-ejecutar
(define (palabra-del-lenguaje? p a)
  (and (= (car p) (nodo-valor a))
       (or (null? (cdr p))
           (palabra-del-bosque? (cdr p) (nodo-hijos a)))))
```

la función acepta cualquier camino que empiece en la raíz: los prefijos 1, 10 y 101 pasan por
palabras. Las pruebas «101 llega a un nodo que no es hoja» y «la raíz sola no es una palabra» fallan.

**Una ambigüedad.** La guía de FRSF no dice si una palabra tiene que llegar a una hoja o puede terminar
en cualquier nodo. «Cada palabra está representada por una rama» se lee aquí como un camino completo,
de la raíz a una hoja: así, sus dos ejemplos son ramas, y un prefijo no es una palabra. Si se aceptara
terminar en un nodo interno, el lenguaje tendría todos los prefijos de sus palabras, y el árbol no
podría representar un lenguaje con 1011 y sin 101. La guía tampoco dice si la palabra vacía pertenece
al lenguaje; este enunciado la deja afuera al pedir una lista no vacía de bits: con la vacía,
`(car p)` daría un error.

**B: árbol de bits.** Un nodo cumple si su valor es un bit y su bosque cumple. Un bosque cumple si
está vacío, o si su primer árbol cumple, su raíz no se repite en el resto y el resto cumple. Para «no
se repite» hace falta una tercera función, `raiz-en-bosque?`, que recorre el bosque mirando solo las
raíces: no baja a los hijos, porque los bits de otro nivel pueden repetirse sin problema.

::: solucion 4-4-20
:::

**Para qué sirve B.** En un árbol de bits, cada nodo tiene a lo sumo dos hijos, uno con 0 y otro con
1, y cada palabra es una sola rama: para buscarla basta bajar por el hijo del bit siguiente, sin
probar los demás. Con hermanos repetidos, como en la prueba «con dos hijos iguales», la búsqueda de A
tiene que probar todos, y por eso usa `or`: el primer 0 es una hoja, y la rama 101 está en el segundo.
Un árbol de bits es un árbol binario disfrazado, y también un árbol de prefijos como los del
ejercicio 4-4-28, con dos letras.

**Otras soluciones.** El árbol es un bosque de un solo árbol: `(list a)`. Así, toda la búsqueda puede
vivir en la función del bosque, que compara el bit con la raíz de su primer árbol y baja a sus hijos
o sigue con el resto. Y como en un árbol de bits un bosque tiene a lo sumo dos árboles,
`bosque-de-bits?` puede mirar el largo en lugar de buscar repetidos:

::: solucion 4-4-20 desde-el-bosque
:::

**Referencias.** La pertenencia con dos funciones está en el ejemplo 4-4-arbol-y-bosque, y los
caminos de la raíz a cada hoja, que son las palabras del lenguaje, en el ejemplo 4-4-caminos: con
`(caminos lenguaje)` se lista el lenguaje entero. El ejercicio 4-4-08 pregunta si una lista es un
camino de la raíz a una hoja en un árbol cualquiera.

## Ejercicio 4-4-21 — Recorridos con bifurcaciones {#ejercicio-4-4-21}

**Ejemplos primero.**

- El largo de `(avance 50)` es 50; el de `(giro 30)`, 0; el de la bifurcación de la Y, 50, lo que
  dibuja la hija. El de la Y entera, $50 + 50 + 0 + 50 = 150$.
- `(irradiado 2 90 (list (crea-avance 3)))` es una hija, un giro de 90, otra hija y otro giro: dos
  rayos en ángulo recto.
- La T, desde `(0, 0)` mirando hacia arriba: el tronco hasta `(0, 4)`; la hija gira a la izquierda y
  llega a `(-2, 4)`; la madre, todavía en `(0, 4)` y mirando hacia arriba, gira a la derecha y llega
  a `(2, 4)`.

**Los datos.** Un recorrido es una lista de pasos, y un paso puede ser una bifurcación, que tiene
adentro otro recorrido. Las dos definiciones se nombran una a la otra, como el árbol y el bosque: el
paso hace de árbol, con tres variantes en lugar de una, y el recorrido hace de bosque. Una bifurcación
es un nodo con un solo hijo, que es un recorrido entero; un avance y un giro son hojas.

**A: el largo.** La función del paso tiene un caso por variante, como las funciones sobre registros
con variantes de la sección 4.1: un avance mide su distancia, un giro mide 0, y una bifurcación mide
lo que dibuja su recorrido, que calcula la función del recorrido. La del recorrido es la suma de una
lista del capítulo 3, con `largo-de-paso` en cada elemento. Pensando en una capa: si
`largo-de-recorrido` ya mide bien el recorrido de la hija, la bifurcación mide eso.

**B: un recorrido nuevo.** `paso-agrandado` devuelve un paso de la misma variante: un avance nuevo
con la distancia multiplicada, el mismo giro, o una bifurcación nueva con el recorrido agrandado.
`recorrido-agrandado` arma la lista nueva con `cons`, como `bosque-en-mayusculas` del ejercicio
4-4-11. Los ángulos no se tocan: agrandar un dibujo no cambia su forma.

**Una versión intermedia que falla.** Si la bifurcación se deja como está, como el giro:

```scheme sin-ejecutar
(define (paso-agrandado k p)
  (if (avance? p)
      (crea-avance (* k (avance-distancia p)))
      p))
```

la Y al doble tiene el tronco y el brazo derecho de 100, y el izquierdo de 50: la hija no se agrandó.
La recursión tiene que entrar en la bifurcación, como la de cualquier árbol entra en los hijos.

**C: una recursión sobre n.** `irradiado` no recorre ningún árbol: arma una lista nueva contando
hacia abajo, como las del capítulo 3. Con 0 hijas, el recorrido vacío; si no, una hija, un giro, y
lo que da `irradiado` con una hija menos. El abanico de la fuente, diez rayos de 80 con giros de −15,
mide 800.

**D: la tortuga como parámetros.** Para saber qué segmento dibuja un avance hay que saber dónde está
la tortuga y hacia dónde mira, y eso depende de los pasos anteriores. La función recibe esos dos datos
como parámetros, como `suma-de-profundidades` del ejercicio 4-4-01 recibe la profundidad, y los
cambia al seguir con el resto:

1. un avance dibuja un segmento del lugar actual al punto avanzado, y sigue desde ese punto;
2. un giro no dibuja, y sigue desde el mismo lugar con el rumbo sumado;
3. una bifurcación junta con `append` lo que dibuja la hija, desde el mismo lugar y con el mismo
   rumbo, y lo que dibuja la madre con el resto, **también** desde el mismo lugar y con el mismo
   rumbo: la hija no mueve a la madre.

Aquí el paso y el recorrido van en una sola función, porque el paso necesita saber el estado de la
tortuga y el resto del recorrido necesita el estado nuevo. La recursión sigue siendo la de un árbol:
la bifurcación llama a la misma función con el recorrido de la hija.

**Una ambigüedad.** Al sumar giros, el rumbo puede quedar fuera del rango de 0 a 360: −90 o 450. `punto-avanzado`
lo lleva a ese rango con `modulo`, que en Scheme da un resultado con el signo del divisor: `(modulo
-90 360)` es 270, hacia abajo. Con ángulos que no son múltiplos de 90, el punto avanzado necesita
`sin` y `cos`, que dan números inexactos; por eso el ejercicio los deja afuera.

::: solucion 4-4-21
:::

**Otras soluciones.** El lugar y el rumbo se pueden juntar en un registro, la **tortuga**. Con ella
vuelven a ser dos funciones, como en A: `tortuga-despues` dice dónde queda la tortuga después de un
paso, `segmentos-de-paso` dice qué dibuja un paso, y `segmentos-con-tortuga` recorre la lista
llevando la tortuga de un paso al siguiente.

::: solucion 4-4-21 con-tortuga
:::

**Lo que viene.** La fuente dibuja los recorridos en la pantalla; aquí se calculan los segmentos, y
el dibujo queda para quien los reciba. También arma familias de tortugas de varias generaciones, cada
una de la mitad del tamaño de la anterior, con `recorrido-agrandado`: es la idea del ejercicio 4-4-29.
Con el capítulo 5, `recorrido-agrandado` es un `map` de `paso-agrandado` sobre el recorrido.

## Ejercicio 4-4-22 — Documentos anidados {#ejercicio-4-4-22}

**Ejemplos primero.** Las pruebas usan una guía de viaje:

```scheme sin-ejecutar
(crea-pagina "Guía de viaje"
             (list "Mendoza" "tiene" "vino"
                   (crea-pagina "Clima" (list "seco" "y" "soleado"))
                   "y" "montañas"
                   (crea-pagina "Transporte"
                                (list "micro"
                                      (crea-pagina "Horarios" (list "cada" "hora"))
                                      "o" "auto"))))
```

Tiene 13 palabras: 5 sueltas en el cuerpo de la guía, 3 en `"Clima"`, 3 en `"Transporte"` y 2 en
`"Horarios"`. Sus encabezados, cada página antes que las de adentro, son
`("Guía de viaje" "Clima" "Transporte" "Horarios")`.

**A y B: una página y un cuerpo.** Es el modelo 2 de directorios del ejercicio 4-4-04 con otros
nombres: la página tiene una sola lista que mezcla dos clases de datos. Por eso la función del cuerpo
tiene tres casos:

1. el cuerpo vacío: 0 palabras, ningún encabezado;
2. una palabra adelante, que se reconoce con `string?`: suma 1, y no aporta encabezados;
3. una página adelante: lo que dé la función de la página, junto con lo del resto.

Para `encabezados`, la página pone el suyo adelante con `cons`, y el cuerpo junta con `append` los de
cada página que encuentra.

**Una versión intermedia que falla.** Si en el caso 3 de `encabezados-cuerpo` se toma solo el
encabezado de la página anidada, `(cons (pagina-encabezado (car cu)) …)`, la lista se queda en dos
niveles: `("Guía de viaje" "Clima" "Transporte")`, sin `"Horarios"`. La recursión tiene que bajar a la
página anidada entera, y eso hace `encabezados`.

**Una ambigüedad.** *How to Design Programs* pide contar «los símbolos» de una página, sin decir si el
encabezado es uno. Aquí no lo es: se cuentan las palabras de los cuerpos. Contar también los
encabezados es sumar 1 en `cantidad-de-palabras`; la guía daría 17.

**C: cuatro clases, cuatro funciones.** La enumeración tiene más capas: una enumeración tiene una
lista de ítems, un ítem tiene una lista de palabras, y una palabra puede ser otra enumeración. Cada
clase de dato lleva su función, y cada función llama a la de la clase que contiene:

- `depurada` depura los ítems y vuelve a armar la enumeración **con el mismo constructor**: pregunta
  `punteada?` para saber cuál;
- `items-depurados` es la plantilla de una lista, que depura cada ítem;
- `item-depurado` arma un ítem nuevo con sus palabras depuradas;
- `palabras-depuradas` tiene los casos de la lista mezclada: una enumeración se depura con
  `depurada`; la palabra prohibida se saltea, sin `cons`; cualquier otra cadena se queda.

El orden de las preguntas importa: `string=?` solo recibe cadenas, así que primero se pregunta si el
elemento es una enumeración, o si no es una cadena. La recursión pasa por cuatro funciones antes de
volver a `depurada`, pero cada llamada recibe una parte de lo que recibió la anterior, y termina por
la misma razón que la plantilla doble de la sección.

**Una ambigüedad de la fuente.** El examen de Northeastern que inspira C no dice qué hacer con un ítem
que se queda sin palabras. Aquí se conserva vacío, para no cambiar la numeración de los demás; borrarlo
sería otra función con un caso más en `items-depurados`.

::: solucion 4-4-22
:::

**La barrera.** Ninguna función toma el `cadr` de una página: Verificar repite pruebas de A y B con la
página escrita `(pagina cuerpo encabezado)`.

**Otras soluciones.** A puede preguntar primero `pagina?`: lo que no es una página es una palabra. B
puede evitar los `append` con un parámetro «sobre», como `preorden-sobre` de la sección 4.2:
`encabezados-sobre` pone el encabezado de una página, y los de sus anidadas, delante de una lista
`resto` que ya está armada. En C, la enumeración se depura una sola vez, en un `let`, y el `if` solo
elige el constructor.

::: solucion 4-4-22 sobre
:::

**Referencias.** La lista mezclada del modelo 2 está en el ejercicio 4-4-04; `preorden-sobre`, en el
ejemplo 4-2-recorridos; los registros con variantes, en la sección 4.1. Las otras dos preguntas que
*How to Design Programs* hace a una página, si una palabra aparece y con qué encabezados se llega a
ella, son las de `aparece-archivo?` y `camino-a-archivo`, de los ejercicios 4-4-15 y 4-4-16.

## Ejercicio 4-4-23 — La suma de las raíces de los hijos {#ejercicio-4-4-23}

**Ejemplos primero.** Con el árbol del enunciado, `(30 (4) (12 (5) (8)) (10 (9)))`:

- `(suma-de-raices-de-hijos arbol)` es $4 + 12 + 10 = 26$: los valores de los hijos, no los de los
  nietos;
- `(supera-a-sus-hijos? arbol)` es `#t`, porque $30 > 26$; el 12 no supera a sus hijos, porque
  $12 < 5 + 8$;
- `(todos-superan? arbol)` es `#f`, por el 12;
- `(marcas-nario arbol)` es `(1 (1) (0 (1) (1)) (1 (1)))`: cada hoja positiva supera la suma 0.

**Una decisión sobre las hojas.** La fuente, de la Universidad de Alicante, no dice qué pasa con una
hoja. Si «la suma de las raíces de los hijos» de una hoja es 0, la suma de ninguno, la misma pregunta
sirve para todos los nodos, sin un caso aparte: una hoja supera a sus hijos si su valor es positivo.
En los ejemplos de la fuente todos los valores son positivos, y todas las hojas quedan marcadas con 1.
La otra decisión razonable, que las hojas cumplen siempre, daría `(5 (1 (0)))` como un árbol en el que
todos superan; con la del enunciado, no, porque el 0 no es mayor que 0.

**A: dos recursiones distintas.** `suma-de-raices` recorre un bosque, pero no es una función de bosque
de la plantilla doble: de cada árbol toma solo el valor de la raíz, con `nodo-valor`, y no llama a
ninguna función del árbol. Es una recursión sobre una lista, como la suma del capítulo 3.
`suma-de-raices-de-hijos` no recorre nada: le pasa el bosque del nodo.

**B: los casos.** `supera-a-sus-hijos?` pregunta sobre un solo nodo. `todos-superan?` sigue la
plantilla doble, como `pertenece-nario?` del ejemplo 4-4-arbol-y-bosque pero con `and`:

1. un árbol: su raíz supera a sus hijos **y** todos los nodos de su bosque superan a los suyos;
2. el bosque vacío: no tiene ningún nodo que no supere, `#t`;
3. un bosque no vacío: el primer árbol **y** el resto.

**El diseño en cuatro pasos**, con el árbol del enunciado:

1. El resultado esperado es `#f`.
2. La raíz, 30, tiene el bosque `((4) (12 (5) (8)) (10 (9)))`.
3. Se supone que `todos-superan-bosque?` ya responde para ese bosque: `#f`, por el 12.
4. La raíz supera a sus hijos, pero `(and #t #f)` es `#f`.

**Una versión intermedia que falla.** Confundir la suma de las raíces de los hijos con la suma de
todo el bosque, con `suma-de-bosque` del ejemplo 4-4-arbol-y-bosque:

```scheme sin-ejecutar
(define (suma-de-raices-de-hijos a)
  (suma-de-bosque (nodo-hijos a)))
```

Para la raíz da $4 + 12 + 5 + 8 + 10 + 9 = 48$, y el 30 ya no supera. La prueba «no mira a los nietos»
falla: el 10 con un nieto de valor 100 tiene que superar a su único hijo, el 9.

**C: un árbol nuevo.** Como `impares-tachadas` del ejercicio 4-4-07: un nodo nuevo con la marca, y el
bosque de las marcas de los hijos, armado con `cons`. La marca de un nodo se calcula con el nodo
**viejo**, que tiene los valores de sus hijos; los hijos del árbol nuevo ya son 0 y 1.

::: solucion 4-4-23
:::

**Otras soluciones.** B sale de C: todos los nodos superan exactamente cuando todas las marcas son 1,
es decir, cuando el producto de las marcas es 1. Un solo 0 lo anula. Es el producto de un árbol, con
la forma de `suma-de-nario` y 1 como resultado del bosque vacío. Arma el árbol de marcas entero aunque
el primer nodo ya no supere, y no se detiene en el primer 0 como el `and`.

::: solucion 4-4-23 desde-las-marcas
:::

**Referencias.** La suma de un árbol y la pertenencia con `and` y `or` están en el ejemplo
4-4-arbol-y-bosque; el árbol nuevo de la misma forma, en el ejercicio 4-4-07.

## Ejercicio 4-4-24 — Uniones en paralelo y costo de las piezas {#ejercicio-4-4-24}

**Ejemplos primero.**

- Con los puestos a la mitad y las uniones iguales, los caños pasan de 4 a 2 horas y el manubrio, de
  1 a `1/2`; el cuadro, el armado y las ruedas, que unen, siguen igual. En paralelo, el cuadro tarda
  $3 + 2 = 5$, las ruedas $1 + 5/2 = 7/2$, y el armado $2 + 5 = 7$: de 9 horas a 7, la proporción es
  `7/9`. Las uniones no se aceleraron, y por eso no se llega a la mitad.
- Con todo a la mitad, la proporción es exactamente `1/2`.
- El manubrio usa 2 tornillos de 5 y una pieza de 40: cuesta $2 \cdot 5 + 1 \cdot 40 = 50$. El
  cuadro, con sus dos puestos, cuesta $10 + 60 + 35 = 105$.

**A: un árbol nuevo de la misma forma.** `linea-escalada` arma una estación nueva con
`crea-estacion`: el mismo nombre, las horas multiplicadas, y las ramas escaladas, como
`arbol-en-mayusculas` del ejercicio 4-4-11. La única pregunta nueva es qué factor usar: un puesto es
una estación sin ramas, así que la condición es `(null? (estacion-ramas e))`. Los factores viajan
sin cambios por todas las llamadas.

**B: una cuenta con dos recorridos.** `proporcion-de-horas` no recorre nada por su cuenta: usa
`horas-en-paralelo` dos veces, con la línea escalada y con la original, y divide. Con números exactos,
la división da un racional exacto.

**C: tres árboles a la vez.** Las cantidades y los precios de una estación están en los nodos de los
otros dos árboles que ocupan **el mismo lugar**. Para llegar a ellos, la recursión baja por los tres
árboles juntos: la función de la estación recibe la estación y los dos nodos correspondientes, y la
de las ramas recibe tres listas del mismo largo y las recorre a la par, con `car` de las tres y `cdr`
de las tres, como las funciones del capítulo 3 que recorren dos listas a la vez.

El diseño en cuatro pasos, con el armado:

1. El resultado esperado es 311.
2. El armado tiene sus piezas, `(4 2)` a precios `(5 10)`, y tres ramas.
3. Se supone que `costo-de-piezas-ramas` ya da el costo de las tres ramas: $105 + 116 + 50 = 271$.
4. Se suma el costo de las piezas propias, $4 \cdot 5 + 2 \cdot 10 = 40$: 311.

La línea **guía** el recorrido: la función de las ramas pregunta `(null? l)` por la lista de
estaciones, y los otros dos bosques, que tienen la misma forma, se terminan a la vez.

**Una versión intermedia que falla.** Si la función de las ramas avanza solo por la lista de
estaciones y pasa los bosques enteros:

```scheme sin-ejecutar
(define (costo-de-piezas-ramas l bc bp)
  (if (null? l)
      0
      (+ (costo-de-piezas (car l) (car bc) (car bp))
         (costo-de-piezas-ramas (cdr l) bc bp))))
```

cada rama recibe las piezas de la **primera**: en el armado, las ruedas y el manubrio se cobran como
si fueran el cuadro, y la bicicleta da otro número. Las tres listas tienen que avanzar juntas.

**D: guardar en lugar de sumar.** `costos-de-subensambles` tiene la forma de C, pero devuelve un árbol:
en cada estación, un nodo nuevo con el par `(nombre . costo)` y los nodos de las ramas. El costo del
subensamble es el de sus piezas más el de cada rama, y el de cada rama ya está calculado en la raíz
de su árbol: `suma-de-costos` suma los `cdr` de los valores de las raíces del bosque calculado, sin
volver a bajar. El `let` guarda ese bosque, que se usa dos veces: para sumar y como hijos del nodo
nuevo.

**Una ambigüedad.** En la fuente, la línea, las cantidades y los costos son listas anidadas sin valores
en los nodos internos: solo los puestos usan piezas. Aquí cada estación, unión o puesto, tiene su
lista de piezas, y una unión puede no usar ninguna, con `(0 0)`. La fuente escala las horas de las
hojas y deja fija la hora de cada unión; aquí cada una tiene su factor, y la fuente es el caso
`fu` = 1. Con su línea, `widget` en las pruebas, los puestos a la mitad dan `5/7`.

::: solucion 4-4-24
:::

**Otras soluciones.** D puede calcular el costo de cada subensamble con `costo-de-piezas-ramas`, sin
mirar el bosque ya armado. Es más corta de leer, pero cada estación se recorre una vez por cada uno de
sus antepasados, además de la suya: es la cuenta de `abb?` en el ejercicio 4-3-01.

::: solucion 4-4-24 recontando
:::

**Lo que viene.** Las cuatro funciones son recorridos de la misma forma: el capítulo 5 las escribe
con un solo plegado del árbol, y la recorrida a la par de tres listas, con un `map` de tres listas.

## Ejercicio 4-4-25 — Las hojas de un árbol con valores internos {#ejercicio-4-4-25}

**Ejemplos primero.**

- `(hojas-nario ejemplo)` es `(g c d e)`: la `a`, la `f` y la `b` tienen hijos, y sus valores no van;
- `(hojas-nario-sobre ejemplo '(fin))` es `(g c d e fin)`: las mismas hojas, delante de `resto`;
- `(hojas-nario-sobre '(7) '(8 9))` es `(7 8 9)`: una hoja pone su valor con un `cons`;
- `(hojas-bosque-sobre '() '(1 2))` es `(1 2)`: un bosque vacío no agrega nada, y deja `resto` como
  está.

**El parámetro `resto`.** Con `append`, cada bosque arma la lista de las hojas de su primer árbol y
la copia entera para pegarle las del resto. Con `resto`, nada se copia: la función recibe la lista
que va **después** de las hojas de su árbol, y le pone adelante las suyas. Es la idea de
`preorden-sobre` del ejemplo 4-2-recorridos, y de `hojas-sobre` del ejercicio 4-2-04.

**Los casos.**

1. una hoja: su valor, delante de `resto`, `(cons (nodo-valor a) resto)`;
2. un nodo interno: su valor no va; van las hojas de su bosque, delante del mismo `resto`;
3. el bosque vacío: no hay hojas que agregar, y el resultado es `resto`;
4. un bosque no vacío: primero se ponen las hojas del **resto del bosque** delante de `resto`; sobre
   esa lista, se ponen las hojas del primer árbol. Así quedan adelante las de la izquierda.

**Pensar en una capa**, con el bosque de la `b`, `((d) (e))`, y `resto` igual a `(fin)`:

1. El resultado esperado es `(d e fin)`.
2. El primer árbol es `(d)`; el resto del bosque, `((e))`.
3. Se supone que `(hojas-bosque-sobre '((e)) '(fin))` ya responde: `(e fin)`.
4. Sobre esa lista se ponen las hojas de `(d)`: `(hojas-nario-sobre '(d) '(e fin))` es `(d e fin)`.

**Una versión intermedia que falla.** Si el bosque pone primero las hojas del primer árbol delante de
`resto` y después las del resto del bosque delante de eso, el orden se invierte:

```scheme sin-ejecutar
(define (hojas-bosque-sobre b resto)
  (if (null? b)
      resto
      (hojas-bosque-sobre (cdr b)
                          (hojas-nario-sobre (car b) resto))))
```

Con el árbol de L-99 da `(e d c g)`: en cada bosque, cada árbol queda delante de los anteriores, y
como eso pasa en todos los niveles, las hojas salen exactamente al revés. Lo que se pone último queda
adelante, y por eso el árbol de la izquierda se pone al final.

::: solucion 4-4-25
:::

**Lo que Verificar no ve.** El enunciado pide no usar `append`, y las pruebas solo comparan el
resultado: la alternativa con `append` las pasa todas.

**Otras soluciones.** Con `append`, la plantilla doble con una lista como resultado, como `caminos`
del ejemplo 4-4-caminos. Es más directa, y las funciones con `resto` salen de ella pegando `resto` al
final. Pero cada `append` copia la lista de su izquierda: una hoja a profundidad $k$ se copia una vez
por cada bosque que la junta con sus vecinos, hasta $k$ veces. La versión con `resto` hace un solo
`cons` por hoja.

::: solucion 4-4-25 con-append
:::

**Un acumulador para todo.** `hojas-nario-sobre` es un caso de una idea más general: recorrer el
árbol llevando un resultado parcial y combinarlo con cada nodo. En la sección 5.6, el plegado de un
árbol recibe la manera de combinar como argumento, y las hojas, la suma o el preorden salen de la
misma función.

**Referencias.** `preorden-sobre` está en el ejemplo 4-2-recorridos; `hojas-sobre` del árbol binario,
en el ejercicio 4-2-04; el acumulador de listas, `invertida-sobre`, en la sección 3.7.

## Ejercicio 4-4-26 — Copiar y mover en un sistema de archivos {#ejercicio-4-4-26}

**Ejemplos primero.** En `curso`:

- copiar `notas.txt` de `figuras` a `pruebas` da un árbol igual a `curso`, salvo que `pruebas` tiene
  un archivo, `(archivo "notas.txt" 40)`; `figuras` lo conserva;
- mover `cap1.md` de `capitulos` a `codigo` deja a `capitulos` solo con `cap2.md`, y a `codigo` con
  `arbol.scm` y `cap1.md`, en ese orden;
- copiar `notas.txt` de `figuras` a `curso` da `ya-existe`, porque la raíz tiene su propio
  `notas.txt`; copiar `cap3.md` de `capitulos`, `no-existe`.

**A: buscar y devolver lo encontrado.** `carpeta-llamada` es la búsqueda de `camino-a-archivo` del
ejercicio 4-4-16, pero devuelve la carpeta encontrada. Como «no está» es `#f`, el bosque se recorre
con `and` y `or`: `or` devuelve el primer valor que no es `#f`, que es la carpeta. `archivo-llamado`
es la misma búsqueda en una lista común.

**B: armar un árbol nuevo.** Un árbol no se modifica: se arma otro. `con-archivo-agregado` recorre el
árbol entero y vuelve a armar cada carpeta con `crea-carpeta`, el mismo nombre, sus subcarpetas
transformadas por la función de la lista, y sus archivos: los mismos, salvo en la carpeta `destino`,
que recibe uno más al final con `append`. `sin-archivo` tiene la misma forma, con `archivos-sin` en la
carpeta `origen`. Las dos son el esqueleto de un **recorrido que transforma**: una función para la
carpeta, que arma una carpeta, y otra para la lista, que arma una lista con `cons`.

**El diseño en cuatro pasos**, para `sin-archivo` con `notas.txt` y `figuras`, sobre `capitulos`:

1. El resultado esperado es `capitulos` con `figuras` sin `notas.txt`.
2. La carpeta es `capitulos`, con la subcarpeta `figuras` y los archivos `cap1.md` y `cap2.md`.
3. Se supone que `sin-archivo-lista` ya da la lista de subcarpetas transformada: `figuras` sin
   `notas.txt`.
4. `capitulos` no es el origen, así que sus archivos quedan igual, y se arma la carpeta con la lista
   del paso 3.

**Una versión intermedia que falla.** Si la carpeta que no es la buscada se devuelve tal cual, sin
recorrer sus subcarpetas, el cambio solo ocurre cuando la buscada es la raíz:

```scheme sin-ejecutar
(define (sin-archivo nombre origen c)
  (if (string=? origen (carpeta-nombre c))
      (crea-carpeta (carpeta-nombre c)
                    (carpeta-subcarpetas c)
                    (archivos-sin nombre (carpeta-archivos c)))
      c))
```

Con `figuras` como origen, devuelve `curso` sin cambios. Cada carpeta del camino hasta el origen
tiene que armarse de nuevo, porque cambia algo de lo que tiene adentro.

**C: primero las preguntas, después el árbol.** `con-archivo-copiado` busca las dos carpetas una vez,
en un `let`, y responde en el orden de los errores: falta una carpeta, falta el archivo en el origen,
el destino ya tiene uno con ese nombre. Solo si nada falla arma el árbol nuevo con B. Mover es copiar y
después borrar del origen. Si la copia devuelve un símbolo, ese es el resultado, y `symbol?` lo
distingue de una carpeta, que es una lista. Mover un archivo a su propia carpeta da `ya-existe`: el
archivo ya está en el destino.

**El árbol viejo.** Ninguna función usa `set!` ni nada con `!`: las carpetas nuevas comparten con la
vieja todo lo que no cambió, pero la vieja sigue igual. La última prueba de C lo comprueba: después de
mover, el árbol recibido es igual a `curso`, y el nuevo, distinto. En un sistema de archivos real, la
copia ocurre en el disco; aquí el resultado es un valor, como en la sección 4.3 la inserción en un
árbol de búsqueda devolvía un árbol nuevo.

**Ambigüedades.** La tarea de la Universidad de Chile que inspira el ejercicio permite copiar también
carpetas, supone que **todos** los nombres son únicos e identifica el archivo solo por su nombre. Aquí
los archivos pueden repetirse en carpetas distintas, así que el archivo se identifica por su nombre y
el de su carpeta; se copian solo archivos; y la gramática usa las dos listas del modelo 3, en lugar de
una carpeta con una lista mezclada de recursos. La fuente pide indicar un error; aquí se devuelve un
símbolo, para que el resultado sea un valor que una prueba puede comparar.

::: solucion 4-4-26
:::

**La barrera.** Las carpetas se arman siempre con `crea-carpeta` y se leen con sus selectores: Verificar
repite pruebas de A y C con la carpeta escrita `(carpeta nombre archivos subcarpetas)`.

**Otras soluciones.** Copiar recorre el árbol una vez para agregar, y mover, otra más para borrar.
Las dos se pueden hacer en una sola pasada: `trasladado` vuelve a armar cada carpeta con sus archivos
trasladados, sin el archivo si la carpeta es el origen y hay que borrar, y con el archivo al final si es
el destino. Un booleano, `borrar?`, distingue copiar de mover. Los errores se juntan en
`problema-del-traslado`, que devuelve el símbolo o `#f`, y `or` elige entre el problema y el árbol
nuevo. B sale como dos casos del traslado, con un nombre de carpeta que no existe, `""`, en el lugar
que no se usa.

::: solucion 4-4-26 un-solo-recorrido
:::

**Referencias.** Los registros están en el ejemplo 4-4-directorios; la búsqueda con `or`, en el
ejercicio 4-4-16; el árbol nuevo en lugar del modificado, en la inserción de la sección 4.3. Un
recorrido que transforma cada carpeta con la misma función es un `map` sobre el árbol, que el capítulo
5 escribe con orden superior.

## Ejercicio 4-4-27 — Una guía telefónica por teclado (3) {#ejercicio-4-4-27}

**Ejemplos primero.** Con Lu y Luz, etiquetados `(5 8)` y `(5 8 9)`:

- ninguno tiene las etiquetas vacías, así que la raíz no tiene valores;
- el reparto da ocho listas, y solo la cuarta, la de la tecla 5, tiene algo: los dos, ya con `(8)` y
  `(8 9)`;
- la guía de esa cuarta lista se construye igual: otra vez nadie sin etiquetas, y en la lista de la
  tecla 8 quedan `()` y `(9)`;
- en la guía de esa lista, Lu ya no tiene etiquetas: queda en la raíz, y Luz baja al hijo de la 9.

El resultado es el nodo 5-8 de la guía del ejercicio 4-4-18, con Lu y un hijo.

**A: siempre ocho listas.** `por-primera-etiqueta` no recorre la lista de etiquetados: recorre las
teclas, de la 2 a la 9, con una función auxiliar que lleva la tecla como parámetro, y para cada una
pide `con-primera-etiqueta`. Al pasar de la 9 devuelve `()`, y así la lista tiene ocho elementos
aunque todas estén vacías: es lo que pide la guía, que tiene un hijo por tecla aunque no lleve a
nadie. Es `hijos-por-teclas` del 4-4-18, con listas de etiquetados en lugar de guías.

**B: dos filtros.** `valores-sin-etiquetas` se queda con los que tienen las etiquetas vacías y
devuelve sus valores; `con-etiquetas`, con los otros. Las dos son la plantilla de filtrar del
capítulo 3, con la pregunta fija.

**C: una construcción recursiva.** La plantilla doble aparece del lado del resultado: la función
devuelve un árbol, y el bosque de ese árbol sale de otra función.

1. Si no hay etiquetados, la guía es la vacía.
2. Si hay, se arma un nodo: sus valores son los de B, y sus ocho hijos, las guías de las ocho listas
   que da A con los que todavía tienen etiquetas. `guias-de-listas` recorre esas ocho listas y llama
   a `guia-de-etiquetados` con cada una.

**Por qué termina.** Cada etiquetado que baja a un hijo pierde una etiqueta. Las etiquetas de cada
uno son finitas, y cuando se acaban el etiquetado se queda en un nodo. Una lista sin etiquetados da la
guía vacía, y ahí la recursión para: por eso las ramas sin abonados terminan enseguida, en vez de
bajar para siempre por ocho hijos vacíos.

**El diseño en cuatro pasos**, con Lu y Luz:

1. El resultado esperado es el nodo raíz de la guía de dos abonados, con un solo hijo no vacío, el de
   la 5.
2. Ninguno de los dos está sin etiquetas, y el reparto da ocho listas.
3. Se supone que `guias-de-listas` ya da las ocho guías: siete vacías y la del nodo 5.
4. Se arma el nodo con `crea-guia`, con `()` como valores y esas ocho guías como hijos.

**Una versión intermedia que falla.** Si se reparte la lista entera, sin separar los que ya no tienen
etiquetas,

```scheme sin-ejecutar
(define (guia-de-etiquetados es)
  (if (null? es)
      guia-vacia
      (crea-guia (valores-sin-etiquetas es)
                 (guias-de-listas (por-primera-etiqueta es)))))
```

`con-primera-etiqueta` le pide la primera etiqueta a Lu cuando ya no le queda ninguna: el `car` de la
lista vacía es un error. Con abonados cuyos nombres no son prefijos unos de otros también falla, en la
hoja: allí todos se quedan sin etiquetas a la vez.

::: solucion 4-4-27
:::

**Lo que hace *Concrete Abstractions*.** El libro escribe los dos filtros de B con `filter`, los
valores con `map`, los ocho hijos con `map` sobre el reparto, y los etiquetados de una lista de
abonados también con `map`: cada función que recorre una lista desaparece. La pregunta de qué
etiquetados tienen una tecla dada (`con-primera-etiqueta`, el ejercicio 8.27 del libro) vuelve en la
sección 5.4, con `filtrar`. Aquí cada recorrido está escrito.

**Una ambigüedad.** En un nodo con dos valores, ¿en qué orden van? El libro no lo dice. Con los
filtros, quedan en el orden de la lista de abonados: Ada antes que Bea si Ada viene antes. Por eso
`guia-de-abonados` con los ocho en otro orden da una guía de la misma forma pero con Bea primero, y
una prueba lo comprueba.

**Otras soluciones.** El reparto de A pide `con-primera-etiqueta` ocho veces, y cada una recorre la
lista entera. Se puede repartir en una sola pasada: el reparto de la lista vacía es una lista de ocho
listas vacías, y el de una lista no vacía es el del resto con el primero agregado adelante de la lista
de su tecla. Como el primero se agrega después de repartir el resto, queda delante de los que venían
después, y el orden se conserva. `agregado-en` es una recursión sobre la posición, como `list-ref`,
que arma la lista nueva en lugar de devolver un elemento.

::: solucion 4-4-27 en-una-pasada
:::

**Referencias.** Los registros, la consulta y la guía de ejemplo están en el ejercicio 4-4-18; la
cuenta y la lista de los valores, en el 4-4-19. Los filtros son los del capítulo 3. El ejercicio
4-4-28 construye otro árbol de prefijos, con un hijo por letra en lugar de uno por tecla.

## Ejercicio 4-4-28 — Árboles de prefijos {#ejercicio-4-4-28}

**Ejemplos primero.** Con el diccionario del dibujo:

- `(cantidad-de-palabras-bosque diccionario)` es 6, y la del nodo de la `s`, 3: sal, sol y sola;
- `(palabras (cadr diccionario))` es `((#\s #\a #\l) (#\s #\o #\l) (#\s #\o #\l #\a))`, y el
  listado del diccionario, `("mar" "masa" "mesa" "sal" "sol" "sola")`;
- `(en-diccionario? (string->list "sola") diccionario)` es `#t`, pero con `"mas"` es `#f`: el camino
  existe y termina en un nodo que no es final;
- con `"ma"`, `con-palabra` no agrega ningún nodo: marca como final la `a` de `m`-`a`.

**Dos clases de datos.** Un nodo tiene un carácter, una marca y un bosque; un diccionario es un
bosque. Cada pregunta es un par de funciones, con la plantilla de la sección. A diferencia del árbol
n-ario de la sección, aquí el diccionario es el bosque: no hay una raíz que guarde la palabra vacía,
y por eso el diccionario vacío es la lista vacía.

**A: contar.** Un nodo aporta 1 si es final y 0 si no, más las palabras de sus hijos; un bosque, las
de su primer nodo más las del resto. El `if` que da 1 o 0 es un número, y se suma como cualquier
otro.

**B: listar.** Las palabras que pasan por un nodo empiezan todas con su carácter. Se supone que
`palabras-bosque` ya dio las de los hijos, sin ese carácter, y se le pone adelante a cada una con
`con-caracter-adelante`, como `con-raiz-adelante` del ejemplo 4-4-caminos. Si el nodo es final, la
palabra de una sola letra, `(list c)`, va antes que las demás: así `sol` sale antes que `sola`.
`palabras-bosque` concatena las de cada nodo en el orden del bosque, que es el alfabético. `listado`
convierte cada lista de caracteres en una cadena.

**Ordenar sin comparar palabras.** El listado sale en orden alfabético sin que ninguna función
compare dos palabras. El orden lo pone la forma del árbol: los hermanos están ordenados por carácter,
y una palabra va antes que sus extensiones. Por eso `ordenadas` no ordena nada: arma el diccionario y
lo lista. Las repetidas desaparecen solas, porque una palabra que ya está solo vuelve a marcar el
mismo nodo. Es la idea del ordenamiento con un árbol de búsqueda de la sección 4.3: insertar todo y
recorrer en orden.

**C: buscar.** Es la búsqueda del ejercicio 4-4-20, con caracteres en lugar de bits y con la marca en
lugar de la pregunta por la hoja. En un nodo, el primer carácter tiene que ser el suyo, y además: si
la palabra termina ahí, el nodo tiene que ser final; si no, el resto tiene que estar en los hijos. En
un bosque, la palabra está en el primer nodo o en el resto. La palabra vacía no está nunca.

**D: insertar, devolviendo uno nuevo.** El diccionario no se modifica: se arma otro, que comparte con
el viejo todo lo que no cambia. Los casos del bosque:

1. la palabra está vacía: el mismo diccionario;
2. el bosque está vacío, o su primer nodo tiene un carácter mayor que el de la palabra: no hay nodo
   para ese carácter, y va uno nuevo **adelante**, para que el bosque siga ordenado. El nodo nuevo es
   uno sin marca y sin hijos, con la palabra insertada;
3. el primer nodo tiene el carácter de la palabra: se reemplaza por ese nodo con la palabra
   insertada, y el resto queda igual;
4. el primer nodo tiene un carácter menor: se conserva, y la palabra se inserta en el resto.

Y los del nodo, cuyo carácter ya es el primero de la palabra: si la palabra no tiene más caracteres,
el nodo pasa a ser final, con los mismos hijos; si tiene, el resto se inserta en sus hijos con
`con-palabra`. Las dos funciones se llaman entre sí, una por cada carácter.

**El diseño en cuatro pasos**, con `"so"` y el nodo de la `s`:

1. El resultado esperado es el mismo nodo, con la `o` marcada como final.
2. La palabra es `(#\s #\o)`, y el nodo tiene el carácter `#\s`.
3. Se supone que `(con-palabra '(#\o) (prefijo-hijos p))` ya da el bosque de los hijos con la `o`
   marcada.
4. Se arma un nodo con el carácter `#\s`, la misma marca, y ese bosque.

**Una versión intermedia que falla.** Si el caso 2 pone el nodo nuevo al final del bosque, en lugar de
adelante,

```scheme sin-ejecutar
(define (con-palabra w b)
  (cond ((null? w) b)
        ((null? b) (list (prefijo-con-palabra w (crea-prefijo (car w) #f '()))))
        ((char=? (car w) (prefijo-caracter (car b)))
         (cons (prefijo-con-palabra w (car b)) (cdr b)))
        (else (cons (car b) (con-palabra w (cdr b))))))
```

la palabra entra, y la búsqueda la encuentra, pero el bosque deja de estar ordenado: `"ala"` queda
después de la `m` y de la `s`, y el listado ya no es alfabético. Las pruebas de `ordenadas` y
«agregar una que va en el medio» fallan.

::: solucion 4-4-28
:::

**E y F.** `diccionario-de` inserta las palabras de una en una, empezando por la última: es la
plantilla de una lista, con `con-palabra` para combinar. El orden en que se insertan no cambia el
diccionario, y una prueba lo comprueba con las seis palabras del ejemplo desordenadas.

**Una decisión de representación.** Hay que marcar de algún modo dónde termina una palabra, porque
`sol` y `sola` pasan por los mismos nodos. Una opción es un campo en cada nodo, como aquí; otra, un
hijo especial, por ejemplo un nodo con un carácter que no aparece en las palabras. Con el campo, `sol`
y `sola` comparten el nodo de la `l`, y «¿es una palabra?» es una pregunta al nodo.

**Lo que Verificar no ve.** Las pruebas comparan listados y diccionarios enteros, pero no pueden ver
si `con-palabra` copia el diccionario entero o solo el camino de la palabra nueva: las dos versiones
dan el mismo valor.

**Otras soluciones.** Como el bosque está ordenado, la búsqueda puede abandonar en cuanto el primer
carácter de la palabra es menor que el del nodo: los que siguen son todavía mayores. Y en la
inserción, la cadena de nodos de una palabra que no comparte nada con el diccionario se puede escribir
aparte, con `cadena-de-prefijos`; la solución la obtiene insertando la palabra en un nodo vacío, que
es lo mismo.

::: solucion 4-4-28 con-orden
:::

**Referencias.** La guía telefónica de los ejercicios 4-4-18, 4-4-19 y 4-4-27 es otro árbol de prefijos, con
un hijo por tecla en lugar de uno por letra, y con todos sus hijos presentes aunque estén vacíos. Las
palabras binarias del ejercicio 4-4-20 son un árbol de prefijos de dos letras. `con-raiz-adelante`
está en el ejemplo 4-4-caminos, y el ordenamiento con un árbol de búsqueda, en la sección 4.3.

## Ejercicio 4-4-29 — Ramas fractales {#ejercicio-4-4-29}

**Ejemplos primero.**

- Los brotes del tronco en V son dos segmentos que salen de `(0, 8)`: uno a `(4, 12)` y otro a
  `(-4, 12)`. Cada uno mide la mitad del tronco en cada dirección.
- Los brotes del segmento de `(0, 8)` a `(4, 12)`, que va en diagonal, salen de `(4, 12)` girados
  igual que él: uno horizontal, hasta `(8, 12)`, y otro vertical, hasta `(4, 16)`.
- `(fractal 0 tronco en-v)` es el tronco; `(fractal 1 tronco en-v)` es una rama con el tronco y sus
  dos brotes.
- Con dos brotes por segmento, los niveles tienen 1, 2, 4, 8… segmentos: con cuatro niveles,
  $1 + 2 + 4 + 8 + 16 = 31$.

**Los datos.** Una planta es un segmento o una rama, y una rama tiene una lista de plantas: la forma
del árbol y el bosque, con dos variantes en el árbol, como los pasos del ejercicio 4-4-21. Un segmento
solo es una hoja, una punta que todavía no creció. El nodo interno guarda un segmento, igual que la
hoja: la diferencia es si ya echó brotes.

**A: una lista nueva.** `brotes` recorre el prototipo, una lista de puntos, y arma la lista de los
segmentos con `segmento-desde-extremo`: la plantilla de una lista que se transforma elemento a
elemento, del capítulo 3. El segmento viaja sin cambios.

**B: crecer en las puntas.** `crecido` tiene un caso por variante:

1. un segmento solo es una punta: pasa a ser una rama, con él mismo y sus brotes;
2. una rama ya creció: conserva su segmento, y hace crecer cada planta de su lista.

En una capa: si `crecido-bosque` hace crecer cada planta de la lista, la rama con esa lista nueva es
la planta con un nivel más. Un segmento de una rama nunca vuelve a echar brotes: solo crecen las
puntas.

**Una versión intermedia que falla.** Si una rama también echa brotes desde su segmento, como si
fuera una punta:

```scheme sin-ejecutar
(define (crecido a prototipo)
  (if (segmento? a)
      (crea-rama a (brotes a prototipo))
      (crea-rama (rama-segmento a)
                 (append (brotes (rama-segmento a) prototipo)
                         (crecido-bosque (rama-brotes a) prototipo)))))
```

en cada nivel el tronco echa otra vez los mismos dos brotes, encima de los que ya tenía: la planta de
dos niveles tiene 9 segmentos en lugar de 7, y las pruebas «crecido: una rama crece en las puntas» y
«segmentos: dos niveles, cada uno antes que sus brotes» fallan.

**C: una recursión sobre n.** La planta de `n` niveles es la de `n − 1` niveles, crecida una vez.
`fractal` no recorre ningún árbol por su cuenta: es una recursión sobre un natural, del capítulo 3,
que usa `crecido`.

**D: preorden.** `segmentos` es el preorden de la sección 4.2 repartido entre dos funciones: el
segmento de una rama, y después los de su lista de plantas, juntados con `append` como en
`caminos-bosque` del ejemplo 4-4-caminos. Una punta aporta su segmento solo.

**Por qué las coordenadas son exactas.** `segmento-desde-extremo` solo suma, resta y multiplica
coordenadas: no usa raíces ni funciones trigonométricas. Con un tronco de coordenadas enteras y un
prototipo de racionales, todos los puntos son racionales exactos, como `7/3` en las pruebas. La
fuente dibuja con coordenadas decimales; aquí se devuelven los segmentos, y el dibujo queda para quien
los reciba.

::: solucion 4-4-29
:::

**Otras soluciones.** `fractal` puede crecer desde arriba: la planta de `n` niveles es una rama con el
segmento y sus brotes, cada uno hecho crecer `n − 1` niveles. `fractales` hace eso para una lista de
segmentos. La planta es la misma, pero cada segmento se visita una sola vez, al nacer; la versión de
C recorre la planta entera en cada nivel para llegar a las puntas.

::: solucion 4-4-29 desde-arriba
:::

**Lo que viene.** La fuente arma, con una **fábrica de funciones**, la que hace crecer un segmento
según un prototipo: una función que recibe el prototipo y devuelve otra función. Aquí el prototipo es
un argumento más, porque las funciones todavía no son resultados; la fábrica llega en el capítulo 5.
`brotes` y `crecido-bosque` son un `map`, también del capítulo 5.

## Ejercicio 4-4-30 — Lista de materiales {#ejercicio-4-4-30}

**Ejemplos primero.**

- Las materias primas de `fabrica` son `(tabla liston tornillo barniz)`: las cuatro de lista vacía.
- Dos patas consumen `((liston . 2) (tornillo . 4) (barniz . 1/10))`: cada línea de la pata,
  multiplicada por 2.
- Un tornillo es una materia prima: fabricar 5 «consume» `((tornillo . 5))`.
- La mesa llega a los tornillos tres veces, por la tapa, por las patas y por su propia línea: 6, 8 y
  8, que suman 22.

**El árbol que no está escrito.** La tabla no tiene ningún árbol adentro: cada producto nombra sus
componentes, y cada componente se busca en la tabla. Pero al fabricar una mesa se recorre un árbol
n-ario, el de su **explosión**:

```dot
digraph {
  node [shape=box, fontsize=11]
  ordering=out
  mesa [label="mesa\n1"]
  tapa [label="tapa\n1"]
  pata [label="pata\n4"]
  t1 [shape=ellipse, label="tornillo\n8"]
  tabla [shape=ellipse, label="tabla\n3"]
  t2 [shape=ellipse, label="tornillo\n6"]
  b1 [shape=ellipse, label="barniz\n1/4"]
  liston [shape=ellipse, label="liston\n4"]
  t3 [shape=ellipse, label="tornillo\n8"]
  b2 [shape=ellipse, label="barniz\n1/5"]
  mesa -> tapa
  mesa -> pata
  mesa -> t1
  tapa -> tabla
  tapa -> t2
  tapa -> b1
  pata -> liston
  pata -> t3
  pata -> b2
}
```

Las cajas son productos fabricados y los óvalos, materias primas, cada uno con la cantidad que se
necesita para una mesa. El producto es el nodo, y su lista de líneas, el bosque: el par de funciones
es `explosion` para un producto y `explosion-lineas` para una lista de líneas. La pata aparece una
sola vez en la tabla, aunque una silla también la use: la tabla describe cada producto una vez, y el
árbol se arma al recorrerla.

**A: un filtro de la tabla.** `materias-primas` recorre la tabla como una lista de pares, y se queda
con la clave de cada par cuyo valor es la lista vacía: la plantilla de filtrar del capítulo 3. La
tabla es una lista de asociación, no un registro, y por eso se usan `car` y `cdr` sobre sus pares.

**B: la cantidad crece al bajar.** Los casos de `explosion` salen de la tabla:

1. si el producto no tiene líneas, es una materia prima: se consume la cantidad pedida, y el
   resultado es una lista con un solo par;
2. si tiene líneas, se consume lo que consumen sus líneas, para esa misma cantidad.

`explosion-lineas` junta con `append` lo de la primera línea y lo del resto, como `caminos-bosque`
del ejemplo 4-4-caminos. Para la primera línea, la cantidad del componente es la del producto
multiplicada por la de la línea: cuatro patas por mesa, para dos mesas, son ocho patas. La cantidad es
un parámetro que cambia al bajar, como la profundidad del ejercicio 4-4-01, solo que se multiplica en
lugar de sumar uno.

**Una versión intermedia que falla.** Si la línea pasa su propia cantidad, sin multiplicar por la del
producto:

```scheme sin-ejecutar
(define (explosion-lineas lineas cantidad t)
  (if (null? lineas)
      '()
      (append (explosion (linea-componente (car lineas))
                         (linea-cantidad (car lineas))
                         t)
              (explosion-lineas (cdr lineas) cantidad t))))
```

la mesa da bien los 8 tornillos propios y los 6 de la tapa, pero las cuatro patas aportan 2 tornillos
en lugar de 8: la pata no sabe cuántas veces se fabrica. Con un solo nivel de profundidad el error no
se ve; con dos, sí.

**C y D: juntar lo repetido.** La explosión tiene repetidos: tres pares de tornillos y dos de barniz.
`sumada` es `anotada` del ejemplo 3-9-frecuencias, que suma una cantidad en lugar de un 1, y
`agrupada` es `frecuencias`, con `sumada` en lugar de `anotada`. `requerimientos` es la explosión de
**una** unidad, agrupada. Las cantidades son racionales exactos: el barniz de la mesa es
$1/4 + 4 \cdot 1/20 = 9/20$ de litro.

**Ambigüedades.** El orden de la tabla de requerimientos no está fijado, y depende de cómo se agrupa:
por eso Verificar ordena las tablas antes de compararlas. Fabricar una materia prima la requiere a
ella misma, una unidad. Las unidades de medida (litros, unidades) son de la materia prima, no del
camino por el que se llega, y no hacen falta para sumar; la fuente las guarda en cada línea, y aquí
quedan afuera. En el ejemplo de la fuente, el resultado esperado dice 2 kg de una materia prima que,
con su propia tabla, suma 3: vale la pena calcular a mano un caso antes de confiar en un enunciado.

::: solucion 4-4-30
:::

**Otras soluciones.** En lugar de armar la lista con repetidos y agruparla al final, la tabla de lo
consumido puede viajar por el recorrido como un parámetro «sobre», como `preorden-sobre` del ejemplo
4-2-recorridos: cada materia prima alcanzada se suma a la tabla con `sumada`, y cada línea recibe la
tabla que dejó la anterior. No se arma la lista intermedia, y no hace falta `append`.

::: solucion 4-4-30 tabla-acumulada
:::

**Lo que viene.** Si un producto se nombrara a sí mismo, directa o indirectamente, la explosión no
terminaría: la tabla describe un **grafo**, que en una lista de materiales real no tiene ciclos. Los
grafos llegan en la sección 4.7. Con el capítulo 5, `materias-primas` es un filtro con la pregunta
como argumento, y `agrupada`, un plegado.
