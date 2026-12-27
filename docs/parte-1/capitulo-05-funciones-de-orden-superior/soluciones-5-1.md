---
search: false
---

# Soluciones de la sección 5.1

Soluciones de los ejercicios de la sección «[5.1 Funciones como valores](./seccion-5-1.md)» del
[capítulo 5](./index.md): los ★ del texto y los de su [práctica](./practica-5-1.md), en el orden de
la práctica.

## Ejercicio 5-1-01 — mapeo, y una transformación de 3.5 sin recursión {#ejercicio-5-1-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(mapeo abs '())` | `()` |
| `(mapeo abs '(-3 4 -5))` | `(3 4 5)` |
| `(mapeo even? '(1 2 3 4))` | `(#f #t #f #t)` |
| `(mapeo length '((a b) () (c d e)))` | `(2 0 3)` |
| `(reemplazados 0 7 '(7 1 7 2))` | `(0 1 0 2)` |
| `(reemplazados 'x 'y '(a b c))` | `(a b c)` |

**A. Los casos de `mapeo`.** Son los de toda transformación de la sección 3.5, porque se recorre la
lista:

1. la lista vacía: no hay ningún elemento que transformar, y el resultado es `'()`;
2. una lista con un primer elemento: su transformado va delante del mapeo del resto.

**El diseño en cuatro pasos**, con `(mapeo abs '(-3 4 -5))`:

1. El resultado esperado es `(3 4 5)`.
2. El `car` es −3 y el `cdr`, `(4 -5)`.
3. Se supone que `mapeo` ya da lo que promete para el resto: `(mapeo abs '(4 -5))` es `(4 5)`.
4. Falta poner adelante `(abs -3)`, que es 3, con `cons`. Y `abs` no está escrito en el cuerpo: es
   `f`, el primer argumento.

**Una versión intermedia que falla.** Escribir `cuadrados` y cambiarle el nombre no alcanza: la
cuenta queda fija adentro, y `f` no se usa.

```scheme sin-ejecutar
(define (mapeo f l)
  (if (null? l)
      '()
      (cons (* (car l) (car l))
            (mapeo f (cdr l)))))
```

`(mapeo abs '(-3 4 -5))` da `(9 16 25)`. Las pruebas de Verificar pasan funciones distintas
justamente para encontrar este error. El otro olvido común es la llamada recursiva sin `f`,
`(mapeo (cdr l))`: Scheme responde con un error, porque `mapeo` recibe dos argumentos.

**B. `reemplazados` sin recursión.** La versión de la sección 3.5 recorre la lista y decide, para
cada elemento, si lo cambia. Lo único propio de `reemplazados` es esa decisión: dado un elemento
`x`, devolver `nuevo` si `x` es igual a `viejo`, y `x` si no. Esa decisión es una función de un
argumento, y `mapeo` se encarga del recorrido:

```scheme sin-ejecutar
(lambda (x) (if (equal? x viejo) nuevo x))
```

La `lambda` está escrita **adentro** de `reemplazados`, y por eso ve sus parámetros `nuevo` y
`viejo`: cada llamada a `reemplazados` arma una función distinta, con sus valores, como `sumador`
de la sección 1.7.

::: solucion 5-1-01
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no pueden ver si `mapeo` usa `map` por
dentro, ni si `reemplazados` se llama a sí misma. Las dos restricciones del enunciado quedan a cargo
de quien resuelve. Para comprobar B leyendo el código, alcanza con buscar `reemplazados` en su
propio cuerpo.

**La misma función con y sin orden superior.** Las dos versiones de `reemplazados` dan lo mismo para
todas las listas, porque la de la sección 3.5 es exactamente `mapeo` con la decisión escrita en el
lugar de `(f (car l))`. Es el camino de la sección al revés: allá se abstrajo `mapeo` de tres
transformaciones, y aquí se recupera una transformación a partir de `mapeo`.

**Otras soluciones.** La decisión se puede nombrar con una definición interna, `cambiado`, que
también ve a `nuevo` y a `viejo`; algunos la encuentran más fácil de leer que la `lambda`:

::: solucion 5-1-01 con-auxiliar
:::

Y las dos se pueden escribir con `cond` en lugar de `if`, como las plantillas del capítulo 3:

::: solucion 5-1-01 con-cond
:::

**Referencias.** `mapeo` sale de tres transformaciones en el ejemplo `5-1-de-cuadrados-a-map`;
`reemplazados` con recursión es el ejercicio 3-5-05. La sección 5.2 escribe muchas otras funciones
de los capítulos 3 y 4 con `map` y una `lambda`.

## Ejercicio 5-1-02 — Predecir con funciones como valores {#ejercicio-5-1-02}

**Cómo se predice.** Las reglas son las de siempre, las de la sección 2.6: se evalúa el operador y
cada argumento, y se aplica el valor del operador a los valores de los argumentos. Lo nuevo es que
el operador puede ser una expresión cualquiera, siempre que su valor sea un procedimiento:
`((if (> 2 1) + *) 3 4)` evalúa primero el `if`, que da el procedimiento `+`. Y un argumento puede
valer un procedimiento, como `cuadrado` en `((lambda (f) (f (f 3))) cuadrado)`.

Dos preguntas ayudan con cada fila:

- **¿Se aplica algo?** Una `lambda` sola, o `(dos-veces cuadrado)`, son procedimientos que todavía no
  se aplicaron: la respuesta es `procedimiento`. Hace falta otro par de paréntesis, con un
  argumento, para obtener un número.
- **¿Lo que está en el lugar del operador es un procedimiento?** `(car (list cdr car))` sí, porque
  `list` evaluó `cdr`; `(car '(cdr car))` no, porque la cita guardó el símbolo. `(cuadrado
  cuadrado)` tiene un procedimiento en el lugar del operador, pero le pasa otro procedimiento a
  `*`, que solo multiplica números.

::: solucion 5-1-02
:::

**Lo que muestra la tabla.** Un procedimiento se comporta como cualquier valor: se elige con un
`if`, se saca de una lista con `car`, se pasa a `map` o a una `lambda`. Los errores también son los
de siempre: aplicar algo que no es un procedimiento, o pasarle a un procedimiento un valor de la
clase equivocada, como un número a `map` donde esperaba una lista.

**Referencias.** `a-mas-abs-b` es el ejercicio 1.4 de *Structure and Interpretation of Computer
Programs*. La diferencia entre `list` y la cita está en el ejemplo `5-1-funciones-como-datos`, y
`dos-veces`, en `5-1-dos-veces`.

## Ejercicio 5-1-03 — ¿Es un valor? {#ejercicio-5-1-03}

**Cómo se decide.** Para cada expresión se hacen dos preguntas, en este orden:

1. ¿Está bien formada? Una `lambda` necesita sus parámetros, que son nombres distintos, y
   por lo menos una expresión de cuerpo. Si algo de eso falta, es un **error** aunque nunca se
   aplique.
2. ¿Aplica algún procedimiento? Un número, un nombre definido y una `lambda` no aplican nada: el
   nombre se reemplaza por lo que vale, y la `lambda` vale un procedimiento cuyo cuerpo espera a que
   alguien lo aplique. Son **valores**. Una expresión entre paréntesis cuyo operador no es una forma
   especial es una **aplicación**, y es un **error** si el operador no vale un procedimiento o si el
   procedimiento no acepta esos argumentos.

**La trampa de la `lambda` sin aplicar.** `(lambda (f) (f 10))` aplica `f` en su cuerpo, pero la
`lambda` misma no aplica nada: el cuerpo no se evalúa hasta que alguien la llama. Por eso es un
valor, y por eso también `((lambda (f) (f 10)) 7)` es un error solo al aplicarla, cuando `f` vale
7.

**Dos diferencias con How to Design Programs.** El libro usa lenguajes de enseñanza más estrictos
que Scheme. En ellos `(lambda () 10)` no es legal, porque una `lambda` necesita por lo menos un
parámetro, y `(lambda x 10)` tampoco, porque los parámetros van siempre entre paréntesis. En Scheme
las dos son legales: la primera es un procedimiento sin parámetros, y la segunda uno de aridad
variable, en el que `x` es la lista de todos los argumentos (sección 1.5).

::: solucion 5-1-03
:::

**Parte B: por qué ahora son legales.** Una definición como `(define (valor-en-diez f) (f 10))` no
dice qué es `f`. Para Scheme alcanza con que, cuando se aplique, `f` valga algo que se pueda
aplicar a un argumento. Las llamadas de la tabla eligen ese algo: `cuadrado`, una `lambda`, `list`,
`procedure?`. Y cada una pide una cosa distinta de `f`:

- en `valor-en-diez`, `f` recibe un número, el 10;
- en `con-esta-funcion`, `f` recibe a la misma `con-esta-funcion`, así que tiene que aceptar un
  procedimiento como argumento: `procedure?` sí, `cuadrado` no;
- en `entre-a-y-b`, `f` recibe tres argumentos, así que `cuadrado` o `car` dan un error, y `list`
  no.

Esos pedidos son la firma del parámetro, que se escribe en la firma de la función con la notación
`(t -> u)`: `valor-en-diez` es `(numero -> a) -> a`, y `entre-a-y-b`,
`(simbolo a simbolo -> b) a -> b`. La de `con-esta-funcion` no se puede escribir así: el tipo de
su parámetro menciona el tipo de la misma función. El ejercicio 5-1-17 practica las firmas.

**Lo que Verificar no ve.** En la parte B se compara solo el valor: escribir `100` en la primera
fila también da ✓, aunque no usa `valor-en-diez`. Las filas piden una llamada.

**Referencias.** Los procedimientos como valores, con nombre, en una lista y como argumento, están
en el ejemplo 5-1-funciones-como-datos; la aridad variable, en el ejemplo 1-5-aridad-variable.

## Ejercicio 5-1-04 — Trazas con funciones como argumento {#ejercicio-5-1-04}

**Lo nuevo de estas trazas.** La regla de sustitución es la de la sección 2.2: los parámetros se
reemplazan por los argumentos en el cuerpo. Lo único nuevo es que un argumento puede ser un
procedimiento, y entonces el parámetro que lo recibe aparece en el lugar del operador. En
`los-que-cumplen`, la pregunta `(r (car l) t)` se vuelve `(< 8 5)` cuando `r` vale `<`, y
`(cuadrado-mayor? 3 10)` cuando vale `cuadrado-mayor?`. La función que llega no se evalúa ni se
abre: se copia, igual que un número.

**Cómo se elige la rama.** Cada llamada a `los-que-cumplen` tiene tres destinos posibles:

1. la lista es vacía: el resultado es `'()`;
2. el primero cumple la relación: `(cons primero (los-que-cumplen r resto t))`, con el `cons`
   esperando el resultado de la llamada;
3. no la cumple: `(los-que-cumplen r resto t)`, sin nada que espere.

Por eso en la traza A el 8 desaparece sin dejar rastro y el 4 deja un `cons` pendiente. La primera
fila es la que pide How to Design Programs: comprobar que `(los-que-cumplen < '(6 4) 5)` y
`(los-que-cumplen < '(4) 5)` son iguales, porque la tercera rama es la que corresponde.

**Las trazas C y E.** En la C, el operador es una expresión, `(cadr operaciones)`: se reduce primero
a un procedimiento, `sucesor`, y solo después se aplica. En la E, la función que recibe `mapeo` es
una `lambda`, y la traza la copia entera en cada lugar donde aparece `f`. Aplicarla es lo mismo que
aplicar una función con nombre: el parámetro `x` se reemplaza por el argumento en el cuerpo
`(* 10 x)`.

::: solucion 5-1-04
:::

**Una traza que vuelve en la 5.6.** How to Design Programs pide también la traza de un plegado que
junta nombres con `string-append`. El plegado se presenta en la sección 5.6, y esa traza va allí.

**La traza D, más corta.** Si en un paso se hacen juntas la llamada a `mapeo` y la aplicación de
`cuadrado`, la traza queda en cinco pasos en lugar de ocho:

```scheme sin-ejecutar
(mapeo cuadrado '(1 2 3))
(cons 1 (mapeo cuadrado '(2 3)))
(cons 1 (cons 4 (mapeo cuadrado '(3))))
(cons 1 (cons 4 (cons 9 (mapeo cuadrado '()))))
(cons 1 (cons 4 (cons 9 '())))
'(1 4 9)
```

Las dos se leen igual: cada elemento se transforma con `f` y queda delante del `mapeo` del resto, y
la última llamada, con la lista vacía, cierra la lista. Es la plantilla «transformar» de la sección
3.5, con la cuenta como argumento.

**Lo que Verificar no ve.** Todas las expresiones de una traza tienen el mismo valor, porque cada paso
lo conserva. Comprobar acepta cualquier expresión con ese valor, el valor mismo incluido; la
solución muestra el paso que corresponde.

**Referencias.** `mapeo` está en el ejemplo 5-1-de-cuadrados-a-map; las trazas por sustitución, en la
sección 2.2; un filtro que recibe solo el predicado, `filtrar`, en la sección 5.4.

## Ejercicio 5-1-05 — Predecir lambdas {#ejercicio-5-1-05}

**Cómo se predice una `lambda` aplicada.** Una `lambda` en el lugar del operador se aplica como
cualquier función: se cuenta que haya tantos argumentos como parámetros, y después se evalúa el
cuerpo con cada parámetro reemplazado por su argumento. El control de la cantidad va primero: por
eso `((lambda (x y) (* x (+ 2 x))) 5)` es un error aunque el cuerpo no use `y`.

**Las definiciones internas.** Un cuerpo de `lambda` puede empezar con definiciones internas y
terminar con una sola expresión, igual que el de un `define`. En la fila de `z`, la definición se
evalúa con `y` ya reemplazado, y vale 9; el cuerpo es $2 + 3 \cdot 9 + \frac{1}{2} = \frac{59}{2}$.
La fila siguiente nombra `z` de otra manera, con una `lambda` aplicada a `(* y y)`: un nombre local
es una `lambda` aplicada, como `let` en la sección 1.7.

**El `let` que devuelve una función.** El cuerpo del `let` es un `if` cuyas dos ramas son
procedimientos, así que el `let` entero vale un procedimiento. Para saber cuál, se calcula la
pregunta: `(g 1)` es 2, `(f 2)` es 7, impar, y el `let` vale `f`. Aplicado a 10, da 15.

**`combinados` y `combinados-si`.** Antes de calcular, conviene mirar qué lugar ocupa cada argumento.
En `(combinados + 10 doble 15)`, `g` vale 10, y el cuerpo `(f (g x) y)` termina aplicando un número.
En `(combinados doble + 10 15)` todo se puede aplicar, pero `doble` recibe dos argumentos. Y en
`combinados-si`, el símbolo `no-aplica` es un valor como cualquier otro: la función no falla, avisa.

::: solucion 5-1-05
:::

**La parte del código.** Cada `define` corto se lee como la forma larga: el nombre va solo después de
`define`, y los parámetros y el cuerpo pasan a una `lambda`. Las dos formas dan el mismo
procedimiento, y por eso pasan las mismas pruebas. En `factorial`, la llamada a `factorial` dentro de
la `lambda` funciona igual: cuando se aplica, el nombre ya está definido.

Las definiciones de partida, cortas, son la otra solución:

::: solucion 5-1-05 forma-corta
:::

**Lo que Verificar no ve.** Verificar prueba los procedimientos, no la forma en que se escribieron:
las dos soluciones pasan. Que no quede ningún `define` corto lo comprueba quien lee el código.

**Referencias.** La `lambda` y la forma larga de `define` están en la sección 1.5; el `let` como
`lambda` aplicada, en el ejemplo 1-7-let-es-lambda; el umbral `cuadrado-mayor?` vuelve como
argumento de un filtro en el ejercicio 5-1-04.

## Ejercicio 5-1-06 — map sobre listas de listas {#ejercicio-5-1-06}

