---
search: false
---

# Soluciones de la sección 3.7

Soluciones de los ejercicios de la sección «[3.7 Recursión de cola y acumuladores](./seccion-3-7.md)»
del [capítulo 3](./index.md): los ★ del texto y los de su [práctica](./practica-3-7.md), en el orden
de la práctica.

## Ejercicio 3-7-01 — Largo e invertida con acumulador {#ejercicio-3-7-01}

**Ejemplos primero.** `(largo-de-cola '(a b c))` es 3, y `(largo-desde '(x y) 10)` es 12: 10 más
los dos elementos. `(invertida '(a b c))` es `(c b a)`, y `(invertida-sobre '(1 2 3) '(4 5))` es
`(3 2 1 4 5)`: la lista al revés, delante de la acumulada.

**El invariante de `largo-desde`.** El enunciado lo da: el resultado es `n` más el largo de `l`. Con
la receta del acumulador:

1. **Qué sabe `n`:** cuántos elementos se contaron ya.
2. **Valor inicial:** para que `0 + (largo l)` sea el largo, `largo-de-cola` llama con `n = 0`.
3. **Cómo se actualiza:** al pasar del `l` a su `cdr`, el largo que falta baja en uno, y `n` sube
   en uno para compensar: `n + largo(l)` es igual a `(n + 1) + largo(cdr l)`.
4. **Qué se devuelve:** con `l` vacía, el invariante dice `n + 0`: se devuelve `n`.

La traza de `(largo-desde '(a b c) 0)` pasa por `(largo-desde '(b c) 1)`, `(largo-desde '(c) 2)` y
`(largo-desde '() 3)`, y cada renglón vale 3.

**El invariante de `invertida-sobre`.** El resultado es `l` al revés delante de `acumulada`. Con
`(1 2 3)` y `(4 5)`: el 1 va delante de `(4 5)`, y queda `(1 4 5)`; falta invertir `(2 3)` delante
de eso. En cada paso, el primero de `l` pasa adelante del acumulador, como una carta que pasa de un
mazo a la pila nueva. Con `l` vacía, la acumulada ya es la respuesta, y `invertida` empieza con la
pila vacía.

**Una versión intermedia que falla.** Si se olvida el caso base, la primera prueba pide `(car '())`
y da un error. Si el caso base devuelve `'()` en lugar de `acumulada`, el resultado es siempre la
vacía: el invariante dice que, con `l` vacía, la respuesta es la acumulada.

::: solucion 3-7-01
:::

**Las dos llamadas están en cola.** En las dos, la llamada recursiva es la alternativa del `if`, sin
nada alrededor: el `(+ n 1)` y el `(cons (car l) acumulada)` se calculan **antes** de llamar, como
argumentos. El proceso es iterativo.

**Lo que Verificar no ve.** Las pruebas comprueban los valores, también con una lista de cien mil
elementos, pero no si la llamada está en cola: `largo` de la sección 3.1, recursivo, pasa las mismas
pruebas, porque el intérprete del sitio admite recursiones mucho más profundas. Que la llamada esté
en cola lo revisa quien lee el código.

**Otras soluciones.** Con `let` con nombre, como `reversa` en la sección 1.8: la variable del
acumulador y su valor inicial se escriben juntas, y el auxiliar no queda visible afuera. `pasar` y
`contar` hacen lo mismo que `invertida-sobre` y `largo-desde`:

::: solucion 3-7-01 con-let-con-nombre
:::

**Referencias.** `invertida` es la reversa que prometió la sección 3.3: hace un `cons` por elemento,
y `reversa`, con `con-ultimo`, recorre la lista otra vez por cada uno. La sección 3.10 cuenta los
`cons` de las dos. `reverse`, de R5RS, hace lo mismo que `invertida`. El ejercicio 3-7-10 invierte
al final un resultado acumulado, y el 3-7-41 da vuelta una lista anidada con la misma idea.

## Ejercicio 3-7-02 — Factores primos {#ejercicio-3-7-02}

**Ejemplos primero.** 315 es 3 · 105, 105 es 3 · 35, 35 es 5 · 7, y 7 es primo: `(3 3 5 7)`. 360 da
`(2 2 2 3 3 5)`. 97, que es primo, da `(97)`. 1 no tiene factores primos: `()`.

**Los casos.** La recursión no va sobre una lista sino sobre dos números: `n`, lo que falta
factorizar, y `d`, el candidato. Hay tres situaciones:

- `n` es 1: no queda nada que factorizar, y la lista es vacía.
- `d` divide a `n`: `d` es un factor, y los demás son los de `n / d`, **desde el mismo `d`**, porque
  `d` puede volver a dividir (315 tiene dos 3).
- `d` no divide a `n`: se prueba con `d + 1`.

**¿Por qué `d` es primo cuando divide?** El contrato de `factores-desde` dice que `n` no tiene
factores menores que `d`: los anteriores ya se probaron y se sacaron todos. Si `d` no fuera primo,
tendría un divisor menor que él que también dividiría a `n`, y eso no puede pasar. Por eso no hace
falta preguntar `primo?`: 4 nunca divide a lo que queda, porque los 2 ya salieron. Con `d = 2`, en la
primera llamada, la condición vale para cualquier `n`.

**¿Termina?** En cada llamada, o `n` se achica (se divide por `d`, que es al menos 2), o `d` crece
sin pasar de `n`: cuando `d` llega a `n`, lo divide. Siempre llega a `n = 1`.

::: solucion 3-7-02
:::

**Una llamada en cola y otra no.** En la cláusula del `else`, la llamada con `d + 1` es la respuesta:
está en cola. En la de los divisores, la llamada es el segundo argumento de `cons`, y el `cons` queda
pendiente: no está en cola. El proceso deja un `cons` pendiente por cada factor encontrado, y ninguno
por cada candidato descartado.

**Otras soluciones.** Con un acumulador, `hallados`, los factores se ponen adelante a medida que
aparecen, y salen de mayor a menor, como los cuadrados de la sección: `(7 5 3 3)`. Se invierten al
final con `invertida-sobre`. Las dos llamadas quedan en cola:

::: solucion 3-7-02 con-acumulador
:::

**Lo que se puede mejorar.** Con un primo grande, `d` sube de a uno hasta llegar a él. El ejercicio
3-7-33 prueba solo hasta la raíz cuadrada y saltea los pares, y agrupa los factores repetidos en
pares `(p m)`. Goldbach, en la sección 3.6, buscaba entre los naturales de la misma manera, con un
candidato que sube.

## Ejercicio 3-7-03 — ¿De cola o no? {#ejercicio-3-7-03}

**Cómo se responde.** No hace falta ejecutar nada: alcanza con ubicar cada llamada recursiva y
preguntar qué se hace con su valor. Si el valor de la llamada es, tal cual, el valor del
procedimiento, la llamada está en posición de cola. Si todavía hay que sumarle algo, ponerlo en un
`cons`, compararlo o guardarlo en una variable de un `let`, no lo está. Un procedimiento genera un
proceso iterativo cuando **todas** sus llamadas recursivas están en cola; basta una que no lo
esté para que, con algunos datos, las operaciones pendientes se acumulen.

Los lugares en cola son los de la sección: el consecuente y la alternativa de un `if`, la última
expresión de cada cláusula de un `cond`, el cuerpo de un `let` y la última expresión de un `and` o
de un `or`.

::: solucion 3-7-03
:::

**Los casos que engañan.**

- `cantidad-de-ceros` tiene una llamada en cola, la del `else`, y otra que no, la de la cláusula de
  los ceros. Con una lista sin ceros el proceso no crece, pero con `(0 0 0)` deja tres sumas
  pendientes. Se clasifica por el peor caso: recursivo.
- `maximo` llama en el `let`, no en su cuerpo: la llamada da el valor de `del-resto`, y después
  todavía falta comparar.
- `todos-pares?` y `creciente?` tienen la llamada dentro de otra forma (un `if` interior, un `and`
  dentro de un `or`), pero en el último lugar de cada una: siguen en cola.
- `suma-de-cuadrados` no se llama a sí misma. El proceso que genera es el de las funciones que
  hacen el trabajo, `suma` y `cuadrados`, que dejan operaciones pendientes.

**Referencias.** El ejercicio 3-7-04 vuelve sobre el `and`, y el 3-7-06 escribe la versión
iterativa de un procedimiento como `cuenta-regresiva-sobre`.

## Ejercicio 3-7-04 — and frente a if {#ejercicio-3-7-04}

**Cómo se responde.** Las tres versiones responden lo mismo con cualquier lista de números: un
`if` cuya alternativa es `#f` hace lo mismo que un `and`. Lo que cambia es el orden en que miran
los elementos, y eso se nota cuando la lista trae algo que no es un número.

::: solucion 3-7-04
:::

**Los valores.**

- Con `(4 -9 2)`, las tres dan `#f`. `positivos-con-if?` y `positivos-con-and?` se detienen en el
  -9. `positivos-al-reves?` primero recorre todo el resto, y solo a la vuelta compara: el -9 da
  `#f` cuando vuelve la llamada con `(-9 2)`.
- Con `(-4 cero 2)`, `positivos-con-and?` se detiene en el -4 y nunca compara `cero`: da `#f`.
  `positivos-al-reves?` llega primero al final, y a la vuelta compara `(> 'cero 0)`: error.

**Los procesos.** Las dos primeras son iterativas. En `positivos-con-and?` la llamada es la última
expresión del `and`: si se llega a ella, su valor es el valor del `and`, y no queda nada por hacer.
Es un error común pensar que un `and` deja pendiente «la conjunción»: el `and` de Scheme no hace
ninguna operación después de su última expresión. En `positivos-al-reves?`, en cambio, la llamada
es la **primera** expresión del `and`: cuando vuelve, todavía hay que comparar el primero. Es
recursiva.

**Referencias.** El ejercicio 3-6-04 escribe `ordenada?` y `decreciente?` con
`and`: también son iterativas.

## Ejercicio 3-7-05 — Contar pares, iterativo {#ejercicio-3-7-05}

**Ejemplos primero.** En `(3 8 5 2 10)` hay tres pares. Con el acumulador, el recorrido es así:

