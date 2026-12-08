---
search: false
---

# Soluciones de la sección 5.4

Soluciones de los ejercicios de la sección «[5.4 Filtrar](./seccion-5-4.md)» del
[capítulo 5](./index.md): el ★ del texto y los de su [práctica](./practica-5-4.md), en el orden
de la práctica.

## Ejercicio 5-4-01 — particion y rechazados, con filtrar {#ejercicio-5-4-01}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(filtrar even? '(1 2 3 4 5 6))` | `(2 4 6)` |
| `(filtrar negative? '(1 2 3))` | `()` |
| `(rechazados even? '(1 2 3 4 5 6))` | `(1 3 5)` |
| `(rechazados number? '(1 2))` | `()` |
| `(particion 5 '(7 2 5 9 1))` | `((2 1) 7 5 9)` |
| `(particion 0 '(1 2))` | `(() 1 2)` |

El par `((2 1) . (7 5 9))` se escribe `((2 1) 7 5 9)`, como en el ejercicio 3-5-32: el `cdr` es una
lista, y el punto desaparece.

**A.** Los casos salen de la forma de la lista: la vacía, y un par cuyo primer elemento cumple `p` o
no la cumple. Es el molde «filtrar» de la sección 3.5, con `p` en lugar de la pregunta fija:

- la vacía no tiene ningún elemento que cumpla: `'()`;
- si `(p (car l))`, el primero va delante de los del resto que cumplen;
- si no, quedan solo los del resto que cumplen.

En los dos últimos casos, «los del resto que cumplen» es `(filtrar p (cdr l))`: la llamada recursiva
recibe el mismo `p`, como `mapeo` pasaba la misma `f`. Olvidarlo, `(filtrar (cdr l))`, da un error de
cantidad de argumentos en la segunda vuelta.

**B.** Un elemento no cumple `p` cuando `(p x)` es `#f`, es decir, cuando cumple
`(lambda (x) (not (p x)))`. Esa `lambda` es el predicado contrario, y `filtrar` hace el resto:

```scheme sin-ejecutar
(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))
```

La `lambda` ve `p` porque está escrita dentro de `rechazados`. Un error frecuente es pasarle a
`filtrar` el resultado de `not` en lugar de una función: `(filtrar (not p) l)`. Como `p` es un
procedimiento, y todo lo que no es `#f` cuenta como verdadero, `(not p)` es `#f`, un booleano, y
`filtrar` falla al aplicarlo al primer elemento.

**C.** La primera lista son los elementos de `l` que cumplen «es menor que `x`», y la segunda, los que
no la cumplen: los mayores o iguales. La pregunta es una sola, con nombre en un `let`, y sirve para
las dos listas:

::: solucion 5-4-01
:::

Las dos listas conservan el orden de `l`, porque `filtrar` lo conserva. El ejercicio 3-5-32 necesitaba
un `let` para armar las dos listas en una sola pasada; aquí cada una es una línea.

**El ordenamiento rápido.** Con esta `particion`, el ordenamiento de la sección 3.10 no cambia:

```scheme
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(define (rechazados p l)
  (filtrar (lambda (x) (not (p x))) l))

(define (particion x l)
  (let ((menor-que-x? (lambda (y) (< y x))))
    (cons (filtrar menor-que-x? l)
          (rechazados menor-que-x? l))))

(define (ordenada-por-particion l)
  (if (null? l)
      '()
      (let ((partes (particion (car l) (cdr l))))
        (append (ordenada-por-particion (car partes))
                (cons (car l) (ordenada-por-particion (cdr partes)))))))

(ordenada-por-particion '(5 2 8 1 9 3 7))
```

**Ambigüedades del enunciado.** La cátedra llama `partir` a esta función y devuelve una lista de dos
listas, los menores y los **mayores**, sin los iguales al valor: `(partir 5 '(3 8 1 9 5 2))` da
`((3 1 2) (8 9))`. El curso sigue al ejercicio 3-5-32, con los iguales en la segunda lista, para que
el ordenamiento rápido no pierda los repetidos.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si `rechazados` y `particion` se
llaman a sí mismas. Las versiones recursivas de abajo pasan las mismas pruebas, y la consigna pide
otra cosa; eso se revisa leyendo.

**Otras soluciones.** Con dos preguntas, `<` para una lista y `>=` para la otra, sin `rechazados`.
Es igual de corta, pero las dos preguntas tienen que ser exactamente contrarias, y nada lo asegura:
con `<` y `>` se perderían los iguales.

::: solucion 5-4-01 dos-preguntas
:::

Y las versiones de primer orden, sin `filtrar` (Formato 9: la misma función con y sin orden superior).
`rechazados` es el molde con las dos ramas cambiadas de lugar, como `sin-numeros` del ejemplo
3-5-filtrar; `particion` es la del ejercicio 3-5-32, que recorre la lista una sola vez. La de
`filtrar` la recorre dos veces, una por cada lista: es más fácil de leer, y la diferencia solo importa
con listas largas.

::: solucion 5-4-01 de-primer-orden
:::

**Referencias.** El molde «filtrar» es de la sección 3.5; la partición, del ejercicio 3-5-32, y el
ordenamiento rápido, del ejemplo 3-10-rapido. El ejercicio 5-3-26 escribe el ordenamiento rápido con
el comparador como argumento, usando `filtrar`. En la sección 5.5, `complemento` da el predicado
contrario de `p`, y con él `rechazados` es `(filtrar (complemento p) l)` (ejercicio 5-5-08).

## Ejercicio 5-4-02 — Filtrar listas de listas y de números {#ejercicio-5-4-02}

**Ejemplos primero.** Antes de escribir, conviene decir qué tiene que dar cada pedido con los datos
del bloque:

| Pedido | Valor |
|---|---|
| las listas no vacías de `compras` | `((pan leche) (yerba) (queso pan fideos))` |
| cuántos ceros tiene `lecturas` | 4 |
| ¿todas las listas de `compras` están vacías? | `#f` |
| los símbolos de `mezcla` | `(siete nada)` |

**Qué se pregunta a cada elemento.** Cada fila es un filtro, y lo único que hay que decidir es la
pregunta: qué tiene que cumplir un elemento para quedarse. Muchas ya están escritas en R5RS.

- **Las listas no vacías.** Una lista no vacía es un par, así que la pregunta es `pair?`:
  `(filtrar pair? compras)`. Con una `lambda` se escribe la misma pregunta con más palabras,
  `(filtrar (lambda (l) (not (null? l))) compras)`, y da lo mismo.
- **Contar.** `filtrar` devuelve una lista, no un número: para saber cuántos cumplen, se filtra y
  después se mide, `(length (filtrar zero? lecturas))`. Los ceros que quedan son `(0 0 0 0)`, y
  su largo es 4. Con la pregunta negada, `(lambda (x) (not (zero? x)))`, quedan las otras 5: entre
  las dos cuentas está la lista entera, como en la prueba «entre los dos están todos» del ★ 5-4-01.
- **Los conjuntos no vacíos.** Es la misma expresión que para las compras. MacLennan lo pregunta
  aparte, para conjuntos finitos, pero en el curso un conjunto es una lista sin repetidos
  (sección 3.8) y el conjunto vacío es `()`: a `filtrar` no le importa qué hay adentro de cada
  elemento, solo la respuesta de la pregunta.
- **¿Todas vacías?** Es `todos?` con `null?`: `(todos? null? compras)` da `#f` en cuanto mira la
  primera lista, que tiene pan y leche, y `(todos? null? feriados)` da `#t`. `(alguno? null? compras)`
  pregunta lo otro: si hay algún día sin compras.
- **Por tipo.** `symbol?`, `string?`, `number?` y `pair?` son predicados de tipo (secciones 1.2 y 1.3), y
  cada uno deja los suyos.

::: solucion 5-4-02
:::

**Una versión que falla.** Cambiar `filtrar` por `map` da una respuesta por elemento, no los
elementos que cumplen: `(map zero? lecturas)` es `(#f #t #f #t #t #f #f #t #f)`, una lista de
booleanos del mismo largo que `lecturas`, y su `length` es 9, no 4.

**Ambigüedades.** «Cuántos ceros» se lee con números exactos: con `zero?` o `=`, una lectura `0.0`
también contaría, y con `(lambda (x) (equal? x 0))` no. Los datos del bloque son enteros, así que
las tres dan lo mismo. En la `mezcla`, `#t` no es un símbolo, aunque se escriba con una letra, y
`""` sí es una cadena, aunque no tenga ningún carácter.

**Lo que Verificar no ve.** Cada fila compara el valor de la expresión con el valor esperado. No ve
si la expresión usa recursión, ni si es una lista escrita a mano, como
`'((pan leche) (yerba) (queso pan fideos))`: las dos dan ✓. Que la respuesta sea un filtro se revisa
leyendo.

**Referencias.** `filtrar`, `alguno?` y `todos?` son los ejemplos de la sección. La sección 5.5
encadena un filtro con otra función, como `length` aquí, y lo llama una tubería; la 5.6 cuenta sin
filtrar, con un plegado.

## Ejercicio 5-4-03 — Inventarios con filtrar {#ejercicio-5-4-03}

**Ejemplos primero.** Con el inventario `almacen` del bloque:

| Llamada | Valor (los nombres, con `map articulo-nombre`) |
|---|---|
| `(baratos almacen)` | `(pan tomate)`: los fideos cuestan 1000, que no es menos que 1000 |
| `(por-encima-de 4000 almacen)` | `(asado pollo)` |
| `(por-encima-de 1000 almacen)` | `(yerba asado leche pollo)` |
| `(sin-el-articulo 'pan almacen)` | los otros seis, en su orden |
| `(sin-carne? almacen)` | `#f`: hay asado y pollo |

**La versión de primer orden, primero.** `baratos` es el molde «filtrar» de la sección 3.5, con la
pregunta escrita adentro de la recursión, como `deudores` en el ejemplo
[5-4-filtrar](./seccion-5-4.md):

```scheme sin-ejecutar
(define (baratos inventario)
  (cond ((null? inventario) '())
        ((< (articulo-precio (car inventario)) 1000)
         (cons (car inventario) (baratos (cdr inventario))))
        (else (baratos (cdr inventario)))))
```

Las seis funciones de primer orden están completas en la alternativa `de-primer-orden`, de abajo.
Todas tienen la misma forma: solo cambian la pregunta y lo que se hace cuando se cumple. Esa
pregunta es lo único que hay que escribir cuando se usa `filtrar`.

**A y B. Una pregunta fija y una que ve un parámetro.** La pregunta de `baratos` no depende de nada
más que del artículo: `(lambda (a) (< (articulo-precio a) 1000))`. La de `por-encima-de` compara con
el `precio` que recibe la función; la `lambda` está escrita adentro del cuerpo de `por-encima-de`, y
por eso ve ese parámetro, como `hasta-la-altura` del ejemplo [5-4-filtrar](./seccion-5-4.md). Con
4000, la pregunta es «¿cuesta más de 4000?»; con 1000, «¿más de 1000?». Una solución que escribe
4000 adentro de la `lambda` pasa la primera prueba y falla la segunda, que usa otro precio.

**C. La pregunta, negada.** Los que quedan son los que **no** se llaman así. La versión que olvida
el `not` devuelve justo lo contrario, los artículos retirados:

```scheme sin-ejecutar
(define (sin-el-articulo nombre inventario)
  (filtrar (lambda (a) (eq? (articulo-nombre a) nombre)) inventario))
```

Si el nombre está dos veces, se van las dos: `filtrar` mira cada artículo. Es la diferencia con
`quitado-segun` del ejercicio 5-1-10, que quita solo la primera aparición.

**D. Una pregunta que devuelve una lista.** `(member x b)` devuelve la cola de `b` que empieza en
`x`, o `#f`. Para `filtrar` alcanza: el `cond` de `filtrar` toma como verdadero todo lo que no es
`#f`. Es la `interseccion` del ejemplo [5-4-filtrar](./seccion-5-4.md), con `member` en lugar de
`pertenece?`.

**E. ¿Ninguno?** «Ningún artículo es de carne» es «todos son de otro rubro»: `todos?` con la
pregunta negada. Con el inventario vacío da `#t`, porque no hay ningún artículo que falle, como
`todos?` con la lista vacía en el ejemplo [5-4-alguno-y-todos](./seccion-5-4.md). La misma pregunta
dicha al revés, «no hay alguno de carne», es `(not (alguno? … ))`, en la alternativa
`con-rechazados`.

**F. Contar con un filtro.** Cuántas veces aparece una palabra es el largo del filtro «igual a esa
palabra»: `apariciones`. Lo que hay que mirar es **en qué lista** se cuenta. La `lambda` de
`sin-las-frecuentes` ve el parámetro `palabras`, la lista entera, y cuenta en ella. La versión
recursiva que cuenta en lo que queda por recorrer se equivoca:

```scheme sin-ejecutar
(define (sin-las-frecuentes k palabras)
  (cond ((null? palabras) '())
        ((<= (apariciones (car palabras) palabras) k)
         (cons (car palabras) (sin-las-frecuentes k (cdr palabras))))
        (else (sin-las-frecuentes k (cdr palabras)))))
```

Con `(el sol y el mar y el viento)` y `k` igual a 2, el primer `el` se cuenta tres veces y se va,
pero el segundo se cuenta en `(el mar y el viento)`, donde está dos veces, y queda: el resultado es
`(sol y el mar y el viento)`. La alternativa `de-primer-orden` lo arregla con un `let` con nombre
que baja por `resto` y cuenta siempre en `palabras`.

::: solucion 5-4-03
:::

**Una ambigüedad.** «Más de `k` veces» deja las que aparecen exactamente `k` veces: con `k` igual a
2, la `y` de la oración queda. Con `k` igual a 0 no queda ninguna palabra, porque todas aparecen al
menos una vez. La fuente, de *The Scheme Programming Language*, imprime la cuenta de cada palabra;
aquí la función devuelve la lista filtrada, sin imprimir nada.

**Lo que Verificar no ve.** Que no haya recursión: las pruebas comparan valores, y las funciones de
primer orden los dan iguales. Tampoco ve si `sin-carne?` usa `todos?` o `alguno?`.

**Otras soluciones.** Las seis de primer orden, cada una con su recursión:

::: solucion 5-4-03 de-primer-orden
:::

Con `rechazados`, del ejercicio [5-4-01](./seccion-5-4.md), las preguntas que se escribían negadas
se escriben derechas: se rechazan los que cuestan 1000 o más, los que se llaman así, los que **no**
están en `b`. Elegir entre `filtrar` con `not` y `rechazados` es elegir qué pregunta se lee mejor.

::: solucion 5-4-03 con-rechazados
:::

**Un artículo con otros campos.** Los ejercicios 4-1-09 y 5-3-18 también tienen un `crea-articulo`,
con otros campos: cada bloque es autónomo y trae el suyo.

**Referencias.** Las bases de datos de los ejercicios 3-9-32 y 3-9-33 se consultaban con una
recursión para cada pregunta. Con `filtrar`, la consulta `de-origen` de 3-9-33, los nombres de los
cafés de un origen, es un filtro seguido de un `map`:

```scheme sin-ejecutar
(define (de-origen base origen)
  (map cafe-nombre
       (filtrar (lambda (c) (equal? (cafe-origen c) origen)) base)))
```

Y `que-cumplen` de 3-9-32 es `filtrar` con la pregunta `cumple?` sobre las preferencias de cada
colono, seguido de `map car` para quedarse con los nombres. Encadenar un filtro y un `map` es lo
que la sección 5.5 llama una tubería.

## Ejercicio 5-4-04 — Predecir y completar filtros {#ejercicio-5-4-04}

**Tres cosas que deciden las filas.**

- **Qué cuenta como verdadero.** `filtrar` se queda con un elemento cuando la pregunta da cualquier
  valor que no sea `#f`. Con la pregunta `(lambda (x) x)`, la identidad, el elemento mismo es la
  respuesta: la cadena vacía, la lista vacía, el 0 y un procedimiento se quedan, y solo `#f` se va.
  En otros lenguajes, como Python, la cadena vacía y el 0 cuentan como falsos; en Scheme, no
  (sección 1.6).
