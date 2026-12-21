---
search: false
---

# Soluciones de la sección 8.5

Soluciones de los ejercicios de la sección «[8.5 Resúmenes y agrupamientos](./seccion-8-5.md)» del
[capítulo 8](./index.md): el ★ del texto y los de su [práctica](./practica-8-5.md), en el orden de
la práctica. Las bibliotecas, los equipos, los ciclistas, los jugadores y los autos son inventados.

## Ejercicio 8-5-01 — El informe del mes {#ejercicio-8-5-01}

**Ejemplos primero.** Con `prestamos` los préstamos del barrio y `libros` sus libros:

| Llamada | Valor |
|---|---|
| `(conteo-por prestamo-numero prestamos)` | `((2 . 4) (1 . 4) (3 . 2))`, en algún orden |
| `(conteo-por prestamo-numero '())` | `()` |
| `(ranking-de-socios prestamos)` | `((1 . 4) (2 . 4) (3 . 2))` |
| `(libros-nunca-prestados libros prestamos)` | `(108)` |
| `(libros-nunca-prestados libros '())` | `(101 102 103 104 105 106 107 108)` |
| `(vencidos 7 60 prestamos)` | `((106 3 41 #f) (104 1 52 #f))` |
| `(vencidos 1000 60 prestamos)` | `()` |

**`conteo-por`, en cuatro pasos.** El ejemplo: con los préstamos `(104 1 52 #f)`, `(107 2 55 63)` y
`(102 2 60 #f)`, la cuenta por socio es `((2 . 2) (1 . 1))`. La estructura: una lista, con el caso
vacío y el caso de un primero y un resto, y el resultado es una tabla de 3.9. El resultado sobre el
resto: sin el primer préstamo, la cuenta es `((2 . 2))`. Combinar: el primero es del socio 1, que
no está en la tabla del resto, y entra con cuenta 1; si estuviera, su cuenta subiría en uno. Es
`anotada`, del ejemplo 3-9-frecuencias, con la clave sacada del registro: `valor-de` con 0 por
omisión y `sobrescrita`. Un primer intento agrega el par sin mirar la tabla:

```scheme sin-ejecutar
(define (conteo-por clave-de registros)
  (plegar-derecha (lambda (r tabla) (cons (cons (clave-de r) 1) tabla))
                  '()
                  registros))
```

Con los tres préstamos da `((1 . 1) (2 . 1) (2 . 1))`: el socio 2 aparece dos veces, cada vez con
cuenta 1. La tabla tiene que tener un solo par por clave, y para eso hay que buscar la cuenta que ya
tiene y reemplazarla:

```scheme sin-ejecutar
(define (conteo-por clave-de registros)
  (plegar-derecha
   (lambda (r tabla)
     (let ((clave (clave-de r)))
       (sobrescrita clave (+ 1 (valor-de clave tabla 0)) tabla)))
   '()
   registros))
```

**`ranking-de-socios`: contar y ordenar.** El conteo por `prestamo-numero` da los pares, y `sort`
los ordena. Con un comparador que solo mira la cantidad, `(lambda (a b) (> (cdr a) (cdr b)))`, el
barrio da `((2 . 4) (1 . 4) (3 . 2))`: el socio 2 queda antes que el 1 porque así estaban en el
conteo, y el enunciado pide el número menor primero. El comparador tiene que preguntar por el número
cuando las cantidades son iguales; es `antes-en-el-ranking?`, de la sección.

**`libros-nunca-prestados`: elegir filas y una columna.** Un libro no salió nunca si ningún préstamo
tiene su código: `alguno?` lo pregunta, y `not` lo da vuelta. `filtrar` elige esos libros, en su
orden, y `map libro-codigo` deja los códigos.

**`vencidos`: dos condiciones.** El préstamo está abierto, y los días desde que salió, `(- hoy
(prestamo-salida p))`, son más que el plazo. Con `>=` en lugar de `>`, un préstamo que salió hace
justo el plazo vencería: con un plazo de 19 días, el día 60, el del libro 106, que salió el día 41,
saldría vencido, y el enunciado dice «hace más de ese plazo».

**`informe-del-mes`: las cuatro piezas.** Los préstamos del período se eligen una vez, con un `let`, y
las tres primeras partes se calculan sobre ellos. El conteo por género necesita el género del libro
de cada préstamo, que se busca con `libro-de-codigo`, como `del-libro-prestado` del ejemplo. Un
primer intento calcula también los vencidos sobre los préstamos del período:

```scheme sin-ejecutar
(vencidos plazo hasta del-periodo)
```

En el informe de los días 61 a 90 de la base del barrio no salió ningún préstamo, y esa versión no
da ningún vencido; pero los préstamos de los libros 106, 104 y 102 siguen abiertos el día 90, y
salieron hace más de 14 días. El enunciado pide los vencidos de toda la base: un préstamo que salió
antes del período y no volvió también está vencido.

