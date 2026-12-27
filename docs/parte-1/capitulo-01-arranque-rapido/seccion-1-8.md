---
prev:
  text: "1.7 Variables léxicas"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-7
next:
  text: "1.9 Otras formas"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-9
---

# 1.8 Primera recursión

Hasta aquí, cada procedimiento resolvía su problema con una cuenta que no se repetía. Esta sección
presenta la herramienta que cambia eso: un procedimiento que **se llama a sí mismo**. En un
lenguaje sin asignaciones, que es el que usa la Parte I, no hay otra manera de repetir algo: no hay
`while` ni `for`, y `do`, que R5RS sí tiene, queda afuera del curso porque el **`let` con nombre**
que aparece más adelante lo reemplaza y no necesita modificar ninguna variable. La sección empieza
con el factorial y con una regla para escribir recursiones sin perderse, sigue con las listas, que
son el dato recursivo por excelencia, presenta las tres formas de nombrar un procedimiento local
que se llama a sí mismo (`letrec`, los `define` internos y el `let` con nombre) y termina con `map`
y con un problema numérico clásico, la raíz cuadrada de Newton. Los capítulos siguientes repiten
una y otra vez las ideas de esta sección.

::: actividad Una cadena de papel
Una fila de personas arma una cadena de papel de **n eslabones**, con esta única regla: cada
persona recibe el pedido de una cadena de cierto largo; si el largo es 1, arma un eslabón y lo
devuelve; si es mayor, **le pide a la persona siguiente** una cadena de un eslabón menos, le agrega
el suyo y devuelve la cadena completa. Ninguna sabe cuántas personas hay detrás.

Hacer la prueba con cuatro personas y un pedido de 4 eslabones, y responder: ¿cuántas veces se
pregunta algo? ¿Quién responde sin preguntar? ¿Quién espera más tiempo con las manos ocupadas? ¿Qué
pasaría si el pedido fuera de 0 eslabones, y todas siguieran pidiendo «uno menos»?
:::

La cadena es una recursión hecha con personas. Cada una **resuelve un problema del mismo tipo, pero
más chico**, confiando en que la siguiente lo resuelve bien, y la última no pregunta a nadie: tiene
el caso más fácil. Un procedimiento recursivo funciona igual.

## Factorial

El factorial de n, escrito $n!$, es el producto de los enteros de 1 a n: $4! = 4 \cdot 3 \cdot 2
\cdot 1 = 24$. Mirado con cuidado, tiene una propiedad que lo vuelve recursivo: $4! = 4 \cdot 3!$.
En general, $n! = n \cdot (n-1)!$. Dejar la multiplicación por n para el final es lo que importa:
lo que queda por calcular, $(n-1)!$, es **el mismo problema con un argumento más chico**.

La primera idea es escribirlo tal cual. Este bloque no sirve todavía, y por eso no se ejecuta:

```scheme sin-ejecutar
(define (factorial n)
  (* n (factorial (- n 1))))
```

Falta algo: `(factorial 0)` pediría `(factorial -1)`, que pediría `(factorial -2)`, y así sin fin,
como las personas de la actividad que siguen pidiendo «uno menos» a quienes no hay. Hace falta un
**caso base**, un valor que se devuelva sin llamar a nadie: $0! = 1$, el producto de ningún número,
que vale 1 por la misma razón que la suma de ningún número vale 0. El `if` separa los dos casos:

::: ejemplo 1-8-factorial factorial
<small>Fuentes: TYS-6-ej1, L3-ej3, TEC-EX-11..12, ML-1-ej8, FRBA-S2/M4a, CA-ej-factorial,
CA-ej-cadena-de-papel.</small>
:::

- **Dos casos.** Si `n` es 0, la respuesta es 1 y no se llama a nadie. Si no, la respuesta es `n`
  por el factorial de `n - 1`: la llamada recursiva es la persona siguiente de la fila.
- **Valores.** `(factorial 5)` es 120, y `(factorial 0)` y `(factorial 1)` valen 1. La última
  línea comprueba la propiedad que dio origen a la definición: `(factorial 6)` es 6 por
  `(factorial 5)`.
- **Enteros grandes.** `(factorial 25)` tiene veintiséis cifras, y el resultado es exacto: los
  enteros de Scheme (sección 1.2) crecen todo lo que haga falta, y no se desbordan como en C.
- **La traza.** Para ver qué pasa, se sustituye la llamada por el cuerpo del procedimiento, como en
  la sección 1.5. `(factorial 3)` se evalúa así: el `if` elige la segunda rama porque 3 no es 0, y
  queda la multiplicación **pendiente**, con la llamada adentro; esas multiplicaciones se acumulan
  hasta el caso base, y solo entonces se hacen, de adentro hacia afuera:

  ```text
  (factorial 3)
  = (* 3 (factorial 2))
  = (* 3 (* 2 (factorial 1)))
  = (* 3 (* 2 (* 1 (factorial 0))))
  = (* 3 (* 2 (* 1 1)))          ; el caso base: no se llama a nadie
  = (* 3 (* 2 1))
  = (* 3 2)
  = 6
  ```

  La traza tiene forma de «V»: primero crece hacia la derecha, a medida que se piden factoriales
  más chicos, y después se achica, a medida que se contestan. Es la cadena de papel: la persona 1
  espera a la 2, que espera a la 3, hasta la última, que responde sin esperar.
