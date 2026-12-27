---
prev:
  text: "3.1 Listas como secuencias"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-1
next:
  text: "3.3 Concatenar"
  link: /parte-1/capitulo-03-secuencias-conjuntos-y-funciones-finitas/seccion-3-3
---

# 3.2 Seleccionar elementos

Muchas preguntas sobre una lista eligen una parte de ella. ¿Está Carla entre los contactos? ¿Cuál es
el primer precio mayor que mil? ¿Qué río es el tercero de la lista? ¿Cómo queda la lista de compras
sin el pan? Esta sección escribe tres familias de funciones que **seleccionan**: las que buscan un
elemento por su valor, las que lo buscan por su posición, y las que lo quitan, que tienen que
reconstruir lo que estaba antes de él. Las tres son instancias de la plantilla de la sección 3.1, y
la primera es el molde «buscar» de su tabla.

## El molde «buscar»

`pertenece?` responde si un valor es uno de los elementos de una lista. La sección 3.1 la escribió
con el nombre `contiene?`, con un `or`; aquí se construye de nuevo, de a un paso, para ver de dónde
sale cada cláusula. Los ejemplos primero: con los contactos `("Ana" "Bruno" "Carla" "Dario")`,
`(pertenece? "Carla" contactos)` vale `#t` y `(pertenece? "Elena" contactos)` vale `#f`.

**Primer paso: el caso más fácil.** Si el primer elemento es el buscado, la respuesta es `#t`, sin
mirar nada más:

```scheme sin-ejecutar
(define (pertenece? x l)
  (cond ((equal? (car l) x) #t)
        (else ...)))
```

**Segundo paso: la recursión.** Si el primero no es el buscado, la respuesta es la de buscar en el
resto. La llamada con `(cdr l)` se escribe confiando en que ya responde bien para una lista más
corta:

```scheme
(define (pertenece? x l)
  (cond ((equal? (car l) x) #t)
        (else (pertenece? x (cdr l)))))

(pertenece? "Carla" '("Ana" "Bruno" "Carla" "Dario"))
(pertenece? "Elena" '("Ana" "Bruno" "Carla" "Dario"))
```

Con Carla funciona. Con Elena, el intérprete responde con un error: después de mirar a Darío, la
llamada recibe la lista vacía y pide su `car`, que no existe. A esta versión le falta el caso que la
plantilla pone primero.

**Tercer paso: la vacía.** Una lista vacía no contiene nada: `#f`. La cláusula va **antes** de las
otras dos, para que ninguna pida el `car` de la vacía. Así queda la función del ejemplo:

::: ejemplo 3-2-pertenece el molde «buscar»
<small>Fuentes: FRSF-rkt01-molde2, FRSF-guia2-ej5, TLS-member?, PDR-RES-003, ML-3.17, HtDP2e-mp-8.3,
HtDP2e-ej-134, NAV-9.10, TEC-T1-2.3, TSPL-2.8-ej4, L13-ej6, RFSE-ej-among, DP-3.2-3, DP-5.2-9,
SICP-ej-conjuntos-en-listas, MIC-ej-listas.</small>
:::

- **Tres cláusulas, tres situaciones.** La lista está vacía (no está: `#f`); el primero es el
  buscado (está: `#t`); el primero no es el buscado (la respuesta es la del resto). Es el molde
  «buscar»: la búsqueda **termina** en cuanto encuentra, sin recorrer lo que queda. Con `equal?`
  se puede buscar cualquier valor: un símbolo, una cadena como `"Carla"`, o una lista como `(1 2)`.
