---
prev:
  text: "2.3 Transparencia referencial"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-3
next:
  text: "2.5 Definir funciones"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-5
---

# 2.4 Interfaces manifiestas

En la expresión $3 + 8$ se ve, sin buscar, todo lo que entra en la suma: los dos números que están
a sus lados. Y se ve adónde va el resultado: a la expresión que la contiene, si la hay. La
**interfaz** de una operación es eso, lo que entra y lo que sale, y en una expresión de la
matemática es **manifiesta**: está a la vista en lo que se escribe. Las funciones con asignaciones
de las secciones anteriores no cumplían esto. El `cuadrado` de Pascal que contaba sus llamadas (2.2)
y el `contador` (2.3) leían una variable que no aparecía entre sus argumentos, una entrada
escondida, y la cambiaban, una salida escondida. Para saber qué devolvían había que conocer la
historia del programa.

En una función pura, todo lo que la función usa entra por sus argumentos, y todo lo que produce
sale como su resultado. La sección lo muestra en tres escalas. Primero, la raíz cuadrada de la
sección 1.8, vista desde afuera como una caja negra. Después, un programa entero, que actualiza un
archivo, escrito como una función sin estado. Por último, un cálculo que sí necesita estado, una
secuencia de números al azar, con el estado entrando y saliendo a la vista. La sección termina con
**la firma**, la manera de escribir la interfaz de una función.

::: actividad
Una calculadora tiene memoria: la tecla **M+** suma el número de la pantalla a la memoria, y **MR**
muestra lo que hay en ella. Se aprieta 5, M+, 3, M+, MR. ¿Qué número aparece? ¿Es seguro? ¿Qué
habría que saber de la calculadora, antes de empezar, para predecirlo? Ahora, una calculadora sin
memoria, en la que se escribe la cuenta entera, $m + 5 + 3$, con $m$ el número que se quiera
acumular: ¿qué hay que saber para predecir el resultado?
:::

## Todo a la vista

La sección 2.2 dibujó una expresión como una red de caños: los valores entran por las hojas, y
cada nodo recibe por sus caños todo lo que usa y entrega su resultado por un solo caño. En una
expresión pura, ese dibujo del **flujo de los datos** es el mismo árbol que la sintaxis: cada
subexpresión le entrega su valor a la que la contiene, y a nadie más. Para saber de dónde le llega
algo a una parte del programa, alcanza con mirar dónde está escrita.

Con asignaciones, el flujo de los datos se separa de la sintaxis. El `cuadrado` que contaba sus
llamadas recibía su argumento por un caño, pero también leía y cambiaba `llamadas`, una variable
que podía estar escrita en cualquier otro lugar del programa. Esos caños no se ven en la llamada
`(cuadrado 3)`, y por eso la llamada no alcanzaba para saber qué pasaba.

Que la interfaz sea manifiesta no quiere decir que una función no pueda usar nombres de afuera.
En el ejemplo siguiente, `raiz-desde` usa `suficiente?` y `mejorada`, que no recibe como
argumentos. Lo que importa es que esos nombres no cambian: en la Parte I, un nombre definido con
`define` vale siempre lo mismo, así que funciona como una constante, no como una entrada escondida.
Es la diferencia entre `con_iva`, que leía una `tasa` que se podía asignar, y una función que lee
una tasa que nadie puede cambiar, como `(tasa)` en la sección 2.3.

## La raíz como caja negra

La raíz cuadrada de Newton de la sección 1.8 tiene seis procedimientos. Quien la usa no necesita
saber cómo se reparten el trabajo: le alcanza con saber que **entra un número y sale un número**,
su raíz aproximada. Un procedimiento visto así, solo por lo que entra y lo que sale, es una **caja
negra**. El ejemplo repite el código de la sección 1.8, con los mismos nombres, y agrega encima de
cada definición un comentario que dice qué entra y qué sale: su **firma**.

::: ejemplo 2-4-caja-negra la raíz, desde afuera
<small>Fuentes: L5-ej1, L5-ej2, L7-ej1.</small>
:::

Desde afuera, la raíz es una caja con un caño de entrada y uno de salida:

```dot
digraph {
  rankdir=LR
  node [shape=plaintext]
  entrada [label="9"]
  raiz [shape=box, label="raiz"]
  salida [label="3.00009155413138"]
  entrada -> raiz [label=" numero"]
  raiz -> salida [label=" numero"]
}
```

