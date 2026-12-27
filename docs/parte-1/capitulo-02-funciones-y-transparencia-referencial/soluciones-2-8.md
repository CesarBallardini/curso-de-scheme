---
search: false
---

# Soluciones de la sección 2.8

Soluciones de los ejercicios de la sección «[2.8 Contratos](./seccion-2-8.md)» del
[capítulo 2](./index.md): los dos ★ del texto y los de su [práctica](./practica-2-8.md), en el
orden de la práctica. Las firmas como dato siguen la notación de la sección 2.4: los argumentos a
la izquierda de `->` (entre paréntesis si son más de uno), el resultado a la derecha, y las
variables de tipo `a`, `b`, `c` en el orden en que aparecen.

## Ejercicio 2-8-01 — La receta con cadenas {#ejercicio-2-8-01}

**La firma.** Entra una cadena y sale una cadena: `cadena -> cadena`, para las dos funciones. Que
la cadena no pueda ser vacía no entra en la firma, que habla de tipos: va en la precondición.

**El propósito.** «La cadena `s` sin su primer carácter», y «sin su último carácter». Una frase que
dice qué devuelve, sin decir cómo.

**Los ejemplos, antes que el código.** Se calculan a mano, y se eligen distintos entre sí:

- una palabra cualquiera: `"mate"` da `"ate"` y `"mat"`;
- el borde, una sola letra: `"a"` da la cadena vacía, `""`, en las dos;
- un carácter que no es una letra, un espacio: `" sol"` sin el primero es `"sol"`;
- una letra con tilde, que es un carácter como cualquier otro: `"Paraná"` sin el último es
  `"Paran"`.

**La definición.** `substring` (sección 1.5) recibe la cadena, la posición donde empieza la parte y
la posición donde termina, sin incluirla. Las posiciones van de 0 a `(string-length s)`. Sin el
primero, la parte empieza en 1 y llega hasta el final. Un primer intento razonable, pero
equivocado, resta 1 al final también:

```scheme sin-ejecutar
(define (sin-primer-caracter s)
  (substring s 1 (- (string-length s) 1)))

(sin-primer-caracter "mate")   ; ⇒ "at": se perdió también la e
(sin-primer-caracter "a")      ; ⇒ error: el final, 0, queda antes que el comienzo, 1
```

Los ejemplos lo detectan enseguida: el de `"mate"` falla, y el de una letra da un error. Sin el
último, la parte empieza en 0 y termina una posición antes del final.

::: solucion 2-8-01
:::

Las firmas de `primer-caracter` y `ultimo-caracter`, del ejercicio 1-5-14, son `cadena -> caracter`:
sale un carácter, como `#\m`, y no una cadena de una letra, como `"m"`. Son de tipos distintos:
`(string-append "a" #\m)` es un error.

**Lo que Verificar no ve.** Los `probar` del estudiante y el propósito. Las pruebas ocultas son
otras, y una solución puede pasarlas aunque sus ejemplos sean pobres.

**Otras soluciones.** Pasar la cadena a una lista de caracteres (`string->list`), quitar el primero
con `cdr` y volver a armar la cadena con `list->string`. Para el último, la lista se da vuelta con
`reverse`, se le quita el primero y se vuelve a dar vuelta. Es más larga y hace más trabajo, pero
usa solo operaciones de listas:

::: solucion 2-8-01 con-listas
:::

## Ejercicio 2-8-02 — Dominio y recorrido {#ejercicio-2-8-02}

**Los valores, primero.** `(nombre-del-producto yerba)` vale `yerba`: el `car` del par.
`(con-precio yerba 3500)` vale `(yerba . 3500)`, un par nuevo; `yerba` sigue valiendo
`(yerba . 3200)`. `precios-de` aplica `cdr` a cada producto. Las tres `lambda` dan 7, `"zzz"` y
`(3)`, y `char<?` vale un procedimiento.

