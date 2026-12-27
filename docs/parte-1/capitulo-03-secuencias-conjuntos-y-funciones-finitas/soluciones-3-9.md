---
search: false
---

# Soluciones de la sección 3.9

Soluciones de los ejercicios de la sección «[3.9 Funciones finitas](./seccion-3-9.md)» del
[capítulo 3](./index.md): el ★ del texto y los de su [práctica](./practica-3-9.md), en el orden de la
práctica.

## Ejercicio 3-9-01 — Una base de ternas {#ejercicio-3-9-01}

**La tabla de precios.** Las filas de la tabla siguen una sesión con las operaciones del texto.
`sobrescrita` y `extendida` devuelven tablas nuevas: `precios` vale lo mismo al final que al principio,
y `precios-2` y `precios-3` tampoco cambian cuando se arma la siguiente. `precios-4` tiene cuatro
pares, porque `extendida` no quita el par viejo de la yerba: lo tapa. Es la diferencia entre extender
y sobrescribir, y es lo que la base de ternas tiene que evitar: «sin repetir».

**Ejemplos primero.** Con la base `planetas`:

- `(valor-de-atributo planetas 'marte 'lunas)` vale 2, y `(valor-de-atributo planetas 'marte 'color)`,
  `rojo`: el mismo objeto con otro atributo es otra terna.
- `(valor-de-atributo planetas 'saturno 'color)` vale `#f`: Saturno está, pero sin color.
- `(base-con-valor planetas 'venus 'lunas 0)` pone `(venus lunas 0)` delante de las cuatro ternas.
- `(base-con-valor planetas 'marte 'color 'ocre)` pone `(marte color ocre)` adelante y quita
  `(marte color rojo)`: la base sigue teniendo cuatro ternas.

**Una clave de dos partes.** Una terna «es de» un objeto y un atributo cuando coinciden **los dos**.
Esa pregunta aparece en las tres funciones, así que conviene escribirla una vez:
`(es-de? t objeto atributo)`, con `and` y los selectores. El resto de la base nunca mira el valor de
una terna para decidir si es la buscada.

**`valor-de-atributo`** es `valor-de` del texto con otra pregunta y otra respuesta: la vacía da `#f`;
si la primera terna es la del objeto y el atributo, su valor; si no, se busca en el resto. Es el molde
«buscar».

**`sin-terna`** es el molde «filtrar» de la sección 3.5, como `sin-todos`: las ternas que no son de
ese objeto y ese atributo se quedan, y las que sí, se saltean.

**`base-con-valor`.** El diseño en cuatro pasos sirve aquí sin recursión propia:

1. **Un ejemplo.** Marte, color, ocre, sobre `planetas`.
2. **Las piezas.** La terna nueva, `(terna 'marte 'color 'ocre)`, y la base sin la vieja.
3. **El resultado de la pieza.** `(sin-terna planetas 'marte 'color)` vale
   `((marte lunas 2) (saturno anillos #t) (tierra lunas 1))`.
4. **Cómo combinar.** `cons` de la terna nueva sobre esa base.

**Una versión intermedia que falla.** La primera idea es extender, como `extendida` en el texto:

```scheme
(define (base-con-valor base objeto atributo valor)
  (cons (list objeto atributo valor) base))

(base-con-valor '((marte color rojo) (marte lunas 2)) 'marte 'color 'ocre)
```

Da `((marte color ocre) (marte color rojo) (marte lunas 2))`. `valor-de-atributo` encontraría el ocre,
porque busca la primera terna, pero la base tiene dos colores para Marte: la prueba «sin repetir»
falla, porque al escribir dos veces lo mismo la base crece.

::: solucion 3-9-01
:::

**Una ambigüedad: el valor `#f`.** En `planetas` no hay ninguna terna de los anillos de la Tierra, y
`valor-de-atributo` responde `#f`. Después de `(base-con-valor planetas 'tierra 'anillos #f)`, que
dice que la Tierra **no** tiene anillos, responde también `#f`, y quien la llama no distingue «no se
sabe» de «se sabe que no». Es el problema de la tabla `asistio` del texto. Si importa, se devuelve la
terna entera, como `assoc`, o se agrega un valor por omisión como tercer argumento, como `valor-de`.

**La base vieja.** Ninguna de las tres funciones cambia `planetas`: la prueba «la base vieja no
cambia» lee el valor viejo después de armar la base nueva. La `sin-terna` de esta solución recorre
la base hasta el final y arma un par nuevo por cada terna que se queda, así que la lista nueva no
comparte pares con la vieja; las ternas, que son sus elementos, sí son las de la base vieja. La
versión de «Otras soluciones», que se detiene en la primera terna, comparte además la parte que está
después de la terna quitada, como `sin-clave`.

**Otras soluciones.** `sin-terna` puede detenerse en la primera terna que encuentra, como `sin-clave`
del texto, y devolver el resto sin mirarlo. Alcanza mientras la base no tenga dos ternas de lo mismo,
y `base-con-valor` nunca deja dos; pero con una base escrita a mano con repetidos, quitaría solo una.

::: solucion 3-9-01 solo-la-primera
:::

**Referencias.** `alumno-con-legajo`, de la sección 3.2, buscaba un registro por una clave de una sola
parte. El proyecto del capítulo 8 arma una base de datos con registros de este tipo, y la consulta con
funciones de orden superior.

## Ejercicio 3-9-02 — Un tipo abstracto de asociación {#ejercicio-3-9-02}

**Ejemplos primero.** Con `precios`, `(valor-de 'azucar precios 0)` es 1200 y `(valor-de 'te precios
0)` es 0. `(extendida 'te 800 precios)` es la tabla con la asociación del té adelante.

**Dónde se mira adentro de una asociación.** La `valor-de` del texto toca cada par dos veces: pide la
clave con `(car (car tabla))` y el valor con `(cdr (car tabla))`. Los otros `car` y `cdr`, los de
`(car tabla)` y `(cdr tabla)`, recorren la **tabla**, que es una lista y sigue siéndolo en cualquier
representación. La regla es reemplazar solo los dos que miran adentro de la asociación:

- `(car (car tabla))` pasa a ser `(asociacion-clave (car tabla))`;
- `(cdr (car tabla))` pasa a ser `(asociacion-valor (car tabla))`;
- en `extendida`, el par `(cons clave valor)` pasa a ser `(asociacion clave valor)`.

**La versión intermedia que falla.** La `valor-de` del texto, sin cambios, pasa todas las pruebas con
pares con punto. Con la segunda representación, en cambio, `(valor-de 'azucar almacen-en-listas 0)` da
`(1200)`: el `cdr` de `(azucar 1200)` es una lista de un elemento. Las filas para predecir lo
muestran con `valor-de-con-cdr`, y también algo peor: cuando la clave no está, la función responde
bien, y el error aparece lejos, en una suma que recibe `(9)` en lugar de 9. Con `extendida` pasa lo
mismo: `(cons (cons 'te 800) tabla)` mete un par con punto en una tabla de listas, y
`asociacion-valor`, que ahora toma el `car` del `cdr`, falla sobre él.

::: solucion 3-9-02
:::

**Las filas para predecir.** `assoc` sigue funcionando con las dos representaciones, porque solo mira el
`car` de cada elemento, y la clave está en el `car` en las dos. El valor, en cambio, está en el `cdr`
de un par y en el `car` del `cdr` de una lista: ahí la representación se nota, y el selector la
esconde.

**Por qué una lista de asociación cruda no es un tipo abstracto.** Una tabla escrita directamente con
pares obliga a todo el programa a saber que es una lista de pares: cada función que la lee usa `car` y
`cdr`, y cambiar la representación es cambiar todas esas funciones. Un tipo abstracto traza una
frontera: solo el constructor y los selectores saben cómo es una asociación por dentro, y el resto del
programa los usa a ellos. Cambiar de representación es reescribir tres definiciones, como hacen las
pruebas de Verificar. Nada en Scheme obliga a respetar la frontera; es una disciplina de quien
escribe: el principio de abstracción de datos de la sección 2.8.

**Otras soluciones.** `asociacion-de` es `assoc` escrita con el selector: devuelve la asociación
entera o `#f`, y `valor-de` le aplica `asociacion-valor` con la flecha de `cond`, como
`valor-de-con-assoc` del texto.

::: solucion 3-9-02 con-asociacion-de
:::

**Lo que Verificar no ve.** En las dos representaciones la clave está en el `car`, así que una
`valor-de` que use `car` en lugar de `asociacion-clave` pasa las pruebas. Una tercera representación,
con el valor adelante, `(valor . clave)`, la descubriría: queda para probar a mano.

## Ejercicio 3-9-03 — Atributos y valores {#ejercicio-3-9-03}

**Ejemplos primero.** `(asociadas '(marca modelo puertas) '("Rayo" "Turbo" 5))` es
`((marca . "Rayo") (modelo . "Turbo") (puertas . 5))`. Si sobran valores o claves, se descartan:
`(asociadas '(marca) '("Rayo" "Turbo"))` es `((marca . "Rayo"))`.

**Por qué no alcanza `cremallera`.** `(cremallera '(marca) '("Rayo"))` da `((marca "Rayo"))`, una lista
de listas de dos. Como tabla, eso no sirve tal cual: el `cdr` de `(marca "Rayo")` es `("Rayo")`, no
`"Rayo"`, y `valor-de` devolvería una lista. Hace falta otra función, `asociadas`, que arme pares con
punto.

**El diseño en cuatro pasos.** Es `cremallera` con un cambio en la combinación.

1. **Un ejemplo.** `(marca modelo)` y `("Rayo" "Turbo")` dan `((marca . "Rayo") (modelo . "Turbo"))`.
2. **Cabeza y cola.** Las cabezas son `marca` y `"Rayo"`; las colas, `(modelo)` y `("Turbo")`.
3. **El resultado sobre las colas.** `((modelo . "Turbo"))`.
4. **Cómo combinar.** Poner adelante el par `(cons 'marca "Rayo")`. `cremallera` ponía
   `(list 'marca "Rayo")`: es la única diferencia.

El caso base es el de `cremallera`: si cualquiera de las dos listas se terminó, no hay más pares.

**`pista` y `persona`.** Las dos fijan la lista de claves y arman la de valores con `list`. `persona`
pregunta antes si la edad es un número, y si no lo es devuelve `#f`, como la función del ejercicio
de origen.

::: solucion 3-9-03
:::

**Las filas para escribir.** La pista literal lleva, dentro del `quote`, cada clave como símbolo y cada
dato tal cual: las cadenas entre comillas, el número y `#f`. Las otras dos filas buscan en `p` con
`assq`, que alcanza porque las claves son símbolos, y toman el `cdr` del par encontrado.

**Ambigüedades del enunciado.** `persona` solo pregunta `number?`: acepta una edad de -3 o de 2.5.
Pedir un natural sería `(and (integer? edad) (>= edad 0))`, con el cuidado de que `integer?` va
primero, porque `>=` da un error con un dato que no es un número. Y si las listas de `asociadas` tienen
distinto largo, el enunciado elige descartar lo que sobra, como `cremallera`; otra decisión razonable
sería considerarlo un error.

**Otras soluciones.** `asociadas` sin recursión propia: `cremallera` arma las listas de dos, y `map`
convierte cada una en un par. `persona` con `and`: si `(number? edad)` es `#f`, el `and` vale `#f`; si
no, vale su última expresión, la tabla.

::: solucion 3-9-03 desde-cremallera
:::

**Referencias.** Las pistas de música vuelven en el ejercicio 3-9-20, con las mismas cuatro claves.

## Ejercicio 3-9-04 — Claves de todo tipo {#ejercicio-3-9-04}

**Ejemplos primero.** Si un comercio baja el precio y el vecino lo mantiene, se lleva los clientes:
`(ganancia 'baja 'mantiene ganancias)` es 6. `(costo '(x + y * z) costos)` es 1 + 3 = 4: `x`, `y` y
`z` no están en la tabla y cuestan 0.

**Qué búsqueda sirve.** `ganancia` arma la clave con `(list mia otra)`, una lista **nueva**. La clave
de la tabla es otra lista, con los mismos elementos. `assq` compara con `eq?`, que pregunta si son el
mismo par: no lo son, y responde `#f`. `assv` compara con `eqv?`, que para pares hace lo mismo.
`assoc` compara con `equal?`, que mira las listas elemento por elemento: es la única que sirve. Las
filas para predecir lo muestran, y también que con símbolos como claves `assq` alcanza, porque dos
símbolos que se escriben igual son el mismo símbolo.

`assoc` devuelve el par `((baja mantiene) . 6)`, y `cdr` le saca la ganancia.

**`costo`, en cuatro pasos.** Es el molde «acumular» de la sección 3.4.

1. **Un ejemplo.** `(x + y)` cuesta 1.
2. **Cabeza y cola.** `x` y `(+ y)`.
3. **El resultado sobre la cola.** `(+ y)` cuesta 1.
4. **Cómo combinar.** Sumar el costo de `x`, que es 0 porque no está: `(valor-de 'x costos 0)`.

El valor por omisión de `valor-de` resuelve el caso «el símbolo no está» sin una cláusula aparte. Con
la lista vacía, el costo es 0, el neutro de la suma.

```text
(costo '(x + y) costos)
= (+ 0 (costo '(+ y) costos))
= (+ 0 (+ 1 (costo '(y) costos)))
= (+ 0 (+ 1 (+ 0 (costo '() costos))))
= (+ 0 (+ 1 (+ 0 0)))
= 1
```

::: solucion 3-9-04
:::

**Ambigüedad del enunciado.** No dice qué pasa con una jugada que no está en la tabla. Con `assoc`,
`(ganancia 'sube 'baja ganancias)` toma el `cdr` de `#f`, que es un error (última fila para
predecir). Con `valor-de` y 0 por omisión, vale 0. Las pruebas no lo preguntan.

**Otras soluciones.** `ganancia` con `valor-de`, que también compara con `equal?`, y `costo` con
`assq` y la flecha de `cond`: si el símbolo está, el par pasa a la `lambda`, que suma su `cdr` al
costo del resto; si no, se sigue con el resto.

::: solucion 3-9-04 con-valor-de
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `ganancia` usa `assoc`, `valor-de`
o una búsqueda propia. Sí descubren una `ganancia` escrita con `assq`, que nunca encuentra la clave.

## Ejercicio 3-9-05 — La lluvia de cada mes {#ejercicio-3-9-05}

**Ejemplos primero.** `(lluvia-de-meses '(enero febrero) lluvias)` es 130 + 115 = 245. Con
`(diciembre enero febrero)`, el verano, es 370.

**La recursión va sobre la tabla.** Cada par de la tabla es un mes con su lluvia. Los casos salen de
la forma de la tabla:

- la tabla vacía: no queda ningún mes, y la lluvia es 0;
- el mes del primer par está entre los pedidos: su lluvia se suma a la del resto de la tabla;
- no está: se sigue con el resto de la tabla.

**Cada hueco.**

- **El caso base** es 0, el neutro de la suma: la lluvia de ningún mes.
- **El primer argumento de `member`** es el **mes** del primer par, `(car (car tabla))`. Una versión
  intermedia pone `(car tabla)`: pregunta si el par `(enero . 130)` está en `(enero febrero)`, que
  nunca es cierto, y la función devuelve 0 para cualquier pedido.
- **Las llamadas recursivas** reciben `meses` y `(cdr tabla)`: los meses pedidos no cambian, y la
  tabla avanza un par. Si se pasara `(cdr meses)`, la lista de pedidos se achicaría con cada par de la
  tabla, aunque su primer mes todavía no haya aparecido.

```text
(lluvia-de-meses '(febrero) '((enero . 130) (febrero . 115) (marzo . 140)))
= (lluvia-de-meses '(febrero) '((febrero . 115) (marzo . 140)))
= (+ 115 (lluvia-de-meses '(febrero) '((marzo . 140))))
= (+ 115 (lluvia-de-meses '(febrero) '()))
= (+ 115 0)
= 115
```

::: solucion 3-9-05
:::

**Ambigüedad del enunciado.** ¿Qué pasa si un mes se pide dos veces? Con la recursión sobre la tabla,
`(lluvia-de-meses '(enero enero) lluvias)` es 130: cada par de la tabla cuenta una vez. Con la
recursión sobre los meses, de la otra solución, es 260. Un mes que no está en la tabla, como
`brumario`, no suma nada en las dos. Las pruebas no piden meses repetidos.

**Otras soluciones.** La recursión sobre la lista de meses: la lluvia de cada uno se busca en la tabla
con `valor-de`, con 0 por omisión. Una recorre la tabla una vez y pregunta `member` en cada par; la
otra recorre la tabla una vez por cada mes pedido. Cuál trabaja menos depende de cuántos meses se
piden: la sección 3.10 lo cuenta.

::: solucion 3-9-05 sobre-los-meses
:::

## Ejercicio 3-9-06 — La imagen por una tabla {#ejercicio-3-9-06}

**Ejemplos primero.** Con `comisiones`, que asigna a Ana y a Carla la comisión 2, a Bruno la 1 y a
Darío la 3:

- la imagen de `(ana carla)` es `(2)`: dos claves, un solo valor;
- la imagen de `(ana bruno dario)` tiene el 2, el 1 y el 3, en algún orden;
- la imagen de `(eva)` es vacía, porque Eva no está en la tabla.