| `l` | `n` |
|---|---|
| `(3 8 5 2 10)` | 0 |
| `(8 5 2 10)` | 0 |
| `(5 2 10)` | 1 |
| `(2 10)` | 1 |
| `(10)` | 2 |
| `()` | 3 |

**Invariante.** `(cantidad-de-pares-desde l n)` es `n` más la cantidad de pares de `l`. Cada hueco
sale de él:

- con la vacía, la lista no tiene pares, y el resultado es `n`;
- si el primero es par, `n` más los pares de `l` es `n + 1` más los pares del resto;
- si no, es `n` más los pares del resto: el acumulador no cambia;
- al empezar no se contó nada, así que `n` vale 0.

::: solucion 3-7-05
:::

**Lo que Verificar no ve.** Una solución que no use el acumulador, como la de la sección 3.4, pasa
las pruebas: da los mismos valores, también con cien mil números. Que las llamadas estén en
posición de cola lo revisa quien lee el código.

**Otras soluciones.** Con un `let` con nombre, sin auxiliar aparte:

::: solucion 3-7-05 con-let-con-nombre
:::

## Ejercicio 3-7-06 — n copias, de cola {#ejercicio-3-7-06}

**Por qué `copias` es recursiva.** La llamada es el segundo argumento de `cons`: `(copias 'eco 3)`
es `(cons 'eco (copias 'eco 2))`, y ese `cons` espera. Con `n` copias quedan `n` `cons`
pendientes.

**Invariante.** `(copias-sobre x n hechos)` es la lista de `n` copias de `x` seguida de `hechos`.
Con `n = 0` es `hechos`; si no, se pone una copia en el acumulador y falta una menos:

```text
(copias-sobre 'eco 3 '())
= (copias-sobre 'eco 2 '(eco))
= (copias-sobre 'eco 1 '(eco eco))
= (copias-sobre 'eco 0 '(eco eco eco))
= (eco eco eco)
```

::: solucion 3-7-06
:::

**Por qué no sale al revés.** El acumulador invierte el orden en que llegan los elementos, como en
el ejemplo de los cuadrados. Aquí todos los elementos son el mismo `x`: la lista al revés es igual
a la lista. Si las copias fueran distintas, por ejemplo numeradas, sí habría que pensar el orden.

**Las clasificaciones.** `copias` es recursiva, por el `cons` que espera. `copias-sobre` es
iterativa: el `cons` se hace en el argumento, antes de llamar.

**Lo que Verificar no ve.** Si `copias-de-cola` llama a `copias`, da los mismos valores y pasa las
pruebas. La posición de cola la revisa quien lee el código.

## Ejercicio 3-7-07 — Sumas y productos con acumulador {#ejercicio-3-7-07}

**Ejemplos primero.** La suma de los cuadrados de `(1 2 3)` es 1 + 4 + 9, 14. El producto de
`(2 3 4)` es 24; el de la vacía, 1, el neutro de la multiplicación.

**Invariantes.**

- `(suma-de-cuadrados-desde l s)` es `s` más la suma de los cuadrados de `l`. Con la vacía, `s`.
  Si no, el cuadrado del primero pasa al acumulador. Empieza en 0.
- `(producto-desde l p)` es `p` por el producto de `l`. Con la vacía, `p`. Si no, el primero
  multiplica al acumulador. Empieza en 1.

El valor inicial de cada acumulador es el neutro de su operación: el mismo valor que la versión de
la sección 3.4 devolvía para la vacía.

::: solucion 3-7-07
:::

**La evaluación a mano.** Las filas de la tabla son los pasos de `(suma-desde '(10 20 30) 0)`: el
resto se achica y el acumulador crece, 0, 10, 30, 60, sin que la expresión se alargue. Las dos
últimas filas escriben las sumas en el orden en que se hacen. Con acumulador, de izquierda a
derecha: primero 0 + 10, al final la del 30. Sin acumulador, de derecha a izquierda: la primera
suma que se puede hacer es la del 30 con el 0, cuando la recursión llegó al fondo. Con números
exactos, el resultado es el mismo; con inexactos puede cambiar en las últimas cifras, como mostró
el ejercicio 3-4-28.

**Lo que Verificar no ve.** Que las llamadas estén en cola.

## Ejercicio 3-7-08 — Logaritmos y potencias de 2 {#ejercicio-3-7-08}

**Ejemplos primero.** 20 se divide por 2 cuatro veces antes de llegar a 1: 20, 10, 5, 2, 1. Su
logaritmo entero es 4, y 2⁴ = 16 es la mayor potencia de 2 que no lo pasa. 40 es 2 · 2 · 2 · 5: el
exponente del 2 es 3. La mayor potencia de 3 que no pasa a 100 es 81.

**El logaritmo, recursivo.** Pensando una capa: el logaritmo de `n` es uno más el de la mitad
(entera) de `n`, y el de 1 es 0. Queda una suma pendiente por división.

**El logaritmo, iterativo.** Invariante: `(logaritmo-entero-desde n c)` es `c` más el logaritmo de
`n`. Cada división pasa al acumulador; con `n = 1`, la respuesta es `c`.

**El exponente de 2.** Mientras `n` es par, se divide y se cuenta. Invariante:
`(exponente-de-dos-desde n e)` es `e` más el exponente del 2 en `n`. Un impar no tiene ningún 2: la
respuesta es `e`.

**La mayor potencia.** La versión dada es recursiva: la llamada es un argumento de `*`. La
iterativa sube desde 1 en lugar de bajar desde `n`: lleva una potencia `p` que no pasa a `n`, y la
multiplica por `b` mientras la siguiente tampoco lo pase.

::: solucion 3-7-08
:::

**Ambigüedad.** El logaritmo de 0 no existe, y el contrato pide `n` mayor que 0. Con 0, las
versiones con `(= n 1)` no terminan, porque `(quotient 0 2)` es 0. `exponente-de-dos` tampoco
termina con 0: 0 es par, y su mitad es 0.

**Lo que Verificar no ve.** Si las versiones de cola lo son.

## Ejercicio 3-7-09 — Potencia iterativa {#ejercicio-3-7-09}

**Ejemplos primero.** 2¹⁰ = 1024; 2⁻³ = 1/2³ = 1/8; (2/3)⁻² = 9/4.

**La sustitución recursiva.** Las filas de la tabla siguen a `potencia-recursiva` con exponente
negativo. Cada paso divide el resultado de la llamada por la base, y como la división espera, la
expresión crece: tres divisiones pendientes para `-3`. Es un proceso recursivo, como el de la
potencia con exponente positivo.

**Invariante.** `(producto-por-potencia-entera a b e)` es `a · bᵉ`. De él salen los tres casos:

- con `e = 0`, `b⁰ = 1`, y queda `a`;
- con `e` positivo, `a · bᵉ = (a · b) · bᵉ⁻¹`: se multiplica `a` y el exponente baja;
- con `e` negativo, `a · bᵉ = (a / b) · bᵉ⁺¹`: se divide `a` y el exponente sube.

En los dos casos el exponente se acerca a 0. La tabla de estados de `(potencia-entera 2 -3)`:

| `a` | `b` | `e` |
|---|---|---|
| 1 | 2 | -3 |
| 1/2 | 2 | -2 |
| 1/4 | 2 | -1 |
| 1/8 | 2 | 0 |

::: solucion 3-7-09
:::

**Otras soluciones.** Calcular la potencia del opuesto y tomar el recíproco, con la
`producto-por-potencia` de la sección:

::: solucion 3-7-09 por-el-opuesto
:::

**Referencias.** La potencia rápida, que eleva al cuadrado en lugar de multiplicar de a uno, es de
la sección 3.10.

## Ejercicio 3-7-10 — Recorrer y dar vuelta al final {#ejercicio-3-7-10}

**Ejemplos primero.** Las iniciales de `("rio" "de" "la" "plata")` son `(#\r #\d #\l #\p)`.
`(string-ref "rio" 0)` es `#\r`.

**Recursiva.** El molde «transformar» de la sección 3.5: la inicial del primero, delante de las
iniciales del resto.

**Iterativa.** Con un acumulador, las iniciales salen al revés, como los cuadrados del ejemplo de
la sección. Invariante: `(iniciales-invertidas-sobre l hechas)` son las iniciales de `l`, al revés,
delante de `hechas`. Para tenerlas en orden se invierte al final, con `invertida`.

::: solucion 3-7-10
:::

**La evaluación de `decrementados`.** Las filas de la tabla siguen el mismo esquema con otra
transformación: el acumulador recibe 4, después 2, después 7, y queda `(7 2 4)`; `invertida` lo
devuelve en orden. Las dos funciones tienen la llamada en cola, así que el proceso es iterativo,
aunque la lista se recorra dos veces: una para transformar y otra para invertir.

**Lo que Verificar no ve.** Si `iniciales-de-cola` llama a `iniciales`, o usa `reverse` en lugar
de `invertida`, pasa igual.

## Ejercicio 3-7-11 — Cadenas, mínimo y máximo {#ejercicio-3-7-11}

**Ejemplos primero.** `("cha" "ca" "ri" "ta")` da `"chacarita"`. Los extremos de `(4 9 1 7)` son
el par `(1 . 9)`.

**Las cadenas.** Invariante: `(pegadas-desde l s)` es `s` seguida de las cadenas de `l`. Cada
cadena nueva va **detrás** de lo ya pegado: `(string-append s (car l))`. Aquí no hay inversión,
porque `string-append` puede agregar al final; con listas, `cons` solo agrega adelante. La fila de
la tabla muestra lo contrario: si la cadena nueva va delante, `(string-append (car l) s)`, el
resultado sale al revés, `"taricacha"`, como con `cons`. `pegadas`, del ejercicio 3-4-09, hace las
mismas uniones en el orden opuesto, desde la última cadena, y da el mismo resultado.

**El menor y el mayor.** Dos acumuladores, uno para cada extremo. Invariante: el resultado es el
par del menor y el mayor entre `menor`, `mayor` y los números de `l`. Los dos empiezan en el
primer número, y por eso la lista no puede ser vacía.

::: solucion 3-7-11
:::

**Otras soluciones.** Con `min` y `max` de dos argumentos, cada paso actualiza los dos
acumuladores a la vez:

::: solucion 3-7-11 con-min-y-max
:::

**Referencias.** El ejercicio 3-4-19 y las reducciones de la sección 3.4 devolvían también un par;
aquí se recorre la lista una sola vez.

## Ejercicio 3-7-12 — ¿Número triangular? {#ejercicio-3-7-12}

**Ejemplos primero.** El cuarto triangular es 1 + 2 + 3 + 4 = 10. 10 es triangular: 10 − 1 = 9,
9 − 2 = 7, 7 − 3 = 4, 4 − 4 = 0. 11 no lo es: 11, 10, 8, 5, 1, y a 1 no se le puede restar 5.

**`triangular`.** La plantilla de los naturales: el de 0 es 0, y el de `k` es `k` más el de
`k − 1`. Deja una suma pendiente por número.

**`triangular-de-cola`.** Invariante: `(triangular-desde k s)` es `s` más el `k`-ésimo triangular.

**`triangular?`.** El auxiliar lleva lo que queda, `n`, y el número que toca restar, `k`. Si `n`
llega a 0, era triangular; si lo que queda es menor que lo que toca restar, no lo era. Las dos
llamadas están en cola.

::: solucion 3-7-12
:::

**Ambigüedad.** ¿0 es triangular? Es el triangular de 0, y `triangular?` responde `#t`. La lista
del enunciado empieza en 1, y el contrato pide `n` mayor que 0: las pruebas no lo preguntan.

**Otras soluciones.** Buscar un `k` cuyo triangular sea `n`, probando 1, 2, 3… Hace más cuentas,
porque calcula cada triangular desde el principio:

::: solucion 3-7-12 buscando
:::

## Ejercicio 3-7-13 — Horner {#ejercicio-3-7-13}

**Ejemplos primero.** `(1 1 0 1)`: se lee 1; con el siguiente 1, 1 · 2 + 1 = 3; con el 0,
3 · 2 + 0 = 6; con el último 1, 6 · 2 + 1 = 13. Es el método de Horner: cada cifra nueva corre las
anteriores un lugar hacia la izquierda.

**Invariante.** `(valor-en-base-desde cifras base v)` es `v` corrido tantos lugares como cifras
quedan, más el valor de las cifras: `v · baseᴸ + valor`, con `L` el largo de `cifras`. Con la
vacía, `L = 0`, y queda `v`. Al empezar, no se leyó nada: `v = 0`.

::: solucion 3-7-13
:::

**La comparación con 3-4-27.** `valor-binario` leía los bits desde el menos significativo, sin
acumulador: el primero de la lista era el de las unidades, y el resto valía el doble. Aquí la lista
viene en el orden en que se escribe un número, y el acumulador permite leerla de izquierda a
derecha.

**Otras soluciones.** Invertir la lista y usar la lectura de 3-4-27. Recorre la lista dos veces:

::: solucion 3-7-13 invirtiendo
:::

**Referencias.** Leer un número escrito como texto es lo mismo, cifra por cifra: el ejercicio
3-7-44 lo hace con una lista de caracteres.

## Ejercicio 3-7-14 — ¿Es primo?, iterativo {#ejercicio-3-7-14}

**Ejemplos primero.** 97 no es divisible por 2, 3, …, 9, y 10 · 10 ya pasa a 97: es primo. 91 es
divisible por 7. 1 no es primo, por definición.

**El acumulador es el candidato.** `sin-divisores-desde?` lleva `d`, el próximo divisor que se
prueba. Invariante: `n` no tiene divisores entre 2 y `d − 1`. Si `d · d` pasa a `n`, no hace falta
seguir; si `d` divide a `n`, no es primo; si no, se prueba `d + 1`. El curso de origen lo escribe
con un `do`, que la Parte I no usa: el auxiliar hace lo mismo sin modificar ninguna variable.

::: solucion 3-7-14
:::

**Por qué alcanza con la raíz.** Si `n = a · b` con `a ≤ b`, entonces `a · a ≤ a · b = n`: el menor
de los dos factores no pasa de la raíz de `n`. Si no hay ningún divisor hasta la raíz, no hay
ninguno, salvo 1 y `n`. Para 1000003 se prueban unos mil candidatos en lugar de un millón.

**Otras soluciones.** Con un `let` con nombre dentro de `primo?`, como `menor-divisor` del ejercicio
2-5-02:

::: solucion 3-7-14 con-let-con-nombre
:::

## Ejercicio 3-7-15 — Dos funciones que se llaman entre sí {#ejercicio-3-7-15}

**La sustitución de `ida`.** Cada paso reemplaza una llamada por otra: `(ida 12)` es `(vuelta 9)`,
que es `(ida 7)`, que es `(vuelta 4)`, que es `(ida 2)`, y como 2 es menor que 3, la respuesta es 0.
La expresión no crece: es un proceso iterativo, aunque las llamadas pasen de una función a la otra.

**Los valores que siguen.** Un viaje de ida y vuelta resta 3 y después 2: 5 en total. Por eso
`(ida n)` vale lo mismo que `(ida (- n 5))`, y alcanza con saber qué pasa de 0 a 4. 0, 1 y 2 dan 0
enseguida; 3 y 4 pasan a `vuelta` con 0 y con 1, que dan 1. `(ida n)` es 1 cuando el resto de
dividir `n` por 5 es 3 o 4.

**La sustitución de `cuenta-a`.** Cada llamada deja un `1 +` pendiente, y las dos funciones restan
alternadamente 1 y 2. Es un proceso recursivo: la expresión crece hasta que el argumento llega a 0
o pasa por debajo. `cuenta-a` cuenta las llamadas hasta llegar a 0: cada tres unidades hace dos.

::: solucion 3-7-15
:::

**Referencias.** `par?` e `impar?`, de la sección 1.8, son iterativas por la misma razón que `ida`
y `vuelta`.

## Ejercicio 3-7-16 — El producto de un intervalo {#ejercicio-3-7-16}

**El producto de un intervalo.** La tabla sigue la sustitución de `(factorial 4)`: cada paso deja
una multiplicación pendiente, y el intervalo vacío da 1, el neutro. Es un proceso recursivo. Con
otros extremos, el producto multiplica los enteros de `desde` a `hasta`, los dos incluidos: si
`desde` es mayor que `hasta` el intervalo es vacío y el producto es 1, y si el intervalo pasa por el
0, el producto es 0. Con `1 ≤ desde ≤ hasta`, es `hasta! / (desde − 1)!`: los factores del
factorial de `hasta` que no están en el de `desde − 1`.

**Ejemplos primero.** 6 · 5 · 4 = 120 son tres factores desde 6. Con 0 factores, el producto es 1.
Con `k = n`, es el factorial de `n`.

**Invariante.** `(producto-por-descendente a n k)` es `a` por los `k` factores desde `n` hacia
abajo. Con `k = 0`, `a`. Si no, el primer factor, `n`, pasa al acumulador, y faltan `k − 1`
factores desde `n − 1`.

::: solucion 3-7-16
:::

**Ambigüedad.** Si `k` es mayor que `n`, los factores llegan al 0 y el producto es 0: tres factores
desde 3 son 3 · 2 · 1, y el cuarto es 0. Tiene sentido: no hay maneras de llenar cinco puestos con
tres candidatos.

## Ejercicio 3-7-17 — Números de Fermat {#ejercicio-3-7-17}

**Ejemplos primero.** 2 al cuadrado una vez es 4; dos veces, 16; tres, 256. Los números de Fermat
son 3, 5, 17, 257, 65537 para `n` de 0 a 4, y los cinco son primos. El de `n = 5` es 4294967297.

**Pensar una capa.** Elevar `x` al cuadrado `n` veces es elevar `x · x` al cuadrado `n − 1` veces.
La llamada está en cola, y `x` hace de acumulador: lleva el número ya elevado. Con `n = 0`, no se
eleva nada y la respuesta es `x`.

::: solucion 3-7-17
:::

**El quinto número.** `(menor-divisor 4294967297)` es 641: no es primo, como encontró Euler.
`menor-divisor` prueba 640 candidatos y se detiene; si el número fuera primo, probaría hasta la
raíz, unos 65 mil. Los enteros de Scheme son exactos y no tienen límite de tamaño, y por eso la
cuenta da el número entero, sin redondear.

**Otras soluciones.** La otra capa: elevar al cuadrado el resultado de hacerlo `n − 1` veces. Da lo
mismo, pero el cuadrado queda pendiente y el proceso es recursivo:

::: solucion 3-7-17 capa-de-afuera
:::

**Referencias.** El ejercicio 3-7-14 escribe `primo?` con un acumulador.

## Ejercicio 3-7-18 — Sumar de a uno {#ejercicio-3-7-18}

**Ejemplos primero.** `(sumado-de-a-uno 3 2.5)` suma 1 tres veces: 3.5, 4.5, 5.5. Con `n` igual a 0
no se suma nada, y el resultado es `x`. `(sumadas '(1 2 3) '(10 20 30))` es `(11 22 33)`.

**Contador y acumulador.** `n` dice cuántas veces falta sumar, y baja de a uno hasta 0; `x` lleva lo
ya sumado. Cada paso pasa una unidad de `n` a `x`, y por eso la suma de los dos no cambia:

- **Invariante:** `n + x` vale lo mismo en todas las llamadas.

Con `n` igual a 0, el invariante dice que `x` es la suma pedida: ese es el caso base. La traza de
`(sumado-de-a-uno 3 2.5)` es `(sumado-de-a-uno 2 3.5)`, `(sumado-de-a-uno 1 4.5)`,
`(sumado-de-a-uno 0 5.5)` y 5.5: en cada renglón, `n + x` es 5.5.

**Dos listas a la vez.** `sumadas-sobre` recorre las dos listas juntas, como la cremallera de la
sección 3.5, y pone cada suma delante de las hechas. Como en `cuadrados-invertidos-sobre`, el
acumulador queda al revés, y el caso base lo invierte.

- **Invariante:** el resultado es `hechas`, al revés, seguida de las sumas de lo que queda de `l1`
  y `l2`.

::: solucion 3-7-18
:::

