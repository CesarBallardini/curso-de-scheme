# Práctica de la sección 6.7

Ejercicios de la sección «[6.7 Recursión sin nombres](./seccion-6-7.md)» del [capítulo 6](./index.md).
El marcado con ★, «Una suma recursiva sin define», está en el texto de la sección. Los de esta
página están ordenados por dificultad: si hay veinte minutos, el recorrido sugerido es **6-7-02**
(la autoaplicación que no termina). El resto es práctica optativa, con solución. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-6-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

En las tablas que piden un término, la letra λ se escribe con el botón λ o tecleando `\`, y cada
tabla dice si pide el término exacto, salvo el nombre de las variables ligadas, o cualquiera con la
misma forma normal. Una fila cuyo cálculo no termina se responde `no-termina`. Los ejercicios que
escriben código traen en el bloque lo que necesitan de la sección, como el combinador `z`; que
ninguna definición se nombre a sí misma es una regla del enunciado que Verificar no puede ver: cada
solución dice qué mira y qué no.

## Dificultad (2)

::: predecir 6-7-02 La autoaplicación que no termina
**(2)** Los pasos de los ejemplos 6-7-largo-sin-nombre y 6-7-combinador-y, con `eternidad`,
`fabrica-de-largo`, el combinador Y escrito en Scheme (`combinador-y`) y `z`. Predecir el valor de
cada expresión: un valor, `error`, `procedimiento` o `no-termina`. Las filas que no terminan las
corta Verificar al rato; conviene pensarlas antes, siguiendo a mano qué calcula Scheme primero.

<small>Fuentes: TLS-9.125-9.144, ML-12.13, BB-ej-5.2, TAPL-5.2.9, PLLC-ej-autoaplicacion,
MIC-ej-pasarse-a-si-misma.</small>
:::

[Solución del ejercicio 6-7-02](./soluciones-6-7.md#ejercicio-6-7-02)

::: predecir 6-7-03 De una declaración recursiva a un término
**(2)** MacLennan convierte una declaración recursiva en un término puro con dos reglas:

$$
\mathsf{let\;rec}\;f = E\;\mathsf{in}\;B \;\Longrightarrow\; \mathsf{let}\;f = (\mathsf{Y}\;\lambda f.E)\;\mathsf{in}\;B
\qquad\qquad
\mathsf{let}\;x = M\;\mathsf{in}\;B \;\Longrightarrow\; (\lambda x.B\;\;M)
$$

Escribir como lista el término que queda en cada momento, para dos declaraciones: el largo de una
lista y el factorial. $\mathsf{Y}$ se escribe entero; los nombres en minúsculas que no se ligan
(`si`, `vacia?`, `resto`, `xs`) son variables libres, y los números, constantes.

<small>Fuentes: ML-10.2, MIC-ej-notacion-rec.</small>
:::

[Solución del ejercicio 6-7-03](./soluciones-6-7.md#ejercicio-6-7-03)

::: predecir 6-7-04 El factorial de 3 con Y, paso a paso
**(2)** Con el funcional del factorial,
$F = \lambda f.\lambda n.(\mathsf{si}\;(=\;n\;0)\;\;1\;\;(*\;n\;(f\,(-\;n\;1))))$, y
$A = \lambda x.(F\,(x\,x))$. En la primera tabla, escribir enteros los dos primeros términos de la
reducción de $(\mathsf{Y}\;F)$. En la segunda, elegir el término de cada momento de la reducción de
$((\mathsf{Y}\;F)\;3)$ en orden normal, con la aritmética y el $\mathsf{si}$ hechos a mano. En la
tercera, decidir si cada frase sobre la identidad del punto fijo es verdadera o falsa.

<small>Fuentes: ML-8.26, L26-ej11, ROJ-4-suma-hasta-n, PLLC-4.12, MIC-4.1, MIC-4.2.</small>
:::

[Solución del ejercicio 6-7-04](./soluciones-6-7.md#ejercicio-6-7-04)

::: ejercicio 6-7-05 Igualdad de listas codificadas
**(2)** Con las listas codificadas del ejercicio 6-6-08 y el combinador `z` de la sección, escribir
`listas-iguales?`. Recibe, de a uno, la igualdad de los elementos (una función currificada que
devuelve un booleano codificado, como `numeros-iguales?`), una lista y otra, y devuelve
`verdadero` si las dos tienen los mismos elementos en el mismo orden, y `falso` si no. La
recursión, con `z`; las ramas de cada elección, demoradas en `lambda` sin parámetros. Es la
igualdad que MacLennan deja pendiente en su capítulo 8, porque necesita recursión.

<small>Fuentes: ML-8.28, PLLC-4.14.</small>
:::

[Solución del ejercicio 6-7-05](./soluciones-6-7.md#ejercicio-6-7-05)

::: ejercicio 6-7-08 Sumatorias con lambda
**(2)** Con el combinador `z`, y sin ninguna definición que se nombre a sí misma, escribir:

- **A.** `sumatoria`, que recibe una función $f$ y devuelve la función que, dado un natural $n$, da
  $f(0) + f(1) + \cdots + f(n)$.
- **B.** `sumatoria-con-paso`, que recibe $f$, después un paso $p$ positivo, y devuelve la función
  que, dado $n$, da $f(n) + f(n - p) + f(n - 2p) + \cdots$, mientras el número no sea negativo.

<small>Fuentes: MIC-4.3, MIC-4.4.</small>
:::

[Solución del ejercicio 6-7-08](./soluciones-6-7.md#ejercicio-6-7-08)

::: predecir 6-7-09 Combinadores
**(2)** Con los combinadores de la sección: $\mathsf{I} = \lambda x.x$, $\mathsf{K} = \lambda
x.\lambda y.x$, $\mathsf{S} = \lambda x.\lambda y.\lambda z.((x\,z)\,(y\,z))$, $\mathsf{B} =
\lambda f.\lambda g.\lambda x.(f\,(g\,x))$, $\mathsf{C} = \lambda f.\lambda x.\lambda y.((f\,y)\,x)$,
$\mathsf{W} = \lambda f.\lambda x.((f\,x)\,x)$ y $\omega = \lambda x.(x\,x)$. En la primera tabla,
escribir como lista la forma normal de cada término. En la segunda, armar con los combinadores que
dice cada fila, escritos enteros, un término que se comporte como el pedido: vale cualquiera con la
misma forma normal. En la tercera, predecir el valor de cada expresión de Scheme, con los
combinadores escritos como `lambda`: un valor, `procedimiento` o `no-termina`.

<small>Ejercicio propio.</small>
:::

[Solución del ejercicio 6-7-09](./soluciones-6-7.md#ejercicio-6-7-09)

## Dificultad (3)

::: ejercicio 6-7-06 Factorial y map sin ningún nombre
**(3)** Sin `define`, `letrec` ni `let` con nombre:

- **A.** Escribir una sola expresión cuyo valor sea el factorial de 10. El `define` del bloque solo
  nombra el resultado, para las pruebas: la expresión no lo usa.
- **B.** Escribir `mapeo-anonimo`, que recibe una función y una lista y devuelve la lista de los
  resultados, como `map`. Su cuerpo es una sola expresión, con un procedimiento de tres argumentos
  que se recibe a sí mismo, además de la función y la lista.

<small>Fuentes: 61A-H2.X, 61A-L6.1b, ROJ-P5, BB-ej-3.1ii.</small>
:::

[Solución del ejercicio 6-7-06](./soluciones-6-7.md#ejercicio-6-7-06)

::: ejercicio 6-7-07 Recursión mutua sin nombres
**(3)** `par?` llama a `impar?`, e `impar?` llama a `par?`, como en el ejemplo 1-8-par-impar.
Escribir `predicados-de-paridad`, una lista de dos procedimientos: el primero dice si un natural es
par y el segundo si es impar. Sin definiciones que se nombren a sí mismas y sin `even?` ni `odd?`:
la fábrica recibe la lista de los dos predicados y se recibe a sí misma, como la del largo.

<small>Fuentes: ML-8.27, ROJ-P10, BB-ej-2.10, BB-ej-2.11, BB-3.17, BB-ej-3.3, TAPL-5.2.11.</small>
:::

[Solución del ejercicio 6-7-07](./soluciones-6-7.md#ejercicio-6-7-07)