**Dos pasos.** Primero, los valores de las claves, con repetidos: para `(ana carla)`, `(2 2)`. Después,
`sin-repetidos`, del ejercicio 3-8-01, deja cada uno una vez. El primer paso es `valores`, y se
diseña en cuatro pasos:

1. **Un ejemplo.** `(ana eva carla)` da `(2 2)`.
2. **Cabeza y cola.** `ana` y `(eva carla)`.
3. **El resultado sobre la cola.** `(2)`: Eva no aporta nada, y Carla aporta un 2.
4. **Cómo combinar.** Si la cabeza está en la tabla, su valor va adelante: `(2 2)`. Si no, el
   resultado es el de la cola.

`assoc` dice si la clave está y, a la vez, da el par. La flecha de `cond` se lo pasa a una `lambda`
que pone su `cdr` adelante del resto.

::: solucion 3-9-06
:::

**¿Qué hacer con una clave que no está?** MacLennan deja la pregunta abierta. Hay tres respuestas:

- **Saltearla**, la del enunciado: la imagen es la del conjunto de las claves que sí están. Sirve
  cuando el conjunto puede pedir más de lo que la tabla sabe, y nunca inventa un valor.
- **Dar un error**, porque una clave fuera del dominio no tiene valor. Es lo que hace `fapply` de
  MacLennan, y conviene cuando una clave que falta indica un error en otra parte del programa: se
  detecta en el lugar.
- **Usar un valor por omisión**, como `valor-de`. La imagen tendría un valor que no le corresponde a
  ninguna clave, como `sin-comision`. Sirve si la tabla describe una función total con unos pocos
  casos y un valor para el resto, como «está casada con» en el texto.

**El orden.** La imagen sale en el orden de la primera aparición de cada valor: `(2 1 3)` para
`(ana bruno dario)`. Como es un conjunto, cualquier orden sirve, y las pruebas ordenan el resultado
antes de compararlo.

**Otras soluciones.** La recursión sobre la tabla, en lugar de sobre las claves: se queda el valor de
cada par cuya clave pertenece al conjunto, si no estaba ya en el resultado del resto. No necesita
`sin-repetidos`, pero sí que la tabla no tenga pares tapados: con `((ana . 5) (ana . 2))`, la imagen
de `(ana)` sería `(5 2)`, con el valor tapado incluido.

::: solucion 3-9-06 sobre-la-tabla
:::

## Ejercicio 3-9-07 — Quitar una clave {#ejercicio-3-9-07}

**Ejemplos primero.** En `((bruno . bruni) (ana . anita) (bruno . beto))`, `sin-clave` del texto
quita solo el primer par de Bruno, y Bruno vuelve a ser «beto». `sin-pares-de` quita los dos:
`((ana . anita))`. Si la clave no está, las dos devuelven una tabla igual.

**La versión intermedia que falla.** Los huecos se pueden llenar copiando `sin-clave`: el caso base da
`'()`, el par de la clave da `(cdr tabla)`, y el `else` pone el primer par delante de la llamada
recursiva. Pasa las pruebas en que la clave aparece una sola vez, y falla en las que tiene un par
tapado: lo deja a la vista. El problema está en el segundo caso, que devuelve el resto **sin
mirarlo**.

**La corrección.** Al encontrar un par de la clave, se lo saltea y se sigue buscando en el resto: el
segundo hueco es `(sin-pares-de clave (cdr tabla))`. Es el molde «filtrar» de la sección 3.5, el de
`sin-todos`, con la pregunta hecha sobre el `car` de cada par.

::: solucion 3-9-07
:::

**La agenda plana.** `(ana 4561 bruno 4417 ana 4990)` es una tabla escrita sin pares: cada nombre va
seguido de su número. La recursión avanza de a **dos** elementos, con `(cdr (cdr agenda))`, y tiene tres
casos:

- la agenda vacía da la vacía;
- si el primer nombre es el buscado, se saltean el nombre y su número;
- si no, los dos se quedan, delante de la agenda que resulta del resto.

```text
(agenda-sin 'ana '(ana 4561 bruno 4417 ana 4990))
= (agenda-sin 'ana '(bruno 4417 ana 4990))
= (cons 'bruno (cons 4417 (agenda-sin 'ana '(ana 4990))))
= (cons 'bruno (cons 4417 (agenda-sin 'ana '())))
= (bruno 4417)
```

Una recursión que avance de a uno también da bien estos ejemplos, pero por una razón ajena al
problema: compara con `ana` también los números, y funciona solo porque un número nunca es igual a un
símbolo. Con nombres y números del mismo tipo, por ejemplo cadenas, podría tomar un número por un
nombre.

**Ambigüedad del enunciado.** Una agenda de largo impar, con un nombre sin número, no es una agenda:
`(cdr (cdr '(ana)))` da un error. El enunciado supone que siempre vienen de a dos.

**Otras soluciones.** `sin-pares-de` con `sin-clave` del texto: mientras la clave esté (`assoc` lo
dice), se quita su primer par. No es una recursión estructural, porque la llamada no recibe el resto
de la tabla sino otra tabla; termina porque cada vuelta la tabla tiene un par menos. Y `agenda-sin`
sin recorrer de a dos: la agenda se convierte en tabla, se le quitan los pares, y se vuelve a aplanar.

::: solucion 3-9-07 repitiendo-sin-clave
:::

## Ejercicio 3-9-08 — Posiciones sobre otra tabla {#ejercicio-3-9-08}

**Ejemplos primero.** El equipo tiene a Ana con la 1, a Bruna con la 2 y a Celia con la 3. Si llegan
Dora y Eva, reciben la 4 y la 5. Con el acumulador, el recorrido es así:

| `nombres` | `n` | `tabla` |
|---|---|---|
| `(dora eva)` | 4 | `((ana . 1) (bruna . 2) (celia . 3))` |
| `(eva)` | 5 | `((dora . 4) (ana . 1) (bruna . 2) (celia . 3))` |
| `()` | 6 | `((eva . 5) (dora . 4) (ana . 1) (bruna . 2) (celia . 3))` |

**Invariante.** `(numeradas-sobre nombres n tabla)` es `tabla` con cada nombre de `nombres` asociado a
`n`, `n + 1`, …, agregado adelante. Cada vuelta mantiene esa promesa: pasa un nombre a la tabla con el
número `n`, y al siguiente le toca `n + 1`. Cuando no quedan nombres, la tabla es la respuesta.

**`equipo-ampliado`.** Como las camisetas van de 1 en adelante sin huecos, el número que sigue al
último es el largo del equipo más uno.

::: solucion 3-9-08
:::

**El orden de los pares.** El acumulador deja a Eva antes que a Dora: la última que llegó queda
primera, como la `invertida` de la sección 3.7. Para la tabla no importa, porque cada jugadora tiene
un solo número. Las pruebas ordenan los pares por número antes de comparar, o buscan cada nombre con
`assq`.

**La tabla vieja no se copia.** Cada `cons` agrega un par adelante de la tabla que recibe: la tabla de
partida queda entera como cola del resultado, compartida, como en el ejemplo 3-9-actualizar. Una
prueba lo comprueba con `eq?`, después de saltear los dos pares nuevos con `list-tail`.

**Otras soluciones.** El proceso recursivo: cada nombre espera a que se numeren los siguientes, y se
pone adelante. Las nuevas quedan en el orden en que llegaron, y la tabla vieja sigue siendo la cola.

::: solucion 3-9-08 recursiva
:::

**Lo que Verificar no ve.** Las pruebas no distinguen el proceso iterativo del recursivo: las dos
versiones pasan. Que la llamada esté en posición de cola lo revisa quien lee el código.

**Referencias.** La idea viene de *Concrete Abstractions*, que construye así la tabla de posiciones de
las variables de una clase: la de la clase madre, con las nuevas agregadas encima a partir del primer
número libre.

## Ejercicio 3-9-09 — Las reglas de las tablas {#ejercicio-3-9-09}

**De las palabras a las expresiones.** Cada regla dice que dos expresiones valen lo mismo, y el
predicado las compara con `equal?`:

| Predicado | La regla |
|---|---|
| `vacia-da-por-omision?` | `(valor-de k tabla-vacia d)` es `d` |
| `encuentra-lo-puesto?` | `(valor-de k (extendida k v t) d)` es `v` |
| `respeta-las-otras?` | `(valor-de j (extendida k v t) d)` es `(valor-de j t d)`, si `j` no es `k` |
| `quitar-deshace-extender?` | `(sin-clave k (extendida k v t))` es `t` |

Las tres primeras definen `valor-de` sobre cualquier tabla armada con `tabla-vacia` y `extendida`: una
para la vacía, y dos para una extendida, según la clave buscada sea la de la extensión o no.

**La versión intermedia que falla.** `respeta-las-otras?` escrita como las demás, con un solo `equal?`,
da `#f` con `(respeta-las-otras? 'bruno 'bruno 'bruni apodos 'nada)`: buscar a Bruno en la tabla
extendida da `bruni`, y en `apodos`, `beto`. Pero la regla no habla de ese caso: dice «si `j` no es
`k`». Una regla con condición se cumple cuando la condición es falsa, y por eso el predicado empieza
con `(or (equal? j k) …)`.

::: solucion 3-9-09
:::

**Los mutantes.** Verificar prueba los predicados con versiones equivocadas de las operaciones. Cada
una rompe una regla, y el predicado de esa regla tiene que responder `#f`:

| La versión equivocada | La descubre |
|---|---|
| `valor-de` nunca encuentra nada | `encuentra-lo-puesto?`: da `nada` en lugar de `anita` |
| `valor-de` da el último par de la clave | `encuentra-lo-puesto?`: da el par tapado, `beto` |
| `valor-de` no mira la clave | `respeta-las-otras?`: buscar a Carla da `bruni` |
| `valor-de` da `#f` en la vacía | `vacia-da-por-omision?` |
| `extendida` agrega al final | `encuentra-lo-puesto?` y `quitar-deshace-extender?` |
| `sin-clave` quita todos los pares | `quitar-deshace-extender?`, con una clave que ya estaba |

Ninguna regla sola descubre todos los errores: el mutante que no mira la clave pasa
`encuentra-lo-puesto?`, porque el par recién puesto es el primero. Por eso una especificación tiene
varias reglas.

**Las tablas literales.** En MacLennan, una tabla escrita por extensión, como `[ana ↦ anita, bruno ↦
beto]`, es una abreviatura de extensiones encadenadas sobre la vacía. Con las listas de asociación,
la regla de reescritura es: `'()` es `tabla-vacia`, y una lista que empieza con el par `(k . v)` es
`(extendida k v resto)`. Pero su extender es más estricto que `extendida`: solo está definido si la
clave **no** está en la tabla. Por eso las claves de una tabla literal tienen que ser distintas: una
clave repetida sería una extensión ilegal. `extendida` tolera la repetición y tapa el par viejo, así que
en Scheme una lista con una clave repetida es una tabla válida; pero tiene un par que nunca se
encuentra, y su `dominio` repite la clave.

**Las reglas en palabras.** La primera dice que la tabla vacía no sabe nada; la segunda, que lo último
que se puso es lo que se encuentra; la tercera, que poner algo no cambia lo que se sabía de las otras
claves; la cuarta, que quitar lo que se acaba de poner vuelve atrás.

**Al revés: extender lo quitado.** Las filas para predecir buscan un contraejemplo de la regla
inversa, `(extendida k v (sin-clave k t))` es `t`:

- con Ana, que es la primera, y su mismo valor, la lista vuelve a ser `apodos`;
- con Bruno y su mismo valor, la función es la misma, pero la lista no: el par vuelve adelante;
- con Bruno y otro valor, ni la lista ni la función: Bruno pasa a ser `bruni`. Es el contraejemplo;
- con una clave que no estaba, la tabla gana un par.

Como función, la regla inversa vale solo si la clave estaba con ese mismo valor (la respuesta de la
tabla para clasificar); como lista, además, el par tenía que ser el primero. La regla directa sí vale
siempre con `extendida`, pero no con `sobrescrita`: sobrescribir tira el par viejo, y quitar el nuevo
no lo trae de vuelta.

**Otras soluciones.** Las mismas reglas, escritas como pruebas con `probar` para unos datos fijos.
Cada prueba comprueba un caso; un predicado, en cambio, recibe los datos y sirve para cualquier caso:

```scheme
(define tabla-vacia '())

(define (extendida clave valor tabla)
  (cons (cons clave valor) tabla))

(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define (sin-clave clave tabla)
  (cond ((null? tabla) '())
        ((equal? (car (car tabla)) clave) (cdr tabla))
        (else (cons (car tabla) (sin-clave clave (cdr tabla))))))

(define apodos '((ana . anita) (bruno . beto) (carla . caro)))

(probar "la vacía da el valor por omisión" (valor-de 'ana tabla-vacia 'nada) 'nada)
(probar "lo puesto se encuentra" (valor-de 'bruno (extendida 'bruno 'bruni apodos) 'nada) 'bruni)
(probar "extender no cambia las otras"
        (valor-de 'carla (extendida 'bruno 'bruni apodos) 'nada)
        (valor-de 'carla apodos 'nada))
(probar "quitar deshace extender" (sin-clave 'bruno (extendida 'bruno 'bruni apodos)) apodos)
```

## Ejercicio 3-9-10 — El cajón de medias {#ejercicio-3-9-10}

**Ejemplos primero.** En un cajón con `gris`, `negro` y `gris`, las dos grises forman un par y la
negra queda sola: hay una media sin par. Con `(gris negro negro gris)`, todo se empareja. Con
`(gris negro)` quedan dos sueltas, una de cada color, aunque el total sea par. El cajón vacío no
tiene ninguna media suelta.

**Una versión intermedia que falla.** La primera idea es contar todas las medias y preguntar si son
impares:

```scheme
(define (hay-media-sin-par? cajon)
  (odd? (length cajon)))

(hay-media-sin-par? '(gris negro))
```

Da `#f`, y hay dos medias sueltas: un total par no dice que cada color sea par. Además usa `length`
sobre el cajón, que cuenta medias solo si el cajón es una lista de colores; con la tabla
`((gris . 4) (negro . 1))`, `length` cuenta colores, y da 2. Una función que mira la representación
se rompe cuando la representación cambia.

**Los casos, desde la interfaz.** La pregunta es por color: ¿alguno tiene una cantidad impar? La
interfaz da los colores, un conjunto, y la cantidad de cada uno. Así que la recursión va sobre la
lista de colores, con el molde «buscar» de la sección 3.2:

1. **Un ejemplo.** Con `(gris negro gris)`, los colores son `(gris negro)`.
2. **Cabeza y cola.** `gris` delante de `(negro)`.
3. **El resultado sobre la cola.** `negro` tiene una media: impar, la respuesta es `#t`.
4. **Cómo combinar.** Si `gris` ya tiene una cantidad impar, la respuesta es `#t` sin mirar el
   resto; si no, es la del resto. Una lista de colores vacía no tiene ninguno impar.

`alguno-impar?` recibe los colores que faltan revisar y el cajón, para pedirle las cantidades;
`hay-media-sin-par?` la llama con todos.

**La segunda representación.** Con el cajón como tabla color–cantidad, las cuatro operaciones son las
de la sección: `cajon-vacio` sigue siendo `'()`; `con-una-media` es `anotada` de la tabla de
frecuencias, la cuenta del color sobrescrita con uno más; `colores` es el dominio, que ya es un
conjunto porque `sobrescrita` nunca deja dos pares del mismo color; y `cantidad` es `valor-de` con 0
por omisión.

::: solucion 3-9-10
:::

**Dos representaciones, una función.** `hay-media-sin-par?` no cambió ni una letra: solo pregunta
`colores` y `cantidad`, y cada representación los responde a su manera. La lista de colores agrega una
media con un `cons` y cuenta recorriendo todo el cajón; la tabla trabaja más al agregar, porque busca
el color, y menos al contar, porque cada color está una sola vez. Cuál conviene depende de qué se hace
más seguido; la sección 3.10 cuenta esos pasos.

**Lo que Verificar no ve.** Las pruebas cambian la representación por la lista de colores y vuelven a
llamar a `hay-media-sin-par?`: si la función usa `car`, `cdr` o `length` sobre el cajón en lugar de la
interfaz, lo más probable es que falle con una de las dos. Pero no hay forma de mirar el código: una
función que acierte con las dos representaciones por otro camino también pasa.

**Otras soluciones.** Primero los colores impares, con el molde «filtrar», y después la pregunta de si
hay alguno:

::: solucion 3-9-10 con-los-impares
:::

Recorre todos los colores aunque el primero ya responda; `alguno-impar?` se detiene en el primero
impar.

**Referencias.** El ejercicio 2-8-17 hizo lo mismo con una secuencia, y la sección 3.8 con los
conjuntos con y sin repetidos. El tipo abstracto de una asociación, en el ejercicio 3-9-02, aplica la
misma idea a cada par de una tabla.

## Ejercicio 3-9-11 — De grupos a integrantes {#ejercicio-3-9-11}

**Ejemplos primero.** El grupo `alfa` tiene a Ana y a Darío; `beta`, a Bruno; `gamma`, a Carla, Eva y
Fede. La tabla inversa empieza con `(ana . alfa)` y `(dario . alfa)`, sigue con `(bruno . beta)` y
termina con los tres de `gamma`. Un grupo sin integrantes no aporta ningún par, y la tabla vacía da
la vacía.

