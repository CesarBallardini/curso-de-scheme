---
search: false
---

# Soluciones de la sección 1.1

Soluciones de los ejercicios de la sección «[1.1 El intérprete](./seccion-1-1.md)» del [capítulo 1](./index.md): los
ocho de la [práctica](./practica-1-1.md), primero los dos marcados con ★. Cada bloque de
solución con código tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio;
las tablas de «predecir el valor» se muestran con el valor de cada fila.

En un ejercicio de «predecir el valor», cada respuesta se explica a partir de la regla de la clase
de expresión: una autoevaluada vale ella misma, un nombre vale lo que tiene ligado, una combinación
se evalúa de adentro hacia afuera y una forma especial sigue su propia regla. Las combinaciones
largas se evalúan paso a paso, reemplazando cada combinación interior por su valor.

## Ejercicio 1-1-01 — Veinte expresiones para predecir {#ejercicio-1-1-01}

**Las autoevaluadas.** `7`, `"siete"`, `#\z` y `"*"` valen ellas mismas. `#\z` es un carácter, la
letra z sola, y el intérprete lo escribe con el prefijo `#\`. `"*"` es una cadena de un carácter:
no tiene nada que ver con el procedimiento de multiplicar, del mismo modo que `"siete"` no es el
número 7.

**Las combinaciones aritméticas.** `(+ 5 4) ⇒ 9` y `(+ 2 4 6 8) ⇒ 20`: la suma acepta cualquier
cantidad de operandos. `(- 20 5 3) ⇒ 12`: con varios operandos, la resta le quita al primero todos
los demás, 20 − 5 − 3. Las anidadas se evalúan de adentro hacia afuera:

```text
(* (+ 1 2) 4)                         (- (* 4 (+ 2 3)) (/ 12 (- 5 2)))
⇒ (* 3 4)                             ⇒ (- (* 4 5) (/ 12 3))
⇒ 12                                  ⇒ (- 20 4)
                                      ⇒ 16
```

`(/ 12 3)` vale `4`, un entero exacto, y no `4.0`: la división de dos enteros es exacta. La última
expresión tiene tres operandos, y cada uno se reduce por separado:

```text
(* (+ 1 2 3) (- 10 (* 2 3)) (+ (- 4 3) 1))
⇒ (* 6 (- 10 6) (+ 1 1))
⇒ (* 6 4 2)
⇒ 48
```

**La sangría.** La tabla escribe la expresión 20 en tres líneas. El intérprete no mira los
saltos de línea ni los espacios: solo los paréntesis dicen qué va con qué. La sangría es para quien
lee. La convención es esta: cuando una combinación no entra cómoda en una línea, cada operando va
en su propia línea, alineado debajo del primero. Así, los tres operandos de `*` quedan en una
columna, y se ven como tres cuentas separadas antes de hacer ninguna. La 18, escrita de la misma
manera, deja ver que la resta tiene dos operandos, un producto y un cociente:

```scheme
(- (* 4
      (+ 2 3))
   (/ 12
      (- 5 2)))
```

Cuando las partes son cortas, también se puede dejar el operador con su primer operando en una
línea y alinear solo los demás, como en `(* 4 (+ 2 3))`, que entra entero. Lo que nunca conviene es
cortar una línea en un lugar que esconda la estructura, por ejemplo dejar `(- 5` al final de una
línea y `2)))` al principio de la siguiente.

**La suma de nada.** `(+) ⇒ 0`. Sin operandos, la suma devuelve su elemento neutro, el número que
no cambia nada al sumarlo; por la misma razón, `(*) ⇒ 1`.

**Una raíz.** `(sqrt 49)` vale `7.0` en el sitio. R5RS permite que la raíz exacta de un cuadrado
perfecto sea el entero exacto 7, y algunos intérpretes (DrRacket) responden así; Hoot, el
intérprete del sitio, responde el decimal `7.0`. La tabla compara con lo que escribe el intérprete
del sitio, así que la respuesta es `7.0`: `7` es otro número, el entero exacto. La sección 1.2
explica la diferencia entre exactos e inexactos.

**Un nombre.** `*` es un nombre, y su valor es el procedimiento de multiplicar: la respuesta es
`procedimiento`.

**Las comparaciones.** `(= (* 2 6) (+ 5 7))` compara 12 con 12 y vale `#t`.
`(> (* 2 (+ 1 3)) (+ 4 5))` compara 8 con 9: 8 no es mayor, y vale `#f`. `(not (< 3 2))` niega
`#f`, y vale `#t`. `(remainder (+ 9 8) 5)` es el resto de dividir 17 por 5, que es 2.

