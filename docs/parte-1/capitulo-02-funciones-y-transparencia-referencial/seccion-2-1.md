---
prev:
  text: "Capítulo 2 — Funciones y transparencia referencial"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/
next:
  text: "2.2 El orden de evaluación no importa"
  link: /parte-1/capitulo-02-funciones-y-transparencia-referencial/seccion-2-2
---

# 2.1 Expresiones y sentencias

Un lenguaje de programación como C, Java o Python tiene dos clases de construcciones. Las
**expresiones** sirven para calcular un valor: `(a + b) * c`, `x > 0`, `precio * 1.21`. Las
**sentencias** sirven para cambiar algo: el valor guardado en una variable, lo que aparece en la
pantalla, o cuál es la próxima instrucción que se ejecuta. Un programa escrito en esos lenguajes
mezcla las dos, y casi todo su trabajo lo hacen las sentencias. Los programas del capítulo 1 usan
solo la primera clase: no hay en ellos una sola sentencia. Esta sección muestra qué cambia cuando
un programa es solo una expresión, con cuatro ejemplos: un programa entero escrito como una
función, la raíz cuadrada definida por lo que es y no por cómo se calcula, una misma cuenta escrita
con asignaciones y sin ellas, y un `if` que vale algo.

::: actividad
En una hoja de cálculo, la celda A1 tiene el precio de un producto, 2000; la celda B1, la
cantidad, 3; y la celda C1, la fórmula `=A1*B1`. ¿Qué muestra C1? Si se cambia A1 por 2500, ¿qué
pasa con C1, y qué hubo que hacer para que pase? ¿Hay en la hoja alguna instrucción que diga
«ahora calcular C1»? Si D1 tiene `=C1*1.21`, ¿en qué orden se calculan C1 y D1, y quién decide ese
orden?
:::

## Dos mundos

Las sentencias son de dos clases. Unas cambian el **orden** en que se ejecuta el programa: el `if`
de C o de Java, los ciclos `while` y `for`, el `goto`. Otras cambian el **estado** de la máquina: la
asignación cambia el contenido de una variable, y las de entrada y salida cambian lo que hay en la
pantalla o en un archivo. Una sentencia no vale nada; se ejecuta por lo que cambia.

La asignación `i := i + 1` de Pascal, o `i = i + 1` en C, muestra la diferencia con la matemática.
Como ecuación es falsa para todo número: ningún `i` es igual a su siguiente. Como sentencia es una
orden: tomar el valor que hay en la caja `i`, sumarle uno y guardar el resultado en la misma caja.
El nombre `i` no designa un valor sino un lugar, y su valor depende del momento en que se mira.

Por eso, en el mundo de las sentencias, el orden importa. En el fragmento siguiente, escrito en un
Pascal simplificado, un cajero cobra una comisión del 1 % sobre el saldo de una cuenta y descuenta
una extracción de 100. Las dos versiones tienen las mismas dos líneas en distinto orden:

::: contraejemplo Dos sentencias en distinto orden
```pascal
{ saldo vale 1000 }
saldo := saldo - 100;
comision := saldo / 100;
{ comision vale 9 }

{ saldo vale 1000 }
comision := saldo / 100;
saldo := saldo - 100;
{ comision vale 10 }
```
:::

En el mundo de las expresiones no pasa nada parecido. `(+ (* 2 3) (* 4 5))` vale 26, hoy y mañana,
se calcule primero `(* 2 3)` o primero `(* 4 5)`; calcularla no cambia nada, y se puede poner en
cualquier lugar donde haga falta un número. Un nombre como el `x` de `(define (doble x) (* 2 x))`
tampoco es una caja: es el **argumento nominal** de la función, que en cada aplicación queda ligado
a un valor, el **argumento efectivo**, y lo conserva hasta el final de esa aplicación. Lo mismo vale
para los nombres de un `let`. En un lenguaje imperativo un nombre se asocia con un lugar cuyo
contenido cambia con cada asignación; en uno funcional se asocia con un valor, una sola vez.

