---
prev:
  text: "3.9 Funciones finitas"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-9
next:
  text: "Capítulo 4 — Árboles y grafos"
  link: /parte-1/capitulo-04-arboles-y-grafos/
---

# 3.10 Cuánto cuesta un proceso

Dos procedimientos pueden dar siempre el mismo valor y trabajar muy distinto. `reversa`, de la sección
3.3, e `invertida`, de la 3.7, dan vuelta una lista; `fibonacci`, de la sección 1.8, y
`fibonacci-de-cola`, de la 3.7, calculan el mismo número. Las secciones anteriores dejaron anotado
cuál trabaja más, como conjetura: «la sección 3.10 lo cuenta». Esta sección cuenta. No mide tiempos,
que dependen de la computadora, del intérprete y de lo que esté haciendo la máquina en ese momento:
cuenta **pasos**, y la cuenta es un valor más, que se calcula con una función pura. Con las cuentas
se comparan las dos reversas, la recursión en árbol de Fibonacci y del triángulo de Pascal, la
potencia rápida, los ordenamientos y las operaciones de conjuntos y de tablas.

::: info Ampliación optativa
Esta sección es optativa: unos **40 minutos** de lectura, fuera de las horas de la semana, y sin
ejercicios ★. Su práctica también es optativa.
:::

## Contar en lugar de cronometrar

Un paso es una operación que tarda siempre lo mismo, sea cual sea el tamaño de los datos: `car`,
`cdr`, `cons`, `null?`, una suma de dos números chicos, una comparación. Contar todos los pasos de un
procedimiento es engorroso; alcanza con elegir **uno** que acompañe al trabajo. En las funciones que
arman listas, se cuentan los `cons`; en las que buscan u ordenan, las comparaciones; en la aritmética,
las multiplicaciones; en una recursión en árbol, las llamadas. La pregunta no es cuántos pasos da una
llamada, sino **cómo crece** esa cantidad cuando crece el dato: el largo de la lista, el número.

::: ejemplo 3-10-contar-pasos los cons de concatenada, de reversa y de invertida
<small>Fuentes: ML-2-ej6, ML-3-ej7, ML-3-ej9, ML-3.88, ML-3.89, CA-ej-reverse-add-to-end,
HtDP2e-ej-493, CS017-F17-HW5-6 (*Concrete Abstractions*, cap. 4).</small>
:::

- **La cuenta es una función gemela.** `cons-de-concatenada` tiene los mismos casos que
  `concatenada`: donde `concatenada` devuelve `l2` sin armar nada, la cuenta es 0; donde hace un
  `cons` y sigue con el resto, la cuenta es 1 más la del resto. Así, las dos recorren lo mismo, y la
  cuenta dice exactamente lo que hace la función. Todas las cuentas de esta sección se escriben así, y
  se nombran por lo que devuelven: `cons-de-…`, `comparaciones-de-…`, `llamadas-de-…`.
- **Concatenar cuesta lo que la primera lista.** Juntar una lista de tres elementos con una de cinco
  hace 3 `cons`; al revés, 5. La segunda lista no se copia: queda compartida al final del resultado,
  como mostraba el dibujo de la sección 3.3.
- **La reversa ingenua.** `reversa` da vuelta el resto y llama a `con-ultimo`, que copia lo que
  recibe y agrega un par: con una lista de largo $k$, hace $k + 1$ `cons`. Para dar vuelta
  `(a b c d)`, `con-ultimo` recibe listas de largo 0, 1, 2 y 3, y hace 1 + 2 + 3 + 4 = 10 `cons`.
- **Pasar el resto en lugar de su reversa.** `cons-de-reversa` le pasa a `cons-de-con-ultimo` el
  resto tal como está, sin darlo vuelta: la reversa del resto tiene el mismo largo, y la cuenta de
  `con-ultimo` solo depende del largo. Así la cuenta no repite el trabajo que mide.
