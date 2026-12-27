---
prev:
  text: "Capítulo 3 — Recursión sobre secuencias, conjuntos y funciones finitas"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/
next:
  text: "3.2 Seleccionar elementos"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-2
---

# 3.1 Listas como secuencias

Una **secuencia** es una colección de valores en un orden: el primero, el segundo, y así hasta el
último. La de los días de la semana tiene siete; la de los puntajes de un examen, tantos como
ejercicios; la de las compras pendientes, cada vez menos. En Scheme, las secuencias son **listas**,
y el capítulo 1 ya las usó mucho. Esta sección las mira como un **dato que se construye**, igual que
la sección 2.5 miró los números naturales, y saca de esa construcción tres cosas: las leyes de sus
operaciones, una plantilla para recorrerlas, y una primera clasificación de las recursiones que se
escriben con ella.

::: actividad Antes de las reglas
Predecir, sin ejecutar nada, qué responde el intérprete a cada una de estas expresiones, y anotar la
respuesta. Después ejecutarlas en un bloque y comparar:

```scheme
(car '((a b) c))
(cdr '(a))
(cons 'a '(b c))
(cons '(a) '(b c))
(cons 'a 'b)
(null? (cdr '(a)))
```

Señalar las respuestas que no coincidieron con la predicción, y cuáles no se podían predecir con lo
que dice la sección 1.3. Las reglas que explican las seis llegan más abajo, después de los ejemplos.
:::

## Una lista es vacía o un par

Una lista de compras se va tachando de a un ítem. Antes de salir de compras dice yerba, pan y queso; con
la yerba en la bolsa queda pan y queso; después, solo queso; y al final, nada. Lo que queda después de
tachar el primer ítem **también es una lista de compras**, más corta. Mirada así, una lista es una de
dos cosas:

- la **lista vacía**, que no tiene ningún ítem, o
- un **primer elemento** seguido de **otra lista**, el resto.

La segunda cláusula usa la palabra que está definiendo: la definición es **recursiva**, como la del
natural, que es el cero o el sucesor de otro natural. En Scheme, la vacía es `'()`, y «un elemento
seguido de una lista» es un par armado con `cons`, cuyo `car` es el elemento y cuyo `cdr` es la
lista del resto.

::: ejemplo 3-1-que-es-una-lista una lista de compras
<small>Fuentes: CA-ej-two-part-list-viewpoint, CHI-RAM-1, CS2500-S23-Lab5-1, CS2500-S23-Lab5-mp1,
MK-L-1..14; C211-24-Lec12 como clase complementaria.</small>
:::

- **La definición de datos.** El comentario del archivo la escribe de dos maneras. En prosa, como en
  la receta de diseño de la sección 2.8: «una lista de símbolos es `'()`, o `(cons s l)`, donde `s`
  es un símbolo y `l` es una lista de símbolos». Y como **gramática**, con una regla por cláusula; las reglas
  se separan con `|`, que se lee «o»:

  ```text
  <lista> ::= ()
           |  (cons <elemento> <lista>)
  ```

  Toda lista se obtiene aplicando la segunda regla cero o más veces y la primera exactamente una
  vez: la vacía es el resto del último elemento.
- **Tachar es tomar el `cdr`.** `compras` vale `(yerba pan queso)`. Su `car` es el ítem de arriba,
  `yerba`, y su `cdr` es lo que queda, `(pan queso)`. Tres `cdr` seguidos llegan a `()`, y
  `null?` lo confirma. Cada resto es una lista: `list?` (sección 1.3) responde `#t` para `(pan
  queso)` y también para `()`.
- **La lista entera, con las dos cláusulas.** `(cons 'yerba (cons 'pan (cons 'queso '())))` es la
  misma lista: tres veces la segunda cláusula y una vez la primera. `equal?` da `#t`. La notación
  `'(yerba pan queso)` es una abreviatura de esa cadena de `cons`.
