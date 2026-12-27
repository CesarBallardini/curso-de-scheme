---
search: false
---

# Soluciones de la sección 6.1

Soluciones de los ejercicios de la sección «[6.1 Orden de evaluación](./seccion-6-1.md)» del
[capítulo 6](./index.md): los ★ del texto y los de su [práctica](./practica-6-1.md), en el orden de
la práctica.

## Ejercicio 6-1-01 — Predecir en cada orden {#ejercicio-6-1-01}

**Cómo se predice.** Para cada expresión se hacen dos preguntas, en este orden:

1. **¿Qué argumentos tiene cada llamada, y tienen valor?** En Scheme todos se calculan antes de
   entrar en la función. Si uno da error, la llamada da error; si uno no termina, la llamada no
   termina. Lo que haga el cuerpo después no importa, porque no se llega a él.
2. **Si todos tienen valor, ¿qué hace el cuerpo con ellos?** Recién aquí se mira el `if` de
   `prueba` o el cuerpo de la constante.

En orden normal las preguntas se invierten: primero el cuerpo, con los argumentos sin calcular, y
un argumento se calcula solo si el cuerpo llega a necesitar su valor.

Hay una trampa en la primera tabla: `((constante 1) eterna)`. El argumento es `eterna`, sin
paréntesis: el nombre de un procedimiento, cuyo valor se obtiene enseguida. No se llama a nadie, y
la constante da 1. Un argumento no termina cuando su cálculo no termina, no cuando su valor es un
procedimiento que no terminaría si se lo llamara.

::: solucion 6-1-01
:::

**Lo que muestran las tablas.** Las filas de `prueba` con `(/ 1 0)` y con `(eterna 0)` son las del
ejercicio 1.5 de *Structure and Interpretation of Computer Programs*: un intérprete que responde 0
usa orden normal; uno que da error o no termina, orden aplicativo. Las de la constante son las de
MacLennan: $((\lambda x.\,1)\ (1/0))$ vale 1 si el argumento se pasa por nombre, y no tiene valor si
se pasa por valor. La última fila de la segunda tabla muestra el límite del orden normal: un
argumento que el cuerpo usa se calcula, y si no tiene valor, la llamada tampoco lo tiene.

**La tercera tabla.** Las cuatro frases resumen la sección. La segunda dice más de lo que muestran
los ejemplos: si el orden aplicativo da un valor, el normal da el mismo. La sección 6.5 lo retoma
con el cálculo lambda, donde se llama teorema de normalización: el orden normal llega a la forma
normal siempre que exista.

**Referencias.** `eterna` es la de la sección 1.8; `constante`, la de la sección 5.7, donde
`((constante 7) (car '()))` ya daba error.

## Ejercicio 6-1-02 — Un si que es procedimiento {#ejercicio-6-1-02}

**Cómo se predice.** `nuevo-si` es un procedimiento: para llamarlo, Scheme calcula sus tres
argumentos, y solo después el `cond` de su cuerpo elige uno. Por eso `nuevo-si` da lo mismo que
`if` cuando las dos ramas tienen valor, y cambia cuando la rama que no se elige da error o no
termina. Las filas con `if` son el contraste: `if` calcula la condición y solo la rama que elige.

**El factorial con `nuevo-si`.** Es la fila que más cuesta. Se puede seguir la evaluación de
`(factorial-con-si 1)`:

```scheme sin-ejecutar
(factorial-con-si 1)
= (nuevo-si (= 1 0) 1 (* 1 (factorial-con-si 0)))   ; regla de aplicación
  ; antes de entrar en nuevo-si, sus tres argumentos:
  ; (= 1 0) es #f, 1 es 1, y para (* 1 (factorial-con-si 0)) hace falta
(factorial-con-si 0)
= (nuevo-si (= 0 0) 1 (* 0 (factorial-con-si -1)))
  ; (= 0 0) es #t, pero el tercer argumento se calcula igual:
(factorial-con-si -1)
= (nuevo-si (= -1 0) 1 (* -1 (factorial-con-si -2)))
...
```

El caso base está escrito, y la condición `(= 0 0)` se cumple, pero está **dentro de un argumento**,
y un argumento no decide nada: el procedimiento recibe la respuesta solo cuando ya calculó las
dos ramas. Cada llamada deja una multiplicación pendiente, y los números bajan para siempre. En el
navegador, la cuenta se corta por tiempo o porque se agota la memoria; las dos cosas se responden
`no-termina`.

