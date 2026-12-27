---
search: false
---

# Soluciones de la sección 3.4

Soluciones de los ejercicios de la sección «[3.4 Reducir](./seccion-3-4.md)» del
[capítulo 3](./index.md): el ★ del texto y los de su [práctica](./practica-3-4.md), en el orden de
la práctica.

## Ejercicio 3-4-01 — El mínimo de una lista {#ejercicio-3-4-01}

**Ejemplos primero.** `(minimo '(5 3 8))` es 3; `(minimo '(9 4 1))` es 1, el último;
`(minimo '(7))` es 7.

**¿Es una reducción?** Sí: el mínimo de una lista se arma combinando de a dos, el primero con el
mínimo del resto, como la suma. Pero le falta algo que la suma tiene: un neutro. No hay un número
que sea mayor que todos los demás, y que no cambie nada al compararlo. Por eso la vacía no tiene
mínimo, y la función pide una lista **no vacía**: el caso base es la lista de un elemento, como en
`maximo-de-lista` de la sección 1.8.

Con la plantilla de siempre y un caso base cualquiera, el error aparece enseguida:

```scheme sin-ejecutar
(define (minimo l)
  (if (null? l)
      0
      (let ((minimo-del-resto (minimo (cdr l))))
        (if (< (car l) minimo-del-resto)
            (car l)
            minimo-del-resto))))

(minimo '(5 3 8))   ; ⇒ 0: el 0 de la vacía le gana a todos
```

**El diseño en cuatro pasos**, con `(minimo '(5 3 8))`:

1. El resultado esperado es 3.
2. La lista es 5 delante de `(3 8)`, que no es vacía: hay que mirar más.
3. ¿Qué recibe la llamada recursiva? El resto, `(3 8)`. ¿Qué devuelve? Su mínimo, 3, y se acepta
   como dado.
4. Falta comparar el primero con ese mínimo: el menor de 5 y 3 es 3. Como el mínimo del resto se usa
   dos veces, en la comparación y como respuesta, se nombra con `let`.

En la versión con un hueco, lo que falta completar es justo la comparación del paso 4:

```scheme sin-ejecutar
(define (minimo l)
  (if (null? (cdr l))
      (car l)
      (let ((minimo-del-resto (minimo (cdr l))))
        (if ...
            (car l)
            minimo-del-resto))))
```

::: solucion 3-4-01
:::

**Ambigüedad.** Si el mínimo se repite, da lo mismo cuál se devuelve: son el mismo número.

**Lo que Verificar no ve.** Si se usó `(apply min l)`, que aplica `min` a toda la lista: da el mismo
valor y pasa las pruebas.

**Otras soluciones.** Con un auxiliar de dos argumentos: el menor encontrado hasta ahora, `m`, y lo
que falta recorrer. `menor-entre` sí acepta una lista vacía, porque con ella el menor es `m`; la
lista no vacía se necesita solo para tener el primer `m`. Es la idea del acumulador de la sección
3.7:

::: solucion 3-4-01 con-auxiliar
:::

Con `min` de dos argumentos, que no es aplicar `min` a la lista entera, la comparación se escribe en
una línea:

::: solucion 3-4-01 con-min-de-dos
:::

Las dos dan lo mismo con números exactos. Con un inexacto en la lista hay una diferencia: el informe
R5RS dice que si algún argumento de `min` es inexacto, el resultado también lo es (sección 6.2.5).
`(min 1 2.5)` vale `1.0`, y entonces `(minimo '(1 2.5))` vale `1.0` con `min` y `1` con `<`. Hoot y
Racket coinciden.

## Ejercicio 3-4-02 — La traza de una reducción {#ejercicio-3-4-02}

**Cómo se responde.** Cada paso de la traza reemplaza una llamada por su definición, así que todas
las filas valen lo mismo: 24. Lo que cambia de una fila a la otra es cuánto trabajo queda pendiente.

::: solucion 3-4-02
:::

**La forma en «V».** La traza crece hacia la derecha mientras se baja por la lista, con una
multiplicación pendiente por elemento, y se achica a la vuelta, cuando las multiplicaciones se hacen
de adentro hacia afuera. Es la forma de `largo` en la sección 1.8 y de `concatenada` en la 3.3.

## Ejercicio 3-4-03 — Sumar, contar y mostrar {#ejercicio-3-4-03}

**Ejemplos primero.** Con los montos `(1200 350 80)`: el total es 1630, la cantidad es 3, y la
cadena es `"1200, 350, 80"`.

**`total` y `cantidad`** son `suma` y `largo` de la sección, con otros nombres: la plantilla no
cambia por el nombre del dato. Es la idea del laboratorio de origen: muchos problemas cortos que se
resuelven todos con la misma plantilla.

**`mostrada` tiene un caso más.** El separador va **entre** dos montos, no después de cada uno. Con
la plantilla de dos casos, se escribe una coma de más:

```scheme sin-ejecutar
(define (mostrada l)
  (if (null? l)
      ""
      (string-append (number->string (car l)) ", " (mostrada (cdr l)))))

(mostrada '(1200 350 80))   ; ⇒ "1200, 350, 80, ": sobra la última coma
```

La lista de un elemento necesita su propio caso: el número solo, sin coma. Con él, la coma se
agrega solo cuando hay otro monto detrás.

::: solucion 3-4-03
:::

**Ambigüedad.** ¿Qué es la lista vacía, mostrada? La cadena vacía, `""`: no hay nada que mostrar.
`number->string`, de la sección 1.3, escribe las fracciones como el intérprete, `"1/2"`.

## Ejercicio 3-4-04 — Todos y alguno {#ejercicio-3-4-04}

**Ejemplos primero.** `(todos-verdaderos? '(#t #f #t))` es `#f`; `(alguno-verdadero? '(#f #f #t))` es
`#t`; `(todas-de-largo-mayor? 3 '("mate" "cafe"))` es `#t`, porque las dos tienen cuatro letras.

**Reducir con `and` y con `or`.** `todos-verdaderos?` combina el primero con el resultado del resto
usando `and`, y `alguno-verdadero?` usando `or`. Para la vacía, el neutro de cada uno: `#t` para
`and`, porque `(and #t x)` es `x`, y `#f` para `or`. `todos-positivos?`, `algun-negativo?` y
`todas-de-largo-mayor?` tienen la misma forma, con una pregunta sobre el `car` en lugar del `car`
mismo. `cantidad-de-multiplos-de-3` es una cuenta, como `apariciones`.

::: solucion 3-4-04
:::

**Se detienen antes.** `and` deja de evaluar en cuanto encuentra un `#f`: `todos-positivos?` no
llama a la recursión cuando el primero ya no es positivo. Es el molde «buscar» de la sección 3.2,
que busca un contraejemplo; `todos-positivos?` es la misma función de 3-2-06, escrita como
reducción.

**Otras soluciones.** Si la lista no puede ser vacía, el caso base es la lista de un elemento, y la
respuesta es ese elemento:

```scheme sin-ejecutar
(define (todos-verdaderos-de-no-vacia? l)
  (if (null? (cdr l))
      (car l)
      (and (car l) (todos-verdaderos-de-no-vacia? (cdr l)))))
```

Con esa definición, el neutro no hace falta. Con la otra, el neutro es la respuesta correcta para la
vacía, y por eso la de listas que pueden ser vacías es la más útil.

## Ejercicio 3-4-05 — El de mayor precio {#ejercicio-3-4-05}

**Ejemplos primero.** De `((pan 900) (queso 4500) (yerba 3200))`, el de mayor precio es
`(queso 4500)`. De `((te 1500) (cafe 2800) (mate 2800))`, empatan dos, y va el primero,
`(cafe 2800)`.

**Desde afuera.** Antes de escribirla, la función se describe por lo que hace, no por cómo: recibe
una lista no vacía de artículos, y devuelve el que tiene el mayor precio; si varios empatan, el que
aparece primero. Esa descripción ya es el contrato, y dice tres cosas que hay que cumplir: no vacía,
el máximo, el primero en un empate.

**El molde «máximo»**, con los artículos comparados por su precio. El empate decide el `>=`: si el
primero cuesta **lo mismo** que el más caro del resto, gana el primero, porque está antes. Con `>`,
ganaría el del resto, el último de los empatados.

**La posición.** `posicion-del-maximo` se arma con dos piezas: `maximo`, como en la sección 1.8, y
`posicion`, que busca el primer lugar donde aparece un número, como en el ejemplo 1-8-posicion. Buscar
desde el principio resuelve el empate: la primera aparición es la que se encuentra.

::: solucion 3-4-05
:::

**Ambigüedad.** La posición cuenta desde 0, como `list-ref`. Con la convención de `k-esimo`, de la
sección 1.8, `(posicion-del-maximo '(4 9 2 9))` sería 2 en lugar de 1.

**Otras soluciones.** En una sola pasada, el máximo y su posición viajan juntos en un par, como en
el ejemplo 3-4-a-un-par. Cuando el máximo es el del resto, su posición se corre en uno, porque el
resto empieza un lugar más adelante:

::: solucion 3-4-05 en-una-pasada
:::

## Ejercicio 3-4-06 — Contar con condiciones {#ejercicio-3-4-06}

**Ejemplos primero.** En `((1 . 1) (2 . 3) (4 . 4))` hay dos pares con las componentes iguales.
`"sol"` aparece dos veces en `("sol" "mar" "sol")`: una cantidad par. Del diccionario, tres palabras
empiezan con `c`: `"casa"`, `"cielo"` y `"copa"`.

**Tres cuentas con la forma de `apariciones`.** Cambia la pregunta sobre el `car`:

- para los pares, `(equal? (car (car l)) (cdr (car l)))`: el primer elemento de la lista es un par;
- para la cadena, no hace falta una recursión nueva: ya se sabe contar apariciones, y la pregunta es
  si esa cuenta es par, con `even?`;
