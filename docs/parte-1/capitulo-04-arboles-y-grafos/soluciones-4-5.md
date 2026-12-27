---
search: false
---

# Soluciones de la sección 4.5

Soluciones de los ejercicios de la sección «[4.5 Listas anidadas como árboles](./seccion-4-5.md)» del
[capítulo 4](./index.md): los ★ del texto y los de su [práctica](./practica-4-5.md), en el orden de la
práctica.

## Ejercicio 4-5-01 — Invertir en todos los niveles {#ejercicio-4-5-01}

**Ejemplos primero.**

- `(reversa-profunda '(sol luna mar))` es `(mar luna sol)`: sin sublistas, es la reversa de la
  sección 3.3.
- `(reversa-profunda '((1 2) (3 4)))` es `((4 3) (2 1))`: las dos sublistas cambian de lugar, y cada
  una queda invertida.
- `(reversa-profunda '(a (b (c d)) e))` es `(e ((d c) b) a)`: la `(c d)`, dos niveles adentro, también
  se invierte.
- `(reversa-profunda '())` es `()`.

**Los casos.** Son las tres preguntas de la plantilla:

1. la lista vacía: no hay nada que invertir, y el resultado es `'()`;
2. un primero que es un átomo: va al final de la reversa del resto, tal como está;
3. un primero que es una lista: va al final de la reversa del resto, pero invertido él también.

**El diseño en cuatro pasos**, con `((1 2) (3 4))`:

1. El resultado esperado es `((4 3) (2 1))`.
2. La lista empieza con una lista, `(1 2)`, y su resto es `((3 4))`.
3. Se supone que `(reversa-profunda '((3 4)))` ya responde `((4 3))`, y que
   `(reversa-profunda '(1 2))` responde `(2 1)`.
4. Hay que poner `(2 1)` al final de `((4 3))`. `append` pega dos listas, así que el elemento va
   envuelto en una lista de uno: `(append '((4 3)) (list '(2 1)))` es `((4 3) (2 1))`.

**Una versión intermedia que falla.** Si en la tercera cláusula falta el `list`, `append` pega los
elementos de la sublista invertida en lugar de la sublista:

```scheme sin-ejecutar
        (else
         (append (reversa-profunda (cdr l))
                 (reversa-profunda (car l))))
```

Con `((1 2) (3 4))` da `(4 3 2 1)`: el resultado quedó plano. La segunda cláusula necesita el `list`
por lo mismo, y ahí el error se nota pronto: `(append '() 'b)` da `b`, que no es una lista, y el
`append` siguiente falla. En la tercera pasa inadvertido, porque la sublista invertida sí es una
lista: es la versión 1 de la tabla.

**Las cinco versiones** de la parte B, en el orden de la tabla:

- **Versión 1, incorrecta.** Le falta el `list` de la tercera cláusula: es la versión intermedia de
  arriba.
- **Versión 2, correcta.** Es la alternativa con `if` de más abajo, con la pregunta invertida:
  `pair?` responde lo contrario de `atomo?`, y las dos ramas del `if` están intercambiadas.
- **Versión 3, incorrecta.** Es la reversa de la sección 3.3: invierte el primer nivel y deja cada
  sublista como estaba. Con `((1 2) (3 4))` da `((3 4) (1 2))`.
- **Versión 4, correcta.** Recibe cualquier S-expresión, no solo listas. Un átomo queda igual, y la
  lista vacía, que es un átomo para `atomo?`, también: es el caso base. Con un par, invierte el `cdr`
  y pone al final el `car`, invertido; si el `car` es un átomo, invertirlo lo deja igual. Hace dos
  preguntas en lugar de tres, porque mira el par entero y no su `car`.
- **Versión 5, incorrecta.** Con un átomo primero, lo pone adelante y no al final: `(a b c)` queda
  `(a b c)`.

La solución, y debajo la tabla con sus respuestas:

::: solucion 4-5-01
:::

**Por qué funciona.** Pensando en una capa: la reversa del resto ya tiene sus elementos en orden
inverso y cada sublista invertida, y el primero, invertido si hace falta, es el que tiene que quedar
último. No hay otro lugar donde ponerlo.

**Otras soluciones.** Las dos últimas cláusulas solo difieren en el elemento que va al final. Un `if`
es una expresión, con un valor, y puede elegir ese elemento adentro del `list`. Así lo escribe la
solución guiada en la que se basa este ejercicio:

::: solucion 4-5-01 con-if
:::

La reversa de la sección 3.3 copia la lista en cada `append`, y hace unos $n^2/2$ pasos con una lista
de $n$ elementos; la sección 3.7 la escribió en un solo recorrido, con un acumulador. Aquí se puede
hacer lo mismo: cada elemento pasa adelante del acumulador, invertido si es una lista. La sublista se
invierte con `reversa-profunda`, que empieza un acumulador propio, vacío:

::: solucion 4-5-01 con-acumulador
:::

**Referencias.** La reversa con `append` está en la sección 3.3, y con acumulador, en la 3.7
(`invertida-sobre`); la plantilla de tres preguntas, en el ejemplo 4-5-s-expresiones; el espejo de un
árbol binario, que también invierte en todos los niveles, en la sección 4.2.

## Ejercicio 4-5-02 — ¿Son iguales dos S-expresiones? {#ejercicio-4-5-02}

**Lo que muestran las predicciones.** `equal?` exige la misma forma y los mismos átomos en los mismos
lugares. Tener los mismos átomos en el mismo orden no alcanza (la segunda fila), y una lista vacía
interior es un elemento como cualquier otro (la quinta). Eso es lo que `iguales?` tiene que imitar.
La tabla, con sus respuestas, está debajo de la solución.

**Ejemplos primero.**

- `(iguales? 'mate 'mate)` es `#t`, y `(iguales? 'mate 'te)`, `#f`: dos átomos se comparan con `eqv?`.
- `(iguales? 'a '(a))` es `#f`: un átomo y una lista nunca son iguales.
- `(iguales? '() '())` es `#t`.
- `(iguales? '((a b) c) '(a (b c)))` es `#f`: los mismos átomos, con otra forma.

**Dos listas: nueve casos.** Conviene empezar por dos listas de S-expresiones, como hace *The Little
Schemer*. Cada una puede tener tres formas: vacía, con un átomo primero o con una lista primero. Con
dos listas hay $3 \times 3 = 9$ combinaciones, y una función con nueve preguntas las atiende todas.
Pero muchas tienen la misma respuesta:

- las dos vacías: `#t`;
- una vacía y la otra no (cuatro combinaciones): `#f`;
- las dos con un átomo primero: los átomos tienen que ser `eqv?`, y los restos, iguales;
- una con un átomo primero y la otra con una lista primero (dos combinaciones): `#f`;
- las dos con una lista primero: los primeros tienen que ser iguales, como listas, y los restos
  también.

**Cuatro combinaciones.** Las tres últimas líneas comparan dos primeros, que son S-expresiones, y después
los restos. Si hay una función que compara **dos S-expresiones**, las tres se vuelven una: «los
primeros son iguales y los restos son iguales». Esa función es la que pide el ejercicio, y tiene sus
propias preguntas: dos átomos se comparan con `eqv?`; un átomo y una lista no son iguales; dos listas
se comparan con la función de las listas. Quedan dos funciones que se llaman entre sí, como el árbol y
el bosque de la sección 4.4: `iguales?` y `listas-iguales?`, con tres preguntas cada una. Las
combinaciones de `iguales?` son cuatro (átomo y átomo, átomo y lista, lista y átomo, lista y lista), y
las dos mixtas, que responden `#f`, van juntas en una pregunta con `or`.

**El diseño en cuatro pasos** de `listas-iguales?`, con `((a b) c)` y `((a b) c)`:

1. El resultado esperado es `#t`.
2. Las dos listas tienen un primero, `(a b)`, y un resto, `(c)`.
3. Se supone que `(iguales? '(a b) '(a b))` responde `#t`, y `(listas-iguales? '(c) '(c))`, también.
4. Las dos tienen que valer `#t`: se combinan con `and`, que deja de evaluar en cuanto una es `#f`.

**Una versión intermedia que falla.** Si `iguales?` compara todo con `eqv?`, sin mirar si los datos
son listas, dos listas escritas por separado con los mismos elementos no son el mismo par, y `eqv?`
responde `#f`:

```scheme sin-ejecutar
(define (iguales? s1 s2)
  (eqv? s1 s2))
```

`(iguales? '(a (b c)) '(a (b c)))` da `#f`. `eqv?` sirve para los átomos, no para comparar lo que hay
adentro de dos pares.

::: solucion 4-5-02
:::

**Lo que Verificar no ve.** El enunciado pide no usar `equal?`, y Verificar no lo puede comprobar:
compara los valores con los que da `equal?`, como la última prueba. Una solución que llame a `equal?`
pasa las pruebas, pero no es lo que pide el ejercicio.

**Una ambigüedad.** Las pruebas no usan cadenas. `eqv?` no dice que dos cadenas escritas por separado
sean iguales, aunque tengan el mismo texto, y en ese punto `iguales?` y `equal?` difieren:
`(equal? "mate" "mate")` es `#t`. Para que `iguales?` compare cadenas como `equal?`, la primera
cláusula pregunta además `string?` y usa `string=?`.

**Otras soluciones.** `atomo?` dice `#t` para `'()`, y por eso el resto de una lista también es una
S-expresión: la lista vacía es un átomo, y un resto con elementos es una lista. Entonces `iguales?`
puede llamarse a sí misma con los dos `car` y con los dos `cdr`, y `listas-iguales?` sobra: dos listas
de largos distintos llegan, en algún momento, a comparar `'()` con un par, y ahí la segunda pregunta
responde `#f`.

::: solucion 4-5-02 una-sola-funcion
:::

**Referencias.** La versión plana, con `eqv?` y dos listas, es el ejercicio 3-6-03; las tres
igualdades, `eq?`, `eqv?` y `equal?`, están en la sección 3.6; la recursión mutua del árbol y el
bosque, en la sección 4.4.

## Ejercicio 4-5-03 — Dibujar y escribir listas anidadas {#ejercicio-4-5-03}

**Tres constructores, tres resultados.** Con dos listas, `frutas` y `numeros`, las tres formas de
juntarlas dan tres datos distintos:

- `append` pega los **elementos** de las dos: `(pera uva 1 2 3)`, una lista plana de cinco;
- `cons` pone la **primera lista entera** adelante de los elementos de la segunda:
  `((pera uva) 1 2 3)`, cuatro elementos, el primero una lista;
- `list` arma una lista con las **dos listas** como elementos: `((pera uva) (1 2 3))`, dos.

`length` lo confirma, porque cuenta solo los elementos del primer nivel, los hijos de la raíz en el
dibujo por niveles. La misma diferencia entre `cons` y `append` separa a `sustituida` de `aplanada` en
el texto de la sección: una conserva los paréntesis y la otra los pierde.

**Una lista que se anida a la derecha.** `(list 'a (list 'b (list 'c 'd)))` es `(a (b (c d)))`: cada
`list` tiene dos argumentos, y el segundo es otra lista. Como árbol, cada nivel tiene un átomo a la
izquierda y una lista a la derecha:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  l0 [shape=point, width=0.12, label=""]
  l1 [shape=point, width=0.12, label=""]
  l2 [shape=point, width=0.12, label=""]
  na [label="a"]
  nb [label="b"]
  nc [label="c"]
  nd [label="d"]
  l0 -> na
  l0 -> l1
  l1 -> nb
  l1 -> l2
  l2 -> nc
  l2 -> nd
}
```

En cajas y punteros, cada lista de dos elementos ocupa dos pares, y el `car` del segundo par de cada
una baja a la lista siguiente:

```dot cajas
digraph {
  { rank=same; p1 p2 }
  { rank=same; q1 q2 }
  { rank=same; r1 r2 }
  p1 [label="<car> a|<cdr> "]
  p2 [label="<car> |<cdr> ⏚"]
  q1 [label="<car> b|<cdr> "]
  q2 [label="<car> |<cdr> ⏚"]
  r1 [label="<car> c|<cdr> "]
  r2 [label="<car> d|<cdr> ⏚"]
  p1:cdr:c -> p2
  p2:car:c -> q1
  q1:cdr:c -> q2
  q2:car:c -> r1
  r1:cdr:c -> r2
}
```

El árbol tiene tres nodos que son listas, y las cajas, seis pares: uno por elemento de cada lista.

**La recursión doble.** `arbol-de-vacios` llama dos veces a sí misma con `n - 1` y junta los dos
resultados con `cons`. Para 0 da `()`. Para 1 da `(cons '() '())`: un par con la lista vacía en las
dos mitades. El `cdr` vacío lo vuelve una lista de un elemento, y ese elemento es `()`: Scheme lo
escribe `(())`. Para 2 da `(cons '(()) '(()))`, que se escribe `((()) ())`: el `car` es la lista
`(())`, y el `cdr`, `(())`, aporta un elemento más, la lista vacía. Su diagrama de cajas tiene tres
pares, y cada mitad vacía baja a tierra:

```dot cajas
digraph {
  { rank=same; p1 p2 }
  { rank=same; q1 }
  p1 [label="<car> |<cdr> "]
  p2 [label="<car> ⏚|<cdr> ⏚"]
  q1 [label="<car> ⏚|<cdr> ⏚"]
  p1:cdr:c -> p2
  p1:car:c -> q1
}
```

Cada llamada arma pares nuevos, así que el `car` y el `cdr` del par de arriba señalan a dos pares
distintos, aunque los dos se escriban `(())`. Si la función calculara una sola vez
`(arbol-de-vacios (- n 1))`, con un `let`, y usara el valor dos veces, las dos flechas llegarían al
mismo par: el dato se escribiría igual, pero habría dos pares en lugar de tres. Para predecir lo que
escribe el intérprete, las dos versiones dan lo mismo.

**Del dibujo a la lista.** Se lee el dibujo de arriba hacia abajo: cada punto abre un par de
paréntesis, y sus hijos, de izquierda a derecha, son los elementos de esa lista. La raíz tiene cuatro
hijos: `a`, un punto, otro punto y `g`. El primer punto tiene otro punto, con `b` y `c`, y la `d`:
`((b c) d)`. El segundo tiene la `e` y un punto con la `f` sola: `(e (f))`. Juntos:
`(a ((b c) d) (e (f)) g)`. Una forma de comprobarlo es pedir partes con `car` y `cdr`: el tercer
elemento, `(car (cdr (cdr l)))`, tiene que ser `(e (f))`.

**De la lista a los niveles.** El nivel de una hoja es la cantidad de pares de paréntesis que la encierran,
que es la cantidad de puntos por los que se pasa para llegar a ella desde la raíz. En
`((1 (2)) (3 4) ((5) 6))` todos los elementos de la raíz son listas, así que el nivel 1 no tiene
hojas, y su lista es `()`:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  l0 [shape=point, width=0.12, label=""]
  l1 [shape=point, width=0.12, label=""]
  l2 [shape=point, width=0.12, label=""]
  l3 [shape=point, width=0.12, label=""]
  l4 [shape=point, width=0.12, label=""]
  l5 [shape=point, width=0.12, label=""]
  n1 [label="1"]
  n2 [label="2"]
  n3 [label="3"]
  n4 [label="4"]
  n5 [label="5"]
  n6 [label="6"]
  l0 -> l1
  l0 -> l2
  l0 -> l3
  l1 -> n1
  l1 -> l4
  l4 -> n2
  l2 -> n3
  l2 -> n4
  l3 -> l5
  l3 -> n6
  l5 -> n5
}
```

En el nivel 2 están el 1, el 3, el 4 y el 6, y en el 3, el 2 y el 5: la lista de niveles es
`(() (1 3 4 6) (2 5))`. En `(a (b (c)) d (e))`, `a` y `d` cuelgan de la raíz, `b` y `e` están un nivel
más abajo, y `c`, dos: `((a d) (b e) (c))`. La cantidad de listas de niveles es la `profundidad` del
ejemplo de la sección: 3 en los dos casos.

La tabla, con sus respuestas:

::: solucion 4-5-03
:::

**Lo que queda fuera.** La fuente sigue con la traza de `map` sobre una lista anidada, que necesita
funciones como argumento: está en el capítulo 5.

**Referencias.** `cons`, `list` y `append` están en las secciones 1.3 y 3.3; el dibujo por niveles y
las cajas de un mismo dato, en el texto de esta sección; la profundidad, en el ejemplo
4-5-profundidad; la recursión doble que repite trabajo, en el ejercicio 2-3-03.

## Ejercicio 4-5-04 — Contar y quitar a cualquier profundidad {#ejercicio-4-5-04}

**A. Qué hace `misterio`.** Las filas muestran que cuenta: da 0 cuando `x` no está, y suma uno por
cada aparición, en cualquier nivel. Sus preguntas son las de la plantilla de tres preguntas de la
sección, en otro orden y en un solo `cond`: la lista vacía, un primero que es un par (una lista con
elementos), un primero igual a `x`, y otro átomo. Es `apariciones-profundas`, del ejemplo
4-5-s-expresiones, que pregunta primero por el átomo y lo parte en dos con un `cond` adentro.

Las dos últimas filas miran el borde. La lista vacía no es un par, así que `misterio` no la abre: la
compara con `x`, y si `x` es `'()`, la cuenta. Una lista con elementos, en cambio, siempre se abre, y
nunca se compara: `(misterio '(b) '(a (b) c))` es 0 aunque `(b)` esté en la lista. `misterio` cuenta
átomos; para contar una sublista entera habría que compararla con `equal?` antes de abrirla.

**B. El nombre.** Un buen nombre dice qué devuelve la función: una cantidad de apariciones, a
cualquier profundidad. `apariciones` ya es la función plana de la sección 3.4, y la regla del curso
agrega el sufijo `-profundas` a la versión que entra en las sublistas.

La tabla, con sus respuestas, está debajo de la solución.

**C. Quitar: ejemplos primero.**

- `(sin-todos-profunda 'a '(a b a c))` es `(b c)`: sin sublistas, es `sin-todos` de la sección 3.5.
- `(sin-todos-profunda 'mate '((mate cocido) (te (mate)) mate))` es `((cocido) (te ()))`.
- `(sin-todos-profunda 'a '(a (a) ((a))))` es `(() (()))`: las sublistas se vacían, pero no
  desaparecen.
- `(sin-todos-profunda 'a '())` es `()`.

**Los casos.** La plantilla de tres preguntas, con la del átomo partida en dos, como en `sustituida`:

1. la lista vacía: no hay nada que quitar, `'()`;
2. un primero que es un átomo igual a `x`: se saltea, y queda lo que da el resto;
3. un primero que es otro átomo: va adelante del resto, con `cons`;
4. un primero que es una lista: se le quita `x` a ella y al resto, y se juntan con `cons`.

**Sale de `sustituida`.** Las dos funciones tienen el mismo esqueleto, y solo difiere la cláusula del
átomo igual. `sustituida` pone `nuevo` en su lugar, `(cons nuevo (sustituida nuevo viejo (cdr l)))`;
`sin-todos-profunda` no pone nada, `(sin-todos-profunda x (cdr l))`. Las otras dos respuestas son las
mismas, con otro nombre. `apariciones-profundas` es la otra mitad del ejercicio: el mismo esqueleto,
pero en lugar de armar una lista suma, con 1 en la cláusula del átomo igual, nada en la del otro
átomo, y la suma del `car` y el `cdr` en la última.

**El diseño en cuatro pasos**, con `x` = `mate` y `((te (mate)) mate)`:

1. El resultado esperado es `((te ()))`.
2. La lista empieza con una lista, `(te (mate))`, y su resto es `(mate)`.
3. Se supone que `(sin-todos-profunda 'mate '(te (mate)))` ya da `(te ())` y que
   `(sin-todos-profunda 'mate '(mate))` da `()`.
4. La sublista limpia va adelante del resto limpio: `(cons '(te ()) '())` es `((te ()))`.

**Una versión intermedia que falla.** Si la cláusula de la lista junta con `append`, como en
`aplanada`, los paréntesis de la sublista se pierden:

```scheme sin-ejecutar
        (else (append (sin-todos-profunda x (car l))
                      (sin-todos-profunda x (cdr l))))
```

