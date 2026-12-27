---
search: false
---

# Soluciones de la sección 8.4

Soluciones de los ejercicios de la sección «[8.4 Un álgebra relacional](./seccion-8-4.md)» del
[capítulo 8](./index.md): los ★ del texto y los de su [práctica](./practica-8-4.md), en el orden de
la práctica. Las bibliotecas, las prendas y los clientes son inventados.

## Ejercicio 8-4-01 — Seleccionar, proyectar y unir {#ejercicio-8-4-01}

**Ejemplos primero.** Con `libros` la tabla de libros del barrio y `socios` la de sus socios:

| Llamada | Valor |
|---|---|
| `(seleccion-de-filas (columna-igual-a 'autor 'ibarra) libros)` | el esquema de libros y las filas de 102 y 107 |
| `(seleccion-de-filas (columna-igual-a 'autor 'paz) libros)` | `((codigo titulo autor anio genero))` |
| `(proyeccion-de-columnas '(genero codigo) libros)` | `((codigo genero) (101 novela) (102 cuentos) …)` |
| `(proyeccion-de-columnas '(autor) libros)` | ocho filas: `((autor) (ferreyra) (ibarra) (ferreyra) …)` |
| `(proyeccion-de-columnas '(titulo editorial) libros)` | `columna-inexistente` |
| `(union-de-tablas (proyeccion-de-columnas '(autor) libros) (crea-tabla '(autor) '()))` | `((autor) (ferreyra) (ibarra) (soria) (molina) (quintana))`, en algún orden |
| `(union-de-tablas libros socios)` | `esquemas-distintos` |

Las tres devuelven una tabla, o un símbolo cuando la pregunta no tiene sentido. La forma del
resultado es lo primero que hay que cuidar: el esquema delante, las filas detrás, siempre con
`crea-tabla`.

**Seleccionar: `filtrar`, con el esquema a mano.** En la sección 8.2, elegir filas es `filtrar`. Aquí
el criterio recibe dos argumentos, el esquema y la fila, y `filtrar` le pasa uno solo; una `lambda`
de un argumento hace de puente, y le agrega el esquema, que es el mismo para todas las filas:

```scheme sin-ejecutar
(define (seleccion-de-filas criterio tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla esquema
                (filtrar (lambda (fila) (criterio esquema fila))
                         (tabla-filas tabla)))))
```

El resultado tiene el mismo esquema que la tabla que recibe: seleccionar no cambia las columnas. Por
eso una selección de una tabla proyectada funciona igual, con el esquema de la proyección.

**Proyectar: primero el esquema nuevo, después cada fila.** Un primer intento recorre los nombres
pedidos, y para cada fila busca la celda de cada nombre:

```scheme sin-ejecutar
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (crea-tabla nombres
                (map (lambda (fila)
                       (map (lambda (n) (valor-en-columna n esquema fila)) nombres))
                     (tabla-filas tabla)))))
```

Tiene dos problemas. Con `'(genero codigo)`, el esquema sale `(genero codigo)`, y el enunciado pide
el orden de la tabla, `(codigo genero)`: esta versión es la `proyeccion-en-orden` del ejercicio
8-4-04, no esta. Y con `'(titulo editorial)`, `valor-en-columna` le pasa `#f` a `list-ref`, y es un
error, no el símbolo `columna-inexistente`. Las dos cosas se arreglan antes de mirar ninguna fila:

1. si algún nombre no está en el esquema (`todos?` con `pertenece?`), la respuesta es el símbolo;
2. las columnas que quedan son las del esquema que están entre los nombres, con `filtrar` sobre el
   **esquema**, así que salen en su orden;
3. cada fila nueva tiene, por cada una de esas columnas, su celda.

