# Práctica de la sección 2.5

Ejercicios de la sección «[2.5 Definir funciones](./seccion-2-5.md)» del
[capítulo 2](./index.md). Los dos marcados con ★, «Conjunción e implicación por enumeración» y «¿Es
primo?», están en el texto de la sección. Los de esta página están ordenados por dificultad, y son
más de los que caben en la semana: el recorrido sugerido es **2-5-03**, **2-5-05** y **2-5-15**, unos
sesenta minutos en total. El resto es práctica optativa, con solución y pruebas: los de geometría
(2-5-19 a 2-5-23, 2-5-31 y 2-5-32) siguen un hilo propio, de menor a mayor, que termina en la
clasificación de los cuadriláteros. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-2-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve). Los
bloques traen la firma de cada función, como en la sección 2.4. Varios enunciados piden no usar
ciertas formas (sin `if`, sin `<`); Verificar comprueba los valores, pero no mira qué formas se
usaron: la solución de cada uno dice qué queda sin comprobar.

## Dificultad (1)

::: ejercicio 2-5-03 Mínimo de tres
**(1)** Escribir `menor`, el menor de dos números, por casos, y `menor-de-tres`, el menor de tres,
por composición de `menor`. La solución compara esta versión con otra hecha solo con `if`
anidados.

<small>Fuentes: UA-P02-E3, MIC-9.1.</small>
:::

