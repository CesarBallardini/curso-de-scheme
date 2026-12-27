---
prev:
  text: "9.3 Sustitución sin captura"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-3
next:
  text: "9.5 La forma normal con un tope"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-5
---

# 9.4 Redex y un paso en cada orden

Bruce MacLennan, en la sección 11.2 de su libro, describe lo que tendría que hacer un programa que
redujera como se reduce a mano: **buscar** un redex, **reducirlo** con la sustitución, renombrando
cuando dos nombres chocan, y **repetir** hasta que no quede ninguno. MacLennan lo descarta por
costoso y escribe en su lugar un reductor que guarda las ligaduras en un contexto y no sustituye.
Este proyecto escribe el que él deja de lado, porque es el que sigue una por una las reglas de la
cátedra. La etapa 9.3 escribió la sustitución. Esta escribe las otras
dos piezas de un paso: encontrar los redex de un término, y reducir el que elige una estrategia,
en orden normal o en orden aplicativo. La repetición, con un tope que asegura que el programa
termina, es de la etapa 9.5.

La sección 6.5 contó redex y eligió el de cada estrategia a mano. Es el inciso a del ejercicio 2 de
los parciales, marcar los redex, y cada paso del inciso c, la reducción con la estrategia indicada.
Por programa, las dos preguntas son recorridos de un término como los de la etapa 9.2: un caso por
clase de término. Los dos órdenes difieren solamente en **dónde** buscan el redex; lo que hacen con
él es igual.

::: actividad Antes de empezar
Con lápiz y papel, sobre el término $\lambda z.(\lambda x.(x\,x)\;\;(\lambda y.y\;z))$:

1. Marcar sus redex. ¿Cuántos hay? ¿Alguno contiene a otro?
2. ¿Cuál reduce el orden normal? ¿Cuál el aplicativo? Escribir el término que queda en cada caso.
3. Los dos redex están adentro de una λ. ¿Los reduciría Scheme, antes de que alguien llame a la
   función?
4. ¿Qué queda después de un paso en $\Omega = (\lambda x.(x\,x)\;\;\lambda x.(x\,x))$? ¿Y en
   $\lambda f.\lambda x.(f\,x)$?

La pregunta 4 son los dos extremos: un paso que da el mismo término, y un término sin ningún paso.
:::

## Qué es un redex, como función

Un **redex** es una aplicación cuyo operador es una abstracción: $(\lambda x.M\;N)$. Con la interfaz
del ejercicio 6-4-06, la definición se escribe casi como se dice: `redex?` pregunta si el término es
una aplicación y si su operador es una abstracción. No mira el operando, que puede ser cualquier
término, ni lo que hay adentro del cuerpo.

Tres términos que no son redex muestran los límites de la definición. $(f\;\lambda y.y)$ es una
aplicación cuyo operador es una variable, y la regla β pide una abstracción. $((\lambda
x.x\;\;y)\;z)$ tiene como operador un redex, pero un redex no es una abstracción: el término entero
no es un redex, aunque tiene uno adentro. Y $\lambda x.(\lambda y.y\;x)$ es una abstracción, con un
redex en el cuerpo: tampoco es un redex.

## La lista de los redex

Los redex de un término se encuentran recorriéndolo entero, con el molde de `libres` de la etapa 9.2:

- una variable no tiene redex;
- una abstracción tiene los de su cuerpo;
- una aplicación tiene los de su operador y los de su operando, y además ella misma, si es un redex.

La lista sale en un orden fijo, el **preorden**: cada redex va antes que los que tiene adentro, y de
dos que no se contienen, el de la izquierda va primero. Es el orden en que aparecen sus paréntesis de
apertura al leer el término de izquierda a derecha. Así, el primero de la lista es el redex de más
afuera a la izquierda, el que reduce el orden normal. Un redex que aparece en dos lugares va dos
veces: son dos redex distintos, aunque se escriban igual, y reducir uno no reduce el otro.

