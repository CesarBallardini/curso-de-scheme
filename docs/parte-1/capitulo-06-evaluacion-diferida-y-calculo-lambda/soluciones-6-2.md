---
search: false
---

# Soluciones de la sección 6.2

Soluciones de los ejercicios de la sección «[6.2 Evaluación diferida](./seccion-6-2.md)» del
[capítulo 6](./index.md): el ★ del texto y los de su [práctica](./practica-6-2.md), en el orden de
la práctica.

## Ejercicio 6-2-01 — Diferir la lista entera o cada elemento {#ejercicio-6-2-01}

**Cómo se predice.** Para cada fila se pregunta qué promesa se fuerza, y qué expresión calcula esa
promesa. Una promesa calcula su expresión entera, con las reglas de siempre: si la expresión es una
llamada a `list` o a `cons`, todos sus argumentos se calculan antes de armar la lista o el par.
Nada más se calcula: lo que está dentro de otro `delay` queda para cuando se fuerce esa otra
promesa.

- En `entera`, la única promesa calcula `(list 1 2 (/ 6 0) 4)`, y `list`, que es un procedimiento,
  calcula sus cuatro argumentos antes de armar nada. Forzarla da error, aunque se pida el primero.
- En `por-colas`, cada promesa arma un solo par, `(cons 2 (delay …))` o `(cons (/ 6 0) (delay …))`.
  El `car` del par se calcula al armarlo; el resto, no.
- En `por-elementos`, la lista está armada, con cuatro promesas adentro. Contarla o recorrerla no
  fuerza ninguna; `force` sobre un elemento calcula solo ese.

::: solucion 6-2-01
:::

**Lo que muestran las tablas.** Las tres maneras demoran lo mismo, la división por cero, y
responden distinto a la misma pregunta. Demorar la lista entera solo sirve para no calcularla si
nadie la pide: cuando alguien la pide, aunque sea un elemento, se calcula toda. Demorar cada
elemento deja la forma de la lista fija y los elementos independientes: sirve para una tabla de
valores caros, de los que se van a usar algunos. Demorar cada resto es lo único que permite una
lista **infinita**, porque la lista se arma de a un par, a medida que se recorre; a cambio, para
llegar a un elemento hay que pasar por todos los anteriores. Esa es la forma de los flujos de la
sección 6.3.

**Por qué la pereza no se lleva bien con los efectos.** Con las tres maneras, quien escribe el
programa ya no decide cuándo se calcula cada parte, ni si se calcula: lo decide quien pide los
elementos. Mientras todo es puro, no importa, por la independencia del orden de la sección 2.2.
Si la división imprimiera un mensaje, el mensaje saldría en momentos distintos, o nunca, según la
manera elegida y lo que se pida después. Es lo que dice John Hughes en «Why Functional Programming
Matters»: la evaluación perezosa y los efectos no pueden convivir sin reglas, y por eso el
lenguaje que la adopta, como Haskell, aparta los efectos.

**Referencias.** 61A, en una de sus prácticas, pregunta la diferencia entre demorar una lista
entera y construirla elemento a elemento; Hughes usa la segunda para pegar un generador infinito
con un programa que elige, y para podar un árbol de jugadas antes de recorrerlo.

## Ejercicio 6-2-02 — Predecir con promesas {#ejercicio-6-2-02}

**Cómo se predice.** `delay` no calcula su expresión: su valor es una promesa, y la respuesta es la
palabra `promesa`, como la de un procedimiento es `procedimiento`. `force` calcula la expresión de
una promesa y devuelve su valor, y si la expresión da error, el `force` da error. Un `cons` calcula
sus dos argumentos; si uno es un `delay`, lo que calcula es la promesa, sin abrirla.

::: solucion 6-2-02
:::

**La promesa de una promesa.** `(delay (delay 5))` es una promesa cuyo valor, cuando se la cumple,
es otra promesa. `force` cumple una sola: la de afuera. Hace falta otro `force` para llegar al 5.
R5RS no dice nada especial de este caso; R7RS agrega una forma, `delay-force`, para que una cadena
larga de promesas de promesas no gaste memoria, pero no es de R5RS.

**La última fila.** `(+ (force p) (force p))` vale 18 con promesa o sin ella. La diferencia está en
el trabajo: con `delay`, la multiplicación se hace una vez; con `(lambda () (* 3 3))` y dos
llamadas, se haría dos. El valor no lo muestra, y ninguna tabla puede preguntarlo; el ejemplo
6-2-una-sola-vez lo muestra con el tiempo de una cuenta larga.

**Referencias.** 61A pregunta qué es el valor de un `delay` y el de forzarlo; L21, qué pasa al
construir un flujo cuya cola divide por cero, y MacLennan, cuánto valen el primero y el segundo de
la lista de unos.

## Ejercicio 6-2-03 — Llamada por nombre con procedimientos sin argumentos {#ejercicio-6-2-03}

**Ejemplos primero.** Cada argumento llega envuelto, y el valor de `(lambda () (> 2 1))` es un
procedimiento: para saber si la condición se cumple hay que llamarlo.