- **Qué devuelven `alguno?` y `todos?`.** Las dos terminan en un `or` o en un `and`, y esas formas
  devuelven el valor que decidió, no siempre `#t`. `alguno?` devuelve la primera respuesta que no
  es `#f`: con `member` como pregunta, es una cola de la lista, `(c d)`. `todos?` devuelve la
  respuesta de la vacía, `#t`, cuando todos cumplen, porque el último `and` es con ella.
- **Hasta dónde mira cada una.** `alguno?` se detiene en el primero que cumple, y `todos?` en el
  primero que falla; `filtrar` mira todos los elementos, siempre. Por eso, con `(1 5 a)`, `alguno?`
  responde sin comparar el símbolo `a` con 3, y `filtrar` llega a `(> 'a 3)` y da un error.

::: solucion 5-4-04
:::

**B. Completar la pregunta.** Se mira la sublista pedida y se busca qué tienen en común sus
elementos que **no** tengan los demás. En `(12 30 18)` faltan 5, 7 y 0: los que quedan son los
mayores que 10. En `(12 30 18 0)` está el 0, que no es mayor que 10: ahora es la paridad. Para
`(5 7)` hay dos caminos, `odd?` con `filtrar` o `even?` con `rechazados`: la misma pregunta al
revés.

**Ambigüedades.** Más de una pregunta da la misma sublista con estos datos: para `(12 30 18)` sirve
cualquier umbral entre 7 y 11, y `(lambda (x) (< 0 x 10))` da `(5 7)` igual que `odd?`. Con otros
datos darían sublistas distintas; la fila acepta cualquiera que dé la sublista pedida con los datos
del bloque.

**Lo que Verificar no ve.** En la parte B se compara el valor de la expresión: una sublista escrita
a mano, `'(12 30 18)`, también da ✓, y lo mismo una pregunta que solo acierta con estos números.
Que la respuesta sea un filtro con una pregunta razonable se revisa leyendo.

**Referencias.** `alguno?` y `todos?` con la lista vacía están en el ejemplo
[5-4-alguno-y-todos](./seccion-5-4.md), y `rechazados`, en el ★ 5-4-01. Que solo `#f` es falso, y que `member` devuelve una cola, vienen
de la sección 1.6. El ejercicio 5-4-09 vuelve sobre
«hasta dónde mira»: el primero que cumple, sin recorrer de más.

## Ejercicio 5-4-05 — Contar, sumar y rechazar {#ejercicio-5-4-05}

**Ejemplos primero.**

| Llamada | Lo que deja el filtro | Valor |
|---|---|---|
| `(cuantos-cumplen odd? '(3 8 5 1))` | `(3 5 1)` | 3 |
| `(cuantos-cumplen negative? '())` | `()` | 0 |
| `(suma-de-los-que-cumplen even? '(3 10 4 7 6))` | `(10 4 6)` | 20 |
| `(suma-de-los-que-cumplen odd? '(2 4 6 8))` | `()` | 0 |
| `(total-del-mes 4 ventas precios)` | las dos ventas de abril | 150000 |

La columna del medio es la idea de las cuatro funciones: primero se filtra, y después se mide o se
suma lo que quedó.

**A y B. Primero, la versión de primer orden.** Contar los elementos que cumplen `p` ya se hizo con
recursión: es `cuantos-cumplen` del ejercicio 5-1-17, el molde «filtrar» de la sección 3.5 en el que
el elemento que cumple suma 1 en lugar de ir a la lista. Sumar los que cumplen es lo mismo, sumando
el elemento en lugar del 1. Esas dos versiones son la alternativa `de-primer-orden`, de abajo.

Con `filtrar`, la recursión ya está escrita: lo que queda es decir qué se hace con la lista filtrada.
Para contar, su largo; para sumar, `apply +`, que con la lista vacía da 0, como pide el enunciado.

```scheme
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(filtrar odd? '(3 8 5 1))                     ; ⇒ (3 5 1)
(length (filtrar odd? '(3 8 5 1)))            ; ⇒ 3
(apply + (filtrar even? '(3 10 4 7 6)))       ; ⇒ 20
(apply + (filtrar odd? '(2 4 6 8)))           ; ⇒ 0
```

Una versión que falla usa `map` en lugar de `filtrar`: `(map odd? '(3 8 5 1))` da
`(#t #f #t #t)`, una respuesta por elemento, y su largo es 4, el de la lista entera. `map` no deja
afuera a nadie; `filtrar` sí.

**C. Una pregunta que ve el dato.** `contiene?` es la función del ejemplo 3-1-plantilla, que se
escribió con un `or` y una recursión. `alguno?` tiene esa forma, con la pregunta como argumento. La
pregunta es «¿este elemento es igual a `x`?», y como depende de `x`, es una `lambda` escrita dentro
de `contiene?`: `(lambda (y) (equal? y x))`. Con `eq?` en lugar de `equal?`, la prueba con cadenas,
`(contiene? "dos" '("uno" "dos"))`, puede fallar, porque dos cadenas iguales no son necesariamente el
mismo objeto.

**D. El total según una pregunta.** La solución del ejercicio 3-9-38 anunció esta abstracción:
`total-del-mes` y `total-del-vendedor` eran la misma recursión, y solo cambiaba la pregunta. Aquí la
pregunta es un parámetro, y el total se arma en tres pasos: las ventas que cumplen, el importe de cada
una, y la suma.

```scheme sin-ejecutar
(define (total-segun pregunta ventas precios)
  (apply + (map (lambda (v) (importe v precios))
                (filtrar pregunta ventas))))
```

`suma-de-los-que-cumplen` de **B** no alcanza aquí, porque hace la pregunta al mismo número que
suma; en las ventas, la pregunta es sobre la venta (su mes, su vendedor) y lo que se suma es su
importe. Entre el filtro y la suma va un `map`: filtrar, transformar y sumar, encadenados, es lo que la
sección 5.5 llama una tubería. La `lambda` del `map` ve `precios`, que es un parámetro de
`total-segun`.

Con `total-segun`, cada total es la pregunta que le corresponde: el mes de la venta es el pedido, o
su vendedor es el pedido. Y otras preguntas no piden otra recursión: las máquinas que llevan monitor
son `(lambda (v) (contiene? 'monitor (venta-componentes v)))`, y las pruebas lo usan.

**E. `rechazados` y `alguno?` en una línea.** Cada fila tiene la pregunta a la vista. Rechazar las
palabras de más de cuatro letras es lo mismo que filtrar las de cuatro o menos: `rechazados` evita
escribir la pregunta al revés. Las respuestas de **E** van después del código.

::: solucion 5-4-05
:::

**Lo que Verificar no ve.** Que las funciones no se llamen a sí mismas: las pruebas comparan valores,
y la versión recursiva de abajo da los mismos. En **E**, solo se compara el valor de la expresión, no
que use `rechazados`.

**Otras soluciones.** Con `suma-segun`, del ejercicio 5-2-13: contar es sumar 1 por cada elemento que
cumple y 0 por los otros, como allí se contaban las llamadas breves, y sumar los que cumplen es sumar
el elemento o 0. Un solo recorrido, sin armar la lista filtrada:

::: solucion 5-4-05 con-suma-segun
:::

Las versiones de primer orden, con la pregunta como argumento pero sin `filtrar`:

::: solucion 5-4-05 de-primer-orden
:::

**Referencias.** `cuantos-cumplen` es del ejercicio 5-1-17 (la guía de la cátedra la llama
`contar-si`, y `suma-elementos-si` a la suma); `contiene?`, del ejemplo 3-1-plantilla; las ventas, del
ejercicio 3-9-38; `suma-segun`, del 5-2-13. La sección 5.6 escribe con `plegar-derecha` la recursión
que comparten contar, sumar y `filtrar`.

## Ejercicio 5-4-06 — alguno? y todos? {#ejercicio-5-4-06}

**Ejemplos primero.**

| Llamada | Valor | Por qué |
|---|---|---|
| `(alguno-empieza-con? "Mar" '("Ana" "Mariela" "Luis"))` | `#t` | `"Mariela"` empieza con `"Mar"` |
| `(alguno-empieza-con? "Mar" '("Ana" "Omar" "Ma"))` | `#f` | `"Omar"` lo tiene adentro, no al principio; `"Ma"` es más corto |
| `(todos-empiezan-con? "A" '("Ana" "Abel" "Luis"))` | `#f` | `"Luis"` no |
| `(todos-los-pares? < '(1 7 3) '(4 5 6))` | `#f` | 7 no es menor que 5 |
| `(multiplo-de-alguno? 22 '(3 4 5))` | `#f` | 22 no es múltiplo de ninguno |

**Con la lista vacía.** «¿Alguno?» responde `#f`: en la vacía no hay ninguno. «¿Todos?» responde
`#t`: en la vacía no hay ninguno que falle. Son los valores de `(or)` y `(and)` del ejemplo
5-4-alguno-y-todos, y cada función los hereda de `alguno?` o de `todos?`. `todos-los-pares?` con dos
listas vacías también da `#t`: no hay ningún par que no cumpla.

**Primero, la versión de primer orden.** «Algún nombre empieza con el prefijo» es el molde de
`contiene?` de la sección 3.1: la vacía da `#f`, y si no, el primero cumple o alguno del resto
cumple. «Todos» es el molde con `and`:

```scheme
(define (empieza-con prefijo)
  (lambda (s)
    (and (<= (string-length prefijo) (string-length s))
         (string=? prefijo (substring s 0 (string-length prefijo))))))

(define (alguno-empieza-con? prefijo nombres)
  (if (null? nombres)
      #f
      (or ((empieza-con prefijo) (car nombres))
          (alguno-empieza-con? prefijo (cdr nombres)))))

(alguno-empieza-con? "Mar" '("Ana" "Mariela" "Luis"))   ; ⇒ #t
```

**A y B. La pregunta ya está hecha.** `(empieza-con "Mar")` no es una cadena ni un booleano: es el
predicado «empieza con `"Mar"`», que es justo lo que `alguno?` recibe. La sección 5.3 lo había
anunciado: una función currificada, aplicada a su primer argumento, da la pregunta para pasarle a
otra función. Por eso **A** y **B** son una línea cada una, y solo difieren en `alguno?` y `todos?`.

`empieza-con` compara antes los largos: sin ese `<=`, `(substring "Ma" 0 3)` sería un error, porque
`"Ma"` tiene dos caracteres. Con el `and`, la comparación de las cadenas no se evalúa cuando el nombre
es más corto que el prefijo.

**C. Dos listas a la vez.** `map` con dos listas, de la sección 5.1, aplica `r` a cada par de
elementos correspondientes, y da la lista de respuestas:

```scheme
(map < '(1 7 3) '(4 5 6))                     ; ⇒ (#t #f #t)
```

Falta preguntar si todas son verdaderas. Cada elemento de esa lista ya es la respuesta, así que la
pregunta que se le pasa a `todos?` es la que devuelve su argumento tal cual:
`(lambda (respuesta) respuesta)`. La sección 5.7 la llama `identidad`.

Una versión que falla pasa `r` directamente a `todos?`: `(todos? r a)` aplica `r` a cada elemento
de `a` solo, sin su pareja de `b`, y con `equal?` da un error de cantidad de argumentos. Otra olvida
el `todos?` y devuelve la lista de booleanos.

**D. Una `lambda` que ve `n`.** La pregunta para cada número `d` de la lista es «¿`n` es múltiplo de
`d`?». `multiplo?` recibe los dos números; la `lambda` fija `n`, que está a la vista porque se escribe
dentro de `multiplo-de-alguno?`:

::: solucion 5-4-06
:::

**`alguno?` deja de mirar.** `(multiplo-de-alguno? 6 '(3 0))` da `#t` sin dividir por 0: 6 es
múltiplo de 3, y el `or` de `alguno?` no evalúa el resto. Con la lista al revés, `'(0 3)`, el primer
cálculo es `(remainder 6 0)`, y la llamada da un error. Las pruebas comprueban las dos cosas. La
versión con `map` de **C** no deja de mirar: `map` aplica `r` a todos los pares antes de que `todos?`
pregunte por el primero. La versión recursiva de abajo sí se detiene en el primer par que falla.

**Una ambigüedad.** «Empieza con» distingue mayúsculas: `(alguno-empieza-con? "ana" '("Ana"))` es
`#f`, porque `string=?` compara los caracteres tal como están. Para no distinguirlas, R5RS trae
`string-ci=?`.

**Lo que Verificar no ve.** Que no haya recursión, ni que **C** use `map`: las pruebas comparan
valores, y la versión recursiva de abajo los da iguales.

**Otras soluciones.** Las preguntas escritas con `lambda`, sin `empieza-con`: así las pide el
ejercicio 289 de HtDP. La de **B** compara caracteres; la de **C** arma los pares con `map cons` y
los separa adentro de la `lambda`.

::: solucion 5-4-06 con-lambda
:::

Las recursiones de primer orden, con `or` y `and`:

::: solucion 5-4-06 de-primer-orden
:::

**Referencias.** `empieza-con` es del ejemplo 5-3-currificar, cuya sección anunció este uso;
`multiplo?`, del ejercicio 1-6-01; `contiene?`, del ejemplo 3-1-plantilla. La sección 5.5 escribe
`complemento`, que da la pregunta contraria: con ella, «ninguno empieza con» es `todos?` con el
complemento de `(empieza-con prefijo)`.

## Ejercicio 5-4-07 — Iniciales y partidos {#ejercicio-5-4-07}

**Ejemplos primero.** Cada función es una tubería corta: se filtra, y antes o después se transforma.

| Llamada | Lo que se filtra | Valor |
|---|---|---|
| `(iniciales-de-las-largas '("sistemas" "y" "redes" "a" "distancia"))` | quedan `"sistemas"`, `"redes"`, `"distancia"` | `"srd"` |
| `(sigla-sin-articulos '("tren" "de" "las" "sierras") '("las"))` | se rechaza `"las"` | `"TDS"` |
| `(partidos '(colon union) '(colon union))` | se rechazan los dos pares | `()` |
| `(pizzas-de 'fugazza '((muzza . 3) (fugazza . 2)))` | queda `(fugazza . 2)` | 1 |

**A. Filtrar antes de tomar las iniciales.** `iniciales`, del ejercicio 5-1-31, toma la primera letra
de cada palabra; aquí hay que sacar antes las palabras cortas, y después pasar los caracteres a una
cadena con `list->string`. El orden importa: después de `iniciales` ya no hay palabras, sino
caracteres, y no se sabe cuál venía de una palabra de una letra.

```scheme
(define (filtrar p l)
  (cond ((null? l) '())
        ((p (car l)) (cons (car l) (filtrar p (cdr l))))
        (else (filtrar p (cdr l)))))

(filtrar (lambda (p) (> (string-length p) 1)) '("sistemas" "y" "redes" "a" "distancia"))
                                              ; ⇒ ("sistemas" "redes" "distancia")
```

El filtro también resuelve un caso que `iniciales` no admite: la palabra vacía, `""`, tiene largo 0,
no pasa el filtro y no llega a `string-ref`.

**B. La sigla sin artículos.** La solución del ejercicio 5-1-31 lo anunció: para saltear artículos y
preposiciones hay que quitar palabras antes de tomar las iniciales. La pregunta es «¿está en la lista
de las que se saltean?», y se rechazan las que la cumplen. `member` sirve de pregunta: da una lista o
`#f`, y `rechazados` solo mira si es `#f`. La lista de artículos es un parámetro, y la `lambda` la ve
porque está escrita dentro de `sigla-sin-articulos`.

**C. Los pares, con `map` de dos listas.** En Haskell, la guía arma los partidos con `zipWith`, que
combina dos listas elemento a elemento; en Scheme, eso es `map` con dos listas, y `cons` es la
combinación:

```scheme
(map cons '(colon union rafaela) '(union union patronato))
                                              ; ⇒ ((colon . union) (union . union) (rafaela . patronato))
```

