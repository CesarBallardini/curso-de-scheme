---
search: false
---

# Soluciones de la sección 5.9

Soluciones de los ejercicios de la sección «[5.9 Búsqueda](./seccion-5-9.md)» del
[capítulo 5](./index.md): el ★ del texto y los de su [práctica](./practica-5-9.md), en el orden de
la práctica.

## Ejercicio 5-9-01 — Permutaciones {#ejercicio-5-9-01}

**Ejemplos primero.** Las permutaciones de `(a b c)` son seis. Agrupadas por su primer elemento:

| Empiezan con | Lo que sigue | Permutaciones |
|---|---|---|
| `a` | las de `(b c)`: `(b c)`, `(c b)` | `(a b c)`, `(a c b)` |
| `b` | las de `(a c)`: `(a c)`, `(c a)` | `(b a c)`, `(b c a)` |
| `c` | las de `(a b)`: `(a b)`, `(b a)` | `(c a b)`, `(c b a)` |

Cada fila es un problema del mismo tipo, más chico: las permutaciones de la lista sin el elemento
que va adelante. La lista vacía tiene **una** permutación, la vacía, y no ninguna: es la misma razón
por la que `(combinaciones 0 l)` da `(())` en la sección 5.2. Si el caso base fuera `'()`, ningún
`cons` tendría a qué anteponer, y todo daría `()`.

**Diseño en cuatro pasos.**

1. **Un ejemplo:** `(permutaciones '(a b c))`, la tabla de arriba.
2. **Su estructura:** una fila por cada `x` de la lista; en cada fila, `x` delante de cada
   permutación de `(sin-primero x l)`.
3. **El resultado de lo más chico:** se supone que `(permutaciones (sin-primero x l))` ya da todas
   las permutaciones de la lista sin `x`.
4. **Cómo combinar:** `(map (lambda (p) (cons x p)) …)` arma la fila de `x`, y `mapeo-aplanado`
   recorre los `x` y junta las filas en una sola lista.

Con `map` en lugar de `mapeo-aplanado` afuera, el resultado tendría un nivel de más, una lista por
fila:

```scheme sin-ejecutar
(map (lambda (x)
       (map (lambda (p) (cons x p)) (permutaciones (sin-primero x l))))
     l)
; con l = (a b), aun si las permutaciones de cada resto estuvieran bien:
; (((a b)) ((b a)))   en lugar de ((a b) (b a))
```

y además cada llamada recursiva devolvería su resultado con ese nivel de más, que se acumula. `mapeo-aplanado` es justo el paso que falta: el
de `append` entre las filas.

::: solucion 5-9-01
:::

**Cuántas son.** Para una lista de n elementos hay n filas, cada una con las permutaciones de n − 1
elementos: $n \cdot (n-1) \cdots 1 = n!$. Con 5 son 120, con 8 son 40 320. Las ocho reinas
generadas como permutaciones de `(1 2 … 8)` y filtradas al final probarían 40 320 tableros completos,
contra los menos de 16 000 nodos de la búsqueda columna por columna del ejemplo, que poda.

**Repetidos.** `sin-primero` quita solo la primera aparición, así que con elementos repetidos
aparecen permutaciones iguales: `(permutaciones '(a a))` da `((a a) (a a))`. Con elementos distintos
no hay repetidas; una prueba lo comprueba con una lista de cuatro.

**Lo que Verificar no ve.** Que la solución use `mapeo-aplanado` y `sin-primero`: las pruebas comparan
valores. Tampoco mira el orden: compara el resultado como un conjunto, contando cuántas de las
permutaciones esperadas están (con `member`) y comparando el largo. Así pasa también la versión por
inserción, que da otro orden.

**Reordenar las letras.** Una palabra se convierte en lista de caracteres con `string->list`, y de
vuelta con `list->string`:

```scheme
(define (mapeo-aplanado f l)
  (if (null? l)
      '()
      (append (f (car l)) (mapeo-aplanado f (cdr l)))))

(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (cons (car l) (sin-primero x (cdr l))))))

(define (permutaciones l)
  (if (null? l)
      '(())
      (mapeo-aplanado (lambda (x)
                        (map (lambda (p) (cons x p))
                             (permutaciones (sin-primero x l))))
                      l)))

(map list->string (permutaciones (string->list "sol")))
```

da `("sol" "slo" "osl" "ols" "lso" "los")`. Con un diccionario, quedarse con las que son palabras
es un `filtrar`: los anagramas del ejercicio 3-6-45.

**Otras soluciones.** El `map` de adentro es `antepuesto-a-cada-una`, del ejemplo 5-2-combinaciones:

::: solucion 5-9-01 con-antepuesto
:::

La otra manera de pensar las permutaciones va por el primero y no por cada elemento: el primero se
inserta en cada lugar de cada permutación del resto. Es la solución generativa que analiza el
ejercicio 477 de *How to Design Programs* y la que escribió el ejercicio 3-6-45; con
`mapeo-aplanado`, `insertado-en-cada-palabra` deja de hacer falta. Da las mismas permutaciones en
otro orden.

::: solucion 5-9-01 por-insercion
:::

**Referencias.** `mapeo-aplanado` y `antepuesto-a-cada-una` son del ejemplo 5-2-combinaciones;
`sin-primero`, del ejemplo 3-2-sin-primero. El ejercicio 3-6-45 escribe las permutaciones por
inserción y los anagramas. *Structure and Interpretation of Computer Programs* (sección 2.2.3) arma
las permutaciones de un conjunto con el mismo esquema, como ejemplo de los mapeos anidados.
Las permutaciones vuelven en la práctica: el amigo invisible (5-9-10), los grafos isomorfos
(5-9-12) y la conjetura de Von Koch (5-9-34).

## Ejercicio 5-9-02 — Reinas que se amenazan {#ejercicio-5-9-02}

**Ejemplos primero.** Con la reina en `(2 . 2)` de un tablero de 4 por 4, las casillas que amenaza
son las de su fila, las de su columna y las de sus dos diagonales:

| Otra casilla | Diferencia de columnas | Diferencia de filas | ¿Amenaza? | Por qué |
|---|---|---|---|---|
| `(4 . 2)` | 2 | 0 | sí | misma fila |
| `(2 . 4)` | 0 | 2 | sí | misma columna |
| `(4 . 4)` | 2 | 2 | sí | diagonal que baja |
| `(3 . 1)` | 1 | −1 | sí | diagonal que sube |
| `(3 . 4)` | 1 | 2 | no | un salto de caballo |
| `(4 . 1)` | 2 | −1 | no | |

**A. Tres preguntas.** La fila y la columna se comparan con `=`. La diagonal es la regla del ejemplo
5-9-ocho-reinas: dos casillas están en la misma diagonal cuando se separan tanto en columnas como en
filas. La diagonal que baja tiene las dos diferencias con el mismo signo, y la que sube, con signos
distintos: comparar los **valores absolutos** cubre las dos de una vez, y no importa qué casilla se
nombra primero.

**B. Dos `map`, uno dentro del otro.** El tablero es una lista de filas, y cada fila es una lista de
caracteres convertida en cadena. El `map` de afuera recorre las filas, `(intervalo 1 n)`; el de
adentro, las columnas de esa fila, y para cada columna `c` pregunta si `(cons c f)` está entre las
reinas. `member` compara con `equal?`, así que encuentra un par igual aunque no sea el mismo par: es
la misma razón por la que se usa `member` y no `memq`. Las reinas pueden venir en cualquier orden.

::: solucion 5-9-02
:::

**Relación con `se-amenazan?`.** El ejemplo de las ocho reinas no guarda columnas: la colocación es la
lista de las filas, y la columna se deduce de la posición. Por eso `se-amenazan? f g d` recibe las dos
filas y la distancia entre las columnas, y nunca pregunta por la misma columna, que en una colocación
no puede pasar. Con casillas, la distancia es `(abs (- (car c1) (car c2)))`; si es 0, `se-amenazan?`
solo ve la misma fila, así que la columna se pregunta aparte:

::: solucion 5-9-02 con-se-amenazan
:::

La misma alternativa saca la fila a una función con nombre, `fila-dibujada`, para que el `map` de
afuera se lea como «una fila dibujada por cada fila».

**Ambigüedad del enunciado.** `amenaza?` pide casillas distintas: con la misma casilla dos veces da
`#t` (comparten fila), pero dos reinas no pueden estar en el mismo lugar, y las pruebas no lo
preguntan. `dibujo-del-tablero` no revisa nada: dibuja también reinas que se amenazan, y una casilla
fuera del tablero no aparece.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `dibujo-del-tablero` usa `map` o
recursión.

**Referencias.** `se-amenazan?` y la colocación como lista de filas, del ejemplo 5-9-ocho-reinas;
`intervalo`, de la sección 3.6; un `map` dentro de otro para armar una grilla, como en la matriz
identidad del ejercicio 5-8-02. El ejercicio 5-9-03 usa `amenaza?` para quitar del tablero las
casillas que ataca una reina, y para decidir si una lista de casillas resuelve las n reinas.

## Ejercicio 5-9-03 — El tablero y el verificador {#ejercicio-5-9-03}

**Ejemplos primero.** En el tablero de 4 por 4, cada reina que se pone achica la lista de casillas
libres. Con la primera reina en una esquina:

| Después de poner | Casillas libres | Cuántas |
|---|---|---|
| nada | las 16 | 16 |
| `(1 . 1)` | `(2 . 3) (2 . 4) (3 . 2) (3 . 4) (4 . 2) (4 . 3)` | 6 |
| `(1 . 1)` y `(2 . 3)` | `(4 . 2)` | 1 |
| `(1 . 1)`, `(2 . 3)` y `(4 . 2)` | ninguna | 0 |

Con tres reinas puestas y la columna 3 todavía vacía, no queda dónde poner la cuarta: la esquina no
sirve. Empezando por `(2 . 1)`, en cambio, quedan 6, después 3 con `(4 . 2)`, después 1 con
`(1 . 3)`, y la cuarta reina va en `(3 . 4)`, la última libre.

**A. Las tres auxiliares.**

- **El tablero inicial.** Cada columna `c` da la lista de sus n casillas,
  `(map (lambda (f) (cons c f)) (intervalo 1 n))`, y `mapeo-aplanado` junta las de todas las
  columnas en una sola lista: es el mismo generador de pares que arma las colocaciones del ejemplo
  5-9-ocho-reinas, ahora con casillas.
- **Poner una reina** es filtrar: se quedan las casillas que la reina no amenaza. Su propia casilla
  sale sola, porque `amenaza?` dice `#t` para una casilla consigo misma (comparten la fila). `filtrar`
  conserva el orden, así que el tablero sigue ordenado por columnas.
- **Las casillas libres** son el tablero mismo: con esta representación, la tercera función no hace
  nada. Esa es la razón de elegirla: el trabajo se hace una vez, al poner cada reina, y preguntar
  dónde se puede poner la siguiente no cuesta nada. Con la representación del ejercicio 5-9-02, la
  lista de reinas, `casillas-libres` tendría que filtrar las n² casillas contra todas las reinas cada
  vez.

**B. Una función que devuelve un predicado.** `verificador-de-reinas` recibe `n` y devuelve una
`lambda` de un argumento, la lista de casillas. El `n` queda guardado en esa `lambda`: cada llamada a
`verificador-de-reinas` arma un predicado distinto, y por eso una prueba puede tener el de 4 y el de
5 a la vez. Las tres condiciones van con `and`, en el orden más barato primero: el largo, que cuesta
un recorrido; que cada casilla esté dentro, con `todos?`; y la amenaza, con `todos?` sobre los pares.
`(combinaciones 2 casillas)` da cada par una sola vez, sin la casilla consigo misma, y por eso una
casilla repetida se detecta: el par `((1 . 3) (1 . 3))` comparte fila.

::: solucion 5-9-03
:::

**Generar y probar con el verificador.** El verificador ya alcanza para resolver las 4 reinas a lo
bruto: generar todas las maneras de elegir 4 casillas de las 16 y quedarse con las que lo cumplen.

```scheme sin-ejecutar
(length (combinaciones 4 (tablero-inicial 4)))                       ; ⇒ 1820
(filtrar (verificador-de-reinas 4) (combinaciones 4 (tablero-inicial 4)))
; ⇒ (((1 . 2) (2 . 4) (3 . 1) (4 . 3)) ((1 . 3) (2 . 1) (3 . 4) (4 . 2)))
```

Son 1820 candidatos para 2 soluciones; con 5 por 5 son 53 130 para 10, y con 8 por 8, más de 4 mil
millones. El ejemplo de las ocho reinas genera mucho menos porque pone una reina por columna y
prueba cada reina nueva apenas la pone; el ejercicio 5-9-18 hace lo mismo con el tablero de casillas
libres, que ya no contiene las casillas amenazadas.

**Otras soluciones.** Sin la lista de pares: la primera casilla no amenaza a ninguna de las que la
siguen, y el resto tampoco tiene amenazas. Cada par se mira una vez, como con `combinaciones`:

::: solucion 5-9-03 sin-combinaciones
:::

**Ambigüedad del enunciado.** `tablero-con-reina` supone que la reina va en una casilla libre; si no,
el resultado no es el de ningún tablero real (las otras reinas que la amenazan no se enteran). El
verificador no pide un orden de las casillas, ni una reina por columna escrita en orden: la misma
solución en otro orden también es `#t`.

**Lo que Verificar no ve.** Si el verificador usa `combinaciones` o una recursión, o si arma el
tablero con `mapeo-aplanado`: las pruebas solo comparan valores.

**Referencias.** `amenaza?`, del ejercicio 5-9-02; `combinaciones`, del ejemplo
5-2-combinaciones; las funciones que devuelven funciones, de la sección 5.3. El ejercicio 5-9-18
completa las reinas sobre un tablero empezado con este tablero de casillas libres, y prueba sus
soluciones con un verificador como este.

## Ejercicio 5-9-04 — Suma de subconjunto {#ejercicio-5-9-04}

**El espacio de búsqueda, a mano.** Una lista de 4 números tiene $2^4 = 16$ subconjuntos: cada número
va o no va. Con `(2 8 3 5)` y el objetivo 10, agrupados por cardinal:

| Cardinal | Subconjuntos (y su suma) | Suman 10 |
|---|---|---|
| 0 | `()` (0) | — |
| 1 | `(2)` (2), `(8)` (8), `(3)` (3), `(5)` (5) | — |
| 2 | `(2 8)` (10), `(2 3)` (5), `(2 5)` (7), `(8 3)` (11), `(8 5)` (13), `(3 5)` (8) | `(2 8)` |
| 3 | `(2 8 3)` (13), `(2 8 5)` (15), `(2 3 5)` (10), `(8 3 5)` (16) | `(2 3 5)` |
| 4 | `(2 8 3 5)` (18) | — |

Hay dos éxitos entre 16 candidatos. Con 10 números, los candidatos son $2^{10} = 1024$, y con 12,
4096: cada número más duplica la cuenta.

**A. Generar y probar.** El generador ya está escrito: `subconjuntos`, del ejercicio 5-2-18. La prueba
de un candidato `s` es una pregunta sobre su suma, `(= (apply + s) objetivo)`, y la combinación es
`filtrar` con esa prueba como `lambda`, que ve `objetivo` porque está escrita adentro de la función.
El resultado es la **lista de éxitos**: vacía si ningún subconjunto suma el objetivo, y «hay
solución» es `(not (null? (subconjuntos-que-suman objetivo l)))`. El orden de los éxitos es el que
traen de `subconjuntos`: primero los que no llevan al primero, y por eso `(2 3 5)` sale antes que
`(2 8)`.

**B y C. Otras pruebas, el mismo generador.** Los de cardinal `k` se filtran por su largo, y los de
la parte C, por las dos condiciones juntas, con `and`. Cambia la prueba; el generador y `filtrar`
quedan como estaban.

::: solucion 5-9-04
:::

La parte A no pide números positivos: con `(3 -2 5 0)` y el objetivo 3, los éxitos son `(3)`,
`(3 0)`, `(-2 5)` y `(-2 5 0)`. El cero y el negativo no molestan a quien genera todo.

**D. Podar.** `subconjuntos` arma los 1024 subconjuntos de `(1 2 … 10)` aunque el objetivo sea 3 y
casi todos se pasen enseguida. Para no armarlos, la prueba se adelanta a la generación, como en
`colocaciones` del ejemplo 5-9-ocho-reinas: cada llamada recibe **lo que falta** sumar y decide sobre
el primero de la lista, como `maneras-de-cambiar` del ejercicio 3-10-16, que en lugar de contar
las maneras ahora las devuelve.

1. **Un ejemplo:** con `(2 8 3 5)` y 10, los éxitos son `(2 8)` y `(2 3 5)`.
2. **Su estructura:** el primero, 2, va o no va.
3. **Los resultados de las llamadas más chicas:** sin el 2, faltan 10 con `(8 3 5)`, y no hay
   ninguno; con el 2, faltan 8 con `(8 3 5)`, y hay dos: `(8)` y `(3 5)`.
4. **Cómo se combinan:** se juntan los que no llevan al 2 con el 2 delante de cada uno de los que
   juntan 8: `(2 8)` y `(2 3 5)`.

Los casos base salen de lo que falta. Si falta 0, hay exactamente una manera de terminar: no agregar
nada más, y el resultado es `(())`, la lista que tiene al subconjunto vacío. Si lo que falta es
negativo, el subconjunto ya se pasó: ninguna, `()`. Si no quedan números y falta algo, tampoco.

**Una versión que pierde soluciones.** El orden de los casos importa:

```scheme sin-ejecutar
(define (subconjuntos-de-positivos-que-suman objetivo l)
  (cond ((null? l) '())
        ((= objetivo 0) (list '()))
        ...))
```

Con `(2 8)` y 10, después de usar el 2 y el 8 la lista queda vacía y falta 0: la primera cláusula
responde `()` antes de que la segunda vea que ya se llegó, y `(2 8)` se pierde. Un éxito puede
completarse justo con el último número, así que «falta 0» se pregunta primero.

**Cuánto se ahorra.** Con `(1 2 … 10)`, la versión que poda hace 55 llamadas para el objetivo 3, y
709 para el objetivo 15, contra los 1024 subconjuntos que arma `subconjuntos`. Con `(1 2 … 12)` y el
objetivo 30, cerca de la mitad de la suma total, la poda casi no corta nada: 4549 llamadas para
4096 subconjuntos. La poda rinde cuando el objetivo es chico frente a la suma de la lista. Se puede
cortar más: si lo que falta es mayor que la suma de todo lo que queda, tampoco hay éxito por ese
camino.

**Lo que Verificar no ve.** Las pruebas comparan las listas de éxitos, sin mirar el orden: no ven si
la parte D genera todos los subconjuntos y filtra, ni si la parte B filtra por el largo o usa
`combinaciones`. La parte D da un valor equivocado con números que no son positivos, y por eso sus
pruebas solo usan positivos. Con `(5 -2)` y el objetivo 3, después de usar el 5 falta −2, y la poda
corta antes de ver que el −2 lo arregla: `(5 -2)` se pierde. Con `(3 0)` y el objetivo 3, al usar el
3 ya no falta nada, y la respuesta `(())` no deja agregar el cero: `(3 0)` también se pierde. La
precondición está en el nombre.

**Otras soluciones.** Los de `k` elementos son las combinaciones de `k` elementos del ejemplo
5-2-combinaciones, que generan solo los de ese tamaño: 210 de cuatro elementos entre diez, contra
los 1024 subconjuntos. La parte C filtra esas combinaciones por la suma:

::: solucion 5-9-04 con-combinaciones
:::

La poda también sirve para el cardinal: cada llamada sabe cuántos elementos faltan y cuánto falta
sumar, y no extiende un subconjunto que ya tiene `k`. Así escrita, la parte C no pide números
positivos, porque el que corta es el cardinal y no la suma:

::: solucion 5-9-04 podar-tambien-el-cardinal
:::

**Referencias.** `subconjuntos` es del ejercicio 5-2-18, que anunciaba esta vuelta: generar todos los
subconjuntos y quedarse con los que cumplen una condición. `combinaciones` es del ejemplo
5-2-combinaciones; la recursión de la parte D es la de `maneras-de-cambiar` (ejercicio 3-10-16) y la
de `cajas-posibles` del ejemplo 5-9-mochila, sin repetir el primero. Para quedarse con el primer éxito
sin calcular los demás hace falta evaluar de a poco: es la búsqueda perezosa del capítulo 6.

## Ejercicio 5-9-05 — Dar el cambio {#ejercicio-5-9-05}

**A. Ejemplos primero.** Las maneras de dar 7 con monedas de 5, 2 y 1, empezando por las que usan
las monedas más grandes:

| Monedas de 5 | Monedas de 2 | Monedas de 1 | Manera |
|---|---|---|---|
| 1 | 1 | 0 | `(5 2)` |
| 1 | 0 | 2 | `(5 1 1)` |
| 0 | 3 | 1 | `(2 2 2 1)` |
| 0 | 2 | 3 | `(2 2 1 1 1)` |
| 0 | 1 | 5 | `(2 1 1 1 1 1)` |
| 0 | 0 | 7 | `(1 1 1 1 1 1 1)` |

Son 6, y `(maneras-de-cambiar 7 '(5 2 1))` del ejercicio 3-10-16 da 6.

**De contar a listar.** `maneras-de-cambiar` tiene tres casos, y cada uno cambia el número que
devolvía por la lista de las maneras que ese número contaba:

| Caso | `maneras-de-cambiar` | `maneras-de-dar` |
|---|---|---|
| monto 0 | `1`: una manera, no dar nada | `(())`: la lista con la manera vacía |
| monto negativo o sin monedas | `0`: ninguna | `()`: la lista sin maneras |
| si no | la suma de las dos cuentas | `append` de las dos listas |

En el caso recursivo, la rama que usa una moneda de la primera clase cuenta las maneras de dar lo que
falta; para **listarlas**, a cada una de esas maneras le falta la moneda que se usó, y `map` la pone
adelante. Como las clases vienen en orden decreciente y la recursión nunca vuelve a una clase ya
descartada, cada manera sale en orden decreciente sin ordenarla. El largo de la lista es la cuenta:
el 1 se volvió una lista de largo 1, el 0, una de largo 0, y `append` suma los largos como `+`
sumaba las cuentas.

::: solucion 5-9-05
:::

**Una versión que falla.** Si el monto 0 devuelve `()` en lugar de `(())`, `map` no tiene a quién
anteponer la moneda y todas las ramas terminan vacías: `(maneras-de-dar 7 '(5 2 1))` da `()`. Es el
mismo error que contar con 0 en lugar de 1 en el caso base: la manera vacía es una manera.

**Ambigüedad.** El enunciado pide los valores en orden decreciente. Si vinieran desordenados, la
recursión sigue dando todas las maneras, una sola vez cada una, pero cada manera sale en el orden de
la lista de valores, no en orden decreciente.

**B. Completar la recursión.** Los tres huecos salen de los mismos tres pasos:

- con 0 monedas el único monto es 0: `(list 0)`, no `()`, por la misma razón que el monto 0 de la
  parte A;
- sin clases de monedas no se puede elegir ninguna: `()`;
- si la primera de las `n` monedas es de la primera clase, el monto es su valor más el monto de las
  otras `n − 1`: la función que se aplica con `map` es `(lambda (m) (+ (car monedas) m))`, la
  sección de `+` con el primer argumento fijo, `(seccion-izquierda + (car monedas))`, de la sección
  5.3.

