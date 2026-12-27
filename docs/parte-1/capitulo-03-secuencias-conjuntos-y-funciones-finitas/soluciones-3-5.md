---
search: false
---

# Soluciones de la sección 3.5

Soluciones de los ejercicios de la sección «[3.5 Transformar y filtrar elemento a
elemento](./seccion-3-5.md)» del [capítulo 3](./index.md): los ★ del texto y los de su
[práctica](./practica-3-5.md), en el orden de la práctica.

## Ejercicio 3-5-01 — Duplicar cada elemento {#ejercicio-3-5-01}

**Ejemplos primero.** `(duplicada '(a b c))` es `(a a b b c c)`; `(duplicada '(7))` es `(7 7)`;
`(duplicada '())` es `()`. Una sublista se duplica entera: `(duplicada '((1 2)))` es
`((1 2) (1 2))`.

**¿Qué molde?** Cada elemento de la lista produce algo en el resultado, siempre, sin preguntar nada:
es el molde «transformar». Pero cada elemento no produce **un** elemento, sino dos, y por eso el
largo del resultado es el doble.

**El diseño en cuatro pasos**, con `(duplicada '(a b c))`:

1. El resultado esperado es `(a a b b c c)`.
2. La lista es `a` delante de `(b c)`.
3. `(duplicada '(b c))` es `(b b c c)`, y se acepta como dado.
4. Falta poner dos `a` delante: `(cons 'a (cons 'a '(b b c c)))`.

La primera versión que viene a la mente, con un solo `cons`, se ejecuta y no duplica nada: copia la
lista.

```scheme sin-ejecutar
(define (duplicada l)
  (if (null? l)
      '()
      (cons (car l) (duplicada (cdr l)))))

(duplicada '(a b c))   ; ⇒ (a b c)
```

El paso 4 dice que hacen falta dos `cons`, uno por cada copia. Es el tercer mandamiento de la
sección con un primer elemento típico que se agrega dos veces:

::: solucion 3-5-01
:::

**Ambigüedad.** «Duplicar una lista» también podría querer decir repetirla entera,
`(a b c a b c)`. Eso es `(append l l)`, sin recursión. El enunciado pide duplicar **cada elemento**.

**Otras soluciones.** Las dos copias se pueden armar como una lista de dos y concatenarla delante del
resto. Da lo mismo, pero `append` recorre la lista de dos cada vez: los dos `cons` son más directos.

::: solucion 3-5-01 con-append
:::

El ejercicio 3-5-25 generaliza la idea: cada elemento repetido `n` veces.

## Ejercicio 3-5-02 — Sin repetidos consecutivos {#ejercicio-3-5-02}

**Ejemplos primero.** `(sin-repetidos-consecutivos '(a a b c c a))` es `(a b c a)`: el tramo de dos
`a` queda en una, el de dos `c` también, y la última `a` se conserva porque antes hay una `c`. Con
`(1 1 1)` queda `(1)`; con `(1 2 3)`, sin cambios.

**Los casos.** La pregunta que decide es si el primero es igual al **segundo**. Para hacerla, la
lista tiene que tener al menos dos elementos, y eso da tres casos de la forma de los datos:

- la vacía: `'()`;
- una lista de un elemento: no tiene con quién repetirse, y queda igual;
- una lista de dos o más: si el primero es igual al segundo, se saltea (el segundo lo representa);
  si no, va delante del resultado del resto.

Es el molde «filtrar», con una pregunta que mira dos elementos. Sin el caso de un elemento, la
pregunta pide `(car (cdr l))` de una lista como `(z)`, y falla:

```scheme sin-ejecutar
(define (sin-repetidos-consecutivos l)
  (cond ((null? l) '())
        ((equal? (car l) (car (cdr l)))
         (sin-repetidos-consecutivos (cdr l)))
        (else (cons (car l) (sin-repetidos-consecutivos (cdr l))))))

(sin-repetidos-consecutivos '(a a b))   ; error: (car '()) al llegar a (b)
```

Con la cláusula del medio, la función es correcta:

::: solucion 3-5-02
:::

**¿Cuál de los repetidos se conserva?** El último de cada tramo: cuando el primero es igual al
segundo se descarta el primero. Con símbolos da lo mismo, porque son iguales. Con `equal?` dos
listas distintas pero con los mismos elementos también son «iguales», y entonces tampoco se nota.

**Una observación de MacLennan.** En una lista **ordenada**, los elementos iguales quedan todos
juntos, así que quitar los repetidos consecutivos quita **todos** los repetidos. Da lo mismo que esté
ordenada de menor a mayor o de mayor a menor: `(9 9 7 4 4 4 1)` queda `(9 7 4 1)`, que es una de las
pruebas. En una lista cualquiera no alcanza: `(a b a)` conserva las dos `a`. Quitar todos los
repetidos de cualquier lista es el ejercicio 3-8-01.

**Otras soluciones.** En lugar de mirar el segundo elemento de la lista, se puede mirar el primero
del **resultado** del resto, que ya no tiene repetidos consecutivos. Si coincide con el primero de
la lista, el primero sobra. El resultado del resto se nombra con `let`, como en `empaquetada`:

::: solucion 3-5-02 mirando-el-resultado
:::

El ejercicio 3-5-30 muestra una versión con un error que solo aparece con tramos de tres o más.

## Ejercicio 3-5-03 — Decodificar {#ejercicio-3-5-03}

**Ejemplos primero.** `(copias 'a 3)` es `(a a a)`, y `(copias 'a 0)` es `()`.
`(decodificada '((2 a) b (3 c)))` es `(a a b c c c)`: la corrida `(2 a)` aporta dos `a`, la `b`
sola aporta una `b`, y `(3 c)` tres `c`.

**Primero `copias`.** Es una recursión sobre un natural, como las de la sección 2.5: con 0, la
vacía; con `n` mayor que 0, `x` delante de `n - 1` copias.

**Los casos de `decodificada`.** Cada elemento de la codificación es una corrida o un átomo solo, y
`pair?` los distingue: una corrida es una lista no vacía, y un átomo no es un par. Hay tres casos:

- la vacía: `'()`;
- una corrida `(n x)` primero: sus `n` copias de `x`, **concatenadas** delante de la decodificación
  del resto;
- un átomo primero: va delante de la decodificación del resto, con `cons`.

**Por qué `append` y no `cons`.** Las copias son una lista, y lo que va al resultado son sus
elementos. Con `cons` quedaría la lista de copias como un elemento:

```scheme sin-ejecutar
(cons (copias 'a 2) '(b))     ; ⇒ ((a a) b)
(append (copias 'a 2) '(b))   ; ⇒ (a a b)
```

Es la diferencia entre `cons` y `concatenada` que la sección 3.3 dejó como actividad.

::: solucion 3-5-03
:::

**El contrato.** La lista original es de átomos, y la firma lo dice: `(lista-de atomo)`. Si la lista
original tuviera listas como elementos, la codificación sería ambigua: `(2 a)` podría ser una corrida
de dos `a` o un elemento que es la lista `(2 a)`.

**Ida y vuelta.** Una de las pruebas comprueba que `(decodificada (codificada l))` es `l`.
`codificada`, de la sección, escribe todas las corridas, incluso las de un solo elemento, `(1 q)`,
y `decodificada` las acepta porque `(copias 'q 1)` es `(q)`. Decodificar es la operación inversa de
codificar: este tipo de prueba vale para cualquier par de funciones que se deshacen una a la otra.

