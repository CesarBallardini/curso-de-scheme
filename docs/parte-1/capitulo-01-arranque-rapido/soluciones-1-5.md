---
search: false
---

# Soluciones de la sección 1.5

Soluciones de los ejercicios de la sección «[1.5 Procedimientos](./seccion-1-5.md)» del [capítulo 1](./index.md): los
treinta y seis de la [práctica](./practica-1-5.md), primero los cuatro marcados con ★. Cada bloque de
solución tiene el botón **Verificar**, que corre las mismas pruebas que el ejercicio.

Los ejercicios que piden un procedimiento se resuelven casi siempre con los mismos pasos:

1. **ejemplos primero:** escribir dos o tres llamadas concretas y calcular a mano su valor;
2. **lo que cambia:** marcar qué cambia de un ejemplo a otro; eso son los parámetros;
3. **el cuerpo:** escribir el cálculo de un ejemplo con los parámetros en lugar de los números;
4. **probar:** ejecutar los ejemplos del paso 1 y comparar con lo calculado a mano.

## Ejercicio 1-5-01 — Área del círculo {#ejercicio-1-5-01}

**Ejemplos primero.** El área de un círculo de radio r es π·r². Con radio 1, el área es π, unos
3.1416; con radio 2, es 4π, unos 12.566; con radio 0, es 0. Lo que cambia de un ejemplo a otro es
el radio, y ese es el único parámetro.

**Un primer intento** traduce «r²» como «r por 2»:

```scheme
(define pi 3.141592653589793)
(define (area-circulo radio)
  (* pi radio 2))
(area-circulo 2)
(area-circulo 1)
```

Con radio 2, el resultado coincide: 2·2 y 2² valen lo mismo. Con radio 1 vale `6.283185307179586`,
que es 2π, el perímetro, no el área. Verificar marca ✘ las pruebas de radio 1 y de radio 1/2, y
muestra que un solo ejemplo que da bien no alcanza: conviene probar varios, y alguno que no sea un
caso particular. El cuadrado de `radio` se escribe `(* radio radio)`, y como `*` acepta cualquier
cantidad de argumentos, la fórmula entera es un solo producto de tres factores.

**El nombre `pi`.** R5RS no trae una constante para π, y por eso el bloque la define. Su valor tiene
todas las cifras que guarda un número inexacto (sección 1.2). Escrita una sola vez y con nombre, se
lee mejor que repetir el número, y si hiciera falta cambiarla se cambia en un solo lugar. El
resultado del procedimiento es inexacto, porque `pi` lo es, y las pruebas lo comparan con
`probar-aprox`.

::: solucion 1-5-01
:::

### Otras soluciones

El cuadrado del radio se puede escribir con un procedimiento auxiliar, `cuadrado`, como en el
ejemplo de la sección. La fórmula queda escrita como en matemática, π·r², y el auxiliar se puede
probar por separado.

::: solucion 1-5-01 con-cuadrado Con un procedimiento auxiliar
:::

## Ejercicio 1-5-02 — Conversores {#ejercicio-1-5-02}

**Ejemplos primero.** El agua se congela a 0 °C, que son 32 °F, y hierve a 100 °C, que son 212 °F.
A −40 grados las dos escalas coinciden. La fórmula del enunciado, F = C × 9/5 + 32, da esos tres
valores: 0 × 9/5 + 32 = 32; 100 × 9/5 + 32 = 212; −40 × 9/5 + 32 = −40.

**`fahrenheit`.** La fórmula, en prefija, es `(+ (* c 9/5) 32)`. El factor se escribe `9/5`, un
racional exacto: así `(fahrenheit 100)` vale `212`, exacto. Con `1.8` en su lugar, vale `212.0`; las
pruebas usan `probar-aprox`, y aceptan los dos.

**`celsius`, la inversa.** Para volver de F a C, se deshacen los dos pasos en el orden inverso:
primero se resta 32, después se divide por 9/5, que es lo mismo que multiplicar por 5/9. Un primer
intento que olvida el orden escribe `(- (* f 5/9) 32)`:

```text
(celsius 212)  ⇒ (- (* 212 5/9) 32)  ⇒ (- 1060/9 32)  ⇒ 772/9
```

que no es 100. La resta tiene que ir adentro: `(* (- f 32) 5/9)`, y entonces
`(celsius 212) ⇒ (* 180 5/9) ⇒ 100`. Las pruebas comprueban que cada conversor deshace al otro:
`(celsius (fahrenheit 37))` tiene que volver a 37. El capítulo 2 (sección 2.7) usa esta propiedad
para probar un programa sin conocer los resultados de antemano.

**Distancias.** Una milla mide 1.609344 km, así que `kilometros` multiplica por ese número y `millas`
divide por él. El resultado es inexacto, porque el factor lo es.

**Monedas.** La cotización es un parámetro y no una constante, porque cambia todos los días: `pesos`
multiplica el monto por la cotización. Con 20 dólares a 1250 pesos cada uno, `(pesos 20 1250)` vale
`25000`. Sirve igual para dólares o euros: el procedimiento no necesita saber de qué moneda se trata.

**El almíbar.** Primero, ejemplos: una receta de 118 °C, a 1259 m de altura, baja 1259/300 grados,
algo más de 4, y da unos 113.8 °C; redondeada, 114. Al nivel del mar no baja nada, y queda en 118.
La corrección es la altura dividida por 300, y se resta de la temperatura de la receta:
`(- receta (/ altura 300))`. Ese primer paso da `34141/300` para el primer ejemplo, que es el valor
exacto pero no sirve con un termómetro. Falta redondear, y el redondeo va **afuera**, sobre la
temperatura ya corregida: `(round (- receta (/ altura 300)))`. Con números exactos, `round`
devuelve un entero exacto, 114; si la altura fuera inexacta, devolvería 114.0, y las pruebas, que
usan `probar-aprox`, aceptan los dos. Cuando el valor queda justo en el medio, como 116.5, `round`
elige el entero par, 116; las pruebas no usan ese caso.

::: solucion 1-5-02
:::

### Otras soluciones

Los números 32, 9/5 y 1.609344 aparecen dos veces cada uno. La alternativa les da un nombre con
`define`, y también a los 300 metros del almíbar, como pide el ejercicio 1-5-18 para el programa del cine, y escribe `celsius` dividiendo
por el mismo factor que multiplica `fahrenheit`: así se ve que uno deshace al otro.

::: solucion 1-5-02 con-constantes Con constantes con nombre
:::

## Ejercicio 1-5-03 — Distancia entre dos puntos {#ejercicio-1-5-03}

**Ejemplos primero.** La distancia entre (1, 2) y (4, 6) es la hipotenusa de un triángulo
rectángulo cuyos catetos son las diferencias de las coordenadas: 4 − 1 = 3 y 6 − 2 = 4. La
hipotenusa es √(3² + 4²) = 5. En general, la distancia entre (x₁, y₁) y (x₂, y₂) es
√((x₂ − x₁)² + (y₂ − y₁)²).

**Las coordenadas de un par.** Un punto es un par `(x . y)`: su `car` es la x y su `cdr` es la y.
Para `p` y `q`, las diferencias son `(- (car q) (car p))` y `(- (cdr q) (cdr p))`. Un primer intento
usa `cadr` para la y, como si el punto fuera una lista:

```scheme
(define (distancia p q)
  (sqrt (+ (* (- (car q) (car p)) (- (car q) (car p)))
           (* (- (cadr q) (cadr p)) (- (cadr q) (cadr p))))))
(distancia '(1 . 2) '(4 . 6))
```

El intérprete responde `✗ car: argumento de tipo incorrecto (se esperaba pair): 6`. `cadr` es el
car del cdr, y el cdr de `(4 . 6)` es el número 6, no una lista: no tiene car. Por eso el mensaje
nombra a `car`, y no a `cadr`. Con `p`, el problema es el mismo: su cdr es el número 2. En un par con
punto, la segunda componente es el cdr mismo (sección 1.3).

**El cuerpo.** Cada diferencia se eleva al cuadrado multiplicándola por sí misma, se suman, y se saca
la raíz. El resultado es inexacto, porque `sqrt` lo es en el sitio. Las pruebas comprueban también
que el orden de los puntos no importa: el cuadrado de una diferencia negativa es el mismo que el de
la positiva. La distancia al origen del ejercicio 1-2-02 es un caso particular, con `q` igual a
`(0 . 0)`.