Con tres clases de monedas, los montos son tantos como las maneras de elegir cuántas monedas de cada
clase se usan: $\binom{n+2}{2}$, es decir 6 con dos monedas, 10 con tres y 15 con cuatro.

**Un monto que se repite.** Hasta 8 monedas, cada elección da un monto distinto. Con 9 aparecen dos
elecciones con el mismo monto: nueve monedas de 5 y cuatro de 10 con cinco de 1 dan 45 las dos, y la
lista tiene 55 montos con 54 distintos. El enunciado pide un monto por elección, así que el 45 va dos
veces; si se quisieran los montos distintos, `sin-repetidos` de la sección 3.5 se los quita.

**Lo que Verificar no ve.** Las pruebas de la parte A comparan como conjuntos y miran que cada manera
sume el monto y sea decreciente; las de la parte B ordenan los montos con `sort` antes de comparar.
No ven si se completó el esqueleto o se escribió otra recursión.

**Otras soluciones.** En lugar de decidir moneda por moneda, se puede decidir de una vez **cuántas**
monedas de la primera clase se dan, de 0 a las que entran en el monto, y seguir solo con las otras
clases. `mapeo-aplanado` junta las maneras de cada cantidad, como junta las colocaciones del ejemplo
5-9-ocho-reinas:

::: solucion 5-9-05 por-cantidad-de-la-primera
:::

**Referencias.** `maneras-de-cambiar` es del ejercicio 3-10-16, y el caso de 1 y 0 en la base, de la
sección 3.10. La misma idea de listar en lugar de contar vuelve en el ejercicio 5-9-06, con las
particiones de un número.

## Ejercicio 5-9-06 — Particiones de un número {#ejercicio-5-9-06}

**Ejemplos primero.** Las particiones de 6 con partes hasta 3, agrupadas por la parte más grande:

| Parte más grande | Particiones | Lo que queda después de la primera parte |
|---|---|---|
| 3 | `(3 3)`, `(3 2 1)`, `(3 1 1 1)` | particiones de 3 con partes hasta 3 |
| 2 | `(2 2 2)`, `(2 2 1 1)`, `(2 1 1 1 1)` | particiones de 4 con partes hasta 2 |
| 1 | `(1 1 1 1 1 1)` | particiones de 5 con partes hasta 1 |

Las de la primera fila usan el tope; las de las otras dos no lo usan, y son las particiones de 6 con
partes hasta 2.

**Los casos, de la cuenta a la lista.** `maneras-de-sumar-hasta`, del ejercicio 3-10-37, cuenta
estas particiones con dos ramas: usar el tope o no usarlo. Como en el ejercicio 5-9-05, cada número
se cambia por la lista que contaba:

1. **Un ejemplo:** `(particiones 6 3)` son las siete de la tabla.
2. **Su estructura:** la primera parte es el tope, 3, o no lo es.
3. **Los resultados de las llamadas más chicas:** las que lo usan salen de `(particiones 3 3)`,
   `((3) (2 1) (1 1 1))`, porque después del 3 las partes siguen sin pasar de 3; las que no lo usan
   son `(particiones 6 2)`.
4. **Cómo se combinan:** el 3 delante de cada una de las primeras, con `antepuesto-a-cada-una`, y
   después las otras, con `append`.

Los casos base son los de la cuenta: `n` = 0 es la suma vacía, una partición, `(())`; un `n` negativo
(el tope era mayor que lo que faltaba) o un tope 0 (no quedan partes para usar), ninguna, `()`. Cada
partición sale decreciente porque la parte que se antepone nunca es menor que las que la siguen: lo
que falta se parte con el mismo tope o con uno menor.

::: solucion 5-9-06
:::

**Una versión que repite particiones.** Si en la rama que usa una parte se pasara cualquier tope, por
ejemplo `n − tope`, sin exigir que las partes siguientes no pasen de la primera, `(2 1)` y `(1 2)`
saldrían como dos particiones distintas: serían las **composiciones** de `n`, las sumas en las que el
orden importa. El tope es lo que deja una sola anotación, la decreciente, para cada partición.

**Cuántas.** El largo de `(particiones-de n)` es lo que cuenta `maneras-de-sumar` del ejercicio
3-10-37: 7 para 5, 22 para 8, 42 para 10 y 77 para 12. Crecen más despacio que los $2^{n-1}$ de las
composiciones, pero también sin cota polinómica: 20 ya tiene 627.

**Otras soluciones.** `antepuesto-a-cada-una` es un `map` con la función que pone el tope adelante,
que es la sección de `cons` con el primer argumento fijo, de la sección 5.3:

::: solucion 5-9-06 con-seccion
:::

Si el tope pasa de `n`, ninguna parte puede ser tan grande, y se puede bajar el tope a `n` antes de
empezar; así la rama que usa el tope nunca deja un `n` negativo:

::: solucion 5-9-06 tope-ajustado
:::

**Referencias.** La cuenta es la del ejercicio 3-10-37; `antepuesto-a-cada-una`, del ejemplo
5-2-combinaciones, y la sección de `cons`, de la sección 5.3. El ejercicio 5-9-19 parte de
`particiones` para pedir particiones con más condiciones.

## Ejercicio 5-9-07 — Bombones a mano {#ejercicio-5-9-07}

**A. Bombones que sobran.** Conviene mirar cada bombón por su peso, su puntaje y su puntaje por gramo:

| Bombón | Gramos | Puntos | Puntos por gramo |
|---|---|---|---|
| trufa | 13 | 10 | 0,77 |
| almendra | 8 | 6 | 0,75 |
| dulce de leche | 10 | 7 | 0,70 |
| menta | 7 | 3 | 0,43 |
| licor | 21 | 3 | 0,14 |
| coco | 14 | 1 | 0,07 |

Un bombón **domina** a otro si pesa lo mismo o menos y da lo mismo o más. La menta domina al licor
(un tercio del peso, el mismo puntaje) y al coco (la mitad del peso, el triple de puntos). En una caja
con un licor, cambiarlo por una menta deja el puntaje igual y libera 14 gramos, donde entra al menos
una almendra: la caja mejora, así que ninguna caja con licor es óptima. Con el coco es más directo:
el cambio ya sube el puntaje. Ni el licor ni el coco aparecen nunca.

La menta no está dominada por nadie, porque es la más liviana, pero casi nunca conviene: con 7
gramos es lo único que entra, y desde 8 la almendra da el doble por un gramo más. Calcular
`(nombres (mejor-caja surtido L))` para cada `L` de 0 a 60 lo confirma: la menta solo aparece en la
caja de 7 gramos, y trufa, almendra y dulce de leche aparecen en muchas. Lo mismo sigue pasando,
con una cuenta más larga, hasta 400 gramos.

**B. A mano.** Para 20 gramos, se prueba empezar por cada bombón que vale la pena:

| Empieza con | Lo que queda | Lo mejor que entra en lo que queda | Puntaje |
|---|---|---|---|
| trufa (13) | 7 gramos | una menta | 13 |
| almendra (8) | 12 gramos | otra almendra (o un dulce de leche, 13) | 12 o 13 |
| dulce de leche (10) | 10 gramos | otro dulce de leche | **14** |

La óptima es `(dulce-de-leche dulce-de-leche)`, con 14 puntos y justo 20 gramos. Para 25 gramos, tres
almendras pesan 24 y dan **18**; trufa y almendra (21 gramos) dan 16, trufa y dulce de leche (23)
dan 17, y dos de dulce de leche, 14. La óptima es `(almendra almendra almendra)`. Ninguna de las dos
empieza por la trufa, el bombón de más puntos por gramo: elegir siempre el de mejor proporción da 13
puntos en 20 gramos, como muestra el final del ejemplo 5-9-mochila.

**C. Contar las llamadas.** `llamadas-de-mejor-caja` repite los casos de `mejor-caja`, como
`llamadas-de-maneras-de-cambiar` repetía los de `maneras-de-cambiar` en el ejercicio 3-10-16. Cada
caso cuenta su propia llamada, el 1, y suma las que hace:

- sin bombones, ninguna más: 1;
- si el primero no entra, una: `1 +` las de seguir sin él;
- si entra, dos: `1 +` las de descartarlo `+` las de usarlo.

Con el límite 0 no entra ninguno, y cada bombón cuesta una llamada, más la de la lista vacía: 7.

::: solucion 5-9-07
:::

**Cómo crecen.**

| Límite (gramos) | 0 | 10 | 20 | 30 | 40 | 50 | 60 |
|---|---|---|---|---|---|---|---|
| Llamadas | 7 | 20 | 58 | 174 | 368 | 777 | 1425 |

Al duplicar el límite de 20 a 40, las llamadas se multiplican por algo más de 6; de 30 a 60, por más
de 8. Cada llamada que usa un bombón vuelve a considerar todos, así que el árbol se ensancha con el
límite, y crece mucho más rápido que el límite. Muchas de esas llamadas se repiten: la caja óptima
de 7 gramos con los bombones desde la almendra se calcula una vez por cada manera de haber llegado a
esos 7 gramos. *Concrete Abstractions*, capítulo 12, guarda cada resultado la primera vez que lo
calcula, en una tabla, para no repetirlo (**memoización** y **programación dinámica**); hace falta
una tabla que se modifica, y queda fuera de la Parte I.

**Lo que Verificar no ve.** En la parte B, la respuesta se compara por su valor: no se ve si la caja
se armó a mano o con un programa. El bloque de las tablas no trae `mejor-caja` a propósito.

**Referencias.** Los bombones y `mejor-caja` son del ejemplo 5-9-mochila; la cuenta de llamadas, de
la sección 3.10 (ejercicio 3-10-16). La caja con un límite de peso y bombones que se usan a lo sumo
una vez es la suma de subconjunto del ejercicio 5-9-04 con puntajes.

## Ejercicio 5-9-08 — Romper el cifrado de César {#ejercicio-5-9-08}

**El espacio de búsqueda, a mano.** Una clave es un número de 0 a 25: hay 26 candidatos, sea cual sea
el mensaje. Para el cifrado `"krod"`:

| Clave | Texto descifrado | ¿Parece castellano? |
|---|---|---|
| 0 | `"krod"` | no |
| 1 | `"jqnc"` | no |
| 2 | `"ipmb"` | no |
| 3 | `"hola"` | no: «hola» no está en la lista |
| … | … | … |

Con el original conocido, `"hola"`, la prueba es «igual a `"hola"`» y solo pasa la clave 3. Sin el
original, hace falta otra prueba, y la de la parte D no reconoce «hola»: la lista de éxitos de
`"krod"` con `parece-castellano?` es vacía. La prueba decide qué se encuentra.

**A. El generador.** Los candidatos salen de `map` sobre las claves: cada clave `k` va al par de la
clave y su texto. No hace falta recursión: `intervalo` da las claves, y `map` las transforma.

**B. La prueba, como argumento.** `descifrador` recibe la prueba y devuelve una función que espera el
cifrado: es una fábrica, como las de la sección 5.3. Adentro, `filtrar` se queda con los candidatos
cuyo texto, el `cdr` del par, cumple `parece?`. Generar y probar quedan separados: `candidatos` no
sabe nada de castellano, y `parece?` no sabe nada de claves.

**C. Conocer el original.** El rompedor del ejercicio 3-10-34 es un caso particular: la prueba es
`string=?` con el original. `descifrador-con-original` se escribe en una línea, con una `lambda` que
ve el `original`. A diferencia de `clave-por-fuerza-bruta` de 3-10-34, que se detiene en la primera
clave que sirve y da `#f` si ninguna sirve, este da la lista de todas, vacía si no hay. Las dos
respuestas coinciden en la primera clave: `(car exitos)` es el par de la clave que da 3-10-34.

**D. Una prueba de castellano.** Una palabra frecuente tiene que estar **entera**: «el» está dentro de
«papel» y «de» dentro de «delante», pero ninguno de los dos textos tiene la palabra. Con un espacio a
cada lado del texto y de la palabra, la palabra entera es un segmento del texto (ejercicio 2-8-15), y
las palabras del principio y del final también quedan entre espacios. `alguno?` recorre las palabras
frecuentes.

**E. Contar los intentos.** Un par de letras conocido, h cifrada como k, ya es una prueba: filtrar las
26 claves con ella deja una sola. La lista de éxitos siempre prueba las 26, aunque la buena sea la
primera: el peor caso y el mejor son iguales. Con dos corrimientos que se eligen por separado, las
claves son $26 \cdot 26 = 676$; con m, $26^m$, y la fuerza bruta deja de ser una opción.

::: solucion 5-9-08
:::

**La prueba equivocada.** La lista de éxitos de `"de"` tiene dos elementos: la clave 0, que deja
«de», y la 16, que da «no». Las dos palabras están en la lista y una es un César de la otra: d y e
están a 10 lugares de n y o. Por eso cualquier mensaje que tenga «de» tiene también un éxito falso,
el de la clave que lo convierte en «no»: el de la llave, `"wl wwlgp pdel opmluz op wl xlnpel"`, da la
clave 11, la buena, y además la 1, con el texto «vk vvkfo ocdk nolkty no vk wkmodk». Una prueba más
exigente cuenta las palabras frecuentes de cada texto y se queda con el texto de más palabras, con
`argumento-maximo` del ejemplo 5-9-mochila, en lugar de filtrar:

```scheme sin-ejecutar
(define (descifrado-probable cifrado)
  (argumento-maximo (lambda (candidato) (cantidad-de-frecuentes (cdr candidato)))
                    (candidatos cifrado)))
```

donde `cantidad-de-frecuentes` es la gemela de `parece-castellano?` que cuenta en lugar de
preguntar. Es la optimización de la sección: quedarse con el mejor según un criterio, en lugar de con
todos los que pasan.

**Ambigüedades.** Un mensaje sin letras, como `"!?"`, queda igual con todas las claves: las 26 son
éxitos, y no hay manera de saber cuál se usó (ni hace falta). Un mensaje con mayúsculas o tildes se
descifra solo en sus minúsculas sin tilde, como en el ejercicio 3-5-37.

**Lo que Verificar no ve.** Las pruebas comparan las listas de éxitos: no ven si
`descifrador-con-original` usa `descifrador` o repite la búsqueda.

**Otras soluciones.** `parece-castellano?` puede partir el texto en palabras y preguntar por cada una
con `member`. `palabras` junta los caracteres de la palabra en curso al revés, en un `let` con nombre,
y la cierra en cada espacio:

::: solucion 5-9-08 por-palabras
:::

`descifrador` puede filtrar las claves y armar los pares después: descifra dos veces las claves que
pasan, y no guarda el texto de las que no:

::: solucion 5-9-08 claves-primero
:::

**Referencias.** El cifrado, de los ejercicios 2-5-24 y 3-5-37; la fuerza bruta conociendo el
original, del ejercicio 3-10-34, que cuenta además cuántas claves prueba; `segmento?`, del ejercicio
2-8-15; las fábricas de funciones, de la sección 5.3. El ejercicio 5-9-24 rompe un cifrado por
sustitución, donde las claves ya no son 26 sino $26!$, y la búsqueda tiene que podar.

## Ejercicio 5-9-09 — Ternas de dígitos {#ejercicio-5-9-09}

**Ejemplos primero.** Antes de los diez dígitos, un espacio de búsqueda que se puede escribir a mano:
las ternas de dígitos distintos tomados de `(0 1 2 3)`. Hay 4 · 3 · 2 = 24, y la última diferencia de
`(a b c)` es $\big|\,|b - a| - |c - b|\,\big|$:

| Empieza con | Ternas (última diferencia) |
|---|---|
| 0 | `(0 1 2)` 0, `(0 1 3)` 1, `(0 2 1)` 1, `(0 2 3)` 1, `(0 3 1)` 1, `(0 3 2)` 2 |
| 1 | `(1 0 2)` 1, `(1 0 3)` 2, `(1 2 0)` 1, `(1 2 3)` 0, `(1 3 0)` 1, `(1 3 2)` 1 |
| 2 | `(2 0 1)` 1, `(2 0 3)` 1, `(2 1 0)` 0, `(2 1 3)` 1, `(2 3 0)` 2, `(2 3 1)` 1 |
| 3 | `(3 0 1)` 2, `(3 0 2)` 1, `(3 1 0)` 1, `(3 1 2)` 1, `(3 2 0)` 1, `(3 2 1)` 0 |

Con estos cuatro dígitos, 16 de las 24 tienen última diferencia 1, pero dos de ellas nunca usan seis
dígitos distintos: entre las dos hay seis lugares y solo cuatro dígitos. Hace falta el espacio
completo.

**A. El generador.** Las ternas se describen con tres generadores y dos condiciones: «para cada `x`
de la lista, para cada `y` distinto de `x`, para cada `z` distinto de `x` y de `y`, la terna
`(x y z)`». Cada generador es una función aplicada a cada elemento de una lista:

- el de adentro da una terna por cada `z`: es un `map`, que devuelve una lista de ternas;
- el del medio da, para cada `y`, esa lista de ternas; si fuera un `map`, el resultado sería una
  lista de listas de ternas. `mapeo-aplanado` las pega en una sola;
- el de afuera, lo mismo para cada `x`.

Las condiciones van en el generador, con `filtrar`: `y` recorre `(filtrar (lambda (y) (not (equal? y
x))) l)`, no `l`.

**Una versión que falla.** Sin las condiciones, los generadores dan las 10 · 10 · 10 = 1000 ternas
de dígitos, con repetidos. Con ellas, B encuentra 244 ternas de última diferencia 1, y la primera es
`(0 0 1)`, que repite el 0. La prueba que pide 208 lo muestra. Las condiciones podrían aplicarse al
final, filtrando las 1000; ponerlas en cada generador evita construir las 280 ternas que se iban a
descartar: es la misma idea que extender las colocaciones de las reinas solo con reinas seguras.

**Cuántas son.** Hay 10 maneras de elegir `x`, 9 de elegir `y` y 8 de elegir `z`: 720 ternas, todas
distintas.

**B. La prueba.** La última diferencia ya está escrita, y la prueba es una `lambda` que la compara
con `k`. `filtrar` se queda con las 208 ternas de última diferencia 1, la lista de éxitos. Sus
cuentas para cada `k` de 0 a 9 son 40, 208, 160, 120, 84, 56, 32, 16, 4 y 0: con `k` = 9 la lista
de éxitos está vacía, porque la última diferencia nunca pasa de 8 (para llegar a 9, una de las dos
diferencias tendría que ser 9 y la otra 0, y una diferencia 0 repite un dígito).

**C. Dos ternas sin dígitos comunes.** El espacio de búsqueda son los pares de ternas de B. Que dos
ternas `t` y `u` no compartan dígitos es que todo dígito de `t` falte en `u`: `todos?` con `memv`.

Con 208 ternas hay $208 \cdot 207 / 2 = 21\,528$ pares sin orden, y 6504 son disjuntos. Generar la
lista de éxitos completa y quedarse con el primero sería así:

```scheme sin-ejecutar
(define (pares-disjuntos ternas)
  (if (null? ternas)
      '()
      (append (map (lambda (u) (list (car ternas) u))
                   (filtrar (lambda (u) (disjuntas? (car ternas) u)) (cdr ternas)))
              (pares-disjuntos (cdr ternas)))))

(car (pares-disjuntos (ternas-con-ultima-diferencia 1)))   ; ⇒ ((0 1 3) (2 4 5))
```

Esa versión revisa los 21 528 pares para usar solo el primero. La solución recorre las
ternas con un `let` con nombre y se detiene en la primera que tiene compañera: para `(0 1 3)`, el
`filtrar` sobre las demás ternas ya encuentra `(2 4 5)`. Solo se busca la compañera **después** de
`t`: si la compañera `u` estuviera antes, el par se habría encontrado al mirar `u`.

::: solucion 5-9-09
:::

La respuesta del examen es, por ejemplo, `(0 1 3)` y `(2 4 5)`: las filas de la segunda son `(2 1)` y
`(1)`. Con `k` = 8 hay cuatro ternas, `(0 9 8)`, `(1 0 9)`, `(8 9 0)` y `(9 0 1)`, pero todas tienen
el 0 y el 9, y la búsqueda devuelve `#f` después de mirarlas todas.

**Ambigüedades del enunciado.** El examen dice «dos ternas»: no dice si el par `(t u)` y el `(u t)`
son distintos. La solución no los distingue, y por eso busca `u` después de `t`. Tampoco excluye el
0 al principio de una terna: las ternas no son números de tres cifras, sino listas de dígitos.

**Lo que Verificar no ve.** Que A use tres generadores anidados, y en qué orden salen las ternas: las
pruebas de A comparan como conjuntos. En C, las pruebas comprueban que el par cumple las condiciones
(o que es uno de los cuatro posibles, con `k` = 7), no cuál de los pares se encontró.

**Otras soluciones.** Una terna de elementos distintos es una manera de elegir tres elementos y
después ordenarlos: las permutaciones (★ 5-9-01) de cada combinación de tres (ejemplo
5-2-combinaciones). Las ternas salen en otro orden, y C puede devolver otro par, también correcto:

::: solucion 5-9-09 con-combinaciones
:::

**Referencias.** `diferencias-absolutas` y `hasta-un-numero` son las de los ejercicios 3-5-31 y
3-6-19, que resuelven las primeras partes del mismo examen. Los tres generadores son una comprensión
de listas como la del recuadro de Haskell de esta sección, con tres generadores en lugar de dos. Calcular solo el primer par
sin escribir el `let` con nombre, pidiéndole a la lista de éxitos solo lo que se usa, es la
evaluación perezosa del capítulo 6.

## Ejercicio 5-9-10 — Amigo invisible {#ejercicio-5-9-10}

**Ejemplos primero.** Con tres personas, Ana, Beto y Caro, hay 3! = 6 permutaciones. La tabla marca
quién queda en su lugar:

| Sorteo | Ana le regala a | Beto le regala a | Caro le regala a | ¿Válido? |
|---|---|---|---|---|
| `(ana beto caro)` | Ana | Beto | Caro | no: los tres fijos |
| `(ana caro beto)` | Ana | Caro | Beto | no: Ana fija |
| `(beto ana caro)` | Beto | Ana | Caro | no: Caro fija |
| `(beto caro ana)` | Beto | Caro | Ana | sí |
| `(caro ana beto)` | Caro | Ana | Beto | sí |
| `(caro beto ana)` | Caro | Beto | Ana | no: Beto fijo |

Dos de seis son válidos: las dos rondas, una en cada sentido.

**A. La prueba.** `(map cons l p)` junta a cada persona con la que le toca regalar, en pares
`(quien . a-quien)`; para la ronda `(beto caro ana)` da `((ana . beto) (beto . caro) (caro . ana))`.
El sorteo es válido si ningún par tiene los dos iguales: `todos?` con una `lambda` que pregunta por
cada par.

**Una versión que falla.** Mirar solo a la primera persona,
`(not (equal? (car l) (car p)))`, acepta `(beto ana caro)`, en el que Caro se regala a sí misma. La
pregunta es por **todos** los lugares.

**B. Generar y filtrar.** El generador es `permutaciones`, y la prueba, `sin-puntos-fijos?` con la
lista original fija en una `lambda`:

::: solucion 5-9-10
:::

**Cuántos son.** Las cuentas de desarreglos de 1 a 6 personas son 0, 1, 2, 9, 44 y 265. De las 720
permutaciones de seis personas, 265 son válidas: algo más de un tercio. La proporción se acerca a
$1/e \approx 0{,}368$ cuando el grupo crece, así que generar todas y filtrar descarta casi dos de
cada tres. Con diez personas habría 3 628 800 permutaciones: demasiadas para el navegador.