- **La misma función, con `or`.** Las dos últimas cláusulas dicen «el primero es `x`, **o** `x`
  está en el resto», y `pertenece-con-or?` lo escribe así. Es la `contiene?` de la sección 3.1, y
  la versión de *The Little Schemer*. Se recorre una llamada que encuentra, anotando a la derecha
  el valor que devuelve cada una:

  ```text
  (pertenece-con-or? "Carla" '("Ana" "Bruno" "Carla" "Dario"))  ⇒ #t
    (pertenece-con-or? "Carla" '("Bruno" "Carla" "Dario"))      ⇒ #t
      (pertenece-con-or? "Carla" '("Carla" "Dario"))            ⇒ #t
  ```

  La tercera llamada encuentra a Carla en el `car`: su `or` vale `#t` sin evaluar la segunda parte,
  y no hay una cuarta llamada. Cada llamada de arriba devuelve lo que devolvió la de abajo, porque
  la llamada recursiva es la última parte del `or`. Una llamada que no encuentra hace un recorrido
  completo:

  ```text
  (pertenece-con-or? "Elena" '("Ana" "Bruno" "Carla" "Dario"))  ⇒ #f
    (pertenece-con-or? "Elena" '("Bruno" "Carla" "Dario"))      ⇒ #f
      (pertenece-con-or? "Elena" '("Carla" "Dario"))            ⇒ #f
        (pertenece-con-or? "Elena" '("Dario"))                  ⇒ #f
          (pertenece-con-or? "Elena" '())                       ⇒ #f
  ```

  Solo la última responde por sí misma, con la primera cláusula; las otras cuatro devuelven el
  `#f` que sube.
- **Buscar una propiedad.** `primer-mayor` no busca un valor dado, sino el primero que cumple una
  condición, ser mayor que `n`, y devuelve **ese elemento**: `(primer-mayor 10 '(4 12 7 30))` vale
  12. Si ninguno cumple, `#f`. La forma es la misma; cambian la pregunta de la segunda cláusula y lo
  que devuelve.
- **Devolver la cola.** `cola-desde` devuelve, en lugar de `#t`, la parte de la lista que empieza en
  el elemento encontrado: `(cola-desde "Bruno" contactos)` vale `("Bruno" "Carla" "Dario")`. Es lo
  que hace `member`, de la sección 1.6, y el archivo muestra que las dos dan lo mismo. Sirve de
  respuesta a «¿está?», porque en un `if` o un `cond` **todo valor que no es `#f` cuenta como
  verdadero**: `(if (cola-desde "Dario" contactos) 'esta 'no-esta)` vale `esta`. Y además dice qué
  viene después del elemento, sin otra búsqueda.
- **Cuánto trabaja.** Si el buscado no está, o está al final, `pertenece?` mira **todos** los
  elementos: con una lista de mil contactos, mil comparaciones. Si está adelante, pocas. La sección
  3.10 cuenta estos pasos, y el ejercicio 3-2-20 busca en una lista ordenada, donde se puede parar
  antes.

Para probar una variante: escribir `primer-negativo`, que devuelve el primer número negativo de una
lista o `#f`; buscar `(pertenece? 'a '((a) b))` y explicar por qué vale `#f`; cambiar `equal?` por
`eq?` en `pertenece?` y buscar `"Carla"` en `contactos`. El sitio responde `#f`, porque las dos
cadenas `"Carla"` son objetos distintos, y DrRacket con R5RS responde `#t`, porque comparte las
cadenas literales iguales. El informe R5RS no dice qué responde `eq?` con dos cadenas (sección 6.1),
así que esa versión no es confiable: para cadenas, `equal?`.

::: haskell
En Haskell, `pertenece?` es `elem`, y su firma dice qué tienen que cumplir los elementos: que se
puedan comparar con `==` (la clase `Eq`). La función que devuelve «el elemento o nada» no puede
devolver `False` en un caso y un número en el otro, porque todos los resultados de una función son
de un mismo tipo. Por eso usa el tipo `Maybe`, que envuelve la respuesta: `Just 12` o `Nothing`.

```haskell
pertenece :: Eq a => a -> [a] -> Bool
pertenece _ []     = False
pertenece x (y:ys) = x == y || pertenece x ys

primerMayor :: Int -> [Int] -> Maybe Int
primerMayor _ [] = Nothing
primerMayor n (y:ys)
  | y > n     = Just y
  | otherwise = primerMayor n ys
```

En Scheme, `#f` hace de `Nothing` sin envoltorio, y eso funciona mientras `#f` no pueda ser un
elemento de la lista. La sección 3.9 vuelve sobre `Maybe` con las tablas.
:::

