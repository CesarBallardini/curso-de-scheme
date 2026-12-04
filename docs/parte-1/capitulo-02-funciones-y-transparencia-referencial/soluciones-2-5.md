---
search: false
---

# Soluciones de la sección 2.5

Soluciones de los ejercicios de la sección «[2.5 Definir funciones](./seccion-2-5.md)» del
[capítulo 2](./index.md): los dos ★ del texto y los de su [práctica](./practica-2-5.md), en el
mismo orden. Cada solución empieza por llamadas concretas, nombra los casos según la forma del
dato, crece de a un paso, con la versión que falla cuando la hay, y termina con lo que Verificar no
puede comprobar y con otras soluciones.

## Ejercicio 2-5-01 — Conjunción e implicación por enumeración {#ejercicio-2-5-01}

**Las filas.** Una función de dos booleanos tiene cuatro filas: `(#t #t)`, `(#t #f)`, `(#f #t)` y
`(#f #f)`. Definirla por enumeración es copiar su tabla, una cláusula por fila. La de la
conjunción tiene un solo `#t`, en la primera fila; la de la implicación tiene un solo `#f`, en la
segunda: «si llueve, me mojo» solo es falsa cuando llueve y no me mojo.

**Cómo se compara una fila.** Como en el ejemplo de `o`, se arma la lista `(list p q)` y se la
compara con cada fila escrita como dato. Con `equal?`, porque dos listas armadas por separado no
son el mismo objeto, aunque tengan los mismos elementos (sección 1.4). El `let` le da un nombre,
`fila`, para no armarla cuatro veces.

::: solucion 2-5-01
:::

**Fuera de la tabla.** Las dos funciones están definidas solo para booleanos. Si falta una fila, la
función queda parcial sin querer: con solo las dos primeras filas de `y`, `(y #f #f)` no encuentra
cláusula, y su valor no está especificado.

```scheme
(define (y-tabla p q)
  (let ((fila (list p q)))
    (cond ((equal? fila '(#t #t)) #t)
          ((equal? fila '(#t #f)) #f))))

(list (y-tabla #t #t) (y-tabla #t #f))
```

La lista vale `(#t #f)`: las filas que están responden bien, y la prueba de `(y #f #f)` es la que
avisa que falta una.

**Lo que Verificar no ve.** El enunciado pide `implica` sin `and`, `or` ni `not`; Verificar compara
valores, así que una versión por composición también pasa. Las pruebas cubren las cuatro filas de
cada tabla: una función de dos booleanos queda determinada por ellas, y ninguna versión que las pase
puede ser otra función sobre booleanos.

### Otras soluciones

**Por casos.** Mirando la tabla por la primera columna: si `p` es verdadero, la conjunción vale lo
que valga `q`; si es falso, vale `#f`. La implicación es igual, salvo que con `p` falso vale `#t`.
Dos `if` de una línea:

::: solucion 2-5-01 por-casos Por casos
:::

Esta versión acepta cualquier valor, no solo booleanos, porque `if` trata como verdadero a todo lo
que no es `#f` (sección 1.2):

```scheme
(define (y p q) (if p q #f))
(define (implica p q) (if p q #t))

(list (y 3 'sol) (implica 'no-es-booleano #f) (y #f 5))
```

La lista vale `(sol #f #f)`: `(y 3 'sol)` devuelve `sol`, como el `and` de Scheme. La firma dice
`booleano booleano -> booleano`, y fuera de ella cada versión hace otra cosa; dentro, las tres son
la misma función.

**Por composición**, con las conectivas de Scheme: la conjunción por De Morgan, como en el ejemplo,
y la implicación como «no `p`, o `q`».

::: solucion 2-5-01 por-composicion Por composición
:::

## Ejercicio 2-5-02 — ¿Es primo? {#ejercicio-2-5-02}

**Llamadas.** `(menor-divisor 91)` es 7 (91 = 7 · 13), `(menor-divisor 100)` es 2, y
`(menor-divisor 49)` es 7. Con un primo, `(menor-divisor 97)` es el propio 97.

**Estructura.** Se prueban los candidatos 2, 3, 4… en orden. Con el candidato `d`: si `d` divide a
`n`, es la respuesta; si no, se sigue con `d + 1`. Se puede parar antes de llegar a `n`: si `n` tiene
un divisor mayor que su raíz, también tiene uno menor, su cociente, así que alcanza con llegar a
`d · d > n`; ahí el menor divisor es `n` mismo. Con 97, la búsqueda prueba de 2 a 9 y para en 10,
porque 100 > 97: nueve divisiones en lugar de noventa y cinco.

**Un primer intento** para parar con `>=`:

```scheme
(define (menor-divisor n)
  (let buscar ((d 2))
    (cond ((>= (* d d) n) n)
          ((= (remainder n d) 0) d)
          (else (buscar (+ d 1))))))

(list (menor-divisor 9) (menor-divisor 4) (menor-divisor 91))
```

Da `(9 4 7)`: con 9, el candidato 3 cumple `3 · 3 >= 9` y se devuelve `n` antes de probar si 3
divide. La parada tiene que ser estricta, `>`, para que un divisor igual a la raíz se pruebe. Por
eso las pruebas incluyen cuadrados de primos: 49, 121, 10201 (101²) y 1018081 (1009²).

**`primo?`, por composición.** Un número es primo si es mayor que 1 y su menor divisor es él mismo.
El `and` corta antes de llamar a `menor-divisor` con 0 o con 1, para los que la búsqueda no está
definida: `(menor-divisor 1)` devuelve 1, porque `2 · 2 > 1`, y sin el `and` el 1 pasaría por
primo. Esta es la manera de definir de la sección: `primo?` no busca nada, y usa una función que ya
busca.

::: solucion 2-5-02
:::

**Lo que Verificar no ve.** La cantidad de divisiones. Una versión que prueba todos los candidatos
hasta `n` da los mismos valores, más despacio: con 1000003, un millón de divisiones en lugar de mil.

### Otras soluciones

Con un procedimiento auxiliar en el nivel superior, `divisor-desde`, que recibe el candidato como
parámetro, en lugar de un `let` con nombre. Es lo mismo escrito sin el `let`, y el auxiliar se
puede probar solo: `(divisor-desde 91 5)` busca desde 5 y vale 7.

::: solucion 2-5-02 con-auxiliar Con un auxiliar
:::

## Ejercicio 2-5-03 — Mínimo de tres {#ejercicio-2-5-03}

**Llamadas.** `(menor 7 3)` es 3, `(menor 3 7)` también, y `(menor 5 5)` es 5: con dos iguales,
cualquiera de los dos. `(menor-de-tres 4 9 2)` es 2.

**`menor`, por casos.** Dos casos: `a` es menor que `b`, o no lo es. En el segundo, `b` es el menor
o es igual a `a`, y en los dos casos se puede devolver `b`.

**`menor-de-tres`, por composición.** El menor de tres es el menor entre `a` y el menor de los otros
dos: `(menor a (menor b c))`. No hace falta pensar ningún caso nuevo: los casos ya están dentro de
`menor`.

::: solucion 2-5-03
:::

**Un intento con `if` anidados, que falla.** Sin `menor`, hay que comparar a mano, y es fácil
olvidar una comparación:

```scheme
(define (menor-de-tres a b c)
  (if (< a b) a (if (< b c) b c)))

(list (menor-de-tres 4 9 2) (menor-de-tres 2 9 1))
```

La lista vale `(4 2)`, y debería ser `(2 1)`: cuando `a` es menor que `b`, la función devuelve `a`
sin compararlo con `c`. La versión correcta, en «Otras soluciones», necesita dos `if` en cada rama.
La composición no puede olvidar ese caso, porque cada `menor` compara los dos que recibe.

**Lo que Verificar no ve.** Si `menor-de-tres` usa `menor`. Las pruebas ponen el menor en cada una
de las tres posiciones, con iguales y con racionales, así que las tres versiones de abajo pasan, y
la que falla, no.

### Otras soluciones

Con `if` anidados: cuatro comparaciones posibles, de las que cada llamada hace dos.

::: solucion 2-5-03 con-if-anidados Con if anidados
:::

Con `min`, la primitiva de R5RS, que recibe cualquier cantidad de argumentos:

::: solucion 2-5-03 con-min Con min
:::

## Ejercicio 2-5-04 — Reutilizar una función {#ejercicio-2-5-04}

**`hace-frio?`.** 41 °F son 5 °C, así que `(hace-frio? 41)` es `#t`; 77 °F son 25 °C, `#f`. La
función no vuelve a escribir la fórmula de la conversión: llama a `celsius` y compara el resultado
con 10. La cuenta queda en un solo lugar, y si estuviera mal, se corrige una vez.

