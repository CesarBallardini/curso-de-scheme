# Práctica de la sección 1.6

Ejercicios de la sección «[1.6 Condicionales](./seccion-1-6.md)» del [capítulo 1](./index.md). Los cuatro primeros,
marcados con ★, son el recorrido mínimo de la sección; los cincuenta siguientes sirven para
practicar más, y no hace falta resolverlos todos. La dificultad va de (1), que se resuelve con lo
que presenta la sección, a (3), que pide elaboración propia; los de esta página son de dificultad
(1) y (2). Las soluciones, explicadas paso a paso, están en la
[página de soluciones](./soluciones-1-6.md).

Cómo se resuelve un ejercicio, y cómo se escribe la respuesta de uno de «predecir el valor», se
explica en la [práctica de la sección 1.1](./practica-1-1.md#como-se-resuelve). El valor se escribe
como lo escribe el intérprete, sin comilla; si es un procedimiento, la respuesta es `procedimiento`,
y si la expresión da un error, `error`.

Casi todos los ejercicios piden escribir un procedimiento. El bloque trae su primera línea, con el
nombre y los parámetros, y `...` en lugar del cuerpo. Conviene probarlo con **Ejecutar** antes de
verificarlo: agregar al final del bloque llamadas con un dato de cada caso, y también con los
**bordes** entre casos (el 0, el límite de un tramo, dos valores iguales), que es donde un `<` en
lugar de `<=` cambia el resultado.

Algunos ejercicios piden escribir algo de una manera determinada: sin `if`, con `case`, con pocas
comparaciones. **Verificar** compara valores, y no puede ver cómo se escribió el código: la
restricción es parte del ejercicio, y la controla quien lo resuelve.

## ★ Imprescindibles

::: ejercicio 1-6-01 ¿Es múltiplo?
★ **(1)** Escribir dos predicados: `multiplo-de-3?`, que responde si un entero es múltiplo de 3, y
`multiplo?`, que recibe dos enteros `a` y `b`, con `b` distinto de 0, y responde si `a` es
múltiplo de `b`. El orden de los argumentos es parte del contrato: `(multiplo? 12 4) ⇒ #t`, pero
`(multiplo? 4 12) ⇒ #f`.

<small>Fuentes: FRBA-G1-E1, FRBA-G1-E2.</small>
:::

[Solución del ejercicio 1-6-01](./soluciones-1-6.md#ejercicio-1-6-01)

::: ejercicio 1-6-02 Cuadrados de los dos mayores
★ **(1)** Escribir `suma-de-cuadrados-de-los-mayores`, que recibe tres números y devuelve la suma
de los cuadrados de los dos mayores. Las pruebas incluyen números repetidos.

<small>Fuentes: 61A-L1b.3, CHI-EJ-1.2, FT98-PS1-T1.</small>
:::

[Solución del ejercicio 1-6-02](./soluciones-1-6.md#ejercicio-1-6-02)

::: ejercicio 1-6-03 Signo
★ **(1)** Escribir `signo`, que recibe un número real y devuelve -1 si es negativo, 0 si es cero y
1 si es positivo.

<small>Fuentes: PY-sp18-hw08.sign, TSPL-2.7-ej9.</small>
:::

[Solución del ejercicio 1-6-03](./soluciones-1-6.md#ejercicio-1-6-03)

::: ejercicio 1-6-04 O exclusivo y una palabra censurada
★ **(1)** El ejercicio tiene dos partes.

- **A.** Escribir `o-exclusivo`, que recibe dos booleanos y devuelve `#t` si exactamente uno de los
  dos es `#t`.
- **B.** El bloque define la lista `prohibidas`, con tres palabras. Escribir `censurada`, que
  recibe una palabra (una cadena) y, si es una de las prohibidas, devuelve una cadena de asteriscos
  del mismo largo; si no, devuelve la palabra.

<small>Fuente: 6090-HW2-2.</small>
:::

[Solución del ejercicio 1-6-04](./soluciones-1-6.md#ejercicio-1-6-04)

## Dificultad (1)

::: predecir 1-6-05 Predecir condicionales
**(1)** Con dos definiciones, `a` y `b`, predecir el valor de doce expresiones con `if`, `cond`,
`and` y `or`, algunas con un operador elegido por un `if`, y alguna que da un error. Después,
predecir tres `or` de preguntas `null?` sobre listas.

<small>Fuentes: 61A-L1b.1, PY-sp23-lab11.wwsd, TLS-2.48-2.51.</small>
:::

[Solución del ejercicio 1-6-05](./soluciones-1-6.md#ejercicio-1-6-05)

::: predecir 1-6-06 Predecir con cadenas y caracteres
**(1)** Predecir el valor de doce expresiones con cadenas, caracteres y condicionales, entre ellas
varias con `make-string`, que arma una cadena repitiendo un carácter: `(make-string 3 #\a) ⇒ "aaa"`.
Una cadena se responde entre comillas; un carácter, con `#\`; un símbolo, sin comilla, como
lo escribe el intérprete.

<small>Fuentes: UA-P01-E5, UA06-C1-E2.</small>
:::

[Solución del ejercicio 1-6-06](./soluciones-1-6.md#ejercicio-1-6-06)

::: ejercicio 1-6-07 Un operador elegido por un if
**(1)** El procedimiento `a-mas-abs-b` suma a `a` el valor absoluto de `b` sin calcularlo: elige
con un `if` el operador que aplica.

- **A.** Predecir el valor de cuatro llamadas y del `if` que elige el operador, en la tabla de
  abajo.
- **B.** Con la misma idea, escribir `a-menos-abs-b`, que devuelve a − |b|.
- **C.** Para dos procedimientos cortos, elegir en la tabla de abajo la frase que dice qué
  calculan, no cómo.

<small>Fuentes: ST98-PS1-T3, CA-1.7.</small>
:::

::: predecir 1-6-07 Partes A y C
:::

[Solución del ejercicio 1-6-07](./soluciones-1-6.md#ejercicio-1-6-07)

::: ejercicio 1-6-08 Lo que no es #f
**(1)** El ejercicio tiene dos partes.

- **A.** En la tabla de abajo, predecir el valor de seis expresiones con `cond`, `if` y `or` cuyas
  condiciones son símbolos citados, `'()` o números, y de dos llamadas a un predicado `es-fruta?`
  que compara con un `or` de símbolos.
- **B.** Escribir `fruta?`, que responde `#t` si su argumento es `manzana`, `pera` o `banana`, y
  `#f` si no.

<small>Fuentes: CS3-fa03-mt2-P1.7, 61A-MT1-2.P1a-2, CS3-fa03-mt2-P1.4.</small>
:::

::: predecir 1-6-08 Parte A
:::

[Solución del ejercicio 1-6-08](./soluciones-1-6.md#ejercicio-1-6-08)

::: ejercicio 1-6-09 Completar and y or
**(1)** Diez expresiones con `and` y `or`, algunas anidadas o dentro de un `if`, tienen un hueco.
Elegir un valor para cada hueco, de modo que la expresión valga lo indicado. Después, completar la
condición de un `if` para que un procedimiento no divida nunca por cero.

<small>Fuentes: CS3-fa05-mt1-P1.7, CS3-fa05-mt1-P1.8, CS3-sp01-f-P1e, CS3-fa04-mt1-P1.6,
CS3-sp05-mt1-P2.3, CA-1.15, TLS-5.35-5.42.</small>
:::

[Solución del ejercicio 1-6-09](./soluciones-1-6.md#ejercicio-1-6-09)

::: ejercicio 1-6-10 Comparar dos números
**(1)** Escribir `comparacion`, que recibe dos números `a` y `b` y devuelve -1 si `a` es menor, 0 si
son iguales y 1 si es mayor, con `if`. Después, `comparacion-2`, que hace lo mismo con `cond`.

<small>Fuente: PY-sp23-lab11.over-or-under.</small>
:::

[Solución del ejercicio 1-6-10](./soluciones-1-6.md#ejercicio-1-6-10)

::: ejercicio 1-6-11 Clasificar letras
**(1)** Escribir tres predicados: `vocal?`, que responde si un carácter es una vocal sin tilde,
mayúscula o minúscula, con `case` y `char-downcase`; `consonante?`, que responde si es una letra
que no es vocal; y `empieza-con-vocal?`, que responde si una cadena empieza con vocal.

<small>Fuentes: CS2500-S23-Lab2-4, CS2500-S23-Lab2-5.</small>
:::

[Solución del ejercicio 1-6-11](./soluciones-1-6.md#ejercicio-1-6-11)

::: ejercicio 1-6-12 Raíces de una cuadrática
**(1)** Escribir `discriminante`, que recibe los coeficientes `a`, `b` y `c` de a·x² + b·x + c y
devuelve b² − 4·a·c, y `raices`, que devuelve el par de las dos raíces reales, `(x1 . x2)`, o `#f`
si no las hay. El bloque da la fórmula de cada raíz.

<small>Fuentes: P1-2, UA-S-5, PF-1..7.</small>
:::

[Solución del ejercicio 1-6-12](./soluciones-1-6.md#ejercicio-1-6-12)

::: ejercicio 1-6-13 Un polinomio rectificado
**(1)** Con el polinomio `p` del ejercicio 1-5-12, escribir `p-rectificado`, que vale p(x) donde
p(x) no es negativo, y 0 donde lo es.

<small>Fuente: 6037-P0-2.</small>
:::

[Solución del ejercicio 1-6-13](./soluciones-1-6.md#ejercicio-1-6-13)

::: ejercicio 1-6-14 ¿Es un átomo?
**(1)** El ejercicio tiene dos partes.

- **A.** Escribir `atomo?`, que responde `#t` si su argumento no es un par, y `#f` si lo es.
- **B.** En la tabla de abajo, decir si seis partes de listas son átomos o pares: es decir, qué
  respondería `atomo?` para cada una.

<small>Fuentes: TSPL-2.7.1, TLS-atom?, TLS-1.52-1.60.</small>
:::

::: predecir 1-6-14 Parte B
:::

[Solución del ejercicio 1-6-14](./soluciones-1-6.md#ejercicio-1-6-14)

::: ejercicio 1-6-15 La lista más corta
**(1)** Escribir `mas-corta`, que recibe dos listas y devuelve la de menos elementos, o la primera
si tienen los mismos. Usar `length`.

<small>Fuente: TSPL-2.7.2.</small>
:::

[Solución del ejercicio 1-6-15](./soluciones-1-6.md#ejercicio-1-6-15)

::: ejercicio 1-6-16 ¿Se sale o no?
**(1)** Un grupo sale a caminar si no llueve, y si llueve pero no es día hábil, sale al cine.
Escribir `se-sale?`, que recibe dos booleanos, `llueve` y `dia-habil`, y responde si el grupo sale.
Sin `if` ni `cond`.

<small>Fuente: HtDP2e-ej-7.</small>
:::

[Solución del ejercicio 1-6-16](./soluciones-1-6.md#ejercicio-1-6-16)

::: ejercicio 1-6-17 Alta, ancha o cuadrada
**(1)** Escribir `forma`, que recibe el ancho y el alto de un rectángulo y devuelve el símbolo
`alta`, `ancha` o `cuadrada`.

<small>Fuentes: HtDP2e-ej-8, HtDP2e-ej-17.</small>
:::

[Solución del ejercicio 1-6-17](./soluciones-1-6.md#ejercicio-1-6-17)

::: ejercicio 1-6-18 Un número no negativo para cada tipo
**(1)** Escribir `medida`, que recibe un valor de cualquier tipo y devuelve un número no negativo:
el largo de una cadena, el valor absoluto de un número, 1 o 0 para `#t` o `#f`, y 0 para cualquier
otro valor.

<small>Fuente: HtDP2e-ej-9.</small>
:::

[Solución del ejercicio 1-6-18](./soluciones-1-6.md#ejercicio-1-6-18)

::: predecir 1-6-19 Enteros en intervalos
**(1)** Para seis intervalos abiertos, cerrados o semiabiertos, escribir una expresión cuyo valor
sea la lista de los enteros que pertenecen a cada uno, de menor a mayor.

<small>Fuente: HtDP2e-ej-52.</small>
:::

[Solución del ejercicio 1-6-19](./soluciones-1-6.md#ejercicio-1-6-19)

::: ejercicio 1-6-20 Tramos con constantes con nombre
**(1)** El ejercicio tiene dos partes.

- **A.** Escribir el impuesto por tramos de la sección dando un nombre a cada límite y a cada tasa,
  y usando esos nombres en el `cond`. Los resultados no cambian.
- **B.** Con nombres para el límite y las cantidades, escribir `porciones`, para cuántas personas
  alcanza una pieza de carne, con una cantidad por persona distinta a cada lado de un peso límite.

<small>Fuentes: HtDP2e-ej-58, CA-1.6.</small>
:::

[Solución del ejercicio 1-6-20](./soluciones-1-6.md#ejercicio-1-6-20)

::: ejercicio 1-6-21 De if a cond
**(1)** Reescribir con `cond`, sin `if`, dos procedimientos escritos con `if` anidados: una tarifa
según la edad y un saludo según la hora.

<small>Fuentes: HtDP2e-ej-123, CS017-F18-HW2-5.</small>
:::

[Solución del ejercicio 1-6-21](./soluciones-1-6.md#ejercicio-1-6-21)

::: ejercicio 1-6-22 Condicionales que devuelven #t o #f
**(1)** Cinco predicados están escritos con `if` o `cond`, y cada rama devuelve `#t` o `#f`.
Reescribirlos sin `if` ni `cond`, con `and`, `or` y `not`, o sin ninguno de ellos.

<small>Fuentes: HtDP2e-ej-112, MK-GP-1..14, TLS-one?.</small>
:::

[Solución del ejercicio 1-6-22](./soluciones-1-6.md#ejercicio-1-6-22)

::: ejercicio 1-6-23 Vocales cerradas y el puntaje del setenta
**(1)** Escribir con `case` dos procedimientos: `vocal-cerrada?`, que responde si un carácter es
`#\i` o `#\u`, y `puntos-setenta`, que devuelve cuántos puntos vale cada carta en el juego del
«setenta». El bloque da la tabla de puntos.

<small>Fuente: MK-GP-1..14.</small>
:::

[Solución del ejercicio 1-6-23](./soluciones-1-6.md#ejercicio-1-6-23)

::: ejercicio 1-6-24 Palos y colores
**(1)** Escribir con `case` tres procedimientos sobre símbolos: `color-del-palo` y
`rango-del-palo`, para los palos de la baraja francesa, y `color-siguiente`, para los colores del
arco iris, que vuelve a empezar después del último.

<small>Fuente: C211-24-lab3, sin la animación final.</small>
:::

[Solución del ejercicio 1-6-24](./soluciones-1-6.md#ejercicio-1-6-24)

::: ejercicio 1-6-25 Entrada al parque por grupo
**(1)** Un parque cobra la entrada por persona según el tamaño del grupo, en cuatro tramos. Escribir
`precio-por-persona` y `precio-del-grupo`.

<small>Fuente: COMP210-S03-HW2-1. Datos propios.</small>
:::

[Solución del ejercicio 1-6-25](./soluciones-1-6.md#ejercicio-1-6-25)

::: ejercicio 1-6-26 Impuesto según los días de tenencia
**(1)** Escribir `impuesto-a-la-ganancia`, que recibe la ganancia por vender acciones y los días
que se tuvieron, y aplica una de dos tasas. Una pérdida no paga.

<small>Fuente: CS2500-F14-Ex1-1. Datos propios.</small>
:::

[Solución del ejercicio 1-6-26](./soluciones-1-6.md#ejercicio-1-6-26)

::: ejercicio 1-6-27 Puntos de fidelidad con tope
**(1)** Un gimnasio da 15 puntos por día de uso en el mes, con un tope de 300. Escribir
`puntos-del-mes`.

<small>Fuente: CS2500-S23-Lab2-1. Datos propios.</small>
:::

[Solución del ejercicio 1-6-27](./soluciones-1-6.md#ejercicio-1-6-27)

::: ejercicio 1-6-28 La moneda que alcanza
**(1)** Con monedas de 10, 50, 100, 500 y 1000 pesos, escribir `moneda-que-alcanza`, que devuelve
la moneda más chica que alcanza para pagar un monto, o el símbolo `ninguna`.

<small>Fuente: CS3-fa05-mt1-P5b. Datos propios.</small>
:::

[Solución del ejercicio 1-6-28](./soluciones-1-6.md#ejercicio-1-6-28)

::: ejercicio 1-6-29 Golosinas en castellano
**(1)** Escribir `golosina`, que traduce al castellano el nombre de tres golosinas en inglés, con
`case`.

<small>Fuente: CS017-F18-HW2-4.</small>
:::

[Solución del ejercicio 1-6-29](./soluciones-1-6.md#ejercicio-1-6-29)

::: ejercicio 1-6-30 ¿Una mitad repetida?
**(1)** Escribir `repetida?`, que responde si una cadena está formada por una mitad repetida dos
veces, como `"tictic"`. Usar `substring` y `string-length`.

<small>Fuente: CS2500-S23-HW2-1.</small>
:::

[Solución del ejercicio 1-6-30](./soluciones-1-6.md#ejercicio-1-6-30)

::: ejercicio 1-6-31 Posición en una lista de tres
**(1)** Escribir `posicion`, que recibe un símbolo y una lista de exactamente tres símbolos, y
devuelve la posición de su primera aparición, contando desde 0, o -1 si no está. Sin recursión: la
lista tiene siempre tres elementos.

<small>Fuente: C311-a0-6.</small>
:::

[Solución del ejercicio 1-6-31](./soluciones-1-6.md#ejercicio-1-6-31)

::: ejercicio 1-6-32 Operación según la comparación
**(1)** Escribir `combinacion`, que recibe un par de números `(a . b)` y devuelve su producto si
`a` es menor, el doble de `a` si son iguales, y la diferencia a − b si `a` es mayor.

<small>Fuente: FRBA-G3-E3.</small>
:::

[Solución del ejercicio 1-6-32](./soluciones-1-6.md#ejercicio-1-6-32)

::: ejercicio 1-6-33 Los idus
**(1)** Una fecha es una lista de dos elementos, el mes y el día: `(marzo 15)`. Escribir `idus?`,
que recibe un dato cualquiera y responde si es una fecha de idus: el 15 en marzo, mayo, julio y
octubre, y el 13 en los demás meses. Si el dato no es una fecha, la respuesta es `#f`. Usar `and`,
`pair?` y `memq`.

<small>Fuente: CS3-sp93-mt2-P3.</small>
:::

[Solución del ejercicio 1-6-33](./soluciones-1-6.md#ejercicio-1-6-33)

::: ejercicio 1-6-34 Tres categorías con pocas comparaciones
**(1)** Escribir `categoria`, que clasifica un entero no negativo como `chico`, `mediano` o
`grande`, de modo que ninguna llamada haga más de dos comparaciones.

<small>Fuente: CS3-sp97-mt1-P1.</small>
:::

[Solución del ejercicio 1-6-34](./soluciones-1-6.md#ejercicio-1-6-34)

::: ejercicio 1-6-35 Rectas paralelas o perpendiculares
**(1)** Una recta se da por dos de sus puntos. Escribir `paralelas?` y `perpendiculares?`, que
reciben los dos puntos de una recta y los dos de la otra.

<small>Fuente: UCO-P2-E9.</small>
:::

[Solución del ejercicio 1-6-35](./soluciones-1-6.md#ejercicio-1-6-35)

::: ejercicio 1-6-36 La palabra para cada múltiplo
**(1)** Con `multiplo?` del ejercicio 1-6-01, escribir `pim-pam`, que devuelve `pim` para un
múltiplo de 3, `pam` para un múltiplo de 5, `pimpam` para un múltiplo de los dos, y el número mismo
si no es múltiplo de ninguno.

<small>Fuente: TEC-EX-05.</small>
:::

[Solución del ejercicio 1-6-36](./soluciones-1-6.md#ejercicio-1-6-36)

::: ejercicio 1-6-37 ¿Aprobó?, el doble y el máximo
**(1)** Escribir `aprobo?`, que responde si una nota es 6 o más; `doble`; y `maximo` de dos
números, con `cond`.

<small>Fuente: FRBA-M1.</small>
:::

[Solución del ejercicio 1-6-37](./soluciones-1-6.md#ejercicio-1-6-37)

::: ejercicio 1-6-38 Primeras funciones de FRC
**(1)** Escribir seis procedimientos cortos: el menor de un par, el máximo de dos y de tres
números sin `max`, la paridad de un entero como cadena, si el cuadrado de un número es mayor que el
de otro, y el par del anterior y el posterior de un entero.

<small>Fuente: FRC-U4-d.</small>
:::

[Solución del ejercicio 1-6-38](./soluciones-1-6.md#ejercicio-1-6-38)

::: ejercicio 1-6-39 Mover un punto
**(1)** Escribir `movido`, que recibe un punto `(x . y)` y una dirección (`norte`, `sur`, `este` u
`oeste`) y devuelve el punto a un paso en esa dirección. Después, `al-noreste`, que usa `movido`
dos veces.

<small>Fuentes: HtDP2e-mp-4.3, PF-1..7.</small>
:::

[Solución del ejercicio 1-6-39](./soluciones-1-6.md#ejercicio-1-6-39)

::: ejercicio 1-6-40 Un mensaje según la altura
**(1)** Escribir `estado-del-dron`, que recibe la altura de un dron y devuelve una de cuatro cadenas
según el intervalo en que está.

<small>Fuente: HtDP2e-mp-4.4-b. Datos propios.</small>
:::

[Solución del ejercicio 1-6-40](./soluciones-1-6.md#ejercicio-1-6-40)

::: ejercicio 1-6-41 Raíz cuadrada o de grado n
**(1)** Escribir `raiz`, que recibe un número y, optativamente, un grado. Sin el grado devuelve la
raíz cuadrada, y con él, la raíz de ese grado. El parámetro optativo se escribe con la lista con
punto de la sección 1.5, y `null?` dice si se lo pasó.

<small>Fuente: NAV-12.1.</small>
:::

[Solución del ejercicio 1-6-41](./soluciones-1-6.md#ejercicio-1-6-41)

::: ejercicio 1-6-42 La cadena más larga en cada posición
**(1)** Escribir `mas-larga`, que elige la más larga de dos cadenas, y `mas-largas`, que recibe dos
listas de tres cadenas y devuelve, posición por posición, la más larga.

<small>Fuente: UA-P02-E5.</small>
:::

[Solución del ejercicio 1-6-42](./soluciones-1-6.md#ejercicio-1-6-42)

::: ejercicio 1-6-43 Tareas de repaso
**(1)** El ejercicio tiene dos partes.

- **A.** Escribir en prefija, como el predicado `aceptado?`, la condición «x está entre 1 y 10, o
  es 100».
- **B.** Escribir `costo-de-envio`, que calcula el costo de un envío por tramos de peso, con un
  recargo por kilo en el último tramo.

<small>Fuente: CS017-F07-HW1, según la descripción de la tarea. Datos propios.</small>
:::

[Solución del ejercicio 1-6-43](./soluciones-1-6.md#ejercicio-1-6-43)

## Dificultad (2)

::: predecir 1-6-44 Veracidad y min
**(2)** Con el `atomo?` del ejercicio 1-6-14, predecir el valor de once expresiones con `if`,
`cond`, `and`, `or`, `equal?` y `min`.

<small>Fuente: CS3-fa96-mt2-P4.</small>
:::

[Solución del ejercicio 1-6-44](./soluciones-1-6.md#ejercicio-1-6-44)

::: ejercicio 1-6-45 Tiempo hasta tocar el suelo
**(2)** Una piedra se lanza hacia arriba desde una altura h₀ con una velocidad v₀. Con las raíces
del ejercicio 1-6-12, escribir `primera-no-negativa`, `tiempo-hasta-altura`, el primer instante en
que la piedra está a una altura dada, y `tiempo-hasta-el-suelo`. Cada uno elige la raíz que tiene
sentido.

<small>Fuente: P1-3.</small>
:::

[Solución del ejercicio 1-6-45](./soluciones-1-6.md#ejercicio-1-6-45)

::: ejercicio 1-6-46 El semáforo en tres representaciones
**(2)** Escribir el estado siguiente de un semáforo de tres maneras: con los estados como
símbolos, como números con `modulo`, y como números con nombre. Después, responder cuál de las dos
versiones numéricas sigue funcionando si cambia la codificación, en la tabla de abajo.

<small>Fuentes: HtDP2e-ej-59, HtDP2e-ej-60, HtDP2e-ej-61, sin el dibujo.</small>
:::

::: predecir 1-6-46 Un cambio de codificación
:::

[Solución del ejercicio 1-6-46](./soluciones-1-6.md#ejercicio-1-6-46)

::: ejercicio 1-6-47 Medidor de felicidad
**(2)** Un medidor de felicidad marca un nivel entre 0 y 100, que baja con el tiempo y sube o baja
con dos teclas. Escribir `acotado`, `tras-un-segundo` y `tras-una-tecla`, que devuelven el nivel
nuevo.

<small>Fuente: HtDP2e-ej-47, en versión pura.</small>
:::

[Solución del ejercicio 1-6-47](./soluciones-1-6.md#ejercicio-1-6-47)

::: ejercicio 1-6-48 Jerigonza con reglas
**(2)** Con `en-jerigonza` del ejercicio 1-5-31 y `vocal?` del 1-6-11, escribir
`en-jerigonza-con-reglas`: las palabras que empiezan con vocal llevan `"way"` al final, y las demás
pasan a jerigonza como antes.

<small>Fuente: CS2500-S23-Lab2-6.</small>
:::

[Solución del ejercicio 1-6-48](./soluciones-1-6.md#ejercicio-1-6-48)

::: ejercicio 1-6-49 Reemplazar un carácter, en cualquier orden
**(2)** El bloque trae `con-espacios`, que cambia por espacios las apariciones de un carácter en una
cadena. Escribir `reemplazado`, que recibe la cadena y el carácter en cualquier orden, y devuelve
`#f` si los argumentos no son una cadena y un carácter.

<small>Fuente: NAV-12.3.</small>
:::

[Solución del ejercicio 1-6-49](./soluciones-1-6.md#ejercicio-1-6-49)

::: ejercicio 1-6-50 Según cuántos argumentos
**(2)** Escribir `segun-cantidad`, que recibe cualquier cantidad de números y, según cuántos sean,
devuelve un símbolo, el número, el mayor, las raíces de una cuadrática o la cantidad.

<small>Fuentes: NAV-12.2, NAV-12.7.</small>
:::

[Solución del ejercicio 1-6-50](./soluciones-1-6.md#ejercicio-1-6-50)

::: ejercicio 1-6-51 De cero a tres puntos
**(2)** Escribir `distancia`, `area-del-triangulo` y `medida`, que recibe de cero a tres puntos y
devuelve la lista vacía, el punto, la distancia o el área, según cuántos sean.

<small>Fuente: NAV-12.8.</small>
:::

[Solución del ejercicio 1-6-51](./soluciones-1-6.md#ejercicio-1-6-51)

::: ejercicio 1-6-52 Ángulo entre dos vectores
**(2)** Escribir `producto-escalar`, `longitud` y `angulo`, que devuelve el ángulo entre dos
vectores dados por cuatro puntos, o `#f` si alguno es nulo.

<small>Fuente: UCO-P2-E4.</small>
:::

[Solución del ejercicio 1-6-52](./soluciones-1-6.md#ejercicio-1-6-52)

::: ejercicio 1-6-53 Cuatro bits a dígito hexadecimal
**(2)** Con `valor-binario` del ejercicio 1-5-30, escribir `digito-hexadecimal`, que devuelve el
carácter del dígito hexadecimal de cuatro bits, de `#\0` a `#\f`.

<small>Fuente: UA-P02-E1b.</small>
:::

[Solución del ejercicio 1-6-53](./soluciones-1-6.md#ejercicio-1-6-53)

::: ejercicio 1-6-54 Intercambiar dos operandos
**(2)** Una llamada se representa como una lista citada, `'(- 3 10)`. Escribir `intercambiada`, que
intercambia los dos primeros operandos si el primero es menor que el segundo.

<small>Fuente: PY-fa22-disc11.swap.</small>
:::

[Solución del ejercicio 1-6-54](./soluciones-1-6.md#ejercicio-1-6-54)