**De los valores a las firmas.** Para cada procedimiento se mira qué recibe y qué devuelve en la
llamada, y se pasa de los valores a sus tipos:

- `nombre-del-producto` recibe `(yerba . 3200)`, un `(par-de simbolo numero)`, y devuelve `yerba`,
  un `simbolo`;
- `con-precio` recibe un producto y un número, y devuelve un producto: dos argumentos, entre
  paréntesis;
- `precios-de` recibe una lista de productos y devuelve una lista de números. Su tipo de entrada es
  compuesto dos veces: `(lista-de (par-de simbolo numero))`.

**El procedimiento que reemplaza a uno con efectos.** La fuente de este ejercicio tenía un
procedimiento que cambiaba el `cdr` de un par existente. `con-precio` hace lo mismo sin cambiar
nada: arma un par nuevo. Su firma lo muestra: devuelve un producto. Uno que modificara el par no
devolvería nada útil, y su firma no podría decir lo que hace.

**Las `lambda`.** Una `lambda` tiene firma aunque no tenga nombre. La tercera es la más difícil:
`(lambda (f x) (f (f x)))` aplica `f` a `x` y después a su propio resultado. Si `x` es de tipo `a`,
`f` recibe un `a`; como también recibe lo que devuelve, devuelve un `a`. La firma de `f` es
`(a -> a)`, y la de la `lambda`, `((a -> a) a) -> a`. Con `cdr`, `a` es una lista.

::: solucion 2-8-02
:::

**Ambigüedad.** `<` recibe cualquier cantidad de números, pero en R5RS `char<?` recibe dos
caracteres. Por eso la tabla pregunta por `char<?`: su firma tiene exactamente dos argumentos.

**Lo que Verificar no ve.** Las filas comparan la firma como dato, letra por letra:
`'((numero caracter) -> cadena)` pasa, y `'(numero caracter -> cadena)`, sin los paréntesis de los
argumentos, no pasa, aunque dice lo mismo en palabras.

## Ejercicio 2-8-03 — ¿De qué tipo es? {#ejercicio-2-8-03}

**Pertenecer a un tipo.** Un valor es de un tipo si es uno de los valores de ese conjunto. Las
trampas de la primera tabla son tres: un número entre comillas es una cadena; una lista con un solo
elemento de otro tipo ya no es una `(lista-de numero)`; y un nombre sin comillas dentro de una lista
citada es un símbolo, no una cadena. La lista vacía es una lista de cualquier tipo: no tiene ningún
elemento que lo impida.

**Bien tipada.** Una expresión está bien tipada si cada procedimiento recibe argumentos de los
tipos de su firma. Se revisa de adentro hacia afuera: en `(char-upcase (string-ref "ceibo" 0))`,
`string-ref` recibe una cadena y un número, y devuelve un carácter; `char-upcase` recibe ese
carácter. En `(car (string-length "abc"))`, `string-length` devuelve un número, y `car` pide un par.

::: solucion 2-8-03
:::

**Una mal tipada que da valor.** Scheme controla el tipo de cada primitiva al aplicarla, así que
toda expresión mal tipada de la tabla da error. No siempre es así con las funciones del
estudiante: `(fichas-restantes 3 10)`, de la sección, es correcta para los tipos y equivocada
para el propósito.

## Ejercicio 2-8-04 — Nombres para auxiliares {#ejercicio-2-8-04}

**Primero, qué hacen.** `p?` responde `#f` apenas encuentra dos palabras seguidas iguales, y `#t`
si llega al final sin encontrarlas: `(p? '(sol luna sol))` vale `#t`, aunque `sol` está dos veces,
porque no están seguidas. `q?` responde si todos los elementos son símbolos. `aux` devuelve la
distancia, en kilómetros, entre una ciudad y la base: 25 para Rafaela, en el kilómetro 95.