**La parte B.** La cuenta es la misma, y lo único que cambia es cómo se obtienen las coordenadas: en
lugar de `(car p)` se escribe `(punto-x p)`, y en lugar de `(cdr p)`, `(punto-y p)`. Un primer
intento copia la parte A sin cambiar los selectores, y con `(punto 1 2)` falla: ahora el punto es la
lista `(1 2)`, su cdr es la lista `(2)`, y `-` no resta una lista. El error muestra la ventaja de
la parte B: `distancia-abstracta` no sabe cómo está hecho un punto. Si mañana un punto vuelve a ser
un par, se cambian las tres definiciones de `punto`, `punto-x` y `punto-y`, y `distancia-abstracta`
sigue igual. `punto` se llama **constructor**, y `punto-x` y `punto-y`, **selectores**; el capítulo 4
usa la misma idea para los árboles.

**Lo que Verificar no ve.** Las pruebas arman los puntos con `punto` y comparan distancias. Un
`distancia-abstracta` escrito con `car` y `cadr` pasa igual, porque esos son los selectores de esta
representación. Que use solo `punto-x` y `punto-y` lo controla quien resuelve.

::: solucion 1-5-03
:::

### Otras soluciones

Cada diferencia se escribe dos veces, porque se multiplica por sí misma. Con un auxiliar
`cuadrado`, como en el ejemplo de la hipotenusa, cada una se escribe una sola vez:
`(cuadrado (- (car q) (car p)))`.

La alternativa nombra las dos diferencias, `dx` y `dy`, con `let`, la forma especial que da nombres
locales y que presenta la sección 1.7. Conviene volver a leerla después de esa sección.

::: solucion 1-5-03 con-let Con nombres locales
:::

## Ejercicio 1-5-04 — lista y segundo, con lo visto {#ejercicio-1-5-04}

**`lista`.** Tiene que aceptar cualquier cantidad de argumentos, también ninguno, así que su lista
de parámetros es un solo símbolo, sin paréntesis: `(lambda elementos …)`. Ese símbolo se liga a la
lista de todos los argumentos, y esa lista es justamente lo que `lista` tiene que devolver. El cuerpo
es el parámetro mismo:

```text
(lista 1 "dos" 'tres)
⇒ elementos ligado a (1 "dos" tres)
⇒ (1 "dos" tres)
```

Un primer intento escribe `(lambda (elementos) elementos)`, con paréntesis. Eso es un procedimiento
de **un** parámetro, que devuelve su único argumento: `(lista 1 2 3)` da el error de aridad, y
`(lista 7)` vale 7, no `(7)`.

**`segundo` y `sin-los-dos-primeros`.** `cadr` abrevia `car` del `cdr`, y `cddr`, `cdr` del `cdr`
(sección 1.3): se escribe la composición completa. Para `'(a b c)`, `(cdr l)` es `(b c)`, y su car
es `b`.

**Por qué nombres propios.** Si el procedimiento se llamara `list`, la definición reemplazaría a la
primitiva para el resto del bloque: funcionaría, pero cualquier otro código que usara `list`
recibiría el nuevo. Con nombres propios, las primitivas quedan como están, y las pruebas pueden
compararse con ellas.

**Lo que Verificar no ve.** Las pruebas comparan valores, así que `(define lista list)` pasaría todas.
Que no se usen `list`, `cadr` ni `cddr` lo controla quien resuelve.

::: solucion 1-5-04
:::

### Otras soluciones

Con el `define` corto, un procedimiento de aridad variable se escribe con un punto antes del
parámetro: `(define (lista . elementos) elementos)`. La alternativa escribe así `lista`, y los otros
dos con `lambda` explícito, para comparar las dos formas.

::: solucion 1-5-04 define-corto Con las formas cambiadas
:::

## Ejercicio 1-5-05 — Evaluar lambdas {#ejercicio-1-5-05}

### Partes A y B

| Expresión | Valor | Por qué |
|---|---|---|
| `((lambda (x) (* x 3)) 4)` | `12` | `x` se liga a 4, y el cuerpo vale `(* 4 3)` |
| `(lambda (x) (* x 3))` | procedimiento | un `lambda` sin aplicar es el procedimiento |
| `((lambda (x y) (- y x)) 2 10)` | `8` | `x` es 2 e `y` es 10, en orden: `(- 10 2)` |
| `((lambda (n) 'n) 5)` | `n` | el cuerpo cita `n`: es el símbolo, no el parámetro |
| `((lambda (n) n) 'cinco)` | `cinco` | el argumento es el símbolo `cinco` |
| `((lambda () 'listo))` | `listo` | sin parámetros y sin argumentos |
| `((lambda (x) (* x 3)))` | error | falta el argumento: error de aridad |
| `((lambda (a b) (list b a)) 'primero 'segundo)` | `(segundo primero)` | la lista, con el orden invertido |
| `((lambda (f) (f 3)) (lambda (x) (+ x 1)))` | `4` | `f` se liga al segundo `lambda`, que se aplica a 3 |
| `(((lambda () +)) 2 3)` | `5` | `((lambda () +))` vale `+`, que se aplica a 2 y 3 |
| `(triple cuatro)` | `12` | `cuatro` vale 4 |
| `((lambda (cuatro) (+ cuatro cuatro)) 10)` | `20` | dentro del cuerpo, `cuatro` es el parámetro, que vale 10 |
| `triple` | procedimiento | el nombre vale el procedimiento |
| `(triple 'cuatro)` | error | `*` no multiplica un símbolo |

**Las preguntas 4 y 5** distinguen el nombre del parámetro y el símbolo citado. En la 4, el cuerpo es
`'n`, que vale el símbolo `n` sin importar el argumento. En la 5, el cuerpo es `n` sin comilla, el
parámetro, y vale el argumento, que es un símbolo.

**La pregunta 9** se evalúa con la regla de la combinación: el operador es el primer `lambda` y el
operando es el segundo. Su traza:

```text
((lambda (f) (f 3)) (lambda (x) (+ x 1)))
⇒ ((lambda (x) (+ x 1)) 3)
⇒ (+ 3 1)
⇒ 4
```

**La pregunta 10** tiene tres pares de paréntesis al principio. El de más adentro es el `lambda` sin
parámetros; el siguiente lo aplica, y vale `+`; el de afuera es la combinación que aplica ese `+` a 2
y 3.

**La pregunta 12** muestra que un parámetro tapa a una variable global con el mismo nombre: dentro
del cuerpo, `cuatro` es el parámetro. La sección 1.7 llama **sombreado** a esto.

### Parte C

El `define` corto `(define (area-trapecio mayor menor altura) cuerpo)` es una abreviatura de
`(define area-trapecio (lambda (mayor menor altura) cuerpo))`: la lista de parámetros es lo que sigue
al nombre, y el cuerpo no cambia. Verificar comprueba los valores, y no puede ver si se usó el
`lambda`: eso lo controla quien resuelve.

::: solucion 1-5-05
:::

## Ejercicio 1-5-06 — Aplicaciones con parámetros variables {#ejercicio-1-5-06}

La regla de las tres formas de la lista de parámetros:

- `(x)`, una lista propia: un argumento por nombre, ni más ni menos;
- `x`, un símbolo solo: `x` se liga a la lista de todos los argumentos;
- `(x . y)`, una lista con punto: `x` se liga al primero, que es obligatorio, e `y` a la lista de
  los demás.

| Expresión | Valor | Por qué |
|---|---|---|
| `((lambda (x) x) 'sol)` | `sol` | un argumento, y el cuerpo lo devuelve |
| `((lambda x x) 'sol)` | `(sol)` | `x` es la lista de los argumentos: una lista de uno |
| `((lambda (x . y) x) 'sol)` | `sol` | `x` es el primero |
| `((lambda (x . y) y) 'sol)` | `()` | no sobra ninguno: `y` es la lista vacía |
| `((lambda x x) 'sol 'luna)` | `(sol luna)` | la lista de los dos |
| `((lambda (x . y) y) 'sol 'luna 'mar)` | `(luna mar)` | los que siguen al primero |
| `((lambda (x y . z) z) 'sol)` | error | `x` e `y` son obligatorios, y falta `y` |
| `((lambda x (length x)))` | `0` | sin argumentos, `x` es `()` |
| `((lambda (x) x) 'sol 'luna)` | error | un parámetro y dos argumentos |
| `((lambda x (car x)) 'sol 'luna)` | `sol` | el car de la lista de argumentos |

**Las preguntas 1 y 2** solo difieren en los paréntesis de `x`, y dan valores distintos: con
paréntesis, `x` es el argumento; sin ellos, es una lista que contiene el argumento. **La pregunta 4**
es la que más se equivoca: el resto de una lista de un elemento es la lista vacía, no un error.