El árbol de $(\lambda x.(\lambda y.y\;x)\;\;(\lambda z.z\;a))$, el término de tres redex del
ejercicio 6-5-01, con cada redex marcado en la aplicación que lo forma y numerado en preorden:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.55, fontsize=12]
  ordering=out
  label="tres redex, en preorden"
  labelloc=b
  r1 [label="@ 1", color="#e8590c", penwidth=2.5]
  lx [label="λx"]
  r2 [label="@ 2", color="#e8590c", penwidth=2.5]
  ly [label="λy"]
  y [label="y"]
  x [label="x"]
  r3 [label="@ 3", color="#e8590c", penwidth=2.5]
  lz [label="λz"]
  z [label="z"]
  a [label="a"]
  r1 -> lx
  r1 -> r3
  lx -> r2
  r2 -> ly
  r2 -> x
  ly -> y
  r3 -> lz
  r3 -> a
  lz -> z
}
```

El recorrido visita la raíz, después el operador y después el operando: el 1 es el término entero,
el 2 está en el cuerpo de su operador, y el 3 es su operando. La lista es la de los tres en ese
orden. Su largo es la **cantidad de redex** de 6-5-01, y un término está en **forma normal** cuando
la lista es vacía. Las dos preguntas se responden con la lista; también se pueden responder sin
armarla, como muestran las soluciones.

## Buscar y reducir

Reducir un redex es la regla β: $(\lambda x.M\;N)$ da $[N/x]M$. Con `sustituido` de la etapa 9.3, es
una sola llamada, que el ejemplo llama `reducido`. El ejemplo sigue después, a mano, la búsqueda de
cada orden sobre el término de la actividad.

::: ejemplo 9-4-buscar-y-reducir Buscar el redex y reducirlo
<small>Fuente: ML-11-ej1, la reducción mecánica que describe la sección 11.2 de MacLennan, en la
notación de la cátedra.</small>
:::

- **`redex?`.** Las cuatro primeras formas son los casos de arriba: un redex, una variable aplicada,
  un redex como operador y una abstracción con un redex adentro. Solo la primera da `#t`.
- **`reducido`.** Recibe un redex y saca sus tres partes con los selectores: el parámetro y el
  cuerpo del operador, y el operando. `(reducido '((λ x (x a)) b))` es `(sustituido 'b 'x '(x a))`,
  que da `(b a)`. El paso de $\Omega$ es $\Omega$: `equal?` diría que el resultado es el mismo
  término.
- **El renombre viene con `sustituido`.** En $(\lambda f.\lambda x.(x\,f)\;\;x)$, la $x$ que entra
  quedaría capturada por $\lambda x$, y la regla 6 renombra el parámetro: el resultado es
  $\lambda x_1.(x_1\,x)$. Es el primer paso del ejercicio 6-5-02, que allí se resolvió con $w$. El
  nombre `x1` es el que elige el motor de Verificar, así que los pasos del reductor coinciden letra
  por letra con los de esas tablas.
- **El término de la sección.** `t` es $\lambda z.(\lambda x.(x\,x)\;\;(\lambda y.y\;z))$. No es un
  redex, porque es una abstracción; su cuerpo sí lo es. El orden normal mira primero la raíz: al ser
  una λ, baja a su cuerpo, y el cuerpo es un redex, el primero que encuentra. Lo reduce, y la λ de
  afuera se vuelve a armar con `crea-abstraccion`, alrededor del resultado:
  $\lambda z.((\lambda y.y\;z)\;\;(\lambda y.y\;z))$. El argumento entró sin reducir, y quedó
  copiado dos veces.
- **El orden aplicativo** también baja al cuerpo, pero antes de reducirlo busca un redex en sus dos
  partes. El operador, $\lambda x.(x\,x)$, no tiene: su cuerpo aplica una variable. El operando
  $(\lambda y.y\;z)$ es un redex sin otro adentro, y es el que se reduce. El cuerpo se vuelve a armar
  con el mismo operador y el operando reducido, y después la λ de afuera:
  $\lambda z.(\lambda x.(x\,x)\;\;z)$.

Para variar el ejemplo, cambiar el operando por $(\lambda y.y\;\lambda w.w)$, o el operador por
$\lambda x.(\lambda u.u\;x)$, que tiene un redex en su cuerpo, y seguir la búsqueda de cada orden
antes de ejecutar.

El ejemplo arma cada paso a mano, porque conoce la forma del término. Un programa no la conoce, y
tiene que hacer la búsqueda en cualquier término: esa es la etapa.

