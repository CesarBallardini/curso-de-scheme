---
prev:
  text: "4.5 Listas anidadas como árboles"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-5
next:
  text: "4.7 Grafos"
  link: /parte-1/capitulo-04-arboles-y-grafos/seccion-4-7
---

# 4.6 Expresiones aritméticas

La sección 4.5 terminó con una lista anidada que también es una cuenta: `(* x (- x 3))`. Esta
sección lee las listas así. Una expresión aritmética es un árbol: cada operador es un nodo interno,
sus operandos son sus hijos, y los números están en las hojas. Con esa lectura se calcula el valor
de una expresión, se la escribe en otras notaciones y se arma la tabla de verdad de una fórmula
lógica.

Son los primeros pasos de un intérprete, los que presenta MacLennan en las secciones 5.5 a 5.9
de *Functional Programming*. La representación queda escondida detrás de selectores, como en las
secciones 4.1 a 4.4, y *The Little Schemer*, en su capítulo 6, muestra para qué sirve: para cambiar
de representación se cambian solo los selectores. El proyecto del capítulo 10 sigue este camino hasta
un evaluador completo.

::: actividad Antes de empezar
Con la cuenta $(2 + 3) \times (7 - 4)$, responder sin ejecutar nada:

1. ¿Qué operación se hace última?
2. ¿Cuántos números tiene? ¿Cuántos operadores?
3. ¿Cómo se escribe en Scheme? ¿Cuántos pares de paréntesis lleva?
4. Una calculadora de pila recibe la cuenta como «2 3 + 7 4 − ×»: primero los números y después cada
   operación. ¿Por qué no necesita paréntesis?

El primer ejemplo responde las tres primeras preguntas, y «De árbol a posfija», la cuarta.
:::

## Tres notaciones, un árbol

La cuenta de la actividad está escrita en notación **infija**: cada operador va entre sus dos
operandos. Es la notación de la escuela, pero necesita paréntesis y reglas de precedencia. Sin
paréntesis, $2 + 3 \times 7 - 4$ es otra cuenta, que vale 19, porque el producto se hace antes que la
suma.

Hay otras dos maneras de escribirla. En notación **prefija**, cada operador va antes de sus operandos:
«× + 2 3 − 7 4». En notación **posfija**, va después: «2 3 + 7 4 − ×». Ninguna de las dos necesita
paréntesis, siempre que cada operador tenga una cantidad fija de operandos, como aquí, donde todos tienen dos.
La prefija también se llama notación polaca, por el lógico Jan Łukasiewicz, y la posfija, polaca
inversa.

Scheme escribe en prefija y además pone cada operación entre paréntesis, como la aplicación de una
función: `(* (+ 2 3) (- 7 4))`. Las tres notaciones escriben en una línea el mismo árbol:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  m [label="*"]
  s [label="+"]
  r [label="-"]
  n2 [label="2"]
  n3 [label="3"]
  n7 [label="7"]
  n4 [label="4"]
  m -> s
  m -> r
  s -> n2
  s -> n3
  r -> n7
  r -> n4
}
```

La raíz es la operación que se hace última, el producto. Cada operando es un subárbol, y las hojas son
los números. Recorrido en preorden, el árbol da la prefija; en posorden, la posfija; en inorden, la
infija, a la que hay que agregarle los paréntesis. Son los recorridos de la sección 4.2.

Qué listas son expresiones lo dice una **gramática**, que se lee como la definición del árbol binario:

```text
expresión  =  número
           |  ( operador expresión expresión )
