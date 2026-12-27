---
prev:
  text: "Capítulo 9 — Un reductor del cálculo lambda"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/
next:
  text: "9.2 Libres y ligadas"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-2
---

# 9.1 Leer la notación de la cátedra

El parcial da un término escrito en el papel, como $\lambda f.\lambda x.(f\,(f\,x))$, y el reductor
lo recibe escrito igual, como la cadena `"λf.λx.(f (f x))"`. Pero un programa no puede buscar redex
ni sustituir en una cadena: trabaja sobre la lista `(λ f (λ x (f (f x))))` de la sección 6.4, que
es un árbol y se recorre como cualquier S-expresión. Esta primera etapa del proyecto hace el viaje
de la cadena a la lista. Es el camino inverso de `texto-del-termino`, del ejemplo 6-4-terminos,
que iba de la lista a la cadena.

Leer tiene una segunda utilidad. Un texto que no es un término, como `"(x y z)"`, no se puede
leer, y el lector lo dice. Así, el mismo programa responde la pregunta del ejercicio 1 de la Guía 1
de la cátedra, «¿es un término válido?», que la tabla del ejercicio 6-4-01 respondía a mano.

::: actividad Antes de empezar
Con lápiz y papel:

1. Separar `"λf.λx.(f (f x))"` en sus piezas: cada λ, cada nombre, cada punto y cada paréntesis.
   ¿Cuántas son? ¿Importan los espacios?
2. En `"λx.(x y)"`, ¿dónde empieza y dónde termina el cuerpo de la λ? ¿Y en `"(λx.x y)"`?
3. `"(λx.(x x))"` no es un término. Leyéndolo de izquierda a derecha, ¿en qué pieza se nota?
4. ¿Qué devuelve `(string->list "x1 y")`? ¿Cuántos nombres hay en esa cadena?

Las preguntas 1 y 4 las responde el ejemplo de esta sección; la 2 y la 3, el lector del ejercicio
9-1-02.
:::

## Dos pasos: de la cadena a las fichas, y de las fichas al término

Un lector se escribe en dos pasos, como lo hacen los compiladores. El primero recorre la cadena,
carácter por carácter, y la parte en **fichas**: las piezas con significado, sin los espacios. El
segundo recorre las fichas y arma el término, siguiendo la gramática. Para `"λx.(x y)"`:

| Paso | Recibe | Devuelve |
|---|---|---|
| 1. `fichas` | `"λx.(x y)"` | `(λ x #\. #\( x y #\))` |
| 2. `termino-de-texto` | esas fichas | `(λ x (x y))` |

Cada paso se ocupa de una sola cosa. Al primero no le importa si los paréntesis están bien puestos:
solo reconoce las piezas, y separa los nombres, que pueden tener varias letras (`x1`, `suma`). Al
segundo no le importan los espacios ni las letras sueltas: recibe piezas enteras.

Las fichas son de dos clases. Las que pasan al término son **símbolos**: cada nombre, como `x` o
`suma`, y la λ, que es el símbolo `λ`, el mismo que encabeza una abstracción en la lista. Las que solo
marcan la estructura, el punto y los paréntesis, no aparecen en el término, y se quedan como los
**caracteres** `#\.`, `#\(` y `#\)`. Que sean caracteres y no símbolos como `punto` o `abre` evita
una confusión: una variable puede llamarse `punto`, y en `"λpunto.punto"` no se sabría cuál es cuál.
Un nombre nunca es un carácter, así que `symbol?` distingue las dos clases.

## Una gramática para cada paso

La gramática de los términos de la sección 6.4 dice qué secuencias de fichas son términos. Escrita
con `=` para «es» y `|` para «o», como en las gramáticas del ejercicio 4-6-08:

```text
termino      =  variable  |  abstraccion  |  aplicacion
abstraccion  =  λ variable . termino
aplicacion   =  ( termino termino )
```

El primer paso tiene su propia gramática, que dice cómo se escriben las fichas con caracteres. Usa
dos marcas más: `{ x }` es cero o más `x` seguidas, y `[ x ]` es una `x` optativa:

```text
texto     =  { [ espacios ] ficha } [ espacios ]
ficha     =  λ  |  .  |  (  |  )  |  variable
variable  =  letra { letra | cifra }
espacios  =  espacio { espacio }
```

Una **variable** es una letra minúscula, de la `a` a la `z`, seguida de letras y cifras: `x`, `x1`,
`suma`. Las mayúsculas quedan afuera, como en todo el curso, porque R5RS no distingue `X` de `x` en
los símbolos (sección 1.2). Los espacios separan fichas y no dicen nada más: `"(x y)"` tiene dos
nombres, `"(xy)"` uno solo, y `"( x  y )"` es lo mismo que `"(x y)"`.

## Cada regla, una función

