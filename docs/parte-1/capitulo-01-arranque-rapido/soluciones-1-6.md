---
search: false
---

# Soluciones de la sección 1.6

Soluciones de los ejercicios de la sección «[1.6 Condicionales](./seccion-1-6.md)» del [capítulo 1](./index.md): los
cincuenta y cuatro de la [práctica](./practica-1-6.md), primero los cuatro marcados con ★. Cada
bloque de solución tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio.

Un procedimiento con condicionales se resuelve casi siempre con los mismos pasos:

1. **ejemplos primero:** escribir llamadas concretas, una por caso, y calcular a mano su valor;
2. **los casos:** decir con palabras qué casos hay y cómo se reconoce cada uno; cada caso será una
   rama de un `if` o una cláusula de un `cond`;
3. **los bordes:** agregar ejemplos en los límites entre casos (el 0, el valor donde cambia un
   tramo, dos datos iguales), y decidir a qué caso pertenece cada borde;
4. **el código:** una cláusula por caso, en un orden que no deje ninguna cláusula sin alcanzar;
5. **probar:** ejecutar los ejemplos, bordes incluidos.

## Ejercicio 1-6-01 — ¿Es múltiplo? {#ejercicio-1-6-01}

**Ejemplos primero.** 9 es múltiplo de 3, porque 9 = 3·3; 10 no lo es; 0 sí, porque 0 = 3·0; y -6
también, porque -6 = 3·(-2). Un entero es múltiplo de 3 cuando la división por 3 no deja resto.

**El resto.** `remainder` da el resto de la división entera (sección 1.2): `(remainder 9 3) ⇒ 0` y
`(remainder 10 3) ⇒ 1`. El predicado pregunta si ese resto es 0, y `=` ya devuelve `#t` o `#f`:

```scheme
(define (multiplo-de-3? n)
  (if (= (remainder n 3) 0) #t #f))
(multiplo-de-3? 9)
(multiplo-de-3? 10)
```

Funciona, pero el `if` sobra: si la condición vale `#t`, el `if` vale `#t`, y si vale `#f`, vale
`#f`. El `if` devuelve lo mismo que su condición, y el cuerpo puede ser la condición sola.

**Dos argumentos, y su orden.** `multiplo?` generaliza el 3 a un parámetro `b`. La pregunta
«¿`a` es múltiplo de `b`?» es «¿`b` divide a `a`?», y el resto que importa es el de `a` dividido
por `b`. Un primer intento los da vuelta:

```scheme
(define (multiplo? a b)
  (= (remainder b a) 0))
(multiplo? 12 4)
(multiplo? 4 12)
```

`(multiplo? 12 4)` vale `#f` y `(multiplo? 4 12)` vale `#t`: responde «¿`b` es múltiplo de `a`?».
Las dos lecturas son razonables, y por eso el enunciado fija el orden con un ejemplo. Es un
**contrato**: lo que el procedimiento promete a quien lo llama. La fuente cambia el orden entre dos
versiones de la guía, y el capítulo 2 vuelve sobre los contratos.

**Ambigüedades.**

- Con `b` igual a 0, `remainder` da un error de división por cero. El enunciado lo excluye. En
  matemática, solo el 0 es múltiplo de 0; una versión que lo contemple necesita un `if` antes de
  dividir, como `reciproco` en la sección.
- Con negativos, `remainder` conserva el signo del dividendo, `(remainder -15 4) ⇒ -3`, pero si el
  resto es 0 lo es con cualquier signo: la pregunta `(= … 0)` no se ve afectada.

::: solucion 1-6-01
:::

### Otras soluciones

`multiplo-de-3?` es un caso particular de `multiplo?`, y se puede **derivar** de él, definiendo
`multiplo?` primero: `(define (multiplo-de-3? n) (multiplo? n 3))`. Así, si `multiplo?` cambia,
`multiplo-de-3?` cambia con él. `modulo` en lugar de `remainder` da lo mismo, porque los dos dan 0
en los mismos casos; `(zero? x)` es otra manera de escribir `(= x 0)`.

El ejercicio 1-6-36 usa `multiplo?`, y el capítulo 2 lo retoma.

## Ejercicio 1-6-02 — Cuadrados de los dos mayores {#ejercicio-1-6-02}

**Ejemplos primero.** De 1, 2 y 3, los dos mayores son 2 y 3, y la suma de sus cuadrados es
4 + 9 = 13; con 3, 2 y 1 es lo mismo, y con 2, 1 y 3 también. El orden de los argumentos no importa:
importa cuál es el **menor**, que es el que queda afuera.

**Los casos.** Hay tres casos, según cuál de los tres es el menor: si es `a`, se suman los cuadrados
de `b` y `c`; si es `b`, los de `a` y `c`; si no, los de `a` y `b`. Dos auxiliares hacen el resto:
`cuadrado`, de la sección 1.5, y `suma-de-cuadrados`, que suma los cuadrados de dos números.

**Un primer intento** pregunta con `<` si `a` es menor que los otros dos:

```scheme
(define (cuadrado x) (* x x))
(define (suma-de-cuadrados x y) (+ (cuadrado x) (cuadrado y)))
(define (suma-de-cuadrados-de-los-mayores a b c)
  (cond ((and (< a b) (< a c)) (suma-de-cuadrados b c))
        ((and (< b a) (< b c)) (suma-de-cuadrados a c))
        (else (suma-de-cuadrados a b))))
(suma-de-cuadrados-de-los-mayores 1 2 3)
(suma-de-cuadrados-de-los-mayores 1 1 5)
```

Con 1, 2 y 3 da 13. Con 1, 1 y 5 da 2, y debería dar 1 + 25 = 26. Hay dos menores iguales: `a` no es
**estrictamente** menor que `b`, y `b` no lo es que `a`, así que las dos primeras cláusulas fallan
y el `else` suma los cuadrados de `a` y `b`, los dos menores. El caso «el menor es `a`» tiene que
incluir el empate: `(<= a b)`. Con `<=` en las cuatro comparaciones, 1, 1 y 5 entra por la primera
cláusula y da 26. Los empates son los bordes de este problema, y por eso las pruebas los incluyen.

**Negativos.** Con -3, -1 y -2, los dos mayores son -1 y -2, y la suma es 1 + 4 = 5. «Los dos
mayores» se refiere a los números, no a sus cuadrados: el cuadrado de -3, que es 9, no entra.

::: solucion 1-6-02
:::

### Otras soluciones

La suma de los cuadrados de los dos mayores es la suma de los tres cuadrados menos el cuadrado del
menor. `min` da el menor sin ninguna pregunta, y el procedimiento queda sin condicionales: una
fórmula en lugar de casos. Funciona con empates, porque si hay dos menores iguales se resta uno solo
de ellos, y con negativos, porque `min` elige por el número y no por su cuadrado.

::: solucion 1-6-02 restando-el-menor Restando el cuadrado del menor
:::

## Ejercicio 1-6-03 — Signo {#ejercicio-1-6-03}

**Ejemplos primero.** `(signo -7) ⇒ -1`, `(signo 0) ⇒ 0` y `(signo 42) ⇒ 1`. Hay tres casos, que
se reconocen comparando con 0: negativo, cero y positivo.

**Con `cond`.** Una cláusula por caso, y el último va al `else`: si el número no es negativo ni
cero, es positivo. *The Scheme Programming Language* lo escribe también **sin `else`**, con una
condición en cada cláusula:

```scheme
(define (signo x)
  (cond ((< x 0) -1)
        ((> x 0) 1)))
(signo -7)
(signo 42)
(list (signo 0))
```

Esta versión olvida el cero: con 0 ninguna condición es verdadera, y el valor no está especificado.
El sitio no escribe nada, y dentro de una lista muestra `(#<unspecified>)`; Verificar marca ✘ la
prueba del 0. Con las tres condiciones, `(< x 0)`, `(= x 0)` y `(> x 0)`, la versión sin `else` es
correcta, y deja escrito cada caso; con `else`, la última condición se sobreentiende.

**Exacto o inexacto.** El resultado es siempre -1, 0 o 1 exactos, aunque el argumento sea
inexacto: `(signo 0.001) ⇒ 1`. Es una decisión del enunciado; otra versión podría devolver `1.0`.

::: solucion 1-6-03
:::

### Otras soluciones

Con `if` anidados, como lo escribe también *The Scheme Programming Language*: el primer `if`
separa los negativos, y el anidado separa los positivos del cero. Es la misma decisión, y la
traducción entre las dos formas es la regla de la sección: cada condición del `if` anidado pasa a
ser una cláusula.

::: solucion 1-6-03 con-if Con if anidados
:::

## Ejercicio 1-6-04 — O exclusivo y una palabra censurada {#ejercicio-1-6-04}

### Parte A

**Ejemplos primero.** La tabla del o exclusivo tiene cuatro filas, una por combinación:

| `a` | `b` | `(o-exclusivo a b)` |
|---|---|---|
| `#t` | `#t` | `#f` |
| `#t` | `#f` | `#t` |
| `#f` | `#t` | `#t` |
| `#f` | `#f` | `#f` |

**Un primer intento** con `or` acierta tres filas de cuatro: `(or #t #t)` vale `#t`, y el o
exclusivo vale `#f`. La diferencia con el «o» común es justamente esa fila.

**Los casos.** Si `a` es verdadero, el resultado es verdadero solo si `b` no lo es: `(not b)`. Si
`a` es falso, el resultado es `b` mismo. Un `if` sobre `a` lo dice: `(if a (not b) b)`. Las cuatro
filas de la tabla se recorren así: con `a` en `#t`, el `if` vale `(not b)`, que da las dos primeras
filas; con `a` en `#f`, vale `b`, que da las dos últimas.

### Parte B

**Ejemplos primero.** `"rayos"` tiene cinco letras, y `(censurada "rayos") ⇒ "*****"`;
`"mate"` no está prohibida, y queda igual.

**Buscar en la lista.** La pregunta «¿la palabra es una de las prohibidas?» es una búsqueda en una
lista. Un primer intento usa `memq`:

```scheme
(define prohibidas '("caramba" "rayos" "recorcholis"))
(memq "rayos" prohibidas)
(memv "rayos" prohibidas)
(member "rayos" prohibidas)
```

En el sitio, `memq` y `memv` responden `#f`: R5RS no garantiza que dos cadenas con el mismo texto
sean `eq?` ni `eqv?`. En DrRacket, dos literales iguales son el mismo objeto, y los dos encuentran
la palabra; pero no encuentran una armada en el momento, como `(string-append "ra" "yos")`.
`member` compara con `equal?`, y encuentra la palabra en los dos intérpretes: devuelve la cola
`("rayos" "recorcholis")`, que como condición cuenta como verdadera. Para cadenas, siempre
`member`. Verificar corre en el sitio, y marca ✘ una solución con `memq` o `memv`.

**Los asteriscos.** `make-string` arma una cadena de un largo dado repitiendo un carácter, y el
largo es el de la palabra: `(make-string (string-length palabra) #\*)`.

**Ambigüedad.** `"Rayos"`, con mayúscula, no está en la lista, y pasa sin censura. Si se quisiera
censurarla, habría que comparar sin distinguir mayúsculas, con `string-ci=?`, que no usa `member`.

::: solucion 1-6-04
:::

### Otras soluciones

El o exclusivo también se escribe como «uno u otro, pero no los dos»:
`(and (or a b) (not (and a b)))`. Para dos booleanos hay una versión más corta: el o exclusivo es
verdadero cuando `a` y `b` son **distintos**, `(not (eq? a b))`.