operador   =  +  |  -  |  *  |  /
```

Una expresión es un número, o una lista de tres elementos: un operador y dos expresiones. La
definición se nombra a sí misma, y eso permite anidar operaciones a cualquier profundidad. También
dice qué no es una expresión: `(+ 1)`, porque le falta un operando, y `(% 7 2)`, porque `%` no es un
operador.

::: ejemplo 4-6-arboles-de-expresion una expresión como árbol, detrás de una barrera
<small>Fuentes: ML-5-ej6, ML-5-ej5, ML-5.31, HtDP2e-ej-345, CA-8.15, TLS-6.1-6.16, TLS-mandamiento-8,
DP-Q3.1-1, SICP-ej-derivacion-simbolica.</small>
:::

- **La barrera.** `crea-operacion` arma una operación con su operador y sus dos operandos; `operador`,
  `primer-operando` y `segundo-operando` la desarman; `constante?` reconoce una hoja. Solo estas cinco
  funciones saben que una operación es una lista prefija de tres elementos. Es la barrera de las
  secciones 4.1 a 4.4, con otros nombres.
- **Armada con el constructor.** `ejemplo` se escribe sin ningún paréntesis de la representación:
  `crea-operacion` recibe el símbolo `'*` y dos operaciones armadas de la misma manera. La lista que
  queda es la misma que se escribe citada, `'(* (+ 2 3) (- 7 4))`.
- **La expresión y su representación.** Escrita sin cita en un programa, `(* (+ 2 3) (- 7 4))` es una
  expresión, y Scheme la evalúa: vale 15. Citada, es un dato: una lista de tres elementos, el símbolo
  `*` y dos listas. Ese dato **representa** la expresión, pero no se calcula solo. `(operador
  ejemplo)` es el símbolo `*`, no el procedimiento que multiplica: `procedure?` responde `#f`.
  Pasar del símbolo a la operación es tarea de la función `valor`, que viene enseguida.
- **Las subexpresiones.** Cada nodo del árbol es una subexpresión: la expresión entera, `(+ 2 3)`, `2`,
  `3`, `(- 7 4)`, `7` y `4`. Son siete. Una constante sola, como `42`, también es una expresión: un
  árbol de un nodo.
- **Otra representación.** *Concrete Abstractions* y *The Little Schemer* escriben el operador en el
  medio: `((2 + 3) * (7 - 4))`. Para pasar a esa representación se cambian `crea-operacion`, `operador`
  y `primer-operando`, y todo lo que está escrito con la barrera sigue funcionando sin cambios. El
  ejercicio ★ de la sección lo comprueba, y el ejercicio 4-6-04 de la práctica lo hace con el valor.

Para probar una variante: armar $1 / (1 + 1)$ con `crea-operacion` y predecir cómo se escribe;
escribir `operacion?`, que reconoce un nodo interno, sin usar `car`; cambiar las tres funciones de la
barrera por las de la representación infija y volver a ejecutar el ejemplo.

::: tip Reglas de la recursión
Las seis de la sección 4.5, con la quinta completada:

1. **Una pregunta por cada forma del dato.** Una expresión es una constante o una operación.
2. **Una llamada recursiva por cada parte del mismo tipo**, que es más chica que el dato: los dos
   operandos de una operación.
3. **El caso base devuelve el neutro de la combinación:** 0 para `+`, 1 para `*`, `'()` para `cons`.
4. **Para construir una lista, se describe su primer elemento típico** y se lo agrega con `cons`
   al resultado de la recursión natural.
5. **Los datos compuestos se usan a través de sus selectores**, y se construyen con su constructor.
   Así, cambiar de representación cambia solo esas funciones, y las que las usan siguen igual.
6. **Se recurre sobre las partes de la misma naturaleza que el todo:** las sublistas de una lista,
   los subárboles de un árbol, los operandos de una operación.
:::

## El valor de una expresión

Una expresión **constante** tiene solo números en las hojas, sin variables. Su valor se calcula de
abajo hacia arriba: una hoja vale el número que tiene, y una operación aplica su operador a los valores
de sus dos operandos. La función tiene un caso por cada forma de la expresión. MacLennan lo llama el
principio de la estructura del dominio: la forma de una función la determina la forma de sus datos.

Para la representación prefija, *The Little Schemer* escribe primero una versión que se equivoca, y
el ejemplo la muestra antes que la correcta.

