---
prev:
  text: "2.4 Interfaces manifiestas"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-4
next:
  text: "2.6 El modelo de sustitución"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-6
---

# 2.5 Definir funciones

Una función le hace corresponder a cada elemento de un conjunto, su dominio, un elemento de otro, su
codominio. La sección 2.4 escribió esos dos conjuntos en la firma. Falta decir **cuál** elemento le
corresponde a cada uno, y para eso la matemática tiene cuatro maneras, que esta sección pasa a
Scheme, siguiendo a MacLennan:

- **por enumeración**, con una tabla que da el valor para cada entrada;
- **por composición**, armando la función con otras que ya existen;
- **por casos**, con una fórmula distinta para cada parte del dominio;
- **recursivamente**, con el valor para una entrada expresado por medio del valor para otra más
  chica.

Las cuatro ya aparecieron en el capítulo 1 sin nombre: `case` es una enumeración, cada auxiliar de
la raíz de Newton es una composición, `signo` (sección 1.6) es una definición por casos, y el
factorial es recursivo. Aquí se las mira de a una, para elegir la que conviene en cada problema. La
última trae algo nuevo: el número natural como un **dato** que se construye, igual que una lista, y
una **plantilla** que sale de esa construcción.

::: actividad
¿Cuántos días tiene un mes? Escribir la respuesta de dos maneras: como una tabla de doce filas, y
como una regla con casos, la del refrán «treinta días trae noviembre, con abril, junio y
septiembre…». ¿Cuál se escribe más rápido? ¿En cuál es más fácil equivocarse? ¿Qué le falta a cada
una para febrero? ¿Hace falta otra función, que responda si un año es bisiesto, para completarlas?
:::

## Por enumeración

Cuando el dominio es chico, la función se puede definir dando su valor para **cada** elemento: una
tabla. La negación tiene dos filas, y la disyunción, cuatro:

| `p` | `(no p)` |
|---|---|
| `#t` | `#f` |
| `#f` | `#t` |

| `p` | `q` | `(o p q)` |
|---|---|---|
| `#t` | `#t` | `#t` |
| `#t` | `#f` | `#t` |
| `#f` | `#t` | `#t` |
| `#f` | `#f` | `#f` |

En Scheme, cada fila de la tabla es una cláusula de un `cond`: la condición pregunta si la entrada
es la de la fila, y el resultado es el valor de la fila. Así se define la lógica entera sin usar
`not`, `and` ni `or`, que son justamente lo que se está definiendo.

::: ejemplo 2-5-por-enumeracion los conectivos lógicos
<small>Fuentes: L99-P46, ML-1-ej4, L3-ej6, RFSE-ej-conectivos, DP-ej-suma-por-componentes,
DP-5.2-1, MIC-ej-definiciones-por-casos.</small>
:::

- **Una fila, una cláusula.** `no` tiene dos cláusulas, una por fila. `eq?` (sección 1.2) compara
  el argumento con `#t` y con `#f`: con un booleano, una de las dos se cumple.
- **Dos argumentos, una lista.** En `o`, cada fila de la tabla tiene dos entradas. El `let` las junta
  en una lista, `fila`, y cada cláusula la compara con `equal?` contra la fila de la tabla:
  `(o #f #t)` encuentra `(#f #t)` en la tercera cláusula y vale `#t`. Las cuatro cláusulas son las
  cuatro filas, en el mismo orden.
- **Fuera de la tabla.** `(no 7)` no encuentra ninguna fila: ninguna cláusula se cumple, el `cond`
  no tiene `else`, y la llamada no devuelve ningún valor útil: el informe R5RS deja ese valor sin
  especificar, y cada intérprete devuelve otro. El REPL no muestra nada, pero dentro de una lista
  se ve: `(list (no 7))` vale `(#<unspecified>)` en Hoot y `(#<void>)` en Racket con R5RS. La
  función está definida solo para lo que
  la tabla nombra; para el resto, no está definida. Una función así se llama **parcial**. Lo que
  pasa fuera del dominio no es un error del intérprete, sino una llamada que no respeta la firma,
  `booleano -> booleano`: la sección 2.8 escribe esas condiciones en el contrato.
