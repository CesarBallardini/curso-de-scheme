---
search: false
---

# Soluciones de la sección 9.7

Soluciones de los ejercicios de la sección «[9.7 Términos sin nombres](./seccion-9-7.md)» del
[capítulo 9](./index.md), en el orden de su [práctica](./practica-9-7.md).

## Ejercicio 9-7-01 — A índices y de vuelta {#ejercicio-9-7-01}

**Ejemplos primero.** La solución de abajo elige $x_1$, $x_2$, …, el primero que no esté tomado:

| Llamada | Valor |
|---|---|
| `(con-nombres 'a)` | `a` |
| `(con-nombres '(λ (λ (1 0))))` | `(λ x1 (λ x2 (x1 x2)))` |
| `(con-nombres '(λ (0 x1)))` | `(λ x2 (x2 x1))` |
| `(con-nombres '((λ 0) (λ (λ (0 1)))))` | `((λ x1 x1) (λ x1 (λ x2 (x2 x1))))` |
| `(con-nombres '(λ ((λ (1 0)) 0)))` | `(λ x1 ((λ x2 (x1 x2)) x1))` |

En la tercera fila, $x_1$ es una libre: la λ tiene que llamarse de otro modo. En la cuarta, las dos
λ de afuera no se rodean, y las dos se llaman $x_1$.

**Los casos**, uno por clase de término sin nombres:

- un **índice** $k$: el nombre de la λ que está $k$ más afuera;
- una **libre**: queda como está;
- una **abstracción** `(λ M)`: un nombre nuevo $x$, y la abstracción `(λ x M')`, con `M'` el cuerpo
  con nombres, sabiendo que ahora $x$ es la λ más cercana;
- una **aplicación**: las dos partes con nombres.

**El acumulador.** El caso del índice necesita los nombres de las λ de alrededor, que no están en
el índice: se juntan al bajar, como `ligadas` en el ejercicio 6-4-20, en una lista `nombres`, de la
más cercana a la más lejana. El índice $k$ es `(list-ref nombres k)`, que cuenta desde 0 como los
índices. Para elegir un nombre nuevo hacen falta, además, las libres del término entero, que no
cambian al bajar: se calculan una vez, con `libres-sin-nombres`, y viajan en otro argumento,
`tomados`. En los cuatro pasos, con `(λ (λ (1 0)))`:

1. El resultado esperado es $\lambda x_1.\lambda x_2.(x_1\,x_2)$, o el mismo con otros nombres.
2. Es una abstracción; su cuerpo es `(λ (1 0))`.
3. Se elige $x_1$, y se supone que la recursión da el cuerpo con `nombres` igual a `(x1)`:
   $\lambda x_2.(x_1\,x_2)$, donde el 1 se leyó como la posición 1 de `(x2 x1)`.
4. Se arma `(λ x1 …)` con ese cuerpo.

El nombre nuevo lo da `nombre-nuevo` de la etapa 9.3: `(nombre-nuevo 'x tomados-aqui)` da el
primero de `x1`, `x2`, … que no está en la lista, y la lista es `(append nombres tomados)`.

**Una versión intermedia que falla.** Elegir el nombre mirando solo `nombres`, sin las libres:
`(con-nombres '(λ (0 x1)))` da `(λ x1 (x1 x1))`, cuyos índices son `(λ (0 0))`: la λ capturó a la
libre. Las colecciones del capítulo no lo delatan, porque ninguna de sus libres se llama $x_1$,
$x_2$, …; por eso Verificar prueba también libres con los nombres de uso común. Y elegir el nombre
mirando solo las libres, sin `nombres`, da a todas las λ anidadas el mismo nombre:
`(con-nombres '(λ (λ (1 0))))` sería `(λ x1 (λ x1 (x1 x1)))`, con índices `(λ (λ (0 0)))`.

::: solucion 9-7-01
:::

**Las ambigüedades.** El enunciado no fija los nombres, y no tiene por qué: cualquier elección que
cumpla las dos reglas da un término α-equivalente, y por eso la propiedad que se pide es la de los
índices, `(en-indices-de-bruijn (con-nombres t))` igual a `t`. Tampoco dice qué hacer con un índice
libre, que apunta afuera del término: no hay ninguno, porque el enunciado lo excluye, y
`list-ref` daría un error.

**Las dos propiedades de Pierce.** Pierce pide dos: volver e ir da la escritura sin nombres de
partida, e ir y volver da un término α-equivalente al de partida. En este curso son la misma, porque
la α-equivalencia se define con los índices (ejercicio 6-4-21): que `(con-nombres (en-indices-de-bruijn t))`
sea α-equivalente a `t` quiere decir que sus índices son los de `t`, que es la primera propiedad con
`(en-indices-de-bruijn t)` en lugar de `t`.