El error que se evita es comparar sin convertir:

```scheme
(define (hace-frio-mal? f) (< f 10))

(list (hace-frio-mal? 41) (hace-frio-mal? 5))
```

La lista vale `(#f #t)`: compara grados Fahrenheit con un umbral en grados Celsius. La firma de las
dos es `numero -> numero`, y no lo puede avisar: la unidad no es parte del tipo. Por eso el
argumento se llama `f`, y la función que lo convierte, `celsius`.

**`peso-de-la-tarea`, por casos y por composición.** Dos casos, según `k`: la primera tarea, o
cualquier otra. Cada caso llama a la función del ejercicio 1-5-35 que ya calcula ese peso. Con 5
tareas y la primera valiendo el doble, `(peso-de-los-otros 5 2)` es 100/6 = 50/3, y la primera vale
100/3.

::: solucion 2-5-04
:::

**Ambigüedades.** «Por debajo de 10 °C» deja 10 afuera: 50 °F no es frío, y hay una prueba para ese
borde. `peso-de-la-tarea` no comprueba que `k` esté entre 1 y `n`: `(peso-de-la-tarea 9 5 2)` vale
50/3, el peso de una tarea que no existe. Esa condición es una precondición, de las que escribe el
contrato de la sección 2.8.

## Ejercicio 2-5-05 — Año bisiesto {#ejercicio-2-5-05}

**Llamadas.** 2024 es bisiesto (múltiplo de 4); 2026 no; 1900 no (múltiplo de 100, no de 400); 2000
sí (múltiplo de 400).

**Un primer intento**, que lee la regla hasta la mitad:

```scheme
(define (multiplo? a b) (= (remainder a b) 0))
(define (bisiesto-mal? anio)
  (and (multiplo? anio 4) (not (multiplo? anio 100))))

(list (bisiesto-mal? 2024) (bisiesto-mal? 1900) (bisiesto-mal? 2000))
```

La lista vale `(#t #f #f)`: acierta con 2024 y 1900, y falla con 2000, que fue bisiesto. La
excepción tiene su propia excepción: un múltiplo de 100 **sí** es bisiesto si es múltiplo de 400.

**La expresión.** «Múltiplo de 4, salvo los múltiplos de 100 que no son de 400» se lee: múltiplo de
4, y además (no múltiplo de 100, o múltiplo de 400). Cada parte de la frase es una llamada a
`multiplo?`, y las conectivas son las palabras de la frase.

::: solucion 2-5-05
:::

**Lo que Verificar no ve.** Si se usó `if` o `cond`. La alternativa de abajo los usa, y pasa.

### Otras soluciones

**Por casos**, de la regla más chica a la más grande: primero los múltiplos de 400, que siempre son
bisiestos, después los de 100, que nunca lo son, y al final el resto, que lo es si es múltiplo de 4.
El orden importa: con la pregunta por 100 primero, 2000 caería en el caso equivocado. Es la regla
de la sección 1.6 para los `cond`: los casos más restrictivos primero.

::: solucion 2-5-05 por-casos Por casos
:::

## Ejercicio 2-5-06 — Dispersión y días {#ejercicio-2-5-06}

**Llamadas.** Con las lecturas 320, 345 y 310, la mayor es 345, la menor 310, y la dispersión, 35:
no es un día parejo (35 no es menor que 30) ni loco (no es mayor que 100), así que es normal.

**De dos a tres.** `max` de dos argumentos se extiende a tres como `menor` en el ejercicio 2-5-03:
el mayor de tres es el mayor entre `a` y el mayor de `b` y `c`. Con `max` y `min` no hace falta
ningún condicional: las comparaciones están dentro de ellas.

**Los predicados.** Cada uno es una comparación de la dispersión. `dia-normal?` no repite las
cuentas: es «ni parejo ni loco», `(not (or parejo loco))`, que por De Morgan es lo mismo que
`(and (not parejo) (not loco))`.

::: solucion 2-5-06
:::

**Ambigüedades.** Con una dispersión de 30 justa, el día no es parejo (30 no es menor que 30), y
con 100 justa, no es loco: los dos bordes caen en «normal», y hay una prueba para cada uno.
`max` y `min` de R5RS reciben cualquier cantidad de argumentos, así que `(max 320 345 310)` también
vale 345; el enunciado pide la versión de dos para practicar la composición.

## Ejercicio 2-5-07 — Notas de dos parciales {#ejercicio-2-5-07}

**Las constantes.** Los umbrales, 3, 6 y 8, van en constantes con nombre: si la cátedra cambia la
nota de promoción, se cambia una línea, y el código dice `nota-de-promocion` en lugar de un 8 que
no explica nada.

**Los predicados, sin condicionales.** «Alguna nota es muy baja» es un `or`; «las dos llegan» es un
`and`. Cada predicado es una sola expresión booleana.

**`situacion`, por casos.** Cuatro resultados, en el orden de la regla de la sección 1.6: el caso
más restrictivo primero. Promocionar implica aprobar, así que si se pregunta primero por la
aprobación, nadie promociona:

```scheme
(define (situacion-mal n1 n2)
  (cond ((and (>= n1 6) (>= n2 6)) 'aprueba)
        ((and (>= n1 8) (>= n2 8)) 'promociona)
        (else 'otra)))

(list (situacion-mal 9 8) (situacion-mal 10 7))
```

La lista vale `(aprueba aprueba)`: la segunda cláusula nunca se alcanza con notas que la cumplan.

::: solucion 2-5-07
:::

**Ambigüedades.** «Menor que 3» deja el 3 afuera: `(situacion 3 3)` es `recupera`, no `recursa`.
El enunciado no dice qué pasa con una nota muy baja y otra de promoción; con la regla, `(situacion 9
2)` es `recursa`. El orden entre `aprueba` y `recursa` no importa: quien aprobó no tiene notas
menores que 6.

## Ejercicio 2-5-08 — Polígono regular {#ejercicio-2-5-08}

**Una cadena de funciones.** Cada medida usa la anterior: el área usa el perímetro y la apotema, y la
apotema usa el ángulo central. Es la composición de la sección, como en el cine: cada función es
chica y se prueba sola. Con un cuadrado de lado 2, el perímetro es 8, el ángulo central 90°, la
apotema 1 (la mitad del lado) y el área 8 · 1 / 2 = 4.

**$\pi$ y los radianes.** R5RS no trae una constante $\pi$, pero trae `atan`: la tangente de
$\pi/4$ es 1, así que $\pi$ es `(* 4 (atan 1))`. `tan` recibe radianes, y el ángulo central está en
grados. Si se le pasan grados, el resultado no tiene sentido:

```scheme
(define (apotema-mal n lado) (/ lado (* 2 (tan (/ (/ 360 n) 2)))))

(apotema-mal 4 2)
```

Vale `0.6173696237835551`, en lugar de 1: es la tangente de 45 radianes, no de 45 grados.

::: solucion 2-5-08
:::

**Lo que Verificar no ve.** Las pruebas usan `probar-aprox`: la apotema del cuadrado da 1 con un
error del orden de $10^{-16}$, porque $\pi$ es inexacto, y `probar` la daría por mal. El perímetro y
el ángulo central son exactos, y esas pruebas usan `probar`: `(angulo-central 8)` es 45, no 45.0.

## Ejercicio 2-5-09 — Códigos por enumeración {#ejercicio-2-5-09}

**Una tabla de seis filas.** Es una función por enumeración, como `no` y `o` del texto, pero sobre
símbolos. `case` (sección 1.6) la escribe directamente: cada cláusula es una lista de datos y el
valor para ellos. Fuera de las seis provincias, el `else` devuelve `#f`.

::: solucion 2-5-09
:::

**`case` compara con `eqv?`.** Por eso funciona con símbolos, números y caracteres, pero no con
cadenas:

```scheme
(define (codigo provincia) (case provincia ((salta) #\A) (else #f)))

(list (codigo 'salta) (codigo "salta"))
```

La lista vale `(#\A #f)`: la cadena `"salta"` no es `eqv?` a ningún dato de la cláusula.

**Ambigüedades.** La firma dice `simbolo -> caracter`, y para otra región la función devuelve `#f`,
que no es un carácter. Es una costumbre de Scheme (`assq` y `memv` hacen lo mismo): `#f` como «no
hay». La sección 2.8 discute cómo escribirlo en el contrato.

### Otras soluciones

Con `cond` y `eq?`, una cláusula por provincia. Es lo que `case` escribe por dentro.

::: solucion 2-5-09 con-cond Con cond
:::

## Ejercicio 2-5-10 — Lo que viene de la plantilla {#ejercicio-2-5-10}

