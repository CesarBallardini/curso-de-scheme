---
prev:
  text: "8.4 Un álgebra relacional"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-4
next:
  text: "8.6 La pregunta sobre una lista infinita"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-6
---

# 8.5 Resúmenes y agrupamientos

Las consultas de las etapas anteriores responden preguntas sobre registros: qué libros escribió un
autor, qué préstamos siguen abiertos, qué títulos se llevó cada socio. Las preguntas de un informe
son de otra clase: **cuántos** préstamos tuvo cada socio, **qué género** se leyó más, **quién**
encabeza la lista. No piden registros, sino un número por grupo de registros: primero se juntan los
préstamos que tienen algo en común, el socio o el género de su libro, y después cada grupo se
**resume** en un valor.

Esta quinta etapa del proyecto escribe esa operación, **agrupar**, como un plegado que va llenando
una tabla de pares de la sección 3.9, y la usa para contar, sumar y promediar por grupo. Después
ordena los resúmenes en un **ranking**, con un desempate fijado de antemano. Por último arma un
informe del mes, con el formato del ejercicio 4 de los parciales de la cátedra: el conteo de un
período, el socio que más libros se llevó, los libros que nadie pidió y los préstamos vencidos.

::: actividad Antes de empezar
Estos son los diez préstamos de la base del barrio, en el orden en que salieron:

| codigo | numero | salida | devolucion |
|---|---|---|---|
| 101 | 1 | 10 | 24 |
| 104 | 2 | 12 | 20 |
| 102 | 3 | 15 | 40 |
| 105 | 1 | 26 | 33 |
| 101 | 2 | 30 | 45 |
| 106 | 3 | 41 | #f |
| 103 | 1 | 44 | 58 |
| 104 | 1 | 52 | #f |
| 107 | 2 | 55 | 63 |
| 102 | 2 | 60 | #f |

1. Con lápiz, contar cuántos préstamos tiene cada socio. ¿Se recorrió la tabla una vez, o una vez por
   socio?
2. ¿Quién va primero en un ranking de socios por cantidad de préstamos? ¿Qué regla hace falta para
   que la respuesta sea una sola?
3. La base tiene ocho libros, del 101 al 108. ¿Cuáles no salieron nunca?

La primera pregunta es la idea de la sección; la segunda, el desempate; la tercera, una de las partes
del informe del mes.
:::

## Agrupar es plegar en una tabla

Quien cuenta con lápiz recorre la tabla una vez y lleva una lista al margen: cada préstamo suma una
marca al socio de su fila, y un socio que no estaba en el margen se agrega con su primera marca. Es
la tabla de frecuencias del ejemplo 3-9-frecuencias: `anotada` suma uno a la cuenta de un elemento
con `valor-de` y `sobrescrita`, y `frecuencias` la aplica a cada elemento de la lista. Agrupar
cambia dos cosas de ese molde:

- **La clave sale de una función.** En `frecuencias`, la clave de cada elemento es el elemento mismo.
  En los préstamos, la clave es el socio, o el género del libro, o el autor: una función que recibe
  el registro y devuelve su clave, el argumento `clave-de`. La misma operación agrupa por cualquier
  cosa.
- **Al margen se anotan los registros, no las marcas.** El valor de cada clave en la tabla es la
  lista de los registros que la tienen, su **grupo**. Contar es, después, cambiar cada grupo por su
  largo; sumar los días de préstamo es cambiarlo por una suma.

El recorrido es un plegado de la sección 5.6: el acumulado es la tabla, que empieza vacía, y cada
paso devuelve la tabla con un registro más, agregado a su grupo. La sección 8.2 agrupó de otra
manera, en `agrupadas-por-album`: primero la lista de los álbumes, sin repetir, y después, para cada
álbum, un `filtrar` sobre todas las pistas. Esa versión recorre la lista una vez por álbum; el
plegado la recorre una vez, y arma los grupos al pasar, como el lápiz.

## Agrupar, contar y ordenar

El ejemplo trae las barreras de la sección 8.1, la base del barrio, `filtrar` y `plegar-derecha` de
las secciones 5.4 y 5.6, `valor-de` y `sobrescrita` de la 3.9 y `libro-de-codigo` del ejemplo
8-1-biblioteca.