- **Para probar una variante:** escribir la traza de `(factorial 4)` (el ejercicio 1-8-04 pide
  hacerlo con Verificar), y definir `factorial-seguro`, que devuelva 1 también para un `n`
  negativo.

## Confiar en la llamada recursiva

Escribir una recursión no consiste en seguir la traza hasta el final: nadie podría con la de
`(factorial 100)`. Se escribe pensando **una sola capa**, la más externa, y **confiando** en que la
llamada sobre el argumento más chico devuelve el resultado correcto. Esa confianza no es un acto de
fe: es la hipótesis que el capítulo 6 convierte en una demostración por inducción. Los pasos para
escribir un procedimiento recursivo son cuatro:

1. **Un ejemplo concreto** con su resultado: `(suma-hasta 4)` es 1 + 2 + 3 + 4, que es 10.
2. **Su estructura:** ¿qué parte del resultado es la misma cuenta, con un argumento más chico?
   `(suma-hasta 4)` es 4 más `(suma-hasta 3)`.
3. **El resultado de la llamada sobre lo más chico, que se acepta como dado:** `(suma-hasta 3)`
   vale 6, sin preguntar cómo.
4. **Cómo combinar:** de 4 y 6 sale 10, con una suma. Falta el **caso base**, el argumento para el
   que no hace falta una llamada.

::: ejemplo 1-8-suma-hasta suma-hasta y alfabeto-hasta
<small>Fuentes: UA-T2-2.7, CA-ej-pensar-en-una-capa, CA-ej-suma-de-los-primeros.</small>
:::

- **`suma-hasta`.** Aplica los cuatro pasos. El caso base es `n` igual a 0, y la suma vacía vale
  0: es el **neutro** de `+`, el valor que no cambia una suma, como el 1 lo es de `*` en el
  factorial. Elegir el 1 como caso base parece lo mismo, y `suma-desde-uno`, del mismo ejemplo,
  funciona para 4 y da 10. Pero con 0 pide `(suma-desde-uno -1)`, `(suma-desde-uno -2)`, sin llegar
  nunca al 1. Con el caso base en 0, el procedimiento sirve para todos los naturales.
- **Dos valores.** `(suma-hasta 1)` es 1 y `(suma-hasta 100)` es 5050, el resultado que la leyenda
  atribuye a Gauss, calculado sin recorrer a mano los cien sumandos.
- **`alfabeto-hasta`.** Arma la cadena de las letras desde la a hasta una dada:
  `(alfabeto-hasta #\e)` es `"abcde"`. El paso 2 dice que la cadena hasta la `e` es la cadena hasta
  la `d` con una `e` al final; el paso 3 acepta que `(alfabeto-hasta #\d)` es `"abcd"`; el paso 4
  combina con `string-append`. El «argumento más chico» es la letra anterior, que se calcula con
  `char->integer` e `integer->char` (sección 1.3). El caso base es la propia `a`.
- **Para probar una variante:** hacer que `alfabeto-hasta` arme las letras al revés, de la dada
  hacia la `a`; calcular a mano el resultado de `(suma-hasta 5)` usando solo el paso 3, es decir,
  el valor de `(suma-hasta 4)`, y comprobarlo.

«Una sola capa» tiene un efecto práctico: al escribir el cuerpo, **no se ejecuta mentalmente la
recursión completa**. Se pregunta qué haría la capa más externa si la llamada interna ya estuviera
resuelta, y si el caso base y el paso están bien, el resto sale solo.

## Recursiones que no terminan

Un procedimiento recursivo termina porque cada llamada **se acerca al caso base**. Hay dos maneras
de fallar, y las dos dejan el intérprete trabajando sin responder. La primera es la más simple:
una llamada que repite su propio argumento.

```scheme
(define (eterna x)
  (eterna x))
(eterna 1)
```

Al ejecutar el bloque, el botón **Detener** corta la evaluación. `(eterna 1)` se reemplaza por
`(eterna 1)`, que se reemplaza por `(eterna 1)`: nunca queda una respuesta. La segunda manera es más
difícil de ver, porque el procedimiento **sí tiene caso base**:

```scheme
(define (cuenta-hacia-arriba n)
  (if (= n 0)
      'listo
      (cuenta-hacia-arriba (+ n 1))))
(cuenta-hacia-arriba 5)
```

Con 0, devuelve `listo`; pero con 5 se llama con 6, con 7, con 8, y cada argumento está **más
lejos** del 0. El caso base existe, y no se llega a él. Con `(- n 1)` en lugar de `(+ n 1)`, el
procedimiento termina para todo natural. Para cada recursión conviene preguntarse de qué lado del
caso base empiezan los argumentos, y hacia dónde se mueven.