**No es la `inversa` de la sección.** `inversa` da vuelta cada par: aplicada a `grupos`, daría
`((ana dario) . alfa)`, una lista de personas como clave. Aquí cada par de la entrada se convierte en
**varios** pares de la salida, uno por integrante. Cada persona está en un solo grupo, así que el
resultado es una función: cada integrante tiene un solo grupo.

**Dos recursiones.** Conviene separar el trabajo en dos funciones:

- `con-su-grupo` recibe un grupo y la lista de sus integrantes, y asocia cada integrante con el
  grupo: el molde «transformar» de la sección 3.5, con `asociacion` en lugar de `cons`.
- `grupo-de-cada-integrante` recorre la tabla. El diseño en cuatro pasos:
  1. **Un ejemplo.** `grupos` da los seis pares de arriba.
  2. **Cabeza y cola.** La asociación de `alfa` delante de las de `beta` y `gamma`.
  3. **El resultado sobre la cola.** Los cuatro pares de Bruno, Carla, Eva y Fede.
  4. **Cómo combinar.** Los pares de `alfa`, que da `con-su-grupo`, **delante** de esa lista. Son
     varios pares, no uno: `append`, no `cons`.

**El tipo abstracto.** La asociación de la tabla se lee con `asociacion-clave` (el grupo) y
`asociacion-valor` (la lista de integrantes), y cada par nuevo se arma con `asociacion`. Si se escribe
`(cdr (car tabla))` en lugar de `(asociacion-valor (car tabla))`, o `cons` en lugar de `asociacion`,
la función da lo mismo con los pares con punto; pero cuando Verificar cambia la representación por
listas de dos elementos, `(cdr '(alfa (ana dario)))` ya no es la lista de integrantes sino
`((ana dario))`, la lista que la contiene, y las dos últimas pruebas fallan.

::: solucion 3-9-11
:::

**Lo que Verificar no ve.** Las pruebas detectan un `car` o un `cdr` que lee una asociación, porque con
la otra representación dan otro resultado. No detectan uno que no cambie el resultado en ninguna de
las dos, como un `car` sobre una asociación para leer su clave, que en las dos representaciones es el
`car`. La regla es de forma: en el código del cliente, ninguna asociación se lee sin sus selectores.

**Otras soluciones.** `append` recorre otra vez los pares de cada grupo. `con-su-grupo-sobre` los arma
directamente delante del resto, que recibe como argumento: es la idea de `invertida-sobre` de la
sección 3.7, un argumento que dice qué va al final en lugar de `'()`.

::: solucion 3-9-11 sobre-el-resto
:::

**Referencias.** `inversa`, en el ejemplo `3-9-relaciones`, invierte pares uno a uno. Si una persona
estuviera en dos grupos, la tabla inversa no sería una función: `funcion?`, del mismo ejemplo, lo
detecta, y `valor-de` respondería con el primer grupo.

## Ejercicio 3-9-12 — Sumar votos {#ejercicio-3-9-12}

**Ejemplos primero.** Con la tabla `((ana . 5) (beto . 7))`, sumarle 10 votos a Beto da
`((ana . 5) (beto . 17))`: el par de Beto cambia y queda en su lugar. Sumarle 4 a Carla, que no
estaba, da `((ana . 5) (beto . 7) (carla . 4))`. En la tabla vacía, el candidato entra con sus votos.

**`con-votos-sumados` es `sobrescrita` con una suma.** Los casos son los de `sobrescrita`, del ejemplo
`3-9-actualizar`: la tabla vacía, donde el candidato se agrega; un primer par del candidato, que se
reemplaza; y un primer par de otro, que se conserva delante del resultado sobre el resto. La única
diferencia está en el segundo caso: el par nuevo no tiene los votos del acta sino su suma con los que
ya tenía, el `cdr` del par viejo.

**`escrutinio`, como `frecuencias`.** Es el método de diferencias del ejemplo `3-9-frecuencias`:

1. **Un ejemplo.** Las actas `((ana . 3) (beto . 2) (ana . 4))` dan Ana 7 y Beto 2.
2. **Cabeza y cola.** El acta `(ana . 3)` delante de `((beto . 2) (ana . 4))`.
3. **El resultado sobre la cola.** El escrutinio del resto es una tabla con Beto 2 y Ana 4.
4. **Cómo combinar.** ¿Qué diferencia hace la primera acta? Tres votos más para Ana:
   `con-votos-sumados` con su candidato y sus votos, sobre el escrutinio del resto.

Con la lista vacía de actas, la tabla es la vacía.

::: solucion 3-9-12
:::

**El orden de la tabla.** Como en `frecuencias`, la tabla se arma desde la última acta, y los
candidatos quedan en el orden en que aparecen leyendo las actas desde el final: con las actas del
archivo, Carla, Beto y Ana. El enunciado no pide un orden, y las pruebas ordenan la tabla por nombre
antes de compararla.

**Una elección, dos formas.** El ejercicio 3-7-22 sumaba esta misma elección: Ana 545, Beto 440 y
Carla 565. Allí los votos de cada candidato llegaban juntos, en un solo registro `(ana 120 340 85)`, y
alcanzaba sumar cada registro; no hacía falta tabla. Aquí llegan mezclados, y la tabla guarda lo que se
lleva contado de cada uno mientras se recorren las actas. Con el escrutinio hecho, el ganador se busca
como en `ganador-desde` de 3-7-22, con el mejor par visto como acumulador, comparando el `cdr` de cada
par de la tabla.

**Otras soluciones.** `con-votos-sumados` con las funciones de la sección, como `anotada`: buscar los
votos que ya tiene, con 0 por omisión, y sobrescribirlos con la suma. Es más corta, y recorre la tabla
dos veces:

::: solucion 3-9-12 con-sobrescrita
:::

El escrutinio también se puede llevar en un acumulador: la tabla de las actas ya recorridas, que
recibe cada acta nueva. La llamada está en posición de cola, y la tabla queda en el orden en que los
candidatos aparecen por primera vez:

::: solucion 3-9-12 de-cola
:::

## Ejercicio 3-9-13 — Una ruta circular {#ejercicio-3-9-13}

**Ejemplos primero.** El puente está en el kilómetro 4 y el club en el 15: entre los dos hay 11
kilómetros por el lado directo, y 32 − 11 = 21 por el otro. La respuesta es 11. La terminal está en
el 0 y el camping en el 27: por el lado directo son 27, pero dando la vuelta por el otro lado son
solo 5. Entre el puente y el camping, 23 por un lado y 9 por el otro, cruzando la terminal.

**Separar la geometría de la tabla.** El cálculo tiene dos partes que no se mezclan:

- **Buscar en la tabla** a qué kilómetro está cada parada: `kilometro`, con `assq`. Si la parada no
  está, `assq` devuelve `#f`, y `(cdr #f)` es el error que pide el enunciado.
- **Medir en la vuelta** entre dos kilómetros: `distancia-en-la-vuelta`. La diferencia, en valor
  absoluto, es lo que se recorre por un lado; lo que falta para completar la vuelta, por el otro. La
  respuesta es el menor de los dos.

`distancia-entre` las compone. `distancia-en-la-vuelta` no sabe nada de paradas, y por eso sirve
también para la segunda función, que mide desde un punto que no es una parada.

**`parada-cercana`, el molde del mejor.** Hay que recorrer la tabla buscando el par cuya distancia al
punto sea la menor. Como en `maximo` del ejercicio 3-7-22, la tabla no puede ser vacía, y el caso base
es la tabla de un solo par:

1. **Un ejemplo.** Desde el kilómetro 12, el faro (9) y el club (15) están a 3; la respuesta es el
   faro, que va primero.
2. **Cabeza y cola.** La terminal delante de las otras cinco paradas.
3. **El resultado sobre la cola.** El par más cercano del resto, `(faro . 9)`.
4. **Cómo combinar.** Si la terminal está a la misma distancia o más cerca que ese par, gana la
   terminal; si no, el del resto. El `<=` resuelve los empates a favor del primero: con `<`, ganaría
   el último de los empatados, y la prueba del empate fallaría.

`par-cercano` devuelve el par, porque la comparación necesita su kilómetro; `parada-cercana` toma su
`car`.

::: solucion 3-9-13
:::

**Ambigüedades del enunciado.** «Por el lado más corto» supone que el autobús puede ir en los dos
sentidos; si fuera en uno solo, la distancia de `a` a `b` no sería la de `b` a `a`. En una ruta de 10
kilómetros con paradas en el 0 y el 5, los dos lados miden lo mismo, y la respuesta es 5 cualquiera
sea el lado.

**Otras soluciones.** `parada-cercana` con un acumulador: el mejor par visto hasta ahora, que solo se
cambia por uno **estrictamente** más cercano. Así el primero de los empatados se queda, y el proceso
es iterativo:

::: solucion 3-9-13 con-acumulador
:::

**Referencias.** `kilometro` es `valor-de` sin valor por omisión: se prefiere el error, porque una
distancia inventada para una parada que no existe sería peor que ninguna. El ejemplo
`3-9-asociacion` discute esa elección.

## Ejercicio 3-9-14 — Libreta telefónica {#ejercicio-3-9-14}

**Ejemplos primero.** En la libreta del archivo, Bruno figura y Carla no. El teléfono de Darío es
`"11-4802-5566"`, y el de Carla, `#f`. Agregar a Carla la pone entre Bruno y Darío, su lugar en el
diccionario; agregar a Bruno con otro número cambia su par, en el mismo lugar.

**Los casos, con el orden.** En una tabla cualquiera, buscar tiene tres casos, los de `valor-de`: la
tabla vacía, la persona primera, y otra persona primera, que manda la búsqueda al resto. Con la
libreta ordenada hay un cuarto: si el nombre buscado va **antes** que el primero, ya no puede estar
más adelante, porque todos los que siguen van todavía después. Buscar a Carla se detiene en Darío,
sin mirar a Eva. Es la pregunta de `pertenece-ordenado?`, del ejemplo `3-8-ordenados`, con nombres en
lugar de números.

**Tres funciones con el mismo esqueleto.** `figura?` y `telefono-de` tienen los mismos cuatro casos;
solo cambia qué se responde al encontrar a la persona (`#t` o su teléfono). `con-telefono` también
los tiene, con otras respuestas:

- con la libreta vacía, la libreta de un solo par;
- con la persona primera, su par nuevo en el lugar del viejo, como `sobrescrita`;
- con un nombre que va antes del primero, el par nuevo **delante** de toda la libreta: es su lugar;
- con uno que va después, el primero se conserva y la persona se agrega al resto.

Son los casos de `agregado-en-orden`, del ejemplo `3-8-ordenados`, salvo el segundo: allí el número
que ya estaba deja el conjunto igual; aquí el par de la persona se reemplaza.

::: solucion 3-9-14
:::

**Lo que Verificar no ve.** Las pruebas comparan valores, y una búsqueda que recorre toda la libreta
sin aprovechar el orden da las mismas respuestas. La diferencia está en el trabajo, y la conjetura es
que, con un nombre que no está, la búsqueda que corta recorre en promedio la mitad de la libreta, y la
otra la recorre entera. La sección 3.10 cuenta los pasos de las dos.

**Otras soluciones.** `figura?` sin una recursión propia: una persona figura si `telefono-de` da un
teléfono. Como los teléfonos son cadenas, alcanza preguntar `string?`; si los valores de la tabla
pudieran ser `#f`, esa respuesta no distinguiría «no está» de «está con `#f`», el problema de la
tabla `asistio` de la sección.

::: solucion 3-9-14 con-telefono-de
:::

**Una búsqueda, muchas respuestas.** Las tres funciones repiten la búsqueda y cambian solo lo que hacen
al encontrar el nombre y al no encontrarlo. El capítulo 5 escribe una sola búsqueda que recibe, como
argumento, la acción que se aplica cuando encuentra, y devuelve una función de la persona y la libreta:
`figura?` y `telefono-de` salen de ella con dos acciones distintas. Las secciones 5.2 y 5.3 la
escriben, con funciones que reciben y devuelven funciones.

## Ejercicio 3-9-15 — Fusionar dos resúmenes {#ejercicio-3-9-15}

**Ejemplos primero.** Los resúmenes `((agua . 2) (pan . 3))` y `((pan . 2) (te . 4))` dan
`((agua . 2) (pan . 5) (te . 4))`: el agua y el té pasan como están, y el pan aparece una vez, con
3 + 2. Si un resumen es vacío, la fusión es el otro.

**Es una mezcla.** Los dos resúmenes están ordenados, como las dos listas de `mezcla` en la sección
3.6, y el resultado también tiene que estarlo. La idea es la misma: se miran los dos primeros pares,
el que va antes en el diccionario pasa adelante, y la fusión sigue con lo que queda.

**Una versión intermedia que falla.** `mezcla` copiada tal cual, con `palabra-anterior?` en lugar de
`<=` (el par de `a` va primero salvo que el de `b` vaya antes):

```scheme
(define (palabra-anterior? a b)
  (string<? (symbol->string (car a)) (symbol->string (car b))))

(define (fusionados a b)
  (cond ((null? a) b)
        ((null? b) a)
        ((palabra-anterior? (car b) (car a)) (cons (car b) (fusionados a (cdr b))))
        (else (cons (car a) (fusionados (cdr a) b)))))

(fusionados '((agua . 2) (pan . 3)) '((pan . 2) (te . 4)))
```

Da `((agua . 2) (pan . 3) (pan . 2) (te . 4))`: ordenado, pero con el pan dos veces. Para `mezcla`,
dos números iguales son dos elementos, y los dos se quedan; para un resumen, dos pares con la misma
palabra son **una** entrada, con la suma.

**Corregir los casos.** Entre los dos primeros pares hay tres situaciones, no dos:

- la misma palabra: un solo par con la suma de las cuentas, y **avanzan los dos** resúmenes;
- la de `a` va antes: su par pasa adelante, y avanza `a`;
- la de `b` va antes: su par pasa adelante, y avanza `b`.

Los dos casos base, con un resumen vacío, siguen siendo los de `mezcla`.

**El resumen de todos.** `resumen-de-todos` es la plantilla de la lista con `fusionados` como forma de
combinar: el primer resumen fusionado con el de los demás. La lista vacía de resúmenes da el resumen
vacío, que es neutro para `fusionados`, como el 0 para la suma.

::: solucion 3-9-15
:::

**Por qué conviene el orden.** Sin orden, juntar dos tablas de frecuencias obliga a buscar cada palabra
de una en toda la otra, como `anotada`. Con las dos ordenadas, cada paso de `fusionados` descarta al
menos un par, y alcanza con recorrer los dos resúmenes una vez. La sección 3.10 compara las dos
maneras.

**Otras soluciones.** Agregar los pares de `b` a `a` uno por uno, cada uno en su lugar, con
`con-cuenta-sumada`: es `agregado-en-orden` del ejemplo `3-8-ordenados`, con pares, y con la suma
cuando la palabra ya estaba. Es más simple de escribir, y vuelve a recorrer `a` desde el principio por
cada par de `b`.

::: solucion 3-9-15 por-insercion
:::

**Referencias.** El ejemplo `3-9-frecuencias` arma el resumen de un texto y lo ordena con
`palabra-anterior?`; con `fusionados`, el resumen de un libro es el de sus capítulos.

## Ejercicio 3-9-16 — Llamadas por franja {#ejercicio-3-9-16}

**Ejemplos primero.** En la madrugada hubo una llamada de 2 minutos; a la mañana, cinco que suman 29;
a la tarde, dos que suman 34; a la noche, cuatro de 6, que suman 24. La franja con más minutos es la
vespertina, y la de más llamadas, la matutina: dos preguntas, dos respuestas distintas.

**De arriba hacia abajo.** Las dos preguntas tienen la misma forma: a cada franja le corresponde un
número (los minutos, o la cantidad de llamadas), y se busca la franja del número mayor. Conviene
partir el problema en dos pasos y escribir primero la función principal, como si las piezas ya
existieran:

```scheme sin-ejecutar
(define (franja-con-mayor-duracion tabla)
  (clave-de-mayor-valor (minutos-por-franja tabla)))
```

Después se escribe cada pieza:

- **`minutos-por-franja`** convierte la tabla franja–lista en una tabla franja–número: el molde
  «transformar», que cambia la lista de cada par por su suma y conserva la franja. Con
  `((tarde 10 5) (noche 15))` da `((tarde . 15) (noche . 15))`.
- **`cantidad-por-franja`** hace lo mismo con `length` en lugar de la suma.
- **`clave-de-mayor-valor`** busca, en una tabla franja–número, la clave del par de mayor valor. Es
  `ganador-desde` del ejercicio 3-7-22: un acumulador con el mejor par visto hasta ahora, que empieza
  con el primero y solo se cambia por uno **estrictamente** mayor. Por eso, con un empate, gana el que
  apareció primero, como pide el enunciado. Con `>=`, ganaría el último de los empatados.

`clave-de-mayor-valor` no sabe nada de llamadas: sirve para cualquier tabla con valores numéricos,
como el escrutinio del ejercicio 3-9-12.

::: solucion 3-9-16
:::

**Ambigüedades del enunciado.** Con un empate, el enunciado elige la primera franja; otra decisión
razonable sería devolver todas las empatadas, en una lista. Una franja sin llamadas, como
`(madrugada)`, tiene una lista vacía: suma 0 y cantidad 0, sin un caso aparte.

