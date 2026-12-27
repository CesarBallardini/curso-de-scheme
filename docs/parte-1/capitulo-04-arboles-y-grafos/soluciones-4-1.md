---
search: false
---

# Soluciones de la sección 4.1

Soluciones de los ejercicios de la sección «[4.1 Registros y variantes](./seccion-4-1.md)» del
[capítulo 4](./index.md): los dos ★ del texto y los de su [práctica](./practica-4-1.md), en el orden
de la práctica.

## Ejercicio 4-1-01 — Figuras {#ejercicio-4-1-01}

**Ejemplos primero.** Con `mesa`, el rectángulo de esquina (0, 0), ancho 4 y alto 3, y `rueda`, el
círculo de centro (1, 1) y radio 2:

- `(perimetro mesa)` es $2 \cdot (4 + 3) = 14$, y `(area mesa)`, $4 \cdot 3 = 12$.
- `(perimetro rueda)` es $2 \pi \cdot 2 \approx 12{,}566$, un número inexacto: por eso sus pruebas
  usan `probar-aprox`.
- `(contiene? rueda (crea-punto 3 1))` es `#t`: el punto está a distancia 2 del centro, justo en el
  borde. `(contiene? rueda (crea-punto 3 3))` es `#f`, aunque el punto cae dentro del cuadrado que
  encierra al círculo.
- `(trasladada rueda 2 -1)` es `(circulo (punto 3 0) 2)`: se mueve el centro y el radio no cambia.

**Los casos salen de los datos.** Una figura es un círculo o un rectángulo: cada una de las cuatro
funciones tiene una cláusula por variante, con la pregunta de su predicado, como
`texto-de-resultado` en el texto. Dentro de cada cláusula se usan los selectores de **esa**
variante: `circulo-radio` no tiene sentido para un rectángulo.

**Perímetro y área.** Son fórmulas, una por variante: $2 \pi r$ y $\pi r^2$ para el círculo,
$2(a + h)$ y $a \cdot h$ para el rectángulo.

**¿Contiene?** Para el círculo, el punto está adentro o en el borde si su distancia al centro es a
lo sumo el radio. La distancia lleva una raíz cuadrada, pero no hace falta calcularla: dos números
no negativos se comparan igual que sus cuadrados, y $dx^2 + dy^2 \le r^2$ dice lo mismo sin `sqrt`. Así
la cuenta queda exacta con datos enteros. Para el rectángulo, la abscisa del punto tiene que estar
entre la de la esquina y la de la esquina más el ancho, y lo mismo la ordenada con el alto. `<=` con
tres argumentos pregunta si están en orden: `(<= x0 x (+ x0 ancho))`.

**Trasladada.** Una figura «movida» es una figura **nueva**: el círculo con otro centro, el
rectángulo con otra esquina. `punto-desplazado`, de `4-1-registro-nuevo`, mueve el punto, y el
constructor de cada variante arma la figura con los campos que no cambian copiados con sus
selectores. La prueba «el original no cambia» pregunta por `mesa` después de trasladarla: sigue
conteniendo el punto (1, 1), y la trasladada ya no.

**Una versión intermedia que falla.** Con la idea de que «el centro es el segundo elemento», es
tentador escribir `(cadr f)` para el centro del círculo y para la esquina del rectángulo, y una sola
cláusula para `trasladada`:

```scheme sin-ejecutar
(define (trasladada f dx dy)
  (list (car f) (punto-desplazado (cadr f) dx dy) (caddr f)))
```

Con el círculo funciona, pero con el rectángulo pierde el alto: `(trasladada mesa 1 1)` da
`(rectangulo (punto 1 1) 4)`, una lista que ningún selector de rectángulo sabe leer, y la prueba «el
rectángulo trasladado» falla. Además rompe la regla de oro: depende de dónde guarda cada variante
cada campo.

::: solucion 4-1-01
:::

**Una ambigüedad: el borde.** El enunciado dice «dentro o en su borde», y por eso `<=` y no `<`. Las
pruebas lo miran con un punto del borde del círculo y con una esquina del rectángulo. Si el borde no
contara, las dos darían `#f`.

**Lo que Verificar no ve.** Las pruebas arman las figuras con los constructores y miran valores. Una
solución que use `cadr` o `caddr` sobre una figura, en lugar de sus selectores, las pasa igual,
porque esos son los selectores de esta representación. Que el código respete la regla de oro se
revisa leyéndolo.

**Otras soluciones.** Cada variante puede tener sus propias funciones, `perimetro-de-circulo`,
`area-de-rectangulo`, `circulo-contiene?`, y las genéricas solo despachan a la que corresponde. Es la
organización del catálogo del texto: agregar una operación es escribir una función por variante y una
línea en la genérica; agregar una variante, como el triángulo, obliga a tocar todas las genéricas. Con
dos variantes alcanza un `if`.

::: solucion 4-1-01 por-variante
:::

**Un selector genérico.** Con el mismo despacho se escribe un selector que sirve para cualquier
figura, `centro`: el del círculo es su campo, y el del rectángulo se calcula, la esquina movida la
mitad del ancho y la mitad del alto. Quien llama a `centro` no sabe cuál de los dos se guarda y cuál
se calcula, y una representación del rectángulo que guardara su centro no cambiaría a nadie más.

**Referencias.** El punto y `punto-desplazado` son los de los ejemplos `4-1-registros` y
`4-1-registro-nuevo`. El ejercicio 4-1-15 de la práctica escribe más variantes chicas, una cláusula
por variante.

## Ejercicio 4-1-02 — La hora del día en dos representaciones {#ejercicio-4-1-02}

**Ejemplos primero.** Con la representación A:

- `(crea-hora 3 7 #t)` es `(hora 3 7 #t)`, las 3:07 de la tarde, y su texto es `"3:07pm"`.
- Desde la medianoche pasaron $15 \cdot 60 + 7 = 907$ minutos: las 3 de la tarde son las 15.
- `(hora-siguiente (crea-hora 11 59 #t))` es `(hora 12 0 #f)`: un minuto después de las 11:59pm es
  la medianoche del día siguiente, que en el reloj de doce horas es 12:00am.

**El texto.** Las horas van como están, y los minutos siempre con dos cifras: `"3:07pm"`, no
`"3:7pm"`. Una función auxiliar, `dos-cifras`, agrega el cero cuando el número es menor que 10.
`string-append` pega las cuatro partes.

**Los minutos desde la medianoche.** Las 12 del reloj son la hora 0 (las 12:30am son los primeros
treinta minutos del día) y la tarde suma 12 horas. `(remainder horas 12)` convierte las 12 en 0 y deja
las demás como están, así que la cuenta no necesita un caso para las 12:

| Hora | `(remainder h 12)` | + tarde | minutos |
|---|---|---|---|
| 12:00am | 0 | 0 | 0 |
| 3:07pm | 3 | 12 | 907 |
| 12:00pm | 0 | 12 | 720 |
| 11:59pm | 11 | 12 | 1439 |

**La hora siguiente.** Los casos salen de los minutos y de las horas:

1. Si los minutos no llegaron a 59, un minuto más, con la misma hora y la misma mitad del día.
2. Si son las 11:59, se pasa a las 12:00 y cambia la mitad del día: de la mañana al mediodía, o de
   la noche a la medianoche. `(not (hora-tarde? h))` la da vuelta.
3. Si son las 12:59, se pasa a la 1:00, en la misma mitad: las 12 son la primera hora de cada mitad.
4. En los demás casos, a la hora siguiente, con 0 minutos.

El orden importa: la cláusula de las 11 va antes de la general, que sumaría una hora y no cambiaría la
mitad del día.

**La parte B.** La segunda representación es un número, los minutos desde la medianoche: el
constructor hace la misma cuenta que `minutos-desde-medianoche`. Los selectores la deshacen:
`(quotient n 60)` da la hora de 0 a 23; su resto por 12 da la hora del reloj, salvo el 0, que es
12; `(remainder n 60)`, los minutos; y es de la tarde desde el minuto 720.

**Una versión intermedia que falla.** Una `texto-de-hora` que lee los campos con `cadr`, `caddr` y
`cadddr` pasa todas las pruebas de la parte A. Con la representación B, `(cadr 907)` es un error:
907 no es una lista. Las pruebas «con minutos» lo encuentran: es la regla de oro, comprobada por
Verificar.

::: solucion 4-1-02
:::

**Cómo prueba Verificar las dos.** Las pruebas corren primero con la representación A. Después
definen otra vez `crea-hora` como `crea-hora-b`, y los tres selectores como los de B, y repiten las
mismas preguntas. Las funciones de la parte A llaman a `crea-hora` y a los selectores por su nombre,
así que desde ese momento usan las definiciones nuevas, sin cambiar una letra: es lo que hacía el
ejemplo del juego con sus tres representaciones.

**Otras soluciones.** La hora siguiente también se calcula pasando por los minutos: un minuto más
desde la medianoche, con resto por 1440 para que después de las 11:59pm vuelva a 0, y de ahí otra vez
a una hora con `hora-de-minutos`, que la arma con el constructor. No hay casos especiales: los
resuelven la aritmética y los selectores. Con la representación B, ida y vuelta pasan por el mismo
número.

::: solucion 4-1-02 por-minutos
:::

**Cuál conviene.** Con la representación A, el texto es inmediato y la cuenta de minutos necesita
aritmética; con la B, al revés. Comparar dos horas, «¿cuál es más temprano?», es comparar dos números
en B, y en A necesita los minutos de cada una. Elegir la representación por las operaciones que más se
usan es la idea del juego de los montones; la interfaz deja cambiar de idea después.

**Referencias.** Los ejercicios 4-1-12 (un par ordenado) y 4-1-22 (pares clave–valor) de la práctica
tienen también dos representaciones con las mismas pruebas, y el 3-9-02 lo hizo con las asociaciones
de una tabla.

## Ejercicio 4-1-03 — El juego con tres montones {#ejercicio-4-1-03}

**Ejemplos primero.** Con `inicio`, el estado `(crea-estado 3 5 7)`:

- `(estado-sin-fichas inicio 2 1)` es el estado de montones 1, 5 y 7, y
  `(estado-sin-fichas inicio 4 3)`, el de 3, 5 y 3;
- `(total-de-fichas inicio)` es 15;
- `(texto-de-estado inicio)` es `"montón 1: 3, montón 2: 5, montón 3: 7"`;
- la computadora, con `inicio`, saca una ficha del montón 1; con montones 0, 0 y 4, del montón 3.

**Cómo se guardan tres números en un par.** Un par tiene dos lugares, pero nada impide que uno de
ellos guarde otro par. `crea-estado` pone el tercer montón en el `car` y el par de los otros dos en
el `cdr`, y `fichas-en` desarma en uno o dos pasos: `car` para el montón 3, `cadr` (el `car` del
`cdr`) para el 1 y `cddr` (el `cdr` del `cdr`) para el 2. Las dos primeras filas para predecir lo
muestran: `(crea-estado 3 5 7)` se escribe `(7 3 . 5)`, y su `cdr` es el par `(3 . 5)`.

**`estado-sin-fichas`, un caso por montón.** Como en el ejemplo del texto, hay un caso por montón: el
elegido pierde `cantidad` fichas y los otros dos se copian con `fichas-en`. El resultado se arma con
`crea-estado`, y el estado que se recibe no cambia. `total-de-fichas` suma los tres montones, y
`texto-de-estado` junta con `string-append` los tres números, pasados a cadena con `number->string`.

**Lo que falla en la jugada de la computadora.** La versión de dos montones dice: «si el montón 1
tiene fichas, saco de ahí; si no, del 2». Con dos montones era correcta: si el 1 está vacío y el juego
no terminó, el 2 tiene fichas. Con tres, el 1 y el 2 pueden estar vacíos a la vez. Las filas para
predecir lo muestran: con montones 0, 0 y 4, la computadora saca una ficha del montón 2 y lo deja en
-1, y `total-de-fichas` da 3, como si la jugada hubiera sido buena. El error no detiene el programa:
deja un estado imposible, y aparece más tarde, lejos de su causa.

**La corrección** pregunta por los montones en orden, y saca del primero que tenga fichas: el último
caso, el montón 3, es el `else`, porque si el juego no terminó y los dos primeros están vacíos, el
tercero tiene alguna.

::: solucion 4-1-03
:::

**La regla de oro, comprobada.** Ninguna de las funciones que se escriben usa `car` ni `cdr`: solo
`crea-estado` y `fichas-en`. Por eso Verificar puede cambiar la representación, como hace el texto con
el juego de dos montones: redefine las dos funciones para guardar el estado en un número de tres
cifras, 357 para `inicio`, y repite las pruebas. Una función que tome `(cadr estado)` en lugar de
`(fichas-en estado 1)` pasa la primera tanda y falla en la segunda, con «se obtuvo» un error de
`car` sobre un número.

**Otras soluciones.** `estado-sin-fichas` sin un caso por montón: cada montón se calcula con la misma
función auxiliar, `fichas-tras`, que le resta `cantidad` solo si es el elegido. La jugada de la
computadora busca el primer montón con fichas, como las búsquedas de la sección 3.6, y saca una ficha
de ese. Agregar un cuarto montón pide aquí cambiar menos líneas.

::: solucion 4-1-03 sin-casos
:::

**Referencias.** El juego de dos montones está en el ejemplo `4-1-estado-de-un-juego`. La sección 1.3
dibujó pares dentro de pares, como `(7 3 . 5)`, con cajas y flechas.

## Ejercicio 4-1-04 — Qué genera cada definición {#ejercicio-4-1-04}

**Los nombres dicen el papel.** Las convenciones de la sección hacen que el nombre de una función
diga casi siempre qué es: `crea-` adelante es un constructor; el nombre del tipo, un guion y el de un
campo es un selector; el nombre del tipo con `?` es el predicado. Las tres trampas de la tabla son
las funciones que **usan** un registro sin ser parte de su definición: `minutos-de-cancion` calcula
con un campo, `aprobado?` termina en `?` pero pregunta algo de un alumno, y `tren-con-destino`
devuelve un tren nuevo, como `libro-con-titulo` del texto. Para distinguirlas no alcanza el nombre:
hay que mirar qué reciben y qué devuelven.

- Un **constructor** recibe los campos, cualquier dato, y devuelve un registro.
- Un **selector** recibe un registro y devuelve uno de sus campos, tal cual.
- El **predicado del tipo** recibe cualquier dato y responde si es un registro de esa clase.
- Las demás reciben un registro y calculan algo con sus campos: son las funciones que se escriben
  con la plantilla de la sección.

**La escuela.** Tres campos, así que el registro es una lista de cuatro elementos, con la etiqueta
`escuela` adelante:

- `(crea-escuela "ENS 32" "Escuela Normal Superior 32" 640)` es
  `(escuela "ENS 32" "Escuela Normal Superior 32" 640)`;
- el nombre corto es el segundo elemento (`cadr`), el completo el tercero (`caddr`) y la matrícula
  el cuarto (`cadddr`): la etiqueta corre cada campo un lugar;
- `escuela?` pregunta primero `pair?`, porque `(car 640)` es un error, y después compara la etiqueta
  con `eq?`, que sirve para símbolos.

**Una versión que falla.** Si el predicado es solo `(eq? (car x) 'escuela)`, como `numero?` en el
ejemplo `4-1-numero-o-error`, la prueba con 640 da un error en lugar de `#f`. `numero?` puede
hacerlo porque solo recibe resultados, que siempre son pares; `escuela?` recibe cualquier dato.

::: solucion 4-1-04
:::

**La última fila.** Usar un punto con `punto-x` y `punto-y` sin saber cómo está hecho es el
**principio de abstracción de datos** de la sección 2.8: el resto del programa depende del
constructor y los selectores, no de la representación. La regla de oro es la manera de cumplirlo.

**La plantilla.** Cada definición trae también su plantilla, la de la sección. La de una canción es

```scheme sin-ejecutar
(define (f c)
  (... (cancion-titulo c) ... (cancion-artista c) ... (cancion-segundos c) ...))
```

y `minutos-de-cancion` sale de ella borrando los dos selectores que no usa.

**Lo que Verificar no ve.** Las pruebas arman las escuelas con `crea-escuela` y las leen con los
selectores, así que cualquier representación que los haga coincidir pasa, aunque ponga los campos
en otro orden o los guarde en pares con punto. Sí comprueban que `escuela?` responda `#f` con un
registro de otra clase y con los campos sin etiqueta.

## Ejercicio 4-1-05 — Tres ejemplos de cada dato {#ejercicio-4-1-05}

**Por qué ejemplos antes que funciones.** La receta de diseño escribe los ejemplos de un dato antes
que cualquier función que lo use: sirven para entender la definición, y después son los datos de las
pruebas. Tres ejemplos bien elegidos no son tres al azar: cada uno cubre un caso que la definición
distingue.

**Cómo se elige cada lista.**

- **Registros sin variantes** (teléfono, fecha, pista). Cualquier registro armado con el constructor
  y con campos del tipo pedido sirve. Conviene que los tres difieran en algo que importe: una pista
  con el mismo artista que otra, una de un segundo. La fecha `(crea-fecha 2000 2 29)` cumple la
  definición; `(crea-fecha 2026 2 30)` también la cumple, aunque no exista: la definición dice «de 1
  a 31», y es la definición lo que se ejemplifica. Si importa, hay que escribir una definición más
  estricta.
- **Un registro con una lista adentro** (entrega). La lista de ejercicios es un tipo con dos
  variantes, la vacía y el par, y por eso los ejemplos piden una entrega sin ejercicios, una con uno
  y una con varios. El campo `fecha` es otro registro, armado con `crea-fecha`.
- **El estado de un juego** guarda un punto y un natural. El caso especial es el juego terminado,
  con 0 vidas: es el caso en el que más fallan las funciones que se escriben después.
- **Una enumeración** (los colores) tiene exactamente tres valores: los tres ejemplos son ellos.
- **Un intervalo** (las temperaturas) tiene sus casos difíciles en los bordes: -10 y 45, y uno del
  medio. Un número fuera del intervalo, como 46, no es un ejemplo: es un dato que la definición
  excluye.
- **Una unión** (las coordenadas) pide un ejemplo por variante: un negativo, un positivo y un punto.

::: solucion 4-1-05
:::

**La tabla de coordenadas.** Las filas directas son las que caen en una variante: -7 es negativo, 2.5
es positivo y `(crea-punto 0 0)` es un punto. Las otras muestran lo que la definición deja afuera:

- **0** no es negativo ni positivo, así que no es una coordenada, aunque el origen sí lo es escrito
  como punto. Es lo primero que conviene preguntar de una unión de intervalos: qué pasa en el borde.
- **`'(3 4)`** tiene las coordenadas, pero no la etiqueta: no es un punto, y por eso un predicado
  como `punto?` lo rechaza.
- **`"5"`** es una cadena, y una cadena no es un número aunque tenga cifras.
- **`(crea-punto -1 'a)`** tiene la etiqueta, pero su ordenada no es un número. El constructor no
  controla los campos: la etiqueta solo dice qué pretende ser el dato.

**Otras soluciones.** Los ejemplos se pueden escribir como listas citadas, sin llamar a los
constructores. Dan los mismos valores, pero repiten la representación en cada ejemplo: si mañana la
fecha guarda el día primero, los ejemplos con `crea-fecha` siguen valiendo y los citados no. La regla
de oro vale también para los datos de ejemplo.

::: solucion 4-1-05 a-mano
:::

**Lo que Verificar no ve.** Las pruebas miran la forma de cada ejemplo y que cubra los casos pedidos,
no si los datos son verosímiles: un teléfono con código de área 10 pasa, aunque no exista.

**Referencias.** El ejercicio 3-1-06 pedía tres listas de ejemplo de la misma manera. Las uniones
de números y registros vuelven en el ejemplo `4-1-numero-o-error`, y las fechas con variantes, en el
ejercicio 4-1-47.

## Ejercicio 4-1-06 — Valores, selectores y errores {#ejercicio-4-1-06}

**Un selector cuenta lugares.** Cada selector de la sección es un `cadr`, un `caddr` o un `cadddr`:
toma el elemento de un lugar fijo de la lista, sin mirar la etiqueta. Con el registro correcto, ese
lugar es el campo pedido. Con el registro equivocado, pasan dos cosas distintas:

- si la lista **no tiene** ese lugar, hay un error: `(alumno-nota a)` pide el cuarto elemento de
  `(punto 2 -1)`, que tiene tres, y `(punto-x 5)` pide el `cadr` de un número;
- si la lista **sí lo tiene**, el selector devuelve lo que haya ahí, sin avisar: `(segmento-fin a)`
  es la ordenada del punto, y `(punto-x s)` es el punto inicial del segmento.

El segundo caso es el peligroso: el programa sigue con un valor equivocado, y el error aparece lejos,
si aparece. En los lenguajes con registros propios, como las estructuras de Racket o los `data` de
Haskell, el selector de otro tipo siempre da un error (o el compilador lo rechaza). Con listas
etiquetadas, la protección es el predicado: una función que puede recibir cosas distintas pregunta
`punto?` antes de usar `punto-x`.

**Registros anidados.** `(punto-x (segmento-fin s))` se lee de adentro hacia afuera: el punto final
del segmento, y después su abscisa. Cada selector baja un nivel.

**La traza.** `distancia-al-origen` recibe un punto. Por sustitución:

1. el argumento `(crea-punto 1 2)` se evalúa primero, y da la lista `(punto 1 2)`;
2. el cuerpo, con `p` reemplazado por esa lista, es
   `(sqrt (+ (* (punto-x '(punto 1 2)) (punto-x '(punto 1 2))) (* (punto-y '(punto 1 2)) (punto-y '(punto 1 2)))))`,
   donde la comilla dice que la lista es un dato y no una aplicación;
3. los cuatro selectores dan `(sqrt (+ (* 1 1) (* 2 2)))`;
4. la suma da `(sqrt 5)`, la distancia.

La raíz de 5 es inexacta, y la fila la compara con `(sqrt 5)` en lugar de pedir sus quince
cifras. La última fila usa el punto `(3 4)`, cuya distancia es 5: Racket da `5`, exacto, y el sitio
da `5.0`, porque su `sqrt` devuelve siempre un inexacto. `=` compara números por su valor, y responde
`#t` con los dos.

**¿Es un valor?** Un número, una cadena y un booleano se evalúan a sí mismos: ya son valores. Una
aplicación, como `(crea-punto 1 2)`, todavía se evalúa. La fila que más engaña es `(punto 1 2)`: es
exactamente lo que escribe el REPL como valor de `(crea-punto 1 2)`, pero escrita en el programa es la
aplicación de `punto`, un nombre que no está definido. El REPL escribe una lista, no una expresión
que la vuelva a construir. Para escribirla como dato hay que citarla, `'(punto 1 2)`, que da la misma
lista sin pasar por el constructor; y eso, en un programa, salta la regla de oro.

::: solucion 4-1-06
:::

**Referencias.** La sección 1.4 presentó la comilla, la 1.3 los `c…r`, y el ejercicio 3-1-03 llegó a un
elemento anidado con ellos.

## Ejercicio 4-1-07 — Una entrada de personal {#ejercicio-4-1-07}

**El dibujo primero.** La entrada `e` es una lista de tres pares. El `car` del primero señala otra
lista, la del apellido y los nombres; los `car` de los otros dos, el salario y el puesto:

```dot cajas
digraph {
  { rank=same; e1 e2 e3 }
  { rank=same; n1 n2 n3 }
  e [shape=plaintext, label="e"]
  e1 [label="<car> |<cdr> "]
  e2 [label="<car> |<cdr> "]
  e3 [label="<car> |<cdr> ⏚"]
  sal [shape=plaintext, label="520000"]
  pue [shape=plaintext, label="contadora"]
  n1 [label="<car> |<cdr> "]
  n2 [label="<car> |<cdr> "]
  n3 [label="<car> |<cdr> ⏚"]
  ap [shape=plaintext, label="\"Ferro\""]
  no1 [shape=plaintext, label="\"Ana\""]
  no2 [shape=plaintext, label="\"Lucía\""]
  e -> e1 [dir=forward]
  e1:cdr:c -> e2
  e2:cdr:c -> e3
  e1:car:c -> n1
  e2:car:c -> sal
  e3:car:c -> pue
  n1:cdr:c -> n2
  n2:cdr:c -> n3
  n1:car:c -> ap
  n2:car:c -> no1
  n3:car:c -> no2
}
```

