# Práctica de la sección 4.5

Ejercicios de la sección «[4.5 Listas anidadas como árboles](./seccion-4-5.md)» del
[capítulo 4](./index.md). Los dos marcados con ★, «Invertir en todos los niveles» y «¿Son iguales dos
S-expresiones?», están en el texto de la sección. Los de esta página están ordenados por dificultad,
y son más de los que caben en la semana: el recorrido sugerido es **4-5-04**, **4-5-08** y
**4-5-13**, unos treinta y cinco minutos en total. El resto es práctica optativa, con solución y
pruebas. Las soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-4-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, una lista anidada se recorre con las tres preguntas de la
sección: la lista vacía, un primero que es un átomo y un primero que es una lista. Un átomo es lo que
reconoce `atomo?`, de la sección 1.6: todo lo que no es un par, la lista vacía incluida. Los
ejercicios dan `atomo?` ya escrito. No hay barrera: `car`, `cdr` y `null?` son las operaciones de
una lista anidada.

## Dificultad (1)

::: predecir 4-5-03 Dibujar y escribir listas anidadas
**(1)** Primero, predecir el valor de cada fila. Las listas `frutas` y `numeros` y la función
`arbol-de-vacios`, una recursión doble que arma pares cuyas dos mitades se arman de la misma manera,
ya están definidas.