**Los valores.** `(suma-de-impares 4)` suma el impar número 4, que es 7, con la suma de los tres
anteriores: 7 + 5 + 3 + 1 = 16. Con 0 no hay ningún impar, y la suma vale 0. `(cuenta-regresiva 3)`
pone el 3 delante de la cuenta desde 2: `(3 2 1)`; con 0, la lista vacía.

**De dónde viene cada parte.** La plantilla de un natural tiene dos preguntas, `(zero? n)` y `else`,
y en el `else`, la llamada con el predecesor, `(f (- n 1))`. Eso es igual en las dos funciones, y en
cualquier otra sobre los naturales: viene de la forma del dato, que es 0 o el sucesor de otro
natural. Lo que llena los huecos es propio de cada función: qué vale en 0 (0 o `'()`), qué agrega la
capa de `n` (el impar `(- (* 2 n) 1)`, o el propio `n`) y con qué lo combina con la llamada (`+` o
`cons`). Es lo que se piensa al escribir una función nueva; lo demás se copia.

::: solucion 2-5-10
:::

**El valor del caso base.** Sale de lo que la función calcula, no de la plantilla. Para una suma,
el neutro de la suma, 0; para una lista, la lista sin elementos. Un error frecuente es poner 1 en
el caso base de una suma, por costumbre del factorial: `(suma-de-impares 4)` daría 17.

## Ejercicio 2-5-11 — Menor, igual y par {#ejercicio-2-5-11}

**La tabla.** `(< 6 6)` es `#f`: un número no es menor que sí mismo. Es el caso que la versión que
se escribe a mano tiene que cuidar.

**Llamadas.** `(menor? 4 6)` es `#t`, `(menor? 8 3)` es `#f`, `(menor? 6 6)` es `#f`.

**Los casos, de la forma de los datos.** Hay dos naturales, y cada uno puede ser 0 o un sucesor. Si
alguno es 0, la respuesta sale sin bajar más: si `m` es 0, nada es menor que él, `#f`; si `n` es 0 y
`m` no, `#t`. Si ninguno es 0, `n` es menor que `m` cuando `n - 1` es menor que `m - 1`: se bajan
los dos.

**Un intento con las preguntas al revés**, que pregunta primero por `n`:

```scheme
(define (menor? n m)
  (cond ((zero? n) #t)
        ((zero? m) #f)
        (else (menor? (- n 1) (- m 1)))))

(list (menor? 2 5) (menor? 5 2) (menor? 6 6) (menor? 0 0))
```

La lista vale `(#t #f #t #t)`: con dos números iguales, los dos llegan a 0 a la vez, y la primera
pregunta responde `#t`. El orden de las preguntas importa cuando las dos se cumplen a la vez, y
`(0, 0)` es justamente el caso de los números iguales. Preguntando primero por `m`, la respuesta
para `(0, 0)` es `#f`, la correcta.

**Las demás, por composición.** `mayor?` da vuelta los argumentos: `n` es mayor que `m` si `m` es
menor que `n`. `igual?` es «ni menor ni mayor». `par?` usa la división entera: `(quotient n 2)` es
la mitad de `n` redondeada hacia abajo, y al multiplicarla por 2 se recupera `n` solo si `n` es par.

::: solucion 2-5-11
:::

**Lo que Verificar no ve.** Si se usaron `<` o `=`. Las pruebas sí incluyen los casos con 0 y con
dos números iguales, que son los que distinguen la versión correcta de la del intento.

### Otras soluciones

`igual?` sin `cond`, con De Morgan, como `dia-normal?` del ejercicio 2-5-06:

::: solucion 2-5-11 igual-sin-cond Igual sin cond
:::

## Ejercicio 2-5-12 — Doble y factorial, desde la torre {#ejercicio-2-5-12}

**`doble`, con la plantilla.** `(doble 0)` es 0. Para un sucesor, `(doble n)` se arma desde
`(doble (- n 1))`, que es 2 menos: hay que sumarle 2, es decir, aplicar `sucesor` dos veces. Las
cuatro preguntas de la sección: un ejemplo, `(doble 3)` es 6; la estructura, 3 es el sucesor de 2;
el resultado para el predecesor, `(doble 2)` es 4; y cómo se combina, 6 es 4 más 2.

**Un intento con un solo `sucesor`**, que suma 1 por capa:

```scheme
(define (sucesor n) (+ n 1))
(define (predecesor n) (- n 1))
(define (doble n)
  (cond ((zero? n) 0)
        (else (sucesor (doble (predecesor n))))))

(list (doble 0) (doble 1) (doble 7))
```

La lista vale `(0 1 7)`: esa función es la identidad. Cada capa tiene que agregar lo que agrega una
unidad de `n` al resultado, y en el doble esa unidad vale 2.

**`factorial`.** Es la plantilla con 1 en el caso base y `producto-por-sumas` como combinación:
`(factorial 5)` es 5 por `(factorial 4)`. Sin `*`, el producto lo hace la función de la torre.

::: solucion 2-5-12
:::

**Lo que Verificar no ve.** Si se usaron `+` o `*`. La torre tampoco es rápida: `(factorial 6)` hace
decenas de miles de llamadas a `sucesor`, y por eso las pruebas no pasan de 6.

### Otras soluciones

El doble de `n` es `n + n`, con la suma de la torre: sin plantilla propia, por composición.

::: solucion 2-5-12 doble-con-la-suma Con la suma
:::

## Ejercicio 2-5-13 — Combinaciones {#ejercicio-2-5-13}

**Llamadas.** `(combinaciones 5 2)` es 5!/(2! · 3!) = 120/12 = 10: los pares que se pueden elegir
entre cinco cosas. Elegir ninguno o elegir todos se puede de una sola manera: `(combinaciones 10 0)`
y `(combinaciones 10 10)` valen 1.

**Por composición.** La fórmula ya es una composición: tres factoriales, un producto y una división.
La división es exacta: `/` con enteros da un racional, y como el resultado es entero, se escribe
como entero.

::: solucion 2-5-13
:::

**Números grandes.** `(combinaciones 100 50)` calcula 100!, que tiene 158 cifras, y lo divide por
otro número de 65 cifras al cuadrado:

```scheme
(define (factorial n)
  (cond ((zero? n) 1)
        (else (* n (factorial (- n 1))))))

(string-length (number->string (factorial 100)))
```

Vale 158. Scheme trabaja con enteros de cualquier tamaño, así que el resultado, de treinta cifras,
es exacto. En un lenguaje con enteros de 64 bits, 21! ya no cabe.

**Ambigüedades.** Con `k` mayor que `n`, `(- n k)` es negativo y el factorial no termina de bajar:
`0 ≤ k ≤ n` es una precondición, y el enunciado la escribe.

### Otras soluciones

**De a uno, con la plantilla sobre `k`.** Elegir `k` es elegir `k - 1` y después uno más entre los
`n - k + 1` que quedan; como el orden no importa, se divide por `k`. Así `(combinaciones 5 2)` es
`(combinaciones 5 1)` · 4 / 2 = 5 · 4 / 2 = 10. Los números intermedios no pasan del resultado
por más de un factor `n`, y cada división da un entero, porque cada paso calcula las combinaciones
de `n` en `k`, que son un entero.

::: solucion 2-5-13 de-a-uno De a uno
:::

## Ejercicio 2-5-14 — Capital que se duplica {#ejercicio-2-5-14}

**Llamadas.** Con 100 al 10 % mensual, los capitales de cada mes son estos:

```scheme
(map (lambda (k) (* 100 (expt 11/10 k))) '(0 1 2 3 4 5))
```

La lista vale `(100 110 121 1331/10 14641/100 161051/1000)`: el capital llega a 150 en el quinto
mes, cuando vale 161,051. `(meses-hasta 100 150 1/10)` es 5. Con tasas racionales, las cuentas son
exactas: 1331/10 es 133,1 justo.

**Los casos.** Si el capital ya llegó al objetivo, faltan 0 meses. Si no, falta un mes más que los
que faltan desde el capital del mes siguiente. Es una recursión, pero no sobre un natural que baja:
el argumento que cambia es el capital, que sube.

::: solucion 2-5-14
:::

**Por qué termina.** Con una tasa positiva, el capital crece cada mes al menos lo que creció el
primero, `capital · tasa`, así que alcanza cualquier objetivo. Con una tasa de 0, el capital no cambia y la función no termina
nunca: la tasa positiva es una precondición. La sección 2.6 vuelve sobre las funciones que terminan
sin bajar un natural.

**Un resultado conocido.** Al 1 % mensual, un capital se duplica en 70 meses: 1,01 elevado a 69 es
1,9869…, menos que 2, y elevado a 70, 2,0068…. La regla del 70 de los economistas dice lo mismo:
70 dividido por la tasa en por ciento. Y no depende del capital, como dice la última prueba.

