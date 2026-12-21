# Práctica de la sección 8.6

Ejercicios de la sección «[8.6 La pregunta sobre una lista infinita](./seccion-8-6.md)» del
[capítulo 8](./index.md). El marcado con ★, «Consultas sobre un flujo de pedidos», es la sexta
etapa del proyecto y está en el texto de la sección. Los de esta página hacen la misma pregunta en
otros dominios, con la forma de dos parciales: no hacen falta para seguir con el proyecto, y quedan
fuera del tiempo de la semana. Los dos son de dificultad (3) y tienen el tamaño de un ejercicio de
parcial, una hora o más cada uno. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-8-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Cada bloque trae escritas las barreras de sus registros, sus datos, las funciones que cambian un
registro y las de los capítulos anteriores que hacen falta, marcadas como dadas. Los personajes,
las pociones, las mascotas, los juguetes y todos sus números son inventados.

## Dificultad (3)

::: ejercicio 8-6-02 Transformaciones sin fin
**(3)** Los personajes de un juego tienen nombre, energía, fuerza y una lista de habilidades. Una
**poción** es una función de personaje a personaje: devuelve el personaje como lo deja la poción,
sin cambiar el que recibe. El bloque trae cinco: `(energizante n)` y `(fortalecedora n)` suman `n`
a la energía o a la fuerza, `debilitadora` deja la fuerza a la mitad, `(aprendizaje habilidad)`
agrega una habilidad adelante si no la tenía, y `olvido` quita la primera. Trae también el criterio
`(sabe? habilidad)`, `filtrar`, `plegar-izquierda`, los flujos de la sección 6.3 y el cofre de la
alquimista, `(cofre-desde n)`, un flujo que no se acaba: una energizante de `n`, una fortalecedora
de `n`, y el cofre desde `n + 1`. Escribir:

- `con-pociones`, el personaje después de tomar las pociones de una lista, una por una, en su orden;
- `poder`, la energía más la fuerza de un personaje, y `aptos`, los nombres de los personajes de un
  grupo cuyo poder llega a un mínimo, en su orden, sin recursión explícita;
- `pocion-mas-poderosa`, de una lista no vacía de pociones, la que deja al personaje con más poder si
  la toma sola (con un empate, la primera), con recursión;
- `primera-que-cumple`, la primera poción de un flujo de pociones que, tomada sola, deja al
  personaje cumpliendo un criterio.

Aprender a nadar y olvidarlo deja a olga como estaba; olvidar y después aprender le quita `curar` y
le agrega `nadar`. **Verificar** prueba también con un grupo que no se ve. Después, una tabla
pregunta qué consultas sobre el cofre terminan, y otra pide el valor de dos búsquedas.

<small>Fuentes: FRBA-P2019 Thanos. Reescrito con otro dominio y datos propios, a partir de la
forma de un parcial de Paradigmas de Programación de la UTN Buenos Aires de 2019, escrito en
Haskell.</small>
:::

::: predecir 8-6-02 Qué preguntas sobre el cofre terminan
El contexto trae los personajes, las pociones, el cofre y la solución del ejercicio. Clasificar cada
pregunta sobre el cofre, que no se vacía nunca, y después predecir el valor de cada expresión: un
personaje o la palabra `no-termina`.
:::

[Solución del ejercicio 8-6-02](./soluciones-8-6.md#ejercicio-8-6-02)

::: ejercicio 8-6-03 Mascotas y juguetes
**(3)** Una mascota tiene nombre, energía, una lista de juguetes y un **criterio**: un predicado,
guardado en el registro, que dice qué juguetes le gustan. Un juguete tiene nombre, peso en gramos y
si es blando. El bloque trae las barreras, las fábricas de criterios `(liviano-hasta gramos)` y
`(llamado nombre)` (y `juguete-blando?`, que también es un criterio), cinco juguetes, tres mascotas,
`y-tambien` de la etapa 8.3, `plegar-izquierda`, los flujos de la sección 6.3 y
`(fabrica-desde n)`, un flujo de juguetes que no se acaba: el juguete `n` pesa `40 · n` gramos y
es blando si `n` es par. Trae también tres tareas para una rutina, funciones de mascota a mascota:
`(paseo minutos)` le resta los minutos a la energía (sin bajar de 0), `siesta` la deja en 100 y
`(regalo juguete)` le da un juguete con `con-juguete`. Escribir:

- `con-juguete`, que ya está escrita y tiene un error: la mascota con el juguete agregado adelante de
  los suyos, si le gusta, y si no, la misma mascota. Encontrar el error y corregirlo;
- `mas-exigente`, la mascota a la que le gusta un juguete si le gustaba antes y además cumple un
  criterio nuevo; lo demás no cambia;
- `tras-la-rutina`, la mascota después de hacer las tareas de una lista, en su orden;
- `primeros-compatibles`, los primeros `n` juguetes de un flujo que le gustan a la mascota, en una
  lista, sin buscar ninguno después del enésimo: si el flujo tiene justo `n` juguetes que le gustan,
  la consulta termina igual.

A tango le gustan los juguetes de hasta 300 gramos: los primeros tres de la fábrica son la soga de
40 gramos, el disco de 80 y el peluche de 120, y en toda la fábrica hay siete. **Verificar** prueba
también con mascotas que no se ven; una tabla, después, pregunta qué pasa con siete.

<small>Fuentes: FRBA-P2025 Perruna. Reescrito con datos propios, a partir de la forma de un parcial
de Paradigmas de Programación de la UTN Buenos Aires de 2025, escrito en Haskell.</small>
:::

::: predecir 8-6-03 Siete juguetes
El contexto trae los juguetes, las mascotas, la fábrica y la solución del ejercicio. Predecir el
valor de cada expresión: un número, una lista o la palabra `no-termina`.
:::

[Solución del ejercicio 8-6-03](./soluciones-8-6.md#ejercicio-8-6-03)
