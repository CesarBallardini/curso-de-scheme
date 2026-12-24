---
search: false
---

# Soluciones de la sección 9.3

Soluciones de los ejercicios de la sección «[9.3 Sustitución sin captura](./seccion-9-3.md)» del
[capítulo 9](./index.md): el ★ del texto y los de su [práctica](./practica-9-3.md), en el orden de
la práctica.

## Ejercicio 9-3-01 — La sustitución sin captura {#ejercicio-9-3-01}

**Ejemplos primero.**

| Llamada | Valor | Regla |
|---|---|---|
| `(nombre-nuevo 'y '(f y x))` | `y1` | |
| `(nombre-nuevo 'y1 '(y1 f))` | `y2` | |
| `(nombre-nuevo 'x2 '(x2 z))` | `x1` | |
| `(sustituido '(f a) 'x 'x)` | `(f a)` | 1 |
| `(sustituido '(f a) 'x 'y)` | `y` | 2 |
| `(sustituido '(f a) 'x '(x y))` | `((f a) y)` | 3, 1 y 2 |
| `(sustituido '(f a) 'x '(λ x (x y)))` | `(λ x (x y))` | 4 |
| `(sustituido '(f a) 'x '(λ z (x z)))` | `(λ z ((f a) z))` | 5 |
| `(sustituido '(f a) 'x '(λ f (f a)))` | `(λ f (f a))` | 5: $x$ no está en el cuerpo |
| `(sustituido '(f a) 'x '(λ f (x f)))` | `(λ f1 ((f a) f1))` | 6 |

**`nombre-nuevo`: los casos.** Son dos tareas. La primera es la raíz del nombre: sus caracteres sin
las cifras del final. Como `string->list` da los caracteres desde el principio, conviene darlos
vuelta con `reverse`: las cifras del final quedan adelante, y quitarlas es saltear mientras el
primero sea una cifra, el molde de «saltear» de la sección 3.2. `sin-cifras-adelante` tiene tres
casos: la lista vacía, una cifra adelante (se saltea y se sigue) y cualquier otro carácter (se
devuelve la lista como está). Al volver a dar vuelta la lista y pasarla a cadena, queda la raíz.

La segunda tarea es probar `r1`, `r2`, `r3`, … hasta encontrar uno libre. Es una recursión sobre el
número, que empieza en 1: `primer-nombre-libre` arma el candidato con `nombre-numerado` y, si está
tomado, sigue con el siguiente número. Termina siempre, porque `tomados` es una lista finita y los
candidatos son todos distintos.

**Una versión intermedia que falla.** Pegar el número al nombre entero, sin buscar la raíz:

```scheme sin-ejecutar
(define (nombre-nuevo x tomados)
  (primer-nombre-libre (symbol->string x) 1 tomados))
```

`(nombre-nuevo 'y '(y))` da `y1`, bien, pero `(nombre-nuevo 'y1 '(y1))` da `y11`, y
`(nombre-nuevo 'x2 '(x2))`, `x21`. Evita la captura igual, pero no es la regla del enunciado, y en una
reducción larga los nombres crecen en cada renombre. Verificar compara `nombre-nuevo` letra por letra.

**`sustituido`: los casos.** Una cláusula por regla. Las de la variable y la aplicación son
directas. Para la abstracción, el orden de las preguntas importa: primero si el parámetro es `x`
(regla 4), y solo después las dos preguntas de la regla 5, con `libre-en?`. La regla 6 queda en el
`else`.

**El diseño en cuatro pasos**, con `(sustituido 'y 'x '(λ y (x y)))`:

1. El resultado esperado es `(λ y1 (y y1))`.
2. Es una abstracción con parámetro `y`, distinto de `x`; `y` está libre en `y`, y `x` está libre en
   el cuerpo `(x y)`: es la regla 6.
3. El nombre nuevo es `(nombre-nuevo 'y (union (libres 'y) (libres '(x y))))`, es decir, `y1`. Se
   supone que `sustituido` ya sabe hacer el renombre del cuerpo, `(sustituido 'y1 'y '(x y))`, que
   da `(x y1)`, y la sustitución sobre el cuerpo renombrado, `(sustituido 'y 'x '(x y1))`, que da
   `(y y1)`.
4. Se arma la abstracción con el nombre nuevo y ese cuerpo: `(λ y1 (y y1))`.

Las dos llamadas del paso 3 son sobre términos más chicos que el original: el cuerpo, o el cuerpo
renombrado, que tiene el mismo tamaño que el cuerpo. Por eso la recursión termina.

**Una versión intermedia que falla.** Sin la regla 6, como `reemplazado` del ejemplo 9-3-captura: la
regla 5 en toda abstracción que no liga `x`.

```scheme sin-ejecutar
        ((eq? (parametro-de m) x) m)
        (else (crea-abstraccion (parametro-de m)
                                (sustituido n x (cuerpo-de m))))
```