**Ejemplos primero.** Con una lista plana alcanza un `map`: `(map factorial '(0 3 5 1))` es
`(1 6 120 1)`. Con una lista de listas hay que preguntarse qué es un elemento:

- si la función se aplica a **cada lista**, alcanza un `map`: `(map reverse comidas)` da vuelta
  cada lista, y `(map car comidas)` toma el primero de cada una;
- si se aplica a **cada número de cada lista**, hacen falta dos: el de afuera recorre las filas y
  el de adentro, los números de una fila.

**Un `map` por nivel.** La función que el `map` de afuera aplica a cada fila es «el `map` de
adentro sobre esa fila». No tiene nombre, así que se escribe con `lambda`:

```scheme
(map (lambda (fila) (map not fila)) '((#t #f) (#f #f)))
```

La `lambda` recibe una fila, `(#t #f)`, y devuelve la fila negada, `(#f #t)`. Con tres dimensiones
se envuelve esa expresión en un `map` más, que recorre las matrices: cada nivel del dato es un
`map` en la expresión.

**Una versión que falla.** Con un solo `map` sobre la matriz,

```scheme
(map not '((#t #f) (#f #f)))
```

`not` recibe filas enteras, y una lista no es `#f`: el resultado es `(#f #f)`, una lista de dos
booleanos en lugar de una matriz. No es un error de Scheme, pero no es lo pedido.

**El nombre o la `lambda`.** Cuando la función ya existe con un argumento (`car`, `reverse`,
`factorial`, `constante?`, `sueldo`, un selector), se pasa por su nombre; escribir
`(lambda (l) (car l))` en lugar de `car` da lo mismo, con una vuelta de más.

::: solucion 5-1-06
:::

**MacLennan y los árboles constantes.** En el libro, un árbol constante es un nodo hoja que guarda
su valor, y el ejercicio 6.10 pide el valor de cada uno. En la representación de la sección 4.6
una constante es el número mismo, así que la fila pide algo más: el valor de cada expresión, con
`valor`. El libro pide además los números de empleado; el empleado de la sección 4.1 no tiene
número, y la fila pide el apellido (y el sueldo, que es una cuenta).

**Lo que Verificar no ve.** Cada fila compara el valor de lo que se escribe con el de la respuesta:
escribir la lista resultado a mano, `'(pan sopa flan)` en lugar de `(map car comidas)`, pasa
igual. Que la expresión use `map` se revisa leyendo.

**Referencias.** `primeros-de-cada-una` (ejemplo 3-5-primeros) es la fila de los primeros escrita
con recursión, y `mapeo` (★ 5-1-01), el `map` de una lista que se usa aquí. La sección 5.2 lleva la
idea de un `map` por nivel a los árboles, que no tienen una profundidad fija.

## Ejercicio 5-1-07 — Conversiones con map {#ejercicio-5-1-07}

**Las `lambda` chicas.** Una `lambda` vale un procedimiento, y un procedimiento no se puede
comparar con otro: por eso cada fila de la tabla la aplica, con `map` o en el lugar, y lo que se
compara es el resultado. La segunda fila usa `map` con dos listas (sección 1.8): la `lambda` tiene
dos parámetros, uno por lista. La tabla, con sus respuestas, está con la solución, más abajo.

**Ejemplos primero.** Con una cotización de 1250 pesos por dólar, 2500 pesos son 2 dólares y 1000
son 4/5: `(en-dolares 1250 '(2500 6250 1000))` es `(2 5 4/5)`. Con 212 °F, que es el hervor,
`en-celsius` da 100, y con 32 °F, 0. Un artículo de 2400 con un 10 % de descuento queda en 2160.

**Una sola pregunta por función.** Todas tienen la misma forma, la del ejemplo
5-1-de-cuadrados-a-map: el resultado tiene un elemento por cada elemento de la lista, y cada uno se
calcula solo con el elemento que le corresponde. Entonces la recursión ya la hace `map`, y lo único
que hay que escribir es la cuenta de **un** elemento:

1. ¿Qué recibe la cuenta? Un monto, una temperatura, un punto, un artículo.
2. ¿Qué devuelve? El monto en dólares, la temperatura en Celsius, el par `(x . y)`.
3. Esa cuenta, como `lambda`, es el primer argumento de `map`.

**La `lambda` ve los parámetros.** En `en-dolares`, la cuenta de un monto necesita la cotización,
que no es un elemento de la lista. La `lambda` está escrita dentro de `en-dolares`, así que ve su
parámetro `cotizacion`: `(lambda (pesos) (/ pesos cotizacion))`. Lo mismo `n` en `sumado-a-cada`,
`porcentaje` en `con-descuento`, `correcciones` en `corregidas`, `f` en `tabla-de-valores` y `n` en
`truncados`. Una versión que falla es la que pone ese dato fuera:

```scheme sin-ejecutar
(define (en-dolar pesos)
  (/ pesos cotizacion))

(define (en-dolares cotizacion montos)
  (map en-dolar montos))
```

`en-dolar` está definida afuera, donde `cotizacion` no existe: la primera llamada da el error de
variable no definida. La definición tiene que estar adentro, o ser una `lambda` escrita en el lugar.

**Racionales exactos.** Con enteros y `5/9`, las cuentas dan racionales exactos: 100 °F son
`340/9` grados Celsius, no 37.77…. Lo mismo el descuento: `(* 3 75 1/100)` es `9/4`.

**F y K.** `corregidas` busca cada palabra con `assoc`, que devuelve el par o `#f` (sección 3.9);
`let` guarda ese resultado para no buscarlo dos veces. `promedios` toma los campos del alumno con
`car`, `cadr` y `caddr`, como el ejercicio 3-4-11, que sumaba todas las notas.

::: solucion 5-1-07
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: una versión recursiva, como las de la
sección 3.5, pasa igual. Que ninguna función se llame a sí misma se revisa leyendo el código.

**Otras soluciones.** La cuenta de un elemento puede tener nombre: una definición interna cuando usa
un parámetro de la función (`en-dolar`, `mas-n`, `rebajado`), o una definición afuera cuando no
(`celsius`, `signo`, `punto-como-par`). Es más largo, y cada cuenta se puede probar sola.

::: solucion 5-1-07 con-nombres
:::

**Referencias.** `fahrenheit` está en el ejercicio 1-5-02; los puntos, en el ejemplo 4-1-registros;
las tablas de pares, en la sección 3.9. `reemplazados` (★ 5-1-01) es `corregidas` con una sola
corrección. Fijar un argumento, como la cotización, sin escribir la `lambda` es el tema de la
sección 5.3.

## Ejercicio 5-1-08 — Pares de funciones {#ejercicio-5-1-08}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(valores-del-par (cons cuadrado -) 3)` | `(9 . -3)` |
| `(par-de-valores even? abs -12)` | `(#t . 12)` |
| `(alguno-de-la-terna? even? '(1 5 8))` | `#t` |
| `(mejor-valor cuadrado (lambda (x) (* 3 x)) 2)` | `6` |
| `(par-mapeado odd? (cons 3 4))` | `(#t . #f)` |

En la primera fila, el `car` del par es el procedimiento `cuadrado` y el `cdr`, el procedimiento
`-`: `(- 3)` es `-3`. Los componentes de un par de resultados no tienen por qué ser del mismo tipo,
como en la segunda fila.

**A a E: ninguna necesita recursión.** Cada una aplica las funciones que recibe y arma el resultado
con `cons`, `or` o `max`:

- **A.** Las funciones están dentro del par: `(car funciones)` es un procedimiento, y se aplica
  escribiéndolo en el primer lugar de una aplicación, `((car funciones) x)`. Los dos paréntesis
  seguidos son la marca de una función que sale de un dato.
- **B.** Las mismas cuentas, con las funciones ya separadas en dos parámetros: `(cons (f x) (g x))`.
- **C.** La terna tiene siempre tres elementos, y la pregunta es un `or` de tres aplicaciones de `p`.
  `or` deja de evaluar en cuanto una da verdadero.
- **D.** El mayor de dos números es `max`, y los dos números salen de aplicar las funciones
  recibidas al mismo `x`.
- **E.** La misma `f` en los dos componentes. Es `mapeo` para un par, en lugar de una lista: de ahí
  el nombre.

**F: una función guardada en un registro.** `(alumno-criterio alumno)` devuelve un procedimiento, y
`estudia?` lo aplica a la materia: `((alumno-criterio alumno) materia)`. El alumno no sabe qué
criterio tiene; cualquier función de la materia a un booleano sirve, con nombre o escrita con
`lambda`.

`con-criterio` no cambia al alumno, porque en la Parte I nada se modifica: arma uno nuevo con el
constructor, el nombre y el legajo del viejo, y el criterio recibido. El alumno viejo sigue
existiendo con su criterio de antes, y las pruebas lo comprueban.

`al-menos-temas` es una función que **devuelve** una función, como `dos-veces` en el texto de la
sección: `(al-menos-temas 10)` es la `lambda` que pregunta si una materia tiene 10 temas o más, con
el 10 ya fijo adentro. Se pasa a `crea-alumno` o a `con-criterio` como cualquier otro criterio.

**Una versión intermedia que falla.** Si `estudia?` olvida aplicar el criterio, devuelve el
procedimiento en lugar de su valor:

```scheme sin-ejecutar
(define (estudia? alumno materia)
  (alumno-criterio alumno))
```

`(estudia? tomas fisica)` es un procedimiento, que en una condición cuenta como verdadero: con esta
versión, todos los alumnos estudian todas las materias. Las pruebas comparan con `#t` y `#f`, y la
descubren.

::: solucion 5-1-08
:::

**Ambigüedades.** En `mejor-valor`, «la mejor» de dos funciones se lee como la de mayor valor, que
es lo que pide la fuente; con un empate, cualquiera de las dos da el mismo número. `nombre-impar?`
cuenta los caracteres de la cadena: «Álgebra» tiene siete, con la tilde incluida en la letra.

**Otras soluciones.** `valores-del-par` es `par-de-valores` con las funciones sacadas del par, y se
puede escribir así. La terna también se puede recorrer como una lista, igual que `pertenece?` de la
sección 3.2: así sirve para listas de cualquier largo. `mejor-valor` se puede escribir sin `max`,
con un `let` que guarda los dos valores para no calcularlos dos veces. Y el criterio que devuelve
`al-menos-temas` puede tener nombre, en una definición interna que ve a `n`.

::: solucion 5-1-08 reusadas
:::

::: haskell
En Haskell, las tuplas son un tipo propio, y las firmas muestran cuáles reciben funciones:

```haskell
parDeValores :: (a -> b) -> (a -> c) -> a -> (b, c)
parDeValores f g x = (f x, g x)

parMapeado :: (a -> b) -> (a, a) -> (b, b)
parMapeado f (x, y) = (f x, f y)

conCriterio :: Alumno -> (Materia -> Bool) -> Alumno
conCriterio alumno nuevo = alumno { criterio = nuevo }
```

La sintaxis de registros de Haskell, `alumno { criterio = nuevo }`, hace lo mismo que
`con-criterio`: un registro nuevo, igual al viejo salvo en un campo.
:::

**Referencias.** `dos-veces` y `derivada`, de la sección, también devuelven una función; los
registros y la regla de oro son de la sección 4.1. Fijar un argumento de una función de dos, como
hace `al-menos-temas` con `n`, es el tema de la sección 5.3.

## Ejercicio 5-1-09 — Del símbolo a la operación {#ejercicio-5-1-09}