[Solución del ejercicio 2-5-03](./soluciones-2-5.md#ejercicio-2-5-03)

::: ejercicio 2-5-04 Reutilizar una función
**(1)** El bloque trae `celsius`, del ejercicio 1-5-02, y los pesos de las tareas del ejercicio
1-5-35. Escribir `hace-frio?`, que responde si una temperatura en grados Fahrenheit está por debajo
de 10 °C, y `peso-de-la-tarea`, el peso de la tarea número `k`, reutilizando esas funciones sin
repetir sus cuentas.

<small>Fuentes: FRBA-G1-E8, CS2500-S23-HW1-6.</small>
:::

[Solución del ejercicio 2-5-04](./soluciones-2-5.md#ejercicio-2-5-04)

::: ejercicio 2-5-05 Año bisiesto
**(1)** Un año es bisiesto si es múltiplo de 4, salvo los múltiplos de 100 que no son múltiplos de
400: 2024 y 2000 lo son, 1900 y 2026 no. Escribir `bisiesto?` con `multiplo?`, del ejercicio
1-6-01, sin `if` ni `cond`: una sola expresión con `and`, `or` y `not`.

<small>Fuente: FRBA-G1-E5.</small>
:::

[Solución del ejercicio 2-5-05](./soluciones-2-5.md#ejercicio-2-5-05)

::: ejercicio 2-5-06 Dispersión y días
**(1)** Un sensor mide el nivel de un río tres veces por día. Escribir la dispersión de las tres
lecturas, la mayor menos la menor, sin condicionales, extendiendo `max` y `min` de dos argumentos a
tres; y tres predicados para clasificar el día: parejo (dispersión menor que 30), loco (mayor que
100) y normal, definido con los otros dos.

<small>Fuente: FRBA-G1-E10.</small>
:::

[Solución del ejercicio 2-5-06](./soluciones-2-5.md#ejercicio-2-5-06)

::: ejercicio 2-5-07 Notas de dos parciales
**(1)** Con los umbrales como constantes con nombre, escribir tres predicados sin condicionales
(alguna nota muy baja, aprobó, promocionó) y `situacion`, que los compone y devuelve
`promociona`, `aprueba`, `recupera` o `recursa`.

<small>Fuente: FRBA-G3-E4.</small>
:::

[Solución del ejercicio 2-5-07](./soluciones-2-5.md#ejercicio-2-5-07)

::: ejercicio 2-5-08 Polígono regular
**(1)** Para un polígono regular de `n` lados de largo `lado`, escribir el perímetro, el ángulo
central, la apotema y el área, cada una con la anterior. Las pruebas comparan con una tolerancia,
porque la apotema usa la tangente.

<small>Fuente: UCO-P1-E9.</small>
:::

[Solución del ejercicio 2-5-08](./soluciones-2-5.md#ejercicio-2-5-08)

::: ejercicio 2-5-09 Códigos por enumeración
**(1)** Cada provincia argentina tiene una letra como código. Escribir `codigo-del-noa`, que da con
`case` la letra de cada provincia del noroeste, y `#f` para cualquier otra.

<small>Fuente: UCO-P2-E3.</small>
:::

[Solución del ejercicio 2-5-09](./soluciones-2-5.md#ejercicio-2-5-09)

::: predecir 2-5-10 Lo que viene de la plantilla
**(1)** Dos funciones escritas con la plantilla de un natural. Predecir dos valores de cada una, y
después elegir, para cada parte de su código, si viene **de la plantilla**, y sería igual en
cualquier función sobre los naturales, o **de esta función**, y es lo que la distingue de las
demás.

<small>Fuente: COMP210-S03-Ex1-1.</small>
:::

[Solución del ejercicio 2-5-10](./soluciones-2-5.md#ejercicio-2-5-10)

::: predecir 2-5-11 Menor, igual y par
**(1)** Antes de escribir las comparaciones, predecir tres valores de `<`, la primitiva. El tercero
es el caso que más cuesta.

<small>Fuentes: TLS-menor, TLS-igual, TLS-even?.</small>
:::

::: ejercicio 2-5-11 Menor, igual y par
Escribir, sin `<`, `>`, `<=`, `>=` ni `=`: `menor?`, que compara dos naturales bajándolos de a uno
hasta que alguno llegue a 0; `mayor?`, por composición con `menor?`; `igual?`, con las dos
anteriores; y `par?`, con `quotient`, `*` e `igual?`.
:::

[Solución del ejercicio 2-5-11](./soluciones-2-5.md#ejercicio-2-5-11)

::: ejercicio 2-5-12 Doble y factorial, desde la torre
**(1)** El bloque trae la torre del ejercicio 1-8-05: sucesor, predecesor, suma con sucesores y
producto con sumas. Escribir `doble` solo con `sucesor`, `predecesor` y `zero?`, y `factorial` con
`producto-por-sumas`, sin `+` ni `*`.

<small>Fuentes: CS2500-S23-Lab6-4, CS2500-S23-Lab6-9.</small>
:::

[Solución del ejercicio 2-5-12](./soluciones-2-5.md#ejercicio-2-5-12)

::: ejercicio 2-5-13 Combinaciones
**(1)** La cantidad de maneras de elegir `k` elementos entre `n` es $\frac{n!}{k!\,(n-k)!}$.
Escribir `combinaciones` por composición del factorial. Una de las pruebas calcula
`(combinaciones 100 50)`, un número de treinta cifras.

<small>Fuente: MITP-ps1-3.</small>
:::

[Solución del ejercicio 2-5-13](./soluciones-2-5.md#ejercicio-2-5-13)

::: ejercicio 2-5-14 Capital que se duplica
**(1)** Un capital crece cada mes una tasa fija. Escribir `meses-hasta`, los meses que tarda en
llegar a un objetivo, con el capital como argumento que crece, y `meses-para-duplicar`. Las
pruebas usan tasas racionales exactas, como 1/100.

<small>Fuente: HtDP2e-ej-457.</small>
:::

[Solución del ejercicio 2-5-14](./soluciones-2-5.md#ejercicio-2-5-14)

::: ejercicio 2-5-33 Número a día de la semana
**(1)** Escribir `nombre-del-dia`, que convierte un número de 1 a 7 en el nombre del día, con el
lunes como día 1, por enumeración; y `habil?`, que responde si el día es de lunes a viernes, por
casos.

<small>Fuente: DP-3.1-4.</small>
:::

[Solución del ejercicio 2-5-33](./soluciones-2-5.md#ejercicio-2-5-33)

::: ejercicio 2-5-34 Año de un conjunto acotado
**(1)** Los mundiales de fútbol de 1978 a 2022 se jugaron cada cuatro años. Escribir
`anio-de-mundial?`, que responde si un año es uno de ellos, y `sede-del-mundial`, que da la sede,
como cadena, por enumeración. Para un año que no es de mundial, la sede no está definida.

<small>Fuente: DP-3.1-15.</small>
:::

[Solución del ejercicio 2-5-34](./soluciones-2-5.md#ejercicio-2-5-34)

::: ejercicio 2-5-35 Respuesta de cuatro grados
**(1)** En un juego se adivina una letra de una palabra secreta de tres letras. Escribir
`apariciones`, cuántas de las tres son la letra, y `respuesta`, que según esa cantidad devuelve
`"nada"`, `"poco"`, `"bastante"` o `"todo"`.

<small>Fuente: DP-4.2-1.</small>
:::

[Solución del ejercicio 2-5-35](./soluciones-2-5.md#ejercicio-2-5-35)

## Dificultad (2)

::: ejercicio 2-5-15 Mayor, con el orden de las preguntas
**(2)** `mayor-con-error?` quiere responder si un natural es mayor que otro, bajando los dos de a
uno, pero hace sus dos preguntas en el orden equivocado. Encontrar el error: definir
`caso-que-falla`, un par `(n . m)` de naturales para el que responde mal. Después, escribir `mayor?`,
la versión corregida. Las pruebas comprueban que `mayor-con-error?` falla en el caso elegido y que
`mayor?` no.

<small>Fuentes: TLS-mayor, DP-Q6.1-4.</small>
:::

[Solución del ejercicio 2-5-15](./soluciones-2-5.md#ejercicio-2-5-15)

::: ejercicio 2-5-16 El cine, otra vez
**(2)** Sobre el cine del ejemplo: definir la sensibilidad de la asistencia al precio como una
constante derivada de otras dos; escribir `mejor-precio`, que elige, entre los precios de una
lista, el de mayor ganancia, para una función de ganancia cualquiera; y otro modelo de costos,
sin costo fijo y con 300 pesos por persona. ¿Cambia el mejor precio?

<small>Fuentes: HtDP2e-ej-28, HtDP2e-ej-29, HtDP2e-ej-30.</small>
:::

[Solución del ejercicio 2-5-16](./soluciones-2-5.md#ejercicio-2-5-16)

::: ejercicio 2-5-17 Pinos
**(2)** El peso de un pino depende de su altura en dos tramos, y una fábrica compra los que pesan
entre 500 y 1200 kg. Escribir el peso, si un peso sirve, y su composición: si un pino de cierta
altura sirve.

<small>Fuente: FRBA-G1-E11.</small>
:::

[Solución del ejercicio 2-5-17](./soluciones-2-5.md#ejercicio-2-5-17)

::: ejercicio 2-5-18 Crecimiento por edad
**(2)** Lo que crece una persona en un año depende de su edad, por tramos. Escribir el crecimiento
de un año, por casos; el crecimiento entre dos edades, por recursión; la altura dentro de un año; y
las alturas en varias edades futuras, con `map`.

<small>Fuente: FRBA-G4-OSL17.</small>
:::

[Solución del ejercicio 2-5-18](./soluciones-2-5.md#ejercicio-2-5-18)

::: ejercicio 2-5-19 Triángulos equiláteros e isósceles
**(2)** Con la distancia del ejercicio 1-5-03, escribir `equilatero?`, que compara los lados con
una tolerancia, y `isosceles?`, que compara las distancias al cuadrado, exactas, solo con `and`,
`or` y `not`.

<small>Fuentes: NAV-9.12, UA-P01-E6b.</small>
:::

::: predecir 2-5-19 Por qué hace falta una tolerancia
Predecir los valores de estas comparaciones de números inexactos y exactos.
:::

[Solución del ejercicio 2-5-19](./soluciones-2-5.md#ejercicio-2-5-19)

::: ejercicio 2-5-20 Áreas desde los vértices
**(2)** Con la distancia euclídea (ejercicio 1-5-27) y la fórmula de Herón (ejercicio 1-7-09),
escribir el área de un triángulo dado por sus vértices; la distancia de un punto a una recta y el
área de un trapecio por sus vértices; y el determinante de una matriz 3 × 3, con el que se calcula
otra vez el área del triángulo, ahora exacta.

<small>Fuentes: UCO-P1-E12, UCO-P1-E15, UCO-P4-E5.</small>
:::

[Solución del ejercicio 2-5-20](./soluciones-2-5.md#ejercicio-2-5-20)

::: ejercicio 2-5-21 Rectas y circunferencias
**(2)** Escribir la posición relativa de dos rectas dadas por sus coeficientes (coinciden,
paralelas, perpendiculares o secantes) y la de dos circunferencias dadas por su centro y su radio,
entre ocho casos, devueltos como símbolos. Los casos más restrictivos van primero.

<small>Fuentes: UCO-P2-E5, UCO-P2-E6.</small>
:::

[Solución del ejercicio 2-5-21](./soluciones-2-5.md#ejercicio-2-5-21)

::: ejercicio 2-5-22 Un punto y tres bolas
**(2)** El rombo, la circunferencia y el cuadrado de «radio» 1 alrededor del origen son los puntos a
distancia 1 con las tres distancias del ejercicio 1-5-27. Escribir cuatro predicados de pertenencia
y `region`, que los reutiliza para decir dónde cae un punto.

<small>Fuente: UCO-P2-E7.</small>
:::

[Solución del ejercicio 2-5-22](./soluciones-2-5.md#ejercicio-2-5-22)

::: ejercicio 2-5-23 Un triángulo por sus ángulos
**(2)** Clasificar un triángulo dado por sus vértices en rectángulo, acutángulo, obtusángulo o
degenerado, sin calcular ningún ángulo: comparando el cuadrado del lado mayor con la suma de los
cuadrados de los otros dos, con números exactos.

<small>Fuente: UCO-P2-E8.</small>
:::

[Solución del ejercicio 2-5-23](./soluciones-2-5.md#ejercicio-2-5-23)

::: ejercicio 2-5-24 César sobre un carácter
**(2)** El cifrado de César corre cada letra `n` lugares en el alfabeto. Escribir el cifrado y el
descifrado de un carácter, con desplazamientos positivos o negativos, mayúsculas conservadas y los
demás caracteres sin cambiar, con cuatro auxiliares chicas y `modulo`. El cifrado vuelve en las
secciones 3.5, sobre una cadena, y 5.9.

<small>Fuente: UA-P02-E2.</small>
:::

[Solución del ejercicio 2-5-24](./soluciones-2-5.md#ejercicio-2-5-24)

::: ejercicio 2-5-25 Cartas
**(2)** Una carta de la baraja española es un símbolo de dos caracteres, el palo y el valor. Escribir
su palo, su valor, el par `(valor . palo)` y la jugada de una mano de tres cartas: trío, pareja o
nada, con el valor repetido.

<small>Fuentes: UA-P02-E6a, UA-P02-E6b.</small>
:::

[Solución del ejercicio 2-5-25](./soluciones-2-5.md#ejercicio-2-5-25)

::: ejercicio 2-5-26 Fechas
**(2)** Con las fechas como listas `(dia mes anio)` y `bisiesto?` del ejercicio 2-5-05: el nombre
del mes, el mes siguiente, los días de un mes, la estación, dos formatos de cadena, el número de
día dentro del año, los días entre dos fechas del mismo año y la conversión inversa.

<small>Fuentes: C211-24-ps4, DP-3.1-3.</small>
:::

[Solución del ejercicio 2-5-26](./soluciones-2-5.md#ejercicio-2-5-26)

::: ejercicio 2-5-27 Divisores, amigos y perfectos
**(2)** Escribir la suma de los divisores propios de un número, con la plantilla de un natural sobre
el candidato a divisor; `amigos?`, como 220 y 284; y `perfecto?`, por composición: un número
perfecto es amigo de sí mismo.

<small>Fuentes: UCO13-P3-E8, FRSF-ejemplos-perfecto.</small>
:::

[Solución del ejercicio 2-5-27](./soluciones-2-5.md#ejercicio-2-5-27)

::: ejercicio 2-5-28 Extender a los enteros
**(2)** Extender por casos dos funciones de los naturales: la suma con sucesores, a dos enteros
cualesquiera, y la potencia de la sección, a exponentes negativos, con resultados racionales
exactos.

<small>Fuentes: ML-1.9, ML-1.7.</small>
:::

[Solución del ejercicio 2-5-28](./soluciones-2-5.md#ejercicio-2-5-28)

::: ejercicio 2-5-29 Ackermann
**(2)** Escribir una variante de la función de Ackermann, dada por cuatro ecuaciones, con una
cláusula del `cond` por ecuación, y su contrato. ¿Por qué termina, si su segunda llamada recursiva
recibe un número que puede ser enorme?

<small>Fuentes: UCO13-P3-E10, UNAM-P2-E1, COMP210-S03-Lab10.</small>
:::

[Solución del ejercicio 2-5-29](./soluciones-2-5.md#ejercicio-2-5-29)

::: ejercicio 2-5-30 Torre de potencias
**(2)** Escribir `torre`, que eleva `x` a sí mismo `n` veces, agrupando desde arriba, con la
plantilla de un natural sobre `n`. Los resultados crecen muy rápido: `(torre 2 5)` tiene casi
veinte mil cifras.

<small>Fuente: 6090-Q1-7.</small>
:::

[Solución del ejercicio 2-5-30](./soluciones-2-5.md#ejercicio-2-5-30)

## Dificultad (3)

::: ejercicio 2-5-31 Trapecio y rombo desordenados
**(3)** Los cuatro vértices de un trapecio, o de un rombo, llegan en cualquier orden. Escribir el
área de cada uno, deduciendo antes cuáles son las bases del trapecio y cuáles las diagonales del
rombo, con los predicados del ejercicio 1-6-35 y las áreas del 2-5-20.

<small>Fuentes: UCO-P2-E10, UCO-P2-E11.</small>
:::

[Solución del ejercicio 2-5-31](./soluciones-2-5.md#ejercicio-2-5-31)

::: ejercicio 2-5-32 Cuadriláteros
**(3)** El cierre de la sección: clasificar el cuadrilátero convexo que forman cuatro puntos entre
diez tipos, del cuadrado al trapezoide, devueltos como símbolos. Los casos se ordenan del más
restrictivo al menos.

<small>Fuente: UCO-P2-E12.</small>
:::

[Solución del ejercicio 2-5-32](./soluciones-2-5.md#ejercicio-2-5-32)
