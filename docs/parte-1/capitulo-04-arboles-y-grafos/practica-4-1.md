# Práctica de la sección 4.1

Ejercicios de la sección «[4.1 Registros y variantes](./seccion-4-1.md)» del
[capítulo 4](./index.md). Los dos marcados con ★, «La hora del día en dos representaciones» y
«Figuras», están en el texto de la sección. Los de esta página están ordenados por dificultad, y son
más de los que caben en la semana: el recorrido sugerido es **4-1-06**, **4-1-12** y **4-1-19**,
unos veinticinco minutos en total. El resto es práctica optativa, con solución y pruebas. Las
soluciones, explicadas paso a paso, están en la [página de soluciones](./soluciones-4-1.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Salvo que el enunciado diga otra cosa, un registro es una lista cuyo primer elemento es su etiqueta,
como `(punto 3 4)`, con un constructor `crea-…`, un selector por campo y un predicado, y una variante
es un registro con su propia etiqueta. Varios ejercicios dan ya escritos registros del texto (el
punto, el empleado, el resultado que es un número o un error) para usarlos como piezas. Cuando un
enunciado pide usar «solo» el constructor y los selectores, Verificar suele repetir las pruebas con
otra representación: el código que respeta la regla de oro pasa con las dos.

## Dificultad (1)

::: ejercicio 4-1-03 El juego con tres montones
**(1)** El juego del texto, ahora con tres montones. Un par guarda solo dos cosas, pero una de ellas
puede ser otro par: el estado de montones `a`, `b` y `c` es `(c . (a . b))`, con el tercer montón en
el `car` y los otros dos en un par del `cdr`. `crea-estado` y `fichas-en` ya están escritos. Usando
solo esas dos funciones, escribir `estado-sin-fichas` (el estado que queda al sacar `cantidad` fichas
de un montón), `total-de-fichas` y `texto-de-estado`, la cadena
`"montón 1: 3, montón 2: 5, montón 3: 7"`. Después, corregir `estado-tras-la-computadora`, la jugada
fija de la computadora, que saca una ficha del primer montón que tenga alguna: está copiada de la
versión de dos montones, y con tres falla. Verificar prueba las cuatro funciones con esta
representación y con otra, un número de tres cifras.

<small>Fuentes: CA-ej-nim-tres-pilas, CA-6.11, CA-6.12.</small>
:::

::: predecir 4-1-03 El juego con tres montones
Con la representación del ejercicio y la jugada de la computadora todavía sin corregir, predecir el
valor de cada fila.
:::

[Solución del ejercicio 4-1-03](./soluciones-4-1.md#ejercicio-4-1-03)

::: predecir 4-1-04 Qué genera cada definición
**(1)** Las definiciones de abajo escriben cuatro clases de registros con las convenciones de la
sección. Clasificar cada nombre: ¿es un constructor, un selector, el predicado del tipo u otra
función? Después, nombrar la idea que deja usar un dato sin saber cómo se guarda.

<small>Fuentes: HtDP2e-ej-65, CS2500-S23-HW4-1, CS2500-S23-Lab3-1, CS3-sp01-f-P6d.</small>
:::

::: ejercicio 4-1-04 Qué genera cada definición
Una escuela tiene un nombre corto, como `"ENS 32"`, un nombre completo y una matrícula, la cantidad
de alumnos. Escribir su constructor `crea-escuela`, sus tres selectores (`escuela-nombre-corto`,
`escuela-nombre-completo` y `escuela-matricula`) y su predicado `escuela?`, con las convenciones de
la sección.

<small>Fuentes: CS3-fa04-mt1-P3a, CS3-fa04-mt1-P3b, CS3-fa04-mt1-P3c.</small>
:::

[Solución del ejercicio 4-1-04](./soluciones-4-1.md#ejercicio-4-1-04)

::: ejercicio 4-1-05 Tres ejemplos de cada dato
**(1)** Para cada una de ocho definiciones de datos (un teléfono, una fecha, una pista de música,
una entrega de ejercicios, el estado de un juego, un color de semáforo, una temperatura y una
coordenada), escribir una lista con tres ejemplos distintos que la cumplan. Cuando la definición
tiene variantes o casos especiales, los tres ejemplos los cubren: una entrega sin ejercicios, otra
con uno y otra con varios; un juego terminado; los dos bordes del intervalo de temperaturas; una
coordenada de cada variante.

<small>Fuentes: HtDP2e-ej-66, HtDP2e-ej-72, HtDP2e-ej-76, HtDP2e-ej-79, HtDP2e-ej-105,
HtDP2e-ej-199, CS2500-F16-Ex1-1, CS2500-F17-Ex1-2, CS2500-S23-Lab3-2, CS2500-S23-HW6-6,
CS2500-S23-Lab8-mp5.</small>
:::

::: predecir 4-1-05 Tres ejemplos de cada dato
Con la definición de coordenada del ejercicio, decidir si cada dato es una coordenada.

<small>Fuente: CS2500-F16-Ex1-2.</small>
:::

[Solución del ejercicio 4-1-05](./soluciones-4-1.md#ejercicio-4-1-05)

::: predecir 4-1-06 Valores, selectores y errores
**(1)** Con las definiciones de abajo, predecir el valor de cada fila: primero, selectores sobre
registros simples y anidados, algunos aplicados al registro equivocado; después, los pasos de la
traza de `(distancia-al-origen (crea-punto 1 2))`. Al final, decidir si cada expresión ya es un
valor, se evalúa a un valor o da un error.

<small>Fuentes: HtDP2e-ej-127, HtDP2e-ej-126, HtDP2e-ej-71, HtDP2e-ej-63.</small>
:::

[Solución del ejercicio 4-1-06](./soluciones-4-1.md#ejercicio-4-1-06)

::: predecir 4-1-07 Una entrada de personal
**(1)** Una entrada de personal es una lista de tres elementos: la lista del apellido y los nombres
de pila, el salario y el puesto. Con la entrada `e` de abajo, escribir con `car` y `cdr` la
expresión que llega a cada dato.

<small>Fuentes: Q1-7, Q1-8, FA02-Q1-10.</small>
:::

::: ejercicio 4-1-07 Una entrada de personal
Escribir el constructor `crea-entrada`, que recibe el apellido, la lista de nombres de pila, el
salario y el puesto, y los selectores `entrada-apellido`, `entrada-nombres`, `entrada-salario` y
`entrada-puesto`, para la representación de arriba. Después, con los selectores, `primer-nombre`:
el primero de los nombres de pila.

<small>Fuentes: Q1-7, Q1-8, Q1-6, FA02-Q1-9, HtDP2e-ej-69, HtDP2e-ej-68.</small>
:::

[Solución del ejercicio 4-1-07](./soluciones-4-1.md#ejercicio-4-1-07)

::: ejercicio 4-1-08 Un zoológico
**(1)** Un animal del zoológico es `(animal nombre especie edad comidas)`: su nombre, su especie (un
símbolo), su edad en años y la lista de las horas del día en que come. El constructor, los
selectores, el predicado y la plantilla ya están escritos. Escribir `animal-envejecido` (el animal
un año después), `hora-de-comer?` (si come a la hora dada), `edad-perruna` (su edad en «años de
perro», siete por cada año) y `cria-de`, una cría del animal con el nombre dado: la misma especie y
las mismas comidas, y 0 años. Ninguna modifica el animal que recibe.

<small>Fuentes: CS2500-S23-Lab3-3, CS2500-S23-Lab3-9, CS2500-S23-Lab3-12, CS2500-S23-Lab3-13,
CS2500-S23-Lab3-14, CS2500-S23-Lab3-15.</small>
:::

[Solución del ejercicio 4-1-08](./soluciones-4-1.md#ejercicio-4-1-08)

::: ejercicio 4-1-09 Registros chicos con su plantilla
**(1)** Ocho registros chicos, con su constructor, sus selectores y su predicado ya escritos. Escribir
una función para cada uno, empezando por la plantilla del registro:

- `apaisada?`: si una foto es más ancha que alta;
- `distancia-al-origen-3d`: la distancia al origen de un punto del espacio;
- `horas-mensuales`: las horas de un ayudante en un mes de cuatro semanas;
- `precio-final`: el precio de un artículo, con su descuento en por ciento;
- `doctorando-con-subsidio`: el mismo doctorando con otro subsidio;
- `de-coleccion?`: si una obra es un tomo de una colección;
- `puede-ser-titular?`: si un docente tiene diez años de antigüedad o más;
- `edad-del-vehiculo`: los años de un vehículo en un año dado.

<small>Fuentes: CS2500-S23-Lab3-4, CS2500-S23-Lab3-5, CS2500-S23-Lab3-6, CS2500-S23-Lab3-7,
CS2500-S23-Lab3-8, CS2500-S23-Lab3-10, CS2500-S23-Lab3-11, HtDP2e-mp-5.8, C211-24-lab4.</small>
:::

[Solución del ejercicio 4-1-09](./soluciones-4-1.md#ejercicio-4-1-09)

::: ejercicio 4-1-10 Puntos y vectores
**(1)** Un punto del plano es también un vector: la flecha que va del origen al punto.

- **A.** Con el punto del texto, y usando solo `crea-punto`, `punto-x` y `punto-y`, escribir
  `suma-de-puntos`, `resta-de-puntos`, `punto-escalado` (el vector multiplicado por un número),
  `punto-rotado` (girado un cuarto de vuelta en sentido contrario a las agujas del reloj),
  `distancia-manhattan` (la distancia al origen caminando por calles, $|x| + |y|$) y `punto-movido`,
  el punto movido una distancia en una dirección: `arriba`, `abajo`, `izquierda` o `derecha`.
- **B.** Un vector del espacio se arma con `crea-vector-3d` y se lee con `vector-3d-x`,
  `vector-3d-y` y `vector-3d-z`. Escribir primero, solo con esas cuatro funciones, `suma-3d`,
  `producto-escalar` y `escalado-3d`; después, elegir una representación y escribir el constructor y
  los selectores.

Verificar prueba la parte A con el punto del texto y con otra representación, y la parte B solo a
través de los selectores.

<small>Fuentes: L8-ej7, CA-6.23, HtDP2e-ej-64, HtDP2e-mp-5.6-b, CS2500-S23-Lab10-4, L8-ej6.</small>
:::

[Solución del ejercicio 4-1-10](./soluciones-4-1.md#ejercicio-4-1-10)

::: ejercicio 4-1-11 Listas de registros
**(1)** La recursión del capítulo 3, sobre listas cuyos elementos son registros: puntos del texto,
teléfonos `(telefono area numero)` y ciudades `(ciudad nombre latitud longitud)`, con sus
constructores y selectores ya escritos. Escribir:

- `suma-de-abscisas`: la suma de las abscisas de una lista de puntos;
- `puntos-subidos`: la lista con cada punto una unidad más arriba;
- `puntos-en-el-rectangulo`: los puntos que caen en el rectángulo de esquinas `(0, 0)` y
  `(ancho, alto)`, bordes incluidos;
- `telefonos-con-area`: la lista de teléfonos con el código de área viejo cambiado por el nuevo;
- `distancia-entre`: la distancia entre dos ciudades, la raíz de la suma de los cuadrados de las
  diferencias de latitud y de longitud;
- `ciudad-mas-cercana`: la ciudad de una lista no vacía más cercana a una latitud y una longitud.

<small>Fuentes: HtDP2e-ej-167, HtDP2e-ej-168, HtDP2e-ej-169, HtDP2e-ej-170,
PY-sp22-lab12.city.</small>
:::

[Solución del ejercicio 4-1-11](./soluciones-4-1.md#ejercicio-4-1-11)

::: ejercicio 4-1-12 Un intervalo y un par ordenado
**(1)** Dos tipos que se usan por su interfaz.

- **A.** Un intervalo se arma con `crea-intervalo`, a partir de sus dos extremos, y se lee con
  `intervalo-inferior` e `intervalo-superior`, ya escritos. Escribir, usando solo esas tres
  funciones, `centro-del-intervalo` (el punto medio) y `mitad-derecha`, el intervalo que va del
  centro al extremo superior.
- **B.** Una pareja guarda dos números, y se lee con `menor` y `mayor`. Escribirla dos veces, como
  una lista `(pareja a b)`: `crea-pareja`, `menor` y `mayor`, que ordenan los dos números al
  construir, y `crea-pareja-b`, `menor-b` y `mayor-b`, que los guardan como llegan y eligen al
  seleccionar. Escribir también `amplitud`, la diferencia entre el mayor y el menor, usando solo
  `crea-pareja`, `menor` y `mayor`.

Verificar prueba la parte A con otra representación del intervalo, y `menor`, `mayor` y `amplitud`
con las dos versiones de la pareja.

<small>Fuentes: CA-6.22, CA-7.45.</small>
:::

[Solución del ejercicio 4-1-12](./soluciones-4-1.md#ejercicio-4-1-12)

::: ejercicio 4-1-13 Muñecas rusas
**(1)** Una matrioska, la muñeca rusa, es maciza, `(maciza color)`, y no se abre, o es hueca,
`(hueca color interior)`, y adentro tiene otra matrioska. Los colores son cadenas, y los
constructores, los selectores y los predicados ya están escritos. Escribir `colores`, la lista de los
colores de afuera hacia adentro; `texto-de-colores`, los mismos colores en una cadena, separados por
una coma y un espacio, como `"verde, azul, rojo"`; y `color-del-centro`, el color de la muñeca
maciza, la de más adentro.

<small>Fuentes: HtDP2e-ej-154, HtDP2e-ej-155.</small>
:::

[Solución del ejercicio 4-1-13](./soluciones-4-1.md#ejercicio-4-1-13)

::: ejercicio 4-1-14 Pelotas en movimiento
**(1)** Una pelota se mueve por una pantalla de 400 por 300, con el origen abajo a la izquierda. Su
posición es un punto, y su velocidad, `(velocidad dx dy)`, dice cuánto se mueve en cada tic del reloj:
`dx` a la derecha y `dy` hacia arriba. Una pelota es `(pelota posicion velocidad)`, un registro con
registros adentro. Los registros ya están escritos, y solo se piden las funciones que calculan el
estado siguiente, sin animación.

- **A.** Escribir `fuera-de-pantalla?`, que dice si la pelota salió de la pantalla; el borde todavía
  es pantalla.
- **B.** `punto-movido` y `pelota-movida` ya están escritas, y la segunda usa a la primera. Escribir
  sus casos de prueba: `casos-de-punto-movido`, una lista de casos `(punto velocidad resultado)`, y
  `casos-de-pelota-movida`, una lista de casos `(pelota resultado)`, con los resultados calculados a
  mano. Al menos tres casos en cada lista, y alguno con una velocidad negativa.
- **C.** Escribir `pelota-con-gravedad`: la pelota con la velocidad vertical rebajada en `gravedad`
  unidades, en la misma posición.
- **D.** Un anillo, `(anillo centro radio)`, crece una unidad en cada tic. Escribir
  `anillo-agrandado`, el anillo un tic después.
- **E.** Un mundo, `(mundo tiempo pelotas)`, cuenta los tics y tiene una lista de pelotas. Escribir
  `mundo-siguiente`, el mundo un tic después: una unidad más de tiempo y cada pelota movida. La
  plantilla de un mundo está en el código, como comentario.

<small>Fuentes: CS2500-S23-Lab5-6, CS2500-S23-Lab5-9, CS2500-S23-Lab5-10, CS2500-S23-Lab5-11,
HtDP2e-mp-5.4, HtDP2e-ej-67, HtDP2e-mp-5.6-d, HtDP2e-ej-75, CS2500-S23-HW4-3f, CS2500-S23-Lab6-11,
CS2500-S23-Lab8-1, CS2500-S23-Lab8-mp4, CS2500-S23-Lab8-mp6.</small>
:::

::: predecir 4-1-14 Pelotas en movimiento
Antes de programar, escribir tres pelotas con los constructores. Escribir una expresión para cada
pedido.
:::

[Solución del ejercicio 4-1-14](./soluciones-4-1.md#ejercicio-4-1-14)

::: ejercicio 4-1-15 Variantes chicas
**(1)** Cinco tipos con variantes, con todos sus registros ya escritos; `etiqueta` da la etiqueta de
cualquiera de ellos.

- **A.** Un animal del zoológico es un elefante, una boa o una tortuga. Cada uno necesita un lugar:
  el elefante, su volumen; la boa, su largo por su grosor por su grosor; la tortuga, el cubo del
  largo de su caparazón. Escribir `cabe?`, que dice si el animal cabe en una jaula del volumen dado.
- **B.** Escribir `animal?`, `vehiculo?` y `programa?`, que dicen si un valor **cualquiera** es un
  animal, un vehículo de la flota (auto, camioneta o colectivo) o un programa de televisión
  (película o serie).
- **C.** Una película del videoclub es común o clásica. La común pierde `rebaja-anual` pesos de su
  precio base por cada año desde su estreno, pero nunca baja del `piso`; la clásica tiene un precio
  fijo. Escribir `precio-de-pelicula`, su precio en el año dado.
- **D.** `texto-de-mensaje` ya está escrita: un mensaje de un chat es un escrito, un saludo o una foto.
  Escribir `casos-de-texto-de-mensaje`, una lista de casos `(mensaje resultado)`, con uno al menos
  por variante.
- **E.** Escribir `minutos-de-programa`, lo que dura un programa (una serie, todos sus episodios), y
  `sueldo-actual`, el sueldo al final de una historia laboral. Una historia es un número, el sueldo de
  ingreso, o un recorte de un porcentaje sobre una historia anterior, o un ascenso que suma un aumento
  a una historia anterior. Su plantilla está en el código, como comentario.

<small>Fuentes: HtDP2e-ej-103, HtDP2e-ej-104, HtDP2e-ej-113, CS2500-S23-HW4-2, CS2500-F17-Ex1-3,
CS2500-F16-Ex1-4, C211-24-ps6a.</small>
:::

[Solución del ejercicio 4-1-15](./soluciones-4-1.md#ejercicio-4-1-15)

::: ejercicio 4-1-16 Planilla de sueldos
**(1)** El empleado de la sección, `(empleado nombre apellido tarifa horas)`, ya está escrito con su
`sueldo`. Un recibo es `(recibo nombre monto)`, y un puesto, `(puesto empleado sucursal)`, dice en
qué sucursal trabaja un empleado. Fuera del constructor y los selectores, nada de `car` ni `cdr` sobre
un registro (sobre una lista de registros, sí).

- **A.** Escribir `total-de-tarifas`, la suma de las tarifas de una lista de empleados.
- **B.** Escribir `recibos`: un recibo por empleado, con el nombre y el apellido separados por un
  espacio, y el sueldo como monto.
- **C.** Escribir `empleados-con-horas`, que recibe una lista de empleados y otra de horas, y da cada
  empleado con las horas de la misma posición, en un registro nuevo. Si una lista es más larga, lo que
  sobra no se usa.
- **D.** Escribir `sueldo-de-sucursal`, la suma de los sueldos de los empleados de una sucursal, a
  partir de una lista de puestos.

<small>Fuentes: ML-5.3, HtDP2e-ej-166, PF-1..7, ML-5.1.</small>
:::

[Solución del ejercicio 4-1-16](./soluciones-4-1.md#ejercicio-4-1-16)

::: ejercicio 4-1-17 Personas
**(1)** Una persona es `(persona nombre apellido edad)`, con la edad en años; el constructor, los
selectores y el predicado ya están escritos. Escribir `tocayos?`, que dice si dos personas tienen el
mismo nombre; `joven?`, que dice si la persona tiene menos de `edad-de-joven` años; y
`descripcion-de-persona`, la cadena que la describe, como `"Ana Paz, 25 años"`, con `"1 año"` en
singular. La descripción se devuelve, no se muestra.

<small>Fuentes: FRC-U4-e.</small>
:::

[Solución del ejercicio 4-1-17](./soluciones-4-1.md#ejercicio-4-1-17)

::: ejercicio 4-1-18 Etiquetar y reacomodar
**(1)** Un dato etiquetado es un par con la etiqueta en el `car` y el dato en el `cdr`; `etiquetado`,
`etiqueta` y `contenido` ya están escritos.

- **A.** Escribir `lista-etiquetada`, que etiqueta cada elemento de una lista con el mismo tipo:
  `(lista-etiquetada '(3 4) 'numero)` es `((numero . 3) (numero . 4))`.
- **B.** Una videoteca junta películas, `(pelicula titulo director)`, libros, `(libro titulo autor)`,
  y discos, `(disco titulo artista)`. Un nombre es una lista de símbolos: las películas guardan el
  apellido al final, `(lucia ferro)`, y los libros y los discos, al principio, `(duarte elsa)`.
  Escribir `apellido-al-final`, que pasa el apellido del principio al final.
- **C.** Escribir `creador`, el director, el autor o el artista de un artículo, siempre con el
  apellido al final.

<small>Fuentes: CA-9.7, CA-9.8, CA-9.9.</small>
:::

[Solución del ejercicio 4-1-18](./soluciones-4-1.md#ejercicio-4-1-18)

::: ejercicio 4-1-19 Sumar números o errores
**(1)** Un resultado es un número, `(numero valor)`, o un error, `(error motivo)`, como en el ejemplo
del cociente de la sección; sus definiciones ya están escritas.

- **A.** Escribir `suma-de-numeros`, la suma de dos resultados que son números, como resultado. No
  hace falta que funcione con errores.
- **B.** Escribir `suma-de-resultados`, la suma de dos resultados cualesquiera: si alguno es un
  error, la suma es ese error, y si los dos lo son, el primero.
- **C.** Escribir `total-de-resultados`, la suma de una lista de resultados, o su primer error.

<small>Fuentes: ML-5.12, ML-5.27, ML-5.26.</small>
:::

[Solución del ejercicio 4-1-19](./soluciones-4-1.md#ejercicio-4-1-19)

::: ejercicio 4-1-47 Fechas con dos variantes
**(1)** Una fecha tiene tres variantes: la **larga**, con el mes como símbolo,
`(fecha-larga 25 mayo 1810)`; la **corta**, con el mes como número, `(fecha-corta 25 5 1810)`; y la
**desconocida**, `(fecha-desconocida)`, para cuando no se sabe cuál es. En el código, el año se llama
`periodo`: la eñe no puede ir en un nombre. Ya están escritos los constructores, los predicados, los
selectores de la fecha corta, la lista `meses`, `nombre-de-mes` y `numero-de-mes`.

- **A.** Escribir los selectores de la fecha larga: `fecha-larga-dia`, `fecha-larga-mes` y
  `fecha-larga-periodo`.
- **B.** Escribir `fecha-larga-de`, la misma fecha en la variante larga, sea cual sea la variante que
  recibe (una desconocida sigue desconocida), y `fecha-corta-de`, lo mismo en la variante corta.
- **C.** Otro sistema escribe las fechas como listas en el orden mes, día, año: `(7 9 1816)` es el 9
  de julio de 1816. Escribir `fecha-de-lista-mda`, la fecha corta de una de esas listas, o la
  desconocida si el mes no va de 1 a 12 o el día no va de 1 a 31, y `lista-mda`, la lista de una
  fecha conocida en ese orden, con el mes como número.

<small>Fuentes: DP-3.1-5, DP-3.1-6, DP-3.1-7, DP-3.1-8, DP-3.1-9, DP-3.1-10, DP-3.1-11, DP-3.1-12,
DP-3.1-13, DP-3.3-1.</small>
:::

[Solución del ejercicio 4-1-47](./soluciones-4-1.md#ejercicio-4-1-47)

## Dificultad (2)

::: ejercicio 4-1-20 Otra representación y la jugada como dato
**(2)** El estado del juego de dos montones del texto, con la representación de dos cifras (hasta 9
fichas por montón), ya está escrito, con `total-de-fichas`.

- **A.** Escribir `crea-estado-b` y `fichas-en-b`, otra representación: un número de cuatro cifras,
  las dos primeras para el montón 1 y las dos últimas para el montón 2, para montones de hasta 99
  fichas. Verificar prueba las funciones de B y C con las dos representaciones.
- **B.** La tabla de abajo muestra qué hace la `estado-sin-fichas` del texto si se sacan más fichas
  de las que hay. Escribirla de nuevo, para que en ese caso deje el montón vacío, usando solo
  `crea-estado` y `fichas-en`.
- **C.** Una jugada dice cuántas fichas se sacan y de qué montón. Elegir una representación y escribir
  su constructor, `crea-jugada` (con las fichas primero), y sus selectores, `jugada-fichas` y
  `jugada-monton`. Después, escribir `estado-siguiente`, el estado que deja una jugada.

<small>Fuentes: CA-6.4, CA-6.5, CA-6.13.</small>
:::

::: predecir 4-1-20 Otra representación y la jugada como dato
Con la representación de dos cifras y la `estado-sin-fichas` del texto, sin cambios, se sacan 5 fichas
de un montón que tiene 3. Predecir el valor de cada fila.
:::

[Solución del ejercicio 4-1-20](./soluciones-4-1.md#ejercicio-4-1-20)

::: ejercicio 4-1-21 Racionales
**(2)** Un número racional es `(racional n d)`: el numerador `n`, entero, y el denominador `d`,
natural y distinto de 0, sin factores comunes. Los selectores `numerador` y `denominador` ya están
escritos.

- **A.** Escribir `crea-racional`, que arma el racional n/d reducido por el máximo común divisor
  (`gcd`) y con el signo en el numerador; `suma-racional`, `resta-racional`, `producto-racional` y
  `cociente-racional` (el divisor no es 0); `opuesto-racional`, el racional cambiado de signo; y
  `racionales-iguales?`, que dice si dos racionales valen lo mismo. Fuera de `crea-racional`,
  `numerador` y `denominador`, nada de `car` ni `cdr` sobre un racional.
- **B.** `producto-de-todos`, el producto de una lista de racionales, ya funciona, pero mira adentro de
  cada racional con `cadar` y `caddar`. Escribirla de nuevo, solo con la interfaz.

Verificar prueba las dos partes con esta representación y con otra.

<small>Fuentes: ML-5.9, PY-sp22-lab12.rational, TEC-EX-16, 61A-F3.P2, SICP-ej-racionales.</small>
:::

[Solución del ejercicio 4-1-21](./soluciones-4-1.md#ejercicio-4-1-21)

::: ejercicio 4-1-22 Pares clave-valor con dos representaciones
**(2)** Una lista clave-valor guarda pares de una clave y un valor, en orden, y una clave puede
repetirse. Su interfaz tiene cinco funciones: `crea-lista-cv`, que la arma con las claves y los valores
de dos listas del mismo largo; `claves-de` y `valores-de`, que dan las claves y los valores en orden;
`lista-cv-con-par`, la lista con un par más al final; y `primer-valor`, el valor del primer par con
una clave, o `#f` si no hay ninguno. La representación A, ya escrita, es una lista de pares con
punto.

- **A.** Escribir la representación B, dos listas paralelas, `(claves valores)`: `crea-lista-cv-b`,
  `claves-de-b`, `valores-de-b`, `lista-cv-b-con-par` y `primer-valor-b`.
- **B.** Escribir `valores-de-clave`, los valores de todos los pares de una clave, en orden, usando
  solo la interfaz. Verificar la prueba con las dos representaciones.

<small>Fuentes: PY-sp22-hw07.kwlist, ST98-Q1-2.</small>
:::

::: predecir 4-1-22 Pares clave-valor con dos representaciones
Un casillero, con su primera representación y sus usuarios, está en el código de abajo. Se lo cambia
por una segunda representación, que guarda el espacio libre en lugar de la capacidad. Decidir qué
definiciones hay que cambiar para que todo siga funcionando.
:::

[Solución del ejercicio 4-1-22](./soluciones-4-1.md#ejercicio-4-1-22)

::: ejercicio 4-1-23 Alturas en metros y centímetros
**(2)** Una altura se guarda con la etiqueta `altura` y uno o dos componentes, cada uno una lista con
la unidad (`m` o `cm`) y la cantidad; un componente en cero no se escribe: 1 m 75 cm es
`(altura (m 1) (cm 75))`, 2 m es `(altura (m 2))` y 40 cm es `(altura (cm 40))`.

- **A.** Escribir los selectores `altura-metros` y `altura-centimetros`, que dan la cantidad de esa
  unidad, o 0 si el componente no está.
- **B.** Escribir el constructor `crea-altura`, que recibe los metros y los centímetros (de 0 a 99) y
  omite los que valen 0.
- **C.** `diferencia-de-alturas` da lo que le falta a la altura `b` para llegar a la `a`, que no es
  menor que `b`. Su primera cláusula, cuando los centímetros de `a` alcanzan para restar los de `b`,
  ya está escrita. Completar la segunda, la del «préstamo», usando solo el constructor y los
  selectores.

<small>Fuentes: CS3-fa91-mt1-P3b, CS3-fa91-mt1-P3c.</small>
:::

[Solución del ejercicio 4-1-23](./soluciones-4-1.md#ejercicio-4-1-23)

::: ejercicio 4-1-24 Alumnos y notas
**(2)** Las notas de un alumno en una materia son las de dos parciales y las de sus dos
recuperatorios: `(notas (p1 p2) (r1 r2))`. Una nota va de 1 a 10, y `no-rindio` (que vale -1) dice
que esa instancia no se rindió. Un parcial se aprueba con 6 o más, y si se rindió su recuperatorio, la
nota del recuperatorio reemplaza a la del parcial, aunque sea menor. El constructor y los selectores
ya están escritos: `(nota-de-parcial n k)` y `(nota-de-recuperatorio n k)` dan la nota del parcial o
del recuperatorio `k` (1 o 2); un alumno es `(alumno nombre notas)`. Usando solo ellos para leer el
dato, escribir:

- **A.** `nota-final`, la nota que queda para el parcial `k`;
- **B.** `recursa?`, si algún parcial quedó desaprobado;
- **C.** `recupero?`, si aprobó el recuperatorio de un parcial desaprobado;
- **D.** `recupero-de-gusto?`, si rindió el recuperatorio de un parcial que ya tenía aprobado;
- **E.** `recursantes`, los nombres de los alumnos de una lista que recursan.

<small>Fuentes: FRBA-G3-E5, CS2500-F14-Ex1-3a, CS2500-F14-Ex1-3b.</small>
:::

[Solución del ejercicio 4-1-24](./soluciones-4-1.md#ejercicio-4-1-24)

::: ejercicio 4-1-25 Ordenar registros
**(2)** Ordenar listas de registros por inserción, como `ordenada-por-insercion` de la sección 3.6,
que el bloque trae como modelo. Cada orden tiene su comparación: una función auxiliar con nombre que
recibe dos registros. Los jugadores `(jugador nombre puntaje)`, las fechas `(fecha dia mes anio)`, los
mensajes `(mensaje remitente fecha asunto)` y los puntos `(punto x y)` ya tienen su constructor y sus
selectores. Si dos registros empatan, quedan en el orden en que venían. Escribir:

- **A.** `jugadores-por-puntaje`: los jugadores, del puntaje más alto al más bajo.
- **B.** `fecha-anterior?`, si una fecha es anterior a otra, y `mensajes-por-fecha`: los mensajes,
  del más viejo al más nuevo.
- **C.** `sin-tildes`: la cadena con cada vocal con tilde cambiada por la misma sin tilde, según la
  tabla `tildes`; y `mensajes-por-remitente`: los mensajes en el orden alfabético de su remitente, sin
  que las tildes cuenten («Ángela» va antes que «Bruno»).
- **D.** `puntos-por-distancia`: los puntos, del más cercano al origen al más lejano.

<small>Fuentes: HtDP2e-ej-187, HtDP2e-ej-188, NAV-13.1..13.7 (13.3, 13.6 y 13.7).</small>
:::

[Solución del ejercicio 4-1-25](./soluciones-4-1.md#ejercicio-4-1-25)

::: ejercicio 4-1-26 Una colección de canciones
**(2)** Una pista de una colección de música es `(pista titulo album segundos escuchada)`: su título,
su álbum, cuánto dura en segundos y la fecha en que se escuchó por última vez. Las fechas son las del
ejercicio 4-1-25, con `fecha-anterior?`; todo eso, y una colección de ejemplo, ya está escrito.
Escribir:

- **A.** `tiempo-total`: los segundos que dura la colección entera.
- **B.** `pistas-del-album`: las pistas de la colección que son de un álbum dado.
- **C.** `escuchadas-despues`: las pistas de un álbum que se escucharon por última vez después de una
  fecha dada.
- **D.** **(3)** `agrupadas-por-album`: la colección partida en una lista de pistas por álbum, con los
  álbumes en el orden en que aparecen por primera vez, y las pistas de cada uno en el orden de la
  colección.

<small>Fuentes: HtDP2e-ej-200, HtDP2e-ej-202, HtDP2e-ej-203, HtDP2e-ej-204.</small>
:::

[Solución del ejercicio 4-1-26](./soluciones-4-1.md#ejercicio-4-1-26)

::: ejercicio 4-1-27 Trenes
**(2)** Un tren es una lista de vehículos, y un vehículo es una de cuatro variantes: una locomotora,
`(locomotora carbon)`, con las toneladas de carbón que lleva; un coche de pasajeros simple (1 piso) o
doble (2 pisos), `(pasajeros pisos asientos ocupados)`; un coche cama, `(dormitorio camas ocupadas)`;
o un vagón de carga, `(carga capacidad toneladas)`, con las toneladas que admite y las que lleva. Una
lanzadera es `(lanzadera empresa tren)`, y una empresa, `(empresa nombre provincia)`. Los
constructores, los predicados y los selectores ya están escritos. Escribir:

- **A.** `todos-simples?`: si ningún coche de pasajeros tiene dos pisos, para pasar por un puente
  bajo.
- **B.** `asientos-libres`: los asientos sin ocupar de los coches de pasajeros.
- **C.** `plazas`: cuántas personas puede llevar el tren, sumando asientos y camas.
- **D.** `carbon-total`, las toneladas de carbón de sus locomotoras, y `pasajeros-sin-cama`, cuántos
  viajan sentados.
- **E.** `carga-promedio`: las toneladas promedio de sus vagones de carga, o 0 si no tiene ninguno.
- **F.** `plazas-en-provincia`: las plazas de todas las lanzaderas de una lista cuya empresa es de una
  provincia dada.

<small>Fuentes: CS2500-F14-Ex1-4a, CS2500-F14-Ex1-4b, CHI-EJ-4.3, C211-24-lab5.</small>
:::

[Solución del ejercicio 4-1-27](./soluciones-4-1.md#ejercicio-4-1-27)

::: ejercicio 4-1-28 Uniones de números y cadenas
**(2)** Una unión sin etiqueta es un dato de una clase o de otra, y se pregunta cuál con `string?` o
`number?`.

- **A.** Un cohete es la cadena `"en reposo"`, un entero de -3 a -1 (la cuenta regresiva antes del
  despegue) o un número de 0 en adelante (la altura en metros, ya volando). Escribir
  `cohete-siguiente`, el cohete un segundo después: en reposo sigue en reposo, la cuenta regresiva
  avanza uno (después de -1 viene 0, el despegue) y, volando, sube 20 metros.
- **B.** Un semáforo peatonal es la cadena `"pare"` o un entero de 0 a 10, los segundos que quedan
  para cruzar. Escribir `semaforo-siguiente`, el semáforo un segundo después (`"pare"` sigue igual, el
  cruce descuenta un segundo, y después de 0 viene `"pare"`), y `semaforo?`, si un dato cualquiera es
  un semáforo.
- **C.** Escribir `mismo-semaforo?`, si dos semáforos son iguales. Si el primer dato no es un
  semáforo, devuelve el símbolo `primero-invalido`; si el primero lo es pero el segundo no,
  `segundo-invalido`.
- **D.** Una velocidad es `(velocidad x y)`, con las dos componentes positivas, pero `crea-velocidad`
  no lo comprueba. Escribir `crea-velocidad-verificada`, que da la velocidad, o `#f` si alguna
  componente no es un número positivo.

<small>Fuentes: HtDP2e-mp-4.5, HtDP2e-mp-4.5-b, HtDP2e-ej-108, HtDP2e-ej-54, HtDP2e-ej-115,
HtDP2e-ej-111.</small>
:::

[Solución del ejercicio 4-1-28](./soluciones-4-1.md#ejercicio-4-1-28)

::: ejercicio 4-1-29 Un editor de texto
**(2)** Un editor de una línea es el texto que está antes del cursor y el que está después. Su
interfaz: `(crea-editor antes despues)` lo arma desde dos cadenas, y `editor-antes` y `editor-despues`
las devuelven. Una tecla es un carácter, que se escribe en el cursor, o uno de los símbolos
`izquierda`, `derecha` y `borrar` (que borra el carácter anterior al cursor); una tecla que no se puede
aplicar, como `izquierda` con el cursor al principio, deja el editor igual.

- **A.** Con la representación `(editor antes despues)`, ya escrita, escribir `editado`, el editor
  después de una tecla, usando solo la interfaz.
- **B.** Otra representación guarda el texto entero y la posición del cursor: `(editor-b "hola mundo"
  4)`. Escribir su constructor y sus selectores, `crea-editor-b`, `editor-b-antes` y
  `editor-b-despues`. Una tercera, ya escrita, guarda en una lista los caracteres anteriores al cursor,
  al revés, y en otra los posteriores, en orden. Verificar prueba `editado` con las tres.
- **C.** Escribir `editado-c`, que hace lo mismo que `editado` directamente sobre las dos listas de la
  tercera representación, con `editor-c-de-listas`, `editor-c-izquierda` y `editor-c-derecha`, sin
  pasar por cadenas.
- **D.** Un domicilio es `(domicilio calle numero ciudad provincia codigo)`. Escribir
  `de-la-provincia?`, `domicilio-como-texto` (como `"San Martín 2345, 3000 Santa Fe (Santa Fe)"`) y
  `menor-codigo-postal`, el menor código postal de una lista no vacía de domicilios.

<small>Fuentes: HtDP2e-ej-84, HtDP2e-ej-87, HtDP2e-ej-177, HtDP2e-ej-179, C211-24-ps5.</small>
:::

[Solución del ejercicio 4-1-29](./soluciones-4-1.md#ejercicio-4-1-29)

::: ejercicio 4-1-30 Palabras de tres letras
**(2)** Una palabra de tres letras es `(palabra a b c)`, y cada letra es un carácter o `#f`, un hueco:
`(palabra #\s #f #\l)` es «s_l». El constructor y los selectores ya están escritos. Escribir:

- **A.** `coincidencias`: la palabra que tiene, en cada lugar, la letra de las dos palabras si
  coinciden ahí, y un hueco si no.
- **B.** `huecos`: cuántos huecos tiene una palabra.
- **C.** `revelada`: en el ahorcado, la palabra que ve quien juega después de proponer una letra.
  Recibe la palabra secreta (sin huecos), la que ve ahora y la letra propuesta: cada hueco cuya letra
  secreta es la propuesta se descubre, y las letras ya descubiertas quedan.

<small>Fuentes: HtDP2e-ej-78, HtDP2e-ej-82, HtDP1e-ext-3.</small>
:::

[Solución del ejercicio 4-1-30](./soluciones-4-1.md#ejercicio-4-1-30)

::: ejercicio 4-1-31 El estado de un juego de invasores
**(2)** Estados de juegos, sin dibujar: solo la función que calcula el estado un instante después. Las
posiciones son puntos `(punto x y)`, con `y` la altura sobre el suelo. Todos los constructores y
selectores ya están escritos.

- **A.** Como preparación: una mascota, `(mascota x felicidad)`, camina 3 a la derecha por instante y
  pierde 2 de felicidad, sin bajar de 0; un personaje, `(personaje posicion direccion)`, avanza 1 por
  instante en su dirección, uno de los símbolos `norte`, `sur`, `este` y `oeste`. Escribir
  `mascota-siguiente` y `personaje-siguiente`.
- **B.** En el juego, un ovni baja hacia el suelo, y un tanque, `(tanque x velocidad)`, se mueve por el
  suelo y le dispara un misil. El estado es `(apuntando ovni tanque)`, antes del disparo, o
  `(disparado ovni tanque misil)`, con el misil en el aire. Escribir `terminado?`: si el ovni aterrizó
  (su altura llegó a 0 o menos), o si hay un misil a `distancia-de-impacto` del ovni o menos.
- **C.** Escribir `estado-siguiente`, que recibe un estado y una semilla y devuelve el par
  `(estado-nuevo . semilla-nueva)`. En un instante, el ovni baja 3 y salta de costado entre -2 y 2,
  al azar: `(aleatorio semilla 5)` da un `k` de 0 a 4 y la semilla nueva, y el salto es `k - 2`. El
  tanque avanza su velocidad, y el misil, si hay, sube 10.

<small>Fuentes: HtDP2e-mp-6.1, HtDP2e-ej-95, HtDP2e-ej-98, HtDP2e-ej-99, CS2500-S23-Lab4-mp2,
CS2500-S23-Lab4-mp5, HtDP2e-ej-88.</small>
:::

::: predecir 4-1-31 El estado de un juego de invasores
Dos preguntas sobre la definición de datos del juego, antes de escribir el código: qué variante arma
cada expresión, y qué va en el estado y qué es una constante del programa.
:::

[Solución del ejercicio 4-1-31](./soluciones-4-1.md#ejercicio-4-1-31)

::: ejercicio 4-1-32 El gusano
**(2)** Un gusano se mueve por un tablero de `ancho` por `alto` casillas: `x` va de 0 a `ancho` - 1,
e `y` de 0 a `alto` - 1, hacia arriba. El gusano es `(gusano direccion segmentos)`: la dirección es
uno de los símbolos `norte`, `sur`, `este` y `oeste`, y los segmentos son una lista no vacía de puntos,
con la cabeza primero. El constructor, los selectores, el punto y dos funciones del capítulo 3,
`sin-ultimo` y `pertenece?`, ya están escritos. Escribir:

- **A.** `gusano-movido`: el gusano un instante después. La cabeza avanza una casilla en su dirección,
  y cada segmento pasa al lugar del anterior; el último lugar queda libre.
- **B.** `choco-con-la-pared?`, si la cabeza quedó fuera del tablero; `choco-consigo?`, si la cabeza
  está en el lugar de otro segmento; y `choco?`, si pasó cualquiera de las dos cosas.

<small>Fuentes: HtDP2e-ej-217, HtDP2e-ej-218.</small>
:::

[Solución del ejercicio 4-1-32](./soluciones-4-1.md#ejercicio-4-1-32)

::: ejercicio 4-1-33 Cartas y mazos
**(2)** Una carta de la baraja española tiene un rango, de 1 a 12, y un palo: `oro`, `copa`,
`espada` o `basto`. Es el registro `(carta rango palo)`, con `crea-carta`, `carta-rango`,
`carta-palo` y `carta?` ya escritos, y una mano es una lista de cartas.

- **A.** Escribir `puntos-de-mano`, la suma de los rangos de las cartas de una mano, y `flor?`, que
  dice si todas las cartas de una mano no vacía son del mismo palo (en el truco, tres cartas del
  mismo palo son «flor»), usando solo el constructor y los selectores de la carta.
- **B.** Un mazo guarda su lista de cartas **y su largo**, para no tener que contarlas cada vez que
  hace falta: es el registro `(mazo largo cartas)`, con `crea-mazo`, `mazo-largo`, `mazo-cartas` y
  `mazo-vacio` ya escritos. Escribir, sin usar `length`: `mazo-con-carta`, el mazo con una carta
  agregada arriba; `tope`, la carta de arriba de un mazo no vacío; `mazo-sin-tope`, el mazo sin
  ella; `mazo-desde-cartas`, el mazo con las cartas de una lista, en el mismo orden, armado con
  `mazo-con-carta`; y `mitad-de-arriba`, el mazo con las primeras `(quotient largo 2)` cartas, como
  el que queda en una mano al cortar para mezclar.
- **C.** (Para pensar, sin Verificar.) En una kermés, los premios se cambian por fichas, y la tabla
  de premios dice cuántos premios distintos hay de cada valor. Se puede escribir como una lista de
  pares `(valor . cantidad)`, como `((5 . 2) (3 . 1) (1 . 4))`, o con el valor más alto y la lista de
  cantidades desde ese valor hacia abajo, como `(5 (2 0 1 0 4))`. ¿Cuál conviene? Pensar en cómo se
  escribe la tabla y en el código que la usa, por ejemplo, el que arma la lista de los valores de
  todos los premios, `(5 5 3 1 1 1 1)`. ¿Hay una representación mejor?

<small>Fuentes: 61A-N4, CA-7.12, CA-7.16.</small>
:::

::: predecir 4-1-33 Cartas y mazos
Antes de las cartas como registros, una mano se puede escribir como palabras sueltas: el rango y el
palo de cada carta, uno detrás del otro, como `(7 oro 3 copa)`. `puntos-de-mano-suelta` suma los
rangos saltando de a dos. Predecir el valor de cada fila.
:::

[Solución del ejercicio 4-1-33](./soluciones-4-1.md#ejercicio-4-1-33)

::: ejercicio 4-1-34 Registros que guardan un total
**(2)** Tres registros que guardan, además de sus datos, algo que se podría calcular a partir de
ellos.

- **A.** Un bombón es el registro `(bombon relleno cobertura peso preferencia)`, con el peso en
  gramos y la preferencia de 0 a 10. Un surtido de bombones guarda su lista de bombones y también su
  peso y su preferencia totales: `(surtido peso preferencia bombones)`. Los dos registros ya están
  escritos, con `surtido-vacio`. Escribir `surtido-con-bombon`, el surtido con un bombón más,
  adelante; `surtido-desde-bombones`, el surtido de una lista de bombones, en el mismo orden; y
  `mejor-surtido`, el de mayor preferencia total de dos surtidos, o el primero si empatan.
- **B.** Un conjunto etiquetado guarda su cardinal: `(conjunto cardinal elementos)`. El predicado
  `conjunto?` que viene escrito tiene un error: corregirlo. Escribir `conjunto-con`, el conjunto con
  un elemento más, si no estaba.
- **C.** Un plan para cortar una varilla tiene la lista de los largos de sus cortes y su costo.
  Escribir su constructor `crea-plan`, sus selectores `plan-cortes` y `plan-costo`, y `mejor-plan`,
  el de menor costo de dos planes, o el primero si empatan.

<small>Fuentes: CA-ej-chocolate-box, CA-12.9, CA-12.22, CA-12.23, CS3-fa00-f-P2a, CS3-fa00-f-P2b,
CA-12.8.</small>
:::

::: predecir 4-1-34 Registros que guardan un total
Una tabla de números se puede guardar como un vector de filas, cada fila un vector. El vector ya
guarda su largo: `vector-length` lo da en un paso. Escribir una expresión para cada pedido.
:::

[Solución del ejercicio 4-1-34](./soluciones-4-1.md#ejercicio-4-1-34)

::: ejercicio 4-1-35 Montos en pesos y centavos
**(2)** Un monto de dinero tiene pesos y centavos, de 0 a 99, y no se modifica: sumar dos montos da
un monto nuevo. Una acción de la bolsa es el registro `(accion nombre simbolo minimo maximo)`, con
el precio mínimo y el máximo del día, que son montos.

- **A.** Con la representación `(monto pesos centavos)`, que ya está escrita, igual que la acción, escribir
  usando solo los constructores y los selectores: `suma-de-montos`, la suma de dos montos;
  `texto-de-monto`, la cadena que escribe un monto, como `"$12,05"`; y `precio-medio`, el promedio
  del mínimo y el máximo de una acción, como monto, redondeado hacia abajo al centavo.
- **B.** Otra representación guarda solo la cantidad total de centavos, un número. Escribir para ella
  el constructor y los selectores: `crea-monto-b`, `monto-b-pesos` y `monto-b-centavos`.

Verificar prueba las funciones de la parte A con las dos representaciones.

<small>Fuentes: CA-14.22, CS2500-S23-HW3-3.</small>
:::

[Solución del ejercicio 4-1-35](./soluciones-4-1.md#ejercicio-4-1-35)

::: ejercicio 4-1-36 Una pila pura
**(2)** Una pila guarda elementos uno encima del otro, y solo deja ver el de arriba, la **cima**: el
último que se apila es el primero que sale. Aquí es el registro `(pila elementos)`, con la cima
primero en la lista; `crea-pila`, `pila-elementos` y `pila-vacia` ya están escritos. Apilar o
desapilar no cambia la pila: da otra.

- **A.** Escribir `apilada`, la pila con `x` encima; `desapilada`, la pila sin la cima; `cima`, el
  elemento de arriba (`desapilada` y `cima` se aplican solo a una pila no vacía); `pila-vacia?`;
  `altura`, cuántos elementos tiene; `elemento-en`, el elemento `i`-ésimo desde la cima, que es el
  0; y `reemplazada`, la pila con el elemento `i`-ésimo cambiado por `x`.
- **B.** Escribir `valor-del-mensaje`, que recibe una pila, un mensaje (un símbolo) y la lista de los
  argumentos del mensaje, y responde con un `case`, una cláusula por mensaje:
  - `vacia?` y `sin-elementos?`, dos nombres para lo mismo: `(pila-vacia? pila)`;
  - `cima`, `altura` y `desapilada`: la función del mismo nombre, aplicada a la pila;
  - `apilada`, con argumento `x`: `(apilada x pila)`;
  - `elemento`, con argumento `i`: `(elemento-en pila i)`;
  - `reemplazada`, con argumentos `i` y `x`: `(reemplazada pila i x)`.

Las pruebas comprueban que lo último que entra es lo primero que sale, y las ecuaciones que
relacionan la altura con apilar y desapilar.

<small>Fuentes: UNAM-P3-E6, L12-ej6, UCO13-P5-E4..E5, TSPL-2.9.2, TSPL-2.9.3, CA-13.6.</small>
:::

[Solución del ejercicio 4-1-36](./soluciones-4-1.md#ejercicio-4-1-36)

::: ejercicio 4-1-37 Asistir y dictar clase
**(2)** Un alumno tiene un nombre y la lista de los temas que aprendió, `(alumno nombre temas)`; un
docente, un nombre y la cantidad de clases que dictó, `(docente nombre clases)`; y un curso, un
docente y una lista de alumnos, `(curso docente alumnos)`. Los tres registros ya están escritos.
Nada se modifica: asistir a una clase da un alumno nuevo. Escribir `alumno-con-tema`, el alumno
después de aprender un tema (si ya lo sabía, el mismo alumno); `docente-con-clase`, el docente
después de dictar una clase más; y `curso-tras-clase`, el curso después de que su docente dicta una
clase de un tema, a la que asisten todos sus alumnos. Fuera de los selectores, nada de `car` ni `cdr`
sobre un registro; sobre una lista de temas o de alumnos, sí.

<small>Fuentes: PY-sp22-lab12.teacher-student, COMP210-S03-Ex1-2.</small>
:::

::: predecir 4-1-37 Asistir y dictar clase
Cuatro funciones sobre cursos, alumnos y docentes. Clasificar cada una: está bien; da bien, pero
debería delegar en auxiliares; rompe la regla de oro; o es incorrecta.
:::

[Solución del ejercicio 4-1-37](./soluciones-4-1.md#ejercicio-4-1-37)

::: ejercicio 4-1-38 Movimientos de una cuenta
**(2)** Un movimiento de una cuenta bancaria es de una de tres variantes: un depósito,
`(deposito monto)`; una extracción en el cajero, `(extraccion monto)`; o el pago de una factura,
`(pago concepto monto)`, con el concepto como cadena. Los constructores, los predicados y los
selectores ya están escritos. Escribir `efecto`, lo que un movimiento le suma al saldo (negativo si
lo resta); `concepto`, que es `"depósito"`, `"extracción"` o el concepto del pago; y `resumen`, que
recibe una lista de movimientos y devuelve el par `(saldo . conceptos)`: el saldo final, empezando
de 0, y la lista de los conceptos de los movimientos, en el mismo orden.

<small>Fuentes: UA-P09-E4.</small>
:::

[Solución del ejercicio 4-1-38](./soluciones-4-1.md#ejercicio-4-1-38)

::: ejercicio 4-1-39 Récords y resúmenes
**(2)** Dos registros que resumen una historia.

- **A.** El balance de un equipo es el registro `(balance ganados perdidos)`, ya escrito, y un
  partido es el símbolo `ganado` o `perdido`. Escribir `porcentaje-de-victorias`, qué porcentaje de
  sus partidos ganó el equipo, como número exacto, o 0 si no jugó ninguno; `balance-con-partido`, el
  balance con un partido más; y `balance-de-partidos`, el balance de una lista de partidos.
- **B.** Tres amigos anotan cada día si van al club (`va`) o no (`falta`): son tres historiales,
  listas del mismo largo, con un día por elemento. El cuadro del primero dice qué hizo él según
  cuántos de los otros dos fueron ese día: ambos, uno o ninguno. Es un registro con registros adentro,
  `(cuadro ambos uno ninguno)`, en el que cada campo es una cuenta, `(cuenta fue falto)`, con
  cuántas veces fue y cuántas faltó. Los dos registros ya están escritos. Escribir
  `cuadro-de-historiales`, que recibe los historiales del primero, del segundo y del tercero.

<small>Fuentes: 6090-Q1-8, P2-12, MITP-ps4prs-8.</small>
:::

[Solución del ejercicio 4-1-39](./soluciones-4-1.md#ejercicio-4-1-39)

::: ejercicio 4-1-40 Leyes de los registros
**(2)** Un constructor y sus selectores cumplen leyes. Con el empleado del texto,
`(empleado nombre apellido tarifa horas)`, ya escrito, escribir cada ley como un predicado que la
comprueba con los datos que recibe:

- **A.** `ley-de-seleccion?`: cada selector, aplicado al empleado que arma `crea-empleado` con
  `nombre`, `apellido`, `tarifa` y `horas`, da su campo; `ley-de-reconstruccion?`: armar un empleado
  con los cuatro campos de `e` da un empleado igual a `e`; `ley-de-igualdad?`: `e1` y `e2` son
  iguales, con `equal?`, si y solo si tienen sus cuatro campos iguales.
- **B.** `empleado-con-tarifa`, el empleado con otra tarifa, y `ley-de-reemplazo?`: el empleado que
  da `empleado-con-tarifa` tiene la tarifa nueva y los otros tres campos de `e`.
- **C.** Completar la traza `pasos` de una expresión con un segmento del texto. Cada paso aplica una
  ley (un selector sobre el constructor da el campo) o una primitiva, a la primera subexpresión que se
  puede reducir, de izquierda a derecha. Un constructor aplicado a valores ya es un valor.

Verificar también prueba las leyes con una representación rota y con otra correcta.

<small>Fuentes: ML-5.2, ML-5.7, ML-5.8, HtDP2e-ej-70.</small>
:::

[Solución del ejercicio 4-1-40](./soluciones-4-1.md#ejercicio-4-1-40)

::: ejercicio 4-1-41 De patrones a selectores
**(2)** En Haskell, una función sobre un tipo con variantes se define con una ecuación por variante,
y cada ecuación tiene a la izquierda un **patrón** que dice qué variante espera y nombra sus campos;
`_` es un campo que no se usa. Pasar a Scheme estas definiciones: cada ecuación es una cláusula, y
cada patrón se reemplaza por un predicado que pregunta la variante y por los selectores de sus
campos.

- **A.** Una persona tiene un nombre y una situación: activa, con su tarifa por hora y sus horas, o
  retirada, con su haber mensual. En Scheme son los registros `(persona nombre situacion)`,
  `(activo tarifa horas)` y `(retirado haber)`, ya escritos. Escribir `tarifa-de`, que devuelve el par
  `(nombre . tarifa)`, e `ingreso`:

  ```haskell
  data Situacion = Activo Int Int      -- tarifa por hora y horas
                 | Retirado Int        -- haber mensual
  data Persona = Persona String Situacion

  tarifaDe :: Persona -> (String, Int)
  tarifaDe (Persona n (Activo t _)) = (n, t)
  tarifaDe (Persona n (Retirado _)) = (n, 0)

  ingreso :: Persona -> Int
  ingreso (Persona _ (Activo t h))     = t * h
  ingreso (Persona _ (Retirado haber)) = haber
  ```

- **B.** Los racionales del ejercicio 4-1-21, con `crea-racional` (que reduce y deja el signo en el
  numerador), `numerador` y `denominador` ya escritos. En Haskell, `racional` es el constructor que
  reduce, como `crea-racional`. Escribir `suma-racional`, `producto-racional`, `opuesto-racional`,
  `resta-racional` y `racionales-iguales?`:

  ```haskell
  data Racional = Racional Integer Integer   -- reducido, con el signo arriba

  sumaR, productoR, restaR :: Racional -> Racional -> Racional
  sumaR     (Racional a b) (Racional c d) = racional (a * d + c * b) (b * d)
  productoR (Racional a b) (Racional c d) = racional (a * c) (b * d)
  restaR r s = sumaR r (opuestoR s)

  opuestoR :: Racional -> Racional
  opuestoR (Racional a b) = racional (negate a) b

  igualesR :: Racional -> Racional -> Bool
  igualesR (Racional a b) (Racional c d) = a == c && b == d
  ```

<small>Fuentes: ML-5-ej4, ML-5.24, ML-5.25, ML-5.28.</small>
:::

[Solución del ejercicio 4-1-41](./soluciones-4-1.md#ejercicio-4-1-41)

::: ejercicio 4-1-42 Naturales como listas
**(2)** Un natural es el cero, o el sucesor de otro natural. Se lo puede representar como una lista
de listas vacías, una por unidad: el cero es `()`, el uno es `(())` y el tres, `(() () ())`.

- **A.** Escribir la interfaz de esa representación: la constante `cero` y las funciones `cero?`,
  `sucesor` y `predecesor` (este último, de un natural que no es el cero).
- **B.** Escribir `suma` usando solo la interfaz: nada de `car`, `cdr`, `cons` ni `null?` sobre un
  natural. `natural-de-entero` y `entero-de-natural`, ya escritas con la interfaz, pasan de los
  números de Scheme a esta representación y de vuelta.

Verificar prueba `suma` con esta representación y con los números de Scheme, donde `cero` es 0 y
`sucesor` suma 1.

<small>Fuentes: ML-5.21, TLS-sero?, TLS-6.92-6.96, DP-ej-cifras-de-peano.</small>
:::

::: predecir 4-1-42 Naturales como listas
`lista-de-atomos?` dice si todos los elementos de una lista son átomos, como el `lat?` de *The Little
Schemer*. Predecir el valor de cada fila, con los números escritos de las dos maneras.
:::

[Solución del ejercicio 4-1-42](./soluciones-4-1.md#ejercicio-4-1-42)

::: ejercicio 4-1-43 Otro primero, otro resto
**(2)** Una lista no vacía es un registro de dos campos, el primero y el resto, y cambiar un campo es
construir otra lista.

- **A.** Escribir `con-otro-primero`, la lista `l` con `x` en lugar de su primer elemento, y
  `con-otro-resto`, la lista `l` con `r` en lugar de su resto.
- **B.** Con ellas dos, sin `cons`, escribir `concatenada`: si `s` no es vacía, el resultado es `s`
  con su resto reemplazado por la concatenación de ese resto con `t`.
- **C.** Con ellas dos, escribir `reemplazado-en`, la lista `l` con `x` en la posición `n`, contando
  desde 0, como en el ejercicio 3-2-12.

<small>Fuentes: ML-5.18, ML-5.19.</small>
:::

[Solución del ejercicio 4-1-43](./soluciones-4-1.md#ejercicio-4-1-43)

::: ejercicio 4-1-48 Coordenadas polares y cartesianas
**(2)** Una posición del plano tiene dos variantes: la **cartesiana**, con la abscisa y la ordenada,
`(cartesiano 1 2)`, y la **polar**, con la distancia al origen y el ángulo en radianes medido desde el
semieje $x$ positivo, `(polar 2 0.5)`. Ya están escritos los constructores, los predicados y los
selectores. Escribir, con una cláusula por variante:

- **A.** `cartesiano-de`, la misma posición en la variante cartesiana, y `polar-de`, la misma posición
  en la variante polar, con el ángulo entre $-\pi$ y $\pi$, que da `atan` con dos argumentos:
  `(atan y x)`. Una posición que ya está en la variante pedida se devuelve igual.
- **B.** `distancia-al-origen`, la distancia de una posición al origen.
- **C.** `rotado`, la posición girada `alfa` radianes alrededor del origen, en la misma variante que la
  recibida.

<small>Fuentes: DP-3.3-2.</small>
:::

[Solución del ejercicio 4-1-48](./soluciones-4-1.md#ejercicio-4-1-48)

::: ejercicio 4-1-49 Sumar y restar romanos del 1 al 9
**(2)** Los números romanos del 1 al 9 son un tipo enumerado: los símbolos `i`, `ii`, `iii`, `iv`,
`v`, `vi`, `vii`, `viii` e `ix`, cada uno un valor sin partes. Un valor más, `fuera-de-rango`, es el
resultado de una cuenta que se sale del rango de 1 a 9.

- **A.** Escribir `siguiente-romano` y `anterior-romano`, el romano que sigue y el que precede a uno
  dado. El siguiente de `ix` y el anterior de `i` están fuera de rango, y las dos dan
  `fuera-de-rango` si lo reciben.
- **B.** Escribir `suma-romana` y `resta-romana` usando solo la sucesión (`siguiente-romano` y
  `anterior-romano`) y el símbolo de la unidad, `i`: nada de números de Scheme. Si alguno de los dos
  está fuera de rango, o el resultado no va del 1 al 9, dan `fuera-de-rango`.

<small>Fuentes: DP-4.2-3.</small>
:::

[Solución del ejercicio 4-1-49](./soluciones-4-1.md#ejercicio-4-1-49)

::: ejercicio 4-1-50 Números con signo
**(2)** Un entero con signo es un registro de dos campos: el signo, que es el símbolo `+` o el símbolo
`-`, y el valor absoluto, un natural. El 4 es `(entero + 4)`, y el -4, `(entero - 4)`. El cero tiene
dos escrituras, `(entero + 0)` y `(entero - 0)`, y las dos valen cero. Ya están escritos el
constructor `crea-entero`, los selectores `entero-signo` y `entero-valor`, el predicado `entero?`, y
`entero-de-numero` y `numero-de-entero`, que pasan de los números de Scheme a enteros con signo y de
vuelta. Usando solo el constructor y los selectores para tocar un entero (el valor absoluto es un
número de Scheme, y se opera con `+` y `-`):

- **A.** Escribir `cero?`, si un entero es cero, escrito de cualquiera de las dos maneras.
- **B.** Escribir `sucesor` y `predecesor`, el entero siguiente y el anterior.
- **C.** Escribir `suma`, la suma de dos enteros, por casos según los signos.
- **D.** Escribir `iguales?`, si dos enteros valen lo mismo.

Cuando el resultado de `sucesor`, `predecesor` o `suma` es cero, se devuelve `(entero + 0)`.

<small>Fuentes: MIC-5.2.i, MIC-5.2.ii, MIC-5.2.iii.</small>
:::

::: predecir 4-1-50 Números con signo
Con el constructor y los selectores del ejercicio, predecir el valor de cada fila.
:::

[Solución del ejercicio 4-1-50](./soluciones-4-1.md#ejercicio-4-1-50)

## Dificultad (3)

::: ejercicio 4-1-44 Tipos enumerados y tipos isomorfos
**(3)** La luz de un semáforo es un **tipo enumerado**: uno de los símbolos `verde`, `amarillo` o
`rojo`. Ya están escritos el producto, un par `(a b)` con `crea-par`, `primero` y `segundo`; la suma,
`(izquierda v)` o `(derecha v)`, con `crea-izquierda`, `crea-derecha`, `izquierda?`, `derecha?` y
`suma-valor`; y el tipo 1, que tiene un solo valor, `unidad`, la lista vacía. Dos tipos son
**isomorfos** si hay una función de ida y otra de vuelta que se deshacen una a la otra.

- **A.** Escribir `color-de-semaforo?`, si un dato cualquiera es una de las tres luces, y
  `luz-siguiente`, la luz que se prende después (verde, amarillo, rojo y otra vez verde), con un
  `case` que tenga una cláusula por color.
- **B.** El tipo 2 = 1 + 1 y los booleanos: escribir `booleano-de-dos`, que manda la izquierda a `#t`
  y la derecha a `#f`, y su inversa, `dos-de-booleano`.
- **C.** $T \times (U + V)$ y $(T \times U) + (T \times V)$: escribir `distribuido`, que pasa del
  primero al segundo, y `factorizado`, que vuelve.
- **D.** $T$ y $T \times 1$: escribir `con-unidad`, que arma un par con la unidad como segundo
  componente, y `sin-unidad`, que la quita.

<small>Fuentes: ML-5.13, ML-5.14, ML-5.16, ML-5.17, DP-3.1-1, DP-3.1-2, MIC-9.5.</small>
:::

::: predecir 4-1-44 Tipos enumerados y tipos isomorfos
Con la suma y la unidad del ejercicio, predecir el valor de cada fila.
:::

[Solución del ejercicio 4-1-44](./soluciones-4-1.md#ejercicio-4-1-44)

::: ejercicio 4-1-45 Polinomios
**(3)** Un polinomio en $x$, como $3x^2 + 1$, es un tipo abstracto con cuatro operaciones: la constante
`polinomio-cero`; `(coeficiente p k)`, el coeficiente de $x^k$, o 0 si el término no está;
`(grado p)`, el mayor $k$ con coeficiente distinto de 0 (0 para el polinomio cero); y
`(polinomio-con-coeficiente p k c)`, otro polinomio igual a `p` salvo que el coeficiente de $x^k$ es
`c`. En la representación densa, un polinomio es la lista de sus coeficientes desde el grado 0, sin
ceros al final: $3x^2 + 1$ es `(1 0 3)`, y el polinomio cero, `()`. Las tres primeras operaciones ya
están escritas.

- **A.** Escribir `polinomio-con-coeficiente` para la representación densa, sin dejar ceros al final.
- **B.** Escribir, usando solo las cuatro operaciones, `crea-polinomio`, el polinomio de una lista de
  coeficientes desde el grado 0, que puede terminar en ceros, y `valor-en`, el valor del polinomio en
  un número.
- **C.** En la representación dispersa, un polinomio es una lista de pares `(grado . coeficiente)`,
  del grado mayor al menor, sin coeficientes 0: $3x^2 + 1$ es `((2 . 3) (0 . 1))`. Escribir sus
  cuatro operaciones: `polinomio-cero-b`, `coeficiente-b`, `grado-b` y
  `polinomio-con-coeficiente-b`.

Verificar prueba las funciones de la parte B con las dos representaciones.

<small>Fuentes: UCO13-P5-E6..E7.</small>
:::

[Solución del ejercicio 4-1-45](./soluciones-4-1.md#ejercicio-4-1-45)

::: ejercicio 4-1-46 Polígonos
**(3)** Un polígono es la lista de sus vértices, en el orden en que se recorre el borde, con la
etiqueta `poligono`: el triángulo de vértices (0, 0), (4, 0) y (1, 3) es
`(poligono (punto 0 0) (punto 4 0) (punto 1 3))`, y el borde vuelve del último vértice al primero. Ya
están escritos el punto de la sección, `distancia`, el constructor `crea-poligono`, el selector
`poligono-vertices` y el predicado `poligono?`, e `insertado-en` y `sin-el-k-esimo` de los ejercicios
3-2-11 y 3-2-01, que cuentan las posiciones desde 1. Sin `car` ni `cdr` sobre un polígono o un punto
fuera de sus selectores:

- **A.** Escribir `poligono-con-vertice`, el polígono con el vértice `v` en la posición `k`, y
  `poligono-sin-vertice`, el polígono sin el vértice de la posición `k`.
- **B.** Escribir `perimetro`, el largo del borde.
- **C.** Escribir `area`, con la fórmula de Gauss: la mitad del valor absoluto de la suma, para cada
  lado del borde, de (x1, y1) a (x2, y2), de $x_1 y_2 - x_2 y_1$.

<small>Fuentes: UCO-P5-E4.</small>
:::

[Solución del ejercicio 4-1-46](./soluciones-4-1.md#ejercicio-4-1-46)