**Lo que Verificar no ve.** Verificar compara los índices del resultado, no los nombres: pasa
cualquier solución que elija nombres correctos, también una que elija siempre nombres distintos para
todas las λ. Mira que el resultado sea un término con nombres (sin números, cada λ con un símbolo) y
que las libres conserven el suyo. Para ver si los nombres esquivan las libres, repite cada término
de las colecciones con los nombres que eligió `con-nombres` puestos como libres debajo de todas sus
λ: una solución que no mira las libres vuelve a elegir los mismos y captura.

**Otras soluciones.** Con niveles, como la otra solución del ejercicio 6-4-20 pero al revés: cada λ
guarda su nivel (cuántas λ la rodean) junto con su nombre, en una lista de asociación, y el índice
$k$ a nivel $n$ es de la λ de nivel $n - k - 1$, que se busca con `assv`. Esta elige $v_1$, $v_2$, …

::: solucion 9-7-01 por-niveles
:::

**Las tablas.** En la primera, cada índice se cuenta desde la aparición hacia afuera; en la segunda,
cualquier nombre que cumpla las dos reglas es correcto.

**Referencias.** Las conversiones son las de la sección 6.1 de *Types and Programming Languages*,
de Benjamin Pierce (ejercicios 6.1.1 y 6.1.5), con las libres con su nombre en lugar de un contexto.
La ida es la del ejercicio 6-4-20.

## Ejercicio 9-7-02 — Desplazar y sustituir {#ejercicio-9-7-02}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `(desplazado 3 0 2)` | `5` | un índice solo es libre |
| `(desplazado 3 1 0)` | `0` | es menor que el corte |
| `(desplazado 1 0 '(λ (0 (1 z))))` | `(λ (0 (2 z)))` | debajo de la λ, el corte es 1 |
| `(sustituido-sin-nombres 'a 0 '(0 (λ 1)))` | `(a (λ a))` | debajo de la λ, el 0 de afuera es el 1 |
| `(sustituido-sin-nombres '(1 (λ 0)) 0 '(λ (1 0)))` | `(λ ((2 (λ 0)) 0))` | lo que entra sube uno |
| `(sustituido-sin-nombres 'a 0 '(1 2))` | `(1 2)` | no se baja nada |

**Los casos.** Los dos siguen la forma del término, como `en-indices-de-bruijn`: un índice, una
libre, una abstracción y una aplicación. Solo el índice y la abstracción tienen trabajo.

**`desplazado`.** El enunciado habla de «$n$ λ de `t`» y de $c + n$: en lugar de contar $n$ aparte,
el corte crece en uno en cada λ. En los cuatro pasos, con `(desplazado 1 0 '(λ (0 (1 z))))`:

1. El resultado esperado es `(λ (0 (2 z)))`: el 0 es de la λ y el 1 es libre.
2. Es una abstracción, con el cuerpo `(0 (1 z))`.
3. Se supone que la recursión desplaza el cuerpo con el corte 1, el de una λ más: `(0 (2 z))`.
4. Se vuelve a poner la λ adelante.

**`sustituido-sin-nombres`.** El mismo molde: en un índice, `s` si es `j` y el índice si no; en una
abstracción, la sustitución sigue en el cuerpo con `j + 1` y con `s` subido uno,
`(desplazado 1 0 s)`. Subirlo en cada λ, de a uno, es subirlo $n$ al llegar, como pide el
enunciado.

**Una versión intermedia que falla.** En `desplazado`, olvidar el corte al entrar en la λ y llamar
con el mismo `c`: `(desplazado 1 0 '(λ (0 (1 z))))` da `(λ (1 (2 z)))`, y el 0, que era de la λ,
ahora apunta afuera. En `sustituido-sin-nombres`, no subir `s` en la λ:
`(sustituido-sin-nombres '(1 (λ 0)) 0 '(λ (1 0)))` da `(λ ((1 (λ 0)) 0))`, y el 1 de `s`, que
apuntaba afuera, ahora es la variable de la λ de `t`: es la captura de la etapa 9.3, con números.

::: solucion 9-7-02
:::

**Las ambigüedades.** Pierce define la sustitución de este modo, sin bajar los índices, y deja la
bajada para la regla β; otros autores escriben una sola operación que hace las dos cosas (la otra
solución del ejercicio 9-7-03). El enunciado fija la de Pierce, y Verificar la prueba como está
escrita: una sustitución que baja los índices mayores que `j` da otra respuesta en
`(sustituido-sin-nombres 'a 0 '(1 2))`.

**Lo que Verificar no ve.** Verificar compara los términos sin nombres exactamente: la escritura es
única, así que toda solución correcta da la misma lista. La comparación con `sustituido` pone en un
contexto a la variable sustituida y a todas las libres, para que lo que entra tenga índices libres
y el desplazamiento se note: con la variable primero en la colección de la cátedra y en la de los
términos codificados, y al final en la de los ocultos. No mira si `desplazado` se escribió sin mirar el ejemplo.

