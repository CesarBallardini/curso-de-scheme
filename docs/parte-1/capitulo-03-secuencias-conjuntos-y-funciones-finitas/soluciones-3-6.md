---
search: false
---

# Soluciones de la sección 3.6

Soluciones de los ejercicios de la sección «[3.6 Generar, comparar y ordenar](./seccion-3-6.md)»
del [capítulo 3](./index.md): los ★ del texto y los de su [práctica](./practica-3-6.md), en el
orden de la práctica.

## Ejercicio 3-6-01 — Cuatro igualdades {#ejercicio-3-6-01}

**Cómo se responde.** Cada fila se resuelve con la tabla de la sección: `=` mira el valor numérico
y solo acepta números; `eqv?` pregunta si es el mismo objeto, y con números, si es el mismo número
con la misma exactitud; `eq?` es como `eqv?` salvo con números y caracteres; `equal?` compara el
contenido, entrando en listas y cadenas. Los nombres del contexto importan: `nombres` y `otros` se
construyen por separado, y `los-mismos` es otro nombre para la lista de `nombres`.

::: solucion 3-6-01
:::

**Lo que la tabla evita.** Todas las filas tienen una respuesta fijada por el informe R5RS, y por
eso Racket y el sitio responden lo mismo. Quedaron afuera, a propósito, las preguntas que el
informe deja sin especificar (sección 6.1):

- `(eq? 2 2)` o `(eq? #\a #\a)`: con números y caracteres, `eq?` puede responder `#t` o `#f`. Para
  números se usa `eqv?` o `=`, y para caracteres, `eqv?` o `char=?`.
- `(eqv? "mate" "mate")` o `(eq? '(1 2) '(1 2))`: dos constantes escritas en el programa pueden
  ser la misma caja o dos cajas, según el intérprete. Con cadenas, Racket las comparte y el sitio
  no, como mostró la sección 1.6.
- `(eqv? (lambda (x) x) (lambda (x) x))`: dos procedimientos que hacen lo mismo pueden ser el
  mismo objeto o no. La fila de la tabla usa dos `lambda` que devuelven valores distintos, para las
  que el informe sí exige `#f`.

**La clasificación.** La regla práctica: `=` para números cuando la exactitud no importa, `eqv?`
para números y caracteres cuando sí importa, `eq?` para símbolos y para preguntar si es la misma
caja, y `equal?` para listas y cadenas. Cuando hay dudas, `equal?` es la más segura: responde
`#t` en todos los casos en que lo hace `eqv?`, y además en los de contenido igual.

## Ejercicio 3-6-02 — La conjetura de Goldbach {#ejercicio-3-6-02}

**Ejemplos primero.** 28 es 5 + 23, y también 11 + 17; el enunciado pide el de menor `p`, así que
`(goldbach 28)` es `(5 23)`. 4 es 2 + 2, el único caso con el primo 2. 100 es 3 + 97.

**Buscar entre los naturales.** No hay una lista que recorrer: los candidatos se generan. Se
prueba `p = 2`; si `p` y `n - p` son primos, la respuesta es `(p n-p)`; si no, se prueba `p + 1`.
Es la forma de `intervalo` sin caso base vacío: la recursión sube de a uno hasta encontrar.
`goldbach` necesita empezar en 2, y para eso hace falta un argumento más: la auxiliar
`goldbach-desde` recibe el candidato.

::: solucion 3-6-02
:::

**¿Termina?** `goldbach-desde` no tiene un caso base que corte la búsqueda: termina cuando
encuentra. Si para algún par no hubiera dos primos, la llamada no terminaría. La conjetura dice que
eso no pasa, y se comprobó para todos los pares hasta números enormes, pero no está demostrada.
La precondición de `goldbach` es la conjetura misma.

**Otras soluciones.** Generar primero los candidatos, de 2 a la mitad de `n`, con `intervalo`, y
buscar después el primero que sirve. Si `p` pasara la mitad, `n - p` sería menor que `p` y ya se
habría probado como primer número. Esta versión devuelve `#f` si no encuentra ninguno, en lugar de
no terminar:

::: solucion 3-6-02 con-intervalo
:::

El ejercicio 3-6-37 calcula la composición de todos los pares de un rango.

## Ejercicio 3-6-03 — iguales? a mano {#ejercicio-3-6-03}

**Ejemplos primero.** `(a 1 b)` y `(a 1 b)` son iguales. `(a b)` y `(a b c)` no: una se termina
antes. `(x y)` y `(y x)` tampoco: tienen los mismos elementos, en otro orden.

**Los casos.** Hay dos listas, y cada una puede ser vacía o un `cons`: cuatro combinaciones.

- Las dos vacías: iguales.
- Una vacía y la otra no: distintas, porque tienen distinto largo.
- Las dos con un primero: iguales si los primeros son `eqv?` y los restos son iguales.

La pregunta por «una vacía» se escribe con `or`, después de haber descartado que lo sean las dos:

::: solucion 3-6-03
:::

**Lo que Verificar no ve.** El enunciado prohíbe `equal?`, y una solución que lo use pasa las
pruebas igual: la última prueba compara justamente con `equal?`. Esa restricción la revisa quien
lee el código.

**Otras soluciones.** Las mismas preguntas en una fórmula con `or` y `and`: las dos vacías, o las
dos son pares con primeros iguales y restos iguales. `and` deja de evaluar en cuanto algo es `#f`,
y por eso nunca pide el `car` de una vacía:

::: solucion 3-6-03 con-and
:::

Para listas con sublistas, `iguales?` tiene que entrar en cada sublista: es el `equal?` de los
árboles, de la sección 4.5.

## Ejercicio 3-6-04 — ¿Está ordenada? {#ejercicio-3-6-04}

**Ejemplos primero.** `(1 2 2 5)` está ordenada: cada uno es menor o igual que el siguiente.
`(1 2 5 4)` no, por el último par. La vacía y `(7)` están ordenadas: no tienen ningún par que
falle.

**Los casos.** La pregunta compara el primero con el **segundo**, así que la lista necesita dos
elementos. La vacía y la de un elemento son casos base, como en `sin-repetidos-consecutivos` de la
sección 3.5. Con dos o más: el primer par en orden, **y** el resto ordenado.

**Las predicciones.** La tabla prueba la versión con `and` de `decreciente?`. `(30 25)` tiene un
solo par, en orden: `#t`. `(30 25 28)` tiene el primer par bien y el segundo mal: `and` necesita
los dos, y da `#f`. `(25 30 28)` falla en el primero, y `and` ni siquiera mira el resto.

::: solucion 3-6-04
:::

**`decreciente?` y las listas no vacías.** Su contrato pide una lista no vacía, como el `minimo`
de la sección 3.4, y por eso tiene un solo caso base, la lista de un elemento. Con `'()`, pediría
`(cdr '())`. La pregunta usa `>`: un empate no cuenta como decreciente.

**Otras soluciones.** Una cláusula por cada respuesta, en lugar de `and`: si el primer par falla,
`#f`; si no, lo que diga el resto. Es la forma de `pertenece?` de la sección 3.2, con las
respuestas cambiadas:

::: solucion 3-6-04 con-cond
:::

El capítulo 5 escribe `ordenada?` con un plegado.

## Ejercicio 3-6-05 — Primos en un rango {#ejercicio-3-6-05}

**Ejemplos primero.** Entre 10 y 20 están 11, 13, 17 y 19. Entre 24 y 28 no hay ninguno. Hasta 1,
tampoco. El siguiente primo de 13 es 17, y el de 1 es 2.

