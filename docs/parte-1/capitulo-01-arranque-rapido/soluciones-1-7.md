---
search: false
---

# Soluciones de la sección 1.7

Soluciones de los ejercicios de la sección «[1.7 Variables léxicas](./seccion-1-7.md)» del [capítulo 1](./index.md): los
dieciocho de la [práctica](./practica-1-7.md), primero los tres marcados con ★. Cada bloque de
solución con código tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio; la
de un ejercicio de «predecir el valor» muestra su tabla con los valores.

Casi todas las preguntas de esta sección son la misma: **a qué ligadura se refiere una aparición de
un nombre**. Se responde siempre con los mismos pasos:

1. **la aparición:** ubicar dónde está escrita, sin pensar todavía en cuándo se evalúa;
2. **hacia afuera:** recorrer las formas que la encierran, desde la más cercana, hasta encontrar
   una que ligue ese nombre: un `lambda` (sus parámetros), un `let`, un `let*` o un cuerpo con
   `define` internos; si ninguna lo liga, es la global;
3. **las expresiones de un `let`:** están afuera de su cuerpo, así que no ven sus variables; las de
   un `let*` ven las anteriores;
4. **un procedimiento:** su cuerpo ve las ligaduras del lugar donde está **escrito**, no las del
   lugar desde donde se lo llama.

## Ejercicio 1-7-01 — Quitar el azúcar de let {#ejercicio-1-7-01}

**La regla.** La sección mostró que `(let ((x e)) cuerpo)` es `((lambda (x) cuerpo) e)`: los nombres
del `let` pasan a ser los parámetros del `lambda`, el cuerpo queda igual, y las expresiones pasan a
ser los argumentos. Cada parte del ejercicio aplica esa regla a un caso distinto.

**1. Una variable.** `s` es el parámetro, `(* s s)` el cuerpo y `(+ n 1)` el argumento. Con 4, el
argumento vale 5 y el resultado es 25, igual que con el `let`.

**2. Dos variables, y su orden.** Los parámetros van en el orden de las ligaduras, y los argumentos
en el mismo orden. Si los argumentos se escriben al revés, el `lambda` se aplica igual, pero cada
nombre recibe el valor del otro:

```scheme
(define (perimetro-y-area largo ancho)
  ((lambda (perimetro area) (list perimetro area))
   (* largo ancho)
   (* 2 (+ largo ancho))))
(perimetro-y-area 5 3)
```

Da `(15 16)` en lugar de `(16 15)`: el área quedó en `perimetro`. En el `let`, cada nombre está
junto a su expresión y ese error no puede ocurrir; en el `lambda`, el orden es lo único que los
une.

**3. Un `let` dentro de otro.** Un primer intento junta las dos variables en un solo `lambda`:

```scheme
(define (precio-con-envio precio)
  ((lambda (con-iva envio) (+ con-iva envio))
   (* precio 121/100)
   (if (> con-iva 5000) 0 800)))
(precio-con-envio 1000)
```

El intérprete responde `✗ variable no definida: con-iva`. Los dos argumentos se evalúan afuera del
`lambda`, y el segundo usa `con-iva`, que solo existe adentro. Es el mismo error que da un `let` con
esas dos ligaduras, y por eso el original anida dos `let`. Cada `let` se traduce a un `lambda`, y el
`lambda` de adentro queda en el cuerpo del de afuera, donde `con-iva` ya tiene valor. El borde está
en un precio que, con el IVA sumado, da justo 5000: `(> 5000 5000)` es falso, y se paga el envío.

**4. Un procedimiento como valor.** El argumento del `lambda` de afuera es otro `lambda`, el que
duplica. Dentro del cuerpo, `doble` es un parámetro cuyo valor es un procedimiento, y
`(doble (doble x))` lo aplica dos veces: `(cuadruple 3)` es `(doble 6)`, 12.

**Lo que Verificar no ve.** Las pruebas comparan valores: los procedimientos del comentario, con su
`let`, también las pasan. Que el cuerpo no use `let` lo controla quien resuelve.

::: solucion 1-7-01
:::

El ejercicio 1-7-17 hace lo mismo con `and` y `or`.

## Ejercicio 1-7-02 — Un let que intercambia + y - {#ejercicio-1-7-02}

En el cuerpo de `(let ((+ -) (- +)) …)`, `+` es el procedimiento de restar y `-` el de sumar. Las
dos expresiones, `-` y `+`, se evalúan **afuera** del `let`, donde todavía son los primitivos: por
eso el intercambio funciona, y no deja los dos nombres ligados a lo mismo.