- para las palabras, una pregunta aparte, `empieza-con?`, que mira el carácter 0 de la palabra con
  `string-ref`, y la cuenta la usa como `cantidad-en-la-mesa` usa `en-la-mesa?`.

::: solucion 3-4-06
:::

**Ambigüedad.** ¿Cero apariciones es «una cantidad par de veces»? Sí: 0 es par, y
`(aparece-par-de-veces? "sol" '("mar"))` es `#t`. Si el enunciado quisiera «aparece, y una cantidad
par de veces», haría falta además `pertenece?`. `empieza-con?` supone que la palabra no es la cadena
vacía: `(string-ref "" 0)` es un error.

## Ejercicio 3-4-07 — Promedios {#ejercicio-3-4-07}

**Ejemplos primero.** El promedio de las mediciones `(72 76 81)`, las del ejercicio 3-2-14 hasta el
minuto 20, es `229/3`: un racional exacto, porque la división de dos enteros exactos no redondea. El
de `(7 x 9 8)`, sin la `x`, es 8.

**`promedio`** es el de la sección, con `suma` y `largo`. **`promedio-de-vector`** no necesita una
recursión nueva: `vector->list` convierte el vector en una lista, y la lista ya se sabe promediar.

**`promedio-de-notas`** necesita una suma y una cuenta que salteen las `x`: son `suma` y `largo`
con una cláusula más, que pregunta por la `x` y sigue con el resto sin sumar nada. Con las dos, el
promedio divide; pero primero hay que mirar la cantidad, que puede ser 0 aunque la lista no sea
vacía:

```scheme sin-ejecutar
(define (promedio-de-notas l)
  (/ (suma-de-notas l) (cantidad-de-notas l)))

(promedio-de-notas '(x x))   ; ⇒ error: división por cero
```

::: solucion 3-4-07
:::

**Inexactos.** `(promedio '(8.5 6 7))` es `7.166666666666667`: con un inexacto en la lista, la suma
es inexacta y el cociente también. Las pruebas comparan esos valores con `probar-aprox`, que acepta
una diferencia muy chica, porque dos cuentas inexactas que deberían dar lo mismo pueden diferir en
la última cifra (ejercicio 3-4-28).

**Ambigüedad.** La `x` se compara con `eq?`, que alcanza para símbolos. Una lista vacía de notas y
una lista solo de `x` dan `#f`: en las dos no queda ninguna nota.

## Ejercicio 3-4-08 — Contar vocales {#ejercicio-3-4-08}

**Ejemplos primero.** `"paradigma"` tiene cuatro vocales, `a`, `a`, `i`, `a`. `"tren"` tiene tres
consonantes y una vocal. La sigla de `("tren" "de" "las" "sierras")` es `"TDLS"`.

**Una cadena no es una lista.** La plantilla de la sección recorre listas, y una cadena se recorre
convirtiéndola: `string->list` devuelve la lista de sus caracteres. `vocales-en` cuenta las vocales
de esa lista, con `pertenece?` como pregunta, y `cantidad-de-vocales` la usa con la palabra
convertida. `vocales-de-la-lista` suma la cantidad de cada palabra.

**Consonantes.** Si una palabra solo tiene letras, las que no son vocales son consonantes: su
cantidad es el largo menos las vocales, sin otra recursión. El `let` nombra la cantidad de vocales,
que se usa dos veces.

**La sigla** reduce la lista con `string-append`, como `pegadas` del ejercicio 3-4-09, con `""`
como neutro. De cada palabra toma el carácter 0, lo pasa a mayúscula con `char-upcase` y lo
convierte en una cadena de un carácter con `string`.

::: solucion 3-4-08
:::

**Ambigüedades.** Con letras con tilde, `"río"` tendría una vocal que `vocales` no reconoce: el
enunciado las deja afuera. Un empate, como en `"mate"`, no es predominio: `>` responde `#f`.

## Ejercicio 3-4-09 — Juntar cadenas {#ejercicio-3-4-09}

**Elegir el combinador y el neutro.** La plantilla ya está escrita, y las dos preguntas son las del
molde «acumular»:

- ¿con qué operación se junta el primero con el resultado del resto? Con `string-append`, que pega
  dos cadenas;
- ¿qué se devuelve para la vacía? El neutro de `string-append`, la cadena vacía `""`: `(pegadas
  '("sol"))` es `(string-append "sol" "")`, que tiene que ser `"sol"`.

En `cadena-de-caracteres` el primero es un carácter, no una cadena, y `string-append` no lo acepta:
`(string #\s)` lo convierte en la cadena `"s"`.

::: solucion 3-4-09
:::

**Lo que Verificar no ve.** Si se usó `list->string`, que hace lo mismo: la última prueba lo
compara.

**Referencias.** `cadena-de-caracteres` apareció como pieza en el ejercicio 3-3-19, el texto del
editor. Aquí se la ve como lo que es: una reducción.