```scheme sin-ejecutar
(define (proyeccion-de-columnas nombres tabla)
  (let ((esquema (tabla-esquema tabla)))
    (if (todos? (lambda (nombre) (pertenece? nombre esquema)) nombres)
        (let ((columnas (filtrar (lambda (c) (pertenece? c nombres)) esquema)))
          (crea-tabla columnas
                      (map (lambda (fila)
                             (map (lambda (c) (valor-en-columna c esquema fila))
                                  columnas))
                           (tabla-filas tabla))))
        'columna-inexistente)))
```

**Unir: sin repetidas, ni siquiera de una misma tabla.** Un primer intento junta las filas con
`append`. Con las novelas y los libros de ferreyra del barrio da cinco filas, y el 101 y el 103
aparecen dos veces. Un segundo intento usa la `union` de la sección 3.8 sobre las listas de filas:
da tres filas, bien. Pero con la proyección de los autores y la tabla vacía devuelve las ocho filas
de la proyección, con los autores repetidos: la `union` de la 3.8 supone que recibe conjuntos, y
solo saca lo que se repite **entre** las dos listas. Una proyección no es un conjunto. La solución
junta las filas con `append` y saca las repetidas de todo, con `sin-repetidas`, que saltea una fila
si vuelve a aparecer más adelante, como `sin-repetidos` de la sección 3.9. Antes, compara los
esquemas con `equal?`, que mira también el orden.

::: solucion 8-4-01
:::

**Lo que Verificar no ve.** El orden de las filas de la unión: las pruebas las comparan como
conjuntos, así que `sin-repetidas`, que deja la última aparición de cada fila, y una versión que deje
la primera están igual de bien. Sí ve que no haya filas repetidas, porque compara también la
cantidad.

**Otras soluciones.** *How to Design Programs* también recibe los nombres de las columnas, pero su
versión final los convierte primero en una lista de booleanos, una marca por columna: la marca es
`#t` si la columna queda. Es la proyección del ejercicio 5-6-35: las marcas se calculan una vez, a
partir del esquema, y cada fila, y el esquema mismo, se filtran con ellas recorriendo la fila y las
marcas a la vez. El orden de la tabla se obtiene sin más trabajo, porque se recorre la fila.
Comparada con la de nombres, se ahorra buscar la posición de cada columna en cada fila (el ejercicio
8-4-03 cuenta cuánto), pero no se puede usar para cambiar el orden de las columnas (el ejercicio
8-4-04).

::: solucion 8-4-01 con-marcas
:::

La unión con un plegado: cada fila se agrega delante de las que quedaron del resto, salvo que ya
esté entre ellas. Es la misma idea que `sin-repetidas`, con el patrón de la sección 5.6.

::: solucion 8-4-01 con-plegado
:::

**Referencias.** Las tres operaciones son las de las bases con esquema de *How to Design Programs*
(ejercicios 405, 408 y 410 de su cuarta parte). `filtrar` y `todos?` son de la sección 5.4;
`pertenece?`, de la 3.2; la unión de conjuntos, de la 3.8; `sin-repetidos`, de la 3.9.

## Ejercicio 8-4-02 — Reunir dos tablas {#ejercicio-8-4-02}

**Ejemplos primero.** Con las tablas chicas del enunciado, `a` = `((clave x) (1 a) (2 b) (1 c))` y
`b` = `((y clave) (p 1) (q 3) (r 1))`:

| Llamada | Valor |
|---|---|
| `(reunion 'clave a b)` | `((clave x y) (1 a p) (1 a r) (1 c p) (1 c r))`, en algún orden |
| `(reunion 'x a b)` | `columna-inexistente` |
| `(tabla-esquema (prestamos-completos biblioteca-del-barrio))` | `(numero nombre barrio codigo salida devolucion titulo autor anio genero)` |
| `(length (tabla-filas (titulos-por-socio biblioteca-del-barrio)))` | `10` |
| `(titulos-leidos-en 'candioti biblioteca-del-barrio)` | `((titulo) ("El faro de arena") ("Historia de un puerto") …)`, cuatro títulos |