## Ejercicio 2-5-15 — Mayor, con el orden de las preguntas {#ejercicio-2-5-15}

Este ejercicio responde una pregunta de *Drawing Programs*, de Tom y Jan Addis (DP-Q6.1-4): qué es
lo más importante cuando una función elige su caso mirando varios argumentos. La respuesta es **el
orden de las cláusulas**: cuando dos preguntas se cumplen a la vez, gana la primera.

**Leer la función.** `mayor-con-error?` pregunta primero si `m` es 0, y en ese caso responde `#t`.
Eso está bien cuando `n` no es 0: todo sucesor es mayor que 0. Pero cuando los dos son 0, `0` no es
mayor que `0`, y la función responde `#t`.

**Encontrar el caso que falla.** Cualquier par de iguales llega a `(0, 0)` bajando los dos a la vez:

```scheme
(define (mayor-con-error? n m)
  (cond ((zero? m) #t)
        ((zero? n) #f)
        (else (mayor-con-error? (- n 1) (- m 1)))))

(list (mayor-con-error? 3 3) (mayor-con-error? 0 0) (mayor-con-error? 5 2) (mayor-con-error? 2 5))
```

La lista vale `(#t #t #t #f)`: con números distintos acierta, y con iguales se equivoca. Cualquier
par de iguales sirve como `caso-que-falla`; la solución usa `(3 . 3)`.

**Corregir.** Se da vuelta el orden: primero `(zero? n)`, con `#f` (0 no es mayor que nada), y
después `(zero? m)`, con `#t`. Es la misma corrección que la de `menor?` en el ejercicio 2-5-11,
del otro lado.

::: solucion 2-5-15
:::

**Lo que Verificar no ve.** Las pruebas comprueban que el par elegido sea de naturales y que
`mayor-con-error?` se equivoque con él, comparando con `>`: la respuesta correcta la da la
primitiva, no la función del estudiante. Antes de llamar a `mayor-con-error?`, el `and` comprueba
que el par sea de naturales, porque con un negativo la función no terminaría.

## Ejercicio 2-5-16 — El cine, otra vez {#ejercicio-2-5-16}

**La sensibilidad.** Por cada 100 pesos que baja el precio van 15 personas más: 15/100 = 3/20 de
persona por peso. Como constante derivada, `(define sensibilidad (/ asistentes-por-rebaja
rebaja))`, cambia sola si cambia alguno de los dos datos. `asistentes` la usa, y da los mismos
valores que antes: `(asistentes 4000)` es 120 + 1000 · 3/20 = 270.

**`mejor-precio`.** Recibe la función de ganancia como argumento, así que sirve para cualquier
modelo. Primero arma una tabla de pares `(ganancia . precio)`:

```scheme
(define (asistentes precio) (+ 120 (* (- 5000 precio) 3/20)))
(define (ganancia precio)
  (- (* precio (asistentes precio)) (+ 180000 (* 40 (asistentes precio)))))

(map (lambda (precio) (cons (ganancia precio) precio)) '(1000 2000 3000 4000))
```

La lista vale `((511200 . 1000) (937200 . 2000) (1063200 . 3000) (889200 . 4000))`. La mayor
ganancia es `(apply max (map car tabla))`, 1063200, y `assv` busca el par que tiene esa ganancia
como clave: `(1063200 . 3000)`. Su `cdr` es el precio, 3000.

**Otro modelo.** Sin costo fijo y con 300 pesos por persona, el costo es `(* 300 (asistentes
precio))`. A 3000 pesos van 420 personas: 1260000 de ingresos y 126000 de costos, 1134000 de
ganancia.

::: solucion 2-5-16
:::

**¿Cambia el mejor precio?** Sí: entre 2850 y 3100, de 50 en 50, el primer modelo elige 2900 y el
segundo 3050. Con más costo por persona conviene que vayan menos personas, y el precio sube. El
costo fijo no cambia qué precio es el mejor, porque se resta igual en todos.

**Ambigüedades.** Si dos precios dan la misma ganancia, `assv` devuelve el primero de la tabla.
`assv` compara con `eqv?`, que sirve para números exactos; con ganancias inexactas, dos cuentas
iguales podrían diferir en la última cifra, pero aquí todas son exactas.

## Ejercicio 2-5-17 — Pinos {#ejercicio-2-5-17}

**Llamadas.** Un pino de 100 cm pesa 400 kg. Uno de 300 cm pesa 4 kg por cada uno de sus primeros
250 cm, 1000 kg, más 3 kg por cada uno de los 50 cm restantes, 150 kg: 1150 kg.

**Por casos, con el borde.** Hasta 250 cm, un caso; después, el otro. El error más común es cobrar
3 kg por toda la altura en el segundo tramo:

```scheme
(define (peso-mal altura)
  (if (<= altura 250) (* 4 altura) (+ (* 4 250) (* 3 altura))))

(list (peso-mal 250) (peso-mal 251) (peso-mal 300))
```

La lista vale `(1000 1753 1900)`: un centímetro más hace saltar el peso 753 kg. En la versión
correcta, de 250 a 251 cm el peso pasa de 1000 a 1003: los dos tramos se pegan en el borde.

**`sirve?` y la composición.** `(<= 500 peso 1200)` compara tres números en cadena, y responde si
están en orden: R5RS permite cualquier cantidad de argumentos en `<` y `<=`. `pino-que-sirve?` no
calcula nada: compone las dos.

::: solucion 2-5-17
:::

### Otras soluciones

Sin condicional: el primer tramo es `(min altura 250)` centímetros, y el segundo,
`(max 0 (- altura 250))`, que es 0 para un pino bajo.

::: solucion 2-5-17 con-min-y-max Con min y max
:::

## Ejercicio 2-5-18 — Crecimiento por edad {#ejercicio-2-5-18}

**Los tramos.** `crecimiento-anual` es una función por casos, con los tramos en orden: cada
pregunta `(< edad k)` llega solo si las anteriores fallaron, así que no hace falta preguntar por el
borde de abajo. 3 años ya está en el segundo tramo, y hay una prueba para cada borde.

**`crecimiento-entre`, recursiva.** De 8 a 12 años, la persona crece en los años 8, 9, 10 y 11:
6 + 6 + 8 + 8 = 28. El caso base es «no queda ningún año», cuando `desde` llega a `hasta`. Si se
pregunta con `>`, se cuenta un año de más:

```scheme
(define (crecimiento-anual edad)
  (cond ((< edad 3) 18) ((< edad 10) 6) ((< edad 16) 8) ((< edad 19) 2) (else 0)))
(define (crecimiento-entre-mal desde hasta)
  (cond ((> desde hasta) 0)
        (else (+ (crecimiento-anual desde) (crecimiento-entre-mal (+ desde 1) hasta)))))

(list (crecimiento-entre-mal 8 12) (crecimiento-entre-mal 5 5))
```

La lista vale `(36 6)`: suma también el año 12, y de 5 a 5, que no es ningún año, da 6.

**`alturas`, con `map`.** Para cada edad de la lista, la altura es la de hoy más lo que crece hasta
esa edad. `map` aplica esa cuenta a cada edad; la función que recibe usa `altura` y `edad` de
afuera.

::: solucion 2-5-18
:::

**Ambigüedades.** «De 3 a 9: 6» deja una duda en los bordes: ¿una persona de 9 años y medio? La
solución pregunta con `<`, así que la edad puede ser cualquier número, y el tramo de 3 a 9 incluye
todo lo que es menor que 10. `crecimiento-entre` es una recursión sobre `desde`, que sube hacia
`hasta`: termina porque la distancia `hasta - desde` baja de a uno.

## Ejercicio 2-5-19 — Triángulos equiláteros e isósceles {#ejercicio-2-5-19}

**La tabla.** `(+ 0.1 0.2)` no es 0.3: ninguno de los tres tiene una representación binaria exacta,
y la suma queda en `0.30000000000000004`, así que `=` responde `#f`. Con racionales exactos,
`(+ 1/10 2/10)` es exactamente 3/10. `(sqrt 3)` se redondea, y su cuadrado no es 3, sino
`2.9999999999999996`. Por eso el tercer vértice del triángulo equilátero de lado 2, `(1 . √3)`, no
está exactamente a distancia 2 del origen, y la última fila da `#f`.

**`equilatero?`, con una tolerancia.** Con `=`, el triángulo equilátero más común no pasaría:

```scheme
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (equilatero-mal? p q r)
  (and (= (distancia p q) (distancia q r)) (= (distancia q r) (distancia r p))))

(list (equilatero-mal? '(0 . 0) '(2 . 0) (cons 1 (sqrt 3))) (distancia '(2 . 0) (cons 1 (sqrt 3))))
```

