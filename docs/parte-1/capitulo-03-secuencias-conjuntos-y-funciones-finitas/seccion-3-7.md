---
prev:
  text: "3.6 Generar, comparar y ordenar"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-6
next:
  text: "3.8 Conjuntos finitos"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-8
---

# 3.7 Recursión de cola y acumuladores

La sección 1.8 calculó el factorial de dos maneras, con las dos cadenas de papel: en una, cada
persona espera a la siguiente para agregar su eslabón; en la otra, una sola persona agrega eslabones
a una cadena que ya empezó. Desde entonces, el curso vio las dos formas varias veces sin detenerse:
`n-esimo`, en la sección 3.2, no dejaba nada pendiente; `cuadrados` y `sin-todos`, en la 3.5,
dejaban un `cons` esperando por cada elemento; las trazas de `intervalo`, en la 3.6, crecían hacia la
derecha antes de achicarse. Esta sección les pone nombre: el **proceso recursivo** y el **proceso
iterativo**. Después muestra dónde está la diferencia, en la **posición de cola** de una llamada, y
cómo se escribe a propósito un proceso iterativo, con un **acumulador** y su **invariante**. Al final,
el mismo recurso sirve para algo que parece distinto: llevar la semilla del azar de una llamada a la
siguiente.

## Dos procesos para el mismo cálculo

Un procedimiento es un texto; un **proceso** es lo que pasa cuando se lo ejecuta. Dos procedimientos
que calculan lo mismo pueden generar procesos de forma muy distinta, y la traza por sustitución de
la sección 2.6 lo deja ver:

::: ejemplo 3-7-proceso el factorial, la suma y Fibonacci, de dos maneras
<small>Fuentes: FRSF-fos-factorial-cola, FRSF-fos-fib-cola, FRSF-tailrec, EAF-1, NAV-10, L3-ej5,
L4-ej3, L4-ej4, UA-T3-1/2, C311-F15-a1-D1, C311-a2-14, HtDP2e-ej-497, TSPL-3.2-ej8, CS017-F18-HW12,
DP-Q5.1-6, SICP-ej-factorial-dos-procesos.</small>
:::

- **La traza del factorial.** Cada renglón del archivo vale 24. Los primeros cinco crecen hacia la
  derecha: `(factorial 4)` no puede multiplicar todavía, porque le falta el factorial de 3, y deja
  pendiente un `(* 4 …)`. Cuando la llamada llega a `(factorial 0)`, hay cuatro multiplicaciones
  esperando, y solo entonces se hacen, de adentro hacia afuera. La traza tiene forma de punta de
  flecha: se ensancha y se angosta. Ese ancho es lo que el intérprete tiene que recordar, y crece con
  `n`.
- **La traza del iterativo.** `producto` es el factorial con acumulador de la sección 1.8, escrito
  con un auxiliar en lugar del `let` con nombre. Cada renglón es **una sola llamada**: la
  multiplicación se hace antes de llamar, y el resultado viaja como argumento. Nada queda
  pendiente, y la traza no se ensancha. Todo lo que el proceso necesita saber en cada momento está
  en sus dos argumentos, que se pueden anotar en una tabla de **variables de estado**:

  | Paso | `k` | `acumulado` |
  |---|---|---|
  | 0 | 4 | 1 |
  | 1 | 3 | 4 |
  | 2 | 2 | 12 |
  | 3 | 1 | 24 |
  | 4 | 0 | 24 |

  La tabla es otra manera de diseñar la versión iterativa: se escriben a mano los estados de un
  ejemplo, se mira cómo se pasa de una fila a la siguiente, y esa regla es la llamada recursiva.
- **Proceso recursivo, proceso iterativo.** Los dos procedimientos son recursivos como **programas**:
  los dos se llaman a sí mismos. Como **procesos**, el primero es **recursivo**, porque acumula
  operaciones pendientes, y el segundo es **iterativo**, porque su estado completo cabe en un número
  fijo de variables. Si alguien interrumpe el iterativo en el paso 2, le alcanza con anotar `k = 2` y
  `acumulado = 12` para seguir después; para interrumpir el recursivo, tendría que anotar además las
  tres multiplicaciones que esperan.
