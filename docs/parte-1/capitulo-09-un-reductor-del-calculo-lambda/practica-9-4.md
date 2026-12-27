# Práctica de la sección 9.4

Ejercicios de la sección «[9.4 Redex y un paso en cada orden](./seccion-9-4.md)» del
[capítulo 9](./index.md). Los dos marcados con ★, «Los redex de un término» y «Un paso en cada
orden», son la cuarta etapa del proyecto y están en el texto de la sección. Los de esta página son
variaciones y ampliaciones de la etapa, ordenadas por dificultad: no hacen falta para seguir con el
proyecto, y quedan fuera del tiempo de la semana. Si sobra tiempo, **9-4-05** se hace en unos
veinte minutos y deja los dos órdenes en la mano: un paso de cada uno sobre ocho términos, como en
el ejercicio 2 de los parciales. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-9-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Los bloques de código traen la interfaz de los términos del ejercicio 6-4-06, las funciones de
conjuntos de la sección 3.8, `libre-en?` y `libres` de la etapa 9.2, `cifra?` de la 9.1,
`nombre-nuevo` y `sustituido` de la 9.3, y las funciones de los dos ★ de esta etapa, en su solución
de referencia. Verificar prueba cada función con términos fijos y con las tres colecciones de
términos del capítulo.

## Dificultad (1)

::: predecir 9-4-05 Un paso, a mano y por programa
**(1)** En la primera tabla, escribir como lista el término que queda después de **un paso en orden
normal**; en la segunda, después de **un paso en orden aplicativo**. Los términos de los pedidos
están en la notación de la cátedra. La λ se escribe con el botón λ de la casilla o tecleando `\`.

Si un paso tiene que renombrar, cualquier nombre nuevo sirve: las respuestas se comparan salvo el
nombre de las variables ligadas. Después, comprobar cada respuesta con `paso-normal` y
`paso-aplicativo` del ejercicio 9-4-02.

<small>Ejercicio propio del curso: el inciso c del ejercicio 2 de los parciales de la cátedra, de a
un paso.</small>
:::

[Solución del ejercicio 9-4-05](./soluciones-9-4.md#ejercicio-9-4-05)

## Dificultad (3)

::: ejercicio 9-4-03 Otras estrategias
**(3)** El orden normal y el aplicativo son dos maneras de elegir dónde buscar el paso. *Types and
Programming Languages*, de Benjamin Pierce, describe otras, que no entran en las λ: la **llamada por
nombre** y la **llamada por valor**. Cada estrategia es un `paso` distinto, y todas se pueden armar
con una sola función.

**A.** Escribir `paso-segun`, que recibe una lista `lugares` de los símbolos `redex`, `operador`,
`operando` y `cuerpo`, y un predicado `listo?` sobre términos, y devuelve la función de un paso de
esa estrategia, que recibe un término y da el término nuevo o `#f`:

- en una variable no hay paso;
- en una abstracción, se busca un paso en el cuerpo solo si `cuerpo` está en `lugares`;
- en una aplicación, se prueban los otros lugares en el orden de la lista, y gana el primero que da
  un paso: `redex` reduce la aplicación misma, si es un redex y su operando cumple `listo?`;
  `operador` busca un paso en el operador, y `operando`, en el operando. Un lugar que no está en la
  lista no se mira.

El bloque trae `cualquiera`, el `listo?` que acepta cualquier argumento. Con él, los dos órdenes de
la etapa son dos estrategias:

```scheme sin-ejecutar
((paso-segun '(redex operador operando cuerpo) cualquiera) t)   ; es (paso-normal t)
((paso-segun '(operador operando redex cuerpo) cualquiera) t)   ; es (paso-aplicativo t)
```

**B.** Escribir `valor?`, que dice si un término es un **valor**: una abstracción o una variable.
Pierce, que trabaja con términos cerrados, solo cuenta las abstracciones; aquí los términos pueden
tener variables libres, y una variable cuenta como valor, como en Felleisen y Flatt. Definir, con
`paso-segun`:

- `paso-por-nombre`: no entra en las λ ni en el operando, y reduce el redex de afuera sin mirar su
  argumento;
- `paso-por-valor`: no entra en las λ; busca antes un paso en el operador y en el operando, y reduce
  un redex solo si su argumento es un valor.