Después se rechazan los pares cuyo `car` y `cdr` son el mismo equipo. Los equipos son símbolos, y
`eq?` los compara bien.

**D. Todos contra todos.** Para un local, sus partidos contra todos los equipos son un `map`:
`(map (lambda (visitante) (cons local visitante)) equipos)`. Hacer eso para cada local da una lista de
listas, y `mapeo-aplanado`, de la sección 5.2, la junta en una sola. Quedan $n^2$ pares, entre ellos
los $n$ de un equipo contra sí mismo, que se rechazan: $n(n - 1)$ partidos, 20 con cinco equipos.

Una versión intermedia que falla usa `map` en lugar de `mapeo-aplanado` afuera: el resultado es una
lista de tres listas, y `rechazados` recibe listas en lugar de pares, así que `(car partido)` es un
par entero y nunca es `eq?` a `(cdr partido)`, que es una lista.

**E. Redondear hacia arriba, con exactos.** Las porciones del sabor son `filtrar` (los pedidos de ese
sabor), `map cdr` (las porciones de cada uno) y `apply +`. Para las pizzas, 9 porciones son
$9 / 8 = 1{,}125$ pizzas, y hay que pedir 2: el techo. `quotient` da la parte entera, 1, y
`remainder` dice si sobra algo, 1: si sobra, una pizza más. Con 8 porciones, el resto es 0 y alcanza
con una. Así todo queda en enteros, sin `ceiling` de un número inexacto.

::: solucion 5-4-07
:::

**Una ambigüedad.** El enunciado de la guía cuenta las pizzas de un solo sabor, fijo; aquí el sabor es
un argumento, y la `lambda` del filtro lo ve. ¿Y si alguien pide 0 porciones? Suma 0 y no cambia
nada.

**Lo que Verificar no ve.** Que no haya recursión propia, ni que **C** use `map` de dos listas: las
pruebas comparan valores.

**Otras soluciones.** La pregunta al revés con `filtrar` y `not` en lugar de `rechazados`; en **D**,
quitar el propio equipo antes de armar los pares de cada local, y juntar las listas con
`apply append`; en **E**, el techo de $p / 8$ como `(quotient (+ p 7) 8)`, porque sumar 7 antes de
dividir pasa al entero siguiente toda cuenta que no es exacta.

::: solucion 5-4-07 otras-cuentas
:::

**Referencias.** `iniciales` y `sigla` son del ejercicio 5-1-31, cuya solución anunció la sigla sin
artículos; `mapeo-aplanado`, de la sección 5.2; `map` de dos listas, de la 5.1. Las otras partes de
la misma guía están en los ejercicios 5-2-13, 5-4-05 y 5-5-03. Encadenar `filtrar` y `map` es lo que
la sección 5.5 llama una tubería.

## Ejercicio 5-4-08 — Filtrar, currificado {#ejercicio-5-4-08}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((quitador =) 2 '(2 1 2 3))` | `(1 2 3)` |
| `((sin-apariciones-segun =) 2 '(2 1 2 3))` | `(1 3)` |
| `((sin-apariciones-segun <) 5 '(7 1 9 2 5))` | `(7 9 5)` |
| `(sin-apariciones-simbolo 'te '(te mate te cafe))` | `(mate cafe)` |
| `((filtro-de even?) '(1 2 3 4))` | `(2 4)` |

**A. Del primero a todos.** Se parte de `quitador`, del ejercicio 5-3-16, que quita el primero:

```scheme sin-ejecutar
(define (quitador prueba)
  (lambda (x l)
    (cond ((null? l) '())
          ((prueba (car l) x) (cdr l))
          (else (cons (car l) ((quitador prueba) x (cdr l)))))))
```

Los casos según la lista son los mismos: la vacía, un primer elemento igual a `x` y uno distinto.
Lo que cambia es la segunda cláusula. Con `(2 1 2 3)` y `=`, el primer elemento es igual a 2:
`quitador` responde `(cdr l)`, `(1 2 3)`, y el segundo 2 queda. Para quitarlos todos hay que seguir
quitando en el resto, con la misma prueba y el mismo `x`. El diseño en cuatro pasos: el resultado
esperado es `(1 3)`; la lista es 2 seguido de `(1 2 3)`; se supone que la función ya da `(1 3)`
para el resto; y como el 2 es igual a `x`, no se agrega, y el resultado es el del resto. Esa
función del resto no tiene nombre: es lo que devuelve `(sin-apariciones-segun prueba)`, y se la
aplica a `x` y a `(cdr l)`, como en *The Little Schemer*.

**B. Nombrar lo que devuelve.** `(sin-apariciones-segun eq?)` ya es la función de `x` y de la lista:
alcanza con darle un nombre, sin paréntesis alrededor de `sin-apariciones-simbolo`, como
`quitado-simbolo` en el ejercicio 5-3-16. Se compara con `eq?` porque los elementos son símbolos.

**C. El `fil` de MacLennan.** `filtro-de` recibe solo el predicado y devuelve una función de la
lista; adentro van las tres cláusulas del molde «filtrar», y la llamada recursiva pide la función
del mismo predicado y la aplica al resto: `((filtro-de p) (cdr l))`. Es la definición con que
MacLennan presenta el filtro, currificada desde el principio.

**Una versión que falla.** Olvidar que la fábrica devuelve una función y llamarla con todo junto,
`(filtro-de p (cdr l))`, le da dos argumentos a `filtro-de`, que recibe uno: es un error de aridad
en cuanto la lista tiene un elemento. La prueba «recibe un solo argumento» espera ese error.

::: solucion 5-4-08
:::

**D y E. La prueba y el valor, juntos.** *The Little Schemer* nota que, mientras se recorre la lista,
ni la prueba ni el valor cambian, y los junta en un solo predicado, como el que fabrica `igual-a`:
`(igual-a 'te)` es la pregunta «es `te`». Con un solo predicado, quitar todos los que lo cumplen es
quedarse con los que no lo cumplen: `rechazados` del ★ 5-4-01, que es un filtro con la condición
invertida. La tabla muestra los dos caminos: `quitador` se detiene en el primero, `rechazados`
mira todos. La fila `(rechazados 'te …)` da error porque recibe el valor, no el predicado: sin
`igual-a`, la pregunta no existe. Y `(igual-a 0)` compara con `equal?`, que distingue `0.0` de `0`,
mientras que `zero?` pregunta por el valor y los quita a los dos.

**Ambigüedades.** El orden de los argumentos de la prueba importa con `<`: el enunciado lo fija
como en el ejercicio 5-1-10, el elemento primero, y por eso `((sin-apariciones-segun <) 5 l)` quita
todos los elementos **menores** que 5. Con `=`, `eq?` y `equal?` da lo mismo.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A y C usan la recursión o una
función de la biblioteca de la sección, ni si B está escrita con `sin-apariciones-segun`. En la
parte E tampoco ve que la respuesta use `rechazados` o `filtrar`.

**Otras soluciones.** La función que se devuelve puede tener nombre, con un `define` interno, y
llamarse a sí misma: ve la prueba sin recibirla, y la fábrica no se vuelve a llamar en cada paso.

::: solucion 5-4-08 con-auxiliar
:::

Sin recursión propia: la prueba con `x` ya puesto es un predicado de un argumento,
`(lambda (y) (prueba y x))`, y `rechazados` quita todos los que lo cumplen. `filtro-de` vuelve a
ser la de 5-3-06, una línea con `filtrar`.

::: solucion 5-4-08 con-rechazados
:::

::: haskell
```haskell
filter :: (a -> Bool) -> [a] -> [a]

sinApariciones :: (a -> b -> Bool) -> b -> [a] -> [a]
sinApariciones prueba x = filter (\y -> not (prueba y x))
```

En Haskell toda función está currificada: `filter even` ya es la función de la lista, como
`(filtro-de even?)`, sin escribir ninguna fábrica.
:::

**Referencias.** `quitado-segun` es del ejercicio 5-1-10, y `quitador`, su versión currificada, del
5-3-16, cuya solución anunció este paso; `filtro-de`, del 5-3-06; `igual-a`, del ejemplo
5-3-fabricas; `rechazados`, del ★ 5-4-01. La sección 5.5 escribe la condición invertida sin `lambda`,
con `complemento`.

## Ejercicio 5-4-09 — El primero que cumple {#ejercicio-5-4-09}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(primero-que-cumple even? '(3 7 8 5 10))` | 8 |
| `(primero-que-cumple negative? '(3 7 8))` | `#f` |
| `(primer-multiplo-de 13 '(4 0 13))` | 0 |
| `(con-el-primero-al-frente even? '(3 7 8 5 10))` | `(8 3 7 5 10)` |
| `(con-el-primero-al-frente (lambda (x) (eq? x 'c)) '(a b c d c))` | `(c a b d c)` |

**A. Tres casos.** La forma de la lista da los casos, como en `contiene?` de la sección 3.1, pero
con una respuesta que es un elemento y no un booleano:

- la vacía no tiene ninguno que cumpla: `#f`;
- si el primero cumple `p`, es la respuesta, y el resto no se mira;
- si no, la respuesta es la del resto.

En el segundo caso no hay llamada recursiva: por eso `p` no se aplica a ningún elemento posterior.
Es la búsqueda que el ejercicio 5-2-23 escribió con `procesado`, ahora con su propia recursión.

**B. Una pregunta con un dato de afuera.** «¿Es múltiplo de `k`?» depende de `k`, así que es una
`lambda` escrita dentro de `primer-multiplo-de`, que lo ve. En Racket, la guía usa `findf`, que hace
lo mismo que `primero-que-cumple`; R5RS no la trae. El 0 es múltiplo de cualquier número:
`(remainder 0 13)` es 0, y una prueba lo comprueba.

**C. El resto ya ordenado.** El diseño en cuatro pasos, con `even?` y `(3 7 8 5 10)`:

1. el resultado esperado es `(8 3 7 5 10)`;
2. la lista es 3 seguido de `(7 8 5 10)`;
3. se supone que el resto ya está arreglado: `(8 7 5 10)`;
4. 3 no es par; el resto arreglado empieza con uno que cumple, el 8, y ese pasa delante del 3:
   `(8 3 7 5 10)`.

Si el resto arreglado no empieza con uno que cumple, es porque en el resto no había ninguno, y la
lista queda igual. La versión intermedia que falla olvida ese caso y siempre cambia de lugar los dos
primeros: `(con-el-primero-al-frente negative? '(3 7 8))` daría `(7 3 8)`.

::: solucion 5-4-09
:::

**Con `filtrar`, en una línea, pero recorriendo de más.** El primero que cumple es el primero de los
que cumplen:

```scheme sin-ejecutar
(define (primero-que-cumple p l)
  (let ((los-que-cumplen (filtrar p l)))
    (if (null? los-que-cumplen)
        #f
        (car los-que-cumplen))))
```

Da los mismos valores en casi todas las pruebas, pero `filtrar` recorre la lista entera antes de que
`car` tome el primero: aplica `p` a todos los elementos, aunque la respuesta sea el primero. En una
computadora que evalúa los argumentos antes de la llamada, como Scheme, eso es trabajo de más. Y hay
un caso en que la diferencia se ve en el valor, sin medir tiempos:

```scheme sin-ejecutar
(primero-que-cumple (lambda (x) (> (/ 10 x) 1)) '(5 0))   ; ⇒ error: división por cero
```

Con la versión recursiva, la respuesta es 5 y el 0 no se mira; con la de `filtrar`, la pregunta se
hace también con el 0, y `(/ 10 0)` es un error. Las pruebas incluyen esa llamada: Verificar distingue
las dos versiones con `probar`. Por eso la de `filtrar` no es una de las «Otras soluciones».

**Una ambigüedad.** `#f` significa «ninguno cumple»: es el tipo `(o-falso a)` de las firmas, como el
resultado de `member`. Si `#f` es un elemento de la lista y lo cumple, la respuesta no distingue entre
«lo encontré» y «no hay». La sección 5.2 ya mostró la salida: devolver algo más que el elemento, como
`member`, que devuelve la cola.

**Lo que Verificar no ve.** Que **B** use `primero-que-cumple` y una `lambda`: las pruebas comparan
valores.

**Otras soluciones.** **C** con las piezas ya escritas: se busca el primero que cumple, y se lo quita
de su lugar con `quitado-segun`, del ejercicio 5-1-10, que quita solo la primera aparición. Como `p`
depende solo del valor, un elemento igual que estuviera antes también cumpliría, así que la primera
aparición es la del elegido. Esta versión tropieza con la ambigüedad de arriba: si el elegido es `#f`,
el `if` cree que no hay ninguno.

::: solucion 5-4-09 con-quitado-segun
:::

**Referencias.** El ejercicio 5-2-23 escribió `primero-que-cumple` con `procesado`, y su solución
anunció esta comparación; el 5-2-07 la nombra como la búsqueda, uno de sus patrones. `buscador`, del
ejercicio 5-3-15, devuelve la búsqueda de un elemento fijo: `primero-que-cumple` la generaliza a
cualquier pregunta. El ejercicio 5-7-01 usa `primero-que-cumple` para elegir la primera condición que
se cumple.

## Ejercicio 5-4-10 — Notas de alumnos {#ejercicio-5-4-10}

**Ejemplos primero.** Con tres listas de notas, `((8 6) (7 9 4) (6 2 4))`:

| Función | Valor | Por qué |
|---|---|---|
| `promedios` | `(7 20/3 4)` | 14/2, 20/3 y 12/3 |
| `promedios-sin-aplazos` | `(7 20/3 5)` | en la tercera, el 2 no cuenta: 10/2 |
| `mejores-notas` | `(8 9 6)` | |
| `aprobo?` con 6, de cada una | `#t`, `#f`, `#f` | el 4 y el 2 no llegan a 6 |

**A y C. Una función por lista.** Cada lista de notas da un número: eso es `map`. Para `promedios`,
la función ya existe y se pasa por su nombre, `(map promedio listas)`. Para `mejores-notas`, la
función es «el máximo de esta lista»: `max` recibe sus números como argumentos sueltos, y `apply`
se los pasa desde la lista, como en la sección 1.5. Pasar `max` directamente a `map` no sirve:

```scheme sin-ejecutar
(map max '((8 6 2 4) (9 4 5)))
```

`map` aplica `max` a cada lista **como un único argumento**: la llamada es `(max '(8 6 2 4))`, y
`max` espera números, no una lista. Por eso hace falta la `lambda` que pone `apply` en el medio:
`(apply max '(8 6 2 4))` es `(max 8 6 2 4)`.

**B. Filtrar antes de promediar.** Para cada lista, primero se filtran las notas que no son
aplazos, y después se promedia lo que quedó. Las dos cosas pasan **dentro** de la función que recibe
`map`: un filtro por cada lista, no uno sobre la lista de listas. Si se filtrara la lista de listas,
la pregunta recibiría listas enteras, y `(>= '(8 6) 4)` es un error.

**La decisión del enunciado.** Si todas las notas son aplazos, el filtro deja la lista vacía, y su
promedio es `(/ 0 0)`: un error que corta todo el `map`. Hay dos salidas razonables: devolver 0, que
se confunde con un promedio verdadero, o devolver `#f`, que dice «no hay promedio», como `member` o
`assoc` cuando no encuentran nada. El enunciado elige `#f`, y la firma lo dice con `(o-falso
numero)`. Un 4 no es aplazo: el filtro pregunta `(>= n 4)`.

**D. Todas las notas.** «Todas pasan el umbral» es `todos?` con la pregunta «es mayor o igual que el
umbral»; la `lambda` ve el parámetro `umbral`. La fuente lo pide con el mínimo: todas las notas pasan
el umbral si y solo si la menor lo pasa, y eso es la alternativa `con-el-minimo`. Las dos difieren
con la lista vacía: `todos?` da `#t` (no hay ninguna nota que falle), y `(apply min '())` es un
error, porque `min` necesita al menos un argumento. El enunciado no lo pregunta, y ninguna prueba lo
usa.

