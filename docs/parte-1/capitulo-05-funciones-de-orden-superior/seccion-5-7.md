---
prev:
  text: "5.6 Reducir y acumular"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-6
next:
  text: "5.8 Funcionales recursivos"
  link: /parte-1/capitulo-05-funciones-de-orden-superior/seccion-5-8
---

# 5.7 Funciones constantes, construcción condicional y datos hechos de funciones

Las secciones anteriores escribieron funciones que combinan funciones: `componer`, la construcción,
los plegados. En el camino aparecieron dos funciones muy chicas, siempre escritas con una `lambda` y
sin nombre: la que devuelve su argumento tal como llegó, `(lambda (x) x)`, y las que devuelven
siempre lo mismo, como `(lambda (x) 0)` o `(lambda (palabra) #t)`. Esta sección les da nombre, y
agrega una tercera: la **construcción condicional**, que hace con dos funciones lo que `if` hace con
dos valores.

La segunda mitad da vuelta la idea. Si una función es un valor como cualquier otro, un dato también
puede ser una función. Un conjunto puede ser su propia pregunta de pertenencia; una secuencia, un
procedimiento que responde preguntas; el estado del juego de la sección 4.1, un procedimiento que
dice cuántas fichas tiene cada montón. MacLennan sigue este camino en sus secciones 6.13, 6.14, 7.2 y 7.3,
y *Concrete Abstractions*, en su capítulo 9.

::: actividad Antes de empezar
¿Qué devuelven `((lambda (x) 0) 5)` y `((lambda (x) 0) 'sol)`? ¿Y `((lambda (x) 0) (car '()))`?
En la sección 3.8, un conjunto era una lista sin repetidos. ¿Cómo se guardaría así el conjunto de
todos los números pares? ¿Qué pregunta sí se le puede hacer a ese conjunto, aunque no se pueda
escribir la lista?
:::

## Funciones constantes y la identidad

Una función constante da siempre el mismo valor, reciba lo que reciba. Hay una para cada valor, así
que lo natural es una fábrica, como las de la sección 5.3: `constante` recibe el valor y devuelve la
función.

::: ejemplo 5-7-constante-e-identidad constante, identidad y sus usos
<small>Fuentes: ML-6-ej11, WFM-ej-largo-plegar, PLLC-ej-polimorfismo.</small>
:::

- **Dos funciones chicas.** `(constante k)` es `(lambda (x) k)`: el parámetro `x` está, pero el cuerpo
  no lo usa. Su firma, `a -> (b -> a)`, lo dice: el tipo `b` del argumento no aparece en el
  resultado, así que puede ser cualquiera. `identidad` devuelve lo que recibe, y su firma es
  `a -> a`. Las dos sirven para datos de cualquier tipo: son **polimórficas**, como `mapeo`.
- **El argumento se evalúa igual.** `((constante 7) (car '()))` es un error, aunque la función no
  mire su argumento. Scheme evalúa los argumentos antes de llamar a la función: es el orden
  aplicativo de la sección 2.2. El capítulo 6 muestra lenguajes que no lo hacen.
- **El largo como suma de unos.** MacLennan cuenta los elementos de una lista cambiando cada uno por
  un 1 y sumando: `(map (constante 1) l)` es una lista de unos del mismo largo que `l`, y
  `plegar-derecha` con `+` y 0 la suma. Con `componer` y una sección de la 5.3, el largo se escribe
  sin nombrar la lista: «la suma, después de cambiar cada elemento por 1».
- **Neutros que son funciones.** La sección 5.6 compuso una lista de funciones partiendo de
  `(lambda (x) x)`: ahora es `identidad`, el neutro de `componer`, como 0 lo es de la suma. Sumar una
  lista de funciones con `(elevada +)`, del ejercicio 5-5-16, parte de la función que vale 0 en todas
  partes: `(constante 0)`.
- **Predicados constantes.** `(constante #t)` deja pasar a todos por `filtrar`, y `(constante #f)`, a
  ninguno. Es el predicado que usaba el ejercicio 5-6-24 para indexar todas las palabras. Y cuando
  una lista ya es de booleanos, la pregunta que se le hace a cada uno es `identidad`, como en la
  solución del ejercicio 5-4-06.
