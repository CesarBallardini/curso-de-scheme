---
prev:
  text: "3.5 Transformar y filtrar elemento a elemento"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-5
next:
  text: "3.7 Recursión de cola y acumuladores"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-7
---

# 3.6 Generar, comparar y ordenar

Hasta aquí, cada función de este capítulo recibe una lista y la recorre: la reduce, la transforma o
la filtra. Esta sección empieza por el camino inverso, **generar** una lista a partir de números:
los enteros de un intervalo, n copias de un dato. Después se detiene en una pregunta que todas las
funciones anteriores hacen sin pensarla, «¿son iguales?», y en las cuatro respuestas que da Scheme.
Al final, comparar elementos lleva a **ordenar** una lista: por inserción y por mezcla.

## Generar una lista desde un número

La sección 3.1 comparó las listas con los naturales: el 0 es como la lista vacía, y el sucesor,
como un `cons` sin carga. La sección 1.8 y el ejercicio 2-5-10 ya aprovecharon el paralelo con la
cuenta regresiva, una lista armada desde un número. Aquí la idea se generaliza:

::: ejemplo 3-6-intervalo los enteros de un intervalo
<small>Fuentes: L99-P22 (Ninety-Nine Lisp Problems, reescrito), ML-3-ej5, ML-3.58, ML-3.62,
CA-ej-integers-from-to, L5-ej12, C311-a1-1, CS2500-S23-Lab6-5, CS017-F17-HW5-2,
DP-ej-adivinar.</small>
:::

- **Desde la lista escrita a mano.** `(1 2 3)` es `(cons 1 (cons 2 (cons 3 '())))`. Su primer
  elemento es 1, y su resto, `(2 3)`, es **la lista de 2 a 3**: el mismo problema, con el
  comienzo corrido en uno. Esa observación es la definición: el intervalo de `m` a `n` es `m`
  delante del intervalo de `m + 1` a `n`.
- **El caso base.** Si `m` es mayor que `n`, no hay ningún entero entre los dos, y el intervalo es
  la vacía. `(intervalo 5 1)` vale `()`, y `(intervalo 4 4)`, `(4)`.
- **La recursión no va sobre una lista.** Va sobre `m`, que sube de a uno; lo que se achica es la
  distancia entre `m` y `n`, y por eso termina. Las llamadas **construyen** la lista en lugar de
  recorrerla: cada una agrega un `cons`.
- **La traza.** Los cuatro renglones del archivo valen lo mismo, `(3 4 5)`:

  ```text
  (intervalo 3 5)
  = (cons 3 (intervalo 4 5))
  = (cons 3 (cons 4 (intervalo 5 5)))
  = (cons 3 (cons 4 (cons 5 (intervalo 6 5))))
  = (cons 3 (cons 4 (cons 5 '())))
  ```

  Es la misma forma que la lista escrita a mano, con las llamadas en lugar de los números.
- **Con la plantilla de los naturales.** `cuenta-hasta-cero` pregunta si `n` es 0, y si no, pone
  `n` delante de la cuenta desde `n - 1`: la plantilla de la sección 2.5 con `cons` como
  combinación. `consecutivos-desde` recibe el primer número y **cuántos**: la recursión va sobre
  la cantidad que falta, y da los mismos enteros que `intervalo`.
- **Una pregunta de diseño.** Si `m` es mayor que `n`, ¿el intervalo es vacío, o va hacia abajo?
  Las dos lecturas son razonables. `intervalo` elige la vacía, y por eso un intervalo
  «al revés» no hace daño en una búsqueda; `intervalo-en-cualquier-sentido` elige bajar, y nunca
  devuelve la vacía. Lo importante es que el contrato diga cuál.

Para probar una variante: escribir `impares-hasta`, los impares de 1 a `n`, con un salto de dos en
lugar de uno; predecir `(length (intervalo -3 3))`. El ejercicio 3-5-50 filtraba los enteros de una
lista que están entre dos cotas; con `intervalo`, esa lista se puede generar.

### n copias de un dato