**Los nombres.** Por lo que devuelven: un predicado lleva `?` y dice qué afirma
(`sin-repetidas-seguidas?`, `todos-simbolos?`); una función que devuelve una distancia lleva un
sustantivo (`distancia-a-la-base`). Las opciones equivocadas fallan por razones distintas:
`verificar-lista` y `calcular-distancia` son órdenes; `repetidas?` afirma lo contrario de lo que
responde `p?`; `simbolo?` habla de un valor, no de una lista; `ciudad` nombra lo que entra.

**Las firmas.** `en-centimetros` recibe una altura, un `(par-de numero numero)`, y devuelve un
número. `diferencia-de-alturas` recibe dos alturas y devuelve un par con un símbolo y un número.

::: solucion 2-8-04
:::

**Ambigüedad.** El enunciado original pedía describir las auxiliares en prosa. La firma dice los
tipos; lo que cada número significa (metros, centímetros) va en el propósito.

## Ejercicio 2-8-05 — Pruebas que recorren cada rama {#ejercicio-2-8-05}

**Las ramas de la diferencia de alturas.** El `cond` tiene tres cláusulas: el primero más alto, el
segundo más alto, iguales. Un caso por cláusula, con el resultado calculado a mano:

- `(1 . 72)` y `(1 . 65)`: 172 cm contra 165 cm, el primero por 7;
- `(1 . 58)` y `(1 . 80)`: el segundo por 22;
- `(1 . 70)` y `(1 . 70)`: iguales, 0.

Un cuarto caso prueba `en-centimetros` con un cambio de metro: `(2 . 0)` y `(1 . 99)`, 200 cm
contra 199 cm.

**`sensacion`.** Tres tramos, así que tres cláusulas. El orden de las preguntas importa: si la
primera es `(< grados 12)`, la segunda ya sabe que la temperatura es por lo menos 12, y le basta
`(< grados 25)`. Los casos: uno típico por tramo (3, 18, 31) y los bordes, de los dos lados (11.9
y 12, 24.9 y 25). Una versión con el borde equivocado:

```scheme sin-ejecutar
(define (sensacion grados)
  (cond ((<= grados 12) 'frio)     ; con 12 da frio: el enunciado dice templado
        ((< grados 25) 'templado)
        (else 'calor)))
```

pasa los tres casos típicos y falla solo en el de 12. Sin ese caso, el error no se ve.

::: solucion 2-8-05
:::

**Lo que Verificar no ve.** Verificar comprueba que cada caso tenga el resultado correcto y que
haya uno por rama y uno en cada borde; no puede saber si el resultado se calculó a mano o se copió
de ejecutar la función. Copiarlo no sirve: si la función tuviera un error, el caso lo copiaría.

## Ejercicio 2-8-06 — El contrato de lo ya escrito {#ejercicio-2-8-06}

**Leer el código para escribir el contrato.** `suma-de-vectores` usa `car` y `cdr` de `u` y de
`v`, y los suma: cada argumento es un par de números, y el resultado, otro par. El propósito: «el
vector suma de `u` y `v`, componente por componente». `area-de-rectangulo` multiplica dos números.

**La traza.** En orden aplicativo, primero el argumento `(+ 2 3)`, después la llamada, y por último
la multiplicación:

```scheme sin-ejecutar
(area-de-rectangulo (+ 2 3) 4)
= (area-de-rectangulo 5 4)     ; regla 3: la primitiva +, en el operando
= (* 5 4)                      ; regla 4: el cuerpo, con base = 5 y altura = 4
= 20                           ; regla 3: la primitiva *
```

::: solucion 2-8-06
:::

**Lo que Verificar no ve.** El propósito y los ejemplos del estudiante, que son comentarios y
`probar` propios. Verificar mira la traza en tres puntos: la llamada, el paso con el argumento ya
evaluado y el cuerpo con los valores.

## Ejercicio 2-8-07 — Especificar antes de escribir {#ejercicio-2-8-07}

**Las firmas salen del enunciado.** Antes de escribir una línea de código, el enunciado dice qué
entra y qué sale:

- `vocal?`: un carácter, y una respuesta: `caracter -> booleano`;
- `repetida`: una cadena y un natural, y una cadena;
- `cantidad-de-mayores`: un número y una lista de números, y una cantidad;
- `desplazado`: un punto y dos números, y un punto;
- `sin-el-punto`: un punto y una lista de puntos, y otra lista de puntos.

**Las definiciones, con la plantilla de cada dato.** `repetida` recurre sobre el natural `n`
(sección 2.5): con 0, la cadena vacía; si no, `s` pegada a `s` repetida `n - 1` veces.
`cantidad-de-mayores` y `sin-el-punto` recurren sobre la lista (sección 1.8): con la vacía, 0 o la
vacía; si no, una cláusula para el caso en que el primero cuenta (o se quita) y otra para el resto.
`sin-el-punto` compara puntos con `equal?`, porque son pares: `eq?` daría `#f` con dos pares
iguales armados por separado.

::: solucion 2-8-07
:::

**Ambigüedad.** «Una vocal» se leyó como una vocal minúscula sin tilde: `#\A` y `#\á` no lo son.
Si se quisieran también las mayúsculas, alcanza con `(char-downcase c)` antes de buscar.

## Ejercicio 2-8-08 — Elegir la interfaz {#ejercicio-2-8-08}

**Dos maneras de decir lo mismo.** La interfaz A tiene una operación, y la restricción de una a
tres fichas está en su precondición: `(pila-tras-jugada 10 5)` vale 5, y nada lo impide salvo el
contrato. La interfaz B tiene tres operaciones, y la restricción está en los nombres: no existe la
de cuatro.

::: solucion 2-8-08
:::

**Cuál conviene.** Depende de quién usa la interfaz. Un jugador que elige con un número calculado
prefiere A: con B necesita un `cond` para traducir el número a una de las tres operaciones. Una
interfaz que no deja expresar jugadas inválidas, como B, evita errores, pero se ensancha si cambian
las reglas. En las dos, la cantidad de fichas de la pila sigue necesitando una precondición: ni
el tipo ni los nombres la dicen.

## Ejercicio 2-8-09 — Ecuaciones de tres pilas {#ejercicio-2-8-09}

**Las ecuaciones, antes que la representación.** Para cualquier `a`, `b` y `c`:

```scheme sin-ejecutar
(fichas (estado a b c) 1) = a
(fichas (estado a b c) 2) = b
(fichas (estado a b c) 3) = c
```

Con ellas, sin saber cómo se guarda un estado, se calcula `(total-de-fichas (estado 2 5 1))`: la
definición de `total-de-fichas` y las tres ecuaciones dan `(+ 2 5 1)`, 8.

**Una representación.** Una lista de tres números. `fichas` lee la posición `i - 1` con
`list-ref`, porque `list-ref` cuenta desde 0 y las pilas desde 1. Las ecuaciones son las pruebas:
Verificar las corre sobre esta representación y sobre otra, en la que un estado es un procedimiento
que recibe el número de pila. Las dos las cumplen, y por eso las dos sirven.

::: solucion 2-8-09
:::

**Otras soluciones.** Cualquier representación que cumpla las tres ecuaciones es correcta: un par
cuyo `cdr` es otro par, `(a . (b . c))`, también serviría. La que sigue es la misma lista, leída
con un `cond` y `car`, `cadr`, `caddr`:

::: solucion 2-8-09 con-cond
:::

## Ejercicio 2-8-10 — El nombre no alcanza {#ejercicio-2-8-10}

**Los valores.** Con extremos enteros y `desde <= hasta`, salen los enteros de `desde` a `hasta`,
los dos incluidos. Con `desde > hasta`, la primera pregunta del `if` ya es verdadera, y sale la
vacía: `(enteros-de-a 7 1)` vale `()`, no la cuenta regresiva. Con `desde` no entero, la función
suma 1 a algo que no es entero, y ningún elemento es entero: `(enteros-de-a 2.5 5)` vale
`(2.5 3.5 4.5)`. Con `hasta` no entero y `desde` entero, sale hasta el mayor entero que no lo
supera.