::: ejemplo 4-6-valor el valor de una expresión constante
<small>Fuentes: ML-5-ej8, ML-5.41, CA-ej-arbol-expresion, HtDP2e-ej-347, HtDP2e-ej-346, HtDP1e-ext-9,
61A-LIB-calc, L19-ej1, L19-ej2, L10-ej7, PRE-5.4, UA06-C6-E5, CS017-F07-HW4-7, TLS-value-prefijo,
HtDP2e-ej-402, MIC-9.6.</small>
:::

- **La versión que falla.** `valor-con-cdr` está escrita sin barrera, y toma `(cdr e)` como primer
  operando. Con una constante funciona; con `(+ 2 3)`, no: `(cdr '(+ 2 3))` es `(2 3)`, una lista que no
  es una expresión. Su `car` es `2`, el `case` no tiene ninguna cláusula para `2`, y el valor que
  devuelve no está especificado. Al recibirlo, `+` da un error. La recursión bajó a una parte que no
  es de la misma naturaleza que el todo, y la regla 6 lo prohíbe. Con un selector que se llama
  `primer-operando`, la pregunta «¿qué es el primer operando?» tiene que responderse una vez, y la
  respuesta es el `cadr`.
- **Dos casos.** `valor` pregunta primero si la expresión es una constante, y si lo es, la devuelve.
  Si no, calcula el valor de cada operando con la misma función, y se los pasa a `valor-de-operacion`
  junto con el operador.
- **Por qué la constante va primero.** Un número no tiene operador ni operandos: `(operador 7)` sería
  `(car 7)`, un error. Antes de usar un selector hay que saber qué forma tiene el dato, y la pregunta
  por la hoja lo decide.
- **El despacho por el operador.** `valor-de-operacion` recibe el símbolo y dos números, y un `case`
  elige la primitiva: el símbolo `+` del dato lleva al procedimiento `+` de Scheme. Es el despacho
  por la etiqueta de la sección 4.1. MacLennan separa así las dos partes: `valor` sabe recorrer el
  árbol, y `valor-de-operacion` sabe qué significa cada operador. Agregar un operador es agregar una
  cláusula, sin tocar `valor`.
- **La traza.** Con `(+ 1 (+ 2 3))`, cada operación espera el valor de sus operandos:

  ```text
  (valor (+ 1 (+ 2 3)))
  = (valor-de-operacion + (valor 1) (valor (+ 2 3)))
  = (valor-de-operacion + 1 (valor-de-operacion + (valor 2) (valor 3)))
  = (valor-de-operacion + 1 (valor-de-operacion + 2 3))
  = (valor-de-operacion + 1 5)
  = 6
  ```

- **Qué valores da.** Con `+`, `-`, `*` y `/` sobre enteros, el valor es un número racional exacto:
  `(valor '(/ 7 2))` es `7/2`, y `(valor '(+ (/ 1 3) (/ 2 3)))` es `1`. Con una constante inexacta, el
  resultado es inexacto: `(valor '(* 2.5 4))` es `10.0`. Dividir por cero es un error de Scheme, y
  `valor` no lo evita.
- **Un intérprete pequeño.** El REPL de Scheme hace cuatro cosas con cada forma: la **lee** como
  texto, **analiza** qué clase de expresión es, la **evalúa** y **escribe** el valor. `valor` hace
  solo la tercera, sobre un árbol que ya está armado, y con un lenguaje de cuatro operadores. El
  evaluador de Scheme es una función de esta misma clase, mucho más grande.

Para probar una variante: agregar los operadores `max` y `min` con una cláusula cada uno; predecir
qué pasa con `(valor '(% 7 2))` y comprobarlo (el `case` no tiene cláusula para `%`); escribir la
traza de `(valor '(- 2 (* 3 4)))`.

::: plantilla Recursión sobre una expresión
```scheme sin-ejecutar
(define (f e)
  (if (constante? e)
      (... e ...)
      (... (operador e)
           ... (f (primer-operando e))
           ... (f (segundo-operando e)) ...)))
```

- Dos formas, dos casos: una constante es una hoja, y una operación es un nodo con dos hijos.
- La constante se pregunta primero: no tiene operador ni operandos.
- Con una operación, se recurre sobre los dos operandos, que son expresiones, y el operador se usa
  tal como está.
