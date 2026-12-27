# Práctica de la sección 5.2

Ejercicios de la sección «[5.2 Abstracción funcional](./seccion-5-2.md)» del
[capítulo 5](./index.md). El marcado con ★, «arbol-mapeo para árboles n-arios», está en el texto de
la sección. Los de esta página están ordenados por dificultad, y son más de los que caben en la
semana: si hay una hora, el recorrido sugerido es **5-2-06**, **5-2-02** y **5-2-16**. El resto es práctica optativa, con
solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-5-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `map` es el de R5RS, de la sección 1.8, y `sumatoria`,
`copias-juntadas`, `insertado-segun`, `combinaciones` y `mapeo-aplanado` son los de los ejemplos de
la sección. Los ejercicios que los usan los dan ya escritos en el bloque.

## Dificultad (1)

::: ejercicio 5-2-02 Sumatorias con sumatoria
**(1)** El bloque trae `sumatoria` y `suma-de-valores`, del ejemplo
[5-2-sumatoria](./seccion-5-2.md), y `factorial`, de la sección 1.8. Salvo en **E** y **F**, ninguna
función nueva se llama a sí misma: la recursión la pone `sumatoria`.

- **A.** Escribir con `sumatoria` o con `suma-de-valores` tres sumas del ejercicio 1-8-10, que allí
  tenían su propia recursión: `suma-de-potencias`, que recibe `p` y `k` y suma
  $1^p + 2^p + \dots + k^p$; `suma-telescopica`, la suma de $\frac{1}{i(i + 1)}$ para $i$ de 1 a
  $k$; y `armonica-alternada`, $1 - \frac{1}{2} + \frac{1}{3} - \dots \pm \frac{1}{k}$. Con $k = 0$,
  las tres valen 0.
- **B.** Escribir `suma-de-pares`, la suma de los enteros pares entre `a` y `b`, los dos incluidos:
  `(suma-de-pares 1 10)` es 30. Si no hay ninguno, vale 0.
- **C.** Definir dos valores con `suma-de-valores`: `suma-de-cuadrados-de-5-a-10`, la suma de los
  cuadrados de los enteros de 5 a 10, y `suma-de-raices-de-10-a-100`, la de sus raíces cuadradas,
  de 10 a 100.
- **D.** Escribir `e-por-la-serie`, que recibe `n` y devuelve
  $\frac{1}{0!} + \frac{1}{1!} + \frac{1}{2!} + \dots + \frac{1}{n!}$, una suma que se acerca al
  número $e$ a medida que `n` crece. Con exactos, el resultado es un racional:
  `(e-por-la-serie 4)` es `65/24`.
- **E.** Escribir `sumatoria-iterativa`, que recibe lo mismo que `sumatoria` y da la misma suma, con
  un proceso iterativo: un acumulador con la suma de los términos ya recorridos, como en la sección
  3.7.
- **F.** `suma` (la suma de una lista de números) y `pegadas` (la concatenación de una lista de
  cadenas), de la sección 3.4, tienen la misma forma. Escribir `elementos-combinados`, que recibe
  una operación `op`, un valor `inicial` y una lista, y devuelve
  `(op x1 (op x2 … (op xn inicial)))`: los elementos combinados de derecha a izquierda, empezando
  por `inicial`. Después, `suma` y `pegadas` en una línea cada una, como casos particulares.

<small>Fuentes: CHI-EJ-1.11, CHI-EJ-1.12, CHI-EJ-1.13, L6-ej8, CA-5.6, UCO13-P3-E6, UCO-P3-E10,
UA06-C5-E1.</small>
:::