**C. Elegir al azar.** `(aleatorio semilla n)` devuelve un par `(k . semilla-siguiente)`, con `k`
entre 0 y n − 1, y `(list-ref validos k)` es el sorteo elegido. La lista de éxitos se calcula una
sola vez, en un `let`, porque se usa dos veces: para su largo y para elegir.

**Dos versiones que fallan.**

- Sin preguntar si hay sorteos válidos, con una sola persona `validos` es la lista vacía, y
  `(aleatorio semilla 0)` divide por cero: el resultado es un error. Por eso el enunciado pide `#f`.
- Con `(aleatorio semilla (length personas))`, con cuatro personas `k` va de 0 a 3, y solo se eligen
  los cuatro primeros de los nueve sorteos válidos. Todos son válidos, y ninguna prueba lo detecta,
  pero el sorteo deja de ser parejo.

**Ambigüedades del enunciado.** La permutación se lee «la persona del lugar `i` le regala a la del
lugar `i`»; leída al revés («recibe de»), los sorteos válidos son los mismos, porque la inversa de un
desarreglo también lo es. El enunciado no exige que el sorteo forme una sola ronda: con cuatro
personas, `(beto ana dani caro)` (dos parejas que se regalan entre sí) también es válido.

**Lo que Verificar no ve.** Qué sorteo se elige: las pruebas comprueban que es una permutación sin
puntos fijos, no cuál. Tampoco ve que la elección sea pareja entre todos los válidos (la segunda
versión que falla pasa las pruebas), ni que B genere y filtre: la alternativa que poda también pasa.

**Otras soluciones.** Podar: en lugar de generar permutaciones completas y descartarlas, en cada
lugar se pone solo a alguien distinto de la persona de ese lugar. Así nunca se construye una
permutación con un punto fijo, y con seis personas se arman 265 sorteos completos en lugar de 720.
`sin-puntos-fijos?` va aquí en primer orden, recorriendo las dos listas a la vez:

::: solucion 5-9-10 podando
:::

**Referencias.** `permutaciones` es la del ★ 5-9-01, y `aleatorio`, la de la biblioteca del curso,
con la semilla que pasa de una llamada a la siguiente, como en el ejercicio 5-1-26.

## Ejercicio 5-9-11 — Todos los árboles de expansión {#ejercicio-5-9-11}

**Ejemplos primero.** El cuadrado con una diagonal tiene 4 nodos y 5 aristas; un árbol de expansión
tiene 3. Las maneras de elegir 3 aristas de 5 son $\binom{5}{3} = 10$:

| Aristas elegidas | ¿Une los cuatro? |
|---|---|
| `(a b) (b c) (c d)` | sí |
| `(a b) (b c) (d a)` | sí |
| `(a b) (b c) (a c)` | no: triángulo, d queda suelto |
| `(a b) (c d) (d a)` | sí |
| `(a b) (c d) (a c)` | sí |
| `(a b) (d a) (a c)` | sí |
| `(b c) (c d) (d a)` | sí |
| `(b c) (c d) (a c)` | no: triángulo, a queda suelto |
| `(b c) (d a) (a c)` | sí |
| `(c d) (d a) (a c)` | sí |

Ocho de las diez son árboles. Las dos que fallan tienen un ciclo, y por tener un ciclo con solo tres
aristas, no les alcanza para llegar al cuarto nodo. Uno de los ocho, en el dibujo, con sus aristas
gruesas:

```dot
graph {
  node [shape=circle];
  a -- b [color="#e8590c", penwidth=2.5];
  b -- c [color="#e8590c", penwidth=2.5];
  c -- d [color="#e8590c", penwidth=2.5];
  d -- a;
  a -- c;
}
```

**A. La prueba.** Una lista de aristas es un árbol de expansión de los nodos `ns` si tiene
n − 1 aristas y une todos los nodos. Lo segundo ya está escrito: `conexo?` de 4.7 recibe una lista
de adyacencia, y `lista-de-adyacencia-no-dirigida` la arma a partir de `(list ns as)`. Con exactamente
n − 1 aristas, «une los n nodos» y «no tiene ciclos» son lo mismo: un ciclo gasta una arista que no
acerca ningún nodo nuevo, y con n − 1 aristas no sobra ninguna. Por eso basta con una de las dos
preguntas; la alternativa usa la otra.

**B. El generador y la combinación.** Los candidatos son las `combinaciones` de n − 1 aristas, y
`filtrar` se queda con las que pasan la prueba. La `lambda` fija los nodos del grafo:

::: solucion 5-9-11
:::

**Una versión que falla.** Si la prueba solo cuenta aristas, `(= (length as) (- (length ns) 1))`,
todas las combinaciones de 3 aristas la pasan, porque todas tienen 3: B devuelve las 10 del cuadro,
triángulos incluidos. La cuenta la asegura el generador; la prueba que hace falta es la otra, la que
mira si el grafo queda unido. En la solución, A pregunta las dos cosas porque también se usa sola,
con listas de cualquier largo.

**Cuántos son.** Las combinaciones crecen rápido: el grafo de L-99, de 8 nodos y 11 aristas, tiene
$\binom{11}{7} = 330$ candidatos y 112 árboles. Un grafo completo de n nodos tiene $n^{n-2}$ árboles
de expansión (fórmula de Cayley): con 8 nodos son 262 144, elegidos entre
$\binom{28}{7} = 1\,184\,040$ combinaciones. Por eso las pruebas usan grafos chicos.

**C. Contar éxitos.** Un grafo es un árbol si su único árbol de expansión es él mismo, y es conexo si
tiene alguno: las dos preguntas se responden mirando la lista de éxitos, su largo y si está vacía.
Es una definición correcta y muy cara: `conexo?` de 4.7 recorre el grafo una vez, y
`conexo-por-busqueda?` genera todas las combinaciones. Un grafo de un solo nodo tiene un árbol de
expansión, la lista vacía de aristas, porque `(combinaciones 0 aristas)` es `(())`.

**D. Usar la lista de éxitos para optimizar.** El árbol más liviano es el de menor
`peso-del-arbol` entre todos: `argumento-minimo` sobre la lista de éxitos, como `mejor-caja` en el
ejemplo de la mochila. Con la red de fibra del ejercicio 5-8-17 (6 pueblos, 7 tramos) hay 21
combinaciones de 5 tramos y 11 árboles; el más liviano pesa 273 kilómetros, lo mismo que encontró
Prim, y usa los mismos tramos. Prim llega en 5 pasos, sin mirar los otros árboles: elegir siempre la
arista más liviana que sale alcanza en este problema. La búsqueda sirve para comprobarlo en grafos
chicos, y para los problemas en los que lo voraz no alcanza, como la mochila.

**Ambigüedades del enunciado.** Si hay varios árboles del mismo peso, D devuelve el primero en el
orden de las combinaciones (`argumento-minimo` se queda con el primero en un empate); las pruebas
solo miran el peso. Un grafo sin nodos no aparece en las pruebas: `(combinaciones -1 '())` daría la
lista vacía.

**Lo que Verificar no ve.** Que C use `arboles-de-expansion` en lugar de `conexo?`, y que B genere
con `combinaciones`: las pruebas comparan valores.

**Otras soluciones.** Preguntar si hay ciclos en lugar de si el grafo queda unido. Las aristas se
agregan de a una, y la que une dos nodos que las anteriores ya conectaban cierra un ciclo; con
n − 1 aristas, el resultado es el mismo:

::: solucion 5-9-11 sin-ciclos
:::

**Referencias.** El grafo como `(nodos aristas)`, la lista de adyacencia y el recorrido en
profundidad son los de la sección 4.7; `conexo?`, el del ejercicio 4-7-02; el algoritmo de Prim, el
del ejercicio 5-8-17. El capítulo 7 busca rutas en un mapa con pesos.

## Ejercicio 5-9-12 — Grafos isomorfos {#ejercicio-5-9-12}

**Ejemplos primero.** El camino `a – b – c – d` y el grafo `((1 2 3 4) ((2 3) (1 2) (4 3)))`, que
también es un camino, `1 – 2 – 3 – 4`, escrito en otro orden. Hay 4! = 24 correspondencias, una por
cada orden de `(1 2 3 4)`. Algunas:

| Correspondencia | Aristas de `a b c d` renombradas | ¿Son las del otro? |
|---|---|---|
| `((a . 1) (b . 2) (c . 3) (d . 4))` | `(1 2) (2 3) (3 4)` | sí |
| `((a . 1) (b . 2) (c . 4) (d . 3))` | `(1 2) (2 4) (4 3)` | no: falta `(2 3)` |
| `((a . 2) (b . 1) (c . 3) (d . 4))` | `(2 1) (1 3) (3 4)` | no |
| `((a . 4) (b . 3) (c . 2) (d . 1))` | `(4 3) (3 2) (2 1)` | sí: el camino leído al revés |

De las 24, solo dos sirven: un camino se puede recorrer desde cualquiera de sus dos puntas.

**A. Comparar aristas.** La correspondencia buena da `(1 2) (2 3) (3 4)`, y el otro grafo tiene
`(2 3) (1 2) (4 3)`: las mismas aristas, en otro orden y con una dada vuelta. Por eso hace falta
comparar como conjuntos de pares sin orden:

- `misma-arista?` acepta `(a b)` igual a `(a b)` o a `(b a)`;
- `mismas-aristas?` pide el mismo tamaño y que cada arista de una lista esté en la otra: `todos?`
  sobre la primera, con `alguno?` sobre la segunda. Como ninguna lista repite aristas, con el mismo
  tamaño alcanza con mirar en un sentido.

**Una versión que falla.** Comparando con `equal?`, `(equal? '((1 2) (2 3) (3 4)) '((2 3) (1 2) (4 3)))`
es `#f`, y la búsqueda no encuentra ninguna correspondencia entre dos caminos iguales: la lista de
éxitos queda vacía por culpa de la prueba, no de los grafos.

**B. Renombrar.** Cada arista `(x y)` pasa a `(f(x) f(y))`; `f(x)` es `(cdr (assq x f))`, el valor de
la tabla. Con `map` sobre las aristas.

**C. Generar y probar.** El generador da una correspondencia por cada permutación `p` de los nodos de
`g2`: `(map cons (car g1) p)` empareja el primer nodo de `g1` con el primero de `p`, y así. La prueba
renombra las aristas de `g1` y las compara con las de `g2`. Si los grafos no tienen la misma cantidad
de nodos, `map` recibiría listas de distinto largo, que es un error; por eso se pregunta antes y se
devuelve la lista vacía.

`isomorfismo` no arma la lista de éxitos: recorre las permutaciones con un `let` con nombre y devuelve
la primera correspondencia que sirve.

::: solucion 5-9-12
:::

**Cuántos candidatos.** Con n nodos hay n! correspondencias: 24 con 4, 120 con 5 y 40 320 con 8.
Antes de buscar convienen preguntas baratas que dos grafos isomorfos siempre cumplen: la misma
cantidad de aristas (la alternativa la hace) y la misma lista de grados ordenada (cuántas aristas toca
cada nodo). La estrella `((a b) (a c) (a d))` y el camino de cuatro nodos tienen las dos 3 aristas,
pero los grados de la estrella son 3, 1, 1, 1 y los del camino, 2, 2, 1, 1: no hace falta probar las
24 correspondencias. Podar más, eligiendo para cada nodo solo nodos del otro grafo con el mismo grado,
es el paso que siguen los algoritmos reales.

**Ejemplos que engañan.** Un ciclo de cinco nodos y la estrella de cinco puntas dibujada de un trazo,
`((1 3) (3 5) (5 2) (2 4) (4 1))`, son isomorfos: se recorre la estrella en el orden 1, 3, 5, 2, 4
y es un ciclo. Un cuadrado tiene 8 correspondencias consigo mismo (las cuatro rotaciones y las cuatro
simetrías), y la casa (un cuadrado con un techo triangular), 2.

**Ambigüedades del enunciado.** «La primera» depende del orden en que `permutaciones` da los
candidatos; con el de 5-9-01, para el camino es `((a . 1) (b . 2) (c . 3) (d . 4))`. Las pruebas de
`isomorfismo` comprueban la propiedad, no cuál se encontró.

**Lo que Verificar no ve.** Que `isomorfismo` se detenga en la primera: la alternativa arma la lista
entera y toma su `car`, y pasa las mismas pruebas. En los dos casos `permutaciones` construye las n!
permutaciones antes de probar la primera; no construirlas hasta que hagan falta es la evaluación
perezosa del capítulo 6.

**Otras soluciones.** Desde la lista de éxitos, con la pregunta por la cantidad de aristas antes de
generar:

::: solucion 5-9-12 desde-la-lista-de-exitos
:::

**Referencias.** `permutaciones` es la del ★ 5-9-01, y las correspondencias, tablas de la sección 3.9.
El ejercicio 5-9-36 usa `isomorfos?` para no repetir grafos, y el 5-9-11, la misma forma de escribir
los grafos.

## Ejercicio 5-9-13 — Recorrido del caballo {#ejercicio-5-9-13}

**Ejemplos primero.** En el tablero de 3 por 3, el caballo que sale de `(1 . 1)` va a `(2 . 3)` o a
`(3 . 2)`, y desde ahí solo puede seguir por el borde: el centro, `(2 . 2)`, no está a un salto de
ninguna casilla (todos sus saltos caen afuera). No hay recorrido. En el de 3 columnas por 4 filas sí
hay:

| Paso | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Casilla | `(1 . 1)` | `(2 . 3)` | `(3 . 1)` | `(1 . 2)` | `(2 . 4)` | `(3 . 2)` | `(1 . 3)` | `(3 . 4)` | `(2 . 2)` | `(1 . 4)` | `(3 . 3)` | `(2 . 1)` |

Es el que encuentra la búsqueda de B. Entre cada casilla y la siguiente, la columna cambia en 1 y la
fila en 2, o al revés.

**A. Generar y filtrar.** `map` arma las ocho casillas de destino sumando cada desplazamiento a la
casilla; `filtrar` se queda con las que están dentro del tablero (`(<= 1 columna ancho)`, con `<=`
de tres argumentos) y no están en la lista de visitadas. `member`, y no `memq`, porque las casillas
son pares que se arman de nuevo cada vez.

**B. La búsqueda.** El estado es el camino recorrido hasta ahora. Se guarda **al revés**, con la
casilla actual adelante: así, avanzar es un `cons` y la casilla actual es el `car`. Los casos:

- si el camino ya tiene las `ancho · alto` casillas, es un recorrido: se lo da vuelta y se devuelve;
- si no, se prueban los saltos posibles desde la casilla actual, de a uno: si el primero lleva a un
  recorrido, ese es el resultado; si no, se prueba el siguiente;
- si no queda ningún salto por probar, esta rama no sirve: `#f`, y la llamada de arriba prueba su
  siguiente salto. Eso es **volver atrás**, sin ningún efecto: la llamada que falla devuelve `#f`, y
  el camino de arriba no cambió.

`or` hace el «si el primero lleva…»: devuelve el primer valor que no es `#f`. El largo del camino se
pasa como argumento para no contarlo con `length` en cada paso.

::: solucion 5-9-13
:::

**Por qué no la lista de éxitos.** Todos los recorridos de 5 por 5 desde una esquina son 304, y para
encontrarlos todos hay que recorrer el árbol entero de caminos; la búsqueda que se detiene en el
primero, con el orden de `desplazamientos-del-caballo`, lo encuentra después de visitar 41 caminos.
Cuando no hay recorrido, en cambio, las dos tienen que recorrer todo el árbol: en 4 por 4 son 2223
caminos para responder `#f`, y desde `(2 . 1)` en 5 por 5, que tampoco tiene (el tablero tiene 13
casillas de un color y 12 del otro, y un recorrido que empieza en el color de las 12 no alcanza),
son casi dos millones. Por eso las pruebas de `#f` usan tableros chicos.

**Las pruebas revisan propiedades.** Hay muchos recorridos, y uno distinto del de la solución también
es correcto. Cada prueba arma, con `let` con nombre, las preguntas que definen un recorrido: el
largo, la casilla de inicio, que todas estén en el tablero, que ninguna se repita, y que cada par
seguido esté a un salto. Para lo último alcanza con un producto: los cambios de columna y de fila,
en valor absoluto, son 1 y 2 en algún orden exactamente cuando su producto es 2.

**Otras soluciones.** `alguno?`, de la sección 5.4, está escrita con `or`, y por eso devuelve el
primer valor verdadero de `(p x)`, no solo `#t`. Si `p` devuelve el recorrido completo o `#f`,
`alguno?` es la vuelta atrás, sin el `let` con nombre:

::: solucion 5-9-13 con-alguno
:::

**El orden importa: la heurística de Warnsdorff.** Con el orden fijo, la búsqueda en 6 por 6 desde una
esquina visita 5422 caminos, y en 8 por 8, más de tres millones antes del primer recorrido: segundos
en una computadora rápida, y mucho más que los 5 s del navegador. La regla de Warnsdorff (1823) ordena
los saltos posibles para probar primero el que **menos salidas** deja: las casillas difíciles de
alcanzar se visitan antes de que queden aisladas. Con el `sort` estable de la biblioteca del curso:

```scheme sin-ejecutar
; Los saltos posibles, de menos a más salidas desde cada uno.
(define (ordenados-por-salidas saltos camino ancho alto)
  (sort saltos
        (lambda (c d)
          (< (length (saltos-posibles c ancho alto (cons c camino)))
             (length (saltos-posibles d ancho alto (cons d camino)))))))
; y en recorrido-del-caballo:
;   (probar (ordenados-por-salidas (saltos-posibles (car camino) ancho alto camino)
;                                  camino ancho alto))
```

Con este orden, el recorrido de 8 por 8 desde `(1 . 1)` sale al primer intento, sin volver atrás:
visita 64 caminos, uno por casilla. La regla no garantiza nada (es una heurística), y en 4 por 4,
donde no hay recorrido, igual hay que visitar los 2223 caminos.

**Lo que Verificar no ve.** Que la búsqueda se detenga en el primer recorrido, y el orden de los
saltos: un recorrido distinto también pasa las pruebas.

**Referencias.** L-99 P91 (el original devuelve el recorrido en orden inverso, terminando en la
casilla de inicio); la búsqueda en profundidad con lista de visitados, de la sección 4.7; `alguno?`,
de la sección 5.4; la primera solución o `#f`, como `reinas-completadas` del ejercicio 5-9-18. Los
caminos en un mapa del capítulo 7 usan la misma búsqueda.

## Ejercicio 5-9-14 — Sudoku {#ejercicio-5-9-14}

**Primero en chico.** Un sudoku de 4 por 4, con bloques de 2 por 2 y números del 1 al 4, muestra la
búsqueda entera. Con la primera fila vacía y una casilla más:

| | Col. 0 | Col. 1 | Col. 2 | Col. 3 |
|---|---|---|---|---|
| Fila 0 | · | · | · | · |
| Fila 1 | · | 4 | 1 | 2 |
| Fila 2 | 2 | 1 | 4 | 3 |
| Fila 3 | 4 | 3 | 2 | 1 |

La primera vacía es la de la esquina: su columna tiene 2 y 4, y su bloque, 4, así que los candidatos
son 1 y 3. Se prueban los dos:

| Esquina | Casilla siguiente | Lo que pasa | Soluciones |
|---|---|---|---|
| 1 | la (0, 1) solo admite 2; la (0, 2), 3; la (0, 3), 4; la (1, 0), 3 | el tablero se completa | una |
| 3 | la (0, 1) solo admite 2; la (0, 2) no admite ninguno: la fila tiene 3 y 2, y la columna y el bloque, 1, 2 y 4 | la rama no da nada | ninguna |

Cada casilla vacía es un nivel del árbol, y cada candidato, una rama. Una rama que llega a una casilla
sin candidatos no da ninguna solución, y la búsqueda sigue con la rama siguiente: esa es toda la vuelta
atrás.

**A. Los candidatos.** Primero, qué posiciones comparten zona con la casilla `i`: misma fila, misma
columna o mismo bloque. El bloque de una fila `f` es `(quotient f 3)` (0, 1 o 2), y lo mismo con las
columnas, así que dos casillas están en el mismo bloque si coinciden las dos cuentas. Con esa
pregunta, `misma-zona?`, se filtran las 81 posiciones, `map` con `list-ref` da sus números, y los
candidatos son los del 1 al 9 que no están entre ellos: dos `filtrar`, uno para las posiciones y otro
para los números. La propia casilla también es de su zona, pero vale 0, que no es candidato de
nadie.

**B. La primera vacía.** Un `let` con nombre recorre la lista con la posición al lado, y devuelve la
posición del primer 0, o `#f` al llegar al final.

**C. La lista de éxitos.** Son los dos casos del enunciado:

- **sin vacías**, el tablero está completo, y como cada número se puso entre los candidatos, es una
  solución: la lista de éxitos es `(list tablero)`;
- **con una vacía en `i`**, cada candidato `d` da el tablero `(reemplazado-en tablero i d)`, y las
  soluciones de ese tablero son las que empiezan con `d` en esa casilla. `mapeo-aplanado` junta las de
  todos los candidatos. Si no hay ninguno, el resultado es `'()`.

El generador es `candidatos` y la prueba ya está adentro: un número que choca con su zona no se
genera. Es la poda de las reinas, que extienden la colocación solo con reinas seguras.

::: solucion 5-9-14
:::

**Sin solución.** En `sudoku-sin-solucion` ningún número se repite, pero no tiene solución. La búsqueda
lo descubre sin ramificar: cada vacía tiene un solo candidato hasta la posición 65, la de la fila 7 y
la columna 2, cuya fila pide un 3 y cuya columna ya tiene un 3, el de la pista cambiada en la fila 8.
`soluciones-del-sudoku` da `'()` después de visitar cinco tableros.

**Cuánto cuesta.** Con seis vacías, el árbol tiene a lo sumo unas pocas ramas. Un sudoku de diario
tiene unas 50 vacías, y aunque cada una tenga pocos candidatos, el árbol puede tener miles o millones
de tableros: la búsqueda de arriba sigue sirviendo, pero tarda más que los 5 s del navegador. Las
mejoras usuales no cambian la idea: elegir la vacía con **menos** candidatos en lugar de la primera
(como la regla de Warnsdorff del ejercicio 5-9-13), y llenar primero las casillas que tienen uno solo.

**La primera solución.** Si basta con una, el `car` de la lista de éxitos la da, o una búsqueda con
`or` que se detiene en la primera, como `reinas-completadas` del ejercicio 5-9-18. En el capítulo 6, la
lista perezosa da la primera sin calcular las demás.

**Otras soluciones.** Los candidatos se pueden sacar de la fila, la columna y el bloque armados por
separado, cada uno con un `map` de nueve `list-ref`: el bloque que empieza en `(f0, c0)` recorre
`k` de 0 a 8, con fila `f0 + (quotient k 3)` y columna `c0 + (remainder k 3)`. `primera-vacia`, con
una recursión que suma 1 a la posición del resto, cuidando que el resto puede ser `#f`:

::: solucion 5-9-14 por-fila-columna-y-bloque
:::

**Lo que Verificar no ve.** Si los candidatos se calculan con `filtrar`, ni en qué orden se prueban: las
pruebas de C comparan las soluciones como un conjunto.