::: ejemplo 1-8-sin-caso-base Dos maneras de no terminar
<small>Fuentes: TSPL-2.8-ej1, TLS-eternity, CA-ej-cuadrado-que-no-termina.</small>
:::

- **Qué hace el archivo.** Define los dos procedimientos de arriba, sin llamarlos con argumentos
  que no terminan, y la versión que se acerca al 0, `cuenta-hacia-abajo`, que sí se llama, con 5
  y con 0.
- **Cómo se nota.** La evaluación no termina nunca, o agota la memoria de la pila, cuando la
  recursión deja operaciones pendientes. El ejercicio 1-8-15 pide predecir, para varios
  procedimientos, cuáles no terminan; esa respuesta se escribe `no-termina`.
- **Para probar una variante:** ejecutar `(cuenta-hacia-arriba 0)`, que sí termina; escribir una
  versión que cuente de dos en dos, `(- n 2)`, y averiguar con qué valores no termina (cualquier
  impar).

## Recursión sobre una lista

Las listas se construyen con `cons` y `'()`: una lista es la lista vacía, o un par cuyo `cdr` es
otra lista. Esa definición ya es recursiva, y por eso los procedimientos que **recorren** una lista
tienen siempre la misma forma: un caso para `'()`, que es el caso base, y otro para un par, que
trabaja con el `car` y se llama con el `cdr`, una lista **más corta**.

::: actividad Cuatro predicciones
La función `lista-de-atomos?` responde si todos los elementos de una lista son **átomos**, es decir,
si ninguno es un par (`atomo?`, que el ejemplo define como `(not (pair? x))`, responde `#t` también
para `'()`; es el ejercicio 1-6-14 de la práctica de la sección 1.6). Antes de ver la definición,
predecir qué respondería con estas cuatro listas: `(ceibo tala ombu)`, `(ceibo (tala) ombu)`, `()` y
`((ceibo))`. ¿Cuál es la respuesta para la lista vacía? ¿Qué elemento de la lista conviene mirar
primero?
:::

::: ejemplo 1-8-lista-de-atomos lista-de-atomos?
<small>Fuentes: TLS-lat?, TLS-mandamiento-1a, TLS-mandamiento-4a.</small>
:::

- **Línea por línea.** El `cond` tiene tres cláusulas. Si la lista es vacía, la respuesta es `#t`,
  porque ninguno de sus elementos (no hay) es un par. Si el primer elemento es un átomo, la
  respuesta es la de **el resto de la lista**, que es la llamada recursiva sobre `(cdr l)`. En
  cualquier otro caso, el primer elemento es un par, y la respuesta es `#f`. La cláusula `else` va
  última porque un `cond` prueba sus cláusulas en orden: si fuera la primera, se tomaría siempre.
- **Dos reglas para recorrer una lista.** La primera pregunta de un procedimiento que recorre una
  lista es `(null? l)`: sin ese caso, `(car l)` falla en la lista vacía. Y la llamada recursiva va
  **sobre el `cdr`**, que es una lista más corta: se acerca al caso base, como en la sección
  anterior.
- **Valores.** Con `(ceibo tala ombu)` se recorren los tres elementos, se llega a `'()` y la
  respuesta es `#t`. Con `(ceibo (tala) ombu)`, se mira `ceibo`, que es un átomo, y después
  `(tala)`, que es un par: el `#f` aparece antes de mirar `ombu`. `'()` da `#t`, y
  `'(1 "dos" #\3 ())` también, porque `()` es un átomo para `atomo?`.
- **Qué no hace.** Con un argumento que no es una lista propia, como `'(a . b)`, el recorrido llega
  a un `cdr` que no es `'()` ni un par, y el intérprete responde
  `✗ car: argumento de tipo incorrecto (se esperaba pair): b`.
- **Para probar una variante:** escribir `lista-de-numeros?`, que responde si todos los elementos
  son números; escribir `hay-un-par?`, que responde `#t` si **alguno** de los elementos es un par.

### Armar el resultado: la suma y la copia

Un procedimiento que recorre una lista puede devolver un número, y entonces **combina** el `car` con
el resultado de la llamada sobre el `cdr`. El caso base devuelve el neutro de la operación, y la
traza tiene la misma «V» del factorial:

::: ejemplo 1-8-suma-de-una-lista suma de una lista
<small>Fuentes: FRSF-rkt01-molde1, FRSF-guia2-ej4, 6090-HW4-3, TLS-addtup, CA-ej-length-sum-listas.</small>
:::

- **El molde.** Es el factorial con otros nombres: el caso base es la lista vacía, en lugar del 0;
  el paso suma el `car` al resultado del `cdr`, en lugar de multiplicar `n` por el factorial
  anterior. El caso base vale 0, el neutro de `+`, para que `(+ 7 0)` sea 7: la suma de la lista de
  un solo elemento es ese elemento.
