# Práctica de la sección 7.6

Ejercicios de la sección «[7.6 Un flujo de caminos ordenados por longitud](./seccion-7-6.md)» del
[capítulo 7](./index.md). La etapa es optativa y no tiene ★: su línea principal es **7-6-01**, unos
cincuenta minutos, que elige rutas del flujo de caminos y responde con él las preguntas de los
ejercicios 7-3-04 y 7-5-01. **7-6-02** escribe un flujo que no se acaba y pregunta qué búsquedas
terminan. Los dos son de dificultad (2). Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-7-6.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un mapa es una tabla con una fila `(ciudad tramo …)` por
ciudad; cada tramo es `(destino km tierra)`, y se usan a través de las barreras del ejemplo
7-1-mapa. Un camino parcial es una lista de ciudades al revés, con su extremo adelante, y una
agenda es una lista de caminos parciales. Los flujos son los de la sección 6.3: `cabeza` y `cola`,
y `primeros` como en el ejemplo 7-6-flujo-de-caminos, que da los que hay si el flujo se acaba antes
y no fuerza la cola después del último. Un flujo que se acaba termina en `'()`. Cada bloque trae
escrito lo que hace falta de las etapas anteriores y `caminos-por-longitud`, del ejemplo de la
sección. Los mapas son los de Rumania de Russell y Norvig (*AIMA*, cap. 3), con las distancias de
aima-python (MIT); la tierra es un dato del curso.

::: ejercicio 7-6-01 Las rutas, en orden
**(2)** `caminos-por-longitud` entrega todos los caminos sin ciclos que salen de una ciudad, del más
corto al más largo, y se acaba. Para elegir de ese flujo hace falta un filtro que sepa que el flujo
puede terminar: el del ejercicio 6-3-07 supone que infinitos elementos cumplen el predicado, y con
un flujo que se acaba le pide la cabeza a `'()`. Escribir cuatro funciones:

- `filtrar-flujo`, que recibe un predicado y un flujo, y devuelve el flujo de los elementos que
  cumplen el predicado, en el mismo orden; si el flujo se acaba, el filtrado también. Como el de
  6-3-07, no arma más pares de los que hacen falta;
- `rutas-en-orden`, que recibe el origen, el destino, el tope y el mapa, y devuelve el flujo de las
  rutas sin ciclos de origen a destino cuya tierra no pasa el tope, de la más corta a la más larga;
- `k-mas-cortas`, la del ejercicio 7-3-04, con los mismos argumentos (el origen, el destino, el
  tope, k y el mapa) y la misma respuesta: las k rutas más cortas en una lista, o todas las que haya
  si son menos de k;
- `ruta-mas-corta`, la del ejercicio 7-5-01: la primera ruta del flujo, o `#f` si no hay ninguna.

`(primeros 2 (rutas-en-orden 'arad 'rimnicu-vilcea 1000 rumania-noroeste))` es
`((arad sibiu rimnicu-vilcea) (arad zerind oradea sibiu rimnicu-vilcea))`, y
`(ruta-mas-corta 'arad 'oradea 10 rumania-noroeste)`, `#f`. Verificar comprueba las rutas por sus
propiedades (recorridos del mapa, sin ciclos, del origen al destino, dentro del tope, con las
longitudes que corresponden, sin bajar) y compara las respuestas con las de 7-3-04 y 7-5-01 en los
cuatro mapas, dos de ellos ocultos.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

[Solución del ejercicio 7-6-01](./soluciones-7-6.md#ejercicio-7-6-01)

::: ejercicio 7-6-02 Un flujo que no se acaba
**(2)** Un recorrido puede pasar dos veces por la misma ciudad: `(arad zerind arad)` va a `zerind` y
vuelve. Escribir:

- `extensiones-con-ciclos`, que recibe un camino parcial y el mapa, y da el camino seguido un tramo
  más hacia cada vecina de su extremo, en el orden de `vecinas`, aunque ya esté en el camino;
- `recorridos-por-longitud`, que recibe una ciudad y un mapa, y devuelve el flujo de todos los
  recorridos que salen de la ciudad, en orden de longitud, con un auxiliar
  `recorridos-de-la-agenda` que recibe la agenda, como `caminos-de-la-agenda`.

`(primeros 6 (recorridos-por-longitud 'arad rumania-noroeste))` es
`((arad) (arad zerind) (arad timisoara) (arad sibiu) (arad zerind oradea) (arad zerind arad))`.
Verificar comprueba que los recorridos salgan del origen, sean del mapa, no se repitan y tengan las
longitudes que corresponden, en orden; que el flujo no se acabe, salvo desde una ciudad sin
carreteras; y que no calcule la agenda antes de que se la pidan.

<small>Mapa: AIMA, cap. 3, y aima-python (MIT); tierra, dato del curso.</small>
:::

::: predecir 7-6-02 Un flujo que no se acaba
El contexto trae `rumania-noroeste`, `rumania-este`, los dos flujos y `filtrar-flujo`, el del
ejercicio 7-6-01, que sirve también con un flujo que se acaba. En `rumania-este`, `giurgiu` no
tiene carreteras: su única carretera, a `bucharest`, quedó afuera. Predecir el valor de cada
expresión: un valor, `error`, `promesa` o `no-termina`. Conviene preguntarse, en cada una, si el
flujo se acaba.
:::

[Solución del ejercicio 7-6-02](./soluciones-7-6.md#ejercicio-7-6-02)