- **La recurrencia.** Si $R(n)$ es la cantidad de `cons` con una lista de $n$ elementos, el código
  dice que $R(0) = 0$ y $R(n) = R(n-1) + n$. Desplegada, $R(n) = 1 + 2 + \cdots + n$. Para sumarla
  sin recorrerla, se escribe la suma dos veces, una al derecho y otra al revés: cada columna suma
  $n + 1$, y hay $n$ columnas. Es el argumento que se atribuye a Gauss:

  $$R(n) = \frac{n(n+1)}{2}$$

  `triangular` es esa fórmula, y el archivo compara las dos cuentas para varios largos.
- **La reversa con acumulador.** `invertida` hace un `cons` por elemento: el acumulador recibe cada
  uno una sola vez, y nada se copia.

| Largo de la lista | `cons` de `reversa` | `cons` de `invertida` |
|---|---|---|
| 10 | 55 | 10 |
| 100 | 5 050 | 100 |
| 1 000 | 500 500 | 1 000 |

Con mil elementos, `reversa` hace quinientas veces más `cons`. Con el doble de elementos, `invertida`
trabaja el doble, y `reversa`, casi el cuádruple. La misma suma $1 + 2 + \cdots + n$ aparece cada
vez que un proceso recorre en cada paso todo lo que ya hizo: `primeros-de-cola` del ejercicio 3-7-32,
`rotada-de-a-uno` del 3-7-29 e `intervalo-al-final` del 3-6-35, que agregan al final con
`con-ultimo` o con `concatenada`. El ejercicio 3-10-29 cuenta los suyos.

No todo lo que trabaja más cambia la manera de crecer. La sección 3.7 elevaba al cuadrado y después
invertía: dos pasadas, $2n$ `cons`. Es el doble que una pasada, pero el doble de $n$ sigue creciendo
como $n$: con el doble de elementos, el doble de trabajo. Y dos procesos pueden dar los mismos pasos y
ocupar distinto **espacio**: el factorial recursivo y el iterativo de la sección 3.7 hacen las mismas
$n$ multiplicaciones, pero el primero recuerda $n$ multiplicaciones pendientes. Esta sección cuenta el
tiempo; el ejercicio 3-10-29 cuenta también el espacio.

Para probar una variante: escribir `cons-de-copia`, que cuenta los `cons` de `copia` (sección 1.8), y
`cons-de-reversa-con-concatenada`, que cuenta los de la otra reversa de la sección 3.3.

## Recursión en árbol

`fibonacci` se llama a sí misma **dos** veces. Cada llamada que no es un caso base abre dos
llamadas más, y el dibujo de las llamadas es un árbol. El de `(fibonacci 4)`:

```dot
digraph {
  node [shape=box, fontsize=11]
  f4 [label="(fibonacci 4)"]
  f3 [label="(fibonacci 3)"]
  f2a [label="(fibonacci 2)"]
  f2b [label="(fibonacci 2)"]
  f1a [label="(fibonacci 1)"]
  f1b [label="(fibonacci 1)"]
  f1c [label="(fibonacci 1)"]
  f0a [label="(fibonacci 0)"]
  f0b [label="(fibonacci 0)"]
  f4 -> f3
  f4 -> f2a
  f3 -> f2b
  f3 -> f1a
  f2b -> f1b
  f2b -> f0a
  f2a -> f1c
  f2a -> f0b
}
```

Son nueve llamadas, y `(fibonacci 2)` se calcula dos veces, de principio a fin. Cada hoja es un caso
base, que vale 0 o 1, y el resultado, 3, es la suma de las hojas.

::: ejemplo 3-10-arbol las llamadas de fibonacci, y las baldosas de un sendero
<small>Fuentes: L4-ej5, PY-fa22-disc10.vir-fib, CA-ej-walk-count, TSPL-3.2.4, 6037-rec1b,
SICP-ej-fibonacci-arbol (SICP 1.2.2).</small>
:::