- **Las demás, por composición.** Con `no` y `o` alcanza para todas las otras. `implica` es «no `p`,
  o `q`»: la implicación es falsa solo cuando `p` es verdadera y `q` falsa. `y` sale de la ley de De
  Morgan: `p` y `q` son verdaderas cuando no es cierto que alguna sea falsa. `no-y` y `no-o` niegan
  la `y` y la `o`; `o-exclusivo` es «una o la otra, pero no las dos»; y `equivale` es la implicación
  en los dos sentidos.
- **Aplicar es sustituir.** El valor de `(implica #f #t)` se calcula reemplazando la llamada por el
  cuerpo de `implica`, con `#f` en lugar de `p` y `#t` en lugar de `q`, como en álgebra:

  ```text
  (implica #f #t)
  = (o (no #f) #t)      ; el cuerpo de implica
  = (o #t #t)           ; la fila #f de no
  = #t                  ; la fila (#t #t) de o
  ```

  Es la regla de la sección 2.3, iguales por iguales, aplicada a una definición. La sección 2.6 la
  convierte en el modelo de sustitución.
- **La tabla de verdad, como lista.** `tabla-de-verdad` recibe una función de dos booleanos y
  devuelve su tabla: una lista con una fila por combinación de entradas, y el valor de la función al
  final de cada fila. Usa `map` (sección 1.8) sobre las cuatro `combinaciones`. `(tabla-de-verdad
  o-exclusivo)` vale `((#t #t #f) (#t #f #t) (#f #t #t) (#f #f #f))`: la función es verdadera
  cuando las entradas difieren. Es el problema P46 de la lista L-99, que en su versión original
  imprime la tabla; aquí la tabla es un valor, que se puede comparar y pasar a otra función.
- **Dos definiciones, la misma función.** La sección 1.6 escribió `o-exclusivo` por casos, con
  `(if a (not b) b)`. Las dos definiciones son distintas, pero dan la misma tabla: son la **misma
  función**, porque una función es su tabla, no la manera de calcularla.
- **La implicación con números.** `(implica (> x 5) (> x 3))` vale `#t` para cualquier `x`: si `x`
  es mayor que 5, también es mayor que 3, y si no lo es, la implicación es verdadera sin mirar `q`.
  La última forma del archivo lo comprueba con cuatro números. La tabla también muestra el *modus
  ponens*, la regla de la lógica que dice que de «`p` implica `q`» y de `p` se deduce `q`: la única
  fila en la que `p` y `(implica p q)` son verdaderas es la primera, y en ella `q` es verdadera.

Para probar una variante: definir `equivale` por enumeración, con su tabla, y comprobar que
`(tabla-de-verdad equivale)` da lo mismo con las dos definiciones; agregar a `combinaciones` una
fila con `7` y ver qué devuelve `tabla-de-verdad` para `o`.

La enumeración sirve también fuera de la lógica. Una cifra se convierte en su carácter con una tabla
de diez filas, `0` en `#\0`, `1` en `#\1`, y así; también hay una fórmula, `(integer->char (+ 48
d))`, que usa el código del carácter `#\0`, que es 48. La tabla es más larga, pero se lee de un
vistazo y no depende de cómo están ordenados los códigos. Con un dominio grande, como los números,
la tabla no se puede escribir, y hacen falta las otras tres maneras.

**Los conectivos de Scheme no son funciones.** `and` y `or` son formas especiales (sección 1.4):
evalúan sus partes de izquierda a derecha, y se detienen apenas conocen el resultado. Los de esta
sección son procedimientos, y un procedimiento evalúa todos sus argumentos antes de empezar
(sección 2.2). Con argumentos que tienen valor, da lo mismo; con uno que no lo tiene, no:

```scheme
(define (y p q)
  (if p q #f))

(list (and #f (/ 1 0))
      (y #f #t))
```