**Referencias.** L-99 P97 (el original pide imprimir el tablero; aquí se devuelve la lista de
tableros); `reemplazado-en`, del ejercicio 3-2-12; la lista de éxitos con poda, del ejemplo
5-9-ocho-reinas; la primera o `#f`, del ejercicio 5-9-18; la búsqueda perezosa, en el capítulo 6.

## Ejercicio 5-9-15 — Uno o más, separados {#ejercicio-5-9-15}

**Ejemplos primero.** Con `x` como `e` e `y` como `d`:

| Entrada | ¿Del lenguaje? | Por qué |
|---|---|---|
| `(x)` | sí | una sola `e`, sin separadores |
| `(x y x y x)` | sí | tres `e`, con un separador entre cada dos |
| `(x y)` | no | termina en un separador |
| `(x x)` | no | falta el separador |
| `(y x)` | no | empieza con un separador |
| `()` | no | hace falta al menos una `e` |

**A. La forma de la secuencia.** Toda secuencia del lenguaje empieza con una `e`, y después cada `d`
viene con la `e` que la sigue: `x`, `y x`, `y x`. Así que es una `e`, y después cero o más veces el
par «`d` seguido de `e`»:

$$
E\ (D\ E)^*
$$

y cada parte de la fórmula es un combinador del ejercicio 5-9-30: `secuencia`, `clausura` y otra vez
`secuencia`. `separados` no necesita escribir ninguna `lambda`: la recursión ya está dentro de
`clausura`.

**Una versión que falla.** Pensar «cero o más pares `e d`» da `(clausura (secuencia e d))`, que
reconoce `x y x y`, con un separador al final, y la vacía. Le falta la última `e`, sin separador;
la alternativa `separador-al-final` la agrega.

**B y C.** La lista de numerales es `separados` con `numeral` y `(terminal #\,)`. «Una lista de
numerales o nada» es la alternativa entre `palabra-vacia` y la lista: así se escribe «opcional» con
los combinadores. Entre los corchetes van tres partes en secuencia.

::: solucion 5-9-15
:::

**Los restos de un numeral.** `(lista-de-numerales (string->list "12,3"))` tiene tres restos: `,3`,
`2,3` y el vacío, porque `numeral` reconoce `1` o `12` y la clausura puede detenerse después de
cualquiera. Solo el vacío dice que la entrada entera es una lista. Por eso las pruebas usan
`reconocida?`, salvo la que compara los restos de una entrada sin numerales, y esa los ordena por
largo antes de comparar.

**Ambigüedades del enunciado.** No se admiten espacios después de la coma, ni números con signo.
`[]` es la lista vacía, pero `[,]` no: la coma separa numerales, y ahí no hay ninguno.

**Lo que Verificar no ve.** Las pruebas comparan resultados: aceptan cualquier `separados` que
reconozca el mismo lenguaje, con los mismos restos, aunque esté escrito por recursión.

**Otras soluciones.** Por recursión, con la regla «una `e` sola, o una `e`, una `d` y otra vez
separados»; es una definición recursiva **por derecha**, que termina porque `e` consume algo antes de
la llamada. El ejercicio 5-9-31 compara esta forma con la clausura:

::: solucion 5-9-15 recursiva
:::

El mismo lenguaje, agrupado al revés: cero o más veces «`e` seguido de `d`», y una `e` al final.
$E\,(D\,E)^*$ y $(E\,D)^*\,E$ reconocen las mismas secuencias: las dos son `e d e d … e`, con los
paréntesis en otro lugar.

::: solucion 5-9-15 separador-al-final
:::

**Referencias.** Los combinadores, `numeral` y la gramática de expresiones, del ejercicio 5-9-30
(`expresion` es `separados` de términos por `+`, y `termino`, de factores por `*`). Los nombres de
ruta del ejercicio 5-9-16 son nombres separados por barras.

## Ejercicio 5-9-16 — Nombres de ruta {#ejercicio-5-9-16}

**La barra como símbolo.** En R5RS, `/` es un identificador válido, como `+` o `*`: es un carácter
inicial especial, y por sí solo ya forma un símbolo. Por eso `'(/ usr / local / bin)` es una lista de seis
símbolos, que Hoot y Racket leen y escriben igual. Los puntos de `..` o `.bashrc` no sirven: `.` solo
es el punto de los pares con punto, y `..` no es un identificador de R5RS.

**Ejemplos primero.**

| Ruta | Lista | ¿Absoluta? | ¿Relativa? |
|---|---|---|---|
| `/usr/local/bin` | `(/ usr / local / bin)` | sí | no |
| `/` | `(/)` | sí: la raíz | no |
| `docs/notas` | `(docs / notas)` | no | sí |
| `/usr/` | `(/ usr /)` | no: termina en barra | no |
| `//usr` | `(/ / usr)` | no: dos barras seguidas | no |

**A. Un terminal más general.** `terminal` pregunta si el primer elemento es igual a `s`;
`elemento-que` deja la pregunta a `p`. `(terminal s)` es `(elemento-que (lambda (x) (equal? x s)))`.

**B y C. Las reglas.** Un nombre es un elemento que es un símbolo y no es la barra. Las rutas se
escriben como las dice el enunciado:

- absoluta: la barra sola, o una o más veces «barra seguida de nombre»: $/ \mid (/\ N)^+$;
- relativa: un nombre, y cero o más veces «barra seguida de nombre»: $N\,(/\ N)^*$;
- ruta: una u otra.

::: solucion 5-9-16
:::

**Los restos de una ruta.** `(ruta '(/ usr / bin))` tiene tres restos: `(usr / bin)`, porque la raíz
sola ya es una ruta; `(/ bin)`, por `/usr`; y `()`, por la ruta entera. Las pruebas los ordenan por
largo, porque cada solución los da en otro orden.

**Ambigüedades del enunciado.** Unix acepta `/usr/` y `//usr` como la misma ruta que `/usr`; aquí no
se aceptan, como pide el enunciado. Un nombre de directorio como `2026` se lee como un número, no
como un símbolo, y `nombre` no lo reconoce: para admitirlo, el predicado de `nombre` agrega
`(number? x)`.

**Lo que Verificar no ve.** Las pruebas comparan resultados, no cómo se escribió cada regla.

**Otras soluciones.** Una ruta absoluta es una barra seguida de una relativa o de nada: así la raíz
no es un caso aparte, y la absoluta se escribe con la relativa.

::: solucion 5-9-16 barra-y-relativa
:::

Con `separados`, del ejercicio 5-9-15: la relativa son nombres separados por barras.

::: solucion 5-9-16 con-separados
:::

**Referencias.** Los combinadores, del ejercicio 5-9-30; `separados`, del 5-9-15. El ejercicio
5-9-17 reconoce identificadores sobre listas de caracteres, donde cada elemento es un carácter y no
una palabra.

## Ejercicio 5-9-17 — Identificadores {#ejercicio-5-9-17}

**Ejemplos primero.** `nombre-alfanumerico` aplicado a `sino` puede consumir `s`, `si`, `sin` o
`sino`, porque la clausura puede detenerse después de cada carácter:

| Consumido | Resto | ¿Reservada? | ¿Queda en `identificador`? |
|---|---|---|---|
| `s` | `ino` | no | sí |
| `si` | `no` | sí | no |
| `sin` | `o` | no | sí |
| `sino` | (vacío) | sí | no |

`sino` no es un identificador porque ningún resto que queda es vacío; pero `sin` y `s`, sus
prefijos, sí lo son, y por eso sus restos quedan.

**A. La regla.** Una letra, y después cero o más veces una letra o un dígito: `secuencia`, y
`clausura` de un `elemento-que` cuyo predicado acepta las dos clases de caracteres.

**B. Lo consumido.** Un resto siempre es una cola de la entrada: los combinadores solo toman `cdr`.
Lo consumido son entonces los primeros elementos de la entrada, tantos como la diferencia entre los
dos largos. Con `(a b c d)` y el resto `(c d)`, 4 − 2 = 2: `(a b)`.

**C. Generar y probar, otra vez.** `r` genera los restos, y la prueba mira lo que consumió cada uno:
`restringido` es `filtrar` aplicado a la lista de éxitos de `r`, con un predicado que necesita la
entrada para calcular lo consumido, y por eso va dentro de la `lambda` que la recibe.

::: solucion 5-9-17
:::

**Una versión que falla.** Preguntar al final, con la entrada entera,

```scheme sin-ejecutar
(define (identificador? entrada)
  (and (reconocida? nombre-alfanumerico entrada)
       (not (member entrada reservadas))))
```

contesta bien si una cadena es un identificador, pero no es un reconocedor: no deja restos, y no
sirve dentro de una gramática más grande. En `si=3`, una asignación como «identificador, `=`,
numeral» tiene que descartar el prefijo `si` en el momento, y eso hace `restringido`, resto por
resto.

**Ambigüedades del enunciado.** Las palabras reservadas se comparan con mayúsculas y minúsculas
distintas: `Si` es un identificador. `char-alphabetic?` acepta cualquier letra, también las que
tienen tilde.

**Lo que Verificar no ve.** Las pruebas comparan resultados: no ven cómo se calcula lo consumido ni
si `restringido` usa `filtrar`. Tampoco prueban letras con tilde, que `char-alphabetic?` acepta.

**Otras soluciones.** `consumido` por recursión, sin `primeros`: mientras la entrada sea más larga
que el resto, su primero se consumió. Y `restringido` con `mapeo-aplanado`, donde cada resto da una
lista de uno o de ninguno, como hace `terminal`:

::: solucion 5-9-17 recursivas
:::

**Referencias.** Los combinadores, del ejercicio 5-9-30; `elemento-que`, del 5-9-16. El ejercicio
3-9-22 reconoce los identificadores de Ada (L-99 P96) con un autómata, una tabla de transiciones que
lee un carácter por vez; aquí el mismo tipo de lenguaje sale de una gramática, sin estados. El
ejercicio 5-9-33 vuelve a quedarse con un solo éxito, con un corte.

## Ejercicio 5-9-18 — n reinas sobre un tablero empezado {#ejercicio-5-9-18}

**Ejemplos primero.** En el tablero de 4 por 4, sin reinas puestas, el árbol de la búsqueda es chico.
La primera casilla libre es `(1 . 1)`, así que la primera reina va en la columna 1, en alguna de sus
cuatro filas:

| Reina de la columna 1 | Qué pasa después | Soluciones |
|---|---|---|
| `(1 . 1)` | la columna 2 da `(2 . 3)` o `(2 . 4)`; las dos se trancan antes de la cuarta reina | ninguna |
| `(1 . 2)` | solo sigue `(2 . 4)`, después `(3 . 1)`, después `(4 . 3)` | una |
| `(1 . 3)` | solo sigue `(2 . 1)`, después `(3 . 4)`, después `(4 . 2)` | una |
| `(1 . 4)` | como `(1 . 1)`, reflejado | ninguna |

Leídas como la lista de sus filas, de la columna 1 a la 4, las soluciones son `(2 4 1 3)` y
`(3 1 4 2)`, las dos del ejemplo 5-9-ocho-reinas. Una reina puesta en `(1 . 1)` deja solo la primera
fila de la tabla: ninguna solución. Una casilla prohibida en `(2 . 1)` y otra en `(3 . 1)` tapan una
solución cada una: ninguna.

**A. El tablero empezado.** Es `tablero-inicial` filtrado con una prueba de dos partes: la casilla no
está prohibida, y `todos?` dice que ninguna reina puesta la amenaza. Como cada reina se amenaza a sí
misma, sus casillas también salen. También se puede escribir poniendo las reinas de a una con
`tablero-con-reina`, y después quitando las prohibidas.

**B. La lista de éxitos.** Lo que cambia de un paso al otro son tres cosas: las reinas que ya están,
el tablero de casillas libres y cuántas faltan. Una función auxiliar, `completadas-desde`, las recibe:

- **si no falta ninguna**, las reinas de ahora son una solución, y la lista de éxitos es
  `(list reinas)`: una solución, no ninguna;
- **si faltan**, las candidatas son las casillas libres de la primera columna que tiene alguna; cada
  una se pone (`cons` a las reinas, `tablero-con-reina` al tablero) y se completa lo que queda.
  `mapeo-aplanado` junta las listas de soluciones de todas las candidatas. Sin candidatas, el
  resultado es `'()`, sin escribir ese caso aparte.

Las candidatas salen de filtrar el tablero por la columna de su primer elemento,
`(car (car tablero))`, porque el tablero está ordenado por columnas.

**Una versión intermedia que repite.** Si las candidatas son **todas** las casillas libres, y no solo
las de una columna, cada solución aparece una vez por cada orden en que se pueden poner sus reinas:

```scheme sin-ejecutar
(define (completadas-desde reinas tablero faltan)
  (if (= faltan 0)
      (list reinas)
      (mapeo-aplanado (lambda (c)
                        (completadas-desde (cons c reinas)
                                           (tablero-con-reina tablero c)
                                           (- faltan 1)))
                      tablero)))
; (length (todas-las-completadas 4 '() '())) ; ⇒ 48
```

Son 48 = 2 · 4! listas para 2 soluciones; en 6 por 6, 2880 = 4 · 6!. Fijar la columna no pierde
ninguna: toda solución tiene una reina en esa columna, y esa casilla no está amenazada por las de
antes, así que está entre las candidatas.

**C. La primera o `#f`.** La misma recursión, con `or` en lugar de `mapeo-aplanado`: un `let` con
nombre recorre las candidatas; si la primera lleva a una solución, `or` la devuelve y no mira las
demás; si no, prueba la siguiente; si no quedan, `#f`. Cuando no falta ninguna reina, el resultado
son las reinas: una lista, que para `or` es verdadera (solo `#f` es falso).

::: solucion 5-9-18
:::

**La primera frente a la lista de éxitos.** También se puede tomar el `car` de la lista de éxitos:

::: solucion 5-9-18 la-primera-de-la-lista
:::

Las dos dan la misma solución, porque `mapeo-aplanado` deja las soluciones en el orden en que se
prueban las candidatas, y pasan las mismas pruebas. La diferencia está en el trabajo: la versión con
`or` se detiene en la primera, y la del `car` arma la lista entera antes de mirarla. En 6 por 6 la
búsqueda completa visita 165 tableros, y la primera solución aparece mucho antes; en 8 por 8, la lista
de éxitos tiene 92 soluciones y visita 2757 tableros, demasiados para el navegador:

```scheme sin-ejecutar
(length (todas-las-completadas 8 '() '()))        ; ⇒ 92
```

La lista de éxitos es más simple de escribir y de probar; la búsqueda con `or` es la vuelta atrás de
HtDP, que se escribe a mano. En el capítulo 6, con listas perezosas, la lista de éxitos calcula sus
elementos recién cuando se piden: su primer elemento cuesta lo mismo que la versión con `or`, sin
escribir una búsqueda distinta.

**Ambigüedad del enunciado.** Si las reinas puestas se amenazaran entre sí, la búsqueda no lo vería:
completaría el tablero igual. El enunciado lo excluye; un verificador como el del ejercicio 5-9-03,
aplicado a las puestas antes de empezar, lo evitaría. Las soluciones llevan las reinas nuevas
adelante y las puestas al final, y las pruebas las leen por columna, con `assv`, para no depender de
ese orden.

**Lo que Verificar no ve.** Que `reinas-completadas` se detenga en la primera: la alternativa que arma
toda la lista pasa las mismas pruebas.

**Referencias.** El tablero de casillas libres, del ejercicio 5-9-03; las colocaciones columna por
columna, del ejemplo 5-9-ocho-reinas, que esta búsqueda generaliza a un tablero empezado; la búsqueda
perezosa, en el capítulo 6. La vuelta atrás con continuaciones, que no arma ninguna lista, es de la
Parte IV.

## Ejercicio 5-9-19 — Particiones acotadas {#ejercicio-5-9-19}

**Ejemplos primero.** Las 11 particiones de 6, con las dos preguntas de cada parte:

| Partición | Partes | ¿Partes hasta 4? | ¿Sin consecutivos? |
|---|---|---|---|
| `(6)` | 1 | no | sí |
| `(5 1)` | 2 | no | sí |
| `(4 2)` | 2 | sí | sí |
| `(4 1 1)` | 3 | sí | sí |
| `(3 3)` | 2 | sí | sí |
| `(3 2 1)` | 3 | sí | no |
| `(3 1 1 1)` | 4 | sí | sí |
| `(2 2 2)` | 3 | sí | sí |
| `(2 2 1 1)` | 4 | sí | no |
| `(2 1 1 1 1)` | 5 | sí | no |
| `(1 1 1 1 1 1)` | 6 | sí | sí |

Con a lo sumo 2 partes de hasta 4 quedan `(4 2)` y `(3 3)`; sin consecutivos quedan 8.

**A. Generar y filtrar.** La cota de las partes ya la sabe cumplir el generador: `(particiones n m)`
da solo particiones con partes hasta `m`. Falta la cantidad de partes, que es el largo de cada lista,
y `filtrar` se queda con las de largo hasta `k`. Como `filtrar` conserva el orden, el resultado va en
el orden de `particiones`.

**B. La prueba, sobre una partición.** Una partición es decreciente, así que si tiene dos números
consecutivos, $a$ y $a - 1$, están uno al lado del otro: entre ellos no cabe ningún otro número. Por
eso alcanza con mirar cada parte con la que la sigue, y `sin-consecutivos?` es un recorrido como el
de `ordenada?` del ejercicio 3-6-04: una lista de cero o un elemento cumple; si no, la diferencia entre
las dos primeras no es 1 y el resto cumple. Una diferencia 0 (una parte repetida) está permitida.

::: solucion 5-9-19
:::

**Una prueba que se equivoca.** Si `sin-consecutivos?` comparara cada parte con **todas** las
siguientes, el resultado sería el mismo, pero haría más trabajo para nada. Si en cambio comparara solo
la primera con la segunda, `(4 2 1)` pasaría por bueno: el 2 y el 1 son consecutivos, y están más
adelante.

**Podar.** Las particiones de 20 son 627, y solo 11 tienen a lo sumo dos partes. Generar y filtrar
arma las 627 para quedarse con 11; con la cota de partes como argumento, la recursión deja de
extender una partición que ya gastó sus `k` partes, y `(particiones-acotadas 20 2 20)` hace 421
llamadas, contra 6173 de `(particiones 20 20)`.

En `particiones-acotadas` con poda, usar la parte `m` gasta una de las `k` partes; sin partes
disponibles y con algo para sumar, no hay ninguna partición. En la parte B, la poda pide saber cuál
fue la última parte que se usó: después de una parte `p`, la siguiente puede ser otra `p` o cualquiera
hasta `p − 2`, nunca `p − 1`. Dos funciones que se llaman entre sí lo dicen: `con-primera-parte` da las
que empiezan con `p`, y `sin-consecutivos-hasta` junta las de cada primera parte posible, de mayor a
menor. Las dos versiones dan las particiones en el mismo orden que el filtro:

::: solucion 5-9-19 podando
:::

**Lo que Verificar no ve.** Las pruebas comparan las listas en el orden que pide el enunciado: no ven
si la solución genera y filtra o poda.

**Referencias.** `particiones` es del ejercicio 5-9-06, y la recursión en árbol con dos ramas, del
ejercicio 3-10-37. Agregar un argumento que lleve lo que se gastó (las partes, aquí; lo que falta
sumar, en el ejercicio 5-9-04) es la manera de podar de toda la sección, como las columnas ya
ocupadas de `colocaciones` en el ejemplo 5-9-ocho-reinas.

## Ejercicio 5-9-20 — Subsecuencia creciente más larga {#ejercicio-5-9-20}

**El espacio de búsqueda, a mano.** Una lista de 4 números tiene $2^4 = 16$ subsecuencias, una por
cada manera de elegir qué elementos quedan: son sus subconjuntos, en el orden de la lista. Con
`(3 1 4 2)`:

| Largo | Subsecuencias crecientes | Las que no son crecientes |
|---|---|---|
| 0 | `()` | — |
| 1 | `(3)`, `(1)`, `(4)`, `(2)` | — |
| 2 | `(3 4)`, `(1 4)`, `(1 2)` | `(3 1)`, `(3 2)`, `(4 2)` |
| 3 | — | `(3 1 4)`, `(3 1 2)`, `(3 4 2)`, `(1 4 2)` |
| 4 | — | `(3 1 4 2)` |

El mayor largo es 2, y hay tres subsecuencias crecientes de ese largo: por eso el enunciado acepta
cualquiera.

**A. Una sección.** `(seccion-izquierda < x)` es la función que recibe `y` y pregunta `(< x y)`: «¿x
es menor que y?», es decir, «¿y es mayor que x?». Es la pregunta que `filtrar` necesita. Con
`seccion-derecha` habría que fijar el otro argumento de `>`: `(seccion-derecha > x)`.

**B. Usar o descartar.** Para `(3 1 4 2)`:

1. **Un ejemplo:** la respuesta tiene largo 2.
2. **Su estructura:** el primero, 3, está en la subsecuencia o no.
3. **Los resultados más chicos:** si está, lo que sigue tiene que ser mayor que 3, así que sale de
   `(mayores-que 3 '(1 4 2))`, que es `(4)`, y la mejor es `(4)`; si no está, la mejor de `(1 4 2)` es
   `(1 4)`.
4. **Cómo se combinan:** `(3 4)` contra `(1 4)`: empatan, y `argumento-maximo` se queda con la
   primera de la lista que recibe, la que usa el 3.

El caso base es la lista vacía, cuya única subsecuencia es la vacía. `mayores-que` hace el trabajo
de la prueba antes de generar: las subsecuencias que empiezan con el 3 se arman solo con los mayores
que 3, y nunca se genera una que no sea creciente. Es la poda de `colocaciones` en el ejemplo
5-9-ocho-reinas.

::: solucion 5-9-20
:::

**Una versión que falla.** Si la rama que usa el primero siguiera con `(cdr l)` en lugar de los
mayores que él, devolvería la lista entera: `(subsecuencia-creciente-maxima '(3 1 4 2))` daría
`(3 1 4 2)`, porque con el primero siempre se gana uno más. La rama que lo usa tiene que garantizar
que lo que sigue lo respeta.

**Ambigüedad.** «Creciente» se toma como estrictamente creciente, así que `(2 2 2)` da `(2)`; con
`(seccion-izquierda <= x)`, «no decreciente», daría `(2 2 2)`.

**Cuánto cuesta.** Si la lista ya es creciente, como `(1 2 … 10)`, los mayores que el primero son
todo el resto, y cada llamada hace dos llamadas sobre una lista un elemento más corta: $2^{11} - 1 =
2047$ llamadas para 10 números, el peor caso. Si es decreciente, la rama que usa el primero se queda
enseguida sin candidatos y las llamadas son unas $2n$. Generar todas las subsecuencias, en cambio,
arma siempre las $2^n$.

**Lo que Verificar no ve.** Como puede haber varias respuestas, las pruebas miran el largo y que el
resultado sea creciente y una subsecuencia de la lista; en las listas con una sola respuesta lo
comparan con ella. No ven si se usa `mayores-que` o se generan todas las subsecuencias.

**Otras soluciones.** Generar y probar, sin poda: todas las subsecuencias son `subconjuntos` del
ejercicio 5-2-18, que conserva el orden; `filtrar` se queda con las crecientes, y `argumento-maximo`,
con una de las más largas, que puede no ser la misma que elige la solución:

::: solucion 5-9-20 generar-y-probar
:::

La elección entre las dos ramas también se puede escribir con un `if` que compara los largos:

::: solucion 5-9-20 sin-argumento-maximo
:::