**Otras soluciones.** Las dos funciones repiten el mismo recorrido y cambian solo la medida que aplican
a la lista de cada franja: `suma` o `length`. En Scheme, una función es un valor más, y se puede
pasar como argumento: `franja-con-mayor` recibe la medida y la aplica a cada lista. El recorrido es
uno solo, sin las tablas intermedias. El capítulo 5 hace de esta idea su tema, y escribe así casi
todos los moldes de este capítulo.

::: solucion 3-9-16 con-la-medida-como-argumento
:::

**De Haskell a R5RS.** En Haskell, la tupla `("matutina", [5, 12, 3, 8, 1])` tiene dos componentes,
y `fst` y `snd` los leen. En Scheme, el par `(matutina 5 12 3 8 1)` tiene la franja en el `car` y la
lista en el `cdr`: `car` y `cdr` hacen de `fst` y `snd`. Con los nombres de Haskell, la solución se
lee igual: `snd` de cada par, sumado o contado, y el `fst` del mayor.

## Ejercicio 3-9-17 — Tabla de posiciones {#ejercicio-3-9-17}

**Ejemplos primero.** En Rafaela llegaron Ortiz, Rossi, Castro, Vidal, Benítez, Mansilla y Lucero.
Ortiz suma 10, Rossi 6, y así hasta Mansilla, que suma 1; Lucero, séptimo, no suma, y su par es
`(lucero . 0)`. Sumando las tres carreras, Rossi junta 22, Ortiz 20 y Castro 16; Lucero y Mansilla
empatan con 4, y en la tabla Lucero va primero, por nombre.

**De arriba hacia abajo.** El problema tiene tres pasos, y conviene escribir primero cómo se componen:

```scheme sin-ejecutar
(define (tabla-de-posiciones carreras puntos)
  (sort (puntos-acumulados carreras puntos) antes-por-cuenta?))
```

La tabla de posiciones es la de los puntos acumulados, ordenada. Faltan dos piezas.

**Los puntos de una carrera.** La llegada es una lista de corredores, y el puesto de cada uno es su
posición en la lista. Como los contadores de la sección 3.7, un argumento lleva el puesto, que
empieza en 1 y crece con cada corredor: `puntos-desde` asocia el primero con los puntos de su puesto,
buscados con `valor-de` y 0 por omisión, y sigue con el resto en el puesto siguiente.
Con la lista vacía, la tabla es vacía.

**Los puntos acumulados.** Se resuelve igual que el escrutinio del ejercicio 3-9-12, con una carrera
en lugar de un acta:

1. **Un ejemplo.** Las tres carreras dan Rossi 22, Ortiz 20, y los demás.
2. **Cabeza y cola.** La carrera de Rafaela delante de las de Paraná y Olavarría.
3. **El resultado sobre la cola.** La tabla de esas dos: Rossi 16, Castro 12, Ortiz 10, …
4. **Cómo combinar.** Sumar a esa tabla cada par de los puntos de Rafaela: `tablas-sumadas`, que
   aplica `con-puntos-sumados` (el `con-votos-sumados` de 3-9-12) a cada par.

**El orden.** `puntos-acumulados` deja la tabla en un orden que depende de cómo se armó. `sort` la
ordena con `antes-por-cuenta?`, del ejemplo `3-9-frecuencias`, que compara los puntos y, con un
empate, los nombres. Como dos corredores nunca tienen el mismo nombre, la comparación siempre decide, y
el resultado no depende de cómo trabaja `sort` por dentro.

::: solucion 3-9-17
:::

**Ambigüedades del enunciado.** Un corredor que corrió y no sumó, como Lucero en Rafaela, ¿va en la
tabla? Aquí sí, con 0: corrió. Uno que no corrió una carrera, como Benítez en Olavarría, conserva lo
que sumó en las otras. El enunciado tampoco dice qué hacer con un empate en puntos; el orden por
nombre es una decisión, no un desempate deportivo, que usaría la cantidad de victorias.

**Otras soluciones.** Una sola tabla que recorre todas las carreras y todas las llegadas, como
acumulador: cada corredor suma sus puntos directamente en la tabla del campeonato, sin tablas por
carrera. Las dos llamadas están en posición de cola:

::: solucion 3-9-17 de-cola
:::

La otra manera es la de `frecuencias-por-conteo` en el ejemplo `3-9-frecuencias`: primero los
corredores, sin repetir, y después los puntos de cada uno, sumando carrera por carrera. Es la más
fácil de leer y la que más trabaja, porque arma la tabla de cada carrera una vez por corredor:

::: solucion 3-9-17 por-corredor
:::

**Referencias.** `puntos-desde` es el contador del ejercicio 3-9-08, que arma una tabla de nombres a
posiciones. El capítulo 5 escribe `tablas-sumadas` y `puntos-acumulados` como plegados.

## Ejercicio 3-9-18 — Un tipo abstracto senador {#ejercicio-3-9-18}

**Ejemplos primero.** `(senador "Ana Paz" 'chaco 'verde 1)` es la tabla
`((nombre . "Ana Paz") (provincia . chaco) (partido . verde) (mandatos . 1))`. Su provincia es
`chaco`; no es reelegida, porque lleva un solo mandato. `(con-partido ana 'azul)` es otra tabla, con
`(partido . azul)` en el lugar del par viejo; `ana` sigue siendo del partido verde.

**Un tipo abstracto.** Quien usa senadores no necesita saber que son tablas: le alcanzan el
constructor, que arma uno, y los selectores, que leen cada campo. Todo lo demás (`reelegido?`,
`con-partido`, `nombres-del-partido`) se escribe con esas piezas, y si mañana el senador pasa a ser
una lista de cuatro elementos, solo cambian el constructor y los selectores.

**El constructor y los selectores.** El constructor pone un par por campo, con `cons` y la clave
citada; cada selector busca su clave con `valor-de`, del texto. El valor por omisión no se usa nunca,
porque el constructor pone las cuatro claves.

**«Modificar» sin destruir.** `con-partido` no cambia el senador: devuelve uno nuevo con
`sobrescrita`, que reemplaza el par del partido en su lugar y deja los otros tres como estaban. Por
eso la tabla nueva sigue teniendo cuatro pares, y la vieja queda como estaba. `con-otro-mandato` lee los
mandatos con su selector y sobrescribe el par con uno más.

**Los del partido.** `nombres-del-partido` mezcla dos moldes de la sección 3.5: «filtrar» se queda con
los senadores del partido, y «transformar» toma de cada uno su nombre. Los partidos son símbolos, y
`eq?` alcanza para compararlos.

::: solucion 3-9-18
:::

**Una trampa: extender en lugar de sobrescribir.** Con `extendida`, el par nuevo del partido queda
adelante y el viejo, tapado: el selector encuentra el nuevo, así que `senador-partido` responde bien.
Pero la tabla tiene cinco pares, y la prueba «sigue con cuatro pares» falla. Un senador «modificado»
diez veces arrastraría diez pares tapados.

**Otras soluciones.** Los selectores pueden usar `assq`, que devuelve el par, y su `cdr`: como el
campo siempre está, el `cdr` nunca se aplica a `#f`. Y «modificar» puede hacerse sin `sobrescrita`,
rearmando el senador con el constructor: los tres campos que no cambian se copian con sus selectores.
Esta versión no sabe que el senador es una tabla: solo usa la interfaz.

::: solucion 3-9-18 con-assq
:::

**Referencias.** El ★ 3-9-01 guarda los datos de varios objetos en una sola base de ternas; aquí cada
objeto es su propia tabla. La sección 4.1 vuelve sobre los registros, con un selector por campo.

## Ejercicio 3-9-19 — Palabras por letra inicial {#ejercicio-3-9-19}

**Ejemplos primero.** En `("pan" "queso" "pera")`, dos palabras empiezan con `p` y una con `q`: la
cuenta es `((#\p . 2) (#\q . 1))`, en algún orden, y la inicial predominante es `(#\p . 2)`. Las
palabras por letra son `((#\p "pan" "pera") (#\q "queso"))`: cada clave tiene como valor una lista,
así que el par `(#\p . ("pan" "pera"))` se escribe como una lista que empieza con la letra.

**La cuenta es una composición.** La inicial de una palabra es `(string-ref palabra 0)`, un carácter.
Contar las palabras por inicial es contar las **iniciales**: con `(map inicial diccionario)` se tiene
la lista `(#\p #\q #\p)`, y `frecuencias`, del texto, hace el resto. No hace falta otra recursión.

**La predominante: el molde «máximo».** Sobre la tabla de la cuenta, se compara cada par con el
máximo del resto, y se queda el preferido. Pero «preferido» tiene que decidir los empates: con
`("te" "trigo" "mate" "miel")`, la `t` y la `m` tienen dos palabras cada una.

**Una versión intermedia que falla.** Si el preferido es solo el de cuenta mayor, el empate
lo decide el orden de la tabla, que `frecuencias` arma desde el final:

```scheme
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define (sobrescrita clave valor tabla)
  (cond ((null? tabla) (list (cons clave valor)))
        ((equal? (car (car tabla)) clave)
         (cons (cons clave valor) (cdr tabla)))
        (else (cons (car tabla) (sobrescrita clave valor (cdr tabla))))))

(define (frecuencias l)
  (if (null? l)
      '()
      (sobrescrita (car l) (+ 1 (valor-de (car l) (frecuencias (cdr l)) 0))
                   (frecuencias (cdr l)))))

(define (mayor a b)
  (if (> (cdr a) (cdr b)) a b))

(define (par-mayor tabla)
  (if (null? (cdr tabla))
      (car tabla)
      (mayor (car tabla) (par-mayor (cdr tabla)))))

(par-mayor (frecuencias (map (lambda (p) (string-ref p 0)) '("te" "trigo" "mate" "miel"))))
```

Da `(#\t . 2)`: en el empate, `mayor` se queda con `b`, y cuál es `b` depende del orden en que quedó
la tabla. El enunciado pide la letra anterior, `(#\m . 2)`, y la prueba del empate falla. La corrección
es el desempate de `antes-por-cuenta?`, en el texto: entre dos de igual cuenta, gana la letra que
`char<?` pone antes.

**Las palabras por letra: el método de diferencias.** Como `frecuencias`: si ya se tiene la tabla del
resto del diccionario, ¿qué diferencia hace la primera palabra? Va a parar al grupo de su inicial.
`agregada` lee ese grupo con `valor-de`, con `'()` por omisión para una letra nueva, y lo sobrescribe
con la palabra delante. Como la primera palabra se agrega **después** que las del resto, y delante de
ellas, cada grupo queda en el orden del diccionario.

**La predominante, otra vez.** Con los grupos, la cantidad de una letra es el largo de su lista:
`largos-de-grupos` reemplaza cada grupo por su largo, y el mismo `par-preferido` elige.

::: solucion 3-9-19
:::

**Las pruebas y el orden.** Una tabla no tiene un orden fijo, así que las pruebas ordenan el resultado
por letra antes de compararlo. Como cada letra aparece una sola vez, ese orden es total: no hay
empates que `sort` pueda dejar en cualquier orden.

**Otras soluciones.** HtDP propone dos maneras de elegir: buscar el máximo, como arriba, u **ordenar**
la tabla de la cuenta mayor a la menor, con el desempate por letra, y tomar el primero. La segunda es
más corta de escribir; la primera recorre la tabla una sola vez, mientras que ordenar hace más
comparaciones. La sección 3.10 cuenta cuántas.

::: solucion 3-9-19 ordenando
:::

**Referencias.** `frecuencias` y `antes-por-cuenta?` son del ejemplo `3-9-frecuencias`. El molde
«máximo» es el de la sección 3.4.

## Ejercicio 3-9-20 — Pistas como listas de asociación {#ejercicio-3-9-20}

**Ejemplos primero.** Las tres pistas de `mis-pistas` duran 214, 187 y 251 segundos: 652 en total.
Sus atributos booleanos son `favorita`, que está en las tres, y `en-vivo`, que está en una sola; el
resultado es `(favorita en-vivo)`, en algún orden, sin repetir `favorita`. `orden` no cuenta: su
valor es 3.

**El tiempo total.** Es el molde «acumular» sobre la lista de pistas: los segundos de la primera más
el total del resto, y 0 para la lista vacía. Los segundos de una pista se buscan con `valor-de`, con 0
por omisión, así que una pista sin ese atributo suma 0 sin un caso aparte.

**Por qué puede faltar.** Un registro con un campo por dato, como el senador de 3-9-18 o los de la
sección 4.1, tiene siempre todos sus campos: el constructor los pide. Una tabla es más flexible: cada
pista lleva los atributos que tiene, y una puede tener `en-vivo` y otra no. Esa flexibilidad tiene un
precio: un dato que falta no es un error, y el valor por omisión decide qué significa. Con 0, una
pista sin duración no suma nada, y el total puede ser menor que el real sin que nadie lo note.

**Los atributos booleanos, en dos pasos.** Primero, los de **una** pista: el molde «filtrar» sobre sus
pares, que se queda con los de valor booleano y, de cada uno, con la clave. Después, los de todas: los
de la primera pista delante de los del resto, con `append`. Esa lista repite `favorita` tres veces;
`sin-repetidos`, del ejercicio 3-8-01, la vuelve un conjunto.

**Una versión intermedia que falla.** La tentación es preguntar por el valor mismo, como condición:

```scheme
(define (booleanos-de pista)
  (cond ((null? pista) '())
        ((cdr (car pista))
         (cons (car (car pista)) (booleanos-de (cdr pista))))
        (else (booleanos-de (cdr pista)))))

(booleanos-de '((titulo . "Gato") (segundos . 140) (remasterizada . #f)))
```

Da `(titulo segundos)`: para `cond`, todo valor que no es `#f` es verdadero, así que se queda con los
atributos que **no** son `#f`, y pierde justamente `remasterizada`, cuyo valor `#f` es un booleano. La
pregunta es `boolean?`, que responde `#t` para `#t` y para `#f`.

::: solucion 3-9-20
:::

**Otras soluciones.** En lugar de juntar todo y quitar los repetidos al final, el resultado puede ser un
conjunto en cada paso: la unión, de la sección 3.8, de los booleanos de la primera pista con los del
resto. Y los segundos de una pista pueden buscarse con `assq` y `cond` con `=>`, como
`valor-de-con-assoc` del texto.

::: solucion 3-9-20 con-union
:::

**Referencias.** Las pistas tienen la forma de las de 3-9-03. `sin-repetidos` es el ★ 3-8-01; `union`,
del ejemplo `3-8-interseccion`.

## Ejercicio 3-9-21 — Autómatas con entradas {#ejercicio-3-9-21}

**Ejemplos primero.** «abbcd» pasa por `espera-a`, `espera-bcd` (con la `a`), se queda en `espera-bcd`
con la `b`, la otra `b` y la `c`, y llega a `terminado` con la `d`. «abc» se queda en `espera-bcd`:
le falta la `d`. «bd» cae al 0 con la primera letra, porque desde `espera-a` solo sale la `a`.

```dot
digraph {
  rankdir=LR
  node [shape=circle]
  inicio [shape=point]
  a [label="espera-a"]
  bcd [label="espera-bcd"]
  fin [label="terminado", shape=doublecircle]
  inicio -> a
  a -> bcd [label="a"]
  bcd -> bcd [label="b, c"]
  bcd -> fin [label="d"]
}
```

**1. La tabla.** Una flecha del dibujo es un par: la clave, el estado y la letra; el valor, el estado
al que se llega. La flecha «b, c» son dos pares, uno por letra. Las letras son caracteres, porque
`sigue-la-pauta?` lee la cadena con `string->list`. Las transiciones que no están, como la `b` desde
`espera-a` o cualquier letra desde `terminado`, no se escriben: `estado-siguiente` responde 0, y del
0 no se sale. Así, «abdd» no sigue la pauta: después de terminar, la segunda `d` lo lleva al 0.

`sigue-la-pauta?` pregunta si `estado-final`, desde `espera-a`, llega a `terminado`. Los estados son
símbolos, y el 0 es un número: `eq?` los distingue sin problema.

**2. Los casos de prueba.** Un caso que pasa en la versión correcta y también en una equivocada no
descubre nada. Hay que pensar, para cada error, qué caso lo hace fallar:

| Versión equivocada | Qué hace | Un caso que la descubre |
|---|---|---|
| no mira la letra | toma la primera flecha que sale del estado | `(espera-a #\b 0)`: da `espera-bcd` |
| no mira el estado | toma la primera flecha con esa letra | `(espera-a #\b 0)`: da `espera-bcd` |
| devuelve el mismo estado si no hay transición | usa el estado como valor por omisión | `(espera-a #\b 0)`: da `espera-a` |
| busca con `assq` | compara las claves con `eq?` | `(espera-a #\a espera-bcd)`: da 0 |

Un caso de una letra que sale de **otro** estado, pero no de este, descubre tres errores a la vez. La
versión con `assq` falla en cualquier transición que existe: la clave `(espera-a #\a)` que arma
`estado-siguiente` con `list` es una lista nueva, y `eq?` no la reconoce como la de la tabla (el
texto lo explica en el ejemplo `3-9-automata`). La solución agrega otros casos, para que la lista
también sirva de documentación: una transición desde `espera-bcd`, la que llega a `terminado`, y dos
faltas más.