::: solucion 8-5-01
:::

**Lo que Verificar no ve.** El orden de los pares del conteo: las pruebas lo comparan como
conjunto, en `conteo-por` y en la primera parte del informe. Tampoco ve si el conteo se arma con un
plegado propio o con los grupos del ejemplo.

**Otras soluciones.** Contar es agrupar y cambiar cada grupo por su largo: `conteo-por` en una línea,
con `agrupados-por` y `resumen-por-grupo`. Con el conteo por código, `libros-nunca-prestados`
pregunta si la cuenta de cada libro es 0, en lugar de recorrer los préstamos para cada libro.

::: solucion 8-5-01 con-grupos
:::

El ranking con dos ordenamientos: primero por número y después por cantidad. Como `sort` es estable,
el segundo ordenamiento no cambia el orden de dos socios con la misma cantidad, que el primero ya
dejó por número. Es la manera de ordenar por varias columnas con un `sort` estable: de la columna
menos importante a la más importante.

::: solucion 8-5-01 dos-ordenamientos
:::

**Referencias.** La tabla de frecuencias y las tablas de pares son de la sección 3.9; `filtrar` y
`alguno?`, de la 5.4; los plegados, de la 5.6; `sort` con un comparador, de la 5.3. El informe tiene
la forma del ejercicio 4 de los parciales de la UTN Santa Fe.

## Ejercicio 8-5-02 — La tabla de posiciones {#ejercicio-8-5-02}

**Ejemplos primero.** Con `torneo-apertura`:

| Llamada | Valor |
|---|---|
| `(puntos-de 'aguilas torneo-apertura)` | `7` |
| `(puntos-de 'lobos torneo-apertura)` | `0`: no jugó |
| `(partidos-ganados 'aguilas torneo-apertura)` | `(1 10)` |
| `(tabla-de-posiciones torneo-apertura)` | `((yaguaretes 8 3) (halcones 7 3) (aguilas 7 2) (pumas 5 0) (teros 5 0) (zorros 0 -8))` |
| `(mas-partidos-sin-perder torneo-apertura)` | `yaguaretes` |
| `(invictos torneo-apertura)` | `(yaguaretes)` |

**Un partido, dos resultados.** Todas las preguntas miran un partido desde cada uno de sus dos
equipos: cuántos puntos le dejó y con qué diferencia de goles. Conviene escribir eso una vez, como un
registro propio, el **resultado** `(equipo puntos diferencia)`, con su barrera. `resultados` da los dos
de un partido, y `todos-los-resultados`, los de todo el torneo, dos por partido. Así cada pregunta
pasa a ser sobre una sola lista, sin preguntar en cada lugar si el equipo era local o visitante.

**`puntos-de` y `partidos-ganados`.** Los puntos de un equipo son la suma de los puntos de sus
resultados. Los partidos ganados son los que tienen, para ese equipo, un resultado de 3 puntos. Un
primer intento los devuelve en el orden de la lista: `(10 1)` para las águilas, porque el partido 10
está escrito antes. El enunciado los pide del primero que se jugó al último, así que se ordenan por
`partido-dia` antes de quedarse con los números.

**La tabla, plegando.** Es un resumen por equipo, como los de la sección, pero de dos números a la
vez: el plegado lleva una tabla de 3.9 que va de cada equipo al par `(puntos . diferencia)`, y cada
resultado suma sus dos números a los de su equipo. Después cada par se vuelve una fila, que tiene la
forma de un resultado, y se ordena. El comparador tiene tres niveles: si los puntos son distintos,
deciden ellos; si no, la diferencia; si tampoco, el nombre. Con un `cond`, cada nivel se lee en una
línea.

**Los otros dos.** `mas-partidos-sin-perder` cuenta, por equipo, los resultados que no valen 0, con
`conteo-por`, y se queda con el primero del ranking, con `antes-por-cantidad?`, o `#f` si no hay
ninguno. `invictos` elige los equipos con `todos?`: para cada equipo, todos sus resultados valen más
que 0. La lista de los equipos, sin repetir, son las claves de un conteo por equipo.

::: solucion 8-5-02
:::

**Ambigüedades.** Un equipo que solo empató es invicto: no perdió ninguno, aunque no ganó. Un equipo
que no está en la lista no está en la tabla ni entre los invictos, y sus puntos son 0.

**Lo que Verificar no ve.** Si la tabla sale de un plegado o de una pasada por equipo, que es la
otra solución.

**Otras soluciones.** Una fila por equipo, con `puntos-de` y una `diferencia-de` igual: más corta de
pensar, pero recorre todos los partidos dos veces por equipo, una para los puntos y otra para la
diferencia, donde el plegado los recorre una vez.

