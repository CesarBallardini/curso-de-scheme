---
prev:
  text: "2.7 Razonamiento ecuacional"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-7
next:
  text: "Capítulo 3 — Recursión sobre secuencias, conjuntos y funciones finitas"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/
---

# 2.8 Contratos

La sección 2.4 escribió la interfaz de una función como su **firma**: el tipo de cada argumento y
el tipo del resultado. La firma dice qué clase de dato entra y sale, pero no cuál. `cubo` y
`negado` tienen la misma firma, `numero -> numero`, y hacen cosas muy distintas. Esta sección
completa la descripción con lo que falta, y la llama **contrato**: la firma, el **propósito** (qué
devuelve, en una frase), los **ejemplos** (unas llamadas con su valor) y, si hace falta, la
**precondición** (lo que tienen que cumplir los argumentos para que la función responda).

El contrato se escribe **antes** que la definición. Así se usa en la receta de diseño de HtDP, que
la sección presenta, y así sirve también para un tipo de datos entero: primero se dicen sus
operaciones y las ecuaciones que cumplen, y solo después se elige cómo se guarda.

::: actividad
Una función `promedio` tiene la firma `(lista-de numero) -> numero`. ¿Qué devuelve
`(promedio '(4 8 9))`? ¿Y `(promedio '())`? ¿Alcanza la firma para saberlo? Escribir en una frase
qué haría falta agregar para que quien la usa no tenga que adivinar.
:::

## Tipos

Un **tipo** es un conjunto de valores junto con las operaciones que se les aplican. Los números se
suman y se comparan; las cadenas se pegan y se miden; los caracteres se pasan a mayúscula. Cada
operación tiene su firma, y el ejemplo las escribe como comentario sobre cada llamada.

::: ejemplo 2-8-tipos los tipos y sus operaciones
<small>Fuentes: ML-2-ej2, L6-ej1, L6-ej2, L6-ej3, L6-ej23, MK-TD-1..15, CA-ej-type-checking-sidebar,
TFP-regla-1, BB-5.1, BB-5.5, TAPL-1.1-tipos, DP-Q1.1-12, DP-Q3.1-7, DP-Q4.1-7, PLLC-ej-juicios-de-tipo,
MIC-ej-tipos-y-programacion, MIC-ej-chequeo-repetido.</small>
:::

- **Los tipos atómicos.** Las ocho primeras formas usan una operación de cada tipo de la tabla de
  la sección 2.4. Algunas firmas cruzan de un tipo a otro: `<` recibe números y devuelve un
  booleano, `char->integer` recibe un carácter y devuelve su código, 65 para la A, y
  `symbol->string` pasa del símbolo a la cadena de sus letras.
- **Un predicado por tipo.** `number?`, `string?`, `char?`, `symbol?`, `boolean?`, `pair?` y
  `procedure?` reciben un valor de **cualquier** tipo y responden si es del suyo: su firma es
  `a -> booleano`. Con `map` sobre cinco valores, solo el 3 es un número y solo `"3"` es una
  cadena: `#\3` es un carácter, y `'tres`, un símbolo.
- **Las formas especiales no tienen firma.** `(and 3 "no")` vale `"no"`: `and` no exige booleanos
  ni devuelve siempre uno, y no evalúa sus partes como argumentos. `if`, `define`, `let` y `and`
  no son procedimientos (sección 2.6), así que no se les puede escribir firma ni pasarlos a `map`.
- **Tipos compuestos.** `existencia` es un `(par-de simbolo numero)`, y `precios`, una
  `(lista-de numero)`. Este último es un **tipo recursivo**: una lista de números es la lista vacía
  o el `cons` de un número y otra lista de números. Es la misma forma que el natural de la sección
  2.5, cero o el sucesor de otro natural, y de ella sale la plantilla de las funciones sobre listas.
- **Un procedimiento para muchos tipos.** La firma de `car` es `(par-de a b) -> a`: con una
  variable de tipo, porque sirve igual para el par de un símbolo y un número que para una lista de
  números. Una función así es **polimórfica**.
- **Lo que los tipos no ven.** En un juego de quitar fichas, `fichas-restantes` recibe las fichas
  de la pila y las de la jugada. Las dos son números, así que `(fichas-restantes 3 10)`, con los
  argumentos al revés, no da ningún error: vale −7, una pila imposible. La firma
  `numero numero -> numero` no distingue una pila de una jugada; el propósito, sí.