| Llamada | Valor |
|---|---|
| `(si-diferido (lambda () (> 2 1)) (lambda () 'mayor) (lambda () 'menor))` | `mayor` |
| `(si-diferido (lambda () #t) (lambda () 7) (lambda () (/ 1 0)))` | `7` |
| `(y-diferido (lambda () #f) (lambda () (car '())))` | `#f` |
| `(y-diferido (lambda () #t) (lambda () 7))` | `7` |
| `(factorial-diferido 5)` | `120` |

**Los casos.** `si-diferido` tiene dos: la condición vale algo distinto de `#f`, o vale `#f`.
`y-diferido`, también: el primero vale `#f`, y el resultado es `#f` sin mirar el segundo; o no, y
el resultado es el valor del segundo, como hace `and`.

**La versión que falla.** La primera idea es comparar el procedimiento, sin llamarlo:

```scheme sin-ejecutar
(define (si-diferido condicion consecuencia alternativa)
  (if condicion
      consecuencia
      alternativa))
```

Falla de dos maneras. `condicion` es un procedimiento, y un procedimiento no es `#f`: la
consecuencia se elige siempre. Y lo que se devuelve es el procedimiento de la rama, no su valor:
`(si-diferido (lambda () #f) (lambda () 1) (lambda () 2))` da un procedimiento, no 2. Cada uno de
los tres argumentos se usa **llamándolo**: `(condicion)`, `(consecuencia)`, `(alternativa)`.

**La solución.** Un `if` que llama a la condición, y después solo a la rama que elige. La rama que
no elige no se llama nunca, y si daría error, no importa. `y-diferido` es igual, con `#f` como rama
falsa:

::: solucion 6-2-03
:::

**Por qué termina `factorial-diferido`.** Su tercer argumento es `(lambda () (* n (factorial-diferido
(- n 1))))`: calcular ese argumento es armar un procedimiento, que no llama a nadie. `si-diferido`
lo llama solo cuando la condición es falsa. Con `n` igual a 0, elige la consecuencia, y la llamada
recursiva no ocurre. Es la diferencia con el `nuevo-si` del ejercicio 6-1-02, que recibía las ramas
ya calculadas.

**Otras soluciones.** Con `cond` y con `and`, que hacen lo mismo:

::: solucion 6-2-03 con-cond-y-and
:::

**Llamada por nombre, no por necesidad.** Un argumento envuelto en `lambda` se calcula cada vez que
se lo llama. En `si-diferido` cada uno se llama a lo sumo una vez y da igual, pero en un
procedimiento que usara un argumento dos veces se calcularía dos, como en el `cuadrado-por-nombre`
de la sección. Con `delay` en lugar de `lambda`, y `force` en lugar de la llamada, sería llamada por
necesidad. Comparado con el `si-demorado` de la solución de 6-1-02, que recibía la condición ya
calculada, aquí también la condición llega envuelta: en la llamada por nombre ningún argumento se
calcula antes de entrar.

**Lo que Verificar no ve.** Verificar no mira si la solución llama a cada procedimiento una sola
vez: una versión que llamara a la condición dos veces daría lo mismo, porque las expresiones son
puras.

**Referencias.** *The Scheme Programming Language* propone cambiar su intérprete para que pase
todos los argumentos por nombre, envueltos así; cambiar un intérprete es tema de la Parte III, y
aquí se hace a mano con dos formas.

## Ejercicio 6-2-04 — Por qué el Fibonacci sin memoria es exponencial {#ejercicio-6-2-04}

**Cómo se cuenta.** Se lee el código de `sumar-sin-memoria`: cuando se llama al procedimiento de la
cola de un par que armó `sumar-sin-memoria`, ese procedimiento llama a los procedimientos de las
colas de los dos pares que había sumado, `a` y `b`, y suma una vez. Cada llamada produce un par
**nuevo**, con todo su trabajo, porque los procedimientos no guardan nada. Así, si el par $k-1$
salió de sumar los pares $k-3$ y $k-2$, producir el par $k$ produce otra vez el par $k-2$ y el par
$k-1$.

Con $T(k)$ para las sumas que hace producir el par $k$:

| Par | Qué produce de nuevo | Sumas |
|---|---|---|
| 1 | nada: es `(cons 1 …)` | $T(1) = 0$ |
| 2 | el par 1, y suma | $T(2) = 0 + 1 = 1$ |
| 3 | los pares 1 y 2, y suma | $T(3) = 0 + 1 + 1 = 2$ |
| 4 | los pares 2 y 3, y suma | $T(4) = 1 + 2 + 1 = 4$ |
| 5 | los pares 3 y 4, y suma | $T(5) = 2 + 4 + 1 = 7$ |
| 6 | los pares 4 y 5, y suma | $T(6) = 4 + 7 + 1 = 12$ |

