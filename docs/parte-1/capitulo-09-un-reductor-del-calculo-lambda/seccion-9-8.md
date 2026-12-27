---
prev:
  text: "9.7 Términos sin nombres"
  link: /parte-1/capitulo-09-un-reductor-del-calculo-lambda/seccion-9-7
next:
  text: "Notación del curso"
  link: /notacion
---

# 9.8 Un evaluador por sustitución con primitivas

El reductor de la etapa 9.5 calcula con los numerales de Church: llevó el factorial de tres hasta
$\mathsf{SEIS}$ en 646 pasos, con términos de hasta 1430 nodos, y el de cuatro, con sus 3873 pasos,
ya no entraba en los topes de Verificar. El cálculo lambda puede hacer aritmética, pero ningún
lenguaje de programación la hace así: los números y sus operaciones vienen dados. Son sus
**primitivas**.

Esta etapa da ese paso, del cálculo a un lenguaje. A los términos se les agregan los números, cuatro
operaciones y un condicional; a la regla β, una regla para las operaciones, la **regla δ**; y la
reducción hasta la forma normal se cambia por la **evaluación** de un programa hasta su valor: por
valor, y sin entrar en las abstracciones, como evalúa Scheme. El lenguaje que resulta es el núcleo
de ISWIM, el lenguaje que Peter Landin describió en 1966, como lo presentan Matthias Felleisen y
Matthew Flatt en *Programming Languages and Lambda Calculi*.

::: info Ampliación optativa
Esta etapa es optativa: unos **25 minutos** de lectura, fuera de las horas de la semana, y sin
ejercicios ★. Supone la etapa 9.5, el orden aplicativo de la sección 6.5 y los combinadores Y y Z de
la 6.7. Su práctica también es optativa; si hay tiempo, el ejercicio **9-8-01**, de alrededor de una
hora y veinte minutos, es la línea principal de la etapa: escribe el evaluador.
:::

::: actividad Antes de empezar
Con lápiz y papel:

1. En Scheme, ¿en qué orden se calcula `(* (+ 1 2) (- 10 4))`? ¿Qué se calcula antes de multiplicar?
2. Con numerales de Church, ¿cuántos pasos β necesita $((\mathsf{SUMA}\;\mathsf{DOS})\;\mathsf{TRES})$?
   ¿Y `(+ 2 3)` en Scheme?
3. ¿Qué da $(\lambda x.a\;\;\Omega)$ en orden normal? ¿Y si el argumento se reduce antes de entrar?
4. En Scheme, ¿qué responde `(+ 1 (lambda (x) x))`? ¿Y `(3 4)`?
:::

## Un lenguaje con números

Los términos de la sección 6.4 tienen tres clases: variables, abstracciones y aplicaciones. El
lenguaje de esta etapa agrega tres:

| Clase | Lista | Qué es |
|---|---|---|
| constante | `7` | un número entero |
| operación | `(+ M N)`, `(- M N)`, `(* M N)`, `(= M N)` | una de las cuatro operaciones, con sus dos argumentos |
| condicional | `(si0 M N P)` | `N` si `M` da 0, y `P` si da otro número |

Una operación tiene tres elementos y empieza con su signo; un condicional tiene cuatro y empieza con
`si0`; una aplicación sigue teniendo dos, y una abstracción, tres, con `λ` adelante. El largo y la
primera palabra alcanzan para distinguir las seis clases. Los signos y `si0` son palabras de la
sintaxis, como `λ`: no son variables ni funciones del lenguaje, y `(+ 3 5)` es una operación, no la
aplicación de `+` a dos argumentos.

El lenguaje no tiene booleanos. La igualdad da un número, 1 si sus argumentos son iguales y 0 si no,
y el 0 hace de falso. El condicional pregunta por el cero: `(si0 n 1 (* n 2))` vale 1 cuando `n` es
0.

Un **programa** es un término sin variables libres, y un **valor** es una constante o una
abstracción: lo que un programa puede dar como resultado.

::: ejemplo 9-8-iswim Un lenguaje con números
<small>Fuentes: PLLC-ej-iswim y PLLC-ej-eval-iswim, el lenguaje ISWIM y su función de evaluación en
*Programming Languages and Lambda Calculi*, de Felleisen y Flatt. Programas propios del
curso.</small>
:::