**La pregunta 11.** `(lambda x x)` recibe cualquier cantidad de argumentos y devuelve la lista de
todos ellos, que es justo lo que hace `list`. Las preguntas 2 y 5 son dos
casos: `((lambda x x) 'sol 'luna)` vale lo mismo que `(list 'sol 'luna)`.

**La parte B.** En `primero-y-resto`, `todos` es la lista de los argumentos, y el cuerpo la
separa con `car` y `cdr`. Una lista con punto hace esa separación al ligar los parámetros: en
`(primero . resto)`, `primero` se liga al primer argumento y `resto` a la lista de los demás. El
cuerpo ya no necesita `car` ni `cdr`:

```scheme sin-ejecutar
(define (primero-y-resto primero . resto)
  (list primero resto))
```

Con un argumento, `resto` es la lista vacía, y el resultado es `(sol ())`, igual que con la versión
de `car` y `cdr`. Sin argumentos, las dos dan un error, pero por razones distintas: la original
hace `(car '())`, y la nueva no recibe el `primero` que es obligatorio. La nueva avisa antes, al
aplicarse.

**Lo que Verificar no ve.** Las pruebas aplican `primero-y-resto` y comparan valores. La versión
del enunciado, con `car` y `cdr`, también las pasa; usar la lista con punto lo controla quien
resuelve.

::: solucion 1-5-06
:::

## Ejercicio 1-5-07 — Valor y tipo de expresiones {#ejercicio-1-5-07}

| Expresión | Tipo | Valor | Por qué |
|---|---|---|---|
| `(triple cinco)` | número | `15` | 3 · 5 |
| `triple` | procedimiento | procedimiento | el valor de un nombre ligado a un procedimiento |
| `(lambda (x) (triple x))` | procedimiento | procedimiento | un `lambda` sin aplicar |
| `((lambda (x) (triple x)) 2)` | número | `6` | el `lambda` aplicado a 2 |
| `(procedure? triple)` | booleano | `#t` | `triple` es un procedimiento |
| `((lambda (f) (f cinco)) triple)` | número | `15` | `f` vale `triple`, que se aplica a 5 |
| `((lambda (x) 'x) cinco)` | símbolo | `x` | el cuerpo cita `x` |
| `((lambda (a b) (cons a b)) 'a cinco)` | par | `(a . 5)` | el cdr es un número: un par con punto |
| `((lambda (a b) (list b a)) "uno" 2)` | lista | `(2 "uno")` | la lista de los dos, invertidos |
| `(triple "tres")` | error | error | `*` no multiplica una cadena |
| `((lambda (x) (lambda (y) (+ x y))) 1)` | procedimiento | procedimiento | el cuerpo es un `lambda`: el resultado es un procedimiento |
| `(triple (triple cinco))` | número | `45` | 3 · 15 |
| `((lambda (s) (string-append s s)) "ja")` | cadena | `"jaja"` | la cadena repetida |

**La tercera expresión** y **la undécima** son procedimientos por razones distintas. La tercera es
un `lambda` que nadie aplica. La undécima sí se aplica, a 1, y su cuerpo es otro `lambda`: aplicar el de afuera arma el
de adentro, que queda esperando su `y`. Es un procedimiento que devuelve un procedimiento, el tema de
la sección 1.7. **La octava** es un par y no una lista, porque el cdr es un número (sección 1.3).

::: solucion 1-5-07
:::

## Ejercicio 1-5-08 — Primeras definiciones {#ejercicio-1-5-08}

**`cubo`.** El cubo de x es x·x·x, y `*` acepta los tres factores juntos: el cuerpo es `(* x x x)`.
Con `lambda` explícito, `define` liga el nombre al procedimiento: `(define cubo (lambda (x) …))`. Un
primer intento mezcla las dos formas y escribe `(define (cubo) (lambda (x) (* x x x)))`. Eso define
un procedimiento **sin parámetros** que devuelve otro: `(cubo 3)` da el error de aridad, y `((cubo) 3)`
vale 27.

**`area-rectangulo`.** El `define` corto pone el nombre y los parámetros juntos, como en una llamada:
`(define (area-rectangulo base altura) (* base altura))`.

**`suma-de-dos`.** Cualquiera de las dos formas sirve. También `(define suma-de-dos +)`, como el
`area-rectangulo` de la sección; pero entonces acepta cualquier cantidad de argumentos, y no solo dos.

**`con-iva`.** Es el `lambda` del ejemplo de la sección, con un nombre:
`(define con-iva (lambda (precio) (* precio 121/100)))`. Ya no hace falta escribir el `lambda`
cada vez: `(con-iva 1000)` vale 1210, y `(con-iva 250)`, `605/2`, que es 302.5 escrito como
racional exacto.

**`promedio-de-dos`.** El promedio de 4 y 10 es 7: la suma, 14, dividida por 2. En prefija,
`(/ (+ a b) 2)`. Un primer intento escribe `(+ a (/ b 2))`, como se leería «a más b sobre 2», y da
9 para 4 y 10: divide solo el segundo número. Los paréntesis de la prefija no dejan dudas sobre qué
se divide. Con 3 y 4, el resultado es `7/2`, exacto.

**Lo que Verificar no ve.** Las pruebas aplican los procedimientos y comparan valores, y las dos
formas arman el mismo procedimiento: `cubo` escrito con el `define` corto, o `area-rectangulo` con
un `lambda` explícito, pasan todas. Que cada uno use la forma pedida lo controla quien resuelve.

::: solucion 1-5-08
:::

### Otras soluciones

Las mismas tres definiciones, con la otra forma cada una. Pasan las mismas pruebas, porque las dos
formas arman el mismo procedimiento.

::: solucion 1-5-08 formas-cambiadas Con las formas cambiadas
:::

## Ejercicio 1-5-09 — Llamadas que dan un valor dado {#ejercicio-1-5-09}

**El método.** `(diferencia-doble a b)` vale 2·a − b. Para que valga un número v, se elige uno de los
argumentos y se despeja el otro: si se elige a, entonces b = 2·a − v; si se elige b, entonces
a = (v + b)/2. Las respuestas que siguen son unas de las muchas posibles.

| Pedido | Argumentos | Cuenta |
|---|---|---|
| vale 2 | `(1 0)` | 2·1 − 0 = 2 |
| vale 2, con a negativo | `(-1 -4)` | con a = −1, b = 2·(−1) − 2 = −4 |
| vale 2, con a = b | `(2 2)` | 2·a − a = a, así que a = 2 |
| vale 2, con b = 1/2 | `(5/4 1/2)` | a = (2 + 1/2)/2 = 5/4 |
| vale 0, con a ≠ 0 | `(3 6)` | b = 2·a |

**Por qué una lista.** La respuesta es la lista de los dos argumentos, y las pruebas la pasan con
`apply`: `(apply diferencia-doble '(1 0))` es `(diferencia-doble 1 0)`. Así las pruebas pueden
comprobar también las condiciones sobre los argumentos.

**Decimales.** Los argumentos pueden ser decimales: con `(1.25 0.5)`, la llamada vale `2.0`. Es
inexacto, y `(equal? 2.0 2)` vale `#f`, porque `equal?` distingue un número exacto de uno inexacto
(sección 1.2). Por eso las pruebas comparan con `=`, que compara solo el valor numérico:
`(= 2.0 2)` y `(= 0.5 1/2)` valen `#t`. Una respuesta con decimales pasa igual que una con enteros o
racionales.

**Parte B.** Una llamada a `rotulo` sin error necesita una cadena y un número, en ese orden. Por
ejemplo, `'(rotulo "aula" 12)`, cuyo valor es `"aula-12"`. Con los argumentos al revés,
`(rotulo 12 "aula")`, `string-append` recibe un número y da un error. Las pruebas comprueban que la
llamada sea a `rotulo` y que su valor sea el que se escribió, aplicando `rotulo` al cdr de la lista
con `apply`.

**Parte C.** Se razona hacia atrás desde el `if`. Si `x` es impar, el resultado es 5, sin importar
`y`; si es par, es el producto `x · y`. Para 24 hace falta la rama del producto, así que `x` tiene
que ser par: `(4 6)`, `(2 12)` o `(-4 -6)` sirven. Un primer intento elige `(3 8)`, cuyo producto
es 24, pero 3 es impar, y el `if` ni mira el producto: vale 5. Para 5, el camino corto es la otra
rama: cualquier `x` impar, y cualquier `y`, como `(3 40)`; la condición sobre `y` impide la
respuesta `(5 1)`, que llega a 5 por el producto, y obliga a usar el `if`. La pregunta 9 pide
pensar en todas las respuestas a la vez: por la rama de 5 nunca se llega a 15, y por la del producto
`x` es par, y un par por cualquier entero da un par. 15 es impar, así que no hay ningún par de
enteros que sirva, y la respuesta es «no».