**Primero, un caso más simple.** Si cada fila de la primera tabla coincidiera con una sola de la
segunda, reunir sería traducir: buscar esa fila por el valor de la columna, como `valor-de` en la
sección 3.9, y agregar sus otras celdas. La reunión general cambia esa búsqueda por un `filtrar`,
porque una fila puede coincidir con varias o con ninguna.

**La reunión, en tres pasos.** Primero, dónde está la columna en cada tabla: `k1` en la primera y
`k2` en la segunda, con `posicion-de-columna`; si alguna es `#f`, la respuesta es
`columna-inexistente`. Segundo, el esquema nuevo: el de la primera, seguido del de la segunda sin la
posición `k2`. Para sacar un elemento de una lista por su posición alcanza una recursión corta,
`sin-posicion`, que sirve para el esquema y para cada fila. Tercero, las filas: para cada fila `f1`
de la primera tabla, las filas de la segunda que coinciden con ella, cada una pegada a `f1`.

Un primer intento usa una sola posición para las dos tablas, la de la primera:

```scheme sin-ejecutar
(filtrar (lambda (f2) (equal? (list-ref f1 k1) (list-ref f2 k1)))
         (tabla-filas t2))
```

Con los préstamos y los libros, por `codigo`, funciona: el código es la primera columna de las dos.
Con los socios y los préstamos, por `numero`, no: el número es la primera columna de los socios y la
segunda de los préstamos, así que la comparación mira el número del socio contra el código del
libro, y casi nunca coinciden. Cada tabla tiene su posición.

Las filas que coinciden con `f1` salen con `filtrar`, y cada una se pega a `f1` con `map` y
`append`. Eso da una **lista de filas por cada fila de la primera tabla**: si se juntan con `map`,
el resultado es una lista de listas de filas, un nivel de más. Hay que concatenarlas, y un plegado
por la derecha lo hace: cada `f1` pone sus filas delante de las del resto, con `append`.

```scheme sin-ejecutar
(plegar-derecha
 (lambda (f1 resto)
   (append (map (lambda (f2) (append f1 (sin-posicion k2 f2)))
                (filtrar (lambda (f2) (equal? (list-ref f1 k1) (list-ref f2 k2)))
                         (tabla-filas t2)))
           resto))
 '()
 (tabla-filas t1))
```

Con la clave 1 repetida en las dos tablas chicas, cada una de las dos filas de `a` encuentra dos de
`b`, y salen las cuatro combinaciones. Con una fila que no encuentra ninguna, `filtrar` da la lista
vacía, y esa fila no aporta nada: por eso una reunión sin coincidencias es el esquema solo.

**Las consultas de la etapa.** `prestamos-completos` es la expresión del texto: socios con préstamos
por `numero`, y eso con libros por `codigo`. El orden de las reuniones decide el orden de las
columnas, y el enunciado lo fija empezando por los socios. `titulos-por-socio` es una proyección de
esa tabla, y hereda su límite: un socio sin préstamos no está en ninguna fila (la prueba lo
comprueba con Diego Funes en la base del barrio). `titulos-leidos-en` elige las filas del barrio, proyecta el título y saca las repetidas:
en la base escolar, los socios de centro tienen nueve préstamos, pero dos libros los llevaron las dos
socias, y quedan siete títulos. Sacar las repetidas no necesita otra función: la unión con la tabla
vacía del mismo esquema deja cada fila una sola vez.

::: solucion 8-4-02
:::

**Lo que Verificar no ve.** El orden de las filas y la manera de armarlas: las pruebas comparan las
filas como conjuntos, y el esquema en orden. Tampoco ve si `prestamos-completos` se calcula una o
dos veces en una misma consulta.

**Otras soluciones.** La reunión con recursión, sin plegado: `pares-de-una-fila` recorre la segunda
tabla para una fila de la primera, y `filas-reunidas` recorre la primera y concatena.