**Generar y filtrar a la vez.** `primos-entre` tiene la forma de `intervalo` con una cláusula más:
si `m` pasó a `n`, la vacía; si `m` es primo, va delante; si no, se sigue sin él. Es el molde
«filtrar» de la sección 3.5 sobre una lista que nunca se arma entera. `primos-hasta` es un caso
particular.

**`primalidades`.** Las cotas pueden venir en cualquier orden: con `min` y `max` se ordenan, y la
auxiliar `etiquetadas` hace el trabajo. Cada número da una lista de dos elementos, y la etiqueta
se elige con un `if` adentro del `list`.

**`siguiente-primo`.** Una búsqueda como la de `goldbach`: se prueba `n + 1`, y si no es primo, se
busca el siguiente de `n + 1`. Termina porque hay infinitos primos.

::: solucion 3-6-05
:::

**Ambigüedad.** La fuente etiqueta con «sí» y «no». En el código se usan `primo` y `no-primo`: los
símbolos se escriben sin tilde, y `si` sin tilde es otra palabra.

**Otras soluciones.** En dos pasos: generar el intervalo entero y filtrarlo con `primos-de` del
ejercicio 3-2-19. Se lee como la definición («los primos del intervalo»), y arma una lista que
después se descarta en parte:

::: solucion 3-6-05 con-intervalo
:::

## Ejercicio 3-6-06 — Prefijo y sufijo {#ejercicio-3-6-06}

**Ejemplos primero.** `(a c)` es prefijo de `(a c g t)`; `(c g)` no, porque está en el medio. La
vacía es prefijo de cualquier lista. `(a c g)` no es prefijo de `(a c)`: es más largo.

**Los casos de `prefijo?`.** Primero se mira `p`: si se terminó, todo coincidió, `#t`. Si no, pero
`l` se terminó, a `p` le sobran elementos, `#f`. Si los dos tienen un primero, tienen que
coincidir, y el resto de `p` tiene que ser prefijo del resto de `l`. El orden de las dos primeras
preguntas importa: con las dos vacías, la respuesta es `#t`.

**`sufijo?` a partir de `prefijo?`.** Un sufijo se lee de atrás para adelante: si se invierten las
dos listas, el sufijo pasa a ser un prefijo. Resolver primero una variante y derivar de ella el
problema original es una estrategia que sirve en muchos otros problemas.

**`siguiente-al-prefijo`.** La misma recursión que `prefijo?`, con otra respuesta cuando `p` se
termina: el primero de lo que queda de `l`, si queda algo.

::: solucion 3-6-06
:::

**Ambigüedad.** Si `p` es toda la lista, ¿qué sigue? Nada: la respuesta es `#f`, como cuando `p` no
es prefijo. Una respuesta de `#f` no distingue los dos casos; si importara, la función podría
devolver un símbolo distinto para cada uno.

`prefijo?` ya estaba escrita en el ejercicio 3-3-22, para sustituir un patrón, y la usa también
`sublista?` del 3-3-26.

## Ejercicio 3-6-07 — Generar con una cuenta {#ejercicio-3-6-07}

**Ejemplos primero.** Los pares de 3 a 10 son 4, 6, 8 y 10. La tabla del 7 son diez números, de 7 a
70. Los cuadrados hasta 4 son 1, 4, 9 y 16.

**Tres intervalos con algo más.** Las tres funciones generan como `intervalo` y cambian una sola
cosa:

- `pares-entre` salta de a dos cuando encuentra un par, y de a uno cuando no;
- `tabla-de-multiplicar` agrega `n` por `k`, con `k` de 1 a 10;
- `cuadrados-hasta` agrega el cuadrado de `k`, con `k` de 1 a `n`.

Las dos últimas necesitan una auxiliar con el contador `k` como argumento.

::: solucion 3-6-07
:::

**Otras soluciones.** Generar el intervalo y transformarlo después, con las funciones del molde
«transformar» de la sección 3.5. Para los pares, el intervalo va de la mitad de `a` (redondeada
hacia arriba) a la mitad de `b`, y cada número se duplica. Las mismas pruebas pasan con las dos
maneras:

::: solucion 3-6-07 con-intervalo
:::

La primera manera no arma ninguna lista de más; la segunda se lee como una frase («los cuadrados
del intervalo de 1 a `n`»). El capítulo 5 escribe la segunda con `map`.

## Ejercicio 3-6-08 — Divisores {#ejercicio-3-6-08}

**Ejemplos primero.** Los divisores de 12 son 1, 2, 3, 4, 6 y 12. Los de 13, que es primo, 1 y 13.
Los de 12 que no pasan de 5: 1, 2, 3 y 4.

**Generar y filtrar.** Se prueba cada `d` de 1 a la cota: si divide a `n`, va; si no, se saltea.
La auxiliar `divisores-entre` lleva el candidato `d` y la cota `k`. `divisores-hasta` empieza en
1, y `divisores` es el caso en que la cota es `n` mismo.

::: solucion 3-6-08
:::

**Referencias.** Los números perfectos de la sección 3.7 suman los divisores propios, y el máximo
común divisor por listas de la sección 3.8 interseca dos listas de divisores.

## Ejercicio 3-6-09 — Factoriales en lista {#ejercicio-3-6-09}

**Ejemplos primero.** Los factoriales de 0 a 4 son 1, 1, 2, 6 y 24. Los de los pares menores que 7
son los de 0, 2, 4 y 6: 1, 2, 24 y 720.

**Primero, lo directo.** Una auxiliar con el contador `k`, como `cuadrados-desde`, que agrega
`(factorial k)`. Para los pares, `k` salta de a dos y se detiene en `n`, sin incluirlo.

::: solucion 3-6-09
:::

**Otras soluciones.** La versión directa calcula cada factorial desde cero: para el de 10 hace diez
multiplicaciones, aunque el de 9 ya estaba calculado. Llevando el factorial de `k` como argumento,
el de `k + 1` sale con **una** multiplicación. Para los pares, con dos:

::: solucion 3-6-09 llevando-el-anterior
:::

La sección 3.10 cuenta las multiplicaciones de cada versión: para la lista de 0 a `n`, la primera
hace del orden de $n^2/2$ y la segunda, `n`.

## Ejercicio 3-6-10 — Fibonacci en lista {#ejercicio-3-6-10}

**Ejemplos primero.** Los primeros ocho son 0, 1, 1, 2, 3, 5, 8 y 13. Los primeros dos, 0 y 1.
Ninguno, la vacía.

**Llevar los dos anteriores.** Cada número es la suma de los dos anteriores, así que la auxiliar
recibe dos consecutivos, `a` y `b`. Pone `a` en la lista, y la llamada siguiente recibe `b` y
`a + b`: el par se corre un lugar. El contador `k` dice cuántos faltan.

::: solucion 3-6-10
:::

**Por qué no llamar a `fibonacci`.** La `fibonacci` de la sección 1.8 se llama a sí misma dos
veces, y para `n` igual a 50 hace decenas de miles de millones de llamadas: la prueba del número 50 no
terminaría a tiempo. La lista con los dos anteriores hace una llamada por número. La sección 3.10
cuenta por qué.

## Ejercicio 3-6-11 — Rangos con datos {#ejercicio-3-6-11}

**Ejemplos primero.** `(hasta-el-anterior 4)` es `(1 2 3)`. `(progresion 1000 50 3)` es
`(1000 1050 1100)`. Los cobros del comercio en diciembre, el mes 12, son 1000 + 11 × 50 = 1550.

**Las piezas.** `hasta-el-anterior` es un `intervalo` de 1 a `n - 1`. `progresion` es como
`consecutivos-desde` de la sección, con un paso cualquiera en lugar de 1. `saldos` es la
`suma-de-tuplas-iguales` de la sección 3.5 con una resta, y `algun-saldo-mayor?`, el molde
«buscar».

