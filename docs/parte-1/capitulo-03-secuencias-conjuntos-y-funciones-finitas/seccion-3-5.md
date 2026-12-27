---
prev:
  text: "3.4 Reducir"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-4
next:
  text: "3.6 Generar, comparar y ordenar"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-6
---

# 3.5 Transformar y filtrar elemento a elemento

Las reducciones de la sección 3.4 resumen una lista en un solo valor. Muchas otras preguntas piden
como respuesta **otra lista**: los precios con el descuento aplicado, los alumnos que aprobaron, la
frase sin las palabras repetidas. La tabla de moldes de la sección 3.1 tiene dos para eso. El molde
**«transformar»** convierte cada elemento en otro, y el resultado tiene uno por cada elemento de la
lista. El molde **«filtrar»** decide, elemento por elemento, si va al resultado o se saltea. Los dos
construyen la respuesta con `cons`, y por eso los dos devuelven `'()` para la vacía: es la lista a
la que todavía no se le antepuso nada, el valor que el quinto mandamiento indica para `cons`
(sección 3.4).

En esta sección cada función lleva escrita adentro lo que hace con cada elemento: elevarlo al
cuadrado, preguntar si es un número. El capítulo 5 separa esa parte y la recibe como argumento; aquí
se escribe la recursión completa cada vez, hasta que su forma se reconozca sola.

## Transformar cada elemento

La sección 2.6 siguió paso a paso `cuadrados`, la lista de los cuadrados de una lista de números.
Es el ejemplo más simple del molde «transformar», y el punto de partida de esta sección:

::: ejemplo 3-5-cuadrados el molde «transformar»: los cuadrados y sus leyes
<small>Fuentes: FRSF-rkt01-molde3, ML-3-ej4, ML-3.43, ML-3.48, 61A-H1.2, CS3-fa96-mt2-P1a,
CHI-EJ-2.12/2.13, UCO13-P4-E15, FT96-PS3-T, ST96-PS3, 6090-HW5-1, DP-5.2-18.</small>
:::

- **La plantilla, llenada.** Para la vacía, `'()`: no hay ningún cuadrado que dar. Para un `cons`,
  el cuadrado del primero va delante de los cuadrados del resto. En la plantilla de la sección 3.1,
  el `car` se transforma, `(* (car l) (car l))`, y el resto se entrega a la recursión. La traza de
  la sección 2.6 muestra cómo los `cons` quedan pendientes y se resuelven a la vuelta, de adentro
  hacia afuera.
- **Primera ley: el largo no cambia.** Cada elemento aporta exactamente un `cons` al resultado, ni
  más ni menos, así que `(largo (cuadrados l))` es siempre `(largo l)`. Es la marca del molde: si
  el resultado puede tener otro largo, la función no es una transformación.
- **Segunda ley: transformar una concatenación es concatenar las transformadas.** El cuadrado de
  cada elemento depende solo de ese elemento, no de dónde está ni de sus vecinos. Por eso da lo
  mismo concatenar primero y transformar después, o al revés: el archivo calcula los dos lados con
  `(1 2)` y `(3 4)`, y los dos dan `(1 4 9 16)`. La sección 3.4 encontró una ley parecida para las
  reducciones.
- **Otra cuenta en el mismo lugar.** `mitades` divide cada número por 2. Con enteros, la división de
  Scheme da racionales exactos: la mitad de 7 es `7/2`, no `3.5`. Con un inexacto en la lista, solo
  ese elemento sale inexacto, `5.0`: cada elemento se calcula por separado. `sucesores` suma 1 a cada
  número. Solo cambia la expresión que transforma el `car`; todo lo demás es igual.
- **El elemento nuevo puede ser de otro tipo.** `numeros-y-cuadrados` convierte cada número en la
  lista de dos números `(n n²)`, y su firma dice `(lista-de (lista-de numero))`. Transformar no
  obliga a devolver elementos de la misma clase.
- **`map`, de la sección 1.8.** `(map (lambda (x) (* x x)) l)` da los mismos cuadrados. `map` es
  esta recursión con la cuenta recibida como procedimiento. Aquí cada transformación se escribe
  entera, y el capítulo 5 muestra cómo se llega de esta forma a `map`.