Por dentro, cada auxiliar es otra caja, con su propia interfaz. El dibujo siguiente muestra una vuelta
de `raiz-desde`: la estimación y `x` entran en `suficiente?`, que responde con un booleano, y en
`mejorada`, que entrega la estimación siguiente. Cada caño lleva el tipo de dato que pasa por él.

```dot
digraph {
  rankdir=LR
  node [shape=plaintext]
  estimacion [label="estimacion"]
  x [label="x"]
  subgraph cluster_suficiente {
    label="suficiente?"
    cuadrado [shape=box, label="cuadrado"]
    cerca [shape=box, label="¿a menos de 0.001?"]
  }
  subgraph cluster_mejorada {
    label="mejorada"
    cociente [shape=box, label="/"]
    promedio [shape=box, label="promedio"]
  }
  respuesta [label="#t o #f"]
  nueva [label="estimacion nueva"]
  estimacion -> cuadrado [label=" numero"]
  cuadrado -> cerca [label=" numero"]
  x -> cerca [label=" numero"]
  cerca -> respuesta [label=" booleano"]
  x -> cociente [label=" numero"]
  estimacion -> cociente [label=" numero"]
  cociente -> promedio [label=" numero"]
  estimacion -> promedio [label=" numero"]
  promedio -> nueva [label=" numero"]
}
```

Con la respuesta de `suficiente?`, `raiz-desde` elige: si es `#t`, la estimación es el resultado; si
es `#f`, vuelve a empezar con la estimación nueva y el mismo `x`.

- **La firma, como comentario.** `; firma: numero numero -> booleano`, encima de `suficiente?`, se
  lee «recibe dos números y devuelve un booleano». A la izquierda de la flecha van los tipos de los
  argumentos, en el orden en que la función los recibe; a la derecha, el tipo del resultado. Es un
  comentario: el intérprete no lo lee, y nada impide escribir uno equivocado. Lo lee quien usa la
  función.
- **Cada pieza se prueba sola.** Como todo lo que usa entra por sus argumentos, cada auxiliar se
  puede evaluar aparte, con los valores que se quiera. `(suficiente? 3.4 9)` vale `#f`, porque 3,4²
  = 11,56 está lejos de 9, y `(mejorada 3.4 9)` vale 3.023529411764706, la estimación siguiente de
  la traza de la sección 1.8. `(raiz-desde 3.4 9)` retoma esa traza a mitad de camino y llega al
  mismo resultado que `(raiz 9)`: no le hace falta saber que antes hubo otras estimaciones.
- **Quien la usa no mira adentro.** `hipotenusa` calcula el lado mayor de un triángulo rectángulo,
  $\sqrt{a^2 + b^2}$, y usa `raiz` solo por su firma: le pasa un número y recibe un número.
  `(hipotenusa 3 4)` vale 5.000023178253949, porque la raíz de 25 que da Newton tiene la tolerancia
  de `suficiente?`.
- **Otra caja con la misma firma.** `raiz-de-biblioteca` calcula con `sqrt`, de R5RS: misma firma,
  otro procedimiento por dentro. Si `hipotenusa` la usara en lugar de `raiz`, no habría que cambiar
  nada más, porque la interfaz es la misma. Pero los valores no son iguales: `(raiz-de-biblioteca 2)`
  vale 1.4142135623730951 y `(raiz 2)`, 1.4142156862745097. La firma dice qué **tipo** de dato
  entra y sale, no **cuál**. Lo que una función promete sobre los valores, su **propósito**, se
  escribe aparte, y es tema de la sección 2.8.

Una interfaz manifiesta permite trabajar por partes: una persona puede escribir `mejorada` y otra
`suficiente?` a la vez, y cada una probar la suya sin la otra, si antes se pusieron de acuerdo en
las firmas.

Para probar una variante: escribir `raiz-con-tolerancia`, que recibe también la tolerancia en lugar
de fijarla en 0.001, con su firma; ¿cuántos números entran ahora? Comprobar que
`(raiz-con-tolerancia 9 0.001)` da lo mismo que `(raiz 9)`.

## Un programa sin estado

Un programa que lleva el inventario de un depósito guarda un **archivo maestro**, con las unidades
que hay de cada producto, y recibe cada día los **movimientos**: lo que entró y lo que salió. Escrito
con sentencias, el programa abre el archivo, lo recorre y cambia, registro por registro, las
unidades de cada producto que se movió. Al terminar, el archivo de ayer ya no existe. Escrito como
una función, el programa recibe el maestro viejo y los movimientos, y devuelve el maestro nuevo:

$$\text{maestro nuevo} = \text{actualizado}(\text{maestro viejo}, \text{movimientos})$$