::: ejemplo 8-5-agrupar agrupar, contar y ordenar los préstamos
<small>Propio, con el molde de la tabla de frecuencias de la sección 3.9 (véase
3-9-frecuencias) y la clave como parámetro.</small>
:::

- **`agrupados-por`.** Recibe la función que da la clave y la lista de registros, y pliega la lista
  desde la derecha en una tabla de 3.9. Para cada registro `r`, calcula su clave, busca el grupo de
  esa clave con `valor-de` (la lista vacía si todavía no tiene), le agrega `r` delante con `cons` y
  guarda el grupo nuevo con `sobrescrita`. El `let` nombra la clave porque se usa dos veces: para
  buscar el grupo y para guardarlo.
- **La tabla de los grupos.** Cada par de la tabla es `(clave . grupo)`, y como el grupo es una
  lista, Scheme escribe el par como una lista que empieza con la clave: el grupo del socio 1 se ve
  como `(1 (101 1 10 24) (105 1 26 33) …)`. `(map car por-socio)` da las claves, una por socio que
  tiene préstamos; el socio 4 no tiene grupo, y `valor-de` devuelve para él el valor por omisión,
  `()`.
- **Cómo crece la tabla.** `plegar-derecha` aplica la función al último registro primero, con la
  tabla vacía, y al primero al final. Con los tres últimos préstamos:

  | Préstamo | Tabla después |
  |---|---|
  | (al empezar) | `()` |
  | `(102 2 60 #f)` | `((2 (102 2 60 #f)))` |
  | `(107 2 55 63)` | `((2 (107 2 55 63) (102 2 60 #f)))` |
  | `(104 1 52 #f)` | `((2 (107 2 55 63) (102 2 60 #f)) (1 (104 1 52 #f)))` |

  Cada préstamo entra delante de su grupo, y como el plegado empieza por el final, cada grupo queda
  en el orden de la lista. Un socio nuevo entra al final de la tabla, porque `sobrescrita` agrega
  allí una clave que no estaba: por eso la tabla completa empieza con el socio 2, cuyo último
  préstamo es el último de la lista. El orden de los grupos sale de cómo trabaja el plegado, y no
  responde ninguna pregunta: si importa, se ordena después.
- **Una clave que se busca en otra lista.** Un préstamo no tiene género; lo tiene su libro.
  `del-libro-prestado` recibe un selector de libros y una base, y devuelve la función que va de un
  préstamo al dato de su libro: busca el libro por el código con `libro-de-codigo` y le aplica el
  selector. Es una fábrica, como las de la sección 8.3: `(del-libro-prestado libro-genero …)` es la
  clave de los géneros, y `(del-libro-prestado libro-autor …)`, la de los autores.
- **`resumen-por-grupo`.** Recibe una función que resume una lista de registros y la tabla de los
  grupos, y cambia cada grupo por su resumen con `map`: cada par `(clave . grupo)` da el par `(clave
  . resumen)`. Con `length`, el resumen es la cantidad: cuatro préstamos de novelas, tres de libros
  de cuentos, dos de poemas y uno de ensayo.
- **Sumar y promediar.** `dias-de-prestamo` es lo que duró un préstamo cerrado; solo los cerrados
  tienen devolución, así que antes se filtran con `prestamo-cerrado?`. `dias-en-total` suma los días
  de un grupo con `plegar-derecha` y `+`, y `dias-en-promedio` divide esa suma por la cantidad de
  préstamos. Ana Lucero (la socia 1) tuvo tres préstamos cerrados, de 14, 7 y 14 días: 35 en total,
  y un promedio de `35/3`. La división de dos enteros que no da entero es un racional exacto, como
  en la sección 1.2, y Hoot y Racket lo escriben igual.
- **El ranking.** `sort`, de la biblioteca del curso (sección 5.3), ordena la tabla de las cantidades
  con un comparador: `antes-por-cantidad?` pone primero el par de cantidad mayor, y con la misma
  cantidad, el de clave anterior en el alfabeto, como `antes-por-cuenta?` del ejemplo
  3-9-frecuencias. Con los géneros no hay empates, y el desempate no se nota.