**El error.** `(3 + 4)` es una combinación cuyo operador es `3`. Su valor no es un procedimiento,
así que la aplicación falla: `✗ no es un procedimiento: 3`. En Scheme no hay notación infija; la
suma se escribe `(+ 3 4)`.

**Dos formas especiales.** `(and (odd? 7) (even? (- 7 1)))` vale `#t`: 7 es impar y 6 es par.
`(if (> 5 2) "mayor" "menor")` evalúa la condición, que vale `#t`, y después solo la primera rama:
`"mayor"`. `if` y `and` son formas especiales porque no evalúan todas sus partes; la sección 1.6
las presenta.

::: solucion 1-1-01
:::

## Ejercicio 1-1-02 — Tipo y valor de cada expresión {#ejercicio-1-1-02}

### Parte A

La sesión se lee en orden, y cada forma puede usar los nombres definidos antes.

| Forma | Tipo | Valor | Por qué |
|---|---|---|---|
| `57` | autoevaluada | `57` | un número vale él mismo |
| `000` | autoevaluada | `0` | los ceros a la izquierda no cambian el número, y el intérprete escribe `0` |
| `"¡uf!"` | autoevaluada | `"¡uf!"` | una cadena vale ella misma |
| `(* 7 8)` | combinación | `56` | se aplica `*` a 7 y 8 |
| `"(* 7 8)"` | autoevaluada | `"(* 7 8)"` | entre comillas, el texto es una cadena y no se evalúa |
| `(/ 5 0)` | combinación | error | la división por cero no tiene valor |
| `(define norte 30)` | forma especial | — | liga `norte` a 30 |
| `(define sur 12)` | forma especial | — | liga `sur` a 12 |
| `(- norte sur)` | combinación | `18` | 30 − 12 |
| `(define este sur)` | forma especial | — | `este` pasa a valer lo que vale `sur`, 12 |
| `(define oeste (+ este sur))` | forma especial | — | se evalúa `(+ 12 12)` y `oeste` vale 24 |
| `oeste` | nombre | `24` | el valor ligado |
| `(sur + 4)` | combinación | error | el operador, `sur`, vale 12, que no es un procedimiento |
| `(define op -)` | forma especial | — | `op` pasa a valer el procedimiento de restar |
| `op` | nombre | procedimiento | el valor ligado es un procedimiento |
| `(op norte sur)` | combinación | `18` | `op` vale la resta: 30 − 12 |
| `(if (< oeste norte) norte sur)` | forma especial | `30` | 24 < 30 vale `#t`, y se evalúa `norte` |
| `(if "falso" 1 2)` | forma especial | `1` | la condición es una cadena, y todo lo que no es `#f` cuenta como verdadero |

Tres respuestas merecen una aclaración.

- **El tipo de un `define`.** Un `define` es una forma especial, y su valor no está especificado:
  por eso, en la tabla de valores, cada `define` se evalúa sin pregunta.
- **`(define este sur)`.** No liga `este` al nombre `sur`, sino a su valor en ese momento, 12.
- **`(if "falso" 1 2)`.** Es una trampa: la cadena `"falso"` no es el booleano falso. En Scheme,
  el único valor falso es `#f`; cualquier otro valor, incluida esa cadena, cuenta como verdadero
  (sección 1.6).

### Parte B

Se parte de la expresión y del valor pedido, y se despeja.

- `(+ x (* y 3))` vale 13 cuando x + 3y = 13. Hay muchas soluciones: x = 4 e y = 3; x = 7 e y = 2;
  x = 13 e y = 0. El enunciado no pide una en particular, y la prueba evalúa la expresión con los
  valores elegidos.
- `(= m (* -1 (+ m 2)))` vale `#t` cuando m = −(m + 2), es decir, 2m = −2. La única solución es
  m = −1. Con un valor equivocado, por ejemplo `(define m 1)`, la expresión compara 1 con −3 y la
  prueba falla.