## Ejercicio 3-4-10 — Un tren {#ejercicio-3-4-10}

**Ejemplos primero.** El tren mixto tiene 5 vagones, pesa 334 toneladas, lleva pasajeros, y sus
vagones de carga son `((carga 80) (carga 52))`.

**Cuatro moldes con un mismo dato.** `cantidad-de-vagones` es `largo`; `peso-total` es una suma,
con el peso de cada vagón leído por el selector `peso`; `lleva-pasajeros?` es el molde «buscar» de
la sección 3.2; y `vagones-de-carga` devuelve una lista, no un número: el `cons` reconstruye la
lista con los vagones que cumplen, y saltea los otros.

::: solucion 3-4-10
:::

**Referencias.** `vagones-de-carga` es el molde «filtrar», de la sección 3.5. Los selectores `tipo`
y `peso` hacen que ninguna función tenga que saber que un vagón es una lista: es la regla de 3.1,
que lee las pelotas con `pelota-x` y nunca con `car`.

## Ejercicio 3-4-11 — Un examen y unos triángulos {#ejercicio-3-4-11}

**Ejemplos primero.** El examen de Paradigmas tiene cinco ejercicios, de 15, 25, 10, 30 y 20
puntos: la nota máxima es 100. El promedio general de `((ana 8 6) (beto 7 9))` es 30 dividido por 4
notas, `15/2`. Los triángulos `(4 3)` y `(5 2)` tienen áreas 6 y 5: el área total es 11.

**Tres sumas.** Las tres son el molde «acumular», con un dato distinto en cada elemento:

- la nota máxima suma el puntaje de cada ejercicio, el segundo elemento de cada lista;
- el promedio general suma las dos notas de cada alumno, y divide por el doble de la cantidad de
  alumnos: cada uno tiene dos notas;
- el área total suma el área de cada triángulo, con `area` como función aparte.

::: solucion 3-4-11
:::

**Ambigüedad.** «El promedio de los alumnos» también podría ser la lista de los promedios de cada
uno: eso no es una reducción, sino una transformación, de la sección 3.5. Con dos notas por alumno,
el promedio de todas las notas es igual al promedio de los promedios.

## Ejercicio 3-4-12 — La última versión {#ejercicio-3-4-12}

**Ejemplos primero.** Del editor hay tres versiones: 2.1, 3.0 y 2.7. La última es la 3.0, y la
función devuelve `(3 0)`. Del navegador, la 10.0 es posterior a la 9.12, porque se compara el número
mayor primero. De la planilla no hay ninguna: `#f`.

**Comparar versiones.** `posterior?` es la comparación de dos números de dos partes: el mayor decide,
y si empatan, decide el menor. Es el orden de las palabras en un diccionario, que el ejercicio
3-6-28 llama orden lexicográfico.

**Los casos de `ultima-version`.** Tres: la base vacía no tiene ninguna versión, `#f`; un hecho de
otro programa no cuenta, y se sigue con el resto; un hecho del programa compite con la mejor versión
del resto. En ese último caso hay que cuidar que el resto puede no tener ninguna, y entonces gana la
de este hecho:

```scheme sin-ejecutar
(if (posterior? version del-resto) version del-resto)

(ultima-version 'compilador hechos)   ; ⇒ error: car de #f
```

::: solucion 3-4-12
:::

**El puente con Prolog.** En Prolog, la misma base se escribe como hechos, `version(editor, 2, 1).`,
y la pregunta se hace sobre ellos. En Scheme, los hechos son una lista, y la pregunta es una función
que la recorre.

## Ejercicio 3-4-13 — Suma en posiciones pares {#ejercicio-3-4-13}

**Ejemplos primero.** En `(5 1 7 2 9)`, las posiciones 0, 2 y 4 tienen 5, 7 y 9: la suma es 21.

**De a dos.** El primero se suma, el segundo se saltea, y se sigue con lo que queda después de los
dos, `(cdr (cdr l))`. Una lista de un elemento no tiene segundo: `(cdr (cdr '(9)))` sería
`(cdr '())`, un error, y por eso tiene su propio caso.

::: solucion 3-4-13
:::

**Otras soluciones.** Con dos funciones que se llaman entre ellas, como en el ejercicio 3-2-22: la de
las posiciones pares suma su primero y le pasa el resto a la de las impares, que no suma nada y se lo
devuelve.

::: solucion 3-4-13 dos-funciones
:::

O con un argumento que dice si el elemento actual se suma o no, y que se alterna en cada llamada:

::: solucion 3-4-13 con-indicador
:::

## Ejercicio 3-4-14 — Sumar los pares {#ejercicio-3-4-14}

**Ejemplos primero.** De `(3 8 5 2 10)`, los pares son 8, 2 y 10: la suma es 20.

**Una suma con una pregunta.** Es `cantidad-de-pares` de la sección, que sumaba 1 por cada par, con
el par mismo en lugar del 1: tres casos, la vacía, un primero par y un primero impar.

