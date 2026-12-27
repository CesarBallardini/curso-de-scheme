---
prev:
  text: "1.5 Procedimientos"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-5
next:
  text: "1.7 Variables léxicas"
  link: /parte-1/capitulo-01-arranque-rapido/seccion-1-7
---

# 1.6 Condicionales

Los procedimientos de la sección 1.5 calculan siempre de la misma manera: `cuadrado` multiplica, sea
cual sea el número. Muchos cálculos, en cambio, dependen de los datos: el valor absoluto de un número
negativo es su opuesto, y el de uno positivo es el número mismo; un impuesto cobra una tasa u otra
según el precio. Esta sección presenta las formas especiales que **eligen** qué calcular: `if`, que
elige entre dos expresiones; `cond`, que elige entre varias; `case`, que compara un valor con
listas de datos; y `and` y `or`, que combinan condiciones. En el camino aparecen los procedimientos
que buscan en una lista (`memq`, `memv`, `member`), los que buscan en una tabla de pares (`assq`,
`assv`, `assoc`) y los predicados de caracteres.

::: actividad
Escribir con palabras, sin código, la regla que decide qué nota conceptual corresponde a una nota
numérica de 0 a 10: desaprobado, aprobado, bueno, muy bueno o sobresaliente. ¿Cuántas preguntas
hay que hacerle a la nota, como mínimo, para decidir? ¿Importa en qué orden se hacen?
:::

## if

`if` tiene tres partes: la **condición**, la **consecuencia** y la **alternativa**. Evalúa primero
la condición; si su valor es verdadero, evalúa la consecuencia, y si es falso, la alternativa. El
valor del `if` es el de la rama que se evaluó. La otra rama no se evalúa.

```scheme sin-ejecutar
(if condición consecuencia alternativa)
```

::: ejemplo 1-6-if if
<small>Fuentes: TYS-4-ej1, TYS-4-ej2, CA-ej-impuesto-con-umbral.</small>
:::

- **Las dos ramas.** En `(if (> 5 3) 'mayor 'no-mayor)`, la condición `(> 5 3)` vale `#t`, y el
  `if` vale la consecuencia, `mayor`. Con `(> 3 5)`, la condición vale `#f`, y el `if` vale la
  alternativa, `no-mayor`. Las ramas se escriben citadas porque son símbolos: sin la comilla,
  `mayor` sería un nombre, y el intérprete buscaría su valor.
- **Una condición con nombres.** `presion` vale 80, y `(> presion 70)` vale `#t`: el neumático
  está en una presión segura. La condición es una expresión cualquiera, y se evalúa con la regla de
  siempre. En la forma siguiente, `(< presion 60)` es `(< 80 60)`, que vale `#f`, y el `if` vale la
  alternativa, `normal`: la presión no es baja.
- **Lo que cuenta como verdadero.** En Scheme, el único valor falso es `#f`. Todo lo demás cuenta
  como verdadero en una condición: el 0, la lista vacía y la cadena vacía también (sección 1.4). Por
  eso `(if 0 'verdadero 'falso) ⇒ verdadero`. En otros lenguajes el 0 o la lista vacía son falsos;
  en Scheme, no.
- **Un `if` es una expresión.** Tiene un valor, y puede ir en cualquier lugar donde va un valor:
  `(+ 1 (if (> presion 70) 10 20))` suma 1 al valor del `if`, que es 10, y vale 11. Las dos ramas
  ni siquiera tienen que ser del mismo tipo: `(if (even? 7) "par" 'impar)` vale el símbolo `impar`,
  pero si 7 fuera par valdría una cadena.
- **En un procedimiento.** `estado-del-neumatico` recibe la presión medida y la compara con 70. La
  condición depende del argumento, y por eso cada llamada puede elegir una rama distinta. La traza
  de `(estado-del-neumatico 65)` muestra el paso en que el `if` se reemplaza por una de sus ramas:

  ```text
  (estado-del-neumatico 65)
  = (if (> 65 70) 'segura 'insegura)
  = (if #f 'segura 'insegura)
  = insegura
  ```

- **Solo se evalúa una rama.** `tasa-municipal` cobra el 3 % de la valuación de una propiedad, pero
  no cobra nada por debajo de $20000. Las dos ramas son expresiones de clases distintas: un número
  suelto y una cuenta. La traza de `(tasa-municipal 50000)` muestra qué pasa con cada una:

  ```text
  (tasa-municipal 50000)
  = (if (< 50000 20000) 0 (* 3/100 50000))
  = (if #f 0 (* 3/100 50000))
  = (* 3/100 50000)
  = 1500
  ```

  La condición se evalúa primero, y vale `#f`. Con eso, el `if` se reemplaza por la alternativa, y
  el 0 se descarta sin evaluarlo. Con 15000, la condición vale `#t`, y es la cuenta la que nunca se
  hace. Que una rama quede sin evaluar es lo que distingue a `if` de un procedimiento, y el ejemplo
  siguiente lo aprovecha.

La sección 1.4 mostró que R5RS permite un `if` sin alternativa, cuyo valor no está especificado si
la condición es falsa. La Parte I no lo usa: todos sus `if` tienen las dos ramas. DrRacket, con
`#lang racket`, ni siquiera lo acepta: responde `if: missing an "else" expression`.

Para probar una variante: cambiar `presion` a 55 y predecir el valor de cada forma antes de
ejecutar; escribir `estado-del-neumatico` para que devuelva `baja` por debajo de 60.