- **La traza.** `(suma-de-lista '(3 5 10))`:

  ```text
  (suma-de-lista '(3 5 10))
  = (+ 3 (suma-de-lista '(5 10)))
  = (+ 3 (+ 5 (suma-de-lista '(10))))
  = (+ 3 (+ 5 (+ 10 (suma-de-lista '()))))
  = (+ 3 (+ 5 (+ 10 0)))
  = (+ 3 (+ 5 10))
  = (+ 3 15)
  = 18
  ```

- **El producto.** `producto-de-lista` cambia dos cosas: la operación (`*`) y el neutro (1). El
  factorial de n es el producto de la lista `(1 2 … n)`. Cuando una recursión sobre listas combina
  con una operación, siempre se preguntan las dos cosas: la operación y su neutro, que es la
  respuesta para la lista vacía. El `largo` de una lista es el mismo molde, y es el ejercicio
  1-8-02.
- **Para probar una variante:** escribir la traza de `(producto-de-lista '(2 3 4))`; escribir
  `concatenacion-de-cadenas`, con `string-append` y el neutro `""`.

Un procedimiento puede devolver otra lista, y entonces **construye** con `cons`: la regla es que
las listas se arman con `cons`, y la respuesta para `'()` es `'()`.

::: ejemplo 1-8-copia copia y reverse
<small>Fuentes: TSPL-2.8-ej3, TLS-mandamiento-2.</small>
:::

- **`copia`.** Desarma la lista, con `car` y `cdr`, y la vuelve a armar, con `cons`. El resultado
  es `equal?` al original pero no `eq?`: son listas distintas, con los mismos elementos. Parece
  inútil, pero es el esqueleto de todos los procedimientos que devuelven una lista modificada: se
  cambia lo que se hace con el `car` y se conserva el resto.
- **`reverse`.** R5RS trae `reverse`, que da la lista al revés: `(reverse '(a b c))` es `(c b a)`.
  Solo invierte el nivel de arriba: `(reverse '(1 (2 3) 4))` es `(4 (2 3) 1)`, con la sublista
  `(2 3)` intacta, y invertir dos veces devuelve la lista original. Más abajo, en `reversa`, se la
  escribe a mano.
- **Para probar una variante:** definir `copia-sin-el-ultimo`, que no copie el último elemento
  (ayuda preguntar `null?` sobre el `cdr`).

### Mirar el final de la lista

Dos problemas de la colección L-99 recorren una lista hasta llegar a su final:

::: ejemplo 1-8-ultimo-par El último par de una lista
<small>Fuente: L99-P01. El enunciado está reescrito.</small>
:::

- **El caso base no es `'()`.** El último par es el que tiene `'()` como `cdr`: la pregunta es
  `(null? (cdr l))`, y la lista de un elemento es su propio último par. Con la lista vacía,
  `(cdr '())` es un error: el procedimiento está definido para listas no vacías.
- **La llamada.** Cuando hay más de un elemento, el último par de `l` es el de su `cdr`. No se
  combina nada: la respuesta de la llamada recursiva es la respuesta de la capa externa. Se dice
  entonces que la llamada está **en posición de cola**, y la sección 3.7 vuelve sobre esa forma.

::: ejemplo 1-8-k-esimo El k-ésimo elemento
<small>Fuentes: L99-P03, TLS-pick, CA-7.7.</small>
:::

- **Dos números que cambian.** Cada llamada acorta la lista y baja `k` en uno, hasta que `k` vale
  1: el elemento 1 es el primero. El caso base es `(= k 1)`.
- **Desde 1 o desde 0.** `k-esimo` cuenta desde 1, como L-99 y como *The Little Schemer*;
  `list-ref`, de R5RS, cuenta desde 0, y `(list-ref '(a b c d e) 2)` es el tercero, `c`.
  `elemento-en`, del mismo ejemplo, tiene el molde de `list-ref`. Con la posición 0 o con una lista
  muy corta, no hay elemento que devolver, y el intérprete avisa con un error de `car` o `cdr`
  sobre `'()`.

## Nombrar el resultado de la llamada: el máximo

El máximo de una lista no vacía de números es el mayor entre el primer elemento y el máximo del
resto. Se puede escribir llamando dos veces al procedimiento, o llamándolo una vez y nombrando el
resultado con un `let` (sección 1.7):

::: ejemplo 1-8-maximo-con-let el máximo, con let
<small>Fuentes: FRSF-rkt01-molde5, COMP210-S03-Lab07.</small>
:::

- **Con `let`.** El `let` liga `maximo-del-resto` a la llamada recursiva, que se hace **una vez**, y
  el `if` usa ese nombre dos veces. El caso base es la lista de un solo elemento, no la vacía: el
  máximo de ningún número no existe.
