---
search: false
---

# Soluciones de la sección 8.1

Soluciones de los ejercicios de la sección «[8.1 Los registros y la base](./seccion-8-1.md)» del
[capítulo 8](./index.md): el ★ del texto y los de su [práctica](./practica-8-1.md), en el orden de
la práctica. Las bibliotecas, sus libros y sus socios son inventados.

## Ejercicio 8-1-01 — Consultas de primer orden {#ejercicio-8-1-01}

**Ejemplos primero.** Con `b` la base del barrio:

| Llamada | Valor |
|---|---|
| `(socio-de-numero 3 (base-socios b))` | `(3 "Carla Benítez" centro)` |
| `(socio-de-numero 9 (base-socios b))` | `#f` |
| `(prestamos-abiertos (base-prestamos b))` | `((106 3 41 #f) (104 1 52 #f) (102 2 60 #f))` |
| `(libros-de-autor 'molina (base-libros b))` | `((105 "Historia de un puerto" molina 1968 ensayo) (108 "El jardín de los números" molina 1999 ensayo))` |
| `(libros-de-autor 'paz (base-libros b))` | `()` |
| `(prestado? 106 (base-prestamos b))` | `#t` |
| `(prestado? 101 (base-prestamos b))` | `#f` |
| `(prestado? 102 (base-prestamos b))` | `#t` |
| `(el-mas-antiguo (base-libros b))` | `(105 "Historia de un puerto" molina 1968 ensayo)` |
| `(el-mas-antiguo (base-libros biblioteca-escolar))` | `(205 "El reloj del abuelo" paz 1962 novela)` |
| `(el-mas-antiguo '())` | `#f` |

El 102 es el caso que conviene mirar: su primer préstamo, a la socia 3, volvió el día 40, pero el
día 60 salió otra vez, al socio 2, y todavía no volvió. En la base escolar, «El reloj del abuelo» y
«Cartas desde la isla» son de 1962; gana el primero de la lista.

**Los moldes.** Cada consulta es uno de los moldes de la cátedra sobre la lista que recibe:

- `socio-de-numero` y `prestado?` **buscan**: la lista vacía da `#f`, y el primero que cumple
  decide. `socio-de-numero` devuelve el registro encontrado; `prestado?`, solo `#t`.
- `prestamos-abiertos` y `libros-de-autor` **filtran**: la lista vacía da `'()`, y cada registro se
  agrega o se saltea.
- `el-mas-antiguo` es el **máximo**, con un caso más: la lista vacía da `#f`, como pide el
  enunciado.

**El diseño en cuatro pasos**, con `prestamos-abiertos` y los préstamos de la base del barrio:

1. El resultado esperado son los tres préstamos abiertos, en el orden de la lista.
2. El primer préstamo es `(101 1 10 24)`, y el resto, los otros nueve.
3. Se supone que la función ya da los abiertos del resto: los mismos tres, porque el primero está
   cerrado.
4. Como el primero está cerrado, la respuesta es la del resto; si estuviera abierto, iría delante
   con `cons`.

La pregunta «¿está abierto?» se escribe una vez, en una auxiliar, `prestamo-abierto?`, que usa el
selector y `not`: la devolución es `#f` o un número, y `not` da `#t` solo para `#f`. Así ni
`prestamos-abiertos` ni `prestado?` saben cómo se marca un préstamo abierto.

**Una versión intermedia que falla.** `prestado?` parece una búsqueda del préstamo del código, y
después una pregunta sobre él:

```scheme sin-ejecutar
(define (prestado? codigo prestamos)
  (cond ((null? prestamos) #f)
        ((= (prestamo-codigo (car prestamos)) codigo)
         (prestamo-abierto? (car prestamos)))
        (else (prestado? codigo (cdr prestamos)))))
```