- **Lo que cambia y lo que no.** Los dos hacen las mismas multiplicaciones y dan lo mismo, como
  comprueba `(= (factorial 20) (factorial-iterativo 20))`. Cambia el **espacio**: cuánto tiene que
  recordar el proceso mientras calcula. El tiempo se cuenta en la sección 3.10.
- **La suma de una lista.** `suma`, de la sección 3.4, deja una suma pendiente por cada elemento: el
  trabajo con el primero queda **pospuesto** hasta que vuelve el resto. `suma-desde` lleva en `s` lo
  que ya se sumó, y suma el primero **antes** de seguir. Las dos trazas de `(5 2 7)` muestran además
  que las sumas se hacen en otro orden: la recursiva calcula `5 + (2 + (7 + 0))`, de derecha a
  izquierda, y la iterativa `((0 + 5) + 2) + 7`, de izquierda a derecha. Con números exactos da lo
  mismo; con inexactos, el ejercicio 3-4-28 mostró que el orden puede cambiar la última cifra.
- **Fibonacci.** `fibonacci`, escrito como la definición matemática, hace dos llamadas y suma sus
  resultados: deja pendiente una suma que espera **dos** respuestas. `fibonacci-desde` lleva dos
  números seguidos de la sucesión, `a` y `b`, y cuántos pasos faltan; en cada paso, el par avanza un
  lugar: `b` pasa a ser el primero, y `a + b`, el segundo. La traza de `n = 5` es una tabla de tres
  variables de estado, y la respuesta es el `a` de la última fila. La sección 3.10 cuenta cuántas
  llamadas hace la versión recursiva, que repite muchas veces los mismos cálculos.

Para probar una variante: escribir la tabla de estados de `(fibonacci-desde 0 1 7)`; cambiar el valor
inicial `1` de `factorial-iterativo` por `2` y predecir el resultado.

::: actividad Un proceso iterativo que no termina
Predecir qué hace el bloque. Ejecutarlo, y apretar **Detener** si no termina.

```scheme
(define (contados-desde n)
  (contados-desde (+ n 1)))

(contados-desde 0)
```

Después, cambiar el cuerpo por `(+ 1 (contados-desde (+ n 1)))` y pensar qué cambia, aunque en la
pantalla se vea lo mismo.
:::

`contados-desde` nunca llega a un caso base, porque no lo tiene: cuenta para siempre. Como la
llamada no deja nada pendiente, el proceso no crece; si nadie lo detuviera, podría seguir contando
con el mismo espacio. Con `(+ 1 …)`, cada llamada deja una suma esperando, y la memoria que usa el
proceso crece sin parar hasta que el intérprete lo corta. En el sitio, cualquier ejecución se corta a
los cinco segundos, así que las dos versiones terminan igual en la pantalla. La diferencia está en
lo que el intérprete tiene que guardar.

## La posición de cola

¿Cómo se sabe, mirando el texto de un procedimiento, qué proceso va a generar? Hay que mirar
**dónde** está cada llamada recursiva.

::: ejemplo 3-7-posicion-de-cola qué llamadas están en posición de cola
<small>Fuentes: TSPL-3.2-ej6, TSPL-3.2.1, ML-3-ej10, ML-3.93, DP-Q5.1-3, DP-Q5.1-5, PLLC-8.1,
PLLC-8.2.</small>
:::

Una llamada está en **posición de cola** cuando su valor es, sin cambios, el valor del procedimiento
que la hace: después de ella no queda nada por hacer. Los comentarios del archivo marcan cada
llamada recursiva.

- **En cola.** En `pertenece?` y en `k-esimo`, la llamada recursiva es la respuesta de una cláusula:
  lo que devuelva la llamada con el resto es lo que devuelve el procedimiento. Una vez hecha la
  llamada, la capa que la hizo ya no tiene ningún trabajo.
- **No en cola.** En `largo`, al valor de la llamada hay que sumarle 1; en `concatenada`, hay que
  ponerle el primero adelante con `cons`. La llamada es un **argumento** de otra operación, y esa
  operación queda pendiente. Una llamada que es argumento nunca está en cola: la última línea del
  archivo, `(largo (concatenada '(a) '(b c)))`, lo muestra fuera de una recursión.