- **Componer con una constante.** Si la constante va a la derecha, la otra función recibe siempre el
  mismo valor: `(componer sucesor (constante 3))` vale 4 en todas partes, es `(constante 4)`. Si va a
  la izquierda, el resultado es 3 en todas partes, mientras la de la derecha no falle. El ejercicio
  5-7-13 estudia estas leyes.

Para probar una variante: cambiar cada elemento de `'(a b c)` por 9, con `map` y `(constante 9)`; el largo
de una lista de listas contando solo las vacías (¿qué cambia en lugar de `(constante 1)`?); el valor
de `((compuesta (list identidad identidad)) 'x)`.

## La construcción condicional

MacLennan llega a la construcción condicional desde un problema concreto: contar cuántas veces aparece
cada palabra de una lista en un texto. Al leer una palabra, la tabla de cuentas cambia en un solo
lugar. A cada par de la tabla le pasa una de dos cosas: si es el de la palabra leída, cuenta uno más;
si no, queda igual. Elegir entre dos funciones según una pregunta es tan común que merece su propia
función de orden superior.

::: ejemplo 5-7-construccion-condicional condicional, el reemplazo y la tabla de frecuencias
<small>Fuentes: ML-6-ej12, PLLC-ej-tipos-de-funcion, PLLC-ej-inferencia, MIC-ej-ml-polimorfismo.</small>
:::

- **El `if` de las funciones.** `(condicional p f g)` devuelve la función que, para cada `x`, pregunta
  `(p x)` y da `(f x)` o `(g x)`. La firma `(a -> booleano) (a -> b) (a -> b) -> (a -> b)` pide que
  `f` y `g` reciban lo mismo que `p` y devuelvan lo mismo entre ellas: cualquiera de las dos puede ser
  la que responda. MacLennan la dibuja como un flujo de datos en el que el predicado elige el camino:

  ```dot
  digraph {
    node [fontsize=11]
    x [label="x", shape=plaintext]
    p [label="p", shape=diamond]
    f [label="f", shape=box]
    g [label="g", shape=box]
    r [label="(f x) o (g x)", shape=plaintext]
    x -> p
    x -> f
    x -> g
    p -> f [style=dashed, label="#t"]
    p -> g [style=dashed, label="#f"]
    f -> r
    g -> r
  }
  ```

- **Funciones definidas sin nombrar su argumento.** `absoluto` cambia de signo a los negativos y deja
  a los demás con `identidad`. `paso-de-collatz` toma la mitad de un par, y el triple más uno de un
  impar. Las dos se definen con `define` y sin paréntesis alrededor del nombre, como las
  composiciones de la sección 5.5: el valor que se nombra es una función.
- **Reemplazar sin recursión.** Cambiar cada `gato` por `perro` es un `map` con tres piezas: la
  pregunta `(igual-a 'gato)` de la sección 5.3, la constante `(constante 'perro)` para los que cumplen
  y `identidad` para los demás. `reemplazado` les pone nombre a los dos datos. Los reemplazos del
  ejercicio 3-9-27, con una tabla de cambios, se escriben así en el ejercicio 5-7-10.
- **La tabla en cero.** La tabla empieza con cada palabra de la lista junto a un 0: un `map` que arma
  pares.
- **Una palabra leída.** `tabla-anotada` hace el `map` de una construcción condicional sobre la tabla.
  La pregunta es si el par es el de la palabra; la función de la rama verdadera arma el mismo par con
  la cantidad aumentada en uno, y la de la falsa es `identidad`. MacLennan escribe esa función de la
  rama verdadera como $I \times [1+]$: la identidad en la primera componente del par y el sucesor en
  la segunda. Una palabra que no está en la lista no cambia ningún par.
- **El texto entero.** Leer todo el texto es aplicar `tabla-anotada` una vez por palabra, cada vez
  sobre la tabla que dejó la anterior: un plegado por la izquierda de la sección 5.6, con la tabla en
  cero como valor de partida. Aquí la dirección no cambia el resultado, porque sumar uno en un orden o
  en otro da las mismas cuentas; la izquierda es el orden en que se lee. El ejercicio 5-7-09 completa
  otra tabla así.

Para probar una variante: un `paso-de-collatz` que deje el 1 como está (¿qué tercera pieza hace
falta?); `reemplazado` aplicado a una lista de números con `0` como viejo; la tabla de frecuencias de
las letras de `(string->list "banana")` respecto de `'(#\a #\n)`.

Con varias preguntas, las construcciones condicionales se encadenan: la rama falsa de una puede ser
otra construcción condicional. Un parcial de la cátedra pide justamente eso.

