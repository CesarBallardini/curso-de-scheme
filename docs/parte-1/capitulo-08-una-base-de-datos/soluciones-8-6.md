---
search: false
---

# Soluciones de la sección 8.6

Soluciones de los ejercicios de la sección «[8.6 La pregunta sobre una lista
infinita](./seccion-8-6.md)» del [capítulo 8](./index.md): el ★ del texto y los de su
[práctica](./practica-8-6.md), en el orden de la práctica. Las bibliotecas, los personajes, las
pociones, las mascotas y los juguetes son inventados.

## Ejercicio 8-6-01 — Consultas sobre un flujo de pedidos {#ejercicio-8-6-01}

**Ejemplos primero.** Con `pedidos`, los del barrio desde el día 61 con la semilla 2026, cuyos
primeros diez son

```scheme sin-ejecutar
((105 2 61 #f) (102 3 62 #f) (103 3 63 #f) (102 3 64 #f) (108 4 65 #f)
 (104 1 66 #f) (107 2 67 #f) (106 2 68 #f) (102 1 69 #f) (104 1 70 #f))
```

| Llamada | Valor |
|---|---|
| `(primeros 3 (pedidos-que-cumplen (del-socio 1) pedidos))` | `((104 1 66 #f) (102 1 69 #f) (104 1 70 #f))` |
| `(primer-dia-en-que (del-socio 4) pedidos)` | `65` |
| `(primeros-pedidos-de 2 3 pedidos)` | `((102 3 62 #f) (103 3 63 #f))` |
| `(primeros-pedidos-de 0 3 pedidos)` | `()` |
| `(pedidos-hasta 63 pedidos)` | `((105 2 61 #f) (102 3 62 #f) (103 3 63 #f))` |
| `(pedidos-hasta 50 pedidos)` | `()`: el primero ya es del día 61 |
| `(conteo-hasta 70 prestamo-numero pedidos)` | `((1 . 3) (2 . 3) (4 . 1) (3 . 3))`, en algún orden |

**`pedidos-que-cumplen`: la selección, sobre un flujo.** En la sección 8.3, elegir filas era
`filtrar` con un criterio; sobre un flujo es `filtrar-flujo`, que el bloque trae. El cuerpo es una
sola llamada.

**`primer-dia-en-que`: la cabeza de los que cumplen.** El primer pedido que cumple es la cabeza del
flujo de los que cumplen, y su día es su `prestamo-salida`. Como `filtrar-flujo` calcula solo hasta
el primero que cumple, la búsqueda termina ahí, si existe.

**`primeros-pedidos-de`: tomar de un flujo filtrado.** Los pedidos del socio son
`(pedidos-que-cumplen (del-socio numero) pedidos)`, otro flujo, y `primeros` toma los `n`
primeros.

**`pedidos-hasta`, en cuatro pasos.** El ejemplo: hasta el día 63 son los tres primeros pedidos. La
estructura: un flujo no tiene caso vacío, así que el caso que termina lo decide el primer pedido:
o es de un día posterior, o no. El resultado sobre la cola: hasta el día 63, la cola da los pedidos
de los días 62 y 63. Combinar: si el primero no pasa del día, va delante; si pasa, la lista se
termina, sin mirar la cola. Un primer intento elige los pedidos con el filtro:

```scheme sin-ejecutar
(define (pedidos-hasta dia pedidos)
  (filtrar-flujo (lambda (p) (<= (prestamo-salida p) dia)) pedidos))
```

Devuelve un flujo, no una lista, y si se lo recorre para armar la lista, no termina: después del día
63, el filtro sigue buscando otro pedido hasta el 63 en los días que siguen, y no hay. El filtro no
sabe que los días crecen. La versión que aprovecha ese orden se detiene en el primer pedido que no
cumple:

```scheme sin-ejecutar
(define (pedidos-hasta dia pedidos)
  (if (> (prestamo-salida (cabeza pedidos)) dia)
      '()
      (cons (cabeza pedidos) (pedidos-hasta dia (cola pedidos)))))
```