- **Por qué hace falta.** Una tarea tiene una cantidad de ejercicios que no se conoce de antemano: Ana
  entregó tres, Luis cinco y Eva ninguno. Un par guarda siempre **dos** valores: `dos-puntajes`
  sirve para exactamente dos ejercicios, y no es una lista (`list?` da `#f`, porque su `cdr`, 10, no
  es una lista). Una lista guarda los que haya, y `length` dice cuántos son: 3, 5 y 0.

La lista de puntajes de Ana, dibujada con la convención de la sección 1.3: cada `cons` es una caja,
el `car` a la izquierda y el `cdr` a la derecha, y el último `cdr` señala la lista vacía con el
símbolo ⏚:

```dot cajas
digraph {
  { rank=same; p1 p2 p3 }
  ana [shape=plaintext, label="puntajes-de-ana"]
  p1 [label="<car> 8|<cdr> "]
  p2 [label="<car> 10|<cdr> "]
  p3 [label="<car> 7|<cdr> ⏚"]
  ana -> p1 [dir=forward]
  p1:cdr:c -> p2
  p2:cdr:c -> p3
}
```

Cada flecha de un `cdr` llega al principio de otra lista: `(10 7)`, `(7)` y, en el último par, `()`.
Tachar un ítem es seguir una flecha.

Para probar una variante: agregar a `compras` un ítem al principio, con `cons`, y ver que los tres
`cdr` ya no llegan a `()`; preguntar `(list? (cons 8 '(10)))` y `(list? (cons 8 10))`, y explicar la
diferencia con la definición.

::: haskell
Haskell y ML separan los dos casos con tipos distintos. Una **tupla** guarda una cantidad fija de
valores, que pueden ser de tipos distintos; una **lista** guarda cualquier cantidad, todos del mismo
tipo:

```haskell
dosPuntajes :: (Int, Int)
dosPuntajes = (8, 10)

puntajesDeLuis :: [Int]
puntajesDeLuis = [9, 6, 10, 10, 5]
```

El tipo `[Int]` se lee «lista de enteros», y su definición es la de esta sección: la vacía, `[]`, o
un elemento antepuesto con `:` a otra lista. Los corchetes son una abreviatura: `[9, 6, 10]` es
`9 : (6 : (10 : []))`, como `'(9 6 10)` es una cadena de `cons`. En ML el constructor se escribe
`::`. Que los elementos sean de un solo tipo es una diferencia con Scheme: `[8, "ocho"]` no
compila, mientras que `'(8 "ocho")` es una lista válida, de dos elementos de tipos distintos.
:::

## Cinco operaciones y sus leyes

MacLennan describe una secuencia con **cinco operaciones**: dos **constructores**, la secuencia
vacía y anteponer un elemento; dos **selectores**, el primero y el resto; y un **discriminador**,
la pregunta de si una secuencia es vacía. En Scheme son `'()`, `cons`, `car`, `cdr` y `null?`. Lo que importa de ellas no es cómo guarda el intérprete una lista,
sino cómo se comportan juntas, y eso lo dicen unas **leyes**, como las de los pares de la sección 2.7.

::: actividad Una predicción por ley
Antes de ver el ejemplo, completar cada frase con una expresión, y comprobarla después en el bloque:
el primero de lo que resulta de anteponer `x` a una lista es…; el resto de anteponer `x` a `l`
es…; ¿es vacía la lista que resulta de anteponer algo? ¿Qué pasa si a `cons` se le da como segundo
argumento algo que no es una lista? ¿Y si se le pregunta `null?` a un número?
:::

::: ejemplo 3-1-leyes las cinco operaciones y sus leyes
<small>Fuentes: ML-2-ej3, ML-2-ej4, TLS-ley-car, TLS-ley-cdr, TLS-ley-cons, TLS-ley-null,
TLS-ley-eq, L5-ej11, CS2500-S23-Lab5-mp2, FT96-PS3-T, RFSE-ej-primitivas, ML-2.19; C211-24-Lec14
como clase complementaria.</small>
:::

