---
search: false
---

# Soluciones de la sección 4.6

Soluciones de los ejercicios de la sección «[4.6 Expresiones aritméticas](./seccion-4-6.md)» del
[capítulo 4](./index.md): el ★ del texto y los de su [práctica](./practica-4-6.md), en el orden de la
práctica.

## Ejercicio 4-6-01 — Tamaño, altura y operadores {#ejercicio-4-6-01}

**Ejemplos primero.** Con `ejemplo`, que es `(* (+ 2 3) (- 7 4))`, y con dos expresiones más chicas:

| Expresión | Subexpresiones | Altura | Operaciones | Operadores |
|---|---|---|---|---|
| `8` | 1 | 0 | 0 | `()` |
| `(/ 1 2)` | 3 | 1 | 1 | `(/)` |
| `(* (+ 2 3) (- 7 4))` | 7 | 2 | 3 | `*`, `+` y `-` |
| `(+ 1 (+ 2 (+ 3 4)))` | 7 | 3 | 3 | `(+)` |

Las dos últimas tienen la misma cantidad de nodos y distinta altura: la primera es un árbol completo,
y la segunda, una cadena que baja siempre por la derecha.

**Los casos.** Son las dos formas de la plantilla:

1. una constante: es una hoja, un solo nodo, de altura 0, sin operaciones ni operadores;
2. una operación: un nodo interno con dos subárboles, los operandos, que son expresiones.

**El diseño en cuatro pasos**, con `cantidad-subexpresiones` y `(* (+ 2 3) (- 7 4))`:

1. El resultado esperado es 7.
2. La expresión es una operación, con los operandos `(+ 2 3)` y `(- 7 4)`.
3. Se supone que la función ya responde 3 para cada operando.
4. Falta contar el nodo de la raíz: $1 + 3 + 3 = 7$.

Las otras tres salen cambiando qué se hace en cada caso:

- `altura-expresion`: una constante tiene altura 0; una operación está un nivel más arriba que el más
  alto de sus operandos, `(+ 1 (max …))`. Es la altura de la sección 4.2, con la hoja como caso base
  en lugar del árbol vacío.
- `cantidad-operaciones`: una constante no tiene operaciones; una operación tiene la suya más las de
  sus operandos.
- `operadores`: una constante no tiene operadores; una operación junta los conjuntos de sus dos
  operandos con `union` y agrega el suyo con `agregado`, que no lo repite si ya está.

**Una versión intermedia que falla.** Si `cantidad-operaciones` copia el caso base de
`cantidad-subexpresiones`, cuenta también las hojas:

```scheme sin-ejecutar
(define (cantidad-operaciones e)
  (if (constante? e)
      1
      (+ 1
         (cantidad-operaciones (primer-operando e))
         (cantidad-operaciones (segundo-operando e)))))
```

Da 7 con `ejemplo`, igual que `cantidad-subexpresiones`. La pregunta «¿cuánto vale una constante?» se
responde con el ejemplo más chico, `8`, que no tiene ninguna operación.

**La barrera.** Verificar repite cinco pruebas con el operador en el medio: redefine `crea-operacion`,
`operador` y `primer-operando`, y vuelve a llamar a las funciones. Una solución que escribe
`(cadr e)` en lugar de `(primer-operando e)` pasa las primeras pruebas y falla esas. Con la barrera,
las cuatro funciones no cambian.

::: solucion 4-6-01
:::

**Por qué funciona.** Pensando en una capa: para cada operando, la función ya da su respuesta, y solo
falta combinar las dos con lo que aporta el nodo de la raíz. Un nodo más, un nivel más, una operación
más, o un operador más en el conjunto.

**Ambigüedades.** «Altura» se mide en aristas, como en la sección 4.2: una constante tiene altura 0,
no 1. «Operadores» es un conjunto, así que el orden no importa, y las pruebas lo ordenan antes de
compararlo. MacLennan cuenta también los identificadores entre los nodos; con variables en las hojas,
como en el ejercicio 4-6-06, el caso de la hoja sería el mismo.

**Otras soluciones.** Las cuentas se pueden llevar con un acumulador, como `posfija-sobre`: cada
llamada recibe lo ya contado y lo devuelve con lo de su subárbol agregado, y los operadores, con el
conjunto de los ya vistos, sin `union`. La altura no se acumula, porque compara dos ramas. Además,
cada operación tiene exactamente dos operandos, así que una expresión con $n$ operaciones tiene $n + 1$
constantes y $2n + 1$ nodos: la cantidad de operaciones sale de la de subexpresiones.

::: solucion 4-6-01 con-acumulador
:::

**Referencias.** La plantilla y la barrera están en la sección; `cantidad-nodos` y `altura`, para
árboles binarios, en la sección 4.2; `agregado` y `union`, en la 3.8; los acumuladores «sobre», en
`posfija-sobre` y en `preorden-sobre`, de la 4.2.

## Ejercicio 4-6-02 — Trazas del valor y de la posfija {#ejercicio-4-6-02}

**Una llamada por nodo.** `valor` y `posfija` tienen la forma de la plantilla de la sección: una
constante no hace ninguna llamada más, y una operación hace dos, una por operando. Por eso cada una
se llama exactamente una vez por cada nodo del árbol. `(+ 4 (- 9 (* 2 3)))` tiene siete nodos, y
`(* (* 2 6) 5)`, cinco: son las siete filas de la parte A y las cinco primeras de la parte B.

**En qué orden.** La primera llamada es la de la raíz. Antes de terminar, pide el valor de su primer
operando, y esa llamada pide a su vez los de sus operandos, hasta llegar a una hoja; solo después
se pasa al segundo operando. Las llamadas **empiezan** en preorden, el de la sección 4.2: la raíz,
el subárbol izquierdo entero y el derecho. Pero **terminan** en posorden: una operación devuelve su
resultado después de que lo devolvieron sus dos operandos, y la raíz termina última. El informe R5RS
no dice en qué orden se evalúan los argumentos de una llamada; si fuera de derecha a izquierda, las
llamadas del segundo operando empezarían antes, pero cada una devolvería lo mismo.

**La traza de `valor`.** Cada renglón reemplaza una llamada a `valor` por lo que la definición dice
que vale, con el mismo criterio que la traza de la sección: primero el caso de la operación, que
despliega la llamada en `valor-de-operacion`, y después el de la constante, que la reemplaza por el
número.

```text
(valor (+ 4 (- 9 (* 2 3))))
= (valor-de-operacion + (valor 4) (valor (- 9 (* 2 3))))
= (valor-de-operacion + 4 (valor (- 9 (* 2 3))))
= (valor-de-operacion + 4 (valor-de-operacion - (valor 9) (valor (* 2 3))))
= (valor-de-operacion + 4 (valor-de-operacion - 9 (valor (* 2 3))))
= (valor-de-operacion + 4 (valor-de-operacion - 9 (valor-de-operacion * (valor 2) (valor 3))))
= (valor-de-operacion + 4 (valor-de-operacion - 9 (valor-de-operacion * 2 3)))
= (valor-de-operacion + 4 (valor-de-operacion - 9 6))
= (valor-de-operacion + 4 3)
= 7
```

La expresión pendiente crece mientras se baja por el árbol y se achica cuando las hojas devuelven sus
números: es el proceso recursivo de la sección 3.7, con dos llamadas en lugar de una. El renglón más
largo corresponde a las hojas más profundas, `2` y `3`, que están a tres niveles de la raíz.

**La traza de `posfija`.** Aquí la combinación es `append`, que recibe tres listas:

```text
(posfija (* (* 2 6) 5))
= (append (posfija (* 2 6)) (posfija 5) (list *))
= (append (append (posfija 2) (posfija 6) (list *)) (posfija 5) (list *))
= (append (append (2) (6) (*)) (posfija 5) (list *))
= (append (2 6 *) (posfija 5) (list *))
= (append (2 6 *) (5) (*))
= (2 6 * 5 *)
```

**El árbol de MacLennan.** El ejercicio del libro usa identificadores, `a` e `y`, en las hojas. La
barrera de la sección no los admite: para `constante?`, una hoja es un número. La última fila lo
muestra: `posfija` toma la `a` por una operación y le pide su operador, `(car 'a)`, que es un error.
Por eso el árbol de la parte B lleva el 6 y el 5 en su lugar. Una barrera con variables, como la del
ejercicio 4-6-06, agrega un caso: la posfija de una variable también es una lista de un elemento.

::: solucion 4-6-02
:::

**Referencias.** `valor` y su traza están en el ejemplo 4-6-valor, y `posfija`, en el ejemplo
4-6-posfija; el preorden y el posorden, en la sección 4.2; el proceso recursivo, que deja operaciones
pendientes, en la sección 3.7.

## Ejercicio 4-6-03 — Cadenas con más {#ejercicio-4-6-03}

**Ejemplos primero.**

- `(cadena-unida "dulce")` es `"dulce"`: una hoja ya es la cadena entera.
- `(cadena-unida '(+ "pan" "queso"))` es `"panqueso"`.
- `(cadena-unida '(+ "ma" (+ "te" "ína")))` es `"mateína"`.
- `(cadena-unida '(+ (+ "so" "bre") (+ "me" "sa")))` es `"sobremesa"`: las cuatro hojas, en el
  orden en que se leen de izquierda a derecha.

**Los casos.** Son los de la plantilla de la sección, con otra pregunta para la hoja:

1. una constante, que ahora es una cadena: es su propio resultado;
2. una operación: la unión de lo que dan sus dos operandos, en ese orden.

**El diseño en cuatro pasos**, con `(+ "ma" (+ "te" "ína"))`:

1. El resultado esperado es `"mateína"`.
2. Es una operación, con los operandos `"ma"` y `(+ "te" "ína")`.
3. Se supone que la función ya da `"ma"` para el primero y `"teína"` para el segundo.
4. Falta pegarlas: `(string-append "ma" "teína")` es `"mateína"`.

Es `valor` sin `valor-de-operacion`: como hay un solo operador, la combinación es siempre
`string-append`, y no hace falta mirar `(operador e)`.

**Una versión intermedia que falla.** Si se cambia el orden de los operandos al pegarlos, el
resultado tiene las mismas letras y otro orden:

```scheme sin-ejecutar
(define (cadena-unida e)
  (if (constante? e)
      e
      (string-append (cadena-unida (segundo-operando e))
                     (cadena-unida (primer-operando e)))))
```

Con `(+ "ma" (+ "te" "ína"))` da `"ínatema"`. La suma de números es conmutativa y no lo nota, pero
unir cadenas no lo es: el árbol dice qué va adelante, y la prueba «de izquierda a derecha» lo
comprueba.

::: solucion 4-6-03
:::

**Ambigüedades.** La cadena vacía es una hoja como cualquier otra, y aporta nada a la unión: con
`(+ "" (+ "luna" ""))` el resultado es `"luna"`. Una cadena con más nunca está vacía, como ninguna
expresión: el caso base es la hoja, no el árbol vacío de la sección 4.2.

**La barrera.** Verificar repite tres pruebas con el operador en el medio, `("ma" + "te")`. Una
solución que usa `cadr` en lugar de `primer-operando` pasa las primeras y falla esas.

**Otras soluciones.** Como `posfija-sobre`, se puede recibir la cadena que va a la derecha y poner
la del árbol delante: primero el segundo operando delante de `resto` y después el primero delante de
eso. Con listas, el parámetro «sobre» ahorra los `append`; con cadenas no ahorra nada, porque
`string-append` arma siempre una cadena nueva con las dos que recibe. Sirve para ver la misma idea
con otro tipo de dato.

::: solucion 4-6-03 sobre
:::

**Referencias.** `string-append` está en la sección 1.1; la plantilla y la barrera, en la sección;
`posfija-sobre`, en el ejemplo 4-6-posfija.

## Ejercicio 4-6-04 — La misma calculadora en notación infija {#ejercicio-4-6-04}

**A. Cómo lee `valor-infijo`.** Pregunta primero si la expresión es un número; si no, mira el segundo
elemento, el `cadr`, que en la notación infija es el operador, y calcula con el primero y el tercero.
Las tres primeras preguntas de *The Little Schemer* dan 9, 7 y 18: un número, una suma y un producto
cuyo segundo operando es una potencia. La cuarta fila tiene operaciones en los dos operandos, y da
$2^5 = 32$.

Las tres últimas filas muestran lo que `valor-infijo` no controla:

- `(5 - 3)` da 125. La última cláusula es un `else`: no pregunta si el operador es `^`, y cualquier
  operador que no sea `+` ni `*` se toma por la potencia. El número que sale es falso, y nada avisa.
  `valor-de-operacion`, con un `case` sin `else`, no inventa un valor para un operador que no conoce.
- `galleta` no es una expresión, y el libro responde «no answer». En Scheme, `valor-infijo` la toma
  por una operación y le pide el `cadr` a un símbolo: un error.
- `(+ 2 5)` es una expresión en la representación de la sección, pero no en la de `valor-infijo`,
  que toma el `2` por el operador. Cae en el `else` y termina en un error. Un mismo dato es una
  expresión en una representación y no en la otra.

**B. Qué cambia.** Se comparan las dos escrituras de la misma operación:

| Prefija | Infija |
|---|---|
| `(+ 1 2)` | `(1 + 2)` |
| `car`: el operador | `car`: el primer operando |
| `cadr`: el primer operando | `cadr`: el operador |
| `caddr`: el segundo operando | `caddr`: el segundo operando |

El operador y el primer operando cambian de lugar, y el segundo operando queda donde estaba. Por eso
cambian tres funciones: el constructor, que arma la lista en el otro orden, y dos selectores.
`segundo-operando` y `constante?` quedan igual. Es lo que hace *The Little Schemer* en su capítulo 6:
reescribe `value` con selectores y después cambia solo `1st-sub-exp` y `operator`.

**La potencia.** Es una cláusula más del `case`, como pedía la variante del ejemplo 4-6-valor:
`((^) (expt x y))`. `valor` no se entera, porque no sabe qué operadores hay; solo le pasa el símbolo a
`valor-de-operacion`. MacLennan separa así el recorrido del árbol del significado de cada operador.

**Una versión intermedia que falla.** Si se cambian solo los selectores y se olvida el constructor,
las pruebas con datos citados pasan, pero las que arman la expresión con `crea-operacion` no: el
constructor arma `(+ 1 2)`, y los selectores lo leen como infijo: el operador es el `1`, y el primer
operando, el símbolo `+`. `(valor '+)` le pide el `cadr` a un símbolo, y es un error. El constructor
y los selectores forman un solo acuerdo sobre la representación, y cambian juntos.

::: solucion 4-6-04
:::

**Por qué `valor` no cambia.** `valor` solo usa la barrera: pregunta `constante?` y pide el
operador y los dos operandos por su nombre. Ninguna de sus líneas sabe en qué lugar de la lista está
cada parte. Por eso Verificar puede volver a poner la representación prefija al final y repetir las
pruebas armadas con `crea-operacion`: si `valor` hubiera usado `cadr` para el operador, una de las dos
representaciones fallaría. Es la regla 5 del recuadro «Reglas de la recursión» de la sección.

**Ambigüedades.** La potencia tiene muchos símbolos en los libros (↑, `**`, `expt`); el curso usa
`^`, el de la guía de ejercicios de la cátedra, y el mismo que el ejercicio 4-6-05. Con una base
exacta y un exponente natural, `expt` da un número exacto, como las otras cuatro operaciones.
Michaelson, en *An Introduction to Functional Programming through Lambda Calculus*, evalúa también
la resta y la división en notación infija, `((3 * 4) - 5)`: aquí no hace falta agregar nada, porque
`valor-de-operacion` ya las tenía.

**Referencias.** La barrera y `valor` están en los ejemplos 4-6-arboles-de-expresion y 4-6-valor; el
ejercicio ★ 4-6-01 hace el mismo cambio de representación con otras cuatro funciones, y el 4-6-05
reconoce las expresiones infijas.

## Ejercicio 4-6-05 — ¿Es una expresión aritmética? {#ejercicio-4-6-05}

**Ejemplos primero.**

- `(expresion? 5)` es `#t`: un número es la primera forma de la gramática.
- `(expresion? '(3 + (4 * 5)))` es `#t`: una suma cuyo segundo operando es un producto.
- `(expresion? '(3 - 4))` es `#f`: tiene la forma de una operación, pero `-` no es un operador del
  lenguaje.
- `(expresion? '(1 + 2 + 3))` es `#f`: es una lista de cinco elementos, y cada operación lleva sus
  propios paréntesis.
- `(expresion? '(7))` es `#f`: una lista de un elemento no es un número ni una operación.

**Los casos salen de la gramática.** Una expresión es un número **o** una lista de tres elementos con
un operador en el medio y una expresión a cada lado. Cualquier otra cosa no lo es. Son tres casos:
constante, operación y «ninguna de las dos», que responde `#f`.

**Por qué `operacion?` está en la barrera.** Un reconocedor recibe un dato cualquiera, y los
selectores suponen que su argumento ya es una operación: `(operador '(7))` pide el `cadr` de una lista
de un elemento, que es un error. Antes de usar un selector hay que saber la forma del dato, y esa
pregunta también depende de la representación. Por eso `operacion?` va en la barrera, junto a
`constante?`: solo esas funciones saben que una operación es una lista de tres elementos. En el
ejercicio 4-4-02 los reconocedores usaban `car` y `cdr` directamente; aquí la barrera ya existe, y se
la completa con la pregunta que faltaba.

**A. La versión de *The Little Schemer*.** El libro escribe una cláusula por cada operador, todas
iguales salvo el símbolo que preguntan:

```scheme sin-ejecutar
(define (expresion? s)
  (cond ((constante? s) #t)
        ((eq? (operador s) '+)
         (and (expresion? (primer-operando s))
              (expresion? (segundo-operando s))))
        ((eq? (operador s) '*)
         (and (expresion? (primer-operando s))
              (expresion? (segundo-operando s))))
        ((eq? (operador s) '^)
         (and (expresion? (primer-operando s))
              (expresion? (segundo-operando s))))
        (else #f)))
```

Las tres respuestas son la misma, y se juntan en una sola cláusula con `operador?`. Pero la versión
todavía falla: con `'(7)` o con `'x`, `(operador s)` se aplica a algo que no es una operación, y da un
error en lugar de `#f`. Falta preguntar la forma antes de tomar el operador, y esa es la cláusula de
`operacion?`. Dentro de ella, `and` pregunta en orden y se detiene en el primer `#f`: si el operador no
sirve, no se miran los operandos.

**Pensar en una capa.** Con `'((2 ^ 3) * (1 + 1))`: es una operación, `*` es un operador, y se supone
que `expresion?` ya responde bien con `(2 ^ 3)` y con `(1 + 1)`. Las dos respuestas son `#t`, así que
la expresión entera es una expresión. Con `'((1 + 2) * (3 ^ y))`, la respuesta del segundo operando es
`#f`, porque más abajo la `y` no es un número, y el `and` la devuelve.

**B. La simplificación.** *The Little Schemer* simplifica su función cuando ya se sabe que el dato es
una expresión. Entonces no hace falta preguntar si el operador es válido ni si la lista tiene tres
elementos: eso ya está garantizado. Quedan las preguntas por las hojas. Con variables, una hoja es un
número o un símbolo, y la operación es todo lo demás:

1. una constante: `#t`;
2. una variable: `#f`;
3. una operación: los dos operandos tienen que ser sin variables.

La plantilla de la sección, con una pregunta más para la hoja que es una variable.

**El contrato importa.** `sin-variables?` no es un reconocedor: `(sin-variables? '(3 - 4))` responde
`#t`, porque nunca mira el operador, y `(sin-variables? '(7))` termina pidiendo el segundo operando de
una lista de un elemento, que es un error. Su firma dice que recibe una `expresion`, y fuera de ese
contrato puede responder cualquier cosa. Sobre una expresión bien formada, en cambio, responde lo
mismo que `expresion?`: una de las pruebas lo comprueba. Por eso las dos funciones conviven: una
pregunta todo una vez, en la entrada, y la otra confía en esa respuesta.

**C. Contar lo que falta.** La gramática de la prefija dice que una expresión es un número, o un
operador seguido de dos expresiones. Leyendo de izquierda a derecha, se lleva la cuenta de cuántas
expresiones faltan:

- al principio falta una;
- un número completa una: falta una menos;
- un operador ocupa el lugar de una expresión, pero pide dos: falta una más que antes.

La secuencia está completa si la cuenta llega a cero justo al terminar. Con `(+ 1 * 2 3)`:

| Leído | Falta |
|---|---|
| | 1 |
| `+` | 2 |
| `1` | 1 |
| `*` | 2 |
| `2` | 1 |
| `3` | 0 |

`prefijas-seguidas?` es esa cuenta, y su nombre dice qué significa el número: la secuencia tiene que
ser exactamente $n$ expresiones seguidas. **El diseño en cuatro pasos**, con `(* 2 3 4)` y $n = 2$:

1. La respuesta es `#t`: `(* 2 3)` y `4` son dos expresiones.
2. El primer elemento es un operador, y el resto es `(2 3 4)`.
3. Se supone que la función ya responde bien con el resto, si se le dice cuántas expresiones buscar.
4. El operador empieza una expresión que pide dos operandos, así que en el resto hay que encontrar
   $2 - 1 + 2 = 3$ expresiones: `2`, `3` y `4`.

Los casos base son dos. Si la secuencia se terminó, la respuesta es si no falta ninguna. Si no falta
ninguna pero quedan elementos, sobran: `(1 +)` completa la expresión `1` y después tiene un `+` de
más. Sin esa cláusula, la cuenta seguiría y daría negativa.

**Lo que no se hace.** La función dice si la secuencia está completa, pero no arma el árbol. Armarlo es
leer la notación, una de las etapas del intérprete que escribe el proyecto del capítulo 10.

::: solucion 4-6-05
:::

**Otras soluciones.** La gramática se puede seguir al pie de la letra, con una función por categoría:
`resto-tras-prefija` lee una `prefija` del principio de la secuencia y devuelve lo que sobra, o `#f`
si la secuencia no empieza con una expresión. Un número se lee solo; un operador lee dos expresiones
seguidas, una por cada `prefija` de su producción, y la segunda empieza donde termina la primera. Esta
forma de escribir un reconocedor se llama **descenso recursivo**: cada categoría de la gramática es
una función, y cada categoría que aparece en una producción es una llamada. Devolver `#f` o una lista
mezcla dos tipos; aquí sirve, porque `#f` no es una lista y la pregunta `if` los distingue. La cuenta
de la solución hace lo mismo sin recursión anidada: el número $n$ resume todo lo que el descenso
recordaría en sus llamadas pendientes.

::: solucion 4-6-05 por-descenso
:::

**Referencias.** La gramática de las expresiones prefijas con paréntesis está en la sección; la
representación infija, en el ejemplo 4-6-arboles-de-expresion y en el ejercicio 4-6-04, que calcula
el valor; los reconocedores de datos crudos, en el ejercicio 4-4-02. El ejercicio 4-6-08 escribe más
reconocedores a partir de gramáticas, y el 4-6-07 convierte un árbol a la prefija sin paréntesis.

## Ejercicio 4-6-06 — Variables por sustitución {#ejercicio-4-6-06}

**Ejemplos primero.** Con `x` reemplazada por 3:

| Expresión | Sustituida | ¿Numérica? |
|---|---|---|
| `7` | `7` | sí |
| `x` | `3` | no; sustituida, sí |
| `y` | `y` | no |
| `(+ x (* x y))` | `(+ 3 (* 3 y))` | no, y sustituida tampoco: queda la `y` |
| `(- (^ x 3) x)` | `(- (^ 3 3) 3)` | no; sustituida, sí, y vale 24 |

**Los casos.** Una hoja ahora puede ser de dos clases, y la plantilla de la sección tiene tres casos:

1. una constante: no tiene variables;
2. una variable: es `x` o es otra;
3. una operación: un operador y dos operandos, que son expresiones.

Las dos primeras preguntas van antes que la tercera: ni un número ni un símbolo tienen operador.

**A. El diseño en cuatro pasos**, con `n` = 3, `x` = `x` y `(+ x (* x y))`:

1. El resultado esperado es `(+ 3 (* 3 y))`.
2. Es una operación, con el operador `+` y los operandos `x` y `(* x y)`.
3. Se supone que la función ya da `3` para el primero y `(* 3 y)` para el segundo.
4. Falta volver a armar la operación con el mismo operador: `(crea-operacion '+ 3 '(* 3 y))`.

La variable es el único caso nuevo: si es `x`, se devuelve `n`; si no, la variable misma. Para
comparar dos símbolos alcanza con `eq?`.

**Una versión intermedia que falla.** Con la plantilla de dos casos de la sección, una variable cae en
el caso de la operación:

```scheme sin-ejecutar
(define (expresion-sustituida n x e)
  (cond ((constante? e) e)
        ((eq? e x) n)
        (else (crea-operacion (operador e)
                              (expresion-sustituida n x (primer-operando e))
                              (expresion-sustituida n x (segundo-operando e))))))
```

Funciona con `(+ x 1)`, pero con `(+ x y)` llega a la `y`, que no es una constante ni es `x`, y le pide su
operador: `(car 'y)` es un error. Cada forma del dato necesita su pregunta, y una variable distinta de
`x` es una forma más.

**Lo que `sustituida` no sabe.** La sección 4.5 ya tenía `sustituida`, que reemplaza un átomo en una
lista anidada, a cualquier profundidad. `(sustituida 3 'x '(+ x (* x y)))` da lo mismo que
`expresion-sustituida`, pero no usa la barrera: mira cada átomo de la lista sin saber cuál es un
operador y cuál una hoja. Las diferencias aparecen en los bordes:

```text
(sustituida 2 '* '(* x 3))                  ⇒  (2 x 3)
(expresion-sustituida 2 '* '(* x 3))        ⇒  (* x 3)
(sustituida 5 'x 'x)                        ⇒  error: x no es una lista
(expresion-sustituida 5 'x 'x)              ⇒  5
```

`sustituida` cambia el operador por un número, y el resultado ya no es una expresión; y no acepta una
expresión que es una hoja sola, porque espera una lista. `expresion-sustituida` recorre el árbol de
la expresión, no la lista: solo mira las hojas, y una hoja sola es una expresión como cualquier otra.
Además, con la barrera sigue funcionando con el operador en el medio, y `sustituida` también, pero solo
porque no distingue nada.

**B. `numerica?`.** Los mismos tres casos, con otras respuestas: una constante sí, una variable no, y
una operación si lo son sus dos operandos. Es la pregunta que hay que hacerse antes de llamar a
`valor`: con una variable, `valor` la toma por una operación y `(operador 'x)` es un error.

**C. El polinomio.** `valor-en` junta las dos partes: sustituye `x` por el punto, y la expresión que
queda es numérica, así que `valor` la puede calcular. `impar-en?` es una recursión sobre la lista de
puntos, no sobre el árbol: para cada punto se calcula el valor dos veces, en `a` y en `-a`, y se
comparan con `=`.

::: solucion 4-6-06
:::

**Ambigüedades.**

- **Impar en los puntos, no impar.** Una función es impar si $f(-a) = -f(a)$ para **todo** $a$.
  `impar-en?` solo lo comprueba en los puntos de la lista: una respuesta `#t` no demuestra que el
  polinomio sea impar, y una `#f`, en cambio, sí demuestra que no lo es. Con la lista vacía no hay
  nada que comprobar, y la respuesta es `#t`.
- **El punto 0.** En $a = 0$, la condición dice $f(0) = -f(0)$, es decir, $f(0) = 0$. $x^2$ la cumple
  en 0, aunque no es impar: en 1 vale 1 y en $-1$ también.
- **Números exactos.** Con coeficientes y puntos enteros o racionales, `valor` da números exactos y
  `=` compara sin error de redondeo: $x^3/4$ en 3 vale `27/4`. Con números inexactos, la comparación
  con `=` podría fallar por el redondeo, y habría que comparar con una tolerancia.
- **La potencia.** Es `^`, como en la guía de la cátedra y en el ejercicio 4-6-04; la guía guarda en
  la lista los procedimientos `+` y `expt`, y el curso guarda los símbolos, como en toda la sección.

**Otras soluciones.** `numerica?` e `impar-en?` responden sí o no, y se pueden escribir con `or` y
`and` en lugar de un `cond`, como `subconjunto-con-and?` de la sección 3.8:

::: solucion 4-6-06 con-and
:::

**Lo que viene.** Sustituir reescribe la expresión una vez por cada variable y cada punto. El
proyecto del capítulo 10 evalúa sin reescribir: lleva un **entorno**, una lista de asociación de cada
variable con su valor, y `valor` busca ahí cada variable cuando llega a ella.