## Un paso en orden normal

El orden normal reduce el primer redex del preorden. No hace falta armar la lista para encontrarlo:
alcanza con recorrer el término en el mismo orden y detenerse en el primero. Un paso no devuelve el
redex, sino el **término entero** con ese redex reducido, así que cada caso vuelve a armar lo que
recorrió:

- en una variable no hay paso;
- en una abstracción, el paso está en el cuerpo, y la λ se vuelve a armar alrededor del cuerpo nuevo;
- en una aplicación que es un redex, el paso es reducirla;
- en otra aplicación, el paso está en el operador, y la aplicación se vuelve a armar con el operador
  nuevo y el mismo operando; si el operador no tiene ningún paso, está en el operando.

Cuando no hay paso, la respuesta es `#f`, como la de `member` cuando no encuentra el elemento (la
sección 5.2): la firma lo dice con `(o-falso termino)`. Un término nunca es `#f`, así que la
respuesta no se confunde con un término. Cada caso que busca adentro pregunta si la búsqueda dio
`#f` antes de armar nada: un operador sin paso no se arma, sino que da lugar a buscar en el
operando.

Es la misma especificación que usa Verificar para corregir las tablas `; comparar: beta` del
capítulo 6: el `step` de su motor tiene exactamente estos cuatro casos, en este orden, y reduce
cada redex con la sustitución de la etapa 9.3. Por eso las formas normales que dé la etapa 9.5 son
las que esas tablas aceptan, con los mismos nombres.

## Un paso en orden aplicativo

El orden aplicativo reduce primero el redex **de más adentro a la izquierda**: el primero del
preorden que no tiene ningún otro adentro. Los casos son los mismos, en otro orden. En una aplicación,
primero se busca un paso en el operador; si no hay, en el operando; y solo si ninguno tiene, la
aplicación misma, si es un redex. Antes de aplicar una abstracción se terminan de reducir las dos
partes: la abstracción y el argumento.

En $(\lambda x.(\lambda y.y\;x)\;\;(\lambda z.z\;a))$, el árbol de arriba, el orden normal reduce el
1, y da $(\lambda y.y\;\;(\lambda z.z\;a))$. El aplicativo busca primero en el operador, entra en la
λ y encuentra el 2, que no tiene otro adentro: da $(\lambda x.x\;\;(\lambda z.z\;a))$. El 3 espera
su turno, porque está a la derecha del 2.

Los dos órdenes **entran en las λ**: un redex bajo una λ también se reduce. Es el cálculo lambda,
no Scheme, que nunca entra en el cuerpo de una `lambda` que nadie llamó (la sección 6.5): para el
cálculo, una forma normal no tiene redex en ningún lugar. Las estrategias que no entran en las λ,
como la de Scheme o la de Haskell, están en la práctica.

Quedan tres casos para tener presentes. Cuando un término tiene un solo redex, los dos órdenes eligen
el mismo, y cuando dos redex están uno al lado del otro sin otro adentro, también: el de la
izquierda es a la vez el de más afuera y el de más adentro. Y $\Omega$ tiene un solo redex, cuyo
paso es otra vez $\Omega$: el paso da un término, no `#f`, aunque repetirlo no lleve a ningún lado.
Que un término no tenga paso no depende del orden: los dos dan `#f` exactamente en las formas
normales.

## La etapa

La etapa son dos ejercicios. El primero encuentra los redex; el segundo, con ellos, da un paso.

::: ejercicio 9-4-01 Los redex de un término
★ **(1)** Escribir, con la interfaz de los términos que trae el bloque:

- `redex?`, que dice si un término es un redex: una aplicación cuyo operador es una abstracción;
- `redexes`, que da la lista de los redex de un término en preorden: un redex va antes que los que
  tiene adentro, y de dos que no se contienen, el de la izquierda va primero. Un redex que aparece
  en dos lugares va dos veces;
- `cantidad-de-redex`, que dice cuántos redex tiene un término;
- `forma-normal?`, que dice si un término no tiene ningún redex.