Con el 106, que se prestó una sola vez, da `#t`, y con el 101, `#f`: bien. Pero con el 102 da `#f`,
porque se detiene en el primer préstamo del código, que está cerrado, sin llegar al del día 60. Un
libro se presta muchas veces, y lo que se busca no es «el préstamo del libro» sino «un préstamo
abierto del libro»: las dos condiciones van juntas en la misma pregunta, con `and`. En la base
escolar, el 201 tiene tres préstamos cerrados antes del abierto, y Verificar lo prueba.

**Otra versión que falla.** `el-mas-antiguo` sin el caso de un solo libro:

```scheme sin-ejecutar
(define (el-mas-antiguo libros)
  (if (null? libros)
      #f
      (let ((del-resto (el-mas-antiguo (cdr libros))))
        (if (<= (libro-anio (car libros)) (libro-anio del-resto))
            (car libros)
            del-resto))))
```

Con cualquier lista no vacía, la recursión llega al último libro, cuyo resto es vacío: `del-resto`
es `#f`, y `libro-anio` le pide el año a `#f`. Un error. El molde «máximo» de la cátedra tiene su
caso base en la lista de un elemento, que es su propio máximo; el caso de la lista vacía es aparte,
y solo se alcanza si la lista que se pasa ya es vacía.

**El empate.** Con `<`, el primero solo gana si es estrictamente más antiguo, y en un empate gana
`del-resto`, que es un libro posterior en la lista. En la base escolar daría «Cartas desde la
isla» en lugar de «El reloj del abuelo». El enunciado fija el primero, y `<=` lo cumple.

::: solucion 8-1-01
:::

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si las consultas usan recursión o
`filtrar`, ni si respetan la regla de oro. `(eq? (caddr (car libros)) autor)` pasa todas las
pruebas, porque la representación no cambia; deja de funcionar el día en que cambia. Sí ven, en
cambio, si `prestado?` devuelve exactamente `#t`: una versión que devuelve el préstamo encontrado no
pasa, porque las pruebas comparan con `#t`, como pide el enunciado.

**Otras soluciones.** El máximo con un acumulador, como la recursión de cola de la sección 3.7: el
primer libro es el candidato, y cada libro del resto lo reemplaza solo si es **estrictamente** más
antiguo. Así un empate deja el candidato que vino antes, sin pensar en `<=`. Las otras cuatro
consultas no cambian.

::: solucion 8-1-01 con-acumulador
:::

Las búsquedas también se escriben con `and` y `or`, que devuelven el valor de su última expresión
evaluada: `socio-de-numero` es «hay socios y (el primero, o lo que se encuentre en el resto)», y
`prestado?`, «hay préstamos y (el primero está abierto y es del código, o el resto tiene uno)». Es
más corto, pero el `cond` deja ver mejor los tres casos del molde.

::: solucion 8-1-01 con-and-y-or
:::

**Referencias.** `alumno-con-legajo` de la sección 3.2 es la misma búsqueda; el trabajo práctico de
la cátedra pide sobre su base de animales contar, filtrar por una clasificación y el más viejo, las
mismas consultas con otro dominio. La sección 8.2 las escribe con `filtrar` y plegados.

## Ejercicio 8-1-02 — Predecir sobre la base {#ejercicio-8-1-02}

Cada fila se responde con las tablas de la base y la definición de cada función. Hay tres clases de
filas. Las que encadenan una consulta y un selector, como el nombre del socio 2, se leen de adentro
hacia afuera. Las que buscan una clave que no está dan `#f`, y si después se le pide un campo a
`#f`, un error: antes de leer un campo hay que saber si la búsqueda encontró algo. Y las dos
trampas de la regla de oro: un selector aplicado al registro equivocado no da error, porque los
registros no tienen etiqueta y un selector solo sabe tomar el `car` o el `cadr` de lo que recibe.

::: solucion 8-1-02
:::

