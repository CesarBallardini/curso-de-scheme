---
prev:
  text: "5.4 Filtrar"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-4
next:
  text: "5.6 Reducir y acumular"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-6
---

# 5.5 Componer y construir

Las secciones anteriores escribieron funciones que **reciben** funciones (`mapeo`, `filtrar`,
`alguno?`) y funciones que **fabrican** funciones (las secciones y `currificar`). Esta sección
junta las dos cosas: funciones que reciben funciones y arman otra con ellas. Las maneras de
combinar funciones son pocas y se repiten mucho. MacLennan propone buscarlas, darles un nombre y
estudiar sus leyes, como se estudian las de la suma.

Son dos. **Componer** dos funciones es aplicar una al resultado de la otra: una tubería por la que
pasa el dato. **Construir** es aplicar varias funciones al mismo dato y juntar los resultados. Con
las dos se pueden escribir definiciones que no nombran sus datos, armadas solo con funciones, y se
pueden armar dibujos: colchas hechas de letras que se giran y se apilan.

::: actividad Antes de empezar
Leer `(map car (filtrar deudor? clientes))` de adentro hacia afuera, como la evalúa Scheme, y decir
en palabras qué calcula. ¿Qué función se aplica primero a `clientes`? ¿Y última? Después, escribir
`(car (cdr (cdr l)))` con una sola de las funciones `c…r` de la sección 1.3.
:::

## Componer

`(cuadrado (sucesor 4))` aplica `sucesor` y después `cuadrado`. Si esa cuenta se necesita para
muchos números, se puede escribir `(lambda (x) (cuadrado (sucesor x)))`. Pero esa forma, «aplicar
`g` y después `f`», es siempre la misma: solo cambian las dos funciones. La receta de abstracción de
la sección 5.2 las convierte en parámetros, y sale `componer`.

::: ejemplo 5-5-componer componer, definiciones sin parámetro y tuberías
<small>Fuentes: FRSF-fos-composicion, ML-6-ej6, L6-ej22, MK-AP-1..13.</small>
:::

- **`componer`** recibe dos funciones, `f` y `g`, y devuelve la función que aplica primero `g` y
  después `f`. En matemática se escribe $f \circ g$ y se lee «`f` después de `g`»:
  $(f \circ g)(x) = f(g(x))$. Su firma, `(b -> c) (a -> b) -> (a -> c)`, dice que lo que devuelve
  `g` tiene que ser algo que `f` acepte: el `b` aparece en los dos lugares. La cátedra la llama
  `composicion`.
- **La de la derecha va primero.** `((componer cuadrado sucesor) 4)` da 25 y
  `((componer sucesor cuadrado) 4)` da 17. La sustitución de la sección 2.6 muestra por qué:

  | Expresión | Qué pasó |
  |---|---|
  | `((componer cuadrado sucesor) 4)` | la expresión de partida |
  | `((lambda (x) (cuadrado (sucesor x))) 4)` | el cuerpo de `componer`, con `f` y `g` reemplazadas |
  | `(cuadrado (sucesor 4))` | la `lambda` aplicada a 4 |
  | `(cuadrado 5)` | primero `sucesor` |
  | `25` | después `cuadrado` |

  El orden es el de la escritura anidada: en `(cuadrado (sucesor x))` también se lee primero la
  función de afuera y se aplica primero la de adentro.
- **Definir sin parámetro.** Una composición es un valor como cualquier otro, y `define` le da un
  nombre sin escribir ningún parámetro: `vacia?` es `zero?` después de `length`, y `segundo` es `car`
  después de `cdr`, que es lo que hace `cadr`. Las funciones `c…r` de la sección 1.3 son
  composiciones de `car` y `cdr` con nombre propio.
- **Tres funciones.** Para componer tres, se compone una con la composición de las otras dos. Da lo
  mismo cuál par se arme primero: las dos expresiones con `abs` dan 10. Es la ley asociativa,
  $f \circ (g \circ h) = (f \circ g) \circ h$, y por eso se puede escribir $f \circ g \circ h$ sin
  paréntesis. El capítulo 6 la demuestra.
- **Una pregunta compuesta.** Un cliente es un par `(nombre . saldo)`, como en 5-4-filtrar.
  «¿Debe?» es «¿el saldo es negativo?», y el saldo es el `cdr`: `deudor?` es `negative?` después de
  `cdr`. MacLennan escribe así las preguntas sobre registros: un selector que saca el campo y un
  predicado que lo mira.
