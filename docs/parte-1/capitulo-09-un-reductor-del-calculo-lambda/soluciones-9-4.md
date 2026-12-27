---
search: false
---

# Soluciones de la sección 9.4

Soluciones de los ejercicios de la sección «[9.4 Redex y un paso en cada orden](./seccion-9-4.md)»
del [capítulo 9](./index.md): los dos ★ del texto y los de su [práctica](./practica-9-4.md), en el
orden de la práctica.

## Ejercicio 9-4-01 — Los redex de un término {#ejercicio-9-4-01}

**Ejemplos primero.**

| Término | `redexes` | Cantidad |
|---|---|---|
| `x` | `()` | 0 |
| `((λ x (x a)) b)` | el término entero | 1 |
| `(λ x (x ((λ y y) x)))` | `((λ y y) x)`, bajo la λ | 1 |
| `(((λ x x) (λ y y)) ((λ z z) w))` | el operador y el operando | 2 |
| `((λ x ((λ y y) x)) ((λ z z) a))` | el término, `((λ y y) x)` y `((λ z z) a)` | 3 |
| `(((λ x x) a) ((λ x x) a))` | `((λ x x) a)`, dos veces | 2 |

**`redex?`.** No es recursiva: mira la raíz del término y su operador. El orden de las preguntas
importa: primero si es una aplicación, porque `operador-de` solo tiene sentido en una aplicación. Con
`and`, la segunda pregunta no se hace si la primera da `#f`.

**`redexes`: los casos.** Los de `libres` de la etapa 9.2, uno por clase de término. Una variable
no tiene redex. Una abstracción tiene los de su cuerpo: la λ no agrega ninguno, porque no es una
aplicación. Una aplicación tiene los de sus dos partes, y la aplicación misma, si es un redex, se
pone adelante.

**El diseño en cuatro pasos**, con `((λ x ((λ y y) x)) ((λ z z) a))`:

1. El resultado esperado es la lista del término entero, `((λ y y) x)` y `((λ z z) a)`.
2. Es una aplicación, y es un redex: su operador es una abstracción.
3. Se supone que `redexes` ya da los de las partes: `(((λ y y) x))` para el operador, porque la λ
   deja pasar los de su cuerpo, y `(((λ z z) a))` para el operando.
4. Se pegan las dos listas, en ese orden, con `append`, y el término entero va adelante, con `cons`.

**Una versión intermedia que falla.** Poner el redex después de los de sus partes:

```scheme sin-ejecutar
        ((redex? t)
         (append (redexes (operador-de t))
                 (redexes (operando-de t))
                 (list t)))
```

Encuentra los mismos redex, pero en **posorden**: el término de arriba da `((λ y y) x)`,
`((λ z z) a)` y al final el término entero. El primero de la lista ya no es el de más afuera, y
Verificar compara el orden. Otra versión que falla quita los repetidos, con `agregado` de la sección
3.8: `(((λ x x) a) ((λ x x) a))` daría un solo redex, y tiene dos.

**`cantidad-de-redex` y `forma-normal?`** salen de la lista: su largo, y si es vacía.

::: solucion 9-4-01
:::

**Las ambigüedades.** «Los redex de un término» puede ser un conjunto, sin repetidos y sin orden.
El enunciado pide una lista, con un elemento por cada lugar del término donde hay un redex, y en
preorden, porque es lo que necesita la etapa: el primero de la lista es el que reduce el orden
normal, y cada lugar se reduce por separado. Un redex escrito igual en dos lugares cuenta dos veces,
como en el ejercicio 6-5-01.

**Lo que Verificar no ve.** Las pruebas comparan `redexes` letra por letra, en el orden del
enunciado. `redex?` y `forma-normal?` se comparan como booleanos: cualquier valor que no sea `#f`
vale por `#t`. Verificar no ve si `cantidad-de-redex` y `forma-normal?` usan `redexes` o recorren el
término otra vez.

**Otras soluciones.** `cantidad-de-redex` y `forma-normal?` sin armar la lista, por casos: la
cantidad suma 1 por cada aplicación que es un redex, y `forma-normal?` deja de mirar en el primer
redex que encuentra, porque `and` se detiene en el primer `#f`. Sobre un término grande con un redex
cerca de la raíz, no recorre el resto.

::: solucion 9-4-01 sin-armar-la-lista
:::

Y `redexes` sin `append`, con una lista que acumula lo que va después: `redexes-delante` pone los
redex de un término delante de `resto`. Los del operando se ponen primero delante de `resto`, y los
del operador delante de esos, así que el orden es el mismo.