La lista vale `(#f 1.9999999999999998)`. `casi-iguales?` compara la diferencia con una tolerancia,
1e-9, y es la misma idea que `probar-aprox`. Con dos comparaciones alcanza: si el primer lado es
igual al segundo y el segundo al tercero, los tres son iguales.

**`isosceles?`, exacta.** Con coordenadas exactas, la distancia al cuadrado es exacta: no hay raíz.
Dos lados son iguales si y solo si sus cuadrados lo son, así que `=` sirve sin tolerancia. «Al
menos dos lados iguales» es un `or` de tres comparaciones.

::: solucion 2-5-19
:::

**Ambigüedades.** Con «al menos dos lados iguales», un equilátero también es isósceles: es la
definición de Euclides en adelante, la que usa la solución. Otra definición, «exactamente dos»,
excluiría al equilátero, y pediría un `and` con un `not`. Tres puntos alineados con dos distancias
iguales, como `(0 . 0)`, `(1 . 0)` y `(2 . 0)`, no forman un triángulo, y la función responde `#t`:
el ejercicio 2-5-23 enseña a detectarlos.

**Un detalle de Hoot.** La fila de la tabla con `(* (sqrt 3) (sqrt 3))` se eligió en lugar de una
con la distancia, cuyo valor es `1.9999999999999998`, porque el intérprete del sitio, Hoot 0.9.0,
lee mal ese número cuando se escribe como literal: `'1.9999999999999998` vale `2.0` en Hoot, y
`1.9999999999999998` en Racket con R5RS, que es lo que pide el informe. Los números que Hoot calcula
están bien; lo que falla es la lectura de algunos literales largos.

## Ejercicio 2-5-20 — Áreas desde los vértices {#ejercicio-2-5-20}

**Herón, por composición.** `area-por-vertices` calcula los tres lados con la distancia y le pasa
los tres a `area-triangulo`. No hay ninguna cuenta nueva: es la composición de las dos funciones
dadas.

**La distancia a una recta.** El producto cruz `(b - a) × (p - a)` es el área del paralelogramo
de lados `b - a` y `p - a`; dividida por la base, `|b - a|`, da la altura, que es la distancia de
`p` a la recta. Con `a = (0, 0)`, `b = (1, 0)` y `p = (3, 4)`, el producto cruz es 1 · 4 − 0 · 3 = 4,
y la base, 1: la distancia es 4.

**El trapecio.** La semisuma de las bases por la altura, y la altura es la distancia de `c` (o de
`d`) a la recta `ab`. Con `(0 . 0)`, `(6 . 0)`, `(4 . 2)` y `(1 . 2)`, las bases miden 6 y 3, la
altura 2, y el área (6 + 3) / 2 · 2 = 9.

**El determinante**, por la primera fila: cada elemento por el determinante 2 × 2 que queda al
tachar su fila y su columna, con los signos alternados. Para el área, las filas son `(x y 1)` de
cada vértice, y el determinante es el doble del área con signo: positivo si los vértices van en
sentido antihorario.

::: solucion 2-5-20
:::

**Exacto e inexacto.** Las dos maneras de calcular el área dan lo mismo, pero no igual:

```scheme
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))
(define (area-triangulo a b c)
  (let ((s (/ (+ a b c) 2)))
    (sqrt (* s (- s a) (- s b) (- s c)))))
(define (area-por-vertices p q r)
  (area-triangulo (distancia p q) (distancia q r) (distancia r p)))

(list (area-por-vertices '(0 . 0) '(4 . 0) '(0 . 3)) (area-por-vertices '(1 . 1) '(5 . 2) '(2 . 6)))
```

En el sitio, la lista vale `(6.0 9.500000000000004)`. El segundo triángulo tiene lados irracionales,
y Herón arrastra los redondeos de tres raíces; el determinante da `19/2`, exacto, con las mismas
coordenadas. Por eso las pruebas de Herón usan `probar-aprox`, y las del determinante, `probar`.

El primer valor depende del intérprete: en Racket con R5RS, la lista vale `(6 9.500000000000004)`.
Los lados de ese triángulo son 4, 3 y 5, y Herón calcula `(sqrt 36)`. El informe R5RS recomienda
que la raíz exacta de un exacto sea exacta, pero no lo exige: Racket devuelve 6, y Hoot, `6.0`.
`probar-aprox` acepta los dos.

**Ambigüedades.** `area-trapecio-por-vertices` supone que `ab` y `cd` son las bases. Si no son
paralelas, calcula un número que no es el área de nada: el ejercicio 2-5-31 deduce cuáles son las
bases antes de llamarla.

## Ejercicio 2-5-21 — Rectas y circunferencias {#ejercicio-2-5-21}

**Las rectas, del caso más restrictivo al menos.** Dos rectas que coinciden también cumplen la
condición de las paralelas, así que la pregunta por `coinciden` va antes. Si se da vuelta el orden,
la misma recta escrita con otros coeficientes sale como paralela:

```scheme
(define (posicion-mal r1 r2)
  (let ((a1 (car r1)) (b1 (cadr r1)) (a2 (car r2)) (b2 (cadr r2)))
    (cond ((= (- (* a1 b2) (* a2 b1)) 0) 'paralelas)
          (else 'otra))))

(posicion-mal '(1 -1 0) '(2 -2 0))
```

Vale `paralelas`, y `x - y = 0` y `2x - 2y = 0` son la misma recta. Las perpendiculares y las
secantes no se superponen con las paralelas, pero las perpendiculares son un caso particular de las
secantes, y van antes.

**Las circunferencias, con distancias al cuadrado.** Con `d` la distancia entre los centros, cada
caso es una comparación de `d` con la suma y con la diferencia de los radios. Comparar `d²` con
`(r1 + r2)²` da lo mismo que comparar `d` con `r1 + r2`, porque los dos son positivos, y no hace
falta ninguna raíz: con datos exactos, las igualdades de las tangentes son exactas. El orden, de lo
más restrictivo a lo menos:

1. centros iguales: `iguales` si también lo son los radios, `concentricas` si no;
2. `d = r1 + r2`, `tangentes-exteriores`; más lejos, `exteriores`;
3. `d = |r1 - r2|`, `tangentes-interiores`; más cerca, `interiores`;
4. lo que queda se corta en dos puntos: `secantes-por-dentro` si el centro de una está dentro de la
   otra, `d < max(r1, r2)`, y `secantes-por-fuera` si no.

`(cuadrado (- r1 r2))` no depende de cuál radio es mayor, y por eso la prueba con el radio menor
primero pasa sin `abs`.

::: solucion 2-5-21
:::

**Ambigüedades.** El enunciado original habla de circunferencias que se cortan «por dentro» y «por
fuera» sin definirlo. La solución elige una lectura: por dentro, si el centro de alguna queda dentro
de la otra. Basta con mirar la mayor: si el centro de la mayor está dentro de la menor, también el
de la menor está dentro de la mayor. Para las rectas, `(0 0 c)` no es una recta, y la función no lo
comprueba.

## Ejercicio 2-5-22 — Un punto y tres bolas {#ejercicio-2-5-22}

**Tres distancias, tres figuras.** Los puntos a distancia 1 del origen forman un rombo con la
distancia de Manhattan, una circunferencia con la euclídea y un cuadrado con la de Chebyshev.
Dentro de cada figura están los puntos a distancia menor que 1. Cada predicado es una comparación,
y `region` los compone.

**El orden de `region`.** Las figuras están una dentro de la otra: todo punto del rombo está en el
círculo, y todo punto del círculo, en el cuadrado. Por eso, si se pregunta primero por el rombo, la
pregunta por el círculo solo llega a los puntos de fuera del rombo, y la del cuadrado, a los de
fuera del círculo: «dentro del círculo y fuera del rombo» no necesita ningún `and`. El borde va
primero, porque un punto sobre la circunferencia está dentro del cuadrado.

::: solucion 2-5-22
:::

**Exacto, salvo una raíz.** Las distancias de Manhattan y de Chebyshev de un punto racional son
racionales, exactas. La euclídea pasa por `sqrt`, y solo es exacta si la suma de cuadrados es un
cuadrado perfecto:

```scheme
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p))))))

(list (distancia '(0 . 0) '(3/5 . 4/5)) (distancia '(0 . 0) '(1/2 . 3/5)))
```

En el sitio, la lista vale `(1.0 0.7810249675906654)`, y en Racket con R5RS, `(1 0.7810249675906654)`:
como en el ejercicio 2-5-20, Racket da exacta la raíz exacta de 1, y Hoot no. Para `=`, `1` y `1.0`
son iguales, así que el punto `(3/5 . 4/5)` cae sobre la circunferencia en los dos.

