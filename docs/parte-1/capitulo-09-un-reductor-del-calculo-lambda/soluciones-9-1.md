---
search: false
---

# Soluciones de la sección 9.1

Soluciones de los ejercicios de la sección «[9.1 Leer la notación de la cátedra](./seccion-9-1.md)»
del [capítulo 9](./index.md): los dos ★ del texto y los de su [práctica](./practica-9-1.md), en el
orden de la práctica.

## Ejercicio 9-1-01 — Fichas {#ejercicio-9-1-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(fichas "x")` | `(x)` |
| `(fichas "λx.x")` | `(λ x #\. x)` |
| `(fichas "λx.(x y)")` | `(λ x #\. #\( x y #\))` |
| `(fichas "  λ x . ( x   y )  ")` | `(λ x #\. #\( x y #\))` |
| `(fichas "(suma1 x)")` | `(#\( suma1 x #\))` |
| `(fichas "xy")` | `(xy)` |
| `(fichas "x y")` | `(x y)` |
| `(fichas "")` | `()` |
| `(fichas "λx.(x+y)")` | `#f` |
| `(fichas "λx.1")` | `#f` |

Los espacios no cambian nada, salvo entre dos nombres: `"xy"` es un nombre y `"x y"` son dos. Una
cifra puede estar dentro de un nombre, como en `suma1`, pero no empezarlo: en `"λx.1"`, el `1` no es
el principio de ninguna ficha.

**Los casos.** `fichas` pasa la cadena a una lista de caracteres con `string->list`, y una auxiliar,
`fichas-de-caracteres`, la recorre. Los casos salen de la forma de la lista: vacía, o un primer
carácter y el resto. El primer carácter, a su vez, es de una de cinco clases: un espacio, la λ, un
punto o un paréntesis, una letra, o cualquier otra cosa.

**El diseño en cuatro pasos**, con `"λx.x"`:

1. El resultado esperado es `(λ x #\. x)`.
2. El primer carácter es `#\λ`, y el resto, los caracteres de `"x.x"`.
3. Se supone que la función ya da las fichas del resto: `(x #\. x)`.
4. La λ da el símbolo `λ`, que va adelante con `cons`.

Una letra es distinta: no da una ficha por carácter, porque el nombre puede tener varios. Ahí se usa
`nombre-y-resto`, que lee el nombre entero y deja el resto, y la recursión sigue desde **ese** resto,
no desde el `cdr`.

**Una versión intermedia que falla.** Con el diseño de arriba, sin pensar en el `#f`:

```scheme sin-ejecutar
(define (fichas-de-caracteres cs)
  (cond ((null? cs) '())
        ((char=? (car cs) #\space) (fichas-de-caracteres (cdr cs)))
        ((char=? (car cs) #\λ) (cons 'λ (fichas-de-caracteres (cdr cs))))
        ((puntuacion? (car cs)) (cons (car cs) (fichas-de-caracteres (cdr cs))))
        ((letra? (car cs))
         (let ((leido (nombre-y-resto cs)))
           (cons (car leido) (fichas-de-caracteres (cdr leido)))))
        (else #f)))
```

Con `"λx.x"` funciona. Con `"λx.x;"` da `(λ x #\. x . #f)`: el `;` del final da `#f`, y cada llamada
que vuelve le agrega su ficha adelante con `cons`, como si `#f` fuera una lista. El resultado es un
par con `#f` al final, que no es una lista ni es `#f`. Un `#f` del resto tiene que pasar sin
cambios, y eso hace `agregada`: agrega la ficha solo si el resto es una lista. Como la lista vacía
también es verdadera en un `if`, `agregada` la distingue bien de `#f`.

**Otra versión que falla.** Con `char-alphabetic?` en lugar de `letra?` en `nombre-y-resto`, y la
pregunta por la letra antes que la pregunta por la λ, `"λx.x"` da `(λx #\. x)`: la λ es una letra
griega, y el nombre se la lleva. Con la λ preguntada primero funciona, pero acepta también
mayúsculas y letras con tilde, que el enunciado excluye. Por eso el bloque trae `letra?`, que solo
mira de la `a` a la `z`.

::: solucion 9-1-01
:::

**Lo que Verificar no ve.** Las pruebas no usan mayúsculas, letras con tilde, tabuladores ni saltos
de línea: una solución con `char-alphabetic?` o `char-whitespace?`, de la sección 1.6, que responde
bien en todo lo demás, pasa. El enunciado pide `#f` para una mayúscula, y `letra?` lo cumple.