::: solucion 2-8-10
:::

**El contrato que hace falta.** El nombre sugiere la idea, pero deja preguntas sin responder. Un
contrato las responde:

```scheme sin-ejecutar
; firma: numero numero -> (lista-de numero)
; propósito: los enteros de desde a hasta, los dos incluidos, en orden creciente;
;   la lista vacía si desde > hasta.
; precondición: desde y hasta son enteros.
```

La otra posibilidad era cambiar la conducta: devolver la cuenta regresiva si `desde > hasta`. Las
dos son válidas; lo que no es válido es no decir cuál se eligió.

## Ejercicio 2-8-11 — Pruebas de caja negra {#ejercicio-2-8-11}

**Caja negra.** Las pruebas se diseñan mirando solo el contrato, sin el código. Cada caso que el
contrato distingue lleva su prueba.

**Empieza o termina.** El contrato distingue cuatro situaciones: empieza con la letra, termina con
ella, las dos cosas, ninguna. Un caso para cada una: `("mate" #\m #t)`, `("ceibo" #\o #t)`,
`("ala" #\a #t)`, `("sol" #\x #f)`. Y el borde de la precondición, una palabra de una letra, que
empieza y termina con la misma: `("y" #\y #t)` y `("y" #\z #f)`.

**La moneda.** Seis resultados posibles: un caso para cada uno, y uno en cada borde, el monto justo
de una moneda, como `(10 10)` y `(50 50)`, más uno apenas pasado, `(11 50)`. Un monto con
decimales, `(99.5 100)`, comprueba que la función no supone enteros.

**Las llamadas de Pascal.** Sin el código hay que contar a mano, con la regla del enunciado. Los
casos base hacen una sola llamada: `(3 0 1)`, `(3 3 1)` y `(0 0 1)`. Un caso interior se cuenta
como un árbol de llamadas: `(2 1)` llama a `(1 0)` y a `(1 1)`, que son base, así que son 3 llamadas.
`(4 2)` llama a `(3 1)` y a `(3 2)`; cada una de ellas hace 5 (la propia, una base y las 3 de un
`(2 1)`), y en total son 1 + 5 + 5 = 11.

::: solucion 2-8-11
:::

**Lo que Verificar no ve.** Que los casos se hayan pensado antes que el código: aquí el código no
está a la vista, y los resultados tienen que salir del contrato.

## Ejercicio 2-8-12 — Precondiciones {#ejercicio-2-8-12}

**El área verificada.** Primero se pregunta si `r` es un número; si no lo es, `(> r 0)` daría un
error, así que el orden de las preguntas dentro del `and` importa: `and` deja de evaluar en la
primera falsa. Si `r` es un número positivo, el área; si no, `#f`.

```scheme sin-ejecutar
(define (area-de-disco-verificada r)
  (if (and (> r 0) (number? r))    ; las preguntas al revés
      (* pi r r)
      #f))

(area-de-disco-verificada "tres")    ; ⇒ error: > recibe una cadena
```

::: solucion 2-8-12
:::

**Una precondición más estricta de lo necesario.** `multiplicada-y-sumada` pide tres naturales,
pero solo `b` controla la recursión: baja de a uno hasta 0. `a` y `c` solo se suman, y cualquier
número sirve: `(multiplicada-y-sumada 2.5 2 -1)` vale 4.0, que es 2.5 × 2 − 1. Con `b` igual a 1/2,
la cuenta pasa de largo el 0 y no termina. La precondición justa es «`b` es un natural».

**Tres maneras de tratar el dato fuera del dominio.** Devolver un valor especial obliga a quien
llama a mirarlo. Ajustar el dato da un resultado sin avisar que el dato era malo. Exigirlo en el
contrato deja la responsabilidad en quien llama. En la Parte I se usan la primera y la tercera.