- **Sin `let`.** El `if` compara con la llamada y, si el primer elemento no es mayor, vuelve a
  hacerla para devolver su resultado. `maximo-doble-contado` es esa versión, con el `let`
  imprescindible para contar: devuelve el par `(máximo . llamadas)`. En la lista `(5 4 3 2 1)`, que
  baja, cada elemento es mayor que el máximo del resto, y alcanza una llamada por elemento: 5. En
  `(1 2 3 4 5)`, que sube, cada elemento pierde contra el resto y la llamada se **duplica** en cada
  capa: 31, que es $2^5 - 1$. Con 10 elementos, 1023 llamadas, y con 30, más de mil millones.
  Nombrar el resultado con `let` no es un detalle de estilo: cambia cuánto tarda.
- **El `let` va después del caso base.** Si se escribe el `let` antes del `if` que pregunta por la
  lista de un solo elemento, la llamada `(maximo-de-lista (cdr l))` se hace también con la lista de
  un elemento y llega a `(cdr '())`: error. Los valores de un `let` se evalúan antes que su cuerpo,
  y el caso base tiene que estar donde la recursión todavía no empezó.
- **Para probar una variante:** escribir `menor-de-lista`; escribir la traza de
  `(maximo-de-lista '(3 9 4))` (es el ejercicio 1-8-21).

## Dos procedimientos que se llaman entre sí

La recursión no tiene que ser de un procedimiento consigo mismo. Un número es par si es 0 o si su
anterior es impar, y es impar si no es 0 y su anterior es par: cada predicado se define con el otro,
y el argumento baja en uno en cada llamada.

::: ejemplo 1-8-par-impar par? e impar?
<small>Fuentes: TYS-6-ej2, TSPL-3.5-ej2, TSPL-2.8.6, COMP210-S03-Lab07.</small>
:::

- **Recursión mutua.** `par?` llama a `impar?`, y `impar?` llama a `par?`. En el nivel superior,
  con `define`, el orden no importa: el cuerpo de un procedimiento solo se evalúa cuando se lo
  llama, y para entonces los dos nombres existen (sección 1.5, «Nombres que todavía no existen»).
- **Traza.** `(par? 3)` es `(impar? 2)`, que es `(par? 1)`, que es `(impar? 0)`, que es `#f`. Los
  dos casos base son opuestos: `(par? 0)` es `#t`, e `(impar? 0)` es `#f`.
- **Definiciones internas.** `paridad` pone los dos predicados dentro de un procedimiento, con
  `define`: se llaman `mi-par?` y `mi-impar?` para no confundirlos con los globales, y se ven entre
  sí aunque uno se escriba antes que el otro. El cuerpo termina con **una** expresión, el `if`.
- **Para probar una variante:** escribir la traza de `(impar? 4)`; mirar qué pasa con `(par? -1)`
  (el argumento se aleja del 0: la segunda manera de no terminar).

## letrec

La sección 1.7 presentó el `let`, con una limitación: los nombres que liga **no se ven en las
expresiones de las ligaduras**. Un procedimiento local que se llama a sí mismo, o dos que se llaman
entre sí, necesitan lo contrario. La forma para eso es `letrec`, que se escribe igual que `let`,
pero cuyos nombres se ven en **todas** las ligaduras y en el cuerpo:

```scheme sin-ejecutar
(letrec ((nombre-1 expresión-1)
         (nombre-2 expresión-2))
  cuerpo)
```

::: ejemplo 1-8-letrec letrec
<small>Fuentes: TYS-6.1-ej2, TYS-6.1-ej1, TSPL-3.2-ej2, TSPL-3.2-ej3, TSPL-3.5-ej3, PRE-3.2b.</small>
:::

- **Con `let` no se puede.** Con `let`, los dos predicados de `paridades` no se verían entre sí:
  `(let ((par? (lambda (k) … (impar? …))) (impar? …)) …)` busca `impar?` fuera del `let`, y el
  intérprete responde `✗ variable no definida: impar?`. Por eso el `let` no sirve para un
  procedimiento local recursivo, ni para la recursión mutua.
- **Con `letrec` sí.** `paridades` liga los dos nombres a procedimientos que se ven entre sí, y el
  cuerpo devuelve la lista de las dos respuestas: `(paridades 10)` es `(#t #f)`, y `(paridades 7)`,
  `(#f #t)`.
- **La recursión de un solo procedimiento.** `suma-hasta-local` liga `suma` con `letrec` y la llama
  desde el cuerpo: es el `suma-hasta` de arriba, escondido dentro de un procedimiento.
- **Una restricción.** Las expresiones de las ligaduras no deben necesitar el **valor** de los otros
  nombres mientras se las evalúa: un `lambda` solo nombra a los otros, y su cuerpo solo se evalúa
  cuando se lo llama. En `(letrec ((a 1) (b (+ a 1))) b)`, la expresión de `b` usa el valor de `a`,
  y R5RS lo declara un error. Los intérpretes reaccionan distinto: DrRacket en modo R5RS
  (`plt-r5rs`) responde `a: undefined; cannot use before initialization`; el de este sitio y
  `racket` devuelven 2. Un programa de la Parte I no se apoya en eso: para encadenar valores,
  `let*`.