- `(string-append "¡" saludo ", " nombre "!")` vale `"¡Buen día, Ana!"` cuando `saludo` es
  `"Buen día"` y `nombre` es `"Ana"`: lo que está entre `"¡"` y `", "` es el saludo, y lo que está
  entre `", "` y `"!"` es el nombre.

### Parte C

Cada hueco pide primero averiguar qué hace un procedimiento.

- `abs` es el valor absoluto: `(abs -2) ⇒ 2`. `(+ 3 (abs hueco-1))` vale 5 cuando el valor
  absoluto del hueco es 2, así que sirven 2 y −2.
- `expt` es la potencia: `(expt 2 10) ⇒ 1024`. Como `(expt 2 9) ⇒ 512`, que no pasa de 1000, sirve
  cualquier exponente desde 10.
- `"sol"`, el hueco y `"dad"` unidos dan `"soledad"`: el hueco es `"e"`, una cadena. La letra
  sola, `#\e`, es un carácter, y `string-append` no la acepta.
- `gcd` es el máximo común divisor y `number->string` convierte un número en cadena:
  `(number->string 12) ⇒ "12"`. Se necesita un número cuyo máximo común divisor con 36 sea 12. Un
  primer intento, `(define hueco-4 6)`, da `(gcd 36 6) ⇒ 6` y la cadena `"6 lados"`: la prueba
  falla. Sirven 12, 24 o 60, pero no 36, porque `(gcd 36 36) ⇒ 36`.

::: solucion 1-1-02
:::

### Otras soluciones

Las partes B y C admiten otros valores, y la alternativa siguiente elige otros: x = 7 e y = 2,
−2, un exponente calculado como `(* 2 10)`, la cadena armada con `(string #\e)` y 60. Las mismas
pruebas la aceptan, porque comprueban el valor de cada expresión y no los números elegidos.

::: solucion 1-1-02 otros-valores Con otros valores
:::

## Ejercicio 1-1-03 — Autoevaluados, nombres y formas especiales {#ejercicio-1-1-03}

### Parte A

Antes de las expresiones se evaluó `(define lados 6)`.

- `-12`, `2.50`, `"lados"`, `#f` y `#\Z` son datos que se evalúan a sí mismos. El intérprete
  escribe `2.50` como `2.5`, sin el cero final, que no cambia el número.
- `sqrt` es un nombre ligado a un procedimiento: la respuesta es `procedimiento`.
- `lados` es un nombre ligado a 6, mientras que `"lados"` es una cadena: la comilla doble cambia
  todo.
- `ladrillos` no está definido: da el error `variable no definida`.
- `pi` tampoco: R5RS no trae una constante π, aunque otros entornos la definen. Hay que definirla,
  como en el ejercicio 1-1-07.
- `if` es una forma especial, y su nombre solo no es una expresión: no tiene valor y da un error.
  Lo mismo pasa con `define`, `lambda` y `quote`. Esa es una diferencia con `+` o `sqrt`, que son
  nombres de procedimientos y tienen valor.

### Parte B

Un número, una cadena, un carácter y un booleano se evalúan a sí mismos; un símbolo no, porque es un
nombre. Una respuesta posible es `'(42 "hola" #t)`. La lista `'(1 2 3)` tiene tres datos
autoevaluados, pero los tres son números, y `'(42 hola #t)` tiene un símbolo, que no se evalúa a sí
mismo.

### Parte C

La tabla de la sección 1.1 nombra cuatro formas especiales: `define`, `lambda`, `if` y `quote`. Hay
más (`and`, `or`, `cond`, `let`…), que se presentan en las secciones siguientes. `+` y `sqrt` no
están en la lista: son nombres de procedimientos.

::: solucion 1-1-03
:::

## Ejercicio 1-1-04 — Primeros pasos en el intérprete {#ejercicio-1-1-04}

- **Sumas anidadas.** `(+ (+ 1 2) (+ 3 4))` se reduce a `(+ 3 7)`, y vale 10.
  `(+ 10 (+ 20 (+ 30 40)))` se reduce de adentro hacia afuera: `(+ 10 (+ 20 70))`, `(+ 10 90)`, 100.