::: solucion 3-6-11
:::

**El resultado.** Los cobros suben 50 por mes y los gastos 80: el saldo baja 30 por mes. Empieza
en 100 y en mayo ya es negativo. Hay algún saldo mayor que 50 (enero y febrero), y ninguno mayor
que 100.

## Ejercicio 3-6-12 — Replicar según otra lista {#ejercicio-3-6-12}

**Ejemplos primero.** `(a b c)` con `(2 0 3)` da dos `a`, ninguna `b` y tres `c`:
`(a a c c c)`.

**El diseño en cuatro pasos.** Con ese ejemplo: el primero, `a`, aporta `(copias 'a 2)`, que es
`(a a)`; el resto, `(b c)` con `(0 3)`, da `(c c c)`. Falta concatenarlos. Las dos listas bajan
juntas, como en `suma-de-tuplas-iguales`, y como tienen el mismo largo basta preguntar por una.

::: solucion 3-6-12
:::

**Referencias.** `repetidos-n-veces` del ejercicio 3-5-25 repite todos la misma cantidad de veces;
aquí cada uno tiene la suya. `decodificada` del ★ 3-5-03 hace lo mismo con la cantidad y el
elemento juntos en una corrida.

## Ejercicio 3-6-13 — ¿Todos iguales? {#ejercicio-3-6-13}

**Ejemplos primero.** `(a a a)`: sí. `(a a b)` y `(b a a)`: no. La vacía y `(7)`: sí, porque no
tienen dos elementos distintos.

**Los casos.** Son los de `ordenada?` del ejercicio 3-6-04, con `equal?` en lugar de `<=`: si cada
uno es igual al siguiente, por transitividad todos son iguales al primero.

::: solucion 3-6-13
:::

**El predicado sin nombre.** `misterio?` responde `#f` en cuanto encuentra un elemento que es un
par, y `#t` si llega a la vacía sin encontrarlo: dice si la lista **no tiene sublistas**. La fila
de `(() 1)` es la trampa: la vacía es una lista, pero no un par, y `pair?` la deja pasar. El nombre
que conviene es `sin-sublistas?`, con la aclaración de que una sublista vacía no cuenta.

El ejercicio 3-6-32 escribe `todos-iguales?` de otras dos maneras.

## Ejercicio 3-6-14 — Pares adyacentes iguales {#ejercicio-3-6-14}

**Ejemplos primero.** En `(a a a b)`, la primera `a` es igual a la segunda, y la segunda a la
tercera: 2. En `(no me no me)` ningún vecino se repite: 0. En `(z z z z)`, 3.

**Los casos.** El molde «contar» de la sección 3.4 con una pregunta que mira dos elementos, como
`sin-repetidos-consecutivos`. Una lista con menos de dos elementos no tiene vecinos: 0. Con dos o
más, el primero suma 1 si es igual al segundo, y se sigue con el `cdr`, para que el segundo se
compare con el tercero.

::: solucion 3-6-14
:::

**Un error frecuente.** Seguir con `(cdr (cdr l))` cuando el par coincide saltea un vecino: con
`(a a a b)` cuenta el par de las dos primeras y después compara la tercera `a` con la `b`, y da 1.
Es el mismo error del ejercicio 3-5-30.

## Ejercicio 3-6-15 — Repetir una lista k veces {#ejercicio-3-6-15}

**Ejemplos primero.** `(a b)` tres veces es `(a b a b a b)`. Ninguna vez, la vacía. La vacía
repetida cinco veces sigue siendo la vacía.

**La recursión va sobre `k`.** Es `copias` con listas: en lugar de poner un elemento con `cons`, se
pone la lista entera con `concatenada`. La lista `l` no cambia en ninguna llamada.

::: solucion 3-6-15
:::

**La tortuga.** Con la tortuga del ejercicio 3-4-29, `(lista-repetida '((avanza 3) (gira derecha))
4)` es el recorrido de un cuadrado de lado 3: después de cuatro tramos y cuatro giros, la tortuga
vuelve a `(0 0)` mirando al norte. Repetir un recorrido es la manera de dibujar figuras regulares
con una tortuga.

## Ejercicio 3-6-16 — Envuelto n veces {#ejercicio-3-6-16}

**Ejemplos primero.** `(envuelto 'k 0)` es `k`, sin paréntesis. Con 1, `(k)`; con 2, `((k))`.

**La plantilla de los naturales.** Para 0, `x`. Para `n` mayor que 0, la lista de un solo elemento
que contiene el resultado para `n - 1`: `(list (envuelto x (- n 1)))`. Cada nivel agrega un par de
paréntesis por fuera.

::: solucion 3-6-16
:::

**La función sin nombre.** `misterio` hace casi lo mismo, pero la lista de cada nivel tiene **dos**
elementos: `x` y el resultado del nivel anterior. Por eso cada nivel agrega una `k` y un par de
paréntesis, y con `n` hay `n + 1` letras: una por cada llamada con `n` mayor que 0 y una más del
caso base. La firma de las dos dice «`a` o lista»: con `n` igual a 0, el resultado no es una
lista.

## Ejercicio 3-6-17 — Radios concéntricos {#ejercicio-3-6-17}

**Ejemplos primero.** Desde 10, de a 3: 10, 7, 4, 1; el siguiente sería -2, que no es un radio.
Desde 9, de a 3: 9, 6, 3, y el 0 no va.

**`radios`.** La recursión va sobre `r`, que baja de a `paso`. El caso base pregunta `(<= r 0)`, y
no `(= r 0)`: con 10 y 3, `r` salta del 1 al -2 sin pasar por el 0, como `copias` con 2.5 en la
sección. Con un paso fraccionario exacto, `1/4`, las cuentas son exactas.

**`circulos`.** La plantilla de los naturales con un caso base que no es la vacía: el círculo de
radio 0 también es una figura, y va al final.

::: solucion 3-6-17
:::

**Ambigüedad.** ¿Un radio 0 es un círculo? En `radios`, no; en `circulos`, sí, porque la fuente lo
pide. Cada función dice en su contrato lo que hace con el 0.

## Ejercicio 3-6-18 — Mezcla con muchos argumentos {#ejercicio-3-6-18}

**Ejemplos primero.** `(ordenados 5 2 8)` es `(2 5 8)`. `(ordenados)` es `()`. La mediana de 7, 1,
4, 9 y 3 es 4: ordenados son 1, 3, 4, 7, 9, y 4 está en el medio.

**Una lambda con cantidad variable de argumentos.** La sección 1.5 mostró que
`(define (f . numeros) …)` recibe todos los argumentos en una lista. Con la lista en la mano, el
resto ya está escrito: `ordenada-por-mezcla`.

::: solucion 3-6-18
:::

**La mediana.** En la lista ordenada de `n` elementos, con `n` impar, el del medio está en la
posición `n/2` redondeada hacia abajo, contando desde 0: `list-ref` y `quotient` de la sección 1.8.
Con una cantidad par, la mediana suele definirse como el promedio de los dos del medio; el
enunciado pide una cantidad impar para no elegir.

## Ejercicio 3-6-19 — Diferencias hasta un número {#ejercicio-3-6-19}

**Ejemplos primero.** De `(5 3 8 1)`, las diferencias son `(2 5 7)`; de ahí, `(3 2)`; de ahí,
`(1)`. Queda un número: 1.

**Los huecos.** El primero es la respuesta cuando queda un solo número: ese número, `(car l)`. El
segundo es el argumento de la llamada recursiva: la lista de las diferencias de `l`.

::: solucion 3-6-19
:::