## Un número y una lista que bajan juntos

La sección 1.8 escribió `k-esimo`, que cuenta las posiciones desde 1, como L-99. R5RS trae
`list-ref`, que cuenta desde 0: `(list-ref '(a b c) 0)` es `a`. `n-esimo` sigue la convención de
`list-ref`, y su diseño tiene una novedad: **dos argumentos** que cambian en cada llamada.

::: ejemplo 3-2-n-esimo el elemento de una posición
<small>Fuentes: FRSF-guia2-ej7, HtDP2e-mp-23.3, ML-3-ej1, COMP210-S03-HW6-2, L5-ej13, PDR-RES-004,
CHI-EJ-2.1, FRM-examen.</small>
:::

- **Cuatro casos, de dos datos.** La lista es vacía o un `cons`; el número es 0 o mayor. Se pueden
  combinar de cuatro maneras, y conviene escribir qué responde cada una:

  | | `n` es 0 | `n` es mayor que 0 |
  |---|---|---|
  | `l` es vacía | no hay elemento | no hay elemento |
  | `l` es un `cons` | `(car l)` | el de la posición `n - 1` del resto |

  La fila de la vacía responde lo mismo para cualquier `n`, así que los cuatro casos son **tres**
  cláusulas: la vacía, el 0 y lo demás. Es lo que hace `n-esimo-o-falso`, que en la vacía responde
  `#f`.
- **Por qué bajan juntos.** El elemento de la posición 2 de `(parana uruguay salado colorado negro)`
  es el de la posición 1 de `(uruguay salado colorado negro)`: al sacar el primero, cada elemento
  queda un lugar más adelante. Por eso la llamada recursiva recibe `(cdr l)` **y** `(- n 1)`. La
  traza no deja nada pendiente:

  ```text
  (n-esimo '(parana uruguay salado colorado negro) 2)
  = (n-esimo '(uruguay salado colorado negro) 1)
  = (n-esimo '(salado colorado negro) 0)
  = salado
  ```

  Cada línea vale lo mismo que la anterior, y la última llamada ya da la respuesta de la primera.
  En `largo` no era así: cada llamada dejaba una suma esperando. La sección 3.7 nombra esta
  diferencia.
- **¿Y si la lista es corta?** `(n-esimo rios 5)` pide la posición 5 de una lista de cinco
  elementos, que tiene las posiciones 0 a 4. Hay tres respuestas razonables, y cada curso elige una:
  1. **Una precondición.** El contrato de `n-esimo` dice `0 <= n < (length l)` (sección 2.8), y la
     función no se ocupa del resto. Con la precondición, la fila de la vacía no se presenta nunca, y
     bastan dos cláusulas. Si se la llama fuera de la precondición, la lista se acaba y el `car` de la vacía es un **error**,
     que es lo que hace `list-ref`.
  2. **Un valor especial.** `n-esimo-o-falso` responde `#f`. Es cómodo, pero ambiguo: en
     `(n-esimo-o-falso '(#t #f) 1)`, el `#f` es el elemento, y no se distingue de «no hay».
  3. **Un error propio**, con un mensaje que diga qué pasó. R5RS no trae un procedimiento para
     provocarlo; la opción 1 deja que lo provoque `car`.

Para probar una variante: escribir la traza de `(n-esimo-o-falso '(a b) 4)`, que llega a la vacía
con `n` en 2; cambiar `n-esimo` para que cuente desde 1, como `k-esimo`, tocando solo la pregunta
del caso base.

## Quitar sin perder los anteriores

`sin-primero` devuelve la lista sin la primera aparición de un valor. Los ejemplos, con la lista de
compras de la sección 3.1:

- `(sin-primero 'pan '(yerba pan queso))` vale `(yerba queso)`;
- `(sin-primero 'yerba '(yerba pan queso))` vale `(pan queso)`;
- `(sin-primero 'leche '(yerba pan queso))` vale `(yerba pan queso)`: si no está, la lista queda
  igual;
- `(sin-primero 'pan '(pan yerba pan))` vale `(yerba pan)`: solo la primera aparición.