**`conteo-hasta`: un resumen de un principio finito.** `conteo-por`, de la etapa 8.5, sobre la
lista que da `pedidos-hasta`.

::: solucion 8-6-01
:::

**Ambigüedades.** `primer-dia-en-que` no dice qué devolver si ningún pedido cumple el criterio: no
puede devolver nada, porque no termina. Sobre una lista, la búsqueda llegaría al final y podría
responder `#f`, como `libro-de-codigo`; sobre un flujo infinito no hay final. `pedidos-hasta` supone
que los días del flujo crecen, como en los de `pedidos-desde` y en los de un socio.

**Lo que Verificar no ve.** Si `primeros-pedidos-de` busca un pedido más después del enésimo: con
`primeros`, el de la sección 6.3, lo busca (ver «Uno de más» en la sección), y como cada socio de
la base sigue pidiendo, la búsqueda termina. Las pruebas no usan un flujo en el que eso importe: el
ejercicio 8-6-03 sí. El orden de los pares del conteo, que se compara como conjunto.

**Otras soluciones.** Todo con recursión, sin `filtrar-flujo` ni `conteo-por`. `primer-dia-en-que`
es una búsqueda: si el primero cumple, su día; si no, la búsqueda en la cola. `primeros-pedidos-de`
recorre el flujo y cuenta a la vez, y con `n` igual a 0 se detiene sin buscar el siguiente.
`conteo-hasta` suma la cuenta de cada pedido a la tabla de los que siguen, sin armar la lista.

::: solucion 8-6-01 con-recursion
:::

`pedidos-hasta` es un caso de `primeros-mientras`, del ejemplo 6-3-criba: los primeros elementos,
mientras cumplan un predicado.

::: solucion 8-6-01 con-primeros-mientras
:::

**Referencias.** Los flujos, `filtrar-flujo` y `primeros-mientras` son de la sección 6.3; el azar
con semilla, de la 3.7; los criterios, de la 8.3; el conteo, de la 8.5. La pregunta sobre una lista
infinita cierra los parciales de Paradigmas de Programación de la UTN Buenos Aires.

## Ejercicio 8-6-02 — Transformaciones sin fin {#ejercicio-8-6-02}

**Ejemplos primero.** Con `olga` el personaje `(olga 40 12 (curar trepar))` y `tomas`, `(tomas 10 5 ())`:

| Llamada | Valor |
|---|---|
| `(con-pociones (list (aprendizaje 'nadar) olvido) olga)` | `(olga 40 12 (curar trepar))` |
| `(con-pociones (list olvido (aprendizaje 'nadar)) olga)` | `(olga 40 12 (nadar trepar))` |
| `(con-pociones '() olga)` | `(olga 40 12 (curar trepar))` |
| `(poder olga)` | `52` |
| `(aptos 55 grupo-del-valle)` | `(bruno irene)` |
| `((pocion-mas-poderosa (list (fortalecedora 5) (energizante 8) olvido) olga) olga)` | `(olga 48 12 (curar trepar))` |
| `((pocion-mas-poderosa (list (energizante 10) (fortalecedora 10)) tomas) tomas)` | `(tomas 20 5 ())`: empatan, gana la primera |

**`con-pociones`: un plegado.** Tomar las pociones en orden es aplicar la primera al personaje, la
segunda al resultado, y así: el acumulado es el personaje, y cada paso es `(pocion p)`. Es
`plegar-izquierda`, de la sección 5.6. Con `plegar-derecha`, la primera poción que se aplicaría
sería la última de la lista, y aprender y olvidar daría `(olga 40 12 (nadar trepar))` en lugar de
dejar a olga como estaba.

**`poder` y `aptos`.** Elegir filas, `filtrar`, y elegir una columna, `map personaje-nombre`, como en
la sección 8.2.

