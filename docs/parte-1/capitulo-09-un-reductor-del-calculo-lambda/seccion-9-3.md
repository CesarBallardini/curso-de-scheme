---
prev:
  text: "9.2 Libres y ligadas"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-2
next:
  text: "9.4 Redex y un paso en cada orden"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-4
---

# 9.3 Sustitución sin captura

Un paso β cambia un redex $(\lambda x.M\;N)$ por $[N/x]M$, el cuerpo con el argumento en lugar del
parámetro. La sección 6.4 resolvió esas sustituciones a mano, con las seis reglas de la cátedra, y
la 6.5 las usó en cada paso de una reducción. Esta etapa escribe la sustitución como una función,
`sustituido`, que la etapa siguiente aplica a cada redex. Sin ella, el reductor no puede dar ningún
paso.

Copiar $N$ en lugar de cada $x$ parece directo, y en la mayoría de los casos lo es. La dificultad es
la **captura**: una variable libre de $N$ que, al quedar adentro de una λ con su mismo nombre, pasa
a estar ligada por ella. La sección empieza por la versión que cae en la trampa, con la prueba que
la delata, y después la corrige como la corrige la cátedra: renombrando antes de entrar. Para
renombrar hace falta inventar un nombre que no esté en uso, y la sección fija cómo se elige, para
que el reductor dé las mismas respuestas que Verificar espera en las tablas de términos del capítulo
6.

::: actividad Antes de empezar
Con lápiz y papel:

1. Resolver $[(f\,y)/x]\;\lambda y.(x\,y)$ con las reglas de la sección 6.4. ¿Qué regla corresponde
   al primer paso?
2. Si se copia $(f\,y)$ adentro de $\lambda y$ sin cambiar nada, ¿qué término queda? ¿Qué variables
   libres tiene? ¿Cuáles tenía $(f\,y)$?
3. Para renombrar el parámetro, ¿sirve $f$? ¿Sirve $x$? ¿Y $y_1$?
4. ¿Hace falta renombrar en $[(f\,y)/x]\;\lambda y.(z\,y)$? ¿Y en $[(f\,a)/x]\;\lambda y.(x\,y)$?

Las preguntas 3 y 4 son las dos decisiones de la etapa: cuándo renombrar y con qué nombre.
:::

## Las seis reglas, una cláusula cada una

Estas son las reglas de la sección 6.4:

$$
\begin{array}{lll}
1. & [N/x]\,x = N \\
2. & [N/x]\,y = y & \text{si } y \neq x \\
3. & [N/x]\,(P\,Q) = ([N/x]P\;\;[N/x]Q) \\
4. & [N/x]\,\lambda x.M = \lambda x.M \\
5. & [N/x]\,\lambda y.M = \lambda y.[N/x]M & \text{si } y \text{ no está libre en } N \text{, o } x \text{ no está libre en } M \\
6. & [N/x]\,\lambda y.M = \lambda z.[N/x][z/y]M & \text{si } y \text{ está libre en } N \text{ y } x \text{ está libre en } M
\end{array}
$$

Las reglas 5 y 6 valen cuando $y$ no es $x$; si lo es, vale la 4. Cada regla mira la forma de $M$,
el término donde se sustituye: las dos primeras, una variable; la
tercera, una aplicación; las otras tres, una abstracción. Ninguna mira la forma de $N$, el término
que entra. $N$ viaja entero hasta las variables, y de él solo importa qué variables libres tiene,
que es lo que preguntan las reglas 5 y 6. Por eso la función tiene la forma de las de la etapa 9.2:
un `cond` con un caso por clase de término, preguntada con la interfaz del ejercicio 6-4-06.

Las tres reglas de la abstracción se distinguen por dos preguntas. La primera compara el parámetro
con $x$: si son iguales, adentro no hay ninguna $x$ libre, y la abstracción queda como está. La
segunda usa `libre-en?` de la etapa 9.2, dos veces: si $y$ está libre en $N$ y $x$ está libre en el
cuerpo, copiar $N$ adentro sería peligroso; si falta alguna de las dos, no hay peligro.

## Reemplazar a ciegas

La primera versión olvida la regla 6: entra en toda λ que no liga $x$, sin mirar su parámetro.