- **Contar las llamadas.** `llamadas-de-fibonacci` tiene la forma de `fibonacci`: un caso base es
  una llamada, y las demás son una más las de sus dos subproblemas. La lista del archivo, 1, 1, 3, 5,
  9, 15, 25…, se parece a la de Fibonacci, y no por casualidad: la recurrencia de las llamadas,
  $L(n) = 1 + L(n-1) + L(n-2)$, es la de Fibonacci con un 1 de más. Se comprueba que
  $L(n) = 2F(n+1) - 1$: para $n = 20$, 21 891 llamadas.
- **Cuánto crece.** Cada número de Fibonacci es algo más que 1,6 veces el anterior, y las llamadas
  también. Para $n = 40$, `fibonacci` hace más de trescientos millones de llamadas. El archivo calcula
  ese número con `fibonacci-de-cola`, sin hacerlas: `llamadas-de-fibonacci` también es una recursión
  en árbol, y tardaría lo mismo que la función que cuenta.
- **La versión de cola.** `fibonacci-desde` hace una llamada por paso, y una más al final: para
  $n = 40$, 41 llamadas. Por eso la lista de Fibonacci del ejercicio 3-6-10 lleva los dos anteriores
  en lugar de llamar a `fibonacci` para cada número.
- **Mucho cómputo, poca variedad.** `(fibonacci 40)` hace cientos de millones de llamadas, pero con
  solo 41 argumentos distintos, del 0 al 40: casi todas repiten un cálculo ya hecho. Es la señal de
  que conviene recordar los resultados ya calculados, una técnica que necesita una tabla que se
  actualiza, y por eso es de la Parte II. La versión de cola lo evita llevando los dos últimos.
- **Las baldosas.** Un sendero de $n$ metros se cubre con baldosas de 1 y de 2 metros. La primera
  baldosa mide 1 o 2, y lo que queda es un sendero más corto: `maneras-de-cubrir` suma las dos
  posibilidades. Es la recursión de Fibonacci con otros casos base: para $n$ metros hay $F(n+1)$
  maneras.
- **Las hojas son las maneras.** `coberturas` arma las maneras mismas, con el mismo árbol de llamadas:
  pone un 1 delante de cada cobertura de $n - 1$ metros y un 2 delante de cada una de $n - 2$. Cada
  hoja del árbol, un sendero de 0 o de 1 metro, termina una cobertura distinta, así que el árbol tiene
  tantas hojas como maneras. Un proceso que tiene que **producir** todas las maneras no puede ser más
  rápido que su cantidad.

El navegador corta una ejecución que tarda más de cinco segundos. Este bloque pide `(fibonacci 32)`,
que hace unos siete millones de llamadas: predecir si termina a tiempo, ejecutarlo, y apretar
**Detener** si tarda.

```scheme
(define (fibonacci n)
  (if (< n 2)
      n
      (+ (fibonacci (- n 1)) (fibonacci (- n 2)))))

(fibonacci 32)
```

Para probar una variante: contar cuántas veces se llama `(fibonacci 1)` dentro de `(fibonacci 10)`;
cambiar las baldosas por unas de 1, 2 y 3 metros.

## El triángulo de Pascal

El ejercicio 3-6-33 armaba el triángulo de Pascal fila por fila: cada número es la suma de los dos que
tiene arriba, y los bordes valen 1. La misma regla, escrita para **un** número, es otra recursión en
árbol.

::: ejemplo 3-10-pascal un elemento por recursión doble, y por filas
<small>Fuentes: 61A-N3, L4-ej11, L4-ej12, L4-ej13, TFP-regla-3.</small>
:::

- **La regla.** `elemento-de-pascal` numera las filas y las columnas desde 0. En un borde, la columna
  0 o la última, vale 1; si no, suma los dos de la fila de arriba, el de la columna anterior y el de
  la misma columna. Los elementos de la fila 6, calculados uno por uno, son la fila 6 de
  `fila-de-pascal`.
