---
search: false
---

# Soluciones de la sección 6.4

Soluciones de los ejercicios de la sección «[6.4 Cálculo lambda: sintaxis](./seccion-6-4.md)» del
[capítulo 6](./index.md): los tres ★ del texto y los de su [práctica](./practica-6-4.md), en el orden
de la práctica.

## Ejercicio 6-4-01 — ¿Es un término? {#ejercicio-6-4-01}

**Cómo se decide.** Una cadena es un término si se puede leer con una de las tres reglas de la
gramática, y sus partes, a su vez, también. Conviene mirar el primer carácter:

1. **Una letra sola**: es una variable, y el término termina ahí.
2. **Una λ**: tiene que seguir **una** variable, un punto y un término. Todo lo que sigue al punto
   es el cuerpo, hasta el final (o hasta el paréntesis que cierra la aplicación que contiene a la
   abstracción).
3. **Un paréntesis que abre**: es una aplicación, y adentro tiene que haber **exactamente dos**
   términos antes del paréntesis que cierra.

Cualquier otra cosa no es un término. Los errores típicos son una aplicación de tres términos,
una λ con dos variables, y paréntesis alrededor de algo que no es una aplicación.

::: solucion 6-4-01
:::

**La tercera tabla.** Para pasar de la notación de la cátedra a la lista se recorre el término con
las mismas tres reglas: una variable queda como símbolo; $\lambda x.M$ pasa a ser `(λ x M')`, donde
`M'` es la lista de $M$; $(M\,N)$ pasa a ser `(M' N')`. Los paréntesis de las aplicaciones son los
mismos en las dos notaciones, y cada abstracción suma un par. Es la función `texto-del-termino` del
ejemplo, al revés.

**Lo que Verificar no ve.** La tabla compara los términos salvo el nombre de las variables
ligadas: `'(λ z (z y))` vale por `'(λ x (x y))`, porque son el mismo término. Si se cambia el nombre
de una variable libre, como la `y`, el término es otro, y la fila da ✗. Las filas de `clasificar`
se corrigen al elegir, y la nota de cada una, en la tabla de arriba, explica la razón.

**Referencias.** La gramática es la de la clase de cálculo lambda de la cátedra; los términos que
no lo son imitan los del ejercicio 1 de su Guía 1. La primera etapa del reductor del capítulo 9 lee
una cadena como las de la primera tabla y devuelve la lista, o avisa que no es un término.

## Ejercicio 6-4-02 — Libres y ligadas, en tabla {#ejercicio-6-4-02}

**Cómo se decide.** Para cada aparición marcada se sube por el árbol del término, desde la
aparición hasta la raíz, mirando cada λ que se encuentra en el camino:

- si la aparición es la variable que sigue a una λ, es el **sitio de ligadura**;
- si en el camino hay una λ con el mismo nombre, la aparición está en su cuerpo, y es **ligada**
  (la primera que se encuentra es la que la liga);
- si se llega a la raíz sin encontrar ninguna, es **libre**.

En la notación de la cátedra, «subir por el árbol» es mirar hacia la izquierda: cada λ cuyo cuerpo
contiene la aparición. Hay que tener cuidado con dónde termina un cuerpo. En
$(\lambda x.(x\,y)\;x)$, el cuerpo de $\lambda x$ es $(x\,y)$, y la última $x$ es el operando de la
aplicación de afuera: la λ está a su izquierda, pero no la contiene.

::: solucion 6-4-02
:::

**Las variables libres.** Una variable es libre en un término si **alguna** de sus apariciones lo
es, aunque otras estén ligadas: por eso $x$ está entre las libres de $(\lambda x.(x\,y)\;x)$. Para
armar la lista se marcan las apariciones libres, como en la primera tabla, y se juntan sus nombres
sin repetir. En las expresiones de Scheme hay que acordarse de dos cosas: los nombres de las
primitivas (`+`, `car`) son variables, libres en casi todas las expresiones; y las palabras de las
formas especiales (`lambda`, `let`, `if`) no son variables.

**Lo que Verificar no ve.** La tabla compara la lista escrita con la esperada, elemento por
elemento: el orden importa, y una variable repetida da ✗. Por eso el enunciado fija el orden
alfabético.

**Referencias.** Las definiciones son las de la clase de la cátedra, salvo el sitio de ligadura, que
la cátedra cuenta como una ocurrencia ligada más (sección 6.4); las filas imitan el ejercicio 2 de
su Guía 1 y el Ej. 2b de sus parciales, que piden una tabla de ocurrencias libres y ligadas.
Las expresiones de Scheme son las de la sección 1.7, que definió libres y ligadas para `lambda` y
`let`. El ejercicio 6-4-05 pregunta, además, **qué** λ liga cada aparición; la función que calcula
las variables libres de un término es una etapa del reductor del capítulo 9.

## Ejercicio 6-4-03 — Sustituciones con las seis reglas {#ejercicio-6-4-03}

**Cómo se resuelve.** Una sustitución $[N/x]M$ se resuelve mirando la forma de $M$, y eligiendo la
única regla que corresponde:

| $M$ es… | Regla |
|---|---|
| la variable $x$ | 1: queda $N$ |
| otra variable | 2: queda igual |
| una aplicación $(P\,Q)$ | 3: se sustituye en $P$ y en $Q$ |
| $\lambda x.P$, la misma variable | 4: queda igual |
| $\lambda y.P$, sin peligro de captura | 5: se sustituye en el cuerpo |
| $\lambda y.P$, con $y$ libre en $N$ y $x$ libre en $P$ | 6: se renombra $y$ y después se sustituye |

Antes de aplicar la 5 hay que hacer las dos preguntas de la 6: ¿está $y$ libre en $N$? ¿está $x$
libre en el cuerpo? Solo si las dos respuestas son sí hay peligro. La quinta fila de la primera
tabla es el caso típico: $[y/x]\lambda y.(x\,y)$. Sin la regla 6 daría $\lambda y.(y\,y)$, la
función que aplica su argumento a sí mismo. Con ella:

$$
\begin{aligned}
[y/x]\;\lambda y.(x\,y) &= \lambda z.[y/x][z/y](x\,y) && \text{regla 6} \\
&= \lambda z.[y/x](x\,z) && \text{reglas 3, 2 y 1} \\
&= \lambda z.(y\,z) && \text{reglas 3, 1 y 2}
\end{aligned}
$$

::: solucion 6-4-03
:::

**La última fila de la primera tabla.** Necesita dos renombres, uno en cada λ, porque las dos
variables de $N = (y\,w)$ son parámetros de las λ de $M$: primero $y$ pasa a $z$, y después, ya adentro, $w$
pasa a $v$. Las dos veces la regla 6 se aplica antes de entrar en el cuerpo.

**Un renombre válido.** Renombrar el parámetro de $\lambda x.M$ como $z$ es válido si $z$ no
aparece en $M$, ni libre ni ligado por una λ de adentro; entonces $z$ no captura nada, y todas las
apariciones que eran de $x$ quedan ligadas a la misma λ. En la tercera tabla, los dos renombres que fallan lo hacen por eso: el nombre
nuevo ya estaba en uso adentro, libre ($y$ en $\lambda x.(x\,y)$) o ligado por una λ más cercana
($x$ en $\lambda y.\lambda x.(y\,x)$).

**Lo que Verificar no ve.** La primera tabla compara salvo el nombre de las variables ligadas, así
que acepta cualquier nombre nuevo que no capture: `'(λ u (y u))` también vale en la quinta fila.
El nombre del enunciado está para que la respuesta coincida con la de la solución. La tabla no
mira los pasos ni las reglas que se usaron: eso lo pregunta la segunda.

**Referencias.** Las seis reglas son las de la clase de la cátedra, que las numera así; la segunda
tabla sigue la pregunta 13 de su opción múltiple, que pide reconocer el primer paso de varias
sustituciones, y la primera, el ejercicio 5 de su Guía 1.
MacLennan presenta la captura con un renombre que la sustitución tiene que hacer antes de entrar en
el cuerpo, como la regla 6. En el reductor del capítulo 9, la sustitución es una función que
elige el nombre nuevo sola.

## Ejercicio 6-4-04 — De Scheme a término {#ejercicio-6-4-04}

**Cómo se traduce.** La traducción va pieza por pieza, siguiendo la forma de la expresión:

| Scheme | Término |
|---|---|
| un nombre, `x` | la variable $x$ |
| `(lambda (x) M)` | $\lambda x.M$ |
| `(lambda (x y) M)` | $\lambda x.\lambda y.M$, dos abstracciones anidadas |
| `(M N)` | $(M\,N)$ |
| `(M N P)` | $((M\,N)\,P)$, dos aplicaciones anidadas |
| `(let ((x N)) M)` | $(\lambda x.M\;N)$, una abstracción aplicada |

Los paréntesis de una llamada de un argumento son los de la aplicación; una abstracción no lleva
paréntesis propios. Para elegir entre cuatro opciones conviene descartar primero las que no son
términos (una aplicación de tres, $\lambda(x\,y)$, una aplicación sin paréntesis), y después
comparar la forma de las que quedan: ¿es una abstracción o una aplicación?, ¿qué es el operador y
qué el operando?

::: solucion 6-4-04
:::

**Las trampas de los parciales.** Dos opciones se repiten en las preguntas de este tipo. Una es la
`lambda` de dos parámetros, `(lambda (f x) …)`, frente a dos `lambda` de uno: en Scheme son
procedimientos distintos, porque el primero se llama con los dos argumentos a la vez y el segundo de
a uno, `((g 1) 2)` (ejemplo 6-4-azucar). El término $\lambda f.\lambda x.M$ es el segundo. La otra
es el cuerpo escrito entre paréntesis, `(lambda (u) (u))`: en el cálculo $\lambda u.u$ devuelve su
argumento, y en Scheme `(u)` es **llamar** a `u` sin argumentos. Un paréntesis de más en Scheme
nunca es inofensivo.

**El `let`.** La fila del `let` y la última de la tabla `escribir` son la equivalencia del ejemplo
6-4-azucar y del 1-8-41: el nombre es el parámetro y la expresión del nombre es el operando. La
expresión queda **afuera** de la abstracción, por eso no ve el nombre que el `let` define.

**Lo que Verificar no ve.** En la tabla `escribir`, Verificar acepta otros nombres para las
variables ligadas, `(λ u (λ v (u v)))` por la primera fila, porque compara salvo renombre; las
libres, como `h` o `f`, tienen que ser las mismas.

**Referencias.** Las tablas del ★ 6-4-01 dicen qué es un término; esta pregunta las combina con la
traducción del ejemplo 6-4-azucar. Las dos fuentes son el Ej. 1 de los parciales de la cátedra: una
pregunta da un término y cinco `lambda` de Scheme, y otra afirma que una función de varios
argumentos se expresa como una de orden superior de uno.

## Ejercicio 6-4-05 — A qué λ apunta cada nombre {#ejercicio-6-4-05}

**Cómo se busca la λ.** Desde la aparición se sube por el árbol del término, hacia la raíz. La
primera λ que tiene ese nombre como parámetro es la que la liga; si se llega a la raíz sin
encontrarla, la aparición es libre. Subir por el árbol es lo mismo que mirar qué cuerpos encierran
la aparición, del más chico al más grande: una λ liga solo dentro de su cuerpo, y una λ de adentro
con el mismo nombre **tapa** a la de afuera.

::: solucion 6-4-05
:::