**Una recursión distinta.** La llamada no recibe el `cdr` de `l`, sino otra lista, calculada a
partir de `l`. Termina porque esa lista tiene un elemento menos. Es recursión generativa, como la
del ordenamiento por mezcla de la sección.

## Ejercicio 3-6-47 — Pertenencia para cualquier tipo de dato {#ejercicio-3-6-47}

**Las predicciones.** Con símbolos, `pertenece-simbolo?` funciona: `'te` es el mismo objeto
dondequiera que aparezca. Con una lista construida con `list`, no: `eq?` compara cajas, y
`(list 1 2)` es una caja nueva. Solo encuentra un elemento de `puntos` si recibe **esa** caja, como
`(car puntos)`.

**La generalización.** Cambiar `eq?` por `equal?`, la igualdad que compara contenidos y sirve para
cualquier dato:

::: solucion 3-6-47
:::

**Exactitud.** `(pertenece? 2 '(1.0 2.0))` es `#f`: `equal?` responde como `eqv?` con números, y 2
y 2.0 tienen distinta exactitud. Si los números de la lista pueden ser exactos o inexactos, conviene
una versión que compare con `=`, solo para números.

Es la `pertenece?` del ejemplo de la sección 3.2. *The Little Schemer* recorre el mismo camino:
escribe sus funciones con `eq?` y las generaliza al final.

## Ejercicio 3-6-20 — Producto cartesiano {#ejercicio-3-6-20}

**Ejemplos primero.** De `(a b)` y `(1 2)` salen cuatro listas: `(a 1)`, `(a 2)`, `(b 1)` y
`(b 2)`. Con tres símbolos y cuatro números, doce. Si una de las listas es vacía, ninguna.

**`producto-cartesiano`, en cuatro pasos.** Con el ejemplo: la cabeza `a` da, con
`distribuido-a-izquierda` del ejercicio 3-5-16, `((a 1) (a 2))`; el resto, `(b)`, da
`((b 1) (b 2))`. Falta concatenarlos. Es el molde «acumular» con `concatenada` como operación.

**Varias listas.** Con `((a b) (1 2) (x))`, cada combinación toma un elemento de cada lista. Las
combinaciones del resto, `((1 2) (x))`, son `((1 x) (2 x))`. Cada elemento de la primera lista,
`a` y `b`, se antepone a cada una de ellas, con `antepuesto-a-cada-una` del ejercicio 3-3-08, y los
resultados se concatenan: eso hace la auxiliar `antepuestos-uno-por-uno`.

**El caso base.** El producto de ninguna lista es `(())`: una sola combinación, la vacía. No es
`'()`, que significaría «ninguna combinación» y anularía todo el producto, como un 0 en una
multiplicación. Con `(())` como neutro, el producto de una lista `(a b c)` da `((a) (b) (c))`.

::: solucion 3-6-20
:::

**Referencias.** El producto de dos conjuntos es el ejercicio 3-8-23. El capítulo 5 escribe estos
productos con `map` y un aplanado.

## Ejercicio 3-6-21 — Barajados hasta volver {#ejercicio-3-6-21}

**Ejemplos primero.** La sección 3.3 mostró que el mazo de ocho vuelve al orden en tres barajados.
Con dos cartas, uno: barajar `(1 2)` da `(1 2)`. Con cuatro, `(1 3 2 4)` y otra vez `(1 2 3 4)`:
dos.

**Lo que hay que llevar.** Para saber si el mazo volvió, hay que compararlo con el original; para
responder cuántos barajados se hicieron, hay que contarlos. La auxiliar `barajados-necesarios`
recibe las tres cosas: el original, el mazo actual y la cuenta. Si el mazo es igual al original,
la respuesta es la cuenta; si no, se baraja una vez más y se suma uno.

**Dónde empezar.** El mazo de partida ya es igual al original: si la comparación se hiciera antes
de barajar, la respuesta sería 0. Por eso `barajados-hasta-volver` empieza con el mazo ya barajado
una vez y la cuenta en 1.

::: solucion 3-6-21
:::

**El resultado.** Con 52 cartas son 8 barajados: un mago que sabe barajar perfecto puede devolver
el mazo a su orden delante del público. Con 64, solo 6, y con 10, también 6. La cantidad no crece
con el mazo de una manera simple; depende de cuántas veces hay que duplicar 1 para volver a 1
contando módulo `n - 1`.

**La comparación.** `equal?` compara las dos listas elemento por elemento; `iguales?` del ejercicio
3-6-03 serviría igual, porque las cartas son números.

## Ejercicio 3-6-22 — Comparar dos listas {#ejercicio-3-6-22}

**Ejemplos primero.** `(1 2 3)` y `(2 3 4)`: cada uno es menor, `#t`. `(1 3)` y `(2 3)`: el
segundo par empata, `#f`. `(a b)` y `(x y z)`: la primera es más corta, `menor`.

**`menores-uno-a-uno?`.** Las cuatro combinaciones de `iguales?` del ejercicio 3-6-03, con `<` en
lugar de `eqv?`.

**`comparacion-de-largos`, sin `length`.** Se recorren las dos a la vez, sacando un elemento de
cada una: la que se termina primero es la más corta. Si se terminan juntas, tienen el mismo largo.
Con la comparación hecha, `la-de-menor-largo` elige: la segunda solo si la primera es más larga.

::: solucion 3-6-22
:::

**Ambigüedad.** Con largos distintos, ¿`menores-uno-a-uno?` compara lo que puede y descarta lo que
sobra, o responde `#f`? Las dos lecturas son posibles; el enunciado elige `#f`, porque una
posición sin pareja no cumple la condición. En `la-de-menor-largo`, un empate devuelve la primera.

**Por qué sin `length`.** Con una lista muy larga y otra corta, `length` recorre la larga entera;
recorrer las dos a la vez se detiene cuando se termina la corta.

**Otras soluciones.** `la-de-menor-largo` con su propio recorrido, sin pasar por la comparación:
una auxiliar recibe las dos listas originales y dos «dedos» que bajan por ellas, y devuelve la
original cuyo dedo llega primero a la vacía:

::: solucion 3-6-22 con-auxiliar
:::

La parte del ejercicio con el predicado como argumento, en lugar de `<`, vuelve en la sección 5.1.

## Ejercicio 3-6-23 — De número a bits {#ejercicio-3-6-23}

**Ejemplos primero.** 6 es 110 en base 2; del menos significativo al más, `(0 1 1)`. 13 es 1101:
`(1 0 1 1)`. 0 es la lista vacía, como en `valor-binario`.

**La plantilla de la división.** El bit menos significativo de `n` es el resto de dividir por 2. Los
demás son los bits de la mitad entera de `n`: 6 da resto 0 y mitad 3, y los bits de 3 son `(1 1)`.
La recursión no baja de a uno, como en la plantilla de los naturales, sino a la mitad; termina
porque la mitad de un número positivo es menor que él, y llega a 0.

::: solucion 3-6-23
:::

**Ida y vuelta.** `valor-binario` del ejercicio 3-4-27 es la inversa: `(valor-binario (bits n))` es
`n` para todo natural. Al revés vale solo si la lista no termina en ceros: `(0 1 0)` vale 2, pero
`(bits 2)` es `(0 1)`. Los ceros del final no cambian el valor, como los ceros a la izquierda de un
número escrito.

## Ejercicio 3-6-24 — Ordenar por selección {#ejercicio-3-6-24}

**Ejemplos primero.** `(4 1 3 1)` da `(1 1 3 4)`. Una lista ya ordenada queda igual; la vacía,
también.

**Los pasos.** El mínimo de `(4 1 3 1)` es 1, y va primero. Lo que sigue es el resto ordenado, y el
resto es la lista **sin ese 1**: `(4 3 1)`, con `sin-primero`. Se quita una sola aparición: si se
quitaran todas, el resultado perdería el otro 1.