- **El coeficiente binomial.** El elemento de la fila $n$ y la columna $k$ es la cantidad de maneras
  de elegir $k$ objetos entre $n$:

  $$\binom{n}{k} = \frac{n!}{k!\,(n-k)!}$$

  `binomial` lo calcula con tres factoriales. Por qué vale la regla del triángulo se ve eligiendo: o el
  primer objeto está entre los elegidos, y faltan $k - 1$ de los otros $n - 1$, o no está, y hay que
  elegir los $k$ entre los otros $n - 1$.
- **Las sumas de la recursión doble.** Cada hoja del árbol es un 1 de un borde, y el elemento es la
  suma de sus hojas: hay $\binom{n}{k}$ hojas. Para juntar esas hojas en un número hacen falta
  $\binom{n}{k} - 1$ sumas: 12 869 para el elemento central de la fila 16.
- **Las sumas por filas.** Para llegar a la fila $n$, `fila-de-pascal` arma las anteriores una vez
  cada una; pasar de una fila de $m$ números a la siguiente hace $m - 1$ sumas. En total,
  $0 + 1 + \cdots + (n-1) = n(n-1)/2$: 120 para toda la fila 16.

| Elemento | Sumas, recursión doble | Sumas, por filas |
|---|---|---|
| fila 4, columna 2 | 5 | 6 |
| fila 10, columna 4 | 209 | 45 |
| fila 16, columna 8 | 12 869 | 120 |
| fila 30, columna 15 | 155 117 519 | 435 |

Con datos chicos, la recursión doble puede ganar: para la fila 4 hace una suma menos, porque no arma
la fila entera. Con datos grandes, la diferencia es enorme. La recursión doble repite subproblemas:
el elemento de la fila 14, columna 7, se calcula muchas veces dentro del de la fila 16. La versión por
filas calcula cada número una vez.

Para probar una variante: escribir `llamadas-de-elemento-de-pascal` y comprobar que da el doble de las
hojas menos 1; calcular `(elemento-de-pascal 20 10)` y `(binomial 20 10)`.

## La potencia rápida

`potencia` multiplica por `b` una vez por cada unidad del exponente: $b^{1000}$ son mil
multiplicaciones. Pero con un exponente par hay un atajo: $b^{n} = (b^{n/2})^2$, y elevar al cuadrado es
**una** multiplicación que parte el exponente por la mitad.

::: ejemplo 3-10-potencia-rapida elevar al cuadrado, contar las multiplicaciones, y una versión iterativa
<small>Fuentes: L4-ej10, 61A-H3.1a, PY-sp22-lab10.pow, FT98-PS9-T1, FT97-PS2, TFP-ej-potencia-bits
(SICP 1.2.4).</small>
:::

- **Par e impar.** Con $n$ par, `potencia-rapida` eleva al cuadrado la potencia de la mitad; con $n$
  impar, multiplica por `b` la potencia de $n - 1$, que es par. Así nunca hay dos pasos impares
  seguidos. `quotient` divide sin dejar fracciones; con `/`, un exponente par también daría un entero.
- **La traza.** `(potencia-rapida 2 10)` pasa por los exponentes 10, 5, 4, 2, 1 y 0: seis llamadas y
  cinco multiplicaciones, en lugar de diez.
- **La cuenta.** `multiplicaciones-de-potencia-rapida` tiene los mismos tres casos y suma 1 por cada
  multiplicación. Una potencia de 2 se parte por la mitad hasta llegar a 1: para $2^{10} = 1024$, once
  multiplicaciones. El peor caso es un exponente con todos sus bits en 1, como 1023: cada mitad es
  impar, y hace dos multiplicaciones por bit, 19. La cuenta exacta es la cantidad de cifras binarias
  de $n$ menos 1, más la cantidad de unos.