**Otras soluciones.** `case`, de la sección 1.6, compara con `eqv?`, que sirve para caracteres: una
cláusula por carácter conocido y `else` para los nombres. El `#f` pasa con `and`, que devuelve
`#f` si su primera parte es falsa y, si no, el valor de la última.

::: solucion 9-1-01 con-case
:::

Un solo recorrido, sin `nombre-y-resto`: un acumulador guarda, al revés, los caracteres del nombre que
se está leyendo, y cada carácter que no sigue un nombre (un espacio, una λ, un punto, un paréntesis,
el final) lo cierra y lo agrega como ficha. Es más difícil de leer: la decisión de dónde termina un
nombre está repartida en todos los casos.

::: solucion 9-1-01 nombre-en-acumulador
:::

**Referencias.** Partir un texto en fichas es el primer paso de todo compilador o intérprete, y se
llama análisis léxico. El lector de Scheme hace lo mismo con los programas: `(f x)` y `( f  x )` dan
la misma lista.

## Ejercicio 9-1-02 — El lector {#ejercicio-9-1-02}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(termino-y-resto (fichas "x y"))` | `(x y)`, es decir, `(x . (y))` |
| `(termino-y-resto (fichas "λx.x"))` | `((λ x x))`, es decir, `((λ x x) . ())` |
| `(termino-y-resto (fichas ")"))` | `#f` |
| `(termino-de-texto "λx.(x y)")` | `(λ x (x y))` |
| `(termino-de-texto "(λx.x y)")` | `((λ x x) y)` |
| `(termino-de-texto "λf.λx.(f (f x))")` | `(λ f (λ x (f (f x))))` |
| `(termino-de-texto "x y")` | `#f` |
| `(termino-de-texto "(x y z)")` | `#f` |
| `(termino-de-texto "λx.")` | `#f` |
| `(texto-valido? "λx.x x")` | `#f` |

El par que devuelve `termino-y-resto` se escribe sin el punto cuando el resto es una lista: el
término `x` con el resto `(y)` se ve como `(x y)`. Hay que leerlo como par: el `car` es lo leído y
el `cdr`, lo que sobra.

**Los casos.** Una función por regla de la gramática. `termino-y-resto` decide la regla por la
primera ficha: ninguna ficha, un nombre, una λ, un `#\(`, u otra cosa. Un nombre se reconoce con
`variable?`, de la interfaz: un símbolo distinto de `λ`. Un carácter no es un símbolo, así que los
paréntesis y el punto nunca pasan por variables.

**El diseño en cuatro pasos**, con `abstraccion-y-resto` y las fichas de `"λx.(x y)"`:

1. El resultado esperado es `((λ x (x y)))`: el término, sin fichas de sobra.
2. Las fichas son `λ`, `x`, `#\.` y el resto, `(#\( x y #\))`.
3. Se supone que `termino-y-resto` ya lee el resto: da `((x y))`, el término `(x y)` y ninguna
   ficha de sobra.
4. La abstracción se arma con `crea-abstraccion`, el parámetro `x` y el término leído, y lo que
   sobra es lo que sobró del cuerpo.

Antes del paso 3 hay tres preguntas: que haya una ficha después de la λ, que sea un nombre, y que
después venga un punto. Cada una se hace con `pair?` antes de mirar el `car`, para no pedirle el
`car` a la lista vacía con un texto como `"λx"`.

`aplicacion-y-resto` encadena dos lecturas: el operador después del paréntesis, y el operando en lo
que sobró del operador. Después pide el `#\)` en lo que sobró del operando. Cada lectura puede dar
`#f`, y entonces la regla entera da `#f`.

**Una versión intermedia que falla.** `termino-de-texto` que se queda con el término leído, sin
mirar lo que sobra:

```scheme sin-ejecutar
(define (termino-de-texto texto)
  (let ((fs (fichas texto)))
    (if fs
        (let ((leido (termino-y-resto fs)))
          (if leido (car leido) #f))
        #f)))
```

`"x y"` da `x`, y `"λx.x x"` da `(λ x x)`: lee un término al principio y no ve que sobran fichas.
Por eso el ejercicio 6-4-01 dice que `"λx.x x"` no es un término, y Verificar lo prueba. El término
leído es la respuesta solo si `(cdr leido)` es la lista vacía.