**`pocion-mas-poderosa`, en cuatro pasos.** El ejemplo: entre la fortalecedora de 5, la energizante
de 8 y `olvido`, para olga, gana la energizante (poder 60, contra 57 y 52). La estructura: una lista
no vacía, con el caso de una sola poción, que es la mejor, y el de una primera y un resto. El
resultado sobre el resto: la mejor de la energizante y `olvido` es la energizante. Combinar: la
primera contra la mejor del resto, comparando el poder de cada una aplicada al personaje. Un primer
intento compara con `>`:

```scheme sin-ejecutar
(if (> (poder ((car pociones) personaje))
       (poder (del-resto personaje)))
    (car pociones)
    del-resto)
```

Con un empate, gana la del resto: entre la energizante de 10 y la fortalecedora de 10, que dejan a
tomas con 25 de poder, elige la fortalecedora, la segunda. El enunciado pide la primera: con `>=`,
el empate se queda con la de delante.

**`primera-que-cumple`: una búsqueda en el flujo.** Si la primera poción, aplicada al personaje,
cumple el criterio, es esa; si no, se busca en la cola. No tiene caso vacío: el cofre no se termina.

::: solucion 8-6-02
:::

**Las tablas.** Las preguntas sobre el cofre terminan si les alcanza un principio finito: tomar diez
pociones, buscar la primera que sirve cuando hay una, responder «sí, hay alguna» o «no, no son
todas». No terminan las que necesitan el cofre entero: tomarlas todas, que es un plegado; la más
poderosa, que es un máximo; y «no hay ninguna» o «sí, son todas». La pregunta del ejercicio 8-5-04
sobre los trucos de un auto se responde igual: `con-trucos` sobre un flujo infinito de trucos no
termina, y «el primer truco que deja correr al auto», sí, si existe.

**Ambigüedades.** «Tomada sola» quiere decir que cada poción del cofre se prueba con el personaje
original, sin las anteriores: acumulándolas, la fuerza de olga pasaría de 20 antes de la
fortalecedora de 9.

**Lo que Verificar no ve.** Si `aptos` usa recursión explícita, y si `pocion-mas-poderosa` la usa.

**Otras soluciones.** `con-pociones` con recursión: tomar la primera, y con ese personaje, el resto.
`pocion-mas-poderosa` como un plegado por la izquierda que empieza con la primera poción y cambia de
poción solo ante una estrictamente mejor. `primera-que-cumple` como la cabeza del flujo de las
pociones que sirven, con `filtrar-flujo`.

::: solucion 8-6-02 con-plegado
:::

**Referencias.** El parcial de 2019 de Paradigmas de Programación de la UTN Buenos Aires, en
Haskell, transforma personajes con gemas y pregunta qué consultas terminan con infinitas gemas;
aquí son pociones, con datos propios.

## Ejercicio 8-6-03 — Mascotas y juguetes {#ejercicio-8-6-03}

**Ejemplos primero.** Con `tango` la primera mascota de la plaza, a la que le gustan los juguetes de
hasta 300 gramos, con 70 de energía y una pelota:

| Llamada | Valor |
|---|---|
| `(mascota-juguetes (con-juguete disco tango))` | `((disco 150 #f) (pelota 120 #f))` |
| `(mascota-juguetes (con-juguete hueso tango))` | `((pelota 120 #f))`: el hueso pesa 400 |
| `((mascota-criterio (mas-exigente juguete-blando? tango)) pelota)` | `#f` |
| `((mascota-criterio (mas-exigente juguete-blando? tango)) soga)` | `#t` |
| `(mascota-energia (tras-la-rutina (list (paseo 30) siesta (paseo 25)) tango))` | `75` |
| `(primeros-compatibles 3 tango (fabrica-desde 1))` | `((soga 40 #f) (disco 80 #t) (peluche 120 #f))` |