- **Otros nombres, la misma interfaz.** `vacia`, `anteponer`, `primero`, `resto` y `vacia?` son las
  primitivas con nombres que dicen qué hacen. Cada `define` de una función solo llama a la primitiva:
  `(anteponer x l)` vale lo mismo que `(cons x l)`. Los nombres sirven para leer las leyes como lo
  que son, propiedades de una secuencia, y para ver que **cualquier otra cosa** que las cumpla
  serviría igual. Las firmas usan la variable de tipo `a` (sección 2.8): una lista de cualquier
  cosa.
- **Las leyes, como contratos.**

  ```scheme sin-ejecutar
  (primero (anteponer x l)) = x
  (resto (anteponer x l))   = l
  (vacia? vacia)            = #t
  (vacia? (anteponer x l))  = #f
  ```

  Las cuatro se comprueban en el archivo con `frutas`, que vale `(mora pera)`: anteponer `kiwi` y
  tomar el primero devuelve `kiwi`; tomar el resto devuelve `frutas` tal como estaba. La quinta
  forma va al revés: una lista **no vacía** se rearma con su primero y su resto. Es la ley del
  rearmado de la sección 2.7, con la condición de siempre: con la vacía no vale, porque `primero` y
  `resto` no tienen valor.
- **`segundo`, por composición.** El segundo elemento es el primero del resto. La precondición lo
  dice: la lista tiene que tener por lo menos dos elementos. `(segundo frutas)` vale `pera`.
- **Lo que agrega R5RS.** *The Little Schemer* enuncia las leyes para **listas**: `car` y `cdr`
  solo para listas no vacías, `cons` con una lista como segundo argumento, `null?` solo para
  listas, `eq?` solo para átomos que no son números. Así se razona mejor, pero Scheme es más
  permisivo, y el archivo lo muestra al lado de cada ley:

  | Ley, como contrato | Lo que dice R5RS |
  |---|---|
  | `cons` recibe un valor y una lista, y devuelve una lista | El segundo argumento puede ser cualquier valor: `(cons 'mora 'pera)` vale `(mora . pera)`, un par con punto (sección 1.3), que no es una lista |
  | `car` y `cdr` valen para listas no vacías | Valen para **cualquier par**: `(car '(mora . pera))` es `mora` y `(cdr '(mora . pera))` es `pera`, que no es una lista. Con `'()` son un error |
  | `null?` pregunta por una lista | Acepta **cualquier valor**, y responde `#t` solo para `'()`: `(null? 'mora)` y `(null? 0)` valen `#f` |
  | `eq?` compara dos átomos que no son números | Acepta cualquier valor, pero con números el informe no dice qué responde (R5RS, sección 6.1): para números se usa `eqv?` o `=`, y la sección 3.6 vuelve sobre las cuatro igualdades |

  Las leyes del contrato son las que se usan para razonar sobre listas, y el programa que las
  respeta se comporta igual en cualquier intérprete. Lo que agrega R5RS no las contradice: dice qué
  pasa **fuera** de su dominio.
- **Tres maneras de juntar dos listas.** Con `a` igual a `(1 2)` y `b` igual a `(3 4)`,
  `(append a b)` vale `(1 2 3 4)`: una lista con los elementos de las dos. `(cons a b)` vale
  `((1 2) 3 4)`: antepone la lista `a` **entera**, como un elemento, a `b`. Y `(list a b)` vale
  `((1 2) (3 4))`: una lista de dos elementos, cada uno una lista. La sección 3.3 escribe `append` a
  mano.
- **Otra representación, las mismas leyes.** Las últimas formas del archivo arman listas «a mano»,
  sin usar `cons` como constructor de listas: la vacía es el símbolo `nada`, y anteponer `x` a `l`
  arma la lista de tres elementos `(par x l)`. `otras-frutas` se escribe
  `(par mora (par pera nada))`, que no se parece a `(mora pera)`, pero las cuatro leyes dan lo
  mismo. Un programa escrito solo con `otro-anteponer`, `otro-primero`, `otro-resto` y
  `otra-vacia?` funcionaría con cualquiera de las dos representaciones: es el contrato de un tipo,
  de la sección 2.8.

Para probar una variante: escribir `tercero` con `primero` y `resto`, y aplicarlo a `frutas`, que
tiene dos elementos; escribir `otro-segundo` para la representación hecha a mano, y comprobar que da
`pera` con `otras-frutas`.