## El recíproco: preguntar antes de dividir

El recíproco de un número n es 1/n, y el de 0 no existe: `(/ 1 0)` es un error. Un procedimiento que
calcula el recíproco tiene que preguntar antes de dividir, y **no** dividir cuando n es cero.

::: ejemplo 1-6-reciproco El recíproco, y por qué if es especial
<small>Fuentes: TSPL-2.7-ej2, TSPL-2.1-ej4, TSPL-2.7-ej4, TSPL-2.7-ej7, TSPL-2.7-ej8.</small>
:::

- **El caso especial primero.** `reciproco` pregunta si `n` es 0. Si lo es, devuelve el símbolo
  `sin-reciproco` y la división no se evalúa; si no, divide. Con un racional el resultado es exacto,
  `(reciproco 1/3) ⇒ 3`, y con un inexacto, inexacto, `(reciproco 0.5) ⇒ 2.0`. El recíproco del
  recíproco de 5 es otra vez 5.
- **Con `and`.** `reciproco-o-falso` dice lo mismo de otra manera: «n no es cero, **y** el valor es
  1/n». `and` evalúa `(not (= n 0))`; si vale `#f`, se detiene y responde `#f`, sin evaluar la
  división. Si vale `#t`, sigue, y responde el valor de la última parte, el recíproco. Más abajo,
  en «and, or y lo que cuenta como verdadero», se ve en detalle.
- **Validar el argumento.** `(reciproco 'cinco)` daría un error al comparar: `=` solo compara
  números, y el intérprete responde `✗ =: argumento de tipo incorrecto (se esperaba number): cinco`.
  `reciproco-seguro` pregunta primero si el argumento es un número. El **orden** dentro del `and`
  importa: escrito `(and (not (= x 0)) (number? x))`, la comparación se evalúa antes que la
  pregunta, y el error vuelve a aparecer. La cadena `"5"` tampoco es un número, aunque su texto
  lo parezca: `(number? "5") ⇒ #f`, el `and` se detiene ahí, y `(reciproco-seguro "5") ⇒ #f`.
- **Señalar el error con un valor.** Las versiones de *The Scheme Programming Language* señalan el
  caso imposible con una cadena de aviso o con un error. Aquí se devuelve un valor que lo indica, un
  símbolo o `#f`: el resultado sigue siendo un valor que quien llama puede preguntar con un `if`.
- **Un `if` hecho procedimiento.** La sección 1.4 mostró por qué `if` no puede ser un
  procedimiento: un procedimiento evalúa todos sus operandos antes de empezar. `si` lo comprueba
  con la división de este ejemplo. `(si (> 2 1) 'mayor 'menor)` funciona, pero en la última forma
  la condición es verdadera y, aun así, el intérprete responde `✗ division by zero`: `(/ 1 0)` se
  evaluó antes de aplicar `si`. Es la división que `reciproco` evita, porque su `if` no la evalúa
  cuando n es 0.

Para probar una variante: cambiar la última forma por `(if (= 0 0) 'sin-reciproco (/ 1 0))` y
comparar; escribir `reciproco-seguro` con el `and` en el otro orden y aplicarlo a `'cinco`.

## Seis maneras de escribir abs

Un mismo cálculo se puede escribir de muchas maneras. El valor absoluto de n es n si n no es
negativo, y su opuesto si lo es.

::: ejemplo 1-6-valor-absoluto Seis maneras de escribir abs
<small>Fuentes: TSPL-2.7-ej1, C311-a0-7, TEC-EX-05.</small>
:::

- **La versión directa.** `valor-absoluto` pregunta si `n` es negativo; si lo es, devuelve
  `(- 0 n)`, que es su opuesto. La traza de `(valor-absoluto -77)` es:

  ```text
  (valor-absoluto -77)
  = (if (< -77 0) (- 0 -77) -77)
  = (if #t (- 0 -77) -77)
  = (- 0 -77)
  = 77
  ```

- **Cuatro maneras de hacer la pregunta.** `valor-absoluto-2` invierte la pregunta, «¿n es mayor o
  igual que 0?», y con ella las ramas. `valor-absoluto-3` niega la pregunta original con `not`.
  `valor-absoluto-4` escribe «mayor o igual» como «mayor, o igual», con `or`. `valor-absoluto-5`
  separa el cero en un `if` propio, dentro de la alternativa de otro: es un `if` **anidado**.
- **Elegir el operador.** `valor-absoluto-6` no elige un número sino un **procedimiento**:
  `(if (>= n 0) + -)` vale `+` o `-`, y el resultado se aplica a 0 y `n`. Con n = -5/2, el `if` vale
  `-`, y `(- 0 -5/2) ⇒ 5/2`; con 3.5 vale `+`, y `(+ 0 3.5) ⇒ 3.5`. Es la regla de la combinación de
  la sección 1.4: el operador puede ser cualquier expresión cuyo valor sea un procedimiento.
- **Las seis dan lo mismo.** La lista aplica las cinco variantes a -5, y todas dan 5.
- **La primitiva.** R5RS trae el valor absoluto como primitiva, `abs`. Escribirlo a mano sirve
  para practicar; en un programa se usa `abs`.

Con `cond`, que se presenta enseguida, la versión directa se escribe
`(cond ((< n 0) (- n)) (else n))`, donde `(- n)` es el opuesto con un solo argumento. No es una
séptima manera: es la misma pregunta con otra forma, porque un `if` es un `cond` de dos cláusulas.