| Exponente $n$ | `potencia` | `potencia-rapida` |
|---|---|---|
| 10 | 10 | 5 |
| 1 000 | 1 000 | 15 |
| 1 000 000 | 1 000 000 | 26 |

Con el doble de exponente, `potencia-rapida` hace **una** multiplicación más: crece como el
logaritmo, $\log_2 n$, la cantidad de veces que se puede partir $n$ por la mitad.

El caso base importa. Esta versión arranca de $n = 1$, que parece natural porque $b^1 = b$. Predecir
qué hace con el exponente 0, ejecutar el bloque, y apretar **Detener** si no termina.

```scheme
(define (cuadrado x)
  (* x x))

(define (potencia-rapida-desde-uno b n)
  (cond ((= n 1) b)
        ((even? n) (cuadrado (potencia-rapida-desde-uno b (quotient n 2))))
        (else (* b (potencia-rapida-desde-uno b (- n 1))))))

(potencia-rapida-desde-uno 2 0)
```

El 0 es par, y su mitad es 0 otra vez: la llamada se repite con el mismo argumento, y el exponente
nunca llega a 1. Con `(= n 0)` como caso base, el 0 está cubierto, y todo otro exponente baja hasta él.

- **Iterativa, con invariante.** `producto-por-potencia-rapida` lleva un factor `a` aparte, como
  `producto-por-potencia` de la sección 3.7, y su invariante es que $a \cdot b^n$ no cambia. Con $n$
  par, se eleva `b` al cuadrado y se parte $n$: $a \cdot b^n = a \cdot (b^2)^{n/2}$. Con $n$ impar, el
  `b` que sobra pasa a `a`: $a \cdot b^n = (a \cdot b) \cdot b^{n-1}$. Cada renglón de la traza de
  $3^{13}$ vale lo mismo, y no queda nada pendiente.
- **Multiplicar sumando.** La misma idea multiplica con sumas: $a \cdot b$ es el doble de
  $a \cdot (b/2)$ cuando $b$ es par. `producto-por-duplicacion` hace tantas sumas como multiplicaciones
  hace la potencia rápida con el mismo exponente: para $13 \cdot 100$, nueve, contra las cien sumas de
  `producto-por-sumas` del ejercicio 3-7-23.

Para probar una variante: escribir `multiplicaciones-de-potencia-rapida-iterativa`, la cuenta de la
versión iterativa, y compararla con la recursiva para 10, 1 000 y 1 023.

## Órdenes de crecimiento

Las cuentas de las secciones anteriores crecen de maneras distintas: $n$, $n(n+1)/2$, unas
$\log_2 n$, algo más que $1{,}6^n$. Para comparar dos procesos alcanza con esa manera de crecer, su
**orden de crecimiento**, sin el detalle de cada constante. Los ordenamientos de la sección 3.6 son un
buen lugar para verlo.

::: actividad Ordenar cartas a mano
Se necesita un mazo de cartas numeradas (o papelitos con números). Ordenar mazos de 4, 8, 16 y 32
cartas, mezclados, de dos maneras, y contar cada vez que se **toca** una carta: mirarla, moverla o
compararla.

- **Por selección:** recorrer el mazo buscando la menor, apartarla, y repetir con lo que queda.
- **Por mezcla:** partir el mazo en dos mitades, ordenar cada mitad de la misma manera, y mezclarlas
  tomando siempre la menor de las dos de arriba. Un mazo de una carta ya está ordenado.

Anotar los toques en una tabla, con una fila por tamaño de mazo. ¿Qué pasa con cada columna cuando
el mazo se duplica?
:::

Con la selección, buscar la menor entre $m$ cartas toca las $m$: en total,
$n + (n-1) + \cdots + 1 = n(n+1)/2$, unos 10, 36, 136 y 528 toques. Con la mezcla, cada nivel de
mitades toca cada carta una vez al mezclar, y hay $\log_2 n$ niveles: unos $n \log_2 n$ toques, 8, 24,
64 y 160. Con 32 cartas, la mezcla ya toca tres veces menos; con mil, cincuenta veces menos.

