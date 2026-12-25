# Práctica de la sección 9.7

Ejercicios de la sección «[9.7 Términos sin nombres](./seccion-9-7.md)» del
[capítulo 9](./index.md). La etapa es optativa y no tiene ★: su línea principal son **9-7-01** y
**9-7-02**, unos cincuenta y cinco minutos entre los dos, que escriben la vuelta a los nombres, el
desplazamiento y la sustitución. El **9-7-03** arma con ellos el reductor sin nombres y queda fuera
del tiempo de la etapa. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-9-7.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Los términos sin nombres se escriben como en el ejercicio 6-4-20: cada abstracción es `(λ M)`, cada
variable ligada es un natural que cuenta, desde 0, las λ que hay entre ella y la suya, y cada libre
es un símbolo con su nombre. Los bloques traen la interfaz de los términos del ejercicio 6-4-06,
`en-indices-de-bruijn` y `en-indices-con-ligadas` del 6-4-20, y la interfaz sin nombres del ejemplo
9-7-de-bruijn: `indice?`, `abstraccion-sin-nombres?`, `cuerpo-sin-nombres` y
`crea-abstraccion-sin-nombres`. Cada enunciado dice qué más trae. Como un término sin nombres es
único, Verificar compara los términos sin nombres tal cual; los términos con nombres, salvo α.

## Dificultad (2)

::: ejercicio 9-7-01 A índices y de vuelta
**(2)** Escribir `con-nombres`, la vuelta de `en-indices-de-bruijn`: recibe un término sin nombres,
en el que cada índice apunta a una λ del término, y da un término con nombres que tiene esos
índices, es decir, uno tal que `(en-indices-de-bruijn (con-nombres t))` es `t`. Los nombres de las
λ los elige `con-nombres`; las libres quedan con el suyo. El nombre de cada λ no puede ser el de
otra λ de alrededor ni el de una libre del término. El bloque trae, además, los conjuntos de la
sección 3.8 y `nombre-nuevo` de la etapa 9.3.

```scheme sin-ejecutar
(con-nombres '(λ (λ (1 0))))   ; ⇒ (λ x1 (λ x2 (x1 x2))), u otros nombres
(con-nombres '(λ (0 x1)))      ; ⇒ (λ x2 (x2 x1)), pero no (λ x1 (x1 x1))
```

Conviene una función auxiliar que lleve la lista de los nombres elegidos para las λ de alrededor,
de la más cercana a la más lejana, como `ligadas` en el ejercicio 6-4-20: el índice $k$ es el nombre
de la posición $k$.

Verificar mira que el resultado sea un término con nombres y que sus índices sean los dados: con
términos escritos a mano, con libres que se llaman como los nombres de uso común (`x1`, `v2`, `a`,
…), y con los términos de las tres colecciones, ida y vuelta. Y repite cada término de las
colecciones con los nombres que eligió `con-nombres` puestos como libres debajo de todas sus λ: la
segunda vez tiene que elegir otros.

<small>Fuente: TAPL-6.1.5, el ejercicio 6.1.5 de *Types and Programming Languages*, de Benjamin
Pierce: las dos conversiones y la propiedad que las relaciona. Aquí la ida es la del ejercicio
6-4-20, y las libres quedan con su nombre, sin contexto.</small>
:::