**Lo que Verificar no ve.** Si la llamada está en posición de cola. Una versión que deja sumas
pendientes, `(+ 1 (sumado-de-a-uno (- n 1) x))`, da los mismos valores y pasa las pruebas, aun la de
cien mil pasos: el intérprete del sitio no se queda sin espacio con esa profundidad. La diferencia
está en la forma de la traza, que crece.

**Referencias.** El ejercicio 3-7-23 hace lo mismo con la suma y el producto de naturales.

## Ejercicio 3-7-19 — El acumulador a mitad de camino {#ejercicio-3-7-19}

**Cómo se responde.** No hace falta seguir el recorrido paso a paso: el invariante relaciona el
acumulador con lo que falta, y el resultado final se conoce. Para el factorial, el acumulado por el
factorial de lo que falta es siempre `n!`; para la suma, lo sumado más la suma de lo que falta es la
suma total; para la reversa, lo pasado está, al revés, en la acumulada.

::: solucion 3-7-19
:::

**La pregunta al revés.** El invariante también dice qué **no** puede pasar: con
`(acumulado-al-llegar 5 3)`, un acumulado de 6 querría decir que faltan 20, y 3! es 6. Cuando una
traza a mano da un acumulador que no cumple el invariante, hay un error en la traza o en la
función.

## Ejercicio 3-7-20 — ¿Necesita un acumulador? {#ejercicio-3-7-20}

**Ejemplos primero.** `(ordenada-con-acumulador '(7 2 9 4 2))` es `(2 2 4 7 9)`, lo mismo que
`ordenada-por-insercion`.

**El acumulador.** `ordenados` empieza vacía, y cada elemento de `l` se inserta en ella, en su
lugar. Al terminar `l`, `ordenados` tiene todos los elementos, en orden.

- **Invariante:** `ordenados` está ordenada, y el resultado es la lista ordenada de los elementos de
  `ordenados` y de `l`.

La traza: `(ordenada-sobre '(7 2 9) '())`, `(ordenada-sobre '(2 9) '(7))`,
`(ordenada-sobre '(9) '(2 7))`, `(ordenada-sobre '() '(2 7 9))`.

::: solucion 3-7-20
:::

**Las preguntas.** `ordenada-por-insercion` no **necesita** un acumulador: para ordenar una lista
alcanza con su resto ordenado y una inserción, y nada de lo que quedó atrás hace falta para tratar
el primero. Un acumulador hace falta cuando la plantilla pierde un dato que está en lo ya recorrido,
como el índice del ejercicio 3-5-13 o la posición de la tortuga del 3-4-29. Aquí es una elección:
cambia el proceso, que pasa de recursivo a iterativo (sin contar el de `insertado-en-orden`, que deja
`cons` pendientes), y no la respuesta.

**Una diferencia que no se ve con números.** La versión con acumulador inserta los elementos en el
orden en que vienen, y la original, desde el último. Con dos datos que se ordenan por una parte y
empatan, como palabras ordenadas por su largo, quedarían en distinto orden. Con números iguales no
se nota: dos 2 son el mismo 2.

## Ejercicio 3-7-21 — Dados {#ejercicio-3-7-21}

**Ejemplos primero.** `(tirada 6 2026)` es `(6 . 34067789)`: salió un 6, y la próxima tirada usa la
semilla 34067789. `(car (tiradas 10 6 2026))` es `(6 5 3 6 5 5 3 4 2 2)`.

**Una tirada.** `(aleatorio semilla caras)` da un número de 0 a `caras - 1`; sumándole 1, la cara va
de 1 a `caras`. La semilla nueva pasa tal cual. Un dado de doce caras es la misma función con 12.

**Muchas tiradas.** Es la plantilla de los naturales, como `numeros-al-azar` de la sección: la
primera tirada usa la semilla recibida, el resto usa la que dejó la primera, y lo que se devuelve
es la lista y la semilla que dejó la última. La semilla baja por las llamadas y vuelve a subir con
el resultado.

**Las frecuencias.** `frecuencias-desde` genera los totales de 2 a 12, como `intervalo`, y para
cada uno cuenta sus apariciones con `apariciones`.

::: solucion 3-7-21
:::

**Lo que muestran las frecuencias.** Con 3600 sumas, el 7 sale 633 veces y el 2, 94. No es un error
del dado: hay seis maneras de sumar 7 (1 y 6, 2 y 5, …, 6 y 1) y una sola de sumar 2. Si cada total
fuera igual de probable, saldrían unas 327 veces cada uno.

**Cómo se prueba una función con azar.** De dos maneras, y las pruebas usan las dos. Con una semilla
fija, el resultado es siempre el mismo, y se puede comparar con un valor anotado. Con una
**propiedad**, que vale para cualquier semilla: las caras están entre 1 y 6, las frecuencias suman
`n`, la semilla que sale es la que dejó la última tirada.

**Otras soluciones.** Con proceso iterativo: la lista de resultados es otro acumulador, que sale al
revés y se invierte al final. La semilla ya era un acumulador:

::: solucion 3-7-21 con-acumulador
:::

## Ejercicio 3-7-22 — El máximo como acumulador {#ejercicio-3-7-22}

**Ejemplos primero.** `(maximo-de-cola '(3 9 2 9 4))` es 9. En la elección, Ana suma 545 votos,
Beto 440 y Carla 565: gana Carla.

**Las dos maneras.** `maximo` compara el primero con el máximo del resto, que tiene que esperar: es
el molde «máximo» de la sección 3.4, con un `let` para no calcularlo dos veces. `maximo-desde`
compara el primero con el mayor visto hasta ahora, que ya está en la mano:

- **Invariante:** `m` es el mayor de los números ya recorridos.

El valor inicial de `m` sale de la lista no vacía: su primer número es el mayor de lo recorrido
cuando se recorrió solo ese. Empezar con 0 sería un error con una lista de negativos.

**El ganador.** Es el mismo recorrido, con un par `(nombre . total)` en lugar de un número: se
compara el total del candidato con el del mejor hasta ahora, y el par cambia solo si el nuevo es
**mayor**. Así, en un empate queda el primero.

::: solucion 3-7-22
:::

**Ambigüedad.** Con un empate, el enunciado pide el que aparece primero. Con `>=` en lugar de `>`,
ganaría el último de los empatados; la prueba del empate lo distingue.

## Ejercicio 3-7-23 — Multiplicar sumando {#ejercicio-3-7-23}

**Ejemplos primero.** `(suma-por-sucesor-de-cola 5 3)` pasa tres unidades de `b` a `a`: 6 y 2, 7 y
1, 8 y 0, y da 8. `(producto-por-sumas-de-cola 6 7)` suma 6 siete veces y da 42.

**Las de la sección 2.6.** `suma-por-sucesor` aplica `sucesor` al resultado de la llamada, y
`producto-por-sumas` suma `a` al resultado de la llamada: las dos dejan operaciones pendientes, una
por cada unidad de `b`. Son procesos recursivos.

**De cola.** El arreglo es el de la sección: lo que quedaba pendiente se hace **antes**, sobre un
acumulador. En la suma, el propio `a` hace de acumulador:

- **Invariante de la suma:** `a + b` vale lo mismo en todas las llamadas.
- **Invariante del producto:** `p + a · b` vale lo mismo en todas las llamadas.

Para el producto, con `p` igual a 0, el invariante dice que el resultado es `a · b`, y con `b`
igual a 0 dice que es `p`. La traza de `(producto-por-sumas-desde 4 3 0)` es
`(producto-por-sumas-desde 4 2 4)`, `(producto-por-sumas-desde 4 1 8)`,
`(producto-por-sumas-desde 4 0 12)` y 12: el ancho no crece.

::: solucion 3-7-23
:::

**La clasificación.** Las dos de la sección 2.6 son recursivas: su llamada es un argumento de otra
función. `producto-por-sumas-desde` es iterativa, y también lo es la suma que hace en cada paso.

**Lo que Verificar no ve.** Si las llamadas están en posición de cola, ni si se usó `*` o `+` con
algo distinto de 1. La multiplicación por duplicación, que hace muchas menos sumas, es de la sección
3.10.

## Ejercicio 3-7-24 — Una función con acumulador {#ejercicio-3-7-24}

**Las predicciones.** `armada` baja `n` de a 2 y pone cada `n` delante de `hecha`. Con `n` igual a 2
hay un paso, y el resultado es `(2)`. Con 4, el 4 entra primero y queda al fondo: `(2 4)`. Lo que
traiga `hecha` queda al final, y con `n` igual a 0 el resultado es `hecha` tal cual.

::: solucion 3-7-24
:::

**Error o no termina.** `(armada 1 '())` no termina: `n` pasa de 1 a -1, -3, -5…, y la pregunta
`(= n 0)` no se cumple nunca. `(armada 'cuatro '())` es un error: `=` no acepta un símbolo. Un error
detiene la evaluación en el primer paso que no se puede hacer; un proceso que no termina da pasos
correctos para siempre. Y `(armada 4 'x)` no es ninguno de los dos: `cons` acepta cualquier cdr, y
el resultado es la lista impropia `(2 4 . x)`.

**Los argumentos.** Cada paso agrega un elemento, así que el largo del resultado es el largo de
`hecha` más la cantidad de pasos. Con `hecha` vacía, hacen falta seis pasos: `n` igual a 12. Otra
respuesta es `n` igual a 4 y una `hecha` de cuatro elementos. Para que no termine, `n` no tiene que
llegar a 0 bajando de a 2: un impar, un negativo o un número que no es entero.

::: solucion 3-7-24 con-hecha-larga
:::

**Lo que Verificar no ve.** La prueba de `argumentos-sin-fin` no ejecuta `armada` (no terminaría):
comprueba que `n` sea un número que no llega a 0. Que el cdr dé lo mismo, lo dice el razonamiento.

## Ejercicio 3-7-25 — Números perfectos {#ejercicio-3-7-25}

**Ejemplos primero.** Los divisores propios de 12 son 1, 2, 3, 4 y 6, que suman 16: 12 es
abundante. Los de 6 suman 6: es perfecto. Los de 10 suman 8: es deficiente. Después de 6, el
siguiente perfecto es 28 (1 + 2 + 4 + 7 + 14), y después, 496.

**La suma con acumulador.** Se prueba cada candidato `d` de 1 a `n - 1`; si divide a `n`, se suma.
La suma parcial viaja en `s`:

- **Invariante:** `s` es la suma de los divisores de `n` menores que `d`.

Al empezar, `d` es 1 y no hay divisores menores: `s` es 0. Cuando `d` llega a `n`, el invariante dice
que `s` es la suma de todos los divisores propios.

**Un let para no repetir.** `clase-de-numero` compara la suma con `n` dos veces: el `let` la calcula
una sola vez, y las dos preguntas usan el nombre. Sin `let`, la suma de divisores, que recorre todos
los candidatos, se haría dos veces.

**Buscar.** `siguiente-perfecto` prueba `n + 1`, `n + 2`, …, como la búsqueda de Goldbach de la
sección 3.6: termina cuando encuentra. Nadie sabe si hay infinitos perfectos; para los números que
se prueban, el siguiente existe y está cerca: 6, 28, 496.

::: solucion 3-7-25
:::

**Otras soluciones.** Los divisores vienen de a pares: si 3 divide a 36, también lo divide 12.
Alcanza con probar los `d` cuyo cuadrado no pasa de `n` y sumar cada pareja; si `d · d` es `n`, como
6 con 36, se suma una sola vez. Para 1000, son unos 30 candidatos en lugar de 999:

::: solucion 3-7-25 hasta-la-raiz
:::

La sección 3.6 escribió `divisores` en el ejercicio 3-6-08. Con ella, la suma de los divisores
propios es la suma de la lista de divisores, menos `n`:

::: solucion 3-7-25 con-divisores
:::

Esta versión arma una lista que después se suma; la primera suma mientras recorre.

## Ejercicio 3-7-26 — El problema de Josefo {#ejercicio-3-7-26}

**Las posiciones.** En una ronda de 10 sale la 3, y la 4 pasa a ser la 1. Las que estaban de la 4 a
la 10 corren tres lugares: la 7 pasa a la 4. Detrás de ellas, que son 7, quedan la 1 y la 2, que
pasan a la 8 y la 9: `n - 2` y `n - 1`.

::: solucion 3-7-26
:::

**sobrevive?** Con menos de 3 personas, no sale nadie: todas sobreviven. Si la persona está en la 3,
sale. Si no, sobrevive en esta ronda si sobrevive en la renumerada, que tiene una persona menos. La
llamada recursiva es el valor del `if`: el proceso es iterativo, y la ronda se achica de a una
persona, así que termina.

**Probar con casos chicos.** En una ronda de 5 se puede seguir a mano: sale la 3; desde la 4 se
cuentan 4, 5, 1 y sale la 1; desde la 2 se cuentan 2, 4, 5 y sale la 5. Quedan la 2 y la 4, y las
pruebas lo comprueban, junto con los casos de 3 personas y de 2.

**Todas las posiciones.** `sobrevivientes` prueba cada posición de 1 a `n`. El acumulador recorre
de `n` hacia 1, como `intervalo-sobre` de la sección, y por eso la lista queda de menor a mayor. En
una ronda de 40 quedan la 13 y la 28.

**Otras soluciones.** `sobrevive?` como una fórmula: menos de 3 personas, **o** no estar en la 3
**y** sobrevivir en la ronda renumerada. `and` deja de evaluar si la persona está en la 3, así que la
nueva posición solo se calcula cuando hace falta:

::: solucion 3-7-26 con-or-and-not
:::

## Ejercicio 3-7-27 — La razón áurea {#ejercicio-3-7-27}

**Ejemplos primero.** Desde 1, las mejoras dan 2, 3/2, 5/3, 8/5 y 13/8: cocientes de números de
Fibonacci seguidos. `(aproximacion-aurea 10)` es 144/89.

**Mejorar k veces.** `mejorada-veces` aplica `mejorada` y baja `k`, en posición de cola: es la forma
de `producto-por-potencia`, con `mejorada` en lugar de multiplicar.

**Mejorar hasta que alcance.** En lugar de contar las veces, se pregunta en cada paso si la
aproximación ya es suficiente. Para estas fracciones el error es menor que 1 sobre el cuadrado del
denominador, así que alcanza con mirar `denominator`. Con una cota de 10⁻⁷⁹, el denominador tiene
40 cifras, y como los números son exactos, la fracción se calcula sin redondear.

**Radicales.** `radicales-recursiva` toma la raíz del resultado de la llamada; `radicales-iterativa`
lleva el valor ya calculado y le aplica una raíz más en cada paso. Las dos hacen las mismas
operaciones en el mismo orden, y dan el mismo número. Empiezan en `1.0`, para trabajar con inexactos
desde el principio: con exactos, la raíz de un cuadrado perfecto es exacta en Racket e inexacta en
el sitio (sección 3.5).

**Binet y los cocientes.** La fórmula de Binet necesita las potencias de φ y de ψ, y
`producto-por-potencia` las da; el redondeo quita el error de los inexactos. `cociente-desde` lleva
dos números de Fibonacci seguidos, como `fibonacci-desde` de la sección, y compara dos cocientes
seguidos.

::: solucion 3-7-27
:::

**Dos clases de parada.** `aurea-con-error-menor-que` para cuando sabe que el error es chico: hay
una cota demostrada. `cociente-de-fibonacci` para cuando dos aproximaciones seguidas se parecen,
que es lo único que se puede mirar cuando no se conoce el límite. Aquí las dos funcionan; el
ejercicio 3-7-28 muestra una serie en la que la segunda engaña.

**Lo que Verificar no ve.** Las pruebas de los inexactos comparan con una tolerancia. Una versión
que use `expt` en lugar de `producto-por-potencia` puede dar un último decimal distinto, y pasa
igual.

## Ejercicio 3-7-28 — Series {#ejercicio-3-7-28}

**El número e.** Los términos (1 + 1/n)ⁿ valen 2, 2.25, 2.37…, y suben despacio hacia
2.71828…. Para cada `n` se calcula el término con `producto-por-potencia`: no hay una manera simple
de sacar un término del anterior. Se para cuando dos términos seguidos difieren en menos que la
cota.

**Una parada engañosa.** Con una cota de 10⁻⁵, el resultado es 2.7146…, y le faltan casi cuatro
milésimas para e. Los términos se acercan entre sí mucho antes de acercarse al límite: que dos
seguidos se parezcan no dice cuán lejos está el final. Por eso la prueba usa una tolerancia de una
centésima.

**Leibniz y Wallis.** Cada término sale del anterior: el de Leibniz cambia de signo y su
denominador sube de a 2; el factor de Wallis se calcula con `k`. El acumulador lleva la suma (o el
producto) de lo ya recorrido:

- **Invariante de Leibniz:** `suma` es la suma de los términos 0 a `k - 1`, y `signo` es el signo
  del término `k`.
- **Invariante de Wallis:** `producto` es el producto de los factores 1 a `k - 1`.

**El coseno.** Calcular `x²ᵏ` y `(2k)!` en cada término sería repetir trabajo: el término `k + 1`
es el `k` por `-x² / ((2k + 1)(2k + 2))`. `coseno-recursivo` suma cada término al resultado de la
llamada, que queda pendiente; `coseno` lo suma antes, en un acumulador.

::: solucion 3-7-28
:::

**Por qué no hay valores escritos.** Los resultados son inexactos, y su último decimal depende del
orden de las operaciones. Las pruebas usan `probar-aprox`, con una tolerancia que la serie alcanza.
Las dos versiones del coseno suman los mismos términos en distinto orden (la recursiva, del último
al primero), y pueden diferir en el último decimal.

## Ejercicio 3-7-29 — Rotar y expandir {#ejercicio-3-7-29}

**Las trazas.** `sucesores` deja un `cons` por elemento, que se hace a la vuelta: su traza se
ensancha. `sucesores-invertidos-sobre` pone cada sucesor en el acumulador antes de la llamada: su
traza tiene siempre el mismo ancho, y el resultado sale al revés, como en el ejemplo de la sección.

**Ejemplos primero.** `(expandida-de-pares '((a . 3) (b . 1) (c . 2)))` es `(a a a b c c)`.
`(rotada-de-a-uno '(a b c d e) 2)` es `(c d e a b)`.

**Una copia por paso.** `expandida-sobre` no usa `copias`: en cada paso pone **una** copia del dato
en el acumulador y vuelve a llamar con el mismo par, con el número descontado. Con el número en 0,
el par se descarta. Como en todo acumulador de `cons`, los datos salen al revés, y `invertida` los
pone en orden.

- **Invariante:** el resultado es la expansión de `pares`, al revés, delante de `hecha`.

**Rotar.** `rotada-de-a-uno` pasa el primero al final con `con-ultimo` y vuelve a llamar con un
lugar menos. No hay un acumulador aparte: la misma lista, cada vez más rotada, es el estado.

::: solucion 3-7-29
:::

**Comparación.** El ejercicio 3-5-25 repetía cada elemento con `copias`, dejando operaciones
pendientes. El 3-3-15 rotaba de una vez, partiendo la lista en dos. `rotada-de-a-uno` recorre la
lista entera en cada paso, por `con-ultimo`: con `k` grande, es mucho más lenta. La sección 3.10
cuenta cuánto.

## Ejercicio 3-7-30 — Llevar un estado {#ejercicio-3-7-30}

**Ejemplos primero.** En `(3 -1 0 -2 4 0 5 -6)` hay tres cambios: de 3 a -1, de -2 a 4 y de 5 a -6.
Los ceros no cuentan: de -2 a 4 hay un cero en el medio, y es un cambio igual.

**Qué se necesita recordar.** Para saber si el número actual cambia de signo, hay que conocer el
signo del último número distinto de cero, que puede haber quedado varios lugares atrás. La
plantilla no lo tiene: viaja en un acumulador, junto con la cuenta.

- **Invariante:** `cuenta` son los cambios de signo de lo ya recorrido, y `signo` es el del último
  número distinto de cero, o 0 si no hubo ninguno.

Un cero no cambia nada. Un número distinto de cero cuenta un cambio si su signo es el opuesto del
guardado, y en cualquier caso pasa a ser el guardado. Al empezar, `signo` es 0, que no es opuesto
de nada: el primer número no cuenta como cambio.

