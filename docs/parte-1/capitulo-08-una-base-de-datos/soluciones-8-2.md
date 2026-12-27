---
search: false
---

# Soluciones de la sección 8.2

Soluciones de los ejercicios de la sección «[8.2 Consultas con orden superior](./seccion-8-2.md)»
del [capítulo 8](./index.md): el ★ del texto y los de su [práctica](./practica-8-2.md), en el orden
de la práctica. Las bibliotecas, los alumnos y los pasajeros son inventados.

## Ejercicio 8-2-01 — Consultas sin recursión {#ejercicio-8-2-01}

**Ejemplos primero.** Con `b` la base del barrio:

| Llamada | Valor |
|---|---|
| `(atributo-de-los-que-cumplen (lambda (l) (eq? (libro-genero l) 'ensayo)) libro-titulo (base-libros b))` | `("Historia de un puerto" "El jardín de los números")` |
| `(atributo-de-los-que-cumplen prestamo-abierto? prestamo-codigo (base-prestamos b))` | `(106 104 102)` |
| `(cantidad-que-cumplen prestamo-abierto? (base-prestamos b))` | `3` |
| `(cantidad-que-cumplen prestamo-abierto? '())` | `0` |
| `(promedio-de-anios (base-libros b))` | `7963/4` |
| `(promedio-de-anios '())` | `#f` |
| `(el-mayor-segun libro-anio (base-libros b))` | `(106 "Las islas de enfrente" quintana 2011 novela)` |
| `(el-mayor-segun (lambda (l) (- (libro-anio l))) (base-libros b))` | `(105 "Historia de un puerto" molina 1968 ensayo)` |
| `(socios-con-prestamos-abiertos b)` | `((1 "Ana Lucero" candioti) (2 "Bruno Acosta" guadalupe) (3 "Carla Benítez" centro))` |

Las cinco funciones reciben listas de cualquier clase de registro, salvo `promedio-de-anios`, que
sabe de libros, y `socios-con-prestamos-abiertos`, que cruza dos listas de la base. Cada una es una
combinación de las tres operaciones de la sección: elegir filas, elegir columnas, resumir.

**`atributo-de-los-que-cumplen`: filas y después columnas.** Primero `filtrar` con el criterio,
después `map` con el selector. El orden importa, y se ve en una versión que lo invierte:

```scheme sin-ejecutar
(define (atributo-de-los-que-cumplen criterio selector registros)
  (filtrar criterio (map selector registros)))
```

Con el selector `libro-titulo`, `map` deja una lista de cadenas, y el criterio, que pregunta por el
género de un libro, recibe una cadena: `libro-genero` le pide el `cddddr` a una cadena, y es un error.
El criterio habla de registros, así que se aplica mientras todavía hay registros. Es la misma razón
por la que en SQL el `WHERE` puede preguntar por columnas que el `SELECT` no muestra.

**`cantidad-que-cumplen`: elegir y contar.** `(length (filtrar criterio registros))`. Contar es un
resumen que no mira las filas, solo cuántas son.

**`promedio-de-anios`: una columna y dos resúmenes.** La columna de los años, `(map libro-anio
libros)`, se suma con `plegar-derecha` y `+`, y se divide por la cantidad. El enunciado pide el
promedio **exacto**: en Scheme, `/` entre dos enteros da una fracción si la división no es exacta,
y `7963/4` es un valor tan bueno como `1990.75`, pero no es el mismo: `(equal? 7963/4 1990.75)` es
`#f`, y Verificar compara con `equal?`. La lista vacía va aparte, antes de dividir: su suma es 0 y
su largo también, y `(/ 0 0)` es un error.

**`el-mayor-segun`: un plegado que se queda con un registro.** Es el molde «máximo» de la sección
8.1 con el criterio como argumento. El plegado empieza con el primer registro como candidato, y
`plegar-izquierda` le presenta, uno por uno, los del resto:

```scheme sin-ejecutar
(plegar-izquierda (lambda (mejor r) (if (> (criterio r) (criterio mejor)) r mejor))
                  (car registros)
                  (cdr registros))
```