::: ejercicio 5-7-01 mapeo-condicional
★ **(2)** La cátedra llama `map-condicional` a esta función; aquí se nombra por lo que devuelve. Una
**regla** es un par `(condicion . funcion)`. Escribir `mapeo-condicional`, que recibe una lista de
reglas y devuelve una función que recibe una lista. Esa función transforma cada elemento con la
función de la **primera** regla cuya condición cumple; si no cumple ninguna, el elemento queda igual.
Con las reglas `(list (cons negative? -) (cons even? (lambda (n) (quotient n 2))))`, la lista
`(-3 8 5 -4 6)` da `(3 4 5 4 3)`: el −4 cumple las dos condiciones, y gana la primera. El bloque trae
`constante`, `identidad`, `condicional` y `primero-que-cumple`, del ejercicio 5-4-09. Verificar
aplica la función que devuelve `mapeo-condicional` con distintas reglas, en distinto orden, sin
reglas, y guarda dos de las funciones devueltas a la vez, para comprobar que cada una conserva sus
datos.

<small>Fuentes: FRSF-parcial-1C2024-map-condicional.</small>
:::

[Solución del ejercicio 5-7-01](./soluciones-5-7.md#ejercicio-5-7-01)

## Conjuntos como predicados

La sección 3.8 guardó un conjunto como la lista de sus elementos. Así no se puede guardar el conjunto
de los números pares, que es infinito. Pero de un conjunto casi siempre se quiere saber una sola cosa:
si un valor le pertenece. MacLennan propone guardar justamente esa pregunta. Un conjunto se
representa por su **función característica**, el predicado que da `#t` para sus elementos y `#f` para
lo demás: el conjunto de los pares es `even?`.

::: ejemplo 5-7-conjuntos-como-predicados conjuntos y figuras como predicados
<small>Fuentes: ML-7-ej1, HtDP2e-mp-17.5.</small>
:::

- **La misma interfaz, otra representación.** `pertenece?` recibe el valor y el conjunto, en el mismo
  orden que en la sección 3.8, pero ahora solo aplica el conjunto al valor. Es lo que hizo la sección
  4.1 con el estado del juego: las funciones que usan la interfaz no se enteran del cambio.
- **Los conjuntos extremos son constantes.** El vacío no tiene a nadie: es `(constante #f)`. El
  universal tiene a todos: `(constante #t)`.
- **Agregar es una construcción condicional.** El conjunto con `x` agregado responde «sí» si se le
  pregunta por `x`, y si no, lo que responda el conjunto de antes. Es
  `(condicional (igual-a x) (constante #t) c)`: las tres funciones de esta sección juntas.
- **Las operaciones juntan respuestas.** Un valor está en la unión si está en uno o en el otro; en la
  intersección, si está en los dos; en el complemento, si no está. Cada operación devuelve un
  predicado nuevo que pasa la pregunta a los conjuntos que recibió y junta las respuestas con `or`,
  `and` o `not`. MacLennan lo escribe $x \in S \cap T \iff x \in S \wedge x \in T$, y la definición
  es esa misma ecuación. `complemento` es el del ejercicio 5-5-08: el complemento de un predicado es
  el de su conjunto. `and` y `or` no se pueden pasar como argumento (sección 5.6), así que la unión
  no es `(elevada or)`, con `elevada` del ejercicio 5-5-16: cada operación lleva su `lambda`.
- **Conjuntos infinitos.** El de los positivos múltiplos de 3, que en matemática se escribe
  $\{n \in \mathbb{Z} \mid n > 0 \wedge n \bmod 3 = 0\}$, es la intersección de `positive?` con
  `multiplo-de-3?`. La lista de la sección 3.8 no podía guardarlo.
- **Figuras del plano.** *How to Design Programs* representa una figura por la pregunta «¿este punto
  está adentro?». `circulo` y `rectangulo` son fábricas de esos predicados, con los puntos de la
  sección 4.1. Como son conjuntos, se combinan con las mismas operaciones: `carro` es la unión de una
  rueda y una tabla, y una arandela es un círculo menos otro más chico.

Esta representación gana conjuntos infinitos, y pierde otras cosas:

| Operación | Con listas (3.8) | Con predicados |
|---|---|---|
| Preguntar si un valor pertenece | sí | sí |
| Unión, intersección, diferencia | sí | sí |
| Complemento y conjunto universal | no: serían infinitos | sí |
| Listar los elementos o contarlos | sí | no |
| Saber si dos conjuntos son iguales | sí | no |

Un predicado se puede aplicar, pero no mirar por dentro. Para listar sus elementos habría que
probarlo con todos los valores posibles, y son infinitos; lo que sí se puede es filtrar una lista de
candidatos, como hace el `map` del ejemplo. Saber si dos conjuntos son iguales es peor todavía:
`vacio` y `(interseccion even? odd?)` son el mismo conjunto, pero son dos predicados escritos de
maneras distintas. MacLennan distingue la **intensión** de una descripción (cómo está escrita, qué
pregunta hace) de su **extensión** (qué elementos tiene). Comparar intensiones es fácil y no sirve;
comparar extensiones sirve, y en general ningún programa puede hacerlo: es el teorema de Rice, de la
teoría de la computación, que MacLennan cita y que este curso no demuestra.

### Los conjuntos que no se contienen

Si los conjuntos son funciones, un conjunto se puede aplicar a sí mismo: preguntar si se pertenece.
MacLennan define, con esta representación, el conjunto de los conjuntos que **no** se pertenecen:

```scheme sin-ejecutar
(define (pertenece? x c)
  (c x))

(define no-se-contienen
  (lambda (c) (not (pertenece? c c))))

(pertenece? no-se-contienen no-se-contienen)   ; no termina
```

Para saber si `no-se-contienen` se pertenece hay que saber si se pertenece, negado: la cuenta pide su
propio resultado y queda esperando para siempre, con un `not` más en cada vuelta. Por eso el bloque no
se ejecuta. Bertrand Russell encontró esta pregunta en 1901, y con ella una contradicción en la
teoría de conjuntos de su época: si el conjunto se contiene, no se contiene, y si no se contiene, se
contiene. Con conjuntos que son programas, la contradicción se vuelve un cálculo que no termina: la
pregunta no tiene respuesta, ni verdadera ni falsa. El ejercicio 5-7-15 predice qué pasa con este
conjunto y con su pareja, el de los conjuntos que sí se contienen.

## Datos que responden mensajes

La sección 2.7 armó un par con procedimientos: `(par a b)` era un procedimiento que, preguntado con
`#t`, daba `a`, y con `#f`, daba `b` (ejercicio 2-7-02). La misma idea alcanza para datos más grandes.
*Concrete Abstractions* guarda una secuencia de enteros consecutivos sin guardar sus números: le
alcanza con los dos extremos y un procedimiento que responde preguntas sobre ellos. La del ejemplo
va del 7 al 250, y no guarda los 244.

::: ejemplo 5-7-secuencias-por-mensajes secuencias por mensajes y el estado del juego
<small>Fuentes: CA-ej-secuencia-por-mensajes, CA-ej-lista-a-secuencia, CA-ej-nim-procedimental.</small>
:::

- **Un mensaje es un símbolo.** `secuencia-entre` devuelve un procedimiento de un argumento, el
  **mensaje**: `vacia?`, `primero`, `resto` o `largo`. Un `case`, como el despacho por etiqueta de la
  sección 4.1, elige la respuesta. Los elementos no están guardados en ningún lado: se calculan cuando
  se preguntan. Un mensaje que la secuencia no entiende devuelve el símbolo `mensaje-desconocido`, en
  lugar de detener el programa con un error.
- **El resto es otra secuencia.** Preguntarle `resto` a una secuencia no la cambia: devuelve una
  secuencia nueva, que empieza uno más adelante. Esta forma de programar se llama **paso de
  mensajes**, y es la base de los objetos de lenguajes como Smalltalk. Aquí los objetos no tienen
  estado: responden siempre lo mismo a la misma pregunta.
- **La interfaz esconde los mensajes.** `secuencia-primero` y sus compañeros son los selectores de la
  sección 4.1: quien usa secuencias llama a funciones y no escribe mensajes. `suma-de-secuencia` está
  escrita solo con ellos.
- **Dos representaciones conviven.** `secuencia-de-lista` envuelve una lista y le pasa cada mensaje a
  la primitiva que corresponde: `null?`, `car`, `cdr`, `length`. `suma-de-secuencia` no sabe cuál de
  las dos recibe, y no hace falta: cada secuencia sabe responder por sí misma. En la sección 4.1 había
  que elegir una representación para todo el programa; aquí cada dato trae la suya.
- **El estado del juego como procedimiento.** La sección 4.1 guardó el estado de dos montones como un
  número de dos cifras, como $2^a 3^b$ y como un par. *Concrete Abstractions* agrega esta otra
  manera: `crea-estado` devuelve un procedimiento que, preguntado por el montón 1, da sus fichas, y
  preguntado por el 2, las del otro. `fichas-en` solo lo aplica. Las dos ecuaciones que los unen,
  `(fichas-en (crea-estado n m) 1) = n` y `(fichas-en (crea-estado n m) 2) = m`, se comprueban por
  sustitución. Todo lo demás, las estrategias y la partida de la sección 5.1 incluidas, funciona sin
  cambios: un estado es lo que `crea-estado` crea y `fichas-en` entiende.
- **Lo que no se ve.** Un procedimiento no se escribe por dentro: Hoot muestra `#<procedure>`, y
  Racket, `#<procedure>` con un nombre. Por eso el ejemplo le pregunta a cada estado de la partida
  sus fichas, para verlos.

La práctica sigue por los dos lados: usar la interfaz de las secuencias y agregarles mensajes
(ejercicios 5-7-08 y 5-7-16), y un registro de horario hecho de procedimientos, con el que las pruebas
de un registro de la sección 4.1 pasan sin cambios (ejercicio 5-7-17). Las imágenes que se dibujan,
de los ejercicios 5-5-27 y 5-5-28, ya eran procedimientos que reciben mensajes.

::: haskell
Haskell trae `const` e `id` en su biblioteca estándar, y el largo de MacLennan se escribe igual:

```haskell
const :: a -> b -> a
const k _ = k

id :: a -> a
id x = x

largo :: [a] -> Int
largo = sum . map (const 1)
```

Como Haskell es perezoso (capítulo 6), `const 7 undefined` da 7: el argumento que no se usa no se
evalúa. En Scheme, `((constante 7) (car '()))` es un error.

Para elegir entre dos casos, Haskell tiene `if` y las **guardas**, una lista de condiciones como las
cláusulas de `cond`:

```haskell
pasoDeCollatz :: Int -> Int
pasoDeCollatz n
  | even n    = n `div` 2
  | otherwise = 3 * n + 1

condicional :: (a -> Bool) -> (a -> b) -> (a -> b) -> (a -> b)
condicional p f g x = if p x then f x else g x
```

Las guardas son sintaxis; `condicional` es una función, y se puede pasar o guardar en una lista. Un
conjunto como predicado es un sinónimo de tipo: `type Conjunto a = a -> Bool`. El de los conjuntos
que no se contienen, `\c -> not (c c)`, ni siquiera se acepta: `c` tendría que ser una función que
se recibe a sí misma, y su tipo sería infinito. Russell evitó su paradoja con una teoría de tipos que
prohíbe justamente eso.

Los valores con una etiqueta entre dos, como los de la sección 4.1, son el tipo `Either`, y `either`
aplica una de dos funciones según la etiqueta (ejercicio 5-7-14):

```haskell
data Either a b = Left a | Right b

either :: (a -> c) -> (b -> c) -> Either a b -> c
sinEtiqueta :: Either a a -> a
sinEtiqueta = either id id   -- quita la etiqueta
```

En Standard ML no hace falta escribir los tipos: el compilador los **infiere**. Para `constante`, deduce que el
argumento y el resultado son del mismo tipo, cualquiera, y que el otro argumento puede ser de otro:

```ocaml
fun constante k = fn _ => k;
(* val constante = fn : 'a -> 'b -> 'a *)
```

`'a` y `'b` son variables de tipo, como `a` y `b` en las firmas del curso.
:::

## Lo que viene

La práctica empieza escribiendo `constante` y `condicional` y usándolas con registros de empleados,
textos y notas; sigue con las leyes de las funciones constantes, los conjuntos como predicados (el
producto cartesiano, las figuras, los conjuntos cofinitos y el de los que no se contienen), la tabla de
frecuencias, los reemplazos y `filtrar` hechos con construcciones condicionales, los valores
etiquetados, y las secuencias y los registros que responden mensajes.

La sección 5.8 escribe funcionales que se definen por recursión, como la función que aplica otra
`n` veces: su caso base es `identidad`.

Ejercicios de esta sección: [Práctica 5.7](./practica-5-7.md).