::: solucion 9-4-01 con-acumulador
:::

**Referencias.** El ejercicio 4 de la Guía 1 de la cátedra pregunta, para varios términos, si están
en forma normal; el ejercicio 2 de los parciales pide marcar los redex. El ejercicio 6-5-01 los
contó a mano.

## Ejercicio 9-4-02 — Un paso en cada orden {#ejercicio-9-4-02}

**Ejemplos primero.**

| Término | `paso-normal` | `paso-aplicativo` |
|---|---|---|
| `x` | `#f` | `#f` |
| `((λ x (x x)) ((λ y y) a))` | `(((λ y y) a) ((λ y y) a))` | `((λ x (x x)) a)` |
| `((λ x ((λ y y) x)) ((λ z z) a))` | `((λ y y) ((λ z z) a))` | `((λ x x) ((λ z z) a))` |
| `(λ z ((λ x (x x)) ((λ y y) z)))` | `(λ z (((λ y y) z) ((λ y y) z)))` | `(λ z ((λ x (x x)) z))` |
| `((x y) ((λ z z) w))` | `((x y) w)` | `((x y) w)` |
| $\Omega$ | $\Omega$ | $\Omega$ |

**Primero, la regla β.** Las dos funciones reducen redex, así que conviene escribir antes
`reducido`, la del ejemplo 9-4-buscar-y-reducir: de `(λ x M)` aplicada a `N`, `(sustituido N x M)`.

**`paso-normal`: los casos.** Los de la sección, en orden: variable, abstracción, redex, otra
aplicación. Los dos casos que buscan adentro tienen la misma forma: se pide el paso de una parte, y
si no es `#f`, se vuelve a armar el término con la parte nueva. En la aplicación que no es un redex
hay dos búsquedas encadenadas: si el operador da `#f`, se busca en el operando.

**El diseño en cuatro pasos**, con `(λ z ((λ x (x x)) ((λ y y) z)))`:

1. El resultado esperado es `(λ z (((λ y y) z) ((λ y y) z)))`.
2. Es una abstracción: el paso está en su cuerpo.
3. Se supone que `paso-normal` ya da el paso del cuerpo, `(((λ y y) z) ((λ y y) z))`, que es
   reducir el cuerpo, un redex.
4. Se arma la abstracción con el mismo parámetro y el cuerpo nuevo. Si el paso del cuerpo hubiera
   sido `#f`, la respuesta sería `#f`.

**Una versión intermedia que falla.** Armar sin preguntar:

```scheme sin-ejecutar
        ((abstraccion? t)
         (crea-abstraccion (parametro-de t) (paso-normal (cuerpo-de t))))
```

`(paso-normal '(λ f (λ x (f x))))` da `(λ f (λ x #f))`: el `#f` del fondo quedó adentro de dos λ,
como si fuera un cuerpo. En la aplicación, lo mismo impide pasar al operando: `((x y) ((λ z z) w))`
daría `(#f ((λ z z) w))`. El `#f` dice «aquí no hay paso», y cada caso tiene que mirarlo antes de
armar.

**`paso-aplicativo`.** Los mismos casos, con la aplicación misma al final: primero el operador,
después el operando, y solo si ninguno tiene paso, el redex. Una versión que falla pone el redex
primero, como en el orden normal, y es justamente el orden normal: en
`((λ x (x x)) ((λ y y) a))` copiaría el argumento sin reducirlo.

::: solucion 9-4-02
:::

**Las ambigüedades.** «El redex de más adentro a la izquierda» se puede leer de dos maneras: el
primero en preorden que no tiene otro adentro, o el de más profundidad. El enunciado fija la
primera, que es la de la sección 6.5 y la de la cátedra: en `((λ x ((λ y y) x)) ((λ z z) a))`, el
`((λ y y) x)` del operador va antes que el `((λ z z) a)` del operando, aunque los dos estén a la
misma profundidad, y también iría antes si el del operando estuviera más hondo. Otra pregunta es qué
devolver en una forma normal: el enunciado pide `#f`, y no el mismo término, para que el paso de
$\Omega$, que es $\Omega$, se distinga de no tener paso.

**Lo que Verificar no ve.** Las pruebas comparan los pasos letra por letra, también los que
renombran, porque el enunciado pide reducir con `sustituido`, la del bloque. Con otra sustitución
que eligiera otros nombres, los pasos serían α-equivalentes a los de la referencia y no pasarían: la
etapa usa los nombres de Verificar para que las formas normales de la 9.5 sean las de las tablas. No
ve si se usan las funciones del ejercicio 9-4-01, ni cuántas veces se recorre el término.