**Referencias.** `sustituida` está en el ejemplo 4-5-sustituir, y la tabla de verdad, que da valor a
las variables de la misma manera, en el ejemplo 4-6-tabla-de-verdad; `valor`, en el ejemplo
4-6-valor; `subconjunto-con-and?`, en la sección 3.8.

## Ejercicio 4-6-07 — De árbol a prefija y a infija {#ejercicio-4-6-07}

**Ejemplos primero.** Con tres expresiones, las tres notaciones:

| Expresión | Prefija | Infija |
|---|---|---|
| `8` | `(8)` | `(8)` |
| `(/ 1 2)` | `(/ 1 2)` | `(#\( 1 / 2 #\))` |
| `(* (+ 2 3) (- 7 4))` | `(* + 2 3 - 7 4)` | `(#\( #\( 2 + 3 #\) * #\( 7 - 4 #\) #\))` |

La prefija de `(/ 1 2)` se escribe igual que la expresión: la representación de Scheme **es** la
prefija, con un par de paréntesis por operación. Al quitárselos, `(* + 2 3 - 7 4)` sigue diciendo
qué va con qué, porque cada operador tiene dos operandos, igual que la posfija del ejemplo
4-6-posfija.

**Los casos.** Los de la plantilla «Recursión sobre una expresión»: una constante es la lista de un
elemento, en las cuatro funciones; una operación junta lo de sus dos operandos con el operador, y la
infija, con los dos paréntesis.

**El diseño en cuatro pasos**, con `prefija` y `(* (+ 2 3) (- 7 4))`:

1. El resultado esperado es `(* + 2 3 - 7 4)`.
2. La expresión es una operación: el operador `*` y los operandos `(+ 2 3)` y `(- 7 4)`.
3. Se supone que `prefija` ya da `(+ 2 3)` y `(- 7 4)` para los operandos.
4. Se pegan las dos con `append` y se pone el operador adelante con `cons`.

Es `posfija` con el operador en el otro extremo: el **preorden** de la sección 4.2 en lugar del
posorden. `infija` es el **inorden**: primer operando, operador, segundo operando, y alrededor de los
tres, `(list #\()` y `(list #\))`, porque `append` pega listas.

**Una versión intermedia que falla.** Si `infija` omite los paréntesis, la lista ya no dice qué va con
qué:

```scheme sin-ejecutar
(define (infija e)
  (if (constante? e)
      (list e)
      (append (infija (primer-operando e))
              (list (operador e))
              (infija (segundo-operando e)))))
```

Con `ejemplo` da `(2 + 3 * 7 - 4)`, la misma lista que con `(- (+ 2 (* 3 7)) 4)`: dos árboles
distintos, uno que vale 15 y otro que vale 19, con la misma infija. La prefija y la posfija no tienen
ese problema; la infija sí, y por eso necesita los paréntesis.

**Con un parámetro «sobre».** `prefija-sobre` y `infija-sobre` arman la lista de atrás hacia adelante,
como `posfija-sobre`: lo que va último se pone primero sobre `resto`. En la prefija, el segundo
operando va sobre `resto`, el primero sobre eso, y el operador, con un `cons`, al frente de la lista. En la
infija, el orden es: `#\)`, segundo operando, operador, primer operando y `#\(`. Cada átomo se agrega
con un solo `cons`, sin copiar listas.

::: solucion 4-6-07
:::

**Por qué funciona.** Pensando en una capa: la notación de cada operando ya está bien escrita, y solo
falta ubicar el operador, antes, entre o después de ellas. Las tres notaciones son los tres recorridos
del árbol binario.

**Ambigüedades.** «Todos los paréntesis» se lee aquí como uno por operación, también alrededor de la
expresión entera: así la regla es la misma en todos los nodos. MacLennan devuelve una secuencia de
cadenas; aquí, una lista de números, símbolos y caracteres, y los paréntesis son caracteres para que
no se confundan con los de la lista. Con el operador en el medio, las funciones siguen funcionando porque
usan solo la barrera.

**Otras soluciones.** Con las versiones «sobre» escritas, las otras dos sobran: la prefija de una
expresión es su prefija puesta delante de la lista vacía.

::: solucion 4-6-07 con-sobre
:::

**Referencias.** La posfija, con `append` y con «sobre», está en el ejemplo 4-6-posfija; `preorden`,
`inorden` y `preorden-sobre`, en la sección 4.2; los caracteres, en la sección 1.9. Los paréntesis
justos, sin los que sobran, son el ejercicio 4-6-12.

## Ejercicio 4-6-08 — Gramáticas como reconocedores {#ejercicio-4-6-08}

**Ejemplos primero.** Con `(string->list "-12")`, que es la lista `(#\- #\1 #\2)`:

| Dato | `entero-sin-signo?` | `entero?` | `numero-real?` |
|---|---|---|---|
| `"2026"` | `#t` | `#t` | `#t` |
| `"-12"` | `#f` | `#t` | `#t` |
| `"43."` | `#f` | `#f` | `#t` |
| `".43"` | `#f` | `#f` | `#t` |
| `"."` | `#f` | `#f` | `#f` |
| `""` | `#f` | `#f` | `#f` |

Y con expresiones: `(* (+ 2 3) (- 7 4))` es prefija, `((2 + 3) * (7 - 4))` es infija,
`((2 3 +) (7 4 -) *)` es posfija con paréntesis, y `(2 3 + 7 4 - *)`, la secuencia posfija plana.

**De la gramática a la función.** Cada marca de la notación se traduce siempre igual:

| En la gramática | En la función |
|---|---|
| dos producciones separadas por la barra (una u otra) | `or`, o un `cond` con una cláusula por producción |
| `a b` (una detrás de otra) | `and`: el primero es `a`, y el resto es `b` |
| `{ a }` (cero o más) | una recursión cuyo caso base, la lista vacía, responde `#t` |
| `[ a ]` (optativa) | un `or`: sin la `a`, o con la `a` y lo que sigue |
| un símbolo terminal, como `.` | una comparación: `(char=? (car l) #\.)` |
| otra categoría | una llamada a su función |

**A. Los números.** `cifras?` es «cero o más»: la lista vacía sirve, y si no, el primer carácter es una
cifra y el resto son cifras. `entero-sin-signo?` es «una cifra y después cifras»: la `(pair? l)` va
primero, porque una lista vacía no tiene primer carácter. `entero?` tiene el signo optativo, y por eso
es un `or`: o la lista entera es un entero sin signo, o empieza con un signo y lo que sigue lo es.

**Pensar en una capa**, con `resto-real?` y `"3.5"`: el primer carácter es una cifra, y se supone que
`resto-real?` ya responde bien con `".5"`. Con `".5"`, el primer carácter es el punto, y después
tienen que venir solo cifras, `cifras?` de `"5"`. La función lee cifras mientras las hay, y el punto,
si aparece, solo puede aparecer una vez: después de él, `cifras?` ya no acepta otro.

**Una versión intermedia que falla.** La gramática más corta, y la primera que se piensa, es
«signo optativo, cifras, y optativos el punto y más cifras»:

```scheme sin-ejecutar
(define (numero-real? l)
  (or (real-sin-signo? l)
      (and (pair? l) (signo? (car l)) (real-sin-signo? (cdr l)))))

(define (real-sin-signo? l)
  (resto-real? l))
```

Acepta todos los reales del enunciado, pero también `"."`, `"-"` y la lista vacía, que no tienen
ninguna cifra. La condición «al menos una cifra a algún lado del punto» obliga a separar dos casos: o
el real empieza con una cifra, y después viene `resto-real`, o empieza con el punto, y después tiene
que haber al menos una cifra. Son las dos producciones de `real-sin-signo`.

**B. Las tres notaciones.** Las tres funciones son la misma, con el operador en otro lugar:
`(car s)`, `(cadr s)` o `(caddr s)`. Reciben un dato cualquiera y no tienen barrera: el reconocedor de
una representación es la definición de esa representación, como `arbol-nario?` en el ejercicio 4-4-02.
`tres-elementos?` va primero, para que los `car` nunca se apliquen a algo que no es una lista de tres
elementos. Cada función rechaza a las otras dos notaciones, salvo en un caso: un número solo es una
expresión en las tres.

**C. La posfija sin paréntesis.** La gramática dice que una secuencia posfija termina con un operador
y que antes tiene dos secuencias posfijas, pero no dice dónde termina la primera. Para `(7 4 1 - -)`,
habría que probar cada corte posible. Contar evita los cortes. Se lee de izquierda a derecha y se
lleva la cuenta de cuántas expresiones completas hay, todavía sin usar:

- un número es una expresión completa: una más;
- un operador toma las dos últimas y las junta en una: una menos, y necesita que haya al menos dos.

La secuencia es una expresión posfija si al final queda exactamente una. Con `(2 3 + 7 4 - *)`:

| Leído | `2` | `3` | `+` | `7` | `4` | `-` | `*` |
|---|---|---|---|---|---|---|---|
| Completas | 1 | 2 | 1 | 2 | 3 | 2 | 1 |

Con `(2 3)` quedan dos, y con `(2 +)` el operador encuentra una sola. La cuenta es la altura de la pila
de una calculadora posfija: el reconocedor sabe cuántos números habría apilados, sin calcularlos.
Evaluar la posfija con una pila es una de las etapas del proyecto del capítulo 10.

::: solucion 4-6-08
:::

**Una pregunta de *Concrete Abstractions*.** La aplicación de Scheme, `(f a b)`, es una lista de una o
más expresiones. Algunos autores la describen como «una expresión seguida de cero o más expresiones»,
`( expresion { expresion } )`, que dice lo mismo con más palabras. Hay dos razones para preferirlo. La
primera: la primera expresión no cumple el mismo papel que las demás. Es el procedimiento, y las otras
son sus argumentos, que pueden ser cero, como en `(f)`. Escrita así, la gramática separa lo que el
evaluador va a tratar distinto. La segunda: en una notación que solo tiene «cero o más», como la de
este ejercicio, «una o más» se escribe justamente así, `a { a }`. Es la producción de
`entero-sin-signo`, una cifra seguida de cifras.