**Las filas con `if` verdadero.** `(if '(= 1 2) 'distintos (/ 1 0))` tiene la condición citada: no
es la comparación, es la lista de tres elementos `(= 1 2)`, y todo lo que no es `#f` cuenta como
verdadero (sección 1.6). `(if #f (eterna 0) 'listo)` elige la alternativa, y la consecuencia, que no
terminaría, no se mira.

::: solucion 6-1-02
:::

**¿Conviene un condicional que calcula las tres partes?** La pregunta es de *Concrete
Abstractions*, y la segunda tabla da los datos para responderla. En un lenguaje sin efectos,
calcular una rama de más nunca cambia un valor por otro: o da lo mismo (con un trabajo extra que se
tira), o convierte un valor en un error o en $\bot$. No hay ningún caso en que `nuevo-si` dé un
resultado mejor que `if`, y hay casos, como toda recursión, en que no da ninguno. No conviene. Y no
se puede arreglar desde adentro de `nuevo-si`: cuando su cuerpo empieza, las dos ramas ya están calculadas.

**Qué haría falta.** Que los argumentos llegaran sin calcular. En orden normal, o en Haskell (el
recuadro de la sección), `nuevo-si` funcionaría como `if`. En Scheme, se pueden pasar las ramas
envueltas en procedimientos sin argumentos, como en el ejemplo 6-1-dos-ordenes, y que `nuevo-si`
llame solo a la que elige:

```scheme
(define (si-demorado condicion consecuencia alternativa)
  (if condicion (consecuencia) (alternativa)))

(define (factorial-demorado n)
  (si-demorado (= n 0)
               (lambda () 1)
               (lambda () (* n (factorial-demorado (- n 1))))))

(factorial-demorado 5)
```

Vale 120. Es la idea de la sección 6.2, donde `delay` escribe esas `lambda` de manera más breve, y
recuerda el valor. Que `si-demorado` use un `if` por dentro no es casualidad: alguna forma especial
tiene que elegir.

**Lo que Verificar no ve.** La segunda tabla se corrige por la opción elegida; la razón (cuál rama
se calcula de más, y si tiene valor) está en la explicación de cada fila.

**Referencias.** `nuevo-si` es el procedimiento del ejercicio 1.6 de *Structure and Interpretation of
Computer Programs*, que allí se usa en una raíz cuadrada; el `si` de la sección 1.6 era el mismo, con
`if` por dentro. La regla del `if` es la regla 5 de la sección 2.6.

## Ejercicio 6-1-03 — Estrictos e indulgentes en otros lenguajes {#ejercicio-6-1-03}

**Cómo se decide.** Para cada construcción se busca en la definición del lenguaje qué pasa con el
segundo operando cuando el primero ya decide el resultado. Si la definición dice que no se
calcula, es indulgente; si dice que se calculan todos, estricta; si no dice nada, o dice que depende
de la implementación, la respuesta es la tercera. La pregunta de MacLennan va más lejos: muchos
programas dependen de que la conjunción sea indulgente aunque el lenguaje no lo prometa, y funcionan
por casualidad con un compilador y fallan con otro.

::: solucion 6-1-03
:::

**Las dos conjunciones de Java.** Java tiene las dos semánticas con nombres distintos: `&` calcula
los dos operandos y `&&` no. Es la misma distinción que la sección hizo entre el procedimiento `y` y
la forma `and`.

**La segunda tabla.** Las razones a favor de la semántica estricta son de quien implementa o mide un
programa: se sabe cuándo se calcula cada cosa y cuánta memoria hace falta, y no hay que guardar
cálculos pendientes. Las razones a favor de la indulgente son de quien escribe el programa: termina
en más casos, el condicional es una función más y las listas pueden ser infinitas. Haskell eligió la
indulgente; ML, Scheme y casi todos los lenguajes imperativos, la estricta, con unas pocas formas
especiales indulgentes.

**Lo que Verificar no ve.** Las respuestas de la primera tabla dependen de la definición de cada
lenguaje, y la solución da la fuente de cada una; la segunda tabla vale por el razonamiento.

**Referencias.** R5RS, secciones 4.1.3 (la llamada a un procedimiento) y 4.2.1 (`and` y `or`). El
ejemplo de la búsqueda en Pascal es el de MacLennan, citado en la sección.

## Ejercicio 6-1-04 — ¿Forma especial o procedimiento? {#ejercicio-6-1-04}

**Una prueba tiene que poder fallar.** Para descubrir si `and` es una forma especial, se busca una
expresión en la que una forma especial y un procedimiento respondan distinto. `(and #f (car '()))`
sirve: un procedimiento calcularía antes el `car` de la lista vacía y daría error; una forma que se
detiene en el `#f` da `#f`. En cambio, `(and #t (car '()))` no sirve, porque los dos tienen que
mirar el segundo operando y los dos dan error. La prueba solo funciona si el primer operando ya
decide el resultado.