**El primer término.** En $\lambda_1x.\lambda_2y.(\lambda_3x.(x\,y)\;(x\,z))$, la aplicación tiene
dos lados, y solo el de la izquierda está adentro de $\lambda_3$. Por eso las dos $x$ apuntan a λ
distintas: la de $(x\,y)$ a $\lambda_3$, la de $(x\,z)$ a $\lambda_1$. Las flechas de trazos van de
cada aparición ligada a su λ; la $z$, libre, no tiene flecha y lleva el borde grueso:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.7, fontsize=12]
  ordering=out
  l1 [label="λ₁x"]
  l2 [label="λ₂y"]
  a1 [label="@"]
  l3 [label="λ₃x"]
  a2 [label="@"]
  a3 [label="@"]
  x1 [label="x"]
  y1 [label="y"]
  x2 [label="x"]
  z1 [label="z", color="#e8590c", penwidth=2.5]
  l1 -> l2
  l2 -> a1
  a1 -> l3
  a1 -> a3
  l3 -> a2
  a2 -> x1
  a2 -> y1
  a3 -> x2
  a3 -> z1
  x1 -> l3 [style=dashed, constraint=false]
  y1 -> l2 [style=dashed, constraint=false]
  x2 -> l1 [style=dashed, constraint=false]
}
```

**El segundo término.** En $\lambda_1f.(\lambda_2x.\lambda_3f.(f\,x)\;(f\,x))$ pasa lo mismo con $f$:
la de adentro la liga $\lambda_3$, que vuelve a usar el nombre, y la del operando, $\lambda_1$. La
$x$ del operando está afuera de $\lambda_2$, que liga solo su cuerpo, y queda libre: el mismo
nombre es ligado en un lugar y libre en otro, como en el ★ 6-4-02. La $x$ libre lleva el borde
grueso:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.7, fontsize=12]
  ordering=out
  l1 [label="λ₁f"]
  a1 [label="@"]
  l2 [label="λ₂x"]
  l3 [label="λ₃f"]
  a2 [label="@"]
  a3 [label="@"]
  f1 [label="f"]
  x1 [label="x"]
  f2 [label="f"]
  x2 [label="x", color="#e8590c", penwidth=2.5]
  l1 -> a1
  a1 -> l2
  a1 -> a3
  l2 -> l3
  l3 -> a2
  a2 -> f1
  a2 -> x1
  a3 -> f2
  a3 -> x2
  f1 -> l3 [style=dashed, constraint=false]
  x1 -> l2 [style=dashed, constraint=false]
  f2 -> l1 [style=dashed, constraint=false]
}
```

**Con `let`.** Un `let` es una abstracción aplicada (ejemplo 6-4-azucar): sus nombres son los
parámetros, su cuerpo es el cuerpo, y las expresiones de los nombres son los operandos, que están
**afuera** de la abstracción. Por eso la `n` de `(+ n 1)` no es la que el `let` está definiendo,
sino el parámetro del `lambda`, y la `m` de `(* n m)` es la del `let` de afuera, aunque esté
escrita dentro del `let` de adentro. Un cálculo lo confirma: con `n` igual a 2, el `let` de afuera
liga `n` a 3 y `m` a 10, el de adentro liga `m` a 30, y `k` es la global.

```scheme
(define k 'global)
((lambda (n)
   (let ((n (+ n 1)) (m 10))
     (let ((m (* n m)))
       (list n m k))))
 2)
```

El valor es `(3 30 global)`. Si la `m` de `(* n m)` fuera la del `let` de adentro, no tendría
valor todavía; si la `n` de `(+ n 1)` fuera la del `let` de afuera, tampoco.

**Lo que Verificar no ve.** Las tablas preguntan una aparición por fila; el dibujo de todas las
flechas, que piden las dos fuentes, es el de esta página.

**Referencias.** HtDP pide dibujar una flecha de cada aparición a su λ, y MacLennan, las líneas de
alcance de `let` anidados. El ejemplo 6-4-ligaduras muestra lo mismo con valores de Scheme, y el
ejemplo 1-7-ambito-lexico, el alcance léxico de `let`.

## Ejercicio 6-4-06 — Constructores, selectores y predicados de términos {#ejercicio-6-4-06}

**Ejemplos primero.** Algunos datos, y lo que responde cada predicado:

| Dato | `variable?` | `abstraccion?` | `aplicacion?` | `termino?` |
|---|---|---|---|---|
| `x` | `#t` | `#f` | `#f` | `#t` |
| `(λ x (x y))` | `#f` | `#t` | `#f` | `#t` |
| `((λ x x) (λ y y))` | `#f` | `#f` | `#t` | `#t` |
| `(x y z)` | `#f` | `#f` | `#f` | `#f` |
| `(λ (x y) x)` | `#f` | `#t` | `#f` | `#f` |
| `(λ x (x y z))` | `#f` | `#t` | `#f` | `#f` |
| `λ` | `#f` | `#f` | `#f` | `#f` |
| `42` | `#f` | `#f` | `#f` | `#f` |

Las dos filas de `(λ (x y) x)` y `(λ x (x y z))` muestran la diferencia entre los predicados de A y
`termino?`: los primeros miran solo la forma de afuera, la lista de tres que empieza con `λ`;
`termino?` mira también lo que hay adentro.

**A y B. Los predicados, los selectores y los constructores.** Cada uno dice en código la definición
de la sección:

- una variable es un símbolo, salvo `λ`, que marca las abstracciones;
- una aplicación es una lista de dos elementos. La condición «cuyo primero no es `λ`» deja afuera a
  `(λ x)`, una abstracción a la que le falta el cuerpo, que de otro modo pasaría por la aplicación
  de `λ` a `x`;
- en esta representación, una variable es su propio nombre: `nombre-de-variable` y `crea-variable`
  devuelven lo que reciben. Parecen no hacer nada, pero son parte de la interfaz: en otra
  representación (ejercicio 6-4-07) hacen algo;
- los selectores son `car`, `cadr` y `caddr` con nombre, como las partes de `dos-veces` en el
  ejemplo 6-4-terminos; los constructores, `list` con nombre.

**C. `termino?`, por casos.** La gramática de la sección tiene un caso por tipo de término, y la
función también. El diseño en cuatro pasos, con `(λ f (λ x (f (f x))))`:

1. **Un ejemplo:** es un término, así que debe dar `#t`.
2. **Su estructura:** es una abstracción; su parámetro es `f` y su cuerpo, `(λ x (f (f x)))`.
3. **El resultado sobre las partes:** `(termino? '(λ x (f (f x))))` da `#t`, y `f` es una variable.
4. **Cómo se combina:** una abstracción es un término si su parámetro es una variable **y** su cuerpo
   es un término. Una aplicación, si su operador y su operando son términos.

Una primera versión mira solo la forma de afuera, y falla:

```scheme sin-ejecutar
(define (termino? t)
  (or (variable? t) (abstraccion? t) (aplicacion? t)))
(termino? '(λ x (x y z)))        ; da #t, y no es un término
(termino? '(λ (x y) x))          ; da #t, y no es un término
```

Falta recorrer las partes: es la recursión sobre listas anidadas de la sección 4.5, con un caso por
tipo de término en lugar de las tres preguntas sobre una S-expresión. La llamada recursiva va en el
cuerpo de la abstracción y en los dos lados de la aplicación; el parámetro no se recorre, solo se
pregunta si es una variable. Todo lo que no es ninguno de los tres casos, un número, una cadena, la
lista vacía o una lista de tres sin `λ`, cae en el `else`:

::: solucion 6-4-06
:::

**Por qué con la interfaz.** `termino?` no dice `car` ni `cadr`: habla de parámetros, cuerpos,
operadores y operandos. Se lee como la gramática, y sigue valiendo si los términos se representan de
otra manera, que es lo que prueba el ejercicio 6-4-07.

**Ambigüedades del enunciado.** ¿Es `λ` una variable? En la notación de la cátedra, λ no es un
nombre: es el signo de la abstracción. Aquí `(variable? 'λ)` da `#f`, y por eso `(λ λ x)` no es un
término. La fuente, una tarea del curso C311 de Indiana, escribe las abstracciones como las `lambda`
de Scheme, `(lambda (x) cuerpo)`, y acepta `(lambda (lambda) lambda)`, donde `lambda` es a la vez la
palabra de la forma y un nombre; con `λ` reservado, ese caso no se da.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `termino?` está escrita con la
interfaz o con `car` y `cadr`, como pide la parte C.

**Otras soluciones.** `termino?` como una sola expresión lógica: un término es una variable, **o**
una abstracción **y** su parámetro una variable **y** su cuerpo un término, **o** lo mismo para la
aplicación. Es la misma definición, leída en voz alta.

::: solucion 6-4-06 una-expresion
:::

**Referencias.** `abstraccion?` y `parametro-de` vienen del ejercicio 1-9-05, que ya reconocía la
forma de una abstracción. `texto-del-termino`, en el ejemplo 6-4-terminos, recorre un término con
los mismos tres casos. Los términos bien formados del ★ 6-4-01 son las pruebas de `termino?`.
Reconocer un término es la primera etapa del reductor del capítulo 9, antes de reducirlo.

## Ejercicio 6-4-07 — Otra representación de los términos {#ejercicio-6-4-07}

**Ejemplos primero.** Los mismos términos en las dos representaciones:

| Notación de la cátedra | Ejercicio 6-4-06 | Etiquetada |
|---|---|---|
| $x$ | `x` | `(var x)` |
| $\lambda x.(x\,y)$ | `(λ x (x y))` | `(abs x (apl (var x) (var y)))` |
| $(f\;\lambda x.x)$ | `(f (λ x x))` | `(apl (var f) (abs x (var x)))` |
| $\lambda f.\lambda x.(f\,(f\,x))$ | `(λ f (λ x (f (f x))))` | `(abs f (abs x (apl (var f) (apl (var f) (var x)))))` |

La etiquetada es más larga, pero no hace falta mirar el largo de una lista para saber qué es: lo
dice su primer elemento, como `pelicula`, `libro` y `disco` en el ejemplo 4-1-catalogo-etiquetado.

**Por qué hace falta `crea-variable`.** En la representación de 6-4-06, una variable es su nombre,
y las pruebas podrían escribir `'x` donde quieren una variable. Aquí eso no sirve: `'x` no es un
término, `(var x)` sí. Para que las mismas pruebas valgan en las dos, toda variable se arma con
`crea-variable`, y su nombre se saca con `nombre-de-variable`. En 6-4-06 los dos devuelven lo que
reciben; aquí ponen y sacan la etiqueta.

**Los predicados.** Cada uno mira la etiqueta y el largo: `(abs x)` tiene la etiqueta de una
abstracción, pero le falta el cuerpo. `variable?` mira además que el nombre sea un símbolo, para que
reconozca, como en 6-4-06, una variable bien formada. Los selectores son `cadr` y `caddr`, porque
los campos están detrás de la etiqueta. En la abstracción no cambia nada: en 6-4-06, `λ` ya hacía de
etiqueta. En la aplicación y en la variable, los campos quedan corridos un lugar. Los constructores
ponen la etiqueta adelante.

**`termino?`.** Se copia la de 6-4-06 y se cambia una sola cosa. Allí el parámetro era una variable,
porque una variable era un símbolo. Aquí el parámetro de `(abs x m)` es un símbolo suelto, no un
término `(var x)`, y `(variable? 'x)` da `#f`. Con la línea de 6-4-06 sin cambiar, ninguna
abstracción sería un término, y Verificar lo muestra:

```scheme sin-ejecutar
(termino? (crea-abstraccion 'x (crea-variable 'x)))   ; da #f con (variable? (parametro-de t))
```

::: solucion 6-4-07
:::

**Lo que prueban las pruebas.** Las veinte primeras son las de 6-4-06, copiadas sin cambiar una
letra: construyen los términos con los constructores y los miran con los predicados y los
selectores. Que pasen en las dos representaciones dice que la interfaz es la misma. Las últimas
doce, en cambio, escriben listas etiquetadas: valen solo aquí, como las de 6-4-06 que escriben
`(λ x (x y))` valen solo allá. Una función escrita solo con la interfaz, como `aparece?` del
ejercicio 6-4-08, sirve con las dos representaciones si se cambian las definiciones de la
interfaz y nada más.

**Ambigüedades del enunciado.** El parámetro de `(abs x m)` puede ser un símbolo o una variable
`(abs (var x) m)`. El enunciado fija el símbolo: el sitio de ligadura no es una aparición de la
variable (ejercicio 6-4-02), y así `parametro-de` devuelve un símbolo en las dos representaciones.
La fuente, un ejercicio de *How to Design Programs*, usa estructuras en lugar de listas etiquetadas;
la Parte I no tiene estructuras, y la etiqueta cumple el mismo papel.

**Otras soluciones.** La diferencia de `termino?` se puede esconder: «el parámetro es un buen
nombre» se dice con la interfaz como «convertido en variable, da una variable». Escrita así,
`termino?` es la misma, letra por letra, en las dos representaciones, porque en la de 6-4-06
`crea-variable` devuelve el mismo símbolo:

::: solucion 6-4-07 la-misma-termino
:::