Para probar una variante: escribir una séptima versión con `<=` y la alternativa `n`; aplicar las
seis versiones a `0` y a `-0.5`.

## if anidados y cond

Cuando hay más de dos casos, un `if` se anida dentro de otro. `cond` escribe lo mismo sin anidar:
una lista de **cláusulas**, cada una con una condición y una expresión. `cond` evalúa las
condiciones en orden, de arriba abajo, y en la primera que es verdadera evalúa su expresión, que es
el valor del `cond`. La cláusula `else` va al final y se elige si ninguna otra lo fue.

```scheme sin-ejecutar
(cond (condición-1 expresión-1)
      (condición-2 expresión-2)
      …
      (else expresión))
```

::: ejemplo 1-6-comparar-caracteres if anidados y cond
<small>Fuentes: TYS-4.2-ej1, TYS-4.2-ej2. El carácter es un parámetro, para que el bloque sea
autónomo.</small>
:::

- **Tres casos con `if` anidados.** `comparacion-con-c` responde -1, 0 o 1 según el carácter vaya
  antes, sea igual o vaya después de `#\c`. El primer `if` separa «antes»; su alternativa es otro
  `if`, que separa «igual» de «después». Cada `if` decide entre dos, y el anidado decide el resto.
- **Los mismos casos con `cond`.** `comparacion-con-c-2` escribe una cláusula por caso, todas al
  mismo nivel. La traza de `(comparacion-con-c-2 #\x)` prueba las condiciones una por una:

  ```text
  (comparacion-con-c-2 #\x)
  = (cond ((char<? #\x #\c) -1) ((char=? #\x #\c) 0) (else 1))
  = (cond ((char=? #\x #\c) 0) (else 1))    ; la primera condición vale #f
  = (cond (else 1))                         ; la segunda también
  = 1
  ```

  La expresión de una cláusula se evalúa solo si su condición fue la elegida, igual que las ramas
  de un `if`.
- **El orden de los caracteres.** `char<?` compara los códigos de los caracteres (sección 1.2). Las
  mayúsculas tienen códigos menores que las minúsculas, `(char->integer #\C) ⇒ 67` y
  `(char->integer #\c) ⇒ 99`, y por eso `#\C` va antes que `#\c`. El espacio, con código 32, va
  antes que todas las letras.

Un `if` es un `cond` de dos cláusulas: `(if c a b)` dice lo mismo que `(cond (c a) (else b))`. La
regla para pasar de `if` anidados a `cond` es esa, aplicada a cada `if` anidado en la alternativa:
cada condición pasa a ser una cláusula, y la última alternativa, el `else`.

Dos detalles de `cond`, que se usan poco pero aparecen en la práctica:

- **Sin `else`.** Si ninguna condición es verdadera y no hay `else`, el valor no está especificado,
  como el del `if` sin alternativa. El sitio no escribe nada, y dentro de una lista muestra
  `(#<unspecified>)`; DrRacket tampoco escribe nada, y en una lista muestra `(#<void>)`. La
  Parte I escribe siempre el `else`, o se asegura de que alguna condición sea verdadera.
- **Una cláusula sin expresión.** `(cond ((> 3 5)) ((+ 2 3)) (else 'nada))` vale 5: si una
  cláusula tiene solo la condición, el valor del `cond` es el de la condición misma. Aquí `(+ 2 3)`
  vale 5, que no es `#f`.

```scheme
(cond ((> 3 5)) ((+ 2 3)) (else 'nada))
```

Para probar una variante: escribir `comparacion-con-c-2` con la cláusula de `char=?` primero, y
comprobar que da lo mismo; escribir con `cond` una comparación de dos números que dé -1, 0 o 1.

## El orden de las cláusulas

En `cond`, cada condición se prueba solo si las anteriores fueron falsas. Una cláusula puede
apoyarse en eso: la segunda no necesita repetir lo que la primera ya descartó.

::: ejemplo 1-6-impuesto-por-tramos Impuesto por tramos
<small>Fuentes: HtDP2e-mp-4.6, TSPL-2.7-ej10, CA-1.5. Datos propios.</small>
:::

- **Tres tramos.** Por debajo de $10000 no se paga impuesto; desde $10000 y por debajo de $100000,
  se paga el 10 %; y desde $100000, el 21 %. La segunda cláusula pregunta solo
  `(< precio 100000)`: si se llegó hasta ella, ya se sabe que el precio no es menor que 10000. Las
  tasas se escriben `1/10` y `21/100`, exactas, y el impuesto de un precio entero es entero:
  `(impuesto 45000) ⇒ 4500`. Con un precio inexacto, el resultado es inexacto, `1250.0`.
- **Los bordes.** Los ejemplos prueban un valor de cada tramo y también los bordes, 10000 y 100000,
  que es donde un `<` en lugar de `<=` cambia el resultado. Los bordes son los primeros casos que
  conviene probar en un procedimiento por tramos.
- **El orden importa.** `impuesto-mal-ordenado` pone primero la cláusula de `(< precio 100000)`. Un
  precio de 5000 la cumple, y paga 500 en lugar de 0. La cláusula de `(< precio 10000)` no se elige
  nunca: todo precio menor que 10000 también es menor que 100000, y la anterior lo elige antes.