`(sustituido 'w 'x '(λ w (w x)))` da `(λ w (w w))`. La prueba de las libres lo delata: las de
$[w/x]\;\lambda w.(w\,x)$ tienen que ser $\{w\}$, y las de `(λ w (w w))` son ninguna.

**Otra versión que falla.** Con la regla 6, pero con el renombre hecho a ciegas, con `reemplazado`
en lugar de `sustituido`:

```scheme sin-ejecutar
         (crea-abstraccion z (sustituido n x (reemplazado (crea-variable z)
                                                          (parametro-de m)
                                                          (cuerpo-de m))))
```

Anda en todos los ejemplos de arriba, porque sus cuerpos no tienen otras λ. Falla en
`(sustituido 'y 'x '(λ y (λ y1 (x y))))`: el renombre de `y` por `y1` entra en `(λ y1 (x y))` y da
`(λ y1 (x y1))`, donde la `y1` nueva queda ligada por la λ de adentro. El resultado es
`(λ y1 (λ y1 (y y1)))`, que no es el término correcto, `(λ y1 (λ y2 (y y1)))`. El renombre también
es una sustitución, y tiene que evitar su propia captura.

::: solucion 9-3-01
:::

**Las ambigüedades.** El enunciado fija qué nombres están tomados: las libres de `n` y las del
cuerpo. Las fuentes dicen otras cosas parecidas: el proyecto 5 del MIT busca un símbolo que no
aparezca en ningún lado, ligado o libre, y la regla 6 de la cátedra pide uno que no esté libre ni en
$N$ ni en $M$. Las tres evitan la captura; la del enunciado es la del motor de Verificar, y es la que
da los mismos nombres que esperan las tablas `; comparar: beta`. Agregar a `tomados` el parámetro o
`x` no cambia nada: en la regla 6 ya están.

**Lo que Verificar no ve.** Las pruebas comparan `nombre-nuevo` letra por letra, y también
`sustituido` en las reglas 1 a 3 y en seis casos de la regla 6 donde el enunciado fija el nombre
nuevo: en ellos no hay otras ligadas que el parámetro, así que también pasa una solución que toma
como ocupados todos los nombres que aparecen. Los demás casos se comparan **salvo renombre**, con
los índices de De Bruijn del ejercicio 6-4-20. Así pasa una solución que renombra de más, por
ejemplo en toda λ cuyo parámetro está libre en `n`, aunque `x` no esté en el cuerpo: su resultado es
α-equivalente al correcto. El enunciado pide renombrar solo en la regla 6, y la etapa 9.4 trae la
solución de referencia, que es la que hace coincidir las formas normales con las de las tablas.

**Otras soluciones.** La raíz del nombre también sale sin listas, con `string-length`, `string-ref`
y `substring` de la sección 1.3: se cuenta, desde el final, cuántos caracteres seguidos son cifras, y
la raíz es la subcadena de antes.

::: solucion 9-3-01 con-subcadenas
:::

La regla 6 se puede ver como un renombre seguido de la regla 5. `renombrada` hace el renombre α de
una abstracción, $\lambda y.M$ a $\lambda z.[z/y]M$, y `sustituido` se llama sobre la abstracción
renombrada: como `z` no está libre en `n`, esa llamada cae en la regla 5. Hay una llamada más, pero
cada regla queda más cerca de su enunciado.

::: solucion 9-3-01 con-renombre-aparte
:::

**Referencias.** La sustitución por casos, con el renombre que evita la captura, es la del capítulo
10 de MacLennan, sobre los cálculos abstractos, que en su ejercicio 10.17 pide completar el caso de
la abstracción, y la del capítulo 5 de *Types and Programming Languages*, que llega a ella después
de los dos intentos fallidos del ejemplo 9-3-captura. El nombre nuevo como un símbolo que no aparece
es el del proyecto 5 del curso 6.001 del MIT, que lo usa para desazucarar formas especiales sin
capturar nombres; eso vuelve en la Parte III, con las macros.

## Ejercicio 9-3-02 — Las reglas de cada paso {#ejercicio-9-3-02}

**Ejemplos primero.**

| Sustitución | Reglas |
|---|---|
| $[(f\,a)/x]\;x$ | 1 |
| $[(f\,a)/x]\;(x\,y)$ | 3, 1, 2 |
| $[(f\,a)/x]\;\lambda x.(x\,y)$ | 4 |
| $[(g\,z)/x]\;\lambda w.(w\,x)$ | 5, 3, 2, 1 |
| $[(f\,a)/x]\;\lambda f.(f\,a)$ | 5, 3, 2, 2 |
| $[y/x]\;\lambda y.(x\,y)$ | 6, 3, 2, 1, 3, 1, 2 |