::: predecir 9-7-01 Pasar a índices, y volver
La primera tabla pide la escritura sin nombres de seis términos, como lista; la segunda, un término
con nombres que tenga los índices dados, que se compara salvo α: cualquier elección de nombres que
dé esos índices es correcta. La λ se escribe con el botón o con la tecla `\`.

<small>Fuente: TAPL-6.1.1, el ejercicio 6.1.1 de Pierce, con términos propios del curso: numerales, la
suma, el combinador Y y una abstracción que tapa a otra.</small>
:::

[Solución del ejercicio 9-7-01](./soluciones-9-7.md#ejercicio-9-7-01)

::: ejercicio 9-7-02 Desplazar y sustituir
**(2)** En un trozo de término, un índice que está debajo de $n$ λ del trozo y vale $n$ o más es
libre: apunta a una λ de afuera del trozo. En `(λ (0 2))`, el 0 es de la λ y el 2 es libre. Las
libres con nombre no cambian ni al desplazar ni al sustituir.

**A.** Sin mirar el ejemplo 9-7-de-bruijn, escribir `desplazado`: `(desplazado d c t)` es `t` con
cada índice $k$ que está debajo de $n$ λ de `t` cambiado así: queda $k$ si $k$ es menor que
$c + n$, y pasa a $k + d$ si no. `d` es un entero, que puede ser negativo, y `c` un natural.

**B.** Escribir `sustituido-sin-nombres`: `(sustituido-sin-nombres s j t)` es $[s/j]\,t$, `t` con `s`
en lugar de cada índice que, debajo de $n$ λ de `t`, vale $j + n$. Ahí `s` entra desplazado en $n$,
`(desplazado n 0 s)`, para que sus índices libres sigan apuntando a las mismas λ. Los demás índices
quedan como están: la sustitución no baja ninguno.

```scheme sin-ejecutar
(desplazado 1 0 '(λ (0 (1 z))))              ; ⇒ (λ (0 (2 z)))
(desplazado 2 1 '(0 1))                      ; ⇒ (0 3)
(sustituido-sin-nombres 'a 0 '(0 (λ 1)))     ; ⇒ (a (λ a))
(sustituido-sin-nombres 0 0 '(λ (1 0)))      ; ⇒ (λ (1 0))
```

Verificar prueba las dos con términos escritos a mano, y con los de las colecciones: subir $d$ los
índices de un término cuyas libres son índices tiene que dar lo mismo que poner $d$ nombres nuevos
al frente de su contexto, y bajar tiene que deshacer subir. Compara `sustituido-sin-nombres` con
`sustituido` de la etapa 9.3, pasados los dos a índices con un contexto que tiene a la variable
sustituida y a las libres, en cada subtérmino de cada término de las colecciones; si alguna
sustitución no coincide, la muestra.

<small>Fuentes: TAPL-6.2.7 (reconstruir de memoria las definiciones del desplazamiento y de la
sustitución) y TAPL-6.2.5 (comparar la sustitución sin nombres con la de nombres), de Pierce.</small>
:::

::: predecir 9-7-02 Desplazar y sustituir a mano
Las tablas se hacen sin el programa, como en un parcial. La primera pide dos desplazamientos. La
segunda, cuatro sustituciones con nombres: hay que pasarlas a índices, con el contexto que da el
encabezado, y escribir lo que da `sustituido-sin-nombres`.

<small>Fuentes: TAPL-6.2.2 y TAPL-6.2.5, los ejercicios 6.2.2 y 6.2.5 de Pierce, con términos propios
del curso.</small>
:::

[Solución del ejercicio 9-7-02](./soluciones-9-7.md#ejercicio-9-7-02)

## Dificultad (3)

::: ejercicio 9-7-03 Un reductor sin nombres
**(3)** El reductor de las etapas 9.4 y 9.5, sobre términos sin nombres. El bloque trae, además,
`desplazado` y `sustituido-sin-nombres` del ejercicio 9-7-02.

**A.** Escribir `reducido-sin-nombres`, la regla β sin nombres sobre un redex `((λ M) N)`: sube `N`
uno, lo pone en lugar del 0 en `M` y baja uno el resultado.

**B.** Escribir `paso-normal-sin-nombres`, que da un paso en orden normal, en el mismo lugar que
`paso-normal` de la etapa 9.4 (el redex de más afuera y, entre dos que no se contienen, el de la
izquierda, entrando en las λ), o `#f` si el término no tiene redex. Un redex es una aplicación cuyo
operador es una abstracción.

**C.** Escribir `forma-normal-sin-nombres`: `(forma-normal-sin-nombres t tope)` es la forma normal
de `t` en orden normal, o el símbolo `sin-forma-normal` si no llega en a lo sumo `tope` pasos, como
`forma-normal` de la etapa 9.5.

```scheme sin-ejecutar
(reducido-sin-nombres '((λ (0 0)) (λ 0)))              ; ⇒ ((λ 0) (λ 0))
(reducido-sin-nombres '((λ (λ (1 (0 2)))) 0))          ; ⇒ (λ (1 (0 1)))
(forma-normal-sin-nombres '((λ (λ 1)) a) 5)            ; ⇒ (λ a)
(forma-normal-sin-nombres '((λ (0 0)) (λ (0 0))) 5)    ; ⇒ sin-forma-normal
```

Verificar prueba la regla β con redex escritos a mano, también con índices libres; compara los
primeros seis pasos de cada término de las colecciones con los de `paso-normal` pasados a índices, y
su forma normal, con un tope de 30 pasos, con la de `forma-normal` de la etapa 9.5 pasada a índices.
El tope se prueba en el borde, con la suma de dos y tres de Church, que llega en seis pasos.

<small>Ejercicio propio del curso: el reductor de la etapa 9.5 con la regla β de la sección 6.3 de
Pierce.</small>
:::

::: predecir 9-7-03 ¿Un índice negativo?
La regla β baja uno el resultado. ¿Puede eso dar un índice negativo? Cada frase es verdadera o
falsa.

<small>Fuente: TAPL-6.3.1, el ejercicio 6.3.1 de Pierce.</small>
:::

[Solución del ejercicio 9-7-03](./soluciones-9-7.md#ejercicio-9-7-03)