El ★ 3-5-03 escribió `copias`, la lista de `n` copias de un dato, para decodificar. Vista desde
esta sección, es otra generación desde un número:

::: ejemplo 3-6-repetida n copias, y qué pasa si n no es natural
<small>Fuentes: TSPL-2.8.3, HtDP2e-ej-149, CS2500-S23-Lab6-6, HtDP2e-ej-152,
DP-ej-diferencia-de-listas.</small>
:::

- **La plantilla de los naturales.** Para 0, la vacía; para `n` mayor que 0, `x` delante de
  `n - 1` copias. La recursión va sobre `n`, y `x` pasa sin cambios. El dato puede ser cualquier
  cosa, también una lista: `(copias '(1 2) 2)` es una lista de dos listas.
- **Otra combinación.** `cadena-repetida` tiene la misma forma con `string-append` en lugar de
  `cons` y `""` en lugar de `'()`: la cadena vacía es el neutro de `string-append`.
- **Copias de copias.** `cuadricula` no recorre nada: pide `filas` copias de una fila, que a su
  vez es `columnas` copias de `x`.

El contrato de `copias` dice que `n` es natural. ¿Qué pasa si no lo es?

::: actividad Un argumento fuera del contrato
Predecir qué hace `(copias 'eco -1)`. Ejecutar el bloque, y si no termina, apretar **Detener**.

```scheme
(define (copias x n)
  (if (= n 0)
      '()
      (cons x (copias x (- n 1)))))

(copias 'eco -1)
```

Después, cambiar `(= n 0)` por `(<= n 0)`, ejecutar de nuevo, y probar también con `2.5`.
:::

Con `-1`, la llamada siguiente recibe `-2`, después `-3`, y `n` se aleja del 0 en lugar de
acercarse: la pregunta `(= n 0)` no se cumple nunca, y la recursión no termina. Con `2.5` pasa lo
mismo, porque `n` salta del `0.5` al `-0.5` sin pasar por el 0. La versión del archivo,
`copias-o-vacia`, pregunta `(<= n 0)` y termina con cualquier número: un negativo da la vacía, y
`2.5` da tres copias. Como dijo la sección 2.8, una función puede confiar en su precondición, como
`copias`, o responder algo razonable a los argumentos que no la cumplen, como `copias-o-vacia`. Lo
que no puede es callarlo: si no se protege, el contrato tiene que decir «natural».

Para probar una variante: escribir `copias-intercaladas`, que alterna dos datos `n` veces, como
`(a b a b)` para `n` igual a 2; predecir `(cuadricula 3 0 'o)`.

### Buscar entre los naturales

Generar también sirve para buscar: se prueban los candidatos 2, 3, 4, … hasta encontrar uno que
cumple. El segundo ★ de la sección trata de una conjetura que todavía no se demostró:

::: ejercicio 3-6-02 La conjetura de Goldbach
★ **(2)** La conjetura de Goldbach dice que todo par mayor que 2 es la suma de dos primos. Escribir
`goldbach`, que para un par `n` mayor que 2 devuelve la lista `(p q)` de dos primos que suman `n`,
con el menor `p` posible: `(goldbach 28)` vale `(5 23)`. `primo?`, del ejercicio 2-5-02, ya está
escrita.

<small>Fuente: L99-P40 (Ninety-Nine Lisp Problems, reescrito).</small>
:::

