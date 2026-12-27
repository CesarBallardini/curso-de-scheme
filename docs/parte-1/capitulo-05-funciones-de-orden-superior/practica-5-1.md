# Práctica de la sección 5.1

Ejercicios de la sección «[5.1 Funciones como valores](./seccion-5-1.md)» del
[capítulo 5](./index.md). Los marcados con ★, «mapeo, y una transformación de 3.5 sin recursión» y
«Predecir con funciones como valores», están en el texto de la sección. Los de esta página están
ordenados por dificultad, y son más de los que caben en la semana: si hay una hora, el recorrido
sugerido es **5-1-07**, **5-1-12** y **5-1-17**: conversiones con `map`, estrategias de juego y
firmas de orden superior. El resto es práctica optativa, con solución y pruebas. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-5-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `map` es el de R5RS, de la sección 1.8, y `mapeo` es el de
la sección, con una sola lista. Los ejercicios del juego de dos montones dan ya escrita la interfaz
del estado y de la jugada del ejemplo `5-1-estrategias-de-nim`.

## Dificultad (1)

::: predecir 5-1-03 ¿Es un valor?
**(1)** El bloque trae `cuadrado` y tres funciones cuyo cuerpo aplica un parámetro: `valor-en-diez`,
`con-esta-funcion` y `entre-a-y-b`.

- **A.** Clasificar cada expresión en una de tres clases: **valor**, si no aplica ningún
  procedimiento (un número, un nombre definido, una `lambda`); **aplicación**, si aplica un
  procedimiento y da un valor; **error**, si está mal formada o si su evaluación da un error.
- **B.** En casi todas las definiciones de los capítulos anteriores, el lugar del operador de una
  aplicación lo ocupa el nombre de un procedimiento definido. Las tres funciones del bloque tienen
  ahí un parámetro, `f`, y son legales porque `f` puede valer un procedimiento. Escribir, para
  cada fila, una llamada que dé el valor pedido.

<small>Fuentes: HtDP2e-ej-243, HtDP2e-ej-279, HtDP2e-ej-244.</small>
:::