| Expresión | Valor | Por qué |
|---|---|---|
| `(let ((+ -) (- +)) (+ 8 3))` | `5` | `+` resta: 8 − 3 |
| `(let ((+ -) (- +)) (- 8 3))` | `11` | `-` suma: 8 + 3 |
| `(let ((+ -) (- +)) (- 10 (+ 7 2)))` | `15` | `(+ 7 2)` es 7 − 2 = 5, y `(- 10 5)` es 10 + 5 |
| `(let ((+ -) (- +)) (* (+ 4 1) (- 4 2)))` | `18` | `*` no cambió: 3 · 6 |
| `(+ (let ((+ -)) (+ 5 1)) 1)` | `5` | el `let` vale 5 − 1 = 4; el `+` de afuera es el primitivo, y suma 1 |
| `(let ((+ -) (- +)) (let ((+ -)) (- 6 (+ 2 1))))` | `9` | el `-` de la ligadura de adentro está en el cuerpo del de afuera, donde vale sumar: el `+` de adentro **suma**; el `-` sigue sumando: 6 + 3 |
| `(let ((+ -)) (let ((- +)) (- 6 (+ 2 1))))` | `5` | el `+` de la ligadura de adentro ya resta, así que el `-` de adentro **resta**, y `+` también: 6 − (2 − 1) |

Las dos últimas son la clave: la expresión de una ligadura se evalúa en el ámbito de **afuera** del
`let` al que pertenece, que puede ser el cuerpo de otro `let`. La quinta muestra el final de la
sombra: el `+` que suma 1 está fuera del cuerpo del `let`.

::: solucion 1-7-02
:::

## Ejercicio 1-7-03 — Nombrar las subexpresiones repetidas {#ejercicio-1-7-03}

**Encontrar lo que se repite.** En cada procedimiento se busca una subexpresión que aparezca dos
veces o más, igual: `(* 3 x)` en el primero, `(append p q)` en el segundo y `(* precio 121/100)`,
tres veces, en el tercero. Esa subexpresión pasa a ser la expresión de una variable del `let`, y
cada aparición se cambia por el nombre.

**Elegir el nombre.** El nombre dice qué valor guarda: `triple`, `unidas`, `con-iva`. Un nombre como
`t` o `aux` cumple con el ejercicio, pero no ayuda a leer el cuerpo.

**Sin simplificar.** `(* (+ (* 3 x) y) (- (* 3 x) y))` es una diferencia de cuadrados, y vale
9x² − y². Reemplazarla por esa fórmula daría el mismo valor, pero el ejercicio pide **nombrar**, no
transformar: el cálculo queda igual, con `triple` en lugar de `(* 3 x)`.

**¿Cambia la velocidad?** El valor no cambia, porque la Parte I no tiene efectos: calcular
`(append p q)` una vez o dos da la misma lista. Cambia el trabajo. `append` recorre su primera lista
entera, así que el original la recorre dos veces y la versión con `let`, una. En `precio-final`, la
multiplicación se hace dos veces en el original con cualquier precio (una en la condición y otra en
la rama), y una vez con el `let`. Con listas largas o cálculos caros, la diferencia se nota; aquí
importa más que el código dice una sola vez qué es el precio con IVA.

**Los bordes.** En `precio-final`, el borde es un precio con IVA de justo 10000: `(> 10000 10000)` es
falso, y no hay descuento. En `primero-y-largo`, la primera lista puede ser vacía: `(append '() q)`
es `q`.

**Lo que Verificar no ve.** Las pruebas comparan valores, y los procedimientos del comentario, sin
`let`, también las pasan. Que cada subexpresión repetida aparezca una sola vez lo controla quien
resuelve.

::: solucion 1-7-03
:::

### Otras soluciones

En lugar de un `let`, se puede escribir un **procedimiento auxiliar** cuyo parámetro reciba el valor
repetido: `suma-por-resta` recibe el triple y el `y`, y `producto-de-suma-y-resta` lo aplica a
`(* 3 x)`. Es el mismo mecanismo que el `let`, porque un `let` es un `lambda` aplicado, pero con
nombre: el auxiliar se puede probar solo y usar en otros lugares.

::: solucion 1-7-03 con-auxiliares Con procedimientos auxiliares
:::

## Ejercicio 1-7-04 — let frente a let* {#ejercicio-1-7-04}

`a` es una variable global que vale 7. `m` y `n` no están definidas afuera.

| Expresión | Valor | Por qué |
|---|---|---|
| `(let ((m 3) (n (* m 10))) (+ m n))` | error | la expresión de `n` está fuera del cuerpo: `m` no existe ahí |
| `(let* ((m 3) (n (* m 10))) (+ m n))` | `33` | `let*` liga `m` primero, y `(* m 10)` la ve: 3 + 30 |
| `(let ((a 3) (b (* a 10))) (+ a b))` | `73` | la expresión de `b` ve la `a` global, 7: `b` vale 70, y el cuerpo suma la `a` local, 3 |
| `(let* ((a 3) (b (* a 10))) (+ a b))` | `33` | la expresión de `b` ve la `a` recién ligada |
| `(let ((a 3)) (let ((b (* a 10))) (+ a b)))` | `33` | los `let` anidados que abrevia `let*` |
| `(let* ((a (+ a 1)) (a (* a 2))) a)` | `16` | la primera `a` usa la global: 8; la segunda usa la primera: 16 |

La primera y la tercera son la misma forma: con una `a` global, el `let` no da error, pero da un
resultado que sorprende. Un nombre global con el mismo nombre que una variable local esconde el
error.

::: solucion 1-7-04
:::

## Ejercicio 1-7-05 — ¿Qué x ve cada expresión? {#ejercicio-1-7-05}