El candidato cambia solo si aparece uno **estrictamente** mayor, así que en un empate se queda el que
vino antes. Con `>=`, el último de los empatados le ganaría al primero: en la base escolar, con el
año negado como criterio, daría «Cartas desde la isla» en lugar de «El reloj del abuelo», que es lo
que da `el-mas-antiguo` de la sección 8.1. La lista vacía, otra vez, va aparte: no tiene primer
registro para empezar.

Este criterio no es un predicado, como los de `filtrar`, sino una función del registro a un número,
y eso alcanza para cualquier máximo y también para cualquier mínimo: el menor según `f` es el mayor
según `(lambda (r) (- (f r)))`. Así, `el-mas-antiguo` es `el-mayor-segun` con el año negado, y
Verificar lo comprueba en las tres bases.

**`socios-con-prestamos-abiertos`: ¿qué lista se filtra?** La primera idea sale de los préstamos:
los abiertos, y el socio de cada uno.

```scheme sin-ejecutar
(define (socios-con-prestamos-abiertos b)
  (map (lambda (p) (socio-de-numero (prestamo-numero p) (base-socios b)))
       (filtrar prestamo-abierto? (base-prestamos b))))
```

En la base del barrio da los socios 3, 1 y 2, en el orden de los préstamos y no en el de los
socios; en la escolar, el socio 14 aparece dos veces, porque tiene dos préstamos abiertos. La
respuesta es una lista de **socios**, así que lo natural es filtrar la lista de socios: cada socio
aparece a lo sumo una vez y en su lugar. La pregunta que se le hace a cada socio es «¿alguno de los
préstamos es suyo y está abierto?», un `alguno?` sobre la lista de préstamos, adentro del criterio
de `filtrar`.

::: solucion 8-2-01
:::

**Lo que Verificar no ve.** Si las funciones usan recursión: las pruebas comparan valores, y una
solución recursiva las pasa igual. Para varias, Verificar compara el resultado con el de las
consultas recursivas del ejercicio 8-1-01, que tiene escritas en las pruebas ocultas: lo que se
comprueba es que las dos maneras den lo mismo, no cuál de las dos se usó.

**Otras soluciones.** Contar y promediar en una sola pasada, con plegados que acumulan. Para el
promedio, lo acumulado es un par `(cantidad . total)`, como en el ejemplo 5-6-registros: la lista se
recorre una vez en lugar de tres (`map`, el plegado y `length`).

::: solucion 8-2-01 en-una-pasada
:::

El máximo con `plegar-derecha`: la combinación recibe un registro y el mayor del resto, que está más
atrás en la lista, así que para que el primero gane los empates hace falta `>=`, al revés que con
`plegar-izquierda`. El valor inicial `#f` resuelve la lista vacía sin un `if` aparte, y obliga a la
combinación a preguntar si ya hay un candidato.

::: solucion 8-2-01 con-plegar-derecha
:::

Los socios, preguntando de otra manera: primero los números de socio de los préstamos abiertos, con
`filtrar` y `map`, y después los socios cuyo número está entre ellos, con `memv`. Los préstamos se
recorren una sola vez, y no una vez por socio; los números repetidos no molestan, porque `memv` solo
pregunta si está.

::: solucion 8-2-01 numeros-primero
:::

**Referencias.** `movies-satisfying`, del capítulo 7 de *Concrete Abstractions*, recibe el selector
como argumento, como `atributo-de-los-que-cumplen`; el promedio con un par es el del ejemplo
5-6-registros; el molde «máximo» es el de `el-mas-antiguo`, en la sección 8.1. La sección 8.3 arma
los criterios con funciones que devuelven funciones.

## Ejercicio 8-2-02 — Una planilla de notas {#ejercicio-8-2-02}

**Ejemplos primero.** Con el parcial de junio, de 100 puntos:

| Llamada | Valor |
|---|---|
| `(nota-total (car notas-de-junio))` | `65` |
| `(planilla parcial-de-junio notas-de-junio)` | `((acosta 65 aprobado) (benitez 33 no-aprobado) (castro 88 aprobado) (dominguez 50 no-aprobado) (escobar 60 aprobado))` |
| `(aprobados parcial-de-junio notas-de-junio)` | `(acosta castro escobar)` |
| `(promedio-del-ejercicio 'e1 notas-de-junio)` | `12` |
| `(promedio-del-ejercicio 'e3 notas-de-junio)` | `57/5` |
| `(ejercicio-mas-dificil parcial-de-junio notas-de-junio)` | `e3` |

