# Práctica de la sección 5.4

Ejercicios de la sección «[5.4 Filtrar](./seccion-5-4.md)» del [capítulo 5](./index.md). El marcado
con ★, «particion y rechazados, con filtrar», está en el texto de la sección. Los de esta página
están ordenados por dificultad, y son más de los que caben en la semana: si hay una hora, el
recorrido sugerido es **5-4-14**, **5-4-20** y **5-4-12**. El resto es práctica optativa, con solución y pruebas. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-5-4.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, `filtrar`, `alguno?` y `todos?` son los de los ejemplos de la
sección, y `rechazados`, la del ★ 5-4-01. Los ejercicios que los usan los dan ya escritos en el
bloque.

## Dificultad (1)

::: predecir 5-4-02 Filtrar listas de listas y de números
**(1)** El bloque trae `filtrar`, `alguno?` y `todos?`, de los ejemplos
[5-4-filtrar](./seccion-5-4.md) y [5-4-alguno-y-todos](./seccion-5-4.md), y cinco listas: las
`compras` de cada día de una semana, unas `lecturas` de un sensor, las `comisiones` (cada una, el
conjunto de los estudiantes que la eligieron), tres `feriados` sin compras y una `mezcla` con datos
de todos los tipos.

Escribir cada expresión pedida **sin recursión**: una sola expresión con `filtrar`, `alguno?` o
`todos?`, y lo que haga falta de R5RS (`length`, `null?`, `pair?`, `zero?`, `symbol?`, …).

<small>Fuentes: ML-6.41, ML-6.42, ML-6.43, NAV-9.5, UNAM-P2-E2.</small>
:::