**Otras soluciones.** Contar las λ atravesadas en un argumento más, `n`, como dice el enunciado, y
subir `s` una sola vez, en $n$, al encontrar el índice $j + n$.

::: solucion 9-7-02 contando-las-lambda
:::

**Las tablas.** El mismo índice libre se escribe distinto a distinta profundidad: en la segunda fila
de la primera tabla, el 1 y el 2 son la misma variable de afuera, y por eso suben los dos. En la
segunda tabla, el contexto `(x a)` es el de `en-indices-con-ligadas`: el resultado con nombres,
pasado a índices con ese contexto, da lo mismo que la sustitución sin nombres. La cuarta fila es la
que con nombres pide renombrar.

**Referencias.** Las definiciones son las de la sección 6.2 de Pierce (ejercicios 6.2.2, 6.2.5 y
6.2.7). La propiedad que relaciona las dos sustituciones es la del ejercicio 6.2.8 de Pierce, que
aquí se comprueba en los términos de las colecciones en lugar de demostrarse.

## Ejercicio 9-7-03 — Un reductor sin nombres {#ejercicio-9-7-03}

**Ejemplos primero.** Con $\lambda x.(\lambda y.(y\,x)\;\;\lambda z.z)$, del término de la cátedra:

| Término | Qué pasa |
|---|---|
| `(λ ((λ (0 1)) (λ 0)))` | el redex está debajo de la λx: su cuerpo `(0 1)` tiene un índice libre, la $x$ |
| `(λ ((λ 0) 0))` | `(λ 0)` subido es `(λ 0)`; en lugar del 0 queda `((λ 0) 1)`, y bajado, `((λ 0) 0)` |
| `(λ 0)` | el argumento 0 sube a 1, entra en lugar del 0 y baja a 0: la forma normal, $\lambda x.x$ |

Con nombres: $\lambda x.(\lambda y.(y\,x)\;\;\lambda z.z) \to_\beta \lambda x.(\lambda z.z\;\;x) \to_\beta \lambda x.x$,
dos pasos también. Con tope 1, `forma-normal-sin-nombres` da `sin-forma-normal`.

**`reducido-sin-nombres`** es la fórmula de la sección, escrita con las dos funciones del bloque:
`(desplazado -1 0 (sustituido-sin-nombres (desplazado 1 0 N) 0 M))`, con `N` el operando del redex y
`M` el cuerpo de su operador.

**`paso-normal-sin-nombres`** es `paso-normal` de la etapa 9.4 con la interfaz sin nombres: un
índice y una libre no tienen paso; en una abstracción, el paso está en el cuerpo; en una aplicación,
la aplicación misma si es un redex, si no el operador, y si no el operando. **`forma-normal-sin-nombres`**
es `forma-normal` de la etapa 9.5 con este paso fijo.

**Una versión intermedia que falla.** Sacar la bajada final: `((λ (λ (1 (0 2)))) 0)` da
`(λ (2 (0 2)))` en lugar de `(λ (1 (0 1)))`, y en el término entero el 2 apunta a una λ que no
existe. Sacar la subida del argumento: `((λ 0) 0)` da `-1`, un índice negativo. Es la pregunta de la
tabla.

::: solucion 9-7-03
:::

**Las ambigüedades.** El enunciado fija el orden normal y el significado del tope, como la etapa 9.5:
`tope` cuenta los pasos permitidos, y con la suma de dos y tres, que llega en seis, `6` da el cinco
de Church y `5` da `sin-forma-normal`.

**Lo que Verificar no ve.** Compara cada paso y cada forma normal exactamente, porque son términos
sin nombres. No mira cómo se escribió la regla β: pasa cualquier versión que dé el término correcto,
como la de abajo. Una curiosidad: bajar el resultado con corte 1 en lugar de 0 también es correcto,
porque los únicos índices que el corte 1 deja sin bajar, además de los ligados, son los que apuntan
a la λ del redex, y después de sustituir no queda ninguno.

**Otras soluciones.** Las tres operaciones en una pasada: `instanciado` recorre el cuerpo con la
cantidad $j$ de λ atravesadas; el índice $j$ es la variable del redex, y en su lugar entra el
argumento subido $j$; los mayores que $j$ apuntan más afuera que el redex, y bajan uno; los menores
quedan. Es otra manera usual de escribir la regla β.

::: solucion 9-7-03 en-una-pasada
:::

**La tabla.** Las frases responden la pregunta de Pierce: en la regla β completa, la bajada nunca da
un índice negativo, porque después de sustituir no queda ningún índice que apunte a la λ del redex;
sí lo da una regla sin la subida del argumento.

**Referencias.** La regla β sin nombres es la de la sección 6.3 de Pierce, y la tabla responde su
ejercicio 6.3.1. El reductor es el de las etapas 9.4 y 9.5.