La programación funcional lleva las ventajas de las expresiones al programa entero. Las secciones
siguientes las muestran una por una: el orden no importa (2.2), una expresión se puede reemplazar
por otra que vale lo mismo (2.3), y todo lo que una función usa y produce está a la vista (2.4).

## Un programa es una función

En matemática, una **función** $f: A \to B$ hace corresponder a cada elemento de su dominio, en $A$,
**uno y solo un** elemento de $B$. Se define con una expresión, como $f(x) = 2x + 1$, en la que $x$
representa a cualquier elemento del dominio, y una función se puede definir con otras: con
$g(x) = 2 + f(x)$, para conocer $g$ hace falta conocer $f$. La programación funcional toma esa idea
al pie de la letra:

- un **programa** es una función, de los datos de entrada al resultado;
- **ejecutar** un programa es **evaluar** esa función con datos concretos;
- un programa grande se define con funciones más chicas, y estas con otras, hasta llegar a las
  primitivas del lenguaje.

El ejemplo siguiente es el programa de control de un invernadero. Un sensor de temperatura entrega
una lectura en décimas de grado, de 0 a 500, aunque un pico eléctrico puede dar un número fuera de
ese rango. El programa tiene que responder qué hacer: encender la calefacción, abrir la ventilación
o no cambiar nada. Se arma con cuatro funciones, cada una con una tarea: acotar la lectura,
convertirla a grados, clasificar la temperatura y elegir la orden.

::: ejemplo 2-1-programa-como-funcion el control de un invernadero
<small>Fuentes: FRSF-intro, UA-T2-1.2.5, DP-Q1.1-3, DP-Q1.1-8, DP-Q4.1-8, DP-Q5.1-2, DP-Q6.1-1,
DP-Q7.1-1, MIC-ej-orden-de-ejecucion.</small>
:::

- **Acotar.** `max` y `min`, de R5RS, devuelven el mayor y el menor de sus argumentos.
  `(min 500 lectura)` baja a 500 una lectura mayor, y `(max 0 …)` sube a 0 una negativa; una
  lectura dentro del rango pasa sin cambios. Con 650, `(min 500 650)` vale 500 y `(max 0 500)`
  también.
- **Convertir.** `temperatura` divide por 10: `(temperatura 500)` vale 50 grados. Con 85 décimas,
  `(temperatura 85)` vale `17/2`, un racional exacto (sección 1.2), es decir, 8,5 grados.
- **Clasificar.** `clase-termica` es un `cond` de tres cláusulas (sección 1.6): por debajo de 12
  grados, `frio`; por encima de 30, `caluroso`; si no, `templado`. Con 50, la segunda cláusula da
  `caluroso`.
- **Elegir la orden.** `orden` es un `case` sobre el símbolo de la clase: `(orden 'caluroso)` vale
  `abrir-ventilacion`.
- **Componer.** `orden-para-lectura` es el programa entero, y es una función más: aplica las cuatro,
  cada una al resultado de la anterior. Su evaluación con 650 repite los cuatro pasos de arriba:

  ```text
  (orden-para-lectura 650)
  ⇒ (orden (clase-termica (temperatura (lectura-acotada 650))))
  ⇒ (orden (clase-termica (temperatura 500)))
  ⇒ (orden (clase-termica 50))
  ⇒ (orden 'caluroso)
  ⇒ abrir-ventilacion
  ```

- **La misma entrada, la misma salida.** La última forma aplica el programa con `map` (sección 1.8)
  a cinco lecturas, y la lectura 230 aparece dos veces. Las dos veces da `sin-cambios`: el resultado
  depende solo de la lectura, y no de lo que el programa haya calculado antes. La lectura `-3`, que
  el sensor no debería dar, se acota a 0, que es 0 grados, y da `encender-calefactor`.