**Los casos.** Son los de `sustituido`, y cada uno devuelve un par: el resultado y las reglas. Una
variable da la lista de dos elementos `(n 1)` o `(m 2)`. La regla 4 da `(m 4)`. Los casos
recursivos reciben pares de las partes y arman uno nuevo:

- en la aplicación, el resultado es la aplicación de los dos `car`, y las reglas son el 3 seguido de
  las del operador y las del operando, con `append`;
- en la regla 5, el resultado es la abstracción con el `car` del cuerpo, y las reglas, el 5 seguido
  de las del cuerpo;
- en la regla 6 hay dos llamadas encadenadas: la del renombre, cuyo `car` es el cuerpo renombrado, y
  la de la sustitución sobre ese cuerpo. Las reglas son el 6, las del renombre y las de la
  sustitución. `let*` las ordena: la segunda llamada usa el resultado de la primera.

**El diseño en cuatro pasos**, con $[y/x]\;\lambda y.(x\,y)$:

1. El resultado esperado es `((λ y1 (y y1)) 6 3 2 1 3 1 2)`.
2. Es la regla 6, con `y1` como nombre nuevo.
3. Se supone que la función ya da el par del renombre, `((x y1) 3 2 1)`, y el de la sustitución sobre
   `(x y1)`, `((y y1) 3 1 2)`.
4. Se arma `(λ y1 (y y1))` con el `car` del segundo, y las reglas con el 6 y los dos `cdr`.

**Una versión intermedia que falla.** Las reglas de la aplicación con `cons` en lugar de `append`:

```scheme sin-ejecutar
(cons 3 (cons (cdr izquierda) (cdr derecha)))
```

`(sustitucion-con-reglas '(f a) 'x '(x y))` da `(((f a) y) 3 (1) 2)`: la lista de reglas del
operador quedó como un elemento. Las reglas de las dos partes son dos listas, y lo que se quiere es
una sola, con los elementos de las dos.

::: solucion 9-3-02
:::

**Las ambigüedades.** La cátedra numera las reglas, pero no dice en qué orden se citan cuando una
aplicación tiene dos partes, ni qué se escribe en la regla 6. El enunciado fija el orden de la
resolución a mano: de izquierda a derecha, y en la regla 6, el renombre antes que la sustitución,
como en la sección 6.4, donde $\lambda z.[w/x][z/w](w\,x) = \lambda z.[w/x](z\,x)$. También fija que
la regla 5 sigue con el cuerpo aunque no haya ninguna $x$: es lo que dicen las seis reglas, aunque a
mano se podría parar antes y escribir el cuerpo sin cambios.

**Lo que Verificar no ve.** Las listas de reglas se comparan letra por letra: el enunciado las fija.
El resultado se compara salvo renombre.

**Otras soluciones.** Dos recorridos, uno por cada parte del par: el resultado es el de
`sustituido`, y `reglas` sigue el mismo camino que `sustituido` y solo junta los números. En la
regla 6, `reglas` necesita el cuerpo renombrado para seguir, y lo pide a `sustituido`. Es más fácil
de leer, pero recorre el término dos veces.

::: solucion 9-3-02 dos-recorridos
:::

**Referencias.** El formato es el de las resoluciones de los parciales de la cátedra, que citan la
regla de cada sustitución; el ejercicio 6-4-03 lo pidió a mano, en su tabla de clasificación.

## Ejercicio 9-3-03 — Encontrar la captura {#ejercicio-9-3-03}

**Cómo se busca un caso.** Las dos funciones del bloque difieren de `sustituido` en la abstracción,
así que el término `m` tiene que tener una λ que no ligue `x`, con `x` libre en su cuerpo.

- **A.** `reemplazado` difiere de `sustituido` justo en la regla 6. Hace falta que el parámetro de
  esa λ esté libre en `n`: la captura de la sección 6.4, $[w/x]\;\lambda w.(w\,x)$, da `(λ w (w w))`
  en lugar de `(λ w1 (w1 w))`. Los dos no son α-equivalentes: en uno, el argumento se aplica a sí
  mismo; en el otro, a la $w$ de afuera.
- **B.** `renombrado-siempre` difiere de `sustituido` en la regla 5, donde no hacía falta renombrar.
  En $[w/x]\;\lambda z.(z\,x)$, $z$ no está libre en $w$, y `sustituido` da `(λ z (z w))`;
  `renombrado-siempre` da `(λ z1 (z1 w))`. Es el mismo término salvo el nombre de la ligada.

**Una versión intermedia que falla.** Para A, una terna sin la segunda condición de la regla 6:
`(list 'w 'x '(λ w (w z)))`. La λ tiene el nombre de la libre de `n`, pero `x` no está en el cuerpo,
y no entra nada: `reemplazado` y `sustituido` dan `(λ w (w z))`. Verificar lo dice con la prueba de
que `x` sea libre en `m`.