- **Intervalos completos.** `impuesto-por-intervalos` escribe cada tramo con sus dos extremos, con
  `and`. Así las cláusulas no se superponen, y el orden deja de importar: van en cualquier orden y
  dan lo mismo. Es más largo y repite comparaciones, pero cada cláusula se entiende sola.
- **Un salto en el borde.** El borde tiene otro problema, que no es de programación sino de las
  reglas. Un precio de $9999 no paga nada, y quedan $9999; uno de $10000 paga $1000, y quedan $9000.
  Un peso más de precio paga mil pesos más de impuesto, y deja 999 pesos menos. La solución es la
  **tasa marginal**: cada tasa se aplica solo a la parte del precio que cae en su tramo. En
  `impuesto-marginal`, el tramo del medio cobra el 10 % de lo que excede 10000,
  `(* 1/10 (- precio 10000))`, y en el borde paga 0: el salto desaparece. En el tramo alto, lo que
  excede 100000 paga el 21 %, y a eso se le suma lo que pagó todo el tramo del medio, el 10 % de
  90000, que son 9000. Así, `(impuesto-marginal 250000)` es 9000 más el 21 % de 150000, 40500, y
  `(impuesto-marginal 100000)` es 9000, lo mismo con que termina el tramo anterior. Los dos
  procedimientos tienen la misma forma, un `cond` de tres cláusulas en el mismo orden; lo que cambia
  es la cuenta de cada rama.

Para probar una variante: agregar un cuarto tramo, del 35 % desde 1000000; poner las cláusulas de
`impuesto-por-intervalos` en otro orden y comprobar que nada cambia; aplicar `impuesto-marginal` a
99999 y a 100001, y comprobar que no hay salto.

## and, or y lo que cuenta como verdadero

La sección 1.4 presentó `and` y `or` como formas especiales que se detienen antes de tiempo. Su
valor no es siempre `#t` o `#f`: es el valor de una de sus subformas.

::: ejemplo 1-6-veracidad and, or y lo que cuenta como verdadero
<small>Fuentes: TYS-4.4-ej1, TYS-4.4-ej2, TYS-4.4-ej3, TSPL-2.7-ej3, TSPL-2.7-ej5.</small>
:::

- **Lo que ya se vio.** La sección 1.4 presentó las reglas: `and` responde `#f` en cuanto una
  subforma vale `#f`, o el valor de la última, `(and 1 2) ⇒ 2` y `(and #f 1) ⇒ #f`; `or` responde
  el primer valor que no es `#f`, o `#f` si no hay ninguno, `(or 1 2) ⇒ 1`, `(or #f 1) ⇒ 1` y
  `(or #f (> 1 2)) ⇒ #f`. Y los dos se detienen en cuanto conocen la respuesta, así que
  `(and 1 #f (car '()))` y `(or 1 #f (car '()))` no llegan a evaluar el `car`.
- **Para qué sirven en una condición.** Con subformas booleanas, `and` es la conjunción de la
  lógica: `(and (> 3 2) (< 3 5)) ⇒ #t`. Con otras, el resultado no es un booleano:
  `(and (> 3 2) 'entre)` vale el símbolo `entre`, y `(or (> 1 2) 'ninguno)` vale `ninguno`, de modo
  que un `or` da un valor por omisión. Y esa detención antes de tiempo, que se llama
  **cortocircuito**, protege una subforma que puede fallar: se pone antes la condición que la hace
  segura, como en `empieza-con-a?`, más abajo. El capítulo 6 vuelve sobre el orden de evaluación.
- **`not`.** A diferencia de `and` y `or`, `not` es un procedimiento, porque necesita su argumento.
  Responde `#t` para `#f`, y `#f` para cualquier otro valor: `(not 0) ⇒ #f` y `(not '()) ⇒ #f`.
  `(not (not 'algo))` es `#t`: dos negaciones convierten cualquier valor en el booleano que le
  corresponde.
- **`null?` y un `cdr` que no falla.** `null?` pregunta si una lista es vacía. `resto` devuelve el
  `cdr` de una lista, salvo que sea vacía, y entonces devuelve la lista vacía en lugar del error.
  En Common Lisp, el `cdr` de la lista vacía es la lista vacía; en Scheme es un error, como muestra
  la última forma: `✗ cdr: argumento de tipo incorrecto (se esperaba pair): ()`. DrRacket lo dice
  en inglés: `cdr: contract violation`, con `expected: pair?` y `given: '()`.
- **`and` como guarda.** `empieza-con-a?` pregunta si `x` es un par **antes** de tomar su `car`. Con
  `'()` o con el símbolo `a`, `(pair? x)` vale `#f`, y el `car` no se evalúa. El resultado es un
  booleano, porque la última subforma, `eq?`, lo es. Un predicado escrito así no necesita un `if`.

En lógica, «y» y «o» relacionan valores de verdad. En Scheme, `and` y `or` relacionan valores
cualesquiera, y lo único que miran es si cada uno es `#f` o no. Un predicado como `pair?` devuelve
`#t` o `#f`; un procedimiento como `memq`, más abajo, devuelve `#f` o un valor útil, que en una
condición cuenta como verdadero.

Para probar una variante: predecir `(and 'a 'b 'c)`, `(or #f #f 'c)` y `(and)`; escribir
`segundo-o-nada`, que devuelva el segundo elemento de una lista o `#f` si no tiene dos, con un `and`
como guarda.

## case