::: predecir 3-1-01 Las leyes, puestas a prueba
★ **(1)** Predecir el valor de cada expresión con las leyes de esta sección y lo que agrega R5RS.
Algunas respuestas son `error`. Después, elegir el nombre de una función que arma la lista de sus
dos argumentos, y la primitiva que hace lo mismo.

<small>Fuentes: HtDP2e-ej-136, ML-2.8, ML-2.9, ML-2.10, WFM-ej-tipo-lista, EAF-2.</small>
:::

[Solución del ejercicio 3-1-01](./soluciones-3-1.md#ejercicio-3-1-01)

## La plantilla y los moldes

La sección 2.5 sacó una plantilla de la definición de los naturales: una pregunta por el cero, y una
llamada con el predecesor. De la definición de las listas sale otra, del mismo modo, respondiendo
cuatro preguntas sobre el dato:

1. **¿Cuántos casos tiene la definición?** Dos: la vacía y un `cons`.
2. **¿Cómo se distinguen?** Con `null?`: si no es vacía, es un `cons`.
3. **¿Qué partes tiene cada caso?** La vacía, ninguna. Un `cons`, dos: el `car` y el `cdr`.
4. **¿Dónde la definición se nombra a sí misma?** En el `cdr`, que es otra lista. Ahí va la llamada
   recursiva.

::: plantilla Recursión sobre una lista
```scheme sin-ejecutar
(define (f l)
  (cond ((null? l) ...)
        (else (... (car l) ... (f (cdr l)) ...))))
```

- La primera cláusula es el **caso base**: el valor de `f` para la lista vacía, que se da sin ninguna
  llamada recursiva.
- La segunda es el **caso recursivo**: el valor de `f` para un `cons`, armado con el primer elemento,
  `(car l)`, y con el valor de `f` para el resto, `(f (cdr l))`.
- Lo que cambia de una función a otra son los `...`: qué vale para la vacía, y cómo se combina el
  primer elemento con lo que ya se calculó para el resto.
:::

La llamada `(f (cdr l))` se escribe **confiando** en que ya devuelve la respuesta correcta para el
resto, como en la sección 1.8: no hace falta seguirla para escribir la función. Cada llamada recibe
una lista más corta, así que la recursión llega a la vacía y termina.

::: ejemplo 3-1-plantilla tres funciones con la misma plantilla
<small>Fuentes: FRSF-rkt01, CS2500-S23-Lab5-mp3, PRE-4.3.1, TEC-EX-15+17, FRBA-M4b, FRM-TP5,
MIC-ej-patrones, MIC-ej-ml-patrones.</small>
:::

- **`largo`, el ejercicio 1-8-02, como instancia.** Para la vacía, 0. Para un `cons`, uno más que el
  largo del resto: el `car` no se usa, solo se cuenta. La traza de `(largo '(sauce tala ceibo))`
  tiene la forma en «V» de la sección 1.8:

  ```text
  (largo '(sauce tala ceibo))
  = (+ 1 (largo '(tala ceibo)))
  = (+ 1 (+ 1 (largo '(ceibo))))
  = (+ 1 (+ 1 (+ 1 (largo '()))))
  = (+ 1 (+ 1 (+ 1 0)))
  = 3
  ```

  `(largo '((1 2) (3 4 5)))` vale 2: cuenta los elementos de arriba, aunque sean listas.
- **`lista-de-atomos?`, de la sección 1.8.** El caso `cons` se parte en dos según el `car`: si es un
  átomo, la respuesta es la del resto; si no, `#f`, sin llamar. La plantilla da la forma, y dentro
  del caso `cons` cabe cualquier análisis del primer elemento.
- **`contiene?`.** Si `x` es uno de los elementos. La vacía no contiene nada: `#f`. Un `cons`
  contiene `x` si su `car` es `x` **o** si el resto lo contiene. `equal?` compara cualquier clase de
  valor, también cadenas: `(contiene? "dos" '("uno" "dos"))` vale `#t`. El `or` deja de evaluar
  apenas una parte es verdadera, así que la búsqueda termina en el primer elemento que coincide.

Para probar una variante: escribir `cantidad-de-simbolos`, que cuenta solo los elementos que son
símbolos (el caso `cons` se parte en dos, como en `lista-de-atomos?`); escribir la traza de
`(contiene? 'ombu '(sauce ombu))`.

### Los moldes de recursión

Las funciones sobre listas se parecen mucho entre sí, y la cátedra de la FRSF las agrupa en **seis
moldes**: cada uno es la plantilla con los `...` llenados de una manera reconocible. Ante un
problema nuevo, la primera pregunta es a qué molde pertenece. El capítulo los recorre en orden:

| Molde | Para la vacía | Para un `cons` | Un ejemplo | Dónde |
|---|---|---|---|---|
| Acumular | El neutro de la operación: 0 o 1 | Operar el `car` con el resultado del resto | `largo`, `suma-de-lista` | 1.8 y 3.4 |
| Buscar | `#f` | Si el `car` es el buscado, se termina; si no, se sigue con el resto | `contiene?` | 3.2 |
| Transformar | `'()` | El `cons` del `car` transformado y el resultado del resto | la lista de los cuadrados | 3.5 |
| Filtrar | `'()` | Dos ramas: el `car` se agrega al resultado del resto, o se saltea | los pares de una lista | 3.5 |
| Máximo | (Una lista de un elemento) ese elemento | Comparar el `car` con el máximo del resto, nombrado con `let` | `maximo-de-lista` | 1.8 y 3.4 |
| Árbol | El árbol vacío | Combinar la raíz con el resultado de cada subárbol | la cantidad de nodos | 4.2 |

El molde «máximo» no empieza en la vacía, porque el máximo de ninguna cosa no existe: su caso base
es la lista de un elemento. El molde «árbol» es la misma idea sobre otro dato, con dos
autorreferencias en lugar de una. En el capítulo 5, cada molde se vuelve una sola función que
recibe lo que cambia como argumento: transformar es `map`, filtrar es `filtrar` y acumular es
`plegar-derecha`.

::: haskell
En Haskell y en ML, la plantilla se escribe con **coincidencia de patrones**: una ecuación por cada
caso de la definición. El patrón `[]` es la vacía, y `(x:xs)` es un `cons`, que además nombra el
primer elemento, `x`, y el resto, `xs`: lo que en Scheme hacen `null?`, `car` y `cdr`, en una sola
línea. La firma `[a] -> Int` dice que `largo` recibe una lista de cualquier tipo y devuelve un
entero:

```haskell
largo :: [a] -> Int
largo []     = 0
largo (x:xs) = 1 + largo xs

contiene :: Eq a => a -> [a] -> Bool
contiene _ []     = False
contiene y (x:xs) = y == x || contiene y xs
```

```ocaml
let rec largo = function
  | [] -> 0
  | _ :: xs -> 1 + largo xs
```

El Prelude de Haskell trae muchas funciones de listas, y cada una es una instancia de la plantilla.
Este capítulo las escribe en Scheme:

| Haskell | Ecuaciones | En Scheme |
|---|---|---|
| `length` | `length [] = 0`; `length (_:xs) = 1 + length xs` | `largo`, en esta sección |
| `sum` | `sum [] = 0`; `sum (x:xs) = x + sum xs` | `suma-de-lista`, en 1.8 |
| `last` | `last [x] = x`; `last (_:xs) = last xs` | `ultimo`, en 3.2 |
| `elem` | `elem _ [] = False`; `elem y (x:xs) = if y == x then True else elem y xs` | `pertenece?`, en 3.2 |
| `take`, `drop` | los primeros `n`; todos menos los primeros `n` | `primeros` y `sin-los-primeros`, en 3.2 |
| `reverse` | `reverse [] = []`; `reverse (x:xs) = reverse xs ++ [x]` | `reversa`, en 3.3 |

Los trabajos prácticos de listas de otras facultades piden las mismas funciones con otros nombres:
la cantidad de elementos (`largo`), eliminar todas las apariciones de un valor (3.5), insertar en
una lista ordenada y preguntar si una lista está ordenada (3.6), la intersección (3.8), la inversa
(3.3), la suma (1.8) y el último (3.2).
:::

## Listas de listas

Los elementos de una lista pueden ser a su vez listas, y entonces el dato tiene **dos** definiciones
que se nombran: la del elemento y la de la lista. Una pelota sobre una mesa de billar se describe con
su posición y su color, `(x y color)`, y una mesa tiene una lista de pelotas.

::: ejemplo 3-1-lista-de-puntos pelotas sobre una mesa
<small>Fuentes: CS2500-S23-Lab5-7, CS2500-S23-Lab5-8, CS2500-S23-HW5-1a.</small>
:::

- **Las dos definiciones.** «Una pelota es `(list x y color)`», y «una lista de pelotas es `'()` o
  `(cons p l)`, con `p` una pelota y `l` una lista de pelotas». La segunda nombra a la primera en su
  cláusula `cons`.
- **Un selector por campo.** `pelota` arma la lista de tres elementos, y `pelota-x`, `pelota-y` y
  `pelota-color` sacan cada parte. El resto del programa usa esos nombres y **nunca** `car` ni
  `cadr` sobre una pelota: es la **regla de oro** de la cátedra de la FRSF. Así, `en-la-mesa?` dice
  lo que mira, la posición, y si mañana la pelota se guarda de otra manera, cambian los cuatro
  selectores y nada más. La sección 4.1 vuelve sobre esta idea con los registros.
- **Dos plantillas que se llaman.** La plantilla de una pelota tiene un solo caso, con sus tres
  selectores: `en-la-mesa?` responde si la posición cae dentro de los 200 por 100 de la mesa, con
  `<=` de tres argumentos, que pregunta si están en orden. La plantilla de la lista tiene los dos
  casos de siempre, y en el caso `cons` **llama a la de la pelota** con el `car`:
  `(en-la-mesa? (car l))`. Cada función se ocupa de un dato.
- **Valores.** `(todas-en-la-mesa? (list roja azul))` vale `#t`; con `perdida`, cuya `x` es 230, vale
  `#f`, sin mirar `azul`, porque el `and` ya sabe la respuesta. Para la vacía, `#t`: ninguna pelota
  está fuera.

La lista `(list roja azul)` tiene dos pares en la fila de arriba, uno por pelota, y el `car` de cada
uno señala una pelota, que es otra lista de tres pares. Los colores, que no caben en una mitad, se
dibujan afuera, señalados con una flecha:

```dot cajas
digraph {
  { rank=same; m1 m2 }
  { rank=same; r1 r2 r3 a1 a2 a3 }
  m1 [label="<car> |<cdr> "]
  m2 [label="<car> |<cdr> ⏚"]
  r1 [label="<car> 30|<cdr> "]
  r2 [label="<car> 40|<cdr> "]
  r3 [label="<car> |<cdr> ⏚"]
  a1 [label="<car> 150|<cdr> "]
  a2 [label="<car> 90|<cdr> "]
  a3 [label="<car> |<cdr> ⏚"]
  roja [shape=plaintext, label="roja"]
  azul [shape=plaintext, label="azul"]
  m1:cdr:c -> m2
  m1:car:c -> r1
  m2:car:c -> a1
  r1:cdr:c -> r2
  r2:cdr:c -> r3
  r3:car:c -> roja
  a1:cdr:c -> a2
  a2:cdr:c -> a3
  a3:car:c -> azul
}
```

Las funciones sobre esta lista vuelven en las secciones siguientes: buscar la pelota de un color
(3.2), contar las que están dentro de la mesa (3.4), moverlas todas y quedarse con las de un color
(3.5).

Para probar una variante: escribir `pelotas-de-la-mesa?`, que responde si un dato es una lista de
pelotas según la definición (cada elemento, una lista de dos números y un símbolo); agregar una
pelota en una esquina, `(pelota 0 100 'blanca)`, y predecir qué responde `en-la-mesa?`.

Ejercicios de esta sección: [Práctica 3.1](./practica-3-1.md).