La `x` global vale 3. `siguiente` tiene un parámetro `x`, que le hace sombra en su cuerpo. `por-x`
no tiene ningún parámetro `x`: su `x` es libre, y como el procedimiento está escrito en el nivel
superior, es siempre la global.

| Expresión | Valor | Por qué |
|---|---|---|
| `(siguiente 10)` | `11` | el parámetro vale 10 |
| `(por-x 10)` | `30` | la `x` de `por-x` es la global: 3 · 10 |
| `(let ((x 100)) (por-x 2))` | `6` | la `x` del `let` no está a la vista del cuerpo de `por-x`, escrito afuera |
| `(let ((x 4)) (list x (siguiente x) (por-x x)))` | `(4 5 12)` | en el cuerpo del `let`, `x` vale 4; `por-x` multiplica 4 por la global |
| `(let ((x 12)) (+ x (let ((x (/ x 4))) (* x x))))` | `21` | la `x` de adentro vale 12/4 = 3, su cuadrado es 9, y se suma a la de afuera, 12 |
| `(list x (siguiente x) (let ((x (siguiente x))) (por-x x)))` | `(3 4 12)` | la `x` del último `let` vale 4, y `por-x` la multiplica por la global |
| `(let ((x (por-x x))) (siguiente x))` | `10` | `(por-x 3)` es 9, y la `x` local vale 9 |

Tres filas distinguen el ámbito léxico del dinámico (sección 1.7, «Variables libres y ligadas»):
las que llaman a `por-x` dentro de un `let` que liga otra `x`. Con ámbito dinámico, `por-x` vería
esa `x`: la tercera daría 200; la cuarta, `(4 5 16)`; y la sexta, `(3 4 16)`. En la séptima,
`(por-x x)` es la expresión de la ligadura, que se evalúa antes de que el `let` ligue su `x`, y
daría 10 con las dos reglas. La quinta es la de
*The Scheme Programming Language* con otros números: se lee de afuera hacia adentro, y en la
expresión `(/ x 4)` la `x` es todavía la de afuera.

::: solucion 1-7-05
:::

## Ejercicio 1-7-06 — Dónde se liga cada nombre {#ejercicio-1-7-06}

Para cada aparición se recorre el programa desde ella hacia afuera, hasta la primera ligadura de
ese nombre:

| Aparición | Ligadura | Por qué |
|---|---|---|
| 1, `x` en `(* 2 x)` | b | está en el cuerpo de `doble-mas`; el `let` liga `y`, no `x` |
| 2, `y` en `(+ y x)` | c | el cuerpo del `let` está en el ámbito de su `y` |
| 3, `x` en `(+ y x)` | b | igual que la 1 |
| 4, `x` en `(+ x y)` | e | el parámetro del `lambda` hace sombra a la global |
| 5, `y` en `(+ x y)` | d | el `lambda` no liga `y`: la busca afuera, en `suma-con` |
| 6, `x` en `(* x 10)` | g | el `lambda` de adentro hace sombra al parámetro de `anidado` |
| 7, `x` en `(+ x 1)` | f | es el argumento del `lambda`, afuera de su cuerpo |
| 8, `x` en `(+ x …)` | a | `cuenta-final` no tiene parámetros |
| 9, `x` en `(suma-con x)` | a | igual que la 8 |
| 10, `x` en `(y x)` | a | la expresión de una ligadura del `let` está afuera de su cuerpo |
| 11, `y` en `(doble-mas y)` | h | el cuerpo del `let` está en el ámbito de su `y` |

Las apariciones 6 y 7 están en la misma expresión, `((lambda (x) (* x 10)) (+ x 1))`, que
tiene dos `x`: una sola está en el cuerpo del `lambda`. La 5 es una variable **libre** del
`lambda`: su valor viene de `suma-con`, que la liga.

Los valores salen de las ligaduras:

- `(anidado 4)`: la `x` de `anidado` vale 4, el argumento `(+ x 1)` vale 5, y el `lambda` lo
  multiplica por 10: 50.
- `(cuenta-final)`: `(suma-con 5)` devuelve el procedimiento que suma 5, que aplicado a 1 da 6; más
  la global, 11.
- `(con-y)`: la `y` del `let` vale la global, 5; `(doble-mas 5)` es 10 + 5, 15.

::: solucion 1-7-06
:::

## Ejercicio 1-7-07 — Trazas con nombres locales {#ejercicio-1-7-07}

**A. Un `let`.** Primero se evalúan las expresiones de las ligaduras: `(+ 2 3)` pasa a 5, y 4 ya es
un valor. Después, el `let` se reemplaza por su cuerpo, con cada variable cambiada por su valor, como
en la aplicación de un `lambda`. El resto es aritmética:

```text
(let ((a (+ 2 3)) (b 4)) (* a (- a b)))
⇒ (let ((a 5) (b 4)) (* a (- a b)))
⇒ (* 5 (- 5 4))
⇒ (* 5 1)
⇒ 5
```

**B. Un `define` interno.** Al aplicar `diferencia-de-cuadrados`, el cuerpo se escribe con 5 y 3 en
lugar de `a` y `b`. El enunciado deja escribir `cuadrado` como si fuera global, porque el `define`
interno solo agrega ese nombre. Las dos aplicaciones de `cuadrado` se resuelven de izquierda a
derecha, cada una en dos pasos:

```text
(diferencia-de-cuadrados 5 3)
⇒ (- (cuadrado 5) (cuadrado 3))
⇒ (- (* 5 5) (cuadrado 3))
⇒ (- 25 (cuadrado 3))
⇒ (- 25 (* 3 3))
⇒ (- 25 9)
⇒ 16
```

**C. Un `let*`.** El segundo paso ya está dado: el `let*` se escribe como dos `let` anidados. El de
afuera liga `a` a 2, que ya es un valor, y se reemplaza por su cuerpo, el `let` de adentro, con 2 en
lugar de `a`. Ahí, `(* 2 2)` es la expresión de `b`:

```text
(let ((a 2)) (let ((b (* a a))) (+ a b)))
⇒ (let ((b (* 2 2))) (+ 2 b))
⇒ (let ((b 4)) (+ 2 b))
⇒ (+ 2 4)
⇒ 6
```

El enunciado fija el orden de izquierda a derecha porque R5RS no lo fija (sección 1.4); con otro
orden, las trazas serían otras, igual de correctas.

::: solucion 1-7-07
:::

## Ejercicio 1-7-08 — El máximo de dos con let {#ejercicio-1-7-08}

**Ejemplos primero.** Un negocio vendió 1000 y gastó 400, y gana 600; otro vendió 900 y gastó 600,
y gana 300. La mayor ganancia es 600. Si los dos pierden, la mayor es la pérdida menor: −50 es más
que −200.

**Un primer intento** nombra las ganancias, pero compara otra cosa:

```scheme
(define (mayor-ganancia ventas-1 gastos-1 ventas-2 gastos-2)
  (let ((ganancia-1 (- ventas-1 gastos-1))
        (ganancia-2 (- ventas-2 gastos-2)))
    (if (> ventas-1 ventas-2)
        ganancia-1
        ganancia-2)))
(mayor-ganancia 1000 400 900 600)
(mayor-ganancia 5000 4900 300 50)
```

Con el primer ejemplo da 600, y parece correcto. Con el segundo da 100: el primer negocio vende
más, pero gana 100, y el segundo gana 250. La condición tiene que comparar lo mismo que se devuelve,
y para eso están los nombres del `let`: `(> ganancia-1 ganancia-2)`.

**Los bordes.** Con dos ganancias iguales, las dos ramas devuelven el mismo número, así que no
importa cuál se elige.

**Lo que Verificar no ve.** Una versión sin `let`, que escriba cada resta dos veces, también pasa
las pruebas. Que las ganancias tengan nombre lo controla quien resuelve.

::: solucion 1-7-08
:::

### Otras soluciones

`max` devuelve el mayor de sus argumentos, y el cuerpo del `let` puede ser
`(max ganancia-1 ganancia-2)`. El `let` sigue sirviendo: dice qué son los dos números.

## Ejercicio 1-7-09 — Áreas de rombo, trapecio y triángulo {#ejercicio-1-7-09}

**Las fórmulas.** El área de un rombo es el producto de sus diagonales dividido por 2; la de un
trapecio, el promedio de las bases por la altura; la de un triángulo, la de Herón, con el
semiperímetro s.

**Rombo y trapecio.** No repiten ninguna subexpresión, y no necesitan nombres locales: con
diagonales 6 y 4, `(/ (* 6 4) 2)` vale 12; con bases 8 y 4 y altura 3, `(* (/ (+ 8 4) 2) 3)` vale 18.
Un trapecio de bases iguales es un rectángulo, y la fórmula da base por altura.

**Triángulo.** Es `area-2` del ejemplo de Herón: el `let` liga `s` a `(/ (+ a b c) 2)`, y el cuerpo
es la fórmula. Con lados 3, 4 y 5, s vale 6 y el producto 6 · 3 · 2 · 1 = 36, cuya raíz es 6.0.

**Exactos e inexactos.** Con datos exactos, el rombo y el trapecio dan resultados exactos, `12` o
`5/2`; con un dato decimal, inexactos. El triángulo siempre es inexacto, por `sqrt`. Las pruebas
usan `probar-aprox`, que acepta los dos.

**Ambigüedades.** Tres lados no siempre forman un triángulo: con 1, 2 y 4, uno de los factores es
negativo, y la raíz de un negativo no es real. El sitio responde `+nan.0`, y DrRacket un complejo,
`0.0+2.5617376914898995i`. Con 1, 2 y 3, el triángulo es **degenerado** (los tres vértices están en
una recta), y el área es 0. El enunciado supone lados válidos.

**Lo que Verificar no ve.** Las pruebas comparan valores: un `area-triangulo` que escriba el
semiperímetro cuatro veces, como `area-1` del ejemplo de Herón, también las pasa. Que `s` esté en
un `let` lo controla quien resuelve.

::: solucion 1-7-09
:::

## Ejercicio 1-7-10 — Ámbito y definiciones locales {#ejercicio-1-7-10}

