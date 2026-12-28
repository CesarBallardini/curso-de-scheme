---
search: false
---

# Soluciones de la sección 9.8

Soluciones de los ejercicios de la sección
«[9.8 Un evaluador por sustitución con primitivas](./seccion-9-8.md)» del [capítulo 9](./index.md),
en el orden de su [práctica](./practica-9-8.md).

## Ejercicio 9-8-02 — and y let por sustitución {#ejercicio-9-8-02}

**Ejemplos primero.**

| Programa | Resultado | Por qué |
|---|---|---|
| `(y 0 (3 4))` | `0` | con 0 a la izquierda, la derecha no se evalúa, aunque esté trabada |
| `(y 2 (+ 1 4))` | `5` | con otro número, vale la derecha |
| `(y (λ x x) 1)` | `error` | `(si0 (λ x x) 0 1)` está trabado |
| `(sea x (+ 2 3) (* x x))` | `25` | la suma se evalúa una vez, antes de entrar |
| `(sea x 1 (sea x (+ x 1) (* x 10)))` | `20` | la `x` del valor de adentro es la de afuera |
| `(sea x (+ x 1) x)` | `error` | la `x` no está ligada en su propio valor |

**Los dos caminos.** El enunciado define cada forma nueva por lo que vale: `(y M N)` es
`(si0 M 0 N)`, y `(sea x M N)` es `((λ x N) M)`. El camino corto toma esas dos frases como un
programa: una función que traduce, y `evaluado` sobre la traducción. Una forma que se puede definir
así, reescribiéndola con las que ya hay, se llama **azúcar sintáctico**: hace más cómodo escribir
programas y no agrega nada al lenguaje. El otro camino, darle a cada forma sus reglas, está en
«Otras soluciones».

**La traducción, por casos.** `en-el-nucleo` recorre el término como `libres`, con un caso por
clase, y devuelve el mismo término sin formas nuevas:

- una **constante** y una **variable** quedan como están;
- `(y M N)` pasa a ser el condicional de `M` traducido, `0` y `N` traducido;
- `(sea x M N)` pasa a ser la aplicación de `(λ x N')` a `M'`, con las dos partes traducidas;
- en las demás clases, la misma clase con sus partes traducidas.

En los cuatro pasos, con `(sea x 2 (y x 7))`:

1. El resultado esperado es `((λ x (si0 x 0 7)) 2)`.
2. Es una definición local: su nombre es `x`, su valor `2` y su cuerpo `(y x 7)`.
3. Se supone que la recursión traduce las partes: `2` queda igual, y el cuerpo da `(si0 x 0 7)`.
4. Se arma la aplicación de la abstracción `(λ x (si0 x 0 7))` al valor.

**Una versión intermedia que falla.** Traducir solo la forma de más afuera, sin entrar en las
partes: `((λ a (sea b (+ a 1) (* a b))) 3)` queda igual, y la regla β mete el 3 en un cuerpo que
`sustituido` no reconoce. Para `sustituido`, una lista que no es una operación, un condicional ni
una aplicación es una abstracción: toma `b` por el parámetro y `(+ a 1)` por el cuerpo, y devuelve
`(λ b (+ 3 1))`. Es un valor, así que no hay ningún error que avise, y no es el del programa, que
es 12. La traducción tiene que llegar a todos los rincones del programa, también al cuerpo de las
abstracciones, donde el evaluador no entra hasta más tarde.

Otra que falla: definir `y` como una función del lenguaje, `(λ a (λ b (si0 a 0 b)))`. Por valor, sus
dos argumentos se evalúan antes de entrar, y `(y 0 (3 4))` da `error`. Es el motivo por el que el
condicional es una forma, y la conjunción también.

::: solucion 9-8-02
:::

**Las ambigüedades.** El enunciado fija tres cosas que podrían ser de otro modo. Una abstracción a
la izquierda de `y` es un error, porque así lo es en `si0`; el `and` de Scheme, en cambio, toma por
verdadero todo lo que no es `#f`. La definición local no es recursiva: el nombre no vale en su
propio valor, como en el `let` de Scheme. Y el valor se evalúa aunque el cuerpo no use el nombre,
porque el lenguaje es por valor: `(sea x (3 4) 1)` es `error`.

**Lo que Verificar no ve.** No distingue los dos caminos: compara números, `error` y
`demasiados-pasos`, con topes holgados. Tampoco prueba programas cuyo resultado sea una abstracción
con formas nuevas en el cuerpo: por un camino el cuerpo queda traducido, y por el otro, como se lo
escribió, y las dos respuestas son correctas.