- **Los `define` internos son un `letrec`.** El cuerpo de `suma-hasta-interna` define `suma` y la
  llama: la sección 1.7 ya mostró que los `define` internos se ven entre sí, y esta es la razón.
  Dentro de un procedimiento, un `define` interno es la forma más corta de un `letrec`, y la que más
  se usa. R6RS agrega un `letrec*`, que el curso no usa.
- **Para probar una variante:** escribir `factorial-local` con un `letrec`, y con un `define`
  interno; el ejercicio 1-8-25 pide pasar un procedimiento de `let` con nombre a `letrec`.

## El let con nombre

Los ejemplos de `letrec` muestran un patrón que se repite: se define un procedimiento local, y
enseguida se lo llama una vez con valores iniciales, como `suma` en `suma-hasta-local`. R5RS tiene
una forma que junta las dos cosas, el **`let` con nombre**:

```scheme sin-ejecutar
(let nombre ((variable-1 inicial-1)
             (variable-2 inicial-2))
  cuerpo)
```

Es una abreviatura de un `letrec` que liga `nombre` a un `lambda` de las variables, con ese cuerpo,
y llama a `nombre` con los valores iniciales:

```scheme sin-ejecutar
((letrec ((nombre (lambda (variable-1 variable-2) cuerpo)))
   nombre)
 inicial-1 inicial-2)
```

::: ejemplo 1-8-let-con-nombre la cuenta regresiva
<small>Fuentes: TYS-6.2-ej2, TYS-6.2-ej1, TSPL-3.2-ej5.</small>
:::

- **Con `letrec`.** `cuenta-regresiva` devuelve, en lugar de mostrar cada número, la lista de `n` a
  1 seguida de un símbolo final, `despegue`. `bajar` se llama a sí mismo con `k - 1` y arma la
  lista con `cons`: es el esqueleto de siempre, con un caso base que devuelve `'(despegue)`.
- **Con `let` con nombre.** `cuenta-regresiva-2` es lo mismo: `bajar` es el nombre y `((k n))`, su
  único parámetro con su valor inicial. La primera llamada, con `n`, está implícita en el `let`.
- **Dos variables.** `reversa` es `reverse`, escrita a mano. `vuelta` tiene dos variables, `resto`,
  la parte de la lista que falta recorrer, y `acumulada`, la lista armada hasta ahora. En cada
  vuelta pasa el primero de `resto` al frente de `acumulada`, y al llegar a `'()` devuelve
  `acumulada`: `(reversa '(a b c d))` es `(d c b a)`.
- **El reemplazo de `do`.** Los lenguajes imperativos repiten con `while` o con `for`, que
  modifican una variable contadora. R5RS tiene `do`, que hace lo mismo, y que el curso no usa. El
  `let` con nombre lo reemplaza **sin modificar nada**: cada «vuelta» es una llamada con valores
  nuevos, y las variables del `let` valen siempre lo que valían al empezar esa llamada.
- **Para probar una variante:** escribir `suma-hasta` con `let` con nombre; escribir
  `cuenta-ascendente`, que devuelva `(1 2 … n despegue)`.

## Factorial con acumulador

El `factorial` del comienzo deja las multiplicaciones pendientes: cada capa espera a la siguiente.
Una alternativa es **llevar el producto ya hecho**, en una variable más, y multiplicar a medida que
se baja. Es otra manera de armar la cadena de papel de la actividad inicial: **una sola persona** va
agregando eslabones a una cadena que ya empezó, y lleva la cuenta de los que faltan, hasta que se
cumple el largo pedido. Nadie espera a nadie.

::: ejemplo 1-8-factorial-iterativo factorial recursivo e iterativo
<small>Fuentes: TSPL-3.2-ej7, PDR-RES-005, CA-ej-factorial-iterativo, CA-ej-cadena-iterativa,
CA-ej-factorial-product-let.</small>
:::

- **El recursivo, con `let` con nombre.** `factorial-recursivo` es la definición de siempre, con el
  procedimiento local `hasta`. La llamada `(hasta (- k 1))` está **dentro** de una multiplicación:
  después de contestar, la capa todavía tiene que multiplicar.
- **El iterativo.** `factorial-iterativo` tiene dos variables: `k`, el número que falta, y
  `acumulado`, el producto ya calculado. Cada vuelta multiplica y baja, y al llegar a 0 el
  acumulado es la respuesta:

  ```text
  (producto 4 1)
  = (producto 3 4)       ; k = 4: acumulado 1 · 4
  = (producto 2 12)      ; k = 3: 4 · 3
  = (producto 1 24)      ; k = 2: 12 · 2
  = (producto 0 24)      ; k = 1: 24 · 1
  = 24
  ```

  La traza ya no tiene forma de «V»: no crece. Cada paso reemplaza la llamada por otra llamada, en
  posición de cola, sin multiplicaciones pendientes.