**Otras soluciones.** Preguntar antes con `forma-normal?` dónde está el paso, en lugar de probar y
mirar si dio `#f`. Cada caso queda más corto y se lee como la definición, pero cada pregunta recorre
la parte entera: en un término hondo, el mismo subtérmino se recorre muchas veces.

::: solucion 9-4-02 preguntando-antes
:::

Y con la lista de `redexes`: el orden normal elige el primero, el aplicativo el primero sin otro
adentro, y el paso cambia ese redex por su reducido. Como un redex puede aparecer dos veces, se
cambia solo su **primera** aparición en preorden, que es el lugar elegido: si el mismo redex
apareciera antes en preorden, estaría antes en la lista.

::: solucion 9-4-02 con-la-lista
:::

**Referencias.** La reducción mecánica de la sección 11.2 de MacLennan busca el redex y lo reduce;
el `step` del motor de Verificar es este mismo `paso-normal`, en TypeScript. Las estrategias son las
de la cátedra y las del ejemplo 6-5-estrategias.

## Ejercicio 9-4-05 — Un paso, a mano y por programa {#ejercicio-9-4-05}

**Cómo se busca.** Para el orden normal, leer el término de izquierda a derecha y detenerse en el
primer paréntesis que abre una aplicación cuyo operador es una λ: ese es el redex. Para el
aplicativo, seguir mirando adentro de ese redex, primero en el operador y después en el operando: si
hay otro, se sigue buscando adentro de él, y el elegido es el primero que no tiene ninguno. Después,
escribir el término entero con ese redex cambiado por su reducido, y el resto igual.

::: solucion 9-4-05
:::

**Por programa.** Cada respuesta es lo que dan `paso-normal` y `paso-aplicativo` del ejercicio
9-4-02, escrito como lista:

```scheme sin-ejecutar
(paso-normal '((λ x ((λ y y) x)) ((λ z z) a)))        ; ⇒ ((λ y y) ((λ z z) a))
(paso-aplicativo '((λ x ((λ y y) x)) ((λ z z) a)))    ; ⇒ ((λ x x) ((λ z z) a))
(paso-normal '(((λ f (λ x (x f))) x) (λ u (u u))))   ; ⇒ ((λ x1 (x1 x)) (λ u (u u)))
```

**Lo que Verificar no ve.** Las casillas se comparan salvo el nombre de las variables ligadas, así
que `((λ w (w x)) (λ u (u u)))` vale en la fila del renombre, como en el ejercicio 6-5-02. Cambiar
una variable libre da ✗.

**Referencias.** Es el inciso c del ejercicio 2 de los parciales de la cátedra, de a un paso, con
los términos del ejercicio 6-5-01 y del ejemplo 6-5-estrategias.

## Ejercicio 9-4-03 — Otras estrategias {#ejercicio-9-4-03}

**Ejemplos primero.**

| Término | Por nombre | Por valor |
|---|---|---|
| `((λ x a) Ω)` | `a` | `((λ x a) Ω)`: reduce Ω |
| `((λ x (x x)) ((λ y y) a))` | `(((λ y y) a) ((λ y y) a))` | `((λ x (x x)) a)` |
| `(λ x ((λ y y) x))` | `#f` | `#f` |
| `(x ((λ y y) z))` | `#f` | `(x z)` |
| `((λ x x) (f a))` | `(f a)` | `#f`: `(f a)` no es un valor |

**`paso-segun`: la forma.** Devuelve una función, así que su cuerpo termina con una función: la de
un paso, definida adentro con `define`, como `dos-veces` de la sección 5.1 devolvía una `lambda`. La
función de adentro tiene que llamarse a sí misma para buscar en las partes, y por eso tiene nombre.
Ve `lugares` y `listo?`, los argumentos de `paso-segun`, en todos sus llamados.

**Los casos.** Una variable no tiene paso; una abstracción, el de su cuerpo, solo si `cuerpo` está en
la lista (`pertenece?` de la sección 3.8). En una aplicación, la lista de lugares se recorre como
cualquier lista: si está vacía, no hay paso; si no, se prueba el primer lugar, y si da `#f`, el
resto. Probar un lugar es un `cond` con tres casos, uno por símbolo, y cada caso es uno de los de
`paso-normal`: reducir el redex, si `listo?` acepta su operando, o buscar en una parte y volver a
armar.

**El diseño en cuatro pasos**, con `((paso-segun '(operador operando redex) valor?) '((λ x (x x)) ((λ y y) a)))`:

1. El resultado esperado es `((λ x (x x)) a)`: la llamada por valor reduce el argumento antes.
2. Es una aplicación: se prueban los lugares en orden.
3. `operador`: el paso de `(λ x (x x))` es `#f`, porque es una λ y `cuerpo` no está en la lista.
   `operando`: el paso de `((λ y y) a)` se supone hecho; es un redex con un valor como argumento, y
   da `a`.
4. Gana `operando`: se arma `((λ x (x x)) a)`, y `redex` ya no se prueba.

**Una versión intermedia que falla.** Una función que no se llama a sí misma, sino a `paso-normal`,
para buscar en las partes:

```scheme sin-ejecutar
          ((eq? lugar 'operador)
           (let ((operador (paso-normal (operador-de t))))
             ...))
```

Con los lugares del orden normal funciona, y con los demás falla en cuanto hay que buscar adentro.
Por valor, `(((λ x (x x)) ((λ y y) a)) b)` tiene que dar `(((λ x (x x)) a) b)`, pero el operador se
busca con el orden normal, que copia el argumento sin reducirlo: da `((((λ y y) a) ((λ y y) a)) b)`.
El paso de una parte es el de la misma estrategia.

**B.** `valor?` es una disyunción, `or`. La llamada por nombre mira solo `redex` y `operador`, con
`cualquiera`: no entra en las λ ni en el operando. La llamada por valor mira `operador`, `operando`
y `redex`, en ese orden, con `valor?`. Las dos son valores que da `paso-segun`, definidos con
`define` sin paréntesis alrededor del nombre, como cualquier otro valor.

::: solucion 9-4-03
:::

**Las tablas.** La de la parte B muestra que ninguna estrategia gana en todo. El orden normal es el
único de los cuatro que siempre llega a la forma normal cuando existe; la llamada por nombre tampoco
se pierde en un argumento que no se usa, pero no entra en las λ, y se detiene antes. La llamada por
valor y el orden aplicativo pueden no terminar con un argumento que no se usa. La de la parte C
muestra el costo: la llamada por nombre repite trabajo cuando el argumento se usa dos veces; la
llamada por valor lo hace aunque el argumento no se use. La llamada por necesidad toma lo mejor de
las dos.

**Las ambigüedades.** Pierce define la llamada por valor sobre términos cerrados, donde un argumento
que no da ningún paso es siempre una λ. Con variables libres, el enunciado decide dos cosas. Una
variable es un valor, así que `((λ x x) y)` se reduce. Y en `((x y) ((λ z z) w))`, donde el
operador no es un valor ni da un paso, `paso-por-valor` busca igual en el operando y da
`((x y) w)`; los contextos de Felleisen y Flatt del ejercicio 9-4-04 no entran en ese operando,
porque `(x y)` no es un valor. En los términos cerrados, las dos definiciones dan los mismos pasos.

La parte C no pide escribir la llamada por necesidad. Compartir el argumento entre sus copias pide
otra representación de los términos, con el argumento guardado aparte y reducido una sola vez, como
la que usan Maraist, Odersky y Wadler. El curso la retoma en la Parte III, con el intérprete
perezoso de la sección 4.2 de *Structure and Interpretation of Computer Programs*, que recuerda el
valor de cada argumento.

**Lo que Verificar no ve.** Las pruebas comparan los pasos letra por letra, porque el bloque trae
`sustituido` y `reducido`. No ven cómo se recorre la lista de lugares, ni si `paso-por-nombre` y
`paso-por-valor` se definieron con `paso-segun` o con una recursión propia: el enunciado lo pide, y
la solución lo hace. `valor?` se compara como booleano.

**Otras soluciones.** Una `lambda` que, para buscar en una parte, vuelve a pedir
`(paso-segun lugares listo?)`: es la misma estrategia, así que no hace falta darle nombre. Cada
llamada arma una función nueva, pero todas hacen lo mismo. `or` elige el primer intento que no es
`#f`, y `and` corta un intento en cuanto algo falta.

::: solucion 9-4-03 otra-vez-paso-segun
:::

**Referencias.** El ejercicio 5.3.6 de *Types and Programming Languages* pide adaptar las reglas de
evaluación a la β completa, al orden normal y a la evaluación perezosa; su sección 5.1 compara las
cuatro estrategias sobre un mismo término. La llamada por necesidad, con el argumento compartido,
es la de *The call-by-need lambda calculus*, de Maraist, Odersky y Wadler.

## Ejercicio 9-4-04 — Contextos de evaluación {#ejercicio-9-4-04}