Cuando todas las condiciones de un `cond` preguntan si un mismo valor es igual a uno de varios
datos, `case` lo escribe más corto. Su primera parte, la **clave**, se evalúa una vez; cada cláusula
empieza con una lista de datos, y se elige la primera cuya lista contiene el valor de la clave.

```scheme sin-ejecutar
(case clave
  ((dato …) expresión)
  …
  (else expresión))
```

::: ejemplo 1-6-case case
<small>Fuentes: TYS-4.3-ej1, TSPL-3.5-ej7, CA-8.21.</small>
:::

- **Una cláusula por dato.** `numero-de-letra` compara el carácter con `#\a`, `#\b` y `#\c`, y da
  4 para cualquier otro, con `else`. `(numero-de-letra #\c) ⇒ 3`.
- **Varios datos en una cláusula.** En `clase-de-caracter`, la primera cláusula tiene las cinco
  vocales: si el carácter es cualquiera de ellas, el valor es `vocal`. `#\E` no está en la lista,
  porque las listas tienen minúsculas, y va al `else`: `case` compara cada dato tal cual.
- **La traducción a `cond`.** `clase-de-caracter-2` escribe lo mismo con `cond` y `memv`, que busca
  un valor en una lista (se ve enseguida). Cada cláusula de `case` pasa a ser una de `cond`, cuya
  condición pregunta si la clave está en la lista de datos. Así define *The Scheme Programming
  Language* a `case`: como una abreviatura de ese `cond`.
- **Los datos no se evalúan.** La clave `(* 2 3)` se evalúa, y vale 6. Las listas de datos, en
  cambio, van **sin comilla**: `case` ya las trata como datos citados. Una comilla agregaría la
  palabra `quote` a la lista.
- **Listas de símbolos.** `tecla` da la tecla del teléfono que lleva cada letra, con una cláusula
  por tecla: `(tecla 'q)` busca `q` en cada lista de datos, la encuentra en `(p q r s)`, y vale 7.
  La clave es un símbolo, y los datos también, sin comilla. Escrito con `cond`, cada cláusula sería
  `((memv letra '(p q r s)) 7)`: ocho veces la misma pregunta. `ch` no está en ninguna lista, y va
  al `else`.
- **`case` compara con `eqv?`.** La igualdad que usa `case` es `eqv?`, la de la sección 1.2: sirve
  para símbolos, números, caracteres y booleanos. R5RS no garantiza que dos cadenas con el mismo
  texto sean `eqv?`. En el sitio no lo son, y `(case "si" (("si") 'afirmativo) (else 'no-coincide))`
  vale `no-coincide`. DrRacket, con el lenguaje R5RS, también compara con `eqv?`, pero guarda una
  sola copia de dos literales iguales, y responde `afirmativo`; con una cadena armada en el momento,
  `(case (string #\s #\i) …)`, responde `no-coincide`, como el sitio. Con `#lang racket` la
  respuesta es siempre `afirmativo`, porque ese lenguaje compara con `equal?`. Para no depender del
  intérprete, `case` se usa solo con símbolos, números y caracteres.

Como en `cond`, sin `else` y sin cláusula elegida el valor no está especificado.

Para probar una variante: agregar a `clase-de-caracter` las vocales mayúsculas; escribir con `case`
un procedimiento que reciba el número de un mes y devuelva cuántos días tiene en un año no
bisiesto.

## Buscar en una lista: memq, memv y member

`memv` apareció en la traducción de `case`. Junto con `memq` y `member`, busca un elemento en una
lista, y su resultado sirve como condición.

::: ejemplo 1-6-pertenencia Buscar en una lista: memq, memv y member
<small>Ejemplo propio.</small>
:::

- **La cola o `#f`.** `(memq 'c '(a b c d))` no responde `#t`: responde la **cola** de la lista que
  empieza con el elemento buscado, `(c d)`. Si el elemento es el primero, la cola es la lista
  entera, y si no está, el resultado es `#f`. En la lista vacía no hay nada que encontrar.
- **La cola cuenta como verdadera.** Una lista no vacía no es `#f`, y en una condición cuenta como
  verdadera. `(if (memq 'c '(a b c d)) 'esta 'no-esta)` pregunta si `c` está, y vale `esta`. Así,
  un mismo resultado sirve de respuesta («¿está?») y de dato («¿qué viene después?»).
- **Solo la primera aparición.** En `(1 2 3 2 1)`, `memv` encuentra el primer 2, y devuelve la cola
  desde ahí, `(2 3 2 1)`.
- **Tres igualdades.** Los tres procedimientos hacen lo mismo y difieren en cómo comparan, con las
  tres igualdades de las secciones 1.2 y 1.4:

  | Busca con | Compara con | Sirve para |
  |---|---|---|
  | `memq` | `eq?` | símbolos, booleanos, `'()` |
  | `memv` | `eqv?` | además, números y caracteres |
  | `member` | `equal?` | además, cadenas, listas y pares |

  `(memv 2 '(1 2.0 3)) ⇒ #f`, porque 2 es exacto y 2.0 no, y `eqv?` los distingue. `memv` no
  encuentra una lista igual a la buscada, y `member` sí. Con las cadenas, R5RS no garantiza que dos
  cadenas con el mismo texto sean `eqv?`: en el sitio, `memv` no encuentra `"mate"`; en DrRacket,
  dos literales iguales son el mismo objeto, y la encuentra. Para cadenas, siempre `member`.