**Otras soluciones.** Sin `copias`, con una corrida que se descuenta de a uno. Si la cantidad es 1,
el elemento va una vez y se sigue con el resto; si es mayor, el elemento va adelante y se decodifica
la lista con la corrida descontada en su lugar. La lista no se acorta en esa llamada, pero la cantidad
baja, y por eso la recursión termina:

::: solucion 3-5-03 de-a-una-copia
:::

## Ejercicio 3-5-04 — Cremallera {#ejercicio-3-5-04}

**Ejemplos primero.** `(cremallera '(1 2 3) '(a b c))` es `((1 a) (2 b) (3 c))`; con
`(1 2 3)` y `(a)`, `((1 a))`.

**Dos listas a la vez.** Como en `suma-de-tuplas`, las dos listas bajan juntas: el par de los dos
`car` va delante de la cremallera de los dos `cdr`.

**¿Qué pasa cuando una se termina antes?** Hay dos respuestas razonables:

- **Exigir el mismo largo**, como precondición del contrato. Entonces basta preguntar por una sola
  lista, como en `suma-de-tuplas-iguales`, y la función falla si no se cumple.
- **Cortar en la más corta**: si cualquiera de las dos es vacía, no hay más pares que armar.

El enunciado pide la segunda, y la pregunta es un `or`:

::: solucion 3-5-04
:::

`suma-de-tuplas` eligió una tercera respuesta, copiar lo que sobra, que aquí no tiene sentido: lo que
sobra no son pares.

**Otras soluciones.** Con un `cond` y una cláusula por cada lista vacía:

::: solucion 3-5-04 con-cond
:::

## Ejercicio 3-5-05 — Reemplazar todas {#ejercicio-3-5-05}

**Ejemplos primero.** `(juguetes-renombrados '("pelota" "robot" "trompo"))` es
`("pelota" "androide" "trompo")`. `(reemplazados 0 7 '(7 1 7 2))` es `(0 1 0 2)`.

**Tres casos al mirar la cabeza.** La vacía da `'()`. Si la cabeza es lo viejo, lo nuevo va en su
lugar, delante del resultado del resto. Si no, la cabeza va igual. Las dos últimas cláusulas tienen
la misma forma; solo cambia qué se pone delante. Es el molde «transformar» con una condición: cada
elemento produce exactamente uno.

**Generalizar.** `juguetes-renombrados` tiene `"robot"` y `"androide"` escritos adentro.
`reemplazados` los recibe como argumentos, y la primera pasa a ser un caso particular de la segunda.

::: solucion 3-5-05
:::

**Otras soluciones.** Como las dos cláusulas del `cons` solo difieren en lo que ponen delante, un
`if` puede elegir solo eso, y el `cons` queda uno. Además, `juguetes-renombrados` se escribe con
`reemplazados`:

::: solucion 3-5-05 generalizada
:::

**Referencias.** `sustituido-el-primero`, del ejemplo 3-5-insertar, cambia solo la primera
aparición: la diferencia es la misma que entre `sin-primero` y `sin-todos`. El capítulo 5 vuelve
sobre este ejercicio con `map`.

## Ejercicio 3-5-06 — La familia de insertar {#ejercicio-3-5-06}

Cada función sale de la anterior cambiando una línea.

**`insertado-a-la-izquierda`.** Es `insertado-a-la-derecha` con las dos cosas en el otro orden:
`(cons nuevo (cons viejo (cdr l)))`. Como `(cons viejo (cdr l))` es la misma lista `l` (su `car` es
el viejo), se simplifica a `(cons nuevo l)`.

**`sustituido-el-primero-de-dos`.** Es `sustituido-el-primero` con dos viejos. Primero, una cláusula
para cada uno; después, como hacen lo mismo, se juntan con `or`. Con `(a c b c)` y los viejos `b` y
`c`, la primera aparición de alguno es la `c` de la segunda posición: `(a x b c)`.

**A la derecha y a la izquierda de todos.** Como de `sin-primero` a `sin-todos`: en la cláusula del
viejo, en lugar de devolver el resto tal cual, se sigue recorriendo.
`(insertado-a-la-derecha-de-todos 'y 'x '(x a x))` es `(x y a x y)`.

**El intento que no termina.** Para insertar a la izquierda de todos, la tentación es escribir
`(cons nuevo (intento nuevo viejo l))`: lo nuevo delante del resultado de la lista. Pero la llamada
recibe la **misma** lista, que sigue empezando con el viejo: la lista no se acorta, y la llamada se
repite para siempre, cada vez con un `y` más pendiente. Con una lista sin el viejo, la cláusula
equivocada no se usa, y el intento termina:

::: solucion 3-5-06
:::

La regla 2 de la sección dice cuál es el error: la llamada recursiva tiene que cambiar el argumento
hacia el caso base. La versión correcta pone el nuevo y el viejo delante, y sigue con `(cdr l)`.

**`insertado-a-los-costados`.** Una sola pasada con cuatro cláusulas: la vacía, el de la izquierda,
el de la derecha y cualquier otro. Si el mismo elemento fuera a la vez `izq` y `der`, se aplica la
primera cláusula que pregunta por él; las pruebas usan dos elementos distintos.

**Otras soluciones.** Las dos primeras, antes de simplificar:

::: solucion 3-5-06 sin-simplificar
:::

## Ejercicio 3-5-07 — Filtrar con un umbral {#ejercicio-3-5-07}

**Ejemplos primero.** `(las-de-largo-menor 4 '("sol" "luna" "mar"))` es `("sol" "mar")`.
`(ajustados-bajo-el-umbral 10 '(4 15 7 10))` es `(5 6)`: el 4 y el 7 son menores que 10, el 4 es
par y pasa a 5, el 7 es impar y pasa a 6. `(vocalosas '("aire" "tren" "oia" "casa"))` es
`("aire" "oia")`.

**Seis filtros, una forma.** Todos tienen las tres cláusulas del molde, y cambia la pregunta. Cada
pregunta que no es una primitiva se escribe aparte, como predicado: `una-palabra?`,
`empieza-con-mayuscula?`, `vocalosa?`. Así cada filtro se lee en una línea.

**Dos que además transforman.** `ajustados-bajo-el-umbral` y `largos-de-las-mayusculas` no ponen el
elemento en el resultado, sino algo calculado a partir de él: el número ajustado, el largo. Es
filtrar y transformar en una sola pasada.

::: solucion 3-5-07
:::

**Ambigüedades.** `empieza-con-mayuscula?` tiene que cuidar la cadena vacía, que no tiene primer
carácter: el `and` pregunta el largo antes de `string-ref`. En `vocalosas`, un empate (`"mesa"`,
dos y dos) no cuenta como «más vocales». La guía de origen pedía también «las largas»: es
`las-de-largo-menor` con la comparación dada vuelta.

## Ejercicio 3-5-08 — Convertir unidades {#ejercicio-3-5-08}

**Ejemplos primero.** 32 °F son 0 °C, 212 °F son 100 °C y 50 °F son 10 °C. Con la tasa 3/2,
`(10 4)` pasa a `(15 6)`.

**Cinco transformaciones.** Todas son `cuadrados` con otra cuenta. Con racionales exactos, `5/9` no
pierde nada: 0 °F son exactamente `-160/9` °C.