La ecuación es $T(k) = T(k-1) + T(k-2) + 1$, con $T(0) = T(1) = 0$. Es la de Fibonacci con un 1 de
más: sumando 1 a cada cuenta salen 1, 1, 2, 3, 5, 8, 13, y $T(k) = F(k+1) - 1$, donde $F(k)$ es el
elemento $k$ de la sucesión. Como la sucesión crece multiplicándose por algo más de 1,6 en cada
paso, el costo también: es **exponencial**.

::: solucion 6-2-04
:::

**El recorrido.** `elemento-sin-memoria` no produce un solo par: produce los pares 1, 2, …, n, uno
tras otro, y cada uno desde cero. Las sumas del pedido son la suma de las de la tabla: para el
elemento 6, $0 + 1 + 2 + 4 + 7 + 12 = 26$. En general, $F(n+3) - n - 2$, que también crece como la
sucesión.

**Con promesas.** La cola del par $k-1$ es una promesa, y los pares $k-2$ y $k-1$ que pide ya están
calculados, porque el recorrido pasó por ellos antes y sus promesas guardaron el par. Cada par de la
posición 2 en adelante cuesta una suma, la primera vez: 5 sumas para el elemento 6, y ninguna la
segunda vez. Es lo que MacLennan resume: la transparencia referencial permite cambiar una expresión
por su valor, así que no hay razón para calcular dos veces el mismo elemento.

**Lo que Verificar no ve.** Las filas comparan números, y nada impide escribir un número sin
haberlo deducido. Las cuentas se pueden comprobar con una versión del programa que, además de cada
par, devuelva cuántas sumas costó producirlo; sin memoria, esa cuenta coincide con el trabajo hecho,
porque nada se comparte.

**Referencias.** El ejercicio 7.69 de MacLennan pide explicar en detalle por qué este programa es
exponencial; su programa suma la sucesión y su resto con un `map` sobre los pares de los dos, y la
cuenta es la misma.

## Ejercicio 6-2-05 — Una secuencia que aplica tarde {#ejercicio-6-2-05}

**La tabla primero.** Una secuencia no guarda sus elementos: guarda la función que los calcula. El
largo está en el `car`, y se responde sin aplicar la función a nadie; `(elemento-secuencia cocientes
3)` aplica la función a 3, y nada más. El elemento de la posición 0 es $12/0$, y el error aparece
recién cuando se lo pide, o cuando `secuencia-como-lista` los pide todos.

::: solucion 6-2-05
:::

**Ejemplos primero.** Con la secuencia de 1 a 4, `(secuencia 4 (lambda (i) (+ i 1)))`:

| Llamada | Valor |
|---|---|
| `(secuencia-como-lista (mapa-secuencia cuadrado s))` | `(1 4 9 16)` |
| `(largo-secuencia (mapa-secuencia cuadrado s))` | `4` |
| `(elemento-secuencia (mapa-secuencia cuadrado s) 2)` | `9` |

**La versión que falla.** La primera idea copia lo que hace `map`: pasar la secuencia a una lista,
aplicar `f` a todos y volver a armar una secuencia que busca en la lista.

```scheme sin-ejecutar
(define (mapa-secuencia f s)
  (let ((valores (map f (secuencia-como-lista s))))
    (secuencia (largo-secuencia s)
               (lambda (i) (list-ref valores i)))))
```

Da los mismos valores mientras todos los elementos tienen valor, pero aplica `f` a todos al
construir la secuencia: con `(lambda (x) (/ 12 x))` sobre los naturales de 0 a 3 da error, aunque
nadie pida el elemento 0. Es lo contrario de demorar: todo se calcula al construir.

**La solución.** El elemento $i$ de la secuencia nueva es `f` aplicada al elemento $i$ de la vieja.
Eso es una función de $i$, que se escribe con `lambda` y se guarda sin aplicar; el largo es el
mismo:

```scheme sin-ejecutar
(lambda (i) (f (elemento-secuencia s i)))
```

Construir la secuencia nueva no calcula ningún elemento, ni de la nueva ni de la vieja: cada pedido
aplica `f` a un elemento. La `lambda` hace aquí el papel de `delay`, pero repite el trabajo: pedir
dos veces el mismo elemento aplica `f` dos veces.

**Otras soluciones.** La función nueva es la composición de `f` con la función de la vieja, y se
puede escribir con `componer` de la sección 5.5, sin tocar la representación:

::: solucion 6-2-05 con-componer
:::

**Lo que Verificar no ve.** Verificar no mira si la solución usa `(cdr s)` en lugar de
`elemento-secuencia`. Las dos dan lo mismo, pero la primera depende de cómo está hecha la secuencia:
si la representación cambiara, por ejemplo a un vector de promesas, solo las operaciones de la
interfaz seguirían valiendo.

**Referencias.** En *Concrete Abstractions*, las secuencias son objetos que responden mensajes
(cabeza, cola, largo, elemento), y el ejercicio pide un `sequence-map` que no aplica la función al
construir, sino al pedir un elemento. Aquí la secuencia es un par de largo y función, con la interfaz
escrita en el enunciado.