- Todo pasa por la barrera: ni `car` ni `cdr`.
:::

Es la plantilla del árbol binario de la sección 4.2, con otra pregunta para el caso base: el árbol de
una expresión nunca está vacío, y sus hojas son las constantes.

::: ejercicio 4-6-01 Tamaño, altura y operadores
★ **(1)** Escribir cuatro funciones que reciben una expresión, con la plantilla y la barrera de la
sección, sin usar `car` ni `cdr`:

- `cantidad-subexpresiones`, la cantidad de nodos del árbol, constantes y operadores;
- `altura-expresion`, la mayor distancia de la raíz a una hoja, en aristas: una constante tiene
  altura 0;
- `cantidad-operaciones`, la cantidad de nodos internos;
- `operadores`, la lista de los operadores que aparecen, cada uno una vez y en cualquier orden.
  `agregado` y `union`, de la sección 3.8, ya están escritos.

Con `ejemplo`, que es `(* (+ 2 3) (- 7 4))`, las cuatro dan 7, 2, 3 y una lista con `*`, `+` y `-`.
**Verificar** repite las pruebas con el operador en el medio, `((2 + 3) * (7 - 4))`: una función que
usa `car` o `cdr` no las pasa.

<small>Fuentes: ML-5.36, ML-5.37, CA-8.16, CA-8.17, TFP-ej-tamano-arbol.</small>
:::