**De una constante a un argumento.** `en-pesos` tiene la tasa escrita adentro. `convertidos` la
recibe, y entonces `en-pesos` es `(convertidos 1000 l)`: lo mismo que pasó con
`juguetes-renombrados` en el ejercicio 3-5-05. `escalados` transforma cada punto con un auxiliar,
`escalado`, que es la plantilla del punto.

::: solucion 3-5-08
:::

**Referencias.** `(sumados 1 l)` es `sucesores`, del ejemplo 3-5-cuadrados.

## Ejercicio 3-5-09 — Cadenas, una por una {#ejercicio-3-5-09}

**Ejemplos primero.** `(anchos '("sol" "luna"))` es `(3 4)`; `(sin-vocales '("murcielago" "pan"))`
es `("mrclg" "pn")`; `(digitos-del-nombre 'ana)` es `(2 6 2)`.

**Una recursión adentro de otra.** `sin-vocales` transforma cada cadena; para cada una, pasa a la
lista de caracteres, **filtra** las vocales con `consonantes-de` y vuelve a cadena. Son dos
recursiones, una por cada lista: la de cadenas y la de caracteres de cada cadena.

**La tabla de teclas.** `tecla` es una función por casos, un `cond` con una cláusula por tecla y
`memv` para preguntar si un carácter está en una lista (`memv` compara caracteres con `eqv?`).
`digitos-del-nombre` pasa el símbolo a cadena, la cadena a lista de caracteres, y transforma cada
carácter en su tecla.

::: solucion 3-5-09
:::

**Lo que Verificar no ve.** Las letras con tilde y la ñ no tienen tecla en la tabla: van a la
última cláusula, la del 9. El enunciado pide nombres sin tildes.

## Ejercicio 3-5-10 — Pelotas que se mueven {#ejercicio-3-5-10}

**Ejemplos primero.** La pelota `(10 20 3 -1 roja)` después de un paso está en `(13 19)`, con la
misma velocidad: `(13 19 3 -1 roja)`.

**Una función por pelota, una por lista.** Cada pregunta o cambio sobre una pelota se escribe aparte:
`movida`, `acelerada`, `adentro?`. Las funciones sobre la lista son los moldes: `movidas`,
`con-gravedad` y `coordenadas-x` transforman, y `las-de-adentro` y `las-de-color` filtran. Es la
regla de la sección 3.1: la plantilla de la lista llama a la plantilla del elemento.

**El constructor arma pelotas nuevas.** `movida` no cambia la pelota: arma otra con `pelota`, con
los valores nuevos y los que se copian.

::: solucion 3-5-10
:::

**Referencias.** Es la promesa de la sección 3.1, «moverlas todas y quedarse con las de un color»,
con una pelota que ahora lleva su velocidad. Componer `las-de-adentro` con `movidas` da las pelotas
que siguen en pantalla después de un paso, y una de las pruebas lo usa.

## Ejercicio 3-5-11 — Disparos y anillos {#ejercicio-3-5-11}

**Ejemplos primero.** `(disparos-siguientes '(10 98 50))` es `(15 55)`: el de 98 llega a 103 y
sale. `(anillos-crecidos (anillos-con-clic 7 7 '()))` es `((7 7 1))`.

**Filtrar lo transformado.** En `disparos-siguientes`, la pregunta se hace sobre el disparo ya
movido, `(+ (car l) 5)`: un disparo en 95 llega a 100 y sigue en el cielo. Un disparo se mueve y,
según dónde quedó, se conserva o no.

**No todo es recursión.** `anillos-con-clic` solo agrega un anillo adelante: un `cons`, sin recorrer
nada.

::: solucion 3-5-11
:::

## Ejercicio 3-5-12 — Vectores como listas {#ejercicio-3-5-12}

**Ejemplos primero.** El producto elemento a elemento de `(1 2 3)` y `(4 5 6)` es `(4 10 18)`, y su
suma, 32, es el producto interno.

**Componer.** `cremallera` arma los pares, `productos-de-pares` los multiplica y `suma` los suma.
Cada pieza hace una sola cosa y ya está probada. `suma-de-cuadrados-de-diferencias`, la medida de
los mínimos cuadrados, es otra composición: `suma` de `cuadrados` de `diferencias`.

**Un predicado de datos.** `par-valido?` recibe cualquier dato. Las preguntas van en orden, y `and`
se detiene en la primera falsa: primero que sea un par, que su `cdr` sea un par y que no haya un
tercero; solo entonces se miran los dos números. Un natural es un entero exacto no negativo.

::: solucion 3-5-12
:::

**Referencias.** El ejercicio 3-4-15 escribe el producto interno en un solo recorrido. Las ofertas y
los pedidos de una de las pruebas se restan con `diferencias`: una diferencia negativa es un pedido
que no se cubre.

## Ejercicio 3-5-13 — Numerar {#ejercicio-3-5-13}

**Ejemplos primero.** `(numerada '(a b c))` es `((0 a) (1 b) (2 c))`;
`(dias-con-lluvia '(0 12 0 3))` es `(2 4)`.

**Lo que la plantilla no sabe.** El índice de un elemento no está en el elemento ni en el resto: es
cuántos elementos hay antes. La recursión sobre el `cdr` pierde ese dato, y por eso hace falta un
argumento más, el índice del primero. `numerada-desde` lo recibe y lo pasa aumentado en uno a la
llamada con el resto. `numerada` es la llamada que empieza en 0.

**Dos pasos.** `dias-con-lluvia` numera desde 1 y filtra los pares cuyo valor es mayor que 0,
quedándose con el índice: es aparear la lista con 1, 2, …, n, y filtrar.

::: solucion 3-5-13
:::

**Otras soluciones.** En una sola pasada, el día viaja como argumento, sin armar los pares:

::: solucion 3-5-13 en-una-pasada
:::

El argumento que lleva un dato de una llamada a la siguiente vuelve en la sección 3.7, como
acumulador.

## Ejercicio 3-5-14 — Lluvias y saldos {#ejercicio-3-5-14}

**Ejemplos primero.** Con ingresos `(100 80 120)` y egresos `(90 95 100)`, los saldos son
`(10 -15 20)`, y el del segundo mes es -15. Con `(0 12 3 25)` y el umbral 10, las lluvias
significativas suman 37.

**Las cuatro funciones.** `saldos` recorre dos listas del mismo largo, como `suma-de-tuplas-iguales`.
`saldo-del-mes` elige un saldo con `list-ref`, que cuenta desde 0, de ahí el `(- n 1)`.
`cantidad-de-dias-secos` es contar, de la sección 3.4. `suma-de-lluvias-significativas` compone un
filtro y una suma.

::: solucion 3-5-14
:::

**Otras soluciones.** `saldo-del-mes` no necesita los saldos de todos los meses: baja por las dos
listas hasta el mes pedido y resta ahí. Y el filtro y la suma se pueden hacer en una sola pasada, que
suma solo las significativas:

::: solucion 3-5-14 sin-recorrer-todo
:::

La guía original está en Haskell y usa `zipWith`; en R5RS, la recursión sobre las dos listas hace
ese trabajo.

## Ejercicio 3-5-15 — Dar vuelta cada par {#ejercicio-3-5-15}

**Ejemplos primero.** `((1 . "uno") (2 . "dos"))` pasa a `(("uno" . 1) ("dos" . 2))`. Uno sí y uno
no: `((a . b) (c . d) (e . f))` pasa a `((b . a) (c . d) (f . e))`.