::: solucion 1-5-09
:::

## Ejercicio 1-5-10 — Errores de aridad y de tipo {#ejercicio-1-5-10}

### Parte A

`cuadrado` recibe exactamente un argumento, así que cualquier otra cantidad da el error: la lista
vacía, `'()`, o una de dos números. `distancia-1d` recibe exactamente dos: con uno, `'(4)`, faltan;
con tres, `'(4 1 7)`, sobran. En los tres casos el intérprete responde
`✗ cantidad incorrecta de argumentos: #<procedure>`.

### Parte B

| Expresión | Valor | El mensaje |
|---|---|---|
| `(cuadrado "3")` | error | `*: argumento de tipo incorrecto (se esperaba number): "3"` |
| `(string-length 'hola)` | error | `string-length` espera una cadena, y recibe un símbolo |
| `(string-append "a" 5)` | error | el intérprete del sitio nombra un procedimiento interno, `string->utf8`, que espera una cadena |
| `(cuadrado 3 4)` | error | `cantidad incorrecta de argumentos` |
| `(+ 1 #t)` | error | `+: argumento de tipo incorrecto (se esperaba number): #t` |
| `(string-length (number->string 345))` | `3` | `"345"` tiene tres caracteres |
| `(distancia-1d 3 "3")` | error | `-` recibe una cadena |
| `(car "lista")` | error | `car: argumento de tipo incorrecto (se esperaba pair)` |
| `(substring "lista" 1 3)` | `"is"` | los caracteres de las posiciones 1 y 2 |

**Leer el mensaje.** Un error de tipo nombra el procedimiento que recibió el valor equivocado, que
no siempre es el que se escribió en la expresión. En `(cuadrado "3")` se queja `*`, que está dentro
del cuerpo de `cuadrado`; en `(distancia-1d 3 "3")`, `-`. Para encontrar el error hay que seguir el
valor hasta el procedimiento que lo rechazó. Un error de aridad, en cambio, se produce al aplicar
el procedimiento que se escribió, antes de evaluar su cuerpo.

::: solucion 1-5-10
:::

## Ejercicio 1-5-11 — ¿Da error la definición? {#ejercicio-1-5-11}

Un `define` aceptado liga el nombre y no escribe nada en el intérprete: su respuesta es `nada`. Un
`define` que da un error no liga el nombre, y las formas siguientes lo ven sin definir.

| Forma | Respuesta | Por qué |
|---|---|---|
| `(define (precio-final p) (con-iva p))` | nada | el cuerpo no se evalúa al definir |
| `precio-final` | procedimiento | ya está definido |
| `(precio-final 100)` | error | al aplicarlo se evalúa `(con-iva p)`, y `con-iva` no existe |
| `(define (con-iva p) (* p 121/100))` | nada | |
| `(precio-final 100)` | `121` | ahora `con-iva` existe: 100 · 121/100 |
| `(define total (con-descuento 100))` | error | la segunda parte es una combinación, y se evalúa ahora |
| `(define (total-con-descuento) (con-descuento 100))` | nada | la segunda parte es un `lambda` |
| `(total-con-descuento)` | error | `con-descuento` todavía no existe |
| `(define (con-descuento p) (* p 9/10))` | nada | |
| `(total-con-descuento)` | `90` | 100 · 9/10 |

**Las formas 6 y 7** se parecen, y se comportan distinto. `(define total (con-descuento 100))` liga
`total` al **valor** de `(con-descuento 100)`, y para conocerlo tiene que aplicar `con-descuento`
ahora. `(define (total-con-descuento) (con-descuento 100))` liga el nombre a un **procedimiento**, y el
cuerpo se evalúa recién cuando alguien lo aplica. La primera da el error al definir; la segunda, al
aplicar antes de tiempo.

::: solucion 1-5-11
:::

## Ejercicio 1-5-12 — Un polinomio como función {#ejercicio-1-5-12}

**Ejemplos primero.** p(0) = −7; p(1) = 3 − 2 + 1 − 7 = −5; p(2) = 48 − 16 + 2 − 7 = 27. Con
q: q(0) = 4, q(1) = 2 + 5 − 1 + 4 = 10.

**Término por término.** Cada término es un producto: 3x⁴ es `(* 3 x x x x)`, y −2x³ es
`(* -2 x x x)`. El polinomio es la suma de los términos. Un término con signo menos se puede escribir
con el coeficiente negativo, como `-2`, o restando. Un primer intento escribe `(- x 7)` como último
término de la suma, y suma x dos veces:

```scheme
(define (p x)
  (+ (* 3 x x x x) (* -2 x x x) x (- x 7)))
(p 0)
(p 1)
```

`(p 0)` vale −7, bien, pero `(p 1)` vale −4: el término `x` aparece dos veces, una suelta y otra
dentro de `(- x 7)`. Dentro de una suma, `+ x - 7` se escribe con dos operandos, `x` y `-7`.

::: solucion 1-5-12
:::

### Otras soluciones

Con `expt`, cada potencia se escribe con su exponente, como en la fórmula: 3x⁴ es
`(* 3 (expt x 4))`.

La regla de Horner saca x factor común una y otra vez: 3x⁴ − 2x³ + x − 7 = x·(x²·(3x − 2) + 1) − 7.
Hace menos multiplicaciones, y la misma idea sirve para un polinomio de cualquier grado.

::: solucion 1-5-12 horner Con la regla de Horner
:::

## Ejercicio 1-5-13 — Volumen y superficie de un cubo {#ejercicio-1-5-13}

**Ejemplos primero.** Un cubo de lado 2 tiene volumen 2³ = 8, y un cubo de lado 3, 27. Sus caras
son seis cuadrados iguales: con lado 2, cada cara mide 2² = 4, y la superficie es 6 · 4 = 24; con
lado 3, 6 · 9 = 54. Lo que cambia de un ejemplo a otro es el lado, el único parámetro de los dos
procedimientos.

**El volumen.** Es el lado multiplicado por sí mismo tres veces, y `*` acepta los tres factores
juntos: `(* lado lado lado)`.

**La superficie.** Un primer intento confunde la superficie del cubo con el área de una cara:

```scheme
(define (superficie-cubo lado)
  (* lado lado))
(superficie-cubo 2)
```

Vale 4, y el ejemplo decía 24: falta contar las seis caras. El cuerpo es `(* 6 lado lado)`.

**Lados racionales.** Con lado 1/2, los resultados son exactos: el volumen es 1/8 y la superficie,
6 · 1/4 = 3/2.

::: solucion 1-5-13
:::

### Otras soluciones

El área de una cara, `(* lado lado)`, aparece en las dos fórmulas: un auxiliar `area-de-cara` la
nombra, y entonces el volumen es `(* (area-de-cara lado) lado)` y la superficie,
`(* 6 (area-de-cara lado))`.

## Ejercicio 1-5-14 — Primer y último carácter {#ejercicio-1-5-14}

**El primero.** Los caracteres de una cadena se numeran desde 0 (sección 1.3), así que el primero es
`(string-ref s 0)`.

**El último.** Una cadena de largo n tiene sus caracteres en las posiciones 0 a n − 1. Un primer
intento usa el largo como posición:

```scheme
(define (ultimo-caracter s)
  (string-ref s (string-length s)))
(ultimo-caracter "mate")
```

`"mate"` tiene largo 4 y su último carácter está en la posición 3: la 4 no existe, y el intérprete
responde `✗ valor fuera de rango: 4`. La posición correcta es `(- (string-length s) 1)`.

**La cadena vacía.** El enunciado pide una cadena no vacía, porque `""` no tiene ni primer ni último
carácter: `(string-ref "" 0)` da error. Con una cadena de un carácter, el primero y el último son el
mismo.

::: solucion 1-5-14
:::

### Otras soluciones

Una cadena se puede convertir en la lista de sus caracteres con `string->list` (sección 1.3), y
entonces el primero es el `car` y el último se busca con `list-ref`. Hace más trabajo, porque arma la
lista entera, pero muestra que los dos datos guardan lo mismo.

::: solucion 1-5-14 con-listas Con la lista de caracteres
:::

## Ejercicio 1-5-15 — Dos cadenas unidas por un guion bajo {#ejercicio-1-5-15}

**La expresión.** `string-append` une cualquier cantidad de cadenas, en orden. El guion bajo es una
cadena de un carácter, `"_"`, que va entre las dos: `(string-append primera "_" segunda)` vale
`"mate_cocido"`.