**Par o impar sin contar.** El ejercicio 3-4-06 contaba las apariciones y preguntaba si la cuenta
era par. Aquí el acumulador es la respuesta misma: empieza en `#t` (cero apariciones es par) y cada
aparición lo da vuelta con `not`.

::: solucion 3-7-30
:::

**Otras soluciones.** Dos números distintos de cero cambian de signo si su producto es negativo. El
acumulador guarda el último número distinto de cero en lugar de su signo:

::: solucion 3-7-30 con-producto
:::

## Ejercicio 3-7-31 — Números romanos {#ejercicio-3-7-31}

**Las predicciones.** La versión recursiva resta el valor de un símbolo cuando el siguiente vale más:
`(x l)` es 50 - 10. No revisa que el número esté bien escrito: `(i i i i)` da 4 y `(i c)` da 99,
aunque un romano escribiría IV y XCIX.

**Ejemplos primero.** `(m c m x c i v)`: m suma 1000; c, antes de m, resta 100; m suma 1000; x,
antes de c, resta 10; c suma 100; i, antes de v, resta 1; v suma 5. Total, 1994.

**El acumulador.** Cada símbolo se decide mirando el siguiente, y su valor se suma o se resta al
total antes de seguir:

- **Invariante:** `total` es el valor de los símbolos ya recorridos.

El último símbolo no tiene siguiente: siempre se suma. Por eso la pregunta revisa `(cdr l)` antes de
tomar su `car`.

::: solucion 3-7-31
:::

**La clasificación.** `valor-romano-recursivo` deja una suma o una resta pendiente por símbolo: es
recursiva. `romano-desde` hace la cuenta antes de la llamada: es iterativa.

**Lo que no se comprueba.** Como la versión del contexto, `valor-romano` no rechaza números mal
escritos. Revisar que lo estén es un problema aparte, que se resuelve mejor con una tabla de
transiciones, como el autómata de la sección 3.9.

## Ejercicio 3-7-32 — Construir listas con acumulador {#ejercicio-3-7-32}

**Ejemplos primero.** `(primeros-de-cola 2 '(a b c))` vale `(a b)`, como `primeros`.
`(primos-de-cola '(4 7 9 2 11))` vale `(7 2 11)`: los primos, en el orden en que aparecen.

**Agregar al final.** Un acumulador que recibe cada elemento con `cons` lo deja adelante, y la
lista sale al revés (el ejemplo `3-7-al-reves`). Para que salga en orden, `primeros-sobre` agrega
cada elemento **al final** de los tomados, con `con-ultimo`:

**Invariante:** `(primeros-sobre n l tomados)` es `tomados` seguida de los primeros `n` de `l`.

Con `tomados` vacía, eso es lo que pide `primeros-de-cola`. Cuando `n` llega a 0 o `l` se acaba,
no queda nada que tomar, y el resultado es `tomados`. Si no, el primero de `l` pasa al final de
`tomados`, y quedan `n - 1` por tomar del resto.

**Cuántos `cons`.** `primeros` hace uno por elemento: `n`. `primeros-de-cola` no hace ninguno
propio, pero cada `con-ultimo` copia la lista que recibe y agrega uno: con `tomados` de largo
`k`, hace `k + 1`. Para tomar `n` elementos: 1 + 2 + … + n, que es n(n+1)/2. Para `n = 10`, 55
contra 10. El proceso es iterativo, pero cada paso recorre todo lo tomado: la sección 3.10 cuenta
estos costos.

**Los primos.** `primos-invertidos-sobre` es el molde «filtrar» de la sección 3.5 con un
acumulador: el primo va adelante de los hallados, y el que no es primo se saltea.

**Invariante:** `(primos-invertidos-sobre l hallados)` es la lista de los primos de `l`, al revés,
delante de `hallados`.

Al final, `invertida` da vuelta los hallados. Son dos recorridos de `cons`, uno por primo cada
uno, en lugar de los n(n+1)/2 de agregar al final.

::: solucion 3-7-32
:::

**La tabla.** `intervalo-a` es el `intervalo` de la sección 3.6: un `cons` pendiente por número,
proceso recursivo. `intervalo-b` sube y pone cada número adelante: la lista sale al revés, como en
el ejemplo `3-7-al-reves`. `intervalo-c` da vuelta al final la de `b`: el doble de `cons`, pero
en orden. `intervalo-d` baja de `n` a `m`, y como el último en entrar es `m`, queda adelante: la
lista sale en orden con un solo `cons` por número. Las tres con acumulador son iterativas.

**Lo que Verificar no ve.** Si `primeros-sobre` usa `con-ultimo` o si `primos-de-cola` deja la
llamada en cola: las pruebas solo miran los valores.

**Referencias.** La versión que agrega al final es la manera de obtener la lista en orden sin
invertir, a un costo que crece con el cuadrado; `intervalo-d` muestra que a veces alcanza con
recorrer al revés.

## Ejercicio 3-7-33 — Factores con multiplicidad {#ejercicio-3-7-33}

**Ejemplos primero.** 315 es 3 · 3 · 5 · 7: `(factores-primos 315)` vale `(3 3 5 7)`, y
`(codificada '(3 3 5 7))` vale `((2 3) (1 5) (1 7))`: cada tramo como (cantidad elemento). L-99
pide el primo primero, `((3 2) (5 1) (7 1))`.

**Dar vuelta cada par.** `primo-adelante` es el molde «transformar»: cada `(m p)` pasa a ser
`(p m)`. La factorización es la composición de tres funciones:

- `factores-primos` da los primos con repetición, en orden;
- `codificada` cuenta los tramos de iguales, que están juntos porque la lista está ordenada;
- `primo-adelante` acomoda cada par.

**El mínimo común múltiplo.** 12 es 2² · 3 y 18 es 2 · 3². Un múltiplo de los dos necesita cada
primo con el mayor de sus exponentes: 2² · 3², 36. Las dos factorizaciones están ordenadas por
primo, y se recorren juntas como en `mezcla` de la sección 3.6: el primo menor va primero, y un
primo que está en las dos va una sola vez, con el mayor exponente. `valor-desde` multiplica las
potencias con un acumulador:

**Invariante:** `(valor-desde f a)` es `a` por el número que representa `f`.

**Hasta la raíz.** Si `d · d` pasa a `n`, `n` no tiene ningún divisor entre `d` y su raíz; como
tampoco tiene divisores menores que `d` (el invariante de `factores-desde`), `n` es primo y es el
último factor. Con 1000003, que es primo, `factores-primos` prueba un millón de candidatos y
`factores-rapidos`, unos quinientos.

**Una división.** `remainder` y `quotient` dividen dos veces. Se calcula el cociente `q` una vez,
y `d` divide a `n` si `q · d` vuelve a dar `n`.

**Sin pares.** Después del 2, ningún par puede dividir a lo que queda, porque todos los 2 ya
salieron. El candidato pasa de 2 a 3 y después sube de a dos.

::: solucion 3-7-33
:::

**Lo que Verificar no ve.** Que `factores-rapidos` haga las tres mejoras: las pruebas comparan los
valores. La prueba con 1000003 termina rápido con la mejora de la raíz, pero también con la
versión lenta.

**Referencias.** El ★ 3-7-02 es la primera versión. La función φ de Euler a partir de la
factorización, y cuántos pasos ahorra, es de la sección 3.10. R5RS tiene `lcm`, con la que se
comparan las pruebas.

## Ejercicio 3-7-34 — De relativas a absolutas {#ejercicio-3-7-34}

**Ejemplos primero.** Con las distancias `(10 5 20)`, el primer mojón está a 10 de la salida, el
segundo a 10 + 5 = 15, el tercero a 15 + 20 = 35: `(10 15 35)`.

**Sin acumulador.** La plantilla pide el resultado sobre el resto: `(absolutas '(5 20))` vale
`(5 25)`, las distancias **como si el resto empezara en la salida**. A cada una le falta lo que
está antes, 10: `sumado-a-cada-uno` se lo suma. El resultado es 10 delante de `(15 35)`.

**Con acumulador.** Lo que la plantilla pierde es cuánto se recorrió antes del resto. Un argumento
más lo lleva:

**Invariante:** el primer número de `l` está a `recorrido` más `(car l)` de la salida.

Al principio no se recorrió nada: `recorrido` es 0. En cada paso, la distancia del mojón es
`recorrido` más la suya, y esa misma suma es lo recorrido para el resto. El `let` la calcula una
vez y la usa dos.

::: solucion 3-7-34
:::

**Las sumas.** `absolutas` con 4 distancias: `sumado-a-cada-uno` suma a las 3 del resto, la
llamada sobre el resto suma a 2, después a 1 y a 0: 6. Con 100, 99 + 98 + … + 1, que es 4950. Con
acumulador, una suma por mojón: 100.

**Un acumulador no siempre da un proceso iterativo.** `absolutas-desde` deja un `cons` pendiente
por mojón, como `cuadrados`: el proceso es recursivo. El acumulador no está para ahorrar espacio,
sino para llevar un dato que la plantilla pierde, como el índice de `numerada` del ejercicio
3-5-13.

## Ejercicio 3-7-35 — Espejo y filas rotadas {#ejercicio-3-7-35}

**Ejemplos primero.** `(espejada '(a b c))` vale `(a b c b a)`: la lista, y después la misma sin
el último, al revés. `(espejada '(x))` vale `(x)`. Con las filas `((0 4) (0 1) (3 2))`, la
primera que no empieza con 0 es `(3 2)`; las dos de antes pasan al final, en su orden:
`((3 2) (0 4) (0 1))`.

**El espejo en un recorrido.** Mientras se copia la lista, cada elemento se guarda también en un
acumulador, con `cons`: los vistos quedan al revés, que es justo la segunda mitad del espejo.

**Invariante:** `(espejada-sobre l vistos)` es `(espejada l)` seguida de `vistos`.

Al llegar al último, la respuesta es el último delante de los vistos: `(c b a)`. Hacia atrás, cada
capa pone su elemento adelante: `(b c b a)` y `(a b c b a)`. El caso base es la lista de un
elemento, porque el espejo gira alrededor del último: la lista no puede ser vacía.