**Otra versión que falla.** Una `aplicacion-y-resto` que no pide el paréntesis que cierra, y devuelve
la aplicación con todo lo que sobró del operando. El `#\)` queda en el resto, y a `termino-de-texto`
le sobra: `"(x y)"` da `#f`, y la versión rechaza todas las aplicaciones. Cada regla tiene que leer
exactamente lo suyo, sus paréntesis incluidos.

**Las ambigüedades.** El cuerpo de una λ es el término que empieza después del punto, y nada más.
Por eso `"(λx.x y)"` es la aplicación de la identidad a `y`, y no la abstracción
$\lambda x.(x\,y)$ entre paréntesis, como clasificó la segunda tabla del ejercicio 6-4-01. La
convención de los libros es otra: el cuerpo llega hasta el final. El ejercicio 9-1-05 la lee.

::: solucion 9-1-02
:::

**Lo que Verificar no ve.** Las pruebas llaman solo a `termino-de-texto` y a `texto-valido?`: no
ven si existen `termino-y-resto` y las otras dos, ni si el término se arma con los constructores o
con `list`. Las dos maneras dan las mismas listas; la primera sigue funcionando si un día cambia la
representación de los términos, como en el ejercicio 6-4-07.

**Otras soluciones.** La barra de la gramática se lee «o», y se puede escribir con `or`: se prueba
cada regla, y la primera que lee da la respuesta. Para que eso no lea dos veces lo mismo, cada
regla tiene que fallar enseguida, en su primera ficha, y así lo hacen. Una auxiliar, `despues-de`,
devuelve el resto después de una ficha esperada, o `#f`, y las secuencias quedan como cadenas de
`and` y `let`.

::: solucion 9-1-02 con-or
:::

**Referencias.** Esta manera de leer, una función por regla que se llaman entre sí siguiendo la
recursión de la gramática, se llama **descenso recursivo**. Los reconocedores del ejercicio 4-6-08 y de la
sección 5.9 son de la misma familia, y el capítulo 10 lee las notaciones posfija e infija de las
expresiones aritméticas con la misma técnica.

## Ejercicio 9-1-03 — Abreviaturas {#ejercicio-9-1-03}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(termino-de-texto-abreviado "λx y.(x y)")` | `(λ x (λ y (x y)))` |
| `(termino-de-texto-abreviado "λa b s.(s a b)")` | `(λ a (λ b (λ s ((s a) b))))` |
| `(termino-de-texto-abreviado "(f a b c)")` | `(((f a) b) c)` |
| `(termino-de-texto-abreviado "(f (g a b) c)")` | `((f ((g a) b)) c)` |
| `(termino-de-texto-abreviado "(x y)")` | `(x y)` |
| `(termino-de-texto-abreviado "(f)")` | `#f` |
| `(termino-de-texto-abreviado "λx y")` | `#f` |

**Dos repeticiones y dos armados.** Las reglas nuevas tienen una repetición cada una: `{ variable }`
después de la primera variable, y `{ termino }` después del segundo término. Conviene leer la
repetición entera en una lista, y armar el término después:

- `nombres-y-resto` lee los nombres que siguen, hasta la primera ficha que no es un nombre. Como toda
  repetición, nunca falla. La abstracción exige que haya leído al menos uno, y que después venga el
  punto.
- `terminos-y-resto` lee términos hasta el paréntesis que cierra, que deja en el resto. La
  aplicación exige al menos dos términos.
- `abstracciones` arma una λ por parámetro, con la primera afuera: `(x y)` y el cuerpo `M` dan
  `(λ x (λ y M))`. Es una recursión sobre la lista de parámetros.
- `aplicaciones` arma las aplicaciones de izquierda a derecha: con el operador `f` y los operandos
  `(a b c)`, el operador crece con cada operando, `(f a)`, `((f a) b)`, `(((f a) b) c)`. Es el
  acumulador de la sección 3.7.

**Una versión intermedia que falla.** `aplicaciones` escrita como `abstracciones`, con la recursión
sobre los operandos y la aplicación afuera:

```scheme sin-ejecutar
(define (aplicaciones operador operandos)
  (if (null? (cdr operandos))
      (crea-aplicacion operador (car operandos))
      (crea-aplicacion operador (aplicaciones (car operandos) (cdr operandos)))))
```

`"(f a b)"` da `(f (a b))`: la aplicación asocia a la derecha, y es otro término. Las λ se anidan
hacia la derecha, desde afuera hacia el cuerpo, pero las aplicaciones se anidan hacia la izquierda.
Las pruebas lo ven con `"(f a b c)"`.