**Uno sí y uno no.** La lista se recorre de a dos: el primero se invierte, el segundo se copia, y la
recursión sigue con el `cddr`. Como el largo puede ser impar, hay un caso para la lista de un solo
par.

::: solucion 3-5-15
:::

**Otras soluciones.** Dos funciones que se llaman una a la otra, como `par?` e `impar?` de la sección
1.8: una invierte el primero y le pasa el resto a la otra, que lo copia y se lo devuelve. No hace
falta el caso de un solo par:

::: solucion 3-5-15 dos-funciones
:::

## Ejercicio 3-5-16 — Distribuir {#ejercicio-3-5-16}

**Ejemplos primero.** `(distribuido-a-izquierda 'x '(a b))` es `((x a) (x b))`, y
`(distribuido-a-derecha '(a b) 'x)` es `((a x) (b x))`.

**Las firmas.** `distribuido-a-izquierda` recibe un valor de un tipo `a` y una lista de elementos de
un tipo `b`, y devuelve una lista de listas de dos: `a (lista-de b) -> (lista-de (lista a b))`. El
orden de los argumentos copia el del resultado: el valor que va a la izquierda llega primero.

::: solucion 3-5-16
:::

**Referencias.** El producto cartesiano del ejercicio 3-6-20 distribuye cada elemento de una lista
sobre la otra.

## Ejercicio 3-5-17 — Nómina {#ejercicio-3-5-17}

**Ejemplos primero.** A 1500 pesos la hora, `(10 0 40)` da `(15000 0 60000)`. Con 120 horas y el
máximo en 100, `sueldos-o-falso` da `#f`.

**`sueldos`.** Una transformación, con la tarifa en una constante: si cambia, se cambia en un solo
lugar.

**`sueldos-o-falso`.** El resultado del resto puede ser `#f`. Se nombra con `let`, y si es `#f`, el
resultado también; si no, se le agrega el sueldo del primero. En Scheme cualquier valor que no es `#f`
cuenta como verdadero, así que `(if del-resto …)` pregunta si el resto dio una lista.

::: solucion 3-5-17
:::

**Otras soluciones.** Preguntar primero si alguna cantidad pasa del máximo, con el molde «buscar», y
solo entonces calcular. Recorre la lista dos veces, pero se lee mejor:

::: solucion 3-5-17 con-una-pregunta-previa
:::

## Ejercicio 3-5-18 — Divisiones con aviso {#ejercicio-3-5-18}

**Ejemplos primero.** `(cocientes 12 '(3 0 5))` es `(4 division-por-cero 12/5)`.

**Transformar con un caso especial.** `cociente` decide qué va en el lugar de cada elemento: el
símbolo si es 0, la división si no. La lista resultado mezcla números y símbolos, y la firma lo dice.

::: solucion 3-5-18
:::

**Por qué no un error.** `(/ 12 0)` da un error y detiene todo el cálculo: se perderían los otros
cocientes. El símbolo marca el lugar del problema y deja seguir.

## Ejercicio 3-5-19 — Un camino {#ejercicio-3-5-19}

**Ejemplos primero.** `(girado '(n n e))` es `(e e s)`. Desde `(0 0)`, el camino `(n e)` pasa por
`(0 0)`, `(0 1)` y `(1 1)`.

**`girado`.** Una transformación con una tabla de cuatro casos, `direccion-girada`. Cuatro giros
vuelven al camino original, y una prueba lo comprueba.

**`puntos-visitados`.** El punto donde se está no está en la lista de direcciones: viaja como
argumento, como el índice de `numerada-desde`. Para la vacía, el camino no se mueve, y el único
punto visitado es el de partida. Para un `cons`, el punto de partida va delante de los puntos que
visita el resto del camino, saliendo del punto al que lleva el primer paso.

::: solucion 3-5-19
:::

**Ambigüedad.** Un camino de `n` pasos visita `n + 1` puntos, porque cuenta el de partida. Si un
camino vuelve sobre sí mismo, los puntos se repiten, como en la prueba que da una vuelta completa.

## Ejercicio 3-5-20 — Un carácter por otro {#ejercicio-3-5-20}

**Ejemplos primero.** `(cadena-reemplazada #\o #\a "banana")` es `"bonono"`.

**De cadena a lista y vuelta.** Una cadena no es una lista, pero `string->list` la convierte en
una, `reemplazados` hace el trabajo y `list->string` vuelve a cadena. `reemplazados` compara con
`equal?`, que sirve también para caracteres.

::: solucion 3-5-20
:::

## Ejercicio 3-5-21 — La lista con «y» {#ejercicio-3-5-21}

**Ejemplos primero.** `("pan" "queso" "vino")` da `"pan, queso y vino"`; `("mate" "bizcochos")`,
`"mate y bizcochos"`; `("mate")`, `"mate"`; y la vacía, la palabra de reemplazo.

**Los casos.** La «y» depende de cuántas palabras **quedan**: va entre las dos últimas. Hay que
mirar si la lista tiene una palabra, dos, o más:

- una: la palabra sola;
- dos: las dos con `" y "` en el medio;
- más: la primera, una coma, y la enumeración del resto, que tiene al menos dos.

La vacía es otro problema: no tiene enumeración, y devuelve el reemplazo. Por eso va en una
función aparte, y `enumeracion-no-vacia` trabaja con listas no vacías, como en la sección 3.4.

::: solucion 3-5-21
:::

**Ambigüedad.** En castellano no va coma antes de la «y» final, a diferencia del inglés, que a
veces la pone. La enumeración de una lista vacía podría ser `""`; el enunciado pide una palabra de
reemplazo para que la frase que la usa tenga sentido: «compré nada» no, pero «no compré nada» sí.

## Ejercicio 3-5-22 — ¿Prefijo de cuáles? {#ejercicio-3-5-22}

**Ejemplos primero.** `(prefijo-de-cada-una "par" '("parque" "pera" "par"))` es `(#t #f #t)`.

**Una pregunta por elemento.** El resultado tiene un booleano por cada palabra: es transformar, no
filtrar. `prefijo?` compara `p` con el principio de la palabra, tomado con `substring`; antes,
pregunta si la palabra es lo bastante larga, porque `substring` fuera del largo da un error.

::: solucion 3-5-22
:::

**Ambigüedad.** La cadena vacía es prefijo de cualquier palabra. Las mayúsculas cuentan: `"sol"` no
es prefijo de `"Sol"`.

## Ejercicio 3-5-23 — Una cuenta por sublista {#ejercicio-3-5-23}

**Ejemplos primero.** `(productos '((2 3) (4) ()))` es `(6 4 1)`: el producto de la vacía es el
neutro, 1. `(restas-desde-la-derecha '((10 4 1) (5)))` es `(7 5)`: 10 - (4 - (1 - 0)) = 7.

**Transformar con una reducción.** Cada sublista se reduce a un número con una función ya escrita,
y la lista de sublistas se transforma en la lista de esos números. Una recursión llama a la otra,
como `sin-vocales` en el ejercicio 3-5-09.

::: solucion 3-5-23
:::

## Ejercicio 3-5-50 — Los números de un rango {#ejercicio-3-5-50}

**Ejemplos primero.** `(entre 3 7 '(1 5 9 3 7 8))` es `(5 3 7)`, y `fuera-de` con los mismos datos
es `(1 9 8)`.