**Una recursión que no va sobre el `cdr`.** La llamada recibe `(sin-primero m l)`, que tiene un
elemento menos que `l`, aunque no sea su `cdr`. El mínimo se nombra con `let`, porque se usa dos
veces.

::: solucion 3-6-24
:::

**Selección e inserción.** Las dos ponen los elementos en su lugar de a uno. La de inserción toma
el **primero** y busca su lugar en el resto ordenado; la de selección busca el **menor** y lo deja
primero. La sección 3.10 compara cuántas comparaciones hace cada una.

## Ejercicio 3-6-25 — Ordenar con otro criterio {#ejercicio-3-6-25}

**Ejemplos primero.** `(3 8 3 1)` de mayor a menor es `(8 3 3 1)`. Las frutas `"pera"`, `"kiwi"` y
`"uva"` por largo dan `("uva" "pera" "kiwi")`: pera y kiwi tienen cuatro letras, y quedan en el
orden en que estaban. En orden alfabético, `("kiwi" "pera" "uva")`.

**Qué se cambia.** Cada ordenamiento es una copia de `ordenada-por-insercion` con su propia
inserción, y cada inserción cambia una sola cosa: la pregunta que decide si el nuevo va adelante.

| Ordenamiento | El nuevo va delante del primero si… |
|---|---|
| de mayor a menor | `(>= x (car l))` |
| cadenas por largo | `(<= (string-length s) (string-length (car l)))` |
| listas por largo | `(<= (length x) (length (car l)))` |
| alfabético | no es cierto que `(string<? (car l) s)` |

::: solucion 3-6-25
:::

**Los empates.** Con `<=`, el nuevo queda delante de los que empatan con él. Como el ordenamiento
inserta el primero de la lista en el resto ya ordenado, los que empatan con él estaban después: el
orden original se conserva. Un ordenamiento que conserva el orden de los empatados se llama
**estable**; con `<`, el de las cadenas no lo sería, y `("bb" "a" "cc" "d")` daría `"cc"` antes que
`"bb"`.

**Lo que Verificar no ve.** El enunciado prohíbe `sort`; una solución que lo use pasa las pruebas,
y la restricción la revisa quien lee el código. Recibir la comparación como argumento, para no
copiar el ordenamiento cuatro veces, es L-99 P28, de la sección 5.3.

## Ejercicio 3-6-26 — Ordenada o partida {#ejercicio-3-6-26}

**Ejemplos primero.** `(9 6 5 2)` viene de mayor a menor: sus pares son `(6 2)` y sus impares
`(9 5)`, y el par que los junta se escribe `((6 2) 9 5)`. `(5 9 2)` no viene así, y se ordena:
`(2 5 9)`.

**Dos piezas y una decisión.** `no-creciente?` es `ordenada?` del ejercicio 3-6-04 con `>=`. La
función principal pregunta, y según la respuesta arma el par con los filtros `pares` e `impares`
de la sección 3.5 o llama al ordenamiento.

::: solucion 3-6-26
:::

**Cómo se escribe el par.** `(cons '(6 2) '(9 5))` es un par cuyo `car` es `(6 2)` y cuyo `cdr` es
`(9 5)`. Como el `cdr` es una lista, Scheme lo escribe sin punto: `((6 2) 9 5)`, igual que una lista
de tres elementos. Para separar las dos partes se usan `car` y `cdr`, no `car` y `cadr`.

**Ambigüedad.** La vacía y una lista de un elemento vienen «de mayor a menor», y dan un par: la
vacía da `(())`, el par de dos vacías. La fuente devuelve dos valores con `values`; la Parte I no
usa valores múltiples, y el par los reemplaza.

## Ejercicio 3-6-27 — Probar un ordenamiento {#ejercicio-3-6-27}

**Qué propiedades tiene un ordenamiento correcto.** El resultado está ordenado, y tiene los mismos
elementos que la lista, cada uno tantas veces como aparecía. «Ordenado» solo no alcanza: la vacía
está ordenada, y un ordenamiento incorrecto que devuelve `'()` pasaría. «Los mismos elementos» solo
tampoco: la lista original los tiene, y no está ordenada.

**Contar las apariciones.** Para cada elemento de `l`, se cuenta cuántas veces aparece en `l` y en
el resultado, con `apariciones` de la sección 3.4. Si además los dos tienen el mismo largo, el
resultado no tiene lugar para elementos inventados: todos sus lugares están ocupados por los de
`l`.

::: solucion 3-6-27
:::

**Las trampas que detecta.** La vacía falla en el largo. `(1 2 4)` está ordenada y tiene el largo
correcto, pero el 3 aparece una vez en `l` y ninguna en el resultado. `(1 1 2)` para `(2 1 2)`
tiene un 2 de menos y un 1 de más: las cuentas del 2 difieren.

**Una prueba por propiedades.** Las pruebas de siempre comparan con un valor esperado, que alguien
calculó a mano. Esta comprueba una propiedad, y sirve para cualquier lista, también para listas al
azar generadas con `aleatorio`. No dice cuál es el resultado correcto: dice si uno lo es.

## Ejercicio 3-6-28 — Orden lexicográfico {#ejercicio-3-6-28}

**Ejemplos primero.** «sol» va antes que «sola»: es su prefijo. «sal» va antes que «sol»: difieren
en la segunda letra, y la `a` va antes que la `o`. «mar» no va antes que «mar».

**Los casos de `antes-en-el-diccionario?`.** Se buscan las primeras letras distintas:

- si `p2` se terminó, `p1` no puede ir antes: o es más larga, o es igual;
- si `p1` se terminó (y `p2` no), `p1` es prefijo de `p2` y va antes;
- si las primeras letras difieren, deciden ellas, con `char<?`;
- si son iguales, deciden los restos.

El orden de las dos primeras preguntas resuelve el caso de las dos vacías: una palabra no va antes
que sí misma. `lexicograficamente-menor?` es la misma función con `<` y `>` en lugar de `char<?`.

**El comparador de tres vías.** En lugar de responder sí o no, responde `menor`, `igual` o `mayor`.
Para símbolos, se comparan sus nombres como cadenas, con `symbol->string` y `string<?`. Para listas
de símbolos, se comparan los primeros: si no son iguales, esa es la respuesta; si son iguales,
decide la comparación de los restos.

::: solucion 3-6-28
:::

**Mayúsculas.** Con `'Ana` y `'ana`, `comparacion-de-simbolos` da `menor` en el sitio, porque la `A`
va antes que la `a`. En Racket con R5RS da `igual`: el lector de R5RS no distingue mayúsculas, y
los dos símbolos son el mismo, `ana`. Las pruebas usan solo minúsculas, como todo el código del
curso. *Concrete Abstractions* usa un ejemplo con mayúsculas que en el sitio da otro resultado.

**Referencias.** `posterior?` del ejercicio 3-4-12 compara versiones de dos números con la misma
idea. El comparador de tres vías es el `compare` de Haskell del recuadro de la sección.

## Ejercicio 3-6-29 — Una letra de más {#ejercicio-3-6-29}

**Ejemplos primero.** «gatos» es «gato» con una `s` al final; «gato» es «gto» con una `a` en el
medio; «asol» es «sol» con una `a` al principio; «sool» es «sol» con una `o` repetida. «patos» no:
cambia la `g` y agrega la `s`.

**Los casos.** Si al sacar la primera letra de `larga` queda `corta`, la letra insertada es esa
primera. Si no, las primeras de las dos tienen que coincidir, y la letra insertada está más
adelante: se sigue con los restos. Las preguntas por las vacías van en orden: si `larga` se
terminó, no le sobra ninguna letra; si `corta` se terminó y `larga` no es una sola letra, sobran
demasiadas.

