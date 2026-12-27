---
prev:
  text: "8.5 Resúmenes y agrupamientos"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-5
next:
  text: "8.7 Preguntas en castellano"
  link: /parte-1/capitulo-08-una-base-de-datos/seccion-8-7
---

# 8.6 La pregunta sobre una lista infinita

Los parciales de programación funcional de otra facultad, la UTN Buenos Aires, terminan con la misma
pregunta: después de escribir las consultas sobre una lista de registros, «¿qué pasa si la lista es
infinita?». En una biblioteca la pregunta tiene sentido: la base de las etapas anteriores guarda los
préstamos que ya salieron, pero los **pedidos** siguen llegando, uno por día, y no tienen un último.
Una consulta sobre los pedidos no puede esperar a que se terminen.

Esta sexta etapa, la última del núcleo del proyecto, escribe los pedidos como un **flujo** de la
sección 6.3: un par cuya cola es una promesa, que se calcula solo cuando alguien la pide. Los
pedidos se sortean con `aleatorio`, de la biblioteca del curso, pasando la semilla de un pedido al
siguiente, como en la sección 3.7: el mismo flujo, con la misma semilla, da siempre los mismos
pedidos, y las pruebas pueden fijar los valores. Después se pregunta, para cada consulta de las
etapas anteriores, si termina sobre un flujo que no se acaba, y por qué.

::: actividad Antes de empezar
Suponer que la lista de préstamos de la base del barrio no se terminara nunca: después del día 60
siguen llegando préstamos, uno por día, para siempre. Para cada pregunta, decidir si alguien que
lee la lista de arriba abajo puede responderla en algún momento, o si tiene que seguir leyendo para
siempre.

1. ¿Cuál es el primer préstamo de Carla Benítez, la socia 3?
2. ¿Cuántos préstamos tuvo Ana Lucero, la socia 1?
3. ¿Algún préstamo es del libro 108?
4. ¿Algún préstamo es de un socio que no está en la base?
5. ¿Qué préstamos salieron hasta el día 90?

La primera y la quinta se responden leyendo un principio de la lista; la segunda, nunca; la tercera
y la cuarta dependen de la respuesta. La sección explica por qué.
:::

## Un flujo de pedidos

Un **pedido** es un préstamo que sale ese día y todavía no volvió: un registro de la sección 8.1,
`(crea-prestamo codigo numero dia #f)`. No hace falta una clase de registro nueva, y todo lo que las
etapas anteriores escribieron para los préstamos sirve para los pedidos: `del-socio`, de la sección
8.3, elige los pedidos de un socio, y `del-libro-prestado`, de la 8.5, da el género o el autor del
libro pedido.

Cada día, un socio de la base elegido al azar pide un libro de la base, elegido también al azar. El
azar de la sección 3.7 es puro: `(aleatorio semilla n)` devuelve el par `(k . siguiente-semilla)`,
con `k` entre 0 y `n - 1`, y quien hace otro sorteo usa la semilla que dejó el anterior. Un flujo
que sortea guarda en su promesa la semilla del próximo pedido, junto con su día.

::: ejemplo 8-6-pedidos-sin-fin pedidos que no se terminan
<small>Propio. Los flujos son los de la sección 6.3, y el azar con semilla, el de la 3.7.</small>
:::

- **Lo que trae.** Las barreras de la sección 8.1 y la base del barrio; `cabeza`, `cola`,
  `primeros` y `mapa-flujo`, del ejemplo 6-3-flujos, y `filtrar-flujo`, del ejercicio 6-3-07, que
  elige los elementos de un flujo que cumplen un predicado y deja prometido el resto.
- **`elegido-al-azar`.** Es la de la sección 3.7, con las posiciones contadas de otra manera: allí
  sumaba uno al sorteo para usar `k-esimo`, que cuenta desde 1; aquí usa `list-ref` (sección 1.3),
  que cuenta desde 0, como `aleatorio`. Devuelve el par del elemento sorteado y la semilla que
  sigue, y elige el mismo elemento que la versión de la 3.7.
- **`pedidos-desde`.** Recibe el día del primer pedido, una semilla y la base. El `let*` hace dos
  sorteos en orden: primero el socio, con la semilla recibida, y después el libro, con la semilla
  que dejó el primer sorteo. Arma el pedido con `crea-prestamo`, y lo pone como cabeza de un par
  cuya cola es la promesa de los pedidos desde el día siguiente, con la última semilla. No tiene caso
  base: como `naturales-desde` de la sección 6.3, siempre hay un pedido más.
