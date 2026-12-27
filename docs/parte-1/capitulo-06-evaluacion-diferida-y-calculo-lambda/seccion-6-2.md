---
prev:
  text: "6.1 Orden de evaluación"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-1
next:
  text: "6.3 Flujos y listas infinitas"
  link: /parte-1/capitulo-06-evaluacion-diferida-y-calculo-lambda/seccion-6-3
---

# 6.2 Evaluación diferida

La sección 6.1 terminó con una tercera manera de pasar un argumento: sin calcularlo, como en orden
normal, pero calculándolo **una sola vez**, la primera vez que hace falta, y compartiendo el valor
entre todas sus copias. Es la evaluación **perezosa**, o **por necesidad**. Scheme evalúa en orden
aplicativo, pero deja escribir la evaluación perezosa a mano, donde hace falta, con las dos formas
que la sección 1.9 presentó: `delay` arma una **promesa**, y `force` la cumple.

Las formas no son nuevas; esta sección muestra para qué sirven. Primero, para nombrar un cálculo
sin hacerlo, y no hacerlo nunca si nadie lo pide. Segundo, para definir datos **a partir de sí
mismos**, como los naturales: «0, seguido de los sucesores de los naturales». Con evaluación
ansiosa esa definición no tiene valor; con promesas, es una lista infinita de la que se calcula
solo lo que se mira. Tercero, para no repetir trabajo: un procedimiento sin argumentos también
demora un cálculo, pero lo rehace cada vez que se lo llama, y la diferencia, que no se ve en el
valor, se ve en el costo. El recorrido sigue las secciones 7.6 y 7.7 de *Functional Programming:
Practice and Theory*, de Bruce MacLennan.

::: actividad Antes de empezar
`(define p (delay (/ 1 0)))` define una promesa de dividir por cero. Predecir si la definición da
error, y qué da `(force p)`. Después, predecir qué pasa con `(define unos (cons 1 (delay unos)))`:
¿se puede usar `unos` dentro de su propia definición? ¿Cuál sería el segundo elemento de esa lista,
y el tercero?
:::

## Promesas

`(delay E)` es una **forma especial**: no calcula `E`, y devuelve una promesa que recuerda la
expresión y el entorno donde se escribió. Tiene que ser una forma especial, por lo que mostró la
sección 6.1: un procedimiento calcularía su argumento antes de entrar. `(force P)` es un
procedimiento común: recibe la promesa, calcula su expresión, **guarda el valor** dentro de la
promesa y lo devuelve. Un `force` posterior de la misma promesa devuelve el valor guardado, sin
calcular nada.

::: ejemplo 6-2-promesas delay y force
<small>Fuentes: ML-7-ej9, UNAM-P5-L, TFP-ej-codata.</small>
:::

- **Armar no es calcular.** `(delay (factorial 1000))` responde enseguida: el factorial de mil, un
  número de 2568 cifras, no se calcula hasta el primer `force`. El ejemplo cuenta sus cifras en
  lugar de mostrarlo, con `number->string` y `string-length`. El segundo `force` responde lo mismo,
  y ya no multiplica nada.
- **Cómo se escribe una promesa.** La forma `enorme`, sola, tiene por valor la promesa. El sitio la
  escribe `#<<promise>>`, y Racket, `#<promise>`; ninguno de los dos muestra si ya se cumplió, ni
  qué calcula. Por eso las líneas del ejemplo que valen una promesa no llevan `; ⇒`, y en las
  tablas de los ejercicios el valor de una promesa se responde con la palabra `promesa`, como un
  procedimiento se responde `procedimiento`.
- **Una promesa es un valor.** Se nombra, se guarda en una lista y se pasa a un procedimiento.
  `agenda` es una lista de tres elementos, el del medio una promesa de dividir por cero: se puede
  pedir su `car` y su largo sin ningún error. El error aparece cuando alguien la fuerza.