Para probar una variante: escribir `dobles`, que multiplica cada número por 2, y comprobar las dos
leyes con una lista propia; escribir `valores-absolutos` sin mirar la sección 1.8, y después
compararla con la que está allí.

### Construir una lista con `cons`

Una lista de listas se transforma igual. `primeros-de-cada-una` toma una lista cuyos elementos son
listas, y devuelve el primero de cada una:

::: ejemplo 3-5-primeros el primero de cada sublista
<small>Fuentes: TLS-firsts, TLS-mandamiento-3.</small>
:::

- **Los ejemplos primero.** De `((mate cocido) (te verde) (cafe con leche))` salen `mate`, `te` y
  `cafe`. De la vacía no sale nada: `()`. Si el primero de una sublista es a su vez una lista, como
  en `(((a b) c) ((d) e))`, el resultado tiene listas: `((a b) (d))`.
- **El esqueleto, línea por línea.** `(null? l)` es la primera pregunta, como en toda recursión
  sobre una lista. Para la vacía, `'()`, porque el resultado es una lista y la vacía no tiene
  sublistas. Para un `cons`, `(car l)` es la primera sublista, y `(car (car l))` su primer
  elemento: el **primer elemento típico** del resultado. Lo demás del resultado son los primeros de
  las otras sublistas, `(primeros-de-cada-una (cdr l))`: la **recursión natural**, la llamada con
  el `cdr`. Un `cons` los junta.
- **El contrato.** La firma pide `(lista-de (lista-no-vacia-de a))`: cada sublista tiene que tener
  un primero. Con una sublista vacía, `(car '())` da un error.
- **Sin caso base.** `primeros-sin-caso-base` tiene solo la línea del `cons`. Con
  `((1 2) (3 4))` llega a la vacía, pide `(car '())` y falla. La línea del caso base no es un
  detalle: es lo que termina la recursión con una respuesta.

*The Little Schemer* resume la forma de `cuadrados` y de `primeros-de-cada-una` en su tercer
mandamiento: para construir una lista, se describe el primer elemento típico del resultado y se lo
agrega con `cons` a la recursión natural. Se suma a las reglas de la sección 2.5:

::: tip Reglas de la recursión
1. **Una pregunta por cada forma del dato.** Una lista es `'()` o un par: se pregunta primero
   `(null? l)`.
2. **La llamada recursiva cambia el argumento hacia el caso base:** con una lista, se recurre sobre
   el `cdr`.
3. **El caso base devuelve el neutro de la combinación:** 0 para `+`, 1 para `*`; cuando se
   construye con `cons`, `'()`.
4. **Para construir una lista, se describe su primer elemento típico** y se lo agrega con `cons`
   al resultado de la recursión natural.
:::

Para probar una variante: escribir `segundos-de-cada-una`, que toma el segundo de cada sublista, y
decidir qué contrato necesita; escribir `restos-de-cada-una`, que devuelve cada sublista sin su
primero, y predecir `(restos-de-cada-una '((1 2) (3)))`.

El primer ejercicio de la sección construye dos elementos por cada uno:

::: ejercicio 3-5-01 Duplicar cada elemento
★ **(1)** Escribir `duplicada`, que devuelve la lista con cada elemento escrito dos veces seguidas.
Por ejemplo, `(duplicada '(a b c))` vale `(a a b b c c)`.

<small>Fuentes: L99-P14 (Ninety-Nine Lisp Problems, reescrito), PY-fa22-lab10.duplicate,
6090-HW5-1.</small>
:::

