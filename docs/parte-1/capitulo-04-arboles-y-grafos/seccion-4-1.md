---
prev:
  text: "Capítulo 4 — Árboles y grafos"
  link: /parte-1/capitulo-04-arboles-y-grafos/
next:
  text: "4.2 Árboles binarios"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-2
---

# 4.1 Registros y variantes

Un punto del plano tiene dos coordenadas. Un empleado tiene un nombre, un apellido, una tarifa por
hora y las horas que trabajó. Son datos hechos de **campos**: pocos, de clases distintas, y cada uno
con su nombre. Una lista de números no sirve para pensarlos, porque no importa cuántos elementos
tiene ni cuál es el siguiente: importa qué campo es cada uno. Esos datos se llaman **registros**.
Otros datos pueden ser de una clase o de otra: un resultado es un número, o un error que dice por
qué no hay número; una figura es un círculo o un rectángulo. Esos datos tienen **variantes**.

Esta sección escribe los dos con listas, y agrega una regla que los capítulos anteriores ya
anunciaron: el resto del programa no mira adentro del dato. Empieza antes de los registros, por un
juego, para separar dos preguntas que suelen llegar juntas: qué se le pregunta a un dato, y cómo se
lo guarda. Termina con datos que contienen otros de su misma clase, que son el puente a los árboles
de la sección siguiente.

## Primero, lo que se le pregunta

Un juego de mesa tiene dos montones de fichas. En cada turno, quien juega saca una o más fichas de
uno de los montones, y gana quien saca la última. Para escribir un programa que juegue, hay que
guardar el **estado** del juego: cuántas fichas quedan en cada montón.

::: actividad El guardián del juego
Dos personas juegan sin tocar las fichas: una tercera, el guardián, lleva la cuenta, y las otras
solo le pueden decir dos cosas: «¿cuántas fichas hay en el montón 1?» (o en el 2) y «saco 3 fichas
del montón 2». Pensar qué tiene que recordar el guardián entre un turno y el siguiente, y de cuántas
maneras distintas lo podría anotar. ¿Les importa a los jugadores cuál elige?
:::

Al guardián le alcanza con dos números. Los puede anotar en un papel, en dos columnas, o meter cada
ficha en uno de dos frascos, o escribir un solo número de dos cifras, con el primer montón en las
decenas. Los jugadores no se enteran: hacen las mismas dos preguntas y reciben las mismas
respuestas. Las preguntas y los pedidos son la **interfaz** del estado; la manera de anotarlo es su
**representación**. Un catálogo de medias hace algo parecido con el número de cada modelo: en
`2408`, las dos primeras cifras son el talle y las dos últimas, el color. Un solo número guarda dos
datos, mientras todos lean sus cifras de la misma manera.

::: ejemplo 4-1-estado-de-un-juego el mismo programa con tres representaciones del estado
<small>Fuentes: CA-ej-nim-estado, CA-ej-nim-guardian, CA-ej-cat-socks-model, CA-ej-nim-digitos,
CA-ej-nim-potencias (*Concrete Abstractions*, cap. 6).</small>
:::

- **La interfaz.** Tres funciones: `crea-estado` arma un estado con las fichas de cada montón,
  `fichas-en` responde cuántas hay en el montón 1 o en el 2, y `estado-sin-fichas` devuelve el
  estado que queda después de una jugada. Este último es un estado **nuevo**: después de la jugada,
  `inicio` sigue valiendo lo mismo, como las tablas de la sección 3.9.
- **Lo que se escribe con la interfaz.** `estado-sin-fichas`, `total-de-fichas` y `terminado?` no
  saben cómo se guarda un estado: preguntan con `fichas-en` y construyen con `crea-estado`. Por eso
  se escriben una sola vez, en el archivo, y sirven para las tres representaciones.
- **Primera representación: dos cifras.** `(crea-estado 3 5)` es el número 35. `quotient` da la
  cifra de las decenas y `remainder`, la de las unidades. Tiene un límite: cada montón puede tener a
  lo sumo 9 fichas, o las cifras se mezclan. Es una condición que el resto del programa tiene que
  respetar, y que la interfaz no deja ver.