Después, escribir como dato citado la lista de este dibujo por niveles, en el que cada punto es una
lista y cada círculo, un átomo:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  l0 [shape=point, width=0.12, label=""]
  l1 [shape=point, width=0.12, label=""]
  l2 [shape=point, width=0.12, label=""]
  l3 [shape=point, width=0.12, label=""]
  l4 [shape=point, width=0.12, label=""]
  na [label="a"]
  nb [label="b"]
  nc [label="c"]
  nd [label="d"]
  ne [label="e"]
  nf [label="f"]
  ng [label="g"]
  l0 -> na
  l0 -> l1
  l0 -> l2
  l0 -> ng
  l1 -> l3
  l1 -> nd
  l3 -> nb
  l3 -> nc
  l2 -> ne
  l2 -> l4
  l4 -> nf
}
```

Por último, el camino inverso: dibujar en papel cada lista de las dos últimas filas y escribir su
**lista de niveles**, que tiene, para cada nivel del dibujo, empezando por el 1, la lista de las
hojas de ese nivel, de izquierda a derecha. Un nivel sin hojas aporta una lista vacía. Por ejemplo,
la lista de niveles de `(a (b c))` es `((a) (b c))`.

<small>Fuentes: 61A-H5.1, UA-P07-E1, CS3-sp01-f-P6a, CS3-sp01-f-P6b.</small>
:::

[Solución del ejercicio 4-5-03](./soluciones-4-5.md#ejercicio-4-5-03)

::: predecir 4-5-04 Contar y quitar a cualquier profundidad
**(1)** La función `misterio`, ya escrita, recibe un átomo `x` y una lista de S-expresiones `l`, y
tiene un nombre que no dice nada. En la parte A, predecir el valor de cada fila; en la parte B,
decidir, para cada nombre propuesto, si es bueno o qué tiene de malo.

<small>Fuentes: TLS-occur-star, UCO13-P4-E10, TLS-rember-star, UCO13-P4-E11,
SS-ej-apariciones-profundas.</small>
:::

::: ejercicio 4-5-04 Contar y quitar a cualquier profundidad
Parte C. Escribir `sin-todos-profunda`, que recibe un átomo `x` y una lista de S-expresiones `l`, y
devuelve `l` sin ninguna aparición de `x`, a cualquier profundidad. El resultado conserva la forma:
una sublista queda en su lugar aunque se vacíe. Compara con `equal?`, como `sin-todos` de la
sección 3.5, que quitaba en un solo nivel. Por ejemplo,
`(sin-todos-profunda 'mate '((mate cocido) (te (mate)) mate))` es `((cocido) (te ()))`.
:::

[Solución del ejercicio 4-5-04](./soluciones-4-5.md#ejercicio-4-5-04)

::: ejercicio 4-5-05 Insertar a cualquier profundidad
**(1)** Escribir dos funciones que reciben `nuevo`, `viejo` y una lista de S-expresiones `l`, comparan
con `equal?` y conservan la forma de `l`:

- **A.** `insertado-a-la-derecha-profundo`: `l` con `nuevo` agregado justo después de cada aparición
  de `viejo`, a cualquier profundidad. Por ejemplo,
  `(insertado-a-la-derecha-profundo 'azul 'mar '((el mar) dice (mar)))` es
  `((el mar azul) dice (mar azul))`.
- **B.** `insertado-a-la-izquierda-profundo`: lo mismo, con `nuevo` justo antes de cada aparición. Por
  ejemplo, `(insertado-a-la-izquierda-profundo 'un 'rio '(rio (y (rio))))` es
  `(un rio (y (un rio)))`.

Las versiones planas son `insertado-a-la-derecha-de-todos` e `insertado-a-la-izquierda-de-todos`, del
ejercicio 3-5-06.

<small>Fuentes: TLS-insertR-star, TLS-insertL-star.</small>
:::

[Solución del ejercicio 4-5-05](./soluciones-4-5.md#ejercicio-4-5-05)

::: ejercicio 4-5-06 ¿Está a cualquier profundidad?
**(1)**

- **A.** Escribir `pertenece-profundo?`, que dice si el átomo `x` aparece en la lista de S-expresiones
  `l`, a cualquier profundidad. Compara con `equal?`, como `pertenece?` de la sección 3.2, y se
  escribe con `or`, sin `if`. Por ejemplo, `(pertenece-profundo? 'mate '((te) (cafe (mate))))` es
  `#t`.
- **B.** La tabla de abajo.
- **C.** Escribir `tiene-marca?`, que dice si una lista de S-expresiones tiene, a cualquier
  profundidad, el símbolo `?`, que marca un hueco por completar. Por ejemplo,
  `(tiene-marca? '((a ((?)) ((c) b c))))` es `#t`.
- **D.** Una **palabra** es una lista no vacía de símbolos de una letra, como `(s o l)`. Una
  **estructura de palabras** es una lista cuyos elementos son palabras o estructuras de palabras,
  como `((s o l) ((m a r)) (r i o))`. Escribir `palabra-en?`, que dice si una palabra es una de las
  palabras de una estructura. Una palabra también es una lista, pero no se abre: se compara entera,
  con `equal?`, y por eso `(a r)` no está en la estructura del ejemplo, aunque sus letras estén
  adentro de `(m a r)`. El ejercicio da escrita `palabra?`, que distingue los dos casos: una palabra
  empieza con un átomo, y una estructura, con una lista.

<small>Fuentes: TLS-member-star, CS3-sp92-f-P5d, C311-F15-a1-11.</small>
:::

::: predecir 4-5-06 ¿Qué aparición encuentra?
Parte B. Decidir qué aparición de `mate` hace responder `#t` a `pertenece-profundo?` en cada lista.
:::

[Solución del ejercicio 4-5-06](./soluciones-4-5.md#ejercicio-4-5-06)

::: ejercicio 4-5-07 Armar y desarmar anidamientos
**(1)**

- **A.** El ejercicio 3-6-16 escribió `envuelto`, que pone un dato dentro de `n` pares de paréntesis:
  `(envuelto 'k 3)` es `(((k)))`. El código la da escrita. Escribir las dos funciones que la
  deshacen, para un dato armado por `envuelto` con un átomo adentro: `desenvuelto`, el átomo, y
  `cantidad-de-envolturas`, cuántos pares de paréntesis lo rodean. Por ejemplo,
  `(desenvuelto '(((k))))` es `k`, y `(cantidad-de-envolturas '(((k))))` es 3.
- **B.** Escribir `sin-sublistas`, la lista de los elementos de `l` que son átomos, en el mismo orden,
  sin las sublistas. Por ejemplo, `(sin-sublistas '((a b) c (d) e))` es `(c e)`. Para `atomo?`, la
  lista vacía es un átomo, y queda.
- **C.** Escribir `corrido-a-la-derecha`, que recibe una lista de dos elementos cuyo primer elemento
  es otra lista de dos, y pasa el segundo elemento de la de adentro al lado del segundo de afuera:
  `(corrido-a-la-derecha '((a b) c))` es `(a (b c))`. Escribir también `corrido-a-la-izquierda`, que
  hace lo inverso: `(corrido-a-la-izquierda '(a (b c)))` es `((a b) c)`.

<small>Fuentes: UNAM-P2-E6, UCO13-P4-E12, TLS-shift.</small>
:::

[Solución del ejercicio 4-5-07](./soluciones-4-5.md#ejercicio-4-5-07)

::: ejercicio 4-5-08 Reducir una lista anidada
**(1)** Cada función recibe una lista anidada sin listas vacías adentro y la reduce a un solo valor,
recorriendo el `car` y el `cdr`.

- **A.** Escribir `cadena-concatenada`, la cadena que forman las letras de todos los símbolos de `l`,
  de izquierda a derecha, y `simbolo-concatenado`, el símbolo de esa cadena, para una `l` con al menos
  un símbolo. Por ejemplo, `(cadena-concatenada '(ma (te (ri)) al))` es `"material"`, y
  `(simbolo-concatenado '(ma (te (ri)) al))` es `material`. `symbol->string`, `string-append` y
  `string->symbol` están en la sección 1.5.
- **B.** Escribir `todos-positivos-profundo?`, que dice si todos los números de `l` son positivos.
  Por ejemplo, `(todos-positivos-profundo? '(1 (2 (3 (-3))) 4))` es `#f`.
- **C.** Escribir `maximo-profundo`, el mayor número de una `l` no vacía. Por ejemplo,
  `(maximo-profundo '(3 (8 (1)) (5 (12 4)) 7))` es 12.
- **D.** Escribir `suma-profunda`, la suma de los números de `l`. Por ejemplo,
  `(suma-profunda '((1 2) (3) (4 5)))` es 15.
- **E.** La tabla de abajo.

Las versiones planas, `todos-positivos?`, `maximo` y `suma`, están en el capítulo 3.

<small>Fuentes: UA-P07-E2, UA06-C6-E1a, CS2500-S23-Lab5-5, PRE-4.3.3.</small>
:::

::: predecir 4-5-08 El valor de la vacía y la combinación
Parte E. Para cada reducción, decidir qué da con la lista vacía y con qué se combinan los valores del
`car` y del `cdr`.
:::

[Solución del ejercicio 4-5-08](./soluciones-4-5.md#ejercicio-4-5-08)

::: ejercicio 4-5-09 Mariposas
**(1)** Una **mariposa** es el símbolo `cuerpo`, o una lista de tres elementos: el símbolo `ala`, una
mariposa y el símbolo `ala` otra vez. Así, `cuerpo` es una mariposa sin alas, `(ala cuerpo ala)`
tiene un par de alas, y `(ala (ala cuerpo ala) ala)`, dos. `(ala ala cuerpo ala ala)` no es una
mariposa: su segundo elemento, `ala`, no es una mariposa.

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  l0 [shape=point, width=0.12, label=""]
  l1 [shape=point, width=0.12, label=""]
  a1 [shape=ellipse, fixedsize=false, label="ala"]
  a2 [shape=ellipse, fixedsize=false, label="ala"]
  a3 [shape=ellipse, fixedsize=false, label="ala"]
  a4 [shape=ellipse, fixedsize=false, label="ala"]
  c [shape=ellipse, fixedsize=false, label="cuerpo"]
  l0 -> a1
  l0 -> l1
  l0 -> a4
  l1 -> a2
  l1 -> c
  l1 -> a3
}
```

- **A.** Escribir `pares-de-alas`, cuántos pares de alas rodean el cuerpo de una mariposa. Por
  ejemplo, `(pares-de-alas '(ala (ala cuerpo ala) ala))` es 2.
- **B.** Escribir `mariposa-con-alas`, la mariposa de `n` pares de alas. Por ejemplo,
  `(mariposa-con-alas 1)` es `(ala cuerpo ala)`.
- **C.** Escribir `mariposa?`, que recibe un dato cualquiera y dice si es una mariposa. Por ejemplo,
  `(mariposa? '(ala cuerpo))` es `#f`.

<small>Fuentes: CS2500-F16-Ex2-3.</small>
:::

[Solución del ejercicio 4-5-09](./soluciones-4-5.md#ejercicio-4-5-09)

::: ejercicio 4-5-10 Copiar un árbol de pares
**(1)** Un **árbol de pares** es un átomo o un par cuyo `car` y cuyo `cdr` son árboles de pares.
Toda lista es un árbol de pares, y también lo son los pares con punto, como `(a . b)` o
`((a . b) . c)`, que no son listas. Escribir `copia`, que recibe un árbol de pares y devuelve otro
igual, armado con pares nuevos; un átomo queda como está. Por ejemplo, `(copia '((a . b) c))` es
`((a . b) c)`, y `(copia 'sol)` es `sol`. Verificar comprueba, además, que la copia de un par no es
el mismo par: `(eq? x (copia x))` tiene que dar `#f`.

<small>Fuentes: TSPL-2.8-ej6.</small>
:::

::: predecir 4-5-10 Los argumentos de cons, al revés
`misterio` es `copia` con los dos argumentos de `cons` intercambiados. Predecir el valor de cada
expresión.

<small>Fuentes: TSPL-2.8.1.</small>
:::

[Solución del ejercicio 4-5-10](./soluciones-4-5.md#ejercicio-4-5-10)

::: predecir 4-5-11 XML como S-expresiones
**(1)** Un documento **XML** es un árbol de **elementos**. Cada elemento tiene un nombre, puede tener
**atributos** (pares de nombre y valor) y encierra un **contenido**: otros elementos y texto. En
`<a href="/inicio">volver</a>`, el elemento se llama `a`, tiene el atributo `href` con el valor
`"/inicio"` y su contenido es el texto `volver`. Un elemento sin contenido se puede abreviar:
`<br />` es lo mismo que `<br></br>`.

Escrito como S-expresión, un elemento es una lista que empieza con su nombre, un símbolo. Si tiene
atributos, después del nombre va la lista de atributos; cada atributo es la lista de su nombre, un
símbolo, y su valor, una cadena.
Después va el contenido, elemento por elemento, y el texto como cadenas:

| XML | S-expresión |
|---|---|
| `<br />` | `(br)` |
| `<p>Hola</p>` | `(p "Hola")` |
| `<img src="gato.png" />` | `(img ((src "gato.png")))` |
| `<a href="/inicio">volver</a>` | `(a ((href "/inicio")) "volver")` |

Con esa representación: escribir dos fragmentos de XML como S-expresiones; decidir en qué versión
de la definición cabe cada S-expresión; y escribir como XML, en una cadena, lo que representan
cuatro S-expresiones.

<small>Fuentes: HtDP2e-ej-364, HtDP2e-ej-365, HtDP2e-ej-371.</small>
:::

::: ejercicio 4-5-11 Selectores de un elemento
Con la representación de arriba, que el código repite como definición de datos, y con `atributos?` y
`valor-del-atributo` ya escritas:

- **A.** Escribir `elemento-nombre`, `elemento-atributos` y `elemento-contenido`. Un elemento sin
  atributos tiene la lista de atributos vacía: `(elemento-atributos '(p "Hola"))` es `()`, y
  `(elemento-contenido '(a ((href "/inicio")) "volver"))` es `("volver")`.
- **B.** Una **palabra** es el elemento `(palabra ((texto cadena)))`, sin contenido y con un solo
  atributo, `texto`. Escribir `palabra?`, que recibe un dato cualquiera y dice si es una palabra;
  `palabra-texto`, el texto de una palabra; y `palabras-de-ejemplo`, una lista de tres palabras con
  textos distintos.

<small>Fuentes: HtDP2e-ej-366, HtDP2e-ej-370, HtDP2e-ej-371.</small>
:::

[Solución del ejercicio 4-5-11](./soluciones-4-5.md#ejercicio-4-5-11)

## Dificultad (2)

::: ejercicio 4-5-12 Sustituir varios a la vez
**(2)** `sustituida`, del ejemplo 4-5-sustituir, cambia un átomo por otro. Escribir
`sustituida-varios`, que recibe dos listas del mismo largo, `nuevos` y `viejos`, y devuelve `l` con
cada átomo de `viejos` cambiado por el que está en el mismo lugar de `nuevos`, a cualquier
profundidad y con la misma forma. Los cambios se hacen todos a la vez: cada átomo de `l` se mira una
sola vez, así que un intercambio funciona, y `(sustituida-varios '(b a) '(a b) '(a (b)))` es
`(b (a))`. Si un átomo aparece dos veces en `viejos`, vale la primera. Los átomos se comparan con
`equal?`, como en `sustituida`, y un nuevo puede ser una lista: así un símbolo se reemplaza por una
expresión entera.

El código sugiere una ayuda, `reemplazo-de`, que da lo que va en el lugar de un átomo.

<small>Fuentes: 61A-H4.6, PY-sp15-hw8.sub-all, PY-fa22-disc12.replace-helper.</small>
:::

::: predecir 4-5-12 Sustituir varios a la vez
Dos funciones que se parecen a `sustituida-varios`. `en-cadena` hace los cambios de a uno, con
`sustituida`, y `cambiada` cambia un solo átomo recorriendo los pares, pero tiene un error. Predecir
lo que devuelve cada llamada, y después elegir qué cambio corrige `cambiada`.
:::

[Solución del ejercicio 4-5-12](./soluciones-4-5.md#ejercicio-4-5-12)

::: ejercicio 4-5-13 Solo los números, solo los pares
**(2)** Cuatro funciones que se quedan con algunos átomos de una lista anidada. En B y C la lista
tiene solo números, y en D, solo símbolos.

- **A.** Completar los huecos de `numeros-profundos`, que devuelve los números de una S-expresión, a
  cualquier profundidad, en una lista plana y en el orden en que aparecen. El esqueleto hace cuatro
  preguntas sobre la S-expresión entera, no sobre su primer elemento. Por ejemplo,
  `(numeros-profundos '(sala (12 sillas (y 3 (mesas))) 40 metros))` es `(12 3 40)`.
- **B.** Escribir `sin-impares`, que devuelve la lista sin sus números impares, a cualquier
  profundidad, con la misma forma: `(sin-impares '((7 2 4) 5 12 ((3 3) 1 8) 6))` es
  `((2 4) 12 (() 8) 6)`.
- **C.** Escribir `hojas-mayores-que`, que recibe un número `n` y una lista, y devuelve en una lista
  plana los números mayores que `n`, a cualquier profundidad:
  `(hojas-mayores-que 10 '(-4 (25 (10 11) (30 (18 (7))))))` es `(25 11 30 18)`.
- **D.** Escribir `palabras-con-inicial`, que recibe una letra y una lista, y devuelve en una lista
  plana los símbolos que empiezan con esa letra, a cualquier profundidad. El bloque trae `inicial`,
  la primera letra de un símbolo, y dos caracteres se comparan con `char=?`. Por ejemplo,
  `(palabras-con-inicial #\m '((mate (con medialunas)) (en) (la mesa ((muy) larga))))` es
  `(mate medialunas mesa muy)`.

<small>Fuentes: CS3-fa96-mt2-P3, TLS-evens-only-star, UA-P07-E3.</small>
:::

[Solución del ejercicio 4-5-13](./soluciones-4-5.md#ejercicio-4-5-13)

::: ejercicio 4-5-14 La hoja más profunda
**(2)** Escribir `hoja-de-mayor-nivel`, que recibe una lista anidada y devuelve su hoja más profunda
junto con su nivel, como el par `(hoja . nivel)`. Los átomos del primer nivel están en el nivel 1, y
cada par de paréntesis suma uno, como en `profundidad`. Si hay varias hojas en el nivel mayor, se
devuelve la de más a la izquierda, y si la lista no tiene ninguna hoja, `#f`. Por ejemplo,
`(hoja-de-mayor-nivel '(sol (luna)))` es `(luna . 2)`, `(hoja-de-mayor-nivel '(a (b) (c)))` es
`(b . 2)`, y `(hoja-de-mayor-nivel '())` es `#f`. Se pueden escribir funciones auxiliares.

<small>Fuentes: UA-P07-E4.</small>
:::

[Solución del ejercicio 4-5-14](./soluciones-4-5.md#ejercicio-4-5-14)

::: predecir 4-5-15 El átomo más a la izquierda
**(2)** `primer-atomo` devuelve el átomo de más a la izquierda de una lista no vacía, el primero que
aparece escrito, sin contar los paréntesis. Hace solo dos preguntas: si el primer elemento es un
átomo, es la respuesta; si no, busca adentro de él. *The Little Schemer* la presenta así, con un
átomo que no incluye la lista vacía; el bloque usa el `atomo?` del curso, para el que `'()` es un
átomo.

- **A.** Predecir el valor de cada expresión, o `error`.
- **B.** Decidir si cada afirmación sobre `primer-atomo` es verdadera o falsa.

<small>Fuentes: TLS-leftmost.</small>
:::

::: ejercicio 4-5-15 La primera hoja de cualquier S-expresión
**C.** John McCarthy, en el artículo de 1960 que presentó Lisp, escribió esta función, con el nombre
`ff`, para cualquier S-expresión, no solo para listas: la primera hoja
de un átomo es el átomo mismo, y la de un par es la primera hoja de su `car`. Escribir `primera-hoja`
así, con dos preguntas sobre la S-expresión entera. Por ejemplo, `(primera-hoja '((mate) cocido))` es
`mate`, `(primera-hoja 'sol)` es `sol`, y `(primera-hoja '())` es `()`.

<small>Fuentes: RFSE-ej-ff.</small>
:::

[Solución del ejercicio 4-5-15](./soluciones-4-5.md#ejercicio-4-5-15)

::: predecir 4-5-16 El error de un aplanar
**(2)** Esta versión de `aplanada` tiene un error. Pregunta solo si la lista está vacía, y si no,
aplana el `car` y el `cdr` y los pega con `append`.

- **A.** Escribir una llamada a esta `aplanada`, con una lista que no sea vacía, que no dé error.
- **B.** Predecir el valor de cada expresión, o `error`. Para cada error, buscar cuál es la primera
  llamada que lo produce.
- **C.** Decidir cuáles de las afirmaciones son causas del error. Puede haber más de una.

<small>Fuentes: CS3-fa92-f-P4a, CS3-fa92-f-P4b, CS3-fa92-f-P4c.</small>
:::

::: ejercicio 4-5-16 Corregir el aplanar
**D.** Corregir la `aplanada` con error con el menor cambio posible: agregar, quitar o cambiar lo
justo, sin reescribirla. Por ejemplo, `(aplanada '(1 (2 (3 4)) 5))` tiene que ser `(1 2 3 4 5)`.

<small>Fuentes: CS3-fa92-f-P4d.</small>
:::

[Solución del ejercicio 4-5-16](./soluciones-4-5.md#ejercicio-4-5-16)

::: ejercicio 4-5-17 Cuadrados en profundidad, con errores
**(2)** El bloque trae `cuadrados-planos`, que eleva al cuadrado cada número del primer nivel de una
lista y deja igual todo lo demás, sublistas incluidas: `(cuadrados-planos '(2 (3) x 4))` es
`(4 (3) x 16)`. También trae `cuadrados-con-errores`, una versión propuesta para elevar los números de
todos los niveles, que tiene errores.

- **A.** Escribir `cuadrados-profundos`, que eleva al cuadrado cada número de una lista, a cualquier
  profundidad, y conserva la forma: `(cuadrados-profundos '(2 (x (3)) 4))` es `(4 (x (9)) 16)`.
- **B.** Definir `caso-bien-resuelto`: una lista de dos elementos, con números que cambian al
  elevarlos al cuadrado, con la que `cuadrados-con-errores` da el mismo resultado que
  `cuadrados-profundos`.
- **C.** Definir `caso-sin-cuadrados`: una lista de dos elementos, con números que cambian al
  elevarlos, en la que `cuadrados-con-errores` no eleva ninguno.

<small>Fuentes: CS3-fa96-mt2-P2a, CS3-fa96-mt2-P2b.</small>
:::

::: predecir 4-5-17 Una llamada que falla
**D.** Con las mismas definiciones, predecir el valor de cada expresión, o `error`, o `no-termina`.

<small>Fuentes: CS3-fa96-mt2-P2c.</small>
:::

[Solución del ejercicio 4-5-17](./soluciones-4-5.md#ejercicio-4-5-17)

::: predecir 4-5-18 Cómo se escriben los pares con punto
**(2)** Un **par con punto** es un par cuyo `cdr` no es un par ni la lista vacía: al escribirlo, el
intérprete pone un punto antes de ese `cdr`. Antes de contarlos, predecir cómo escribe el intérprete
cada dato.

<small>Fuentes: PY-sp18-hw09.how-many-dots.</small>
:::

::: ejercicio 4-5-18 Pares con punto
Un **árbol de pares** es un átomo o un par cuyo `car` y cuyo `cdr` son árboles de pares, como en el
ejercicio 4-5-10. El bloque trae `con-punto?`, que dice si un par tiene punto.

- **A.** Escribir `cantidad-de-puntos`, cuántos pares con punto hay en un árbol de pares, a cualquier
  profundidad. Por ejemplo, `(cantidad-de-puntos '((1 . 2) 3 . 4))` es 2, y
  `(cantidad-de-puntos '(1 . (2 . (3 . ()))))` es 0: está escrita con puntos, pero es una lista.
- **B.** Escribir `sin-puntos`, que convierte un árbol de pares en una lista propia, a cualquier
  profundidad: cada `cdr` que no es un par ni la lista vacía pasa a ser una lista de un elemento,
  con él adentro. Así, `(sin-puntos '(1 . 2))` es `(1 2)`, y `(sin-puntos '((1 . 2) 3 . 4))` es
  `((1 2) 3 4)`.

<small>Fuentes: PY-sp18-hw09.how-many-dots, PY-sp18-hw08.nodots.</small>
:::

[Solución del ejercicio 4-5-18](./soluciones-4-5.md#ejercicio-4-5-18)

::: predecir 4-5-19 Equipos y escuelas
**(2)** Una lista de equipos es una lista de listas de nombres: `((ana beto) (dora ana) (ciro))`.
Antes de escribir funciones para ella, predecir qué responden sobre esa lista las funciones planas del
capítulo 3, `apariciones` (3.4) y `pertenece?` (3.2).
:::

::: ejercicio 4-5-19 Equipos y escuelas
Las dos partes son listas de listas: una lista anidada con dos capas. El código da escritas
`apariciones` y `pertenece?`, que sirven para una capa.

- **A.** Un equipo es una lista de nombres, que son símbolos; las funciones reciben una lista de
  equipos. Un nombre puede repetirse: dos personas pueden llamarse igual, en el mismo equipo o en
  otro. Escribir `apariciones-en-equipos`, cuántas veces aparece un nombre en todos los equipos;
  `equipos-con`, los equipos en los que está un nombre, en el mismo orden; y
  `cantidad-de-integrantes`, cuántos nombres hay en total, repetidos incluidos.
- **B.** Una escuela es una lista de cursos, y un curso es una lista de nombres de alumnos, ahora
  escritos como cadenas: `(("Sofía" "Martín") ("Ana" "Sofía"))`. Escribir la definición de datos como
  dos predicados, `curso?` y `escuela?`, que reciben un dato cualquiera; después,
  `en-la-escuela?`, si un alumno aparece al menos una vez, y `veces-en-la-escuela`, cuántas veces
  aparece.

<small>Fuentes: COMP210-S03-Ex1-4, COMP210-S03-HW5-2.</small>
:::

[Solución del ejercicio 4-5-19](./soluciones-4-5.md#ejercicio-4-5-19)

::: predecir 4-5-20 Matrices como listas de filas
**(2)** Una matriz es una lista de filas, y cada fila es una lista de números, todas del mismo largo:
la matriz

$$
\begin{pmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \end{pmatrix}
$$

se escribe `((1 2 3) (4 5 6))`. Antes de escribir funciones, predecir lo que dan `car`, `cdr` y
`list-ref` sobre ella, y lo que hace `vector->list` con un vector que tiene otro adentro.
:::

::: ejercicio 4-5-20 Matrices como listas de filas
Las filas y las columnas se numeran desde 1, como en matemática: el elemento $(i, j)$ está en la fila
$i$ y en la columna $j$. El código da escritas `primeros-de-cada-una` y `restos-de-cada-una`, del
ejercicio 3-5-24.

- **A.** Escribir `cantidad-de-filas`, `cantidad-de-columnas`, `dimension` (el par
  `(filas . columnas)`), `cuadrada?`, `fila` (la fila $i$), `columna` (la columna $j$, como lista) y
  `elemento` (el elemento $(i, j)$). Por ejemplo, `(dimension '((1 2 3) (7 3 4)))` es `(2 . 3)`, y
  `(elemento '((1 2 3) (7 3 4)) 2 1)` es `7`.
- **B.** Escribir `diagonal`, los elementos $(i, i)$, hasta donde alcancen las filas o las columnas;
  `triangulo-superior` y `triangulo-inferior`, los elementos que están arriba y abajo de la
  diagonal, en cualquier orden; `identidad?`, si la matriz es cuadrada, con unos en la diagonal y
  ceros en el resto; y `traspuesta`, la matriz cuyas filas son las columnas de la dada. Con
  `((1 2 3) (4 5 6) (7 8 9))`, la diagonal es `(1 5 9)`, el triángulo superior tiene `2`, `3` y `6`, y
  el inferior, `4`, `7` y `8`.
- **C.** Un vector puede tener vectores adentro, a cualquier profundidad. Escribir
  `lista-del-vector`, el mismo dato con cada vector cambiado por una lista, y `vector-de-la-lista`,
  con cada lista cambiada por un vector, también la lista vacía:
  `(lista-del-vector '#(1 #(2 #(3)) 4))` es `(1 (2 (3)) 4)`, y
  `(vector-de-la-lista '((1 2) (3)))` es `#(#(1 2) #(3))`. Sirven `vector?`, `vector->list` y
  `list->vector`.

<small>Fuentes: FRBA08-G3-1.25, HtDP2e-ej-176, UCO13-P4-E1..E7.</small>
:::

[Solución del ejercicio 4-5-20](./soluciones-4-5.md#ejercicio-4-5-20)

::: ejercicio 4-5-21 Valores JSON
**(2)** JSON es un formato de texto para intercambiar datos, y cada valor JSON se puede escribir como
una S-expresión. En este ejercicio, y en el 4-5-22, un **valor JSON** es uno de estos:

- un número, una cadena o un booleano;
- un **arreglo**, la lista `(arreglo v …)`, con cada `v` un valor JSON;
- un **objeto**, la lista `(objeto (nombre . v) …)`, con cada `nombre` una cadena y cada `v` un valor
  JSON. Cada `(nombre . v)` es un **par JSON**.

Por ejemplo, `(objeto ("ciudad" . "Paraná") ("barrios" . (arreglo "Centro" "Bajada Grande")))` es un
objeto con dos pares; el valor del segundo es un arreglo. Hay tres definiciones que se nombran entre
sí, y el código trae su plantilla como comentario: una función por definición.

- **A.** Escribir en `ejemplos-json` tres valores JSON distintos. Uno es un arreglo y otro un objeto,
  y entre los tres aparecen, en algún nivel, un número, una cadena y un booleano, y un arreglo o un
  objeto adentro de otro.
- **B.** Escribir `json?`, `json-arreglo?`, `json-objeto?` y `json-par?`, que reciben un dato
  cualquiera y revisan todo lo que tiene adentro: `(arreglo 1 x)` no es un arreglo JSON, porque `x`
  es un símbolo. Hacen falta dos auxiliares, una para una lista de valores y otra para una lista de
  pares.
- **C.** Escribir `json-iguales?`, que dice si dos valores JSON son iguales: dos números, si `=` lo
  dice; dos cadenas, si `string=?` lo dice; dos booleanos, si `eq?` lo dice; dos arreglos, si tienen
  valores iguales, uno a uno; dos objetos, si tienen pares con el mismo nombre y valores iguales, uno
  a uno y en el mismo orden. Valores de clases distintas no son iguales. Sin usar `equal?`.
- **D.** Escribir `valor-asociado`, que recibe un nombre y un valor JSON, y devuelve el primer valor
  asociado a ese nombre, a cualquier profundidad, o `#f` si el nombre no está. «Primero» quiere decir
  en preorden y de izquierda a derecha: un par se mira antes que lo que tiene adentro su valor, y eso,
  antes que los pares siguientes. `(valor-asociado "b" '(objeto ("a" . (objeto ("b" . 1))) ("b" . 2)))`
  es `1`.

<small>Fuentes: CS2500-S23-Lab7-mp1, CS2500-S23-Lab7-mp2, CS2500-S23-Lab7-1, CS2500-S23-Lab7-2,
CS2500-S23-Lab7-3, RFSE-ej-equal.</small>
:::

[Solución del ejercicio 4-5-21](./soluciones-4-5.md#ejercicio-4-5-21)

::: ejercicio 4-5-22 Datos del clima
**(2)** Un servicio meteorológico responde con un valor JSON como los del ejercicio 4-5-21. El
código trae `pronostico`, el de Santa Fe para una tarde, escrito así: un objeto con la `"ciudad"` y una
`"lista"` de puntos, de tres en tres horas, cuyo primer punto es el clima actual. Cada punto es un
objeto con un objeto `"principal"`, que tiene las temperaturas y la humedad, y un arreglo `"clima"`,
con una o más descripciones. El código trae también `valor-del-campo`, el valor del par con un nombre
en el primer nivel de un objeto.

- **A.** Escribir `temperatura-maxima`, la mayor de las `"maxima"` de todos los puntos. En
  `pronostico` es 33.
- **B.** Escribir `humedad-promedio`, el promedio de las `"humedad"` de todos los puntos, como número
  exacto. En `pronostico` es 61.
- **C.** Escribir `descripciones-actuales`, la lista de las `"descripcion"` del primer punto, en
  orden. En `pronostico` es `("lluvia ligera" "neblina")`.

Verificar prueba también con otras ciudades, en las que los pares de cada objeto pueden estar en otro
orden.

<small>Fuentes: CS2500-S23-Lab7-4, CS2500-S23-Lab7-5, CS2500-S23-Lab7-6.</small>
:::

[Solución del ejercicio 4-5-22](./soluciones-4-5.md#ejercicio-4-5-22)

::: ejercicio 4-5-23 La definición de XML como predicados
**(2)** La definición de `xml` del ejercicio 4-5-11 tiene dos clases de elementos, y las dos
empiezan igual, con un nombre. Se puede reescribir con el nombre aparte, seguido de uno de dos
**finales**, y con cada lista definida por su vacía y su `cons`, sin `lista-de`:

```text
Un xml es una cadena o un elemento.
Un elemento es (cons simbolo final).
Un final es uno de:
  - un cuerpo                          sin atributos
  - (cons lista-de-atributos cuerpo)   con atributos
Un cuerpo es () o (cons xml cuerpo).
Una lista-de-atributos es () o (cons atributo lista-de-atributos).
Un atributo es (list simbolo cadena).
```

- **A.** Escribir un predicado por cada clase de dato: `xml?`, `elemento?`, `final?`, `cuerpo?`,
  `lista-de-atributos?` y `atributo?`. Cada uno recibe un dato cualquiera, y se llaman entre sí como
  se nombran entre sí las líneas de la definición. Por ejemplo,
  `(xml? '(a ((href "/inicio")) "volver"))` es `#t`, y `(xml? '(a ((href inicio)) "volver"))` es
  `#f`, porque el valor del atributo es un símbolo.
- **B.** La firma de `atributos?`, en el ejercicio 4-5-11, dice que recibe «una lista de atributos o
  un xml»: lo que viene después del nombre de un elemento. Darle nombre a esa clase con una
  definición de datos, `atributos-o-xml`, y escribir su predicado, `atributos-o-xml?`.

<small>Fuentes: HtDP2e-ej-363, HtDP2e-ej-368.</small>
:::

::: predecir 4-5-23 Por qué no hay recursión
- **C.** `elemento-atributos`, del ejercicio 4-5-11, recibe una lista y no tiene ninguna llamada
  recursiva. Decidir si cada afirmación es verdadera o falsa.

<small>Fuentes: HtDP2e-ej-367.</small>
:::

[Solución del ejercicio 4-5-23](./soluciones-4-5.md#ejercicio-4-5-23)

::: ejercicio 4-5-24 Enumeraciones anidadas
**(2)** En HTML, una **enumeración** es un elemento `ul` cuyo contenido son **ítems**, elementos
`li`. Aquí, el contenido de un ítem es una sola cosa: una cadena u otra enumeración. Los dos pueden
tener atributos. Un navegador dibuja cada ítem con una viñeta delante; en lugar de un dibujo, la
**presentación** de una enumeración es una lista de cadenas, una por línea, con un guion delante de
cada ítem y dos espacios de sangría para lo que queda debajo. La lista de compras

```scheme sin-ejecutar
(ul (li "yerba")
    (li (ul ((class "almacen")) (li "azúcar") (li "yerba")))
    (li ((class "ultimo")) "pan"))
```

se presenta como `("- yerba" "- - azúcar" "  - yerba" "- pan")`: el segundo ítem es una enumeración,
y su guion queda al lado del primer guion de adentro. El código trae escritos los selectores del
ejercicio 4-5-11, `crea-elemento`, y dos funciones sobre listas de líneas: `sangradas`, que pone dos
espacios delante de cada una, y `marcadas`, que pone un guion delante de la primera y sangra las
demás.

- **A.** Escribir `lineas-de-enumeracion`, `lineas-de-items` y `lineas-de-item`, las líneas de una
  enumeración, de una lista de ítems y de un ítem. Las tres se llaman entre sí, como lo indica la
  definición de datos.
- **B.** Escribir `casos-de-lineas`, una lista de casos de prueba para `lineas-de-enumeracion`: cada
  caso es una lista con una enumeración y sus líneas. Verificar comprueba que cada caso es correcto,
  que alguno tiene una enumeración vacía y alguno una enumeración con atributos, y que entre todos
  descubren cuatro versiones equivocadas: una que no sangra, una que pone un guion en todas las líneas
  de un ítem, una que da los ítems en orden inverso y una que se saltea las enumeraciones anidadas.
- **C.** Escribir `apariciones-en-enumeracion`, cuántos ítems tienen exactamente el texto dado, a
  cualquier profundidad, y `enumeracion-sustituida`, la enumeración con cada ítem de texto `vieja`
  cambiado por `nueva`, con los mismos atributos. En la lista de compras, `"yerba"` aparece dos
  veces.

<small>Fuentes: HtDP2e-ej-372, HtDP2e-ej-373, HtDP2e-ej-374, HtDP2e-ej-376, HtDP2e-ej-377.</small>
:::

::: predecir 4-5-24 El envoltorio común
- **D.** Una manera de escribir `lineas-de-item` aplica `marcadas` al resultado de un `if` que
  elige las líneas según el contenido:

  ```scheme sin-ejecutar
  (define (lineas-de-item i)
    (let ((contenido (car (elemento-contenido i))))
      (marcadas (if (string? contenido)
                    (list contenido)
                    (lineas-de-enumeracion contenido)))))
  ```

  Decidir si cada afirmación sobre mover `marcadas` adentro de cada rama es verdadera o falsa.

<small>Fuentes: HtDP2e-ej-375.</small>
:::

[Solución del ejercicio 4-5-24](./soluciones-4-5.md#ejercicio-4-5-24)

::: predecir 4-5-25 Una máquina configurada en XML
**(2)** Un programa que simula una máquina de estados puede leer la máquina de un archivo XML, en
lugar de recibirla como argumento: es su **configuración**. Este semáforo empieza en rojo, y cada
regla dice a qué estado se pasa desde otro:

```text
<control inicial="rojo">
  <regla estado="rojo" siguiente="verde" />
  <regla estado="verde" siguiente="amarillo" />
  <regla estado="amarillo" siguiente="rojo" />
</control>
```

Escrito como S-expresión, con la representación del ejercicio 4-5-11, es `semaforo`:

```scheme sin-ejecutar
(control ((inicial "rojo"))
         (regla ((estado "rojo") (siguiente "verde")))
         (regla ((estado "verde") (siguiente "amarillo")))
         (regla ((estado "amarillo") (siguiente "rojo"))))
```

- **A.** Predecir lo que devuelven los selectores del ejercicio 4-5-11 con `semaforo`, y escribir la
  configuración de la máquina **blanco y negro**, que empieza en blanco y cambia de color con cada
  entrada. El ejercicio 4-5-34 pone en marcha las dos máquinas.

<small>Fuentes: HtDP2e-ej-382.</small>
:::

::: ejercicio 4-5-25 El contenido de un meta
Las páginas web llevan datos para los programas en elementos `meta`, sin contenido, con dos
atributos: `itemprop`, el nombre del dato, y `content`, su valor. En la página `pagina` del código,
el precio de un libro está en `(meta ((content "18500") (itemprop "precio")))`.

- **B.** Escribir `contenido-de-meta`, que recibe el nombre de un dato y un xml, y devuelve el valor
  del atributo `content` del primer `meta`, en preorden, cuyo `itemprop` es ese nombre, o `#f` si no
  hay ninguno. El `meta` puede estar a cualquier profundidad, y sus atributos, en cualquier orden.
  Por ejemplo, `(contenido-de-meta "autor" pagina)` es `"Horacio Quiroga"`.

<small>Fuentes: HtDP2e-ej-386.</small>
:::

[Solución del ejercicio 4-5-25](./soluciones-4-5.md#ejercicio-4-5-25)

::: ejercicio 4-5-26 Una tabla HTML
**(2)** En HTML, una tabla es un elemento `table`, cuyo contenido son sus filas, elementos `tr`; el
contenido de una fila son sus celdas, elementos `td`, o `th` para los títulos de las columnas. Una
**canción** es el registro `(cancion titulo interprete)`, con su constructor y sus selectores ya
escritos, y `ranking` es la lista de las canciones más escuchadas de la semana, de la primera a la
última. Escribir:

- `celda`, la celda `(td texto)` de una cadena;
- `fila-de-cancion`, la fila de una canción con su puesto, su intérprete y su título: con el puesto
  2, `(tr (td "2") (td "Almendra") (td "Muchacha ojos de papel"))`;
- `filas-de-canciones`, las filas de una lista de canciones, numeradas a partir del puesto que
  recibe;
- `tabla-de-ranking`, la tabla entera, como S-expresión: el elemento `table` con el atributo
  `border` en `"1"`, una fila de títulos, `(tr (th "Puesto") (th "Intérprete") (th "Canción"))`, y
  una fila por canción, desde el puesto 1.

Un navegador muestra `(tabla-de-ranking ranking)` así:

| Puesto | Intérprete | Canción |
|---|---|---|
| 1 | Mercedes Sosa | Alfonsina y el mar |
| 2 | Almendra | Muchacha ojos de papel |
| 3 | Jorge Cafrune | Zamba de mi esperanza |

Verificar repite algunas pruebas con la canción escrita `(tema interprete titulo)`.

<small>Fuentes: HtDP2e-ej-234.</small>
:::

[Solución del ejercicio 4-5-26](./soluciones-4-5.md#ejercicio-4-5-26)

::: ejercicio 4-5-27 Una función en vez de tres
**(2)** *How to Design Programs* define las S-expresiones con tres definiciones de datos que se
nombran entre sí: una S-expresión es un átomo o una lista de S-expresiones; una lista de
S-expresiones es `'()` o un par cuyo `car` es una S-expresión y cuyo `cdr` es una lista de
S-expresiones; y un átomo es un número, una cadena o un símbolo (con `atomo?` de la sección 1.6, también
cualquier otro dato que no sea un par). El código trae tres funciones, una por definición, que cuentan
cuántas veces aparece un símbolo `x`: `apariciones-sexp`, `apariciones-sl` y `apariciones-atomo`.

- **A.** Reunirlas en una sola función, `apariciones-profundas`, que recibe `x` y una lista de
  S-expresiones, con tres `define` internos: `de-sexp`, `de-lista` y `de-atomo`. `x` no cambia en todo
  el recorrido, así que las funciones internas no lo reciben: usan el de afuera.
- **B.** Simplificar `apariciones-profundas` paso a paso, y después de cada paso presionar
  **Verificar** con las mismas pruebas:
  1. escribir `de-atomo` en una línea, con `equal?`;
  2. poner el cuerpo de `de-atomo` en el lugar donde se la llama, y borrarla;
  3. hacer lo mismo con `de-sexp`, que se llama desde un solo lugar;
  4. pasar la pregunta del átomo al `cond` de `de-lista`, para que queden tres preguntas;
  5. quitar `de-lista`, que recibe lo mismo que `apariciones-profundas` salvo `x`.

  El resultado tiene que ser `apariciones-profundas` del ejemplo 4-5-s-expresiones.
- **C.** Con una sola definición, «una S-expresión es un átomo o una lista de S-expresiones», escribir
  `apariciones-profundas` de nuevo, de modo que reciba una S-expresión cualquiera y haga dos
  preguntas: si es un átomo, o si no lo es.

<small>Fuentes: HtDP2e-ej-317, HtDP2e-ej-320, HtDP2e-ej-328.</small>
:::

[Solución del ejercicio 4-5-27](./soluciones-4-5.md#ejercicio-4-5-27)

::: ejercicio 4-5-28 Un árbol binario como cadena
**(2)** Un árbol binario cuyos valores son símbolos de una letra se puede escribir como una cadena:
el árbol vacío es la cadena vacía; una hoja es su valor, como `"d"`; y cualquier otro nodo es su valor
seguido de un paréntesis que abre, el subárbol izquierdo, una coma, el derecho y un paréntesis que
cierra. Este árbol se escribe `"a(b(d,e),c(,f(g,)))"`:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  na [label="a"]
  nb [label="b"]
  nc [label="c"]
  nd [label="d"]
  ne [label="e"]
  nf [label="f"]
  ng [label="g"]
  vc [style=invis]
  vf [style=invis]
  na -> nb
  na -> nc
  nb -> nd
  nb -> ne
  nc -> vc [style=invis]
  nc -> nf
  nf -> ng
  nf -> vf [style=invis]
}
```

Con la barrera del ejemplo 4-2-constructores-y-selectores, que el código trae escrita:

- **A.** Escribir `cadena-del-arbol`, la cadena de un árbol.
- **B.** Escribir `arbol-y-resto`, que recibe una lista de caracteres, lee el árbol escrito al
  principio y devuelve un par: el árbol y la lista de los caracteres que siguen después de él. Por
  ejemplo, con los caracteres de `"b,c)"`, el árbol es la hoja `b`, y el resto, los caracteres de
  `",c)"`. Con ella, escribir `arbol-de-cadena`, que lee el árbol de una cadena entera; `string->list`
  da la lista de caracteres de una cadena.

<small>Fuentes: L99-P67.</small>
:::

[Solución del ejercicio 4-5-28](./soluciones-4-5.md#ejercicio-4-5-28)

::: ejercicio 4-5-29 Un árbol binario como cadena con puntos
**(2)** Otra manera de escribir un árbol binario de símbolos de una letra: en preorden, con un punto
por cada árbol vacío. El vacío es `"."`, y cualquier otro nodo es su valor seguido del izquierdo y del
derecho. La hoja `d` es `"d.."`, y el árbol dibujado en el ejercicio 4-5-28 es `"abd..e..c.fg..."`.
Con la barrera de la sección 4.2, que el código trae escrita:

- **A.** Escribir `cadena-con-puntos`, la cadena de un árbol.
- **B.** Escribir `arbol-con-puntos-y-resto`, que lee el árbol escrito al principio de una lista de
  caracteres y devuelve el par del árbol y los caracteres que siguen, como `arbol-y-resto` del
  ejercicio 4-5-28; y con ella, `arbol-de-cadena-con-puntos`, que lee un árbol de una cadena.

<small>Fuentes: L99-P69.</small>
:::

[Solución del ejercicio 4-5-29](./soluciones-4-5.md#ejercicio-4-5-29)

::: ejercicio 4-5-30 Un árbol n-ario como cadena
**(2)** Un árbol n-ario de símbolos de una letra se puede escribir como una cadena en preorden: cada
nodo es su valor, seguido de sus hijos, uno tras otro, y de un `^` que marca la vuelta al padre. Una
hoja es su valor y un `^`, como `"c^"`, y el árbol `ejemplo` de la
[sección 4.4](./seccion-4-4.md), `(a (f (g)) (c) (b (d) (e)))`, es `"afg^^c^bd^e^^^"`. Con la barrera
de la sección 4.4, que el código trae escrita junto con `ejemplo`:

- **A.** Escribir `cadena-del-nario`, la cadena de un árbol, y `cadena-del-bosque`, la de un bosque:
  las cadenas de sus árboles, una tras otra.
- **B.** Escribir `nario-y-resto` y `bosque-y-resto`, que leen un árbol o un bosque escrito al
  principio de una lista de caracteres y devuelven el par de lo leído y los caracteres que siguen. El
  bosque de los hijos de un nodo termina en el `^` de ese nodo, y `bosque-y-resto` lo consume. Con
  ellas, escribir `nario-de-cadena`, que lee un árbol de una cadena.

Verificar repite algunas pruebas con el nodo escrito como `(valor (hijo …))`.

<small>Fuentes: L99-P70.</small>
:::

[Solución del ejercicio 4-5-30](./soluciones-4-5.md#ejercicio-4-5-30)

::: ejercicio 4-5-31 Un dato escrito como cadena
**(2)** `display`, que la sección 1.1 nombra, y `write` escriben un dato en la pantalla: son efectos
que la Parte I no usa. `write` lo escribe como se lo lee, con las comillas de las cadenas; `display`,
para que lo lea una persona. Este ejercicio calcula, en cambio, la **cadena** que escribirían, para
un dato hecho de números, símbolos, cadenas, caracteres, booleanos, la lista vacía y pares, a
cualquier profundidad.

- **A.** Escribir `cadena-escrita`, la cadena que escribiría `write`. Un número se escribe con
  `number->string`, y un símbolo, con `symbol->string`. Una cadena va entre comillas, con una barra
  invertida delante de cada comilla y de cada barra invertida que tenga adentro. Un carácter va con
  `#\` adelante, salvo el espacio y el salto de línea, que se escriben `#\space` y `#\newline`. Una
  lista va entre paréntesis, con sus elementos separados por un espacio, y un `cdr` que no es una
  lista va después de un punto: `(cadena-escrita '(a "b" (c . 1)))` es `"(a \"b\" (c . 1))"`.
- **B.** Escribir `cadena-mostrada`, la cadena que escribiría `display`: como la de `write`, pero con
  las cadenas sin comillas y los caracteres sin `#\`, a cualquier profundidad.
  `(cadena-mostrada '(a "b" #\c))` es `"(a b c)"`.
- **C.** Escribir `formateada`, que recibe una cadena de formato y cualquier cantidad de argumentos, y
  devuelve el formato con cada `~a` cambiado por el siguiente argumento, mostrado, y cada `~s`, por el
  siguiente, escrito. Cualquier otro carácter se copia.
  `(formateada "~a + ~a = ~s" 3 4 "siete")` es `"3 + 4 = \"siete\""`.

Conviene que A y B compartan una función con un parámetro más, que diga si se muestra o se escribe.

<small>Fuentes: TSPL-12.5.2, TSPL-12.6.4.</small>
:::

[Solución del ejercicio 4-5-31](./soluciones-4-5.md#ejercicio-4-5-31)

## Dificultad (3)

::: ejercicio 4-5-32 Mezclar dos listas anidadas
**(3)** El nivel de una hoja es 1 si es un elemento de la lista, 2 si es un elemento de una sublista, y
así hacia abajo, como en `profundidad`. En `(((sol luna) ((mar))) (rio) nube)`, `nube` está en el
nivel 1, `rio` en el 2, `sol` y `luna` en el 3, y `mar` en el 4:

```dot
digraph {
  node [shape=ellipse, fontsize=12]
  ordering=out
  l0 [shape=point, width=0.12, label=""]
  l1 [shape=point, width=0.12, label=""]
  l2 [shape=point, width=0.12, label=""]
  l3 [shape=point, width=0.12, label=""]
  l4 [shape=point, width=0.12, label=""]
  l5 [shape=point, width=0.12, label=""]
  sol [label="sol"]
  luna [label="luna"]
  mar [label="mar"]
  rio [label="rio"]
  nube [label="nube"]
  l0 -> l1
  l0 -> l5
  l0 -> nube
  l1 -> l2
  l1 -> l3
  l2 -> sol
  l2 -> luna
  l3 -> l4
  l4 -> mar
  l5 -> rio
}
```

- **A.** Escribir `mezcladas`, que recibe dos listas de la misma forma y un número $n$, y devuelve una
  lista de esa forma con las hojas de la primera que están en el nivel $n$ o más arriba, y las de la
  segunda que están más abajo. Así, `(mezcladas '((a (b)) c) '((1 (2)) 3) 2)` es `((a (2)) c)`.
- **B.** Escribir `pares-de-hojas`, que recorre dos listas juntas, que pueden tener formas distintas.
  Donde las dos tienen una hoja, va el par de las dos hojas; donde las dos tienen una sublista, va la
  lista de los pares de las dos sublistas; donde una tiene una hoja y la otra una sublista, no va
  nada; y el recorrido termina cuando se acaba cualquiera de las dos. Por ejemplo,
  `(pares-de-hojas '(a (b c) (d)) '((x) (y) (z)))` es `(((b . y)) ((d . z)))`.
- **C.** Escribir `sumadas-hoja-a-hoja`, que recibe dos listas de números de la misma forma y
  devuelve una lista de esa forma, en la que cada hoja es la suma de las dos hojas de ese lugar:
  `(sumadas-hoja-a-hoja '(1 (2 3)) '(10 (20 30)))` es `(11 (22 33))`.

<small>Fuentes: UA-P07-E5.</small>
:::

::: predecir 4-5-32 Mezclar dos listas anidadas
Con la lista del dibujo como primera, `(((1 2) ((3))) (4) 5)` como segunda y $n = 2$, decidir de cuál
de las dos viene cada hoja del resultado de `mezcladas`.
:::

[Solución del ejercicio 4-5-32](./soluciones-4-5.md#ejercicio-4-5-32)

::: ejercicio 4-5-33 El camino de car y cdr hasta un elemento
**(3)** El ejercicio 1-8-40 abrevia una expresión de `car` y `cdr` como un símbolo `c…r`. Este hace el
camino inverso: busca un elemento en una lista anidada y responde cómo llegar a él.

- **A.** Escribir `expresion-de-acceso`, que recibe un número `n`, una lista anidada `l` y un símbolo
  `nombre`, y devuelve la expresión, como lista, hecha de `car` y `cdr` aplicados a `nombre`, que
  extrae `n` de `l` si la lista se llama `nombre`. Si `n` aparece más de una vez, vale la de más a
  la izquierda; si no aparece, el resultado es `#f`. Por ejemplo,
  `(expresion-de-acceso 2 '(1 (2 3)) 'datos)` es `(car (car (cdr datos)))`.
- **B.** `letras-de-acceso` recibe un átomo `x` y una lista `l`, y devuelve las letras `a` y `d` que
  van entre la `c` y la `r` para extraer `x` de `l`, como una lista de símbolos en el orden en que se
  escriben, o `#f` si `x` no está. Como `(cadar '((1 2) (3 4)))` es `2`,
  `(letras-de-acceso 2 '((1 2) (3 4)))` tiene que ser `(a d a)`. La versión del código tiene dos
  errores: corregirla con el menor cambio posible.

<small>Fuentes: PY-sp21-ep08.directions, CS3-fa02-f-P5a, CS3-fa02-f-P5b.</small>
:::

::: predecir 4-5-33 El camino de car y cdr hasta un elemento
Antes de corregir la parte B: `con-errores` es la versión del código, y `con-un-error`, la misma con
el primer error ya corregido. Predecir lo que devuelve cada llamada, y después elegir qué cambio
corrige cada error.
:::

[Solución del ejercicio 4-5-33](./soluciones-4-5.md#ejercicio-4-5-33)

::: ejercicio 4-5-34 Una máquina de estados descrita en XML
**(3)** El ejercicio 4-5-25 escribió como S-expresión la configuración de dos máquinas, el semáforo
y la máquina blanco y negro, con un elemento `control` y una `regla` por estado. Aquí la máquina
se pone en marcha. Una regla puede llevar además el atributo `entrada`: entonces vale solo para esa
entrada; sin él, vale para cualquiera. Los estados y las entradas son cadenas. Esta puerta cambia
de estado solo con ciertas entradas:

```dot
digraph {
  rankdir=LR
  node [shape=ellipse, fontsize=12]
  edge [fontsize=11]
  cerrada -> abierta [label="abrir"]
  abierta -> cerrada [label="cerrar"]
  cerrada -> trabada [label="trabar"]
  trabada -> cerrada [label="destrabar"]
}
```

```scheme sin-ejecutar
(control ((inicial "cerrada"))
         (regla ((estado "cerrada") (entrada "abrir") (siguiente "abierta")))
         (regla ((estado "abierta") (entrada "cerrar") (siguiente "cerrada")))
         (regla ((estado "cerrada") (entrada "trabar") (siguiente "trabada")))
         (regla ((estado "trabada") (entrada "destrabar") (siguiente "cerrada"))))
```

El código trae las tres máquinas, los selectores del ejercicio 4-5-11, y `valor-de` y `estado-final`
de la sección 3.9.

- **A.** Escribir `estado-inicial`, el estado inicial de una configuración.
- **B.** Escribir `tabla-de-transiciones`, la función finita de la configuración, para `valor-de`:
  un par `((estado entrada) . siguiente)` por regla, en el orden de las reglas, con `#f` como
  entrada de una regla que no la tiene. La de la máquina blanco y negro es
  `((("blanco" #f) . "negro") (("negro" #f) . "blanco"))`.
- **C.** Escribir `estado-siguiente`, el estado al que pasa la máquina desde un estado al leer una
  entrada: el de la regla para ese estado y esa entrada; si no la hay, el de la regla para ese estado
  sin entrada; y si tampoco la hay, el mismo estado.
- **D.** Escribir `estado-alcanzado`, el estado en el que queda la máquina después de leer una lista
  de entradas, y `estados-recorridos`, la lista de los estados por los que pasa, el inicial incluido.
  Por ejemplo, `(estados-recorridos puerta '("abrir" "cerrar"))` es
  `("cerrada" "abierta" "cerrada")`.

<small>Fuentes: HtDP2e-mp-22.3.</small>
:::

[Solución del ejercicio 4-5-34](./soluciones-4-5.md#ejercicio-4-5-34)