- **Los lugares de cola.** El informe R5RS (sección 3.5) los enumera: en un `if`, el consecuente y la
  alternativa, pero no la pregunta; en un `cond`, la última expresión de cada cláusula; en un `let`,
  `let*` o `letrec`, el cuerpo, pero no las expresiones que dan los valores de las variables; en un
  `and` o un `or`, la última expresión; y en un `lambda`, su cuerpo. Las reglas se aplican de afuera
  hacia adentro: el cuerpo de `ultimo-positivo-desde` es un `if`, su alternativa es un `let`, y el
  cuerpo del `let` es la llamada, que por eso está en cola.
- **El mismo dato, dos recorridos.** `ultimo-positivo` llama primero con el resto y guarda el
  resultado en `del-resto`: la llamada da el valor de una variable del `let`, y no está en cola.
  `ultimo-positivo-desde` recorre la lista de izquierda a derecha, llevando el último positivo
  **visto hasta ahora**, y la llamada es el cuerpo del `let`. Con la primera, el último positivo
  sale a la vuelta; con la segunda, a la ida.
- **`and` y `or`.** En `todos-positivos?`, la llamada recursiva es la última expresión del `and`, que
  a su vez es la última del `or`. Si la evaluación llega a ella, su valor es el de todo el `and`, y
  por eso está en cola. Un predicado escrito con `and` y `or` puede generar un proceso iterativo,
  como el escrito con `cond`.
- **Lo que garantiza Scheme.** El informe exige que una implementación de Scheme sea
  *propiamente recursiva de cola*: una llamada en posición de cola no consume espacio, y una cadena
  de llamadas de cola puede ser tan larga como haga falta. Por eso el proceso de `pertenece?` es
  iterativo aunque el procedimiento sea recursivo, y Scheme no necesita `while` ni `for`. Muchos
  lenguajes no garantizan eso, y en ellos un proceso iterativo se escribe con un ciclo que modifica
  variables. En Scheme, cada vuelta del ciclo es una llamada con valores nuevos.
- **Sin trabajo antes de la llamada.** Una llamada recursiva tiene trabajo antes, que es calcular
  sus argumentos nuevos, como `(cdr l)` o `(- k 1)`, y puede tener trabajo después, como el
  `(+ 1 …)` de `largo`. Sin el de después, la llamada está en cola. Sin el de antes, la llamada
  recibe los mismos argumentos que la anterior: no se acerca al caso base, y el proceso no termina.
  Por eso el esquema opuesto no interesa. El trabajo de antes se hace y se olvida antes de llamar;
  lo que el proceso tiene que recordar es solo lo que falta hacer **después**.

El intérprete del sitio y Racket guardan las operaciones pendientes en una memoria que crece según
haga falta, y `largo` recorre una lista de un millón de elementos sin error; otros intérpretes se
quedan sin lugar mucho antes. Que funcione no vuelve iterativo al proceso: sigue usando un espacio
proporcional al largo de la lista.

Para probar una variante: marcar las llamadas en cola de `intervalo`, de la sección 3.6, y de
`sin-el-k-esimo`, del ejercicio 3-2-01; escribir `todos-positivos?` con un `cond` de tres cláusulas
y comprobar que la llamada sigue en cola.

## El acumulador y su invariante

El argumento que lleva el trabajo hecho se llama **acumulador**. Ya apareció varias veces en el
capítulo: `menor-entre`, en la solución del ejercicio 3-4-01, lleva el menor encontrado hasta ahora;
`restado`, en el 3-4-17, el resultado parcial de las restas; `destino`, en la tortuga del 3-4-29, el
punto y la dirección de la tortuga; `numerada-desde`, en el 3-5-13, el índice del elemento que
sigue. Para escribir uno a propósito hay que saber qué guarda, y eso se dice con un **invariante**.

::: ejemplo 3-7-invariante el invariante del factorial y de la potencia
<small>Fuentes: CA-ej-invariante-factorial, CA-ej-potencia-iterativa, 61A-H3.4, C211-24-Lec25,
CS017-F07-HW9, C211-24-ps12, DP-ej-leer-entero, DP-ej-factorial-de-cola, DP-Q5.1-10,
MIC-ej-cadena-a-numero.</small>
:::

- **El invariante del factorial.** `producto-por-factorial` se llama así por lo que devuelve: `a`
  por el factorial de `k`. Esa frase es su **invariante**, una igualdad que vale en **todas** las
  llamadas de la traza. Con `(producto-por-factorial 30 4)`, el invariante dice que el resultado es
  `30 · 4! = 720`, y el archivo lo comprueba al final de la traza con `(* 30 (factorial 4))`. En cada
  paso, `k` baja hacia el caso base, y `a` compensa lo que `k` pierde: `30 · 4!` es lo mismo que
  `120 · 3!`.