**Otra que falla.** Si la aplicación pide solo «uno o más términos», `"(f)"` se lee como `f`, y un
término entre paréntesis vuelve a valer, contra la gramática de la cátedra.

::: solucion 9-1-03
:::

**Otras soluciones.** Los dos armados son plegados de la sección 5.6: las λ, un plegado a la derecha
con `crea-abstraccion`, que empieza por el cuerpo; las aplicaciones, un plegado a la izquierda con
`crea-aplicacion`, que empieza por el operador. Que una abreviatura sea un plegado a la derecha y la
otra a la izquierda es la diferencia de arriba, dicha con nombres.

::: solucion 9-1-03 con-plegados
:::

**Referencias.** Las dos abreviaturas son las de *Functional Programming: Practice and Theory*, de
MacLennan, y de casi todos los libros de cálculo lambda. La tabla `; comparar: beta` del sitio lee
también la segunda: una lista de tres términos `(m n p)` es `((m n) p)`.

## Ejercicio 9-1-04 — Un lector que explica el error {#ejercicio-9-1-04}

**Ejemplos primero.** Las fichas de `"λx.(x (y z)"` son nueve: `λ`, `x`, `#\.`, `#\(`, `x`, `#\(`,
`y`, `z` y `#\)`.

| Llamada | Valor |
|---|---|
| `(termino-o-error "λx.(x y)")` | `(λ x (x y))` |
| `(termino-o-error "λ.x")` | `(error 2 nombre)` |
| `(termino-o-error "λx(x y)")` | `(error 3 punto)` |
| `(termino-o-error "λx.")` | `(error 4 termino)` |
| `(termino-o-error "λx.(x (y z)")` | `(error 10 cierra)` |
| `(termino-o-error "(λx.(x x))")` | `(error 9 termino)` |
| `(termino-o-error "x y")` | `(error 2 fin)` |
| `(termino-o-error "")` | `(error 1 termino)` |
| `(termino-o-error "λx.(x+y)")` | `(error 6 caracter)` |

En `"λx.(x (y z)"`, la aplicación de afuera lee su operador, `x`, y su operando, `(y z)`; después
pide el paréntesis que cierra, y el texto se acabó. La ficha que falta sería la décima.

**Qué cambia.** El lector de 9-1-02 devuelve `#f` y pierde dos datos: **dónde** falló y **qué**
esperaba. Las funciones de cada regla tienen que devolverlos. Un fallo pasa a ser la lista `(#f
resto esperado)`, con las fichas desde la que no encajó. Empieza con `#f` para que no se confunda
con una lectura que tuvo éxito, que es un par cuyo `car` es un término, y un término nunca es `#f`.
Cada regla devuelve su fallo en el lugar donde lo nota: la abstracción, `nombre` o `punto`; la
aplicación, `cierra`; `termino-y-resto`, `termino`. Un fallo de una lectura de adentro pasa sin
cambios, como el `#f` de antes.

**La posición sale del resto.** No hace falta llevar la cuenta mientras se lee: si quedan `r`
fichas de las `n` que había, la primera que queda es la `n − r + 1`. Con un resto vacío, da
`n + 1`, la posición de la ficha que falta. `posicion` hace esa cuenta con `length`.

**Una versión intermedia que falla.** Un fallo escrito como `(error resto esperado)`, igual que la
respuesta final: un texto que es la variable `error` daría un par `(error . ())`, y `fallo?`, que
mira el `car`, lo tomaría por un fallo. Las pruebas leen `"error"` y esperan el término `error`. Con
`#f` adelante, la confusión es imposible.

**Las ambigüedades.** El carácter no admitido se cuenta en la cadena y no en las fichas, porque no
hay fichas: `fichas` dio `#f`. `posicion-ilegal` vuelve a recorrer los caracteres y saltea los
nombres enteros, porque una cifra solo es ilegal al principio de un nombre: en `"λx1.1"`, el error
es el segundo `1`, el quinto carácter.

::: solucion 9-1-04
:::

**Lo que Verificar no ve.** Las pruebas comparan la respuesta final; no ven cómo se representa un
fallo mientras se lee.

**Otras soluciones.** La posición se puede llevar como argumento: cada función recibe la posición de
su primera ficha y la devuelve junto con lo que sobra. Es más trabajo que contar al final, y da lo
mismo.