Con el pedido da `(cocido te)`: quita los `mate`, pero aplana la lista. La sublista es **un**
elemento, y se agrega con un solo `cons`.

::: solucion 4-5-04
:::

**La sublista vacía.** El enunciado pide conservar la forma, y por eso `(mate)` queda `()` en lugar de
desaparecer. Es la lectura de *The Little Schemer*, y es la que hace que el resultado tenga los mismos
paréntesis que la entrada. Si se quisiera borrar la sublista que se vacía, la cuarta respuesta
tendría que mirar el resultado antes de ponerlo, y una lista vacía que ya estaba en la entrada no se
distinguiría de una que se vació.

**Otras soluciones.** Como `misterio`, las preguntas pueden ir en un solo `cond`, con la del par
primero. Si el `car` no es un par, es un átomo, y basta preguntar si es `x`:

::: solucion 4-5-04 cuatro-clausulas
:::

*Simply Scheme* llega a la misma función por otro camino: primero escribe una función por nivel de
una estructura fija (un libro con capítulos, párrafos y oraciones) y después las reemplaza por una
sola, que no sabe cuántos niveles hay y recurre sobre el `car` y el `cdr`.

**Referencias.** `apariciones-profundas` está en el ejemplo 4-5-s-expresiones, y `sustituida`, en el
ejemplo 4-5-sustituir; las versiones planas, `apariciones` y `sin-todos`, en las secciones 3.4 y 3.5;
la regla de los nombres, en el ejercicio 4-4-12.

## Ejercicio 4-5-05 — Insertar a cualquier profundidad {#ejercicio-4-5-05}

**Ejemplos primero.**

- `(insertado-a-la-derecha-profundo 'y 'x '(x a x))` es `(x y a x y)`: sin sublistas, es
  `insertado-a-la-derecha-de-todos` del ejercicio 3-5-06.
- `(insertado-a-la-derecha-profundo 'azul 'mar '((el mar) dice (mar)))` es
  `((el mar azul) dice (mar azul))`: cada `mar` queda seguido de `azul`, adentro de su sublista.
- `(insertado-a-la-izquierda-profundo 'un 'rio '(rio (y (rio))))` es `(un rio (y (un rio)))`.
- Con la lista vacía, las dos dan `()`.

**Los casos.** La plantilla de tres preguntas de la sección, con la del átomo partida en dos, como en
`sustituida`:

1. la lista vacía: `'()`;
2. un primero igual a `viejo`: quedan dos elementos donde había uno, `viejo` y `nuevo` (o `nuevo` y
   `viejo`), delante del resto procesado;
3. otro átomo: queda igual, delante del resto procesado;
4. una lista primero: se procesa ella y el resto, y se juntan con `cons`.

**Sale de `sustituida`.** De nuevo cambia una sola respuesta, la del átomo igual. `sustituida` pone
un elemento en su lugar, `nuevo`; `sin-todos-profunda`, del ejercicio 4-5-04, ninguno; estas dos,
dos. Las dos funciones del ejercicio solo difieren en el orden de esos dos `cons`.

**El diseño en cuatro pasos** de la parte A, con `nuevo` = `azul`, `viejo` = `mar` y
`((el mar) dice (mar))`:

1. El resultado esperado es `((el mar azul) dice (mar azul))`.
2. La lista empieza con una lista, `(el mar)`, y su resto es `(dice (mar))`.
3. Se supone que la función ya da `(el mar azul)` con la sublista y `(dice (mar azul))` con el resto.
4. La sublista procesada va adelante del resto procesado, con `cons`.

**Una versión intermedia que falla.** Si la respuesta del átomo igual llama a la función con `l` en
lugar de `(cdr l)`, como quien piensa «ya agregué `nuevo`, ahora sigo»:

```scheme sin-ejecutar
               ((equal? (car l) viejo)
                (cons nuevo (insertado-a-la-izquierda-profundo nuevo viejo l)))
```

la llamada recibe otra vez la misma lista, que empieza otra vez con `viejo`, y la cuenta no termina:
`l` no se achicó. Cada llamada tiene que recibir una parte más chica, y el `viejo` ya atendido va a
mano, con su propio `cons`.

**Cuando `nuevo` es igual a `viejo`.** `(insertado-a-la-derecha-profundo 'a 'a '(a (b a)))` es
`(a a (b a a))`, y termina: la función recorre la lista que recibió, no la que va armando, así que la
`a` agregada nunca se vuelve a mirar.

::: solucion 4-5-05
:::

**Otras soluciones.** Las cuatro funciones de la familia se pueden escribir con una sola idea: cada
átomo se cambia por una **lista** de elementos, que `append` pone delante del resto procesado. Para
insertar a la derecha, esa lista es `(viejo nuevo)` si el átomo es `viejo`, y `(átomo)` si no; para
insertar a la izquierda, `(nuevo viejo)`. Con `()` sería `sin-todos-profunda`, y con `(nuevo)`,
`sustituida`. El `if` elige la lista, porque es una expresión que tiene valor:

::: solucion 4-5-05 con-reemplazo
:::

El capítulo 5 da un paso más: con la función que arma esa lista como argumento, las cuatro son una
sola.

**Referencias.** Las versiones planas están en la sección 3.5 y en el ejercicio 3-5-06; `sustituida`,
en el ejemplo 4-5-sustituir; quitar a cualquier profundidad, en el ejercicio 4-5-04.

## Ejercicio 4-5-06 — ¿Está a cualquier profundidad? {#ejercicio-4-5-06}

**A. Ejemplos primero.**

- `(pertenece-profundo? 'c '(a b c))` es `#t`: sin sublistas, es `pertenece?` de la sección 3.2.
- `(pertenece-profundo? 'mate '((te) (cafe (mate))))` es `#t`: el `mate` está dos niveles adentro.
- `(pertenece-profundo? 'mate '((te) (cafe)))` es `#f`, y con la lista vacía, también.

**Los casos.** La plantilla de tres preguntas de la sección:

1. la lista vacía: no tiene nada, `#f`;
2. un átomo primero: `x` está si es ese átomo **o** si está en el resto;
3. una lista primero: `x` está si está en ella **o** en el resto.

Cada respuesta con dos posibilidades es un `or`, que deja de evaluar en cuanto una da `#t`. Por eso
la función no recorre la lista entera cuando encuentra `x` temprano.

**El diseño en cuatro pasos**, con `((te) (cafe (mate)))`:

1. El resultado esperado es `#t`.
2. La lista empieza con una lista, `(te)`, y su resto es `((cafe (mate)))`.
3. Se supone que la función ya responde `#f` con `(te)` y `#t` con el resto.
4. Alcanza con que una de las dos sea `#t`: `(or #f #t)` es `#t`.

**Una versión intermedia que falla.** La pertenencia plana, que solo pregunta por el `car` y sigue
por el `cdr`, nunca entra en una sublista:

```scheme sin-ejecutar
(define (pertenece-profundo? x l)
  (cond ((null? l) #f)
        (else (or (equal? (car l) x)
                  (pertenece-profundo? x (cdr l))))))
```

Con `((te) (cafe (mate)))` compara `mate` con `(te)` y con `(cafe (mate))`, y responde `#f`. Le falta
la tercera pregunta: un primero que es una lista se recorre.

**B. Qué aparición encuentra.** `or` evalúa sus argumentos de izquierda a derecha, y la tercera
cláusula pregunta primero por el `car`. Entonces la búsqueda sigue el orden en que los átomos están
escritos, y entra hasta el fondo de cada sublista antes de pasar a la siguiente: encuentra el `mate`
escrito primero, que puede ser el más profundo. Si se invierte el `or` de la tercera cláusula, una
sublista se mira después de todo lo que la sigue, y en `(((mate)) te mate)` responde el último `mate`.
La cláusula del átomo no cambia, así que en `(mate (mate))` sigue respondiendo el primero. El valor es
`#t` en todos los casos: el orden solo cambia cuánto trabajo hace la función.

**C. La marca.** `?` es un símbolo como cualquier otro: el identificador más corto que termina en
`?`. `tiene-marca?` es `pertenece-profundo?` con el primer argumento fijo, y no hace falta escribir
otra recursión. El capítulo 5 da nombre a esta idea, la de fijar un argumento de una función.

**D. Palabras.** En una estructura de palabras no hay átomos sueltos: los símbolos están solo adentro
de las palabras. La plantilla tiene las mismas tres preguntas, pero la segunda cambia: en lugar de
«¿el primero es un átomo?», «¿el primero es una palabra?». Una palabra es una hoja del árbol, aunque
sea una lista, y se compara entera con `equal?`; una estructura se recorre. Por eso `(a r)` no está:
la búsqueda nunca abre `(m a r)` para mirar sus letras.

`palabra?` mira solo el `car`: una palabra empieza con un símbolo, y una estructura, con una lista.
Alcanza porque las dos son listas no vacías; con una lista vacía en la estructura, `palabra?` pediría
el `car` de `'()` y daría un error.

La solución, y debajo la tabla de la parte B con sus respuestas:

::: solucion 4-5-06
:::

**Una ambigüedad.** `pertenece-profundo?` busca átomos. Si `x` es una lista, como `(b)`, la respuesta
es `#f` aunque `(b)` esté en `l`, porque las sublistas se abren y nunca se comparan. La lista vacía,
que es un átomo para `atomo?`, sí se encuentra: `(pertenece-profundo? '() '(a () b))` es `#t`.
`palabra-en?` es la versión que compara listas enteras, porque sabe cuáles son las hojas.

**Otras soluciones.** En las dos últimas cláusulas, el segundo argumento del `or` es el mismo: la
búsqueda en el resto. Se lo puede sacar afuera, y un `if` decide qué se pregunta del primero: si es
un átomo, si es `x`; si es una lista, si `x` está adentro. Así escribe la pertenencia en listas
anidadas *PrePLAI: Scheme y Programación Funcional*, de Éric Tanter, y la misma forma sirve para las
palabras:

::: solucion 4-5-06 or-afuera
:::

**Referencias.** `pertenece?` está en la sección 3.2; la plantilla, en el ejemplo
4-5-s-expresiones; la búsqueda en un árbol binario con `or`, `pertenece-arbol?`, en la sección 4.2;
la pertenencia vista como una reducción, en el ejercicio 4-5-08.

## Ejercicio 4-5-07 — Armar y desarmar anidamientos {#ejercicio-4-5-07}

**A. Ejemplos primero.**

- `(desenvuelto 'k)` es `k`, y `(cantidad-de-envolturas 'k)` es 0: `(envuelto 'k 0)` es `k`.
- `(desenvuelto '((k)))` es `k`, y `(cantidad-de-envolturas '((k)))` es 2.
- `(desenvuelto (envuelto 'sol 5))` es `sol`: desenvolver deshace lo que hizo `envuelto`.

**Dos preguntas, no tres.** Lo que arma `envuelto` es un átomo o una lista de **un** elemento, que es
a su vez algo armado por `envuelto`. Esa es la definición del dato, y de ella salen las dos
preguntas: ¿es un átomo?, o es una lista de un elemento. No hace falta preguntar por la lista vacía
ni recorrer el `cdr`, que siempre es `'()`: toda la información está en el `car`. Es la misma forma
que `envuelto`, pero al revés: `envuelto` cuenta hacia abajo desde `n` y agrega un par de paréntesis
en cada paso; `cantidad-de-envolturas` quita uno en cada paso y suma 1.

**Pensar en una capa.** Para `((k))`: no es un átomo, y su `car` es `(k)`. Si
`(cantidad-de-envolturas '(k))` ya da 1, el resultado es uno más, 2, por el par de paréntesis de
afuera.

**B. Una recursión plana.** `sin-sublistas` no entra en las sublistas: las saltea. Tiene las tres
preguntas de la plantilla, pero la tercera recurre solo sobre el `cdr`, como `lista-de-atomos?` de la
sección 1.8. Es el molde «filtrar» de la sección 3.5, con «es un átomo» como condición.

**Una versión intermedia que falla.** Si la tercera cláusula recurre también sobre el `car`, como en
la plantilla de la sección, los átomos de las sublistas suben al primer nivel:

```scheme sin-ejecutar
        (else (append (sin-sublistas (car l))
                      (sin-sublistas (cdr l))))
```

Con `((a b) c (d) e)` da `(a b c d e)`, que es `aplanada`, del ejemplo 4-5-aplanar. El enunciado pide
quitar las sublistas, no sus paréntesis.

**C. Sin recursión.** `corrido-a-la-derecha` solo reacomoda: toma las tres partes, `a`, `b` y `c`,
con `car` y `cdr`, y arma con `list` la lista nueva, `(a (b c))`. Los elementos pueden ser cualquier
S-expresión, y no se recorren: `(corrido-a-la-derecha '((a b) (c d)))` es `(a (b (c d)))`. Leídas
como árboles binarios con los datos en las hojas, las dos funciones son **rotaciones**: cambian la
forma del árbol y dejan las hojas en el mismo orden. Los árboles de búsqueda balanceados las usan para
acortar una rama, como los rojinegros del ejercicio 4-3-12.

::: solucion 4-5-07
:::

**Una ambigüedad.** El enunciado de A habla de datos armados por `envuelto` con un átomo adentro. Si
`x` es una lista, como en `(envuelto '(a b) 1)`, que es `((a b))`, `desenvuelto` sigue bajando por el
`car` y devuelve `a`, y `cantidad-de-envolturas` cuenta 2: no hay forma de saber dónde terminaban
los paréntesis de `envuelto` y empezaban los de `x`. Con la lista vacía no pasa, porque es un átomo:
`(desenvuelto '(()))` es `()`.

**Otras soluciones.** Desenvolver es aplanar y quedarse con el único átomo, y las envolturas de una
lista son su profundidad: las dos funciones se pueden escribir con `aplanada` y `profundidad`, de los
ejemplos de la sección, preguntando antes por el átomo, porque esas funciones reciben listas.
`sin-sublistas` se puede escribir con dos `if`, y las rotaciones, con un `let` que nombra las tres
partes antes de armar el resultado:

::: solucion 4-5-07 con-profundidad
:::

Las funciones de la sección hacen más trabajo que el necesario: recorren el `cdr`, que aquí siempre
es vacío. Sirven para comprobar el resultado, y las de dos preguntas dicen mejor cómo es el dato.

**Referencias.** `envuelto` está en el ejercicio 3-6-16; `lista-de-atomos?`, en la sección 1.8;
`aplanada` y `profundidad`, en los ejemplos 4-5-aplanar y 4-5-profundidad; los árboles rojinegros, en
el ejercicio 4-3-12.

## Ejercicio 4-5-08 — Reducir una lista anidada {#ejercicio-4-5-08}

**Ejemplos primero.**

- `(cadena-concatenada '(a b c))` es `"abc"`, y `(cadena-concatenada '((pa) ((ra)) (gu (as))))`,
  `"paraguas"`: las letras en el orden en que están escritos los símbolos.
- `(todos-positivos-profundo? '((5) (0)))` es `#f`: el 0 no es positivo.
- `(maximo-profundo '(((9))))` es 9: un solo número, adentro de tres listas.
- `(suma-profunda '(1 (2 (3 (4))) 5))` es 15.

**Un solo esqueleto.** Las cuatro reducciones tienen las tres preguntas de la plantilla de la sección,
y solo cambian tres cosas: qué da la lista vacía, qué aporta un átomo y con qué se combinan las dos
partes. `suma-profunda` es `cantidad-atomos`, del ejemplo 4-5-s-expresiones, con cada número en lugar
de un 1. `cadena-concatenada` cambia el 0 por `""`, el número por el nombre del símbolo, y `+` por
`string-append`. `todos-positivos-profundo?` usa `#t` y `and`; `pertenece-profundo?`, del ejercicio
4-5-06, `#f` y `or`. La tabla de la parte E reúne esas elecciones.

**El valor de la lista vacía.** Es el neutro de la combinación: el valor que, combinado con otro, lo
deja igual. $0 + n = n$, `(string-append "" c)` es `c`, `(and #t b)` es `b` y `(or #f b)` es `b`.
Por eso la lista vacía aporta 0 a una suma y `#t` a un «todos»: en ella no hay ningún número que no
sea positivo.

**El diseño en cuatro pasos** de `todos-positivos-profundo?`, con `((5 2) (0))`:

1. El resultado esperado es `#f`.
2. La lista empieza con una lista, `(5 2)`, y su resto es `((0))`.
3. Se supone que la función ya responde `#t` con `(5 2)` y `#f` con `((0))`.
4. Tienen que ser positivos los del `car` **y** los del `cdr`: `(and #t #f)` es `#f`.

**C. Una reducción sin neutro.** La lista vacía no tiene un mayor número, y `max` no tiene neutro
entre los números exactos. Por eso `maximo-profundo` recibe listas no vacías, y su caso base es la
lista de **un** elemento, `(null? (cdr l))`, cuyo máximo es el de ese elemento: el número mismo, o el
máximo de la sublista. La versión plana del capítulo 3 hacía la misma elección.

**Una versión intermedia que falla.** Con el caso base de las otras, la lista vacía, hay que inventar
un valor para ella:

```scheme sin-ejecutar
(define (maximo-profundo l)
  (cond ((null? l) 0)
        ((atomo? (car l)) (max (car l) (maximo-profundo (cdr l))))
        (else (max (maximo-profundo (car l))
                   (maximo-profundo (cdr l))))))
```

Funciona con números positivos, pero `(maximo-profundo '(-3 (-1 -7)))` da 0, que no está en la lista. El
0 compite con todos los números como si fuera uno más.

::: solucion 4-5-08
:::

**A. Del símbolo a la cadena y de vuelta.** Un símbolo no se puede pegar a otro: se pasa a cadena con
`symbol->string`, se pega con `string-append`, y el resultado vuelve a ser un símbolo con
`string->symbol`, como `simbolo-pegado` del ejemplo 1-5-apply. Con una lista sin símbolos, la cadena
es `""`, y el símbolo de la cadena vacía es un dato raro, que cada intérprete escribe a su manera: por
eso `simbolo-concatenado` pide al menos un símbolo.

**Una ambigüedad.** El enunciado excluye las listas vacías interiores. Para `atomo?`, `'()` es un
átomo, y las funciones lo tratarían como un número o un símbolo: `(suma-profunda '((1) ()))` pide
`(+ '() 0)`, que es un error. Una lista de listas como las del laboratorio de la fuente puede tener
una vacía. Para admitirlas, la segunda pregunta puede ser `(number? (car l))` en lugar de
`(atomo? (car l))`: la lista vacía cae en la tercera cláusula, y su suma es 0.

**Otras soluciones.** Aplanar primero reduce todo a listas planas: la suma es `(apply + …)`, el
máximo, `(apply max …)`, y los positivos, `todos-positivos?` del capítulo 3. Las funciones quedan de
una línea, a cambio de armar una lista intermedia:

::: solucion 4-5-08 con-aplanada
:::

Y la elección entre átomo y lista se puede hacer adentro de la combinación, con un `if` que da el
valor del primero. En `maximo-profundo`, un `let` lo calcula una sola vez y después se decide si queda
solo o compite con el máximo del resto:

::: solucion 4-5-08 con-let
:::

**Lo que queda fuera.** Las fuentes escriben también estas funciones con `map*` y `foldl*`, que
reciben la operación como argumento: la de PrePLAI arma con `foldl*` cualquier reducción sobre las
hojas, eligiendo el valor inicial y la combinación, que son las dos columnas de la parte E. Necesitan
funciones como argumento, y están en el capítulo 5.

**Referencias.** `cantidad-atomos` está en el ejemplo 4-5-s-expresiones; `aplanada`, en el ejemplo
4-5-aplanar; las versiones planas, en las secciones 3.4 y 3.7; `simbolo-pegado`, en la sección 1.5; la
pertenencia, en el ejercicio 4-5-06.

## Ejercicio 4-5-09 — Mariposas {#ejercicio-4-5-09}

**Ejemplos primero.**

- `(pares-de-alas 'cuerpo)` es 0: el cuerpo solo no tiene alas.
- `(pares-de-alas '(ala cuerpo ala))` es 1, y `(pares-de-alas '(ala (ala cuerpo ala) ala))`, 2.
- `(mariposa-con-alas 2)` es `(ala (ala cuerpo ala) ala)`.
- `(mariposa? '(ala (cuerpo) ala))` es `#f`: el cuerpo entre paréntesis es una lista de un elemento,
  no el símbolo `cuerpo`.