**Las filas.** Las filas que empiezan con 0 se van guardando en `pasadas`. Al encontrar una buena,
el resultado es ella y las que siguen, y al final las pasadas; como se guardaron al revés, se dan
vuelta con `invertida`.

**Invariante:** las filas de `pasadas` empiezan con 0 y estaban, al revés, antes de `filas`.

Si las filas se acaban, ninguna sirve: `#f`.

::: solucion 3-7-35
:::

**Ambigüedad.** ¿Qué hacer con las filas que siguen a la buena? El enunciado las deja en su
lugar: `((0 1) (2 3) (0 5) (7 7))` da `((2 3) (0 5) (7 7) (0 1))`, y la `(0 5)` no se mueve. Es lo
que necesita la eliminación de Gauss, de donde viene el problema: solo importa la primera fila.

**Otras soluciones.** El espejo como la lista seguida de su reversa sin el primer elemento de
esta: dos recorridos, y sin acumulador propio (el de `invertida`). `espejada-sobre` queda definida
a partir de `espejada`, para que pase las mismas pruebas:

::: solucion 3-7-35 con-invertida
:::

**Referencias.** `capicua?`, el ★ 3-3-02, pregunta si una lista es su propio espejo.

## Ejercicio 3-7-36 — Un producto que ve el cero {#ejercicio-3-7-36}

**Ejemplos primero.** `(producto-contado '(2 3 4))` vale `(24 . 3)`: 1 · 2, 2 · 3 y 6 · 4.
`(producto-contado '(2 0 4))` vale `(0 . 0)`: con un 0, el producto es 0 sin hacer cuentas. La
vacía da `(1 . 0)`: el producto vacío es el neutro, 1, como en la sección 3.4.

**Dos acumuladores.** `producto-contado-desde` lleva el producto parcial y la cuenta de
multiplicaciones, y devuelve los dos en un par cuando la lista se acaba:

**Invariante:** el producto de la lista original es `acumulado` por el producto de `l`, y ya se
hicieron `veces` multiplicaciones.

Al empezar, `acumulado` es 1 y `veces` es 0, y el invariante dice lo que se pide.

**Ver el cero antes.** Ningún recorrido que multiplique a medida que avanza puede saber que más
adelante hay un 0. Para no multiplicar nada, hay que mirar antes: `pertenece?` recorre la lista
sin multiplicar, y solo si no hay ceros empieza el producto.

::: solucion 3-7-36
:::

**La tabla.** `producto-que-corta` es la idea natural de cortar el recorrido al ver el 0: no mira
lo que sigue, pero ya multiplicó lo que había antes. Con `(2 3 0 4)` hizo dos multiplicaciones;
con `(5 5 5 5 0)`, cuatro. Solo con el 0 adelante no multiplica nada. Cortar ahorra trabajo, pero
no cumple «ninguna multiplicación».

**Una versión recursiva no alcanza.** En `(* (car l) (producto (cdr l)))` las multiplicaciones
quedan pendientes: si al fondo aparece un 0 y se devuelve 0, a la vuelta se hacen igual todas las
multiplicaciones pendientes, con 0. El libro de origen resuelve esto con `call/cc`, que abandona
las operaciones pendientes y se ve en la Parte IV.

**Lo que Verificar no ve.** Que la cuenta sea la verdadera: las pruebas comparan el par, y una
función que devolviera `(0 . 0)` sin mirar pasaría las filas con ceros, pero no las otras.

## Ejercicio 3-7-37 — Lotería {#ejercicio-3-7-37}

**Ejemplos primero.** Un sorteo de 6 números entre 1 y 45 da una lista de seis números
distintos, todos entre 1 y 45, y la semilla que sigue. Qué números salen depende de la semilla:
con la misma semilla, el mismo sorteo.

**Una composición.** Sortear `n` números distintos entre 1 y `m` es elegir `n` elementos al azar
de la lista `(1 2 … m)`: `intervalo` la arma, y `elegidos-al-azar` elige sin repetir, porque saca
de la lista cada elemento elegido. La semilla que devuelve `elegidos-al-azar` es la que devuelve
`loteria`.

**Otra posición.** Se sortea una posición; si es distinta de `actual`, esa es la respuesta, con
su semilla. Si es la misma, se sortea de nuevo, **con la semilla nueva**: con la misma saldría
otra vez `actual`, y la función no terminaría nunca.

::: solucion 3-7-37
:::

**¿Termina?** `otra-posicion` es recursión generativa: no hay un dato que se achique. Termina
porque la sucesión de semillas no se queda en los números que dan `actual`: el generador recorre
todos los valores entre 1 y 2³¹ − 2 antes de repetir uno, y casi la mitad de ellos, con `m`
igual a 2, da la otra posición. En la práctica, con `m` posiciones, cada sorteo acierta con
probabilidad (m − 1)/m, y se necesitan muy pocos. Si `m` fuera 1, la única posición es `actual`,
y no terminaría: por eso el contrato pide al menos 2.

**Cómo se prueba el azar.** Las pruebas no fijan qué números salen, sino propiedades: cuántos
son, que estén en el rango, que sean distintos, y que la misma semilla dé lo mismo. Con
`(loteria 5 5 7)` salen todos los números, y ordenados son `(1 2 3 4 5)`.

## Ejercicio 3-7-38 — Permutación al azar {#ejercicio-3-7-38}

**Ejemplos primero.** `(dado-de-pares s)` da 2, 4, 6, 8, 10 o 12, y la semilla que sigue.
`(dos-al-azar 10 s)` da una lista como `(9 3)`. `(permutacion-al-azar '(a b c d) s)` da los
cuatro símbolos en algún orden.

**El dado de pares.** Hay seis resultados, como en un dado común. `(aleatorio semilla 6)` da un
`k` entre 0 y 5, y `2 + 2k` va de 2 a 12 de dos en dos.

**Dos sorteos.** El segundo usa la semilla que devolvió el primero, y el resultado lleva la que
devolvió el segundo: la semilla pasa de mano en mano, como en el ejemplo `2-4-estado-explicito`.

**La permutación.** Elegir al azar **todos** los elementos de una lista, sin repetir, es
ordenarlos al azar: `elegidos-al-azar` con `n` igual al largo.

::: solucion 3-7-38
:::

**Cómo se prueba.** Ordenada, una permutación de una lista es la lista ordenada: las pruebas
usan `sort` (los símbolos, comparando sus nombres). Y la misma semilla da la misma permutación.

**Otras soluciones.** Armar la permutación insertando cada elemento en una posición al azar de
la que se va armando: hay `k + 1` lugares donde poner el siguiente si ya hay `k`.

**Invariante:** `hecha` es una permutación de los elementos ya recorridos.

::: solucion 3-7-38 insertando
:::

Las dos versiones son iterativas y cada una pasa la semilla como acumulador. No dan la misma
permutación con la misma semilla, pero las dos dan permutaciones.

## Ejercicio 3-7-39 — El factorial desde el otro lado {#ejercicio-3-7-39}

**Ejemplos primero.** 5! es 5 · 4 · 3 · 2 · 1, y también 1 · 2 · 3 · 4 · 5: el producto no
depende del orden. El factorial iterativo de la sección empieza por el 5; este empieza por el 1.

**El invariante primero.** Si se multiplica subiendo, lo que falta multiplicar es un tramo de
enteros, de `k` a `n`, y lo hecho es `a`:

**Invariante:** `(producto-por-tramo a k n)` es `a · k · (k + 1) · … · n`.

De él salen las tres piezas:

- **El caso base.** Si `k` pasa a `n`, el tramo es vacío, su producto es 1, y queda `a`.
- **El paso.** `a · k · (k + 1) · … · n` es `(a · k) · (k + 1) · … · n`: se multiplica `a` por
  `k` y el tramo empieza en `k + 1`.
- **El comienzo.** Con `a = 1` y `k = 1`, el invariante dice `1 · 1 · 2 · … · n`, que es n!.

::: solucion 3-7-39
:::

**La traza.** Cada renglón vale 24, porque cada uno cumple el invariante: `(producto-por-tramo 6
4 4)` es 6 · 4. El primer paso multiplica por 1, que no cambia nada; empezar con `k = 2` también
sirve. El último renglón tiene `k = 5`, que pasa a `n`: el tramo es vacío.

**Otro invariante, el mismo valor.** El factorial de la sección tenía `a · k!`: `k` bajaba hasta
0. Aquí `k` sube hasta pasar a `n`, y por eso hace falta un argumento más, `n`, que el otro no
necesitaba: el fin del tramo. Las dos versiones hacen n multiplicaciones.

**Otras soluciones.** Con un `let` con nombre, como en la sección 1.8, `n` queda a la vista y no
hace falta pasarlo:

::: solucion 3-7-39 con-let-con-nombre
:::

**Referencias.** El ejercicio 3-7-16 escribe el producto de un intervalo como recursión, y la
potencia factorial descendente.

## Ejercicio 3-7-42 — Adivinar en otro intervalo {#ejercicio-3-7-42}

**Ejemplos primero.** Con el secreto 70 entre 1 y 100: el medio es 50, el secreto es mayor y queda
51–100; después 75 (menor: 51–74), 62, 68, 71, 69 y 70. `(preguntas 70 1 100)` vale
`(50 75 62 68 71 69 70)`, siete preguntas. Si el secreto es 50, una sola.

**Los casos.** Se calcula el medio. Si es el secreto, se terminó. Si es menor, el secreto está
entre `medio + 1` y `mayor`; si es mayor, entre `menor` y `medio - 1`. El intervalo se achica en
cada pregunta, y como el secreto siempre queda adentro, se termina por encontrarlo.

**Los acumuladores.** Las preguntas se juntan con `cons`, al revés, y se dan vuelta al final:

**Invariante:** el resultado es `hechas`, dada vuelta, seguida de las preguntas que faltan para
encontrar el secreto entre `menor` y `mayor`.

Para contarlas alcanza un número, que empieza en 1 porque la pregunta del medio ya cuenta.

::: solucion 3-7-42
:::

**Otro intervalo.** El juego de origen usa siempre de 1 a 100. Nada en la función depende de
eso: entre 1000 y 2000, el primer medio es 1500. Con negativos hay un detalle: `quotient` corta
hacia el 0, y `(quotient -13 2)` vale −6, no −7. El medio sigue dentro del intervalo, y por eso
`(preguntas -7 -10 10)` pregunta 0, −5, −8, −6 y −7.