::: solucion 9-3-03
:::

**Lo que Verificar no ve.** Cualquier terna que cumpla lo pedido pasa: las pruebas aplican copias de
`reemplazado`, `renombrado-siempre` y `sustituido` a la terna y comparan los resultados. Para A
piden que no sean α-equivalentes; para B, que no sean iguales y que sí sean α-equivalentes. La
pregunta de la parte C tiene su respuesta en la tabla: `renombrado-siempre` renombra de más, pero
nunca captura, así que siempre da un término α-equivalente al de `sustituido`; `reemplazado`, no.

**Otras soluciones.** Otras ternas: la del ejemplo 9-3-captura, $[(f\,y)/x]\;\lambda y.(x\,y)$, para
A; y una aplicación de dos abstracciones, para B, en la que se renombran las dos sin que haga falta.

::: solucion 9-3-03 otros-casos
:::

**Referencias.** Es la manera de elegir ejemplos de la sección 2.8, para los casos de un `cond`:
un dato por cada condición que distingue un caso de otro. Aquí, la condición es la de la regla 6.

## Ejercicio 9-3-04 — Sustitución simultánea {#ejercicio-9-3-04}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(sustituido-a-la-vez '() '(x y))` | `(x y)` |
| `(sustituido-a-la-vez '((x . (f a))) 'x)` | `(f a)` |
| `(sustituido-a-la-vez '((x . y) (y . x)) '(x y))` | `(y x)` |
| `(sustituido-a-la-vez '((x . a) (y . b)) '(λ x (x y)))` | `(λ x (x b))` |
| `(sustituido-a-la-vez '((x . y) (y . b)) '(λ y (x y)))` | `(λ y1 (y y1))` |

Hoot escribe el par `(x . (f a))` como `(x f a)`, porque su `cdr` es una lista (sección 1.3); la
tabla es la misma.

**Los casos.** Los de `sustituido`, con la tabla en lugar de un solo par:

- una variable se busca en la tabla con `valor-de`, y si no está, queda como estaba: las reglas 1 y
  2 para todos los pares a la vez;
- una aplicación sustituye en sus dos partes con la misma tabla: la regla 3;
- en una abstracción $\lambda y.M$, el par de $y$, si lo hay, sale de la tabla para el cuerpo, con
  `sin-clave`: la regla 4 para ese par, y la 5 o la 6 para los demás.

**El renombre.** Falta decidir cuándo hay captura. Un término $N_i$ entra en el cuerpo solo si su
$x_i$ está libre en él, así que `libres-que-entran` junta las libres de esos términos. Si $y$ está
entre ellas, se renombra, como en la regla 6.

**Una versión intermedia que falla.** El nombre nuevo con los mismos tomados que en `sustituido`,
las libres que entran y las del cuerpo:

```scheme sin-ejecutar
(nombre-nuevo y (union entran (libres (cuerpo-de m))))
```

Con la tabla `((x . y) (y1 . a))` y el término $\lambda y.(x\,y)$, el nombre nuevo es `y1`, que no
está libre en `y` ni en `(x y)`. Pero `y1` es una clave: el cuerpo renombrado, `(x y1)`, pasa por la
tabla, y la `y1` nueva se cambia por `a`. El resultado, `(λ y1 (y a))`, perdió la variable ligada.
Con una sola variable sustituida esto no pasa, porque la $x$ ya está entre las libres del cuerpo;
con varias, el nombre nuevo tampoco puede ser una de las claves que quedan, y hay que agregar
`(dominio resto)` a los tomados.

::: solucion 9-3-04
:::

**Por qué no es lo mismo que de a una.** Sustituir de a una, primero $[N_1/x_1]$ y después
$[N_2/x_2]$, da otro término cuando $N_1$ tiene libre a $x_2$: la segunda sustitución cambia también
lo que acaba de entrar. La sustitución simultánea no vuelve a mirar lo que puso. Si es $N_2$ el que
tiene libre a $x_1$, da lo mismo, porque $x_1$ ya se sustituyó antes. El intercambio
$[y/x, x/y]$ es el caso más chico que no se puede hacer de a una sin una variable auxiliar.

**Lo que Verificar no ve.** Los resultados se comparan salvo renombre: el enunciado no fija el
nombre nuevo. Una solución que renombra cada vez que el parámetro está libre en algún término de la
tabla pasa, aunque a veces renombre de más.

**Otras soluciones.** Esa versión prudente: más simple, porque no pregunta qué términos entran.

::: solucion 9-3-04 renombre-prudente
:::

**Referencias.** La sustitución simultánea es la que usan los libros de cálculo lambda para definir
la reducción de varios redex a la vez y para los entornos de los evaluadores: un entorno es una
tabla de variables a valores. El evaluador del capítulo 10 lleva una tabla así, el entorno, en
lugar de sustituir.