**Otras soluciones.** Con reglas propias. El paso recibe dos casos: `(y M N)` da un paso en `M`
hasta que es un valor, y entonces es 0 o `N`; `(sea x M N)` da pasos en `M` y, con el valor hecho,
sustituye. Pero no alcanza con el paso: la sustitución y las libres también recorren el programa, y
tienen que conocer las formas nuevas, porque una definición local **liga** una variable. Para
sustituir en `(sea y M N)` se aprovecha que el cuerpo se comporta como el de `(λ y N)`: se sustituye
en esa abstracción, con las reglas 4 a 6 de siempre, y de la abstracción que resulta se toman el
nombre y el cuerpo. Son unas cien líneas contra veinticinco: cuando una forma es azúcar, conviene
traducirla.

::: solucion 9-8-02 con-reglas-propias
:::

**Referencias.** Las dos formas vienen de un laboratorio y una tarea de CS 61A, de la Universidad de
California en Berkeley, sobre un evaluador por sustitución. El nombre «azúcar sintáctico» es de
Peter Landin.

## Ejercicio 9-8-03 — Un map para el evaluador {#ejercicio-9-8-03}

**La tabla.** Hay dos clases de funciones en juego. Los procedimientos de Scheme, como `car`, son lo
que `map` sabe aplicar. Las funciones del lenguaje son listas que empiezan con `λ`: datos, que solo
el evaluador sabe aplicar. `map` de Scheme sirve entonces en dos situaciones: con un procedimiento
de Scheme guardado detrás de un nombre conocido, o con un `lambda` de Scheme que adentro llama al
evaluador. Para mapear una λ del lenguaje desde adentro del lenguaje, hay que escribir el mapeo en
el lenguaje.

**Ejemplos primero.**

| Función | Lista | Resultado |
|---|---|---|
| `(λ x (* x x))` | `vacia` | `vacia` |
| `(λ x (* x x))` | `(par 1 (par 2 (par 3 vacia)))` | `(par 1 (par 4 (par 9 vacia)))` |
| `primero` | `(par (par 1 (par 2 vacia)) (par (par 3 vacia) vacia))` | `(par 1 (par 3 vacia))` |
| `(λ g (g 3))` | `(par (λ x (* x x)) (par (λ x (+ x 1)) vacia))` | `(par 9 (par 4 vacia))` |

**Los casos** salen de la forma de la lista, como en el capítulo 3: `vacia`, o un par. Y el lenguaje
tiene una forma para distinguirlos, `si-vacia`. En los cuatro pasos, con los cuadrados de
`(par 1 (par 2 vacia))`:

1. El resultado esperado es `(par 1 (par 4 vacia))`.
2. La lista es un par: su primero es `1` y su resto, `(par 2 vacia)`.
3. Se supone que el mapeo del resto da `(par 4 vacia)`.
4. Se combina con `par`: el cuadrado del primero y el mapeo del resto.

Escrito como si el lenguaje tuviera definiciones con nombre, con `m` por el propio mapeo:

```scheme sin-ejecutar
(λ f (λ l (si-vacia l
                    vacia
                    (par (f (primero l)) ((m f) (resto l))))))
```

**La recursión sin nombres.** El lenguaje no tiene `define`: `m` no está ligada a nada. Es el
problema de la sección 6.7, y se resuelve igual: una funcional que recibe a `m`, y un combinador de
punto fijo que se la entrega. Como el evaluador es por valor, el combinador es Z.

**Una versión intermedia que falla.** Con Y en lugar de Z, el programa no termina: antes de entrar
en la funcional, el evaluador tiene que evaluar la autoaplicación, que vuelve a armar otra igual.
Verificar lo nota con la lista vacía, que no llega a `vacia` en 100 pasos, y responde
`no-da-vacia-con-la-lista-vacia` en todas las pruebas, sin esperar.

::: solucion 9-8-03
:::

**Las ambigüedades.** El enunciado dice «recibe una función y después una lista»: el mapeo es una
función de un argumento que devuelve otra, como todas las del cálculo lambda, y se aplica como
`((mapeo f) lista)`. El orden en que se calculan los elementos lo fija el evaluador: `par` evalúa
sus partes de izquierda a derecha, así que primero se aplica `f` al primero y después se mapea el
resto.