- **Una lista que se contiene.** `(define unos (cons 1 (delay unos)))` usa `unos` dentro de su
  propia definición, y funciona: el `delay` no mira `unos` al armar el par, y cuando alguien
  fuerza la promesa, `define` ya le dio nombre. El segundo elemento es el `car` de la cola,
  `(car (force (cdr unos)))`, y vale 1; el tercero, también. Forzar la cola devuelve el mismo par:
  `(eq? (force (cdr unos)) unos)` es `#t`. Es una lista infinita hecha con un solo par.
- **Lo mismo con `lambda`.** MacLennan llega a las promesas desde una regla que cumplen casi todos
  los lenguajes: el cuerpo de una función no se calcula hasta que se la llama. Por eso
  `(lambda () E)`, un procedimiento sin argumentos de la sección 5.8, también demora `E`, y
  llamarlo, `((lambda () E))`, la calcula. `unos-con-lambda` es la misma lista infinita, con una
  `lambda` en lugar del `delay`. La diferencia es que la `lambda` no guarda nada: cada llamada
  calcula de nuevo. Esa diferencia es el tema de la última parte de la sección.

Para probar una variante: cambiar `(factorial 1000)` por `(factorial 5000)` y comparar el tiempo
del primer `force` con el del segundo; armar `dos-tres`, un par cuyo `car` es 2 y cuya cola es la
promesa de un par cuyo `car` es 3 y cuya cola es la promesa de `dos-tres`, y pedir sus primeros
elementos.

Un par cuya cola es una promesa se dibuja con la promesa como una caja de borde punteado. Antes de
forzarla, la caja guarda la expresión, sin calcular; `(define par (cons 1 (delay (* 6 7))))` es:

```dot cajas
digraph {
  { rank=same; p d }
  p [label="<car> 1|<cdr> "]
  d [shape=box, style=dashed, label="sin calcular: (* 6 7)"]
  p:cdr:c -> d
}
```

Después de `(force (cdr par))`, la misma caja guarda el valor, y los `force` siguientes lo leen de
ahí:

```dot cajas
digraph {
  { rank=same; p d }
  p [label="<car> 1|<cdr> "]
  d [shape=box, style=dashed, label="cumplida: 42"]
  p:cdr:c -> d
}
```

El cambio de la caja es una asignación, que la Parte II enseña a escribir. Desde el programa, sin
embargo, no se ve: la promesa vale lo mismo antes y después, y nada en la Parte I puede preguntar
si ya se cumplió. *The Scheme Programming Language* escribe una promesa así, con una variable que
se modifica y un mensaje que se imprime la primera vez; aquí basta con `delay` y `force`, que hacen
lo mismo.

Racket trae un lenguaje entero que evalúa así, `#lang lazy`: en él, cada argumento y cada
definición son promesas, y `(define enorme (factorial 1000))` no calcula nada hasta que algo use el
valor. Es la evaluación de Haskell con la sintaxis de Scheme. El curso sigue en R5RS, donde la
demora se escribe a mano, en el lugar justo.

## Datos definidos a partir de sí mismos

Los naturales cumplen una ecuación: si a cada uno se le suma 1, se obtienen los naturales sin el
primero. Agregando el 0 adelante, la ecuación se convierte en una definición:

$$
\mathit{naturales} = 0 : \mathit{map}\ \mathit{sucesor}\ \mathit{naturales}
$$

donde $a : s$ es la lista que empieza con $a$ y sigue con $s$. Es una definición **recursiva de un
dato**, no de una función: el lado derecho usa lo que se está definiendo. Falta saber si tiene sentido. MacLennan
lo decide calculando el segundo natural de dos maneras. Con evaluación **perezosa**, que reemplaza
`naturales` por su definición solo cuando no hay otro modo de avanzar:

$$
\begin{aligned}
\mathit{primero}\,(\mathit{resto}\ \mathit{naturales})
  &= \mathit{primero}\,(\mathit{resto}\,(0 : \mathit{map}\ \mathit{sucesor}\ \mathit{naturales})) \\
  &= \mathit{primero}\,(\mathit{map}\ \mathit{sucesor}\ \mathit{naturales}) \\
  &= \mathit{primero}\,(\mathit{map}\ \mathit{sucesor}\,(0 : \mathit{map}\ \mathit{sucesor}\ \mathit{naturales})) \\
  &= \mathit{primero}\,(1 : \mathit{map}\ \mathit{sucesor}\,(\mathit{map}\ \mathit{sucesor}\ \mathit{naturales})) \\
  &= 1
\end{aligned}
$$

Con evaluación **ansiosa**, que reemplaza `naturales` por su definición cada vez que puede, la lista
crece sin fin y el `primero` no llega a aplicarse nunca:

$$
\mathit{naturales} = 0 : \mathit{map}\ \mathit{sucesor}\,(0 : \mathit{map}\ \mathit{sucesor}\,(0 : \cdots)) \Rightarrow \bot
$$

No es una contradicción con la sección 2.2: los dos órdenes dan el mismo valor **cuando los dos lo
dan**, y aquí el ansioso no da ninguno. En Scheme, la lista perezosa se escribe con una promesa en
cada cola.

::: ejemplo 6-2-naturales-perezosos Datos definidos por recursión
<small>Fuentes: ML-7-ej5, FRBA-M4c, MIC-ej-objetos-infinitos.</small>
:::

- **`cola`.** El resto de una lista cuyo `cdr` es una promesa se obtiene forzándola:
  `(force (cdr s))`. Darle un nombre ahorra escribirlo cada vez; la sección 6.3 lo usa con todos
  los flujos.
- **`mapa-flujo`.** Hace lo que `map`, pero solo con el primer elemento: el resto queda prometido,
  `(delay (mapa-flujo f (cola s)))`. No tiene caso base, porque la lista no tiene fin, y aun así
  `mapa-flujo` termina siempre: la llamada recursiva queda dentro del `delay`, y cada llamada hace
  una sola aplicación de `f`.
- **La definición.** `naturales` es la ecuación de arriba, con `cons` en lugar de $:$ y una promesa
  en la cola. Pedir el segundo elemento fuerza la cola, que calcula `(mapa-flujo sucesor naturales)`:
  un par cuyo `car` es `(sucesor 0)`, 1, y cuya cola es otra promesa. Pedir el tercero fuerza esa
  promesa, que aplica `sucesor` al segundo, y así. Cada elemento sale del anterior.
- **`primeros`.** Copia los primeros `n` elementos en una lista común, que el intérprete escribe
  entera: `(primeros 6 naturales)` es `(0 1 2 3 4 5)`. Con ella se comprueba la ecuación: el resto
  de los naturales y su mapa con `sucesor` empiezan igual. `primeros` se detiene por `n`, no por el
  final de la lista, que no existe.
- **Otras listas con la misma forma.** Los pares empiezan en 0 y siguen con los pares más 2; las
  potencias de 2, en 1 y siguen con las potencias por 2. Cada una se define en una línea, sin decir
  dónde termina.
- **La versión ansiosa.** `naturales-ansiosos` es la misma ecuación con `map` y sin promesas,
  escrita como procedimiento sin argumentos: definirla no calcula nada, pero llamarla no termina.
  Para dar su primer elemento, `cons` necesita su segundo argumento, que es el `map` de la lista
  entera, y para eso hay que llamar otra vez a `naturales-ansiosos`, y así sin fin. Cada llamada
  deja un `cons` pendiente, y el bloque que sigue no termina: el sitio lo corta a los pocos
  segundos, cuando se acaba la memoria de la pila, con un error interno (`SchemeTrap`).
  Si tarda, se corta con **Detener**.

  ```scheme
  (define (sucesor n)
    (+ n 1))

  (define (naturales-ansiosos)
    (cons 0 (map sucesor (naturales-ansiosos))))

  (car (naturales-ansiosos))
  ```

  Se escribe `(car (naturales-ansiosos))` $\Rightarrow \bot$, aunque el primer elemento, 0, esté
  escrito en la definición, y en las tablas se responde `no-termina`. Escrita como dato, sin la
  `lambda`, la definición ni siquiera llega a empezar:
  `(define naturales-ansiosos (cons 0 (map sucesor naturales-ansiosos)))` da el error de una
  variable que todavía no está definida, porque `define` calcula el lado derecho antes de dar el
  nombre.