**Un filtro y su contrario.** La pregunta es `(<= n (car l) m)`: `<=` con tres argumentos pregunta
si están en orden. `fuera-de` hace la misma pregunta con las ramas cambiadas, y entre las dos se
reparten todos los elementos.

::: solucion 3-5-50
:::

**Ambigüedad.** Si `n` es mayor que `m`, el rango es vacío y `entre` no deja pasar ninguno. La
fuente pedía **construir** la lista de los enteros de `n` a `m`; construir listas a partir de un
número es el tema de la sección 3.6, que escribe esa función como `intervalo`.

## Ejercicio 3-5-24 — Matrices como listas {#ejercicio-3-5-24}

**Ejemplos primero.** `(traspuesta '((1 2 3) (4 5 6)))` es `((1 4) (2 5) (3 6))`.
`(matriz-por-vector '((1 2) (3 4)) '(1 1))` es `(3 7)`.

**Fila por fila.** La igualdad, la suma y el producto por un escalar recorren las filas, y para cada
fila llaman a una función que recorre sus números: dos niveles, uno por lista.
`matrices-iguales?` compara con `=`, para que `1` y `1.0` sean iguales; con `equal?` no lo serían.

**La traspuesta.** La primera fila de la traspuesta es la primera columna: `primeros-de-cada-una`,
del ejemplo 3-5-primeros. El resto de la traspuesta es la traspuesta de la matriz sin esa columna,
`restos-de-cada-una`. La recursión termina cuando las filas quedan vacías. No recurre sobre el
`cdr` de la matriz, sino sobre una matriz con una columna menos: la recursión está guiada por las
columnas.

**Los productos.** `matriz-por-vector` es el producto interno de cada fila con el vector. Cada fila
de `(matriz-por-matriz a b)` es una fila de `a` multiplicada por cada columna de `b`, y las columnas
de `b` son las filas de su traspuesta: `matriz-por-vector` con la traspuesta.

**Vectores de Scheme.** `vector->list` y `list->vector` pasan de un vector a una lista y al revés, y
así la concatenación y la columna se escriben con listas.

::: solucion 3-5-24
:::

**Referencias.** SICP (2.37) escribe los mismos productos con `map` y `accumulate`, que en este curso
llegan en el capítulo 5. Las reducciones de matrices, como el máximo, están en el ejercicio 3-4-30.

## Ejercicio 3-5-25 — Repetir cada uno {#ejercicio-3-5-25}

**Ejemplos primero.** `(repetidos-n-veces '(a b) 3)` es `(a a a b b b)`;
`(en-sublistas-de-copias '(a b) 2)` es `((a a) (b b))`; `(copias-del-par '(si . 2))` es `(si si)`.

**Dos maneras de juntar las copias.** Las dos funciones de listas arman `(copias (car l) n)` para
cada elemento. `en-sublistas-de-copias` lo pone como **un** elemento, con `cons`;
`repetidos-n-veces` pone **sus elementos**, con `append`. Es la misma diferencia que en el ejercicio
3-5-03.

::: solucion 3-5-25
:::

**Otras soluciones.** `append` recorre las copias para encontrar su final. Con un auxiliar que pone
`n` copias delante de una lista dada, las copias se construyen directamente delante del resto:

::: solucion 3-5-25 copias-delante
:::

`duplicada`, del ejercicio 3-5-01, es `repetidos-n-veces` con `n` igual a 2.

## Ejercicio 3-5-26 — Cada n-ésimo {#ejercicio-3-5-26}

**Ejemplos primero.** Con `(a b c d e f g)` y `n` igual a 3, los tercero, sexto, … son `c` y `f`:
`sin-cada-n-esimo` da `(a b d e g)` y `cada-n-esimo` da `(c f)`.

**Un contador que vuelve a empezar.** El auxiliar recibe `k`, cuántos elementos faltan para el
próximo `n`-ésimo. Si `k` es 1, el primero es un `n`-ésimo: se saltea (o se conserva) y la cuenta
vuelve a `n`. Si no, la cuenta baja en uno. La función principal empieza con `k` igual a `n`.

::: solucion 3-5-26
:::

**Una prueba que mira las dos.** Entre `sin-cada-n-esimo` y `cada-n-esimo` se reparten todos los
elementos, así que sus largos suman el largo de la lista. Una prueba lo comprueba con diez elementos.

**Otras soluciones.** El auxiliar lleva la posición, desde 1, y pregunta si es múltiplo de `n` con
`remainder`. Es más corto de explicar, pero hace una división por elemento:

::: solucion 3-5-26 con-posicion
:::

## Ejercicio 3-5-27 — Codificación modificada {#ejercicio-3-5-27}

**Ejemplos primero.** `(codificada-modificada '(a a b c c c))` es `((2 a) b (3 c))`.

**Lo mismo que `codificada`, con otra transformación.** Los paquetes los arma `empaquetada`, y cada
paquete se convierte en algo. Para `codificada` era siempre una corrida; ahora hay dos casos: un
paquete de un solo elemento, que se mira con `(null? (cdr paquete))`, queda como ese elemento, y uno
más largo como corrida.

::: solucion 3-5-27
:::

**Referencias.** `decodificada`, del ejercicio 3-5-03, deshace esta codificación.

## Ejercicio 3-5-28 — Codificación directa {#ejercicio-3-5-28}

**Ejemplos primero.** Los mismos de 3-5-27: `(a a b c c c)` da `((2 a) b (3 c))`.

**Mirar el resultado del resto.** Como en `empaquetada`, se acepta como dado el resultado sobre la
cola: para `(a b c c c)` es `(a b (3 c))`. Su primer elemento es la corrida de la cabeza, `a`, que
estaba sola: ahora pasa a ser `(2 a)`. El primer elemento del resultado puede ser una corrida o un
átomo solo, y tres auxiliares lo leen igual en los dos casos: `elemento`, `cantidad` y `corrida`,
que arma un átomo solo si la cantidad es 1.

::: solucion 3-5-28
:::

**Un solo recorrido.** No se construyen los paquetes, que en `codificada-modificada` se arman para
después medirlos y descartarlos. Las pruebas son las mismas que las de 3-5-27: las dos funciones
tienen que dar lo mismo.

## Ejercicio 3-5-29 — Otra codificación por corridas {#ejercicio-3-5-29}

**Ejemplos primero.** `(expandida '(3 a b 2 c))` es `(a a a b c c)`.

**Consumir de a dos.** Cuando el primero es un número, va junto con el elemento que lo sigue: las
copias se concatenan delante de la expansión de lo que queda después de **los dos**, el `cddr`.
Cuando no es un número, va solo, con `cons`.

::: solucion 3-5-29
:::

**La traza de la versión que descuenta.** Esa versión no usa `copias`: con un número mayor que 1,
pone el elemento adelante y vuelve a expandir la lista con el número descontado. Con 1, descarta el
número, y el elemento que sigue aparece una vez, como cualquier elemento sin número. Las filas de
la tabla, más arriba, son los pasos de su traza, y todas valen lo mismo. La versión entera:

::: solucion 3-5-29 descontando
:::

**¿Recursivo o iterativo?** Cada elemento que se pone adelante deja un `cons` pendiente, que solo
se puede hacer cuando vuelve la llamada. Esos `cons` se acumulan en la traza, como en `sin-todos`:
el proceso es **recursivo**. La sección 3.7 llama iterativo a un proceso que no deja nada pendiente,
y muestra cómo escribir uno.

