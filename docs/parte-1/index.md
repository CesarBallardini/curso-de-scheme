# Parte I — Programación funcional pura

La Parte I presenta el núcleo del paradigma funcional: funciones puras, transparencia referencial,
recursión, funciones de orden superior, datos representados con listas, evaluación diferida,
cálculo lambda y demostraciones por inducción. Ocupa seis semanas, con un capítulo por semana.
Los capítulos 7 a 10 son cuatro proyectos integradores: se elige uno, que empieza en la semana 5.

| Capítulo | Tema | Estado |
|---|---|---|
| [1](./capitulo-01-arranque-rapido/) | Arranque rápido | Escrito |
| [2](./capitulo-02-funciones-y-transparencia-referencial/) | Funciones y transparencia referencial | Escrito |
| [3](./capitulo-03-secuencias-conjuntos-y-funciones-finitas/) | Secuencias, conjuntos y funciones finitas | Escrito |
| [4](./capitulo-04-arboles-y-grafos/) | Árboles y grafos | Escrito |
| [5](./capitulo-05-funciones-de-orden-superior/) | Funciones de orden superior | Escrito |
| [6](./capitulo-06-evaluacion-diferida-y-calculo-lambda/) | Evaluación diferida y cálculo lambda | Escrito |
| [7](./capitulo-07-rutas-en-un-mapa/) | Proyecto: rutas en un mapa | Escrito |
| [8](./capitulo-08-una-base-de-datos/) | Proyecto: una base de datos | Escrito |
| [9](./capitulo-09-un-reductor-del-calculo-lambda/) | Proyecto: un reductor del cálculo lambda | En preparación: secciones 9.1 a 9.3 |
| 10 | Proyecto: un evaluador de expresiones | Pendiente |

## Reglas de la Parte I

- Se usa solo Scheme R5RS, más la biblioteca del curso: `probar`, `probar-aprox`, `probar-error`,
  `sort` y `aleatorio`.
- No hay efectos laterales: ni `begin`, ni `display`, ni entrada y salida, ni procedimientos cuyo
  nombre termina en `!`.
- El cuerpo de un `lambda`, de un `define`, de un `let` o de una cláusula de `cond` o `case` tiene
  una sola expresión, después de sus definiciones internas.
- `when` y `unless` no son R5RS: en su lugar se usan `if` y `cond`.
