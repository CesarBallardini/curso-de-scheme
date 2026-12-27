# Práctica de la sección 3.9

Ejercicios de la sección «[3.9 Funciones finitas](./seccion-3-9.md)» del [capítulo 3](./index.md).
El marcado con ★, «Una base de ternas», está en el texto de la sección. Los de esta página están
ordenados por dificultad, y son más de los que caben en la semana: el recorrido sugerido es
**3-9-07**, **3-9-12** y **3-9-22**, unos cuarenta minutos en total. El resto es práctica optativa, con solución y
pruebas. Las soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-3-9.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, una tabla es una lista de pares `(clave . valor)`, y en las
firmas se escribe `(tabla-de c v)`; si una clave aparece en dos pares, vale el primero. Varios
ejercicios dan ya escritas funciones del texto (`valor-de`, `extendida`, `sin-clave`, `sobrescrita`,
`estado-final`) o de secciones anteriores, para usarlas como piezas. Cuando el orden de una tabla
no importa, las pruebas la ordenan antes de compararla, o preguntan el valor de cada clave.

## Dificultad (1)

::: ejercicio 3-9-02 Un tipo abstracto de asociación
**(1)** Una asociación se arma con el constructor `asociacion` y se lee con los selectores
`asociacion-clave` y `asociacion-valor`, ya escritos con pares con punto. Escribir `valor-de`, con la
misma firma que la del texto, y `extendida`, que pone una asociación nueva adelante de una tabla,
usando solo el constructor y los selectores para tocar una asociación: ni `car` ni `cdr` sobre ella
(sobre la tabla, que es una lista, sí). El botón Verificar las prueba con esta representación y con
otra, en la que cada asociación es una lista `(clave valor)`.

<small>Fuentes: 61A-MT1-3.P7a, L11-ej6.</small>
:::

::: predecir 3-9-02 Un tipo abstracto de asociación
Con la segunda representación, la `valor-de` del texto, que mira cada par con `car` y `cdr`, se llama
aquí `valor-de-con-cdr`. Predecir el valor de cada fila.
:::