**Los casos salen de la definición.** Una mariposa tiene dos formas, y cada función hace una pregunta
por cada una: el cuerpo solo, o un par de alas alrededor de otra mariposa. La mariposa de adentro es
el segundo elemento de la lista, `(car (cdr m))`, y es la única parte de la misma naturaleza que el
todo: las alas son átomos, y no se recorren. Por eso hay una sola llamada recursiva, aunque la
mariposa sea una lista anidada. Es la regla 6 del recuadro de la sección: se recurre sobre las partes
de la misma naturaleza que el todo.

**El diseño en cuatro pasos** de `pares-de-alas`, con `(ala (ala cuerpo ala) ala)`:

1. El resultado esperado es 2.
2. No es el cuerpo: es un par de alas alrededor de `(ala cuerpo ala)`.
3. Se supone que `(pares-de-alas '(ala cuerpo ala))` ya responde 1.
4. Falta el par de afuera: $1 + 1 = 2$.

**Una versión intermedia que falla.** Si la recursión toma el `cdr`, como en una lista plana, la
segunda llamada recibe `((ala cuerpo ala) ala)`, que no es una mariposa:

```scheme sin-ejecutar
(define (pares-de-alas m)
  (if (equal? m 'cuerpo)
      0
      (+ 1 (pares-de-alas (cdr m)))))
```

Esa lista no es `cuerpo`, así que la función sigue tomando `cdr`: `(ala)`, después `()`, y el `cdr`
de la lista vacía es un error. La plantilla la da la definición del dato, no la costumbre de recorrer
el `cdr`.

**B. Armar.** `mariposa-con-alas` es `envuelto`, del ejercicio 3-6-16, con un ala a cada lado en lugar
de un par de paréntesis solos: para 0, el cuerpo; para `n`, un par de alas alrededor de la mariposa de
`n - 1`.

**C. Reconocer.** `mariposa?` recibe un dato cualquiera, así que no puede pedir el `car` sin saber
antes que hay un par. Cada frase de la definición es una pregunta, unida con `and`: es un par, su
primero es `ala`, hay un segundo y es una mariposa, hay un tercero y es `ala`, y no hay más. `and` deja
de evaluar en cuanto una da `#f`, así que un `car` nunca se pide sobre algo que no es un par. Es lo
mismo que hizo `arbol-nario?` en el ejercicio 4-4-02.

::: solucion 4-5-09
:::

**La mariposa como lista anidada.** Cada par de alas agrega un par de paréntesis, y por eso los pares
de alas de una mariposa que es una lista son su `profundidad`, la del ejemplo de la sección. También
se podrían contar los átomos: una mariposa de `n` pares tiene `2n + 1`, las alas y el cuerpo. Estas
cuentas valen porque el dato es una mariposa; la versión de dos preguntas dice mejor qué es.

**Otras soluciones.** Con `profundidad` para A, y con `list?` y `length` para C, que piden de una vez
que el dato sea una lista de tres elementos:

::: solucion 4-5-09 con-profundidad
:::

**Referencias.** `envuelto` está en el ejercicio 3-6-16; `profundidad`, en el ejemplo
4-5-profundidad; el predicado que traduce una definición de datos, en el ejercicio 4-4-02.

## Ejercicio 4-5-10 — Copiar un árbol de pares {#ejercicio-4-5-10}

**Ejemplos primero.**

- `(copia 'sol)` es `sol`, y `(copia '())` es `()`: lo que no es un par queda igual.
- `(copia '(a . b))` es `(a . b)`: un par nuevo, con `a` en el `car` y `b` en el `cdr`.
- `(copia '((a . b) c))` es `((a . b) c)`: el par de afuera es nuevo, y también el `(a . b)` de
  adentro y los pares de la lista.

**Los casos.** Un árbol de pares tiene dos formas: es un par o no lo es. Hay una pregunta por cada
una, `pair?`:

1. si `x` no es un par, es un átomo, y la copia es `x` mismo: un átomo no tiene partes que copiar;
2. si `x` es un par, su `car` y su `cdr` son árboles de pares, de la misma naturaleza que `x`. Se
   copian los dos, y con `cons` se arma un par nuevo que los junta.

**El diseño en cuatro pasos**, con `((a . b) c)`:

1. El resultado esperado es `((a . b) c)`, armado con pares nuevos.
2. Es un par: su `car` es `(a . b)` y su `cdr` es `(c)`.
3. Se supone que `(copia '(a . b))` ya responde `(a . b)` y `(copia '(c))`, `(c)`, cada uno con pares
   nuevos.
4. `(cons '(a . b) '(c))` es `((a . b) c)`, con un par nuevo más, el de afuera.

La solución, y debajo la tabla de `misterio` con sus respuestas:

::: solucion 4-5-10
:::

**Dos preguntas en lugar de tres.** La plantilla de la sección recorre una **lista** de S-expresiones:
pregunta si la lista está vacía, si su primero es un átomo o si es una lista, y llama a la función
sobre el `cdr` solo cuando ya sabe que es una lista. `copia` no supone que el `cdr` sea una lista:
lo trata como un árbol de pares cualquiera, y la pregunta `pair?` del paso siguiente decide qué es.
Por eso le alcanzan dos preguntas, y por eso sirve también para los pares con punto. Con la plantilla
de tres preguntas, la versión intermedia falla justo ahí:

```scheme sin-ejecutar
(define (copia l)
  (cond ((null? l) '())
        ((atomo? (car l)) (cons (car l) (copia (cdr l))))
        (else (cons (copia (car l)) (copia (cdr l))))))
```

Con `(a . b)`, el `car` es un átomo, y la segunda cláusula llama a `(copia 'b)`. `b` no es la lista
vacía, así que la segunda pregunta pide `(car 'b)`, y eso es un error. Con listas propias, en cambio,
funciona: el último `cdr` es siempre `'()`. Las dos preguntas sirven para los dos casos porque no hacen
ninguna suposición sobre el `cdr`. Es el mismo esquema que la versión 4 de la tabla del ejercicio
4-5-01, que también recibía una S-expresión cualquiera y miraba el par entero.

**La copia es otra.** Las seis primeras pruebas comparan con `equal?`, que mira la forma y los
átomos. `(define (copia x) x)` las pasa todas, y no copia nada. Las dos últimas lo descubren: `eq?`
dice si dos pares son **el mismo** par, y un `cons` siempre arma un par nuevo, que nunca es `eq?` a
uno que ya existía. La copia es igual al original, pero no es el original. En un programa sin
mutación, como los de la Parte I, la diferencia no se nota en ningún resultado: importará cuando un
par se pueda modificar.

**Los argumentos de `cons`, al revés.** `misterio` pone la copia del `cdr` en el `car` y la del
`car` en el `cdr`, en todos los pares. El resultado tiene los mismos átomos, en cada par cambiados
de lado: es el **espejo** del árbol de pares, como el espejo de un árbol binario de la sección 4.2.
Una lista deja de serlo, porque su `'()` final pasa al `car` del último par. Así queda `(a b)`
después de `misterio`, el par de afuera arriba a la izquierda:

```dot cajas
digraph {
  p1 [label="<car> |<cdr> a"]
  p2 [label="<car> ⏚|<cdr> b"]
  p1:car:c -> p2
}
```

La tabla, con sus respuestas, está debajo de la solución, más arriba.

**Referencias.** La plantilla de tres preguntas, en el ejemplo 4-5-s-expresiones; los pares con
punto, en la sección 1.3; `eq?` y `equal?`, en la sección 3.6; el espejo de un árbol binario, en la
sección 4.2. El ejercicio 4-5-18 cuenta y quita los puntos de un árbol de pares con las mismas dos
preguntas.

## Ejercicio 4-5-11 — XML como S-expresiones {#ejercicio-4-5-11}

**De XML a S-expresión.** Se lee el documento de afuera hacia adentro. Cada etiqueta de apertura
abre un paréntesis con el nombre del elemento; si trae atributos, la sigue una lista con un par de
paréntesis por atributo; después va el contenido, y la etiqueta de cierre cierra el paréntesis. Así,
`<paso desde="norte" hasta="sur" />` es `(paso ((desde "norte") (hasta "sur")))`: los dos
paréntesis seguidos marcan el comienzo de la lista de atributos, y uno solo, el de un elemento del
contenido.

**De S-expresión a XML.** Es el camino inverso: cada lista que empieza con un símbolo es un elemento,
y se escribe con su etiqueta de apertura, su contenido y su etiqueta de cierre. Las cadenas del
contenido pasan al documento sin comillas: son el texto. En la tabla de clasificación, cada versión
de la definición de *How to Design Programs* admite más que la anterior: v0 solo el nombre, v1 un
nombre con elementos adentro, v2 también atributos, y la definición de este ejercicio, también
cadenas.

**Los selectores, desde los ejemplos.** Con los cuatro ejemplos del enunciado:

- `(elemento-nombre '(img ((src "gato.png"))))` es `img`: el nombre es siempre el `car`;
- `(elemento-atributos '(br))` es `()`, y `(elemento-contenido '(br))` también: no hay nada después
  del nombre;
- `(elemento-atributos '(p "Hola"))` es `()`, y el contenido es `("Hola")`: el `cdr` entero;
- `(elemento-atributos '(a ((href "/inicio")) "volver"))` es `((href "/inicio"))`, y el contenido es
  `("volver")`: el `cdr` del `cdr`.

**Tres casos, no dos.** Lo que sigue al nombre, el `cdr`, puede estar vacío, empezar con una lista
de atributos o empezar con el contenido. La segunda pregunta la responde `atributos?`, que mira solo
el primer elemento de lo que sigue: una lista de atributos es vacía o empieza con un par, y un
elemento del contenido es una cadena o una lista que empieza con un símbolo. La primera pregunta
hace falta antes, porque `(cadr '(br))` es un error.

**Una versión intermedia que falla.** Si se supone que todo elemento tiene atributos, el contenido
es siempre el `cdr` del `cdr`:

```scheme sin-ejecutar
(define (elemento-contenido e)
  (cddr e))
```

Con `(a ((href "/inicio")) "volver")` acierta, pero con `(p "Hola")` devuelve `()`: se come la
cadena, como si fuera la lista de atributos. Con `(br)` es un error. La representación omite los
atributos que no hay, y el selector tiene que preguntar.

**Una lista de atributos vacía.** En `(ul () (li "uno"))`, la `()` es una lista de atributos sin
ningún atributo: `atributos?` responde `#t` para ella, y el contenido empieza después. El elemento es
equivalente a `(ul (li "uno"))`, y por eso la tabla lo ubica en v2: en v1 no hay lugar para esa `()`.

**Palabras.** `palabra?` recibe un dato cualquiera, así que primero se asegura de que es una lista
antes de mirar adentro: `list?` y `length` descartan un símbolo, una cadena o un par con punto, y
solo después se pregunta por el nombre y por el único atributo. `palabra-texto` se apoya en
`elemento-atributos` y en `valor-del-atributo`, que busca el atributo por su nombre con `assq`, como
en la sección 3.9. La palabra con texto vacío, `(palabra ((texto "")))`, también es una palabra: la
definición pide una cadena, no una cadena con letras.

::: solucion 4-5-11
:::

**Otras soluciones.** Las dos preguntas de cada selector se pueden juntar en un predicado,
`con-atributos?`, y cada selector queda con un solo `if`. `palabra?` también se puede escribir
armando la palabra que debería ser, con el texto que trae, y comparándola entera con `equal?`. Esa
versión necesita igual las preguntas del principio: sin ellas, `cadr` falla con un dato de otra
forma.

::: solucion 4-5-11 sin-atributos-dos-veces
:::

**Referencias.** Los registros como listas etiquetadas son de la sección 4.1; `assq`, de la 3.9. Un
documento XML es un árbol n-ario como los de la sección 4.4: cada elemento es un nodo y su contenido,
el bosque de sus hijos. Los ejercicios 4-5-23, 4-5-24, 4-5-25 y 4-5-34 usan estos mismos selectores.

## Ejercicio 4-5-12 — Sustituir varios a la vez {#ejercicio-4-5-12}

**Ejemplos primero.**

- `(sustituida-varios '(uno dos tres) '(1 2 3) '((3 gatos) (2 perros (1 loro))))` es
  `((tres gatos) (dos perros (uno loro)))`: cada número pasa a su palabra, en todos los niveles.
- `(sustituida-varios '(b a) '(a b) '(a b))` es `(b a)`: las dos letras cambian de lugar.
- `(sustituida-varios '((+ a 1) 0) '(x y) '(* x (- y x)))` es `(* (+ a 1) (- 0 (+ a 1)))`: cada `x`
  pasa a ser una expresión entera.
- `(sustituida-varios '() '() '(a (b c)))` es `(a (b c))`: sin cambios, la lista queda igual.

**Una versión intermedia que falla.** `sustituida` ya cambia un átomo. La primera idea es
hacer los cambios uno por uno, como `en-cadena` en la tabla: con el primer viejo, después con el segundo
sobre ese resultado, y así. Funciona mientras ningún nuevo sea también un viejo. Con el intercambio no:
`(en-cadena '(b a) '(a b) '(a b))` cambia primero las `a` por `b`, y queda `(b b)`; después cambia
las `b` por `a`, también la que hace un momento era `a`, y el resultado es `(a a)`. El enunciado pide
otra cosa: cada átomo de `l` se mira una sola vez y se cambia una sola vez. Por eso el recorrido tiene
que ser uno solo, y en cada átomo hay que buscar su reemplazo en las dos listas.

**El reemplazo de un átomo.** `reemplazo-de` recorre `viejos` y `nuevos` juntas, de a un elemento por
vez en cada una. Si `viejos` se terminó, el átomo no está y queda igual; si el átomo es el primero de
`viejos`, la respuesta es el primero de `nuevos`; si no, se sigue con los dos restos. Así,
`(reemplazo-de 'b '(b a) '(a b))` es `a`, y `(reemplazo-de 'c '(b a) '(a b))` es `c`. Como la
búsqueda se detiene en la primera coincidencia, un viejo repetido toma el nuevo de su primera
aparición.

**Los casos.** El recorrido de `l` es la plantilla de tres preguntas de la sección, con la de
`sustituida`:

1. la lista vacía: no hay nada que cambiar, y el resultado es `'()`;
2. un primero que es un átomo: va su reemplazo, delante de la sustitución del resto;
3. un primero que es una lista: va su sustitución, delante de la del resto.

**El diseño en cuatro pasos**, con `l` = `(a (b))`, `nuevos` = `(b a)` y `viejos` = `(a b)`:

1. El resultado esperado es `(b (a))`.
2. La lista empieza con un átomo, `a`, y su resto es `((b))`.
3. Se supone que la sustitución del resto ya da `((a))`.
4. El reemplazo de `a` es `b`, y va adelante con `cons`: `(b (a))`. La `b` nueva no se vuelve a
   mirar, porque el recorrido ya pasó por ese lugar.

En el `else` no hay nada nuevo: es la tercera cláusula de `sustituida`. Lo único que cambió respecto
de ella es la segunda pregunta, que en lugar de partirse en «es viejo» y «no es viejo» delega en
`reemplazo-de`.

::: solucion 4-5-12
:::

**Las respuestas de la tabla.** Las tres primeras filas muestran cuándo `en-cadena` funciona y cuándo no.
`cambiada` es la forma de recorrer de la fuente que da el átomo nuevo: dos preguntas sobre el dato
entero, como la versión 4 del ★ 4-5-01 y `copia` en el ejercicio 4-5-10. Su error está en la rama del
átomo que no es el viejo: devuelve `viejo` en lugar del átomo que recibió. Con `x` solo no se nota,
porque el único átomo es el viejo. Con `(x)` sí: el recorrido por pares también llega a la `()` del
final, que es un átomo distinto de `x`, y la cambia por `x`, de modo que la lista termina en `. x`.
Corregido el error, la `()` del final queda igual y la lista es otra vez una lista.

**Ambigüedades del enunciado.**

- *Un átomo que aparece dos veces en `viejos`.* El enunciado fija que vale la primera, y la última
  prueba lo comprueba.
- *Un nuevo que también es viejo.* No se vuelve a cambiar: `(sustituida-varios '(b c) '(a b) '(a b c))`
  es `(b c c)`, no `(c c c)`.
- *La lista vacía adentro de `l`.* Para `atomo?` es un átomo, así que se busca su reemplazo; como
  `()` no está en ningún `viejos` de las pruebas, queda igual.

**Para qué sirve.** En la fuente, `replace` es una macro que cambia un símbolo por una expresión en el
texto de un programa, antes de evaluarlo; la parte que arma el texto nuevo es esta función. Las macros
no están en la Parte I, pero la operación es la misma con los programas como datos: el ejemplo
4-5-sustituir pone un número en lugar de una variable, y la sección 4.6 evalúa el resultado.

**Otras soluciones.** Dos listas paralelas son una forma de escribir una función finita, y la sección
3.9 tiene otra: una lista de asociación, con un par `(viejo . nuevo)` por cambio. Con ella, el
reemplazo de un átomo es `valor-de`, con el mismo átomo como valor por omisión: si no está en la
tabla, queda igual. `tabla-de-cambios` arma la tabla con las dos listas, y `sustituida-segun` hace el
recorrido.

::: solucion 4-5-12 con-tabla
:::

La otra forma de recorrer es la de `cambiada`, ya corregida: dos preguntas sobre el dato entero, sin
mirar el `car`. Un par se recorre por el `car` y por el `cdr`; cualquier otra cosa es un átomo y se
cambia por su reemplazo. La `()` del final de cada lista también pasa por `reemplazo-de`, y queda
igual porque no es un viejo. Esta versión recibe cualquier S-expresión, también un átomo suelto.

::: solucion 4-5-12 sobre-pares
:::

**Referencias.** `sustituida`, en el ejemplo 4-5-sustituir; `sustituido-el-primero`, en la sección
3.5; `valor-de` y las listas de asociación, en la sección 3.9; el recorrido de dos preguntas sobre
pares, en `copia` (ejercicio 4-5-10).

## Ejercicio 4-5-13 — Solo los números, solo los pares {#ejercicio-4-5-13}

**A. Completar el esqueleto.** Las cuatro preguntas miran la S-expresión `x` entera, como `copia`
del ejercicio 4-5-10, y no su primer elemento. Cada hueco se llena con la pregunta de qué es `x`:

- **la lista vacía** no tiene números: `'()`;
- **un número** es su propia respuesta, pero el resultado tiene que ser una lista, para que el
  `append` de más arriba lo pueda pegar: `(list x)`;
- **otro átomo**, un símbolo o una cadena, no aporta nada: `'()`;
- **un par** tiene números en el `car` y en el `cdr`, y las dos respuestas son listas planas que se
  pegan con `append`, como en `aplanada`.

El orden de las preguntas importa. `atomo?` dice `#t` para la lista vacía y para un número, así que
tiene que ir después de las dos primeras: si fuera primero, se tragaría los números. Con
`(12 sillas)`, la traza abreviada es:

```text
(numeros-profundos (12 sillas))
= (append (numeros-profundos 12) (numeros-profundos (sillas)))
= (append (12) (append (numeros-profundos sillas) (numeros-profundos ())))
= (append (12) (append () ()))
= (12)
```

**B. Sin los impares.** Son las tres preguntas de la plantilla, y la del átomo se parte en dos, como
en `sustituida`: un número par queda, con `cons`, y uno impar se saltea, recurriendo solo sobre el
resto. Una sublista se procesa entera y vuelve a su lugar con `cons`, para que el resultado tenga la
misma forma.

**Una ambigüedad.** Si una sublista tiene solo impares, ¿qué queda en su lugar? Con `cons`, queda la
lista vacía: `((3 3) 1 8)` pasa a ser `(() 8)`. Es lo que hace *The Little Schemer*, y conserva la
forma: la `()` marca el lugar donde había una sublista. Quitarla también sería razonable, pero
pediría una pregunta más, y el enunciado dice «con la misma forma».

