# Práctica de la sección 5.5

Ejercicios de la sección «[5.5 Componer y construir](./seccion-5-5.md)» del
[capítulo 5](./index.md). Los dos marcados con ★, «encadenada, mapeo-encadenado y filtro-de-todos» y
«La tabla de verdad de n variables», están en el texto de la sección. Los de esta página están
ordenados por dificultad, y son más de los que caben en la semana: si hay una hora, el recorrido
sugerido es **5-5-04**, **5-5-06** y **5-5-10**. El resto es práctica optativa, con solución y
pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-5-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `componer` y `construccion` son las de los ejemplos de la
sección; `filtrar`, `alguno?` y `todos?`, las de la sección 5.4, y las secciones, las de la 5.3.
Los ejercicios que las usan las dan ya escritas en el bloque.

## Dificultad (1)

::: ejercicio 5-5-03 La construcción y sus parientes
**(1)** La construcción del ejemplo [5-5-construccion](./seccion-5-5.md) aplica varias funciones al
mismo argumento. Este bloque no la trae: se escribe, con sus parientes. Ninguna de las funciones
pedidas se llama a sí misma; se escriben con `map`, `apply` y `lambda`.

- **A.** `construccion`, que recibe cualquier cantidad de funciones de un argumento y devuelve la
  función que las aplica todas a su argumento y da la lista de los resultados, en el orden de las
  funciones. `((construccion abs -) -4)` es `(4 4)`.
- **B.** `valores-en`, que recibe una **lista** de funciones `fs` y un valor `x`, y da la lista de los
  valores de las funciones en `x`. Es el `map` al revés: una sola entrada y muchas funciones.
  `(valores-en (list abs - (lambda (x) (* 2 x))) -5)` es `(5 5 -10)`.
- **C.** `suma-de-valores-en`, la suma de esos valores. `(suma-de-valores-en (list abs -) -5)` es
  10.
- **D.** `valores-por-elemento`, que recibe una lista de funciones y una lista de elementos, y da,
  **para cada elemento**, la lista de los valores de las funciones en él: una lista por elemento.
  `(valores-por-elemento (list abs -) '(-1 2))` es `((1 1) (2 -2))`.

<small>Fuentes: ML-6.59, CA-7.42, FRBA-G4-OSL10/11, FRSF-guia2-ej38, MK-PL.</small>
:::