**El procedimiento.** La expresión sirve solo para `primera` y `segunda`. Para convertirla en un
procedimiento, los nombres que cambian pasan a ser parámetros: `a` y `b`. El cuerpo es la misma
expresión con los parámetros. Es el camino de la sección, de los productos concretos a `cuadrado`.
Un primer intento escribe el guion como carácter, `#\_`, y `string-append` lo rechaza: solo une
cadenas, y un carácter no lo es (sección 1.3).

**Cadenas vacías.** Con una cadena vacía el resultado sigue teniendo el guion: `"_x"`, `"_"`. El
enunciado no dice otra cosa, y es lo que hace la expresión.

::: solucion 1-5-15
:::

## Ejercicio 1-5-16 — Un guion bajo en la posición i {#ejercicio-1-5-16}

**Ejemplos primero.** En `"rosario"`, con i = 4, los caracteres de las posiciones 0 a 3 son `"rosa"`
y los de la 4 en adelante son `"rio"`. El resultado es `"rosa_rio"`: lo de antes de i, el guion, y
lo de i en adelante.

**Las dos partes.** `(substring s 0 i)` da los caracteres de las posiciones 0 a i − 1, y
`(substring s i (string-length s))`, los de i hasta el final (sección 1.3). El cuerpo une las dos
partes con el guion en medio.

**Qué posiciones valen.** Con i = 0 la primera parte es vacía, y el guion queda al principio; con
i igual al largo, la segunda parte es vacía, y el guion queda al final. Una cadena de largo n admite
n + 1 posiciones, de 0 a n. La cadena vacía admite una sola, la 0, y el resultado es `"_"`. Con una
posición mayor que el largo, `substring` da un error, y las pruebas lo comprueban con
`probar-error`. El enunciado no dice qué hacer en ese caso; la sección 1.6 muestra cómo devolver otra
cosa con un condicional.

::: solucion 1-5-16
:::

## Ejercicio 1-5-17 — Sin el carácter de la posición i {#ejercicio-1-5-17}

**Ejemplos primero.** En `"carta"`, sin la posición 1 queda `"crta"`: lo de antes de la posición 1,
`"c"`, y lo de después, `"rta"`. Lo de después empieza en i + 1.

**Un primer intento** copia el ejercicio anterior y deja la segunda parte desde i:

```scheme
(define (sin-caracter s i)
  (string-append (substring s 0 i)
                 (substring s i (string-length s))))
(sin-caracter "carta" 1)
```

Vale `"carta"`: une las dos partes sin quitar nada. La segunda tiene que empezar en `(+ i 1)`.

**Qué valores de i son válidos.** Hace falta que exista un carácter en la posición i: de 0 a n − 1.
Con i = n, la segunda parte iría de n + 1 a n, y `substring` da un error. La cadena vacía no tiene
ninguna posición válida. Las pruebas comprueban los dos errores con `probar-error`.

::: solucion 1-5-17
:::

## Ejercicio 1-5-18 — La ganancia del cine, con constantes {#ejercicio-1-5-18}

**Qué es cada número.** Antes de reemplazar, se lee qué significa cada número del programa: 5000 es
el precio de referencia; 120, la gente que va a ese precio; 15/100, cuántas personas más van por
cada peso de rebaja, es decir, 15 por cada 100; 180000, el costo fijo de una función; 40, lo que
cuesta cada asistente. Cada uno recibe un nombre que lo explica.

**El reemplazo.** Se cambia cada número por su nombre, uno a la vez, y después de cada cambio se
ejecuta y se comprueba que las ganancias no cambian: a $5000, la ganancia es 415200; a $3000,
1063200. Las pruebas comparan con esos valores, que el programa original ya daba.

**Para qué sirve.** Si el costo por asistente sube a $55, con las constantes se cambia una línea;
con los números sueltos, hay que encontrar cada 40 del programa y decidir si es ese 40 o otro. Un
número que aparece sin nombre en el código se llama a veces **número mágico**.

**Lo que Verificar no ve.** Las pruebas comprueban las constantes y las ganancias. Que los
procedimientos usen las constantes y no los números lo controla quien resuelve.

::: solucion 1-5-18
:::

## Ejercicio 1-5-19 — Una carta como cadena {#ejercicio-1-5-19}

**`carta`.** Las tres partes ya están escritas, y cada una termina con su espacio o su punto. `carta`
las une con `string-append`, cada una aplicada a los parámetros que necesita: `saludo` al nombre,
`cuerpo` al nombre y al apellido, `despedida` a la firma. Un primer intento pasa a `cuerpo` los
parámetros en otro orden, `(cuerpo apellido nombre)`, y la carta dice «La familia Ana ganó la rifa
del club, Pérez.»: los parámetros se ligan por su posición, no por su nombre.

**Las constantes.** `destinataria`, `apellido` y `firma` son cadenas con nombre, y
`carta-para-marta` aplica `carta` a esas tres constantes. Dentro de `carta`, el parámetro `apellido`
y la constante `apellido` son variables distintas, con el mismo nombre: el parámetro tapa a la
constante mientras se evalúa el cuerpo, y vale el argumento que se pasó.

**Sin salida.** La versión original imprime la carta. Aquí `carta` devuelve una cadena, que el
intérprete escribe como valor: el mismo texto, sin efectos laterales.

::: solucion 1-5-19
:::

## Ejercicio 1-5-20 — El cuadrado de una suma {#ejercicio-1-5-20}

Con 2 y 3, la suma es 5 y su cuadrado 25. Un primer intento suma los cuadrados,
`(+ (* a a) (* b b))`, que da 13: es otro número, el de la hipotenusa. «El cuadrado de una suma»
dice que primero se suma y después se eleva: `(* (+ a b) (+ a b))`.

::: solucion 1-5-20
:::

### Otras soluciones

Con un auxiliar `cuadrado`, la suma se escribe una sola vez, y el nombre dice lo que pide el
enunciado: `(cuadrado (+ a b))`.

La fórmula desarrollada, (a + b)² = a² + 2ab + b², da lo mismo. Que las dos versiones pasen las
mismas pruebas es una comprobación de la fórmula.

::: solucion 1-5-20 desarrollado Desarrollado
:::

## Ejercicio 1-5-21 — La deuda y la pizza {#ejercicio-1-5-21}

**`deuda`.** Una porción vale la octava parte del precio, y quien comió `porciones` paga eso
multiplicado: `(* porciones (/ precio 8))`. Dos llamadas propias para probar: con 4 porciones de una
pizza de $10000, la deuda es 5000; con 8, la pizza entera.

**`area-pizza`.** El radio es la mitad del diámetro, y el área es π·r². Un primer intento usa el
diámetro como radio, y da cuatro veces el área: con 2 cm de diámetro, 4π en lugar de π.

**`precio-por-cm2`.** Es el precio dividido por el área, y usa `area-pizza`. Una pizza de 40 cm a
$16000 sale unos 12.73 pesos por cm². Una de 30 cm a $12000 es más barata, pero sale más cara por
cm², unos 16.98 pesos: su diámetro es tres cuartos del de la grande, y su área, (3/4)² = 9/16, poco
más de la mitad, mientras que su precio es tres cuartos del de la grande.

::: solucion 1-5-21
:::

## Ejercicio 1-5-22 — Ángulos de un polígono y suma de 1 a n {#ejercicio-1-5-22}

**Los ángulos.** Un triángulo suma 180°, y un cuadrilátero, 360°. Desde un vértice, un polígono de
n lados se divide en n − 2 triángulos: la suma es 180 · (n − 2).

**La suma de 0 a n.** La fórmula de Gauss es n · (n + 1) / 2: los números de 0 a n, sumados con los
mismos en orden inverso, dan n + 1 parejas que suman n cada una. El enunciado pide el resultado
como entero exacto, porque la suma de enteros es un entero. Un primer intento multiplica por `0.5`
en lugar de dividir por 2:

```scheme
(define (suma-hasta n)
  (* n (+ n 1) 0.5))
(suma-hasta 4)
```

Vale `10.0`, el número correcto pero inexacto, porque `0.5` lo es (sección 1.2), y Verificar marca
✘ las pruebas de `suma-hasta`, que esperan enteros exactos. Con `(/ (* n (+ n 1)) 2)`, el resultado
es exacto: `/` de dos enteros da un racional, y como n · (n + 1) es siempre par, ese racional es un
entero. La sección 1.8 escribe la misma suma con recursión, `suma-hasta`, y la compara con esta.

::: solucion 1-5-22
:::

## Ejercicio 1-5-23 — Posición en función del tiempo {#ejercicio-1-5-23}