El diseño es el de `pertenece?`, una pregunta por cláusula. ¿La lista es vacía? No hay nada que
quitar: `'()`. ¿El primero es el buscado? Se quita, y queda el resto: `(cdr l)`. ¿No lo es? Se
sigue buscando en el resto. Escrito así, al pie de la letra:

::: actividad Una versión que pierde algo
Ejecutar el bloque y comparar cada resultado con los ejemplos de arriba. ¿Cuál falla? ¿Qué tienen en
común los elementos que faltan?

```scheme
(define (sin-primero x l)
  (cond ((null? l) '())
        ((equal? (car l) x) (cdr l))
        (else (sin-primero x (cdr l)))))

(sin-primero 'yerba '(yerba pan queso))
(sin-primero 'pan '(yerba pan queso))
(sin-primero 'leche '(yerba pan queso))
```
:::

Solo el primer resultado es correcto. `(sin-primero 'pan '(yerba pan queso))` da `(queso)`, y
`(sin-primero 'leche '(yerba pan queso))`, `()`: se pierden **todos los elementos anteriores** al
buscado, y si no está, se pierden todos. La tercera cláusula pasa a buscar en el resto y **olvida**
el primero, que no era el buscado y tenía que quedar. La corrección es ponerlo delante de lo que
devuelve la llamada, con `cons`:

```scheme sin-ejecutar
(else (cons (car l) (sin-primero x (cdr l))))
```

*The Little Schemer* recorre el mismo camino con `rember`: su primera versión también pierde los
elementos anteriores, y la corrige con `cons` (su segundo mandamiento: **usar `cons` para construir
listas**). Además escribe primero un `cond` dentro de otro, uno para la pregunta por la vacía y otro
para la pregunta por el primero, y solo cuando la función es correcta funde los dos en uno, porque
hasta entonces conviene que la estructura de la función coincida con la del dato. Es su sexto
mandamiento: **simplificar solo cuando la función es correcta**.

```scheme sin-ejecutar
(define (sin-primero x l)
  (cond ((null? l) '())
        (else (cond ((equal? (car l) x) (cdr l))
                    (else (cons (car l) (sin-primero x (cdr l))))))))
```

::: ejemplo 3-2-sin-primero quitar la primera aparición
<small>Fuentes: TLS-rember, TLS-mandamiento-6, C311-a1-3, C311-a1, NAV-9.11, TEC-T1-2.4,
MIC-ej-borrar.</small>
:::

- **La lista se arma a la vuelta.** La traza muestra el `cons` que espera a la llamada recursiva:

  ```text
  (sin-primero 'pan '(yerba pan queso))
  = (cons 'yerba (sin-primero 'pan '(pan queso)))
  = (cons 'yerba '(queso))
  = (yerba queso)
  ```

  La segunda llamada encuentra `pan` y devuelve su resto, `(queso)`. Solo entonces el `cons`
  pendiente vuelve a poner `yerba` adelante. Cada elemento anterior al buscado deja un `cons`
  pendiente, y por eso no se pierde.
- **Lo que se comparte.** El resultado no copia lo que viene después de `pan`: el par de `queso` es
  el mismo de la lista original. Solo los elementos anteriores van en pares nuevos. Con la lista
  `compras` y el resultado `(sin-primero 'pan compras)` dibujados juntos, el `cdr` del par nuevo de
  `yerba` señala el último par de `compras`:

  ```dot cajas
  digraph {
    { rank=same; c1 c2 c3 }
    compras [shape=plaintext, label="compras"]
    nueva [shape=plaintext, label="resultado"]
    c1 [label="<car> |<cdr> "]
    c2 [label="<car> |<cdr> "]
    c3 [label="<car> |<cdr> ⏚"]
    r1 [label="<car> |<cdr> "]
    yerba [shape=plaintext, label="yerba"]
    pan [shape=plaintext, label="pan"]
    queso [shape=plaintext, label="queso"]
    compras -> c1 [dir=forward]
    nueva -> r1 [dir=forward]
    c1:cdr:c -> c2
    c2:cdr:c -> c3
    c1:car:c -> yerba
    c2:car:c -> pan
    c3:car:c -> queso
    r1:car:c -> yerba
    r1:cdr:c -> c3
  }
  ```

  Como en la Parte I nada cambia un par después de armado, compartir no se nota en ningún valor: la
  lista original sigue siendo `(yerba pan queso)`.