**La segunda prueba.** Un procedimiento es un valor (sección 5.1): su nombre solo, sin paréntesis,
vale el procedimiento, y se le puede pasar a `map`. Una forma especial no es un valor: su nombre solo
no es una expresión, y el intérprete lo rechaza con un error. Esta prueba sirve también para `max` y
`not`, en los que la primera no decide nada.

::: solucion 6-1-04
:::

**Las ventajas de cada opción.** Si `and` y `or` fueran procedimientos, se podrían pasar a otras
funciones: `(plegar-derecha and #t lista)` funcionaría, y harían falta menos reglas especiales. A
cambio, no protegerían a una pregunta con otra (`(and (pair? l) (car l))`), y recorrerían siempre
todos sus operandos, como `iguales-con-y?` del ejercicio 6-1-06. Scheme eligió las formas especiales;
para pasar una conjunción a una función de orden superior, se envuelve: `(lambda (a b) (and a b))`,
que es un procedimiento y, por lo tanto, estricto.

**Lo que Verificar no ve.** La pregunta «¿cuáles filas sirven de prueba?» no tiene casilla: la
respuesta es la explicación de cada fila.

**Referencias.** El cortocircuito de `and` y `or` es el de la sección 1.6; los procedimientos como
valores, de la sección 5.1.

## Ejercicio 6-1-05 — Contar multiplicaciones en cada orden {#ejercicio-6-1-05}

**Cómo se cuenta.** En orden aplicativo, cada argumento se calcula una vez, al entrar, y el cuerpo
trabaja con números: se cuentan las multiplicaciones de cada cuerpo y las de cada argumento, una vez
cada una. En orden normal, se escribe la traza: cada parámetro del cuerpo se reemplaza por la
expresión del argumento, sin calcular, y una expresión que queda copiada varias veces se calcula
varias veces.

**Dos trazas en orden normal.** Para `(cubo (* 2 3))`:

```scheme sin-ejecutar
(cubo (* 2 3))
= (* (* 2 3) (cuadrado (* 2 3)))            ; cubo, con x sin calcular
= (* (* 2 3) (* (* 2 3) (* 2 3)))           ; cuadrado, igual
```

Quedan tres copias de `(* 2 3)`, una multiplicación cada una, y dos multiplicaciones más del cuerpo:
cinco. Para `(cuadrado (cuadrado (cuadrado 2)))`, la copia se repite en cada nivel:

```scheme sin-ejecutar
(cuadrado (cuadrado (cuadrado 2)))
= (* (cuadrado (cuadrado 2)) (cuadrado (cuadrado 2)))
= (* (* (cuadrado 2) (cuadrado 2)) (* (cuadrado 2) (cuadrado 2)))
= (* (* (* 2 2) (* 2 2)) (* (* 2 2) (* 2 2)))
```

Cuatro multiplicaciones de `(* 2 2)`, dos de los cuadrados de en medio y una de afuera: siete. Con
cada `cuadrado` más, el árbol duplica su tamaño: $2^n - 1$ multiplicaciones con $n$ cuadrados,
contra $n$ en orden aplicativo.

::: solucion 6-1-05
:::

**Por qué la evaluación perezosa no paga esto.** La evaluación por necesidad (sección 6.2) pasa los
argumentos sin calcular, como el orden normal, pero las copias comparten un solo cálculo: la primera
que se necesita lo hace, y las demás usan el valor. Con ella, cada fila cuesta lo mismo que en orden
aplicativo, salvo cuando un argumento no se usa nunca, que cuesta cero.

**Un contador con estado.** Una de las fuentes cuenta las llamadas con un contador que se modifica
cada vez que se lo llama, y pregunta cuánto vale `(* (contador) (contador))` en cada orden. Con
estado, cuántas veces se calcula una expresión cambia el **valor**, no solo el trabajo: en orden
normal el contador se llamaría más veces, y daría otros números. Es una de las razones por las que
los lenguajes con efectos son estrictos, y el contador, de la Parte II. Aquí la pregunta es la
misma, sin estado: cuántas veces se calcula el argumento.

**Lo que Verificar no ve.** Cada fila de `;;; escribir` compara el número: escribir `(+ 1 2 2)` en
lugar de `5` también da ✓. La traza se revisa en papel.

**Referencias.** `cuadrado` y la traza en los dos órdenes son los de la sección 2.6.

## Ejercicio 6-1-06 — Una conjunción que recorre todo {#ejercicio-6-1-06}