## Ejercicio 8-1-03 — Un almacén: lo que falta y lo que llega {#ejercicio-8-1-03}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(a-reponer despensa)` | `(polenta aceite)` |
| `(existencia-de 'harina despensa)` | `20` |
| `(existencia-de 'sal despensa)` | `#f` |
| `(con-cantidad 'fideos 30 despensa)` | `((yerba 12 10) (polenta 4 8) (harina 20 15) (fideos 30 6) (aceite 3 5) (arroz 9 4))` |
| `(con-cantidad 'sal 7 despensa)` | la despensa, tal cual |
| `(con-entradas entradas-del-lunes despensa)` | `((yerba 12 10) (polenta 14 8) (harina 20 15) (fideos 6 6) (aceite 11 5) (arroz 9 4))` |

**Las ambigüedades.** «Por debajo del punto de pedido» puede leerse como «menor» o como «menor o
igual»; el enunciado dice menor, y por eso los fideos, con 6 y punto de pedido 6, no se reponen.
Y una entrada de un artículo que no está en las existencias, la sal del lunes, podría agregarse con
algún punto de pedido; el enunciado dice que se descarta, porque no hay de dónde sacar ese punto de
pedido.

**Los moldes.** `a-reponer` filtra y transforma a la vez: de cada existencia que cumple se queda
con el artículo, con su selector. `existencia-de` es una búsqueda que devuelve un campo del
registro encontrado, no el registro. `con-cantidad` transforma: copia cada existencia hasta
encontrar la del artículo, la reemplaza por una nueva armada con `crea-existencia`, con la cantidad
nueva y el punto de pedido de la vieja, y deja el resto tal cual, sin recorrerlo. Es «cambiar un
campo es construir otro registro», de la sección 4.1, dentro de una lista.

**`con-entradas`, de a una entrada.** La recursión va sobre las entradas, y las existencias viajan
como argumento, cada vez más al día. `con-entrada` resuelve una sola entrada con las dos funciones
anteriores: busca la cantidad actual del artículo y, si está, la reemplaza por la suma. El diseño en
cuatro pasos, con las entradas del lunes: el resultado es la despensa con 14 de polenta y 11 de
aceite; la primera entrada es 6 de aceite; si `con-entradas` ya sabe aplicar el resto a cualquier
despensa, basta con pasarle la despensa que deja la primera entrada.

**Una versión intermedia que falla.** Sin preguntar si el artículo está:

```scheme sin-ejecutar
(define (con-entrada e existencias)
  (con-cantidad (entrada-articulo e)
                (+ (existencia-de (entrada-articulo e) existencias)
                   (entrada-cantidad e))
                existencias))
```

Con las entradas de la polenta y del aceite funciona, pero la de la sal termina en `(+ #f 5)`: un
error. El `let` nombra la cantidad encontrada para preguntar primero, como `nota-de-legajo` en la
sección 3.2.

::: solucion 8-1-03
:::

**Lo que Verificar no ve.** Si las funciones usan recursión o plegados, y si la despensa original
quedó igual: en Scheme sin `set!` no puede cambiar, y las pruebas lo comprueban igual, pidiendo la
cantidad vieja después de construir una lista nueva.

**Otras soluciones.** `con-entradas` es un plegado de la sección 5.6: las existencias son el
acumulador, y cada entrada lo deja al día. Con `plegar-izquierda`, las entradas se aplican en el
orden de la lista; como sumar es conmutativo, el resultado sería el mismo en cualquier orden.

::: solucion 8-1-03 con-plegado
:::

La otra manera de pensarlo recorre las existencias en lugar de las entradas: cada artículo suma
todo lo que le llega, `total-de-entradas`, y las entradas de artículos que no están nunca se miran.
Recorre todas las entradas una vez por artículo, pero no busca ni reemplaza nada.

::: solucion 8-1-03 por-articulo
:::

**Referencias.** Michaelson presenta los registros de existencias en su capítulo 7 y pide
actualizarlos con una lista de entradas en el ejercicio 9.3 (vi), en Standard ML; allí la lista de
lo que hay que reponer tiene los registros enteros, y aquí, solo los artículos. El recuperatorio de
la cátedra de 2024 trabaja con almacenes en el mismo formato.

## Ejercicio 8-1-04 — Prestar y devolver {#ejercicio-8-1-04}