**Las componentes.** `cos` y `sin` son primitivas, y reciben el ángulo en radianes. Con ángulo 0 el
proyectil sale horizontal: toda la rapidez es horizontal. A 90°, que son π/2 radianes, sale vertical.

**Altura y distancia.** Cada fórmula usa una componente, que ya tiene su procedimiento: la altura
aplica `velocidad-vertical`, y la distancia, `velocidad-horizontal`. Con 20 m/s hacia arriba, al
segundo la altura es 20 − 9.8/2 = 15.1 m, y a los dos segundos, 40 − 19.6 = 20.4 m. Un primer
intento escribe `(/ g t t 2)` para g·t²/2, y divide por t en lugar de multiplicar.

**La partícula.** x₀ + v₀·t + a·t²/2 es una suma de tres términos. Con a = 0 es un movimiento
uniforme: desde 10 m, a 3 m/s, a los 4 s está en 22 m.

**Las pruebas** usan ángulos cuyo seno o coseno se conoce: π se calcula como `(* 4 (atan 1))`, y
π/3 (60°) tiene coseno 1/2. Todas usan `probar-aprox`, porque `sin` y `cos` dan resultados inexactos.

::: solucion 1-5-23
:::

## Ejercicio 1-5-24 — Área y perímetro en una lista {#ejercicio-1-5-24}

**Un resultado de dos números.** Un procedimiento devuelve un solo valor, pero ese valor puede ser una
lista: `(list area perimetro)`. Quien lo usa saca cada número con `car` y `cadr`.

**El rectángulo.** Los lados llegan en una lista, así que el cuerpo los saca con `car` y `cadr`. Un
primer intento declara dos parámetros, `(medidas-rectangulo largo ancho)`, y la llamada
`(medidas-rectangulo '(3 4))` da el error de aridad: recibe un solo argumento, la lista.

::: solucion 1-5-24
:::

## Ejercicio 1-5-25 — Proyecciones de una terna {#ejercicio-1-5-25}

**Ejemplos primero.** Con la terna `(rojo 7 "si")`, `(primera '(rojo 7 "si"))` vale `rojo`,
`(segunda …)` vale `7` y `(tercera …)` vale `"si"`. Una terna siempre tiene tres elementos, así que
hay un solo caso: no hace falta pensar qué pasa con una lista más corta.

**La forma del dato.** Una lista es una cadena de pares (sección 1.3): `(rojo 7 "si")` es
`(rojo . (7 . ("si" . ())))`. Cada elemento es el car de algún par, y se llega a ese par con `cdr`:

- `primera` es el car de la terna: `(car terna)`;
- `(cdr terna)` es `(7 "si")`, y `segunda` es su car: `(car (cdr terna))`;
- `(cdr (cdr terna))` es `("si")`, y `tercera` es su car.

**Un primer intento** de `tercera` se queda en el resto del resto:

```scheme
(define (tercera terna)
  (cdr (cdr terna)))
(tercera '(rojo 7 "si"))
```

Vale `("si")`, la lista que **contiene** al tercer elemento, y no el elemento. Falta un `car`:
`(car (cdr (cdr terna)))`.

**Elementos de cualquier tipo.** Los procedimientos no miran los elementos, solo los pasan: la
tercera de `(1 2 (3 4))` es la lista `(3 4)`.

::: solucion 1-5-25
:::

### Otras soluciones

Con las composiciones abreviadas de la sección 1.3, `segunda` es `(cadr terna)` y `tercera`,
`(caddr terna)`.

## Ejercicio 1-5-26 — Un par incrementado {#ejercicio-1-5-26}

El resultado es un par nuevo, armado con `cons`: su car es el car del argumento más 1, y su cdr, el
cdr más 1. Un primer intento usa `list` en lugar de `cons`, y de `(3 . 7)` arma `(4 8)`, una lista
de dos elementos, que no es el par `(4 . 8)` (sección 1.3). El par original no cambia: Scheme arma
uno nuevo, y por eso `(par-incrementado (par-incrementado '(5 . 5)))` vale `(7 . 7)`.

::: solucion 1-5-26
:::

## Ejercicio 1-5-27 — Tres distancias {#ejercicio-1-5-27}

**Ejemplos primero.** De (0, 0) a (3, 4), dx = 3 y dy = 4. La euclídea es la del ejercicio 1-5-03,
5. La de Manhattan es la que se recorre por calles en cuadrícula: 3 + 4 = 7. La de Chebyshev es la
que cuenta los movimientos de un rey de ajedrez: el mayor de los dos, 4.

**Valores absolutos.** Manhattan y Chebyshev usan las diferencias sin signo, con `abs`. Sin él,
de (−2, 3) a (2, −3), las diferencias son 4 y −6, y la suma daría −2.

::: solucion 1-5-27
:::

### Otras soluciones

Las diferencias aparecen en las tres distancias. La alternativa las escribe una vez, como
procedimientos auxiliares `dx` y `dy` que reciben los dos puntos.

::: solucion 1-5-27 con-auxiliares Con auxiliares
:::

## Ejercicio 1-5-28 — Variables calculadas {#ejercicio-1-5-28}

Cada `define` evalúa su expresión en el momento, con los nombres que ya existen, y liga el nombre al
valor. Por eso el orden importa: `votos-emitidos` usa `votos-validos`, que tiene que estar definido
antes.

- **Temperaturas.** La amplitud es `(- maxima minima)`, 15. La media, `(/ (+ minima maxima) 2)`, vale
  `37/2`, exacta. La máxima en Fahrenheit sigue la fórmula del ejercicio 1-5-02.
- **Elección.** Los porcentajes son sobre los votos válidos, y los tres suman 100: una buena prueba
  de que el denominador es el mismo. El de los votos en blanco es sobre los emitidos. Con datos
  enteros los porcentajes son racionales exactos; `exact->inexact` los convierte a decimales para
  leerlos.

**Lo que Verificar no ve.** Las pruebas comparan con expresiones hechas con los mismos nombres, así
que un número escrito a mano pasa mientras no cambien los datos. Para comprobarlo, se puede cambiar
`maxima` o los votos y verificar otra vez.

::: solucion 1-5-28
:::

## Ejercicio 1-5-29 — Mínimo común múltiplo {#ejercicio-1-5-29}

**Ejemplos primero.** El mínimo común múltiplo de 4 y 6 es el menor número que es múltiplo de los
dos. Los múltiplos de 4 son 4, 8, 12, 16…, y los de 6, 6, 12, 18…: el primero que aparece en las
dos listas es 12. Con 7 y 5, que no tienen divisores comunes, es el producto, 35. Con 9 y 3, como 3
divide a 9, es 9.

**Un primer intento** toma el producto, que siempre es múltiplo de los dos:

```scheme
(define (mcm a b)
  (* a b))
(mcm 7 5)
(mcm 4 6)
```

Con 7 y 5 da 35, bien, pero con 4 y 6 da 24, que es múltiplo común, pero no el menor. El producto
cuenta dos veces lo que los números tienen en común: el 2, que divide a 4 y a 6.

**El mcd.** Lo que tienen en común es justamente el máximo común divisor, y para dos enteros
positivos el producto es igual al mcd por el mcm: 4 · 6 = 24 = 2 · 12, y 12 · 18 = 216 = 6 · 36.
Se despeja el mcm, y el producto se divide por `(gcd a b)`: `(/ (* a b) (gcd a b))`. La división es
exacta, porque el mcd divide al producto. Los casos de los ejemplos siguen valiendo: con 7 y 5 el mcd
es 1, y el resultado es el producto; con 9 y 3, el mcd es 3, y `(mcm 9 3)` vale 27/3, es decir, 9.

**Lo que Verificar no ve.** Las pruebas comparan valores, así que `(lcm a b)`, la alternativa de
abajo, pasa todas. Que se use `gcd` lo controla quien resuelve.

::: solucion 1-5-29
:::

### Otras soluciones

R5RS trae `lcm`, el mínimo común múltiplo, como primitiva. El ejercicio pide escribirlo con `gcd`
para practicar, pero en un programa se usa la primitiva.

::: solucion 1-5-29 con-lcm Con lcm
:::

## Ejercicio 1-5-30 — Cuatro bits a decimal {#ejercicio-1-5-30}

Cada bit vale una potencia de 2 según su posición, empezando por 2⁰ = 1 a la derecha: 1011 es
1·8 + 0·4 + 1·2 + 1·1 = 11. El procedimiento recibe los cuatro bits como argumentos sueltos y suma
cada uno multiplicado por su peso. Un primer intento da los pesos en el orden inverso,
`(+ b3 (* b2 2) (* b1 4) (* b0 8))`, y 1011 vale 13: el bit más significativo es el primero, y vale 8.