**La tabla primero.** Con listas iguales, o de igual largo, `iguales-con-y?` responde bien: todo lo
que calcula de más tiene valor. Las dos filas con error muestran sus dos defectos.

::: solucion 6-1-06
:::

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(iguales? '() '())` | `#t` |
| `(iguales? '(1 (2 3) c) '(1 (2 3) c))` | `#t` |
| `(iguales? '(1 2 3) '(1 2 4))` | `#f` |
| `(iguales? '(1 2) '(1 2 3))` | `#f` |
| `(iguales? '(1 2 3) '(1 2))` | `#f` |
| `(iguales? '(1 a b) '(2))` | `#f` |

**Los casos.** Son los de `iguales-con-y?`, que estaban bien pensados; lo que falla es cómo se
juntan:

1. `a` vacía: las listas son iguales si `b` también es vacía.
2. `a` no vacía y `b` vacía: no son iguales.
3. Las dos no vacías, con primeros elementos distintos: no son iguales, sin mirar más.
4. Las dos no vacías, con primeros iguales: son iguales si los restos lo son.

**La versión que falla.** `iguales-con-y?` escribe los casos 2 a 4 como una sola conjunción, con el
procedimiento `y`. La idea es correcta, pero `y` calcula sus dos argumentos: `(car b)` aunque `b`
sea vacía (el error de la tercera fila), y la llamada recursiva aunque los primeros ya difieran (el
error de la cuarta, y un recorrido entero de la lista en la segunda). El texto de MacLennan muestra
el mismo descuido: una conjunción que pide los dos lados recorre la lista entera aunque la respuesta
se conozca en el primer elemento.

**El arreglo.** Basta cambiar `y` por `and`, que es indulgente en todos sus operandos menos el
primero. El `and` de tres operandos se detiene en el primero que da `#f`: si `b` es vacía no pide su
`car`, y si los primeros difieren no hace la llamada recursiva. Como `and` devuelve el valor del
último operando cuando ninguno es `#f`, la llamada recursiva queda en posición de cola.

**Otras soluciones.** La misma solución con `if` anidados, que muestra qué hace `and` por dentro:

::: solucion 6-1-06 con-if
:::

Y con `cond`, una cláusula por caso, como en la sección 3.6:

::: solucion 6-1-06 con-cond
:::

**Lo que Verificar no ve.** Verificar no mira si la solución usa `y`: la prueba «se detiene en la
primera diferencia» falla con cualquier versión estricta, porque los restos de esas listas dan
error.

**Referencias.** `y` es la conjunción de la sección 2.5. `iguales?`, con este nombre, ya está en el
ejercicio 3-6-03, para listas planas, con `eqv?`; aquí los elementos se comparan con `equal?`, y
pueden ser listas.

## Ejercicio 6-1-07 — Azar con semilla: ¿importa el orden? {#ejercicio-6-1-07}

**Cómo se predice.** `aleatorio` es una función pura: el número depende solo de la semilla y de `n`.
`(aleatorio 7 10)` da siempre el mismo par, y para el número siguiente hay que pasar la semilla que
devolvió la llamada anterior. La última fila lo hace con un `let`.

**Cómo se decide si el orden importa.** Una expresión puede cambiar de valor con el orden de los
operandos solo si alguno de ellos depende de lo que hicieron los otros antes. Con `random`, que
guarda su semilla adentro, cada llamada depende de las llamadas anteriores: la primera que se hace se
lleva el primer número. Con `aleatorio`, ninguna llamada depende de otra, salvo a través de los
datos, y entonces el orden está escrito en el programa.

::: solucion 6-1-07
:::

**Por qué la fuente necesita estado.** El ejercicio original quiere un número distinto en cada
llamada, sin pasar nada. Eso es imposible con funciones puras: una función con los mismos
argumentos da el mismo valor. `aleatorio` resuelve lo mismo pasando la semilla de mano en mano, y por
eso su orden no puede cambiar. El precio es escribir la semilla en cada llamada; la Parte II muestra
la otra opción, con estado, y por qué entonces el orden de evaluación pasa a importar. R5RS no dice
en qué orden se calculan los operandos de una llamada (sección 4.1.3): con expresiones puras, no hace
falta.

**Lo que Verificar no ve.** Las filas de `random` no se ejecutan: la Parte I no tiene `random`, y su
valor cambia en cada corrida. Se responden razonando sobre qué número le toca a cada operando.

**Referencias.** `aleatorio` es el de la biblioteca del curso, presentado en la sección 1.9 y usado
desde la 2.4.