- **Uno y ningún operando.** `(+ 5) ⇒ 5`: la suma de un solo número es ese número. `(+) ⇒ 0`, el
  elemento neutro de la suma.
- **Una raíz.** `(sqrt 144)` vale `12.0` en el sitio, como en el ejercicio 1-1-01: el intérprete del
  sitio escribe la raíz como un decimal, y `12` sería el entero exacto, otro número.
- **`+` con comilla y sin ella.** Sin comilla, `+` es un nombre y vale un procedimiento: la respuesta
  es `procedimiento`. Con comilla, `'+` es el símbolo `+`, un dato, y el intérprete lo escribe sin
  la comilla: la respuesta es `+`.
- **Una lista citada.** `'(+ 2 3)` es una lista de tres elementos, el símbolo `+` y los números 2 y
  3. La comilla impide que se evalúe como combinación: no vale 5. El intérprete la escribe
  `(+ 2 3)`, sin la comilla, que es parte de la expresión y no del valor.
- **Una constante.** Después de `(define edad 20)`, `edad ⇒ 20` y `(* edad 2) ⇒ 40`. En cambio,
  `'edad` es el símbolo `edad`: la comilla impide buscar su valor.
- **Un procedimiento.** Después de `(define cuadrado (lambda (x) (* x x)))`, `cuadrado` vale un
  procedimiento, y `(cuadrado 7)` se reduce a `(* 7 7)`, que vale 49. La aplicación anidada se
  evalúa de adentro hacia afuera:

  ```text
  (cuadrado (cuadrado 3))
  ⇒ (cuadrado (* 3 3))
  ⇒ (cuadrado 9)
  ⇒ (* 9 9)
  ⇒ 81
  ```

- **Una aplicación citada.** `'(cuadrado 7)` no es una aplicación sino una lista de dos elementos:
  el símbolo `cuadrado` y el número 7.

::: solucion 1-1-04
:::

## Ejercicio 1-1-05 — Una sesión encadenada {#ejercicio-1-1-05}

Conviene calcular primero el valor de cada nombre definido, en el orden de la sesión:

```text
base   = 8
altura = (+ base 4)              = 12
area   = (/ (* base altura) 2)   = (/ 96 2) = 48
lado   = (- altura base)         = 4
```

Con esos valores, cada expresión es una cuenta.

| Expresión | Valor | Por qué |
|---|---|---|
| `altura` | `12` | |
| `area` | `48` | |
| `(+ base altura area)` | `68` | 8 + 12 + 48 |
| `(= area (* base 6))` | `#t` | 48 = 48 |
| `(- altura base base)` | `-4` | 12 − 8 − 8 |
| `(/ base altura)` | `2/3` | la división de enteros da una fracción exacta, simplificada |
| `(if (> area 50) base altura)` | `12` | 48 no es mayor que 50, y se evalúa `altura` |
| `(+ 1 (if (< base altura) base altura))` | `9` | el `if` vale 8, la base, que es la menor |
| `perimetro` | error | el nombre no está definido |
| `(base + altura)` | error | el operador, `base`, vale 8, que no es un procedimiento |
| `(* lado lado)` | `16` | |
| `(* (+ base lado) (- altura lado))` | `96` | 12 por 8 |

La respuesta de `(/ base altura)` se escribe `2/3`, como la escribe el intérprete: es un número, una
fracción exacta, y no `0.6666666666666666`.

::: solucion 1-1-05
:::

## Ejercicio 1-1-06 — Paréntesis que cambian el valor {#ejercicio-1-1-06}

### Parte A

- `48 ⇒ 48`, `(- 15 (* 4 6)) ⇒ (- 15 24) ⇒ -9` y `(* (- 12 5) (+ 1 3)) ⇒ (* 7 4) ⇒ 28`.
- `(> 2.5 2.25)` vale `#t`: 2.5 es mayor, aunque se escriba con menos cifras.
- `(- (if (> 2 5) 4 9) (/ 9 6))`: la condición vale `#f`, así que el `if` vale 9; `(/ 9 6)` es la
  fracción exacta `3/2`; y 9 − 3/2 = `15/2`.