**Una versión intermedia que falla.** Si la tercera cláusula pega con `append`, como `aplanada`, en
lugar de `cons`, se pierden los paréntesis:

```scheme sin-ejecutar
        (else (append (sin-impares (car l))
                      (sin-impares (cdr l))))
```

Con `((7 2 4) 5 12)` da `(2 4 12)`. Una sola palabra separa un resultado plano de uno con forma.

**C y D. Un filtro que aplana.** Las dos tienen la forma de `aplanada`: el resultado es plano, así
que la tercera cláusula pega con `append`. Cambia la pregunta del átomo, partida en dos: en C, si el
número es mayor que `n`; en D, si la inicial del símbolo es la letra pedida.

**El diseño en cuatro pasos** de `hojas-mayores-que`, con `n` = 10 y `((25 7) 11)`:

1. El resultado esperado es `(25 11)`.
2. El primero es una lista, `(25 7)`, y el resto es `(11)`.
3. Se supone que `(hojas-mayores-que 10 '(25 7))` ya responde `(25)`, y
   `(hojas-mayores-que 10 '(11))`, `(11)`.
4. Las dos respuestas son planas: `(append '(25) '(11))` es `(25 11)`.

::: solucion 4-5-13
:::

**Por qué las listas tienen un solo tipo de átomo.** En B, C y D la pregunta del átomo usa `even?`,
`>` o `inicial`, que dan error con un dato del tipo equivocado. Una lista vacía interior también:
para `atomo?` es un átomo, y `(even? '())` es un error. Por eso los enunciados fijan el tipo de las
hojas. Para aceptar cualquier átomo, la pregunta se escribe con `and`:
`(and (number? (car l)) (> (car l) n))`.

**Otras soluciones.** `numeros-profundos` también se puede escribir con la plantilla de la sección,
que recibe una lista y mira su primero; entonces el número suelto va con `cons` y no hace falta
envolverlo en una lista. B, C y D eligen con un `if` qué hacer con el resto. Esta versión recibe solo
listas, y `(numeros-profundos 7)` es un error; la de cuatro preguntas responde `(7)`.

::: solucion 4-5-13 con-la-plantilla
:::

**Lo que viene.** C y D tienen la misma forma y solo cambian la pregunta: con una función que reciba
esa pregunta como argumento, se escriben las dos de una vez. Es el filtro de las hojas de un árbol, y
llega con el orden superior, en el capítulo 5.

**Referencias.** `aplanada` y `sustituida`, en los ejemplos de la sección; filtrar una lista plana,
en la sección 3.5; las etiquetas de un árbol n-ario que cumplen una condición, en el ejercicio
4-4-07.

## Ejercicio 4-5-14 — La hoja más profunda {#ejercicio-4-5-14}

**Ejemplos primero.**

- `(hoja-de-mayor-nivel '(a b c))` es `(a . 1)`: las tres hojas están en el nivel 1, y gana la de más a
  la izquierda.
- `(hoja-de-mayor-nivel '(sol (luna)))` es `(luna . 2)`.
- `(hoja-de-mayor-nivel '(a (b) ((c))))` es `(c . 3)`: la `c` está adentro de tres pares de
  paréntesis.
- `(hoja-de-mayor-nivel '())` es `#f`: no hay ninguna hoja.

**Lo que el enunciado fija.** La fuente da dos ejemplos y deja tres cosas abiertas, que el enunciado
decide: el nivel de un átomo del primer nivel (1, como `profundidad`, para que el nivel de la hoja más
profunda sea la profundidad de la lista), qué hoja gana un empate (la de más a la izquierda) y qué se
responde sin hojas (`#f`). Con el `atomo?` de la sección, la única lista sin hojas es la vacía: en
`(mate (()) te)` la `()` interior es una hoja, en el nivel 2, y la respuesta es `(() . 2)`.

**Un dato más: el nivel.** Para saber en qué nivel está un átomo, la función tiene que saber a qué
nivel está la lista que recorre. `hoja-de-mayor-nivel-desde` recibe ese nivel como un segundo
argumento, y `hoja-de-mayor-nivel` la llama con 1. Es la profundidad que crece al bajar del ejercicio
4-4-01, y el mismo cuidado que en `profundidad`: el nivel crece al bajar al `car`, que está un par de
paréntesis más adentro, y no al pasar al `cdr`, que sigue en el mismo nivel.

**Combinar dos candidatos.** Cada llamada devuelve un candidato: un par `(hoja . nivel)`, o `#f` si
su parte de la lista no tiene hojas. `la-de-mayor-nivel` elige entre dos. Si uno es `#f`, gana el
otro; si no, el de nivel mayor, y con empate, el primero, que es el de la izquierda. No hay
ambigüedad con una hoja que sea `#f`: la respuesta sería el par `(#f . 1)`, y un par nunca es `#f`.

**Los casos**, con las tres preguntas de la plantilla:

1. la lista vacía no tiene hojas: `#f`;
2. un átomo primero es un candidato, `(cons (car l) nivel)`, que compite con el del resto;
3. una lista primero da su candidato, un nivel más abajo, que compite con el del resto.

**El diseño en cuatro pasos**, con `(sol (luna))` en el nivel 1:

1. El resultado esperado es `(luna . 2)`.
2. El primero es un átomo, `sol`, y el resto es `((luna))`.
3. Se supone que la llamada con el resto en el nivel 1 ya responde `(luna . 2)`: en el resto, la
   `luna` está un nivel más adentro.
4. `sol` es el candidato `(sol . 1)`, y compite con `(luna . 2)`: gana el de nivel mayor.

**Una versión intermedia que falla.** Si `la-de-mayor-nivel` compara con `>` en lugar de `>=`, un
empate lo gana el segundo candidato, que es el de la derecha: `(a (b) (c))` da `(c . 2)`. Y si el
`+ 1` se suma al pasar al `cdr`, en lugar de al bajar al `car`, el nivel cuenta posiciones y no
paréntesis: en `(a b c)` la `c` quedaría en el nivel 3.

::: solucion 4-5-14
:::

**Otras soluciones.** En lugar de que cada llamada devuelva su candidato y se combinen a la vuelta,
se puede llevar el mejor candidato encontrado hasta ahora, de izquierda a derecha, como un
acumulador. `mejor-hoja` recorre el `car` con el mejor de lo anterior, y lo que devuelve es el mejor
con el que sigue por el `cdr`. Como el acumulador viene de la izquierda, en un empate va primero, y
`>=` lo conserva:

::: solucion 4-5-14 con-acumulador
:::

**Referencias.** `profundidad`, en el ejemplo 4-5-profundidad; la profundidad que crece al bajar, en
el ejercicio 4-4-01; los acumuladores, en la sección 3.7. La primera parte de la fuente, sustituir
manteniendo la forma, es el ejemplo 4-5-sustituir.

## Ejercicio 4-5-15 — El átomo más a la izquierda {#ejercicio-4-5-15}

**A. Las predicciones.** `primer-atomo` baja por el `car` hasta encontrar un átomo, y nunca mira el
`cdr`. Con `((((te)) con) limon)` la traza es corta:

```text
(primer-atomo ((((te)) con) limon))
= (primer-atomo (((te)) con))
= (primer-atomo ((te)))
= (primer-atomo (te))
= te
```

Cada paso se queda con el `car`, que es una lista, y la `te` es el primer átomo que aparece en el
`car`. La lista vacía y el símbolo suelto dan error por la misma razón: la primera pregunta pide un
`car`, y ninguno de los dos tiene.

**La lista vacía adentro.** *The Little Schemer* hace la misma pregunta con
`(((() cuatro)) 17 (diecisiete))`, y responde que no hay respuesta: su átomo no incluye la lista
vacía, así que la búsqueda baja a `()` y pide su `car`. Con el `atomo?` del curso, `()` es un átomo,
la búsqueda se detiene en ella, y la respuesta es `()`. Las dos lecturas son coherentes; el curso
sigue la de la sección 1.6, como toda la sección.

**B. El dominio.** El dominio de una función es el conjunto de datos con los que responde. Con el
`atomo?` del curso, son las listas no vacías: el `car` de una lista no vacía es un átomo, y entonces
responde, o una lista no vacía, porque es un par, y entonces la llamada recursiva recibe otra vez un
dato del dominio. Con el átomo de *The Little Schemer*, un `car` puede ser `()` sin ser un átomo, y la
llamada recursiva recibe un dato fuera del dominio: por eso ese libro lo describe como las listas no
vacías que no contienen la lista vacía.

**Por qué alcanzan dos preguntas.** La plantilla de la sección hace tres porque recorre también el
`cdr`, y un `cdr` puede ser la lista vacía. `primer-atomo` solo baja por el `car`, y el `car` de un
par nunca es «la lista que se acabó»: es un átomo o un par. La pregunta `(null? l)` solo serviría para
la llamada de afuera con `'()`, que no tiene un átomo de más a la izquierda: no hay ningún valor
correcto para devolver. El error es de quien la llama fuera del dominio, y el contrato lo avisa.

**C. Cualquier S-expresión.** La función de McCarthy mira la S-expresión entera, como `copia` del
ejercicio 4-5-10: si es un átomo, es su propia primera hoja; si es un par, la primera hoja está en su
`car`. También son dos preguntas, pero ahora el dominio son todas las S-expresiones: un átomo, `'()`
incluida, ya no es un error, sino la respuesta.

**El diseño en cuatro pasos**, con `((mate) cocido)`:

1. El resultado esperado es `mate`.
2. Es un par: su `car` es `(mate)`.
3. Se supone que `(primera-hoja '(mate))` ya responde `mate`.
4. No hay nada que combinar: la respuesta del `car` es la respuesta.

**Una versión intermedia que falla.** Copiar `primer-atomo` cambiando solo el nombre no alcanza:

```scheme sin-ejecutar
(define (primera-hoja x)
  (cond ((atomo? (car x)) (car x))
        (else (primera-hoja (car x)))))
```

Responde bien con las listas no vacías, pero `(primera-hoja 'sol)` pide `(car 'sol)`. La pregunta
tiene que ser sobre `x`, no sobre su `car`.

La solución, y debajo las tablas con sus respuestas:

::: solucion 4-5-15
:::

**Otras soluciones.** `primera-hoja` puede usar `primer-atomo`: con un par, que es una lista no vacía
en este dominio, la deja trabajar; con un átomo, responde ella. Es una forma de **extender** el
dominio de una función sin tocarla: se atienden aparte los datos que le faltaban.

::: solucion 4-5-15 con-primer-atomo
:::

**Referencias.** La plantilla de tres preguntas, en el ejemplo 4-5-s-expresiones; `copia`, que
también mira la S-expresión entera, en el ejercicio 4-5-10; el primer átomo del aplanado, en la
variante que propone el ejemplo 4-5-aplanar; los contratos y sus precondiciones, en la sección 2.8.

## Ejercicio 4-5-16 — El error de un aplanar {#ejercicio-4-5-16}

**De dónde viene.** El examen original está escrito en Common Lisp, y su versión aplica `flatten` a
cada elemento de la lista con una función de orden superior, que llega en el capítulo 5. La versión
del ejercicio hace lo mismo con `car` y `cdr`, y conserva el error: una sola pregunta, si la lista
está vacía, y en la otra rama, la recursión sobre las dos partes.

**A. Una entrada que no falla.** La función nunca pregunta si algo es un átomo: con cualquier dato que
no sea la lista vacía, pide su `car` y su `cdr`. Para que no falle, cada `car` y cada `cdr` que
encuentre tiene que ser una lista, hasta el fondo: `(())`, `(() ())`, `((()) ())`. Todas dan `()`.
Alcanza un solo átomo que no sea `()`, a cualquier profundidad, para que dé error.

**B. Dónde se produce el error.** Con `(a b)`:

```text
(aplanada (a b))
= (append (aplanada a) (aplanada (b)))
```

`(aplanada 'a)` pregunta `(null? 'a)`, que es `#f`, y pasa a la otra rama, que pide `(car 'a)`. Ese
`car` es el error. La función no llega a mirar la `b`. Con `((a))` pasa lo mismo, un nivel más
adentro.

**C. Las causas.** Son dos maneras de decir lo mismo. Mirando el caso base: le falta una pregunta
para los átomos, que no son la lista vacía y no se pueden partir. Mirando la llamada recursiva: le
pasa a `aplanada` el `car` de la lista tal como está, y el `car` puede ser un átomo, un dato que la
función no espera. Las otras tres no son causas: la respuesta del caso base es correcta, cada llamada
recibe un dato más chico, y `append` es la operación que usa la versión correcta en esa cláusula.

**D. El menor cambio.** Hace falta una pregunta más, y hay dos lugares naturales para ella.

La corrección del examen pregunta si el dato entero es un átomo, y si lo es, lo devuelve en una
lista de un elemento, que `append` puede pegar: `(aplanada 'a)` es `(a)`. El `if` pasa a ser un
`cond` para hacerle lugar, y nada más cambia. Pero el orden importa. Si la pregunta nueva reemplaza
a `(null? l)`, en lugar de ir después, falla de otra manera:

```scheme sin-ejecutar
(define (aplanada l)
  (if (atomo? l)
      (list l)
      (append (aplanada (car l))
              (aplanada (cdr l)))))
```

`(aplanada '(a b))` da `(a b ())`. El último `cdr` de toda lista es `()`, que es un átomo, y se
convierte en `(())`, con una lista vacía adentro. En la versión de Common Lisp no pasaba, porque
recorría los elementos y nunca le aplicaba `flatten` al final de la lista; con `car` y `cdr`, la
lista vacía del final llega siempre. Por eso `(null? l)` va primero, y `atomo?` después.

::: solucion 4-5-16
:::

**Lo que Verificar no ve.** Las pruebas comparan valores, y no pueden saber si el cambio fue el menor:
reescribir la función entera también las pasa. En la parte A, Verificar comprueba que la expresión
valga `()`, pero no que sea una llamada a `aplanada` con una lista no vacía.

**Otras soluciones.** La pregunta nueva también puede mirar el `car`, como la plantilla de la sección,
y entonces es la `aplanada` del ejemplo: un átomo primero va adelante, con `cons`.

::: solucion 4-5-16 con-la-plantilla
:::

**Una diferencia que las pruebas no tocan.** Con una lista vacía interior, las dos correcciones no
coinciden. La solución pregunta `(null? l)` antes que `atomo?`, así que una `()` interior se aplana
en `()` y desaparece: `(sol () mar)` da `(sol mar)`, como con el átomo de *The Little Schemer*. La
alternativa pregunta `atomo?` por el `car`, y la `()` interior pasa al resultado como cualquier
átomo: `(sol () mar)`, como el ejemplo 4-5-aplanar. Por eso las pruebas no tienen listas vacías
adentro.

**Referencias.** `aplanada`, en el ejemplo 4-5-aplanar; la plantilla de tres preguntas, en el ejemplo
4-5-s-expresiones; `copia`, que también mira el dato entero, en el ejercicio 4-5-10; otro error para
corregir con el menor cambio, en el ejercicio 3-5-30.

## Ejercicio 4-5-17 — Cuadrados en profundidad, con errores {#ejercicio-4-5-17}

**Los dos errores.** `cuadrados-con-errores` tiene las tres preguntas de la plantilla, pero se
equivoca en las dos respuestas recursivas:

- con un **átomo primero**, se llama otra vez con la **misma** lista, `l`, en lugar de con su `cdr`.
  Nunca avanza, y además no eleva el átomo aunque sea un número;
- con una **lista primero**, la procesa con `cuadrados-planos`, que mira solo su primer nivel, en
  lugar de con la misma función. Los números de una sublista se elevan; los de una sublista de una
  sublista, no.

Las partes B, C y D salen de mirar qué datos evitan cada error y cuáles caen en él.

**A. La versión correcta.** Son las tres preguntas de la plantilla, y la del átomo se parte en dos,
como en `sustituida`: un número se eleva, y otro átomo queda como está. En los dos casos, el resultado
va adelante del resto, con `cons`. Una sublista se procesa con la misma función, que ya sabe elevar a
cualquier profundidad, y vuelve a su lugar con `cons`.

**El diseño en cuatro pasos**, con `(2 (x (3)))`:

1. El resultado esperado es `(4 (x (9)))`.
2. El primero es un número, `2`, y el resto es `((x (3)))`.
3. Se supone que `(cuadrados-profundos '((x (3))))` ya responde `((x (9)))`.
4. `(cons (* 2 2) '((x (9))))` es `(4 (x (9)))`.

**B. Un caso que resuelve bien.** Hay que esquivar los dos errores. Para no caer en el primero, los
dos elementos tienen que ser sublistas: un átomo en el primer nivel, aunque sea el último, hace que
la función no termine. Para que el segundo no se note, los números de cada sublista tienen que estar
en su primer nivel, donde `cuadrados-planos` los alcanza. Así, `((2 3) (4 x))` da `((4 9) (16 x))`,
como `cuadrados-profundos`.

**C. Un caso sin cuadrados.** Otra vez dos sublistas, para que la función termine, pero con los
números un nivel más adentro, donde `cuadrados-planos` no mira: `(((2)) ((3)))` vuelve igual. Los
números tienen que cambiar al elevarlos, porque con `0` y `1` cualquier respuesta «eleva bien»: por
eso las pruebas comparan además con el resultado correcto.

**D. Lo que pasa con un átomo en el primer nivel.** `(cuadrados-con-errores '(2 (3)))` no da error:
no termina. La segunda cláusula llama a la función con la misma lista `(2 (3))`, que hace la misma
pregunta y vuelve a llamar igual, una y otra vez. Ninguna llamada es inválida, así que no hay ningún
error que la detenga. Como la llamada está en posición de cola (sección 3.7), ni siquiera se agota la
memoria: el intérprete la ejecuta hasta que se pulsa **Detener**. Una lista vacía interior hace lo
mismo, porque para `atomo?` también es un átomo: `((2) ())` no termina.

::: solucion 4-5-17
:::

**Lo que Verificar no ve.** Las pruebas de B y C solo llaman a la versión con errores si el caso es
una lista de dos sublistas: con un átomo en el primer nivel no terminaría, y Verificar se detendría
sin informar nada. Por eso la primera prueba de cada parte mira la forma del caso.

**Referencias.** `sustituida`, que también conserva la forma, en el ejemplo 4-5-sustituir; los
números a cualquier profundidad, en el ejercicio 4-5-13; la posición de cola, en la sección 3.7; otros
errores para encontrar, en el ejercicio 4-5-16 y en el 3-5-30.

## Ejercicio 4-5-18 — Pares con punto {#ejercicio-4-5-18}

**Lo que muestran las predicciones.** Un punto escrito en el código no es un par con punto.
`'(1 . (2 . (3 . ())))` son tres pares, y el último `cdr` es la lista vacía: es la lista `(1 2 3)`, y
el intérprete la escribe sin puntos. Un par lleva punto solo si su `cdr` es un átomo que no es `()`.
El intérprete escribe un `cdr` que es un par como el resto de una lista, y pone el punto justo antes
del átomo del final. La tabla, con sus respuestas, está debajo de la solución.

**Ejemplos primero.**

- `(cantidad-de-puntos '(1 2 3))` es 0, y `(cantidad-de-puntos '(1 2 . 3))` es 1: el último par tiene
  3 en el `cdr`.
- `(cantidad-de-puntos '((1 . 2) 3 . 4))` es 2: el `(1 . 2)` de adentro y el último par de afuera.
- `(sin-puntos '(1 2 . 3))` es `(1 2 3)`: el 3 pasa a ser `(3)`, y la lista queda propia.

**A. Dos preguntas, como `copia`.** Los puntos están en los pares, así que se recorre el árbol de
pares entero, como `copia` del ejercicio 4-5-10: si `s` no es un par, no tiene puntos; si es un par,
sus puntos son los de su `car`, más los de su `cdr`, más uno si él mismo tiene punto. `con-punto?`
mira solo ese par: su `cdr` no es un par ni la lista vacía.

**El diseño en cuatro pasos**, con `((1 . 2) 3 . 4)`:

1. El resultado esperado es 2.
2. Es un par: su `car` es `(1 . 2)` y su `cdr` es `(3 . 4)`. Él no tiene punto, porque su `cdr` es un
   par.