**El mínimo de la vacía.** La ecuación pide un valor que `min` nunca elija, uno mayor que todos: el
elemento neutro de `min`, como 0 lo es de la suma y 1 del producto. R5RS no garantiza un número
así, así que el contrato excluye la lista vacía.

## Ejercicio 2-8-13 — Un intervalo dentro de otro {#ejercicio-2-8-13}

**Ejemplos primero.** Con `i` = [2, 5] y `j` = [0, 10], `i` está contenido. Al revés, no. Los
bordes: un intervalo está contenido en sí mismo, y uno que comparte un extremo también, si el otro
extremo queda adentro. Los degenerados: el punto [4, 4] está en [0, 5], y [2, 3] no está en el
punto [2, 2].

**La condición.** `i` está en `j` si empieza después (o igual) y termina antes (o igual):
$a_j \le a_i$ y $b_i \le b_j$. Con `<` en lugar de `<=`, fallarían todos los ejemplos de borde: un
intervalo no estaría en sí mismo.

::: solucion 2-8-13
:::

**Ambigüedad.** El enunciado supone `a <= b` en cada par. Con un par como `(5 . 2)`, que no es un
intervalo, el resultado no tiene sentido; la precondición lo excluye.

## Ejercicio 2-8-14 — Dos errores {#ejercicio-2-8-14}

**Los errores de `total-con-errores`.** Uno es el orden de las cláusulas: con 10 unidades o más, la
primera pregunta, `(> cantidad 5)`, ya es verdadera, y la cláusula del 20 % nunca se alcanza. La
entrada `(100 10)` lo delata: da 900 en lugar de 800. El otro es el borde: «desde 5» incluye el 5,
y `(> cantidad 5)` no. La entrada `(100 5)` da 500 en lugar de 450. La corrección pone primero la
pregunta más exigente y usa `>=`.

**La cuenta regresiva.** `regresiva-con-errores` tiene dos errores y le falta el dominio:

- con un `n` impar, `n - 2` salta el 0 y la recursión no termina;
- con un `n` par, el 0 no aparece: `(regresiva-con-errores 4)` vale `(4 2)` y no `(4 2 0)`;
- con un `n` que no es natural, tampoco termina.

La corrección separa las dos tareas, como `fosforos-verificados` en la sección: una función
controla el dominio una sola vez y llama a otra, `regresiva`, que confía en su precondición y para
en 0 o en 1, incluyéndolos.

::: solucion 2-8-14
:::

**Lo que Verificar no ve.** Que la entrada delate justo el error pedido: Verificar comprueba que
la del orden tenga 10 unidades o más, y que la del borde tenga 5.

## Ejercicio 2-8-15 — Casos que delatan {#ejercicio-2-8-15}

**El segmento.** `segmento-con-error?`, cuando el primero de `s` no coincide, avanza en `l`; pero
cuando coincide, avanza en los dos y sigue buscando el resto de `s` **en cualquier lugar** del resto
de `l`, salteando elementos. Responde si `s` aparece en orden, no si aparece seguida. Con
`s` = `(1 3)` y `l` = `(1 2 3)`, responde `#t`: el 1 coincide, y después saltea el 2 y encuentra el
3. Pero `(1 3)` no es un segmento de `(1 2 3)`.

**Creciente.** `creciente-con-error?` compara el primero con el segundo y después recurre sobre el
`cddr`: compara los pares (1.º, 2.º), (3.º, 4.º), … y nunca el 2.º con el 3.º. `(1 5 2 6)` lo
delata: 1 < 5 y 2 < 6, pero 5 > 2.

::: solucion 2-8-15
:::

**Cómo se encuentra el caso.** Leyendo el código, se busca qué comparación falta, y se arma la
entrada más chica en la que esa comparación sería la única falsa.

## Ejercicio 2-8-16 — Firmas simples y polimórficas {#ejercicio-2-8-16}