- **El bloque** trae la interfaz de los términos del ejercicio 6-4-06 y le agrega la de las clases
  nuevas: `constante?`; `operacion?`, con `signo-de`, `primer-argumento`, `segundo-argumento` y
  `crea-operacion`; y `condicional?`, con `condicion-de`, `rama-cero-de`, `rama-otro-de` y
  `crea-condicional`.
- **`libre-en?`, `libres` y `sustituido`** son las de las etapas 9.2 y 9.3, con un caso más por
  clase nueva: una constante no tiene variables y no cambia; en una operación y en un condicional se
  entra en cada parte, como en una aplicación. Las seis reglas de la cátedra quedan como estaban.
- **`valor-de-operacion`** es la regla δ, y `valor?` dice si un término es un valor. Las dos se
  explican abajo.
- **Los tres pasos a mano** evalúan `((λ x (* x x)) (+ 1 2))` con los selectores y los
  constructores, como el ejemplo de la etapa 9.4: la suma del argumento, la regla β y el producto.
- **`valor-de`** hace esos pasos sin mostrarlos, con una recursión sobre la forma del término, y
  `resultado` informa lo que ve quien corre un programa: un número, o que el valor es una función.
- **El factorial** se arma con el combinador Z y se aplica a 0, 3, 4 y 10.

Para probar una variante: cambiar el funcional por el de la suma de 1 a $n$,
`(λ f (λ n (si0 n 0 (+ n (f (- n 1))))))`, o evaluar `(si0 (= 2 3) 10 20)`, que da 10 porque la
igualdad da 0.

## La regla δ

Con numerales de Church, sumar es reducir: $\mathsf{SUMA}$ es un término, y cada suma, varios pasos
β. Con primitivas, el lenguaje no dice cómo se suma: dice cuánto da. Para cada operación y cada par
de números hay una regla que reemplaza la operación por su resultado:

$$
(+\;3\;5) \to_\delta 8 \qquad (-\;3\;5) \to_\delta -2 \qquad (=\;4\;4) \to_\delta 1 \qquad (=\;4\;5) \to_\delta 0
$$

Son infinitas reglas, una por cada operación con dos números, y por eso no se escriben una por una:
las da una función, `valor-de-operacion`, que usa la aritmética de Scheme. Un redex de la regla δ es
una operación cuyos dos argumentos **ya son números**. `(+ (+ 1 2) 4)` no lo es todavía: antes hay
que reducir `(+ 1 2)`. Y `(+ (λ x x) 1)` no lo va a ser nunca: ninguna regla suma una abstracción.

El condicional tiene dos reglas del mismo estilo, que eligen una rama sin tocar la otra:

$$
(\mathsf{si0}\;0\;N\;P) \to N \qquad (\mathsf{si0}\;n\;N\;P) \to P \quad \text{si } n \neq 0
$$

Por eso el condicional es una clase de término y no una operación más. Una operación calcula sus dos
argumentos antes de aplicar su regla; el condicional calcula solo la condición, y la rama que no
elige no se evalúa nunca. Es la diferencia entre una forma especial y un procedimiento, que la
sección 6.1 muestra en Scheme.

## Por valor, y sin entrar en las abstracciones

El reductor de las etapas 9.4 y 9.5 busca la forma normal, y para eso reduce en cualquier lugar,
también en el cuerpo de una abstracción. Un evaluador hace menos: lleva un programa hasta un valor,
y una abstracción ya es un valor, con el cuerpo como esté. `(λ x (+ 1 2))` no se toca: la suma se
calcula cuando alguien aplique la función. Es lo que hace Scheme con una `lambda`.

La regla β también cambia. En la evaluación **por valor**, una aplicación se reduce solo cuando su
argumento ya es un valor:

$$
(\lambda x.M\;\;V) \to_\beta [V/x]M \qquad \text{con } V \text{ un valor}
$$

Si el argumento no es un valor, primero se lo evalúa. Las partes de un término se evalúan de
izquierda a derecha: en una aplicación, el operador y después el operando; en una operación, el
primer argumento y después el segundo. Con el primer programa del ejemplo:

$$
(\lambda x.(*\;x\;x)\;\;(+\;1\;2)) \;\to_\delta\; (\lambda x.(*\;x\;x)\;\;3) \;\to_\beta\; (*\;3\;3) \;\to_\delta\; 9
$$

Es el orden aplicativo de la sección 6.5 con una diferencia: no reduce dentro de las abstracciones.
De ahí salen tres consecuencias.

- **No hay capturas.** Un programa no tiene variables libres, y lo que entra en una sustitución es
  un valor que tampoco las tiene: ninguna λ puede capturar nada. La regla 6 de la cátedra, el
  renombre, no se usa nunca al evaluar un programa. `sustituido` la conserva porque sigue siendo la
  sustitución de los términos, pero un evaluador de programas podría prescindir de ella.
- **El argumento se evalúa aunque no se use.** $(\lambda x.1\;\;\Omega)$ no termina por valor: hay
  que evaluar $\Omega$ antes de descartarlo. En orden normal daba 1 en un paso.
- **Y no sirve, y Z sí.** Por valor, $(\mathsf{Y}\;F)$ no termina, como mostró la sección 6.7 en
  orden aplicativo. $\mathsf{Z}$ envuelve la autoaplicación en $\lambda v.((x\,x)\,v)$, que es una
  abstracción: un valor, en el que el evaluador no entra hasta que se la llama.

## El valor, de una vez

`valor-de`, en el ejemplo, no da pasos: calcula el valor con una recursión sobre la forma del
término, como `libres` calcula las variables libres. Cada clase tiene su caso:

| Término | Su valor |
|---|---|
| un valor | él mismo |
| `(signo M N)` | la operación sobre el valor de `M` y el de `N` |
| `(si0 M N P)` | el valor de `N` si el de `M` es 0, y el de `P` si no |
| `(M N)` | si el valor de `M` es `(λ x Q)` y el de `N` es `V`, el valor de $[V/x]Q$ |

El último caso llama a `valor-de` sobre un término que no es una parte del original, sino el
resultado de una sustitución: la recursión no es estructural, y puede no terminar. Es inevitable: el
lenguaje tiene programas que no terminan.

Esta manera de definir un evaluador se llama **de gran paso**: dice de una vez qué valor tiene cada
término, a partir de los valores de sus partes. La otra, **de pasos chicos**, es la de las etapas
9.4 y 9.5: una función que da un paso, y otra que la repite. Las dos definen el mismo evaluador. La
de pasos chicos puede llevar un tope y mostrar el camino; la de gran paso es más corta, y es la
forma que tiene el evaluador del capítulo 10.

Quien corre un programa no siempre quiere ver el valor entero. `resultado` responde como la función
de evaluación de Felleisen y Flatt: el número, cuando el valor es un número, y el símbolo `funcion`
cuando es una abstracción, sin mostrar su cuerpo. Scheme hace algo parecido: de un procedimiento
escribe que es un procedimiento, no su texto.

## El factorial, otra vez

El funcional del factorial es el $F$ de la sección 6.7, ahora sin codificaciones: los números son
números, el producto y la resta son operaciones, y la pregunta por el cero es el condicional.

$$
F = \lambda f.\lambda n.(\mathsf{si0}\;n\;1\;(*\;n\;(f\;(-\;n\;1))))
$$

Como el evaluador es por valor, la recursión se arma con $\mathsf{Z}$. `(valor-de (crea-aplicacion
factorial 3))` da 6: es la promesa de la sección 6.7, $((\mathsf{Y}\;F)\;3)$ llevado hasta su valor
sin imitar nada a mano, que la etapa 9.5 cumplió con numerales y esta cumple con números.

| | Con numerales (etapa 9.5) | Con números (esta etapa) |
|---|---|---|
| factorial de 3 | 646 pasos, hasta 1430 nodos | 26 pasos |
| factorial de 4 | 3873 pasos: no entra en los topes | 33 pasos |
| factorial de 10 | | 75 pasos, y da 3628800 |

Los pasos de la derecha son los del evaluador de pasos chicos de la práctica, por valor y con
$\mathsf{Z}$. Cada vuelta de la recursión cuesta siete pasos, y cada producto, uno solo. Con
$\mathsf{Y}$ y el reductor de la etapa 9.5 ampliado con la regla δ, en orden normal, el factorial de
4 llega en 41 pasos; con $\mathsf{Y}$ por valor, no llega. Las tres cuentas están en una tabla del
ejercicio 9-8-01.