**3. Las reglas.** En HtDP, una versión del autómata cambiaba de estado con cualquier tecla, y el
ejercicio 380 pide restringir cada transición a ciertas teclas sin cambiar la función que busca.
Aquí la búsqueda ya mira la letra; lo que falta es escribir menos: una regla
`(espera-bcd (#\b #\c) espera-bcd)` en lugar de dos pares. La idea es no tocar `estado-siguiente` y cambiar los **datos**:
`tabla-expandida` traduce las reglas a la tabla de siempre. Cada regla da un par por letra
(`pares-de-regla`, el molde «transformar» sobre las letras), y los de todas las reglas se juntan con
`append`.

::: solucion 3-9-21
:::

**Lo que Verificar no ve.** Las pruebas comprueban que los casos son correctos y que descubren a las
cuatro versiones equivocadas; no que sean pocos ni que estén bien elegidos. Una lista con todos los
pares posibles de estado y letra también pasa.

**Referencias.** `estado-siguiente` y `estado-final` son del ejemplo `3-9-automata`. Los casos de
prueba como lista, corridos contra versiones equivocadas, son los del ejercicio 2-8-05; el ejercicio
3-6-27 prueba un ordenamiento por sus propiedades. El aceptador del ejercicio 3-9-22 generaliza
`sigue-la-pauta?`.

## Ejercicio 3-9-22 — Un aceptador genérico {#ejercicio-3-9-22}

**Ejemplos primero.** `circuito` empieza en `p` y acepta en `q`. `(m)` lleva de `p` a `q`: aceptada.
`(m n m)` va de `p` a `q`, vuelve a `p` y llega otra vez a `q`: aceptada. `(m n)` termina en `p`, que
no es final: rechazada. `(n m)` cae al 0 en la `m`, porque desde `r` solo sale la `o`. La lista vacía
deja el autómata en `p`: rechazada, salvo que `p` sea final.

**Aceptar es una pregunta sobre el estado final.** La lectura ya está hecha: `estado-final` del texto
recorre las entradas y devuelve el estado al que llega. `aceptada?` solo pregunta si ese estado
pertenece a la lista de finales, con `pertenece?`. El 0 nunca está entre los finales, así que una
lectura que cayó al 0 se rechaza sin un caso aparte. `risa?`, del texto, era esta misma pregunta con
la tabla, el inicial y el final escritos adentro; ahora son argumentos, y un solo aceptador sirve para
cualquier autómata.

**El identificador de Ada.** El autómata no lee caracteres sino **clases**: para él, `a` y `Z` son lo
mismo, una letra. `clase-de` hace la traducción con `char-alphabetic?`, `char-numeric?` y una
comparación con `#\_`; cualquier otro carácter es `otro`, que no tiene transiciones. Los estados
salen de la regla:

- `inicio`: todavía no se leyó nada; solo sale una letra, hacia `palabra`.
- `palabra`: lo leído es un identificador completo; es el único final. Siguen letras y dígitos, que
  dejan el estado igual, o un guion.
- `tras-guion`: el último fue un guion. No es final, porque un identificador no termina en guion, y de
  él no sale otro guion; sale una letra o un dígito, que vuelve a `palabra`.

```dot
digraph {
  rankdir=LR
  node [shape=circle]
  comienzo [shape=point]
  inicio [label="inicio"]
  palabra [label="palabra", shape=doublecircle]
  guion [label="tras-guion"]
  comienzo -> inicio
  inicio -> palabra [label="letra"]
  palabra -> palabra [label="letra, digito"]
  palabra -> guion [label="guion"]
  guion -> palabra [label="letra, digito"]
}
```

`identificador-ada?` convierte la cadena en la lista de sus caracteres, cada carácter en su clase con
`map`, y le pasa las clases al aceptador.

::: solucion 3-9-22
:::

**Ambigüedades.** La regla de L-99 no dice nada de la cadena vacía: no empieza con una letra, así que
no es un identificador, y el autómata la rechaza porque `inicio` no es final. Tampoco dice qué es una
letra: `char-alphabetic?` puede aceptar letras de otros alfabetos, según el intérprete; las pruebas
usan solo letras sin tilde.

**Otras soluciones.** El aceptador puede hacer su propio recorrido, sin `estado-final`: el estado
actual ocupa el lugar del inicial en cada llamada, como el acumulador de la sección 3.7, y al acabarse
las entradas se pregunta si es final. Esta versión deja de leer apenas cae al 0, en lugar de seguir
leyendo hasta el final. Pregunta con `member`, que devuelve la cola de la lista desde el estado
encontrado, o `#f`; el `if` lo convierte en `#t` o `#f`. Y las clases se calculan con una recursión
propia en lugar de `map`.

::: solucion 3-9-22 con-su-propio-recorrido
:::

**Referencias.** El ejercicio 3-9-21 escribe la tabla de otro autómata; el 3-9-42 usa `aceptada?` para
revisar números romanos. La guía de FRSF pide el mismo aceptador para un autómata de tres estados,
como `circuito`.

## Ejercicio 3-9-23 — Salarios con tarjetas desordenadas {#ejercicio-3-9-23}

**Ejemplos primero.** Ana Paz, legajo 1043, cobra 2500 por hora. Su tarjeta no es la primera de
`semana`: es `(1043 . 35)`, la segunda. Su monto es 2500 × 35 = 87500. Luis Ferro trabajó 42 horas a
2200: 92400. Rita Sosa, 40 a 2800: 112000.

**La diferencia con 3-5-39.** Allí, la lista de horas venía en el orden de los empleados, y la
recursión recorría las dos listas a la vez: el primer empleado con la primera hora. Aquí ese
recorrido parejo daría a Ana las 40 horas de Rita. Las tarjetas no se recorren: se **consultan**. Son
una tabla de legajos a horas, y `valor-de` busca la de cada empleado por su legajo.

**El diseño.** La recursión va sobre los empleados, con el molde «transformar»: cada empleado da su
registro `(nombre monto)`, y la tabla de tarjetas pasa entera a cada llamada. `salario` arma el
registro de un empleado: su nombre, y su tarifa por las horas que la tabla le da. Un empleado sin
tarjeta no es un caso aparte: `valor-de` responde 0, el valor por omisión, y su monto es 0.

**Las tarjetas sin empleado.** HtDP pide señalar un error si una tarjeta no es de ningún empleado.
R5RS no tiene una forma de señalar un error propio, y la Parte I no la usa; en su lugar,
`legajos-sin-empleado` devuelve como **dato** los legajos de esas tarjetas, y quien llama decide qué
hacer con ellos. Ahora la recursión va sobre las
tarjetas, y la lista de empleados es la que se consulta. Cada empleado es un registro con su clave, el
legajo, en el primer campo, así que la lista de empleados también es una tabla: `assv` busca el
legajo, que es un número, y devuelve el registro entero o `#f`.

::: solucion 3-9-23
:::

**Ambigüedades.** El enunciado no dice qué pasa si un empleado tiene dos tarjetas; HtDP supone que no
ocurre. Con `valor-de`, cuenta la primera. Tampoco dice el orden de `legajos-sin-empleado`: se pide
el de las tarjetas, el que sale de recorrerlas.

**Otras soluciones.** Las horas pueden buscarse con `assv` y `cond` con `=>`, como `valor-de-con-assoc`
del texto. Un `let` nombra los tres campos del empleado antes de usarlos, y el registro se lee mejor.

::: solucion 3-9-23 con-assv
:::

**Referencias.** El ejercicio 3-5-39 calcula los salarios con las listas alineadas. La sección 3.10
cuenta el costo de consultar: con n empleados y n tarjetas, cada búsqueda recorre a lo sumo n
tarjetas, y la conjetura es que el trabajo crece como n × n, contra n del recorrido parejo.

## Ejercicio 3-9-24 — Una base encadenada {#ejercicio-3-9-24}

**La forma, paso a paso.** La tabla sigue la base de dos propiedades `calle`. `car` da la primera
dirección, y el `car` del `cdr`, su precio. El tercer elemento es el resto de la base: otro nodo
completo, `("Belgrano 120" 85000 #f)`. `length` responde 3, pero la base tiene dos propiedades:
`length` cuenta los elementos de la lista de afuera, que siempre son tres. El tercer elemento del
último nodo es `#f`, la base vacía, donde una lista tendría `()`.

**Una lista con otro final.** La base tiene la forma de una lista: o es vacía, o tiene un primer
dato y un resto que es otra base. Cambian dos cosas: la vacía es `#f` y no `()`, y el resto está en
el tercer elemento del nodo y no en el `cdr`. La plantilla es la de siempre con esos dos cambios:

```scheme sin-ejecutar
(define (plantilla-de-base base)
  (if (not base)
      ...                                         ; la base vacía
      (... (car base) (car (cdr base))            ; dirección y precio
           (plantilla-de-base (car (cdr (cdr base)))))))  ; el resto
```

**Una versión intermedia que falla.** Con la plantilla de las listas, el caso base pregunta por
`null?`:

```scheme
(define (cantidad-de-propiedades base)
  (if (null? base)
      0
      (+ 1 (cantidad-de-propiedades (car (cdr (cdr base)))))))

(cantidad-de-propiedades '("Mitre 702" 64000 #f))
```

`#f` no es la lista vacía: la recursión llega a `#f`, `null?` responde `#f`, y la función pide el `cdr`
de `#f`, que es un error.

**Las tres funciones.** `precio-de` es el molde «buscar»: en la base vacía, `#f`; si la dirección del
primer nodo es la buscada, su precio; si no, la búsqueda sigue por el resto. Las direcciones son
cadenas, y se comparan con `string=?`. `cantidad-de-propiedades` es el molde «acumular», y `como-tabla`,
el molde «transformar», que arma un par `(domicilio . precio)` por nodo.

::: solucion 3-9-24
:::

**Otras soluciones.** Con `como-tabla` escrita, la base se traduce una vez a la forma conocida, y el
resto lo hacen las herramientas de la sección: `valor-de` con `#f` por omisión da el precio, y
`length` de la tabla, la cantidad. Es lo que se hace con datos en un formato poco común: convertirlos
al recibirlos, y trabajar con la forma de siempre.

::: solucion 3-9-24 por-la-tabla
:::

**Referencias.** La plantilla de la lista es la de la sección 3.1; el molde «buscar», el de la 3.2. La
sección 4.2 vuelve sobre los datos encadenados con dos restos: los árboles.

## Ejercicio 3-9-25 — Seguir una cadena {#ejercicio-3-9-25}

**La función sin nombre.** `misterio` busca su primer argumento en la tabla con `assoc`. Si es una
clave, se llama otra vez con su valor; si no, lo devuelve. Desde `carla`, un paso lleva a 4012, que no
es clave. Desde `ana`, la cadena pasa por `bruno` y `carla` antes de llegar a 4012, y desde `eva`, un
paso más. `gabi` y `hugo` no son claves: la cadena termina en ellas, en `hugo` sin dar ningún paso.
En `ronda`, `carla` no es clave, y el ciclo entre `ana` y `bruno` no se recorre. Pero desde `ana`,
`misterio` va a `bruno`, de `bruno` vuelve a `ana`, y así para siempre: la llamada no termina. Como
está en posición de cola, no se agota la memoria; el navegador la detiene a los cinco segundos.
`misterio` devuelve el **destino** de la cadena.

**Ejemplos primero, para el recorrido.** `(recorrido 'ana derivaciones)` es
`(ana bruno carla 4012)`: todo lo que se visita, con el final incluido.
`(recorrido 'hugo derivaciones)` es `(hugo)`: una cadena sin pasos visita solo su comienzo.

**El recorrido.** Es `misterio` con algo que hacer a la vuelta. Si `x` es una clave, se visita: `x`
va delante del recorrido desde su valor. Si no, la cadena terminó, y el recorrido es `(list x)`. La
recursión no va sobre una parte más chica de la tabla, que pasa entera, sino sobre el camino: termina
porque la cadena no tiene ciclos, una condición que el enunciado pone y que la función no comprueba.

**El destino seguro.** Para detectar un ciclo hay que recordar por dónde se pasó. `destino-sin-volver`
lleva la lista de las claves visitadas, como el conjunto de vistos de la sección 3.8: si `x` no es
clave, es el destino; si es una clave que ya se visitó, la cadena dio la vuelta, y la respuesta es
`ciclo`; si no, se sigue desde su valor con `x` agregada a las visitadas. Cada paso agrega una clave
distinta, y la tabla tiene una cantidad finita: la función siempre termina.

::: solucion 3-9-25
:::

**Ambigüedades.** Si el destino de una cadena es el símbolo `ciclo`, `destino-seguro` no distingue ese
destino de un ciclo; con los datos de las pruebas no ocurre. Una tabla con un par tapado sigue el
primero, como `assoc` y `valor-de`.

**Otras soluciones.** Sin recordar las claves: una cadena sin ciclos pasa por cada clave a lo sumo una
vez, así que da a lo sumo tantos pasos como pares tiene la tabla. Se sigue la cadena con un contador
de pasos que empieza en `(length tabla)`; si llega a 0 parado en una clave, la cadena pasó dos veces
por alguna. Esta versión no usa memoria para las visitadas, pero en un ciclo da todos los pasos
permitidos antes de responder.

::: solucion 3-9-25 contando-pasos
:::

**Referencias.** La Parte IV vuelve sobre esta búsqueda encadenada y la reescribe en estilo de paso
de continuaciones. El conjunto de vistos es el de `sin-repetidos-ni-vistos`, en las soluciones de la
sección 3.8.

## Ejercicio 3-9-26 — Una entrada como dos listas {#ejercicio-3-9-26}

**Cuáles son entradas.** Una entrada pide tres cosas: dos listas, del mismo largo, y la primera sin
repetidos. `((lunes martes lunes) (feria clases paro))` falla la tercera: con `lunes` dos veces, la
búsqueda daría siempre el primer valor, y `paro` quedaría tapado, como un par tapado de la sección.
`((lunes martes) (feria))` falla la segunda: `martes` no tiene valor. Las dos que más confunden son
las de los horarios. En `((lunes) ((8 12) (14 18)))`, la lista de valores tiene **dos** elementos,
`(8 12)` y `(14 18)`, y la de nombres uno solo. En `((lunes) (((8 12) (14 18))))`, la lista de valores
tiene un elemento, que es la lista de los dos horarios: un valor puede ser una lista, como en la tabla
de horarios del texto. `(() ())` es la entrada vacía.

**Ejemplos primero.** Con `menu`, la entrada `((primero principal postre) (sopa guiso flan))`:

- `(valor-en-entrada 'postre menu 'nada)` es `flan`: `postre` es el tercer nombre, y `flan` el tercer
  valor;
- `(valor-en-entrada 'bebida menu 'nada)` es `nada`, el valor por omisión;
- `(como-tabla menu)` es `((primero . sopa) (principal . guiso) (postre . flan))`.

**El constructor.** Los selectores dicen cómo está guardada una entrada: `entrada-nombres` toma el
`car`, y `entrada-valores` el `car` del `cdr`. Es una lista de dos elementos, y el constructor la
arma con `list`. Si `entrada` usara `cons`, `(cons nombres valores)`, el `car` del `cdr` sería el
primer valor y no la lista de valores: el constructor y los selectores tienen que ponerse de acuerdo.

**La búsqueda: dos listas a la par.** `valor-en-entrada` no puede recorrer la entrada con la plantilla
de una lista, porque lo que avanza son **dos** listas. Hace falta una auxiliar que las reciba por
separado, `valor-en-listas`, como el `lookup-in-entry-help` del libro. Sus casos salen de la lista de
nombres:

- sin nombres, el nombre no está: el valor por omisión;
- si el primer nombre es el buscado, la respuesta es el primer valor;
- si no, se sigue con el resto de **las dos** listas.

```text
(valor-en-listas 'postre '(primero principal postre) '(sopa guiso flan) 'nada)
= (valor-en-listas 'postre '(principal postre) '(guiso flan) 'nada)
= (valor-en-listas 'postre '(postre) '(flan) 'nada)
= flan
```

Si en el tercer caso se avanzara solo la lista de nombres, la posición de cada nombre dejaría de
coincidir con la de su valor, y `(valor-en-entrada 'postre menu 'nada)` daría `sopa`.

**A tabla.** `como-tabla` también recorre las dos listas a la par, y arma un par con punto por cada
posición. Es `cremallera` del ejercicio 3-5-04, con pares con punto en lugar de listas de dos.

::: solucion 3-9-26
:::

**Otras soluciones.** Pasar primero a tabla y buscar con `valor-de` del texto. Es más corta, pero
arma la tabla entera antes de buscar, aunque el nombre sea el primero.

::: solucion 3-9-26 por-la-tabla
:::

**Lo que hace el libro.** En *The Little Schemer*, la búsqueda no recibe un valor por omisión sino una
**función** que se llama con el nombre cuando no está: quien busca decide qué hacer, y puede ser algo
más que devolver un valor fijo. Recibir una función como argumento es el tema del capítulo 5, y esa
versión vuelve en la sección 5.2.

**Para qué sirve esta forma.** Una lista de entradas es un **entorno**: el nombre de cada variable y su
valor. El evaluador del proyecto del capítulo 10 guarda así las variables de una
expresión: cada `lambda` aplicada agrega una entrada con sus parámetros y sus argumentos, que son
dos listas del mismo largo.