Con etiquetas, la sección 4.1 despacha con `case`, una cláusula por variante. El `and` de afuera
deja pasar solo los pares, porque `(car t)` de un número o de la lista vacía es un error:

::: solucion 6-4-07 con-case
:::

**Referencias.** Las variantes etiquetadas y el despacho con `case` son de la sección 4.1, y el
cierre del capítulo 4 («Temas que se retoman») anunció este ejercicio. Las dos representaciones con las mismas pruebas son también las del
registro como procedimiento de la sección 5.7. El resto del capítulo, y el reductor del capítulo 9,
usan la de 6-4-06, que se escribe más corta.

## Ejercicio 6-4-08 — Aparece y todas las variables {#ejercicio-6-4-08}

**Ejemplos primero.** Con el término $\lambda a.(\lambda b.(c\,a)\;(d\;\lambda e.(d\,c)))$, que como
lista es `(λ a ((λ b (c a)) (d (λ e (d c)))))`:

| Llamada | Valor | Por qué |
|---|---|---|
| `(aparece? 'c t)` | `#t` | está en $(c\,a)$ y en $(d\,c)$ |
| `(aparece? 'b t)` | `#f` | solo está detrás de una λ, como parámetro |
| `(variables-de t)` | `(c a d d c)` | cinco apariciones, de izquierda a derecha |
| `(variables-distintas t)` | `(c a d)` | cada una en el lugar de la primera vez que aparece |

Ni `a`, ni `b`, ni `e` cuentan por estar detrás de su λ: `a` está en la lista por la aparición de
$(c\,a)$, y `b` y `e` no están.

**A. `aparece?`, por casos.** Un caso por tipo de término, como `termino?` en 6-4-06:

- en una **variable**, `x` aparece si es esa variable;
- en una **abstracción**, si aparece en el cuerpo. El parámetro no se mira;
- en una **aplicación**, si aparece en el operador **o** en el operando.

Si el caso de la abstracción mirara también el parámetro, `aparece?` contaría los sitios de
ligadura, y daría otra respuesta:

```scheme sin-ejecutar
((abstraccion? t) (or (eq? (parametro-de t) x) (aparece? x (cuerpo-de t))))
(aparece? 'x '(λ x y))           ; da #t, y x no aparece
```

**B. `variables-de`, los mismos casos.** El diseño en cuatro pasos, con `((λ y (f f)) (f y))`:

1. **Un ejemplo:** debe dar `(f f f y)`.
2. **Su estructura:** es una aplicación, de `(λ y (f f))` a `(f y)`.
3. **El resultado sobre las partes:** las del operador son `(f f)`; las del operando, `(f y)`.
4. **Cómo se combina:** primero las del operador y después las del operando, pegadas con `append`.

Una variable da la lista de un elemento, su nombre, y una abstracción da las de su cuerpo. Con `cons`
en lugar de `append`, el resultado quedaría anidado: `(variables-de '(f y))` daría `((f) y)`. Es la
misma diferencia que en `aplanada`, del ejemplo 4-5-aplanar: una lista que sale de la llamada
recursiva sobre una parte se pega con `append`, y un elemento suelto se agrega con `cons`.

**C. Sin repetidos.** Ya están todas las apariciones, en orden: solo falta quitar los repetidos, y
`sin-repetidos` del ejercicio 3-8-01 deja cada uno en el lugar de su primera aparición.

::: solucion 6-4-08
:::

**Ambigüedades del enunciado.** ¿Cuenta el parámetro como una aparición? El enunciado dice que no,
como la fuente, una tarea del curso C311 de Indiana, que para eso usa la palabra en su sentido
técnico, y como el ejercicio 6-4-02, que llama al parámetro «sitio de ligadura» y no aparición.
Así las tres funciones son coherentes: `x` aparece en `t` si, y solo si, está en
`(variables-de t)`. La fuente deja libre el orden de las listas; aquí se fija, de izquierda a
derecha, para que las pruebas puedan comparar las listas.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las funciones usan la
interfaz o `car` y `cadr`.

**No son las variables libres.** `(variables-distintas '(λ x (x y)))` da `(x y)`, aunque `x` está
ligada: las funciones de este ejercicio no miran qué λ liga cada aparición. Distinguir las libres
de las ligadas con una función es una etapa del reductor del capítulo 9; en este capítulo se hace
a mano, como en el ★ 6-4-02.

**Otras soluciones.** La fuente pide escribir la versión sin repetidos con una unión de conjuntos
(sección 3.8): la misma recursión que `variables-de`, con `union` en lugar de `append`. La `union`
del ejemplo 3-8-interseccion deja los elementos que están en los dos conjuntos en el lugar que
tienen en el segundo, y daría las variables en otro orden. La de esta solución es `sin-repetidos`
sobre los dos conjuntos pegados: deja cada elemento en el lugar de su primera aparición, y el
resultado es el mismo:

::: solucion 6-4-08 con-union
:::

Y como `x` aparece si está entre las variables de `t`, `aparece?` se puede escribir con `memq` sobre
`variables-de`. Es más corta, pero arma la lista entera aunque `x` sea la primera variable; la
recursión con `or`, en cambio, para en cuanto la encuentra. El `if` convierte en `#t` la lista que
devuelve `memq`:

::: solucion 6-4-08 desde-variables-de
:::

**Referencias.** `variables-de` es `aplanada` (ejemplo 4-5-aplanar) para términos: las hojas del
árbol de un término, de izquierda a derecha, salvo los parámetros. `aparece?` es
`pertenece-profundo?` del ejercicio 4-5-06 con los tres casos de un término. Las variables libres y
ligadas, como funciones, vuelven en el capítulo 9.

## Ejercicio 6-4-09 — Un término con x libre y ligada {#ejercicio-6-4-09}

**Qué hace falta.** Una aparición de $x$ está **ligada** si está dentro del cuerpo de una $\lambda x$,
y **libre** si no la alcanza ninguna. Para tener las dos en un mismo término hacen falta, entonces,
dos cosas: una abstracción $\lambda x.M$ con alguna $x$ en su cuerpo $M$, y otra $x$ **afuera** de
ese cuerpo, donde esa λ no llega.

**Ejemplos primero.** Se parte de lo que no sirve:

| Término | ¿x libre? | ¿x ligada? |
|---|---|---|
| $\lambda x.(x\,y)$ | no | sí |
| $(x\,y)$ | sí | no |
| $\lambda x.y$ | no | no: no hay ninguna aparición de $x$, solo el sitio de ligadura |
| $(x\;\lambda x.x)$ | sí, la primera | sí, la del cuerpo |

La última fila es la receta: una abstracción que liga $x$, y una $x$ suelta al lado.