[Solución del ejercicio 3-6-02](./soluciones-3-6.md#ejercicio-3-6-02)

## Comparar: cuatro igualdades

Las funciones de las secciones anteriores comparan con `equal?`: `pertenece?`, `sin-primero`,
`apariciones`. La sección 3.1 avisó que `eq?` no sirve para números, y la 1.6 mostró que `memv` y
`assv` no encuentran cadenas en el sitio. Scheme tiene cuatro igualdades, y cada una responde una
pregunta distinta:

| Igualdad | Pregunta | Recibe |
|---|---|---|
| `=` | ¿valen lo mismo? | solo números |
| `eqv?` | ¿son el mismo objeto? Con números y caracteres: ¿el mismo número, con la misma exactitud, o el mismo carácter? | cualquier valor |
| `eq?` | ¿son el mismo objeto? Con números y caracteres, el informe no dice qué responde | cualquier valor |
| `equal?` | ¿tienen el mismo contenido? Recorre listas y cadenas | cualquier valor |

::: ejemplo 3-6-igualdades eq?, eqv?, equal? y =
<small>Fuentes: TSPL-2.7-ej6, TLS-eqan?, TLS-5.66-5.76, MIC-ej-comparar-cadenas.</small>
:::

- **Símbolos y booleanos.** Un símbolo es único: dos apariciones de `'mate` son el mismo objeto.
  Por eso `eq?`, `eqv?` y `equal?` responden lo mismo.
- **Números.** `=` mira el valor, y `(= 2 2.0)` es `#t`. `eqv?` mira también la exactitud:
  `(eqv? 2 2.0)` es `#f`, porque uno es exacto y el otro no. `equal?`, con números, responde
  como `eqv?`. `3/4` y `6/8` son el mismo racional, y son `eqv?`.
- **Cadenas.** `equal?` y `string=?` comparan carácter por carácter, y distinguen la `m` de la
  `M`.
- **Pares.** `a` y `b` se construyen por separado con `list`, y aunque tengan los mismos
  elementos son dos cadenas de cajas distintas. `c`, en cambio, es otro nombre para la cadena de
  `a`:

  ```dot cajas
  digraph {
    { rank=same; a1 a2 }
    { rank=same; b1 b2 }
    na [shape=plaintext, label="a"]
    nc [shape=plaintext, label="c"]
    nb [shape=plaintext, label="b"]
    a1 [label="<car> 1|<cdr> "]
    a2 [label="<car> 2|<cdr> ⏚"]
    b1 [label="<car> 1|<cdr> "]
    b2 [label="<car> 2|<cdr> ⏚"]
    na -> a1 [dir=forward]
    nc -> a1 [dir=forward]
    nb -> b1 [dir=forward]
    a1:cdr:c -> a2
    b1:cdr:c -> b2
  }
  ```

  `(eq? a c)` pregunta si las dos flechas llegan a la misma caja: `#t`. `(eq? a b)` y
  `(eqv? a b)` dan `#f`, porque las flechas llegan a cajas distintas. `(equal? a b)` recorre las
  dos cadenas y compara los elementos: `#t`. La lista vacía es una sola, y `(eqv? '() '())` es
  `#t`.
- **La igualdad de dos átomos de *The Little Schemer*.** `atomos-iguales?` usa `=` si los dos son
  números y `eq?` si ninguno lo es. En R5RS, `eqv?` hace casi lo mismo, con una diferencia que el
  archivo muestra: `(atomos-iguales? 2 2.0)` es `#t` y `(eqv? 2 2.0)` es `#f`.
- **Por qué `pertenece?` usa `equal?`.** *The Little Schemer* escribe primero sus funciones con
  `eq?` y después las cambia por una igualdad general. `pertenece-con-eq?` encuentra `'te`, pero no
  encuentra `(list 1 2)` en `puntos`, porque busca **esa caja** y no una con el mismo contenido.
  Con `equal?`, `pertenece?` la encuentra. Las funciones de este capítulo comparan con `equal?`
  para servir con cualquier dato; `sin-primero` y `apariciones` también.

Lo que el informe R5RS deja sin especificar no se usa en el curso como pregunta: `eq?` entre
números o entre caracteres, `eqv?` entre dos cadenas o dos listas escritas literalmente en el
programa (un intérprete puede guardarlas en la misma caja, y otro no), y `eqv?` entre dos `lambda`
que hacen lo mismo. La sección 1.6 mostró uno de esos casos: `(memv "mate" '("te" "mate" "cafe"))` da
`("mate" "cafe")` en Racket y `#f` en el sitio, y las dos respuestas respetan el informe.

Para probar una variante: predecir `(equal? (list 1 2) (cons 1 (cons 2 '())))` y
`(eq? (cdr a) (cdr c))`; cambiar `equal?` por `eqv?` en `pertenece?` y buscar una lista.

::: predecir 3-6-01 Cuatro igualdades
★ **(2)** Predecir el valor de cada expresión; algunas respuestas son `error`. Después, elegir la
igualdad que conviene para cada pregunta.

<small>Fuentes: UCO-P2-E2, DP-5.2-10.</small>
:::

[Solución del ejercicio 3-6-01](./soluciones-3-6.md#ejercicio-3-6-01)

::: haskell
En Haskell, `==` compara por contenido, como `equal?`, y solo acepta dos valores del mismo tipo:
`(2 :: Int) == (2.0 :: Double)` ni siquiera compila. Escrita con los literales solos, `2 == 2.0`
compila y vale `True`, porque Haskell lee los dos literales con el mismo tipo. No hay una igualdad
de identidad como `eq?`. Los intervalos tienen notación propia, y `replicate` es `copias`:

```haskell
[1 .. 5]          -- [1, 2, 3, 4, 5]
[5, 4 .. 1]       -- [5, 4, 3, 2, 1]: hacia abajo, se da el segundo
replicate 3 'a'   -- "aaa"
compare 3 7       -- LT: el comparador de tres vías, con LT, EQ y GT
```

`compare` es el comparador de tres vías: no responde sí o no, sino menor, igual o mayor. El
ejercicio 3-6-28 escribe uno para palabras.
:::

## Ordenar

Comparar dos números con `<=` alcanza para ordenar una lista. Hay muchas maneras de hacerlo, y esta
sección muestra dos, que salen de la plantilla de las listas de dos maneras distintas.

### Por inserción

La primera pieza resuelve un problema más chico: poner un número en su lugar en una lista **que ya
está ordenada**.

::: ejemplo 3-6-insercion insertar en orden y ordenar por inserción
<small>Fuentes: HtDP2e-mp-11.3, UA-P04-E2bc, MIC-ej-insercion-y-orden.</small>
:::

`insertado-en-orden` se diseña con los cuatro pasos:

1. **Un ejemplo.** `(insertado-en-orden 5 '(1 3 7 9))` vale `(1 3 5 7 9)`.
2. **Cabeza y cola.** La lista es 1 delante de `(3 7 9)`.
3. **El resultado sobre la cola.** `(insertado-en-orden 5 '(3 7 9))` vale `(3 5 7 9)`.
4. **Cómo combinar.** 5 no va antes que 1, así que 1 queda primero, delante del resultado del
   resto. Si `x` no fuera mayor que el primero, como 0 con `(1 3)`, iría delante de toda la
   lista, sin recursión: `(cons x l)`. Y en la vacía, `x` queda solo.

Con `insertado-en-orden` escrita, ordenar una lista es otra vez el diseño en cuatro pasos. Para
`(7 2 9 4 2)`, el resto ordenado es `(2 2 4 9)`, y falta poner el 7 en su lugar: eso es justo lo
que hace `insertado-en-orden`. La función auxiliar salió del paso 4 de la otra. La traza del
archivo empieza por la llamada más profunda, la del resto más corto, y sube hacia la primera:

| Llamada | Resto ordenado | Se inserta | Resultado |
|---|---|---|---|
| `(ordenada-por-insercion '(2))` | `()` | 2 | `(2)` |
| `(ordenada-por-insercion '(1 2))` | `(2)` | 1 | `(1 2)` |
| `(ordenada-por-insercion '(3 1 2))` | `(1 2)` | 3 | `(1 2 3)` |

El `sort` de la biblioteca del curso, de la sección 1.9, da el mismo resultado: el archivo lo
compara. Con `<=`, un número igual a otro queda delante de él, y como se inserta desde el final de
la lista hacia el principio, los iguales conservan el orden que traían. Con números no se nota; con
datos que se ordenan por una parte, como palabras por su largo, sí, y el ejercicio 3-6-25 lo
aprovecha. Cuántas comparaciones hace este ordenamiento se cuenta en la sección 3.10.

Para probar una variante: cambiar `<=` por `>=` en `insertado-en-orden` y predecir qué devuelve
`ordenada-por-insercion`; ordenar `(1 2 3 4)` y `(4 3 2 1)` y contar, en cada caso, cuántas veces
`insertado-en-orden` se llama a sí misma.

### Por mezcla

La segunda manera parte de otra pieza: juntar dos listas que ya están ordenadas.

::: ejemplo 3-6-mezcla mezclar dos listas ordenadas, y ordenar por mezcla
<small>Fuentes: ML-3.64, ML-3.66, UCO-P4-E12, UNAM-P2-E8, HtDP2e-ej-394, UCO-P4-E13.</small>
:::

- **Dos listas que bajan a distinto ritmo.** `mezcla` compara los primeros de las dos. El menor
  va adelante, y la mezcla sigue con **su** lista sin ese elemento y la otra entera. En la traza
  de `(mezcla '(1 4) '(2 3))`, el 1 sale de la primera, el 2 y el 3 de la segunda, y cuando la
  segunda se vacía, lo que queda de la primera, `(4)`, va al final tal cual.
- **Dos casos base.** Si una de las listas es vacía, la mezcla es la otra. No hace falta preguntar
  por las dos vacías: la primera cláusula ya devuelve `b`, que es `'()`.
- **Por qué es correcta.** El primero del resultado tiene que ser el menor de todos. Como cada
  lista está ordenada, su menor es su primero, y el menor de todos es el menor de los dos
  primeros. El resto del resultado es la mezcla de lo que queda, que sigue estando formado por dos
  listas ordenadas. La sección 6.8 convierte este razonamiento en una demostración.
- **Los repetidos se conservan.** `(mezcla '(1 3) '(1 2 3))` tiene dos 1 y dos 3. La mezcla que
  descarta repetidos es la unión de conjuntos ordenados, de la sección 3.8.

Con `mezcla`, ordenar es partir la lista en dos mitades, ordenar cada una y mezclarlas. Para
partirla, `repartidas`, del ejercicio 3-2-22, separa las posiciones impares de las pares:
`(5 2 8 1 9 3)` da `((5 8 9) (2 1 3))`. Ordenadas, las mitades son `(5 8 9)` y `(1 2 3)`, y su
mezcla es la lista ordenada.

`ordenada-por-mezcla` no recurre sobre el `cdr`: recurre sobre **dos listas nuevas**, generadas
por `repartidas`, cada una con la mitad de los elementos. Es **recursión generativa**: el
problema se parte en subproblemas que no son partes del dato tal como viene. Termina porque cada
mitad es más corta que la lista, siempre que la lista tenga al menos dos elementos. Por eso el caso
base incluye la lista de un elemento: `(repartidas '(7))` da `((7) ())`, y sin ese caso la llamada
volvería a recibir `(7)` para siempre.

Para probar una variante: ordenar `(3 3 3 1)` y seguir a mano las llamadas; cambiar el caso base a
`(null? l)` solamente, ejecutar con `(4 1)` y detener la ejecución. Cuánto cuesta cada
ordenamiento, y por qué el de mezcla es mucho más rápido con listas largas, se cuenta en la sección
3.10; el ordenamiento rápido, otra recursión generativa, también está allí.

## Lo que viene

La práctica tiene más generadores (divisores, factoriales, el código Gray, el triángulo de Pascal),
más comparaciones (prefijos, el orden del diccionario, el comparador de tres vías) y más
ordenamientos (por selección, con otro criterio, la mezcla de muchas listas). El ejercicio 3-6-21
cierra el barajado perfecto de las secciones 3.2 y 3.3: cuenta cuántos barajados devuelven un mazo
a su orden, comparando con `equal?`. La sección 3.7 vuelve sobre las trazas de esta sección, en las
que los `cons` quedan pendientes hasta el final, y muestra cómo recorrer una lista sin dejarlos.
La sección 3.8 usa las listas ordenadas y la mezcla para representar conjuntos.

Ejercicios de esta sección: [Práctica 3.6](./practica-3-6.md).