::: solucion 3-4-14
:::

**Otras soluciones.** Siempre sumar, y que un impar sume 0, el neutro:

::: solucion 3-4-14 sumando-cero
:::

**Referencias.** El capítulo 5 escribe esta suma con dos funciones generales: primero se filtran los
pares, y después se suman. Así se recorre la lista dos veces; esta versión lo hace en una.

## Ejercicio 3-4-15 — Combinación lineal {#ejercicio-3-4-15}

**Ejemplos primero.** Con los coeficientes `(5 17 3)` y los valores `(10 1 2)`: 5 por 10 más 17 por 1
más 3 por 2, que es 73.

**Dos listas que bajan juntas.** Como en `intercalada`, de la sección 3.3, la llamada recursiva
recibe los dos restos. Lo demás es una suma: el primer término es el producto de los dos primeros, y
la vacía da 0.

::: solucion 3-4-15
:::

**Ambigüedad.** La función pregunta solo por `coeficientes`: si las listas no tienen el mismo largo,
la más corta en `valores` da un error, `car` de la vacía, y la más corta en `coeficientes` deja sin
usar los valores que sobran. La precondición dice que tienen el mismo largo.

## Ejercicio 3-4-16 — Coincidencias hasta el desacuerdo {#ejercicio-3-4-16}

**Ejemplos primero.** `(do re mi fa)` y `(do re sol fa)` coinciden en `do` y en `re`, y en la tercera
posición no: 2. La cuarta también coincide, pero después del desacuerdo no cuenta.

**Una cuenta que se corta.** Tres casos: si una de las dos se terminó, no hay más posiciones, 0; si
los dos primeros son iguales, 1 más las coincidencias de los restos; si no, la cuenta termina ahí, y
el 0 corta la recursión. Es la diferencia con `apariciones`, que seguía mirando después de un
elemento que no contaba.

::: solucion 3-4-16
:::

## Ejercicio 3-4-17 — Restar de un lado y del otro {#ejercicio-3-4-17}

**Ejemplos primero.** La resta sucesiva de `(20 5 3 2)` es 20 menos 5, 15; menos 3, 12; menos 2,
10. La reducción desde la derecha es `(- 20 (- 5 (- 3 (- 2 0))))`: 2, después 1, después 4,
después 16.

**La tabla, antes de escribirla.** La reducción desde la derecha da lo mismo que sumar las
diferencias de a dos, `(+ (- 20 5) (- 3 2))`: al desarmar los paréntesis, cada `-` de adentro
cambia el signo de todo lo que tiene a su derecha, y los signos se alternan: `20 - 5 + 3 - 2`.

::: solucion 3-4-17
:::

**Dos reducciones distintas.** La resta no es asociativa: `(- (- 20 5) 3)` no es `(- 20 (- 5 3))`.
Por eso el lado desde el que se reduce cambia el resultado, cosa que no pasa con la suma.

- **Desde la derecha** es la plantilla de siempre: el primero menos la reducción del resto, con 0
  para la vacía. `(- x 0)` es `x`: el 0 es neutro de `-` del lado derecho.
- **Desde la izquierda** la primera resta es la de los dos primeros, y la plantilla no la puede
  hacer: lo que se recorre es el resto, pero el resultado parcial está **adelante**. El auxiliar
  `restado` lleva ese resultado parcial como argumento, y le resta los números de la lista de a
  uno. La lista no puede ser vacía: el primer parcial es su primer número. La sección 3.7 llama a
  ese argumento un acumulador.

**Otras soluciones.** Restar 5, después 3, después 2 es restar su suma, 10, de una vez:

::: solucion 3-4-17 con-suma
:::

## Ejercicio 3-4-18 — Una serie de precios {#ejercicio-3-4-18}

**Ejemplos primero.** Con los precios `(102 98 105 110 107)`: la tendencia es 107 menos 102, 5; el
promedio es `522/5`; el máximo, 110. Con los mínimos `(98 95 101)` y los máximos `(104 99 112)`,
los rangos de cada día son 6, 4 y 11: el mayor es 11.

**Cuatro funciones, tres moldes.** `tendencia` no recorre nada propio: usa `ultimo`, de la sección
3.2, y `car`. `promedio` es el de la sección. `maximo` es el molde «máximo». `mayor-rango` recorre
dos listas a la vez, como la combinación lineal del ejercicio 3-4-15, pero las dos son no vacías: el
caso base es el último día, y su rango es la respuesta.

::: solucion 3-4-18
:::

**¿Recursivo o iterativo?** El curso de origen pregunta si el promedio genera un proceso recursivo o
iterativo. `suma` deja una suma pendiente por cada precio: es recursivo. La sección 3.7 enseña a
distinguirlos y a escribir la versión iterativa.

## Ejercicio 3-4-19 — Las de mayor largo {#ejercicio-3-4-19}