**Lo que Verificar no ve.** Evalúa el término con una copia propia del evaluador, así que cambiar el
evaluador del bloque no cambia el resultado. No mira cómo se armó la recursión: pasa con Z, con la
autoaplicación de abajo o con cualquier otro término que dé las listas pedidas dentro del tope.

**Otras soluciones.** Sin Z, con la autoaplicación a la vista: la función recibe una copia de sí
misma, `s`, y cada vez que necesita llamarse escribe `(s s)`. Es el paso anterior al combinador en
la sección 6.7.

::: solucion 9-8-03 por-autoaplicacion
:::

**Referencias.** La pregunta de la tabla y el ejercicio vienen de un laboratorio y una tarea de
CS 61A. La recursión es la de la sección 6.7.

## Ejercicio 9-8-04 — La línea mal escrita {#ejercicio-9-8-04}

**Leer los casos.** Los dos que fallan tienen algo que el tercero no tiene: una λ adentro de otra
con el mismo parámetro. En el primero, `(λ x (+ x 1))` está en el cuerpo de la `λ x` de afuera; el
tercero es el mismo programa con `w` en la de adentro, y da bien. Y el resultado equivocado dice qué
ocurrió: 3 es `(+ 2 1)`, de modo que el 2 de afuera entró en lugar de la `x` de adentro.

| Paso | Correcto | Con el error |
|---|---|---|
| el programa | `((λ x ((λ x (+ x 1)) (* x 10))) 2)` | el mismo |
| la regla β | `((λ x (+ x 1)) (* 2 10))` | `((λ x (+ 2 1)) (* 2 10))` |
| el final | `21` | `3` |

La sustitución no se detuvo en la `λ x` de adentro: es la regla 4 de la cátedra, y la línea está en
`sustituido`.

**El programa más chico.** Hace falta una λ dentro de otra con el mismo parámetro, una aparición de
ese parámetro en la de adentro, y un argumento para la de afuera. Con eso alcanza:
`((λ x (λ x x)) 1)`, de cinco nodos. El evaluador correcto da `(λ x x)`, y el del bloque,
`(λ x 1)`: no son α-equivalentes. No hace falta que el resultado sea un número.

**La línea.** La regla 4 dice que $[N/x]\,\lambda x.M$ es $\lambda x.M$: compara el parámetro con la
variable sustituida. El bloque compara el parámetro con `n`, lo que entra:

```scheme sin-ejecutar
((eq? (parametro-de m) n)   ; mal: n es lo que entra
 m)
((eq? (parametro-de m) x)   ; bien: x es la variable sustituida
 m)
```

Al evaluar un programa, `n` es un número o una abstracción, y `eq?` entre un símbolo y cualquiera de
ellos es `#f`: la condición no se cumple nunca, Scheme no avisa nada, y la sustitución sigue por la
regla 5, que entra en el cuerpo. Con términos abiertos, la línea falla también al revés:
`(sustituido 'w 'x '(λ w (x w)))` se detiene en la `λ w`, porque el parámetro es `eq?` a lo que
entra, y no sustituye la `x`.

::: solucion 9-8-04
:::

**Las ambigüedades.** «Lo más chico posible» se mide en nodos, y el enunciado dice cómo contarlos.
El mínimo es cinco; Verificar acepta hasta seis, para no exigir la prueba de que no hay otro menor.
Con cuatro nodos o menos no hay lugar para dos abstracciones, una aparición y un argumento.

**Lo que Verificar no ve.** No mira si se cambió una sola línea ni cuál: prueba que `evaluado` y
`sustituido` den lo correcto. Para `programa-delator` no usa el evaluador del bloque, que a esa
altura puede estar corregido o no, sino dos copias propias.

**Otras soluciones.** Otra corrección, que cambia la regla en lugar de la letra: si `x` no está libre
en `m`, no hay nada que sustituir y el resultado es `m`. Cubre la regla 4, porque en `(λ x M)` la
`x` nunca está libre, y además evita recorrer los cuerpos donde `x` no aparece. Su programa delator
usa otra abstracción como argumento, y tiene seis nodos.

::: solucion 9-8-04 otra-correccion
:::

**La tabla.** Cuatro de las cinco líneas están bien, también la de la regla 5, que es la que termina
haciendo el daño: una línea puede dar un resultado equivocado por un error que está antes.