## Ejercicio 3-9-27 — Reemplazos dados por una tabla {#ejercicio-3-9-27}

**Uno después del otro.** Con `reemplazados`, cambiar la `x` y después la `y` da
`(el zorro come la gallina)`, en cualquier orden, porque ningún nuevo es un viejo del otro
reemplazo. Intercambiar `a` y `b` no funciona así: el primer reemplazo deja `(a a c a)`, y el segundo
ya no distingue las `a` que estaban de la que acaba de poner, y las cambia todas, `(b b c b)`. En el
otro orden pasa lo mismo. Hacer los reemplazos de a uno equivale a componerlos, y la composición
mezcla lo nuevo con lo viejo.

**Ejemplos primero.** Con la tabla `((a . b) (b . a))`, `(a b c a)` tiene que dar `(b a c b)`: cada
elemento se mira **una sola vez**, en la lista original. `(1 2 3 2)` con `((1 . uno) (2 . dos))` da
`(uno dos 3 dos)`: el 3 no es clave, y queda.

**Una ambigüedad del enunciado.** MacLennan sugiere escribir la función como una serie de
sustituciones, una por par, que es lo que hace la tabla de arriba, y con su ejemplo da lo mismo. El
enunciado de este ejercicio la fija: cada elemento se busca una vez en la tabla, que es lo que hace
`sublis` en Lisp. Las dos lecturas difieren cuando un valor de la tabla es también una clave, como
en el intercambio.

**El diseño.** Es el molde «transformar» de la sección 3.5: la lista vacía da la vacía, y cada
elemento se cambia por su reemplazo. El reemplazo de `x` es su valor en la tabla, y si `x` no es
clave, `x` mismo. Eso es exactamente `valor-de` con `x` como valor por omisión:
`(valor-de x tabla x)`. El valor por omisión no tiene que ser una constante.

```text
(con-reemplazos '((a . b) (b . a)) '(a b c a))
= (cons (valor-de 'a tabla 'a) (con-reemplazos tabla '(b c a)))
= (cons 'b (cons 'a (cons 'c (cons 'b '()))))
= (b a c b)
```

**Una versión intermedia que falla.** La idea de preguntar primero si el elemento es clave, con
`valor-de` y `#f` por omisión, se escribe así:

```scheme sin-ejecutar
(cond ((null? l) '())
      ((valor-de (car l) tabla #f)
       (cons (valor-de (car l) tabla #f) (con-reemplazos tabla (cdr l))))
      (else (cons (car l) (con-reemplazos tabla (cdr l)))))
```

Falla con la tabla `((si . #f))`: el valor de `si` es `#f`, el `cond` lo toma por «no está», y deja
`si` sin cambiar. Es el problema de la tabla `asistio` del texto; el valor por omisión `x` no lo
tiene, y `assoc`, que devuelve el par, tampoco.

**Dos listas paralelas.** Lo más corto es juntarlas en una tabla, con `pares-de-listas` (la
`cremallera` del ejercicio 3-5-04, con pares con punto), y usar la primera función.

::: solucion 3-9-27
:::

**Otras soluciones.** Al revés: la versión paralela busca en las dos listas a la par, como la
auxiliar del ejercicio 3-9-26, y la de la tabla la usa con el dominio y los valores de la tabla.

::: solucion 3-9-27 en-las-dos-listas
:::

Con `assoc` y `cond` con `=>`, como `valor-de-con-assoc` del texto: si `assoc` encuentra el par, su
`cdr` es el reemplazo.

::: solucion 3-9-27 con-assoc
:::

**Referencias.** La sección 5.7 vuelve a escribir estos reemplazos con funciones de orden superior,
como pide MacLennan en su capítulo 6.

## Ejercicio 3-9-28 — Operaciones de tablas {#ejercicio-3-9-28}

**Las propiedades de la superposición.** En las tablas del contexto, la papa está en la feria (600)
y en el almacén (700). Superponer la feria sobre el almacén da 600; al revés, 700: la superposición
**no es conmutativa**, como la resta. Sí lo es cuando los dominios son disjuntos, como los de la
feria y el kiosco: ninguna clave tiene que elegir. Es **asociativa**: superponer tres tablas, en
cualquier agrupación, da a cada clave el valor de la primera tabla que la tiene, en el orden en que
están escritas. Y la tabla vacía es su **neutro**, encima o debajo. Son las propiedades de `append`,
y no por casualidad: `superpuesta-con-append` es `append`, y una tabla con pares tapados es la misma
función que la que no los tiene. La última fila muestra el precio: cuatro pares para tres claves.

**Comparar tablas como funciones.** `(equal? '((a . 1) (b . 2)) '((b . 2) (a . 1)))` es `#f`, pero
las dos tablas son la misma función. `misma-tabla?`, del contexto y de las pruebas, aplica la
igualdad de MacLennan: dos tablas son iguales si tienen el mismo dominio y el mismo valor en cada
clave. Por eso las pruebas aceptan cualquier orden de los pares.

**`tabla-de-pares`: de la regla al código.** La regla del enunciado dice cómo es el resultado para una
lista con primero, a partir del resultado para el resto: es el caso recursivo, escrito de antemano.
Con la lista vacía, la tabla vacía.

```text
(tabla-de-pares '((a . 1) (b . 2) (a . 3)))
= (sobrescrita 'a 1 (tabla-de-pares '((b . 2) (a . 3))))
= (sobrescrita 'a 1 (sobrescrita 'b 2 (sobrescrita 'a 3 '())))
= (sobrescrita 'a 1 (sobrescrita 'b 2 '((a . 3))))
= (sobrescrita 'a 1 '((a . 3) (b . 2)))
= ((a . 1) (b . 2))
```

El primer par se sobrescribe **último**, y por eso gana. Con `extendida` en lugar de `sobrescrita`
también ganaría el primero, pero quedarían pares tapados: la regla pide sobrescribir.

**`recorrido`.** Los valores de la tabla, el `cdr` de cada par, pueden repetirse: Ana y Carla tienen
un 7. `sin-repetidos` los vuelve conjunto. Si la tabla tuviera pares tapados, sus valores también
aparecerían, aunque ninguna clave los dé; con `(recorrido (tabla-de-pares t))` no pasa.

**`restringida-a`.** El molde «filtrar» de la sección 3.5, con la pertenencia de la clave como
pregunta, igual que `interseccion` en la sección 3.8. Una clave del conjunto que no está en la tabla
no agrega nada.

**`sin-clave-por-restriccion`.** Quitar una clave es quedarse con todas las otras: el dominio sin esa
clave, que `sin-todos` calcula. En una tabla sin pares tapados, da lo mismo que `sin-clave`, como pide
MacLennan; con un par tapado, no: `sin-clave` quita solo el primero, y la restricción, los dos.

**`superpuesta`.** Si `f` es vacía, el resultado es `g`. Si no, se superpone el resto de `f` sobre
`g`, y en ese resultado se sobrescribe el primer par de `f`. Es la misma idea de `tabla-de-pares`: un
par de `f` reemplaza el de `g` en su lugar, o se agrega al final.

::: solucion 3-9-28
:::

**Otras soluciones.** `tabla-de-pares` como `sin-repetidos` del ejercicio 3-8-01: el primer par se
queda, y del resto se quitan todos los pares de su clave, con `sin-pares-de`. La tabla sale en el
orden de la primera aparición de cada clave. `recorrido` en una pasada, como `agregado`. Y
`superpuesta` sin recursión propia: los pares de `f`, delante de los de `g` cuyas claves `f` no
tiene, que `restringida-a` y `diferencia`, de la sección 3.8, encuentran. Es `append` sin los pares
que quedarían tapados.

::: solucion 3-9-28 como-sin-repetidos
:::

**Cuánto trabajan.** `superpuesta` sobrescribe cada par de `f` en una tabla que puede ser tan larga
como `g`; la conjetura es que hace del orden de (largo de `f`) × (largo de `g`) comparaciones, y que
`superpuesta-con-append`, que no compara nada, recorre solo `f`. La sección 3.10 lo cuenta.

## Ejercicio 3-9-29 — Composición e inversa {#ejercicio-3-9-29}

**Cuáles tienen inversa.** Una tabla tiene inversa cuando es inyectiva: ningún valor se repite. Los
días con su número la tienen; los días con `habil` o `feriado`, no, porque `habil` es el valor de dos
días, y la inversa tendría que elegir. Los cuadrados de 1, 2 y −2 tampoco, por el 4; sin el −2, sí: la
inversa es la raíz cuadrada. La tabla vacía es inyectiva, porque no tiene ningún valor repetido.

**Ejemplos primero.** Con los legajos `((ana . 1203) (bruno . 1187) (carla . 1240) (dario . 1311))` y
las notas `((1187 . 9) (1203 . 7) (1240 . 10))`, la composición da `((ana . 7) (bruno . 9)
(carla . 10))`: Ana tiene el legajo 1203, y el 1203 tiene un 7. El legajo de Darío no tiene nota.

**Una decisión del enunciado.** MacLennan pregunta qué hacer con un valor de `g` que no es clave de
`f`, como el 1311. Hay tres respuestas posibles:

- **un error**, que la Parte I no usa;
- **un valor por omisión**, como `sin-nota`, que inventa un dato que `f` no tiene, y que hay que
  elegir para cada par de tablas;
- **dejar la clave afuera**, que es lo que define la matemática: `x` está en el dominio de la
  composición solo si `g(x)` está en el dominio de `f`.

El enunciado elige la tercera. Quien quiera un valor por omisión lo puede poner después, con
`valor-de`.

**El diseño.** Se recorre `g`, con los moldes «filtrar» y «transformar» a la vez: si el valor del
primer par es clave de `f`, se arma el par de la clave con el valor de `f`; si no, se sigue sin él.
La pregunta usa la pertenencia al dominio de `f`, no el valor: con `valor-de` y `#f` por omisión,
la tabla `((1 . #f))` parecería no tener la clave 1. El orden de los argumentos es el de la matemática: en
`(compuesta f g)`, como en $f \circ g$, se aplica primero `g`. Al revés, `(compuesta legajos notas)`
es vacía: ninguna nota es un nombre.

**La inversa.** Si la tabla no es inyectiva, su inversa no es una función, y se devuelve `#f`. Si lo
es, se da vuelta cada par, como `inversa` en la sección. Dos pruebas lo confirman: la inversa de la
inversa es la tabla, y la inversa compuesta con la tabla da a cada alumno él mismo, la **identidad**.

::: solucion 3-9-29
:::

**Otras soluciones.** `compuesta` con `assoc`, que busca una sola vez y devuelve el par o `#f`. La
versión de arriba busca dos veces: una en el dominio y otra con `valor-de`. Y `tabla-inversa` como
`inyectiva-por-inversa?` de la sección: se da vuelta la tabla y se mira si el resultado es una
función.

::: solucion 3-9-29 con-assoc
:::

**Referencias.** La sección 5.5 compone funciones de Scheme, y también tablas con funciones. El
ejercicio 3-9-39 compone relaciones, que no son funciones: allí la clave de un par puede tener varios
valores, y la composición los junta a todos.

## Ejercicio 3-9-30 — Un histograma {#ejercicio-3-9-30}

**Ejemplos primero.** Con las etiquetas `(sol nubes lluvia)` y los datos `(sol nubes sol sol)`, el
histograma tiene 3 en `sol`, 1 en `nubes` y 0 en `lluvia`, y su dibujo es
`("sol: ***" "nubes: *" "lluvia: ")`. El renglón de `lluvia` termina en el espacio, sin asteriscos.

**El casillero.** Un casillero guarda dos cosas, y lo más simple es un par: `(etiqueta . cuenta)`.
Con esa elección, un histograma es una **tabla** de etiquetas a cuentas: una tabla de frecuencias,
como las del texto, que además tiene las etiquetas que no aparecen, en 0. El resto de las funciones
no lo sabe: usan solo `casillero`, `casillero-etiqueta` y `casillero-cuenta`.

**En cero.** El molde «transformar»: cada etiqueta da un casillero con cuenta 0.

**Uno más.** Es `sobrescrita` del texto, con los selectores en lugar de `car` y `cdr`: se busca el
casillero de la etiqueta, y se reemplaza **en su lugar** por uno nuevo, con la cuenta más uno; los
casilleros de adelante se copian, y los de atrás quedan compartidos. Si la etiqueta no está, el caso
base agrega su casillero al final, en 1. El histograma que se recibe no cambia: la prueba «el
histograma viejo no cambia» lo comprueba.

**El histograma de los datos.** Es `frecuencias` del texto con otro punto de partida: si no hay
datos, el histograma en cero; si no, el del resto, con uno más en el casillero del primero. Como el
caso base ya tiene todas las etiquetas, los casilleros quedan en el orden de las etiquetas.

```text
(histograma-de '(sol nubes) '(nubes sol sol))
= (incrementado 'nubes (incrementado 'sol (incrementado 'sol (histograma-en-cero '(sol nubes)))))
= (incrementado 'nubes (incrementado 'sol (incrementado 'sol '((sol . 0) (nubes . 0)))))
= ((sol . 2) (nubes . 1))
```

**El dibujo.** *The Scheme Programming Language* imprime el histograma en un puerto de salida, un
efecto que la Parte I no usa. Aquí, el dibujo se **devuelve**, como una lista de cadenas, y quien la
recibe decide qué hacer con ella. Cada renglón se arma con `string-append`: el nombre de la etiqueta,
con `symbol->string`, `": "` y los asteriscos. `make-string`, de la sección 1.3, da una cadena de `n`
caracteres iguales: `(make-string 3 #\*)` es `"***"`.

::: solucion 3-9-30
:::

**Otras soluciones.** Otra representación del casillero, una lista de dos elementos, `(sol 3)`, con
sus propios constructor y selectores: el resto de las funciones queda igual, letra por letra, y las
pruebas pasan, porque nunca miran adentro de un casillero sin los selectores. También cambian
`histograma-de`, que anota los datos de izquierda a derecha con un acumulador, como el proceso
iterativo de la sección 3.7, y los asteriscos, que se arman con una recursión sobre `n`, sin
`make-string`.

::: solucion 3-9-30 iterativa
:::

**Lo que Verificar no ve.** Las pruebas solo pueden ver los valores. Si `incrementado` usa `car` y
`cdr` en lugar de los selectores, las pruebas pasan igual, pero el histograma deja de ser un tipo
abstracto: al cambiar la representación, como en la alternativa, habría que corregir cada función.

**Referencias.** El ejercicio 3-10-35 ordena los casilleros de este histograma por cuenta, con el
ordenamiento por selección, y cuenta cuánto trabaja.

## Ejercicio 3-9-31 — Criptoanálisis por frecuencias {#ejercicio-3-9-31}

**Ejemplos primero.** Con la clave del teclado, la `h` pasa a `i`, la `o` a `g`, la `l` a `s` y la `a`
a `q`: `(cifrado clave "hola")` es `"igsq"`. En `"te con pan"`, los espacios quedan: `"zt egf hqf"`.

**Cifrar.** Una cadena no se recorre con `car` y `cdr`: se pasa a lista con `string->list`, se
transforma cada carácter, y se vuelve a cadena con `list->string`, como en la sección 1.3. La
transformación es la del ejercicio 3-9-27: cada carácter por su valor en la clave, y si no es clave,
por sí mismo, con `(valor-de c clave c)`.

**Descifrar.** Si la clave lleva la `h` a la `i`, para volver hay que llevar la `i` a la `h`: la
clave **inversa**. Descifrar es cifrar con la clave dada vuelta, y por eso la clave tiene que ser
inyectiva: si dos letras fueran a parar a la misma, no habría forma de saber cuál era. La prueba
«descifrar lo cifrado» comprueba que `descifrado` deshace `cifrado`.

**La letra más frecuente.** Tres pasos, con piezas conocidas:

1. las letras del texto, con el molde «filtrar» y `char-alphabetic?`, que deja afuera los espacios;
2. su tabla de frecuencias, con `frecuencias` de la sección, que cuenta caracteres igual que
   palabras;
3. el par con más apariciones, con el molde «máximo» de la sección 3.1.

El paso 3 necesita una comparación: `antes?` pone primero el par de más apariciones y, en un empate,
el de la letra anterior, con `char<?`. Es `antes-por-cuenta?` de la sección. En `"rosa sor"`, la `r`,
la `o` y la `s` aparecen dos veces, y gana la `o`. Sin el desempate, la respuesta dependería del orden
de la tabla, que `frecuencias` arma desde el final.

**El criptoanálisis.** El mensaje `"el tren de las nueve parte desde este puerto"`, cifrado, es
`"ts zktf rt sql fxtct hqkzt rtlrt tlzt hxtkzg"`. La `t` aparece 11 veces, y ninguna otra más de 4:
lo más probable es que sea la `e`. La sustitución propuesta, `((#\t . #\e))`, aplicada con `cifrado`,
da `"es zkef re sql fxece hqkze relre elze hxekzg"`, y ya se leen «es», «re», «elze». El paso
siguiente es el mismo con la segunda letra más frecuente y la `a`, y así, hasta armar la clave
inversa entera.

::: solucion 3-9-31
:::

**Un texto corto engaña.** En `"zt egf hqf"`, la letra más frecuente es la `f`, que es la `n` de
«con» y «pan»: con tres palabras, las frecuencias no se parecen a las del idioma. La prueba «la
propuesta, con un texto corto» lo muestra. El método sirve con textos largos.

