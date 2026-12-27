# Práctica de la sección 9.8

Ejercicios de la sección «[9.8 Un evaluador por sustitución con primitivas](./seccion-9-8.md)» del
[capítulo 9](./index.md). La etapa es optativa y no tiene ★: su línea principal es el **9-8-01**, de
alrededor de una hora y veinte minutos, que escribe el evaluador. Está entre los de dificultad (3),
pero conviene empezar por él: los demás amplían el evaluador que él escribe, lo traen resuelto en su
bloque y quedan fuera del tiempo de la etapa. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-9-8.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

El lenguaje es el del ejemplo 9-8-iswim: a las variables, las abstracciones `(λ x M)` y las
aplicaciones `(M N)` se agregan las constantes, que son números; las operaciones `(+ M N)`,
`(- M N)`, `(* M N)` y `(= M N)`; y el condicional `(si0 M N P)`. La igualdad da 1 o 0, y el 0 hace
de falso. Un valor es una constante o una abstracción, y un programa es un término sin variables
libres. Los bloques traen la interfaz de los términos del ejercicio 6-4-06, la de las clases nuevas
(`constante?`, `operacion?`, `condicional?` y sus selectores y constructores), los conjuntos de la
sección 3.8, `libre-en?`, `libres`, `nombre-nuevo` y `sustituido` con los casos nuevos,
`valor-de-operacion` y `valor?`. Cada enunciado dice qué más trae. Cuando un resultado es una
abstracción, Verificar lo compara salvo α.

## Dificultad (2)

::: ejercicio 9-8-02 and y let por sustitución
**(2)** Dos formas más para el lenguaje. El bloque trae, además, `paso-de-evaluacion` y `evaluado`
del ejercicio 9-8-01, y los predicados, selectores y constructores de las dos formas.

- `(y M N)` vale lo mismo que `(si0 M 0 N)`: si `M` da 0, vale 0 y `N` no se evalúa; si `M` da otro
  número, vale lo que `N`; si `M` da una abstracción, es un error. Varias anidadas se detienen en el
  primer falso.
- `(sea x M N)` vale lo mismo que `((λ x N) M)`: es `N` con el valor de `M` en lugar de `x`. La `x`
  está ligada en `N`, no en `M`.

Escribir `evaluado-ampliado`, que es como `evaluado` para programas que pueden tener las dos formas
en cualquier lugar: `(evaluado-ampliado t tope)` da un valor, `error` o `demasiados-pasos`.

```scheme sin-ejecutar
(evaluado-ampliado '(y 0 (3 4)) 20)                         ; ⇒ 0
(evaluado-ampliado '(y 2 (+ 1 4)) 20)                       ; ⇒ 5
(evaluado-ampliado '(sea x (+ 2 3) (* x x)) 20)             ; ⇒ 25
(evaluado-ampliado '(sea x 1 (sea x (+ x 1) (* x 10))) 20)  ; ⇒ 20
```

Hay dos caminos. Uno es traducir el programa a las formas que `evaluado` ya conoce y evaluar la
traducción. El otro es dar a cada forma nueva sus propias reglas: en el paso, en las variables
libres y en la sustitución. La `y` sigue pudiendo ser el nombre de una variable: `(y M N)`, con tres
elementos, es la forma, y `(y M)`, con dos, la aplicación de la variable `y`.

Verificar prueba programas con cada forma, anidadas, dentro de abstracciones, de operaciones y de
condicionales, y los programas sin formas nuevas. Los resultados que compara son números, `error` y
`demasiados-pasos`, con topes holgados, para no distinguir entre los dos caminos.

<small>Fuentes: 61A-L6.1d y 61A-H6.6, un laboratorio y una tarea del curso CS 61A de la Universidad
de California en Berkeley, que agregan `and` y `let` a un evaluador por sustitución; aquí, sobre el
evaluador de esta etapa.</small>
:::