**Cada dato, por el camino del dibujo.** Para llegar a un dato se sigue el camino de flechas desde
`e`, y cada flecha es un `car` (hacia abajo) o un `cdr` (hacia la derecha). La expresión se escribe
al revés del camino, porque la última operación queda afuera:

- el salario: un `cdr` y un `car`, `(car (cdr e))`;
- el puesto: dos `cdr` y un `car`, `(car (cdr (cdr e)))`;
- el apellido: dos `car`, `(car (car e))`;
- los nombres de pila: un `car` y un `cdr`, `(cdr (car e))`, que es una lista;
- el segundo nombre de pila: un `car`, dos `cdr` y un `car`, `(car (cdr (cdr (car e))))`.

**Los selectores** son esas mismas expresiones, con nombre. El constructor arma la lista de tres
elementos, y el primero se arma con `cons`: el apellido adelante de la lista de nombres.
`(cons "Ferro" '("Ana" "Lucía"))` es `("Ferro" "Ana" "Lucía")`.

::: solucion 4-1-07
:::

**`primer-nombre` y la regla de oro.** `primer-nombre` usa `car`, pero sobre la lista de nombres de
pila, no sobre la entrada: la lista es una lista de verdad, con cualquier cantidad de elementos, y
`car` es su selector. Lo que no haría nunca es `(car (cdr (car e)))`: eso supone dónde están los
nombres adentro de la entrada.

**Plana o anidada.** La entrada guarda el apellido y los nombres juntos, en una lista adentro de la
otra. Otra representación pone los cuatro campos al mismo nivel:

```scheme sin-ejecutar
(define (crea-entrada apellido nombres salario puesto)
  (list apellido nombres salario puesto))
```

Las dos guardan lo mismo, y cuál conviene depende de lo que se haga con los datos: si el programa
trata seguido «el nombre completo» como una sola cosa (para ordenar una nómina, para escribirlo en
un recibo), la anidada lo tiene a mano en un solo selector, como el segmento tiene sus puntos. Lo que
no depende de la elección es el resto del programa: con selectores, pasar de una a la otra cambia
cinco definiciones.

**Sin etiqueta.** La entrada no lleva etiqueta, como el par de `crea-par` del texto: no hay manera de
escribir un `entrada?` que la distinga de cualquier otra lista de tres elementos. Con la etiqueta,
`(personal ("Ferro" "Ana" "Lucía") 520000 contadora)`, cada selector agrega un `cdr`, y el resto del
programa no cambia.

**Lo que Verificar no ve.** Las filas de `escribir` comparan valores: `"Lucía"`, escrito así, da lo
mismo que la expresión con `car` y `cdr`. Que se use solo `car` y `cdr`, y que `primer-nombre` use el
selector, lo controla quien resuelve.

**Referencias.** El ejercicio 3-1-03 sacaba elementos de una lista anidada con `car` y `cdr`; la
sección 1.3 dibujó por primera vez los pares con cajas y flechas.

## Ejercicio 4-1-08 — Un zoológico {#ejercicio-4-1-08}

**Ejemplos primero.** Con Tula, `(crea-animal "Tula" 'carpincho 3 '(9 17))`:

- `(animal-envejecido tula)` es `(animal "Tula" carpincho 4 (9 17))`;
- `(hora-de-comer? tula 17)` es `#t`, y `(hora-de-comer? tula 12)`, `#f`;
- `(edad-perruna tula)` es 21;
- `(cria-de tula "Pancho")` es `(animal "Pancho" carpincho 0 (9 17))`.

**Desde la plantilla.** Las cuatro funciones empiezan con los cuatro selectores a mano, y cada una
se queda con los que necesita:

- **`animal-envejecido`** devuelve un animal, así que su cuerpo es una llamada a `crea-animal`: la
  edad con uno más, y los otros tres campos copiados con sus selectores. Es el patrón de
  `libro-con-titulo` del texto. `tula` sigue teniendo 3 años después de la llamada: la prueba «el
  original no cambia» lo comprueba.
- **`hora-de-comer?`** solo necesita las comidas. Es la pertenencia de la sección 3.2 sobre esa
  lista; con `memv`, que devuelve la cola desde la hora encontrada o `#f`, el `if` la vuelve un
  booleano.
- **`edad-perruna`** solo necesita la edad.
- **`cria-de`** vuelve a llamar al constructor, pero los campos llegan de tres lugares: el nombre es
  el argumento, la especie y las comidas se copian de la madre, y la edad vuelve a empezar en 0.

**Una versión que falla.** Una `animal-envejecido` que devuelve solo `(+ (animal-edad a) 1)` da 4,
un número: la prueba compara con un animal entero y falla. El nombre dice qué devuelve: el animal
envejecido, no su edad.

::: solucion 4-1-08
:::

**Otras soluciones.** `animal-envejecido` y `cria-de` construyen los dos un animal casi igual a otro.
Con un actualizador por campo, `animal-con-edad` y `animal-con-nombre`, cada una se escribe en una
línea, y la cría es un actualizador aplicado al resultado de otro. `hora-de-comer?` usa aquí
`pertenece?` de la sección 3.2 en lugar de `memv`.

::: solucion 4-1-08 con-actualizadores
:::

**Lo que Verificar no ve.** Las pruebas usan el constructor y los selectores del propuesto, y un
cuerpo que escriba `(cadddr a)` en lugar de `(animal-edad a)` pasa igual. La regla de oro la controla
quien resuelve.

**Referencias.** El ejemplo `4-1-registro-nuevo` presenta el patrón de «cambiar un campo», y la
plantilla de una función que consume un registro está en el texto de la sección.

## Ejercicio 4-1-09 — Registros chicos con su plantilla {#ejercicio-4-1-09}

**El método, una vez.** Para cada registro se escribe primero la plantilla, con un selector por
campo, y después se borran los que la función no necesita. Con la foto:

```scheme sin-ejecutar
(define (apaisada? f)
  (... (foto-archivo f) ... (foto-ancho f) ... (foto-alto f) ...))
```

`apaisada?` compara el ancho con el alto, y el archivo sobra: `(> (foto-ancho f) (foto-alto f))`.
Una foto cuadrada no es apaisada, porque `>` es estricto.

**Las otras siete.**

- **`distancia-al-origen-3d`** usa los tres campos: la raíz de la suma de los cuadrados, como la del
  plano con una coordenada más. Da un inexacto. Las pruebas eligen puntos cuya distancia no es un
  entero, porque `(sqrt 49)` da `7` en Racket y `7.0` en el sitio.
- **`horas-mensuales`** y **`puede-ser-titular?`** usan un solo campo cada una.
- **`precio-final`** usa el precio dos veces y el descuento una: le resta al precio su parte
  descontada. Con números exactos, un descuento del 15 % sobre 999 da `16983/20`, el racional exacto;
  `(exact->inexact 16983/20)` es 849.15.
- **`doctorando-con-subsidio`** devuelve un registro: llama al constructor con el subsidio nuevo y
  copia el nombre y el director, como `libro-con-titulo` del texto. El doctorando original no cambia.
- **`de-coleccion?`** mira el tomo, que es un número o `#f`. Todo lo que no es `#f` cuenta como
  verdadero en un `if`, y por eso `(if (obra-tomo o) #t #f)` responde `#t` con cualquier número,
  también con el tomo 1. Devolver `(obra-tomo o)` sin el `if` daría 2 en lugar de `#t`: un valor que
  sirve como condición, pero que no es un booleano.
- **`edad-del-vehiculo`** recibe, además del vehículo, el año en que se pregunta: sin él la función
  no puede saber la edad, porque no hay manera pura de preguntar la fecha de hoy.

::: solucion 4-1-09
:::

**Lo que Verificar no ve.** Las pruebas construyen cada registro con su constructor y llaman a la
función, así que un cuerpo que use `cadddr` en lugar del selector pasa igual. Que cada función salga
de la plantilla y use solo selectores lo controla quien resuelve.

**Referencias.** La plantilla está en el texto de la sección. El ejercicio 4-1-10 vuelve sobre los
puntos y vectores del espacio, escritos primero contra su interfaz.

## Ejercicio 4-1-10 — Puntos y vectores {#ejercicio-4-1-10}

**Ejemplos primero.** Con `a`, el punto `(1, 2)`, y `b`, el `(3, -5)`:

- `(suma-de-puntos a b)` es el punto `(4, -3)`, y `(resta-de-puntos a b)`, el `(-2, 7)`;
- `(punto-escalado a 3)` es `(3, 6)`;
- `(punto-rotado (crea-punto 3 1))` es `(-1, 3)`: el vector que apuntaba a la derecha y un poco
  arriba apunta ahora arriba y un poco a la izquierda;
- `(distancia-manhattan a)` es 3, y la de `(-4, -2)`, 6: los valores absolutos no restan;
- `(punto-movido (crea-punto 3 1) 'izquierda 5)` es `(-2, 1)`.

**Coordenada a coordenada.** Las cuatro operaciones de vectores tienen la misma forma: un
`crea-punto` cuyos dos argumentos calculan la nueva abscisa y la nueva ordenada, cada una con los
selectores. La rotación no necesita senos ni cosenos: un cuarto de vuelta lleva el eje x al eje y y
el eje y al x negativo, así que `(x, y)` pasa a ser `(-y, x)`. Cuatro rotaciones seguidas vuelven al
vector de partida, y una prueba lo comprueba.

**`punto-movido`, por casos.** La dirección es un símbolo de cuatro valores posibles, una
enumeración: un `case` con una cláusula por valor, como el despacho del ejemplo
`4-1-catalogo-etiquetado`. Cada cláusula es un desplazamiento, y `punto-desplazado` del texto ya lo
hace; mover a la derecha es lo que un ejemplo de *How to Design Programs* llama desplazar en x.

**La parte B, al revés de lo acostumbrado.** Las tres operaciones se escriben antes que la
representación, como recomienda *Concrete Abstractions*: solo hace falta saber qué funciones hay, no
cómo están hechas. Después se elige una representación cualquiera que cumpla las leyes «el selector
devuelve lo que se dio al constructor». La solución elige una lista etiquetada, como el punto.

::: solucion 4-1-10
:::

**El punto del capítulo 1.** El ejercicio 1-5-03 armó un punto sin etiqueta: el constructor `punto`
hacía la lista `(1 2)`, y los selectores `punto-x` y `punto-y` tomaban su `car` y su `cadr`. Su
solución anunciaba que, si la representación cambiaba, solo cambiarían el constructor y los
selectores. Verificar lo comprueba aquí: después de la primera tanda de pruebas, redefine
`crea-punto`, `punto-x` y `punto-y` con esa representación de 1-5-03 y repite las pruebas de la parte
A, que tienen que pasar sin cambiar una letra de lo escrito. Una `suma-de-puntos` que tome
`(cadr p)` en lugar de `(punto-x p)` pasa la primera tanda y falla en la segunda: con la lista sin
etiqueta, `cadr` es la ordenada.

**Si cambia la representación.** Es la respuesta a una pregunta del curso 6.001 del MIT: cuando la
representación de un vector cambia, ¿qué más hay que cambiar? Nada más que el constructor y los
selectores, si el resto del programa los usa a ellos. La etiqueta no cambia esa respuesta: lo que se
gana con ella es el predicado `punto?`.

**Otras soluciones.** La resta es la suma del opuesto, y el opuesto es el vector escalado por -1.
Moverse es sumar un vector de largo 1, el de la dirección, escalado por la distancia: el `case` elige
el vector, y la suma hace el resto. Para el espacio, la alternativa elige otra representación, tres
números en dos pares, como los tres montones del ejercicio 4-1-03; las operaciones de la parte B son
las mismas.

::: solucion 4-1-10 con-pares
:::

**Lo que Verificar no ve.** En la parte B, las pruebas solo usan el constructor y los selectores, y
cualquier representación que cumpla sus leyes pasa: también una en la que `suma-3d` mire adentro del
vector con `car` y `cdr`, si esos son sus selectores. Que las tres operaciones usen solo los
selectores lo controla quien resuelve; la alternativa muestra que entonces cambiar la
representación no las toca.

## Ejercicio 4-1-11 — Listas de registros {#ejercicio-4-1-11}

**Dos plantillas, una adentro de otra.** Una lista de puntos es una lista: la recorre la plantilla
del capítulo 3, con `null?`, `car` y `cdr`. Cada elemento es un registro: lo lee la plantilla de la
sección, con sus selectores. La regla de oro no prohíbe `car` y `cdr` sobre la lista, porque la
lista es una lista de verdad; prohíbe usarlos sobre el punto. En `(punto-x (car l))`, el `car` toma
el primer punto de la lista y `punto-x` mira adentro de él.

**Ejemplos primero.** Con `puntos`, la lista de `(1, 2)`, `(5, -1)`, `(30, 40)` y `(0, 0)`:

- la suma de las abscisas es 36;
- subidos, el primero es `(1, 3)` y el segundo `(5, 0)`;
- en el rectángulo de 10 por 5 caen `(1, 2)` y `(0, 0)`: `(5, -1)` está debajo, y `(30, 40)`,
  afuera.

**Cada función es un molde.**

- **`suma-de-abscisas`** es el molde «acumular» de la sección 3.4: la vacía suma 0, y cada punto
  suma su abscisa a la del resto.
- **`puntos-subidos`** es el molde «transformar» de la sección 3.5. El trabajo sobre un punto va en
  una función aparte, `punto-subido`, que recibe un punto y devuelve otro; la recursión solo la
  aplica a cada uno.
- **`puntos-en-el-rectangulo`** es el molde «filtrar», con la pregunta sobre un punto escrita
  aparte: `en-el-rectangulo?` compara cada coordenada con `<=` de tres argumentos, que dice si el
  número está entre los dos bordes, incluidos.
- **`telefonos-con-area`** vuelve a ser «transformar»: cada teléfono pasa a ser el mismo, o uno
  nuevo con el código de área cambiado. Los que no cambian se devuelven tal cual: no hace falta
  copiarlos.

Separar la función sobre un elemento de la recursión sobre la lista es la regla de la plantilla del
texto: si el cálculo sobre un campo es largo, va en una función auxiliar que recibe el registro.

**Las ciudades.** `distancia-entre` es la del texto con latitud y longitud en lugar de x e y. Para
`ciudad-mas-cercana` alcanza con comparar los cuadrados de las distancias, sin sacar la raíz: si un
número no negativo es menor que otro, su raíz también lo es. Es el molde «máximo» de la sección 3.1,
con «más cerca» en lugar de «más grande»: la lista de una ciudad tiene a esa como la más cercana, y
si no, la primera compite con la más cercana del resto. Como el máximo, no tiene caso base en la
vacía, y por eso el enunciado pide una lista no vacía.

::: solucion 4-1-11
:::

**Una ambigüedad: el empate.** Si dos ciudades están a la misma distancia, la solución devuelve la
primera de la lista, porque compara con `<=`. Con `<` devolvería la del resto. El enunciado no lo
dice, y las pruebas no tienen empates.

**La distancia sobre el mapa.** La raíz de la suma de los cuadrados trata la latitud y la longitud
como coordenadas de un plano. Sobre la esfera no lo son: un grado de longitud mide menos lejos del
ecuador. Para ciudades cercanas, como las de la prueba, el orden de las distancias casi no cambia.

**Otras soluciones.** `suma-de-abscisas` con un acumulador, y `ciudad-mas-cercana` con la mejor hasta
ahora como acumulador, como en la sección 3.7. La alternativa reusa `distancia-entre` armando una
ciudad en el punto pedido, y escribe los cuerpos de `puntos-subidos` y `telefonos-con-area` sin
función auxiliar.

::: solucion 4-1-11 con-acumulador
:::

**Lo que Verificar no ve.** Las pruebas construyen los registros con los constructores del
propuesto, así que un `(cadr (car l))` en lugar de `(punto-x (car l))` pasa igual. La regla de oro la
controla quien resuelve; el ejercicio 4-1-10 sí la comprueba, cambiando la representación del punto.

**Referencias.** El capítulo 5 escribe `puntos-subidos` y `puntos-en-el-rectangulo` en una línea,
pasando `punto-subido` y `en-el-rectangulo?` como argumentos a `map` y a `filtrar`.

## Ejercicio 4-1-12 — Un intervalo y un par ordenado {#ejercicio-4-1-12}

**Ejemplos primero.** Con el intervalo de 2 a 10, el centro es 6 y la mitad derecha es el intervalo
de 6 a 10; la mitad derecha de esa es el de 8 a 10. Con la pareja de 7 y 3, `menor` da 3, `mayor` da
7 y `amplitud` da 4, se haya construido como `(crea-pareja 7 3)` o como `(crea-pareja 3 7)`.

**La parte A, solo con la interfaz.** El centro es el promedio de los dos extremos, y la mitad derecha
se arma con el constructor: del centro al extremo superior. `mitad-derecha` usa a
`centro-del-intervalo`, que ya sabe calcularlo. Ninguna de las dos sabe cómo se guarda el intervalo,
y Verificar lo aprovecha: repite las pruebas con otra representación, que guarda el centro y el
radio, la mitad del ancho. En esa, `crea-intervalo` calcula el centro y el radio, y los selectores
calculan los extremos: `(crea-intervalo 2 10)` es `(intervalo-por-centro 6 4)`, y su extremo inferior
es `6 - 4`. Lo que una representación guarda, la otra lo calcula.

**La parte B: dónde se ordena.** Las dos versiones de la pareja responden lo mismo, pero hacen el
trabajo en lugares distintos:

- **Ordenar al construir.** `crea-pareja` compara los dos números una vez, y guarda primero el menor.
  Desde ese momento, toda pareja de esta versión cumple una condición: su primer número no es mayor
  que el segundo. Esa condición es el **invariante de representación**: el constructor la establece,
  y los selectores confían en ella y solo toman su campo, con `cadr` y `caddr`.
- **Ordenar al seleccionar.** `crea-pareja-b` guarda los números como llegan, sin invariante, y cada
  selector compara los dos para elegir.

La primera hace la comparación una vez por pareja; la segunda, una vez por selección. Si una pareja
se lee muchas veces, conviene la primera.

**La versión intermedia que falla.** Un primer intento de la segunda versión copia los selectores de
la primera: `(define (menor-b p) (cadr p))`. Con `(crea-pareja-b 3 7)` funciona, y con
`(crea-pareja-b 7 3)` da 7. Los selectores de la primera versión solo son correctos porque su
constructor cumple el invariante: sin él, no.

::: solucion 4-1-12
:::

**Las mismas pruebas, dos veces.** Verificar corre las pruebas de `menor`, `mayor` y `amplitud` con la
primera versión; después hace `(define crea-pareja crea-pareja-b)`, y lo mismo con los selectores, y
las repite. `amplitud` no se reescribe: usa `menor` y `mayor`, que ahora son las de la segunda
versión. Una prueba muestra que la representación cambió: `(crea-pareja 7 3)` es `(pareja 3 7)` en
una y `(pareja 7 3)` en la otra. Por eso ninguna otra prueba compara dos parejas con `equal?`:
`(crea-pareja 7 3)` y `(crea-pareja 3 7)` son la misma pareja para `menor` y `mayor`, pero en la
segunda versión son listas distintas. Un predicado `misma-pareja?` tendría que compararlas con los
selectores, como `mismo-resultado?` del ejemplo `4-1-numero-o-error`.

**Otras soluciones.** `min` y `max` de R5RS hacen la comparación. Con números exactos dan lo mismo
que el `if`; con uno inexacto, como `(min 1 2.0)`, el informe pide que el resultado sea inexacto,
`1.0`. El centro del intervalo también es el extremo inferior más la mitad del ancho.

::: solucion 4-1-12 con-min-y-max
:::

**Referencias.** El ejercicio 4-1-02 hizo lo mismo con la hora del día, y el 4-1-03 con los montones
del juego. Un registro que guarda un total para no recalcularlo es otro invariante de
representación: los ejercicios 4-1-33 y 4-1-34 lo usan.

## Ejercicio 4-1-13 — Muñecas rusas {#ejercicio-4-1-13}

**Ejemplos primero.** Con `juego`, la verde que tiene adentro la azul, que tiene adentro la roja
maciza:

- `(colores juego)` es `("verde" "azul" "rojo")`, y `(colores (crea-maciza "rojo"))` es `("rojo")`;
- `(texto-de-colores juego)` es `"verde, azul, rojo"`, y el de la maciza sola, `"rojo"`, sin coma;
- `(color-del-centro juego)` es `"rojo"`, el mismo que el de la maciza sola.

**Los casos salen de la definición.** Una matrioska tiene dos variantes, y la hueca contiene otra
matrioska: es un tipo recursivo, como el envuelto de `4-1-tipos-recursivos`, que era un número o una
caja con otro envuelto. La plantilla tiene una cláusula por variante y una llamada recursiva en el
interior de la hueca:

```scheme sin-ejecutar
(define (f m)
  (cond ((maciza? m) (... (maciza-color m) ...))
        ((hueca? m) (... (hueca-color m) ... (f (hueca-interior m)) ...))))
```

No hay matrioska vacía: la más chica es la maciza, y ese es el caso base.

**El diseño en cuatro pasos**, para `colores`:

1. **Un ejemplo.** `juego` da `("verde" "azul" "rojo")`.
2. **Su estructura.** Es hueca: su color es `"verde"`, y su interior es la azul con la roja adentro.
3. **El resultado sobre el interior.** `(colores (hueca-interior juego))` es `("azul" "rojo")`.
4. **Cómo combinar.** Poner `"verde"` adelante, con `cons`. La maciza da la lista de su único color.

`color-del-centro` no combina nada: la respuesta de la hueca es la de su interior, como la de
`desenvuelto` con las cajas.

**La versión intermedia que falla.** `texto-de-colores` copiada de `colores`, con `string-append` en
lugar de `cons` y la coma pegada a cada color, da `"verde, azul, rojo, "` si la maciza también
escribe su coma. La coma va **entre** dos colores, y por eso solo la escribe la hueca, que siempre
tiene alguien adentro; la maciza da su color solo.

::: solucion 4-1-13
:::

**Ambigüedades del enunciado.** «De afuera hacia adentro» fija el orden: el primer color es el de la
muñeca que se ve. Dos muñecas de un mismo juego pueden repetir color, y la lista los conserva todos:
no es un conjunto.

**Otras soluciones.** `colores` hace el recorrido una vez, y las otras dos trabajan sobre su lista,
que nunca es vacía: `unidos` junta las cadenas con la coma entre ellas, y `ultimo` da el último
elemento. Las dos usan la recursión de las listas no vacías del ejemplo `3-4-no-vacias`, con
`(null? (cdr l))` como caso base. Es más corta de pensar, pero recorre la muñeca y después la lista.

::: solucion 4-1-13 desde-la-lista
:::

## Ejercicio 4-1-14 — Pelotas en movimiento {#ejercicio-4-1-14}

**Las pelotas para escribir.** Cada pedido se traduce campo por campo: la posición es un punto y la
velocidad, otro registro. Como el eje `y` crece hacia arriba, moverse hacia abajo es un `dy`
negativo, y caer en línea recta es `dx` igual a 0. La lista literal
`'(pelota (punto 10 20) (velocidad 3 -2))` da el mismo valor, y Verificar la acepta; con los
constructores, en cambio, el dato no depende de cómo se guarda una pelota.

**Ejemplos primero.** La pelota `(pelota (punto 1 2) (velocidad 3 4))`:

- está en pantalla: `fuera-de-pantalla?` da `#f`;
- un tic después está en `(punto 4 6)`, con la misma velocidad;
- con gravedad, su velocidad pasa a ser `(velocidad 3 3)`, y sigue en `(punto 1 2)`.

**A. Los cuatro bordes.** Una pelota está afuera si se pasó por la izquierda (`x` menor que 0), por la
derecha (`x` mayor que 400), por abajo o por arriba. Son cuatro preguntas unidas con `or`. La
posición está dos registros adentro: `(punto-x (pelota-posicion b))`. Un `let` la nombra una vez, y
el resto de la función habla de `x` y de `y`. El borde es pantalla: por eso las comparaciones son
estrictas.

**B. Dos funciones que cooperan.** `pelota-movida` no suma coordenadas: le pide a `punto-movido` el
punto nuevo, y arma la pelota con ese punto y la misma velocidad. Es una «lista de deseos»: al
escribir `pelota-movida` se supone que `punto-movido` existe, y después se la escribe. Probar las dos
por separado sirve para saber cuál falla. Los casos de `punto-movido` cubren:

- una suma común, `(punto 1 2)` más `(velocidad 3 4)`, que da `(punto 4 6)`;
- velocidades negativas, que restan;
- la velocidad cero, que deja el punto donde estaba;
- un punto que cruza un borde: `punto-movido` no sabe de pantallas, y el resultado puede quedar
  afuera.