**Otras soluciones.** El cifrado puede recorrer la cadena por sus índices, con `string-ref` y
`string-length`, sin pasarla entera a lista. Y la letra más frecuente puede salir de ordenar la tabla
con `sort` y `antes?`, y tomar el primer par: más corto, aunque ordena la tabla entera para quedarse
con uno. `antes?` es total, porque desempata por letra, y por eso el resultado no depende de cómo
trabaja `sort`.

::: solucion 3-9-31 con-sort
:::

## Ejercicio 3-9-32 — Extraterrestres {#ejercicio-3-9-32}

**Ejemplos primero.** La consulta `((clima . frio) (luz . *))` pide clima frío y cualquier luz: la
cumplen Zorg y Krak. `((gravedad . baja) (luz . *))` la cumplen Zorg y Mup, aunque Mup no diga nada de
la luz: el comodín acepta también un atributo que falta. `((luz . tenue) (clima . *) (gravedad . baja))`
y `((gravedad . baja) (luz . tenue))` piden lo mismo, y su forma canónica es la segunda.

**Una tabla de tablas.** Cada par de la base es `(nombre . preferencias)`, y como las preferencias son
una lista, el par se escribe como una lista que empieza por el nombre:
`(zorg (clima . frio) (gravedad . baja) (luz . tenue))`. El `car` es el nombre y el `cdr`, la tabla de
preferencias. `(valor-de 'zorg colonos '())` daría las preferencias de Zorg.

**Una condición.** Se cumple si su valor es el comodín, o si el valor del atributo en las
preferencias es el pedido. Para un atributo que el colono no tiene, `valor-de` da `#f`, que no es
ningún valor pedido. El comodín se compara con `eq?`, porque es un símbolo.

**Todas las condiciones.** `cumple?` pregunta si **todas** las condiciones se cumplen, como
`subconjunto?` de la sección 3.8 con la pertenencia: la consulta vacía la cumple cualquiera, y una con
primero, si se cumple la primera condición y el resto. `que-cumplen`
es el molde «filtrar» sobre la base, que guarda el **nombre** de cada colono que cumple, el `car` de
su par.

**La forma canónica.** Dos consultas pueden pedir lo mismo con listas distintas: en otro orden, o con
condiciones de comodín, que no piden nada. La forma canónica elige **una** lista para cada pedido:
primero se quitan los comodines, con el molde «filtrar», y después se ordenan las condiciones por el
nombre del atributo, con `sort` y `string<?` sobre los nombres. En una consulta cada atributo está una
sola vez, así que la comparación no tiene empates, y el resultado no depende de cómo trabaja `sort`.
Con la forma canónica, saber si dos consultas son equivalentes es una pregunta de `equal?`.

::: solucion 3-9-32
:::

**Una ambigüedad del enunciado.** Una consulta que repite un atributo, como
`((luz . tenue) (luz . intensa))`, no es una tabla. `cumple?` la entiende como «las dos cosas a la
vez», que nadie cumple; con dos condiciones del mismo atributo, `condicion-anterior?` empata, y la
forma canónica podría salir en cualquiera de los dos órdenes. Por eso el enunciado dice que una
consulta es una tabla.

**Otras soluciones.** `cumple?` con `assoc` y `cond` con `=>`, que distingue «no tiene el atributo»
de «lo tiene con otro valor»; y la forma canónica con el ordenamiento por inserción de la sección
3.6, que saltea los comodines en el mismo recorrido.

::: solucion 3-9-32 con-insercion
:::

**Referencias.** La sección 5.4 vuelve a filtrar la base con una condición que se recibe como
función. El ejercicio 3-9-01 guarda hechos parecidos como ternas `(objeto atributo valor)`, en una
sola lista.

## Ejercicio 3-9-33 — Bases de datos con listas {#ejercicio-3-9-33}

**Ejemplos primero.** En la base, Cumbre cuesta 6900; Brisa y Delta son de Brasil; el más barato es
Delta, a 3800; y hay dos cafés de Colombia, dos de Brasil y uno de Etiopía, así que
`(cantidad-por-origen cafes)` es una tabla con esas tres claves, en algún orden.

**Cuatro consultas, cuatro moldes.** Cada consulta es un molde conocido, con los selectores en lugar
de `car` y `cdr`:

- **`precio-de`** es el molde «buscar» de la sección 3.2: el primer registro con ese nombre da la
  respuesta, su precio, y la base vacía da `#f`. Es la búsqueda por clave de la lista de registros de
  la 3.2, con el nombre como clave.
- **`de-origen`** es el molde «filtrar» de la sección 3.5, que no guarda el registro entero sino su
  nombre.
- **`el-de-menor-precio`** es el molde «máximo» de la sección 3.1, con el precio: no empieza en la vacía,
  porque una base vacía no tiene un café más barato. Se busca el **registro** más barato, y después se
  toma su nombre: si la auxiliar devolviera el nombre, no se podría comparar su precio con el del
  primero. El empate se resuelve con `<=`: si el primero cuesta lo mismo que el más barato del resto,
  gana el primero.
- **`cantidad-por-origen`** es una tabla de frecuencias: la de la lista de los orígenes. Con
  `origenes`, el molde «transformar», la lista de los orígenes de la base es
  `(colombia brasil etiopia brasil colombia)`, y `frecuencias`, de la sección, la cuenta.

::: solucion 3-9-33
:::

**Otras soluciones.** Como el nombre es el primer campo de cada registro, la base también es una
tabla, del nombre al resto del registro, y `assoc` encuentra el registro de un nombre, como en la
sección 3.2. El más barato también sale con un proceso iterativo, que lleva el elegido hasta ahora de
llamada en llamada, como `estado-final` del texto: con `<`, en un empate se queda el que llegó
primero. Y la tabla de orígenes se arma sin la lista intermedia, anotando el origen de cada registro
en la tabla del resto.

::: solucion 3-9-33 con-acumulador
:::

**Sobre las fuentes.** Los enunciados de los trabajos de MIT 6.001 en que se basa este ejercicio no
se pudieron revisar: la base, sus datos y sus consultas son propios. Uno de esos trabajos incluía
además ejercicios del libro de Abelson y Sussman, que tienen su lugar en el curso: las listas
profundas (SICP 2.28), en la sección 4.5, y las operaciones con matrices (SICP 2.37), en el
ejercicio 3-5-24.

**Referencias.** La sección 5.4 vuelve a filtrar esta base con una condición que se recibe como
función, y el proyecto del capítulo 8 es una base de datos completa.

## Ejercicio 3-9-34 — Notas en letras {#ejercicio-3-9-34}

**Ejemplos primero.** Con `(s b x d)`, la `x` no cuenta: quedan 10, 6 y 8, que suman 24, entre tres
notas, 8. Con `(s b a b)`, 26 entre cuatro: 13/2, una fracción exacta, porque la división de dos
enteros que no da entera devuelve un racional. La letra de 8 es `d`: el primer mínimo que no lo supera,
recorriendo `letras-por-minimo` de arriba abajo, es 7. La de 7 también es `d`, porque un mínimo es
parte de su intervalo; la de 39/10, que no llega a 4, es `i`.

**Dos problemas, dos tablas.** Una nota se convierte en puntos con una búsqueda exacta: `valor-de` en
`puntos-por-letra`. Un promedio se convierte en letra con una búsqueda por intervalos: la tabla no
tiene una fila para cada promedio posible, sino el mínimo de cada letra, y la respuesta es la primera
fila cuyo mínimo no supera el promedio. Es el molde «buscar» de la sección 3.2 con otra pregunta: en
lugar de `equal?`, `>=`. Por eso la tabla va del mínimo más alto al más bajo: si estuviera al revés, la
fila del 0 respondería primero para cualquier promedio.

**Una versión intermedia que falla.** La idea más directa suma los puntos de todas las notas, con 0
por omisión para la `x`, y divide por el largo de la lista:

```scheme
(define (valor-de clave tabla por-omision)
  (cond ((null? tabla) por-omision)
        ((equal? (car (car tabla)) clave) (cdr (car tabla)))
        (else (valor-de clave (cdr tabla) por-omision))))

(define puntos-por-letra '((s . 10) (d . 8) (b . 6) (a . 4) (i . 2)))

(define (suma-de-puntos notas)
  (if (null? notas)
      0
      (+ (valor-de (car notas) puntos-por-letra 0)
         (suma-de-puntos (cdr notas)))))

(define (promedio-de-letras notas)
  (/ (suma-de-puntos notas) (length notas)))

(promedio-de-letras '(s b x d))
```

Da 6: la `x` no suma, pero cuenta en el largo, como si el alumno hubiera sacado 0. Hay que dejar
afuera las `x` antes de sumar y de contar. `notas-que-cuentan` las filtra preguntando si la nota es
clave de la tabla, con `assq`: así, cualquier marca que no esté en la tabla queda afuera, no solo la
`x`.

**El diseño en cuatro pasos de `letra-desde`.**

1. **Un ejemplo.** `(letra-desde 8 letras-por-minimo)` es `d`.
2. **Cabeza y cola.** El primer par es `(9 . s)`, y el resto empieza en `(7 . d)`.
3. **El resultado sobre la cola.** `(letra-desde 8 '((7 . d) …))` es `d`.
4. **Cómo combinar.** Si el promedio alcanza el mínimo del primer par, la respuesta es su letra; si
   no, es la del resto. Con la tabla vacía no hay letra: `#f`, que con esta tabla no ocurre, porque
   ningún promedio es menor que 0.

::: solucion 3-9-34
:::

**Ambigüedades del enunciado.** Una lista sin ninguna nota que cuente, como `(x x)`, no tiene
promedio: la división es `(/ 0 0)`, un error. El enunciado lo excluye. La tabla de intervalos tampoco
dice qué pasa con un promedio mayor que 10: con estas reglas, es `s`.

**Otras soluciones.** La versión de la solución recorre la lista tres veces: para filtrar, para sumar
y para contar (`length`). Con dos acumuladores, la suma y la cantidad, alcanza un solo recorrido,
como en la sección 3.7. Su invariante: `suma` es la suma de los puntos de las notas ya recorridas que
cuentan, y `cantidad`, cuántas son.

::: solucion 3-9-34 una-pasada
:::

**Referencias.** *The Scheme Programming Language* escribe las dos conversiones con macros, para que
la tabla de intervalos se lea como una forma especial; en la Parte I no hay macros, y una tabla como
dato hace el mismo trabajo. El ejercicio 3-9-41 usa otra tabla de intervalos, la de los talles, con
los rangos de abajo hacia arriba.

## Ejercicio 3-9-35 — assoc como member {#ejercicio-3-9-35}

**Las predicciones.** `member` devuelve la cola de `l` que empieza en la `c`: `(c d)`. `assoc` devuelve
el primer par cuyo `car` es la clave. En la tabla `((c d))`, ese par es `(c d)`: su `car` es `c`, y su
`cdr`, la lista `(d)`. Es la misma lista que da `member`. En cambio, `(c . d)` tiene en el `cdr` el
símbolo `d`, no la lista `(d)`, y se escribe con punto: no es la cola de `l`. `assoc` mira solo el
`car` de cada par, así que la `d` de `(c d)` no es una clave. Y una tabla con la lista vacía adentro no
es una lista de asociación: al llegar a `()`, `assoc` intenta tomar su `car`, y es un error.

**Las tablas que se escriben.** Con un solo par, el par tiene que ser `(c d)`: la tabla es `((c d))`.
Para que `assoc` y `member` coincidan con cualquier clave, la tabla necesita un par por cada elemento:
el de `a` es `(a b c d)`, toda la lista; el de `b`, `(b c d)`; y así hasta `(d)`. Cada sufijo no vacío
de `l` es un par cuyo `car` es un elemento, y cuyo `cdr` es lo que sigue en `l`.

**Por qué alcanza.** `member` recorre `l` y se detiene en la primera cola cuyo `car` es la clave.
`assoc` recorre la tabla y se detiene en el primer par cuyo `car` es la clave. Si la tabla es la lista
de las colas de `l`, en orden, los dos hacen el mismo recorrido y se detienen en el mismo lugar. Con
una clave que no está, los dos llegan al final y devuelven `#f`. Con repetidos, también coinciden: los
dos se quedan con la primera aparición, `(a c a)` en `(b a c a)`.

**El código.** `sufijos-no-vacios` es `sufijos` del ejercicio 3-6-34 sin la vacía del final: el caso
base devuelve `'()` en lugar de `(list '())`.

1. **Un ejemplo.** `(a b c)` da `((a b c) (b c) (c))`.
2. **Cabeza y cola.** La lista entera, y su `cdr`, `(b c)`.
3. **El resultado sobre la cola.** `((b c) (c))`.
4. **Cómo combinar.** Poner la lista entera adelante.

::: solucion 3-9-35
:::

**Una tabla sin copias.** Cada sufijo es una cola de `l`, no una copia: `(cdr l)` y el segundo elemento
de la tabla son el mismo par, y `eq?` lo confirma. La tabla cuesta un `cons` por elemento, por largo
que sea `l`. Es la cola compartida de la sección 3.2.

**Otras soluciones.** Una idea tentadora arma cada sufijo con `member`: el de `x` es `(member x l)`.
Con repetidos falla, porque `member` encuentra siempre la primera aparición, y la tabla de `(b a c a)`
tendría dos veces `(a c a)`. Hay que recorrer las posiciones, no los valores: la alternativa usa un
índice y `list-tail`, que devuelve la cola desde una posición.

::: solucion 3-9-35 con-member
:::

## Ejercicio 3-9-36 — Comisiones de vendedores {#ejercicio-3-9-36}

**Ejemplos primero.** Lucía vendió dos heladeras: 2 × 850 000 pesos, y el 5 % de eso es 85 000. En
total vendió además un lavarropas (24 800 de comisión) y dos cocinas (24 600): 134 400. Mateo suma
36 900 y 42 500, 79 400; Sofía, 42 500.

**Una venta.** La comisión de una venta es cantidad × precio × porcentaje / 100. El precio y el
porcentaje están en la tabla `articulos`, cuyo valor para cada artículo es la lista
`(precio porcentaje)`: `valor-de` la devuelve entera, y su `car` y el `car` de su `cdr` son las dos
partes. Los productos de precios redondos y porcentajes enteros dan comisiones enteras; si no, la
división daría un racional exacto.

**La tabla.** `comisiones` es `frecuencias`, del ejemplo de la sección, con otra cuenta: en lugar de
sumar 1 a la palabra, suma la comisión de la venta a su vendedor. `sumada` hace con un monto lo que
`anotada` hace con un 1: busca el total del vendedor, con 0 por omisión, y lo sobrescribe.

**Una versión intermedia que falla.** Con `extendida` en lugar de `sobrescrita`, cada venta pondría un
par nuevo adelante: la tabla tendría seis pares, tres de Lucía, y `valor-de` encontraría solo el
primero. La prueba «un vendedor, una sola vez» lo muestra. `sobrescrita` deja un solo par por
vendedor.

::: solucion 3-9-36
:::

**Ambigüedades del enunciado.** El orden de la tabla no se pide; las pruebas la ordenan por vendedor
antes de compararla. La versión recursiva arma la tabla desde la última venta, como `frecuencias`. Un
artículo que no está en la tabla vale `(0 0)`, sin comisión.

**Otras soluciones.** Como `frecuencias-por-conteo`: primero los vendedores, sin repetir, con
`sin-repetidos` del ejercicio 3-8-01; después, para cada uno, el total de sus ventas. Recorre las
ventas una vez por vendedor.

::: solucion 3-9-36 por-vendedor
:::

**Referencias.** El ejercicio de la cátedra pedía agregar la comisión al final del registro de cada
viajante; aquí el resultado es una tabla, que se lee con `valor-de`. El ejercicio 3-9-38 suma importes
de la misma manera, pero solo los de un mes.

## Ejercicio 3-9-37 — Una matriz rala {#ejercicio-3-9-37}

**Ejemplos primero.** En `horas-extra`, la primera fila tiene un 2 en la tercera columna: el par
`((1 3) . 2)`. La segunda fila no tiene nada; la tercera, un 3 en la columna 1 y un 1 en la 5. Veinte
números se guardan en cuatro pares. `(elemento rala 3 5)` es 1, y `(elemento rala 2 2)`, 0, porque la
tabla no tiene ese par.

**Las posiciones.** Una lista de filas no dice en qué fila ni en qué columna está cada número: hay que
contarlas al recorrer. `fila-compacta` recorre una fila llevando dos datos más, el número de la fila,
`i`, que no cambia, y el de la columna, `j`, que crece en uno con cada elemento. `filas-compactas`
recorre las filas con su número, y junta los pares de cada una con `append`. Es el índice de
`numerada-desde`, del ejercicio 3-5-13, que crece con cada elemento.

**El diseño en cuatro pasos de `fila-compacta`.**

1. **Un ejemplo.** `(fila-compacta '(3 0 0 0 1) 3 1)` es `(((3 1) . 3) ((3 5) . 1))`.
2. **Cabeza y cola.** El 3, en la columna 1; el resto, `(0 0 0 1)`, empieza en la columna 2.
3. **El resultado sobre la cola.** `(fila-compacta '(0 0 0 1) 3 2)` es `(((3 5) . 1))`.
4. **Cómo combinar.** Si el primero no es 0, su par va adelante; si es 0, no se guarda.