- **Para qué sirven los tipos.** `(siguiente 41)` vale 42, y `(siguiente "41")` es un error: `+`
  no suma cadenas. El intérprete del sitio dice
  `+: argumento de tipo incorrecto (se esperaba number): "41"`, y Racket,
  `+: contract violation, expected: number?, given: "41"`. Un lenguaje que controla los tipos
  con menos rigor, como C, acepta la suma: le suma 1 a la dirección de memoria donde está guardada
  la cadena, y el resultado sin sentido sigue viaje por el programa. El error detiene la ejecución,
  y por eso es la última forma del ejemplo.

Scheme controla los tipos **al ejecutar**, operación por operación: el error no aparece hasta que
se llega a la línea que lo tiene. Los lenguajes de la familia de ML lo controlan **antes**, cuando
leen el programa.

::: haskell
En Haskell y en ML, el compilador deduce el tipo de cada función, aunque nadie lo escriba: es la
**inferencia de tipos**. Para `componer f g x = f (g x)` razona así: `g` se aplica a `x`, así que
es una función que recibe lo que sea `x`, digamos un `a`, y devuelve algo, un `b`; `f` se aplica a
ese resultado, así que recibe un `b` y devuelve algo, un `c`. El resultado de `componer` es lo que
devuelve `f`:

```haskell
componer :: (b -> c) -> (a -> b) -> a -> c
componer f g x = f (g x)

componer (+ 1) (* 2) 5          -- 11
componer not even 7             -- True
componer length reverse "mate"  -- 4
```

La misma `componer` sirve con números, con booleanos y con cadenas, porque su tipo tiene variables:
es **polimórfica**, como `car`. OCaml infiere lo mismo y lo escribe con sus propios nombres:
`('a -> 'b) -> ('c -> 'a) -> 'c -> 'b`, que es la firma del ejercicio 2-4-01.

Algunas variables de tipo no pueden ser cualquier tipo. `siguiente x = x + 1` sirve para enteros y
para fraccionarios, pero no para caracteres, y Haskell lo dice con una **clase de tipos**:

```haskell
siguiente :: Num a => a -> a
siguiente x = x + 1

id :: a -> a           -- la identidad: ninguna restricción
max :: Ord a => a -> a -> a   -- cualquier tipo que se pueda ordenar
```

`Num a =>` se lee «para todo tipo `a` que sea numérico». `siguiente 'z'` no compila: el
compilador rechaza el programa antes de ejecutarlo, porque `Char` no es numérico. En Scheme,
`(siguiente #\z)` es un error que aparece solo al ejecutarlo.
:::

Una firma también se puede escribir para un procedimiento que no tiene nombre, una `lambda`, y
para una primitiva: el nombre `char<?` vale un procedimiento, como el de cualquier función
definida.

::: predecir 2-8-02 Dominio y recorrido
★ **(1)** El **dominio** de un procedimiento es el tipo de lo que recibe, y su **recorrido** (el
codominio de la sección 2.5), el tipo de lo que devuelve: la firma los dice a los dos. Predecir el valor de unas llamadas a tres
procedimientos sobre productos, tres `lambda` y una primitiva, y escribir después la firma de cada
uno, como dato.

<small>Fuentes: 61A-F3.P1, L6-ej4, Q1-1.</small>
:::