- **Tuberías.** Los nombres de los deudores son dos pasos: filtrar los deudores, después quedarse con
  el `car` de cada uno. Con las secciones de la 5.3, cada paso es una función de un argumento,
  `(seccion-izquierda filtrar deudor?)` y `(seccion-izquierda map car)`, y la consulta es su
  composición. `deuda-total` agrega un tercer paso, la suma. Se leen de derecha a izquierda, en el
  orden en que pasa el dato:

  ```dot
  digraph {
    rankdir=LR
    node [shape=box, fontsize=11]
    datos [label="clientes", shape=plaintext]
    f [label="filtrar deudor?"]
    m [label="map cdr"]
    s [label="apply +"]
    r [label="-350", shape=plaintext]
    datos -> f -> m -> s -> r
  }
  ```

  La sección 5.4 escribía lo mismo nombrando la lista: `(map car (deudores clientes))`. La tubería
  no nombra la lista de clientes: es una función que espera cualquier lista.

Para probar una variante: componer `sucesor` consigo mismo y aplicarlo a 5; escribir `caddr` con dos
`componer`; agregar a la tubería de `deuda-total` un paso que cambie el signo, para que la deuda dé
positiva.

## Construir: varias funciones, un argumento

La otra combinación aplica varias funciones al **mismo** argumento. Una lista de funciones es un
dato como cualquier otro, y `map` puede recorrerla con una `lambda` que aplica cada una al
argumento.

::: ejemplo 5-5-construccion una lista de funciones, la construcción y las tablas que arma
<small>Fuentes: ML-6-ej7, UA-T2-5.6, MIC-ej-lisp-funcall.</small>
:::

- **Funciones en una lista.** `(map (lambda (f) (f 9)) (list abs - cuadrado sucesor))` aplica cada
  función de la lista a 9. La `lambda` recibe una función en su parámetro `f` y la aplica con
  `(f 9)`, como a cualquier otra. En Common Lisp no es así: una variable y una función viven en
  lugares separados, y una función que llega en una variable se aplica con `funcall`. En Scheme hay
  un solo lugar para los dos, y por eso un procedimiento es un valor como un número.
- **La construcción.** `construccion` recibe las funciones y devuelve la función que hace esa
  cuenta con cualquier argumento. El punto de `(construccion . fs)` junta todos los argumentos en la
  lista `fs`, como en `con-etiqueta` de la sección 1.5, y por eso acepta cualquier cantidad de
  funciones. Su firma, `(a -> b) ... -> (a -> (lista-de b))`, dice que todas reciben el mismo tipo
  de dato.
  MacLennan la escribe $(f; g; h)$ y devuelve una tupla; aquí da una lista.
- **Tablas.** Con `map`, una construcción da una fila por cada argumento: el número, su cuadrado y su
  cubo. La función `(lambda (x) x)`, que devuelve su argumento tal cual, pone el número mismo en la
  primera columna; se llama **identidad**, y la sección 5.7 le da un nombre. La tabla de MacLennan
  es la de un ángulo con su seno, su coseno y su tangente: los valores son inexactos, como los de la
  sección 1.2.
- **Columnas de un registro.** Cada alumno es una lista `(nombre nota nota nota)`. La construcción
  de `car` y de la mejor nota da, de cada alumno, solo las dos columnas que interesan. MacLennan lo
  llama un **subarchivo vertical**: el filtro de la sección 5.4 elige filas, y esto elige columnas.
- **Resultados de tipos distintos.** Las funciones de una construcción reciben todas el mismo
  argumento, pero cada una devuelve lo suyo: la última del ejemplo da un número, una lista y un
  símbolo. Una lista de Scheme acepta valores de cualquier tipo; el recuadro de Haskell muestra qué
  pasa en un lenguaje con tipos.
- **El producto directo.** Una variante de la construcción aplica cada función a **su** componente:
  $(f \times g)(x, y) = (f(x), g(y))$. El ejercicio 5-5-17 la escribe y muestra que cada una se
  puede definir con la otra.

Para probar una variante: agregar a la tabla del ejemplo una columna con el doble; armar con
`construccion` el mínimo, el máximo y el largo de una lista de números (`min` y `max` con `apply`).