Dos detalles del ejemplo merecen una pausa. El primero es el **orden**: nada en el programa dice
«primero acotar, después convertir». `temperatura` se aplica después de `lectura-acotada` solo
porque necesita su valor; el orden de los pasos lo deciden los datos, como en la hoja de cálculo de la
actividad. En una secuencia de asignaciones, en cambio, el orden lo fija quien la escribe, y
cambiarlo cambia el resultado. El segundo es el **dominio y la imagen**: el programa acepta
cualquier entero, incluso uno fuera del rango del sensor, y su resultado es siempre uno de tres
símbolos. Una función tiene una sola salida para cada entrada, y aquí se ve: no hay manera de que
`(orden-para-lectura 230)` dé dos resultados distintos.

Los nombres `lectura-acotada`, `temperatura` o `clase-termica` dicen, a quien lee el programa, qué
significa cada valor. El intérprete no los entiende: solo sigue las definiciones. Que el programa
haga lo que sus nombres prometen es algo que se comprueba con ejemplos, y la sección 2.8 enseña a
escribirlos.

Para probar una variante: agregar una cuarta clase, `helado` por debajo de 5 grados, con la orden
`calefaccion-al-maximo`, y comprobar que `orden-para-lectura` funciona sin tocarla; o cambiar el
umbral de `caluroso` a 28 grados y volver a evaluar el `map`.

## Qué es y cómo se calcula

La matemática define la raíz cuadrada de un número $x \ge 0$ por una **propiedad**: es el número
$y$ que cumple $y \ge 0$ e $y \cdot y = x$. La definición es exacta, pero no dice cómo encontrar
ese $y$. Dice **qué es** la raíz, no **cómo se calcula**. La propiedad se puede escribir en
Scheme, y sirve para algo: comprobar si un número dado es la raíz de otro.

::: ejemplo 2-1-raiz-por-su-propiedad la raíz definida por su propiedad
<small>Fuente: L1-ej1.</small>
:::

- **El predicado.** `raiz?` es la propiedad tal cual, con un `and` de sus dos condiciones
  (sección 1.6). 3 es raíz de 9; −3 no, porque es negativo, aunque su cuadrado sea 9; 4 tampoco. La
  propiedad vale también para los racionales: `3/2` es raíz de `9/4`.
- **Comprobar una respuesta.** `(sqrt 16)` vale `4.0`, y `raiz?` confirma que cumple la
  propiedad: `(* 4.0 4.0)` es `16.0`, y `(= 16.0 16)` es `#t`.
- **Buscar la raíz de 2.** Ningún racional cumple la propiedad para $x = 2$, así que el predicado no
  ayuda a encontrarla. Hace falta un **método**, como el de Herón de Alejandría: se parte de una
  estimación cualquiera, por ejemplo 1, y se la reemplaza por el promedio entre ella y $x$ dividido
  por ella. Con números exactos, la tabla de los tres primeros pasos es esta:

  | Paso | Estimación $y$ | $y \cdot y$ | $y \cdot y - 2$ |
  |---|---|---|---|
  | 0 | $1$ | $1$ | $-1$ |
  | 1 | $3/2$ | $9/4$ | $1/4$ |
  | 2 | $17/12$ | $289/144$ | $1/144$ |
  | 3 | $577/408$ | $332929/166464$ | $1/166464$ |

  Cada estimación está más cerca que la anterior, pero ninguna cumple la propiedad: el ejemplo lo
  comprueba con `raiz?` y calcula el cuadrado de la tercera y su diferencia con 2.
- **Con números inexactos tampoco.** El cuadrado de `(sqrt 2)` es `2.0000000000000004`: un número
  inexacto tiene una cantidad fija de cifras binarias (sección 1.2), y la raíz de 2 tiene infinitas.
  `raiz?` responde `#f` también para el resultado de la primitiva.
- **Lo que un cálculo puede cumplir.** `raiz-aproximada?` relaja la propiedad: alcanza con que el
  cuadrado quede a menos de una milésima de $x$. Con esa tolerancia, `577/408` y `(sqrt 2)` la
  cumplen, y `17/12` todavía no.

El método de Herón, escrito como se escribiría en Python, es una secuencia de pasos sobre una
variable que cambia:

::: contraejemplo El método de Herón con asignaciones
```python
def raiz(x):
    y = 1.0
    while abs(y * y - x) >= 0.001:
        y = (y + x / y) / 2
    return y
```
:::

La variable `y` toma un valor distinto en cada vuelta del ciclo, y para saber cuánto vale hay que
saber en qué vuelta se está. La sección 1.8 escribió el mismo método sin asignaciones, en [la raíz
cuadrada de Newton](../capitulo-01-arranque-rapido/seccion-1-8.md#la-raiz-cuadrada-de-newton) (el
método de Newton, aplicado a la raíz cuadrada, es el de Herón): allí
cada estimación es el argumento de una llamada a `raiz-desde`, que no cambia durante esa llamada, y
la sucesión de valores de `y` es la sucesión de llamadas. Y su `suficiente?` es
`raiz-aproximada?` sin la condición del signo, que el método nunca viola porque parte de 1: la
propiedad, el **qué**, aparece dentro del método, el **cómo**, como la condición para detenerse.

La distinción entre qué es una cosa y cómo se calcula recorre todo el curso. Un programa funcional
se parece más a una definición que a una lista de órdenes, pero un programa tiene que calcular, y
para eso siempre hace falta un método. Lo que cambia es la manera de escribirlo: como una expresión
cuyo valor se puede razonar, y no como una secuencia de cambios.

Para probar una variante: buscar con `raiz?` la raíz exacta de `49/64`; calcular a mano el paso
4 de Herón, el promedio entre `577/408` y `2` dividido por `577/408`, y comprobar con
`raiz-aproximada?` que también cumple la tolerancia.

## La misma cuenta, con asignaciones y sin ellas

Las raíces de una ecuación cuadrática $a x^2 + b x + c = 0$ son
$\dfrac{-b \pm \sqrt{b^2 - 4ac}}{2a}$. La versión siguiente es Scheme, pero no el de la Parte I:
crea cinco variables con un valor que no significa nada, 0, y les da su valor verdadero con cinco
asignaciones. `set!` es la asignación de Scheme: `(set! nombre expresión)` cambia el valor de un
nombre que ya existe. Es el único bloque con `set!` de esta sección, y no se ejecuta.

::: contraejemplo La cuadrática con asignaciones
```scheme
(define (raices-con-asignaciones a b c)
  (let ((menos-b 0) (raiz-del-discriminante 0) (divisor 0) (x1 0) (x2 0))
    (set! menos-b (- b))
    (set! raiz-del-discriminante (sqrt (- (* b b) (* 4 a c))))
    (set! divisor (* 2 a))
    (set! x1 (/ (+ menos-b raiz-del-discriminante) divisor))
    (set! x2 (/ (- menos-b raiz-del-discriminante) divisor))
    (list x1 x2)))
```
:::

El cuerpo del `let` tiene seis expresiones, y cinco de ellas se evalúan solo por su efecto: lo que
valen no importa, porque nadie usa su valor. Para saber cuánto vale `menos-b` en una línea hay que
leer todas las anteriores. Y el orden de las líneas es parte del programa: si la asignación de
`menos-b` se mueve debajo de la de `x1`, el programa sigue funcionando sin dar ningún error, pero
`x1` se calcula con el 0 inicial de `menos-b`, y con 1, −5 y 6 da 0.5 en lugar de 3.0.

La misma cuenta, en el Scheme de la Parte I:

::: ejemplo 2-1-cuadratica-sin-asignacion la cuadrática sin asignaciones
<small>Fuentes: TSPL-2.9-ej2, WFM-ej-ventajas-negativas, WFM-ej-analogia-goto, DP-Q5.1-1,
DP-ej-factorial-con-efectos, MIC-ej-nombres-y-valores.</small>
:::

- **Un nombre, un valor.** `let*` (sección 1.7) liga cada nombre a su valor una sola vez, y cada
  expresión ve los nombres anteriores. No hace falta un valor inicial que no significa nada: cada
  nombre nace con su valor definitivo.
- **Una sola expresión.** El cuerpo es `(list …)`, y su valor es el valor de la función. No hay
  expresiones que se evalúen por su efecto.