- **Segunda representación: potencias de 2 y de 3.** El estado de montones `a` y `b` es el número
  $2^a \cdot 3^b$, y `(crea-estado 3 5)` es 1944. Como 2 y 3 son primos, el número dice los dos
  montones sin ambigüedad: `multiplicidad` cuenta cuántas veces el 2 (o el 3) lo divide.
  `multiplicidad` es una recursión sobre un natural, como las de la sección 2.5: si `d` divide a
  `n`, es una vez más que en el cociente.
- **El mismo número, otro estado.** El número 12 es un estado en las dos representaciones, pero no
  el mismo: en la primera, un montón de 1 y otro de 2; en la segunda, como $12 = 2^2 \cdot 3$, un
  montón de 2 y otro de 1. Un número no dice qué representa: lo dice quien lo lee.
- **Tercera representación: un par.** `(crea-estado 3 5)` es `(3 . 5)`, con `car` y `cdr` como
  selectores. Es lo que anunció la solución del ejercicio 1-3-02: cualquier representación que
  cumpla las leyes del par sirve para guardar dos datos. Y ya no tiene el tope de 9 fichas.
- **Lo que no cambió.** El archivo vuelve a definir solo `crea-estado` y `fichas-en`. El estado se
  escribe distinto en cada representación, 35, 1944 o `(3 . 5)`, pero las preguntas `fichas-en`,
  `total-de-fichas` y `terminado?` dan las mismas respuestas con las tres. Las funciones de la
  interfaz se llaman por su nombre, y cada llamada usa la definición vigente en ese momento.

Para probar una variante: con la segunda representación, predecir `(fichas-en 35 1)` (35 es
$5 \cdot 7$: ¿qué estado es?); escribir `jugada-valida?`, que dice si se pueden sacar `cantidad`
fichas de un montón, usando solo la interfaz.

## Registros

El capítulo 1 ya armó un punto con un constructor y dos selectores, en el ejercicio 1-5-03, como
una lista sin etiqueta; la sección 3.1 guardó pelotas en listas de tres elementos, con un selector
por campo. La sección 3.2 buscó alumnos por su legajo, y el ejercicio 3-9-18 guardó los atributos
de un senador. Un
**registro** junta esas ideas: es una lista cuyo primer elemento, la **etiqueta**, dice qué clase
de dato es, y cuyos elementos siguientes son sus campos. El punto de abscisa 3 y ordenada 4 es la
lista `(punto 3 4)`:

```dot cajas
digraph {
  { rank=same; c1 c2 c3 }
  p [shape=plaintext, label="p"]
  et [shape=plaintext, label="punto"]
  c1 [label="<car> |<cdr> "]
  c2 [label="<car> 3|<cdr> "]
  c3 [label="<car> 4|<cdr> ⏚"]
  p -> c1 [dir=forward]
  c1:car:c -> et
  c1:cdr:c -> c2
  c2:cdr:c -> c3
}
```

Cada clase de registro viene con tres clases de funciones: un **constructor**, que lo arma con
todos sus campos; un **selector** por campo, que saca uno; y un **predicado**, que dice si un dato
cualquiera es un registro de esa clase. Los nombres siguen un patrón: `crea-punto`, `punto-x`,
`punto-y` y `punto?`.

::: ejemplo 4-1-registros puntos, segmentos y empleados
<small>Fuentes: ML-5-ej1, L5-ej6, L5-ej8, L8-ej2, L9-ej1, TLS-first, TLS-a-pair?,
CS2500-S23-Lab3-mp1, CS2500-S23-Lab3-mp2, CS2500-S23-Lab3-mp3, CS2500-S23-Lab3-mp4,
CS2500-S23-Lab3-mp5, HtDP2e-ej-80, C211-24-Lec8, C211-24-Lec9, C211-24-Lec11, COMP210-S03-Lab02,
CS017-F07-HW2, FRSF-rkt01, DP-ej-coordenadas, MIC-ej-valores-compuestos.</small>
:::

- **El constructor y los selectores.** `crea-punto` arma la lista con `list`, y la etiqueta va
  citada, `'punto`, porque es un símbolo y no una variable. Los selectores toman el segundo y el
  tercer elemento, con `cadr` y `caddr`. Un registro tiene siempre todos sus campos, porque el
  constructor los pide todos: no hay un punto sin ordenada.
- **El predicado mira la etiqueta.** `punto?` pregunta primero si el dato es un par, para no tomar
  el `car` de un número, y después si su `car` es el símbolo `punto`. La lista `(3 4)` tiene las
  mismas coordenadas, pero no es un punto: le falta la etiqueta. El predicado confía en que nadie
  arma a mano una lista que empiece con `punto`; para eso está el constructor.