La cátedra pide dos funciones que toman una lista de funciones. Una las encadena: aplica a cada
elemento la primera, al resultado la segunda, y así. La otra junta varios predicados en un solo
filtro. La primera es una composición de muchas; la segunda, `filtrar` con una pregunta construida.

::: ejercicio 5-5-01 encadenada, mapeo-encadenado y filtro-de-todos
★ **(2)** La cátedra llama `aplica-mapeo` y `aplica-filtro` a las funciones de B y C; aquí se
nombran por lo que devuelven. **A.** Escribir `encadenada`, que recibe una lista de funciones de un
argumento y devuelve la función que las aplica en orden: primero la primera, al resultado la
segunda, y así. Con la lista vacía, devuelve la función que deja su argumento como está. **B.**
Escribir `mapeo-encadenado`, que aplica a cada elemento de una lista todas las funciones de otra, en
ese orden, sin recursión: con `map` y `encadenada`. **C.** Escribir `filtro-de-todos`, que recibe
una lista de predicados y devuelve la función que, aplicada a una lista, da los elementos que cumplen
todos los predicados, en su orden. Los predicados se prueban en el orden de la lista, y cuando uno
falla, los siguientes no se aplican a ese elemento. Verificar aplica las funciones que devuelven `encadenada`
y `filtro-de-todos` a varias listas, y guarda dos de las funciones devueltas a la vez, para
comprobar que cada una conserva sus datos.

<small>Fuentes: FRSF-rkt03-B5, FRSF-rkt03-B6, UA06-C4-E6, DP-ej-chequear-jugada.</small>
:::