::: solucion 3-6-29
:::

**La versión con error.** Confunde dos cosas. Cuando las primeras letras difieren, compara los
**restos de las dos**: eso detecta una letra **cambiada**, no insertada, y por eso acepta «sal».
Y cuando `corta` se termina, responde `#t` sin mirar cuántas letras sobran en `larga`: acepta
«soles» y hasta «sol». Sus falsos negativos vienen del primer error: con «asol» compara `(o l)` con
`(s o l)`. Con «sool», recorre la `s` y la `o`, y al llegar a la `l` frente a la segunda `o`
compara `()` con `(l)`.

**Dos maneras de equivocarse.** Un falso positivo responde `#t` cuando la respuesta es `#f`; un
falso negativo, `#f` cuando es `#t`. Las pruebas tienen que buscar los dos: una prueba que solo
mira casos con respuesta `#t` no ve los falsos positivos.

## Ejercicio 3-6-30 — El mismo par dos veces {#ejercicio-3-6-30}

**Ejemplos primero.** En `(a b c a b)`, el par «`a` seguida de `b`» aparece al principio y al
final: `#t`. En `(a b b a)`, `a b` aparece una vez y `b a` otra: son pares distintos, `#f`.

**Dos funciones.** `seguidos?` busca un par en una lista: el molde «buscar» con una pregunta que
mira dos elementos. `par-repetido?` toma el primer par de la lista y lo busca en el **resto**,
desde el segundo elemento; si no está, sigue con el par siguiente.

::: solucion 3-6-30
:::

**Ambigüedad.** En `(x x x)`, el par `x x` aparece en las posiciones 1-2 y 2-3, que comparten la
`x` del medio. Buscando en el `cdr`, la solución lo cuenta como repetido. Si las apariciones no
pudieran compartir un elemento, la búsqueda tendría que empezar en el `cdr` del `cdr`.

## Ejercicio 3-6-31 — Corridas no decrecientes {#ejercicio-3-6-31}

**Ejemplos primero.** `(1 3 2 5 4)`: 1 y 3 suben, 3 y 2 bajan, 2 y 5 suben, 5 y 4 bajan. Las
corridas son `(1 3)`, `(2 5)` y `(4)`.

**La misma forma que `empaquetada`.** La sección 3.5 agrupó los elementos iguales consecutivos; aquí
se agrupan los que no bajan. Con el diseño en cuatro pasos sobre `(1 3 2 5 4)`: las corridas del
resto son `((3) (2 5) (4))`; 1 no es mayor que 3, el primero de la primera corrida, y se suma a ella.
Si fuera mayor, empezaría una corrida nueva.

::: solucion 3-6-31
:::

**Lo único que cambia.** La pregunta: `empaquetada` pregunta `(equal? (car l) (car (car del-resto)))`
y esta, `(<= (car l) (car (car del-resto)))`. El capítulo 5 escribe una sola función que recibe la
pregunta.

## Ejercicio 3-6-32 — Las puntas {#ejercicio-3-6-32}

**Ejemplos primero.** `(4 9 1 7)` sin su máximo, 9, y su mínimo, 1: `(4 7)`. `(a b c d e f)`
recortada en 2 por cada punta: `(c d)`.

**`sin-extremos` con piezas escritas.** `sin-primero` quita una aparición; se quita primero el
mínimo y después el máximo. El máximo se calcula sobre la lista entera, antes de quitar el mínimo:
si todos son iguales, `(6 6 6)`, el mínimo y el máximo son el mismo número, y se quitan dos 6.

**`recortada`.** Quitar los primeros `k` es `sin-los-primeros`. Para quitar los últimos `k`, se da
vuelta la lista, se quitan los primeros `k` y se la vuelve a dar vuelta: la misma idea que
`sufijo?` del ejercicio 3-6-06.

**`todos-iguales?` sin recorrer de a pares.** Si el máximo es igual al mínimo, no hay ningún número
distinto de otro.

::: solucion 3-6-32
:::

**Otras soluciones.** `todos-iguales?` de dos maneras más, con las mismas pruebas. Comparando
vecinos, como en el ejercicio 3-6-13:

::: solucion 3-6-32 vecinos
:::

Y quitando todas las apariciones del primero con `sin-todos` de la sección 3.5: si no queda nada,
todos eran iguales al primero.

::: solucion 3-6-32 con-sin-todos
:::

La de máximo y mínimo recorre la lista dos veces y solo sirve para números; la de los vecinos, una
vez, y sirve con cualquier dato si se compara con `equal?`; la de `sin-todos` arma una lista nueva
para preguntar si es vacía.

## Ejercicio 3-6-33 — Pascal por filas {#ejercicio-3-6-33}

**Ejemplos primero.** Debajo de `(1 3 3 1)` va `(1 4 6 4 1)`: un 1, las sumas de cada par de
vecinos, 1 + 3, 3 + 3 y 3 + 1, y otro 1.

**`fila-siguiente`.** Las sumas de vecinos tienen la forma de `diferencias-absolutas` del ejercicio
3-5-31, con `+`. La dificultad está en el final: si la auxiliar devuelve el último elemento solo, en
lugar de la vacía, pone el 1 del final sin pedirlo, porque el último de cada fila es 1. El 1 del
principio se agrega con `cons`.

**`fila-de-pascal` y `triangulo-de-pascal`.** La fila `n` es la siguiente de la fila `n - 1`, con
la fila 0, `(1)`, como caso base. El triángulo lleva la fila actual en un argumento, y la llamada
siguiente recibe la fila siguiente: cada fila se calcula una sola vez.

::: solucion 3-6-33
:::

**Otras soluciones.** La fila siguiente como la suma de dos copias de la fila corridas un lugar:
`(0 1 3 3 1)` más `(1 3 3 1 0)`, posición a posición, con `suma-de-tuplas` de la sección 3.5:

::: solucion 3-6-33 dos-corridas
:::

**Referencias.** Los números de la fila `n` suman $2^n$: la fila 10 suma 1024. El elemento suelto
de una fila, por recursión doble, y cuánto cuesta calcularlo así, están en la sección 3.10.

## Ejercicio 3-6-34 — Todos los prefijos y sufijos {#ejercicio-3-6-34}

**Ejemplos primero.** Los sufijos de `(a b c)` son `(a b c)`, `(b c)`, `(c)` y `()`: cuatro, uno
más que los elementos. Los prefijos, `()`, `(a)`, `(a b)` y `(a b c)`.

**`sufijos`.** Cada sufijo es una cola: la lista misma, y después los sufijos del `cdr`. El caso
base es la lista de la vacía, porque la vacía tiene un sufijo, ella misma.

**`prefijos`, en cuatro pasos.** Los prefijos del resto, `(b c)`, son `(() (b) (b c))`. Los de
`(a b c)` son la vacía y esos mismos con `a` adelante: `(a)`, `(a b)` y `(a b c)`. Poner `a`
delante de cada lista es `antepuesto-a-cada-una` del ejercicio 3-3-08.

::: solucion 3-6-34
:::

**La diferencia.** `sufijos` no arma ninguna lista nueva: cada sufijo **es** una cola de `l`, la
misma caja. `prefijos` sí: cada prefijo se construye con `cons`. En Haskell, `tails` e `inits` son
estas dos funciones.

## Ejercicio 3-6-35 — Dos especificaciones del intervalo {#ejercicio-3-6-35}

**Ejemplos primero.** `(intervalo-al-final 1 4)` es `(1 2 3 4)`, como `(intervalo 1 4)`.