**Otras soluciones.** Invertida, una secuencia posfija es una secuencia prefija con los operandos
intercambiados: `(2 3 + 7 4 - *)` da `(* - 4 7 + 3 2)`. Intercambiar los dos operandos de cada operador no cambia si
la secuencia está completa, así que `secuencia-posfija?` puede invertir la lista y usar la cuenta de
`prefijas-seguidas?`, del ejercicio 4-6-05.

::: solucion 4-6-08 dada-vuelta
:::

**Referencias.** La gramática de las expresiones está en la sección, y la posfija, en el ejemplo
4-6-posfija. El ejercicio 4-6-05 reconoce expresiones infijas y la prefija sin paréntesis; el 4-6-09,
las formas `let` y `cond`; el 4-6-13, una gramática que se reconoce mirando los dos extremos a la vez.
`string->list`, que desarma una cadena en sus caracteres, está en la sección 1.3, y los caracteres y
`char=?`, en la 1.9.

## Ejercicio 4-6-09 — ¿Es un let bien formado? {#ejercicio-4-6-09}

**Ejemplos primero.**

- `(let-bien-formado? '(let ((x 1) (y 2)) (+ x y)))` es `#t`: dos ligaduras y una expresión.
- `(let-bien-formado? '(let () 5))` es `#t`: las ligaduras pueden ser cero.
- `(let-bien-formado? '(let bucle ((i 0)) (bucle (+ i 1))))` es `#t`: un `let` con nombre.
- `(let-bien-formado? '(let ((x 1)) x x))` es `#f`: el cuerpo tiene dos expresiones.
- `(cond-bien-formado? '(cond (else 7)))` es `#t`, y `(cond-bien-formado? '(cond))`, `#f`.
- `(cond-bien-formado? '(cond (else 1) (#t 2)))` es `#f`: el `else` no es la última cláusula.

**El dato y la forma.** Citada, `'(let ((x 1)) x)` es una lista de tres elementos: el símbolo `let`,
la lista `((x 1))` y el símbolo `x`. Los reconocedores la miran como cualquier lista, con `car`,
`cadr` y `length`, igual que los de los ejercicios 4-4-02 y 4-6-08. Nunca la evalúan: `x` no tiene que
estar definida.

**`let`: el largo elige la producción.** Las dos producciones de `let` se distinguen por el largo:
tres elementos, el `let` común; cuatro, el `let` con nombre. Pero cuatro elementos también tiene
`(let ((x 1)) x x)`, que está mal. Lo que decide es el segundo elemento: en un `let` con nombre es un
símbolo, y en el otro, una lista de ligaduras. `(nombre? (cadr x))` hace esa pregunta, y el cuerpo
doble queda rechazado. `ligaduras?` es «cero o más ligaduras entre paréntesis»: la plantilla de una
lista, con `#t` para la lista vacía, como `cifras?` en el ejercicio 4-6-08.

**`cond`: el `else` solo al final.** La gramática lo dice con la recursión de `clausulas`: si queda una
sola cláusula, es la final, que puede ser un `else`; si quedan más, la primera tiene que ser una
cláusula común, y el resto, más cláusulas. **El diseño en cuatro pasos**, con
`((< n 0) 'negativo) (else 'otro)`:

1. La respuesta es `#t`.
2. Quedan dos cláusulas: la primera es `((< n 0) 'negativo)`, y el resto, `((else 'otro))`.
3. Se supone que `clausulas?` ya responde `#t` con el resto, que es una sola cláusula final.
4. Falta que la primera sea una cláusula común, y lo es.

**Una versión intermedia que falla.** Leer `clausulas` como «cero o más cláusulas, cada una común o
`else`» da una función más corta:

```scheme sin-ejecutar
(define (clausulas? l)
  (or (null? l)
      (and (clausula-final? (car l))
           (clausulas? (cdr l)))))
```

Acepta `(cond)`, sin cláusulas, y `(cond (else 1) (#t 2))`, con el `else` en el medio. Las dos cosas
que faltan son las que la gramática pide: al menos una cláusula, y el `else` solo en la última. Por
eso el caso base es la lista de **una** cláusula, y la lista vacía responde `#f`.

**Por qué `prueba?` excluye a `else`.** Sin esa condición, `(else 1)` sería también una cláusula
común, con la prueba `else`, y `(cond (else 1) (#t 2))` volvería a pasar. La gramática de R5RS hace lo
mismo: `else` no puede ser la prueba de una cláusula común.

::: solucion 4-6-09
:::

**Ambigüedades y lo que la gramática deja afuera.**

- **Las expresiones de adentro.** `expresion?` acepta cualquier dato sin mirarlo, así que
  `(let ((x (if))) x)` está bien formado para este reconocedor. Un reconocedor de todo Scheme pondría
  ahí la función que reconoce una expresión, que a su vez llamaría a `let-bien-formado?` y a
  `cond-bien-formado?`. *Concrete Abstractions* escribe esa gramática completa para un Scheme
  reducido.
- **Lo que R5RS permite y el curso no.** R5RS acepta varias expresiones en el cuerpo de un `let` y en
  cada cláusula; la Parte I usa una sola. También acepta las definiciones internas antes de la
  expresión del cuerpo, que el curso sí usa: agregarlas es cambiar `expresion` por
  `cuerpo = { definicion } expresion` en las dos producciones de `let`. Y acepta las cláusulas con
  `=>` de la sección 1.6, y las que tienen solo una prueba: serían dos producciones más de
  `clausula`.
- **Lo que una gramática no puede decir.** En R5RS es un error ligar dos veces el mismo nombre en un
  `let`: `(let ((x 1) (x 2)) x)` respeta la gramática y está mal. Una gramática como esta describe la
  forma de cada parte, pero no compara una parte con otra. Esa condición se comprueba aparte, por
  ejemplo con `pertenece?` de la sección 3.2 sobre la lista de los nombres.

**Otras soluciones.** Un `let` con nombre es un `let` común con un símbolo de más en el segundo lugar.
Si se lo quita, lo que queda tiene que ser un `let` bien formado, y la función puede llamarse a sí misma
con `(cons 'let (cddr x))` en lugar de repetir las preguntas por las ligaduras y el cuerpo.

::: solucion 4-6-09 sin-el-nombre
:::

**Referencias.** `cond`, sus cláusulas y `else` están en la sección 1.6; `let`, en la 1.7, y el `let`
con nombre, en la 1.8. La notación de las gramáticas, `{ }` y `[ ]`, está en el ejercicio 4-6-08.

## Ejercicio 4-6-10 — Las apariciones de cada identificador {#ejercicio-4-6-10}

**Ejemplos primero.** Para la parte A:

- `(frecuencias-de-identificadores 8)` es `()`: una constante no tiene identificadores.
- `(frecuencias-de-identificadores 'z)` es `((z . 1))`.
- `(frecuencias-de-identificadores '(+ b (* a b)))` es `((b . 2) (a . 1))`: `b` aparece primero, a
  la izquierda.
- Con la expresión de MacLennan, `((a . 2) (x . 2) (b . 1) (c . 1))`.

**Los casos.** Con identificadores, la plantilla «Recursión sobre una expresión» tiene tres preguntas,
una por cada forma de la expresión: una constante, una variable y una operación. Las dos primeras son
hojas, y por eso van antes que la operación: no tienen operador ni operandos.

**El diseño en cuatro pasos**, con `(+ b (* a b))`:

1. El resultado esperado es `((b . 2) (a . 1))`.
2. La expresión es una operación, con los operandos `b` y `(* a b)`.
3. Se supone que la función ya da `((b . 1))` para el primero y `((a . 1) (b . 1))` para el segundo.
4. Hay que **sumar** las dos tablas: cada par de la segunda suma su cantidad a la del mismo
   identificador en la primera, o va al final si no estaba.

El paso 4 es un problema de tablas, y se resuelve con dos funciones auxiliares, sin la barrera.
`con-mas` agrega `n` apariciones de un identificador: busca su cuenta con `valor-de`, con 0 por
omisión, y la reemplaza con `sobrescrita`, que pone al final un par nuevo. `sumadas` recorre la
segunda tabla y agrega cada par a la primera.

**Una versión intermedia que falla.** Si `sumadas` pega las dos tablas con `append`, los
identificadores repetidos quedan en dos pares:

```scheme sin-ejecutar
(define (sumadas t1 t2)
  (append t1 t2))
```

Con `(+ b (* a b))` da `((b . 1) (a . 1) (b . 1))`. Una tabla tiene un par por identificador, y `b`
tiene dos.

**Parte B: la sintaxis abstracta.** Un programa tiene tres variantes, y cada una se reconoce de
manera distinta. `si` y `para` llevan su etiqueta, como las variantes de la sección 4.1: `si?`
pregunta si el programa es un par cuyo primer elemento es el símbolo `si`. El `pair?` va primero,
porque un programa también puede ser un número o un identificador. Lo que no es un `si` ni un `para`
es una expresión, y por eso esa variante va en el `else`. `simbolos-de-expresion` es la parte A con
conjuntos: una variable da un conjunto de un elemento, y una operación une los de sus operandos.

**El diseño de `simbolos-usados`**, con `(para i 1 n (si (< i k) (* i i) k))`:

1. El resultado esperado es un conjunto con `i`, `k` y `n`.
2. Es un `para`: la variable `i`, las expresiones `1` y `n`, y el cuerpo, un `si`.
3. Se supone que la función ya da `i` y `k`, en algún orden, para el cuerpo.
4. Se unen los símbolos de `desde`, de `hasta` y del cuerpo, y se agrega la variable.