- **Programa y proceso.** Los dos procedimientos son recursivos como **programas**: se llaman a sí
  mismos. Como **procesos**, el primero es recursivo (deja pendientes) y el segundo es
  **iterativo**: guarda su estado en las variables, y no necesita recordar nada más. En C, una
  versión así se escribe con un `while`, modificando `k` y `acumulado`; aquí cada vuelta es una
  llamada con valores nuevos. Scheme garantiza que una llamada de cola no consume más espacio, y la
  sección 3.7 vuelve sobre esa garantía y sobre los invariantes.
- **La actualización es simultánea.** En `fibonacci-iterativo`, la llamada
  `(paso siguiente (+ actual siguiente) (- faltan 1))` calcula los **tres** valores nuevos con los
  valores viejos de las tres variables, y solo entonces empieza la vuelta siguiente. Si se
  escribe con `let*`, para «nombrar primero el valor nuevo»:

  ```scheme
  (define (fibonacci-mal n)
    (let paso ((actual 0) (siguiente 1) (faltan n))
      (if (= faltan 0)
          actual
          (let* ((actual siguiente)
                 (siguiente (+ actual siguiente)))
            (paso actual siguiente (- faltan 1))))))
  (fibonacci-mal 10)
  ```

  el segundo nombre usa ya el `actual` nuevo, y el resultado es 512 en lugar de 55. Con `let` (o con
  la llamada directa) las dos expresiones se evalúan con los valores viejos. El orden de las
  actualizaciones importa en un `let*`, y no importa en una llamada.
- **Para probar una variante:** escribir la traza de `(factorial-iterativo 5)`; definir
  `potencia-iterativa`, con la base, el exponente que falta y el producto acumulado.

## Buscar con un índice

Un `let` con nombre con dos variables sirve para llevar un contador **junto** al recorrido de una
lista:

::: ejemplo 1-8-posicion la posición de un elemento
<small>Fuente: TYS-6.3-ej1.</small>
:::

- **El recorrido.** `buscar` tiene `resto`, la parte que falta, e `indice`, la posición del primero
  de `resto` en la lista original. Si `resto` se acabó, el elemento no está: `#f`. Si el primero es
  el buscado, la respuesta es el índice. Si no, se sigue con el `cdr` y con el índice más uno.
- **`equal?`.** Compara con la igualdad de la sección 1.4, así que sirve para símbolos, números y
  cadenas: `(posicion "luna" '("sol" "luna" "mar"))` es 1.
- **Cola.** Las llamadas recursivas son el resultado de la capa, sin nada pendiente: es un
  procedimiento iterativo, como el factorial con acumulador.
- **Para probar una variante:** devolver 1 en lugar de 0 para el primero, como `k-esimo`; devolver
  la lista de **todas** las posiciones (con `cons`, y sin cola).

## map

Muchas recursiones sobre listas hacen lo mismo con cada elemento y juntan los resultados: los
valores absolutos de una lista, por ejemplo.

::: ejemplo 1-8-map map
<small>Fuentes: TYS-6.4-ej1, TYS-6.4-ej3, TSPL-2.8-ej7, CA-ej-map-builtin.</small>
:::

- **`map` con un procedimiento.** `(map procedimiento lista)` aplica el procedimiento a cada
  elemento y devuelve la lista de los resultados, en el mismo orden. Se lo puede dar con un nombre
  (`abs`, `string-length`) o con un `lambda`: `(map (lambda (x) (* x x)) '(1 2 3 4 5))` es
  `(1 4 9 16 25)`. Es el uso más frecuente de un procedimiento como argumento de otro (sección 1.5),
  que el capítulo 5 desarrolla.
- **`map` con dos listas.** `(map + '(1 2 3) '(10 20 30))` suma elemento a elemento y da
  `(11 22 33)`. El procedimiento debe aceptar tantos argumentos como listas se den.
- **La recursión que `map` esconde.** `valores-absolutos` es la recursión sobre una lista de
  siempre. `mapear`, del mismo ejemplo, es lo mismo con el procedimiento como parámetro: así se
  puede escribir `map`. R5RS no fija en qué orden aplica el procedimiento a los elementos: en la
  Parte I no importa, porque los procedimientos no tienen efectos.
- **Para probar una variante:** `(map string-length '("sol" "luna"))`; los primeros cinco cuadrados
  (para el ejercicio 1-8-12, con `numeros-hasta`).

## La raíz cuadrada de Newton

Un problema numérico clásico mezcla las dos ideas de la sección: una recursión que se acerca a su
resultado por pasos, y procedimientos auxiliares pequeños que se nombran por lo que devuelven. Para
calcular la raíz de `x`, se parte de una estimación (por ejemplo, 1.0) y se **mejora**: el promedio
entre la estimación `e` y `x/e` está más cerca de la raíz. Se repite hasta que `e²` difiere de `x`
en menos de una tolerancia, aquí 0.001.

::: ejemplo 1-8-raiz-cuadrada la raíz de Newton
<small>Fuentes: L2-ej5, TEC-EX-14, UCO-T4-EJ3, RFSE-ej-raiz-newton; el diseño en auxiliares
pequeños es el de SICP 1.1.7.</small>
:::