```scheme sin-ejecutar
(redex? '((λ x (x a)) b))                       ; ⇒ #t
(redex? '(f (λ y y)))                           ; ⇒ #f
(redexes '((λ x ((λ y y) x)) ((λ z z) a)))
; ⇒ (((λ x ((λ y y) x)) ((λ z z) a)) ((λ y y) x) ((λ z z) a))
(cantidad-de-redex '(λ x (x ((λ y y) x))))      ; ⇒ 1
(forma-normal? '(λ f (λ x (f (f x)))))          ; ⇒ #t
```

Verificar prueba las cuatro con los términos del ejercicio 6-5-01, con un redex repetido y con
cada término de las tres colecciones del capítulo, y compara la lista de `redexes` en el orden del
enunciado.

<small>Fuente: FRSF-guia1-ej4, el ejercicio 4 de la Guía 1 de la cátedra, que pregunta si un término
está en forma normal; marcar los redex es el inciso a del ejercicio 2 de sus parciales.</small>
:::

[Solución del ejercicio 9-4-01](./soluciones-9-4.md#ejercicio-9-4-01)

::: ejercicio 9-4-02 Un paso en cada orden
★ **(2)** El bloque trae la interfaz de los términos, los conjuntos de la sección 3.8, `libre-en?` y
`libres` de la etapa 9.2, `cifra?` de la 9.1, `nombre-nuevo` y `sustituido` de la 9.3, y las cuatro
funciones del ejercicio 9-4-01. Escribir:

- `paso-normal`, que recibe un término y devuelve el que queda al reducir su redex de más afuera a
  la izquierda, el primero de `(redexes t)`, o `#f` si el término está en forma normal;
- `paso-aplicativo`, lo mismo con el redex de más adentro a la izquierda, el primero de
  `(redexes t)` que no tiene ningún otro redex adentro.

Un redex $(\lambda x.M\;N)$ se reduce con `(sustituido N x M)`, la de la etapa 9.3.

```scheme sin-ejecutar
(paso-normal '((λ x (x x)) ((λ y y) a)))       ; ⇒ (((λ y y) a) ((λ y y) a))
(paso-aplicativo '((λ x (x x)) ((λ y y) a)))   ; ⇒ ((λ x (x x)) a)
(paso-normal '(λ z ((λ x (x x)) ((λ y y) z))))
; ⇒ (λ z (((λ y y) z) ((λ y y) z)))
(paso-aplicativo '(λ z ((λ x (x x)) ((λ y y) z))))
; ⇒ (λ z ((λ x (x x)) z))
(paso-normal '((λ f (λ x (x f))) x))           ; ⇒ (λ x1 (x1 x))
(paso-normal '(λ f (λ x (f x))))               ; ⇒ #f
```

Verificar compara los pasos letra por letra con los de la solución de referencia, que es la del
motor de las tablas: términos donde los dos órdenes eligen distinto, un redex bajo una λ, $\Omega$,
cuyo paso es $\Omega$, un paso que renombra, formas normales, y los seis primeros pasos de cada
término de las tres colecciones.

<small>Ejercicio propio del curso, sobre las estrategias de la cátedra (FRSF-lambda-estrategias) y el
ejemplo 6-5-estrategias.</small>
:::

[Solución del ejercicio 9-4-02](./soluciones-9-4.md#ejercicio-9-4-02)

## Lo que viene

La práctica da un paso a mano en cada orden sobre ocho términos; escribe una sola función que recibe
la estrategia, dónde buscar el redex y cuándo puede entrar un argumento, y con ella las llamadas por
nombre y por valor, que no entran en las λ (Scheme reduce por valor, y Haskell, por necesidad: la
llamada por nombre sin repetir trabajo); y parte cada término en el redex y
su **contexto de evaluación**, el término con un agujero donde estaba el redex, como lo hacen
Felleisen y Flatt.

La sección 9.5 repite el paso hasta la forma normal. Un paso de $\Omega$ da $\Omega$, y repetirlo no
termina nunca: un contador de pasos, que baja en cada llamada, asegura que el programa sí termina, y
responde `sin-forma-normal` cuando se acaba. Su bloque trae `paso-normal` y `paso-aplicativo`
hechos, y la estrategia llega como argumento.

Ejercicios de esta sección: [Práctica 9.4](./practica-9-4.md).