En la primera tabla, decir a dónde llega cada estrategia si se repite su paso hasta que da `#f`.

**C.** La **llamada por necesidad**, la de Haskell, reduce como la llamada por nombre, pero no
copia el trabajo: el argumento se reduce la primera vez que hace falta, y todas sus copias ven el
resultado. En la segunda tabla, decir cuántas veces se reduce el argumento con cada estrategia.

Verificar compara los pasos letra por letra con los de la referencia, en los seis primeros pasos de
cada término de las tres colecciones, para los dos órdenes, para la búsqueda de derecha a izquierda
`'(operando operador redex cuerpo)` y para las dos llamadas; y prueba lugares sueltos y `listo?`.

<small>Fuentes: TAPL-5.3.6, CBN-3-estandar. El ejercicio 5.3.6 de *Types and Programming
Languages* pide adaptar las reglas de evaluación a otras estrategias; la reducción estándar por
necesidad es la de Maraist, Odersky y Wadler en *The call-by-need lambda calculus*.</small>
:::

::: predecir 9-4-03 Partes B y C
:::

[Solución del ejercicio 9-4-03](./soluciones-9-4.md#ejercicio-9-4-03)

::: ejercicio 9-4-04 Contextos de evaluación
**(3)** *Programming Languages and Lambda Calculi*, de Matthias Felleisen y Matthew Flatt, escribe
dónde ocurre un paso con un **contexto de evaluación**: el término con un **agujero** en el lugar del
redex. Su cálculo reduce **por valor**, sin entrar en las λ, y sus contextos son los de esta
gramática, donde $M$ es un término cualquiera y $V$ un valor, una abstracción o una variable:

$$
E \;=\; [\,] \;\mid\; (E\;M) \;\mid\; (V\;E)
$$

El agujero va en el operador mientras el operador no sea un valor, y en el operando cuando el
operador ya lo es. Así, cada término que tiene un paso se parte de **una sola** manera en un contexto
$E$ y un redex $(\lambda x.M\;V)$, con un valor como argumento, y el paso es $E[[V/x]M]$: el contexto
con el redex reducido en el agujero. En Scheme, el agujero se escribe `()`, la lista vacía, que no es
un término. El bloque trae `valor?`.

**A.** Escribir `rellenado`, que recibe un contexto y un término, y devuelve el término que queda al
poner el término en el agujero.

**B.** Escribir `particion`, que recibe un término y devuelve el par `(contexto . redex)` de su paso
por valor, o `#f` si no tiene ninguno: si es un valor, o si en el lugar del agujero hay una
aplicación cuyo operador es una variable, como en $(f\,a)$ o en $((x\,y)\;(\lambda z.z\;w))$, donde
el operador $(x\,y)$ no es un valor y no se puede partir. Para cualquier `p` que no sea `#f`,
`(rellenado (car p) (cdr p))` es el término.

```scheme sin-ejecutar
(rellenado '((λ x x) ()) 'a)                     ; ⇒ ((λ x x) a)
(rellenado '((() b) c) '(f a))                   ; ⇒ (((f a) b) c)
(car (particion '((λ x (x x)) ((λ y y) a))))     ; ⇒ ((λ x (x x)) ())
(cdr (particion '((λ x (x x)) ((λ y y) a))))     ; ⇒ ((λ y y) a)
(particion '(λ x ((λ y y) x)))                   ; ⇒ #f
```

**C.** En la tabla, escribir el contexto y el redex de cada paso de la reducción por valor de
$((\lambda x.\lambda y.(y\,x)\;\;(\lambda z.z\;a))\;\;\lambda w.w)$. La λ se escribe con el botón λ de
la casilla o tecleando `\`, y el agujero, `()`.

Verificar compara `particion` exacta con la de la referencia en cada subtérmino de las tres
colecciones (la partición es única), comprueba la propiedad de `rellenado` y prueba los casos sin
paso.

<small>Fuentes: PLLC-ej-contextos-de-evaluacion, PLLC-6.1. Los contextos de evaluación y la
reducción estándar son los del capítulo 6 de *Programming Languages and Lambda Calculi*, y la tabla
es su ejercicio 6.1, con un término propio.</small>
:::

::: predecir 9-4-04 Parte C
:::

[Solución del ejercicio 9-4-04](./soluciones-9-4.md#ejercicio-9-4-04)