**Ejemplos primero.**

| Término | Contexto | Redex |
|---|---|---|
| `((λ x x) (λ y y))` | `()` | el término entero |
| `((λ x (x x)) ((λ y y) a))` | `((λ x (x x)) ())` | `((λ y y) a)` |
| `(((λ x (λ y (y x))) ((λ z z) a)) (λ w w))` | `(((λ x (λ y (y x))) ()) (λ w w))` | `((λ z z) a)` |
| `(λ x ((λ y y) x))` | `#f`: es un valor | |
| `((x y) ((λ z z) w))` | `#f`: `(x y)` no se parte | |

**`rellenado`: los casos.** Los de la gramática. El agujero solo, `()`, se cambia por el término.
En una aplicación, el agujero está en el operador o en el operando, y la gramática dice cuál: en
$(V\;E)$ el operador es un valor, y en $(E\;M)$, no, porque un contexto nunca es un valor. Se rellena
esa parte y se vuelve a armar la aplicación.

**`particion`: los casos.** Siguen la gramática en el otro sentido. Un valor no se parte. En una
aplicación, si el operador no es un valor, el agujero va en él: se parte el operador, y al contexto
que da se le agrega el operando, `(E M)`. Si el operador es un valor y el operando no, el agujero va
en el operando, `(V E)`. Si los dos son valores, la aplicación misma es el redex, con el contexto
`()`, salvo que el operador sea una variable: entonces no hay paso. Cuando la parte que se parte da
`#f`, el término entero da `#f`.

**El diseño en cuatro pasos**, con `(((λ x (λ y (y x))) ((λ z z) a)) (λ w w))`:

1. El resultado esperado es el par del contexto `(((λ x (λ y (y x))) ()) (λ w w))` y el redex
   `((λ z z) a)`.
2. El operador, `((λ x (λ y (y x))) ((λ z z) a))`, no es un valor: el agujero va en él.
3. Se supone que la partición del operador ya da `((λ x (λ y (y x))) ())` y `((λ z z) a)`.
4. El contexto es ese contexto aplicado al operando, `(λ w w)`; el redex es el mismo.

**Una versión intermedia que falla.** Buscar el redex con la llamada por valor del ejercicio 9-4-03,
que prueba el operando cuando el operador no da paso:

```scheme sin-ejecutar
        ((and (not (valor? (operador-de t))) (particion (operador-de t)))
         ...)
        ((and (not (valor? (operando-de t))) (particion (operando-de t)))
         ...)
```

En `((x y) ((λ z z) w))` da el contexto `((x y) ())`, que no está en la gramática: `(x y)` no es un
valor, y $(V\;E)$ pide uno. La gramática no deja pasar al operando hasta que el operador termina.

::: solucion 9-4-04
:::

**Las ambigüedades.** Felleisen y Flatt escriben el agujero $[\,]$. En Scheme no se puede usar
`[]`: el informe R5RS reserva los corchetes, y Racket los lee como paréntesis. El enunciado usa
`()`, la lista vacía, que no es un término y no se confunde con una variable. El resultado es un par,
como pide el enunciado: Scheme lo escribe `(((λ x (x x)) ()) (λ y y) a)`, con el redex pegado al
contexto, porque el `cdr` es una lista. Por eso los ejemplos muestran el `car` y el `cdr` por
separado.

**Lo que Verificar no ve.** `particion` se compara exacta, porque la partición de un término es
única y no elige ningún nombre. `rellenado` se prueba con la propiedad del enunciado, con el
contexto y el redex de cada subtérmino de las colecciones, y con otro término en el agujero. Verificar
no ve si `rellenado` usa la gramática o busca el agujero: las dos sirven para los contextos de la
gramática.

**Otras soluciones.** Un `rellenado` que no mira la gramática, sino de qué lado está el agujero, con
`con-agujero?`. Es más general: sirve para cualquier término con un agujero.

::: solucion 9-4-04 buscando-el-agujero
:::

**Por programa.** La tabla de la parte C sale de repetir la partición: cada paso es
`(rellenado (car p) (reducido (cdr p)))`. En los términos cerrados, ese paso es el de
`paso-por-valor` del ejercicio 9-4-03.

**Referencias.** Los contextos de evaluación y el paso estándar son los del capítulo 6 de
*Programming Languages and Lambda Calculi*, que demuestra que la partición es única; la tabla es su
ejercicio 6.1, con un término propio. El libro sigue con máquinas que evitan partir el término en
cada paso, las máquinas CC, CK y CEK, que el curso deja para la Parte IV.