**Las simples.** Se lee cada definición y se mira qué primitivas reciben los argumentos: `+`, `/`,
`*`, `<` y `abs` piden números; `string-length`, una cadena; `char<?`, caracteres. El tipo del
resultado es el de la última operación: `even?` y `or` dan booleanos, `string-length` da un número.

**La polimórfica.** `primero-de-dos` no hace nada con sus argumentos: devuelve el primero. Sirve
para cualquier tipo, y los dos pueden ser de tipos distintos: `(a b) -> a`.

**Las composiciones.** `(componer car cdr)` aplica primero `cdr` y después `car`: el segundo
elemento. Si la lista es una `(lista-de a)`, el resultado es un `a`. `(componer string-length
symbol->string)` va de símbolo a cadena y de cadena a número.

::: solucion 2-8-16
:::

**Los errores de tipo llegan tarde.** `(componer 3 car)` no da error: `componer` arma la `lambda`
sin mirar sus argumentos. El error aparece al aplicarla, cuando la `lambda` intenta usar el 3 como
procedimiento. En Haskell, la misma expresión no compila.

::: haskell
Las firmas de este ejercicio, en Haskell. `Num a =>` dice que sirven para cualquier tipo numérico, y
`Ord a =>`, para cualquier tipo que se pueda ordenar: por eso una sola `fueraDeRango` sirve para
números y para caracteres, donde Scheme necesita dos funciones.

```haskell
masDos :: Num a => a -> a
mitad :: Fractional a => a -> a
producto :: Num a => a -> a -> a
cantidadDeCifras :: Show a => a -> Int
largoPar :: String -> Bool
fueraDeRango :: Ord a => a -> a -> a -> Bool
primeroDeDos :: a -> b -> a
sumaPar :: Integral a => a -> a -> Bool
parecidos :: (Num a, Ord a) => a -> a -> Bool
maximoDeTres :: Ord a => a -> a -> a -> a
```

`cantidadDeCifras` usa `show`, que convierte a texto cualquier valor de la clase `Show`, y
`length`, que devuelve un `Int`. `primeroDeDos` es `const`, de la biblioteca de Haskell.
:::

## Ejercicio 2-8-17 — Una interfaz, dos representaciones {#ejercicio-2-8-17}

**Las cinco operaciones, desde la gramática.** Una secuencia es `(vacia)` o `(nodo x s)`, así que:

- `vacia` es la lista `(vacia)`;
- `vacia?` mira el primer símbolo;
- `antepuesta` arma `(nodo x s)` con `list`;
- `primero` y `resto` leen la segunda y la tercera posición, con `cadr` y `caddr`.

Se comprueban con las ecuaciones: `(primero (antepuesta 'x s))` tiene que ser `x`, y
`(resto (antepuesta 'x s))`, `s`.

**Las tres que usan el contrato.** `todos-cumplen?` sigue la plantilla de una secuencia, con las
operaciones del contrato en lugar de `null?`, `car` y `cdr`: si es vacía, `#t`; si no, el primero
cumple y el resto también. Las otras dos son `todos-cumplen?` con `number?` y con `symbol?`.

**Por qué Verificar usa dos representaciones.** Después de probar con `(vacia)` y `(nodo x s)`, las
pruebas redefinen las cinco operaciones con las listas de Scheme y vuelven a llamar a
`todos-numeros?`. Si esa función usara `cadr` en lugar de `primero`, funcionaría con la primera
representación y fallaría con la segunda. Es el principio de abstracción de datos de la sección:
quien usa el tipo, usa solo su contrato.

::: solucion 2-8-17
:::

**Otras soluciones.** Cada una con su propia recursión, sin `todos-cumplen?`. Repite tres veces la
misma plantilla, que la solución escribe una sola vez, en `todos-cumplen?`, con el predicado como
argumento. El capítulo 5 hace de esa idea, pasar un procedimiento como argumento, su tema.

::: solucion 2-8-17 cada-una-con-su-recursion
:::