3. Se supone que `(cantidad-de-puntos '(1 . 2))` ya responde 1, y `(cantidad-de-puntos '(3 . 4))`,
   también 1.
4. `(+ 0 1 1)` es 2.

**Una versión intermedia que falla.** Si se cuenta el punto preguntando solo si el `cdr` es un átomo,
`atomo?` dice `#t` también para la lista vacía, y cada lista cuenta un punto en su último par:

```scheme sin-ejecutar
      (+ (if (atomo? (cdr s)) 1 0)
         ...)
```

`(cantidad-de-puntos '(1 2 3))` da 1. La lista vacía del final no es un punto: por eso `con-punto?`
la excluye.

**B. `copia` con un cambio.** `sin-puntos` arma un árbol nuevo, como `copia`, con un solo cambio: lo
que va en el `cdr` de un par pasa por `cola-sin-puntos`. Si es un par o la lista vacía, se le quitan
los puntos con `sin-puntos`; si es otro átomo, es la cola de un par con punto, y va adentro de una
lista de uno: `(a . b)` pasa a ser `(a . (b . ()))`, que es `(a b)`. Un átomo en el `car` no se toca:
solo un `cdr` puede hacer impropia una lista.

::: solucion 4-5-18
:::

**Otras soluciones.** La fuente recorre `s` como una lista, con cuatro preguntas: la lista vacía,
una cola que es un átomo (que solo puede ser la cola de un par con punto, porque un `car` que es un
átomo no se recorre), un par con un par en el `car`, que se recorre entero, y un par con un átomo en
el `car`, del que se sigue solo por el `cdr`. Como un átomo que llega como argumento se toma por una
cola, esta versión supone que `s` es una lista o un par: `(cantidad-de-puntos 'a)` da 1, y
`(sin-puntos 'a)`, `(a)`.

::: solucion 4-5-18 como-la-fuente
:::

**Referencias.** Los pares con punto, en la sección 1.3; `copia` y los árboles de pares, en el
ejercicio 4-5-10; la lista vacía como átomo, en el ejemplo 4-5-s-expresiones.

## Ejercicio 4-5-19 — Equipos y escuelas {#ejercicio-4-5-19}

**Lo que muestran las predicciones.** `(apariciones 'ana equipos)` es `0`, aunque `ana` está en dos
equipos: los elementos de `equipos` son listas, y ninguno es igual al símbolo `ana`. Las funciones
del capítulo 3 miran una sola capa. `pertenece?` encuentra `(dora ana)`, que sí es un elemento, y no
encuentra `ciro`, que está un nivel más adentro. `length` cuenta equipos. Una lista de listas
necesita un recorrido por cada capa. Las respuestas, con su explicación, están debajo de la solución.

**Ejemplos primero**, con `equipos` = `((ana beto ciro) (dora ana) () (ciro ana ema) (beto))`:

- `(apariciones-en-equipos 'ana equipos)` es `3`: uno en el primer equipo, uno en el segundo y uno en
  el cuarto.
- `(equipos-con 'beto equipos)` es `((ana beto ciro) (beto))`.
- `(cantidad-de-integrantes equipos)` es `9`: 3 + 2 + 0 + 3 + 1.

**La definición de datos** dice cuántas plantillas hay. Una lista de equipos es la lista vacía o un
equipo seguido de una lista de equipos; un equipo es la lista vacía o un nombre seguido de un
equipo. Son dos definiciones, y cada una tiene su plantilla: la de la lista de equipos llama, para
el primero, a una función sobre equipos, y la de equipos es una de las funciones planas del capítulo
3. Por eso `apariciones` y `pertenece?` ya están escritas: son la capa de adentro.

**El diseño en cuatro pasos** de `apariciones-en-equipos`, con `((dora ana) (ana))` y `ana`:

1. El resultado esperado es `2`.
2. La lista tiene un primer equipo, `(dora ana)`, y un resto, `((ana))`.
3. Se supone que la cuenta en el resto ya da `1`.
4. En el primer equipo, `ana` aparece `(apariciones 'ana '(dora ana))` veces, una; se suman: `2`.

`equipos-con` tiene la forma del molde «filtrar» de la sección 3.5: el equipo queda si el nombre
pertenece a él. `cantidad-de-integrantes` suma el largo de cada equipo.

**Una versión intermedia que falla.** Si en `apariciones-en-equipos` el primer equipo se compara
directamente con el nombre, como haría la cuenta plana, la respuesta es siempre `0`: es la primera
fila de la tabla.

```scheme sin-ejecutar
(define (apariciones-en-equipos nombre equipos)
  (cond ((null? equipos) 0)
        ((equal? nombre (car equipos))
         (+ 1 (apariciones-en-equipos nombre (cdr equipos))))
        (else (apariciones-en-equipos nombre (cdr equipos)))))
```

**La parte B** tiene las mismas dos capas con otros nombres. Los predicados `curso?` y `escuela?`
escriben la definición de datos: cada uno responde `#t` con la lista vacía, mira el primero y el
resto de un par, y responde `#f` con cualquier otra cosa, como `"Ana"`. `escuela?` usa `curso?` para
el primero, igual que `apariciones-en-equipos` usa `apariciones`. `en-la-escuela?` es el molde
«buscar»: termina en cuanto un curso tiene al alumno. `veces-en-la-escuela` es, línea por línea,
`apariciones-en-equipos`: la receta de diseño da el mismo código para la misma forma de datos.

Con cadenas, la comparación importa. `apariciones` y `pertenece?` usan `equal?`, que compara el texto
de dos cadenas; con `eqv?`, dos cadenas escritas por separado podrían no ser iguales.

::: solucion 4-5-19
:::

**Ambigüedades del enunciado.** Un equipo vacío, `()`, es un equipo válido: no suma integrantes y no
aparece en `equipos-con`. Un nombre repetido en un mismo equipo cuenta dos veces en
`apariciones-en-equipos`, pero ese equipo aparece una sola vez en `equipos-con`.

**Otras soluciones.** Una lista de listas de nombres es una S-expresión, y `apariciones-profundas`,
del ejemplo 4-5-s-expresiones, cuenta en todos los niveles: también en el segundo. Con ella,
`apariciones-en-equipos` y `veces-en-la-escuela` son una sola llamada, y `en-la-escuela?` pregunta si
la cuenta es mayor que cero. La versión de dos capas sigue la definición de datos y no baja más de lo
necesario; la profunda no sabe cuántas capas hay, y por eso sirve para cualquier anidamiento. La
cantidad de integrantes no sale de `cantidad-atomos`: para `atomo?`, cada equipo vacío es un átomo y
se contaría como un integrante.

::: solucion 4-5-19 con-apariciones-profundas
:::

**Referencias.** `apariciones`, en la sección 3.4; `pertenece?` y el molde «buscar», en la 3.2; el
molde «filtrar», en la 3.5; `apariciones-profundas` y `cantidad-atomos`, en el ejemplo
4-5-s-expresiones; el bosque de la sección 4.4, otra lista cuyos elementos son estructuras.

## Ejercicio 4-5-20 — Matrices como listas de filas {#ejercicio-4-5-20}

**Lo que muestran las predicciones.** Una matriz es una lista con dos capas. El `car` y el `cdr` de
afuera recorren las filas; los de adentro, los elementos de una fila. Por eso el elemento $(2, 1)$ es
`(car (car (cdr m)))`: el `cdr` de afuera elige la fila y el `car` de adentro, la columna. `list-ref`
cuenta desde 0, de modo que la fila 2 es `(list-ref m 1)`. Y `vector->list` convierte un solo nivel:
`(vector->list '#(1 #(2 3)))` es `(1 #(2 3))`, con el vector de adentro intacto. La parte C trata de
eso. Las respuestas están debajo de la solución.

**Parte A: medir y elegir.** Con `m23` = `((1 2 3) (7 3 4))`:

- `(cantidad-de-filas m23)` es `2`: el largo de la lista de filas.
- `(cantidad-de-columnas m23)` es `3`: el largo de cualquier fila, la primera. Una matriz sin filas
  no tiene primera fila, y se le asignan `0` columnas.
- `(dimension m23)` es `(2 . 3)`, y `cuadrada?` compara los dos números.
- `(fila m23 2)` es `(7 3 4)`: como `list-ref` empieza en 0, la fila $i$ es `(list-ref m (- i 1))`.
- `(columna m23 3)` es `(3 4)`: el elemento 3 de cada fila. Es el molde «transformar» de la sección
  3.5 sobre la lista de filas.
- `(elemento m23 2 1)` es `7`: primero la fila, después el lugar en la fila.

El ejercicio 3-5-24 también tiene una `columna`, pero numera desde 0 y recibe la matriz como vector de
vectores; esta trabaja con listas y numera desde 1, como pide el enunciado. Fuera de rango, `list-ref`
da un error, y la última prueba de la parte A lo comprueba.

**Parte B: la diagonal, pensando en una capa.** La diagonal de