[Solución del ejercicio 5-5-03](./soluciones-5-5.md#ejercicio-5-5-03)

::: ejercicio 5-5-04 componer, a mano
**(1)** Sin mirar el ejemplo [5-5-componer](./seccion-5-5.md):

- **A.** Escribir `componer`, que recibe dos funciones de un argumento, `f` y `g`, y devuelve la
  función que aplica primero `g` y después `f` al resultado. `((componer abs -) 4)` es 4.
- **B.** Con `componer`, `car` y `cdr`, y sin nombrar la lista, redefinir `sin-los-dos-primeros`
  (la lista sin sus dos primeros elementos: el `cddr` de R5RS) y `tercero` (su tercer elemento: el
  `caddr`), los selectores del ejercicio 3-1-02. El ejemplo de la sección ya hizo `segundo`, el
  `cadr`.
- **C.** Escribir `autocompuesta`, que recibe una función `f` de un argumento y devuelve `f`
  compuesta consigo misma, con `componer`. `((autocompuesta cdr) '(a b c d))` es `(c d)`.

<small>Fuentes: CA-5.16, ML-6.44, PY-sp23-lab11.composed, CS2500-F14-Ex2-4a, TSPL-2.6.2,
CS3-fa04-mt2-P4a, ST98-PS2-T4, MIC-ej-componer.</small>
:::

::: predecir 5-5-04 Predecir composiciones
El bloque trae `componer` (la respuesta de **A**: conviene resolver **A** antes), `sucesor` y
`cuadrado`. Predecir el valor de cada expresión. Si da un error, la respuesta es `error`; si es un
procedimiento, `procedimiento`.

<small>Fuentes: FT98-PS3-T5, FA02-Q1-1.</small>
:::

[Solución del ejercicio 5-5-04](./soluciones-5-5.md#ejercicio-5-5-04)

::: ejercicio 5-5-05 Por composición y aplicación parcial
**(1)** Las guías de Haskell definen muchas funciones sin nombrar el dato, con la composición `(.)`
y la aplicación parcial. El bloque trae `componer`, `seccion-izquierda` y `seccion-derecha`, de los
ejemplos [5-5-componer](./seccion-5-5.md) y [5-3-secciones](./seccion-5-3.md), `cuadrado`, `doble`,
`conversor`, del ejercicio 5-3-10, y `version-segura`, del 5-3-09. Escribir cada función con
`componer` y secciones, **sin nombrar el dato** donde se pueda: `(define nombre (componer …))`.

- **A.** `multiplo-de`, que recibe `b` y devuelve el predicado «es múltiplo de `b`»: el `multiplo?`
  del ejercicio 1-6-01, con el divisor primero. Con ella, `bisiesto?`, del ejercicio 2-5-05: un año
  es bisiesto si es múltiplo de 400, o si es múltiplo de 4 y no de 100.
- **B.** `inversa-de-la-raiz`, $x \mapsto 1/\sqrt{x}$; `sumado-al-cuadrado`, que recibe `m` y
  devuelve $n \mapsto m + n^2$; y `potencia-par?`, que recibe `n` y `m` y responde si $n^m$ es par.
- **C.** `persona-mayor?`, si una persona `(nombre . edad)` tiene 18 años o más;
  `costo-de-estacionamiento`, lo que se paga por los minutos que estuvo un auto, a 900 pesos la hora
  o fracción (61 minutos pagan dos horas); `paso-de-collatz`, la mitad de un entero par y el triple
  más uno de un impar (el paso del ejercicio 2-6-22); y `par-siguiente`, que da el paso de Collatz
  de las dos componentes de un par de enteros: `(par-siguiente '(6 . 7))` es `(3 . 22)`.
- **D.** Una pizza tiene 8 porciones, cuesta 12000 pesos y cada persona come 3 porciones; se
  compran pizzas enteras y todos pagan lo mismo. `pizzas-necesarias`, cuántas pizzas hacen falta
  para `p` personas, y `cuota-por-persona`, lo que paga cada una. `alguno-de-tres?`, que recibe un
  predicado y tres valores y responde si alguno lo cumple.
- **E.** `escalada`, del ejercicio 5-3-03, que de un factor y una función `f` da
  $x \mapsto \text{factor} \cdot f(x)$; `metros-de-millas`, con dos conversores (una milla mide
  1.609344 km, que como racional exacto es `201168/125`); y `segundo-seguro`, el segundo elemento de
  una lista, o `#f` si no lo tiene, como composición de dos versiones seguras.

<small>Fuentes: FRBA-G2-E6/E7, FRBA-G2-E8..E10, FRBA-M2, FRBA-G3-E6/E7, MK-PAP.</small>
:::

::: predecir 5-5-05 Una línea con componer
El bloque trae `componer`, las secciones, `doble` y una lista, `compras`. Escribir cada expresión
pedida con `componer` y secciones, sin `lambda`.

<small>Fuentes: FRBA-M2, MK-PAP.</small>
:::

[Solución del ejercicio 5-5-05](./soluciones-5-5.md#ejercicio-5-5-05)

::: ejercicio 5-5-06 Tuberías sin recursión
**(1)** El bloque trae `componer`, del ejemplo [5-5-componer](./seccion-5-5.md), `filtrar`, de la
sección 5.4, las secciones de la 5.3, `suma`, del ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md), el empleado de la sección 4.1, un `plantel` de cuatro
empleados y la lista `bajas`, con los apellidos de los que dejaron la empresa. Ninguna de las
funciones pedidas se llama a sí misma, y las de **A** a **D** se escriben, además, **sin nombrar sus
datos**: como tuberías de `componer`, `filtrar`, `map` y secciones, sin ninguna `lambda`.

- **A.** `entre-0-y-99`: la lista sin los números menores que 0 ni los mayores que 99.
  `(entre-0-y-99 '(5 -3 120 99 0 100))` es `(5 99 0)`.
- **B.** `raices-de-no-negativos`: la raíz cuadrada de cada número no negativo de la lista; los
  negativos se dejan afuera.
- **C.** `primer-no-blanco`: el primer carácter de una cadena que no es un blanco
  (`char-whitespace?`). `(primer-no-blanco "  hola")` es `#\h`. Si la cadena es toda blancos, o
  está vacía, da un error.
- **D.** `actual?`: si el apellido del empleado **no** está en `bajas`. Con ella,
  `actuales-con-tarifa-alta`: los empleados actuales cuya tarifa es mayor que 100, en su orden. Con
  el `plantel` del bloque, sus nombres son `("Ana" "Diego")`.
- **E.** `producto-elemento-a-elemento`: recibe dos vectores del mismo largo, como listas de
  números, y da la lista de los productos de sus elementos, uno a uno, con `map`.
  `(producto-elemento-a-elemento '(1 2 3) '(4 5 6))` es `(4 10 18)`.
- **F.** `producto-interno`: la suma de esos productos, con `suma` y la función de **E**.
  `(producto-interno '(1 2 3) '(4 5 6))` es 32.

<small>Fuentes: ML-6.46, ML-6.47, ML-6.48, ML-6.49, ML-6.53, ML-6.55.</small>
:::

[Solución del ejercicio 5-5-06](./soluciones-5-5.md#ejercicio-5-5-06)

::: predecir 5-5-07 Mostrar con una construcción
**(1)** El bloque trae `componer`, `construccion`, `seccion-izquierda`, `seccion-derecha` y `suma`,
de los ejemplos de la sección; `igual-a`, de la sección 5.3; `alguno?` y `todos?`, de la 5.4;
`sin-el-ultimo`, del ejercicio 5-2-12; `cuadrado`, `cubo`, y cinco listas de números: `cortos`,
`notas`, `numeros`, `muestras` y `dias`.

- **A.** Predecir el valor de cada expresión. Si da un error, la respuesta es `error`.
- **B.** Escribir cada expresión pedida con `componer`, `construccion`, las secciones y `map`, sin
  definir funciones nuevas con nombre: una tabla traspuesta, la diferencia entre la nota más alta y
  la más baja, las primeras diferencias de una lista (cada elemento menos el anterior), «mayor que 2
  y menor que 100» y «es 28, 29, 30 o 31».

<small>Fuentes: ML-6.58, ML-6.60, ML-6.61, ML-6.66, ML-6.67.</small>
:::

[Solución del ejercicio 5-5-07](./soluciones-5-5.md#ejercicio-5-5-07)

::: ejercicio 5-5-08 El complemento de un predicado
**(1)** El bloque trae `filtrar` y `todos?`, de los ejemplos [5-4-filtrar](./seccion-5-4.md) y
[5-4-alguno-y-todos](./seccion-5-4.md), `empieza-con`, del ejemplo
[5-3-currificar](./seccion-5-3.md), e `igual-a`, del [5-3-fabricas](./seccion-5-3.md).

- **A.** Escribir `complemento`, que recibe un predicado `p` y devuelve el predicado contrario: el
  que responde `#t` donde `p` responde `#f`, y `#f` donde `p` responde cualquier otro valor.
  `((complemento even?) 3)` es `#t`.
- **B.** Escribir `rechazados`, del ★ 5-4-01 (los elementos de `l` que no cumplen `p`), en una
  línea, con `filtrar` y `complemento`.
- **C.** Escribir `ninguno-empieza-con?`, que recibe un prefijo y una lista de cadenas y responde si
  ninguna empieza con el prefijo, con `todos?`, `complemento` y `empieza-con`.
- **D.** Escribir `sin-apariciones`, la lista `l` sin los elementos iguales a `x` según `equal?`,
  **sin `lambda`**: con `filtrar`, `complemento` e `igual-a`.
  `(sin-apariciones 'te '(te mate te cafe))` es `(mate cafe)`.

<small>Fuentes: PRE-3.3b, TFP-ej-filtrar-guardas.</small>
:::

::: predecir 5-5-08 Predecir complementos
El bloque trae `complemento` (la respuesta de **A**: conviene resolver **A** antes) y `filtrar`.
Predecir el valor de cada expresión. Si da un error, la respuesta es `error`; si es un procedimiento,
`procedimiento`.

<small>Fuentes: PRE-3.3b.</small>
:::

[Solución del ejercicio 5-5-08](./soluciones-5-5.md#ejercicio-5-5-08)

::: ejercicio 5-5-09 Vocales y siglas
**(1)** Las funciones del ejercicio 3-4-08, ahora como tuberías. Las palabras solo tienen letras
minúsculas sin tilde, así que las letras que no son vocales son consonantes. El bloque trae
`componer`, `filtrar`, las secciones, `suma`, la lista `vocales` e `iniciales`, del ejercicio
5-1-31. Ninguna función se llama a sí misma, y las de **A**, **B**, **C** y **E** se escriben **sin
nombrar sus datos**: con `componer`, `filtrar`, `map` y secciones, sin `lambda`.

- **A.** `vocales-de`: la lista de las vocales de una palabra, en su orden.
  `(vocales-de "paradigma")` es `(#\a #\a #\i #\a)`.
- **B.** `cantidad-de-vocales`: cuántas vocales tiene una palabra.
- **C.** `vocales-de-la-lista`: cuántas vocales hay, en total, en las palabras de una lista.
  `(vocales-de-la-lista '("sol" "y" "luna"))` es 3.
- **D.** `predominan-las-consonantes?`: si una palabra tiene más consonantes que vocales. Esta
  puede nombrar la palabra.
- **E.** `sigla`: la cadena de las iniciales de las palabras de una lista, en mayúsculas, con
  `iniciales`. `(sigla '("tren" "de" "las" "sierras"))` es `"TDLS"`.

<small>Fuentes: PF-1..7.</small>
:::

[Solución del ejercicio 5-5-09](./soluciones-5-5.md#ejercicio-5-5-09)

::: predecir 5-5-10 Giros y molinete
**(1)** El bloque trae las dos primitivas de las colchas, `apilada` y `girada-derecha`, y los bloques
`ele` y `diagonal`, del ejemplo [5-5-colchas](./seccion-5-5.md), y dos imágenes chicas: `punta`, de
2 por 2, con un solo cuadradito marcado arriba a la izquierda, y `barra`, de un solo renglón.
Predecir cada imagen que dan las primitivas, solas y anidadas, y describir con una frase qué hace
cada una. Después, escribir las dos expresiones pedidas.

<small>Fuentes: CA-1.8, CA-1.10.</small>
:::

::: ejercicio 5-5-10 Giros y molinete
Con las dos primitivas y `componer`, sin `string-append`, `map` ni `string->list`:

- **A.** `media-vuelta` y `girada-izquierda`, cada una de una imagen: son las del ejemplo
  [5-5-colchas](./seccion-5-5.md), que aquí se escriben sin mirarlo.
- **B.** `lado-a-lado`: la imagen de la izquierda y, a su derecha, la otra, de su mismo alto.
  `(lado-a-lado '("ab" "cd") '("x" "y"))` es `("abx" "cdy")`. Si cuesta ver cómo, conviene probar
  con dos cuadrados de papel con un dibujo.
- **C.** `molinete`: cuatro copias de una imagen cuadrada en un cuadrado del doble de lado. Arriba
  a la izquierda va la imagen; arriba a la derecha, girada a la derecha; abajo a la derecha, media
  vuelta; abajo a la izquierda, girada a la izquierda. `(molinete '("ab" "cd"))` es
  `("abca" "cddb" "bddc" "acba")`. Probar el molinete del molinete de `diagonal`.

<small>Fuentes: CA-1.9, CA-1.10.</small>
:::

[Solución del ejercicio 5-5-10](./soluciones-5-5.md#ejercicio-5-5-10)

## Dificultad (2)

::: ejercicio 5-5-11 Columnas, colchas y damero
**(2)** El molinete del ejercicio 5-5-10 solo da colchas cuadradas de lado 2, 4, 8… veces el del
bloque, y una cama no siempre es cuadrada. El bloque trae `apilada` y `lado-a-lado`, del ejemplo
[5-5-colchas](./seccion-5-5.md), y la imagen `ele`.

- **A.** `columna`: `n` copias de una imagen, una debajo de otra, con `n` desde 1.
- **B.** `colcha`: una colcha de `ancho` por `alto` copias de una imagen, a partir de `columna` y
  `lado-a-lado`. `(colcha '("ab" "cd") 3 2)` es `("ababab" "cdcdcd" "ababab" "cdcdcd")`.
- **C.** `en-negativo`: la imagen con cada `#` cambiado por `.` y cada `.` por `#`.
- **D.** `damero`: una colcha de `ancho` por `alto` piezas que alterna dos imágenes, `imagen` e
  `inversa`, en cada fila y en cada columna, como las casillas de un tablero. Antes de programar
  hay que fijar qué pieza va en qué esquina: aquí, arriba a la izquierda va `imagen`.
  `(damero '("#") '(".") 3 2)` es `("#.#" ".#.")`, y `(damero ele (en-negativo ele) 3 3)` es un
  damero de `ele` y su negativo.
- **E.** `columna-de-cola`, `colcha-de-cola` y `damero-de-cola`: los mismos valores que
  `columna`, `colcha` y `damero`, con procesos iterativos (sección 3.7). Conviene empezar por la
  columna.

<small>Fuentes: CA-2.13, CA-2.14, CA-2.15, CA-3.3.</small>
:::

[Solución del ejercicio 5-5-11](./soluciones-5-5.md#ejercicio-5-5-11)

::: ejercicio 5-5-12 Combinar estrategias del dilema
**(2)** El dilema del prisionero de los ejercicios [5-3-24 y 5-3-25](./practica-5-3.md) y
[5-4-11](./practica-5-4.md): las jugadas son `coopera` y `traiciona`, y la historia de un jugador es
la lista de sus jugadas, la más reciente primero. Una **estrategia** recibe `(mias suyas)` y
devuelve una jugada; una `estrategia-3`, de tres jugadores, recibe `(mias suyas-1 suyas-2)`; una
`estrategia-con-semilla` recibe además una semilla y devuelve el par `(jugada . semilla-nueva)`.
Cuántas rondas se jugaron lo dice el largo de la historia propia. El bloque trae `cooperadora`,
`traidora` y `ojo-por-ojo`, de 5-3-24; `con-semilla` y `ablandada`, de 5-3-25; `componer`, de la
sección, y `seccion-derecha`, de la 5.3. Cada función de A, B y C devuelve una estrategia.

- **A.** `dual`: recibe una estrategia `primera`, un natural `n` y una estrategia `segunda`, y
  devuelve la estrategia que juega como `primera` durante las `n` primeras rondas y como `segunda`
  desde entonces. `((dual cooperadora 2 traidora) '(coopera coopera) '(coopera coopera))` es
  `traiciona`: es la tercera ronda.
- **B.** `ciclica`: recibe una lista no vacía de estrategias y devuelve la que juega la primera
  ronda como la primera de la lista, la segunda ronda como la segunda, y así; al terminar la lista,
  vuelve a empezar. `((ciclica (list cooperadora traidora)) '(coopera) '(coopera))` es `traiciona`.
- **C.** `combinada`: recibe dos estrategias de dos jugadores y un **combinador**, una función de
  dos jugadas que devuelve una jugada, y devuelve la `estrategia-3` que juega la primera estrategia
  contra el primer rival, la segunda contra el segundo, y le pasa las dos jugadas al combinador, que
  decide. Escribir también dos combinadores, `jugada-mas-dura`, que traiciona si alguna de las dos
  jugadas es una traición, y `jugada-mas-blanda`, que traiciona solo si las dos lo son, y con ellos
  `duro-combinado` y `blando-combinado`: el `ojo-por-ojo-duro` y el `ojo-por-ojo-blando` de 5-4-11,
  armados con `combinada` y `ojo-por-ojo`, sin escribir ninguna `lambda`.
- **D.** En 5-3-25, `amable` se puede escribir como `(ablandada (con-semilla estrategia) p)`.
  Escribirla ahora con `componer` y `seccion-derecha`: primero `con-semilla`, después `ablandada`
  con la `p` fija.

<small>Fuentes: MITP-ps4prs-4, P2-7, P2-11, MITP-ps4prs-9.</small>
:::

[Solución del ejercicio 5-5-12](./soluciones-5-5.md#ejercicio-5-5-12)

::: ejercicio 5-5-13 dos-veces y tres-veces
**(2)** El bloque trae `dos-veces`, del ejemplo [5-1-dos-veces](./seccion-5-1.md), y `componer`, del
[5-5-componer](./seccion-5-5.md).

- **A.** Escribir `tres-veces`, que recibe una función `f` de un argumento y devuelve la función que
  aplica `f` tres veces seguidas. `((tres-veces (lambda (x) (* x 2))) 1)` es 8.
- **B.** Escribir `nueve-veces`, que recibe `f` y devuelve la función que la aplica nueve veces,
  **sin `lambda`**: con `tres-veces` y `componer` o `dos-veces`.

<small>Fuentes: CS2500-S23-Lab8-12, CS2500-S23-Lab8-13, MITP-ps2-1.</small>
:::

::: predecir 5-5-13 Funciones que se aplican a sí mismas
El bloque trae `dos-veces`, `tres-veces` (la respuesta de **A**: conviene resolver **A** antes) y
`sucesor`. Predecir el valor de cada expresión. Si da un error, la respuesta es `error`. Conviene
contar cuántas veces se aplica `sucesor` antes de sumar.

<small>Fuentes: 61A-H2.1e, 61A-L2.5, 61A-L2.6.</small>
:::

[Solución del ejercicio 5-5-13](./soluciones-5-5.md#ejercicio-5-5-13)

::: ejercicio 5-5-14 distl y distr con composición
**(2)** `distribuido-a-izquierda` y `distribuido-a-derecha`, del ejercicio 5-2-05, otra vez sin
recursión, y ahora **sin `lambda`**. El bloque trae `componer` y las secciones de la 5.3.

- **A.** Escribir `distribuido-a-izquierda` como `map` de la composición de dos secciones de
  `cons`. `(distribuido-a-izquierda 'x '(a b))` es `((x a) (x b))`.
- **B.** Escribir `distribuido-a-derecha` con `map` y secciones, compuestas si hace falta.
  `(distribuido-a-derecha '(a b) 'x)` es `((a x) (b x))`.

Las pruebas comparan las dos con sus versiones recursivas.

<small>Fuentes: ML-6.50, ML-6.51, ML-6.79.</small>
:::

::: predecir 5-5-14 Secciones de cons y una construcción
El bloque trae `componer`, `construccion` y las secciones.

- Predecir el valor de cada expresión: cada una arma una lista de dos con una sola llamada.
- **C** y **D.** Escribir las listas de `distribuido-a-izquierda` y `distribuido-a-derecha` con
  `map` y una construcción de dos funciones, sin `cons` ni `list`.
:::

[Solución del ejercicio 5-5-14](./soluciones-5-5.md#ejercicio-5-5-14)

::: ejercicio 5-5-15 Suavizar y derivar
**(2)** Las cuatro funciones pedidas reciben una función de números y devuelven otra. El bloque trae
`derivada` y su `dx`, del ejemplo [5-1-derivada](./seccion-5-1.md); `dos-veces`, del ejemplo
[5-1-dos-veces](./seccion-5-1.md); `componer` y `seccion-derecha`, de la sección; `cuadrado` y
`cubo`.

- **A.** `suavizada`, que recibe una función `f` y un paso `h`, y devuelve la función que en `x` vale
  el promedio de `f` en $x - h$, $x$ y $x + h$. `((suavizada abs 1) 0)` es 2/3.
- **B.** `segunda-diferencia`, que recibe `f` y `h`, y devuelve la función que en `x` vale
  $f(x + h) - 2 f(x) + f(x - h)$. `((segunda-diferencia cuadrado 1) 10)` es 2.
- **C.** `segunda-derivada`, la derivada de la derivada de una función, definida con `componer` y
  `derivada`, **sin `lambda`**. `((segunda-derivada cuadrado) 3)` es aproximadamente 2.
- **D.** `doblemente-suavizada`, que recibe `f` y `h`, y devuelve la suavizada de la suavizada de
  `f`, con el mismo paso. Con `dos-veces`. `((doblemente-suavizada abs 1) 0)` es 8/9.

<small>Fuentes: UCO-P3-E11, UCO13-P3-E11, UCO-T4-EJ2.</small>
:::

[Solución del ejercicio 5-5-15](./soluciones-5-5.md#ejercicio-5-5-15)

::: ejercicio 5-5-16 Funciones elevadas
**(2)** En el ejemplo [5-5-a-nivel-de-funciones](./seccion-5-5.md), `cociente-de` y `producto-de`
llevan la división y el producto de los números a las funciones. Este ejercicio hace lo mismo con
otras operaciones, y después con cualquiera. Las cuatro partes devuelven funciones; el bloque trae
`cuadrado` y `sucesor`.

- **A.** `suma-de-funciones`, que recibe una lista de funciones de números y devuelve la función que
  en `x` vale la suma de sus valores en `x`. `((suma-de-funciones (list abs - cuadrado)) -3)` es 15.
- **B.** `promediadas`, que recibe dos funciones de números `f` y `g`, y devuelve la función que en
  `x` vale el promedio de `f(x)` y `g(x)`. `((promediadas cuadrado sucesor) 3)` es 13/2.
- **C.** `elevada`, que recibe una operación de dos argumentos `op` y devuelve la función que recibe
  dos funciones `f` y `g`, y da la función que en `x` vale `(op (f x) (g x))`. Se dice que `op`
  queda **elevada** al nivel de las funciones. `(((elevada max) cuadrado sucesor) 3)` es 9.
- **D.** `cociente-de` y `producto-de`, las del ejemplo, definidas con `elevada` y **sin `lambda`**.
  `((cociente-de cuadrado sucesor) 3)` es 9/4.

<small>Fuentes: CA-7.40, CA-5.23, ML-6.81.</small>
:::

[Solución del ejercicio 5-5-16](./soluciones-5-5.md#ejercicio-5-5-16)

::: ejercicio 5-5-17 Producto directo
**(2)** La construcción aplica dos funciones al **mismo** argumento. El **producto directo** de `f` y
`g` recibe dos datos, juntos en un par, y aplica `f` al primero y `g` al segundo. Como la
construcción del curso da listas, aquí un par es una lista de dos elementos:
`((producto-directo f g) (list x y))` es `(list (f x) (g y))`. El bloque trae `componer` y
`construccion`, de los ejemplos de la sección.

- **A.** `producto-directo`, escrito con `construccion`, `componer`, `car` y `cadr`, **sin `lambda`**.
  `((producto-directo abs -) '(-3 4))` es `(3 -4)`.
- **B.** `par-diagonal`, que recibe un valor `x` y da la lista `(x x)`. `(par-diagonal 5)` es
  `(5 5)`.
- **C.** `construccion-de-dos`, la construcción de dos funciones, escrita al revés que en A: con
  `producto-directo` y `par-diagonal`, **sin `lambda`**. `((construccion-de-dos abs -) -3)` es
  `(3 3)`.

<small>Fuentes: ML-6.68, ML-6.69, ML-6.70, ML-6.71.</small>
:::

[Solución del ejercicio 5-5-17](./soluciones-5-5.md#ejercicio-5-5-17)

::: ejercicio 5-5-18 Definiciones a nivel de funciones
**(2)** El bloque trae el empleado de la sección 4.1, `(empleado nombre apellido tarifa horas)`, con
su constructor `crea-empleado` y sus selectores; `horas-pagas` y `sueldo-con-extras`, del ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md) (las primeras 160 horas del mes a la tarifa, las demás
a una vez y media); `componer`, `construccion`, las dos secciones y `producto-de`, de la sección;
`filtrar`, de la 5.4; `mayor-que`, de la 5.3; `suma-de-funciones`, del ejercicio 5-5-16; y una
`plantilla` de seis empleados.

- **A.** `con-tarifa`, que recibe un empleado y una tarifa, y da un empleado igual pero con esa
  tarifa; `aumentado`, el empleado con la tarifa aumentada un 10 %; y `aumentados`, la lista de
  empleados, cada uno aumentado. Solo con la barrera de la sección 4.1: ni `car` ni `cdr` sobre un
  empleado. `(aumentado ana)` es `(empleado "Ana" "Paz" 2750 160)`.
- **B.** `conjuncion-de`, que recibe dos predicados y devuelve el que pregunta si se cumplen los
  dos; y `tarifa-alta-con-extras`, que de una lista de empleados da los que cobran más de 2000 por
  hora **y** trabajaron más de 160 horas, con un solo `filtrar` y `conjuncion-de`, **sin `lambda`**.
  `((conjuncion-de even? (mayor-que 10)) 12)` es `#t`.
- **C.** `sueldo-por-construccion`, el sueldo con extras **sin nombrar al empleado**: `apply *`
  después de una construcción de la tarifa y de las horas pagas.
- **D.** `sueldo-multinivel`, el mismo sueldo con `producto-de` y `suma-de-funciones`, **sin
  `horas-pagas` y sin `lambda`**: la tarifa por la suma de dos funciones del empleado, sus horas
  hasta 160 y 3/2 de las que pasan de 160.

Las pruebas comparan C y D con `sueldo-con-extras` en toda la plantilla.

<small>Fuentes: ML-6.75, ML-6.76, ML-6.77, ML-6.78, ML-6.80.</small>
:::

[Solución del ejercicio 5-5-18](./soluciones-5-5.md#ejercicio-5-5-18)

::: ejercicio 5-5-19 assoc y la distancia como composiciones
**(2)** Dos funciones conocidas, rearmadas con funciones de orden superior. El bloque trae
`componer`, `filtrar`, `seccion-izquierda`, `igual-a`, de la sección 5.3, `cuadrado` y `suma`.
Ninguna de las funciones pedidas se llama a sí misma, y ninguna tiene `lambda`.

- **A.** `pares-con-clave`: los pares de una tabla (una lista de asociación, sección 3.9) cuya
  clave es igual a una dada, en su orden, con `filtrar` y una composición.
  `(pares-con-clave 'b '((a . 1) (b . 2) (b . 3)))` es `((b . 2) (b . 3))`.
- **B.** `valor-de`, la de la sección 3.9, con `pares-con-clave`: el valor del primer par con esa
  clave, o `por-omision` si no hay ninguno. `(valor-de 'b '((a . 1) (b . 2) (b . 3)) 0)` es 2.
- **C.** Un punto de n coordenadas es una lista de n números. `pares`: de dos puntos con la misma
  cantidad de coordenadas, la lista de las listas de dos con la coordenada de cada uno.
  `(pares '(1 2 3) '(4 5 6))` es `((1 4) (2 5) (3 6))`.
- **D.** `diferencia-al-cuadrado`: de una lista de dos números `(a b)`, el cuadrado de a − b, sin
  nombrar la lista. `(diferencia-al-cuadrado '(2 7))` es 25.
- **E.** `distancia`: la distancia euclídea entre dos puntos. MacLennan la define como una
  composición, «raíz después de suma después de `map` de la diferencia al cuadrado después de
  pares». Escribirla aplicando a `(pares p q)` la composición de `sqrt`, `suma` y el `map` de **D**.
  `(distancia '(0 0) '(1 1))` es `1.4142135623730951`.

Las pruebas comparan `valor-de` con la de la sección 3.9 y `distancia`, en el plano, con la del
ejercicio 1-5-03.

<small>Fuentes: ML-6.52, ML-6.54, WFM-ej-composicion-ecuacional.</small>
:::

[Solución del ejercicio 5-5-19](./soluciones-5-5.md#ejercicio-5-5-19)

::: predecir 5-5-20 Elegir la definición correcta
**(2)** El bloque trae cuatro herramientas: `componer`, del ejemplo [5-5-componer](./seccion-5-5.md);
`seccion-izquierda`, del [5-3-secciones](./seccion-5-3.md), que fija el primer argumento de una
función de dos (en el curso de Berkeley se llama «especializar»); `voltear`, del ejercicio 5-3-04,
que cambia el orden de los dos argumentos; y `filtrar`, del ejemplo [5-4-filtrar](./seccion-5-4.md).

- **A.** Para cada una de tres funciones, el bloque propone cuatro expresiones. Clasificar cada
  expresión: `correcta` si da la función pedida, `error` si da un error al evaluarla o al aplicarla
  a un dato de la función pedida, y `otra función` si da una función, pero otra.
- **B.** Comprobar: predecir el valor de algunas de esas expresiones aplicadas a un dato.

<small>Fuentes: 61A-F3.P4.</small>
:::

[Solución del ejercicio 5-5-20](./soluciones-5-5.md#ejercicio-5-5-20)

::: ejercicio 5-5-21 Las combinaciones de car y cdr con componer
**(2)** R5RS trae las combinaciones de `car` y `cdr` de hasta cuatro niveles: `caar`, `cadr`, …,
`cddddr`. El nombre dice cuáles se aplican: las letras entre la `c` y la `r`, cada `a` un `car` y
cada `d` un `cdr`, y la de más a la derecha se aplica primero. `(caddr l)` es
`(car (cdr (cdr l)))`. El bloque trae `componer`, del ejemplo [5-5-componer](./seccion-5-5.md).

- **A.** Con `componer`, `car` y `cdr`, y sin nombrar la lista, escribir las cuatro combinaciones de
  dos niveles (`caar`, `cadr`, `cdar`, `cddr`), cuatro de tres (`caddr`, `cdddr`, `caadr`,
  `cddar`) y dos de cuatro (`cadddr`, `cddddr`). Cada una se llama como la de R5RS con
  `-compuesta` al final, `cadr-compuesta`, para no tapar la primitiva, y puede usar las anteriores.
- **B.** Escribir `selector-de`, que recibe el nombre de una de estas combinaciones como símbolo, con
  cualquier cantidad de letras `a` y `d`, y devuelve la función que le corresponde.
  `((selector-de 'caddr) '(a b c d))` es `c`, y `((selector-de 'cadadadr) '(0 (1 (2 (3)))))` es
  `(3)`. `symbol->string` da el nombre como cadena, y `string->list`, sus caracteres.

<small>Fuentes: TSPL-2.6.3, 61A-H4.X1.</small>
:::

[Solución del ejercicio 5-5-21](./soluciones-5-5.md#ejercicio-5-5-21)

::: ejercicio 5-5-22 Las funciones que dan m
**(2)** De una lista de funciones, se quieren las que, aplicadas a un valor `n` y seguidas de otra
función `f`, dan un resultado dado `m`. El bloque trae `componer`, `filtrar`, `igual-a`, de la
sección 5.3, y tres funciones de números: `sucesor`, `cuadrado` y `doble`.

- **A.** Escribir `aplicacion-a`, que recibe un valor `n` y devuelve la función que recibe una
  función `g` y da `g` aplicada a `n`. `((aplicacion-a 3) sucesor)` es 4, y
  `(map (aplicacion-a 4) (list sucesor cuadrado))` es `(5 16)`.
- **B.** Escribir `funciones-que-dan`, que recibe `f`, una lista de funciones `gs`, `n` y `m`, y da
  las funciones `g` de `gs` para las que f(g(n)) es igual a `m`, en su orden. Sin `lambda` ni
  recursión: con `filtrar`, `componer`, `igual-a` y `aplicacion-a`. Como el resultado es una lista
  de funciones, que no se puede leer, el ejemplo la aplica a 10:
  `(map (aplicacion-a 10) (funciones-que-dan abs (list sucesor cuadrado doble abs -) -3 3))` es
  `(10 -10)`: las que dan 3 en −3, después de `abs`, son `abs` y `-`.

<small>Fuentes: FRBA08-G4-1.5.</small>
:::

[Solución del ejercicio 5-5-22](./soluciones-5-5.md#ejercicio-5-5-22)

::: ejercicio 5-5-23 Consultas sobre productos
**(2)** Un supermercado guarda sus productos como registros de la sección 4.1:
`(crea-producto nombre marca precio peso)`, con el precio en pesos y el peso en gramos, y los
selectores `producto-nombre`, `producto-marca`, `producto-precio` y `producto-peso`. El bloque trae
el registro, una `gondola` de cinco productos, la lista `marcas-conocidas`, y `componer`,
`construccion`, `filtrar` y las secciones.

- **A.** Escribir `consulta`, que recibe un predicado `p` y una función `f`, y devuelve la función
  que, aplicada a una lista, da `f` de cada elemento que cumple `p`, en su orden: un `map` después
  de un `filtrar`. `((consulta even? (lambda (x) (* 10 x))) '(1 2 3 4))` es `(20 40)`.
- Con `consulta`, y sin nombrar la lista de productos:
  - **B.** `nombres-de-accesibles`: los nombres de los productos de precio menor que 2000.
    `(nombres-de-accesibles gondola)` es `("galletitas" "fideos" "sal")`.
  - **C.** `precios-de-marcas-conocidas`: de cada producto cuya marca está en `marcas-conocidas`,
    la lista `(nombre precio)`.
  - **D.** `marcas-de-livianos`: las marcas de los productos de menos de 500 gramos.

<small>Fuentes: FRBA08-G4-1.6.</small>
:::

[Solución del ejercicio 5-5-23](./soluciones-5-5.md#ejercicio-5-5-23)

::: ejercicio 5-5-24 Números dibujados
**(2)** El bloque trae `lado-a-lado`, del ejemplo [5-5-colchas](./seccion-5-5.md), y el dibujo de
cada cifra, de 3 de ancho por 5 de alto: `dibujo-cero`, `dibujo-uno`, …, `dibujo-nueve`.

- **A.** `imagen-de-cifra`: el dibujo de una cifra `d`, de 0 a 9, con un `cond` de diez casos.
- **B.** `imagen-de-numero`: el dibujo de un natural `n`, cifra por cifra. `quotient` y
  `remainder` por 10 separan la última cifra de las demás.
- **C.** `imagen-espaciada`: como `imagen-de-numero`, con una columna de puntos entre cada cifra y
  la siguiente, para que el número se lea. `(imagen-espaciada 42)` es
  `("#.#.###" "#.#...#" "###.###" "..#.#.." "..#.###")`.

<small>Fuentes: CA-2.23.</small>
:::

[Solución del ejercicio 5-5-24](./soluciones-5-5.md#ejercicio-5-5-24)

::: ejercicio 5-5-25 Curvas como listas de puntos
**(2)** Un punto es un par `(x . y)`. Una **curva** es una función que lleva cada número `t` de 0 a
1 a un punto: `(curva 0)` es donde empieza y `(curva 1)`, donde termina. El bloque trae dos curvas,
`parabola`, de `(0 . 0)` a `(1 . 1)` por $y = x^2$, y `recta`, entre los mismos puntos en línea
recta; `intervalo`, de la sección 3.6; `distancia`, del ejercicio 1-5-03; y `filtrar`, de la
sección 5.4. No se dibuja nada: los resultados son números y listas de puntos.

- **A.** `muestras`: los `n + 1` puntos de una curva en $t = 0, \frac{1}{n}, \frac{2}{n}, \dots, 1$.
  `(muestras parabola 2)` es `((0 . 0) (1/2 . 1/4) (1 . 1))`.
- **B.** `largo-aproximado`: el largo de una curva medido con `n` tramos rectos, la suma de las
  distancias entre cada muestra y la siguiente.
- **C.** Interpolar es tomar el valor que está, en una proporción `t`, entre `a` y `b`:
  $(1 - t) \cdot a + t \cdot b$. Se interpolan números, puntos y curvas, y solo cambia cómo se suma
  y cómo se multiplica por un número. Escribir `interpolador`, que recibe esas dos operaciones y
  devuelve la función de `a`, `b` y `t`. Con él, `entre-numeros`, `entre-puntos` y
  `entre-curvas`; antes, `suma-de-puntos`, `punto-escalado`, `suma-de-curvas` y `curva-escalada`
  (las dos últimas, punto a punto: devuelven curvas).
- **D.** `cambio-de-escala`: la función que lleva el intervalo de `a` a `b` al de `c` a `d`, en
  proporción. `((cambio-de-escala 0 100 32 212) 100)` es 212: de Celsius a Fahrenheit. Y `grafico`:
  la curva que recorre los puntos `(x . (f x))` con `x` de `a` hasta `b`.
- **E.** `visibles`: los puntos de una lista que caen en el rectángulo de las dos esquinas dadas,
  bordes incluidos; y `marcas-del-eje`: `desde`, `desde + paso`, `desde + 2·paso`… sin pasar de
  `hasta`.

<small>Fuentes: C211-24-Lec24, C211-24-lab8, C211-24-ps9.</small>
:::

[Solución del ejercicio 5-5-25](./soluciones-5-5.md#ejercicio-5-5-25)

::: ejercicio 5-5-26 Aplicar en una posición y por pares consecutivos
**(2)** Cinco funciones de la cátedra sobre posiciones de una lista, que se cuentan desde 1. Los
nombres de la cátedra (`Aplica`, `aplica-all`, `mapeoPares`, `aplicaMapeos`) son órdenes; aquí se
nombran por el valor. El bloque trae `intervalo`, de la sección 3.6.

- **A.** `aplicada-en`: la lista `l` con `f` aplicada solo al elemento de la posición `n` (la
  `Aplica` de la cátedra). Si `l` tiene menos de `n` elementos, queda igual.
  `(aplicada-en - '(7 -3 5) 2)` es `(7 3 5)`.
- **B.** `transformacion-en`: recibe `n` y `f`, y devuelve la función que, dada una lista, da esa
  lista con `f` aplicada en la posición `n`. `((transformacion-en 3 -) '(7 -3 5))` es `(7 -3 -5)`.
- **C.** `aplicadas-en-cada-posicion`: la lista de las listas que salen de aplicar `f` en la
  posición 1, en la 2, y así hasta la última (la `aplica-all` de la cátedra), **sin recursión**:
  con `map` y `transformacion-en`. `(aplicadas-en-cada-posicion - '(7 -3 5))` es
  `((-7 -3 5) (7 3 5) (7 -3 -5))`.
- **D.** `mapeo-de-consecutivos`: `f`, de dos argumentos, aplicada a cada par de elementos vecinos,
  el primero con el segundo, el segundo con el tercero, y así (el `mapeoPares` de un parcial de la
  cátedra). Con $k$ elementos da $k - 1$ resultados. `(mapeo-de-consecutivos - '(10 4 1 0))` es
  `(6 3 1)`.
- **E.** El `aplicaMapeos` del mismo parcial encadena una lista de funciones sobre una lista: es
  el `mapeo-encadenado` del ★ [5-5-01](./seccion-5-5.md). Aquí se piden sus pasos:
  `mapeos-sucesivos` da la lista con la primera función aplicada a cada elemento, después la
  segunda aplicada a cada elemento de esa, y así, una lista por función.
  `(mapeos-sucesivos (list abs -) '(7 -3))` es `((7 3) (-7 -3))`.

<small>Fuentes: FRSF-rkt03-B4, FRSF-parcial-2C2018-ej3.</small>
:::

[Solución del ejercicio 5-5-26](./soluciones-5-5.md#ejercicio-5-5-26)

::: ejercicio 5-5-27 Imágenes por paso de mensajes
**(2)** Las colchas de texto son una representación de las imágenes; *Concrete Abstractions*
propone otra, en la que una imagen sabe **dibujarse** en cualquier medio: una pantalla, un archivo
o, aquí, una lista. Un punto es un par `(x . y)`, con `crea-punto`, `punto-x` y `punto-y`.

- Una **imagen** es un procedimiento que recibe un mensaje. Con `'ancho` y `'alto` responde su
  tamaño; con `'dibujo`, una función que recibe un medio y devuelve la lista de las figuras que la
  imagen dibuja en él. Las preguntas se hacen con `ancho`, `alto` y `dibujo-en`.
- Un **medio** también recibe un mensaje: con `'segmento`, la función de dos puntos que da la
  figura de un segmento; con `'triangulo`, la de tres puntos que da la de un triángulo lleno. Se le
  piden con `segmento-en` y `triangulo-en`. `medio-lista` anota cada figura como una lista, y
  `(medio-transformado transformacion base)` es un medio que mueve cada punto con la transformación
  antes de pasarle la figura a `base`.
- Con cualquier otro mensaje, imágenes y medios responden `#f`.

Las imágenes básicas miden `lado-basico` (100) de lado, y sus puntos se dan con coordenadas de −1
a 1, que `punto-en-la-imagen` lleva al rango de 0 a 100. El bloque trae todo eso y tres imágenes:
`linea`, `superpuesta` (dos imágenes del mismo tamaño, una sobre otra; `#f` si los tamaños no
coinciden) y `girada-derecha`, que dibuja la imagen original en un medio transformado.

- **A.** `triangulo-lleno`: la imagen de un triángulo lleno de tres puntos, del mismo tamaño que
  `linea`. Si alguna coordenada se sale del rango de −1 a 1, `#f`.
- **B.** `reflejada`: la imagen vista en un espejo vertical, del mismo tamaño: lo que estaba a la
  izquierda queda a la derecha.
- **C.** `a-escala`: la imagen agrandada o achicada por un factor. `(a-escala 1/2 imagen)` mide la
  mitad de ancho y de alto, y su dibujo también se achica.

`(dibujo-en (triangulo-lleno (crea-punto 0 1) (crea-punto 0 -1) (crea-punto 1 -1)) medio-lista)` es
`((triangulo (50 . 100) (50 . 0) (100 . 0)))`. El ejercicio 5-5-28 sigue con esta representación.

<small>Fuentes: CA-ej-imagenes-y-medios, CA-9.14, CA-9.15, CA-9.16.</small>
:::

[Solución del ejercicio 5-5-27](./soluciones-5-5.md#ejercicio-5-5-27)

::: predecir 5-5-32 Tipos de combinadores
**(2)** Los combinadores $I$, $K$ y $S$ del cálculo lambda, escritos como funciones de Scheme
currificadas, que reciben un argumento por vez:

```scheme sin-ejecutar
(define (i x) x)
(define (k x) (lambda (y) x))
(define (s x) (lambda (y) (lambda (z) ((x z) (y z)))))
```

El bloque los trae, con `sucesor` y `cuadrado`. Los tipos se escriben con la notación de las firmas
(sección 2.4), y el de una función currificada, `a -> (b -> c)`.

- Predecir el valor de cada aplicación.
- Escribir el tipo más general de cada término como una lista citada, como en el ejercicio
  [5-1-17](./practica-5-1.md): el tipo de `k` es `'(a -> (b -> a))`. Las variables de tipo se llaman
  `a`, `b`, `c`… en el orden en que aparecen por primera vez.
- Decidir si a cada término se le puede dar el tipo dado: lo tiene si el tipo sale del más general
  cambiando sus variables por tipos, la misma variable siempre por el mismo tipo.

<small>Fuentes: BB-ej-5.1, BB-ej-5.3, PLLC-13.1.</small>
:::

::: ejercicio 5-5-32 Tipos de combinadores
Al revés: dado el tipo, escribir una función que lo tenga.

- **A.** `tuberia`, de tipo `(a -> b) -> ((b -> c) -> (a -> c))`: recibe `f`, después `g`, y da la
  función que aplica primero `f` y después `g`. `(((tuberia sucesor) cuadrado) 3)` es 16.
- **B.** `recuperada`, de tipo `(((a -> b) -> b) -> b) -> (a -> b)`. El tipo alcanza para
  escribirla: recibe `h` y da una función de `x` que tiene que devolver un `b`, y lo único que da un
  `b` es `h`. `((recuperada (lambda (q) (+ 1 (q cuadrado)))) 5)` es 26.

<small>Fuentes: BB-ej-5.4.</small>
:::

[Solución del ejercicio 5-5-32](./soluciones-5-5.md#ejercicio-5-5-32)

## Dificultad (3)

::: ejercicio 5-5-28 Apilar y resumir imágenes
**(3)** Sigue al ejercicio 5-5-27, con su misma representación: el bloque trae las imágenes y los
medios de ese ejercicio, con `triangulo-lleno`, y `curva-c`, la curva C de *Concrete
Abstractions*: un segmento en el nivel 0, y en cada nivel, dos curvas C del nivel anterior
superpuestas.

- **A.** `apilada`: la imagen `arriba` sobre la imagen `abajo`, de alto la suma de los dos; `#f`
  si sus anchos son distintos. La de arriba se dibuja en un medio que sube cada punto el alto de
  la de abajo. En la lista de figuras van primero las de arriba.
- **B.** Con `apilada` y `girada-derecha`, rearmar lo del ejercicio 5-5-10: `media-vuelta`,
  `girada-izquierda`, `lado-a-lado` (`#f` si los altos son distintos) y `molinete`, con la misma
  disposición: arriba a la izquierda la imagen, arriba a la derecha girada a la derecha, abajo a
  la derecha media vuelta y abajo a la izquierda girada a la izquierda.
- **C.** `medio-resumen`: un medio que no dibuja, sino que da el símbolo `l` por cada segmento y
  `t` por cada triángulo. Y `resumen`: la lista de esos símbolos para una imagen.
  `(resumen (curva-c 0 -1/2 0 1/2 3))` es `(l l l l l l l l)`.

<small>Fuentes: CA-9.17, CA-9.18.</small>
:::

[Solución del ejercicio 5-5-28](./soluciones-5-5.md#ejercicio-5-5-28)

::: ejercicio 5-5-29 Componer tablas y funciones
**(3)** Una función finita es una tabla de la sección 3.9, una lista de pares `(clave . valor)`; una
función de Scheme es un procedimiento. En el ejercicio [3-9-29](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/practica-3-9.md),
`compuesta` compone dos tablas, y `componer`, en esta sección, dos procedimientos. Aquí se compone
cualquier combinación de las dos cosas. `procedure?` las distingue: una tabla, aunque sea la vacía,
no es un procedimiento. El bloque trae `compuesta`, de 3-9-29; `componer` y `construccion`, de esta
sección; `seccion-izquierda`, de la 5.3; `producto-de`, del ejemplo
[5-5-a-nivel-de-funciones](./seccion-5-5.md), y las tablas `legajos`, `tarifas` y `semana` de D.

- **A.** `tabla-transformada`: la tabla con `f` aplicada a cada valor; las claves quedan.
  `(tabla-transformada - '((a . 1) (b . 2)))` es `((a . -1) (b . -2))`.
- **B.** `funcion-de-tabla`: el procedimiento que a cada clave de la tabla le da su valor, y que da
  error con una clave que no está.
- **C.** `composicion`: «`f` después de `g`», donde cada una puede ser una tabla o un procedimiento.
  - Si las dos son procedimientos, un procedimiento, como `componer`.
  - Si las dos son tablas, la tabla compuesta: una clave de `g` cuyo valor no es clave de `f` queda
    afuera.
  - Si `g` es una tabla y `f` un procedimiento, una tabla.
  - Si `f` es una tabla y `g` un procedimiento, un procedimiento: no se sabe a qué argumentos se
    va a aplicar `g`, y no hay una tabla que armar.

  `(composicion '((1 . uno) (2 . dos)) '((x . 2) (y . 3)))` es `((x . dos))`, y
  `((composicion '((1 . uno) (2 . dos)) length) '(p q))` es `dos`.
- **D.** Una liquidación de sueldos. La tabla `legajos` da el nombre de cada número de legajo;
  `tarifas`, lo que gana cada uno por hora, y una semana es una lista de pares `(legajo . horas)`.
  Sin escribir ninguna `lambda`, con `composicion`, `construccion`, `producto-de` y
  `seccion-izquierda`, definir `tarifa-por-legajo`, la tabla que da la tarifa de cada legajo;
  `pago`, que recibe un par `(legajo . horas)` y da lo que se le paga, y `liquidacion`, que recibe
  una semana y da una lista `(nombre pago)` por cada par. `(liquidacion semana)` es
  `((ana 15000) (bruno 14400))`.

<small>Fuentes: ML-6.57.</small>
:::

[Solución del ejercicio 5-5-29](./soluciones-5-5.md#ejercicio-5-5-29)

::: ejercicio 5-5-30 Un truco de cartas generalizado
**(3)** Un truco de cartas con la baraja española de 48 cartas. Una carta es un par
`(numero . palo)`; un montón, una lista de cartas, con la de arriba primero. **Repartir** en `n`
montones es dar las cartas de a una: la primera al montón 1, la segunda al 2, y así, volviendo al
primero después del `n`-ésimo; las que se dan primero quedan arriba. El mago reparte la baraja, un
espectador elige en qué orden se juntan los montones, piensa una carta y dice en qué montón está;
eso se repite tres veces, y el mago la adivina. El bloque trae `intervalo` y `primeros`, los
selectores `primero` a `cuarto`, la `baraja` y `adivinada`, la cuenta del mago, que recibe la baraja
juntada al final y los tres pares que dijo el espectador. Donde se pueda, con funciones de orden
superior en lugar de recursión.

- **A.** `colocadas`: recibe una lista de montones y, después, cero o más cartas sueltas, tantas
  como montones, y pone cada carta encima del montón de su posición. Sin cartas, los montones quedan
  igual. Es la `coloca` de la fuente, con una lista de parámetros con punto (sección 1.5).
  `(colocadas '((a) (b c)) 'x 'y)` es `((x a) (y b c))`. Con ella, `repartida`: las cartas
  repartidas en `n` montones (`n` divide la cantidad de cartas), con la estructura recursiva de la
  `reparte-cuatro` de la fuente: las `n` primeras cartas, colocadas sobre el reparto del resto.
  `(repartida 2 '(a b c d))` es `((a c) (b d))`.
- **B.** `elegidas`: recibe una lista y, después, cero o más selectores, y da la lista de lo que
  elige cada uno, en ese orden (la `escoge-en-orden` de la fuente).
  `(elegidas '(a b c d) tercero primero)` es `(c a)`. Con ella, `montones-ordenados`: recibe una
  baraja y uno o más selectores, la reparte en tantos montones como selectores, y da los montones
  en el orden de los selectores.
  `(montones-ordenados '(a b c d e f) segundo primero tercero)` es `((b e) (a d) (c f))`.
- **C.** `juntada`: los montones juntos en una sola baraja, el primero arriba.
- **D.** `par-del-monton`: recibe una carta y una lista de montones, y da el par `(k . n)`: la carta
  está en el montón `k`, contando desde 1, de `n` montones. Es lo que el espectador le dice al mago.

Con todo eso, jugar el truco: repartir `baraja` en cuatro montones, después en tres y después en
cuatro, juntando cada vez en un orden cualquiera, y comprobar que `adivinada` acierta. ¿Funciona
también con dos, cuatro y seis montones? ¿Y con dos, tres y cuatro?

<small>Fuentes: UA-P05-E6.</small>
:::

[Solución del ejercicio 5-5-30](./soluciones-5-5.md#ejercicio-5-5-30)

::: ejercicio 5-5-31 El selector de una posición
**(3)** Una estructura es una lista con listas adentro, a cualquier profundidad, como las
S-expresiones de la sección 4.5. El bloque trae `componer`, de esta sección.

- **A.** `selector-del-valor`: recibe un valor y una estructura que lo tiene una sola vez, y devuelve el
  **selector** de esa posición: la composición de `car` y `cdr` que, aplicada a la estructura, da el
  valor, y que sirve igual con cualquier otra estructura de la misma forma. Si el valor no está, da
  `#f`. Se compara con `equal?`.
  `((selector-del-valor 5 '(1 2 (3 4 5) 6 7)) '(a b (c d e) f g))` es `e`.
- **B.** `arbol-de-caminos`: recibe un natural `n` y una cadena `camino`, y da el árbol de pares de
  profundidad `n` cuyas hojas son cadenas: a la hoja a la que se llega aplicando, en ese orden,
  `car` o `cdr`, le toca `camino` seguido de una letra por cada paso, `a` por `car` y `d` por `cdr`.
  `(arbol-de-caminos 1 "")` es `("a" . "d")`.
- **C.** Al revés que A: `nombre-de-cxr` recibe una función hecha de entre 1 y 8 `car` y `cdr`
  compuestos, y da su nombre como símbolo, como los de R5RS: `cadr` es `car` después de `cdr`.
  Una función no se puede mirar por dentro, pero se puede aplicar: se la aplica a
  `(arbol-de-caminos 8 "")` y se lee el resultado. Si es una hoja, la hoja dice el camino; si es un
  subárbol, su hoja de más a la izquierda empieza con el camino, y la cantidad de `car` que hay que
  dar para llegar a ella dice cuántas letras sobran. `(nombre-de-cxr (lambda (x) (caar (cddr x))))`
  es `caaddr`.

<small>Fuentes: 61A-F2.P10, 61A-H9.X2.</small>
:::

[Solución del ejercicio 5-5-31](./soluciones-5-5.md#ejercicio-5-5-31)