| Expresión | Valor | Por qué |
|---|---|---|
| `(let ((tasa-de-crecimiento 13/10)) (crecido 10))` | `11` | `crecido` está escrito en el nivel superior, y usa la tasa global, 11/10 |
| `(crecido-local 10)` | `13` | la tasa de 13/10 está escrita dentro del cuerpo |
| `(let ((w 2) (z 6)) (+ w y z))` | `13` | 2 + 5 + 6: `y` es la global |
| `(suma-con-locales 8 3)` | `11` | el `let` le hace sombra al parámetro `w`: 2 + 3 + 6 |
| `(suma-con-locales y w)` | `9` | los argumentos son las globales, 5 y 1, así que el parámetro `y` vale 1: 2 + 1 + 6 |
| `(let ((w 2) (y w)) (+ w y))` | `3` | la expresión de `y` ve la `w` global, 1 |
| `(let* ((w 2) (y w)) (+ w y))` | `4` | la expresión de `y` ve la `w` que vale 2 |
| `(dos-veces 20)` | `220` | `sumado` usa la `y` interna, 100: 20 + 100 + 100 |
| `(let ((u 30) (y 31)) (define (sumado u) (* u y)) (sumado 20))` | `620` | el parámetro `u` le hace sombra a la `u` del `let`; `y` es la del `let`: 20 · 31 |
| `(sumado 20)` | error | ninguno de los `sumado` es global |

Las dos primeras filas son el ejercicio de la tasa de crecimiento del laboratorio: la pregunta es si
una tasa ligada **alrededor de la llamada** cambia el resultado, y la respuesta es que no; solo
cuenta la que rodea al **texto** del procedimiento. En `dos-veces`, `sumado` usa `y` antes de que
esté escrita su definición: no es un problema, porque el cuerpo de `sumado` se evalúa al aplicarlo,
y entonces `y` ya vale 100. El laboratorio usa `local`, de *How to Design Programs*; aquí se escribe
con `let`, `let*` y `define` interno.

::: solucion 1-7-10
:::

## Ejercicio 1-7-11 — Un nombre en su propia definición {#ejercicio-1-7-11}

| Expresión | Valor | Por qué |
|---|---|---|
| `(let ((total (+ total 1))) total)` | error | la expresión `(+ total 1)` está fuera del cuerpo, y no hay `total` global |
| `(let ((precio (* precio 2))) precio)` | `200` | la expresión ve el `precio` global, 100 |
| `(let* ((precio (* precio 2)) (precio (+ precio 1))) precio)` | `201` | la primera ve la global; la segunda, la primera |
| `(siguiente-de 4)` | `5` | la expresión del `let` ve el parámetro `n`, 4; el cuerpo, la `n` nueva |
| `(mismo)` | procedimiento | el cuerpo de `mismo` es el nombre `mismo`, que vale el propio procedimiento |
| `(procedure? ((mismo)))` | `#t` | `(mismo)` vale `mismo`, y aplicarlo otra vez también |
| `(con-propio-nombre)` | error | la expresión de `y` usa el valor de `y`, que todavía no tiene |
| `(define lista (cons 1 lista))` | error | la expresión `(cons 1 lista)` se evalúa antes de que `lista` exista |

Las cuatro primeras siguen la regla del `let`: la expresión de una ligadura ve lo de afuera. Con un
nombre global, eso es un valor (filas 2 y 3); sin él, un error (fila 1). La quinta y la sexta
muestran por qué un procedimiento **sí** puede usar su propio nombre: el cuerpo no se evalúa al
definirlo, sino al aplicarlo, y para entonces el nombre ya está ligado. La sección 1.8 usa eso para
la recursión.

Las dos últimas usan el **valor** del nombre mientras se lo define, y dan error en las dos
implementaciones que usa el curso, con mensajes parecidos. Con `(con-propio-nombre)`, el sitio
responde `✗ variable no inicializada: y`, y DrRacket, `y: undefined; cannot use before
initialization`: dentro del cuerpo, `y` ya es una variable local, pero todavía sin valor. Con la
definición global, el sitio responde `✗ variable no definida: lista`, y DrRacket,
`lista: undefined; cannot reference an identifier before its definition`: `define` evalúa primero
la expresión, y recién después crea la variable. La pregunta 8 es la del ejercicio de *How to
Design Programs*; si el mismo bloque ya hubiera definido otra `lista`, la expresión usaría esa, y
no habría error.

::: solucion 1-7-11
:::

## Ejercicio 1-7-12 — Renombrar para no sombrear {#ejercicio-1-7-12}

**Qué hay que renombrar.** En cada procedimiento, la variable de adentro tiene el mismo nombre que
una de afuera. Basta con cambiar el nombre de la de adentro: en su ligadura y en **todas** sus
apariciones dentro de su ámbito, y en ninguna otra.

**1.** La `x` de afuera es el doble de `n`, y la de adentro, el siguiente del doble: un impar. Un
primer intento cambia el nombre en la ligadura de adentro, pero olvida el cuerpo:

```scheme
(define (cuadrado-del-impar n)
  (let ((x (* n 2)))
    (let ((impar (+ x 1)))
      (* x x))))
(cuadrado-del-impar 3)
```

