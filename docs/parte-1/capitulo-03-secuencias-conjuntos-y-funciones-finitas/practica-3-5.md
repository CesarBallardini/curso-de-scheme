# Práctica de la sección 3.5

Ejercicios de la sección «[3.5 Transformar y filtrar elemento a elemento](./seccion-3-5.md)» del
[capítulo 3](./index.md). Los marcados con ★, «Duplicar cada elemento», «Sin repetidos
consecutivos» y «Decodificar», están en el texto de la sección. Los de esta página están ordenados
por dificultad, y son muchos más de los que caben en la semana: el recorrido sugerido es
**3-5-05**, **3-5-06** y **3-5-27**, unos cuarenta minutos en total. El resto es práctica
optativa, con solución y pruebas. Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-3-5.md).

Cómo se resuelve un ejercicio se explica en la
[práctica de la sección 1.1](../capitulo-01-arranque-rapido/practica-1-1.md#como-se-resuelve).

Todos se resuelven con recursión, sin `map`: el capítulo 5 vuelve sobre muchos de ellos. Varios dan
ya escritas funciones de la sección o de ejercicios anteriores (`cremallera`, `suma`,
`suma-de-tuplas`, `empaquetada`), para usarlas como piezas. Las que insertan o reemplazan reciben
primero lo nuevo y después lo viejo, como `insertado-a-la-derecha`. En las firmas, `(lista a b)` es
una lista de dos elementos, el primero de tipo `a` y el segundo de tipo `b`.

## Dificultad (1)

::: ejercicio 3-5-04 Cremallera
**(1)** Escribir `cremallera`, que recibe dos listas y devuelve la lista de las listas `(x y)` con
los elementos de la misma posición: `(cremallera '(1 2 3) '(a b c))` vale `((1 a) (2 b) (3 c))`.
Si una lista es más larga, lo que le sobra se descarta.

<small>Fuentes: PDR-RES-012, ML-3.21, C311-a1-6, WFM-ej-zip2, RFSE-ej-pair.</small>
:::

[Solución del ejercicio 3-5-04](./soluciones-3-5.md#ejercicio-3-5-04)

::: ejercicio 3-5-05 Reemplazar todas
**(1)** Escribir `juguetes-renombrados`, que cambia cada `"robot"` de una lista de nombres de
juguetes por `"androide"`; después, generalizarla en `reemplazados`, que recibe lo nuevo, lo viejo
y la lista, y cambia cada aparición de lo viejo por lo nuevo.

<small>Fuentes: TLS-multisubst, 61A-L2.2, PDR-RES-009, FRSF-guia2-ej19, HtDP2e-ej-165,
COMP210-S03-HW4-1, ML-3.29, 6090-HW5-1.</small>
:::

[Solución del ejercicio 3-5-05](./soluciones-3-5.md#ejercicio-3-5-05)

::: ejercicio 3-5-06 La familia de insertar
**(1)** Escribir cinco funciones, cada una a partir de la anterior: `insertado-a-la-izquierda`, que
pone lo nuevo antes de la primera aparición de lo viejo; `sustituido-el-primero-de-dos`, que cambia
por lo nuevo la primera aparición de cualquiera de dos elementos; `insertado-a-la-derecha-de-todos`
e `insertado-a-la-izquierda-de-todos`, que insertan junto a cada aparición; e
`insertado-a-los-costados`, que inserta lo nuevo a la izquierda de cada aparición de un elemento y
a la derecha de cada aparición de otro, en una sola pasada.

<small>Fuentes: TLS-insertL, TLS-subst2, TLS-multiinsertR, TLS-multiinsertL, TLS-multiinsertLR,
C311-a1-2.</small>
:::

::: predecir 3-5-06 La familia de insertar
Antes de escribir `insertado-a-la-izquierda-de-todos`, predecir qué hace un intento con un error:
la llamada recursiva de la cláusula del viejo recibe la lista entera.
:::

[Solución del ejercicio 3-5-06](./soluciones-3-5.md#ejercicio-3-5-06)

::: ejercicio 3-5-07 Filtrar con un umbral
**(1)** Escribir seis filtros: `las-de-largo-menor`, las cadenas de menos de `n` caracteres;
`ajustados-bajo-el-umbral`, los números menores que `u`, con cada par aumentado en uno y cada impar
disminuido en uno; `positivos`; `las-de-una-palabra`, las cadenas sin espacios;
`largos-de-las-mayusculas`, el largo de cada cadena que empieza con mayúscula; y `vocalosas`, las
palabras con más vocales que consonantes.

<small>Fuentes: CS2500-S23-HW6-1, FRBA08-G3-1.4, CS017-F17-HW4-1, FRBA08-G3-1.17.</small>
:::

[Solución del ejercicio 3-5-07](./soluciones-3-5.md#ejercicio-3-5-07)

::: ejercicio 3-5-08 Convertir unidades
**(1)** Sin usar `map`, escribir `en-celsius`, que pasa cada temperatura de grados Fahrenheit a
Celsius; `en-pesos`, que convierte montos en dólares a 1000 pesos por dólar, y `convertidos`, que
recibe la tasa como argumento; `escalados`, que multiplica por `k` las dos coordenadas de cada punto;
y `sumados`, que suma `n` a cada número.

<small>Fuentes: HtDP2e-ej-163, HtDP2e-ej-164, L5-ej15, CS2500-S23-HW6-3, CS017-F17-HW3-2,
CS2500-F16-Ex2-2c.</small>
:::

[Solución del ejercicio 3-5-08](./soluciones-3-5.md#ejercicio-3-5-08)

::: ejercicio 3-5-09 Cadenas, una por una
**(1)** Escribir `anchos`, el largo de cada cadena de una lista; `como-cadenas`, que convierte cada
palabra dada como lista de caracteres en una cadena; `sin-vocales`, cada cadena sin sus vocales; y
`digitos-del-nombre`, las teclas de teléfono que escriben un nombre.

<small>Fuentes: CA-12.20, HtDP2e-ej-210, NAV-9.15, CA-8.22.</small>
:::

[Solución del ejercicio 3-5-09](./soluciones-3-5.md#ejercicio-3-5-09)

::: ejercicio 3-5-10 Pelotas que se mueven
**(1)** Sobre una lista de pelotas con posición, velocidad y color, escribir `movidas`, las pelotas
después de un paso; `con-gravedad`, con la velocidad vertical aumentada en uno; `coordenadas-x`;
`las-de-adentro`, las que están en la pantalla; y `las-de-color`.

<small>Fuentes: CS2500-S23-Lab5-13, CS2500-S23-Lab5-14, CS2500-S23-Lab5-15, CS2500-S23-HW5-1c,
CS2500-S23-HW5-1e.</small>
:::

[Solución del ejercicio 3-5-10](./soluciones-3-5.md#ejercicio-3-5-10)

::: ejercicio 3-5-11 Disparos y anillos
**(1)** Escribir el paso de reloj de un juego, sin dibujo: `disparos-siguientes`, los disparos un
paso más arriba, sin los que salieron del cielo; `anillos-con-clic` y `anillos-crecidos`, que
agregan un anillo donde se hace clic y agrandan todos; y `figuras-trasladadas`, que mueve juntas
todas las figuras de una lista.

<small>Fuentes: HtDP2e-ej-158, CS2500-S23-Lab6-15, CS2500-S23-Lab6-16, HtDP1e-ext-5.</small>
:::

[Solución del ejercicio 3-5-11](./soluciones-3-5.md#ejercicio-3-5-11)

::: ejercicio 3-5-12 Vectores como listas
**(1)** Con vectores numéricos representados como listas, escribir `productos-de-pares`,
`producto-elemento-a-elemento` (con `cremallera`), `producto-interno`, `diferencias` y
`suma-de-cuadrados-de-diferencias`; y el predicado `par-valido?`, que reconoce una lista
`(oferta pedido)` de dos naturales.

<small>Fuentes: ML-3.51, ML-3.52, ML-3.53, ML-3.55, ML-3.56, FT98-PS2-C6, FT98-PS2-C8.</small>
:::

[Solución del ejercicio 3-5-12](./soluciones-3-5.md#ejercicio-3-5-12)

::: ejercicio 3-5-13 Numerar
**(1)** Escribir `numerada`, que convierte cada elemento en la lista `(indice valor)`, con los
índices desde 0, usando un auxiliar `numerada-desde`; y `dias-con-lluvia`, los números de los días
(desde 1) en que llovió, a partir de los milímetros de cada día.

<small>Fuentes: PY-sp23-proj04.P15, FRBA08-G3-1.20.</small>
:::

[Solución del ejercicio 3-5-13](./soluciones-3-5.md#ejercicio-3-5-13)

::: ejercicio 3-5-14 Lluvias y saldos
**(1)** Escribir `saldos`, el saldo de cada mes a partir de la lista de ingresos y la de egresos;
`saldo-del-mes`, el de un mes dado; `cantidad-de-dias-secos`; y `suma-de-lluvias-significativas`,
la suma de las lluvias de `u` milímetros o más.

<small>Fuente: FRBA08-G2-4.6/4.7.</small>
:::

[Solución del ejercicio 3-5-14](./soluciones-3-5.md#ejercicio-3-5-14)

::: ejercicio 3-5-15 Dar vuelta cada par
**(1)** Escribir `pares-invertidos`, que intercambia las dos componentes de cada par con punto de
una lista; e `invertidos-uno-si-y-uno-no`, que lo hace solo con el primero, el tercero, el quinto y
así.

<small>Fuentes: CS017-F07-HW4-5, CS017-F17-HW5-3.</small>
:::

[Solución del ejercicio 3-5-15](./soluciones-3-5.md#ejercicio-3-5-15)

::: ejercicio 3-5-16 Distribuir
**(1)** Escribir `distribuido-a-izquierda`, que empareja un valor con cada elemento de una lista,
`(distribuido-a-izquierda 'x '(a b))` ⇒ `((x a) (x b))`, y `distribuido-a-derecha`, con el valor a
la derecha. Las firmas dicen qué tipo tiene cada parte del resultado.

<small>Fuente: ML-3.69.</small>
:::

[Solución del ejercicio 3-5-16](./soluciones-3-5.md#ejercicio-3-5-16)

::: ejercicio 3-5-17 Nómina
**(1)** Escribir `sueldos`, el sueldo de cada empleado a partir de sus horas trabajadas, con la
tarifa en una constante; y `sueldos-o-falso`, que devuelve `#f` si alguna cantidad de horas pasa
de un máximo.

<small>Fuentes: HtDP2e-ej-161, HtDP2e-ej-162.</small>
:::

[Solución del ejercicio 3-5-17](./soluciones-3-5.md#ejercicio-3-5-17)

::: ejercicio 3-5-18 Divisiones con aviso
**(1)** Escribir `cocientes`, que divide `n` por cada elemento de una lista, con el símbolo
`division-por-cero` donde el elemento es 0.

<small>Fuente: CS2500-S23-HW6-4.</small>
:::

[Solución del ejercicio 3-5-18](./soluciones-3-5.md#ejercicio-3-5-18)

::: ejercicio 3-5-19 Un camino
**(1)** Un camino es una lista de direcciones `n`, `s`, `e` y `o`. Escribir `girado`, el camino con
cada dirección girada un cuarto de vuelta, y `puntos-visitados`, los puntos por los que pasa desde
un punto de partida.

<small>Fuentes: CS2500-S23-Lab10-3, CS2500-S23-Lab10-5.</small>
:::

[Solución del ejercicio 3-5-19](./soluciones-3-5.md#ejercicio-3-5-19)

::: ejercicio 3-5-20 Un carácter por otro
**(1)** Escribir `cadena-reemplazada`, que cambia cada aparición de un carácter por otro en una
cadena, con `reemplazados` del ejercicio 3-5-05.

<small>Fuente: FA02-P1-13.</small>
:::

[Solución del ejercicio 3-5-20](./soluciones-3-5.md#ejercicio-3-5-20)

::: ejercicio 3-5-21 La lista con «y»
**(1)** Escribir `enumeracion`, que nombra las palabras de una lista como en una frase,
`"pan, queso y vino"`, o devuelve una palabra de reemplazo si la lista está vacía.

<small>Fuente: CA-ej-verbalize-list.</small>
:::

[Solución del ejercicio 3-5-21](./soluciones-3-5.md#ejercicio-3-5-21)

::: ejercicio 3-5-22 ¿Prefijo de cuáles?
**(1)** Escribir `prefijo-de-cada-una`, que recibe una cadena y una lista de palabras y devuelve la
lista de booleanos que dice de cuáles es prefijo.

<small>Fuente: UA-P04-E1a.</small>
:::

[Solución del ejercicio 3-5-22](./soluciones-3-5.md#ejercicio-3-5-22)

::: ejercicio 3-5-23 Una cuenta por sublista
**(1)** Escribir `productos`, el producto de cada sublista de una lista de listas de números, y
`restas-desde-la-derecha`, la resta desde la derecha de cada una.

<small>Fuentes: ML-3.50, ML-3.54, MIC-10.2.</small>
:::

[Solución del ejercicio 3-5-23](./soluciones-3-5.md#ejercicio-3-5-23)

::: ejercicio 3-5-50 Los números de un rango
**(1)** Escribir `entre`, los números de una lista que están entre `n` y `m`, los dos incluidos, y
`fuera-de`, los demás.

<small>Fuente: DP-5.2-20 (adaptado: filtrar los enteros de n a m de una lista).</small>
:::

[Solución del ejercicio 3-5-50](./soluciones-3-5.md#ejercicio-3-5-50)

## Dificultad (2)

::: ejercicio 3-5-24 Matrices como listas
**(2)** Una matriz es una lista de filas. Escribir `matrices-iguales?`, `suma-de-matrices`,
`por-escalar`, `traspuesta` (con `primeros-de-cada-una` y `restos-de-cada-una`),
`matriz-por-vector` y `matriz-por-matriz`; y, pasando por listas, `vectores-concatenados`, que une
dos vectores de Scheme, y `columna`, una columna de una matriz dada como vector de vectores.

<small>Fuentes: TEC-EX-23, ML-3.72, FT96-PS5-T, UCO13-P4-E1..E7, UCO-P4-E3.</small>
:::

[Solución del ejercicio 3-5-24](./soluciones-3-5.md#ejercicio-3-5-24)

::: ejercicio 3-5-25 Repetir cada uno
**(2)** Escribir `copias`, `copias-del-par`, que recibe el dato y la cantidad en un par;
`repetidos-n-veces`, que repite cada elemento de una lista `n` veces seguidas,
`(repetidos-n-veces '(a b) 3)` ⇒ `(a a a b b b)`; y `en-sublistas-de-copias`, que convierte cada
elemento en la lista de sus `n` copias.

<small>Fuentes: L99-P15 (Ninety-Nine Lisp Problems, reescrito), UA-P04-E4a, UVA-TB-3.</small>
:::

[Solución del ejercicio 3-5-25](./soluciones-3-5.md#ejercicio-3-5-25)

::: ejercicio 3-5-26 Cada n-ésimo
**(2)** Escribir `sin-cada-n-esimo`, la lista sin el elemento `n`-ésimo, el `2n`-ésimo y así, y
`cada-n-esimo`, solo esos elementos, con un auxiliar que lleva la cuenta.

<small>Fuentes: L99-P16 (Ninety-Nine Lisp Problems, reescrito), 61A-MT1-2.P4.</small>
:::

[Solución del ejercicio 3-5-26](./soluciones-3-5.md#ejercicio-3-5-26)

::: ejercicio 3-5-27 Codificación modificada
**(2)** Escribir `codificada-modificada`, como `codificada`, pero con cada elemento sin repetir
solo, sin el `(1 x)`: `(a a b c c c)` da `((2 a) b (3 c))`.

<small>Fuente: L99-P11 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-5-27](./soluciones-3-5.md#ejercicio-3-5-27)

::: ejercicio 3-5-28 Codificación directa
**(2)** Escribir `codificada-directa`, la codificación modificada sin construir los paquetes de
`empaquetada`: cada elemento se compara con lo que devolvió la recursión sobre el resto.

<small>Fuente: L99-P13 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-5-28](./soluciones-3-5.md#ejercicio-3-5-28)

::: ejercicio 3-5-29 Otra codificación por corridas
**(2)** En otra codificación, un número indica cuántas veces se repite el elemento que lo sigue:
`(3 a b 2 c)`. Escribir `expandida`, que devuelve la lista original, `(a a a b c c)`.

<small>Fuentes: CA-7.51, UA-P04-E4c.</small>
:::

::: predecir 3-5-29 Otra codificación por corridas
Después, predecir los pasos de la traza de otra versión, que descuenta el número de a uno, y decidir
qué clase de proceso genera.
:::

[Solución del ejercicio 3-5-29](./soluciones-3-5.md#ejercicio-3-5-29)

::: predecir 3-5-30 Un error en sin-repetidos-consecutivos
**(2)** Una versión de `sin-repetidos-consecutivos` tiene un error. Predecir qué devuelve con cada
lista, y decidir con qué listas da el resultado correcto.

<small>Fuentes: CS3-fa91-f-P4a, CS3-fa91-f-P4b.</small>
:::

::: ejercicio 3-5-30 Un error en sin-repetidos-consecutivos
Después, corregir el error con el menor cambio posible.
:::

[Solución del ejercicio 3-5-30](./soluciones-3-5.md#ejercicio-3-5-30)

::: ejercicio 3-5-31 Diferencias entre vecinos
**(2)** Recorriendo de a dos elementos consecutivos, escribir `diferencias-absolutas`,
`diferencias-hacia-adelante` y `promedios-de-vecinos`.

<small>Fuentes: CS3-fa02-mt2-P1c, FRBA08-G3-1.8/1.9, ML-3.73.</small>
:::

[Solución del ejercicio 3-5-31](./soluciones-3-5.md#ejercicio-3-5-31)

::: ejercicio 3-5-32 Menores y mayores
**(2)** Escribir `particion`, que parte una lista de números en el par
`(menores . mayores-o-iguales)` que un valor, en una sola pasada.

<small>Fuente: FRSF-guia2-ej20.</small>
:::

[Solución del ejercicio 3-5-32](./soluciones-3-5.md#ejercicio-3-5-32)

::: ejercicio 3-5-33 De a pares
**(2)** Escribir `de-a-pares`, que convierte una lista de largo par en la lista de sus elementos de
a dos: `(de-a-pares '(a b c d))` vale `((a b) (c d))`.

<small>Fuente: PY-sp23-final.Q5b.</small>
:::

::: predecir 3-5-33 De a pares
Después, predecir qué devuelve `map` con `car`, con `cadr` y con `cdr` sobre una lista de equipos.
:::

[Solución del ejercicio 3-5-33](./soluciones-3-5.md#ejercicio-3-5-33)

::: ejercicio 3-5-34 Pronombres
**(2)** Escribir `pronombre-cambiado` y `con-pronombres-cambiados`, que contesta una frase
cambiando los pronombres de primera persona por los de segunda y al revés, con el caso especial de
`con vos` y `conmigo`.

<small>Fuente: 61A-H1.3 (reglas propias en castellano).</small>
:::

[Solución del ejercicio 3-5-34](./soluciones-3-5.md#ejercicio-3-5-34)

::: ejercicio 3-5-35 Reemplazar por una lista
**(2)** Escribir `injertada`, que reemplaza cada aparición de un elemento por los elementos de una
lista, injertados en su lugar.

<small>Fuente: ML-3.31.</small>
:::

[Solución del ejercicio 3-5-35](./soluciones-3-5.md#ejercicio-3-5-35)

::: ejercicio 3-5-36 Raíces de cada uno
**(2)** Escribir `raices`, la raíz cuadrada de cada número de una lista de números no negativos.

<small>Fuente: ML-3.49.</small>
:::

::: predecir 3-5-36 Raíces de cada uno
Después, predecir si `cuadrados` deshace lo que hace `raices`, y al revés.
:::

[Solución del ejercicio 3-5-36](./soluciones-3-5.md#ejercicio-3-5-36)

::: ejercicio 3-5-37 César
**(2)** Escribir `corrido`, `cifrada`, `descifrada` y `rot13`, para cifrar y descifrar una cadena
con el cifrado de César.

<small>Fuentes: UA-P03-E1c, FA02-P1-1, FA02-P1-2, FA02-P1-6, C211-24-lab7.</small>
:::

[Solución del ejercicio 3-5-37](./soluciones-3-5.md#ejercicio-3-5-37)

::: ejercicio 3-5-38 Precios en centavos
**(2)** Escribir `precio-como-texto`, que escribe un precio en centavos como `"$19.50"`, y
`rebajados`, que aplica un descuento del 10 % a cada precio con aritmética entera.

<small>Fuentes: CA-14.4, CA-15.4.</small>
:::

::: predecir 3-5-38 Precios en centavos
Después, predecir si la suma de los precios rebajados es la rebaja de la suma.
:::

[Solución del ejercicio 3-5-38](./soluciones-3-5.md#ejercicio-3-5-38)

::: ejercicio 3-5-39 Listas paralelas
**(2)** Escribir `salarios`, a partir de la lista de empleados y la de horas trabajadas; `agenda`,
a partir de los nombres y los teléfonos; `elegidas-por-largo`, la cadena más larga de cada posición
de dos listas; y `apareados-positivos`, los pares de símbolo y número con el número mayor que 0.

<small>Fuentes: HtDP2e-ej-388, HtDP2e-ej-389, UA-P04-E1b, UA-P04-E3b.</small>
:::

[Solución del ejercicio 3-5-39](./soluciones-3-5.md#ejercicio-3-5-39)

::: ejercicio 3-5-40 Texto línea por línea
**(2)** Sobre un texto dado como lista de líneas de palabras, escribir `sin-articulos`, que quita
los artículos conservando las líneas, y `texto-codificado`, que escribe cada palabra con el código
de tres cifras de cada letra.

<small>Fuentes: HtDP2e-ej-173, HtDP2e-ej-174.</small>
:::

[Solución del ejercicio 3-5-40](./soluciones-3-5.md#ejercicio-3-5-40)

::: ejercicio 3-5-41 Unir puntos
**(2)** Escribir `segmentos`, que une cada punto con el siguiente; `cerrado-en`, que además une el
último con un punto dado; y `lados`, los lados de un polígono.

<small>Fuentes: HtDP2e-mp-11.4, HtDP2e-mp-11.4-b, HtDP2e-ej-191, HtDP2e-ej-194,
HtDP2e-ej-258.</small>
:::

[Solución del ejercicio 3-5-41](./soluciones-3-5.md#ejercicio-3-5-41)

::: ejercicio 3-5-42 Ahorcado
**(2)** Escribir `descubierta`, la palabra parcialmente descubierta del ahorcado después de
arriesgar una letra.

<small>Fuente: HtDP2e-ej-396.</small>
:::

[Solución del ejercicio 3-5-42](./soluciones-3-5.md#ejercicio-3-5-42)

::: ejercicio 3-5-43 En trozos de n
**(2)** Escribir `en-trozos`, que parte una lista en sublistas de `n` elementos, con `primeros` y
`sin-los-primeros`; `en-trozos-o-falso`, que devuelve `#f` si `n` es 0; `cadena-en-trozos`, con
`substring`; y `matriz-de`, la matriz de `n` por `n` a partir de sus números.

<small>Fuentes: HtDP2e-mp-25.1, HtDP2e-ej-421, HtDP2e-ej-422, HtDP2e-ej-423, HtDP2e-ej-433,
HtDP2e-ej-454.</small>
:::

::: predecir 3-5-43 En trozos de n
Después, predecir qué hace `en-trozos` con `n` igual a 1 y a 0.
:::

[Solución del ejercicio 3-5-43](./soluciones-3-5.md#ejercicio-3-5-43)

::: ejercicio 3-5-44 Palabras de una lista de caracteres
**(2)** Escribir `primera-linea` y `sin-la-primera-linea`, que separan la primera línea de una
lista de caracteres, y `palabras`, que la parte en palabras: tramos de letras y apóstrofos.

<small>Fuentes: HtDP2e-ej-452, HtDP2e-ej-453, TSPL-12.4.2.</small>
:::

[Solución del ejercicio 3-5-44](./soluciones-3-5.md#ejercicio-3-5-44)

::: ejercicio 3-5-45 Revelar de a uno
**(2)** Escribir `siguiente-estado`, que pasa la primera frase pendiente a las visibles, y
`estados`, la lista de los estados de `n` pasos.

<small>Fuente: CS2500-S23-HW5-2b.</small>
:::

[Solución del ejercicio 3-5-45](./soluciones-3-5.md#ejercicio-3-5-45)

::: ejercicio 3-5-46 Entregas que vencen
**(2)** Escribir `antes?`, que compara dos fechas, y `ejercicios-antes-de`, todos los ejercicios de
las entregas que vencen antes de una fecha.

<small>Fuente: CS2500-S23-HW6-7.</small>
:::

[Solución del ejercicio 3-5-46](./soluciones-3-5.md#ejercicio-3-5-46)

::: ejercicio 3-5-47 Polinomios
**(2)** Con un polinomio como la lista de sus coeficientes, escribir `suma-de-polinomios`,
`por-escalar`, `resta-de-polinomios`, `derivada` y `valor-en`.

<small>Fuentes: UNAM-P2-E3, FRSF-parcial-1C2015-ej3.</small>
:::

[Solución del ejercicio 3-5-47](./soluciones-3-5.md#ejercicio-3-5-47)

::: ejercicio 3-5-48 Monedas volteadas
**(2)** Escribir `volteado`, el tablero de monedas con una moneda y sus cuatro vecinas dadas
vuelta.

<small>Fuente: CA-15.9.</small>
:::

[Solución del ejercicio 3-5-48](./soluciones-3-5.md#ejercicio-3-5-48)

## Dificultad (3)

::: ejercicio 3-5-49 El truco de las 21 cartas
**(3)** Escribir `montones`, `monton-con`, `recompuesto`, `ronda` y `posicion-final`, y comprobar
que la carta elegida termina siempre en el medio del mazo.

<small>Fuente: UA-P04-E6.</small>
:::

[Solución del ejercicio 3-5-49](./soluciones-3-5.md#ejercicio-3-5-49)