- **Un registro dentro de otro.** Un segmento tiene dos campos que son puntos. `longitud-de-segmento`
  llega a cada coordenada en dos pasos, con dos selectores: `(punto-x (segmento-fin s))` es «la
  abscisa del punto final». `let` nombra las dos diferencias para no escribirlas dos veces, y `sqrt`
  da la distancia: en el ejemplo, la raíz de 13.
- **Devolver un registro.** `punto-medio` arma su resultado con `crea-punto`. Las coordenadas
  pueden quedar racionales: el punto medio de `lado` tiene abscisa 5/2.
- **Un empleado.** Cuatro campos: nombre, apellido, tarifa por hora y horas del mes. El cuarto campo
  está en el quinto lugar de la lista, después de la etiqueta, y su selector necesita
  `(car (cddddr e))`. Se lee mal, pero está escrito una sola vez, adentro del selector.
- **Funciones sobre un empleado.** `sueldo`, `supera-el-minimo?` y `de-apellido?` usan los
  selectores de los campos que necesitan, y `supera-el-minimo?` usa además `sueldo`. Ninguna sabe en
  qué lugar de la lista está la tarifa.
- **El registro más chico.** Un par de dos datos, sin etiqueta, ya es un registro: `crea-par`,
  `primero` y `segundo`, como los de *The Little Schemer*. `par-de-dos?` dice si una lista tiene
  exactamente dos elementos: el `cdr` es un par, y el `cdr` de ese par es la lista vacía. Sin
  etiqueta, el predicado mira la forma, y no puede distinguir un par de nombres de un par de
  puntos.

Las firmas usan el nombre del registro como tipo: `punto -> numero` es la firma de `punto-x`, y
`segmento -> punto`, la de `segmento-inicio`. Es lo que ya hacía `terna` en el ejercicio 3-9-01.

::: tip La regla de oro
Cada campo de un registro tiene su selector, y **fuera del constructor, los selectores y el
predicado, nadie usa `car`, `cdr`, `cadr` ni sus combinaciones sobre el registro**. Es la regla de oro de
la cátedra de la FRSF, que la sección 3.1 aplicó a las pelotas. Si mañana el empleado guarda el
apellido antes que el nombre, o el punto pasa a ser un par con punto, cambian el constructor y los
selectores, y nada más: `sueldo` y `longitud-de-segmento` siguen funcionando sin ningún cambio. Y el
código dice lo que hace: `(empleado-tarifa e)` se entiende; `(cadddr e)`, no.
:::

Una función que recibe un registro empieza siempre igual: con los selectores de sus campos a mano,
para usar los que hagan falta.

::: plantilla Una función que consume un registro
```scheme sin-ejecutar
(define (f e)
  (... (empleado-nombre e) ... (empleado-apellido e) ...
   ... (empleado-tarifa e) ... (empleado-horas e) ...))
```

- Se escribe primero un selector por campo, y después se borran los que la función no necesita.
- Si un campo es a su vez un registro, como el inicio de un segmento, su plantilla aparece adentro:
  `(punto-x (segmento-inicio s))`. Si el cálculo sobre ese campo es largo, va en una función
  auxiliar que recibe el punto.
:::

Para probar una variante: escribir `segmento-horizontal?`, que dice si las dos ordenadas son iguales;
cambiar la representación del empleado para que el nombre vaya después del apellido, y comprobar que
`sueldo` y `de-apellido?` siguen dando lo mismo.

## Cambiar un campo es construir otro registro

Un punto se mueve, un libro cambia de título en una reedición. En la Parte I nada se modifica: una
función que «cambia» un campo devuelve un registro **nuevo**, con ese campo distinto y los demás
iguales.

::: ejemplo 4-1-registro-nuevo puntos escalados y desplazados, y un libro con otro título
<small>Fuentes: L5-ej7, HtDP2e-ej-73, COMP210-S03-HW2-2, UCO-T6-LIBRO, DP-Q4.1-10,
MIC-ej-coincidencia-generalizada.</small>
:::

- **El patrón.** `libro-con-titulo` llama al constructor con el título nuevo y copia los otros
  campos con sus selectores. `punto-con-x` hace lo mismo con la abscisa. El nombre dice lo que se
  devuelve: el libro **con** otro título.