Una gramática se convierte en un programa con una función por categoría, como hizo el ejercicio
4-6-08 con sus reconocedores. Aquí cada función, además de reconocer, devuelve lo que leyó. Recibe
una lista (de caracteres en el primer paso, de fichas en el segundo), lee **el principio** de la
lista, y devuelve un par: lo que leyó y lo que sobra, `(leido . resto)`. Si no puede leer, devuelve
`#f`.

Lo que sobra es lo que lee la función siguiente. Así se encadenan las partes de una regla: en
`abstraccion = λ variable . termino`, se lee la λ, en lo que sobra se lee una variable, en lo que
sobra de la variable un punto, y en lo que sobra del punto, un término. Cada marca de la gramática se
vuelve una forma de Scheme:

- **Una secuencia** (`λ variable .`) es una cadena de `let`: cada parte lee lo que dejó la anterior,
  y si alguna da `#f`, la regla entera da `#f`.
- **Una alternativa** (`variable | abstraccion | aplicacion`) es un `cond`, y la primera ficha
  decide cuál de las reglas se aplica: una λ empieza una abstracción, un paréntesis una aplicación,
  un nombre es una variable.
- **Una repetición** (`{ letra | cifra }`) es una recursión que nunca falla: lee mientras puede, y
  cuando no puede, lo leído es la lista vacía.

Los reconocedores de MacLennan, en la práctica de la sección 5.9, devolvían la lista de todos los
restos posibles, por si había que volver atrás. Esta gramática no lo necesita: la primera ficha
decide siempre, así que hay a lo sumo un resto, y la respuesta es ese par o `#f`.

::: ejemplo 9-1-gramatica La gramática de los términos, hecha funciones
<small>Fuentes: BB-ej-2.13. De Barendregt y Barendsen, que piden escribir la gramática que genera
los términos tal como se escriben; aquí, la de la cátedra, convertida en funciones.</small>
:::

- **Las categorías de los caracteres.** `letra?` y `cifra?` comparan con `char<=?`: un carácter
  está entre `#\a` y `#\z`, o entre `#\0` y `#\9`. No se usa `char-alphabetic?`, de la sección 1.6,
  porque para ella también son letras las mayúsculas, las letras con tilde y la λ:
  `(char-alphabetic? #\λ)` es `#t`, ya que λ es una letra del alfabeto griego. Con
  `char-alphabetic?`, el texto `"λx.x"` empezaría con un nombre de dos letras, `λx`.
- **La repetición.** `letras-y-cifras` es `{ letra | cifra }`. Si el primer carácter es una letra o
  una cifra, lo agrega a lo que lean las llamadas siguientes; si no, no lee nada y devuelve
  `(() . resto)`, que el intérprete escribe `(() #\. #\x)`. Un ejemplo de la traza:
  `(letras-y-cifras '(#\1 #\y #\. #\x))` agrega `#\1` a lo que lee
  `(letras-y-cifras '(#\y #\. #\x))`, que agrega `#\y` a lo que lee
  `(letras-y-cifras '(#\. #\x))`, que es `(() #\. #\x)`. Al volver, lo leído es `(#\1 #\y)`, y el
  resto, `(#\. #\x)`.
- **La secuencia `letra { letra | cifra }`.** `nombre-y-resto` exige una letra al principio; después
  lee con `letras-y-cifras`, junta los caracteres con `list->string` y los vuelve un símbolo con
  `string->symbol`, de la sección 1.3. `"x1 y"` da el símbolo `x1` y deja `(#\space #\y)`. `"1x"`
  da `#f`: un nombre no empieza con una cifra.
- **Una secuencia que puede fallar en cada parte.** `ligadura-y-resto` lee las tres primeras partes
  de una abstracción: la λ, un nombre y un punto. Si el primer carácter no es λ, o lo que sigue no
  es un nombre, o después del nombre no viene un punto, la respuesta es `#f`. El `let` guarda lo que
  leyó `nombre-y-resto`, y el `and` mira, en orden, que haya leído algo, que quede un carácter y que
  ese carácter sea el punto. Si las tres condiciones se cumplen, devuelve el nombre y lo que sigue
  al punto.
- **La lectura de `λx.(x y)`.** Las últimas formas recorren el texto con esas funciones. La tabla
  muestra qué se lee en cada lugar y qué ficha da, que es lo que hace el ejercicio 9-1-01 con el
  texto entero:

  | Lo que queda del texto | Se lee | Ficha |
  |---|---|---|
  | `λx.(x y)` | la λ | `λ` |
  | `x.(x y)` | un nombre | `x` |
  | `.(x y)` | un punto | `#\.` |
  | `(x y)` | un paréntesis | `#\(` |
  | `x y)` | un nombre | `x` |
  | ` y)` | un espacio | ninguna |
  | `y)` | un nombre | `y` |
  | `)` | un paréntesis | `#\)` |