**Tres maneras de poner la x afuera.** La abstracción $\lambda x.M$ puede quedar como operando de
una aplicación cuyo operador es $x$, $(x\;\lambda x.x)$; como operador de una aplicación cuyo operando
es $x$, $(\lambda x.(x\,y)\;x)$, que es el término del ★ 6-4-02; o dentro de una λ que liga otra
variable, que no cambia nada para $x$: en $\lambda y.(x\;\lambda x.(y\,x))$, la primera $x$ es libre
y la segunda la liga $\lambda x$. El árbol de este último, con una flecha punteada de cada aparición
ligada a su λ; la $x$ libre, resaltada, no tiene flecha:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  ly [label="λy"]
  a1 [label="@"]
  x1 [label="x", color="#e8590c", penwidth=2.5]
  lx [label="λx"]
  a2 [label="@"]
  y1 [label="y"]
  x2 [label="x"]
  ly -> a1
  a1 -> x1
  a1 -> lx
  lx -> a2
  a2 -> y1
  a2 -> x2
  y1 -> ly [style=dashed, constraint=false]
  x2 -> lx [style=dashed, constraint=false]
}
```

Como listas, `(x (λ x x))`, `((λ x (x y)) x)` y `(λ y (x (λ x (y x))))`:

::: solucion 6-4-09
:::

**Cómo comprueba Verificar.** Las pruebas escriben, dentro de cada prueba, tres funciones sobre
términos: si es un término (la de 6-4-06), si `x` aparece libre y si aparece ligada. La de libres
baja por el término y deja de buscar al entrar en una $\lambda x$; la de ligadas, al entrar en una
$\lambda x$, pregunta si `x` aparece en su cuerpo. Escribirlas como funciones es una etapa del
reductor del capítulo 9: en este capítulo se usan sin mostrarlas.

**Ambigüedades del enunciado.** «Distintos» quiere decir distintos como listas, con `equal?`. Dos
términos que difieren solo en el nombre de otra variable ligada, como `(λ y (x (λ x (y x))))` y
`(λ z (x (λ x (z x))))`, dicen lo mismo (renombrar una variable ligada no cambia el significado),
pero son listas distintas, y Verificar los acepta: el enunciado no pide más. Y no todo cambio de
nombre sirve: `((λ z z) x)` es distinto de `((λ x x) x)`, pero su `x` es libre y no hay ninguna
ligada.

**Lo que Verificar no ve.** Nada de lo que pide el enunciado: sus tres condiciones son las tres
pruebas de cada término, y las otras tres comparan los términos entre sí.

**Otras soluciones.** Los más chicos que cumplen: con la identidad $\lambda x.x$, la abstracción más
chica que liga $x$, y una $x$ suelta como operando, como operador, o con la aplicación dentro de
otra λ:

::: solucion 6-4-09 los-mas-chicos
:::

**Referencias.** El ★ 6-4-02 clasificaba, aparición por aparición, términos como estos. En Scheme,
el ejemplo 6-4-ligaduras tiene una `x` libre y otra ligada en `(list x ((lambda (x) (+ x 1)) 5))`.
El ejercicio 6-4-08 lista las variables que aparecen, sin distinguir libres y ligadas.

## Ejercicio 6-4-10 — La lambda currificada como dato {#ejercicio-6-4-10}

**Ejemplos primero.** Los resultados son listas, y se escriben como el intérprete las escribe:

| Llamada | Valor |
|---|---|
| `(lambda-con-parametros '(base altura) '(* base altura))` | `(lambda (base altura) (* base altura))` |
| `(lambda-con-parametros '() '(+ 1 2))` | `(lambda () (+ 1 2))` |
| `(lambda-currificada '(base altura) '(* base altura))` | `(lambda (base) (lambda (altura) (* base altura)))` |
| `(lambda-currificada '(n) '(* n n))` | `(lambda (n) (* n n))` |
| `(lambda-currificada '() '(+ 1 2))` | `(+ 1 2)` |

**A. Una lista de tres elementos.** La expresión `lambda` tiene siempre la misma forma: el símbolo
`lambda`, la lista de parámetros y el cuerpo. El primero es fijo y los otros dos son los argumentos.
Con `list`, el símbolo fijo va citado: `(list 'lambda parametros cuerpo)`. Con la cuasicita, la lista
se escribe como queda, y una coma marca cada lugar donde va un valor: `` `(lambda ,parametros
,cuerpo) ``. Un olvido común es citar todo: `'(lambda parametros cuerpo)` vale siempre la misma
lista, con los símbolos `parametros` y `cuerpo` adentro, sea cual sea la llamada.

**B. Los casos salen de la lista de parámetros.** Vacía, o con un primero y el resto.

1. Un ejemplo: con `(a b c)` y el cuerpo `(list c b a)`, el resultado es
   `(lambda (a) (lambda (b) (lambda (c) (list c b a))))`.
2. La estructura: el primer parámetro es `a`, y el resto, `(b c)`.
3. El resultado sobre el resto, aceptado como dado: `(lambda-currificada '(b c) '(list c b a))` vale
   `(lambda (b) (lambda (c) (list c b a)))`.
4. Cómo se combina: el resultado completo es una `lambda` del parámetro `a`, **entre paréntesis**,
   cuyo cuerpo es el resultado sobre el resto: `` `(lambda (,(car parametros)) ,resto) ``.

El caso recursivo solo, sin caso base, se queda sin parámetros y pide el `car` de la lista vacía:

```scheme
(define (lambda-currificada parametros cuerpo)
  `(lambda (,(car parametros))
     ,(lambda-currificada (cdr parametros) cuerpo)))
(lambda-currificada '(x y) '(+ x y))
```

Falta decir qué pasa cuando no quedan parámetros. Es lo que queda adentro de todas las `lambda`: el
cuerpo.

::: solucion 6-4-10
:::

**La ambigüedad de la lista vacía.** El enunciado elige que, sin parámetros, el resultado sea el
cuerpo solo, y no `(lambda () cuerpo)`. Es lo que pide la recursión, y es lo que pasa en el cálculo
lambda: un término con cero abstracciones alrededor es su cuerpo. La fuente, en cambio, termina con
un parámetro, `(lambda (x) cuerpo)`, y con la lista vacía da error. Las dos elecciones coinciden con
uno o más parámetros.

**Por qué hace falta el paréntesis.** `` `(lambda ,(car parametros) …) `` arma `(lambda x …)`, que
también es una expresión de Scheme: una `lambda` que recibe **todos** sus argumentos en una lista
llamada `x`. Es otro procedimiento. Por eso el parámetro va entre paréntesis, `(,(car parametros))`.
En los términos de la sección es al revés: `(λ x M)` no lleva paréntesis, porque una abstracción
tiene siempre un solo parámetro.

**Lo que Verificar no ve.** Las pruebas comparan las listas. Que la lambda currificada calcule lo
mismo que la original, aplicada de a un argumento, no se puede probar sin ejecutar la lista, y la
Parte I no usa `eval`: se comprueba copiando el resultado en el editor, como en el ejemplo
6-4-azucar.

**Otras soluciones.** Con `list`, y la currificada armada con `lambda-con-parametros`: cada `lambda`
de un parámetro es una `lambda` con la lista de ese único parámetro.

::: solucion 6-4-10 con-list
:::

De adentro hacia afuera: se empieza por el cuerpo y se lo envuelve en una `lambda` por parámetro,
recorriendo los parámetros del último al primero. Es la recursión de cola con acumulador de la
sección 3.7, y la `lambda` que se agrega última queda afuera.

::: solucion 6-4-10 de-adentro-hacia-afuera
:::

**Referencias.** El ejemplo 6-4-azucar escribe a mano la versión currificada de una función de dos
parámetros; aquí se arma para cualquier lista. El ejercicio 6-4-17 hace lo mismo con las llamadas:
`(f a b c)` pasa a ser `(((f a) b) c)`.

## Ejercicio 6-4-11 — ¿Cambia el significado? {#ejercicio-6-4-11}

**Cómo se decide.** Un renombre deja la expresión igual cuando cada aparición sigue ligada por el
mismo ligador que antes, y cada aparición libre sigue libre. Antes de responder conviene escribir
la expresión renombrada y comparar las flechas (ejercicio 6-4-05). Hay tres maneras de romperlas:

1. **El nombre nuevo ya es libre en el alcance**, y queda capturado: $\{p \mid p < q\}$ con $p$
   renombrada $q$, la sumatoria con su índice renombrado $k$.
2. **El nombre nuevo está ligado más adentro**, y alguna aparición renombrada cae dentro de ese
   ligador: $\lambda x.(\lambda y.(y\,x)\;x)$ con $x$ renombrada $y$. Si ninguna aparición cae
   adentro, como en $\lambda x.(\lambda y.y\;x)$, no pasa nada.
3. **El renombre no es completo**: deja apariciones con el nombre viejo, que quedan libres
   ($\lambda x.(x\,x)$ a $\lambda z.(z\,x)$), o toca apariciones que eran de otro ligador, o libres.

::: solucion 6-4-11
:::

**La derivada.** Es la fila más discutible, y por eso está. $\frac{d}{dx}(x^2 y)$ se lee como un
número que depende de $x$ y de $y$: vale $2xy$. La notación usa $x$ dos veces, como la variable
respecto de la que se deriva (ligada) y como el punto donde se calcula la derivada (libre). Al
renombrar todas las $x$, cambia el punto, y el valor pasa a ser $2ty$. Con la derivada escrita como
función, $(x \mapsto x^2 y)'$, la $x$ es solo ligada, y renombrarla no cambia nada. La integral con
límite $x$ tiene el problema del primer tipo: el límite es libre, y el nombre nuevo choca con él.

**La captura, en Scheme.** La fila de $\lambda x.(\lambda y.(y\,x)\;x)$ se puede probar con dos
`lambda` parecidas, donde la de adentro se aplica a `'b` y no a `x`, para que los dos argumentos se
distingan. Antes del renombre, la `x` de adentro es el parámetro de afuera; después,
la liga el `lambda` de adentro:

```scheme
(list ((lambda (x) ((lambda (y) (list y x)) 'b)) 'a)
      ((lambda (y) ((lambda (y) (list y y)) 'b)) 'a))
```

El valor es `((b a) (b b))`: el segundo procedimiento ya no usa su argumento. En la fila de
$\lambda x.(\lambda y.y\;x)$, en cambio, `((lambda (x) ((lambda (y) y) x)) 'a)` y
`((lambda (y) ((lambda (y) y) y)) 'a)` valen los dos `a`.

**Lo que Verificar no ve.** La tabla corrige la respuesta, no la razón. La razón de cada fila está
en su nota, en la tabla de arriba.

**Referencias.** MacLennan pregunta lo mismo con un conjunto, una derivada, cuantificadores y la
definición de una función. La sección muestra las ligaduras de $\sum$, $\int$, $\{x \mid \dots\}$ y
$\forall$, y el ★ 6-4-03 tiene cuatro renombres en términos. El renombre que evita la captura es la
regla 6 de la sustitución.

## Ejercicio 6-4-12 — Una abstracción aplicada a otra {#ejercicio-6-4-12}

**La respuesta corta.** No hace falta ninguna regla aparte, porque ni la aplicación ni la
sustitución preguntan qué clase de término es el argumento. Una abstracción es un término, como
una variable o una aplicación; la gramática permite cualquier término como operando, y las seis
reglas de $[N/x]M$ se eligen según la forma de $M$, el término donde se sustituye. De $N$ solo
importa qué variables tiene libres, y eso vale igual para cualquier término.

::: solucion 6-4-12
:::

**Una abstracción también tiene variables libres.** La frase falsa más tentadora es la de que una
abstracción no necesita renombres. $\lambda y.y$ no tiene variables libres, pero $\lambda y.(y\,z)$
sí: $z$. La última sustitución de la segunda tabla lo muestra: sin el renombre de la regla 6, el
resultado sería $\lambda z.(\lambda y.(y\,z)\;z)$, y la $z$ que venía de afuera, dentro de la
abstracción que entró, quedaría ligada por $\lambda z$.

**Lo que queda sin calcular.** Las tres sustituciones dejan aplicaciones de una abstracción a
algo: $(\lambda y.(y\,y)\;a)$, $(\lambda y.y\;z)$. Calcularlas es aplicar otra vez la misma regla,
con otra sustitución; la sección 6.5 la llama regla β y explica en qué orden se hacen esos pasos.

**En Scheme.** Pasar un procedimiento como argumento no tiene una regla propia: la regla de
aplicación de la sección 2.6 calcula el operador y los operandos, y aplica. Las dos llamadas
siguientes se calculan igual, una con un procedimiento y la otra con un número:

```scheme
(list ((lambda (f) (f 3)) (lambda (n) (* n n)))
      ((lambda (f) (+ f 3)) 4))
```

El valor es `(9 7)`. Que los procedimientos sean valores como los demás es lo que permite las
funciones de orden superior del capítulo 5.

**La pregunta de MacLennan.** En el libro, la pregunta es por qué no hace falta una regla para una
sustitución aplicada al resultado de otra sustitución. La respuesta es la misma idea, del otro
lado: la sustitución no es una forma de término, sino una operación sobre términos. Se calcula la
de adentro, que da un término, y la de afuera trabaja sobre ese término con las mismas seis
reglas. Es la última frase de la primera tabla.

**Lo que Verificar no ve.** La segunda tabla compara salvo renombre de las variables ligadas: en la
última fila acepta otro nombre nuevo en lugar de $w$, mientras no sea $z$, que es libre en el
resultado, y acepta $\lambda u.u$ en lugar de $\lambda y.y$.

**Referencias.** El ★ 6-4-03 resuelve sustituciones con las seis reglas; la segunda de sus filas ya
pone una abstracción en lugar de una variable. El capítulo 9 escribe la sustitución como función, y
lo que aquí se responde es por qué esa función tiene un caso por cada forma del término donde se
sustituye, y ninguno por la forma del que entra.

## Ejercicio 6-4-13 — or como let e if {#ejercicio-6-4-13}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(expansion-de-or 'a 'b)` | `(let ((v a)) (if v v b))` |
| `(expansion-de-or '(memv 3 numeros) '(list 3))` | `(let ((v (memv 3 numeros))) (if v v (list 3)))` |
| `(expansion-de-or-larga '())` | `#f` |
| `(expansion-de-or-larga '((assv 2 tabla)))` | `(assv 2 tabla)` |
| `(expansion-de-or-larga '(a b c))` | `(let ((v a)) (if v v (let ((v b)) (if v v c))))` |

**Por qué un `let`.** La expansión más corta sería `(if e1 e1 e2)`, pero calcula `e1` dos veces
cuando no es falso: una para preguntar y otra para devolverlo. Sin efectos solo cuesta tiempo, que
puede ser mucho si `e1` es una búsqueda larga. El `let` la calcula una vez y nombra su valor.

**A. Una forma fija con dos huecos.** Todo el `let` es fijo salvo `e1` y `e2`: con la cuasicita se
escribe tal como queda, con una coma en cada hueco. La expansión, copiada en el editor, vale lo
mismo que el `or`:

```scheme
(define numeros '(1 2 3 4))
(or (memv 3 numeros) (list 3))
(let ((v (memv 3 numeros))) (if v v (list 3)))
(or (memv 9 numeros) (list 9))
(let ((v (memv 9 numeros))) (if v v (list 9)))
```

::: solucion 6-4-13
:::

**B. Los casos salen de la lista de expresiones.** Vacía, con una sola, o con dos o más.

1. Un ejemplo: con `(a b c)`, el resultado es `(let ((v a)) (if v v (let ((v b)) (if v v c))))`.
2. La estructura: la primera expresión es `a`, y el resto, `(b c)`.
3. El resultado sobre el resto, aceptado como dado: `(let ((v b)) (if v v c))`.
4. Cómo se combina: es la expansión de dos expresiones, con `a` como la primera y el resultado sobre
   el resto como la segunda. La función de la parte A ya lo arma.

La recursión termina con una expresión sola, que se devuelve sin `let`. Con la lista vacía, que solo
llega si la lista es vacía desde el principio, el resultado es `#f`. Si el caso de una sola faltara,
la recursión llegaría hasta la lista vacía y la expansión de `(a b)` sería
`(let ((v a)) (if v v (let ((v b)) (if v v #f))))`: vale lo mismo, pero es más larga de lo
necesario. Con sus tres casos, la solución es la expansión que da R5RS en su sección 7.3, y es la
misma reducción por la derecha de la sección 3.4, con `expansion-de-or` en lugar de `+`.

**La captura.** El nombre `v` no es inocente. En `(let ((v e1)) (if v v e2))`, la expresión `e1`
queda **afuera** del alcance de `v`, como en el ejemplo 6-4-ligaduras, pero `e2` queda **adentro**.
Si `e2` usa una variable llamada `v`, la expansión la captura: esa `v` ya no es la de afuera, sino la
del `let`, que vale `#f`.

```scheme
(define v 'afuera)
(or #f v)
(let ((v #f)) (if v v v))
```

El `or` vale `afuera`, y su expansión, `#f`. Es la misma captura de la sección 6.4, al sustituir sin
renombrar, y la de la expansión de `or` con `lambda` de la solución del ejercicio 1-7-17, donde el
nombre se cambió por uno que el `or` no usaba, `encontrada`. Elegir un nombre raro no resuelve el
problema: lo hace improbable. Las macros de Scheme, que no son de la Parte I, eligen un nombre que
ninguna expresión del programa puede usar: R5RS da esta expansión en su sección 7.3, escrita como
macro, y su sección 4.3 explica que una variable que introduce una macro se renombra sola, sin
capturar nada.

**Lo que Verificar no ve.** Las pruebas comparan las listas, con la variable `v`. Que la expansión
valga lo mismo que el `or` se comprueba copiándola en el editor, como en los bloques de arriba.

**Otras soluciones.** Con `list` en lugar de la cuasicita: cada símbolo fijo va citado, y la lista de
ligaduras, `((v e1))`, son dos `list` anidados.

::: solucion 6-4-13 con-list
:::

La larga puede armar su propio `let`, sin llamar a la de dos: la cuasicita lleva la llamada
recursiva en el hueco de `e2`.

::: solucion 6-4-13 larga-directa
:::

**Referencias.** La fuente usa `(eval ,expr1)` dentro del `let`, que la Parte I no usa y que aquí no
hace falta. El ejercicio 6-4-16 escribe la definición de `expansion-de-or` como dato, y el 6-4-14
arma otra forma especial, un `cond`, a partir de una que Scheme no tiene.

## Ejercicio 6-4-14 — De un switch a cond {#ejercicio-6-4-14}

**Ejemplos primero.**

| `switch` | `cond` |
|---|---|
| `(switch n (0 "cero"))` | `(cond ((equal? n 0) "cero"))` |
| `(switch dia (1 "lunes") (2 "martes"))` | `(cond ((equal? dia 1) "lunes") ((equal? dia 2) "martes"))` |
| `(switch (car l) (1 'uno) (2 'dos))` | `(cond ((equal? (car l) 1) 'uno) ((equal? (car l) 2) 'dos))` |

El intérprete escribe `'uno` dentro de una lista con su forma larga, `(quote uno)`: es el mismo dato.

**Las partes del `switch`.** El símbolo `switch` es el `car`; el valor, el `cadr`, y la lista de
casos, el `cddr`. Cada caso es una lista de dos elementos: el caso, su `car`, y el resultado, su
`cadr`.

**Un caso da una cláusula.** Con el valor `dia` y el caso `(1 "lunes")`, la cláusula es
`((equal? dia 1) "lunes")`: una lista cuyo primer elemento es la comparación y el segundo, el
resultado. Con la cuasicita, `` `((equal? ,valor ,(car caso)) ,(cadr caso)) ``. Como cada caso da
una cláusula, y en el mismo orden, la lista de cláusulas es un `map` de la lista de casos, como en
la sección 5.1.

**La versión que falla.** Poner la lista de cláusulas después de `cond` con una coma sola:

```scheme
(define (cond-de-switch expresion)
  (let ((valor (cadr expresion))
        (casos (cddr expresion)))
    `(cond ,(map (lambda (caso)
                   `((equal? ,valor ,(car caso)) ,(cadr caso)))
                 casos))))