- **El original no cambia.** Después de `libro-con-titulo`, `original` se escribe igual que antes, y
  `(equal? a (crea-punto 3 4))` sigue siendo `#t` después de escalar y desplazar `a`. Cualquier otra
  parte del programa que tuviera el libro viejo lo sigue teniendo.
- **Lo que se copia se comparte.** El libro nuevo no tiene una copia de la cadena del autor: tiene
  la misma. `eq?` lo confirma. Como nadie la va a modificar, compartirla es seguro, como la cola
  compartida de las tablas de la sección 3.9.
- **Varios cambios seguidos.** Cada función recibe un registro y devuelve otro, así que se componen:
  escalar y después desplazar no da lo mismo que desplazar y después escalar.

Un lenguaje con asignación ofrece otra manera: un procedimiento que cambia el título del libro en
su lugar, de modo que el libro viejo deja de existir. Scheme puede hacerlo, con procedimientos cuyo
nombre termina en `!`; la Parte II los presenta, junto con lo que se pierde al usarlos: cualquiera
que tuviera el libro viejo ve aparecer el título nuevo sin haberlo pedido.

Para probar una variante: escribir `libro-con-paginas`; predecir el valor de
`(punto-escalado (punto-escalado a 2) 1/2)` y compararlo con `a` usando `equal?`.

Un ejercicio ★ de la sección pide un mismo dato con dos representaciones, y la misma batería de
pruebas para las dos:

::: ejercicio 4-1-02 La hora del día en dos representaciones
★ **(2)** Una hora del día se lee en un reloj de doce horas: las horas (de 1 a 12), los minutos y si
es de la tarde. Con la representación `(hora horas minutos tarde?)`, que ya está escrita, escribir
`texto-de-hora` (la cadena `"3:07pm"`), `minutos-desde-medianoche` y `hora-siguiente` (la hora un
minuto después), usando solo el constructor y los selectores. Después, escribir el constructor y los
selectores de otra representación, que guarda solo los minutos desde la medianoche:
`crea-hora-b`, `hora-b-horas`, `hora-b-minutos` y `hora-b-tarde?`. Verificar prueba las funciones de
la primera parte con las dos representaciones.

<small>Fuentes: 61A-MT1-1.P7a, 61A-MT1-1.P7b, 61A-MT1-1.P7c, HtDP2e-ej-77, HtDP2e-ej-81,
CS2500-S23-HW3-1, MIC-7.1.i, MIC-7.1.ii, MIC-7.1.iii, MIC-10.4.</small>
:::