- **Un predicado que responde `#t` o `#f`.** `fin-de-semana?` convierte la respuesta de `memq` en
  un booleano con un `if`. Hace falta cuando el resultado se va a mostrar o comparar con `#t`.
- **La cola tal cual.** `vocal?` devuelve el resultado de `memv` sin convertirlo:
  `(vocal? #\i) ⇒ (#\i #\o #\u)`. Como condición funciona igual que `#t`. Un predicado así basta
  para usarlo en un `if` o en un `cond`, pero su nombre promete un booleano, y conviene saber que
  no lo devuelve.

R5RS deja sin especificar si `eq?` reconoce como iguales dos números, o dos caracteres. Por eso
`memq` se usa con símbolos, y `memv` con números. En el sitio, `(memq 3.5 '(1 3.5))` vale `#f`, y en
DrRacket vale `(3.5)`; `(memv 3.5 '(1 3.5))` vale `(3.5)` en los dos.

Para probar una variante: buscar con `member` la lista `(1 2)` en `'((0 1) (1 2) (2 3))`, y con
`memq`; escribir `color-primario?`, que pregunte si un símbolo es `rojo`, `azul` o `amarillo`.

## Predicados de caracteres

Para clasificar un carácter, R5RS trae cinco predicados, que responden `#t` o `#f`:

| Predicado | Responde `#t` si el carácter es… | Ejemplos con `#t` |
|---|---|---|
| `char-alphabetic?` | una letra | `#\a`, `#\Q`, `#\ñ` |
| `char-numeric?` | un dígito | `#\0`, `#\7` |
| `char-whitespace?` | un espacio en blanco | `#\space`, `#\newline` |
| `char-upper-case?` | una letra mayúscula | `#\A`, `#\Á` |
| `char-lower-case?` | una letra minúscula | `#\a`, `#\ñ` |

::: ejemplo 1-6-clasificar-caracteres Predicados de caracteres
<small>Ejemplo propio.</small>
:::

- **Uno por clase.** Un dígito no es una letra, `(char-alphabetic? #\7) ⇒ #f`, y no es mayúscula ni
  minúscula: `char-upper-case?` y `char-lower-case?` responden `#f` para lo que no es letra. El
  guion bajo no es un espacio en blanco.
- **Más allá del inglés.** El intérprete del sitio, como DrRacket, sigue Unicode: la `ñ` es una
  letra, y la `Á` es mayúscula. R5RS solo exige que funcionen con las letras sin tilde.
- **Clasificar con `cond`.** `tipo-de-caracter` hace una pregunta por cláusula. El orden decide los
  casos que se superponen: si `char-upper-case?` fuera primero, nada cambiaría, porque ningún
  carácter es a la vez dígito y mayúscula; pero si se agregara una cláusula con
  `char-alphabetic?` antes de las de mayúscula y minúscula, estas no se elegirían nunca.
- **El valor de un dígito.** Los códigos de `#\0` a `#\9` son consecutivos, así que la resta
  `(- (char->integer c) (char->integer #\0))` da el valor del dígito: 7 para `#\7`. Si el carácter
  no es un dígito, `valor-del-digito` devuelve `#f`, que señala «no corresponde».

Un argumento que no es un carácter da un error: `(char-upper-case? "A")` responde
`✗ char->integer: argumento de tipo incorrecto (se esperaba char): "A"`. El mensaje nombra
`char->integer`, el procedimiento interno que hizo la pregunta, y no `char-upper-case?`.

Para probar una variante: agregar a `tipo-de-caracter` una cláusula para la `ñ`; aplicar
`valor-del-digito` a `#\9` y a `#\space`.

## La nota y el cuadrante

`cond` y `and` juntos alcanzan para la mayoría de las clasificaciones: cada caso se describe con una
condición, y las condiciones compuestas se escriben con `and`.

::: ejemplo 1-6-nota-y-cuadrante La nota y el cuadrante
<small>Fuentes: UCO-T3-EJ, C211-24-Lec6.</small>
:::

- **La nota conceptual.** `concepto` resuelve la actividad del principio de la sección: cinco
  tramos, en orden de menor a mayor, y cada condición pregunta solo por el borde superior, porque
  el inferior ya lo descartaron las cláusulas anteriores. Un 7.5 llega a la tercera cláusula, y vale
  `bueno`. El orden importa: con `(< nota 10)` primero, un 2 sería `muy-bueno`. Con este `cond`, un
  sobresaliente pasa por las cuatro preguntas, pero cuatro no es el mínimo (ver abajo).
- **El cuadrante de un punto.** Un punto es un par `(x . y)`, como en la sección 1.3. Cada cuadrante
  se describe con dos condiciones sobre el signo de las coordenadas, unidas con `and`. Un punto
  sobre un eje no está en ningún cuadrante, y va al `else`: `(cuadrante '(0 . 4)) ⇒ 0`. Aquí el
  orden no importa, porque las cuatro primeras condiciones no se superponen.
- **Tres formas, una decisión.** `dia-habil-1?`, `dia-habil-2?` y `dia-habil-3?` deciden lo mismo:
  si el día n de la semana, del 1 (lunes) al 7 (domingo), es hábil. La primera usa `if` con `or`; la
  segunda, `cond` con una cláusula por día no hábil; la tercera, `case` con una lista de datos. Las
  tres devuelven `#f` para 6 y 7, y `#t` para los demás.