La búsqueda sin `member` compara la palabra con cada prohibida, con `string=?`, y une las tres
preguntas con `or`. Es más larga, y depende de que la lista tenga exactamente tres palabras; con
`member`, la lista puede crecer sin tocar el procedimiento.

::: solucion 1-6-04 con-and-y-or Con and, or y string=?
:::

## Ejercicio 1-6-05 — Predecir condicionales {#ejercicio-1-6-05}

`a` vale 4 y `b` vale `(+ a 2)`, que es 6: `define` evalúa la expresión en el momento, y `b` queda
ligado a 6.

| Expresión | Valor | Por qué |
|---|---|---|
| `(if (and (> b a) (< b (* a b))) b a)` | `6` | 6 > 4 y 6 < 24: la condición vale `#t`, y el `if` vale `b` |
| `(cond ((= a 4) 'cuatro) ((= b 4) (+ 6 7 a)) (else 25))` | `cuatro` | la primera condición ya es verdadera |
| `(+ 2 (if (> b a) b a))` | `8` | el `if` vale 6, el mayor |
| `(* (cond ((> a b) a) ((< a b) b) (else -1)) (+ a 1))` | `30` | el `cond` vale `b`, 6, y se multiplica por 5 |
| `((if (< a b) + -) a b)` | `10` | el `if` vale el procedimiento `+`, que se aplica a 4 y 6 |
| `(and (> a 10) (car '()))` | `#f` | `and` se detiene en el primer `#f`, y no evalúa el `car` |
| `(or (> a 10) (car '()))` | error | el primer operando es `#f`, así que `or` evalúa el segundo, y `(car '())` falla |
| `(if (= a 0) (/ b a) (/ a b))` | `2/3` | `a` no es 0: se evalúa solo la alternativa, 4/6 |
| `(and a b)` | `6` | 4 y 6 cuentan como verdaderos, y `and` devuelve el último |
| `(or (< a 0) (> b 100))` | `#f` | los dos son `#f` |
| `((lambda (x) (if (> x 0) x (- x))) (- a b))` | `2` | el argumento es -2, y el `lambda` es el valor absoluto |
| `(if b 'verdadero 'falso)` | `verdadero` | `b` vale 6, que no es `#f` |

Las filas 6 y 7 son la diferencia entre `and` y `or` con el mismo primer operando falso: `and` ya
conoce la respuesta, y `or` todavía no. La fila 8 tiene una división por cero en la consecuencia,
que no se evalúa, porque la condición es falsa.

| Expresión | Valor | Por qué |
|---|---|---|
| `(or (null? '()) (null? '(ceibo)))` | `#t` | la primera pregunta ya es verdadera, y `or` no hace la segunda |
| `(or (null? '(ceibo)) (null? '(tala ombu)))` | `#f` | ninguna de las dos listas es vacía |
| `(or (null? (cdr '(ceibo))) (car '()))` | `#t` | el cdr de una lista de un elemento es `()`, y el `car` no se evalúa |

**Las filas 13 a 15.** `or` pregunta si **alguna** de sus partes es verdadera, de izquierda a
derecha, y se detiene en la primera que lo es. En la 13 basta la primera; en la 14 hace las dos y
ninguna sirve. La 15 junta las dos ideas: la primera pregunta es verdadera, aunque no lo parezca a
primera vista, y por eso el `(car '())` que daría un error queda sin evaluar, como en la fila 7 pero
al revés.

::: solucion 1-6-05
:::

## Ejercicio 1-6-06 — Predecir con cadenas y caracteres {#ejercicio-1-6-06}

| Expresión | Valor | Por qué |
|---|---|---|
| `(make-string 3 #\z)` | `"zzz"` | tres veces el carácter `z` |
| `(string-length (make-string 4 #\-))` | `4` | la cadena tiene los cuatro guiones |
| `(if (char=? #\a (string-ref "casa" 1)) 'si 'no)` | `si` | las posiciones empiezan en 0: la 1 es la `a` |
| `(if (string=? "Mate" "mate") 'iguales 'distintas)` | `distintas` | `string=?` distingue mayúsculas |
| `(cond ((char<? #\m #\g) 'antes) ((char=? #\m #\g) 'igual) (else 'despues))` | `despues` | la `m` va después de la `g` |
| `((if (string? "7") string-length string->number) "7")` | `1` | el `if` elige `string-length`, y la cadena `"7"` tiene un carácter |
| `(string-append (if (> 2 1) "si" "no") (make-string 2 #\!))` | `"si!!"` | el `if` vale `"si"`, y se le pegan dos signos |
| `(string-ref "hola" 4)` | error | `"hola"` tiene las posiciones 0 a 3 |
| `((if (char<? #\a #\b) char-upcase char-downcase) #\q)` | `#\Q` | el `if` elige `char-upcase` |
| `(substring (make-string 5 #\o) 1 3)` | `"oo"` | de la posición 1 a la 3, sin incluirla: dos caracteres |
| `(string #\a (if #f #\b #\c))` | `"ac"` | el `if` vale `#\c` |
| `(if (string=? "" (make-string 0 #\x)) 'vacia 'no-vacia)` | `vacia` | una cadena de largo 0 es la cadena vacía, sea cual sea el carácter |

La fila 6 elige un procedimiento con un `if`, como el valor absoluto de la sección. Si `"7"` no
fuera una cadena, el `if` elegiría `string->number`; pero entonces el argumento no podría ser una
cadena, y daría un error: el ejemplo muestra la forma, no un uso razonable.

::: solucion 1-6-06
:::

## Ejercicio 1-6-07 — Un operador elegido por un if {#ejercicio-1-6-07}

### Parte A

`a-mas-abs-b` elige el operador según el signo de `b`: si `b` es positivo, suma; si no, resta. Restar
un número negativo es sumar su valor absoluto: a − (−4) = a + 4.

| Expresión | Valor | Por qué |
|---|---|---|
| `(a-mas-abs-b 3 4)` | `7` | 4 > 0: `(+ 3 4)` |
| `(a-mas-abs-b 3 -4)` | `7` | -4 no es positivo: `(- 3 -4)` |
| `(a-mas-abs-b -3 0)` | `-3` | 0 no es positivo: `(- -3 0)`, y restar 0 no cambia nada |
| `(a-mas-abs-b 10 -1/2)` | `21/2` | `(- 10 -1/2)`, exacto |
| `(if (> -4 0) + -)` | procedimiento | el `if` vale `-`, el procedimiento de restar |

La traza de la segunda llamada muestra el paso en que el `if` se reemplaza por un procedimiento:

```text
(a-mas-abs-b 3 -4)
⇒ ((if (> -4 0) + -) 3 -4)
⇒ ((if #f + -) 3 -4)
⇒ (- 3 -4)
⇒ 7
```

Es el ejercicio 1.4 de *Structure and Interpretation of Computer Programs*: el operador de una
combinación es una expresión como cualquier otra, y se evalúa antes de aplicarse.

### Parte B

a − |b| es la operación contraria: si `b` es positivo, se resta; si no, se suma, porque restar
|−4| es sumar −4. Basta con dar vuelta los dos operadores del `if`: `(if (> b 0) - +)`.

### Parte C

Describir **qué** calcula un procedimiento es decir qué relación hay entre los argumentos y el
resultado, sin contar los pasos. «Si a es menor que b toma a, y si no toma b, y lo multiplica por c»
cuenta cómo; «el menor de a y b, multiplicado por c» dice qué. Para encontrar la frase conviene
probar con números: `(misterio-1 2 5 10)` elige 2, el menor, y vale 20; `(misterio-1 5 2 10)` vale
lo mismo. La frase es «el menor de a y b por c»; la del mayor sería la de un `if` con `>`.

`misterio-2` elige el operador, como `a-mas-abs-b`, pero lo aplica a un solo argumento. `(- x)` es
el opuesto, y `(+ x)` es el mismo x. Con x negativo se toma el opuesto, que es positivo; con x
positivo o cero, x queda igual. `(misterio-2 -4)` y `(misterio-2 4)` valen 4: es el valor
absoluto. «El opuesto de x» describe solo una de las dos ramas.

Una buena descripción permite usar el procedimiento sin leer su cuerpo. Es lo que la sección 1.5
pedía del nombre: `misterio-1` se llamaría mejor `menor-por`, y `misterio-2`, `valor-absoluto`.

::: solucion 1-6-07
:::

## Ejercicio 1-6-08 — Lo que no es #f {#ejercicio-1-6-08}

### Parte A

| Expresión | Valor | Por qué |
|---|---|---|
| `(cond ('falso 'primera) (else 'segunda))` | `primera` | la condición es el símbolo `falso`, que no es `#f` |
| `(cond ((eq? 'a 'b) 1) ('b 2) (else 3))` | `2` | la primera vale `#f`; la segunda, el símbolo `b`, cuenta como verdadera |
| `(if 'nada 'si 'no)` | `si` | `nada` es un símbolo, no `#f` |
| `(cond (#f 1) ('() 2) (else 3))` | `2` | la lista vacía cuenta como verdadera |
| `(or 'pera 'manzana)` | `pera` | el primer valor que no es `#f` |
| `(cond ((> 3 5)) ((+ 2 3)) (else 'nada))` | `5` | una cláusula sin expresión vale lo que vale su condición |
| `(es-fruta? 'manzana)` | `#t` | ver abajo |
| `(es-fruta? 'pera)` | `#f` | ver abajo |

El nombre de un símbolo no cambia lo que es: `'falso` es un símbolo, y solo `#f` es falso.

**El predicado que no funciona.** `es-fruta?` quiere decir «`x` es manzana, o pera, o banana», pero
`(or 'manzana 'pera 'banana)` no es una pregunta: es una expresión que vale el primer valor
verdadero, `manzana`. El cuerpo es entonces `(eq? x 'manzana)`, y solo reconoce manzanas:

```text
(es-fruta? 'pera)
⇒ (eq? 'pera (or 'manzana 'pera 'banana))
⇒ (eq? 'pera 'manzana)
⇒ #f
```

En castellano, «es manzana o pera» reparte el «es» entre las dos palabras. En Scheme, `or` combina
valores, y la comparación hay que escribirla en cada uno.

### Parte B

La pregunta correcta compara `x` con cada fruta y une las comparaciones con `or`:
`(or (eq? x 'manzana) (eq? x 'pera) (eq? x 'banana))`. Cada `eq?` devuelve `#t` o `#f`, y `or`
devuelve el primer `#t`, o `#f` si no hay ninguno.

::: solucion 1-6-08
:::

### Otras soluciones

La pregunta «¿`x` es uno de estos?» es una búsqueda en una lista, y `memq` la hace con símbolos. Su
resultado es la cola o `#f`, y el `if` lo convierte en `#t` o `#f`, que es lo que promete un nombre
terminado en `?`. Agregar una fruta es agregar un símbolo a la lista.

::: solucion 1-6-08 con-memq Con memq
:::

## Ejercicio 1-6-09 — Completar and y or {#ejercicio-1-6-09}