[Solución del ejercicio 9-8-02](./soluciones-9-8.md#ejercicio-9-8-02)

::: predecir 9-8-03 ¿Sirve el map de Scheme?
**(2)** El evaluador está escrito en Scheme, y Scheme ya tiene `map`. ¿Se lo puede usar para aplicar
una función del lenguaje a cada elemento de una lista? Una función del lenguaje, para Scheme, es un
dato:

```scheme sin-ejecutar
(define cuadrado '(λ x (* x x)))
(map cuadrado '(1 2 3))
```

Cada frase es verdadera o falsa.

<small>Fuente: 61A-L6.1c, una pregunta de un laboratorio de CS 61A sobre su evaluador por
sustitución; aquí, sobre el de esta etapa.</small>
:::

::: ejercicio 9-8-03 Un map para el evaluador
**(2)** El bloque trae el evaluador de la etapa escrito en pocas líneas, sobre las listas, con listas
agregadas al lenguaje:

- `vacia`, la lista vacía, que es un valor;
- `(par M N)`, el par de los valores de `M` y de `N`; una lista es `vacia` o un par cuyo segundo es
  una lista;
- `primero` y `resto`, dos nombres que el evaluador conoce: `(primero M)` y `(resto M)` dan las
  partes del par que vale `M`;
- `(si-vacia M N P)`, que vale `N` si `M` da `vacia` y `P` si da un par.

Definir `mapeo-del-lenguaje`: un término del lenguaje, la función que recibe una función y después
una lista, y da la lista de los resultados. La recursión se arma con Z, que el bloque trae en `z`,
como el factorial del ejemplo 9-8-iswim.

```scheme sin-ejecutar
(evaluado-con-pares '(primero (resto (par 1 (par (+ 1 1) vacia)))) 20)   ; ⇒ 2
(evaluado-con-pares
 (list (list mapeo-del-lenguaje '(λ x (* x x))) '(par 1 (par 2 (par 3 vacia))))
 200)                                       ; ⇒ (par 1 (par 4 (par 9 vacia)))
```

Verificar aplica el mapeo a abstracciones del lenguaje, a `primero` y a `resto`, sobre listas de
números, de pares y de funciones, con un tope de 800 pasos. Antes mira que, con la lista vacía,
llegue a `vacia` en 100 pasos.

<small>Fuente: 61A-H6.5, una tarea de CS 61A que pide un `map` propio para su evaluador por
sustitución; aquí, escrito en el lenguaje de esta etapa.</small>
:::

[Solución del ejercicio 9-8-03](./soluciones-9-8.md#ejercicio-9-8-03)

::: predecir 9-8-04 ¿Cuál línea está mal?
**(2)** El bloque del ejercicio de abajo trae el evaluador con una línea mal escrita. Estas cinco
están copiadas de él, y una es la del error. En cada una, `m` es el término donde se sustituye, `x`
la variable sustituida y `n` lo que entra; `f` y `a` son el operador y el operando de una
aplicación, y `c`, la condición de un condicional `t`.

<small>Fuente: 61A-MT2-2.P5, un problema de examen de CS 61A; el evaluador y el error son propios
del curso.</small>
:::

::: ejercicio 9-8-04 La línea mal escrita
**(2)** El bloque trae el evaluador del ejercicio 9-8-01 copiado con un error en una línea. Tres
casos de prueba lo muestran: los dos primeros fallan y el tercero no.

```scheme sin-ejecutar
(evaluado '((λ x ((λ x (+ x 1)) (* x 10))) 2) 20)          ; da 3, y tiene que dar 21
(evaluado '((λ a ((λ f (f (f a))) (λ a (* a a)))) 3) 20)   ; da 9, y tiene que dar 81
(evaluado '((λ x ((λ w (+ w 1)) (* x 10))) 2) 20)          ; da 21, y está bien
```

**A.** Definir `programa-delator`: un programa, sin variables libres, lo más chico posible, que el
evaluador del bloque evalúa mal. El evaluador correcto tiene que llegar con él a un valor, y el del
bloque, a otra cosa. Puede tener a lo sumo 6 nodos, contando uno por cada variable, constante,
abstracción, aplicación, operación y condicional; los dos casos de arriba que fallan tienen 11 y 14.

**B.** Corregir la línea, en el bloque.

Verificar evalúa `programa-delator` con dos copias propias del evaluador, la correcta y la del
error, y cuenta sus nodos. Después prueba `evaluado` y `sustituido` del bloque, que tienen que
quedar corregidos: con los tres casos de arriba y con los programas del ejercicio 9-8-01.

<small>Fuente: 61A-MT2-2.P5, un problema de examen de CS 61A: encontrar, a partir de casos de prueba
que fallan, la línea mal escrita de un evaluador. El evaluador y el error son propios del
curso.</small>
:::

[Solución del ejercicio 9-8-04](./soluciones-9-8.md#ejercicio-9-8-04)

## Dificultad (3)

::: ejercicio 9-8-01 El evaluador
**(3)** El evaluador del lenguaje de la etapa, de dos maneras. La evaluación es por valor, de
izquierda a derecha, y no entra en las abstracciones.

**A.** Escribir `paso-de-evaluacion`, que da un paso, o `#f` si el término es un valor o está
trabado. Las reglas, por clase de término:

- `(M N)`: si `M` no es un valor, el paso se da en `M`; si no, si `N` no es un valor, en `N`; con
  los dos hechos, si `M` es `(λ x P)`, el paso es $[N/x]P$.
- `(signo M N)`: primero `M`, después `N`; con los dos hechos, si son números, el paso es el valor
  de la operación.
- `(si0 M N P)`: primero `M`; cuando `M` es un número, el paso es `N` si `M` es 0, y `P` si no. Las
  ramas no se tocan antes.

Un término está trabado cuando no es un valor y ninguna regla le da un paso: una variable suelta, la
suma de una abstracción, un número aplicado, o un término con una parte trabada donde toca dar el
paso.

**B.** Escribir `evaluado`: `(evaluado t tope)` da pasos desde `t`. Si llega a un valor en a lo sumo
`tope` pasos, es ese valor; si llega a un término trabado, el símbolo `error`; si necesita más
pasos, el símbolo `demasiados-pasos`.

**C.** Escribir `evaluado-gran-paso`, que da el mismo resultado sin dar pasos: recursiva sobre la
forma del término, como `valor-de` en el ejemplo 9-8-iswim, pero con `error` cuando el programa se
traba. No lleva tope: Verificar la llama solo con programas que terminan.

```scheme sin-ejecutar
(paso-de-evaluacion '(+ (+ 1 2) (+ 3 4)))       ; ⇒ (+ 3 (+ 3 4))
(paso-de-evaluacion '((λ x (* x x)) (+ 1 2)))   ; ⇒ ((λ x (* x x)) 3)
(paso-de-evaluacion '(λ x (+ 1 2)))             ; ⇒ #f
(evaluado '((λ x (* x x)) (+ 1 2)) 10)          ; ⇒ 9
(evaluado '(+ (λ x x) 1) 10)                    ; ⇒ error
(evaluado '((λ x (x x)) (λ x (x x))) 10)        ; ⇒ demasiados-pasos
(evaluado-gran-paso '((λ x (x 1)) 2))           ; ⇒ error
```

Verificar prueba el paso con cada regla y con cada clase de término trabado, y compara los primeros
doce pasos de cada uno de sus programas con los de su evaluador de referencia: programas con
aritmética, con el condicional, de orden superior, recursivos con Z, y programas que se traban.
Prueba `evaluado` con esos programas, con $\Omega$ y con el tope en el borde, como en la etapa 9.5.
Y comprueba que `evaluado` y `evaluado-gran-paso` den lo mismo en cada programa; si alguno no
coincide, lo muestra.

<small>Fuentes: PLLC-ej-evaluacion-uniforme, la evaluación como repetición de pasos hasta un valor o
un estado trabado, de *Programming Languages and Lambda Calculi*, de Felleisen y Flatt; y
TAPL-5.3.8, el ejercicio 5.3.8 de *Types and Programming Languages*, de Benjamin Pierce, que pide
las reglas del cálculo en estilo de gran paso.</small>
:::

::: predecir 9-8-01 Z, Y y el factorial de 4
Las definiciones de arriba son el evaluador de este ejercicio, escrito en pocas líneas sobre las
listas, y el reductor de la etapa 9.5 con la regla δ: `paso-normal-con-delta` da un paso en orden
normal, entrando en las abstracciones, y `forma-normal` lo repite con un tope. `factorial-con-z` y
`factorial-con-y` son el factorial armado con cada combinador.

Escribir el valor de cada fila: un número, o `demasiados-pasos`, que es un símbolo que devuelve el
programa y se escribe tal cual. No es la palabra `no-termina`: aquí el programa siempre termina,
gracias al tope.

<small>Ejercicio propio del curso, con los combinadores de la sección 6.7.</small>
:::

[Solución del ejercicio 9-8-01](./soluciones-9-8.md#ejercicio-9-8-01)

::: predecir 9-8-05 Un entorno en lugar de sustituir
**(3)** Un evaluador puede no sustituir nunca: en lugar de poner el valor del argumento en el cuerpo
de la función, lo anota en un **entorno**, una lista de asociación de cada variable a su valor, y lo
busca cuando llega a la variable. Las definiciones de arriba son dos evaluadores de gran paso
escritos así, que difieren en una sola cosa: qué es el valor de una abstracción.

- En `valor-con-clausuras`, es la abstracción junto con el entorno del lugar donde está escrita: una
  **clausura**. Al aplicarla, el cuerpo se evalúa en ese entorno.
- En `valor-sin-clausuras`, es la abstracción sola. Al aplicarla, el cuerpo se evalúa en el entorno
  de la llamada.

La primera tabla pide el valor de tres programas con cada evaluador. Una variable sin valor es un
error de Scheme, y esa fila se responde con la palabra `error`. La segunda tabla trae frases sobre
los dos evaluadores y el de sustitución de la etapa: cada una es verdadera o falsa.

<small>Fuente: RFSE-ej-entorno-sin-captura, de «Recursive Functions of Symbolic Expressions and Their
Computation by Machine, Part I», de John McCarthy (1960), que presenta un evaluador con una lista de
asociación en lugar de la sustitución. Programas propios del curso.</small>
:::

[Solución del ejercicio 9-8-05](./soluciones-9-8.md#ejercicio-9-8-05)