- **Los empates.** Con los autores, ferreyra e ibarra tienen tres préstamos cada uno, y molina y
  quintana, uno. Con el desempate, ferreyra va antes que ibarra y molina antes que quintana. Sin él,
  con un comparador que solo mira la cantidad, `sort` deja a los empatados en el orden en que
  estaban en la tabla, porque es estable: ibarra antes que ferreyra, y quintana antes que molina, el
  orden que dejó el plegado.
- **Un resumen es una tabla.** Los pares de un resumen son las filas de una relación de dos
  columnas: `tabla-de-funcion`, del ejemplo de la sección 8.4, lo convierte en una tabla con
  esquema, `((genero cantidad) (novela 4) …)`, a la que se le pueden aplicar las cuatro operaciones
  del álgebra.

Para probar una variante: agrupar los libros (no los préstamos) por autor, con `libro-autor` como
clave, y contar cuántos libros tiene cada uno; y armar el ranking de los socios por días de préstamo
en total, del que más días tuvo libros al que menos.

## Contar, sumar, promediar

Con los grupos armados, cada resumen es una función de una lista de registros a un valor, y
`resumen-por-grupo` la aplica a cada grupo. Los préstamos cerrados del barrio, agrupados por socio,
dan estos tres resúmenes:

| Socio | `length` | `dias-en-total` | `dias-en-promedio` |
|---|---|---|---|
| 1, Ana Lucero | 3 | 35 | 35/3 |
| 2, Bruno Acosta | 3 | 31 | 31/3 |
| 3, Carla Benítez | 1 | 25 | 25 |

Contar es tan común que conviene una función propia, `conteo-por`, que no arma los grupos: suma uno
a la cuenta de cada clave, como `anotada`, y es la primera parte del ejercicio de la etapa. Las dos
maneras dan la misma tabla. La de los grupos sirve para cualquier resumen; la del conteo no guarda
listas que después no se usan.

Un promedio necesita dos números por grupo, la suma y la cantidad. Con los grupos armados, los dos
salen de la misma lista. Sin los grupos, el plegado tiene que llevar los dos a la vez, en un par
`(suma . cantidad)` por clave, como la tabla de posiciones del ejercicio 8-5-02 lleva los puntos y
la diferencia de goles de cada equipo.

## Un ranking con desempate

Un ranking es una tabla de resúmenes ordenada. `sort` la ordena con un comparador `menor?`, que
recibe dos pares y responde si el primero va antes. Si el comparador solo mira la cantidad, dos
pares con la misma cantidad no van ninguno antes del otro, y `sort` los deja en el orden en que los
recibió: en una tabla armada por un plegado, ese orden depende de en qué lugar de la lista estaba el
último registro de cada clave. Es un dato que la pregunta no menciona, y que cambia si los préstamos
se escriben en otro orden.

Por eso un ranking con empates posibles fija el desempate en el enunciado: en la etapa, con la misma
cantidad de préstamos, el socio de número menor va primero. El comparador pregunta primero por la
cantidad, y solo si son iguales, por el número:

```scheme sin-ejecutar
(define (antes-en-el-ranking? a b)
  (or (> (cdr a) (cdr b))
      (and (= (cdr a) (cdr b))
           (< (car a) (car b)))))
```

Así el orden del resultado ya no depende de cómo se armó la tabla, y **Verificar** puede comparar el
ranking tal cual. Los resúmenes que no se ordenan, en cambio, se comparan como conjuntos: un conteo
con los mismos pares en otro orden es el mismo conteo, como en la sección 8.4 una tabla con las
mismas filas en otro orden es la misma tabla.

## Un resumen también es una tabla

Al final del ejemplo, el ranking de los géneros pasa a ser una tabla con esquema de la sección 8.4:

| genero | cantidad |
|---|---|
| novela | 4 |
| cuentos | 3 |
| poemas | 2 |
| ensayo | 1 |

Es el resultado de una consulta de SQL con `GROUP BY`, que agrupa las filas por una columna y
resume cada grupo, aquí con `COUNT`, la cantidad. `ORDER BY` es el `sort`, con el desempate escrito
como segunda columna:

```sql
SELECT genero, COUNT(*) AS cantidad
FROM prestamos, libros
WHERE prestamos.codigo = libros.codigo
GROUP BY genero
ORDER BY cantidad DESC, genero
```