[Solución del ejercicio 4-6-01](./soluciones-4-6.md#ejercicio-4-6-01)

## De árbol a posfija

La notación posfija es la de las calculadoras de pila: cada número se apila, y cada operador saca dos
números de la pila y apila el resultado. También es el orden en que una máquina de pila ejecuta las
operaciones, y por eso MacLennan (sección 5.5) señala que la posfija sirve de forma intermedia en los
compiladores.

Pasar un árbol a posfija es recorrerlo en posorden: primero los hijos, de izquierda a derecha, y
después el nodo. Así se numeran los nodos de `ejemplo` en el orden en que aparecen en la posfija:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  forcelabels=true
  m [label="*", xlabel="7"]
  s [label="+", xlabel="3"]
  r [label="-", xlabel="6"]
  n2 [label="2", xlabel="1"]
  n3 [label="3", xlabel="2"]
  n7 [label="7", xlabel="4"]
  n4 [label="4", xlabel="5"]
  m -> s
  m -> r
  s -> n2
  s -> n3
  r -> n7
  r -> n4
}
```

::: ejemplo 4-6-posfija la notación posfija, con append y con un parámetro «sobre»
<small>Fuentes: ML-5-ej7, ML-5.34, CA-ej-posorden-expresion, ML-10.13, ML-5.32.</small>
:::

- **Los dos casos.** La posfija de una constante es una lista de un elemento, `(7)`. La de una
  operación es la posfija del primer operando, seguida de la del segundo y del operador, pegadas con
  `append`. Es `posorden` de la sección 4.2, con la constante como caso base en lugar del árbol vacío.
- **Por qué no hacen falta paréntesis.** Cada operador actúa sobre los dos valores que tiene
  inmediatamente antes. En `(7 4 1 - -)`, el primer `-` resta 4 menos 1, y el segundo, 7 menos 3: la
  cuenta es $7 - (4 - 1)$, que vale 4. En `(7 4 - 1 -)`, el primer `-` resta 7 menos 4, y el segundo,
  3 menos 1: es $(7 - 4) - 1$, que vale 2. El orden de los símbolos ya dice qué va con qué.
- **Sin `append`.** `posfija-sobre` recibe una lista `resto` y pone la posfija de `e` delante. Para
  una operación, pone primero el operador sobre `resto`, después el segundo operando sobre eso y, al
  final, el primer operando, que queda al frente de la lista. Cada elemento se agrega con un solo `cons`.
  Es la idea de `preorden-sobre`, de la sección 4.2, y de `aplanada-sobre`, de la 4.5; *Concrete
  Abstractions* la usa para este mismo problema. La traza de `(posfija-sobre '(+ 2 3) '(fin))`
  muestra el orden:

  ```text
  (posfija-sobre (+ 2 3) (fin))
  = (posfija-sobre 2 (posfija-sobre 3 (cons + (fin))))
  = (posfija-sobre 2 (posfija-sobre 3 (+ fin)))
  = (posfija-sobre 2 (3 + fin))
  = (2 3 + fin)
  ```

- **Ecuaciones o condicional.** MacLennan escribe la conversión con una ecuación por cada forma del
  árbol, en notación matemática:

  ```text
  posfija(n)              =  ⟨n⟩
  posfija(op(e₁, e₂))     =  posfija(e₁) ⁀ posfija(e₂) ⁀ ⟨op⟩
  ```

  A la izquierda de cada ecuación está la forma del dato, y a la derecha, el resultado; ⁀ es
  concatenar. La versión de Scheme dice lo mismo con un `if`: pregunta la forma con `constante?` y
  toma las partes con los selectores. Las ecuaciones muestran cada caso con su forma a la vista; el
  condicional dice en qué orden se pregunta. El recuadro de Haskell y ML, al final de la sección,
  muestra lenguajes donde las ecuaciones son el programa.

Para probar una variante: escribir `prefija`, la notación prefija sin paréntesis, cambiando de lugar
el operador (es el ejercicio 4-6-07); predecir `(posfija '(/ (* 2 3) (- 8 (+ 1 1))))` antes de
ejecutarlo; escribir la conversión como reglas de reescritura, una por cada forma de la expresión, como
hace MacLennan en su capítulo 10.

## Expresiones lógicas y su tabla de verdad

Lo mismo sirve para la lógica. Una **fórmula** se arma con las constantes `#t` y `#f`, las variables
`a` y `b`, y tres conectivos: `(y p q)`, `(o p q)` y `(no p)`. Son los nombres de las funciones `y`,
`o` y `no` de la sección 2.5, aquí como símbolos de un dato. `no` tiene un solo operando.

Una fórmula con variables no tiene valor hasta que las variables lo tienen. La sección 4.5 adelantó
cómo dárselo: `sustituida` pone `#t` en lugar de cada `a`, y la fórmula que queda es constante. La
**tabla de verdad** de una fórmula es su valor para cada combinación de valores de sus variables. Con
dos variables, son cuatro filas. Es el problema 47 de L-99, que escribe las fórmulas con el conectivo
en el medio; aquí van en prefija, como el resto de la sección, y pasar de una representación a la
otra es cambiar la barrera.

::: ejemplo 4-6-tabla-de-verdad el valor de una fórmula y su tabla de verdad
<small>Fuentes: L99-P47, HtDP2e-ej-348, ML-5.23.</small>
:::

- **`valor-logico`.** Tiene la forma de `valor`: si la fórmula es una constante, la devuelve; si no,
  un `case` sobre el conectivo combina el valor de los operandos con `not`, `and` u `or`. La
  cláusula de `no` pide solo el primer operando, porque no tiene segundo.
- **Variables por sustitución.** `(sustituida #t 'a f)` cambia cada `a` de `f` por `#t`, en todos los
  niveles, y deja la `b`. Con una segunda sustitución, para `b`, la fórmula queda constante y
  `valor-logico` la calcula.
- **La tabla.** `fila-de-verdad` arma una fila: el valor de `a`, el de `b` y el de la fórmula con
  ellos. `tabla-de-verdad` arma las cuatro filas, en el mismo orden que la sección 2.5. La fórmula `f`
  del ejemplo es el o exclusivo: verdadera cuando `a` y `b` difieren.
- **Una función o un dato.** La `tabla-de-verdad` de la sección 2.5 recibía una **función**, y solo
  podía aplicarla. Esta recibe una **fórmula**, un dato que además se puede mirar por dentro: contar
  sus conectivos, escribirla en posfija, cambiarle una variable.
- **Lo que `sustituida` no sabe.** `sustituida` no usa la barrera: mira cada átomo de la lista, sin
  saber cuál es un conectivo y cuál una variable. Una variable que se llamara `o` se confundiría con
  el conectivo, y por eso las variables son `a` y `b`. Tampoco acepta una fórmula que sea una hoja
  sola: `(tabla-de-verdad 'a)` da un error, porque `sustituida` recibe una lista y le pide el `car`
  a un símbolo. El ejercicio 4-6-06 escribe la sustitución con la barrera, que no tiene ninguno de
  los dos problemas. Dar valor a las variables sin reescribir la fórmula es tarea del capítulo 10.
- **Leyes que se leen en la tabla.** La tabla de `(o a (y a b))` tiene la misma última columna que
  la primera: la fórmula vale lo mismo que `a`, y es la ley de absorción. La de `(o a (no a))` es
  verdadera en las cuatro filas: es una **tautología**. Dos fórmulas son equivalentes cuando sus tablas
  son iguales.

Para probar una variante: agregar el conectivo `implica` con una cláusula, y comprobar que la tabla de
`(implica a b)` es la de `(o (no a) b)`; escribir la tabla de `(no (o a b))` y la de
`(y (no a) (no b))`, y compararlas. Con tres variables hacen falta ocho filas: la tabla de una fórmula
con cualquier cantidad de variables es el problema 48 de L-99, en la sección 5.5.

::: haskell
En Haskell, el tipo de las expresiones se define con una variante por cada forma, y cada variante es
un constructor:

```haskell
data Expr = Num Int | Suma Expr Expr | Prod Expr Expr

valor :: Expr -> Int
valor (Num n)    = n
valor (Suma a b) = valor a + valor b
valor (Prod a b) = valor a * valor b
```

`Suma (Num 2) (Num 3)` es la expresión $2 + 3$. `valor` es la de la sección escrita con ecuaciones,
como las de MacLennan: la coincidencia de patrones reemplaza a la vez la pregunta `constante?`, el
`case` sobre el operador y los selectores. El operador ya no es un símbolo que se compara, sino el
nombre del constructor. Si falta la ecuación de una variante, el compilador puede advertirlo antes
de ejecutar el programa; en Scheme, un `case` sin cláusula para el operador se descubre solo al
evaluarlo. En OCaml, el tipo y la función son casi iguales:

```ocaml
type expr = Num of int | Suma of expr * expr | Prod of expr * expr

let rec valor e =
  match e with
  | Num n -> n
  | Suma (a, b) -> valor a + valor b
  | Prod (a, b) -> valor a * valor b
```

El tipo de las fórmulas sale igual, con una variante por conectivo y otra para las variables:
`data Formula = Const Bool | Var String | Y Formula Formula | O Formula Formula | No Formula`.
:::

## Lo que viene

La práctica empieza con trazas de `valor` y de `posfija`, y con un árbol de cadenas unidas con `+`.
Sigue con la calculadora en notación infija, que reusa `valor` cambiando solo los selectores,
expresiones con variables a las que se les da valor por sustitución, la conversión a prefija y a
infija, y un reconocedor de expresiones. Hay gramáticas convertidas en reconocedores, una por
categoría: números, expresiones en las tres notaciones, formas `let` y `cond` bien escritas, y
capicúas. También hay reglas de reescritura que calculan con el sucesor, la infija con los paréntesis
justos, las apariciones de cada identificador de una expresión, el tipo de cada parámetro de una
definición y expresiones de conjuntos guardadas como árboles.

El proyecto del capítulo 10 parte de aquí y escribe las etapas que esta sección deja afuera. Da valor
a las variables con un **entorno**, una lista de asociación como las tablas de la sección 3.9, en lugar de
reescribir la expresión. Busca los operadores en una tabla, agrega el `if` y devuelve los errores como
símbolos. Lee una expresión escrita en posfija o en infija y arma su árbol, que es el camino inverso
del de esta sección. Y deriva expresiones simbólicas, como en la sección 2.3.2 de *Structure and
Interpretation of Computer Programs*. La sección 4.7 deja las expresiones y pasa a los grafos, que
pueden tener ciclos.

Ejercicios de esta sección: [Práctica 4.6](./practica-4-6.md).