::: solucion 8-4-02 con-recursion
:::

`titulos-leidos-en` eligiendo primero los socios del barrio y reuniendo después. El resultado es el
mismo, porque la selección solo mira una columna de los socios, y la reunión no la cambia; pero las
reuniones comparan muchos menos pares de filas: en la base escolar, la primera compara 2 socios de
centro con los 25 préstamos, en lugar de los 7 socios. Elegir antes de reunir es la primera regla de
los programas que ejecutan consultas de SQL.

::: solucion 8-4-02 seleccion-primero
:::

**Referencias.** La reunión generaliza la del ejercicio 411 de la cuarta parte de *How to Design
Programs*, que traduce la última columna de la primera base con la segunda. `plegar-derecha` es de la
sección 5.6.

## Ejercicio 8-4-06 — Relaciones y funciones {#ejercicio-8-4-06}

Cada afirmación se decide con la tabla de equivalencias de la sección: una función por extensión es
una tabla cuya clave no se repite, y aplicarla es buscar por la clave. Las falsas confunden una
relación cualquiera con una función, o una búsqueda por la clave con una búsqueda por otra columna.

::: solucion 8-4-06
:::

## Ejercicio 8-4-03 — Sacar un cálculo de la recursión {#ejercicio-8-4-03}

**Ejemplos primero.** Con `libros` la tabla de libros del barrio, de ocho filas, y `t100` una tabla
de 100 filas y tres columnas:

| Llamada | Valor |
|---|---|
| `(cdr (fila-por-fila-contada '(titulo anio) libros))` | `16` |
| `(cdr (con-posiciones-contada '(titulo anio) libros))` | `2` |
| `(cdr (fila-por-fila-contada '(n cuadrado) t100))` | `200` |
| `(cdr (con-posiciones-contada '(n cuadrado) t100))` | `2` |
| `(cdr (fila-por-fila-contada '(codigo) (crea-tabla esquema-de-prestamos '())))` | `0` |
| `(cdr (con-posiciones-contada '(codigo) (crea-tabla esquema-de-prestamos '())))` | `1` |

**Qué cambia entre una fila y otra.** En `proyeccion-fila-por-fila`, la `lambda` que recibe cada
fila calcula `(posiciones columnas esquema)`. Ni `columnas` ni `esquema` dependen de la fila: el
cálculo da lo mismo en todas, y se repite una vez por fila. Sacarlo de la `lambda` es darle un nombre
con un `let` afuera, antes del `map`; la `lambda` usa el nombre:

```scheme sin-ejecutar
(let ((lugares (posiciones columnas esquema)))
  (crea-tabla columnas
              (map (lambda (fila) (celdas-en fila lugares))
                   (tabla-filas tabla))))
```

Conviene no llamarlo `posiciones`: adentro del `let`, ese nombre taparía a la función, y una lista y
una función con el mismo nombre se leen mal.

**Contar.** Una versión contada devuelve un par, y la cuenta tiene que viajar con el resultado. Para
la versión fila por fila, eso pide una recursión sobre las filas que devuelva el par
`(filas . cuantas)`: con la lista vacía, `(() . 0)`; con una fila, se piden las posiciones con
`posiciones-contadas`, se proyecta la fila con ellas, y se suma su cuenta a la del resto. Un primer
intento sin pares, que use `map` y calcule la cuenta aparte como `(* (length filas) (length
columnas))`, da los números bien, pero no cuenta: escribe la fórmula que se quería averiguar. La
versión con las posiciones afuera llama a `posiciones-contadas` una vez, y su cuenta es la de esa
llamada.

Con f filas y c columnas, la primera calcula f · c posiciones, y la segunda, c. Con la tabla sin
filas, la primera no calcula ninguna y la segunda calcula las c igual: sacar un cálculo de la
recursión cuesta un poco más cuando la recursión no hace ninguna vuelta.

::: solucion 8-4-03
:::