[Solución del ejercicio 3-5-01](./soluciones-3-5.md#ejercicio-3-5-01)

## Filtrar: quedarse con algunos

En el molde «filtrar», cada elemento pasa por una pregunta. Si cumple, va al resultado; si no, se
saltea, y el resultado es solo el del resto:

::: ejemplo 3-5-filtrar el molde «filtrar»: números, pares e impares
<small>Fuentes: FRSF-rkt01-molde4, TLS-no-nums, TLS-all-nums, CS017-F17-HW3-1, C311-F24-a1,
6090-HW5-1.</small>
:::

- **Tres cláusulas.** La vacía da `'()`. Para un `cons` hay dos ramas, una por cada respuesta a la
  pregunta sobre el `car`: en `solo-numeros`, si es un número va delante del resultado del resto, y
  si no, el resultado es el del resto, sin ningún `cons`. El `cond` de tres cláusulas es la forma
  del molde.
- **Lo contrario de filtrar.** `sin-numeros` hace la pregunta de siempre con las ramas cambiadas de
  lugar: quita los que cumplen. Entre las dos se reparten todos los elementos, y el archivo lo
  comprueba sumando los dos largos. Quedarse con los pares es lo mismo que quitar los impares.
- **El largo puede cambiar.** Un elemento que se saltea no aporta ningún `cons`: el resultado
  tiene a lo sumo tantos elementos como la lista, y el orden de los que quedan no cambia.
- **La pregunta, adentro.** `impares` y `pares` difieren en una sola palabra, `odd?` o `even?`. El
  capítulo 5 escribe una sola función, `filtrar`, que recibe esa pregunta como argumento.

El molde ya apareció sin nombre. `primos-de`, del ejercicio 3-2-19, se queda con los primos de una
lista; `vagones-de-carga`, del ejercicio 3-4-10, con los vagones de carga de un tren; y
`las-de-largo`, del ejercicio 3-4-19, con las cadenas de un largo dado. Las tres tienen las mismas
tres cláusulas. Y las pelotas de la sección 3.1 vuelven, con velocidad, en el ejercicio 3-5-10:
moverlas todas un paso es transformar, y quedarse con las de un color es filtrar.

Para probar una variante: escribir `solo-simbolos`, que se queda con los símbolos de una lista de
átomos; predecir `(impares '())` y `(pares '(0))`.

::: haskell
Haskell tiene una notación para transformar y filtrar sin escribir la recursión: las **listas por
comprensión**, que copian la notación de conjuntos de la matemática,
$\{x \mid x \in A,\ x \text{ impar}\}$. La primera definición de abajo se lee «la lista de los `x` tomados de `xs` que cumplen `odd x`»:

```haskell
impares :: [Integer] -> [Integer]
impares xs = [x | x <- xs, odd x]

cuadrados :: [Integer] -> [Integer]
cuadrados xs = [x * x | x <- xs]
```

La expresión antes de la barra transforma, y la condición después de la coma filtra; las dos pueden
ir juntas: `[x * x | x <- xs, odd x]` son los cuadrados de los impares. R5RS no tiene nada
parecido, y ML tampoco: en esos lenguajes se escribe la recursión, como en esta sección, o se usan
las funciones del capítulo 5.
:::

### Quitar todas las apariciones

La sección 3.2 escribió `sin-primero`, que quita la primera aparición de un elemento, y dejó
pendiente la otra lectura de «eliminar un elemento»: quitarlo todas las veces que aparece. Es un
filtro, con la pregunta «¿es igual a `x`?»:

::: ejemplo 3-5-sin-todos quitar todas las apariciones
<small>Fuentes: TLS-multirember, PY-sp21-lab10.remove, TSPL-2.8-ej5.</small>
:::

- **Desde el esqueleto.** Para la vacía, `'()`. Para un `cons`, si el primero es igual a `x`, se
  saltea; si no, va delante del resultado del resto. Compara con `equal?`, como `sin-primero`, y
  sirve para símbolos, cadenas y listas.
- **Una sola línea de diferencia.** Puestas lado a lado en el archivo, `sin-todos` y
  `sin-primero` solo difieren en la segunda cláusula. Cuando encuentra a `x`, `sin-primero`
  devuelve el resto sin mirarlo: `(cdr l)`. `sin-todos` **sigue recorriendo**:
  `(sin-todos x (cdr l))`. Con `(pan yerba pan queso pan)`, la primera da
  `(yerba pan queso pan)` y la segunda `(yerba queso)`.
- **La traza.** Los últimos renglones del archivo son la traza de `(sin-todos 'b '(a b c b))`, y
  cada renglón vale lo mismo, `(a c)`:

  ```text
  (sin-todos 'b '(a b c b))
  = (cons 'a (sin-todos 'b '(b c b)))
  = (cons 'a (sin-todos 'b '(c b)))
  = (cons 'a (cons 'c (sin-todos 'b '(b))))
  = (cons 'a (cons 'c (sin-todos 'b '())))
  = (cons 'a (cons 'c '()))
  = (a c)
  ```

  Las dos `b` no dejan ningún `cons` pendiente: la llamada se reemplaza directamente por la
  llamada sobre el resto. Al final quedan dos `cons` pendientes, uno por cada elemento que se
  conserva, y se hacen a la vuelta.

Para probar una variante: escribir `sin-todos-los-de`, que recibe una lista de elementos para quitar
y los quita todos, con `pertenece?` de la sección 3.2; predecir
`(sin-todos '() '(1 () 2 ()))`.

Un filtro puede preguntar por más de un elemento a la vez. El ejercicio siguiente quita un elemento
cuando es igual al que lo sigue:

::: ejercicio 3-5-02 Sin repetidos consecutivos
★ **(2)** Escribir `sin-repetidos-consecutivos`, que reduce cada tramo de elementos iguales
consecutivos a uno solo, sin cambiar el orden. Un elemento que vuelve a aparecer más adelante,
después de otro distinto, se conserva: `(sin-repetidos-consecutivos '(a a b c c a))` vale
`(a b c a)`.

<small>Fuentes: L99-P08 (Ninety-Nine Lisp Problems, reescrito), CS3-fa04-mt2-P1a,
ML-3.68.</small>
:::

[Solución del ejercicio 3-5-02](./soluciones-3-5.md#ejercicio-3-5-02)

## Insertar y sustituir

Transformar y filtrar recorren la lista entera. Insertar un elemento nuevo después de otro, en
cambio, se parece a `sin-primero`: se busca la primera aparición, se hace el cambio, y el resto se
copia tal cual.

::: ejemplo 3-5-insertar insertar a la derecha, y dos intentos que fallan
<small>Fuentes: TLS-insertR, TLS-subst, ML-3.28.</small>
:::

- **Tres argumentos.** `insertado-a-la-derecha` recibe el elemento nuevo, el viejo que se busca y
  la lista, en el orden de *The Little Schemer*.
  `(insertado-a-la-derecha 'jueves 'miercoles '(lunes martes miercoles viernes))` vale
  `(lunes martes miercoles jueves viernes)`; si el viejo no está, la lista queda igual; si está dos veces, solo cambia
  la primera.
- **Las preguntas.** ¿La lista es vacía? Entonces no hay dónde insertar: `'()`. ¿El primero es el
  viejo? Entonces el cambio se hace aquí. Si no, el primero se conserva y se sigue buscando en el
  resto.
- **Primer intento.** La cláusula del viejo devuelve `(cdr l)`. Con `(lunes martes miercoles viernes)` da
  `(lunes martes viernes)`: se perdió `miercoles`, y `jueves` no aparece. Es `sin-primero` con otro nombre: devolver
  el resto es **quitar** el que se encontró.
- **Segundo intento.** La cláusula devuelve `(cons nuevo (cdr l))`. Da `(lunes martes jueves viernes)`: `jueves`
  aparece, pero en el lugar de `miercoles`. Todavía falta algo.
- **La versión correcta** pone las dos cosas delante del resto: `(cons viejo (cons nuevo (cdr l)))`.
  Lo que devuelve la cláusula tiene que contener todo lo que queda de la lista: el viejo, el nuevo y
  el resto.

El segundo intento no inserta, pero hace algo útil: cambia la primera aparición del viejo por el
nuevo. Con su propio nombre, `sustituido-el-primero`, es otra función de la familia. Una versión
que falla para un problema puede ser la respuesta de otro, y vale la pena preguntar qué hace antes
de borrarla.

Para probar una variante: escribir `insertado-a-la-izquierda`, que pone el nuevo **antes** del
viejo, cambiando solo la cláusula del viejo. La práctica sigue con la familia: insertar a la derecha
de todas las apariciones, a la izquierda de todas (con un intento que no termina), y sustituir el
primero de dos.

## Dos listas en paralelo

*The Little Schemer* llama **tupla** a una lista de números; no es la tupla de Haskell del recuadro
de la sección 3.1, que tiene una cantidad fija de componentes. Sumar dos tuplas es sumar sus
elementos posición a posición:
`(3 6 9)` y `(1 2 3)` dan `(4 8 12)`. La recursión baja por las dos listas a la vez, como la
intercalación del barajado de la sección 3.3:

::: ejemplo 3-5-suma-de-tuplas sumar dos listas elemento a elemento
<small>Fuentes: TLS-tup+, 6090-HW5-1.</small>
:::

- **Cuatro preguntas posibles.** Con dos listas, cada una puede ser vacía o un `cons`, y hay cuatro
  combinaciones: las dos vacías, solo la primera, solo la segunda, ninguna.
- **Con el mismo largo, quedan dos.** Si las dos tuplas tienen el mismo largo, se vacían al mismo
  tiempo: de las cuatro combinaciones solo pueden darse dos, las dos vacías o ninguna, y preguntar
  por `t1` alcanza. `suma-de-tuplas-iguales` tiene una sola pregunta, y en el
  caso de un `cons` suma los dos `car` y sigue con los dos `cdr`. El mismo largo es su
  precondición: con `(1 2)` y `(5)`, la segunda lista se vacía primero y la función pide
  `(car '())`.
- **Con largos distintos, las cuatro.** Si una lista es más larga, sus elementos de más no tienen
  con quién sumarse, y lo natural es copiarlos al final: `(1 2)` y `(5)` dan `(6 2)`. Escrita con
  las cuatro preguntas:

  ```scheme sin-ejecutar
  (define (suma-de-tuplas t1 t2)
    (cond ((and (null? t1) (null? t2)) '())
          ((null? t1) t2)
          ((null? t2) t1)
          (else (cons (+ (car t1) (car t2))
                      (suma-de-tuplas (cdr t1) (cdr t2))))))
  ```

- **La simplificación.** Si las dos son vacías, la segunda cláusula también da la respuesta
  correcta: `t2`, que es `'()`. La primera sobra, y queda la versión del archivo, con una regla que
  se lee sola: si una tupla se terminó, el resultado es la otra. La simplificación se hace después
  de que la versión larga funciona, como pide el sexto mandamiento de la sección 3.2.

Para probar una variante: escribir `producto-de-tuplas`, que multiplica posición a posición, y
decidir qué hacer con los elementos de más (¿copiarlos, o descartarlos?); predecir
`(suma-de-tuplas '() '())`. El ejercicio 3-5-04, la cremallera, recorre dos listas de la misma
manera y descarta lo que sobra.

::: haskell
En Haskell, `zipWith` recorre dos listas en paralelo y combina cada par de elementos con la función
que recibe; `zip` arma los pares, como la cremallera del ejercicio 3-5-04:

```haskell
sumaDeTuplas :: [Integer] -> [Integer] -> [Integer]
sumaDeTuplas = zipWith (+)

-- zip [1, 2, 3] "abc" == [(1, 'a'), (2, 'b'), (3, 'c')]
```

`zipWith` se detiene en cuanto una de las listas se termina, y descarta lo que sobra de la otra:
`zipWith (+) [1, 2] [5]` vale `[6]`, no `[6, 2]`. Es la versión de la cremallera, no la de
`suma-de-tuplas`. `sumaDeTuplas` se escribe sin nombrar sus argumentos, porque `zipWith (+)` ya es
una función que espera dos listas; el capítulo 5 explica esa aplicación parcial.
:::

## Codificación por corridas

Una lista con muchos elementos repetidos seguidos, como `(a a a a b c c a a d)`, se puede guardar
de manera más corta: cuatro `a`, una `b`, dos `c`, dos `a` y una `d`. Es la **codificación por
corridas**, que usan algunos formatos de imágenes para guardar filas de puntos del mismo color. Se
arma en dos pasos. El primero agrupa en sublistas los elementos iguales consecutivos:

::: ejemplo 3-5-empaquetada empaquetar repetidos consecutivos
<small>Fuente: L99-P09 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

`empaquetada` se diseña con los cuatro pasos de las soluciones guiadas:

1. **Un ejemplo.** `(empaquetada '(a a b c c c))` vale `((a a) (b) (c c c))`.
2. **Cabeza y cola.** La lista es `a` delante de `(a b c c c)`.
3. **El resultado sobre la cola, aceptado como dado.** `(empaquetada '(a b c c c))` vale
   `((a) (b) (c c c))`.
4. **Cómo combinar.** La cabeza, `a`, es igual a los elementos del primer paquete del resto, `(a)`:
   se suma a ese paquete, que pasa a ser `(a a)`, y los demás paquetes quedan igual. Si fuera
   distinta, empezaría un paquete nuevo, `(list (car l))`, delante de todos.

La combinación no es un `cons` simple, como en `cuadrados`: mira dentro del resultado del resto. Por
eso ese resultado se nombra con `let`, `del-resto`, como el máximo del resto en la sección 3.4. Hay
una tercera posibilidad: que el resto no tenga paquetes, porque la cabeza es el último elemento.
Entonces el resultado es un solo paquete con ella, `((z))`. Sin esa cláusula, la segunda pediría
`(car (car '()))`.

La traza del archivo empieza por la llamada más profunda, la del resto más corto, y sube hacia la
primera: cada renglón usa el valor del renglón anterior.

| Llamada | Cabeza | Del resto | Resultado |
|---|---|---|---|
| `(empaquetada '(b))` | `b` | `()` | `((b))`: el resto no tiene paquetes |
| `(empaquetada '(a b))` | `a` | `((b))` | `((a) (b))`: `a` no es `b`, paquete nuevo |
| `(empaquetada '(a a b))` | `a` | `((a) (b))` | `((a a) (b))`: `a` se suma al primero |

Para probar una variante: predecir `(empaquetada '(1 2 2 1 1))`; escribir `cantidad-de-tramos`, que
cuenta los tramos de una lista con `empaquetada` y `largo`.

El segundo paso convierte cada paquete en una lista de dos elementos, `(cantidad elemento)`:

::: ejemplo 3-5-codificada la codificación por corridas
<small>Fuente: L99-P10 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

- **Piezas ya escritas.** `codificada` no recorre la lista: compone `empaquetada` con
  `corridas-contadas`, que es una transformación. Cada paquete se convierte en la lista de su largo,
  con `largo` de la sección 3.1, y su primer elemento. Una lista `(cantidad elemento)` se llama una
  **corrida**.
- **Funciona con cualquier elemento.** Con los caracteres de `"aabccc"`, el resultado tiene
  caracteres: `((2 #\a) (1 #\b) (3 #\c))`.
- **Dos recorridos.** `empaquetada` recorre la lista, y `corridas-contadas` recorre los paquetes.
  El ejercicio 3-5-28 escribe la codificación en un solo recorrido, sin armar los paquetes.

Para probar una variante: predecir `(codificada '(1 1 2 1 1))` y comparar su largo con el de la
lista; ¿cuándo la codificación es **más larga** que la lista original?

La práctica tiene otras dos codificaciones: la modificada, en la que un elemento sin repetir queda
solo, sin el `(1 x)` (ejercicio 3-5-27), y la directa (ejercicio 3-5-28). El último ★ hace el camino
inverso:

::: ejercicio 3-5-03 Decodificar
★ **(2)** La codificación modificada escribe cada tramo de elementos iguales como
`(cantidad elemento)`, y un elemento sin repetir solo: `(a a b c c c)` se codifica
`((2 a) b (3 c))`. Escribir `copias`, la lista de `n` copias de un elemento, y `decodificada`, que
recibe una codificación modificada de una lista de átomos y devuelve la lista original. Tiene que
aceptar también una corrida `(1 x)`, como las que devuelve `codificada`.

<small>Fuente: L99-P12 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-5-03](./soluciones-3-5.md#ejercicio-3-5-03)

## Lo que viene

Los moldes de esta sección vuelven en el capítulo 5. Allí, `cuadrados`, `mitades` y `sucesores`
pasan a ser una sola función, `map`, que recibe la transformación; y `solo-numeros`, `impares` y
`sin-todos`, una sola función, `filtrar`, que recibe la pregunta. La sección 3.6 construye listas a
partir de un número, como los enteros de un rango, y compara y ordena listas. La sección 3.7 vuelve
sobre los `cons` pendientes de las trazas de esta sección, y muestra una manera de recorrer una
lista sin dejarlos pendientes.

Ejercicios de esta sección: [Práctica 3.5](./practica-3-5.md).