| Expresión | Hueco | Por qué |
|---|---|---|
| `(or hueco-1 'segundo) ⇒ segundo` | `#f` | para que `or` siga hasta el segundo, el primero tiene que ser falso, y solo `#f` lo es |
| `(and hueco-2 'segundo) ⇒ segundo` | cualquier valor salvo `#f`, como `#t` | `and` sigue mientras los valores son verdaderos, y devuelve el último |
| `(or (and hueco-3 'a) 'b) ⇒ b` | `#f` | el `and` tiene que valer `#f`, para que `or` siga hasta `'b`; como `'a` es verdadero, el hueco es `#f` |
| `(or (and 'x hueco-4) 'y) ⇒ z` | `'z` | el valor del `and` es el del hueco, y `or` lo devuelve si no es `#f` |
| `(if (or (> 1 2) (and hueco-5 (< 1 2))) …) ⇒ verdadera` | cualquier valor salvo `#f` | `(> 1 2)` es falso, así que el `and` tiene que ser verdadero |
| `(and (or #f hueco-6) (= hueco-6 7)) ⇒ #t` | `7` | el `=` obliga a que valga 7, y 7 hace verdadero al `or` |
| `(or hueco-7 (car '())) ⇒ 5` | `5` | el `or` no debe llegar al `car`, así que el hueco es verdadero, y su valor es la respuesta |
| `(and hueco-8 (car '())) ⇒ #f` | `#f` | el `and` no debe llegar al `car`: el hueco es falso |

Las filas 7 y 8 usan el cortocircuito: el hueco decide si se llega a evaluar `(car '())`, que daría
un error. En la fila 6, un hueco no numérico haría fallar `=` con un error de tipo, aunque el `or`
fuera verdadero.

| Expresión | Hueco | Por qué |
|---|---|---|
| `(and (symbol? hueco-9) (eq? hueco-9 'ceibo)) ⇒ #t` | `'ceibo` | el único símbolo que es `eq?` a `ceibo` |
| `(and (pair? hueco-10) (eq? (car hueco-10) (cdr hueco-10))) ⇒ #t` | `'(tala . tala)` | un par cuyo car y cdr son el mismo símbolo |

**Las filas 9 y 10.** El libro *The Little Schemer* hace la pregunta al revés: da una expresión con
`and` y pide un ejemplo en que sea verdadera. Para eso las dos partes tienen que serlo. En la 10, el
`pair?` va primero por una razón: si el hueco no fuera un par, `and` se detendría ahí, y el `car`
no llegaría a fallar. `'(tala tala)` no sirve: su cdr es la lista `(tala)`, no el símbolo.

**`and` y `or` como abreviaturas de `cond`.** Las dos formas se pueden escribir con `cond`, y así se
ve por qué no siempre evalúan su segunda parte:

```scheme sin-ejecutar
(and a b)  ≡  (cond (a b) (else #f))
(or a b)   ≡  (cond (a a) (else b))
```

En el `and`, si `a` es falso, se elige el `else`, y `b` no se mira. En el `or`, si `a` es verdadero,
el valor es `a`, y tampoco se mira `b`. (El `or` con `cond` evalúa `a` dos veces; el `or` de verdad,
una sola, pero el resultado es el mismo.) El ejercicio 1-7-17 hace la misma traducción con `if`,
y usa `let` para no evaluar dos veces la primera parte.

**La pregunta 11.** El `if` tiene que elegir la división solo cuando `b` no es 0. La condición más
directa es `(not (= b 0))`, que se puede escribir también `(not (zero? b))` o, sin `not`,
`(or (< b 0) (> b 0))`, como en la alternativa. Hay otras que evitan la división por cero pero no
sirven: `(> b 0)` deja sin cociente a los divisores negativos, y `#f` no divide nunca. El enunciado
pide las dos cosas, no dividir por cero y dividir siempre que se pueda, y las pruebas comprueban las
dos con un divisor negativo y un dividendo 0. Las ramas invertidas,
`(if (= b 0) (/ a b) 'sin-valor)`, dividen justo cuando no deben.

::: solucion 1-6-09
:::

### Otras soluciones

La misma respuesta para los diez huecos, y la condición de `proporcion` escrita sin `not`.

::: solucion 1-6-09 con-or Con or en lugar de not
:::

## Ejercicio 1-6-10 — Comparar dos números {#ejercicio-1-6-10}

**Ejemplos primero.** `(comparacion 3 8) ⇒ -1`, `(comparacion 8 8) ⇒ 0` y `(comparacion 8 3) ⇒ 1`.
Tres casos, y un `if` decide entre dos: hacen falta dos `if`, uno dentro del otro.

**Un primer intento** con un solo `if` olvida el caso del medio:

```scheme
(define (comparacion a b)
  (if (< a b) -1 1))
(comparacion 3 8)
(comparacion 8 8)
```

Con dos números iguales da 1. El caso «iguales» necesita su propia pregunta, en la alternativa del
primer `if`: si `a` no es menor, puede ser igual o mayor.

**Con `cond`.** `comparacion-2` escribe los tres casos al mismo nivel, y el último en el `else`. Es
la traducción de la sección: cada condición del `if` anidado pasa a ser una cláusula.

**Exactos e inexactos.** `(comparacion 1/2 0.5) ⇒ 0`, porque `=` compara el valor numérico, aunque
uno sea exacto y el otro no.

**Lo que Verificar no ve.** Las pruebas comparan valores: una `comparacion` escrita con `cond` también
las pasa. Que una use `if` y la otra `cond` lo controla quien resuelve.

::: solucion 1-6-10
:::

## Ejercicio 1-6-11 — Clasificar letras {#ejercicio-1-6-11}

**`vocal?`.** Con `case`, las cinco vocales van en la lista de datos de una cláusula, y todo lo
demás al `else`. Un primer intento compara el carácter tal cual:

```scheme
(define (vocal? c)
  (case c
    ((#\a #\e #\i #\o #\u) #t)
    (else #f)))
(vocal? #\e)
(vocal? #\E)
```

`#\E` no está en la lista, y da `#f`. Se podrían agregar las cinco mayúsculas, pero el enunciado pide
otra cosa: pasar el carácter a minúscula con `char-downcase` antes de comparar, y usar ese valor como
clave del `case`. La clave es una expresión, y se evalúa una vez.

**`consonante?`.** La primera idea es «lo que no es vocal», `(not (vocal? c))`. Pero un dígito o un
signo tampoco es vocal, y no es consonante: `#\7` daría `#t`. Una consonante es una **letra** que no
es vocal, y las dos condiciones se unen con `and`: `(and (char-alphabetic? c) (not (vocal? c)))`.
La `ñ` es una letra para `char-alphabetic?`, y no es vocal: es consonante.

**`empieza-con-vocal?`.** Se aplica `vocal?` al primer carácter, `(string-ref palabra 0)`. Pero la
cadena vacía no tiene primer carácter:

```scheme
(define (vocal? c)
  (case (char-downcase c)
    ((#\a #\e #\i #\o #\u) #t)
    (else #f)))
(define (empieza-con-vocal? palabra)
  (vocal? (string-ref palabra 0)))
(empieza-con-vocal? "arbol")
(empieza-con-vocal? "")
```

El intérprete responde `✗ valor fuera de rango: 0`. Un `and` protege el `string-ref`: primero
pregunta si la cadena tiene algún carácter, y solo entonces mira el primero.

**Ambigüedad.** Las vocales con tilde, como `á`, no están en la lista, y `vocal?` responde `#f`;
`consonante?` responde `#t`, porque `á` es una letra. El enunciado pide vocales sin tilde. Para
contemplarlas, se agregan a la lista del `case`.

**Lo que Verificar no ve.** Las pruebas comparan valores: un `vocal?` escrito con `cond` y `memv`,
o con las diez vocales en la lista del `case` y sin `char-downcase`, también las pasa. Que se use
`case` con `char-downcase` lo controla quien resuelve.

::: solucion 1-6-11
:::

## Ejercicio 1-6-12 — Raíces de una cuadrática {#ejercicio-1-6-12}

**Ejemplos primero.** x² − 3x + 2 = (x − 2)(x − 1), y sus raíces son 2 y 1. El discriminante es
(−3)² − 4·1·2 = 1. x² + 2x + 5 tiene discriminante 4 − 20 = −16, negativo: no tiene raíces reales.

**El discriminante** es una fórmula, sin casos: `(- (* b b) (* 4 a c))`.

**Los casos.** Si el discriminante es negativo, no hay raíces reales, y el resultado es `#f`. Si no,
las dos raíces van en un par, con `cons`. Un primer intento sin la pregunta aplica la fórmula
siempre:

```scheme
(define (raices a b c)
  (cons (/ (+ (- b) (sqrt (- (* b b) (* 4 a c)))) (* 2 a))
        (/ (- (- b) (sqrt (- (* b b) (* 4 a c)))) (* 2 a))))
(raices 1 -3 2)
(raices 1 2 5)
```

Con x² + 2x + 5, el sitio responde `(+nan.0 . +nan.0)`: la raíz cuadrada de un negativo es
`+nan.0`, «no es un número» (sección 1.2). DrRacket, en cambio, calcula raíces complejas, y responde
`(-1+2i . -1-2i)`. La pregunta por el signo del discriminante hace que el resultado sea el mismo en
los dos intérpretes: `#f`.

**El cuerpo.** El discriminante se calcula tres veces: en la pregunta y en cada raíz. La sección 1.7
presenta `let`, que le da un nombre local y lo calcula una sola vez. Las raíces son inexactas,
porque `sqrt` lo es en el sitio, aun cuando el discriminante es un cuadrado perfecto: por eso las
pruebas usan `probar-aprox`.

**Ambigüedades.**

- **El orden del par.** `x1` lleva la raíz con `+`. Si `a` es negativo, `x1` es la **menor**: con
  −x² + x + 6, `x1` es −2 y `x2` es 3. El enunciado fija la fórmula, no el orden de los valores.
- **La raíz doble.** Con discriminante 0, las dos raíces son iguales, y el par las repite: `(1.0 . 1.0)`.
- **`a` igual a 0.** La ecuación es lineal, y la fórmula divide por cero. El enunciado lo excluye.

::: solucion 1-6-12
:::

## Ejercicio 1-6-13 — Un polinomio rectificado {#ejercicio-1-6-13}

**Ejemplos primero.** p(0) = −7, negativo: el rectificado vale 0. p(2) = 48 − 16 + 2 − 7 = 27, que
queda igual. p(−2) = 48 + 16 − 2 − 7 = 55. p(1) = −5 y p(−1) = −3, los dos negativos.

**Un primer intento** pregunta por el signo de `x` en lugar del de p(x):

```scheme
(define (p x)
  (+ (* 3 x x x x) (* -2 x x x) x -7))
(define (p-rectificado x)
  (if (< x 0) 0 (p x)))
(p-rectificado 1)
(p-rectificado -2)
```

`(p-rectificado 1)` vale -5, negativo, y `(p-rectificado -2)` vale 0 en lugar de 55. El enunciado
habla del **valor** del polinomio: la condición es `(< (p x) 0)`. El polinomio se evalúa dos veces,
en la condición y en la alternativa; `let`, en la sección 1.7, evita repetirlo.

::: solucion 1-6-13
:::

### Otras soluciones

«p(x) si no es negativo, y 0 si lo es» es el mayor entre 0 y p(x): `(max 0 (p x))`. Sin condicional,
y con p(x) evaluado una sola vez. El nombre del ejercicio viene de la electrónica: un rectificador
deja pasar la parte positiva de una señal.

::: solucion 1-6-13 con-max Con max
:::

## Ejercicio 1-6-14 — ¿Es un átomo? {#ejercicio-1-6-14}

**Ejemplos primero.** Un símbolo, un número y una cadena no son pares: son átomos. `'(a b)` y
`'(a . b)` son pares.

**El cuerpo.** `pair?` responde lo contrario de lo pedido, y `not` lo invierte. Un `if` que
devuelva `#f` y `#t` diría lo mismo, más largo: `(if (pair? x) #f #t)` es `(not (pair? x))`.