::: solucion 1-5-30
:::

### Otras soluciones

Con `expt`, los pesos se escriben como potencias de 2, como en la explicación: el primer término es
`(* b3 (expt 2 3))`.

Con la regla de Horner, la misma del ejercicio 1-5-12: se empieza por el bit más significativo y, en
cada paso, se duplica lo acumulado y se suma el bit siguiente.

::: solucion 1-5-30 horner Con la regla de Horner
:::

## Ejercicio 1-5-31 — Jerigonza {#ejercicio-1-5-31}

**Ejemplos primero.** `"gato"` se separa en la primera letra, `"g"`, y el resto, `"ato"`. El
resultado es el resto, la primera letra y `"ay"`: `"atogay"`.

**Un primer intento** saca la primera letra con `string-ref`:

```scheme
(define (en-jerigonza palabra)
  (string-append (substring palabra 1 (string-length palabra))
                 (string-ref palabra 0)
                 "ay"))
(en-jerigonza "gato")
```

`string-ref` devuelve un **carácter**, `#\g`, y `string-append` solo une cadenas: el intérprete
responde con un error de tipo. Hay dos arreglos: sacar la primera letra como cadena, con
`(substring palabra 0 1)`, o convertir el carácter en cadena con `string`.

**Una palabra de una letra.** El resto es la cadena vacía, `(substring "a" 1 1)`, y el resultado es
`"aay"`. La sección 1.6 escribe una jerigonza con reglas distintas según la letra inicial
(ejercicio 1-6-48).

::: solucion 1-5-31
:::

### Otras soluciones

Con `string-ref` y `string`, el segundo arreglo.

::: solucion 1-5-31 con-string-ref Con string-ref
:::

## Ejercicio 1-5-32 — Días a minutos e hipotenusa {#ejercicio-1-5-32}

**`raiz-mayor`.** Es la `raiz-mayor` del ejercicio 1-4-01, con a, b y c como parámetros en lugar de
constantes. La raya de fracción alcanza al numerador entero: la división envuelve la suma. Con
x² − 5x + 6 = (x − 2)·(x − 3), las raíces son 2 y 3, y la fórmula con +√ da 3, la mayor.

**Por qué a > 0.** La raíz con +√ es la mayor solo si el denominador, 2·a, es positivo. Con a < 0,
dividir por un número negativo invierte el orden: −x² + 5x − 6 = 0 tiene las mismas raíces, y
`(raiz-mayor -1 5 -6)` vale `2.0`, la menor. Por eso el enunciado pide a > 0. Tampoco se llama
`raiz-positiva`, porque la mayor puede ser negativa: las raíces de x² + 5x + 6 son −2 y −3, y
`(raiz-mayor 1 5 6)` vale `-2.0`. Las pruebas incluyen ese caso.

**`minutos`.** Un día tiene 24 horas de 60 minutos: `(* dias 24 60)`. Con medio día, `1/2`, el
resultado es exacto, 720.

**`hipotenusa`.** Con catetos 3 y 4, la hipotenusa es √(3² + 4²) = √25 = 5; con 8 y 15,
√(64 + 225) = √289 = 17. Un primer intento olvida los cuadrados y saca la raíz de la suma de los
catetos:

```scheme
(define (hipotenusa a b)
  (sqrt (+ a b)))
(hipotenusa 3 4)
```

Vale `2.6457513110645907`, la raíz de 7, y no 5. Cada cateto se eleva al cuadrado antes de sumar:
`(sqrt (+ (* a a) (* b b)))`. Es la hipotenusa del ejemplo de la sección, en una sola expresión, sin
los auxiliares `cuadrado` y `suma-de-cuadrados`. El resultado es inexacto, `5.0`, porque `sqrt` lo
es en el sitio, y las pruebas usan `probar-aprox`.

::: solucion 1-5-32
:::

## Ejercicio 1-5-33 — Operadores con otro nombre {#ejercicio-1-5-33}

### Parte A

`(define mas +)` liga el nombre nuevo `mas` al procedimiento de sumar, y `(define por *)`, `por` al
de multiplicar. Al aplicar `(lambda (+ *) cuerpo)` a `por` y a `mas`, los argumentos se ligan a los
parámetros en orden: dentro del cuerpo, el **nombre** `+` vale el procedimiento de multiplicar, y
`*`, el de sumar. Los procedimientos no cambian: cambia qué procedimiento nombra cada nombre, y solo
mientras se evalúa el cuerpo. Así se evalúa la pregunta 1:

```text
((lambda (+ *) (+ 2 3)) por mas)
⇒ (+ 2 3)        ; el cuerpo, con + ligado al producto y * a la suma
⇒ 6              ; 2 · 3
```

| Cuerpo | Valor | Por qué |
|---|---|---|
| `(+ 2 3)` | `6` | `+` nombra la multiplicación |
| `(* 2 3)` | `5` | `*` nombra la suma |
| `(mas 2 3)` | `5` | `mas` no es un parámetro: sigue siendo la suma |
| `(+ (* 1 2) 3)` | `9` | `(* 1 2)` suma, 3; `(+ 3 3)` multiplica, 9 |
| `(- (+ 4 5) (* 4 5))` | `11` | 4·5 = 20, 4 + 5 = 9, y `-` no cambió: 20 − 9 |

**Por qué no `(define + *)`.** El intercambio se podría escribir con `define` en el nivel superior,
como `(define + *)`. Pero en R5RS, un `define` de un nombre que ya está ligado es una
**asignación** disfrazada: cambia el valor de `+` para todo lo que sigue, igual que `set!`, que el
capítulo 2 muestra como lo que rompe la transparencia referencial. Por eso el curso nunca redefine
una primitiva en el nivel superior. Los intérpretes, además, no coinciden: el del sitio lo acepta, y
DrRacket con el lenguaje R5RS lo rechaza (`define-values: assignment disallowed; cannot re-define a
constant`). Un parámetro, en cambio, cambia lo que nombra `+` solo dentro de un cuerpo.

### Parte B

Un parámetro puede llamarse como cualquier nombre, también `+` o `car`. Dentro del cuerpo, el
parámetro tapa a la primitiva, y vale el argumento.

| Expresión | Valor | Por qué |
|---|---|---|
| `((lambda (+) (+ 4 5)) *)` | `20` | `+` vale la multiplicación |
| `((lambda (+ x) (+ x x)) list 'eco)` | `(eco eco)` | `+` vale `list` |
| `((lambda (+) (- 10 (+ 2 3))) max)` | `7` | `(+ 2 3)` es `(max 2 3)`, 3 |
| `((lambda (x +) (+ x)) 3 -)` | `-3` | `+` vale la resta, y con un argumento da el opuesto |
| `((lambda (car) (car '(1 2))) cdr)` | `(2)` | `car` vale `cdr` |
| `((lambda (+) (+ 1 2)) 7)` | error | `+` vale 7, que no es un procedimiento |

**Para qué sirve.** Nada de esto conviene en un programa, porque confunde a quien lo lee. Pero
muestra que `+` no tiene nada de especial: es un nombre como cualquier otro, ligado a un
procedimiento (sección 1.1), y la regla de la combinación evalúa el operador buscando el valor de
ese nombre en el momento.

### Parte C

`(define potencia-2 al-cuadrado)` evalúa su segunda parte, el nombre `al-cuadrado`, y liga
`potencia-2` a su valor: el mismo procedimiento, no una copia ni el nombre. Por eso
`(potencia-2 7)` vale 49 y `(eq? potencia-2 al-cuadrado)` vale `#t`: son dos nombres para un solo
procedimiento.

Las preguntas 14 y 15 suponen que después se escribe otra definición de `al-cuadrado`:

```scheme sin-ejecutar
(define al-cuadrado (lambda (x) (* x x)))
(define potencia-2 al-cuadrado)
(define al-cuadrado (lambda (x) (+ x 2)))
(al-cuadrado 7)     ; ⇒ 9
(potencia-2 7)      ; ⇒ 49
```

La nueva definición liga `al-cuadrado` a otro procedimiento, el que suma 2, y `(al-cuadrado 7)`
vale 9. Pero `potencia-2` no cambia: guarda el procedimiento que valía `al-cuadrado` cuando se
definió, y sigue elevando al cuadrado, 49. La respuesta sería otra si `potencia-2` se hubiera
definido con un cuerpo que nombra a `al-cuadrado`, `(define (potencia-2 x) (al-cuadrado x))`:
como en «Nombres que todavía no existen», el nombre se busca al aplicar, y daría 9.

