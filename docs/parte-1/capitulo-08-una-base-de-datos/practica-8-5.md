# Práctica de la sección 8.5

Ejercicios de la sección «[8.5 Resúmenes y agrupamientos](./seccion-8-5.md)» del
[capítulo 8](./index.md). El marcado con ★, «El informe del mes», es la quinta etapa del proyecto y
está en el texto de la sección. Los de esta página llevan los resúmenes a otros dominios, ordenados
por dificultad: no hacen falta para seguir con el proyecto, y quedan fuera del tiempo de la semana.
Si sobra tiempo, **8-5-02** se hace en unos cuarenta minutos; **8-5-03** y **8-5-04** tienen el
tamaño de un ejercicio de parcial, una hora o más cada uno. Las soluciones, explicadas paso a paso,
están en la [página de soluciones](./soluciones-8-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae escritas las barreras de sus registros, sus datos y las funciones de los capítulos
anteriores que hacen falta, marcadas como dadas, entre ellas `conteo-por`, de la etapa. Los
equipos, los ciclistas, los jugadores, los autos y todos sus números son inventados.

## Dificultad (2)

::: ejercicio 8-5-02 La tabla de posiciones
**(2)** Una liga de barrio guarda cada partido como un registro con su número, el día del año en que
se jugó, el equipo local y sus goles, y el visitante y los suyos. Un partido ganado da 3 puntos; un
empate, 1, y uno perdido, 0. La diferencia de goles de un equipo es la suma, en sus partidos, de los
goles que hizo menos los que le hicieron. El bloque trae la barrera del partido, el torneo apertura,
`filtrar`, `alguno?`, `todos?`, `plegar-derecha`, `valor-de`, `sobrescrita`, `conteo-por` y
`antes-por-cantidad?`. Escribir:

- `puntos-de`, los puntos de un equipo en una lista de partidos (0 si no jugó ninguno);
- `partidos-ganados`, los números de los partidos que ganó un equipo, del que se jugó primero al
  último (ningún equipo juega dos partidos el mismo día);
- `tabla-de-posiciones`, una fila `(equipo puntos diferencia)` por cada equipo que jugó, de más
  puntos a menos; con los mismos puntos, la mayor diferencia de goles primero, y con la misma
  diferencia, en orden alfabético;
- `mas-partidos-sin-perder`, el equipo que ganó o empató más partidos; con un empate, el primero en
  orden alfabético, y `#f` si la lista no tiene partidos;
- `invictos`, los equipos que no perdieron ningún partido, en orden alfabético.

En el apertura, las águilas ganaron los partidos 1 y 10, y suman 7 puntos, como los halcones; los
halcones van antes en la tabla por la diferencia de goles. Pumas y teros empatan en puntos y en
diferencia, y van por su nombre. **Verificar** prueba también con un torneo que no se ve.

<small>Fuentes: FRSF-recup-2C2022-ej4. Basado en el ejercicio 4 del recuperatorio de Paradigmas de
Programación de la UTN Santa Fe (2022), que procesa los partidos de un torneo de rugby: los partidos
ganados por un equipo ordenados por fecha y el jugador que ganó todos los que jugó. Aquí, con
otro deporte, datos propios y la tabla de posiciones.</small>
:::

[Solución del ejercicio 8-5-02](./soluciones-8-5.md#ejercicio-8-5-02)

## Dificultad (3)

::: ejercicio 8-5-03 Una carrera por tramos
**(3)** Una vuelta ciclística se corre por tramos, que aquí se llaman etapas (las de la carrera, no
las del proyecto), cada una con su nombre, su largo en kilómetros y su desnivel en centenas de
metros de subida. Cada ciclista tiene su nombre, su potencia (los kilómetros por hora que hace en el
llano), su peso y su resistencia en la subida, de 1 a 10. Su tiempo en una etapa, en minutos, es la
suma de dos cocientes enteros, cada uno con el producto calculado antes de dividir: `(quotient (* 60
largo) potencia)` más `(quotient (* desnivel peso) resistencia)`. El bloque trae las barreras, los
ciclistas y las etapas de la vuelta del litoral, `filtrar`, los dos plegados, `primeros` (ejercicio
3-2-08), `valor-de`, `sobrescrita`, `conteo-por` y `antes-por-cantidad?`. Escribir:

- `mejor-segun`, que recibe un comparador `mejor?` (que da `#t` si su primer argumento es mejor que
  el segundo) y devuelve la función que recibe una lista no vacía y da su mejor elemento; con un
  empate, el primero de la lista;
- `tiempo-en-etapa` y `tiempo-total`, el tiempo de un ciclista en una etapa y la suma de sus tiempos
  en una lista de etapas;
- `podio`, los nombres de los tres ciclistas de menor tiempo total, del primero al tercero; con el
  mismo tiempo, en orden alfabético;
- `ganador-de-etapa`, el nombre del ciclista de menor tiempo en una etapa, con `mejor-segun` (con un
  empate, el primero de la lista), y `mas-etapas-ganadas`, el nombre del que ganó más etapas (con un
  empate, en orden alfabético);
- `dentro-del-tiempo`, los nombres de los que terminan la vuelta sin pasar de un tiempo total dado,
  en el orden de la lista;
- `estadisticas`, la lista `(mejor peor diferencia)` de los tiempos totales;
- `carrera-pareja?`, `#t` si, con los tiempos totales de menor a mayor, cada uno es a lo sumo un
  10 % más que el anterior;
- `ciclista-ideal`, el ciclista de nombre `ideal` con la mayor potencia, el menor peso y la mayor
  resistencia de la lista.

En la vuelta del litoral, el podio es `(benitez duarte acuna)`, `acuna` gana dos de las cuatro
etapas, y la carrera es pareja. **Verificar** prueba también con una vuelta que no se ve, con dos
ciclistas iguales.

<small>Fuentes: MK-CH-1..11. Basado en la guía de la carrera de chocobos de la cátedra de
Paradigmas de Programación de la UTN Buenos Aires en Mumuki (mayor y menor según un criterio,
tiempos por tramo, podio, mejor de cada tramo, estadísticas, carrera pareja, el corredor con los
mejores atributos), reescrita con otro dominio, otra fórmula y datos propios.</small>
:::

[Solución del ejercicio 8-5-03](./soluciones-8-5.md#ejercicio-8-5-03)

::: ejercicio 8-5-04 Un parcial integrador
**(3)** Dos parciales con la forma de los de la cátedra de la UTN Buenos Aires, cada uno con un
dominio de registros, consultas de primer orden y de orden superior, y una función que devuelve una
función. El bloque trae las barreras, los datos, `filtrar`, `todos?`, los dos plegados, `valor-de`,
`sobrescrita`, `conteo-por` y `anterior-en-el-alfabeto?`.

**Primera parte: la liga de fantasía.** Cada jugador tiene su nombre, su puesto (`arquero`,
`defensor`, `volante` o `delantero`), su club y su precio en millones; cada puntaje dice cuántos
puntos obtuvo un jugador en una fecha de la liga. Un equipo de fantasía es una lista de nombres de
jugadores. Escribir:

- `puntos-del-jugador`, la suma de los puntos de un jugador en todas las fechas;
- `equipo-valido?`, que es `#t` si un equipo no repite jugadores, no cuesta más que un presupuesto
  y no tiene más de tres jugadores de un mismo club;
- `ranking-del-puesto`, los nombres de los jugadores de un puesto, de más puntos a menos; con los
  mismos puntos, el más barato primero, y con el mismo precio, en orden alfabético;
- `mejor-fecha`, la fecha en la que los jugadores de un equipo sumaron más puntos entre todos (con
  un empate, la primera), o `#f` si ninguno tiene puntajes.

**Segunda parte: la carrera de autos.** Cada auto tiene su nombre, su velocidad y sus litros de
nafta (el combustible). Un truco es una función que recibe un auto y devuelve el auto que queda
después de usarlo; `pinchadura`, que deja la mitad de la velocidad, ya está escrito. Escribir:

- `turbo` y `carga`: `(turbo n)` es el truco que suma `n` a la velocidad y gasta `n` litros, o deja
  el auto igual si no le alcanza la nafta, y `(carga litros)`, el que le agrega esos litros;
- `con-trucos`, el auto después de usar una lista de trucos, del primero al último;
- `puede-correr?`, que es `#t` si el auto tiene nafta para una carrera de un largo dado, a 10
  kilómetros por litro;
- `llegada`, los nombres de los autos que pueden correr una carrera, del más rápido al más lento;
  con la misma velocidad, en orden alfabético;
- `mejor-truco`, el auto que deja el truco de una lista que lo hace más rápido y todavía le permite
  correr la carrera (con un empate, el del primero de esos trucos), o `#f` si ninguno lo deja
  correr.

¿Qué pasa con `con-trucos` si la lista de trucos no se termina nunca? La pregunta, que cierra los
parciales de esa cátedra, se responde en la solución y en la sección 8.6.

<small>Fuentes: FRBA-P (resto). Basado en la forma de los parciales integradores de Paradigmas de
Programación de la UTN Buenos Aires, escritos en Haskell (entre ellos, uno de una liga de fantasía de
2025 y uno de carreras de 2021), con dominios, enunciados y datos propios, en Scheme.</small>
:::

[Solución del ejercicio 8-5-04](./soluciones-8-5.md#ejercicio-8-5-04)