**La tabla.** Todas sus filas separan dos cosas que se escriben igual: el símbolo `+`, que es un
dato, y el procedimiento que vale el nombre `+`. Una expresión citada, como `'(+ 2 3)`, guarda el
símbolo; `(list + 2 3)` guarda el procedimiento, porque `list` evalúa sus argumentos. La tabla
`operaciones` hace de puente: busca por el símbolo y devuelve el procedimiento.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(operacion-de '*)` | el procedimiento `*` |
| `((operacion-de '*) 6 7)` | `42` |
| `((operacion-de '/) 6 8)` | `3/4` |
| `(operacion-de 'potencia)` | `#f` |
| `(valor '(* (+ 2 3) (- 7 4)))` | `15` |
| `((operacion-de-caracter #\-) 10 4)` | `6` |

**A.** Un `case` con una cláusula por símbolo, como `valor-de-operacion` en el ejemplo
`4-6-valor`, pero cada cláusula **devuelve** el procedimiento en lugar de aplicarlo: `((+) +)` dice
«si el símbolo es `+`, el valor es el procedimiento `+`». El `else` da `#f`, la respuesta de siempre
para «no hay».

**B.** La primera aplicación del cuerpo de `valor` tiene una expresión en el lugar del operador:

```scheme sin-ejecutar
((operacion-de (operador e))
 (valor (primer-operando e))
 (valor (segundo-operando e)))
```

Scheme evalúa todas las partes de una aplicación, también la primera. `(operacion-de (operador e))`
da un procedimiento, y ese procedimiento recibe los valores de los dos operandos. `valor` ya no sabe
cuáles son los operadores: agregar uno es agregar una cláusula a `operacion-de`, sin tocar `valor`.
Es el noveno mandamiento de *The Little Schemer*: lo que se repetía en cada cláusula del `case` (tomar
los dos valores y aplicarles una operación) se escribe una sola vez.

**Una versión intermedia que falla.** Si `valor` aplica el operador tal como está en la expresión,
aplica un símbolo:

```scheme sin-ejecutar
(define (valor e)
  (if (constante? e)
      e
      ((operador e) (valor (primer-operando e)) (valor (segundo-operando e)))))
```

`(valor '(+ 2 3))` es un error: `(operador e)` es el símbolo `+`, como en la fila
`((car '(+ 2 3)) 2 3)` de la tabla.

**C.** `case` compara con `eqv?`, que distingue bien los caracteres; las cláusulas llevan `#\+` en
lugar de `+`. Es la variante de la fuente en Swift, en la que el operador llega como carácter.

::: solucion 5-1-09
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `valor` tiene un `case` adentro
ni si `operacion-de` usa `case`. Una `valor` que todavía despacha por el símbolo pasa las pruebas
igual; el ejercicio pide la otra.

**Ambigüedades.** Con un operador que no está, `operacion-de` da `#f`, y `valor` falla al aplicar
`#f`; el enunciado no pide un mensaje mejor. El capítulo 10 vuelve sobre los errores del evaluador.

**Otras soluciones.** Los procedimientos se pueden guardar en una tabla de la sección 3.9, como en el
contexto de la tabla de predicciones: `operacion-de` busca con `assq` y devuelve el `cdr` de la fila,
o `#f`. Agregar un operador es agregar una fila de datos, sin tocar el código. Y `operacion-de-caracter`
puede convertir el carácter en el símbolo de un solo carácter, con `string` y `string->symbol`, y
buscarlo con `operacion-de`: así hay una sola tabla.

::: solucion 5-1-09 con-tabla
:::

**Referencias.** `valor` y la barrera son del ejemplo `4-6-valor`; las tablas y `assq`, de la sección
3.9. El evaluador del capítulo 10 usa una tabla de operadores como esta.

## Ejercicio 5-1-10 — Quitar con la prueba como argumento {#ejercicio-5-1-10}

**La tabla.** Las tres pruebas responden preguntas distintas:

| Prueba | Qué pregunta | Con qué datos |
|---|---|---|
| `=` | si dos números valen lo mismo | solo números; `5` y `5.0` son iguales |
| `eq?` | si dos valores son **el mismo** objeto | símbolos; pares, solo si son el mismo par |
| `equal?` | si dos valores se escriben igual | cualquier dato: listas, cadenas, números exactos con exactos |

Dos listas armadas con dos llamadas a `list` son iguales para `equal?` y distintas para `eq?`:
cada `list` arma pares nuevos. Con `(define par …)`, la lista guarda el mismo par, y `eq?` da `#t`.
`eq?` entre dos números, o entre dos cadenas escritas en el programa, depende de la implementación
(sección 3.6), y por eso ninguna fila lo usa. Las dos últimas filas muestran que la prueba no tiene
que ser una igualdad: cualquier función de dos argumentos que devuelva un booleano sirve, y el orden
de sus argumentos (el elemento primero) cambia la pregunta.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(quitado-segun = 5 '(6 2 5 3))` | `(6 2 3)` |
| `(quitado-segun eq? 'te '(mate te cafe te))` | `(mate cafe te)` |
| `(quitado-segun equal? '(a b) '(c (a b) (a b)))` | `(c (a b))` |
| `(quitado-segun = 5 '(5.0 5))` | `(5)` |
| `(quitado-segun equal? 5 '(5.0 5))` | `(5.0)` |
| `(quitado-segun < 5 '(7 9 1 2))` | `(7 9 2)` |

Solo se quita el primero: en la segunda fila, el último `te` queda.

**Los casos** son los de `sin-primero`: la lista vacía da la vacía; si el primer elemento es igual a
`x` **según la prueba**, el resultado es el resto; si no, el primero se vuelve a poner delante del
resto ya sin `x`. La recursión pasa la misma prueba y el mismo `x` en cada llamada.

**Una versión intermedia, sin simplificar.** *The Little Schemer* escribe primero la pregunta por la
vacía y, en el `else`, otro `cond` con las otras dos:

```scheme sin-ejecutar
(define (quitado-segun prueba x l)
  (cond ((null? l) '())
        (else (cond ((prueba (car l) x) (cdr l))
                    (else (cons (car l) (quitado-segun prueba x (cdr l))))))))
```

Es correcta, pero el `cond` de adentro sobra: sus dos preguntas se pueden subir al `cond` de afuera,
porque se hacen solo cuando la lista no es vacía. Así queda la solución, con tres cláusulas.

**Una versión que falla.** Si la llamada recursiva olvida la prueba, `(quitado-segun x (cdr l))`
recibe dos argumentos en lugar de tres, y es un error en cuanto el primer elemento no es el buscado.
Una función que recibe una función tiene que pasarla en cada llamada.

::: solucion 5-1-10
:::

**Ambigüedades.** El orden de los argumentos de la prueba no importa para `=`, `eq?` ni `equal?`,
pero sí para `<`: el enunciado lo fija, el elemento primero, como en `sin-primero`, que pregunta
`(equal? (car l) x)`.

**Otras soluciones.** `prueba` y `x` son los mismos en todas las llamadas: un auxiliar interno los ve
sin recibirlos, y recibe solo la lista que se achica.

::: solucion 5-1-10 con-auxiliar
:::

**Referencias.** `sin-primero` y `pertenece?` son de la sección 3.2, y `sin-todos`, que quita todas
las apariciones, de la 3.5; `eq?`, `eqv?`, `equal?` y `=`, comparadas, de la sección 3.6. La
sección 5.3 currifica `quitado-segun`: recibe la prueba y devuelve la función que quita con ella.

## Ejercicio 5-1-11 — map de dos listas {#ejercicio-5-1-11}

**Ejemplos primero.**

- `(mapeo-2 + '(1 2 3) '(10 20 30))` es `(11 22 33)`: 1 + 10, 2 + 20, 3 + 30.
- `(mapeo-2 cons '(a b) '(1 2))` es `((a . 1) (b . 2))`.
- `(mapeo-2 - '(10 10) '(1 4))` es `(9 6)`: el elemento de `l1` va primero, porque `-` no es
  conmutativa.
- `(mapeo-2 + '() '())` es `()`.

**A. Dos listas que bajan juntas.** Es la plantilla de `mapeo` con dos listas que se recorren a la
vez, como en la sección 3.6. El diseño en cuatro pasos, con `(mapeo-2 + '(1 2 3) '(10 20 30))`:

1. El resultado esperado es `(11 22 33)`.
2. Las dos listas son `1` delante de `(2 3)` y `10` delante de `(20 30)`.
3. Se supone que `(mapeo-2 + '(2 3) '(20 30))` ya responde `(22 33)`.
4. Falta el primero: `(+ 1 10)`, que es 11, delante de `(22 33)`.

Como las listas tienen el mismo largo, basta preguntar si **una** está vacía: la otra también lo
está. Es el contrato del enunciado; con largos distintos, `mapeo-2` daría un error al pedir el `car`
de la más corta.

**B y C.** Ninguna de las dos necesita una recursión propia: la cuenta de cada posición ya es una
primitiva de dos argumentos. `max` da el mayor de dos números y `list-ref` el elemento de una lista
en una posición, así que se pasan por su nombre. Cuando todas las posiciones son 0, `elegidos` da
el primero de cada lista, que con una sola lista es `(map car listas)`, como en el ejercicio
5-1-06.

**D. El predicado como argumento.** El ejercicio 3-6-22 escribió `menores-uno-a-uno?` con `<` fijo.
Se cambia `<` por un parámetro `p`, y el resto de la función queda igual: los mismos tres casos
(las dos vacías, una sola vacía, las dos con elementos). Con `p` = `<` es la función de 3-6-22, y
con `=`, `string=?` o una `lambda` se pregunta otra cosa sin escribir otra recursión.

**Una versión intermedia que falla.** Si se escribe `cumplen-uno-a-uno?` con `mapeo-2` y se olvida
el largo, las listas de largo distinto rompen el contrato de `mapeo-2`: `(mapeo-2 < '(1 2 3) '(5 6))`
pide el `car` de la lista vacía, y da un error en lugar de `#f`. Por eso la solución principal usa
la recursión con sus tres casos.

::: solucion 5-1-11
:::

**Lo que Verificar no ve.** Las pruebas comparan `mapeo-2` con `map` de dos listas, pero no ven si
lo usa: una solución que llama a `map` pasa igual. Tampoco ven si `maximos` y `elegidos` usan
`mapeo-2`.

**Otras soluciones.** Con `lambda` en lugar de `max` y `list-ref`, y `cumplen-uno-a-uno?` con
`mapeo-2` después de comparar los largos: la lista de respuestas de `p` no puede tener ningún `#f`,
y `memq` lo busca. Recorre las listas tres veces (los dos `length` y `mapeo-2`), y aplica `p` a todas
las posiciones aunque la primera ya dé `#f`; la recursión se detiene en la primera que falla.

::: solucion 5-1-11 con-lambda
:::

**Referencias.** `map` con varias listas está en el ejemplo 1-8-map; `menores-uno-a-uno?` y los tres
casos de dos listas, en el ejercicio 3-6-22. `mapeo-2` vuelve en la sección 5.8, escrito junto con
otras funciones de biblioteca.

## Ejercicio 5-1-12 — Estrategias simples de Nim {#ejercicio-5-1-12}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(todas-del-primero (crea-estado 3 5))` | `(jugada 3 1)` |
| `(todas-del-primero (crea-estado 0 4))` | `(jugada 4 2)` |
| `(diferencia-del-mayor (crea-estado 3 5))` | `(jugada 2 2)` |
| `(diferencia-del-mayor (crea-estado 7 2))` | `(jugada 5 1)` |
| `(diferencia-del-mayor (crea-estado 4 4))` | `(jugada 1 1)` |
| `((comparador-de-estados <) (crea-estado 3 7) (crea-estado 1 12))` | `#t` |
| `((comparador-de-estados =) (crea-estado 2 6) (crea-estado 5 3))` | `#t` |

**A. `todas-del-primero`.** Tiene la misma forma que `una-del-primero` del ejemplo: dos casos, según
el primer montón tenga fichas o no. Lo que cambia es la cantidad: en lugar de 1, las fichas que hay
en el montón elegido, que da `fichas-en`. Como la estrategia recibe un estado no terminado, si el
primer montón está vacío el segundo tiene alguna ficha, y la jugada es válida.

**B. `diferencia-del-mayor`, por casos.** Con `a` fichas en el primer montón y `b` en el segundo:

1. si `a` es mayor que `b`, se sacan `a - b` fichas del primero, y quedan `b` y `b`;
2. si `b` es mayor, se sacan `b - a` del segundo;
3. si son iguales, ninguna jugada los deja iguales (habría que sacar 0 fichas, y toda jugada saca
   al menos una). El enunciado elige sacar una ficha del primero: es la jugada que menos cambia el
   juego, y con montones iguales y no vacíos el primero tiene al menos una.

El `let` nombra las dos cantidades para no pedirlas cuatro veces a `fichas-en`.

**Por qué gana.** Quien recibe dos montones iguales, saque lo que saque, los deja distintos: saca
de uno solo. Y quien recibe montones distintos los puede volver a dejar iguales. Si
`diferencia-del-mayor` empieza con montones distintos, después de cada jugada suya los montones
quedan iguales, y después de cada jugada del rival, distintos. El total baja en cada turno, así que
la partida termina, y termina en `(0 . 0)`, que tiene los montones iguales: lo dejó ella, que hizo
la última jugada. Es una inducción sobre el total de fichas. Las pruebas lo comprueban con
`ganadora` contra `una-del-primero` y `todas-del-mayor`; y empezando desde montones iguales, gana
si juega segunda.

**C. Una función que devuelve una función.** `comparador-de-estados` no compara nada: recibe la
comparación y devuelve **otro** procedimiento, el que va a comparar cuando reciba dos estados. Por
eso su cuerpo es una `lambda` de dos parámetros, como `dos-veces` del ejemplo 5-1-dos-veces devuelve
una `lambda` de uno. Esa `lambda` ve a `comparacion`, que quedó fijado en la llamada:

```scheme
(define (total-de-fichas estado) (+ (car estado) (cdr estado)))
(define (comparador-de-estados comparacion)
  (lambda (e1 e2)
    (comparacion (total-de-fichas e1) (total-de-fichas e2))))
(define estado-menor? (comparador-de-estados <))
(estado-menor? (cons 3 7) (cons 1 12))
```

La firma lo muestra: `(numero numero -> booleano) -> (estado estado -> booleano)`. A la izquierda
de la flecha principal hay un procedimiento, y a la derecha, otro.

**Una versión intermedia que falla.** Escribir la comparación con los dos estados como parámetros
de `comparador-de-estados`:

```scheme sin-ejecutar
(define (comparador-de-estados comparacion e1 e2)
  (comparacion (total-de-fichas e1) (total-de-fichas e2)))
```

compara bien, pero no es lo que pide el enunciado: `(comparador-de-estados <)` da un error, porque
faltan dos argumentos, y no hay ningún predicado para nombrar ni para pasar a otra función. Lo que
devuelve `comparador-de-estados` tiene que poder aplicarse después.

::: solucion 5-1-12
:::

**Otras soluciones.** Las estrategias pueden usar otras estrategias. `todas-del-primero` puede
preguntarle a `una-del-primero` qué montón eligió, y `diferencia-del-mayor`, en el caso de los
montones iguales, puede devolver directamente la jugada de `una-del-primero`. El comparador también
se puede escribir con un `define` interno que nombra el predicado y lo devuelve, en lugar de la
`lambda` anónima:

::: solucion 5-1-12 con-una-del-primero
:::

**Referencias.** El juego, la interfaz del estado y las dos estrategias que se usan en las pruebas
están en el ejemplo 5-1-estrategias-de-nim; el estado como par, en la sección 4.1. El ejercicio
5-1-22 juega partidas entre estas estrategias con otra regla para la ganadora, y 5-1-23 agrega el
azar.

## Ejercicio 5-1-13 — El mínimo de una función en un intervalo {#ejercicio-5-1-13}

**Ejemplos primero.**

| Llamada | Valores de `f` | Resultado |
|---|---|---|
| `(entero-del-minimo (lambda (x) (- (* x x) (* 2 x))) 0 4)` | 0, −1, 0, 3, 8 | 1 |
| `(entero-del-minimo abs -5 5)` | 5, 4, …, 0, …, 5 | 0 |
| `(entero-del-minimo - 1 10)` | −1, −2, …, −10 | 10 |
| `(entero-del-minimo (lambda (x) 7) -3 3)` | 7 en todos | −3 |
| `(entero-del-minimo abs 5 5)` | 5 | 5 |

La función es un argumento como cualquier otro: `abs`, `-` o una `lambda`. Con `-`, que con un
argumento da el opuesto, el valor más chico está en el extremo derecho.

**Los casos.** El intervalo $[a, b]$ es un número natural disfrazado: la cantidad de enteros, $b - a + 1$,
baja en uno al pasar a $[a + 1, b]$.

1. Si `a` es igual a `b`, el intervalo tiene un solo entero, y es la respuesta. No hace falta
   aplicar `f`.
2. Si no, se compara `a` con el mejor entero del resto, $[a + 1, b]$.

**El diseño en cuatro pasos**, con $x^2 - 2x$ en $[0, 4]$:

1. El resultado esperado es 1.
2. El intervalo es el 0 seguido de $[1, 4]$.
3. Se supone que `(entero-del-minimo f 1 4)` ya responde: 1, donde $f$ vale −1.
4. Para combinar, se comparan los valores: $f(0) = 0$ no es menor ni igual que $f(1) = -1$, así que
   la respuesta es la del resto, 1.

Así se llenan los dos huecos: el primero es la llamada sobre el resto, `(entero-del-minimo f (+ a 1)
b)`, y el segundo, la comparación de los **valores** de `f`, no de los enteros:
`(<= (f a) (f del-minimo-en-el-resto))`.

**El empate.** Con $f(x) = (x - 2)(x - 5)$ en $[0, 7]$, $f(3)$ y $f(4)$ valen −2. Con `<=`, cuando
`a` empata con el mejor del resto gana `a`, que está antes: la respuesta es 3. El libro de donde
viene el ejercicio usa `<`, y entonces gana el del resto: 4. Las dos versiones encuentran un entero
donde `f` es mínima; el enunciado elige el primero, y eso decide el `<=`.

**Por qué el `let`.** El entero del mínimo en el resto se usa dos veces: para comparar y para
devolverlo. El `let` lo calcula una sola vez. Sin él, la llamada sobre el resto aparece dos veces, y
cada nivel puede duplicar el trabajo: es lo que miden las tablas de abajo, como el ejercicio 3-10-09
lo midió para el mínimo de una lista.

**B. Contar las aplicaciones.** `llamadas-a-f` copia la forma de `entero-del-minimo`, pero en lugar de
buscar, cuenta: con un solo entero, ninguna aplicación; si no, dos en este nivel, `(f a)` y
`(f del-minimo-en-el-resto)`, más las de la llamada sobre el resto. No hace falta `f`, porque la
cantidad no depende de los valores: la recursión baja siempre hasta `a` = `b`.

::: solucion 5-1-13
:::

**Las tablas.**

- La de A y la iterativa aplican `f` $2(n - 1)$ veces, con $n = b - a + 1$: el costo es lineal.
- La versión sin `let` depende de `f`. Si `f` es creciente o constante, la condición es verdadera, la
  segunda cláusula devuelve `a`, y la llamada sobre el resto se hizo una sola vez. Si `f` es
  decreciente, la condición es falsa y la tercera cláusula repite la llamada: cada entero más duplica
  el trabajo, y el costo es exponencial.
- **El mínimo de aplicaciones** es $n$: hay que conocer el valor de `f` en cada entero, porque el
  que quede sin mirar podría ser el del mínimo. Una búsqueda que recuerde el valor del elegido, en
  lugar de volver a calcular `(f elegido)` en cada vuelta, aplica `f` exactamente una vez por entero.
  Es la parte c de CA-5.24, que no pide escribirla; queda como variante para probar.

**Otras soluciones.** La cuenta tiene una fórmula: hay $b - a$ niveles con dos aplicaciones cada uno.

::: solucion 5-1-13 por-formula
:::

La búsqueda de CA-5.24 es iterativa: recorre el intervalo de izquierda a derecha y lleva el mejor
entero visto. Solo lo cambia por uno **estrictamente** menor, así que también se queda con el primero
en un empate. Su cuenta, también iterativa, suma dos por cada vuelta.

::: solucion 5-1-13 iterativa
:::

**Referencias.** El mínimo de una lista con `let` y sin él es el ejercicio 3-10-09; el costo de un
proceso, la sección 3.10. La sección 5.2 lleva esta idea más lejos: el mismo recorrido de un
intervalo, con la operación que combina como argumento.

## Ejercicio 5-1-14 — Funciones crecientes e iguales {#ejercicio-5-1-14}

**Ejemplos primero.**

| Llamada | Valores | Resultado |
|---|---|---|
| `(creciente-en? (lambda (x) (* x x)) 0 5)` | 0, 1, 4, 9, 16, 25 | `#t` |
| `(creciente-en? (lambda (x) (* x x)) -3 3)` | 9, 4, 1, 0, 1, 4, 9 | `#f` |
| `(creciente-en? (lambda (x) (min x 3)) 0 5)` | 0, 1, 2, 3, 3, 3 | `#f` |
| `(creciente-en? abs 7 7)` | 7 | `#t` |
| `(iguales-en? abs (lambda (x) x) '(0 1 2))` | 0, 1, 2 y 0, 1, 2 | `#t` |
| `(iguales-en? abs (lambda (x) x) '(0 -1 2))` | 0, 1, 2 y 0, −1, 2 | `#f` |

La tercera fila muestra que «creciente» es estricto: dos valores iguales seguidos ya no crecen.

**A. Los casos.** Como en el ejercicio 5-1-13, el intervalo baja de $[a, b]$ a $[a + 1, b]$:

1. con un solo entero no hay nada que comparar: `#t`;
2. si no, `f` crece en $[a, b]$ si $f(a) < f(a + 1)$ **y** crece en $[a + 1, b]$.

**El diseño en cuatro pasos**, con el cuadrado en $[0, 3]$:

1. El resultado esperado es `#t`: 0 < 1 < 4 < 9.
2. El intervalo es el 0 seguido de $[1, 3]$.
3. Se supone que `(creciente-en? f 1 3)` ya responde `#t`.
4. Falta el primer escalón: $f(0) = 0 < f(1) = 1$, y las dos cosas juntas dan `#t`.

**Una versión intermedia que falla.** Si el caso base se pone un entero antes, con `(= (+ a 1) b)`,
la recursión se detiene sin comparar el último par. Con
`(lambda (x) (if (= x 9) 0 x))` en $[1, 9]$, que cae justo al final, respondería `#t`. Y con `a`
igual a `b` no se detendría nunca: `a + 1` ya pasó a `b`. Es la prueba «cae en el último entero».

**B.** Es la misma forma, sobre una lista: la lista vacía no tiene puntos donde las funciones
difieran, y una lista no vacía exige que coincidan en el primero y en el resto. La comparación es
`=`, no `equal?`: `(= 1/2 0.5)` es `#t`, mientras que `(equal? 1/2 0.5)` es `#f`, porque uno es
exacto y el otro no.

**C.** `(define (precio-final precio) …)` es una abreviatura de
`(define precio-final (lambda (precio) …))`: las dos formas nombran el mismo tipo de valor, un
procedimiento. `iguales-en?` lo confirma en las siete entradas, que incluyen 0, un negativo y un
racional. Verificar no ve si `precio-final-con-lambda` se escribió con una `lambda` o con la forma
corta: solo compara valores.

::: solucion 5-1-14
:::

**¿Se puede decidir si dos funciones son iguales?** En matemática, dos funciones son iguales si dan el
mismo resultado para **todas** las entradas posibles. `iguales-en?` solo mira una lista finita, y
puede equivocarse: `abs` y la identidad coinciden en `(0 1 2)` y difieren en todos los negativos. Una
función que mirara todos los números no terminaría nunca, porque son infinitos. Tampoco alcanza con
leer el código: decidir si dos procedimientos cualesquiera dan siempre lo mismo es tan imposible como
decidir si un procedimiento termina, uno de los problemas que *Concrete Abstractions* muestra que no
tienen solución (sección 5.2 del libro). Lo que sí se puede es probar en muchos puntos, como hace
Verificar con cada ejercicio del curso: las pruebas dan confianza, no una demostración.

**Otras soluciones.** Con `if` y `cond`, las mismas preguntas en otra forma; y la `lambda` de C,
simplificada: $p + 0{,}21 \cdot p = 1{,}21 \cdot p$.

::: solucion 5-1-14 con-if
:::

La versión de abajo calcula cada valor de `f` una sola vez: la llamada recibe el valor en el entero
actual, que ya se calculó en el paso anterior. La de arriba calcula dos veces cada valor del medio,
una como $f(a + 1)$ y otra como $f(a)$ de la llamada siguiente. Su `iguales-en?` arma las dos listas
de valores con `map` y las compara posición a posición con el `map` de dos listas de la sección 1.8;
solo queda preguntar si todos los resultados son `#t`, que la sección 5.4 escribe como `todos?`.

::: solucion 5-1-14 con-el-valor-anterior
:::

**Referencias.** El recorrido de un intervalo de enteros es el del ejercicio 5-1-13. El ejercicio
5-1-28 usa que una tabla es creciente para buscar en ella mucho más rápido.

## Ejercicio 5-1-30 — Restar uno a cada número {#ejercicio-5-1-30}

**Ejemplos primero.** `(predecesores '(10 1 0))` es `(9 0 -1)`; `(predecesores '())` es `()`; con
racionales, `(predecesores '(1/2))` es `(-1/2)`.

**A. Con recursión.** Es el molde «transformar» de la sección 3.5, el mismo de `sucesores` en el
ejemplo 5-1-de-cuadrados-a-map, con `-` en lugar de `+`:

1. `(predecesores '(10 1 0))` debe dar `(9 0 -1)`.
2. La lista es `10` delante de `(1 0)`.
3. Se supone que `(predecesores '(1 0))` ya responde `(0 -1)`.
4. Falta el primero: `(- 10 1)`, que es 9, delante de `(0 -1)`.

**B. Sin recursión.** Lo único que distingue a `predecesores` de `sucesores` o de `cuadrados` es la
cuenta de cada elemento. Con `mapeo`, se escribe solo esa cuenta, como una `lambda`:
`(lambda (n) (- n 1))`. La recursión la hace `mapeo`.

::: solucion 5-1-30
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: una `predecesores-con-mapeo` que se llama
a sí misma, o que llama a `predecesores`, pasa igual.

**Otras soluciones.** La cuenta con nombre, `predecesor`, como en el ejemplo 2-6-producto-por-sumas.
Con un nombre, la versión sin recursión es `(map predecesor l)` o `(mapeo predecesor l)`, sin
`lambda`.

::: solucion 5-1-30 con-predecesor
:::

**Referencias.** El ejercicio 3-7-10 escribe esta misma función con un proceso iterativo, con el
nombre `decrementados`; el ejercicio 5-1-20 escribe `mapeo` de la misma manera.

## Ejercicio 5-1-31 — Iniciales y siglas de una lista {#ejercicio-5-1-31}

**Ejemplos primero.**

- `(string-ref "tren" 0)` es `#\t`: el carácter de la posición 0.
- `(char-upcase #\t)` es `#\T`, y `(char-upcase #\B)` es `#\B`: una mayúscula queda igual.
- `(list->string '(#\T #\D))` es `"TD"`: una lista de caracteres pasa a ser una cadena.

**A.** La cuenta de cada palabra es su primer carácter, `(string-ref p 0)`. No hay una primitiva de
un argumento que lo haga, así que va una `lambda`: `(map (lambda (p) (string-ref p 0)) palabras)`.
Es `iniciales` del ejercicio 3-7-10, sin la recursión.

**B. Una cadena de pasos.** La sigla sale de tres transformaciones seguidas, cada una sobre el
resultado de la anterior:

1. de la lista de palabras a la de iniciales, con `iniciales`;
2. de cada inicial a su mayúscula, con `(map char-upcase …)`: `char-upcase` ya tiene un argumento,
   y se pasa por su nombre;
3. de la lista de caracteres a una cadena, con `list->string`, que no es un `map`: recibe toda la
   lista.

::: solucion 5-1-31
:::

**Una ambigüedad del enunciado.** La sigla de `("tren" "de" "las" "sierras")` es `"TDLS"`, con las
iniciales de todas las palabras. Muchas siglas reales saltean los artículos y las preposiciones, y
eso pide quitar palabras antes de tomar las iniciales: es `filtrar`, de la sección 5.4. Otra
pregunta es qué pasa con una palabra vacía: el enunciado la excluye, y las pruebas comprueban que
`iniciales` da un error con ella.

**Lo que Verificar no ve.** Las pruebas comparan valores: una versión recursiva, como la del
ejercicio 3-7-10, pasa igual.

**Otras soluciones.** La sigla con un solo `map`: cada palabra da su inicial ya en mayúscula. Recorre
la lista una vez en lugar de dos, y no usa `iniciales`.

::: solucion 5-1-31 un-solo-map
:::

**Referencias.** `char-upcase` está en la sección 1.2, y `string-ref` y `list->string`, en la 1.3; `iniciales`
con recursión, en el ejercicio 3-7-10. Encadenar transformaciones como en `sigla` es componer
funciones, el tema de la sección 5.5.

## Ejercicio 5-1-15 — Anteponer a cada lista y transponer {#ejercicio-5-1-15}

**A. Ejemplos primero.** `(antepuesto-a-cada-una 'a '((b) (c d)))` es `((a b) (a c d))`, y con una
lista de listas vacía, `()`: no hay ninguna lista a la que anteponer. Cada lista se cambia sola,
con `(cons x l)`, así que es un `map` cuya `lambda` ve a `x`, el parámetro de la función.

**B. Dos recorridos.** De `((a . 1) (b . 2) (c . 3))`, la lista de los `car` es `(map car pares)`,
`(a b c)`, y la de los `cdr`, `(map cdr pares)`, `(1 2 3)`. El resultado es el par de las dos.
Scheme escribe el par `((a b c) . (1 2 3))` como `((a b c) 1 2 3)`: un par cuyo `cdr` es una lista
se escribe como una lista más larga (sección 1.3). La vuelta es `map` con dos listas:
`(map cons '(a b c) '(1 2 3))` arma de nuevo los pares.

**C. Una columna por vez.** El enunciado describe la recursión:

1. `((1 2 3) (4 5 6))` debe dar `((1 4) (2 5) (3 6))`.
2. La primera columna es `(map car m)`, `(1 4)`; lo que queda al quitar el primero de cada fila es
   `(map cdr m)`, `((2 3) (5 6))`.
3. Se supone que `(transpuesta '((2 3) (5 6)))` ya responde `((2 5) (3 6))`.
4. Falta poner la primera columna delante: `((1 4) (2 5) (3 6))`.

**¿Cuándo se termina?** Cada paso acorta todas las filas en uno. Cuando la primera fila queda vacía,
todas lo están, porque tienen el mismo largo, y no quedan columnas: el resultado es `()`. La
pregunta es `(null? (car m))`, no `(null? m)`: la cantidad de filas no cambia nunca.

**Una versión intermedia que falla.** Con la pregunta del molde de siempre,

```scheme
(define (transpuesta m)
  (if (null? m)
      '()
      (cons (map car m)
            (transpuesta (map cdr m)))))

(transpuesta '((1 2) (3 4)))
```

`m` nunca se vacía: después de dos pasos es `(() ())`, una lista con dos filas vacías, y
`(map car '(() ()))` pide el `car` de la lista vacía. El resultado es un error, no la matriz.

::: solucion 5-1-15
:::

**Una ambigüedad del enunciado.** ¿Cuál es la transpuesta de una matriz sin filas, `()`? Tendría
que tener tantas filas como columnas tiene `()`, y eso no está definido. Por eso el enunciado pide al
menos una fila. Una matriz de filas vacías, como `(() ())`, sí tiene transpuesta: `()`, sin
columnas.

**Otras soluciones.** `map` con varias listas arma, en cada posición, una lista con los elementos de
esa posición: es exactamente una columna. `(map list '(1 2 3) '(4 5 6))` es `((1 4) (2 5) (3 6))`.
Lo que falta es pasarle a `map` las filas como argumentos separados, y eso hace `apply` (sección
1.5): `(apply map list m)` es `(map list fila-1 fila-2 …)`. Es la transpuesta en una línea. Con una
matriz sin filas daría `(map list)`, sin ninguna lista, que R5RS no admite: otra razón para pedir al
menos una fila.

::: solucion 5-1-15 apply-map-list
:::

**Referencias.** `antepuesto-a-cada-una` con recursión está en el ejercicio 3-6-20 y en el ejemplo
3-10-arbol; `apply` y `map` con varias listas, en las secciones 1.5 y 1.8. La sección 5.2 arma las
combinaciones de una lista con `antepuesto-a-cada-una`, y la 5.6 vuelve a la transpuesta para
multiplicar matrices.

## Ejercicio 5-1-16 — Transacciones con map {#ejercicio-5-1-16}

**Ejemplos primero.**

| Transacción | Movimiento |
|---|---|
| `(transaccion 3 2 120000)` | `(deposito 3 2 120000)` |
| `(transaccion 3 14 -2500)` | `(retiro 3 14 2500)` |
| `(transaccion 12 31 -1/2)` | `(retiro 12 31 1/2)` |

La fecha pasa igual; lo que cambia es dónde está la información del signo: en el monto, o en la
etiqueta del registro.

**A: una transacción.** Un `if` sobre el signo del monto elige el constructor. En un retiro, el monto
se da vuelta con `-`, que con un solo argumento devuelve el opuesto. `movimiento-de` no recorre
nada: trabaja con una sola transacción.

**B: la lista.** Convertir cada elemento de una lista, en el mismo orden, es exactamente lo que hace
`map`: `(map movimiento-de transacciones)`. No hay caso base ni llamada recursiva que escribir,
porque `map` los tiene adentro, como `mapeo` en el ejercicio 5-1-01. Escribir antes la función para
un elemento, y después pasársela a `map`, es la manera de pensar estos ejercicios.

**C: al revés.** Ahora la función para un elemento es tan corta que se escribe en el lugar, con
`lambda`: arma una transacción con la fecha del movimiento y el monto con su signo. La prueba «ida y
vuelta» comprueba que `transacciones-con-signo` deshace lo que hace `retiros-y-depositos`.

**Una versión intermedia que falla.** Si `map` recibe la lista de transacciones en primer lugar, o la
función sin la lista, el error aparece en la primera llamada: `map` recibe primero el procedimiento
y después la lista. Y si `movimiento-de` olvida `-`, el retiro queda con el monto negativo,
`(retiro 3 14 -2500)`, que el formato nuevo no admite.

::: solucion 5-1-16
:::

**La tabla.** Las funciones de la caja no tienen firma a propósito: escribirla es la pregunta.

- `dias-entre` resta dos números: da un número.
- `posterior` devuelve una de las dos transacciones que recibe.
- `misterio-1` combina con `posterior` la primera transacción con la más tardía del resto: devuelve
  la más tardía de toda la caja, una transacción.
- `misterio-2` aplica `transaccion-mes` a cada transacción grande: una lista de meses, de números.
- `misterio-3` parece igual, pero `primera-que-cumple` devuelve **una** transacción, y `map` la
  recorre como si fuera una lista de transacciones: aplica `transaccion-mes` al símbolo
  `transaccion`, que no tiene `cadr`. Es un error.
- `misterio-4` devuelve una `lambda`, un procedimiento; aplicado a una transacción, da un booleano.
- `los-que-cumplen` con el predicado de abril da una lista de transacciones, aunque tenga una sola.

**Lo que Verificar no ve.** Las pruebas comparan los valores: una `retiros-y-depositos` escrita con
recursión las pasa igual. El enunciado pide `map`, y que la recursión quede adentro de `map`.

**Ambigüedades.** Un monto cero no es ni retiro ni depósito, y el enunciado lo excluye; con la
solución, sería un depósito de 0. La fuente compara fechas con una función de calendario, que da los
días reales entre dos fechas; aquí, para no escribir un calendario, cada mes cuenta 30 días.

**Otras soluciones.** Un constructor también es un procedimiento: el `if` puede elegir **cuál**
constructor aplicar, y el monto positivo es `abs` del monto en los dos casos. En
`transacciones-con-signo`, el signo se puede escribir como un factor, 1 o −1.

::: solucion 5-1-16 constructor-elegido
:::

**Referencias.** Los registros y las variantes etiquetadas son de la sección 4.1; los movimientos de
una cuenta, sin fecha, del ejercicio 4-1-38. Las transacciones siguen en la sección 5.2, donde dos
validadores se generalizan con un predicado como parámetro, y en la 5.4, donde se filtran por mes y
por monto con `filtrar`, que reemplaza a `los-que-cumplen`.

## Ejercicio 5-1-17 — Firmas de orden superior {#ejercicio-5-1-17}

**Cómo se deduce una firma.** Se lee el cuerpo y se anota qué se hace con cada parámetro:

1. si un parámetro está en el lugar del operador, es una función, y la cantidad de argumentos que
   recibe allí dice cuántos tipos hay a la izquierda de su flecha;
2. lo que recibe esa función sale de dónde vienen sus argumentos: en `mapeo`, `(f (car l))` dice que
   `f` recibe un elemento de `l`;
3. lo que devuelve sale de dónde va su resultado: en `mapeo`, va como elemento del resultado;
4. donde nada obliga a que dos tipos sean iguales, se usan dos variables distintas.

**Ejemplos primero.** `(mapeo string-length '("sol" "luna"))` recibe una función de cadenas en
números y una lista de cadenas, y devuelve `(3 4)`, una lista de números. `(mapeo abs '(-3 4))` usa
números en los dos lados. Las dos llamadas son correctas: `mapeo` sirve con `a` y `b` iguales o
distintos, y su firma lo dice con dos variables.

**Una versión que dice menos.** Una firma escrita mirando un solo uso, como
`(numero -> numero) (lista-de numero) -> (lista-de numero)`, no es falsa, pero deja afuera la llamada
con `string-length`. Mejorarla es reemplazar cada tipo concreto que el cuerpo no necesita por una
variable. En `menor-segun`, en cambio, `numero` se queda: `<=` compara números, así que la medida
tiene que devolver uno.

::: solucion 5-1-17
:::

**El dominio y el recorrido.** `la-mayor-en-cero` aplica `f` y `g` a 0 solo para elegir; lo que
devuelve es una de ellas, sin aplicar. Su recorrido no son números sino funciones, y por eso
`(la-mayor-en-cero sucesor -)` vale un procedimiento, que todavía se puede aplicar.

**La parte D.** Una firma no fija la cuenta: fija qué entra y qué sale. Por eso hay muchas soluciones
correctas, y Verificar no compara valores sino tipos: que `de-numero-a-booleano` devuelva un booleano,
que `de-numero-a-funcion` devuelva algo que se pueda aplicar a un número y dé un número. La función
de números en listas puede devolver siempre `'()`: la lista vacía es una lista de números. Otras
funciones con las mismas firmas:

::: solucion 5-1-17 otras-funciones
:::

**Lo que Verificar no ve.** En la parte A, la firma se compara como dato: con otras letras, como
`'((x -> y) (lista-de x) -> (lista-de y))`, la respuesta dice lo mismo pero no coincide. Por eso el
enunciado fija el orden de las variables. En la parte D, Verificar prueba unos pocos argumentos: una
función que devuelve un booleano para esos y un número para otros cumpliría las pruebas sin cumplir
la firma.

::: haskell
En Haskell, la firma es parte del programa, y el compilador la comprueba. La de `map` tiene la misma
forma que la de `mapeo`, con las funciones de varios argumentos escritas de a uno (sección 5.3) y
`[a]` en lugar de `(lista-de a)`:

```haskell
map :: (a -> b) -> [a] -> [b]

menorSegun :: Ord n => (a -> n) -> a -> a -> a
menorSegun medida x y = if medida x <= medida y then x else y
```

Si no se escribe la firma, Haskell la deduce, con el mismo razonamiento de esta solución, y elige la
más general: para `map`, con `a` y `b` distintas. En ML, la de `map` se escribe
`('a -> 'b) -> 'a list -> 'b list`.
:::

**Referencias.** La notación de las firmas está en la página de notación, «Firmas», y en la sección
2.4; `dos-veces` y su firma `(a -> a) -> (a -> a)`, en el ejemplo 5-1-dos-veces; las funciones de
varios argumentos que se reciben de a uno, en la sección 5.3.

## Ejercicio 5-1-18 — Funciones que encajan {#ejercicio-5-1-18}

**Cómo se lee una expresión de afuera hacia adentro.** Cada par de paréntesis es una aplicación, y
el operador tiene que valer un procedimiento. Así, en `((g) 1)`:

1. el de afuera aplica `(g)` a 1: `(g)` tiene que ser una función de un argumento;
2. el de adentro aplica `g` a nada: `g` no recibe argumentos;
3. y `(g)`, aplicada a 1, da 3.

Es la respuesta de la pregunta de la parte A: `g` recibe cero argumentos y devuelve una función.

**A.** Cualquier función que en 1 valga 3 sirve: `(lambda (x) (+ x 2))`, `(lambda (x) (* 3 x))`,
`(lambda (x) 3)`. Una versión que falla es `(define (g) 3)`: entonces `(g)` vale 3, y `((g) 1)`
intenta aplicar un número.

**B. Las cinco expresiones, una por una.**

| Expresión | Qué pide |
|---|---|
| `f` | nada: un nombre definido ya tiene valor |
| `(f)` | que `f` acepte cero argumentos |
| `(f 3)` | que `f` acepte un argumento |
| `((f))` | que `(f)` sea un procedimiento que acepte cero argumentos |
| `(((f)) 3)` | que `((f))` sea un procedimiento que acepte un argumento |

La segunda fila y la tercera ya chocan con un `define` común: una función con un parámetro no acepta
cero argumentos, y una sin parámetros no acepta uno. La salida es la aridad variable de la sección
1.5: `(lambda argumentos …)` recibe cualquier cantidad, como una lista. Y para que `(f)` y `((f))`
sean procedimientos que aceptan cero y un argumento, lo más simple es que `(f)` devuelva al mismo
`f`.

Con la solución, `f` y `(f)` valen el procedimiento `f`, `((f))` también, y `(f 3)` y `(((f)) 3)`
valen 3: sin argumentos, `f` se devuelve a sí misma, y con uno, lo devuelve.

**C.** Se resuelve de adentro hacia afuera. `(uno uno)` es `eco`: `uno` devuelve `eco` sea cual sea
su argumento. En `((dos dos) dos)`, `(dos dos)` es algo que aplicado a `dos` da `eco`: `uno` lo
hace, así que `dos` puede devolver `uno`. En `(((tres) tres) tres)`, `(tres)` es algo que, aplicado
dos veces, da `eco`: es `dos`.

::: solucion 5-1-18
:::

**D. Completar paréntesis.** Se cuentan las funciones y sus argumentos: `dos-veces` recibe una
función y devuelve otra, y esa recibe el número. En `dos-veces dos-veces sumador 3 1`, `sumador`
recibe 3 y da la función que suma 3; `(dos-veces dos-veces)` es la que aplica cuatro veces lo que
recibe; y el 1 es el número de partida. Agrupar mal da un error: en `((dos-veces dos-veces) sumador)`,
lo que se aplica cuatro veces es `sumador`, que devuelve una función: la segunda aplicación recibe
esa función como `n`, y la suma `(+ n m)` da un error en cuanto se la calcula.

**Otras soluciones.** En la parte A, una función constante; en la B, un `f` que se devuelve siempre
a sí mismo, de modo que las cinco expresiones valen el procedimiento `f`; en la C, procedimientos
que arman sus funciones con `lambda`. La fuente original de la parte B pide un `f` distinto para
cada expresión: `3` sirve para la primera, `(lambda () 3)` para la segunda, y así; con uno solo,
como aquí, hace falta la aridad variable.

::: solucion 5-1-18 con-lambdas
:::

**Lo que Verificar no ve.** En la parte B, Verificar comprueba que cada expresión tenga un valor, no
cuál. En la D, compara el valor: escribir `2` en la primera fila da ✓, aunque no usa las palabras
dadas.

**Referencias.** `dos-veces` y `cuatro-veces` están en el ejemplo 5-1-dos-veces; `sumador`, en el
ejemplo 1-7-sumador; la aridad variable, en el ejemplo 1-5-aridad-variable. Recibir los argumentos
de a uno, como `sumador`, es la currificación de la sección 5.3.

## Ejercicio 5-1-19 — Qué hacer con el resultado {#ejercicio-5-1-19}

**Ejemplos primero.**

- `(car-y-cdr '(a b c) list)` es `(list 'a '(b c))`, es decir `(a (b c))`.
- `(car-y-cdr '(a b c) cons)` es `(cons 'a '(b c))`: la misma lista de partida.
- `(car-y-cdr '(a b c a d) memv)` es `(memv 'a '(b c a d))`: busca el primero en el resto, y da
  `(a d)`.
- `(division-entera 17 5 list (lambda (x) 'no))` es `(list 3 2)`: 17 es 3 veces 5, y sobran 2.
- `(division-entera 9 0 list (lambda (x) (list 'sin-cociente x)))` no divide: entrega el 9 a
  `fracaso`, y da `(sin-cociente 9)`.

**Una función que no decide qué hacer.** Las tres funciones calculan algo y, en lugar de devolverlo,
se lo entregan a un procedimiento que llega como argumento. Quien llama decide qué se hace con el
resultado: armar una lista, sumar, buscar, seguir con otra cuenta. Lo que la función devuelve es lo
que devuelva ese procedimiento.

**Los casos.** `car-y-cdr` no tiene casos: una sola aplicación. `division-entera` y `reciproco` tienen
dos, el divisor o el número que es 0 y el que no, y cada caso llama a uno de los dos procedimientos.
Al otro no lo llama nunca: por eso un `fracaso` que daría un error no molesta cuando la división se
puede hacer.

**Una versión intermedia que falla.** Una `division-entera` que devuelve la lista y deja que quien
llama la desarme,

```scheme sin-ejecutar
(define (division-entera x y)
  (if (= y 0)
      'por-cero
      (list (quotient x y) (remainder x y))))
```

obliga a quien llama a preguntar otra vez si salió bien (¿es una lista o el símbolo `por-cero`?)
antes de usar el resultado. Con dos procedimientos, la pregunta se hace una vez, adentro, y cada
camino recibe solo lo que le sirve: el éxito, dos números; el fracaso, el dividendo.

::: solucion 5-1-19
:::

**El resto.** `remainder` da el resto con el signo del dividendo, de modo que siempre vale
$x = q \cdot y + r$: con $-7$ y $2$, el cociente es $-3$ y el resto $-1$. La versión del libro de
Dybvig lo calcula a partir del cociente, con un `let`:

::: solucion 5-1-19 con-let
:::

**Las firmas.** El receptor de `car-y-cdr` recibe un `a` y un `b`, los tipos del `car` y del `cdr`, y
lo que devuelve es lo que devuelve `car-y-cdr`: `(par-de a b) (a b -> c) -> c`. El `fracaso` de
`reciproco` no recibe nada, y se escribe `(-> a)`. Los dos caminos de una función tienen que devolver
el mismo tipo, `a`, porque cualquiera de los dos puede ser el resultado.

**La idea vuelve más adelante.** El procedimiento que recibe el resultado es la base de una forma de
programar que la Parte IV estudia a fondo. Antes, en la sección 5.8, el ejercicio 5-8-19 usa un
receptor de dos listas para separar una lista en dos de una sola pasada.

**Referencias.** Las funciones como argumento están en el ejemplo 5-1-funciones-como-datos;
`quotient` y `remainder`, en la sección 1.2. Los tres ejemplos salen de la sección 3.4 de *The Scheme
Programming Language*, de Dybvig.

## Ejercicio 5-1-20 — map con recursión de cola {#ejercicio-5-1-20}

**Ejemplos primero.** `(mapeo-invertido-sobre - '(1 2 3) '(0))` es `(-3 -2 -1 0)`: los opuestos de
1, 2 y 3, al revés, delante del 0. Con `hechos` vacío, el resultado es `(-3 -2 -1)`, y `reverse` lo
pone en orden: `(-1 -2 -3)`.

**El acumulador.** Es el esquema de `iniciales-invertidas-sobre` del ejercicio 3-7-10, con la cuenta
de cada elemento como parámetro `f` en lugar de `string-ref`. La traza de
`(mapeo-de-cola - '(1 2 3))`:

```scheme sin-ejecutar
(mapeo-de-cola - '(1 2 3))
(reverse (mapeo-invertido-sobre - '(1 2 3) '()))
(reverse (mapeo-invertido-sobre - '(2 3) '(-1)))
(reverse (mapeo-invertido-sobre - '(3) '(-2 -1)))
(reverse (mapeo-invertido-sobre - '() '(-3 -2 -1)))
(reverse '(-3 -2 -1))
(-1 -2 -3)
```

Cada línea tiene el mismo tamaño: no queda ningún `cons` esperando, porque el valor de cada
elemento entra al acumulador en el momento. Es lo que el invariante asegura: en cada llamada, lo
que falta mapear (`l`) más lo ya hecho (`hechos`, al revés) es todo el resultado.

**Una versión intermedia que falla.** Sin la vuelta final,

```scheme
(define (mapeo-invertido-sobre f l hechos)
  (if (null? l)
      hechos
      (mapeo-invertido-sobre f (cdr l) (cons (f (car l)) hechos))))

(define (mapeo-de-cola f l)
  (mapeo-invertido-sobre f l '()))

(mapeo-de-cola - '(1 2 3))
```

da `(-3 -2 -1)`: `cons` solo agrega adelante, así que el último elemento mapeado queda primero.

::: solucion 5-1-20
:::

**Contar pasos.** Con una lista de $n$ elementos:

| | `mapeo` (5-1-01) | `mapeo-de-cola` |
|---|---|---|
| aplicaciones de `f` | $n$ | $n$ |
| llamadas recursivas | $n + 1$ | $n + 1$, más las de `reverse` |
| `cons` | $n$ | $2n$: $n$ al acumulador y $n$ en `reverse` |
| espacio pendiente | crece hasta $n$ `cons` | constante |

La versión de cola hace el doble de `cons` y recorre dos veces, pero el proceso no crece: es
$\Theta(n)$ en tiempo como `mapeo`, y no deja nada pendiente. Es el mismo intercambio que la sección
3.7 vio con `invertida`.

**Lo que Verificar no ve.** Las pruebas comparan valores, también con una lista de cien mil
elementos. No ven si la llamada está en cola: Hoot y Racket admiten una recursión de un millón de
niveles sin cola, así que `mapeo` de 5-1-01 también pasa la prueba larga. Tampoco ven si
`mapeo-de-cola` usa `mapeo-invertido-sobre`. Que el proceso sea iterativo se revisa leyendo el
código: la llamada recursiva tiene que ser lo último que se evalúa.

**Otras soluciones.** El acumulador dentro de `mapeo-de-cola`, como un `let` con nombre, que ve a
`f` sin recibirla, y la vuelta con `invertida-sobre` de la sección 3.7 en lugar de `reverse`.

::: solucion 5-1-20 con-let-nombrado
:::

**Referencias.** El invariante y la vuelta final están en el ejercicio 3-7-10 y en el ejemplo
3-7-al-reves; contar pasos, en la sección 3.10. La sección 5.6 escribe `plegar-izquierda`, que es
este mismo acumulador con la cuenta de combinar como parámetro.

## Ejercicio 5-1-21 — Trayectorias como funciones del tiempo {#ejercicio-5-1-21}

**La idea.** Un registro guarda valores, y una función es un valor: la pelota no guarda **una**
posición sino la regla para calcularla en cualquier instante. `(pelota-trayectoria roja)` devuelve
esa regla, y `((pelota-trayectoria roja) 4)` la aplica: `(20 . 12)`. Los dobles paréntesis son los
mismos de `((dos-veces sucesor) 5)` en la sección.

**A. Ejemplos primero.** Desde `(20 . 0)` con velocidad 3:

| Instante | Posición |
|---|---|
| 0 | `(20 . 0)` |
| 1 | `(20 . 3)` |
| 5 | `(20 . 15)` |

x no cambia, e y es la de partida más velocidad por tiempo. El generador tiene la forma de
`trayectoria-horizontal`, con la cuenta en la otra coordenada: recibe los datos y devuelve una
`lambda` del instante, que los recuerda. La firma lo dice: `numero numero numero -> (natural ->
posicion)`, una flecha adentro del resultado.

**Una versión intermedia que falla.** Si el generador recibiera también el instante,

```scheme sin-ejecutar
(define (trayectoria-vertical x y velocidad t)
  (cons x (+ y (* velocidad t))))
```

devolvería una posición, no una trayectoria: no se la podría guardar en una pelota, que necesita la
regla entera, ni pasar a `posiciones`. Las pruebas aplican el resultado a un instante,
`((trayectoria-vertical 20 0 3) 5)`, y esta versión falla porque le faltan argumentos.

**B. Los casos.** Se recorren los instantes de 0 a `n`: si el instante pasó de `n`, la lista vacía; si
no, la posición en ese instante delante de las siguientes. Un `let` con nombre lleva el instante,
como los recorridos de intervalos de 5-1-13 y 5-1-14. La trayectoria es una función cualquiera, así
que `posiciones` sirve también para la de una pelota o para una `lambda`.

**C. Zigzag y espiral.** El zigzag pregunta si el instante es par. La espiral elige la dirección con el
resto de dividir t por 4, y se aleja `velocidad · t`. Con velocidad 1 desde el origen:

| t | Resto | Dirección | Posición |
|---|---|---|---|
| 0 | 0 | derecha | `(0 . 0)` |
| 1 | 1 | arriba | `(0 . 1)` |
| 2 | 2 | izquierda | `(-2 . 0)` |
| 3 | 3 | abajo | `(0 . -3)` |
| 4 | 0 | derecha | `(4 . 0)` |
| 5 | 1 | arriba | `(0 . 5)` |

Unidos en orden, los puntos dan vueltas alrededor del origen, cada vez más lejos. `case` elige entre
los cuatro restos: es un número chico y exacto, y `case` lo compara con `eqv?`. Una espiral de
verdad giraría de a poco, con senos y cosenos, pero sus coordenadas serían inexactas; esta se queda en
los ejes para que las posiciones sean exactas.

**D. Una lista de funciones.** `generadores` se escribe con `list`, no con una cita:
`'(trayectoria-horizontal …)` sería una lista de símbolos, que no se pueden aplicar, como
`'(cuadrado cubo)` en el ejemplo 5-1-funciones-como-datos. `pelotas-desde` recorre a la vez los
nombres y los generadores con el `map` de dos listas de la sección 1.8, y aplica cada generador a
los mismos datos.

**E. Una función que devuelve una función.** `(ubicador 10)` es «la pregunta "¿dónde estás en el
instante 10?"», lista para hacérsela a cualquier pelota. Como recibe un solo argumento, una pelota,
se la puede pasar a `map`: `(map (ubicador 10) pelotas)`. Escribir `(map ubicador pelotas)` sería un
error: aplicaría `ubicador` a cada pelota como si fuera un instante.

::: solucion 5-1-21
:::

**Lo que Verificar no ve.** Las pruebas aplican las trayectorias a instantes y comparan posiciones; no
miran si `posiciones-en` usa `ubicador`, como pide el enunciado.

**Otras soluciones.** `posiciones` puede armar primero la lista de los instantes y pasarle la
trayectoria a `map` tal cual, porque es una función de un argumento. El zigzag suma la velocidad
`(modulo t 2)` veces: cero en los pares, una en los impares. La espiral toma la dirección de una lista
de cuatro pares `(dx . dy)`, con `list-ref`: los datos reemplazan al `case`. Y `pelotas-desde` aplica
primero todos los generadores y después arma las pelotas con `(map crea-pelota nombres
trayectorias)`: `crea-pelota` recibe dos argumentos, y el `map` de dos listas se los da.

::: solucion 5-1-21 con-lista-de-instantes
:::

**Referencias.** Los registros son de la sección 4.1; guardar funciones en una lista, del ejemplo
5-1-funciones-como-datos; el `map` de dos listas, del ejemplo 1-8-map. La sección 5.3 estudia las
funciones que devuelven funciones, como `ubicador`, y la técnica de fijar un argumento.

## Ejercicio 5-1-22 — La partida con estrategias como parámetros {#ejercicio-5-1-22}

**Ejemplos primero.** Desde `(3 . 5)`, con `una-del-primero` primero y `todas-del-mayor` segunda, la
partida pasa por `(3 . 5)`, `(2 . 5)`, `(2 . 0)`, `(1 . 0)` y `(0 . 0)`: cuatro jugadas, y la última
la hace la segunda.

| Llamada | Valor |
|---|---|
| `(ganadora-si-gana-la-ultima 2)` | `2` |
| `(ganadora-si-pierde-la-ultima 2)` | `1` |
| `(partida (crea-estado 3 5) una-del-primero todas-del-mayor ganadora-si-gana-la-ultima)` | `(resultado ((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)) 2)` |
| la misma, con `ganadora-si-pierde-la-ultima` | `(resultado ((3 . 5) (2 . 5) (2 . 0) (1 . 0) (0 . 0)) 1)` |

**El diseño: la regla como función.** La variante de CA-6.3 se podía pedir de dos maneras: con un
booleano, «¿gana quien saca la última?», o con una función que decide la ganadora. El booleano
obliga a `partida` a conocer las dos variantes y a elegir con un `if`, y con una tercera regla
habría que volver a abrir `partida`. Con la función, `partida` no sabe ninguna regla: le
pregunta a la que recibe, igual que no sabe ninguna estrategia y les pregunta a las que recibe. Es
la idea de la sección: lo que cambia de una llamada a otra se pasa como argumento, aunque sea una
función. Por eso las pruebas pasan también reglas escritas con `lambda`.

**A. La regla al revés.** Si la última jugada la hizo la 1, gana la 2, y al revés. Las dos cuentas
caben en una: `(- 3 ultima)`. Un `if` también sirve; la resta aprovecha que los números son 1 y 2.

**B. `partida`.** La lista de estados ya la arma `estados-de-la-partida`, que pasa las dos
estrategias de turno en turno. Falta saber quién hizo la última jugada: la lista tiene un estado
más que jugadas, y si la cantidad de jugadas es impar, la última la hizo la primera, como en
`ganadora` del ejemplo. Ese número va a la regla, y su respuesta, al registro. El `let` nombra la
lista para no armarla dos veces.

**C. El torneo, con dos `map`.** Para una estrategia `primera`, su fila es la lista de las
ganadoras contra cada estrategia de la lista: un `map` sobre `estrategias` con una `lambda` que
recibe la `segunda`. Y la tabla entera es esa fila para cada `primera`: otro `map` afuera. La
`lambda` de adentro ve a `primera`, que es el parámetro de la de afuera, y también a `estado` y a
`regla`, que son parámetros de `ganadoras-del-torneo`. Con dos estrategias desde `(2 . 7)`:

| empieza \ segunda | `una-del-primero` | `todas-del-mayor` |
|---|---|---|
| `una-del-primero` | 1 | 1 |
| `todas-del-mayor` | 1 | 2 |

**Una versión intermedia que falla.** Si el `map` de adentro recorre `estrategias` pero la `lambda`
no recibe la segunda,

```scheme sin-ejecutar
(map (lambda (primera)
       (map (lambda (segunda)
              (resultado-ganadora (partida estado primera primera regla)))
            estrategias))
     estrategias)
```

cada fila repite la partida de la estrategia contra sí misma: la tabla tiene la forma correcta y
los valores equivocados. Las pruebas con cuatro estrategias lo encuentran.

::: solucion 5-1-22
:::

**El torneo con las dos reglas.** Con las cuatro estrategias de las pruebas (`una-del-primero`,
`todas-del-mayor`, y `todas-del-primero` y `diferencia-del-mayor` del ejercicio 5-1-12), la tabla
de la regla al revés es exactamente la otra con cada 1 cambiado por 2 y cada 2 por 1: las
estrategias juegan igual con cualquier regla, porque no la conocen. Una estrategia pensada para la
variante tendría que mirar otras cosas: por ejemplo, con montones `(1 . 3)` y la regla al revés,
conviene sacar las tres del segundo y dejarle al rival la última ficha.

**Lo que hay que cambiar (CA-6.3).** En el programa del ejemplo, la regla está escrita adentro de
`ganadora`, y es lo único que cambia. Ni el estado, ni las jugadas, ni la partida saben quién gana:
la tabla de clasificar lo recorre definición por definición. En el programa del libro, con lectura y
escritura, el cambio está en el mensaje que anuncia la ganadora; aquí es una función que se pasa.

**Otras soluciones.** `partida` se puede escribir sin `estados-de-la-partida` ni `length`: la
recursión lleva el número de quien juega, que cambia en cada turno junto con las estrategias. Al
llegar al estado terminado le tocaría jugar a `quien`, así que la última jugada la hizo la otra,
`(- 3 quien)`. Cada llamada arma el resultado del resto y le agrega su estado adelante. El torneo
nombra con un `define` interno la ganadora de una partida:

::: solucion 5-1-22 con-turno
:::

**Referencias.** La partida y `ganadora` están en el ejemplo 5-1-estrategias-de-nim; las
estrategias de las pruebas, en el ejercicio 5-1-12. El ejercicio 5-1-23 cambia el tipo de las
estrategias para que puedan usar azar, y 5-1-27 agrega una persona que juega desde una lista de
jugadas. La sección 5.3 vuelve sobre funciones que, como la regla, se pasan para que una función
general haga un trabajo particular.

## Ejercicio 5-1-23 — Estrategias al azar {#ejercicio-5-1-23}

**Ejemplos primero.** `(aleatorio 7 2)` es `(0 . 134456)`: salió 0, y la semilla siguiente es
134456. Con la solución de abajo:

| Llamada | Valor |
|---|---|
| `(una-al-azar (crea-estado 3 5) 7)` | `((jugada 1 1) . 134456)` |
| `(una-al-azar (crea-estado 0 4) 7)` | `((jugada 1 2) . 7)` |
| `(jugada-al-azar (crea-estado 3 5) 7)` | `((jugada 3 1) . 112335152)` |
| `((con-semilla todas-del-mayor) (crea-estado 3 5) 42)` | `((jugada 5 2) . 42)` |
| `(estados-de-la-partida-con-azar (crea-estado 3 5) jugada-al-azar jugada-al-azar 7)` | `((3 . 5) (0 . 5) (0 . 1) (0 . 0))` |

Otra solución correcta puede dar otras jugadas con la misma semilla: depende de cuántas veces llama
a `aleatorio` y con qué `n`. Por eso Verificar no compara jugadas sueltas, sino propiedades de
muchas: que todas sean válidas, que aparezcan las que tienen que aparecer y, en la mezcla, que cada
estrategia juegue una cantidad razonable de veces.

**Por qué la semilla entra y sale.** Una función pura da siempre lo mismo con los mismos
argumentos; si la estrategia recibiera solo el estado, elegiría siempre la misma jugada. El azar
puro consiste en recibir la semilla y devolver la siguiente, para que quien llama la pase a la
llamada de después. Eso cambia el tipo de las estrategias, de `estado -> jugada` a
`estado natural -> (par-de jugada natural)`, y obliga a cambiar la partida.

**A. `una-al-azar`, por casos.**

1. Si el primer montón está vacío, no hay nada que elegir: una ficha del segundo, y la semilla
   vuelve sin usar.
2. Si el segundo está vacío, una del primero.
3. Si los dos tienen fichas, `(aleatorio semilla 2)` da 0 o 1, y el montón es ese número más 1.
   La semilla que se devuelve es la de la tirada.

**B. `jugada-al-azar`.** Primero el montón, y para eso ya está `una-al-azar`: se le pide una jugada
y se mira su montón. Después la cantidad, entre 1 y las fichas de ese montón: `(aleatorio s n)` da
de 0 a `n - 1`, y se le suma 1. La tirada de la cantidad usa la semilla que devolvió la primera
elección, no la original: con la original, las dos tiradas no serían independientes. El `let*`
nombra cada paso, en orden, porque cada uno usa el anterior.

**Una versión intermedia que falla.** Elegir el montón con `(aleatorio semilla 2)` sin mirar si
tiene fichas:

```scheme sin-ejecutar
(define (jugada-al-azar estado semilla)
  (let* ((t1 (aleatorio semilla 2))
         (monton (+ 1 (car t1)))
         (t2 (aleatorio (cdr t1) (fichas-en estado monton))))
    (cons (crea-jugada (+ 1 (car t2)) monton) (cdr t2))))
```

Desde `(0 . 6)`, la mitad de las veces elige el primer montón, y `(aleatorio s 0)` divide por cero:
un error, no una jugada. Si el error no apareciera, sería peor: una jugada que saca fichas de un
montón vacío deja un estado con fichas negativas. Las pruebas usan estados con un montón vacío.

**C. Una función que devuelve una estrategia.** `mezcla-al-azar` no juega: devuelve una `lambda` de
dos parámetros, el estado y la semilla, que es la estrategia con azar. Esa `lambda` tira una moneda
con `(aleatorio semilla 2)` y aplica `e1` o `e2` al estado; las dos quedaron fijadas en la llamada a
`mezcla-al-azar`. Como `e1` y `e2` son estrategias simples, no usan la semilla, y la que se devuelve
es la de la moneda.

**D. Dos tipos de estrategia en una partida.** `con-semilla` convierte una estrategia simple en una
con azar que no lo usa: una `lambda` que juega lo mismo y devuelve la semilla tal como llegó. Con
ella, la partida con azar sirve para cualquier combinación, y desde `(3 . 5)`, con
`(con-semilla una-del-primero)` y `(con-semilla todas-del-mayor)`, repite la partida del ejemplo.

La partida es la del ejemplo con un parámetro más. En cada turno, la estrategia que juega devuelve
un par: su `car` es la jugada, que da el estado siguiente, y su `cdr` es la semilla para la llamada
recursiva, en la que las dos estrategias cambian de lugar. La semilla pasa así de una estrategia a
la otra: hay una sola secuencia de números al azar para toda la partida.

::: solucion 5-1-23
:::

**Lo que Verificar no ve.** Que la elección sea pareja. Una `jugada-al-azar` que eligiera casi
siempre el primer montón pasaría las pruebas si alguna vez elige el segundo. La de la solución no
es pareja entre jugadas: desde `(1 . 9)`, sacar la única ficha del primero sale la mitad de las
veces, y cada una de las nueve del segundo, una vez de cada dieciocho. Si se quiere que todas las
jugadas válidas tengan la misma probabilidad, hay que elegir entre todas a la vez, como en la
alternativa.

**Otras soluciones.** Hay $a + b$ jugadas válidas; se numeran de 0 a $a + b - 1$ y se tira una sola
vez: los números menores que $a$ sacan $k + 1$ fichas del primero, y los demás, $k - a + 1$ del
segundo. `una-al-azar` también se puede escribir sin casos: se tira la moneda, y si cae en un montón
vacío se vuelve a tirar con la semilla nueva. Como el estado no está terminado, algún montón tiene
fichas, y la moneda cae de ese lado a las pocas tiradas; pero el código no lo garantiza por su
forma, como la recursión sobre una lista más corta: lo garantiza el generador. La mezcla elige con
un número de 0 a 9.

::: solucion 5-1-23 todas-las-jugadas
:::

**Referencias.** Las estrategias simples y la partida están en el ejemplo 5-1-estrategias-de-nim;
`aleatorio`, en la biblioteca del curso (sección 1.9). El ejercicio 5-1-26 usa la misma idea, la
semilla que entra y sale, para repetir un experimento al azar, y 5-1-27 la usa con una lista de
jugadas en lugar de una semilla.

## Ejercicio 5-1-24 — Fracción continua {#ejercicio-5-1-24}

**Ejemplos primero.** Con todos los $N_i$ y $D_i$ iguales a 1:

| k | Fracción | Valor |
|---|---|---|
| 1 | $1/1$ | 1 |
| 2 | $1/(1 + 1/1)$ | 1/2 |
| 3 | $1/(1 + 1/2)$ | 2/3 |
| 5 | | 5/8 |
| 10 | | 55/89 |

Cada fracción con $k$ términos es 1 sobre 1 más la de $k - 1$: por eso aparecen los cocientes de
números de Fibonacci seguidos, como en el ejercicio 3-7-27. Con `(lambda (i) 1)` el resultado es
exacto; con `(lambda (i) 1.0)`, inexacto, y se acerca a $1/\varphi = 0{,}6180339887…$

**A. La recursión.** La fracción entera no se puede escribir como «el primer término combinado con la
fracción de los demás» con los mismos argumentos: lo que sigue a $D_1 +$ es otra fracción continua,
pero **que empieza en el término 2**. Por eso la auxiliar recibe el índice $i$ donde empieza:

1. si $i$ pasó de $k$, no quedan términos: 0, para que el último quede $N_k / (D_k + 0)$;
2. si no, $N_i / (D_i + \text{la fracción desde } i + 1)$.

La auxiliar se define adentro de `fraccion-continua`, y así ve `n`, `d` y `k` sin recibirlos.

**El diseño en cuatro pasos**, con $N_i = i$ y $D_i = 1$, desde $i = 2$ con $k = 3$:

1. El resultado esperado es $2/(1 + 3/1) = 1/2$.
2. El término 2 seguido de la fracción desde el 3.
3. Se supone que la fracción desde el 3 ya responde: $3/(1 + 0) = 3$.
4. Para combinar: $2/(1 + 3) = 1/2$.

Al volver, la división queda pendiente: es un proceso recursivo, como el factorial.

**B. De abajo hacia arriba.** El último término no depende de nada: $N_k / D_k$. Con él se calcula
el anterior, $N_{k-1} / (D_{k-1} + \text{lo calculado})$, y así hasta el 1. El acumulador empieza en
0 y el índice baja de $k$ a 0. El invariante: el acumulador es la fracción que empieza en el término
$i + 1$.

**Una versión intermedia que falla.** Si el índice sube de 1 a $k$, como en tantos ciclos,

```scheme sin-ejecutar
(define (fraccion-continua-iterativa n d k)
  (let hacia-abajo ((i 1) (resultado 0))
    (if (> i k)
        resultado
        (hacia-abajo (+ i 1) (/ (n i) (+ (d i) resultado))))))
```

con $N_i = D_i = 1$ da lo mismo, porque todos los términos son iguales, pero con $D_i = i$ y $k = 3$
calcula $1/(3 + 1/(2 + 1/1)) = 3/10$ en lugar de $7/10$: arma la fracción al revés, con el término 1
abajo de todo. La prueba «denominadores i, de abajo hacia arriba» lo detecta.

**C.** El patrón de los denominadores depende del resto de dividir por 3: en $i = 2, 5, 8, \dots$ vale
$2, 4, 6, \dots$, que es $2(i + 1)/3$. Con cinco términos,
$e \approx 2 + 23/32 = 87/32 = 2{,}71875$; con quince, el error es menor que $10^{-9}$.

::: solucion 5-1-24
:::

**¿Cuántos términos para cuatro decimales?** Es la pregunta de SICP 1.37. Con $k = 9$ la fracción vale
$34/55 \approx 0{,}61818$, y el error es $1{,}5 \cdot 10^{-4}$; con $k = 10$, $55/89 \approx 0{,}61798$,
y el error ya es menor que $10^{-4}$. Con racionales exactos se ve qué fracción es; con 1.0, el número
que la aproxima.

**Lo que Verificar no ve.** Las pruebas comparan valores: no distinguen un proceso recursivo de uno
iterativo. Lo que los distingue es la forma de la llamada: en A queda la división pendiente; en B la
llamada es lo último que se hace, y es de cola (sección 3.7).

**Otras soluciones.** La recursiva con un `let` con nombre en lugar de la definición interna (sigue
siendo recursiva: la llamada no está en posición de cola), la iterativa con una auxiliar de dos
parámetros, y otra forma de escribir los denominadores de Euler: $i + 1$ es múltiplo de 3, y el
denominador es el doble del cociente.

::: solucion 5-1-24 con-let-con-nombre
:::

**De dónde viene.** El ejercicio es el 1.37 de *Structure and Interpretation of Computer Programs*,
que la guía de Córdoba (UCO) pide en Scheme y que el MIT dejaba como optativo en sus problemas de 1997
(FT97-PS2): el capítulo 3 lo dejó para aquí porque las fracciones continuas necesitan recibir $N$ y
$D$ como funciones. La de Euler es el ejercicio 1.38 del mismo libro.

**Referencias.** La razón áurea y los cocientes de Fibonacci están en el ejercicio 3-7-27; los
procesos recursivos e iterativos, en la sección 3.7. El ejercicio 5-1-25 busca el límite de una
sucesión recibiendo su término general como función.

## Ejercicio 5-1-25 — El límite de una sucesión {#ejercicio-5-1-25}

**Ejemplos primero.** Con $a_n = 1/n$ y tolerancia 1/100:

| n | $a_n$ | $a_{n+1}$ | Distancia | ¿Menor que 1/100? |
|---|---|---|---|---|
| 1 | 1 | 1/2 | 1/2 | no |
| 2 | 1/2 | 1/3 | 1/6 | no |
| … | | | | |
| 9 | 1/9 | 1/10 | 1/90 | no |
| 10 | 1/10 | 1/11 | 1/110 | sí |

La respuesta es $a_{11} = 1/11$. Con términos exactos, el resultado es exacto. Una sucesión constante
se detiene enseguida: sus dos primeros términos distan 0.

**Lo que cambia y lo que no.** Comparado con `e-desde` del ejercicio 3-7-28, el ciclo es el mismo; lo
único propio de $e$ era el término. Ahora el término llega como argumento, `termino`, y el ciclo
sirve para cualquier sucesión: es la misma abstracción que llevó de `cuadrados` a `mapeo` en la
sección.

**A. El ciclo.** Un `let` con nombre lleva el índice `n` y el término `actual`, $a_n$. En cada paso
se calcula el siguiente, $a_{n+1}$, y:

1. si la distancia es menor que la tolerancia, se devuelve el siguiente;
2. si no, se sigue con `n + 1`, y el siguiente pasa a ser el actual.

La llamada a `buscar` es lo último que se hace: el proceso es iterativo. Y llevar el actual evita
calcular dos veces cada término, que con $(1 + 1/n)^n$ cuesta $n$ multiplicaciones.

**B.** `e-aproximado` queda en una línea: el término es una `lambda` de `n`, que la llamada a `limite`
recibe como cualquier otro valor. Es la respuesta a la pregunta de la guía de Córdoba: para la cota
0.001, la llamada es `(e-aproximado 0.001)`, es decir,
`(limite (lambda (n) (producto-por-potencia 1 (+ 1 (/ 1.0 n)) n)) 0.001)`.

::: solucion 5-1-25
:::

**La tabla.** El criterio de parada mira la distancia entre dos términos, porque la distancia al
límite no se conoce: es lo que se busca. Eso tiene dos consecuencias.

- **No garantiza la distancia al límite.** Con $1/n$ y tolerancia 1/100, el resultado, 1/11, está a
  más de 9/100 de 0.
- **Puede terminar sin que haya límite.** La serie armónica $1 + 1/2 + \dots + 1/n$ crece sin
  tope, pero sus términos seguidos distan $1/(n + 1)$, que se achica: con tolerancia 1/100, `limite`
  devuelve un número cercano a 5,2.

Al revés, si la sucesión converge, sus términos se amontonan y `limite` termina. Y si dos seguidos
nunca se acercan, como en $1, -1, 1, -1, \dots$, no termina.

**Otras soluciones.** La versión de 3-7-28, que en cada paso calcula los dos términos que compara: es
más corta, y calcula dos veces cada término del medio.

::: solucion 5-1-25 dos-terminos-por-paso
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si el proceso es iterativo, ni si
`e-aproximado` usa `limite` en lugar de repetir el ciclo.

**Referencias.** El ciclo con cota es el de los ejercicios 3-7-27 y 3-7-28. La sección 5.8 vuelve
sobre esta idea con la mejora iterativa: repetir un paso hasta que el resultado sea suficientemente
bueno, con el paso y la prueba como argumentos.

## Ejercicio 5-1-26 — Monte Carlo con semilla {#ejercicio-5-1-26}

**Ejemplos primero.** Con experimentos que no usan el azar, las cuentas se hacen a mano:

| Llamada | Semillas probadas | Valor |
|---|---|---|
| `(monte-carlo 6 (lambda (s) (cons (= 0 (modulo s 3)) (+ s 1))) 1)` | 1, 2, 3, 4, 5, 6 | `1/3` |
| `(monte-carlo 5 (lambda (s) (cons (even? s) (* s 2))) 3)` | 3, 6, 12, 24, 48 | `4/5` |
| `(monte-carlo 4 (lambda (s) (cons #t s)) 99)` | 99, 99, 99, 99 | `1` |

Con el azar: `(siete-con-dos-dados 8)` da `(#f . 394810401)` con la solución de abajo, y
`(estimacion-de-pi 1000 1234)` da `3.1260177495791734`.

**La versión de Fixnum Days, y la pura.** En el original, el experimento llama a un generador que
guarda su estado entre llamadas: cada llamada a `random` da otro número. Aquí no hay estado guardado,
y el experimento hace lo mismo que las estrategias del ejercicio 5-1-23: recibe la semilla y
devuelve la siguiente junto con su resultado. `monte-carlo` no sabe qué hace el experimento; solo lo
aplica, mira el `car` y pasa el `cdr` a la repetición siguiente.

**A. `monte-carlo` con un `let` con nombre.** Hacen falta tres cosas que cambian de repetición en
repetición: cuántas faltan, cuántos éxitos van y la semilla. Son los tres parámetros de `repetir`,
como en las iteraciones con acumulador de la sección 3.7. Cuando no falta ninguna, la proporción es
`(/ exitos n)`: con enteros exactos, `/` da un racional exacto, `1/3` y no `0.333…`.

**El diseño de una repetición**, con el segundo ejemplo en la tercera vuelta: faltan 3, va 1
éxito (3 no es par; 6 sí) y la semilla es 12. El experimento da `(#t . 24)`, y la vuelta siguiente
empieza con 2, 2 y 24.

**Una versión intermedia que falla.** Pasar siempre la semilla original:

```scheme sin-ejecutar
(define (monte-carlo n experimento semilla)
  (let repetir ((faltan n) (exitos 0))
    (if (= faltan 0)
        (/ exitos n)
        (repetir (- faltan 1)
                 (if (car (experimento semilla)) (+ exitos 1) exitos)))))
```

repite `n` veces el mismo experimento con el mismo resultado, y la proporción es siempre 0 o 1. Con
el segundo ejemplo da 0: 3 es impar las cinco veces. Las pruebas de Verificar con experimentos que no
usan el azar distinguen este error, que con dados podría pasar inadvertido en una sola tirada.

**B. Dos dados.** Un dado es `(+ 1 (car (aleatorio s 6)))`, como en la sección 1.9. El segundo dado
se tira con la semilla que dejó el primero, y el experimento devuelve la semilla que dejó el
segundo. Si los dos se tiraran con la misma semilla, saldrían siempre iguales, y la suma sería par:
nunca 7. El `let*` nombra las dos tiradas en orden. De las 36 tiradas posibles, 6 suman 7: la
proporción se acerca a 1/6.

**C. Coprimos y $\pi$.** El experimento es el de los dados con otro `n` y otra pregunta: `gcd` de
R5RS da el máximo común divisor. La estimación de $\pi$ usa la proporción: si $p \approx 6/\pi^2$,
entonces $\pi \approx \sqrt{6/p}$. La proporción es exacta, y `sqrt` de un racional exacto da un
resultado exacto en Racket cuando es un cuadrado (`(sqrt 9/4)` es `3/2`) y uno inexacto en Hoot (es
el desvío `sqrt-exacta` del registro); con `exact->inexact` antes de la raíz, los dos dan el mismo
número inexacto. Por eso las pruebas de `estimacion-de-pi` usan `probar-aprox`.

::: solucion 5-1-26
:::

**Cuántas repeticiones.** La estimación mejora despacio: el error típico de una proporción es del
orden de $1/\sqrt{n}$, así que para una cifra más hacen falta cien veces más repeticiones. Con mil
pares, la estimación de $\pi$ suele errar en la segunda cifra decimal. Las pruebas usan rangos
amplios y pocas repeticiones, para que Verificar termine en mucho menos de un segundo.

**Otras soluciones.** Se puede contar primero los éxitos, con una recursión que no es de cola y que
también pasa la semilla, y dividir al final. El dado se puede nombrar como función de la semilla al
par `(valor . semilla-nueva)`: el experimento de los dados queda escrito con dos llamadas a
`tirada-de-dado`. Con mil repeticiones, la recursión que no es de cola llega a mil llamadas
pendientes, que Hoot y Racket admiten sin problema.

::: solucion 5-1-26 contando-exitos
:::

**Referencias.** La semilla que entra y sale es la de `aleatorio` (sección 1.9) y la de las
estrategias del ejercicio 5-1-23. El `let` con nombre con acumuladores, en la sección 3.7. El
experimento es una función que se pasa como argumento, como la de `mapeo` en el ★ 5-1-01; la
sección 5.8 vuelve sobre aplicar algo muchas veces.

## Ejercicio 5-1-29 — Inserción en un árbol de búsqueda con comparador y clave {#ejercicio-5-1-29}

**Ejemplos primero.** Con `biblioteca`, ocho novelas de los años cincuenta y sesenta, en este orden:
*La tregua* (1960), *Zama* (1956), *Hijo de hombre* (1960), *Los ríos profundos* (1958), *El
astillero* (1961), *Balún Canán* (1957), *Sobre héroes y tumbas* (1961) y *La ciudad y los perros*
(1963).

| Llamada | Valor, por título |
|---|---|
| `(ordenados-por-clave < libro-anio biblioteca)` | *Zama*, *Balún Canán*, *Los ríos profundos*, *La tregua*, *Hijo de hombre*, *El astillero*, *Sobre héroes y tumbas*, *La ciudad y los perros* |
| `(ordenados-por-clave string<? libro-titulo biblioteca)` | *Balún Canán*, *El astillero*, *Hijo de hombre*, *La ciudad y los perros*, *La tregua*, *Los ríos profundos*, *Sobre héroes y tumbas*, *Zama* |
| `(ordenados-por-clave > libro-anio biblioteca)` | de 1963 a 1956, con *El astillero* antes que *Sobre héroes y tumbas* |
| `(ordenados-por-clave < cdr '((ana . 31) (beto . 25) (caro . 31)))` | `((beto . 25) (ana . 31) (caro . 31))` |

Los mismos registros, ordenados de tres maneras, sin cambiar una línea de `ordenados-por-clave`: lo
que cambia son las dos funciones que recibe. *La tregua* y *Hijo de hombre* son de 1960, y salen en
el orden de la lista.

El árbol por año, `por-anio`, queda así (cada nodo con su año):

```dot
digraph {
  node [shape=box, fontsize=11]
  ordering=out
  tregua [label="La tregua 1960"]
  zama [label="Zama 1956"]
  hijo [label="Hijo de hombre 1960"]
  rios [label="Los ríos profundos 1958"]
  balun [label="Balún Canán 1957"]
  astillero [label="El astillero 1961"]
  heroes [label="Sobre héroes y tumbas 1961"]
  ciudad [label="La ciudad y los perros 1963"]
  v1 [style=invis]
  v2 [style=invis]
  v3 [style=invis]
  v4 [style=invis]
  v5 [style=invis]
  tregua -> zama
  tregua -> hijo
  zama -> v1 [style=invis]
  zama -> rios
  rios -> balun
  rios -> v2 [style=invis]
  hijo -> v3 [style=invis]
  hijo -> astillero
  astillero -> v4 [style=invis]
  astillero -> heroes
  heroes -> v5 [style=invis]
  heroes -> ciudad
}
```

*Hijo de hombre* tiene el mismo año que la raíz, y por eso está a su derecha.

**A.** `insertado` de la sección 4.3 tiene tres preguntas después del vacío: igual, menor y mayor.
Con registros cambian dos cosas:

1. Las claves se sacan con `clave` y se comparan con `menor?`: donde decía `(< x (arbol-raiz a))`,
   ahora dice `(menor? (clave x) (clave (arbol-raiz a)))`.
2. Una clave igual ya no significa «ya está»: es otro registro, que hay que guardar. Va a la
   derecha, junto con las mayores, y quedan dos casos: menor, a la izquierda; si no, a la derecha.

Con un solo `menor?` alcanza: no hace falta preguntar por la igualdad. `insertados-por-clave` es
`insertados` del ejemplo `4-3-construir-y-ordenar`, que pasa `menor?` y `clave` en cada llamada, y
`ordenados-por-clave` es el inorden del árbol armado desde el vacío.

Como las claves iguales van a la derecha, cada registro nuevo queda en el inorden después de todos
los que tienen su misma clave: el orden es **estable**, como el `sort` de la biblioteca del curso.

**Una versión intermedia que falla.** Si se copia `insertado` de la sección 4.3 tal cual, con la
pregunta por la igualdad devolviendo el árbol sin cambios, el segundo libro de 1960 y el segundo de
1961 se pierden: `(ordenados-por-clave < libro-anio biblioteca)` devuelve seis libros, no ocho. Con
números, descartar un repetido estaba bien, porque el árbol guardaba un conjunto; con registros, dos
claves iguales no son el mismo registro.

**B.** Es `libros-del-anio` del ejercicio 4-3-06, con `comparacion-de-anios` convertida en un
parámetro, `comparacion`, que se pasa en cada llamada. Con `<`, el registro buscado solo puede estar
a la izquierda; con `>`, a la derecha; con `=`, la raíz va primero y después lo que haya en los dos
subárboles. En los árboles de A, una clave igual nunca está a la izquierda, pero en los rojinegros
de C sí puede estarlo (una rotación sube a la raíz un registro y deja a su izquierda otro de la
misma clave), y también en los de 4-3-06 (allí el izquierdo tenía las menores **o iguales**); por
eso se busca en los dos: la última prueba lo comprueba con un árbol armado a mano.

**C.** `insertado-en-rojo` de 4-3-12 recibe los mismos dos cambios que `insertado` en A: compara con
`menor?` las claves que da `clave`, y una clave igual va a la derecha en lugar de dejar el árbol como
está. `balanceado` no cambia: no compara valores, solo los reacomoda, y los reacomoda sin cambiar el
inorden. Por eso el árbol sigue ordenado y estable después de cada rotación, como comprueban las
pruebas con los libros y con quince pares de la misma clave.

::: solucion 5-1-29
:::

**Ambigüedades.** La fuente, *Concrete Abstractions*, modifica el árbol en el lugar y pide un
`insertion-point`, el nodo donde colgar el nuevo. En la Parte I nada se modifica: la inserción baja,
y a la vuelta rearma el camino, como en la sección 4.3. Dónde van las claves iguales tampoco está
fijado: a la izquierda daría el mismo orden, pero con los iguales al revés; el enunciado elige la
derecha para que el orden sea estable.

**Otras soluciones.** `menor?` y `clave` no cambian de una llamada a otra: un auxiliar interno los
ve y recibe solo el árbol, como en el ejercicio 5-1-10. En B, el auxiliar puede además juntar el
resultado sin `append`, como `libros-del-anio-sobre` de 4-3-06.

::: solucion 5-1-29 con-auxiliar
:::

**Referencias.** `insertado` y los árboles de búsqueda son de la sección 4.3, con el ejemplo
`4-3-insertar`; `libros-del-anio` es del ejercicio 4-3-06, y los árboles rojinegros, del 4-3-12. Una
comparación de tres resultados también se puede construir a partir de `menor?` y `clave`: es una
función que devuelve una función, y la sección 5.3 da las herramientas para escribirla en una línea.

## Ejercicio 5-1-27 — Jugadas validadas y un jugador de lista {#ejercicio-5-1-27}

**Ejemplos primero.** Con los intentos `((jugada 9 1) (jugada 0 2) (jugada 2 2) (jugada 1 1))`:

| Llamada | Valor |
|---|---|
| `(jugada-posible? (crea-estado 3 5) (crea-jugada 4 1))` | `#f` |
| `(jugada-posible? (crea-estado 3 5) (crea-jugada 5 2))` | `#t` |
| `(primer-intento-valido intentos (crea-estado 3 5) jugada-posible?)` | `(jugada 2 2)` |
| `(primer-intento-valido intentos (crea-estado 0 1) jugada-posible?)` | `#f` |
| `(jugada-de-la-lista (crea-estado 3 5) intentos)` | `((jugada 2 2) (jugada 1 1))` |

El último valor es el par `((jugada 2 2) . ((jugada 1 1)))`: un par cuyo `cdr` es una lista se
escribe como lista, como en la sección 1.3.

**A. Tres condiciones.** La jugada es posible si el montón es 1 o 2, si saca al menos una ficha y si
no saca más de las que hay. El orden importa: `(fichas-en estado monton)` solo tiene sentido con un
montón que existe, y `and` deja de evaluar en cuanto una condición da `#f`.

**B. Buscar con un predicado.** Es la búsqueda de un elemento en una lista del capítulo 3, con la
pregunta como parámetro:

1. la lista vacía: ningún intento lo cumple, `#f`;
2. el primer intento cumple `valida?`: es la respuesta;
3. si no, se busca en el resto.

`valida?` recibe el estado y la jugada, porque decidir si una jugada vale casi siempre depende del
estado. Las pruebas pasan, además de `jugada-posible?`, una regla que solo mira la cantidad y otra
que admite a lo sumo dos fichas.

**C. La persona como estrategia.** Una estrategia simple recibe el estado y nada más; la persona
necesita su lista de intentos, y la partida tiene que recibir de vuelta lo que queda, para pasarlo
al turno siguiente. Es el mismo problema que la semilla del ejercicio 5-1-23, y la misma solución:
la estrategia recibe la lista y devuelve el par `(jugada . intentos-que-quedan)`. Los casos:

1. el primer intento es posible: el par es ese intento y el resto;
2. si no, se descarta y se sigue con el resto.

La lista vacía no es un caso: el contrato pide que haya algún intento posible.

**Una versión intermedia que falla.** Usar `primer-intento-valido` para la jugada y devolver la
lista entera,

```scheme sin-ejecutar
(define (jugada-de-la-lista estado intentos)
  (cons (primer-intento-valido intentos estado jugada-posible?)
        intentos))
```

elige bien la primera jugada, pero el turno siguiente vuelve a empezar desde el principio de la
lista, y la persona repite la jugada de antes si todavía es posible. Por eso C no puede usar B
directamente: B devuelve la jugada, y C necesita también **dónde** estaba.

**D. La partida con la lista.** `de-la-computadora` hace lo que `con-semilla` en 5-1-23: una
`lambda` que juega con la estrategia simple y devuelve la lista tal como llegó. La partida es la de
5-1-23 con la lista en el lugar de la semilla: el `car` del par da el estado siguiente, y el `cdr`
es la lista para la llamada recursiva, en la que las estrategias cambian de lugar.

Con dos personas, la lista es la del teclado: los intentos de las dos, en el orden en que se
escriben. Desde `(2 . 2)`, con `((jugada 2 1) (jugada 3 2) (jugada 1 2) (jugada 1 2))`, la primera
saca las dos del primer montón; la segunda intenta sacar tres del segundo, que no se puede, y saca
una; la primera saca la última y gana. Los estados son `((2 . 2) (0 . 2) (0 . 1) (0 . 0))`.

::: solucion 5-1-27
:::

**Dónde va la validación (CA-6.2).** En el libro, la persona escribe en el teclado, y la pregunta es
si la jugada se valida al leer cada número o al armar la jugada. Al leer, se puede rechazar un
montón 3, pero no seis fichas de un montón de cinco: para eso hace falta el estado, que la lectura no
conoce. Por eso la validación va donde se conocen la jugada entera y el estado: en la estrategia de
la persona, antes de devolver la jugada. No va en la partida: la partida confía en las estrategias,
y las de la computadora ya juegan siempre jugadas posibles. Y el predicado como parámetro separa
**cómo** se busca un intento aceptable, que es siempre igual, de **qué** es aceptable, que depende
de las reglas: la misma `primer-intento-valido` sirve para el juego con un tope de fichas por jugada.

**Lo que no se valida.** Si la lista se queda sin intentos posibles, `jugada-de-la-lista` pide el
`car` de la lista vacía, y es un error. La persona real seguiría escribiendo; con una lista, el
contrato exige que alcance. Otra decisión posible sería devolver `#f` y que la partida termine
cuando una persona abandona; eso cambia el tipo de la estrategia y la partida.

**Otras soluciones.** Una sola búsqueda sirve para B y para C si devuelve la lista **desde** el
primer intento que cumple el predicado, como `member`, que devuelve la lista desde el elemento
encontrado. B toma su `car`, o da `#f` si no quedó nada. Y C es exactamente esa lista: su `car` es
la jugada y su `cdr`, los intentos que quedan; el par que C tiene que devolver ya existe, y no hace
falta armarlo. `jugada-posible?` usa `memv` para el montón y `<=` con tres argumentos para la
cantidad.

::: solucion 5-1-27 con-la-sublista
:::

**Referencias.** La partida y las estrategias simples están en el ejemplo 5-1-estrategias-de-nim; la
semilla que entra y sale, en el ejercicio 5-1-23; `member`, en la sección 1.6, y la búsqueda en una
lista, en la sección 3.2. La sección 5.4 escribe `filtrar`, que se queda con todos los elementos
que cumplen un predicado y no solo con el primero.

## Ejercicio 5-1-28 — Búsqueda binaria en una tabla-función {#ejercicio-5-1-28}

**La tabla como función.** Una tabla no guarda sus valores: guarda la regla para calcularlos. Por
eso puede tener $10^{30}$ lugares sin ocupar memoria, y por eso no se la puede recorrer con `car` y
`cdr`: se la consulta por índice, con `valor-en`, como se aplica cualquier función. El largo es
parte del dato porque la función, por sí sola, no dice dónde termina la tabla: la de los cuadrados
también responde 100 en el lugar 10, que está afuera.

**A. Ejemplos primero.** Con `cuadrados`, de largo 10:

| Llamada | Lugares consultados | Resultado |
|---|---|---|
| `(indice-de-lineal 49 cuadrados)` | 0, 1, …, 7 | 7 |
| `(indice-de-lineal 50 cuadrados)` | 0, 1, …, 9 | `#f` |
| `(indice-de-lineal 100 cuadrados)` | 0, 1, …, 9 | `#f` |

**Los casos** son los de un natural que sube hasta el largo, como en los ejercicios 5-1-13 y 5-1-14:

1. si el índice llegó al largo, no quedan lugares: `#f`;
2. si el lugar tiene el valor, el índice;
3. si no, el lugar siguiente.

La primera pregunta va antes que la consulta: así nunca se consulta un lugar que no existe, y la
tabla de un solo lugar, cuya función da un error fuera del 0, responde `#f` para 7 en lugar de
fallar.

**B. La idea de la bisección.** En una tabla creciente, comparar con el valor del medio dice en qué
mitad puede estar el buscado: si el del medio es menor, el buscado está a la derecha; si es mayor, a
la izquierda. Cada consulta descarta la mitad de lo que queda.

**El tramo.** La búsqueda lleva el tramo de índices donde el valor puede estar todavía, escrito
$[desde, hasta)$: `desde` incluido y `hasta` excluido. Empieza en $[0, largo)$, toda la tabla.

1. Si el tramo está vacío, `desde` ≥ `hasta`, el valor no está: `#f`.
2. Si no, se consulta el medio, `(quotient (+ desde hasta) 2)`, que siempre está en el tramo:
   - si tiene el valor, el medio es la respuesta;
   - si es menor, se sigue con $[medio + 1, hasta)$;
   - si es mayor, con $[desde, medio)$.

En los dos últimos casos el medio queda afuera: el tramo se achica siempre, y la búsqueda termina.

**Una versión intermedia que falla.** Si al ir a la derecha se sigue con $[medio, hasta)$, el medio
queda adentro. Con el tramo $[3, 4)$ el medio es 3, y si el valor de ese lugar es menor que el
buscado, el tramo siguiente vuelve a ser $[3, 4)$: la búsqueda no termina. Pasa con
`(indice-de 10 cuadrados)`: 10 no está, y el tramo se cierra sobre el lugar 3, donde hay un 9. Este
es el punto que señala *How to Design Programs* en su pista: los índices son naturales, y el medio se
redondea.

**La prueba de que no recorre todo.** Con un millón de lugares, la lineal necesitaría hasta un millón
de consultas, y con $10^{30}$, más de las que cabrían en la edad del universo. La bisección hace unas
20 y unas 100: $\log_2 10^6 \approx 20$ y $\log_2 10^{30} \approx 100$. Los índices son enteros
grandes, pero exactos: `quotient` los divide sin perder nada.

::: solucion 5-1-28
:::

**La tabla de 1024 lugares.** La lineal consulta los 1024 lugares. La bisección empieza con 1024
lugares, y cada consulta deja la mitad menos uno: 511, 255, 127, 63, 31, 15, 7, 3, 1. La décima
consulta encuentra el lugar 1023. Con otra forma de elegir el medio puede ser una más, nunca muchas.

**Lo que Verificar no ve.** Las pruebas comparan índices: una búsqueda lineal en B pasaría las de las
tablas chicas, pero no termina a tiempo con la de $10^{30}$ lugares. Esa prueba es la que exige la
bisección.

**Otras soluciones.** Con el tramo cerrado, $[izquierdo, derecho]$, los dos extremos incluidos: el
tramo está vacío cuando `izquierdo` pasa a `derecho`, y al descartar una mitad el medio sale por
$medio + 1$ o $medio - 1$. Consulta dos veces el medio cuando no lo encuentra; un `let`, como en la
solución, lo evita. La lineal, con una auxiliar que recibe el índice.

::: solucion 5-1-28 tramo-cerrado
:::

**Referencias.** La búsqueda en un árbol de búsqueda (sección 4.3) hace lo mismo con un árbol: cada
comparación descarta un subárbol. El costo logarítmico es el de la sección 3.10. El ejercicio
5-3-23 usa la bisección para encontrar ceros de funciones, con números inexactos.