**Referencias.** El formato es el de un problema de examen de CS 61A: casos de prueba que fallan, y
una línea mal escrita por encontrar. La regla 4 es la de la sección 6.4.

## Ejercicio 9-8-01 — El evaluador {#ejercicio-9-8-01}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `(paso-de-evaluacion '(+ (+ 1 2) (+ 3 4)))` | `(+ 3 (+ 3 4))` | primero el argumento de la izquierda |
| `(paso-de-evaluacion '((λ x (* x x)) (+ 1 2)))` | `((λ x (* x x)) 3)` | por valor: primero el argumento |
| `(paso-de-evaluacion '((λ x (* x x)) 3))` | `(* 3 3)` | con el argumento hecho, la regla β |
| `(paso-de-evaluacion '(si0 0 (+ 1 1) (3 4)))` | `(+ 1 1)` | la rama elegida, sin tocarla |
| `(paso-de-evaluacion '(λ x (+ 1 2)))` | `#f` | es un valor |
| `(paso-de-evaluacion '(+ (λ x x) 1))` | `#f` | está trabado |
| `(evaluado '((λ x (* x x)) (+ 1 2)) 3)` | `9` | tres pasos, con tope 3 |
| `(evaluado '((λ x (* x x)) (+ 1 2)) 2)` | `demasiados-pasos` | con un paso menos, no llega |

**Los casos de `paso-de-evaluacion`.** Dos clases no tienen paso nunca: un valor y una variable
suelta. Las otras tres siguen un mismo molde: mirar las partes que hay que evaluar, de izquierda a
derecha; si una no es un valor, el paso se da adentro de ella; con todas hechas, aplicar la regla de
la clase, si se puede.

| Clase | Partes que se evalúan | Regla, con las partes hechas |
|---|---|---|
| `(M N)` | `M` y `N` | β, si `M` es una abstracción |
| `(signo M N)` | `M` y `N` | δ, si los dos son números |
| `(si0 M N P)` | solo `M` | la rama `N` o `P`, si `M` es un número |

En los cuatro pasos, con `((λ x (* x x)) (+ 1 2))`:

1. El resultado esperado es `((λ x (* x x)) 3)`.
2. Es una aplicación: su operador es una abstracción, un valor, y su operando, `(+ 1 2)`, no.
3. Se supone que la recursión da el paso del operando: `3`.
4. Se arma la aplicación del mismo operador al operando nuevo.

Cuando el paso de adentro da `#f`, la parte está trabada, porque no es un valor y no tiene paso, y
el término entero también: el resultado es `#f`.

**Una versión intermedia que falla.** Copiar el molde de `paso-normal` de la etapa 9.4, que prueba
el operador y, si no tiene paso, prueba el operando. Ahí «no tiene paso» quería decir «ya está en
forma normal». Aquí puede querer decir «está trabado», y seguir con la parte siguiente esconde el
error: `(+ (x 1) (+ 1 2))` daría `(+ (x 1) 3)`, cuando el programa ya se trabó en `(x 1)`. Por eso
cada parte se pregunta con `valor?` antes de pedirle un paso.

Otra: aplicar la regla δ sin mirar que los argumentos sean números. `(+ (λ x x) 1)` llega entonces a
`valor-de-operacion`, y el que falla es Scheme, con un error de tipos, en lugar de responder `#f`.

**`evaluado`.** Con un paso, se sigue, y el tope se cuenta como en la etapa 9.5: un programa que
necesita exactamente `tope` pasos llega. Sin paso hay dos finales, y `valor?` los distingue: el
término es un valor, o está trabado y el resultado es `error`.

**`evaluado-gran-paso`.** Es `valor-de` del ejemplo con una pregunta después de cada llamada
recursiva: si el resultado de una parte es `error`, el del todo es `error`, y si no es de la clase
que la regla necesita, también. El orden de las preguntas es el del evaluador de pasos: primero una
parte, se mira su resultado, y solo entonces la siguiente.

::: solucion 9-8-01
:::

**Las ambigüedades.** Una variable suelta no es un valor: un programa no tiene variables libres, y
llegar a una es un error, como en Scheme una variable sin definir. En el ejercicio 9-4-03 una
variable contaba como valor, al modo de Felleisen y Flatt, porque allí los términos podían ser
abiertos. El enunciado fija también el orden, de izquierda a derecha, y eso decide cuándo se
descubre que un término está trabado: en `(3 M)`, solo después de evaluar `M`, porque el operador
ya es un valor. Si `M` no termina, el resultado es `demasiados-pasos` y no `error`.