[Solución del ejercicio 5-4-02](./soluciones-5-4.md#ejercicio-5-4-02)

::: ejercicio 5-4-03 Inventarios con filtrar
**(1)** Un almacén guarda su inventario como una lista de artículos, registros como los de la
sección 4.1: `(crea-articulo nombre precio rubro)`, con los selectores `articulo-nombre`,
`articulo-precio` y `articulo-rubro`. El bloque trae el registro, un inventario de ejemplo,
`almacen`, y `filtrar`, `alguno?` y `todos?`, de los ejemplos [5-4-filtrar](./seccion-5-4.md) y
[5-4-alguno-y-todos](./seccion-5-4.md). Escribir cada función **sin recursión**: con `filtrar`,
`alguno?` o `todos?` y una `lambda`.

- **A.** `baratos`: los artículos de precio menor que 1000.
- **B.** `por-encima-de`: los artículos de precio mayor que uno dado.
  `(map articulo-nombre (por-encima-de 4000 almacen))` es `(asado pollo)`.
- **C.** `sin-el-articulo`: el inventario sin los artículos que se llaman como el nombre dado (un
  artículo retirado de la venta).
- **D.** `nombres-comunes`: los nombres de una lista que también están en otra, en el orden de la
  primera. `(nombres-comunes '(pan leche yerba) '(yerba cafe pan))` es `(pan yerba)`.
- **E.** `sin-carne?`: si ningún artículo del inventario es del rubro `carne`.
- **F.** `sin-las-frecuentes`: una lista de palabras sin las que aparecen en ella más de `k` veces;
  las demás quedan todas, en su orden. `(sin-las-frecuentes 2 '(el sol y el mar y el viento))` es
  `(sol y mar y viento)`: `el` está tres veces, e `y`, dos.

<small>Fuentes: HtDP2e-ej-269, HtDP2e-ej-287, CS2500-F14-Ex2-5b, CS2500-F14-Ex2-5d,
CS2500-F16-Ex2-2b, TSPL-12.4.3.</small>
:::

[Solución del ejercicio 5-4-03](./soluciones-5-4.md#ejercicio-5-4-03)

::: predecir 5-4-04 Predecir y completar filtros
**(1)** El bloque trae `filtrar`, `alguno?` y `todos?`, de los ejemplos de la sección,
`rechazados`, del ejercicio [5-4-01](./seccion-5-4.md), y dos listas, `numeros` y `palabras`.

- **A.** Predecir el valor de cada expresión. Si da un error, la respuesta es `error`.
- **B.** Completar la pregunta: escribir un filtro de `numeros` o de `palabras` que dé exactamente
  la sublista pedida.

<small>Fuentes: CS3-fa00-f-P5a, CS3-sp01-f-P1d, CS3-fa02-f-P1d.</small>
:::

[Solución del ejercicio 5-4-04](./soluciones-5-4.md#ejercicio-5-4-04)

::: ejercicio 5-4-05 Contar, sumar y rechazar
**(1)** El bloque trae `filtrar` y `alguno?`, de los ejemplos de la sección, `rechazados`, del
ejercicio 5-4-01, y las ventas del ejercicio 3-9-38: la tabla `precios`, la lista `ventas` (cada
venta es `(vendedor mes componentes)`), sus selectores, `precio-de-maquina` e `importe`, lo que vale
la máquina de una venta. Ninguna de las funciones pedidas se llama a sí misma.

- **A.** Escribir `cuantos-cumplen`, que recibe un predicado `p` y una lista y da cuántos elementos
  cumplen `p`. `(cuantos-cumplen odd? '(3 8 5 1))` es 3.
- **B.** Escribir `suma-de-los-que-cumplen`, que recibe un predicado y una lista de números y da la
  suma de los que lo cumplen. `(suma-de-los-que-cumplen even? '(3 10 4 7 6))` es 20, y con una lista
  en la que ninguno cumple, 0.
- **C.** Escribir `contiene?`, que dice si `x` es uno de los elementos de `l`, comparando con
  `equal?`, con `alguno?`. `(contiene? 'tala '(sauce tala ceibo))` es `#t`.
- **D.** El ejercicio 3-9-38 escribió `total-del-mes` y `total-del-vendedor` con la misma recursión,
  y solo cambiaba la pregunta que decide si una venta se suma. Escribir `total-segun`, que recibe esa
  pregunta (un predicado sobre ventas), las ventas y los precios, y da lo que suman las máquinas de
  las ventas que la cumplen. Escribir después `total-del-mes` y `total-del-vendedor` con
  `total-segun`, en una línea cada una. `(total-del-mes 4 ventas precios)` es 150000.

<small>Fuentes: FRSF-tp3-2C2025-C-9, FRSF-tp3-2C2025-A-5, MK-PL.</small>
:::

::: predecir 5-4-05 Contar, sumar y rechazar
- **E.** El bloque trae `filtrar`, `alguno?` y `rechazados`, una lista de palabras y una de números.
  Escribir cada expresión pedida.
:::

[Solución del ejercicio 5-4-05](./soluciones-5-4.md#ejercicio-5-4-05)

::: ejercicio 5-4-06 alguno? y todos?
**(1)** El bloque trae `alguno?` y `todos?`, de los ejemplos de la sección, `empieza-con`, del
ejemplo [5-3-currificar](./seccion-5-3.md), que recibe un prefijo y devuelve la pregunta «¿la cadena
empieza con ese prefijo?», y `multiplo?`, del ejercicio 1-6-01. Ninguna de las funciones pedidas se
llama a sí misma.

- **A.** Escribir `alguno-empieza-con?`, que recibe un prefijo y una lista de nombres y dice si
  alguno empieza con el prefijo (o es igual a él).
  `(alguno-empieza-con? "Mar" '("Ana" "Mariela" "Luis"))` es `#t`.
- **B.** Escribir `todos-empiezan-con?`, que recibe una inicial (una cadena de una letra) y una lista
  de nombres y dice si todos empiezan con esa inicial.
  `(todos-empiezan-con? "A" '("Ana" "Abel" "Luis"))` es `#f`.
- **C.** Escribir `todos-los-pares?`, que recibe un predicado de dos argumentos `r` y dos listas del
  mismo largo, y dice si `r` se cumple para cada par de elementos correspondientes: el primero de una
  con el primero de la otra, y así. Con `map` de dos listas, de la sección 5.1.
  `(todos-los-pares? < '(1 2 3) '(4 5 6))` es `#t`.
- **D.** Escribir `multiplo-de-alguno?`, que dice si un número es múltiplo de alguno de los de una
  lista. `(multiplo-de-alguno? 21 '(2 5 7))` es `#t`, porque 21 es múltiplo de 7.

¿Qué responde cada función con la lista vacía?

<small>Fuentes: HtDP2e-ej-271, HtDP2e-ej-289, HtDP2e-ej-404, FRBA-G4-OSL1.</small>
:::

[Solución del ejercicio 5-4-06](./soluciones-5-4.md#ejercicio-5-4-06)

::: ejercicio 5-4-07 Iniciales y partidos
**(1)** El bloque trae `filtrar`, de los ejemplos de la sección, `rechazados`, del ejercicio 5-4-01,
`mapeo-aplanado`, de la sección 5.2, e `iniciales` y `sigla`, del ejercicio 5-1-31. Ninguna de las
funciones pedidas se llama a sí misma.

- **A.** Escribir `iniciales-de-las-largas`, que recibe una lista de palabras y da la cadena de las
  iniciales de las palabras de más de una letra, tal como están escritas.
  `(iniciales-de-las-largas '("sistemas" "y" "redes" "a" "distancia"))` es `"srd"`.
- **B.** Muchas siglas saltean los artículos y las preposiciones. Escribir `sigla-sin-articulos`, que
  recibe las palabras y la lista de las que se saltean, y da la sigla de las demás.
  `(sigla-sin-articulos '("banco" "de" "la" "nación" "argentina") '("de" "la" "el"))` es `"BNA"`.
- **C.** Escribir `partidos`, que recibe dos listas de equipos del mismo largo, los locales y los
  visitantes, y da los partidos como pares `(local . visitante)`: el primero de una lista con el
  primero de la otra, y así. Un equipo no juega contra sí mismo: esos pares no van.
  `(partidos '(colon union rafaela) '(union union patronato))` es
  `((colon . union) (rafaela . patronato))`.
- **D.** Escribir `partidos-de-ida-y-vuelta`, que recibe una lista de equipos y da todos los partidos
  de cada uno contra cada uno de los otros, como local y como visitante: primero los del primer
  equipo como local, contra los demás en el orden de la lista; después los del segundo, y así.
  `(partidos-de-ida-y-vuelta '(colon union))` es `((colon . union) (union . colon))`.
- **E.** Cada pedido de una mesa es un par `(sabor . porciones)`, y cada pizza tiene 8 porciones.
  Escribir `pizzas-de`, que recibe un sabor y los pedidos, y da cuántas pizzas enteras de ese sabor
  hay que pedir para que alcancen. `(pizzas-de 'muzza '((muzza . 3) (fugazza . 2) (muzza . 6)))` es
  2: son 9 porciones, y una pizza no alcanza. Sin números inexactos.

<small>Fuentes: MK-PL.</small>
:::

[Solución del ejercicio 5-4-07](./soluciones-5-4.md#ejercicio-5-4-07)

::: ejercicio 5-4-08 Filtrar, currificado
**(1)** Dos fábricas que reciben la pregunta sola y devuelven la función que recorre la lista.

- **A.** Escribir `sin-apariciones-segun`, que recibe una prueba de igualdad y devuelve la función
  de dos argumentos, `x` y `l`, que da `l` sin **ninguno** de sus elementos iguales a `x` según esa
  prueba. Como en el ejercicio 5-1-10, la prueba recibe primero el elemento de la lista y después
  `x`. `quitado-segun`, de ese ejercicio, y `quitador`, del 5-3-16, quitaban solo el primero:
  `((sin-apariciones-segun =) 2 '(2 1 2 3))` es `(1 3)`. Con la recursión, sin `filtrar`.
- **B.** Definir en una línea, con `sin-apariciones-segun`, `sin-apariciones-simbolo`, la que
  compara con `eq?`: `(sin-apariciones-simbolo 'te '(te mate te cafe))` es `(mate cafe)`.
- **C.** El ejercicio 5-3-06 escribió `filtro-de` con el `filtrar` de la sección: recibe un
  predicado `p` y devuelve la función que, de una lista, deja los elementos que cumplen `p`, en su
  orden. Escribirla de nuevo, sin `filtrar`, que el bloque no trae: con la recursión adentro.
  `((filtro-de even?) '(1 2 3 4))` es `(2 4)`.

<small>Fuentes: TLS-multirember-f, TLS-multiremberT, CHI-T10-2.</small>
:::

::: predecir 5-4-08 Filtrar, currificado
El bloque trae `quitador`, del ejercicio 5-3-16, `filtrar` y `rechazados`, de la sección y del
ejercicio 5-4-01, e `igual-a`, del ejemplo [5-3-fabricas](./seccion-5-3.md).

- **D.** Predecir el valor de cada expresión. Si es un procedimiento, la respuesta es
  `procedimiento`; si da un error, `error`.
- **E.** Escribir cada expresión pedida sobre `pedido` y `notas`: la prueba y el valor, juntos en
  un solo predicado.
:::

[Solución del ejercicio 5-4-08](./soluciones-5-4.md#ejercicio-5-4-08)

::: ejercicio 5-4-09 El primero que cumple
**(1)** Buscar es quedarse con el primero que cumple una pregunta.

- **A.** Escribir `primero-que-cumple`, que recibe un predicado `p` y una lista, y da el primer
  elemento que cumple `p`, o `#f` si ninguno cumple. Con recursión, y sin aplicar `p` a ningún
  elemento después del que cumple. `(primero-que-cumple even? '(3 7 8 5 10))` es 8.
- **B.** Escribir `primer-multiplo-de`, que da el primer múltiplo de `k` en una lista de enteros, o
  `#f`. En una línea, con `primero-que-cumple` y una `lambda`.
  `(primer-multiplo-de 13 '(5 26 39 7))` es 26.
- **C.** Escribir `con-el-primero-al-frente`, que da la lista con el primer elemento que cumple `p`
  movido al principio, y los demás en su orden. Si ninguno cumple, la lista queda como está.
  `(con-el-primero-al-frente even? '(3 7 8 5 10))` es `(8 3 7 5 10)`.

<small>Fuentes: CHI-EJ-3.1, PRE-3.2a, CHI-T10-3, UA-P05-E1b.</small>
:::

[Solución del ejercicio 5-4-09](./soluciones-5-4.md#ejercicio-5-4-09)

::: ejercicio 5-4-10 Notas de alumnos
**(1)** Las notas de un curso van de 1 a 10, y una nota menor que 4 es un aplazo. Un alumno es un
par `(nombre . notas)`, que se escribe `(ana 8 6 9)`: su `car` es el nombre y su `cdr`, la lista de
sus notas. El bloque trae `promedio`, de la sección 3.4, y `filtrar` y `todos?`, de los ejemplos
[5-4-filtrar](./seccion-5-4.md) y [5-4-alguno-y-todos](./seccion-5-4.md). Escribir cada función
**sin recursión**, con `map`, `filtrar`, `todos?` o `apply`. Los promedios son exactos, con
racionales.

- **A.** `promedios`: de una lista de listas de notas, el promedio de cada una.
  `(promedios '((8 6) (7 9 4)))` es `(7 20/3)`.
- **B.** `promedios-sin-aplazos`: lo mismo, sin contar los aplazos. Si todas las notas de una lista
  son aplazos, no hay promedio, y en su lugar va `#f`: `(promedios-sin-aplazos '((6 2 4) (3 2)))` es
  `(5 #f)`.
- **C.** `mejores-notas`: la nota más alta de cada lista, que nunca está vacía.
- **D.** `aprobo?`: si todas las notas de una lista son mayores o iguales que un umbral.
- **E.** `aprobados`: los alumnos que aprobaron con un umbral, en su orden.
  `(aprobados 6 '((ana 8 6 9) (beto 7 3 10)))` es `((ana 8 6 9))`.

<small>Fuentes: FRBA-G4-OSL2..6.</small>
:::

[Solución del ejercicio 5-4-10](./soluciones-5-4.md#ejercicio-5-4-10)

## Dificultad (2)

::: ejercicio 5-4-11 Reconocer estrategias del dilema
**(2)** El dilema del prisionero de los ejercicios
[5-3-24 y 5-3-25](./practica-5-3.md) se puede jugar también de a tres: en cada ronda, cada jugador
elige `coopera` o `traiciona` frente a dos rivales. Las historias son las de 5-3-24, la jugada más
reciente primero. Una **estrategia de tres jugadores** recibe la historia propia y las de los dos
rivales, `(mias suyas-1 suyas-2)`, y devuelve la jugada de la ronda siguiente; su firma,
`(lista-de simbolo) (lista-de simbolo) (lista-de simbolo) -> simbolo`, se abrevia `estrategia-3`.
Con semilla, recibe además una semilla y devuelve el par `(jugada . semilla-nueva)`, como en 5-3-25.
El bloque trae `filtrar`, `alguno?` y `todos?`, de esta sección; `primeros`, de la 3.3, y
`respuestas`, que junta cada jugada mía con la que el rival jugó en la ronda siguiente.

- **A.** Escribir cinco estrategias de tres: `cooperadora-3`, que siempre coopera; `traidora-3`,
  que siempre traiciona; `azarosa-3`, con semilla, que sortea `(aleatorio semilla 1000)`, que da
  `(k . semilla-nueva)`, y coopera si $k < 500$; `ojo-por-ojo-duro`, que traiciona si **alguno** de
  los dos rivales traicionó en la ronda anterior, y `ojo-por-ojo-blando`, que traiciona solo si
  **los dos** traicionaron. Las dos últimas cooperan en la primera ronda, y se escriben con
  `alguno?` y `todos?` sobre la lista de las dos historias rivales.
- **B.** Escribir tres preguntas sobre la historia de un jugador: `siempre-coopero?`, con `todos?`;
  `alguna-vez-traiciono?`, con `alguno?`, y `juega-como?`, que recibe una estrategia de tres, la
  historia `h` de un jugador y las de sus dos rivales, y dice si en cada ronda de `h` el jugador
  jugó lo que esa estrategia habría jugado con las tres historias hasta la ronda anterior.
- **C.** Escribir `intolerante`, una estrategia de tres que coopera durante las diez primeras
  rondas y, después, traiciona si los dos rivales cooperaron siempre, y si no, coopera: castiga a
  los que cooperan sin mirar.
- **D.** Escribir `ingenuo?`, que recibe mi historia y la de un rival y dice si el rival respondió
  cooperando **cada vez** que yo traicioné, siempre que yo haya traicionado alguna vez en una ronda
  que ya tiene respuesta. Con `respuestas`, `filtrar` y `todos?`.
  `(ingenuo? '(coopera traiciona) '(coopera coopera))` es `#t`.
- **E.** De vuelta a dos jugadores, escribir `perdonadora`, la estrategia que perdona una traición
  aislada: traiciona solo si el rival traicionó en cada una de sus dos últimas jugadas. Con `todos?`
  y `primeros`.

<small>Fuentes: P2-10, P2-14, MITP-ps4prs-2.</small>
:::

[Solución del ejercicio 5-4-11](./soluciones-5-4.md#ejercicio-5-4-11)

::: ejercicio 5-4-12 Filtrar transacciones
**(2)** Las transacciones de una caja de ahorro son las del ejercicio 5-1-16:
`(crea-transaccion mes dia monto)`, con el monto negativo si es un retiro, y los selectores
`transaccion-mes`, `transaccion-dia` y `transaccion-monto`. Una transacción es **grande** si su
monto, sin el signo, pasa de un monto dado. El bloque trae el registro, una caja de ejemplo,
`caja-de-marzo`, y `filtrar`, del ejemplo [5-4-filtrar](./seccion-5-4.md).

- **A.** Completar `grandes-del-mes`, que da las transacciones de un mes que son grandes, en su
  orden. El bloque ya trae la forma: una pregunta interna, `grande-y-del-mes?`, que recibe una
  transacción y ve `mes` y `monto`, y `filtrar` con ella. Falta el cuerpo de la pregunta.
  `(grandes-del-mes caja-de-marzo 3 5000)` es la lista de las transacciones del 9 y del 28 de marzo.
- **B.** Escribir `del-mes`, las transacciones de un mes, y `grandes`, las grandes de cualquier mes,
  cada una con un filtro. Con ellas, escribir `grandes-del-mes-en-dos-filtros`, que da lo mismo que
  A filtrando dos veces: primero por el mes, después por el monto.

<small>Fuentes: CS3-fa92-mt2-P2a, CS3-fa92-mt2-P2b, CS3-fa92-mt2-P2c.</small>
:::

::: predecir 5-4-12 Filtrar transacciones
- **C.** Un error común es usar una función en lugar de otra: `>=` por `>`, `or` por `and`. Las
  dos pruebas de `grandes-del-mes` usan las cajas del bloque, `caja-1` y `caja-2`, con el mes 3 y el
  monto 5000. Elegir, para cada cambio en la solución de A, si rompe la prueba 1, la 2, las dos o
  ninguna. Se pueden probar los cambios en el bloque de A.
:::

[Solución del ejercicio 5-4-12](./soluciones-5-4.md#ejercicio-5-4-12)

::: ejercicio 5-4-13 Una agenda
**(2)** Una agenda es una lista de entradas de personal, las del ejercicio 4-1-07: cada una con el
apellido, la lista de nombres de pila, el salario y el puesto, y los selectores `entrada-apellido`,
`entrada-nombres`, `entrada-salario`, `entrada-puesto` y `primer-nombre`. El bloque los trae, con una
`agenda` de ejemplo, `filtrar` y `alguno?`, de los ejemplos [5-4-filtrar](./seccion-5-4.md) y
[5-4-alguno-y-todos](./seccion-5-4.md). Cada función que se pide es una **fábrica**: recibe uno o
dos datos y devuelve un predicado sobre entradas, que responde `#t` o `#f` y que se usa con
`filtrar`. Por eso sus nombres no llevan `?`, como `mayor-que` de la sección 5.3.

- **A.** `de-primer-nombre`: el predicado «el primero de los nombres de pila es este».
  `(map entrada-apellido (filtrar (de-primer-nombre "Ana") agenda))` es `("Ferro")`: Gil también se
  llama Ana, pero en segundo lugar.
- **B.** `con-salario-desde`, «el salario es al menos este»; `con-puesto`, «el puesto es este», y
  `con-salario-y-puesto`, que recibe un salario mínimo y un puesto y pregunta las dos cosas a la vez.
- **C.** `con-nombre`: «este nombre está entre los nombres de pila, en cualquier lugar». El bloque
  trae la `lambda`: falta su cuerpo. `(map entrada-apellido (filtrar (con-nombre "Ana") agenda))` es
  `("Ferro" "Gil")`.
- **D.** `con-salario-entre`: «el salario está entre estos dos, incluidos».

<small>Fuentes: Q1-9, Q1-10, Q1-11, Q1-12, FA02-Q1-12.</small>
:::

::: predecir 5-4-13 Una agenda
- **E.** Escribir cada expresión pedida **sin las fábricas** de arriba: con `filtrar`, `map`, una
  `lambda` y los selectores.
:::

[Solución del ejercicio 5-4-13](./soluciones-5-4.md#ejercicio-5-4-13)

::: ejercicio 5-4-14 Tomar y descartar mientras
**(2)** `filtrar` mira todos los elementos de la lista. A veces interesa solo el principio: los
elementos mientras cumplen una pregunta, hasta el primero que no la cumple.

- **A.** Escribir `primeros-positivos`, que da el tramo más largo del principio de una lista de
  números en el que todos son positivos. Sin funciones como argumentos: la pregunta va escrita
  adentro. `(primeros-positivos '(12 7 3 -1 5 8))` es `(12 7 3)`.
- **B.** Escribir `tomar-mientras`, que recibe un predicado `p` y una lista, y da sus primeros
  elementos mientras cumplen `p`: se detiene en el primero que no cumple, sin mirar los que siguen.
  `(tomar-mientras (lambda (x) (> x 2)) '(4 9 3 1 7))` es `(4 9 3)`.
- **C.** Escribir `descartar-mientras`, que da lo que queda de la lista después de quitar sus primeros
  elementos que cumplen `p`. `(descartar-mientras (lambda (x) (< x 4)) '(1 3 2 6 7 1))` es
  `(6 7 1)`.
- **D.** Con `tomar-mientras` y `descartar-mientras`, sin recursión: `sin-blancos-al-principio`, la
  cadena sin los espacios del principio, y `primera-palabra`, los caracteres desde el primero que no
  es un espacio hasta el espacio siguiente o el final. `(primera-palabra "  mate amargo")` es
  `"mate"`. El carácter espacio se escribe `#\space`.

El bloque trae `filtrar` para comparar: ¿qué dan `(filtrar even? '(2 4 5 6))` y
`(tomar-mientras even? '(2 4 5 6))`? ¿Y `(append (tomar-mientras p l) (descartar-mientras p l))`,
para cualquier `p` y cualquier `l`?

<small>Fuentes: FRSF-rkt03-B2, FRSF-rkt03-B3, CS2500-F17-Ex2-1.</small>
:::

[Solución del ejercicio 5-4-14](./soluciones-5-4.md#ejercicio-5-4-14)

::: ejercicio 5-4-15 Valores etiquetados
**(2)** Los abonados y los valores etiquetados son los de la guía telefónica de los ejercicios
4-4-18 y 4-4-27, en la [práctica de la sección 4.4](../capitulo-04-arboles-y-grafos/practica-4-4.md):
cada etiquetado junta un abonado con las teclas de su nombre. El bloque trae la barrera
(`crea-etiquetado`, `etiquetado-etiquetas`, `etiquetado-valor`, `primera-etiqueta`,
`sin-primera-etiqueta`, `abonado-etiquetado`…), los ocho abonados, la lista `etiquetados` con los
suyos, y `filtrar`, del ejemplo [5-4-filtrar](./seccion-5-4.md). Escribir, **sin recursión**:

- **A.** `con-primera-etiqueta`: los etiquetados de una lista cuya primera etiqueta es la tecla
  dada, sin esa etiqueta, en su orden. Ninguno tiene las etiquetas vacías. Con `filtrar` y `map`
  encadenados: primero quedarse con los de esa tecla, después quitarles la etiqueta.
  `(map etiquetado-etiquetas (con-primera-etiqueta etiquetados 5))` es `((8) (8 9))`: Lu y Luz.
- **B.** `por-primera-etiqueta`: el reparto de una lista de etiquetados en ocho listas, una por
  tecla de la 2 a la 9, cada una con los de esa primera etiqueta, ya sin ella. Con `map` sobre la
  lista de las teclas.

<small>Fuentes: CA-8.27.</small>
:::

[Solución del ejercicio 5-4-15](./soluciones-5-4.md#ejercicio-5-4-15)

::: ejercicio 5-4-16 Empacar
**(2)** En una mudanza, los objetos (símbolos) se guardan en **contenedores**. Un contenedor tiene
un nombre, una capacidad (cuántos objetos caben) y su contenido, la lista de los objetos que ya
tiene, el último guardado primero; el bloque trae su barrera (`crea-contenedor`,
`contenedor-nombre`, `contenedor-capacidad`, `contenedor-contenido` y `con-objeto`, que agrega un
objeto). Una **prueba** es una función de dos argumentos, el objeto y el contenedor, que dice si el
objeto se puede guardar ahí; su firma, `simbolo contenedor -> booleano`, se abrevia `prueba`. La de
siempre es `dentro-de-la-capacidad?`: hay lugar si el contenedor todavía no está lleno. El bloque
trae también `empaque`, que recibe los objetos, una prueba y los contenedores, guarda cada objeto,
en orden, en el primer contenedor que la prueba acepta, y devuelve la lista
`(sin-ubicar contenedores)`: los objetos que no entraron en ninguno y los contenedores cargados.
Trae, además, `alguno?` y `todos?`, de esta sección, y unos datos para probar.

- **A.** Escribir la fábrica `con-exceso-de`, que recibe un natural `n` y devuelve la prueba que
  acepta el objeto si, después de guardarlo, el contenedor no pasa su capacidad en más de `n`
  objetos. `((con-exceso-de 1) 'vasos (crea-contenedor 'chico 2 '(platos tazas)))` es `#t`.
- **B.** Escribir `compatibles-segun`, que recibe una lista de pares de objetos que no pueden ir
  juntos, como `(lavandina . arroz)`, y devuelve la prueba que acepta el objeto si ninguno de los
  que ya están en el contenedor forma con él uno de esos pares, en un orden o en el otro. Con
  `alguno?`.
- **C.** Escribir `prueba-conjunta`, que recibe una lista de pruebas y devuelve la prueba que acepta
  el objeto si todas las de la lista lo aceptan. Con `todos?`.
- **D.** Escribir `empaque-sucesivo`, que trabaja como `empaque` pero recibe una lista de pruebas,
  en general cada una más floja que la anterior: empaca con la primera, empaca los objetos que
  quedaron sin ubicar con la segunda, en los contenedores que dejó la primera, y así sigue. Cuando
  no quedan objetos o no quedan pruebas, devuelve `(sin-ubicar contenedores)`.
- **E.** Escribir `respeta-la-capacidad?`, que recibe lo que devuelve `empaque` y dice si ningún
  contenedor tiene más objetos que su capacidad.

<small>Fuentes: ST98-Q1-5, ST98-Q1-6, ST98-Q1-7.</small>
:::

::: predecir 5-4-16 Empacar
Cada fila es una llamada con los datos del bloque. Elegir **respeta** si, con cualquier dato y con
los contenedores dentro de su capacidad al empezar, ninguno termina con más objetos que ella;
**puede pasarse** si hay datos con los que alguno termina con más, y **error** si la llamada da un
error con los datos del bloque.
:::

[Solución del ejercicio 5-4-16](./soluciones-5-4.md#ejercicio-5-4-16)

::: ejercicio 5-4-17 Los nodos que cumplen
**(2)** Los árboles binarios son los de la sección 4.2, con su barrera (`arbol-vacio`,
`arbol-vacio?`, `crea-arbol`, `crea-hoja`, `arbol-raiz`, `arbol-izq`, `arbol-der`), que el bloque
trae escrita junto con `filtrar`, de esta sección, y `preorden`, de la 4.2. Las dos funciones que se
piden son fábricas: reciben la pregunta y devuelven la función que recorre el árbol.

- **A.** Escribir `nodos-que-cumplen`, que recibe un predicado `p` y devuelve la función que,
  aplicada a un árbol, da la lista de los valores de sus nodos que cumplen `p`, **en preorden**: la
  raíz, después los del subárbol izquierdo y después los del derecho. Con el árbol `a` de los ejemplos del bloque,
  de raíz 8, `((nodos-que-cumplen odd?) a)` es `(15 9 11)` y `((nodos-que-cumplen even?) a)` es
  `(8 2 6)`.
- **B.** Escribir `nodos-transformados-si`, que recibe un predicado `p` y una función `f`, y
  devuelve la función que, aplicada a un árbol, da un árbol **con la misma forma** en el que cada
  valor que cumple `p` se cambió por el que da `f`; los demás quedan como estaban.
  `((nodos-transformados-si odd? -) a)` es el árbol `a` con 15, 9 y 11 cambiados de signo.

<small>Fuentes: FRSF-parcial-1C2023-ej3, FRSF-parcial-1C2025-map-condicional-arbol.</small>
:::

[Solución del ejercicio 5-4-17](./soluciones-5-4.md#ejercicio-5-4-17)

::: ejercicio 5-4-18 Pertenecer con filtrar
**(2)** MacLennan define la pertenencia con un filtro: `x` pertenece a `l` si la lista de los
elementos de `l` iguales a `x` no es vacía.

- **A.** Escribir así `pertenece?`, la de la sección 3.2, sin recursión: con `filtrar`, que el
  bloque trae, y comparando con `equal?`. Tiene que responder `#t` o `#f`, como la original.
- **B.** Explicar por qué esta definición es correcta: que da `#t` exactamente cuando `x` está en
  `l`. Explicar también por qué, en una computadora que hace un paso por vez, es menos eficiente
  que la de la sección 3.2.

<small>Fuentes: ML-6.40.</small>
:::

::: predecir 5-4-18 Pertenecer con filtrar
- **C.** El bloque trae la `pertenece?` de la sección 3.2, `filtrar` y quiénes vinieron a un
  taller el `lunes` y el `martes`. Escribir cada expresión pedida como un filtro de un día cuya
  pregunta es la pertenencia al otro.
:::

[Solución del ejercicio 5-4-18](./soluciones-5-4.md#ejercicio-5-4-18)

::: ejercicio 5-4-19 Comprensiones escritas con map y filtrar
**(2)** Una lista por comprensión de Haskell, `[expr | var <- lista, condicion]`, da el valor de
`expr` para cada `var` de `lista` que cumple la condición. En Scheme es un filtro seguido de un
`map`. Este ejercicio arma ese código como un **dato**, con cuasicita (sección 1.4), sin
evaluarlo: Verificar compara la lista armada.

- **A.** Escribir `comprension-como-codigo`, que recibe `expr`, `var`, `lista` y `condicion` (tres
  expresiones citadas y un símbolo) y devuelve la lista
  `(map (lambda (var) expr) (filtrar (lambda (var) condicion) lista))`, con cada parámetro en su
  lugar: `(comprension-como-codigo '(* x x) 'x 'numeros '(odd? x))` es
  `(map (lambda (x) (* x x)) (filtrar (lambda (x) (odd? x)) numeros))`.
- **B.** Escribir `comprension-simplificada`, que arma lo mismo sin las partes que no hacen nada.
  Si la condición es `#t`, sin `filtrar`: `(map (lambda (var) expr) lista)`. Si `expr` es la misma
  `var`, sin `map`: `(filtrar (lambda (var) condicion) lista)`. Si pasan las dos cosas, solo
  `lista`.

<small>Fuentes: PY-fa22-lab12.list-comp-func.</small>
:::

::: predecir 5-4-19 Comprensiones escritas con map y filtrar
- **C.** El bloque trae `filtrar`, `pertenece?`, de la sección 3.2, una lista `numeros` y dos
  conjuntos, `a` y `b`. Escribir cada comprensión con `map` y `filtrar`, como en el ejercicio
  3-8-11 pero sin recursión, y la última, como el dato que arma la parte A.

<small>Fuentes: FRBA08-G2-4.1..4.5.</small>
:::

[Solución del ejercicio 5-4-19](./soluciones-5-4.md#ejercicio-5-4-19)

::: ejercicio 5-4-20 Simétricos y balanceados
**(2)** Los árboles son los del ejemplo [5-4-arboles-balanceados](./seccion-5-4.md), con el símbolo
`x` en cada nodo. El bloque trae la barrera de la sección 4.2, `mapeo-aplanado`, `filtrar`,
`arboles-con-hijos` y `balanceados` de ese ejemplo, `simetrico?` y `espejos?` del ★ 4-2-03, y
`espejo`, del ejemplo 4-2-espejo.

- **A.** Escribir `simetricos-balanceados`, que recibe un natural `n` y da los árboles completamente
  balanceados de `n` nodos que además son simétricos, en el orden en que los da `balanceados`. Sin
  recursión: se generan los balanceados y se filtran. `(simetricos-balanceados 3)` es
  `((x (x () ()) (x () ())))`, y `(simetricos-balanceados 4)` es `()`.
- **B.** Escribir `simetricos-armados`, que da la misma lista, en el mismo orden, sin generar ningún
  árbol que no sea simétrico.
- **C.** ¿Cuántos árboles completamente balanceados y simétricos tienen 57 nodos? ¿Cuál de las dos
  funciones conviene para averiguarlo? ¿Por qué, con una cantidad par de nodos, no hay ninguno?

<small>Fuentes: L99-P58 (problema 58 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito).</small>
:::

[Solución del ejercicio 5-4-20](./soluciones-5-4.md#ejercicio-5-4-20)

::: ejercicio 5-4-21 Balanceados en altura, de altura h
**(2)** Un árbol está **balanceado en altura** si en cada nodo las alturas de sus dos subárboles
difieren a lo sumo en 1. La altura es la del ejemplo 4-2-medir: el vacío tiene altura -1, y una
hoja, 0. El bloque trae la barrera de la sección 4.2, `altura`, `mapeo-aplanado`, `filtrar`,
`todos?` y `arboles-con-hijos`, del ejemplo [5-4-arboles-balanceados](./seccion-5-4.md).

- **A.** Escribir `balanceado-en-altura?`, que dice si un árbol está balanceado en altura.
  `(balanceado-en-altura? (crea-arbol 5 (crea-hoja 2) arbol-vacio))` es `#t`.
- **B.** Escribir `balanceados-en-altura`, que recibe una altura `h` (`h` ≥ -1) y da todos los
  árboles balanceados en altura de altura `h`, con el símbolo `x` en cada nodo, en cualquier orden.
  Generarlos directamente, sin filtrar: los dos subárboles de un árbol balanceado en altura de
  altura `h` tienen alturas `h` - 1 y `h` - 1, `h` - 1 y `h` - 2, o `h` - 2 y `h` - 1.
  `(balanceados-en-altura 0)` es `((x () ()))`, y `(balanceados-en-altura 1)` tiene tres árboles.
- **C.** Contar cuántos hay de altura 2 y cuántos de altura 3. *Ninety-Nine Lisp Problems* dice que
  hay 15 de altura 3: ¿por qué en el curso 15 es la cuenta de los de altura 2?

<small>Fuentes: L99-P59 (problema 59 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito con la
altura del curso).</small>
:::

[Solución del ejercicio 5-4-21](./soluciones-5-4.md#ejercicio-5-4-21)

::: ejercicio 5-4-22 Balanceados en altura, de n nodos
**(2)** Balanceado en altura y altura son los del ejercicio 5-4-21: en cada nodo, las alturas de
los dos hijos difieren a lo sumo en 1; el vacío tiene altura -1, y una hoja, 0. El bloque trae la
barrera de la sección 4.2, `cantidad-nodos`, `altura`, `intervalo`, `mapeo-aplanado`, `filtrar`,
`todos?` y `arboles-con-hijos`, y la solución del ejercicio 5-4-21, `balanceado-en-altura?` y
`balanceados-en-altura`.

- **A.** Escribir `minimo-de-nodos`, que recibe una altura `h` (`h` ≥ -1) y da la menor cantidad
  de nodos que puede tener un árbol balanceado en altura de altura `h`. `(minimo-de-nodos 2)` es 4.
- **B.** Escribir `maxima-altura`, que recibe una cantidad de nodos `n` y da la mayor altura que
  puede tener un árbol balanceado en altura de `n` nodos. `(maxima-altura 7)` es 3.
- **C.** Escribir `balanceados-en-altura-con-nodos`, que da todos los árboles balanceados en altura
  de `n` nodos, con `x` en cada nodo, en cualquier orden: generar con `balanceados-en-altura` los
  de cada altura posible y filtrar los que tienen `n` nodos. Con 4 nodos son cuatro árboles.
- **D.** ¿Cuántos árboles balanceados en altura tienen 15 nodos? ¿Se puede averiguar con C en el
  navegador?

<small>Fuentes: L99-P60 (problema 60 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito con la
altura del curso).</small>
:::

[Solución del ejercicio 5-4-22](./soluciones-5-4.md#ejercicio-5-4-22)

## Dificultad (3)

::: ejercicio 5-4-23 Árboles frondosos
**(3)** Un árbol binario es **frondoso** si cada nodo que no es una hoja tiene sus dos hijos. Con la
barrera de la sección 4.2, una hoja es `(crea-hoja 'x)`, y un nodo interno, `(crea-arbol 'x i d)`
con `i` y `d` frondosos, ninguno vacío. El árbol vacío no es frondoso. El bloque trae la barrera,
`hoja?` del ejemplo 4-2-medir, `intervalo`, `mapeo-aplanado`, `filtrar`, y `arboles-con-hijos` y
`arboles-de`, del ejemplo [5-4-arboles-balanceados](./seccion-5-4.md).

- **A.** Escribir `frondosos`, que recibe un natural `n` y da todos los árboles frondosos de `n`
  hojas (con 0 hojas, ninguno). El orden queda fijado así: primero los que tienen una hoja en el
  hijo izquierdo, después los que tienen dos, y así hasta `n` - 1; para cada reparto, en el orden de
  `arboles-con-hijos`. `(frondosos 2)` es `((x (x () ()) (x () ())))`, y `(frondosos 4)` tiene
  cinco árboles.
- **B.** Escribir `frondoso?`, que dice si un árbol es frondoso.
  `(frondoso? (crea-arbol 'x (crea-hoja 'x) arbol-vacio))` es `#f`.
- **C.** Escribir `frondosos-filtrados`, que da la misma lista que A, en el mismo orden, de otra
  manera: genera con `arboles-de` todos los árboles que tienen tantos nodos como un frondoso de `n`
  hojas, y se queda con los frondosos. ¿Cuántos nodos tiene un frondoso de `n` hojas?
- **D.** Contar cuántos frondosos hay de 1 a 7 hojas. ¿Dónde apareció antes esa sucesión?

<small>Fuentes: CS2500-F14-Ex2-6.</small>
:::

[Solución del ejercicio 5-4-23](./soluciones-5-4.md#ejercicio-5-4-23)