**Referencias.** El ejercicio 5-9-33 armó informantes, reconocedores que dicen qué esperaban y
dónde. Los compiladores hacen lo mismo: el mensaje «se esperaba `)` en la línea 4» sale de una
regla como `aplicacion-y-resto`.

## Ejercicio 9-1-05 — Los paréntesis justos {#ejercicio-9-1-05}

**Ejemplos primero.**

| Término | `texto-convencional` |
|---|---|
| `(λ x (x y))` | `"λx.x y"` |
| `((λ x x) (λ y y))` | `"(λx.x) λy.y"` |
| `(λ f (λ x (f (f x))))` | `"λf.λx.f (f x)"` |
| `((λ x (x x)) (λ x (x x)))` | `"(λx.x x) λx.x x"` |
| `(((λ x (λ y x)) a) b)` | `"(λx.λy.x) a b"` |
| `((f (λ x x)) y)` | `"f (λx.x) y"` |
| `(f (a b))` | `"f (a b)"` |
| `((x y) (λ z z))` | `"x y λz.z"` |
| `((f (g (λ x x))) y)` | `"f (g λx.x) y"` |

**A. Cuándo hacen falta paréntesis.** Un operando que es una aplicación los lleva siempre: sin
ellos, `f (a b)` se leería `f a b`, que asocia a la izquierda. Una abstracción los lleva **según lo
que la sigue**: su cuerpo llega hasta el final, así que lo que viniera después quedaría dentro de su
cuerpo. En `(λx.x) λy.y` la primera λ va entre paréntesis porque la sigue `λy.y`; la segunda, no,
porque no la sigue nada. En `f (g λx.x) y`, la λ no los lleva: la sigue el paréntesis que cierra el
operando `(g λx.x)`, que corta su cuerpo.

Esa información no está en el término sino en su lugar, así que la función recibe un argumento más:
`al-final?`, que dice si nada sigue al término hasta el final del texto o hasta el paréntesis que lo
encierra. El texto entero está al final; el cuerpo de una λ siempre lo está, porque si la λ no está al
final va entre paréntesis, y su cuerpo termina en el paréntesis; el operador de una aplicación nunca está al
final, porque lo sigue el operando; el operando está al final si la aplicación lo está, salvo que vaya
entre paréntesis.

**Una versión intermedia que falla.** Sin `al-final?`, con las abstracciones siempre sin paréntesis:

```scheme sin-ejecutar
(define (texto-convencional t)
  (cond ((variable? t) (symbol->string t))
        ((abstraccion? t)
         (string-append "λ" (symbol->string (parametro-de t)) "."
                        (texto-convencional (cuerpo-de t))))
        ((aplicacion? (operando-de t))
         (string-append (texto-convencional (operador-de t))
                        " (" (texto-convencional (operando-de t)) ")"))
        (else
         (string-append (texto-convencional (operador-de t))
                        " " (texto-convencional (operando-de t))))))
```

`((λ x x) y)` da `"λx.x y"`, que es el texto de $\lambda x.(x\,y)$: otro término. La ida y la vuelta
lo delatan. Con las abstracciones siempre entre paréntesis, `((λ x x) (λ y y))` daría
`"(λx.x) (λy.y)"`, que se lee bien pero tiene paréntesis de más.

**B. El lector.** `termino-y-resto` sigue la gramática: una λ empieza una abstracción; si no, se lee
un átomo y se siguen leyendo átomos con `aplicados-y-resto`, que lleva el término armado hasta ahora
y lo vuelve el operador de una aplicación nueva con cada átomo. Si aparece una λ, es la abstracción
del final: se lleva todo lo que queda, y es el último operando. Un átomo es un nombre, o un término
entre paréntesis.

::: solucion 9-1-05
:::

**Lo que Verificar no ve.** El lector acepta paréntesis de más, como `"((f a)) b"`, porque la
gramática los permite: un átomo puede ser cualquier término entre paréntesis. Las pruebas leen solo
textos sin paréntesis de más.

**Otras soluciones.** En lugar de `al-final?`, dos funciones de escritura: una para un término al
final y otra para uno que no lo está, que llama a la primera y le pone paréntesis a las λ.

**Referencias.** Es la convención de MacLennan, de Barendregt y Barendsen y de *Types and
Programming Languages*, de Pierce, que escribe un impresor con la misma idea. El ejercicio 4-6-12
quitó los paréntesis de más de las expresiones aritméticas, con la precedencia de los operadores en
lugar de la posición.