**Referencias.** `filtrar` es de la sección 5.4, las secciones de la 5.3, y usar o descartar el
primero, de `mejor-caja` en el ejemplo 5-9-mochila. La subsecuencia común más larga de dos listas es
el ejercicio 5-9-21. Se puede evitar repetir trabajo calculando, de derecha a izquierda, la mejor
subsecuencia que empieza en cada elemento: es programación dinámica, como en el capítulo 12 de
*Concrete Abstractions*.

## Ejercicio 5-9-21 — Subsecuencia común y distancia de edición {#ejercicio-5-9-21}

**A. Ejemplos primero.** `(m t e)` es subsecuencia de `(m a t e)`: la `m` coincide con la `m`, la `a`
se saltea, y después coinciden `t` y `e`. `(t m)` no lo es: la `m` aparece solo antes de la `t`. Los
casos salen de recorrer las dos listas juntas:

- si `s` se acabó, ya se encontraron todos sus elementos: `#t`;
- si `l` se acabó y `s` no, falta alguno: `#f`;
- si los primeros coinciden, ese elemento de `l` se usa, y se sigue con los dos restos;
- si no, el primero de `l` se saltea, y `s` sigue entera.

El recorrido es lineal: cada paso descarta un elemento de `l`. No hace falta buscar, porque usar el
primer elemento de `l` que coincide nunca es peor que esperar a otro igual más adelante.

**B. Dos caminos en cada paso.** Para la subsecuencia común sí hay que buscar. El árbol de llamadas
para `(s o)` y `(o s)`:

```dot
digraph {
  node [shape=box, fontsize=11]
  r [label="(s o) y (o s)\n⇒ (o)"]
  x [label="(o) y (o s)\n⇒ (o)"]
  y [label="(s o) y (s)\n⇒ (s)"]
  x1 [label="() y (s)\n⇒ ()"]
  y1 [label="(o) y ()\n⇒ ()"]
  r -> x [label=" sin la s de la primera"]
  r -> y [label=" sin la o de la segunda"]
  x -> x1 [label=" o en común"]
  y -> y1 [label=" s en común"]
}
```

Cuando los primeros coinciden, ese elemento va en la común y se sigue con los dos restos. Cuando no
coinciden, alguno de los dos no está en la común: o el primero de la primera lista, o el primero de
la segunda. Se prueban las dos ramas y se elige la más larga con `argumento-maximo`, como `mejor-caja`
en el ejemplo 5-9-mochila. Aquí empatan `(o)` y `(s)`, y queda la primera. Si una de las listas está
vacía, la común es la vacía.

**C. Tres caminos.** La distancia de edición tiene la misma forma, con números en lugar de listas:

- si `a` se acabó, hay que insertar todo lo que queda de `b`: su largo;
- si `b` se acabó, hay que borrar todo lo que queda de `a`;
- si los primeros coinciden, no se toca nada, y cuentan los restos;
- si no, se hace un cambio, y se elige el mejor de tres caminos: **borrar** el primero de `a` (sigue
  `(cdr a)` contra `b`), **insertar** delante de `a` el primero de `b` (sigue `a` contra `(cdr b)`) o
  **reemplazar** el primero de `a` por el de `b` (siguen los dos restos).

*Concrete Abstractions* hace lo mismo mirando los **últimos** elementos de dos vectores, que se leen
sin modificarlos; con listas, lo natural es mirar los primeros. La cantidad de cambios es la misma.

::: solucion 5-9-21
:::

**Dos versiones que fallan.** Sin el caso de los primeros iguales, cada paso cuenta un cambio aunque
no haga falta: `(distancia-de-edicion '(r e m o) '(r e m o))` da 4 en lugar de 0. Y si se olvida el
reemplazo, la distancia de `(c a s a)` a `(m a s a)` da 2, un borrado y una inserción, en lugar de 1.

**Cuántas llamadas.** Contándolas como en la sección 3.10, con dos listas del mismo largo sin ningún
elemento en común, que es el peor caso:

| Largo de cada lista | 4 | 5 | 6 | 7 |
|---|---|---|---|---|
| Llamadas de `subsecuencia-comun-maxima` | 139 | 503 | 1847 | 6863 |
| Llamadas de `distancia-de-edicion` | 481 | 2524 | 13483 | 72958 |

Cada elemento más multiplica las llamadas de la distancia por más de 5. Sin embargo, cada llamada
recibe un resto de `a` y un resto de `b`, y con dos listas de 7 hay solo $8 \cdot 8 = 64$ pares de
restos distintos: casi todas las 72958 llamadas repiten una cuenta ya hecha. Guardar cada resultado
la primera vez, en una tabla indexada por los dos largos, es la **programación dinámica** del
capítulo 12 de *Concrete Abstractions*, que hace falta para comparar documentos o cadenas de ADN de
miles de elementos; necesita una tabla que se modifica, y queda fuera de la Parte I.

**Lo que Verificar no ve.** Como puede haber varias subsecuencias comunes del mayor largo, las
pruebas de la parte B miran el largo del resultado y que sea subsecuencia de las dos listas. No ven si
la búsqueda poda o genera todo.

**Otras soluciones.** La parte B por generar y probar: las subsecuencias de `a` son sus
`subconjuntos` (ejercicio 5-2-18), que conservan el orden; `filtrar` se queda con las que también son
subsecuencias de `b`, y `argumento-maximo` elige una de las más largas. Con `a` de 7 elementos son
128 candidatos. La parte C, en la misma alternativa, compara desde el final como *Concrete
Abstractions*: con las listas dadas vuelta, los últimos pasan a ser los primeros.

::: solucion 5-9-21 generar-y-probar
:::

**Referencias.** La subsecuencia creciente más larga es el ejercicio 5-9-20, con la misma elección
entre usar y descartar. Los símbolos se comparan con `eq?`; con listas de números o de cadenas haría
falta `equal?`.

## Ejercicio 5-9-22 — Formatear un párrafo {#ejercicio-5-9-22}

**Por qué el cubo.** Con dos líneas, una que sobra 9 lugares y otra que sobra 1 suman 10 de
sobrante, igual que dos líneas que sobran 5 cada una. Al cubo, la primera opción cuesta
$729 + 1 = 730$ y la segunda $125 + 125 = 250$: el cubo castiga los huecos grandes, y el mejor
formateo reparte el sobrante entre las líneas. La última línea no cuenta porque el final de un
párrafo queda corto sin que se note.

**El espacio de búsqueda, a mano.** Con `("aaa" "bb" "cc" "ddddd")` y ancho 6, un formateo es la
lista de cuántas palabras lleva cada línea, y tiene que sumar 4. Los que respetan el ancho:

| Cantidades | Líneas | Costo |
|---|---|---|
| `(2 1 1)` | `aaa bb` (sobra 0), `cc` (sobra 4), `ddddd` | $0 + 64 = 64$ |
| `(1 2 1)` | `aaa` (sobra 3), `bb cc` (sobra 1), `ddddd` | $27 + 1 = 28$ |
| `(1 1 1 1)` | `aaa`, `bb`, `cc`, `ddddd` | $27 + 64 + 64 = 155$ |

`(2 2)` y `(1 3)` no sirven: `cc ddddd` ocupa 8 y `bb cc ddddd`, 11. El mejor es `(1 2 1)`, y no
llena la primera línea, aunque entraban dos palabras: llenar cada línea con todo lo que entra, la
estrategia voraz, deja aquí un hueco de 4 en la segunda.

**A y B. Medir.** Una línea ocupa las letras de sus palabras más un espacio entre cada dos: la suma de
los `string-length` más el largo menos 1. `cuantas-entran` recorre las palabras con lo que queda
libre: la primera palabra gasta su largo, y cada una de las siguientes, su largo más el espacio que la
separa de la anterior. Se detiene en la primera que no entra.

**C. Probar cada primera línea.** Como `mejor-caja` en el ejemplo 5-9-mochila, la búsqueda decide algo
sobre el principio y deja el resto a la llamada recursiva, pero aquí hay más de dos opciones: la
primera línea puede llevar 1, 2, …, `cuantas-entran` palabras. Para cada `k`:

1. las `k` primeras palabras forman la primera línea, que cuesta `costo-de-linea`;
2. `(list-tail palabras k)` son las que quedan, y su mejor formateo sale de la llamada recursiva;
3. el formateo completo pone `k` delante de las cantidades del resto, y su costo es la suma.

`map` sobre `(intervalo 1 (cuantas-entran palabras ancho))` arma un formateo por cada `k`, y
`argumento-minimo` con `formateo-costo` se queda con el más barato. El caso base es «todas entran en
una línea»: esa línea es la última, y no cuesta nada. Si `cuantas-entran` es igual al largo, se cae
en el caso base, así que `k` nunca toma todas las palabras en el caso recursivo.

**D. Repartir.** `mejor-formateo` decide **cuántas** palabras van en cada línea; `en-lineas`, del
ejercicio 3-3-20, las reparte. La palabra imposible se pregunta antes de buscar, con `alguno?`: así la
precondición de `mejor-formateo` se cumple siempre que se la llama. *Concrete Abstractions* da un
error en ese caso; aquí el símbolo `imposible` es un valor más, que quien llama puede
preguntar con `eq?`.

::: solucion 5-9-22
:::

**Una versión que falla.** Si el caso base fuera «no quedan palabras», con costo 0, y el caso recursivo
probara todos los `k` hasta `cuantas-entran`, la última línea también pagaría su sobrante: con el
ejemplo, `(1 2 1)` costaría $27 + 1 + 1 = 29$, porque `ddddd` también pagaría su
sobrante de 1. Con otros párrafos el formateo elegido cambia, para llenar también la última línea,
que nadie quiere llena.

**E. Contar las llamadas.** `llamadas-de-mejor-formateo` repite los dos casos: 1 si todas entran, y si
no, 1 más la suma de las llamadas para cada `k`. Con el párrafo de diez palabras de las pruebas,
`("la" "lluvia" "de" "anoche" "dejo" "charcos" "en" "toda" "la" "vereda")`, y sus últimas palabras:

| Palabras | 4 | 6 | 8 | 10 | 12 | 14 | 16 | 18 | 20 |
|---|---|---|---|---|---|---|---|---|---|
| Llamadas, ancho 14 | 4 | 11 | 36 | 110 | 332 | 1108 | 2827 | 9092 | 27278 |

(De 12 a 20 palabras, el mismo párrafo repetido dos veces.) Cada dos palabras más, las llamadas se
multiplican por 3 aproximadamente: crecen en forma exponencial. Con líneas más anchas entran más
palabras en cada una, y hay más `k` para probar: con ancho 30 y 20 palabras son 43860. Pero cada
llamada recibe una **cola** del párrafo, y un párrafo de 20 palabras tiene solo 20 colas distintas: casi
todo se recalcula. *Concrete Abstractions* (ejercicios 12.26 y 12.27) guarda el mejor formateo de
cada cola en una tabla indexada por la cantidad de palabras, la programación dinámica, que queda fuera
de la Parte I.

**Lo que Verificar no ve.** Las pruebas comparan los formateos y las líneas, y cuentan las llamadas de
la recursión que describe el enunciado: otra recursión que dé el mismo formateo con otra cantidad de
llamadas pasa las pruebas de C y D, pero no las de E.

**Otras soluciones.** *Concrete Abstractions* convierte primero el párrafo en la lista de los anchos
de sus palabras, una sola vez, y busca sobre números; las cadenas vuelven recién al repartir:

::: solucion 5-9-22 con-anchos
:::

**Referencias.** `en-lineas` es del ejercicio 3-3-20, que anunciaba este uso: decidir cuántas
palabras van en cada línea y repartirlas después. `argumento-minimo` es del ejercicio 5-2-08, y la
cuenta de llamadas, de la sección 3.10. La búsqueda de la mejor opción entre varias es la de
`mejor-caja` en el ejemplo 5-9-mochila, con más de dos ramas.

## Ejercicio 5-9-23 — Es satisfacible {#ejercicio-5-9-23}

**El espacio de búsqueda, a mano.** Con `n` variables hay $2^n$ asignaciones: 4 con dos, 32 con
cinco. Para $f(a, b, c) = (a \lor b) \land \lnot a \land \lnot c$:

| Asignación | $a \lor b$ | $\lnot a$ | $\lnot c$ | $f$ |
|---|---|---|---|---|
| `(#t #t #t)` | #t | #f | #f | #f |
| `(#t #t #f)` | #t | #f | #t | #f |
| `(#t #f #t)` | #t | #f | #f | #f |
| `(#t #f #f)` | #t | #f | #t | #f |
| `(#f #t #t)` | #t | #t | #f | #f |
| `(#f #t #f)` | #t | #t | #t | **#t** |
| `(#f #f #t)` | #f | #t | #f | #f |
| `(#f #f #f)` | #f | #t | #t | #f |

Una sola fila es un éxito: `f` es satisfacible, y su lista de modelos es `((#f #t #f))`.

**A y B. Generar y probar.** El generador ya está escrito: `asignaciones`. La prueba es aplicar `f` a
una asignación, y como `f` recibe `n` argumentos sueltos y la asignación es una lista, la aplica
`apply`, como en `tabla-de-verdad` del ejercicio 5-5-02. Con la prueba en una `lambda`, `alguno?`
responde si hay solución y `filtrar` da todas: «es satisfacible» es lo mismo que «la lista de
modelos no es vacía».

**C. Una tautología es una negación insatisfacible.** `f` es verdadera en todas las asignaciones si
y solo si su negación no es verdadera en ninguna. La negación de `f` es una función de los mismos `n`
argumentos; como `n` cambia, se la escribe con un parámetro con punto (sección 1.5): `(lambda valores
…)` recibe todos los argumentos en una lista, y `apply` se los pasa a `f`:

```scheme sin-ejecutar
(lambda valores (no (apply f valores)))
```

**D. Equivalentes.** Dos fórmulas son equivalentes si ninguna asignación les da valores distintos:
la fórmula «`f` y `g` difieren» no es satisfacible. Con booleanos, «difieren» es `(not (eq? … …))`.
Con D, las leyes de la lógica se comprueban por fuerza bruta: De Morgan, la distributiva, y que una
implicación y su recíproca no son lo mismo.

::: solucion 5-9-23
:::

**Una versión que falla.** Escribir la negación como `(lambda (valores) (no (apply f valores)))`,
con un solo parámetro sin punto, da un error: `satisfacible?` la aplica con `apply` a una
asignación de `n` valores, y la `lambda` espera uno solo. Aun con `n` = 1, `valores` es un booleano y
no una lista, y el `apply` de adentro falla.

**Cuánto se prueba.** `satisfacible?` se detiene en el primer éxito, porque `alguno?` deja de
recorrer, pero la lista de asignaciones ya se construyó entera antes de empezar: las $2^n$. Generar
solo hasta encontrar la primera es la búsqueda perezosa del capítulo 6. La alternativa
`fijando-la-primera`, abajo, no arma la lista: fija la primera variable en `#t` y busca; solo si no
encuentra, la fija en `#f`. Con cinco variables, la contradicción
`(lambda (a b c d e) (and a (not a)))` prueba igual las 32 asignaciones con cualquiera de las dos:
el problema de la satisfacibilidad no tiene, que se sepa, un método que evite el crecimiento
exponencial en el peor caso.

**Lo que Verificar no ve.** Las pruebas no ven si `tautologia?` y `equivalentes?` usan
`satisfacible?` o recorren las asignaciones con `todos?`: las dos dan los mismos valores.

**Otras soluciones.** Con la lista de éxitos: `satisfacible?` pregunta si `modelos` no es vacía, y
`tautologia?`, si los modelos son las $2^n$ asignaciones:

::: solucion 5-9-23 con-modelos
:::

Fijando la primera variable, sin la lista de asignaciones: `fijada` devuelve la función de `n − 1`
variables que se obtiene al darle a la primera el valor `v`, y el `or` deja de buscar con el primer
éxito:

::: solucion 5-9-23 fijando-la-primera
:::

**Referencias.** `asignaciones` y `tautologia?` con `todos?`, del ejercicio 5-5-02 (L-99 P46–P48); el
parámetro con punto, de la sección 1.5; `alguno?` y `filtrar`, de la sección 5.4.

## Ejercicio 5-9-24 — Descifrar con un diccionario {#ejercicio-5-9-24}

**El espacio de búsqueda, a mano.** El mensaje `("sq" "dqk")` tiene una palabra de dos letras y una de
tres. El diccionario tiene cuatro de dos (el, la, de, un) y tres de tres (sol, mar, pan): hay
$4 \cdot 3 = 12$ maneras de elegir. Pero la q aparece en las dos palabras cifradas, y tiene que ser la
misma letra clara en las dos:

| sq | La q es | dqk compatible |
|---|---|---|
| el | l | ninguna: sol, mar y pan no tienen una l en el medio |
| la | a | mar y pan |
| de | e | ninguna |
| un | n | ninguna |

Quedan dos lecturas, «la mar» y «la pan»: el diccionario no sabe de gramática, y la lista de éxitos
tiene las dos.

**A. Ajustar una palabra.** Se recorren a la vez las letras de las dos palabras, con un `let` con
nombre que lleva la tabla. Para cada par (cifrada, clara) hay tres casos, según lo que la tabla ya
dice de la cifrada:

- **no dice nada:** se agrega el par con `extendida`, salvo que la clara ya sea la imagen de otra
  cifrada (lo pregunta `imagen?`, que busca entre los `cdr` de la tabla); entonces, `#f`;
- **dice la misma clara:** se sigue sin cambiar la tabla (es la a de «casa», que aparece dos veces);
- **dice otra clara:** `#f`.

`valor-de` con `#f` por omisión distingue el primer caso de los otros dos, porque ninguna letra es
`#f`.

**B. Buscar palabra por palabra.** Es la búsqueda de las reinas con otro dato: una «columna» es una
palabra cifrada, y una «fila» es una palabra del diccionario. En los cuatro pasos:

1. **Un ejemplo:** las sustituciones de `("sq" "dqk")` partiendo de la tabla vacía.
2. **Su estructura:** la primera palabra, `"sq"`, y el resto, `("dqk")`.
3. **El resultado del resto:** para cada tabla ajustada con `"sq"`, las sustituciones de `("dqk")`
   partiendo de esa tabla.
4. **Cómo se combina:** juntar las listas de todas las palabras claras con `mapeo-aplanado`; una clara
   de otro largo, o que no se ajusta, aporta la lista vacía.

Sin palabras que leer, la tabla armada es un éxito: la lista de una sola tabla. Por eso la búsqueda
lleva la tabla como segundo argumento de un `let` con nombre, `buscar`, que empieza con la vacía.

**C. Leer.** Cada tabla se aplica a cada letra de cada palabra con `map`; una letra que no estuviera
en la tabla saldría como `?`, pero no pasa: cada tabla viene de leer todas las palabras.

::: solucion 5-9-24
:::

**Una versión que falla.** Sin la pregunta de `imagen?`, dos letras cifradas distintas pueden llevar
a la misma clara. El mensaje `("ab" "cb")` se leería «el el», «la la», «de de» y «un un»: la a y la c
llevarían a la misma letra. Con la pregunta, la lista de éxitos es vacía, como debe: en un cifrado
por sustitución, dos palabras cifradas distintas son palabras claras distintas.

**Generar todo y filtrar al final.** La alternativa `generar-y-filtrar` arma primero todas las
elecciones de una palabra clara del mismo largo para cada cifrada, y después la tabla de cada una.
Para `("ts" "uqzg" "zgdq" "lgs")` son $4 \cdot 6 \cdot 6 \cdot 3 = 432$ elecciones. La búsqueda que
ajusta en cada paso deja vivas 4 tablas después de la primera palabra, 10 después de la segunda, 3
después de la tercera y 1 al final: unas cien llamadas a `tabla-ajustada` en lugar de las 432
elecciones. Con un diccionario de verdad, de miles de palabras, la diferencia es la que hay entre
terminar y no terminar.

::: solucion 5-9-24 generar-y-filtrar
:::

**Lo que Verificar no ve.** Las pruebas comparan las lecturas: no ven si la búsqueda poda en cada
palabra o filtra al final. Tampoco el orden de los pares en cada tabla, que cambia de una solución a
otra: las pruebas de `tabla-ajustada` preguntan por cada letra con `assv`.

**Referencias.** Las tablas, de la sección 3.9; la búsqueda que extiende de a un paso y prueba en cada
paso, del ejemplo 5-9-ocho-reinas; el cifrado de César, que tiene solo 26 claves, del ejercicio
5-9-08. El curso 6.001 del MIT plantea esta búsqueda con vuelta atrás explícita; con la lista de
éxitos, la vuelta atrás la hace `mapeo-aplanado`: una rama que falla aporta la lista vacía.

## Ejercicio 5-9-25 — Misioneros y caníbales {#ejercicio-5-9-25}

**El espacio de búsqueda, a mano.** Con tres y tres, un estado tiene de 0 a 3 misioneros y de 0 a 3
caníbales a la izquierda, y el bote en una de las dos orillas: 32 estados, de los que solo 20 son
válidos. Desde el inicio, `(3 3 izq)`, el bote de dos tiene cinco viajes:

| Viaje | Estado | ¿Válido? |
|---|---|---|
| `(0 . 1)` | `(3 2 der)` | sí |
| `(0 . 2)` | `(3 1 der)` | sí |
| `(1 . 0)` | `(2 3 der)` | no: a la izquierda, 2 misioneros y 3 caníbales |
| `(1 . 1)` | `(2 2 der)` | sí |
| `(2 . 0)` | `(1 3 der)` | no: 1 misionero y 3 caníbales |

**A. Los viajes, por generar y probar.** Los pares de 0 a `b` en cada lugar son $(b+1)^2$; con
`b` = 2, nueve. Se generan con `mapeo-aplanado` sobre los misioneros y `map` sobre los caníbales, como
las colocaciones de las reinas, y se quedan los que llevan de 1 a `b`: cinco. `(<= 1 (+ m c) b)`
compara tres números a la vez, como permite el informe R5RS para `<=`.

**B. Los siguientes, con `map` y `filtrar`.** El ejercicio 4-7-13 recorría los viajes con una
recursión propia; aquí `map` aplica cada viaje y `filtrar` quita los estados inválidos. El viaje se
resta de la orilla izquierda si el bote sale de ella y se suma si vuelve: un `signo`, -1 o 1, evita
escribir dos veces el estado nuevo. `estados-siguientes` es una fábrica: con `n` y `b` fijos, devuelve
la función que espera el estado, y la búsqueda de la parte C la recibe sin saber de misioneros.

**C. La búsqueda por niveles.** El camino más corto de la sección 4.7 tenía una cola de caminos y se
detenía en el primero que llegaba. Para tener todos los más cortos, se avanza un **nivel** entero por
vez: la lista de todos los caminos de `k` pasos. En los cuatro pasos:

1. **Un ejemplo:** en el laberinto de la sección 4.7, de a1 a c3.
2. **Su estructura:** el nivel 0 es `((a1))`; el nivel 1, `((b1 a1) (a2 a1))`, con cada camino al
   revés, el último estado adelante, como en la sección 4.7.
3. **El resultado del nivel siguiente:** `mapeo-aplanado` extiende cada camino con cada siguiente de
   su último estado, y junta todo en un nivel.
4. **Cómo se termina:** si algún camino del nivel llega, esos son las soluciones (`filtrar` con
   `final?`, y cada uno dado vuelta); si el nivel queda vacío, no hay ninguna.