Da 36 en lugar de 49: las `x` del cuerpo, que antes eran la de adentro, ahora son la de afuera, y
el procedimiento eleva al cuadrado el doble. Con `(* impar impar)` vuelve a dar 49. La `x` de
`(+ x 1)` no cambia: era la de afuera también antes. Si además se renombra la de afuera, `doble`,
cada nombre dice qué valor guarda.

**2.** El `let` de adentro intercambia: su `x` vale la `y` de afuera, y su `y`, la `x` de afuera. Las
expresiones `y` y `x` de las ligaduras están fuera del cuerpo de adentro, así que se refieren a las
de afuera, y no cambian. Solo cambian los nombres de las ligaduras de adentro y sus apariciones en
el cuerpo: `nueva-x` y `nueva-y`.

**3.** La `x` de adentro vale diez veces la de afuera, y solo se usa en el cuerpo de su `let`. La `x`
que se suma después ya está fuera de ese `let`, y es la de afuera: no se renombra.

**Lo que Verificar no ve.** Las pruebas comparan valores, y los procedimientos del comentario, con
las sombras, también las pasan. Que ninguna variable quede sombreada lo controla quien resuelve.

::: solucion 1-7-12
:::

## Ejercicio 1-7-13 — Una variable libre en el auxiliar {#ejercicio-1-7-13}

**Parte A.** En el cuerpo de `relevante?`, `meses` es libre: `relevante?` no tiene ningún parámetro
con ese nombre. `relevante?` está escrito en el nivel superior, así que `meses` se busca entre las
globales, y no hay ninguna. Que `lluvia-si-relevante` tenga un parámetro `meses` no importa: ese
parámetro solo existe en el cuerpo de `lluvia-si-relevante`. El intérprete responde
`✗ variable no definida: meses`: se responde `error`.

**Parte B.** Con `(define meses '(enero))`, la `meses` libre de `relevante?` es esa global. El mes
del registro, mayo, no está en `(enero)`, así que `relevante?` da `#f` y el resultado es 0. El
argumento `'(mayo junio)` sigue sin importar.

Con ámbito dinámico, las dos respuestas serían 10: `relevante?` vería el parámetro de quien la
llama. El examen original estaba escrito en Common Lisp, y la parte B daba el valor global con
`setf`; aquí es un `define`.

**Parte C.** El auxiliar necesita la lista de meses, y la manera de dársela es la de siempre: como
argumento. `relevante?` recibe `meses` como parámetro, y `lluvia-si-relevante` se la pasa. Así, lo
que usa cada procedimiento está a la vista en su lista de parámetros. `relevante?` devuelve lo que
devuelve `memq`: la cola de la lista o `#f`, que sirve como condición del `if` (sección 1.6).

Otra solución es escribir `relevante?` como definición interna de `lluvia-si-relevante`: entonces
su `meses` libre sería el parámetro del procedimiento que la contiene, como `tasa` en
`precios-con-iva`. Esa versión no deja usar `relevante?` desde afuera.

::: solucion 1-7-13
:::

## Ejercicio 1-7-14 — Un rombo dado por sus vértices {#ejercicio-1-7-14}

**Ejemplos primero.** El rombo de vértices (0, 2), (3, 0), (0, −2) y (−3, 0) tiene una diagonal
vertical de 4 y una horizontal de 6, y su área es 6 · 4 / 2 = 12.

**Las partes.** El área es la del ejercicio 1-7-09: el producto de las diagonales sobre 2. Cada
diagonal es la distancia entre dos vértices opuestos, y la distancia entre dos puntos es la del
ejercicio 1-5-03. `distancia` se escribe aparte, y el `let` nombra los dos largos.

**Cuáles son opuestos.** Los vértices llegan en el orden del borde, así que el opuesto del primero
es el tercero, y el del segundo, el cuarto. Un primer intento toma vértices seguidos:

```scheme
(define (distancia p q)
  (let ((dx (- (car q) (car p)))
        (dy (- (cdr q) (cdr p))))
    (sqrt (+ (* dx dx) (* dy dy)))))
(define (area-rombo-por-vertices p1 p2 p3 p4)
  (let ((diagonal-1 (distancia p1 p2))
        (diagonal-2 (distancia p3 p4)))
    (/ (* diagonal-1 diagonal-2) 2)))
(area-rombo-por-vertices '(0 . 0) '(1 . 0) '(1 . 1) '(0 . 1))
```

Con el cuadrado de lado 1 da 0.5 en lugar de 1: multiplica dos lados, no dos diagonales. Con
`(distancia p1 p3)` y `(distancia p2 p4)` da 1.

**Ambigüedades.** Si los vértices no llegan en el orden del borde, las «diagonales» son lados, y el
resultado es otro. Empezar por otro vértice no cambia nada, siempre que el orden sea el del borde.

**Lo que Verificar no ve.** Las pruebas comparan valores: una versión sin `let`, que escriba
`(distancia p1 p3)` y `(distancia p2 p4)` dentro del producto, también las pasa. Que las
diagonales tengan nombre lo controla quien resuelve.

::: solucion 1-7-14
:::

## Ejercicio 1-7-15 — Distancia de un punto a una recta {#ejercicio-1-7-15}