La actividad preguntaba cuántas preguntas hacen falta **como mínimo**. Con cinco conceptos y
preguntas de sí o no, dos preguntas no alcanzan: separan a lo sumo cuatro casos. Tres sí alcanzan,
si la primera parte las notas en dos grupos parecidos, `(< nota 6)`, en lugar de separar un solo
concepto:

```scheme
(define (concepto-2 nota)
  (if (< nota 6)
      (if (< nota 4) 'desaprobado 'aprobado)
      (if (< nota 8)
          'bueno
          (if (< nota 10) 'muy-bueno 'sobresaliente))))
(concepto-2 2)
(concepto-2 9.5)
```

Un 2 se decide con dos preguntas, `(< 2 6)` y `(< 2 4)`, y un 9.5 con tres: `(< 9.5 6)`,
`(< 9.5 8)` y `(< 9.5 10)`. Ninguna nota necesita más de tres. El orden sigue importando: cada `if`
da por descartado lo que respondieron los de afuera.

La tabla resume cuándo conviene cada forma:

| Forma | Conviene cuando… |
|---|---|
| `if` | hay dos casos |
| `cond` | hay más de dos casos, o las condiciones son distintas entre sí |
| `case` | todas las condiciones comparan un mismo valor con datos fijos |
| `and`, `or` | el resultado es una combinación de condiciones, o un valor por omisión |

Las tres versiones de `dia-habil` tienen además una cuarta, sin condicional: `(not (or (= n 6)
(= n 7)))`. Cuando las dos ramas de un `if` son `#t` y `#f`, y la condición ya es un booleano, el
`if` sobra: la condición misma es la respuesta. Si la condición puede valer otra cosa, como la cola
que devuelve `memq` en `fin-de-semana?`, el `if` la convierte en `#t` o `#f`, y ahí no sobra.

Para probar una variante: escribir `dia-habil-4?` con `not` y `memv`, y explicar por qué devuelve
`#t` o `#f` aunque `memv` no lo haga; agregar a `concepto` un caso para las notas fuera de 0 a 10.

## Rotar una dirección

`case` es la forma indicada para símbolos que forman un conjunto fijo de valores, como las cuatro
direcciones de una brújula.

::: ejemplo 1-6-rotar-direccion Rotar una dirección
<small>Fuente: CS2500-S23-Lab10-2.</small>
:::

- **Una cláusula por valor.** `girada-a-la-izquierda` tiene una cláusula para cada dirección: al
  girar 90° a la izquierda desde el norte se queda mirando al oeste, y así sigue la vuelta. Un
  símbolo que no es una dirección va al `else`, y el resultado lo avisa con `desconocida`.
- **Componer giros.** El resultado de un giro es otra dirección, y se le puede aplicar otro giro.
  Dos giros desde el norte dejan mirando al sur. La traza evalúa primero el giro de adentro, que es
  el argumento del de afuera:

  ```text
  (girada-a-la-izquierda (girada-a-la-izquierda 'norte))
  = (girada-a-la-izquierda 'oeste)
  = sur
  ```

- **Un procedimiento definido con otro.** Tres giros a la izquierda son uno a la derecha, y
  `girada-a-la-derecha` se define así, sin otro `case`. Un giro a la derecha seguido de uno a la
  izquierda vuelve a la dirección de partida.

Para probar una variante: escribir `opuesta`, la dirección contraria, con `case` y también con dos
giros; agregar las direcciones intermedias, como `noroeste`.

## Una puerta como autómata

Un sistema que pasa de un estado a otro según lo que ocurre se describe con una **función de
transición**: recibe el estado actual y el evento, y devuelve el estado siguiente. No cambia nada:
calcula un valor nuevo.

::: ejemplo 1-6-puerta-automatica Una puerta como autómata
<small>Fuente: HtDP2e-mp-4.7, sin la animación.</small>
:::

- **Estados y eventos como símbolos.** La puerta está `trabada`, `cerrada` o `abierta`, y los
  eventos son `destrabar`, `trabar`, `empujar` y `esperar`, que la cierra sola. Cada cláusula
  combina un estado y un evento con `and`, y da el estado siguiente.
- **Lo que no corresponde no cambia nada.** Empujar una puerta trabada no la abre. El `else`
  devuelve el mismo estado para toda combinación que no tiene cláusula: es lo que hace la puerta
  real.
- **Una secuencia de eventos.** Como cada transición devuelve un estado, una secuencia de eventos
  es una composición: la puerta trabada se destraba, se empuja y, después de esperar, queda
  cerrada. El estado no se guarda en ningún lado: pasa de una llamada a la siguiente como valor.
  El capítulo 2 vuelve sobre esta manera de representar lo que cambia sin modificar nada.

```mermaid
stateDiagram-v2
  trabada --> cerrada: destrabar
  cerrada --> trabada: trabar
  cerrada --> abierta: empujar
  abierta --> cerrada: esperar
```

Para probar una variante: agregar el evento `forzar`, que abre la puerta trabada; calcular el
estado después de `empujar`, `esperar` y `trabar`, a partir de `cerrada`.

## Listas de asociación y cond con =>

Una **lista de asociación** es una lista de pares, cada uno con una clave en el car y un valor en el
cdr: una tabla de dos columnas. `assq`, `assv` y `assoc` buscan en ella un par por su clave. Es un
anticipo: la sección 3.9 las estudia como representación de las funciones finitas.