- Las dos últimas difieren en un paréntesis. En la primera, `*` tiene tres operandos:

  ```text
  (* 3 (+ 1 (/ 6 3)) (/ 4 3))
  ⇒ (* 3 (+ 1 2) 4/3)
  ⇒ (* 3 3 4/3)
  ⇒ 12
  ```

  En la segunda, `(/ 4 3)` es el tercer operando de la suma, y `*` tiene dos:

  ```text
  (* 3 (+ 1 (/ 6 3) (/ 4 3)))
  ⇒ (* 3 (+ 1 2 4/3))
  ⇒ (* 3 13/3)
  ⇒ 13
  ```

  Escritas en una sola línea, las dos expresiones se confunden; con la sangría del enunciado, cada
  operando empieza en su propia línea, alineado con los demás, y la diferencia se ve.

### Parte B

`(producto 3 4) ⇒ 12`. En cambio, `(suma-de-cuadrados 2 3)` aplica `producto` a un solo argumento,
`(producto a)`, y `producto` pide dos: el intérprete responde
`✗ cantidad incorrecta de argumentos`. `(total 1 2)` llama a `suma-de-cuadrados`, y falla por la
misma razón. Las dos respuestas son `error`.

El mensaje no dice qué procedimiento recibió mal los argumentos. Para encontrarlo, se prueban las
partes por separado, de la más simple a la más compuesta: `(producto 1 2)` funciona,
`(suma-de-cuadrados 1 2)` falla, y entonces el error está en el cuerpo de `suma-de-cuadrados`.

### Parte C

Se parte de un ejemplo: `(suma-de-cuadrados 2 3)` debe valer 2² + 3² = 4 + 9 = 13. El cuadrado de
`a` es `a` por `a`, es decir, `(producto a a)`. Una corrección apresurada, que confunde el cuadrado
con el doble, sería la del bloque siguiente:

```scheme
(define producto (lambda (a b) (* a b)))
(define suma-de-cuadrados
  (lambda (a b)
    (+ (producto a 2) (producto b 2))))
(suma-de-cuadrados 2 3)
```

Con ella, `(suma-de-cuadrados 2 3)` vale 4 + 6 = 10, y la prueba falla. La corrección es pasarle a
`producto` el mismo número dos veces. Con ella, `(total 1 2)` vale `(+ (producto 1 2) 5)`, es decir,
2 + 5 = 7.

::: solucion 1-1-06
:::

## Ejercicio 1-1-07 — Primer laboratorio {#ejercicio-1-1-07}

### Parte A

Scheme hace aritmética exacta con fracciones y las simplifica: `(+ 1/2 1/3) ⇒ 5/6`,
`(* 2/3 3/4) ⇒ 1/2` (6/12 simplificado), `(/ 1 3) ⇒ 1/3` y `(- 1/4 1/2) ⇒ -1/4`. `(/ 6 3)` vale `2`,
un entero, porque la fracción 6/3 se simplifica. En cambio, `(+ 0.5 1/2)` vale `1.0`: basta un
operando inexacto para que el resultado sea inexacto. La sección 1.2 vuelve sobre esto.

### Parte B

Se elige un número de siete cifras, por ejemplo 1234567. `numero-mas-grande` es su cuadrado, y se
escribe como una cuenta: `(* numero-grande numero-grande)`, que vale `1524155677489`. Los enteros
de Scheme no tienen un tope: el resultado es exacto, con todas sus cifras. Un primer intento como
`(define numero-mas-grande (* numero-grande 2))` calcula el doble y no el cuadrado, y la prueba lo
detecta. Para `uno-mayor` sirve cualquier cuenta que dé más, por ejemplo
`(* 2 numero-mas-grande)`.

### Parte C

Se parte de los datos: el diámetro es 10, así que el radio es 5, y la altura es 20.

- Cada tapa es un círculo de área π r² = 25π; las dos juntas, 50π ≈ 157.08.
- El lateral, desenrollado, es un rectángulo: su ancho es el perímetro de la tapa, π d = 10π, y su
  alto es la altura. Su área es 200π ≈ 628.32.