Para no dar vueltas, se lleva la lista de los estados `vistos`: un estado alcanzado en un nivel
anterior ya tiene un camino más corto, y cualquier solución que pase por él de nuevo es más larga.

::: solucion 5-9-25
:::

**Una versión que falla.** Marcar un estado como visto apenas un camino lo alcanza, dentro del mismo
nivel, parece más económico. Pero dos caminos del mismo largo pueden llegar al mismo estado, y el
segundo se descarta: con tres y tres, esa versión encuentra una sola de las cuatro soluciones. La
lista `vistos` se actualiza al pasar de nivel, con los estados del nivel nuevo, y por eso dos caminos
de un mismo nivel pueden compartir un estado.

**Cuántas soluciones.** Las travesías más cortas, según `n` y `b`:

| `n` | `b` | Soluciones | Viajes |
|---|---|---|---|
| 1 | 1 | ninguna | — |
| 2 | 2 | 4 | 5 |
| 3 | 2 | 4 | 11 |
| 4 | 2 | ninguna | — |
| 4 | 3 | 32 | 9 |
| 5 | 3 | 25 | 11 |
| 6 | 3 | ninguna | — |

Con un bote de un lugar, nadie más que el que rema cruza, y alguien tiene que volver con el bote.
Con cuatro y cuatro y un bote de dos, el acertijo no tiene solución: la lista de éxitos vacía lo
dice sin más trabajo que recorrer los niveles hasta que se vacían.

**Lo que Verificar no ve.** Las pruebas comparan las soluciones, no cómo se buscaron: no ven si la
búsqueda lleva los `vistos` o solo evita repetir estados dentro de cada camino.

**Otras soluciones.** Sin la lista de los vistos, cada camino evita solo sus propios estados, como en
el ejercicio 4-7-13. Las soluciones son las mismas, porque un camino más corto nunca repite un estado,
pero los niveles intermedios tienen más caminos. Los viajes se generan sin filtrar: para `m`
misioneros, los caníbales van de 0 a `b − m`, y de 1 cuando no hay misioneros:

::: solucion 5-9-25 sin-repetir-en-el-camino
:::

**Referencias.** El acertijo, con una sola solución y una cola de caminos, en el ejercicio 4-7-13; el
camino más corto en un grafo, del ejemplo 4-7-anchura; la búsqueda que extiende de a un paso, del
ejemplo 5-9-ocho-reinas. Los estados del acertijo son los nodos de un grafo que nunca se escribe:
`estados-siguientes` da los vecinos de cada uno cuando se los pide. El capítulo 7 busca rutas en un
mapa, un grafo que sí se escribe, y con distancias.

## Ejercicio 5-9-26 — Salir de un laberinto {#ejercicio-5-9-26}

**El espacio de búsqueda, a mano.** En `laberinto-chico`, desde `(1 . 1)`:

| Casilla | Vecinas libres | Qué pasa |
|---|---|---|
| `(1 . 1)` | `(2 . 1)`, `(1 . 2)` | se prueba primero abajo |
| `(2 . 1)` | `(1 . 1)`, `(3 . 1)` | `(1 . 1)` ya está en el camino |
| `(3 . 1)` | `(2 . 1)` | ya está en el camino: callejón sin salida, `#f` |
| `(1 . 2)` | `(1 . 1)`, `(1 . 3)` | se vuelve a `(1 . 1)` y se prueba la derecha |
| `(1 . 3)` | `(2 . 3)`, `(1 . 2)` | |
| `(2 . 3)` | `(1 . 3)`, `(3 . 3)` | |
| `(3 . 3)` | `(2 . 3)`, `(3 . 4)` | |
| `(3 . 4)` | | en el borde: se salió |

El camino es la búsqueda de la sección menos el callejón: una búsqueda en profundidad, que sigue por
una vecina hasta el final antes de probar la siguiente.

**A y B. Las casillas.** `libre?` pregunta primero si la casilla está dentro, y solo entonces mira el
carácter: `and` deja de evaluar en el primer `#f`, y `list-ref` o `string-ref` fuera de rango darían un
error. `vecinas` arma las cuatro casillas de al lado, en el orden pedido, y `filtrar` se queda con las
libres: generar y probar, en chico.

**C. La recursión generativa.** La búsqueda no recorre un dato: genera, en cada paso, un problema
nuevo, el camino con una casilla más. Termina porque el camino nunca repite una casilla, y las
casillas son finitas. Se escribe con dos `let` con nombre:

- `buscar` recibe el camino hecho, al revés, con la casilla actual adelante. Si está en el borde,
  ese es el camino, dado vuelta.
- `probar` recorre las vecinas de la casilla actual. Las que ya están en el camino se saltean; para
  las otras, `(or (buscar …) (probar …))`: si seguir por esa vecina da un camino, ese es el valor; si
  da `#f`, se prueba con la siguiente. Sin vecinas, `#f`.

Es «la primera o `#f`» de la sección: el `or` es la vuelta atrás. Cuando una vecina da `#f`, el `or`
pasa a la siguiente de la misma casilla, sin deshacer nada, porque el camino de cada llamada es su
propio valor.

**D.** `hay-salida?` convierte el camino o `#f` en un booleano.

::: solucion 5-9-26
:::

**Una versión que falla.** Sin la pregunta de `member`, la búsqueda va de `(1 . 1)` a `(2 . 1)`, de ahí
vuelve a `(1 . 1)`, que tiene otra vez por primera vecina a `(2 . 1)`, y no termina nunca:

```scheme sin-ejecutar
(let probar ((candidatas (vecinas laberinto (car camino))))
  (cond ((null? candidatas) #f)
        (else (or (buscar (cons (car candidatas) camino))
                  (probar (cdr candidatas))))))
```

**Cuánto se prueba.** El camino evita repetir sus propias casillas, pero no recuerda las que otro
camino ya probó y no llevaron a la salida. En un pasillo de un solo ancho da igual. En una sala
abierta sin salida, la búsqueda prueba todos los caminos sin repetir que salen del inicio: 61 desde
el centro de una de 3 por 3, 2111 desde una esquina de una de 4 por 4 y 117161 desde el centro de una
de 5 por 5, que en Racket ya tarda unos segundos.
La alternativa `con-visitadas` lleva la lista de las casillas visitadas por cualquier camino, como el
recorrido en profundidad de la sección 4.7, y explora cada casilla una sola vez: en la sala de 5 por 5,
25 casillas. A cambio, el camino que da puede ser otro, porque una casilla ya visitada no se vuelve a
probar desde otro lado.

**Lo que Verificar no ve.** Las pruebas de los laberintos con un solo camino comparan el camino; la del
laberinto con columnas, que tiene muchos, comprueba que el camino sea válido: que empiece en el inicio,
termine en una de las dos salidas, no repita casillas y que cada una sea libre y esté al lado de la
anterior.

**Otras soluciones.** Una pila de caminos pendientes y las casillas visitadas, sin `or`:

::: solucion 5-9-26 con-visitadas
:::

**Referencias.** El recorrido en profundidad y el laberinto como grafo, de la sección 4.7; la búsqueda
en anchura del ejercicio 5-9-25, que da el camino más corto en lugar del primero; los tableros como
listas de cadenas, del ejercicio 5-9-38. El curso COMP 210 de Rice lo planteó en un examen, con un
laberinto generado al azar; aquí el laberinto es un dato.

## Ejercicio 5-9-27 — Solitario de clavijas {#ejercicio-5-9-27}

**Ejemplos primero.** Con clavijas en 1, 2, 4, 5 y 9, a mitad de partida, hay cuatro saltos válidos.
Cada uno deja un estado distinto, y desde cada estado se sigue igual:

| Salto | Queda | ¿Se puede terminar con una? |
|---|---|---|
| `(2 4 7)` | 1, 5, 7, 9 | no |
| `(1 4 8)` | 2, 5, 8, 9 | no |
| `(5 4 3)` | 1, 2, 3, 9 | sí: `(3 1 0)`, `(0 2 5)`, `(9 5 2)` |
| `(5 2 0)` | 0, 1, 4, 9 | sí: `(0 1 3)`, `(3 4 5)`, `(9 5 2)` |

La lista de éxitos de ese estado tiene dos secuencias de cuatro saltos: cada salto bueno, delante de
la secuencia que resuelve lo que deja.

**A. Los saltos.** Una línea `(a b c)` da dos saltos: de `a` a `c` por encima de `b`, que es la misma
terna, y de `c` a `a`, que es la terna dada vuelta. `(map reverse lineas-del-triangulo)` da todas las
líneas al revés, y `append` las pone después de las derechas. Es una tabla fija: se calcula una sola
vez, al definirla.

**B. Los saltos válidos.** Tres preguntas a `member`: hay clavija en `desde` y en `sobre`, y no en
`hasta`. `filtrar` las hace sobre los 18 saltos y conserva su orden.

**C. Después del salto.** Salen dos clavijas y entra una: un `filtrar` quita `desde` y `sobre`, y un
`cons` agrega `hasta`. El estado nuevo no queda ordenado, y no hace falta: el enunciado dice que el
orden no importa, y por eso las pruebas de C ordenan con `sort` antes de comparar.

**D. La lista de éxitos.** Los casos salen de la cantidad de clavijas:

- **una sola**: ya se ganó, y la única secuencia que falta es la vacía: `'(())`, una lista con una
  secuencia, no `'()`, que diría «no hay ninguna»;
- **más de una**: cada salto válido `s` deja un estado; sus soluciones son secuencias, y `s` va
  delante de cada una con `map`. `mapeo-aplanado` junta las de todos los saltos. Si no hay saltos
  válidos, el resultado es `'()`: la partida quedó trabada con varias clavijas.

::: solucion 5-9-27
:::

**El tablero lleno.** El árbol de partidas desde el tablero con el agujero 1 vacío tiene 260 estados y
14 secuencias ganadoras de 8 saltos, y todas dejan la última clavija en el agujero 2. Con el agujero
vacío en una esquina (0, 6 o 9) hay saltos pero ninguna secuencia gana, y con el del centro (4) no hay
ni un salto: ninguna línea termina en el 4. El tablero de 15 agujeros, con cinco filas y 36 saltos,
es otra cosa: con el agujero de arriba vacío, su árbol tiene casi 1,3 millones de estados y 29 760
secuencias ganadoras. La búsqueda es la misma, pero tarda demasiado para el navegador; las pruebas
se quedan en el de 10.

**La primera o `#f`.** Si basta con una partida ganadora, la búsqueda con `or` del ejercicio 5-9-18,
que se detiene en la primera, sirve sin cambios: prueba los saltos válidos de a uno y devuelve la
primera secuencia, o `#f`. Para el tablero de 10 no hace falta: la lista entera se calcula enseguida.

**Otras soluciones.** El estado se puede guardar siempre ordenado, armando el de después del salto con
un `filtrar` sobre los diez agujeros; las secuencias, con `antepuesto-a-cada-una` del ejemplo
5-2-combinaciones, que es el `map` de D con nombre:

::: solucion 5-9-27 estado-ordenado
:::

**Lo que Verificar no ve.** Si `saltos-validos` usa `filtrar` y `soluciones-del-solitario`,
`mapeo-aplanado`: las pruebas comparan valores, y las de D, como conjuntos.

**Referencias.** La lista de éxitos de las reinas, del ejemplo 5-9-ocho-reinas, que aquí genera los
candidatos con una tabla de saltos en lugar de las filas; `antepuesto-a-cada-una`, del ejemplo
5-2-combinaciones; la primera o `#f`, del ejercicio 5-9-18.

## Ejercicio 5-9-28 — Asignar aulas {#ejercicio-5-9-28}

**El espacio de búsqueda, a mano.** Cuatro cursadas y tres aulas dan $3^4 = 81$ maneras de elegir un
aula para cada una. Con los datos del enunciado, cursada por cursada:

| Cursada | Aulas que alcanzan | Libres en su módulo |
|---|---|---|
| `algebra` (35, `mod1`) | `a101` | `a101` |
| `fisica` (20, `mod1`) | `a101`, `a102` | `a102`: `a101` ya es de álgebra en `mod1` |
| `quimica` (12, `mod2`) | `a101`, `a102`, `lab` | las tres |
| `sistemas` (22, `mod2`) | `a101`, `a102` | las dos, menos la de química |

Química tiene tres aulas posibles y sistemas, una o dos según la de química: $1 + 1 + 2 = 4$
distribuciones. Las otras 77 elecciones fallan en alguna cursada.

**A. La prueba.** Las dos condiciones de la cátedra: la capacidad alcanza, y el par `(modulo . aula)`
no está entre los ocupados. Guardar los pares ocupados, en lugar de las cursadas ya asignadas, hace la
pregunta del módulo con un solo `member`.

**B. Asignar de a una cursada, como las reinas.** Las cursadas son las columnas y las aulas, las filas.
En los cuatro pasos:

1. **Un ejemplo:** las distribuciones de las cuatro cursadas, sin nada ocupado.
2. **Su estructura:** la primera cursada, álgebra, y las otras tres.
3. **El resultado del resto:** para cada aula adecuada de álgebra, las distribuciones de las otras tres
   con esa aula ocupada en `mod1`.
4. **Cómo se combina:** el par `(algebra . aula)` adelante de cada una, y `mapeo-aplanado` junta las
   de todas las aulas.

Sin cursadas que asignar hay una distribución, la vacía: `'(())`, como la colocación vacía de las
reinas. La prueba se hace al elegir cada aula, con `filtrar`, y por eso una elección que falla no
se extiende: es la poda.

**C. La mejor.** Los inscriptos son los mismos en todas las distribuciones; los asientos vacíos son
la suma de las capacidades menos los inscriptos, y tener menos es sumar menos capacidad.
`capacidad-de` busca el aula por su nombre. Con los datos del enunciado, química al laboratorio
(15 lugares) y sistemas al aula `a102` (25) dejan 16 asientos vacíos en todo el día, contra 31 o más de
las otras tres.

::: solucion 5-9-28
:::

**Una versión que falla.** Marcar ocupada el aula sola, sin el módulo, impide que dos cursadas de
módulos distintos la compartan: con `(cons (aula-nombre aula) ocupadas)` y `member` del nombre,
química y sistemas ya no pueden usar `a101` ni `a102`, que álgebra y física ocupan en otro módulo:
sistemas no tiene aula, y no queda ninguna distribución en lugar de cuatro. Con tres cursadas de
módulos distintos y tres aulas, quedan 6 distribuciones en lugar de 27.

**Generar todo y filtrar al final.** La alternativa arma las 81 elecciones y después las revisa. Da las
mismas cuatro, en el mismo orden, porque las elecciones salen en el orden en que la búsqueda prueba las
aulas. Con 10 cursadas y 6 aulas serían más de 60 millones de elecciones; la búsqueda que poda descarta
cada rama en la primera cursada que no tiene aula.

::: solucion 5-9-28 generar-y-filtrar
:::

**Ambigüedades.** La guía representa las materias y las aulas con lugares para anotar la asignación
(un cero en el aula de la materia, el nombre de la materia en el módulo del aula), que se completan a
medida que se asigna. Aquí los datos no cambian: la distribución es un valor nuevo, y lo ocupado viaja
como argumento. La guía supone, además, que siempre hay solución; la lista de éxitos no necesita
suponerlo.

**Lo que Verificar no ve.** Las pruebas comparan las distribuciones, no si la búsqueda poda.

**Referencias.** Los registros, de la sección 4.1; `argumento-minimo`, del ejercicio 5-2-08; la búsqueda
que extiende de a una columna, del ejemplo 5-9-ocho-reinas; la mejor de la lista de éxitos, del ejemplo
5-9-mochila.

## Ejercicio 5-9-29 — Minimax {#ejercicio-5-9-29}

**El espacio de búsqueda, a mano.** Desde `(1 . 2)`, le toca a Ana:

| Jugada de Ana | Queda | Le toca a Beto | Valor para Beto | Valor de la jugada para Ana |
|---|---|---|---|---|
| `(jugada 1 1)` | `(0 . 2)` | se lleva las dos y gana | 1 | −1 |
| `(jugada 1 2)` | `(1 . 1)` | saque la que saque, Ana se lleva la otra | −1 | 1 |
| `(jugada 2 2)` | `(1 . 0)` | se lleva la última y gana | 1 | −1 |

El valor de `(1 . 2)` para Ana es el mayor, 1, y la jugada que lo da es dejar los montones iguales. El
árbol de todas las partidas desde `(1 . 2)` tiene 12 estados; desde `(3 . 4)`, 664.

**A. Generar las jugadas.** Para cada montón, `map` sobre `(intervalo 1 n)` da las jugadas de 1 a `n`
fichas, y `mapeo-aplanado` junta las de los dos montones. Un montón vacío aporta la lista vacía, porque
`(intervalo 1 0)` es vacío; un estado terminado no tiene jugadas.

**B. Minimax o negamax.** El minimax clásico mide todo desde un mismo jugador: en su turno elige el
máximo y en el del rival, el mínimo, con dos funciones que se llaman una a la otra (la alternativa
`maximo-y-minimo`). Como en este juego lo que gana uno lo pierde el otro, alcanza con una sola función
que mide desde el jugador al que le toca: el estado que deja una jugada se mide para el otro, y para el
que juega vale lo opuesto. Esa forma se llama **negamax**, y es la que pide el enunciado. En los cuatro
pasos:

1. **Un ejemplo:** el valor de `(1 . 2)`.
2. **Su estructura:** sus tres jugadas, y los estados que dejan.
3. **El resultado de los más chicos:** los valores de `(0 . 2)`, `(1 . 1)` y `(1 . 0)`, para Beto: 1,
   −1 y 1.
4. **Cómo se combina:** los opuestos, −1, 1 y −1, y el mayor, con `(apply max …)`.

El caso base es el estado terminado, que vale −1: si no quedan fichas, el que tiene que jugar perdió.
La recursión termina porque cada jugada saca al menos una ficha.

**C. La estrategia.** Es `argumento-maximo` sobre las jugadas, con el valor de cada una: la búsqueda
devuelve la mejor según un criterio, como la mejor caja de bombones. La estrategia recibe un estado y
devuelve una jugada, como las del ejemplo 5-1-estrategias-de-nim, y por eso juega contra ellas en la
misma partida.

::: solucion 5-9-29
:::

**Lo que dice la tabla de valores.** Para todos los estados de hasta 3 y 4 fichas, el valor es −1
exactamente cuando los montones son iguales. Es la regla del Nim de dos montones: el que juega con
montones distintos los iguala, y el otro tiene que desigualarlos. La búsqueda la descubre sin
saberla; la regla, una vez conocida, da la jugada sin buscar.

**Cuánto se prueba.** El árbol de partidas crece muy rápido: 33 estados desde `(2 . 2)`, 245 desde
`(3 . 3)`, 1921 desde `(4 . 4)` y 15525 desde `(5 . 5)`. Dos ideas lo achican, y las dos quedan para
después:

- **La poda alfa-beta** deja de mirar las jugadas de un estado en cuanto se sabe que el rival no lo va
  a permitir. En un juego de ganar o perder, el caso más simple es dejar de buscar en cuanto aparece
  una jugada que gana: es la alternativa `cortando-al-ganar`, con `alguno?`.
- **Recordar los valores ya calculados**: el mismo estado aparece muchas veces en el árbol (`(1 . 1)`
  se alcanza desde casi todos), y una tabla de los valores ya calculados evitaría recalcularlos. Sin
  `set!`, la tabla tiene que viajar como argumento y como resultado.

**Una versión que falla.** En `cortando-al-ganar`, la estrategia recorre las jugadas buscando una que
gane; si se escribe que «sin jugadas ganadoras, la última que se miró», el estado `(2 . 2)` da
`(jugada 2 2)` en lugar de `(jugada 1 1)`, la primera, que es la que elige `argumento-maximo` cuando
todas valen lo mismo.

**Lo que Verificar no ve.** Las pruebas comparan valores y jugadas: no ven si la búsqueda es negamax,
minimax con dos funciones, o corta en la primera jugada ganadora.

**Otras soluciones.** El minimax con dos funciones, una que maximiza y otra que minimiza, que se
llaman una a la otra:

::: solucion 5-9-29 maximo-y-minimo
:::

Cortando en la primera jugada ganadora:

::: solucion 5-9-29 cortando-al-ganar
:::

**Referencias.** El juego y sus estrategias, del ejemplo 5-1-estrategias-de-nim y de la sección 4.1;
`argumento-maximo`, del ejemplo 5-9-mochila; `alguno?`, de la sección 5.4. Los cursos COMP 210 de Rice
y CS017 de Brown lo plantean con el tatetí, cuyo árbol tiene unos 550 000 estados: demasiados para
estas pruebas, pero la misma función `valor` sirve con otras `jugadas-posibles` y otro
`estado-siguiente`.

## Ejercicio 5-9-30 — Gramáticas reconocedoras {#ejercicio-5-9-30}

**Ejemplos primero.** Con la entrada `(a a b)` y los reconocedores más chicos:

| Reconocedor | Qué reconoce al principio | Restos |
|---|---|---|
| `palabra-vacia` | nada | `((a a b))` |
| `(terminal 'a)` | `(a)` | `((a b))` |
| `(terminal 'b)` | nada: la entrada empieza con `a` | `()` |
| `(secuencia (terminal 'a) (terminal 'a))` | `(a a)` | `((b))` |
| `(alternativa (terminal 'a) (terminal 'b))` | `(a)`, por la primera | `((a b))` |
| `(clausura (terminal 'a))` | `()`, `(a)` o `(a a)` | `((a a b) (a b) (b))` |
| `(clausura-positiva (terminal 'a))` | `(a)` o `(a a)` | `((a b) (b))` |

La entrada `(a a b)` es del lenguaje de un reconocedor si alguno de sus restos es `()`: ninguno de la
tabla la reconoce entera.

**Por qué una lista de restos.** MacLennan escribe un lenguaje como un predicado sobre secuencias
enteras: `(S r)` dice si `r` es del lenguaje. Con esa representación, la concatenación de `S` y `T`
tiene que **probar todos los cortes** de `r`: los `k` primeros para `S` y el resto para `T`, con
`k` de 0 al largo de `r` (ML-7.6). Es generar y probar, sobre los cortes:

```scheme sin-ejecutar
; Un lenguaje como predicado: (S r) dice si r entera es del lenguaje.
(define (terminal-p s)
  (lambda (r) (equal? r (list s))))

(define (concatenacion-p S T)
  (lambda (r)
    (alguno? (lambda (k) (and (S (primeros k r)) (T (list-tail r k))))
             (intervalo 0 (length r)))))
```

Con `n` elementos hay `n + 1` cortes, y cada uno arma con `primeros` una lista nueva. Un reconocedor
que devuelve los restos ahorra la prueba: `r1` dice él mismo dónde terminó, y esos son los únicos
cortes en que vale la pena probar `r2`. Es la poda de la sección, como en las reinas, que extienden
solo las colocaciones seguras.

**A. Los combinadores, desde los tipos.** Todos devuelven un reconocedor, una función de la
entrada, así que todos empiezan con `(lambda (entrada) …)`, salvo `palabra-vacia`, que ya es un
reconocedor y se define como función.

- `palabra-vacia`: no consume nada, así que el único resto es la entrada: `(list entrada)`. Nunca
  falla.
- `terminal`: si la entrada empieza con `s`, un resto, el `cdr`; si no, o si la entrada es vacía,
  ninguno. Compara con `equal?`, que sirve para símbolos, números y caracteres.