**Lo que Verificar no ve.** Si la cuenta sale de las llamadas a `posiciones-contadas` o de una
fórmula: las pruebas solo miran los números y la tabla.

**Otras soluciones.** Las filas contadas con un plegado que lleva el par `(filas . cuantas)`.

::: solucion 8-4-03 con-plegado
:::

**Referencias.** El ejercicio 406 de la cuarta parte de *How to Design Programs* pide sacar de su
proyección un cálculo de la misma clase: allí, la lista de los nombres del esquema, que se vuelve a
armar en cada fila. Contar pasos con funciones que devuelven la cuenta junto con el resultado es lo
que hace la sección 3.10.

## Ejercicio 8-4-05 — Talles y factura {#ejercicio-8-4-05}

**El modelo.** *Drawing Programs* pide primero dibujar el modelo del problema. Las tres tablas y la
medida que las une:

```mermaid
erDiagram
    PRENDA }o--|| MEDIDA : "decide su talle con"
    TALLE }o--|| MEDIDA : "es un rango de"
    MEDIDA-DEL-CLIENTE }o--|| MEDIDA : "es un valor de"
    PRENDA {
        simbolo prenda PK
        simbolo medida FK
        natural precio
    }
    TALLE {
        simbolo medida FK
        simbolo talle
        natural desde
        natural hasta
    }
    MEDIDA-DEL-CLIENTE {
        simbolo medida PK
        natural valor
    }
```

La medida no es una tabla: es la columna que las otras tres comparten, y por eso es la columna por la
que se reúnen. La clave de los talles son dos columnas juntas, la medida y el talle.

**Ejemplos primero.** Con las tablas del bloque:

| Llamada | Valor |
|---|---|
| `(talle-para 'pecho 95 talles)` | `m` |
| `(talle-para 'pecho 84 talles)` | `s`: los extremos cuentan |
| `(talle-para 'cuello 44 talles)` | `sin-talle` |
| `(talles-del-cliente medidas-de-lucia talles)` | `((medida valor talle) (pecho 95 m) (cuello 37 s) (cintura 80 m))` |
| `(talles-del-cliente medidas-de-tomas talles)` | `((medida valor talle) (pecho 112 xl) (cintura 90 l))` |
| `(factura '(campera camisa pantalon) medidas-de-lucia prendas talles)` | `((prenda talle precio) (campera m 58000) (camisa s 24000) (pantalon m 36000))` |
| `(total-de-factura (factura '(campera camisa remera) medidas-de-tomas prendas talles))` | `72000` |

**El talle de una medida.** Elegir las filas de los talles de esa medida cuyo rango abarca el valor,
con `<=` de tres argumentos, que pregunta si los tres números están en orden. Si no queda ninguna,
`sin-talle`; si no, el talle de la primera.

**Los talles del cliente, con una reunión.** La reunión de las medidas del cliente con los talles por
`medida` pega a cada medida **todos** los talles de esa medida: el pecho de Lucía, 95, sale cuatro
veces, con los rangos de s, m, l y xl. Mirado así, el talle que corresponde es el de la fila cuyo
rango abarca el valor, y eso es una selección; la proyección deja `(medida valor talle)`. Una
medida sin talle, como el cuello de Tomás, no pasa la selección y no aparece.

**La factura.** Para cada prenda de la compra, su fila de la tabla de prendas, reunida por `medida`
con los talles del cliente, da a lo sumo una fila, con el precio y el talle. Si no da ninguna, la
prenda no va: o no está en la tabla de prendas, o el cliente no tiene talle para su medida. Las
líneas se arman con un plegado sobre la compra, para que queden en su orden y para poder saltear las
que no van. Una prenda repetida en la compra da dos líneas.

Hay una ambigüedad en el enunciado de *Drawing Programs*: qué hacer con una prenda sin talle. Este
enunciado la deja fuera; otra tienda la anotaría con el talle `sin-talle` y precio 0, o avisaría
con un error.