El ejemplo es una versión chica, con las listas de asociación de la sección 1.6. Cada registro del
maestro es un par `(código . unidades)`, y cada movimiento, un par `(código . cambio)`, con el cambio
negativo para lo que sale del depósito.

::: ejemplo 2-4-archivo-maestro el maestro de un depósito
<small>Fuente: ML-1-ej9.</small>
:::

- **Un registro.** `registro-actualizado` busca con `assv` (sección 1.6) el movimiento del código
  del registro. Si lo encuentra, devuelve un par nuevo, con las unidades más el cambio: el registro
  `(102 . 15)` y el movimiento `(102 . -5)` dan `(102 . 10)`. Si no, `assv` vale `#f`, y el registro
  sale como entró: `(103 . 8)` no tiene movimientos el lunes.
- **El maestro entero.** `maestro-actualizado` aplica `registro-actualizado` a cada registro con
  `map` (sección 1.8). El `lambda` hace falta porque `registro-actualizado` recibe dos argumentos y
  `map` le pasa uno, el registro: los movimientos son siempre los mismos. Con los movimientos del
  lunes, el maestro nuevo es `((101 . 37) (102 . 10) (103 . 8) (104 . 12))`.
- **El viejo no cambia.** Después de la actualización, `maestro` sigue valiendo lo mismo que al
  principio. No se modificó ningún registro: `cons` construyó pares nuevos para los que cambiaron, y
  la lista nueva comparte los registros que quedaron iguales, como `(103 . 8)`. Como nadie los va a
  cambiar, compartirlos es seguro: es el nodo compartido del grafo de la sección 2.3.
- **Un día detrás de otro.** El maestro que sale del lunes es el que entra el martes:
  `(maestro-actualizado (maestro-actualizado maestro movimientos-del-lunes) movimientos-del-martes)`.
  El orden de los días está escrito en el anidamiento, como en el invernadero de la sección 2.1, y el
  maestro de cada día queda disponible: si los movimientos del martes estaban mal, se vuelve a
  calcular desde el del lunes, que no se perdió.

Todo lo que el programa usa, el maestro y los movimientos, entra por sus argumentos, y todo lo que
produce sale como su resultado. Un programa real guarda el resultado en un archivo, pero esa
escritura queda afuera de la función, en el borde del programa: la función solo calcula.

La versión tiene dos límites, que quedan para el capítulo 3, cuando se recorran listas con
recursión: si un código tiene dos movimientos el mismo día, `assv` encuentra solo el primero; y un
movimiento de un código que no está en el maestro se ignora.

Para probar una variante: agregar al maestro el producto 105, con 30 unidades, y un movimiento de
−30 para él; escribir los movimientos del miércoles y encadenar los tres días.

## El estado que entra y sale

Algunos cálculos necesitan, de verdad, algo parecido a un estado: tirar un dado, por ejemplo, tiene
que dar números distintos cada vez. En un lenguaje con asignación, la función que tira el dado
guarda una variable escondida y la cambia en cada llamada, como el `contador`. Sin asignación, el
estado se pasa a la vista: entra como argumento y sale en el resultado. Ya apareció dos veces. La
bandera de `alternada` (2.2) entraba como argumento y salía en el `cdr` del resultado, y el
contador de `siguiente` (2.3) devolvía un par con el número en el `car` y la cuenta siguiente en el
`cdr`. En `siguiente`, los dos eran el mismo número; en el ejemplo de esta sección no coinciden.

La biblioteca del curso tiene `(aleatorio semilla n)`: recibe un número, la **semilla**, y devuelve
un par. En el `car` hay un número entre 0 y `n` − 1, que parece elegido al azar; en el `cdr`, la
semilla para la llamada siguiente. Los números son **seudoaleatorios**: salen de una cuenta fija con
la semilla, así que la misma semilla da siempre el mismo par.

::: ejemplo 2-4-estado-explicito un dado sin variables escondidas
:::

- **La misma llamada, el mismo valor.** `(aleatorio 42 6)` vale `(1 . 722701)` las dos veces:
  `aleatorio` es una función, y nada cambia entre una llamada y otra. Para obtener otro número hay
  que pasarle otra semilla, la que devolvió la llamada anterior: `(aleatorio 722701 6)` vale
  `(3 . 1409034279)`.
- **El valor y el estado, separados.** A diferencia de `siguiente`, el `car` y el `cdr` cumplen
  papeles distintos y valen distinto. El `car` es el número que se usa; el `cdr` es el estado, la
  semilla, que solo sirve para pasárselo a la llamada siguiente.