- **El orden, a la vista.** El orden de las ligaduras sigue las dependencias: `divisor` va antes de
  usarse. Si una ligadura usara un nombre que se liga más abajo, el intérprete no lo calcularía con
  un 0 escondido: respondería `✗ variable no definida`. El error que la versión con asignaciones
  hacía en silencio, aquí avisa.
- **Cómo se evalúa.** Con 1, −5 y 6, las tres ligaduras dan 5, `1.0` y 2. `sqrt` devuelve un número
  inexacto aunque el discriminante sea un cuadrado perfecto (sección 1.2), y por eso las raíces
  también lo son. DrRacket, con el lenguaje R5RS, da la raíz exacta `1` y las raíces exactas
  `(3 2)`:

  ```text
  (raices 1 -5 6)
  ⇒ (let* ((menos-b 5) (raiz-del-discriminante 1.0) (divisor 2)) (list …))
  ⇒ (list (/ (+ 5 1.0) 2) (/ (- 5 1.0) 2))
  ⇒ (list (/ 6.0 2) (/ 4.0 2))
  ⇒ (list 3.0 2.0)
  ⇒ (3.0 2.0)
  ```

- **Los valores intermedios.** La última forma del ejemplo es el mismo `let*` con `a`, `b` y `c`
  ligados a 1, −5 y 6, cuyo cuerpo devuelve los tres valores intermedios en lugar de las raíces. Es
  una manera de mirar adentro de un cálculo sin imprimir nada: con una expresión que vale lo que se
  quiere ver.
- **Sin raíces reales.** Con $x^2 + 1 = 0$ el discriminante es negativo, y en el intérprete del
  curso `sqrt` de un negativo da `+nan.0`, que no es un número. R5RS, en cambio, la define como un
  complejo: en DrRacket, `(sqrt -4)` vale `0+2i` (sección 1.2, la torre numérica), y las raíces
  salen complejas. En ninguno de los dos casos son raíces reales. La función no avisa: su resultado
  solo tiene sentido si el discriminante no es negativo. Esa condición se escribe en su contrato,
  en la sección 2.8.

### Programar sin asignación, como programar sin `goto`

Desde fines de los años sesenta, la **programación estructurada** propuso escribir programas sin
`goto`, la sentencia que salta a cualquier línea del programa. El `goto` no desapareció de las máquinas:
quedó escondido dentro de formas de más alto nivel, como `if`, `while` y las llamadas a
procedimientos, que el programador usa en su lugar. Lo que se ganó fue poder entender un programa
por partes, sin seguir cada salto. La programación funcional hace lo mismo con la asignación: la
máquina sigue asignando, pero las asignaciones quedan escondidas dentro de la evaluación de las
expresiones, y quien programa no las ve ni las escribe. La ganancia es parecida: programas más
fáciles de entender y de derivar de su especificación, y sobre los que se puede razonar, como se
razona sobre una fórmula.

La lista de lo que falta, sin embargo, no explica la ganancia. Un lenguaje no se vuelve más potente
porque se le quiten cosas, y de la programación estructurada tampoco quedó como lo más importante
la falta de `goto`, sino la posibilidad de dividir un programa en módulos y volver a unirlos. La
programación funcional ofrece maneras nuevas de unir las partes de un programa: la composición,
como en el invernadero, y las funciones que reciben y devuelven funciones, del capítulo 5. Con
asignaciones también se puede programar todo, incluso un factorial que guarda sus resultados
parciales en dos variables globales; pero entonces el resultado depende de un estado que cualquier
otra parte del programa puede tocar, y cada parte deja de entenderse sola.

Para probar una variante: agregar a `raices` una cuarta ligadura, `discriminante`, y escribir
`raiz-del-discriminante` con ella; resolver $x^2 - 9 = 0$ y $4x^2 - 4x + 1 = 0$, y explicar por qué
la segunda da dos veces el mismo número.

## Un if que vale algo