[Solución del ejercicio 2-8-02](./soluciones-2-8.md#ejercicio-2-8-02)

## La receta de diseño

*How to Design Programs* (HtDP) propone escribir cada función en un orden fijo, que llama **receta
de diseño**. En el curso tiene cuatro pasos:

1. **La firma**, como comentario: qué tipos entran y cuál sale.
2. **El propósito**, una frase que dice **qué** devuelve, no cómo lo calcula.
3. **Los ejemplos**: llamadas con el valor que tienen que dar, calculado a mano. Se escriben con
   `probar` (sección 1.9), así que son también las pruebas, como las de Verificar.
4. **La definición**, que solo ahora se escribe, mirando los ejemplos.

::: ejemplo 2-8-receta la receta, paso a paso
<small>Fuentes: C211-24-Lec4, C211-24-lab2, C211-24-Lec5, COMP210-S03-Lab01, PRE-4.1, L7-ej2,
DP-ej-programar-por-numeros, DP-Q5.2-2.</small>
:::

- **El cubo.** La receta completa, en su orden. Los cuatro ejemplos se eligen distintos entre sí:
  un número cualquiera, el 0, un negativo y una fracción. Al ejecutar el bloque, cada `probar`
  escribe una línea con ✔.
- **De la tabla a la fórmula.** Con fósforos se arma una fila de cuadrados que comparten lados. Los
  ejemplos, en una tabla, muestran el patrón antes que la fórmula: cada cuadrado nuevo agrega tres
  fósforos (el lado compartido ya estaba), y el primero lleva uno más. De ahí, $3n + 1$. La fórmula
  se comprueba contra la tabla, y además contra el borde, $n = 0$: ningún cuadrado, y queda un
  fósforo suelto. Ese valor es raro, pero la fórmula lo da: un ejemplo de borde que obliga a
  decidir si 0 está en el dominio.
- **Con una plantilla.** `duplicados` recibe una lista, y la forma de los datos da la de la
  función: una lista es vacía o es un `cons` (sección 1.8), así que la definición tiene esos dos
  casos. Los ejemplos cubren la vacía, una de un elemento y una más larga. El comentario
  `; termina:` dice por qué la recursión termina; en una función auxiliar, conviene además decir
  qué condiciones da por cumplidas.
- **La precondición.** `fosforos` pide un natural. Con 5/2 calcula igual y devuelve 17/2 fósforos,
  un valor que no tiene sentido: la función no está hecha para eso, y la precondición lo dice. Es
  una **función parcial**: no tiene un resultado útil para todos los valores de su tipo.
- **Comprobar en la frontera.** `fosforos-verificados` revisa el dato antes de llamar a `fosforos`
  y devuelve `#f` si no es un natural. Su firma muestra los dos resultados posibles:
  `numero -> numero o #f`. La comprobación se hace una sola vez, en la entrada; adentro, `fosforos`
  confía en su precondición. En la Parte I no se llama a `error`, que no es R5RS: o la
  precondición queda escrita en el contrato, o la función devuelve un valor especial como `#f`, y
  el contrato lo dice.

Para probar una variante: escribir con la receta `fosforos-en-triangulo`, para una fila de
triángulos que comparten lados (3, 5, 7, … fósforos), empezando por la tabla.

::: ejercicio 2-8-01 La receta con cadenas
★ **(1)** Diseñar con la receta `sin-primer-caracter` y `sin-ultimo-caracter`, que reciben una
cadena no vacía y la devuelven sin su primer carácter y sin el último. Escribir el propósito, al
menos tres ejemplos con `probar` y la definición.

<small>Fuentes: HtDP2e-ej-37, HtDP2e-ej-38, DP-ej-anotaciones, DP-Q4.2-1, DP-Q4.2-2.</small>
:::

::: predecir 2-8-01 La receta con cadenas
Después, escribir como dato la firma de las dos funciones, y la de `primer-caracter` y
`ultimo-caracter`, del ejercicio 1-5-14.

<small>Fuentes: HtDP2e-ej-34, HtDP2e-ej-35.</small>
:::

[Solución del ejercicio 2-8-01](./soluciones-2-8.md#ejercicio-2-8-01)

## Elegir los ejemplos

Unos ejemplos no prueban que una función esté bien: solo pueden mostrar que está mal. Por eso
conviene elegirlos donde los errores suelen estar.

::: ejemplo 2-8-elegir-ejemplos cómo elegir los ejemplos
<small>Fuentes: L7-ej6, CS017-F17-Lab02, RFSE-ej-funciones-parciales, DP-Q6.1-2.</small>
:::

- **Uno por cláusula.** `boleto` tiene cuatro cláusulas, una por tramo de distancia, y cada tramo
  lleva un ejemplo con un valor típico: 2, 5, 10 y 30 kilómetros. Una cláusula sin ejemplo es
  código que nadie ejecutó.
- **Los bordes.** Los errores más comunes están donde cambia la cláusula: un `<` en lugar de un
  `<=` cambia solo el valor de 3, de 6 y de 12. Por eso los bordes llevan su ejemplo, y también un
  valor apenas pasado el borde, 3.1.
- **Un dominio chico, entero.** `fin-de-semana?` recibe uno de siete símbolos: se prueban los
  siete. Con booleanos, que son dos, las tablas de verdad de la sección 2.5 hacían lo mismo.
- **Ejemplos que distinguen.** `doble` y `cuadrado` dan lo mismo en 0 y en 2. Quien pruebe solo con
  esos dos valores no va a notar que escribió una en lugar de la otra. Dos funciones son iguales si
  dan lo mismo para **todos** los valores del dominio (sección 2.7); con 1 y con 3, ya difieren.
- **El dominio de una función parcial.** `promedio-de` divide por el largo, y la lista vacía tiene
  largo 0: `(promedio-de '())` es un error de división por cero. La precondición lo excluye, y
  entonces la vacía no se usa como ejemplo; si no se excluyera, el contrato tendría que decir qué
  devuelve.

Para probar una variante: cambiar el `(<= km 6)` de `boleto` por `(< km 6)` y ejecutar; ¿qué
ejemplo lo detecta? ¿Lo detectaría alguno si solo estuvieran los cuatro valores típicos?

## Los errores que se ven venir

Los errores que el intérprete detecta al ejecutar son de pocas clases, y cada clase apunta a una
parte del contrato.

::: ejemplo 2-8-errores errores que el contrato anticipa
<small>Fuentes: L7-ej5, L7-ej3, L7-ej4.</small>
:::

El bloque se detiene en el primer error. Para ver el siguiente, se pone un `;` delante de la línea
que falló y se ejecuta otra vez. Los mensajes del sitio y los de Racket dicen lo mismo con otras
palabras:

| Forma | En el sitio | En Racket (R5RS) | Qué parte del contrato no se cumplió |
|---|---|---|---|
| `(cubo 2 3)` | `cantidad incorrecta de argumentos` | `cubo: arity mismatch` | La firma: `cubo` recibe un número, no dos |
| `(cubo "3")` | `*: argumento de tipo incorrecto (se esperaba number): "3"` | `*: contract violation, expected: number?` | La firma: el argumento es una cadena |
| `(car '())` | `car: argumento de tipo incorrecto (se esperaba pair): ()` | `mcar: contract violation, expected: mpair?` | La de `car`: recibe un par, y la vacía no lo es |
| `(* 2 lado)` | `variable no definida: lado` | `lado: undefined` | Ninguna: `lado` existe solo dentro de `perimetro` |
| `(suma '(1 2 3))` | `+: argumento de tipo incorrecto (se esperaba number): ()` | `+: contract violation, expected: number?` | La firma de `suma`: el caso base no devuelve un número |

- **La cantidad de argumentos.** La firma dice cuántos argumentos recibe una función. El mensaje del
  sitio muestra el procedimiento como `#<procedure>`, sin su nombre; Racket lo nombra.
- **El tipo.** El error aparece adentro de `cubo`, en la multiplicación, aunque la culpa es de
  quien llamó a `cubo` con una cadena. El mensaje nombra la primitiva que se quejó y el tipo que
  esperaba. Racket lo llama «violación de contrato»: la primitiva tiene un contrato, y quien la
  llamó no lo cumplió.
- **La estructura.** `car` pide un par. Una lista vacía es una lista, pero no un par: el contrato de
  `car` excluye la vacía, como la precondición de `promedio-de`. Racket nombra `mcar` porque en su
  R5RS los pares son de una clase que admite modificación, y `car` es ahí otro nombre de `mcar`.
- **El ámbito.** `lado` es el parámetro de `perimetro`: existe solo mientras se evalúa el cuerpo de
  `perimetro`. Afuera, es un nombre sin ligar.
- **El caso base.** `(suma '())` no da error, y vale `()`, una lista: el caso base devuelve `'()`
  donde debería devolver 0. El error no aparece hasta `(suma '(1 2 3))`, cuando la última llamada
  recursiva vuelve y `+` recibe ese `'()`. La firma de `suma` promete un número, y el ejemplo de la
  lista vacía, `(probar "vacía" (suma '()) 0)`, lo habría detectado enseguida.

Un error al escribir un nombre, como `cuvo` por `cubo`, da `variable no definida: cuvo`. Y si el
error de escritura está en el caso base, no aparece hasta que una llamada llega a él:

```scheme sin-ejecutar
(define (suma lista)
  (if (null? lista)
      cero                                ; debería ser 0
      (+ (car lista) (suma (cdr lista)))))

; La definición no da error: el cuerpo no se evalúa al definir.
(suma '(1 2 3))   ; ⇒ error: variable no definida: cero
```

En los dos casos, el ejemplo que pasa por la rama con el error lo descubre. Eso es lo que buscan
los ejemplos de la sección anterior: un ejemplo por cláusula recorre cada línea de la función al
menos una vez.

## El contrato de un tipo

Las leyes de los pares de la sección 2.7 no decían cómo está hecho un par, sino cómo se comportan
`cons`, `car` y `cdr` juntos. MacLennan llama a eso el **arquetipo** de un tipo: sus operaciones,
con sus firmas, y las ecuaciones que las relacionan. *Concrete Abstractions* propone escribirlo
**antes** de elegir cómo se guardan los datos, y escribir los programas que usan el tipo solo con
esas operaciones. El ejemplo lo hace con una hora del día.

::: ejemplo 2-8-contrato-de-un-tipo la hora del día, por su contrato
<small>Fuentes: ML-2-ej5, ML-4-ej4, CA-ej-data-abstraction-principle.</small>
:::

- **El contrato, primero.** Tres operaciones: `hora` arma una hora con las horas y los minutos, y
  `horas` y `minutos` las leen. Sus firmas usan el tipo nuevo, `hora`, y dos ecuaciones dicen cómo
  se relacionan: lo que se arma con `h` y `m` devuelve `h` y `m`. Son las leyes del `car` y del
  `cdr` con otros nombres.
- **Los clientes, antes que la representación.** `en-minutos` y `antes?` se escriben solo con
  `horas` y `minutos`, sin saber qué es una hora por dentro. Se pueden definir antes que
  `horas` y `minutos`, porque un nombre no se busca hasta que se aplica la función.
- **Una representación.** Esta guarda la hora en un par: `(hora 9 30)` vale `(9 . 30)`. Las dos
  ecuaciones se comprueban con `probar`: **las ecuaciones son las pruebas** de la representación.
- **Lo que depende de la representación.** `(car (hora 9 30))` vale 9, y `(+ (hora 9 30) 15)` es un
  error. El contrato no dice nada de esas dos expresiones: valen lo que valen por la manera en que
  se eligió guardar la hora, y ningún cliente tendría que escribirlas.

Otra representación guarda los minutos que pasaron desde la medianoche: `(hora 9 30)` vale 570, y
`horas` y `minutos` lo desarman con `quotient` y `remainder`. El bloque siguiente la escribe, con
los mismos dos clientes copiados sin cambiar una letra:

```scheme
; La hora como los minutos desde la medianoche.
(define (hora h m) (+ (* 60 h) m))
(define (horas t) (quotient t 60))
(define (minutos t) (remainder t 60))

; Los mismos clientes, sin cambios.
(define (en-minutos t)
  (+ (* 60 (horas t)) (minutos t)))
(define (antes? t u)
  (< (en-minutos t) (en-minutos u)))

(probar "la ecuación de horas" (horas (hora 9 30)) 9)
(probar "la ecuación de minutos" (minutos (hora 9 30)) 30)
(list (en-minutos (hora 9 30))
      (antes? (hora 9 30) (hora 10 5))
      (antes? (hora 9 30) (hora 9 5))
      (hora 9 30)
      (pair? (hora 9 30)))
```

Las dos pruebas pasan, y la lista vale `(570 #t #f 570 #f)`, en Racket con R5RS y en el intérprete
del sitio. Los clientes dan lo mismo que con el par, porque la representación cumple las mismas
ecuaciones. Las expresiones que dependían del par, en cambio, cambian: `(hora 9 30)` ya no es un
par, `(car (hora 9 30))` es un error y `(+ (hora 9 30) 15)` vale 585.

Es el **principio de abstracción de datos**: si algo se comporta como una hora (cumple las
ecuaciones), es una hora; y de una hora no se espera nada más que lo que el contrato dice. Un
cliente que hace `car` de una hora funciona hasta el día en que cambia la representación. Por eso
conviene que el cliente no vea la lista ni el par: solo las operaciones del contrato.

Para probar una variante: agregar al contrato `(minutos-entre t u)`, los minutos que van de `t` a
`u`, con su firma; escribirla con `en-minutos`, y comprobar en el ejemplo y en el bloque que da lo
mismo con las dos representaciones.

## Las partes de un contrato

| Parte | Qué dice | Ejemplo |
|---|---|---|
| Firma | Los tipos que entran y el que sale | `; firma: numero -> numero` |
| Propósito | Qué devuelve, en una frase | `; propósito: el cubo de x.` |
| Precondición | Lo que tienen que cumplir los argumentos | `; precondición: n es un natural.` |
| Ejemplos | Llamadas con su valor, que son las pruebas | `(probar "el cubo de 2" (cubo 2) 8)` |
| Ecuaciones (de un tipo) | Cómo se relacionan sus operaciones | `(horas (hora h m)) = h` |

Ejercicios de esta sección: [Práctica 2.8](./practica-2-8.md).