::: ejemplo 3-10-ordenes las comparaciones de la inserción y de la mezcla
<small>Fuentes: CA-ej-theta, CA-ej-ordenar-cartas, L4-ej2, C211-24-Lec30, CS017-F07-Lab11,
PLLC-ej-llamadas-de-cola (*Concrete Abstractions*, cap. 4).</small>
:::

- **La inserción depende del orden.** `comparaciones-de-insertado-en-orden` cuenta los `<=` de una
  inserción: uno por cada elemento que se saltea, y uno más donde se detiene. Con la lista ya
  ordenada, cada elemento va adelante del resto ordenado: una comparación, $n - 1$ en total. Con la
  lista al revés, cada uno recorre todo el resto: $0 + 1 + \cdots + (n-1) = n(n-1)/2$. Es el peor
  caso, el que promete la sección 3.6.
- **La mezcla no.** `comparaciones-de-mezcla` cuenta una comparación por cada elemento que se elige
  comparando; cuando una lista se acaba, la otra pasa sin comparar. La cuenta de
  `ordenada-por-mezcla` suma las de ordenar cada mitad y la de mezclarlas, y llama a
  `ordenada-por-mezcla` para obtener las mitades ordenadas que mezcla. Con 8 elementos da 17 con la
  lista ordenada y con la lista al revés, y 14 con la mezclada; con 64, 321, menos que
  $64 \log_2 64 = 384$.
- **La selección tampoco.** El ordenamiento por selección del ejercicio 3-6-24 busca el mínimo de
  todo lo que queda, y eso cuesta lo mismo con cualquier orden: $n(n-1)/2$ comparaciones. Quitar el
  mínimo cuesta más o menos según dónde esté, pero el total queda entre $n(n+1)/2$ y $n^2$: siempre
  cuadrático. El ejercicio 3-10-04 cuenta cada una de sus partes.

| Elementos | inserción, ordenada | inserción, al revés | mezcla, al revés |
|---|---|---|---|
| 8 | 7 | 28 | 17 |
| 16 | 15 | 120 | 49 |
| 32 | 31 | 496 | 129 |
| 64 | 63 | 2 016 | 321 |

Lo que importa de una cuenta es qué le pasa cuando $n$ se duplica. Si se duplica, el proceso es
**lineal**; si se cuadruplica, **cuadrático**; si suma un paso, **logarítmico**; si se eleva al
cuadrado, o se multiplica por una constante cada vez que $n$ crece en uno, **exponencial**. La
notación $\Theta$ lo dice con precisión: $T(n) = \Theta(g(n))$ cuando hay dos constantes positivas
$c_1$ y $c_2$ tales que, desde algún $n$ en adelante,

$$c_1\, g(n) \le T(n) \le c_2\, g(n)$$

La cuenta de `reversa`, $n(n+1)/2$, es $\Theta(n^2)$: queda entre $n^2/2$ y $n^2$. Las constantes no
importan, así que tampoco importa la base del logaritmo: $\log_2 n$ es $\log_2 10$ veces
$\log_{10} n$, una constante. Lo que $\Theta$ **no** dice es cuántos pasos da una llamada, ni cuál de
dos procesos conviene con datos chicos: con la fila 4, la recursión doble de Pascal ganaba.