La sección 1.6 presentó el `if` de Scheme como una expresión: vale lo que vale la rama elegida. No
es un detalle. En la mayoría de los lenguajes imperativos el `if` es una **sentencia**: elige qué
sentencias ejecutar, pero no vale nada. En Java, para duplicar el valor absoluto de `x` con un `if`,
hay que guardar antes el valor absoluto en una variable:

::: contraejemplo El if de Java es una sentencia
```java
int absoluto;
if (x > 0) {
    absoluto = x;
} else {
    absoluto = -x;
}
int resultado = 2 * absoluto;

// Esto no compila: un if no puede ir donde va un valor.
// int resultado = 2 * if (x > 0) x else -x;

// Para elegir entre dos valores, Java tiene otra forma, que sí es una expresión:
int resultado2 = 2 * (x > 0 ? x : -x);
```
:::

Java tiene dos formas para lo que en Scheme es una sola: el `if` sentencia y la expresión
condicional `?:`. Python tiene también las dos, `if` y `a if c else b`. Scheme solo tiene la
expresión, y no le hace falta la otra: elegir qué hacer es elegir qué valor calcular.

::: ejemplo 2-1-si-expresion un if que vale algo
<small>Fuentes: CA-ej-java-if-statement, TYS-1-ej5, DP-Q2.2-1, DP-ej-doble-semantica,
DP-ej-efectos-benignos-y-malignos, DP-Q7.1-5.</small>
:::

- **Dentro de una cuenta.** Con `x` igual a −7, `(if (> x 0) x (- x))` vale 7, y puede ir como
  operando de `*`: `(* 2 (if (> x 0) x (- x)))` vale 14. Es la línea que Java no compila.
- **Como argumento.** `aviso-de-stock` arma una cadena con `string-append` y `number->string`
  (sección 1.3), y el `if` elige entre `" caja"` y `" cajas"` en medio de los argumentos: con 1,
  `"Quedan 1 caja"`; con 4, `"Quedan 4 cajas"`.
- **Como operador.** `((if (> x 0) + -) 0 x)` elige un procedimiento, `-`, y lo aplica a 0 y a −7:
  `(- 0 -7)` vale 7. Es la sexta manera de escribir `abs` de la sección 1.6.
- **Como valor de un nombre.** En `tarifa`, el `if` da el valor de `base`, que el cuerpo del `let`
  usa dos veces: con 8 años, 500 y el doble, 1000.
- **Solo se evalúa una rama.** En la última forma, la rama `(/ 1 0)` no se elige y no se evalúa, así
  que no da error. Por eso `if` es una forma especial y no un procedimiento (sección 1.4).

Las sentencias que cambian el estado tienen un equivalente en la salida: escribir en la pantalla.
*Teach Yourself Scheme in Fixnum Days* empieza con un programa que saluda escribiendo «Hello,
World!» en la pantalla, con `display` dentro de un `begin`. Escrito con la notación `E ⇒ v`, ese
programa no tiene un valor que sirva para algo: lo único que importa de él es su **efecto**, el
texto que aparece. En la sección 1.1, el mismo saludo era un **valor**, la cadena `"¡Hola, mundo!"`,
que el intérprete escribe al evaluarla. Un **efecto lateral** es todo lo que una expresión hace
además de calcular su valor.

No todos los efectos son igual de dañinos. Escribir un mensaje en la pantalla no cambia el valor de
ninguna otra expresión del programa: es un efecto que se puede quitar sin que cambie ningún
resultado. Una asignación a una variable que otra función lee, en cambio, cambia lo que esa función
devuelve: es el efecto que rompe el razonamiento, y las secciones 2.2 y 2.3 lo muestran en acción.
La Parte I deja afuera los dos: el primero porque el intérprete ya muestra los valores, y el segundo
porque sin él cada expresión se puede entender sola.

Para probar una variante: escribir `aviso-de-stock` para que con 0 diga `"No quedan cajas"`, con
un `cond` de tres cláusulas en lugar del `if`; o cambiar `tarifa` para que los mayores de 65 paguen
600.

Ejercicios de esta sección: [Práctica 2.1](./practica-2-1.md).