**`con-juguete`: el error.** Con la versión del bloque, `(con-juguete disco tango)` da un registro
cuya energía es una lista de juguetes y cuyos juguetes son el número 70: `crea-mascota` recibe la
energía antes que los juguetes, y la versión del bloque los pasa al revés. Con registros sin
etiqueta, nada lo avisa al construir; el error aparece después, cuando un selector devuelve lo que
no es, como en la trampa del ejercicio 8-1-02. Con la mascota sin cambios, cuando no le gusta el
juguete, el error no se ve. Corregir es pasar los campos en el orden de la barrera.

**`mas-exigente`: un criterio hecho de dos.** La mascota nueva tiene el mismo nombre, la misma
energía y los mismos juguetes, y su criterio es `(y-tambien (mascota-criterio m) criterio)`, la
conjunción de la sección 8.3. El registro guarda una función: se la prueba aplicándola a juguetes.

**`tras-la-rutina`: un plegado.** Cada tarea, aplicada a la mascota que dejó la anterior:
`plegar-izquierda`, como `con-pociones` del ejercicio 8-6-02. Pasear 30 minutos, dormir y pasear 25
deja a tango con 75; dormir primero y pasear después, con 45.

**`primeros-compatibles`, en cuatro pasos.** El ejemplo: los tres primeros que le gustan a tango son
los juguetes 1, 2 y 3 de la fábrica. La estructura: dos datos que bajan, `n` y el flujo; el caso que
termina es `n` igual a 0. El resultado sobre la cola: si el primer juguete le gusta, los `n - 1`
primeros de la cola; si no, los `n` primeros de la cola. Combinar: el que le gusta va delante. Un
primer intento usa lo que ya está escrito:

```scheme sin-ejecutar
(define (primeros-compatibles n m juguetes)
  (primeros n (filtrar-flujo (mascota-criterio m) juguetes)))
```

Es una solución correcta, y **Verificar** la acepta: da bien los primeros tres, cinco o seis. Tiene
un caso en el que no termina, «los primeros siete»: a tango le gustan exactamente siete juguetes de
la fábrica, los que pesan hasta 280 gramos, y `primeros`, el de la sección 6.3, pide la cola del
séptimo antes de llamarse con `n` igual a 0. El filtro busca un octavo juguete de hasta 300 gramos,
y no hay: el octavo pesa 320, y los que siguen, más. La recursión que pregunta primero por `n` no
pide nada después del enésimo, y termina también en ese caso:

::: solucion 8-6-03
:::

**Las tablas.** La tabla de los siete juguetes compara la solución con la versión que usa `primeros`
de la sección 6.3: la misma pregunta, con la misma respuesta, termina en una y no en la otra.

**Ambigüedades.** El enunciado no dice qué pasa cuando el flujo tiene justo `n` juguetes que le
gustan a la mascota. Solo ahí las dos versiones se distinguen: con más, dan lo mismo, y con menos,
ninguna termina.

**Lo que Verificar no ve.** Que `mas-exigente` use `y-tambien`, y que `primeros-compatibles` no
busque un juguete de más: las pruebas no tienen un flujo con justo `n` juguetes compatibles, así que
la versión con `primeros` de la sección 6.3 las pasa. La tabla de los siete juguetes muestra la
diferencia.

**Otras soluciones.** `mas-exigente` con una `lambda` que pregunta los dos criterios;
`tras-la-rutina` con recursión; y `primeros-compatibles` con otro `primeros`, `primeros-justos`, que
con `n` igual a 1 devuelve la lista de la cabeza sin pedir la cola. Con él, el filtro de la sección
6.3 sirve tal cual.

::: solucion 8-6-03 con-primeros-justos
:::

**Referencias.** El parcial de 2025 de Paradigmas de Programación de la UTN Buenos Aires, en
Haskell, guarda en cada perro el criterio con el que juega y pide los cinco primeros juguetes
compatibles de una lista que puede ser infinita; aquí, con datos propios. En Haskell, `take 7
(filter criterio juguetes)` sí termina con siete juguetes, porque `take` no pide la cola cuando ya
tiene los que necesita.