- `secuencia`: cada resto de `r1` es un lugar donde puede empezar `r2`. Aplicar `r2` a cada uno da
  una lista de restos por cada resto de `r1`, y `mapeo-aplanado` las junta en una sola:
  `(mapeo-aplanado r2 (r1 entrada))`. Si `r1` no reconoce nada, la lista es vacía y `r2` no se
  aplica nunca.
- `alternativa`: los restos de las dos, uno después del otro, con `append`.
- `reconocida?`: la entrada entera se reconoce cuando uno de los restos es `()`; `member` lo busca
  con `equal?`, y el `if` lo convierte en un booleano.

**La clausura, por una ecuación.** Cero o más veces lo de `r` es: cero veces (la palabra vacía), o
una vez `r` y después otra vez cero o más. En combinadores:

$$
r^* = \varepsilon \mid r\, r^*
$$

Escrita tal cual, la definición se acepta, pero `(clausura r)` no termina:

```scheme sin-ejecutar
(define (clausura r)
  (alternativa palabra-vacia (secuencia r (clausura r))))
```

Para armar `(clausura r)` hay que evaluar los argumentos de `alternativa`, entre ellos
`(clausura r)`, que vuelve a pedir `(clausura r)`, y así sin fin, antes de mirar ninguna entrada. Es
lo mismo que pasaba con `mapeo` en el ejemplo 5-8-map-como-ecuacion, y se arregla igual: una
`lambda` que espera la entrada demora `(clausura r)` hasta que haga falta. Como cada vuelta empieza
después de que `r` consumió algo, la entrada se acorta y la recursión termina. `clausura-positiva`
es `r` seguido de `clausura`, y no se llama a sí misma.

**Por qué `r` no puede reconocer la vacía.** Si `r` deja la entrada como está, la clausura vuelve a
empezar con la misma entrada, y no termina: `((clausura palabra-vacia) '(a))` es $\bot$. Es la nota
de MacLennan sobre el conjunto que contiene a la secuencia nula. Las gramáticas de estos ejercicios
nunca la necesitan adentro de una clausura.

::: solucion 5-9-30
:::

**B. La gramática.** Cada regla se traduce a un combinador: «uno o más» es `clausura-positiva`, «o»
es `alternativa`, «seguido de» es `secuencia`, «cero o más» es `clausura`. Lo único delicado es el
orden de las definiciones. Si `factor` nombra a `expresion` directamente,

```scheme sin-ejecutar
(define factor
  (alternativa numeral
               (secuencia (terminal #\() (secuencia expresion (terminal #\))))))
```

`define` evalúa la expresión en el momento, y `expresion` todavía no tiene valor: es un error de
variable no definida. Tampoco sirve definir `expresion` primero, porque necesita a `termino`, que
necesita a `factor`: la gramática es recursiva, y alguna de las tres tiene que nombrar a otra que
todavía no existe. La `lambda` `(lambda (entrada) (expresion entrada))` es el mismo reconocedor que
`expresion`, pero busca el nombre recién cuando recibe una entrada, y para entonces las tres ya
están definidas.

**Una traza.** Los restos de `expresion` con la entrada `1+2`, paso por paso (los caracteres, como
cadenas):

| Reconocedor | Entrada | Restos |
|---|---|---|
| `numeral` | `"1+2"` | `("+2")` |
| `factor` | `"1+2"` | `("+2")`: el paréntesis no está |
| `termino` | `"1+2"` | `("+2")`: no sigue un `*` |
| `(secuencia (terminal #\+) termino)` | `"+2"` | `("")` |
| `(clausura (secuencia (terminal #\+) termino))` | `"+2"` | `("+2" "")`: cero o una vez |
| `expresion` | `"1+2"` | `("+2" "")` |

El resto `""` dice que `1+2` es una expresión; el resto `"+2"`, que también lo es su prefijo `1`.

**Ambigüedades del enunciado.** La gramática no admite espacios, ni signos, ni otras operaciones:
`1 +2` no se reconoce. Agregar el `-` es cambiar `(terminal #\+)` por `(uno-de (list #\+ #\-))`. El
orden de los restos depende de cómo se escriba la clausura, y por eso las pruebas los ordenan por
largo antes de comparar.

**Lo que Verificar no ve.** Las pruebas comparan restos: no ven si `secuencia` usa `mapeo-aplanado`,
ni si la clausura está escrita con `alternativa` y `palabra-vacia`.

**Otras soluciones.** La clausura sin `alternativa`: la entrada misma, que es la vez cero, y lo que
deja la clausura después de cada resto de `r`:

::: solucion 5-9-30 clausura-directa
:::

Las dos clausuras como las escribe MacLennan, una con la otra: la de cero o más es la vacía o la de
una o más, y la de una o más es `r` seguido de la de cero o más. Basta una `lambda`, en
`clausura-positiva`, para que el círculo termine:

::: solucion 5-9-30 como-maclennan
:::

Con `define` de funciones, cada nombre se busca recién al aplicarlo, y el orden de las definiciones
deja de importar; a cambio, cada aplicación vuelve a armar los combinadores:

::: solucion 5-9-30 gramatica-con-funciones
:::

**Referencias.** La lista de éxitos y la poda, en los ejemplos 5-9-ocho-reinas y 5-9-mochila;
`mapeo-aplanado`, de la sección 5.2; la `lambda` que demora, del ejemplo 5-8-map-como-ecuacion. Las
expresiones como árboles, en la sección 4.6: un reconocedor dice si la entrada es una expresión,
pero no arma el árbol; armarlo y calcular su valor es el proyecto del capítulo 10. Los ejercicios
5-9-15 a 5-9-17 usan estos combinadores para otros lenguajes; el 5-9-31 trata la recursión por
izquierda, el 5-9-32 cuenta su costo y el 5-9-33 los hace informar por qué fallan.

## Ejercicio 5-9-31 — Recursión por izquierda y por derecha {#ejercicio-5-9-31}

**Ejemplos primero.** Las secuencias del lenguaje $S = S\,T \mid B$, según cuántas veces se usa la
primera regla antes de terminar con la segunda:

| Veces | Desarrollo | Secuencia |
|---|---|---|
| 0 | $S \to B$ | $B$ |
| 1 | $S \to S\,T \to B\,T$ | $B\,T$ |
| 2 | $S \to S\,T \to S\,T\,T \to B\,T\,T$ | $B\,T\,T$ |

Siempre una base y después sufijos: $B\,T^*$. Del mismo modo, $S = P\,S \mid B$ da $B$, $P\,B$,
$P\,P\,B$…: prefijos y una base al final, $P^*\,B$.

**A y B. Sin recursión.** Con la tabla, las dos funciones son una `secuencia` con una `clausura`:
la de sufijos después de la base, o la de prefijos antes. La recursión queda adentro de `clausura`,
que siempre consume algo antes de llamarse otra vez.

**C.** La resta es un numeral con sufijos «`-` numeral»; la potencia, prefijos «numeral `^`» con un
numeral al final.

**Las dos formas son el mismo lenguaje (ML-7.14).** MacLennan pide mostrar que la definición
iterativa del factor, $P\,(M\,P)^*$, es la misma que la recursiva por izquierda $F = F\,M\,P \mid P$.
Con $T = M\,P$ y $B = P$, es mostrar que $B\,T^*$ es lo que define $S = S\,T \mid B$:

- **$B\,T^*$ cumple la ecuación.** Como $T^* = \varepsilon \mid T^*\,T$, se tiene
  $B\,T^*\,T \mid B = B\,(T^*\,T \mid \varepsilon) = B\,T^*$.
- **Toda secuencia que da la regla está en $B\,T^*$**, por inducción en la cantidad $k$ de veces que
  se usa la primera regla: con $k = 0$ es una $b$ de $B$; con $k + 1$ es $s\,t$, con $s$ obtenida
  en $k$ pasos, que por hipótesis es $b\,t_1 \dots t_k$, y $t$ de $T$: queda
  $b\,t_1 \dots t_k\,t$.
- **Y al revés:** $b\,t_1 \dots t_k$ se obtiene usando $k$ veces la primera regla, como en la tabla.

**D. Por qué no termina la recursión por izquierda.** Las reglas escritas tal cual son funciones
recursivas, y su terminación depende de **qué se hace antes de la llamada**.

- `potencia-directa` consume un numeral y un `^` antes de llamarse: cada llamada recibe una entrada
  más corta, y la recursión termina.
- `resta-directa`, para calcular la `secuencia` de la primera regla, lo primero que hace es aplicarse
  a sí misma **con la misma entrada**: no consumió nada, y la llamada siguiente hace lo mismo. Ni
  siquiera la entrada vacía termina.
- Poner la base primero no cambia nada: `alternativa` no se queda con la primera que reconoce, sino
  que calcula los restos de las dos, porque la búsqueda devuelve **todos** los éxitos.

En la versión de MacLennan, que prueba todos los cortes empezando por el corte vacío, también la
recursión por derecha se cuelga, porque intenta reconocer $S$ en la entrada entera después de un
prefijo vacío. Aquí `secuencia` solo prueba los restos que `prefijo` dejó, y si `prefijo` no
reconoce la secuencia vacía, ninguno es la entrada entera. Por la misma razón, la clausura de
`palabra-vacia` no termina: es la última fila de la tabla, y la condición de la clausura en el
ejercicio 5-9-30.

::: solucion 5-9-31
:::

**Lo que la recursión sí dice: la asociación.** Las dos reglas reconocen las mismas secuencias que
su versión con `clausura`, pero describen otra **estructura**. La recursión por izquierda agrupa
desde la izquierda: `12-3-4` es `(12-3)-4`, que vale 5, y no `12-(3-4)`, que vale 13. La recursión
por derecha agrupa desde la derecha: `2^3^2` es `2^(3^2)`, que vale 512, y no `(2^3)^2`, que vale 64.
Un reconocedor solo dice sí o no, y la diferencia no se ve; aparece cuando, además de reconocer, se
arma el árbol o se calcula el valor, que es el proyecto del capítulo 10. Una manera de
respetar la asociación con la versión de `clausura` es juntar los operandos en una lista y
plegarla desde la izquierda, como `plegar-izquierda` de la sección 5.6.

**Ambigüedades del enunciado.** El enunciado no fija el orden de los restos: las pruebas los ordenan
por largo. Si `sufijo` o `prefijo` reconocieran la secuencia vacía, la `clausura` no terminaría.

**Lo que Verificar no ve.** Las pruebas no ven si las funciones se llaman a sí mismas: una versión
recursiva por derecha también pasa, como la alternativa de abajo. Una recursiva por izquierda no
pasa: no termina.

**Otras soluciones.** La recursión por derecha escrita tal cual termina, porque `prefijo` consume
algo antes de la llamada, y solo necesita la `lambda` que demora la llamada hasta que hay una
entrada. La recursión por izquierda se transforma en una por derecha con un nombre nuevo: $S = B\,S'$
y $S' = T\,S' \mid \varepsilon$, la transformación que se usa para quitar la recursión por izquierda
de una gramática. $S'$ resulta ser la clausura de $T$, escrita de nuevo:

::: solucion 5-9-31 recursiones-que-terminan
:::

**Referencias.** Los combinadores, del ejercicio 5-9-30, y su `clausura`, con la misma `lambda` que
demora; `separados`, del ejercicio 5-9-15, que también es $E\,(D\,E)^*$; la recursión que no termina porque
su argumento no avanza, del ejercicio 3-6-40. El ejercicio 5-9-32 cuenta cuánto trabajo hacen
estos reconocedores.

## Ejercicio 5-9-32 — El costo de reconocer {#ejercicio-5-9-32}

**Ejemplos primero.** Con `a` = `(terminal-contado 'a)` y la entrada `(a a)`:

| Reconocedor | Qué mira | Pasos | Restos |
|---|---|---|---|
| `a` | la primera `a` | 1 | `((a))` |
| `(secuencia-contada a a)` | la primera, y la segunda en el resto | 2 | `(())` |
| `(alternativa-contada a palabra-vacia-contada)` | la primera; la vacía no mira | 1 | `((a) (a a))` |
| `(clausura-contada a)` | la primera, la segunda y la entrada vacía | 3 | `((a a) (a) ())` |

En la clausura, el tercer paso es el que encuentra la entrada vacía y no reconoce: también cuenta,
porque también se miró.

**A. Las ecuaciones de los pasos.** El gemelo tiene los mismos casos que el original, y la cuenta
sale de la de sus partes:

- `secuencia-contada`: `r1` una vez, y `r2` una vez por cada resto de `r1`. Los pasos son los de
  `r1` más la suma de los de `r2` en cada resto; los restos, los de `r2` juntos, como hacía
  `mapeo-aplanado`. Si `r1` no reconoce nada, `r2` no se aplica.
- `alternativa-contada`: las dos se aplican siempre, así que los pasos se suman.

**B. Las clausuras** son las mismas ecuaciones que en el ejercicio 5-9-30, con los gemelos en lugar
de los originales, y la misma `lambda` que demora.

**C.** `map` sobre los largos, con una entrada armada de `k` copias de `s`.

::: solucion 5-9-32
:::

**D. Las cuentas.** Los pasos para `n` de 0 a 6, calculados con `pasos-segun-largo`:

| Reconocedor | n = 0 | 1 | 2 | 3 | 4 | 5 | 6 | Fórmula |
|---|---|---|---|---|---|---|---|---|
| `(secuencia-contada a b)` | 1 | 2 | 2 | 2 | 2 | 2 | 2 | a lo sumo 2 |
| `(clausura-contada a)` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | $n + 1$ |
| `(clausura-positiva-contada a)` | 1 | 2 | 3 | 4 | 5 | 6 | 7 | $n + 1$ |
| dos clausuras en secuencia | 2 | 5 | 9 | 14 | 20 | 27 | 35 | $(n + 1)(n + 4)/2$ |
| tres clausuras en secuencia | 3 | 9 | 19 | 34 | 55 | 83 | 119 | cúbica |
| clausura positiva de una clausura positiva | 1 | 3 | 7 | 15 | 31 | 63 | 127 | $2^{n+1} - 1$ |

- **Una concatenación (ML-7.16).** El costo de `(secuencia r1 r2)` es el de `r1` más el de `r2` en
  **cada** resto de `r1`. Dos terminales cuestan lo mismo con cualquier entrada. Pero la clausura de
  `a` deja `n + 1` restos, de largos 0 a `n`, y la segunda clausura recorre cada uno entero:
  $(n+1) + (1 + 2 + \dots + (n+1)) = (n+1)(n+4)/2$ pasos, una cuenta cuadrática. Con tres, cada
  resto de la primera paga una secuencia cuadrática, y la suma es cúbica. Es el mismo crecimiento
  que MacLennan encuentra con su versión, que prueba los $n + 1$ cortes de la entrada y arma cada uno
  con un recorrido de largo $n$: $O(n^2)$ para dos conjuntos, $O(n^3)$ para tres.
- **Una clausura positiva (ML-7.17).** Con un terminal, la clausura avanza de a una letra y da
  $n + 1$ pasos: lineal. El peor caso aparece cuando `r` mismo tiene varios éxitos: la clausura
  positiva de `(clausura-positiva-contada a)` prueba **todas** las maneras de partir las `n` letras
  en grupos no vacíos, que son $2^{n-1}$, y cada una deja su resto: $2^{n+1} - 1$ pasos. Con 20
  letras, más de dos millones. La clausura de «una `a` o dos» crece como los números de Fibonacci:
  también exponencial.

**Por qué tanto.** La lista de éxitos guarda **todas** las maneras de reconocer, aunque muchas
lleguen al mismo resto: con `(clausura-positiva (clausura-positiva a))` y tres letras, el resto vacío
aparece cuatro veces, una por cada manera de agrupar. Hay dos remedios, y ninguno es de esta sección:
quitar los restos repetidos antes de seguir (`sin-repetidos`, del capítulo 3), que es la idea de
recordar lo ya calculado de la programación dinámica; o pedir solo el primer éxito, como hace el corte
del ejercicio 5-9-33 o, sin perder ninguna solución, la búsqueda perezosa del capítulo 6. La otra
lección es de gramáticas: `(clausura-positiva (clausura-positiva a))` reconoce lo mismo que
`(clausura-positiva a)`, y conviene escribir la gramática que no es ambigua.

**Ambigüedades del enunciado.** Qué es un paso es una decisión: aquí, mirar el principio de una
entrada, también cuando está vacía. Contar las aplicaciones de cualquier reconocedor, o los `cons`,
cambia las constantes pero no el orden de crecimiento.

**Lo que Verificar no ve.** Las pruebas comparan pasos y restos: no ven si los gemelos tienen los
mismos casos que los originales.

**Otras soluciones.** `secuencia-contada` con un `let` con nombre que recorre los restos de `r1`
sumando los pasos y juntando los restos, la clausura sin `alternativa`, como la alternativa
`clausura-directa` de 5-9-30, y `pasos-segun-largo` sin un auxiliar `copias`:

::: solucion 5-9-32 con-let-con-nombre
:::

**Referencias.** Los combinadores, del ejercicio 5-9-30; contar pasos con una función gemela, de la
sección 3.10 (el ejercicio 3-10-08); los órdenes de crecimiento, en la notación del curso. La
mejor caja de bombones del ejemplo 5-9-mochila también es una búsqueda que prueba todas las
maneras, y el ejercicio 5-9-07 cuenta sus llamadas.

## Ejercicio 5-9-33 — Reconocedores que informan {#ejercicio-5-9-33}

**Ejemplos primero.** Lo que tiene que decir `diagnostico` con `suma`, contando las posiciones
desde 1:

| Entrada | Informe | Por qué |
|---|---|---|
| `(2 + 3 + 4)` | `aceptada` | enteros separados por `+` |
| `(2 + + 3)` | `(esperaba entero en 3)` | después del `+` de la posición 2 tenía que venir un entero |
| `(+ 2)` | `(esperaba entero en 1)` | una suma empieza con un entero |
| `(2 3)` | `(esperaba fin en 2)` | `(2)` es una suma, y el 3 sobra |
| `(2 + 3 +)` | `(esperaba entero en 5)` | la entrada se terminó donde tenía que venir un entero |

**A. Cortar la vuelta atrás.** `cortado` se queda con el primer resto: `(list (car restos))`, o la
lista vacía si no hay ninguno. Cortar **pierde soluciones**, y cuáles se pierden depende del orden de
la lista de éxitos. La clausura del ejercicio 5-9-30 da primero la entrada entera, la de cero
repeticiones, así que `(cortado (clausura (terminal 'a)))` no consume nunca nada, y ya no reconoce
`(a a)`. Al revés, una clausura «voraz», que diera primero el resto más corto, tampoco salva todo:
`a*` seguido de `a`, con el corte en la clausura, no reconoce `(a a)`, porque la clausura se come
las dos `a` y no hay vuelta atrás para devolver una. Es el mismo costo que tiene el corte de Prolog,
que vuelve en la Parte IV.

**La representación.** Un informante no puede devolver una lista de restos con un error adentro: la
`secuencia` del ejercicio 5-9-30 aplicaría el reconocedor siguiente al error como si fuera un resto.
Por eso los dos resultados tienen una etiqueta, y los dos llevan el resto: el éxito, el que sigue; el
error, el que quedaba donde falló. El error guarda el resto y no la posición porque un informante solo
ve su entrada, no la original: la posición la calcula `diagnostico`, que tiene las dos, por la
diferencia de largos, como `consumido` en el ejercicio 5-9-17. Los nombres de las etiquetas evitan
palabras con tilde, que no se escriben en un símbolo: `reconocido`, no «éxito».

**B y C.** `informante` es `cortado` con el error en lugar de la lista vacía. `seguido-de` mira la
etiqueta del primero: si es un error, es el de la secuencia, sin probar nada más; si no, el segundo
sigue desde su resto, y lo que diga el segundo es el resultado.

**D. Cuándo se puede volver atrás.** La repetición necesita saber cuándo terminar, y la única señal
es que el informante falle. Pero hay dos fallas distintas: en `(2 + 3)`, después del 3 el informante
«`+` entero» falla porque no hay `+`, sin consumir nada, y la suma terminó bien; en `(2 + x)`, falla
porque después del `+` no hay entero: ya consumió el `+`, y eso es un error. La regla es la del
**diodo** de MacLennan: mientras no se consumió nada se puede probar otra cosa; después, no. Como un
resto es siempre una cola de la entrada, obtenida con `cdr`, «no consumió nada» es que el resto del
error sea **la misma** lista que la entrada, y `eq?` lo pregunta sin recorrerla.

Una versión que falla: la repetición que termina con éxito ante cualquier falla.

```scheme sin-ejecutar
(define (clausura-informante i)
  (lambda (entrada)
    (let ((resultado (i entrada)))
      (if (eq? (car resultado) 'reconocido)
          ((clausura-informante i) (cadr resultado))
          (list 'reconocido entrada)))))
```

Con ella, `(diagnostico suma '(2 + x))` es `(esperaba fin en 2)`: la suma `(2)` se acepta, y el error
apunta al `+`, que está bien, en lugar de la `x` de la posición 3. Es lo que pasa cuando se vuelve
atrás después de un error: el informe se pierde.

**E y F.** La posición del resto es 1 más la cantidad de elementos consumidos. `suma` es un entero
seguido de la clausura de «`+` seguido de entero», como `separados` en el ejercicio 5-9-15, con
informantes.

::: solucion 5-9-33
:::

**Ambigüedades del enunciado.** `integer?` también es verdadero para `2.0`, que R5RS cuenta como un
entero inexacto; las pruebas solo usan enteros exactos. Cuando sobra algo, el informe dice
`esperaba fin`, aunque lo que se esperaba también podía ser un `+`: cuál de las dos cosas nombrar es
una decisión.

**Lo que Verificar no ve.** Las pruebas comparan resultados: no ven si `informante` usa `cortado`,
ni si `clausura-informante` pregunta con `eq?` o con los largos.

**Otras soluciones.** `informante` con `cortado`, la repetición con `seguido-de` (cero o más es «`i`
y otra vez cero o más», y si eso falla sin consumir, la entrada misma) y la pregunta «¿consumió?»
por los largos, sin `eq?`:

::: solucion 5-9-33 con-cortado
:::

**Referencias.** Los combinadores, del ejercicio 5-9-30; `elemento-que`, del 5-9-16; lo consumido
por la diferencia de largos, del 5-9-17; `separados`, del 5-9-15. Quedarse con el primer éxito sin
calcular los otros es la búsqueda perezosa del capítulo 6; la vuelta atrás con `amb` y
continuaciones, en la Parte IV. Un informante que además devuelva el árbol de lo que reconoció es el
comienzo de un analizador, el primer paso del proyecto del capítulo 10.

## Ejercicio 5-9-34 — Conjetura de Von Koch {#ejercicio-5-9-34}

**Ejemplos primero.** El camino `a – b – c – d` tiene 4 nodos y 3 aristas; las diferencias tienen que
ser 1, 2 y 3. Hay 4! = 24 maneras de repartir los números del 1 al 4:

| Numeración de `a b c d` | Diferencias en `ab`, `bc`, `cd` | ¿Elegante? |
|---|---|---|
| 1 2 3 4 | 1, 1, 1 | no |
| 1 3 2 4 | 2, 1, 2 | no |
| 1 4 2 3 | 3, 2, 1 | sí |
| 2 3 1 4 | 1, 2, 3 | sí |
| 3 2 4 1 | 1, 2, 3 | sí |
| 4 1 3 2 | 3, 2, 1 | sí |