- **Los auxiliares.** `suficiente?` responde si la estimación sirve, `mejorada` calcula la nueva, y
  `promedio` y `cuadrado` son los de siempre. Cada uno se prueba solo: `(mejorada 1.0 9)` es 5.0, y
  `(mejorada 5.0 9)`, 3.4.
- **La recursión.** `raiz-desde` es el bucle: si la estimación alcanza, es la respuesta; si no, se
  llama con la estimación mejorada y el **mismo** `x`. El argumento que cambia es la estimación; el
  que no cambia, `x`, hay que pasarlo igual en cada llamada.
- **Traza informal** de `(raiz 9)`: las estimaciones son 1.0, 5.0, 3.4, 3.023529411764706 y
  3.00009155413138. La última cumple la tolerancia, y es el resultado: tres cifras decimales
  correctas, no la raíz exacta. Con 2 da 1.4142156862745097.
- **Dónde termina.** No hay un caso base en el sentido del factorial: la condición de parada es
  numérica, y alcanza para los `x` positivos de tamaño corriente. Con una tolerancia fija de 0.001,
  la raíz de un número muy chico sale mal: `(raiz 0.0001)` responde un valor cercano a 0.0323,
  porque esa estimación ya cumple la tolerancia, y la raíz es 0.01. Con uno muy grande, como `1e13`
  (un 1 seguido de trece ceros), la diferencia no baja nunca de la tolerancia. Con `x` negativo,
  `e²` nunca se acerca a `x`, y la recursión no termina.
- **Para probar una variante:** cambiar la tolerancia a 0.000001; empezar con 100.0 en lugar de 1.0
  y comparar la cantidad de pasos; probar el resultado de `(raiz 2)` con `probar-aprox` del curso.

Este diseño tiene un defecto: `raiz-desde`, `suficiente?` y `mejorada` reciben `x` en cada llamada,
aunque `x` no cambia, y los auxiliares están a la vista de cualquiera. Con definiciones internas
(sección 1.7) quedan ocultos y sin el parámetro repetido:

::: ejemplo 1-8-raiz-en-bloque la raíz con definiciones internas
<small>Fuentes: L5-ej3, CHI-RAM-2, SICP-ej-raiz-por-aproximaciones (SICP 1.1.8, la estructura de
bloque).</small>
:::

- **Estructura de bloque.** Los tres auxiliares están dentro de `raiz`, y `x` es una **variable
  libre** en ellos: es el parámetro de `raiz`, que se ve por el ámbito léxico (sección 1.7). No
  hace falta pasarlo en cada llamada.
- **El único procedimiento que se ve** desde afuera es `raiz`. El cuerpo termina con una sola
  expresión, la llamada `(desde 1.0)`, después de las tres definiciones.
- **Para probar una variante:** agregar un `promedio` interno; comparar con la versión anterior los
  resultados de `(raiz 16)` y `(raiz 0.25)`.

::: haskell
La recursión en Haskell y en ML se escribe con **patrones**: una ecuación por caso, y se usa la
primera cuyo patrón coincide con el argumento. El factorial, con patrones y con guardas:

```haskell
factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)

factorial' :: Integer -> Integer
factorial' n
  | n == 0    = 1
  | otherwise = n * factorial' (n - 1)
```

Las listas, con el patrón `(x:xs)` («un primer elemento `x` y un resto `xs`») para la lista no
vacía y `[]` para la vacía: las dos cláusulas del `cond` de `suma-de-lista`.

```haskell
sumaDeLista :: Num a => [a] -> a
sumaDeLista []     = 0
sumaDeLista (x:xs) = x + sumaDeLista xs

mapear :: (a -> b) -> [a] -> [b]
mapear _ []     = []
mapear f (x:xs) = f x : mapear f xs
```

La variable de acumulación se escribe con un auxiliar local, que cumple el papel del `let` con
nombre:

```haskell
factorialIter :: Integer -> Integer
factorialIter n = go n 1
  where
    go 0 acumulado = acumulado
    go k acumulado = go (k - 1) (k * acumulado)
```

En ML, `fun factorial 0 = 1 | factorial n = n * factorial (n - 1)` en Standard ML, y
`let rec factorial n = if n = 0 then 1 else n * factorial (n - 1)` en OCaml, donde `rec` cumple el
papel de `letrec`. En Haskell todas las definiciones se ven entre sí y a sí mismas, sin ninguna
palabra especial. Hay una diferencia más profunda, de tipos: `[a]` es una lista de elementos **todos
del mismo tipo `a`**, y una función como `lista-de-atomos?` no tiene sentido sobre ese tipo; en
Scheme una lista puede mezclar números, símbolos y otras listas. Los tipos vuelven en la sección
2.8, y la evaluación perezosa (con la que `where` puede nombrar valores que todavía no se
calcularon), en el capítulo 6.
:::

Ejercicios de esta sección: [Práctica 1.8](./practica-1-8.md) (primero los ★).