La tabla del ejercicio no ejecuta la segunda definición, por la misma razón que no tiene
`(define + *)`: redefinir un nombre es una asignación disfrazada, y el curso no la usa. Por eso las
dos últimas preguntas se eligen en un menú: sirven para ver qué guarda un nombre, y se responden sin
necesidad de ejecutar nada.

::: solucion 1-5-33
:::

## Ejercicio 1-5-34 — Un procedimiento aplicado a sí mismo {#ejercicio-1-5-34}

En cada caso se reemplaza la aplicación de `doble-con` por su cuerpo, `(f x x)`, con `f` y `x`
ligados a los argumentos.

- **1.** `(doble-con + 21) ⇒ (+ 21 21) ⇒ 42`.
- **2.** `(doble-con doble-con +)` liga `f` a `doble-con` y `x` a `+`:

  ```text
  (doble-con doble-con +)
  ⇒ (doble-con + +)
  ⇒ (+ + +)
  ```

  y `+` no suma procedimientos: error.
- **3.** `(doble-con doble-con doble-con)` liga `f` y `x` a `doble-con`, y el cuerpo es
  `(doble-con doble-con doble-con)`, **la misma expresión del principio**. Cada paso lleva de nuevo
  al mismo lugar, y la evaluación no termina nunca: la respuesta es `no-termina`. En un bloque, el
  intérprete del sitio la corta a los pocos segundos, o se detiene con **Detener**. La tabla la
  ejecuta con un límite de cinco segundos, y una evaluación que lo supera cuenta como una que no
  termina.
- **4.** `(doble-con (lambda (a b) 'x) doble-con)` aplica el `lambda` a `doble-con` dos veces, y el
  `lambda` ignora sus argumentos: `x`.
- **5.** `(doble-con (lambda (a b) a) car)` vale `car`, porque el `lambda` devuelve su primer
  argumento. La combinación de afuera aplica `car` a `'(1 2)`: 1.
- **6.** `(doble-con (lambda (a b) (doble-con + a)) 3)` aplica el `lambda` a 3 y 3, y su cuerpo es
  `(doble-con + 3)`, que vale 6.

**Un procedimiento que se aplica a sí mismo** es la base de la recursión en el cálculo lambda, donde
no hay `define` para nombrar una función. El capítulo 6 vuelve sobre esta expresión: en notación de
la cátedra, es parecida a $(\lambda x.(x\,x)\;\lambda x.(x\,x))$, cuya reducción tampoco termina.

::: solucion 1-5-34
:::

## Ejercicio 1-5-35 — El peso de cada tarea {#ejercicio-1-5-35}

**Ejemplos primero.** Con dos trabajos y p = 1, los dos valen lo mismo: 50 y 50. Con cuatro y
p = 2, el primero vale el doble que cada uno de los otros tres: si los otros valen 20, el primero
vale 40, y 40 + 3 · 20 = 100. Con cinco y p = 1/2, el primero vale la mitad que cada uno de los
otros cuatro.

**Un primer intento** reparte los 100 puntos en partes iguales, y después ajusta el primero:

```scheme
(define (peso-de-los-otros n p)
  (/ 100 n))
(define (peso-del-primero n p)
  (* p (peso-de-los-otros n p)))
(+ (peso-del-primero 5 1/2) (* 4 (peso-de-los-otros 5 1/2)))
```

Con cinco trabajos y p = 1/2, los otros valen 20 y el primero 10, pero el total es 10 + 4 · 20 = 90,
no 100. Solo da bien con p = 1, cuando todos valen lo mismo: el reparto tiene que tener en cuenta p
desde el principio.

**La ecuación.** Si cada uno de los otros vale w, el primero vale p·w, y los otros n − 1 valen w
cada uno. Juntos suman 100: p·w + (n − 1)·w = 100. Sacando w factor común,
(p + n − 1)·w = 100, y w = 100 / (p + n − 1). Con cinco y p = 1/2, w = 100 / (9/2) = 200/9, unos
22.2 puntos, y el primero vale la mitad, 100/9. Con cuatro y p = 2, w = 100 / 5 = 20, como en el
ejemplo.

**El código.** `peso-de-los-otros` es la fórmula de w, `(/ 100 (+ p (- n 1)))`, y
`peso-del-primero` es p por ese valor, que se calcula aplicando el otro procedimiento. Con p y n
exactos, los resultados son racionales exactos.

**Una ambigüedad.** El enunciado no dice qué pasa con n = 1. La fórmula da w = 100/p, que no es el
peso de ningún trabajo, porque no hay otros; el primero vale p·w = 100, que sí es correcto. Las
pruebas usan n ≥ 2.

**Comprobar.** Las pruebas verifican que el primero más los otros sumen 100, para cualquier n y p.
Es una prueba que no necesita conocer el resultado, solo una propiedad que tiene que cumplir, y
también descubre el error del primer intento.

::: solucion 1-5-35
:::

## Ejercicio 1-5-36 — Sucesiones por fórmula {#ejercicio-1-5-36}

**Capital: ejemplos primero.** Con $1000 al 5 % anual, después de un año hay 1000 · 1.05 = 1050.
El segundo año, el 5 % se calcula sobre 1050, no sobre 1000: 1050 · 1.05 = 1102.5. Eso es el
interés compuesto: cada año se gana interés también sobre el interés de los años anteriores.

**Un primer intento** suma el 5 % de los 1000 una vez por año, que es el interés simple:

```scheme
(define (capital inicial tasa anios)
  (* inicial (+ 1 (* tasa anios))))
(capital 1000 0.05 2)
(capital 1000 0.05 10)
```

A los dos años da 1100.0 en lugar de 1102.5, y a los diez, 1500.0 en lugar de unos 1628.89: la
diferencia crece con los años. En el interés compuesto, el capital **se multiplica** por (1 + tasa)
cada año: después de un año es inicial·(1 + tasa), después de dos, inicial·(1 + tasa)², y después de
n, inicial·(1 + tasa)ⁿ. La potencia se escribe con `expt`. Con 0 años, `(expt 1.05 0)` vale 1, y el
capital no cambia. Con tasa 1, el 100 %, el capital se duplica cada año: 500, 1000, 2000, 4000.

**Fibonacci: ejemplos primero.** Los términos 0 a 6 son 0, 1, 1, 2, 3, 5 y 8; el término 10 es 55,
y el 20, 6765. La sucesión se define sumando los dos términos anteriores, lo que pide recursión
(sección 1.8). La fórmula de Binet da el término n sin calcular los anteriores, y se escribe tal
cual, con `sqrt` y `expt`:

```scheme
(define (fibonacci n)
  (/ (- (expt (/ (+ 1 (sqrt 5)) 2) n)
        (expt (/ (- 1 (sqrt 5)) 2) n))
     (sqrt 5)))
(fibonacci 6)
(fibonacci 10)
(fibonacci 71)
```

**Nunca da un entero exacto.** Como `sqrt` es inexacta en el sitio, el resultado siempre es
inexacto: `(fibonacci 6)` vale `8.0`, y `(fibonacci 10)` ni siquiera es entero,
`55.00000000000001`. Por eso las pruebas usan `probar-aprox`. Redondeado, el resultado da el término
correcto hasta n = 70. Para n más grande, el error de redondeo pasa de media unidad, y la fórmula
deja de redondear al entero correcto: el término 71 es 308061521170129, y `(fibonacci 71)` vale
`308061521170129.6`, que redondea a …130. Una versión recursiva, que suma enteros exactos, no tiene
ese problema.

**El cociente.** Se aplica `fibonacci` dos veces: `(/ (fibonacci (+ n 1)) (fibonacci n))`. Con n = 1,
1/1; con n = 5, 8/5 = 1.6. Con n = 30, el cociente es 1346269/832040, que se escribe
`1.6180339887505408`, y φ es `1.618033988749895`. La diferencia es de unos 6.5·10⁻¹³: las cifras
escritas coinciden hasta el décimo decimal, y el cociente aproxima φ con un error menor que una unidad
del duodécimo. No es un error de redondeo: el cociente exacto de los dos enteros da lo mismo. Al
crecer n, la diferencia sigue achicándose. La razón: ψ vale −0.618…, y ψⁿ se acerca a 0, así que
cada término es casi φⁿ/√5, y el cociente de dos consecutivos es casi φ. Escrito al revés,
`(/ (fibonacci n) (fibonacci (+ n 1)))`, el cociente se acerca a 1/φ, unos 0.618.

::: solucion 1-5-36
:::

### Otras soluciones

La raíz de 5, φ y ψ se calculan una vez y se nombran, en lugar de calcularse en cada llamada.

::: solucion 1-5-36 con-constantes Con constantes
:::