Para probar una variante: definir `impares` con la misma forma; definir `potencias-de-3`, y pedir
sus primeros diez elementos; escribir `elemento`, que da el elemento `n` contando desde 0, con
`cola`.

La ventaja va más allá de la lista infinita. Con `primeros`, el programa que **genera** los
elementos no sabe cuántos se van a usar, y el que los **usa** no sabe cómo se generan: cada uno se
escribe solo, y se pegan con una composición. John Hughes, en «Why Functional Programming
Matters», cuenta esa separación como la razón principal de la evaluación perezosa: el generador
puede ser infinito porque el que corta es otro. Sin promesas, el generador tendría que recibir la
condición de corte y mezclarla con su propio trabajo.

::: predecir 6-2-01 Diferir la lista entera o cada elemento
★ **(2)** El bloque demora la lista `(1 2 (/ 6 0) 4)` de tres maneras: `entera`, con una sola
promesa para toda la lista; `por-colas`, con una promesa en cada resto, como `naturales`; y
`por-elementos`, una lista común cuyos elementos son promesas. También define `cola`. Predecir el
valor de cada expresión de la primera tabla (un valor, `error` o `promesa`), y decidir de qué
manera de demorar habla cada frase de la segunda.

<small>Fuentes: 61A-L11.3, WFM-ej-pegar-programas, WFM-ej-pereza-y-efectos, WFM-ej-podar,
DP-Q2.3-5, DP-ej-control-de-evaluacion, DP-Q7.1-6.</small>
:::