**E. Filtrar alumnos.** Los elementos son ahora alumnos, y la pregunta tiene que mirar sus notas: el
`cdr` del par. Se reusa `aprobo?`:

```scheme sin-ejecutar
(define (aprobados umbral alumnos)
  (filtrar (lambda (a) (aprobo? umbral (cdr a))) alumnos))
```

Pasar `aprobo?` directamente a `filtrar` no sirve por dos razones: `aprobo?` recibe dos argumentos,
y el segundo tiene que ser la lista de notas, no el alumno entero. La `lambda` arregla las dos: fija
el umbral y elige el `cdr`.

::: solucion 5-4-10
:::

**Lo que Verificar no ve.** Que no haya recursión: las pruebas comparan los valores. Una solución
recursiva los da iguales.

**Otras soluciones.** Con el mínimo, como pide la fuente, y con los dos pasos de B separados en dos
`map` seguidos: el primero deja cada lista sin aplazos, el segundo promedia cada una, o da `#f`.

::: solucion 5-4-10 con-el-minimo
:::

::: haskell
La fuente está escrita en Haskell, con listas por comprensión y funciones de la biblioteca. Un
promedio de enteros da un número fraccionario, y la falta de promedio se dice con `Maybe`, el tipo
de «un valor o nada»:

```haskell
promedio :: [Int] -> Rational
promedio ns = fromIntegral (sum ns) / fromIntegral (length ns)

promediosSinAplazos :: [[Int]] -> [Maybe Rational]
promediosSinAplazos = map (\ns -> case filter (>= 4) ns of
                                    [] -> Nothing
                                    xs -> Just (promedio xs))

mejoresNotas :: [[Int]] -> [Int]
mejoresNotas = map maximum

aprobo :: Int -> [Int] -> Bool
aprobo umbral = all (>= umbral)
```

`maximum` recibe la lista entera: Haskell no necesita `apply`. `(>= 4)` es una sección, como las de
la sección 5.3.
:::

**Referencias.** `promedio` es de la sección 3.4; `apply` con `max`, de la 1.5; `todos?`, del
ejemplo [5-4-alguno-y-todos](./seccion-5-4.md). Los alumnos como pares siguen a los clientes
`(nombre . saldo)` del ejemplo [5-4-filtrar](./seccion-5-4.md).

## Ejercicio 5-4-11 — Reconocer estrategias del dilema {#ejercicio-5-4-11}