## Ejercicio 6-1-08 — ¿Es total? {#ejercicio-6-1-08}

**Cómo se predice.** Cada función se sigue a mano con datos chicos. En `ackermann`, cuando `n` es 0
el resultado es `m + 1`; cuando `m` es 0 se baja `n` y `m` pasa a 1; y en el caso general hay **dos**
llamadas, una adentro de la otra. Con `n` igual a 1, 2 y 3 aparecen fórmulas que se pueden adivinar:
$m + 2$, $2m + 3$ y $2^{m+3} - 3$.

| Llamada | Valor |
|---|---|
| `(ackermann 1 0)` | 2 |
| `(ackermann 1 2)` | 4 |
| `(ackermann 2 0)` | 3 |
| `(ackermann 2 3)` | 9 |
| `(ackermann 3 0)` | 5 |
| `(ackermann 3 3)` | 61 |

Con `n` igual a 4 el crecimiento se descontrola: `(ackermann 4 1)` vale 65533, y `(ackermann 4 2)`,
$2^{65536} - 3$, un número de casi veinte mil cifras al que la función llega sumando de a uno. El
cálculo termina, en teoría; en la práctica no, y la tabla lo responde `no-termina`.

::: solucion 6-1-08
:::

**Por qué `ackermann` es total.** Su recursión no es natural: en `(ackermann (- n 1) (ackermann n (- m 1)))`
el segundo argumento de la llamada de afuera puede ser enorme. Pero en cada llamada pasa una de dos
cosas: `n` baja, o `n` queda igual y `m` baja. Los pares de naturales ordenados así, primero por `n`
y después por `m`, como las palabras en un diccionario, no pueden bajar para siempre, y por eso la
función termina con todo par de naturales. Es la pregunta de la sección: qué cantidad baja en cada
llamada.

**Por qué `intercambiada` es parcial.** Con `((a b) (c d))` no baja nada: el intercambio produce un
dato del mismo tamaño, cuyo primero es otra vez una lista, y el siguiente intercambio vuelve al dato
del principio. Alcanza un solo dato del dominio sin valor para que la función sea parcial. Con otros
datos termina: cada vez que el primero es un átomo, la llamada recursiva recibe el segundo, que es más
chico.

**Collatz.** Nadie sabe si `collatz` es total. Se comprobó con todos los números hasta más de
$10^{20}$, y todos llegan a 1, pero ninguna cantidad conocida baja en cada paso: con un impar, el
número sube. Que una pregunta tan corta siga abierta muestra que decidir si una función termina puede
ser muy difícil. Y no solo en este caso: no existe un programa que decida, para cualquier programa,
si termina. La sección 6.3 vuelve a Collatz, con el flujo de los números por los que pasa.

**Lo que Verificar no ve.** Las filas que no terminan se corrigen esperando el corte de 5 segundos:
Verificar no distingue un cálculo infinito de uno que tarda más que eso. `(ackermann 4 1)` termina,
pero en el navegador también se cortaría.

**Referencias.** `ackermann`, `intercambiada` y `collatz` son las del capítulo 9 de *The Little
Schemer*, con datos propios; `mcd` y `buscado?`, las de la sección; `largo`, la de la sección 3.1.

## Ejercicio 6-1-09 — Una función que no avanza {#ejercicio-6-1-09}

**Cómo se predice.** Definir `mayor-que-si-misma` no calcula nada: guarda una `lambda`. Llamarla con
0 pide el valor de `(mayor-que-si-misma 0)` para sumarle 1, y esa llamada pide lo mismo otra vez,
con un `+` más esperando. La cuenta crece hasta que el navegador la corta.

::: solucion 6-1-09
:::

**El falso «0 = 1».** La definición se lee como una ecuación, y las ecuaciones de las funciones de
Scheme se pueden usar para razonar (sección 2.7). El error está en restar: restar de los dos lados
supone que $f(0)$ es un número, y no lo es. Su valor es $\bot$, y la ecuación dice
$\bot = \bot + 1$, que es verdad porque la suma es estricta: $\bot + 1 = \bot$. Antes de razonar con
la ecuación de una función hay que saber que termina; por eso la sección 6.8, que demuestra
propiedades por inducción, pide que las funciones sean totales.

**Lo que Verificar no ve.** La segunda tabla vale por el razonamiento: la explicación de cada fila
dice qué regla se usa y si se puede usar con un valor que es $\bot$.

**Referencias.** La regla de aplicación es la de la sección 2.6, y $\bot$ y las funciones estrictas,
los de la sección 6.1. *The Little Schemer* tiene la función más corta que no termina, la `eterna` de
la sección 1.8.