::: ejemplo 9-3-captura Reemplazar a ciegas captura
<small>Ejemplo propio del curso, como la captura del ejemplo 6-4-sustitucion.</small>
:::

- **`reemplazado`.** Tiene las cláusulas de las reglas 1 a 4, y en cualquier otra λ hace lo que dice
  la regla 5: vuelve a armar la abstracción con el mismo parámetro y el cuerpo reemplazado. Las
  partes salen con los selectores, y el resultado se arma con `crea-abstraccion` y
  `crea-aplicacion`, los constructores del ejercicio 6-4-06.
- **Mientras no hay choque, funciona.** En una variable, en una aplicación y en $\lambda x.(x\,z)$
  da lo que dan las reglas. En $\lambda z.(x\,z)$ entra, y no pasa nada malo, porque $z$ no está
  libre en $(f\,y)$.
- **La captura.** En $\lambda y.(x\,y)$ entra igual, y da $\lambda y.((f\,y)\,y)$. La $y$ de
  $(f\,y)$ era una variable de afuera; ahora la liga la λ, y el término dejó de ser la función que
  aplica $x$ a su argumento para ser la que aplica $(f\,\text{argumento})$ al argumento. La
  respuesta de la pregunta 2 de la actividad.
- **Sin $x$ en el cuerpo, no hay captura.** En $\lambda y.(z\,y)$ entra y no cambia nada: no hay
  ninguna $x$ que reemplazar, así que nada de $(f\,y)$ llega adentro. Es la segunda condición de la
  regla 5.

El árbol del término que da `reemplazado`, con las flechas punteadas de cada aparición ligada a su
λ, como en la sección 6.4. La $y$ que entró, con el borde grueso, tiene ahora una flecha:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  label="con captura: λy.((f y) y)"
  labelloc=b
  ly [label="λy"]
  a0 [label="@"]
  a1 [label="@"]
  f [label="f"]
  y1 [label="y", color="#e8590c", penwidth=2.5]
  y2 [label="y"]
  ly -> a0
  a0 -> a1
  a0 -> y2
  a1 -> f
  a1 -> y1
  y1 -> ly [style=dashed, constraint=false, color="#e8590c", penwidth=2.5]
  y2 -> ly [style=dashed, constraint=false]
}
```

Hay una versión todavía más ciega, que tampoco para en $\lambda x$: reemplaza toda $x$ que encuentra,
también las ligadas. Con ella, $[(f\,y)/x]\;\lambda x.(x\,z)$ daría $\lambda x.((f\,y)\,z)$, una
función que no usa su argumento. *Types and Programming Languages*, de Benjamin Pierce, recorre los
dos intentos en el orden inverso al de esta sección, primero el más ciego y después el que captura,
antes de llegar a la definición correcta. La regla 4 corrige el más ciego, y la 6, el que captura.

```scheme sin-ejecutar
; La versión más ciega: no mira ninguna λ.
(define (reemplazado-en-todas n x m)
  (cond ((variable? m) (if (eq? (nombre-de-variable m) x) n m))
        ((abstraccion? m)
         (crea-abstraccion (parametro-de m) (reemplazado-en-todas n x (cuerpo-de m))))
        (else (crea-aplicacion (reemplazado-en-todas n x (operador-de m))
                               (reemplazado-en-todas n x (operando-de m))))))