La lista vale `(#f #f)`: el `and` no llega a dividir por cero. Si se cambia `#t` por `(/ 1 0)` en
la llamada a `y`, el intérprete responde con el error de la división antes de entrar en `y`, aunque
con `#f` como primer argumento las dos filas de su tabla dicen `#f`. Y `(and (/ 1 0) #f)` también da error: con un argumento
que no tiene valor, la conjunción de Scheme deja de ser conmutativa.

::: ejercicio 2-5-01 Conjunción e implicación por enumeración
★ **(1)** Escribir `y` e `implica` por enumeración: cada una con un `cond` de cuatro cláusulas, una
por fila de su tabla de verdad, sin usar `and`, `or`, `not` ni otra función de esta sección. Las
pruebas recorren la tabla entera de las dos.

<small>Fuentes: ML-1.4, HtDP2e-ej-15, CS2500-S23-HW2-4, DP-ej-cifra-a-caracter, DP-Q5.2-1.</small>
:::

[Solución del ejercicio 2-5-01](./soluciones-2-5.md#ejercicio-2-5-01)

## Por composición

La segunda manera arma una función con otras: el valor se calcula pasando el resultado de una
función a otra. `implica` y `o-exclusivo` ya se definieron así. La ventaja es que cada pieza es
chica, se escribe pensando en una sola cosa y se prueba sola, como las cajas de la sección 2.4.

::: ejemplo 2-5-cine la caída de un objeto y el cine
<small>Fuentes: HtDP2e-mp-2.3, UA-T2-1.2.</small>
:::

- **La caída.** Un objeto se suelta, o se tira hacia abajo con una velocidad `v0`, desde una
  `altura`. La física da dos fórmulas: la velocidad con que llega al suelo cumple $v^2 = v_0^2 + 2gh$,
  y la velocidad crece $g$ metros por segundo en cada segundo, así que el tiempo de la caída es lo
  que tiene que crecer, $v - v_0$, dividido por $g$. Cada fórmula es una función:
  `velocidad-final` usa `cuadrado`, y `tiempo-de-caida` usa `velocidad-final`. Desde 19,6 metros,
  sin velocidad inicial, el objeto llega a 19,6 m/s y tarda 2 segundos; desde 44,1 metros tarda 3. Si
  se lo tira a 4,9 m/s desde 29,4 metros, también tarda 2 segundos.
- **Una constante con nombre.** `gravedad` vale 9,8 en todo el programa. Las funciones la leen sin
  recibirla como argumento, y la interfaz sigue siendo manifiesta, porque el nombre no cambia
  (sección 2.4). Para calcular la caída en la Luna, donde la gravedad es 1,62, se cambia una sola
  línea.
- **El cine, otra vez.** El programa del ejercicio 1-5-18, con sus constantes: con la entrada a 5000
  pesos van 120 personas, y cada 100 pesos menos en el precio suman 15 personas. Ahora se lo lee como un diseño.
  El problema pide la ganancia, que es lo que entra menos lo que se gasta; lo que entra depende de
  cuántas personas van, y lo que se gasta, también. Cada «depende de» es una función:

  ```dot
  digraph {
    rankdir=LR
    node [shape=plaintext]
    precio [label="precio"]
    salida [label="ganancia en pesos"]
    node [shape=box]
    asistentes; ingresos; costo; ganancia
    precio -> asistentes
    precio -> ingresos
    asistentes -> ingresos [label=" personas"]
    asistentes -> costo [label=" personas"]
    ingresos -> ganancia [label=" pesos"]
    costo -> ganancia [label=" pesos"]
    ganancia -> salida
  }
  ```

  Cada caja es una función del archivo, y cada flecha, un valor que una le pasa a otra. `ganancia`
  no sabe cómo se calculan los asistentes: le pide los ingresos y el costo, y resta.
- **Tres precios.** `(map ganancia '(5000 4000 3000))` vale `(415200 889200 1063200)`: bajar el
  precio aumenta la ganancia, porque van más personas. El ejercicio 2-5-16 busca el mejor precio.
- **Todo en una fórmula.** `ganancia-en-una-formula` calcula lo mismo en una sola expresión, con
  los números escritos adentro. Da los mismos valores, pero la cuenta de los asistentes,
  `(+ 120 (* (- 5000 precio) 15/100))`, está escrita dos veces: si cambia la manera de contar a las
  personas, hay que cambiarla en los dos lugares y no olvidar ninguno. **Una cuenta que se repite
  pide una función**: darle un nombre a `asistentes` la escribe una sola vez, y además dice qué es.
  La última forma del archivo compara las dos versiones con un precio cualquiera, 4321.

Para probar una variante: calcular el tiempo de caída en la Luna desde 19,6 metros, cambiando solo
la constante; agregar al cine una función `ganancia-por-persona`, que divide la ganancia por los
asistentes, sin repetir ninguna cuenta.

La composición permite también separar **qué** se pregunta de **cómo** se averigua. Un número `n`
mayor que 1 es **primo** si su único divisor mayor que 1 es él mismo, es decir, si su menor divisor
mayor que 1 es `n`. Esa frase es una composición: si existe una función que da el menor divisor,
`primo?` la compara con `n`. La búsqueda del divisor es otro problema, que se resuelve aparte.

::: ejercicio 2-5-02 ¿Es primo?
★ **(2)** Escribir `menor-divisor`, que recibe un natural `n` mayor o igual que 2 y devuelve su
menor divisor mayor que 1, probando 2, 3, 4… con un `let` con nombre (sección 1.8). Alcanza con
probar los candidatos `d` mientras `d · d` no pase de `n`: si `n` fuera `a · b` con `a` mayor que su
raíz y menor que `n`, `b` sería un divisor mayor que 1 y menor que la raíz, y la búsqueda lo habría
encontrado antes. Después, `primo?` por composición, con `menor-divisor`. Las pruebas usan
primos grandes, como 999983, y cuadrados de primos, como 10201, que es 101 · 101.

<small>Fuentes: L99-P31, UCO-P3-E4, CHI-EJ-1.4..1.10, 6090-HW3.</small>
:::

[Solución del ejercicio 2-5-02](./soluciones-2-5.md#ejercicio-2-5-02)

## Por casos

Muchas funciones de la matemática se definen con una fórmula para cada parte del dominio. La
diferencia absoluta entre dos números se escribe así:

$$
|x - y| = \begin{cases} x - y & \text{si } x \ge y \\ y - x & \text{si } x < y \end{cases}
$$

Cada renglón es una **ecuación con una condición**. En Scheme, cada renglón es una cláusula de un
`cond`: la condición va primero, y la fórmula, después. `signo`, de la sección 1.6, ya era una
definición por casos, con tres.

::: ejemplo 2-5-por-casos la diferencia absoluta
<small>Fuentes: ML-1-ej5, TFP-ej-fib-ecuaciones.</small>
:::

- **Las ecuaciones, una por cláusula.** `diferencia-absoluta` copia la definición: la primera
  cláusula es el primer renglón, y la segunda, con `else`, el segundo. El `else` puede reemplazar a
  la última condición porque `x < y` es justamente lo que queda cuando `x >= y` no se cumple.
  `(diferencia-absoluta 3 8)` y `(diferencia-absoluta 8 3)` valen 5, y con racionales,
  `(diferencia-absoluta -2 3/2)` vale 7/2.
- **Casos que se tocan.** En `diferencia-absoluta-con-dos-condiciones`, los dos casos son `x >= y`
  y `x <= y`, y los dos incluyen `x = y`. Una definición matemática así es válida solo si, donde
  dos casos se tocan, las dos fórmulas dan lo mismo: aquí dan 0 las dos, `x - y` y `y - x`. El
  `cond` no lo comprueba: toma la primera cláusula que se cumple. Si las dos fórmulas no
  coincidieran, el orden de las cláusulas decidiría el valor, y la función del programa ya no
  sería la de la definición. El ejercicio 2-5-15 muestra un error de ese tipo.
- **Con dos casos, `if`.** `diferencia-absoluta-con-if` es la misma función con un `if`, que tiene
  exactamente dos ramas. Con tres casos o más, como en `signo`, el `cond` se lee mejor que varios
  `if` anidados.
- **Los casos, escondidos en otra función.** `abs` de R5RS ya es una definición por casos, y
  `diferencia-absoluta-con-abs` la compone con la resta. La última forma del archivo comprueba que
  las dos versiones coinciden en cuatro pares. Por casos o por composición: la función es la misma,
  y la segunda se escribe en una línea porque alguien ya escribió los casos.

Para probar una variante: definir `distancia-a-cero`, que da la distancia de un número a 0, por
casos y por composición con `diferencia-absoluta`; escribir `diferencia-absoluta` con las cláusulas
en el otro orden, `(< x y)` primero, y comprobar que da los mismos valores.

::: haskell
En Haskell y en ML, una definición se escribe como en la matemática: con **ecuaciones**. Una
definición por enumeración es una ecuación por fila, y el valor de cada argumento se escribe en el
lugar del argumento. Es la **coincidencia de patrones**: al aplicar la función, se usa la primera
ecuación cuyos patrones coinciden con los argumentos.

```haskell
o :: Bool -> Bool -> Bool
o True  True  = True
o True  False = True
o False True  = True
o False False = False
```

Las condiciones de una definición por casos se llaman **guardas**, y se escriben después de una
barra vertical; `otherwise` hace de `else`:

```haskell
diferenciaAbsoluta :: Integer -> Integer -> Integer
diferenciaAbsoluta x y
  | x >= y    = x - y
  | otherwise = y - x
```

En ML, aquí en OCaml como en el capítulo 1, las ecuaciones van después de `function`, separadas
con una barra, y las condiciones se escriben con `if`:

```ocaml
let no = function
  | true -> false
  | false -> true

let diferencia_absoluta (x, y) = if x >= y then x - y else y - x
```

Las ecuaciones son, a la vez, la definición y el programa. Fibonacci se escribe en Haskell con tres:

```haskell
fib :: Integer -> Integer
fib 0 = 0
fib 1 = 1
fib n = fib (n - 1) + fib (n - 2)
```

Para calcular `fib 3`, se busca la ecuación que coincide y se reemplaza el lado izquierdo por el
derecho, `fib 2 + fib 1`, y así hasta que no queda ninguna llamada. Es la sustitución de la sección
2.6. La tercera ecuación sirve para cualquier `n`, también para 0 y 1: va última porque se usa la
primera que coincide.
:::

## Recursivamente: cero o un sucesor

La sección 1.8 definió funciones recursivas sobre los números, como el factorial y `suma-hasta`, y
sobre las listas, como `lista-de-atomos?`. Para las listas había una razón para la forma del
procedimiento: una lista es `'()` o un par cuyo `cdr` es otra lista, y por eso el procedimiento
pregunta primero `(null? l)` y después se llama con el `cdr`. Los números naturales tienen una
definición del mismo tipo, y de ella sale la forma de toda recursión sobre un natural.

::: actividad
Predecir el valor de cada expresión antes de ejecutarla: `(+ 67 1)`, `(- 5 1)`, `(zero? 0)`,
`(zero? 1492)`, `(- 1 1)` y `(- 0 1)`. Los naturales son 0, 1, 2, 3… ¿Cuáles de los resultados son
naturales? ¿Hay algún natural `n` para el que `(+ n 1)` no sea natural? ¿Y para `(- n 1)`?

```scheme
(list (+ 67 1) (- 5 1) (zero? 0) (zero? 1492) (- 1 1) (- 0 1))
```
:::

El **sucesor** de un natural es el que sigue, `(+ n 1)`, y el **predecesor**, el anterior,
`(- n 1)`. Todo natural tiene sucesor, pero 0 no tiene predecesor natural: `(- 0 1)` vale -1, que
es un número, pero no un natural. Con eso, los naturales se definen así:

> Un **natural** es `0`, o el sucesor `(+ n 1)` de un natural `n`.

La definición usa la palabra que define, como la de lista, y no es circular, porque construye cada
natural a partir de uno anterior. 0 es natural por la primera parte. 1 es natural porque es el
sucesor de 0, que es natural, y 3 porque es el sucesor del sucesor del sucesor de 0. Cada natural se
alcanza desde 0 en una cantidad finita de pasos. Un dato definido así, con una forma básica y una
manera de construir uno nuevo a partir de otro, se llama **inductivo**.

### La plantilla

Un natural tiene dos formas, así que una función sobre los naturales hace **dos preguntas**: si es
0, y si no. Si no es 0, es el sucesor de otro natural, `(- n 1)`, y la función puede usar su propio
valor para ese natural más chico. La forma no depende de qué calcula la función:

::: plantilla La plantilla de un natural
```scheme sin-ejecutar
(define (f n)
  (cond ((zero? n) ...)
        (else (... n ... (f (- n 1)) ...))))
```

- La primera cláusula es el **caso base**: el valor de `f` en 0, que no llama a nadie.
- La segunda es el **caso recursivo**: el valor de `f` en `n`, armado con `n` y con
  `(f (- n 1))`, el valor de `f` en el predecesor.
- Lo único que cambia de una función a otra son los `...`: qué vale en 0, y cómo se combina `n` con
  el valor del predecesor.
:::

Para llenarla se usan los cuatro pasos de la sección 1.8: un ejemplo, su estructura, el resultado
de la llamada sobre el natural anterior, que se acepta como dado, y cómo combinar. La plantilla
garantiza el segundo y el tercero: la llamada sobre el anterior ya está escrita, y la confianza en
ella es la de pensar **una sola capa**, la cadena de papel de la sección 1.8 en la que cada persona
le pide a la siguiente una cadena de un eslabón menos.

::: ejemplo 2-5-plantilla-de-naturales la plantilla, llenada dos veces
<small>Fuentes: COMP210-S03-Lab04, CS2500-S23-Lab6-1, TLS-mandamiento-1b, TLS-mandamiento-4b,
TLS-4.1-4.11, CS2500-S23-Lab10-mp1.</small>
:::

- **Las preguntas de la actividad.** Las primeras formas del archivo responden la actividad. El
  sucesor y el predecesor de un natural positivo son naturales, `zero?` reconoce el caso base, y el
  predecesor de 0 sale de los naturales: -1.
- **La potencia.** El ejemplo es `(potencia 2 10)`, que vale 1024. La estructura: 2 elevado a 10 es
  2 por 2 elevado a 9, que es la potencia del predecesor. El resultado sobre el predecesor, 512, se
  acepta como dado. La combinación: `(* base 512)`. El caso base: cualquier número elevado a 0 vale
  1, el neutro de `*`. Con eso se llenan los huecos de la plantilla, y sale `potencia`.
- **El mismo código que en 1.8.** El ejercicio 1-8-09 ya pedía la potencia, y la solución de
  entonces es esta misma, escrita con `if`. Allí salía de la propiedad $b^n = b \cdot b^{n-1}$;
  aquí sale de la forma del dato: el exponente es 0 o el sucesor de otro natural, y la función
  responde para cada forma. Por eso el exponente es el argumento que se recorre, y la base pasa sin
  cambiar a la llamada recursiva.
- **Otros números como base.** La plantilla mira solo el exponente. La base puede ser cualquier
  número: `(potencia 1/2 3)` vale 1/8, exacto, y `(potencia -3 3)` vale -27.
- **La misma plantilla, otra función.** `repetida` devuelve una cadena repetida `n` veces:
  `(repetida "ja" 3)` vale `"jajaja"`. Con 0 repeticiones, la cadena vacía, `""`, el neutro de
  `string-append`. En el caso recursivo, la cadena repetida `n` veces es la cadena seguida de la
  cadena repetida `n - 1` veces. Las preguntas y la llamada son las de la potencia: cambian solo los
  huecos.

**El predecesor de 0.** La plantilla pregunta por 0 **antes** de calcular el predecesor, así que
nunca calcula `(- 0 1)`. Pero si se la llama con un número que no es natural, la pregunta no la
protege:

```scheme
(define (potencia base n)
  (cond ((zero? n) 1)
        (else (* base (potencia base (- n 1))))))

(potencia 2 -1)
```

Con -1, la primera pregunta responde `#f`, y la llamada sigue con -2, -3, -4…, cada vez **más lejos**
de 0, como `cuenta-hacia-arriba` en la sección 1.8. La recursión no termina: cada llamada deja
pendiente una multiplicación, y a los pocos segundos el intérprete se queda sin memoria para
guardarlas. Hoot responde entonces con un error interno sobre su pila,
`SchemeTrap($grow-scm-stack, …)`; DrRacket sigue hasta que se agota la memoria que tiene asignada.
Si la espera se hace larga, el botón **Detener** la corta. Con 2.5 como exponente pasa lo mismo,
porque restando 1 no se llega nunca a 0. El
código no tiene ningún error: la llamada no respeta lo que la función supone, que el exponente es un
natural. Esa suposición es parte del **contrato** de la función, que la sección 2.8 escribe junto a
la firma.

::: tip Reglas de la recursión
La sección 1.8 dio dos reglas para recorrer una lista. Las mismas valen para un natural, con otras
preguntas:

1. **Una pregunta por cada forma del dato.** Una lista es `'()` o un par: se pregunta primero
   `(null? l)`. Un natural es 0 o un sucesor: se pregunta primero `(zero? n)`, y el resto va en el
   `else`.
2. **La llamada recursiva cambia el argumento hacia el caso base.** Con una lista, se recurre sobre
   el `cdr`; con un natural, sobre el predecesor, `(- n 1)`, y solo en la cláusula en la que `n` no
   es 0.
3. **El caso base devuelve el neutro de la combinación**, cuando hay una: 0 para `+`, 1 para `*`,
   `""` para `string-append`.

Las tres siguen a *The Little Schemer*, que las llama «mandamientos»: son el primero, el cuarto y
el quinto.
:::

Para probar una variante: llenar la plantilla para `suma-de-cuadrados`, que da
$0^2 + 1^2 + \dots + n^2$, y comprobar que `(suma-de-cuadrados 3)` vale 14; escribir `repetida` con
`if` en lugar de `cond`, y ver qué cambia.

::: haskell
En Haskell, la plantilla de un natural se escribe con dos ecuaciones: una para el patrón `0`, y otra
para cualquier otro número, con un nombre como patrón. La primera que coincide es la que se usa, así
que la segunda vale solo para los que no son 0:

```haskell
potencia :: Integer -> Integer -> Integer
potencia b 0 = 1
potencia b n = b * potencia b (n - 1)
```

En OCaml, las dos ecuaciones son los dos casos de `function`, y `let rec` avisa que la función se
llama a sí misma:

```ocaml
let rec potencia b = function
  | 0 -> 1
  | n -> b * potencia b (n - 1)
```

Haskell y ML permiten también definir el natural como un tipo nuevo, con sus dos formas escritas
como en la definición: `data Natural = Cero | Sucesor Natural`. Con ese tipo, los patrones de las
dos ecuaciones son `Cero` y `(Sucesor n)`, y `n` es directamente el predecesor.
:::

## Cuatro maneras, una función

| Manera | Cuándo conviene | Forma en Scheme | Ejemplo |
|---|---|---|---|
| Por enumeración | El dominio es chico y se puede listar | Un `cond` o un `case` con una cláusula por fila | `no`, `o` |
| Por composición | La función se describe con otras que ya existen | Una llamada que recibe el resultado de otra | `ganancia`, `primo?` |
| Por casos | Cada parte del dominio tiene su fórmula | Un `cond`, con una cláusula por caso | `diferencia-absoluta` |
| Recursivamente | El dato se construye a partir de otro más chico | La plantilla: el caso base y la llamada con lo más chico | `potencia`, `repetida` |

Las cuatro maneras se combinan: `o-exclusivo` compone funciones definidas por enumeración, y
`primo?` compone con una búsqueda recursiva. Y una misma función se puede definir de varias
maneras, como `o-exclusivo` por casos y por composición, o `diferencia-absoluta` por casos y con
`abs`: lo que define a la función es su tabla, el valor que le corresponde a cada entrada, y no la
manera de calcularlo. Elegir una manera es elegir cuál se lee mejor y cuál es más difícil escribir
mal.

Ejercicios de esta sección: [Práctica 2.5](./practica-2-5.md).