El `FROM` y el `WHERE` son la reunión de la sección 8.4, que agrega a cada préstamo el género de su
libro; en el ejemplo, lo hace `del-libro-prestado`, buscando el libro de cada préstamo.

## La quinta etapa

La etapa arma el informe del mes con el formato del ejercicio 4 de los parciales: cuatro consultas
de resumen, y una función que las junta para un período de días. El bloque trae las barreras, las
dos bases, `filtrar` y `alguno?` de la sección 5.4, `plegar-derecha` de la 5.6, `valor-de` y
`sobrescrita` de la 3.9, `libro-de-codigo` y `prestamo-abierto?` de la 8.1, y `agrupados-por` y
`resumen-por-grupo` del ejemplo. **Verificar** prueba cada función con las tres bases, incluida la
que no se ve, con un período sin préstamos, con un plazo que deja vencidos todos los préstamos
abiertos y con uno que no deja ninguno. El conteo se compara como conjunto; el ranking, en su orden.

::: ejercicio 8-5-01 El informe del mes
★ **(2)** Escribir:

- `conteo-por`, que recibe una función que da la clave de un registro y una lista de registros, y
  devuelve la tabla de pares `(clave . cantidad)`, con un par por cada clave que aparece y la
  cantidad de registros que la tienen, en cualquier orden;
- `ranking-de-socios`, que recibe una lista de préstamos y devuelve los pares
  `(numero . cantidad)`, uno por cada socio que aparece en la lista, de más préstamos a menos; con
  la misma cantidad, el número de socio menor primero;
- `libros-nunca-prestados`, que recibe una lista de libros y una de préstamos, y devuelve los
  códigos de los libros que no aparecen en ningún préstamo, en el orden de la lista de libros;
- `vencidos`, que recibe un plazo en días, el día de hoy y una lista de préstamos, y devuelve los
  préstamos abiertos que salieron hace más de ese plazo, en su orden;
- `informe-del-mes`, que recibe los días `desde` y `hasta` de un período, un plazo y una base, y
  devuelve la lista de cuatro resultados del informe hecho el día `hasta`: el conteo por género de
  los préstamos que salieron en el período (los dos días incluidos), el ranking de los socios en
  esos préstamos, los códigos de los libros que no salieron en el período, y los préstamos de la
  base vencidos el día `hasta` con ese plazo, también los que salieron antes del período.

En la base del barrio, el conteo por socio es `((2 . 4) (1 . 4) (3 . 2))`, en algún orden, y el
ranking, `((1 . 4) (2 . 4) (3 . 2))`: Ana Lucero y Bruno Acosta empatan con cuatro préstamos, y
Ana va primero por su número. El único libro que nunca salió es el 108. Con un plazo de 7 días, el
día 60 están vencidos los préstamos de los libros 106 y 104; el del 102 salió ese mismo día. El
informe de los días 31 a 60 con un plazo de 14 días es:

```scheme sin-ejecutar
(((cuentos . 2) (poemas . 1) (novela . 2))
 ((1 . 2) (2 . 2) (3 . 1))
 (101 105 108)
 ((106 3 41 #f)))
```

<small>Propio, con el formato del ejercicio 4 de los parciales de Paradigmas de Programación
de la UTN Santa Fe.</small>
:::

[Solución del ejercicio 8-5-01](./soluciones-8-5.md#ejercicio-8-5-01)

## Lo que viene

La práctica lleva los resúmenes a otros dominios. Un torneo de fútbol arma su tabla de posiciones
con tres criterios de desempate, sumando por equipo los puntos y la diferencia de goles. Una carrera
de ciclistas por etapas busca el podio, el ganador de cada etapa y el que ganó más, y escribe
`mejor-segun`, una función que recibe un comparador y devuelve la que elige el mejor de una lista.
El último ejercicio son dos parciales enteros, con el formato de los de otra facultad: una liga de
fantasía, con equipos que no pueden tener más de tres jugadores de un club, y una carrera de autos
cuyos trucos son funciones que cambian el auto.

La sección 8.6 cierra el núcleo del proyecto con la pregunta que los parciales de esa otra facultad
dejan para el final: los pedidos de préstamo que siguen llegando, como un flujo de la sección 6.3, y
qué consultas de estas etapas terminan sobre una lista que no se acaba.

Ejercicios de esta sección: [Práctica 8.5](./practica-8-5.md).