::: solucion 4-6-10
:::

**Por qué funciona.** Pensando en una capa, en las dos partes: lo de cada parte del dato ya está
calculado, y solo falta juntarlo. En la parte A se juntan dos tablas sumando las cuentas, y en la B,
conjuntos con `union`. Cada variante del programa tiene su cláusula, y cada cláusula llama a la
función que corresponde al tipo de cada parte: `simbolos-de-expresion` para una expresión y
`simbolos-usados` para un programa.

**Ambigüedades.** Los operadores también son símbolos, pero no son identificadores: la parte A mira
solo las hojas, y un operador nunca es una hoja. La variable de un `para` cuenta como usada aunque el
cuerpo no la nombre. Un programa no tiene `si` ni `para` adentro de una expresión: la condición de un
`si` es una expresión, sin variantes de programa.

**Otras soluciones.** La tabla se puede llevar como parámetro «sobre», como en `posfija-sobre`: el
primer operando se recorre con la tabla de lo ya visto, y el segundo, con la que devuelve el primero.
Así no hace falta sumar tablas: alcanza con `anotada`, de la sección 3.9, que agrega una aparición
por vez.

::: solucion 4-6-10 con-sobre
:::

También se puede separar en dos pasos: primero la lista de los identificadores, con repeticiones y de
izquierda a derecha, y después su tabla, con `frecuencias-por-conteo` de la sección 3.9. Esa función
cuenta los elementos distintos en el orden de su primera aparición, porque `sin-repetidos` conserva
la primera de cada uno.

::: solucion 4-6-10 con-lista
:::

**Referencias.** Las tablas de frecuencias, `valor-de`, `sobrescrita`, `anotada` y
`frecuencias-por-conteo` están en el ejemplo 3-9-frecuencias; `agregado` y `union`, en la sección 3.8;
los registros con etiqueta y sus predicados, en la 4.1. Dar a cada identificador un **valor** con una
tabla, en lugar de contar sus apariciones, es tarea del proyecto del capítulo 10.

## Ejercicio 4-6-11 — Reglas de reescritura {#ejercicio-4-6-11}

**Parte A: los árboles.** Cada expresión se escribe con la operación que se hace última en la raíz. Las
respuestas están en la tabla, debajo de la solución. Ninguno de los cinco términos está en forma
normal: todos tienen alguna cifra distinta de 0.

**Ejemplos primero.** Un cálculo completo, el de $2 + 1$, con la regla de cada paso:

```text
(+ 2 1)
=> (+ (s 1) 1)         la cifra 2, en el primer operando
=> (s (+ 1 1))         (+ (s m) n), en la raíz
=> (s (+ (s 0) 1))     la cifra 1, adentro del sucesor
=> (s (s (+ 0 1)))     (+ (s m) n)
=> (s (s 1))           (+ 0 n)
=> (s (s (s 0)))       la cifra 1
```

El último término no tiene ninguna cifra distinta de 0 ni ninguna operación: es la forma normal, el
3. En el tercer paso, el término `(s (+ 1 1))` no es reducible en la raíz, porque ninguna regla
empieza con `s`, y el paso baja al término de adentro.

**Los casos de las reglas.** Una pregunta por cada forma del término, como en la plantilla de la
sección:

1. una cifra: se reescribe si no es 0;
2. un sucesor: nunca, en la raíz;
3. un numeral decimal: siempre;
4. una suma o un producto: si el primer operando es `0` o un sucesor;
5. una resta: si el segundo operando es `0`, o si los dos son sucesores.

`reescrito-en-la-raiz` tiene los mismos casos, y en cada uno arma el lado derecho de la regla con los
constructores. Solo se llama cuando `reducible-en-la-raiz?` dice `#t`, así que no necesita ver otros
casos.

**El diseño en cuatro pasos** de `reescrito`, con `(* (+ 2 1) 4)`:

1. El resultado esperado es `(* (+ (s 1) 1) 4)`.
2. Es una operación, y ninguna regla se aplica a la raíz: el primer operando es una suma, no `0` ni un
   sucesor.
3. Se supone que `reescrito` ya da `(+ (s 1) 1)` para el primer operando, que es reducible.
4. Se arma de nuevo la operación, con el mismo operador, el operando reescrito y el segundo operando
   sin tocar.

Si el primer operando no fuera reducible, el paso se haría en el segundo. `forma-normal` repite
`reescrito` mientras `reducible?` diga `#t`.

**Una versión intermedia que falla.** Si `reescrito` olvida que un sucesor tiene un solo término
adentro, lo trata como una operación:

```scheme sin-ejecutar
(define (reescrito t)
  (cond ((reducible-en-la-raiz? t) (reescrito-en-la-raiz t))
        ((reducible? (primer-operando t))
         (crea-operacion (operador t)
                         (reescrito (primer-operando t))
                         (segundo-operando t)))
        (else (crea-operacion (operador t)
                              (primer-operando t)
                              (reescrito (segundo-operando t))))))
```

Con `(s (+ 0 3))`, `primer-operando` da `(+ 0 3)`, que sí es reducible, pero `segundo-operando` pide
el tercer elemento de una lista de dos, y da un error. Un sucesor es otra forma del término, y
necesita su propia pregunta.

**La forma normal de los cinco términos.** Con las reglas, `(s 2)` llega a `(s (s (s 0)))`, el 3;
`(+ 1 (s 0))`, al 2; `(* (s (+ 1 1)) 4)`, al 12; `(* 3 2)`, al 6, y `(* (- 2 1) 3)`, al 3. Son los
valores de las expresiones: las reglas calculan.

**Los numerales decimales.** `(decimal 1 2)` se reescribe como $1 \times 10 + 2$, con el diez escrito
`(s 9)`, porque ningún término es el número 10. Las cifras de adentro de un numeral no se reescriben
por separado: un numeral siempre es reducible en la raíz, así que el paso nunca baja a sus cifras, y
el 1 y el 2 de `(decimal 1 2)` no se confunden con dos términos.

::: solucion 4-6-11
:::

**Por qué funciona.** Pensando en una capa: cada regla cambia un término por otro que vale lo mismo,
pero más cerca de los sucesores. `(+ (s m) n)` y `(s (+ m n))` valen $(m + 1) + n$ y $(m + n) + 1$.
Repetir el paso nunca cambia el valor, y cuando ya no queda nada que reescribir, el término es un
numeral con sucesores, salvo en una resta que no alcanza, como se ve enseguida.

**Ambigüedades.** La resta de un número más grande no tiene regla: `(forma-normal '(- 2 3))` es
`(- 0 (s 0))`, una forma normal que no es un numeral. Es la decisión de este ejercicio, porque los
naturales no tienen negativos. Otra opción es la **resta truncada**, que da 0 cuando no alcanza, con
una regla más: `(- 0 n)` se reescribe como `0`. Tampoco hay reglas para `/`: un cociente queda en la
forma normal con sus operandos reescritos.

**El orden de los pasos.** La estrategia, el primer lugar reducible en preorden, es una elección.
MacLennan muestra que con cadenas el orden cambiaba el resultado, porque `2 + 3 × 5` se podía leer de
dos maneras. Con árboles no pasa: cada término tiene una sola lectura, y estas reglas llegan a la misma
forma normal en cualquier orden. Que el resultado no dependa del orden, y que algunos órdenes lleguen
a la forma normal cuando otros no terminan, es el tema de la sección 6.5, con el cálculo lambda.

**Otras soluciones.** `reescrito` pregunta `reducible?` en cada nivel, y esa pregunta recorre el
subárbol entero: cada paso recorre el término muchas veces. Una función que intenta el paso y devuelve
`#f` si no encuentra dónde darlo hace las dos cosas en un solo recorrido, y `reducible?` sale de ella:

::: solucion 4-6-11 una-pasada
:::

**Referencias.** Los naturales escritos como datos, con un cero y un sucesor, están en el ejercicio
4-1-42; el recorrido en preorden, en la sección 4.2; la barrera y la plantilla, en esta sección. La
forma normal y las estrategias de reducción vuelven en la sección 6.5.

## Ejercicio 4-6-12 — Los paréntesis justos {#ejercicio-4-6-12}

**Lo que muestra la tabla.** Un par de paréntesis es necesario cuando, sin él, la cuenta se leería
como otro árbol. A veces el otro árbol vale distinto, como $7 - (4 - 1)$; a veces vale lo mismo, como
$1 + (2 + 3)$, porque la suma es asociativa. `infija-justa` conserva el árbol, así que pone los
paréntesis en los dos casos. Las respuestas, con su explicación, están debajo de la solución.

**Ejemplos primero.**

- `(infija-justa '(+ 1 2))` es `(1 + 2)`: la expresión entera no lleva paréntesis.
- `(infija-justa '(+ (* 1 2) 3))` es `(1 * 2 + 3)`: el producto ya se hace primero.
- `(infija-justa '(* (+ 1 2) 3))` es `(#\( 1 + 2 #\) * 3)`: sin paréntesis, el producto tomaría el 2.
- `(infija-justa '(- (- 7 4) 1))` es `(7 - 4 - 1)`: la resta de la izquierda ya se agrupa primero.
- `(infija-justa '(- 7 (- 4 1)))` es `(7 - #\( 4 - 1 #\))`: la de la derecha, no.

**La pregunta de cada operando.** Lo que decide los paréntesis no es la operación, sino la relación
entre una operación y su operando. Con el operador `op`, de precedencia $p$:

1. un operando que es una constante nunca lleva paréntesis;
2. el **primer** operando los lleva si su operador tiene precedencia menor que $p$;
3. el **segundo** operando los lleva si su operador tiene precedencia menor que $p$ o igual: por la
   agrupación a izquierda, `a - b - c` es `(a - b) - c`, así que una operación de la misma
   precedencia a la derecha necesita sus paréntesis.