## Ejercicio 3-5-30 — Un error en sin-repetidos-consecutivos {#ejercicio-3-5-30}

**Leer antes de corregir.** La versión con error difiere de la de 3-5-02 en la cláusula de los
iguales: guarda el primero y sigue con el `cddr`, salteando el primero y el segundo. La tabla prueba
distintas listas para ver cuándo eso da lo mismo:

::: solucion 3-5-30
:::

**Para qué entradas funciona.** Con un tramo de dos, guardar uno y saltear los dos es exactamente lo
correcto. Con un tramo de tres, la tercera copia empieza de nuevo, como si fuera otro tramo, y queda
repetida. La versión funciona bien con las listas sin tramos de más de dos elementos; la primera prueba
que falla es la de `(a a a b)`, que da `(a a b)`.

**El cambio mínimo.** El error es saltear dos elementos sin saber si el tercero también es igual. La
cláusula correcta saltea **uno** y deja que la recursión decida qué hacer con el siguiente:
`(sin-repetidos-consecutivos (cdr l))`, sin el `cons`. Es un solo cambio en una línea.

**Lo que enseña.** Una prueba con un tramo de dos no alcanza para encontrar el error: las pruebas
tienen que incluir los tramos de distintos largos, y en particular uno más largo que el que la
función «parece» manejar.

## Ejercicio 3-5-31 — Diferencias entre vecinos {#ejercicio-3-5-31}

**Ejemplos primero.** Con `(3 7 2 2)`, las diferencias hacia adelante son `(4 -5 0)`: 7 - 3, 2 - 7
y 2 - 2. Sus valores absolutos son `(4 5 0)`. Los promedios de vecinos de `(3 7 2)` son
`(5 9/2)`.

**Un elemento menos.** Cada resultado se calcula con dos vecinos, el `car` y el `cadr`, y la
recursión sigue con el `cdr`: el segundo de este par es el primero del siguiente. Una lista de `n`
elementos tiene `n - 1` pares de vecinos, y el caso base es una lista con menos de dos.

::: solucion 3-5-31
:::

**Una derivada discreta.** Las diferencias hacia adelante de los valores de una recta son
constantes, y las de los cuadrados `(0 1 4 9 16)` son los impares `(1 3 5 7)`: como la derivada de
$x^2$ es $2x$, las diferencias crecen de a 2. Con mediciones tomadas cada `h` unidades, dividir cada
diferencia por `h` aproxima la derivada.

## Ejercicio 3-5-32 — Menores y mayores {#ejercicio-3-5-32}

**Ejemplos primero.** `(particion 5 '(7 2 5 9 1))` es el par de `(2 1)` y `(7 5 9)`. El intérprete
escribe un par cuyo `cdr` es una lista como una lista: `((2 1) 7 5 9)`. El `car` de ese par son los
menores y el `cdr`, los mayores o iguales.

**Reducir a un par.** Es la idea del ejemplo 3-4-a-un-par: un recorrido que calcula dos cosas
devuelve un par. Para la vacía, el par de dos vacías. Para un `cons`, se toma el par del resto, con
`let`, y el primero se agrega a la lista que le toca: delante del `car` si es menor, delante del
`cdr` si no. El otro lado se copia.

::: solucion 3-5-32
:::

**Otras soluciones.** Dos filtros, uno y su contrario: más fácil de leer, pero la lista se recorre
dos veces.

::: solucion 3-5-32 dos-filtros
:::

**Referencias.** Partir una lista alrededor de un valor es el paso central del ordenamiento rápido,
en la sección 3.10. En la sección 5.4, con `filtrar`, cada lista es una línea.

## Ejercicio 3-5-33 — De a pares {#ejercicio-3-5-33}

**Ejemplos primero.** `(de-a-pares '(a b c d))` es `((a b) (c d))`.

**Bajar de a dos.** El primero y el segundo forman una lista de dos, y la recursión sigue con el
`cddr`. Con un largo impar, la última llamada recibe una lista de un elemento y pide
`(car (cdr l))` de ella: el largo par es la precondición del contrato, y una prueba comprueba que
sin ella hay un error.

::: solucion 3-5-33
:::

**`map` sobre el resultado.** Las filas usan `map` de la sección 1.8 con un procedimiento primitivo:
`car` da el primero de cada equipo y `cadr` el segundo. `cdr` no da el segundo, sino la lista que
lo contiene: `(beto)`, no `beto`, como en los selectores compuestos del ejercicio 3-1-02.

## Ejercicio 3-5-34 — Pronombres {#ejercicio-3-5-34}

**Ejemplos primero.** `(me gusta tu idea)` se contesta `(te gusta mi idea)`;
`(mis primos vienen con vos)`, `(tus primos vienen conmigo)`.

**Una tabla y una transformación.** `pronombre-cambiado` es una función por casos sobre una palabra:
cada pronombre por su pareja, y cualquier otra palabra igual. Con ella sola, la frase se transforma
palabra por palabra.

**El caso de dos palabras.** `con vos` son dos elementos de la lista que se cambian por uno,
`conmigo`, y `conmigo` es uno que se cambia por dos. Ya no es una transformación elemento a elemento:
la cláusula de `con vos` mira el segundo elemento, y antes pregunta si existe, con `pair?`, para que
una frase que termina en `con` no falle.

::: solucion 3-5-34
:::

**Por qué no `yo` y `vos` solos.** Como sujetos, cambiarlos obliga a cambiar el verbo: `yo canto`
no se contesta `vos canto`. Y `mí`, con tilde, no se puede escribir como símbolo de R5RS. Las reglas
de este ejercicio usan solo los pronombres que se cambian sin tocar nada más.

## Ejercicio 3-5-35 — Reemplazar por una lista {#ejercicio-3-5-35}

**Ejemplos primero.** `(injertada '(1 2) 'b '(a b c b))` es `(a 1 2 c 1 2)`.

**`append` en lugar de `cons`.** Es `reemplazados` con una sola diferencia: lo nuevo es una lista, y
lo que entra al resultado son sus elementos. En la cláusula del viejo, `append` pone la lista nueva
delante del resultado del resto.

::: solucion 3-5-35
:::

**Dos casos particulares.** Injertar la lista vacía es quitar, como `sin-todos`; injertar una lista
de un elemento es reemplazar, como `reemplazados`. Las pruebas comprueban los dos.

## Ejercicio 3-5-36 — Raíces de cada uno {#ejercicio-3-5-36}

**`raices`.** Una transformación con `sqrt`. Las pruebas usan `probar-aprox`, que acepta una
diferencia muy chica, porque las raíces son números inexactos.

::: solucion 3-5-36
:::

**¿Se deshacen?** Con los números reales, el cuadrado de la raíz de `x` es `x` para todo `x` no
negativo. Con los inexactos de la computadora, no siempre: la raíz de 2 se redondea, y el cuadrado
del redondeo es `2.0000000000000004`. Al revés, la raíz del cuadrado de -3 es 3, no -3: `sqrt`
devuelve siempre la raíz no negativa, así que esa identidad falla con los negativos.

**Dos diferencias entre el sitio y Racket.** El informe R5RS deja dos decisiones a cada
implementación, y en las dos el sitio y Racket eligen distinto:

- **La raíz de un cuadrado exacto.** El informe recomienda que `(sqrt 9)` sea el exacto 3, pero no
  lo exige (sección 6.2.5). Racket da `3`; el sitio da `3.0`. Por eso `(raices (cuadrados '(-3)))`
  vale `(3)` en Racket y `(3.0)` en el sitio. La prueba con 49 pasa en los dos, porque
  `probar-aprox` compara con una tolerancia.
- **La raíz de un negativo.** Los complejos son optativos en R5RS (sección 6.2.3). Racket los tiene,
  y `(raices '(-4))` vale `(0+2i)`; el sitio devuelve `(+nan.0)`, «no es un número». En Racket,
  entonces, `(cuadrados (raices '(-4)))` es `(-4)`, y la identidad vale también con los negativos;
  en el sitio, no.

El enunciado pide números no negativos, y así la función hace lo mismo en los dos, salvo la
exactitud de las raíces exactas.

## Ejercicio 3-5-37 — César {#ejercicio-3-5-37}

**Ejemplos primero.** Con `k` igual a 3, la `h` pasa a `k`, la `o` a `r`, y la `z` da la vuelta y
pasa a `c`: `"hola, zorro"` se cifra `"krod, cruur"`.

**Un carácter.** `corrido` pasa la letra a su posición en el alfabeto, de 0 a 25, restando el código
de la `a`; suma `k`; toma el resto de dividir por 26, con `modulo`, para dar la vuelta; y vuelve a un
carácter. `modulo` devuelve siempre un resto no negativo cuando el divisor es positivo, y por eso
sirve también con `k` negativo: `(corrido -1 #\a)` es `#\z`.

**La cadena.** `cifrada` transforma la lista de caracteres. Descifrar es cifrar con `-k`, y ROT13,
cifrar con 13: como 13 + 13 = 26, aplicarlo dos veces vuelve al original.

::: solucion 3-5-37
:::

**Qué tan seguro es.** Muy poco: solo hay 25 claves posibles, y se pueden probar todas. Además,
cada letra se cifra siempre con la misma, así que la letra más frecuente del texto cifrado es casi
seguro una `e` o una `a`. Un cifrado propio que corra cada letra según su posición (la primera 1
lugar, la segunda 2…) resiste el conteo de frecuencias, pero no a quien conozca el método: la
seguridad de un cifrado no puede depender de que el método sea secreto.

## Ejercicio 3-5-38 — Precios en centavos {#ejercicio-3-5-38}

**Ejemplos primero.** 1950 centavos son `"$19.50"`; 7 centavos, `"$0.07"`. El 10 % de descuento
sobre 1000 deja 900, y sobre 15 deja 13: 13,5 centavos no existen, y la fracción se descarta.

**El texto.** `quotient` da los pesos y `remainder` los centavos. Los centavos se escriben siempre con
dos cifras: 7 se escribe `07`, con `dos-cifras`.

**La rebaja.** `(quotient (* 9 p) 10)` es el 90 % de `p`, sin fracción. Multiplicar primero y
dividir después evita perder cifras antes de tiempo.

::: solucion 3-5-38
:::

**Por qué enteros.** Con inexactos, `0.1` no tiene escritura exacta en binario, y sumar precios
acumula errores de redondeo (el ejercicio 3-4-28 lo muestra). Con centavos enteros no hay redondeos
ocultos: los únicos son los que se hacen a propósito, como el de la rebaja. Y la tabla muestra que
también esos se notan: rebajar cada precio y sumar da 52, y rebajar el total da 54, porque cada
rebaja descarta su medio centavo.

## Ejercicio 3-5-39 — Listas paralelas {#ejercicio-3-5-39}

**Ejemplos primero.** Ana cobra 2000 la hora y trabajó 10: 20000. De `("sol" "mar")` y
`("luna" "rio" "lago")`, posición a posición, quedan `"luna"`, `"mar"` (empatan, y gana la de la
primera lista) y `"lago"`, que sobra en la segunda.

**Cuatro recorridos paralelos.** Las cuatro bajan por dos listas a la vez. `salarios` y `agenda`
suponen el mismo largo, como `suma-de-tuplas-iguales`. `elegidas-por-largo` copia lo que sobra, como
`suma-de-tuplas`. `apareados-positivos` filtra mientras recorre: solo arma el par si el número es
positivo, pero avanza por las dos listas en cualquier caso.

::: solucion 3-5-39
:::

**Listas paralelas o lista de registros.** Dos listas paralelas se desincronizan si a una le falta un
elemento: todos los datos que siguen quedan corridos. Una lista de registros, como la que devuelve
`agenda`, mantiene juntos los datos de cada uno.

## Ejercicio 3-5-40 — Texto línea por línea {#ejercicio-3-5-40}

**Ejemplos primero.** `((el sol y la luna) (un gato))` queda `((sol y luna) (gato))`. La palabra
`sol` se codifica `"115111108"`: la `s` es 115, la `o` 111 y la `l` 108.

**Dos niveles.** Un texto es una lista de líneas, y cada línea una lista de palabras: la función
sobre el texto transforma cada línea, y la función sobre una línea filtra (o transforma) cada
palabra. Así las líneas se conservan aunque queden vacías: `((los) (unas olas))` da
`(() (olas))`.

**Tres cifras.** `tres-cifras` agrega los ceros adelante, como `dos-cifras` en el ejercicio 3-5-38.
Así cada letra ocupa siempre tres cifras, y el código se puede leer de vuelta de a tres.

::: solucion 3-5-40
:::

## Ejercicio 3-5-41 — Unir puntos {#ejercicio-3-5-41}

**Ejemplos primero.** Los vértices `((0 0) (4 0) (0 3))` dan dos segmentos abiertos y tres lados:
el último vuelve de `(0 3)` a `(0 0)`.

**Un argumento más.** `segmentos` es la del ejercicio 3-3-10. `cerrado-en` es igual, salvo en el caso
base: el último punto no se queda sin segmento, se une con `inicio`. Por eso `inicio` viaja como
argumento, sin cambiar, hasta el final. `lados` empieza con el primer vértice como `inicio`. Es la
generalización: unir los puntos de una lista y además cerrar en un punto dado.

::: solucion 3-5-41
:::

**Otras soluciones.** El auxiliar adentro de `lados`, con un `define` interno (sección 1.7): ve el
`poligono` de la función que lo contiene, y no necesita recibir el primer vértice:

::: solucion 3-5-41 con-define-interno
:::

**Referencias.** El ejercicio 3-3-10 escribe los lados con `con-ultimo`, agregando el primer vértice
al final de la lista: dos recorridos en lugar de uno.

## Ejercicio 3-5-42 — Ahorcado {#ejercicio-3-5-42}

**Ejemplos primero.** La secreta es `(c a s a)`, nada descubierto; se arriesga la `a`: `(_ a _ a)`.
Después la `s`: `(_ a s a)`.

**Dos listas del mismo largo.** Se recorren juntas. En cada posición, si la letra secreta es la
arriesgada, se muestra; si no, queda lo que había en la descubierta, sea `_` o una letra ya
descubierta antes.

::: solucion 3-5-42
:::

## Ejercicio 3-5-43 — En trozos de n {#ejercicio-3-5-43}

**Ejemplos primero.** `(en-trozos '(a b c d e) 2)` es `((a b) (c d) (e))`;
`(cadena-en-trozos "abcdefg" 3)` es `("abc" "def" "g")`.