**Las ambigüedades.** El enunciado decide tres cosas que la cátedra deja al lector:

- «al menos el 60 %» incluye el 60: escobar, con 60 justos, aprueba;
- un alumno que no tiene un ejercicio entre sus notas sacó 0 en él, y **cuenta** para el promedio:
  el promedio del e3 es la suma de los puntos dividida por los cinco alumnos, no por los cuatro que
  lo tienen;
- «el más difícil» es el de menor promedio **relativo a su máximo**, porque los ejercicios valen
  distinto: un promedio de 12 sobre 20 es un 60 %, y uno de 57/5 sobre 30, un 38 %.

**`nota-total` y `planilla`.** La nota total es resumir una columna: los puntos de cada nota,
sumados. La planilla es un `map` sobre los resultados, que arma una fila por alumno. La nota máxima
del examen es la misma para todos, y se calcula una vez, con un `let`, antes de recorrer la lista;
el total de cada alumno se nombra con otro `let`, porque se usa dos veces, en la fila y en la
condición. Para comparar con el 60 % sin fracciones, `aprobado?` compara 10 veces el total con 6
veces el máximo.

**`aprobados`.** Elegir filas, los resultados aprobados, y una columna, el alumno.

**`promedio-del-ejercicio` y una versión que falla.** Los puntos de un alumno en un ejercicio son
los de su nota de ese ejercicio, si la tiene. Elegir las notas de ese código y sumarlas da los
puntos, o 0 si no hay ninguna: la suma de la lista vacía resuelve el caso sin un `if`. La primera
idea, en cambio, se queda solo con los alumnos que tienen el ejercicio:

```scheme sin-ejecutar
(define (promedio-del-ejercicio codigo resultados)
  (let ((con-nota (filtrar (lambda (r) (alguno? (lambda (n) (eq? (nota-ejercicio n) codigo))
                                                (resultado-notas r)))
                           resultados)))
    (/ (plegar-derecha + 0 (map (lambda (r) (puntos-en codigo r)) con-nota))
       (length con-nota))))
```

Con el e3 da 57/4 en lugar de 57/5, porque benitez no aparece en la cuenta, y con un ejercicio que
nadie tiene divide por cero. Un 0 que no se escribe sigue siendo un 0.

**`ejercicio-mas-dificil`.** Es el menor de los ejercicios según la parte de su máximo que se sacó
en promedio, un plegado como `el-mayor-segun` del ejercicio 8-2-01, con `<` en lugar de `>`. La
parte se calcula con una `lambda` nombrada por `let`, para no escribirla dos veces. En junio, el
promedio sin dividir por el máximo también daría el e3; Verificar prueba un examen en el que las
dos lecturas no coinciden.

::: solucion 8-2-02
:::

**Lo que Verificar no ve.** Si las funciones usan `filtrar`, `map` y plegados o recursión, y si la
nota máxima se calcula una sola vez o una vez por alumno.

**Otras soluciones.** Los aprobados como una consulta sobre la planilla: elegir las filas cuya
condición es `aprobado` y la columna del alumno. La fila de la planilla también es un registro, y
para leerla sin `car` ni `caddr` se le escriben sus selectores, aunque sea una lista armada por otra
función.

::: solucion 8-2-02 desde-la-planilla
:::

Los puntos de un ejercicio con `assq`, de la sección 1.6, que busca en una lista de pares el que
empieza con la clave: cada nota es `(ejercicio puntos)`, una lista cuyo primer elemento es el
código. Es más corto, pero depende de la representación de la nota, que la barrera escondía: si la
nota cambiara de orden, `assq` dejaría de encontrarla.

::: solucion 8-2-02 con-assq
:::

**Referencias.** La planilla es el ejercicio 4 del parcial de la cátedra del segundo cuatrimestre de
2022; su ítem a, la nota máxima, es el ejercicio 3-4-11, y su ítem d, `filtraPlanilla`, una función
que devuelve una consulta, vuelve en la sección 8.3.