**Ejemplos primero.** Con `b` la base del barrio:

| Llamada | Valor |
|---|---|
| `(prestamo-devuelto (crea-prestamo 106 3 41 #f) 70)` | `(106 3 41 70)` |
| `(car (reverse (base-prestamos (con-prestamo 108 4 70 b))))` | `(108 4 70 #f)` |
| `(con-prestamo 106 4 70 b)` | `ya-estaba-prestado` |
| `(prestado? 106 (base-prestamos (con-devolucion 106 70 b)))` | `#f` |
| `(con-devolucion 101 70 b)` | `no-estaba-prestado` |
| `(con-devolucion 108 70 b)` | `no-estaba-prestado` |

**Un registro nuevo.** `prestamo-devuelto` llama al constructor con el día nuevo y copia los otros
tres campos con sus selectores, como `libro-con-titulo` en la sección 4.1. Una auxiliar hace lo
mismo con la base: `base-con-prestamos` arma una base con los libros y los socios de otra, y una
lista de préstamos nueva. Con ella, ni `con-prestamo` ni `con-devolucion` repiten los otros dos
campos de la base.

**`con-prestamo`.** Dos casos: el libro está prestado, y la respuesta es el símbolo; o no lo está,
y la respuesta es la base con la lista de préstamos agrandada. El préstamo nuevo va al final, con
`append` y una lista de un elemento, para que la lista siga en el orden de salida.

**`con-devolucion`.** También dos casos, con `prestado?`. Si hay un préstamo abierto del libro, se
reemplaza por el mismo préstamo devuelto: `prestamos-con-devolucion` es el molde «transformar» que
se detiene en el reemplazo, como `con-cantidad` del ejercicio 8-1-03.

**Una versión intermedia que falla.** Si el reemplazo busca solo por el código:

```scheme sin-ejecutar
(define (prestamos-con-devolucion codigo dia prestamos)
  (cond ((null? prestamos) '())
        ((= (prestamo-codigo (car prestamos)) codigo)
         (cons (prestamo-devuelto (car prestamos) dia) (cdr prestamos)))
        (else (cons (car prestamos)
                    (prestamos-con-devolucion codigo dia (cdr prestamos))))))
```

Con el 106 funciona, porque tiene un solo préstamo. Con el 102 cambia el préstamo equivocado: el
primero del 102, que volvió el día 40, pasa a decir que volvió el día de hoy, y el abierto, el del
día 60, sigue abierto. `(prestado? 102 …)` de la base nueva sigue dando `#t`. Es el mismo error de
la versión que falla de `prestado?` en el ejercicio 8-1-01: lo que se busca es el préstamo
**abierto** del libro.

**La ambigüedad.** El enunciado supone que el libro y el socio están en la base, y `con-prestamo` no
lo comprueba. Si se quisiera, serían dos casos más, con `libro-de-codigo` del ejemplo y
`socio-de-numero` del ejercicio 8-1-01, y dos símbolos más: `libro-inexistente` y
`socio-inexistente`.

::: solucion 8-1-04
:::

**Lo que Verificar no ve.** Si la base vieja cambió: no puede, porque nada en la Parte I modifica
una lista, y las pruebas lo comprueban igual, consultando la base del barrio después de prestar y
de devolver.

**Otras soluciones.** Sin `append`, con una auxiliar `al-final` que copia la lista y agrega el
préstamo después del último; y `con-devolucion` sin preguntar antes: arma la lista nueva y la
compara con la vieja con `equal?`. Si son iguales, no había préstamo abierto que cerrar. Es más
corto, pero recorre y compara la lista entera, y confía en que cerrar un préstamo siempre cambia
algo, lo que es cierto solo porque la devolución abierta es `#f` y la nueva es un número.

::: solucion 8-1-04 comparando-las-listas
:::

**Referencias.** `libro-con-titulo` y los puntos desplazados de la sección 4.1 construyen registros
nuevos de la misma manera; los errores como símbolos son los de `cociente` en el ejemplo
4-1-numero-o-error.