**Ejemplos primero.** De `("ombu" "jacaranda" "tala")`, la más larga es `"jacaranda"`, con 9 letras,
y el par es `("jacaranda" . 9)`. De `("pino" "ceibo" "tala" "sauce")` empatan dos de 5: la primera es
`"ceibo"`, y todas son `("ceibo" "sauce")`.

**`la-de-mayor-largo`.** El molde «máximo», con el par como valor: cada cadena se convierte en el par
de ella y su largo, y se comparan los `cdr`. El `>=` deja la primera en un empate, como en el
ejercicio 3-4-05.

**`las-de-mayor-largo`.** Con la primera, el mayor largo ya se conoce: es el `cdr` del par. Falta
quedarse con las cadenas que tienen ese largo, con `las-de-largo`, otro filtro de la sección 3.5.

::: solucion 3-4-19
:::

**Otras soluciones.** En una sola pasada, comparando la primera con las más largas del resto. Hay tres
casos: si la primera es más larga, queda sola; si empata, se agrega adelante; si es más corta, no
entra:

::: solucion 3-4-19 en-una-pasada
:::

## Ejercicio 3-4-20 — Póker {#ejercicio-3-4-20}

**Ejemplos primero.** La primera mano tiene tres corazones, y sus valores, 4, 5, 6, 7 y 8, son una
escalera. La segunda tiene cuatro diamantes, y no es escalera: después del 2 viene el 9.

**El palo** es el `cdr` de la carta, y la cuenta de un palo tiene la forma de `apariciones`, con la
pregunta sobre el palo de cada carta.

**La escalera compara de a dos.** Cada carta tiene que valer uno menos que la siguiente. La
recursión mira las dos primeras y sigue con el resto **desde la segunda**, `(cdr mano)`, no desde la
tercera: la segunda tiene que compararse también con la tercera. La mano termina de mirarse cuando
queda una sola carta, que no tiene siguiente.

::: solucion 3-4-20
:::

**Ambigüedad.** En el póker de verdad, una escalera no depende del orden de las cartas en la mano, y
el as puede ir antes del 2 o después del rey. El enunciado mira solo el orden dado; con las cartas
desordenadas, habría que ordenarlas primero, un tema de la sección 3.6.

## Ejercicio 3-4-21 — Un texto como cadena {#ejercicio-3-4-21}

**Ejemplos primero.** `(linea '("cruza" "una" "canoa"))` es `"cruza una canoa"`: dos espacios para
tres palabras. El poema de tres líneas lleva dos saltos de línea, uno entre cada dos.

**Separadores entre, no después.** Es el mismo problema de `mostrada`, en el ejercicio 3-4-03: la
lista de un elemento necesita su caso, para no dejar un espacio al final. `texto` repite la forma un
nivel más arriba, con `salto` en lugar de `" "`, y llama a `linea` para cada línea.

::: solucion 3-4-21
:::

**El salto de línea.** El informe R5RS solo define dos escapes dentro de una cadena, `\"` y `\\`
(sección 6.3.5). El carácter del salto de línea sí tiene nombre, `#\newline`, y `(string #\newline)`
arma la cadena que lo contiene. El intérprete la escribe `"\n"`, como R7RS, que agregó ese escape.

## Ejercicio 3-4-22 — Como wc {#ejercicio-3-4-22}

**Ejemplos primero.** `"baja lento el río"` tiene 17 caracteres y 4 palabras; `"cruza una canoa"`,
15 caracteres y 3 palabras. Con un salto al final de cada una, el texto de las dos tiene 34
caracteres, 7 palabras y 2 líneas.

**Contar palabras.** Una palabra empieza en un carácter que no es un espacio, y sigue hasta el
próximo espacio. `palabras-de` recorre los caracteres: un espacio se saltea; cualquier otro empieza
una palabra, que cuenta 1, y la cuenta sigue **después** de esa palabra. `sin-la-palabra` es la que
la saltea: descarta caracteres hasta el primer espacio. Contar cada carácter que no es espacio daría
letras, no palabras.

**Las tres cuentas.** Los caracteres son la suma de los largos más un salto por línea; las palabras,
la suma de las palabras de cada línea; las líneas, el largo de la lista.

::: solucion 3-4-22
:::

**Ambigüedad.** El programa `wc` cuenta bytes con `-c` y caracteres con `-m`: `"río"` tiene 3
caracteres, pero 4 bytes en UTF-8. `string-length` cuenta caracteres. Y un salto al final de la
última línea es lo que tiene un archivo bien terminado.

## Ejercicio 3-4-23 — Sumar hasta un corte {#ejercicio-3-4-23}

**Ejemplos primero.** En `(4 6 2 0 5 8)`, el corte es el 0: la suma es 4 más 6 más 2, 12. El 5 y el 8
quedan después del corte.

**Un caso base en el medio.** La recursión termina por dos razones: porque la lista se acabó, o
porque el primero no es positivo. En los dos casos no hay nada más que sumar, y la respuesta es 0,
el neutro. La segunda cláusula corta la recursión antes del final, como en el ejercicio 3-4-16.

