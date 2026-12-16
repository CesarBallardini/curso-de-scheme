---
prev:
  text: "6.7 Recursión sin nombres"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-7
next:
  text: "Capítulo 7 — Rutas en un mapa"
  link: /parte-1/capitulo-07-rutas-en-un-mapa/
---

# 6.8 Prueba por inducción

Desde la sección 1.8, una función recursiva se escribe pensando una sola capa: se supone que la
llamada sobre el argumento más chico da el resultado correcto, y solo se decide qué hacer con él.
La sección 2.7 escribió esa confianza con ecuaciones para `suma-hasta`, y llegó a una frase: si la
fórmula vale para `n - 1`, vale para `n`; y vale para 0. Quedó pendiente por qué esa frase
**demuestra** que la fórmula vale para todos los naturales, y no solo para los que se probaron. Es el
**principio de inducción**, el tema de esta sección.

Verificar, las pruebas de cada ejercicio y las filas de las tablas comprueban casos: muchos, bien
elegidos, pero siempre una cantidad finita. Una demostración por inducción cubre **todos** los
naturales, o todas las listas, con dos razonamientos cortos. La sección la hace primero sobre los
naturales, con el factorial, y después sobre las listas, con `largo` y `mapeo`, que es la
**inducción estructural**. Los ejercicios demuestran propiedades de las funciones de los capítulos
3 a 5: listas, conjuntos, tablas, funciones de orden superior y flujos.

El enfoque es el del capítulo 2 de *Concrete Abstractions*, de Max Hailperin, Barbara Kaiser y
Karl Knight, que enseña la recursión y la inducción juntas; las propiedades vienen de *Functional
Programming: Practice and Theory*, de Bruce MacLennan. La sección supone la 1.8, el razonamiento
con ecuaciones de la 2.7 y las funciones sobre listas de las secciones 3.1 a 3.4 y 5.1; cada
ejercicio de la práctica dice qué otras secciones supone.

::: actividad Fichas de dominó
Una fila de fichas de dominó paradas, muy larga, cumple dos cosas: alguien empuja la primera, y las
fichas están tan cerca que, si cae una, cae la siguiente. ¿Caen todas? ¿Hace falta mirar cada ficha
para saberlo? ¿Qué pasa si nadie empuja la primera? ¿Y si en algún lugar hay un hueco más ancho que
una ficha?

En un cine a oscuras, una persona quiere saber en qué fila está. Le pregunta a la de adelante, suma
1 a la respuesta, y quien está en la primera fila responde 1 sin preguntar. ¿Por qué todas las
respuestas son correctas?
:::

## El principio de inducción

Las dos cosas que cumple la fila de fichas son las dos partes de una demostración por inducción.
Para demostrar que una propiedad $P$ vale para todo natural $n$:

1. **Caso base.** Se demuestra $P(0)$: la primera ficha cae.
2. **Paso inductivo.** Para un natural $n$ mayor que 0 cualquiera, se **supone** $P(n-1)$, que se
   llama la **hipótesis inductiva**, y con ella se demuestra $P(n)$: si cae una ficha, cae la
   siguiente.

La **conclusión** es que $P(n)$ vale para todo natural $n$. El caso base da $P(0)$; el paso, usado
con $n = 1$, da $P(1)$; usado otra vez, $P(2)$; y así hasta cualquier natural, en una cantidad
finita de pasos:

```mermaid
flowchart LR
  B(["caso base"])
  P0["$$P(0)$$"]
  P1["$$P(1)$$"]
  P2["$$P(2)$$"]
  P3["$$P(3)$$"]
  E["$$\cdots$$"]
  B --> P0
  P0 -->|paso| P1
  P1 -->|paso| P2
  P2 -->|paso| P3
  P3 -->|paso| E
```

El principio funciona porque los naturales se construyen así. Un natural es 0, o el sucesor de un
natural, y **solo** eso: cada natural se alcanza desde 0 sumando 1 una cantidad finita de veces. Es
una gramática con dos reglas, como la de las listas de la sección 3.1, y da a la vez dos cosas: la
plantilla de una recursión sobre un natural (un caso para 0 y otro que usa $n - 1$, como en la
sección 1.8) y el esquema de una demostración sobre él (un caso base y un paso). Por eso la
demostración de una propiedad de una función recursiva tiene la forma de la función: un caso por
cada rama de su `if`, y la hipótesis inductiva en el lugar de la llamada recursiva. La hipótesis
inductiva es la confianza de «pensar en una capa», escrita como suposición; el principio de
inducción es lo que la justifica.