**Parte A.** La fórmula tiene un numerador, el valor absoluto de `a·x + b·y + c`, y un denominador,
la raíz de `a² + b²`. Un primer intento olvida el valor absoluto:

```scheme
(define (distancia-a-recta a b c punto)
  (/ (+ (* a (car punto)) (* b (cdr punto)) c)
     (sqrt (+ (* a a) (* b b)))))
(distancia-a-recta 3 4 -5 '(0 . 0))
(distancia-a-recta 0 1 0 '(7 . -3))
```

Da −1.0 y −3.0: el signo dice de qué lado de la recta está el punto, pero una distancia no es
negativa. Con `abs` en el numerador, 1.0 y 3.0.

**Parte B.** Con los dos puntos se calculan los coeficientes, y el `let` los nombra para pasarlos a
`distancia-a-recta`. Las fórmulas salen de pedir que la recta pase por `p` y por `q`: con
a = y_q − y_p y b = x_p − x_q, c = x_q·y_p − x_p·y_q. Para la recta que pasa por (0, 3) y (4, 3)
son a = 0, b = −4 y c = 12, la recta −4y + 12 = 0, que es y = 3. El punto (1, 7) está a 4 de ella.

**Ambigüedades.** Si `p` y `q` son el mismo punto, a y b valen 0, el denominador es 0, y no hay
recta: el enunciado pide dos puntos distintos. Los resultados son inexactos, por `sqrt`, y las
pruebas usan `probar-aprox`.

**Lo que Verificar no ve.** Las pruebas de la parte B comparan valores: una versión que no nombre
los coeficientes, o que no use `distancia-a-recta` y escriba la fórmula otra vez, también las pasa.
Que la parte B tenga el `let` y reutilice la parte A lo controla quien resuelve.

::: solucion 1-7-15
:::

## Ejercicio 1-7-16 — Comparar precios con let* {#ejercicio-1-7-16}

**Ejemplos primero.** Yerba a 3200 y café a 4100: el café es el caro, por 900. Café a 4100 y yerba a
3200 da la misma frase: el orden de los argumentos no cambia cuál es el caro.

**Cada ligadura.**

- `diferencia` es el primer precio menos el segundo: positiva si el primero es más caro, negativa
  si es más barato, y 0 si cuestan lo mismo.
- `caro` es el primer artículo si la diferencia es positiva, y el segundo si no.
- `barato` es el otro.
- `cuanto` es la diferencia sin signo, `(abs diferencia)`.

**Por qué `let*`.** `caro`, `barato` y `cuanto` usan `diferencia`. Con un `let`, sus expresiones no
la verían:

```scheme
(define (comparacion articulo-1 precio-1 articulo-2 precio-2)
  (let ((diferencia (- precio-1 precio-2))
        (caro (if (> diferencia 0) articulo-1 articulo-2))
        (barato (if (> diferencia 0) articulo-2 articulo-1))
        (cuanto (abs diferencia)))
    (if (= diferencia 0)
        (list articulo-1 'y articulo-2 'cuestan 'lo 'mismo)
        (list caro 'cuesta cuanto 'mas 'que barato))))
(comparacion 'yerba 3200 'cafe 4100)
```

El intérprete responde `✗ variable no definida: diferencia`. Con `let*`, cada expresión ve las
anteriores.

**Los bordes.** Con precios iguales, `caro` y `barato` valen algo, pero el `if` del cuerpo no los
usa. Con decimales, la diferencia es inexacta: 1500.5 − 1200 es 300.5.

El original arma una oración con las palabras de los artículos; aquí la frase es una lista de
símbolos y números, que la Parte I puede construir sin cadenas.

::: solucion 1-7-16
:::

## Ejercicio 1-7-17 — Expandir and, or y let {#ejercicio-1-7-17}

**Las reglas.** Cada forma se reescribe con otras más simples:

- `(let ((x e)) cuerpo)` es `((lambda (x) cuerpo) e)`;
- `(and a b)` es `(if a b #f)`: si `a` es falso, el `and` vale `#f`; si no, vale `b`;
- `(or a b)` vale `a` si `a` es verdadero, y `b` si no. Como `a` hay que usarlo dos veces, en la
  condición y como valor, se nombra con un `let`: `(let ((t a)) (if t t b))`, y el `let` pasa a ser
  un `lambda`.

**1.** El `let` pasa a ser un `lambda` con el parámetro `desde-tres`, aplicado a `(memv 3 numeros)`.
Su cuerpo, `(and desde-tres (memv 5 desde-tres))`, pasa a ser
`(if desde-tres (memv 5 desde-tres) #f)`.

**2.** Se nombra el valor de `(memv x '(1 2 3))` y se pregunta por él. El nombre del parámetro
importa. Un primer intento lo llama `x`:

```scheme
(define (cola-o-unitaria x)
  ((lambda (x)
     (if x x (list x)))
   (memv x '(1 2 3))))
(cola-o-unitaria 2)
(cola-o-unitaria 7)
```

Con 2 da `(2 3)`, pero con 7 da `(#f)` en lugar de `(7)`. El `(list x)` del `or` original se refería
al parámetro de `cola-o-unitaria`; en la expansión, queda dentro del `lambda`, y su `x` es la nueva,
que vale `#f`. El parámetro del `lambda` **capturó** un nombre que no era suyo. El nombre tiene que
ser uno que el `or` no use: `encontrada`. La sección 6.4 vuelve sobre la captura, al sustituir
variables en el cálculo lambda.