Un primer intento que olvida las tapas, `(define superficie (* pi diametro altura))`, vale
`628.3185307179587`, y la prueba lo rechaza. La superficie completa es 250π ≈ 785.40, la suma de
las dos partes. El bloque siguiente calcula cada parte por separado y después la suma:

```scheme
(define pi 3.141592653589793)
(define diametro 10)
(define altura 20)
(* 2 pi (/ diametro 2) (/ diametro 2))
(* pi diametro altura)
(define superficie
  (+ (* 2 pi (/ diametro 2) (/ diametro 2))
     (* pi diametro altura)))
superficie
```

### Parte D

- `(+ 1 2` es un error de **sintaxis**: falta cerrar un paréntesis, y el intérprete no llega a leer
  la forma (responde `falta cerrar un paréntesis o unas comillas`).
- `(/ 10 0)` es un error de **ejecución**: la forma se lee bien, pero la división falla al evaluarla.
- `(define area-del-cuadrado (* lado 4))` es un error **lógico**: no hay ningún aviso, pero
  `(* lado 4)` es el perímetro del cuadrado, no su área.
- La superficie con `(define diametro -4)` también es un error **lógico**: vale
  `-226.1946710584651`, un número sin sentido para un cilindro. La fórmula solo sirve para
  diámetros y alturas positivos, y el programa no lo controla.

::: solucion 1-1-07
:::

### Otras soluciones

La alternativa escribe el número grande como una potencia, `(expt 10 7)`, y su cuadrado con
`expt`; `uno-mayor` suma 1. La superficie sale de sacar factor común: 2π r² + π d h = π d (r + h),
porque 2r = d. Así queda `(* pi diametro (+ (/ diametro 2) altura))`, que vale lo mismo, 250π.

::: solucion 1-1-07 con-potencias Con potencias
:::

## Ejercicio 1-1-08 — Números grandes con cifras sueltas {#ejercicio-1-1-08}

**Desde un caso chico.** El ejemplo del enunciado ya muestra la idea: 23 no se puede escribir, pero
sí 4 · 5 + 3, y cada uno de esos números es una cifra. Lo mismo vale para cualquier número: hay que
encontrar una cuenta que llegue a él usando solo números de 0 a 9.

**Un primer intento.** El número 246 se lee como 2 centenas, 4 decenas y 6 unidades:

```scheme
(+ (* 2 100) (* 4 10) 6)
```

El valor es el correcto, y **Verificar** lo daría por bueno, pero la expresión no respeta la regla:
`100` y `10` tienen más de una cifra. Verificar compara valores; no lee el texto de la expresión.

**Cómo se escribe el diez.** El 10 es la pieza que falta, y se arma con dos cifras: `(* 2 5)`, o
`(+ 9 1)`. Con el diez, la centena es `(* (* 2 5) (* 2 5))`, y la lectura por cifras queda así:

```scheme
(+ (* 2 (* 2 5) (* 2 5))
   (* 4 (* 2 5))
   6)
```

La primera línea vale 2 · 10 · 10 = 200, la segunda 4 · 10 = 40, y la suma da 246. La sangría pone
los tres sumandos en una columna, como en la solución del ejercicio 1-1-01. Con el mismo método,
1000 es diez por diez por diez, y 365 es 3 centenas, 6 decenas y 5 unidades.

**Lo que Verificar no ve.** Las pruebas comprueban que `numero-1` valga 246, `numero-2` valga 1000
y `numero-3` valga 365. No pueden comprobar que no haya números de varias cifras: `(define numero-1
246)` también las pasa. Hay que releer la expresión antes de darla por resuelta.

::: solucion 1-1-08
:::

### Otras soluciones

Hay infinitas expresiones para cada número. La alternativa no lee el número por cifras, sino que lo
descompone en factores. 246 es 6 · 41, y 41 es 5 · 8 + 1; 1000 es 8 · 125, es decir, 8 · 5 · 5 · 5;
y 365 es 5 · 73, con 73 = 8 · 9 + 1. Las expresiones salen más cortas, porque la multiplicación
acepta más de dos operandos. Para un número primo, como 197, no hay factores que ayuden: se resta
o se suma algo a un número que sí los tenga, como en 197 = 8 · 5 · 5 − 3.

::: solucion 1-1-08 con-factores Con factores
:::