**Ambigüedad.** La lista vacía, ¿es un átomo? No es un par, así que para esta definición sí:
`(atomo? '()) ⇒ #t`. Es la definición de *The Scheme Programming Language*, y la de Lisp, donde la
lista vacía es también el símbolo `nil`. Un vector tampoco es un par, y cuenta como átomo, aunque
tenga elementos adentro.

*The Little Schemer* define el átomo de otra manera: lo que no es un par **ni la lista vacía**. Su
`atom?` sería `(and (not (pair? x)) (not (null? x)))`, y respondería `#f` para `'()`. Las dos
definiciones coinciden en todo lo demás. El curso usa la primera, que separa los datos en átomos y
pares, igual que el ejercicio 1-4-12.

### Parte B

Cada pregunta pide primero la parte de la lista, y después si es un par: un átomo es lo que hace
responder `#t` a `atomo?`, y un par, lo que lo hace responder `#f`.

| Expresión | Valor | Respuesta | Por qué |
|---|---|---|---|
| `(car '(ceibo tala))` | `ceibo` | átomo | el car es un símbolo |
| `(cdr '(ceibo tala))` | `(tala)` | par | el cdr es una lista de un elemento |
| `(cdr '(ceibo))` | `()` | átomo | la lista vacía no es un par |
| `(car (cdr '(ceibo (tala ombu))))` | `(tala ombu)` | par | el segundo elemento es una lista |
| `(car '((ceibo) tala))` | `(ceibo)` | par | el primer elemento es una lista |
| `(car (car '((ceibo) tala)))` | `ceibo` | átomo | el car de `(ceibo)` es `ceibo` |

**La pregunta 3** es la que depende de la definición: con la del curso, `()` es un átomo, y
`(atomo? (cdr '(ceibo)))` vale `#t`; con la de *The Little Schemer*, valdría `#f`. **Las preguntas 2 y 3** muestran que
el cdr de una lista es siempre una lista, pero no siempre un par: lo es mientras queden elementos.

::: solucion 1-6-14
:::

## Ejercicio 1-6-15 — La lista más corta {#ejercicio-1-6-15}

**Ejemplos primero.** De `(a b)` y `(c)`, la más corta es `(c)`. De `(a b)` y `(c d)`, ninguna es
más corta, y el enunciado pide la primera.

**Un primer intento** devuelve la primera si es más corta, y si no la segunda:

```scheme
(define (mas-corta l1 l2)
  (if (< (length l1) (length l2)) l1 l2))
(mas-corta '(a b) '(c d))
```

Con dos listas del mismo largo, `<` vale `#f`, y devuelve la segunda. El empate tiene que ir con la
primera: `<=`.

::: solucion 1-6-15
:::

## Ejercicio 1-6-16 — ¿Se sale o no? {#ejercicio-1-6-16}

**Ejemplos primero.** Hay cuatro combinaciones de `llueve` y `dia-habil`, y el enunciado dice que se
sale en todas salvo una: cuando llueve en un día hábil.

**Del enunciado a la expresión.** «Se sale si no llueve, o si no es día hábil»: `(not llueve)` o
`(not dia-habil)`, unidas con `or`. Un primer intento lee «no llueve y no es día hábil» y escribe
`and`: da `#f` con `(se-sale? #f #t)`, un día hábil sin lluvia, en el que el grupo sale a caminar.

La regla de De Morgan da una versión equivalente: «no (llueve y es día hábil)»,
`(not (and llueve dia-habil))`. Las dos describen la única fila en que no se sale.

**Lo que Verificar no ve.** Una versión con `if` pasaría las pruebas. Que no se use `if` ni `cond`
lo controla quien resuelve.

::: solucion 1-6-16
:::

## Ejercicio 1-6-17 — Alta, ancha o cuadrada {#ejercicio-1-6-17}

**Los casos.** Tres, según la comparación de los dos lados: el alto es mayor, el ancho es mayor, o
son iguales. Dos condiciones alcanzan, y el tercer caso va al `else`. Un primer intento piensa solo
en «alta o ancha», y escribe `(if (> alto ancho) 'alta 'ancha)`: un cuadrado de 5 por 5 resulta
`ancha`.

**Iguales con distinta exactitud.** `(forma 1/2 0.5)` da `cuadrada`: las comparaciones `>` comparan
el valor, y 1/2 y 0.5 valen lo mismo. Una versión que preguntara por la igualdad con `eqv?` daría
otra cosa, porque `eqv?` distingue un exacto de un inexacto (sección 1.2); con `=` también sirve.

::: solucion 1-6-17
:::

## Ejercicio 1-6-18 — Un número no negativo para cada tipo {#ejercicio-1-6-18}

**Los casos** salen de los tipos: cadena, número, booleano y cualquier otro. Cada uno se reconoce
con su predicado de tipo (sección 1.2), y el último va al `else`.

**Un primer intento** devuelve el número tal cual, y con un negativo el resultado es negativo:
`-7/2`. El enunciado pide un número no negativo, y para eso está `abs`.

**El booleano.** `(if x 1 0)` convierte `#t` en 1 y `#f` en 0. Dentro de esa cláusula, `x` ya es un
booleano, porque la condición `(boolean? x)` lo garantizó.

**El orden.** Los tipos no se superponen: un valor es cadena, número o booleano, nunca dos a la vez.
Por eso el orden de las cláusulas no cambia el resultado.

::: solucion 1-6-18
:::

## Ejercicio 1-6-19 — Enteros en intervalos {#ejercicio-1-6-19}

Un corchete incluye el extremo, y un paréntesis lo excluye.

| Intervalo | Enteros | Por qué |
|---|---|---|
| [2, 6] | `(2 3 4 5 6)` | los dos extremos entran |
| (2, 6] | `(3 4 5 6)` | el 2 queda afuera |
| [2, 6) | `(2 3 4 5)` | el 6 queda afuera |
| (2, 6) | `(3 4 5)` | quedan afuera los dos |
| (−1, 1) | `(0)` | entre −1 y 1, sin ellos, solo el 0 |
| [0.5, 2.5] | `(1 2)` | los extremos no son enteros: que entren o no da lo mismo |

Cada intervalo es una condición sobre `x`: [2, 6] es `(and (>= x 2) (<= x 6))`, y (2, 6] es
`(and (> x 2) (<= x 6))`. Es la forma de las condiciones de un `cond` por tramos, como el impuesto
de la sección.

::: solucion 1-6-19
:::

**Lo que Verificar no ve.** Cada fila compara el valor de la expresión escrita con la lista de la
solución: vale cualquier expresión que dé esa lista, sea `'(3 4 5)` o `(list 3 4 5)`. El orden sí
cuenta, porque dos listas con los mismos elementos en otro orden son distintas.

## Ejercicio 1-6-20 — Tramos con constantes con nombre {#ejercicio-1-6-20}

**La regla.** Por debajo de $10000 no se paga; desde $10000 y por debajo de $100000, el 10 %; y
desde $100000, el 21 %. Los bordes van con el tramo de arriba: `(impuesto 10000) ⇒ 1000`.

**Los nombres.** Los números 10000, 100000, 1/10 y 21/100 aparecen en el `cond` sin decir qué son.
Con nombre, cada uno dice su papel: `limite-exento`, `limite-general`, `tasa-general` y
`tasa-alta`. El `cond` queda igual, con los nombres en lugar de los números.

**Por qué conviene.** Si cambia una tasa, se cambia en un solo lugar. Y si un mismo límite aparece
en dos procedimientos, como el impuesto y un aviso de «precio exento», los dos cambian juntos. Es el
consejo de *How to Design Programs*: un número que tiene un significado en el problema merece un
nombre.

**Lo que Verificar no ve.** Las pruebas comprueban que cada constante tiene su valor, y que el
impuesto da los mismos resultados que antes. Que el `cond` use los nombres, y no los números, lo
controla quien resuelve: un `cond` con los números escritos a mano pasa las mismas pruebas.

### Parte B

**Ejemplos primero.** Una pieza de 2 kg, a 400 g por persona, alcanza para 2 / 0.4 = 5 personas.
Una de 6 kg, a 300 g, para 20. Las cantidades se escriben en kg, porque el peso viene en kg: 400 g
son 2/5 kg, y 300 g son 3/10.

**El cuerpo.** Hay dos casos y un límite, así que alcanza un `if`. «Hasta 3 kg» incluye el 3, y la
condición es `(<= peso limite-pieza)`: con `<`, una pieza de 3 kg contaría como grande, y daría 10
personas en lugar de 7.5. En cada rama se divide el peso por la cantidad por persona.

**Un salto en el borde.** Con 3 kg alcanza para 7.5 personas, y con 3.3 kg, para 11: unos pocos
gramos más dan tres porciones y media de más. Es el mismo salto que el impuesto por tramos de la
sección, y la causa es la misma: la cantidad cambia para toda la pieza, no solo para lo que excede
el límite. Corregirlo, como la tasa marginal, cambiaría el problema; aquí basta con notarlo.

**Lo que Verificar no ve.** Como en la parte A, que `porciones` use los nombres lo controla quien
resuelve.

::: solucion 1-6-20
:::

## Ejercicio 1-6-21 — De if a cond {#ejercicio-1-6-21}

**La regla.** Un `if` cuya alternativa es otro `if` se lee como una lista de casos: la condición del
primero, la del segundo, y así, hasta la última alternativa, que no tiene condición. Cada condición
con su consecuencia pasa a ser una cláusula de `cond`, en el mismo orden, y la última alternativa
pasa a ser el `else`:

```text
(if c1 e1                     (cond (c1 e1)
    (if c2 e2         ⇒             (c2 e2)
        e3))                         (else e3))
```

**`tarifa`.** Las condiciones son `(< edad 3)`, `(< edad 12)` y `(>= edad 65)`, y la última
alternativa es 900. El orden se conserva: `(< edad 12)` vale para un bebé de 2 años, pero ese caso
ya lo tomó la cláusula anterior. Si las cláusulas se reordenaran, un bebé pagaría 500.

**`saludo`.** La misma regla, con dos condiciones. Los bordes muestran que cada condición deja el
borde en el caso siguiente: a las 12 ya es «buenas tardes», y a las 20, «buenas noches».

**Lo que Verificar no ve.** Las pruebas comparan valores, y la versión con `if` del enunciado las
pasa todas. Que la solución use `cond` y no `if` lo controla quien resuelve.

::: solucion 1-6-21
:::

## Ejercicio 1-6-22 — Condicionales que devuelven #t o #f {#ejercicio-1-6-22}

**La regla.** Si un `if` devuelve `#t` en una rama y `#f` en la otra, el resultado es la condición
misma, o su negación:

| Con condicional | Sin condicional |
|---|---|
| `(if c #t #f)` | `c`, si `c` ya es un booleano |
| `(if c #f #t)` | `(not c)` |
| `(if c1 (if c2 #t #f) #f)` | `(and c1 c2)` |
| `(cond (c1 #t) (c2 #t) (else #f))` | `(or c1 c2)` |

**Las cuatro.** `adolescente?` anida dos `if` que piden las dos condiciones: es un `and`.
`fin-de-semana?` tiene dos cláusulas que devuelven `#t`: basta con que una se cumpla, y es un `or`.
`impar-positivo?` es otro `and`, y `no-vacia?` invierte `null?` con `not`.