**Lo que Verificar no ve.** Compara los resultados salvo α, aunque al evaluar programas no hay
renombres. No puede ver si `evaluado-gran-paso` es de verdad recursiva sobre la forma del término:
pasaría una que llamara a `evaluado` con un tope grande. Y como no tiene tope, no la prueba con
programas que no terminan ni con programas en los que un evaluador podría responder `error` y el
otro no terminar.

**Otras soluciones.** El molde repetido se puede sacar a una función de orden superior:
`paso-adentro` recibe la parte y una función que arma el término con la parte nueva. `evaluado`
junta primero la lista de los términos por los que pasa, como `reduccion` en la etapa 9.5, y mira el
último. Y `con-resultado` encadena los resultados del gran paso: sigue con el valor si no es
`error`. Es lo que hace la notación `do` del recuadro de Haskell de la sección.

::: solucion 9-8-01 con-auxiliares
:::

**La tabla.** Las cuatro primeras filas son las tres consecuencias de evaluar por valor que señala la
sección, medidas: Z llega, en 33 pasos; Y no; y un argumento que no termina hace que el programa no
termine aunque no se lo use. En orden normal, con el reductor de la etapa 9.5 y la regla δ, Y llega
en 41 pasos y $\Omega$ se descarta. El factorial de 4 es el que, con numerales de Church, no entraba
en los topes de Verificar.

**Referencias.** La evaluación como repetición de pasos hasta un valor o un estado trabado es la del
capítulo de evaluación de *Programming Languages and Lambda Calculi*, de Felleisen y Flatt. El
estilo de gran paso es el que pide el ejercicio 5.3.8 de *Types and Programming Languages*, de
Pierce. Los combinadores son los de la sección 6.7.

## Ejercicio 9-8-05 — Un entorno en lugar de sustituir {#ejercicio-9-8-05}

**Cómo se sigue un evaluador con entorno.** En un papel, con una columna para el término y otra para
el entorno. Con `la-x-de-afuera`, que es `((λ x ((λ f ((λ x (f 0)) 2)) (λ y x))) 1)`:

| Se evalúa | Con clausuras | Sin clausuras |
|---|---|---|
| el programa | entorno vacío | entorno vacío |
| el cuerpo de la `λ x` de afuera | `x` vale 1 | `x` vale 1 |
| `(λ y x)`, el argumento de `λ f` | una clausura, con `x` en 1 | la lista `(λ y x)` |
| el cuerpo de la `λ x` de adentro | `x` vale 2, y más atrás `f` y la `x` que vale 1 | lo mismo |
| `(f 0)`: el cuerpo de `f`, que es `x` | en el entorno de la clausura, con `y`: `x` vale 1 | en el de la llamada, con `y`: `x` vale 2 |

`assq` devuelve la primera asociación de la lista, y la última variable agregada va adelante: por
eso, en el entorno de la llamada, la `x` que se encuentra es la de adentro.

::: solucion 9-8-05
:::

**Lo que cambia y lo que no.** Un entorno evita la sustitución y, con ella, las capturas que la
sustitución tenía que evitar renombrando: es lo que observa McCarthy al presentar su `eval`. Pero el
problema de fondo es el mismo de la etapa 9.3, qué λ liga cada variable, y vuelve por otro lado: si
el cuerpo de una función se evalúa en el entorno de la llamada, sus variables libres quedan ligadas
por lo que haya ahí. La clausura lo resuelve guardando con la función el entorno del lugar donde
está escrita. Con clausuras, el evaluador con entorno da lo mismo que la sustitución; sin ellas, a
veces un error y a veces otro número.

**Lo que Verificar no ve.** Cada casilla se compara con lo que da el programa: un número, o la
palabra `error` donde Scheme falla. En las frases, la opción elegida. No ve el papel.

**Referencias.** El evaluador con lista de asociación es el de «Recursive Functions of Symbolic
Expressions and Their Computation by Machine, Part I», de John McCarthy (1960). En una nota que
agregó en 1995, McCarthy dice de esa versión de `eval` que no está del todo bien. Buscar las
variables libres en el entorno de la llamada se llamó después alcance dinámico, y guardar el entorno
con la función, alcance léxico: es la regla de Scheme. El evaluador del capítulo 10 lleva un
entorno, y su etapa optativa, clausuras; el modelo de entornos completo es de la Parte III.