```

## La prueba que la delata

Una sustitución no cambia qué variables de afuera hay: las libres de $[N/x]M$ son las libres de $M$
sin $x$, y además las de $N$ si $x$ era libre en $M$ (si no lo era, $N$ no entra en ningún lado).
Es una **propiedad**: vale para todo $N$, $x$ y $M$, y no hace falta saber qué término da la
sustitución para comprobarla. El ejemplo la escribe como `libres-esperadas`, con `libres`,
`sin-todos` y `union` de la etapa 9.2.

Con $[(f\,y)/x]\;\lambda y.(x\,y)$, las libres esperadas son $\{f, y\}$; las del término que dio
`reemplazado`, solo $\{f\}$. Falta la $y$, que quedó capturada. Una prueba que compara las dos
listas como conjuntos delata la captura sin conocer la respuesta, y Verificar la corre en la etapa
con las tres colecciones de términos del capítulo. La versión más ciega también la falla, al revés:
en $[(f\,y)/x]\;\lambda x.(x\,z)$ aparecen $f$ y $y$, que no deberían estar.

## Renombrar antes de entrar

La regla 6 cambia el parámetro antes de entrar en el cuerpo: elige un nombre $z$ que no está libre
ni en $N$ ni en el cuerpo, hace el renombre α $[z/y]M$, que no cambia el término (la sección 6.4), y
solo entonces sustituye. Adentro de $\lambda z$ ya no hay ninguna λ con el nombre de una libre de
$N$.

La última parte del ejemplo lo hace a mano con $y_1$. `cuerpo-renombrado` es $[y_1/y](x\,y)$, que da
$(x\,y_1)$, y la sustitución sobre ese cuerpo da $\lambda y_1.((f\,y)\,y_1)$, con las libres
esperadas, $\{f, y\}$. La última forma del ejemplo repite la captura con un parámetro que ya termina
en cifra: $[(f\,y_1)/x]\;\lambda y_1.(x\,y_1)$ da con `reemplazado` $\lambda y_1.((f\,y_1)\,y_1)$, y
el nombre que hace falta es $y_2$, como explica la sección «El nombre nuevo». El árbol muestra la
$y$ que entró sin ninguna flecha, libre como estaba:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  label="sin captura: λy1.((f y) y1)"
  labelloc=b
  ly [label="λy1"]
  a0 [label="@"]
  a1 [label="@"]
  f [label="f"]
  y1 [label="y", color="#e8590c", penwidth=2.5]
  y2 [label="y1"]
  ly -> a0
  a0 -> a1
  a0 -> y2
  a1 -> f
  a1 -> y1
  y2 -> ly [style=dashed, constraint=false]
}
```

En el ejemplo el renombre se hace con `reemplazado`, porque el cuerpo $(x\,y)$ no tiene ninguna λ.
En general, $[z/y]M$ es otra sustitución, y puede encontrarse con su propia captura: en
$[y/x]\;\lambda y.\lambda y_1.(x\,y)$, el renombre de $y$ por $y_1$ entra en $\lambda y_1$, y la $y_1$
que entra quedaría ligada. Por eso, en `sustituido`, el renombre es una llamada a `sustituido`
misma: la regla 6 de adentro renombra la $\lambda y_1$ por $\lambda y_2$, y el resultado es
$\lambda y_1.\lambda y_2.(y\,y_1)$.

Renombrar **solo cuando hace falta** tiene una razón. Renombrar de más no es un error: el término
que queda es α-equivalente al correcto, el mismo salvo el nombre de las ligadas. Pero los nombres
cambian sin necesidad en cada paso de una reducción, y las respuestas dejan de coincidir letra por
letra con las de la cátedra y con las del motor que usa Verificar.

## El nombre nuevo

Falta decidir qué nombre usar. Cualquiera que no esté libre en $N$ ni en el cuerpo evita la
captura, pero el reductor tiene que elegir uno, siempre del mismo modo. El curso usa la regla del
motor de Verificar, el que corrige las tablas `; comparar: beta` del capítulo 6, para que las formas
normales que calcula el reductor de la sección 9.5 sean las que esas tablas esperan:

> El nombre nuevo de $y$ es el primero de $r_1, r_2, r_3, \ldots$ que no está tomado, donde $r$ es
> el nombre de $y$ sin sus cifras finales. En la regla 6, los nombres tomados son las libres de $N$
> y las del cuerpo.

| Nombre | Tomados | Nombre nuevo |
|---|---|---|
| `y` | `(f y x)` | `y1` |
| `y` | `(y y1 x)` | `y2`: `y1` está tomado |
| `y1` | `(y1 f x)` | `y2`: la raíz es `y`, y `y1` está tomado |
| `x2` | `(x2 z)` | `x1`: la raíz es `x` |
| `q7` | `(q1 q2 … q9)` | `q10` |
| `abc12` | `(abc12)` | `abc1` |