[Solución del ejercicio 5-5-01](./soluciones-5-5.md#ejercicio-5-5-01)

## Colchas de texto

*Concrete Abstractions* empieza con un ejemplo que no es de números: armar colchas, esos cobertores
hechos de cuadrados de tela cosidos. Cada cuadrado es un **bloque básico**, y la colcha sale de unir
copias del bloque, algunas giradas. Bastan dos operaciones: poner una imagen encima de otra y darle
un cuarto de vuelta a la derecha. Todo lo demás se arma combinándolas.

El libro usa imágenes de verdad. Aquí una imagen es una lista de cadenas del mismo largo, una por
renglón, y cada carácter es un cuadradito: `#` pintado y `.` vacío. Los dos bloques del ejemplo, `ele`
y `diagonal`, son así:

```text
#..    #..
#..    .#.
###    ..#
```

::: ejemplo 5-5-colchas apilar, girar y lo que sale de componerlas
<small>Fuentes: CA-ej-colchas.</small>
:::

- **Las dos primitivas** se dan hechas, como las da el libro. `apilada` pone una imagen encima de
  otra del mismo ancho: es `append` de los renglones. `girada-derecha` da un cuarto de vuelta en el
  sentido de las agujas del reloj. Por dentro, invierte el orden de los renglones y después lee las
  columnas como renglones: `(apply map list …)` toma el primer carácter de cada renglón, después el
  segundo, y así, con el `map` de varias listas de la sección 1.8. No hace falta entenderla para
  usarla: alcanza con saber qué hace.
- **Girar.** La ele girada a la derecha queda con la barra larga arriba, y la diagonal pasa a ir de
  arriba a la derecha hacia abajo a la izquierda:

  ```text
  ###    ..#
  #..    .#.
  #..    #..
  ```

- **Media vuelta y cuarto a la izquierda.** Media vuelta es girar a la derecha dos veces:
  `(componer girada-derecha girada-derecha)`. Un cuarto de vuelta a la izquierda son tres a la
  derecha: girar a la derecha después de la media vuelta. Las dos se definen sin parámetro, porque
  son composiciones.
- **Las leyes se comprueban.** Dos medias vueltas dejan la imagen como estaba: `equal?` lo confirma.
  Cuatro cuartos de vuelta, también.
- **Lado a lado.** Poner una imagen al lado de otra es pegar cada renglón de la izquierda con el de
  la derecha, con el `map` de dos listas y `string-append`. El ejercicio 5-5-10 pide escribirlo solo
  con las dos primitivas, como el libro.
- **Un bloque de colcha.** Con dos motivos, uno al lado del otro, y debajo los mismos cambiados de
  lugar, sale un bloque de 6 por 6:

  ```text
  #..#..
  #...#.
  ###..#
  #..#..
  .#.#..
  ..####
  ```

  Girar el bloque entero lo gira todo: cada pieza queda girada y en otro lugar. La ele, que estaba
  arriba a la izquierda, queda arriba a la derecha.

Para probar una variante: dibujar un bloque básico propio de 4 por 4; apilar la ele sobre su media
vuelta; poner lado a lado la diagonal y la diagonal girada, y ver qué figura forman.

La práctica arma con estas dos primitivas el **molinete** del libro, cuatro copias giradas de un
bloque, y después colchas de cualquier tamaño, un damero y números dibujados.

## Definir sin nombrar los datos

Hay dos maneras de definir el promedio de una lista. Una dice qué se hace con la lista: «sumar `l`,
y dividir por el largo de `l`». La otra dice cómo se arma la función con otras: «el cociente de la
suma y el largo». MacLennan, siguiendo a Backus, llama a la primera una definición **a nivel de los
objetos** y a la segunda, **a nivel de las funciones**.

::: ejemplo 5-5-a-nivel-de-funciones el promedio y el sueldo, con datos y sin ellos
<small>Fuentes: ML-6-ej8, PLLC-ej-polimorfismo-de-let.</small>
:::

- **El promedio, de las dos maneras.** `promedio` nombra la lista `l`. `promedio-sin-datos` no
  nombra nada: construye la suma y el largo, que dan una lista de dos números, y después aplica `/`
  a esa lista. Paso a paso, con `(4 8 9)`:

  | Expresión | Qué pasó |
  |---|---|
  | `(promedio-sin-datos '(4 8 9))` | la expresión de partida |
  | `((seccion-izquierda apply /) ((construccion suma length) '(4 8 9)))` | la composición: primero la construcción |
  | `((seccion-izquierda apply /) '(21 3))` | la suma y el largo |
  | `(apply / '(21 3))` | la sección |
  | `7` | el cociente |

  `suma` también está definida sin parámetro: es `apply` con el `+` fijo, una sección.
- **Funciones de varios niveles.** `cociente-de` lleva la división al nivel de las funciones: el
  cociente de `f` y `g` es la función que en `x` vale `f(x) / g(x)`. Con ella, el promedio se
  escribe `(cociente-de suma length)`, y se lee como se dice: la suma dividida por el largo.
  `producto-de` hace lo mismo con el producto. Las dos son iguales salvo por el operador, y el
  ejercicio 5-5-16 lo convierte en un parámetro.
- **El sueldo.** El empleado es el registro de la sección 4.1, con su tarifa por hora y sus horas del
  mes. Las primeras 160 horas se pagan a la tarifa, y las que pasan, a una vez y media: `horas-pagas`
  hace esa cuenta, con `min` y `max`, y el sueldo es la tarifa por las horas pagas. A nivel de
  funciones, `sueldo-sin-datos` es el producto de la tarifa y de las horas pagas después de las
  horas: la misma cuenta, sin nombrar al empleado.
- **No siempre conviene.** `horas-pagas-sin-datos` es correcta, como lo muestran las dos listas
  iguales, pero para entenderla hay que desarmarla. MacLennan pesa las dos formas. La que nombra los
  datos suele leerse mejor, porque muestra qué se hace con ellos, y se presta para las demostraciones
  por inducción del capítulo 6. La que no los nombra muestra la estructura, como una tubería, y se
  presta para demostrar con leyes, como la asociativa de `componer`, sin mirar los datos. Cada
  programador desarrolla su propio criterio; muchas veces lo mejor es una mezcla, como
  `sueldo-sin-datos`, que usa `horas-pagas` con su parámetro.
- **Una sola `componer` para todos los tipos.** La misma `componer` armó funciones de números, de
  listas de clientes, de imágenes y de símbolos a cadenas. Su firma tiene variables de tipo, `a`, `b`
  y `c`, que en cada uso valen otra cosa. El recuadro muestra lo que eso pide en un lenguaje con
  tipos.

Para probar una variante: escribir sin parámetro la función que da el largo de la lista sin
repetidos; escribir con `producto-de` el área de un rectángulo dado como par `(base . altura)`.

## Una tabla de verdad de n variables

La sección 2.5 escribió la tabla de verdad de una función de dos variables, con sus cuatro filas
escritas a mano, y la sección 4.6 la de una fórmula guardada como dato. Con tres variables hay ocho
filas; con n, $2^n$. Escribirlas a mano deja de ser posible, pero se pueden **generar**: las
asignaciones de n variables salen de las de n − 1, una vez con `#t` adelante y otra con `#f`. Con
`apply`, cada asignación pasa a ser la lista de argumentos de la fórmula. Es el problema 48 de L-99.

::: ejercicio 5-5-02 La tabla de verdad de n variables
★ **(2)** Una fórmula de n variables se da como una función de n argumentos booleanos, escrita con
`y`, `o` y `no` de la sección 2.5. **A.** Escribir `asignaciones`, que da la lista de todas las
listas de n booleanos, con `#t` antes que `#f` en cada lugar: `(asignaciones 2)` da
`((#t #t) (#t #f) (#f #t) (#f #f))`, las filas de la sección 2.5. **B.** Escribir `tabla-de-verdad`,
que recibe n y la fórmula y da una fila `(v1 … vn valor)` por cada asignación, en el mismo orden, sin
recursión: con `map` y `apply`. **C.** Escribir `tautologia?`, que responde si la fórmula es
verdadera en todas las asignaciones, con `todos?` de la sección 5.4.

<small>Fuentes: L99-P48 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 5-5-02](./soluciones-5-5.md#ejercicio-5-5-02)

::: haskell
En Haskell la composición es el operador `(.)`, y `f . g . h` es $f \circ g \circ h$. Como cada
función recibe un solo argumento (sección 5.3), las tuberías se escriben sin nombrar el dato: es el
estilo **sin puntos** (*point-free*). El nombre viene de la matemática, donde los «puntos» son los
elementos del dominio: los argumentos, que no aparecen. No se refiere a los puntos de `(.)`.

```haskell
(.) :: (b -> c) -> (a -> b) -> (a -> c)

sumaDeCuadrados :: [Integer] -> Integer
sumaDeCuadrados xs = sum (map (^ 2) xs)    -- nombra la lista
sumaDeCuadrados'   = sum . map (^ 2)       -- sin puntos: una tubería

(sum . map (^ 2) . filter even) [1 .. 6]   -- 56: 4 + 16 + 36
zipWith (*) [1, 2, 3] [4, 5, 6]            -- [4,10,18]: el map de dos listas
```

Una lista de Haskell tiene todos sus elementos del mismo tipo, también si son funciones. Por eso una
lista de funciones aplicadas al mismo argumento solo admite funciones con el mismo tipo de resultado,
y la construcción de resultados mezclados devuelve una tupla:

```haskell
map ($ 9) [abs, negate, (^ 2), (+ 1)]      -- [9,-9,81,10]
(\x -> (length x, reverse x)) "sol"        -- (3,"los"): un número y una cadena
```

La firma de `(.)` tiene variables de tipo, como la de `componer`, y el compilador las infiere solo.
Una definición local con `let` también se generaliza: la misma `comp` sirve con dos tipos distintos
en la misma expresión.

```haskell
let comp f g x = f (g x) in (comp length show 1234, comp not even 4)   -- (4,False)
```

En Standard ML la composición es el operador infijo `o`, y `(f o g) x` es `f (g x)`; en OCaml se
define con una línea:

```ocaml
let componer f g x = f (g x)
let segundo l = (componer List.hd List.tl) l
```
:::

## Lo que viene

La práctica empieza con `componer` y `construccion` escritas a mano, el complemento de un predicado
y tablas para predecir lo que dan sus combinaciones. Sigue con tuberías sin recursión: vocales y
siglas, el producto interno, `assoc` y la distancia como composiciones, consultas sobre productos.
Hay funciones elevadas al nivel de las funciones, el producto directo, la versión suavizada de una
función y estrategias del dilema del prisionero armadas con otras. Las colchas vuelven con el
molinete, el damero, números dibujados e imágenes hechas de procedimientos. Termina con composiciones
de tablas, el selector que extrae una posición de una lista anidada y los tipos de los combinadores
del cálculo lambda.

`encadenada`, del ★ 5-5-01, recorre una lista de funciones y las va componiendo una con otra. La
sección 5.6 llama **plegado** a ese recorrido, y con él escribe sin recursión la suma, el producto y
la composición de una lista de funciones.

Ejercicios de esta sección: [Práctica 5.5](./practica-5-5.md).