Muchos libros escriben el paso de $n$ a $n + 1$: si vale $P(n)$, vale $P(n+1)$. Es lo mismo, con
otro nombre para el número. La sección usa $n - 1$ porque es la forma de las funciones del curso.

## Una demostración sobre los naturales

El factorial de la sección 1.8 promete calcular $n!$, el producto $1 \cdot 2 \cdots n$, con
$0! = 1$, el producto de ningún número. La promesa se demuestra por inducción sobre $n$. Las formas
del ejemplo comprueban cada paso con un caso, $n = 6$; la demostración, que viene después del
bloque, vale para todos.

::: ejemplo 6-8-naturales Inducción sobre los naturales
<small>Fuentes: L3-ej8, CA-2.2, CA-ej-cuadrado-por-induccion, PRE-4.2, TFP-ej-sin-bottom,
PLLC-ej-induccion-estructural, MIC-ej-origenes.</small>
:::

**La propiedad.** Para todo natural $n$, `(factorial n)` vale $n!$.

**Caso base.** Con $n = 0$, el `if` elige la primera rama, y `(factorial 0)` vale 1, que es $0!$.

**Paso inductivo.** Sea $n$ un natural mayor que 0, y se supone la hipótesis inductiva:
`(factorial (- n 1))` vale $(n-1)!$. Entonces:

$$
\begin{aligned}
\texttt{(factorial n)}
&= \texttt{(* n (factorial (- n 1)))} && \text{definición de factorial, porque } n \neq 0 \\
&= n \cdot (n-1)! && \text{hipótesis inductiva} \\
&= n \cdot (1 \cdot 2 \cdots (n-1)) = 1 \cdot 2 \cdots n && \text{aritmética} \\
&= n!
\end{aligned}
$$

**Conclusión.** Por el principio de inducción, `(factorial n)` vale $n!$ para todo natural $n$.

Cada renglón tiene su **justificación**: una definición, la hipótesis inductiva o la aritmética.
Es el razonamiento con ecuaciones de la sección 2.7, con una justificación nueva. Las formas del
ejemplo son los mismos renglones con $n = 6$: los cuatro dan 720.

- **Para qué argumentos vale.** La demostración dice algo de los naturales, y nada más.
  `(factorial -1)` llama a `(factorial -2)`, que llama a `(factorial -3)`, y no termina nunca: su
  valor es $\bot$, como en la sección 6.1. No contradice nada, porque $-1$ no se construye desde 0
  sumando 1.
- **La demostración también dice que termina.** El caso base no llama a nadie, y en el paso la
  llamada sobre $n - 1$ termina por la hipótesis inductiva, y después queda una multiplicación. Una
  propiedad demostrada por inducción incluye, sin decirlo, que la función termina en todo natural.
  Hace falta: con $\bot$ las ecuaciones dejan de valer. $e - e = 0$ es verdad para todo número $e$,
  pero `(- (factorial -1) (factorial -1))` no vale 0, porque no termina. El ejercicio 6-1-09 mostró
  una ecuación que, restando de los dos lados, «demostraba» $0 = 1$ con una función que no termina.
  Por eso las demostraciones de esta sección son sobre funciones **totales**, que terminan en todo su
  dominio.
- **La aritmética se da por buena.** El paso usa que `*` multiplica bien. Con los enteros exactos de
  Scheme es así, sin importar su tamaño; con decimales inexactos, $(0.1 + 0.2) + 0.3$ no es
  $0.1 + (0.2 + 0.3)$, y algunas igualdades de la aritmética dejan de valer.

**Un cuadrado hecho de sumas.** `cuadrado-por-sumas`, del ejemplo, calcula $n^2$ sumando el impar
$2n - 1$ al cuadrado de $n - 1$: $0, 1, 4, 9, 16\ldots$ Que lo calcula bien para todo natural se
demuestra igual. El caso base es `(cuadrado-por-sumas 0)`, que vale 0, que es $0^2$. En el paso, con
la hipótesis de que `(cuadrado-por-sumas (- n 1))` vale $(n-1)^2$:

$$
\begin{aligned}
\texttt{(cuadrado-por-sumas n)}
&= \texttt{(+ (cuadrado-por-sumas (- n 1)) (- (* 2 n) 1))} && \text{definición, porque } n \neq 0 \\
&= (n-1)^2 + 2n - 1 && \text{hipótesis inductiva} \\
&= n^2 - 2n + 1 + 2n - 1 = n^2 && \text{aritmética}
\end{aligned}
$$

La misma forma tienen el razonamiento de `producto-por-sumas` en la sección 2.6 y el de `suma-hasta`
en la sección 2.7: eran pasos inductivos, y con su caso base son demostraciones. El ejercicio 6-8-04
completa la de `producto-por-sumas`.

Para probar una variante: escribir la demostración para `suma-hasta`, con la fórmula de Gauss; y
cambiar el caso base de `cuadrado-por-sumas` a `(= n 1)`, con valor 1, y decir para qué naturales
vale entonces la demostración.

### La inducción puede empezar en otro número

Si el caso base es $P(5)$ y el paso vale para todo $n$ mayor que 5, la conclusión es que $P(n)$ vale
desde 5 en adelante: la fila de fichas empieza en la quinta. Así se demuestra, en la solución del
ejercicio 3-10-23, que $2^n > n^2$ desde $n = 5$: $2^5 = 32 > 25$, y si $2^{n-1} > (n-1)^2$, entonces
$2^n = 2 \cdot 2^{n-1} > 2(n-1)^2$, que es mayor o igual que $n^2$ cuando $n \ge 5$.

Hay también funciones que no bajan de a uno: `potencia-rapida`, de la sección 3.10, se llama con la
mitad del exponente, y una que baja de a dos, con $n - 2$. Para ellas sirve la **inducción
completa**: en el paso, la hipótesis supone la propiedad para **todos** los naturales menores que
$n$, no solo para $n - 1$. Vale por la misma razón: cuando cae la ficha $n$, ya cayeron todas las
anteriores. El ejercicio 6-8-17 muestra qué pasa cuando una función baja de a dos y el caso base no
alcanza.

### Las demostraciones guiadas

Los ejercicios de esta sección son **demostraciones guiadas**, hechas con las tablas de los
capítulos anteriores. Cada uno trae:

- **Un contexto** con las definiciones que usa la demostración, copiadas de su sección, y unos
  **testigos**: valores concretos para las letras de la prueba, como `n` o `x`, `r` y `b`.
- **Una tabla por parte de la demostración** (el caso base y el paso), con una igualdad por fila.
  Para cada una se elige su justificación en un menú, siempre el mismo: la definición de cada
  función que aparece, «hipótesis inductiva», «propiedad ya probada», «aritmética» o **«no
  vale»**. Algunas filas son falsas a propósito, o usan lo que se quiere demostrar: van con «no
  vale».
- **Huecos para escribir**: una expresión de la demostración, como lo que queda después de aplicar
  la hipótesis inductiva. Verificar evalúa la expresión con los testigos y la compara con la de la
  solución; no ve cómo está escrita, solo cuánto vale.
- **Una fila final** que comprueba la propiedad en muchos casos: cien naturales o doscientas listas
  al azar. Su respuesta es `#t`, y la solución explica por qué ese `#t` no demuestra nada.

La solución trae la demostración completa, escrita, como las de esta página.

::: predecir 6-8-02 La suma de las potencias de 2
★ **(2)** Demostrar por inducción sobre $n$ que la función del contexto suma las potencias de 2 de
$2^0$ a $2^n$ en una fórmula cerrada: $2^0 + 2^1 + \cdots + 2^n = 2^{n+1} - 1$. En las dos primeras
tablas, elegir la justificación de cada igualdad, o «no vale». En la tercera, escribir con los
testigos las expresiones que se piden.

<small>Fuentes: L3-ej7, TAPL-2.4-induccion, TAPL-3.3-induccion.</small>
:::