::: solucion 3-4-23
:::

## Ejercicio 3-4-24 — El centroide {#ejercicio-3-4-24}

**Ejemplos primero.** Los puntos `(0 0)`, `(4 0)` y `(2 6)` suman `(6 6)`, y su centroide es
`(2 2)`: cada coordenada dividida por 3.

**Sumar puntos.** Es una suma con un punto como valor, en lugar de un número: el neutro es
`(0 0)`, y cada punto se suma coordenada por coordenada con la suma del resto, que se nombra con
`let` porque se usa dos veces.

**El centroide** divide cada coordenada de la suma por la cantidad de puntos. El `let` nombra la suma,
que se calcula una vez y se usa para las dos coordenadas.

::: solucion 3-4-24
:::

**Exactos e inexactos.** Con coordenadas enteras, el centroide puede ser un racional, `(1/3 1/3)`.
Con inexactos, el resultado es inexacto, y las pruebas lo comparan coordenada por coordenada con
`probar-aprox`.

## Ejercicio 3-4-25 — El trineo {#ejercicio-3-4-25}

**Ejemplos primero.** El trineo del sur soporta 40, y sus perros corren a 32, 45 y 38: va a 32, la
velocidad del más lento. Con un tope de 25, va a 25.

**Un caso base que no es un neutro.** La velocidad máxima es un mínimo, y el mínimo no tiene neutro.
Pero aquí hay un valor que hace ese papel: el tope del trineo. `menor-velocidad` recibe ese valor y
la lista de perros; para la lista vacía, devuelve el tope, y para un perro, el menor entre su
velocidad y el resultado del resto. Así la lista de perros puede ser vacía.

::: solucion 3-4-25
:::

## Ejercicio 3-4-26 — Espacio libre {#ejercicio-3-4-26}

**Ejemplos primero.** En el depósito, los contenedores tienen 0, 8, 14 y 0 metros libres: 22 en
total, y dos llenos.

**Una pregunta aparte.** `libre` calcula el espacio de un contenedor, y las dos funciones de la lista
la usan: una suma, y una cuenta de los que tienen 0 libre.

::: solucion 3-4-26
:::

## Ejercicio 3-4-27 — Un número en binario {#ejercicio-3-4-27}

**Ejemplos primero.** `(1 0 1 1)` es 1 + 0·2 + 1·4 + 1·8 = 13.

**El diseño en cuatro pasos**, con `(1 0 1 1)`:

1. El resultado esperado es 13.
2. La lista es el bit 1 delante de `(0 1 1)`.
3. El resto, `(0 1 1)`, vale 6, y se acepta como dado.
4. Los bits del resto valen el doble de lo que valdrían solos, porque están un lugar más arriba: 1
   más 2 por 6 es 13.

::: solucion 3-4-27
:::

**Referencias.** La lista vacía vale 0, y por eso los ceros al final de la lista no cambian nada.
El ejercicio 3-6-23 hace la conversión inversa, de un número a sus bits, y el 3-7-13 lee los bits
desde el más significativo, con el método de Horner. El ejercicio 3-4-32 usa la misma idea en base
10.

## Ejercicio 3-4-28 — El orden de una suma inexacta {#ejercicio-3-4-28}

**Cómo se responde.** Con exactos, cada suma da el valor verdadero, y el orden no importa. Con
inexactos, cada suma redondea al inexacto más cercano, y el error de una suma pasa a la siguiente:
qué números se juntan primero cambia qué se redondea.

::: solucion 3-4-28
:::

**El 1e16.** Un inexacto tiene unas dieciséis cifras significativas. 1e16 tiene diecisiete, así que
1e16 más 1 no se puede escribir, y redondea a 1e16: el 1 se pierde. Sumado primero a otro número
chico, en cambio, se habría conservado. Por eso conviene sumar los números chicos primero, y por eso
los resultados inexactos se comparan con una tolerancia, como `probar-aprox`, y no con `=`.

## Ejercicio 3-4-29 — Recorridos de una tortuga {#ejercicio-3-4-29}

**Ejemplos primero.** La tortuga del paseo avanza 5 al norte, hasta `(0 5)`; gira a la derecha y
mira al este; avanza 3, hasta `(3 5)`; gira otra vez y mira al sur; avanza 1, hasta `(3 4)`. En total
avanzó 9.

**El largo** es una suma con una pregunta, como `suma-de-pares`: un paso `avanza` suma su número, y
un giro no suma nada.

**La posición** no se puede armar a la vuelta de la recursión: lo que hace un paso depende de dónde
quedó la tortuga y de hacia dónde mira **después** de los pasos anteriores, y la plantilla procesa el
resto antes de usar el primero. `destino` lleva entonces el estado de la tortuga, su punto y su
dirección, como argumentos: cada paso calcula el estado nuevo y se lo pasa a la llamada con el resto.
Con el recorrido vacío, el estado que llegó es la respuesta.