| Orden | Con el doble de datos | Ejemplos del capítulo |
|---|---|---|
| constante, $\Theta(1)$ | lo mismo | `car`, `cons`, `extendida` (3.9), `triangular` |
| logarítmico, $\Theta(\log n)$ | un paso más | `potencia-rapida`, adivinar un número entre 1 y un millón con 20 preguntas (3-7-42) |
| lineal, $\Theta(n)$ | el doble | `largo`, `concatenada` (en la primera lista), `invertida`, `pertenece?`, `valor-de`, la inserción con la lista ordenada |
| $\Theta(n \log n)$ | algo más del doble | `ordenada-por-mezcla`, el `sort` de la biblioteca |
| cuadrático, $\Theta(n^2)$ | el cuádruple | `reversa`, la inserción con la lista al revés, la selección, `todos-distintos?` (3-8-03) |
| exponencial | se eleva al cuadrado | `fibonacci` y `coberturas`, la curva de Koch ($4^n$ segmentos, 3-6-46), las permutaciones ($n!$, 3-6-45) |

Para probar una variante: escribir `mezcla-contada`, que devuelve un par con la mezcla y la cantidad de
comparaciones, y usarla en una `ordenada-por-mezcla-contada` que no llame dos veces a
`ordenada-por-mezcla`.

## El ordenamiento rápido

Los ordenamientos de la sección 3.6 recorren la lista con la plantilla de siempre, o la parten por
posiciones. El **ordenamiento rápido** la parte por valores: toma el primer elemento como **pivote**,
separa el resto en los menores y los mayores o iguales que él, ordena cada parte, y las pega con el
pivote en el medio.

::: ejemplo 3-10-rapido ordenar partiendo alrededor de un pivote
<small>Fuentes: TEC-T1-2.5, HtDP2e-ej-424, HtDP2e-ej-425, HtDP2e-ej-431, C211-24-Lec23, CS017-F07-Lab06,
CS017-F17-Lab10 (HtDP, cap. 25).</small>
:::

- **La partición.** `particion`, del ejercicio 3-5-32, devuelve el par
  `(menores . mayores-o-iguales)` en una sola pasada. Su propósito se escribe por partes: el `car` son
  los elementos de `l` menores que `x`; el `cdr`, los demás. El par `((2 1 3) . (8 9 7))` se escribe
  `((2 1 3) 8 9 7)`.
- **Ordenar y pegar.** Los menores, ordenados, van delante del pivote, y los mayores o iguales,
  ordenados, detrás. `append` pega las dos partes; el pivote entra con `cons`. Los repetidos del
  pivote van con los mayores, y por eso `(4 4 1 4)` conserva sus tres 4.
- **Una recursión generativa.** La llamada recursiva no recibe el `cdr`, sino listas nuevas que arma
  la partición, como `en-trozos` del ejercicio 3-5-43. La plantilla de las listas ya no dice por qué
  termina, y hay que responder tres preguntas: ¿qué problemas son triviales? La lista vacía. ¿Cómo se
  generan los problemas nuevos? Partiendo el resto alrededor del pivote. ¿Por qué terminan? Cada parte
  sale del `cdr`, sin el pivote, así que es más corta que la lista: el largo baja en cada llamada.

El árbol de llamadas de `(5 2 8 1 9 3 7)`: de cada llamada sale, a la izquierda, la de los menores que
su pivote, y a la derecha, la de los mayores o iguales.

```dot
digraph {
  node [shape=box, fontsize=11]
  r [label="(5 2 8 1 9 3 7)"]
  a [label="(2 1 3)"]
  b [label="(8 9 7)"]
  a1 [label="(1)"]
  a3 [label="(3)"]
  b7 [label="(7)"]
  b9 [label="(9)"]
  v1 [label="()"]
  v2 [label="()"]
  v3 [label="()"]
  v4 [label="()"]
  v5 [label="()"]
  v6 [label="()"]
  v7 [label="()"]
  v8 [label="()"]
  r -> a
  r -> b
  a -> a1
  a -> a3
  b -> b7
  b -> b9
  a1 -> v1
  a1 -> v2
  a3 -> v3
  a3 -> v4
  b7 -> v5
  b7 -> v6
  b9 -> v7
  b9 -> v8
}
```