[Solución del ejercicio 3-9-02](./soluciones-3-9.md#ejercicio-3-9-02)

::: ejercicio 3-9-03 Atributos y valores
**(1)** Los datos de un automóvil llegan en dos listas, una de atributos, `(marca modelo puertas
color)`, y otra de valores, `("Rayo" "Turbo" 5 gris)`. Escribir `asociadas`, la tabla que asocia cada
clave con el valor de la misma posición, con pares `(clave . valor)`; `cremallera`, del ejercicio
3-5-04, ya está escrita, pero da listas de dos elementos. Con `asociadas`, escribir `pista`, la tabla
de una pista de música con las claves `titulo`, `artista`, `segundos` y `favorita`, y `persona`, la
tabla de una persona con las claves `nombre`, `edad` y `ciudad`, o `#f` si la edad no es un número.

<small>Fuentes: NAV-12.4, TEC-T1-2.6, HtDP2e-ej-205, NAV-12.6.</small>
:::

::: predecir 3-9-03 Atributos y valores
Una pista también se puede escribir a mano, como una lista de asociación literal. Escribir una
expresión para cada pedido; `p` es una pista ya definida.
:::

[Solución del ejercicio 3-9-03](./soluciones-3-9.md#ejercicio-3-9-03)

::: ejercicio 3-9-04 Claves de todo tipo
**(1)** Dos comercios vecinos deciden cada semana si bajan el precio o lo mantienen, y la tabla
`ganancias` dice cuánto gana uno según su jugada y la del vecino: la clave es la lista `(mia otra)`.
Escribir `ganancia`, con `assq`, `assv` o `assoc` (¿cuál sirve?). Después, escribir `costo`, el costo
de una expresión dada como lista de símbolos, como `(x + y * z)`, sumando el costo de cada símbolo
según una tabla de costos; un símbolo que no está en la tabla cuesta 0.

<small>Fuentes: P2-1, USM-T4-10.</small>
:::

::: predecir 3-9-04 Claves de todo tipo
Predecir qué encuentra cada búsqueda en la tabla `ganancias`.
:::

[Solución del ejercicio 3-9-04](./soluciones-3-9.md#ejercicio-3-9-04)

::: ejercicio 3-9-05 La lluvia de cada mes
**(1)** La tabla `lluvias` da los milímetros de lluvia de cada mes de un año. `lluvia-de-meses`
suma la lluvia de los meses de una lista, con la recursión sobre la tabla: cada par cuenta si su mes
está entre los pedidos. Completar los huecos: el caso base, el primer argumento de `member` y los
argumentos de las dos llamadas recursivas.

<small>Fuentes: CS3-sp92-mt2-P6a, CS3-sp92-mt2-P6b, CS3-sp92-mt2-P6c.</small>
:::

[Solución del ejercicio 3-9-05](./soluciones-3-9.md#ejercicio-3-9-05)

::: ejercicio 3-9-06 La imagen por una tabla
**(1)** La imagen de un conjunto de claves por una tabla es el conjunto de los valores que la tabla
les asigna. Escribir `imagen`, que la devuelve sin repetidos y en cualquier orden: con la tabla de
comisiones de unos alumnos, la imagen de `(ana carla)`, que cursan en la misma, es `(2)`. ¿Qué hacer
con una clave que no está en la tabla? El enunciado elige saltearla; la solución discute las otras
opciones. `sin-repetidos`, del ejercicio 3-8-01, ya está escrita.

<small>Fuente: ML-4.83.</small>
:::

[Solución del ejercicio 3-9-06](./soluciones-3-9.md#ejercicio-3-9-06)

::: ejercicio 3-9-07 Quitar una clave
**(1)** `sin-clave`, del texto, quita el primer par de una clave, y deja a la vista el que estaba
tapado. Completar los huecos de `sin-pares-de`, que quita **todos** los pares de la clave. Después,
escribir `agenda-sin`: una agenda plana, `(ana 4561 bruno 4417 ana 4990)`, alterna nombres y
números; la función devuelve la agenda sin ninguna aparición de un nombre, ni el número que lo sigue.

<small>Fuentes: ML-4.87, CS2500-F16-Ex2-1.</small>
:::

[Solución del ejercicio 3-9-07](./soluciones-3-9.md#ejercicio-3-9-07)

::: ejercicio 3-9-08 Posiciones sobre otra tabla
**(1)** Un equipo tiene una tabla con el número de camiseta de cada jugadora, de 1 en adelante y
sin huecos. Las que se suman reciben los números siguientes, en el orden en que llegan. Escribir
`numeradas-sobre`, que asocia cada nombre de una lista con un número, empezando por `n` y de uno en
uno, y agrega esos pares sobre una tabla existente, con un proceso iterativo: `n` es el contador y la
tabla, el acumulador. Con ella, escribir `equipo-ampliado`, el equipo con las jugadoras nuevas.

<small>Fuente: CA-ej-alist-from-onto.</small>
:::

[Solución del ejercicio 3-9-08](./soluciones-3-9.md#ejercicio-3-9-08)

## Dificultad (2)

::: ejercicio 3-9-09 Las reglas de las tablas
**(2)** Las operaciones de una tabla cumplen reglas, como las dos que muestra el texto. Escribir
cada una como un predicado que dice si se cumple para los datos que recibe:
`vacia-da-por-omision?` (buscar en la tabla vacía da el valor por omisión), `encuentra-lo-puesto?`
(buscar la clave con la que se acaba de extender da su valor), `respeta-las-otras?` (extender con una
clave no cambia lo que se encuentra al buscar otra) y `quitar-deshace-extender?` (quitar la clave con
la que se acaba de extender devuelve una lista igual a la tabla de antes). El botón Verificar los
prueba con las operaciones del texto, que cumplen las cuatro reglas, y con versiones equivocadas, en las que
alguna falla: cada predicado tiene que descubrirlas.

<small>Fuentes: ML-4.66, ML-4.67, ML-4.68, ML-4.69.</small>
:::

::: predecir 3-9-09 Las reglas de las tablas
Al revés: ¿extender lo que se acaba de quitar devuelve la tabla de antes? Predecir el valor de cada
fila, y después contestar la pregunta.
:::

[Solución del ejercicio 3-9-09](./soluciones-3-9.md#ejercicio-3-9-09)

::: ejercicio 3-9-10 El cajón de medias
**(2)** Un cajón de medias se usa solo a través de cuatro operaciones: `cajon-vacio`,
`con-una-media` (el cajón con una media más de un color), `colores` (el conjunto de sus colores) y
`cantidad` (cuántas medias hay de un color). En el bloque ya están escritas con el cajón como lista de
colores, una entrada por media: `(gris negro gris)`. Escribir `hay-media-sin-par?`, que dice si algún
color tiene una cantidad impar de medias, usando solo esas cuatro operaciones. Después, cambiar la
representación: reemplazar las cuatro definiciones por otras en las que el cajón es una tabla
color–cantidad, con un par por color, sin tocar `hay-media-sin-par?`. El botón Verificar prueba la
función con las dos representaciones.

<small>Fuentes: 61A-MT1-2.P6a, 61A-MT1-2.P6b.</small>
:::

[Solución del ejercicio 3-9-10](./soluciones-3-9.md#ejercicio-3-9-10)

::: ejercicio 3-9-11 De grupos a integrantes
**(2)** Una tabla asocia cada grupo de un trabajo práctico con la lista de sus integrantes. Escribir
`grupo-de-cada-integrante`, que devuelve la tabla inversa: cada integrante asociado con su grupo, en
el orden de los grupos y, dentro de cada grupo, en el orden de sus integrantes. Las asociaciones son
el tipo abstracto del ejercicio 3-9-02: se arman con `asociacion` y se leen con `asociacion-clave` y
`asociacion-valor`, nunca con `car` ni `cdr`. El botón Verificar cambia la representación de las
asociaciones y vuelve a probar la función.

<small>Fuente: 61A-MT1-3.P7b.</small>
:::

[Solución del ejercicio 3-9-11](./soluciones-3-9.md#ejercicio-3-9-11)

::: ejercicio 3-9-12 Sumar votos
**(2)** En una elección, cada mesa manda un acta por candidato: un par `(candidato . votos)`. Las
actas llegan mezcladas, y un candidato aparece en muchas. Escribir `con-votos-sumados`, que devuelve
una tabla candidato–votos con los votos de un acta sumados a los del candidato, en su lugar, o con el
candidato agregado al final si no estaba; y `escrutinio`, la tabla candidato–votos de todas las
actas, con un par por candidato. El orden de los candidatos en el escrutinio no importa.

<small>Fuente: CS3-fa92-f-P1c.</small>
:::

[Solución del ejercicio 3-9-12](./soluciones-3-9.md#ejercicio-3-9-12)

::: ejercicio 3-9-13 Una ruta circular
**(2)** Un autobús da vueltas a una laguna por una ruta circular de `vuelta` kilómetros, y puede ir
en los dos sentidos. La tabla `paradas` da, para cada parada, a cuántos kilómetros está de la
terminal, medidos en un sentido. Escribir `distancia-entre`, los kilómetros entre dos paradas por el
lado más corto (una parada que no está en la tabla es un error), y `parada-cercana`, la parada más
cercana a un punto de la ruta que está a `km` kilómetros de la terminal, también por el lado más
corto; si dos paradas están a la misma distancia, la primera de la tabla.

<small>Fuente: CS3-sp93-mt2-P2a.</small>
:::

[Solución del ejercicio 3-9-13](./soluciones-3-9.md#ejercicio-3-9-13)

::: ejercicio 3-9-14 Libreta telefónica
**(2)** Una libreta es una tabla persona–teléfono, ordenada por nombre como en el diccionario, con un
par por persona; los teléfonos son cadenas. Escribir `figura?`, que dice si una persona está en la
libreta; `telefono-de`, su teléfono, o `#f` si no está; y `con-telefono`, la libreta con el teléfono
de la persona reemplazado, o con la persona agregada en su lugar alfabético si no estaba. Como la
libreta está ordenada, las tres pueden dejar de buscar en cuanto pasan el lugar del nombre.
`nombre-anterior?` ya está escrita.

<small>Fuente: CHI-CDP.</small>
:::

[Solución del ejercicio 3-9-14](./soluciones-3-9.md#ejercicio-3-9-14)

::: ejercicio 3-9-15 Fusionar dos resúmenes
**(2)** Un resumen de un texto es su tabla de frecuencias ordenada por palabra, como el índice de un
libro, con un par por palabra. Escribir `fusionados`, el resumen de dos textos juntos a partir de sus
dos resúmenes, ordenado por palabra: una palabra que está en los dos suma sus frecuencias. Después,
`resumen-de-todos`, el resumen de todos los textos de una lista de resúmenes. `palabra-anterior?`, de
la sección, ya está escrita.

<small>Fuente: CHI-T11-2.</small>
:::

[Solución del ejercicio 3-9-15](./soluciones-3-9.md#ejercicio-3-9-15)

::: ejercicio 3-9-16 Llamadas por franja
**(2)** Una tabla asocia cada franja horaria con la lista de las duraciones, en minutos, de las
llamadas hechas en ella. En Haskell sería una lista de tuplas:

```haskell
llamadas :: [(String, [Int])]
llamadas = [("madrugada", [2]), ("matutina", [5, 12, 3, 8, 1]),
            ("vespertina", [25, 9]), ("nocturna", [6, 6, 6, 6])]
```

En Scheme, cada tupla es un par cuyo `cdr` es la lista: `(matutina . (5 12 3 8 1))`, que se escribe
`(matutina 5 12 3 8 1)`. Escribir `franja-con-mayor-duracion`, la franja en la que se habló más
minutos, y `franja-con-mayor-cantidad`, aquella en la que se hicieron más llamadas. Si dos franjas
empatan, la respuesta es la primera de la tabla, que no es vacía.

<small>Fuente: FRBA-G4-L4.</small>
:::

[Solución del ejercicio 3-9-16](./soluciones-3-9.md#ejercicio-3-9-16)

::: ejercicio 3-9-17 Tabla de posiciones
**(2)** En un campeonato de automovilismo, cada carrera es un registro con el circuito y la lista de
los corredores en orden de llegada, y la tabla `puntos` da los puntos de cada puesto (un puesto que no
está en la tabla no suma). Escribir `puntos-de-la-carrera`, la tabla corredor–puntos de una carrera,
en el orden de llegada, y `tabla-de-posiciones`, la tabla corredor–puntos de todo el campeonato, con
un par por corredor, ordenada de más a menos puntos y, con un empate, por nombre. El registro de una
carrera, `valor-de` y `antes-por-cuenta?`, de la sección, ya están escritos.

<small>Fuente: TC-2026.</small>
:::

[Solución del ejercicio 3-9-17](./soluciones-3-9.md#ejercicio-3-9-17)

::: ejercicio 3-9-18 Un tipo abstracto senador
**(2)** Un senador se representa con una tabla de cuatro claves: `nombre` (una cadena), `provincia`
y `partido` (símbolos) y `mandatos`, la cantidad de períodos que lleva en el cargo. Escribir el
constructor `senador` y los selectores `senador-nombre`, `senador-provincia`, `senador-partido` y
`senador-mandatos`; `reelegido?`, que dice si lleva más de un mandato; `con-partido` y
`con-otro-mandato`, que «modifican» un senador devolviendo uno nuevo, con otro partido o con un
mandato más; y `nombres-del-partido`, los nombres de los senadores de una lista que son de un
partido. `valor-de` y `sobrescrita`, del texto, ya están escritas.

<small>Fuentes: UCO-P5-E1.</small>
:::

[Solución del ejercicio 3-9-18](./soluciones-3-9.md#ejercicio-3-9-18)

::: ejercicio 3-9-19 Palabras por letra inicial
**(2)** Un diccionario es una lista de palabras en minúscula. Escribir `inicial`, la primera letra de
una palabra; `cuenta-por-letra`, la tabla que asocia a cada letra cuántas palabras del diccionario
empiezan con ella; `inicial-predominante`, el par `(letra . cantidad)` de la letra con más palabras
(si dos empatan, la anterior en el alfabeto); `palabras-por-letra`, la tabla que asocia a cada letra
la lista de sus palabras, en el orden del diccionario; e `inicial-predominante-por-grupos`, la misma
respuesta que `inicial-predominante`, calculada con `palabras-por-letra`. `frecuencias`, del texto,
ya está escrita.

<small>Fuentes: HtDP2e-ej-196, HtDP2e-ej-197, HtDP2e-ej-198.</small>
:::

[Solución del ejercicio 3-9-19](./soluciones-3-9.md#ejercicio-3-9-19)

::: ejercicio 3-9-20 Pistas como listas de asociación
**(2)** Una pista de música es una tabla de atributos: `titulo`, `artista`, `segundos`, `favorita` y,
en algunas, otros. Escribir `tiempo-total`, la suma de los segundos de una lista de pistas, en la que
una pista sin `segundos` suma 0; y `atributos-booleanos`, los nombres de los atributos que tienen un
valor booleano en alguna pista, sin repetir. ¿Por qué puede faltar un atributo en una tabla, y no en
un registro con un campo por dato?

<small>Fuentes: HtDP2e-ej-207, HtDP2e-ej-208.</small>
:::

[Solución del ejercicio 3-9-20](./soluciones-3-9.md#ejercicio-3-9-20)

::: ejercicio 3-9-21 Autómatas con entradas
**(2)** Un autómata reconoce las palabras que siguen una pauta: empiezan con `a`, siguen con `b` o `c`
cualquier cantidad de veces y terminan con `d`, como «ad» y «abcbd». Sus estados son `espera-a`, el
inicial, `espera-bcd` y `terminado`.

1. Escribir `pauta`, su tabla de transiciones, y `sigue-la-pauta?`, que dice si una cadena lleva al
   autómata a `terminado`. Simular la lectura de «abbcd» con `estado-final`.
2. Escribir `casos-de-estado-siguiente`, una lista de casos de prueba `(estado letra esperado)` para
   `estado-siguiente` con la tabla `pauta`. El botón Verificar los ejecuta contra cuatro versiones
   equivocadas de `estado-siguiente`: una que no mira la letra, una que no mira el estado, una que devuelve el
   mismo estado cuando no hay transición, y una que busca la clave con `assq`. Cada una tiene que
   fallar en al menos un caso.
3. Una regla `(estado letras siguiente)` dice que desde el estado, con cualquiera de las letras, se
   pasa al siguiente. Escribir `tabla-expandida`, la tabla de transiciones que describe una lista de
   reglas, con un par por letra, de modo que `estado-siguiente` siga funcionando sin cambios.

<small>Fuentes: HtDP2e-ej-229, HtDP2e-ej-379, HtDP2e-ej-380, HtDP2e-ej-109.</small>
:::

[Solución del ejercicio 3-9-21](./soluciones-3-9.md#ejercicio-3-9-21)

::: ejercicio 3-9-22 Un aceptador genérico
**(2)** Un autómata **acepta** una lista de entradas si, desde su estado inicial, la lectura termina
en uno de sus estados finales. Escribir `aceptada?`, que recibe la tabla de transiciones, el estado
inicial, la lista de estados finales y las entradas, y devuelve `#t` o `#f`. Probarla con `circuito`,
un autómata de tres estados que ya está escrito. Después, un identificador de Ada empieza con una
letra y sigue con letras y dígitos, y puede tener guiones bajos, pero no dos seguidos ni uno al final:
`Paso_2` lo es, y `paso__2`, `paso_` y `2pasos` no. Escribir `clase-de`, que clasifica un carácter
como `letra`, `digito`, `guion` u `otro` (con `char-alphabetic?` y `char-numeric?`); `tabla-ada`, la
tabla de un autómata que lee esas clases; e `identificador-ada?`, que dice si una cadena es un
identificador de Ada, con `aceptada?`.

<small>Fuentes: L99-P96 (problema 96 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito),
FRSF-guia2-ej32, HtDP2e-ej-230, HtDP2e-ej-476.</small>
:::

[Solución del ejercicio 3-9-22](./soluciones-3-9.md#ejercicio-3-9-22)

::: ejercicio 3-9-23 Salarios con tarjetas desordenadas
**(2)** Un empleado es una lista `(legajo nombre tarifa)`, y una tarjeta de horario, un par
`(legajo . horas)`; las tarjetas no vienen en el orden de los empleados. Escribir `salarios`, la lista
`(nombre monto)` de cada empleado, en su orden, en la que un empleado sin tarjeta cobra 0; y
`legajos-sin-empleado`, los legajos de las tarjetas que no son de ningún empleado. Comparar con
`salarios` del ejercicio 3-5-39, que recibía las horas en el orden de los empleados.

<small>Fuentes: HtDP2e-ej-397.</small>
:::

[Solución del ejercicio 3-9-23](./soluciones-3-9.md#ejercicio-3-9-23)

::: predecir 3-9-24 Una base encadenada
**(2)** Una base de propiedades es `#f`, la base vacía, o una lista `(domicilio precio resto)`, donde
`resto` es otra base. Predecir el valor de cada fila, sobre una base de dos propiedades.

<small>Fuentes: CS2500-F16-Ex1-5.</small>
:::

::: ejercicio 3-9-24 Una base encadenada
Escribir `precio-de`, el precio de la propiedad de una dirección, o `#f` si la base no la tiene;
`cantidad-de-propiedades`; y `como-tabla`, la misma base como lista de asociación de direcciones a
precios.
:::

[Solución del ejercicio 3-9-24](./soluciones-3-9.md#ejercicio-3-9-24)

::: predecir 3-9-25 Seguir una cadena
**(2)** En una tabla de derivaciones, el valor de una clave puede ser otra clave. `misterio` es una
función de un valor y una tabla. Predecir qué devuelve en cada caso (una fila puede no terminar: la
respuesta es `no-termina`, y el navegador la detiene a los cinco segundos), y después elegir su
nombre.

<small>Fuentes: C311-a2-4.</small>
:::

::: ejercicio 3-9-25 Seguir una cadena
Escribir `recorrido`, la lista de lo que se visita al seguir la cadena desde un valor, hasta el
primero que no es clave, para una cadena sin ciclos; y `destino-seguro`, el valor al que lleva la
cadena, o el símbolo `ciclo` si la cadena vuelve a una clave por la que ya pasó.
:::

[Solución del ejercicio 3-9-25](./soluciones-3-9.md#ejercicio-3-9-25)

::: ejercicio 3-9-26 Una entrada como dos listas
**(2)** Una **entrada** guarda una tabla en dos listas del mismo largo: la de los nombres, sin
repetidos, y la de sus valores, en el mismo orden. `((primero principal postre) (sopa guiso flan))`
es el menú del día: el postre es flan. Los selectores `entrada-nombres` y `entrada-valores` ya están
escritos. Escribir el constructor `entrada`, que recibe las dos listas; `valor-en-entrada`, el valor
de un nombre en una entrada, o un valor por omisión si el nombre no está; y `como-tabla`, la misma
entrada como lista de asociación.

<small>Fuentes: TLS-lookup-in-entry (*The Little Schemer*, cap. 10).</small>
:::

::: predecir 3-9-26 Una entrada como dos listas
¿Cuáles de estos datos son entradas? Elegir, para cada uno, `entrada` o `no-entrada`.
:::

[Solución del ejercicio 3-9-26](./soluciones-3-9.md#ejercicio-3-9-26)

::: ejercicio 3-9-27 Reemplazos dados por una tabla
**(2)** Escribir `con-reemplazos`, que recibe una tabla de reemplazos y una lista, y devuelve la lista
con cada elemento que es clave de la tabla cambiado por su valor; los demás quedan como están. Con la
tabla `((x . zorro) (y . gallina))`, la lista `(el x come la y)` pasa a ser
`(el zorro come la gallina)`. Después, escribir `con-reemplazos-paralelos`, que hace lo mismo con los
viejos y los nuevos dados en dos listas paralelas: `(x y)` y `(zorro gallina)`.

<small>Fuentes: ML-3.41, ML-3.42.</small>
:::

::: predecir 3-9-27 Reemplazos dados por una tabla
Varios reemplazos también se pueden hacer uno después del otro, con `reemplazados` del ejercicio
3-5-05. Predecir el valor de cada fila.
:::

[Solución del ejercicio 3-9-27](./soluciones-3-9.md#ejercicio-3-9-27)

::: ejercicio 3-9-28 Operaciones de tablas
**(2)** Cinco operaciones más sobre tablas, que reciben tablas sin pares tapados y devuelven tablas
sin pares tapados. `valor-de`, `sobrescrita`, `sin-clave` y `dominio`, del texto, `pertenece?`,
`sin-todos` y `sin-repetidos` ya están escritas. Escribir:

- `tabla-de-pares`, que convierte en tabla una lista de pares en la que una clave puede repetirse, y
  en la que vale el primer par de cada clave: `((a . 1) (b . 2) (a . 3))` da `((a . 1) (b . 2))`. Se
  tiene que cumplir que la tabla de `(x . y)` seguido de `s` es `(sobrescrita x y (tabla-de-pares s))`;
- `recorrido`, el conjunto de los valores de una tabla;
- `restringida-a`, la tabla con solo los pares cuya clave está en un conjunto de claves;
- `sin-clave-por-restriccion`, que hace lo mismo que `sin-clave`, escrita con `restringida-a`;
- `superpuesta`, que pone una tabla `f` encima de otra `g`: tiene las claves de las dos, y el valor de
  cada clave de `f` es el de `f`; el de las otras, el de `g`.

Las pruebas comparan las tablas como funciones: el orden de los pares no importa.

<small>Fuentes: ML-4.71, ML-4.74, ML-4.76, ML-4.77, ML-4.79, ML-4.80.</small>
:::

::: predecir 3-9-28 Operaciones de tablas
¿La superposición es conmutativa? ¿Es asociativa? ¿Tiene neutro? Para averiguarlo con tres tablas
de precios, el contexto usa la superposición más corta, `superpuesta-con-append`, y `misma-tabla?`,
que dice si dos tablas son la misma función aunque sus listas sean distintas. Predecir el valor de
cada fila.
:::

[Solución del ejercicio 3-9-28](./soluciones-3-9.md#ejercicio-3-9-28)

::: ejercicio 3-9-29 Composición e inversa
**(2)** Una tabla da el legajo de cada alumno, y otra la nota de cada legajo. Con las dos se obtiene la
nota de cada alumno: es la **composición** de las tablas. Escribir `compuesta`, que recibe `f` y `g` y
devuelve la tabla de «`f` después de `g`»: a cada clave `x` de `g` le asigna el valor de `f` en el
valor de `g` en `x`. Una clave de `g` cuyo valor no es clave de `f` queda afuera. Después, escribir
`tabla-inversa`, que da vuelta cada par de una tabla inyectiva, y devuelve `#f` si la tabla no es
inyectiva. `valor-de`, `dominio` e `inyectiva?`, de la sección, ya están escritas.

<small>Fuentes: ML-4.84, ML-4.85.</small>
:::

::: predecir 3-9-29 Composición e inversa
¿Cuáles de estas tablas tienen inversa? Elegir, para cada una, `tiene-inversa` o
`no-tiene-inversa`.
:::

[Solución del ejercicio 3-9-29](./soluciones-3-9.md#ejercicio-3-9-29)

::: ejercicio 3-9-30 Un histograma
**(2)** Un **histograma** es una lista de casilleros, y cada casillero tiene una etiqueta, un
símbolo, y una cuenta. El tiempo de una semana, con los casilleros `sol`, `nubes` y `lluvia`, se
dibuja así:

```text
sol: ****
nubes: **
lluvia: *
```

Escribir el constructor `casillero` y sus selectores `casillero-etiqueta` y `casillero-cuenta`. Con
ellos, y sin mirar cómo está hecho un casillero, escribir:

- `histograma-en-cero`, con un casillero en 0 por cada etiqueta de una lista;
- `incrementado`, que recibe una etiqueta y un histograma, y devuelve un histograma **nuevo** con uno
  más en el casillero de la etiqueta; si no hay casillero de esa etiqueta, lo agrega al final, en 1;
- `histograma-de`, que recibe las etiquetas y los datos, y devuelve el histograma de los datos, con
  un casillero por cada etiqueta, en ese orden, aunque su cuenta sea 0;
- `dibujo`, que devuelve el dibujo como una lista de cadenas, un renglón por casillero: la etiqueta,
  dos puntos, un espacio y un asterisco por cada unidad de la cuenta.

<small>Fuentes: FA02-P1-7, FA02-P1-8 (MIT 6.001, otoño de 2002), TSPL-3.6.3.</small>
:::

[Solución del ejercicio 3-9-30](./soluciones-3-9.md#ejercicio-3-9-30)

::: ejercicio 3-9-31 Criptoanálisis por frecuencias
**(2)** Una **clave de sustitución** es una tabla de caracteres que a cada letra le asigna la que la
reemplaza, sin repetir ninguna. La del bloque cambia las letras del alfabeto por las del teclado, en
orden: la `a` por la `q`, la `b` por la `w`, y así. Escribir:

- `cifrado`, que recibe una clave y un texto, y devuelve el texto con cada carácter cambiado por su
  valor en la clave; los que no son claves, como el espacio, quedan como están;
- `descifrado`, que recibe la clave y un texto cifrado con ella, y devuelve el texto original;
- `letra-predominante`, la letra que más aparece en un texto, sin contar espacios ni signos; en un
  empate, la primera en el alfabeto;
- `sustitucion-propuesta`, una tabla con un solo par, que lleva la letra más frecuente de un texto
  cifrado a la `e`, la letra más frecuente del castellano.

`frecuencias`, de la sección, e `inversa`, de las relaciones, ya están escritas.

<small>Fuentes: FA02-P1-14 (MIT 6.001, otoño de 2002).</small>
:::

[Solución del ejercicio 3-9-31](./soluciones-3-9.md#ejercicio-3-9-31)

::: ejercicio 3-9-32 Extraterrestres
**(2)** Los colonos de una estación espacial dicen cómo prefieren su vivienda. La base `colonos` es una
tabla que a cada nombre le asigna sus preferencias, y las preferencias son otra tabla, de atributos a
valores: `(zorg (clima . frio) (gravedad . baja) (luz . tenue))` es el par de Zorg. Una **consulta**
también es una tabla de atributos a valores, y el valor `*` es un **comodín**, que acepta cualquier
valor, aunque el colono no tenga ese atributo. Escribir:

- `cumple?`, que dice si unas preferencias cumplen todas las condiciones de una consulta;
- `que-cumplen`, los nombres de los colonos de una base que cumplen una consulta, en el orden de la
  base;
- `consulta-canonica`, la forma canónica de una consulta: sin las condiciones con comodín, y con las
  demás ordenadas por el nombre del atributo;
- `equivalentes?`, que dice si dos consultas tienen la misma forma canónica.

<small>Fuentes: ST98-PS4-C1, ST98-PS4-T4 (MIT 6.001, primavera de 1998).</small>
:::

[Solución del ejercicio 3-9-32](./soluciones-3-9.md#ejercicio-3-9-32)

::: ejercicio 3-9-33 Bases de datos con listas
**(2)** Una tostadería guarda sus cafés en una base: una lista de registros, cada uno con el nombre, el
origen, el tueste y el precio por kilo, como `(cumbre etiopia claro 6900)`. El constructor `cafe`,
sus selectores y la base `cafes` ya están escritos, y también `frecuencias` y sus funciones, de la
sección. Escribir:

- `precio-de`, el precio de un café de la base, o `#f` si no está;
- `de-origen`, los nombres de los cafés de un origen, en el orden de la base;
- `el-de-menor-precio`, el nombre del café más barato de una base no vacía; en un empate, el primero de la
  base;
- `cantidad-por-origen`, la tabla que a cada origen le asigna cuántos cafés de la base son de ese
  origen.

<small>Fuentes: FT96-PS5-P1, ST97-PS5 (MIT 6.001, 1996 y 1997).</small>
:::

[Solución del ejercicio 3-9-33](./soluciones-3-9.md#ejercicio-3-9-33)

::: ejercicio 3-9-34 Notas en letras
**(2)** Las notas de un curso son conceptos, escritos con una letra: `s` (sobresaliente) vale 10
puntos, `d` (distinguido) 8, `b` (bueno) 6, `a` (aprobado) 4 e `i` (insuficiente) 2, según la tabla
`puntos-por-letra`. Una `x` marca una evaluación a la que el alumno faltó: no está en la tabla y no
cuenta. Escribir `promedio-de-letras`, el promedio de los puntos de las notas que están en la tabla, y
`letra-del-promedio`, la letra que corresponde a un promedio según la tabla de intervalos
`letras-por-minimo`: la de la primera fila cuyo mínimo no supera el promedio. `(promedio-de-letras
'(s b x d))` vale 8, y `(letra-del-promedio 8)`, `d`.

<small>Fuentes: TSPL-3.6-ej1.</small>
:::

[Solución del ejercicio 3-9-34](./soluciones-3-9.md#ejercicio-3-9-34)

::: predecir 3-9-35 assoc como member
**(2)** `member` devuelve la cola de una lista que empieza en el elemento buscado; `assoc`, el par de
una tabla cuya clave es la buscada. Con `l` igual a `(a b c d)`, predecir el valor de cada fila, y
después escribir dos tablas: una de un solo par, y otra con un par por cada elemento de `l`, con las
que `assoc` devuelve lo mismo que `member`.

<small>Fuentes: CS3-sp92-mt1-P4b.</small>
:::

::: ejercicio 3-9-35 assoc como member
Escribir `sufijos-no-vacios`, los sufijos de una lista que no son la lista vacía, del más largo al más
corto: `(sufijos-no-vacios '(a b c))` vale `((a b c) (b c) (c))`. Usados como tabla, hacen que
`(assoc x (sufijos-no-vacios l))` valga lo mismo que `(member x l)` para cualquier `x`.
:::

[Solución del ejercicio 3-9-35](./soluciones-3-9.md#ejercicio-3-9-35)

::: ejercicio 3-9-36 Comisiones de vendedores
**(2)** Una casa de electrodomésticos paga a sus vendedores un porcentaje de lo que venden. La tabla
`articulos` asocia cada artículo con la lista `(precio porcentaje)`, y cada venta es una lista
`(vendedor articulo cantidad)`. Escribir `comision-de-venta`, la comisión de una venta, y `comisiones`,
la tabla que asocia a cada vendedor la suma de las comisiones de sus ventas, con un par por vendedor,
en cualquier orden.

<small>Fuentes: FRSF-varios-ej1, FRSF-guia2-ej42.</small>
:::

[Solución del ejercicio 3-9-36](./soluciones-3-9.md#ejercicio-3-9-36)

::: ejercicio 3-9-37 Una matriz rala
**(2)** Una matriz se escribe como lista de filas, y cada fila como lista de números; filas y columnas
se numeran desde 1. Cuando casi todos sus elementos son 0, conviene guardar solo los otros, en una
tabla `((fila columna) . valor)`. Escribir `compacta`, que pasa de la lista de filas a la tabla, en el
orden de las filas y de las columnas; `elemento`, el valor de una fila y una columna en la tabla, 0 si
no está; y `con-elemento`, una tabla nueva con un valor en una fila y una columna, que quita el par si
el valor es 0.

<small>Fuentes: FRSF-parcial-2C2018-ej4, FRSF-guia2-ej34.</small>
:::

[Solución del ejercicio 3-9-37](./soluciones-3-9.md#ejercicio-3-9-37)

::: predecir 3-9-40 Un clasificador por reglas
**(2)** `plan-con-cond` decide qué hacer en un día según el cielo, el viento y la temperatura, con un
`cond`. Predecir el plan de cada día, y después contar cuántas filas tendría una tabla que nombrara
cada día posible.

<small>Fuentes: DP-4.2-2.</small>
:::

::: ejercicio 3-9-40 Un clasificador por reglas
La misma decisión, como dato: una lista de reglas `(condiciones . plan)`, con una condición por rasgo,
que es un valor o el símbolo `cualquiera`. Escribir `coincide?`, que dice si un rasgo cumple una
condición; `cumple?`, que dice si cada rasgo de una lista cumple la condición de su misma posición; y
`categoria-de`, la categoría de la primera regla que los rasgos cumplen, o un valor por omisión si no
cumplen ninguna.
:::

[Solución del ejercicio 3-9-40](./soluciones-3-9.md#ejercicio-3-9-40)

::: predecir 3-9-41 Recursión en la auxiliar por talle
**(2)** `talle-en-cascada` decide el talle de un saco según el contorno de pecho, con una cláusula por
talle. Predecir el talle de cada medida: ¿qué pasa en el borde entre dos rangos?

<small>Fuentes: DP-7.1-3.</small>
:::

::: ejercicio 3-9-41 Recursión en la auxiliar por talle
Los rangos de los talles son contiguos: cada uno empieza donde termina el anterior. Alcanza entonces
con una tabla de pares `(hasta . talle)`, en orden, y el comienzo del primero. Escribir `talle-desde`,
el talle de una medida según una tabla de rangos cuyo primer rango empieza en `desde`, o `sin-talle`;
debe ser recursiva, y pasar el final de un rango como comienzo del siguiente. Con ella, escribir
`talle-de-saco`, que da el mismo talle que `talle-en-cascada`.
:::

[Solución del ejercicio 3-9-41](./soluciones-3-9.md#ejercicio-3-9-41)

::: ejercicio 3-9-42 Validar números romanos
**(2)** El ejercicio 3-7-31 calcula el valor de un número romano sin revisar que esté bien escrito:
`(i i i i)` da 4 y `(i c)` da 99. Un autómata lo revisa. Para los números del 1 al 99, la tabla
`transiciones-de-decenas` ya tiene las filas de las decenas y las que pasan de las decenas a las
unidades. Escribir:

- `transiciones-de-unidades`, las filas que faltan: las de las unidades, que repiten el patrón de las
  decenas con `i`, `v` y `x` en lugar de `x`, `l` y `c`;
- `finales-romanos`, los estados en que un número puede terminar;
- `romano-valido?`, que dice si una lista de símbolos es un número romano bien escrito, con el
  aceptador `aceptada?` del ejercicio 3-9-22;
- `valor-si-bien-escrito`, el valor del número, con `valor-romano` de 3-7-31, o `#f` si no está bien
  escrito.

<small>Fuentes: UA06-C3-E5.</small>
:::

[Solución del ejercicio 3-9-42](./soluciones-3-9.md#ejercicio-3-9-42)

## Dificultad (3)

::: ejercicio 3-9-38 Ventas de computadoras
**(3)** Un comercio arma computadoras. La tabla `precios` da el precio de cada componente, y cada venta
es una lista `(vendedor mes componentes)`, donde la lista de componentes puede repetir alguno.
Escribir:

- `precio-de-maquina`, la suma de los precios de una lista de componentes;
- `veces-vendido`, cuántas unidades de un componente se vendieron en todas las máquinas;
- `total-del-mes` y `total-del-vendedor`, lo que suman las máquinas vendidas en un mes, o por un
  vendedor;
- `importes-del-mes`, la tabla que asocia a cada vendedor lo que vendió en un mes, en cualquier orden;
- `vendedor-del-mes`, el que más vendió en un mes, en pesos: si dos empatan, el primero en orden
  alfabético, y `#f` si nadie vendió.

<small>Fuentes: FRBA08-G5-1.</small>
:::

[Solución del ejercicio 3-9-38](./soluciones-3-9.md#ejercicio-3-9-38)

::: ejercicio 3-9-39 Relaciones finitas
**(3)** Una relación es un conjunto de pares `(a . b)`, como en el ejemplo de la sección. Escribir sus
operaciones:

- `imagen-de`, los segundos de los pares cuyo primero es un elemento dado;
- `dominio-de-relacion`, los primeros de los pares, sin repetir;
- `compuesta`, la relación de los pares `(a . c)` tales que `a` se relaciona con algún `b` en la
  primera relación, y ese `b` con `c` en la segunda, sin repetir;
- `vinculados?`, que dice si dos elementos están relacionados en cualquiera de los dos órdenes, para
  una tabla que anota cada pareja una sola vez;
- `simetrica?`, que dice si el invertido de cada par también está en la relación;
- `cierre-simetrico`, la relación con los invertidos de sus pares agregados, sin repetir.

El enunciado del bloque dice el orden de cada resultado. `inversa` y `par-invertido`, del ejemplo, ya
están escritas.

<small>Fuentes: ML-4.92, DP-5.2-4, DP-5.2-5.</small>
:::

[Solución del ejercicio 3-9-39](./soluciones-3-9.md#ejercicio-3-9-39)