**Otra lectura del intervalo.** El intervalo de `m` a `n` es el de `m` a `n - 1` con `n` al final.
La recursión baja `n` en lugar de subir `m`, y agrega con `concatenada` y una lista de un elemento
en lugar de `cons`. Las mismas pruebas que `intervalo` pasan.

::: solucion 3-6-35
:::

**La propiedad.** Las predicciones prueban que concatenar dos intervalos contiguos, de `m` a `k` y
de `k + 1` a `n`, da el de `m` a `n`. La segunda definición es esa propiedad con `k = n - 1`; la
primera, con `k = m`. Si los intervalos no son contiguos, como `(1 2 3)` y `(5 6)`, falta un número.
La sección 6.8 demuestra propiedades como esta por inducción.

**Cuál conviene.** Las dos dan lo mismo, pero `intervalo-al-final` concatena en cada paso, y
`concatenada` recorre su primera lista: el intervalo entero se recorre muchas veces. La sección
3.10 cuenta cuántas.

## Ejercicio 3-6-36 — Mezclar muchas {#ejercicio-3-6-36}

**Ejemplos primero.** `((3 8) (1 9) (2 4 6))` da `(1 2 3 4 6 8 9)`. Ninguna lista, la vacía.

**El molde «acumular».** Como la suma de una lista: la operación es `mezcla`, y el caso base, la
vacía, su neutro, porque mezclar con la vacía deja la otra lista igual. La primera lista se mezcla
con la mezcla de las demás.

::: solucion 3-6-36
:::

**La firma.** `(lista-de (lista-de numero)) -> (lista-de numero)`: recibe una lista de listas y
devuelve una sola. Es la forma de `aplanada-un-nivel` del ejercicio 3-3-01, con `mezcla` en lugar
de `concatenada`; el resultado tiene los mismos elementos, ordenados.

## Ejercicio 3-6-37 — Goldbach en un rango {#ejercicio-3-6-37}

**Ejemplos primero.** De 9 a 14, los pares son 10, 12 y 14: `(10 3 7)`, `(12 5 7)` y `(14 3 11)`.

**Generar y transformar.** `composiciones-de-goldbach` recorre el rango como `pares-entre` del
ejercicio 3-6-07, saltea los impares y el 2, y para cada par agrega la terna: el número delante de
su composición, `(cons a (goldbach a))`.

**Los primos grandes.** `con-primos-mayores` filtra las ternas. Basta mirar el primer primo de cada
una, que es el menor.

::: solucion 3-6-37
:::

**Lo que se ve.** Casi siempre uno de los dos primos es chico: entre 90 y 130 hay veintiún pares, y
solo cinco tienen los dos primos mayores que 10. Entre 900 y 1000, el único con los dos mayores
que 50 es 992 = 73 + 919. L-99 pide contar esos casos hasta 3000, imprimiéndolos; aquí se devuelven
como lista, y con un rango chico, para que la búsqueda termine enseguida en el navegador.

## Ejercicio 3-6-38 — Código Gray {#ejercicio-3-6-38}

**Ejemplos primero.** El de un bit es `("0" "1")`. El de dos: `"00"`, `"01"` (los de un bit con
`"0"` delante), y después `"11"`, `"10"` (los de un bit al revés, con `"1"` delante). Las vecinas
difieren en un bit, también en la costura del medio: `"01"` y `"11"`.

**La recursión.** El código de `n - 1` bits se usa dos veces, así que se nombra con `let`. Con
`antepuesto-a-cada-cadena`, que es `antepuesto-a-cada-una` del ejercicio 3-3-08 con
`string-append`, se arman las dos mitades, y `append` las junta. La segunda mitad usa la reversa,
`reverse` de la sección 1.8.

::: solucion 3-6-38
:::

**El caso base.** El código de 0 bits tiene una sola cadena, la vacía: `("")`, no `()`. Con `()`,
el de un bit también sería vacío, y todos los demás.

**Por qué funciona.** Dentro de cada mitad, las vecinas difieren en un bit, porque las del código
anterior difieren en uno y el primer bit es el mismo. En la costura, la última de la primera mitad
y la primera de la segunda vienen de la misma cadena del código anterior, y solo difiere el primer
bit.

## Ejercicio 3-6-39 — Parejas válidas {#ejercicio-3-6-39}

**Las predicciones.** `parejas-con` con un solo otro funciona bien: el error está en la llamada
recursiva, que con un elemento recibe la vacía. Con dos, la segunda pareja ya es `(beto . caro)`:
la llamada recursiva cambió la persona por el primero de los otros. `todas-con-error` empareja
cada persona con el grupo entero, ella incluida.

**Los errores.**

- En `parejas-con`, la llamada recursiva tiene que seguir con la **misma** persona:
  `(parejas-con persona (cdr otros))`.
- En `todas-las-parejas`, el primero se empareja con `(cdr grupo)`: no con él mismo, y no con los
  anteriores, que ya lo emparejaron cuando fueron primeros.

::: solucion 3-6-39
:::

**Cuántas.** Un grupo de cinco tiene 4 + 3 + 2 + 1 = 10 parejas: el primero con cuatro, el segundo
con tres, y así. Con `n` personas, $n(n-1)/2$.

## Ejercicio 3-6-40 — Combinaciones que no terminan {#ejercicio-3-6-40}

**Las predicciones.** En `intento`, la llamada recursiva recibe el mismo `i`: con `(intento 3 1)`,
`i` vale 1 para siempre, nunca llega a 3, y la recursión no termina. Con `(intento 1 1)`, la
pregunta se cumple en la primera llamada y el error no se llega a ver. `a-medias` avanza `i`, y
termina, pero pregunta `(= i n)`: cuando `i` llega a `n`, devuelve la vacía sin agregar `(n n)`.
Con `n` igual a 0, `i` empieza en 1, ya pasado, y `(= i n)` no se cumple nunca.

**Los dos errores.**

1. El primero, el que impide terminar: la llamada recursiva tiene que recibir `(+ i 1)`.
2. El segundo, el que pierde una lista: el intervalo de 1 a `n` incluye a `n`, así que se termina
   cuando `i` **pasa** a `n`, con `(> i n)`, como en `intervalo`.

::: solucion 3-6-40
:::

**Un caso que muestra el segundo error.** El más chico es `n = 1`: la versión a medias da `()`, y
la correcta, `((1 1))`. La prueba `"uno"` lo comprueba. Preguntar `(> i n)` también corrige el caso
`n = 0`, en el que la versión a medias no terminaba.

## Ejercicio 3-6-41 — Tiradas de dos dados {#ejercicio-3-6-41}

**Ejemplos primero.** Con tres caras, `(1 . 1)`, `(1 . 2)`, `(1 . 3)`, después `(2 . 2)`, `(2 . 3)`
y al final `(3 . 3)`. `(2 . 1)` no va: es la misma tirada que `(1 . 2)`.

**Los huecos.** El tercero es el más directo: mientras `b` no pase de `n`, se agrega `(a . b)` y se
sigue con `b + 1`. Cuando `b` pasa de `n`, se termina con este `a` y se sigue con `a + 1`. Los
otros dos huecos son el `a` y el `b` de esa llamada: `a + 1`, y `b` empieza también en `a + 1`,
porque los `b` menores ya salieron con un `a` menor.

::: solucion 3-6-41
:::

**Cuántas.** Con `n` caras hay $n(n+1)/2$ tiradas distintas: con 6 caras, 21. Si `b` volviera a
empezar en 1, saldrían las 36 tiradas ordenadas, con las simétricas repetidas.

## Ejercicio 3-6-42 — Una serie oscilante {#ejercicio-3-6-42}