[Solución del ejercicio 4-1-02](./soluciones-4-1.md#ejercicio-4-1-02)

## Variantes: un número o un error

Dividir por cero detiene el programa con un error. A veces conviene otra cosa: que la función
**devuelva** el error, como un dato, y que quien la llamó decida qué hacer. Entonces el resultado
puede ser de dos clases: un número, o un error. Un dato así tiene **variantes**, y cada variante es
un registro con su propia etiqueta.

::: ejemplo 4-1-numero-o-error el cociente que devuelve un número o un error
<small>Fuentes: ML-5-ej2, ML-5.10, ML-5.11, TFP-ej-tipos-de-datos, PLLC-ej-variantes,
MIC-ej-errores, MIC-ej-condicional-con-tipo, MIC-ej-numeros-con-tipo, MIC-5.1,
MIC-ej-ml-listas-y-tuplas, MIC-ej-ml-tipos-nuevos.</small>
:::

- **Dos variantes, dos registros.** Un resultado es `(numero 4)` o `(error division-por-cero)`.
  Cada variante tiene su constructor y su selector: `numero-valor` da el número, y `error-motivo`,
  un símbolo que dice qué pasó. El tipo de los dos, en las firmas, es `resultado`.
- **Un predicado por variante.** `numero?` y `error?` miran la etiqueta. Reciben un resultado, no
  cualquier dato: por eso no preguntan antes si es un par.
- **Una cláusula por variante.** `texto-de-resultado` tiene un `cond` con una pregunta por cada
  variante, y en cada cláusula usa los selectores de esa variante. Es la misma idea que la plantilla
  de una lista, que pregunta si es vacía o un par: una pregunta por cada forma del dato.
- **Buscar con un error como respuesta.** `raiz-entera` prueba los naturales desde 0, como las
  búsquedas de la sección 3.6: si encuentra un `k` cuyo cuadrado es `n`, devuelve el número; si el
  cuadrado se pasó, devuelve el error `no-es-cuadrado`. Un número negativo da otro error, con otro
  motivo.
- **Comparar dos resultados.** `mismo-resultado?` compara primero las variantes: dos números se
  comparan con `=`, dos errores por su motivo, y un número nunca es igual a un error. Con esta
  representación, `equal?` daría lo mismo mientras los números sean exactos: `(numero 4)` y
  `(numero 4.0)` son el mismo resultado para `=` y dos datos distintos para `equal?`.
  `mismo-resultado?` sigue valiendo, además, si la representación cambia.

Los errores como datos vuelven en el proyecto del capítulo 10, donde un evaluador responde
`(error variable-no-definida)` en lugar de detenerse.

::: haskell
En Haskell, un tipo con variantes se declara con `data`, con un constructor por variante. La
biblioteca ya trae los dos que sirven para «un valor o nada» y «un valor o un error»:

```haskell
data Maybe a    = Nothing | Just a
data Either e a = Left e  | Right a

cociente :: Int -> Int -> Either String Int
cociente _ 0 = Left "division-por-cero"
cociente a b = Right (a `div` b)

textoDeResultado :: Either String Int -> String
textoDeResultado (Left motivo) = "error: " ++ motivo
textoDeResultado (Right n)     = show n
```

`textoDeResultado` no necesita predicados ni selectores: cada ecuación tiene un **patrón** que dice
qué variante espera y nombra sus campos, y el compilador puede avisar si falta una variante. En OCaml,
un dialecto de ML, `Maybe` se llama `option`, con `None` y `Some`, y un tipo propio se declara
con `type`:

```ocaml
type resultado = Numero of int | Error of string
```
:::

Para probar una variante: escribir `numero-o-cero`, que devuelve el número de un resultado, o 0 si
es un error; agregar a `raiz-entera` el motivo `demasiado-grande` para los números mayores
que un millón.

## Un catálogo con tres clases de artículos

Una tienda vende películas, libros y discos. Un artículo es de una de las tres clases, y cada clase
tiene sus propios campos: la película dura unos minutos, el libro tiene autor y páginas, el disco
tiene pistas. Un par suelto, `("Viento sur" . 95)`, no dice si 95 son minutos o páginas; la
etiqueta, sí.

::: ejemplo 4-1-catalogo-etiquetado operaciones genéricas que despachan con case
<small>Fuentes: CA-ej-catalogo-etiquetado, L10-ej4, L10-ej5, L10-ej10, L10-ej12, ML-5.15,
C211-24-Lec10, TSPL-12.1.4, DP-Q3.1-5, DP-4.1-7, MIC-ej-objetos-con-tipo,
MIC-ej-booleanos-con-tipo.</small>
:::

- **La etiqueta, con su selector.** `etiqueta` es el único `car` que se aplica a un artículo
  cualquiera. Los predicados `pelicula?`, `libro?` y `disco?` la usan.
- **Cada variante, a su manera.** Las tres variantes son registros completos, cada uno con su
  constructor y sus selectores. El disco guarda el precio primero y el título después: los campos de
  una variante no tienen por qué estar en el mismo lugar que los de otra.
- **Operaciones genéricas.** `titulo`, `precio` y `descripcion` sirven para cualquier artículo:
  preguntan la etiqueta y **despachan**, con `case`, al selector de la variante que corresponde. Las
  etiquetas van entre paréntesis en cada cláusula de `case` y sin comilla, como en la sección 1.6.
  Quien llama a `precio` no necesita saber de qué clase es el artículo.
- **Por qué no un solo selector.** Si `precio` fuera `cadddr` para todos, el libro daría sus
  páginas y el disco sus pistas, porque guardan el precio en otro lugar. El despacho deja que cada variante elija su
  representación.
- **Un catálogo es una lista.** `precio-total` es el molde «acumular» de la sección 3.4, y
  `titulos-de-peliculas`, el molde «filtrar» de la sección 3.5 con un predicado de variante. Los
  artículos de la lista están mezclados, y las genéricas atienden a cada uno.

Esta manera de organizar el programa tiene un costo y una ventaja. Agregar una operación nueva,
como `precio-con-descuento`, es escribir una función con tres cláusulas, sin tocar nada más.
Agregar una variante nueva, como las revistas, obliga a agregar una cláusula a **cada** operación
genérica. La Parte III presenta otras organizaciones, en las que la operación de cada variante se
busca en una tabla.

::: haskell
Un `data` con varios constructores, cada uno con sus campos, es una suma de productos, con los
nombres de MacLennan: cada constructor con sus campos es el **producto directo** de los tipos de
esos campos, como un registro, y el tipo entero, la **suma directa** (o unión discriminada) de sus
variantes. Los campos pueden tener nombre, y entonces Haskell escribe los selectores:

```haskell
data Articulo
  = Pelicula { titulo :: String, minutos :: Int, precio :: Int }
  | Libro    { titulo :: String, autor :: String, paginas :: Int, precio :: Int }
  | Disco    { precio :: Int, titulo :: String, pistas :: Int }

descripcion :: Articulo -> String
descripcion (Pelicula _ m _) = "película de " ++ show m ++ " minutos"
descripcion (Libro _ a p _)  = "libro de " ++ a ++ ", " ++ show p ++ " páginas"
descripcion (Disco _ _ n)    = "disco de " ++ show n ++ " pistas"
```

El despacho por etiqueta es la coincidencia de patrones: cada ecuación atiende una variante. Una
tupla, como `(3, 4)`, es un registro sin etiqueta ni nombres de campos, como el `crea-par` del
texto. El tipo de una tupla fija el tipo de cada componente, y eso tiene un precio: en Haskell no se
puede escribir una función que devuelva la primera o la segunda componente de `(3, "tres")` según un
número que recibe, porque su resultado no tendría un tipo. En Scheme esa función existe, y el
problema aparece, si aparece, cuando se ejecuta.
:::

Para probar una variante: escribir `precio-con-descuento`, que descuenta el 10 % a los libros y nada
a los demás; agregar una cuarta variante, la revista, con su número, y contar cuántas funciones hubo
que tocar.

El otro ejercicio ★ de la sección junta registros, variantes y la regla de oro:

::: ejercicio 4-1-01 Figuras
★ **(2)** Una figura es un círculo, `(circulo centro radio)`, o un rectángulo de lados paralelos a
los ejes, `(rectangulo esquina ancho alto)`, con la esquina de abajo a la izquierda; el centro y la
esquina son puntos. Sus constructores, selectores y predicados ya están escritos. Escribir
`perimetro`, `area`, `contiene?` (si un punto está dentro de la figura o en su borde) y `trasladada`
(la figura movida `dx` a la derecha y `dy` hacia arriba), sin `car` ni `cdr` sobre una figura o un
punto fuera de los selectores.

<small>Fuentes: COMP210-S03-HW2-3, CA-9.19, HtDP1e-ext-2, HtDP1e-ext-4, DP-ej-choque,
MIC-ej-selectores.</small>
:::

[Solución del ejercicio 4-1-01](./soluciones-4-1.md#ejercicio-4-1-01)

## Tipos que se contienen a sí mismos

Una lista de números es `'()`, o un par con un número y **otra lista de números**. La definición
nombra al tipo que está definiendo: es un **tipo recursivo**. Tiene dos variantes, la vacía y el
par, y la segunda contiene un valor del mismo tipo. La plantilla de la sección 3.1 salía de ahí: una
pregunta por variante, y una llamada recursiva donde la definición nombra otra vez a la lista. Con
registros y variantes se escriben otros tipos recursivos, y su plantilla sale de la misma manera.

::: ejemplo 4-1-tipos-recursivos cajas dentro de cajas, y circuitos de resistencias
<small>Fuentes: ML-5-ej3, ML-5.20, 61A-LIB-resist, DP-Q3.1-3, DP-Q3.3-1,
PLLC-ej-condicionales-y-pares-tipados, PLLC-ej-tipos-recursivos.</small>
:::

- **La lista, otra vez.** `suma` pregunta por las dos variantes con su nombre: `null?` para la
  vacía y `pair?` para el par. El `else` de siempre dice lo mismo, porque una lista no tiene una
  tercera forma.
- **Cajas dentro de cajas.** Un envuelto es un número, o una caja con otro envuelto adentro. Sus
  valores típicos son `7`, `(caja 7)`, `(caja (caja 7))`: uno por cada manera de construirlo, y
  cada uno arma el siguiente. `capas` y `desenvuelto` tienen una cláusula por variante, y la llamada
  recursiva va donde la definición nombra otra vez al tipo: en el contenido de la caja.
- **La traza.** `(capas (crea-caja (crea-caja 7)))` es `(+ 1 (capas (crea-caja 7)))`, que es
  `(+ 1 (+ 1 (capas 7)))`, que es `(+ 1 (+ 1 0))`, o 2. Cada caja abierta suma uno, como cada `cdr`
  sumaba uno en `largo`.
- **Dos partes del mismo tipo.** Un circuito es una resistencia sola, que se escribe con su valor
  en ohmios, o dos circuitos conectados en serie o en paralelo. Las variantes `serie` y `paralelo`
  contienen **dos** circuitos cada una, y por eso `resistencia-total` hace **dos** llamadas
  recursivas, una por cada parte. En serie, las resistencias se suman; en paralelo, la total es el
  producto sobre la suma: 6 y 3 en paralelo dan 18/9, o 2.
- **Selectores compartidos.** `serie` y `paralelo` tienen la misma forma, y comparten
  `primera-parte` y `segunda-parte`. `resistores` no distingue entre las dos: le basta saber si el
  circuito es un número o no.

La placa del ejemplo, `(serie 10 (paralelo 6 3))`, se dibuja así: cada variante compuesta es un
nodo, y sus dos partes cuelgan de él.

```dot
digraph {
  node [shape=box, fontsize=11]
  s [label="serie"]
  r10 [label="10", shape=ellipse]
  p [label="paralelo"]
  r6 [label="6", shape=ellipse]
  r3 [label="3", shape=ellipse]
  s -> r10
  s -> p
  p -> r6
  p -> r3
}
```

Es un **árbol**: las resistencias son las hojas, y `resistencia-total` calcula el valor de cada nodo
a partir del de sus dos hijos. La sección 4.2 estudia los árboles binarios, cuyos nodos tienen un
valor y dos subárboles, con esta misma plantilla:

::: plantilla Recursión sobre un tipo con variantes
```scheme sin-ejecutar
(define (f c)
  (cond ((variante-simple? c) ...)
        ((variante-compuesta? c)
         (... (f (primera-parte c)) ... (f (segunda-parte c)) ...))))
```

- Una cláusula por cada variante de la definición del tipo.
- Una llamada recursiva por cada campo que es del mismo tipo; los demás campos se usan con su
  selector, sin recurrir.
:::

::: tip Reglas de la recursión
Las de la sección 3.5, con tres cambios y una regla nueva:

1. **Una pregunta por cada variante del dato.** Una lista es `'()` o un par; un circuito es una
   resistencia, una serie o un paralelo.
2. **Una llamada recursiva por cada parte del mismo tipo**, que es más chica que el dato: el `cdr`
   de una lista, cada mitad de un circuito.
3. **El caso base devuelve el neutro de la combinación** cuando la variante base no lleva datos:
   0 para `+`, 1 para `*`, `'()` para `cons`. Cuando los lleva, como la resistencia sola de un
   circuito, devuelve lo que esa variante vale por sí misma.
4. **Para construir una lista, se describe su primer elemento típico** y se lo agrega con `cons`
   al resultado de la recursión natural.
5. **Los datos compuestos se usan a través de sus selectores**, y se construyen con su constructor.
   Es la regla de oro, y *The Little Schemer* también la tiene entre sus mandamientos.
:::

Para probar una variante: escribir `en-serie?`, que dice si un circuito no tiene ninguna conexión en
paralelo; predecir la resistencia total de tres resistencias de 9 ohmios en paralelo, armadas con dos
`crea-paralelo`.

## Lo que viene

La práctica tiene registros de todo tamaño: empleados, alumnos, ciudades, trenes, cartas y mazos,
canciones, pelotas en movimiento, un juego de invasores, racionales y polinomios. También más
representaciones intercambiables (un par ordenado, pares clave–valor, montones de hasta 99 fichas,
el texto de un editor, los naturales como listas), registros que guardan un total para no
recalcularlo, como el mazo de cartas que guarda su largo, y tipos con variantes, desde las luces de
un semáforo hasta las fechas.

La sección 4.2 aplica todo esto al primer tipo recursivo de dos partes que el curso estudia a fondo:
el árbol binario, con su constructor, sus selectores y su predicado.

Ejercicios de esta sección: [Práctica 4.1](./practica-4-1.md).