**La quinta.** `uno?` tiene un `cond` que devuelve `#t` si `(= n 1)` es verdadero, y `#f` si no:
devuelve el valor de la condición. No hace falta `and`, `or` ni `not`: `(define (uno? n) (= n 1))`.
Es la regla general detrás de las cuatro anteriores: un condicional cuyas ramas son `#t` y `#f`
se reduce a su condición, invertida con `not` si las ramas están al revés.

**Por qué conviene.** Un `if` que devuelve `#t` o `#f` repite con palabras lo que ya dice la
condición. *How to Design Programs* y la cátedra de FRBA lo marcan como un antipatrón; el recuadro
de Haskell de la sección muestra el mismo caso con guardas.

**Lo que Verificar no ve.** Las versiones del enunciado, con `if` y `cond`, pasan las mismas pruebas.
Que la solución no los use lo controla quien resuelve.

::: solucion 1-6-22
:::

## Ejercicio 1-6-23 — Vocales cerradas y el puntaje del setenta {#ejercicio-1-6-23}

**`vocal-cerrada?`.** Una cláusula con los dos datos, `(#\i #\u)`, y el `else` para el resto. Con
`#t` y `#f` como resultados: `case` no tiene una forma más corta para un predicado.

**`puntos-setenta`.** Una cláusula por número de carta, con su puntaje, y una sola para las tres
figuras, `(10 11 12)`, que valen lo mismo. Los datos de `case` son números, y se comparan con
`eqv?`: funciona, porque los números de las cartas son enteros exactos.

**Ambigüedad.** La baraja española de 40 cartas no tiene 8 ni 9. El enunciado no dice qué devolver
para ellos, ni para un número fuera de 1 a 12. La solución devuelve 0 en el `else`: una carta que no
existe no suma puntos. Otra opción es devolver `#f`, que señala el dato inválido.

::: solucion 1-6-23
:::

## Ejercicio 1-6-24 — Palos y colores {#ejercicio-1-6-24}

**Ejemplos primero.** `(color-del-palo 'diamantes) ⇒ rojo`, `(rango-del-palo 'corazones) ⇒ 3` y
`(color-siguiente 'azul) ⇒ anil`. Los casos son los valores de cada conjunto: cuatro palos y siete
colores.

Los tres procedimientos tienen la misma forma: una cláusula por valor del conjunto, y un `else` para
lo que no pertenece a él.

- **`color-del-palo`** agrupa dos palos por cláusula, porque comparten el color.
- **`rango-del-palo`** asigna a cada palo su lugar en el orden del bridge.
- **`color-siguiente`** es como `girada-a-la-izquierda` en la sección: después del último valor
  vuelve el primero. Un primer intento recorre la lista del enunciado, de rojo a violeta, y escribe
  una cláusula por cada color que tiene siguiente:

  ```scheme
  (define (color-siguiente color)
    (case color
      ((rojo) 'naranja)
      ((naranja) 'amarillo)
      ((amarillo) 'verde)
      ((verde) 'azul)
      ((azul) 'anil)
      ((anil) 'violeta)
      (else 'desconocido)))
  (color-siguiente 'azul)
  (color-siguiente 'violeta)
  ```

  Con `azul` da `anil`, pero con `violeta` da `desconocido`: en la lista, violeta no tiene
  siguiente. El enunciado cierra el ciclo, y falta la cláusula `((violeta) 'rojo)`.

**Ambigüedad.** El enunciado no dice qué devolver para un palo o un color que no existe. La solución
devuelve `desconocido`, y 0 como rango, que no es el de ningún palo.

Los nombres de los colores van sin tilde ni eñe, como `anil`, porque son símbolos que se escriben en
el código. El sitio aceptaría `añil` como símbolo, pero R5RS solo garantiza las letras del inglés.

::: solucion 1-6-24
:::

## Ejercicio 1-6-25 — Entrada al parque por grupo {#ejercicio-1-6-25}

**Los tramos.** Cuatro precios, y tres límites: 5, 10 y 20 personas. Como en el impuesto de la
sección, las cláusulas van de menor a mayor, y cada una pregunta solo por el borde superior: si se
llegó a `(< personas 10)`, ya se sabe que el grupo tiene 5 o más.

**Los bordes.** 4 personas pagan $5000 cada una, y 5 pagan $4500: el borde está entre 4 y 5. Las
pruebas lo comprueban de los dos lados.

**El total.** `precio-del-grupo` no repite los tramos: multiplica la cantidad de personas por
`precio-por-persona`. Un grupo de 5 paga 5 × 4500 = 22500, que es más que uno de 4, 20000: con
estos precios, agregar una persona nunca abarata el total.

::: solucion 1-6-25
:::

## Ejercicio 1-6-26 — Impuesto según los días de tenencia {#ejercicio-1-6-26}

**Los casos.** Una ganancia de 0 o negativa no paga, sea cual sea la tenencia. Si hay ganancia,
la tasa depende de los días: 30 % por debajo de 365, y 15 % desde 365.

**El orden.** La pregunta por la ganancia va primero: si fuera después de la de los días, una
pérdida de $500 en 30 días pagaría el 30 % de −500, −150, un impuesto negativo.

**Los bordes.** Con 364 días se paga el 30 %, y con 365 el 15 %. Las tasas se escriben `30/100` y
`15/100`, exactas, y las pruebas comparan con `=`, de modo que también pasa una solución que
escriba `0.3`.

::: solucion 1-6-26
:::

## Ejercicio 1-6-27 — Puntos de fidelidad con tope {#ejercicio-1-6-27}

**Ejemplos primero.** 8 días dan 15 × 8 = 120 puntos. 30 días darían 450, pero el tope es 300. El
tope se alcanza justo a los 20 días: 15 × 20 = 300.

**Los casos.** Si los puntos calculados pasan el tope, el resultado es el tope; si no, los puntos.
La cuenta `(* 15 dias)` aparece dos veces, en la condición y en la alternativa.

**Sin condicional.** El resultado es el menor entre los puntos y el tope: `(min 300 (* 15 dias))`.
Es la misma idea que `max` en el polinomio rectificado del ejercicio 1-6-13, con la cota del otro
lado.

::: solucion 1-6-27
:::

## Ejercicio 1-6-28 — La moneda que alcanza {#ejercicio-1-6-28}

**Los casos.** Una moneda alcanza si vale al menos el monto. La más chica que alcanza es la primera,
de menor a mayor, cuyo valor es mayor o igual: las cláusulas van en ese orden, y cada una pregunta
`(<= monto valor)`. Si ninguna alcanza, el `else` devuelve `ninguna`.

**El orden.** Si las cláusulas fueran de mayor a menor, 7 pesos encontraría primero la moneda de
1000, que también alcanza. Que el `cond` elija la primera condición verdadera es lo que hace
funcionar el orden ascendente.

**Los bordes.** Con 10 pesos alcanza la de 10, porque la condición es `<=`; con 11 ya hace falta la
de 50.

::: solucion 1-6-28
:::

## Ejercicio 1-6-29 — Golosinas en castellano {#ejercicio-1-6-29}

**Ejemplos primero.** `(golosina 'gum) ⇒ chicle` y `(golosina 'chocolate) ⇒ desconocida`. Hay un
caso por golosina conocida, y uno para cualquier otra.

**Los datos van sin comilla.** Un primer intento cita los símbolos de las cláusulas, como se citan en
cualquier otro lugar:

```scheme
(define (golosina nombre)
  (case nombre
    (('lollipop) 'chupetin)
    (('gum) 'chicle)
    (else 'desconocida)))
(golosina 'lollipop)
```

Da `desconocida`. `case` ya trata como datos las listas de sus cláusulas, y `('lollipop)` es la
lista `((quote lollipop))`: su único dato es la lista `(quote lollipop)`, no el símbolo `lollipop`
(la sección lo explica en el ejemplo de `case`). Sin las comillas,
`((lollipop) 'chupetin)`, funciona.

Una cláusula por golosina, con el símbolo en inglés como dato y el castellano como resultado, y el
`else` para cualquier otra. Es una tabla de traducción escrita como `case`. La misma tabla se puede
escribir como lista de asociación, `'((lollipop . chupetin) …)`, y buscar con `assq`, como en la
sección: la ventaja es que la tabla pasa a ser un dato, que se puede ampliar sin cambiar el
procedimiento.

::: solucion 1-6-29
:::

## Ejercicio 1-6-30 — ¿Una mitad repetida? {#ejercicio-1-6-30}

**Ejemplos primero.** `"tictic"` tiene 6 caracteres; sus mitades, de 3, son `"tic"` y `"tic"`.
`"abba"` tiene mitades `"ab"` y `"ba"`, distintas.

**Las mitades.** La mitad del largo es `(quotient n 2)`, un entero. La primera mitad va de la
posición 0 a esa, y la segunda, de esa al final: `substring` toma desde el primer índice hasta el
segundo, sin incluirlo (sección 1.3).

**El largo impar.** Una cadena de largo impar no puede ser una mitad repetida. La solución lo
pregunta primero, con `even?`. En rigor, la pregunta sobra: con largo 5, las «mitades» tienen 2 y 3
caracteres, y `string=?` ya responde `#f`. Pero deja escrito el caso, y evita comparar.

**Ambigüedad.** La cadena vacía es la cadena vacía repetida dos veces: `(repetida? "") ⇒ #t`. Es
lo que da la definición, y no hace falta un caso aparte.

::: solucion 1-6-30
:::

## Ejercicio 1-6-31 — Posición en una lista de tres {#ejercicio-1-6-31}

**Ejemplos primero.** `(posicion 'a '(a b c)) ⇒ 0`, `(posicion 'c '(a b c)) ⇒ 2` y
`(posicion 'z '(a b c)) ⇒ -1`.

**Los casos.** El símbolo es el primero, el segundo, el tercero, o no está. Cada caso compara con
`eq?` uno de los elementos, `(car lista)`, `(cadr lista)` y `(caddr lista)`, y el `else` da -1.

**La primera aparición.** En `(a b b)`, la `b` está en las posiciones 1 y 2, y el enunciado pide la
primera. Un primer intento escribe las cláusulas del último elemento al primero:

```scheme
(define (posicion simbolo lista)
  (cond ((eq? simbolo (caddr lista)) 2)
        ((eq? simbolo (cadr lista)) 1)
        ((eq? simbolo (car lista)) 0)
        (else -1)))
(posicion 'c '(a b c))
(posicion 'b '(a b b))
```

Sin repetidos da bien, pero con `(a b b)` da 2: la última aparición. `cond` se queda con la primera
condición verdadera, así que las cláusulas tienen que ir en el orden de la lista, de la posición 0
a la 2. Así la primera aparición sale sin nada especial.

**Por qué -1.** Una posición es un número de 0 en adelante, y -1 no puede ser una posición: sirve
para señalar «no está» sin cambiar de tipo. `memq` usa `#f` para lo mismo. La versión general, con
una lista de cualquier largo, necesita recursión, y la sección 1.8 la escribe.

::: solucion 1-6-31
:::

## Ejercicio 1-6-32 — Operación según la comparación {#ejercicio-1-6-32}

**Ejemplos primero.** `(3 . 5)`: 3 es menor, y el producto es 15. `(4 . 4)`: iguales, y el doble es
8. `(9 . 2)`: mayor, y la diferencia es 7.

**Los casos.** Tres, uno por resultado de comparar las dos componentes, con la forma de
`comparacion` del ejercicio 1-6-10. Cada cláusula calcula su resultado con las dos componentes del
par.

**Las componentes.** Un primer intento toma la segunda componente con `cadr`, como el segundo
elemento de una lista:

```scheme
(define (combinacion par)
  (cond ((< (car par) (cadr par)) (* (car par) (cadr par)))
        ((= (car par) (cadr par)) (* 2 (car par)))
        (else (- (car par) (cadr par)))))
(combinacion '(3 . 5))
```

El intérprete responde `✗ car: argumento de tipo incorrecto (se esperaba pair): 5`. `(3 . 5)` es un
par, no una lista de dos: su `cdr` es el número 5, y `cadr` le pide el `car` a ese 5. La segunda
componente es `(cdr par)` (sección 1.3). El par se desarma con `car` y `cdr` en cada cláusula; la
sección 1.7 les da un nombre local.

::: solucion 1-6-32
:::

## Ejercicio 1-6-33 — Los idus {#ejercicio-1-6-33}

**Ejemplos primero.** `(marzo 15)` es una fecha de idus, y `(enero 13)` también. `(marzo 13)` no,
porque en marzo los idus caen el 15. `marzo` solo, `(enero)` o `(brumario 13)` no son fechas.

**Los casos, en orden.** Antes de preguntar por el mes o el día, hay que saber que el dato tiene la
forma de una fecha, y cada pregunta protege a la siguiente:

1. `(pair? dato)`: el dato es un par, y tiene `car`;
2. `(pair? (cdr dato))`: hay un segundo elemento, y existe `cadr`;
3. `(null? (cddr dato))`: no hay un tercero;
4. `(memq (car dato) meses)`: el mes es válido;
5. `(number? (cadr dato))`: el día es un número, y se puede comparar con `=`;
6. el día es el de los idus de ese mes.

Un `and` con las seis preguntas en ese orden se detiene en la primera falsa, y las que siguen no se
evalúan. Un primer intento que empieza por el mes falla con un dato que no es una lista:

```scheme
(define (idus? dato)
  (and (memq (car dato) '(enero marzo))
       (= (cadr dato) 13)))
(idus? 'marzo)
```

El intérprete responde `✗ car: argumento de tipo incorrecto (se esperaba pair): marzo`.

**El valor de `memq`.** En el paso 4, `memq` devuelve una cola de la lista de meses, no `#t`. Dentro
del `and` alcanza: la cola cuenta como verdadera, y el valor del `and` es el de la última pregunta,
`=`, que sí es un booleano. Por eso `idus?` devuelve siempre `#t` o `#f`.

**El día de cada mes.** `dia-de-idus` vuelve a usar `memq`, para preguntar si el mes es uno de los
cuatro con idus el 15. La fuente simplifica la regla y pone los idus siempre el día 13; el
enunciado usa la del calendario romano.

**Lo que Verificar no ve.** Las pruebas comparan valores: una versión con `if` o `cond` anidados, o
que compare el mes con cada uno de los doce símbolos, también las pasa. Que se use `and`, `pair?` y
`memq` lo controla quien resuelve.

::: solucion 1-6-33
:::

## Ejercicio 1-6-34 — Tres categorías con pocas comparaciones {#ejercicio-1-6-34}

**Los casos.** Tres intervalos: [0, 10), [10, 100) y desde 100. Un primer intento escribe cada
intervalo completo:

```scheme
(define (categoria n)
  (cond ((< n 10) 'chico)
        ((and (>= n 10) (< n 100)) 'mediano)
        (else 'grande)))
(categoria 500)
```

Da bien, pero con 500 hace tres comparaciones: `(< 500 10)`, `(>= 500 10)` y `(< 500 100)`. La
segunda sobra, porque si se llegó a la segunda cláusula ya se sabe que `n` no es menor que 10. Sin
ella, ninguna llamada hace más de dos: los chicos, una; los medianos y los grandes, dos.

**Lo que Verificar no ve.** Las pruebas comparan resultados, y el primer intento las pasa. Contar
las comparaciones lo hace quien resuelve, siguiendo a mano el camino de cada caso.

::: solucion 1-6-34
:::

## Ejercicio 1-6-35 — Rectas paralelas o perpendiculares {#ejercicio-1-6-35}

**La dirección.** La recta que pasa por p1 y p2 avanza dx = x2 − x1 en una coordenada y dy = y2 − y1
en la otra. Dos rectas son paralelas si sus pendientes, dy/dx, son iguales. Un primer intento lo
escribe así:

```scheme
(define (paralelas? p1 p2 q1 q2)
  (= (/ (- (cdr p2) (cdr p1)) (- (car p2) (car p1)))
     (/ (- (cdr q2) (cdr q1)) (- (car q2) (car q1)))))
(paralelas? '(0 . 0) '(1 . 1) '(0 . 1) '(2 . 3))
(paralelas? '(1 . 0) '(1 . 5) '(3 . 2) '(3 . 7))
```

La primera llamada vale `#t`. La segunda tiene dos rectas verticales, con dx = 0, y el intérprete
responde `✗ division by zero`: una recta vertical no tiene pendiente.

**Sin dividir.** dy₁/dx₁ = dy₂/dx₂ es lo mismo que dy₁·dx₂ = dx₁·dy₂, multiplicando en cruz, y esa
forma no divide: con dos verticales, los dos lados valen 0, y las rectas son paralelas. Las
perpendiculares cumplen dx₁·dx₂ + dy₁·dy₂ = 0, el producto escalar de las direcciones, que tampoco
divide.

**Exactitud.** Con coordenadas enteras o racionales, las cuentas son exactas, y `=` compara sin
error de redondeo. Con coordenadas inexactas, dos rectas paralelas podrían dar una diferencia
pequeña pero no nula, y haría falta una tolerancia, como en el ejercicio 1-6-52.

::: solucion 1-6-35
:::

## Ejercicio 1-6-36 — La palabra para cada múltiplo {#ejercicio-1-6-36}

**Los casos.** Múltiplo de los dos, solo de 3, solo de 5, o de ninguno. Un primer intento los
escribe en el orden del enunciado:

```scheme
(define (multiplo? a b)
  (= (remainder a b) 0))
(define (pim-pam n)
  (cond ((multiplo? n 3) 'pim)
        ((multiplo? n 5) 'pam)
        ((and (multiplo? n 3) (multiplo? n 5)) 'pimpam)
        (else n)))
(pim-pam 9)
(pim-pam 15)
```

15 es múltiplo de 3, y la primera cláusula lo atrapa: `pim`. La cláusula de los dos no se elige
nunca, porque todo múltiplo de los dos lo es de 3. El caso más particular tiene que ir primero.

**Ambigüedad.** El enunciado pide un entero positivo. El 0 es múltiplo de 3 y de 5, y daría
`pimpam`.

::: solucion 1-6-36
:::

### Otras soluciones

Un número es múltiplo de 3 y de 5 si lo es de 15, porque 3 y 5 no tienen factores comunes: la
primera cláusula puede preguntar solo `(multiplo? n 15)`. Con 4 y 6 no valdría: 12 es múltiplo de
los dos, y no de 24.

## Ejercicio 1-6-37 — ¿Aprobó?, el doble y el máximo {#ejercicio-1-6-37}

**`aprobo?`.** La comparación `(>= nota 6)` ya es el booleano pedido, sin `if`. El borde, 6, aprueba.

**`doble`.** Una fórmula, sin casos: `(* 2 x)`.

**`maximo`.** Dos casos: `a` es el mayor o no. La versión de Haskell de la fuente escribe dos
guardas, una para cada caso, y la segunda es innecesaria:

```scheme
(define (maximo a b)
  (cond ((>= a b) a)
        ((< a b) b)))
(maximo 3 8)
(maximo 5 5)
```

Da lo mismo que la solución, pero la segunda condición no agrega nada: si `(>= a b)` es falso,
`(< a b)` es verdadero. Escribirla obliga a leerla, y si una de las dos cambia, la otra puede dejar
de ser su contraria, y aparece un caso sin cláusula. `else` dice «en cualquier otro caso».

**El empate.** Con `a` y `b` iguales, cualquiera de los dos es el máximo, y el resultado no cambia.

**Lo que Verificar no ve.** Las pruebas comparan valores: un `maximo` escrito con `if`, o con `max`,
también las pasa. Que se escriba con `cond` lo controla quien resuelve.

::: solucion 1-6-37
:::

## Ejercicio 1-6-38 — Primeras funciones de FRC {#ejercicio-1-6-38}

- **`menor-del-par`.** Un `if` que compara las dos componentes. Con iguales, devuelve el `cdr`, que
  vale lo mismo.
- **`maximo-de-dos` y `maximo-de-tres`.** El máximo de tres es el máximo de `a` y del máximo de `b`
  y `c`. Así, `maximo-de-tres` no tiene casos propios: usa dos veces `maximo-de-dos`. La traza de
  `(maximo-de-tres 2 7 5)` es:

  ```text
  (maximo-de-tres 2 7 5)
  ⇒ (maximo-de-dos 2 (maximo-de-dos 7 5))
  ⇒ (maximo-de-dos 2 7)
  ⇒ 7
  ```

  Escribirlo con casos propios lleva seis comparaciones, o un `cond` de tres cláusulas con `and`; la
  composición reutiliza lo que ya está probado.
- **`paridad`.** `even?` decide, y el `if` elige la cadena. Con -3 vale `"impar"`: `even?` funciona
  con negativos.
- **`cuadrado-mayor?`.** Compara `(* a a)` con `(* b b)`. Con -5 y 4, el cuadrado de -5 es mayor,
  aunque -5 sea menor que 4.
- **`vecinos`.** Un par, armado con `cons`: `(cons (- n 1) (+ n 1))`. Las tuplas de Haskell de la
  fuente se representan en Scheme con pares.

**Lo que Verificar no ve.** Las pruebas comparan valores: un `maximo-de-dos` escrito con `max`, o un
`maximo-de-tres` con sus propios casos, también las pasa. Que no se use `max`, y que
`maximo-de-tres` se apoye en `maximo-de-dos`, lo controla quien resuelve.

::: solucion 1-6-38
:::

## Ejercicio 1-6-39 — Mover un punto {#ejercicio-1-6-39}

**Los casos.** Uno por dirección, y uno para cualquier otra: `case` sobre el símbolo. Cada cláusula
arma un punto nuevo con `cons`, cambiando una sola coordenada; el punto original no cambia, porque
nada en la Parte I modifica un dato.

**La diagonal.** Un paso al noreste es un paso al norte y otro al este. `al-noreste` compone dos
llamadas a `movido`: el resultado de la primera es el punto de partida de la segunda. Las cuatro
diagonales se escriben así, sin agregar cláusulas a `movido`.

**Con `cond`.** La traducción de la sección da el mismo procedimiento, con una cláusula
`((eq? direccion 'norte) …)` por dirección. `case` es más corto porque todas las preguntas comparan
el mismo valor con un símbolo.

::: solucion 1-6-39
:::

## Ejercicio 1-6-40 — Un mensaje según la altura {#ejercicio-1-6-40}

**Los intervalos.** 0; de 0 a 30, sin incluirlos; de 30 a 120, incluidos los dos; y más de 120. Los
bordes deciden cada comparación: «mayor que 0 y menor que 30» es `(< altura 30)` después de haber
descartado el 0, y «hasta 120 inclusive» es `(<= altura 120)`.

**El primer caso.** `(= altura 0)` en lugar de `(<= altura 0)`: el enunciado da alturas no
negativas, y el único valor del primer intervalo es el 0. Con `<=`, una altura negativa también
diría «en tierra», que es una interpretación posible de un dato inválido.

**Las pruebas** recorren los bordes: 0, apenas más de 0, 29 y 30, 120 y 121.