## Cuando el programa se traba

`valor-de` supone que el programa está bien: que lo que se suma son números y que lo que se aplica
es una abstracción. Con un programa que no cumple eso, falla Scheme, no el lenguaje:

```scheme sin-ejecutar
(valor-de '(+ (λ x x) 1))   ; error de Scheme: + recibe una lista
(valor-de '(3 4))           ; error de Scheme: cadr de un número
```

Mirado paso a paso, lo que ocurre es que el programa llega a un término que no es un valor y al que
ninguna regla le da un paso. Es un término **trabado**:

| Término trabado | Por qué no tiene paso |
|---|---|
| `x` | una variable suelta no tiene valor |
| `(+ (λ x x) 1)` | la regla δ pide dos números |
| `(3 4)` | la regla β pide una abstracción en el operador |
| `(si0 (λ x x) 1 2)` | el condicional pide un número |
| `(* 2 (3 4))` | la parte donde toca dar el paso está trabada |

Un programa tiene entonces tres finales posibles: llega a un valor, llega a un término trabado o no
termina. En el cálculo lambda puro el segundo no existía: toda aplicación de una abstracción se
puede reducir, y un término sin redex es una forma normal. Con constantes aparecen los errores, y un
evaluador tiene que informarlos. El de la práctica responde con el símbolo `error`, y con
`demasiados-pasos` cuando se le acaba el tope, que es lo más que puede decir de un programa que
quizá no termina.

::: haskell
**Los términos como un tipo, y el evaluador por ajuste de patrones.** Las seis clases de término
son seis constructores, y `valorDe` tiene una ecuación por constructor. El resultado es un `Maybe`:
`Nothing` hace del símbolo `error`, y la notación `do` lo propaga de una parte al todo.

```haskell
data Termino = Num Integer | Var String
             | Abs String Termino | Apl Termino Termino
             | Op Char Termino Termino | Si0 Termino Termino Termino

valorDe :: Termino -> Maybe Termino
valorDe (Num n)     = Just (Num n)
valorDe (Abs x m)   = Just (Abs x m)
valorDe (Var _)     = Nothing
valorDe (Op s m n)  = do Num a <- valorDe m
                         Num b <- valorDe n
                         Just (Num (delta s a b))
valorDe (Si0 m n p) = do Num c <- valorDe m
                         valorDe (if c == 0 then n else p)
valorDe (Apl m n)   = do Abs x q <- valorDe m
                         v <- valorDe n
                         valorDe (sustituido v x q)
```

Un patrón como `Num a <- valorDe m` pide que el valor sea un número, y da `Nothing` si no lo es.
Haskell evalúa por necesidad, pero este `valorDe` evalúa el lenguaje por valor: el orden de un
lenguaje lo fija su evaluador, no el lenguaje en que el evaluador está escrito.
:::

## Lo que viene

La práctica escribe el evaluador y lo amplía. El ejercicio 9-8-01, la línea principal, escribe el
paso por valor, lo repite con un tope hasta un valor o un término trabado, y escribe la versión de
gran paso que informa los errores; una tabla compara Z, Y por valor e Y en orden normal con el
factorial de 4. El 9-8-02 agrega una conjunción y definiciones locales. El 9-8-03 agrega listas y
escribe un `mapeo` en el propio lenguaje. El 9-8-04 trae el evaluador con una línea mal escrita,
para encontrarla con el programa más chico que la delata. Y el 9-8-05 compara la sustitución con
otra manera de dar valor a las variables, una tabla de nombres y valores: el entorno.

Con esta etapa termina el proyecto del reductor: los términos de la cátedra leídos de un texto, sus
variables libres y ligadas, la sustitución sin captura, un paso en cada orden, la forma normal con
un tope, el grafo de reducción, los términos sin nombres y, por último, un lenguaje con números
evaluado por valor. El evaluador del capítulo 10 parte de aquí con una diferencia: no sustituye,
sino que lleva un entorno. Y el intérprete metacircular de *Structure and Interpretation of Computer
Programs*, en la Parte III, es ese mismo evaluador para un lenguaje más grande.

Ejercicios de esta sección: [Práctica 9.8](./practica-9-8.md).