::: solucion 3-4-29
:::

**Referencias.** Llevar el estado en los argumentos es la idea de la sección 3.7, el acumulador, y la
de la semilla de `aleatorio`, que pasa de mano en mano. El ejercicio 3-6-15 repite un recorrido k
veces.

## Ejercicio 3-4-30 — Vectores y matrices {#ejercicio-3-4-30}

**Ejemplos primero.** El producto escalar de `#(1 2 3)` y `#(4 5 6)` es 4 + 10 + 18, 32. El tablero
tiene las columnas `(3 9 5)`, `(8 4 6)` y `(1 7 2)`; sus mínimos son 3, 4 y 1, y el mayor de ellos es
4.

**Pasar a listas.** Las reducciones de la sección son sobre listas, y `vector->list` convierte un
vector en la lista de sus elementos. El producto escalar es la combinación lineal del ejercicio
3-4-15 con los dos vectores convertidos. El máximo de la matriz es el máximo de los máximos de cada
fila.

**Las columnas** no están guardadas: hay que armarlas. La columna `j` es la lista del elemento `j` de
cada fila, con `vector-ref`. `minimos-desde` recorre las columnas con un número que sube, de 0 hasta
el largo de una fila, como los números que bajaban en la sección 3.2.

**`matriz?`** es un «todos»: todas las filas son vectores, del largo de la primera, y con números.
`and` se detiene en la primera pregunta que falla, y así `vector-length` no se aplica nunca a algo
que no es un vector.

::: solucion 3-4-30
:::

**Lo que no se usa.** `vector-map` y `build-vector` no son de R5RS, y `vector-fill!` cambia el
vector: ninguno entra en la Parte I.

## Ejercicio 3-4-31 — Piedra, papel o tijera, entre tres {#ejercicio-3-4-31}

**Ejemplos primero.** En la primera ronda, Ana juega piedra contra la tijera de la computadora y gana;
Beto juega papel y pierde. Al final de las cuatro rondas, Ana suma 2 y Beto −1: el par es
`(2 . -1)`.

**`resultado`** tiene tres casos, y `le-gana?` responde dos: si `a` le gana a `b`, 1; si `b` le gana
a `a`, −1; si ninguna le gana a la otra, son iguales, 0.

**`puntajes`** es el par de dos sumas, como `sumas-pares-e-impares` de la sección. Cada ronda aporta
un resultado a cada lado: el de Ana contra la computadora y el de Beto contra la computadora.

::: solucion 3-4-31
:::

**Sin azar.** En el juego de origen, la computadora elige al azar. Aquí sus jugadas vienen en la
lista, y la función es pura. Para que la computadora elija, se usa `aleatorio` con una semilla, como
en la sección 3.7.

## Ejercicio 3-4-32 — Enteros grandes como listas de cifras {#ejercicio-3-4-32}

**Ejemplos primero.** 99 más 3 es 102: `(9 9)` más `(3)` es `(2 0 1)`. 12 por 12 es 144:
`(2 1)` por `(2 1)` es `(4 4 1)`.

**La suma, como en la escuela.** Se suman las cifras de la misma posición, más lo que se lleva. La
cifra del resultado es el resto de dividir por 10, y lo que se lleva, el cociente. Como las cifras
están de la menos significativa a la más, la primera posición es la de las unidades, y la recursión
va en el orden en que se hace la cuenta.

- El acarreo cambia de una posición a la siguiente: va como argumento de `suma-con-acarreo`.
- Las dos listas pueden tener distinto largo: `primera-o-cero` y `resto-o-vacia` tratan una lista
  que se terminó como si tuviera ceros.
- Cuando las dos se terminan, queda el acarreo: si es 1, es una cifra más.

**La multiplicación** se arma con la suma. Por una cifra, es una suma de la misma forma, con un
acarreo que puede llegar a 8. Por un número, `a` por `(c . resto)` es `a` por `c`, más 10 veces `a`
por `resto`; multiplicar por 10 corre las cifras un lugar, con un 0 adelante.

**El cero.** La última cifra de la lista nunca es 0, y el cero es la lista vacía. Hay que cuidarlo en
dos lugares: `por-cifra` con 0 devuelve `'()`, y `por-diez` del cero sigue siendo `'()`. Sin ese
cuidado, `(producto-grande '(2 1) '())` daría bien, pero `(por-cifra '(7 3) 0)` daría `(0 0)`, que es
el cero escrito de otra manera.

::: solucion 3-4-32
:::

**Cuánto cuesta.** Sumar dos números de n cifras hace n pasos; multiplicarlos, n sumas de hasta 2n
cifras. El ejercicio 3-10-02 clasifica el orden de crecimiento de esos pasos. Los enteros de Scheme
ya son de tamaño arbitrario, y por eso las pruebas pueden comparar con `*`: este ejercicio muestra
cómo se hace adentro.