- **Los primeros días.** Así salen los tres primeros pedidos desde el día 61 con la semilla 2026. La
  base del barrio tiene 4 socios y 8 libros, así que el primer sorteo es entre 0 y 3 y el segundo
  entre 0 y 7:

  | Día | Semilla | Socio sorteado | Semilla que deja | Libro sorteado | Semilla del día siguiente |
  |---|---|---|---|---|---|
  | 61 | 2026 | posición 1, el socio 2 | 34067789 | posición 4, el 105 | 1346696428 |
  | 62 | 1346696428 | posición 2, el socio 3 | 1596726470 | posición 1, el 102 | 1226145185 |
  | 63 | 1226145185 | posición 2, el socio 3 | 569064490 | posición 2, el 103 | 1522220146 |

  El valor de `(primeros 5 pedidos)` muestra esos tres y dos más. El sexto no se muestra, pero ya se
  calculó: `primeros` pide la cola del quinto antes de ver que `n` llegó a 0, como explica «Uno de
  más». El que sigue prometido es el séptimo.
- **Un flujo es un valor.** Volver a llamar a `pedidos-desde` con el mismo día, la misma semilla y
  la misma base da los mismos pedidos, porque no hay ningún efecto: es lo que permite que
  **Verificar** compare los resultados de las consultas con valores fijos. Con la semilla 7, los
  pedidos son otros.
- **Elegir una columna** de cada pedido es `mapa-flujo` con un selector, como en la sección 8.2 era
  `map`: `(mapa-flujo prestamo-numero pedidos)` es el flujo de los socios que piden, día por día, y
  `primeros` muestra los doce primeros. Con la clave `del-libro-prestado` de la sección 8.5, el
  flujo de los géneros pedidos.
- **Elegir filas** es `filtrar-flujo` con un criterio, como en la sección 8.2 era `filtrar`. El
  primer pedido de Ana Lucero, la socia 1, es el del día 66: el filtro mira los cinco pedidos
  anteriores, que son de otros socios, y se detiene en el sexto. El libro 101 tarda más: lo pide por
  primera vez Diego Funes, el día 82.

Para probar una variante: armar el flujo de los pedidos de la base escolar desde el día 67, y
buscar el primer pedido de un libro de historietas; cambiar `pedidos-desde` para que cada día
lleguen dos pedidos, con el mismo día, y ver qué cambia en el flujo de los días.

## Una consulta que no termina

Contar los pedidos es una consulta que nunca responde. `cantidad-de-pedidos` recorre el flujo con un
acumulador, como `suma-desde` del ejemplo 3-7-proceso: no tiene caso base, porque un flujo de
pedidos no tiene final. El bloque trae lo justo para armar los pedidos sin la base completa: los
números de los cuatro socios y los códigos de los ocho libros del barrio. Al ejecutarlo, el botón
**Detener** corta la evaluación.

```scheme
; Lo justo para armar pedidos: crea-prestamo (sección 8.1), cabeza y
; cola (sección 6.3), elegido-al-azar (sección 3.7), y los números de
; los socios y los códigos de los libros de la base del barrio.
(define (crea-prestamo codigo numero salida devolucion)
  (list codigo numero salida devolucion))

(define (cabeza s) (car s))
(define (cola s) (force (cdr s)))

(define (elegido-al-azar l semilla)
  (let ((sorteo (aleatorio semilla (length l))))
    (cons (list-ref l (car sorteo)) (cdr sorteo))))

(define (pedidos-desde dia semilla)
  (let* ((socio (elegido-al-azar '(1 2 3 4) semilla))
         (libro (elegido-al-azar '(101 102 103 104 105 106 107 108)
                                 (cdr socio))))
    (cons (crea-prestamo (car libro) (car socio) dia #f)
          (delay (pedidos-desde (+ dia 1) (cdr libro))))))

; La cantidad de pedidos: uno más por cada pedido, hasta el final. No
; hay final.
(define (cantidad-de-pedidos s cuenta)
  (cantidad-de-pedidos (cola s) (+ cuenta 1)))

(cantidad-de-pedidos (pedidos-desde 61 2026) 0)
```