Las cuatro elegantes son las de la tabla: 1 4 2 3, su espejo 4 1 3 2 (cada número `k` cambiado por
5 − `k`, que no cambia las diferencias) y las dos que salen de leer el camino al revés. La estrella
de cuatro nodos tiene 12: con el centro numerado 1 o 4, las tres hojas reciben los otros tres números
en cualquier orden (3! = 6 cada vez), y cualquier otro número en el centro repite una diferencia.

**A. Los nodos y las aristas.** Con `mapeo-aplanado` sobre los hijos, el árbol n-ario se recorre sin
la pareja de funciones árbol–bosque de la sección 4.4 (como en la sección 5.2):

- `nodos-nario` es el valor de la raíz delante de los nodos de cada hijo, pegados;
- `aristas-nario` son las aristas de la raíz con cada hijo, que salen con un `map`, y después las de
  cada subárbol, pegadas con `mapeo-aplanado`.

Para la hoja `(a)` no hay hijos, y las dos funciones dan `(a)` y la lista vacía sin preguntar nada:
`map` y `mapeo-aplanado` sobre la lista vacía son el caso base.

**B. La prueba.** Las diferencias son un `map` sobre las aristas, con `assq` para buscar el número de
cada extremo, y `todos-distintos?` responde. Con n − 1 aristas y números del 1 al n, cada diferencia
está entre 1 y n − 1, así que «todas distintas» es lo mismo que «son exactamente 1, …, n − 1».

**C. Generar y probar.** El generador da una numeración por cada permutación de `(1 … n)`:
`(map cons ns p)` empareja cada nodo con el número del mismo lugar. Para el camino de cuatro nodos
son las 24 de arriba, y `filtrar` deja las cuatro elegantes.

::: solucion 5-9-34
:::

Un grafo con un ciclo tiene tantas aristas como nodos, o más; con n aristas y solo n − 1 diferencias
posibles, alguna se repite, y la lista de éxitos queda vacía. Es lo que muestran el triángulo y el
cuadrado de las pruebas: la conjetura habla de árboles por algo.

**D. Una sola.** La primera de la lista de éxitos, o `#f` si está vacía. Para un árbol, según la
conjetura, nunca está vacía; el `#f` está para no aplicar `car` a la lista vacía.

**Cuántos candidatos.** Con n nodos hay n! numeraciones: 720 con 6, 5040 con 7, y con los 14 nodos
del árbol grande de L-99, 87 178 291 200. Un árbol de 7 nodos se resuelve igual, pero ya son 5040
candidatos, demasiados para las pruebas del navegador:

```scheme sin-ejecutar
(length (numeraciones-elegantes
         (nodos-nario '(a (b (e) (f)) (c (g)) (d)))
         (aristas-nario '(a (b (e) (f)) (c (g)) (d)))))   ; ⇒ 52
```

Para 14 nodos, generar todas las numeraciones es imposible; hace falta podar mucho y elegir bien el
orden.

**Lo que Verificar no ve.** Que A no use recursión mutua, y que C genere con `permutaciones`: las
pruebas comparan valores, y la alternativa genera de otra manera.

**Otras soluciones.** Podar: numerar los nodos de a uno, en el orden de `ns`, y probar en cada paso
la numeración a medias (solo las aristas con los dos extremos numerados). Una rama que ya repite una
diferencia se abandona sin numerar el resto. Las numeraciones salen en el mismo orden, porque los
números se prueban de menor a mayor:

::: solucion 5-9-34 podando
:::

Contando las pruebas de numeraciones a medias, la poda ayuda menos de lo que parece: para el árbol
de 6 nodos de las pruebas revisa 1156 numeraciones a medias, contra 720 completas en la solución.
Una diferencia repetida suele aparecer recién cuando hay varios nodos numerados, y cada prueba a
medias es más barata que una completa. Podar paga cuando la prueba descarta temprano, como en las
reinas, donde una reina mal puesta se descubre apenas se coloca.

**Referencias.** La barrera de los árboles n-arios es la de la sección 4.4, y el recorrido con
`mapeo-aplanado` sobre los hijos, el de la sección 5.2. `permutaciones` es la del ★ 5-9-01, y las
numeraciones, tablas de la sección 3.9. Una numeración así se llama *graceful labeling* (numeración
elegante); que exista para todo árbol sigue abierto.

## Ejercicio 5-9-35 — Acertijo aritmético {#ejercicio-5-9-35}

**Ejemplos primero.** Con `(1 2 3)`, el signo igual va después del 1 o después del 2:

| Corte | Lado izquierdo | Lado derecho | Ecuaciones ciertas |
|---|---|---|---|
| `(1)` y `(2 3)` | `1` | `(+ 2 3)` 5, `(- 2 3)` −1, `(* 2 3)` 6, `(/ 2 3)` 2/3 | ninguna |
| `(1 2)` y `(3)` | `(+ 1 2)` 3, `(- 1 2)` −1, `(* 1 2)` 2, `(/ 1 2)` 1/2 | `3` | `(= (+ 1 2) 3)` |

Ocho candidatas y una cierta. Con más números, cada lado puede tener paréntesis: `(2 3 5)` da
`(+ (+ 2 3) 5)` y `(+ 2 (+ 3 5))`, que valen lo mismo pero son expresiones distintas, y
`(- (- 2 3) 5)` y `(- 2 (- 3 5))`, que no.

**A. Los cortes.** Para `(2 3 5 7)` son tres: `(2 | 3 5 7)`, `(2 3 | 5 7)` y `(2 3 5 | 7)`. El
primero deja un solo número a la izquierda; los otros dos son los cortes de `(3 5 7)`, `(3 | 5 7)` y
`(3 5 | 7)`, con el 2 agregado a la izquierda. Es la recursión de la solución, con un `map` que
agrega el primero a la parte izquierda de cada corte del resto. Una lista de un número no tiene
cortes.

**B. Las expresiones.** Una expresión con dos o más números tiene un operador en la raíz, y ese
operador corta la lista en dos: sus operandos son una expresión de la izquierda y una de la derecha.
Son cuatro generadores anidados, como la comprensión de listas «para cada corte, cada `e1` de la
izquierda, cada `e2` de la derecha y cada operador»; los tres de afuera con `mapeo-aplanado` y el de
adentro con `map`. Es la misma forma que los árboles balanceados de la sección 5.4, que parten la
cantidad de nodos en dos de todas las maneras. Con un solo número, la única expresión es el número.

**Cuántas son.** Con n números hay $C_{n-1} \cdot 4^{n-1}$ expresiones: los $C_{n-1}$ árboles
binarios con n hojas (los números de Catalan 1, 1, 2, 5, 14…) y un operador en cada uno de sus n − 1
nodos internos. Son 1, 4, 32, 320 y 3584 para 1 a 5 números. Con `(2 3 5 7 11)`, sumando por corte las
expresiones de la izquierda por las de la derecha, hay
$1 \cdot 320 + 4 \cdot 32 + 32 \cdot 4 + 320 \cdot 1 = 896$ ecuaciones candidatas, de las que 12 son
ciertas. Con seis números ya son 10 752:
por eso las pruebas llegan a cinco.

**C. Generar y probar.** El generador da cada ecuación `(= e1 e2)` de cada corte; la prueba evalúa
los dos lados y los compara.

**Una versión que falla.** Con el `valor` de la sección 4.6 en lugar de `valor-o-falso`,
`(ecuaciones '(3 3 0))` no devuelve nada: al probar `(= 3 (/ 3 0))` Scheme da un error y la búsqueda
entera se corta. Una sola candidata mala no puede arruinar la lista de éxitos: por eso la prueba
pregunta primero si los dos valores existen, `(and x y (= x y))`.

::: solucion 5-9-35
:::

Las doce ecuaciones de `(2 3 5 7 11)` son las que anuncia L-99: entre ellas
`(= (+ (+ (- 2 3) 5) 7) 11)`, es decir 2 − 3 + 5 + 7 = 11, y `(= 2 (/ (+ (* 3 5) 7) 11))`, es decir
2 = (3 · 5 + 7) / 11. Para escribirlas en infija hace falta otra función, que recorre el árbol como
las de la sección 4.6.

**Ambigüedades del enunciado.** Dos ecuaciones con los mismos operadores y distintos paréntesis,
como `(+ (+ 2 3) 5)` y `(+ 2 (+ 3 5))`, cuentan como distintas: son árboles distintos, aunque se
escriban igual en infija sin paréntesis. El enunciado tampoco permite el menos delante de un número
(`−2`), ni pegar dígitos (`23`): solo operadores binarios entre números.

**Lo que Verificar no ve.** En qué orden salen las ecuaciones: las pruebas comparan como conjuntos.

**Otras soluciones.** Calcular cada valor una sola vez. En la solución, cada ecuación evalúa sus dos
lados desde las hojas, y la misma subexpresión se evalúa muchas veces. Si cada expresión viaja con su
valor, en el par `(expresion . valor)`, el valor de una operación sale de los de sus operandos, y una
división por un operando que vale 0 ni se construye: la prueba se adelanta a la generación.

::: solucion 5-9-35 con-valores
:::

**Referencias.** La barrera de las expresiones y `valor-de-operacion` son los de la sección 4.6; los
árboles generados partiendo en dos, los de `5-4-arboles-balanceados`. El evaluador del proyecto del
capítulo 10 también devuelve los errores como datos, en lugar de cortar el cómputo.

## Ejercicio 5-9-36 — Grafos k-regulares {#ejercicio-5-9-36}

**Ejemplos primero.** Con 4 nodos, `a b c d`, el grafo completo tiene 6 aristas. Para cada grado:

| k | Aristas (4·k/2) | Combinaciones | k-regulares | Clases sin isomorfos |
|---|---|---|---|---|
| 1 | 2 | 15 | 3: `ab cd`, `ac bd`, `ad bc` | 1: dos parejas |
| 2 | 4 | 15 | 3: los tres cuadrados | 1: el ciclo de cuatro |
| 3 | 6 | 1 | 1: el completo | 1 |

Con 1 arista por nodo, los nodos quedan de a pares; hay tres maneras de armar las parejas, y las tres
son el mismo grafo con otros nombres. Con 5 nodos y grado 3 harían falta 7 aristas y media: no hay
ninguno.

**A. El completo y el grado.** Una arista por cada par de nodos distintos son las combinaciones de 2
nodos; `(combinaciones 2 ns)` ya las da en el orden de `ns`. El grado de `v` es cuántas aristas lo
tienen en alguno de sus extremos: `filtrar` y `length`.

**B. Generar y probar.** Contar las aristas antes de generar achica mucho el espacio: en lugar de
todos los subconjuntos de las aristas del completo ($2^{10} = 1024$ con 5 nodos), solo las
combinaciones del tamaño justo ($\binom{10}{5} = 252$). La prueba pide grado k en todos los nodos,
con `todos?`. Con 5 nodos y grado 2 pasan 12: todos los ciclos de cinco nodos, que son 4!/2 = 12
(se elige el orden de recorrido desde `a`, y cada ciclo se cuenta dos veces, una por sentido).

**C. Quedarse con uno por clase.** Los 12 ciclos son isomorfos entre sí. La lista se recorre con dos
acumuladores, lo que falta mirar y los guardados: un grafo se guarda solo si no es isomorfo a ninguno
de los guardados (`alguno?` con `isomorfos?`). El primero de cada clase es el que queda, porque los
siguientes se comparan con él.

::: solucion 5-9-36
:::

**Una versión que falla.** Comparar con `equal?` en lugar de `isomorfos?`, o con `mismas-aristas?`,
no descarta nada: los 12 ciclos de cinco nodos tienen aristas distintas, y quedan los 12. Dos grafos
son «el mismo» si uno es el otro con los nodos renombrados, y esa pregunta es la búsqueda del
ejercicio 5-9-12.

**Cuántos candidatos.** Con 6 nodos el completo tiene 15 aristas. Para grado 3 hacen falta 9:
$\binom{15}{9} = 5005$ combinaciones, de las que 70 son 3-regulares, y cada una se compara con las
clases guardadas probando hasta 6! = 720 correspondencias. El resultado es el de L-99, dos clases:

```scheme sin-ejecutar
(regulares-distintos 6 3)
; ⇒ (((a b c d e f) ((a b) (a c) (a d) (b c) (b e) (c f) (d e) (d f) (e f)))
;    ((a b c d e f) ((a b) (a c) (a d) (b e) (b f) (c e) (c f) (d e) (d f))))
```

El primero tiene triángulos (`a b c`); el segundo no tiene ninguno: es el grafo bipartito completo
entre `a e f` y `b c d`. Con grado 2 también hay dos clases: el ciclo de seis nodos y dos triángulos
separados, un grafo que no es conexo pero sí 2-regular. Para las pruebas del navegador es demasiado:
llegan a 6 nodos solo con grado 1.

**Ambigüedades del enunciado.** L-99 no dice si los grafos tienen que ser conexos; aquí no se pide, y
por eso dos triángulos separados cuentan como 2-regular. Tampoco dice qué representante devolver de
cada clase; el enunciado fija el primero en el orden de la lista.

**Lo que Verificar no ve.** Que B genere solo combinaciones del tamaño justo, y en qué orden salen los
grafos: las pruebas de B comparan como conjuntos o miran propiedades.

**Otras soluciones.** Podar en B: elegir las aristas de a una, en orden, y agregar una arista solo si
sus dos extremos tienen todavía grado menor que k. Al juntar n·k/2 aristas así, la suma de los grados
es n·k y ningún grado pasa de k, así que todos son exactamente k: no hace falta ninguna prueba al
final. Las listas de aristas salen en el mismo orden que las combinaciones, y la alternativa llega a
las 70 listas de 6 nodos y grado 3 sin construir las 5005 combinaciones:

::: solucion 5-9-36 podando
:::

**Referencias.** `isomorfos?` y `mismas-aristas?` son los del ejercicio 5-9-12; `combinaciones`, la
del ejemplo 5-2-combinaciones. Calcular un representante canónico de cada clase, para no comparar con
todos los guardados, es lo que hacen los programas que cuentan grafos de verdad.

## Ejercicio 5-9-37 — Nonogramas {#ejercicio-5-9-37}

**Ejemplos primero.** Las filas posibles de largo 5 para la pista `(2 1)` salen de correr el primer
tramo hacia la derecha mientras el resto entra:

| Sin pintar antes | Comienzo | Lo que queda | Filas posibles del resto, `(1)` en lo que queda | Filas |
|---|---|---|---|---|
| 0 | `##` | 3 | hueco y `"#."` o `".#"` | `"##.#."`, `"##..#"` |
| 1 | `.##` | 2 | hueco y `"#"` | `".##.#"` |

El resto, `(1)`, necesita al menos 1 casilla más el hueco: con 2 sin pintar antes ya no entra. Lo
menos que ocupa una pista es la suma de sus tramos más un hueco entre cada dos: para `(2 1)`,
2 + 1 + 1 = 4, y por eso el primer tramo puede empezar en 0 o en 1 = 5 − 4.

**A. Las filas posibles.** Los casos salen de la pista:

- **sin tramos**, hay una sola fila: toda sin pintar, `(make-string n #\.)`;
- **con tramos**, el primero empieza después de `i` casillas sin pintar, con `i` de 0 a
  `n − largo-minimo`. Si es el último tramo, la fila se completa sin pintar; si no, sigue un hueco y
  cada fila posible del resto, con el largo que queda menos el hueco. `mapeo-aplanado` junta las filas
  de todos los `i`.

Es el mismo esquema que `combinaciones`: elegir dónde va el primero, y resolver el resto con lo que
sobra.

**B. La pista de una fila.** Un `let` con nombre recorre los caracteres llevando el largo del tramo
en curso: un `#\#` lo alarga; un `#\.` lo cierra y lo anota, si había uno empezado; al final, se
anota el último si la fila terminó pintada.

**C. Generar y probar.** Cada pista de fila da su lista de filas posibles, y `producto-de-listas`
arma todas las grillas que toman una de cada lista. La prueba lee las columnas: `string->list` en
cada fila da una matriz de caracteres, `transpuesta` la da vuelta, y `list->string` vuelve a armar
cadenas. La grilla sirve si la lista de las pistas de sus columnas es igual a las pistas de columna
dadas.

::: solucion 5-9-37
:::

**Cuántas candidatas.** En la casa de 5 por 5 de las pruebas, las pistas de fila `(1)`, `(3)`, `(5)`,
`(1 1)` y `(3)` tienen 5, 3, 1, 6 y 3 filas posibles: 270 grillas, para una sola solución. La cuenta
crece como un producto. Con pistas de 10 filas de una grilla de 10 por 10:

```scheme sin-ejecutar
(apply * (map (lambda (pista) (length (filas-posibles pista 10)))
              '((3) (2 1) (3 2) (2 2) (6) (1 5) (6) (1) (2) (2))))
; ⇒ 14288400000
```

Más de catorce mil millones de grillas: generar todas y filtrar al final no termina nunca.

**Podar fila por fila.** La prueba se puede adelantar, como en las reinas del ejemplo 5-9-ocho-reinas:
poner las filas de a una y, después de cada una, mirar si las columnas todavía pueden cumplir sus
pistas. Con las columnas posibles de cada pista calculadas una vez (son las «filas posibles» del alto
de la grilla), una columna a medio hacer sirve si es el comienzo de alguna de ellas: `alguno?` dentro
de `todos?`. Con la grilla completa, «comienzo de una columna posible» es «una columna posible», así
que al final no hace falta otra prueba:

::: solucion 5-9-37 podando
:::

En la casa de 5 por 5, esta búsqueda visita 6 grillas a medio hacer en lugar de generar 270. La poda
no es perfecta (mira cada columna sola, no todas juntas), pero corta temprano las ramas sin salida. Los
programas que resuelven nonogramas grandes deducen además qué casillas están pintadas en **todas** las
filas posibles de una pista, y las fijan antes de buscar.

**Ambigüedad del enunciado.** Un nonograma puede tener varias soluciones (el anillo de 4 por 4 de las
pruebas tiene tres) o ninguna: por eso la búsqueda devuelve la lista de éxitos, y no «la» grilla.

**Lo que Verificar no ve.** Si la búsqueda genera todas las grillas o poda: las dos versiones pasan las
mismas pruebas, que comparan las soluciones.

**Referencias.** L-99 P98 (el original muestra la grilla dibujada con barras; aquí es una lista de
cadenas); `producto-de-listas`, del ejercicio 5-2-19; `transpuesta`, del ejercicio 5-1-15; la poda
columna por columna, del ejemplo 5-9-ocho-reinas; la misma prueba que se adelanta en el sudoku del
ejercicio 5-9-14.

## Ejercicio 5-9-38 — Crucigrama {#ejercicio-5-9-38}

**El espacio de búsqueda, a mano.** `(lugares grilla)` da seis lugares: tres en las filas, de 4, 2 y 5
casillas, y tres en las columnas, de 2, 4 y 4. Las palabras tienen esos mismos largos: tres de 4
(`mano`, `mesa`, `nido`), dos de 2 (`de`, `do`) y una de 5 (`osado`). Si solo importaran los largos,
habría $3! \cdot 2! \cdot 1! = 12$ maneras de repartirlas; las $6! = 720$ permutaciones de las palabras
son muchas más, porque casi todas ponen una palabra en un lugar de otro largo. Los cruces descartan 11
de las 12:

| Lugar | Casillas | Cruza con |
|---|---|---|
| fila 0 | `(0 . 1)` a `(0 . 4)` | columna 1 en `(0 . 1)`, columna 3 en `(0 . 3)` |
| fila 1 | `(1 . 0)` y `(1 . 1)` | columna 0 en `(1 . 0)`, columna 1 en `(1 . 1)` |
| fila 2 | `(2 . 0)` a `(2 . 4)` | columnas 0, 1 y 3 |
| columna 0 | `(1 . 0)` y `(2 . 0)` | filas 1 y 2 |
| columna 1 | `(0 . 1)` a `(3 . 1)` | filas 0, 1 y 2 |
| columna 3 | `(0 . 3)` a `(3 . 3)` | filas 0 y 2 |

**A. Ubicar una palabra.** Es `tabla-ajustada` del ejercicio 5-9-24 con otras claves: las casillas
en lugar de las letras cifradas. Se recorren a la vez las letras de la palabra y las casillas del
lugar; una casilla sin letra la recibe, con `extendida`, y una con letra tiene que tener la misma. No
hace falta la otra condición de 5-9-24: dos casillas distintas pueden tener la misma letra.

**B. Llenar la grilla.** `map` sobre las filas y, dentro, sobre las columnas: cada casilla toma su
letra de la tabla con `valor-de`, y el carácter que tenía en la grilla queda como valor por omisión.
Una casilla negra nunca está en la tabla, y sigue siendo `#`.

**C. Lugar por lugar.** Es la búsqueda de la sección con tres datos que avanzan juntos: los lugares que
faltan, las palabras que quedan y las letras ubicadas. En los cuatro pasos:

1. **Un ejemplo:** los seis lugares, las seis palabras, ninguna letra.
2. **Su estructura:** el primer lugar, de 4 casillas, y los otros cinco.
3. **El resultado del resto:** para cada palabra de 4 letras que se ajusta, las soluciones de los
   otros cinco lugares, con esa palabra fuera de las que quedan (`sin-primero`) y sus letras en la
   tabla.
4. **Cómo se combina:** `mapeo-aplanado` junta las de todas las palabras; una que no se ajusta aporta
   la lista vacía.

Sin lugares que llenar, la tabla es un éxito si no sobra ninguna palabra. Al final, `map` convierte
cada tabla en una grilla llena.

::: solucion 5-9-38
:::

**Cuánto se prueba.** En la grilla del enunciado, la búsqueda deja vivas 3 tablas después del primer
lugar, 6 después del segundo, 6 después del tercero, y después 3, 1 y 1. Los tres primeros lugares son
filas que no se cruzan entre ellas: hasta la primera columna, nada se descarta. Si los lugares se
ordenaran para que cada uno cruce a los anteriores, o empezando por el que tiene menos palabras
posibles, los choques aparecerían antes; es la heurística que se usa en el sudoku y en los
crucigramas grandes, y cambia cuánto se busca, no qué se encuentra.

**Generar todo y filtrar al final.** La alternativa prueba las 720 permutaciones de las palabras, cada
una contra los lugares en orden. Da lo mismo, pero con siete u ocho palabras ya son 5040 o 40320, y con
un crucigrama de verdad, de decenas de palabras, no termina.

::: solucion 5-9-38 generar-y-filtrar
:::

**Ambigüedades.** Una grilla simétrica respecto de la diagonal tiene siempre, con cada solución, su
traspuesta: la de las pruebas, de 5 por 5, da dos crucigramas que son el mismo dado vuelta. Si dos
palabras de la lista fueran iguales, la lista de éxitos repetiría cada solución: `mapeo-aplanado`
prueba las dos copias en cada lugar, aunque `sin-primero` saque solo una, como debe.

**Lo que Verificar no ve.** Las pruebas comparan las grillas llenas: no ven el orden en que se prueban
los lugares, ni si la búsqueda poda. Las de `letras-ajustadas` preguntan por cada casilla con `assoc`,
porque el orden de los pares en la tabla cambia de una solución a otra.

**Referencias.** `tabla-ajustada`, del ejercicio 5-9-24; `sin-primero`, de la sección 3.2; la búsqueda
que extiende de a un paso, del ejemplo 5-9-ocho-reinas; las grillas como listas de cadenas, del
ejercicio 5-9-26. L-99 propone el problema 99 como el último de la lista, y es el más largo de los
acertijos de esta sección.