## Ejercicio 8-2-03 — Viajes en avión {#ejercicio-8-2-03}

**Ejemplos primero.** Con los pasajeros de marzo:

| Pasajero | `minutos-volados` | `tramos-por-tierra` |
|---|---|---|
| Lucía | `375` | `()` |
| Tomás | `290` | `((salta jujuy))` |
| Marina | `450` | `((ushuaia calafate))` |
| Joaquín | `0` | `()` |

`(paso-por? 'jujuy (pasajero-itinerario (cadr pasajeros-de-marzo)))` es `#t`: Tomás llegó a jujuy por
tierra, pero de ahí salió su segundo vuelo.

**`minutos-volados`, de las dos maneras.** La duración de un vuelo es la llegada menos la salida, y
conviene escribirla una vez, en una auxiliar, `duracion`. Con recursión es el molde «acumular»: la
lista vacía da 0, y si no, la duración del primero más los minutos del resto. Con un plegado, la
columna de las duraciones, sumada: `(plegar-derecha + 0 (map duracion itinerario))`. Las dos dan lo
mismo, y Verificar las prueba con los mismos itinerarios.

**`pares-consecutivos` y una versión que falla.** Es la del ejemplo 7-2-recorridos, del proyecto del
capítulo 7, que no hace falta conocer. Hay que tener cuidado con el final:

```scheme sin-ejecutar
(define (pares-consecutivos l)
  (if (null? l)
      '()
      (cons (list (car l) (cadr l))
            (pares-consecutivos (cdr l)))))
```

Con `(a b c)`, arma `(a b)`, `(b c)`, y sigue con `(c)`, que no está vacía: `(cadr '(c))` es un
error. Una lista de un solo elemento no tiene pares, y el caso base tiene que cubrirla, con
`(or (null? l) (null? (cdr l)))`.

**`tramos-por-tierra`: preparar una lista que sí sea un molde.** La pregunta «¿el destino de este
vuelo es el origen del siguiente?» habla de dos vuelos, y `filtrar` le pregunta a uno solo. Por eso
primero se arman los pares de vuelos seguidos; sobre ellos, la consulta es la de siempre: elegir los
pares en los que el destino del primero no es el origen del segundo, y cambiar cada uno por las dos
ciudades.

**`paso-por?`.** «¿Algún vuelo sale de la ciudad o llega a ella?»: un `alguno?` con un `or` en el
criterio. El enunciado dice origen o destino de un vuelo, así que una ciudad por la que el viaje pasó
por tierra sin tomar un vuelo no cuenta.

**`nombres-que-cumplen-todos`.** Un pasajero sirve si **todos** los criterios lo aceptan: `todos?`
recorre la lista de criterios, y la pregunta que le hace a cada uno es aplicarlo al pasajero,
`(lambda (c) (c p))`. Es una lista de funciones, y cada elemento se usa llamándolo. Con la lista
vacía, `todos?` da `#t`, así que todos los pasajeros sirven: ninguna condición deja a nadie fuera.
Con eso, la función es `nombres-que-cumplen` con un criterio armado en el momento.

::: solucion 8-2-03
:::

**Lo que Verificar no ve.** Si `minutos-volados` usa recursión y `minutos-volados-con-plegado` un
plegado, como pide el enunciado: las pruebas solo comparan los minutos.

**Otras soluciones.** Los tramos por tierra sin la lista de pares: la recursión mira los dos primeros
vuelos y sigue desde el segundo. Es una sola pasada, pero mezcla en el mismo `cond` el recorrido, la
pregunta y lo que se arma.

::: solucion 8-2-03 sin-pares
:::

La lista de criterios plegada en un solo criterio: el de la lista vacía acepta a todos, y cada
criterio se junta con el del resto con `and`. El plegado devuelve una función, que después recibe
`filtrar`. Juntar criterios así es el tema de la sección 8.3.

::: solucion 8-2-03 un-solo-criterio
:::

**Referencias.** `pares-consecutivos` es la del ejemplo 7-2-recorridos; `todos?`, la de la sección
5.4. Los viajes también se pueden modelar como un grafo, como los mapas de la sección 4.7.
