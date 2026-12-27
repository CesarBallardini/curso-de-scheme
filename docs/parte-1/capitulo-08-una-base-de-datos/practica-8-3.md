# Práctica de la sección 8.3

Ejercicios de la sección «[8.3 Consultas que devuelven consultas](./seccion-8-3.md)» del
[capítulo 8](./index.md). El marcado con ★, «Fábricas de consultas», es la tercera etapa del
proyecto y está en el texto de la sección. Los de esta página repasan las consultas armadas y llevan
las fábricas a otros dominios, ordenados por dificultad: no hacen falta para seguir con el proyecto,
y quedan fuera del tiempo de la semana. Si sobra tiempo, **8-3-04** se hace en unos veinte minutos y
**8-3-02** en unos cuarenta; **8-3-03**, el de un parcial, es el más largo. Las soluciones,
explicadas paso a paso, están en la [página de soluciones](./soluciones-8-3.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae escritas las barreras de sus registros y las funciones de los capítulos anteriores
que hacen falta, marcadas como dadas. Los artículos, los diarios y los jugadores son inventados.

## Dificultad (1)

::: predecir 8-3-04 Predecir consultas armadas
**(1)** Predecir el valor de cada expresión. El contexto trae las barreras, `biblioteca-del-barrio`,
`filtrar`, `todos?` y `componer`, las fábricas `del-genero`, `con-autor`, `publicado-antes-de` y
`o-bien` del ejemplo 8-3-fabricas-de-consultas, y las cinco funciones del ejercicio 8-3-01 en su
solución de referencia; `libros` es la lista de libros de la base. Los libros son estos:

| Código | Título | Autor | Año | Género |
|---|---|---|---|---|
| 101 | El faro de arena | ferreyra | 1987 | novela |
| 102 | Cuentos del río Salado | ibarra | 1979 | cuentos |
| 103 | La casa de los jacarandás | ferreyra | 1995 | novela |
| 104 | Poemas para leer en el colectivo | soria | 2003 | poemas |
| 105 | Historia de un puerto | molina | 1968 | ensayo |
| 106 | Las islas de enfrente | quintana | 2011 | novela |
| 107 | Noches de laguna | ibarra | 1984 | cuentos |
| 108 | El jardín de los números | molina | 1999 | ensayo |

Los préstamos abiertos son, en orden de salida, los de los libros 106, 104 y 102. Un procedimiento se
responde con la palabra `procedimiento`, y un error con la palabra `error`. Las tres últimas filas
piden escribir una expresión que dé lo que se pide.
:::

[Solución del ejercicio 8-3-04](./soluciones-8-3.md#ejercicio-8-3-04)

## Dificultad (2)

::: ejercicio 8-3-02 Artículos y criterios
**(2)** Un artículo de un diario es `(titulo seccion texto)`: el título es una cadena, la sección un
símbolo, y el texto, la lista de sus palabras, cada una un símbolo. El bloque trae la barrera,
`diario-del-lunes` (cinco artículos), `filtrar` y `todos?`, `todos-los-criterios` del ejercicio
8-3-01, y `pertenece?`, `interseccion`, `sin-todos` y `sin-repetidos` de las secciones 3.8 y 3.9.
Escribir:

- tres fábricas de criterios: `de-la-seccion`, los artículos de una sección; `con-la-palabra`, los
  que tienen una palabra en el texto; y `con-mas-palabras-que`, los de más de n palabras;
- `titulos-que-cumplen`, los títulos de los artículos que cumplen un criterio, y
  `titulos-que-cumplen-todos`, los de los que cumplen todos los criterios de una lista, en el orden
  del diario;
- `articulo-sin-palabra`, el mismo artículo sin ninguna aparición de una palabra en su texto;
- `articulo-truncado`, el mismo artículo con solo las primeras n palabras (todas, si tiene menos);
- `plagio?`, si dos artículos tienen al menos n palabras en común, contando cada palabra una sola
  vez aunque se repita.

El lunes, los artículos con la palabra `arroyo` son «Llueve en la costa» y «Sube el arroyo», y los
de cultura que hablan de la costa, solo «Otra feria en la costa», que tiene 11 palabras en común con
«Abre la feria del libro». **Verificar** prueba las funciones con el diario del lunes y con el del
martes, que no se ve: uno de sus artículos tiene el texto vacío.

<small>Fuentes: FRBA08-G5-3. Basado en un ejercicio de las guías de 2008 de Paradigmas de
Programación de la UTN Buenos Aires, con datos propios; el texto es una lista de palabras, no una
cadena, así que quitar una palabra reemplaza a quitar un carácter.</small>
:::

[Solución del ejercicio 8-3-02](./soluciones-8-3.md#ejercicio-8-3-02)

## Dificultad (3)

::: ejercicio 8-3-03 Palos de minigolf
**(3)** En un minigolf, un jugador es `(nombre fuerza precision)` y un tiro es
`(velocidad precision altura)`, todos naturales; un tiro de altura 0 es **rasante**. Un **palo** es
una función del jugador al tiro que sale, y un **obstáculo** es una función del tiro al tiro que
sigue después de superarlo, o al símbolo `detenido` si no lo supera. El bloque trae las barreras,
los jugadores `rocio`, `tomas` y `lia`, dos palos, `putter` y `madera`, un obstáculo,
`tunel-con-rampa`, y `filtrar`, `plegar-izquierda` y `el-mayor-segun` (del ejercicio 8-2-01).
Escribir:

- `hierro`, que recibe n, de 1 a 10, y devuelve un palo: la velocidad del tiro es la fuerza del
  jugador multiplicada por n; su precisión, el cociente entero de la precisión del jugador dividida
  por n; y su altura, n − 3 (0 si n es 3 o menos); y `palos`, la bolsa: el putter, la madera y los
  hierros del 1 al 10, en ese orden;
- `laguna`, que recibe el largo y devuelve un obstáculo: lo supera un tiro de velocidad mayor que 70
  y altura de 1 a 3, que sigue igual pero con la altura dividida por el largo (cociente entero); y
  `hoyo`, un obstáculo que supera un tiro rasante de velocidad de 6 a 25 y precisión de 90 o más, que
  queda quieto en el hoyo: `(0 0 0)`;
- `palos-utiles`, los palos de una lista con los que un jugador supera un obstáculo;
- `tomados-mientras`, los primeros elementos de una lista que cumplen un predicado, hasta el primero
  que no; y `obstaculos-superados`, cuántos obstáculos seguidos supera un tiro desde el primero, si
  cada uno recibe el tiro que dejó el anterior;
- `palo-mas-util`, el palo con el que un jugador supera más obstáculos seguidos de una lista; si hay
  varios, el primero de la lista de palos.

`((hierro 5) tomas)` es `(125 8 2)`, y con Rocío, los palos útiles para el hoyo son el putter y el
hierro 1. Explicar por qué `tomados-mientras` no alcanza, sola, para contar los obstáculos
superados. **Verificar** prueba las funciones con los tres jugadores y con dos más, que no se ven,
sobre varios recorridos; como los palos son funciones, compara los tiros que dan.

<small>Fuentes: FRBA-P2020 Minigolfito. Basado en el parcial «Minigolfito» de Paradigmas de
Programación de la UTN Buenos Aires de 2020, escrito allí en Haskell, con números propios; la parte
de las apuestas no entra.</small>
:::

[Solución del ejercicio 8-3-03](./soluciones-8-3.md#ejercicio-8-3-03)