**Leer y escribir.** La clave de cada par es la lista `(fila columna)`, que `valor-de` compara con
`equal?`, como las claves del autómata de la sección. `elemento` es `valor-de` con 0 por omisión: el 0
que la tabla no guarda vuelve como valor por omisión. `con-elemento` tiene dos casos: un 0 no se
guarda, así que se quita el par de esa posición, si estaba, con `sin-clave`; otro valor se escribe con
`sobrescrita`, que reemplaza el viejo o agrega el par.

::: solucion 3-9-37
:::

**Ambigüedades del enunciado.** `con-elemento` puede dejar el par nuevo en cualquier lugar: las
pruebas leen con `elemento`, o comparan la tabla ordenada por fila y columna. Una tabla escrita con
`extendida` también respondería bien a `elemento`, pero guardaría el par viejo tapado: después de
escribir un 0, `sin-clave` quitaría el nuevo y el viejo volvería a la vista.

**Otras soluciones.** Sin `append`: los pares de una fila se ponen delante de los de las filas
siguientes, que se pasan como argumento, como `pares-delante` en el ejercicio 3-8-23.

::: solucion 3-9-37 sin-append
:::

**Referencias.** La forma completa también se puede recuperar de la tabla, si se conocen la cantidad
de filas y de columnas: cada posición se lee con `elemento`.

## Ejercicio 3-9-40 — Un clasificador por reglas {#ejercicio-3-9-40}

**Las predicciones.** El `cond` pregunta en orden, y responde la primera cláusula que se cumple. Con
lluvia, viento fuerte y calor se cumplen la primera y la cuarta: gana la del cine. Con cielo
despejado, viento fuerte y temperatura templada se cumplen la tercera y la cuarta: bicicleta. El orden
de las cláusulas es parte de la decisión.

**Cuántos días.** Tres cielos, dos vientos y tres temperaturas: 18 combinaciones. Una tabla con una fila
por día sería una función finita como las de la sección, con claves de tres elementos, como las claves
`(estado entrada)` del autómata. Las reglas con `cualquiera` dicen lo mismo en cinco filas, más un
valor por omisión para las combinaciones que ninguna nombra.

**Ejemplos primero.** `(coincide? 'cualquiera 'fuerte)` es `#t`, `(coincide? 'calmo 'fuerte)` es `#f`.
`(cumple? '(despejado cualquiera templado) '(despejado fuerte templado))` es `#t`: cada rasgo cumple la
condición de su posición.

**Tres funciones, tres moldes.**

- `coincide?` no recorre nada: un `or` de las dos maneras de cumplir.
- `cumple?` recorre las dos listas a la vez, como `subconjunto?` recorre una: la primera condición que
  no se cumple responde `#f`, y la lista vacía de condiciones se cumple siempre.
- `categoria-de` es `valor-de` con otra comparación: en lugar de preguntar si la clave es igual a la
  buscada, pregunta si los rasgos cumplen las condiciones. Como `valor-de`, responde con la primera
  fila que sirve, y por eso el orden de las reglas importa igual que el de las cláusulas del `cond`.

::: solucion 3-9-40
:::

**El `cond` y la tabla.** Las dos versiones toman las mismas decisiones. La diferencia aparece al
cambiar las reglas: agregar un plan para los días nublados, calmos y calurosos es agregar una cláusula
al `cond`, es decir, cambiar el código; con la tabla, es agregar un par a la lista, y `categoria-de`
no cambia. Una prueba lo hace con `cons`, que pone la regla nueva adelante, donde gana a las otras.
Las reglas son un dato: se pueden leer, contar, escribir en un archivo o construir con otra función.

**Lo que Verificar no ve.** Las pruebas miran los valores. Una `categoria-de` escrita con `cond` y las
reglas copiadas en el código pasaría las pruebas con `reglas-del-paseo`, pero no la de la regla
nueva: esa sí exige leer la tabla.

**Otras soluciones.** Juntar las categorías de todas las reglas que se cumplen y tomar la primera. Hace
más trabajo, pero deja ver cuántas reglas se superponen: con `(lluvia fuerte calor)`, son `(cine
barrilete)`. Otro clasificador podría elegir entre ellas con otro criterio, como la regla más
específica, la que tiene menos `cualquiera`.

::: solucion 3-9-40 todas-las-que-cumplen
:::

## Ejercicio 3-9-41 — Recursión en la auxiliar por talle {#ejercicio-3-9-41}

**Las predicciones.** Cada cláusula pregunta si la medida es **menor** que el final de un rango: 94 no
es menor que 94, así que no es `s` sino `m`. Un rango incluye su comienzo y no su final, y por eso los
rangos no se superponen ni dejan huecos: 117.9 es `xl`. Lo que queda antes del primer rango o después
del último no tiene talle.

**La forma de la cascada.** Las cláusulas del medio son todas iguales: «si la medida es menor que
este número, este talle». Solo cambian los dos datos de cada una. Escritos como pares
`(hasta . talle)`, en orden, forman la tabla `rangos-de-saco`. El comienzo de cada rango no hace falta
escribirlo: es el final del anterior. Solo el primero necesita su comienzo, 86.

**El diseño en cuatro pasos.**

1. **Un ejemplo.** `(talle-desde 97 86 rangos-de-saco)` es `m`.
2. **Cabeza y cola.** El primer rango va de 86 hasta 94, con talle `s`; el resto empieza en 94.
3. **El resultado sobre la cola.** `(talle-desde 97 94 '((102 . m) …))` es `m`.
4. **Cómo combinar.** Si la medida está en el primer rango, su talle es la respuesta; si no, la del
   resto, que empieza donde termina el primero: 94.

Los casos que faltan: sin rangos, no hay talle; y una medida menor que el comienzo queda afuera.

**Una versión intermedia que falla.** Si se olvida la pregunta por el comienzo, 80 es `s`, porque es
menor que 94. La prueba «antes del primero» lo muestra. La pregunta por `desde` solo puede cumplirse
en la primera llamada: las siguientes reciben como comienzo un final que la medida ya alcanzó.

::: solucion 3-9-41
:::

**Una tabla, cualquier prenda.** `talle-desde` no sabe nada de sacos: recibe la tabla. Los talles de
ropa infantil por altura, desde 92 cm, son otra tabla, y la misma función los lee. Agregar un talle es
agregar un par, sin tocar el código. Es lo que hace la tabla de transiciones con `estado-final`.

**Otras soluciones.** El comienzo se puede mirar una sola vez, antes de recorrer: `talle-hasta`
recorre los rangos preguntando solo por su final.

::: solucion 3-9-41 un-solo-comienzo
:::

**Referencias.** Recorrer los rangos acumulando el talle encontrado es un plegado, y la sección 5.6
vuelve a `talle-desde` para escribirla sin recursión propia, con un plegado. El ejercicio 3-9-34
busca en otra tabla de intervalos, recorrida de mayor a menor.

## Ejercicio 3-9-42 — Validar números romanos {#ejercicio-3-9-42}

**Ejemplos primero.** `(x l i x)`, 49, está bien escrito: `xl` son las decenas y `ix` las unidades.
`(i i i i)` no: el 4 se escribe `iv`. Tampoco `(i c)`: la `i` solo resta a `v` y a `x`. Ni `(i v i)`:
después de una resta no viene nada más de la misma cifra.

**Una cifra, un patrón.** Las unidades se escriben con tres símbolos: `i` (uno), `v` (cinco) y `x`
(diez). Las formas válidas son `i`, `ii`, `iii`, `iv`, `v`, `vi`, `vii`, `viii` e `ix`. Un estado
recuerda cuántas `i` se pueden poner todavía: después de `v`, tres (`viii`); después de `vi`, dos;
después de `ii` o de `vii`, una; después de `iii`, `viii`, `iv` o `ix`, ninguna. Solo el estado de una
`i` sola, `una-i`, admite una resta: `v` o `x` después de ella cierran la cifra. Las decenas tienen el
mismo patrón con `x`, `l` y `c`, y eso es lo que muestra `transiciones-de-decenas`.

**Las filas de las unidades.** Las de dentro de las decenas son seis: tres desde
`una-x` y una desde cada `quedan-k-x` con `k` mayor que 0. Cambiando `x`, `l`, `c` por `i`, `v`, `x` y
los nombres de los estados, salen las seis de las unidades. `quedan-0-i` no tiene filas: después de
las unidades no viene nada.

```dot
digraph {
  rankdir=LR
  node [shape=ellipse]
  entrada [shape=point]
  antes [label="inicio o decenas"]
  ui [label="una-i", peripheries=2]
  q3 [label="quedan-3-i", peripheries=2]
  q2 [label="quedan-2-i", peripheries=2]
  q1 [label="quedan-1-i", peripheries=2]
  q0 [label="quedan-0-i", peripheries=2]
  entrada -> antes
  antes -> ui [label="i"]
  antes -> q3 [label="v"]
  ui -> q1 [label="i"]
  ui -> q0 [label="v, x"]
  q3 -> q2 [label="i"]
  q2 -> q1 [label="i"]
  q1 -> q0 [label="i"]
}
```

El dibujo es la parte de las unidades: el óvalo de la izquierda reúne el inicio y los cinco estados de
las decenas, desde cada uno de los cuales una `i` lleva a `una-i` y una `v` a `quedan-3-i`. Las líneas
dobles marcan los estados finales.

**Los estados finales.** Todos menos el inicio: un número puede terminar después de cualquier cifra,
pero la lista vacía no es un número. Una transición que falta lleva al estado 0, que no es final, y del
que no se sale: `(i i i i)` llega a `quedan-0-i` con tres `i`, y la cuarta no tiene fila.

**Las dos funciones.** `romano-valido?` le pasa al aceptador la tabla, el inicio y los finales; no hace
falta otra recursión, porque `estado-final` ya recorre la lista. `valor-si-bien-escrito` pregunta
antes de calcular: solo un número bien escrito tiene valor.

::: solucion 3-9-42
:::

**Por qué una tabla.** `valor-romano`, del ejercicio 3-7-31, mira cada símbolo y el siguiente: con dos
símbolos a la vista no puede saber que `(i i i i)` tiene uno de más, porque cada par de vecinos está
bien. El autómata recuerda, en su estado, lo que hace falta del pasado: cuántos símbolos iguales se
pusieron y si ya hubo una resta.

**Hasta mmmcmxcix.** Las centenas son otra cifra con el mismo patrón, con `c`, `d` y `m`; los miles son
solo `m`, `mm` o `mmm`. La tabla crece: a las seis filas de dentro de cada cifra se suman las de
entrada, dos (con el uno y con el cinco de la cifra) desde cada estado de las cifras anteriores. Como
todas las cifras repiten el patrón, la tabla se puede **generar** con una función. En la alternativa,
`filas-de-cifra` da las seis filas de dentro de una cifra, y `entradas-a-cifra`, las de entrada desde
una lista de estados; los estados son listas como `(decenas 2)`, que es `quedan-2-x`. La tabla generada
tiene 75 filas, y acepta del 1 al 3999: `(m m m c m x c i x)`, 3999, y `(m c m x c i v)`, 1994, que
`valor-si-bien-escrito` calcula.

::: solucion 3-9-42 hasta-3999
:::

**Lo que Verificar no ve.** Las pruebas solo usan números del 1 al 99, para que la versión hasta 3999
también las pase: no comprueban que `(c)` quede afuera en la versión pedida.

**Referencias.** El aceptador `aceptada?` es el del ejercicio 3-9-22. Las dos tablas se comprobaron
contra la escritura de cada número: aceptan exactamente las formas usuales, y ninguna otra palabra de
hasta cinco símbolos.

## Ejercicio 3-9-38 — Ventas de computadoras {#ejercicio-3-9-38}

**Ejemplos primero.** La máquina de Paula de marzo tiene procesador, placa, memoria, disco y gabinete:
180 000 + 95 000 + 45 000 + 60 000 + 40 000 = 420 000. En marzo, Ramiro vendió un monitor suelto
(150 000) y una máquina completa con monitor (570 000): 720 000, más que Juan (615 000) y que Paula. Se
vendieron seis memorias: una, dos, dos y una en cuatro máquinas.

**Una función por pregunta.** Cada una es un molde conocido:

- `precio-de-maquina` suma lo que `valor-de` da para cada componente: el molde «acumular» de la
  sección 3.4;
- `veces-vendido` suma, venta por venta, las `apariciones` del componente en su lista;
- `total-del-mes` y `total-del-vendedor` suman el importe de las ventas que cumplen una condición: el
  molde «filtrar» y el «acumular» a la vez;
- `importes-del-mes` es `comisiones` del ejercicio 3-9-36, con las ventas del mes: una tabla que suma
  con `sumada`;
- `vendedor-del-mes` ordena esa tabla con `antes-por-cuenta?`, que pone primero el importe mayor y
  desempata en orden alfabético, y toma el `car` del primer par.

**Una versión intermedia que falla.** Si `vendedor-del-mes` buscara el mayor importe en la lista de
ventas, en lugar de en la tabla de importes, respondería Juan en marzo: su máquina de 615 000 es la
venta más grande. Pero Ramiro vendió más en dos ventas. Primero hay que sumar por vendedor, y después
comparar.

::: solucion 3-9-38
:::

**El total según una pregunta.** `total-del-mes` y `total-del-vendedor` tienen la misma recursión, y
solo cambia la pregunta que decide si una venta se suma: su mes es el pedido, o su vendedor es el
pedido. La sección 5.4 escribe esa recursión una sola vez, con la pregunta como argumento. Con ella,
«¿hubo ventas en un mes?» es otra pregunta, sin otra recursión; aquí, `vendedor-del-mes` responde `#f`
cuando no las hubo.

**Ambigüedades del enunciado.** Un componente que no está en la tabla de precios vale 0. El empate lo
resuelve el orden alfabético, como pide el enunciado; sin esa regla, la respuesta dependería del orden
de las ventas.

**Otras soluciones.** Ordenar toda la tabla para quedarse con el primero hace más trabajo que el
necesario. `el-mejor` la recorre una sola vez, con el mejor par hasta el momento como acumulador:

::: solucion 3-9-38 sin-ordenar
:::

## Ejercicio 3-9-39 — Relaciones finitas {#ejercicio-3-9-39}

**Ejemplos primero.** En `vuelos`, Rosario se relaciona con Córdoba y con Mendoza: su imagen es
`(cordoba mendoza)`. Salta no es primero de ningún par, y su imagen es vacía. El dominio son las
ciudades de las que sale algún vuelo: `(rosario parana cordoba mendoza)`, cada una una vez. Componer
`vuelos` consigo misma da los destinos con una escala: de Rosario a Córdoba y de ahí a Salta, el par
`(rosario . salta)`.

**Las funciones del ejemplo son casos particulares.** En una función finita, la imagen de un elemento
tiene a lo sumo un elemento, el que da `valor-de`; en una relación, puede tener muchos, y `imagen-de`
los junta todos. `dominio` (del ejemplo `3-9-actualizar`) da los primeros con repetidos;
`dominio-de-relacion` les quita los repetidos con `sin-repetidos`. `funcion?` pregunta si los
primeros, con sus repetidos, ya son un conjunto. Y `inversa`, que ya está escrita, sirve tal cual
para relaciones.

**La composición.** Para cada par `(a . b)` de `r`, los `c` con los que `b` se relaciona en `s` son la
imagen de `b` en `s`, y cada uno da un par `(a . c)`. `pares-con` arma esos pares, y la recursión sobre
`r` los junta.

**Una versión intermedia que falla.** Sin quitar los repetidos, `(compuesta vuelos vuelos)` tiene dos
veces `(rosario . salta)`: por Córdoba y por Mendoza. Una relación es un conjunto, y la prueba «vuelos
con una escala» lo pide sin repetir. `sin-repetidos` deja la primera aparición, y por eso el orden
queda el de los pares de `r`.

**Simetría.** Una tabla de socios anota cada pareja una sola vez: `(lola . tito)`. Preguntar si dos
personas son socias es preguntar por el par en los dos órdenes: `vinculados?`. La tabla tiene solo los
casos verdaderos; cualquier otro par es falso, como en la relación «está casada con» que menciona el
texto. Una relación es **simétrica** si el invertido de cada par también está: su inversa está incluida
en ella. Y el **cierre simétrico** agrega lo que falta: la unión de la relación con su inversa, con
`union` de la sección 3.8, que no repite.

::: solucion 3-9-39
:::

**Una ley.** La inversa de una composición es la composición de las inversas, en el otro orden: ir de
`a` a `c` pasando por `b`, al revés, es ir de `c` a `b` y de `b` a `a`. Una de las pruebas la
comprueba con `vuelos`, comparando como conjuntos. Las leyes como esta son el arquetipo de MacLennan;
las funciones, el prototipo.

**Otras soluciones.** `vinculados?` también es la pertenencia al cierre simétrico, y `simetrica?` se
puede escribir recorriendo los pares, con `par-invertido` del ejemplo. La composición evita `append`
con `pares-delante`, como en el ejercicio 3-8-23.

::: solucion 3-9-39 con-el-cierre
:::

**Referencias.** El ejercicio 3-9-29 compone dos tablas, que son funciones: la imagen de cada valor
tiene a lo sumo un elemento. El capítulo 4 trata un grafo como una relación: la imagen de un nodo son
sus vecinos.