- **Por qué es correcto.** Si el invariante vale en una llamada, vale en la siguiente, porque
  `a · k!` es igual a `(a · k) · (k - 1)!`. Al llegar a `k = 0`, el invariante dice que el resultado
  es `a · 0!`, que es `a`: eso devuelve el caso base. Y en la primera llamada, con `a = 1`, dice que
  el resultado es `1 · n!`, el factorial buscado. La sección 6.8 convierte este razonamiento en una
  demostración por inducción.
- **La potencia, diseñada desde el invariante.** `producto-por-potencia` tiene tres parámetros, y su
  invariante dice qué devuelve: `a · b^e`. Las piezas que faltan salen de él:
  - **el caso base:** con `e = 0`, `b^0` es 1, y el resultado es `a`;
  - **el paso:** hay que pasar a `e - 1` sin cambiar el valor; despejando, `a · b^e` es
    `(a · b) · b^(e-1)`, y el nuevo acumulador es `a · b`;
  - **la primera llamada:** para que `a · b^e` sea `b^e`, `a` empieza en 1.

  Con otro valor inicial, el invariante sigue diciendo qué sale: `(producto-por-potencia 5 2 3)` es
  `5 · 2³`, 40.

Estas preguntas son la **receta del acumulador**, y sirven para cualquier recorrido:

1. **Qué sabe el acumulador** de la parte ya recorrida: se escribe como invariante, en un comentario
   arriba del auxiliar.
2. **Su valor inicial:** el que hace que el invariante diga lo que se busca en la primera llamada.
3. **Cómo se actualiza:** el que mantiene el invariante cuando se avanza un paso.
4. **Qué se devuelve al final:** lo que el invariante dice en el caso base.

El ★ que sigue aplica la receta a dos funciones de listas. `invertida` es la reversa en un solo
recorrido que prometió la sección 3.3: se piensa como pasar las cartas de un mazo a otro, de a una;
la primera carta que se pasa queda al fondo de la pila nueva.

::: ejercicio 3-7-01 Largo e invertida con acumulador
★ **(1)** Escribir `largo-desde`, que devuelve `n` más el largo de `l`, con la llamada recursiva en
posición de cola, y con ella `largo-de-cola`, el largo de una lista. Escribir `invertida-sobre`, que
devuelve los elementos de `l` al revés delante de `acumulada`, y con ella `invertida`, la lista al
revés. Escribir arriba de cada auxiliar su invariante como comentario.