- **El costo.** Partir una lista de $m$ elementos hace $m$ comparaciones, y en cada nivel del árbol
  se parten, entre todas las llamadas, a lo sumo los $n$ elementos. El costo es $n$ por la cantidad de
  niveles. Si cada pivote parte más o menos por la mitad, como en el dibujo, hay unos $\log_2 n$
  niveles: $\Theta(n \log n)$, como la mezcla. Con 32 números mezclados, 109 comparaciones.
- **El peor caso.** Con la lista ya ordenada, el pivote es siempre el menor: la parte de los menores
  queda vacía, y la otra tiene un elemento menos. El árbol es una cadena de $n$ niveles, y las
  comparaciones son $(n-1) + (n-2) + \cdots + 0 = n(n-1)/2$: 496 con 32 números. El ordenamiento
  «rápido» es cuadrático justo con la entrada más fácil. En promedio, con listas mezcladas al azar, es
  $\Theta(n \log n)$.

Para probar una variante: tomar como pivote el elemento del medio de la lista, con `list-ref`, y
contar las comparaciones con la lista ordenada; la práctica sigue con los repetidos y con un
ordenamiento rápido que pasa a la inserción cuando las listas son cortas.

## Conjuntos y tablas

Las secciones 3.8 y 3.9 dejaron conjeturas sobre sus operaciones. Contando comparaciones con
`equal?`, `=` o `<`, en el peor caso, con conjuntos o tablas de $n$ y $m$ elementos:

| Operación | Comparaciones | Orden |
|---|---|---|
| `pertenece?`, `valor-de` | hasta $n$ | lineal |
| `pertenece-ordenada?` (3-2-20) | hasta $n$, pero se detiene en el primero mayor | lineal |
| `interseccion`, `union`, `subconjunto?` | hasta $n \cdot m$: cada elemento de uno, buscado en todo el otro | cuadrático |
| `interseccion-ordenada`, `union-ordenada`, `subconjunto-ordenado?` | hasta $n + m$: cada paso avanza al menos una lista | lineal |
| `todos-distintos?` | $n(n-1)/2$ sin repetidos | cuadrático |
| `extendida` | ninguna | constante |
| `sobrescrita`, `sin-clave` | hasta $n$ | lineal |
| `frecuencias`, `frecuencias-por-conteo` | (palabras del texto) × (palabras distintas) | cuadrático si casi todas son distintas |

La conjetura de la sección 3.8 se confirma: con dos conjuntos de cien elementos, `interseccion` puede
hacer diez mil comparaciones, e `interseccion-ordenada`, no más de doscientas. Mantener el orden no
encarece agregar: `agregado-en-orden` busca el lugar, lineal, y `agregado` sin orden busca si ya
está, también lineal. Lo que el orden pide a cambio es que los elementos se puedan comparar con `<`.
En una tabla, `extendida` no compara nada, y por eso deja pares tapados. Cuál conviene depende de qué
operación se hace más seguido. Los ejercicios 3-10-30 y 3-10-31 escriben las cuentas de cada
operación de esas dos secciones y comprueban esta tabla.

## Lo que viene

La práctica cuenta pasos de todo el capítulo: la selección por partes, los factoriales que se
recalculan, las combinaciones de premios y el cambio en monedas (más recursiones en árbol), los
coeficientes binomiales, la potencia modular, el ordenamiento rápido a mano y sus variantes, la φ de
Euler a partir de la factorización (L-99 P37) comparada con la del capítulo 2 (P38), el mcd por
divisores frente a Euclides, y el costo de los conjuntos y de las tablas.

La señal «mucho cómputo, poca variedad» vuelve en la Parte II, que recuerda resultados en una tabla
que se actualiza. La sección 4.3 busca en un árbol de búsqueda, donde cada comparación descarta una
rama entera, y la sección 6.8 demuestra por inducción fórmulas como las de esta sección.

Ejercicios de esta sección: [Práctica 3.10](./practica-3-10.md).