Las dos reglas se vuelven una si se pasa al operando la **precedencia mínima** que puede tener sin
paréntesis: $p$ para el primero y $p + 1$ para el segundo. `operando-justo` recibe esa mínima, y
`precedencia` da 1 para `+` y `-`, y 2 para `*` y `/`.

**El diseño en cuatro pasos**, con `(* (+ 1 2) 3)`:

1. El resultado esperado es `(#\( 1 + 2 #\) * 3)`.
2. Es una operación de precedencia 2, con los operandos `(+ 1 2)` y `3`.
3. Se supone que `infija-justa` ya da `(1 + 2)` y `(3)` para los operandos.
4. El primero tiene precedencia 1, menor que 2: va entre paréntesis. El segundo es una constante. Se
   pegan con el operador en el medio.

**Una versión intermedia que falla.** Si los dos operandos se tratan igual, con la misma mínima $p$,
la resta pierde los paréntesis de la derecha:

```scheme sin-ejecutar
        (append (operando-justo (primer-operando e) p)
                (list (operador e))
                (operando-justo (segundo-operando e) p))
```

Con `(- 7 (- 4 1))` da `(7 - 4 - 1)`, que se lee $(7 - 4) - 1$ y vale 2 en lugar de 4. La
asociatividad a izquierda hace que los dos lados no sean simétricos.

::: solucion 4-6-12
:::

**Por qué funciona.** Pensando en una capa: la infija justa de cada operando ya está escrita, y es
correcta como cuenta suelta. Lo único que puede fallar al ponerla junto a un operador es que el
operador le «robe» un número de un extremo; eso pasa exactamente cuando el operando tiene menos
precedencia que el operador, o la misma y está a la derecha. Los paréntesis lo impiden, y no se
necesitan en ningún otro caso.

**Ambigüedades.** «Mínimos» puede querer decir «los que conservan el valor» o «los que conservan el
árbol». Con la primera lectura, `1 + (2 + 3)` iría sin paréntesis, porque la suma y el producto son
asociativos; pero `infija-justa` tendría que conocer qué operaciones lo son, y la lista ya no
permitiría volver al mismo árbol. Este ejercicio usa la segunda lectura.

**Otras soluciones.** Con un parámetro «sobre», como `infija-sobre` del ejercicio 4-6-07: el operando
que lleva paréntesis pone el que cierra sobre `resto` y el que abre adelante, y nada se copia con
`append`.

::: solucion 4-6-12 con-sobre
:::

**Referencias.** La infija con todos los paréntesis es el ejercicio 4-6-07; el inorden, de la sección
4.2. Leer una infija con precedencia y armar su árbol es el camino inverso, y es parte del proyecto
del capítulo 10.

## Ejercicio 4-6-13 — Capicúas de paridad alternada {#ejercicio-4-6-13}

**Ejemplos primero.**

| Secuencia | ¿Alterna? | ¿Capicúa? | `capicua-alternada?` |
|---|---|---|---|
| `(5)` | sí | sí | `#t` |
| `(1 2 1)` | sí | sí | `#t` |
| `(4 7 0 7 4)` | sí | sí | `#t` |
| `(1 3 1)` | no | sí | `#f` |
| `(1 2 2 1)` | no | sí | `#f` |
| `(1 2 1 2)` | sí | no | `#f` |
| `(1 2 3 4 5)` | sí | no | `#f` |

Todas las que dan `#t` tienen largo impar, y no es casualidad: se ve al final.

**A. La gramática, desde afuera hacia adentro.** Una capicúa de más de una cifra empieza y termina
con la misma cifra, y lo que queda en el medio también es capicúa. Para que además alterne, la cifra
que sigue a la primera tiene que ser de la otra paridad: si la de afuera es par, lo de adentro empieza
con una impar, y como también es capicúa, termina con la misma impar, que queda justo antes de la par
del final. Así, la gramática necesita dos categorías, según la paridad de la primera cifra:

```text
capicua-alternada  =  empieza-par  |  empieza-impar
empieza-par        =  0 | 2 | 4 | 6 | 8
                   |  0 empieza-impar 0  |  2 empieza-impar 2  |  4 empieza-impar 4
                   |  6 empieza-impar 6  |  8 empieza-impar 8
empieza-impar      =  1 | 3 | 5 | 7 | 9
                   |  1 empieza-par 1  |  3 empieza-par 3  |  5 empieza-par 5
                   |  7 empieza-par 7  |  9 empieza-par 9
```

**Una gramática que falla.** Sería más corto escribir `empieza-par = cifra-par empieza-impar
cifra-par`, pero esa producción acepta `0 1 2`: las dos cifras de afuera son pares, aunque distintas.
Una gramática no puede decir «la misma cifra que al principio» con una sola producción: tiene que
nombrar cada cifra, y por eso hay cinco producciones para cada paridad.

**Por qué el largo es impar.** Lo dice la gramática: los casos base tienen una cifra, y cada producción
recursiva agrega dos, una de cada lado. También se ve sin ella. Si la secuencia alterna, las cifras de
los lugares 1, 3, 5… tienen la paridad de la primera, y las de los lugares 2, 4, 6…, la otra. Si es
capicúa, la última es igual a la primera, así que tiene su paridad y está en un lugar impar. El largo
es el lugar de la última: es impar. Una secuencia de largo par, como `(1 2 1 2)`, puede alternar o ser
capicúa, pero nunca las dos cosas.

**B. Una función por categoría.** `empieza-par?` traduce las dos formas de su categoría:

1. una sola cifra par;
2. una cifra par, lo de adentro empezando con impar, y la misma cifra al final.

Las preguntas, en orden: la lista no es vacía, la primera es una cifra par, y o no hay nada más, o la
última es igual a la primera y lo de adentro cumple `empieza-impar?`. `ultimo` da la última cifra, y
`sin-extremos`, lo de adentro: `(sin-ultimo (cdr l))`. `empieza-impar?` es la misma función con las
paridades cambiadas, y las dos se llaman entre sí, como `par?` e `impar?` en la sección 1.8.

**El diseño en cuatro pasos**, con `(4 7 0 7 4)`:

1. La respuesta es `#t`.
2. La primera cifra, 4, es par, la última también es 4, y lo de adentro es `(7 0 7)`.
3. Se supone que `empieza-impar?` ya responde `#t` con `(7 0 7)`.
4. Con las dos puntas iguales y pares, y lo de adentro bien, la respuesta es `#t`.

La recursión achica la lista por las dos puntas a la vez: es la gramática leída de afuera hacia
adentro.

**Una versión intermedia que falla.** Sin la pregunta por la cifra sola,

```scheme sin-ejecutar
(define (empieza-par? l)
  (and (pair? l)
       (cifra-par? (car l))
       (eqv? (car l) (ultimo l))
       (empieza-impar? (sin-extremos l))))
```

no hay caso base: con `(4)`, la primera y la última son la misma cifra, y `sin-extremos` le pide
`sin-ultimo` a la lista vacía, que es un error. La primera producción de cada categoría, la de una
cifra, es el caso base, y no se puede saltear. La comparación de las puntas usa `eqv?` y no `=`: con
`(1 2 a)`, `(= 1 'a)` sería un error, y un reconocedor tiene que responder `#f`.

::: solucion 4-6-13
:::

**Lo que Verificar no ve.** Verificar prueba `capicua-alternada?`, pero no lee la gramática de A ni
comprueba que haya una función por categoría.

**El costo.** Cada nivel recorre la lista dos veces, una con `ultimo` y otra con `sin-ultimo`, y hay
tantos niveles como la mitad del largo: el trabajo crece con el cuadrado del largo. Con secuencias de
pocas cifras no se nota.

**Otras soluciones.** Las dos condiciones se pueden comprobar por separado. `alternada?` recorre la
lista de izquierda a derecha y compara cada cifra con la siguiente, y `capicua?` es la del ejercicio
3-3-02: la lista es igual a su reversa. Cada recorrido es lineal. La gramática junta las dos
condiciones en una sola estructura; esta solución las separa, y cada una, por separado, se comprueba
con un recorrido. Que una
secuencia alterne se ve leyéndola de izquierda a derecha, recordando solo la paridad de la última
cifra; que sea capicúa obliga a comparar las dos puntas.

::: solucion 4-6-13 dos-condiciones
:::

**Referencias.** `capicua?` sobre listas está en el ejercicio 3-3-02, y sobre los dígitos de un número,
en el 1-8-30; `ultimo` y `sin-ultimo`, en el 3-2-10; la recursión mutua de `par?` e `impar?`, en la
sección 1.8; la notación de las gramáticas, en el ejercicio 4-6-08.

## Ejercicio 4-6-14 — El tipo de cada parámetro {#ejercicio-4-6-14}

**Ejemplos primero.**

- Con `(define (f a b) (+ a b))`, los dos son argumentos de `+`: `((a . numero) (b . numero))`.
- Con `(define (dos-veces f x) (f (f x)))`, `f` está dos veces en posición de operador, y `x` solo se
  pasa a `f`: `((f . procedimiento) (x . desconocido))`.
- Con `(define (raro v) (+ v (length v)))`, `v` es un número para `+` y una lista para `length`:
  `((v . conflicto))`.
- Con `(define (con-cita a b) (cons 'a (* b b)))`, la `a` está citada: es un símbolo del dato, no el
  parámetro. Queda `((a . desconocido) (b . numero))`.

**Los casos.** El cuerpo es una S-expresión, y cada lista que no es una cita es una **aplicación**: su
primer elemento es el operador, y el resto, los argumentos. Hay tres clases de lugares donde un
parámetro puede estar:

1. en posición de operador: es un uso como procedimiento;
2. como argumento atómico de un operador: es un uso de la clase que pide ese operador, si pide alguna;
3. adentro de un argumento que es una lista, o de un operador que es una lista: hay que recorrerlo.

La lista de argumentos se recorre con las tres preguntas de la sección 4.5: la lista vacía, un
primero que es un átomo y un primero que es una lista.

**La tabla que se lleva.** Los usos de un parámetro están dispersos por todo el cuerpo, y su tipo
depende de todos ellos. Por eso el recorrido lleva una tabla, como las de la sección 3.9, que empieza
con cada parámetro en `desconocido` y se anota en cada uso. `combinado` decide el tipo nuevo:
`ninguno` no cambia nada; desde `desconocido` se pasa al tipo del uso; el mismo tipo queda igual, y
dos tipos distintos dan `conflicto`, que ya no cambia. `anotado` busca el tipo viejo con `valor-de` y
lo reemplaza con `sobrescrita`; si el átomo no está en la tabla, como un número o el nombre de una
primitiva, la deja igual.

**El diseño en cuatro pasos** de `usos-en`, con `(h (car h) k)` y la tabla
`((h . desconocido) (k . desconocido))`:

1. El resultado esperado es `((h . conflicto) (k . desconocido))`.
2. Es una aplicación: el operador `h` y los argumentos `(car h)` y `k`.
3. Se supone que `usos-en` ya anota los usos de adentro de `(car h)`: `h` como lista.
4. Se anota el operador, `h` como procedimiento; después, cada argumento: `(car h)` se recorre, y
   `k`, argumento de `h`, que no pide nada, queda como estaba. `h` tuvo dos usos distintos.

**Una versión intermedia que falla.** Sin la pregunta por la cita, `'a` se recorre como una
aplicación más, porque es la lista `(quote a)`:

```scheme sin-ejecutar
(define (usos-en x tabla)
  (if (atomo? x)
      tabla
      (usos-en-argumentos (car x)
                          (cdr x)
                          (usos-del-operador (car x) tabla))))
```

Con `(define (con-cita a b) (cons 'a (* b b)))` no da error, pero `quote` queda en posición de
operador y la `a` como su argumento, y `quote` no pide nada. Parece funcionar. El error aparece con una
lista citada cuyo primer elemento es un parámetro: con `'(a b)`, `a` queda en posición de operador, y
la función lo anota como procedimiento.

::: solucion 4-6-14
:::

**Por qué funciona.** Pensando en una capa: para cada argumento que es una lista, la llamada recursiva
ya anotó todo lo que hay adentro, y solo falta anotar lo de esta aplicación, el operador y los
argumentos atómicos. Como la tabla pasa de una llamada a la siguiente, ningún uso se pierde.

**Ambigüedades.** El ejercicio original, de un curso que usaba Logo como base, tiene también el tipo
«palabra». En Scheme no hay palabras: sus primitivas reciben símbolos, cadenas o caracteres, y el
ejercicio se queda con los cinco tipos de la lista. Los procedimientos que piden cada tipo son una
elección: con `cons`, que pide una lista solo en el segundo argumento, habría que mirar la posición,
y por eso no está. `if` y `cond` no son procedimientos, pero el recorrido los trata igual: no piden
nada, y sus partes se recorren. Un `lambda` o un `let` que volvieran a usar el nombre de un parámetro
lo taparían, y el recorrido no lo sabría ver: por eso el enunciado los excluye. Hacerlo bien es tarea
de un evaluador, como el del capítulo 10.

**Otras soluciones.** El recorrido y la tabla se pueden separar. Primero se junta la lista de todos
los usos, cada uno un par con el átomo y el tipo que pide, sin mirar si es un parámetro; después, para
cada parámetro, se combinan sus usos desde `desconocido`:

::: solucion 4-6-14 lista-de-usos
:::

**Referencias.** La plantilla de tres preguntas y `atomo?` están en la sección 4.5; las tablas,
`valor-de` y `sobrescrita`, en la 3.9; los programas citados como datos, en el ejemplo
4-6-arboles-de-expresion.

## Ejercicio 4-6-15 — Expresiones de conjuntos como árboles {#ejercicio-4-6-15}

**Ejemplos primero.** Con $A$ = `(conjunto 1 2 3 4)` y $B$ = `(conjunto 3 4 5)`:

| Expresión | Valor, en algún orden |
|---|---|
| `(conjunto 1 2 3 4)` | `(1 2 3 4)` |
| `(union A B)` | `(1 2 3 4 5)` |
| `(interseccion A B)` | `(3 4)` |
| `(diferencia A B)` | `(1 2)` |
| `(producto (conjunto 1 2) (conjunto a b))` | `((1 a) (1 b) (2 a) (2 b))` |
| `(complemento (conjunto 1 2 3))` | los 97 números del 0 al 99 sin el 1, el 2 y el 3 |

En el árbol de `(union (interseccion A B) (diferencia B A))`, la raíz es la unión, sus dos hijos son
operaciones, y las hojas son los literales. Su valor es `(3 4 5)`.

**Los casos.** Son tres formas, como en las fórmulas lógicas de la sección, donde `no` tiene un solo
operando:

1. un literal: su valor son sus elementos, que ya forman un conjunto;
2. una operación de dos operandos: la función de conjuntos que corresponde, aplicada a los valores de
   los dos;
3. el complemento, de un operando: el universo menos el valor del operando.

El literal se pregunta primero, con `literal?`. En las expresiones aritméticas una hoja era un número,
y `constante?` la distinguía sin mirar adentro; aquí todas las expresiones son listas, y lo que dice
qué forma tiene cada una es el símbolo de adelante. Por eso el literal lleva la etiqueta `conjunto`:
sin ella, la lista `(union interseccion)`, un conjunto de dos símbolos, se leería como una operación.
Son las variantes etiquetadas de la sección 4.1.

**El diseño en cuatro pasos**, con `(union (interseccion A B) (diferencia B A))`:

1. El resultado esperado es un conjunto con 3, 4 y 5.
2. Es una unión, con los operandos `(interseccion A B)` y `(diferencia B A)`.
3. Se supone que la función ya da `(3 4)` para el primero y `(5)` para el segundo.
4. Falta unirlos: `(union '(3 4) '(5))` es `(3 4 5)`.

Como en `valor-logico`, un `case` sobre el operador elige qué hacer con los valores de los operandos.
El símbolo `union` del dato lleva a la función `union` de la sección 3.8, como el símbolo `+` llevaba
al procedimiento `+`.

**Una versión intermedia que falla.** La diferencia no es conmutativa, y el complemento es una
diferencia. Si se escriben sus argumentos al revés:

```scheme sin-ejecutar
        ((complemento) (diferencia (valor-de-conjunto (primer-operando e))
                                   universo))
```

el complemento de `(conjunto 1 2 3)` da `()`: son los elementos del operando que **no** están en el
universo. Las pruebas que cuentan los 97 elementos lo encuentran.

::: solucion 4-6-15
:::

**B. Comparar expresiones.** `contenida?` y `equivalentes?` calculan los dos valores y los comparan
con `subconjunto?` y `conjuntos-iguales?`, de la sección 3.8. No se pueden comparar las listas con
`equal?`: `(conjunto 1 2 3)` y `(conjunto 3 1 2)` son el mismo conjunto, y `(union A B)` y
`(union B A)` dan listas en distinto orden. Los nombres evitan `iguales?`, que en el ejercicio 4-5-02
compara S-expresiones.

**Ambigüedades.**

- **El universo.** El complemento necesita saber respecto de qué conjunto se toma, y el enunciado lo
  fija: los naturales del 0 al 99. Un elemento que no es un número de ese rango, como `a` o `150`,
  nunca está en un complemento. Por eso el doble complemento de `(conjunto 5 7)` es `(5 7)`, pero el
  de `(conjunto 150 a)` es `()`.
- **Las leyes valen en el universo.** `equivalentes?` comprueba una ley de De Morgan,
  $\overline{A \cup B} = \overline{A} \cap \overline{B}$, y que $A \setminus B = A \cap \overline{B}$.
  La segunda es cierta solo si los elementos de $A$ están en el universo: con
  `(conjunto mate te)` como $A$, el lado derecho es vacío, porque el complemento no tiene símbolos.
  Y `equivalentes?` compara dos valores, no dos expresiones: que dé `#t` para unos literales no
  demuestra la ley para todos.
- **Un literal con repetidos.** El enunciado pide que no los tenga. Si los tuviera, el valor de un
  literal también los tendría, y `union`, que supone conjuntos, podría conservarlos. Para aceptarlos,
  el valor de un literal sería `(sin-repetidos (elementos e))`, con la función del ejercicio 3-8-01.
- **El orden.** Ninguna operación promete un orden, y las pruebas comparan sin depender de él.

**Lo que queda afuera.** La fuente pide además convertir la sintaxis concreta, un texto como
«(A ∪ B) \ C», en el árbol. Aquí la S-expresión ya es la sintaxis: leer un texto y armar su árbol es
una etapa del proyecto del capítulo 10.

**Otras soluciones.** Como `valor` y `valor-de-operacion`, el significado de cada operador binario
puede ir en una auxiliar que recibe el símbolo y los dos conjuntos ya calculados. El complemento,
que tiene un solo operando, se pregunta antes, como el literal:

::: solucion 4-6-15 con-auxiliar
:::

**Referencias.** `union`, `interseccion`, `subconjunto?` y `conjuntos-iguales?` están en la sección
3.8, la diferencia en el ejercicio 3-8-05, el producto en el 3-8-23, e `intervalo` en la sección
3.10; `valor-logico`, en el ejemplo 4-6-tabla-de-verdad. El capítulo 3 anunció este ejercicio en
«Temas que se retoman».