::: solucion 1-6-40
:::

## Ejercicio 1-6-41 — Raíz cuadrada o de grado n {#ejercicio-1-6-41}

**El parámetro optativo.** `(raiz x . grado)` liga `x` al primer argumento y `grado` a la **lista**
de los que sobran (sección 1.5): `()` si no hay más, o `(3)` con un grado. Un primer intento usa
`grado` como si fuera el número:

```scheme
(define (raiz x . grado)
  (expt x (/ 1 grado)))
(raiz 27 3)
```

El intérprete responde `✗ /: argumento de tipo incorrecto (se esperaba number): (3)`: `grado` es la
lista `(3)`, y el número es su `car`.

**Los casos.** Si la lista está vacía, `null?` lo dice, y se calcula `sqrt`. Si no, la raíz de
grado n es la potencia 1/n: `(expt x (/ 1 (car grado)))`.

**Inexactos.** `(expt 27 1/3)` vale `2.9999999999999996` en el sitio, no 3: la potencia con exponente
fraccionario se calcula con números inexactos. Por eso las pruebas usan `probar-aprox`.

::: solucion 1-6-41
:::

## Ejercicio 1-6-42 — La cadena más larga en cada posición {#ejercicio-1-6-42}

**Un auxiliar.** La decisión se repite en las tres posiciones, y conviene escribirla una vez:
`mas-larga` compara los largos con `>=`, para que el empate quede con la primera.

**Las tres posiciones.** `mas-largas` arma una lista de tres con `list`, y cada elemento es
`mas-larga` aplicada a los elementos de esa posición: `car`, `cadr` y `caddr` de cada lista.

**Más de tres.** Para listas de cualquier largo hace falta recursión, o `map` con dos listas, que
presenta la sección 1.8: `(map mas-larga l1 l2)`.

::: solucion 1-6-42
:::

## Ejercicio 1-6-43 — Tareas de repaso {#ejercicio-1-6-43}

### Parte A

«x está entre 1 y 10» son dos comparaciones unidas con «y»: `(and (>= x 1) (<= x 10))`. «o es 100»
agrega otra opción con `or`. En prefija, el operador va primero en cada nivel:

```scheme sin-ejecutar
(or (and (>= x 1) (<= x 10))
    (= x 100))
```

Los extremos, 1 y 10, están incluidos: «entre» se interpreta con `>=` y `<=`. R5RS permite también
`(<= 1 x 10)`, con tres argumentos, que se lee «1 ≤ x ≤ 10».

### Parte B

**Ejemplos primero.** Medio kilo y 1 kilo cuestan $3000; 3 y 5 kilos, $5000; 8 kilos, $8000.

**Los tramos.** Tres: hasta 1 kilo, de más de 1 hasta 5, y más de 5. Como en el impuesto de la
sección, las cláusulas van de menor a mayor, y cada una pregunta solo por el borde superior, con
`<=` porque «hasta 5 kg» incluye el 5.

**El recargo.** Un primer intento suma $1000 por cada kilo del envío:

```scheme
(define (costo-de-envio peso)
  (cond ((<= peso 1) 3000)
        ((<= peso 5) 5000)
        (else (+ 5000 (* 1000 peso)))))
(costo-de-envio 3)
(costo-de-envio 8)
```

Con 8 kilos da 13000. El enunciado cobra solo los kilos que pasan de 5: `(* 1000 (- peso 5))`. Con 8
kilos son 3 de más, y el costo es 5000 + 3000 = 8000. El recargo es proporcional: con 6.5 kilos son
1500, y el costo es 6500.

::: solucion 1-6-43
:::

## Ejercicio 1-6-44 — Veracidad y min {#ejercicio-1-6-44}

| Expresión | Valor | Por qué |
|---|---|---|
| `(atomo? '())` | `#t` | la lista vacía no es un par |
| `(atomo? (cons 1 '()))` | `#f` | `(1)` es un par |
| `(if 0 'cero 'no-cero)` | `cero` | el 0 cuenta como verdadero |
| `(cond ((= 0 1) 'a) (0 'b) (else 'c))` | `b` | la segunda condición es el número 0, que no es `#f` |
| `(and (number? 5) (atomo? 5) 'si)` | `si` | las dos primeras son `#t`, y `and` devuelve la última |
| `(or (number? 'cinco) (atomo? 'cinco))` | `#t` | un símbolo no es un número, pero sí un átomo |
| `(equal? (list 1 2) (cons 1 (cons 2 '())))` | `#t` | las dos son la lista `(1 2)` |
| `(min 3 1/2 2)` | `1/2` | todos exactos: el resultado es exacto |
| `(min 3 1/2 2.0)` | `0.5` | si un argumento es inexacto, el resultado también |
| `(and (min 3 2) (max 3 2))` | `3` | los dos son números, verdaderos, y `and` devuelve el último |
| `(or (equal? "a" 'a) (min))` | error | una cadena no es un símbolo; `or` sigue, y `min` necesita al menos un argumento |

La fila 9 es la regla de R5RS para `min` y `max`: el menor es 1/2, pero se devuelve inexacto, 0.5,
porque uno de los argumentos lo es. En la fila 11, el sitio da un error de sintaxis poco claro,
`source expression failed to match any pattern`. DrRacket da el error de aridad de la sección 1.5,
con `expected: at least 1` y `given: 0`: `min` espera al menos un argumento.

::: solucion 1-6-44
:::

## Ejercicio 1-6-45 — Tiempo hasta tocar el suelo {#ejercicio-1-6-45}

**La ecuación.** La piedra está a la altura h cuando h0 + v0·t − 4.9·t² = h, es decir, cuando
−4.9·t² + v0·t + (h0 − h) = 0. Es una cuadrática en t, con a = −4.9, b = v0 y c = h0 − h, y
`raices` da sus soluciones.

**Qué raíz tiene sentido.** Las dos raíces son instantes en que la piedra está a esa altura, si la
trayectoria se extendiera hacia el pasado. Un tiempo negativo no sirve. Si las dos son no negativas,
la piedra pasa por la altura dos veces, al subir y al bajar, y la primera es la menor. Eso hace
`primera-no-negativa`: la menor si no es negativa; si no, la mayor si no es negativa; y si no, `#f`.

**`tiempo-hasta-altura`.** Si `raices` da `#f`, la piedra no llega nunca a esa altura: con v0 = 9.8,
la altura máxima es 4.9 m, y 10 m no se alcanza. Si no, elige con `primera-no-negativa`.

**El suelo, y una ambigüedad.** Un primer intento define el suelo como la altura 0:

```scheme
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))
(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))
(define (primera-no-negativa par)
  (cond ((>= (min (car par) (cdr par)) 0) (min (car par) (cdr par)))
        ((>= (max (car par) (cdr par)) 0) (max (car par) (cdr par)))
        (else #f)))
(define (tiempo-hasta-el-suelo h0 v0)
  (primera-no-negativa (raices -4.9 v0 h0)))
(tiempo-hasta-el-suelo 19.6 0)
(tiempo-hasta-el-suelo 0 9.8)
```

Desde 19.6 m da 2.0, bien. Lanzada desde el suelo, da `-0.0`: la piedra está en el suelo en el
instante 0, cuando sale, y esa es la primera raíz no negativa. El enunciado pregunta cuándo **cae**,
que es la última vez que está a altura 0: la mayor de las dos raíces. Con h0 ≥ 0, la mayor nunca
es negativa. `-0.0` es el cero inexacto con signo; `(= -0.0 0)` vale `#t`.

**Redondeo.** Con v0 = 9.8 y h = 4.9 la raíz es doble, t = 1: la piedra llega justo a esa altura
y vuelve a bajar. En el sitio el discriminante da exactamente `0.0`, y el instante `1.0`. Pero con
números inexactos el discriminante de una raíz doble puede quedar apenas por encima o por debajo de
0, y si queda negativo, `raices` da `#f` aunque la piedra toque esa altura. Por eso la prueba de ese
caso acepta una diferencia de una millonésima, y una solución que llegue a 1 por otro camino, con
otro redondeo, también la pasa.

::: solucion 1-6-45
:::

## Ejercicio 1-6-46 — El semáforo en tres representaciones {#ejercicio-1-6-46}

**Con símbolos.** Un `case` con una cláusula por estado. Se lee como la descripción del semáforo,
y un símbolo mal escrito va al `else`.

**Con números.** Si rojo es 0, verde 1 y amarillo 2, el siguiente de cada uno es el número que
sigue, y después del 2 vuelve el 0. Eso es sumar 1 y tomar el resto de dividir por 3:
`(modulo (+ estado 1) 3)`. Sin condicionales, pero el código no dice nada de colores.

**Con constantes con nombre.** `rojo`, `verde` y `amarillo` son nombres ligados a números, y el
`cond` compara con ellos. Se lee como la versión con símbolos, y trabaja con números.

**Un cambio de codificación.** Si rojo sigue siendo 0, pero verde pasa a ser 2 y amarillo 1, la
versión con nombres sigue funcionando con solo cambiar los tres `define`: el `cond` dice «después
de rojo, verde», sin decir qué número es cada uno. La versión con `modulo`, en cambio, depende de
que los números vayan en el orden de la secuencia: después de rojo (0) daría 1, que ahora es
amarillo. La respuesta es «la versión 3 (con nombres)»: los nombres separan el significado de la
representación.
Con otra codificación, como rojo 2, verde 0 y amarillo 1, la versión con `modulo` todavía
funcionaría, porque los números siguen en el orden del ciclo; pero eso es una casualidad de la
codificación, no algo que el código garantice. *How to Design Programs* hace esta pregunta para
mostrar por qué conviene dar nombre a los datos.

**Lo que Verificar no ve.** Las pruebas comparan valores: un `siguiente-numero` escrito con `case` o
con `cond` también las pasa, y lo mismo un `siguiente-con-nombres` que compare con 0, 1 y 2 en lugar
de los nombres. Que la versión 2 use `modulo` sin condicionales, y que la 3 use las constantes, lo
controla quien resuelve.

::: solucion 1-6-46
:::

## Ejercicio 1-6-47 — Medidor de felicidad {#ejercicio-1-6-47}

**Un auxiliar para el límite.** Las dos transiciones tienen que dejar el nivel en [0, 100].
`acotado` lo hace una sola vez: si el nivel es menor que 0, 0; si es mayor que 100, 100; si no, el
nivel. Las dos transiciones calculan el nivel nuevo sin límite y lo pasan por `acotado`.

**El tiempo.** `(acotado (- nivel 0.5))`: con 0.2 da 0, no −0.3. El resultado es inexacto, porque
0.5 lo es; por eso las pruebas usan `probar-aprox`.

**Las teclas.** Un `case` sobre el símbolo de la tecla. Una tecla que no es `arriba` ni `abajo` no
cambia nada: el `else` devuelve el nivel tal cual, sin acotarlo, porque ya estaba en el intervalo.

**Sin efectos.** En *How to Design Programs*, el medidor se dibuja y cambia con el reloj. Aquí cada
evento es una función del nivel anterior, como la puerta de la sección: el programa que dibuja, que
no está en la Parte I, solo tendría que llamarlas.

::: solucion 1-6-47
:::

## Ejercicio 1-6-48 — Jerigonza con reglas {#ejercicio-1-6-48}

**Los casos.** Tres: la cadena vacía, una palabra que empieza con vocal, y el resto. El orden
importa: la pregunta por la vocal mira el primer carácter, y la cadena vacía no lo tiene. Un primer
intento sin el caso vacío:

```scheme
(define (vocal? c)
  (case (char-downcase c)
    ((#\a #\e #\i #\o #\u) #t)
    (else #f)))
(define (en-jerigonza-con-reglas palabra)
  (if (vocal? (string-ref palabra 0))
      (string-append palabra "way")
      palabra))
(en-jerigonza-con-reglas "arbol")
(en-jerigonza-con-reglas "")
```

Con `"arbol"` da `"arbolway"`, pero con `""` responde `✗ valor fuera de rango: 0`. El caso vacío
va primero, y devuelve la cadena igual.

**Reutilizar.** La regla para las consonantes es la jerigonza del ejercicio 1-5-31, y la pregunta
por la vocal, `vocal?` del 1-6-11. El procedimiento nuevo solo decide cuál aplicar.

::: solucion 1-6-48
:::

## Ejercicio 1-6-49 — Reemplazar un carácter, en cualquier orden {#ejercicio-1-6-49}

**Despacho por tipo.** Los argumentos pueden venir en dos órdenes, y el procedimiento los reconoce
por su tipo: si `a` es una cadena y `b` un carácter, se llama `(con-espacios a b)`; si es al revés,
`(con-espacios b a)`. Cualquier otra combinación da `#f`. Cada caso pregunta por los **dos**
argumentos con `and`: preguntar solo por `a` aceptaría `(reemplazado "ab" "cd")`, y `con-espacios`
fallaría al comparar caracteres con una cadena.

**El auxiliar.** `con-espacios` arma la lista de caracteres de la cadena, cambia cada uno con un
`lambda` y vuelve a armar la cadena. Usa `map`, que la sección 1.8 presenta; aquí se usa tal como
viene.

::: solucion 1-6-49
:::

## Ejercicio 1-6-50 — Según cuántos argumentos {#ejercicio-1-6-50}

**Ejemplos primero.** Una llamada por cantidad de argumentos:

| Llamada | `numeros` | Valor |
|---|---|---|
| `(segun-cantidad)` | `()` | `nada` |
| `(segun-cantidad 7)` | `(7)` | `7` |
| `(segun-cantidad 3 9)` | `(3 9)` | `9`, el mayor |
| `(segun-cantidad 1 -3 2)` | `(1 -3 2)` | `(2.0 . 1.0)`, las raíces de x² − 3x + 2 |
| `(segun-cantidad 1 2 3 4 5 6)` | `(1 2 3 4 5 6)` | `6`, la cantidad |

**Los casos** dependen de la cantidad de argumentos, que es el largo de la lista `numeros`: 0, 1, 2,
3, y cuatro o más. Como cada caso es un número fijo, un `case` sobre `(length numeros)` los escribe
con una cláusula por cantidad, y el `else` para cuatro o más. El largo se calcula una vez, como
clave del `case`.

**Cada cláusula** toma los argumentos de la lista: con uno, `(car numeros)`; con dos, el `max` de
`car` y `cadr`. Con tres, un primer intento le pasa la lista a `raices`:

```scheme
(define (discriminante a b c)
  (- (* b b) (* 4 a c)))
(define (raices a b c)
  (if (< (discriminante a b c) 0)
      #f
      (cons (/ (+ (- b) (sqrt (discriminante a b c))) (* 2 a))
            (/ (- (- b) (sqrt (discriminante a b c))) (* 2 a)))))
(define (segun-cantidad . numeros)
  (case (length numeros)
    ((0) 'nada)
    ((1) (car numeros))
    ((2) (max (car numeros) (cadr numeros)))
    ((3) (raices numeros))
    (else (length numeros))))
(segun-cantidad 3 9)
(segun-cantidad 1 -3 2)
```

Con dos argumentos da 9, bien. Con tres, el intérprete responde
`✗ cantidad incorrecta de argumentos: #<procedure>`: `raices` espera tres argumentos, y recibe uno
solo, la lista `(1 -3 2)`. `(apply raices numeros)` pasa los elementos de la lista como argumentos
sueltos (sección 1.5), y es lo mismo que `(raices 1 -3 2)`. Otra manera es escribirlos uno por uno:
`(raices (car numeros) (cadr numeros) (caddr numeros))`.

**Sin argumentos.** `numeros` es la lista vacía, su largo es 0, y el resultado es el símbolo
`nada`. Un procedimiento así acepta cualquier llamada, y cada cantidad elige qué calcular.

**Ambigüedad.** Con tres argumentos y el primero igual a 0, como `(segun-cantidad 0 1 2)`, `raices`
divide por cero, igual que en el ejercicio 1-6-12. El enunciado no lo excluye; la solución no lo
contempla.

::: solucion 1-6-50
:::

## Ejercicio 1-6-51 — De cero a tres puntos {#ejercicio-1-6-51}

**La distancia** es la del ejercicio 1-5-03: de `(0 . 0)` a `(3 . 4)` es √(3² + 4²) = 5.

**El área, con un ejemplo.** Con los puntos (0, 0), (4, 0) y (0, 3), la fórmula da
|(4 − 0)·(3 − 0) − (0 − 0)·(0 − 0)| / 2 = 12 / 2 = 6, el área del triángulo rectángulo de catetos 4
y 3. Con los dos últimos puntos en el otro orden, (0, 3) y (4, 0), el producto cruzado vale
0·0 − 4·3 = −12: sin `abs`, el área daría −6. Por eso hay una prueba con los puntos en el otro
sentido. Con coordenadas enteras, el área es exacta.

**Cuántos puntos.** Los casos son cero, uno, dos, tres, y más de tres. La cantidad se averigua
mirando la lista: vacía, `null?`; con uno, su `cdr` es vacío; con dos, su `cddr`; con tres, su
`cdddr`. Un primer paso escribe los dos primeros casos, con un valor provisorio para el resto, y los
pregunta empezando por el de un punto:

```scheme
(define (medida . puntos)
  (cond ((null? (cdr puntos)) (car puntos))
        ((null? puntos) '())
        (else 'mas-de-uno)))
(medida '(2 . 5))
(medida '(0 . 0) '(3 . 4))
(medida)
```

Con uno y con dos puntos responde lo esperado, `(2 . 5)` y el provisorio `mas-de-uno`. Sin puntos,
el intérprete responde `✗ cdr: argumento de tipo incorrecto (se esperaba pair): ()`: la primera
condición toma el `cdr` de la lista vacía antes de que la segunda pregunte si es vacía. El orden
correcto va de menos a más: primero `null?`, después el `cdr`, después el `cddr`. Cada cláusula
pregunta un nivel más adentro, y solo se llega a ella si la anterior falló, así que la lista tiene
al menos ese largo, y el `cdr` que toma existe. Con `length` y `case`, como en el ejercicio 1-6-50,
se escribe igual de corto.

::: solucion 1-6-51
:::

## Ejercicio 1-6-52 — Ángulo entre dos vectores {#ejercicio-1-6-52}

**Las partes.** El producto escalar de v y w es vₓ·wₓ + v_y·w_y, con las componentes calculadas
como diferencias de los puntos. La longitud de v es la raíz del producto escalar de v consigo mismo,
y `longitud` lo escribe así, sin otra fórmula.

**El vector nulo.** Si un vector tiene longitud 0, la fórmula divide por 0, y el ángulo no está
definido. `angulo` lo pregunta antes, y devuelve `#f`.

**Tolerancia.** Con los vectores (3, 4) y (6, 8), que tienen la misma dirección, el coseno debería
ser 1, y el ángulo 0. Con números inexactos, el cociente puede quedar apenas por debajo de 1, y
`acos` da un ángulo muy pequeño pero no nulo. Por eso la prueba de «misma dirección» acepta una
diferencia de una millonésima. Si el redondeo dejara el cociente apenas **por encima** de 1, `acos`
daría `+nan.0`; un programa más robusto acota el coseno a [−1, 1] antes de llamar a `acos`.

::: solucion 1-6-52
:::

## Ejercicio 1-6-53 — Cuatro bits a dígito hexadecimal {#ejercicio-1-6-53}

**Ejemplos primero.** `1001` vale 9, y su dígito es `#\9`. `1010` vale 10, y su dígito es `#\a`.

**Dos casos.** Del 0 al 9, el dígito es un carácter de `#\0` a `#\9`; del 10 al 15, uno de `#\a` a
`#\f`. En los dos, los códigos son consecutivos (sección 1.2): el código del dígito es el de `#\0`
más el valor, o el de `#\a` más el valor menos 10. `integer->char` convierte ese código en el
carácter.

**Ambigüedad.** Los dígitos hexadecimales se escriben también con mayúsculas, `#\A` a `#\F`. El
enunciado pide minúsculas, como las que escribe `(number->string 255 16) ⇒ "ff"`.

**Lo que Verificar no ve.** Las pruebas comparan el carácter que resulta: una versión con un `case`
de dieciséis cláusulas, una por valor, también las pasa. Que se usen `char->integer` e
`integer->char` lo controla quien resuelve.

::: solucion 1-6-53
:::

### Otras soluciones

`number->string` con base 16 ya escribe el valor en hexadecimal: para un valor de 0 a 15, la cadena
tiene un solo carácter, y `(string-ref (number->string (valor-binario b3 b2 b1 b0) 16) 0)` lo toma.
Pasa las mismas pruebas, pero no es una solución del ejercicio: no usa `char->integer` ni
`integer->char`, que es lo que el enunciado pide practicar. Sirve para comprobar un resultado.

## Ejercicio 1-6-54 — Intercambiar dos operandos {#ejercicio-1-6-54}

**Ejemplos primero.** `(- 3 10)`: 3 es menor que 10, y el resultado es `(- 10 3)`. `(- 10 3)` queda
igual. `(* 4 4)` también: 4 no es menor que 4. `(+ 1 2 3)`: se intercambian los dos primeros, y el
tercero queda en su lugar, `(+ 2 1 3)`.

**Los casos.** Dos: el primer operando es menor que el segundo, y se arma una llamada nueva; o no
lo es, y se devuelve la misma llamada. Un `if` alcanza.

**Las partes de la llamada.** Para `(+ 1 2 3)`, el operador es `(car llamada)`, `+`; los operandos
son `(cadr llamada)`, 1, y `(caddr llamada)`, 2; y los demás, si hay, son `(cdddr llamada)`, `(3)`.
Un primer intento arma la llamada nueva con `list`:

```scheme
(define (intercambiada llamada)
  (if (< (cadr llamada) (caddr llamada))
      (list (car llamada) (caddr llamada) (cadr llamada))
      llamada))
(intercambiada '(- 3 10))
(intercambiada '(+ 1 2 3))
```

Con dos operandos da `(- 10 3)`, bien; con tres da `(+ 2 1)`, y el 3 se perdió: `list` arma una
lista de exactamente tres elementos. Los demás operandos ya forman una lista, `(cdddr llamada)`, y
la llamada nueva se arma sobre ella con `cons`, de atrás hacia adelante: delante de `(3)` va el
primer operando, `(1 3)`; delante, el segundo, `(2 1 3)`; y delante, el operador, `(+ 2 1 3)`.
Con dos operandos, `(cdddr llamada)` es `()`, y la misma construcción da `(- 10 3)`.

**Un dato, no una llamada.** La lista citada no se evalúa: es una S-expresión con la forma de una
llamada (sección 1.4). Los operandos son números literales, y se comparan directamente. Si fueran
expresiones, como `(- (+ 1 2) 10)`, habría que evaluarlas antes de comparar, y eso es lo que hace un
evaluador; el capítulo 10 escribe uno.

::: solucion 1-6-54
:::