[Solución del ejercicio 6-8-02](./soluciones-6-8.md#ejercicio-6-8-02)

## Probar no es demostrar

La forma de `vale-hasta?` del ejemplo comprueba que `cuadrado-por-sumas` da $k^2$ para cada natural
$k$ de 0 a 200, y responde `#t`. Es una buena señal, y no es una demostración: dice algo de 201
naturales, y hay infinitos. Las últimas formas del ejemplo muestran por qué la diferencia importa.
La expresión $k^2 + k + 41$, que estudió Leonhard Euler, da un número primo para $k = 0, 1, 2$,
y para cada natural hasta 39: cuarenta casos, y ninguno falla. Para $k = 40$ da $1681$, que es
$41 \cdot 41$.

Las pruebas de Verificar son como `vale-hasta?`: encuentran muchos errores, pero cuando pasan no
dicen que no haya otro. El ejercicio 4-1-40 ya había mostrado un registro con un error que algunos
ejemplos no descubren. Una demostración, en cambio, no depende de qué casos se elijan: el paso
inductivo vale para cualquier $n$, y por eso vale para todos. La fila final de cada demostración
guiada compara los dos lados de la propiedad en muchos casos; si da `#f`, hay un error en la
propiedad o en la función, y no vale la pena empezar a demostrar.

## Inducción sobre listas

Una lista es `'()`, o el `cons` de un valor y una lista, y **solo** eso: cada lista se arma desde
`'()` con una cantidad finita de `cons` (sección 3.1). Es la gramática de los naturales con una carga
en cada paso, y su principio de inducción tiene la misma forma. Para demostrar que una propiedad $P$
vale para toda lista:

1. **Caso base.** Se demuestra $P$ para `'()`.
2. **Paso inductivo.** Para un valor `x` y una lista `r` cualesquiera, se supone $P$ para `r`, la
   hipótesis inductiva, y se demuestra $P$ para `(cons x r)`.

Se llama **inducción estructural**, porque sigue la estructura del dato: un caso por cada regla de
la gramática, y una hipótesis por cada parte que es del mismo tipo. Los flujos de la sección 6.3 no
entran: no se arman con una cantidad finita de pasos, y una propiedad demostrada así no dice nada
de ellos.

::: ejemplo 6-8-listas Inducción sobre listas: largo y mapeo
<small>Fuentes: L13-ej1, ML-2.26, ML-6.17.</small>
:::

**`mapeo` conserva el largo.** Para toda función `f` y toda lista `l`,
`(largo (mapeo f l))` es igual a `(largo l)`. La demostración es por inducción sobre `l`; `f` queda
fija. En el caso base, los dos lados valen 0:

```scheme sin-ejecutar
(largo (mapeo f '()))
= (largo '())                    ; definición de mapeo
```

En el paso, la lista es `(cons x r)`, y la hipótesis inductiva dice que
`(largo (mapeo f r))` es igual a `(largo r)`:

```scheme sin-ejecutar
(largo (mapeo f (cons x r)))
= (largo (cons (f x) (mapeo f r)))   ; definición de mapeo
= (+ 1 (largo (mapeo f r)))          ; definición de largo
= (+ 1 (largo r))                    ; hipótesis inductiva
= (largo (cons x r))                 ; definición de largo, de derecha a izquierda
```

Las formas de la parte 2 del ejemplo son estos mismos renglones, con `x` igual a 3 y `r` igual a
`(1 4)`: todas valen 3. Algunos detalles:

- **Una definición, aplicada a una expresión.** La definición de `mapeo` dice qué vale
  `(mapeo f l)` cuando `l` es un `cons`; aquí `l` es `(cons x r)`, y su `car` es `x` y su `cdr` es
  `r`, por las leyes de los pares de la sección 2.7. No hace falta saber qué son `x` y `r`.
- **De derecha a izquierda.** Una ecuación se usa en los dos sentidos. El último renglón lee la
  definición de `largo` al revés: `(+ 1 (largo r))` es lo que vale `(largo (cons x r))`.
- **El paso necesita a `f`.** Si `f` no termina con algún elemento, `(mapeo f l)` tampoco: la
  propiedad vale para las `f` que terminan con los elementos de la lista, como dijo el factorial.

**`largo` cuenta los elementos.** Una lista escrita con $n$ elementos, `(list x1 … xn)`, tiene largo
$n$. Aquí la inducción es sobre el natural $n$, y la lista acompaña: con $n = 0$, `(list)` es `'()`, y
su largo es 0. Con $n$ mayor que 0, `(list x1 … xn)` es `(cons x1 (list x2 … xn))`, la segunda
lista tiene $n - 1$ elementos, y por la hipótesis su largo es $n - 1$; la definición de `largo` suma
1, y da $n$. Inducción sobre los naturales e inducción sobre las listas son la misma idea: `largo`
lleva cada lista a su natural, olvidando los elementos.

**`mapeo` hace lo que promete.** `(mapeo f (list x1 … xn))` es `(list (f x1) … (f xn))`: las imágenes,
en el mismo orden. La demostración es como la anterior; la parte 3 del ejemplo la comprueba en un
caso.

**Dos ecuaciones alcanzan.** Todo lo que se usó de `mapeo` son sus dos ecuaciones: qué vale con
`'()` y qué vale con un `cons`. `mapeo-por-plegado`, la parte 4 del ejemplo, está hecha con
`plegar-derecha` de la sección 5.6 y no se parece a `mapeo`, pero cumple las mismas dos ecuaciones.
Por inducción sobre la lista, las dos dan lo mismo en toda lista: en `'()` las dos valen `'()`, y si
coinciden en `r`, las dos ponen `(f x)` delante del mismo resultado. MacLennan lo dice así: un
prototipo que cumple las ecuaciones de su arquetipo es correcto. Las versiones de `mapeo` de la
sección 5.8 se justifican igual.

Para probar una variante: demostrar que `(largo (filtrar p l))` no supera `(largo l)`, con `filtrar`
de la sección 5.4; en el paso hay dos casos, según `(p x)`.

::: predecir 6-8-01 La longitud de una concatenación
★ **(2)** Demostrar por inducción sobre la lista `a` que, para todas las listas `a` y `b`,
`(largo (concatenada a b))` es igual a `(+ (largo a) (largo b))`, con `concatenada` de la sección
3.3. En la primera tabla, decir qué parte de la demostración es cada afirmación; en las dos
siguientes, elegir la justificación de cada igualdad, o «no vale». Después, escribir con los
testigos las expresiones que se piden; la última pregunta dónde quedan los elementos de `b` en la
concatenación.

<small>Fuente: ML-3.16.</small>
:::

[Solución del ejercicio 6-8-01](./soluciones-6-8.md#ejercicio-6-8-01)

## Cuando la demostración se traba

A veces la inducción no avanza, y hay tres razones posibles.

**La propiedad es falsa.** Si en el paso aparece una igualdad que no se puede justificar, puede ser
que la función esté mal, o que la propiedad sea más fuerte de lo que la función cumple. El ejercicio
6-8-17 trae un cuadrado que se llama con $n - 2$: la demostración se traba en un paso, y una fila
muestra la entrada que lo hace fallar. Por eso conviene probar en muchos casos **antes** de
demostrar.

**La propiedad es demasiado específica.** `producto-por-factorial`, de la sección 3.7, calcula
$a \cdot k!$ con un acumulador, y el factorial es `(producto-por-factorial 1 n)`. Se quiere demostrar
que `(producto-por-factorial 1 n)` es $n!$. El paso no sale:

```scheme sin-ejecutar
(producto-por-factorial 1 n)
= (producto-por-factorial (* 1 n) (- n 1))   ; definición, porque n no es 0
```

La hipótesis inductiva habla de `(producto-por-factorial 1 (- n 1))`, con acumulador 1, y la
llamada tiene acumulador `n`: no se puede usar. La salida es demostrar **más**: para todo natural
$k$ y **todo** número $a$, `(producto-por-factorial a k)` vale $a \cdot k!$. Es el invariante de la
sección 3.7. Con $k = 0$ vale `a`, que es $a \cdot 0!$. En el paso, la hipótesis vale para
cualquier acumulador, también para $a \cdot k$:

$$
\begin{aligned}
\texttt{(producto-por-factorial a k)}
&= \texttt{(producto-por-factorial (* a k) (- k 1))} && \text{definición, porque } k \neq 0 \\
&= (a \cdot k) \cdot (k-1)! && \text{hipótesis inductiva, con } a \cdot k \\
&= a \cdot k! && \text{aritmética}
\end{aligned}
$$

Con $a = 1$ queda $1 \cdot n! = n!$, lo que se quería. Generalizar el enunciado es la manera
habitual de demostrar funciones con acumuladores: los ejercicios 6-8-19, 6-8-23 y 6-8-41 lo hacen.

**La propiedad es demasiado débil.** Al revés, una cota floja puede no alcanzar para el paso, y una
más ajustada, sí: la hipótesis más fuerte da más para usar. El ejercicio 6-8-46 lo muestra con la
cantidad de multiplicaciones de una potencia.

## Otras estructuras

La inducción estructural sirve para cualquier dato definido por una gramática: un caso por cada
regla, y una hipótesis por cada parte del mismo tipo.

- **Árboles binarios** (sección 4.2): el caso base es el árbol vacío, y en el paso hay **dos**
  hipótesis, una por cada hijo, como las dos llamadas recursivas de la plantilla. Así se demuestran
  la cantidad de nodos de un árbol completo (ejercicio 6-8-21) y una propiedad de los árboles
  rojinegros (6-8-51).
- **Términos del cálculo lambda** (sección 6.4): tres casos, variable, abstracción y aplicación, con
  una hipótesis para el cuerpo y dos para la aplicación. Así se demuestra que las variables libres
  de un término no son más que sus nodos (ejercicio 6-8-50).
- **Dos listas a la vez.** `mezcla`, de la sección 3.6, a veces achica una lista y a veces la otra.
  La inducción va sobre un natural, la suma de los dos largos, que baja en cada llamada (ejercicio
  6-8-14).
- **Flujos.** No tienen caso base, pero dos flujos son iguales si coinciden elemento por elemento,
  y eso se demuestra por inducción sobre la **posición** (ejercicios 6-8-34 y 6-8-44).
- **Una medida que decrece.** Cuando el argumento no se achica en la estructura, se busca un
  natural que sí baje en cada llamada. Así se demuestra que una función termina (ejercicio 6-8-48).

::: haskell
**Razonamiento ecuacional.** En Haskell, una función se define con ecuaciones sobre la forma del
dato, y una demostración usa esas ecuaciones tal cual. `[]` es la lista vacía, `x:xs` es el `cons`
de `x` y `xs`, y `++` es la concatenación:

```haskell
length :: [a] -> Int
length []     = 0                    -- (1)
length (x:xs) = 1 + length xs        -- (2)

(++) :: [a] -> [a] -> [a]
[]     ++ ys = ys                    -- (3)
(x:xs) ++ ys = x : (xs ++ ys)        -- (4)

-- El paso de la demostración del ejercicio 6-8-01:
--   length ((x:xs) ++ ys)
-- = length (x : (xs ++ ys))           por (4)
-- = 1 + length (xs ++ ys)             por (2)
-- = 1 + (length xs + length ys)       hipótesis inductiva
-- = (1 + length xs) + length ys       aritmética
-- = length (x:xs) + length ys         por (2), de derecha a izquierda
```

Los libros de Richard Bird y de Graham Hutton escriben así programas enteros, transformando una
definición clara en una eficiente con pasos justificados. Una diferencia con Scheme: como Haskell es
perezoso (sección 6.2), sus listas pueden ser infinitas o parciales, con $\bot$ en el lugar del resto,
y una demostración que tenga que cubrirlas necesita un caso más, para $\bot$.
:::

## Lo que viene

Con esta sección termina el recorrido del capítulo: el orden de evaluación, las promesas y los
flujos, el cálculo lambda con sus datos y su recursión sin nombres, y la manera de demostrar que un
programa hace lo que promete. Las ideas tienen una historia común. Alonzo Church propuso el cálculo
lambda en la década de 1930, y Alan Turing mostró que calcula lo mismo que sus máquinas. John
McCarthy tomó la notación λ para Lisp, en 1958, y Peter Landin describió en 1966 un lenguaje, ISWIM,
que era cálculo lambda con azúcar sintáctica; de él descienden ML, Miranda y Haskell, y Scheme lo
siguió de cerca desde 1975. Los proyectos de los capítulos 7 a 10 usan todo lo de la Parte I; el del
capítulo 9, un reductor del cálculo lambda, recorre los términos con la misma recursión
estructural que esta sección convierte en demostraciones.

Ejercicios de esta sección: [Práctica 6.8](./practica-6-8.md).
