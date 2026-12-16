# Banco de ejercicios: Russell y Norvig, *Artificial Intelligence: A Modern Approach*

Un solo ítem, por pedido del autor (15/12/2026): el mapa de carreteras de Rumania del capítulo 3
de Stuart Russell y Peter Norvig, *Artificial Intelligence: A Modern Approach* (AIMA, 4.ª ed.,
Pearson, 2020), que el proyecto del capítulo 7 usa como mapa en todos sus ejemplos y ejercicios.
El libro no se relevó entero: no es fuente de la Parte I fuera de este dato.

**Los datos salen de aima-python**, el código de los autores y colaboradores del libro
(<https://github.com/aimacode/aima-python>, licencia MIT, «Copyright (c) 2016 aima-python
contributors»): `romania_map` en `aima/search.py` (leído en el commit `f2b817e`, líneas
1867–1893), con las 20 ciudades, las distancias en km de sus 23 rutas, posiciones aproximadas para
dibujarlo y las distancias en línea recta a Bucarest de la fig. 3.16 del libro
(`straight_line_distances`).

**Una excepción deliberada a la regla de los datos nuevos** (`plan/parte-1.md`, «Licencia»): el
mapa es un dato fáctico, viene de una fuente MIT y se copia tal cual, para que el estudiante pueda
compararlo con el libro; cada página que lo usa acredita AIMA y aima-python. Lo que el curso agrega
encima (los kilómetros de tierra de cada ruta, que AIMA no trae) es dato propio y el texto lo dice.

Convenciones: las del resto de los bancos. La descripción es redacción propia; las ciudades se
escriben como símbolos en minúscula y kebab-case con los nombres de AIMA (`arad`,
`rimnicu-vilcea`, `bucharest`); la ubicación sigue [parte-1.md](../parte-1.md) (`I 7` es el
proyecto «Rutas en un mapa»).

| id | resumen | concepto | tipo | dif. | adaptación | solución | duplicado de | ubicación | página |
|---|---|---|---|---|---|---|---|---|---|
| AIMA-3-rumania | El mapa de carreteras de Rumania con el que el capítulo 3 plantea el problema de ir de Arad a Bucarest: 20 ciudades (`arad`, `zerind`, `oradea`, `sibiu`, `timisoara`, `lugoj`, `mehadia`, `drobeta`, `craiova`, `rimnicu-vilcea`, `pitesti`, `fagaras`, `bucharest`, `giurgiu`, `urziceni`, `hirsova`, `eforie`, `vaslui`, `iasi`, `neamt`) y 23 rutas con su largo en km; las distancias en línea recta a Bucarest, la heurística de la búsqueda informada | grafo con pesos; búsqueda de caminos | dato (mapa) | 1 | puro; los datos de `romania_map` de aima-python (MIT) tal cual, como tabla de adyacencia de 3.9; el curso agrega los km de tierra de cada ruta; las distancias en línea recta solo como dato de la práctica 7-4-04, sin A* | — (es un dato) | afín a `FRSF-guia2-ej33` (la ruta con tope de tierra, que lo usa) | I 7 | cap. 3, figs. 3.1 y 3.16 |