<small>Fuentes: FRSF-fos-cola-ej, CA-ej-reverse-onto, ML-3-ej8, ML-3.85, ML-3.94, FA02-Q1-21,
HtDP2e-ej-500, PY-fa22-disc12.tail-helpers, COMP210-S03-Lab05; la segunda parte de L99-P05
(Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-7-01](./soluciones-3-7.md#ejercicio-3-7-01)

No todo argumento que viaja es un acumulador de un proceso iterativo. `numerada-desde`, del ejercicio
3-5-13, lleva el índice **hacia abajo**, pero cada llamada deja un `cons` pendiente: el proceso es
recursivo. Lo que hace iterativo a un proceso es que la llamada esté en cola, no que tenga un
argumento más.

## La lista sale al revés

Con un acumulador, los elementos se procesan de izquierda a derecha, y cada resultado se pone
**adelante** de los anteriores, porque `cons` agrega adelante. El primero que entra queda al fondo:

::: ejemplo 3-7-al-reves cuadrados e intervalo con acumulador
<small>Fuentes: 61A-H4.4, CA-7.4, FT96-PS3-T, DP-ej-funcion-como-arreglo, DP-Q4.1-12.</small>
:::

- **Al revés.** `cuadrados-invertidos-sobre` es `cuadrados`, de la sección 3.5, con un acumulador:
  no deja ningún `cons` pendiente, pero `(1 2 3)` da `(9 4 1)`. La traza lo explica: el 1 entra
  primero en `hechos`, el 4 se pone delante del 1, y el 9, delante de los dos. El nombre lo dice,
  y el invariante también: el resultado es la lista de los cuadrados, invertida, delante de
  `hechos`.
- **La corrección inmediata no alcanza.** Si el problema es que el cuadrado queda adelante, se puede
  intentar ponerlo atrás, cambiando el orden de los argumentos de `cons`:
  `(cons hechos (* (car l) (car l)))`. El resultado se escribe `(((() . 1) . 4) . 9)`, y no es una
  lista: `list?` responde `#f`. Cada par tiene el acumulador en el car y el cuadrado en el cdr, y la
  cadena de cajas crece hacia abajo por los car:

  ```dot cajas
  digraph {
    p3 [label="<car> |<cdr> 9"]
    p2 [label="<car> |<cdr> 4"]
    p1 [label="<car> ⏚|<cdr> 1"]
    p3:car:c -> p2
    p2:car:c -> p1
  }
  ```

  Una lista encadena sus pares por el **cdr** y termina en `'()`; esta estructura los encadena por el
  car, y termina en un número. `cons` solo agrega adelante de una lista: para poner un elemento al
  final hace falta recorrerla, como hacía `con-ultimo` en la sección 3.3.
- **Primera salida: invertir al final.** `cuadrados-de-cola` invierte el resultado del acumulador:
  la lista queda en orden, a cambio de un segundo recorrido. El archivo usa `reverse`, la primitiva
  de R5RS que hace lo mismo que `invertida`. Las dos pasadas, la que eleva al cuadrado y la que
  invierte, hacen cada una un `cons` por elemento; `reversa`, la versión de la sección 3.3 con
  `con-ultimo`, recorre la lista otra vez por cada elemento. Cuánto cuesta cada una se cuenta en la
  sección 3.10.
- **Segunda salida: recorrer al revés.** Con `intervalo` se puede evitar la segunda pasada, porque
  los números se pueden generar en cualquier orden. `intervalo-invertido-sobre` sube de `m` a `n` y
  da `(5 4 3 2 1)`. `intervalo-sobre` baja de `n` a `m`: el primero que entra es `n`, que queda al
  fondo, y el último es `m`, que queda adelante. El invariante: el resultado es el intervalo de `m`
  a `n` delante de `hechos`. Con una lista, en cambio, no se puede empezar por el final: el único
  elemento al alcance es el primero.

Para probar una variante: escribir `pares-sobre`, que deja los pares de una lista con un acumulador,
y ver en qué orden salen; predecir `(intervalo-sobre 3 2 '(9))`.

El segundo ★ de la sección construye una lista con un candidato que avanza, como la búsqueda de
Goldbach de la sección 3.6. Una de sus dos llamadas recursivas está en cola, y la otra no:

::: ejercicio 3-7-02 Factores primos
★ **(2)** Escribir `factores-primos`, la lista de los factores primos de un natural `n` mayor que 0,
de menor a mayor y con repetición: `(factores-primos 315)` vale `(3 3 5 7)`. Usar un auxiliar,
`factores-desde`, que recibe además el candidato a divisor `d`: si `d` divide a `n`, es un factor, y
se sigue con el cociente y el mismo `d`; si no, se sigue con `n` y el candidato siguiente.

<small>Fuentes: L99-P35 (Ninety-Nine Lisp Problems, reescrito), UCO-P4-E7, TSPL-3.2-ej9,
DP-ej-entero-a-caracteres.</small>
:::

[Solución del ejercicio 3-7-02](./soluciones-3-7.md#ejercicio-3-7-02)

## El estado que pasa de mano en mano

La sección 1.9 presentó `aleatorio`, y la 2.4 mostró por qué es pura: `(aleatorio semilla n)`
devuelve un par `(k . siguiente-semilla)`, y la misma semilla da siempre el mismo par. Para sortear
de nuevo hay que usar la semilla que dejó el sorteo anterior. Visto desde esta sección, la semilla es
un acumulador: un estado que cada llamada recibe y que deja, actualizado, para la siguiente.

::: ejemplo 3-7-azar elegir elementos al azar con una semilla
<small>Fuentes: L99-P23 (Ninety-Nine Lisp Problems, reescrito), TYS-5.3-ej1, CS2500-S23-Lab8-8,
HtDP1e-ext-6, DP-ej-piedra-papel-tijera.</small>
:::

- **Un elemento.** `elegido-al-azar` sortea una posición entre 1 y el largo de la lista, con
  `aleatorio`, y devuelve el par del elemento de esa posición y la semilla que sigue. La función que
  usa el estado también lo devuelve: quien la llame decide qué hacer con la semilla nueva.
- **Varios elementos, sin repetir.** `elegidos-sobre` tiene **dos** acumuladores: `elegidos`, los
  elementos ya sorteados, y `semilla`, el estado del generador. En cada paso sortea una posición `k`,
  pone el elemento `k` en `elegidos` y sigue con la lista **sin** ese elemento, con `sin-el-k-esimo`
  del ejercicio 3-2-01; así ninguno sale dos veces. Su invariante: `elegidos` y `l`, juntos, tienen
  los elementos de la lista original. Al llegar a `n = 0`, devuelve el par de los elegidos y la
  última semilla. Es el problema 23 de L-99, que en su versión original usa un generador con efectos.
- **Encadenar.** El segundo sorteo del archivo recibe `(cdr primero)`, la semilla que dejó el
  primero, y por eso elige otros tres. Si recibiera 2026 otra vez, elegiría los mismos.
- **Por qué no `random`.** Muchos libros, como *Teach Yourself Scheme in Fixnum Days*, usan un
  `random` que no es de R5RS y da otro número en cada llamada: la misma expresión vale distinto cada
  vez, y eso rompe la transparencia referencial de la sección 2.3. Con la semilla explícita, un
  programa con azar se puede probar.
- **Datos para probar.** `numeros-al-azar` genera `n` números entre 0 y `tope - 1`, para probar una
  función con listas que no se escriben a mano. Es una recursión sobre el natural `n`, y **no** es
  de cola: la semilla baja por las llamadas y la lista se arma a la vuelta. Por eso cada llamada
  devuelve el par de la lista y la semilla, y la que la llamó separa las dos partes. La semilla
  también puede viajar en un proceso recursivo; lo que importa es que entre y salga de cada función.

Los valores concretos dependen del generador de la biblioteca del curso; lo que no cambia es que la
misma semilla da el mismo sorteo.

Para probar una variante: con la semilla 7, ¿qué elige `(elegidos-al-azar '(a b c) 3 7)`?; escribir
`tiradas`, `n` tiradas de un dado de seis caras, con la idea de `numeros-al-azar`.

::: haskell
En ML, la recursión de cola es la misma idea que en Scheme, y el compilador la convierte en un ciclo.
En OCaml, con coincidencia de patrones:

```ocaml
let rec largo_desde l n =
  match l with
  | [] -> n
  | _ :: resto -> largo_desde resto (n + 1)
```

En Haskell el resultado es distinto. Como evalúa de manera perezosa (las secciones 6.1 y 6.2 lo
explican), no calcula
`s + x` hasta que alguien necesita el valor:

```haskell
sumaDesde :: [Integer] -> Integer -> Integer
sumaDesde []     s = s
sumaDesde (x:xs) s = sumaDesde xs (s + x)

-- sumaDesde [5, 2, 7] 0 llega al final con s = ((0 + 5) + 2) + 7, sin sumar
```

Las llamadas están en cola, pero el acumulador guarda las sumas **pendientes**, y el espacio crece
como en el proceso recursivo. Para evitarlo, Haskell tiene `seq`, que obliga a calcular un valor
antes de seguir, y `foldl'`, una versión estricta del recorrido con acumulador. El acumulador
perezoso vuelve en la sección 6.4.
:::

## Lo que viene

La práctica tiene más acumuladores: el máximo y el mínimo en una sola pasada, el método de Horner
para leer un número desde su cifra más significativa, el problema de Josefo, las series que se suman
hasta que dos términos casi coinciden, los números perfectos con los divisores de la sección 3.6, y
la lotería y la permutación al azar de L-99. Varios ejercicios dan un procedimiento y preguntan qué
proceso genera.

La sección 3.8 usa listas para representar conjuntos. La 3.10 cuenta los pasos de cada proceso: los
`cons` de `invertida` frente a los de la reversa de la sección 3.3, y las llamadas de Fibonacci. El
capítulo 5 escribe una sola función para todos los recorridos con acumulador de esta sección, que
recibe la operación y el valor inicial.

Ejercicios de esta sección: [Práctica 3.7](./practica-3-7.md).