::: ejemplo 1-6-listas-de-asociacion Listas de asociación y cond con =>
<small>Ejemplo propio.</small>
:::

- **El par, o `#f`.** `codigos` asocia ciudades con su código telefónico de área. `assq` devuelve
  el **par** cuya clave es `santa-fe`, `(santa-fe . 342)`, y su `cdr` es el código. Si la clave no
  está, devuelve `#f`. Como con `memq`, si la clave aparece dos veces, vale el primer par.
- **Tres igualdades otra vez.** `assq` compara las claves con `eq?`, `assv` con `eqv?` y `assoc` con
  `equal?`: la misma tabla que para `memq`, `memv` y `member`. `dias` tiene números como claves, y se
  busca con `assv`; `precios` tiene cadenas, y se busca con `assoc`. En el sitio, `assv` no
  encuentra `"cafe"`; en DrRacket la encuentra, porque los dos literales son el mismo objeto, como
  con `memv`. Para cadenas, siempre `assoc`.
- **Buscar y usar lo encontrado, con `=>`.** `codigo-de-area` tiene que preguntar si la ciudad está
  y, si está, tomar el `cdr` del par. La cláusula `((assq ciudad codigos) => cdr)` hace las dos
  cosas: si la condición es verdadera, su **valor**, el par, se pasa al procedimiento que sigue a la
  flecha, `cdr`, y el resultado es el valor del `cond`. Así se evalúa `(codigo-de-area 'parana)`:

  ```text
  (codigo-de-area 'parana)
  = (cond ((assq 'parana codigos) => cdr) (else 'desconocido))
  = (cdr '(parana . 343))     ; la condición vale el par, y se aplica cdr
  = 343
  ```

- **Sin la flecha.** `codigo-de-area-2` dice lo mismo con un `if`, pero escribe la búsqueda dos
  veces: una para preguntar y otra para tomar el valor. La flecha evita repetirla. La sección 1.7
  presenta otra manera, con un nombre local.
- **Cualquier procedimiento.** Después de la flecha puede ir un `lambda` de un parámetro, que recibe
  el par: `precio-con-descuento` le aplica un 10 % de descuento al precio encontrado, 9/10 de 2200.
- **El error que la búsqueda evita.** Sin la pregunta, `(cdr (assq 'mendoza codigos))` es el `cdr`
  de `#f`, y el intérprete responde
  `✗ cdr: argumento de tipo incorrecto (se esperaba pair): #f`.

Para probar una variante: agregar a `codigos` la ciudad de Mendoza, con el 261; escribir
`nombre-del-dia`, que reciba un número y devuelva el día o `no-es-un-dia`, con `=>`.

::: haskell
Haskell exige que todo `if` tenga su `else`, como la Parte I, y que la condición sea de tipo `Bool`:
no hay valores que «cuenten como verdaderos», y `and`, `or` y `not` se escriben `&&`, `||` y `not`,
y devuelven siempre un `Bool`. En lugar de `cond`, una función se define por **guardas**, una por
caso, y `otherwise` hace de `else`:

```haskell
concepto :: Double -> String
concepto nota
  | nota < 4   = "desaprobado"
  | nota < 6   = "aprobado"
  | nota < 8   = "bueno"
  | nota < 10  = "muy bueno"
  | otherwise  = "sobresaliente"
```

Las guardas se prueban en orden, como las cláusulas de `cond`. Una guarda que devuelve `True` o
`False` es un antipatrón, como el `if` que devuelve `#t` o `#f`: en lugar de dos guardas,
`esPar n = mod n 2 == 0` alcanza.

En lugar de `case`, se escriben **patrones**: una ecuación por valor literal, y `_`, la variable
anónima, para el caso por defecto. La ecuación que se elige es la primera cuyo patrón coincide. Las
dos funciones del bloque son las del ejercicio 1-6-23 de la práctica: las vocales cerradas, y los
puntos de cada carta en el juego del «setenta»:

```haskell
vocalCerrada :: Char -> Bool
vocalCerrada 'i' = True
vocalCerrada 'u' = True
vocalCerrada _   = False

puntosSetenta :: Int -> Int
puntosSetenta 7 = 21
puntosSetenta 6 = 18
puntosSetenta 1 = 16
puntosSetenta n = if n >= 10 then 10 else n + 10
```

Un patrón también **desarma** un dato: `distancia (x, y) = sqrt (x*x + y*y)` nombra las dos
componentes de un par, que en Scheme se toman con `car` y `cdr` (en Haskell, `fst` y `snd`). Haskell
tiene además una expresión `case … of`, que usa los mismos patrones.

`elem 'c' "abc"` responde `True` o `False`, no la cola de la lista. `lookup` busca en una lista de
pares, como `assoc`, pero devuelve `Just valor` o `Nothing`, un tipo que obliga a considerar el caso
en que la clave no está, en lugar del `#f` de Scheme:

```haskell
ghci> lookup "cafe" [("mate", 1500), ("cafe", 2200)]
Just 2200
ghci> lookup "yerba" [("mate", 1500), ("cafe", 2200)]
Nothing
```

En OCaml, un dialecto de ML, `match … with` escribe los patrones y `when` agrega una guarda:

```ocaml
let signo x = match x with
  | 0 -> 0
  | n when n < 0 -> -1
  | _ -> 1
```

:::

Ejercicios de esta sección: [Práctica 1.6](./practica-1-6.md) (primero los ★).