::: solucion 8-5-02 equipo-por-equipo
:::

**Referencias.** El recuperatorio de Paradigmas de Programación de la UTN Santa Fe (2022) procesa
los partidos de un torneo de rugby: los partidos ganados por un equipo ordenados por fecha, los
jugadores de un partido y el jugador que ganó todos los que jugó. Aquí el deporte, los datos y la
tabla de posiciones son propios, y las preguntas sobre jugadores no entran.

## Ejercicio 8-5-03 — Una carrera por tramos {#ejercicio-8-5-03}

**Ejemplos primero.** Con `ciclistas-del-litoral` y `vuelta-del-litoral`:

| Llamada | Valor |
|---|---|
| `((mejor-segun <) '(5 3 8 3))` | `3` |
| `(tiempo-en-etapa (car ciclistas-del-litoral) (cadr vuelta-del-litoral))` | `156` |
| `(map (lambda (c) (tiempo-total c vuelta-del-litoral)) ciclistas-del-litoral)` | `(451 430 512 445 488)` |
| `(podio vuelta-del-litoral ciclistas-del-litoral)` | `(benitez duarte acuna)` |
| `(map (lambda (e) (ganador-de-etapa e ciclistas-del-litoral)) vuelta-del-litoral)` | `(cabral acuna acuna benitez)` |
| `(estadisticas vuelta-del-litoral ciclistas-del-litoral)` | `(430 512 82)` |
| `(ciclista-ideal ciclistas-del-litoral)` | `(ideal 44 61 9)` |

**`mejor-segun`, una función que devuelve una función.** **Verificar** pregunta primero si
`(mejor-segun <)` es un procedimiento, y después lo aplica a listas. El cuerpo es una `lambda` que
recibe la lista. Adentro, un plegado a izquierda lleva el mejor hasta ahora: empieza con el primero
y lo cambia por un elemento solo si ese elemento es **mejor**. Un empate no lo cambia, y por eso el
primero de los empatados gana. Con recursión, un primer intento pregunta si el primero es mejor que
el mejor del resto:

```scheme sin-ejecutar
(if (mejor? (car lista) del-resto) (car lista) del-resto)
```

Con `'("sol" "luna" "mar" "nube")` y «más largo», da `"nube"`: `"luna"` y `"nube"` empatan, y el
empate se lo lleva el del resto, el último. La pregunta tiene que ser la otra: el del resto gana solo
si es mejor que el primero. Es la alternativa `con-recursion`.

**Los tiempos.** `tiempo-en-etapa` es la fórmula del enunciado, con `quotient` para las dos
divisiones enteras. `tiempo-total` suma los tiempos de todas las etapas.

**El podio.** Ordenar los ciclistas por tiempo total, con el nombre como desempate, y tomar los tres
primeros con `primeros`, del ejercicio 3-2-08, que no falla si hay menos de tres.

**El ganador y el que ganó más.** `ganador-de-etapa` es `mejor-segun` con un comparador que mira el
tiempo en esa etapa. `mas-etapas-ganadas` arma la lista de los ganadores, uno por etapa, la cuenta
con `conteo-por` y se queda con el primero del ranking: el conteo es de nombres, y la clave de cada
nombre es el nombre mismo.

**Las otras cuatro.** `dentro-del-tiempo` elige y proyecta, como en la sección 8.2. `estadisticas`
saca el menor y el mayor de los tiempos totales con `mejor-segun`, con `<` y con `>`.
`carrera-pareja?` ordena los tiempos y compara cada uno con el siguiente; «a lo sumo un 10 % más»
se escribe `(<= (* 10 b) (* 11 a))`, sin dividir, para que todo siga siendo entero y exacto.
`ciclista-ideal` arma un ciclista nuevo con el mejor de cada atributo, otra vez con `mejor-segun`.

::: solucion 8-5-03
:::

**Lo que Verificar no ve.** Si `ganador-de-etapa` usa `mejor-segun`, como pide el enunciado: solo ve
que el ganador sea el correcto, y que con un empate sea el primero.

**Otras soluciones.** `mejor-segun` con recursión, con la pregunta en el orden que deja ganar al
primero de los empatados:

::: solucion 8-5-03 con-recursion
:::

Y las estadísticas con los tiempos ordenados: el mejor es el primero y el peor, el último. Ordenar
cuesta más que recorrer la lista dos veces, pero la lista ordenada es la misma que necesita
`carrera-pareja?`.

::: solucion 8-5-03 tiempos-ordenados
:::

**Referencias.** La guía de la carrera de chocobos de la cátedra de la UTN Buenos Aires, en Mumuki,
tiene estas preguntas en Haskell, con jinetes, chocobos y tramos, y sus funciones «mayor según» y
«menor según» escritas sin nombrar la lista (estilo sin puntos). Aquí el dominio, la fórmula y los
datos son propios.