**Ambigüedades.** El enunciado de la fuente nombra siete regiones, y dos de ellas no tienen puntos:
«dentro del círculo y fuera del cuadrado», porque el círculo está dentro del cuadrado, y «dentro del
rombo y fuera del círculo», porque el rombo está dentro del círculo. El ejercicio se queda con las
cinco regiones que existen.

## Ejercicio 2-5-23 — Un triángulo por sus ángulos {#ejercicio-2-5-23}

**El teorema del coseno, sin ángulos.** El ángulo opuesto al lado mayor `c` es recto si
`c² = a² + b²`, obtuso si `c²` es mayor y agudo si es menor. Como el ángulo opuesto al lado mayor
es el mayor de los tres, eso decide el tipo del triángulo. Con los cuadrados de los lados, exactos,
no hace falta ninguna raíz.

**Cuál es el lado mayor.** No se sabe de antemano. Un intento que supone que es el de `r` a `p`
acierta solo cuando lo es:

```scheme
(define (lado-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))
(define (tipo-mal p q r)
  (let ((a (lado-al-cuadrado p q)) (b (lado-al-cuadrado q r)) (c (lado-al-cuadrado r p)))
    (cond ((= c (+ a b)) 'rectangulo)
          ((> c (+ a b)) 'obtusangulo)
          (else 'acutangulo))))

(list (tipo-mal '(0 . 0) '(3 . 0) '(3 . 4)) (tipo-mal '(1 . 1) '(4 . 5) '(1 . 5)))
```

La lista vale `(rectangulo acutangulo)`, y el segundo también es rectángulo: el lado mayor es el
de `p` a `q`, de largo 5. La solución toma `mayor`, el máximo de los tres cuadrados, y `otros`, la
suma de los otros dos, que es el total menos el mayor. `let*` los define en orden, porque `otros`
usa `mayor`.

**Degenerado primero.** Tres puntos alineados no forman un triángulo, aunque los cuadrados cumplan
alguna de las condiciones: con `(0 . 0)`, `(1 . 1)` y `(3 . 3)`, el mayor es 18 y los otros suman
2 + 8 = 10, así que sin esa pregunta saldría obtusángulo. Por eso va primero.

::: solucion 2-5-23
:::

**Lo que Verificar no ve.** Si se calculó algún ángulo. Una versión con `acos` daría los mismos
símbolos casi siempre, pero un ángulo de 90° calculado con raíces casi nunca es exactamente 90.

## Ejercicio 2-5-24 — César sobre un carácter {#ejercicio-2-5-24}

**Letras y números.** Cada carácter tiene un código, y las letras de la a a la z tienen códigos
seguidos, igual que las de la A a la Z:

```scheme
(list (char->integer #\a) (char->integer #\d) (modulo -1 26) (remainder -1 26))
```

La lista vale `(97 100 25 -1)`. Correr una letra es pasarla a su posición en el alfabeto, de 0 a 25
(`posicion`, el código menos el de la primera letra), sumar `n`, volver a llevarla al rango de 0 a
25 (`desplazada`) y pasarla de nuevo a carácter, desde la primera letra de su caja.

**Las auxiliares.** Cada una responde una sola pregunta: `letra?`, si hay que cifrar; `primera-letra`,
desde dónde se cuenta; `posicion` y `desplazada`, la cuenta. `cifrado` las compone, y `descifrado`
es `cifrado` con `-n`: deshacer un corrimiento es correr hacia el otro lado.

**`modulo` y no `remainder`.** Los dos dan el resto de la división, y difieren con negativos: el
resultado de `modulo` tiene el signo del divisor, y el de `remainder`, el del dividendo. Con
`remainder`, correr la a un lugar hacia atrás da una posición −1:

```scheme
(define (cifrado-mal c n)
  (integer->char (+ (char->integer #\a) (remainder (+ (- (char->integer c) (char->integer #\a)) n) 26))))

(list (cifrado-mal #\h -1) (cifrado-mal #\a -1))
```