**Una recursión que no va por el `cdr`.** El primer trozo son los primeros `n`, y los demás trozos
son los de la lista sin los primeros `n`. La llamada recursiva recibe una lista `n` elementos más
corta, no uno. Para saber que termina, no alcanza con mirar la forma de los datos: hay que ver que la
lista se acorta en cada llamada. Esa recursión, que arma el problema siguiente en lugar de tomar la
cola, se llama **generativa**, y vuelve en la sección 3.10.

::: solucion 3-5-43
:::

**Con `n` igual a 0, no termina.** Los primeros 0 son `()`, y sin los primeros 0 queda la misma
lista: la llamada recursiva recibe otra vez `(a b)`. La lista no se acorta y la recursión no
termina. Con la vacía termina igual, porque la pregunta `null?` va antes. `en-trozos-o-falso`
protege ese caso devolviendo `#f`.

**Cadenas y matrices.** `cadena-en-trozos` hace lo mismo con `substring`, con cuidado de no pedir
más caracteres de los que hay. `matriz-de` es `en-trozos` con los `n²` números: cada fila es un
trozo de `n`.

## Ejercicio 3-5-44 — Palabras de una lista de caracteres {#ejercicio-3-5-44}

**Ejemplos primero.** En `"calle o'higgins  1200"`, las palabras son `"calle"` y `"o'higgins"`: el
apóstrofo es parte de una palabra, y las cifras no.

**Las líneas.** `primera-linea` es «tomar mientras» (ejercicio 3-2-09): copia hasta el primer salto
de línea. `sin-la-primera-linea` saltea hasta ese salto y devuelve lo que sigue.

**Las palabras.** Un carácter que no es de palabra se saltea. Uno que sí empieza una palabra:
`primera-palabra` junta sus caracteres, `list->string` la convierte en cadena, y la recursión sigue
con `sin-la-primera-palabra`, que es más corta. Como en `en-trozos`, no se sigue con el `cdr`.

::: solucion 3-5-44
:::

**Sin `\n`.** R5RS no tiene el escape `\n` dentro de las cadenas: el salto de línea es el carácter
`#\newline`, y las pruebas arman el texto con `append` de las dos líneas y el salto en el medio.

**Referencias.** El ejercicio 3-4-22 cuenta las palabras con el mismo recorrido, aunque allí solo los
espacios las separan; aquí se devuelven.

## Ejercicio 3-5-45 — Revelar de a uno {#ejercicio-3-5-45}

**Ejemplos primero.** De `(("a") ("b" "c"))`, un paso lleva a `(("a" "b") ("c"))`.

**El estado como dato.** Sin `big-bang` ni pantalla, el estado de la animación es una lista de dos
listas, y un paso es una función que devuelve el estado siguiente. La primera pendiente se agrega al
**final** de las visibles, con `append`, para que conserven el orden.

**Los estados de `n` pasos.** Una recursión sobre `n`: con 0, solo el estado inicial; con más, el
estado inicial delante de los estados de `n - 1` pasos desde el siguiente. Cuando no quedan
pendientes, el estado deja de cambiar.

::: solucion 3-5-45
:::

## Ejercicio 3-5-46 — Entregas que vencen {#ejercicio-3-5-46}

**Ejemplos primero.** Antes del 10 de mayo de 2026 vencen paradigmas, álgebra y sintaxis: sus
ejercicios son `(e1 e2 a1 s1)`.

**Comparar fechas.** Como en el diccionario: se compara el año; si empatan, el mes; si también
empatan, el día. Cada cláusula del `cond` decide o deja pasar a la siguiente. Una fecha no es
anterior a sí misma.

**Filtrar y juntar.** De cada entrega que vence antes, lo que va al resultado son sus ejercicios, que
son una lista: se concatenan con `append` delante de los del resto, como en `injertada`.

::: solucion 3-5-46
:::

## Ejercicio 3-5-47 — Polinomios {#ejercicio-3-5-47}

**Ejemplos primero.** $3 + 2x^2$ es `(3 0 2)`. Su derivada es $4x$, `(0 4)`, y su valor en 2 es
$3 + 2 \cdot 4 = 11$.

**La suma ya está escrita.** Sumar dos polinomios es sumar los coeficientes del mismo grado, que
están en la misma posición: `suma-de-tuplas`, con largos distintos. Restar es sumar el otro
multiplicado por -1.

**La derivada.** El término independiente desaparece, y el coeficiente de $x^k$ pasa a multiplicar a
$x^{k-1}$, multiplicado por $k$. `derivada-desde` recorre el `cdr` del polinomio con el exponente
`k` como argumento, desde 1.

**El valor.** $a_0 + a_1 x + a_2 x^2 + \dots$ es $a_0 + x\,(a_1 + x\,(a_2 + \dots))$, la regla de
Horner: el valor de un polinomio es su primer coeficiente más `x` por el valor del resto. Una
recursión de dos líneas, sin potencias.

::: solucion 3-5-47
:::

**Ambigüedad.** La resta puede dejar ceros al final: `(1 2)` menos `(1 2)` es `(0 0)`, que vale lo
mismo que `()`. Quitarlos es un ejercicio aparte. **Un desafío:** el producto de dos polinomios es la
suma, para cada coeficiente del primero, del segundo multiplicado por ese coeficiente y corrido
tantos lugares como su grado.

## Ejercicio 3-5-48 — Monedas volteadas {#ejercicio-3-5-48}

**Ejemplos primero.** En el tablero de 2 por 2 con todas caras, tocar la moneda `(0, 0)` da vuelta
ella, la de su derecha y la de abajo: `((ceca ceca) (ceca cara))`.

**Cuáles se tocan.** La moneda `(f, c)` se da vuelta si está a distancia 0 o 1 de `(i, j)`, contando
filas más columnas: `tocada?`. Así no hay que preguntar si cada vecina existe: las que no existen no
están en el tablero, y nadie pregunta por ellas.

**Los índices viajan.** El tablero no dice en qué fila ni en qué columna está cada moneda: los
índices viajan como argumentos, como en `numerada-desde`. `volteado-desde` lleva la fila;
`fila-volteada`, la columna.

::: solucion 3-5-48
:::

**Una propiedad.** Voltear dos veces la misma moneda deja el tablero como estaba, y una prueba lo
comprueba: cada moneda tocada se da vuelta dos veces.

## Ejercicio 3-5-49 — El truco de las 21 cartas {#ejercicio-3-5-49}

**Repartir.** El primer montón tiene las cartas de las posiciones 1, 4, 7, …; el segundo, las de 2,
5, 8, …; el tercero, las de 3, 6, 9, …. `cada-tercera` toma una carta y saltea dos, y los tres
montones son `cada-tercera` de la lista, de su `cdr` y de su `cddr`.

**Recomponer.** `monton-con` busca la carta con `member` en cada montón, y `recompuesto` pone ese
montón entre los otros dos con `append`. Una ronda es repartir, buscar y recomponer.

::: solucion 3-5-49
:::

**Por qué funciona.** Después de la primera ronda, el montón elegido ocupa las posiciones 8 a 14.
Al repartir otra vez, esas siete cartas quedan en el medio de cada montón (en los lugares 3 a 5), y
después de la segunda ronda la carta está entre las posiciones 10 y 12. En la tercera ronda, esas
tres posiciones van a parar al lugar 4 de cada montón, y el montón elegido queda en el medio: la
carta termina en la posición 7 + 4 = 11. La última prueba lo comprueba con las 21 cartas, sin
confiar en el razonamiento.