La llamada recursiva es la última, así que la evaluación no gasta memoria al avanzar: cuenta para
siempre, y el valor no llega. La versión sin acumulador, `(+ 1 (cantidad (cola s)))`, tampoco da un
valor: cada llamada deja una suma pendiente, y la evaluación se detiene con un error cuando se agota
la memoria. En los dos casos, la respuesta correcta a «¿cuántos pedidos hay?» no es un número: la
consulta no termina, y en el texto se escribe $\bot$, como en la sección 6.1.

## Qué consultas terminan

Una consulta sobre un flujo infinito termina si le alcanza con mirar **un principio finito** del
flujo. Las que necesitan verlo entero no terminan. Las consultas de las etapas anteriores se
reparten así:

| Consulta sobre los pedidos | ¿Termina? | Por qué |
|---|---|---|
| Los primeros n pedidos (`primeros`) | Sí | Mira n pedidos. |
| Los pedidos de un socio (`filtrar-flujo`, la selección de 8.3) | Sí, si el socio pide alguna vez | Calcula el primero que cumple y promete el resto. |
| El primer pedido que cumple algo (`libro-de-codigo` en 8.1) | Sí, si hay alguno | Se detiene al encontrarlo; si no hay, busca para siempre. |
| ¿Hay algún pedido que cumple algo? (`alguno?`) | Solo si la respuesta es sí | Un pedido que cumple alcanza para decir sí; para decir no hay que ver todos. |
| ¿Todos los pedidos cumplen algo? (`todos?`) | Solo si la respuesta es no | Un pedido que no cumple alcanza para decir no. |
| Los pedidos hasta un día | Sí | Los días crecen: el primer pedido de un día posterior termina la lista. |
| Una columna de cada pedido (`mapa-flujo`, la proyección de 8.3) | Sí | El resultado es otro flujo, que se calcula de a uno. |
| Cuántos pedidos cumplen algo (`cantidad-que-cumplen`, 8.2) | No | Contar es ver todos. |
| El pedido del libro más antiguo (`el-mayor-segun`, 8.2) | No | La consulta no sabe si después viene uno mayor: tiene que ver todos. |
| El conteo por socio, el ranking (`conteo-por`, `ranking-de-socios`, 8.5) | No | Son resúmenes de todos los pedidos. |
| Los libros que nadie pidió (`libros-nunca-prestados`, 8.5) | No | Decir «nunca» es ver todos. |
| El conteo por socio de los pedidos hasta un día | Sí | Es un resumen de una lista finita. |

Las filas de los conteos son la clave de la etapa: los resúmenes de la sección 8.5 no terminan sobre el
flujo entero, pero sí sobre un principio suyo, y «hasta un día» es un principio que no depende de
cuántos pedidos hay. Para elegir ese principio no sirve `filtrar-flujo`: el filtro no sabe que los
días crecen, y después del último pedido del período sigue buscando otro para siempre. Tiene que
detenerse en el primer pedido que **no** cumple, como `primeros-mientras` del ejemplo 6-3-criba.

Las respuestas de «¿hay alguno?» y «¿son todos?» se parecen a las de `alguno?` y `todos?` de la
sección 5.4, que ya se detenían en el primer elemento que decide; la diferencia es que sobre una
lista finita la otra respuesta llega al final, y sobre un flujo infinito no llega nunca. Es lo que
la sección 6.3 dijo del filtro `de-fin-de-semana`: en un flujo, «no hay ninguno» no se puede
responder.

La pregunta del ejercicio 8-5-04 se responde de la misma manera. Si los trucos de un auto fueran un
flujo infinito, `con-trucos` no terminaría: es un plegado, y un plegado tiene que usar todos los
elementos antes de devolver el resultado. «El primer truco que deja correr al auto», en cambio,
termina si hay alguno, porque es una búsqueda. El ejercicio 8-6-02 hace esa pregunta con pociones.

### Uno de más

`primeros`, el de la sección 6.3, calcula `(cola s)` antes de llamarse con `n - 1`, aunque `n - 1`
sea 0 y no vaya a usarla. Sobre un flujo de pedidos no importa: siempre hay un pedido más. Sobre un
flujo filtrado sí: `(primeros 2 (filtrar-flujo criterio pedidos))`, cuando solo dos pedidos cumplen
el criterio, pide la cola del segundo, y el filtro busca un tercero que no existe. La consulta pide
dos y tiene dos, pero no termina. La sección 6.3 mostró el mismo efecto con un elemento que da
error, en `inversos`. La solución del ejercicio 8-6-03 muestra una consulta que no busca uno de
más.

