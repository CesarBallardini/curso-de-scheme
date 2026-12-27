# Práctica de la sección 8.2

Ejercicios de la sección «[8.2 Consultas con orden superior](./seccion-8-2.md)» del
[capítulo 8](./index.md). El marcado con ★, «Consultas sin recursión», es la segunda etapa del
proyecto y está en el texto de la sección. Los de esta página llevan las mismas consultas a otros
dominios, los de los parciales de la cátedra y de las guías de otra facultad, ordenados por
dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del tiempo de la semana. Si
sobra tiempo, **8-2-02** es el que más enseña, unos cuarenta minutos: tiene la forma del ejercicio 4
de un parcial. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-8-2.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae escritas las barreras de sus registros y las funciones del capítulo 5 que hacen
falta: `filtrar`, `alguno?` y `todos?` de la sección 5.4, y `plegar-derecha` y `plegar-izquierda`
de la 5.6. Los alumnos y los pasajeros son inventados.

## Dificultad (2)

::: ejercicio 8-2-02 Una planilla de notas
**(2)** Un profesor guarda el examen como una lista de ejercicios, cada uno `(codigo tema maximo)`,
con el puntaje máximo que da, y el resultado de cada alumno como `(alumno nota …)`, donde cada nota
es `(ejercicio puntos)`. Un ejercicio en el que el alumno sacó 0 no aparece entre sus notas. El
bloque trae las barreras, `parcial-de-junio` (cuatro ejercicios, 100 puntos), `notas-de-junio`
(cinco alumnos) y `nota-maxima`, la del ejercicio 3-4-11 escrita con un plegado. Escribir, con
`filtrar`, `map` y los plegados:

- `nota-total`, los puntos de un alumno, sumados;
- `planilla`, que recibe el examen y los resultados, y devuelve una fila `(alumno total condicion)`
  por alumno, en el orden de la lista; la condición es `aprobado` si el total es al menos el 60 % de
  la nota máxima, y `no-aprobado` si no;
- `aprobados`, los alumnos aprobados, en el orden de la lista;
- `promedio-del-ejercicio`, que recibe el código de un ejercicio y los resultados, y devuelve el
  promedio exacto de los puntos de todos los alumnos en ese ejercicio, contando 0 a quien no lo
  tiene; `#f` si no hay resultados;
- `ejercicio-mas-dificil`, el código del ejercicio cuyo promedio es la **menor parte de su
  máximo**; si hay varios, el primero del examen. Se supone que el examen y los resultados no están
  vacíos.

En junio, `(car (planilla parcial-de-junio notas-de-junio))` es `(acosta 65 aprobado)`, y escobar,
con 60 justos, también aprueba. **Verificar** prueba las cinco con junio y con otro examen, de otro
máximo, con un alumno sin notas y un empate en el más difícil.

<small>Fuentes: FRSF-parcial-2C2022-ej4. Basado en la planilla del ejercicio 4 del parcial de
Paradigmas de Programación de la UTN Santa Fe del segundo cuatrimestre de 2022, con datos
propios; la nota máxima es el ejercicio 3-4-11.</small>
:::

[Solución del ejercicio 8-2-02](./soluciones-8-2.md#ejercicio-8-2-02)

## Dificultad (3)

::: ejercicio 8-2-03 Viajes en avión
**(3)** Un vuelo es `(origen destino salida llegada)`, con las ciudades como símbolos y las horas
como minutos contados desde el comienzo del viaje, y un pasajero es `(nombre itinerario)`, con sus
vuelos en el orden en que los tomó. El bloque trae las barreras y `pasajeros-de-marzo`. Escribir:

- `minutos-volados`, los minutos que un itinerario pasa en el aire, **con recursión**, y
  `minutos-volados-con-plegado`, lo mismo **con un plegado** y sin recursión;
- `pares-consecutivos`, cada elemento de una lista con el siguiente: `(pares-consecutivos '(a b c))`
  es `((a b) (b c))`;
- `tramos-por-tierra`, un par `(desde hasta)` por cada vez que el destino de un vuelo no es el
  origen del siguiente, en orden: el viaje siguió por tierra entre esas dos ciudades;
- `paso-por?`, si una ciudad es el origen o el destino de algún vuelo de un itinerario;
- `nombres-que-cumplen`, los nombres de los pasajeros que cumplen un criterio, y
  `nombres-que-cumplen-todos`, los de los que cumplen todos los criterios de una lista, en el orden
  de la lista de pasajeros.

Tomás voló de buenos-aires a salta y volvió desde jujuy: `tramos-por-tierra` de su itinerario es
`((salta jujuy))`. Con una lista vacía de criterios, `nombres-que-cumplen-todos` da los nombres de
todos los pasajeros: ninguna condición excluye a nadie. **Verificar** prueba las funciones con los
pasajeros de marzo y con los de abril, que no se ven: uno con un solo vuelo, uno con dos tramos por
tierra y uno que va y vuelve varias veces.

<small>Fuentes: FRBA08-G5-2. Basado en un ejercicio de las guías de 2008 de Paradigmas de
Programación de la UTN Buenos Aires, con datos propios; aquí los viajes son registros, y también se
podrían modelar como un grafo.</small>
:::

[Solución del ejercicio 8-2-03](./soluciones-8-2.md#ejercicio-8-2-03)