**¿Por qué no `(if (memv x '(1 2 3)) (memv x '(1 2 3)) (list x))`?** Da los mismos valores, pero
evalúa la búsqueda dos veces. Sin efectos, solo cuesta tiempo; con efectos, como en la Parte II,
cambiaría el resultado. La expansión con `lambda` la evalúa una vez.

**Lo que Verificar no ve.** Las pruebas comparan valores: los procedimientos del comentario, con
`let`, `and` y `or`, también las pasan. Que el cuerpo use solo `lambda` e `if` lo controla quien
resuelve.

::: solucion 1-7-17
:::

## Ejercicio 1-7-18 — Veintiséis expresiones de repaso {#ejercicio-1-7-18}

`frase` vale `(hoy (no me) quiero salir de ((casa)) temprano)`: siete elementos, de los que el
segundo es la lista `(no me)` y el sexto, `((casa))`.

| Expresión | Valor | Por qué |
|---|---|---|
| `(list '(frase))` | `((frase))` | `'(frase)` es una lista con el símbolo, no con el valor de `frase` |
| `(length frase)` | `7` | las sublistas cuentan como un elemento |
| `(truncate (/ (length frase) 2))` | `3` | 7/2 truncado |
| `(remainder (/ 7 2))` | error | `remainder` recibe dos argumentos |
| `(max '(3 -8 5))` | error | `max` recibe números, no una lista (sección 1.5, `apply`) |
| `(expt 10 2)` | `100` | |
| `(/)` | error | `/` necesita al menos un argumento, a diferencia de `+` y `*` |
| `(cadr frase)` | `(no me)` | el segundo elemento |
| `(cdr '(1 2))` | `(2)` | el `cdr` de una lista es una lista |
| `(mitad frase)` | error | `mitad` no está definido |
| `(list-ref frase 5)` | `((casa))` | las posiciones empiezan en 0 |
| `(memv 'de frase)` | `(de ((casa)) temprano)` | la cola desde `de` (sección 1.6) |
| `(member (list (list 'casa)) frase)` | `(((casa)) temprano)` | `(list (list 'casa))` es `((casa))`, y `member` compara con `equal?` |
| `(cadadr frase)` | `me` | el `car` del `cdr` de `(no me)` |
| `(list-tail frase 5)` | `(((casa)) temprano)` | la lista sin sus cinco primeros elementos |
| `(list-tail frase 8)` | error | la lista tiene siete elementos |
| `(length (cadr frase))` | `2` | el largo de `(no me)` |
| `(cons '(1 (2)) '((3)))` | `((1 (2)) (3))` | el primero pasa a ser el `car` |
| `(list '(1 (2)) '((3)))` | `((1 (2)) ((3)))` | una lista de dos elementos |
| `(append '(1 (2)) '((3)))` | `(1 (2) (3))` | los elementos de las dos, en una lista |
| `(if (> 2 5) (+2 5) (* 2 5))` | `10` | `(+2 5)` aplicaría el número 2, pero la condición es falsa y esa rama no se evalúa |
| `(and (> 2 5) (+ 2 5) (* 2 5))` | `#f` | el primero ya es falso |
| `(or (> 2 5) (+ 2 5) (* 2 5))` | `7` | el primer valor verdadero |
| `(cond (> 2 5) (+ 2 5) (* 2 5))` | `5` | cada lista es una cláusula: la primera tiene la condición `>`, un procedimiento, que cuenta como verdadero, y vale su última expresión, 5 |
| `(let* ((frase 'palabra) (palabra 'frase)) (list frase palabra))` | `(palabra frase)` | los valores son símbolos citados: nada se busca |
| `(let ((frase 'palabra) (palabra frase)) (list frase (length palabra)))` | `(palabra 7)` | la expresión de `palabra` ve la `frase` global |

Tres filas tienen una trampa. En la 21, `+2` se lee como el número 2, no como `+` y 2: sin el
espacio, la combinación aplica un número, y daría `✗ no es un procedimiento: 2` si se evaluara. En
la 24, el `cond` parece una comparación, pero sus cláusulas son `(> 2 5)`, `(+ 2 5)` y `(* 2 5)`.
Una cláusula con dos expresiones después de su condición es un `begin` implícito, que el código de
la Parte I no usa: la fila está marcada en el archivo del ejercicio como contraejemplo, y queda
fuera de las revisiones de `make pureza` y `make parte-1`.
En la 26, el `let` y el `let*` darían distinto: con `let*`, `palabra` valdría el símbolo `palabra`,
y su `length` sería un error.

El examen original usaba procedimientos de Common Lisp que R5RS no tiene (`subseq`, `position`,
`remove`, `count`, `second`, `rest`); se cambiaron por `list-tail`, `memv`, `cadr` y `cdr`, o por
otras preguntas. También se quitó la pregunta de `reverse`, que sí es de R5RS, porque llega en la
sección 1.8.

::: solucion 1-7-18
:::