**El juego de a tres.** Las jugadas y las historias son las del ejercicio 5-3-24; lo nuevo es que
una estrategia recibe tres historias, la propia primero: `(mias suyas-1 suyas-2)`. El orden de los
dos rivales no importa para ninguna de las estrategias de este ejercicio, que los tratan igual. Los
ejercicios 5-5-12 y 5-6-21 usan esta misma firma.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(ojo-por-ojo-duro '() '() '())` | `coopera`: primera ronda |
| `(ojo-por-ojo-duro '(coopera) '(traiciona) '(coopera))` | `traiciona`: traicionó uno |
| `(ojo-por-ojo-blando '(coopera) '(traiciona) '(coopera))` | `coopera`: no traicionaron los dos |
| `(ojo-por-ojo-blando '(coopera) '(traiciona) '(traiciona))` | `traiciona` |
| `(azarosa-3 '() '() '() 13)` | `(coopera . 235298)`: el sorteo da 298 |
| `(azarosa-3 '() '() '() 5)` | `(traiciona . 100842)`: el sorteo da 842 |
| `(ingenuo? '(coopera traiciona) '(coopera coopera))` | `#t` |
| `(perdonadora '(coopera coopera) '(traiciona coopera))` | `coopera`: una traición aislada |

**A. Una pregunta, dos historias.** Primero, de primer orden: el duro traiciona si la historia del
primer rival no está vacía y empieza con una traición, **o** si pasa lo mismo con la del segundo.

```scheme sin-ejecutar
(define (ojo-por-ojo-duro mias suyas-1 suyas-2)
  (if (or (and (pair? suyas-1) (eq? (car suyas-1) 'traiciona))
          (and (pair? suyas-2) (eq? (car suyas-2) 'traiciona)))
      'traiciona
      'coopera))
```

La misma pregunta está escrita dos veces, una por rival. Con un nombre, `traiciono-la-ultima?`, y
las dos historias en una lista, el `or` de las dos respuestas es `alguno?`, y el `and` del blando es
`todos?`:

```scheme sin-ejecutar
(alguno? traiciono-la-ultima? (list suyas-1 suyas-2))   ; duro
(todos? traiciono-la-ultima? (list suyas-1 suyas-2))    ; blando
```

Los elementos de esa lista son historias, que también son listas: `alguno?` no mira adentro, solo
le pasa cada una a la pregunta.

`azarosa-3` es `amable` del ejercicio 5-3-25 sin la estrategia de base: sortea siempre, y de los
mil números posibles, los 500 primeros dan cooperar. El par lleva la semilla que dejó el sorteo,
para que la ronda siguiente sortee otro número.

**Una versión que falla.** Con `todos?` en el blando, la pregunta `traiciono-la-ultima?` es la que
pide que la historia no esté vacía. Si se escribe `(lambda (h) (eq? (car h) 'traiciona))`, la
primera ronda da error en lugar de cooperar.

**B. Preguntas sobre una historia.** `siempre-coopero?` pregunta lo mismo a cada jugada, con
`todos?`; `alguna-vez-traiciono?`, con `alguno?`. Con la historia vacía dan `#t` y `#f`: el que no
jugó cooperó siempre (no hay ninguna jugada que lo desmienta) y nunca traicionó. Una es la negación
de la otra, porque cada jugada es una de las dos.

`juega-como?` compara una historia con la que habría dado una estrategia. La jugada más reciente de
`h`, su `car`, se jugó cuando las historias eran sus `cdr`: la estrategia, con `(cdr h)`,
`(cdr otras-1)` y `(cdr otras-2)`, tiene que dar esa misma jugada. Y lo mismo con las rondas
anteriores: la recursión sigue con los tres `cdr`, y la historia vacía no tiene ninguna ronda que
falle. El diseño en cuatro pasos, con `ojo-por-ojo-duro` y las historias
`h = (coopera coopera)`, `otras-1 = (traiciona coopera)`, `otras-2 = (coopera coopera)`:

1. La respuesta esperada es `#t`: en la primera ronda el duro coopera, y en la segunda también,
   porque en la primera nadie traicionó.
2. La ronda más reciente de `h` es `coopera`, y antes de ella las tres historias eran
   `(coopera)`, `(coopera)`, `(coopera)`.
3. Se supone que `(juega-como? ojo-por-ojo-duro '(coopera) '(coopera) '(coopera))` ya da `#t`.
4. `(ojo-por-ojo-duro '(coopera) '(coopera) '(coopera))` es `coopera`, igual al `car` de `h`:
   la respuesta es la de la recursión.

La traición de `otras-1` en la ronda más reciente todavía no cuenta: se responde en la ronda que
viene. Con `juega-como?` se responde lo que pide la fuente, «¿este rival juega como el blando?», y
cualquier otra estrategia de tres sin azar. Una misma historia puede responder a más de una: en una
partida contra una cooperadora y una traidora, el blando coopera siempre, y su historia es también
la de `cooperadora-3`. Reconocer una estrategia a partir de lo que se vio es solo una sospecha.

**C. Castigar a los que cooperan sin mirar.** Las rondas jugadas son el largo de la historia
propia: con diez o más, se pregunta si los dos rivales cooperaron siempre, `todos?` con la pregunta
`siempre-coopero?` sobre la lista de las dos historias. Una pregunta adentro de otra: `todos?`
recorre las historias, y `siempre-coopero?`, con otro `todos?`, recorre las jugadas de cada una.
Contra dos cooperadoras, `intolerante` traiciona desde la ronda once hasta el final. Contra una
cooperadora y un duro traiciona en las rondas once y doce, porque el duro responde recién en la
doce, y desde la trece coopera: el duro ya no cooperó siempre.

**D. Las respuestas a mis traiciones.** `respuestas` da los pares `(mi jugada . su respuesta)`. Con
`filtrar` quedan los pares cuya jugada mía fue una traición, y el rival es ingenuo si en todos ellos
respondió cooperando: `todos?`. La fuente pide reconocer a un rival que coopera siempre; con solo
eso, un `ojo-por-ojo` al que nadie provocó también parece un ingenuo, y por eso aquí se mira cómo
responde a una traición.

**Una versión que falla.** Sin pedir que haya alguna traición mía,

```scheme sin-ejecutar
(define (ingenuo? mias suyas)
  (todos? (lambda (r) (eq? (cdr r) 'coopera))
          (filtrar (lambda (r) (eq? (car r) 'traiciona)) (respuestas mias suyas))))
```

da `#t` contra cualquier rival mientras yo no traicioné: `todos?` de la lista vacía es `#t`. Es la
misma razón por la que `(todos? even? '())` es `#t` en el ejemplo 5-4-alguno-y-todos: no hay
ninguno que falle. Para afirmar que alguien es ingenuo hay que haberlo puesto a prueba.

**E.** La estrategia que perdona una traición aislada traiciona si las dos jugadas más recientes del
rival, `(primeros 2 suyas)`, son traiciones: `todos?` sobre esa lista. Antes hay que ver que el
rival haya jugado dos rondas, porque con una sola, `(primeros 2 suyas)` tiene un elemento, y
`todos?` diría que sí. Es la `jugada-del-rencoroso` del ejercicio 3-2-18 y, con 2, la estrategia
`(ojo-por-n-ojos 2)` del ejercicio 5-3-24.

::: solucion 5-4-11
:::

**Ambigüedades.** «Al azar» puede ser muchas cosas; el enunciado fija una, para que cada semilla dé
un solo resultado. En C, la fuente dice «las diez primeras rondas»: con el largo de la historia
propia, las rondas 1 a 10 son las de largo 0 a 9. En D, una traición mía en la ronda más reciente
todavía no tiene respuesta, y no cuenta. En B, `juega-como?` supone que las tres historias tienen el
mismo largo, como en cualquier partida.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A, B, C y D usan `alguno?`,
`todos?` y `filtrar`, ni si E usa `primeros`.

**Otras soluciones.** Las estrategias de A pueden escribirse de primer orden, con `or` y `and`.
`siempre-coopero?` es un filtro vacío: no tiene ninguna traición. `juega-como?` puede usar `todos?`
si cada ronda es un elemento de una lista: los sufijos no vacíos de cada historia, la historia, su
`cdr`, y así, son las rondas con lo que había antes, y `map` con tres listas da una respuesta por
ronda. `ingenuo?` también se escribe con dos `alguno?`: hubo alguna traición mía con respuesta, y
ninguna respuesta a una traición fue otra traición.

::: solucion 5-4-11 con-recursion-y-sufijos
:::

**Referencias.** El juego, las historias y `ojo-por-n-ojos` son del ejercicio 5-3-24; la semilla y
`amable`, del 5-3-25; `jugada-del-rencoroso`, del 3-2-18, y `primeros`, de la sección 3.3. En el
ejercicio 5-5-12, una estrategia de tres se arma combinando dos de dos, y en el 5-6-21 se juega el
torneo, también de a tres.

## Ejercicio 5-4-12 — Filtrar transacciones {#ejercicio-5-4-12}

**Ejemplos primero.** Con `caja-1`, de las pruebas, que tiene seis transacciones de marzo y abril:

| Llamada | Días de las transacciones que da |
|---|---|
| `(grandes-del-mes caja-1 3 5000)` | 9 y 28 de marzo: 7200 y −6400 |
| `(grandes-del-mes caja-1 3 7000)` | 9 de marzo |
| `(grandes-del-mes caja-1 4 5000)` | 1 y 20 de abril: 7000 y −9100 |
| `(del-mes 3 caja-1)` | 2, 9, 15 y 28 de marzo |
| `(grandes 7000 caja-1)` | 9 de marzo y 20 de abril |

Las de exactamente 5000, el 2 y el 15 de marzo, no son grandes: no **pasan** de 5000.

**A. La pregunta interna.** La pregunta que recibe `filtrar` tiene un solo parámetro, la
transacción; pero para responder necesita también el mes y el monto, que son parámetros de
`grandes-del-mes`. Definida adentro, con un `define` interno, los ve:

```scheme sin-ejecutar
(define (grande-y-del-mes? t)
  (and (= (transaccion-mes t) mes)
       (> (abs (transaccion-monto t)) monto)))
```

Es lo mismo que hace la `lambda` de `hasta-la-altura` en el ejemplo [5-4-filtrar](./seccion-5-4.md),
con nombre. La fuente, un examen de Common Lisp, usa un `defun` adentro de otro; en Scheme, el
`define` interno es lo que corresponde. Definida afuera, `grande-y-del-mes?` no vería `mes` ni
`monto`, y la primera llamada daría «variable no definida». Pasarle los tres datos tampoco sirve:
`filtrar` la aplica a un solo argumento.

El `abs` es lo que hace grandes a los retiros: −6400 no pasa de 5000, pero su valor sin signo sí.

**B. Filtrar dos veces.** `del-mes` y `grandes` tienen cada una su pregunta, con una `lambda` que ve
su parámetro. El segundo filtro recibe lo que dejó el primero:

```scheme sin-ejecutar
(grandes monto (del-mes mes transacciones))
```

¿Importa el orden? Aquí no: un filtro conserva el orden de la lista y deja pasar cada elemento por
su propia pregunta, sin mirar a los demás, así que filtrar por el mes y después por el monto deja
pasar exactamente los que cumplen las dos preguntas, igual que en el otro orden. La alternativa
`con-lambda` filtra primero por el monto y pasa las mismas pruebas. El examen original descontaba
puntos por aplicar los filtros «en el otro orden», que es el del diagrama que acompañaba el
enunciado, no el de los valores.

**Una pasada o dos.** `grandes-del-mes` recorre la caja una vez y hace las dos preguntas a cada
transacción. La versión de dos filtros recorre la caja entera y después la lista de un mes, y arma
esa lista intermedia, que se descarta. Para el valor da lo mismo; para el trabajo, la de una pasada
hace menos. La de dos filtros, a cambio, se arma con piezas que sirven solas: `del-mes` y `grandes`
responden otras preguntas. Encadenar filtros es una tubería, el tema de la sección 5.5.

**C. Qué cambio rompe qué prueba.** Cada fila se decide mirando qué transacciones de cada caja
cambian de lado con el cambio. La prueba 1 vigila los bordes: montos de exactamente 5000 y un retiro
grande. La prueba 2 vigila otro mes con un monto grande. Un cambio que no toca ninguna de esas
cosas, como dar vuelta las dos preguntas del `and`, pasa las dos. La tabla, con la explicación de
cada fila, va después del código:

::: solucion 5-4-12
:::

**Lo que Verificar no ve.** Que A use la pregunta interna y que B filtre dos veces: las pruebas
comparan los valores, y una sola recursión da los mismos.

**Otras soluciones.** Con las preguntas como `lambda`, sin nombre, y los dos filtros en el otro
orden:

::: solucion 5-4-12 con-lambda
:::

Las de primer orden, con la pregunta adentro de cada recursión, como `los-que-cumplen` del ejercicio
5-1-16 pero sin recibirla:

::: solucion 5-4-12 de-primer-orden
:::

**Referencias.** El registro de transacciones y `los-que-cumplen` son del ejercicio 5-1-16, que ya
anunciaba este: `filtrar` hace el trabajo de `los-que-cumplen`. El `define` interno es de la sección
1.7, y la pregunta que ve los parámetros de afuera, de `hasta-la-altura` en el ejemplo
[5-4-filtrar](./seccion-5-4.md).

## Ejercicio 5-4-13 — Una agenda {#ejercicio-5-4-13}

**Ejemplos primero.** Una fábrica se usa en dos tiempos: primero recibe su dato y da un predicado;
después, ese predicado recibe una entrada. Con la `agenda` del bloque:

| Expresión | Valor |
|---|---|
| `((de-primer-nombre "Ana") (car agenda))` | `#t`: Ferro se llama Ana Lucía |
| `((de-primer-nombre "Lucía") (car agenda))` | `#f`: Lucía es su segundo nombre |
| `(map entrada-apellido (filtrar (con-puesto 'analista) agenda))` | `("Ferro" "Paz")` |
| `(map entrada-apellido (filtrar (con-salario-y-puesto 600000 'analista) agenda))` | `("Paz")` |
| `(map entrada-apellido (filtrar (con-nombre "Lucía") agenda))` | `("Ferro" "Paz")` |

**La versión de primer orden, primero.** Sin fábrica, la consulta «las entradas cuyo primer nombre es
Ana» es el molde «filtrar» con el nombre fijo, o una función que recibe el nombre y la agenda:

```scheme sin-ejecutar
(define (de-primer-nombre-en nombre agenda)
  (filtrar (lambda (e) (string=? (primer-nombre e) nombre)) agenda))
```

La fábrica separa los dos datos: recibe el nombre ahora, y devuelve la `lambda` que esperará la
entrada. Es la misma `lambda`, devuelta en lugar de pasada a `filtrar`:

```scheme sin-ejecutar
(define (de-primer-nombre nombre)
  (lambda (e) (string=? (primer-nombre e) nombre)))
```

**A. Un predicado que conserva su dato.** `(de-primer-nombre "Ana")` y `(de-primer-nombre "Juan")`
son dos procedimientos distintos, cada uno con su nombre. Por eso una prueba guarda dos a la vez y
los aplica a la misma entrada: una solución que fijara el nombre daría la misma respuesta con los
dos. Los nombres son cadenas y se comparan con
`string=?` o `equal?`; `eq?` no sirve con cadenas (dos cadenas iguales pueden ser objetos
distintos).

La equivocación de recibir los dos datos juntos, `(define (de-primer-nombre nombre e) …)`, hace que
`(de-primer-nombre "Ana")` falle por un argumento de menos, antes de llegar a `filtrar`. La prueba que
espera un error lo vigila al revés: la fábrica recibe un solo dato.

**«Quién llama».** Una de las preguntas del parcial de 2002 se resume como «quién llama». El parcial
de 2005, de la misma materia y sobre la misma agenda, hace esa consulta con el procedimiento
`called-by`, que se lee «llamado»: el predicado de las entradas cuyo primer nombre de pila es el
dado. Se toma ese sentido, y la pregunta queda en la parte A.

**B. Componer preguntas.** `con-salario-desde` y `con-puesto` son una línea cada una. La pregunta
compuesta puede usar las dos fábricas: fabrica los dos predicados y los aplica a la misma entrada,
unidos con `and`. La alternativa `con-member` la escribe directamente, con las dos comparaciones. El
puesto es un símbolo, y dos símbolos se comparan con `eq?`.

**C. Completar el hueco.** Hace falta saber si el nombre está **en algún lugar** de la lista de
nombres de pila: `alguno?` con la pregunta «es igual a este nombre». `alguno?` devuelve lo que
devuelve la pregunta, y `string=?` devuelve `#t` o `#f`, así que el predicado responde un booleano.
Con `member` hay que convertir la respuesta, porque `member` devuelve la cola de la lista que empieza
en el nombre:

```scheme sin-ejecutar
(define (con-nombre nombre)
  (lambda (e)
    (member nombre (entrada-nombres e))))
```

Con `filtrar` funciona igual, porque todo lo que no es `#f` cuenta como sí; pero
`((con-nombre "Ana") (car agenda))` da `("Ana" "Lucía")`, no `#t`, y la prueba que espera `#t`
falla. El parcial usaba un procedimiento `one-of` que hacía lo mismo que `member` con `string=?`.
El apellido no es un nombre de pila: `entrada-nombres` no lo incluye, y `(con-nombre "Ferro")` no
reconoce a Ferro.

**D. Un rango.** `<=` con tres argumentos pregunta si están en orden: `(<= minimo s maximo)` es
«`s` está entre los dos, incluidos». El parcial de 2002 preguntaba por un rango de edades; las
entradas del ejercicio 4-1-07 no tienen edad, y el rango se pregunta por el salario, como el ejemplo
del parcial de 2005 («salarios entre 25000 y 50000»).

**E. Sin fábricas.** Cada expresión escribe la pregunta en el lugar, con una `lambda`. La primera
es la del parcial de 2005: la cantidad de nombres de cada entrada es el largo de sus nombres de pila
más uno, por el apellido. La tercera filtra dos veces: el filtro de adentro deja a los analistas, y
el de afuera, entre ellos, a los que ganan al menos 600000.

::: solucion 5-4-13
:::

**Lo que Verificar no ve.** En E, que la expresión no use las fábricas: se compara solo su valor.
Tampoco ve si `con-salario-y-puesto` reusa las otras dos fábricas.

**Otras soluciones.** Con `member` y `equal?`, y la pregunta compuesta escrita sin las otras
fábricas:

::: solucion 5-4-13 con-member
:::

**Referencias.** Las entradas de personal y sus selectores son del ejercicio 4-1-07, que tomó del
mismo parcial las preguntas de los selectores. Las fábricas de predicados, sin `?`, son las de la
sección 5.3 (`mayor-que`, `igual-a`); `alguno?`, del ejemplo
[5-4-alguno-y-todos](./seccion-5-4.md).

## Ejercicio 5-4-14 — Tomar y descartar mientras {#ejercicio-5-4-14}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(filtrar even? '(2 4 5 6))` | `(2 4 6)` |
| `(tomar-mientras even? '(2 4 5 6))` | `(2 4)` |
| `(descartar-mientras even? '(2 4 5 6))` | `(5 6)` |
| `(tomar-mientras even? '(1 2 4))` | `()` |
| `(descartar-mientras even? '(1 2 4))` | `(1 2 4)` |

`filtrar` se queda con el 6 aunque antes haya un 5 que no cumple; `tomar-mientras` se detiene en el
5, y el 6 no llega a mirarse. `descartar-mientras` da justo lo que `tomar-mientras` deja afuera,
empezando por el 5.

**A. Primero, sin abstracciones.** Es el molde «filtrar» de la sección 3.5 con la pregunta escrita
adentro, `positive?`, y un solo cambio: cuando el primero no cumple, la respuesta es `'()`, sin
llamada recursiva. Con `(12 7 3 -1 5 8)`: el 12 va, el 7 va, el 3 va, y en el -1 la lista se corta.
El 5 y el 8 no se miran.

La versión intermedia que falla copia el molde entero, con `(else (primeros-positivos (cdr l)))` en
la tercera cláusula: eso es filtrar los positivos, y da `(12 7 3 5 8)`.

**B. La pregunta como argumento.** `tomar-mientras` es `primeros-positivos` con `p` en lugar de
`positive?`, la receta de abstracción de la sección 5.2. Con ella, **A** es
`(tomar-mientras positive? l)`, como en la alternativa de abajo. Como la recursión se corta en el
primero que no cumple, una pregunta que fallaría con un elemento posterior no se llega a hacer:

```scheme sin-ejecutar
(tomar-mientras (lambda (x) (> (/ 10 x) 1)) '(2 5 20 0))   ; ⇒ (2 5)
```

En el 20 la pregunta da `#f`, y el 0 no se mira: no hay división por cero. Una prueba lo comprueba.

**C. Descartar.** Mientras el primero cumple, se lo quita y se sigue con el resto; el primero que no
cumple queda, con todo lo que le sigue, así que la tercera cláusula devuelve `l` entera. La lista
vacía da `'()` en los dos casos.

**La ley de las dos.** Lo que se toma, seguido de lo que queda, es la lista original:

```scheme sin-ejecutar
(append (tomar-mientras p l) (descartar-mientras p l))   ; ⇒ l
```

para cualquier `p` y cualquier lista `l`. Las pruebas lo comprueban con `even?`, con una `lambda`,
con `symbol?` (todos cumplen), con `string?` (ninguno cumple) y con la vacía. La ley se demuestra por
inducción sobre `l` (sección 6.8): en la vacía, los dos lados son `'()`; si el primero no cumple,
`tomar-mientras` da `'()` y `descartar-mientras` da `l`; si cumple, los dos lados empiezan con
`(car l)`, y del resto se encarga la hipótesis inductiva.

**D. Las dos, encadenadas.** Una cadena se vuelve lista de caracteres con `string->list`, y de vuelta
con `list->string`. Sacar los espacios del principio es descartar mientras el carácter es
`#\space`. La primera palabra son dos pasos: descartar los espacios, y tomar mientras el carácter no
es un espacio.

::: solucion 5-4-14
:::

**Ambigüedades.** «Positivo» deja afuera al 0: `(primeros-positivos '(3 0 2))` es `(3)`. Y un blanco,
aquí, es solo el espacio: una tabulación o un salto de línea no cuentan. Para contarlos, R5RS trae
`char-whitespace?`, que se puede pasar en lugar de la `lambda`.

**Lo que Verificar no ve.** Que **A** no reciba funciones, y que **D** no tenga recursión propia: las
pruebas comparan valores.

**Otras soluciones.** Con la ley, `descartar-mientras` no necesita su propia recursión: lo que queda
empieza donde termina lo que se toma, y `list-tail`, de R5RS, quita esa cantidad de elementos del
principio. Recorre el principio dos veces, una para tomar y otra para quitar, y da los mismos
valores:

::: solucion 5-4-14 con-list-tail
:::

::: haskell
Haskell trae las dos funciones con los nombres de la guía de la cátedra, `takeWhile` y `dropWhile`,
y una tercera, `span`, que da el par de las dos en un solo recorrido:

```haskell
takeWhile :: (a -> Bool) -> [a] -> [a]
takeWhile _ [] = []
takeWhile p (x:xs)
  | p x       = x : takeWhile p xs
  | otherwise = []

dropWhile :: (a -> Bool) -> [a] -> [a]
dropWhile _ [] = []
dropWhile p (x:xs)
  | p x       = dropWhile p xs
  | otherwise = x : xs

-- span p xs == (takeWhile p xs, dropWhile p xs)
span even [2, 4, 5, 6]          -- ([2,4],[5,6])
takeWhile (/= ' ') "mate amargo" -- "mate"
```

Como Haskell evalúa de manera perezosa (secciones 6.2 y 6.3), `takeWhile` sirve también con listas
infinitas: `takeWhile (< 20) [1, 3 ..]` da `[1,3,5,7,9,11,13,15,17,19]`, porque la lista se
construye solo hasta el primero que no cumple.
:::

**Referencias.** `tomar-mientras` y `descartar-mientras` son el `take-while` y el `drop-while` de la
guía de orden superior de la cátedra; `filtrar`, del ejemplo 5-4-filtrar. La sección 5.6 escribe
`filtrar` con `plegar-derecha`; `tomar-mientras` también se puede escribir así, y
`descartar-mientras` no tan fácilmente, porque necesita la lista que queda, no solo los elementos.

## Ejercicio 5-4-15 — Valores etiquetados {#ejercicio-5-4-15}

**Ejemplos primero.** Las teclas de los ocho abonados son Ada y Bea `(2 3 2)`, Ana `(2 6 2)`, Ema
`(3 6 2)`, Eva `(3 8 2)`, Lu `(5 8)`, Luz `(5 8 9)` y Teo `(8 3 6)`. Con la lista `etiquetados`:

| Tecla | Abonados de `con-primera-etiqueta` | Etiquetas que les quedan |
|---|---|---|
| 2 | Ada, Bea, Ana | `(3 2)`, `(3 2)`, `(6 2)` |
| 5 | Lu, Luz | `(8)`, `(8 9)` |
| 7 | ninguno | |

**La versión de primer orden.** El ejercicio 4-4-27 trae `con-primera-etiqueta` escrita con
recursión: el molde «filtrar» de la sección 3.5, con una diferencia. Cuando el etiquetado cumple, no
se pone él en el resultado, sino `(sin-primera-etiqueta (car es))`:

```scheme sin-ejecutar
(define (con-primera-etiqueta es tecla)
  (cond ((null? es) '())
        ((= (primera-etiqueta (car es)) tecla)
         (cons (sin-primera-etiqueta (car es))
               (con-primera-etiqueta (cdr es) tecla)))
        (else (con-primera-etiqueta (cdr es) tecla))))
```

Esa recursión hace dos trabajos a la vez: elige y transforma. Separados, cada uno tiene su
abstracción: elegir es `filtrar`, y transformar cada elemento es `map`.

**A. Filtrar, después transformar.** La pregunta de `filtrar` necesita la tecla, que es un
parámetro de `con-primera-etiqueta`: una `lambda` escrita adentro la ve. Lo que queda pasa a `map`
con `sin-primera-etiqueta`, que ya es una función de un argumento y se pasa por su nombre:

```scheme sin-ejecutar
(define (con-primera-etiqueta es tecla)
  (map sin-primera-etiqueta
       (filtrar (lambda (e) (= (primera-etiqueta e) tecla)) es)))
```

El orden de los pasos importa. Al revés, `map` primero y `filtrar` después, la pregunta llega tarde:
los etiquetados ya perdieron la etiqueta que se quería mirar, y `primera-etiqueta` mira la que
seguía. Con la tecla 2, quedarían los que tienen un 2 en **segundo** lugar, y uno de una sola tecla,
como un etiquetado `(5)`, daría un error al pedir la primera de ninguna.

**B. Un `map` sobre las teclas.** El reparto es una lista de ocho resultados, uno por tecla: `map`
sobre `(2 3 4 5 6 7 8 9)`, con una `lambda` que recibe la tecla y ve la lista `es`. La versión del
ejercicio 4-4-27 contaba las teclas con una recursión de 2 a 9; aquí la lista de las teclas está
escrita, y `map` la recorre.

::: solucion 5-4-15
:::

**La regla de oro.** La solución no mira adentro de un etiquetado: usa `primera-etiqueta` y
`sin-primera-etiqueta`. Por eso las dos últimas pruebas cambian la representación, como las del
ejercicio 4-4-27, y la solución sigue andando.

**Lo que Verificar no ve.** Que no haya recursión: las pruebas comparan los valores, y la versión de
4-4-27 los da iguales.

**Otras soluciones.** Con `mapeo-aplanado`, de la sección 5.2, en una sola pasada: cada etiquetado
da una lista de cero elementos, si no es de la tecla, o de uno, ya sin la etiqueta, si lo es.
`mapeo-aplanado` junta esas listas, y las vacías desaparecen. Elegir y transformar vuelven a estar
juntos, como en la recursión, pero sin escribirla.

::: solucion 5-4-15 con-mapeo-aplanado
:::

Las de primer orden, del ejercicio 4-4-27:

::: solucion 5-4-15 de-primer-orden
:::

**Referencias.** Los valores etiquetados, la guía telefónica y `con-primera-etiqueta` son de los
ejercicios 4-4-18 y 4-4-27, en la [práctica de la sección 4.4](../capitulo-04-arboles-y-grafos/practica-4-4.md);
la solución de 4-4-27 anunciaba este ejercicio. *Concrete Abstractions* escribe así todos los
recorridos de la guía: los dos filtros de `valores-sin-etiquetas` y `con-etiquetas` también son
`filtrar`, y la guía de cada lista del reparto, un `map`. Encadenar `filtrar` y `map` es una
tubería, el tema de la sección 5.5.

## Ejercicio 5-4-16 — Empacar {#ejercicio-5-4-16}

**Cómo trabaja `empaque`.** Con los datos del bloque y `dentro-de-la-capacidad?`, los platos y los
vasos llenan el contenedor chico; la lavandina, el arroz y la yerba van al mediano; los libros, el
detergente y los fideos, al grande, que ya tenía las sartenes, y las toallas no entran en ninguno:

```scheme sin-ejecutar
(empaque objetos dentro-de-la-capacidad? contenedores)
⇒ ((toallas) ((chico 2 (vasos platos))
              (mediano 3 (yerba arroz lavandina))
              (grande 4 (fideos detergente libros sartenes))))
```

`empaque` no sabe qué pregunta la prueba: solo la aplica al objeto y a cada contenedor. Cambiar la
prueba cambia el empaque sin tocar `empaque`, y eso es lo que piden las cinco partes.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `((con-exceso-de 1) 'vasos (crea-contenedor 'chico 2 '(platos tazas)))` | `#t`: quedaría con 3, uno de más |
| `((con-exceso-de 1) 'mate (crea-contenedor 'chico 2 '(platos tazas vasos)))` | `#f`: quedaría con 4 |
| `((compatibles-segun incompatibles) 'arroz (crea-contenedor 'c 3 '(platos lavandina)))` | `#f` |
| `((compatibles-segun incompatibles) 'lavandina (crea-contenedor 'c 3 '(yerba)))` | `#f`: el par está al revés |
| `((prueba-conjunta '()) 'mate (crea-contenedor 'chico 2 '(platos tazas vasos)))` | `#t` |

**A. Primero, con todos los datos juntos.** La pregunta depende de `n`, del objeto y del
contenedor. Con el objeto guardado, el contenedor tendría un objeto más que ahora; no pasa la
capacidad en más de `n` si `largo + 1 ≤ capacidad + n`, que en enteros es lo mismo que
`largo < capacidad + n`:

```scheme sin-ejecutar
(define (entra-con-exceso? n objeto c)
  (< (length (contenedor-contenido c))
     (+ (contenedor-capacidad c) n)))
```

**Después, la fábrica.** `con-exceso-de` recibe solo `n` y devuelve la `lambda` del objeto y el
contenedor, que ve a `n`. Con `n` igual a 0 da la misma respuesta que `dentro-de-la-capacidad?`.
La `lambda` recibe el objeto aunque no lo mire: `empaque` aplica toda prueba a dos argumentos (ver
la fila de la tabla que da error).

**Una versión que falla.** Si la fábrica devuelve la respuesta en lugar de la prueba,

```scheme sin-ejecutar
(define (con-exceso-de n)
  (< (length (contenedor-contenido c)) (+ (contenedor-capacidad c) n)))
```

`(con-exceso-de 1)` ya es un error: `c` no tiene valor, porque el contenedor llega después, cuando
`empaque` prueba cada uno. Falta la `lambda`, que es la que espera el objeto y el contenedor.

**B. Una pregunta adentro de otra.** El objeto entra si **no hay ningún** objeto en el contenedor
que forme un par prohibido con él: es `alguno?` negado. La pregunta que se le pasa a `alguno?` es
una `lambda` de un objeto `otro` del contenedor, que ve al objeto nuevo y a la lista de pares:
`(cons objeto otro)` o `(cons otro objeto)` está en la lista. `member` compara con `equal?`, y por
eso encuentra un par igual aunque sea otro par. Si la lista de pares está vacía, `member` nunca lo
encuentra, y todo entra.

**C. Una lista de funciones.** `todos?` recorre una lista y le hace a cada elemento una pregunta.
Aquí los elementos son pruebas, y la pregunta para cada una es «¿aceptás este objeto en este
contenedor?»: `(lambda (prueba) (prueba objeto c))`, que aplica el elemento de la lista. Con la lista
vacía, `todos?` da `#t`: la conjunción de ninguna prueba acepta todo.

**D. Empaques encadenados.** El diseño en cuatro pasos, con la lista de cuatro pruebas de las
pruebas de Verificar (capacidad y compatibilidad; uno de más y compatibilidad; capacidad; uno de
más):

1. La respuesta esperada deja todo ubicado: las toallas, que no entraban, van al chico, con uno de
   más.
2. La lista de pruebas es la primera delante del resto.
3. Se supone que `empaque-sucesivo`, con el resto de las pruebas, ya empaca bien lo que le llegue.
4. Lo que le llega es lo que dejó `empaque` con la primera prueba: los objetos sin ubicar, el `car`
   del resultado, y los contenedores cargados, su `cadr`.

Los casos base son dos: sin objetos no hay nada que empacar, y sin pruebas no hay con qué. La
llamada recursiva es la última acción del cuerpo: el proceso es iterativo (sección 3.7).

**E.** Un empaque respeta la capacidad si **todos** sus contenedores tienen a lo sumo su capacidad:
`todos?` sobre el `cadr` del empaque, con `<=`. Sin contenedores, respeta.

**La tabla.** Las respuestas no dependen de cómo se escribió cada función, sino de lo que hace la
prueba que recibe `empaque`. La solución muestra el código y, después, la tabla con la explicación
de cada fila.

::: solucion 5-4-16
:::

**Por qué la prueba recibe el objeto.** En la fila que da error con una `lambda`, la prueba solo
mira el contenedor, y por eso parece que el objeto sobra. Pero `empaque` aplica la prueba a dos argumentos, y todas las
pruebas tienen la misma firma: así una sirve en lugar de otra, y `prueba-conjunta` puede combinar
`dentro-de-la-capacidad?`, que no mira el objeto, con `compatibles-segun`, que sí. Quitarle un
parámetro a una sola rompe el acuerdo.

**Ambigüedades.** «Uno de más» cuenta después de guardar el objeto, como pide el enunciado: con `n`
igual a 1, un contenedor de capacidad 2 puede terminar con 3. La fuente original pregunta por un
estudiante y una habitación, con la misma cuenta. En D, el resultado guarda el orden de los objetos
sin ubicar de la última vuelta, y el contenido de cada contenedor queda con el último guardado
primero, como hace `con-objeto`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si B usa `alguno?` y C usa
`todos?`.

**Otras soluciones.** B y E se pueden escribir con `filtrar`: no hay ningún objeto que choque si el
filtro de los que chocan queda vacío, y el empaque respeta si el filtro de los contenedores
excedidos queda vacío. C se puede escribir sin `todos?`, con recursión sobre la lista de pruebas:
la conjunción de ninguna acepta siempre, y la de una lista es la primera **y** la conjunción del
resto. Cada llamada a `prueba-conjunta` devuelve una `lambda`. En A, la cuenta puede seguir al
enunciado, `largo + 1 ≤ capacidad + n`.

::: solucion 5-4-16 con-filtrar
:::

**Referencias.** La barrera de registros es de la sección 4.1; `alguno?`, `todos?` y `filtrar`, de
esta sección. Las fábricas de pruebas son como `mayor-que` de la sección 5.3. `prueba-conjunta`
junta varias funciones en una: la sección 5.5 hace lo mismo con `componer`. `empaque-sucesivo` recorre la lista de pruebas y lleva el
empaque de una vuelta a la otra: la sección 5.6 llama plegado a ese recorrido.

## Ejercicio 5-4-17 — Los nodos que cumplen {#ejercicio-5-4-17}

**Ejemplos primero.** El árbol `a` de las pruebas, con los impares resaltados:

```dot
digraph {
  node [shape=circle, fixedsize=true, width=0.45, fontsize=12]
  ordering=out
  n8 [label="8"]
  n15 [label="15", color="#e8590c", penwidth=2.5]
  n6 [label="6"]
  n2 [label="2"]
  n9 [label="9", color="#e8590c", penwidth=2.5]
  v6 [style=invis]
  n11 [label="11", color="#e8590c", penwidth=2.5]
  n8 -> n15
  n8 -> n6
  n15 -> n2
  n15 -> n9
  n6 -> v6 [style=invis]
  n6 -> n11
}
```

| Llamada | Valor |
|---|---|
| `((nodos-que-cumplen odd?) a)` | `(15 9 11)` |
| `((nodos-que-cumplen even?) a)` | `(8 2 6)`: en preorden; en inorden serían `(2 8 6)` |
| `((nodos-que-cumplen odd?) arbol-vacio)` | `()` |
| `((nodos-transformados-si odd? -) a)` | `(8 (-15 (2 () ()) (-9 () ())) (6 () (-11 () ())))` |
| `((nodos-transformados-si odd? -) arbol-vacio)` | `()` |

El orden de la lista no es un detalle: el enunciado lo fija en preorden, que es el que usan los
ejemplos del parcial de la cátedra, y por eso la prueba con los pares distingue un recorrido de
otro.

**A. Primero, con la pregunta y el árbol juntos.** Una función de dos argumentos sigue el molde
«árbol» de la sección 4.2: el vacío no tiene nodos; si no, se juntan los del izquierdo y los del
derecho, y la raíz va adelante solo si cumple `p`:

```scheme sin-ejecutar
(define (nodos-de-que-cumplen p a)
  (if (arbol-vacio? a)
      '()
      (let ((de-los-hijos (append (nodos-de-que-cumplen p (arbol-izq a))
                                  (nodos-de-que-cumplen p (arbol-der a)))))
        (if (p (arbol-raiz a))
            (cons (arbol-raiz a) de-los-hijos)
            de-los-hijos))))
```

El diseño en cuatro pasos, con `odd?` y el árbol `a`:

1. La respuesta esperada es `(15 9 11)`.
2. El árbol es la raíz 8 con dos hijos: el de raíz 15 y el de raíz 6.
3. Se supone que la recursión ya da `(15 9)` para el izquierdo y `(11)` para el derecho.
4. Se juntan con `append`, `(15 9 11)`, y como 8 no es impar, no se le agrega adelante.

Es el molde «filtrar» de la sección 3.5, pero sobre un árbol: la lista vacía se cambia por el árbol
vacío, y el resto de la lista, por los dos hijos.

**Después, la fábrica.** `nodos-que-cumplen` recibe solo `p`, y devuelve la función del árbol. La
recursión no puede estar en la fábrica, porque la fábrica no recibe ningún árbol: va en una función
interna, `juntados`, que ve a `p` y se llama a sí misma, y la fábrica la devuelve, como `aplicada-si`
en su primera versión, del ejemplo 5-3-aplica-si. `(nodos-que-cumplen odd?)` es un procedimiento;
lo que da la lista es aplicarlo a un árbol.

**Una versión que falla.** Si la fábrica se llama a sí misma con los hijos,
`(append (nodos-que-cumplen (arbol-izq a)) …)`, falla por dos razones: `a` no tiene
valor dentro de la fábrica, y `(nodos-que-cumplen (arbol-izq a))` le pasaría un árbol en el lugar
del predicado. La llamada recursiva es a la función que **recibe el árbol**, `juntados`.

**B. El mismo árbol, otros valores.** Un árbol con la misma forma se arma con `crea-arbol` en cada
nodo: el valor nuevo (`f` de la raíz, si cumple `p`, o la raíz como estaba) y los dos hijos
transformados. El vacío queda vacío, y por eso la forma no cambia: cada nodo da un nodo y cada vacío,
un vacío. Es `aplicada-si` de la sección 5.3 llevada de las listas a los árboles; la decisión de
cada valor es la misma, `(if (p x) (f x) x)`.

::: solucion 5-4-17
:::

**Ambigüedades.** El parcial de 2023 no dice en qué orden van los valores; sus ejemplos son los del
preorden, y el enunciado lo fija. En el de 2025, `f` se aplica al valor de **cada** nodo que cumple
la condición, sin volver a preguntar después: si `f` da un valor que también cumple `p`, no se le
aplica otra vez. Los parciales representan el vacío con `nil` (2023) o con `()` (2025); con la
barrera de la sección 4.2, la solución no depende de cuál se elija: solo cambian `arbol-vacio` y
`arbol-vacio?`.

**Lo que Verificar no ve.** Las pruebas comparan las listas y los árboles: no ven si A se escribió
con recursión o con `filtrar`.

**Otras soluciones.** A es dos pasos encadenados: el preorden de la sección 4.2 da todos los valores
en el orden pedido, y `filtrar` se queda con los que cumplen `p`. No hace falta escribir otra
recursión: es la idea de esta sección, generar todo y filtrar. En B, la función devuelta puede ser
una `lambda` que, para los hijos, le pide a la fábrica otra igual,
`((nodos-transformados-si p f) (arbol-izq a))`: cada llamada fabrica una función nueva, que hace lo
mismo que la anterior.

::: solucion 5-4-17 con-preorden
:::

**Referencias.** La barrera, el molde «árbol» y `preorden` son de la sección 4.2; `aplicada-si`, del
ejemplo 5-3-aplica-si; `arbol-mapeo`, del ejercicio 5-2-01, transforma todos los valores de un árbol
n-ario, sin preguntar. La sección 5.6 junta los valores de un árbol con un plegado, `plegar-arbol`.

## Ejercicio 5-4-18 — Pertenecer con filtrar {#ejercicio-5-4-18}

**Ejemplos primero.** Con `(ceibo tala ombu)`:

| Llamada | Lo filtrado | Valor |
|---|---|---|
| `(pertenece? 'tala '(ceibo tala ombu))` | `(tala)` | `#t` |
| `(pertenece? 'pino '(ceibo tala ombu))` | `()` | `#f` |
| `(pertenece? 3 '(3 1 3))` | `(3 3)` | `#t` |
| `(pertenece? 'ceibo '())` | `()` | `#f` |

**A. Dos pasos.** Primero, los elementos iguales a `x`: es un filtro con la pregunta «es igual a
`x`», una `lambda` que ve a `x` desde afuera, `(lambda (y) (equal? y x))`. Después, si hay alguno:
la lista filtrada no es vacía, `(not (null? …))`.

::: solucion 5-4-18
:::

**Una versión que falla.** Devolver lo filtrado, `(filtrar (lambda (y) (equal? y x)) l)`, parece
servir en un `if`, porque `(tala)` cuenta como verdadero. Pero en Scheme la lista vacía también es
verdadera (sección 1.6): `(if (filtrar …) 'esta 'no-esta)` diría `esta` siempre. Además no cumple la firma: la prueba «repetido: #t, no la lista» espera `#t`, y recibe
`(3 3)`.

**B. Por qué es correcta.** MacLennan prueba primero una propiedad de cualquier filtro, para
cualquier predicado $P$, lista $S$ y valor $x$ (escribiendo $\mathit{fil}\;P\;S$ por
`(filtrar p s)` y $x \in S$ por «`x` es un elemento de `s`»):

$$
x \in \mathit{fil}\;P\;S \iff P\,x \land x \in S
$$

Sale de tres lemas, que se leen en las cláusulas de `filtrar`:

1. **Lo filtrado está en la lista**: si $x \in \mathit{fil}\;P\;S$, entonces $x \in S$. La única
   cláusula que agrega un elemento al resultado es la segunda, y agrega `(car l)`, que es de la
   lista.
2. **Lo filtrado cumple la pregunta**: si $x \in \mathit{fil}\;P\;S$, entonces $P\,x$. Esa misma
   cláusula agrega `(car l)` solo cuando `(p (car l))` es verdadero.
3. **No se pierde ninguno**: si $x \in S$ y $P\,x$, entonces $x \in \mathit{fil}\;P\;S$. Este no se
   ve de una mirada: se demuestra por inducción sobre la lista, con el método de la sección 6.8.

Los dos primeros dan la flecha de izquierda a derecha, y el tercero, la otra. Con la propiedad, la
corrección de `pertenece?` es una cadena de igualdades, como las de la sección 2.7, con
$P = [\,=x\,]$, la pregunta «es igual a $x$»:

$$
\begin{aligned}
\lnot\,\mathit{null}\,(\mathit{fil}\;[\,=x\,]\;S)
&\iff \exists y.\; y \in \mathit{fil}\;[\,=x\,]\;S
  && \text{una lista no vacía tiene algún elemento} \
&\iff \exists y.\; y = x \land y \in S
  && \text{la propiedad, con } P = [\,=x\,] \
&\iff x \in S
  && \text{el único } y \text{ igual a } x \text{ es } x
\end{aligned}
$$

El lado izquierdo es lo que calcula `pertenece?`; el derecho, lo que tiene que calcular. La
demostración no mira la recursión de `pertenece?`, que no tiene: todo el trabajo está en la
propiedad de `filtrar`, que se prueba una sola vez y sirve para cada función escrita con un filtro.
Es la ventaja que MacLennan señala de las funciones de orden superior.

**Por qué es menos eficiente.** `filtrar` recorre **toda** la lista, siempre: con
`(pertenece? 'ceibo '(ceibo tala ombu))` arma `(ceibo)` comparando los tres elementos, aunque la
respuesta ya se sabía en el primero. La de la sección 3.2 se detiene en cuanto encuentra a `x`. En
una lista de un millón de elementos con `x` al principio, una hace un millón de comparaciones y la
otra, una. MacLennan nota que en una computadora paralela, que compara todos a la vez, las dos
tardarían lo mismo.

**Lo que Verificar no ve.** Que A no use recursión: las pruebas comparan valores, y la `pertenece?`
de la sección 3.2 también pasa. Tampoco ve la diferencia de eficiencia: con estas listas, las dos
terminan enseguida, y como `equal?` no da error con ningún par de valores, no hay una prueba sin
efectos que muestre que `filtrar` siguió comparando. En la parte C se compara el valor de cada
expresión.

**Otras soluciones.** Con la pregunta fabricada por `igual-a`, del ejemplo 5-3-fabricas, y
`pair?` en lugar de `(not (null? …))`: una lista no vacía es un par.

::: solucion 5-4-18 con-igual-a
:::

Con `alguno?`, del ejemplo [5-4-alguno-y-todos](./seccion-5-4.md): la pregunta es la misma, pero
`alguno?` se detiene en el primer elemento igual a `x`, como la de la sección 3.2. Es la versión
eficiente sin recursión propia.

::: solucion 5-4-18 con-alguno
:::

**C. La intersección y la diferencia.** MacLennan escribe la intersección de $S$ y $T$ como
$\mathit{fil}\;[\,\in S\,]\;T$: filtrar una lista con la pregunta «pertenece a la otra». Con la
propiedad de los filtros, su corrección es otra cadena de dos pasos:
$x \in \mathit{fil}\;[\,\in S\,]\;T \iff x \in S \land x \in T$. La diferencia niega la pregunta, y
con `rechazados`, del ★ 5-4-01, no hace falta el `not`. Son la `interseccion` del ejemplo
[5-4-filtrar](./seccion-5-4.md) y la diferencia de la sección 3.8, sin recursión.

**Referencias.** `pertenece?` es del ejemplo 3-2-pertenece, y sus pruebas, las de ese ejemplo y del
ejercicio 3-2-02. Las igualdades como justificación están en la sección 2.7, y la inducción sobre
listas, que demuestra el tercer lema, en la 6.8.

## Ejercicio 5-4-19 — Comprensiones escritas con map y filtrar {#ejercicio-5-4-19}

**De la comprensión al código.** Cada parte de la comprensión tiene su lugar en el código:

| En Haskell | En Scheme |
|---|---|
| `x <- lista` | la lista que recorre `filtrar`, y la variable de las dos `lambda` |
| `, condicion` | el cuerpo de la `lambda` de `filtrar` |
| `expr \|` | el cuerpo de la `lambda` de `map` |

`[2 * x | x <- numeros, even x]` es `(map (lambda (x) (* 2 x)) (filtrar (lambda (x) (even? x)) numeros))`:
primero se filtra, después se transforma. El orden importa: transformar primero y filtrar después
preguntaría si el **doble** es par, y todos lo son.

**C. A mano.** Es el ejercicio 3-8-11 otra vez, que escribió las mismas comprensiones con una
recursión cada una. Ahora no hace falta ninguna: la recursión es la de `filtrar`, y cada función
cabe en una línea. Cuando `expr` es la variable misma, como en `[x | x <- numeros, x < 7]`, no hay
nada que transformar, y alcanza con el filtro. `elem` de Haskell es `pertenece?`. Y la pregunta de
`filtrar` puede ser el nombre de un predicado, `odd?`, en lugar de `(lambda (x) (odd? x))`: hacen lo
mismo.

**A. El código como dato.** El valor de `comprension-como-codigo` es una lista de tres elementos: el
símbolo `map`, la lista `(lambda (x) (* x x))` y la lista `(filtrar …)`. La cuasicita escribe esa
lista tal como se ve, con una coma delante de cada lugar que se llena con el valor de un parámetro:

```scheme sin-ejecutar
`(map (lambda (,var) ,expr)
      (filtrar (lambda (,var) ,condicion) ,lista))
```

`map`, `lambda` y `filtrar` quedan citados: son símbolos del código que se arma, no los
procedimientos. `var` va entre paréntesis, porque es la lista de parámetros de la `lambda`:
`(,var)` da `(x)`.

**Una versión que falla.** Con la cita común, `'(map (lambda (var) expr) …)`, no se reemplaza nada:
el resultado tiene los símbolos `var`, `expr` y `lista`, iguales en todas las llamadas. Y sin
cita, `(map (lambda (var) expr) …)` **ejecuta** el `map`: `filtrar` no está en el bloque de la
parte A, y aunque estuviera, `lista` es el símbolo `numeros`, no una lista.

**B. Dos preguntas, en orden.** Primero se arma lo de adentro: la lista filtrada, o la lista sola
si la condición es `#t`. Después, el `map` alrededor, o nada si `expr` es la variable. Así los
cuatro casos salen de dos `if`, sin repetir código. `#t` se compara con `eq?`, que sirve para los
booleanos; `expr` se compara con `equal?`, porque puede ser una lista.

::: solucion 5-4-19
:::

**Por qué no se evalúa.** El código armado se podría ejecutar con `eval`, pero `eval` no se usa en
la Parte I. Verificar compara la lista, que es un dato como cualquier otro: para ver qué calcula,
se la copia en un bloque, con `filtrar` definido, y se ejecuta. La última fila de la parte C es
justamente esa lista, escrita a mano con una cita.

**Ambigüedades.** «Si `expr` es la misma `var`» se lee como el mismo símbolo: `'y` con la variable
`x` no es la variable, y lleva su `map` (es la función constante que da `y` para cada elemento).
La condición se simplifica solo si es el booleano `#t`; una condición que siempre da verdadero,
como `(number? 5)`, se deja como está: reconocerla pediría evaluarla.

**Lo que Verificar no ve.** Que A use cuasicita: con `list` y citas, la alternativa de abajo, arma
la misma lista. En la parte C se compara el valor: una lista escrita a mano también da ✓.

**Otras soluciones.** Sin cuasicita, cada lista se arma con `list`, y cada símbolo fijo va citado.
Se lee peor, porque la forma del código queda repartida entre las llamadas a `list`; B, con un
`cond` de cuatro cláusulas, una por caso.

::: solucion 5-4-19 con-list
:::

::: haskell
```haskell
[2 * x | x <- numeros, even x]
-- es lo mismo que
map (\x -> 2 * x) (filter even numeros)
```

El informe de Haskell define las comprensiones por traducción a otras expresiones, como hace
`comprension-como-codigo`; con un generador y una condición, la traducción equivale a `map` y
`filter`. Una comprensión con dos generadores,
`[(x, y) | x <- xs, y <- ys]`, necesita además el `mapeo-aplanado` de la sección 5.2; vuelve en la
sección 5.9.
:::

**Referencias.** Las comprensiones de Haskell aparecieron en las secciones 3.5 y 3.8, y el
ejercicio 3-8-11 las escribió con recursión; el índice del capítulo 3 anunció que volvían aquí,
como un generador y un filtro. La cuasicita es de la sección 1.4. La sección 5.5 llama tubería a un
filtro seguido de un `map`, y lo escribe con `componer`.

## Ejercicio 5-4-20 — Simétricos y balanceados {#ejercicio-5-4-20}

**Ejemplos primero.** Cuántos árboles da cada paso, para algunos `n`:

| `n` | `(length (balanceados n))` | Simétricos entre ellos |
|---|---|---|
| 0 | 1 | 1: el vacío |
| 1 | 1 | 1: una hoja |
| 2 | 2 | 0 |
| 3 | 1 | 1 |
| 4 | 4 | 0 |
| 5 | 4 | 2 |
| 9 | 16 | 4 |
| 57 | 65536 | 256 |

Con 5 nodos, la raíz se lleva uno y quedan dos para cada lado. `balanceados` da los cuatro árboles
que se arman con los dos balanceados de 2 nodos, `(x () (x () ()))` y `(x (x () ()) ())`, a cada
lado. Son simétricos los dos en que un lado es el espejo del otro:

```scheme sin-ejecutar
((x (x () (x () ())) (x (x () ()) ()))
 (x (x (x () ()) ()) (x () (x () ()))))
```

**A. Primero, con la pregunta escrita adentro.** El molde «filtrar» de la sección 3.5, sobre una
lista de árboles, con `simetrico?` fija en la segunda cláusula:

```scheme sin-ejecutar
(define (simetricos-entre arboles)
  (cond ((null? arboles) '())
        ((simetrico? (car arboles))
         (cons (car arboles) (simetricos-entre (cdr arboles))))
        (else (simetricos-entre (cdr arboles)))))
```

Esa recursión es la de `filtrar` con la pregunta ya elegida. Pasándole la pregunta a `filtrar`, A
es una línea: se generan los balanceados y se quedan los que responden que sí a `simetrico?`. El
orden es el de `balanceados`, porque `filtrar` no cambia el orden de lo que deja pasar.

Una versión que falla: `(map simetrico? (balanceados 5))` da `(#f #t #t #f)`, una respuesta por
árbol, y no los árboles. `map` transforma cada elemento; `filtrar` decide cuáles quedan.

**C. Por qué con n par no hay ninguno.** Un árbol simétrico tiene a la derecha el espejo de la
izquierda, y el espejo tiene la misma cantidad de nodos que el original: los dos lados tienen la
misma cantidad. Con la raíz, el total es $2k + 1$, impar. Con `n` par, los $n - 1$ nodos que quedan
no se pueden repartir en dos mitades iguales, y ningún árbol de `n` nodos es simétrico. La
excepción es `n` = 0: el vacío no tiene raíz que repartir, y es simétrico.

**B. Armar solo los simétricos.** Con `n` impar, las dos mitades tienen $k = (n - 1)/2$ nodos. A la
izquierda puede ir cualquier balanceado de `k` nodos, y una vez elegido el izquierdo, el derecho
queda fijado: es su espejo, que también está completamente balanceado, porque en cada nodo las dos
cantidades solo cambian de lado. Hay entonces un simétrico por cada balanceado de `k` nodos:

```scheme sin-ejecutar
(map (lambda (i) (crea-arbol 'x i (espejo i)))
     (balanceados (quotient (- n 1) 2)))
```

Sale en el mismo orden que A: `balanceados` arma, para cada izquierdo `i` en orden, un árbol con
cada derecho, y de esos solo uno, el de `(espejo i)`, es simétrico. Los casos son tres: el vacío,
los pares, que no tienen ninguno, y los impares.

::: solucion 5-4-20
:::

**C. Cuántos hay con 57 nodos.** `(length (simetricos-armados 57))` da 256, al instante: arma un
árbol por cada uno de los 256 balanceados de 28 nodos. `(length (simetricos-balanceados 57))` da lo
mismo, pero antes genera los 65536 árboles completamente balanceados de 57 nodos y le pregunta a
cada uno si es simétrico: en Hoot tarda unos tres segundos, cerca del límite de cinco que tiene el
navegador. Generar y filtrar es la manera más fácil de acertar; cuando lo que se descarta es
casi todo, conviene pensar cómo generar solo lo que sirve, como hace `balanceados` en el ejemplo
de la sección.

**Ambigüedades.** «Simétrico» mira solo la forma, como en el ★ 4-2-03; aquí todos los nodos tienen
`x`, así que la forma es todo lo que distingue un árbol de otro. El enunciado fija el orden (el de
`balanceados`), y por eso las pruebas comparan las listas con `equal?`.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A tiene recursión, ni si B
genera árboles de más. Una B escrita como A pasa las mismas pruebas, solo que más despacio.

**Otras soluciones.** La versión de primer orden de A, completa, con `simetricos-entre`:

::: solucion 5-4-20 de-primer-orden
:::

B con `map` de dos listas (sección 1.8): la lista de los izquierdos y la de sus espejos, que tienen
el mismo largo; el k-ésimo árbol junta el k-ésimo de cada una. Con `n` par, la lista de izquierdos
es vacía, y `map` da la vacía.

::: solucion 5-4-20 map-de-dos-listas
:::

::: haskell
```haskell
simetricosBalanceados :: Int -> [Arbol]
simetricosBalanceados n = [a | a <- balanceados n, simetrico a]
```

Generar y filtrar es exactamente una comprensión de listas: un generador, `a <- balanceados n`, y
un filtro, `simetrico a`.
:::

**Referencias.** `balanceados` y `arboles-con-hijos` son del ejemplo 5-4-arboles-balanceados, que
generaba primero todos los árboles y los filtraba con `balanceado?`; `simetrico?` y `espejos?`, del
★ 4-2-03, y `espejo`, del ejemplo 4-2-espejo. El capítulo 4, en «Temas que se retoman», anunció este
filtrado. Generar candidatos y probarlos vuelve en la sección 5.9, con las ocho reinas y la
mochila.

## Ejercicio 5-4-21 — Balanceados en altura, de altura h {#ejercicio-5-4-21}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(balanceado-en-altura? arbol-vacio)` | `#t` |
| `(balanceado-en-altura? (crea-hoja 'x))` | `#t`: los dos hijos tienen altura -1 |
| `(balanceado-en-altura? (crea-arbol 5 (crea-hoja 2) arbol-vacio))` | `#t`: alturas 0 y -1 |
| `(balanceado-en-altura? (crea-arbol 1 (crea-arbol 2 (crea-hoja 3) arbol-vacio) arbol-vacio))` | `#f`: en la raíz, alturas 1 y -1 |
| `(balanceados-en-altura -1)` | `(())` |
| `(balanceados-en-altura 0)` | `((x () ()))` |
| `(balanceados-en-altura 1)` | `((x (x () ()) (x () ())) (x (x () ()) ()) (x () (x () ())))` |

Los tres de altura 1 son una raíz con dos hojas, con una hoja a la izquierda, o con una hoja a la
derecha. Una raíz con dos hijos vacíos tiene altura 0, y no cuenta.

**A. La pregunta en cada nodo.** La plantilla «Recursión sobre un árbol» de la sección 4.2: el vacío
está balanceado; un árbol no vacío lo está si en la raíz las dos alturas difieren a lo sumo en 1
**y** los dos hijos están balanceados. Es el `balanceado?` del ejercicio 4-2-13. Aquí cambia de
nombre porque en esta sección `balanceado?` es el del ejemplo 5-4-arboles-balanceados, que compara
**cantidades de nodos**, no alturas.

Una versión que falla mira solo la raíz:

```scheme sin-ejecutar
(define (balanceado-en-altura? a)
  (or (arbol-vacio? a)
      (<= (abs (- (altura (arbol-izq a)) (altura (arbol-der a)))) 1)))
```

Un árbol cuya raíz tiene hijos de alturas 2 y 1 pasa, aunque el hijo de altura 2 sea una cadena de
tres nodos. La prueba «bien en la raíz, mal más abajo» lo detecta.

Las dos ideas de balanceado no son la misma. Un árbol completamente balanceado (por cantidad de
nodos) está balanceado en altura, pero no al revés: un árbol cuyo hijo izquierdo es el árbol lleno
de 7 nodos y altura 2, y cuyo hijo derecho tiene 2 nodos y altura 1, está balanceado en altura, con
5 nodos de diferencia entre los dos lados.

**B. Generar, en cuatro pasos.**

1. **Un ejemplo:** los de altura 1, en la tabla.
2. **Su estructura:** un árbol no vacío tiene altura `h` cuando el más alto de sus hijos tiene
   altura `h` - 1, y está balanceado en altura cuando además los dos hijos están balanceados y sus
   alturas difieren a lo sumo en 1. Si uno tiene `h` - 1, el otro tiene `h` - 1 o `h` - 2: tres
   combinaciones, `(h-1, h-1)`, `(h-1, h-2)` y `(h-2, h-1)`.
3. **El resultado sobre lo más chico:** `(balanceados-en-altura (- h 1))` y
   `(balanceados-en-altura (- h 2))` dan los hijos posibles. Se confía en esas dos llamadas, como en
   toda recursión.
4. **Cómo combinar:** para cada combinación, `arboles-con-hijos` arma un árbol con cada izquierdo y
   cada derecho, y `append` junta las tres listas.

Los casos base son dos: el vacío es el único árbol de altura -1, y la hoja, el único de altura 0.
Hace falta el segundo porque, con `h` = 0, la regla pide hijos de altura -2. Sin él, la versión que
falla no termina: `(balanceados-en-altura -2)` pide `-3` y `-4`, y así sin fin.

Un `let` calcula cada lista de hijos una sola vez, y las tres combinaciones las comparten.

::: solucion 5-4-21
:::

**C. Cuántos hay.** De altura -1 a 3, `(map (lambda (h) (length (balanceados-en-altura h))) '(-1 0 1 2 3))`
da `(1 1 3 15 315)`. *Ninety-Nine Lisp Problems* cuenta la altura en **niveles**: para el libro, una
hoja tiene altura 1, y el vacío, 0. Su altura es siempre la del curso más uno, y sus 15 árboles «de
altura 3» son los 15 de altura 2 del curso. Los de altura 4 del curso son 108675: se generan en
menos de medio segundo, porque los subárboles se comparten entre los árboles de la lista.

**Por qué no generar y filtrar.** Un árbol de altura 3 tiene entre 4 y 15 nodos, y para filtrarlos
habría que generar con `arboles-de` todos los árboles de hasta 15 nodos: solo los de 15 son
9694845. Aquí el filtro no es una opción, y la recursión de la estructura genera solo los que
sirven.

**Ambigüedades.** El enunciado no fija el orden de la lista, y las pruebas no dependen de él:
comprueban la cantidad, que cada árbol tiene la altura pedida y está balanceado en altura (con
`todos?`), y que ninguno aparece dos veces. Las tres cosas juntas dicen que la lista tiene
exactamente los árboles correctos.

**Lo que Verificar no ve.** Si B genera directamente o filtra: las pruebas comparan valores. Un filtro
sobre `arboles-de` no terminaría a tiempo con altura 3.

**Otras soluciones.** Las tres combinaciones pueden ser datos: una lista de pares de alturas, y
`mapeo-aplanado` arma los árboles de cada par. Así se lee directamente la regla del enunciado, a
cambio de calcular dos veces la lista de altura `h` - 1 y la de `h` - 2 en cada nivel (cada par las
pide de nuevo). La comparación de alturas, con `<=` de tres argumentos: la izquierda está entre la
derecha menos uno y la derecha más uno.

::: solucion 5-4-21 con-pares-de-alturas
:::

Si para una altura menor que -1 la lista es vacía (no hay ningún árbol así), alcanza con el caso
base del vacío: la hoja sale de la regla general, porque un árbol de altura 0 tiene dos hijos de
altura -1, y las combinaciones con un hijo de altura -2 no dan ningún árbol.

::: solucion 5-4-21 con-altura-imposible
:::

**Referencias.** `altura` es del ejemplo 4-2-medir, y `balanceado?` en altura, del ejercicio
4-2-13; `arboles-con-hijos` y el balanceado por cantidad de nodos, del ejemplo
5-4-arboles-balanceados. El ejercicio 5-4-22 usa `balanceados-en-altura` para generar los
balanceados en altura con una cantidad dada de nodos.

## Ejercicio 5-4-22 — Balanceados en altura, de n nodos {#ejercicio-5-4-22}

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(minimo-de-nodos -1)` | `0`: el vacío |
| `(minimo-de-nodos 0)` | `1`: una hoja |
| `(minimo-de-nodos 1)` | `2`: una raíz con un solo hijo |
| `(minimo-de-nodos 2)` | `4` |
| `(minimo-de-nodos 3)` | `7` |
| `(maxima-altura 0)` | `-1` |
| `(maxima-altura 4)` | `2` |
| `(maxima-altura 7)` | `3` |
| `(balanceados-en-altura-con-nodos 2)` | `((x (x () ()) ()) (x () (x () ())))` |

**A. El más chico de cada altura.** Para que un árbol tenga altura `h`, uno de sus hijos tiene que
tener altura `h` - 1; el otro puede ser más bajo, pero no menos que `h` - 2, o el árbol deja de
estar balanceado en la raíz. Para gastar la menor cantidad de nodos, el primer hijo es el más chico
de altura `h` - 1, y el otro, el más chico de altura `h` - 2 (uno más bajo tiene menos nodos):

$$\mathit{min}(h) = 1 + \mathit{min}(h - 1) + \mathit{min}(h - 2)$$

con dos casos base, -1 (el vacío, 0 nodos) y 0 (la hoja, 1 nodo), como en el ejercicio 5-4-21:
sin el segundo, `(minimo-de-nodos 0)` pediría la altura -2 y no terminaría. Es la recursión de
Fibonacci con un 1 de más: sumándole 1 a cada mínimo, 0, 1, 2, 4, 7, 12, 20 se vuelve 1, 2, 3, 5,
8, 13, 21.

Una versión que falla da dos hijos de altura `h` - 1, `(+ 1 (* 2 (minimo-de-nodos (- h 1))))`: es
la cantidad de nodos del árbol **lleno** de altura `h`, el más grande, no el más chico. Con altura
2 da 7 en lugar de 4.

**B. La mayor altura.** `minimo-de-nodos` crece con la altura. Con `n` nodos se puede llegar a la
altura `h` si `(minimo-de-nodos h)` no pasa de `n`, y la máxima es la última altura que cumple eso.
Un `let` con nombre recorre las alturas desde -1 y se detiene cuando la siguiente ya pide más de
`n` nodos. Con 7 nodos: el mínimo de altura 3 es 7, que alcanza, y el de altura 4 es 12, que no;
la máxima es 3.

**C. Generar y filtrar.** Las alturas posibles van de -1 a `(maxima-altura n)`: por encima no hay
ninguno. Para cada una, `balanceados-en-altura` da la lista de los árboles de esa altura. Es una
función de una altura a una lista, justo lo que recibe `mapeo-aplanado`, que junta todas las
listas en una. Después, `filtrar` se queda con los de `n` nodos, con una `lambda` que ve `n`.

Una versión que falla usa `map` en lugar de `mapeo-aplanado`: da una lista **de listas**, una por
altura, y `filtrar` le pregunta la cantidad de nodos a cada lista como si fuera un árbol. La
primera es `(())`, la de altura -1, y `(cantidad-nodos '(()))` es un error: `arbol-izq` pide el
`cadr` de una lista de un elemento.

::: solucion 5-4-22
:::

**D. Con 15 nodos.** `(maxima-altura 15)` es 4, y para filtrar hay que generar los de altura 4, que
son 108675. Generarlos lleva menos de medio segundo; contar los nodos de cada uno, más de cinco
segundos en Hoot, y el navegador corta la ejecución antes de terminar. Racket, con el mismo
programa, responde en pocos segundos: son 1553, la cantidad que da *Ninety-Nine Lisp Problems*.
Queda una pregunta: ¿cómo generar directamente los de `n` nodos, repartiendo `n` - 1 entre los dos
hijos como hace `arboles-de`, sin armar los que después se descartan?

**Ambigüedades.** El orden de C no está fijado. Las pruebas comprueban la cantidad, que cada árbol
tiene `n` nodos y está balanceado en altura, y que ninguno se repite. `(maxima-altura 0)` es -1: el
único árbol sin nodos es el vacío.

**Lo que Verificar no ve.** Si C genera y filtra o arma los árboles de otra manera: las pruebas
comparan valores.

**Otras soluciones.** El filtro de C con la recursión del molde «filtrar», con la pregunta escrita
adentro (`con-nodos`), y `maxima-altura` con una función auxiliar interna en lugar del `let` con
nombre:

::: solucion 5-4-22 de-primer-orden
:::

Las alturas menores que la mínima no dan ningún árbol de `n` nodos. El árbol lleno de altura `h`
tiene $2^{h+1} - 1$ nodos, y la altura mínima con `n` nodos es la primera cuyo árbol lleno alcanza
`n`. Empezando ahí, se generan menos árboles de los que el filtro va a tirar; aquí el filtro va
dentro de la `lambda`, altura por altura:

::: solucion 5-4-22 con-cota-inferior
:::

**Referencias.** `balanceados-en-altura` es del ejercicio 5-4-21; generar y después filtrar, del
ejemplo 5-4-arboles-balanceados; `intervalo`, de la sección 3.6, y `cantidad-nodos`, de la 4.2. Que
el mínimo crezca como Fibonacci quiere decir que la altura de un árbol balanceado en altura crece
como el logaritmo de su cantidad de nodos, la misma razón por la que los árboles de búsqueda de la
sección 4.3 se mantienen balanceados.

## Ejercicio 5-4-23 — Árboles frondosos {#ejercicio-5-4-23}

**La representación.** En el examen de origen, un árbol es o bien una hoja sin valor, o bien un
nodo con **dos** árboles: con esa definición, todo árbol es frondoso, y no hace falta preguntarlo.
Aquí se usa la barrera de la sección 4.2: una hoja es un nodo con dos hijos vacíos,
`(crea-hoja 'x)`, y un nodo interno es `(crea-arbol 'x i d)` con los dos hijos no vacíos. Los
árboles de 4.2 pueden tener nodos con un solo hijo, y ser frondoso pasa a ser una propiedad que
algunos cumplen: por eso existe B.

**Ejemplos primero.**

| Llamada | Valor |
|---|---|
| `(frondosos 0)` | `()` |
| `(frondosos 1)` | `((x () ()))` |
| `(frondosos 2)` | `((x (x () ()) (x () ())))` |
| `(frondosos 3)` | `((x (x () ()) (x (x () ()) (x () ()))) (x (x (x () ()) (x () ())) (x () ())))` |
| `(frondoso? arbol-vacio)` | `#f` |
| `(frondoso? (crea-hoja 7))` | `#t` |
| `(frondoso? (crea-arbol 'x (crea-hoja 'x) arbol-vacio))` | `#f` |

Con 3 hojas, la raíz es un nodo interno, y sus hojas se reparten 1 a la izquierda y 2 a la
derecha, o 2 y 1. Cada reparto da un solo árbol, porque hay un solo frondoso de 1 hoja y uno solo
de 2.

**A. Generar, en cuatro pasos.**

1. **Un ejemplo:** el de 3 hojas, recién visto.
2. **Su estructura:** con `n` ≥ 2 hojas, la raíz es un nodo interno, y sus dos hijos son frondosos
   con `i` y `n` - `i` hojas. Ninguno puede quedar vacío, así que `i` va de 1 a `n` - 1.
3. **El resultado sobre lo más chico:** `(frondosos i)` y `(frondosos (- n i))` dan los hijos
   posibles de cada reparto.
4. **Cómo combinar:** `arboles-con-hijos` arma un árbol con cada izquierdo y cada derecho, y
   `mapeo-aplanado` junta los de todos los repartos, en el orden de `(intervalo 1 (- n 1))`, que es
   el que pide el enunciado.

Es la forma de `arboles-de`, que reparte **nodos**: `i` y `n` - 1 - `i`, desde 0, porque un hijo
puede quedar vacío. Aquí se reparten **hojas**, desde 1. Los casos base: con 1 hoja, la hoja; con 0,
ninguno. Este último sale también de la regla general, porque `(intervalo 1 -1)` es vacío, pero
escrito aparte se lee mejor.

Una versión que falla reparte desde 0 hasta `n`, como si un hijo pudiera no tener hojas. El reparto
`i` = 0 no hace daño (`(frondosos 0)` es vacío y no arma nada), pero el reparto `i` = `n` pide
`(frondosos n)` dentro de `(frondosos n)`, y la recursión no termina.

**B. La pregunta.** La plantilla «Recursión sobre un árbol» de la sección 4.2, con tres casos: el
vacío no es frondoso; una hoja sí; un nodo interno lo es si sus dos hijos lo son. Un nodo con un
hijo vacío falla en ese hijo, sin una pregunta aparte. Una versión que falla responde `#t` con el
vacío, como muchos predicados de 4.2 (`simetrico?`, `balanceado?`). Entonces una raíz con un solo
hijo hoja pasa por frondosa: lo detecta la prueba «una raíz con un solo hijo».

**C. Generar todos y filtrar.** Cuántos nodos tiene un frondoso de `n` hojas: cada nodo interno
junta dos árboles en uno. Para armar un árbol con `n` hojas sueltas hacen falta `n` - 1 juntas, y
por eso hay `n` - 1 nodos internos: en total, $2n - 1$ nodos. `(arboles-de (- (* 2 n) 1))` genera
todos los árboles de esa cantidad, y `filtrar` se queda con los frondosos. Con 0 hojas, $2n - 1$ es
-1, que no es una cantidad de nodos: es un caso aparte.

Sale en el mismo orden que A. `arboles-de` ordena por la cantidad de nodos del hijo izquierdo, y un
hijo izquierdo frondoso con `i` hojas tiene $2i - 1$ nodos: a más hojas, más nodos, el mismo orden.
Dentro de cada reparto, lo mismo vale para los hijos.

::: solucion 5-4-23
:::

**D. Cuántos hay.** De 1 a 7 hojas: 1, 1, 2, 5, 14, 42, 132. Son los números de Catalan, los mismos
que da `(map (lambda (n) (length (arboles-de n))) '(0 1 2 3 4 5 6))` en el ejemplo
5-4-arboles-balanceados. Hay tantos frondosos de `n` hojas como árboles de `n` - 1 nodos: la
segunda de «Otras soluciones» muestra por qué.

**Cuánto cuesta filtrar.** Con 5 hojas, C genera los 4862 árboles de 9 nodos para quedarse con 14.
Con 7 hojas serían los 742900 árboles de 13 nodos, para quedarse con 132. A genera solo los que
sirven, y C sirve para comprobarlo: si las dos dan la misma lista, la generación directa no se
olvidó ninguno ni inventó ninguno.

**Lo que Verificar no ve.** Las pruebas comparan valores: no ven si A genera directamente ni si C
usa `arboles-de` y `filtrar`.

**Otras soluciones.** Todo árbol binario tiene una hoja más que nodos con dos hijos. Si ningún nodo
tiene un solo hijo, los nodos son $2 \cdot \mathit{hojas} - 1$, y cada nodo con un solo hijo suma
uno más. `frondoso?` puede comparar las dos cuentas, con `cantidad-hojas` del ejercicio 4-2-01. El
vacío, con 0 nodos y 0 hojas, no cumple la igualdad: no necesita un caso aparte.

::: solucion 5-4-23 por-cuenta
:::

Los nodos internos de un frondoso de `n` hojas forman un árbol cualquiera de `n` - 1 nodos, y al
revés: a un árbol cualquiera de `n` - 1 nodos, cambiándole cada lugar vacío por una hoja, se le
completa un frondoso de `n` hojas. `completado` hace ese cambio, y `frondosos` es `map completado`
sobre `arboles-de`. Por eso las cantidades son las mismas, y los árboles salen en el mismo orden.

::: solucion 5-4-23 completando-arboles
:::

::: haskell
```haskell
data Frondoso = Hoja | Nodo Frondoso Frondoso

frondosos :: Int -> [Frondoso]
frondosos 0 = []
frondosos 1 = [Hoja]
frondosos n = [Nodo i d | k <- [1 .. n - 1], i <- frondosos k, d <- frondosos (n - k)]
```

Con un tipo propio, como en el examen de origen, todo valor de `Frondoso` es frondoso: el tipo no
deja escribir un nodo con un solo hijo, y no hace falta `frondoso?`. La comprensión tiene tres
generadores: el reparto `k`, el izquierdo y el derecho.
:::

**Referencias.** `arboles-de` y `arboles-con-hijos` son del ejemplo 5-4-arboles-balanceados (que
sigue el problema 55 de *Ninety-Nine Lisp Problems*, del que este es una variante); `hoja?`, del
ejemplo 4-2-medir; `cantidad-hojas`, del ejercicio 4-2-01. Generar candidatos y probarlos vuelve en
la sección 5.9.