**Ejemplos primero.** Los tres primeros términos exactos son 1, -99/100 y 9801/10000. Su suma es
9901/10000.

**Generar llevando el anterior.** Cada término es el anterior por -99/100, así que la auxiliar
lleva el término actual, como los factoriales del ejercicio 3-6-09 con el anterior. La serie
inexacta es la misma con 1.0 y -0.99.

::: solucion 3-6-42
:::

**Las predicciones.** Los exactos son racionales: cada término tiene su numerador y su
denominador, y la suma es exacta. Los inexactos redondean: el cuarto término no es -0.970299, sino
-0.9702989999999999, porque 0.99 no se puede escribir exacto en base 2 y cada producto redondea.
1.0 menos 0.99 da 0.010000000000000009. Con cien términos, la suma inexacta y la exacta convertida
al final difieren en las últimas cifras: 0.3185767129280255 frente a 0.31857671292802536. La
segunda es el inexacto más cercano a la suma verdadera.

**Referencias.** El ejercicio 3-4-28 mostró que el orden de una suma inexacta cambia el
resultado. Con exactos, el resultado es siempre el mismo, pero los números crecen: el término
cien tiene un denominador de casi doscientas cifras. Por eso la serie se corta en cien términos: con mil,
la suma exacta tarda demasiado en el navegador.

## Ejercicio 3-6-43 — Un número como cadena {#ejercicio-3-6-43}

**Ejemplos primero.** Las cifras de 2026 son `(2 0 2 6)`. -45 se escribe `"-45"`. 6/8 se escribe
`"3/4"`, porque Scheme lo guarda simplificado, y 10/2, `"5"`.

**Las cifras.** La última cifra de `n` es `(remainder n 10)`, y las anteriores son las cifras de
`(quotient n 10)`, como los bits del ejercicio 3-6-23 en base 10. Como la última cifra va al final,
se agrega con `append`. El caso base es un número de una cifra, no el 0, para que `(cifras 0)` sea
`(0)` y no `()`.

**De cifras a caracteres.** Los caracteres `#\0` a `#\9` tienen códigos consecutivos: el de la
cifra `d` es el de `#\0` más `d`. `caracteres-de-cifras` transforma cada cifra, y `list->string`
arma la cadena.

**Enteros y racionales.** Un negativo es `"-"` delante de la escritura de su opuesto. Un racional
es su numerador, `"/"` y su denominador, que `numerator` y `denominator` dan ya simplificados.

::: solucion 3-6-43
:::

**Lo que Verificar no ve.** Una solución con `number->string` pasa las pruebas, que comparan
justamente con `number->string` en un caso. La fuente escribe el número en un puerto, con efectos;
la versión pura devuelve la cadena.

## Ejercicio 3-6-44 — La matriz identidad {#ejercicio-3-6-44}

**Ejemplos primero.** La fila unitaria de largo 4 con el 1 en la posición 2 es `(0 1 0 0)`. La
identidad de 3 por 3 es `((1 0 0) (0 1 0) (0 0 1))`: la fila `k` es la unitaria con el 1 en `k`.

**Dos generadores anidados.** `fila-unitaria` genera las posiciones de 1 a `n`, como `intervalo`,
y en cada una pone 1 o 0. `matriz-identidad` genera las filas de 1 a `n`, y cada fila es una
`fila-unitaria`. Cada una necesita una auxiliar con el contador.

::: solucion 3-6-44
:::

**Otras soluciones.** Las auxiliares como `define` internos, de la sección 1.7: la de la fila ve
`n` y `k` sin recibirlos, y la de la matriz ve `n`. Cada auxiliar queda escondida dentro de la
función que la usa:

::: solucion 3-6-44 con-define-interno
:::

## Ejercicio 3-6-45 — Permutaciones y anagramas {#ejercicio-3-6-45}

**Ejemplos primero.** Insertar `a` en todas las posiciones de `(b c)` da tres palabras:
`(a b c)`, `(b a c)` y `(b c a)`. Las permutaciones de `(e r)` son `(e r)` y `(r e)`; las de tres
letras, seis.

**`insertado-en-todas-las-posiciones`, en cuatro pasos.** Con `a` y `(b c)`: en el resto, `(c)`,
las inserciones son `((a c) (c a))`. Las de `(b c)` son `a` delante de todo, `(a b c)`, y las del
resto con `b` adelante: `(b a c)` y `(b c a)`. Poner `b` delante de cada una es
`antepuesto-a-cada-una` del ejercicio 3-3-08.

**`permutaciones`, en cuatro pasos.** Con `(a b c)`: las permutaciones del resto son `(b c)` y
`(c b)`. Cada permutación de `(a b c)` sale de poner la `a` en algún lugar de una de ellas: eso es
`insertado-en-cada-palabra`, que concatena las inserciones de cada palabra. La vacía tiene una
permutación, la vacía: `(())`, como el producto de ninguna lista del ejercicio 3-6-20.

**`anagramas-en`.** Las permutaciones, filtradas: las que están en el diccionario.

::: solucion 3-6-45
:::

**Ambigüedad.** Con letras repetidas, como `(o s o)`, dos permutaciones distintas dan la misma
palabra, y `anagramas-en` la devolvería dos veces. Quitar los repetidos es `sin-repetidos` de la
sección 3.8.

**Otras soluciones.** La auxiliar que filtra el diccionario, como `define` interno de
`anagramas-en`: ve `dic` sin recibirlo.

::: solucion 3-6-45 con-define-interno
:::

**Cuántas.** Una lista de `n` elementos tiene $n!$ permutaciones: cinco letras dan 120, y diez, más
de tres millones. Generarlas todas para buscar anagramas solo sirve con palabras cortas. Las
combinaciones de `k` elementos, que se escriben con la misma `antepuesto-a-cada-una`, están en la
sección 5.2, y cuántas son, en la 3.10.

## Ejercicio 3-6-46 — La curva de Koch {#ejercicio-3-6-46}

**Ejemplos primero.** La curva de nivel 0 entre `(0.0 0.0)` y `(3.0 0.0)` es el segmento mismo. La
de nivel 1 tiene cuatro segmentos: de `(0.0 0.0)` a `(1.0 0.0)`, de ahí al vértice
`(1.5 0.866…)`, de ahí a `(2.0 0.0)` y de ahí a `(3.0 0.0)`.

**Los puntos.** Con el desplazamiento de un tercio, `(dx, dy)`, los puntos de los tercios son `a`,
que es `p` más el desplazamiento, y `b`, que es `a` más el desplazamiento. El vértice `c` es `a`
más el desplazamiento girado 60 grados: la fórmula del enunciado, con `h` igual a $\sqrt{3}/2$.
`let*` los nombra en orden, porque cada uno usa los anteriores.

**La recursión.** Cada uno de los cuatro segmentos nuevos es una curva de un nivel menos, y las
cuatro listas se juntan con `append`, que acepta cualquier cantidad de listas. Con nivel 0 se
termina.

::: solucion 3-6-46
:::

**Recursión generativa.** La recursión no va sobre una parte del dato: genera segmentos que no
estaban, y el nivel es lo que baja. Cada nivel multiplica por cuatro la cantidad de segmentos: el
nivel `n` tiene $4^n$. La sección 3.10 cuenta este crecimiento.

**Por qué coordenadas inexactas.** `(sqrt 3)` es inexacto, y todos los vértices lo son. Si los
puntos de partida fueran exactos, algunos puntos serían exactos y otros no, y en Racket una cuenta
como `(* 0 0.866)` da el exacto 0, mientras que en el sitio da 0.0. Con todos los puntos inexactos
desde el principio, los dos intérpretes escriben lo mismo.