- **Una ambigüedad.** «Eliminar un elemento de una lista» puede querer decir la primera aparición o
  todas. Esta función quita la primera, como `rember` de *The Little Schemer*; quitar todas es otro
  molde, «filtrar», y la sección 3.5 lo escribe como `sin-todos`.

Para probar una variante: escribir `sin-primer-negativo`, que quita el primer número negativo de una
lista; escribir la traza de `(sin-primero 'c '(a b c d))` y contar los `cons` pendientes.

El ejercicio de la sección junta las dos ideas: bajar con un número, como `n-esimo`, y reconstruir
lo anterior, como `sin-primero`.

::: ejercicio 3-2-01 Quitar el k-ésimo
★ **(1)** Escribir `sin-el-k-esimo`, que devuelve la lista sin el elemento de la posición `k`,
contando desde 1. Por ejemplo, `(sin-el-k-esimo '(do re mi fa) 2)` vale `(do mi fa)`.

<small>Fuentes: L99-P20 (problema 20 de *Ninety-Nine Lisp Problems*, de Werner Hett, reescrito),
TLS-rempick.</small>
:::

[Solución del ejercicio 3-2-01](./soluciones-3-2.md#ejercicio-3-2-01)

## Un registro por su clave

La lista de pelotas de la sección 3.1 tenía elementos que eran a su vez listas. Buscar en una lista
así es el mismo molde, con una diferencia: lo que se compara no es el elemento entero, sino uno de
sus campos, la **clave**.

::: ejemplo 3-2-buscar-un-registro una base de alumnos
<small>Fuente: FRSF-tp3-2C2025-C-3.</small>
:::

- **El registro y sus selectores.** Un alumno es `(legajo nombre nota)`, armado con `alumno` y
  leído con `alumno-legajo`, `alumno-nombre` y `alumno-nota`, como la pelota de la sección 3.1.
  `alumno-con-legajo` no sabe en qué lugar del registro está el legajo: lo pregunta con su
  selector.
- **El molde, sobre registros.** `alumno-con-legajo` es `primer-mayor` con otra pregunta: para la
  vacía, `#f`; si el legajo del primero es el buscado, **el primero**, el registro entero; si no, la
  búsqueda sigue en el resto. Los legajos son números, y se comparan con `=`.
- **Usar lo que se encontró.** El resultado es un registro o `#f`, y antes de leer un campo hay que
  saber cuál de los dos es. `nota-de-legajo` **nombra** el resultado con `let` (sección 1.7), para
  preguntar una vez y usarlo después sin buscar de nuevo: `(nota-de-legajo 1203 base)` vale 8, y
  `(nota-de-legajo 1300 base)`, `#f`.

Una lista de registros con una clave es una **tabla**. La sección 3.9 la estudia como función finita,
con `assoc`, y el proyecto del capítulo 8 arma con ella una base de datos.

Para probar una variante: escribir `alumno-con-nombre`, que busca por el nombre (las cadenas se
comparan con `equal?` o `string=?`, no con `=`); escribir `aprobado?`, que responde si el alumno de
un legajo tiene 6 o más, y `#f` si el legajo no está.

## Lo que viene

Las funciones de esta sección vuelven en las siguientes. `primeros`, que el ejercicio 3-2-08 pide
escribir, es la primera pieza del **barajado perfecto** de un mazo de cartas: la sección 3.3 parte el
mazo en dos mitades e intercala sus cartas, y la sección 3.6 cuenta cuántos barajados lo devuelven al
orden de partida. Buscar y quitar vuelven en la sección 3.8, donde una lista sin repetidos representa
un conjunto: `pertenece?` es la pertenencia, y `sin-primero`, quitar un elemento del conjunto.

Ejercicios de esta sección: [Práctica 3.2](./practica-3-2.md).