Para probar una variante: aplicar `nombre-y-resto` a `(string->list "abc12+d")` y ver dónde se
detiene; cambiar `ligadura-y-resto` para que acepte espacios entre la λ y el nombre; y escribir
`punto-y-resto`, que lee solo un punto, para usarla dentro de `ligadura-y-resto`.

El árbol que arma el lector para $\lambda f.\lambda x.(f\,(f\,x))$, con las trece fichas debajo.
Cada nodo está unido, con una línea punteada, a la ficha donde empieza su término: una abstracción
empieza en su λ, y una aplicación en su paréntesis.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.5, fontsize=12]
  ordering=out
  lf [label="λf"]
  lx [label="λx"]
  a1 [label="@"]
  f1 [label="f"]
  a2 [label="@"]
  f2 [label="f"]
  x1 [label="x"]
  lf -> lx
  lx -> a1
  a1 -> f1
  a1 -> a2
  a2 -> f2
  a2 -> x1
  node [shape=box, width=0.3, height=0.3, fontsize=11]
  t1 [label="λ"]
  t2 [label="f"]
  t3 [label="."]
  t4 [label="λ"]
  t5 [label="x"]
  t6 [label="."]
  t7 [label="("]
  t8 [label="f"]
  t9 [label="("]
  t10 [label="f"]
  t11 [label="x"]
  t12 [label=")"]
  t13 [label=")"]
  { rank=same; t1; t2; t3; t4; t5; t6; t7; t8; t9; t10; t11; t12; t13 }
  edge [style=invis]
  t1 -> t2 -> t3 -> t4 -> t5 -> t6 -> t7 -> t8 -> t9 -> t10 -> t11 -> t12 -> t13
  edge [style=dotted, arrowhead=none]
  lf -> t1
  lx -> t4
  a1 -> t7
  f1 -> t8
  a2 -> t9
  f2 -> t10
  x1 -> t11
}
```

## Del texto a las fichas

`fichas` recibe la cadena y devuelve la lista de fichas, o `#f` si la cadena tiene un carácter que
no puede estar en un término, como `+` o `\`. Es una recursión sobre la lista de caracteres, con un
caso por clase de carácter, y el primero de la lista decide:

- la lista vacía da la lista vacía de fichas;
- un espacio no da ninguna ficha: se sigue con el resto;
- la λ da el símbolo `λ`, y el punto y los paréntesis se copian como caracteres;
- una letra empieza un nombre, que se lee entero con `nombre-y-resto`;
- cualquier otro carácter da `#f`.

Un `#f` puede aparecer en cualquier lugar del texto, y tiene que llegar hasta la respuesta: si las
fichas del resto son `#f`, agregarles una ficha adelante no tiene sentido. Antes de hacer `cons`, se
pregunta si lo del resto es una lista. Cuidado con la pregunta: en Scheme, la lista vacía cuenta como
verdadera en un `if`, porque solo `#f` es falso. Así, `(if resto … …)` distingue entre «el resto no
tiene fichas», que es `()`, y «el resto tiene un error», que es `#f`.

La barra `\` no es una λ para este lector. En el sitio, la tecla `\` escribe una λ en las celdas de
las tablas de términos y en los bloques de código que tienen una λ, porque la λ no está en la
mayoría de los teclados; pero eso lo hace el editor, no Scheme, y dentro de una cadena la tecla deja
la barra. En una cadena de Scheme, la barra se escribe doble, `"\\x.x"`, porque una barra sola
anuncia un carácter especial, como en `"\""`. Esa cadena empieza con una barra, que no es una ficha,
y `fichas` responde `#f`.

::: ejercicio 9-1-01 Fichas
★ **(2)** Escribir `fichas`, que recibe una cadena y devuelve la lista de sus fichas, o `#f` si
tiene un carácter que no está admitido:

- el carácter λ da el símbolo `λ`;
- el punto y los paréntesis dan los caracteres `#\.`, `#\(` y `#\)`, tal cual;
- una letra de la `a` a la `z`, seguida de letras y cifras, da un nombre, como símbolo;
- los espacios separan los nombres y no dan ninguna ficha;
- cualquier otro carácter (una mayúscula, una cifra al principio de un nombre, `+`, `\`) hace que la
  respuesta sea `#f`.

`fichas` no mira la gramática: `(fichas ")(.x")` es `(#\) #\( #\. x)`. El bloque trae `letra?`,
`cifra?`, `letras-y-cifras` y `nombre-y-resto`, del ejemplo.

```scheme sin-ejecutar
(fichas "λx.(x y)")          ; ⇒ (λ x #\. #\( x y #\))
(fichas " ( suma1  x ) ")    ; ⇒ (#\( suma1 x #\))
(fichas "λx.(x+y)")          ; ⇒ #f
```
:::

[Solución del ejercicio 9-1-01](./soluciones-9-1.md#ejercicio-9-1-01)

## De las fichas al término

El segundo paso tiene una función por regla de la gramática de los términos, y las tres se llaman
entre sí, porque la gramática es recursiva: el cuerpo de una abstracción es un término, y las dos
partes de una aplicación también.

- **`termino-y-resto`** mira la primera ficha y elige la regla: un nombre es una variable, y lo que
  sobra es el resto de las fichas; una λ empieza una abstracción, y un `#\(` una aplicación. Si no
  hay fichas, o la primera es un punto o un paréntesis que cierra, no empieza ningún término, y la
  respuesta es `#f`.
- **`abstraccion-y-resto`** pide, después de la λ, un nombre y un punto, y lee el cuerpo con
  `termino-y-resto`. El cuerpo llega **hasta donde termina el término que empieza después del
  punto**, ni más ni menos. En `"λx.λy.(x y)"`, ese término es otra abstracción, y el resultado es
  una abstracción dentro de otra. En `"(λx.x y)"`, el término que empieza después del punto es la
  `x` sola: el cuerpo es `x`, y la `y` es el operando de la aplicación.
- **`aplicacion-y-resto`** lee, después del paréntesis, el operador; en lo que sobra, el operando; y
  en lo que sobra del operando pide el paréntesis que cierra.

Cada una arma su parte con los constructores de la interfaz de los términos del ejercicio 6-4-06,
`crea-variable`, `crea-abstraccion` y `crea-aplicacion`, y nunca con `list`: el lector respeta la
barrera, como las consultas del capítulo 8.

`termino-de-texto` junta los dos pasos: saca las fichas, lee un término y exige que **no sobre
ninguna ficha**. Sin esa exigencia, `"x y"` se leería como la variable `x`, con la `y` de sobra. La
pregunta 3 de la actividad se responde siguiendo las funciones: en `"(λx.(x x))"`, la aplicación lee
como operador la abstracción $\lambda x.(x\,x)$, y donde tendría que empezar el operando encuentra
un paréntesis que cierra. No hay operando, y el texto no es un término.

El lector es el **inverso** de `texto-del-termino`: si se escribe un término y se lee lo escrito,
vuelve el mismo término.

```scheme sin-ejecutar
(termino-de-texto (texto-del-termino '(λ f (λ x (f (f x))))))   ; ⇒ (λ f (λ x (f (f x))))
```

Las pruebas de Verificar usan esa propiedad con las tres colecciones de términos del capítulo: para
cada término, escribirlo y leerlo da el término. Una prueba así no necesita conocer la respuesta de
antemano, y por eso sirve con los términos que no se ven.

::: ejercicio 9-1-02 El lector
★ **(2)** Escribir el lector de la notación de la cátedra:

- `termino-y-resto`, `abstraccion-y-resto` y `aplicacion-y-resto`, una función por regla, que
  reciben una lista de fichas y devuelven `(termino . fichas-que-sobran)`, o `#f` si no pueden leer
  un término al principio;
- `termino-de-texto`, el término de una cadena, como lista, o `#f` si la cadena no es un término
  (porque tiene un carácter no admitido, porque no sigue la gramática o porque le sobran fichas);
- `texto-valido?`, que responde `#t` si la cadena es un término y `#f` si no.

El bloque trae `fichas`, de la etapa anterior, los constructores de los términos y
`texto-del-termino`, para probar la ida y la vuelta.

```scheme sin-ejecutar
(termino-de-texto "λx.(x y)")       ; ⇒ (λ x (x y))
(termino-de-texto "(λx.x λy.y)")    ; ⇒ ((λ x x) (λ y y))
(termino-de-texto "(x y z)")        ; ⇒ #f
(texto-valido? "λx.x x")            ; ⇒ #f
```

<small>Fuentes: FRSF-guia1-ej1. El ejercicio 1 de la Guía 1 de la cátedra pregunta si cada texto es
un término; aquí lo responde un programa.</small>
:::

[Solución del ejercicio 9-1-02](./soluciones-9-1.md#ejercicio-9-1-02)

## Lo que viene

La práctica lee dos abreviaturas que la cátedra no usa pero se ven en los libros, $\lambda x\,y.M$ y
$(M\,N\,P)$; escribe un lector que, en lugar de `#f`, dice en qué ficha está el error y qué
esperaba; y escribe y lee los términos con la convención de pocos paréntesis de la mayoría de los
libros.

La sección 9.2 recorre los términos que este lector arma: las variables libres y ligadas de un
término, que la sección 6.4 calculó a mano, por casos, una función por clase de término.

Ejercicios de esta sección: [Práctica 9.1](./practica-9-1.md).