[Solución del ejercicio 6-2-01](./soluciones-6-2.md#ejercicio-6-2-01)

## Una promesa se cumple una vez

Una `lambda` sin argumentos y una promesa demoran igual, y dan los mismos valores. Lo que cambia es
cuántas veces se hace cada cálculo. Con expresiones que se usan una sola vez, da lo mismo; con una
lista definida a partir de sí misma, en la que cada elemento sale de los anteriores, la diferencia
es enorme. El ejemplo de MacLennan es la sucesión de Fibonacci: empieza con 0 y 1, y cada elemento
siguiente es la suma de los dos anteriores. Como ecuación entre listas infinitas, la sucesión es 0,
seguido de 1, seguido de la suma, elemento a elemento, de la sucesión y de su resto:

| Posición | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|---|
| sucesión | 0 | 1 | 1 | 2 | 3 | 5 | 8 |
| resto | 1 | 1 | 2 | 3 | 5 | 8 | 13 |
| suma | 1 | 2 | 3 | 5 | 8 | 13 | 21 |

La fila «suma» es la sucesión desde la posición 2. El ejemplo la escribe dos veces: con
procedimientos sin argumentos en las colas, y con promesas.

::: ejemplo 6-2-una-sola-vez Una promesa se cumple una vez
<small>Fuentes: ML-7-ej11, TSPL-2.9-ej7, CBN-1-compartir, MIC-ej-evaluacion-perezosa.</small>
:::

- **`sumar-sin-memoria`.** Recibe dos listas infinitas y devuelve la de sus sumas: el primer par
  suma los primeros, y su cola es un procedimiento que, cuando se lo llama, suma los restos.
  `fibonacci-sin-memoria` es la tabla de arriba: 0, 1, y la suma de la sucesión con su resto.
- **`sumar-flujos` y `fibonacci`.** El mismo programa, palabra por palabra, con `delay` en lugar de
  `(lambda () …)` y `cola` (un `force`) en lugar de la llamada. `elemento` y `elemento-sin-memoria`
  recorren la lista hasta la posición pedida, contando desde 0.
- **El mismo valor.** Las dos versiones dan 8 en la posición 6 y 55 en la 10. La de promesas da
  también el elemento 100, un número de 21 cifras, en un instante.
- **Lo que pasa sin memoria.** Para llegar a la posición $k$, `elemento-sin-memoria` llama al
  procedimiento de la cola del par $k-1$. Ese procedimiento recuerda los dos pares que sumó, y para
  sumar sus restos los vuelve a producir **desde cero**: el par $k-2$ y el par $k-1$, cada uno con
  todo su trabajo. Si $T(k)$ es la cantidad de sumas que hace producir el par $k$, entonces
  $T(k) = T(k-1) + T(k-2) + 1$: la misma ecuación que Fibonacci. El costo crece como la sucesión que
  calcula, que se multiplica por 1,6 en cada paso.
- **Lo que pasa con promesas.** La cola del par $k-1$ es una promesa. La primera vez que el
  recorrido la fuerza, hace una suma con los dos pares anteriores, que ya están calculados porque
  sus promesas se cumplieron antes, y guarda el par. Cada posición cuesta una suma, una sola vez.

La tabla cuenta las sumas de cada pedido. No sale de un contador, porque un programa sin efectos no
puede contar su propio trabajo: sale de seguir el código, como en el ejercicio 6-2-04, que la
construye paso a paso.

| Pedido | Sin memoria | Con promesas |
|---|---|---|
| el elemento 6 | 26 sumas | 5 sumas |
| el elemento 10 | 221 sumas | 9 sumas |
| el elemento 20 | 28 635 sumas | 19 sumas |
| el elemento 30 | 3 524 546 sumas | 29 sumas |

El bloque que sigue pide el elemento 30 sin memoria: tarda unos diez segundos, según la computadora.
No es un cálculo que no termine: termina, y da 832040. Con promesas, la misma posición sale al
instante, y la posición 1000 también.

```scheme
(define (sumar-sin-memoria a b)
  (cons (+ (car a) (car b))
        (lambda () (sumar-sin-memoria ((cdr a)) ((cdr b))))))

(define fibonacci-sin-memoria
  (cons 0 (lambda ()
            (cons 1 (lambda ()
                      (sumar-sin-memoria fibonacci-sin-memoria
                                         ((cdr fibonacci-sin-memoria))))))))

(define (elemento-sin-memoria s n)
  (if (= n 0)
      (car s)
      (elemento-sin-memoria ((cdr s)) (- n 1))))

(elemento-sin-memoria fibonacci-sin-memoria 30)
```

**Por qué se puede guardar el valor.** Que `force` devuelva la segunda vez lo que calculó la
primera es correcto por la transparencia referencial de la sección 2.3: una expresión vale siempre
lo mismo en el mismo entorno, así que calcularla otra vez no puede dar otra cosa. Es el árbol que
se vuelve grafo de esa sección: las copias de una expresión pasan a ser un solo nodo, y el primero
que pide el valor lo calcula para todos. Con efectos no sería así. Si la expresión imprimiera algo
o cambiara una variable, guardar su valor cambiaría lo que hace el programa: es una de las razones
por las que los lenguajes perezosos, como Haskell, no admiten efectos en cualquier lugar del programa.

**Las tres maneras de la sección 6.1.** `cuadrado-por-nombre` recibe su argumento como un
procedimiento sin argumentos y lo llama dos veces: la suma se hace dos veces, como en orden
normal. `cuadrado-por-necesidad` recibe una promesa y la fuerza dos veces: la suma se hace una
sola. El valor, 25, es el mismo. Compartir también falla en un caso más escondido: si una expresión
se escribe **una** vez, pero dentro de una `lambda` que se llama muchas, se calcula en cada
llamada. `(lambda (x) (+ x (factorial 1000)))` multiplica mil números cada vez que se la llama;
`(let ((p (delay (factorial 1000)))) (lambda (x) (+ x (force p))))` los multiplica una sola vez,
la primera.

Para probar una variante: pedir `(elemento fibonacci 1000)`; definir `lucas`, que empieza con 2 y 1
y sigue con la misma suma, y pedir su elemento 50 con promesas; pedir el elemento 25 sin memoria y
comparar su tiempo con el del 30.

**La ecuación de `mapeo`, tal como se escribe.** La sección 5.8 escribió `mapeo` como una ecuación
entre funciones, y tuvo que envolver `(mapeo f)` en una `lambda`, porque el orden aplicativo lo
calculaba antes de tiempo. Con una promesa, la ecuación se escribe tal cual, y el producto directo
fuerza la función del resto solo cuando hay un resto que transformar:

```scheme
(define (condicional p f g)
  (lambda (x)
    (if (p x)
        (f x)
        (g x))))

(define (identidad x)
  x)

(define (producto-directo-de-pares f g-prometida)
  (lambda (par)
    (cons (f (car par)) ((force g-prometida) (cdr par)))))

(define (mapeo f)
  (condicional null?
               identidad
               (producto-directo-de-pares f (delay (mapeo f)))))

((mapeo (lambda (n) (* n n))) '(1 2 3 4))
```

`(delay (mapeo f))` no llama a `mapeo`: arma la promesa, y la definición termina. Al transformar una
lista de cuatro elementos, la promesa se fuerza cuatro veces, cada una en un `mapeo` distinto, y
da `(1 4 9 16)`.

::: haskell
**Haskell es perezoso por omisión.** Cada expresión es una promesa, que se cumple cuando algo
necesita su valor, y una sola vez. No hay `delay` ni `force`: la lista infinita de unos y los
naturales se escriben como sus ecuaciones.

```haskell
unos :: [Integer]
unos = 1 : unos

naturales :: [Integer]
naturales = 0 : map (+ 1) naturales

head unos          -- 1
take 4 unos        -- [1,1,1,1]
take 5 naturales   -- [0,1,2,3,4]
sum unos           -- no termina
```

`head` mira un elemento y `take 4`, cuatro; `sum` necesita todos, y no termina. Se parece a un
turnero, el rollo de números de una fila de atención: cada vez que alguien tira, sale un número, y
el rollo nunca se acaba. Quien pide un número lo tiene enseguida, y quien pide cuatro también; quien
pide la suma de todos los números del rollo se queda esperando para siempre.

La pereza explica otros comportamientos de los recuadros anteriores. `foldr (&&) True` sobre una
lista infinita que contiene un `False` termina, porque `False && _` no mira su segundo argumento,
que es el pliegue del resto:

```haskell
foldr (&&) True (cycle [True, False])   -- False
```

Y los nombres de un `where` se pueden usar antes de escribirse (sección 1.7), porque cada uno se
calcula cuando alguien lo pide, y no en el orden en que aparecen.

**ML es estricto**, como Scheme, y demora a mano: `fn () => e` en Standard ML, que se «fuerza»
aplicándola a `()`. Es el procedimiento sin argumentos de esta sección, y como él no guarda el
valor. OCaml agrega `lazy e` y `Lazy.force`, que sí lo guardan, como `delay` y `force`.

:::

## Lo que viene

La sección 6.3 hace de las listas con promesas en las colas una herramienta: los **flujos**, con sus
selectores (`cabeza`, `cola`, `primeros`, `elemento`) y sus funciones de orden superior
(`mapa-flujo`, `filtrar-flujo`, `sumar-flujos`). Con ellos, la sucesión de Fibonacci, los primos de
la criba de Eratóstenes y la búsqueda de las reinas de la sección 5.9, que calcula solo hasta la
primera solución.

Ejercicios de esta sección: [Práctica 6.2](./practica-6-2.md).