**Cuántas preguntas.** Cada pregunta deja la mitad, y entre 1 y un millón alcanzan 20: 2²⁰ pasa
el millón. La sección 3.10 cuenta este costo, que crece como el logaritmo.

**Referencias.** La búsqueda en una lista ordenada del ejercicio 3-2-20 es la misma idea.

## Ejercicio 3-7-44 — Leer enteros negativos {#ejercicio-3-7-44}

**Ejemplos primero.** `(#\1 #\0 #\5)` vale 105; `(#\- #\4 #\2)`, −42; `(#\+ #\9)`, 9.

**El valor de una cifra.** Los caracteres de `#\0` a `#\9` tienen códigos seguidos, así que el
valor de una cifra es la distancia de su código al de `#\0`.

**De izquierda a derecha.** Al leer `1`, `0`, `5`, lo leído es 1, después 10, después 105: cada
cifra nueva multiplica lo anterior por 10 y suma. Es el método de Horner del ejercicio 3-7-13, con
caracteres en lugar de números.

**Invariante:** `(valor-desde l leido)` es el número que se lee si se escriben las cifras de
`leido` seguidas de las de `l`.

Al principio no se leyó nada: `leido` es 0.

**El signo.** Solo puede estar adelante: si es `#\-`, se lee el resto y se le cambia el signo; si
es `#\+`, se lee el resto; si no, la lista entera son cifras.

::: solucion 3-7-44
:::

**Lo que Verificar no ve.** Que no se use `string->number`: las pruebas comparan con ella.

**Otras soluciones.** El signo como argumento: en lugar de negar al final, cada cifra se suma o
se resta. −42 se lee como 0, −4, −42:

::: solucion 3-7-44 signo-como-acumulador
:::

**Referencias.** El ejercicio 3-7-45 agrega los prefijos de base; el 3-7-43 hace el camino
contrario, de un número a sus cifras.

## Ejercicio 3-7-45 — Prefijos de entero y de real {#ejercicio-3-7-45}

**Ejemplos primero.** `"#xff"` vale 255, 15 · 16 + 15; `"#b101"`, 5; `"#o-17"`, −15; `"#i12"`,
12.0, inexacto; `"#x#i10"` y `"#i#x10"`, 16.0.

**Horner en cualquier base.** Leer `ff` en base 16 es lo mismo que leer `105` en base 10,
multiplicando por 16 en lugar de 10:

**Invariante:** `(en-base-desde l base leido)` es el número que se lee si se escriben los dígitos
de `leido` seguidos de los de `l`, en esa base.

Los dígitos de 10 a 15 son las letras de la `a` a la `f`; `char-downcase` hace que la mayúscula
valga lo mismo.

**Los prefijos como acumuladores.** Mientras la lista empiece con `#`, el carácter que sigue es
un prefijo: una letra de base cambia la base, `i` o `e` cambian la exactitud. Se descartan los dos
caracteres y se sigue con la base y la exactitud nuevas. Cuando no hay más prefijos, quedan el
signo y los dígitos. Sin prefijos, la base es 10 y el número es exacto, y esos son los valores
iniciales.

::: solucion 3-7-45
:::

**Ambigüedades.** R5RS acepta los dos prefijos en cualquier orden, pero no dos de la misma clase;
esta función no lo controla, y con `"#x#b11"` se queda con el último. Tampoco lee decimales ni
exponentes: el «real» del título es solo la exactitud, `#i`. Leer `"3.75"` es el ejercicio
3-7-43 al revés.

**Referencias.** El ejercicio 3-7-44 es el caso de base 10 sin prefijos.

## Ejercicio 3-7-46 — Borrar caracteres al leer {#ejercicio-3-7-46}

**Ejemplos primero.** Las teclas `h o l x < a` dejan `hola`: la `x` se borra. `te<<` deja la
línea vacía, y `<<a` deja `a`: borrar sin nada escrito no hace nada.

**Una pila.** Borrar quita **el último** carácter escrito. Si los escritos se guardan al revés,
el último está adelante: escribir es `cons` y borrar es `cdr`, sin recorrer nada.

**Invariante:** `pila` tiene, al revés, lo que queda escrito después de las teclas ya
recorridas.

**Los casos.** Sin teclas, la pila es la respuesta. Una tecla que no es `#\<` se apila. `#\<` con
la pila vacía se ignora, y con algo escrito lo saca.

::: solucion 3-7-46
:::

Al final, la pila se da vuelta con `invertida` y se convierte en cadena con `list->string`.

**Referencias.** El editor del ejercicio 3-3-19 guarda también al revés los caracteres que están
antes del cursor, por la misma razón: escribir y borrar en el cursor es trabajar adelante de una
lista.

## Ejercicio 3-7-40 — Acomodar palabras en líneas {#ejercicio-3-7-40}

**Ejemplos primero.** Con ancho 8, `("el" "rio" "baja" "lento")` da `("el rio" "baja" "lento")`:
`"el rio"` tiene 6 caracteres, y con `" baja"` serían 11. Con ancho 80, todo en una línea.

**Qué hay que recordar.** Para decidir dónde va una palabra, hace falta la línea que se está
armando: si la palabra entra, se le agrega; si no, la línea se cierra y la palabra empieza otra.
Las líneas cerradas se juntan al revés, con `cons`, y se dan vuelta al final.

**Invariante:** el resultado es `hechas`, dada vuelta, seguida de las líneas que salen de
`actual` y las palabras que faltan.

**Los casos.**

- Sin palabras: `actual` es la última línea, si tiene algo, y se agrega a `hechas` antes de dar
  vuelta.
- `actual` vacía: la palabra la empieza, entre o no en el ancho. Así una palabra larga va sola.
- La palabra entra: el largo de `actual`, más un espacio, más el de la palabra, no pasa de `w`.
- No entra: `actual` se cierra y la palabra empieza la siguiente.

::: solucion 3-7-40
:::

**Ambigüedades.** Una palabra más larga que el ancho no se corta: va sola en su línea, más ancha
que `w`. Si se quisiera cortarla, haría falta partir la cadena. Y una lista sin palabras da la
lista sin líneas, `()`, no una línea vacía.

**Lo que Verificar no ve.** Que el recorrido sea uno solo: una solución que vuelva a medir las
líneas ya armadas pasa las mismas pruebas.

**Referencias.** El ejercicio 3-5-40 recorre un texto línea por línea; el 3-7-46 también arma una
línea con un acumulador.

## Ejercicio 3-7-41 — Invertir una cadena anidada {#ejercicio-3-7-41}

**Ejemplos primero.** `(a (b (c)))` tiene tres eslabones: `a`, con la cadena `(b (c))` colgando;
`b`, con `(c)`; y `c`, sin nada. Invertida, el primero es `c`: `(c (b (a)))`.

**Por qué un acumulador.** La reversa de la sección 3.3 ponía el primero al final; aquí «el final»
está en lo más hondo de la estructura, y llegar a él desde afuera es complicado. Con un
acumulador es al revés: el primer eslabón que se recorre, `a`, es el que queda más adentro, y cada
eslabón nuevo envuelve a lo hecho. Es `invertida` con `list` en lugar de `cons`:

| `resto` | `hecha` |
|---|---|
| `(b (c))` | `(a)` |
| `(c)` | `(b (a))` |
| `()` | `(c (b (a)))` |

**Invariante:** `(invertida-sobre resto hecha)` es la cadena de los eslabones de `resto`, al
revés, con `hecha` colgando del último.

**Cebar el acumulador.** El primer eslabón no cuelga de nada: es `(a)`, no `(a ())`. Por eso el
acumulador no empieza vacío: empieza con el primero solo, y la recursión arranca en el segundo.
Así cada paso hace siempre lo mismo. El auxiliar va dentro, con un `define` interno, porque solo
tiene sentido para esta función.

::: solucion 3-7-41
:::

**Otras soluciones.** Sin cebar, el acumulador empieza vacío y cada paso pregunta si ya hay algo
que colgar. Es una pregunta más por eslabón, que solo sirve la primera vez:

::: solucion 3-7-41 sin-cebar
:::

**Referencias.** `invertida`, del ★ 3-7-01, es la misma idea sobre una lista plana. Las
estructuras anidadas en general son árboles, del capítulo 4.

## Ejercicio 3-7-43 — Un número real con sus cifras {#ejercicio-3-7-43}

**Ejemplos primero.** 314159/100000 es 3,14159: con dos decimales, `"3.14"`. 2/3 con dos es
`"0.66"`: los decimales que sobran se cortan, no se redondea. −5/2 con tres es `"-2.500"`.

**La parte entera con un acumulador.** El ejercicio 3-6-43 sacaba las cifras con `append`, porque
`remainder` da primero la última. Con un acumulador eso es una ventaja: la última cifra entra
primero y queda al fondo, y las cifras salen en orden sin dar vuelta nada.

**Invariante:** `(cifras-sobre n hechas)` es la lista de las cifras de `n` seguida de `hechas`.

**Los decimales.** Si `f` está entre 0 y 1, la primera cifra decimal es la parte entera de
10 · f: para 1/8, 10/8 es 1,25 y la cifra es 1. Lo que queda, 1/4, da las siguientes: 2 y 5,
después ceros. `floor` de un racional exacto es un entero exacto, y no hay error de redondeo.

**El signo.** Se escribe el valor absoluto, con `"-"` adelante si `q` es negativo; así −1/3 da
`"-0.33"`, aunque su parte entera sea 0.

::: solucion 3-7-43
:::

**Ambigüedades.** Cortar o redondear: el enunciado corta. Para redondear se suma medio en la
última posición antes de cortar, 5/1000 para dos decimales. Y con números inexactos, como 0.1, el
valor guardado no es 1/10 sino el racional más cercano que entra en un flotante:
`(inexact->exact 0.1)` tiene 55 cifras decimales. Por eso el ejercicio pide racionales exactos.

**Lo que Verificar no ve.** Que no se use `number->string`: las pruebas solo comparan cadenas.

**Referencias.** El ejercicio 3-7-44 hace el camino contrario, de los caracteres al número.