Partir de la raíz evita que los nombres crezcan en cada renombre (`y1`, `y11`, `y111`…): el
renombre de `y1` es `y2`, no `y11`. La lista de tomados no necesita la $x$ ni el parámetro: en la
regla 6, $x$ es libre en el cuerpo y $y$ es libre en $N$, así que ya están. Tampoco necesita las
variables ligadas del cuerpo. Si el nombre nuevo coincide con el parámetro de una λ de adentro, el
renombre $[z/y]M$ se encarga, como en $[y/x]\;\lambda y.\lambda y_1.(x\,y)$.

El nombre se arma con las funciones de cadenas y símbolos de la sección 1.3, que el ejemplo muestra:
`symbol->string` da la cadena de un símbolo; `string->list`, `reverse` y `cifra?`, de la etapa
9.1, encuentran las cifras del final; `number->string` y `string-append` pegan el número; y
`string->symbol` vuelve a dar un símbolo. El informe R5RS (sección 6.3.3) advierte que
`string->symbol` puede dar un símbolo que no se escribe igual al leerlo, si la cadena tiene
mayúsculas; los nombres del curso son minúsculas y cifras, así que `(string->symbol "y1")` es el
mismo símbolo que `'y1`, en Hoot y en Racket.

## La etapa

::: ejercicio 9-3-01 La sustitución sin captura
★ **(3)** Escribir, con la interfaz de los términos, los conjuntos de la sección 3.8, `libre-en?` y
`libres` de la etapa 9.2 y `cifra?` de la etapa 9.1, que trae el bloque:

- `nombre-nuevo`, que recibe un nombre `x` y una lista de nombres tomados, y devuelve el primero de
  `r1`, `r2`, `r3`, … que no está tomado, donde `r` es el nombre de `x` sin sus cifras finales;
- `sustituido`, que recibe `n`, `x` y `m` y devuelve $[N/x]M$ con las seis reglas de la cátedra.
  Solo la regla 6 renombra, y el nombre nuevo del parámetro `y` es `(nombre-nuevo y tomados)`, con
  las libres de `n` y las del cuerpo como tomados.

```scheme sin-ejecutar
(nombre-nuevo 'y '(x y))                  ; ⇒ y1
(nombre-nuevo 'y1 '(y1 f))                ; ⇒ y2
(nombre-nuevo 'x2 '(x2))                  ; ⇒ x1
(sustituido '(f a) 'x '(λ z (x z)))       ; ⇒ (λ z ((f a) z))
(sustituido 'y 'x '(λ y (x y)))           ; ⇒ (λ y1 (y y1))
(sustituido 'y 'x '(λ y (λ y1 (x y))))    ; ⇒ (λ y1 (λ y2 (y y1)))
```

Verificar prueba `nombre-nuevo` con nombres con y sin cifras. Prueba `sustituido` con un caso por
regla, con las sustituciones del ejercicio 6-4-03 y con capturas de nombres que terminan en cifras;
compara letra por letra los casos de la regla 6 donde el enunciado fija el nombre nuevo, y salvo
renombre los demás. Con las tres colecciones de términos del capítulo, comprueba la propiedad de las
libres.

<small>Fuentes: ML-10.17, P5-CE9, FRSF-guia1-ej5, FRSF-lambda-sust. El ejercicio 10.17 de MacLennan
completa la sustitución sobre términos abstractos sin capturar; el proyecto 5 del curso 6.001 del
MIT busca un símbolo que no aparezca para no capturar nombres; las seis reglas son las de la
cátedra, y el ejercicio 5 de su Guía 1 las usa a mano.</small>
:::

[Solución del ejercicio 9-3-01](./soluciones-9-3.md#ejercicio-9-3-01)

## Lo que viene

La práctica escribe la lista de las reglas que se aplican en cada sustitución, como piden las
resoluciones de la cátedra; busca, para dos versiones equivocadas o exageradas de la sustitución, un
caso en que cada una se aparta de `sustituido`; y sustituye varias variables a la vez, que no es lo
mismo que sustituirlas de a una.

La sección 9.4 encuentra los redex de un término y da un paso: un redex $(\lambda x.M\;N)$ se
reemplaza por `(sustituido N x M)`, en orden normal o en orden aplicativo. Su bloque trae
`sustituido` hecha.

Ejercicios de esta sección: [Práctica 9.3](./practica-9-3.md).