[Solución del ejercicio 5-1-03](./soluciones-5-1.md#ejercicio-5-1-03)

::: predecir 5-1-04 Trazas con funciones como argumento
**(1)** El bloque trae cinco funciones y una lista: `los-que-cumplen`, un filtro que recibe una
relación `r` y un tope `t` y deja los elementos `x` de la lista para los que `(r x t)` es verdadero;
`cuadrado-mayor?`, que dice si el cuadrado de un número pasa de un tope; `cuadrado`, `sucesor`, y
`mapeo`, del ejemplo 5-1-de-cuadrados-a-map; y `operaciones`, una lista de tres procedimientos.

Reducir por sustitución cada expresión de partida, de izquierda a derecha, como en la sección 2.2.
Un paso reemplaza una llamada a una función del bloque por la rama de su cuerpo que corresponde, con
los argumentos en lugar de los parámetros (las preguntas del `cond` o del `if` se responden
mentalmente, sin escribirlas), o una primitiva aplicada a valores por su resultado. Una función que
llega como argumento, con nombre o `lambda`, se copia en el cuerpo como cualquier otro valor. Cada
fila pide un paso, escrito como una expresión entera.

**Comprobar** evalúa la expresión escrita y la compara con el valor de la de partida: comprueba que
el paso no cambió el valor, pero no que sea el paso que corresponde.

<small>Fuentes: HtDP2e-ej-246, HtDP2e-ej-247, HtDP2e-ej-248, HtDP2e-ej-249, HtDP2e-ej-283, ML-6.16.</small>
:::

[Solución del ejercicio 5-1-04](./soluciones-5-1.md#ejercicio-5-1-04)

::: predecir 5-1-05 Predecir lambdas
**(1)** El bloque trae `cuadrado-mayor?`, que dice si el cuadrado de un número pasa de un umbral;
`uno-y-sucesores`, que suma uno a cada elemento de una lista y le antepone un 1; `doble`; y dos
funciones que reciben funciones: `combinados`, que aplica `f` al resultado de `g` y a otro
argumento, y `combinados-si`, que aplica `f` solo si los dos argumentos cumplen la prueba `p`.
Predecir el valor de cada expresión. Si una da error, la respuesta es `error`; si su valor es un
procedimiento, `procedimiento`.

<small>Fuentes: HtDP2e-ej-237, HtDP2e-ej-266, HtDP2e-ej-280, UA-P04-E5, CS3-sp01-mt1-P5a,
CS3-sp01-mt1-P5b.</small>
:::

::: ejercicio 5-1-05 Predecir lambdas
Un `define` corto, `(define (nombre parámetros) cuerpo)`, es una abreviatura de
`(define nombre (lambda (parámetros) cuerpo))` (sección 1.5). Escribir las tres definiciones del
bloque en la forma larga, con `lambda`, sin usar el `define` corto. Verificar corre las mismas
pruebas que pasan las definiciones cortas.
:::

[Solución del ejercicio 5-1-05](./soluciones-5-1.md#ejercicio-5-1-05)

::: predecir 5-1-06 map sobre listas de listas
**(1)** Escribir cada pedido como una sola expresión con `map`. Una matriz es una lista de filas, y
un arreglo de tres dimensiones, una lista de matrices: hace falta un `map` por cada nivel que se
recorre, y una `lambda` donde la función que se aplica a cada elemento no tiene nombre. El bloque da
escritas las funciones de capítulos anteriores que se usan (`sin-repetidos` y `cardinal` de 3.8,
`constante?` y `valor` de 4.6, los selectores del empleado de 4.1 y `sueldo`) y los datos.

<small>Fuentes: ML-6.1, ML-6.2, ML-6.3, ML-6.4, ML-6.5, ML-6.6, ML-6.7, ML-6.8, ML-6.9, ML-6.10,
ML-6.11, ML-6.18.</small>
:::

[Solución del ejercicio 5-1-06](./soluciones-5-1.md#ejercicio-5-1-06)

::: predecir 5-1-07 Conversiones con map
**(1)** Antes de las conversiones, la tabla pide cuatro `lambda` chicas. Escribir cada expresión
pedida: las tres primeras aplican la `lambda` con `map`, y la última la aplica a dos artículos de la
lista `articulos`, cuyos elementos son pares `(nombre . precio)`.
:::

::: ejercicio 5-1-07 Conversiones con map
Escribir cada función con `map` y, si hace falta, una `lambda`, **sin recursión**: ninguna se llama
a sí misma.

- **A.** `en-dolares`: cada monto en pesos, pasado a dólares con la cotización (pesos por dólar).
- **B.** `en-celsius`: cada temperatura en grados Fahrenheit, pasada a Celsius con
  $C = (F - 32) \cdot 5/9$, la inversa de `fahrenheit` del ejercicio 1-5-02.
- **C.** `como-pares`: cada punto, el registro `(punto x y)` de la sección 4.1, como el par
  `(x . y)`.
- **D.** `sumado-a-cada`: `n` sumado a cada número de una lista.
- **E.** `con-descuento`: cada artículo `(nombre . precio)` con el precio rebajado en el porcentaje
  dado.
- **F.** `corregidas`: cada palabra de una lista cambiada por su corrección, si está en una tabla
  de pares `(mal . bien)` (sección 3.9); si no está, queda igual.
- **G.** `signos`: -1, 0 o 1 por cada entero, según sea negativo, cero o positivo.
- **H.** `envueltos`: cada elemento dentro de una lista de un solo elemento.
- **I.** `tabla-de-valores`: recibe una función `f` y una lista, y devuelve el par `(x . f(x))` por
  cada `x` de la lista.
- **J.** `truncados`: cada texto de una lista con sus primeros `n` caracteres, o entero si tiene
  `n` o menos, como los mensajes cortos de una red social.
- **K.** `promedios`: por cada alumno `(nombre nota1 nota2)`, el par `(nombre . promedio)`.

<small>Fuentes: HtDP2e-ej-267, HtDP2e-ej-285, HtDP2e-ej-489, HtDP2e-ej-281, CS2500-F14-Ex2-5c,
CS017-F17-HW6-1, UCO13-P4-E16, MK-L-1..14, FRM-examen.</small>
:::

[Solución del ejercicio 5-1-07](./soluciones-5-1.md#ejercicio-5-1-07)

::: ejercicio 5-1-08 Pares de funciones
**(1)** Un par hace de tupla de dos valores, como `(cons 3 "tres")`, y una terna es una lista de tres
elementos. Un par también puede guardar dos funciones, y un registro, una función entre sus campos.
Escribir:

- **A.** `valores-del-par`, que recibe un par de funciones y un valor `x`, y devuelve el par de sus
  valores en `x`: `(valores-del-par (cons cuadrado -) 3)` es `(9 . -3)`.
- **B.** `par-de-valores`, lo mismo con las dos funciones por separado:
  `(par-de-valores even? abs -12)` es `(#t . 12)`.
- **C.** `alguno-de-la-terna?`, que responde si algún elemento de una terna cumple el predicado `p`.
- **D.** `mejor-valor`, el mayor de los valores de `f` y de `g` en `x`: con el cuadrado y el triple,
  en 2 es 6, y en 5, 25.
- **E.** `par-mapeado`, el par con `f` aplicada a cada uno de sus dos componentes:
  `(par-mapeado cuadrado (cons 4 -5))` es `(16 . 25)`.
- **F.** Un alumno es un registro `(alumno nombre legajo criterio)`, y su **criterio de estudio** es
  una función que recibe una materia, `(materia nombre temas)`, y dice si el alumno estudia para
  ella. El bloque trae los registros y dos criterios: `cualquier-materia?` y `nombre-impar?` (el
  nombre de la materia tiene una cantidad impar de letras). Escribir `estudia?`, que aplica el
  criterio guardado en el alumno; `con-criterio`, que devuelve **otro** alumno, con el mismo nombre
  y legajo y el criterio nuevo; y `al-menos-temas`, que recibe un número `n` y devuelve el criterio
  de quien estudia solo las materias de `n` temas o más.

<small>Fuentes: FRBA-G3-E2, FRBA-G4-OS1..4, FRBA-M3.</small>
:::

[Solución del ejercicio 5-1-08](./soluciones-5-1.md#ejercicio-5-1-08)

::: predecir 5-1-09 Del símbolo a la operación
**(1)** En una expresión de la sección 4.6, como `(+ 2 3)`, el operador es el **símbolo** `+`, no
el procedimiento de la suma. El bloque trae `operaciones`, una tabla de la sección 3.9 que guarda,
para cada símbolo, su procedimiento. Predecir el valor de cada expresión; si es un procedimiento,
la respuesta es `procedimiento`.

<small>Fuentes: TLS-atom-to-function, UA-P10-E6.</small>
:::

::: ejercicio 5-1-09 Del símbolo a la operación
El bloque trae la barrera de las expresiones aritméticas de la sección 4.6. Escribir:

- **A.** `operacion-de`, que recibe uno de los símbolos `+`, `-`, `*` y `/`, y devuelve el
  procedimiento que le corresponde, con un `case`; para otro símbolo, `#f`.
  `((operacion-de '*) 6 7)` es `42`.
- **B.** `valor`, el de la sección 4.6, pero sin ningún `case` adentro: el operador de la expresión
  se convierte en su procedimiento con `operacion-de`, y ese procedimiento se aplica al valor de los
  dos operandos. `(valor '(* (+ 2 3) (- 7 4)))` es `15`.
- **C.** `operacion-de-caracter`, lo mismo que `operacion-de` para los caracteres `#\+`, `#\-`,
  `#\*` y `#\/`.
:::

[Solución del ejercicio 5-1-09](./soluciones-5-1.md#ejercicio-5-1-09)

::: predecir 5-1-10 Quitar con la prueba como argumento
**(1)** El bloque trae `pertenece-segun?`, que es `pertenece?` de la sección 3.2 con la comparación
como argumento: responde si algún elemento de `l` es igual a `x` según la prueba, que recibe primero
el elemento y después `x`. Predecir el valor de cada llamada con tres pruebas de igualdad distintas,
`=`, `eq?` y `equal?`, y con dos que no son igualdades.

<small>Fuentes: TLS-rember-f.</small>
:::

::: ejercicio 5-1-10 Quitar con la prueba como argumento
Escribir `quitado-segun`, que es `sin-primero` de la sección 3.2 con la comparación como argumento:
la lista `l` sin su primer elemento igual a `x` según la prueba, que recibe primero el elemento de la
lista y después `x`. Si ninguno es igual, `l` queda como está.
`(quitado-segun = 5 '(6 2 5 3))` es `(6 2 3)`, y `(quitado-segun eq? 'te '(mate te cafe te))`,
`(mate cafe te)`.
:::

[Solución del ejercicio 5-1-10](./soluciones-5-1.md#ejercicio-5-1-10)

::: ejercicio 5-1-11 map de dos listas
**(1)** El `map` de R5RS acepta varias listas (sección 1.8); `mapeo` (★ 5-1-01), solo una.

- **A.** Escribir `mapeo-2`, que recibe un procedimiento `f` de dos argumentos y dos listas del
  mismo largo, y devuelve la lista de los valores de `f` en los elementos de la misma posición:
  `(mapeo-2 + '(1 2 3) '(10 20 30))` es `(11 22 33)`. **Sin usar `map`.**
- **B.** Con `mapeo-2`, escribir `maximos`: el mayor de cada posición de dos listas de números del
  mismo largo.
- **C.** Con `mapeo-2`, escribir `elegidos`: recibe una lista de listas y una lista de posiciones
  del mismo largo, y devuelve de cada lista el elemento de su posición, contando desde 0 como
  `list-ref`. `(elegidos '((a b c) (d e) (f)) '(2 0 0))` es `(c d f)`.
- **D.** Escribir `cumplen-uno-a-uno?`: si cada elemento de `a` cumple, con el de la misma posición
  de `b`, el predicado `p` de dos argumentos. Si los largos difieren, la respuesta es `#f`, como en
  el ejercicio 3-6-22. Con ella, escribir en una línea `menores-uno-a-uno?` de ese ejercicio.

<small>Fuentes: CA-7.47, FT98-PS2-C7, CS017-F17-HW6-3, DP-2.2-3, CA-7.9.</small>
:::

[Solución del ejercicio 5-1-11](./soluciones-5-1.md#ejercicio-5-1-11)

::: ejercicio 5-1-12 Estrategias simples de Nim
**(1)** El código repite la interfaz del juego del ejemplo 5-1-estrategias-de-nim: el estado con sus
dos montones, la jugada `(jugada fichas monton)`, `una-del-primero`, `todas-del-mayor`,
`estados-de-la-partida` y `ganadora`. Una estrategia recibe un estado no terminado y devuelve la
jugada que elige.

- **A.** Escribir la estrategia `todas-del-primero`, que saca todas las fichas del primer montón que
  tiene alguna.
- **B.** En la versión del juego con una barra de chocolate, quien parte la barra puede dejarla
  siempre cuadrada, y así gana. Con dos montones, eso es dejarlos iguales. Escribir la estrategia
  `diferencia-del-mayor`, que saca del montón mayor la diferencia entre los dos. Si los montones ya
  son iguales, no hay jugada que los deje iguales: en ese caso saca una ficha del primero.
- **C.** Escribir `comparador-de-estados`, que recibe una comparación de números, como `<`, `=` o
  `>=`, y devuelve el predicado que compara dos estados por su total de fichas. Por ejemplo,
  `((comparador-de-estados <) (crea-estado 3 7) (crea-estado 1 12))` es `#t`, porque 10 es menor que
  13.

Con `ganadora` se puede comprobar que `diferencia-del-mayor` gana siempre que empieza con montones
distintos.

<small>Fuentes: CA-6.15, CA-6.18, CA-6.25.</small>
:::

[Solución del ejercicio 5-1-12](./soluciones-5-1.md#ejercicio-5-1-12)

::: ejercicio 5-1-13 El mínimo de una función en un intervalo
**(1)** Dada una función de enteros a números, se busca el entero de un intervalo $[a, b]$ donde la
función toma su menor valor. Para $f(x) = x^2 - 2x$ en $[0, 4]$, los valores son 0, −1, 0, 3 y 8, y
la respuesta es 1.

- **A.** Completar los dos huecos de `entero-del-minimo`, que recibe `f`, `a` y `b`, con `a` ≤ `b`.
  Si el menor valor aparece en más de un entero, la respuesta es el primero, el más cercano a `a`.
- **B.** Escribir `llamadas-a-f`, que recibe `a` y `b` y devuelve cuántas veces aplica `f` la llamada
  `(entero-del-minimo f a b)`. No depende de `f`: la cuenta sale de la forma de la recursión.

<small>Fuentes: CA-5.17, CA-5.24.</small>
:::

::: predecir 5-1-13 El mínimo de una función en un intervalo
El bloque define otras dos búsquedas del mínimo: `entero-del-minimo-iterativo`, que recorre el
intervalo de izquierda a derecha y lleva el mejor entero visto, y `entero-del-minimo-sin-let`, que es
la de A con la llamada sobre el resto escrita dos veces en lugar de nombrada con `let`. Clasificar
cómo crece la cantidad de aplicaciones de `f` en cada caso, y elegir cuántas hace la iterativa y
cuántas hacen falta como mínimo.
:::

[Solución del ejercicio 5-1-13](./soluciones-5-1.md#ejercicio-5-1-13)

::: ejercicio 5-1-14 Funciones crecientes e iguales
**(1)** Dos preguntas sobre funciones de números, que reciben las funciones como argumentos:

- **A.** Escribir `creciente-en?`, que recibe `f`, `a` y `b`, con `a` ≤ `b`, y dice si `f` es
  creciente en los enteros de `a` a `b`: $f(a) < f(a + 1) < \dots < f(b)$. Con `a` igual a `b`, la
  respuesta es `#t`.
- **B.** Escribir `iguales-en?`, que recibe dos funciones `f` y `g` y una lista de números, y dice si
  las dos dan el mismo número en cada elemento de la lista, comparados con `=`. Con la lista vacía,
  `#t`.
- **C.** El bloque trae `precio-final`, que suma al precio un impuesto del 21 %. Escribir
  `precio-final-con-lambda`, la misma función definida como un nombre y una `lambda`,
  `(define precio-final-con-lambda (lambda …))`, y comprobar con `iguales-en?` que las dos coinciden en
  la lista `entradas`.

<small>Fuentes: CA-5.19, HtDP2e-ej-245, HtDP2e-ej-282.</small>
:::

[Solución del ejercicio 5-1-14](./soluciones-5-1.md#ejercicio-5-1-14)

::: ejercicio 5-1-30 Restar uno a cada número
**(1)** `predecesores` devuelve cada número de una lista menos uno, en el mismo orden:
`(predecesores '(10 1 0))` es `(9 0 -1)`.

- **A.** Escribir `predecesores` con recursión, como `sucesores` en la sección 3.5.
- **B.** Escribir `predecesores-con-mapeo`, la misma función **sin recursión**, con `mapeo`, que el
  bloque trae escrita.

<small>Fuentes: DP-2.2-1.</small>
:::

[Solución del ejercicio 5-1-30](./soluciones-5-1.md#ejercicio-5-1-30)

::: ejercicio 5-1-31 Iniciales y siglas de una lista
**(1)** Una frase es una lista de palabras, cada una una cadena **no vacía**: una cadena vacía no
tiene primer carácter, y pedirlo es un error. Escribir, con `map` y sin recursión:

- **A.** `iniciales`: el primer carácter de cada palabra, como caracteres.
  `(iniciales '("tren" "de" "las" "sierras"))` es `(#\t #\d #\l #\s)`.
- **B.** `sigla`: la cadena de las iniciales en mayúscula, con `char-upcase` y `list->string`.
  `(sigla '("tren" "de" "las" "sierras"))` es `"TDLS"`.

<small>Fuentes: DP-2.2-4, DP-2.2-5.</small>
:::

[Solución del ejercicio 5-1-31](./soluciones-5-1.md#ejercicio-5-1-31)

## Dificultad (2)

::: ejercicio 5-1-15 Anteponer a cada lista y transponer
**(2)** Escribir con `map`:

- **A.** `antepuesto-a-cada-una`: `x` delante de cada lista de una lista de listas. Es la función
  del ejercicio 3-6-20, esta vez sin recursión: `(antepuesto-a-cada-una 0 '((1 2) () (3)))` es
  `((0 1 2) (0) (0 3))`.
- **B.** `transpuesta-de-pares`: de una lista de pares `(a . b)` al par cuyo `car` es la lista de
  los `a` y cuyo `cdr` es la de los `b`. `(transpuesta-de-pares '((a . 1) (b . 2) (c . 3)))` es
  `((a b c) 1 2 3)`, que es el par `((a b c) . (1 2 3))`. Sin recursión.
- **C.** `transpuesta`: de una matriz, una lista de filas del mismo largo con al menos una fila, a
  la lista de sus columnas. `(transpuesta '((1 2 3) (4 5 6)))` es `((1 4) (2 5) (3 6))`. La primera
  columna es la lista de los primeros de cada fila; las demás son las columnas de lo que queda al
  quitar el primero de cada fila.

La sección 5.2 usa `antepuesto-a-cada-una` para armar combinaciones.

<small>Fuentes: PY-sp18-proj04.cons-all-zip, TSPL-2.8.7, DP-ej-zip.</small>
:::

[Solución del ejercicio 5-1-15](./soluciones-5-1.md#ejercicio-5-1-15)

::: ejercicio 5-1-16 Transacciones con map
**(2)** Una transacción de una caja de ahorro es un registro `(transaccion mes dia monto)`, cuyo
monto es negativo si es un retiro y positivo si es un depósito, y nunca es cero. En el formato nuevo
del banco, cada transacción es un **movimiento**, `(retiro mes dia monto)` o `(deposito mes dia
monto)`, con el monto siempre positivo. El bloque trae los constructores, los predicados y los
selectores de los dos formatos. Escribir, **sin recursión**:

- **A.** `movimiento-de`, el movimiento de una transacción:
  `(movimiento-de (crea-transaccion 3 14 -2500))` es `(retiro 3 14 2500)`.
- **B.** `retiros-y-depositos`, la lista de transacciones pasada al formato nuevo, en el mismo
  orden, con `map`.
- **C.** `transacciones-con-signo`, al revés: de una lista de movimientos a la lista de
  transacciones, con `map`.

<small>Fuentes: CS3-fa92-mt2-P3, CS3-fa92-mt2-P1.</small>
:::

::: predecir 5-1-16 Qué devuelve cada una
El bloque trae una caja de ahorro, `caja`, y unas funciones sobre ella, sin sus firmas. `dias-entre`
cuenta los días entre las fechas de dos transacciones con meses de 30 días, como hacen los bancos
para los intereses. Leer las definiciones y elegir qué clase de valor da cada expresión, sin
ejecutarla.
:::

[Solución del ejercicio 5-1-16](./soluciones-5-1.md#ejercicio-5-1-16)

::: predecir 5-1-17 Firmas de orden superior
**(2)** El bloque trae seis funciones que reciben funciones, con la firma tapada (`; firma: ...`):
`mapeo`, del ejemplo 5-1-de-cuadrados-a-map; `menor-segun`, del ejemplo 5-1-funciones-como-datos;
`par-transformado`, que aplica una función al `car` de un par y otra al `cdr`; `aplicadas-a`, que
aplica cada función de una lista a un mismo valor; `cuantos-cumplen`, cuántos elementos de una
lista cumplen un predicado; y `la-mayor-en-cero`, que recibe dos funciones de números y devuelve la
que da más en 0 (la segunda, si empatan).

- **A.** Escribir la firma de cada una como una lista citada, con la notación de las firmas del
  curso: `'((a -> b) (lista-de a) -> (lista-de b))` dice que la función recibe una función de `a` en
  `b` y una lista de `a`, y devuelve una lista de `b`. Las variables de tipo se llaman `a`, `b`, `c`…
  en el orden en que aparecen por primera vez, de izquierda a derecha.
- **B.** Elegir el dominio (lo que recibe) y el recorrido (lo que devuelve) de `la-mayor-en-cero`.
- **C.** Predecir el valor de unas llamadas.

<small>Fuentes: HtDP2e-ej-253, CS2500-F14-Ex2-1, CS2500-S23-HW9-3, CS2500-S23-Lab9-2,
CS3-sp01-mt1-P2a.</small>
:::

::: ejercicio 5-1-17 Firmas de orden superior
**D.** Una firma describe una clase de funciones: todas las que reciben y devuelven esos tipos.
Escribir una función de cada clase, la que se quiera. Verificar aplica cada una a varios argumentos
del tipo que la firma dice y comprueba que el resultado sea del tipo que dice.
:::

[Solución del ejercicio 5-1-17](./soluciones-5-1.md#ejercicio-5-1-17)

::: ejercicio 5-1-18 Funciones que encajan
**(2)** Cada parte da expresiones y pide definir los procedimientos que las hacen funcionar.

- **A.** Definir `g`, sin parámetros, para que `((g) 1)` valga 3. Antes de escribirla: ¿cuántos
  argumentos recibe `g`, y qué clase de valor devuelve?
- **B.** Definir un solo `f` para que cada una de estas cinco expresiones tenga un valor, sin
  error: `f`, `(f)`, `(f 3)`, `((f))` y `(((f)) 3)`. Decir el valor de cada una con la definición
  elegida.
- **C.** Definir `uno`, `dos` y `tres` para que `(uno uno)`, `((dos dos) dos)` y
  `(((tres) tres) tres)` valgan el símbolo `eco`.

<small>Fuentes: 61A-L2.3, 61A-L2.4, UA06-C2-E2, CS3-sp92-f-P2.</small>
:::

::: predecir 5-1-18 Funciones que encajan
**D.** El bloque trae `dos-veces`, del ejemplo 5-1-dos-veces, `sucesor` y `sumador`, del ejemplo
1-7-sumador. Cada fila da unas palabras en orden: agregarles solo paréntesis (y un número, donde la
fila lo dice), sin cambiar el orden ni agregar otros nombres, para que la expresión valga lo pedido.
La última fila es de dificultad (3).

<small>Fuentes: CS3-sp01-mt1-P2b, CS3-fa02-f-P1g.</small>
:::

[Solución del ejercicio 5-1-18](./soluciones-5-1.md#ejercicio-5-1-18)

::: ejercicio 5-1-19 Qué hacer con el resultado
**(2)** Una función puede recibir, además de sus datos, el procedimiento al que tiene que entregarle
el resultado. Así puede entregar dos valores a la vez, o elegir entre dos caminos según cómo le fue.

- **A.** Escribir `car-y-cdr`, que recibe un par `p` y un procedimiento `receptor` de dos argumentos,
  y devuelve el valor de aplicar `receptor` al `car` y al `cdr` de `p`. Con `list`,
  `(car-y-cdr '(a b c) list)` vale `(a (b c))`; probar también con `cons` y con `memv`.
- **B.** Escribir `division-entera`, que recibe dos enteros, `x` e `y`, y dos procedimientos: si `y`
  no es 0, devuelve el valor de aplicar `exito` al cociente y al resto de dividir `x` por `y`
  (con `quotient` y `remainder`); si `y` es 0, el de aplicar `fracaso` al dividendo `x`.
- **C.** Escribir `reciproco` con la misma idea: si `n` no es 0, el valor de aplicar `exito` a
  $1/n$; si es 0, el de aplicar `fracaso`, que no recibe argumentos.

<small>Fuentes: TSPL-3.4-ej2, TSPL-3.4-ej3, TSPL-3.4.1.</small>
:::

[Solución del ejercicio 5-1-19](./soluciones-5-1.md#ejercicio-5-1-19)

::: ejercicio 5-1-20 map con recursión de cola
**(2)** `mapeo` (★ 5-1-01) genera un proceso recursivo: cada `cons` espera el mapeo del resto.
Escribir una versión que genere un proceso iterativo, como las de la sección 3.7:

- **A.** `mapeo-invertido-sobre`: recibe `f`, una lista `l` y una lista `hechos`, y devuelve los
  valores de `f` en cada elemento de `l`, al revés, delante de `hechos`, con la llamada recursiva en
  cola. Invariante: `(mapeo-invertido-sobre f l hechos)` es
  `(append (reverse (mapeo f l)) hechos)`.
- **B.** `mapeo-de-cola`: lo mismo que `mapeo`, con `mapeo-invertido-sobre` y `reverse`.

`(mapeo-de-cola - '(1 2 3))` es `(-1 -2 -3)`.

<small>Fuentes: ML-6.21, HtDP2e-ej-506.</small>
:::

::: predecir 5-1-20 map con recursión de cola
Clasificar el proceso de cada función, y contar los pasos de cada una con una lista de $n$
elementos.
:::

[Solución del ejercicio 5-1-20](./soluciones-5-1.md#ejercicio-5-1-20)

::: ejercicio 5-1-21 Trayectorias como funciones del tiempo
**(2)** Una pelota que se mueve por la pantalla se puede describir sin dibujarla: basta saber dónde
está en cada instante. Aquí una **posición** es un par `(x . y)` de números exactos, una
**trayectoria** es una función del instante `t` (un natural) a la posición, y una **pelota** es el
registro `(pelota nombre trayectoria)`: un registro que guarda una función. El bloque trae el
registro, tres pelotas de ejemplo (`roja`, `azul` y `quieta`) y `trayectoria-horizontal`, un
**generador**: recibe la posición de partida y una velocidad, y devuelve una trayectoria.

- **A.** Escribir el generador `trayectoria-vertical`: la pelota parte de `(x . y)` y sube `velocidad`
  en cada unidad de tiempo, sin moverse en x.
- **B.** Escribir `posiciones`, la lista de las posiciones de una trayectoria en los instantes 0, 1,
  …, n.
- **C.** Escribir dos generadores más. En `trayectoria-en-zigzag`, x avanza `velocidad` en cada
  instante, e y vale `y` en los instantes pares e `y + velocidad` en los impares. En
  `trayectoria-en-espiral`, en el instante t la pelota está a distancia `velocidad · t` del punto de
  partida, sobre uno de los ejes que pasan por él: a la derecha si t deja resto 0 al dividirlo por 4,
  arriba si deja 1, a la izquierda si deja 2 y abajo si deja 3.
- **D.** Definir `generadores`, la lista de los cuatro generadores en el orden de
  `nombres-de-generadores`, y escribir `pelotas-desde`, que recibe `x`, `y` y una velocidad y devuelve
  una pelota por generador, con su nombre, todas desde el mismo punto y con la misma velocidad.
- **E.** Escribir `ubicador`, que recibe un instante y devuelve la función que, dada una pelota, da
  su posición en ese instante; y, con ella y `map`, `posiciones-en`, las posiciones de una lista de
  pelotas en un instante.

<small>Fuentes: CS2500-S23-Lab8-mp1, CS2500-S23-Lab8-mp2, CS2500-S23-Lab8-mp3, CS2500-S23-Lab8-5,
CS2500-S23-Lab8-6, CS2500-S23-Lab8-11, CS2500-S23-Lab8-3.</small>
:::

[Solución del ejercicio 5-1-21](./soluciones-5-1.md#ejercicio-5-1-21)

::: ejercicio 5-1-22 La partida con estrategias como parámetros
**(2)** En el ejemplo 5-1-estrategias-de-nim, la partida recibe las dos estrategias y las pasa de
turno en turno, cambiadas de lugar; así la computadora juega contra sí misma con cualquier par de
estrategias. Quién gana lo decide `ganadora`, con la regla fija: gana quien saca la última ficha. En
este ejercicio la regla también es un parámetro. Una **regla** recibe el número (1 o 2) de quien
hizo la última jugada y devuelve el de la ganadora; el código da escrita la de siempre,
`ganadora-si-gana-la-ultima`, y el resultado de una partida, el registro
`(resultado estados ganadora)`.

- **A.** Escribir la regla `ganadora-si-pierde-la-ultima`, para la variante en que pierde quien saca
  la última ficha.
- **B.** Escribir `partida`, que recibe un estado no terminado, la estrategia que juega primero, la
  que juega segunda y la regla, y devuelve el resultado: la lista de los estados, como la de
  `estados-de-la-partida`, y la ganadora según la regla.
- **C.** Escribir `ganadoras-del-torneo`, que recibe un estado, una lista de estrategias y una
  regla, y hace jugar a cada estrategia contra cada una, ella misma incluida, empezando desde ese
  estado. Devuelve una lista de filas: la fila `i` tiene las ganadoras de las partidas que empieza
  la estrategia `i`, y su elemento `j`, la de la partida contra la estrategia `j`.

<small>Fuentes: CA-6.14, CA-6.20, CA-6.3.</small>
:::

::: predecir 5-1-22 La partida con estrategias como parámetros
Si la regla no fuera un parámetro, ¿qué habría que cambiar en el programa del ejemplo
5-1-estrategias-de-nim para que pierda quien saca la última ficha? Decidir, para cada definición, si
cambia o no.
:::

[Solución del ejercicio 5-1-22](./soluciones-5-1.md#ejercicio-5-1-22)

::: ejercicio 5-1-23 Estrategias al azar
**(2)** Una estrategia que juega al azar necesita, además del estado, una fuente de azar. En la
Parte I el azar sale de `(aleatorio semilla n)`, de la biblioteca del curso, que devuelve el par
`(k . semilla-siguiente)`, con `k` entre 0 y `n - 1`: la misma semilla da siempre el mismo par, y la
semilla siguiente es la que se usa en la llamada de después. Por eso una **estrategia con azar**
recibe un estado no terminado y una semilla, y devuelve el par `(jugada . semilla-nueva)`; las
firmas la llaman `estrategia-con-azar`. El código repite la interfaz del juego del ejemplo
5-1-estrategias-de-nim, con `una-del-primero` y `todas-del-mayor`.

- **A.** Escribir la estrategia con azar `una-al-azar`, que saca una ficha de un montón elegido al
  azar entre los que tienen fichas.
- **B.** Escribir la estrategia con azar `jugada-al-azar`, que elige al azar el montón y la
  cantidad. La jugada tiene que ser siempre válida: nunca de un montón vacío, nunca más fichas de
  las que hay.
- **C.** Escribir `mezcla-al-azar`, que recibe dos estrategias simples y devuelve la estrategia con
  azar que en cada turno juega con una de las dos, elegida al azar.
- **D.** Escribir `con-semilla`, que recibe una estrategia simple y devuelve la misma estrategia
  como estrategia con azar: juega lo mismo y devuelve la semilla que recibió. Escribir después
  `estados-de-la-partida-con-azar`, la partida del ejemplo para dos estrategias con azar: recibe
  también una semilla, y la semilla que devuelve cada jugada es la que recibe la siguiente.

Verificar no puede adivinar qué número va a salir: comprueba con varias semillas que cada jugada es
válida y que aparecen jugadas distintas.

<small>Fuentes: CA-6.16, CA-6.17, CA-6.19.</small>
:::

[Solución del ejercicio 5-1-23](./soluciones-5-1.md#ejercicio-5-1-23)

::: ejercicio 5-1-24 Fracción continua
**(2)** Una **fracción continua** finita de $k$ términos es

$$
\cfrac{N_1}{D_1 + \cfrac{N_2}{D_2 + \cfrac{N_3}{\ddots + \cfrac{N_k}{D_k}}}}
$$

donde los numeradores $N_i$ y los denominadores $D_i$ los dan dos funciones del índice $i$, que se
pasan como argumentos, `n` y `d`. Con todos los $N_i$ y $D_i$ iguales a 1, los valores son 1, 1/2,
2/3, 3/5, 5/8, … y se acercan a $1/\varphi \approx 0{,}618$, la inversa de la razón áurea. Siempre
$k \geq 1$.

- **A.** Escribir `fraccion-continua`, que recibe `n`, `d` y `k`, con un proceso recursivo: una
  auxiliar calcula la fracción desde el término $i$, y deja pendiente la división
  $N_i / (D_i + \dots)$.
- **B.** Escribir `fraccion-continua-iterativa`, con un proceso iterativo: la fracción se calcula de
  abajo hacia arriba, desde el término $k$ hasta el 1, con un acumulador.
- **C.** Euler encontró una fracción continua para $e - 2$: los numeradores son todos 1, y los
  denominadores, 1, 2, 1, 1, 4, 1, 1, 6, 1, 1, 8, …; $D_i$ vale $2(i + 1)/3$ cuando $i$ deja resto 2
  al dividirlo por 3, y 1 en los demás casos. Escribir `denominador-de-euler` y, con ella,
  `e-por-fraccion-continua`, que suma 2 a la fracción de `k` términos.

Con `n` y `d` que devuelven enteros, el resultado es un racional exacto: Verificar lo compara tal
cual. Con `(lambda (i) 1.0)`, es inexacto.

<small>Fuentes: UCO-P3-E7, FT97-PS2.</small>
:::

[Solución del ejercicio 5-1-24](./soluciones-5-1.md#ejercicio-5-1-24)

::: ejercicio 5-1-25 El límite de una sucesión
**(2)** En el ejercicio 3-7-28, `e-aproximado` recorría los términos de $(1 + 1/n)^n$ hasta que dos
seguidos distaban menos que una cota. Ese ciclo no depende de la sucesión: se puede escribir una vez,
y recibir la sucesión como argumento. Una sucesión se da por su **término general**: una función
`termino` que recibe $n = 1, 2, 3, \dots$ y devuelve el término $a_n$.

- **A.** Escribir `limite`, que recibe `termino` y una tolerancia positiva y devuelve una aproximación
  del límite. Recorre los términos desde el primero hasta el primer par de términos seguidos que
  distan menos que la tolerancia, $|a_{n+1} - a_n| <$ `tolerancia`, y devuelve el segundo,
  $a_{n+1}$. Con un proceso iterativo.
- **B.** Escribir otra vez `e-aproximado`, sin ningún ciclo propio: una llamada a `limite` con el
  término $(1 + 1/n)^n$, calculado con `producto-por-potencia` (que el bloque trae escrita) y con
  `1.0`, para trabajar con inexactos.

Por ejemplo, con $a_n = 1/n$ y tolerancia 1/100, los términos 1/10 y 1/11 son los primeros que
distan menos de 1/100, y `limite` devuelve 1/11.

<small>Fuentes: UCO-P3-E8.</small>
:::

::: predecir 5-1-25 El límite de una sucesión
Decidir si cada afirmación sobre `limite` es verdadera o falsa.
:::

[Solución del ejercicio 5-1-25](./soluciones-5-1.md#ejercicio-5-1-25)

::: ejercicio 5-1-26 Monte Carlo con semilla
**(2)** El método de Monte Carlo estima una probabilidad repitiendo muchas veces un experimento al
azar y contando cuántas veces sale bien. Aquí un **experimento** es una función que recibe una
semilla y devuelve el par `(exito . semilla-nueva)`, con `exito` un booleano; el azar sale de
`(aleatorio semilla n)`, de la biblioteca del curso.

- **A.** Escribir `monte-carlo`, que recibe una cantidad `n` mayor que 0, un experimento y una
  semilla, repite el experimento `n` veces pasando cada semilla nueva a la repetición siguiente, y
  devuelve la proporción de éxitos como racional exacto. Por ejemplo, con un experimento que no usa
  el azar, `(monte-carlo 6 (lambda (s) (cons (= 0 (modulo s 3)) (+ s 1))) 1)` prueba las semillas
  1 a 6 y da `1/3`.
- **B.** Escribir el experimento `siete-con-dos-dados`, que tira dos dados, uno después del otro, y
  sale bien si suman 7. Con `monte-carlo`, la proporción tiene que acercarse a 1/6.
- **C.** Escribir el experimento `coprimos-al-azar`, que elige dos enteros al azar entre 1 y 1000 y
  sale bien si son coprimos, es decir, si su máximo común divisor es 1. La probabilidad de que dos
  enteros sean coprimos es $6/\pi^2$; escribir `estimacion-de-pi`, que recibe `n` y una semilla y
  estima $\pi$ como $\sqrt{6/p}$, donde $p$ es la proporción de coprimos en `n` pares.

Verificar comprueba los valores exactos de `monte-carlo` con experimentos que no usan el azar, y
los de B y C, con rangos.

<small>Fuentes: TYS-6.3-ej3.</small>
:::

[Solución del ejercicio 5-1-26](./soluciones-5-1.md#ejercicio-5-1-26)

::: ejercicio 5-1-29 Inserción en un árbol de búsqueda con comparador y clave
**(2)** La inserción de la sección 4.3 compara números con `<`. Para guardar registros, se le pasan
dos funciones: `clave`, que saca la clave de un registro (`libro-anio`, `libro-titulo`, `cdr`…), y
`menor?`, un menor estricto entre claves (`<`, `string<?`, `>`…). Dos registros distintos pueden
tener la misma clave, y los dos se guardan: el inorden del árbol da las claves de menor a mayor, y
los registros de una misma clave, en el orden en que se insertaron. En los árboles de A, además, las
claves del subárbol izquierdo de cada nodo son menores que la de la raíz, y las del derecho, mayores
o iguales; en los rojinegros de C, una rotación puede dejar una clave igual a la de la raíz también
a la izquierda. El bloque trae la barrera del árbol binario, `inorden`, los libros
`(libro titulo anio)` y `comparacion-de-anios` del ejercicio 4-3-06.

- **A.** Escribir `insertado-por-clave`, el árbol con un registro agregado (una clave igual a la de
  la raíz va a la derecha); `insertados-por-clave`, el árbol con los registros de una lista
  agregados en el orden de la lista; y `ordenados-por-clave`, los registros de una lista ordenados
  por su clave, insertándolos en un árbol vacío y recorriéndolo en inorden.
- **B.** Escribir `registros-con-clave`, los registros del árbol cuya clave es `k`, en preorden. La
  comparación llega como argumento: recibe `k` y un registro, y devuelve el símbolo `<`, `=` o `>`,
  como `comparacion-de-anios`. Con `=`, se buscan en los dos subárboles.
- **C (3).** El bloque trae también la barrera de los árboles rojinegros del ejercicio 4-3-12, con su
  `balanceado`, e `insertado-rn-por-clave`, que pinta la raíz de negro. Escribir
  `insertado-en-rojo-por-clave`, la inserción de 4-3-12 con `menor?` y `clave`: el nodo nuevo es
  rojo, cada nodo del camino se rearma con `balanceado`, y una clave igual también va a la derecha.

<small>Fuentes: CA-13.20, CA-13.21, CA-13.24, CA-ej-bst-list-by-key.</small>
:::

[Solución del ejercicio 5-1-29](./soluciones-5-1.md#ejercicio-5-1-29)

## Dificultad (3)

::: ejercicio 5-1-27 Jugadas validadas y un jugador de lista
**(3)** En el programa de *Concrete Abstractions*, una persona juega escribiendo en el teclado el
montón y la cantidad. Sin lectura, sus intentos llegan como una lista de jugadas, en el orden en que
los escribiría, y algunos pueden no ser posibles: más fichas de las que hay, un montón vacío, un
montón que no existe. El código repite la interfaz del juego del ejemplo 5-1-estrategias-de-nim, con
`una-del-primero` y `todas-del-mayor`.

- **A.** Escribir `jugada-posible?`, que dice si una jugada se puede hacer en un estado: saca de un
  montón que existe (1 o 2) al menos una ficha y no más de las que tiene.
- **B.** Escribir `primer-intento-valido`, que recibe la lista de intentos, el estado y un predicado
  `valida?` de dos argumentos, el estado y una jugada, y devuelve el primer intento que lo cumple, o
  `#f` si ninguno lo cumple. El predicado es un parámetro para que la misma función sirva con otras
  reglas: por ejemplo, una variante del juego en que no se pueden sacar más de dos fichas por vez.
- **C.** La persona es una estrategia más, pero necesita, además del estado, la lista de sus
  intentos, y tiene que devolver lo que queda de ella para el turno siguiente. Escribir
  `jugada-de-la-lista`, que recibe el estado y los intentos y devuelve el par
  `(jugada . intentos-que-quedan)`: la jugada es el primer intento posible, y los que quedan son los
  que siguen a ese. Los intentos imposibles se descartan. La lista tiene algún intento posible.
- **D.** Escribir `de-la-computadora`, que recibe una estrategia simple y devuelve la misma
  estrategia en la forma de C: juega lo mismo y devuelve la lista de intentos sin tocar. Escribir
  después `estados-de-la-partida-con-intentos`, la partida del ejemplo para dos estrategias de la
  forma de C, que recibe también la lista de intentos y le pasa a cada jugada la que devolvió la
  anterior. Con ella, la computadora juega contra sí misma, contra una persona, o dos personas
  juegan entre sí con un solo teclado: comparten la lista.

<small>Fuentes: CA-6.2, CA-6.21.</small>
:::

[Solución del ejercicio 5-1-27](./soluciones-5-1.md#ejercicio-5-1-27)

::: ejercicio 5-1-28 Búsqueda binaria en una tabla-función
**(3)** Una tabla de valores no tiene por qué estar guardada en una lista: puede ser una función.
Aquí una **tabla** es el registro `(tabla largo funcion)`: `largo` es un natural, y `funcion` recibe
un índice $i$, con $0 \leq i <$ `largo`, y devuelve el número que la tabla tiene en ese lugar (no es
la tabla de pares de la sección 3.9). Fuera de ese rango la función no se consulta: puede dar
cualquier cosa, o un error. El bloque trae el registro y `valor-en`, que consulta la tabla. Por
ejemplo, `(crea-tabla 10 (lambda (i) (* i i)))` tiene los cuadrados de 0 a 81, y
`(crea-tabla (expt 10 30) (lambda (i) (* 2 i)))`, más números pares de los que cabrían en cualquier
lista. Una tabla es **creciente** si el valor de cada lugar es menor que el del siguiente.

- **A.** Escribir `indice-de-lineal`, que recibe un valor y una tabla y devuelve el índice donde la
  tabla tiene ese valor, o `#f` si no lo tiene, probando los lugares 0, 1, 2, … en orden. Sirve para
  cualquier tabla; si el valor se repite, da el primer índice.
- **B.** Escribir `indice-de`, lo mismo para una tabla creciente, por **bisección**: se mira el valor
  del medio del tramo donde puede estar el buscado, y se descarta la mitad donde no puede estar.
  Las pruebas de Verificar usan también una tabla de un millón de lugares y una de $10^{30}$.

<small>Fuentes: HtDP2e-ej-451.</small>
:::

::: predecir 5-1-28 Búsqueda binaria en una tabla-función
Clasificar cómo crece la cantidad de consultas de cada búsqueda, y cuántas hacen en una tabla de 1024
lugares.
:::

[Solución del ejercicio 5-1-28](./soluciones-5-1.md#ejercicio-5-1-28)