$$
\begin{pmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \\ 7 & 8 & 9 \end{pmatrix}
$$

empieza con el $1$, el primero de la primera fila. Lo que sigue es la diagonal de la matriz que queda
al sacar la primera fila y la primera columna:

$$
\begin{pmatrix} 5 & 6 \\ 8 & 9 \end{pmatrix}
$$

En el código, sacar la primera fila es el `cdr`, y sacar la primera columna es `restos-de-cada-una`.
El diseño en cuatro pasos:

1. El resultado esperado es `(1 5 9)`.
2. La matriz tiene un primer elemento, `1`, y una matriz más chica, `((5 6) (8 9))`.
3. Se supone que la diagonal de la más chica ya da `(5 9)`.
4. Se agrega el `1` adelante con `cons`.

El caso base es una matriz sin filas o con filas vacías: así termina también cuando una matriz no
cuadrada se queda sin columnas, y `(diagonal '((1 2 3) (7 3 4)))` es `(1 3)`.

**Una versión intermedia que falla.** Si la matriz más chica se arma solo con `(cdr m)`, sin sacar la
primera columna, la recursión toma siempre el primero de cada fila: la columna 1, no la diagonal.

```scheme sin-ejecutar
(define (diagonal m)
  (if (null? m)
      '()
      (cons (car (car m)) (diagonal (cdr m)))))
```

Con la matriz de arriba da `(1 4 7)`.

**Los triángulos.** El triángulo superior sale de la misma descomposición: arriba de la diagonal
están el resto de la primera fila, `(2 3)`, y el triángulo superior de la matriz más chica, `(6)`. Se
juntan con `append`, porque las dos partes son listas. Para el inferior hay un atajo: lo que está
abajo de la diagonal de una matriz está arriba de la diagonal de su traspuesta. Por eso el enunciado
deja libre el orden: el superior sale fila por fila, y el inferior, columna por columna. Las pruebas
ordenan el resultado con `sort` antes de compararlo.

**La identidad** es una conjunción de lo que ya está escrito: la matriz es cuadrada, la diagonal tiene
solo unos y los dos triángulos tienen solo ceros. `todos-iguales-a?` recorre una lista plana con
`=`.

**La traspuesta** es la del ejercicio 3-5-24, con la idea de HtDP: la primera fila de la traspuesta
es la lista de los primeros de cada fila, y el resto es la traspuesta de los restos. Trasponer dos
veces devuelve la matriz original, y una prueba lo usa.

**Parte C: vectores anidados.** `vector->list` hace un nivel. Para llegar a todos, los elementos del
vector se recorren con la plantilla de tres preguntas de la sección, con `vector?` en lugar de
`atomo?`:

1. la lista vacía: `'()`;
2. un primero que es un vector: se convierte entero, con `lista-del-vector`, y va adelante;
3. cualquier otro primero: va tal como está.

Son dos funciones que se llaman entre sí, como el árbol y el bosque de la sección 4.4:
`lista-del-vector` recibe un vector, y `elementos-como-listas`, la lista de sus elementos. La vuelta
es igual, con `list->vector` al final y `list?` como pregunta. Ahí hay una decisión: para `atomo?`,
la lista vacía es un átomo y quedaría igual, pero el enunciado pide que también ella se vuelva un
vector. Con `list?`, `()` es una lista y pasa a ser `#()`, y la ida y la vuelta devuelven el dato
original, como comprueba la última prueba.

::: solucion 4-5-20
:::

**Ambigüedades del enunciado.**

- *Desde 0 o desde 1.* El enunciado numera desde 1, como la fuente y la notación matemática; `list-ref`
  numera desde 0, y la resta de `fila` y `elemento` hace la cuenta.
- *El orden de los triángulos.* No está fijado; las pruebas no dependen de él.
- *La matriz sin filas.* `(dimension '())` es `(0 . 0)`, así que es cuadrada, y su diagonal y sus
  triángulos son vacíos: `identidad?` responde `#t`. Las pruebas no lo preguntan.

**Otras soluciones.** La parte B también se puede escribir con los números de fila y columna, como
se escriben las definiciones en matemática. La diagonal son los `(elemento m k k)` para $k$ desde 1
hasta el menor de filas y columnas. El triángulo superior toma, de la fila $i$, lo que sigue a sus $i$
primeros elementos (`list-tail`, de R5RS), y el inferior, sus $i - 1$ primeros; las filas se recorren
con su número, que crece de a uno. La traspuesta es la lista de las columnas, de la 1 a la última. Es
más larga, y cada `elemento` vuelve a recorrer la matriz desde el principio; la versión con la matriz
más chica no cuenta nada y recorre cada fila una sola vez.

::: solucion 4-5-20 por-indices
:::

**Referencias.** Las matrices como listas de filas, `primeros-de-cada-una`, `restos-de-cada-una` y la
traspuesta, en el ejercicio 3-5-24; los vectores de solo lectura, en el 3-4-30; el molde
«transformar», en la sección 3.5; la plantilla de tres preguntas, en el ejemplo 4-5-s-expresiones; dos
funciones que se llaman entre sí, en la sección 4.4.

## Ejercicio 4-5-21 — Valores JSON {#ejercicio-4-5-21}

**El dato como árbol.** Un arreglo y un objeto son nodos; los números, las cadenas y los booleanos
son hojas. En un objeto, cada par tiene un nombre, que no es un valor JSON sino una etiqueta de la
rama. El objeto del enunciado se dibuja así:

```dot
digraph {
  node [shape=box, fontsize=11]
  ordering=out
  o [label="objeto"]
  ar [label="arreglo"]
  c [label="\"Paraná\""]
  b1 [label="\"Centro\""]
  b2 [label="\"Bajada Grande\""]
  o -> c [label=" ciudad", fontsize=10]
  o -> ar [label=" barrios", fontsize=10]
  ar -> b1
  ar -> b2
}
```

Escrito con un punto, el par `("barrios" . (arreglo "Centro" "Bajada Grande"))` muestra bien sus
dos partes, el nombre y el valor. Scheme lo escribe sin el punto, como
`("barrios" arreglo "Centro" "Bajada Grande")`: es el mismo par, porque su `cdr` es una lista. Las
dos escrituras se pueden usar en el código.

**A: tres ejemplos.** Con tres valores no alcanza para que cada uno sea de una clase distinta, porque
las clases son cinco; por eso el enunciado pide que las simples aparezcan en algún nivel. La solución
usa un número solo, un arreglo con una cadena, un booleano y otro arreglo adentro, y un objeto con un
arreglo y otro objeto adentro. Verificar comprueba los ejemplos con un predicado propio, no con el
`json?` de la parte B: un ejemplo mal escrito no pasa aunque `json?` tenga el mismo error.

**B: la plantilla, cláusula por cláusula.** Las definiciones se nombran entre sí: un valor puede
ser un arreglo, que tiene una lista de valores, o un objeto, que tiene una lista de pares, y cada par
tiene un valor. Por eso los predicados son seis funciones que se llaman entre sí, las cuatro del
enunciado y una por cada lista:

- `json?` responde `#t` si el dato es de alguna de las cinco clases, y para las dos compuestas
  pregunta a su predicado;
- `json-arreglo?` mira la etiqueta y le pasa el resto a `valores-json?`;
- `json-objeto?` mira la etiqueta y le pasa el resto a `pares-json?`;
- `json-par?` pide un par con una cadena en el `car` y un valor JSON en el `cdr`;
- `valores-json?` y `pares-json?` son `lista-de-booleanos?` del ejercicio 3-1-06 con otro predicado
  para cada elemento.

Los seis reciben un dato cualquiera, así que preguntan `pair?` antes de tomar un `car`.

**Una versión intermedia que falla.** Si `json-arreglo?` solo mira la etiqueta,

```scheme sin-ejecutar
(define (json-arreglo? x)
  (and (pair? x) (eq? (car x) 'arreglo)))
```

`(json-arreglo? '(arreglo 1 x))` responde `#t`. La etiqueta dice qué clase de dato pretende ser, y el
contenido es lo que hay que revisar: la definición de arreglo habla de sus valores, y la plantilla
pide recorrerlos.

**C: dos datos a la vez.** Es la plantilla con dos valores, como `iguales?` del ejercicio 4-5-02. Si
los dos son de la misma clase, se comparan con la igualdad de esa clase; si son de clases distintas,
no son iguales. Los arreglos se comparan con `valores-iguales?` y los objetos con `pares-iguales?`, con
las tres preguntas de `listas-iguales?`: las dos vacías, una sola vacía, o las dos con un primero.

**Una versión intermedia que falla.** Con `eqv?` para los números, `(json-iguales? 1/2 0.5)` da `#f`:
`1/2` es exacto y `0.5` no lo es, y `eqv?` los distingue. Para JSON son el mismo número, porque JSON
no tiene números exactos e inexactos, y `=` compara solo el valor. Por la misma razón no sirve
`equal?`, que con dos números se comporta como `eqv?`.

**D: el preorden.** En una lista de pares, el primer par puede tener el nombre buscado, y entonces su
valor es la respuesta, sin mirar más. Si no lo tiene, se busca adentro de su valor, y después en los
pares siguientes. En un arreglo, se busca en cada valor, de izquierda a derecha. `or` hace las dos
cosas en una expresión: evalúa la búsqueda de adentro, y si da `#f`, la del resto; si no, devuelve lo
que encontró. Es el preorden del ejemplo 4-2-recorridos: el nodo antes que sus hijos.

**Una ambigüedad.** Un valor JSON puede ser `#f`, y `valor-asociado` responde `#f` cuando el nombre no
está. Con `(objeto ("activo" . #f))`, la respuesta `#f` no dice si el nombre estaba. Hay algo peor: si
ese par está adentro de otro valor, `or` toma el `#f` encontrado como un fracaso y sigue buscando en
los pares siguientes, que pueden tener otro valor con el mismo nombre. Las pruebas no buscan nombres
con valor `#f`. Una respuesta sin ambigüedad devuelve el par entero, `("activo" . #f)`, como `assoc`,
o una lista con el valor.

::: solucion 4-5-21
:::

**Lo que falta de JSON.** JSON tiene además el valor `null`. Se podría agregar como un símbolo,
`nulo`, con una línea más en `json?` y en `json-iguales?`; el enunciado lo deja afuera.

**Lo que Verificar no ve.** El enunciado pide no usar `equal?` en C. Verificar compara los resultados,
y una solución con `equal?` falla solo en las pruebas con números exactos e inexactos.

**Otras soluciones.** Un valor JSON, escrito así, es una S-expresión, y la igualdad de dos
S-expresiones se puede escribir en una sola expresión lógica, como hizo McCarthy en 1960: dos átomos
iguales, o dos pares con el `car` igual y el `cdr` igual. Las etiquetas `arreglo` y `objeto` son
átomos como los demás, y los nombres son cadenas. Es la alternativa `una-sola-funcion` del ejercicio
4-5-02, con `or` y `and` en lugar de `cond`, y con la igualdad de cada clase de átomo:

::: solucion 4-5-21 una-sola-expresion
:::

Esta versión no sigue la plantilla de JSON, sino la de los pares, y por eso es más corta. También
compara datos que no son JSON, como dos símbolos, y no lo advierte; la de la plantilla responde `#f`.

**Referencias.** La plantilla de tres preguntas y `iguales?` (ejercicio 4-5-02); la recursión mutua del
árbol y el bosque, en el ejemplo 4-4-arbol-y-bosque; los predicados de listas, en el ejercicio 3-1-06;
el preorden, en el ejemplo 4-2-recorridos; `assoc`, en la sección 3.9. El ejercicio 4-5-22 usa esta
representación con datos del clima.

## Ejercicio 4-5-22 — Datos del clima {#ejercicio-4-5-22}

**Ejemplos primero.** En `pronostico` hay tres puntos, con máximas 31, 33 y 28, y humedades 62, 51 y
70:

- `(temperatura-maxima pronostico)` es 33, la del segundo punto;
- `(humedad-promedio pronostico)` es $(62 + 51 + 70) / 3 = 61$;
- `(descripciones-actuales pronostico)` es `("lluvia ligera" "neblina")`: el primer punto tiene dos
  descripciones en su arreglo `"clima"`.

**Un camino conocido.** A diferencia del ejercicio 4-5-21, aquí la forma de los datos es fija: se sabe
en qué objeto está cada número. No hace falta recorrer el árbol entero buscando un nombre; alcanza con
bajar por el camino que lleva a él, un campo por vez, con `valor-del-campo`. Un nombre puede repetirse
en otro lugar: `"principal"` es el objeto de las temperaturas, y también un campo de cada clima. Una
búsqueda a cualquier profundidad, como `valor-asociado` del ejercicio 4-5-21, encuentra el primero en
preorden, que no siempre es el que se busca.

**Funciones pequeñas.** Cada paso del camino es una función con nombre:

- `puntos-del-pronostico`, los valores del arreglo `"lista"`: el `cdr` le quita la etiqueta `arreglo`;
- `maxima-del-punto` y `humedad-del-punto`, dos campos dentro de `"principal"`;
- `descripciones`, la `"descripcion"` de cada objeto de una lista de climas.

Con ellas, las tres funciones pedidas son recorridos de una lista plana de puntos, como los de la
sección 3.4: el mayor de una lista no vacía, una suma y un `cons` por elemento.

**El diseño en cuatro pasos** de `mayor-maxima`, con los tres puntos:

1. El resultado esperado es 33.
2. La lista tiene un primer punto, con máxima 31, y un resto de dos puntos.
3. Se supone que `mayor-maxima` del resto ya responde 33.
4. Se combinan con `max`: `(max 31 33)` es 33. Una lista de un solo punto es el caso base, y su
   respuesta es la máxima de ese punto: el pronóstico tiene al menos un punto, y ningún número sirve
   de máximo de una lista sin puntos.

**Una versión intermedia que falla.** Si `puntos-del-pronostico` no le quita la etiqueta,

```scheme sin-ejecutar
(define (puntos-del-pronostico datos)
  (valor-del-campo "lista" datos))
```

el primer «punto» es el símbolo `arreglo`, y `valor-del-campo` le pide su `cdr`: es un error. Un
arreglo es una lista con una etiqueta adelante, y sus valores empiezan en el `cdr`.

::: solucion 4-5-22
:::

**El promedio, exacto.** Las humedades son enteros, y `/` entre enteros da un racional exacto: con dos
puntos de humedad 80 y 75, el promedio es `155/2`, que Scheme escribe así y no como `77.5`.

**Una ambigüedad.** La fuente pide el clima «del último dato». En un pronóstico, el dato más reciente
es el primero de la lista, el más cercano a la hora actual, y así lo fija el enunciado.

**Otras soluciones.** La máxima y el promedio se pueden calcular sobre una lista de números: primero se
junta el campo de cada punto, y después se aplica `max` o `+` a todos con `apply`, de la sección 1.5.
`valores-principales` recibe el nombre del campo, así que la misma función sirve para las dos:

::: solucion 4-5-22 con-apply
:::

**Referencias.** La representación de JSON y `valor-asociado`, en el ejercicio 4-5-21; `assoc` y las
funciones finitas, en la sección 3.9; `apply`, en la sección 1.5; el de mayor precio de una lista no
vacía, en el ejercicio 3-4-05.

## Ejercicio 4-5-23 — La definición de XML como predicados {#ejercicio-4-5-23}

**Una función por línea.** La definición tiene seis clases, y cada clase da un predicado. Cada
línea que dice «es uno de» da un `or`, y cada línea que describe un par da un `and` que pregunta
`pair?` y después por el `car` y el `cdr`. Donde la definición nombra otra clase, el predicado llama
al de esa clase; donde se nombra a sí misma, se llama a sí mismo. Las seis funciones se llaman entre
sí como las seis líneas se nombran entre sí, igual que el árbol y el bosque de la sección 4.4.

**Ejemplos primero**, de lo más chico a lo más grande:

- `(atributo? '(href "/inicio"))` es `#t`; `(atributo? '(href inicio))` es `#f`;
- `(lista-de-atributos? '())` es `#t`: una lista de atributos puede estar vacía;
- `(cuerpo? '("hola" (br)))` es `#t`: una cadena y un elemento;
- `(final? '(((href "/inicio")) "volver"))` es `#t`: una lista de atributos y un cuerpo;
- `(elemento? '(a ((href "/inicio")) "volver"))` es `#t`: un símbolo y ese final.

**El final, la parte nueva.** Un final es un cuerpo, o un par cuyo `car` es una lista de atributos y
cuyo `cdr` es un cuerpo. Las dos preguntas van unidas con `or`, porque un final es una cosa o la
otra:

1. `(cuerpo? x)`: el final de `(p "Hola")`, que es `("Hola")`;
2. `(and (pair? x) (lista-de-atributos? (car x)) (cuerpo? (cdr x)))`: el final de
   `(img ((src "gato.png")))`, que es `(((src "gato.png")))`.

`(())` responde por la segunda: una lista de atributos vacía y un cuerpo vacío. Ningún dato responde
`#t` por las dos: el primer elemento de un cuerpo es una cadena o una lista que empieza con un
símbolo, y una lista de atributos es la lista vacía o una lista que empieza con otra lista. Por eso
`atributos?`, en el ejercicio 4-5-11, puede decidir con una sola mirada al primer elemento.

**Una versión intermedia que falla.** Si `atributo?` solo pregunta por el nombre, un atributo sin
valor pasa:

```scheme sin-ejecutar
(define (atributo? x)
  (and (pair? x) (symbol? (car x))))
```

Con ella, `(xml? '(a ((href)) "volver"))` es `#t`, y también
`(xml? '(a ((href "/a" "/b")) "volver"))`, con dos valores para un atributo. La definición dice
exactamente cuántos elementos tiene un atributo y de qué clase es cada uno, y el predicado tiene que
preguntarlo todo.

**B: la firma con «o».** *How to Design Programs* admite una firma informal con «o» en ocasiones,
pero la receta prefiere darle un nombre a la clase: un `atributos-o-xml` es una lista de atributos o
un xml. Con ella, la firma de `atributos?` pasa a ser `atributos-o-xml -> booleano`, y su predicado
es el `or` de los dos. `atributos?` no comprueba que su argumento sea un `atributos-o-xml`:
confía en la firma, y por eso le alcanza con mirar el primer elemento.

::: solucion 4-5-23
:::

**C: por qué no hay recursión.** La receta de diseño pide empezar por la plantilla, y lo que sigue
al nombre es una lista: la plantilla lleva la llamada recursiva sobre el `cdr`.

```scheme sin-ejecutar
(define (elemento-atributos e)
  (cond ((null? (cdr e)) ...)
        (else (... (cadr e) ... (f (cddr e)) ...))))
```

Pero la definición de final no se nombra a sí misma: si hay atributos, son el primer elemento, y
el resto es un cuerpo, donde no hay atributos que buscar. La llamada recursiva no tiene nada que
aportar, y la función terminada no la usa. Por eso `elemento-atributos` hace a lo sumo dos preguntas
y un `cadr`, sin importar cuántos hijos tenga el elemento: su costo es constante.

**Otras soluciones.** La definición de 4-5-11, con las dos clases de elemento escritas enteras, da
otro `elemento?`, con el `or` adentro. `final?` sale de él: un final es lo que, con un nombre
cualquiera adelante, forma un elemento. Las listas se pueden preguntar con `cond` en lugar de `or` y
`and`, y un atributo, con `list?` y `length`.

::: solucion 4-5-23 dos-clausulas
:::

**Referencias.** Los selectores y `atributos?` son del ejercicio 4-5-11. Los predicados que se
llaman entre sí como su definición, como `arbol-nario?` y `bosque?` en el ejercicio 4-4-02.

## Ejercicio 4-5-24 — Enumeraciones anidadas {#ejercicio-4-5-24}

**La definición de datos, con `cons`.** *How to Design Programs* escribe las clases con `list`; con
`cons` se ve mejor que un ítem es una lista de dos o de tres elementos, y que una enumeración es una
lista de largo cualquiera:

```text
Una enumeracion es una de:
  - (cons 'ul items)
  - (cons 'ul (cons lista-de-atributos items))
Unos items son () o (cons item items).
Un item es uno de:
  - (cons 'li (cons cadena '()))
  - (cons 'li (cons lista-de-atributos (cons cadena '())))
  - (cons 'li (cons enumeracion '()))
  - (cons 'li (cons lista-de-atributos (cons enumeracion '())))
```

Las clases se nombran entre sí: una enumeración tiene ítems, y un ítem puede tener una enumeración.
Por eso hay una función por clase, y se llaman como se nombran las clases, como el árbol y el bosque
de la sección 4.4.

**A: ejemplos primero.**

- `(lineas-de-item '(li "mate"))` es `("- mate")`: una línea, con su guion;
- `(lineas-de-items '((li "a") (li "b")))` es `("- a" "- b")`: las de cada ítem, una tras otra;
- `(lineas-de-enumeracion '(ul))` es `()`: sin ítems no hay líneas;
- `(lineas-de-item '(li (ul (li "a") (li "b"))))` es `("- - a" "  - b")`: las líneas de la
  enumeración de adentro, `("- a" "- b")`, marcadas.

**Las tres funciones.**

1. Una enumeración tiene las líneas de sus ítems: `lineas-de-enumeracion` toma el contenido con
   `elemento-contenido`, que salta los atributos si los hay, y se lo pasa a `lineas-de-items`.
2. Una lista de ítems es la plantilla de una lista: vacía, sin líneas; si no, las líneas del primero,
   con `append`, delante de las del resto.
3. Un ítem tiene una sola cosa adentro, `(car (elemento-contenido i))`, y la definición da dos
   clases: una cadena es una línea, y una enumeración son sus líneas. En los dos casos, `marcadas`
   pone el guion.

Los atributos no cambian nada en la presentación, y los selectores los esconden: ninguna de las tres
funciones pregunta por ellos.

**Cómo funciona `lineas-de-item`**, y no solo qué hace. Primero toma el único elemento del
contenido. Después elige: si es una cadena, arma la lista de una línea; si es una enumeración, pide
sus líneas, con la recursión mutua. Por último, `marcadas` le pone el guion a la primera línea de lo
elegido y sangra las demás, para que lo que está debajo del ítem quede corrido hacia la derecha.

**Una versión intermedia que falla.** Si cada ítem se presenta con `list`, como una sola línea, la
recursión mutua no hace falta, pero el ítem que tiene una enumeración no tiene una cadena que
mostrar:

```scheme sin-ejecutar
(define (lineas-de-item i)
  (list (string-append "- " (car (elemento-contenido i)))))
```

Con `compras`, `string-append` recibe la enumeración `(ul ((class "almacen")) …)` y da un error. Es
la versión de *How to Design Programs* para enumeraciones planas: la definición nueva agregó una
clase de contenido, y la función necesita una pregunta para ella.

**B: casos que descubren errores.** Un caso sirve si alguna versión equivocada da otro resultado con
él. Con una enumeración plana de dos ítems distintos, la versión que invierte el orden falla. Con una
anidada, la que se saltea lo anidado. Para las dos versiones que se equivocan en la sangría hace
falta más: una enumeración anidada con **dos** ítems adentro, porque la sangría solo se ve desde la
segunda línea de un ítem: con `(ul (li (ul (li "a"))))`, las dos dan `("- - a")`, como la correcta. Los
casos de la enumeración vacía y de la que tiene atributos cubren los bordes de la definición,
aunque ninguna versión equivocada falle con ellos.

**C: la misma recursión, otro resultado.** `apariciones-en-enumeracion` tiene las mismas tres
funciones, con 0 y `+` donde las líneas tenían `'()` y `append`. En el ítem, la pregunta de la
cadena se parte en dos, como en `apariciones-profundas`: si la cadena es la palabra, 1; si no, 0. Se
compara con `string=?`: dos cadenas no se comparan con `eq?`. `enumeracion-sustituida` arma de nuevo
cada elemento con `crea-elemento`, con el mismo nombre, los mismos atributos y el contenido
sustituido. Como `sustituida`, de la sección, cada ítem se mira una sola vez: `(ul (li "a") (li "b"))`
con `"b"` por `"a"` da `(ul (li "b") (li "b"))`.

::: solucion 4-5-24
:::

**D: el envoltorio común.** `(marcadas (if p a b))` y `(if p (marcadas a) (marcadas b))` valen lo
mismo: el `if` elige una rama, y da igual marcar antes o después de elegir. La equivalencia vale
porque no hay efectos: ninguna rama hace nada además de devolver un valor. Con `marcadas` en cada
rama, la de la cadena se puede simplificar, porque marcar una sola línea es ponerle el guion. La
versión de afuera, en cambio, escribe la marca una vez: si la definición agrega otra clase de
contenido, la marca ya está. Las dos siguen la plantilla, con una pregunta por clase de contenido.

**Otras soluciones.** La versión con la marca adentro de cada rama, y otro juego de casos: tres
casos, el último con tres niveles y dos ítems en cada nivel de adentro, que descubre por sí solo las
cuatro versiones equivocadas.

::: solucion 4-5-24 envoltorio-en-cada-rama
:::

**Referencias.** Los selectores son del ejercicio 4-5-11, y la definición de un elemento, del 4-5-23.
La plantilla doble es la del árbol y el bosque, en el ejemplo 4-4-arbol-y-bosque; contar y sustituir
a cualquier profundidad, en los ejemplos 4-5-s-expresiones y 4-5-sustituir. Los casos de prueba como
datos, como en el ejercicio 4-1-15.

## Ejercicio 4-5-25 — Buscar en un XML {#ejercicio-4-5-25}

**A: la configuración como dato.** Los selectores ven a `semaforo` como cualquier otro elemento: su
nombre es `control`, su único atributo dice el estado inicial y su contenido son las tres reglas,
cada una con atributos y sin contenido. La máquina blanco y negro tiene dos estados, y por eso dos
reglas: la del blanco lleva al negro y la del negro, al blanco. Su S-expresión tiene la forma de
`semaforo`, con otro estado inicial y otras reglas. Un administrador que no sabe Scheme puede
escribir el archivo XML; el programa lo lee como esta lista, y el ejercicio 4-5-34 la convierte en
una tabla de transiciones.

**B: ejemplos primero.**

- `(contenido-de-meta "piso" '(meta ((content "7") (itemprop "piso"))))` es `"7"`: el xml es el
  `meta` buscado;
- con `"techo"` en lugar de `"piso"`, es `#f`: es un `meta`, pero de otro dato, y no tiene contenido
  donde seguir buscando;
- `(contenido-de-meta "precio" "precio")` es `#f`: una cadena es texto, y no tiene elementos;
- `(contenido-de-meta "autor" pagina)` es `"Horacio Quiroga"`: el `meta` está en `body`, adentro de
  un `div`, y tiene `itemprop` antes que `content`.

**Los casos.** Un xml es una cadena o un elemento, y un elemento puede ser el buscado o no:

1. una cadena: `#f`;
2. un `meta` con la propiedad: el valor de su `content`;
3. cualquier otro elemento: se busca en su contenido, una lista de xml.

El tercer caso necesita una segunda función, para una lista de xml: es el árbol y el bosque de la
sección 4.4. `contenido-de-meta-en-lista` pregunta primero en el primer xml, y solo si no encuentra
nada sigue con el resto. `or` hace exactamente eso: devuelve el primer valor que no es `#f`, y no
evalúa lo que sigue. Por eso el resultado es el del primer `meta` en preorden.

**Buscar por nombre, no por posición.** Los atributos del autor están en otro orden. `meta-de?` y el
caso 2 buscan cada atributo con `valor-del-atributo`, que usa `assq`: el orden de la lista no
importa. Una solución que toma el valor con `(cadr (car (elemento-atributos x)))` encuentra el precio,
pero con el autor devuelve `"autor"`.

**Una versión intermedia que falla.** Si la búsqueda en la lista se escribe con `if` y se queda con el
resultado del primer xml, encuentre algo o no, solo mira el primer hijo de cada elemento:

```scheme sin-ejecutar
(define (contenido-de-meta-en-lista propiedad l)
  (if (null? l)
      #f
      (contenido-de-meta propiedad (car l))))
```

En `pagina`, baja por `head` hasta `title` y devuelve `#f` para todo. El resto de la lista nunca se
mira.

**Ambigüedades.** Un `meta` con la propiedad pero sin `content` da `#f`, igual que un dato que no
está. Si está adentro de otro elemento, `or` toma ese `#f` como «no encontrado» y la búsqueda sigue
con los xml siguientes, que pueden tener otro `meta` con la propiedad. Las pruebas no tienen un
`meta` sin `content`. *How to Design Programs* agrega una función que da un error cuando el dato no
está; R5RS no tiene un procedimiento para producir un error, y el curso devuelve `#f`, como `assq`.

::: solucion 4-5-25
:::

**Otras soluciones.** La búsqueda se puede escribir sin selectores, como en la sección: el xml es una
lista anidada, y se recorre por el `car` y por el `cdr` con dos preguntas, si es un par o no, como
`copia`, del ejercicio 4-5-10. Se detiene en un par que empieza con el símbolo `meta` y tiene la
propiedad. Es más corta, pero recorre también los atributos y los textos, y le pregunta por la
propiedad a todo par que empiece con el símbolo `meta`, sea o no un elemento. Con un atributo llamado
`meta`, como `(meta "x")`, responde bien solo porque lo que sigue al nombre es una cadena y no una
lista de atributos. La versión con selectores solo mira lo que la definición de datos dice que es un
elemento.

::: solucion 4-5-25 sobre-car-y-cdr
:::

**Referencias.** Los selectores y `valor-del-atributo` son del ejercicio 4-5-11; `assq`, de la sección
3.9. La plantilla doble, en el ejemplo 4-4-arbol-y-bosque; una búsqueda en un bosque que se detiene
en el primer árbol que responde, en `camino-hasta-bosque`, del ejemplo 4-4-caminos, que usa `'()`
para «no está» donde aquí va `#f`.

## Ejercicio 4-5-26 — Una tabla HTML {#ejercicio-4-5-26}

**De adentro hacia afuera.** La tabla está hecha de filas, y las filas, de celdas: se escribe primero
lo más chico.

- `(celda "Almendra")` es `(td "Almendra")`: una lista de dos elementos, `(list 'td texto)`;
- `(fila-de-cancion 10 (crea-cancion "Pipo" "Los Abuelos"))` es
  `(tr (td "10") (td "Los Abuelos") (td "Pipo"))`: el puesto es un número, y en una celda va como
  cadena, con `number->string`;
- `(filas-de-canciones '() 1)` es `()`, y con dos canciones desde el puesto 5, las filas llevan 5 y
  6.

**El puesto como parámetro.** `filas-de-canciones` es la plantilla de una lista con un parámetro más,
el puesto de la primera canción. La recursión natural recibe el resto de las canciones y el puesto
siguiente: si la primera está en el puesto 5, la segunda está en el 6. *How to Design Programs*
resuelve los puestos de otra manera, con una función auxiliar que invierte la lista y numera cada
canción con el largo de lo que queda; el parámetro hace lo mismo en una sola pasada.

**`cons` o `list`.** La tabla es `table`, sus atributos, la fila de títulos y **después** cada fila,
suelta. Si se arma con `list`, las filas quedan todas adentro de una sola lista:

```scheme sin-ejecutar
(define (tabla-de-ranking canciones)
  (list 'table
        '((border "1"))
        '(tr (th "Puesto") (th "Intérprete") (th "Canción"))
        (filas-de-canciones canciones 1)))
```

Con una canción, da `(table ((border "1")) (tr (th …) …) ((tr (td "1") …)))`: un paréntesis de más
alrededor de las filas, que para un navegador es un elemento sin nombre. Con `cons`, en cambio, la
lista de filas pasa a ser la cola de la tabla: es el mismo cuidado que separa `aplanada` de
`sustituida` en la sección, `append` o `cons`, y aquí `cons` o `list`.

**La barrera.** `fila-de-cancion` toma el título y el intérprete con los selectores. Verificar repite
tres pruebas con la canción escrita `(tema interprete titulo)`: una solución que usa `cadr` y
`caddr` directamente pone el título donde va el intérprete.

::: solucion 4-5-26
:::

**Otras soluciones.** La cuasicita de la sección 1.4 escribe el molde de la tabla tal como se ve, con
comas en los huecos: `` `(td ,texto) `` es la lista de `td` y el valor de `texto`. Para las filas
hace falta `,@`, que pega los elementos de una lista en lugar de la lista entera: es lo que hace
`cons` en la primera solución.

::: solucion 4-5-26 con-cuasicita
:::

**Referencias.** Los registros como listas etiquetadas, y la prueba con otra representación, son de
la sección 4.1; la cuasicita, `,` y `,@`, de la 1.4. La tabla es un xml como los del ejercicio
4-5-11, sin atributos salvo el borde.

## Ejercicio 4-5-27 — Una función en vez de tres {#ejercicio-4-5-27}

**El punto de partida.** Las tres funciones del código siguen las tres definiciones, una a una:

- `apariciones-sexp` pregunta si la S-expresión es un átomo o una lista, y le pasa el trabajo a la
  función de esa clase;
- `apariciones-sl` suma lo que aparece en el primero, que es una S-expresión, y lo que aparece en el
  resto, que es otra lista;
- `apariciones-atomo` hace una pregunta por cada clase de átomo, y solo un símbolo puede ser `x`.

Con `atomo?` del curso, la lista vacía es un átomo, y `apariciones-sexp` se la pasa a
`apariciones-atomo`, que responde 0 en su última cláusula. En *How to Design Programs*, `'()` es una
lista y llega a `apariciones-sl`; la respuesta es la misma, 0. Las tres funciones, con el nombre y el
orden de los argumentos del ejemplo 4-5-s-expresiones, pasan las pruebas:

::: solucion 4-5-27 tres-funciones
:::

**A: tres funciones adentro de una.** Las tres solo tienen sentido juntas, y un `define` interno lo
dice: quedan adentro de la función que las usa, y nadie las ve desde afuera. El cuerpo de cada una no
cambia, salvo por un detalle. `x` es un parámetro de `apariciones-profundas`, y las funciones internas
lo ven sin recibirlo, como `de-atomo` en `(eq? a x)`. Cada llamada recursiva pasaba `x` sin
cambiarlo; ahora no lo pasa, y quien lee sabe que es el mismo en todo el recorrido.

::: solucion 4-5-27
:::

**B: la simplificación, paso a paso.** Cada paso cambia poco y se comprueba con las mismas pruebas:
una prueba que deja de pasar señala el paso que se equivocó.

*How to Design Programs* hace aquí un primer paso más: reemplaza el recorrido de la lista por `map`,
que aplica una función a cada elemento. `map` recibe una función como argumento, y eso llega en el
capítulo 5; este ejercicio sigue sin ese paso.

*Paso 1.* `equal?` compara datos de cualquier clase, y un número o una cadena nunca son iguales a un
símbolo. Las cuatro cláusulas de `de-atomo` se vuelven una:

::: solucion 4-5-27 paso-1-atomo-en-una-linea
:::

*Paso 2.* `de-atomo` ya no llama a nadie, y se la llama desde un solo lugar. Su cuerpo puede ir en ese
lugar, con el argumento de la llamada, `s`, en lugar del parámetro, `a`. Es el modelo de sustitución
de la sección 2.6 aplicado al texto del programa:

::: solucion 4-5-27 paso-2-sin-de-atomo
:::

*Paso 3.* `de-sexp` llama a `de-lista`, pero `de-lista` es la única que la llama a ella. Su cuerpo va
en el lugar de la llamada, con `(car sl)` en lugar de `s`. Queda un `cond` adentro de una suma:

::: solucion 4-5-27 paso-3-sin-de-sexp
:::

*Paso 4.* Un `cond` adentro de un `+` se puede invertir: la pregunta sale afuera, y el `+` entra en
cada respuesta. Si el primero es un átomo, se suma 1 o 0 a lo del resto; sumar 0 es no sumar, y la
pregunta del átomo se parte en dos. Si el primero es una lista, se suman las dos partes. Son las tres
preguntas de la sección:

::: solucion 4-5-27 paso-4-tres-preguntas
:::

*Paso 5.* `de-lista` recibe una lista de S-expresiones y usa `x`, igual que `apariciones-profundas`.
Si cada llamada a `de-lista` pasa a ser una llamada a `apariciones-profundas` con `x`, la función
interna sobra:

::: solucion 4-5-27 paso-5-como-el-ejemplo
:::

Es, letra por letra, `apariciones-profundas` del ejemplo 4-5-s-expresiones. Las tres definiciones de
datos, una vez que se sabe que no van a cambiar, se pueden fundir en una función.

**Una versión intermedia que falla.** En el paso 2, si el cuerpo de `de-atomo` se copia sin cambiar
el nombre del parámetro, queda `(if (equal? a x) 1 0)` adentro de `de-sexp`, donde `a` no existe: el
primer átomo da un error, porque `a` no está definida. Poner un cuerpo en el lugar de la llamada es
sustituir, y el parámetro se cambia por el argumento en todas partes.

**C: una sola definición.** Si una S-expresión es un átomo o una lista de S-expresiones, el `cdr` de
una lista de S-expresiones también es una S-expresión: es otra lista, o es `'()`, que para `atomo?` es
un átomo. Entonces una función que recibe una S-expresión puede llamarse a sí misma con el `car` y con
el `cdr`, y hacer solo dos preguntas: si es un átomo, se compara con `x`; si no, se suman las dos
partes. La lista vacía cae en la primera pregunta y da 0, porque no es igual a ningún símbolo.

::: solucion 4-5-27 dos-preguntas
:::

Es la forma de la versión 4 de la tabla del ejercicio 4-5-01 y de la alternativa `una-sola-funcion`
del 4-5-02, que también miran el par entero y no su `car`. Recibe además un átomo suelto:
`(apariciones-profundas 'a 'a)` es 1, y en la versión del paso 5 es un error, porque toma el `car` de
un símbolo. Las pruebas solo usan listas, para que todas las versiones pasen.

**Lo que Verificar no ve.** Verificar corre las pruebas, que son las mismas en cada paso: no ve si la
función tiene `define` internos ni cuántas preguntas hace.

**Referencias.** `apariciones-profundas` y la plantilla de tres preguntas, en el ejemplo
4-5-s-expresiones; la recursión mutua del árbol y el bosque, en el ejemplo 4-4-arbol-y-bosque; los
`define` internos, en la sección 1.7; el modelo de sustitución, en la sección 2.6; `map`, en el
capítulo 5.

## Ejercicio 4-5-28 — Un árbol binario como cadena {#ejercicio-4-5-28}

**A: escribir.** Tres casos, uno por cada forma de escribir un árbol:

1. el árbol vacío: `""`;
2. una hoja: su valor, con `symbol->string`;
3. otro nodo: el valor, `"("`, la cadena del izquierdo, `","`, la del derecho y `")"`, pegados con
   `string-append`.

Es un preorden, como el del ejemplo 4-2-recorridos: la raíz primero, después el izquierdo y después el
derecho, con los paréntesis y la coma entre medio. `hoja?`, del ejercicio 4-2-01, separa el segundo
caso del tercero: sin ella, la hoja `d` se escribiría `"d(,)"`.

**B: leer, de a un carácter.** Leer es más difícil que escribir, porque no se sabe de antemano dónde
termina cada subárbol: el izquierdo de `"a(b(d,e),c(,f(g,)))"` es `"b(d,e)"`, y para saberlo hay que
leerlo. Por eso la función que lee un subárbol devuelve también lo que quedó sin leer: un **par** con el
árbol y el resto de la lista de caracteres. Quien la llama toma el árbol con `car` y sigue leyendo
desde el `cdr`. Es la misma idea que el par `(k . siguiente-semilla)` de `aleatorio`, de la sección
3.7: una función pura que «consume» algo devuelve lo que queda.

**Los casos de `arbol-y-resto`.** Se miran el primer carácter y el segundo:

1. si no hay caracteres, o el primero es una coma o un paréntesis que cierra, ahí hay un árbol vacío,
   que no ocupa ningún carácter: el resultado es `(cons arbol-vacio cs)`;
2. si el primero es una letra y el segundo un paréntesis que abre, se lee el izquierdo desde el tercer
   carácter; el resto empieza con la coma, que se saltea con un `cdr`, y desde ahí se lee el derecho;
   ese resto empieza con el paréntesis que cierra, que se saltea con otro `cdr`;
3. si no, la letra sola es una hoja, y el resto es lo que sigue.

**Ejemplos primero**, con `"a(b,)"`: en el caso 2, el izquierdo se lee desde `"b,)"`, y da la hoja `b`
con el resto `",)"`. El derecho se lee desde `")"`: es el caso 1, un vacío con el resto `")"`. Saltear
el paréntesis deja la lista vacía, y el resultado es el nodo `a` con la hoja `b` a la izquierda y el
resto `()`.

**Una versión intermedia que falla.** Si el caso 2 no saltea la coma,

```scheme sin-ejecutar
(let* ((izq (arbol-y-resto (cddr cs)))
       (der (arbol-y-resto (cdr izq))))
  ...)
```

el derecho se lee desde la coma, que en el caso 1 es un árbol vacío: `"a(b,c)"` da el nodo `a` con el
derecho vacío. El `cdr` que tenía que saltear el paréntesis saltea la coma, y el resto queda en
`"c)"`, con la `c` sin leer. Cada carácter de la cadena tiene que consumirse exactamente una vez.

::: solucion 4-5-28
:::

**`let*`.** El derecho se lee desde el resto que dejó el izquierdo, así que la segunda variable usa la
primera: es el `let*` de la sección 1.7, que liga las variables una tras otra.

**Una ambigüedad.** El enunciado no dice cómo leer `"x(,)"`, que no es la escritura de ningún árbol,
porque una hoja se escribe `"x"`. La lectura lo acepta y da la hoja `x`: el caso 2 lee dos vacíos. Las
cadenas mal formadas, como `"a(b"`, no están en el enunciado: la lectura las rechaza con un error o
devuelve un árbol cualquiera.

**Otras soluciones.** Cada `string-append` copia las cadenas que recibe, y en un árbol alto los
caracteres de abajo se copian una vez por cada antepasado. Se puede armar primero la lista de
caracteres con un parámetro `resto`, como `preorden-sobre` del ejemplo 4-2-recorridos, y convertirla
en cadena una sola vez, con `list->string`. Los caracteres se agregan de atrás hacia adelante: primero
el paréntesis que cierra, delante de él el derecho, después la coma, el izquierdo, el que abre y la
raíz:

::: solucion 4-5-28 con-lista-de-caracteres
:::

**Referencias.** La barrera y `hoja?`, en el ejercicio 4-2-01; el preorden y `preorden-sobre`, en el
ejemplo 4-2-recorridos; el par de valor y estado, en `aleatorio` (sección 3.7); los caracteres y
`string->list`, en la sección 1.3. El ejercicio 4-5-29 escribe el árbol de otra manera, más
legible, y el 4-5-30 hace lo mismo con un árbol n-ario.

## Ejercicio 4-5-29 — Un árbol binario como cadena con puntos {#ejercicio-4-5-29}

**Ejemplos primero.**

- El árbol vacío es `"."`.
- La hoja `x` es `"x.."`: el valor y dos vacíos.
- El nodo `a` con la hoja `b` a la izquierda y nada a la derecha es `"ab..."`: la `a`, la hoja
  `"b.."` y el vacío `"."`.
- El árbol de L-99 es `"abd..e..c.fg..."`.

**A: escribir.** Hay dos casos, uno por cada forma del árbol binario, como en las funciones de la
sección 4.2: el vacío es `"."`, y un nodo es su valor seguido de la cadena del izquierdo y la del
derecho. No hace falta `hoja?`: una hoja es un nodo con dos vacíos, y se escribe como cualquier otro.
Con $n$ nodos, la cadena tiene $n$ letras y $n + 1$ puntos: cada nodo aporta dos lugares para un
subárbol, $2n$ en total, y $n - 1$ de ellos los ocupan los nodos que no son la raíz; los otros
$n + 1$ son vacíos.

**B: leer.** Esta escritura no tiene paréntesis ni comas, y aun así no es ambigua: cada letra tiene
exactamente dos subárboles después de ella, y cada punto cierra uno. Los casos se deciden con el primer
carácter:

1. un punto: un árbol vacío, que consume ese carácter;
2. una letra: un nodo; el izquierdo se lee desde el carácter siguiente, y el derecho, desde lo que dejó
   el izquierdo.

**El diseño en cuatro pasos**, con `"ab..."`:

1. El resultado esperado es el nodo `a`, con la hoja `b` a la izquierda y nada a la derecha, y el resto
   vacío.
2. El primer carácter es una letra, `a`, y lo que sigue es `"b..."`.
3. Se supone que la lectura de `"b..."` responde la hoja `b` con el resto `"."`, y que la de `"."`
   responde un vacío con el resto vacío.
4. Se arma el nodo con los dos árboles, y el resto es el que dejó el derecho.

**Una versión intermedia que falla.** Si el derecho se lee desde lo que sigue a la letra, y no desde lo
que dejó el izquierdo,

```scheme sin-ejecutar
(let ((izq (arbol-con-puntos-y-resto (cdr cs)))
      (der (arbol-con-puntos-y-resto (cdr cs))))
  ...)
```

los dos subárboles salen iguales: `"ab..."` da la `a` con la hoja `b` a cada lado. El izquierdo
consume caracteres, y el derecho empieza donde el izquierdo terminó: por eso la lectura devuelve el
resto, y por eso hace falta `let*` y no `let`.

::: solucion 4-5-29
:::

**Una ambigüedad.** La lectura se detiene cuando terminó un árbol, aunque queden caracteres:
`(arbol-de-cadena-con-puntos "x..yz")` es la hoja `x`, y `"yz"` se ignora. El enunciado no dice qué
hacer con una cadena así; una versión más estricta pide que el resto quede vacío, y si no, da un error.
Una cadena que termina antes de tiempo, como `"ab."`, da un error: se le pide el `car` a una lista
vacía.

**Otras soluciones.** En lugar de la lista de caracteres que queda, la lectura puede devolver la
**posición** del siguiente carácter de la cadena, y leer cada carácter con `string-ref`. El par es
ahora el árbol y un número. Para las pruebas que usan `arbol-con-puntos-y-resto`, la alternativa la
escribe con la nueva lectura y `list-tail`:

::: solucion 4-5-29 con-indice
:::

**Referencias.** La lectura con resto del ejercicio 4-5-28, que tiene paréntesis y comas; el preorden,
en el ejemplo 4-2-recorridos; `string-ref` y `list-tail`, en la sección 1.3.

## Ejercicio 4-5-30 — Un árbol n-ario como cadena {#ejercicio-4-5-30}

**Ejemplos primero.**

- La hoja `c` es `"c^"`: el valor, ningún hijo y la vuelta.
- La `b` con dos hojas es `"bd^e^^"`: la `b`, la hoja `"d^"`, la hoja `"e^"` y el `^` de la `b`.
- El árbol `ejemplo` es `"afg^^c^bd^e^^^"`: la `a`, sus tres hijos, `"fg^^"`, `"c^"` y `"bd^e^^"`, y
  el `^` de la `a`.

Cada nodo aporta una letra y un `^`: la cadena de un árbol de $n$ nodos tiene $2n$ caracteres.

**A: escribir.** Es la plantilla doble del ejemplo 4-4-arbol-y-bosque. Un árbol es su valor, la cadena
de su bosque y un `"^"`; un bosque es la cadena vacía si está vacío, o la de su primer árbol seguida de
la del resto. Las dos funciones se llaman entre sí, y ninguna necesita preguntar si un nodo es una hoja:
una hoja tiene el bosque vacío, cuya cadena es `""`.

**B: leer.** También son dos funciones que se llaman entre sí, y cada una devuelve lo leído y lo que
queda, como `arbol-y-resto` del ejercicio 4-5-28:

1. un árbol empieza con una letra, su valor; lo que sigue es el bosque de sus hijos;
2. un bosque se fija en el primer carácter: un `^` lo termina, y el bosque es vacío; cualquier otro
   carácter empieza un árbol, y después de ese árbol sigue el resto del bosque.

El `^` que cierra un bosque es la vuelta al padre: lo consume el bosque, y el árbol que lo llamó ya no
tiene nada más que leer. Por eso `nario-y-resto` no mira ningún `^`.

**El diseño en cuatro pasos** de `bosque-y-resto`, con los caracteres de `"d^e^^xy"`:

1. El resultado esperado es el bosque de las hojas `d` y `e`, con el resto `"xy"`.
2. El primer carácter no es un `^`: empieza un árbol.
3. Se supone que `nario-y-resto` lee la hoja `d` y deja `"e^^xy"`, y que `bosque-y-resto`, desde ahí,
   lee el bosque de la hoja `e` y deja `"xy"`, después de consumir el último `^`.
4. El bosque es la `d` delante del bosque de la `e`, con `cons`, y el resto es el que dejó el segundo.

**Una versión intermedia que falla.** Si el árbol consume también el `^` del final,

```scheme sin-ejecutar
(define (nario-y-resto cs)
  (let ((hijos (bosque-y-resto (cdr cs))))
    (cons (crea-nodo (simbolo-del-caracter (car cs)) (car hijos))
          (cdr (cdr hijos)))))
```

el bosque de la hoja ya consumió su `^`, y el `cdr` de más se lleva el carácter siguiente. En
`"ab^c^^"`, después de la hoja `b` se pierde la `c`, y la `a` queda con un solo hijo. El `^` pertenece
a una sola de las dos funciones; aquí, al bosque.

::: solucion 4-5-30
:::

**La barrera.** El árbol que se lee se arma con `crea-nodo`, y el que se escribe se recorre con
`nodo-valor` y `nodo-hijos`. El bosque es una lista, y se arma con `cons` y se recorre con `car` y
`cdr`. Verificar repite cuatro pruebas con el nodo escrito como `(valor (hijo …))`: la hoja leída es
entonces `(c ())`.

**Otras soluciones.** Como en el ejercicio 4-5-28, la cadena se puede armar sin `string-append`, con
la lista de caracteres y un parámetro `resto`: los caracteres de un árbol van delante de `resto`, con
el `^` delante de `resto`, los hijos delante del `^` y el valor delante de todo:

::: solucion 4-5-30 sobre
:::

**Referencias.** La plantilla doble del árbol y el bosque, en el ejemplo 4-4-arbol-y-bosque; la lectura
con resto, en los ejercicios 4-5-28 y 4-5-29; las fichas del ejercicio 4-4-14, que escriben un árbol
n-ario con corchetes y comas; la abreviatura de L-99 para las hojas, en el ejercicio 4-4-02.

## Ejercicio 4-5-31 — Un dato escrito como cadena {#ejercicio-4-5-31}

**Ejemplos primero.**

- `(cadena-escrita '(a b c))` es `"(a b c)"`.
- `(cadena-escrita "hola")` es `"\"hola\""`: una cadena de seis caracteres, con las dos comillas.
  Dentro de una cadena de Scheme, `\"` es una comilla, y `\\`, una barra invertida.
- `(cadena-escrita '(1 2 . 3))` es `"(1 2 . 3)"`: el último `cdr` no es una lista, y va después de un
  punto.
- `(cadena-mostrada '((a "b") #\c))` es `"((a b) c)"`: la cadena y el carácter, sin sus marcas.

**Una función con un parámetro más.** `write` y `display` difieren solo en dos clases de dato, las
cadenas y los caracteres, y la diferencia vale a cualquier profundidad: `display` de una lista muestra
también sus elementos. Por eso las dos son una función, `cadena-del-dato`, que recibe el dato y
`mostrar?`; `cadena-escrita` y `cadena-mostrada` la llaman con `#f` y con `#t`. Es lo que hace el
programa de *The Scheme Programming Language* en el que se basa el ejercicio.

**Los casos de `cadena-del-dato`.** Una pregunta por cada clase de dato:

1. un número, un símbolo, un booleano o la lista vacía: su texto, que no depende de `mostrar?`;
2. un carácter: él solo, o con `#\` adelante (con nombre, si es el espacio o el salto de línea);
3. una cadena: ella misma, o entre comillas y con las barras agregadas;
4. un par: los paréntesis, y entre ellos los elementos.

Los átomos son las hojas del dato, y los pares, sus nodos: es la recursión sobre el `car` y el `cdr`
de la sección, con la plantilla de dos preguntas, átomo o par, de la alternativa `una-sola-funcion`
del ejercicio 4-5-02.

**Los elementos de un par.** El `car` se escribe siempre. Lo que va después depende del `cdr`:

- si es `'()`, nada: la lista terminó;
- si es un par, un espacio y los elementos del `cdr`, sin abrir otro paréntesis;
- si es otra cosa, `" . "` y el `cdr`.

**Una versión intermedia que falla.** Si un par se escribe como sus dos partes entre paréntesis,

```scheme sin-ejecutar
        ((pair? x)
         (string-append "(" (cadena-del-dato (car x) mostrar?)
                        " . " (cadena-del-dato (cdr x) mostrar?) ")"))
```

`(cadena-escrita '(a b))` da `"(a . (b . ()))"`. Es una escritura correcta del mismo dato, y Scheme la
lee igual, pero no es la que usa `write`: una lista se escribe sin los puntos de sus pares. Por eso los
elementos van en una función aparte, que no abre un paréntesis para el `cdr`.

**C: el formato.** Se recorre la lista de caracteres del formato. Si empieza con `~` y una `a`, el
primer argumento, mostrado, va en su lugar, y se sigue con el resto del formato y el resto de los
argumentos; con `~s`, lo mismo, escrito. Cualquier otro carácter se copia. `formateada` recibe los
argumentos con un parámetro resto, como en la sección 1.5: llegan juntos en una lista.

::: solucion 4-5-31
:::

**Ambigüedades y límites.**

- Si faltan argumentos, `(car argumentos)` da un error; los que sobran no se usan. La versión de
  *The Scheme Programming Language* tampoco lo revisa.
- `~` seguida de otra letra, o al final, se copia como está. La fuente reconoce también `~%`, un salto de
  línea, y `~~`, una tilde: son dos casos más.
- Los vectores y los procedimientos no están en el enunciado: la solución escribe
  `"#<desconocido>"`. Un dato como `'(quote x)` se escribe `"(quote x)"`; algunos intérpretes, al
  escribirlo, lo abrevian `'x`.
- Una cadena con un salto de línea adentro se copia con el salto; `write` lo escribe `\n`, que no está
  en R5RS.

**Lo que Verificar no ve.** Las pruebas comparan con cadenas fijas, escritas a mano: no llaman a
`write` ni a `display`, que son efectos. En Racket con R5RS, `write` y `display` escriben exactamente
esas cadenas para los datos de las pruebas.

**Otras soluciones.** Cada `string-append` copia lo que ya armó. *The Scheme Programming Language*
escribe en un búfer, carácter por carácter; la versión pura es una lista de caracteres con un parámetro
`resto`, como `aplanada-sobre`: los caracteres de un dato se ponen delante de todo lo que se escribe
después de él. La lista se convierte en cadena una sola vez, al final:

::: solucion 4-5-31 sobre
:::

**Referencias.** `display`, en la sección 1.1; los caracteres, en la sección 1.2, y `#\(`, `#\)` y
`#\.`, en la 1.9; el parámetro resto, en la sección 1.5; `aplanada-sobre`, en el ejemplo
4-5-aplanar; la plantilla de dos preguntas, en el ejercicio 4-5-02; los árboles escritos como
cadenas, en los ejercicios 4-5-28 a 4-5-30.

## Ejercicio 4-5-32 — Mezclar dos listas anidadas {#ejercicio-4-5-32}

**Ejemplos primero**, con `cielo` = `(((sol luna) ((mar))) (rio) nube)` y `numeros` =
`(((1 2) ((3))) (4) 5)`, de la misma forma:

- `(mezcladas cielo numeros 2)` es `(((1 2) ((3))) (rio) nube)`: `nube` (nivel 1) y `rio` (nivel 2)
  vienen de `cielo`; `sol`, `luna` y `mar`, más abajo, se cambian por `1`, `2` y `3`.
- `(mezcladas cielo numeros 0)` es `numeros`: ninguna hoja está en el nivel 0 o más arriba.
- `(mezcladas cielo numeros 4)` es `cielo`: todas están en el nivel 4 o más arriba.

Las respuestas de la tabla son esas mismas hojas: `nube` y `rio` vienen de la primera lista, y `sol` y
`mar`, de la segunda.

**Los casos de `mezcladas`.** Las dos listas tienen la misma forma, así que basta mirar la primera: la
segunda se recorre al mismo paso, con `car` donde la primera usa `car` y `cdr` donde usa `cdr`. Son
las tres preguntas de la sección:

1. la lista vacía: `'()`;
2. un primero que es un átomo: es una hoja de este nivel, y se toma de `l1` o de `l2`;
3. un primero que es una lista: se mezcla esa sublista con la de `l2`, y se pone adelante.

**Pensar en una capa.** La función no necesita saber en qué nivel está: alcanza
con saber cuántos niveles le quedan hasta el límite. En la lista de afuera, las hojas están en el
nivel 1, y vienen de `l1` si $n \geq 1$. Las hojas de una sublista están un nivel más abajo; para
ellas el límite está un nivel más cerca, así que la sublista se mezcla con $n - 1$. El resto de la
lista, en cambio, está en el mismo nivel, y sigue con $n$.

**El diseño en cuatro pasos**, con `((a (b)) c)`, `((1 (2)) 3)` y $n = 2$:

1. El resultado esperado es `((a (2)) c)`.
2. La primera lista empieza con una sublista, `(a (b))`, y su resto es `(c)`.
3. Se supone que la mezcla de las sublistas con $n = 1$ da `(a (2))`, y que la de los restos con
   $n = 2$ da `(c)`.
4. Se juntan con `cons`: `((a (2)) c)`.

**Una versión intermedia que falla.** Si el $n - 1$ también se pasa al resto, en la tercera
cláusula, cada sublista hace bajar el límite para todo lo que viene después de ella, aunque esté en el
mismo nivel:

```scheme sin-ejecutar
        (else (cons (mezcladas (car l1) (car l2) (- n 1))
                    (mezcladas (cdr l1) (cdr l2) (- n 1))))
```

`(mezcladas '(a (b) c) '(1 (2) 3) 1)` da `(a (2) 3)`, y no `(a (2) c)`: la `c`, en el nivel 1, quedó
afuera porque está después de una sublista. Con `cielo` y $n = 2$ da `numeros` entera.

**Los casos de `pares-de-hojas`.** Aquí las formas pueden ser distintas, y hay que mirar las dos listas.
El recorrido termina cuando cualquiera de las dos se vacía; con dos primeros, cada uno puede ser un
átomo o una lista, y hay cuatro combinaciones que se reducen a tres respuestas:

1. alguna vacía: `'()`;
2. dos átomos: el par de los dos, delante de los pares de los restos;
3. un átomo y una lista, en cualquier orden: nada; se sigue con los restos;
4. dos listas: la lista de los pares de las dos, delante de los pares de los restos.

Con `(a (b c) (d))` y `((x) (y) (z))`: `a` contra `(x)` no da nada; `(b c)` contra `(y)` da `((b . y))`,
porque la `c` no tiene compañera; `(d)` contra `(z)` da `((d . z))`. El resultado es
`(((b . y)) ((d . z)))`. Es la misma cuenta que hace `iguales?`, del ★ 4-5-02, con dos listas: allí
un átomo contra una lista respondía `#f`, y aquí se saltea.

**`sumadas-hoja-a-hoja`** tiene la forma de `mezcladas`, sin el límite: en la hoja va
`(+ (car l1) (car l2))`.

::: solucion 4-5-32
:::

**Ambigüedades del enunciado.**

- *El nivel de las hojas de afuera.* El enunciado lo fija en 1, como `profundidad`. Con otra
  convención, 0 arriba, el mismo $n$ toma un nivel más de la primera lista.
- *Listas de distinta forma en `mezcladas` y `sumadas-hoja-a-hoja`.* No están en el dominio: la
  solución pregunta solo por la primera, y con otra forma puede tomar el `car` de un átomo y dar un
  error.
- *La lista vacía adentro.* Para `atomo?` es una hoja: `(pares-de-hojas '(()) '(a))` es `((() . a))`.
  Las pruebas no tienen `()` interiores.

**Fuera de este ejercicio.** La fuente pide, además, una versión de `pares-de-hojas` que recibe como
argumento lo que hay que hacer con cada par de hojas. Las tres funciones de este ejercicio son esa
idea con la operación fija: `cons` en `pares-de-hojas`, `+` en `sumadas-hoja-a-hoja`, y «elegir según
el nivel» en `mezcladas`. Pasar la operación como argumento es orden superior, y está en el capítulo
5.

**Otras soluciones.** En lugar de bajar el límite, se puede llevar el nivel en un parámetro que empieza
en 1 y crece al entrar en una sublista. `mezcladas` llama a `mezcladas-en-nivel` con el nivel 1, y la
pregunta de la hoja compara el nivel con $n$. Es la misma cuenta, vista desde arriba: $n - \text{nivel}$
es el número que la solución baja de a uno.

::: solucion 4-5-32 con-nivel
:::

**Referencias.** `profundidad` y el nivel de una hoja, en el ejemplo 4-5-profundidad; la plantilla de
tres preguntas, en el ejemplo 4-5-s-expresiones; los casos de dos listas, en el ★ 4-5-02; recorrer dos
listas al mismo paso, en `suma-de-matrices` del ejercicio 3-5-24.

## Ejercicio 4-5-33 — El camino de car y cdr hasta un elemento {#ejercicio-4-5-33}

**Parte A. Ejemplos primero**, con `datos` = `(1 (2 3) ((4)))`:

- `(expresion-de-acceso 1 datos 'datos)` es `(car datos)`.
- `(expresion-de-acceso 2 datos 'datos)` es `(car (car (cdr datos)))`: `(cdr datos)` es
  `((2 3) ((4)))`, su `car` es `(2 3)`, y el `car` de esa sublista es `2`.
- `(expresion-de-acceso 9 datos 'datos)` es `#f`.

La respuesta es una lista que, escrita, se lee como código: `(car (car (cdr datos)))` es un dato de
tres elementos anidados, no una llamada. Es la idea de la sección 1.4, un programa como dato, ahora
construido por una función.

**Lo que hay que recordar en el camino.** Una función que recibe solo `n` y `l` no sabe cómo se llegó
a `l`. Por eso la recursión lleva un parámetro más, `expresion`: una expresión cuyo valor es la `l` del
momento. Al principio es el nombre solo, `datos`. Al bajar por el `car`, la expresión nueva es
`(car expresion)`, y al pasar al resto, `(cdr expresion)`: se arma con `list`, de afuera hacia
adentro, y lo último que se aplicó queda afuera. `expresion-de-acceso` llama a esa función, `acceso-en`,
con el nombre.

**Los casos de `acceso-en`** son las tres preguntas de la sección, con la del átomo partida en dos:

1. la lista vacía: `n` no está, y la respuesta es `#f`;
2. un primero que es un átomo: si es `n`, se llega a él con `(car expresion)`; si no, se busca en el
   resto, con `(cdr expresion)`;
3. un primero que es una lista: se busca adentro de él, con `(car expresion)`, y si no está, en el
   resto, con `(cdr expresion)`.

En la tercera, `or` hace las dos cosas: devuelve el primer valor que no es `#f`, y no evalúa la
segunda búsqueda si la primera encontró algo. Como la sublista se mira antes que el resto, la
aparición que se encuentra es la de más a la izquierda.

**El diseño en cuatro pasos**, con `l` = `((3 4) 5)`, `n` = `4` y `expresion` = `b`:

1. El resultado esperado es `(car (cdr (car b)))`.
2. La lista empieza con una sublista, `(3 4)`, cuyo valor es `(car b)`.
3. Se supone que la búsqueda en la sublista, con la expresión `(car b)`, ya da
   `(car (cdr (car b)))`.
4. No es `#f`, así que `or` la devuelve, sin buscar en el resto.

**Parte B: las dos predicciones que fallan.** `con-errores` es la versión de la fuente, con las letras
como lista. Funciona cuando `x` es el primero o el primero del primero. Pero con `(y)` da un error: como
`y` no es `x`, la tercera pregunta busca `x` adentro de `y`. Esa llamada recibe el símbolo `y`, que no
es la lista vacía, y `(car 'y)` falla. La primera pregunta tiene que responder `#f` con cualquier
cosa que no se pueda recorrer, es decir, con un átomo: `(atomo? l)` en lugar de `(null? l)`, y
`atomo?` responde `#t` también con la lista vacía. La lista más corta que muestra el error tiene un
solo elemento, que no es `x`.

Corregido eso, `(con-un-error 'x '(y x))` da `(d a)`. Pero se llega a `x` con `cdr` y después con
`car`: es `(cadr l)`, y las letras son `(a d)`. En un `c…r`, la operación que se aplica primero es
la de la derecha. La tercera pregunta lo hace bien: el camino adentro del `car` va primero, y la `a`
del `car`, que se aplicó antes, al final. La cuarta pone la `d` adelante, y tiene que ponerla al final
también: `(append (letras-de-acceso x (cdr l)) (list 'd))`. La lista más corta que muestra este error
tiene dos elementos, con `x` en el segundo. Son dos cambios, uno por error:

::: solucion 4-5-33
:::

**Las dos partes, juntas.** Las letras de la parte B son las operaciones de la expresión de la parte
A, leídas de afuera hacia adentro: `(car (cdr (car l)))` tiene las letras `a`, `d` y `a`, y su
abreviatura, la del ejercicio 1-8-40, es `cadar`.

**Ambigüedades del enunciado.**

- *Un elemento repetido.* La fuente de la parte B supone que aparece una sola vez; aquí se fija la
  aparición de más a la izquierda, y una prueba de la parte A lo comprueba.
- *Un `x` que es una lista.* El enunciado pide un átomo: con una lista, la segunda pregunta la
  compararía con `equal?` y la encontraría, pero sin bajar a sus elementos.

**El costo de la parte B.** Cada pregunta que llama a `letras-de-acceso` la vuelve a llamar en su
respuesta, con los mismos argumentos: la misma búsqueda se hace dos veces, y en cada nivel se duplica
otra vez. Con un camino de diez pasos, la última búsqueda se repite unas mil veces. La parte A no
tiene ese problema: `or` usa el valor que ya obtuvo.

**Otras soluciones.** La fuente de la parte A recorre los pares con dos preguntas, sin mirar el
`car`, como `copia` en el ejercicio 4-5-10: un par se recorre por el `car` y por el `cdr`, y cualquier
otra cosa se compara con `n`. El resultado es el mismo.

::: solucion 4-5-33 sobre-pares
:::

La parte B también se puede escribir desde la A: se busca la expresión una sola vez, con cualquier
nombre, y se leen sus letras de afuera hacia adentro, como en el ejercicio 1-8-40, con `a` para un
`car` y `d` para un `cdr`. Así se evita la búsqueda doble.

::: solucion 4-5-33 desde-la-expresion
:::

**Referencias.** La abreviatura `c…r` de una expresión, en el ejercicio 1-8-40; los programas como
datos, en la sección 1.4; la plantilla de tres preguntas, en el ejemplo 4-5-s-expresiones; la búsqueda
con `or` y la de más a la izquierda, en el ejercicio 4-5-06; encontrar el error, en el ejercicio
3-5-30.

## Ejercicio 4-5-34 — Una máquina de estados descrita en XML {#ejercicio-4-5-34}

**Un lenguaje para configurar.** Quien instala la máquina escribe un archivo XML, sin saber Scheme; el
programa lo lee y lo **traduce** a los datos que ya sabe usar: un estado inicial y una tabla de
transiciones, la función finita del autómata de la sección 3.9. *How to Design Programs* llama a esto
un lenguaje específico de un dominio. Después de traducir, `estado-final`, de la sección 3.9, pone
en marcha la máquina sin cambios.

**Ejemplos primero**, con la puerta:

- `(estado-inicial puerta)` es `"cerrada"`;
- la primera regla da el par `(("cerrada" "abrir") . "abierta")`;
- `(estado-siguiente "cerrada" "trabar" tabla)` es `"trabada"`, con la tabla de la puerta;
- `(estado-siguiente "trabada" "abrir" tabla)` es `"trabada"`: no hay regla, y la puerta no cambia;
- `(estado-alcanzado puerta '("abrir" "cerrar" "trabar" "abrir"))` es `"trabada"`: el último
  `"abrir"` no tiene efecto sobre una puerta trabada.

**A y B: traducir.** El estado inicial es un atributo de `control`: `valor-del-atributo` lo busca en
la lista que da `elemento-atributos`. Las reglas son el contenido de `control`, una lista, y cada una
se traduce a un par: la plantilla de una lista que arma otra lista, `transiciones`, con
`transicion` para cada elemento. `transicion` toma los tres atributos por nombre, así que el orden en
que están escritos no importa. Cuando una regla no tiene `entrada`, `valor-del-atributo` da `#f`, y
ese `#f` queda en la clave como la marca de «cualquier entrada»: no hace falta una pregunta aparte.

**C: dos búsquedas y un valor por omisión.** `valor-de` recibe lo que devuelve cuando la clave no
está. La regla precisa se busca primero; si no está, se devuelve la regla para cualquier entrada,
que es otra búsqueda; y si tampoco está, el estado mismo. Las tres posibilidades caben en una
expresión, porque el valor por omisión de la primera búsqueda es la segunda búsqueda:

```scheme sin-ejecutar
(valor-de (list estado entrada) tabla
          (valor-de (list estado #f) tabla estado))
```

Las dos búsquedas se hacen siempre, aunque la primera encuentre: es el precio de escribirlo así.

**Una versión intermedia que falla.** Si se busca solo la clave exacta, como en el autómata de la
sección 3.9, la puerta funciona, pero el semáforo no se mueve: sus claves tienen `#f` como entrada,
y ninguna entrada real es `#f`. Con `'("a" "b")`, el semáforo se queda en rojo. Y si la búsqueda para
cualquier entrada va primero, la luz de las pruebas, que tiene las dos clases de regla para el
estado `"encendida"`, nunca llega a `"fuerte"`: la regla general tapa a la precisa.

**D: la máquina en marcha.** `estado-alcanzado` traduce una vez y le pasa el estado inicial, las
entradas y la tabla a `estado-final`, que avanza un estado por entrada. `estados-recorridos` es la
misma recursión, pero en lugar de quedarse con el último estado los junta todos: el actual adelante,
con `cons`, y después los que siguen desde el próximo. Con n entradas, el recorrido tiene n + 1
estados. Es lo que *How to Design Programs* dibuja con una animación, una pantalla por estado; aquí,
una cadena por estado.

::: solucion 4-5-34
:::

**Otras soluciones.** La configuración también se puede usar sin traducirla: en cada paso se buscan
las reglas en el xml mismo, con los selectores. `regla-de` busca la primera regla para un estado y
una entrada, y con `#f` como entrada encuentra la regla para cualquiera, porque el atributo que falta
también da `#f`. `or` devuelve la primera de las tres respuestas que no es `#f`. Es un intérprete de
la configuración en lugar de un traductor: más directo, pero cada paso vuelve a leer los atributos
de todas las reglas.

::: solucion 4-5-34 leyendo-las-reglas
:::

**Referencias.** El autómata con su tabla de transiciones, `valor-de` y `estado-final`, en el ejemplo
3-9-automata; los selectores, en el ejercicio 4-5-11; las configuraciones del semáforo y de la máquina
blanco y negro, en el 4-5-25.