## Ejercicio 8-5-04 — Un parcial integrador {#ejercicio-8-5-04}

**Ejemplos primero.** Con los datos del bloque:

| Llamada | Valor |
|---|---|
| `(puntos-del-jugador 'gomez puntajes-de-la-liga)` | `18` |
| `(equipo-valido? '(bravo diaz gomez juncos) 25 jugadores-de-la-liga)` | `#t` |
| `(equipo-valido? '(arce cano farias iriarte) 40 jugadores-de-la-liga)` | `#f`: cuatro de rojos |
| `(ranking-del-puesto 'volante jugadores-de-la-liga puntajes-de-la-liga)` | `(moyano gomez farias heredia)` |
| `(mejor-fecha '(bravo diaz gomez juncos) puntajes-de-la-liga)` | `2` |
| `((turbo 10) (crea-auto 'rayo 120 30))` | `(rayo 130 20)` |
| `(con-trucos (list (turbo 10) pinchadura) (crea-auto 'rayo 120 30))` | `(rayo 65 20)` |
| `(llegada 200 autos-de-la-carrera)` | `(rayo trueno centella brisa)` |

**La liga.** `puntos-del-jugador` elige los puntajes del jugador y suma sus puntos. `equipo-valido?`
son tres condiciones juntadas con `and`, cada una con una herramienta de la etapa:

- sin repetidos: el conteo de los nombres, con la clave igual al nombre, tiene tantos pares como
  nombres hay;
- el presupuesto: la suma de los precios de los jugadores del equipo, que se buscan por nombre;
- los clubes: el conteo por club de esos jugadores, y `todos?` pregunta que ninguna cuenta pase de 3.

`ranking-del-puesto` elige los jugadores del puesto y los ordena con un comparador de tres niveles,
como la tabla de posiciones de 8-5-02. Volantes con 18 puntos hay tres: moyano, gomez y farias, que
cuestan 5, 6 y 7 millones. `mejor-fecha` es un resumen por fecha: el plegado suma los puntos de los
jugadores del equipo en una tabla de 3.9 que va de la fecha a la suma, y el ranking de esa tabla,
con la fecha menor como desempate, da la respuesta.

**Los autos.** `turbo` y `carga` son fábricas: reciben un número y devuelven una función de un auto a
un auto, que construye el auto nuevo con `crea-auto`, porque cambiar un campo es construir otro
registro (sección 4.1). `con-trucos` es un plegado a izquierda cuyo acumulado es el auto: cada truco
lo recibe y devuelve el siguiente, del primero de la lista al último. Con un plegado a derecha, los
trucos se aplicarían del último al primero, y `(list (turbo 10) pinchadura)` daría `(rayo 70 20)` en
lugar de `(rayo 65 20)`. `llegada` elige los autos que pueden correr y los ordena por velocidad,
con el nombre como desempate. `mejor-truco` aplica cada truco al auto, se queda con los autos que
pueden correr, y elige el más rápido con un plegado que solo cambia de auto ante uno más rápido:
con un empate gana el primero.

::: solucion 8-5-04
:::

**Ambigüedades.** `turbo` con exactamente `n` litros los gasta todos, y el auto queda sin nafta: el
enunciado dice «si no le alcanza», y le alcanza. `equipo-valido?` supone que todos los nombres son de
jugadores de la lista.

**Lo que Verificar no ve.** Si `mejor-fecha` suma por fecha en una sola pasada o en una pasada por
fecha, que es la otra solución.

**Otras soluciones.** Las fechas del equipo, sin repetir y ordenadas, y para cada una sus puntos con
`filtrar`; un plegado a izquierda elige la de más puntos, y con un empate deja la primera.

::: solucion 8-5-04 fecha-por-fecha
:::

**¿Y si la lista es infinita?** Los parciales de esa cátedra terminan con esta pregunta. Si los
trucos fueran un flujo infinito, de los de la sección 6.3, `con-trucos` no terminaría: tiene que
usarlos todos antes de devolver el auto. `mejor-truco` tampoco: para saber cuál es el mejor tiene que
mirarlos todos. En cambio, «el primer truco que deja correr al auto» sí termina, si hay alguno, porque
se detiene al encontrarlo; si no hay ninguno, sigue buscando para siempre. Es la pregunta de la
sección 8.6, con los pedidos de préstamo que no se terminan.

**Referencias.** Los parciales integradores de Paradigmas de Programación de la UTN Buenos Aires
están escritos en Haskell, y simulan cada cambio devolviendo una copia del registro. Uno de 2025 arma
equipos de una liga de fantasía, y uno de 2021, carreras de autos con trucos. Aquí los dominios, los
enunciados y los datos son propios.