[Solución del ejercicio 5-2-02](./soluciones-5-2.md#ejercicio-5-2-02)

::: ejercicio 5-2-03 Las cifras que cumplen un predicado
**(1)** El ejercicio 1-8-46 contó cuántas veces aparece una cifra en un número y cuántas cifras
impares tiene, con dos recursiones casi iguales:

```scheme sin-ejecutar
(define (cuantas-veces-la-cifra c n)
  (if (< n 10)
      (if (= n c) 1 0)
      (+ (if (= (remainder n 10) c) 1 0)
         (cuantas-veces-la-cifra c (quotient n 10)))))

(define (cuantas-impares n)
  (if (< n 10)
      (if (odd? n) 1 0)
      (+ (if (odd? (remainder n 10)) 1 0)
         (cuantas-impares (quotient n 10)))))
```

Como en esos ejercicios, el 0 tiene una cifra, que es 0; además, un negativo tiene las cifras de su
opuesto.

- **A.** Escribir `cantidad-de-cifras-que`, que recibe un predicado `p` y un entero `n` y devuelve
  cuántas cifras de `n` cumplen `p`: `(cantidad-de-cifras-que odd? 12345)` es 3.
- **B.** Reescribir con `cantidad-de-cifras-que`, en una línea cada una, `cuantas-veces-la-cifra` y
  `cuantas-impares`, y también `cantidad-de-cifras`, del ejercicio 1-8-06, que cuenta todas las
  cifras.
- **C.** Escribir `cantidad-de-cifras-que-iterativa`, la misma cuenta con un proceso iterativo.

<small>Fuentes: CA-ej-cifras-que-cumplen, CA-5.4, CA-5.5.</small>
:::

[Solución del ejercicio 5-2-03](./soluciones-5-2.md#ejercicio-5-2-03)

::: predecir 5-2-04 Trazar map con lambdas
**(1)** Predecir el valor de cada expresión. Cada una aplica `map` a una `lambda` sin nombre, como
en el ejemplo 5-2-lambda-sin-nombre: sumar uno, uno menos, la mitad, el recíproco, una comparación,
la lista unitaria de cada elemento, una `lambda` de dos parámetros, otra que ignora su argumento…
Antes de responder, conviene trazar la expresión a mano, como en la sección 1.8:
`(map f '(a b c))` es `(list (f a) (f b) (f c))`, con la `lambda` copiada en el lugar de `f`. Si una
expresión da error, la respuesta es `error`; si su valor es un procedimiento, `procedimiento`.

<small>Fuentes: ML-6.22, ML-6.23.</small>
:::

[Solución del ejercicio 5-2-04](./soluciones-5-2.md#ejercicio-5-2-04)

::: predecir 5-2-05 map con lambda
**(1)** El bloque trae unos datos (`medidas`, una lista de números; `angulos`, en grados; `cosas`;
`conjuntos`, una lista de conjuntos de la sección 3.8; `matriz`, una lista de filas de números;
`pantalla`, una matriz de caracteres; `tablas`, una lista de tablas de precios de la sección 3.9; y
`palabras`, una lista de listas de símbolos) y dos funciones de capítulos anteriores: `sin-primero`,
de la sección 3.2, y `valor-de`, de la sección 3.9.

- **A.** Escribir cada pedido como una sola expresión con `map` y una `lambda` sin nombre. Donde los
  elementos son listas y la función se aplica a cada elemento de cada lista, hace falta un `map`
  por nivel.
- **B.** Predecir el valor de unas expresiones que aplican `list-ref`, el elemento de una posición
  (contando desde 0), a cada lista de `palabras`. Si una da error, la respuesta es `error`.

<small>Fuentes: ML-6.24, ML-6.25, ML-6.26, ML-6.27, ML-6.28, ML-6.29.</small>
:::

::: ejercicio 5-2-05 map con lambda
**C.** En el ejercicio 3-5-16, `distribuido-a-izquierda` empareja un valor `x` con cada elemento de
una lista, a la izquierda: `(distribuido-a-izquierda 'x '(a b))` es `((x a) (x b))`; y
`distribuido-a-derecha`, a la derecha: `(distribuido-a-derecha '(a b) 'x)` es `((a x) (b x))`.
Escribirlas de nuevo con `map` y una `lambda`, sin recursión: ninguna se llama a sí misma.
:::

[Solución del ejercicio 5-2-05](./soluciones-5-2.md#ejercicio-5-2-05)

::: ejercicio 5-2-06 La receta de abstracción
**(1)** El bloque trae cinco funciones de capítulos anteriores, escritas con recursión: `sucesores`
(cada número más 1), `aumentados-en-cinco` (cada número más 5), `cuadrados`,
`palabras-invertidas` (cada cadena de una lista, con sus caracteres al revés, con `invertida`) y
`contiene?`, de la sección 3.1. Seguir la receta de abstracción de la sección: comparar las dos
funciones de cada par, marcar lo que cambia, volverlo un parámetro y comprobar que las dos salen
como casos particulares.

- **A.** Escribir `aumentados-en`, que recibe un número `n` y una lista de números, y devuelve cada
  número más `n`: `(aumentados-en 10 '(1 2 3))` es `(11 12 13)`. Redefinir `sucesores` y
  `aumentados-en-cinco` con ella, en una línea cada una, y escribir de la misma manera
  `disminuidos-en-dos`: cada número, menos 2.
- **B.** Escribir `mapeo`, que recibe la función que se aplica a cada elemento, y redefinir
  `cuadrados` y `palabras-invertidas` con ella.
- **C.** Con `contiene?`, escribir `contiene-perro?` y `contiene-gato?`, que responden si una lista
  de cadenas contiene `"perro"` o `"gato"`, en una línea cada una.

<small>Fuentes: HtDP2e-ej-236, HtDP2e-ej-235, 61A-H2.2.</small>
:::

::: predecir 5-2-06 La receta de abstracción
Una abstracción nueva se escribe cuando no hay ya una que sirva. Para cada par de funciones,
elegir **abstraer** si conviene escribir una función general nueva con la receta, o **usar map** si
lo que comparten ya es el patrón de `map`, y alcanza con usarlo con una `lambda`.

<small>Fuentes: CS2500-S23-Lab9-5.</small>
:::

[Solución del ejercicio 5-2-06](./soluciones-5-2.md#ejercicio-5-2-06)

::: predecir 5-2-07 ¿Mapeo, filtro o combinación?
**(1)** Muchas recursiones sobre listas siguen uno de tres patrones. En un **mapeo**, el resultado
tiene un elemento por cada elemento de la lista, y cada uno sale de su elemento solo. En un
**filtro**, el resultado tiene algunos de los elementos, sin cambiar. En una **combinación**, todos
los elementos se juntan en un solo valor (una suma, una cadena, un booleano). Clasificar cada función
del bloque según el patrón que sigue, u **otro** si no sigue ninguno o mezcla varios. Las funciones
reciben oraciones, que son listas de símbolos como `(el perro ladra)`, en dos de ellas con números
entre las palabras, salvo una, que recibe una lista de números; `letras` da la cantidad de letras de
una palabra. Conviene probar cada una con una oración de tres palabras antes de elegir.

<small>Fuentes: CS3-sp01-mt2-P2a, CS3-fa02-mt2-P1b, CS3-fa03-mt2-P1.9, SS-ej-tres-patrones.</small>
:::

[Solución del ejercicio 5-2-07](./soluciones-5-2.md#ejercicio-5-2-07)

::: predecir 5-2-08 El mejor según una función
**(1)** El bloque trae `argumento-maximo`, que recibe una función `f`, que da un número por cada
elemento, y una lista no vacía `l`, con su propósito escrito arriba de la definición. También trae
`precios`, una lista de pares `(nombre . precio)`, y `palabras`, una lista de cadenas.

- **A.** Leer `argumento-maximo` y clasificar cada afirmación sobre ella como verdadera o falsa.
- **B.** Escribir cada expresión pedida con `argumento-maximo` y, donde haga falta, una `lambda`,
  sin recursión.

<small>Fuentes: HtDP2e-ej-256, DP-6.1-1.</small>
:::

::: ejercicio 5-2-08 El mejor según una función
Escribir el propósito y la definición de `argumento-minimo`, la función que se elige con el criterio
opuesto: recibe `f` y una lista no vacía, y devuelve el elemento con el menor valor de `f`, el
primero si hay un empate. `(argumento-minimo abs '(-7 3 -2 5))` es `-2`.
:::

[Solución del ejercicio 5-2-08](./soluciones-5-2.md#ejercicio-5-2-08)

## Dificultad (2)

::: ejercicio 5-2-09 Sustituir y quitar con insertado-segun
**(2)** El bloque trae `insertado-segun`, del ejemplo 5-2-insertar-generico: recorre la lista hasta
la primera aparición de `viejo` y, ahí, arma el resultado aplicando la función `armado` a `nuevo`, a
`viejo` y al resto de la lista. Con otras funciones de armar salen otras funciones de listas.

- **A.** Escribir `nuevo-en-su-lugar`, una función de armar que deja `nuevo` en el lugar de
  `viejo`: `(nuevo-en-su-lugar 'b 'a '(c d))` es `(b c d)`.
- **B.** Escribir `sustituido-el-primero`, de la sección 3.5 (la lista con la primera aparición de
  `viejo` cambiada por `nuevo`), sin recursión propia: con `insertado-segun` y la función de armar
  de **A**, con su nombre o escrita en el lugar con una `lambda`.
  `(sustituido-el-primero 'te 'mate '(agua mate leche))` es `(agua te leche)`.

<small>Fuentes: TLS-8.52-8.57.</small>
:::

::: predecir 5-2-09 Sustituir y quitar con insertado-segun
El bloque trae `insertado-segun`, tres funciones de las secciones 3.2 y 3.5 y `misterio`, que llama
a `insertado-segun` con una función de armar que descarta `nuevo` y `viejo` y devuelve el resto.
Predecir el valor de cada expresión; si da error, la respuesta es `error`. Después, descubrir qué
función ya conocida es `misterio`, y escribir dos llamadas.
:::

[Solución del ejercicio 5-2-09](./soluciones-5-2.md#ejercicio-5-2-09)

::: ejercicio 5-2-10 Combinar n copias, iterativo y rápido
**(2)** El bloque trae `copias-juntadas`, del ejemplo 5-2-juntar-copias, que junta `n` copias de `x`
con la operación `op`, de izquierda a derecha: `(op (op (op x x) x) … x)`.

- **A.** Escribir `copias-juntadas-iterativa`, que da el mismo valor que `copias-juntadas` para
  cualquier operación, con un proceso iterativo.
- **B.** Escribir `copias-juntadas-rapida`, que da el mismo valor que `copias-juntadas` cuando `op`
  es asociativa, con una cantidad de aplicaciones de `op` que crece como $\log_2 n$, como la
  potencia rápida de la sección 3.10: con `n` par, la junta de `n` copias es la de `n/2` copias
  juntada consigo misma.
- **C.** En lugar de medir el tiempo con un reloj, contar: escribir `aplicaciones-lineal` y
  `aplicaciones-rapida`, que reciben `n` y devuelven cuántas veces aplican `op`
  `(copias-juntadas op x n)` y `(copias-juntadas-rapida op x n)`. No dependen de `op` ni de `x`: la
  cuenta sale de la forma de la recursión. `(aplicaciones-rapida 8)` es 3.

<small>Fuentes: CA-5.1, CA-5.2, CA-5.3.</small>
:::

::: predecir 5-2-10 Combinar n copias, iterativo y rápido
El bloque trae `copias-juntadas` y `misterio`, que junta con `+` copias de un número. Decir qué
calcula `misterio` y escribir dos expresiones; después, clasificar cómo crece la cantidad de
aplicaciones de `op` en cada versión, y decidir con qué operaciones la versión rápida da siempre lo
mismo que `copias-juntadas`.
:::

[Solución del ejercicio 5-2-10](./soluciones-5-2.md#ejercicio-5-2-10)

::: ejercicio 5-2-11 Validadores y contadores con un predicado
**(2)** El bloque trae las transacciones y los movimientos del ejercicio 5-1-16 y cinco funciones
escritas por separado: dos pares de funciones casi iguales y una quinta, `parejas-de-largo`, con su
prueba fija. Escribir cada abstracción con la receta de la sección y redefinir con ella las
funciones dadas, sin recursión propia. La prueba que llega como parámetro es una función.

- **A.** `transaccion-valida?` y `movimiento-valido?` responden si un valor cualquiera es una
  transacción o un movimiento bien formado. Escribir `valido-segun?`, que recibe una prueba `p` y un
  valor `x`, y responde si `x` es una lista de cuatro elementos, con un mes y un día válidos en el
  segundo y el tercer lugar (`fecha-valida?`), y además cumple `p`.
- **B.** En el Mastermind, el código secreto y el intento son listas de colores del mismo largo.
  `aciertos` cuenta las posiciones con el mismo color en las dos, y `rojos-en-comun`, las que tienen
  rojo en las dos. Escribir `coincidencias-segun`, que recibe una prueba `igual?` de dos argumentos
  y dos listas del mismo largo, y cuenta las posiciones cuyos elementos la cumplen. A pesar de su
  nombre, la prueba puede ser cualquier relación, no solo una igualdad:
  `(coincidencias-segun < '(1 5 3) '(2 4 6))` es 2.
- **C.** `parejas-de-largo` devuelve los pares `(palabra . n)` de la misma posición de dos listas en
  que la palabra tiene `n` letras. Escribir `parejas-segun`, con la prueba como parámetro, y
  redefinir `parejas-de-largo` con ella: `(parejas-segun < '(1 5 3) '(2 4 6))` es
  `((1 . 2) (3 . 6))`.

<small>Fuentes: CS3-fa92-f-P3a, CS3-fa92-f-P3b, CS3-fa91-f-P3a, CS3-fa91-f-P3b, UA-P05-E1c.</small>
:::

[Solución del ejercicio 5-2-11](./soluciones-5-2.md#ejercicio-5-2-11)

::: ejercicio 5-2-12 Tabular, mínimo y máximo, el primero o un valor por defecto
**(2)** El ejercicio tiene ocho partes. En siete, el bloque trae un grupo de funciones casi iguales,
escritas por separado con recursión: escribir la abstracción con la receta de la sección y redefinir
con ella las funciones dadas, sin recursión propia. La parte G no parte de un grupo: pide una
función nueva, solo con `map`. Cada abstracción lleva su firma y su propósito, que nombran los
parámetros nuevos.

- **A.** `minimo` y `maximo` de una lista no vacía de números. Escribir `extremo-segun`, que recibe
  una comparación `mejor?` y una lista no vacía, y devuelve el elemento que es mejor que todos; en
  un empate, el primero. Probar `minimo` y `maximo` con las listas de 1 a 25, creciente y
  decreciente: para que terminen a tiempo, la abstracción no puede calcular dos veces el extremo del
  resto.
- **B.** `tabla-de-cuadrados` y `tabla-de-mitades` dan la lista de los cuadrados y de las mitades de
  $n, n - 1, \dots, 0$. Escribir `tabulada`, que recibe una función `f` y un natural `n` y devuelve
  la lista $f(n), f(n - 1), \dots, f(0)$.
- **C.** `primer-par-o-cero` y `primera-larga-o-vacia` devuelven el primer número par de una lista, o
  0 si no hay ninguno, y la primera cadena de más de cinco caracteres, o `""`. Escribir
  `primero-o-defecto`, que recibe una prueba `p`, una lista y el valor `defecto`.
- **D.** `diferencias` y `pegadas-de-a-dos` combinan cada elemento con el siguiente:
  `(diferencias '(1 4 9 16))` es `(3 5 7)`, y `(pegadas-de-a-dos '("sol" "y" "luna"))`,
  `("soly" "yluna")`. Escribir `consecutivos-combinados`, con la operación como parámetro.
- **E.** `sin-hasta-cien` quita los números menores o iguales que 100, y `sin-positivos`, los
  positivos. Escribir `sin-los-que-cumplen`, que quita los elementos que cumplen una prueba, y con
  ella, en una línea, `sin-multiplos-de-tres`.
- **F.** `con-comas` une una lista no vacía de cadenas con comas en el medio, y `lado-a-lado` pone
  una al lado de la otra las figuras de una lista no vacía (una figura es una lista de renglones,
  como en el ejemplo 5-2-juntar-copias; todas tienen la misma altura). Escribir `unidos`, que recibe
  una operación de dos argumentos y una lista no vacía, y devuelve
  `(op x1 (op x2 … (op xn-1 xn)))`.
- **G.** Escribir `tabla-de-multiplicar`, que recibe una lista de números y devuelve una fila por
  cada número `x`, con los productos de `x` por cada número de la lista, **solo con `map`**: sin
  recursión, sin `cond` ni `if`, sin `car`, `cdr` ni `cons`.
  `(tabla-de-multiplicar '(2 3))` es `((4 6) (6 9))`.
- **H.** Un móvil de Calder es una hoja con su peso, `(hoja peso)`, o una varilla de la que cuelgan
  dos móviles a las distancias dadas del hilo que la sostiene, `(varilla izq dist-izq dist-der der)`.
  `peso` da el peso total; `aligerado`, el móvil con cada hoja de la mitad de su peso, y
  `agrandado`, el móvil con las distancias multiplicadas por `k`. Escribir `movil-procesado`, que
  recibe qué hacer con el peso de una hoja (`en-hoja`) y cómo juntar, en una varilla, los
  resultados de los dos lados con las dos distancias (`en-varilla`), y redefinir las tres.

<small>Fuentes: HtDP2e-ej-238, HtDP2e-ej-250, CS2500-S23-Lab9-1, 61A-MT1-2.P5, C211-24-ps8.</small>
:::

[Solución del ejercicio 5-2-12](./soluciones-5-2.md#ejercicio-5-2-12)

::: ejercicio 5-2-13 Habilidades con tope
**(2)** En un juego de fútbol, la habilidad de cada jugador es un entero de 0 a 12. Escribir:

- **A.** `habilidades-subidas`, que recibe un natural `n` y una lista de habilidades, y suma `n` a
  cada una sin pasar de 12: `(habilidades-subidas 2 '(3 11 12))` es `(5 12 12)`.
- **B.** `acotada`, que recibe una función `f` y un número `n`, y devuelve $f(n)$ llevado al
  intervalo $[0, 12]$: 0 si $f(n)$ es negativo, 12 si pasa de 12. **Solo con `min` y `max`**, sin
  `if` ni `cond`. `(acotada (lambda (x) (* 2 x)) 9)` es 12.
- **C.** `habilidades-cambiadas`, que recibe `f` y una lista de habilidades, y cambia cada una por
  el valor de `f`, acotado. Redefinir `habilidades-subidas` con ella, y escribir en una línea
  `elevadas-a-cuatro`: las habilidades menores que 4, llevadas a 4, y las demás como están.
- **D.** `equipo-cambiado`, lo mismo para un equipo: una lista de jugadores, registros
  `(jugador nombre habilidad)` con su barrera (`crea-jugador`, `jugador-nombre`,
  `jugador-habilidad`). Cada jugador conserva su nombre.
- **E.** `suma-segun`, la suma de los valores de `f` en los elementos de una lista:
  `(suma-segun string-length '("hola" "todo" "el" "mundo"))` es 15.
- **F.** Una compañía telefónica guarda el historial de llamadas de un cliente como un par
  `(normales . reducidas)`: las duraciones en minutos de sus llamadas en horario normal y en horario
  reducido. El bloque trae `horario-de-mas-minutos`, que devuelve el símbolo `normal` o `reducido`
  según en qué horario habló más minutos (en un empate, `normal`). Hacen falta otras tres casi
  iguales: `horario-de-mas-llamadas`, `horario-de-la-mas-larga` (el horario de la llamada más
  larga) y `horario-de-mas-breves` (el de más llamadas de menos de 2 minutos). Escribir
  `horario-segun`, que recibe la medida que se toma de cada lista, y las cuatro con ella, sin
  repetir el `if`.

<small>Fuentes: FRBA-G4-OSL12/13, MK-PL.</small>
:::

[Solución del ejercicio 5-2-13](./soluciones-5-2.md#ejercicio-5-2-13)

::: ejercicio 5-2-14 Integrales
**(2)** El bloque trae `sumatoria`, del ejemplo 5-2-sumatoria. Las dos funciones reciben una función
`f`, los extremos `a` y `b` y una cantidad `n` de partes, y parten $[a, b]$ en `n` partes iguales,
de ancho $h = (b - a)/n$, con los puntos $x_k = a + k h$ para $k = 0, 1, \dots, n$. Se escribe
$y_k = f(x_k)$.

- **A.** Escribir `integral-por-trapecios`, que aproxima $\int_a^b f$ por la suma de las áreas de
  los trapecios: $h \left( \frac{y_0}{2} + y_1 + \dots + y_{n-1} + \frac{y_n}{2} \right)$.
- **B.** Escribir `integral-por-simpson`, que aproxima $\int_a^b f$ por la regla de Simpson, con
  `n` par: $\frac{h}{3} \left( y_0 + 4 y_1 + 2 y_2 + 4 y_3 + \dots + 2 y_{n-2} + 4 y_{n-1} + y_n
  \right)$.

Las dos usan `sumatoria` en lugar de una recursión propia. Con argumentos exactos, el resultado es
exacto: `(integral-por-trapecios (lambda (x) (* x x x)) 0 1 4)` es `17/64`, y
`(integral-por-simpson (lambda (x) (* x x x)) 0 1 2)`, `1/4`.

<small>Fuentes: UCO13-P3-E5, UCO-P3-E9.</small>
:::

::: predecir 5-2-14 Integrales
Para cada función, decidir con qué método la integral sale exacta, con argumentos exactos y
cualquier `n` (par, para Simpson).
:::

[Solución del ejercicio 5-2-14](./soluciones-5-2.md#ejercicio-5-2-14)

::: predecir 5-2-15 Firmas paramétricas
**(2)** Una firma con variables de tipo, como la de `mapeo`, `(a -> b) (lista-de a) -> (lista-de b)`,
describe muchas firmas a la vez: **instanciarla** es reemplazar cada variable por una clase. Las
clases con parámetros de la página de notación, `(lista-de t)`, `(par-de t u)` y
`(lista-no-vacia-de t)`, también se instancian: `(lista-de numero)` es la de las listas de números.
Este ejercicio agrega una, `(o-falso t)`: un `t`, o `#f`. Escribir cada firma o clase pedida como una
lista citada, como en el ejercicio 5-1-17, y elegir la clase de cada valor o descripción del menú.

- **A.** Las firmas de `mapeo` usada solo con números y solo con cadenas; la firma que abstrae esas
  dos; y la de `mapeo` instanciada para una llamada.
- **B.** Algunas instancias de `(par-de t u)`, solas y anidadas, y la clase de unos pares.
- **C.** Una instancia de `(lista-no-vacia-de t)`, la firma de `sufijo-que-empieza-con` de la parte
  F, y qué clase con `o-falso` describe cada dato.

<small>Fuentes: HtDP2e-ej-255, HtDP2e-ej-239, HtDP2e-ej-240, HtDP2e-ej-241, HtDP2e-ej-242.</small>
:::

::: ejercicio 5-2-15 Firmas paramétricas
Las definiciones de datos también se abstraen, como las funciones. Aquí se escriben como predicados,
que reciben un dato cualquiera y dicen si pertenece a la clase.

- **D.** Una lista no vacía de números es `(list n)`, o `(cons n l)` con `n` un número y `l` una
  lista no vacía de números; la de booleanos es igual, con booleanos. El bloque trae las dos como
  predicados recursivos, `lista-no-vacia-de-numeros?` y `lista-no-vacia-de-booleanos?`. Escribir
  `lista-no-vacia-de?`, que recibe además el predicado de la clase de los elementos, y reescribir las
  dos como casos particulares.
- **E.** Un dato en capas de cadenas es una cadena, o una capa que envuelve otro dato en capas de
  cadenas; el de números es igual, con números. Una capa es el registro `(capa contenido)`, con
  `crea-capa`, `capa?` y `capa-contenido` ya escritos. Escribir `en-capas?`, que recibe el predicado de
  la clase de la base, y con él `cadena-en-capas?` y `numero-en-capas?`.
- **F.** Escribir `sufijo-que-empieza-con`: el sufijo de una lista que empieza en la primera
  aparición de `x` (comparando con `equal?`), o `#f` si `x` no está.
  `(sufijo-que-empieza-con 'c '(a b c d c))` es `(c d c)`.
:::

[Solución del ejercicio 5-2-15](./soluciones-5-2.md#ejercicio-5-2-15)

::: ejercicio 5-2-16 map en listas anidadas
**(2)** Una lista anidada (sección 4.5) tiene átomos a cualquier profundidad. Escribir:

- **A.** `mapeo-profundo`, que recibe una función `f` y una lista anidada `l`, y devuelve una lista
  de la misma forma con `f` aplicada a cada átomo. Una sublista vacía queda vacía: `f` se aplica
  solo a los átomos que no son `'()`. Con `map` sobre los elementos de `l`, como la segunda versión
  de `cuadrados-profundos` del ejemplo 5-2-map-en-arboles.
  `(mapeo-profundo (lambda (x) (* 10 x)) '(1 (2 (3)) 4))` es `(10 (20 (30)) 40)`, y
  `(mapeo-profundo abs '(-1 () (-2)))` es `(1 () (2))`.
- **B.** `cuadrados-profundos`, del mismo ejemplo, en una línea, con `mapeo-profundo`: cada número
  al cuadrado, los otros átomos igual.
- **C.** `sustituida`, del ejemplo 4-5-sustituir, en una línea, con `mapeo-profundo`: la lista con
  cada aparición del átomo `viejo` cambiada por `nuevo`, a cualquier profundidad.

<small>Fuentes: PY-sp15-hw8.deep-map.</small>
:::

[Solución del ejercicio 5-2-16](./soluciones-5-2.md#ejercicio-5-2-16)

::: ejercicio 5-2-17 Árboles n-arios con orden superior
**(2)** Este ejercicio se trabaja **después de la sección 5.4**: usa `filtrar`, que devuelve los
elementos de una lista que cumplen un predicado, y `alguno?`, que pregunta si alguno lo cumple. El
bloque los trae escritos, junto con los registros de archivos y carpetas del ejemplo
4-4-directorios, una carpeta `musica` y la barrera de los árboles n-arios de la sección 4.4.
Escribir, **sin recursión sobre la lista de subcarpetas ni sobre la de hijos**, que la recorren
`map`, `filtrar` o `alguno?`:

- **A.** `cantidad-archivos`, cuántos archivos hay en una carpeta y en todas las que cuelgan de ella,
  con `map` y `apply`. `(cantidad-archivos musica)` es 6.
- **B.** `aparece-archivo?`, si hay un archivo con un nombre dado en una carpeta o en alguna de las
  que cuelgan de ella, con `alguno?`. Una carpeta con ese nombre no cuenta.
- **C.** `nombres-de-archivos-grandes`, los nombres de los archivos de más de `n` bytes de una
  carpeta y de las que cuelgan de ella: primero los de la carpeta, en su orden, y después los de
  cada subcarpeta, en el orden de las subcarpetas.
  `(nombres-de-archivos-grandes 3000 musica)` es `("zamba.ogg" "la-vieja.ogg")`.
- **D.** `apariciones`, del ejercicio 4-4-06: cuántas veces aparece `x` como valor de un nodo de un
  árbol n-ario, comparando con `equal?`.

<small>Fuentes: HtDP2e-ej-314, HtDP2e-ej-337.</small>
:::

[Solución del ejercicio 5-2-17](./soluciones-5-2.md#ejercicio-5-2-17)

::: ejercicio 5-2-18 Subconjuntos
**(2)** Los subconjuntos de `(a b c)` son ocho: los que no llevan a `a`, que son los subconjuntos de
`(b c)`, y esos mismos con `a` adelante. El bloque trae `intervalo` (sección 3.6) y
`antepuesto-a-cada-una`, `combinaciones` y `mapeo-aplanado`, del ejemplo 5-2-combinaciones. La lista
de partida no tiene repetidos, y cada subconjunto tiene sus elementos en el orden de la lista.

- **A.** `subconjuntos` está casi escrita: los subconjuntos del resto, `resto`, van primero, y
  después los que llevan al primero. Completar el hueco `...` con una `lambda`, para que
  `(subconjuntos '(a b))` dé `(() (b) (a) (a b))`.
- **B.** Escribir `subconjuntos-por-cardinal`, que da los mismos subconjuntos ordenados por su
  cardinal: primero el vacío, después los de un elemento, los de dos, y así hasta el de todos; los de
  cada cardinal, en el orden en que los da `combinaciones`. Sin recursión propia: con
  `combinaciones`, `mapeo-aplanado` e `intervalo`. `(subconjuntos-por-cardinal '(a b))` es
  `(() (a) (b) (a b))`.

<small>Fuentes: 61A-H5.6, CS017-F17-HW7-2, C311-a1-18, SS-ej-subconjuntos.</small>
:::

[Solución del ejercicio 5-2-18](./soluciones-5-2.md#ejercicio-5-2-18)

::: ejercicio 5-2-19 Producto cartesiano
**(2)** Un menú ofrece dos entradas, tres platos y dos postres, y una comida lleva uno de cada uno.
El bloque trae `mapeo-aplanado` y `antepuesto-a-cada-una`, del ejemplo 5-2-combinaciones. Las tres
funciones se escriben con `mapeo-aplanado`, sin concatenar a mano.

- **A.** Escribir `comidas-posibles`, que recibe las entradas, los platos y los postres y devuelve
  todas las comidas, cada una como la lista `(entrada plato postre)`: en el orden de las entradas;
  para cada entrada, en el de los platos, y para cada plato, en el de los postres.
  `(comidas-posibles '(sopa) '(locro guiso) '(flan))` es `((sopa locro flan) (sopa guiso flan))`.
- **B.** Escribir de nuevo `producto-cartesiano` del ejercicio 3-6-20: todas las listas `(x y)` con
  `x` de `l1` e `y` de `l2`, en ese mismo orden.
- **C.** Escribir de nuevo `producto-de-listas` del ejercicio 3-6-20: el producto de una lista de
  listas, en el que cada lista del resultado toma un elemento de cada una, en orden.
  `(producto-de-listas '((a b) (1 2)))` es `((a 1) (a 2) (b 1) (b 2))`.

<small>Fuentes: C211-24-ps7c, C311-a1-19.</small>
:::

[Solución del ejercicio 5-2-19](./soluciones-5-2.md#ejercicio-5-2-19)

::: predecir 5-2-20 map de tablas
**(2)** Una tabla de la sección 3.9 es una función finita: a cada clave le hace corresponder un
valor. Pero no es un procedimiento, sino una lista de pares. El bloque trae `valor-de`, de la
sección 3.9, y la tabla `precios`. Predecir el valor de cada expresión; si da error, la respuesta
es `error`.

<small>Fuentes: ML-6.30, ML-6.31, ML-6.32.</small>
:::

::: ejercicio 5-2-20 map de tablas
Escribir las cuatro funciones, con `map` y `lambda`. Las tres últimas devuelven un procedimiento.

- **A.** `valores-de`: la lista de los valores de cada clave de `claves` en la tabla, con
  `por-omision` para las que no están. `(valores-de '(pan sal) '((pan . 1200) (te . 900)) 0)` es
  `(1200 0)`.
- **B.** `funcion-de-tabla`: el procedimiento de un argumento que a cada clave le hace corresponder
  su valor en la tabla, o `por-omision`.
- **C.** `mapeo-de-tabla`: el procedimiento que recibe una lista de claves y devuelve la lista de sus
  valores en la tabla (o `por-omision`); es lo que `map` hace con un procedimiento, hecho para una
  tabla. `((mapeo-de-tabla '((pan . 1200) (te . 900)) 0) '(te te))` es `(900 900)`.
- **D.** `seleccion-de`: el procedimiento que recibe una lista de posiciones de `l`, contadas desde
  0 como en `list-ref`, y devuelve los elementos de `l` que están en esas posiciones, en el orden de
  las posiciones. `((seleccion-de '(a b c d)) '(2 0))` es `(c a)`.
:::

[Solución del ejercicio 5-2-20](./soluciones-5-2.md#ejercicio-5-2-20)

::: predecir 5-2-21 ¿Abstraer o no?
**(2)** La receta de abstracción de esta sección empieza con dos funciones casi iguales. Pero que dos
definiciones se parezcan no alcanza para abstraerlas: hay que preguntarse si son iguales **por
necesidad**, porque siguen una misma regla que, si cambia, cambia para las dos, o **por casualidad**,
porque hoy dan lo mismo y mañana pueden dejar de darlo. Para cada par de funciones o de cuentas,
elegir si conviene **abstraer** (escribir una sola, con lo que cambia como parámetro) o **no
abstraer** (dejar dos definiciones, aunque se repitan). Después, explicar con palabras propias qué
puede salir mal en cada caso si se elige al revés.

<small>Fuentes: CA-15.6, CA-15.7.</small>
:::

[Solución del ejercicio 5-2-21](./soluciones-5-2.md#ejercicio-5-2-21)

::: ejercicio 5-2-22 Grupos disjuntos
**(2)** Nueve personas se reparten en tres grupos de trabajo, de 2, 3 y 4 personas. ¿De cuántas
maneras? Un agrupamiento es una lista de grupos disjuntos que juntos tienen a todas: el primer grupo
tiene la primera cantidad de elementos, el segundo la segunda, y así. Dentro de un grupo el orden no
importa, y cada grupo tiene sus elementos en el orden de la lista de partida; el orden de los
grupos sí importa: `((a) (b c))` y `((b c) (a))` son agrupamientos distintos, porque el primer grupo
es el de una persona. El bloque trae `antepuesto-a-cada-una`, `combinaciones` y `mapeo-aplanado`, del
ejemplo 5-2-combinaciones, `diferencia` del ejercicio 3-8-05 y `factorial` de la sección 1.8.

- **A.** Escribir `agrupamientos`, que recibe la lista de cantidades y una lista sin repetidos, y
  devuelve todos los agrupamientos. Las cantidades suman el largo de la lista; si suman más, no hay
  ninguno. Los agrupamientos van en el orden de las combinaciones del primer grupo y, para cada una,
  en el de los agrupamientos del resto. `(agrupamientos '(1 2) '(a b c))` es
  `(((a) (b c)) ((b) (a c)) ((c) (a b)))`.
- **B.** Escribir `cantidad-de-agrupamientos`, que cuenta los agrupamientos sin armarlos, con la
  fórmula $\frac{n!}{k_1! \, k_2! \cdots k_m!}$, donde $k_1, \ldots, k_m$ son las cantidades y $n$
  su suma. Sin recursión propia: con `factorial`, `apply` y `map`.

<small>Fuentes: L99-P27 (problema 27 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito).</small>
:::

[Solución del ejercicio 5-2-22](./soluciones-5-2.md#ejercicio-5-2-22)

::: ejercicio 5-2-26 Un comparador único
**(2)** Para comparar dos números se usa `<`; dos caracteres, `char<?`; dos cadenas, `string<?`. Los
talles de una prenda, los símbolos `s`, `m`, `l` y `xl`, tienen su propio orden, el de la lista
`talles`. El bloque trae esa lista y `posicion`, del ejemplo 1-8-posicion. Escribir:

- **A.** `menor?`, un solo comparador para los cuatro tipos: responde si `x` va antes que `y`, cuando
  los dos son números, caracteres, cadenas o talles. `(menor? 'm 'xl)` es `#t`.
- **B.** `ordenada`, que ordena de menor a mayor una lista de números, de caracteres, de cadenas o de
  talles, con `sort` de la biblioteca del curso y `menor?`.
- **C.** `mayor?`, con `menor?`, y `ordenada-al-reves`, que ordena de mayor a menor.

<small>Fuentes: DP-6.1-7.</small>
:::

[Solución del ejercicio 5-2-26](./soluciones-5-2.md#ejercicio-5-2-26)

## Dificultad (3)

::: ejercicio 5-2-23 Qué hacer al encontrar
**(3)** En el ejercicio 3-9-14, `figura?` y `telefono-de` repiten la misma búsqueda en la libreta, y
solo cambian lo que responden cuando encuentran a la persona y cuando no. Este ejercicio escribe la
búsqueda una vez, con esas dos respuestas como argumentos, y después da un paso más con las listas.
El bloque trae la `libreta` de 3-9-14.

- **A.** Escribir `busqueda-en-tabla`, que busca una clave en una tabla de la sección 3.9 (una lista
  de pares). Si la encuentra, devuelve `(si-esta valor)`, con el valor del primer par que tiene esa
  clave; si no, devuelve `(si-no-esta)`. `si-no-esta` es un procedimiento sin argumentos, y se llama
  solo si la clave no está.
  `(busqueda-en-tabla 'b '((a . 1) (b . 2)) (lambda (v) (* 10 v)) (lambda () 'no))` es `20`.
- **B.** Con `busqueda-en-tabla`, sin recursión propia, escribir `figura?` y `telefono-de` (el
  teléfono, o `#f` si la persona no está), y `valor-de` de la sección 3.9 (el valor, o `por-omision`).
- **C.** Escribir `procesado`, que recorre una lista `l`. Con la lista vacía, devuelve
  `(al-terminar)`. Si el primer elemento cumple la prueba `p`, devuelve `(al-cumplir primero resto)`,
  donde `resto` es un procedimiento sin argumentos que, si se lo llama, da el procesado del resto de
  la lista. Si no la cumple, sigue con el resto.
- **D.** Con `procesado`, sin recursión propia, escribir `filtrar` (los elementos de `l` que cumplen
  `p`), `primero-que-cumple` (el primer elemento de `l` que cumple `p`, o `#f`) y `pertenece?` (si `x`
  está en `l`, comparando con `equal?`). `(filtrar odd? '(1 2 3 4 5))` es `(1 3 5)`.

<small>Fuentes: CA-ej-table-find, CHI-T10-4/5, CHI-T10-6.</small>
:::

[Solución del ejercicio 5-2-23](./soluciones-5-2.md#ejercicio-5-2-23)

::: ejercicio 5-2-24 S-expresiones de cualquier átomo
**(3)** En la sección 4.5, una S-expresión es un átomo o una lista de S-expresiones, y un átomo es
lo que reconoce `atomo?`: todo lo que no es un par. Esa definición se puede abstraer sobre la clase
de los átomos. Una `(s-expresion-de t)` es una de:

- un átomo de la clase `t`;
- una lista de `(s-expresion-de t)`.

Así, `'(1 (2 3) ((4)))` es una `(s-expresion-de numero)`, y la `s-expresion` de la sección 4.5 es
`(s-expresion-de atomo)`. Escribir:

- **A.** `cantidad-atomos-segun`, que recibe un predicado `de-la-clase?` y una lista `l` de
  `(s-expresion-de t)`, y devuelve cuántos átomos de la clase hay en `l`, a cualquier profundidad.
  `de-la-clase?` dice si un elemento es un átomo de la clase; si no lo es, es una lista, y se
  cuentan los suyos. `(cantidad-atomos-segun number? '(1 (2 3) ((4))))` es 4.
- **B.** `cantidad-atomos`, del ejemplo 4-5-s-expresiones, en una línea, con
  `cantidad-atomos-segun`.
- **C.** `cantidad-puntos`, cuántos puntos de la sección 4.1 hay en una lista anidada de puntos, en
  una línea, con `cantidad-atomos-segun`. ¿Por qué no sirve `cantidad-atomos`?

<small>Fuentes: HtDP2e-ej-321.</small>
:::

::: predecir 5-2-24 La definición de datos paramétrica
- **D.** Elegir de qué clase es cada valor: `(s-expresion-de numero)`, `(s-expresion-de simbolo)`,
  las dos o ninguna.
- **E.** Escribir como listas citadas, con la notación de las firmas del curso, la clase de la
  sección 4.5 y las firmas de `cantidad-atomos-segun` y de `cantidad-puntos`.
:::

[Solución del ejercicio 5-2-24](./soluciones-5-2.md#ejercicio-5-2-24)

::: ejercicio 5-2-25 Una función por nivel
**(3)** La raíz de un árbol está en el nivel 1, sus hijos en el 2, sus nietos en el 3. Una lista de
funciones `fs` tiene una función para cada nivel: la primera para el nivel 1, la segunda para el 2,
y así. Si el árbol tiene más niveles que funciones, los niveles de más abajo quedan como están; si
tiene menos, las funciones que sobran no se usan.

- **A.** Escribir `mapeado-por-niveles`, que recibe `fs` y un árbol n-ario `a` (sección 4.4), y
  devuelve un árbol de la misma forma con la función de su nivel aplicada al valor de cada nodo. Con
  `map` sobre los hijos. `(mapeado-por-niveles (list - abs) '(1 (-2 (-3)) (4)))` es
  `(-1 (2 (-3)) (4))`: el 1 pasa por `-`, el -2 y el 4 por `abs`, y el -3 queda.
- **B.** Escribir `mapeado-por-niveles-binario`, lo mismo con un árbol binario de la sección 4.2,
  que puede ser vacío. El bloque trae las dos barreras.

<small>Fuentes: FRSF-parcial-1C2015-ej4.</small>
:::

[Solución del ejercicio 5-2-25](./soluciones-5-2.md#ejercicio-5-2-25)
