---
search: false
---

# Soluciones de la sección 1.9

Soluciones de los ejercicios de la sección «[1.9 Otras formas](./seccion-1-9.md)» del [capítulo 1](./index.md): los
seis de la [práctica](./practica-1-9.md), primero los tres marcados con ★. Cada bloque de solución
tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio.

## Ejercicio 1-9-01 — Las formas nuevas en expresiones cortas {#ejercicio-1-9-01}

| Expresión | Valor | Por qué |
|---|---|---|
| `(force (delay (+ 1 2)))` | `3` | `force` cumple la promesa de calcular `(+ 1 2)` |
| `(car (cons 'listo (delay (car '()))))` | `listo` | la promesa se guarda en el `cdr` y nadie la fuerza: el `car` del vacío no se calcula |
| `(force (delay (car '())))` | error | ahora sí se fuerza, y el `car` de la lista vacía da error |
| `(car (force (cdr (cons 1 (delay (list 2 3))))))` | `2` | el `cdr` es la promesa; al forzarla da `(2 3)`, y su `car` es 2 |
| `(sort '(3 1 2) >)` | `(3 2 1)` | `>` hace que el mayor vaya primero |
| `(sort '("sol" "luna" "mar") string<?)` | `("luna" "mar" "sol")` | orden alfabético de cadenas |
| `(car (aleatorio 5 1))` | `0` | `k` está entre 0 y `n - 1`, y con `n` igual a 1 solo cabe el 0 |
| `(cdr (aleatorio 1 10))` | `33614` | la siguiente semilla; no se deduce, es una propiedad del generador |
| `(length '(λ x (x x)))` | `3` | tres elementos: el símbolo `λ`, el símbolo `x` y la lista `(x x)` |
| `(cadr '(λ x (x x)))` | `x` | el segundo elemento |
| `(eq? (car '(λ x x)) 'λ)` | `#t` | `λ` es un símbolo, y dos símbolos con el mismo nombre son el mismo |
| `(char->integer #\()` | `40` | `#\(` es un carácter, cuyo código es 40 |
| `(length (list #\( #\) #\.))` | `3` | tres caracteres, sin importar que sean delimitadores |
| `(string-length "(λ)")` | `3` | la cadena tiene tres caracteres: `(`, `λ` y `)` |
| `(sort '(2 1) car)` | error | `sort` llama a `car` con dos números, y `car` espera un par (y recibe además dos argumentos) |

**Las preguntas 2 y 3** son las dos caras de la misma regla. Una promesa es un valor corriente: se
puede guardar, pasar y devolver sin que su cálculo ocurra. Solo `force` lo dispara. La pregunta 2
vale `listo` porque el error de la promesa nunca se materializa, y la 3 da error porque se fuerza.

**La pregunta 7** es la que más sorprende. Con `n` igual a 1, el único entero entre 0 y `n - 1` es el
0, así que la respuesta no depende de la semilla. **La pregunta 8** no se puede calcular de cabeza:
se sabe por la ejecución, y no hace falta saber cómo se calcula. Lo que importa es que `(cdr
(aleatorio 1 10))` es la semilla para la próxima llamada, y que la misma llamada da el mismo par.

**La pregunta 14** cuenta los caracteres de la cadena `"(λ)"`: el paréntesis que abre, la λ y el que
cierra. Un paréntesis dentro de una cadena es un carácter más.

**La pregunta 15.** El criterio de `sort` recibe dos argumentos; `car` recibe uno, y además `2` no es
un par. Cualquiera de las dos cosas da el error.

::: solucion 1-9-01
:::

## Ejercicio 1-9-02 — Ordenar {#ejercicio-1-9-02}

**Ejemplos primero.** `(de-mayor-a-menor '(4 9 1 7))` es `(9 7 4 1)`; con repetidos, `'(2 5 2 5 1)`
da `(5 5 2 2 1)`; con la lista vacía, la lista vacía. `(por-largo '("manzana" "uva" "pera"))` es
`("uva" "pera" "manzana")`: 3, 4 y 7 letras.

**El criterio.** `sort` ya hace el trabajo, y la pregunta es solo qué procedimiento de dos
argumentos dice que el primero va antes que el segundo. Para ordenar números del mayor al menor, el
primero va antes cuando es **mayor**: es `>`, tal cual, sin escribir nada. Para ordenar por largo,
el primero va antes cuando su largo es menor, y no existe un primitivo que lo diga: hay que
escribirlo, con `string-length` y `<`, como el `mas-corta?` de la sección.

**Un primer intento** pasa `<` y no `>`:

```scheme
(define (de-mayor-a-menor numeros)
  (sort numeros <))
(de-mayor-a-menor '(4 9 1 7))
```

Da `(1 4 7 9)`: el orden ascendente. Cambiar el criterio cambia el orden, y no hay que escribir otra
cosa. Con `>` queda bien.

**Estabilidad.** En `'("mate" "sol" "luna" "mar")`, `"mate"` y `"luna"` tienen cuatro letras, y
`"sol"` y `"mar"`, tres. El resultado esperado es `("sol" "mar" "mate" "luna")`: los de tres letras
en el orden en que aparecían, `"sol"` antes que `"mar"`, y los de cuatro también, `"mate"` antes que
`"luna"`. Como `sort` del curso es estable, el criterio estricto `<` alcanza; con un criterio que
dijera «menor o igual», los empates podrían quedar en otro orden en otras bibliotecas.

**Ambigüedades.** El enunciado no dice si `por-largo` modifica la lista: no puede, porque en la Parte I
no hay mutación, y `sort` devuelve una lista nueva. La segunda prueba comprueba que la original no
cambia.

::: solucion 1-9-02
:::

### Otras soluciones

El criterio se puede escribir en el mismo lugar con un `lambda`, sin darle nombre:

::: solucion 1-9-02 con-lambda Con lambda
:::

## Ejercicio 1-9-03 — Dos dados {#ejercicio-1-9-03}

**Ejemplos primero.** Con la semilla 1, `(aleatorio 1 6)` vale `(2 . 33614)`: el primer dado es
1 + 2 = 3. Con la semilla que dejó, `(aleatorio 33614 6)` vale `(3 . 564967305)`: el segundo dado
es 1 + 3 = 4. El resultado de `(dos-dados 1)` es `(3 4 564967305)`. Los números salen de ejecutar
el generador: no hay que calcularlos a mano.

**Los pasos.** Hay dos llamadas a `aleatorio`, y la segunda necesita lo que devolvió la primera: su
semilla. Un primer intento llama dos veces con la misma semilla:

```scheme
(define (dos-dados semilla)
  (list (+ 1 (car (aleatorio semilla 6)))
        (+ 1 (car (aleatorio semilla 6)))
        semilla))
(dos-dados 1)
```

Da `(3 3 1)`: los dos dados son iguales, y la semilla final es la misma. **La misma semilla da el
mismo resultado**, y los dos dados salen idénticos; además, la próxima tirada repetiría esta. Hay que
guardar el par que devuelve la primera llamada, y pasar su `cdr` a la segunda. Dos nombres
encadenados, cada uno usando el anterior: es un `let*` (sección 1.7).

**El `let*`.** `uno` es el par de la primera tirada y `otro` el de la segunda, que usa `(cdr uno)`.
El resultado junta `(+ 1 (car uno))`, `(+ 1 (car otro))` y la semilla que dejó la segunda, `(cdr otro)`.
Esa semilla se devuelve para que quien llama pueda seguir tirando. Un `let` no serviría: el
segundo nombre usa el primero.

**Ambigüedades.** El enunciado no dice qué semilla se devuelve; la más útil es la última, porque
permite encadenar tiradas.

::: solucion 1-9-03
:::

### Otras soluciones

Un `let*` es una cadena de `lambda` aplicadas (sección 1.7): la misma solución, sin `let*`.

::: solucion 1-9-03 con-lambda Con lambda
:::

## Ejercicio 1-9-04 — ¿Qué es cada texto? {#ejercicio-1-9-04}

| Texto | Clase | Por qué |
|---|---|---|
| `λ` | símbolo | una letra griega es una letra más de un nombre |
| `#\λ` | carácter | `#\` y el carácter |
| `"λ"` | cadena | entre comillas |
| `(λ)` | lista | una lista de un elemento, el símbolo `λ` |
| `#\(` | carácter | `#\` seguido de un paréntesis: no abre ninguna lista |
| `"("` | cadena | un paréntesis entre comillas es el texto de una cadena de un carácter |
| `#\.` | carácter | no es el punto de un par |
| `.5` | número | el punto es parte del número, `0.5` |
| `(#\( #\))` | lista | una lista de dos caracteres: el primero abre y el último cierra la lista |

**Lo que distingue estos textos** es la primera marca: un `#\` al principio, un carácter; unas
comillas, una cadena; un paréntesis que abre, una lista; un número que se lee como tal, un número;
y lo demás, un símbolo. `#\(` y `"("` se parecen y son clases distintas: el primero es un carácter,
y el segundo, una cadena que contiene ese carácter.

::: solucion 1-9-04
:::

## Ejercicio 1-9-05 — Reconocer una abstracción {#ejercicio-1-9-05}

**Ejemplos primero.** `(abstraccion? '(λ x x))` es `#t`, y también `(λ y (y y))`. `(x y)` es una
lista de dos elementos: no. `(λ x)` tiene un elemento de menos, y `(λ x x x)` uno de más. `λ` solo
no es una lista, y `(lambda x x)` empieza con otro símbolo.

**Las condiciones.** Una abstracción cumple tres cosas, y las tres hacen falta: es una lista, tiene
tres elementos y su primer elemento es `λ`. Se combinan con `and`. El orden importa:
`length` da error si el dato no es una lista, y el caso `'λ` es un dato de las pruebas. Un
primer intento omite la primera condición:

```scheme
(define (abstraccion? dato)
  (and (= (length dato) 3)
       (eq? (car dato) 'λ)))
(abstraccion? '(λ x x))
(abstraccion? 'λ)
```

El primero da `#t`, pero el segundo da error: `length` no acepta un símbolo. La condición `(list?
dato)` va **primero**, y como `and` se detiene en el primer `#f`, las demás no se evalúan cuando el
dato no es una lista.

**`parametro-de`** es el segundo elemento: `cadr`. El procedimiento supone que el dato es una
abstracción; no lo comprueba.

::: solucion 1-9-05
:::

## Ejercicio 1-9-06 — Los dos primeros de un flujo {#ejercicio-1-9-06}

**Ejemplos primero.** El flujo de los naturales desde 1 es `(1 . <promesa>)`, y forzar su `cdr`
da el par que empieza en 2. Los dos primeros son `(1 2)`. Con `(cons 'a (delay (cons 'b (delay
'()))))`, los dos primeros son `(a b)`.

**Los pasos.** El primero es el `car` del flujo. El segundo está dentro de la promesa: hay que
forzar el `cdr`, que da otro par, y tomar su `car`. Un primer intento se olvida del `force`:

```scheme
(define (desde n) (cons n (delay (desde (+ n 1)))))
(define (primeros-dos flujo)
  (list (car flujo) (car (cdr flujo))))
(primeros-dos (desde 1))
```

Da un error: el `cdr` es una promesa, no un par, y `car` no sabe tomar el primero de una promesa. Con
`(force (cdr flujo))` el `car` recibe el par que la promesa guardaba.

::: solucion 1-9-06
:::