- **Una tirada.** `tirada` suma 1 al número de `aleatorio`, para que vaya de 1 a 6, y devuelve la
  semilla sin tocarla. `(tirada 42)` vale `(2 . 722701)`.
- **Dos tiradas encadenadas.** En el `let*`, la segunda tirada recibe la semilla que dejó la
  primera, `(cdr primera)`, y los dos números son 2 y 4. Si las dos reciben la misma semilla, 42,
  los dos números son iguales: el dado no cambia solo. Quien olvida pasar la semilla nueva lo nota
  enseguida, porque obtiene siempre el mismo número.
- **El estado sigue saliendo.** `dos-dados` tira dos veces y devuelve la suma y la semilla que
  quedó. Una función que usa el estado tiene que devolverlo, para que quien la llama pueda seguir:
  la segunda ronda empieza con `(cdr ronda-1)`, y las dos rondas suman 6 y 8.

El estado no desapareció: está en cada llamada, a la vista. Cuesta un poco más de escritura, pero a
cambio cada llamada es una función como cualquier otra, que se puede probar sola y que da lo mismo
cada vez. Una partida entera se puede repetir, por ejemplo para buscar un error, con solo empezar
desde la misma semilla. La sección 3.7 usa esta manera de pasar el estado para generar listas al
azar, como las de los problemas P23 a P25 de L-99.

Para probar una variante: escribir `tres-tiradas`, que devuelve un par con la lista de tres números
y la semilla que queda; empezar desde la semilla 2026 en lugar de 42 y comparar.

## La firma

Las tres funciones de la sección tienen una interfaz que se puede escribir. La **firma** de una
función dice el tipo de cada argumento y el tipo del resultado, y en el curso se escribe como un
comentario encima de la definición:

```scheme sin-ejecutar
; firma: numero numero -> booleano
(define (suficiente? estimacion x)
  ...)
```

Los tipos se escriben en castellano, en singular y sin tildes:

| Tipo | Sus valores | Ejemplos |
|---|---|---|
| `numero` | los números | `7`, `3/2`, `-0.5` |
| `booleano` | los dos valores de verdad | `#t`, `#f` |
| `cadena` | las cadenas | `"Rosario"` |
| `caracter` | los caracteres | `#\R` |
| `simbolo` | los símbolos | `'mate` |
| `(lista-de t)` | las listas cuyos elementos son de tipo `t` | `'(1 2 3)` es `(lista-de numero)` |
| `(par-de t u)` | los pares con un `t` en el `car` y un `u` en el `cdr` | `(cons 'mate 3)` es `(par-de simbolo numero)` |
| `(t -> u)` | los procedimientos que reciben un `t` y devuelven un `u` | `cuadrado` es `(numero -> numero)` |

Con ellos, las firmas de la sección son estas:

```scheme sin-ejecutar
; firma: numero -> numero
(define (raiz x) ...)

; firma: numero numero -> (par-de numero numero)
(define (aleatorio semilla n) ...)

; firma: numero -> (par-de numero numero)
(define (tirada semilla) ...)
```

En la firma de `tirada` se ve el estado: la semilla entra como un número, y sale en el `cdr` del par.
Una función con una entrada o una salida escondida no tendría cómo escribirlas en su firma.

Algunas funciones no miran el tipo de lo que reciben. `car` devuelve el primer elemento de un par,
sea lo que sea: un número, un símbolo o una lista. Para esas funciones, la firma usa **variables de
tipo**, letras que representan cualquier tipo: `a`, `b`, `c`, en el orden en que aparecen por
primera vez, leyendo de izquierda a derecha. La misma letra en dos lugares dice que ahí va el mismo
tipo:

```scheme sin-ejecutar
; firma: (par-de a b) -> a
(define (primera-componente par)
  (car par))
```

Un procedimiento que recibe otro procedimiento lleva entre paréntesis la firma del que recibe. El
`map` de una lista, por ejemplo, recibe un procedimiento de `a` en `b` y una lista de `a`, y
devuelve una lista de `b`: su firma es `(a -> b) (lista-de a) -> (lista-de b)`.

**La firma como dato.** En los ejercicios, Verificar compara la firma que escribe el estudiante con
la de la solución, y para eso la firma tiene que ser un valor de Scheme: una lista citada, con tres
elementos, que son los argumentos, el símbolo `->` y el resultado. Un argumento solo se escribe tal
cual; si son varios, van juntos entre paréntesis. La misma regla vale para los procedimientos de
adentro:

| Comentario | Como dato |
|---|---|
| `; firma: numero -> numero` | `'(numero -> numero)` |
| `; firma: numero numero -> booleano` | `'((numero numero) -> booleano)` |
| `; firma: (par-de a b) -> a` | `'((par-de a b) -> a)` |
| `; firma: (a -> b) (lista-de a) -> (lista-de b)` | `'(((a -> b) (lista-de a)) -> (lista-de b))` |

La comparación es letra por letra: `'((numero numero) -> booleano)` y `'(numero numero -> booleano)`
son dos datos distintos, y solo el primero es una firma escrita como pide el curso. La sección 2.8
completa la firma con el propósito y los ejemplos, y forma con ellos el **contrato** de la función.

::: predecir 2-4-01 Funciones misteriosas
★ **(2)** Seis funciones sin nombre están ligadas a `misterio-1`, …, `misterio-6`. Para cada una,
predecir el valor de una llamada, elegir en el menú el nombre que dice lo que devuelve, y escribir
su firma como dato. Las firmas usan las variables de tipo `a`, `b`, `c` en el orden en que
aparecen.

<small>Fuentes: EF-inferencia, DP-ej-mejor-coincidencia.</small>
:::

[Solución del ejercicio 2-4-01](./soluciones-2-4.md#ejercicio-2-4-01)

::: haskell
En Haskell, la firma no es un comentario: es parte del programa, y el compilador comprueba que la
definición la cumple. Se escribe con `::`, los argumentos separados por flechas y los pares entre
paréntesis, con una coma; las variables de tipo son letras minúsculas, y los tipos concretos
empiezan con mayúscula:

```haskell
primeraComponente :: (a, b) -> a
primeraComponente (x, _) = x

suficiente :: Double -> Double -> Bool
suficiente estimacion x = abs (estimacion * estimacion - x) < 0.001
```

Si la firma falta, Haskell la **infiere**: deduce el tipo más general que admite la definición. El
intérprete `ghci` la muestra con `:t`:

```haskell
ghci> :t fst
fst :: (a, b) -> a
ghci> :t ($)
($) :: (a -> b) -> a -> b
ghci> :t (++)
(++) :: [a] -> [a] -> [a]
ghci> let g f xs = [f x | x <- xs]
ghci> :t g
g :: (t -> a) -> [t] -> [a]
```

`fst` es la primera componente de un par; `$` aplica una función a un argumento; `++` concatena dos
listas del mismo tipo, como `append`. La última, escrita con una **lista por comprensión** («la
lista de los `f x` para cada `x` de `xs`»), es `map`: la inferencia lo descubre sin que nadie lo
diga, y elige sus propios nombres para las variables de tipo. En OCaml, un dialecto de ML, `fst`
tiene el tipo `'a * 'b -> 'a`: las variables llevan un apóstrofo, y el par se escribe con `*`.

En Scheme, la firma es un comentario, y nadie la comprueba. Un error de tipo, como `(+ 1 "dos")`,
aparece solo al ejecutar esa línea; en Haskell, el programa ni siquiera compila. La sección 2.8
vuelve sobre los tipos y para qué sirven.
:::

## Por qué conviene

Hoare señaló, en 1973, que las expresiones de la aritmética reúnen las cualidades que se le piden a
cualquier estructura de un programa. Las funciones puras las heredan:

- **El significado se entiende por partes.** El valor de una expresión depende solo de los valores
  de sus partes, y cada parte sirve solo para entregar su valor: no tiene otro efecto.
- **Las partes son independientes.** Dos subexpresiones que no se tocan se entienden, se escriben y
  se prueban por separado, como `suficiente?` y `mejorada`.
- **Las interfaces son angostas.** Una función recibe pocos argumentos y devuelve un solo
  resultado, y todos son valores que se pueden escribir: su firma lo dice entero.
- **La estructura está a la vista.** Una parte está dentro de otra si está escrita dentro de ella; lo
  que se comunica está escrito junto.
- **Las mismas reglas valen en cada nivel.** Una expresión se arma con expresiones más chicas, y
  lo que sirve para entender la expresión entera sirve para entender cada una de sus partes: es la
  regla de evaluación de la sección 1.4, que se aplica a sí misma.

Cuando un cálculo necesita estado, como el dado, la interfaz se ensancha: entra y sale un dato más.
Ese es el precio de que siga a la vista.

Ejercicios de esta sección: [Práctica 2.4](./practica-2-4.md).