Los de `pelota-movida` repiten la idea con pelotas enteras, y en cada uno la velocidad del resultado
es la misma que la de la pelota.

**C. Un registro nuevo con un campo cambiado.** La gravedad cambia un campo de un campo: la `dy` de la
velocidad. Se construye una velocidad nueva, con la `dx` copiada y la `dy` rebajada, y una pelota
nueva con la posición copiada y esa velocidad. Es `punto-con-x` de `4-1-registro-nuevo`, un nivel más
adentro.

**D.** `anillo-agrandado` copia el centro y suma uno al radio: el mismo patrón, con un solo nivel.

**E. Un mundo, desde su plantilla.** El mundo tiene dos campos: el tiempo se usa directo, y la lista
de pelotas pide su propia función, porque es una lista. `pelotas-movidas` es la recursión del
capítulo 3 con `pelota-movida` sobre cada elemento:

1. **Un ejemplo.** Dos pelotas, en `(0 0)` y en `(10 10)`, con velocidades `(1 1)` y `(-2 0)`.
2. **Cabeza y cola.** La cabeza es la primera pelota; la cola, la lista de la segunda.
3. **El resultado sobre la cola.** La segunda pelota, movida a `(8 10)`.
4. **Cómo combinar.** Poner adelante la primera pelota movida, con `cons`.

**La versión intermedia que falla.** Un `mundo-siguiente` que aplica `pelota-movida` a
`(mundo-pelotas m)` falla: `pelota-movida` recibe una pelota, y le llega una lista. El tipo de cada
campo dice qué función lo atiende: un número se suma, una lista se recorre.

::: solucion 4-1-14
:::

**Ambigüedades del enunciado.** «Salió de la pantalla» podría mirar el radio de la pelota y no solo
su centro: el enunciado la trata como un punto. «Rebajada en `gravedad` unidades» supone que la
gravedad tira hacia abajo, hacia `y` menor, como el eje de esta pantalla; en una pantalla con el eje
`y` hacia abajo, como la de los programas gráficos, la gravedad sumaría.

**Otras soluciones.** `en-pantalla?` pregunta lo contrario, con `<=` de tres argumentos, que pide que
los tres números estén en orden: `(<= 0 x 400)`. `fuera-de-pantalla?` es su negación. La función
recibe el punto y no la pelota, así que sirve también para el centro de un anillo. Los casos de
prueba son otros: cualquier lista correcta y suficiente sirve.

::: solucion 4-1-14 con-entre
:::

**Lo que Verificar no ve.** Las pruebas comparan valores, así que no ven la regla de oro: un
`pelota-con-gravedad` escrito con `caddr` sobre la pelota pasa igual. En la parte B, Verificar
comprueba que cada resultado esté bien calculado, que haya tres casos y alguno con velocidad negativa;
no puede saber si los casos se calcularon a mano o con la función.

## Ejercicio 4-1-15 — Variantes chicas {#ejercicio-4-1-15}

**Ejemplos primero.**

- Una boa de 300 de largo y 4 de grosor necesita 300 · 4 · 4 = 4800, y cabe en una jaula de 5000; con
  grosor 5 necesita 7500, y no cabe.
- Una película común de 5000 pesos estrenada en 2020 pierde 6 · 300 = 1800 pesos en 2026, y vale
  3200; estrenada en 2000 perdería 7800, más que su precio, y vale el piso, 1000.
- Una historia que empieza con 500000, tiene un recorte del 10 % y después un ascenso de 50000 termina
  en 450000 + 50000 = 500000.

**A. Una cláusula de `case` por variante.** Cada animal necesita un lugar distinto, calculado con sus
propios campos. `lugar-necesario` despacha por la etiqueta, como `precio` en
`4-1-catalogo-etiquetado`, y `cabe?` solo compara. Separar la cuenta de la comparación deja
`lugar-necesario` lista para otras preguntas: qué animal ocupa más, cuánto lugar necesita todo el
zoológico.

**B. Predicados para un valor cualquiera.** `animal?` recibe cualquier cosa: un número, una cadena,
la lista vacía. Si no es un par, no tiene `car`, y `(car 7)` daría un error. Por eso primero
`(pair? x)`, y solo si es un par, la etiqueta. `case` admite varias etiquetas en una misma cláusula:
`((elefante boa tortuga) #t)`. La versión intermedia que falla es `(eq? (etiqueta x) 'elefante)`
sin el `pair?`: funciona con los animales y da un error con `7`, justo el valor que la función debe
rechazar. Es la diferencia entre `punto?`, que recibe cualquier cosa, y `numero?` de
`4-1-numero-o-error`, que solo recibe resultados.

**C. Un piso con `max`.** El precio rebajado es `(- base (* rebaja-anual años))`, y el piso se
impone con `(max piso rebajado)`: si el rebajado es menor, gana el piso. La clásica ignora el año.

**D. Casos para una función con variantes.** Una lista de casos útil tiene al menos uno por
variante, porque cada cláusula del `case` es código distinto que puede fallar. Con dos escritos, un
saludo y una foto, la lista recorre las tres. El escrito vacío prueba un borde de las cadenas.

**E. Un tipo recursivo con un número como variante.** La historia es un número, o un recorte, o un
ascenso: una unión de un número y dos registros. Las dos variantes compuestas contienen otra
historia, y la recursión va ahí. El número no tiene etiqueta, así que no se puede despachar con
`case` sobre `(etiqueta h)`: `(car 500000)` es un error. El `cond` pregunta primero `number?`, y
después los predicados de las variantes etiquetadas, que miran `pair?` antes que la etiqueta. El
recorte multiplica el sueldo anterior por lo que queda: 10 % menos es multiplicar por 90/100. El orden
importa: un recorte del 10 % después de un ascenso de 50000 recorta también el aumento, y deja
495000.

`minutos-de-programa` no recurre: ni la película ni la serie contienen otro programa.

::: solucion 4-1-15
:::

**La plantilla de un vehículo.** La flota tiene tres variantes, y la plantilla de una función que
recibe un vehículo tiene una cláusula por cada una, con los campos de esa variante:

```scheme sin-ejecutar
(define (f v)
  (case (etiqueta v)
    ((auto) (... (auto-patente v) ... (auto-pasajeros v) ...))
    ((camioneta) (... (camioneta-patente v) ... (camioneta-carga v) ...))
    ((colectivo) (... (colectivo-patente v) ... (colectivo-linea v) ...))))
```

**Ambigüedades del enunciado.** `animal?` mira solo la etiqueta: `(elefante "grande")` le parece un
animal, aunque su volumen no es un número. Revisar también los campos haría un predicado más
estricto. «Cabe» admite la jaula justa: `<=` y no `<`. El precio de una película estrenada después del
año dado subiría por encima de la base; el enunciado supone que el año es posterior al estreno.

**Otras soluciones.** `cabe?` puede comparar en cada cláusula, sin la función auxiliar, y el cubo
puede escribirse `(expt c 3)`. Los predicados pueden usar `memq`, que busca la etiqueta en una lista
de símbolos; como `memq` devuelve la cola de la lista o `#f`, el `if` lo convierte en `#t` o `#f`. El
piso se puede imponer con un `if`, y el recorte, como una resta del porcentaje.

::: solucion 4-1-15 sin-auxiliares
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: un `cabe?` con `cadr` sobre el animal en
lugar de los selectores pasa igual.

## Ejercicio 4-1-16 — Planilla de sueldos {#ejercicio-4-1-16}

**Ejemplos primero.** Con Ana (tarifa 2500, 160 horas), Tomás (3200, 90) e Irene (2800, 0):

- `total-de-tarifas` da 2500 + 3200 + 2800 = 8500;
- `recibos` da `((recibo "Ana Paz" 400000) (recibo "Tomás Ríos" 288000) (recibo "Irene Sosa" 0))`;
- `(empleados-con-horas (list ana irene) '(100 120))` da Ana con 100 horas e Irene con 120;
- si Ana y Rosa (3000, 100) están en el centro, `sueldo-de-sucursal` del centro es
  400000 + 300000 = 700000.

**Dos niveles: la lista y el registro.** Las cuatro funciones recorren una lista, con la recursión
del capítulo 3: `car` y `cdr` sobre la **lista** están bien, porque la lista es una lista. Lo que no
se hace es mirar adentro de un **registro** con `cadr` o `cadddr`: para eso están los selectores. En
`total-de-tarifas`, `(car empleados)` es un empleado, y su tarifa es
`(empleado-tarifa (car empleados))`.

**A** es el molde «acumular» de la sección 3.4: 0 para la lista vacía, y la tarifa del primero más
el total del resto.

**B. Lo que se hace con un empleado, aparte.** Armar un recibo es trabajo sobre un solo empleado:
`recibo-de` lo hace, con `string-append` para el nombre completo y `sueldo` para el monto. `recibos`
es el molde «transformar» de la sección 3.5, con `recibo-de` sobre cada elemento. Separarlas deja
cada función con un solo tipo de dato: `recibo-de` sabe de empleados, y `recibos`, de listas.

**C. Dos listas a la vez.** Es `cremallera` del ejercicio 3-5-04, con un cambio en la combinación:
en lugar de poner juntos el empleado y sus horas, se construye un empleado nuevo con las horas.
`empleado-con-horas` es el patrón de `libro-con-titulo` en `4-1-registro-nuevo`: llama al
constructor con el campo nuevo y copia los otros tres con sus selectores. El caso base pregunta por
las dos listas: si cualquiera se terminó, no hay más pares.

**La versión intermedia que falla.** `(cons (list (car empleados) (car horas)) …)` empareja bien, pero
da listas `(empleado horas)`, no empleados: `sueldo` sobre una de ellas pide la tarifa con `cadddr`,
y la lista tiene solo dos elementos: da un error. El ejercicio pide registros, y el registro se arma con su constructor.

**D. Acumular con una condición.** Como `titulos-de-peliculas` en `4-1-catalogo-etiquetado`, pero
sumando: si el puesto es de la sucursal, su sueldo cuenta; si no, se sigue con el resto. Un puesto
tiene un empleado adentro: su sueldo es `(sueldo (puesto-empleado p))`, un registro dentro de otro,
como el punto dentro del segmento.

::: solucion 4-1-16
:::

**Por qué un puesto y no un campo más.** El empleado podría tener un quinto campo, la sucursal. Pero
entonces todas las funciones que ya existen, y que crean empleados de cuatro campos, tendrían que
cambiar. El puesto agrega la sucursal **por fuera**, sin tocar al empleado: el empleado sigue siendo
el de la sección.

**Ambigüedades del enunciado.** Las sucursales son símbolos y se comparan con `eq?`. Si un empleado
aparece en dos puestos, en dos sucursales, su sueldo cuenta en las dos. Si las dos listas de C
tienen distinto largo, el enunciado descarta lo que sobra, como `cremallera`; otra decisión razonable
sería considerarlo un error.

**Otras soluciones.** `total-de-tarifas` y `sueldo-de-sucursal` con un acumulador y `let` con
nombre, como en la sección 3.7; `recibos` sin función auxiliar, con un `let` que nombra al empleado.

::: solucion 4-1-16 con-acumulador
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven la regla de oro, y un
`total-de-tarifas` que toma la tarifa con `cadddr` pasa igual. Cambiar la representación del empleado,
como propone la sección, lo descubriría.

## Ejercicio 4-1-17 — Personas {#ejercicio-4-1-17}

**Ejemplos primero.** Ana Paz, de 25 años, y Ana Gil, de 61, son tocayas; Ana Paz y Bruno Paz, no:
comparten el apellido, no el nombre. Ana es joven, y Bruno, con 30, ya no. La descripción de Ana es
`"Ana Paz, 25 años"`, y la de un bebé de un año, `"Teo Luna, 1 año"`.

**Las tres, desde la plantilla.** Ninguna recorre nada: cada una usa los selectores de los campos que
necesita y nada más.

- `tocayos?` compara dos nombres. Son cadenas, y las cadenas se comparan con `string=?` (o con
  `equal?`), nunca con `eq?`: dos cadenas con las mismas letras pueden ser dos objetos distintos.
- `joven?` compara la edad con `edad-de-joven`. La constante tiene nombre para que el límite se cambie
  en un solo lugar.
- `descripcion-de-persona` arma la cadena con `string-append`; la edad es un número, y
  `number->string` la convierte.

**La versión intermedia que falla.** `(string-append … (number->string (persona-edad p)) " años")`
pasa todas las pruebas menos una: el bebé queda con `"1 años"`. El singular es un caso aparte, y una
función auxiliar, `texto-de-edad`, lo atiende sin cargar a la descripción con la pregunta.

**Devolver en lugar de mostrar.** La fuente pide mostrar a la persona. En la Parte I nada se muestra:
la función **devuelve** la cadena, y quien la llama decide qué hacer con ella, como
`texto-de-resultado` en `4-1-numero-o-error`. El REPL ya la escribe.

::: solucion 4-1-17
:::

**Ambigüedades del enunciado.** «Mismo nombre» se toma letra por letra: `"Ana"` y `"ana"` no son
tocayas con `string=?`; con `string-ci=?`, que no distingue mayúsculas, lo serían. Los nombres
compuestos no tienen trato aparte: «Ana María» y «Ana» no son tocayas, porque se compara el campo
entero. Con 30 años, la persona ya
no es joven: «menos de».

**Otras soluciones.** `equal?` compara cadenas como `string=?`. El singular puede resolverse dentro de
la descripción: el número se escribe siempre, y un `if` elige entre `" año"` y `" años"`.

::: solucion 4-1-17 singular-adentro
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: un `joven?` escrito con `cadddr` sobre la
persona pasa igual, aunque rompe la regla de oro.

## Ejercicio 4-1-18 — Etiquetar y reacomodar {#ejercicio-4-1-18}

**Ejemplos primero.**

- `(lista-etiquetada '(3 4) 'numero)` es `((numero . 3) (numero . 4))`: cada número queda en el `cdr`
  de un par.
- `(lista-etiquetada '(("Niebla" (lucia ferro))) 'pelicula)` es `((pelicula "Niebla" (lucia ferro)))`.
- `(apellido-al-final '(sosa ivan jose))` es `(ivan jose sosa)`.
- `(creador (crea-libro "El faro" '(duarte elsa)))` es `(elsa duarte)`, y el de una película es su
  director tal cual.

**A. Etiquetar es poner adelante.** `lista-etiquetada` es el molde «transformar» de la sección 3.5:
cada elemento, convertido en `(etiquetado tipo elemento)`. Con `map`, del capítulo 5, sería una
línea; aquí se escribe la recursión.

El segundo ejemplo muestra algo importante: si el dato es una lista, como `("Niebla" (lucia ferro))`,
ponerle la etiqueta con `cons` da `(pelicula "Niebla" (lucia ferro))`, **la misma lista** que arma
`crea-pelicula`. Un registro etiquetado de la sección es eso: un registro sin etiqueta con la
etiqueta adelante. Por eso los selectores de los artículos son `cadr` y `caddr`: `cadr` es el
`car` del `contenido`. Con un número, en cambio, el `cdr` es el número, y el par se escribe con punto.

**B. El primero, al final.** El apellido es el `car` del nombre, y los nombres de pila, el `cdr`.
`append` pega el `cdr` con la lista que tiene solo el apellido: `(append '(ivan jose) '(sosa))`. La
versión intermedia que falla es `(append (cdr nombre) (car nombre))`: el segundo argumento de
`append` tiene que ser una lista, y `sosa` es un símbolo, así que el resultado es
`(ivan jose . sosa)`, una lista impropia.

**C. Una operación genérica.** `creador` despacha por la etiqueta, como `titulo` en
`4-1-catalogo-etiquetado`. Cada variante sabe cómo guarda el nombre: la película lo da tal cual, y el
libro y el disco lo dan vuelta con `apellido-al-final`. Quien llama a `creador` recibe siempre la
misma forma, sin saber de qué clase es el artículo. Ese es el valor de una operación genérica:
esconder las diferencias entre las variantes.

::: solucion 4-1-18
:::

**Cuando una operación no se aplica.** Solo las películas tienen director. ¿Qué debería dar
`director` con un libro? Hay dos salidas:

- **Detener el programa con un error.** Es lo que pasa si la función no tiene cláusula para el libro.
  Entonces quien recorre la videoteca buscando, por ejemplo, las películas de un director, tiene que
  filtrar antes las películas, o el primer libro detiene la búsqueda.
- **Devolver un valor que se pueda preguntar**, como `'()` o `(error sin-director)`. La búsqueda
  puede preguntar a todos los artículos sin filtrar antes, y los que no tienen director no coinciden
  con ninguno. El riesgo es que `'()` también parezca un nombre vacío, y que el problema aparezca
  lejos de su causa. Un error etiquetado, como en `4-1-numero-o-error`, dice qué pasó.

**Ambigüedades del enunciado.** Un nombre de una sola palabra queda igual. Un nombre vacío no tiene
apellido: el enunciado supone que el nombre tiene al menos una palabra, y con `'()` la función da un
error.

**Otras soluciones.** `apellido-al-final` sin `append`: `al-final` agrega un elemento después del
último, con la recursión de siempre. `creador` con dos `if`: el libro y el disco hacen lo mismo con
campos distintos, y el `if` interior elige el campo.

::: solucion 4-1-18 sin-append
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: un `creador` que toma el nombre con `caddr`
en lugar de los selectores pasa igual.

## Ejercicio 4-1-19 — Sumar números o errores {#ejercicio-4-1-19}

**Ejemplos primero.**

- `(suma-de-numeros (crea-numero 3) (crea-numero 4))` es `(numero 7)`.
- `(suma-de-resultados (cociente 1 0) (crea-numero 4))` es `(error division-por-cero)`: el error se
  **propaga**, pasa a través de la suma sin cambiar.
- `(total-de-resultados (list (crea-numero 1) (cociente 2 0) (crea-numero 3)))` es el mismo error.

**A. Desenvolver, operar, envolver.** Un resultado no es un número: es un registro que **tiene** un
número. `(+ r s)` da un error, porque `+` recibe dos listas. Hay que sacar los valores con
`numero-valor`, sumarlos y envolver la suma con `crea-numero`, para que el resultado sea otra vez del
tipo `resultado`. Con un error, `numero-valor` devolvería el motivo, un símbolo, y la suma fallaría:
por eso A pide solo números.

**B. Una cláusula por caso.** Dos resultados, cada uno de dos variantes, dan cuatro combinaciones. No
hacen falta cuatro cláusulas:

- si el primero es un error, la respuesta es él, sea lo que sea el segundo;
- si no, y el segundo es un error, la respuesta es el segundo;
- si no, los dos son números, y vale A.

El orden de las preguntas decide qué error gana cuando los dos lo son: el primero.

**La versión intermedia que falla.** Una `suma-de-resultados` que devuelve `(crea-error 'suma)` cuando
alguno es un error avisa que hubo un error, pero pierde el motivo: quien recibe `(error suma)` no
sabe que se dividió por cero. Las pruebas comparan el error entero, y fallan. Propagar es devolver
el **mismo** error.

**C. El molde «acumular» con resultados.** El neutro ya no es 0: es `(numero 0)`, un resultado; y la
combinación ya no es `+`: es `suma-de-resultados`. Cada error de la lista se propaga por todas las
sumas de afuera hasta el final. Si hay dos, gana el de más a la izquierda, porque B prefiere el
primero.

::: solucion 4-1-19
:::

**La misma idea en Haskell.** Con patrones, cada ecuación dice qué variante espera, y el resto lo
atiende la última:

```haskell
sumaDeResultados :: Either String Int -> Either String Int -> Either String Int
sumaDeResultados (Right a) (Right b) = Right (a + b)
sumaDeResultados (Left e)  _         = Left e
sumaDeResultados _         (Left e)  = Left e
```

La primera ecuación sola es la parte A: con un error, no hay ecuación que lo atienda, y la función no
está definida.

**Ambigüedades del enunciado.** Con dos errores, el enunciado elige el primero; otra decisión
razonable sería juntar los dos motivos. La suma de una lista vacía es `(numero 0)`, y no un error.

**Otras soluciones.** B preguntando primero el caso feliz, con `and`. C con un acumulador, como en la
sección 3.7: el primer error que aparece termina la recorrida y se devuelve, sin mirar el resto de la
lista. La versión recursiva, en cambio, recorre la lista entera antes de propagar el error.

::: solucion 4-1-19 corta-en-el-error
:::

**Lo que Verificar no ve.** Las pruebas comparan valores, así que no ven la regla de oro: una suma que
toma el valor con `cadr` sobre el resultado pasa igual.

## Ejercicio 4-1-47 — Fechas con dos variantes {#ejercicio-4-1-47}

**Ejemplos primero.** Con `revolucion` igual a `(fecha-larga 25 mayo 1810)` e `independencia` igual a
`(fecha-corta 9 7 1816)`:

- `(fecha-larga-mes revolucion)` es `mayo`, y `(fecha-larga-periodo revolucion)`, 1810;
- `(fecha-larga-de independencia)` es `(fecha-larga 9 julio 1816)`, y
  `(fecha-larga-de revolucion)`, la misma `revolucion`;
- `(fecha-de-lista-mda '(7 9 1816))` es `(fecha-corta 9 7 1816)`, y `(fecha-de-lista-mda '(13 9
  1816))`, la desconocida: no hay mes 13;
- `(lista-mda revolucion)` es `(5 25 1810)`.

**Los selectores.** Una fecha larga es una lista de cuatro elementos: la etiqueta, el día, el mes y el
año. Cada selector toma uno con `cadr`, `caddr` o `cadddr`, como los de la fecha corta, que ya están
escritos. Las dos variantes guardan los campos en los mismos lugares, pero cada una tiene sus propios
selectores: si mañana la fecha larga pone el año primero, cambian los suyos y nada más.