La lista vale ``(#\g #\`)``: la h pasa bien a g, pero la a pasa al carácter de código 96, el acento
grave, en lugar de dar la vuelta hasta la z.

::: solucion 2-5-24
:::

**Comparar caracteres de a dos.** `letra?` pregunta `(char<=? #\a c)` y `(char<=? c #\z)` por
separado, unidas con `and`. Racket y Hoot aceptan también `(char<=? #\a c #\z)`, con tres
argumentos, como `<=` con números, pero el informe R5RS define las comparaciones de caracteres con
dos (sección 6.3.4), y la solución se queda en lo que el informe asegura.

**Ambigüedades.** La ñ no está entre la a y la z en los códigos de caracteres, así que `letra?`
responde `#f` y la ñ queda igual: el cifrado es el del alfabeto inglés, como dice el enunciado. Las
vocales con tilde tampoco se cifran. El cifrado de una cadena entera vuelve en las secciones 3.5 y
5.9.

## Ejercicio 2-5-25 — Cartas {#ejercicio-2-5-25}

**Del símbolo a sus caracteres.** Un símbolo no tiene partes; su nombre, sí. `symbol->string` da
el nombre como cadena, y `string-ref`, cada carácter:

```scheme
(list (symbol->string 'e7) (string-ref (symbol->string 'e7) 1) (- (char->integer #\7) (char->integer #\0)))
```

La lista vale `("e7" #\7 7)`. El valor numérico de un dígito es su código menos el del `#\0`, porque
los dígitos también tienen códigos seguidos.

**`palo` y `valor`, por enumeración.** Las dos son tablas, escritas con `case` sobre un carácter.
`valor` tiene tres filas para las figuras y un `else` para los dígitos, que no hace falta enumerar.

**`jugada`, por casos.** Con tres valores, hay trío si los tres son iguales. Si no, puede haber una
pareja en tres lugares: la primera con la segunda, la primera con la tercera, o la segunda con la
tercera. Un intento que mira solo las dos primeras deja parejas sin ver:

```scheme
(define (jugada-mal v1 v2 v3)
  (cond ((and (= v1 v2) (= v2 v3)) (list 'trio v1))
        ((= v1 v2) (list 'pareja v1))
        (else (list 'nada))))

(list (jugada-mal 12 12 5) (jugada-mal 4 10 4))
```

La lista vale `((pareja 12) (nada))`: la segunda mano tiene dos cuatros. Las pruebas ponen una
pareja en cada uno de los tres lugares.

::: solucion 2-5-25
:::

**Ambigüedades.** La firma de `jugada` no se escribe con las palabras de la sección 2.4: el resultado
es una lista que empieza con un símbolo y sigue, o no, con un número, y no es una lista de un solo
tipo. La sección 2.8 enseña a describir datos así. Con un símbolo mal formado, como `'x9`, `palo` no
encuentra cláusula y su valor no está especificado.

## Ejercicio 2-5-26 — Fechas {#ejercicio-2-5-26}

Son nueve funciones chicas, y cada una usa las anteriores: es la composición en grande.

**Los nombres y los días, por enumeración.** `nombre-del-mes` es una tabla de doce filas. En
`dias-del-mes`, `case` agrupa los meses que tienen los mismos días: una cláusula para los de 30,
una para febrero, que pregunta por el año con `bisiesto?`, y el `else` para los de 31.

**La estación, con un número.** Comparar fechas es incómodo con dos números; con uno, alcanza con
`<=`. El mes por 100 más el día da un número que crece con la fecha dentro del año:

```scheme
(map (lambda (fecha) (+ (* 100 (cadr fecha)) (car fecha))) '((3 12 2026) (21 3 2026) (9 7 2026)))
```

La lista vale `(1203 321 709)`. El verano tiene un problema: va del 1221 al 320, pasando por fin de
año, y no hay ningún número que sea a la vez mayor o igual que 1221 y menor o igual que 320:

```scheme
(define (verano? fecha)
  (let ((mes-y-dia (+ (* 100 (cadr fecha)) (car fecha))))
    (and (>= mes-y-dia 1221) (<= mes-y-dia 320))))

(list (verano? '(25 12 2026)) (verano? '(10 1 2026)))
```

La lista vale `(#f #f)`. La solución lo resuelve con el orden del `cond`: hasta el 320, verano;
después otoño, invierno y primavera; y lo que queda, del 1221 en adelante, otra vez verano.

**El día del año, con la plantilla.** El 3 de diciembre es el día 3 después de los días de los
primeros 11 meses. `dias-de-los-primeros` llena la plantilla de un natural sobre `k`: 0 meses
tienen 0 días, y los primeros `k` tienen los de los primeros `k - 1` más los del mes `k`.
`(dias-de-los-primeros 2 2024)` es 29 + 31 = 60.

**La vuelta.** `fecha-del-dia` recorre los meses desde enero: si el número de día cabe en el mes,
esa es la fecha; si no, se le restan los días del mes y se sigue con el próximo. El día 60 de 2024
cae en febrero, porque enero tiene 31 y quedan 29, que caben en un febrero bisiesto.

::: solucion 2-5-26
:::

**Ambigüedades.** Ninguna función comprueba que la fecha exista: `(dia-del-anio '(31 2 2026))`
devuelve 62, el número de un día que no hay. `dias-entre` cuenta los días que hay que avanzar desde
la primera fecha para llegar a la segunda, sin contar la primera: del 9 de julio al 3 de diciembre
son 147. Con fechas de años distintos no sirve; el enunciado lo limita al mismo año. Las estaciones
cambian cada año entre el 20 y el 23 de su mes; el enunciado fija los bordes en el 21.

## Ejercicio 2-5-27 — Divisores, amigos y perfectos {#ejercicio-2-5-27}

**La suma de los divisores, con la plantilla sobre `d`.** Los divisores de 12 entre 1 y 4 son 1, 2,
3 y 4, que suman 10. El caso base es `d` igual a 0: no hay candidatos, y la suma es 0. Para un `d`
mayor, se suma `d` si divide a `n`, y se sigue con `d - 1` en los dos casos. La plantilla tiene una
pregunta más: el `else` se parte en dos cláusulas, según `d` divida o no.

**Los divisores propios.** Son los menores que `n`, así que se empieza en `n - 1`. Si se empieza en
`n`, se cuenta `n` mismo:

```scheme
(define (suma-de-divisores-hasta n d)
  (cond ((zero? d) 0)
        ((= (remainder n d) 0) (+ d (suma-de-divisores-hasta n (- d 1))))
        (else (suma-de-divisores-hasta n (- d 1)))))

(list (suma-de-divisores-hasta 6 6) (suma-de-divisores-hasta 6 5))
```

La lista vale `(12 6)`: empezando en 6, la suma cuenta al propio 6, y ningún número sería perfecto.

**`amigos?` y `perfecto?`, por composición.** 220 y 284 son amigos: los divisores propios de 220
suman 284, y los de 284 suman 220. Un número perfecto es el que es amigo de sí mismo: la suma de
sus divisores propios es él. `perfecto?` no repite nada.

::: solucion 2-5-27
:::

**Ambigüedades.** Con la definición de la solución, un número perfecto es amigo de sí mismo. La
tradición pide que los amigos sean distintos, y entonces `(amigos? 6 6)` sería `#f`: para eso
`amigos?` necesitaría un `(not (= a b))` más, y `perfecto?` ya no podría definirse con ella. 1 no
es perfecto: no tiene divisores propios, y su suma es 0.

## Ejercicio 2-5-28 — Extender a los enteros {#ejercicio-2-5-28}

**La suma, por casos según el signo.** Sumar un `b` negativo es restar su opuesto, que es natural:
`(suma-entera 5 -8)` es `(resta-por-predecesor 5 8)`, que baja 8 veces desde 5 y da −3. Con `b`
natural, la suma de la torre sirve tal como está. `a` puede ser cualquier entero, porque la
recursión es sobre `b`.

**La potencia, por casos según el signo del exponente.** Con un exponente negativo, `potencia` no
termina: el exponente se aleja de 0 en cada llamada (el texto de la sección lo muestra con
`(potencia 2 -1)`). `potencia-entera` decide antes de llamarla: si `n` es negativo, calcula la
potencia con `-n`, que es natural, y devuelve su inverso. `(potencia-entera 2 -3)` es 1/8, exacto:
`/` con enteros da un racional.

::: solucion 2-5-28
:::

**Lo que la extensión no toca.** Ninguna de las dos funciones de los naturales cambia: la extensión
es una función nueva, por casos, que lleva cada caso a uno que ya tiene solución. Es la manera de la
sección de ampliar el dominio de una función sin reescribirla.

**Ambigüedades.** `(potencia-entera 0 -1)` divide por 0 y da un error: el enunciado pide una base
distinta de 0. `(potencia-entera 0 0)` es 1, como `(expt 0 0)` en R5RS.

## Ejercicio 2-5-29 — Ackermann {#ejercicio-2-5-29}

**Una cláusula por ecuación.** Las cuatro ecuaciones se copian en orden. La segunda y la tercera se
superponen en `(1, 0)`, y el orden la resuelve: la segunda pregunta primero. La cuarta es el `else`:
si `x` no es 0 e `y` tampoco, se cumplen sus condiciones.

::: solucion 2-5-29
:::

**Qué calcula.** Con `y` fijo, la función de `x` es conocida:

```scheme
(define (ackermann x y)
  (cond ((zero? x) 1)
        ((and (= x 1) (zero? y)) 2)
        ((zero? y) (+ x 2))
        (else (ackermann (ackermann (- x 1) y) (- y 1)))))

(list (map (lambda (y) (ackermann 1 y)) '(0 1 2 3 4)) (map (lambda (x) (ackermann x 3)) '(0 1 2 3 4)))
```

La lista vale `((2 2 2 2 2) (1 2 4 16 65536))`. Con `y = 0`, la función suma 2; con `y = 1`, da el
doble; con `y = 2`, la potencia de 2; y con `y = 3`, la torre de potencias de 2 del ejercicio
2-5-30: `(ackermann 4 3)` es `(torre 2 4)`. Cada `y` itera la función del `y` anterior.

**Por qué termina.** La segunda llamada recibe `(ackermann (- x 1) y)`, que puede ser enorme, así que
ni `x` ni `x + y` bajan siempre. Lo que baja es el **par** `(y, x)`, comparado como en un
diccionario: primero por `y`, y con el mismo `y`, por `x`. La llamada de adentro tiene el mismo `y`
y un `x` menor; la de afuera tiene un `y` menor, con cualquier `x`. Como no hay una sucesión
infinita de pares de naturales que bajen siempre en ese orden (`y` solo puede bajar finitas veces,
y entre bajada y bajada `x` también), la recursión termina. La sección 2.6 vuelve sobre esta manera
de probar que una función termina.

**El contrato.** Con un `x` negativo, la función no termina: `x` baja sin pasar por 0. Por eso el
contrato dice que los dos argumentos son naturales; la función no lo comprueba.

## Ejercicio 2-5-30 — Torre de potencias {#ejercicio-2-5-30}

**Agrupar desde arriba.** $2^{2^2}$ se lee $2^{(2^2)} = 2^4 = 16$, y no $(2^2)^2$, que también es 16
y engaña. Con 3 se ve la diferencia:

```scheme
(list (expt (expt 2 2) 2) (expt 2 (expt 2 2)) (expt (expt 2 3) 3) (expt 2 (expt 3 3)))
```

La lista vale `(16 16 512 134217728)`. La torre agrupa desde arriba, así que la torre de `n` es `x`
elevado a la torre de `n - 1`: `(expt x (torre x (- n 1)))`.

**El caso base.** La torre de 0 es 1, para que la de 1 sea `x` elevado a 1. Si se agrupa desde abajo
con ese caso base, todo da 1:

```scheme
(define (torre-abajo x n)
  (cond ((zero? n) 1)
        (else (expt (torre-abajo x (- n 1)) x))))

(list (torre-abajo 2 3) (torre-abajo 2 4))
```

La lista vale `(1 1)`: 1 elevado a cualquier cosa es 1.

::: solucion 2-5-30
:::

**Números enormes.** `(torre 2 5)` es 2 elevado a 65536, un número de 19729 cifras, que Scheme
calcula exacto; la prueba cuenta sus cifras en lugar de escribirlo. `(torre 2 6)` tendría más
cifras que átomos hay en el universo, y ningún intérprete lo puede calcular.

## Ejercicio 2-5-31 — Trapecio y rombo desordenados {#ejercicio-2-5-31}

**Tres maneras de partir cuatro puntos.** Con los vértices `p1`, `p2`, `p3` y `p4`, hay tres maneras
de formar dos pares: `(p1 p2 | p3 p4)`, `(p1 p3 | p2 p4)` y `(p1 p4 | p2 p3)`. Cada partición da
dos segmentos que no comparten vértices, y en un cuadrilátero son, o un par de lados opuestos, o
las dos diagonales. Con el trapecio desordenado del enunciado:

```scheme
(define (paralelos? p1 p2 q1 q2)
  (= (* (- (car p2) (car p1)) (- (cdr q2) (cdr q1)))
     (* (- (cdr p2) (cdr p1)) (- (car q2) (car q1)))))

(list (paralelos? '(4 . 2) '(0 . 0) '(1 . 2) '(6 . 0))
      (paralelos? '(4 . 2) '(1 . 2) '(0 . 0) '(6 . 0))
      (paralelos? '(4 . 2) '(6 . 0) '(0 . 0) '(1 . 2)))
```

La lista vale `(#f #t #f)`: la segunda partición da las bases, `(4 . 2)`–`(1 . 2)` y
`(0 . 0)`–`(6 . 0)`.

**El trapecio.** Se prueban las particiones en orden, y la primera con segmentos paralelos se le
pasa a `area-trapecio-por-vertices`, del ejercicio 2-5-20. Si no son las dos primeras, es la
tercera: un trapecio tiene un par de lados paralelos, y el `else` no necesita preguntar. Las
diagonales de un cuadrilátero se cortan, así que nunca son paralelas.

**El rombo.** La misma búsqueda, con `perpendiculares?`: las diagonales de un rombo son
perpendiculares, y sus lados opuestos, paralelos, nunca lo son. El área es la mitad del producto de
las diagonales, y la auxiliar `mitad-del-producto` evita escribir esa cuenta tres veces.

::: solucion 2-5-31
:::

**Los valores.** En el sitio, el trapecio del enunciado da `9.0`, y el rombo de las pruebas,
`20.000000000000004`: las distancias pasan por `sqrt`, y las pruebas usan `probar-aprox`. En Racket
con R5RS, el trapecio da `9`, exacto, porque sus bases miden 3 y 6, y Racket da exacta la raíz
exacta de 9 y de 36 (como en el ejercicio 2-5-20). El rombo da `20.000000000000004` en los dos.

**Ambigüedades.** Con un paralelogramo, dos particiones dan lados paralelos, y la función toma la
primera; el área sale bien igual, porque la fórmula del trapecio vale para cualquier par de lados
paralelos: el romboide `(0 . 0)`, `(4 . 0)`, `(5 . 2)`, `(1 . 2)` da 8 (8.0 en el sitio), que es su
base por su altura. Un cuadrado es también un rombo, y sus diagonales son perpendiculares: la
función de los rombos sirve para él.

## Ejercicio 2-5-32 — Cuadriláteros {#ejercicio-2-5-32}

**Los datos.** Los cuatro puntos llegan en el orden en que se recorre el cuadrilátero, así que los
lados son `ab`, `bc`, `cd` y `da`, y los pares de lados opuestos, `ab` con `cd` y `bc` con `da`.
Todas las preguntas usan cuadrados de distancias y productos, exactos con coordenadas exactas. El
rombo de las pruebas tiene sus cuatro lados iguales:

```scheme
(define (lado-al-cuadrado p q)
  (+ (* (- (car q) (car p)) (- (car q) (car p)))
     (* (- (cdr q) (cdr p)) (- (cdr q) (cdr p)))))

(map (lambda (par) (lado-al-cuadrado (car par) (cdr par)))
     '(((0 . 0) . (5 . 0)) ((5 . 0) . (8 . 4)) ((8 . 4) . (3 . 4)) ((3 . 4) . (0 . 0))))
```

La lista vale `(25 25 25 25)`.

**Tres familias, tres funciones.** Diez casos en un solo `cond` serían difíciles de leer. La
primera pregunta es cuántos pares de lados paralelos hay, y eso parte los diez casos en tres
familias. Cada familia tiene su auxiliar, con sus casos ordenados del más restrictivo al menos:

- **Dos pares paralelos**, un paralelogramo: con un ángulo recto (alcanza con mirar uno, porque en
  un paralelogramo los cuatro son iguales o suplementarios) y dos lados contiguos iguales, cuadrado;
  solo el ángulo, rectángulo; solo los lados, rombo; ninguno, romboide.
- **Un par paralelo**, un trapecio: si un lado no paralelo es perpendicular a las bases,
  rectángulo; si los no paralelos son iguales, isósceles; si no, escaleno.
- **Ninguno**: dos pares de lados contiguos iguales, cometa; uno solo, cometa oblicua; ninguno,
  trapezoide.

`tipo-de-trapecio` supone que las bases son `ab` y `cd`. Cuando el par paralelo es `bc` con `da`,
la solución le pasa los puntos corridos un lugar, `b c d a`: el mismo cuadrilátero, empezado por
otro vértice, con las bases donde la auxiliar las busca.

::: solucion 2-5-32
:::

**El orden de los puntos es parte del dato.** Con los mismos cuatro puntos en otro orden, la
función recorre otro cuadrilátero, o uno que se cruza a sí mismo. Con la solución de arriba (el
bloque no se ejecuta solo, porque necesita sus definiciones; se puede copiar debajo de ellas en el
ejercicio):

```scheme sin-ejecutar
(list (tipo-de-cuadrilatero '(0 . 0) '(2 . 0) '(2 . 2) '(0 . 2))
      (tipo-de-cuadrilatero '(0 . 0) '(2 . 2) '(2 . 0) '(0 . 2)))
```

La lista vale `(cuadrado trapecio-isosceles)`: en el segundo orden, `ab` y `cd` son las diagonales
del cuadrado. Es una precondición: el enunciado pide los puntos en el orden del recorrido, y la
función no lo comprueba. El ejercicio 2-5-31 muestra cómo se deduce el orden cuando no viene dado.

**Ambigüedades.** Las definiciones de la fuente no siempre se excluyen: un cuadrado es también un
rombo y un rectángulo, y la solución devuelve el tipo más restrictivo. La cometa oblicua, con un
solo par de lados contiguos iguales, es la lectura que la solución hace de la fuente. Un trapecio
rectángulo con los lados no paralelos iguales no existe (sería un rectángulo), así que el orden
entre rectángulo e isósceles no cambia ningún resultado.

## Ejercicio 2-5-33 — Número a día de la semana {#ejercicio-2-5-33}

**`nombre-del-dia`, por enumeración.** Siete filas en un `case`: cada número, su nombre. Los
nombres llevan tilde, y las cadenas de Scheme la admiten: `"miércoles"` es una cadena como
cualquier otra.

**`habil?`, por casos.** Los días hábiles son un intervalo, del 1 al 5, así que alcanza con una
comparación en cadena: `(<= 1 n 5)`. No hace falta un `if`: la comparación ya es el booleano.

::: solucion 2-5-33
:::

**Ambigüedades.** Fuera de 1 a 7, `nombre-del-dia` no encuentra cláusula y su valor no está
especificado; `habil?` responde `#f` con 9 y `#t` con 3/2, que no es un día. El dominio de las dos
es «un natural de 1 a 7», y la sección 2.8 lo escribe en el contrato. Los feriados no cuentan: un
lunes feriado es «hábil» para esta función.

### Otras soluciones

`habil?` por enumeración, con las dos clases de días:

::: solucion 2-5-33 habil-por-enumeracion Hábil por enumeración
:::

## Ejercicio 2-5-34 — Año de un conjunto acotado {#ejercicio-2-5-34}

**`anio-de-mundial?`, sin enumerar.** El conjunto tiene doce años, y se describe con dos
condiciones: está entre 1978 y 2022, y está a un múltiplo de 4 años de 1978. 1986 está a 8 años, y
es de mundial; 1987, a 9, y no lo es. Fuera del intervalo, la segunda condición no alcanza: 1974 y
2026 están a múltiplos de 4 de 1978, pero no están en el conjunto.

**`sede-del-mundial`, por enumeración.** Las sedes no siguen ninguna regla: la única manera de
definir la función es la tabla. Sin `else`, porque fuera del conjunto la función no está definida.

::: solucion 2-5-34
:::

**Ambigüedades.** El conjunto es el que fija el enunciado: hubo mundiales antes de 1978 y después
de 2022, que la función no cuenta. Entre 1938 y 1950 no se jugaron, y la regla «cada cuatro años»
deja de valer si se amplía el intervalo hacia atrás. En `remainder`, el signo de `(- anio 1978)` no
importa, porque el `and` ya descartó los años anteriores a 1978.

## Ejercicio 2-5-35 — Respuesta de cuatro grados {#ejercicio-2-5-35}

**Contar con una auxiliar.** `(apariciones #\a #\c #\a #\e)` es 1. Una manera de contar sin
condicionales anidados es convertir cada comparación en un número, 1 o 0, y sumar los tres:
`una-si-coincide` hace la conversión, y `apariciones` suma.

**`respuesta`, por composición y enumeración.** Calcula la cantidad con `apariciones` y la traduce
con una tabla de cuatro filas en un `case`: las cuatro respuestas posibles para las cuatro
cantidades posibles.

::: solucion 2-5-35
:::

**Ambigüedades.** `char=?` distingue mayúsculas de minúsculas: con `#\A`, la palabra «ala» responde
`"nada"`. Si el juego no debe distinguirlas, se cambia `char=?` por `char-ci=?`, que también es de
R5RS, en un solo lugar: la auxiliar.