## La sexta etapa

La etapa escribe las consultas que terminan sobre los pedidos. El bloque trae las barreras y las dos
bases, los flujos de la sección 6.3 con `filtrar-flujo`, `elegido-al-azar` y `pedidos-desde` del
ejemplo, `libro-de-codigo` de la 8.1, `del-socio` e `y-tambien` de la 8.3, y `del-libro-prestado`,
`valor-de`, `sobrescrita`, `plegar-derecha` y `conteo-por` de la 8.5. **Verificar** prueba cada
función con flujos de pedidos de las tres bases, incluida la que no se ve, con semillas fijas, y con
un flujo corto cuyo tercer elemento es un error: una consulta que lo pide calcula de más, y falla.
El conteo se compara como conjunto. Después, dos tablas: cuáles de varias consultas terminan, y el
valor de algunas, dos de ellas sin respuesta.

::: ejercicio 8-6-01 Consultas sobre un flujo de pedidos
★ **(2)** Escribir:

- `pedidos-que-cumplen`, que recibe un criterio y un flujo de pedidos, y devuelve el flujo de los
  pedidos que cumplen el criterio, en su orden;
- `primer-dia-en-que`, que recibe un criterio y un flujo de pedidos, y devuelve el día del primer
  pedido que lo cumple;
- `primeros-pedidos-de`, que recibe un natural `n`, un número de socio y un flujo de pedidos, y
  devuelve la lista de los primeros `n` pedidos de ese socio;
- `pedidos-hasta`, que recibe un día y un flujo de pedidos con los días en orden creciente, y
  devuelve la lista de los pedidos que salen hasta ese día, incluido, sin mirar ninguno después del
  primero de un día posterior;
- `conteo-hasta`, que recibe un día, una función que da la clave de un pedido y un flujo de pedidos,
  y devuelve el conteo de la etapa 8.5 de los pedidos hasta ese día, con un par
  `(clave . cantidad)` por cada clave, en cualquier orden.

Con los pedidos del barrio desde el día 61 y la semilla 2026, el primer día en que pide Diego Funes,
el socio 4, es el 65; sus primeros dos pedidos son `((108 4 65 #f) (107 4 71 #f))`, y hasta el día
70 hay diez pedidos: tres del socio 1, tres del 2, tres del 3 y uno del 4.

<small>Propio. La pregunta sobre una lista infinita cierra los parciales de Paradigmas de
Programación de la UTN Buenos Aires.</small>
:::

::: predecir 8-6-01 Qué consultas terminan
El contexto trae las bases, lo de las etapas anteriores, los flujos, `pedidos-desde`, la solución
de la etapa y `pedidos`, los del barrio desde el día 61 con la semilla 2026. Clasificar cada
consulta, sin ejecutarla, y después predecir el valor de cada expresión: un pedido, una lista, la
palabra `promesa` o la palabra `no-termina`.
:::

[Solución del ejercicio 8-6-01](./soluciones-8-6.md#ejercicio-8-6-01)

## Lo que viene

La práctica hace la misma pregunta en otros dominios, con el formato de dos parciales de otra
facultad. Una alquimista prepara pociones, funciones que cambian a un personaje, y guarda en un cofre
que no se vacía una cantidad infinita de ellas: tomar varias es un plegado, elegir la más poderosa
es una búsqueda del máximo, y sobre el cofre solo algunas de esas preguntas terminan. Unas mascotas
guardan en su registro el criterio con el que eligen juguetes, un predicado, y una fábrica produce
juguetes sin parar: la consulta de los primeros que le gustan a una mascota tiene que terminar
también cuando son justo los que hay.

Con esta etapa termina el núcleo del proyecto: los ★ de las secciones 8.1 a 8.6 son una biblioteca
consultada de cuatro maneras, resumida en un informe y consultada también sobre los pedidos que no
se terminan. Las dos etapas optativas, 8.7 y 8.8, responden preguntas escritas en castellano y
buscan registros con un índice.

Ejercicios de esta sección: [Práctica 8.6](./practica-8-6.md).