**Por qué alcanza con car y cdr.** `(crea-fecha-corta 9 7 1816)` arma la lista con `list`, que es una
cadena de `cons`: `(cons 'fecha-corta (cons 9 (cons 7 (cons 1816 '()))))`. El selector del día es
`cadr`, el `car` del `cdr`. Por las dos reglas del par, `(cdr (cons x l))` es `l` y
`(car (cons x l))` es `x`, así que `(fecha-corta-dia (crea-fecha-corta d m p))` es siempre `d`, sean
cuales sean los datos. Es lo que anunció la solución del
[ejercicio 1-3-02](../capitulo-01-arranque-rapido/soluciones-1-3.md#ejercicio-1-3-02): un dato de
varios campos, como las partes de una fecha, se arma con `cons` y se desarma con `car` y `cdr`, y quien
lo usa solo necesita esas reglas. Aquí, además, las esconden un constructor y sus selectores.

**Una cláusula por variante.** `fecha-larga-de` recibe una fecha de cualquiera de las tres variantes, y
tiene una cláusula para cada una:

- una fecha larga ya está como se pide, y se devuelve tal cual;
- una corta se arma de nuevo con el constructor de la larga, con el día y el año copiados y el mes
  traducido por `nombre-de-mes`;
- una desconocida sigue desconocida: no hay nada que convertir.

`fecha-corta-de` es la misma función al revés, con `numero-de-mes`. Las dos devuelven fechas nuevas, y
la que reciben no cambia.

**Una versión intermedia que falla.** Una `fecha-larga-de` sin la cláusula de la desconocida, con
`(if (fecha-larga? f) f (crea-fecha-larga …))`, trata a la desconocida como si fuera corta: le pide el
día con `cadr` a la lista `(fecha-desconocida)`, que tiene un solo elemento, y da un error.

**El otro orden.** `fecha-de-lista-mda` recibe una lista, no una fecha: ahí `car`, `cadr` y `caddr` son
legítimos, porque la lista no es un registro del programa sino un dato que llega de afuera, con su
propio orden. `let` nombra cada parte, y el constructor la pone en el orden de la fecha corta. Si el mes
o el día no son posibles, la función devuelve la variante desconocida, en lugar de armar una fecha que
no existe o de detenerse con un error. `lista-mda` pasa primero la fecha a la variante corta, así que
sirve con las dos, y arma la lista con los selectores en el otro orden.

::: solucion 4-1-47
:::

**Ambigüedades del enunciado.** `fecha-de-lista-mda` revisa solo que el día vaya de 1 a 31: acepta el
31 de abril o el 30 de febrero. Revisar el largo de cada mes, con los años bisiestos, es lo que hacía
el ejercicio 2-5-26. Tampoco se pide `lista-mda` de una fecha desconocida: con la solución, da un
error al pedirle el mes; otra decisión razonable sería devolver la lista vacía.

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `fecha-larga-de` usa `cadr` sobre la
fecha corta en lugar de sus selectores. Como las dos variantes guardan los campos en el mismo lugar,
esa versión pasa todas las pruebas.

**Otras soluciones.** `lista-mda` con una cláusula por variante, sin pasar por la corta: si es corta,
lee sus campos; si es larga, lee los suyos y traduce el mes.

::: solucion 4-1-47 por-variante
:::

**Referencias.** La fecha desconocida es una variante sin campos, como el «sin dato» que conviene tener
en cualquier tipo enumerado: el error como dato del ejemplo 4-1-numero-o-error. Los meses del año son
un tipo enumerado, como las luces del semáforo del ejercicio 4-1-44.

## Ejercicio 4-1-20 — Otra representación y la jugada como dato {#ejercicio-4-1-20}

**Las filas para predecir.** `estado-sin-fichas` resta sin mirar cuántas fichas hay, y
`(crea-estado -2 2)` es 10 · (−2) + 2 = −18. Ese número no tiene la forma de ningún estado, y
`fichas-en` lo lee como puede: `quotient` trunca hacia el cero y da −1, y `remainder` da −8. El
montón 2, que la jugada no tocaba, aparece con −8 fichas: en esta representación, un error en un
montón contamina al otro, porque los dos comparten un mismo número. Con la representación de pares
del texto, el error se quedaría en su montón: `(-2 . 2)`. En las dos, el estado es imposible.

**A. Ejemplos primero.** `(crea-estado-b 3 25)` es 325, y `(fichas-en-b 9942 2)` es 42. Es la
representación del texto con 100 en lugar de 10: cada montón ocupa dos cifras, y `quotient` y
`remainder` por 100 las separan. Solo cambian el constructor y el selector; `total-de-fichas`,
`estado-sin-fichas` y `estado-siguiente` siguen funcionando sin tocar una letra, y las pruebas de Verificar
lo comprueban: después de las primeras, redefinen `crea-estado` y `fichas-en` con las de cuatro
cifras y repiten la batería.

**B. Una precondición que se vuelve parte de la operación.** La función del texto suponía que había
fichas suficientes: era una **precondición**, que nadie revisaba. La corrección saca
`(min cantidad (fichas-en estado monton))`: lo pedido, o todo lo que hay si se pidió de más. Lo demás
no cambia. Como `estado-sin-fichas` usa solo `crea-estado` y `fichas-en`, la corrección vale para
todas las representaciones a la vez.

**La versión intermedia que falla.** Una `estado-sin-fichas` corregida con la cuenta a mano,
`(- estado (* 10 sacadas))` para el montón 1, funciona con dos cifras y falla con cuatro: sabe cómo está
guardado el estado. Las pruebas «con 99» la descubren.

**C. Un tipo nuevo, desde su interfaz.** La jugada tiene dos datos, y la interfaz es un constructor y
dos selectores. Las **ecuaciones** dicen cómo se relacionan, sin decir cómo se guarda:

$$
\text{jugada-fichas}(\text{crea-jugada}(f, m)) = f \qquad
\text{jugada-monton}(\text{crea-jugada}(f, m)) = m
$$

Cualquier representación que las cumpla sirve, y las pruebas solo preguntan eso. `estado-siguiente`
desarma la jugada con sus selectores y le pasa los dos números a `estado-sin-fichas`.

::: solucion 4-1-20
:::

**Por qué una etiqueta.** La solución guarda la jugada como `(jugada 2 1)`. Si el estado y la jugada
fueran los dos pares, `(cons 2 1)` podría ser cualquiera de los dos, y nada impediría llamar a
`estado-siguiente` con los argumentos al revés: la jugada haría de estado, el estado de jugada, y el
resultado sería un número sin sentido, sin ningún error. Con la etiqueta, el dato dice qué es, y un
predicado `jugada?` podría revisarlo antes de operar.

**Ambigüedades del enunciado.** Sacar de más podría también ser un error devuelto, como en
`4-1-numero-o-error`, o una jugada rechazada que deja el estado igual. El enunciado elige vaciar el
montón. Una cantidad negativa agregaría fichas: ninguna versión lo revisa.

**Otras soluciones.** `estado-sin-fichas` por casos, con un `if` que decide cuántas quedan. Y la
jugada como un par con punto, sin etiqueta: las ecuaciones se cumplen igual, y las pruebas pasan.

::: solucion 4-1-20 jugada-como-par
:::

**Lo que Verificar no ve.** Las pruebas cambian la representación del estado, así que una
`estado-sin-fichas` que hace cuentas con las cifras falla, y la regla de oro sí se comprueba para el
estado. Para la jugada, en cambio, no hay una segunda representación: un `estado-siguiente` que toma
las fichas con `cadr` pasa las pruebas si la jugada es una lista etiquetada.

## Ejercicio 4-1-21 — Racionales {#ejercicio-4-1-21}

**Ejemplos primero.**

- `(crea-racional 2 4)` es `(racional 1 2)`, y `(crea-racional 3 -6)`, `(racional -1 2)`: el signo
  sube al numerador.
- `(crea-racional 0 5)` es `(racional 0 1)`: `(gcd 0 5)` es 5.
- 1/2 + 1/3 es (1 · 3 + 1 · 2) / (2 · 3) = 5/6.
- 1/2 dividido −3/4 es (1 · 4) / (2 · −3) = 4/−6, que se escribe −2/3.

**El constructor hace el trabajo.** Las cuatro operaciones son las fórmulas de la escuela, y ninguna
se ocupa de reducir ni de acomodar el signo: le pasan el numerador y el denominador a
`crea-racional`, que deja todo en su forma única. Es el **invariante de representación**: todo
racional que existe está reducido y tiene el denominador positivo, porque el único que los arma es
el constructor. Así, `(suma-racional 1/2 1/2)` da `(racional 1 1)` y no `(racional 4 4)`.

**`crea-racional`, paso a paso.**

1. `gcd` da el máximo común divisor, siempre positivo: `(gcd 3 -6)` es 3.
2. Dividir los dos por él reduce sin tocar los signos: 3/−6 pasa a 1/−2.
3. Si el denominador es negativo, se cambian los dos de signo: −1/2.

`quotient` alcanza para dividir, porque la división no deja resto: `g` divide a los dos.

**La versión intermedia que falla.** Un `crea-racional` que reduce y no mueve el signo da
`(racional 1 -2)` para `(crea-racional 1 -2)` y `(racional -1 2)` para `(crea-racional -1 2)`: dos
escrituras del mismo número. Las pruebas que comparan numerador y denominador lo descubren, y
`racionales-iguales?` escrita con `=` sobre las partes también fallaría.

**`racionales-iguales?`.** Si a/b = c/d, entonces a · d = c · b: la comparación cruzada vale aunque los
racionales no estuvieran reducidos. Con el invariante, comparar numerador con numerador y denominador
con denominador también sirve.

**B. Respetar la interfaz.** La `producto-de-todos` dada sabe que el numerador es el `cadr` de la
lista: `(cadar l)` es el numerador del primero. Funciona, pero ata la función a la representación. La
versión nueva no mira adentro de nadie: multiplica el primero por el producto del resto con
`producto-racional`, que ya existe. Además de respetar la regla de oro, es más corta.

::: solucion 4-1-21
:::

**Lo que Verificar ve.** Después de la batería, las pruebas cambian la representación: un racional
pasa a ser un par con punto, `(1 . 2)`, sin etiqueta, con su propio constructor y sus selectores. Las
funciones de A y B se prueban otra vez, sin cambiar una letra. Una que use `cadr` o `cadar` sobre un
racional falla, porque el `cdr` de `(1 . 2)` es un número; la `producto-de-todos` que da el enunciado,
por ejemplo, falla ahí. Es la barrera de abstracción de SICP: las operaciones de arriba solo conocen
la interfaz, y la representación de abajo puede cambiar sin que se enteren.

**Ambigüedades del enunciado.** El enunciado excluye el denominador 0 y la división por 0. Sin esa
condición, `(crea-racional 1 0)` daría `(racional 1 0)`, porque `(gcd 1 0)` es 1: un dato que no es
un número. Un constructor más cuidadoso devolvería un error, como `cociente` en
`4-1-numero-o-error`.

**Otras soluciones.** El signo como un factor, 1 o −1, que multiplica a los dos. La resta como la suma
del opuesto, y el cociente como el producto por el inverso: menos fórmulas, cada una escrita una vez.
`producto-de-todos` con un acumulador, como en la sección 3.7.

::: solucion 4-1-21 con-opuesto-e-inverso
:::

**Referencias.** Scheme ya tiene racionales exactos: `(/ 6 -8)` es `-3/4`, con el signo arriba y
reducido, como el `crea-racional` de este ejercicio. El ejercicio 4-1-41 vuelve a estos racionales
escritos con patrones, como en Haskell.

## Ejercicio 4-1-22 — Pares clave-valor con dos representaciones {#ejercicio-4-1-22}

**Ejemplos primero.** Una remera con color rojo, talle 40 y otro color, azul:

- en la representación A es `((color . rojo) (talle . 40) (color . azul))`;
- en la B es `((color talle color) (rojo 40 azul))`;
- en las dos, `(primer-valor remera 'color)` es `rojo`, y `(valores-de-clave remera 'color)`,
  `(rojo azul)`.

**A. Otra representación, la misma interfaz.** Con dos listas paralelas, construir es guardarlas
juntas, `(list claves valores)`, y las claves y los valores son el `car` y el `cadr`: tres funciones
de una línea, que en la representación A eran recorridos. Agregar un par es agregar la clave al final
de una lista y el valor al final de la otra, con `append`. `primer-valor-b` recorre las dos listas a
la vez, como `cremallera` del ejercicio 3-5-04: cuando la clave aparece, el valor es el que está en la
misma posición de la otra lista.

**La versión intermedia que falla.** Un `lista-cv-b-con-par` que agrega con `cons` pone el par
**adelante**: las pruebas de `claves-de` lo descubren, porque la interfaz promete el orden. Y un
`primer-valor-b` que busca la clave con `member` y no avanza sobre los valores pierde la posición:
encuentra la clave, pero no sabe cuál es su valor.

**B. Código cliente.** `valores-de-clave` no sabe cómo está guardada la lista: le pide las claves y los
valores a la interfaz, y recorre esas dos listas juntas, quedándose con los valores cuya clave
coincide. Es el molde «filtrar» de la sección 3.5, sobre dos listas a la vez. Las pruebas la corren
con la representación A, después redefinen las cinco funciones de la interfaz con las de B, y la
vuelven a correr sin cambiar una letra: el código cliente no cambia.

::: solucion 4-1-22
:::

**El casillero.** La regla es la misma que en la lista clave-valor: cambian las definiciones que
saben cómo está guardado el dato, y nada más.

- **Cambian el constructor y los selectores cuyo campo se movió o dejó de existir.** El constructor
  arma la lista nueva. La capacidad ya no se guarda: `casillero-capacidad` pasa a calcularla. El
  espacio libre, que se calculaba, ahora se lee.
- **No cambia `casillero-paquetes`.** Es parte de la representación, pero su campo sigue en el mismo
  lugar.
- **No cambian los usuarios que respetan la interfaz:** `cabe?` y `casillero-con-paquete`.
- **Los que miran adentro son la trampa.** `sin-paquetes?` usa `caddr` y sigue funcionando por casualidad,
  porque los paquetes no se movieron. `lleno?` toma la capacidad con `cadr`, que ahora es el espacio
  libre: hay que cambiarlo, y nada avisa. Por eso la regla de oro: con ella, la lista de lo que cambia
  se lee en las definiciones del tipo, sin revisar todo el programa.

La segunda representación, con los usuarios sin cambios y `lleno?` corregido:

```scheme
; Segunda representación: (casillero libre paquetes).
(define (suma l)
  (if (null? l) 0 (+ (car l) (suma (cdr l)))))

(define (crea-casillero capacidad paquetes)
  (list 'casillero (- capacidad (suma paquetes)) paquetes))

(define (casillero-libre c)
  (cadr c))

(define (casillero-paquetes c)
  (caddr c))

(define (casillero-capacidad c)
  (+ (casillero-libre c) (suma (casillero-paquetes c))))

; Los usuarios, sin cambios.
(define (cabe? c medida)
  (<= medida (casillero-libre c)))

(define (casillero-con-paquete c medida)
  (crea-casillero (casillero-capacidad c) (cons medida (casillero-paquetes c))))

(define (lleno? c)
  (= (suma (casillero-paquetes c)) (casillero-capacidad c)))

(define c (casillero-con-paquete (crea-casillero 10 '(3)) 4))
c                                         ; ⇒ (casillero 3 (4 3))
(casillero-capacidad c)                   ; ⇒ 10
(cabe? c 3)                               ; ⇒ #t
(lleno? (casillero-con-paquete c 3))      ; ⇒ #t
```

Guardar el espacio libre es elegir una representación por su costo: `cabe?` ya no suma los paquetes
cada vez, y la suma se hace una sola vez, al construir.

**Ambigüedades del enunciado.** `primer-valor` da `#f` si la clave no está; si un valor guardado es
`#f`, las dos respuestas se confunden. Las dos listas de `crea-lista-cv` tienen que tener el mismo
largo: la representación A se detiene cuando se terminan las claves, y da un error si faltan
valores; la B guarda las dos tal como llegan.

**Otras soluciones.** Una sola búsqueda para todo: `valores-con-clave` da todos los valores de la
clave, y `primer-valor-b` toma su primer elemento, si lo hay. Es más corta, pero recorre las listas
enteras aunque la clave esté al principio.

::: solucion 4-1-22 con-una-busqueda
:::

**Lo que Verificar no ve.** Las pruebas cambian la representación de la lista clave-valor, así que un
`valores-de-clave` que mire los pares con `car` y `cdr` falla con las listas paralelas: aquí la regla de
oro sí se comprueba. La parte A, en cambio, es la representación misma: ahí `car` y `cadr` están
permitidos.

## Ejercicio 4-1-23 — Alturas en metros y centímetros {#ejercicio-4-1-23}

**Ejemplos primero.**

- `(altura-metros '(altura (m 1) (cm 75)))` es 1, y `(altura-centimetros '(altura (m 2)))` es 0: el
  componente no está, y una altura sin centímetros tiene 0 centímetros.
- `(crea-altura 2 0)` es `(altura (m 2))`, y `(crea-altura 0 40)`, `(altura (cm 40))`.
- De 1 m 75 cm a 2 m 10 cm faltan 35 cm: `(diferencia-de-alturas (crea-altura 2 10) (crea-altura 1
  75))` es `(altura (cm 35))`.

**Los selectores.** Un campo puede estar o no, y no siempre en el mismo lugar: los centímetros son el
segundo elemento de `(altura (cm 40))` y el tercero de `(altura (m 1) (cm 75))`. Por eso no alcanza
con `cadr` o `caddr`. Los componentes, el `cdr` de la altura, forman una lista de asociación de la
sección 3.9, con la unidad como clave: `(assq 'cm '((m 1) (cm 75)))` es `(cm 75)`, y su `cadr`, la
cantidad. Si el componente falta, `assq` da `#f`, y el selector devuelve 0. Los dos selectores hacen
lo mismo con otra unidad, así que la búsqueda va en una auxiliar, `cantidad-de`.

**El constructor.** Los casos salen de cuál de los dos números vale 0: los dos, solo los centímetros,
solo los metros o ninguno. Con 0 y 0 no queda ningún componente, y la altura es `(altura)`.

**El préstamo.** Si los centímetros de `a` no alcanzan, como en 2 m 10 cm menos 1 m 75 cm, se hace lo
de la resta en columnas: un metro de `a` pasa a ser 100 centímetros. Quedan $2 - 1 - 1 = 0$ metros y
$100 + 10 - 75 = 35$ centímetros, y el constructor omite el 0.

**Una versión intermedia que falla.** Una `altura-centimetros` escrita como `(cadr (caddr a))` pasa
las pruebas con una altura completa, pero `(altura (cm 40))` tiene dos elementos y su `caddr` es un
error, y en `(altura (m 2))` no hay centímetros que tomar. La representación que omite los ceros obliga a buscar el componente.

::: solucion 4-1-23
:::

**Ambigüedades del enunciado.** El enunciado no dice qué es una altura de 0 m 0 cm; la solución da
`(altura)`, sin componentes, cuyos selectores dan 0 y 0. Tampoco dice qué pasa si `b` es mayor que `a`:
la diferencia quedaría negativa, y el constructor armaría una altura con cantidades negativas. Las
pruebas no lo preguntan.

**Lo que Verificar no ve.** Las pruebas miran valores. Una `diferencia-de-alturas` que tome los
campos con `cadr` sobre la altura pasa las que usan alturas completas, y falla en las otras; pero una
que arme el resultado con `list` en lugar de `crea-altura`, y omita los ceros por su cuenta, las pasa.
Que el código use solo el constructor y los selectores se revisa leyéndolo.

**Otras soluciones.** Todo en centímetros: 2 m 10 cm son 210 cm, y 1 m 75 cm, 175; la resta da 35, y
`quotient` y `remainder` por 100 la separan otra vez en metros y centímetros. El préstamo queda a cargo
de la aritmética y no hace falta un `cond`. Esta versión también busca el componente sin `assq`, con
una recursión sobre la lista de componentes, y arma el constructor agregando cada componente solo si
no vale 0.

::: solucion 4-1-23 por-centimetros
:::

**Referencias.** La búsqueda por clave es la de `valor-de` de la sección 3.9; el ejercicio 4-1-02
pasaba de horas y minutos a minutos desde la medianoche, como aquí de metros y centímetros a
centímetros.

## Ejercicio 4-1-24 — Alumnos y notas {#ejercicio-4-1-24}

**Ejemplos primero.** Un dato por cada situación que el enunciado nombra:

| Notas | Qué pasó | `nota-final` 1 y 2 | `recursa?` | `recupero?` | `recupero-de-gusto?` |
|---|---|---|---|---|---|
| `(crea-notas 7 8 no-rindio no-rindio)` | aprobó los dos | 7 y 8 | `#f` | `#f` | `#f` |
| `(crea-notas 4 8 7 no-rindio)` | recuperó el primero | 7 y 8 | `#f` | `#t` | `#f` |
| `(crea-notas 4 8 5 no-rindio)` | desaprobó el recuperatorio | 5 y 8 | `#t` | `#f` | `#f` |
| `(crea-notas 6 9 8 no-rindio)` | subió el 6 a un 8 | 8 y 9 | `#f` | `#f` | `#t` |
| `(crea-notas no-rindio 7 no-rindio no-rindio)` | faltó al primero | -1 y 7 | `#t` | `#f` | `#f` |

Armar estos datos antes de escribir las funciones es la mitad del ejercicio: cada fila es un caso que
alguna función tiene que distinguir, y las pruebas de Verificar son estas mismas filas.

**Funciones chicas con nombre.** Todas las preguntas hablan de «rindió» y de «aprobada»: dos
auxiliares, `rindio?` y `aprobada?`, las dicen una vez. Con ellas, `nota-final` es un `if`: el
recuperatorio si se rindió; si no, el parcial.

**`recursa?`, `recupero?` y `recupero-de-gusto?`.** Cada una es una pregunta por parcial, repetida
para el 1 y el 2 con `or`. La pregunta por un parcial va en una auxiliar que recibe `k`, como
`fichas-en` recibía el montón en el ejemplo del juego:

- recursa si la nota final de algún parcial no está aprobada;
- recuperó el parcial `k` si el parcial no estaba aprobado y el recuperatorio se rindió y se aprobó;
- lo recuperó de gusto si el parcial ya estaba aprobado y el recuperatorio se rindió.

**`recursantes`.** Es el molde «filtrar» de la sección 3.5, con dos selectores en el camino: se
pregunta por las notas del alumno, y se guarda su nombre. Es la plantilla de una función que consume
un registro, adentro de la plantilla de una lista.

::: solucion 4-1-24
:::

**El centinela funciona por casualidad.** `aprobada?` compara con 6, y `(>= -1 6)` es `#f`: un parcial
ausente sin recuperatorio cuenta como desaprobado sin que nadie lo haya pedido. Pero el -1 es un
número cualquiera para Scheme, y cualquier cuenta lo acepta: el promedio de `(crea-notas no-rindio 7
no-rindio no-rindio)` daría $(-1 + 7) / 2 = 3$, una nota que nadie sacó. Y `recupero?` necesita
preguntar `rindio?` antes de `aprobada?` solo por claridad: con -1, `aprobada?` ya da `#f`. El
centinela obliga a recordar, en cada función, que una nota puede no ser una nota.

**Ambigüedades del enunciado.** «Si se rindió el recuperatorio, su nota reemplaza a la del parcial,
aunque sea menor» es la regla elegida: con ella, quien rinde de gusto y baja de un 7 a un 3 recursa.
Otra regla razonable sería quedarse con la mayor de las dos. Las pruebas usan la del enunciado.

**Lo que Verificar no ve.** Las pruebas arman las notas con `crea-notas` y miran valores; una
solución que use `(car (cadr n))` en lugar de `nota-de-parcial` las pasa igual. La regla de oro se
revisa leyendo el código.

**Otras soluciones.** Sin centinela: una instancia es una variante, `(ausente)` o `(nota n)`, como el
número o error de la sección. `crea-notas` sigue recibiendo -1, para que las pruebas no cambien, pero lo
traduce a `(ausente)` adentro del constructor, y desde ahí ninguna función compara con -1: preguntan
`ausente?`, y `aprobada?` responde `#f` para un ausente porque lo dice, no por casualidad. Un promedio
con un ausente sería un error en `instancia-valor`, en lugar de un 3.

::: solucion 4-1-24 con-variante
:::

**Referencias.** El número o error de `4-1-numero-o-error` es la misma idea que la variante
`ausente`; el molde «filtrar» es el de la sección 3.5.

## Ejercicio 4-1-25 — Ordenar registros {#ejercicio-4-1-25}

**Ejemplos primero.** Con Ana (1200 puntos), Beto (3400) y Ceci (800), `(jugadores-por-puntaje (list
ana beto ceci))` es la lista de Beto, Ana y Ceci. Con Dino, que también tiene 3400 puntos y viene
antes que Beto en la lista, el orden es Dino, Beto, Ana, Ceci: el empate deja a cada uno donde venía.
`(fecha-anterior? (crea-fecha 30 4 2026) (crea-fecha 2 5 2026))` es `#t`: el 30 es mayor que el 2, pero
abril va antes que mayo.

**El molde es el de la sección 3.6.** `ordenada-por-insercion` ordena el resto y le inserta el primero
en su lugar; `insertado-en-orden` copia los que van antes y pone el nuevo delante del primero que no
va antes. Para ordenar registros, cambia **una sola cosa**: la pregunta «¿va antes?». Con números era
`<=`; con jugadores es «¿tiene más puntos?», que no es una primitiva sino una función auxiliar con
nombre, `mas-puntos?`:

```scheme sin-ejecutar
(define (insertado-por-puntaje j l)
  (cond ((null? l) (list j))
        ((mas-puntos? (car l) j) (cons (car l) (insertado-por-puntaje j (cdr l))))
        (else (cons j l))))
```

El nuevo, `j`, pasa por encima de los que van **estrictamente** antes que él, y se queda delante del
primero que no: ante un empate, se queda adelante. Como el que se inserta es el primero de la lista
original, y los empatados con él venían después, el orden de los empates se conserva. Si la pregunta
fuera «¿tiene al menos tantos puntos?», el nuevo pasaría también por encima de los empatados: Dino
quedaría después de Beto, al revés de como venían. Es la versión intermedia que la prueba «un empate
conserva el orden» descubre.

**Fechas.** `fecha-anterior?` compara como un diccionario: decide el año; si es el mismo, el mes; si
también, el día. Cada `cond` pregunta primero si los dos valores son distintos, y en ese caso los
compara; si son iguales, pasa al siguiente campo. `mensaje-anterior?` compara las fechas de dos
mensajes, y la inserción es la de los jugadores con otra pregunta.

**Tildes.** `string<?` compara las cadenas carácter por carácter, por su código, y las letras con
tilde tienen códigos más altos que todas las letras sin tilde: `(string<? "Ángela" "Bruno")` es `#f`.
`sin-tildes` pasa la cadena a una lista de caracteres con `string->list`, cambia cada uno con
`letra-sin-tilde`, que lo busca en la tabla `tildes` con `assv` (los caracteres se comparan con
`eqv?`), y la arma otra vez con `list->string`. La recursión sobre la lista es el molde «transformar»
de la sección 3.5.

**Puntos.** El más cercano al origen es el de menor distancia, y para comparar distancias alcanza con
sus cuadrados, $x^2 + y^2$, sin `sqrt`: la cuenta queda exacta, como en `contiene?` de las figuras.

::: solucion 4-1-25
:::

**Cuatro veces lo mismo.** Las cuatro inserciones y los cuatro ordenamientos son iguales salvo por el
nombre de la comparación. Escribirlas una sola vez, con la comparación como argumento, necesita
funciones que reciben funciones: el capítulo 5 lo hace, y `sort` de la biblioteca del curso ya es así.

**Ambigüedades del enunciado.** La tabla `tildes` no trae la eñe: «Peña» se compara por el código de
la ñ, que es mayor que el de cualquier letra sin tilde, y quedaría después de «Pezo», no antes, como
en el diccionario. Tampoco se distinguen mayúsculas: «ana» iría después de «Bruno». Los datos de las
pruebas empiezan con mayúscula y no tienen eñe.

**Lo que Verificar no ve.** Que la comparación sea una función auxiliar con nombre, y que las
funciones lean los registros con sus selectores, se revisa leyendo el código.

**Otras soluciones.** Cada registro se resume en una **clave** que se compara con `<=`, como los
números del modelo: la fecha 30/4/2026 es el número 20260430, que ordena igual que la fecha; un punto,
su distancia al cuadrado; un remitente, su nombre sin tildes, comparado con `string<=?`; y un jugador,
su puntaje con el signo cambiado, para que más puntos sea una clave menor. Con `<=` y el nuevo delante,
los empates también se conservan.

::: solucion 4-1-25 por-clave
:::

**Referencias.** `insertado-en-orden` y `ordenada-por-insercion` son los de la sección 3.6; el punto
es el de `4-1-registros`.

## Ejercicio 4-1-26 — Una colección de canciones {#ejercicio-4-1-26}

**Ejemplos primero.** La colección de ejemplo tiene seis pistas de tres álbumes, y dura
$245 + 198 + 312 + 221 + 187 + 243 = 1406$ segundos. «Ruta 40» tiene tres pistas: «Viento de la
puna», «Salinas» y «Cuesta arriba». De ellas, las escuchadas después del 1/1/2026 son la primera (el
12/3/2026) y la tercera (el 30/4/2026); «Salinas» se escuchó en noviembre de 2025. Agrupada, la
colección es una lista de tres listas: las tres de «Ruta 40», las dos de «Costa y monte» y la de
«Nocturnos».

**A, B y C son moldes conocidos.** `tiempo-total` es el molde «acumular» de la sección 3.4, con un
selector delante del `car`: se suman los segundos, no las pistas. `pistas-del-album` es el molde
«filtrar» de la sección 3.5, con la pregunta `(string=? (pista-album (car pistas)) album)`; los
álbumes son cadenas, y se comparan con `string=?`, no con `eq?`. `escuchadas-despues` filtra con dos
condiciones; la pregunta por una pista va en una auxiliar, `escuchada-despues?`, que lee como el
enunciado: es del álbum y la fecha dada es anterior a su última escucha.

**«Después» con `fecha-anterior?`.** La pista se escuchó después de `fecha` si `fecha` es anterior a
su última escucha: `(fecha-anterior? fecha (pista-escuchada p))`, con los argumentos en ese orden. Al
revés, `(fecha-anterior? (pista-escuchada p) fecha)`, daría las escuchadas **antes**: la prueba
«escuchadas después de una fecha» lo descubre. El mismo día no cuenta como después.

**D, en dos pasos.** Agrupar es más sencillo si se sabe de antemano qué grupos hay:

1. **Los nombres de los álbumes, sin repetir.** `nombres-de-albumes` da uno por pista,
   `("Ruta 40" "Costa y monte" "Ruta 40" …)`, y `sin-repetidos`, la del ejemplo `3-9-frecuencias`,
   se queda con la primera aparición de cada uno: deja el primero, y borra sus repeticiones del resto
   con `sin-todos` **antes** de seguir. Así los álbumes quedan en el orden en que aparecen por
   primera vez.
2. **Las pistas de cada uno.** `grupos` recorre la lista de nombres y arma, para cada uno,
   `(pistas-del-album nombre pistas)`: la parte B, usada como pieza. Como `pistas-del-album` conserva
   el orden de la colección, cada grupo también.

**Una versión intermedia que falla.** Un `sin-repetidos` que se queda con un nombre solo si **no**
vuelve a aparecer en el resto, con `member`, se queda con la **última** aparición: los álbumes saldrían en el orden «Costa y monte», «Ruta 40», «Nocturnos», y la prueba
«agrupadas por álbum» falla.

::: solucion 4-1-26
:::

**Lo que Verificar no ve.** Las pruebas comparan listas de pistas armadas con `crea-pista`; una
solución que lea el álbum con `caddr` las pasa igual. La regla de oro se revisa leyendo el código.

**Otras soluciones.** `tiempo-total` con acumulador, como en la sección 3.7; `escuchadas-despues`
como dos filtros seguidos, primero el álbum (la parte B) y después la fecha; y la parte D de a una
pista, de izquierda a derecha: cada pista se agrega al final del grupo de su álbum, o abre un grupo
nuevo al final si su álbum todavía no tiene. `con-la-pista` reconoce el grupo por el álbum de su
primera pista, que existe porque ningún grupo está vacío.

::: solucion 4-1-26 de-a-una
:::

**Lo que viene.** Las cuatro consultas son de primer orden: cada filtro tiene su pregunta escrita
adentro. El proyecto del capítulo 8, la base de datos, las escribe otra vez con funciones que reciben
la pregunta como argumento.

**Referencias.** La fecha y `fecha-anterior?` son las del ejercicio 4-1-25; el ejercicio 3-9-20
guardó pistas de música en listas de asociación.

## Ejercicio 4-1-27 — Trenes {#ejercicio-4-1-27}

**Ejemplos primero.** El `expreso` de las pruebas tiene una locomotora en cada punta (12 y 10
toneladas de carbón), un coche simple de 60 asientos con 45 ocupados, uno doble de 120 con 100, un
coche cama de 20 camas y dos vagones de carga con 30 y 25 toneladas:

| Función | Valor | Cuenta |
|---|---|---|
| `todos-simples?` | `#f` | hay un coche de dos pisos |
| `asientos-libres` | 35 | $(60 - 45) + (120 - 100)$ |
| `plazas` | 200 | $60 + 120 + 20$ |
| `carbon-total` | 22 | $12 + 10$ |
| `pasajeros-sin-cama` | 145 | $45 + 100$ |
| `carga-promedio` | `55/2` | $(30 + 25) / 2$ |

**Dos datos, dos plantillas.** El tren es una lista, y cada función lo recorre con la plantilla de
la sección 3.1. Cada vehículo es un tipo con variantes, y lo que aporta se decide con una cláusula por
variante, como en las figuras. Las dos plantillas se encajan: la de la lista adentro de la función
sobre el tren, la del vehículo en una auxiliar que recibe un solo vehículo.

- `todos-simples?` es la búsqueda de la sección 3.2: termina con `#f` en cuanto encuentra un coche
  doble. `doble?` pregunta primero si el vehículo es de pasajeros, porque los demás no tienen pisos:
  `(pasajeros-pisos (crea-locomotora 12))` sería el carbón, no un error. El `and` corta antes.
- `asientos-libres` y `plazas` suman un aporte por vehículo. `plazas-de` tiene una cláusula de `case`
  por variante, y la locomotora y la carga comparten la suya: aportan 0.
- `carbon-total` y `pasajeros-sin-cama` filtran y suman a la vez: solo una variante aporta.
- `carga-promedio` necesita la suma y la cantidad de vagones de carga, dos recorridos, y pregunta por
  la cantidad antes de dividir. El promedio puede ser un racional: 55/2, no 27.5.
- `plazas-en-provincia` llega a la provincia con dos selectores seguidos,
  `(empresa-provincia (lanzadera-empresa l))`, y a las plazas con la función `plazas` aplicada al tren
  de la lanzadera: un registro dentro de otro, y una lista dentro del registro.

::: solucion 4-1-27
:::

**Ambigüedades del enunciado.** «Simple o doble» solo se aplica a los coches de pasajeros; el coche
cama y los vagones de carga cuentan como simples. Un tren sin vagones de carga tiene promedio 0 por
decisión del enunciado; también podría ser un error, como el cociente de la sección.

**Lo que Verificar no ve.** Las pruebas miran valores; que cada función lea los vehículos con sus
selectores, y no con `cadr`, se revisa leyendo el código. Aquí la tentación es grande: `cadr` es los
pisos de un coche, las camas de un dormitorio y el carbón de una locomotora.

**Otras soluciones.** Todo con aportes: cada medida es una función sobre **un** vehículo, con una
cláusula de `case` por variante (las variantes que no aportan dan 0), y una suma sobre el tren. Hasta
`todos-simples?` se escribe así: la suma de los pisos de más es 0. Las siete sumas son iguales salvo
por el aporte; escribirlas una sola vez, con el aporte como argumento, es del capítulo 5.

::: solucion 4-1-27 un-aporte-por-variante
:::

**Referencias.** El despacho con `etiqueta` y `case` es el del ejemplo `4-1-catalogo-etiquetado`; las
figuras del ejercicio 4-1-01 despachan con `cond` y los predicados.

## Ejercicio 4-1-28 — Uniones de números y cadenas {#ejercicio-4-1-28}

**Ejemplos primero.** Un cohete encendido, segundo a segundo: -3, -2, -1, 0 (despega), 20, 40… Uno
`"en reposo"` no cambia. Un semáforo que se abrió: 10, 9, …, 1, 0, `"pare"`, `"pare"`…

**Las variantes salen de la definición.** El cohete tiene tres: la cadena, la cuenta regresiva y el
vuelo. Las dos últimas son números, y las separa el signo. La primera pregunta tiene que ser por la
cadena, con `string?`: si fuera `(< c 0)`, la cadena `"en reposo"` llegaría a `<` y daría un error.
Después de esa pregunta, el resto ya sabe que `c` es un número. La cuenta regresiva suma 1, y como
$-1 + 1 = 0$, el despegue no necesita un caso propio: el cohete queda volando a 0 metros. El semáforo
tiene dos variantes, la cadena y el cruce, y el cruce se parte en dos: el 0, que pasa a `"pare"`, y
los demás, que descuentan.

**La condición precisa.** *How to Design Programs* pregunta por qué falla una función que empieza con
`(string=? "en reposo" c)`: con un número, `string=?` da un error, porque solo compara cadenas. Que el
resultado de la pregunta fuera a ser `#f` no importa: la primitiva no llega a contestar. La condición
precisa pregunta primero la clase y después el valor, `(and (string? c) (string=? c "en reposo"))`, y
el `and` no evalúa la segunda parte si la primera es `#f`. Es lo que hace `semaforo?` en cada mitad
del `or`:

- `(and (string? x) (string=? x "pare"))`: una cadena, y además `"pare"`;
- `(and (integer? x) (exact? x) (<= 0 x 10))`: un entero, exacto (2.0 es entero, pero inexacto), y
  entre 0 y 10. `integer?` acepta cualquier dato, y `<=` solo números: por eso va primero.

**Igualdad que avisa.** `mismo-semaforo?` verifica los dos datos, en orden, antes de compararlos, y
en lugar de detener el programa con un error **devuelve** el problema como un símbolo, como el
cociente de la sección devolvía un error como dato. Con los dos datos verificados, quedan cuatro
combinaciones: dos `"pare"` son iguales; dos cruces, si tienen los mismos segundos; y un `"pare"` con
un cruce, nunca.

**El constructor verificado.** Pregunta `number?` antes de `>`, por la misma razón que `semaforo?`: con
`"3"`, `(> "3" 0)` sería un error.

::: solucion 4-1-28
:::

**Ambigüedades del enunciado.** `mismo-semaforo?` termina en `?` pero puede devolver un símbolo, que
no es un booleano. Un nombre sin signo de pregunta lo diría mejor; el enunciado lo conserva porque, con
dos semáforos válidos, es un predicado. Y si los dos datos son inválidos, el enunciado elige avisar
por el primero.

**Uniones sin etiqueta.** Ni el cohete ni el semáforo llevan etiqueta: la clase del dato hace de
etiqueta, y alcanza porque cada variante es de una clase distinta, o se distingue por el valor, como
el signo del cohete. Si dos variantes fueran números en el mismo rango, haría falta una etiqueta,
como las de la sección.

**Otras soluciones.** Un predicado por variante, `en-reposo?`, `en-cuenta-regresiva?` y `volando?`,
cada uno con su condición precisa, de modo que se puede aplicar a cualquier cohete; con ellos, el
`cond` lee como la definición, y el orden de las cláusulas deja de importar. Con los dos datos
verificados, `mismo-semaforo?` es `equal?`, que compara cadenas con cadenas, números con números, y da
`#f` si son de distinta clase. Y el constructor verificado es un `and` que termina en el registro: si
algo falla, vale `#f`; si no, vale su última expresión.

::: solucion 4-1-28 con-predicados
:::

**Referencias.** El error como dato es el de `4-1-numero-o-error`; el cohete es un autómata de estados
como el juego de los montones, con una función que da el estado siguiente.

## Ejercicio 4-1-29 — Un editor de texto {#ejercicio-4-1-29}

**Ejemplos primero.** Con el cursor después de «mar», `(crea-editor "mar" "")`:

| Tecla | Editor | Texto, con el cursor como `_` |
|---|---|---|
| (al empezar) | `(editor "mar" "")` | `mar_` |
| `izquierda` | `(editor "ma" "r")` | `ma_r` |
| `izquierda` | `(editor "m" "ar")` | `m_ar` |
| `#\e` | `(editor "me" "ar")` | `me_ar` |
| `borrar` | `(editor "m" "ar")` | `m_ar` |
| `derecha` | `(editor "ma" "r")` | `ma_r` |

**Una cláusula por clase de tecla.** Una tecla es una unión, como el cohete del ejercicio 4-1-28: un
carácter, que se reconoce con `char?`, o uno de tres símbolos, que se comparan con `eq?`. `editado`
lee las dos cadenas con los selectores, una sola vez, con `let`, y arma el editor nuevo con
`crea-editor`:

- un carácter se pega al final de lo de antes: `(string-append antes (string tecla))`;
- `borrar` saca el último carácter de lo de antes;
- `izquierda` saca el último de lo de antes y lo pone al principio de lo de después;
- `derecha` hace lo contrario con el primero de lo de después.

Las tres últimas necesitan que la cadena de la que sacan no esté vacía; si lo está, el editor queda
igual. Cuatro auxiliares chicas, `primero-de`, `sin-el-primero`, `ultimo-de` y `sin-el-ultimo`, hacen
las cuentas con `substring`, y la cláusula de cada tecla lee como su descripción.

**La parte B.** El constructor junta las dos cadenas y guarda dónde estaba el cursor: el largo de lo
de antes. Los selectores las separan otra vez con `substring`: lo de antes va de 0 hasta el cursor, y
lo de después, del cursor hasta el final.

**Una versión intermedia que falla.** Un `editado` que lee `(cadr e)` en lugar de `(editor-antes e)`
pasa todas las pruebas de la representación A. Con la B, `(cadr e)` es el texto entero, `"hola
mundo"`, y escribir una letra la agrega al final del texto, no en el cursor; con la C, `(cadr e)` es
una lista, y `string-append` da un error. Las pruebas «con texto y posición» y «con lista invertida»
lo encuentran: es la regla de oro, comprobada por Verificar.

**La parte C: el editor completo.** El ejercicio 3-3-19 guardó el texto en dos listas, los caracteres
anteriores al cursor **al revés** y los posteriores en orden, y escribió el texto completo; su solución
prometía que esta sección armaría el editor entero. `editado-c` lo hace. Con la izquierda al revés, el
carácter pegado al cursor es el `car` de **las dos** listas, y cada tecla toca solo el principio:

- escribir es `(cons tecla izq)`;
- borrar es `(cdr izq)`;
- mover el cursor pasa el `car` de una lista al principio de la otra.

Ninguna tecla recorre nada: cada una hace a lo sumo un `cons` y un `cdr`, con cualquier largo de
texto. En la representación A, en cambio, cada tecla copia las cadenas con `substring` y
`string-append`, que recorren el texto. El precio de C se paga al mostrar el texto, con `reverse`,
como en 3-3-19.

::: solucion 4-1-29
:::

**Las tres representaciones, comparadas.** Con la misma interfaz, `editado` funciona con las tres, pero
con la C pasa por cadenas en cada tecla: `crea-editor-c` da vuelta lo de antes, y `editor-c-antes` lo
vuelve a dar vuelta. La interfaz de cadenas esconde la representación, y también su ventaja.
`editado-c` habla el idioma de su representación y aprovecha la ventaja, a cambio de depender de ella.
Es la elección que hacía el juego de los montones: una representación por las operaciones que más se
usan.

**El domicilio.** `de-la-provincia?` compara cadenas con `string=?`; `domicilio-como-texto` pega las
partes con `string-append`, y los números pasan antes por `number->string`. `menor-codigo-postal`
recibe una lista **no vacía**, y su caso base es la lista de un domicilio: el mínimo de una lista vacía
no existe. Si hay más de uno, es el menor entre el código del primero y el mínimo del resto, con
`min`.

**Lo que Verificar no ve.** Que `editado-c` no pase por cadenas, y que la parte D lea los domicilios con
sus selectores, se revisa leyendo el código: las pruebas solo miran valores.

**Otras soluciones.** Una función por tecla, cada una sobre el editor entero, y `editado` que solo
despacha; la representación B con dos selectores internos, `editor-b-texto` y `editor-b-cursor`, para
que sus propios selectores tampoco usen `cadr`; `editado-c` con la pregunta por la lista vacía dentro de
la condición de cada cláusula; y `menor-codigo-postal` con un acumulador, el menor visto hasta ahora.

::: solucion 4-1-29 por-tecla
:::

**Referencias.** El ejercicio 3-3-19 armó el texto del editor desde las dos listas, y `invertida`, de
la sección 3.7, es la misma idea que mover el cursor de a un carácter: pasar el primero de una lista al
principio de otra.

## Ejercicio 4-1-30 — Palabras de tres letras {#ejercicio-4-1-30}

**Ejemplos primero.**

- «sol» y «sal» coinciden en la primera y en la tercera: `(coincidencias sol sal)` es
  `(palabra #\s #f #\l)`.
- `(huecos (crea-palabra #f #\o #f))` es 2.
- Con la secreta «oso» y nada descubierto, proponer la `o` descubre dos lugares:
  `(revelada oso (crea-palabra #f #f #f) #\o)` es `(palabra #\o #f #\o)`. Proponer después la `a` no
  cambia nada, y la `s` completa la palabra.

**Una función por letra, una por palabra.** Las tres funciones hacen lo mismo en cada uno de los tres
lugares, cada lugar por su cuenta. La cuenta de un lugar va en una auxiliar que recibe **letras**:
`letra-comun`, `hueco-en` y `letra-revelada`. La función sobre palabras la aplica a los tres lugares,
con los selectores, y arma el resultado con el constructor (o con `+`, en `huecos`). Es la plantilla
de una función que consume un registro, con un selector por campo, y la de una función que devuelve
uno, con el constructor.

**Un hueco no es un carácter.** `char=?` compara dos caracteres; con `#f`, da un error. Por eso
`letra-comun` pregunta `char?` por las dos letras antes de compararlas, y dos huecos no son una letra
común: el resultado es un hueco. `letra-revelada` pregunta primero si el lugar ya está descubierto
(su letra vista es un carácter); si no, la letra secreta, que nunca es un hueco, se compara con la
propuesta.

**Una versión intermedia que falla.** Una `letra-revelada` que solo pregunta si la letra secreta es
la propuesta, `(if (char=? secreta letra) secreta #f)`, tapa lo ya descubierto: con «sol», lo visto
«s__» y la letra `l`, da «__l» en lugar de «s_l». La prueba «lo visto se conserva» lo descubre.

::: solucion 4-1-30
:::

**Lo que Verificar no ve.** Las pruebas miran valores; que las funciones lean las palabras con sus
selectores se revisa leyendo el código.

**Otras soluciones.** Con `eqv?`, que compara cualquier par de datos sin dar error: `(and a (eqv? a
b) a)` es la letra común, o `#f`. `letra-revelada` se escribe con `or`: lo visto, si es una letra; si
no, la secreta, si es la propuesta. Y `huecos` arma la lista de las tres letras y cuenta las que no son
caracteres, con una recursión de la sección 3.4.

::: solucion 4-1-30 con-eqv
:::

**Lo que viene.** Con palabras de cualquier largo, la palabra es una lista de letras, y cada función
es una recursión que avanza por las dos listas a la vez, como `cremallera` del ejercicio 3-5-04.

## Ejercicio 4-1-31 — El estado de un juego de invasores {#ejercicio-4-1-31}

**Ejemplos primero.**

- `(mascota-siguiente (crea-mascota 10 50))` es `(mascota 13 48)`, y con felicidad 1 queda en 0, no
  en -1.
- Un personaje en (2, 2) mirando al oeste pasa a (1, 2), y sigue mirando al oeste.
- Con el ovni en (50, 90) y el tanque en 20 a velocidad 4, y la semilla 42, `(aleatorio 42 5)` es
  `(1 . 722701)`: el salto es $1 - 2 = -1$. El estado siguiente es `(apuntando (punto 49 87) (tanque 24
  4))`, y la semilla nueva, 722701.

**Las tablas primero.** La definición de datos dice qué es un estado, y las dos tablas la leen antes de
programar. Una expresión es un `apuntando` si tiene un ovni y un tanque, en ese orden, y un `disparado`
si además tiene un misil; un misil a punto de dar en el ovni sigue siendo un estado, aunque
`terminado?` diga `#t`. Lo que cambia de un instante al otro va en el estado (las posiciones, la
velocidad del tanque); lo que no cambia es una constante del programa (la distancia de impacto, cuánto
baja el ovni, la altura del suelo).

**La preparación.** Las dos funciones reciben un registro y devuelven otro, del mismo tipo, armado
con el constructor: es la plantilla de la sección para «cambiar» un campo. `max` evita que la
felicidad baje de 0. El personaje se mueve con un `case` sobre su dirección, una cláusula por símbolo,
y `punto-desplazado`, del ejemplo `4-1-registro-nuevo`, arma la posición nueva.

**`terminado?`: una cláusula por variante, o una pregunta que las cubre.** El aterrizaje se pregunta
igual en las dos variantes, porque las dos guardan el ovni en el mismo lugar y comparten el selector
`estado-ovni`. El impacto solo existe en la variante `disparado`, la única con misil: `impacto?`
pregunta `disparado?` antes de tomar `disparado-misil`, con un `and`. Si no, con un estado
`apuntando`, `disparado-misil` haría `cadddr` sobre una lista de tres elementos y daría un error. La
distancia se compara con su cuadrado, sin `sqrt`, como `contiene?` de las figuras: la prueba «un misil a
la distancia justa» pone el misil a distancia 5 exacta, (3, 4) del ovni, y la que sigue, a $\sqrt{32}$.

**`estado-siguiente`: el azar entra y sale.** En la Parte I una función no puede dar un valor distinto
cada vez que se la llama con lo mismo: el azar viene de una **semilla**, que entra como argumento, y
la semilla siguiente sale con el resultado. Por eso `estado-siguiente` devuelve un par, el estado y la
semilla nueva, y quien la llama pasa esa semilla a la llamada siguiente, como hace la prueba «dos
instantes, pasando la semilla». Con la misma semilla, el mismo estado: la función sigue siendo pura.

Dentro, cada objeto se mueve con su auxiliar (`ovni-movido`, `tanque-movido`, `misil-movido`), y el
estado nuevo se arma con el constructor de **la misma variante**: un `apuntando` sigue apuntando, y un
`disparado` lleva su misil movido. `let*` nombra el azar primero, porque el ovni movido lo usa.

**Una versión intermedia que falla.** Un `estado-siguiente` que siempre arma un `apuntando` pierde el
misil, y la prueba «un instante con el misil en el aire» lo descubre. Otro que llama a `aleatorio` pero
devuelve la semilla vieja da siempre el mismo salto: el ovni bajaría en diagonal, siempre hacia el
mismo lado. La prueba «la semilla nueva es la de aleatorio» lo descubre.

::: solucion 4-1-31
:::

Debajo de la solución, cada fila de las dos tablas lleva su explicación.

**Ambigüedades del enunciado.** El tanque no rebota en los bordes, y el misil no se dispara en ningún
momento: pasar de `apuntando` a `disparado` es la respuesta a una tecla, que el juego completo maneja
aparte y este ejercicio deja afuera. La altura del ovni puede quedar negativa en el último instante; por
eso `terminado?` pregunta «0 o menos».

**Lo que Verificar no ve.** Las pruebas miran valores; que las funciones lean los estados con sus
selectores se revisa leyendo el código.

**Otras soluciones.** `terminado?` con una cláusula por variante, como pide la plantilla de la sección,
repitiendo la pregunta del aterrizaje en las dos; el paso del personaje como un punto, `(0, 1)` para el
norte, que se suma a la posición; y `estado-siguiente` con un `cond` por variante, que arma el estado
nuevo en cada cláusula.

::: solucion 4-1-31 por-variante
:::

**Referencias.** El estado de un juego como un dato con su función «siguiente» es la idea del ejemplo
`4-1-estado-de-un-juego`; el gusano del ejercicio 4-1-32 es otro estado de juego, con una lista adentro.

## Ejercicio 4-1-32 — El gusano {#ejercicio-4-1-32}

**Ejemplos primero.** Un gusano de tres segmentos, `(2, 2)`, `(1, 2)` y `(0, 2)`, que va al este:

| Instante | Segmentos |
|---|---|
| 0 | (2, 2) (1, 2) (0, 2) |
| 1 | (3, 2) (2, 2) (1, 2) |
| 2 | (4, 2) (3, 2) (2, 2) |

Cada segmento ocupa el lugar que tenía el anterior, y el último lugar, (0, 2) en el primer paso, queda
libre. Si en el instante 1 el gusano dobla al norte, la cabeza va a (3, 3) y el resto sigue igual: (2,
2) pasa a (3, 2).

**Mover todo es mover dos puntas.** Mirada entera, la lista nueva es la vieja con **una cabeza nueva
adelante y sin el último**: los segmentos del medio quedan como estaban en la lista, porque cada uno
tomó el lugar del anterior. `gusano-movido` arma eso con `cons` y `sin-ultimo`, y la cabeza nueva es
la casilla vecina de la vieja en la dirección del gusano, con una cláusula de `case` por dirección. El
resultado es otro gusano, con la misma dirección, armado con el constructor; el original no cambia.

**Choques.** La pared: la cabeza está en el tablero si `x` está entre 0 y `ancho` - 1, y lo mismo `y`
con `alto`; `<=` con tres argumentos lo pregunta de una vez. Consigo mismo: la cabeza es igual a algún
otro segmento, es decir, pertenece al `cdr` de los segmentos. `pertenece?` compara con `equal?`, que
sirve para puntos: dos puntos con las mismas coordenadas son `equal?` aunque estén armados por
separado. `choco?` junta las dos con `or`.

**Una versión intermedia que falla.** Un `choco-consigo?` que pregunta si la cabeza pertenece a
**todos** los segmentos, no al `cdr`, da siempre `#t`: la cabeza está en la lista. Y uno que mira el
gusano **antes** de moverlo, en lugar del movido, no ve el caso de la cola: en `cuadrado`, la cabeza va
al lugar de la cola, que se fue en el mismo instante, y no hay choque. La prueba «la cola se fue a
tiempo» lo pregunta.

::: solucion 4-1-32
:::

**Lo que Verificar no ve.** Las pruebas miran valores; que las funciones lean el gusano con sus
selectores se revisa leyendo el código. Los segmentos son una lista, y `car` y `cdr` sobre **ella**
están bien: la regla de oro protege el registro del gusano, no la lista de adentro.

**Otras soluciones.** Mover segmento por segmento, como dice el enunciado: `corridos` pone el nuevo
lugar en el primero y le pasa al resto el lugar que dejó; cuando queda un segmento, ocupa su lugar
nuevo y el viejo queda libre. Es `sin-ultimo` con un `cons` más, y da la misma lista. La dirección como
un paso `(dx dy)`, y el tablero como un predicado, `en-el-tablero?`, completan la alternativa.

::: solucion 4-1-32 segmento-a-segmento
:::

**Referencias.** `sin-ultimo` es la del ejercicio 3-2-10, y `pertenece?` la del ejemplo
`3-2-pertenece`; el personaje del ejercicio 4-1-31 se mueve con el mismo `case` sobre la dirección.

## Ejercicio 4-1-33 — Cartas y mazos {#ejercicio-4-1-33}

**Ejemplos primero.** La mano del siete de oro, el as de espada y el rey de oro suma
$7 + 1 + 12 = 20$ puntos, y no tiene flor: el as es de otro palo. Con el siete, el tres y el rey de
oro, sí. Un mazo con el as de espada es `(mazo 1 ((carta 1 espada)))`; si se le agrega el siete de
oro, el siete queda arriba y el largo pasa a 2.

**Las palabras sueltas.** Las filas para predecir muestran por qué conviene el registro. En la lista
`(7 oro 3 copa 12 espada)`, nada dice dónde termina una carta y empieza la siguiente: la función salta
de a dos y confía en que la lista tenga un largo par y en que cada carta empiece por su rango. Si falta
un palo, el `cddr` llega a tomar el `cdr` de la lista vacía; si el palo va primero, `+` recibe el
símbolo `oro`. Con el registro, cada carta es **un** elemento de la mano, y `carta-rango` sabe dónde
está el rango. Además, `carta?` distingue una carta de la lista `(7 oro)`, que tiene las mismas
palabras pero no la etiqueta.

**A, por casos.** Una mano es una lista: `puntos-de-mano` es el molde «acumular» de la sección 3.4.
`car` y `cdr` recorren la mano, que es una lista; lo que se hace con cada carta pasa por su selector.
`flor?` recibe una mano no vacía, y sus casos son dos: con una carta sola hay flor; con más, la primera
y la segunda tienen que ser del mismo palo, y la mano sin la primera también tiene que tener flor.

**B, el invariante.** El largo guardado tiene que ser siempre el verdadero, y cada operación que arma
un mazo es responsable de eso: `mazo-con-carta` suma 1, `mazo-sin-tope` resta 1, `mazo-vacio` empieza
en 0. `mazo-desde-cartas` arma el mazo con `mazo-con-carta`, así que hereda la cuenta sin hacerla.
Las funciones que solo leen confían en ella: `mitad-de-arriba` saca la mitad de `mazo-largo`, un
selector, y toma esa cantidad de cartas con `primeras`, una recursión que cuenta hacia abajo.

::: solucion 4-1-33
:::

**Lo que cuesta.** `mazo-largo` es un selector: un paso, sea cual sea el mazo, cuando `length` recorre
la lista entera. Es el mismo trato que el ejercicio 3-10-07 hizo con «un cons que sabe su largo»: cada
operación que arma un mazo paga una suma, y a cambio el largo sale gratis. Allí era un par
`(largo . lista)` manejado con `car` y `cdr`; aquí es un registro con etiqueta, constructor y
selectores, y la cuenta guardada es una representación elegida por su costo. Conviene cuando el
programa pregunta el largo muchas veces, como al mezclar un mazo cortándolo una y otra vez por la
mitad.

**C, la tabla de premios.** Las dos representaciones guardan lo mismo, y cuál conviene depende de lo
que se haga con ellas:

- **Para escribir la tabla.** La lista de valor y cantidades es más corta cuando casi todos los
  valores tienen premios, pero obliga a escribir un 0 por cada valor sin premios, y a mantener el
  orden: un número de más o de menos corre todos los que siguen, sin que nada avise. La lista de
  pares se puede escribir en cualquier orden, y un valor sin premios no aparece.
- **Para el código que la usa.** Armar la lista de valores con los pares es una recursión sobre la
  tabla que repite cada valor tantas veces como dice su cantidad. Con la otra representación, el
  valor de cada cantidad no está escrito: hay que llevarlo en un argumento que baja de a uno.
  Agregar un premio de un valor más alto que el máximo obliga a cambiar el máximo y a agregar ceros.

Los pares ganan en casi todo. Una representación mejor es la de esta sección: una lista de
**registros** `(premios valor cantidad)`, con su constructor y sus selectores. Se escribe igual que
la lista de pares, y el código dice `(premios-valor p)` en lugar de `(car p)`.

**Otras soluciones.** `flor?` compara cada carta con el palo de la primera, con una auxiliar que
recibe el palo, y `mitad-de-arriba` toma las cartas solo con la interfaz del mazo: `tope`,
`mazo-sin-tope` y `mazo-con-carta`, sin mirar la lista de cartas. Así, si el mazo cambiara de
representación, `mazo-de-arriba` seguiría funcionando.

::: solucion 4-1-33 por-la-interfaz
:::

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `mitad-de-arriba` cuenta las cartas
con `length` en lugar de usar el largo guardado, ni si `puntos-de-mano` toma el rango con `cadr` en
lugar de `carta-rango`. Las dos cosas se revisan leyendo el código.

**Referencias.** El ejercicio 3-10-07, el par que sabe su largo. El ejercicio 4-1-34 guarda otros
totales en un registro: el peso de una caja de bombones y el tamaño de un conjunto.

## Ejercicio 4-1-34 — Registros que guardan un total {#ejercicio-4-1-34}

**Ejemplos primero.** Un bombón de dulce de leche de 12 gramos y preferencia 8, en el surtido vacío,
da `(surtido 12 8 (…))`. Si se le agrega uno de frutilla de 10 gramos y preferencia 3, el surtido
pesa 22 y tiene preferencia 11. `(conjunto-con 'a conjunto-vacio)` es `(conjunto 1 (a))`; agregar
otra vez `a` lo deja igual.

**A, el invariante.** Los totales guardados tienen que ser siempre los de la lista: es el
**invariante de representación** del surtido. Nadie lo comprueba; lo mantienen las funciones que
arman surtidos. `surtido-vacio` empieza con 0 y 0, y `surtido-con-bombon` suma el peso y la
preferencia del bombón nuevo a los totales del surtido que recibe. `surtido-desde-bombones` es la
plantilla de una lista, con `surtido-vacio` y `surtido-con-bombon` en lugar de `'()` y `cons`: como
cada surtido intermedio cumple el invariante, el último también. `crea-surtido` no se usa fuera de
`surtido-vacio` y `surtido-con-bombon`: si otra función lo llamara con totales inventados, el invariante se rompería.

**Elegir el mejor.** `mejor-surtido` devuelve uno de sus dos argumentos, entero, y no arma nada. Lee
la preferencia total con un selector: un paso, cuando sin el total guardado tendría que recorrer las
dos listas. El empate lo decide el `>=`: con `>`, ganaría el segundo.

**B, el predicado.** `conjunto?` recibe un dato cualquiera, y la versión con el error toma el `car`
sin preguntar antes si es un par: con `'()` o con 7 da un error, en lugar de `#f`. Es la diferencia
entre `punto?`, que recibe cualquier cosa, y `numero?`, que en el texto solo recibe resultados.
`conjunto-con` pregunta con `member` si el elemento ya está; si está, devuelve el mismo conjunto, y
si no, uno nuevo con el elemento adelante y el cardinal más uno. `member` compara con `equal?`, así
que sirve también para elementos que son listas.

**C, el tipo solución.** El plan es un registro común: el enunciado no fija la representación, y
cualquiera sirve mientras el constructor y los selectores se correspondan. `mejor-plan` es
`mejor-surtido` dado vuelta: gana el de menor costo.

::: solucion 4-1-34
:::

**La tabla para escribir.** El alto es el largo del vector de filas, y el ancho, el de cualquiera de
sus filas, por ejemplo la primera, `(vector-ref t 0)`. Las dos respuestas son un paso cada una,
porque un vector, a diferencia de una lista, guarda su largo: es un dato que trae su total, como el
surtido. El elemento de la fila 1 y la columna 2 sale de dos `vector-ref`, primero la fila y después
la columna.

**La cuenta guardada.** Los tres registros hacen el trato del ejercicio 3-10-07 y del mazo de 4-1-33:
cada operación que arma un dato paga una suma, y a cambio el total sale de un selector, en un paso.
Elegir esa representación es una decisión de costo, y obliga a cuidar el invariante.

**Otras soluciones.** `conjunto-con` con `pertenece?` de la sección 3.2 en lugar de `member`, y otra
representación del plan: un par con el costo en el `car` y los cortes en el `cdr`. Las pruebas no se
enteran, porque solo usan el constructor y los selectores.

::: solucion 4-1-34 con-pertenece
:::

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `mejor-surtido` recalcula la
preferencia recorriendo la lista de bombones, ni si alguna función usa `cadr` sobre un surtido en
lugar de su selector. En la tabla para escribir, una respuesta como `2` da el mismo valor que
`(vector-length t)`: la forma de la expresión no se comprueba.

**Referencias.** El ejercicio 3-10-07 y el mazo de 4-1-33. Los conjuntos sin repetidos de la sección
3.8, que no guardaban su cardinal.

## Ejercicio 4-1-35 — Montos en pesos y centavos {#ejercicio-4-1-35}

**Ejemplos primero.** 3,75 pesos más 1,50 pesos son 5,25 pesos: los centavos suman 125, que son un
peso y 25 centavos. `(texto-de-monto (crea-monto 12 5))` es `"$12,05"`, con el cero delante de los
centavos. La Yerbatera del Litoral cotizó entre 152,40 y 160,15 pesos: la suma es 312,55, y la
mitad, 156,275, que redondeada hacia abajo al centavo es 156,27.

**Una idea para las tres.** Sumar campo por campo obliga a acarrear; dividir por dos obliga a pasar
el peso impar a los centavos. Las dos cosas se resuelven de una vez si el monto se convierte en
centavos, que es un solo número: `centavos-de` lo hace con los selectores, y `monto-de-centavos` arma
el monto de vuelta con el constructor, con `quotient` y `remainder`, como `fichas-en` separaba las
cifras del estado del juego. Con esas dos auxiliares, la suma es sumar centavos, y el precio medio,
dividirlos con `quotient`, que descarta el medio centavo.

**El texto.** `dos-cifras` es la del ejercicio 4-1-02: los centavos de una cifra llevan un cero
delante. Sin ella, doce pesos con cinco centavos se escribirían `"$12,5"`, que se lee como doce
pesos con cincuenta.

**La parte B.** El constructor es `centavos-de` con los dos campos como argumentos, y los selectores,
las dos mitades de `monto-de-centavos`. Con esta representación, la suma de dos montos es `+`, pero
las funciones de la parte A no lo saben: siguen pasando por los selectores.

::: solucion 4-1-35
:::

**Por qué funciona con las dos.** Las pruebas redefinen `crea-monto`, `monto-pesos` y `monto-centavos`
con las de la parte B, y repiten la batería. Cada función de la parte A llama a esos tres nombres,
así que usa la definición vigente: la suma da 525, y no `(monto 5 25)`, pero `(crea-monto 5 25)`
también es 525, y las comparaciones siguen dando bien. La acción no cambió de representación: sus
campos de precio son montos, sean listas o números. Una función que hubiera tomado los centavos con
`caddr` fallaría al cambiar la representación.

**Dos campos o solo centavos.** Con dos campos, el monto se escribe y se lee como se dice, y cada
operación aritmética tiene que acarrear; con centavos, la aritmética es la de los números, y la
escritura tiene que separar. Hay una ventaja más para los centavos: no existe un monto con 130
centavos, porque la representación no lo puede escribir. Con dos campos, `(crea-monto 3 130)` es un
monto mal formado que nadie rechaza.

**Otras soluciones.** La suma campo por campo, como en papel: si los centavos llegan a 100, se lleva
un peso. El precio medio suma los dos montos y toma la mitad con `mitad-de-monto`, que pasa el peso
impar a los centavos antes de dividirlos. Pasa la misma batería con las dos representaciones.

::: solucion 4-1-35 por-campos
:::

**Ambigüedad del enunciado.** «Redondeado hacia abajo» vale para montos positivos, los únicos que
aparecen; con montos negativos, `quotient` redondea hacia el cero, que es hacia arriba.

**Referencias.** La hora del día del ejercicio 4-1-02, con las mismas dos representaciones: campos
separados o un solo número.

## Ejercicio 4-1-36 — Una pila pura {#ejercicio-4-1-36}

**Ejemplos primero.** Se apilan `a`, `b` y `c`, en ese orden: la pila es `(pila (c b a))`, con la
cima adelante. Su cima es `c`; desapilada, su cima es `b`. `(elemento-en abc 2)` es `a`, la del
fondo, y `(reemplazada abc 0 'x)` es `(pila (x b a))`. Después de todo eso, `abc` sigue siendo
`(pila (c b a))`: cada operación devolvió una pila nueva.

**A, cada operación sobre la lista.** Con la cima adelante, la pila es una lista con otro nombre:
apilar es `cons`, la cima es `car`, desapilar es `cdr`, y la vacía es la lista vacía. Cada
operación toma los elementos con `pila-elementos`, hace lo de la lista, y si devuelve una pila, la
arma con `crea-pila`. `altura` y `elemento-en` son `length` y `list-ref` sobre los elementos.
`reemplazada` necesita una auxiliar sobre la lista, en cuatro pasos:

1. **Un ejemplo.** `(lista-reemplazada '(c b a) 1 'y)` es `(c y a)`.
2. **Cabeza y cola.** `c` y `(b a)`; en la cola, el elemento a cambiar es el 0.
3. **El resultado sobre la cola.** `(lista-reemplazada '(b a) 0 'y)` es `(y a)`.
4. **Cómo combinar.** Poner `c` adelante. Cuando `i` es 0, el caso base: `y` delante del `cdr`.

**Las ecuaciones.** El comportamiento de una pila se puede describir sin decir cómo se guarda,
con igualdades que valen para toda pila `p` y todo `x`:

$$
\begin{aligned}
\text{altura}(\text{pila-vacia}) &= 0 \\
\text{altura}(\text{apilada}(x, p)) &= \text{altura}(p) + 1 \\
\text{desapilada}(\text{apilada}(x, p)) &= p \\
\text{cima}(\text{apilada}(x, p)) &= x \\
\text{pila-vacia?}(p) &= (\text{altura}(p) = 0)
\end{aligned}
$$

Como la pila es pura, son igualdades literales: `(desapilada (apilada 'z abc))` es una pila igual a
`abc`, y las pruebas la comparan con `equal?`. Con una pila que se modificara en su lugar, la tercera
diría otra cosa: apilar y desapilar dejarían la **misma** pila en el estado de antes.

**B, despachar por mensaje.** `valor-del-mensaje` es el despacho con `case` del catálogo etiquetado,
con el mensaje en lugar de la etiqueta. Una cláusula de `case` puede tener varios datos: `(vacia?
sin-elementos?)` atiende a los dos nombres de la misma pregunta. Los argumentos llegan en una lista,
y cada cláusula toma los que necesita con `car` y `cadr`: `argumentos` es una lista común, no un
registro.

::: solucion 4-1-36
:::

**De dónde viene.** El original es una pila que guarda su lista en una variable y la cambia con
`set!` cada vez que recibe `push!` o `pop!`; un mensaje para reemplazar un elemento la modificaba en
el lugar. Aquí cada mensaje que «cambia» la pila devuelve otra, y la de antes sigue disponible: es
una pila **persistente**. La versión con estado vuelve en la Parte II.

**Otras soluciones.** Solo cuatro funciones miran la lista de elementos: `apilada`, `desapilada`,
`cima` y `pila-vacia?`. Las otras se escriben con ellas, como recursiones sobre una pila, que es la
vacía o una cima encima de otra pila: `altura` cuenta desapilando, `elemento-en` desapila `i` veces, y
`reemplazada` desapila hasta el elemento y vuelve a apilar lo que sacó. Si la representación
cambia, solo hay que reescribir las cuatro.

::: solucion 4-1-36 por-la-interfaz
:::

**Ambigüedades del enunciado.** No dice qué pasa con un mensaje desconocido: el `case` no tiene
`else`, y su valor no está especificado. Tampoco con `elemento-en` o `reemplazada` fuera de rango:
`list-ref` y la auxiliar dan un error al tomar el `car` o el `cdr` de la lista vacía, como `cima` con
la pila vacía.

**Referencias.** El catálogo etiquetado de la sección, que despacha con `case`; el mazo de 4-1-33,
otra lista con nombre de registro.

## Ejercicio 4-1-37 — Asistir y dictar clase {#ejercicio-4-1-37}

**Ejemplos primero.** Rosa sabe recursión; después de una clase de listas, es
`(alumno "Rosa" (listas recursion))`. Eva ya sabía listas: asistir a esa clase la deja igual. Una
docente que dictó 4 clases, después de dictar otra, dictó 5. El curso con esa docente y los alumnos
Rosa, Iván y Eva, después de una clase de listas, tiene a la docente con 5 clases, a Rosa e Iván con
listas entre sus temas, y a Eva como estaba.

**Una función por registro.** Hay tres registros, y uno contiene a los otros dos. La plantilla de la
sección lo dice: si un campo es un registro, y el cálculo sobre él no es trivial, va en una función
auxiliar que lo recibe. Así quedan:

- `alumno-con-tema` atiende a **un** alumno: si el tema está en su lista, lo devuelve tal cual; si
  no, arma otro con el mismo nombre y el tema agregado.
- `docente-con-clase` atiende a **un** docente: copia el nombre y suma uno a las clases.
- `alumnos-con-tema` atiende a una **lista** de alumnos: es la plantilla de una lista, que a cada
  alumno le aplica `alumno-con-tema`.
- `curso-tras-clase` atiende al **curso**: arma uno nuevo, con un campo por auxiliar.

Ninguna mira adentro de un registro que no sea el suyo: `curso-tras-clase` no sabe cómo se guardan
los temas de un alumno, y `alumno-con-tema` no sabe que hay cursos.

::: solucion 4-1-37
:::

**La tabla para clasificar.** La primera es la de la solución: bien. La segunda, `cuantos-saben`,
da el número correcto, pero hace todo en una función: recorre la lista de alumnos del curso
rearmando un curso con `crea-curso` en cada paso, y entra en cada alumno con
`(alumno-temas (car (curso-alumnos c)))`. Debería delegar: una auxiliar que cuente sobre la lista de
alumnos, y un `sabe?` sobre un alumno; la del curso solo le pasa su lista. La tercera,
`nombre-del-docente`, da bien con esta representación, pero `(cadr (cadr c))` rompe la regla de oro:
no dice qué toma, y deja de funcionar si el curso o el docente cambian de representación. Se escribe
`(docente-nombre (curso-docente c))`. La cuarta es incorrecta: devuelve una lista de temas, no un
alumno, porque le falta el constructor, y además repite un tema que el alumno ya sabía.

**Otras soluciones.** `sabe?` responde si un alumno ya aprendió un tema, con un `let` con nombre que
recorre sus temas, y `alumno-con-tema` lo usa en lugar de `memq`. Es la auxiliar que pide la segunda
fila de la tabla.

::: solucion 4-1-37 con-sabe
:::

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `curso-tras-clase` toma los alumnos
con `caddr` en lugar de `curso-alumnos`, ni si hace todo en una función, como `cuantos-saben`.

**Referencias.** El registro nuevo del texto, `libro-con-titulo`; el catálogo etiquetado, que
recorre una lista de registros.

## Ejercicio 4-1-38 — Movimientos de una cuenta {#ejercicio-4-1-38}

**Ejemplos primero.** Un depósito de 850 000 pesos tiene efecto 850000, y un pago de luz de 7300
pesos, efecto -7300. Con el sueldo, la luz, una extracción de 60 000 pesos y el pago de internet, el
resumen es
`(761200 "depósito" "luz" "extracción" "internet")`: un par cuyo `car` es el saldo y cuyo `cdr` es la
lista de conceptos, que Scheme escribe como una sola lista. Sin movimientos, el resumen es `(0)`, el
par `(0 . ())`.

**Una cláusula por variante.** `efecto` y `concepto` reciben un movimiento, que es una de tres
variantes, y tienen un `cond` con una pregunta por variante, como `texto-de-resultado` en el texto.
En cada cláusula se usan los selectores de **esa** variante: `pago-monto` solo se aplica a un pago.
`concepto` devuelve una cadena fija para el depósito y la extracción, que no tienen campo de
concepto, y el campo del pago para el pago.

**`resumen`, en cuatro pasos.** Devuelve dos cosas a la vez, en un par.

1. **Un ejemplo.** `(resumen (list luz cajero))` es `(-67300 "luz" "extracción")`.
2. **Cabeza y cola.** El pago de luz, y la lista con la extracción.
3. **El resultado sobre la cola.** `(resumen (list cajero))` es `(-60000 "extracción")`.
4. **Cómo combinar.** Al saldo del resto, el `car`, se le suma el efecto de la luz: -67300. A los
   conceptos del resto, el `cdr`, se les pone adelante `"luz"`. Se arma el par nuevo con `cons`.

El caso base es el par del saldo inicial y ningún concepto, `(cons 0 '())`. El `let` nombra el
resumen del resto para no calcularlo dos veces, una para el saldo y otra para los conceptos.

::: solucion 4-1-38
:::

**De dónde viene.** El original, en Swift, declara los movimientos como un tipo con tres variantes
con datos asociados, y arma el resumen con un plegado, `reduce`, que lleva el par de un movimiento al
siguiente. El plegado es una función que recibe otra función: llega en la sección 5.6, y `resumen`
será una línea. Aquí la recursión hace lo mismo a mano.

**Otras soluciones.** Con acumuladores, como en la sección 3.7: un `let` con nombre lleva el saldo y
los conceptos de un movimiento al siguiente. Los conceptos se acumulan al revés, porque cada uno se
pone adelante, y `reverse` los endereza al final. El `else` de la última cláusula de `efecto` y de
`concepto` dice lo mismo que `(pago? m)`, porque no hay una cuarta variante.

::: solucion 4-1-38 con-acumuladores
:::

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `efecto` toma el monto con `cadr` en
lugar de los selectores, ni si `resumen` recorre la lista dos veces.

**Referencias.** El resultado que es un número o un error, de la sección, otro tipo con variantes; los
acumuladores y el `let` con nombre de la sección 3.7.

## Ejercicio 4-1-39 — Récords y resúmenes {#ejercicio-4-1-39}

**Ejemplos primero.** Un equipo que ganó 3 y perdió 1 ganó el 75 % de sus partidos; uno que ganó 2
y perdió 1, el 200/3 %, un número exacto que Scheme escribe como fracción. Si el primero de los
tres amigos fue un día en que los otros dos también fueron, y faltó un día en que, de los otros
dos, solo fue el tercero, su cuadro es `(cuadro (cuenta 1 0) (cuenta 0 1) (cuenta 0 0))`.

**A, el balance.** `porcentaje-de-victorias` divide los ganados por los jugados y multiplica por 100.
Con `/` sobre enteros, el resultado es exacto: 75 o 200/3. Con 0 partidos jugados, la división
daría un error, y el enunciado pide 0: es la primera pregunta. `balance-con-partido` tiene un caso
por variante del partido, y en cada uno arma un balance nuevo con un campo sumado y el otro copiado.
`balance-de-partidos` es la plantilla de una lista: el balance del resto, con el primer partido
agregado; el de la lista vacía es `(crea-balance 0 0)`.

**B, un nivel por función.** El cuadro tiene tres niveles: el cuadro, sus cuentas, y los números de
cada cuenta. La plantilla de un registro que contiene registros dice que cada nivel tenga su función:

- `cuenta-con-dia` atiende **una cuenta**: si ese día el primero fue, suma uno a `fue`; si no, a
  `falto`.
- `cuadro-con-dia` atiende **el cuadro**: con lo que hicieron los otros dos ese día elige cuál de sus
  tres cuentas cambia, la cambia con `cuenta-con-dia`, y copia las otras dos.
- `cuadro-de-historiales` atiende **los historiales**: los recorre a la vez, como `cremallera`, del
  ejercicio 3-5-04, recorre dos listas, con tres `cdr` en cada paso. El cuadro de cero días es el de
  tres cuentas en cero; el de una lista de días, el del resto con el primer día agregado.

`cuantos-van` traduce los dos días de los otros a un número, 0, 1 o 2, para que `cuadro-con-dia`
tenga una pregunta por cuenta.

::: solucion 4-1-39
:::

**De dónde viene.** Los ejercicios originales llevan la historia de un torneo del dilema del
prisionero: el cuadro resume qué jugó un participante según lo que jugaron los otros dos, para
que una estrategia lo consulte. Aquí la historia es de un club; el registro de tres niveles es el
mismo.

**Otras soluciones.** Con acumuladores: el balance y el cuadro viajan de un elemento al siguiente,
como en la sección 3.7, y la respuesta es el acumulador del final. `cuadro-con-dia` también se puede
escribir con `and` y `or` en lugar de contar los que fueron, y `balance-con-partido`, con un `case`.

::: solucion 4-1-39 con-acumulador
:::

**Ambigüedad del enunciado.** Si los historiales tienen distinto largo, las dos soluciones terminan
cuando se acaba el primero, y si el primero es más largo, toman el `car` de una lista vacía. El
enunciado los pide del mismo largo.

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `cuadro-con-dia` toma una cuenta con
`caddr` en lugar de `cuadro-uno`.

**Referencias.** El ejercicio 4-1-37, con otro registro que contiene registros y una función por
nivel.

## Ejercicio 4-1-40 — Leyes de los registros {#ejercicio-4-1-40}

**Las leyes, escritas como igualdades.** Para todo nombre $n$, apellido $a$, tarifa $t$ y horas
$h$, y para todo empleado $e$:

$$
\begin{aligned}
\text{empleado-nombre}(\text{crea-empleado}(n, a, t, h)) &= n
  \quad \text{(y lo mismo con los otros tres selectores)} \\
\text{crea-empleado}(\text{empleado-nombre}(e), \ldots, \text{empleado-horas}(e)) &= e \\
\text{empleado-tarifa}(\text{empleado-con-tarifa}(e, t)) &= t
\end{aligned}
$$

y dos empleados son iguales si y solo si sus cuatro campos son iguales. Son las leyes del par del
capítulo 3, `(car (cons x y))` es `x`, con un selector por campo.

**Un predicado por ley.** Una ley dice «para todo»; un predicado solo la puede comprobar con los
datos que recibe. Cada uno arma los dos lados de la igualdad y los compara con `equal?`:

- `ley-de-seleccion?` arma el empleado y compara cada selector con su argumento, todo junto con
  `and`.
- `ley-de-reconstruccion?` arma un empleado nuevo con los selectores de `e` y lo compara con `e`.
- `ley-de-igualdad?` tiene un «si y solo si»: las dos preguntas, `(equal? e1 e2)` y
  `mismos-campos?`, tienen que dar lo mismo. Si los empleados son iguales, los campos también tienen
  que serlo; si no, los campos no.
- `empleado-con-tarifa` es el patrón de `libro-con-titulo`, y `ley-de-reemplazo?` comprueba **dos**
  cosas: que la tarifa es la nueva y que los otros tres campos no cambiaron. La segunda parte es la
  que se olvida.

::: solucion 4-1-40
:::

**La traza.** Hay dos selectores que reducir, uno en cada argumento de `-`, y se empieza por el de
la izquierda. `(segmento-fin (crea-segmento (crea-punto 1 2) (crea-punto 5 4)))` es la ley del
selector: da el segundo punto, `(crea-punto 5 4)`, sin mirar cómo se guarda. Después, `punto-x` de
ese punto da 5. El argumento de la derecha sigue el mismo camino con `segmento-inicio` y da 1, y la
resta, 4. Ningún paso usa `cadr`: las leyes alcanzan para calcular, y valen con cualquier
representación que las cumpla.

**Lo que muestran las pruebas.** Después de la batería, las pruebas cambian las definiciones:

- con un `empleado-con-tarifa` que también cambia las horas, `ley-de-reemplazo?` da `#f`, si comprueba
  los otros campos;
- con un constructor que guarda el apellido antes que el nombre, sin cambiar los selectores, la
  selección y la reconstrucción dan `#f`. Pero con un empleado cuyo nombre y apellido coinciden, la
  selección da `#t`: un ejemplo no demuestra una ley, y algunos ejemplos no descubren un error. La
  demostración para todos los datos queda para la sección 6.8;
- con otra representación correcta, pares de pares sin etiqueta, las cuatro leyes vuelven a valer;
- y `ley-de-igualdad?` da `#f` con dos listas que tienen los mismos cuatro campos y un quinto
  distinto: la igualdad por componentes vale solo si los selectores cubren todo lo que el registro
  guarda.

**Otras soluciones.** `campos` junta los cuatro campos de un empleado en una lista, y cada ley
compara listas con un solo `equal?`. `ley-de-igualdad?` compara los dos booleanos con `eq?`: es
`#t` si los dos son `#t` o los dos son `#f`.

::: solucion 4-1-40 con-campos
:::

**Lo que Verificar no ve.** La traza se compara entera, como una lista: un paso que reduce dos cosas
a la vez, o en otro orden, no pasa, aunque llegue al mismo valor.

**Referencias.** Las leyes del par, en el ejercicio 3-1-01; el registro nuevo de la sección; la
demostración por inducción, en la sección 6.8.

## Ejercicio 4-1-41 — De patrones a selectores {#ejercicio-4-1-41}

**Ejemplos primero.** Beto está activo, con una tarifa de 3000 pesos por hora y 120 horas:
`(tarifa-de beto)` es `("Beto" . 3000)` y su ingreso, 360000. Ada está retirada con un haber de
410 000 pesos: su tarifa es 0 y su ingreso, 410000. Un medio más un tercio es `(racional 5 6)`, y
un medio menos un tercio, `(racional 1 6)`.

**Qué hace un patrón.** La ecuación `tarifaDe (Persona n (Activo t _)) = (n, t)` dice tres cosas a la
vez:

- **qué variante espera:** una persona cuya situación es `Activo`. En Scheme es una pregunta,
  `(activo? (persona-situacion p))`, y la ecuación pasa a ser una cláusula de `cond`;
- **cómo se llaman sus campos:** `n` es el nombre, y `t`, la tarifa de la situación. En Scheme, cada
  nombre del patrón es un selector, o dos encadenados: `n` es `(persona-nombre p)`, y `t`,
  `(activo-tarifa (persona-situacion p))`;
- **qué campos no se usan:** `_`, las horas. En Scheme, no se llama a su selector.

La segunda ecuación es la otra cláusula, con `retirado?`. El lado derecho, `(n, t)`, es un par, que en
Scheme se arma con `cons`. Las dos ecuaciones de `ingreso` dan las dos cláusulas de `ingreso`, con
los selectores de los campos que nombran: la tarifa y las horas, o el haber.

**Los racionales.** El patrón `(Racional a b) (Racional c d)` nombra los cuatro campos de los dos
argumentos: `a` es `(numerador r)`, `b` es `(denominador r)`, y lo mismo `c` y `d` con `s`. El tipo
tiene una sola variante, así que no hay nada que preguntar: el patrón solo nombra campos, y la
función tiene una sola cláusula. `racional` reduce, como `crea-racional`, y cada resultado pasa por
él. `restaR` no tiene patrones: recibe dos racionales y se los pasa a otras funciones, así que se
escribe igual en Scheme. `igualesR` compara campos, y alcanza porque los dos racionales están
reducidos y con el signo arriba: `(crea-racional 2 4)` y `(crea-racional 1 2)` son el mismo registro.

::: solucion 4-1-41
:::

**Lo que el patrón hace solo.** En Haskell, el discriminador (`activo?`) y los selectores
(`activo-tarifa`) no se escriben: los pone el lenguaje, a partir del patrón. Además, el compilador
avisa si las ecuaciones no cubren todas las variantes. En Scheme las dos cosas quedan a cargo de quien
escribe: un `cond` sin la cláusula de `retirado?` no avisa, y con una persona retirada devuelve un
valor sin especificar.

**Un patrón es un `let`.** Un parámetro con patrón equivale a un parámetro común y a nombrar sus
campos al empezar el cuerpo. La alternativa lo hace literalmente: un `let` le da a cada campo el
nombre que tenía en el patrón, `a`, `b`, `c` y `d`, y el cuerpo queda igual al lado derecho de la
ecuación. En `tarifa-de` y en `ingreso`, el `let` nombra la situación, y un `if` reemplaza el `cond`
porque las variantes son dos.

::: solucion 4-1-41 con-let
:::

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `suma-racional` toma el numerador
con `cadr` en lugar de `numerador`, ni si `tarifa-de` pregunta la variante con `(eq? (car ...)
'activo)` en lugar de `activo?`.

**Referencias.** Los racionales del ejercicio 4-1-21, con los mismos nombres; los recuadros «La misma
idea en Haskell / ML» de la sección, con `data` y la coincidencia de patrones.

## Ejercicio 4-1-42 — Naturales como listas {#ejercicio-4-1-42}

**Ejemplos primero.** `cero` es `()`; `(sucesor '(() ()))` es `(() () ())`, y
`(predecesor '(() () ()))`, `(() ())`. `(suma '(() ()) '(()))` es `(() () ())`: dos más uno, tres.
Y `(entero-de-natural (suma (natural-de-entero 3) (natural-de-entero 4)))` es 7.

**La interfaz.** Cada operación es una operación de listas con otro nombre: el cero es la lista vacía,
`cero?` es `null?`, el sucesor agrega una unidad adelante con `cons`, y el predecesor la saca con
`cdr`. Son las únicas cuatro definiciones que saben que un natural es una lista. `cero` es una
constante, como `pi` en el ejercicio 4-1-01: se escribe `(define cero '())`, sin paréntesis
alrededor del nombre.

**`suma`, en cuatro pasos.** La recursión es sobre el segundo natural, `m`, con las dos variantes del
tipo: cero, o sucesor de otro.

1. **Un ejemplo.** Tres más dos es cinco.
2. **Su estructura.** Dos es el sucesor de uno.
3. **El resultado sobre la parte.** Tres más uno es cuatro.
4. **Cómo combinar.** Cinco es el sucesor de cuatro: $n + (m' + 1) = (n + m') + 1$.

El caso base sale de la otra variante: $n + 0 = n$. Es la recursión sobre un natural de la sección 2.5,
escrita sin `=`, `+` ni `-`.

**Una versión intermedia que falla.** Como un natural es una lista, `suma` es `concatenada` de la
sección 3.3, y la tentación es escribirla así:

```scheme
(define (suma n m)
  (if (null? m)
      n
      (cons '() (suma n (cdr m)))))

(suma '(() ()) '(()))
```

Da `(() () ())` y pasa todas las pruebas con listas. Con los números, en cambio, `(null? 4)` es `#f`
y `(cdr 4)` es un error: la función solo sirve para una representación. Las pruebas de Verificar
redefinen las cuatro funciones de la interfaz con números y repiten la batería; solo pasa una `suma`
que no mira adentro del natural.

::: solucion 4-1-42
:::

**Las filas para predecir.** Una lista de números de Scheme es una lista de átomos; la misma lista con
los números escritos como listas, no, porque cada uno es una lista. Ni siquiera la lista que tiene
solo el cero: `()` no es un átomo. Una función escrita para una representación no sirve para la otra,
y no da un error: da otra respuesta. `length` sí «funciona», porque cuenta los elementos de una
lista, y un natural en esta representación tiene tantos elementos como unidades; pero es una
casualidad de la representación, y con números da un error. `+`, al revés, solo conoce los números
de Scheme.

**Ambigüedades del enunciado.** El predecesor del cero no está definido. En la representación con
listas, `(cdr '())` da un error; con números, `(- 0 1)` da -1, que no es un natural. Las pruebas no lo
preguntan, y `suma` nunca lo pide: solo llama a `predecesor` cuando `m` no es el cero.

**Otras soluciones.** En lugar de dejar un `sucesor` pendiente por cada unidad, se puede pasar una
unidad de `m` a `n` en cada llamada: tres más dos es cuatro más uno, que es cinco más cero. La llamada
recursiva queda en posición de cola, como en la sección 3.7.

::: solucion 4-1-42 pasando-unidades
:::

::: haskell
En Haskell, el tipo de los naturales se declara con sus dos variantes, y la suma sale de los
patrones:

```haskell
data Nat = Cero | Suc Nat

suma :: Nat -> Nat -> Nat
suma n Cero    = n
suma n (Suc m) = Suc (suma n m)
```

El valor `Suc (Suc Cero)` es el dos, como `(() ())` en Scheme: cada `Suc` es una unidad.
:::

**Referencias.** *The Little Schemer* escribe con esta representación los naturales que antes había
escrito con números, y muestra con `lat?` que una función de la representación vieja no sirve para la
nueva. El ejemplo 4-1-estado-de-un-juego corría el mismo programa con tres representaciones del
estado; aquí, la misma `suma` corre con dos representaciones de los naturales. *Drawing Programs*
arma los naturales de otra manera, con una lista de cifras y un sucesor con acarreo. La sección 6.6
vuelve a los naturales sin números: el cero, el sucesor y el predecesor escritos solo con `lambda`.

## Ejercicio 4-1-43 — Otro primero, otro resto {#ejercicio-4-1-43}

**Ejemplos primero.** `(con-otro-primero '(sal pimienta) 'azucar)` es `(azucar pimienta)`, y
`(con-otro-resto '(sal pimienta) '(aceite))`, `(sal aceite)`. `(concatenada '(1 2) '(3))` es
`(1 2 3)`, y `(reemplazado-en '(a b c d) 2 'z)`, `(a b z d)`.

**Los dos campos.** Un par es el registro más chico: `cons` es su constructor, y `car` y `cdr`, sus
selectores. `con-otro-primero` y `con-otro-resto` siguen el patrón de `libro-con-titulo`: llaman al
constructor con el campo nuevo y copian el otro con su selector. Como en el texto, la lista original
no cambia, y el campo copiado no es una copia: `(cdr (con-otro-primero l 'azucar))` es el mismo par
que `(cdr l)`, y `eq?` lo confirma. Una lista vacía no tiene campos: `(con-otro-primero '() 'azucar)`
es un error.

**`concatenada`.** El enunciado ya da la combinación: el resultado es `s` con otro resto.

1. **Un ejemplo.** `(1 2)` y `(3)` dan `(1 2 3)`.
2. **Su estructura.** `(1 2)` es el primero 1 y el resto `(2)`.
3. **El resultado sobre el resto.** `(concatenada '(2) '(3))` es `(2 3)`.
4. **Cómo combinar.** `(1 2)` con `(2 3)` como resto: `(con-otro-resto '(1 2) '(2 3))`, que es
   `(1 2 3)`.

Si `s` es vacía, el resultado es `t`, que se comparte entera: los últimos pares del resultado son los
de `t`.

**Por qué es correcta.** MacLennan pide mostrar que esta definición concatena, y el argumento es el
de los cuatro pasos, para cualquier lista: si la llamada sobre el resto da los elementos del resto
seguidos de los de `t`, entonces poner el primero de `s` delante da los de `s` seguidos de los de
`t`. `con-otro-resto` hace exactamente eso: el primero es el de `s`, y el resto es lo que dio la
llamada. Con `s` vacía no hay nada que poner delante. Las pruebas lo comparan con `append` en algunos
casos; la demostración para todas las listas, por inducción, es de la sección 6.8.

**`reemplazado-en`.** Tiene dos casos según la posición. En la posición 0 se cambia el primero. En otra
posición, el primero queda, y el resto se cambia por el resto con el reemplazo una posición antes:
`(reemplazado-en '(a b c d) 2 'z)` es `(a b c d)` con otro resto, `(reemplazado-en '(b c d) 1 'z)`,
que es `(b z d)`. Es la función del ejercicio 3-2-12 con nombres que dicen qué campo cambia: donde
aquella hacía `(cons x (cdr l))`, aquí se lee «con otro primero».

::: solucion 4-1-43
:::

**Ambigüedades del enunciado.** Si `n` está fuera de la lista, la recursión llega a la lista vacía y
`con-otro-primero` da un error, como en el ejercicio 3-2-12. Otra decisión razonable sería devolver la
lista sin cambios; el enunciado no lo pide.

**Otras soluciones.** `reemplazado-en` por tramos: los `n` primeros elementos, seguidos de la cola que
empieza en la posición `n` con otro primero. `list-tail`, de R5RS, da esa cola, y `primeros` se
escribe también con `con-otro-resto`. Recorre la lista dos veces, una para cortar y otra para
concatenar.

::: solucion 4-1-43 por-tramos
:::

**Referencias.** En MacLennan, estas operaciones se llaman `first!` y `rest!`, y tampoco modifican la
lista: son funciones de sustitución, que devuelven otra lista con ese componente reemplazado, como
aquí. El `!` de sus nombres no es el de Scheme, que marca los procedimientos que modifican un dato en
su lugar; esos son de la Parte II.

## Ejercicio 4-1-48 — Coordenadas polares y cartesianas {#ejercicio-4-1-48}

**Ejemplos primero.**

- `(polar-de (crea-cartesiano 1 2))` es `(polar 2.23606797749979 1.1071487177940904)`: la distancia
  es $\sqrt{1^2 + 2^2} = \sqrt 5$, y el ángulo, unos 63 grados.
- `(cartesiano-de (crea-polar 2 0.5))` es `(cartesiano 1.7551651237807455 0.958851077208406)`:
  $2 \cos 0.5$ y $2 \sin 0.5$.
- `(distancia-al-origen (crea-polar 2 0.5))` es 2, sin cuentas.
- `(rotado (crea-polar 2 0.5) 0.25)` es `(polar 2 0.75)`.

**Las fórmulas.** De polares a cartesianas, con radio $r$ y ángulo $\alpha$:

$$
x = r \cos \alpha \qquad y = r \sin \alpha
$$

Y de cartesianas a polares, $r = \sqrt{x^2 + y^2}$ y el ángulo es el que da `(atan y x)`.

**Una cláusula por variante.** Cada función pregunta primero de qué variante es la posición, como
`texto-de-resultado` en el texto. Las conversiones tienen un caso trivial (la posición ya está en la
variante pedida, y se devuelve igual) y otro con la fórmula. Las otras dos eligen la cuenta más
simple en cada variante: en polares, la distancia al origen ya está guardada, y girar es sumar al
ángulo; en cartesianas, la distancia pide la raíz, y girar pide las fórmulas de la rotación:

$$
x' = x \cos \alpha - y \sin \alpha \qquad y' = x \sin \alpha + y \cos \alpha
$$

**Una versión intermedia que falla.** El ángulo como `(atan (/ y x))`, con un argumento, da bien el de
(1, 2), pero el de (-1, -1) es `(atan 1)`, unos 0,785, el mismo que el de (1, 1): al dividir, se pierden
los signos, y con ellos el cuadrante. La prueba del tercer cuadrante espera -2,356, unos -135 grados.
Y con $x = 0$, la división da un error. `atan` con dos argumentos recibe los dos signos por separado.

::: solucion 4-1-48
:::

**Por qué `probar-aprox`.** Los senos, cosenos y raíces dan números inexactos, y una ida y vuelta no
devuelve exactamente el punto de partida: `(cartesiano-de (polar-de c))` da una abscisa muy cerca de
1, no 1. Las pruebas comparan con una tolerancia de una milmillonésima.

**Ambigüedades del enunciado.** El origen no tiene ángulo: cualquier ángulo con radio 0 es el mismo
punto, y `polar-de` del origen depende de lo que `atan` responda para `(atan 0 0)`. Por la misma razón,
dos posiciones polares distintas, como `(polar 2 0.5)` y `(polar 2 6.783185307179586)`, que difiere en
una vuelta, son el mismo punto, y `equal?` dice que no: comparar dos posiciones pediría pasarlas a
cartesianas y comparar con tolerancia.

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si las funciones usan `cadr` sobre la
posición en lugar de los selectores.

**Otras soluciones.** Hacer todo en polares: la distancia es el radio de `polar-de`, y girar es girar
la polar y volver a cartesianas si la posición era cartesiana. Hay menos fórmulas, pero una posición
cartesiana hace dos conversiones para girar, y la ida y vuelta agrega un error de redondeo.

::: solucion 4-1-48 por-polares
:::

**Referencias.** Cada variante es buena para algo: las cartesianas para trasladar, como `trasladada`
del ejercicio 4-1-01, y las polares para girar y escalar. Es la misma elección que entre las dos
representaciones de los polinomios del ejercicio 4-1-45, pero aquí conviven en el mismo programa, como
las variantes del catálogo del texto.

## Ejercicio 4-1-49 — Sumar y restar romanos del 1 al 9 {#ejercicio-4-1-49}

**Ejemplos primero.** `(siguiente-romano 'iv)` es `v`, y `(anterior-romano 'i)`, `fuera-de-rango`.
`(suma-romana 'iii 'iv)` es `vii`, `(suma-romana 'v 'v)` es `fuera-de-rango` (diez no está entre los
valores), `(resta-romana 'ix 'iv)` es `v` y `(resta-romana 'iv 'iv)`, `fuera-de-rango`: el cero
tampoco.

**Otra representación de los romanos.** En los ejercicios
[3-7-31](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-7.md#ejercicio-3-7-31)
y [3-9-42](../capitulo-03-secuencias-conjuntos-y-funciones-finitas/soluciones-3-9.md#ejercicio-3-9-42),
un romano era una lista de letras, `(i v)`, que se leía letra por letra para calcular su valor como
número de Scheme. Aquí `iv` es un solo símbolo, uno de los nueve valores del tipo, como `verde` es una
luz del semáforo del ejercicio 4-1-44: no tiene letras que mirar. Lo único que se sabe de cada valor es
cuál le sigue.

**La sucesión, por enumeración.** `siguiente-romano` es una tabla: un `case` con una cláusula por
valor. El `else` atiende a `ix`, que no tiene siguiente, y también a `fuera-de-rango`. Es la manera de
definir una función sobre un tipo enumerado chico: escribir el resultado de cada valor. Que
`fuera-de-rango` dé `fuera-de-rango` hace que el error se **propague**: una vez que una cuenta se salió
del rango, ningún paso siguiente la hace volver.

**La suma, en cuatro pasos.** Es la suma de los naturales del ejercicio 4-1-42, con `i` en el papel
del cero:

1. **Un ejemplo.** `iii` más `iv` es `vii`.
2. **Su estructura.** `iv` no es la unidad: es el siguiente de `iii`.
3. **El resultado más chico.** Pasar una unidad de un lado al otro no cambia la suma: `iii` más `iv`
   es `iv` más `iii`, y así hasta `vi` más `i`.
4. **Cómo combinar.** Sumar `i` es tomar el siguiente: `vii`.

En Scheme: si `b` es `i`, el resultado es `(siguiente-romano a)`; si no, es la suma de
`(siguiente-romano a)` y `(anterior-romano b)`. La recursión termina porque `b` baja hasta `i`. La
resta es igual, con el anterior de los dos: $a - b = (a - 1) - (b - 1)$, y $a - 1$ es el anterior.

**Una versión intermedia que falla.** Sin la primera cláusula, la que pregunta si `b` está fuera de
rango, `(suma-romana 'ii 'fuera-de-rango)` no termina: el anterior de `fuera-de-rango` es
`fuera-de-rango`, que nunca llega a ser `i`. En el navegador, la ejecución se corta a los cinco
segundos, sin terminar las pruebas. Si `a` está fuera de rango no hace falta preguntar: la sucesión lo
propaga sola.

::: solucion 4-1-49
:::

**Ambigüedades del enunciado.** «Usando solo el símbolo de la unidad» puede leerse como que la cuenta
se hace con palotes: cada romano se escribe como una lista de `i`, se juntan (o se tachan) los
palotes, y se vuelve a contar. Es la segunda solución de abajo. Con cualquier lectura, el resultado
de una cuenta se representa con el mismo tipo, y por eso hace falta `fuera-de-rango`: el diez y el cero
no tienen símbolo.

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si la suma usa una tabla de valores
(`iv` es 4) y `+`, que el enunciado prohíbe.

**Otras soluciones.** Con palotes: `palotes` escribe un romano como lista de `i`, y `romano-de-palotes`
cuenta una lista de palotes desde `i` con la sucesión; la lista vacía, el cero, está fuera de rango.
Sumar es concatenar los palotes, y restar, tachar uno de `a` por cada uno de `b`. Las dos funciones
siguen usando solo la unidad y la sucesión.

::: solucion 4-1-49 con-palotes
:::

**Referencias.** *Drawing Programs* construye así toda la aritmética, sin la de la biblioteca: las diez
cifras como un tipo enumerado, el siguiente de cada una por una tabla, y los números como listas de
cifras con acarreo. Los naturales del ejercicio 4-1-42 son la versión con una sola cifra, la unidad.

## Ejercicio 4-1-50 — Números con signo {#ejercicio-4-1-50}

**Ejemplos primero.**

- `(cero? (crea-entero '- 0))` es `#t`, y `(cero? (crea-entero '+ 3))`, `#f`.
- El sucesor de `(entero + 4)` es `(entero + 5)`; el de `(entero - 4)`, `(entero - 3)`; el de
  `(entero - 1)`, `(entero + 0)`, y el de cualquiera de los dos ceros, `(entero + 1)`.
- `(suma (crea-entero '+ 5) (crea-entero '- 8))` es `(entero - 3)`.
- `(iguales? (crea-entero '+ 0) (crea-entero '- 0))` es `#t`.

**Dos ceros.** La representación tiene una escritura de más: el cero «positivo» y el «negativo» son el
mismo número, y el dato no lo sabe. Las filas para predecir lo muestran: el constructor arma
`(entero - 0)` sin protestar, y `equal?` dice que no es igual a `(entero + 0)`. Hay dos maneras de
convivir con eso: que el constructor no deje armar el cero negativo, o que todas las funciones lo
acepten como cero. El enunciado elige una mezcla: las funciones **aceptan** los dos ceros, y
**devuelven** siempre `(entero + 0)`. Por eso conviene una auxiliar, `con-signo`, que arma un entero y
escribe el cero de una sola manera: todas las cuentas que pueden dar cero terminan en ella.

**`cero?`.** El signo no importa: un entero es cero si su valor absoluto es 0. Preguntar si es
`(entero + 0)` con `equal?` deja afuera el otro cero.

**`sucesor`, por casos.** La pregunta es hacia dónde se mueve el valor absoluto:

- el cero, de las dos escrituras, pasa a `(entero + 1)`;
- un positivo se aleja del cero: el valor absoluto crece;
- un negativo se acerca: el valor absoluto baja, y si llega a 0, `con-signo` lo escribe `(entero + 0)`.

`predecesor` es simétrico: el cero pasa a `(entero - 1)`, un negativo se aleja y un positivo se acerca.
La pregunta por el signo va en una auxiliar, `positivo?`, que se lee mejor que el `eq?` con el símbolo.

**Una versión intermedia que falla.** Una primera versión trata a los dos ceros como a cualquier
otro entero de su signo: el sucesor de un negativo baja el valor absoluto. Con
`(entero - 0)` da `(entero - -1)`, un valor absoluto negativo, que no es un entero de este tipo. La
prueba «el sucesor de (entero - 0)» lo encuentra: por eso el cero va en la primera cláusula.

**`suma`, por casos según los signos.** Es la suma de la escuela:

- con el mismo signo, se suman los valores absolutos y se conserva el signo: $-3 + (-4) = -7$;
- con signos distintos, se resta el valor menor del mayor, y queda el signo del de mayor valor
  absoluto: $5 + (-8) = -(8 - 5) = -3$.

`let` nombra los dos valores absolutos, y `con-signo` se encarga del cero: $3 + (-3)$ da
`(entero + 0)`, y también la suma de dos ceros negativos.

**`iguales?`.** Dos enteros son iguales si los dos son cero, se escriban como se escriban, o si tienen
el mismo signo y el mismo valor absoluto. Es la igualdad de una suma del ejemplo 4-1-numero-o-error:
`equal?` compara la escritura, y la igualdad del tipo compara lo que significa.

::: solucion 4-1-50
:::

**Ambigüedades del enunciado.** Nada impide armar `(entero + -3)` o `(entero * 2)` con el constructor:
el tipo supone que nadie lo hace. Un constructor que revise sus datos podría devolver un error, como
en el ejemplo 4-1-numero-o-error. Michaelson distingue además las versiones «con tipo» y «sin tipo» de
cada función: si `entero-valor` devuelve un natural de Scheme o un entero con signo. Aquí los selectores
devuelven los campos tal cual.

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si las funciones usan `cadr` sobre el
entero en lugar de `entero-signo`, ni si `suma` pasa por `numero-de-entero` y los números negativos de
Scheme, que el enunciado deja fuera.

**Otras soluciones.** La suma por sucesión, como la de los naturales del ejercicio 4-1-42: si `f` es
cero, el resultado es `e` (con el cero escrito como `(entero + 0)`); si es positivo, `e` sube uno y `f`
baja uno; si es negativo, al revés. Y la igualdad como «la diferencia es cero»: se suma el opuesto de
`f`, armado con el otro signo, y se pregunta `cero?`. Hace tantos pasos como el valor absoluto de `f`.

::: solucion 4-1-50 por-sucesion
:::

**Referencias.** Las computadoras guardaron así los enteros, con un bit de signo, y tuvieron el mismo
problema de los dos ceros; hoy usan otra representación, el complemento a dos, que tiene un solo
cero.

## Ejercicio 4-1-44 — Tipos enumerados y tipos isomorfos {#ejercicio-4-1-44}

**Ejemplos primero.**

- `(luz-siguiente 'rojo)` es `verde`, y `(color-de-semaforo? 'azul)`, `#f`.
- `(dos-de-booleano #f)` es `(derecha ())`, y `(booleano-de-dos '(izquierda ()))`, `#t`.
- `(distribuido (crea-par 'tarde (crea-izquierda 15)))` es `(izquierda (tarde 15))`: el par tenía
  una suma adentro, y el resultado es una suma con un par adentro.
- `(con-unidad 7)` es `(7 ())`, y `(sin-unidad '(7 ()))`, 7.

**Un tipo enumerado.** Un tipo cuyas variantes no tienen campos se escribe con un símbolo por valor.
No hace falta etiqueta: el valor **es** la etiqueta. Una función que recibe una luz tiene una cláusula
por valor, como una función que recibe una figura tiene una por variante; con símbolos, `case` es la
forma natural, con cada símbolo entre paréntesis y sin comilla. `color-de-semaforo?` es el predicado
del tipo: recibe cualquier dato, y por eso compara con `eq?`, que no da error con una cadena o un
número. Las filas para predecir muestran las ecuaciones del tipo: cada valor es igual a sí mismo y
distinto de los otros dos.

**1 + 1 y los booleanos.** El tipo 1 tiene un solo valor, así que no lleva información: un valor de
1 + 1 dice solo de qué lado está. Hay dos valores, `(izquierda ())` y `(derecha ())`, como hay dos
booleanos, y `booleano-de-dos` y `dos-de-booleano` los ponen en correspondencia: cada una tiene una
cláusula por variante del tipo que recibe. Las pruebas comprueban las dos idas y vueltas, para los
dos valores de cada tipo.

**La diferencia.** Los dos tipos tienen la misma forma, pero no los mismos usos. `if`, `and`, `or` y
`not` trabajan con `#f` y `#t`; con un valor de 1 + 1, no: para `if`, todo lo que no es `#f` es
verdadero, y `(derecha ())`, que representa el falso, también. Las filas para predecir lo muestran.
Para usar un valor de 1 + 1 en un `if`, hay que pasarlo antes por `booleano-de-dos`. Y la elección
de qué lado es el verdadero es arbitraria: la otra también da un isomorfismo.

**$T \times (U + V)$.** Un valor del primer tipo es un par cuyo segundo componente es una suma. La
variante de esa suma decide la del resultado, y el primer componente va al par del lado elegido:

1. **Un ejemplo.** `(tarde (izquierda 15))` da `(izquierda (tarde 15))`.
2. **Su estructura.** El primer componente es `tarde`; el segundo, una suma izquierda con 15 adentro.
3. **Las partes.** `tarde` y 15.
4. **Cómo combinar.** El par `(tarde 15)`, del lado izquierdo.

`factorizado` desarma lo mismo en el otro orden: saca el par de la suma, y pone su segundo componente
en una suma del mismo lado. Las dos funciones tienen una cláusula por variante, y `let` nombra las
partes para no pedirlas dos veces.

**$T \times 1$.** El segundo componente de un par de $T \times 1$ es siempre la unidad: no dice nada, y
`sin-unidad` lo puede tirar sin perder información. Por eso las dos funciones se deshacen.

**Una versión intermedia que falla.** Un `factorizado` que arme siempre `crea-izquierda` pasa la
prueba del lado izquierdo, pero manda `(derecha (noche "veintiuno"))` a `(noche (izquierda
"veintiuno"))`: la ida y vuelta no da el valor del principio. Las pruebas de ida y vuelta existen para
eso: una función que pierde la variante no tiene inversa.

::: solucion 4-1-44
:::

**Lo que Verificar no ve.** Las pruebas miran valores: no ven si `luz-siguiente` usa `case` o un
`cond` con `eq?`, ni si las funciones de las partes B a D usan `car` y `cdr` en lugar de los
selectores.

**Otras soluciones.** `memq`, de la sección 1.6, busca un símbolo en una lista con `eq?` y devuelve la
cola que empieza en él, o `#f`; un `if` la pasa a booleano. Y `izquierda?` ya devuelve `#t` o `#f`: es
directamente la función de ida de la parte B.

::: solucion 4-1-44 con-memq
:::

::: haskell
En Haskell, el tipo 1 es `()`, la suma con dos lados es `Either` y el producto, el par. Las tres
parejas del ejercicio se escriben con patrones, una ecuación por variante:

```haskell
booleanoDeDos :: Either () () -> Bool
booleanoDeDos (Left ())  = True
booleanoDeDos (Right ()) = False

distribuido :: (t, Either u v) -> Either (t, u) (t, v)
distribuido (x, Left a)  = Left (x, a)
distribuido (x, Right b) = Right (x, b)

conUnidad :: t -> (t, ())
conUnidad x = (x, ())
```

`Bool` se declara en la biblioteca como un tipo enumerado: `data Bool = False | True`.
:::

**Referencias.** Los nombres «suma» y «producto» vienen de contar valores: si $U$ tiene 3 valores y
$V$ tiene 2, $U + V$ tiene 5 y $U \times V$ tiene 6; 1 + 1 tiene 2, como los booleanos, y la
propiedad distributiva de los números vale también para los tipos. Los meses del año y los días de la
semana son otros tipos enumerados, y el ejercicio 4-1-47 usa los meses; las estaciones de una línea de
tren, con la siguiente hacia cada punta, son otro, que se escribe como `luz-siguiente` con dos
funciones. El ejercicio 4-1-49 escribe los números romanos del 1 al 9 como un tipo enumerado.

## Ejercicio 4-1-45 — Polinomios {#ejercicio-4-1-45}

**Ejemplos primero.** Con `p` igual a $3x^2 + 1$:

- en la representación densa, `p` es `(1 0 3)`; `(grado p)` es 2, `(coeficiente p 1)` es 0 y
  `(coeficiente p 9)`, también 0;
- `(polinomio-con-coeficiente p 1 5)` es `(1 5 3)`, o $3x^2 + 5x + 1$, y
  `(polinomio-con-coeficiente p 2 0)` es `(1)`: al quitar el término mayor, el grado baja a 0;
- `(valor-en p 2)` es $3 \cdot 4 + 1 = 13$;
- en la representación dispersa, `p` es `((2 . 3) (0 . 1))`.

**Un invariante.** La representación densa pide algo más que «una lista de coeficientes»: que no
termine en cero. Gracias a eso, `grado` es el largo menos uno, y dos polinomios iguales tienen una sola
representación: $3x^2 + 1$ es `(1 0 3)`, nunca `(1 0 3 0)`. Toda función que construye un polinomio
tiene que respetarlo. Es lo que el ejercicio 4-1-12 llama el **invariante de representación**.

**`polinomio-con-coeficiente` densa.** Es `reemplazado-en` del ejercicio 3-2-12, con dos diferencias:
la lista puede ser más corta que `k` (se completa con ceros: $x^3$ sobre `(1)` da `(1 0 0 1)`), y el
resultado no puede terminar en cero. La recursión baja por la lista con `k`, y en cada nivel decide
qué coeficiente va adelante. La pieza nueva es `antepuesto`: pone un coeficiente delante de los de
grado mayor, salvo que sea 0 y no haya nada después. Como cada nivel la usa, los ceros que quedan al
final se van cayendo de atrás hacia adelante: con `(1 0 3)`, $k = 2$ y $c = 0$, el 3 se cambia por 0
y no se guarda, el 0 del medio queda último y tampoco, y queda `(1)`.

**Una versión intermedia que falla.** Sin `antepuesto`, con `cons` en los tres casos, la función
pasa todas las pruebas que agregan o cambian un coeficiente distinto de 0, pero
`(polinomio-con-coeficiente '(1 0 3) 2 0)` da `(1 0 0)`, y `grado`, que cuenta el largo, responde 2 en
lugar de 0.

**`crea-polinomio` con la interfaz.** No puede armar la lista directamente, porque no sabe cómo es
un polinomio por dentro: parte de `polinomio-cero` y pone cada coeficiente en su grado con
`polinomio-con-coeficiente`. Hace falta saber el grado de cada coeficiente, así que una auxiliar,
`polinomio-desde`, recibe la lista y el grado del primero.

**`valor-en` con la interfaz.** La regla de Horner evalúa desde el término mayor: $3x^2 + 0x + 1$ es
$((3 \cdot x) + 0) \cdot x + 1$. Un `let` con nombre recorre los grados de `(grado p)` a 0 con un
acumulado, que se multiplica por `x` y suma el coeficiente siguiente. No pide ninguna potencia.

**La representación dispersa.** `coeficiente-b` busca el par del grado con `assv`, que compara números
con `eqv?`, y devuelve su coeficiente o 0. Como la lista va del grado mayor al menor, `grado-b` es el
grado del primer par. `polinomio-con-coeficiente-b` es `insertado-en-orden` de la sección 3.6 con un
caso más: si el grado ya está, se cambia ese par. Y un coeficiente 0 no se guarda: no se agrega, y si
el par estaba, se quita.

::: solucion 4-1-45
:::

**Por qué dos representaciones.** $x^{100} + 1$ es en la densa una lista de 101 números, 99 de ellos
ceros, y en la dispersa, dos pares; la última prueba de Verificar lo muestra. Un polinomio con todos
sus términos, como $x^3 + 2x^2 + 3x + 4$, ocupa menos en la densa, que no guarda los grados. Quien usa
el tipo elige la representación por los polinomios que espera, y como `crea-polinomio` y `valor-en`
usan solo la interfaz, no tiene que cambiar nada más. Es lo que hacen las pruebas: redefinen las cuatro
operaciones con las de la representación dispersa, y repiten la batería.

**Ambigüedades del enunciado.** El grado del polinomio cero no está definido en matemática (a veces se
dice que es $-\infty$); el enunciado elige 0, y entonces el cero y un polinomio constante tienen el
mismo grado. El enunciado tampoco dice qué hacer con un grado negativo en `polinomio-con-coeficiente`:
las pruebas no lo preguntan.

**Lo que Verificar no ve.** `crea-polinomio` y `valor-en` se prueban con las dos representaciones, así
que no pueden mirar adentro del polinomio. Pero las pruebas no ven si las funciones de una
representación respetan los nombres de la otra; y en la dispersa, si `coeficiente-b` usa `assv` o una
recursión propia.

**Otras soluciones.** `polinomio-con-coeficiente` en dos pasos: primero cambia el coeficiente, como
`reemplazado-en` completando con ceros, y después limpia los ceros del final con `sin-ceros-finales`.
`crea-polinomio` puede poner los coeficientes de a uno con un `let` con nombre que lleva el polinomio
armado hasta ahí, y `valor-en` puede sumar cada coeficiente por su potencia de `x`, con `expt`: es la
definición del valor, pero calcula cada potencia por separado.

::: solucion 4-1-45 por-potencias
:::

**Referencias.** El ejercicio de origen modificaba el polinomio en su lugar; aquí
`polinomio-con-coeficiente` devuelve uno nuevo, como `libro-con-titulo` del texto. La representación
dispersa es una lista de asociación de la sección 3.9, ordenada por la clave. El ejercicio 4-1-21 hace
lo mismo con los racionales: un tipo abstracto con su interfaz, y funciones que solo la usan.

## Ejercicio 4-1-46 — Polígonos {#ejercicio-4-1-46}

**Ejemplos primero.** Con el triángulo de vértices (0, 0), (4, 0) y (1, 3):

- con el vértice (2, -1) en la posición 2, el polígono es (0, 0), (2, -1), (4, 0), (1, 3): un
  cuadrilátero;
- sin el vértice de la posición 3, queda el segmento de (0, 0) a (4, 0), que no encierra área;
- el perímetro es $4 + \sqrt{18} + \sqrt{10}$, unos 11,40: los lados de (0, 0) a (4, 0), de (4, 0) a
  (1, 3) y, al cerrar el borde, de (1, 3) a (0, 0);
- el área es 6: la base mide 4 y la altura, 3.

**Insertar y borrar.** Un polígono es un registro de un solo campo, la lista de vértices. Cambiar sus
vértices es construir otro polígono: se sacan los vértices con el selector, se arma la lista nueva con
`insertado-en` o `sin-el-k-esimo`, y se vuelve a etiquetar con el constructor. Es el patrón de
`libro-con-titulo`, con una función de listas en el medio. El polígono original no cambia.

**El borde se cierra.** Los lados son los pares de vértices vecinos, y uno más: del último al primero.
La manera más corta de no olvidarlo es armar el **recorrido cerrado**, la lista de vértices con el
primero repetido al final: (0, 0), (4, 0), (1, 3), (0, 0). Sus pares de vecinos son exactamente los
lados.

**El perímetro, en cuatro pasos.** Una recursión sobre el recorrido, que suma la distancia entre cada
punto y el siguiente:

1. **Un ejemplo.** El recorrido (0, 0), (4, 0), (1, 3), (0, 0) mide $4 + \sqrt{18} + \sqrt{10}$.
2. **Su estructura.** El primer punto, (0, 0), y el resto, (4, 0), (1, 3), (0, 0).
3. **El resultado sobre el resto.** $\sqrt{18} + \sqrt{10}$.
4. **Cómo combinar.** Sumar la distancia del primero al segundo, 4.

El caso base es un recorrido de un solo punto, que mide 0: la pregunta es `(null? (cdr puntos))`, como
en toda función que mira dos elementos seguidos de una lista.

**Una versión intermedia que falla.** Sin cerrar el recorrido, `longitud-de-recorrido` aplicada a los
vértices del triángulo da $4 + \sqrt{18}$, unos 8,24: falta el lado que vuelve al principio.

**El área.** La fórmula de Gauss suma un término por lado:

$$
A = \frac{1}{2} \left| \sum_{\text{lados}} (x_1 y_2 - x_2 y_1) \right|
$$

Con el recorrido cerrado del triángulo, los términos son $0 \cdot 0 - 4 \cdot 0 = 0$,
$4 \cdot 3 - 1 \cdot 0 = 12$ y $1 \cdot 0 - 0 \cdot 3 = 0$, y el área es $12 / 2 = 6$. La suma es
la misma recursión que el perímetro, con otro término; `producto-cruzado` calcula el de un lado con
los selectores del punto. Si el borde se recorre en el otro sentido, la suma cambia de signo: por eso
el valor absoluto. Con coordenadas enteras, el área es exacta, un entero o una mitad, como 27/2 para el
trapecio de las pruebas.

::: solucion 4-1-46
:::

**Por qué `probar-aprox` en el perímetro.** Las distancias son raíces cuadradas, y su suma es un número
inexacto. Las pruebas del área, en cambio, comparan con `probar`, porque la fórmula de Gauss solo
multiplica, suma y divide por 2.

**Ambigüedades del enunciado.** Un polígono necesita al menos tres vértices, y el enunciado no dice qué
pasa si `poligono-sin-vertice` deja dos: el resultado es un «polígono» de área 0, y con uno solo, el
perímetro es 0. Tampoco dice qué pasa si los lados se cruzan, como en un moño: la fórmula de Gauss da
otra cosa que el área encerrada, porque las dos mitades se restan. Las pruebas usan polígonos simples,
convexos o no.

**Lo que Verificar no ve.** Las pruebas miran valores, y no ven si las funciones usan `cdr` sobre el
polígono en lugar de `poligono-vertices`, o `cadr` sobre un punto en lugar de `punto-x`.

**Otras soluciones.** En lugar de copiar la lista para cerrar el recorrido, las funciones auxiliares
pueden llevar el primer vértice como argumento, y usarlo cuando llegan al último: el caso base es el
lado que cierra el borde.

::: solucion 4-1-46 con-el-primero
:::

**Referencias.** La fórmula de Gauss generaliza el área de un triángulo por sus vértices, que el
ejercicio 1-6-51 calculaba con una fórmula del mismo tipo. El ejercicio de origen guardaba los polígonos en archivos;
la lectura y la escritura de archivos son de la Parte II.