(cond-de-switch '(switch dia (1 "lunes") (2 "martes")))
```

Da `(cond (((equal? dia 1) "lunes") ((equal? dia 2) "martes")))`: un `cond` de una sola cláusula,
que es la lista de todas. Las cláusulas van **sueltas** después de `cond`, y eso es lo que hace la
coma con arroba de la sección 1.4, `,@`, o `cons`:

::: solucion 6-4-14
:::

El `cond` armado, copiado en el editor, vale lo que valdría el `switch`:

```scheme
(define dia 2)
(cond ((equal? dia 1) "lunes") ((equal? dia 2) "martes"))
```

**Las decisiones del enunciado.**

- **El valor se repite.** El `cond` calcula `(car l)` en cada cláusula hasta encontrar la que
  coincide: con diez casos, hasta diez veces. Sin efectos, el resultado es el mismo y solo cuesta
  tiempo. Para calcularlo una vez habría que nombrarlo con un `let`, como en el ejercicio 6-4-13:

  ```scheme sin-ejecutar
  (let ((v (car l)))
    (cond ((equal? v 1) 'uno)
          ((equal? v 2) 'dos)))
  ```

  y aparece el mismo peligro: un caso o un resultado que use una variable `v` quedaría capturado.
  La fuente copia el valor, y el enunciado también.
- **`equal?`.** Compara números, símbolos, cadenas y listas por su contenido. `eqv?` fallaría con
  cadenas y listas: dos cadenas iguales no son el mismo objeto.
- **Sin casos.** La función daría `(cond)`, que no es una expresión de R5RS: su gramática pide al
  menos una cláusula. Por eso el enunciado supone al menos un caso. Si ningún caso coincide, el
  `cond` no tiene valor especificado, como el `switch`.

**Para probar una variante.** Un caso `(else resultado)` que pase al `cond` como está, sin
`equal?`: hace falta un `if` dentro de la función del `map`.

**Otras soluciones.** Sin cuasicita, con `cons` y `list`, que es la forma de la fuente:

::: solucion 6-4-14 con-cons
:::

Sin `map`, recorriendo los casos con una recursión como las de la sección 3.5:

::: solucion 6-4-14 recursiva
:::

**Referencias.** Algo parecido hace R5RS con `case`, la forma de Scheme que más se parece al
`switch`: R5RS, en su sección 7.3, la define con un `let` que nombra el valor, para calcularlo una
sola vez, y una cadena de `if` que lo busca con `memv` en la lista de cada caso, que son datos sin
calcular. El ejercicio 6-4-13 arma `or` con un `let` y un `if`.

## Ejercicio 6-4-15 — Una potencia escrita como programa {#ejercicio-6-4-15}

**Ejemplos primero.** Con la base 3, y después con la base simbólica `x`:

| Llamada | Valor |
|---|---|
| `(expresion-de-potencia 3 0)` | `1` |
| `(expresion-de-potencia 3 1)` | `(* 3 1)` |
| `(expresion-de-potencia 3 2)` | `(let ((m (* 3 1))) (* m m))` |
| `(expresion-de-potencia 'x 3)` | `(* x (let ((m (* x 1))) (* m m)))` |
| `(expresion-de-potencia 'x 4)` | `(let ((m (let ((m (* x 1))) (* m m)))) (* m m))` |

Cada expresión contiene la de un exponente menor: la expresión para 4 es el cuadrado de la expresión para 2, y la de 3
es `x` por la de 2. Es la traza de `potencia-rapida` del ejemplo 2-6-potencia-rapida, pero escrita
en lugar de calculada.

**Los casos.** Son los de `potencia-rapida`, que se copian uno por uno:

1. **Un ejemplo:** `(expresion-de-potencia 'x 4)`.
2. **Su estructura:** 4 es par; su mitad es 2.
3. **El resultado sobre la parte:** `(expresion-de-potencia 'x 2)` es
   `(let ((m (* x 1))) (* m m))`.
4. **Cómo se combina:** se pone esa lista en el lugar de la expresión del `let`,
   `(let ((m …)) (* m m))`.

Con un exponente impar, la combinación es la lista `(* x …)` con la expresión para $p-1$ en el
segundo operando. Con 0, el número 1.

**Una primera versión que falla.** La cuasicita deja escribir la forma fija tal como se ve. Sin
comas, en cambio, todo queda fijo:

```scheme sin-ejecutar
(else `(* n (expresion-de-potencia n (- p 1))))
```

Esa cláusula devuelve, para cualquier base, la lista `(* n (expresion-de-potencia n (- p 1)))`:
el nombre `n` y la llamada quedan escritos como datos, sin evaluar. Una coma delante de `n` pone el
valor de la base, y otra delante de la llamada pone la expresión que devuelve. Con las dos comas en
cada cláusula:

::: solucion 6-4-15
:::

**Por qué un `let`.** El cuadrado de una expresión $e$ también se puede escribir `(* e e)`, sin
nombrar nada:

```scheme
(define (expresion-con-repeticion n p)
  (cond ((zero? p) 1)
        ((even? p)
         (let ((e (expresion-con-repeticion n (quotient p 2))))
           `(* ,e ,e)))
        (else `(* ,n ,(expresion-con-repeticion n (- p 1))))))

; Cuántas veces aparece * en una expresión, a cualquier profundidad (4.5).
(define (multiplicaciones e)
  (cond ((eq? e '*) 1)
        ((pair? e) (+ (multiplicaciones (car e)) (multiplicaciones (cdr e))))
        (else 0)))

(expresion-con-repeticion 'x 4)
(multiplicaciones (expresion-con-repeticion 2 20))
(multiplicaciones (expresion-con-repeticion 2 100))
```

La expresión para 4 es `(* (* (* x 1) (* x 1)) (* (* x 1) (* x 1)))`: la subexpresión se escribe
dos veces, y quien la evalúe la calcula dos veces. Con exponente 20 la expresión tiene 35
multiplicaciones, y con 100, 163: más que las 20 o 100 de la potencia lenta, que multiplica de a
uno. El `let` calcula la subexpresión una sola vez y la nombra: con exponente 1000, la expresión del
ejercicio tiene 15 multiplicaciones, y la repetida, 1511. Ese ahorro es el de la sección 2.6, que
llamaba a `cuadrado` con el valor ya calculado: un `let` es una abstracción aplicada (ejemplo
6-4-azucar), y aplicar es nombrar el argumento una vez.

**Ninguna base queda capturada.** El `let` de cada cuadrado liga `m`, y la base `n` podría llamarse
`m`: `(expresion-de-potencia 'm 3)` es `(* m (let ((m (* m 1))) (* m m)))`. La `m` de `(* m 1)` y
la de `(* m …)` de afuera están libres: la expresión de una variable de `let` está fuera
de su alcance, como en el ejemplo 6-4-ligaduras. El cuerpo, `(* m m)`, es siempre el mismo, y la base
nunca cae en él. Verificar evalúa la expresión con `m` igual a 2 y obtiene $2^p$. Compárese con la
expansión de `or` del ejercicio 6-4-13, donde la segunda expresión sí cae dentro del cuerpo del
`let`, y una variable suya puede quedar capturada.

**Ambigüedades del enunciado.** Con exponente 1 la expresión es `(* 3 1)`, una multiplicación por 1:
`potencia-rapida` tampoco tiene un caso aparte para 1. Agregarlo (`((= p 1) n)`) da expresiones más
cortas, pero otras: el enunciado fija la forma para que Verificar compare listas exactas.

**Lo que Verificar no ve.** Verificar compara las listas, cuenta las multiplicaciones con exponente
1000 y calcula el valor de las expresiones con un evaluador chico, escrito dentro de la prueba, que
entiende números, variables, `*` y `let` de una variable. No mira cómo se armó la lista: con
cuasicita o con `list` da lo mismo.

**Otras soluciones.** La misma lista, armada con `list` y citas:

::: solucion 6-4-15 con-list
:::

Es más larga de leer: la forma `(let ((m …)) (* m m))` queda repartida en tres llamadas a `list`.

**Referencias.** La idea es la del ejercicio 1.16 de SICP y la del ejemplo 2-6-potencia-rapida.
Escribir un programa que escribe programas vuelve en los ejercicios 6-4-13 y 6-4-16 (la expansión
de `or`). El evaluador chico de las pruebas es pariente de `valor`, del ejemplo 4-6-valor, con un
entorno para las variables del `let`: es la idea del evaluador de expresiones del capítulo 10.

## Ejercicio 6-4-16 — Generar el generador de or {#ejercicio-6-4-16}

**Cómo se predice.** Se cuentan los niveles desde afuera: la cuasicita de afuera es el nivel 1, una
cuasicita dentro de ella sube al 2, y cada coma baja uno. Lo que sigue a una coma que deja el nivel
en 0 se calcula; todo lo demás, cuasicitas y comas incluidas, queda en la lista como dato, y el
intérprete lo escribe con las formas largas de la sección 1.4. La tabla, con cada valor explicado,
se muestra más abajo, junto con la solución del código.

**Ejemplos primero.** La parte A no tiene argumentos: su valor es una sola lista, la definición de
6-4-13 con las formas largas en el cuerpo.

| Expresión | Valor |
|---|---|
| `definicion-de-expansion-de-or` | `(define (expansion-de-or e1 e2) (quasiquote (let ((v (unquote e1))) (if v v (unquote e2)))))` |
| `(cadr definicion-de-expansion-de-or)` | `(expansion-de-or e1 e2)` |
| `(definicion-de-or-con-nombre 'o-calculado-una-vez)` | `(define (o-calculado-una-vez e1 e2) (quasiquote (let ((v (unquote e1))) (if v v (unquote e2)))))` |

**A. La versión que falla.** La primera idea es envolver la definición en una cuasicita, quitando la
de adentro, que parece sobrar:

```scheme sin-ejecutar
(define definicion-de-expansion-de-or
  `(define (expansion-de-or e1 e2)
     (let ((v ,e1))
       (if v v ,e2))))
```

Si se la ejecuta, el intérprete responde con un error: `e1` no está definida. Sin la cuasicita de adentro, las comas
de `,e1` y `,e2` quedan en el nivel de afuera, y se calculan **ahora**, al armar la lista, cuando
todavía no hay ningún `e1`. Esas comas son de la función que se está definiendo: tienen que llegar
a la lista, para calcularse cuando alguien llame a `expansion-de-or`. Con la cuasicita de adentro,
la del cuerpo de 6-4-13, cada coma queda en el nivel 1 y la cuasicita de afuera no la toca: la
definición se copia tal como está escrita, y se le pone delante una cuasicita.

**B. Una coma en el nivel de afuera.** El nombre es lo único que cambia, y está en la cabecera, en
el nivel 1: con una coma se calcula, `(,nombre e1 e2)`. Las comas del cuerpo siguen en la
cuasicita de adentro y no cambian:

::: solucion 6-4-16
:::

**Tres momentos.** Al calcular `(definicion-de-or-con-nombre 'g)` se pone el nombre; al ejecutar la
definición que resulta (en el editor, copiándola) se define `g`, y al llamar a `(g 'a 'b)` se ponen
`a` y `b` en el `let`. Las comas del nivel de afuera se calculan en el primer momento, y las del de
adentro, en el último. Es lo que muestran las filas 2 a 4 de la tabla.

**Una variante difícil.** Si también la variable del `let` fuera un argumento, para poder elegir un
nombre que no capture nada (la captura del ejercicio 6-4-13), habría que ponerla en el nivel 2. Con
`,,variable` se calcula, pero queda con una coma delante, `(unquote w)`, y la definición pondría
ahí el valor de una variable `w` que no existe. Con `,',variable`, la coma de afuera calcula la cita
y la de adentro la deja: queda `(unquote (quote w))`, que al llamar a la función vale `w`. La
definición funciona, pero no es la lista que se escribiría a mano: por eso el enunciado deja fija la
variable.

**Lo que Verificar no ve.** Las pruebas comparan listas, y en la parte A una cita da la misma lista
que la cuasicita, porque ninguna coma está en el nivel de afuera. Que se use una cuasicita lo
controla quien resuelve. Que la definición armada funcione se comprueba copiándola en el editor,
sin `eval`, que la Parte I no usa.

**Otras soluciones.** La parte A con una cita, que da la misma lista, y la B con `list`: la cabecera
se arma, y el cuerpo, que no cambia, va citado. Una cuasicita citada, `` '`(…) ``, es un dato como
cualquier otro.

::: solucion 6-4-16 con-cita-y-list
:::

**Referencias.** La fuente define `make-make-or`, sin argumentos, y su `make-or` calcula `(eval
,expr1)` dentro del `let`; aquí no hace falta. Las macros, que la Parte I no usa, son funciones que
arman programas como estas, y el intérprete las ejecuta antes que el programa.

## Ejercicio 6-4-17 — Llamadas de un solo operando {#ejercicio-6-4-17}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(llamada-currificada 'f '(a))` | `(f a)` |
| `(llamada-currificada 'f '(a b))` | `((f a) b)` |
| `(llamada-currificada 'f '(a b c))` | `(((f a) b) c)` |
| `(con-llamadas-de-un-operando '(f a b))` | `((f a) b)` |
| `(con-llamadas-de-un-operando '(f (g a b) c))` | `((f ((g a) b)) c)` |

**A. `llamada-currificada`.** Las tres primeras filas muestran el patrón: con un operando más, lo que
había queda como operador de una llamada nueva. `(((f a) b) c)` es la llamada de `((f a) b)` a `c`.
Leída al revés, desde el operador: primero se arma `(f a)`, y esa lista es el operador con el que
siguen `b` y `c`. Es una recursión con acumulador (sección 3.7): lo armado hasta ahora viaja como
primer argumento.

1. **Un ejemplo:** `(llamada-currificada 'f '(a b c))`.
2. **Su estructura:** el primer operando es `a`; quedan `(b c)`.
3. **El resultado sobre la parte:** `(llamada-currificada '(f a) '(b c))` da `(((f a) b) c)`, que
   es lo pedido.
4. **Cómo se combina:** no hace falta combinar; basta con llamar con `(list operador (car operandos))`
   como operador nuevo. Sin operandos, el operador es el resultado.

**Una versión que falla.** La recursión más directa sobre la lista de operandos pone el resto de los
operandos adentro, del lado derecho:

```scheme sin-ejecutar
(define (llamada-currificada operador operandos)
  (if (null? operandos)
      operador
      (list operador (llamada-currificada (car operandos) (cdr operandos)))))
```

Con `'f` y `'(a b c)` da `(f (a (b c)))`: `f` aplicada al resultado de aplicar `a` a `(b c)`. Es otra
expresión, no la misma escrita de otro modo: en la notación de la cátedra, $((f\,a)\,b)$ y
$(f\,(a\,b))$ son términos distintos, y por eso la aplicación se escribe siempre entre paréntesis.
La aplicación de varios argumentos asocia a la izquierda.

**B. `con-llamadas-de-un-operando`.** Dos casos, según la forma de la expresión, como en la sección
4.5:

- un átomo queda igual;
- una llamada se transforma en tres pasos: el operador se transforma (puede ser una llamada, como
  `((f a b) c d)`), cada operando se transforma, y con esas partes se arma la llamada currificada.

Si el operador no se transforma, `((f a b) c d)` da `(((f a b) c) d)`, donde queda una llamada de dos
operandos; Verificar lo prueba. Transformar los operandos es recorrer una lista de expresiones, con
una segunda función que llama a la primera por cada elemento, como la recursión sobre un bosque de
la sección 4.4:

::: solucion 6-4-17
:::

**Qué significa.** La transformación no cambia el valor si cada procedimiento está currificado. Con
una suma currificada como las funciones del ejemplo 6-4-azucar, la expresión `(suma (suma 1 2) 3)` se escribe
`((suma ((suma 1) 2)) 3)`, que es lo que devuelve `con-llamadas-de-un-operando`:

```scheme
(define suma
  (lambda (x)
    (lambda (y) (+ x y))))

((suma ((suma 1) 2)) 3)
```

Da 6. Para que la expresión transformada calcule lo mismo que la original hay que currificar también
los procedimientos: la transformación cambia las llamadas, y el ejemplo 6-4-azucar cambia las
`lambda`. Las dos juntas son la traducción de varios parámetros al cálculo lambda.

**Ambigüedades del enunciado.** El enunciado decide que toda lista es una llamada. En Scheme,
`(lambda (x y) x)` o `(if a b c)` también son listas, y la transformación las trataría como llamadas:
`(lambda (x y) x)` daría `((lambda (x y)) x)`, que no es una expresión de Scheme. Un lenguaje con
formas especiales necesita un caso para cada una, como `sin-let` del ejercicio 6-4-18. Tampoco hay
llamadas sin operandos: `(con-llamadas-de-un-operando '(f))` da `f`, que en Scheme no es lo mismo
que llamar a `f`; en el cálculo lambda no hay funciones sin argumentos.

**Lo que Verificar no ve.** Verificar compara las listas. No ve si `llamada-currificada` usa un
acumulador o un pliegue.

**Otras soluciones.** `llamada-currificada` es un pliegue por la izquierda de la lista de operandos
con `list` (sección 5.6), con el operador como valor inicial: `(plegar-izquierda list 'f '(a b c))`
calcula `(list (list (list 'f 'a) 'b) 'c)`. Y la segunda función de la solución es `map` (sección
5.1):

::: solucion 6-4-17 orden-superior
:::

**Referencias.** La currificación como `lambda` anidadas es el ejemplo 6-4-azucar; aquí se currifican
las llamadas, y el ejercicio 6-4-10 currifica las `lambda` como datos.

## Ejercicio 6-4-18 — Todo let a lambda {#ejercicio-6-4-18}

**Ejemplos primero.**

| Expresión | `sin-let` |
|---|---|
| `x` | `x` |
| `(+ 1 (* 2 3))` | `(+ 1 (* 2 3))` |
| `(let ((x 1) (y 2)) (+ x y))` | `((lambda (x y) (+ x y)) 1 2)` |
| `(let ((x 1)) (let ((y 2)) (+ x y)))` | `((lambda (x) ((lambda (y) (+ x y)) 2)) 1)` |
| `(let ((x (let ((y 2)) (* y y)))) (+ x 1))` | `((lambda (x) (+ x 1)) ((lambda (y) (* y y)) 2))` |
| `(list (quote (let ((x 1)) x)) (let ((x 1)) x))` | `(list (quote (let ((x 1)) x)) ((lambda (x) x) 1))` |

La tercera fila es la de 1-8-41. En la cuarta, el `let` de adentro está en el cuerpo; en la quinta,
en la expresión de una variable; en la última, el primer `let` está citado y queda como está.

**Los casos.** Una expresión es un átomo o una lista (sección 4.5), y entre las listas hay dos que
piden un trato especial:

- un átomo (un símbolo, un número) queda igual;
- una cita, `(quote d)`, queda igual: `'(let ((x 1)) x)` se lee como `(quote (let ((x 1)) x))`
  (sección 1.4), y su valor es una lista, no un `let` que se evalúe;
- un `let` se reescribe como en 1-8-41, pero con las partes ya sin `let`;
- cualquier otra lista (una llamada, un `if`, una `lambda`, un `cond`) se recorre elemento por
  elemento, con `map`.

**El caso del `let`, en cuatro pasos.**

1. **Un ejemplo:** `(let ((x (let ((y 2)) (* y y)))) (let ((z x)) z))`.
2. **Su estructura:** las ligaduras `((x (let ((y 2)) (* y y))))`, con los nombres `(x)` y las
   expresiones `((let ((y 2)) (* y y)))`, y el cuerpo `(let ((z x)) z)`.
3. **El resultado sobre las partes:** `sin-let` de cada expresión da `((lambda (y) (* y y)) 2)`, y del
   cuerpo, `((lambda (z) z) x)`. Los nombres no cambian.
4. **Cómo se combina:** como en 1-8-41, la `lambda` con los nombres y el cuerpo nuevo, seguida de las
   expresiones nuevas: `((lambda (x) ((lambda (z) z) x)) ((lambda (y) (* y y)) 2))`.

**Una versión que falla.** Copiar 1-8-41 y agregar la recursión solo en el cuerpo:

```scheme sin-ejecutar
((eq? (car e) 'let)
 (let ((ligaduras (cadr e)))
   (cons (list 'lambda (map car ligaduras) (sin-let (caddr e)))
         (map cadr ligaduras))))
```

deja intacto el `let` de la quinta fila: las expresiones de las variables también son código, y
pueden tener un `let`. Con `(map sin-let (map cadr ligaduras))` en el lugar de `(map cadr ligaduras)`,
la solución queda así:

::: solucion 6-4-18
:::

**Por qué una `lambda` no pide un caso aparte.** `(lambda (n) cuerpo)` se recorre como cualquier
lista: el símbolo `lambda` y la lista de parámetros `(n)` quedan iguales, porque no tienen ningún
`let`, y el cuerpo se transforma. Lo mismo un `if` o un `cond`: sus partes son expresiones, o listas
de expresiones.

**Qué significa.** El resultado calcula lo mismo, porque un `let` es una abstracción aplicada
(ejemplo 6-4-azucar). La expresión del enunciado y su versión sin `let`:

```scheme
(* 2 (let ((x 3)) (let ((y x)) (+ x y))))
(* 2 ((lambda (x) ((lambda (y) (+ x y)) x)) 3))
```

Las dos valen 12. La y de adentro vale lo que la x de afuera, 3: la `x` de `(y x)` está dentro del
alcance de la `lambda (x)`, como en el `let` anidado.

**Ambigüedades del enunciado.**

- **Un `let` con nombre** (sección 1.8), como `(let bucle ((i 0)) …)`, no es una abstracción aplicada:
  la función se llama a sí misma, y su traducción necesita `letrec` (SICP, ejercicio 4.8). El
  enunciado lo deja afuera; con uno, `(map car 'bucle)` daría error.
- **Una variable llamada `let` o `quote`**, como `(lambda (let) let)`, haría que una lista que no es
  un `let` pareciera uno. Un transformador de verdad sabe en qué lugares una lista es una forma
  especial; aquí el enunciado lo descarta.
- **Las listas de datos de un `case`** también están citadas sin `quote` a la vista: aquí se recorren
  como cualquier lista, lo que da lo mismo mientras no empiecen con `let`.

**Lo que Verificar no ve.** Verificar compara las listas. No comprueba que la expresión transformada
calcule lo mismo que la original: para eso habría que evaluarla, y la Parte I no usa `eval`.

**Otras soluciones.** Primero se quitan los `let` de las partes, y después `let->lambda` de 1-8-41,
sin cambios, reescribe el de arriba:

::: solucion 6-4-18 con-la-de-1-8-41
:::

Y con cuasicita (sección 1.4), donde `,@` pone las expresiones de las variables sueltas, detrás de la
`lambda`:

::: solucion 6-4-18 cuasicita
:::

**Referencias.** SICP, ejercicio 4.6 (`let->combination`): el evaluador de SICP trata `let` como un
**azúcar sintáctico**, que se traduce a lo que ya sabe evaluar. Lo mismo se hace en el cálculo lambda
del capítulo 6, donde no hay `let`. La fuente, un problema optativo del proyecto de Scheme de CS 61A,
lo escribe con dos auxiliares, `zip` y `check-special`; aquí `map car` y `map cadr` hacen de `zip`.

## Ejercicio 6-4-19 — Variables libres de un minilenguaje {#ejercicio-6-4-19}

**Ejemplos primero.**

| Expresión | Libres |
|---|---|
| `42` | `()` |
| `x` | `(x)` |
| `(+ y (+ x y))` | `(y x)` |
| `(let ((x 1)) (+ x y))` | `(y)` |
| `(let ((x y)) (+ x z))` | `(y z)` |
| `(let ((x x)) x)` | `(x)` |
| `(let ((x 1) (y x)) (+ x y))` | `(x)` |

La tercera fila fija el orden: `y` aparece primero, y aunque vuelva a aparecer, el conjunto la tiene
una vez, adelante. La sexta y la séptima son las sutiles: la expresión de una variable de `let` está
fuera de su alcance (como en el ejemplo 6-4-ligaduras), así que la `x` de `(let ((x x)) x)` que da
el valor es libre, y la de `(y x)` también, aunque otra ligadura del mismo `let` se llame `x`.

**Los casos.** Uno por forma del minilenguaje:

- un número no tiene variables: `()`;
- una variable es libre: la lista con ella;
- `(+ e1 e2)` e `(if e1 e2 e3)` no ligan nada: las libres de sus partes, juntas, en orden;
- `(let ((x e1)) e2)` liga `x` solo en `e2`: las libres de `e1`, y después las de `e2` sin la `x`.

En el cálculo lambda, ese `let` es la abstracción aplicada $(\lambda x.e_2\;e_1)$ (ejemplo
6-4-azucar), y sus libres son las de esa aplicación: las de $e_1$, más las de $e_2$ menos $x$.

**Juntar dos conjuntos en orden.** La `union` de la sección 3.8 pone primero los elementos de `a` que
no están en `b`, y después `b`. Con ella, la versión A da los conjuntos correctos, pero en otro orden:

```scheme sin-ejecutar
(libres-de-expresion '(+ y (+ x y)))   ; ⇒ (x y), y no (y x)
```

`(union '(y) '(x y))` es `(x y)`: la `y`, que está en los dos, la pone `b`, al final. Para el orden de
primera aparición, los de `a` van primero, todos, y después los de `b` que faltan:
`(append a (diferencia b a))`. Es `union-al-final`.

**A. `let` de una variable.** Con `union-al-final`, cada caso es una línea. El `let` saca su única
ligadura con `car` y `cadr`:

```scheme sin-ejecutar
(define (libres-de-expresion e)
  (cond ((number? e) '())
        ((symbol? e) (list e))
        ((eq? (car e) '+)
         (union-al-final (libres-de-expresion (cadr e))
                         (libres-de-expresion (caddr e))))
        ((eq? (car e) 'if)
         (union-al-final (libres-de-expresion (cadr e))
                         (union-al-final (libres-de-expresion (caddr e))
                                         (libres-de-expresion (cadddr e)))))
        (else
         (let ((x (car (car (cadr e))))
               (e1 (cadr (car (cadr e)))))
           (union-al-final (libres-de-expresion e1)
                           (diferencia (libres-de-expresion (caddr e))
                                       (list x)))))))
```

Si se quita `x` de las libres de todo el `let`, y no solo del cuerpo, `(let ((x x)) x)` da `()`: la
`x` libre de la expresión desaparece. Verificar lo prueba.

**B. `let` de varias variables.** Con varias ligaduras, cada parte es una lista:

1. **Un ejemplo:** `(let ((a b) (c d)) (if a (+ c e) b))`.
2. **Su estructura:** los nombres `(a c)`, que salen con `(map car ligaduras)`; las expresiones
   `(b d)`, con `(map cadr ligaduras)`; el cuerpo `(if a (+ c e) b)`.
3. **El resultado sobre las partes:** `map` da las libres de cada expresión, `((b) (d))`, y las del
   cuerpo son `(a c e b)`.
4. **Cómo se combina:** la unión de las de las expresiones, `(b d)`, y las del cuerpo menos los
   nombres, `(diferencia '(a c e b) '(a c))`, que es `(e b)`: en total, `(b d e)`.

La unión de una lista de conjuntos es `union-de-todos`, una recursión sobre la lista. Con ella, `+` e
`if` también caben en un solo caso: las libres de todos los elementos de la lista que siguen al
primero. La versión A deja de hacer falta, porque un `let` de una variable es un `let` de varias con
una sola:

::: solucion 6-4-19
:::

**Ambigüedades del enunciado.**

- **El orden.** Un conjunto no tiene orden, pero Verificar compara listas: el enunciado fija el de
  primera aparición libre, que es el que da leer la expresión de izquierda a derecha.
- **`let` y no `let*`.** En `(let ((x 1) (y x)) …)`, la `x` de `(y x)` es libre. Con `let*` estaría
  ligada por la primera ligadura, y la respuesta sería `()`.
- **`+` e `if` no son variables.** En Scheme, `+` es una variable libre, cuyo valor viene del entorno
  global (ejemplo 6-4-ligaduras). En el minilenguaje son palabras fijas, como `let`, y por eso
  `(+ x 1)` tiene solo a `x` como libre.

**Lo que Verificar no ve.** Verificar compara las listas. No mira si la solución calcula conjuntos en
cada paso o apariciones con repetidos que filtra al final.

**Otras soluciones.** En lugar de juntar conjuntos, se recorren las apariciones de izquierda a
derecha, con la lista de las variables que ligan los `let` de alrededor, que crece al entrar en un
cuerpo; una variable que está en esa lista no es libre. Se juntan todas las apariciones libres, con
repetidos, y al final `sin-repetidos` (ejemplo 3-9-frecuencias) deja la primera de cada una:

::: solucion 6-4-19 con-ligadas
:::

La lista de ligadas es la misma que usa el ejercicio 6-4-20 para los índices de De Bruijn.

**Referencias.** Libres y ligadas son las de la sección 6.4, en otro lenguaje. Las variables libres de
un término del cálculo lambda, como función, son una etapa del reductor del capítulo 9: este
ejercicio la prepara sin escribirla.

## Ejercicio 6-4-20 — Direcciones léxicas e índices de De Bruijn {#ejercicio-6-4-20}

**Ejemplos primero.** Para cada aparición ligada se buscan, subiendo por el término, las λ que hay
hasta la que la liga; la cantidad de las que quedan en el camino es su índice.

| Término | Sin nombres | Por qué |
|---|---|---|
| $\lambda x.x$ | `(λ 0)` | la x la liga la λ que la rodea, sin ninguna en el medio |
| $\lambda x.\lambda y.(x\,y)$ | `(λ (λ (1 0)))` | entre x y su λ está λy; y está pegada a la suya |
| $\lambda x.(x\,z)$ | `(λ (0 z))` | z es libre: queda con su nombre |
| $\lambda x.\lambda x.x$ | `(λ (λ 0))` | la liga la λx de adentro, la más cercana |
| $\lambda x.(\lambda y.(x\,y)\;x)$ | `(λ ((λ (1 0)) 0))` | la misma x vale 1 dentro de λy y 0 afuera |

La última fila muestra lo que hace falta: el índice no es una propiedad de la variable, sino de la
aparición y de lo que la rodea. El árbol del término lo deja ver, con una flecha punteada de cada
aparición ligada a su λ y el índice en la flecha:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  lx [label="λx"]
  a1 [label="@"]
  ly [label="λy"]
  x2 [label="x"]
  a2 [label="@"]
  x1 [label="x"]
  y1 [label="y"]
  lx -> a1
  a1 -> ly
  a1 -> x2
  ly -> a2
  a2 -> x1
  a2 -> y1
  x1 -> lx [style=dashed, constraint=false, label=" 1"]
  y1 -> ly [style=dashed, constraint=false, label=" 0"]
  x2 -> lx [style=dashed, constraint=false, label=" 0"]
}
```

**Los casos, por la forma del término.** Como `texto-del-termino` del ejemplo 6-4-terminos, un caso
por tipo de término:

- una **variable**: si alguna λ de alrededor la liga, su índice; si no, la variable misma;
- una **abstracción** `(λ x M)`: la lista `(λ M')`, donde `M'` es el cuerpo sin nombres;
- una **aplicación** `(M N)`: la lista de las dos partes sin nombres.

**El acumulador.** El caso de la variable necesita saber qué λ la rodean, y en qué orden. Eso no está
en la variable: se junta al bajar. Se agrega un argumento, `ligadas`, con los parámetros de las λ que
se atravesaron, **de la más cercana a la más lejana**. En los cuatro pasos:

1. Un ejemplo: en $\lambda x.\lambda y.(x\,y)$, al llegar a la aplicación `(x y)`, `ligadas` vale
   `(y x)`.
2. Su estructura: al entrar en una abstracción, su parámetro se pone **adelante** de `ligadas`,
   porque pasa a ser el más cercano.
3. El resultado sobre las partes: cada aparición busca su nombre en `ligadas`; la posición donde lo
   encuentra, contando desde 0, es la cantidad de λ que hay en el medio. `x` está en la posición 1 de
   `(y x)`, y `y` en la 0.
4. Cómo se combina: la abstracción arma `(λ M')` y la aplicación, `(M' N')`. Al principio `ligadas` es
   `'()`, y la función pedida es la auxiliar con ese valor inicial.

La búsqueda devuelve la **primera** posición: si dos λ ligan el mismo nombre, como en
$\lambda x.\lambda x.x$, encuentra la de adentro, que es la que manda (la regla de la sección: cada
aparición la liga la λ más cercana que tenga su nombre). Si no la encuentra, devuelve `#f`, y la
variable es libre.

**La versión que falla.** Agregar el parámetro al final de la lista, con
`(append ligadas (list (parametro-de t)))`, parece lo mismo y da otro número:

```scheme sin-ejecutar
(en-indices-de-bruijn '(λ x (λ y (x y))))   ; da (λ (λ (0 1)))
```

La posición en esa lista cuenta las λ **desde la raíz**, no desde la aparición: es el *nivel* de la
λ que la liga, no la distancia. Y cuando dos λ ligan el mismo nombre, la búsqueda encuentra primero
la de afuera: $\lambda y.\lambda x.\lambda x.x$ daría `(λ (λ (λ 1)))`, como si la x la ligara la λx
del medio, cuando la liga la de adentro y debe dar `(λ (λ (λ 0)))`. Por eso el parámetro nuevo va
adelante, con `cons`.

::: solucion 6-4-20
:::

**Ambigüedades del enunciado.** La fuente C311 llama a esto *dirección léxica*, y hay dos decisiones
que el enunciado fija:

- **Desde 0 o desde 1.** De Bruijn contaba desde 1; Pierce (TAPL) y la mayoría de los
  implementadores, desde 0, que es la posición en la lista. Aquí, desde 0.
- **Si la λ conserva su parámetro.** Una dirección léxica puede dejarlo, como `(λ x (λ y (1 0)))`,
  que se lee mejor. Pero entonces dos términos que solo difieren en los nombres ligados no dan lo
  mismo, y el ejercicio 6-4-21 necesita que den lo mismo. Sin el parámetro es la forma de De Bruijn.

Las variables libres podrían también recibir un número, contando las λ hasta una lista de nombres
libres fijada de antemano (el *contexto* de Pierce). Aquí quedan con su nombre: así se distingue a
simple vista una libre de una ligada, porque una es un símbolo y la otra un número.

**Otras soluciones.** En lugar de buscar la posición, cada ligadura puede guardar el **nivel** de su
λ (cuántas λ la rodean), y la función lleva el nivel actual. La distancia es la resta: el nivel
actual, menos el de la ligadura, menos uno. La lista de ligaduras es una tabla de la sección 3.9, y
`assq` encuentra la más cercana porque está adelante:

::: solucion 6-4-20 con-niveles
:::

**Lo que Verificar no ve.** Verificar compara el resultado: no ve si el índice sale de una posición
o de una resta, ni si hay un acumulador.

**Referencias.** El ejercicio 6-4-21 usa esta función para decidir si dos términos son
α-equivalentes. El recorrido es el de las listas anidadas de la sección 4.5, con un argumento más
que junta lo que se atraviesa al bajar. Los términos sin nombres sirven también para sustituir sin
capturar: como no hay nombres ligados, no hay nada que renombrar; es una de las maneras posibles de
escribir el reductor del capítulo 9.

## Ejercicio 6-4-21 — Alfa-equivalentes {#ejercicio-6-4-21}

**Ejemplos primero.** Cada par, con sus índices de De Bruijn:

| Términos | Sin nombres | ¿α-equivalentes? |
|---|---|---|
| $\lambda x.(x\,z)$, $\lambda y.(y\,z)$ | `(λ (0 z))`, `(λ (0 z))` | sí |
| $\lambda x.(x\,z)$, $\lambda x.(x\,w)$ | `(λ (0 z))`, `(λ (0 w))` | no: las libres no se renombran |
| $\lambda x.\lambda y.(x\,y)$, $\lambda y.\lambda x.(y\,x)$ | `(λ (λ (1 0)))` las dos | sí |
| $\lambda x.\lambda y.x$, $\lambda y.\lambda y.y$ | `(λ (λ 1))`, `(λ (λ 0))` | no: captura |
| $\lambda x.y$, $\lambda y.y$ | `(λ y)`, `(λ 0)` | no: una libre, una ligada |

**A. Con los índices.** El ejercicio 6-4-20 borró justamente lo que el renombre puede cambiar, los
nombres de las variables ligadas, y dejó lo que no puede cambiar: a qué λ apunta cada aparición y qué
libres hay. Dos términos son α-equivalentes si, sin nombres, son la misma lista:

::: solucion 6-4-21
:::

**B. Sin índices.** Se recorren los dos términos a la vez, con un caso por forma, y tienen que tener
la misma forma en cada lugar: dos variables, dos abstracciones o dos aplicaciones; cualquier otra
combinación da `#f`. Al entrar en dos abstracciones a la vez, sus parámetros forman un **par**: `x1`
en el primer término corresponde a `x2` en el segundo. Los pares se juntan en una lista, el más
cercano primero, como las ligadas de 6-4-20. Al llegar a dos variables se busca, desde el par más
cercano:

1. si `x1` es la izquierda de un par, `x2` tiene que ser su derecha;
2. si `x2` es la derecha de un par y `x1` no es su izquierda, no son la misma variable;
3. si no aparecen en ningún par, las dos son libres, y tienen que llamarse igual.

**La versión que falla.** Sin la segunda regla, la búsqueda parece completa:

```scheme sin-ejecutar
(define (misma-variable? x1 x2 pares)
  (cond ((null? pares) (eq? x1 x2))
        ((eq? x1 (car (car pares))) (eq? x2 (cdr (car pares))))
        (else (misma-variable? x1 x2 (cdr pares)))))
```

pero `(alfa-equivalentes? '(λ x y) '(λ y y))` da `#t`. En el par `(x . y)`, la `y` de la izquierda no
es `x`, así que se sigue buscando; la lista se termina, y las dos se llaman `y`: «dos libres con el
mismo nombre». Pero la `y` de la derecha no es libre: la liga su λ. La segunda regla mira los dos
lados del par, y la prueba «una libre frente a una ligada del mismo nombre» la exige.

::: solucion 6-4-21 con-pares
:::

**Ambigüedades del enunciado.** El enunciado no dice qué pasa con un dato que no es un término, como
`(λ x)` o `(a b c)`. Las dos versiones pueden responder distinto (la A mira solo los dos primeros
elementos de `(a b c)`, y la B lo rechaza), y las pruebas solo dan términos. Para no aceptar datos
mal formados, se pregunta antes `termino?`, del ejercicio 6-4-06.

**Así corrige Verificar.** Las tablas marcadas `; comparar: alfa`, como las de los ★ 6-4-01 y
6-4-03, aceptan una respuesta α-equivalente a la esperada, y la comparación es esta: Verificar
recorre los dos términos a la vez, como la versión B, con la lista de las λ que rodean a cada uno, y
dos apariciones son la misma variable si las ligan λ de la misma posición, o si las dos son libres y
se llaman igual. Escribirla no adelanta el capítulo 9: decidir si dos términos se escriben igual
salvo renombres es solo comparar, sin sustituir ni reducir nada, y las etapas del reductor de ese
capítulo son la sustitución sin captura y la reducción.

**Lo que Verificar no ve.** Si la función usa los índices o los pares: las dos dan los mismos
valores.

**Referencias.** Los índices, del ejercicio 6-4-20; los renombres que valen y los que capturan, del
★ 6-4-03 y del ejemplo 6-4-sustitucion; la regla de la λ más cercana, de la sección.

## Ejercicio 6-4-22 — Ligadas con nombres únicos {#ejercicio-6-4-22}

**Ejemplos primero.** Con `con-nombres-unicos`:

| Expresión | Con nombres únicos |
|---|---|
| `(lambda (x) (lambda (x) x))` | `(lambda (v1) (lambda (v2) v2))` |
| `((lambda (a) a) (lambda (a) (a 1)))` | `((lambda (v1) v1) (lambda (v2) (v2 1)))` |
| `(f (lambda (x) (lambda (y) (x y))) (lambda (z) z))` | `(f (lambda (v1) (lambda (v2) (v1 v2))) (lambda (v3) v3))` |
| `(+ a 1)` | `(+ a 1)` |

La primera fila es la regla de la λ más cercana: la `x` del cuerpo es la de la `lambda` de adentro, y
pasa a llamarse como ella, `v2`. La segunda y la tercera muestran lo difícil: la `lambda` de la
derecha tiene que saber cuántos nombres gastó todo lo que está a su izquierda, **incluido lo que
está adentro** de la `lambda` del medio.

**Los casos, por la forma de la expresión.**

- Un **número**: queda igual, y no gasta nombres.
- Una **variable**: se busca en `renombres` con `assq`. Si está, la liga una `lambda` de
  alrededor y se reemplaza por su nombre nuevo; si no, es libre (como `+` o `f`) y queda igual.
- Una **`lambda`**: cada parámetro toma un nombre nuevo, desde `n`; el cuerpo se renombra con esos
  pares **delante** de los de afuera (así `assq` encuentra el más cercano, como en una tabla de la
  sección 3.9), y numerando desde `n` más la cantidad de parámetros.
- Una **llamada**: cada parte, de izquierda a derecha.

**El contador que va y vuelve.** En el original, el número del próximo nombre es una variable que se
incrementa cada vez que se usa, y lo que pasó adentro de una `lambda` queda registrado para la
siguiente. Sin asignación, eso se escribe así: cada llamada **recibe** el número del próximo nombre
y **devuelve**, junto con su resultado, el número del próximo nombre después de los que gastó. En
los cuatro pasos, para una llamada `(e1 e2 …)`:

1. Un ejemplo: `((lambda (a) a) (lambda (a) (a 1)))` desde 1.
2. Su estructura: una lista de expresiones.
3. El resultado sobre las partes: la primera, desde 1, da `((lambda (v1) v1) . 2)`; el resto, desde
   **2**, da `(((lambda (v2) (v2 1))) . 3)`.
4. Cómo se combina: se juntan las dos expresiones con `cons`, y el número final es el del resto, 3.

Es lo que hace `expresiones-renombradas`, con `let*` para que el resto use el número que devolvió la
primera. El par `(valor . siguiente)` es el de `aleatorio`: allí lo que pasa de una llamada a la
siguiente es la semilla; aquí, el número del próximo nombre.

**La versión que falla.** Renombrar las partes de una llamada con `map`, todas desde el mismo `n`,
parece más simple:

```scheme sin-ejecutar
(else (cons (map (lambda (parte) (car (renombrada parte renombres n))) e)
            n))
```

y da `((lambda (v1) v1) (lambda (v1) (v1 1)))`: las dos `lambda` se llaman `v1`. La expresión sigue
significando lo mismo (cada `v1` es de su propia `lambda`), pero los nombres no son únicos, que era lo
pedido. El número tiene que pasar de una parte a la siguiente.

::: solucion 6-4-22
:::

**Ambigüedades del enunciado.**

- **Qué es una llamada.** Toda lista que no empieza con `lambda`. Así `if` se trata como una
  variable libre y sus partes se renombran bien. Pero `let` y `quote` no se pueden tratar así:
  `(let ((x 1)) x)` se leería como una llamada, sin ligar nada, y dentro de `'(x y)` se renombraría
  un dato. Por eso el lenguaje del enunciado no los tiene: un `let` se escribe antes como una
  `lambda` aplicada (el ejercicio 6-4-18).
- **El orden de los nombres.** En el orden en que aparecen los parámetros al leer la expresión de
  izquierda a derecha: los de una `lambda` antes que los de su cuerpo. Otro orden también daría
  nombres únicos, pero las pruebas comparan listas exactas, y el enunciado tiene que fijar uno.
- **Si la expresión ya usa `v1`.** El enunciado lo descarta, y con razón: con una variable libre
  llamada `v1`, `(lambda (x) (v1 x))` daría `(lambda (v1) (v1 v1))`, y la `v1` libre quedaría
  capturada por el parámetro renombrado. Es la captura de la sección, y la regla 6 la evita del
  mismo modo: eligiendo un nombre nuevo que no esté libre en la expresión. Aquí bastaría con saltear
  los números cuyo nombre aparece libre.

**Un solo marco.** La fuente pregunta para qué sirve que todos los parámetros tengan nombres
distintos: con nombres únicos, parece que alcanzaría un solo marco, una sola tabla de nombres y
valores para todo el programa, en lugar de uno por cada llamada. Alcanza solo si cada `lambda` se
aplica a lo sumo una vez mientras se necesitan sus valores. Falla en dos casos:

- **La recursión.** En `factorial`, la llamada con `n` = 3 espera el resultado de la llamada con
  `n` = 2: los dos valores de `n` se necesitan a la vez, y el renombre no los separa, porque es una
  sola `lambda` en el texto.
- **Los procedimientos que devuelven procedimientos.** Con `sumador` de la sección 1.7,
  `(sumador 1)` y `(sumador 10)` devuelven dos procedimientos que siguen vivos, cada uno con su `n`.
  En un solo marco, la segunda llamada pisaría la `n` de la primera.

El renombre distingue los **lugares** del texto; los marcos distinguen las **llamadas**, que pueden
ser muchas para un mismo lugar.

**Otras soluciones.** El número del próximo nombre también se puede calcular en lugar de devolverlo:
cada parte de una llamada empieza después de los parámetros de las partes anteriores, y esos se
pueden contar. `expresion-renombrada` devuelve solo la expresión, y `renombrada` arma el par con la
cuenta:

::: solucion 6-4-22 contando-parametros
:::

Es más corta de pensar, pero recorre de más: cada parte se cuenta al renombrar la llamada que la
contiene, y otra vez en cada llamada de más afuera. La versión con el par recorre cada parte una sola
vez.

**Lo que Verificar no ve.** Si el número pasa de una parte a la siguiente o se cuenta: las dos dan
los mismos pares.

**Referencias.** La captura y la regla 6, del ejemplo 6-4-sustitucion y del ★ 6-4-03; el par
`(valor . siguiente)`, de `aleatorio` (secciones 1.9 y 2.4); las tablas con `assq`,
de la sección 3.9; el `let` como `lambda` aplicada, del ejercicio 6-4-18.