::: solucion 8-4-05
:::

**Lo que Verificar no ve.** Si `talles-del-cliente` usa una reunión, como pide el enunciado: las
pruebas solo comparan las tablas, y las filas como conjuntos.

**Otras soluciones.** Sin reunión: para cada medida del cliente, `talle-para`; y la factura con
búsquedas, una por dato, como `valor-de` de la sección 3.9. Es la vista funcional de la sección: la
tabla de prendas usada como una función de la prenda a su medida y su precio.

::: solucion 8-4-05 sin-reunion
:::

**Referencias.** El problema de los talles es del capítulo 6 de *Drawing Programs*, y los ejercicios
1, 2 y 5 de su capítulo 7 piden el modelo, la generalización con otras medidas y el precio, y la
factura. La sección 3.9 ya menciona la tabla de talles: unos pocos rangos de medidas, cada uno con
su talle.

## Ejercicio 8-4-04 — Reordenar las columnas {#ejercicio-8-4-04}

**Ejemplos primero.** Con `socios` la tabla de socios del barrio:

| Llamada | Valor |
|---|---|
| `(reordenada '(barrio numero nombre) socios)` | `((barrio numero nombre) (candioti 1 "Ana Lucero") …)` |
| `(reordenada '(barrio nombre) socios)` | `faltan-columnas` |
| `(reordenada '(nombre telefono) socios)` | `columna-inexistente` |
| `(proyeccion-en-orden '(nombre numero) socios)` | `((nombre numero) ("Ana Lucero" 1) …)` |
| `(proyeccion-en-orden '(nombre telefono) socios)` | `columna-inexistente` |

**Qué se escribe primero.** Las dos funciones arman la tabla de la misma manera: el esquema es la
lista de nombres tal cual, y cada fila nueva tiene la celda de cada nombre, en el orden de la lista.
`reordenada` solo agrega una pregunta, si la lista nombra todas las columnas. Entonces conviene
escribir primero `proyeccion-en-orden`, aunque el enunciado la pida segunda, y definir `reordenada`
con ella. La pista de *How to Design Programs* es `list-ref`: la posición de cada nombre se busca
una vez, y cada fila nueva es la lista de las celdas en esas posiciones, como en el ejercicio 8-4-03.

**El orden de las preguntas.** Con `'(titulo editorial)` en la tabla de libros pasan las dos cosas a
la vez: `editorial` no es una columna, y faltan cuatro. El enunciado dice cuál gana: primero se
pregunta si cada nombre existe, y solo después si falta alguno. Un `cond` con las preguntas en ese
orden lo dice tal cual.

**La ambigüedad de la lista que no nombra todas.** *How to Design Programs* pregunta qué cambiar si la
lista nombra menos columnas que la tabla. Hay dos respuestas razonables: es un error, porque reordenar
no debería perder datos (`reordenada`), o las otras se dejan fuera (`proyeccion-en-orden`). La
segunda es una proyección que además ordena. La diferencia con `proyeccion-de-columnas` del ejercicio
8-4-01 es el orden: aquella sigue el de la tabla, y esta el de la lista.

::: solucion 8-4-04
:::

**Lo que Verificar no ve.** Si las posiciones se calculan una vez o en cada fila, ni si `reordenada`
usa `proyeccion-en-orden`.

**Otras soluciones.** Cada celda con `valor-en-columna`, que busca la posición en cada fila: más
corta, y con el costo que mide el ejercicio 8-4-03. `reordenada` pregunta por las columnas que faltan
comparando largos: si cada nombre es una columna y ninguno se repite, la lista nombra todas las
columnas cuando tiene tantos nombres como el esquema.

::: solucion 8-4-04 con-valor-en-columna
:::

**Referencias.** El ejercicio 409 de la cuarta parte de *How to Design Programs*. `list-ref` es de la
sección 1.3.
